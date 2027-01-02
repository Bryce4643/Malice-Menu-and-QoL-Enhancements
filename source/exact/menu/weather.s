// The exact code of menu/weather.c, function by function. Assembled, it is byte for byte what the original has.
	.include "menu/names.inc"
	.intel_syntax noprefix

// Runs the storm chase and rescue mission.
.ifndef FROM_C_update_storm_chase_mission
	.section .text.update_storm_chase_mission,"ax",@progbits
	.globl update_storm_chase_mission
	.type update_storm_chase_mission,@function
update_storm_chase_mission:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 392
	vmovss xmm0, dword ptr [GAME_EB9961C]
	vmovss dword ptr [rbp - 64], xmm0
	cmp dword ptr [rip + is_menu_open], 0
	je .L6b973
	mov eax, dword ptr [rip + menu_page_number]
	cmp eax, 176
	sete r14b
	jmp .L6b976
.L6b973:
	xor r14d, r14d
.L6b976:
	cmp dword ptr [rip + integrity_block_frame], 0
	je .L6b984
	call clear_job_messages
.L6b984:
	cmp dword ptr [rip + is_storm_job_finished], 0
	mov eax, dword ptr [rip + storm_job_stage]
	jne .L6b9a1
	mov ecx, dword ptr [rip + storm_job_request]
	or ecx, eax
	je .L6ba46
.L6b9a1:
	mov cl, byte ptr [GAME_D05CEC0]
	test cl, cl
	setne r15b
	test eax, eax
	je .L6ba7a
	cmp dword ptr [rip + is_storm_job_finished], 0
	je .L6b9d6
	test cl, cl
	setne al
	cmp dword ptr [rip + integrity_block_frame], 0
	setne dl
	or dl, al
	je .L6bab1
.L6b9d6:
	test cl, cl
	je .L6ba11
	cmp dword ptr [rip + is_storm_job_finished], 0
	je .L6ba11
	lea rdi, [rip + aTheStormMovesO]
	call translate_text
	lea rdi, [rip + aAMissionHasBeg]
	mov rbx, rax
	call translate_text
	vmovss xmm0, dword ptr [rip + int_2405d4]
	mov rdi, rbx
	mov rsi, rax
	call push_job_message
.L6ba11:
	xor edi, edi
	mov dword ptr [rip + is_storm_job_finished], 0
	call end_storm_job
	lea rdi, [rip + storm_chase_status_text]
	lea rsi, [rip + data_265828]
	call append_string
	inc dword ptr [rip + game_native_call_count]
	inc dword ptr [rip + game_script_call_count]
	jmp .L6badf
.L6ba46:
	cmp dword ptr [rip + int_2ec188], 0
	jne .L6ba6e
	cmp dword ptr [rip + int_2ec1b4], 0
	jne .L6ba6e
	cmp dword ptr [rip + storm_job_state], 0
	jne .L6ba6e
	cmp dword ptr [rip + storm_chase_request], 0
	je .L6bc4c
.L6ba6e:
	cmp byte ptr [GAME_D05CEC0], 0
	setne r15b
.L6ba7a:
	cmp dword ptr [rip + is_storm_job_finished], 0
	setne al
	and al, r15b
	cmp al, 1
	jne .L6bab7
	mov dword ptr [rip + is_storm_job_finished], 0
	lea rdi, [rip + aNotDuringAMiss]
	inc dword ptr [rip + game_script_call_count]
	call translate_text
	mov rdi, rax
	call show_refusal_message
	jmp .L6bab7
.L6bab1:
	mov eax, dword ptr [rip + is_storm_job_finished]
.L6bab7:
	test dword ptr [rip + game_blocking_state_flags], 4294967293
	je .L6bacd
	mov dword ptr [rip + storm_job_mode], 0
.L6bacd:
	cmp dword ptr [rip + integrity_block_frame], 0
	jne .L6badf
	cmp dword ptr [rip + game_blocking_state_flags], 0
	je .L6baf1
.L6badf:
	add rsp, 392
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L6baf1:
	lea rdi, [rbp - 208]
	lea rsi, [rbp - 128]
	call get_player_position
	test eax, eax
	je .L6badf
	mov eax, dword ptr [rip + storm_job_finished_state]
	test eax, eax
	setne cl
	cmp eax, 4
	setl al
	and al, cl
	and al, r15b
	cmp al, 1
	jne .L6bb28
	xor edi, edi
	xor esi, esi
	call replace_job_message
.L6bb28:
	cmp qword ptr [rip + storm_job_table], 0
	mov dword ptr [rbp - 96], r14d
	jne .L6bba6
	lea rdi, [rip + weather_data_2530b7]
	lea rdx, [rbp - 352]
	xor esi, esi
	mov r14d, r15d
	call get_data_file_entry
	test rax, rax
	je .L6bb91
	mov r13d, dword ptr [rbp - 352]
	mov rbx, rax
	lea eax, [r13 - 524289]
	cmp eax, 4294443439
	jb .L6bb91
	cmp dword ptr [rbx], 827151443
	jne .L6bb91
	cmp dword ptr [rbx + 4], 1
	jne .L6bb91
	cmp dword ptr [rbx + 8], r13d
	jne .L6bb91
	cmp dword ptr [rbx + 12], 52
	jne .L6bb91
	cmp byte ptr [rbx + r13 - 1], 0
	je .L6e96e
.L6bb91:
	cmp qword ptr [rip + storm_job_table], 0
	mov r15d, r14d
	mov r14d, dword ptr [rbp - 96]
	je .L6bd04
.L6bba6:
	vmovss xmm0, dword ptr [rip + int_240038]
	cmp dword ptr [rip + storm_job_stage], 0
	push 30
	pop rbx
	je .L6bff3
	mov eax, dword ptr [rip + menu_frame_counter]
	cmp dword ptr [rip + is_frame_rate_high], 0
	push 15
	pop rcx
	cmovne ecx, ebx
	xor edx, edx
	div ecx
	cmp edx, 4
	jne .L6bff3
	cmp dword ptr [rip + data_2ec144], 0
	je .L6bc16
	mov rax, qword ptr [rip + storm_job_settings]
	test byte ptr [rax + 8], 1
	je .L6bff3
	vmovaps xmm1, xmm0
	vmovss xmm0, dword ptr [rip + int_240554]
	vucomiss xmm0, dword ptr [rip + storm_distance_to_player]
	vmovaps xmm0, xmm1
	jbe .L6bff3
.L6bc16:
	mov edi, GAME_E0ECE80
	mov byte ptr [rbp - 68], r15b
	call read_game_global_pointer
	lea rdi, [rbp - 208]
	mov r13, rax
	call get_entity_from_handle
	mov qword ptr [rbp - 160], rax
	test r13, r13
	je .L6bd51
	mov r14d, dword ptr [r13 + 12]
	jmp .L6bd54
.L6bc4c:
	cmp dword ptr [rip + storm_driver_task_state], 0
	jne .L6ba6e
	cmp dword ptr [rip + storm_job_extra_blip], 0
	jne .L6ba6e
	cmp dword ptr [rip + storm_job_finished_state], 0
	jne .L6ba6e
	lea rdi, [rip + storm_job_ped_handle]
	call get_entity_from_handle
	test rax, rax
	setne al
	or al, r14b
	test al, 1
	je .L6bc97
	mov eax, dword ptr [rip + storm_job_stage]
	jmp .L6b9a1
.L6bc97:
	mov rdi, qword ptr [rip + storm_shared_job_block]
	test rdi, rdi
	je .L6badf
	cmp dword ptr [rip + storm_shared_job_index], 0
	je .L6badf
	mov eax, dword ptr [rip + storm_shared_job_index]
	and eax, 1
	imul rax, rax, 2552
	cmp qword ptr [rdi + rax + 1832], 0
	je .L6badf
	mov eax, dword ptr [rip + storm_shared_job_index]
	mov ecx, 2552
	not eax
	and eax, 1
	imul rax, rax, 2552
	add rdi, rax
	xor eax, eax
	rep stosb byte ptr es:[rdi], al
	mov eax, dword ptr [rip + storm_shared_job_index]
	inc eax
	mov dword ptr [rip + storm_shared_job_index], eax
	jmp .L6badf
.L6bd04:
	cmp dword ptr [rip + is_storm_job_finished], 0
	je .L6badf
	cmp dword ptr [rip + storm_job_stage], 0
	jne .L6badf
	lea rdi, [rip + weather_data_2530b7]
	call get_data_file_status_text
	lea rdi, [rip + storm_chase_status_text]
	lea rsi, [rip + storm_job_mode]
	mov rdx, rax
	add rsp, 392
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp copy_utf8_string
.L6bd51:
	xor r14d, r14d
.L6bd54:
	mov eax, dword ptr [rip + weather_int_2eca48]
	vxorps xmm0, xmm0, xmm0
	lea ecx, [r14 - 4097]
	mov dword ptr [rbp - 412], 3
	vmovups ymmword ptr [rbp - 400], ymm0
	mov qword ptr [rbp - 112], rax
	cmp ecx, 4294963200
	jb .L6bfe0
	vzeroupper
	call has_free_task_slots
	test eax, eax
	je .L6bfe0
	push 3
	pop rbx
	lea rcx, [rbp - 400]
	mov edi, NATIVE_GET_PARTNER_PED
	xor esi, esi
	xor edx, edx
	xor r15d, r15d
	call call_native_with_result
	lea rax, [rbp - 128]
	vmovss xmm0, dword ptr [rax + 8]
	vmovaps xmmword ptr [rbp - 192], xmm0
	mov dword ptr [rbp - 144], ebx
.L6bdc9:
	cmp r15d, r14d
	jae .L6bfe0
	cmp dword ptr [rbp - 144], 0
	je .L6bfe0
	mov rax, qword ptr [rbp - 112]
	xor edx, edx
	mov rbx, r13
	mov rdi, r13
	lea r12d, [r15 + rax]
	mov eax, r12d
	div r14d
	mov esi, edx
	push 3
	pop rdx
	call get_typed_pool_entry
	test rax, rax
	je .L6bfd5
	mov rdi, rax
	lea rsi, [rbp - 128]
	lea rdx, [rbp - 232]
	mov r13, rax
	call get_squared_distance_to_entity
	vucomiss xmm0, dword ptr [rip + int_23fe14]
	ja .L6bfd5
	lea rdi, [rbp - 400]
	call get_entity_from_handle
	mov rsi, qword ptr [rbp - 160]
	mov rdi, r13
	mov rdx, rax
	call is_ped_a_free_target
	test eax, eax
	je .L6bfd5
	mov rdi, r13
	call is_ped_safe_to_use
	test eax, eax
	je .L6bfd5
	mov rdi, r13
	lea r13, [rbp - 272]
	lea rdx, [rbp - 412]
	mov rsi, r13
	call get_entity_handle_limited
	test eax, eax
	je .L6bfd5
	mov rdi, r13
	call is_entity_in_vehicle
	test eax, eax
	jne .L6bfd5
	mov rdi, qword ptr [rip + job_rank_table]
	mov rax, qword ptr [rbp - 272]
	mov rcx, qword ptr [rbp - 264]
	xor edx, edx
	xor r13d, r13d
	lea rsi, [rdi + 16]
.L6beb1:
	cmp rdx, 24
	je .L6bf0f
	cmp qword ptr [rsi - 16], rax
	jne .L6bec3
	cmp qword ptr [rsi - 8], rcx
	je .L6bee6
.L6bec3:
	mov r8d, r13d
	mov r10d, dword ptr [rsi]
	imul r9, r8, 24
	mov r8d, edx
	cmp r10d, dword ptr [rdi + r9 + 16]
	jb .L6beda
	mov r8d, r13d
.L6beda:
	inc rdx
	add rsi, 24
	mov r13d, r8d
	jmp .L6beb1
.L6bee6:
	mov edi, dword ptr [rip + menu_frame_counter]
	sub edi, dword ptr [rsi]
	cmp dword ptr [rip + is_frame_rate_high], 0
	mov esi, 1200
	mov r8d, 600
	cmove esi, r8d
	cmp edi, esi
	jb .L6bfd5
	mov r13d, edx
.L6bf0f:
	mov qword ptr [rbp - 352], rax
	mov qword ptr [rbp - 344], rcx
	push 100
	pop rdi
	call get_random_below_1049e0
	cmp eax, 64
	ja .L6bf4c
	vmovsd xmm0, qword ptr [rip + storm_position_xy]
	mov edi, NATIVE_TASK_FLEE_COORD
	vunpcklpd xmm0, xmm0, xmmword ptr [rbp - 192]
	vmovaps xmmword ptr [rbp - 336], xmm0
	push 5
	pop rax
	jmp .L6bf71
.L6bf4c:
	mov rcx, qword ptr [rbp - 208]
	mov rax, qword ptr [rbp - 200]
	mov edi, NATIVE_TASK_COWER
	mov qword ptr [rbp - 336], 8000
	mov qword ptr [rbp - 328], rcx
.L6bf71:
	mov qword ptr [rbp - 320], rax
	and qword ptr [rbp - 312], 0
	lea rsi, [rbp - 352]
	push 6
	pop rdx
	call call_native_no_result_buffer
	movsxd rdx, r13d
	mov rax, qword ptr [rbp - 272]
	mov rcx, qword ptr [rip + job_rank_table]
	inc r12d
	imul rdx, rdx, 24
	mov qword ptr [rcx + rdx], rax
	mov rax, qword ptr [rbp - 264]
	mov qword ptr [rcx + rdx + 8], rax
	mov eax, dword ptr [rip + menu_frame_counter]
	dec dword ptr [rbp - 144]
	mov dword ptr [rcx + rdx + 16], eax
	mov eax, r12d
	xor edx, edx
	div r14d
	mov dword ptr [rip + weather_int_2eca48], edx
.L6bfd5:
	mov r13, rbx
	inc r15d
	jmp .L6bdc9
.L6bfe0:
	mov r15b, byte ptr [rbp - 68]
	mov r14d, dword ptr [rbp - 96]
	push 30
	pop rbx
	vmovss xmm0, dword ptr [rip + int_240038]
.L6bff3:
	vmovss xmm1, dword ptr [rbp - 64]
	vminss xmm0, xmm0, xmm1
	vmovaps xmmword ptr [rbp - 112], xmm0
	vxorps xmm0, xmm0, xmm0
	vcmpltss xmm0, xmm1, xmm0
	vmovaps xmmword ptr [rbp - 144], xmm0
	mov eax, dword ptr [rip + menu_frame_counter]
	cmp dword ptr [rip + is_frame_rate_high], 0
	push 10
	pop rcx
	push 20
	pop rsi
	cmove esi, ecx
	xor edx, edx
	div esi
	cmp edx, 1
	jne .L6c7ef
	cmp dword ptr [rip + is_job_save_loaded], 0
	je .L6c0a4
	vmovss xmm0, dword ptr [rip + storm_job_score]
	cmp byte ptr [rip + weather_byte_2eca4c], 0
	mov ecx, dword ptr [rip + job_player_stats]
	mov eax, dword ptr [rip + weather_data_2eca24]
	jne .L6c08e
	mov byte ptr [rip + weather_byte_2eca4c], 1
	add ecx, dword ptr [rip + weather_int_2eca54]
	mov dword ptr [rip + job_player_stats], ecx
	add eax, dword ptr [rip + weather_int_2eca58]
	mov dword ptr [rip + weather_data_2eca24], eax
	vcvtsi2ss xmm1, xmm15, dword ptr [rip + int_2eca5c]
	vaddss xmm0, xmm0, xmm1
	vmovss dword ptr [rip + storm_job_score], xmm0
.L6c08e:
	mov dword ptr [rip + weather_int_2eca54], ecx
	vcvttss2si ecx, xmm0
	mov dword ptr [rip + weather_int_2eca58], eax
	mov dword ptr [rip + int_2eca5c], ecx
.L6c0a4:
	mov eax, dword ptr [rip + storm_job_extra_blip]
	or eax, dword ptr [rip + storm_driver_task_state]
	jne .L6c0ca
	lea rdi, [rip + storm_job_ped_handle]
	vzeroupper
	call get_entity_from_handle
	test rax, rax
	je .L6c4ac
.L6c0ca:
	push 7
	pop rdi
	vzeroupper
	call find_job_entity_by_kind
	lea rdi, [rip + storm_job_ped_handle]
	mov rbx, rax
	call get_entity_from_handle
	lea rdi, [rbp - 208]
	lea rsi, [rbp - 352]
	mov r14, rax
	call get_ped_vehicle
	test rax, rax
	je .L6c114
	lea rdi, [rbp - 352]
	call get_entity_from_handle
	cmp rax, r14
	sete r12b
	jmp .L6c117
.L6c114:
	xor r12d, r12d
.L6c117:
	test r14, r14
	je .L6c12e
	lea rdi, [rip + storm_job_ped_handle]
	lea rsi, [rbp - 128]
	call get_distance_to_entity
	jmp .L6c132
.L6c12e:
	vxorps xmm0, xmm0, xmm0
.L6c132:
	test r14, r14
	vmovss dword ptr [rbp - 64], xmm0
	sete al
	or al, r12b
	test al, 1
	jne .L6c193
	cmp dword ptr [rip + storm_driver_task_state], 1
	je .L6c193
	lea rdi, [rip + storm_job_ped_handle]
	lea rsi, [rbp - 400]
	call get_entity_coords
	test eax, eax
	je .L6c193
	lea rdi, [rip + aChaseVehicle]
	call translate_text
	lea rdi, [rip + storm_job_extra_blip]
	lea rsi, [rbp - 400]
	mov edx, 3821665301
	mov rcx, rax
	call update_job_blip
	mov eax, dword ptr [rip + storm_driver_task_state]
	jmp .L6c1b6
.L6c193:
	test r14, r14
	lea rdi, [rip + storm_job_extra_blip]
	setne r13b
	call remove_blip_if_possible
	mov eax, dword ptr [rip + storm_driver_task_state]
	test eax, eax
	sete cl
	or cl, r13b
	je .L6c201
.L6c1b6:
	dec eax
	cmp eax, 3
	ja .L6c4a5
	lea rcx, [rip + jpt_6C1CF]
	movsxd rax, dword ptr [rcx + 4*rax]
	add rax, rcx
	jmp rax
	test rbx, rbx
	je .L6c78a
	mov dword ptr [rip + storm_driver_task_state], 3
	mov eax, dword ptr [rip + menu_frame_counter]
	mov dword ptr [rip + storm_job_step_started_at], eax
.L6c1f0:
	lea rsi, [rbp - 128]
	mov rdi, rbx
	call send_ped_to_point
	jmp .L6c4a5
.L6c201:
	cmp eax, 1
	jne .L6c496
	mov rax, qword ptr [rip + job_spawn_shared_state]
	cmp dword ptr [rax], 0
	je .L6c496
	mov rdi, r14
	call is_entity_vehicle
	test eax, eax
	je .L6c4a5
	cmp dword ptr [rip + ped_spawn_request_state], 0
	jne .L6c4a5
	mov rdi, qword ptr [rip + storm_job_table]
	push 11
	pop rsi
	xor edx, edx
	call get_data_table_record_1517d9
	mov rdi, qword ptr [rax]
	push 1
	pop rsi
	push 7
	pop rdx
	push 4
	pop rcx
	call request_ped_spawn
	test eax, eax
	je .L6c4a5
	mov dword ptr [rip + storm_driver_task_state], 2
	jmp .L6c4a5
	lea rdi, [rip + storm_job_ped_handle]
	call get_entity_speed
	vmovss xmm1, dword ptr [rip + int_23fd10]
	mov ecx, dword ptr [rip + data_2ec934]
	xor eax, eax
	inc ecx
	vucomiss xmm1, xmm0
	vmovss xmm1, dword ptr [rbp - 64]
	cmova eax, ecx
	test rbx, rbx
	sete cl
	mov dword ptr [rip + data_2ec934], eax
	or cl, r12b
	test cl, 1
	jne .L6c3e3
	vucomiss xmm1, dword ptr [rip + int_23fc10]
	jbe .L6c3e3
	vmovss xmm0, dword ptr [rip + int_24014c]
	vucomiss xmm0, xmm1
	seta cl
	cmp eax, 4
	setge al
	test cl, al
	jne .L6c3e8
	mov eax, dword ptr [rip + menu_frame_counter]
	sub eax, dword ptr [rip + storm_job_step_started_at]
	cmp dword ptr [rip + is_frame_rate_high], 0
	mov ecx, 1350
	mov edx, 2700
	cmove edx, ecx
	cmp eax, edx
	jbe .L6e77f
	vmovss xmm0, dword ptr [rip + int_240238]
	lea rdi, [rbp - 128]
	lea rsi, [rbp - 272]
	lea rdx, [rbp - 232]
	call find_road_spawn_point
	test eax, eax
	je .L6e77f
	vmovss xmm2, dword ptr [rbp - 264]
	vmovss xmm0, dword ptr [rbp - 272]
	vmovss xmm1, dword ptr [rbp - 268]
	vmovss xmm3, dword ptr [rbp - 232]
	lea rdi, [rip + storm_job_ped_handle]
	vaddss xmm2, xmm2, dword ptr [rip + int_240138]
	call set_entity_position
	mov eax, dword ptr [rip + menu_frame_counter]
	mov dword ptr [rip + storm_job_step_started_at], eax
	jmp .L6c4a5
	test rbx, rbx
	je .L6c457
	cmp dword ptr [rip + data_2ec934], 0
	jne .L6c457
	mov eax, dword ptr [rip + menu_frame_counter]
	sub eax, dword ptr [rip + storm_job_step_started_at]
	cmp dword ptr [rip + is_frame_rate_high], 0
	mov ecx, 180
	push 90
	pop rdx
	cmove ecx, edx
	cmp eax, ecx
	jbe .L6c45c
	mov rdi, rbx
	call is_ped_ready_for_task
	test eax, eax
	je .L6c45c
	mov dword ptr [rip + data_2ec934], 1
	lea rdx, [rip + data_25d6d0]
	push 4
	pop rcx
	mov edi, NATIVE_TASK_WANDER_WITH_FLAGS
	mov rsi, rbx
	xor r8d, r8d
	call call_native_with_format
	jmp .L6c45c
.L6c3e3:
	test rbx, rbx
	je .L6c410
.L6c3e8:
	mov rdi, rbx
	call is_ped_ready_for_task
	test eax, eax
	je .L6c4a5
	push 4
	pop rdx
	mov edi, NATIVE_TASK_LEAVE_ANY_VEHICLE
	mov rsi, rbx
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
.L6c410:
	mov qword ptr [rip + storm_driver_task_state], 4
	lea rdi, [rip + aChaseVehicle_0]
	mov eax, dword ptr [rip + menu_frame_counter]
	mov dword ptr [rip + storm_job_step_started_at], eax
	call translate_text
	lea rdi, [rip + aItIsHereDriveI]
	mov rbx, rax
	call translate_text
	vmovss xmm0, dword ptr [rip + int_23ffcc]
	mov rdi, rbx
	mov rsi, rax
	call push_job_message
	jmp .L6c4a5
.L6c457:
	test rbx, rbx
	je .L6c496
.L6c45c:
	mov eax, dword ptr [rip + menu_frame_counter]
	sub eax, dword ptr [rip + storm_job_step_started_at]
	cmp dword ptr [rip + is_frame_rate_high], 0
	mov ecx, 1200
	mov edx, 2400
	cmove edx, ecx
	cmp eax, edx
	ja .L6c496
	lea rsi, [rbp - 128]
	mov rdi, rbx
	call get_distance_to_entity
	vucomiss xmm0, dword ptr [rip + int_240238]
	jbe .L6c4a5
.L6c496:
	push 7
	pop rdi
	call remove_job_entities_of_kind
.L6c49e:
	and dword ptr [rip + storm_driver_task_state], 0
.L6c4a5:
	mov r14d, dword ptr [rbp - 96]
	push 30
	pop rbx
.L6c4ac:
	cmp dword ptr [rip + storm_job_finished_state], 0
	je .L6c7ef
	cmp dword ptr [rip + int_2eca2c], 0
	je .L6c569
	mov byte ptr [rbp - 68], r15b
	push 8
	pop rdi
	call find_job_entity_by_kind
	vmovss xmm0, dword ptr [rip + storm_target_position]
	vmovss xmm1, dword ptr [rbp - 128]
	vmovss xmm2, dword ptr [rbp - 124]
	lea rdi, [rbp - 208]
	lea rsi, [rbp - 400]
	mov rbx, rax
	vmovss dword ptr [rbp - 64], xmm0
	vmovss dword ptr [rbp - 192], xmm1
	vmovss xmm1, dword ptr [rip + data_2ec90c]
	vmovss dword ptr [rbp - 160], xmm2
	vmovss dword ptr [rbp - 164], xmm1
	call get_ped_vehicle
	mov r14, rax
	mov eax, dword ptr [rip + storm_job_finished_state]
	and eax, -2
	cmp eax, 2
	sete al
	test rbx, rbx
	setne cl
	and cl, al
	cmp cl, 1
	jne .L6c556
	mov rdi, rbx
	call get_entity_from_handle
	mov rdi, rax
	call is_ped_table_value_below_five
	test eax, eax
	je .L6c6cf
.L6c556:
	test r14, r14
	je .L6c577
	lea rdi, [rbp - 400]
	call get_entity_speed
	jmp .L6c57b
.L6c569:
	xor edi, edi
	xor esi, esi
	call replace_job_message
	jmp .L6c7ef
.L6c577:
	vxorps xmm0, xmm0, xmm0
.L6c57b:
	mov eax, dword ptr [rip + storm_job_finished_state]
	dec eax
	cmp eax, 3
	ja .L6c7e4
	vmovss xmm1, dword ptr [rbp - 164]
	lea rcx, [rip + jpt_6C5C4]
	vsubss xmm2, xmm1, dword ptr [rbp - 160]
	vmovss xmm1, dword ptr [rbp - 64]
	movsxd rax, dword ptr [rcx + 4*rax]
	vsubss xmm1, xmm1, dword ptr [rbp - 192]
	add rax, rcx
	vmulss xmm2, xmm2, xmm2
	vfmadd231ss xmm2, xmm1, xmm1
	vsqrtss xmm1, xmm2, xmm2
	jmp rax
	mov eax, dword ptr [rip + menu_frame_counter]
	sub eax, dword ptr [rip + int_2ec924]
	cmp dword ptr [rip + is_frame_rate_high], 0
	mov ecx, 18000
	mov edx, 36000
	cmove edx, ecx
	cmp eax, edx
	jbe .L6d9b3
	lea rdi, [rip + aNobodyWaitsAny]
	call translate_text
	mov rbx, rax
	lea rdi, [rip + aSomebodyElsePi]
	jmp .L6c6e5
	test rbx, rbx
	je .L6c6cf
	lea rsi, [rbp - 272]
	mov rdi, rbx
	vmovss dword ptr [rbp - 64], xmm0
	call get_ped_vehicle
	test rax, rax
	je .L6e81a
	vmovss xmm0, dword ptr [rip + storm_road_spawn_point]
	vmovss xmm1, dword ptr [rip + weather_data_2ec918]
	cmp dword ptr [rip + weather_data_2ec900], 1
	jg .L6ebaf
	vsubss xmm3, xmm1, dword ptr [rbp - 160]
	vsubss xmm2, xmm0, dword ptr [rbp - 192]
	vmulss xmm3, xmm3, xmm3
	vfmadd231ss xmm3, xmm2, xmm2
	vsqrtss xmm2, xmm3, xmm3
	vmovss xmm3, dword ptr [rip + weather_int_240a78]
	vucomiss xmm3, xmm2
	jbe .L6ebaf
	vmovss xmm0, dword ptr [rip + int_23fd88]
	lea rdi, [rip + storm_road_spawn_point]
	lea rdx, [rbp - 232]
	mov rsi, rdi
	call find_road_spawn_point
	test eax, eax
	je .L6eb9f
	lea rdi, [rip + aShelter]
	mov dword ptr [rip + weather_data_2ec900], 2
	call translate_text
	lea rdi, [rip + storm_job_blip]
	lea rsi, [rip + storm_road_spawn_point]
	mov edx, 2475073858
	jmp .L6e863
.L6c6cf:
	lea rdi, [rip + aTooLate]
	call translate_text
	mov rbx, rax
	lea rdi, [rip + aTheyDidNotMake]
.L6c6e5:
	call translate_text
	mov rdi, rbx
	mov rsi, rax
	jmp .L6c7df
	test rbx, rbx
	je .L6c79c
	cmp dword ptr [rip + storm_chase_frame_counter], 0
	jne .L6c79c
	mov eax, dword ptr [rip + menu_frame_counter]
	sub eax, dword ptr [rip + storm_phase_started_at]
	cmp dword ptr [rip + is_frame_rate_high], 0
	push 120
	pop rcx
	mov edx, 240
	cmove edx, ecx
	cmp eax, edx
	jbe .L6c7a1
	mov rdi, rbx
	call is_ped_ready_for_task
	test eax, eax
	je .L6c7a1
	mov dword ptr [rip + storm_chase_frame_counter], 1
	lea rdx, [rip + data_25d6d0]
	push 4
	pop rcx
	mov edi, NATIVE_TASK_WANDER_WITH_FLAGS
	mov rsi, rbx
	xor r8d, r8d
	call call_native_with_format
	jmp .L6c7a1
	test rbx, rbx
	je .L6dbd3
	vucomiss xmm1, dword ptr [rip + int_240678]
	jbe .L6e635
	push 8
	pop rdi
	call remove_job_entities_of_kind
	mov dword ptr [rip + storm_job_finished_state], 1
	jmp .L6c7e4
.L6c78a:
	cmp dword ptr [rip + ped_spawn_request_state], 0
	je .L6c49e
	jmp .L6c4a5
.L6c79c:
	test rbx, rbx
	je .L6c7db
.L6c7a1:
	mov eax, dword ptr [rip + menu_frame_counter]
	sub eax, dword ptr [rip + storm_phase_started_at]
	cmp dword ptr [rip + is_frame_rate_high], 0
	mov ecx, 1800
	mov edx, 3600
	cmove edx, ecx
	cmp eax, edx
	ja .L6c7db
	lea rsi, [rbp - 128]
	mov rdi, rbx
	call get_distance_to_entity
	vucomiss xmm0, dword ptr [rip + int_2407fc]
	jbe .L6c7e4
.L6c7db:
	xor edi, edi
	xor esi, esi
.L6c7df:
	call replace_job_message
.L6c7e4:
	mov r15b, byte ptr [rbp - 68]
	mov r14d, dword ptr [rbp - 96]
	push 30
	pop rbx
.L6c7ef:
	vmovaps xmm0, xmmword ptr [rbp - 144]
	vandnps xmm1, xmm0, xmmword ptr [rbp - 112]
	vmovaps xmmword ptr [rbp - 144], xmm1
	test r14b, r14b
	je .L6cae4
	mov eax, dword ptr [rip + menu_frame_counter]
	cmp dword ptr [rip + is_frame_rate_high], 0
	push 60
	pop rcx
	cmovne ebx, ecx
	xor edx, edx
	div ebx
	cmp edx, 5
	jne .L6cae4
	mov rbx, qword ptr [rip + storm_job_table]
	mov byte ptr [rbp - 68], r15b
	mov rdi, rbx
	vzeroupper
	call get_job_rank
	push 3
	pop rsi
	mov rdi, rbx
	mov edx, eax
	call get_data_table_record_1517d9
	mov edx, dword ptr [rax]
	lea rdi, [rip + weather_data_2ecac0]
	add rdx, rbx
	lea rbx, [rip + weather_data_2ecaf0]
	mov rsi, rbx
	call append_string_capped
	lea rdx, [rip + data_2656b9]
	mov rdi, rax
	mov rsi, rbx
	call append_string_capped
	mov edx, dword ptr [rip + job_player_stats]
	push 1
	pop rcx
	mov rdi, rax
	mov rsi, rbx
	call format_number
	lea rdi, [rip + weather_data_24c3df]
	mov r14, rax
	call translate_text
	mov rdi, r14
	mov rsi, rbx
	mov rdx, rax
	call append_string_capped
	cmp dword ptr [rip + weather_int_2ec9b8], 0
	jne .L6c8df
	cmp dword ptr [rip + weather_int_2ec9d4], 0
	jne .L6c8df
	cmp dword ptr [rip + weather_int_2ec9f0], 0
	jne .L6c8df
	mov rbx, qword ptr [rip + storm_job_table]
	call pick_job_table_value
	mov rdi, rbx
	mov esi, eax
	call generate_job_offers
.L6c8df:
	lea rbx, [rip + job_offer_table]
	lea r12, [rip + weather_data_2ecb20]
	xor r14d, r14d
	lea r13, [rip + weather_data_2ecaf0]
.L6c8f7:
	cmp r14, 48
	je .L6c956
	cmp dword ptr [rbx + 8], 0
	lea r15, [r12 + 56]
	mov byte ptr [r14 + r13], 0
	je .L6c92f
	mov rdi, r12
	mov rsi, r15
	mov rdx, rbx
	call expand_message_template
	mov edx, dword ptr [rbx + 16]
	lea rsi, [r14 + r13 + 16]
	lea rdi, [r13 + r14]
	call format_money
	jmp .L6c949
.L6c92f:
	lea rdi, [rip + aTaken]
	call translate_text
	mov rdi, r12
	mov rsi, r15
	mov rdx, rax
	call append_string_capped
.L6c949:
	add r14, 16
	add rbx, 28
	mov r12, r15
	jmp .L6c8f7
.L6c956:
	cmp dword ptr [rip + data_2eca0c], 0
	mov byte ptr [rip + storm_value_text], 0
	je .L6c9aa
	lea rdi, [rip + aNoneTakeOneBel]
	lea rsi, [rip + storm_chase_intensity]
	lea rdx, [rip + chosen_job_offer]
	call expand_message_template
	vmovss xmm0, dword ptr [rip + int_2eca1c]
	cmp dword ptr [rip + chosen_job_offer], 2
	mov r15b, byte ptr [rbp - 68]
	jne .L6c9d5
	lea rdi, [rip + storm_value_text]
	lea rsi, [rip + weather_data_2ecc00]
	call format_short_number
	jmp .L6c9ef
.L6c9aa:
	lea rdi, [rip + aNoneTakeOneBel_0]
	call translate_text
	lea rdi, [rip + aNoneTakeOneBel]
	lea rsi, [rip + storm_chase_intensity]
	mov rdx, rax
	call append_string_capped
	mov r15b, byte ptr [rbp - 68]
	jmp .L6ca6d
.L6c9d5:
	lea rdi, [rip + storm_value_text]
	lea rsi, [rip + weather_data_2ecc00]
	xor ecx, ecx
	vcvttss2si rdx, xmm0
	call format_number
.L6c9ef:
	lea rsi, [rip + weather_data_2ecc00]
	lea rdx, [rip + text_2655f9]
	mov rdi, rax
	call append_string_capped
	cmp dword ptr [rip + chosen_job_offer], 2
	mov edx, dword ptr [rip + data_2eca0c]
	jne .L6ca29
	vcvtsi2ss xmm0, xmm15, edx
	lea rsi, [rip + weather_data_2ecc00]
	mov rdi, rax
	call format_short_number
	jmp .L6ca3a
.L6ca29:
	lea rsi, [rip + weather_data_2ecc00]
	mov rdi, rax
	xor ecx, ecx
	call format_number
.L6ca3a:
	cmp dword ptr [rip + data_2eca08], 2
	mov rbx, rax
	lea rax, [rip + a2StormsOrMoreL]
	lea rdi, [rip + aLastStorm]
	cmovge rdi, rax
	call translate_text
	lea rsi, [rip + weather_data_2ecc00]
	mov rdi, rbx
	mov rdx, rax
	call append_string_capped
.L6ca6d:
	vcvttss2si edx, dword ptr [rip + storm_job_score]
	lea rdi, [rip + weather_data_2ecc00]
	lea rsi, [rip + weather_data_2ecc18]
	call format_money
	mov edx, dword ptr [rip + storm_job_payout]
	lea rdi, [rip + weather_data_2ecc20]
	lea rsi, [rip + weather_data_2ecc30]
	call format_money
	mov edx, dword ptr [rip + storm_job_money_earned]
	lea rdi, [rip + weather_data_2ecc30]
	lea rsi, [rip + storm_job_money_earned]
	call format_money
	mov edx, dword ptr [rip + weather_data_2eca24]
	lea rdi, [rip + weather_data_2ecc44]
	lea rsi, [rip + int_2ecc50]
	push 1
	pop rcx
	call format_number
	inc dword ptr [rip + game_native_call_count]
	vmovaps xmm1, xmmword ptr [rbp - 144]
.L6cae4:
	cmp dword ptr [rip + storm_job_stage], 0
	je .L6cc05
.L6caf1:
	vaddss xmm0, xmm1, dword ptr [rip + storm_elapsed_seconds]
	vmovss dword ptr [rip + storm_elapsed_seconds], xmm0
	mov rbx, qword ptr [rip + storm_job_settings]
	mov r14, qword ptr [rip + storm_job_table]
	test byte ptr [rbx + 8], 1
	je .L6cb58
	vmulss xmm0, xmm1, dword ptr [rip + weather_int_240a14]
	lea rdi, [rip + weather_data_2ec0c8]
	vzeroupper
	call rotate_vector_2d
	vmovss xmm0, dword ptr [rip + weather_int_2ec0cc]
	lea rdi, [rip + storm_velocity_xy]
	vmulss xmm0, xmm0, dword ptr [rip + int_240afc]
	vmulss xmm0, xmm0, dword ptr [rbp - 144]
	call rotate_vector_2d
	vmovaps xmm1, xmmword ptr [rbp - 144]
.L6cb58:
	vmovss xmm0, dword ptr [rip + weather_long_2ec0d0]
	vsubss xmm0, xmm0, xmm1
	vxorps xmm1, xmm1, xmm1
	vucomiss xmm1, xmm0
	vmovss dword ptr [rip + weather_long_2ec0d0], xmm0
	jae .L6ccc4
.L6cb7a:
	mov eax, dword ptr [rip + weather_data_2ec0d4]
.L6cb80:
	vmovsd xmm2, qword ptr [rip + storm_velocity_xy]
	test eax, eax
	je .L6ce0b
	vmovsd xmm0, qword ptr [rip + weather_long_2ec0c0]
	vmovshdup xmm4, xmm2
	vmovshdup xmm3, xmm0
	vmulss xmm1, xmm4, xmm0
	vmulss xmm4, xmm4, xmm3
	vfmsub231ss xmm1, xmm2, xmm3
	vxorps xmm3, xmm3, xmm3
	vfmadd231ss xmm4, xmm0, xmm2
	vmovaps xmm2, xmmword ptr [rbp - 144]
	vmulss xmm2, xmm2, dword ptr [rip + int_240568]
	vucomiss xmm4, xmm3
	vbroadcastss xmm4, dword ptr [rip + int_2402b4]
	vxorps xmm4, xmm2, xmm4
	jbe .L6ce11
	vucomiss xmm2, xmm1
	jbe .L6ce11
	vucomiss xmm1, xmm4
	jbe .L6ce11
	vmovlps qword ptr [rip + storm_velocity_xy], xmm0
	and dword ptr [rip + weather_data_2ec0d4], 0
	jmp .L6ce33
.L6cc05:
	cmp dword ptr [rip + is_storm_job_finished], 0
	jne .L6cc7a
	cmp dword ptr [rip + storm_job_request], 0
	sete al
	or al, r15b
	test al, 1
	jne .L6cc7a
	vmovaps xmm0, xmmword ptr [rbp - 144]
	vaddss xmm0, xmm0, dword ptr [rip + storm_job_clock]
	vmovss dword ptr [rip + storm_job_clock], xmm0
	vmovss dword ptr [rbp - 64], xmm0
	mov rdi, qword ptr [rip + storm_job_table]
	mov edx, dword ptr [rip + storm_job_request]
	dec edx
	push 10
	pop rsi
	vzeroupper
	call get_data_table_record_1517d9
	mov eax, dword ptr [rax]
	vmovss xmm1, dword ptr [rbp - 64]
	vcvtsi2ss xmm0, xmm15, rax
	vmulss xmm0, xmm0, dword ptr [rip + int_240238]
	vucomiss xmm1, xmm0
	jbe .L6cc7a
	mov dword ptr [rip + is_storm_job_finished], 1
.L6cc7a:
	cmp dword ptr [rip + is_storm_job_finished], 0
	je .L6cfbe
	push 2
	pop rdi
	vzeroupper
	call take_button_press
	test eax, eax
	je .L6cfde
.L6cc9a:
	mov dword ptr [rip + is_storm_job_finished], 0
	lea rdi, [rip + aTheWeatherStat]
	and dword ptr [rip + storm_job_clock], 0
	call translate_text
	mov rdi, rax
	call show_refusal_message
	jmp .L6badf
.L6ccc4:
	mov rdi, r14
	mov rsi, rbx
	xor edx, edx
	xor r15d, r15d
	vzeroupper
	call scale_job_reward
	vmovss xmm1, dword ptr [rbx + 20]
	vmulss xmm0, xmm0, dword ptr [rip + int_23ff68]
	vmovss xmm2, dword ptr [rip + int_23ff08]
	mov qword ptr [rip + weather_long_2ec0d0], 1073741824
	vmulss xmm1, xmm1, dword ptr [rip + int_2403cc]
	vmaxss xmm0, xmm2, xmm0
	vmaxss xmm2, xmm1, xmm0
	vmovss xmm0, dword ptr [rip + storm_velocity_xy]
	vmovss xmm1, dword ptr [rip + weather_data_2ec0bc]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x69,0xa9,0x05,0x90,0xf3,0x27,0x00
.else
	.byte 0xc4,0xe2,0x69,0xa9,0x05,0x59,0xf2,0x27,0x00
.endif
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x69,0xa9,0x0d,0x8b,0xf3,0x27,0x00
.else
	.byte 0xc4,0xe2,0x69,0xa9,0x0d,0x54,0xf2,0x27,0x00
.endif
	vmovss dword ptr [rbp - 112], xmm2
	call is_point_excluded
	test eax, eax
	jne .L6cd54
	vmovss xmm0, dword ptr [rip + storm_position_xy]
	vmovss xmm1, dword ptr [rip + data_2ec0b4]
	call is_point_excluded
	test eax, eax
	je .L6cb7a
.L6cd54:
	push 8
	pop r12
.L6cd58:
	movzx ecx, word ptr [r14 + 84]
	mov eax, dword ptr [rip + weather_data_2ec0d4]
	cmp r15d, ecx
	jae .L6cb80
	test eax, eax
	jne .L6cb80
	mov rdi, r14
	mov esi, r12d
	mov edx, r15d
	call get_data_table_record_1517d9
	vmovss xmm1, dword ptr [rip + weather_data_2ec0bc]
	vmovss xmm2, dword ptr [rax]
	vmovss xmm3, dword ptr [rax + 4]
	vmovss xmm0, dword ptr [rip + storm_velocity_xy]
	vmulss xmm4, xmm1, xmm3
	vmulss xmm5, xmm2, xmm1
	vmovss xmm1, dword ptr [rip + data_2ec0b4]
	vfmadd231ss xmm5, xmm0, xmm3
	vfmsub231ss xmm4, xmm0, xmm2
	vmovss xmm3, dword ptr [rbp - 112]
	vmovss xmm0, dword ptr [rip + storm_position_xy]
	vmovss dword ptr [rbp - 64], xmm4
	vmovss dword ptr [rbp - 96], xmm5
	vfmadd231ss xmm0, xmm4, xmm3
	vfmadd231ss xmm1, xmm5, xmm3
	call is_point_excluded
	test eax, eax
	jne .L6ce03
	vmovss xmm0, dword ptr [rbp - 64]
	vmovss xmm1, dword ptr [rbp - 96]
	vmovss dword ptr [rip + weather_long_2ec0c0], xmm0
	vmovss dword ptr [rip + weather_data_2ec0c4], xmm1
	mov dword ptr [rip + weather_data_2ec0d4], 1
.L6ce03:
	inc r15d
	jmp .L6cd58
.L6ce0b:
	vmovaps xmm0, xmm2
	jmp .L6ce33
.L6ce11:
	vcmpltss xmm0, xmm1, xmm3
	lea rdi, [rip + storm_velocity_xy]
	vblendvps xmm0, xmm2, xmm4, xmm0
	vzeroupper
	call rotate_vector_2d
	vmovsd xmm0, qword ptr [rip + storm_velocity_xy]
.L6ce33:
	vbroadcastss xmm1, dword ptr [rbx + 20]
	vmovsd xmm3, qword ptr [rip + storm_position_xy]
	vbroadcastss xmm2, dword ptr [rbp - 144]
	vmulps xmm0, xmm0, xmm1
	vfmadd213ps xmm2, xmm0, xmm3
	vmovsd xmm0, qword ptr [rbp - 128]
	vmovlps qword ptr [rip + storm_position_xy], xmm2
	mov rbx, qword ptr [rip + storm_job_settings]
	vmovaps xmmword ptr [rbp - 112], xmm0
	vsubps xmm0, xmm0, xmm2
	mov rdi, rbx
	vmovaps xmmword ptr [rbp - 64], xmm0
	vmovss xmm0, dword ptr [rip + storm_elapsed_seconds]
	vzeroupper
	call get_remaining_time_fraction
	vmovaps xmm2, xmmword ptr [rbp - 64]
	vmovss dword ptr [rbp - 96], xmm0
	xor r14d, r14d
	vmulps xmm1, xmm2, xmm2
	vmovshdup xmm1, xmm1
	vfmadd231ss xmm1, xmm2, xmm2
	vsqrtss xmm2, xmm1, xmm1
	vmaxss xmm1, xmm0, dword ptr [rip + int_2403e8]
	vdivss xmm0, xmm2, xmm1
	vmovss dword ptr [rip + storm_distance_to_player], xmm2
	mov r15, qword ptr [rip + storm_job_table]
	vmovss dword ptr [rbp - 64], xmm0
.L6cec6:
	cmp r14d, 5
	je .L6ceea
	mov rdi, r15
	mov rsi, rbx
	mov edx, r14d
	call scale_job_reward
	vmovss xmm1, dword ptr [rbp - 64]
	vucomiss xmm1, xmm0
	jbe .L6ceea
	inc r14d
	jmp .L6cec6
.L6ceea:
	vxorps xmm0, xmm0, xmm0
	vucomiss xmm0, dword ptr [rbp - 96]
	mov dword ptr [rip + data_2ec144], r14d
	jae .L6cf8d
	mov eax, dword ptr [rip + job_weather_state]
	cmp r14d, 5
	setae cl
	test eax, eax
	setne dl
	or dl, cl
	jne .L6d432
	cmp dword ptr [GAME_DB96D30], 0
	jns .L6d652
	mov edi, GAME_DB96D10
	call get_unused_weather_hash
	mov edi, GAME_DB96D14
	mov dword ptr [rip + job_previous_weather], eax
	call get_unused_weather_hash
	mov dword ptr [rip + job_weather_hash], eax
	vmovss xmm0, dword ptr [GAME_DB96D18]
	vmovss dword ptr [rip + job_weather_blend], xmm0
	mov ecx, dword ptr [GAME_DB96D4C]
	mov dword ptr [rip + weather_type_set_by_menu], ecx
	test ecx, ecx
	js .L6d343
	mov edi, GAME_DB96D4C
	call get_unused_weather_hash
	vmovss xmm0, dword ptr [rip + job_weather_blend]
	mov ecx, eax
	mov eax, dword ptr [rip + job_weather_hash]
	jmp .L6d345
.L6cf8d:
	lea rdi, [rbp - 128]
	mov dword ptr [rip + is_storm_job_finished], 0
	call end_storm_job
	lea rdi, [rip + storm_chase_status_text]
	lea rsi, [rip + data_265828]
	call append_string
	inc dword ptr [rip + game_native_call_count]
	jmp .L6badf
.L6cfbe:
	vmovaps xmm0, xmmword ptr [rbp - 144]
	lea rdi, [rbp - 208]
	lea rsi, [rbp - 128]
	vzeroupper
	call update_storm_job
	jmp .L6badf
.L6cfde:
	mov edi, GAME_DB96D10
	call get_unused_weather_hash
	test eax, eax
	je .L6cc9a
	mov edi, GAME_DB96D14
	call get_unused_weather_hash
	test eax, eax
	je .L6cc9a
	cmp dword ptr [rip + weather_int_2ecc60], 0
	jle .L6db93
	mov r12d, dword ptr [rip + weather_int_2ecc60]
	dec r12d
.L6d019:
	push 6
	pop r14
	mov r15, qword ptr [rip + storm_job_table]
	push 1
	pop rsi
	mov rdi, r15
	mov edx, r12d
	mov dword ptr [rbp - 276], r12d
	call get_data_table_record_1517d9
	mov qword ptr [rip + storm_job_settings], rax
	movzx edi, word ptr [r15 + 156]
	call get_random_below_1049e0
	push 17
	pop rsi
	mov rdi, r15
	mov edx, eax
	call get_data_string
	vmovss xmm0, dword ptr [rbp - 128]
	xor r12d, r12d
	mov qword ptr [rip + storm_job_title_text], rax
	vmovss dword ptr [rbp - 164], xmm0
	vmovss xmm0, dword ptr [rbp - 124]
	vmovss dword ptr [rbp - 220], xmm0
	vxorps xmm0, xmm0, xmm0
	vmovss dword ptr [rbp - 216], xmm0
	vmovss dword ptr [rbp - 212], xmm0
.L6d092:
	cmp r12d, 31
	ja .L6d1dc
	test r14d, r14d
	je .L6d1dc
	lea rdi, [rbp - 352]
	lea rsi, [rbp - 400]
	call random_direction_2d
	mov edi, 600
	call get_random_below_1049e0
	mov eax, eax
	vmovss xmm1, dword ptr [rbp - 352]
	mov rdi, qword ptr [rip + storm_job_table]
	mov rsi, qword ptr [rip + storm_job_settings]
	xor edx, edx
	vcvtsi2ss xmm0, xmm15, rax
	vaddss xmm0, xmm0, dword ptr [rip + int_240688]
	vmovss dword ptr [rbp - 192], xmm1
	vmovaps xmm2, xmm0
	vfmadd213ss xmm2, xmm1, dword ptr [rbp - 164]
	vmovss xmm1, dword ptr [rbp - 400]
	vmovss dword ptr [rbp - 64], xmm2
	vmovss dword ptr [rbp - 160], xmm0
	vmovss dword ptr [rbp - 68], xmm1
	vfmadd213ss xmm0, xmm1, dword ptr [rbp - 220]
	vmovss dword ptr [rbp - 96], xmm0
	call scale_job_reward
	vmovss dword ptr [rbp - 112], xmm0
	vmovss xmm0, dword ptr [rbp - 64]
	vmovss xmm1, dword ptr [rbp - 96]
	call is_point_excluded
	vmovss xmm0, dword ptr [rbp - 112]
	vmovss xmm1, dword ptr [rbp - 96]
	mov r13d, eax
	vaddss xmm0, xmm0, dword ptr [rbp - 64]
	call is_point_excluded
	vmovss xmm0, dword ptr [rbp - 64]
	vmovss xmm1, dword ptr [rbp - 96]
	mov ebx, eax
	vsubss xmm0, xmm0, dword ptr [rbp - 112]
	add ebx, r13d
	call is_point_excluded
	vmovss xmm0, dword ptr [rbp - 112]
	mov r13d, eax
	vaddss xmm1, xmm0, dword ptr [rbp - 96]
	vmovss xmm0, dword ptr [rbp - 64]
	call is_point_excluded
	vmovss xmm0, dword ptr [rbp - 96]
	mov r15d, eax
	vsubss xmm1, xmm0, dword ptr [rbp - 112]
	vmovss xmm0, dword ptr [rbp - 64]
	add r15d, r13d
	add r15d, ebx
	call is_point_excluded
	add eax, r15d
	cmp eax, r14d
	cmovl r14d, eax
	jge .L6d1d4
	vmovss xmm1, dword ptr [rbp - 160]
	vmulss xmm0, xmm1, dword ptr [rbp - 192]
	vmovss dword ptr [rbp - 212], xmm0
	vmulss xmm0, xmm1, dword ptr [rbp - 68]
	vmovss dword ptr [rbp - 216], xmm0
.L6d1d4:
	inc r12d
	jmp .L6d092
.L6d1dc:
	vmovss xmm4, dword ptr [rbp - 216]
	vmovss xmm3, dword ptr [rbp - 212]
	vmovss xmm1, dword ptr [rip + int_23ffc8]
	mov edi, 1000
	lea r15, [rip + storm_velocity_xy]
	vaddss xmm2, xmm4, dword ptr [rbp - 220]
	vmulss xmm0, xmm4, xmm4
	vfmadd231ss xmm0, xmm3, xmm3
	vsqrtss xmm0, xmm0, xmm0
	vdivss xmm0, xmm1, xmm0
	vaddss xmm1, xmm3, dword ptr [rbp - 164]
	vmovss dword ptr [rip + storm_position_xy], xmm1
	vmovss xmm1, dword ptr [rip + int_23fd10]
	vmulss xmm3, xmm3, xmm0
	vmulss xmm0, xmm4, xmm0
	vmovss dword ptr [rip + data_2ec0b4], xmm2
	vmovss dword ptr [rip + storm_velocity_xy], xmm3
	vmovss dword ptr [rip + weather_data_2ec0bc], xmm0
	and qword ptr [rip + weather_long_2ec0c0], 0
	vmovlps qword ptr [rip + weather_data_2ec0c8], xmm1
	and qword ptr [rip + weather_long_2ec0d0], 0
	call get_random_below_1049e0
	mov eax, eax
	mov rdi, r15
	vcvtsi2ss xmm0, xmm15, rax
	vdivss xmm0, xmm0, dword ptr [rip + int_23fc90]
	vaddss xmm0, xmm0, dword ptr [rip + int_24022c]
	vmulss xmm0, xmm0, dword ptr [rip + int_2405d8]
	call rotate_vector_2d
	vmovss xmm0, dword ptr [rip + storm_job_score]
	movabs rax, 21474836481
	and qword ptr [rip + storm_elapsed_seconds], 0
	mov qword ptr [rip + storm_job_stage], rax
	mov eax, dword ptr [rip + storm_job_finished_state]
	and qword ptr [rip + long_2ec11c], 0
	and dword ptr [rip + long_2ec10c], 0
	dec eax
	vmovss dword ptr [rip + storm_job_start_time], xmm0
	cmp eax, 2
	jae .L6d2e3
	xor edi, edi
	xor esi, esi
	call replace_job_message
.L6d2e3:
	vmovss xmm0, dword ptr [rip + int_23ffcc]
	and dword ptr [rip + weather_int_2ec108], 0
	mov edx, dword ptr [rbp - 276]
	lea rdi, [rip + aStormSTypeDAtD]
	mov r9d, r14d
	xor eax, eax
	vmovlps qword ptr [rip + storm_countdown_values], xmm0
	and qword ptr [rip + weather_long_2ec130], 0
	vcvttss2si ecx, dword ptr [rip + storm_position_xy]
	vcvttss2si r8d, dword ptr [rip + data_2ec0b4]
	mov rsi, qword ptr [rip + storm_job_title_text]
	call write_log_line
	inc dword ptr [rip + game_script_call_count]
	vmovaps xmm1, xmmword ptr [rbp - 144]
	jmp .L6caf1
.L6d343:
	xor ecx, ecx
.L6d345:
	vmovss xmm1, dword ptr [rip + int_240138]
	mov dword ptr [rip + has_job_changed_weather], ecx
	vucomiss xmm1, xmm0
	jbe .L6d35f
	mov eax, dword ptr [rip + job_previous_weather]
.L6d35f:
	mov dword ptr [rip + int_2ec158], eax
	cmp byte ptr [GAME_D4B56B8], 0
	je .L6d37a
	vmovss xmm0, dword ptr [GAME_D4B56B0]
	jmp .L6d382
.L6d37a:
	vmovss xmm0, dword ptr [rip + int_23ffc8]
.L6d382:
	vmovss dword ptr [rip + weather_int_2ec160], xmm0
	vmovss xmm0, dword ptr [GAME_DB96F94]
	vmovss dword ptr [rip + weather_int_2ec164], xmm0
	cmp byte ptr [GAME_E090A10], 0
	je .L6d3b0
	vcvttss2si eax, dword ptr [GAME_E090A14]
	jmp .L6d3b3
.L6d3b0:
	push -1
	pop rax
.L6d3b3:
	mov dword ptr [rip + weather_int_2ec168], eax
	xor ebx, ebx
	lea r14, [rip + storm_job_table]
	movzx eax, byte ptr [GAME_E090A11]
	mov dword ptr [rip + weather_int_2ec16c], eax
.L6d3d0:
	cmp rbx, 3
	je .L6d3ea
	mov edi, ebx
	call get_weather_value_version
	mov dword ptr [r14 + 4*rbx + 216], eax
	inc rbx
	jmp .L6d3d0
.L6d3ea:
	cmp dword ptr [rip + job_previous_weather], 0
	setne al
	cmp dword ptr [rip + job_weather_hash], 0
	setne cl
	and cl, al
	movzx eax, cl
	movabs rcx, 21474836485
	mov dword ptr [rip + job_weather_state], eax
	and dword ptr [rip + weather_changed_elsewhere_bits], 0
	or dword ptr [rip + weather_int_2ec148], -1
	mov qword ptr [rip + storm_stage_pair], rcx
	mov dword ptr [rip + storm_strength_factor], 1065353216
.L6d432:
	test eax, eax
	je .L6d652
	vmovss xmm0, dword ptr [rip + storm_strength_factor]
	vmovss xmm1, dword ptr [rip + int_23fd10]
	vmovaps xmm3, xmmword ptr [rbp - 144]
	mov ecx, dword ptr [rip + weather_data_2ec0dc]
	mov r14d, dword ptr [rip + data_2ec144]
	vucomiss xmm1, xmm0
	seta dl
	cmp ecx, r14d
	setne al
	or al, dl
	cmp r14d, ecx
	jne .L6d478
	mov r14d, ecx
	jmp .L6d4a1
.L6d478:
	cmp r14d, dword ptr [rip + storm_stage_pair]
	je .L6d487
	vxorps xmm0, xmm0, xmm0
	jmp .L6d494
.L6d487:
	vsubss xmm2, xmm1, xmm0
	vcmpltss xmm0, xmm0, xmm1
	vandps xmm0, xmm0, xmm2
.L6d494:
	mov dword ptr [rip + storm_stage_pair], ecx
	mov dword ptr [rip + weather_data_2ec0dc], r14d
.L6d4a1:
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x61,0xb9,0x05,0xbe,0x30,0x1d,0x00
.else
	.byte 0xc4,0xe2,0x61,0xb9,0x05,0x03,0x34,0x1d,0x00
.endif
	vxorps xmm2, xmm2, xmm2
	vminss xmm1, xmm1, xmm0
	vcmpltss xmm0, xmm0, xmm2
	vandnps xmm0, xmm0, xmm1
	vmovss dword ptr [rip + storm_strength_factor], xmm0
	test al, al
	jne .L6d4df
	mov eax, dword ptr [rip + menu_frame_counter]
	mov ecx, 150
	xor edx, edx
	div ecx
	cmp edx, 7
	jne .L6d63d
.L6d4df:
	mov r15, qword ptr [rip + storm_job_table]
	mov edx, dword ptr [rip + storm_stage_pair]
	xor esi, esi
	vmovaps xmmword ptr [rbp - 64], xmm0
	mov rdi, r15
	call get_data_table_record_1517d9
	mov rdi, r15
	xor esi, esi
	mov edx, r14d
	mov rbx, rax
	call get_data_table_record_1517d9
	mov r14, rax
	mov rax, qword ptr [rip + storm_job_settings]
	vmovss xmm0, dword ptr [rax + 28]
	vmovss dword ptr [rbp - 96], xmm0
	call was_weather_changed_elsewhere
	test eax, eax
	jne .L6d55a
	cmp dword ptr [rip + has_job_changed_weather], 0
	je .L6d55a
	mov edi, dword ptr [rip + weather_data_2ec0dc]
	cmp dword ptr [rip + weather_int_2ec148], edi
	je .L6d589
	call get_job_setting_value
	mov edi, eax
	call set_weather_now
	mov eax, dword ptr [GAME_DB96D4C]
	mov dword ptr [rip + weather_type_set_by_menu], eax
	jmp .L6d589
.L6d55a:
	test eax, eax
	jne .L6d589
	mov edi, dword ptr [rip + storm_stage_pair]
	call get_job_setting_value
	mov edi, dword ptr [rip + weather_data_2ec0dc]
	mov r15d, eax
	call get_job_setting_value
	push 1
	pop rdx
	vmovaps xmm0, xmmword ptr [rbp - 64]
	mov edi, r15d
	mov esi, eax
	call set_weather_mix
.L6d589:
	mov eax, dword ptr [rip + weather_data_2ec0dc]
	xor edi, edi
	xor esi, esi
	mov dword ptr [rip + weather_int_2ec148], eax
	vmovss xmm0, dword ptr [rbx + 20]
	vmovss xmm1, dword ptr [r14 + 20]
	vsubss xmm1, xmm1, xmm0
	vfmadd132ss xmm1, xmm0, dword ptr [rbp - 64]
	vmulss xmm0, xmm1, dword ptr [rbp - 96]
	call apply_weather_value
	vmovss xmm1, dword ptr [rbx + 24]
	vmovss xmm0, dword ptr [r14 + 24]
	vsubss xmm0, xmm0, xmm1
	vfmadd132ss xmm0, xmm1, dword ptr [rbp - 64]
	push 1
	pop r15
	mov edi, r15d
	xor esi, esi
	call apply_weather_value
	vmovss xmm0, dword ptr [rbx + 16]
	vmovss xmm1, dword ptr [r14 + 16]
	vmovss xmm2, dword ptr [rbp - 96]
	vsubss xmm1, xmm1, xmm0
	vfmadd132ss xmm1, xmm0, dword ptr [rbp - 64]
	vmovss xmm0, dword ptr [rip + int_240980]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x69,0xa9,0x05,0x5e,0x29,0x1d,0x00
.else
	.byte 0xc4,0xe2,0x69,0xa9,0x05,0xa3,0x2c,0x1d,0x00
.endif
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x71,0xa9,0x05,0x29,0x2b,0x1d,0x00
.else
	.byte 0xc4,0xe2,0x71,0xa9,0x05,0x6e,0x2e,0x1d,0x00
.endif
	vmovss xmm1, dword ptr [rip + int_240a0c]
	vminss xmm0, xmm1, xmm0
	vcvttps2dq xmm0, xmm0
	vcvtdq2ps xmm0, xmm0
	push 2
	pop rdi
	mov esi, r15d
	call apply_weather_value
	vmovss xmm0, dword ptr [rip + storm_strength_factor]
	mov r14d, dword ptr [rip + weather_data_2ec0dc]
.L6d63d:
	cmp r14d, 5
	jne .L6d652
	vucomiss xmm0, dword ptr [rip + int_23fd10]
	jb .L6d652
	call restore_job_weather
.L6d652:
	mov r14, qword ptr [rip + storm_job_table]
	mov edx, dword ptr [rip + data_2ec144]
	xor esi, esi
	mov rdi, r14
	call get_data_table_record_1517d9
	vmovss xmm0, dword ptr [rax + 28]
	vxorps xmm1, xmm1, xmm1
	vucomiss xmm0, xmm1
	jbe .L6dc7c
	vmovss xmm0, dword ptr [rip + storm_strength_factor]
	vucomiss xmm0, dword ptr [rip + int_240138]
	jbe .L6dc7c
	vmovss xmm0, dword ptr [rip + weather_data_2ec0f4]
	vsubss xmm0, xmm0, dword ptr [rbp - 144]
	vucomiss xmm1, xmm0
	vmovss dword ptr [rip + weather_data_2ec0f4], xmm0
	jb .L6dc7c
	mov edi, 200
	mov rbx, rax
	call get_random_below_1049e0
	mov eax, eax
	lea rdi, [rbp - 172]
	lea rsi, [rbp - 168]
	vcvtsi2ss xmm0, xmm15, rax
	vaddss xmm0, xmm0, dword ptr [rip + int_240238]
	vmovaps xmmword ptr [rbp - 64], xmm0
	call random_direction_2d
	lea r14, [rbp - 412]
	lea rdi, [rbp - 232]
	mov rsi, r14
	call get_camera_position_rotation
	vmovss xmm1, dword ptr [r14 + 4]
	vmovss xmm0, dword ptr [r14]
	vmovss xmm3, dword ptr [rip + int_23fd10]
	cmp dword ptr [rip + storm_passed_count], 2
	vmulss xmm2, xmm1, xmm1
	vfmadd231ss xmm2, xmm0, xmm0
	vsqrtss xmm2, xmm2, xmm2
	vaddss xmm2, xmm2, dword ptr [rip + int_240a60]
	vdivss xmm2, xmm3, xmm2
	vmulss xmm0, xmm0, xmm2
	vmulss xmm1, xmm1, xmm2
	vmovss dword ptr [r14], xmm0
	vmovss dword ptr [r14 + 4], xmm1
	jl .L6dbf2
	vmovss dword ptr [rbp - 160], xmm1
	vmovss dword ptr [rbp - 96], xmm0
	push 100
	pop rdi
	call get_random_below_1049e0
	cmp eax, 64
	ja .L6d7d9
	mov edi, 1000
	call get_random_below_1049e0
	mov eax, eax
	vmovss xmm2, dword ptr [rbp - 96]
	vmovss xmm3, dword ptr [rbp - 160]
	vcvtsi2ss xmm0, xmm15, rax
	vdivss xmm0, xmm0, dword ptr [rip + int_23fc90]
	vaddss xmm0, xmm0, dword ptr [rip + int_24022c]
	vmulss xmm0, xmm0, dword ptr [rip + int_24099c]
	vmovaps xmm1, xmm0
	vfmadd213ss xmm0, xmm2, xmm3
	vfnmadd213ss xmm1, xmm3, xmm2
	vmovss xmm3, dword ptr [rip + int_23fd10]
	vmulss xmm2, xmm0, xmm0
	vfmadd231ss xmm2, xmm1, xmm1
	vsqrtss xmm2, xmm2, xmm2
	vdivss xmm2, xmm3, xmm2
	vmulss xmm1, xmm1, xmm2
	vmulss xmm0, xmm0, xmm2
	vmovss dword ptr [rbp - 172], xmm1
	vmovss dword ptr [rbp - 168], xmm0
.L6d7d9:
	mov eax, dword ptr [rip + storm_passed_count]
	cmp eax, 2
	jl .L6dbf2
	vmovss xmm0, dword ptr [rbp - 160]
	vmovss xmm1, dword ptr [rbp - 96]
	vmulss xmm0, xmm0, dword ptr [rbp - 168]
	vfmadd132ss xmm1, xmm0, dword ptr [rbp - 172]
	vucomiss xmm1, dword ptr [rip + weather_int_2402d8]
	jbe .L6dbf2
	mov rcx, qword ptr [rip + storm_job_settings]
	vmovss xmm0, dword ptr [rip + storm_distance_to_player]
	vmovss xmm1, dword ptr [rip + int_240a74]
	lea rdx, [rbp - 272]
	mov r15, qword ptr [rip + storm_job_table]
	lea rdi, [rip + aMoneyShot]
	mov qword ptr [rdx], rcx
	mov ecx, dword ptr [rip + data_2ec144]
	mov dword ptr [rdx + 8], ecx
	mov dword ptr [rdx + 12], eax
	mov dword ptr [rdx + 16], 1
	vmovss dword ptr [rdx + 20], xmm0
	vmovlps qword ptr [rdx + 24], xmm1
	and qword ptr [rdx + 32], 0
	call translate_text
	lea rdi, [rip + aLightning]
	mov qword ptr [rbp - 96], rax
	call translate_text
	lea rdi, [rip + aMAwayCaughtOnC]
	mov r13, rax
	call translate_text
	inc dword ptr [rip + int_2ec1b0]
	vmovss xmm1, dword ptr [rip + int_23ff68]
	lea r12, [rbp - 280]
	lea rdi, [rbp - 352]
	mov rdx, r13
	mov qword ptr [rbp - 112], rax
	vmovss xmm0, dword ptr [rip + storm_job_score]
	mov rsi, r12
	vaddss xmm0, xmm0, dword ptr [rip + int_23fd8c]
	vmovss dword ptr [rip + storm_job_score], xmm0
	vmovss xmm0, dword ptr [rip + storm_intensity_level]
	vaddss xmm0, xmm0, dword ptr [rip + int_23ff64]
	vminss xmm0, xmm1, xmm0
	vmovss dword ptr [rip + storm_intensity_level], xmm0
	call append_string_capped
	lea rdx, [rip + data_265711]
	mov rdi, rax
	mov rsi, r12
	call append_string_capped
	mov rdi, rax
	mov rsi, r12
	xor ecx, ecx
	vcvttss2si rdx, dword ptr [rbp - 64]
	xor r14d, r14d
	call format_number
	mov rdx, qword ptr [rbp - 112]
	mov rdi, rax
	mov rsi, r12
	call append_string_capped
	mov rdx, qword ptr [rbp - 96]
	lea r12, [rbp - 352]
	lea r13, [rbp - 400]
	mov rdi, r13
	mov rsi, r12
	call append_string_capped
	lea rdx, [rip + text_26511b]
	mov rdi, rax
	mov rsi, r12
	call append_string_capped
	mov rdi, rax
	mov rsi, r12
	mov edx, 500
	xor ecx, ecx
	call format_number
	vmovss xmm0, dword ptr [rip + int_24033c]
	mov rdi, r13
	lea rsi, [rbp - 352]
	call push_job_message
	push 4
	pop r12
	push 2
	pop r13
.L6d97f:
	cmp r14d, 2
	ja .L6dbe8
	cmp dword ptr [rip + int_2ec1b4], 0
	je .L6dbe8
	mov rdi, r15
	lea rsi, [rbp - 272]
	mov edx, r12d
	mov ecx, r13d
	xor r8d, r8d
	call generate_chat_line
	inc r14d
	jmp .L6d97f
.L6d9b3:
	vmovss xmm0, dword ptr [rip + weather_int_240a78]
	vucomiss xmm0, xmm1
	jbe .L6dab4
	cmp dword ptr [rip + weather_data_2ec900], 0
	jne .L6dab4
	vmovss xmm0, dword ptr [rip + int_23fd88]
	lea rdi, [rip + storm_target_position]
	lea rsi, [rip + storm_road_spawn_point]
	lea rdx, [rbp - 232]
	vmovss dword ptr [rbp - 64], xmm1
	call find_road_spawn_point
	vmovss xmm1, dword ptr [rbp - 64]
	test eax, eax
	je .L6dab4
	mov rdi, qword ptr [rip + storm_job_table]
	push 14
	pop rsi
	xor edx, edx
	call get_data_table_record_1517d9
	vmovss xmm0, dword ptr [rbp - 232]
	mov esi, 255
	vmovss xmm1, dword ptr [rip + int_2405d4]
	lea rdi, [rip + aStranded]
	lea rbx, [rip + storm_target_position]
	vmulss xmm0, xmm0, dword ptr [rip + int_23ff04]
	vcvttss2si ecx, xmm0
	lea edx, [rcx + 64]
	and ecx, esi
	and edx, esi
	vmovss xmm0, dword ptr [rax + 4*rdx]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x71,0xa9,0x05,0xb9,0xee,0x27,0x00
.else
	.byte 0xc4,0xe2,0x71,0xa9,0x05,0x82,0xed,0x27,0x00
.endif
	vmovss dword ptr [rip + storm_target_position], xmm0
	vmovss xmm0, dword ptr [rax + 4*rcx]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x71,0xa9,0x05,0xa7,0xee,0x27,0x00
.else
	.byte 0xc4,0xe2,0x71,0xa9,0x05,0x70,0xed,0x27,0x00
.endif
	vmovss dword ptr [rip + data_2ec90c], xmm0
	vmovss xmm0, dword ptr [rip + weather_int_2ec91c]
	vmovss dword ptr [rip + storm_target_height], xmm0
	mov dword ptr [rip + weather_data_2ec900], 1
	call translate_text
	lea rdi, [rip + storm_job_blip]
	mov rsi, rbx
	mov edx, 3510586524
	mov rcx, rax
	call update_job_blip
	vmovss xmm1, dword ptr [rbp - 64]
.L6dab4:
	vmovss xmm0, dword ptr [rip + int_24080c]
	vucomiss xmm0, xmm1
	jbe .L6c7e4
	cmp dword ptr [rip + weather_data_2ec900], 0
	je .L6c7e4
	cmp dword ptr [rip + ped_spawn_request_state], 0
	jne .L6c7e4
	vmovss xmm2, dword ptr [rip + storm_target_height]
	mov rax, qword ptr [rip + storm_target_position]
	vmovss xmm0, dword ptr [rip + storm_target_position]
	vmovss xmm1, dword ptr [rip + data_2ec90c]
	lea rbx, [rbp - 352]
	lea r14, [rip + storm_target_height]
	vaddss xmm2, xmm2, dword ptr [rip + int_2405d4]
	mov rdi, rbx
	mov qword ptr [rip + long_2ecab0], rax
	mov eax, dword ptr [rip + storm_target_height]
	mov dword ptr [rip + int_2ecab8], eax
	call get_ground_height_at
	cmp eax, 2
	cmove r14, rbx
	mov rbx, qword ptr [rip + storm_job_table]
	vmovss xmm0, dword ptr [r14]
	vaddss xmm0, xmm0, dword ptr [rip + int_23fd10]
	vmovss dword ptr [rip + int_2ecab8], xmm0
	movzx edi, word ptr [rbx + 108]
	dec edi
	call get_random_below_1049e0
	lea edx, [rax + 1]
	push 11
	pop rsi
	mov rdi, rbx
	call get_data_table_record_1517d9
	mov rdi, qword ptr [rax]
	push 1
	pop rsi
	push 8
	pop rdx
	xor ecx, ecx
	call request_ped_spawn
	test eax, eax
	je .L6c7e4
	mov dword ptr [rip + storm_job_finished_state], 2
	jmp .L6ed23
.L6db93:
	mov r14, qword ptr [rip + storm_job_table]
	mov edi, 10000
	call get_random_below_1049e0
	mov ebx, eax
	call pick_job_table_value
	mov ecx, dword ptr [r14 + 28]
	cmp cx, 16
	push 16
	pop rdx
	cmovb edx, ecx
	mov dword ptr [rbp - 160], ebx
	mov dword ptr [rbp - 96], eax
	test eax, eax
	js .L6e870
	vcvtsi2ss xmm0, xmm15, eax
	jmp .L6e878
.L6dbd3:
	cmp dword ptr [rip + ped_spawn_request_state], 0
	je .L6e936
	push 2
	pop rax
	jmp .L6e95b
.L6dbe8:
	vmovsd xmm0, qword ptr [rbp - 128]
	vmovaps xmmword ptr [rbp - 112], xmm0
.L6dbf2:
	vmovss xmm0, dword ptr [rbp - 172]
	vbroadcastss xmm1, dword ptr [rbp - 64]
	lea rsi, [rbp - 352]
	vinsertps xmm0, xmm0, dword ptr [rbp - 168], 16
	vfmadd213ps xmm1, xmm0, xmmword ptr [rbp - 112]
	vmovss xmm0, dword ptr [rbp - 120]
	vmovlhps xmm0, xmm1, xmm0
	vmovaps xmmword ptr [rsi], xmm0
	push 2
	pop rdx
	mov edi, NATIVE_FORCE_LIGHTNING_STRIKE_AT_COORDS
	call call_native_no_result_buffer
	mov rax, qword ptr [rip + storm_job_settings]
	vmovss xmm0, dword ptr [rbx + 28]
	mov edi, 800
	vmulss xmm0, xmm0, dword ptr [rax + 32]
	vmovss dword ptr [rbp - 64], xmm0
	call get_random_below_1049e0
	mov eax, eax
	vcvtsi2ss xmm0, xmm15, rax
	vdivss xmm0, xmm0, dword ptr [rip + int_23fc90]
	vaddss xmm0, xmm0, dword ptr [rip + int_23ff64]
	vmulss xmm0, xmm0, dword ptr [rbp - 64]
	vmovss dword ptr [rip + weather_data_2ec0f4], xmm0
	mov r14, qword ptr [rip + storm_job_table]
.L6dc7c:
	mov rbx, qword ptr [rip + storm_job_settings]
	mov rdi, r14
	xor edx, edx
	mov rsi, rbx
	call scale_job_reward
	vmovss xmm3, dword ptr [rip + storm_distance_to_player]
	vmovss xmm1, dword ptr [rip + int_23fd10]
	vmovss dword ptr [rbp - 160], xmm0
	vucomiss xmm0, xmm3
	vmovaps xmm0, xmm1
	jae .L6dd16
	push 1
	pop rdx
	mov rdi, r14
	mov rsi, rbx
	vmovss dword ptr [rbp - 64], xmm3
	call scale_job_reward
	vmovss xmm2, dword ptr [rbp - 160]
	vmovss xmm3, dword ptr [rbp - 64]
	vsubss xmm1, xmm3, xmm2
	vsubss xmm0, xmm0, xmm2
	vdivss xmm0, xmm1, xmm0
	vmovss xmm1, dword ptr [rip + int_23fd10]
	vminss xmm2, xmm1, xmm0
	vsubss xmm1, xmm1, xmm2
	vmulss xmm1, xmm1, dword ptr [rip + int_23ff64]
	vxorps xmm2, xmm2, xmm2
	vcmpltss xmm0, xmm0, xmm2
	vbroadcastss xmm2, dword ptr [rip + int_23ff64]
	vblendvps xmm0, xmm1, xmm2, xmm0
	vmovss xmm1, dword ptr [rip + int_23fd10]
.L6dd16:
	vmovaps xmmword ptr [rbp - 64], xmm0
	vdivss xmm0, xmm1, xmm3
	vbroadcastss xmm2, dword ptr [rip + int_23fd10]
	vcmpltss xmm1, xmm1, xmm3
	vbroadcastss xmm3, dword ptr [rip + int_24071c]
	lea rdi, [rbp - 208]
	lea rsi, [rbp - 272]
	vblendvps xmm0, xmm2, xmm0, xmm1
	vmovsd xmm1, qword ptr [rip + storm_position_xy]
	vmovaps xmm2, xmmword ptr [rbp - 112]
	vbroadcastss xmm0, xmm0
	vsubps xmm1, xmm2, xmm1
	vmulps xmm2, xmm0, xmm1
	vshufps xmm0, xmm2, xmm2, 225
	vmovaps xmmword ptr [rbp - 112], xmm2
	vmulps xmm0, xmm0, xmm3
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x69,0xb8,0x05,0xf5,0x44,0x1d,0x00
.else
	.byte 0xc4,0xe2,0x69,0xb8,0x05,0x1e,0x48,0x1d,0x00
.endif
	vmovaps xmmword ptr [rbp - 96], xmm0
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [rbp - 352], ymm0
	mov r14d, dword ptr [rbx + 8]
	vzeroupper
	call get_ped_vehicle
	vmovss xmm0, dword ptr [rip + weather_int_2ec108]
	vmovaps xmm4, xmmword ptr [rbp - 144]
	mov rbx, rax
	vsubss xmm0, xmm0, xmm4
	vmovss dword ptr [rip + weather_int_2ec108], xmm0
	test r14b, 1
	jne .L6ddd3
	vmovaps xmm5, xmmword ptr [rbp - 64]
	xor eax, eax
	vucomiss xmm5, dword ptr [rip + int_240138]
	setae al
	add eax, eax
	jmp .L6de07
.L6ddd3:
	vmovss xmm0, dword ptr [rip + storm_distance_to_player]
	vmovss xmm1, dword ptr [rip + weather_int_240a78]
	vmovaps xmm5, xmmword ptr [rbp - 64]
	vucomiss xmm1, xmm0
	jbe .L6ddf3
	push 1
	pop rax
	jmp .L6de07
.L6ddf3:
	vmovss xmm1, dword ptr [rip + int_240688]
	xor eax, eax
	vucomiss xmm1, xmm0
	seta al
	lea eax, [rax + 2*rax]
.L6de07:
	vmovaps xmm0, xmmword ptr [rbp - 96]
	vbroadcastss xmm1, dword ptr [rip + weather_int_240684]
	mov dword ptr [rip + storm_job_mode], eax
	test dword ptr [rip + storm_job_mode], 1
	vmulps xmm6, xmm0, xmm1
	je .L6de98
	cmp dword ptr [rip + is_weapon_test_blocked], 0
	jne .L6de98
	vmovss xmm0, dword ptr [rbp - 160]
	mov rax, qword ptr [rip + storm_job_settings]
	vdivss xmm0, xmm0, dword ptr [rip + int_240788]
	vmovss dword ptr [rip + storm_chase_intensity], xmm0
	vmovss xmm0, dword ptr [rip + storm_position_xy]
	vmovss dword ptr [rip + int_2ecc70], xmm0
	vmovss xmm0, dword ptr [rip + data_2ec0b4]
	vmovss dword ptr [rip + int_2ecc74], xmm0
	vmovss xmm0, dword ptr [rax + 20]
	vmulss xmm1, xmm0, dword ptr [rip + storm_velocity_xy]
	vmulss xmm0, xmm0, dword ptr [rip + weather_data_2ec0bc]
	vmovss dword ptr [rip + int_2ecc78], xmm1
	vmovss dword ptr [rip + int_2ecc7c], xmm0
.L6de98:
	vmovss xmm1, dword ptr [rip + int_23fd18]
	mov eax, dword ptr [rbp - 120]
	mov rdx, qword ptr [rbp - 128]
	mov ecx, dword ptr [rip + data_2ec134]
	vshufps xmm0, xmm6, xmm6, 225
	vmovshdup xmm7, xmm6
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x51,0xa9,0x0d,0x4d,0x2b,0x1d,0x00
.else
	.byte 0xc4,0xe2,0x51,0xa9,0x0d,0x8e,0x2e,0x1d,0x00
.endif
	mov dword ptr [rip + weather_int_2ecc88], eax
	mov qword ptr [rip + tornado_center_position], rdx
	vmovlps qword ptr [rip + tornado_direction_vector], xmm0
	vmovss dword ptr [rip + weather_int_2ecc94], xmm1
	test ecx, ecx
	je .L6df57
	inc ecx
	mov dword ptr [rip + data_2ec134], ecx
	cmp ecx, 8
	jne .L6df4d
	vmovss xmm2, dword ptr [rip + int_240a0c]
	vmovaps xmm1, xmmword ptr [rbp - 112]
	vmovss xmm3, dword ptr [rip + int_240058]
	lea rdi, [rbp - 208]
	xor esi, esi
	vmovaps xmmword ptr [rbp - 96], xmm6
	vmovaps xmmword ptr [rbp - 112], xmm7
	vmulss xmm0, xmm7, xmm2
	vmulss xmm4, xmm6, xmm2
	vfmadd231ss xmm0, xmm1, xmm3
	vmovshdup xmm1, xmm1
	vfmadd213ss xmm1, xmm3, xmm4
	call set_entity_velocity
	vmovaps xmm7, xmmword ptr [rbp - 112]
	vmovaps xmm6, xmmword ptr [rbp - 96]
	vmovaps xmm5, xmmword ptr [rbp - 64]
	vmovaps xmm4, xmmword ptr [rbp - 144]
	mov ecx, dword ptr [rip + data_2ec134]
.L6df4d:
	xor eax, eax
	cmp ecx, 61
	cmovl eax, ecx
	jmp .L6df59
.L6df57:
	xor eax, eax
.L6df59:
	mov dword ptr [rip + data_2ec134], eax
	test r14b, 1
	jne .L6e2a7
	vucomiss xmm5, dword ptr [rip + int_240980]
	jb .L6e08e
	vmovss xmm0, dword ptr [rip + int_2402cc]
	vbroadcastss xmm1, dword ptr [rip + int_240568]
	vbroadcastss xmm2, dword ptr [rip + int_23fd10]
	vcmpless xmm0, xmm0, xmm5
	vblendvps xmm0, xmm1, xmm2, xmm0
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x59,0xad,0x05,0x5b,0xe1,0x27,0x00
.else
	.byte 0xc4,0xe2,0x59,0xad,0x05,0x24,0xe0,0x27,0x00
.endif
	vxorps xmm1, xmm1, xmm1
	vucomiss xmm1, xmm0
	vmovss dword ptr [rip + storm_countdown_values], xmm0
	jb .L6e08e
	push 80
	pop rdi
	vmovaps xmmword ptr [rbp - 96], xmm6
	vmovaps xmmword ptr [rbp - 112], xmm7
	call get_random_below_1049e0
	mov eax, eax
	vmovss xmm1, dword ptr [rip + int_240764]
	vcvtsi2ss xmm0, xmm15, rax
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x79,0xa9,0x0d,0x97,0x2a,0x1d,0x00
.else
	.byte 0xc4,0xe2,0x79,0xa9,0x0d,0xd8,0x2d,0x1d,0x00
.endif
	vmovaps xmm0, xmmword ptr [rbp - 64]
	vmulss xmm0, xmm0, dword ptr [rip + int_240660]
	vcvttss2si rax, xmm0
	vsubss xmm0, xmm0, dword ptr [rip + int_240254]
	vmovss dword ptr [rip + storm_countdown_values], xmm1
	mov dword ptr [rip + data_2ec104], 1068708659
	mov dword ptr [rip + weather_long_2ec130], 1
	and qword ptr [rsp], 0
	mov rcx, rax
	sar rcx, 63
	vcvttss2si r8, xmm0
	and r8, rcx
	or r8, rax
	push 3
	pop rsi
	mov edi, NATIVE_SET_CONTROL_SHAKE
	mov ecx, 900
	xor edx, edx
	xor r9d, r9d
	call call_native_with_arguments
	vmovaps xmm0, xmmword ptr [rbp - 64]
	and qword ptr [rsp], 0
	vmulss xmm0, xmm0, dword ptr [rip + int_2407e0]
	vmovd ecx, xmm0
	push 2
	pop rsi
	mov edi, NATIVE_SHAKE_GAMEPLAY_CAM
	mov edx, 147211845
	xor r8d, r8d
	xor r9d, r9d
	call call_native_with_arguments
	vmovaps xmm7, xmmword ptr [rbp - 112]
	vmovaps xmm6, xmmword ptr [rbp - 96]
	vmovaps xmm5, xmmword ptr [rbp - 64]
	vmovaps xmm4, xmmword ptr [rbp - 144]
.L6e08e:
	vmovss xmm0, dword ptr [rip + data_2ec104]
	vxorps xmm1, xmm1, xmm1
	vucomiss xmm0, xmm1
	jbe .L6e0d9
	vsubss xmm0, xmm0, xmm4
	vmovss xmm1, dword ptr [rip + int_23fd10]
	vmovss dword ptr [rip + data_2ec104], xmm0
	vdivss xmm0, xmm0, dword ptr [rip + int_2402d0]
	vaddss xmm0, xmm0, xmm1
	vmulss xmm2, xmm0, dword ptr [rip + int_24033c]
	vsubss xmm3, xmm1, xmm0
	vcmpltss xmm0, xmm0, xmm1
	vmulss xmm2, xmm2, xmm3
	vandps xmm1, xmm0, xmm2
.L6e0d9:
	cmp dword ptr [rip + weather_long_2ec130], 0
	setne al
	vucomiss xmm1, dword ptr [rip + int_24006c]
	seta r14b
	and r14b, al
	test rbx, rbx
	je .L6e33c
	vmovss xmm0, dword ptr [rip + int_240858]
	vucomiss xmm0, xmm5
	ja .L6e3ce
	mov eax, dword ptr [rip + menu_frame_counter]
	xor r15d, r15d
	push 3
	pop rcx
	xor edx, edx
	div ecx
	test edx, edx
	jne .L6e3ce
	vmovaps xmm0, xmmword ptr [rbp - 272]
	lea rsi, [rbp - 400]
	vmovaps xmmword ptr [rbp - 112], xmm7
	vmovaps xmmword ptr [rbp - 96], xmm6
	vmovaps xmmword ptr [rsi], xmm0
	and qword ptr [rsi + 16], 0
	push 3
	pop rdx
	lea rbx, [rbp - 352]
	mov edi, NATIVE_GET_ENTITY_VELOCITY
	vmovaps xmmword ptr [rbp - 160], xmm1
	mov rcx, rbx
	call call_native_with_result
	vmovss xmm6, dword ptr [rbx + 4]
	vmovss xmm7, dword ptr [rbx]
	vmovss xmm2, dword ptr [rbx + 8]
	vmovss xmm1, dword ptr [rip + int_23fd10]
	vmovaps xmm8, xmmword ptr [rbp - 160]
	vmovaps xmm4, xmmword ptr [rbp - 64]
	mov eax, dword ptr [rip + weather_long_2ec130]
	vmulss xmm5, xmm4, dword ptr [rip + int_2405d8]
	and eax, 1
	vmulss xmm0, xmm6, xmm6
	vfmadd231ss xmm0, xmm7, xmm7
	vfmadd231ss xmm0, xmm2, xmm2
	vsqrtss xmm0, xmm0, xmm0
	vaddss xmm0, xmm0, dword ptr [rip + int_23fc0c]
	vdivss xmm0, xmm0, dword ptr [rip + int_23fc14]
	vminss xmm3, xmm1, xmm0
	vxorps xmm1, xmm1, xmm1
	vcmpltss xmm0, xmm0, xmm1
	vandnps xmm0, xmm0, xmm3
	vmovss xmm3, dword ptr [rip + int_23ff68]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x39,0xa9,0x1d,0xfe,0x1d,0x1d,0x00
.else
	.byte 0xc4,0xe2,0x39,0xa9,0x1d,0x43,0x21,0x1d,0x00
.endif
	vmulss xmm3, xmm5, xmm3
	vmulss xmm5, xmm3, dword ptr [rip + int_2407dc]
	test r14b, r14b
	je .L6e1f7
	vmulss xmm1, xmm4, dword ptr [rip + int_240780]
.L6e1f7:
	vmovaps xmm4, xmmword ptr [rbp - 144]
	cmovne eax, r15d
	mov dword ptr [rip + weather_long_2ec130], eax
	mov edx, dword ptr [rip + storm_hit_state]
	vmovaps xmm3, xmm4
	vfmadd213ss xmm3, xmm5, xmm1
	vmulss xmm5, xmm3, xmm0
	test edx, edx
	je .L6e272
	mov rdi, qword ptr [rip + storm_job_table]
	dec edx
	push 2
	pop rsi
	vmovss dword ptr [rbp - 64], xmm2
	vmovss dword ptr [rbp - 160], xmm6
	vmovss dword ptr [rbp - 192], xmm7
	vmovss dword ptr [rbp - 68], xmm5
	call get_data_table_record_1517d9
	vmovss xmm5, dword ptr [rbp - 68]
	vmovss xmm7, dword ptr [rbp - 192]
	vmovss xmm6, dword ptr [rbp - 160]
	vmovss xmm2, dword ptr [rbp - 64]
	vmovaps xmm4, xmmword ptr [rbp - 144]
	vmulss xmm5, xmm5, dword ptr [rax + 20]
.L6e272:
	vmovaps xmm1, xmmword ptr [rbp - 96]
	vmovaps xmm0, xmmword ptr [rbp - 112]
	vxorps xmm3, xmm3, xmm3
	vucomiss xmm5, xmm3
	jbe .L6e3ce
	vfmadd213ss xmm0, xmm5, xmm7
	vfmadd213ss xmm1, xmm5, xmm6
	lea rdi, [rbp - 272]
	xor esi, esi
	call set_entity_velocity
	jmp .L6e32f
.L6e2a7:
	test rbx, rbx
	jne .L6e3ce
	test eax, eax
	jne .L6e3ce
	vxorps xmm0, xmm0, xmm0
	vucomiss xmm0, dword ptr [rip + weather_int_2ec108]
	jb .L6e3ce
	vmovss xmm0, dword ptr [rbp - 160]
	vmulss xmm0, xmm0, dword ptr [rip + int_240980]
	vucomiss xmm0, dword ptr [rip + storm_distance_to_player]
	jbe .L6e3ce
	lea rdi, [rbp - 208]
	mov esi, 4000
	call set_ped_packed_value
	mov dword ptr [rip + data_2ec134], 1
	mov dword ptr [rip + weather_int_2ec108], 1110704128
	and qword ptr [rsp], 0
	push 3
	pop rsi
	mov edi, NATIVE_SET_CONTROL_SHAKE
	mov ecx, 900
	mov r8d, 255
	xor edx, edx
	xor r9d, r9d
	call call_native_with_arguments
.L6e32f:
	vmovaps xmm4, xmmword ptr [rbp - 144]
	jmp .L6e3ce
.L6e33c:
	vxorps xmm0, xmm0, xmm0
	vucomiss xmm0, dword ptr [rip + weather_int_2ec108]
	setae al
	and al, r14b
	cmp al, 1
	jne .L6e3b7
	push 100
	pop rdi
	call get_random_below_1049e0
	vmovaps xmm2, xmmword ptr [rbp - 64]
	vmovss xmm1, dword ptr [rip + int_2402cc]
	vbroadcastss xmm3, dword ptr [rip + weather_int_23fe9c]
	vmovaps xmm4, xmmword ptr [rbp - 144]
	vmulss xmm0, xmm2, dword ptr [rip + int_23fc14]
	vcmpless xmm1, xmm1, xmm2
	vblendvps xmm0, xmm0, xmm3, xmm1
	vcvttss2si rcx, xmm0
	cmp eax, ecx
	jae .L6e3b7
	lea rdi, [rbp - 208]
	mov esi, 2500
	call set_ped_packed_value
	vmovaps xmm4, xmmword ptr [rbp - 144]
	mov dword ptr [rip + weather_int_2ec108], 1096810496
.L6e3b7:
	mov eax, dword ptr [rip + weather_long_2ec130]
	xor ecx, ecx
	and eax, 1
	test r14b, r14b
	cmove ecx, eax
	mov dword ptr [rip + weather_long_2ec130], ecx
.L6e3ce:
	lea rdi, [rbp - 208]
	lea rsi, [rbp - 128]
	vmovaps xmm0, xmm4
	call update_storm_job
	mov eax, dword ptr [rip + menu_frame_counter]
	xor edx, edx
	push 60
	pop rcx
	div ecx
	cmp edx, 11
	jne .L6badf
	vmovsd xmm0, qword ptr [rip + storm_position_xy]
	vmovss xmm2, dword ptr [rip + int_23fc90]
	lea rdi, [rbp - 232]
	vmovshdup xmm1, xmm0
	vmovsd qword ptr [rbp - 272], xmm0
	vmovaps xmmword ptr [rbp - 64], xmm0
	call get_ground_height_at
	vxorps xmm0, xmm0, xmm0
	test eax, eax
	je .L6e435
	vmovss xmm0, dword ptr [rbp - 232]
.L6e435:
	mov edi, dword ptr [rip + storm_area_blip]
	vmovss dword ptr [rbp - 96], xmm0
	vmovss dword ptr [rbp - 264], xmm0
	test edi, edi
	je .L6e469
	call does_blip_exist
	test eax, eax
	je .L6e469
	mov edi, dword ptr [rip + storm_area_blip]
	lea rsi, [rbp - 272]
	call set_blip_position
	jmp .L6e4b1
.L6e469:
	lea rsi, [rbp - 272]
	mov edi, 2592059583
	call add_blip_at_position
	mov dword ptr [rip + storm_area_blip], eax
	and qword ptr [rsp], 0
	mov edx, eax
	push 3
	pop rsi
	mov edi, NATIVE_SET_BLIP_SPRITE
	mov ecx, 1868768955
	xor r8d, r8d
	xor r9d, r9d
	call call_native_with_arguments
	mov edi, dword ptr [rip + storm_area_blip]
	mov rsi, qword ptr [rip + storm_job_title_text]
	call set_blip_name
.L6e4b1:
	mov edi, dword ptr [rip + storm_target_blip]
	test edi, edi
	je .L6e4d8
	call does_blip_exist
	test eax, eax
	je .L6e4d8
	mov edi, dword ptr [rip + storm_target_blip]
	lea rsi, [rbp - 272]
	call set_blip_position
	jmp .L6e551
.L6e4d8:
	mov rdi, qword ptr [rip + storm_job_table]
	mov rsi, qword ptr [rip + storm_job_settings]
	mov eax, 3012174784
	lea rbx, [rbp - 352]
	mov qword ptr [rbx], rax
	push 4
	pop rdx
	call scale_job_reward
	vmovaps xmm2, xmmword ptr [rbp - 64]
	vmovss xmm1, dword ptr [rbp - 96]
	vmovd eax, xmm0
	vxorps xmm0, xmm0, xmm0
	lea r14, [rbp - 400]
	vmovups ymmword ptr [r14], ymm0
	mov qword ptr [rbx + 24], rax
	and qword ptr [rbx + 32], 0
	vmovlps qword ptr [rbx + 8], xmm2
	vmovss dword ptr [rbx + 16], xmm1
	and dword ptr [rbx + 20], 0
	push 5
	pop rdx
	mov edi, NATIVE_BLIP_ADD_FOR_RADIUS
	mov rsi, rbx
	mov rcx, r14
	vzeroupper
	call call_native_with_result
	mov eax, dword ptr [r14]
	mov dword ptr [rip + storm_target_blip], eax
.L6e551:
	mov rdi, qword ptr [rip + storm_job_table]
	mov edx, dword ptr [rip + data_2ec144]
	xor esi, esi
	call get_data_table_record_1517d9
	mov rdx, qword ptr [rip + storm_job_title_text]
	lea rbx, [rip + storm_job_mode]
	lea rdi, [rip + storm_chase_status_text]
	mov r14, rax
	mov rsi, rbx
	call copy_utf8_string
	lea rdx, [rip + data_265711]
	mov rdi, rax
	mov rsi, rbx
	call copy_utf8_string
	mov rcx, qword ptr [rip + storm_job_settings]
	mov rdi, rax
	mov rsi, rbx
	mov edx, dword ptr [rcx]
	add rdx, qword ptr [rip + storm_job_table]
	call copy_utf8_string
	lea r15, [rip + data_265710]
	mov rdi, rax
	mov rsi, rbx
	mov rdx, r15
	call copy_utf8_string
	movsxd rcx, dword ptr [rip + data_2ec144]
	mov rdx, qword ptr [rip + storm_job_settings]
	mov rdi, rax
	mov rsi, rbx
	cmp rcx, 5
	lea rcx, [rdx + 4*rcx + 68]
	cmovge rcx, r14
	mov edx, dword ptr [rcx]
	add rdx, qword ptr [rip + storm_job_table]
	call copy_utf8_string
	mov rdi, rax
	mov rsi, rbx
	mov rdx, r15
	call copy_utf8_string
	sub rbx, rax
	cmp rbx, 13
	jl .L6badf
	vcvttss2si esi, dword ptr [rip + storm_distance_to_player]
	mov rdi, rax
	call append_number
	lea rsi, [rip + data_2536a2]
	mov rdi, rax
	call append_string
	jmp .L6badf
.L6e635:
	test r14, r14
	je .L6c7e4
	lea rsi, [rbp - 272]
	mov rdi, rbx
	vmovss dword ptr [rbp - 64], xmm0
	call get_ped_vehicle
	test rax, rax
	je .L6e67b
	lea rdi, [rbp - 272]
	call get_entity_from_handle
	lea rdi, [rbp - 400]
	mov r14, rax
	call get_entity_from_handle
	cmp r14, rax
	je .L6ea2e
.L6e67b:
	vmovss xmm0, dword ptr [rip + int_24033c]
	vucomiss xmm0, dword ptr [rbp - 64]
	jbe .L6c7e4
	lea rsi, [rbp - 128]
	mov rdi, rbx
	call get_distance_to_entity
	vmovss xmm1, dword ptr [rip + int_240670]
	vucomiss xmm1, xmm0
	jbe .L6c7e4
	mov rdi, rbx
	call is_ped_ready_for_task
	test eax, eax
	je .L6c7e4
	cmp dword ptr [rip + storm_chase_frame_counter], 0
	je .L6e6ed
	mov eax, dword ptr [rip + menu_frame_counter]
	sub eax, dword ptr [rip + storm_phase_started_at]
	cmp dword ptr [rip + is_frame_rate_high], 0
	mov ecx, 180
	mov edx, 360
	cmove edx, ecx
	cmp eax, edx
	jbe .L6c7e4
.L6e6ed:
	lea r14, [rbp - 400]
	mov rdi, r14
	call find_first_free_index
	vmovups xmm0, xmmword ptr [rbx]
	vmovaps xmm1, xmmword ptr [r14]
	movsxd rcx, eax
	vmovaps xmmword ptr [rbp - 336], xmm1
	vmovaps xmmword ptr [rbp - 352], xmm0
	or qword ptr [rbp - 320], -1
	mov qword ptr [rbp - 312], rcx
	mov qword ptr [rbp - 304], 1073741824
	mov qword ptr [rbp - 296], 1
	mov ecx, dword ptr [rip + menu_frame_counter]
	mov dword ptr [rip + storm_phase_started_at], ecx
	test eax, eax
	js .L6edbd
	mov ecx, dword ptr [rip + storm_chase_frame_counter]
	lea edx, [rcx + 1]
	mov dword ptr [rip + storm_chase_frame_counter], edx
	cmp ecx, 3
	jl .L6edd6
	lea rsi, [rbp - 400]
	mov rdi, rbx
	mov edx, eax
	call call_two_point_native
	jmp .L6c7e4
.L6e77f:
	mov rdi, r14
	call is_entity_vehicle
	test eax, eax
	je .L6c4a5
	mov rdi, rbx
	call is_ped_ready_for_task
	test eax, eax
	je .L6c4a5
	cmp dword ptr [rip + data_2ec934], 15
	jg .L6e7dd
	vmovss xmm1, dword ptr [rbp - 124]
	vmovss xmm0, dword ptr [rbp - 128]
	vsubss xmm1, xmm1, dword ptr [rip + weather_data_2ec93c]
	vsubss xmm0, xmm0, dword ptr [rip + storm_ped_destination]
	vmulss xmm1, xmm1, xmm1
	vfmadd231ss xmm1, xmm0, xmm0
	vsqrtss xmm0, xmm1, xmm1
	vucomiss xmm0, dword ptr [rip + int_2402c8]
	jbe .L6c4a5
.L6e7dd:
	lea r14, [rip + storm_job_ped_handle]
	push 3
	pop rdx
	mov edi, NATIVE_SET_VEHICLE_HANDBRAKE
	mov rsi, r14
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	push 5
	pop rdx
	push 1
	pop rcx
	mov edi, NATIVE_SET_VEHICLE_ENGINE_ON
	mov rsi, r14
	mov r8, rcx
	xor r9d, r9d
	call call_native_int
	jmp .L6c1f0
.L6e81a:
	lea r14, [rip + storm_target_position]
	mov rdi, rbx
	mov rsi, r14
	call get_entity_coords
	mov dword ptr [rip + storm_job_finished_state], 2
	and dword ptr [rip + storm_chase_frame_counter], 0
	lea rbx, [rip + storm_job_blip]
	mov rdi, rbx
	call remove_blip_if_possible
	lea rdi, [rip + aStranded]
	call translate_text
	mov rdi, rbx
	mov rsi, r14
	mov edx, 3510586524
.L6e863:
	mov rcx, rax
	call update_job_blip
	jmp .L6c7e4
.L6e870:
	vmovss xmm0, dword ptr [rip + int_23fd10]
.L6e878:
	movzx ebx, dx
	xor r13d, r13d
	vmovss dword ptr [rbp - 112], xmm0
	push 1
	pop r15
	vxorps xmm3, xmm3, xmm3
	xor r12d, r12d
.L6e88e:
	cmp rbx, r13
	je .L6e8f2
	mov rdi, r14
	mov esi, r15d
	mov edx, r13d
	vmovss dword ptr [rbp - 64], xmm3
	call get_data_table_record_1517d9
	test byte ptr [rax + 8], 1
	jne .L6e8be
	vmovss xmm3, dword ptr [rbp - 64]
	cmp dword ptr [rbp - 96], 0
	js .L6e8cf
	vmovss xmm0, dword ptr [rax + 12]
	jmp .L6e8d3
.L6e8be:
	vmovss xmm0, dword ptr [rbp - 112]
	vmovss xmm3, dword ptr [rbp - 64]
	vmulss xmm0, xmm0, dword ptr [rax + 12]
	jmp .L6e8d3
.L6e8cf:
	vxorps xmm0, xmm0, xmm0
.L6e8d3:
	vxorps xmm1, xmm1, xmm1
	vmovss dword ptr [rbp + 4*r13 - 352], xmm0
	vaddss xmm3, xmm3, xmm0
	vucomiss xmm0, xmm1
	cmova r12d, r13d
	inc r13
	jmp .L6e88e
.L6e8f2:
	mov eax, dword ptr [rbp - 160]
	vxorps xmm1, xmm1, xmm1
	vcvtsi2ss xmm0, xmm15, rax
	vdivss xmm0, xmm0, dword ptr [rip + int_240a04]
	xor eax, eax
.L6e90b:
	cmp rbx, rax
	je .L6d019
	vmovss xmm2, dword ptr [rbp + 4*rax - 352]
	vucomiss xmm2, xmm1
	jbe .L6e931
	vdivss xmm2, xmm2, xmm3
	vsubss xmm0, xmm0, xmm2
	vucomiss xmm1, xmm0
	jae .L6e966
.L6e931:
	inc rax
	jmp .L6e90b
.L6e936:
	mov ecx, dword ptr [rip + menu_frame_counter]
	sub ecx, dword ptr [rip + storm_phase_started_at]
	cmp dword ptr [rip + is_frame_rate_high], 0
	mov edx, 180
	push 90
	pop rax
	cmove edx, eax
	xor eax, eax
	cmp ecx, edx
	adc eax, 1
.L6e95b:
	mov dword ptr [rip + storm_job_finished_state], eax
	jmp .L6c7e4
.L6e966:
	mov r12d, eax
	jmp .L6d019
.L6e96e:
	xor r12d, r12d
.L6e971:
	cmp r12, 52
	je .L6ed3b
	movzx eax, word ptr [rbx + 8*r12 + 20]
	mov dword ptr [rbp - 112], eax
	test eax, eax
	je .L6bb91
	push 4
	pop rcx
	cmp r12, 16
	ja .L6e9a1
	lea rax, [rip + weather_data_2791a0]
	movzx ecx, byte ptr [r12 + rax]
.L6e9a1:
	movzx eax, word ptr [rbx + 8*r12 + 22]
	cmp ecx, eax
	jne .L6bb91
	mov ecx, dword ptr [rbx + 8*r12 + 16]
	xor edx, edx
	cmp r12, 11
	sete dl
	cmp r12, 2
	lea edx, [4*rdx + 3]
	push 7
	pop rsi
	cmove edx, esi
	cmp r13d, ecx
	jb .L6bb91
	cmp ecx, 432
	jb .L6bb91
	and edx, ecx
	jne .L6bb91
	imul eax, dword ptr [rbp - 112]
	mov edx, r13d
	sub edx, ecx
	cmp eax, edx
	ja .L6bb91
	cmp r12, 17
	jb .L6ea26
	xor r15d, r15d
.L6ea05:
	cmp dword ptr [rbp - 112], r15d
	je .L6ea26
	mov rdi, rbx
	mov esi, r12d
	mov edx, r15d
	call get_data_table_record_1517d9
	inc r15d
	cmp dword ptr [rax], r13d
	jb .L6ea05
	jmp .L6bb91
.L6ea26:
	inc r12
	jmp .L6e971
.L6ea2e:
	mov rbx, qword ptr [rip + storm_job_table]
	vxorps xmm0, xmm0, xmm0
	xor r12d, r12d
	xor r13d, r13d
.L6ea3f:
	cmp r13d, 1
	ja .L6eade
	test r12, r12
	jne .L6eade
	movzx r14d, word ptr [rbx + 60]
	xor r15d, r15d
	xor r12d, r12d
.L6ea5d:
	cmp r14d, r15d
	je .L6ead6
	vmovss dword ptr [rbp - 64], xmm0
	mov rdi, rbx
	push 5
	pop rsi
	mov edx, r15d
	call get_data_table_record_1517d9
	vmovss xmm1, dword ptr [rax + 4]
	vmovss xmm0, dword ptr [rax]
	vsubss xmm1, xmm1, dword ptr [rbp - 160]
	vsubss xmm0, xmm0, dword ptr [rbp - 192]
	vmulss xmm1, xmm1, xmm1
	vfmadd231ss xmm1, xmm0, xmm0
	vsqrtss xmm0, xmm1, xmm1
	test r13d, r13d
	jne .L6eab1
	vucomiss xmm0, dword ptr [rip + int_2405f0]
	jae .L6eab1
	vmovss xmm0, dword ptr [rbp - 64]
	jmp .L6ead1
.L6eab1:
	vmovss xmm1, dword ptr [rbp - 64]
	test r12, r12
	sete cl
	vucomiss xmm1, xmm0
	seta dl
	or dl, cl
	test dl, dl
	jne .L6eacd
	vmovaps xmm0, xmm1
.L6eacd:
	cmovne r12, rax
.L6ead1:
	inc r15d
	jmp .L6ea5d
.L6ead6:
	inc r13d
	jmp .L6ea3f
.L6eade:
	movabs rax, 4294967299
	lea r14, [rip + storm_job_blip]
	lea rbx, [rip + storm_road_spawn_point]
	mov qword ptr [rip + storm_job_finished_state], rax
	mov rdi, r14
	mov rax, qword ptr [r12]
	mov qword ptr [rip + storm_road_spawn_point], rax
	mov eax, dword ptr [r12 + 8]
	mov dword ptr [rip + weather_int_2ec91c], eax
	vmovss xmm1, dword ptr [r12 + 4]
	vmovss xmm0, dword ptr [r12]
	vsubss xmm1, xmm1, dword ptr [rbp - 160]
	vsubss xmm0, xmm0, dword ptr [rbp - 192]
	vmulss xmm1, xmm1, xmm1
	vfmadd231ss xmm1, xmm0, xmm0
	vsqrtss xmm0, xmm1, xmm1
	vmovss dword ptr [rip + weather_int_2ec920], xmm0
	call remove_blip_if_possible
	lea rdi, [rip + aShelter]
	call translate_text
	mov rdi, r14
	mov rsi, rbx
	mov edx, 2475073858
	mov rcx, rax
	call update_job_blip
	lea rdi, [rip + aTheyAreIn]
	call translate_text
	lea rdi, [rip + aBringThemToThe]
	mov rbx, rax
	call translate_text
	vmovss xmm0, dword ptr [rip + int_23ffcc]
	mov rdi, rbx
	mov rsi, rax
	call push_job_message
	jmp .L6c7e4
.L6eb9f:
	vmovss xmm0, dword ptr [rip + storm_road_spawn_point]
	vmovss xmm1, dword ptr [rip + weather_data_2ec918]
.L6ebaf:
	vsubss xmm1, xmm1, dword ptr [rbp - 160]
	vsubss xmm0, xmm0, dword ptr [rbp - 192]
	vmulss xmm1, xmm1, xmm1
	vfmadd231ss xmm1, xmm0, xmm0
	vsqrtss xmm0, xmm1, xmm1
	vmovss xmm1, dword ptr [rip + int_2403cc]
	vucomiss xmm1, xmm0
	vmovss xmm1, dword ptr [rbp - 64]
	jbe .L6c7e4
	vmovss xmm0, dword ptr [rip + int_23fd78]
	vucomiss xmm0, xmm1
	jbe .L6c7e4
	lea rsi, [rbp - 128]
	mov rdi, rbx
	call get_distance_to_entity
	vmovss xmm1, dword ptr [rip + int_2403cc]
	vucomiss xmm1, xmm0
	jbe .L6c7e4
	mov rdi, rbx
	call is_ped_ready_for_task
	test eax, eax
	je .L6c7e4
	vmovss xmm0, dword ptr [rip + weather_int_2ec920]
	vmovss xmm1, dword ptr [rip + int_23fd8c]
	vmovss xmm2, dword ptr [rip + int_24077c]
	vbroadcastss xmm3, dword ptr [rip + int_23fd8c]
	lea r15, [rbp - 312]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x71,0x99,0x05,0xe4,0x14,0x1d,0x00
.else
	.byte 0xc4,0xe2,0x71,0x99,0x05,0x29,0x18,0x1d,0x00
.endif
	vminss xmm2, xmm2, xmm0
	vcmpltss xmm0, xmm0, xmm1
	vblendvps xmm0, xmm2, xmm3, xmm0
	vcvttss2si r14d, xmm0
	push 4
	pop rdx
	mov edi, NATIVE_TASK_LEAVE_ANY_VEHICLE
	mov rsi, rbx
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	add dword ptr [rip + storm_job_elapsed_total], r14d
	mov ecx, 300
	lea rdi, [rip + aRescued]
	mov eax, dword ptr [rip + int_2ec1b4]
	test eax, eax
	cmove ecx, eax
	vcvtsi2ss xmm0, xmm15, ecx
	vaddss xmm0, xmm0, dword ptr [rip + storm_event_timer]
	vmovss dword ptr [rip + storm_event_timer], xmm0
	call translate_text
	lea rbx, [rbp - 352]
	mov rsi, r15
	mov rdx, rax
	mov rdi, rbx
	call append_string_capped
	lea rdx, [rip + text_26511b]
	mov rdi, rax
	mov rsi, r15
	call append_string_capped
	push 1
	pop rcx
	mov rdi, rax
	mov rsi, r15
	mov edx, r14d
	call format_number
	lea rdi, [rip + aTheyAreSafeNow]
	call translate_text
	vmovss xmm0, dword ptr [rip + int_23ffcc]
	mov rdi, rbx
	mov rsi, rax
	call push_job_message
	lea rdi, [rip + storm_job_blip]
	call remove_blip_if_possible
	mov dword ptr [rip + storm_job_finished_state], 4
.L6ed23:
	mov eax, dword ptr [rip + menu_frame_counter]
	mov dword ptr [rip + storm_phase_started_at], eax
	and dword ptr [rip + storm_chase_frame_counter], 0
	jmp .L6c7e4
.L6ed3b:
	cmp word ptr [rbx + 20], 6
	jne .L6bb91
	cmp word ptr [rbx + 44], 5
	jne .L6bb91
	cmp word ptr [rbx + 124], 25
	jne .L6bb91
	cmp word ptr [rbx + 108], 2
	jb .L6bb91
	cmp word ptr [rbx + 132], 256
	jne .L6bb91
	cmp word ptr [rbx + 140], 256
	jne .L6bb91
	cmp word ptr [rbx + 148], 256
	jne .L6bb91
	xor r15d, r15d
.L6ed97:
	mov r12, r13
	cmp r15d, 6
	je .L6edef
	mov rdi, rbx
	xor esi, esi
	mov edx, r15d
	call get_data_table_record_1517d9
	inc r15d
	mov r13, r12
	cmp dword ptr [rax], r13d
	jb .L6ed97
	jmp .L6bb91
.L6edbd:
	lea rdi, [rip + aNoFreeSeatForT]
	call translate_text
	mov rdi, rax
	call set_game_text_translated
	jmp .L6c7e4
.L6edd6:
	lea rsi, [rbp - 352]
	push 8
	pop rdx
	mov edi, NATIVE_TASK_ENTER_VEHICLE
	call call_native_no_result_buffer
	jmp .L6c7e4
.L6edef:
	movzx eax, word ptr [rbx + 28]
	xor r15d, r15d
	mov dword ptr [rbp - 112], eax
	push 1
	pop r13
.L6edfd:
	cmp r15d, dword ptr [rbp - 112]
	je .L6ee79
	mov rdi, rbx
	mov esi, r13d
	mov edx, r15d
	call get_data_table_record_1517d9
	mov rcx, r12
	cmp dword ptr [rax], ecx
	jae .L6bb91
	cmp dword ptr [rax + 4], ecx
	jae .L6bb91
	vmovss xmm0, dword ptr [rax + 16]
	vxorps xmm1, xmm1, xmm1
	vucomiss xmm0, xmm1
	jbe .L6bb91
	vmovss xmm0, dword ptr [rax + 12]
	vucomiss xmm0, xmm1
	jbe .L6bb91
	push -5
	pop rcx
.L6ee4a:
	test rcx, rcx
	je .L6ee74
	mov rdx, r12
	cmp dword ptr [rax + 4*rcx + 88], edx
	jae .L6bb91
	vmovss xmm0, dword ptr [rax + 4*rcx + 68]
	vxorps xmm1, xmm1, xmm1
	inc rcx
	vucomiss xmm0, xmm1
	ja .L6ee4a
	jmp .L6bb91
.L6ee74:
	inc r15d
	jmp .L6edfd
.L6ee79:
	movzx r13d, word ptr [rbx + 36]
	xor r15d, r15d
.L6ee81:
	cmp r13d, r15d
	je .L6eea4
	mov rdi, rbx
	push 2
	pop rsi
	mov edx, r15d
	call get_data_table_record_1517d9
	inc r15d
	mov rcx, r12
	cmp dword ptr [rax + 8], ecx
	jb .L6ee81
	jmp .L6bb91
.L6eea4:
	xor r15d, r15d
.L6eea7:
	cmp r15d, 5
	je .L6eeca
	mov rdi, rbx
	push 3
	pop rsi
	mov edx, r15d
	call get_data_table_record_1517d9
	inc r15d
	mov rcx, r12
	cmp dword ptr [rax], ecx
	jb .L6eea7
	jmp .L6bb91
.L6eeca:
	movzx eax, word ptr [rbx + 52]
	xor r15d, r15d
	mov dword ptr [rbp - 144], eax
.L6eed7:
	cmp dword ptr [rbp - 144], r15d
	je .L6eefd
	mov rdi, rbx
	push 4
	pop rsi
	mov edx, r15d
	call get_data_table_record_1517d9
	inc r15d
	mov rcx, r12
	cmp dword ptr [rax], ecx
	jb .L6eed7
	jmp .L6bb91
.L6eefd:
	cmp dword ptr [rbp - 112], 8
	jne .L6bb91
	cmp dword ptr [rbp - 144], 6
	jne .L6bb91
	cmp r13w, 7
	jne .L6bb91
	cmp word ptr [rbx + 100], 8
	jne .L6bb91
	mov r15d, r14d
	mov r14d, dword ptr [rbp - 96]
	mov qword ptr [rip + storm_job_table], rbx
	jmp .L6bba6
	.size update_storm_chase_mission, . - update_storm_chase_mission
.endif

// Unsure: swaps entries of a game visual table according to the chosen mode.
.ifndef FROM_C_apply_timecycle_override
	.section .text.apply_timecycle_override,"ax",@progbits
	.globl apply_timecycle_override
	.type apply_timecycle_override,@function
apply_timecycle_override:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 72
	mov edi, GAME_DB96A38
	call read_game_global_pointer
	mov edi, GAME_DB96A18
	mov rbx, rax
	call read_game_global_pointer
	cmp dword ptr [rip + integrity_block_frame], 0
	mov sil, 1
	jne .Lac60c
	cmp dword ptr [rip + is_menu_shutting_down], 0
	setne sil
.Lac60c:
	mov ecx, dword ptr [rip + weather_override_mode]
	cmp ecx, 1
	jne .Lac61c
	push 5
	pop rdi
	jmp .Lac622
.Lac61c:
	mov edi, dword ptr [rip + int_2ef07c]
.Lac622:
	mov ecx, dword ptr [rip + timecycle_last_modifier_id]
	cmp ecx, dword ptr [rip + weather_int_2f62b0]
	jne .Lac638
	cmp edi, dword ptr [rip + weather_int_2f62b4]
	je .Lac656
.Lac638:
	mov ecx, dword ptr [rip + timecycle_last_modifier_id]
	mov dword ptr [rip + weather_int_2f62b4], edi
	mov dword ptr [rip + weather_int_2f62b0], ecx
	mov edx, dword ptr [rip + menu_frame_counter]
	mov dword ptr [rip + weather_int_2f62c0], edx
.Lac656:
	test sil, sil
	je .Lac676
	and dword ptr [rip + timecycle_applied_modifier], 0
	and dword ptr [rip + timecycle_applied_strength], 0
	and dword ptr [rip + int_2ebfa4], 0
	xor edi, edi
	xor ecx, ecx
	jmp .Lac6a1
.Lac676:
	mov edx, dword ptr [rip + menu_frame_counter]
	sub edx, dword ptr [rip + weather_int_2f62c0]
	cmp edx, 19
	jbe .Lac695
	mov dword ptr [rip + timecycle_applied_strength], ecx
	mov dword ptr [rip + timecycle_applied_modifier], edi
	jmp .Lac6a1
.Lac695:
	mov ecx, dword ptr [rip + timecycle_applied_strength]
	mov edi, dword ptr [rip + timecycle_applied_modifier]
.Lac6a1:
	mov r15d, dword ptr [GAME_DB96A00]
	cmp dword ptr [rip + int_2ec080], 0
	mov qword ptr [rbp - 64], 0
	setne dl
	xor sil, 1
	and sil, dl
	mov edx, 0
	jne .Lac6d6
	movsxd rcx, ecx
	lea rdx, [rip + weather_data_27e770]
	mov edx, dword ptr [rdx + 4*rcx]
.Lac6d6:
	movzx ecx, sil
	mov qword ptr [rbp - 56], rax
	shl ecx, 3
	test edi, edi
	cmovne ecx, edi
	lea edi, [rcx - 1]
	cmp edi, 9
	setb r8b
	test rax, rax
	setne dil
	imul eax, ecx, 368
	and dil, r8b
	mov r8, qword ptr [rbp - 56]
	mov byte ptr [rbp - 41], dil
	test dil, dil
	mov rdi, qword ptr [rbp - 64]
	lea rax, [r8 + rax + 5520]
	mov r8, qword ptr [rip + weather_long_2f62d0]
	cmovne rdi, rax
	mov qword ptr [rbp - 64], rdi
	cmp qword ptr [rbp - 56], r8
	jne .Lac735
	cmp rbx, qword ptr [rip + weather_long_2f62d8]
	je .Lac767
.Lac735:
	mov rdi, qword ptr [rip + timecycle_modifier_data]
	mov ecx, 512
	mov eax, 0
	rep stosd dword ptr es:[rdi], eax
	mov qword ptr [rip + weather_long_2f62d8], rbx
	mov rax, qword ptr [rbp - 56]
	cmp rax, r8
	je .Lac767
	and qword ptr [rip + weather_long_2f62c8], 0
	mov qword ptr [rip + weather_long_2f62d0], rax
.Lac767:
	test rbx, rbx
	lea eax, [r15 - 1]
	setne cl
	and cl, sil
	cmp eax, 256
	setb dil
	and dil, cl
	and dil, byte ptr [rbp - 41]
	cmp dil, 1
	jne .Lac7e1
	mov ecx, dword ptr [GAME_DB96A04]
	cmp ecx, 25
	jne .Lac7e1
	mov rcx, qword ptr [rbp - 56]
	cmp dword ptr [rcx + 4784], 1974067816
	jne .Lac7e1
	vmovss xmm0, dword ptr [rcx + 5080]
	vucomiss xmm0, dword ptr [rip + int_2403c8]
	jne .Lac7e1
	jp .Lac7e1
	vmovss xmm0, dword ptr [rcx + 5084]
	xor edi, edi
	mov rcx, qword ptr [rbp - 64]
	vucomiss xmm0, dword ptr [rip + int_240138]
	lea rcx, [rcx + 296]
	cmovne rcx, rdi
	cmovp rcx, rdi
	jmp .Lac7e3
.Lac7e1:
	xor ecx, ecx
.Lac7e3:
	mov rdi, qword ptr [rip + weather_long_2f62c8]
	cmp rdi, rcx
	je .Lac85d
	test rdi, rdi
	je .Lac81f
	vmovss xmm0, dword ptr [rdi]
	vucomiss xmm0, dword ptr [rip + int_23ff90]
	jne .Lac81f
	jp .Lac81f
	vmovss xmm0, dword ptr [rdi + 4]
	vucomiss xmm0, dword ptr [rip + int_240138]
	jne .Lac81f
	jp .Lac81f
	xor r8d, r8d
	mov dword ptr [rdi], r8d
	mov dword ptr [rdi + 4], r8d
.Lac81f:
	and qword ptr [rip + weather_long_2f62c8], 0
	test rcx, rcx
	je .Lac85d
	vmovss xmm1, dword ptr [rcx]
	vxorps xmm0, xmm0, xmm0
	vucomiss xmm1, xmm0
	jne .Lac85d
	jp .Lac85d
	vmovss xmm1, dword ptr [rcx + 4]
	vucomiss xmm1, xmm0
	jne .Lac85d
	jp .Lac85d
	mov dword ptr [rcx + 4], 1056964608
	mov dword ptr [rcx], 1020054733
	mov qword ptr [rip + weather_long_2f62c8], rcx
.Lac85d:
	cmp eax, 256
	setb al
	test rbx, rbx
	setne cl
	and cl, al
	cmp cl, 1
	jne .Lacc18
	mov r10, qword ptr [rip + long_2f62e8]
	imul rcx, r15, 56
	xor edi, edi
	mov r8, r10
.Lac886:
	cmp rcx, rdi
	je .Lac8aa
	test edx, edx
	jne .Lac8a0
	mov r9d, dword ptr [r8]
	test r9d, r9d
	je .Lac8a0
	mov dword ptr [rbx + rdi + 20], r9d
	and dword ptr [r8], 0
.Lac8a0:
	add r8, 4
	add rdi, 56
	jmp .Lac886
.Lac8aa:
	cmp qword ptr [rip + weather_long_2f6320], rbx
	je .Lac8d4
	xor edi, edi
	lea r8, [rip + timecycle_saved_entries]
.Lac8bc:
	cmp rdi, 48
	je .Lac8cd
	and qword ptr [rdi + r8], 0
	add rdi, 16
	jmp .Lac8bc
.Lac8cd:
	mov qword ptr [rip + weather_long_2f6320], rbx
.Lac8d4:
	lea rdi, [rbp - 88]
	xor r8d, r8d
	lea r9, [rip + weather_data_222780]
.Lac8e2:
	cmp r8, 24
	je .Lac8fa
	mov rax, qword ptr [r8 + r9]
	add r8, 8
	mov eax, dword ptr [rax]
	mov dword ptr [rdi], eax
	add rdi, 4
	jmp .Lac8e2
.Lac8fa:
	add rcx, rbx
	xor r8d, r8d
	lea rdi, [rip + timecycle_saved_entries]
	mov qword ptr [rbp - 72], r10
	push 1
	pop r9
.Lac90f:
	cmp r8, 3
	je .Lac9a3
	mov r10, r8
	shl r10, 4
	mov r11, qword ptr [r10 + rdi]
	test r11, r11
	je .Lac99b
	add r10, rdi
	xor r12d, r12d
	xor r13d, r13d
.Lac932:
	cmp r13, 3
	setb r14b
	test sil, r14b
	je .Lac964
	mov r14d, dword ptr [rbp + 4*r13 - 88]
	mov eax, r14d
	imul rax, rax, 56
	add rax, rbx
	cmp rax, r11
	mov eax, r12d
	cmove eax, r9d
	cmp r14d, r15d
	cmovb r12d, eax
	inc r13
	jmp .Lac932
.Lac964:
	test r12d, r12d
	jne .Lac99b
	cmp r11, rbx
	jb .Lac997
	cmp r11, rcx
	jae .Lac997
	cmp dword ptr [r11 + 4], 1302725659
	jne .Lac985
	mov eax, dword ptr [r10 + 8]
	mov dword ptr [r11 + 4], eax
.Lac985:
	cmp dword ptr [r11 + 20], 411189259
	jne .Lac997
	mov eax, dword ptr [r10 + 12]
	mov dword ptr [r11 + 20], eax
.Lac997:
	and qword ptr [r10], 0
.Lac99b:
	inc r8
	jmp .Lac90f
.Lac9a3:
	mov r11, qword ptr [rbp - 72]
	test sil, sil
	je .Laca13
	xor ecx, ecx
.Lac9ae:
	cmp rcx, 3
	je .Laca13
	mov esi, dword ptr [rbp + 4*rcx - 88]
	cmp esi, r15d
	jae .Laca0e
	imul rsi, rsi, 56
	xor r9d, r9d
	xor r8d, r8d
	add rsi, rbx
.Lac9ca:
	cmp r9, 48
	je .Lac9ea
	mov r10, qword ptr [r9 + rdi]
	cmp r10, rsi
	je .Laca0e
	lea rax, [rdi + r9]
	test r10, r10
	cmove r8, rax
	add r9, 16
	jmp .Lac9ca
.Lac9ea:
	test r8, r8
	je .Laca0e
	mov qword ptr [r8], rsi
	mov eax, dword ptr [rsi + 4]
	mov dword ptr [r8 + 8], eax
	mov eax, dword ptr [rsi + 20]
	mov dword ptr [r8 + 12], eax
	mov dword ptr [rsi + 4], 1302725659
	mov dword ptr [rsi + 20], 411189259
.Laca0e:
	inc rcx
	jmp .Lac9ae
.Laca13:
	xor ecx, ecx
.Laca15:
	cmp rcx, 3
	je .Laca5c
	mov esi, dword ptr [rbp + 4*rcx - 88]
	test esi, esi
	setns al
	cmp esi, r15d
	setb dil
	and dil, al
	cmp dil, 1
	jne .Laca57
	test edx, edx
	je .Laca57
	mov edi, esi
	imul rsi, rdi, 56
	cmp dword ptr [r11 + 4*rdi], 0
	jne .Laca53
	mov r8d, dword ptr [rbx + rsi + 20]
	cmp r8d, edx
	je .Laca53
	mov dword ptr [r11 + 4*rdi], r8d
.Laca53:
	mov dword ptr [rbx + rsi + 20], edx
.Laca57:
	inc rcx
	jmp .Laca15
.Laca5c:
	mov rax, qword ptr [rbp - 88]
	mov edi, GAME_DB96A58
	mov qword ptr [rbp - 112], rax
	mov eax, dword ptr [rbp - 80]
	mov dword ptr [rbp - 104], eax
	mov eax, dword ptr [GAME_DB96D30]
	mov ecx, dword ptr [rip + int_2ebfa4]
	mov dword ptr [rbp - 100], eax
	mov dword ptr [rbp - 72], ecx
	call read_game_global_pointer
	mov ecx, dword ptr [GAME_DB96A54]
	mov rsi, qword ptr [rbp - 56]
	test rsi, rsi
	je .Lacab4
	mov rdx, rsi
	xor r12d, r12d
	add rdx, 8464
	cmp dword ptr [rsi + 8464], 3507953543
	cmove r12, rdx
	jmp .Lacab7
.Lacab4:
	xor r12d, r12d
.Lacab7:
	mov rdx, qword ptr [rip + timecycle_modifier_data]
	test r12, r12
	sete dil
	cmp ecx, 64
	push 64
	pop r8
	cmovb r8d, ecx
	or dil, byte ptr [rbp - 41]
	push -1
	pop rcx
	xor r9d, r9d
	xor dil, 1
	mov dword ptr [rbp - 56], ecx
.Lacae1:
	cmp r9, 4
	setb cl
	test cl, dil
	je .Lacb8f
	mov r10d, dword ptr [rbp + 4*r9 - 112]
	cmp r10d, r15d
	jae .Lacb87
	imul r14, r10, 56
	mov r11, qword ptr [rdx + 8*r10]
	test r11, r11
	jne .Lacb16
	mov r11, qword ptr [rbx + r14 + 40]
	test r11, r11
	je .Lacb87
.Lacb16:
	mov rsi, r12
	mov r13d, dword ptr [rbx + r14]
	mov r12d, dword ptr [rbp - 72]
	xor ecx, ecx
.Lacb23:
	test rax, rax
	je .Lacb3d
	cmp rcx, r8
	jae .Lacb3d
	cmp dword ptr [rax + 8*rcx], r12d
	jne .Lacb38
	mov r12d, dword ptr [rax + 8*rcx + 4]
.Lacb38:
	inc rcx
	jmp .Lacb23
.Lacb3d:
	test r12d, r12d
	je .Lacb84
	cmp r13d, r12d
	jne .Lacb84
	mov ecx, dword ptr [rbx + r14 + 12]
	mov r12, rsi
	test ecx, ecx
	je .Lacb87
	cmp ecx, 61572534
	je .Lacb87
	mov ecx, dword ptr [r11]
	cmp ecx, 2732279711
	je .Lacb7e
	cmp ecx, 1089428433
	je .Lacb7e
	cmp ecx, 1821962894
	je .Lacb7e
	cmp ecx, 1495122906
	jne .Lacb87
.Lacb7e:
	mov dword ptr [rbp - 56], r10d
	jmp .Lacb87
.Lacb84:
	mov r12, rsi
.Lacb87:
	inc r9
	jmp .Lacae1
.Lacb8f:
	mov eax, dword ptr [rbp - 56]
	mov rdi, rbx
	xor r8d, r8d
	add rdi, 40
.Lacb9c:
	cmp r15, r8
	je .Lacbc8
	mov rcx, qword ptr [rdx + 8*r8]
	test rcx, rcx
	sete r9b
	or r9b, byte ptr [rbp - 41]
	jne .Lacbbf
	cmp rax, r8
	je .Lacbbf
	mov qword ptr [rdi], rcx
	and qword ptr [rdx + 8*r8], 0
.Lacbbf:
	inc r8
	add rdi, 56
	jmp .Lacb9c
.Lacbc8:
	xor eax, eax
.Lacbca:
	cmp rax, 4
	je .Lacc18
	mov edi, dword ptr [rbp + 4*rax - 112]
	cmp edi, r15d
	jae .Lacc13
	mov r8, r12
	cmp edi, dword ptr [rbp - 56]
	je .Lacbeb
	mov r8, qword ptr [rbp - 64]
	cmp rax, 3
	je .Lacc13
.Lacbeb:
	test r8, r8
	je .Lacc13
	imul rcx, rdi, 56
	mov r9, qword ptr [rbx + rcx + 40]
	test r9, r9
	je .Lacc13
	cmp r9, r8
	je .Lacc0e
	cmp qword ptr [rdx + 8*rdi], 0
	jne .Lacc0e
	mov qword ptr [rdx + 8*rdi], r9
.Lacc0e:
	mov qword ptr [rbx + rcx + 40], r8
.Lacc13:
	inc rax
	jmp .Lacbca
.Lacc18:
	add rsp, 72
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size apply_timecycle_override, . - apply_timecycle_override
.endif

// Applies the chosen timecycle modifier, cloud size and strength.
.ifndef FROM_C_update_timecycle_and_clouds
	.section .text.update_timecycle_and_clouds,"ax",@progbits
	.globl update_timecycle_and_clouds
	.type update_timecycle_and_clouds,@function
update_timecycle_and_clouds:
.if GAME_VERSION == 1002
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 1208
	cmp dword ptr [rip + integrity_block_frame], 0
	push 100
	pop r14
	jne .Lacc55
	cmp dword ptr [rip + is_menu_shutting_down], 0
	je .Lad1ec
.Lacc55:
	call reset_zombie_counters
	call clear_zombie_switches
	mov bl, 1
	mov eax, r14d
.Lacc64:
	lea ecx, [rax - 201]
	cmp ecx, 4294967145
	cmovae r14d, eax
	mov eax, dword ptr [rip + cloud_saved_value]
	test eax, eax
	jne .Lacc88
	cmp r14d, 100
	je .Lacd61
.Lacc88:
	vmovss xmm0, dword ptr [203706992]
	xor edi, edi
	mov ecx, 0
	vucomiss xmm0, dword ptr [rip + int_23fd10]
	jne .Lacce7
	jp .Lacce7
	vmovss xmm0, dword ptr [203706996]
	vucomiss xmm0, dword ptr [rip + int_24005c]
	jne .Lacce7
	jp .Lacce7
	vmovss xmm0, dword ptr [203707000]
	vucomiss xmm0, dword ptr [rip + int_240034]
	jne .Lacce7
	jp .Lacce7
	vmovss xmm0, dword ptr [rip + int_23ffd0]
	vcmpeqss xmm0, xmm0, dword ptr [203707008]
	vmovd ecx, xmm0
	and ecx, 1
.Lacce7:
	mov edx, 203706976
	test eax, eax
	push 100
	pop r8
	cmovne r8d, eax
	lea rsi, [rip + weather_data_27e7c4]
	xor r9d, r9d
	vcvtsi2ss xmm1, xmm15, r8d
	vmovss xmm0, dword ptr [rip + int_240a00]
.Lacd0d:
	cmp r9, 12
	je .Lacd2f
	vmulss xmm2, xmm1, dword ptr [r9 + rsi]
	vdivss xmm2, xmm2, xmm0
	vucomiss xmm2, dword ptr [rdx + r9]
	cmovne ecx, edi
	cmovp ecx, edi
	add r9, 4
	jmp .Lacd0d
.Lacd2f:
	cmp r14d, r8d
	jne .Lad00b
	test ecx, ecx
	je .Lad00b
.Lacd40:
	test ecx, ecx
	mov eax, r14d
	cmove eax, ecx
	xor r15d, r15d
	cmp r14d, 100
	cmove eax, r15d
	mov dword ptr [rip + cloud_saved_value], eax
	test ecx, ecx
	je .Lad058
.Lacd61:
	xor r15d, r15d
	mov r12d, 0
	test bl, bl
	jne .Lacd83
.Lacd6e:
	mov r15d, dword ptr [rip + world_engine_state_mode]
	xor r12d, r12d
	cmp dword ptr [rip + is_weather_pad_bit_one], 0
	setne r12b
.Lacd83:
	test r15d, r15d
	sete al
	and al, byte ptr [rip + is_cloud_change_active]
	cmp al, 1
	jne .Lacdbe
	xor eax, eax
	cmp byte ptr [rip + weather_byte_2f6329], 0
	lea rsi, [rbp - 88]
	sete al
	mov qword ptr [rsi], rax
	push 1
	pop rdx
	lea rcx, [rbp - 128]
	mov edi, 112722192
	call call_native_guarded
	mov byte ptr [rip + is_cloud_change_active], 0
.Lacdbe:
	mov ecx, dword ptr [rip + weather_int_2f6334]
	mov eax, dword ptr [rip + weather_int_2f633c]
	mov edx, dword ptr [rip + weather_int_2f6338]
	xor esi, esi
	or eax, ecx
	mov dword ptr [rbp - 76], ecx
	mov dword ptr [rbp - 68], edx
	lea rcx, [rip + weather_data_27e790]
	or eax, edx
	lea rdx, [rip + weather_data_2f6340]
.Lacdea:
	cmp rsi, 26
	je .Lace18
	movzx edi, word ptr [rcx]
	bt eax, esi
	vmovss xmm0, dword ptr [4*rdi + 230266240]
	jb .Lace0b
	vucomiss xmm0, xmm0
	jp .Lace0b
	vmovss dword ptr [rdx], xmm0
.Lace0b:
	inc rsi
	add rcx, 2
	add rdx, 4
	jmp .Lacdea
.Lace18:
	mov dword ptr [rbp - 72], r15d
	test bl, bl
	je .Lace38
	and dword ptr [rip + weather_int_2f63ac], 0
	mov ecx, dword ptr [rbp - 76]
	mov r11d, dword ptr [rbp - 68]
	xor eax, eax
	xor r13d, r13d
	jmp .Lad49d
.Lace38:
	mov qword ptr [rbp - 48], 0
	mov r15d, 0
	cmp dword ptr [rip + is_weather_pad_bit_two], 0
	je .Lace63
	mov eax, 263
	movabs rcx, 627065227316
	bextr r15d, dword ptr [rcx], eax
.Lace63:
	mov dword ptr [rip + weather_int_2f63ac], r15d
	xor ebx, ebx
	mov eax, dword ptr [rip + int_2ef070]
	mov dword ptr [rbp - 64], eax
	mov r13d, dword ptr [rip + int_2cb184]
.Lace7c:
	movsxd r14, dword ptr [rbp - 48]
	cmp rbx, 4
	je .Lacfe6
	mov edi, ebx
	call get_color_pair
	mov qword ptr [rbp - 448], rax
	mov qword ptr [rbp - 440], rdx
	test eax, eax
	je .Lacfde
	cmp dword ptr [rbp - 64], 0
	movabs r8, 4294967296
	setne al
	cmp rbx, 1
	sete cl
	test cl, al
	jne .Lacfde
	vmovss xmm2, dword ptr [rip + int_240660]
	vxorps xmm0, xmm0, xmm0
	cmp rbx, 2
	jb .Lacee1
	vmovss xmm0, dword ptr [rip + int_23fd10]
.Lacee1:
	lea rax, [rip + weather_data_242c78]
	lea rcx, [rbp - 1240]
	movzx edx, word ptr [rax + 2*rbx]
	imul rax, r14, 12
	shl r14, 32
	lea rsi, [rcx + rax]
	lea rcx, [rbp - 1228]
	add rax, rcx
	xor ecx, ecx
.Lacf0b:
	cmp rcx, 3
	je .Lacf3d
	vcvtsi2ss xmm1, xmm15, dword ptr [rbp + 4*rcx - 444]
	lea edi, [rdx + rcx]
	inc rcx
	add r14, r8
	add rax, 12
	mov dword ptr [rsi - 8], edi
	vdivss xmm1, xmm1, xmm2
	vmovss dword ptr [rsi - 4], xmm1
	vmovss dword ptr [rsi], xmm0
	add rsi, 12
	jmp .Lacf0b
.Lacf3d:
	cmp rbx, 1
	jne .Lacf7d
	mov rax, qword ptr [rbp - 48]
	sar r14, 32
	lea eax, [rax + rcx + 1]
	mov qword ptr [rbp - 48], rax
	imul rax, r14, 12
	vcvtsi2ss xmm0, xmm15, dword ptr [rip + int_2cb814]
	mov dword ptr [rbp + rax - 1248], 461
	vmovss dword ptr [rbp + rax - 1244], xmm0
	and dword ptr [rbp + rax - 1240], 0
	jmp .Lacfde
.Lacf7d:
	cmp rbx, 3
	jne .Lacfd1
	mov rcx, qword ptr [rbp - 48]
	add ecx, 9
	mov qword ptr [rbp - 48], rcx
	xor ecx, ecx
.Lacf90:
	cmp rcx, 3
	je .Lacfde
	vcvtsi2ss xmm0, xmm15, dword ptr [rbp + 4*rcx - 444]
	mov edx, ecx
	or edx, 584
	mov dword ptr [rax - 20], edx
	lea edx, [rcx + 593]
	inc rcx
	vdivss xmm0, xmm0, xmm2
	vmovss dword ptr [rax - 16], xmm0
	and dword ptr [rax - 12], 0
	mov dword ptr [rax - 8], edx
	vmovss dword ptr [rax - 4], xmm0
	and dword ptr [rax], 0
	add rax, 24
	jmp .Lacf90
.Lacfd1:
	mov rax, qword ptr [rbp - 48]
	mov eax, eax
	add rax, rcx
	mov qword ptr [rbp - 48], rax
.Lacfde:
	inc rbx
	jmp .Lace7c
.Lacfe6:
	cmp dword ptr [rbp - 64], 0
	je .Lad08f
	imul rax, r14, 12
	vxorps xmm0, xmm0, xmm0
	lea rax, [rbp + rax - 1248]
	mov dword ptr [rax], 461
	jmp .Lad0bc
.Lad00b:
	vcvtsi2ss xmm1, xmm15, eax
	vcvtsi2ss xmm2, xmm15, r14d
	xor edi, edi
.Lad016:
	cmp rdi, 12
	je .Lacd40
	test ecx, ecx
	je .Lad038
	vmulss xmm3, xmm2, dword ptr [rdi + rsi]
	vdivss xmm3, xmm3, xmm0
.Lad02d:
	vmovss dword ptr [rdx + rdi], xmm3
.Lad032:
	add rdi, 4
	jmp .Lad016
.Lad038:
	test eax, eax
	je .Lad032
	vmovss xmm4, dword ptr [rdx + rdi]
	vmovss xmm3, dword ptr [rdi + rsi]
	vmulss xmm5, xmm3, xmm1
	vdivss xmm5, xmm5, xmm0
	vucomiss xmm4, xmm5
	jne .Lad032
	jnp .Lad02d
	jmp .Lad032
.Lad058:
	mov dword ptr [rip + timecycle_strength_percent], 100
	mov r12d, 0
	inc dword ptr [rip + option_change_revision]
	test bl, bl
	jne .Lacd83
	lea rdi, [rip + aCloudSizeUnava]
	call translate_text
	mov rdi, rax
	call show_refusal_message
	jmp .Lacd6e
.Lad08f:
	cmp r13d, 100
	je .Lad0cf
	vcvtsi2ss xmm0, xmm15, r13d
	vmulss xmm0, xmm0, dword ptr [rip + int_23ff68]
	imul rax, r14, 12
	vdivss xmm0, xmm0, dword ptr [rip + int_240a00]
	lea rax, [rbp + rax - 1248]
	mov dword ptr [rax], 459
.Lad0bc:
	mov rcx, qword ptr [rbp - 48]
	vmovss dword ptr [rax + 4], xmm0
	and dword ptr [rax + 8], 0
	inc ecx
	mov qword ptr [rbp - 48], rcx
.Lad0cf:
	mov eax, dword ptr [rip + int_2ef074]
	lea ecx, [rax - 1]
	cmp ecx, 5
	ja .Lad13e
	lea rdx, [rip + weather_data_27e7d0]
	mov rdi, qword ptr [rbp - 48]
	movzx esi, word ptr [rdx + 4*rax]
	movzx eax, word ptr [rdx + 4*rax + 2]
	movsxd rdi, edi
	vcvtsi2ss xmm0, xmm15, esi
	imul rcx, rdi, 12
	movabs rsi, 4922032521216
	add edi, 2
	mov qword ptr [rbp - 48], rdi
	mov dword ptr [rbp + rcx - 1248], 1145
	vmovss dword ptr [rbp + rcx - 1244], xmm0
	vcvtsi2ss xmm0, xmm15, eax
	mov qword ptr [rbp + rcx - 1240], rsi
	vmovss dword ptr [rbp + rcx - 1232], xmm0
	and dword ptr [rbp + rcx - 1228], 0
.Lad13e:
	mov edx, dword ptr [rip + weather_override_mode]
	mov ecx, dword ptr [rip + cloud_amount_setting]
	mov esi, dword ptr [rip + cloud_height_setting]
	xor eax, eax
	mov dword ptr [rbp - 52], 0
	lea edi, [rsi - 2001]
	cmp edi, 4294965325
	jb .Lad25b
	vcvtsi2ss xmm0, xmm15, esi
	cmp edx, 1
	jne .Lad1f9
	vmovss xmm1, dword ptr [rip + int_2ef05c]
	vxorps xmm2, xmm2, xmm2
	mov dword ptr [rbp - 52], 0
	vucomiss xmm1, xmm2
	jb .Lad25b
	vmovss xmm2, dword ptr [rip + int_240a04]
	mov dword ptr [rbp - 52], 0
	vucomiss xmm2, xmm1
	jbe .Lad25b
	vaddss xmm2, xmm1, dword ptr [rip + int_23ffc8]
	vmovss xmm3, dword ptr [rip + int_24014c]
	vdivss xmm2, xmm2, dword ptr [rip + int_23fff8]
	vmaxss xmm3, xmm3, xmm2
	vcmpltss xmm2, xmm2, xmm0
	vblendvps xmm0, xmm0, xmm3, xmm2
	.byte 0xc4,0xe2,0x79,0xb9,0x0d,0xce,0x37,0x19,0x00
	vmovss xmm2, dword ptr [rip + int_23fd10]
	vmaxss xmm1, xmm2, xmm1
	jmp .Lad21f
.Lad1ec:
	mov eax, dword ptr [rip + timecycle_strength_percent]
	xor ebx, ebx
	jmp .Lacc64
.Lad1f9:
	cmp edx, 2
	lea esi, [rcx - 501]
	mov dword ptr [rbp - 52], 0
	setne dl
	cmp esi, 4294966796
	setb sil
	or sil, dl
	jne .Lad25b
	vcvtsi2ss xmm1, xmm15, ecx
.Lad21f:
	movsxd rcx, dword ptr [rbp - 48]
	vaddss xmm0, xmm0, xmm1
	movabs rdx, 2289217568768
	imul rcx, rcx, 12
	lea rcx, [rbp + rcx - 1248]
	mov dword ptr [rcx], 532
	vmovss dword ptr [rcx + 4], xmm1
	mov qword ptr [rcx + 8], rdx
	vmovss dword ptr [rcx + 16], xmm0
	and dword ptr [rcx + 20], 0
	push 2
	pop rcx
	mov dword ptr [rbp - 52], ecx
.Lad25b:
	vmovss xmm0, dword ptr [rip + int_23fd10]
	vmovss xmm1, dword ptr [rip + int_240a00]
	lea r8, [rip + weather_data_27e790]
	lea r9, [rip + weather_data_2f6340]
	xor esi, esi
	xor r11d, r11d
	xor edx, edx
.Lad280:
	cmp rsi, 5
	je .Lad37e
	lea rcx, [rip + weather_data_2cb820]
	vmovaps xmm2, xmm0
	mov ecx, dword ptr [rcx + 4*rsi]
	cmp dword ptr [rip + weather_int_2f63b8], 0
	je .Lad2c2
	cmp dword ptr [rip + weather_int_2f63c0], 0
	vmovaps xmm2, xmm0
	jne .Lad2c2
	vcvtsi2ss xmm2, xmm15, ecx
	vdivss xmm3, xmm2, xmm1
	vxorps xmm2, xmm2, xmm2
	test ecx, ecx
	js .Lad2c2
	vmovaps xmm2, xmm3
.Lad2c2:
	lea rcx, [rip + weather_data_27e898]
	movsxd r11, r11d
	mov qword ptr [rbp - 64], rsi
	xor edi, edi
	movzx ebx, byte ptr [rsi + rcx]
	lea rsi, [r11 + r11]
	lea r14, [4*r11]
.Lad2e2:
	cmp r11, rbx
	jge .Lad372
	lea ecx, [r11 - 1]
	vxorps xmm3, xmm3, xmm3
	cmp ecx, 9
	jb .Lad2fc
	vmovaps xmm3, xmm2
.Lad2fc:
	test r15d, r15d
	jne .Lad305
	vmovaps xmm3, xmm2
.Lad305:
	test r11, r11
	sete r13b
	test r12b, r13b
	jne .Lad366
	vucomiss xmm0, xmm3
	jbe .Lad366
	vmovaps xmm4, xmm0
	cmp ecx, 3
	jb .Lad324
	vxorps xmm4, xmm4, xmm4
.Lad324:
	lea r10, [r14 + 2*rdi]
	movsxd rcx, edx
	lea r13, [rsi + rdi]
	bts eax, r11d
	inc edx
	vmovss xmm5, dword ptr [r9 + r10]
	imul rcx, rcx, 12
	movzx r13d, word ptr [r8 + r13]
	mov dword ptr [rbp + rcx - 448], r13d
	vsubss xmm5, xmm5, xmm4
	vfmadd213ss xmm5, xmm3, xmm4
	vmovss dword ptr [rbp + rcx - 444], xmm5
	and dword ptr [rbp + rcx - 440], 0
.Lad366:
	inc r11
	add rdi, 2
	jmp .Lad2e2
.Lad372:
	mov rsi, qword ptr [rbp - 64]
	inc rsi
	jmp .Lad280
.Lad37e:
	mov ebx, dword ptr [rbp - 52]
	add ebx, dword ptr [rbp - 48]
	mov ecx, ebx
	or ecx, edx
	sete cl
	push 14
	pop rsi
	push 66
	pop r13
	cmove r13d, esi
	mov esi, dword ptr [rbp - 72]
	test esi, esi
	je .Lad403
	cmp esi, 2
	mov r11d, dword ptr [rbp - 68]
	mov r8d, 168
	mov edi, 156
	lea r9, [rip + weather_data_27e7f0]
	setge sil
	cmovge rdi, r8
	xor r8d, r8d
	and sil, r12b
	and sil, cl
.Lad3c7:
	cmp rdi, r8
	je .Lad407
	cmp r8, 144
	sete cl
	test cl, sil
	jne .Lad3fd
	movsxd rcx, ebx
	mov r10d, dword ptr [r8 + r9 + 8]
	mov r14, qword ptr [r8 + r9]
	inc ebx
	imul rcx, rcx, 12
	mov dword ptr [rbp + rcx - 1240], r10d
	mov qword ptr [rbp + rcx - 1248], r14
.Lad3fd:
	add r8, 12
	jmp .Lad3c7
.Lad403:
	mov r11d, dword ptr [rbp - 68]
.Lad407:
	test r12d, r12d
	je .Lad429
	movsxd rcx, ebx
	inc ebx
	imul rcx, rcx, 12
	mov dword ptr [rbp + rcx - 1248], 741
	and qword ptr [rbp + rcx - 1244], 0
.Lad429:
	movsxd rcx, ebx
	movsxd rsi, edx
	lea r8, [rbp - 448]
	imul rdi, rcx, 12
	lea rdx, [rbp + rdi - 1248]
	xor edi, edi
.Lad444:
	cmp rdi, rsi
	jge .Lad46e
	lea r9, [rcx + rdi]
	cmp r9, 60
	jge .Lad46e
	mov r9d, dword ptr [r8 + 8]
	mov r10, qword ptr [r8]
	inc rdi
	add r8, 12
	mov dword ptr [rdx + 8], r9d
	mov qword ptr [rdx], r10
	add rdx, 12
	jmp .Lad444
.Lad46e:
	add rcx, rdi
	je .Lad497
	mov esi, r13d
.Lad476:
	cmp rcx, rsi
	jge .Lad49a
	mov edi, dword ptr [rbp - 1240]
	inc rcx
	mov dword ptr [rdx + 8], edi
	mov rdi, qword ptr [rbp - 1248]
	mov qword ptr [rdx], rdi
	add rdx, 12
	jmp .Lad476
.Lad497:
	xor r13d, r13d
.Lad49a:
	mov ecx, dword ptr [rbp - 76]
.Lad49d:
	mov rbx, qword ptr [rip + cloud_settings_data]
	mov dword ptr [rip + weather_int_2f633c], r11d
	mov dword ptr [rip + weather_int_2f6338], ecx
	mov dword ptr [rip + weather_int_2f6334], eax
	test r13d, r13d
	jne .Lad4c6
	cmp dword ptr [rbx + 16], 0
	je .Lad879
.Lad4c6:
	mov edi, GAME_DB96A38
	call read_game_global_pointer
	mov r12d, dword ptr [GAME_DB96A00]
	mov r15, rax
	xor eax, eax
	cmp r13d, 66
	mov ecx, 4184793450
	mov r14d, 3602803218
	cmovne ecx, eax
	cmp r13d, 14
	cmovne r14d, ecx
	test r14d, r14d
	je .Lad507
	mov edi, r14d
	mov esi, r13d
	call get_registry_entry_value
.Lad507:
	mov edi, dword ptr [rbx + 16]
	mov qword ptr [rbp - 64], rax
	test edi, edi
	je .Lad5b1
	cmp r14d, edi
	jne .Lad52a
	cmp qword ptr [rbx], rax
	jne .Lad52a
	cmp qword ptr [rbx + 8], r15
	je .Lad5b1
.Lad52a:
	mov esi, dword ptr [rbx + 20]
	call get_registry_entry_value
	mov rbx, qword ptr [rip + cloud_settings_data]
	cmp r12d, 256
	ja .Lad57c
	test r15, r15
	je .Lad57c
	cmp r15, qword ptr [rbx + 8]
	jne .Lad57c
	mov rcx, qword ptr [rip + long_2f63c8]
	lea rdx, [r15 + 28]
	xor esi, esi
.Lad55a:
	cmp r12, rsi
	je .Lad57c
	mov rdi, qword ptr [rcx + 8*rsi]
	test rdi, rdi
	je .Lad573
	mov r8d, dword ptr [rdx]
	cmp r8d, dword ptr [rbx + 16]
	jne .Lad573
	mov dword ptr [rdx], edi
.Lad573:
	inc rsi
	add rdx, 56
	jmp .Lad55a
.Lad57c:
	test rax, rax
	je .Lad599
	cmp qword ptr [rbx], rax
	jne .Lad599
	mov ecx, dword ptr [rbx + 20]
	lea rsi, [rbx + 24]
	mov rdi, rax
	imul rdx, rcx, 12
	call memcpy
.Lad599:
	mov rdi, qword ptr [rip + long_2f63c8]
	mov ecx, 512
	xor eax, eax
	rep stosd dword ptr es:[rdi], eax
	and dword ptr [rbx + 16], 0
	mov rax, qword ptr [rbp - 64]
.Lad5b1:
	test r13d, r13d
	je .Lad879
	mov rdi, rax
	call is_valid_pointer
	test eax, eax
	je .Lad5ef
	mov rdi, r15
	call is_valid_pointer
	test eax, eax
	lea ecx, [r12 - 257]
	sete al
	cmp ecx, 4294967040
	setb cl
	or cl, al
	cmp cl, 1
	jne .Lad67f
.Lad5ef:
	cmp r13d, 66
	jne .Lad634
	call reset_zombie_counters
	xor eax, eax
	mov dword ptr [rip + weather_override_mode], eax
	mov dword ptr [rip + weather_int_2f63b8], eax
	inc dword ptr [rip + option_change_revision]
	mov eax, dword ptr [rip + picked_timecycle_color]
	cmp eax, 671088640
	jb .Lad642
	mov eax, dword ptr [rip + picked_timecycle_color]
	cmp eax, 1006632959
	ja .Lad642
	mov dword ptr [rip + colour_picker_owner], 2
	jmp .Lad642
.Lad634:
	xor eax, eax
	mov dword ptr [rip + world_engine_state_mode], eax
	mov dword ptr [rip + is_weather_pad_bit_one], eax
.Lad642:
	cmp dword ptr [rip + weather_int_2f63ac], 0
	je .Lad655
	mov dword ptr [rip + is_weather_pad_bit_two], 0
.Lad655:
	lea rdi, [rip + aTimecycleModif]
	call translate_text
	mov rdi, rax
	call show_refusal_message
	mov esi, r14d
	lea rdi, [rip + aTimecycleModif_0]
	xor eax, eax
	call write_log_line
	jmp .Lad879
.Lad67f:
	mov eax, dword ptr [GAME_DB96D10]
	mov dword ptr [rbp - 448], eax
	mov edx, dword ptr [GAME_DB96D14]
	mov dword ptr [rbp - 444], edx
	mov ecx, dword ptr [GAME_DB96D4C]
	mov dword ptr [rbp - 440], ecx
	cmp r13d, 66
	jne .Lad764
	vmovss xmm0, dword ptr [GAME_DB96D18]
	vucomiss xmm0, dword ptr [rip + int_240138]
	cmovae eax, edx
	cmp ecx, r12d
	cmovb eax, ecx
	xor ebx, ebx
	mov ecx, 0
	cmp eax, r12d
	jae .Lad738
	mov eax, eax
	mov rdx, qword ptr [rip + long_2f63c8]
	imul rcx, rax, 56
	mov rdi, qword ptr [rdx + 8*rax]
	mov rax, qword ptr [rip + cloud_settings_data]
	mov ecx, dword ptr [r15 + rcx + 28]
	test rdi, rdi
	cmove edi, ecx
	cmp ecx, dword ptr [rax + 16]
	cmovne edi, ecx
	push 5
	pop rbx
	cmp edi, 3996694354
	je .Lad72c
	cmp edi, 635170374
	je .Lad729
	cmp edi, 1930511446
	je .Lad72c
	xor ebx, ebx
	mov ecx, 0
	cmp edi, 1876696894
	jne .Lad738
.Lad729:
	push 6
	pop rbx
.Lad72c:
	mov esi, ebx
	call get_registry_entry_value
	mov rcx, rax
	mov ebx, ebx
.Lad738:
	mov rdi, rcx
	mov qword ptr [rbp - 48], rcx
	call is_valid_pointer
	test eax, eax
	je .Lad764
	imul rdx, rbx, 12
	neg rbx
	mov rsi, qword ptr [rbp - 48]
	imul rax, rbx, 12
	lea rdi, [rbp + rax - 456]
	call memcpy
.Lad764:
	mov rdi, qword ptr [rip + cloud_settings_data]
	cmp dword ptr [rdi + 16], 0
	je .Lad77b
	mov rbx, qword ptr [rbp - 64]
	imul r13d, r13d, 12
	jmp .Lad7a1
.Lad77b:
	mov rbx, qword ptr [rbp - 64]
	mov qword ptr [rdi], rbx
	mov qword ptr [rdi + 8], r15
	mov dword ptr [rdi + 16], r14d
	mov dword ptr [rdi + 20], r13d
	imul r13d, r13d, 12
	add rdi, 24
	mov rsi, rbx
	mov rdx, r13
	call memcpy
.Lad7a1:
	lea rsi, [rbp - 1248]
	mov rdi, rbx
	mov rdx, r13
	call memcmp
	test eax, eax
	je .Lad7c9
	lea rsi, [rbp - 1248]
	mov rdi, rbx
	mov rdx, r13
	call memcpy
.Lad7c9:
	mov rax, qword ptr [rip + long_2f63c8]
	xor ecx, ecx
	movabs r8, 4294967296
.Lad7dc:
	cmp rcx, 3
	je .Lad80d
	mov edx, dword ptr [rbp + 4*rcx - 448]
	cmp edx, r12d
	jae .Lad808
	imul rsi, rdx, 56
	mov edi, dword ptr [r15 + rsi + 28]
	cmp edi, r14d
	je .Lad808
	or rdi, r8
	mov qword ptr [rax + 8*rdx], rdi
	mov dword ptr [r15 + rsi + 28], r14d
.Lad808:
	inc rcx
	jmp .Lad7dc
.Lad80d:
	mov eax, dword ptr [rbp - 72]
	test eax, eax
	je .Lad85e
	test byte ptr [rip + is_cloud_change_active], 1
	jne .Lad85e
	mov al, byte ptr [181480532]
	mov byte ptr [rip + is_cloud_change_active], 1
	mov byte ptr [rip + weather_byte_2f6329], al
.Lad831:
	mov eax, dword ptr [rip + menu_frame_counter]
	lea rsi, [rbp - 88]
	mov qword ptr [rsi], 1
	or eax, 1
	mov dword ptr [rip + weather_int_2f632c], eax
	push 1
	pop rdx
	lea rcx, [rbp - 128]
	mov edi, 112722192
	call call_native_guarded
	jmp .Lad879
.Lad85e:
	test eax, eax
	je .Lad879
	mov eax, dword ptr [rip + weather_int_2f632c]
	test eax, eax
	je .Lad831
	mov ecx, dword ptr [rip + menu_frame_counter]
	sub ecx, eax
	cmp ecx, 60
	jae .Lad831
.Lad879:
	add rsp, 1208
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
	sub rsp, 1192
	cmp dword ptr [rip + integrity_block_frame], 0
	push 100
	pop r14
	jne .Lv3_ace39
	cmp dword ptr [rip + is_menu_shutting_down], 0
	je .Lv3_ad3b9
.Lv3_ace39:
	call reset_zombie_counters
	call clear_zombie_switches
	mov bl, 1
	mov eax, r14d
.Lv3_ace48:
	lea ecx, [rax - 201]
	cmp ecx, 4294967145
	cmovae r14d, eax
	mov eax, dword ptr [rip + data_2f63bc_v3]
	test eax, eax
	jne .Lv3_ace6c
	cmp r14d, 100
	je .Lv3_acf45
.Lv3_ace6c:
	vmovss xmm0, dword ptr [203038752]
	xor edi, edi
	mov ecx, 0
	vucomiss xmm0, dword ptr [rip + int_23fd10]
	jne .Lv3_acecb
	jp .Lv3_acecb
	vmovss xmm0, dword ptr [203038756]
	vucomiss xmm0, dword ptr [rip + int_24005c]
	jne .Lv3_acecb
	jp .Lv3_acecb
	vmovss xmm0, dword ptr [203038760]
	vucomiss xmm0, dword ptr [rip + int_240034]
	jne .Lv3_acecb
	jp .Lv3_acecb
	vmovss xmm0, dword ptr [rip + int_23ffd0]
	vcmpeqss xmm0, xmm0, dword ptr [203038768]
	vmovd ecx, xmm0
	and ecx, 1
.Lv3_acecb:
	mov edx, 203038736
	test eax, eax
	push 100
	pop r8
	cmovne r8d, eax
	lea rsi, [rip + data_27ecc4_v3]
	xor r9d, r9d
	vcvtsi2ss xmm1, xmm15, r8d
	vmovss xmm0, dword ptr [rip + int_240a00]
.Lv3_acef1:
	cmp r9, 12
	je .Lv3_acf13
	vmulss xmm2, xmm1, dword ptr [r9 + rsi]
	vdivss xmm2, xmm2, xmm0
	vucomiss xmm2, dword ptr [rdx + r9]
	cmovne ecx, edi
	cmovp ecx, edi
	add r9, 4
	jmp .Lv3_acef1
.Lv3_acf13:
	cmp r14d, r8d
	jne .Lv3_ad1eb
	test ecx, ecx
	je .Lv3_ad1eb
.Lv3_acf24:
	test ecx, ecx
	mov eax, r14d
	cmove eax, ecx
	xor r15d, r15d
	cmp r14d, 100
	cmove eax, r15d
	mov dword ptr [rip + data_2f63bc_v3], eax
	test ecx, ecx
	je .Lv3_ad238
.Lv3_acf45:
	xor r15d, r15d
	mov r14d, 0
	test bl, bl
	jne .Lv3_acf67
.Lv3_acf52:
	mov r15d, dword ptr [rip + world_engine_state_mode]
	xor r14d, r14d
	cmp dword ptr [rip + is_weather_pad_bit_one], 0
	setne r14b
.Lv3_acf67:
	test r15d, r15d
	sete al
	and al, byte ptr [rip + data_2f6328_v3]
	cmp al, 1
	jne .Lv3_acfa2
	xor eax, eax
	cmp byte ptr [rip + data_2f6329_v3], 0
	lea rsi, [rbp - 80]
	sete al
	mov qword ptr [rsi], rax
	push 1
	pop rdx
	lea rcx, [rbp - 112]
	mov edi, 111810848
	call call_native_guarded
	mov byte ptr [rip + data_2f6328_v3], 0
.Lv3_acfa2:
	mov r11d, dword ptr [rip + data_2f6334_v3]
	mov eax, dword ptr [rip + data_2f633c_v3]
	mov r12d, dword ptr [rip + data_2f6338_v3]
	lea rcx, [rip + data_27ec90_v3]
	lea rdx, [rip + data_2f6340_v3]
	xor esi, esi
	or eax, r11d
	or eax, r12d
.Lv3_acfcc:
	cmp rsi, 26
	je .Lv3_acffa
	movzx edi, word ptr [rcx]
	bt eax, esi
	vmovss xmm0, dword ptr [4*rdi + 229330932]
	jb .Lv3_acfed
	vucomiss xmm0, xmm0
	jp .Lv3_acfed
	vmovss dword ptr [rdx], xmm0
.Lv3_acfed:
	inc rsi
	add rcx, 2
	add rdx, 4
	jmp .Lv3_acfcc
.Lv3_acffa:
	mov dword ptr [rbp - 68], r15d
	test bl, bl
	je .Lv3_ad010
	and dword ptr [rip + data_2f63ac_v3], 0
	xor eax, eax
	jmp .Lv3_ad66f
.Lv3_ad010:
	mov dword ptr [rbp - 60], r12d
	mov dword ptr [rbp - 64], r11d
	mov qword ptr [rbp - 48], 0
	mov r12d, 0
	cmp dword ptr [rip + is_weather_pad_bit_two], 0
	je .Lv3_ad043
	mov eax, 263
	movabs rcx, 627065227316
	bextr r12d, dword ptr [rcx], eax
.Lv3_ad043:
	mov dword ptr [rip + data_2f63ac_v3], r12d
	xor ebx, ebx
	mov eax, dword ptr [rip + int_2ef070]
	mov dword ptr [rbp - 56], eax
	mov r13d, dword ptr [rip + int_2cb184]
.Lv3_ad05c:
	movsxd r15, dword ptr [rbp - 48]
	cmp rbx, 4
	je .Lv3_ad1c6
	mov edi, ebx
	call get_color_pair
	mov qword ptr [rbp - 432], rax
	mov qword ptr [rbp - 424], rdx
	test eax, eax
	je .Lv3_ad1be
	cmp dword ptr [rbp - 56], 0
	movabs r8, 4294967296
	setne al
	cmp rbx, 1
	sete cl
	test cl, al
	jne .Lv3_ad1be
	vmovss xmm2, dword ptr [rip + int_240660]
	vxorps xmm0, xmm0, xmm0
	cmp rbx, 2
	jb .Lv3_ad0c1
	vmovss xmm0, dword ptr [rip + int_23fd10]
.Lv3_ad0c1:
	lea rax, [rip + data_2430d8_v3]
	lea rcx, [rbp - 1224]
	movzx edx, word ptr [rax + 2*rbx]
	imul rax, r15, 12
	shl r15, 32
	lea rsi, [rcx + rax]
	lea rcx, [rbp - 1212]
	add rax, rcx
	xor ecx, ecx
.Lv3_ad0eb:
	cmp rcx, 3
	je .Lv3_ad11d
	vcvtsi2ss xmm1, xmm15, dword ptr [rbp + 4*rcx - 428]
	lea edi, [rdx + rcx]
	inc rcx
	add r15, r8
	add rax, 12
	mov dword ptr [rsi - 8], edi
	vdivss xmm1, xmm1, xmm2
	vmovss dword ptr [rsi - 4], xmm1
	vmovss dword ptr [rsi], xmm0
	add rsi, 12
	jmp .Lv3_ad0eb
.Lv3_ad11d:
	cmp rbx, 1
	jne .Lv3_ad15d
	mov rax, qword ptr [rbp - 48]
	sar r15, 32
	lea eax, [rax + rcx + 1]
	mov qword ptr [rbp - 48], rax
	imul rax, r15, 12
	vcvtsi2ss xmm0, xmm15, dword ptr [rip + int_2cb814]
	mov dword ptr [rbp + rax - 1232], 461
	vmovss dword ptr [rbp + rax - 1228], xmm0
	and dword ptr [rbp + rax - 1224], 0
	jmp .Lv3_ad1be
.Lv3_ad15d:
	cmp rbx, 3
	jne .Lv3_ad1b1
	mov rcx, qword ptr [rbp - 48]
	add ecx, 9
	mov qword ptr [rbp - 48], rcx
	xor ecx, ecx
.Lv3_ad170:
	cmp rcx, 3
	je .Lv3_ad1be
	vcvtsi2ss xmm0, xmm15, dword ptr [rbp + 4*rcx - 428]
	mov edx, ecx
	or edx, 584
	mov dword ptr [rax - 20], edx
	lea edx, [rcx + 593]
	inc rcx
	vdivss xmm0, xmm0, xmm2
	vmovss dword ptr [rax - 16], xmm0
	and dword ptr [rax - 12], 0
	mov dword ptr [rax - 8], edx
	vmovss dword ptr [rax - 4], xmm0
	and dword ptr [rax], 0
	add rax, 24
	jmp .Lv3_ad170
.Lv3_ad1b1:
	mov rax, qword ptr [rbp - 48]
	mov eax, eax
	add rax, rcx
	mov qword ptr [rbp - 48], rax
.Lv3_ad1be:
	inc rbx
	jmp .Lv3_ad05c
.Lv3_ad1c6:
	cmp dword ptr [rbp - 56], 0
	je .Lv3_ad26f
	imul rax, r15, 12
	vxorps xmm0, xmm0, xmm0
	lea rax, [rbp + rax - 1232]
	mov dword ptr [rax], 461
	jmp .Lv3_ad29c
.Lv3_ad1eb:
	vcvtsi2ss xmm1, xmm15, eax
	vcvtsi2ss xmm2, xmm15, r14d
	xor edi, edi
.Lv3_ad1f6:
	cmp rdi, 12
	je .Lv3_acf24
	test ecx, ecx
	je .Lv3_ad218
	vmulss xmm3, xmm2, dword ptr [rdi + rsi]
	vdivss xmm3, xmm3, xmm0
.Lv3_ad20d:
	vmovss dword ptr [rdx + rdi], xmm3
.Lv3_ad212:
	add rdi, 4
	jmp .Lv3_ad1f6
.Lv3_ad218:
	test eax, eax
	je .Lv3_ad212
	vmovss xmm4, dword ptr [rdx + rdi]
	vmovss xmm3, dword ptr [rdi + rsi]
	vmulss xmm5, xmm3, xmm1
	vdivss xmm5, xmm5, xmm0
	vucomiss xmm4, xmm5
	jne .Lv3_ad212
	jnp .Lv3_ad20d
	jmp .Lv3_ad212
.Lv3_ad238:
	mov dword ptr [rip + timecycle_strength_percent], 100
	mov r14d, 0
	inc dword ptr [rip + option_change_revision]
	test bl, bl
	jne .Lv3_acf67
	lea rdi, [rip + data_258679_v3]
	call translate_text
	mov rdi, rax
	call show_refusal_message
	jmp .Lv3_acf52
.Lv3_ad26f:
	cmp r13d, 100
	je .Lv3_ad2af
	vcvtsi2ss xmm0, xmm15, r13d
	vmulss xmm0, xmm0, dword ptr [rip + int_23ff68]
	imul rax, r15, 12
	vdivss xmm0, xmm0, dword ptr [rip + int_240a00]
	lea rax, [rbp + rax - 1232]
	mov dword ptr [rax], 459
.Lv3_ad29c:
	mov rcx, qword ptr [rbp - 48]
	vmovss dword ptr [rax + 4], xmm0
	and dword ptr [rax + 8], 0
	inc ecx
	mov qword ptr [rbp - 48], rcx
.Lv3_ad2af:
	mov eax, dword ptr [rip + int_2ef074]
	lea ecx, [rax - 1]
	cmp ecx, 5
	ja .Lv3_ad31e
	lea rdx, [rip + data_27ecd0_v3]
	mov rdi, qword ptr [rbp - 48]
	movzx esi, word ptr [rdx + 4*rax]
	movzx eax, word ptr [rdx + 4*rax + 2]
	movsxd rdi, edi
	vcvtsi2ss xmm0, xmm15, esi
	imul rcx, rdi, 12
	movabs rsi, 4922032521216
	add edi, 2
	mov qword ptr [rbp - 48], rdi
	mov dword ptr [rbp + rcx - 1232], 1145
	vmovss dword ptr [rbp + rcx - 1228], xmm0
	vcvtsi2ss xmm0, xmm15, eax
	mov qword ptr [rbp + rcx - 1224], rsi
	vmovss dword ptr [rbp + rcx - 1216], xmm0
	and dword ptr [rbp + rcx - 1212], 0
.Lv3_ad31e:
	mov edx, dword ptr [rip + weather_override_mode]
	mov ecx, dword ptr [rip + cloud_amount_setting]
	mov esi, dword ptr [rip + cloud_height_setting]
	xor eax, eax
	mov r8d, 0
	lea edi, [rsi - 2001]
	cmp edi, 4294965325
	jb .Lv3_ad41f
	vcvtsi2ss xmm0, xmm15, esi
	cmp edx, 1
	jne .Lv3_ad3c6
	vmovss xmm1, dword ptr [rip + int_2ef05c]
	vxorps xmm2, xmm2, xmm2
	vucomiss xmm1, xmm2
	jb .Lv3_ad41f
	vmovss xmm2, dword ptr [rip + int_240a04]
	vucomiss xmm2, xmm1
	jbe .Lv3_ad41f
	vaddss xmm2, xmm1, dword ptr [rip + int_23ffc8]
	vmovss xmm3, dword ptr [rip + int_24014c]
	vdivss xmm2, xmm2, dword ptr [rip + int_23fff8]
	vmaxss xmm3, xmm3, xmm2
	vcmpltss xmm2, xmm2, xmm0
	vblendvps xmm0, xmm0, xmm3, xmm2
	.byte 0xc4,0xe2,0x79,0xb9,0x0d,0x79,0x3a,0x19,0x00
	vmovss xmm2, dword ptr [rip + int_23fd10]
	vmaxss xmm1, xmm2, xmm1
	jmp .Lv3_ad3e5
.Lv3_ad3b9:
	mov eax, dword ptr [rip + timecycle_strength_percent]
	xor ebx, ebx
	jmp .Lv3_ace48
.Lv3_ad3c6:
	cmp edx, 2
	lea esi, [rcx - 501]
	setne dl
	cmp esi, 4294966796
	setb sil
	or sil, dl
	jne .Lv3_ad41f
	vcvtsi2ss xmm1, xmm15, ecx
.Lv3_ad3e5:
	movsxd rcx, dword ptr [rbp - 48]
	vaddss xmm0, xmm0, xmm1
	movabs rdx, 2289217568768
	imul rcx, rcx, 12
	lea rcx, [rbp + rcx - 1232]
	mov dword ptr [rcx], 532
	vmovss dword ptr [rcx + 4], xmm1
	mov qword ptr [rcx + 8], rdx
	vmovss dword ptr [rcx + 16], xmm0
	and dword ptr [rcx + 20], 0
	push 2
	pop r8
.Lv3_ad41f:
	vmovss xmm0, dword ptr [rip + int_23fd10]
	vmovss xmm1, dword ptr [rip + int_240a00]
	mov dword ptr [rbp - 72], r8d
	lea r8, [rip + data_27ec90_v3]
	lea r9, [rip + data_2f6340_v3]
	xor esi, esi
	xor r11d, r11d
	xor edx, edx
.Lv3_ad448:
	cmp rsi, 5
	je .Lv3_ad546
	lea rcx, [rip + data_2cb830_v3]
	vmovaps xmm2, xmm0
	mov ecx, dword ptr [rcx + 4*rsi]
	cmp dword ptr [rip + data_2f63b8_v3], 0
	je .Lv3_ad48a
	cmp dword ptr [rip + data_2f63c0_v3], 0
	vmovaps xmm2, xmm0
	jne .Lv3_ad48a
	vcvtsi2ss xmm2, xmm15, ecx
	vdivss xmm3, xmm2, xmm1
	vxorps xmm2, xmm2, xmm2
	test ecx, ecx
	js .Lv3_ad48a
	vmovaps xmm2, xmm3
.Lv3_ad48a:
	lea rcx, [rip + data_27ed98_v3]
	movsxd r11, r11d
	mov qword ptr [rbp - 56], rsi
	xor edi, edi
	movzx ebx, byte ptr [rsi + rcx]
	lea rsi, [r11 + r11]
	lea r15, [4*r11]
.Lv3_ad4aa:
	cmp r11, rbx
	jge .Lv3_ad53a
	lea ecx, [r11 - 1]
	vxorps xmm3, xmm3, xmm3
	cmp ecx, 9
	jb .Lv3_ad4c4
	vmovaps xmm3, xmm2
.Lv3_ad4c4:
	test r12d, r12d
	jne .Lv3_ad4cd
	vmovaps xmm3, xmm2
.Lv3_ad4cd:
	test r11, r11
	sete r13b
	test r14b, r13b
	jne .Lv3_ad52e
	vucomiss xmm0, xmm3
	jbe .Lv3_ad52e
	vmovaps xmm4, xmm0
	cmp ecx, 3
	jb .Lv3_ad4ec
	vxorps xmm4, xmm4, xmm4
.Lv3_ad4ec:
	lea r10, [r15 + 2*rdi]
	movsxd rcx, edx
	lea r13, [rsi + rdi]
	bts eax, r11d
	inc edx
	vmovss xmm5, dword ptr [r9 + r10]
	imul rcx, rcx, 12
	movzx r13d, word ptr [r8 + r13]
	mov dword ptr [rbp + rcx - 432], r13d
	vsubss xmm5, xmm5, xmm4
	vfmadd213ss xmm5, xmm3, xmm4
	vmovss dword ptr [rbp + rcx - 428], xmm5
	and dword ptr [rbp + rcx - 424], 0
.Lv3_ad52e:
	inc r11
	add rdi, 2
	jmp .Lv3_ad4aa
.Lv3_ad53a:
	mov rsi, qword ptr [rbp - 56]
	inc rsi
	jmp .Lv3_ad448
.Lv3_ad546:
	mov ebx, dword ptr [rbp - 72]
	add ebx, dword ptr [rbp - 48]
	mov ecx, ebx
	or ecx, edx
	sete cl
	push 14
	pop rsi
	push 66
	pop r13
	cmove r13d, esi
	mov esi, dword ptr [rbp - 68]
	test esi, esi
	je .Lv3_ad5cf
	cmp esi, 2
	mov r11d, dword ptr [rbp - 64]
	mov r12d, dword ptr [rbp - 60]
	mov r8d, 168
	mov edi, 156
	lea r9, [rip + data_27ecf0_v3]
	setge sil
	cmovge rdi, r8
	xor r8d, r8d
	and sil, r14b
	and sil, cl
.Lv3_ad593:
	cmp rdi, r8
	je .Lv3_ad5d7
	cmp r8, 144
	sete cl
	test cl, sil
	jne .Lv3_ad5c9
	movsxd rcx, ebx
	mov r10d, dword ptr [r8 + r9 + 8]
	mov r15, qword ptr [r8 + r9]
	inc ebx
	imul rcx, rcx, 12
	mov dword ptr [rbp + rcx - 1224], r10d
	mov qword ptr [rbp + rcx - 1232], r15
.Lv3_ad5c9:
	add r8, 12
	jmp .Lv3_ad593
.Lv3_ad5cf:
	mov r11d, dword ptr [rbp - 64]
	mov r12d, dword ptr [rbp - 60]
.Lv3_ad5d7:
	test r14d, r14d
	je .Lv3_ad5f9
	movsxd rcx, ebx
	inc ebx
	imul rcx, rcx, 12
	mov dword ptr [rbp + rcx - 1232], 741
	and qword ptr [rbp + rcx - 1228], 0
.Lv3_ad5f9:
	push 5
	pop r10
	movsxd rcx, ebx
	movsxd rsi, edx
	lea r8, [rbp - 432]
	imul rdi, rcx, 12
	lea rdx, [rbp + rdi - 1232]
	xor edi, edi
.Lv3_ad618:
	cmp rdi, rsi
	jge .Lv3_ad642
	lea r9, [rcx + rdi]
	cmp r9, 60
	jge .Lv3_ad642
	mov r9d, dword ptr [r8 + 8]
	mov rbx, qword ptr [r8]
	inc rdi
	add r8, 12
	mov dword ptr [rdx + 8], r9d
	mov qword ptr [rdx], rbx
	add rdx, 12
	jmp .Lv3_ad618
.Lv3_ad642:
	add rcx, rdi
	je .Lv3_ad66f
	mov esi, r13d
.Lv3_ad64a:
	cmp rcx, rsi
	jge .Lv3_ad80e
	mov edi, dword ptr [rbp - 1224]
	inc rcx
	mov dword ptr [rdx + 8], edi
	mov rdi, qword ptr [rbp - 1232]
	mov qword ptr [rdx], rdi
	add rdx, 12
	jmp .Lv3_ad64a
.Lv3_ad66f:
	xor r13d, r13d
.Lv3_ad672:
	mov rbx, qword ptr [rip + data_2f63b0_v3]
	mov dword ptr [rip + data_2f633c_v3], r12d
	mov dword ptr [rip + data_2f6338_v3], r11d
	mov dword ptr [rip + data_2f6334_v3], eax
	test r13d, r13d
	jne .Lv3_ad69c
	cmp dword ptr [rbx + 16], 0
	je .Lv3_ada9e
.Lv3_ad69c:
	mov edi, GAME_DB96A38
	call read_game_global_pointer
	mov r12d, dword ptr [GAME_DB96A00]
	mov r15, rax
	xor eax, eax
	cmp r13d, 66
	mov ecx, 4184793450
	mov r14d, 3602803218
	cmovne ecx, eax
	cmp r13d, 14
	cmovne r14d, ecx
	test r14d, r14d
	je .Lv3_ad6dd
	mov edi, r14d
	mov esi, r13d
	call get_registry_entry_value
.Lv3_ad6dd:
	mov edi, dword ptr [rbx + 16]
	mov qword ptr [rbp - 56], rax
	test edi, edi
	je .Lv3_ad787
	cmp r14d, edi
	jne .Lv3_ad700
	cmp qword ptr [rbx], rax
	jne .Lv3_ad700
	cmp qword ptr [rbx + 8], r15
	je .Lv3_ad787
.Lv3_ad700:
	mov esi, dword ptr [rbx + 20]
	call get_registry_entry_value
	mov rbx, qword ptr [rip + data_2f63b0_v3]
	cmp r12d, 256
	ja .Lv3_ad752
	test r15, r15
	je .Lv3_ad752
	cmp r15, qword ptr [rbx + 8]
	jne .Lv3_ad752
	mov rcx, qword ptr [rip + data_2f63c8_v3]
	lea rdx, [r15 + 28]
	xor esi, esi
.Lv3_ad730:
	cmp r12, rsi
	je .Lv3_ad752
	mov rdi, qword ptr [rcx + 8*rsi]
	test rdi, rdi
	je .Lv3_ad749
	mov r8d, dword ptr [rdx]
	cmp r8d, dword ptr [rbx + 16]
	jne .Lv3_ad749
	mov dword ptr [rdx], edi
.Lv3_ad749:
	inc rsi
	add rdx, 56
	jmp .Lv3_ad730
.Lv3_ad752:
	test rax, rax
	je .Lv3_ad76f
	cmp qword ptr [rbx], rax
	jne .Lv3_ad76f
	mov ecx, dword ptr [rbx + 20]
	lea rsi, [rbx + 24]
	mov rdi, rax
	imul rdx, rcx, 12
	call memcpy
.Lv3_ad76f:
	mov rdi, qword ptr [rip + data_2f63c8_v3]
	mov ecx, 512
	xor eax, eax
	rep stosd dword ptr es:[rdi], eax
	and dword ptr [rbx + 16], 0
	mov rax, qword ptr [rbp - 56]
.Lv3_ad787:
	test r13d, r13d
	je .Lv3_ada9e
	mov rdi, rax
	call is_valid_pointer
	test eax, eax
	je .Lv3_ad7c5
	mov rdi, r15
	call is_valid_pointer
	test eax, eax
	lea ecx, [r12 - 257]
	sete al
	cmp ecx, 4294967040
	setb cl
	or cl, al
	cmp cl, 1
	jne .Lv3_ad8a4
.Lv3_ad7c5:
	cmp r13d, 66
	jne .Lv3_ad859
	call reset_zombie_counters
	xor eax, eax
	mov dword ptr [rip + weather_override_mode], eax
	mov dword ptr [rip + data_2f63b8_v3], eax
	inc dword ptr [rip + option_change_revision]
	mov eax, dword ptr [rip + picked_timecycle_color]
	cmp eax, 671088640
	jb .Lv3_ad867
	mov eax, dword ptr [rip + picked_timecycle_color]
	cmp eax, 1006632959
	ja .Lv3_ad867
	mov dword ptr [rip + colour_picker_owner], 2
	jmp .Lv3_ad867
.Lv3_ad80e:
	imul rcx, rsi, 12
	xor edx, edx
	push 4
	pop rsi
.Lv3_ad817:
	cmp rcx, rdx
	je .Lv3_ad672
	mov edi, dword ptr [rbp + rdx - 1232]
	mov r8d, r10d
	cmp edi, 645
	ja .Lv3_ad848
	mov r8d, esi
	cmp edi, 95
	ja .Lv3_ad848
	xor r8d, r8d
	cmp edi, 93
	setae r8b
	lea r8d, [r8 + 2*r8]
.Lv3_ad848:
	add r8d, edi
	mov dword ptr [rbp + rdx - 1232], r8d
	add rdx, 12
	jmp .Lv3_ad817
.Lv3_ad859:
	xor eax, eax
	mov dword ptr [rip + world_engine_state_mode], eax
	mov dword ptr [rip + is_weather_pad_bit_one], eax
.Lv3_ad867:
	cmp dword ptr [rip + data_2f63ac_v3], 0
	je .Lv3_ad87a
	mov dword ptr [rip + is_weather_pad_bit_two], 0
.Lv3_ad87a:
	lea rdi, [rip + data_25548c_v3]
	call translate_text
	mov rdi, rax
	call show_refusal_message
	mov esi, r14d
	lea rdi, [rip + data_255434_v3]
	xor eax, eax
	call write_log_line
	jmp .Lv3_ada9e
.Lv3_ad8a4:
	mov eax, dword ptr [GAME_DB96D10]
	mov dword ptr [rbp - 432], eax
	mov edx, dword ptr [GAME_DB96D14]
	mov dword ptr [rbp - 428], edx
	mov ecx, dword ptr [GAME_DB96D4C]
	mov dword ptr [rbp - 424], ecx
	cmp r13d, 66
	jne .Lv3_ad989
	vmovss xmm0, dword ptr [GAME_DB96D18]
	vucomiss xmm0, dword ptr [rip + int_240138]
	cmovae eax, edx
	cmp ecx, r12d
	cmovb eax, ecx
	xor ebx, ebx
	mov ecx, 0
	cmp eax, r12d
	jae .Lv3_ad95d
	mov eax, eax
	mov rdx, qword ptr [rip + data_2f63c8_v3]
	imul rcx, rax, 56
	mov rdi, qword ptr [rdx + 8*rax]
	mov rax, qword ptr [rip + data_2f63b0_v3]
	mov ecx, dword ptr [r15 + rcx + 28]
	test rdi, rdi
	cmove edi, ecx
	cmp ecx, dword ptr [rax + 16]
	cmovne edi, ecx
	push 5
	pop rbx
	cmp edi, 3996694354
	je .Lv3_ad951
	cmp edi, 635170374
	je .Lv3_ad94e
	cmp edi, 1930511446
	je .Lv3_ad951
	xor ebx, ebx
	mov ecx, 0
	cmp edi, 1876696894
	jne .Lv3_ad95d
.Lv3_ad94e:
	push 6
	pop rbx
.Lv3_ad951:
	mov esi, ebx
	call get_registry_entry_value
	mov rcx, rax
	mov ebx, ebx
.Lv3_ad95d:
	mov rdi, rcx
	mov qword ptr [rbp - 48], rcx
	call is_valid_pointer
	test eax, eax
	je .Lv3_ad989
	imul rdx, rbx, 12
	neg rbx
	mov rsi, qword ptr [rbp - 48]
	imul rax, rbx, 12
	lea rdi, [rbp + rax - 440]
	call memcpy
.Lv3_ad989:
	mov rdi, qword ptr [rip + data_2f63b0_v3]
	cmp dword ptr [rdi + 16], 0
	je .Lv3_ad9a0
	mov rbx, qword ptr [rbp - 56]
	imul r13d, r13d, 12
	jmp .Lv3_ad9c6
.Lv3_ad9a0:
	mov rbx, qword ptr [rbp - 56]
	mov qword ptr [rdi], rbx
	mov qword ptr [rdi + 8], r15
	mov dword ptr [rdi + 16], r14d
	mov dword ptr [rdi + 20], r13d
	imul r13d, r13d, 12
	add rdi, 24
	mov rsi, rbx
	mov rdx, r13
	call memcpy
.Lv3_ad9c6:
	lea rsi, [rbp - 1232]
	mov rdi, rbx
	mov rdx, r13
	call memcmp
	test eax, eax
	je .Lv3_ad9ee
	lea rsi, [rbp - 1232]
	mov rdi, rbx
	mov rdx, r13
	call memcpy
.Lv3_ad9ee:
	mov rax, qword ptr [rip + data_2f63c8_v3]
	xor ecx, ecx
	movabs r8, 4294967296
.Lv3_ada01:
	cmp rcx, 3
	je .Lv3_ada32
	mov edx, dword ptr [rbp + 4*rcx - 432]
	cmp edx, r12d
	jae .Lv3_ada2d
	imul rsi, rdx, 56
	mov edi, dword ptr [r15 + rsi + 28]
	cmp edi, r14d
	je .Lv3_ada2d
	or rdi, r8
	mov qword ptr [rax + 8*rdx], rdi
	mov dword ptr [r15 + rsi + 28], r14d
.Lv3_ada2d:
	inc rcx
	jmp .Lv3_ada01
.Lv3_ada32:
	mov eax, dword ptr [rbp - 68]
	test eax, eax
	je .Lv3_ada83
	test byte ptr [rip + data_2f6328_v3], 1
	jne .Lv3_ada83
	mov al, byte ptr [180809444]
	mov byte ptr [rip + data_2f6328_v3], 1
	mov byte ptr [rip + data_2f6329_v3], al
.Lv3_ada56:
	mov eax, dword ptr [rip + menu_frame_counter]
	lea rsi, [rbp - 80]
	mov qword ptr [rsi], 1
	or eax, 1
	mov dword ptr [rip + data_2f632c_v3], eax
	push 1
	pop rdx
	lea rcx, [rbp - 112]
	mov edi, 111810848
	call call_native_guarded
	jmp .Lv3_ada9e
.Lv3_ada83:
	test eax, eax
	je .Lv3_ada9e
	mov eax, dword ptr [rip + data_2f632c_v3]
	test eax, eax
	je .Lv3_ada56
	mov ecx, dword ptr [rip + menu_frame_counter]
	sub ecx, eax
	cmp ecx, 60
	jae .Lv3_ada56
.Lv3_ada9e:
	add rsp, 1192
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.endif
	.size update_timecycle_and_clouds, . - update_timecycle_and_clouds
.endif

// Sets the rain level, clamped to the allowed range.
.ifndef FROM_C_set_rain_level
	.section .text.set_rain_level,"ax",@progbits
	.globl set_rain_level
	.type set_rain_level,@function
set_rain_level:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	xor ebx, ebx
	cmp byte ptr [GAME_EB586B1], 0
	jne .L130c64
	vmovss xmm1, dword ptr [rip + int_23fd10]
	vbroadcastss xmm2, dword ptr [rip + int_2403e8]
	and qword ptr [rsp], 0
	vminss xmm1, xmm1, xmm0
	vcmpltss xmm0, xmm0, dword ptr [rip + int_2403e8]
	vblendvps xmm0, xmm1, xmm2, xmm0
	vextractps edx, xmm0, 0
	push 1
	pop rbx
	mov edi, NATIVE_SET_TIME_SCALE
	mov esi, ebx
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_with_arguments
.L130c64:
	mov eax, ebx
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size set_rain_level, . - set_rain_level
.endif

// Unsure: reads the hash of the current entry of a game cycle table.
.ifndef FROM_C_get_current_weather_hash
	.section .text.get_current_weather_hash,"ax",@progbits
	.globl get_current_weather_hash
	.type get_current_weather_hash,@function
get_current_weather_hash:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov r14d, dword ptr [GAME_DB970C8]
	mov r15d, dword ptr [GAME_DB970CC]
	movzx eax, word ptr [GAME_DB970C0]
	xor ebx, ebx
	cmp r14d, eax
	jae .L15126b
	mov edi, GAME_DB970B8
	call read_game_global_pointer
	test rax, rax
	je .L15126b
	imul rcx, r14, 24
	movzx edx, word ptr [rax + rcx + 16]
	cmp r15d, edx
	jae .L15126b
	mov r14, qword ptr [rax + rcx + 8]
	jmp .L15126e
.L15126b:
	xor r14d, r14d
.L15126e:
	mov rdi, r14
	call is_valid_pointer
	test eax, eax
	je .L151282
	imul eax, r15d, 40
	mov ebx, dword ptr [r14 + rax]
.L151282:
	mov eax, ebx
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size get_current_weather_hash, . - get_current_weather_hash
.endif

// Returns a weather slot's hash unless it is already in use.
.ifndef FROM_C_get_unused_weather_hash
	.section .text.get_unused_weather_hash,"ax",@progbits
	.globl get_unused_weather_hash
	.type get_unused_weather_hash,@function
get_unused_weather_hash:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov r14, rdi
	mov edi, GAME_DB96A38
	call read_game_global_pointer
	mov edi, GAME_DB96A58
	mov rbx, rax
	call read_game_global_pointer
	mov edx, dword ptr [r14]
	test rbx, rbx
	mov rcx, rax
	setne al
	test edx, edx
	setns sil
	and sil, al
	xor eax, eax
	cmp sil, 1
	jne .L152be5
	mov esi, dword ptr [GAME_DB96A00]
	mov edx, edx
	cmp edx, 255
	ja .L152be5
	cmp edx, esi
	jae .L152be5
	imul rax, rdx, 56
	mov eax, dword ptr [rbx + rax]
	test eax, eax
	setne dl
	test rcx, rcx
	setne sil
	and sil, dl
	cmp sil, 1
	jne .L152be5
	xor edx, edx
.L152bc8:
	mov esi, dword ptr [GAME_DB96A54]
	cmp rdx, rsi
	jae .L152be5
	cmp rdx, 63
	ja .L152be5
	cmp dword ptr [rcx + 8*rdx], eax
	lea rdx, [rdx + 1]
	jne .L152bc8
	xor eax, eax
.L152be5:
	pop rbx
	pop r14
	pop rbp
	ret
	.size get_unused_weather_hash, . - get_unused_weather_hash
.endif

// Puts the weather and its values back after the job changed them.
.ifndef FROM_C_restore_job_weather
	.section .text.restore_job_weather,"ax",@progbits
	.globl restore_job_weather
	.type restore_job_weather,@function
restore_job_weather:
	cmp dword ptr [rip + job_weather_state], 0
	je .L152ea8
	push rbp
	mov rbp, rsp
	and dword ptr [rip + job_weather_state], 0
	call was_weather_changed_elsewhere
	mov edi, dword ptr [rip + has_job_changed_weather]
	test eax, eax
	sete al
	test edi, edi
	setne cl
	and cl, al
	cmp cl, 1
	jne .L152ea9
	call set_weather_now
	jmp .L152ecd
.L152ea8:
	ret
.L152ea9:
	test byte ptr [rip + weather_changed_elsewhere_bits], 1
	jne .L152ecd
	vmovss xmm0, dword ptr [rip + job_weather_blend]
	mov edi, dword ptr [rip + job_previous_weather]
	mov esi, dword ptr [rip + job_weather_hash]
	xor edx, edx
	call set_weather_mix
.L152ecd:
	vmovss xmm0, dword ptr [rip + weather_int_2ec160]
	xor edi, edi
	xor esi, esi
	call apply_weather_value
	vmovss xmm0, dword ptr [rip + weather_int_2ec164]
	push 1
	pop rdi
	xor esi, esi
	call apply_weather_value
	vcvtsi2ss xmm0, xmm15, dword ptr [rip + weather_int_2ec168]
	mov esi, dword ptr [rip + weather_int_2ec16c]
	push 2
	pop rdi
	pop rbp
	jmp apply_weather_value
	.size restore_job_weather, . - restore_job_weather
.endif

// Notes when the game changed the weather itself.
.ifndef FROM_C_was_weather_changed_elsewhere
	.section .text.was_weather_changed_elsewhere,"ax",@progbits
	.globl was_weather_changed_elsewhere
	.type was_weather_changed_elsewhere,@function
was_weather_changed_elsewhere:
	mov eax, dword ptr [GAME_DB96D4C]
	cmp eax, dword ptr [rip + weather_type_set_by_menu]
	jne .L1532d7
	mov eax, dword ptr [GAME_DB96D30]
	not eax
	shr eax, 31
	jmp .L1532da
.L1532d7:
	push 1
	pop rax
.L1532da:
	or eax, dword ptr [rip + weather_changed_elsewhere_bits]
	mov dword ptr [rip + weather_changed_elsewhere_bits], eax
	and eax, 1
	ret
	.size was_weather_changed_elsewhere, . - was_weather_changed_elsewhere
.endif

// Calls the persistent weather native.
.ifndef FROM_C_set_weather_now
	.section .text.set_weather_now,"ax",@progbits
	.globl set_weather_now
	.type set_weather_now,@function
set_weather_now:
	push rbp
	mov rbp, rsp
	sub rsp, 96
	vmovaps ymm0, ymmword ptr [rip + block_244f20]
	mov eax, edi
	lea rsi, [rbp - 96]
	lea rcx, [rbp - 32]
	mov qword ptr [rsi], rax
	vmovups ymmword ptr [rsi + 8], ymm0
	and qword ptr [rsi + 40], 0
	vxorps xmm0, xmm0, xmm0
	mov qword ptr [rsi + 48], 1
	vmovups ymmword ptr [rcx], ymm0
	push 7
	pop rdx
	mov edi, NATIVE_SET_WEATHER_TYPE
	vzeroupper
	call call_native_with_result
	add rsp, 96
	pop rbp
	ret
	.size set_weather_now, . - set_weather_now
.endif

// Calls the weather native with two types and a blend.
.ifndef FROM_C_set_weather_mix
	.section .text.set_weather_mix,"ax",@progbits
	.globl set_weather_mix
	.type set_weather_mix,@function
set_weather_mix:
	push rbp
	mov rbp, rsp
	sub rsp, 64
	mov ecx, edi
	lea rax, [rbp - 64]
	mov qword ptr [rax], rcx
	mov ecx, esi
	mov qword ptr [rax + 8], rcx
	vmovd ecx, xmm0
	vpxor xmm0, xmm0, xmm0
	mov qword ptr [rax + 16], rcx
	mov ecx, edx
	mov qword ptr [rax + 24], rcx
	lea rcx, [rbp - 32]
	vmovdqu ymmword ptr [rcx], ymm0
	push 4
	pop rdx
	mov edi, NATIVE_SET_CURR_WEATHER_STATE
	mov rsi, rax
	vzeroupper
	call call_native_with_result
	add rsp, 64
	pop rbp
	ret
	.size set_weather_mix, . - set_weather_mix
.endif

// Sets one of three weather values once and remembers that it did.
.ifndef FROM_C_apply_weather_value
	.section .text.apply_weather_value,"ax",@progbits
	.globl apply_weather_value
	.type apply_weather_value,@function
apply_weather_value:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 16
	mov r14d, esi
	vmovss dword ptr [rbp - 36], xmm0
	mov ebx, edi
	call get_weather_value_version
	mov ecx, dword ptr [rip + weather_changed_elsewhere_bits]
	mov r15d, ebx
	lea r12, [rip + storm_job_table]
	push 2
	pop rdx
	shlx edx, edx, ebx
	cmp eax, dword ptr [r12 + 4*r15 + 216]
	jne .L15340a
	test ecx, edx
	jne .L153412
	vmovss xmm0, dword ptr [rbp - 36]
	lea rax, [rip + weather_data_279194]
	cmp ebx, 2
	movsxd rcx, r14d
	mov edi, dword ptr [rax + 4*r15]
	vcvttss2si eax, xmm0
	vmovd edx, xmm0
	cmove edx, eax
	and qword ptr [rsp], 0
	push 2
	pop rsi
	xor r8d, r8d
	xor r9d, r9d
	call call_native_with_arguments
	mov edi, ebx
	call get_weather_value_version
	mov dword ptr [r12 + 4*r15 + 216], eax
	jmp .L153412
.L15340a:
	or ecx, edx
	mov dword ptr [rip + weather_changed_elsewhere_bits], ecx
.L153412:
	add rsp, 16
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size apply_weather_value, . - apply_weather_value
.endif

// Returns a counter showing whether a weather value can be set.
.ifndef FROM_C_get_weather_value_version
	.section .text.get_weather_value_version,"ax",@progbits
	.globl get_weather_value_version
	.type get_weather_value_version,@function
get_weather_value_version:
	cmp edi, 1
	mov eax, GAME_DB96F94
	mov ecx, GAME_E090A14
	cmove rcx, rax
	test edi, edi
	mov eax, GAME_D4B56B0
	cmovne rax, rcx
	mov eax, dword ptr [rax]
	cmp edi, 1
	je .L153457
	test edi, edi
	mov ecx, GAME_D4B56B8
	mov edx, GAME_E090A10
	cmove rdx, rcx
	cmp byte ptr [rdx], 0
	je .L15345a
.L153457:
	inc eax
	ret
.L15345a:
	xor eax, eax
	ret
	.size get_weather_value_version, . - get_weather_value_version
.endif

// Runs the tornado each frame, including its particle effects.
.ifndef FROM_C_update_tornado
	.section .text.update_tornado,"ax",@progbits
	.globl update_tornado
	.type update_tornado,@function
update_tornado:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 344
	cmp dword ptr [rip + is_frame_rate_high], 0
	mov ebx, edi
	push 30
	pop rax
	push 60
	pop r14
	cmove r14d, eax
	test edi, edi
	je .L166377
	call is_model_loaded
	test eax, eax
	je .L166ce2
	mov r15, qword ptr [rip + tornado_shared_data]
	cmp dword ptr [r15 + 2024], 1
	je .L1663b4
	mov dword ptr [rbp - 64], ebx
	lea r12, [r15 + 16]
	lea r13, [r15 + 8]
	xor ebx, ebx
.L1662da:
	cmp rbx, 2016
	je .L16638d
	xor eax, eax
	cmp dword ptr [r15 + rbx + 36], 0
	mov edi, 1000
	setg al
	mov dword ptr [r15 + rbx + 40], eax
	call get_random_below_1049e0
	vmovss xmm1, dword ptr [rip + int_240a60]
	mov eax, eax
	mov edi, 1000
	vcvtsi2ss xmm0, xmm15, rax
	vmulss xmm0, xmm0, xmm1
	vmovss dword ptr [r15 + rbx + 24], xmm0
	call get_random_below_1049e0
	mov eax, eax
	mov edi, 2200
	vcvtsi2ss xmm0, xmm15, rax
	vmulss xmm0, xmm0, dword ptr [rip + int_240a60]
	vmovss dword ptr [r15 + rbx + 28], xmm0
	call get_random_below_1049e0
	mov eax, eax
	lea rdi, [r13 + rbx]
	vcvtsi2ss xmm0, xmm15, rax
	vmulss xmm0, xmm0, dword ptr [rip + int_240a60]
	vmovss dword ptr [r15 + rbx + 32], xmm0
	call make_random_flat_offset
	lea rdi, [r12 + rbx]
	call make_random_flat_offset
	add rbx, 48
	jmp .L1662da
.L166377:
	mov r15, qword ptr [rip + tornado_shared_data]
	cmp dword ptr [r15 + 2024], 0
	jne .L1663b4
	jmp .L166ce2
.L16638d:
	mov dword ptr [r15 + 2024], 1
	mov ebx, dword ptr [rbp - 64]
	vxorps xmm0, xmm0, xmm0
	vmovss xmm1, dword ptr [rip + tornado_height]
	vunpcklps xmm0, xmm0, xmm1
	vmovlps qword ptr [r15 + 2016], xmm0
.L1663b4:
	vmovss xmm1, dword ptr [rip + int_23fd10]
	vcvtsi2ss xmm0, xmm15, r14d
	vmovss xmm5, dword ptr [rip + int_23ff68]
	mov dword ptr [rbp - 84], 0
	mov dword ptr [rbp - 88], 0
	vdivss xmm2, xmm1, xmm0
	vaddss xmm0, xmm2, dword ptr [r15 + 2016]
	vmovss dword ptr [rbp - 116], xmm2
	vmovss dword ptr [r15 + 2016], xmm0
	vmovss xmm0, dword ptr [rip + tornado_height]
	vmovss xmm1, dword ptr [r15 + 2020]
	vsubss xmm0, xmm0, xmm1
	vmulss xmm0, xmm0, dword ptr [rip + int_23ff68]
	vfmadd213ss xmm0, xmm2, xmm1
	vmovss dword ptr [r15 + 2020], xmm0
	xor r15d, r15d
.L166420:
	cmp r15, 42
	je .L166ca5
	mov r12, qword ptr [rip + tornado_shared_data]
	imul r14, r15, 48
	add r14, r12
	test ebx, ebx
	je .L166443
	cmp dword ptr [r14 + 40], 0
	je .L1664af
.L166443:
	mov edi, dword ptr [r14 + 36]
	lea r12, [r14 + 36]
	call does_particle_exist
	test eax, eax
	je .L166487
	mov r13d, ebx
	mov rbx, qword ptr [r14]
	mov eax, GAME_CODE_2CD14D0
	call rax
	xor ecx, ecx
	cmp rbx, rax
	setne cl
	add dword ptr [rbp - 88], ecx
	mov dword ptr [r14 + 40], ecx
	cmp rbx, rax
	je .L16648e
	mov edi, dword ptr [r12]
	vxorps xmm0, xmm0, xmm0
	call set_particle_value
	mov ebx, r13d
	jmp .L16649f
.L166487:
	and dword ptr [r14 + 40], 0
	jmp .L166491
.L16648e:
	mov ebx, r13d
.L166491:
	mov rsi, qword ptr [r14]
	mov rdi, r12
	push 9
	pop rdx
	call remove_tornado_effect
.L16649f:
	vmovss xmm5, dword ptr [rip + int_23ff68]
.L1664a7:
	inc r15
	jmp .L166420
.L1664af:
	vmovss xmm0, dword ptr [rip + int_240788]
	vmovaps xmm3, xmm5
	vmovss xmm7, dword ptr [r14 + 24]
	vmovss xmm6, dword ptr [r12 + 2016]
	lea r13d, [r15 - 35]
	vmulss xmm4, xmm0, dword ptr [rip + storm_chase_intensity]
	vmulss xmm1, xmm7, dword ptr [rip + int_23fc04]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x59,0xa9,0x1d,0x6c,0xa0,0x0d,0x00
.else
	.byte 0xc4,0xe2,0x59,0xa9,0x1d,0xf2,0xa0,0x0d,0x00
.endif
	vmulss xmm0, xmm4, dword ptr [rip + int_2405e4]
	cmp r13d, -3
	jae .L166532
	mov eax, r15d
	vmovss dword ptr [rbp - 120], xmm3
	vmovss dword ptr [rbp - 112], xmm1
	vmovaps xmmword ptr [rbp - 176], xmm4
	and eax, 15
	vcvtsi2ss xmm9, xmm15, eax
	vdivss xmm3, xmm9, dword ptr [rip + int_23fc14]
	vmovss dword ptr [rbp - 44], xmm3
	cmp r15, 35
	jb .L166595
	vmulss xmm3, xmm4, dword ptr [rip + int_240568]
	jmp .L1665d5
.L166532:
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x49,0xb9,0x0d,0x11,0x9d,0x0d,0x00
.else
	.byte 0xc4,0xe2,0x49,0xb9,0x0d,0x97,0x9d,0x0d,0x00
.endif
	vmulss xmm0, xmm0, xmm5
	vmovaps xmmword ptr [rbp - 80], xmm0
	vaddss xmm0, xmm1, dword ptr [rip + int_240148]
	vmovss dword ptr [rbp - 112], xmm1
	vcvtss2sd xmm0, xmm0, xmm0
	call compute_sine
	vmovaps xmmword ptr [rbp - 64], xmm0
	vcvtss2sd xmm0, xmm15, dword ptr [rbp - 112]
	call compute_sine
	vmovaps xmm1, xmmword ptr [rbp - 64]
	vbroadcastss xmm2, dword ptr [rbp - 80]
	vmovlhps xmm0, xmm1, xmm0
	vcvtpd2ps xmm0, xmm0
	vmulps xmm3, xmm2, xmm0
	vmovss xmm0, dword ptr [rip + int_240138]
	vmovss xmm2, dword ptr [rip + int_2401d4]
	jmp .L166a05
.L166595:
	vmovaps xmm1, xmm0
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x59,0xbb,0x0d,0xc2,0x99,0x0d,0x00
.else
	.byte 0xc4,0xe2,0x59,0xbb,0x0d,0x48,0x9a,0x0d,0x00
.endif
	vmovss xmm2, dword ptr [rip + int_2402c0]
	xor eax, eax
	cmp r15, 16
	lea rcx, [rip + weather_data_243c98]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x61,0xa9,0x15,0x1c,0x9a,0x0d,0x00
.else
	.byte 0xc4,0xe2,0x61,0xa9,0x15,0xa2,0x9a,0x0d,0x00
.endif
	setae al
	vmulss xmm1, xmm3, xmm1
	vmulss xmm1, xmm3, xmm1
	vfmadd213ss xmm2, xmm1, xmm0
	vmulss xmm3, xmm2, dword ptr [rcx + 4*rax]
.L1665d5:
	vmovsd xmm0, qword ptr [r14 + 8]
	vmovsd xmm1, qword ptr [r14 + 16]
	vmaxss xmm8, xmm5, xmm3
	vmovaps xmm3, xmm5
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x41,0xa9,0x1d,0x86,0x97,0x0d,0x00
.else
	.byte 0xc4,0xe2,0x41,0xa9,0x1d,0x10,0x98,0x0d,0x00
.endif
	vmovss dword ptr [rbp - 64], xmm6
	vmovaps xmmword ptr [rbp - 144], xmm8
	vmulss xmm3, xmm3, dword ptr [rbp - 116]
	vsubps xmm2, xmm1, xmm0
	vmulps xmm4, xmm2, xmm2
	vmovshdup xmm4, xmm4
	vfmadd231ss xmm4, xmm2, xmm2
	vdivss xmm3, xmm3, xmm8
	vsqrtss xmm4, xmm4, xmm4
	vucomiss xmm3, xmm4
	jae .L16663f
	vbroadcastss xmm1, xmm4
	vdivps xmm1, xmm2, xmm1
	vbroadcastss xmm2, xmm3
	vfmadd213ps xmm2, xmm1, xmm0
	vmovlps qword ptr [r14 + 8], xmm2
	jmp .L166669
.L16663f:
	lea rdi, [r14 + 16]
	vmovlps qword ptr [r14 + 8], xmm1
	vmovss dword ptr [rbp - 80], xmm9
	call make_random_flat_offset
	vmovss xmm9, dword ptr [rbp - 80]
	vmovss xmm6, dword ptr [rbp - 64]
	vmovsd xmm2, qword ptr [r14 + 8]
	vmovss xmm7, dword ptr [r14 + 24]
.L166669:
	vmulss xmm0, xmm9, dword ptr [rip + int_240980]
	vmovss xmm1, dword ptr [rip + int_240148]
	vmovaps xmmword ptr [rbp - 240], xmm2
	vxorps xmm2, xmm2, xmm2
	vmovss dword ptr [rbp - 160], xmm7
	cmp r15, 16
	jae .L166697
	vmovaps xmm2, xmm0
.L166697:
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x49,0xb9,0x15,0x2c,0x9a,0x0d,0x00
.else
	.byte 0xc4,0xe2,0x49,0xb9,0x15,0xb2,0x9a,0x0d,0x00
.endif
	vaddss xmm0, xmm2, xmm1
	vmovss dword ptr [rbp - 80], xmm2
	vcvtss2sd xmm0, xmm0, xmm0
	call compute_sine
	vmovaps xmmword ptr [rbp - 224], xmm0
	vcvtss2sd xmm0, xmm15, dword ptr [rbp - 80]
	call compute_sine
	vmovaps xmmword ptr [rbp - 192], xmm0
	vmovss xmm2, dword ptr [r14 + 28]
	vmovss xmm0, dword ptr [rip + int_240138]
	vmovss xmm1, dword ptr [rip + int_240568]
	vmovss dword ptr [rbp - 80], xmm2
	vfmadd213ss xmm0, xmm2, xmm1
	vmovss xmm2, dword ptr [rbp - 64]
	vfmadd213ss xmm0, xmm2, dword ptr [rbp - 112]
	vcvtss2sd xmm0, xmm0, xmm0
	call compute_sine
	vmovaps xmmword ptr [rbp - 208], xmm0
	vmovss xmm0, dword ptr [rip + int_240138]
	vmovss xmm1, dword ptr [rip + int_240568]
	vfmadd132ss xmm0, xmm1, dword ptr [rbp - 160]
	vmovss xmm1, dword ptr [rip + int_23ffcc]
	vmulss xmm1, xmm1, dword ptr [rbp - 80]
	vfmadd231ss xmm1, xmm0, dword ptr [rbp - 64]
	vcvtss2sd xmm0, xmm1, xmm1
	call compute_sine
	vmovapd xmm1, xmmword ptr [rbp - 224]
	vmovaps xmm4, xmmword ptr [rbp - 240]
	vbroadcastss xmm3, dword ptr [rip + int_2402b4]
	vunpcklpd xmm1, xmm1, xmmword ptr [rbp - 192]
	vmovshdup xmm5, xmm4
	vbroadcastss xmm6, xmm4
	vbroadcastss xmm4, dword ptr [rip + int_23ff68]
	vcvtpd2ps xmm1, xmm1
	vmovshdup xmm2, xmm1
	vxorps xmm2, xmm2, xmm3
	vmulss xmm3, xmm5, xmm1
	vmulss xmm2, xmm5, xmm2
	vinsertps xmm2, xmm2, xmm3, 16
	vfmadd213ps xmm6, xmm1, xmm2
	vmovaps xmm2, xmmword ptr [rbp - 208]
	vmovlhps xmm0, xmm2, xmm0
	vbroadcastss xmm2, dword ptr [rbp - 144]
	vcvtpd2ps xmm0, xmm0
	vmulps xmm0, xmm0, xmm4
	vfmadd213ps xmm2, xmm6, xmm0
	vmovaps xmmword ptr [rbp - 144], xmm2
	cmp r15, 35
	jb .L16682c
	vmovss xmm0, dword ptr [rip + int_23fe10]
	vmovss xmm1, dword ptr [rbp - 160]
	vmovss xmm2, dword ptr [rbp - 112]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x79,0xa9,0x0d,0x33,0x95,0x0d,0x00
.else
	.byte 0xc4,0xe2,0x79,0xa9,0x0d,0xbd,0x95,0x0d,0x00
.endif
	vmovss xmm0, dword ptr [rbp - 64]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x79,0xb9,0x15,0x71,0x98,0x0d,0x00
.else
	.byte 0xc4,0xe2,0x79,0xb9,0x15,0xf7,0x98,0x0d,0x00
.endif
	vmovss dword ptr [rbp - 160], xmm1
	vcvtss2sd xmm0, xmm2, xmm2
	call compute_sine
	vmovss xmm1, dword ptr [rbp - 160]
	vmovss xmm2, dword ptr [rbp - 80]
	vmovss xmm3, dword ptr [rip + int_23ffcc]
	vcvtsd2ss xmm0, xmm0, xmm0
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x71,0x99,0x05,0xbe,0x9f,0x0d,0x00
.else
	.byte 0xc4,0xe2,0x71,0x99,0x05,0x40,0xa0,0x0d,0x00
.endif
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x61,0x99,0x15,0x15,0x9b,0x0d,0x00
.else
	.byte 0xc4,0xe2,0x61,0x99,0x15,0x9b,0x9b,0x0d,0x00
.endif
	jmp .L1669fd
.L16682c:
	vbroadcastss xmm0, dword ptr [rbp - 176]
	vmovaps xmmword ptr [rbp - 160], xmm5
	vmulps xmm0, xmm0, xmmword ptr [rip + weather_block_2411b0]
	vmovaps xmmword ptr [rbp - 224], xmm0
	vmovss xmm0, dword ptr [rbp - 44]
	vmulss xmm0, xmm0, dword ptr [rip + int_240844]
	vcvtss2sd xmm0, xmm0, xmm0
	call compute_sine
	vmovaps xmmword ptr [rbp - 208], xmm0
	vmovss xmm0, dword ptr [rip + int_240038]
	vmulss xmm0, xmm0, dword ptr [rbp - 64]
	vcvtss2sd xmm0, xmm0, xmm0
	call compute_sine
	vmovaps xmmword ptr [rbp - 192], xmm0
	vmovss xmm0, dword ptr [rbp - 44]
	vmulss xmm0, xmm0, dword ptr [rip + int_23fc04]
	vcvtss2sd xmm0, xmm0, xmm0
	call compute_sine
	vmovaps xmmword ptr [rbp - 176], xmm0
	vmovss xmm0, dword ptr [rip + int_23fd9c]
	vmovss xmm1, dword ptr [rbp - 64]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x71,0xa9,0x05,0x8b,0x98,0x0d,0x00
.else
	.byte 0xc4,0xe2,0x71,0xa9,0x05,0x11,0x99,0x0d,0x00
.endif
	vcvtss2sd xmm0, xmm0, xmm0
	call compute_sine
	vmovapd xmm1, xmmword ptr [rbp - 208]
	vmovaps xmm2, xmmword ptr [rbp - 192]
	vmovss xmm3, dword ptr [rip + int_240138]
	vmovss xmm4, dword ptr [rbp - 80]
	mov eax, r15d
	vunpcklpd xmm1, xmm1, xmmword ptr [rbp - 176]
	shr eax, 4
	vmovlhps xmm0, xmm2, xmm0
	vmovaps xmm2, xmmword ptr [rbp - 144]
	vcvtpd2ps xmm1, xmm1
	vmulps xmm1, xmm1, xmmword ptr [rbp - 224]
	vcvtpd2ps xmm0, xmm0
	vfmadd231ps xmm2, xmm1, xmm0
	vmovaps xmm0, xmm3
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x59,0xb9,0x05,0x7d,0xa0,0x0d,0x00
.else
	.byte 0xc4,0xe2,0x59,0xb9,0x05,0xff,0xa0,0x0d,0x00
.endif
	vmovss xmm1, dword ptr [rbp - 64]
	vfmadd213ss xmm0, xmm1, dword ptr [rbp - 112]
	vmovaps xmmword ptr [rbp - 144], xmm2
	vmovss xmm1, dword ptr [rip + int_23ffcc]
	vaddss xmm1, xmm1, dword ptr [rbp - 120]
	vcvtsi2ss xmm2, xmm15, eax
	vaddss xmm2, xmm2, dword ptr [rip + int_240854]
	vcvtss2sd xmm0, xmm0, xmm0
	vfmadd231ss xmm2, xmm4, xmm3
	vmulss xmm2, xmm2, xmm3
	vmulss xmm2, xmm2, dword ptr [rip + int_240694]
	vaddss xmm2, xmm2, dword ptr [rbp - 44]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x71,0xa9,0x15,0x26,0x93,0x0d,0x00
.else
	.byte 0xc4,0xe2,0x71,0xa9,0x15,0xb0,0x93,0x0d,0x00
.endif
	vmovss dword ptr [rbp - 64], xmm2
	call compute_sine
	vmovss xmm1, dword ptr [rbp - 64]
	vcvtsd2ss xmm0, xmm0, xmm0
	vmovaps xmm2, xmmword ptr [rbp - 240]
	vmovss xmm3, dword ptr [rbp - 44]
	vmovss xmm4, dword ptr [rip + int_240038]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x71,0x99,0x05,0x3d,0x9e,0x0d,0x00
.else
	.byte 0xc4,0xe2,0x71,0x99,0x05,0xbf,0x9e,0x0d,0x00
.endif
	vmovaps xmm1, xmmword ptr [rbp - 160]
	vmulss xmm1, xmm1, xmm1
	vfmadd213ss xmm2, xmm2, xmm1
	vsqrtss xmm1, xmm2, xmm2
	vmulss xmm2, xmm3, dword ptr [rip + int_23ff9c]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x59,0xa9,0x1d,0xb3,0x9d,0x0d,0x00
.else
	.byte 0xc4,0xe2,0x59,0xa9,0x1d,0x35,0x9e,0x0d,0x00
.endif
	vmovss xmm4, dword ptr [rbp - 80]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x69,0xa9,0x1d,0xc5,0x97,0x0d,0x00
.else
	.byte 0xc4,0xe2,0x69,0xa9,0x1d,0x4b,0x98,0x0d,0x00
.endif
	vmovss xmm2, dword ptr [rip + int_24040c]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x69,0x99,0x0d,0x64,0x9e,0x0d,0x00
.else
	.byte 0xc4,0xe2,0x69,0x99,0x0d,0xe6,0x9e,0x0d,0x00
.endif
	vmovss xmm2, dword ptr [rip + int_24006c]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x69,0x99,0x25,0xeb,0x9d,0x0d,0x00
.else
	.byte 0xc4,0xe2,0x69,0x99,0x25,0x6d,0x9e,0x0d,0x00
.endif
	vmulss xmm1, xmm3, xmm1
	vmulss xmm2, xmm4, xmm1
.L1669fd:
	vmovaps xmm3, xmmword ptr [rbp - 144]
.L166a05:
	vmovsd xmm1, qword ptr [rip + tornado_position]
	vmovss xmm5, dword ptr [rip + int_23ff68]
	mov edi, dword ptr [r14 + 36]
	vaddps xmm3, xmm3, xmm1
	vaddss xmm1, xmm0, dword ptr [r12 + 2020]
	test edi, edi
	jle .L166b2e
	mov eax, dword ptr [rip + menu_frame_counter]
	xor edx, edx
	push 42
	pop rcx
	div ecx
	cmp r15, rdx
	jne .L166a7f
	vmovaps xmmword ptr [rbp - 112], xmm3
	vmovss dword ptr [rbp - 64], xmm1
	vmovss dword ptr [rbp - 80], xmm2
	call does_particle_exist
	test eax, eax
	je .L166ae0
	vmovss xmm5, dword ptr [rip + int_23ff68]
	vmovss xmm2, dword ptr [rbp - 80]
	vmovss xmm1, dword ptr [rbp - 64]
	vmovaps xmm3, xmmword ptr [rbp - 112]
	cmp dword ptr [r14 + 36], 0
	jle .L166b27
.L166a7f:
	vxorps xmm0, xmm0, xmm0
	and qword ptr [rbp - 304], 0
	mov edi, NATIVE_SET_PARTICLE_FX_LOOPED_OFFSETS
	lea rsi, [rbp - 336]
	vmovups ymmword ptr [rbp - 336], ymm0
	movsxd rax, dword ptr [r14 + 36]
	vmovups ymmword ptr [rbp - 368], ymm0
	mov qword ptr [rbp - 336], rax
	vmovlps qword ptr [rbp - 328], xmm3
	vmovss dword ptr [rbp - 320], xmm1
	and dword ptr [rbp - 316], 0
	push 5
	pop rdx
	lea rcx, [rbp - 368]
	vzeroupper
	call call_native_guarded
	jmp .L16649f
.L166ae0:
	and dword ptr [r14 + 36], 0
	vmovss xmm0, dword ptr [rip + int_2402c0]
	vmovss xmm1, dword ptr [rip + int_23ffdc]
	vmovss xmm5, dword ptr [rip + int_23ff68]
	vmovss xmm2, dword ptr [rbp - 80]
	vmovaps xmm3, xmmword ptr [rbp - 112]
	mov rax, qword ptr [rip + tornado_shared_data]
	vaddss xmm0, xmm0, dword ptr [rax + 2016]
	vfmadd231ss xmm0, xmm1, dword ptr [r14 + 24]
	vmovss xmm1, dword ptr [rbp - 64]
	vmovss dword ptr [r14 + 32], xmm0
.L166b27:
	mov r12, qword ptr [rip + tornado_shared_data]
.L166b2e:
	vmovss xmm0, dword ptr [r12 + 2016]
	vucomiss xmm0, dword ptr [r14 + 32]
	setae al
	cmp dword ptr [rbp - 84], 3
	setl cl
	and cl, al
	cmp cl, 1
	jne .L1664a7
	lea rax, [rbp - 320]
	vxorps xmm0, xmm0, xmm0
	mov ecx, 1287615052
	mov edi, GAME_EB94B38
	and qword ptr [rax + 64], 0
	cmp r13d, -3
	vmovups ymmword ptr [rax + 32], ymm0
	vmovups ymmword ptr [rax], ymm0
	mov eax, 3963138120
	vmovups ymmword ptr [rbp - 368], ymm0
	cmovb rax, rcx
	mov qword ptr [rbp - 336], rax
	vmovlps qword ptr [rbp - 328], xmm3
	vmovss dword ptr [rbp - 320], xmm1
	and dword ptr [rbp - 316], 0
	vmovd eax, xmm2
	mov qword ptr [rbp - 296], rax
	vzeroupper
	call read_game_global_pointer
	lea rcx, [rax + 36]
	xor esi, esi
	push -24
	pop rdx
.L166bc5:
	test rax, rax
	je .L166bdf
	cmp rsi, 127
	ja .L166bdf
	cmp byte ptr [rcx], 1
	adc edx, 0
	inc rsi
	add rcx, 40
	jmp .L166bc5
.L166bdf:
	test edx, edx
	jle .L166c83
	mov edi, 2373904949
	call request_particle_asset
	test eax, eax
	je .L166c83
	mov edi, NATIVE_START_PTFX_LOOPED_AT_COORD
	lea rsi, [rbp - 336]
	push 11
	pop rdx
	lea rcx, [rbp - 368]
	call call_native_guarded
	mov eax, dword ptr [rbp - 368]
	mov dword ptr [r14 + 36], eax
	mov eax, GAME_CODE_2CD14D0
	call rax
	mov qword ptr [r14], rax
	movsxd rdx, dword ptr [r14 + 36]
	test rdx, rdx
	jle .L166c83
	and qword ptr [rsp], 0
	mov edi, NATIVE_SET_PARTICLE_FX_LOOPED_FAR_CLIP_DIST
	mov ecx, 1159479296
	push 2
	pop rsi
	xor r8d, r8d
	xor r9d, r9d
	call call_native_with_arguments
	cmp r13d, -4
	ja .L166c7b
	movsxd rdx, dword ptr [r14 + 36]
	and qword ptr [rsp], 0
	mov edi, NATIVE_SET_PARTICLE_FX_LOOPED_COLOUR
	mov ecx, 1057803469
	mov r8d, 1057300152
	mov r9d, 1056293519
	push 5
	pop rsi
	call call_native_with_arguments
.L166c7b:
	inc dword ptr [rbp - 84]
	jmp .L16649f
.L166c83:
	mov rax, qword ptr [rip + tornado_shared_data]
	vmovss xmm0, dword ptr [rip + int_23fd10]
	vaddss xmm0, xmm0, dword ptr [rax + 2016]
	vmovss dword ptr [r14 + 32], xmm0
	jmp .L16649f
.L166ca5:
	test ebx, ebx
	jne .L166ce2
	mov rax, qword ptr [rip + tornado_shared_data]
	mov esi, dword ptr [rbp - 88]
	test esi, esi
	je .L166cda
	cmp dword ptr [rax + 2024], 1
	jne .L166cd5
	lea rdi, [rip + aTornadoDEffect]
	xor eax, eax
	call write_log_line
	mov rax, qword ptr [rip + tornado_shared_data]
.L166cd5:
	push 2
	pop rcx
	jmp .L166cdc
.L166cda:
	xor ecx, ecx
.L166cdc:
	mov dword ptr [rax + 2024], ecx
.L166ce2:
	add rsp, 344
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size update_tornado, . - update_tornado
.endif

// Unsure: moves and times the objects swirling in the tornado.
.ifndef FROM_C_update_tornado_debris
	.section .text.update_tornado_debris,"ax",@progbits
	.globl update_tornado_debris
	.type update_tornado_debris,@function
update_tornado_debris:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	mov r14, qword ptr [rip + tornado_debris_table]
	mov ebx, edi
	mov r13d, dword ptr [r14 + 1168]
	mov eax, dword ptr [rip + storm_job_mode]
	cmp eax, 2
	jne .L166d34
	xor eax, eax
	cmp dword ptr [rip + is_weapon_test_blocked], 0
	setne al
	shl eax, 4
	add eax, 16
	jmp .L166d37
.L166d34:
	push 32
	pop rax
.L166d37:
	mov dword ptr [rbp - 48], eax
	cmp dword ptr [rip + is_frame_rate_high], 0
	push 30
	pop rax
	push 60
	pop rcx
	vmovss xmm1, dword ptr [rip + int_23fd10]
	cmove ecx, eax
	cmp dword ptr [r14 + 1180], 0
	vcvtsi2ss xmm0, xmm15, ecx
	je .L166e32
	cmp byte ptr [r14 + 1160], 0
	je .L166e16
	mov edi, dword ptr [r14 + 1152]
	vmovss dword ptr [rbp - 44], xmm0
	call get_entity_by_script_index
	test rax, rax
	mov r12, rax
	setne al
	cmp r13d, 32
	setb cl
	and cl, al
	cmp cl, 1
	jne .L166e07
	mov r15, r13
	mov rdi, r12
	shl r15, 4
	add r14, r15
	mov rsi, r14
	call get_entity_script_handle
	mov rsi, qword ptr [rip + tornado_debris_table]
	mov qword ptr [rsi + 8*r13 + 512], r12
	inc dword ptr [rsi + 1168]
	add rsi, r15
	push 5
	pop rdx
	push 1
	pop r14
	mov edi, NATIVE_SET_ENTITY_COLLISION
	xor ecx, ecx
	mov r8, r14
	xor r9d, r9d
	call call_native_int
	add r15, qword ptr [rip + tornado_debris_table]
	push 3
	pop rdx
	mov edi, NATIVE_FREEZE_ENTITY_POSITION
	mov rsi, r15
	mov rcx, r14
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	mov r14, qword ptr [rip + tornado_debris_table]
.L166e07:
	vmovss xmm0, dword ptr [rbp - 44]
	vmovss xmm1, dword ptr [rip + int_23fd10]
	jmp .L166e2a
.L166e16:
	mov eax, dword ptr [rip + menu_frame_counter]
	sub eax, dword ptr [r14 + 1176]
	cmp eax, 301
	jb .L166e32
.L166e2a:
	and dword ptr [r14 + 1180], 0
.L166e32:
	vdivss xmm0, xmm1, xmm0
	mov eax, dword ptr [r14 + 1184]
	mov r13d, dword ptr [rbp - 48]
	lea r15, [rip + weather_data_27a0c0]
	xor r12d, r12d
	vmovss dword ptr [rbp - 44], xmm0
.L166e50:
	test eax, eax
	je .L166e94
	test ebx, ebx
	je .L166e61
	cmp dword ptr [r14 + 1168], r13d
	jb .L166e94
.L166e61:
	cmp r12, 6
	jae .L166e94
	mov rsi, qword ptr [r15]
	mov edi, NATIVE_SET_MODEL_AS_NO_LONGER_NEEDED
	call call_native_one_argument
	mov r14, qword ptr [rip + tornado_debris_table]
	xor eax, eax
	cmp r12, 5
	setb al
	inc r12
	add r15, 8
	mov dword ptr [r14 + 1184], eax
	jmp .L166e50
.L166e94:
	xor r15d, r15d
	push 4
	pop r12
.L166e9b:
	mov r15d, r15d
	mov r13, r15
	shl r13, 4
.L166ea5:
	mov eax, dword ptr [r14 + 1168]
	cmp r15d, eax
	jae .L1670a8
	test ebx, ebx
	je .L166edc
	add r14, r13
	mov rdi, r14
	call get_entity_from_handle
	mov r14, qword ptr [rip + tornado_debris_table]
	mov qword ptr [r14 + 8*r15 + 512], rax
	test rax, rax
	jne .L166f6f
.L166edc:
	add r14, r13
	mov esi, r12d
	mov rdi, r14
	call delete_tracked_entity
	mov r14, qword ptr [rip + tornado_debris_table]
	mov eax, dword ptr [r14 + 1168]
	dec eax
	mov dword ptr [r14 + 1168], eax
	shl rax, 4
	vmovups xmm0, xmmword ptr [r14 + rax]
	vmovups xmmword ptr [r14 + r13], xmm0
	mov eax, dword ptr [r14 + 1168]
	mov rcx, qword ptr [r14 + 8*rax + 512]
	mov qword ptr [r14 + 8*r15 + 512], rcx
	mov rcx, rax
	vmovss xmm0, dword ptr [r14 + 4*rax + 1024]
	shl rcx, 4
	vmovss dword ptr [r14 + 4*r15 + 1024], xmm0
	vmovsd xmm0, qword ptr [r14 + 8*rax + 768]
	vmovsd qword ptr [r14 + 8*r15 + 768], xmm0
	vxorps xmm0, xmm0, xmm0
	vmovups xmmword ptr [r14 + rcx], xmm0
	and qword ptr [r14 + 8*rax + 512], 0
	jmp .L166ea5
.L166f6f:
	vmovss xmm0, dword ptr [rbp - 44]
	mov edi, r15d
	lea rsi, [rbp - 72]
	call place_tornado_piece
	test eax, eax
	je .L166ff4
	push 100
	pop rdi
	call get_random_below_1049e0
	mov eax, eax
	xor edx, edx
	vcvtsi2ss xmm0, xmm15, rax
	mov eax, r15d
	push 3
	pop rcx
	div ecx
	lea rcx, [rip + weather_data_2435e8]
	xor eax, eax
	test edx, edx
	sete al
	shl eax, 2
	vmovss xmm1, dword ptr [rax + rcx]
	lea rcx, [rip + weather_data_243ca0]
	vfmadd213ss xmm1, xmm0, dword ptr [rax + rcx]
	vmovss dword ptr [r14 + 8*r15 + 768], xmm1
	push 65
	pop rdi
	call get_random_below_1049e0
	mov eax, eax
	vmovss xmm1, dword ptr [rip + int_240138]
	vcvtsi2ss xmm0, xmm15, rax
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x71,0x99,0x05,0x7a,0x97,0x0d,0x00
.else
	.byte 0xc4,0xe2,0x71,0x99,0x05,0xfc,0x97,0x0d,0x00
.endif
	vmovss dword ptr [r14 + 8*r15 + 772], xmm0
.L166ff4:
	add r14, r13
	mov edi, NATIVE_SET_ENTITY_COORDS_NO_OFFSET
	mov rsi, r14
	push 8
	pop rdx
	lea rcx, [rbp - 72]
	push 1
	pop r8
	xor r9d, r9d
	call call_native_with_position
	mov eax, r15d
	xor edx, edx
	push 7
	pop rcx
	div ecx
	lea ecx, [rdx + 5]
	imul ecx, dword ptr [rip + menu_frame_counter]
	imul eax, r15d, 47
	xor edx, edx
	mov esi, 360
	add eax, ecx
	div esi
	mov eax, r15d
	vcvtsi2ss xmm0, xmm15, edx
	xor edx, edx
	vmovss dword ptr [rbp - 60], xmm0
	push 5
	pop rcx
	div ecx
	lea eax, [rdx + 3]
	imul eax, dword ptr [rip + menu_frame_counter]
	xor edx, edx
	div esi
	mov r14, qword ptr [rip + tornado_debris_table]
	vcvtsi2ss xmm0, xmm15, edx
	vmovss dword ptr [rbp - 56], xmm0
	vmovss xmm0, dword ptr [rip + int_23fe10]
	vmulss xmm0, xmm0, dword ptr [r14 + 4*r15 + 1024]
	vmovss dword ptr [rbp - 52], xmm0
	mov eax, dword ptr [rip + menu_frame_counter]
	xor eax, r15d
	test al, 1
	je .L1670a0
	add r14, r13
	lea rsi, [rbp - 60]
	mov rdi, r14
	call set_entity_rotation_radians
	mov r14, qword ptr [rip + tornado_debris_table]
.L1670a0:
	inc r15d
	jmp .L166e9b
.L1670a8:
	test ebx, ebx
	je .L167235
	cmp dword ptr [r14 + 1180], 0
	sete cl
	cmp eax, dword ptr [rbp - 48]
	setb al
	and al, cl
	cmp al, 1
	jne .L167235
	mov eax, dword ptr [r14 + 1172]
	push 6
	pop rcx
	xor edx, edx
	div ecx
	lea rax, [rip + weather_data_27a0c0]
	mov rbx, qword ptr [rax + 8*rdx]
	mov rdi, rbx
	call find_item_table_index
	test eax, eax
	jne .L167105
	mov edi, NATIVE_IS_MODEL_VALID
	mov rsi, rbx
	call call_native_one_argument
	test eax, eax
	je .L167228
.L167105:
	mov edi, NATIVE_HAS_MODEL_LOADED
	mov rsi, rbx
	call call_native_one_argument
	test eax, eax
	je .L1671bf
	mov r14, qword ptr [rip + tornado_debris_table]
	mov r15d, dword ptr [r14 + 1168]
	lea rdi, [r14 + 8*r15 + 768]
	lea rsi, [r14 + 8*r15 + 772]
	call random_direction_2d
	vmovss xmm0, dword ptr [rip + storm_chase_intensity]
	vmulss xmm0, xmm0, dword ptr [rip + int_2402d4]
	vcvttss2si rdi, xmm0
	call get_random_below_1049e0
	mov eax, eax
	lea r12, [rbp - 72]
	mov edi, r15d
	vcvtsi2ss xmm0, xmm15, rax
	mov rsi, r12
	vmovss dword ptr [r14 + 4*r15 + 1024], xmm0
	vxorps xmm0, xmm0, xmm0
	call place_tornado_piece
	add r14, 1152
	mov rdi, r12
	mov rsi, rbx
	mov rdx, r14
	call probe_for_ground_or_obstacle
	cmp eax, -2
	je .L167235
	mov rcx, qword ptr [rip + tornado_debris_table]
	not eax
	shr eax, 31
	mov dword ptr [rcx + 1180], eax
	inc dword ptr [rcx + 1172]
	mov eax, dword ptr [rip + menu_frame_counter]
	mov dword ptr [rcx + 1176], eax
	jmp .L167235
.L1671bf:
	mov ecx, dword ptr [rip + menu_frame_counter]
	mov rax, qword ptr [rip + tornado_debris_table]
	sub ecx, dword ptr [rax + 1176]
	cmp dword ptr [rip + is_frame_rate_high], 0
	push 90
	pop rdx
	mov esi, 180
	cmove esi, edx
	cmp ecx, esi
	jbe .L1671fc
	inc dword ptr [rax + 1172]
	mov ecx, dword ptr [rip + menu_frame_counter]
	mov dword ptr [rax + 1176], ecx
	jmp .L167235
.L1671fc:
	test dword ptr [rip + menu_frame_counter], 15
	jne .L167235
	mov edi, NATIVE_REQUEST_MODEL
	mov rsi, rbx
	call call_native_one_argument
	mov rax, qword ptr [rip + tornado_debris_table]
	mov dword ptr [rax + 1184], 1
	jmp .L167235
.L167228:
	mov rax, qword ptr [rip + tornado_debris_table]
	inc dword ptr [rax + 1172]
.L167235:
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size update_tornado_debris, . - update_tornado_debris
.endif

// Builds a random horizontal offset with a random length.
.ifndef FROM_C_make_random_flat_offset
	.section .text.make_random_flat_offset,"ax",@progbits
	.globl make_random_flat_offset
	.type make_random_flat_offset,@function
make_random_flat_offset:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	mov edi, 1000
	call get_random_below_1049e0
	mov eax, eax
	lea rsi, [rbx + 4]
	mov rdi, rbx
	vcvtsi2ss xmm0, xmm15, rax
	vmulss xmm0, xmm0, dword ptr [rip + int_240a60]
	vmovss dword ptr [rbp - 12], xmm0
	call random_direction_2d
	vmovss xmm0, dword ptr [rip + int_2407e0]
	vmovss xmm1, dword ptr [rbp - 12]
	vmovsd xmm2, qword ptr [rbx]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x71,0xa9,0x05,0xc2,0x96,0x0d,0x00
.else
	.byte 0xc4,0xe2,0x71,0xa9,0x05,0x44,0x97,0x0d,0x00
.endif
	vmulss xmm0, xmm1, xmm0
	vbroadcastss xmm0, xmm0
	vmulps xmm0, xmm2, xmm0
	vmovlps qword ptr [rbx], xmm0
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size make_random_flat_offset, . - make_random_flat_offset
.endif

// Removes a particle effect, or hides it until its script allows.
.ifndef FROM_C_remove_tornado_effect
	.section .text.remove_tornado_effect,"ax",@progbits
	.globl remove_tornado_effect
	.type remove_tornado_effect,@function
remove_tornado_effect:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov r14d, dword ptr [rdi]
	mov r13, rdi
	mov ebx, edx
	mov r12, rsi
	mov edi, r14d
	call does_particle_exist
	mov r15d, eax
	test eax, eax
	je .L167395
	mov eax, GAME_CODE_2CD14D0
	call rax
	test r14d, r14d
	jle .L16739f
	mov dword ptr [rbp - 44], ebx
	cmp r12, rax
	jne .L1673ac
	mov edi, r14d
	call set_particle_flag
	mov al, 1
	jmp .L167406
.L167395:
	test r14d, r14d
	jle .L16739f
	mov dword ptr [rbp - 44], ebx
	jmp .L167404
.L16739f:
	and dword ptr [r13], 0
	push 1
	pop rbx
	jmp .L16745b
.L1673ac:
	mov rax, qword ptr [rip + tornado_effect_state]
	mov qword ptr [rbp - 56], r12
	xor ebx, ebx
	xor r12d, r12d
.L1673bc:
	cmp r12, 512
	je .L16745b
	cmp dword ptr [rax + r12 + 248], 0
	jle .L1673da
	add r12, 16
	jmp .L1673bc
.L1673da:
	vxorps xmm0, xmm0, xmm0
	mov edi, r14d
	call set_particle_value
	mov rax, qword ptr [rip + tornado_effect_state]
	mov rcx, qword ptr [rbp - 56]
	mov dword ptr [rax + r12 + 248], r14d
	mov qword ptr [rax + r12 + 240], rcx
	mov r12, rcx
.L167404:
	xor eax, eax
.L167406:
	and dword ptr [r13], 0
	push 1
	pop rbx
	cmp dword ptr [rbp - 44], 5
	jne .L16745b
	mov r13d, eax
	mov eax, GAME_CODE_2CD14D0
	call rax
	test r15d, r15d
	lea rcx, [rip + aAlreadyGone]
	lea rdx, [rip + aHiddenWaitsFor]
	lea r9, [rip + weather_data_259502]
	lea rdi, [rip + aFx5RmHDExistsD]
	mov esi, r14d
	mov r8, rax
	cmove rdx, rcx
	test r13b, r13b
	mov rcx, r12
	cmove r9, rdx
	mov edx, r15d
	xor eax, eax
	call write_log_line
.L16745b:
	mov eax, ebx
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size remove_tornado_effect, . - remove_tornado_effect
.endif

// Computes the next position of one swirling tornado piece.
.ifndef FROM_C_place_tornado_piece
	.section .text.place_tornado_piece,"ax",@progbits
	.globl place_tornado_piece
	.type place_tornado_piece,@function
place_tornado_piece:
	mov eax, dword ptr [rip + storm_job_mode]
	cmp eax, 2
	jne .L167582
	cmp dword ptr [rip + is_weapon_test_blocked], 0
	je .L1676ca
.L167582:
	mov rcx, qword ptr [rip + tornado_debris_table]
	mov r8d, edi
	vmovss xmm1, dword ptr [rip + storm_chase_intensity]
	vmulss xmm2, xmm1, dword ptr [rip + int_240670]
	vmulss xmm1, xmm1, dword ptr [rip + int_2402d4]
	vmovss xmm3, dword ptr [rcx + 4*r8 + 1024]
	vmulss xmm3, xmm3, dword ptr [rip + int_23ff64]
	vdivss xmm3, xmm3, xmm1
	vaddss xmm3, xmm3, dword ptr [rip + int_240038]
	vmulss xmm2, xmm2, xmm3
	push 3
	pop r9
	mov eax, edi
	vmovss xmm4, dword ptr [rip + int_2402c0]
	cdq
	idiv r9d
	vmovss xmm5, dword ptr [rcx + 8*r8 + 772]
	vcvtsi2ss xmm3, xmm15, edx
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x61,0xa9,0x25,0x89,0x91,0x0d,0x00
.else
	.byte 0xc4,0xe2,0x61,0xa9,0x25,0x0b,0x92,0x0d,0x00
.endif
	vmovss xmm3, dword ptr [rip + int_23ff6c]
	vmulss xmm2, xmm4, xmm2
	vmovss xmm4, dword ptr [rcx + 8*r8 + 768]
	vdivss xmm3, xmm3, xmm2
	xor eax, eax
	vmulss xmm3, xmm0, xmm3
	vmovaps xmm6, xmm3
	vfmadd213ss xmm3, xmm4, xmm5
	vfnmadd213ss xmm6, xmm5, xmm4
	vmovss xmm5, dword ptr [rip + int_23fd10]
	vmulss xmm4, xmm3, xmm3
	vfmadd231ss xmm4, xmm6, xmm6
	vsqrtss xmm4, xmm4, xmm4
	vdivss xmm4, xmm5, xmm4
	vmulss xmm5, xmm6, xmm4
	vmulss xmm3, xmm3, xmm4
	vmovss xmm4, dword ptr [rip + int_24033c]
	vmovss dword ptr [rcx + 8*r8 + 768], xmm5
	vmovss dword ptr [rcx + 8*r8 + 772], xmm3
	vfmadd213ss xmm4, xmm0, dword ptr [rcx + 4*r8 + 1024]
	vcmpltss xmm0, xmm1, xmm4
	vandps xmm0, xmm0, xmm1
	vsubss xmm0, xmm4, xmm0
	vmovss dword ptr [rcx + 4*r8 + 1024], xmm0
	vmovss xmm0, dword ptr [rcx + 8*r8 + 768]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x69,0xa9,0x05,0xb2,0x85,0x18,0x00
.else
	.byte 0xc4,0xe2,0x69,0xa9,0x05,0xbc,0x81,0x18,0x00
.endif
	vmovss dword ptr [rsi], xmm0
	vmovss xmm0, dword ptr [rcx + 8*r8 + 772]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x69,0xa9,0x05,0x9f,0x85,0x18,0x00
.else
	.byte 0xc4,0xe2,0x69,0xa9,0x05,0xa9,0x81,0x18,0x00
.endif
	vmovss dword ptr [rsi + 4], xmm0
	vmovss xmm0, dword ptr [rip + tornado_height]
	vaddss xmm0, xmm0, dword ptr [rip + int_240138]
	vaddss xmm0, xmm0, dword ptr [rcx + 4*r8 + 1024]
.L1676c4:
	vmovss dword ptr [rsi + 8], xmm0
	ret
.L1676ca:
	mov rcx, qword ptr [rip + tornado_debris_table]
	push 5
	pop r8
	mov eax, edi
	vmovss xmm2, dword ptr [rip + int_240764]
	mov edi, edi
	cdq
	idiv r8d
	vcvtsi2ss xmm1, xmm15, edx
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x71,0xa9,0x15,0xea,0x88,0x0d,0x00
.else
	.byte 0xc4,0xe2,0x71,0xa9,0x15,0x70,0x89,0x0d,0x00
.endif
	vmulss xmm1, xmm2, dword ptr [rip + weather_int_2ecc94]
	vfmadd213ss xmm0, xmm1, dword ptr [rcx + 4*rdi + 1024]
	vxorps xmm1, xmm1, xmm1
	xor eax, eax
	vucomiss xmm0, dword ptr [rip + int_240b2c]
	seta dl
	ja .L16771b
	vmovaps xmm1, xmm0
.L16771b:
	vaddss xmm0, xmm1, dword ptr [rip + weather_int_240620]
	vmovss dword ptr [rcx + 4*rdi + 1024], xmm1
	mov al, dl
	vmovss xmm1, dword ptr [rip + tornado_direction_vector]
	vmovss xmm2, dword ptr [rip + weather_data_2ecc90]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x79,0xa9,0x0d,0x39,0x55,0x18,0x00
.else
	.byte 0xc4,0xe2,0x79,0xa9,0x0d,0x43,0x51,0x18,0x00
.endif
	vfnmadd231ss xmm1, xmm2, dword ptr [rcx + 8*rdi + 768]
	vmovss dword ptr [rsi], xmm1
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x69,0xa9,0x05,0x26,0x55,0x18,0x00
.else
	.byte 0xc4,0xe2,0x69,0xa9,0x05,0x30,0x51,0x18,0x00
.endif
	vmovss xmm1, dword ptr [rip + tornado_direction_vector]
	vfmadd132ss xmm1, xmm0, dword ptr [rcx + 8*rdi + 768]
	vmovss dword ptr [rsi + 4], xmm1
	vmovss xmm0, dword ptr [rip + weather_int_2ecc88]
	vaddss xmm0, xmm0, dword ptr [rcx + 8*rdi + 772]
	jmp .L1676c4
	.size place_tornado_piece, . - place_tornado_piece
.endif

// Computes and applies the tornado's force on an entity.
.ifndef FROM_C_apply_tornado_pull
	.section .text.apply_tornado_pull,"ax",@progbits
	.globl apply_tornado_pull
	.type apply_tornado_pull,@function
apply_tornado_pull:
	mov rax, qword ptr [rip + weapon_shared_block]
	vmovsd xmm4, qword ptr [rsi]
	vmovss xmm5, dword ptr [rsi + 8]
	vmovss xmm1, dword ptr [rax + 8]
	vmovss xmm2, dword ptr [rax + 12]
	vmovss xmm3, dword ptr [rax + 16]
	cmp dword ptr [rip + is_weapon_test_blocked], 0
	jne .L169bda
	mov eax, dword ptr [rip + storm_job_mode]
	cmp eax, 1
	jne .L169c8d
.L169bda:
	vmovsd xmm6, qword ptr [rip + tornado_position]
	vmovss xmm9, dword ptr [rip + int_2407e0]
	vmovss xmm10, dword ptr [rip + int_23fd10]
	vsubss xmm7, xmm5, dword ptr [rip + tornado_height]
	vsubps xmm6, xmm4, xmm6
	vmulps xmm8, xmm6, xmm6
	vmovshdup xmm8, xmm8
	vfmadd231ss xmm8, xmm6, xmm6
	vsqrtss xmm8, xmm8, xmm8
	vucomiss xmm9, xmm8
	vbroadcastss xmm9, xmm8
	vdivps xmm6, xmm6, xmm9
	seta al
	vmovd xmm9, eax
	vpbroadcastb xmm9, xmm9
	vpslld xmm9, xmm9, 31
	vblendvps xmm6, xmm6, xmm10, xmm9
	vmovss xmm9, dword ptr [rip + storm_chase_intensity]
	vmulss xmm10, xmm9, dword ptr [rip + int_2402d4]
	vucomiss xmm7, xmm10
	jbe .L169c76
	vbroadcastss xmm0, dword ptr [rip + int_23ff6c]
	vbroadcastss xmm1, dword ptr [rip + int_23ffdc]
	vmovss xmm2, dword ptr [rip + int_24033c]
	vmulps xmm0, xmm6, xmm0
	vmulps xmm0, xmm0, xmm1
	jmp .L169d86
.L169c76:
	vmulss xmm9, xmm9, dword ptr [rip + int_240670]
	vmulss xmm11, xmm9, dword ptr [rip + int_2405d8]
	vucomiss xmm8, xmm11
	jbe .L169cd2
.L169c8d:
	vmovshdup xmm6, xmm4
	vsubss xmm1, xmm1, xmm4
	vsubss xmm4, xmm2, xmm6
	vsubss xmm2, xmm3, xmm5
	vmovss xmm5, dword ptr [rip + int_2407dc]
	vmulss xmm3, xmm4, xmm4
	vfmadd231ss xmm3, xmm1, xmm1
	vfmadd231ss xmm3, xmm2, xmm2
	vsqrtss xmm3, xmm3, xmm3
	vaddss xmm3, xmm3, dword ptr [rip + int_2403c8]
	vucomiss xmm5, xmm3
	ja .L169d91
	vdivss xmm6, xmm0, xmm3
	jmp .L169d99
.L169cd2:
	vdivss xmm0, xmm7, xmm10
	vmovss xmm1, dword ptr [rip + int_23ff64]
	vbroadcastss xmm2, dword ptr [rip + int_240038]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x79,0xa9,0x0d,0x47,0x63,0x0d,0x00
.else
	.byte 0xc4,0xe2,0x79,0xa9,0x0d,0xcd,0x63,0x0d,0x00
.endif
	vxorps xmm0, xmm0, xmm0
	vcmpltss xmm0, xmm7, xmm0
	vblendvps xmm0, xmm1, xmm2, xmm0
	vmovss xmm1, dword ptr [rip + weather_int_23ff3c]
	vmovss xmm2, dword ptr [rip + int_23ff9c]
	vmulss xmm0, xmm9, xmm0
	vsubss xmm0, xmm0, xmm8
	vmulss xmm0, xmm0, dword ptr [rip + int_23ff68]
	vmaxss xmm1, xmm1, xmm0
	vcmpltss xmm0, xmm2, xmm0
	vbroadcastss xmm2, dword ptr [rip + int_23ff9c]
	vblendvps xmm0, xmm1, xmm2, xmm0
	vbroadcastss xmm1, dword ptr [rip + int_2402b4]
	vbroadcastss xmm2, dword ptr [rip + int_23ff6c]
	vbroadcastss xmm0, xmm0
	vmulps xmm0, xmm6, xmm0
	vxorps xmm1, xmm6, xmm1
	vblendps xmm1, xmm6, xmm1, 2
	vshufps xmm1, xmm1, xmm1, 225
	vfmadd213ps xmm2, xmm1, xmm0
	vmovss xmm0, dword ptr [rip + int_2efc34]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe3,0x79,0x21,0x05,0xbe,0x5e,0x18,0x00,0x10
.else
	.byte 0xc4,0xe3,0x79,0x21,0x05,0xc8,0x5a,0x18,0x00,0x10
.endif
	vaddps xmm0, xmm2, xmm0
	vmovss xmm2, dword ptr [rip + int_240a0c]
.L169d86:
	vmovshdup xmm1, xmm0
	mov esi, edx
	jmp set_entity_velocity
.L169d91:
	vmovss xmm6, dword ptr [rip + int_23ff68]
.L169d99:
	vcmpltss xmm3, xmm3, xmm5
	vmovss xmm5, dword ptr [rip + int_23fd10]
	vmulss xmm0, xmm1, xmm6
	vmulss xmm1, xmm4, xmm6
	mov esi, edx
	vandnps xmm3, xmm3, xmm5
	vfmadd213ss xmm2, xmm6, xmm3
	jmp set_entity_velocity
	.size apply_tornado_pull, . - apply_tornado_pull
.endif

// Per frame handling of density, traffic and area options.
.ifndef FROM_C_update_world_options
	.section .text.update_world_options,"ax",@progbits
	.globl update_world_options
	.type update_world_options,@function
update_world_options:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 232
	vxorps xmm0, xmm0, xmm0
	mov dword ptr [rbp - 44], 2
	vmovups ymmword ptr [rbp - 112], ymm0
	vzeroupper
	call apply_world_engine_state
	cmp dword ptr [rip + weather_blend_percent], 0
	js .L18bd7a
	mov eax, dword ptr [rip + weather_blend_percent]
	cmp eax, 99
	jg .L18bd7a
	push 4
	pop rdi
	call take_button_press
	test eax, eax
	jne .L18bd7a
	vcvtsi2ss xmm0, xmm15, dword ptr [rip + weather_blend_percent]
	lea rsi, [rbp - 176]
	vmulss xmm0, xmm0, dword ptr [rip + int_2403c8]
	vmovd eax, xmm0
	mov qword ptr [rsi], rax
	push 1
	pop rdx
	lea rcx, [rbp - 112]
	mov edi, NATIVE_SET_VEHICLE_DENSITY_MULTIPLIER_THIS_FRAME
	call call_native_with_result
.L18bd7a:
	mov r12d, dword ptr [rip + area_option_second_state]
	or r12d, dword ptr [rip + area_option_first_state]
	or r12d, dword ptr [rip + area_entity_option_a]
	mov rax, qword ptr [rip + world_options_shared]
	or r12d, dword ptr [rax + 1168]
	or r12d, dword ptr [rax + 1172]
	cmp dword ptr [rip + weather_option_pending], 0
	jne .L18bdb4
	xor edi, edi
	call update_ped_size_scaling
.L18bdb4:
	cmp dword ptr [rip + world_option_master_switch], 0
	jne .L18bdc4
	xor edi, edi
	call update_big_heads
.L18bdc4:
	cmp dword ptr [rip + world_engine_saved_option], 0
	jne .L18be00
	cmp dword ptr [rip + world_chaos_option_c], 0
	jne .L18be00
	cmp dword ptr [rip + world_chaos_option_b], 0
	jne .L18be00
	cmp dword ptr [rip + world_chaos_option_a], 0
	jne .L18be00
	cmp dword ptr [rip + weather_option_pending], 0
	jne .L18be00
	mov eax, dword ptr [rip + world_option_master_switch]
	or eax, r12d
	je .L18bf27
.L18be00:
	lea rdi, [rbp - 192]
	lea rsi, [rbp - 56]
	call get_player_position
	test eax, eax
	je .L18bf27
	lea r14, [rbp - 208]
	vxorps xmm0, xmm0, xmm0
	lea r15, [rbp - 272]
	lea rbx, [rbp - 240]
	lea rdi, [rbp - 192]
	mov rsi, r14
	vmovups ymmword ptr [r15], ymm0
	vmovups ymmword ptr [rbx], ymm0
	vzeroupper
	call get_ped_vehicle
	mov edi, NATIVE_GET_LAST_DRIVEN_VEHICLE
	xor esi, esi
	xor edx, edx
	mov rcx, rbx
	call call_native_with_result
	mov edi, NATIVE_GET_PARTNER_PED
	xor esi, esi
	xor edx, edx
	mov rcx, r15
	call call_native_with_result
	mov edi, GAME_E0DBCB0
	call read_game_global_pointer
	mov rcx, qword ptr [rip + world_options_shared]
	mov rdi, r15
	mov qword ptr [rcx + 368], rax
	call get_entity_from_handle
	mov rcx, qword ptr [rip + world_options_shared]
	mov rdi, r14
	mov qword ptr [rcx + 376], rax
	call get_entity_from_handle
	mov rcx, qword ptr [rip + world_options_shared]
	mov rdi, rbx
	mov qword ptr [rcx + 384], rax
	call get_entity_from_handle
	mov rcx, qword ptr [rip + world_options_shared]
	mov qword ptr [rcx + 392], rax
	cmp dword ptr [rip + weather_option_pending], 0
	je .L18beda
	lea rdi, [rbp - 56]
	call update_ped_size_scaling
.L18beda:
	cmp dword ptr [rip + world_option_master_switch], 0
	je .L18beeb
	push 1
	pop rdi
	call update_big_heads
.L18beeb:
	lea rdi, [rbp - 56]
	lea rsi, [rbp - 44]
	call update_world_chaos_peds
	test r12d, r12d
	je .L18bf0a
	lea rdi, [rbp - 56]
	lea rsi, [rbp - 44]
	call push_nearby_vehicles_away
.L18bf0a:
	cmp dword ptr [rip + world_engine_saved_option], 0
	je .L18bf27
	mov eax, dword ptr [rip + menu_frame_counter]
	xor r15d, r15d
	push 10
	pop rcx
	xor edx, edx
	div ecx
	test edx, edx
	je .L18bf39
.L18bf27:
	add rsp, 232
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L18bf39:
	lea rbx, [rbp - 56]
	lea r14, [rbp - 80]
.L18bf41:
	cmp r15d, 2
	je .L18bf27
	mov rax, qword ptr [rip + world_options_shared]
	cmp dword ptr [rax + 168], 11
	ja .L18bf27
	vmovss xmm1, dword ptr [rip + int_2407fc]
	vxorps xmm0, xmm0, xmm0
	mov rdi, rbx
	call find_next_entity_in_ring
	test rax, rax
	je .L18bfdf
	mov rdi, rax
	xor esi, esi
	mov r13, rax
	call get_vehicle_seat_occupant
	mov rcx, qword ptr [rip + world_options_shared]
	mov r12d, eax
	xor edx, edx
	mov eax, dword ptr [rcx + 168]
	add rcx, 176
.L18bf96:
	cmp rax, rdx
	je .L18bfa9
	cmp qword ptr [rcx], r13
	je .L18bfad
	inc rdx
	add rcx, 16
	jmp .L18bf96
.L18bfa9:
	xor eax, eax
	jmp .L18bfb2
.L18bfad:
	cmp eax, edx
	seta al
.L18bfb2:
	cmp r12d, 131071
	je .L18bfdf
	test al, al
	jne .L18bfdf
	mov rdi, r13
	mov rsi, r14
	lea rdx, [rbp - 44]
	call get_entity_handle_limited
	test eax, eax
	je .L18bfdf
	mov rdi, r14
	call get_entity_from_handle
	cmp rax, r13
	je .L18bfe7
.L18bfdf:
	inc r15d
	jmp .L18bf41
.L18bfe7:
	vmovaps xmm0, xmmword ptr [rbp - 80]
	mov rbx, r14
	lea r14, [rbp - 176]
	mov edi, NATIVE_GET_VEHICLE_ENGINE_HEALTH
	mov rsi, r14
	vmovaps xmmword ptr [rbp - 176], xmm0
	push 2
	pop rdx
	lea rcx, [rbp - 112]
	call call_native_with_result
	mov rax, qword ptr [rip + world_options_shared]
	mov edi, NATIVE_SET_VEHICLE_ENGINE_HEALTH
	mov rsi, r14
	mov ecx, dword ptr [rax + 168]
	lea edx, [rcx + 1]
	shl rcx, 4
	mov dword ptr [rax + 168], edx
	mov qword ptr [rax + rcx + 176], r13
	mov edx, dword ptr [r13 + 156]
	mov dword ptr [rax + rcx + 184], edx
	mov edx, dword ptr [rbp - 112]
	mov dword ptr [rax + rcx + 188], edx
	and qword ptr [rbp - 160], 0
	push 3
	pop rdx
	lea r13, [rbp - 112]
	mov rcx, r13
	call call_native_with_result
	and qword ptr [rbp - 160], 0
	push 1
	pop rax
	mov rsi, r14
	mov r14, rbx
	lea rbx, [rbp - 56]
	mov qword ptr [rbp - 152], rax
	mov qword ptr [rbp - 144], rax
	mov edi, NATIVE_SET_VEHICLE_ENGINE_ON
	push 5
	pop rdx
	mov rcx, r13
	call call_native_with_result
	mov edi, r12d
	call get_ped_by_pool_index
	test rax, rax
	je .L18bfdf
	mov rdi, rax
	mov r12, rax
	call is_ped_safe_to_use
	test eax, eax
	je .L18bfdf
	call has_free_task_slots
	test eax, eax
	je .L18bfdf
	mov rdi, r12
	mov rsi, r14
	lea rdx, [rbp - 44]
	call get_entity_handle_limited
	test eax, eax
	je .L18bfdf
	vmovaps xmm0, xmmword ptr [rbp - 80]
	mov edi, NATIVE_TASK_LEAVE_ANY_VEHICLE
	lea rsi, [rbp - 176]
	vmovaps xmmword ptr [rbp - 176], xmm0
	vxorps xmm0, xmm0, xmm0
	vmovaps xmmword ptr [rbp - 160], xmm0
	push 4
	pop rdx
	lea rcx, [rbp - 112]
	call call_native_with_result
	jmp .L18bfdf
	.size update_world_options, . - update_world_options
.endif

// Unsure: applies a world toggle that switches vehicle engines and restores them.
.ifndef FROM_C_apply_world_engine_state
	.section .text.apply_world_engine_state,"ax",@progbits
	.globl apply_world_engine_state
	.type apply_world_engine_state,@function
apply_world_engine_state:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 120
	vxorps xmm0, xmm0, xmm0
	mov eax, 1000
	vmovups ymmword ptr [rbp - 160], ymm0
	mov ebx, dword ptr [rip + world_chaos_option_b]
	mov r13, qword ptr [rip + world_options_shared]
	test ebx, ebx
	cmove eax, ebx
	cmp eax, dword ptr [r13]
	je .L18df19
	push 2
	pop rdi
	vzeroupper
	call take_button_press
	test eax, eax
	jne .L18df19
	mov eax, dword ptr [r13]
	test eax, eax
	jne .L18de69
	mov edi, GAME_DB96D10
	call get_unused_weather_hash
	mov rcx, qword ptr [rip + world_options_shared]
	mov edi, GAME_DB96D14
	mov dword ptr [rcx + 144], eax
	call get_unused_weather_hash
	mov r13, qword ptr [rip + world_options_shared]
	vmovss xmm1, dword ptr [rip + int_240138]
	mov dword ptr [r13 + 148], eax
	xor eax, eax
	vmovss xmm0, dword ptr [GAME_DB96D18]
	vucomiss xmm1, xmm0
	vmovss dword ptr [r13 + 172], xmm0
	setbe al
	mov eax, dword ptr [r13 + 4*rax + 144]
	mov dword ptr [r13 + 152], eax
	cmp dword ptr [GAME_DB96D4C], 0
	js .L18de5c
	mov edi, GAME_DB96D4C
	call get_unused_weather_hash
	mov r13, qword ptr [rip + world_options_shared]
	jmp .L18de5e
.L18de5c:
	xor eax, eax
.L18de5e:
	mov dword ptr [r13 + 156], eax
	mov eax, dword ptr [r13]
.L18de69:
	cmp eax, 1000
	jne .L18de87
	mov edi, dword ptr [r13 + 156]
	test edi, edi
	je .L18de87
	call set_weather_now
	mov r13, qword ptr [rip + world_options_shared]
.L18de87:
	mov edi, dword ptr [r13 + 144]
	test edi, edi
	je .L18deb7
	mov esi, dword ptr [r13 + 148]
	test esi, esi
	je .L18deb7
	test ebx, ebx
	je .L18ded9
	cmp dword ptr [r13 + 156], 0
	je .L18deed
	mov edi, 3061285535
	call set_weather_now
	jmp .L18df09
.L18deb7:
	lea rdi, [rip + aTheWeatherStat]
	mov dword ptr [rip + world_chaos_option_b], 0
	call translate_text
	mov rdi, rax
	call show_refusal_message
	xor ebx, ebx
	jmp .L18df0e
.L18ded9:
	vmovss xmm0, dword ptr [r13 + 172]
	xor edx, edx
	xor ebx, ebx
	call set_weather_mix
	jmp .L18df0e
.L18deed:
	vmovss xmm0, dword ptr [rip + int_23fd10]
	mov edi, dword ptr [r13 + 152]
	push 1
	pop rdx
	mov esi, 3061285535
	call set_weather_mix
.L18df09:
	mov ebx, 1000
.L18df0e:
	mov r13, qword ptr [rip + world_options_shared]
	mov dword ptr [r13], ebx
.L18df19:
	mov eax, dword ptr [rip + world_engine_saved_option]
	xor r14d, r14d
	test eax, eax
	setne r14b
	cmp dword ptr [r13 + 4], r14d
	je .L18e03a
	mov ecx, dword ptr [rip + world_engine_state_mode]
	test eax, eax
	je .L18df4f
	mov dword ptr [r13 + 8], ecx
	mov dword ptr [rip + world_engine_state_mode], 2
	jmp .L18e036
.L18df4f:
	cmp ecx, 2
	jne .L18df5e
	mov eax, dword ptr [r13 + 8]
	mov dword ptr [rip + world_engine_state_mode], eax
.L18df5e:
	xor r12d, r12d
	xor ebx, ebx
.L18df63:
	mov eax, dword ptr [r13 + 168]
	cmp rbx, rax
	jae .L18e02e
	mov r15, qword ptr [r13 + r12 + 176]
	mov eax, dword ptr [r15 + 156]
	cmp eax, dword ptr [r13 + r12 + 184]
	jne .L18e01b
	mov rdi, r15
	vzeroupper
	call is_entity_vehicle
	test eax, eax
	je .L18e01b
	lea r13, [rbp - 64]
	mov rdi, r15
	mov rsi, r13
	call get_entity_script_handle
	mov rdi, r13
	call get_entity_from_handle
	cmp rax, r15
	jne .L18e01b
	vmovaps xmm0, xmmword ptr [rbp - 64]
	mov rax, qword ptr [rip + world_options_shared]
	lea r15, [rbp - 128]
	mov edi, NATIVE_SET_VEHICLE_ENGINE_HEALTH
	mov rsi, r15
	vmovaps xmmword ptr [rbp - 128], xmm0
	mov eax, dword ptr [rax + r12 + 188]
	mov qword ptr [rbp - 112], rax
	push 3
	pop rdx
	lea r13, [rbp - 160]
	mov rcx, r13
	call call_native_with_result
	and qword ptr [rbp - 112], 0
	mov qword ptr [rbp - 104], 1
	and qword ptr [rbp - 96], 0
	mov edi, NATIVE_SET_VEHICLE_ENGINE_ON
	mov rsi, r15
	push 5
	pop rdx
	mov rcx, r13
	call call_native_with_result
.L18e01b:
	mov r13, qword ptr [rip + world_options_shared]
	inc rbx
	add r12, 16
	jmp .L18df63
.L18e02e:
	and dword ptr [r13 + 168], 0
.L18e036:
	mov dword ptr [r13 + 4], r14d
.L18e03a:
	add rsp, 120
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
	.size apply_world_engine_state, . - apply_world_engine_state
.endif

// Applies and reverts world options on entities around the player.
.ifndef FROM_C_apply_area_entity_options
	.section .text.apply_area_entity_options,"ax",@progbits
	.globl apply_area_entity_options
	.type apply_area_entity_options,@function
apply_area_entity_options:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 88
	mov qword ptr [rbp - 120], rsi
	mov qword ptr [rbp - 72], rdi
	xor eax, eax
	cmp dword ptr [rip + area_option_second_state], 0
	setne al
	xor ecx, ecx
	cmp dword ptr [rip + area_option_first_state], 0
	setne cl
	lea eax, [rax + 2*rcx]
	xor ecx, ecx
	cmp dword ptr [rip + area_entity_option_a], 0
	mov rbx, qword ptr [rip + world_options_shared]
	mov r15d, dword ptr [rbx + 1168]
	setne cl
	lea eax, [rax + 4*rcx]
	mov dword ptr [rbp - 60], eax
.L18e0a0:
	test r15d, r15d
	jle .L18e3af
	dec r15
	mov r13d, 0
	mov dword ptr [rbp - 44], 0
	mov r14, r15
	mov qword ptr [rbp - 80], r15
	shl r14, 5
	lea rcx, [rbx + r14 + 400]
	mov rbx, qword ptr [rcx + 16]
	mov qword ptr [rbp - 56], rcx
	mov eax, dword ptr [rbx + 156]
	cmp eax, dword ptr [rcx + 24]
	jne .L18e1d4
	xor r13d, r13d
	cmp byte ptr [rbx + 48], 2
	jne .L18e1cd
	mov rdi, qword ptr [rbp - 56]
	vzeroupper
	call get_entity_from_handle
	cmp rax, rbx
	sete cl
	cmp qword ptr [rbp - 72], 0
	mov dword ptr [rbp - 44], ecx
	je .L18e1d4
	cmp rax, rbx
	jne .L18e1d4
	vmovss xmm0, dword ptr [rip + int_240580]
	mov rsi, qword ptr [rbp - 72]
	mov rdi, rbx
	call is_entity_within_radius
	mov cl, 1
	mov dword ptr [rbp - 44], ecx
	test eax, eax
	je .L18e1d4
	mov rax, qword ptr [rip + world_options_shared]
	cmp rbx, qword ptr [rax + 384]
	je .L18e1d4
	cmp rbx, qword ptr [rax + 392]
	je .L18e1d4
	mov rdi, rbx
	push 1
	pop rsi
	call is_entity_population_type
	test eax, eax
	je .L18e1d4
	mov rdi, rbx
	call has_entity_component_bit
	test eax, eax
	jne .L18e1d4
	xor r15d, r15d
.L18e175:
	cmp r15d, 16
	je .L18e3a6
	mov rdi, rbx
	mov esi, r15d
	call get_vehicle_seat_occupant
	cmp eax, 131071
	je .L18e1c8
	mov edi, eax
	call get_ped_by_pool_index
	test rax, rax
	je .L18e1c8
	mov rcx, qword ptr [rip + world_options_shared]
	xor r13d, r13d
	cmp rax, qword ptr [rcx + 368]
	je .L18e1d4
	cmp rax, qword ptr [rcx + 376]
	je .L18e1d4
	mov rdi, rax
	push 1
	pop rsi
	call is_entity_population_type
	test eax, eax
	je .L18e1d4
.L18e1c8:
	inc r15d
	jmp .L18e175
.L18e1cd:
	mov dword ptr [rbp - 44], 0
.L18e1d4:
	mov r12d, r13d
	not r13d
	mov qword ptr [rbp - 88], rbx
	push 1
	pop r15
.L18e1e2:
	mov rbx, qword ptr [rip + world_options_shared]
	cmp r15d, 64
	jae .L18e2ca
	lea rax, [rbx + r14 + 400]
	mov edx, r15d
	movzx ecx, byte ptr [rax + 29]
	and edx, r13d
	test edx, ecx
	je .L18e262
	cmp byte ptr [rbp - 44], 0
	je .L18e248
	movzx eax, byte ptr [rax + 28]
	test r15d, eax
	je .L18e248
	mov rdi, qword ptr [rbp - 56]
	mov esi, r15d
	xor edx, edx
	vzeroupper
	call set_area_entity_option
	mov rbx, qword ptr [rip + world_options_shared]
	mov al, 12
	cmp r15d, 4
	je .L18e240
	mov al, byte ptr [rbx + r14 + 430]
.L18e240:
	mov byte ptr [rbx + r14 + 430], al
.L18e248:
	mov eax, r15d
	not al
	and byte ptr [rbx + r14 + 428], al
	and byte ptr [rbx + r14 + 429], al
.L18e25d:
	add r15d, r15d
	jmp .L18e1e2
.L18e262:
	andn edx, ecx, r12d
	test edx, r15d
	je .L18e25d
	mov rdi, qword ptr [rbp - 88]
	mov rsi, qword ptr [rbp - 56]
	or ecx, r15d
	mov edx, r15d
	mov byte ptr [rax + 29], cl
	vzeroupper
	call is_area_option_applicable
	test eax, eax
	je .L18e25d
	mov rax, qword ptr [rip + world_options_shared]
	mov rdi, qword ptr [rbp - 56]
	mov esi, r15d
	or byte ptr [rax + r14 + 428], r15b
	push 1
	pop rdx
	call set_area_entity_option
	mov rax, qword ptr [rip + world_options_shared]
	cmp r15d, 4
	jne .L18e2b8
	xor ecx, ecx
	jmp .L18e2c0
.L18e2b8:
	mov cl, byte ptr [rax + r14 + 430]
.L18e2c0:
	mov byte ptr [rax + r14 + 430], cl
	jmp .L18e25d
.L18e2ca:
	cmp byte ptr [rbx + r14 + 430], 0
	je .L18e35a
	cmp byte ptr [rbp - 44], 0
	je .L18e34b
	mov rdi, qword ptr [rbp - 88]
	cmp rdi, qword ptr [rbx + 384]
	je .L18e34b
	mov r15, qword ptr [rbp - 80]
	cmp rdi, qword ptr [rbx + 392]
	je .L18e34f
	mov rsi, qword ptr [rbp - 56]
	push 4
	pop rdx
	vzeroupper
	call is_area_option_applicable
	mov rbx, qword ptr [rip + world_options_shared]
	test eax, eax
	je .L18e34f
	cmp byte ptr [rbx + r14 + 430], 0
	je .L18e35e
	mov eax, dword ptr [rip + menu_frame_counter]
	xor edx, edx
	push 5
	pop rcx
	div ecx
	test edx, edx
	jne .L18e35e
	mov rdi, qword ptr [rbp - 56]
	xor esi, esi
	call set_vehicle_doors_or_parts
	mov rbx, qword ptr [rip + world_options_shared]
	dec byte ptr [rbx + r14 + 430]
	jmp .L18e35e
.L18e34b:
	mov r15, qword ptr [rbp - 80]
.L18e34f:
	mov byte ptr [rbx + r14 + 430], 0
	jmp .L18e35e
.L18e35a:
	mov r15, qword ptr [rbp - 80]
.L18e35e:
	cmp byte ptr [rbx + r14 + 428], 0
	jne .L18e0a0
	lea rax, [rbx + r14 + 400]
	cmp byte ptr [rax + 30], 0
	jne .L18e0a0
	mov edx, dword ptr [rbx + 1168]
	lea rcx, [rbx + 400]
	dec edx
	mov dword ptr [rbx + 1168], edx
	shl rdx, 5
	vmovups ymm0, ymmword ptr [rcx + rdx]
	vmovups ymmword ptr [rax], ymm0
	jmp .L18e0a0
.L18e3a6:
	mov r13d, dword ptr [rbp - 60]
	jmp .L18e1d4
.L18e3af:
	cmp qword ptr [rbp - 72], 0
	setne al
	cmp dword ptr [rbp - 60], 0
	setne r12b
	xor r13d, r13d
	and r12b, al
.L18e3c5:
	vmovss xmm1, dword ptr [rip + int_240238]
	cmp r13d, 2
	setb al
	and al, r12b
	cmp al, 1
	jne .L18e4d6
	cmp dword ptr [rbx + 1168], 23
	ja .L18e4d6
	mov eax, dword ptr [rip + menu_frame_counter]
	xor edx, edx
	push 5
	pop rcx
	div ecx
	test edx, edx
	jne .L18e4d6
	mov rdi, qword ptr [rbp - 72]
	vxorps xmm0, xmm0, xmm0
	vzeroupper
	call find_next_entity_in_ring
	test rax, rax
	je .L18e4d6
	mov rbx, qword ptr [rip + world_options_shared]
	mov r15, rax
	mov r14d, dword ptr [rbx + 1168]
	shl r14, 5
	push -32
	pop rax
.L18e432:
	lea rcx, [rax + 32]
	cmp r14, rcx
	je .L18e44d
	cmp qword ptr [rbx + rax + 448], r15
	mov rax, rcx
	jne .L18e432
	jmp .L18e4d6
.L18e44d:
	mov rdi, r15
	call get_vehicle_kind
	add eax, -3
	cmp eax, -2
	jb .L18e4ce
	mov rdx, qword ptr [rbp - 120]
	mov rdi, r15
	lea rsi, [rbp - 112]
	call get_entity_handle_limited
	test eax, eax
	je .L18e4d6
	lea rdi, [rbp - 112]
	call get_entity_from_handle
	cmp rax, r15
	jne .L18e4d6
	mov rax, qword ptr [rbp - 112]
	mov rbx, qword ptr [rip + world_options_shared]
	mov qword ptr [rbx + r14 + 400], rax
	mov rax, qword ptr [rbp - 104]
	mov qword ptr [rbx + r14 + 408], rax
	mov qword ptr [rbx + r14 + 416], r15
	mov eax, dword ptr [r15 + 156]
	mov dword ptr [rbx + r14 + 424], eax
	mov byte ptr [rbx + r14 + 430], 0
	and word ptr [rbx + r14 + 428], 0
	inc dword ptr [rbx + 1168]
.L18e4ce:
	inc r13d
	jmp .L18e3c5
.L18e4d6:
	add rsp, 88
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
	.size apply_area_entity_options, . - apply_area_entity_options
.endif

// Applies one option to an entity by kind.
.ifndef FROM_C_set_area_entity_option
	.section .text.set_area_entity_option,"ax",@progbits
	.globl set_area_entity_option
	.type set_area_entity_option,@function
set_area_entity_option:
	push rbp
	mov rbp, rsp
	sub rsp, 64
	vmovups xmm0, xmmword ptr [rdi]
	vmovaps xmmword ptr [rbp - 32], xmm0
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [rbp - 64], ymm0
	cmp esi, 4
	je .L18e551
	cmp esi, 2
	je .L18e529
	cmp esi, 1
	jne .L18e548
	lea rsi, [rbp - 32]
	mov eax, edx
	mov qword ptr [rsi + 16], rax
	push 3
	pop rdx
	lea rcx, [rbp - 64]
	mov edi, NATIVE_FREEZE_ENTITY_POSITION
	jmp .L18e540
.L18e529:
	xor edx, 1
	lea rsi, [rbp - 32]
	mov qword ptr [rsi + 16], rdx
	push 3
	pop rdx
	lea rcx, [rbp - 64]
	mov edi, NATIVE_SET_ENTITY_VISIBLE
.L18e540:
	vzeroupper
	call call_native_with_result
.L18e548:
	add rsp, 64
	pop rbp
	vzeroupper
	ret
.L18e551:
	mov esi, edx
	add rsp, 64
	pop rbp
	vzeroupper
	jmp set_vehicle_doors_or_parts
	.size set_area_entity_option, . - set_area_entity_option
.endif

// Checks an entity is visible or an unoccupied vehicle.
.ifndef FROM_C_is_area_option_applicable
	.section .text.is_area_option_applicable,"ax",@progbits
	.globl is_area_option_applicable
	.type is_area_option_applicable,@function
is_area_option_applicable:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 48
	vmovups xmm0, xmmword ptr [rsi]
	vmovaps xmmword ptr [rbp - 32], xmm0
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [rbp - 64], ymm0
	cmp edx, 2
	je .L18e5b8
	cmp edx, 4
	jne .L18e5d5
	mov rbx, rdi
	xor ecx, ecx
.L18e58c:
	mov r14d, ecx
	cmp ecx, 16
	je .L18e5ad
	mov rdi, rbx
	mov esi, r14d
	vzeroupper
	call get_vehicle_seat_occupant
	lea ecx, [r14 + 1]
	cmp eax, 131071
	je .L18e58c
.L18e5ad:
	xor eax, eax
	cmp r14d, 16
	setae al
	jmp .L18e5d8
.L18e5b8:
	lea rsi, [rbp - 32]
	push 2
	pop rdx
	lea rcx, [rbp - 64]
	mov edi, NATIVE_IS_ENTITY_VISIBLE
	vzeroupper
	call call_native_with_result
	and eax, 1
	jmp .L18e5d8
.L18e5d5:
	push 1
	pop rax
.L18e5d8:
	add rsp, 48
	pop rbx
	pop r14
	pop rbp
	vzeroupper
	ret
	.size is_area_option_applicable, . - is_area_option_applicable
.endif

// Steps through the pool for an entity between two distances.
.ifndef FROM_C_find_next_entity_in_ring
	.section .text.find_next_entity_in_ring,"ax",@progbits
	.globl find_next_entity_in_ring
	.type find_next_entity_in_ring,@function
find_next_entity_in_ring:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov qword ptr [rbp - 56], rdi
	mov edi, GAME_DC27180
	vmovss dword ptr [rbp - 48], xmm1
	vmovss dword ptr [rbp - 44], xmm0
	call read_game_global_pointer
	test rax, rax
	je .L18e63d
	mov r15, qword ptr [rax + 32]
	test r15, r15
	je .L18e63d
	mov r13d, dword ptr [rax + 12]
	cmp r13d, 4096
	jbe .L18e643
.L18e628:
	xor r12d, r12d
.L18e62b:
	mov rax, r12
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L18e63d:
	xor r13d, r13d
	xor r15d, r15d
.L18e643:
	mov ebx, r13d
	mov qword ptr [rbp - 64], rax
.L18e64a:
	sub ebx, 1
	jb .L18e628
	mov r14, qword ptr [rip + world_options_shared]
	xor edx, edx
	mov eax, dword ptr [r14 + 160]
	lea ecx, [rax + 1]
	mov dword ptr [r14 + 160], ecx
	div r13d
	mov eax, dword ptr [r15 + 4*rdx]
	not eax
	test eax, 131071
	jne .L18e64a
	mov rcx, qword ptr [rbp - 64]
	mov r12d, dword ptr [rcx + 8]
	mov rax, qword ptr [rcx]
	imul r12, rdx
	add r12, rax
	test rax, rax
	je .L18e64a
	vmovss xmm0, dword ptr [rbp - 48]
	mov rsi, qword ptr [rbp - 56]
	mov rdi, r12
	call is_entity_within_radius
	test eax, eax
	je .L18e64a
	vmovss xmm0, dword ptr [rbp - 44]
	mov rsi, qword ptr [rbp - 56]
	mov rdi, r12
	call is_entity_within_radius
	test eax, eax
	jne .L18e64a
	mov rdx, qword ptr [r14 + 368]
	mov rcx, qword ptr [r14 + 376]
	mov r8, qword ptr [r14 + 384]
	mov r9, qword ptr [r14 + 392]
	mov rdi, r12
	push 1
	pop rsi
	call is_ped_allowed_target
	test eax, eax
	je .L18e64a
	mov rdi, r12
	call has_entity_component_bit
	test eax, eax
	jne .L18e64a
	mov rdi, r12
	call is_known_vehicle_model
	test eax, eax
	jne .L18e64a
	jmp .L18e62b
	.size find_next_entity_in_ring, . - find_next_entity_in_ring
.endif

// Unsure: tests bit 1 in the table entry for the current value.
.ifndef FROM_C_is_current_weather_flagged
	.section .text.is_current_weather_flagged,"ax",@progbits
	.globl is_current_weather_flagged
	.type is_current_weather_flagged,@function
is_current_weather_flagged:
	push rbp
	mov rbp, rsp
	call find_weapon_index
	cdqe
	lea rcx, [rip + data_26f930]
	imul rax, rax, 28
	movzx eax, byte ptr [rax + rcx + 25]
	and eax, 2
	pop rbp
	ret
	.size is_current_weather_flagged, . - is_current_weather_flagged
.endif
