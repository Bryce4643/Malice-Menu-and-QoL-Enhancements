// The exact code of menu/vehicle_spawn.c, function by function. Assembled, it is byte for byte what the original has.
	.include "menu/names.inc"
	.intel_syntax noprefix

// Unsure: releases every model in a held request list and empties it.
.ifndef FROM_C_release_held_model_requests
	.section .text.release_held_model_requests,"ax",@progbits
	.globl release_held_model_requests
	.type release_held_model_requests,@function
release_held_model_requests:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	xor ebx, ebx
	lea r14, [rip + held_model_requests]
.L4a23c:
	movsxd rax, dword ptr [rip + data_2ca13c]
	cmp rbx, rax
	jge .L4a259
	mov rdi, qword ptr [r14 + 8*rbx + 16]
	xor esi, esi
	call request_model_asset
	inc rbx
	jmp .L4a23c
.L4a259:
	mov eax, 4294967295
	mov qword ptr [rip + held_model_requests], rax
	pop rbx
	pop r14
	pop rbp
	ret
	.size release_held_model_requests, . - release_held_model_requests
.endif

// Prepares the highlighted vehicle ahead of spawning and releases it when unused.
.ifndef FROM_C_prepare_vehicle_spawn_preview
	.section .text.prepare_vehicle_spawn_preview,"ax",@progbits
	.globl prepare_vehicle_spawn_preview
	.type prepare_vehicle_spawn_preview,@function
prepare_vehicle_spawn_preview:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 56
	cmp dword ptr [rip + data_2dea28], 0
	je .L4a709
	mov ebx, dword ptr [rip + menu_frame_counter]
	sub ebx, dword ptr [rip + int_2dea10]
	mov r14d, dword ptr [rip + ped_model_picker_choice]
	mov r15d, dword ptr [rip + prepared_vehicle_index]
	cmp r14d, r15d
	sete r12b
	jne .L4a2c0
	cmp dword ptr [rip + data_2dea20], 0
	jne .L4a2c0
	mov eax, dword ptr [rip + menu_frame_counter]
	mov dword ptr [rip + data_2dea20], eax
.L4a2c0:
	test edi, edi
	je .L4a467
.L4a2c8:
	mov dword ptr [rip + is_prepared_vehicle_adjusted], 1
.L4a2d2:
	cmp dword ptr [rip + data_2dea28], 1
	mov dword ptr [rbp - 48], r14d
	mov dword ptr [rbp - 44], r15d
	jne .L4a552
	mov edi, GAME_DC27180
	mov dword ptr [rbp - 52], ebx
	mov dword ptr [rbp - 68], r12d
	call read_game_global_pointer
	test rax, rax
	je .L4a442
	mov r15, qword ptr [rax]
	mov r12d, dword ptr [rax + 12]
	mov ebx, dword ptr [rax + 8]
	mov r14, qword ptr [rax + 32]
	mov rdi, r15
	call is_valid_pointer
	test eax, eax
	je .L4a442
	mov rdi, r14
	mov qword ptr [rbp - 64], rbx
	call is_valid_pointer
	mov rdx, qword ptr [rbp - 64]
	test eax, eax
	je .L4a442
	test edx, edx
	je .L4a442
	cmp r12d, 1024
	ja .L4a442
	xor ebx, ebx
.L4a34e:
	cmp r12, rbx
	je .L4a442
	mov eax, dword ptr [r14 + 4*rbx]
	mov ecx, eax
	not ecx
	test ecx, 131071
	jne .L4a437
	mov rcx, qword ptr [rip + spawn_mod_data]
	cmp eax, dword ptr [rcx + 4*rbx + 4188]
	je .L4a437
	cmp byte ptr [r15 + 48], 2
	jne .L4a437
	mov r13, qword ptr [r15 + 32]
	mov rdi, r13
	call is_valid_pointer
	mov rdx, qword ptr [rbp - 64]
	test eax, eax
	je .L4a437
	mov rax, qword ptr [r13 + 96]
	cmp rax, qword ptr [rip + prepared_vehicle_hash]
	jne .L4a437
	mov rdi, r15
	lea rsi, [rbp - 96]
	call get_entity_coords_2d
	vmovss xmm1, dword ptr [rbp - 92]
	vmovss xmm0, dword ptr [rbp - 96]
	vmovss xmm2, dword ptr [rip + int_240af0]
	vsubss xmm1, xmm1, dword ptr [rip + data_2dea3c]
	vsubss xmm0, xmm0, dword ptr [rip + prepared_position_xy]
	vmulss xmm1, xmm1, xmm1
	vfmadd231ss xmm1, xmm0, xmm0
	vucomiss xmm2, xmm1
	jbe .L4a433
	vmovss xmm0, dword ptr [r15 + 120]
	vmovss xmm1, dword ptr [rip + int_23fd10]
	vsubss xmm0, xmm0, dword ptr [rip + prepared_heading]
	vmulss xmm0, xmm0, xmm0
	vucomiss xmm1, xmm0
	jbe .L4a433
	lea r13, [rip + prepared_vehicle_handle]
	mov rdi, r15
	mov rsi, r13
	call get_entity_script_handle
	mov rdi, r13
	call get_entity_from_handle
	cmp r15, rax
	je .L4a50a
.L4a433:
	mov rdx, qword ptr [rbp - 64]
.L4a437:
	inc rbx
	add r15, rdx
	jmp .L4a34e
.L4a442:
	cmp dword ptr [rbp - 52], 600
	jb .L4a452
	and dword ptr [rip + data_2dea28], 0
.L4a452:
	mov eax, dword ptr [rbp - 48]
	xor eax, dword ptr [rbp - 44]
	or eax, dword ptr [rip + is_prepared_vehicle_adjusted]
	sete r12b
	jmp .L4a70c
.L4a467:
	call can_prepare_vehicle_now
	test eax, eax
	je .L4a2c8
	xor eax, eax
	cmp dword ptr [rip + is_vehicle_preparation_allowed], 0
	setne al
	cmp dword ptr [rip + prepared_with_spawn_option], eax
	jne .L4a2c8
	cmp r14d, r15d
	jne .L4a4d8
.L4a491:
	cmp dword ptr [rip + is_frame_rate_high], 0
	mov eax, 900
	mov ecx, 1800
	cmove ecx, eax
	cmp ebx, ecx
	ja .L4a2c8
	cmp r14d, r15d
	jne .L4a2d2
	call get_prepared_vehicle_age
	cmp dword ptr [rip + is_frame_rate_high], 0
	push 60
	pop rcx
	push 30
	pop rdx
	cmove ecx, edx
	cmp eax, ecx
	jae .L4a2c8
	jmp .L4a2d2
.L4a4d8:
	cmp dword ptr [rip + ped_model_picker_choice], 0
	jns .L4a2c8
	call get_highlighted_vehicle_hash
	cmp rax, qword ptr [rip + prepared_vehicle_hash]
	jne .L4a2c8
	call get_highlighted_vehicle_index
	cmp eax, dword ptr [rip + prepared_vehicle_index]
	jne .L4a2c8
	jmp .L4a491
.L4a50a:
	mov dword ptr [rip + data_2dea28], 2
	mov eax, dword ptr [rip + menu_frame_counter]
	vmovups xmm0, xmmword ptr [rip + prepared_vehicle_handle]
	mov r12d, dword ptr [rbp - 68]
	mov ebx, dword ptr [rbp - 52]
	vmovaps xmmword ptr [rip + vehicle_ready_timing], xmm0
	vxorps xmm0, xmm0, xmm0
	and dword ptr [rip + data_2dea60], 0
	mov dword ptr [rip + vehicle_spawn_data_2dea64], eax
	vmovups xmmword ptr [rip + vehicle_spawn_data_2dea68], xmm0
	and qword ptr [rip + vehicle_spawn_long_2dea78], 0
.L4a552:
	lea rdi, [rip + vehicle_ready_timing]
	call record_vehicle_ready_times
	lea rdi, [rip + prepared_vehicle_handle]
	call get_entity_from_handle
	mov r14, rax
	test rax, rax
	je .L4a57f
	cmp byte ptr [r14 + 48], 2
	jne .L4a57f
	mov r15, qword ptr [r14 + 32]
	jmp .L4a582
.L4a57f:
	xor r15d, r15d
.L4a582:
	mov rdi, r15
	call is_valid_pointer
	test eax, eax
	je .L4a702
	mov rax, qword ptr [r15 + 96]
	cmp rax, qword ptr [rip + prepared_vehicle_hash]
	jne .L4a702
	mov eax, dword ptr [rbp - 44]
	cmp dword ptr [rbp - 48], eax
	je .L4a5ce
	cmp dword ptr [rip + is_prepared_vehicle_adjusted], 0
	jne .L4a5ce
	cmp dword ptr [rip + prepared_with_spawn_option], 0
	je .L4a7e0
	cmp dword ptr [rip + is_prepared_vehicle_forced], 0
	jne .L4a7e0
.L4a5ce:
	mov rdi, r14
	call is_entity_vehicle
	mov r15d, eax
	test eax, eax
	je .L4a71f
	mov rdi, r14
	call is_prepared_vehicle_clean
	test eax, eax
	je .L4a72a
	cmp dword ptr [rip + is_prepared_vehicle_forced], 0
	jne .L4a613
	cmp dword ptr [rip + prepared_with_spawn_option], 0
	je .L4a613
	mov rdi, r14
	call are_prepared_seats_empty
	test eax, eax
	je .L4a72a
.L4a613:
	cmp dword ptr [rip + is_prepared_vehicle_adjusted], 0
	jne .L4a734
	test byte ptr [r14 + 49], 4
	jne .L4a662
	lea r15, [rip + prepared_vehicle_handle]
	push 4
	pop r14
	mov edi, NATIVE_SET_ENTITY_ALPHA
	mov rsi, r15
	mov edx, r14d
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	mov edi, NATIVE_SET_ENTITY_COMPLETELY_DISABLE_COLLISION
	mov rsi, r15
	mov edx, r14d
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
.L4a662:
	lea rdi, [rip + prepared_vehicle_handle]
	call is_vehicle_look_idle
	test eax, eax
	je .L4a70c
	cmp dword ptr [rip + prepared_with_spawn_option], 0
	je .L4a83b
	cmp dword ptr [rip + is_prepared_vehicle_forced], 0
	jne .L4a83b
	vmovaps xmm0, xmmword ptr [rip + spawned_vehicle_handle]
	mov rax, qword ptr [rip + spawned_vehicle_setup_state]
	lea rbx, [rip + vehicle_upgrade_context]
	lea rdi, [rip + prepared_vehicle_handle]
	mov qword ptr [rbp - 80], rax
	vmovaps xmmword ptr [rbp - 96], xmm0
	mov r14d, dword ptr [rbx + 4]
	call apply_full_customization
	test eax, eax
	je .L4a70c
	mov eax, dword ptr [rip + spawned_vehicle_setup_state]
	mov dword ptr [rip + int_2dea18], eax
	mov eax, dword ptr [rbx + 4]
	mov dword ptr [rip + prepared_vehicle_created_time], eax
	mov eax, dword ptr [rip + menu_frame_counter]
	vmovaps xmm0, xmmword ptr [rbp - 96]
	mov dword ptr [rip + is_prepared_vehicle_forced], eax
	mov rax, qword ptr [rbp - 80]
	vmovaps xmmword ptr [rip + spawned_vehicle_handle], xmm0
	mov qword ptr [rip + spawned_vehicle_setup_state], rax
	mov dword ptr [rbx + 4], r14d
	jmp .L4a70c
.L4a702:
	and dword ptr [rip + data_2dea28], 0
.L4a709:
	xor r12d, r12d
.L4a70c:
	movzx eax, r12b
	add rsp, 56
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L4a71f:
	cmp dword ptr [rip + is_prepared_vehicle_adjusted], 0
	je .L4a70c
	jmp .L4a734
.L4a72a:
	mov dword ptr [rip + is_prepared_vehicle_adjusted], 1
.L4a734:
	mov eax, dword ptr [rip + is_prepared_vehicle_forced]
	test eax, eax
	je .L4a765
	mov ecx, dword ptr [rip + menu_frame_counter]
	sub ecx, eax
	cmp ecx, 29
	ja .L4a765
	mov ecx, dword ptr [rip + menu_frame_counter]
	cmp ecx, eax
	je .L4a709
	lea rdi, [rip + prepared_vehicle_handle]
	call is_vehicle_look_idle
	test eax, eax
	je .L4a709
.L4a765:
	lea rdi, [rip + prepared_vehicle_handle]
	call forget_tracked_vehicle
	test r15d, r15d
	je .L4a80a
	mov rdi, r14
	call are_prepared_seats_empty
	test eax, eax
	je .L4a816
	mov edi, GAME_DC27180
	call read_game_global_pointer
	test rax, rax
	je .L4a7d4
	mov ecx, dword ptr [r14 + 156]
	and ecx, 131071
	cmp ecx, dword ptr [rax + 12]
	setb dl
	cmp ecx, 1024
	setb sil
	and sil, dl
	cmp sil, 1
	jne .L4a7d4
	mov rax, qword ptr [rax + 32]
	shl ecx, 2
	mov rdx, qword ptr [rip + spawn_mod_data]
	mov eax, dword ptr [rax + rcx]
	mov dword ptr [rdx + rcx + 92], eax
.L4a7d4:
	mov eax, GAME_CODE_2CCA6B0
	mov rdi, r14
	call rax
	jmp .L4a816
.L4a7e0:
	test byte ptr [r14 + 49], 4
	je .L4a5ce
	mov eax, ebx
	and eax, 7
	je .L4a5ce
.L4a7f6:
	lea rdi, [rip + prepared_vehicle_handle]
	push 1
	pop rsi
	call finish_vehicle_streaming
	jmp .L4a709
.L4a80a:
	cmp ebx, 600
	jb .L4a709
.L4a816:
	and dword ptr [rip + data_2dea28], 0
	lea rdi, [rip + aVehPrepareRele]
	mov edx, ebx
	xor eax, eax
	xor r12d, r12d
	mov esi, dword ptr [rip + prepared_vehicle_index]
	call write_log_line
	jmp .L4a70c
.L4a83b:
	mov eax, dword ptr [rbp - 44]
	cmp dword ptr [rbp - 48], eax
	jne .L4a7f6
	call get_prepared_vehicle_age
	cmp dword ptr [rip + is_frame_rate_high], 0
	push 15
	pop rcx
	push 30
	pop rdx
	cmove edx, ecx
	cmp eax, edx
	jae .L4a709
	mov esi, dword ptr [rip + prepared_with_spawn_option]
	lea rdi, [rip + prepared_vehicle_handle]
	call is_prepared_vehicle_ready
	test eax, eax
	jne .L4a709
	lea rdi, [rip + prepared_vehicle_handle]
	push 1
	pop rsi
	call finish_vehicle_streaming
	mov r12b, 1
	jmp .L4a70c
	.size prepare_vehicle_spawn_preview, . - prepare_vehicle_spawn_preview
.endif

// Unsure: removes the stored preview entity with a native and forgets its handle.
.ifndef FROM_C_delete_preview_entity
	.section .text.delete_preview_entity,"ax",@progbits
	.globl delete_preview_entity
	.type delete_preview_entity,@function
delete_preview_entity:
	mov rax, qword ptr [rip + data_2df808]
	or rax, qword ptr [rip + teleport_preview_entity]
	je .L4a926
	cmp dword ptr [rip + long_2ca1bc], 0
	jne .L4a926
	push rbp
	mov rbp, rsp
	lea rsi, [rip + teleport_preview_entity]
	push 3
	pop rdx
	mov edi, NATIVE_SET_ENTITY_SHOULD_FREEZE_WAITING_ON_COLLISION
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	pop rbp
.L4a926:
	vxorps xmm0, xmm0, xmm0
	vmovaps xmmword ptr [rip + teleport_preview_entity], xmm0
	ret
	.size delete_preview_entity, . - delete_preview_entity
.endif

// Checks all conditions for preparing a vehicle in the background.
.ifndef FROM_C_can_prepare_vehicle_now
	.section .text.can_prepare_vehicle_now,"ax",@progbits
	.globl can_prepare_vehicle_now
	.type can_prepare_vehicle_now,@function
can_prepare_vehicle_now:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	xor ebx, ebx
	cmp dword ptr [rip + integrity_block_frame], 0
	jne .Lea058
	cmp dword ptr [rip + game_blocking_state_flags], 0
	jne .Lea058
	cmp dword ptr [rip + player_state_flags], 0
	jne .Lea058
	cmp byte ptr [GAME_D05CEC0], 0
	jne .Lea058
	cmp dword ptr [rip + is_ufo_active], 0
	je .Lea061
.Lea058:
	mov eax, ebx
	add rsp, 8
	pop rbx
	pop rbp
	ret
.Lea061:
	call is_vehicle_spawn_pending
	test eax, eax
	jne .Lea058
	test byte ptr [rip + is_spawn_request_busy], 1
	jne .Lea058
	cmp dword ptr [rip + is_spawn_request_pending], 0
	jne .Lea058
	mov rax, qword ptr [rip + spawn_queue_state]
	cmp dword ptr [rax + 1880], 0
	jne .Lea058
	lea rax, [rip + forced_weapon_hash]
	cmp qword ptr [rax], 0
	jne .Lea058
	cmp dword ptr [rip + int_2deac0], 0
	jne .Lea058
	lea rax, [rip + data_2ceca4]
	cmp dword ptr [rax], 0
	jne .Lea058
	lea rax, [rip + data_2cecac]
	cmp dword ptr [rax], 0
	jne .Lea058
	cmp dword ptr [rip + int_2deac4], 0
	jne .Lea058
	cmp dword ptr [rip + int_2deac8], 0
	jne .Lea058
	cmp dword ptr [rip + int_2deacc], 0
	je .Lea0e6
	xor ebx, ebx
	cmp dword ptr [rip + is_vehicle_preparation_allowed], 0
	setne bl
	jmp .Lea058
.Lea0e6:
	push 1
	pop rbx
	jmp .Lea058
	.size can_prepare_vehicle_now, . - can_prepare_vehicle_now
.endif

// Returns the model of the highlighted menu row.
.ifndef FROM_C_get_highlighted_vehicle_hash
	.section .text.get_highlighted_vehicle_hash,"ax",@progbits
	.globl get_highlighted_vehicle_hash
	.type get_highlighted_vehicle_hash,@function
get_highlighted_vehicle_hash:
	mov edi, dword ptr [rip + selected_menu_row]
	jmp get_vehicle_hash_for_row
	.size get_highlighted_vehicle_hash, . - get_highlighted_vehicle_hash
.endif

// Returns the vehicle table index of the highlighted row.
.ifndef FROM_C_get_highlighted_vehicle_index
	.section .text.get_highlighted_vehicle_index,"ax",@progbits
	.globl get_highlighted_vehicle_index
	.type get_highlighted_vehicle_index,@function
get_highlighted_vehicle_index:
	mov edi, dword ptr [rip + selected_menu_row]
	mov ecx, dword ptr [rip + selected_vehicle_category]
	mov edx, dword ptr [rip + menu_tab_depth]
	push -1
	pop rax
	cmp rdx, 8
	jbe .Lea115
.Lea114:
	ret
.Lea115:
	shl rdx, 2
	xor esi, esi
	lea r8, [rip + held_key_codes]
.Lea122:
	cmp rdx, rsi
	je .Lea143
	mov r9d, dword ptr [rsi + r8]
	cmp r9d, 159
	je .Lea114
	cmp r9d, 234
	je .Lea114
	add rsi, 4
	jmp .Lea122
.Lea143:
	mov edx, dword ptr [rip + menu_page_number]
	cmp edx, 39
	sete dl
	cmp ecx, 24
	setb sil
	and sil, dl
	cmp sil, 1
	jne .Lea17e
	imul rdx, rcx, 12
	lea rcx, [rip + data_267d60]
	movzx esi, word ptr [rdx + rcx + 2]
	cmp edi, esi
	jae .Lea17e
	add rcx, rdx
	movzx eax, word ptr [rcx]
	add edi, eax
	mov eax, edi
	ret
.Lea17e:
	mov ecx, dword ptr [rip + menu_page_number]
	cmp ecx, 113
	sete cl
	test edi, edi
	setg dl
	and dl, cl
	cmp dl, 1
	jne .Lea114
	dec edi
	jmp get_favourite_vehicle_index
	.size get_highlighted_vehicle_index, . - get_highlighted_vehicle_index
.endif

// Returns how many frames the prepared vehicle has waited.
.ifndef FROM_C_get_prepared_vehicle_age
	.section .text.get_prepared_vehicle_age,"ax",@progbits
	.globl get_prepared_vehicle_age
	.type get_prepared_vehicle_age,@function
get_prepared_vehicle_age:
	mov ecx, dword ptr [rip + vehicle_spawn_data_2dea64]
	mov eax, dword ptr [rip + data_2dea20]
	mov edx, ecx
	sub edx, eax
	test edx, edx
	cmovle ecx, eax
	cmp dword ptr [rip + data_2dea28], 2
	cmovne ecx, eax
	mov eax, dword ptr [rip + menu_frame_counter]
	sub eax, ecx
	ret
	.size get_prepared_vehicle_age, . - get_prepared_vehicle_age
.endif

// Notes the frame at which each loading stage was reached.
.ifndef FROM_C_record_vehicle_ready_times
	.section .text.record_vehicle_ready_times,"ax",@progbits
	.globl record_vehicle_ready_times
	.type record_vehicle_ready_times,@function
record_vehicle_ready_times:
	cmp dword ptr [rdi + 32], 0
	je .Lea1d0
	ret
.Lea1d0:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	call get_vehicle_load_stage
	test eax, eax
	je .Lea219
	cmp dword ptr [rbx + 24], 0
	jne .Lea1f1
	mov ecx, dword ptr [rip + menu_frame_counter]
	mov dword ptr [rbx + 24], ecx
.Lea1f1:
	cmp eax, 1
	je .Lea219
	cmp dword ptr [rbx + 28], 0
	jne .Lea205
	mov ecx, dword ptr [rip + menu_frame_counter]
	mov dword ptr [rbx + 28], ecx
.Lea205:
	cmp eax, 3
	jne .Lea219
	cmp dword ptr [rbx + 32], 0
	jne .Lea219
	mov eax, dword ptr [rip + menu_frame_counter]
	mov dword ptr [rbx + 32], eax
.Lea219:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size record_vehicle_ready_times, . - record_vehicle_ready_times
.endif

// Pushes the game to finish loading a prepared vehicle's model.
.ifndef FROM_C_finish_vehicle_streaming
	.section .text.finish_vehicle_streaming,"ax",@progbits
	.globl finish_vehicle_streaming
	.type finish_vehicle_streaming,@function
finish_vehicle_streaming:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 16
	mov ebx, esi
	call get_entity_from_handle
	mov rdi, rax
	mov r15, rax
	call is_entity_vehicle
	test eax, eax
	je .Lea287
	mov r14, qword ptr fs:[0]
	mov rdi, r14
	call is_valid_pointer
	test eax, eax
	je .Lea287
	test byte ptr [r14 - 238], 16
	jne .Lea287
	mov r14d, dword ptr [r15 + 156]
	mov eax, r14d
	and eax, 4063232
	cmp eax, 262144
	jne .Lea287
	mov edi, r14d
	call get_entity_by_script_index
	cmp rax, r15
	je .Lea294
.Lea287:
	add rsp, 16
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
.Lea294:
	push 30
	pop rsi
	mov rdi, r15
	call get_entity_extension
	mov rdi, rax
	mov r12, rax
	call is_valid_pointer
	test eax, eax
	je .Lea287
	mov rax, qword ptr [r12 + 8]
	and rax, -16
	cmp rax, r15
	jne .Lea287
	mov rdi, qword ptr [r12 + 664]
	call is_valid_pointer
	test eax, eax
	je .Lea287
	cmp qword ptr [r12 + 728], 0
	jne .Lea287
	cmp dword ptr [r12 + 1192], -1
	jne .Lea287
	mov al, byte ptr [r12 + 1256]
	and al, 18
	cmp al, 2
	jne .Lea287
	test byte ptr [r12 + 1258], 2
	jne .Lea287
	cmp byte ptr [r12 + 1276], 0
	jne .Lea287
	mov edi, r14d
	call get_vehicle_stream_record
	test rax, rax
	je .Lea287
	cmp dword ptr [rax + 12], 0
	je .Lea287
	mov edx, dword ptr [rax + 196]
	mov ecx, dword ptr [rax + 204]
	test edx, edx
	jle .Lea356
	cmp edx, ecx
	jne .Lea287
	cmp byte ptr [rax + 225], 0
	je .Lea287
	cmp byte ptr [rax + 228], 0
	jne .Lea287
	jmp .Lea37d
.Lea356:
	or edx, ecx
	jne .Lea375
	cmp byte ptr [rax + 225], 0
	je .Lea375
	cmp dword ptr [rax + 200], 0
	je .Lea375
	mov byte ptr [rax + 228], 1
	jmp .Lea37d
.Lea375:
	or ecx, ebx
	je .Lea287
.Lea37d:
	mov eax, r14d
	shr r14d, 5
	lea rdi, [rbp - 40]
	and eax, 131071
	and r14d, 134086656
	or r14d, eax
	mov eax, GAME_CODE_5129C90
	mov dword ptr [rdi], r14d
	and dword ptr [rdi + 4], 0
	call rax
	jmp .Lea287
	.size finish_vehicle_streaming, . - finish_vehicle_streaming
.endif

// Rejects a prepared vehicle that is damaged or wet.
.ifndef FROM_C_is_prepared_vehicle_clean
	.section .text.is_prepared_vehicle_clean,"ax",@progbits
	.globl is_prepared_vehicle_clean
	.type is_prepared_vehicle_clean,@function
is_prepared_vehicle_clean:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov ebx, dword ptr [rdi + 156]
	mov eax, GAME_CODE_4029D0
	mov edi, ebx
	call rax
	mov r14, rax
	mov eax, GAME_CODE_5725E0
	mov edi, ebx
	call rax
	mov rdi, r14
	mov rbx, rax
	call is_valid_pointer
	test eax, eax
	je .Lea3ed
	mov r15d, 1535
	and r15d, dword ptr [r14 + 3956]
	jmp .Lea3f3
.Lea3ed:
	mov r15d, 65535
.Lea3f3:
	mov rdi, rbx
	call is_valid_pointer
	test eax, eax
	je .Lea406
	vmovss xmm0, dword ptr [rbx + 68]
	jmp .Lea40a
.Lea406:
	vxorps xmm0, xmm0, xmm0
.Lea40a:
	test r15d, r15d
	jne .Lea422
	vmovss xmm1, dword ptr [rip + int_240138]
	vucomiss xmm1, xmm0
	jb .Lea422
	push 1
	pop rbx
	jmp .Lea441
.Lea422:
	vmulss xmm0, xmm0, dword ptr [rip + int_240a00]
	mov esi, r15d
	lea rdi, [rip + aVehPrepareReje]
	xor eax, eax
	xor ebx, ebx
	vcvttss2si edx, xmm0
	call write_log_line
.Lea441:
	mov eax, ebx
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size is_prepared_vehicle_clean, . - is_prepared_vehicle_clean
.endif

// Rejects a prepared vehicle that has someone in a seat.
.ifndef FROM_C_are_prepared_seats_empty
	.section .text.are_prepared_seats_empty,"ax",@progbits
	.globl are_prepared_seats_empty
	.type are_prepared_seats_empty,@function
are_prepared_seats_empty:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov r15, rdi
	call get_vehicle_seat_count
	mov ebx, eax
	cmp eax, 16
	push 16
	pop r12
	cmovb r12d, eax
	xor r14d, r14d
.Lea471:
	cmp r12d, r14d
	je .Lea49e
	mov rdi, r15
	mov esi, r14d
	call get_vehicle_seat_occupant
	cmp eax, 131071
	jne .Lea48d
	inc r14d
	jmp .Lea471
.Lea48d:
	lea rdi, [rip + aVehPrepareOccu]
	mov esi, r14d
	xor eax, eax
	call write_log_line
.Lea49e:
	cmp r14d, ebx
	setae al
	cmp r14d, 16
	setae cl
	or cl, al
	movzx eax, cl
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size are_prepared_seats_empty, . - are_prepared_seats_empty
.endif

// Asks whether a vehicle has finished changing its look.
.ifndef FROM_C_is_vehicle_look_idle
	.section .text.is_vehicle_look_idle,"ax",@progbits
	.globl is_vehicle_look_idle
	.type is_vehicle_look_idle,@function
is_vehicle_look_idle:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	call get_entity_from_handle
	mov rdi, rax
	call is_entity_vehicle
	test eax, eax
	je .Lea4f0
	push 2
	pop rdx
	mov edi, NATIVE_IS_VEHICLE_READY_FOR_USE
	mov rsi, rbx
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	and eax, 1
	jmp .Lea4f2
.Lea4f0:
	xor eax, eax
.Lea4f2:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size is_vehicle_look_idle, . - is_vehicle_look_idle
.endif

// Clears a handle from a list of eight tracked vehicles.
.ifndef FROM_C_forget_tracked_vehicle
	.section .text.forget_tracked_vehicle,"ax",@progbits
	.globl forget_tracked_vehicle
	.type forget_tracked_vehicle,@function
forget_tracked_vehicle:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov rbx, rdi
	xor r14d, r14d
	lea r15, [rip + tracked_plate_vehicles]
.Lea510:
	cmp r14, 256
	je .Lea539
	lea rdi, [r15 + r14]
	mov rsi, rbx
	call is_same_handle
	test eax, eax
	je .Lea533
	vxorps xmm0, xmm0, xmm0
	vmovaps xmmword ptr [r14 + r15], xmm0
.Lea533:
	add r14, 32
	jmp .Lea510
.Lea539:
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size forget_tracked_vehicle, . - forget_tracked_vehicle
.endif

// Fits the chosen upgrade parts to a vehicle.
.ifndef FROM_C_apply_full_customization
	.section .text.apply_full_customization,"ax",@progbits
	.globl apply_full_customization
	.type apply_full_customization,@function
apply_full_customization:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov rbx, rdi
	call get_entity_from_handle
	mov rdi, rax
	mov r14, rax
	call is_entity_vehicle
	xor r15d, r15d
	test eax, eax
	je .Lea66c
	mov edi, dword ptr [r14 + 156]
	mov eax, GAME_CODE_A9CB50
	call rax
	test rax, rax
	je .Lea66c
	mov rdi, qword ptr [rax + 776]
	mov r14, rax
	call is_valid_pointer
	test eax, eax
	je .Lea66c
	mov eax, 4294966272
	add eax, dword ptr [r14 + 772]
	cmp eax, 4294966273
	jb .Lea66c
	mov rdi, r14
	mov esi, 970318419
	call find_vehicle_part_of_slot
	xor r15d, r15d
	mov ecx, 0
	test rax, rax
	je .Lea5d2
	mov ecx, dword ptr [rax + 28]
.Lea5d2:
	mov dword ptr [rip + spawned_vehicle_setup_state], ecx
	lea r12, [rip + vehicle_spawn_data_268240]
	xor r13d, r13d
	vmovups xmm0, xmmword ptr [rbx]
	vmovaps xmmword ptr [rip + spawned_vehicle_handle], xmm0
	mov eax, dword ptr [rip + menu_frame_counter]
	mov dword ptr [rip + data_2deaa4], eax
.Lea5fa:
	cmp r13, 148
	je .Lea61c
	mov edx, dword ptr [r13 + r12]
	mov rdi, rbx
	mov rsi, r14
	call fit_vehicle_part
	add r15d, eax
	add r13, 4
	jmp .Lea5fa
.Lea61c:
	xor r12d, r12d
	lea r13, [rip + data_2682e0]
.Lea626:
	cmp r12, 3
	je .Lea644
	mov edx, dword ptr [r13 + 4*r12 + 12]
	mov rdi, rbx
	mov rsi, r14
	call fit_vehicle_part
	add r15d, eax
	inc r12
	jmp .Lea626
.Lea644:
	mov rdi, rbx
	call queue_plate_for_vehicle
	lea rax, [rip + vehicle_upgrade_context]
	lea rdi, [rip + aVehCustomizedU]
	mov dword ptr [rax + 4], r15d
	mov esi, dword ptr [rax + 4]
	xor eax, eax
	call write_log_line
	push 1
	pop r15
.Lea66c:
	mov eax, r15d
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size apply_full_customization, . - apply_full_customization
.endif

// Checks that loading and, if asked, the upgrades are complete.
.ifndef FROM_C_is_prepared_vehicle_ready
	.section .text.is_prepared_vehicle_ready,"ax",@progbits
	.globl is_prepared_vehicle_ready
	.type is_prepared_vehicle_ready,@function
is_prepared_vehicle_ready:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov r14d, esi
	mov rbx, rdi
	call get_vehicle_load_stage
	mov ecx, eax
	xor eax, eax
	cmp ecx, 3
	jne .Lea6c5
	test r14d, r14d
	je .Lea6c2
	mov rdi, rbx
	call get_entity_from_handle
	mov rdi, rax
	mov esi, 4256499915
	call get_vehicle_part_value
	mov ecx, eax
	xor eax, eax
	cmp ecx, 3379191976
	sete al
	jmp .Lea6c5
.Lea6c2:
	push 1
	pop rax
.Lea6c5:
	pop rbx
	pop r14
	pop rbp
	ret
	.size is_prepared_vehicle_ready, . - is_prepared_vehicle_ready
.endif

// Unsure: tells whether a spawn flag is set.
.ifndef FROM_C_is_vehicle_spawn_pending
	.section .text.is_vehicle_spawn_pending,"ax",@progbits
	.globl is_vehicle_spawn_pending
	.type is_vehicle_spawn_pending,@function
is_vehicle_spawn_pending:
	xor eax, eax
	cmp dword ptr [rip + is_garage_spawn_pending], 0
	setne al
	ret
	.size is_vehicle_spawn_pending, . - is_vehicle_spawn_pending
.endif

// Returns the model hash shown on a row of the vehicle lists.
.ifndef FROM_C_get_vehicle_hash_for_row
	.section .text.get_vehicle_hash_for_row,"ax",@progbits
	.globl get_vehicle_hash_for_row
	.type get_vehicle_hash_for_row,@function
get_vehicle_hash_for_row:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 24
	mov edx, dword ptr [rip + menu_page_number]
	mov ecx, dword ptr [rip + selected_vehicle_category]
	cmp dword ptr [rip + is_menu_open], 0
	je .Lea707
	cmp dword ptr [rip + is_game_input_blocked], 0
	jne .Lea707
	cmp dword ptr [rip + integrity_block_frame], 0
	je .Lea710
.Lea707:
	xor eax, eax
.Lea709:
	add rsp, 24
	pop rbx
	pop rbp
	ret
.Lea710:
	mov esi, dword ptr [rip + game_blocking_state_flags]
	xor eax, eax
	test edi, edi
	js .Lea709
	test esi, esi
	jne .Lea709
	cmp edx, 39
	sete al
	cmp ecx, 24
	setb sil
	and sil, al
	cmp sil, 1
	jne .Lea75a
	imul rdx, rcx, 12
	lea rax, [rip + data_267d60]
	mov esi, edi
	movzx r8d, word ptr [rdx + rax + 2]
	sub esi, r8d
	jae .Lea772
	add rax, rdx
	movzx eax, word ptr [rax]
	add edi, eax
	mov ebx, edi
	jmp .Lea782
.Lea75a:
	cmp edx, 113
	setne al
	test edi, edi
	sete cl
	or cl, al
	jne .Lea7a4
	dec edi
	call get_favourite_vehicle_index
	jmp .Lea780
.Lea772:
	mov edi, ecx
	call find_nth_vehicle_in_category
	mov edi, eax
	call find_vehicle_index_for_category_entry
.Lea780:
	mov ebx, eax
.Lea782:
	cmp ebx, 326
	ja .Lea707
	mov eax, ebx
	lea rcx, [rip + data_2668f0]
	shl rax, 4
	mov rax, qword ptr [rax + rcx]
	jmp .Lea709
.Lea7a4:
	cmp edx, 125
	jne .Lea707
	mov eax, dword ptr [rip + vehicle_list_range]
	mov ecx, eax
	shr ecx, 16
	push -1
	pop rbx
	cmp edi, ecx
	jae .Lea782
	movzx eax, ax
	lea rsi, [rbp - 20]
	xor edx, edx
	add eax, edi
	mov edi, eax
	call read_list_entry_row
	test eax, eax
	je .Lea782
	cmp dword ptr [rbp - 16], 1
	movzx eax, word ptr [rbp - 20]
	sbb ecx, ecx
	or ecx, eax
	cmp eax, 327
	cmovb ebx, ecx
	jmp .Lea782
	.size get_vehicle_hash_for_row, . - get_vehicle_hash_for_row
.endif

// Finds the vehicle table index of a list entry.
.ifndef FROM_C_find_vehicle_index_for_category_entry
	.section .text.find_vehicle_index_for_category_entry,"ax",@progbits
	.globl find_vehicle_index_for_category_entry
	.type find_vehicle_index_for_category_entry,@function
find_vehicle_index_for_category_entry:
	push -1
	pop rax
	test edi, edi
	js .Lea825
	mov ecx, edi
	lea rdx, [rip + data_267e80]
	lea rsi, [rip + data_2668f0]
	imul rcx, rcx, 48
	mov rdx, qword ptr [rcx + rdx]
	xor ecx, ecx
.Lea80c:
	cmp rcx, 327
	je .Lea825
	cmp qword ptr [rsi], rdx
	je .Lea823
	inc rcx
	add rsi, 16
	jmp .Lea80c
.Lea823:
	mov eax, ecx
.Lea825:
	ret
	.size find_vehicle_index_for_category_entry, . - find_vehicle_index_for_category_entry
.endif

// Returns the position of the nth vehicle of a category.
.ifndef FROM_C_find_nth_vehicle_in_category
	.section .text.find_nth_vehicle_in_category,"ax",@progbits
	.globl find_nth_vehicle_in_category
	.type find_nth_vehicle_in_category,@function
find_nth_vehicle_in_category:
	push r14
	push rbx
	xor eax, eax
	mov ecx, 14
	mov edx, 16
	lea r8, [rip + jpt_EA85F]
	mov r9d, 13
	mov r10d, 17
	mov r11d, 19
.Lea84e:
	lea ebx, [rax - 8]
	cmp ebx, 8
	ja .Lea871
	movsxd r14, dword ptr [r8 + 4*rbx]
	mov ebx, ecx
	add r14, r8
	jmp r14
	mov ebx, r9d
	jmp .Lea873
	mov ebx, r11d
	jmp .Lea873
	mov ebx, r10d
	jmp .Lea873
.Lea871:
	mov ebx, edx
.Lea873:
	cmp ebx, edi
	jne .Lea87c
	sub esi, 1
	jb .Lea885
.Lea87c:
	inc eax
	jmp .Lea84e
	mov eax, 4294967295
.Lea885:
	pop rbx
	pop r14
	ret
	.size find_nth_vehicle_in_category, . - find_nth_vehicle_in_category
.endif

// Returns the vehicle table index of the nth saved vehicle.
.ifndef FROM_C_get_favourite_vehicle_index
	.section .text.get_favourite_vehicle_index,"ax",@progbits
	.globl get_favourite_vehicle_index
	.type get_favourite_vehicle_index,@function
get_favourite_vehicle_index:
	push rbp
	mov rbp, rsp
	mov esi, edi
	push 1
	pop rdi
	call find_nth_saved_item
	test eax, eax
	js .Lea8b6
	mov rcx, qword ptr [rip + favorite_vehicle_list]
	mov eax, eax
	shl rax, 5
	mov edi, dword ptr [rcx + rax + 16]
	mov esi, dword ptr [rcx + rax + 20]
	pop rbp
	.byte 0xe9,0x6b,0x00,0x00,0x00
.Lea8b6:
	push -1
	pop rax
	pop rbp
	ret
	.size get_favourite_vehicle_index, . - get_favourite_vehicle_index
.endif

// Looks up a vehicle hash in the table with a small cache.
.ifndef FROM_C_find_vehicle_index_by_hash
	.section .text.find_vehicle_index_by_hash,"ax",@progbits
	.globl find_vehicle_index_by_hash
	.type find_vehicle_index_by_hash,@function
find_vehicle_index_by_hash:
	mov ecx, edi
	and edi, 63
	lea rdx, [rip + vehicle_index_cache]
	shl rsi, 32
	movzx eax, word ptr [rdx + 2*rdi]
	or rcx, rsi
	lea rsi, [rip + data_2668f0]
	mov r8d, eax
	shl r8d, 4
	cmp qword ptr [r8 + rsi], rcx
	je .Lea971
	xor r8d, r8d
	push -1
	pop rax
.Lea952:
	cmp r8, 327
	je .Lea971
	cmp qword ptr [rsi], rcx
	je .Lea969
	inc r8
	add rsi, 16
	jmp .Lea952
.Lea969:
	mov eax, r8d
	mov word ptr [rdx + 2*rdi], r8w
.Lea971:
	ret
	.size find_vehicle_index_by_hash, . - find_vehicle_index_by_hash
.endif

// Returns how far a vehicle's loading has come, 0 to 3.
.ifndef FROM_C_get_vehicle_load_stage
	.section .text.get_vehicle_load_stage,"ax",@progbits
	.globl get_vehicle_load_stage
	.type get_vehicle_load_stage,@function
get_vehicle_load_stage:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov rbx, rdi
	call is_vehicle_look_idle
	test eax, eax
	je .Leb0e1
	mov rdi, rbx
	call get_entity_from_handle
	mov rbx, rax
	push 30
	pop rsi
	mov rdi, rax
	call get_entity_extension
	mov edi, dword ptr [rbx + 156]
	mov r14, rax
	call get_vehicle_stream_record
	mov rdi, r14
	mov rbx, rax
	call is_valid_pointer
	mov ecx, eax
	push 1
	pop rax
	test ecx, ecx
	je .Leb0e3
	cmp byte ptr [r14 + 1276], 0
	sete cl
	test rbx, rbx
	setne dl
	and dl, cl
	cmp dl, 1
	jne .Leb0e3
	cmp dword ptr [rbx + 12], 0
	je .Leb0e3
	cmp byte ptr [rbx + 225], 0
	je .Leb0e3
	push 2
	pop rax
	cmp dword ptr [r14 + 1196], 0
	jne .Leb0e3
	cmp dword ptr [rbx + 204], 0
	jne .Leb0e3
	xor eax, eax
	cmp dword ptr [rbx + 200], 1
	adc eax, 2
	jmp .Leb0e3
.Leb0e1:
	xor eax, eax
.Leb0e3:
	pop rbx
	pop r14
	pop rbp
	ret
	.size get_vehicle_load_stage, . - get_vehicle_load_stage
.endif

// Returns the streaming record of a vehicle.
.ifndef FROM_C_get_vehicle_stream_record
	.section .text.get_vehicle_stream_record,"ax",@progbits
	.globl get_vehicle_stream_record
	.type get_vehicle_stream_record,@function
get_vehicle_stream_record:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov eax, GAME_CODE_AA7940
	call rax
	mov rdi, rax
	mov rbx, rax
	call is_valid_pointer
	test eax, eax
	je .Leb10a
	mov rbx, qword ptr [rbx + 16]
	jmp .Leb10c
.Leb10a:
	xor ebx, ebx
.Leb10c:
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
	.size get_vehicle_stream_record, . - get_vehicle_stream_record
.endif

// Unsure: steps a counter through the 327 vehicles, twelve per call.
.ifndef FROM_C_advance_vehicle_scan_index
	.section .text.advance_vehicle_scan_index,"ax",@progbits
	.globl advance_vehicle_scan_index
	.type advance_vehicle_scan_index,@function
advance_vehicle_scan_index:
	mov rax, qword ptr [rip + long_2e2300]
	mov esi, dword ptr [rip + vehicle_spawn_int_2e22f8]
	push 12
	pop rcx
	mov edx, dword ptr [rip + vehicle_spawn_int_2e22fc]
.Lf84bf:
	sub ecx, 1
	jb .Lf84e0
	cmp esi, 327
	jb .Lf84d6
	inc edx
	xor esi, esi
	mov dword ptr [rip + vehicle_spawn_int_2e22fc], edx
.Lf84d6:
	mov edi, esi
	inc esi
	mov dil, byte ptr [rax + rdi]
	jmp .Lf84bf
.Lf84e0:
	mov dword ptr [rip + vehicle_spawn_int_2e22f8], esi
	ret
	.size advance_vehicle_scan_index, . - advance_vehicle_scan_index
.endif

// Swaps the requested model: releases the old one and requests the new one once.
.ifndef FROM_C_request_model_with_refcount
	.section .text.request_model_with_refcount,"ax",@progbits
	.globl request_model_with_refcount
	.type request_model_with_refcount,@function
request_model_with_refcount:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov r14, rsi
	cmp qword ptr [rdi], rsi
	jne .Lfd042
	xor r15d, r15d
	test r14, r14
	setne r15b
	jmp .Lfd10a
.Lfd042:
	mov rbx, rdi
	call release_script_resource
	test r14, r14
	je .Lfd09e
	mov ecx, dword ptr [rip + requested_resource_count]
	mov rsi, rcx
	shl rsi, 4
	push -16
	pop rdi
	lea rax, [rip + requested_resource_list]
.Lfd066:
	lea rdx, [rdi + 16]
	cmp rsi, rdx
	je .Lfd0a3
	cmp qword ptr [rdi + rax + 16], r14
	mov rdi, rdx
	jne .Lfd066
	vmovups xmm0, xmmword ptr [rdx + rax]
	dec ecx
	vmovups xmmword ptr [rbx], xmm0
	mov dword ptr [rip + requested_resource_count], ecx
	shl rcx, 4
	vmovaps xmm0, xmmword ptr [rcx + rax]
	vmovaps xmmword ptr [rdx + rax], xmm0
	push 1
	pop r15
	jmp .Lfd10a
.Lfd09e:
	xor r15d, r15d
	jmp .Lfd10a
.Lfd0a3:
	and qword ptr [rsp], 0
	xor r15d, r15d
	push 1
	pop r12
	mov edi, NATIVE_HAS_MODEL_LOADED
	mov esi, r12d
	mov rdx, r14
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_with_arguments
	test al, 1
	jne .Lfd107
	mov eax, GAME_CODE_2CD14D0
	call rax
	test rax, rax
	je .Lfd10a
	cmp dword ptr [rip + requested_resource_count], 10
	ja .Lfd10a
	and qword ptr [rsp], 0
	mov r13, rax
	push 2
	pop rsi
	mov edi, NATIVE_REQUEST_MODEL
	mov rdx, r14
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_with_arguments
	mov qword ptr [rbx], r14
	mov qword ptr [rbx + 8], r13
.Lfd107:
	mov r15d, r12d
.Lfd10a:
	mov eax, r15d
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size request_model_with_refcount, . - request_model_with_refcount
.endif

// Checks the player sits in the new car and then removes the old one.
.ifndef FROM_C_confirm_vehicle_swap
	.section .text.confirm_vehicle_swap,"ax",@progbits
	.globl confirm_vehicle_swap
	.type confirm_vehicle_swap,@function
confirm_vehicle_swap:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	mov rbx, rdi
	call get_entity_from_handle
	test rax, rax
	je .L154a25
	mov r12d, 131071
	and r12d, dword ptr [rax + 156]
	cmp dword ptr [rip + int_2ece30], 0
	je .L154988
	lea rdi, [rip + block_2ece18]
	call get_entity_from_handle
	vxorps xmm0, xmm0, xmm0
	lea rsi, [rbp - 80]
	mov rdi, rbx
	mov r14, rax
	vmovaps xmmword ptr [rsi + 16], xmm0
	call get_ped_vehicle
	test r14, r14
	je .L15493d
	cmp byte ptr [r14 + 48], 2
	jne .L15493d
	lea rdi, [rbp - 80]
	call get_entity_from_handle
	cmp rax, r14
	jne .L15493d
	mov rdi, r14
	xor esi, esi
	call get_vehicle_seat_occupant
	cmp eax, r12d
	jne .L15493d
	mov esi, dword ptr [rip + menu_frame_counter]
	sub esi, dword ptr [rip + int_2ece2c]
	mov edx, dword ptr [rip + menu_frame_counter]
	sub edx, dword ptr [rip + vehicle_swap_warp_at]
	lea rdi, [rip + aVehSwapSeatedI]
	xor eax, eax
	call write_log_line
	jmp .L154981
.L15493d:
	mov eax, dword ptr [rip + vehicle_swap_warp_at]
	test r14, r14
	je .L15496b
	cmp dword ptr [rip + has_pending_seat_warp], 0
	je .L15496b
	cmp qword ptr [rip + seat_warp_vehicle], r14
	jne .L15496b
	mov ecx, dword ptr [rip + menu_frame_counter]
	sub ecx, eax
	cmp ecx, 32
	jb .L154a25
.L15496b:
	mov esi, dword ptr [rip + menu_frame_counter]
	lea rdi, [rip + aVehSwapUnconfi]
	sub esi, eax
	xor eax, eax
	call write_log_line
.L154981:
	and dword ptr [rip + int_2ece30], 0
.L154988:
	mov rax, qword ptr [rip + data_2eb278]
	or rax, qword ptr [rip + previous_vehicle_handle]
	je .L154a25
	lea rdi, [rip + previous_vehicle_handle]
	call get_entity_from_handle
	test rax, rax
	je .L1549f8
	cmp byte ptr [rax + 48], 2
	mov r14, rax
	jne .L1549f8
	cmp dword ptr [rip + has_pending_seat_warp], 0
	je .L1549c8
	cmp qword ptr [rip + seat_warp_vehicle], r14
	je .L154a25
.L1549c8:
	mov rdi, r14
	call get_vehicle_seat_count
	cmp eax, 16
	push 16
	pop r13
	cmovb r13d, eax
	xor r15d, r15d
.L1549de:
	cmp r13d, r15d
	je .L1549f8
	mov rdi, r14
	mov esi, r15d
	call get_vehicle_seat_occupant
	inc r15d
	cmp eax, r12d
	jne .L1549de
	jmp .L154a25
.L1549f8:
	lea rdi, [rip + previous_vehicle_handle]
	mov rsi, rbx
	call delete_entity_by_handle_15446a
	test eax, eax
	je .L154a25
	mov esi, dword ptr [rip + menu_frame_counter]
	sub esi, dword ptr [rip + vehicle_swap_warp_at]
	lea rdi, [rip + aVehSwapRetired]
	xor eax, eax
	call write_log_line
.L154a25:
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size confirm_vehicle_swap, . - confirm_vehicle_swap
.endif

// Deletes the older spawned car and keeps the newer as previous.
.ifndef FROM_C_retire_previous_vehicle
	.section .text.retire_previous_vehicle,"ax",@progbits
	.globl retire_previous_vehicle
	.type retire_previous_vehicle,@function
retire_previous_vehicle:
	push rbp
	mov rbp, rsp
	mov rsi, rdi
	lea rdi, [rip + current_vehicle_handle]
	call delete_entity_by_handle_15446a
	test eax, eax
	jne .L154a67
	vmovaps xmm0, xmmword ptr [rip + current_vehicle_handle]
	vmovaps xmmword ptr [rip + previous_vehicle_handle], xmm0
	vxorps xmm0, xmm0, xmm0
	vmovaps xmmword ptr [rip + current_vehicle_handle], xmm0
.L154a67:
	pop rbp
	ret
	.size retire_previous_vehicle, . - retire_previous_vehicle
.endif

// Loads the model and data of the next car to spawn.
.ifndef FROM_C_prepare_vehicle_spawn
	.section .text.prepare_vehicle_spawn,"ax",@progbits
	.globl prepare_vehicle_spawn
	.type prepare_vehicle_spawn,@function
prepare_vehicle_spawn:
	cmp dword ptr [rip + data_2dea28], 0
	je .L154a73
	ret
.L154a73:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	mov rax, qword ptr [rip + long_2dea08]
	mov r14, qword ptr [rip + vehicle_history_state]
	mov r15d, edi
	cmp rax, r14
	je .L154aa4
	and qword ptr [rip + long_2dea08], 0
	xor eax, eax
.L154aa4:
	test r15d, r15d
	js .L154ad0
.L154aa9:
	call get_highlighted_vehicle_index
	mov ebx, eax
	test r15d, r15d
	js .L154b24
	cmp ebx, 327
	setae al
	cmp ebx, r15d
	setne cl
	or cl, al
	jne .L154b80
	mov eax, ebx
	jmp .L154b4c
.L154ad0:
	test r14, r14
	je .L154b80
	cmp dword ptr [rip + is_spawn_delay_over], 0
	jne .L154b80
	test rax, rax
	jne .L154b80
	cmp dword ptr [rip + int_2df77c], 0
	je .L154b80
	mov eax, dword ptr [rip + vehicle_prepare_stage]
	test eax, eax
	je .L154aa9
	mov ecx, dword ptr [rip + menu_frame_counter]
	sub ecx, eax
	cmp dword ptr [rip + is_frame_rate_high], 0
	push 6
	pop rax
	push 12
	pop rdx
	cmove edx, eax
	cmp ecx, edx
	jae .L154aa9
	jmp .L154b80
.L154b24:
	mov dword ptr [rip + is_spawn_delay_over], 1
	cmp ebx, 326
	ja .L154b80
	mov eax, ebx
	lea rdx, [rip + data_2668f0]
	mov rcx, rax
	shl rcx, 4
	cmp qword ptr [rcx + rdx], r14
	jne .L154b80
.L154b4c:
	lea ecx, [rbx - 159]
	lea edx, [rbx - 290]
	cmp ecx, 82
	setb cl
	cmp edx, 37
	setb dl
	or dl, cl
	jne .L154b80
	shl rax, 4
	lea r14, [rip + data_2668f0]
	add r14, rax
	mov r13b, byte ptr [r14 + 13]
	test r13b, -17
	je .L154b8f
.L154b80:
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L154b8f:
	call can_prepare_vehicle_now
	test eax, eax
	je .L154b80
	mov eax, dword ptr [GAME_D064B00]
	cmp eax, 89
	ja .L154b80
	mov r14, qword ptr [r14]
	test r15d, r15d
	jns .L154bca
	cmp dword ptr [rip + held_weapon_hash_seen], 0
	jne .L154bca
	mov edi, NATIVE_HAS_MODEL_LOADED
	mov rsi, r14
	call call_native_one_argument
	test eax, eax
	je .L154e19
.L154bca:
	lea rdi, [rbp - 80]
	lea rsi, [rbp - 56]
	call get_player_position
	test eax, eax
	je .L154b80
	lea rdi, [rbp - 80]
	call get_entity_speed
	xor eax, eax
	cmp dword ptr [rip + held_weapon_hash_seen], 0
	lea rcx, [rip + vehicle_spawn_data_243708]
	sete al
	vucomiss xmm0, dword ptr [rcx + 4*rax]
	ja .L154b80
	mov edi, GAME_DC27180
	call read_game_global_pointer
	test rax, rax
	je .L154c1c
	mov r15d, dword ptr [rax + 12]
	test r15d, r15d
	je .L154c1c
	mov r12, qword ptr [rax + 32]
	jmp .L154c22
.L154c1c:
	xor r15d, r15d
	xor r12d, r12d
.L154c22:
	mov rdi, r12
	call is_valid_pointer
	cmp r15d, 1024
	ja .L154b80
	test eax, eax
	je .L154b80
	vxorps xmm0, xmm0, xmm0
	vmovss xmm3, dword ptr [rbp - 48]
	vmovss xmm1, dword ptr [rip + vehicle_spawn_int_23ff38]
	vbroadcastss xmm2, dword ptr [rip + int_24005c]
	and dword ptr [rip + vehicle_spawn_probe_result], 0
	xor eax, eax
	lea rcx, [rip + vehicle_spawn_data_244860]
	mov edi, 4188
	mov rsi, r12
	vmovups ymmword ptr [rip + vehicle_spawn_query_vector_one], ymm0
	vmovups ymmword ptr [rip + vehicle_spawn_block_2ed0d0], ymm0
	vmovups ymmword ptr [rip + vehicle_spawn_block_2ed070], ymm0
	vmovups ymmword ptr [rip + vehicle_spawn_block_2ed090], ymm0
	vmovups ymmword ptr [rip + vehicle_spawn_block_2ed0b0], ymm0
	vmovups ymmword ptr [rip + vehicle_spawn_data_2ed0e0], ymm0
	vmovups ymmword ptr [rip + vehicle_spawn_query_vector_two], ymm0
	vmovups ymmword ptr [rip + vehicle_spawn_block_2ed120], ymm0
	vmovups ymmword ptr [rip + vehicle_spawn_block_2ed140], ymm0
	vmovsd xmm0, qword ptr [rbp - 56]
	mov qword ptr [rip + vehicle_spawn_query_vector_one], r14
	or dword ptr [rip + vehicle_spawn_data_2ed06c], -1
	test r13b, r13b
	sete al
	add rdi, qword ptr [rip + spawn_mod_data]
	shl r15d, 2
	mov rdx, r15
	vcmpltss xmm1, xmm1, xmm3
	vmovss dword ptr [rbp - 44], xmm3
	vmovsd qword ptr [rip + prepared_position_xy], xmm0
	vmovsd qword ptr [rip + vehicle_spawn_block_2ed070], xmm0
	vaddss xmm0, xmm3, dword ptr [rip + vehicle_spawn_int_23fd44]
	vblendvps xmm0, xmm2, xmm0, xmm1
	vaddss xmm2, xmm3, dword ptr [rip + int_2402c8]
	vsubss xmm1, xmm3, xmm0
	vcmpltss xmm1, xmm1, dword ptr [rcx + 4*rax]
	mov al, 1
	vblendvps xmm0, xmm0, xmm2, xmm1
	vmovss dword ptr [rip + vehicle_spawn_data_2ed078], xmm0
	mov byte ptr [rip + vehicle_spawn_data_2ed095], al
	vmovss dword ptr [rip + prepared_heading], xmm0
	mov byte ptr [rip + vehicle_spawn_data_2ed08a], al
	vzeroupper
.if GAME_VERSION == 1002
	.byte 0x67,0xe8,0xf0,0xb2,0xea,0xff
.else
	.byte 0x67,0xe8,0x67,0xaf,0xea,0xff
.endif
	mov qword ptr [rip + long_2dea08], r14
	lea rdi, [rip + vehicle_spawn_query_vector_one]
	lea rsi, [rip + vehicle_spawn_query_vector_two]
	lea rdx, [rip + vehicle_spawn_probe_result]
	mov eax, dword ptr [rip + menu_frame_counter]
	mov dword ptr [rip + vehicle_prepare_stage], eax
	mov eax, GAME_CODE_71DD370
	call rax
	cmp eax, -1
	je .L154b80
	cmp dword ptr [rip + vehicle_spawn_probe_result], 5
	jne .L154b80
	vmovss xmm0, dword ptr [rip + prepared_heading]
	vmovss xmm1, dword ptr [rbp - 44]
	vucomiss xmm1, xmm0
	jbe .L154dae
	mov edi, eax
	call clear_model_spawn_flag
	vmovss xmm0, dword ptr [rip + prepared_heading]
.L154dae:
	mov qword ptr [rip + prepared_vehicle_hash], r14
	mov dword ptr [rip + prepared_vehicle_index], ebx
	xor edx, edx
	lea rdi, [rip + aVehPrepareIdxD]
	mov esi, ebx
	mov eax, dword ptr [rip + menu_frame_counter]
	mov dword ptr [rip + int_2dea10], eax
	and qword ptr [rip + prepared_vehicle_created_time], 0
	and dword ptr [rip + is_prepared_vehicle_forced], 0
	cmp dword ptr [rip + is_vehicle_preparation_allowed], 0
	vsubss xmm0, xmm0, dword ptr [rbp - 44]
	vmulss xmm0, xmm0, dword ptr [rip + int_240a00]
	setne dl
	xor eax, eax
	mov dword ptr [rip + prepared_with_spawn_option], edx
	mov qword ptr [rip + data_2dea28], 1
	vcvttss2si ecx, xmm0
	call write_log_line
	jmp .L154b80
.L154e19:
	mov eax, dword ptr [rip + menu_frame_counter]
	sub eax, dword ptr [rip + int_2df778]
	xor ecx, ecx
	cmp eax, 90
	setae cl
	mov dword ptr [rip + is_spawn_delay_over], ecx
	jmp .L154b80
	.size prepare_vehicle_spawn, . - prepare_vehicle_spawn
.endif

// Keeps a short history of recent spawned vehicle handles.
.ifndef FROM_C_remember_spawned_vehicle
	.section .text.remember_spawned_vehicle,"ax",@progbits
	.globl remember_spawned_vehicle
	.type remember_spawned_vehicle,@function
remember_spawned_vehicle:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	cmp qword ptr [rip + last_spawned_vehicle], rdi
	je .L154e94
	mov rbx, rdi
	call commit_pending_history
	mov rdi, rbx
	call find_vehicle_history_index
	test eax, eax
	js .L154e9e
	mov eax, eax
	lea rdx, [rip + last_spawned_vehicle]
	lea rcx, [rip + vehicle_history_list]
	shl rax, 4
.L154e6f:
	vmovups xmm0, xmmword ptr [rax + rcx]
	vmovups xmmword ptr [rdx], xmm0
	cmp rax, 64
	je .L154e88
	lea rdx, [rcx + rax]
	add rax, 16
	jmp .L154e6f
.L154e88:
	vxorps xmm0, xmm0, xmm0
	vmovaps xmmword ptr [rip + vehicle_history_last_slot], xmm0
.L154e94:
	push 1
	pop rax
	add rsp, 8
	pop rbx
	pop rbp
	ret
.L154e9e:
	lea rdi, [rip + last_spawned_vehicle]
	mov rsi, rbx
	add rsp, 8
	pop rbx
	pop rbp
	jmp request_model_with_refcount
	.size remember_spawned_vehicle, . - remember_spawned_vehicle
.endif

// Returns 400 for certain models that must spawn in the air.
.ifndef FROM_C_get_spawn_extra_height
	.section .text.get_spawn_extra_height,"ax",@progbits
	.globl get_spawn_extra_height
	.type get_spawn_extra_height,@function
get_spawn_extra_height:
	mov eax, dword ptr [rip + vehicle_spawn_int_2ed164]
	vxorps xmm0, xmm0, xmm0
	test esi, esi
	jne .L154ece
	test eax, eax
	je .L154ece
	cmp dword ptr [rip + is_ufo_active], 0
	je .L154ecf
.L154ece:
	ret
.L154ecf:
	mov eax, 4294967055
	xor ecx, ecx
	lea rdx, [rip + data_2668f0]
.L154edd:
	cmp rcx, 5232
	je .L154ece
	cmp qword ptr [rcx + rdx], rdi
	je .L154ef4
	inc eax
	add rcx, 16
	jmp .L154edd
.L154ef4:
	vxorps xmm0, xmm0, xmm0
	cmp eax, -23
	jb .L154ece
	vmovss xmm0, dword ptr [rip + int_23ffe0]
	ret
	.size get_spawn_extra_height, . - get_spawn_extra_height
.endif

// Unsure: checks a distance under 2 for the normal spawn case.
.ifndef FROM_C_is_spawn_point_reached
	.section .text.is_spawn_point_reached,"ax",@progbits
	.globl is_spawn_point_reached
	.type is_spawn_point_reached,@function
is_spawn_point_reached:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov rax, qword ptr [rip + spawn_mod_data]
	xor ebx, ebx
	cmp dword ptr [rax + 32], 0
	je .L154f50
	mov r14, rdi
	mov rdi, qword ptr [rax + 48]
	mov esi, dword ptr [rax + 4]
	call get_spawn_extra_height
	vxorps xmm1, xmm1, xmm1
	vucomiss xmm0, xmm1
	jne .L154f50
	jp .L154f50
	mov rdi, r14
	call get_entity_speed
	vmovss xmm1, dword ptr [rip + int_2401d4]
	xor ebx, ebx
	vucomiss xmm1, xmm0
	seta bl
.L154f50:
	mov eax, ebx
	pop rbx
	pop r14
	pop rbp
	ret
	.size is_spawn_point_reached, . - is_spawn_point_reached
.endif

// Clears a byte in the game's model data for one model.
.ifndef FROM_C_clear_model_spawn_flag
	.section .text.clear_model_spawn_flag,"ax",@progbits
	.globl clear_model_spawn_flag
	.type clear_model_spawn_flag,@function
clear_model_spawn_flag:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov ebx, edi
	mov edi, GAME_D036168
	call read_game_global_pointer
	mov rdi, rax
	mov r15, rax
	call is_valid_pointer
	test eax, eax
	je .L154f96
	mov r12d, dword ptr [r15 + 12]
	test r12d, r12d
	je .L154f96
	mov r13d, dword ptr [r15 + 8]
	mov r14, qword ptr [r15 + 32]
	mov r15, qword ptr [r15]
	jmp .L154fa2
.L154f96:
	xor r14d, r14d
	xor r12d, r12d
	xor r13d, r13d
	xor r15d, r15d
.L154fa2:
	mov rdi, r15
	call is_valid_pointer
	test eax, eax
	je .L155009
	mov rdi, r14
	call is_valid_pointer
	cmp r12d, 1024
	ja .L155009
	test eax, eax
	je .L155009
	cmp r13d, 2758
	jb .L155009
	mov eax, r13d
	mov ecx, r12d
	add r15, 2757
	xor edx, edx
.L154fdb:
	cmp rcx, rdx
	je .L155009
	mov esi, dword ptr [r14 + 4*rdx]
	not esi
	test esi, 131071
	jne .L154ff7
	cmp dword ptr [r15 - 2757], ebx
	je .L154fff
.L154ff7:
	inc rdx
	add r15, rax
	jmp .L154fdb
.L154fff:
	cmp byte ptr [r15], 1
	jne .L155009
	mov byte ptr [r15], 0
.L155009:
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size clear_model_spawn_flag, . - clear_model_spawn_flag
.endif

// Commits the pending history entry and clears the current one.
.ifndef FROM_C_reset_vehicle_history
	.section .text.reset_vehicle_history,"ax",@progbits
	.globl reset_vehicle_history
	.type reset_vehicle_history,@function
reset_vehicle_history:
	push rbp
	mov rbp, rsp
	call commit_pending_history
	and qword ptr [rip + vehicle_history_state], 0
	pop rbp
	ret
	.size reset_vehicle_history, . - reset_vehicle_history
.endif

// Stores a new car in an eight-slot list and unlocks it.
.ifndef FROM_C_remember_spawned_car_keys
	.section .text.remember_spawned_car_keys,"ax",@progbits
	.globl remember_spawned_car_keys
	.type remember_spawned_car_keys,@function
remember_spawned_car_keys:
	mov eax, dword ptr [rip + vehicle_spawn_int_2ed168]
	lea rdx, [rip + spawned_car_key_handles]
	xor esi, esi
	lea ecx, [rax + 1]
	and eax, 7
	mov dword ptr [rip + vehicle_spawn_int_2ed168], ecx
	imul rax, rax, 24
	mov rcx, qword ptr [rdi]
	mov qword ptr [rax + rdx], rcx
	mov rcx, qword ptr [rdi + 8]
	mov qword ptr [rax + rdx + 8], rcx
	mov ecx, dword ptr [rip + menu_frame_counter]
	mov dword ptr [rax + rdx + 16], ecx
	mov byte ptr [rax + rdx + 20], 0
	jmp unlock_car_without_key
	.size remember_spawned_car_keys, . - remember_spawned_car_keys
.endif

// Returns the frames passed since a stored stamp.
.ifndef FROM_C_get_frames_since_stamp
	.section .text.get_frames_since_stamp,"ax",@progbits
	.globl get_frames_since_stamp
	.type get_frames_since_stamp,@function
get_frames_since_stamp:
	mov ecx, edi
	sub ecx, dword ptr [rip + data_2ed010]
	test edi, edi
	mov eax, 999
	cmovne eax, ecx
	ret
	.size get_frames_since_stamp, . - get_frames_since_stamp
.endif

// Finds a handle among five history entries.
.ifndef FROM_C_find_vehicle_history_index
	.section .text.find_vehicle_history_index,"ax",@progbits
	.globl find_vehicle_history_index
	.type find_vehicle_history_index,@function
find_vehicle_history_index:
	lea rdx, [rip + vehicle_history_list]
	xor ecx, ecx
	push -1
	pop rax
.L15508d:
	cmp rcx, 5
	je .L1550a3
	cmp qword ptr [rdx], rdi
	je .L1550a1
	inc rcx
	add rdx, 16
	jmp .L15508d
.L1550a1:
	mov eax, ecx
.L1550a3:
	ret
	.size find_vehicle_history_index, . - find_vehicle_history_index
.endif

// Shifts the history and inserts a new first entry.
.ifndef FROM_C_push_vehicle_history
	.section .text.push_vehicle_history,"ax",@progbits
	.globl push_vehicle_history
	.type push_vehicle_history,@function
push_vehicle_history:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	lea r15, [rip + vehicle_history_last_slot]
	mov r14, rdi
	mov rbx, rsi
	mov rdi, r15
	call release_script_resource
	push 3
	pop rax
	lea rcx, [rip + vehicle_history_list]
.L1550cd:
	cmp rax, -1
	je .L1550ec
	mov edx, eax
	dec rax
	shl rdx, 4
	vmovaps xmm0, xmmword ptr [rdx + rcx]
	vmovaps xmmword ptr [r15], xmm0
	add r15, -16
	jmp .L1550cd
.L1550ec:
	mov qword ptr [rip + vehicle_history_list], r14
	mov qword ptr [rip + vehicle_spawn_long_2df728], rbx
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size push_vehicle_history, . - push_vehicle_history
.endif

// Moves the pending vehicle into the history.
.ifndef FROM_C_commit_pending_history
	.section .text.commit_pending_history,"ax",@progbits
	.globl commit_pending_history
	.type commit_pending_history,@function
commit_pending_history:
	mov rdi, qword ptr [rip + last_spawned_vehicle]
	test rdi, rdi
	je .L15512e
	push rbp
	mov rbp, rsp
	mov rsi, qword ptr [rip + vehicle_spawn_data_2df718]
	call push_vehicle_history
	vxorps xmm0, xmm0, xmm0
	vmovups xmmword ptr [rip + last_spawned_vehicle], xmm0
	pop rbp
.L15512e:
	ret
	.size commit_pending_history, . - commit_pending_history
.endif

// Removes the key requirement and locks from a car.
.ifndef FROM_C_unlock_car_without_key
	.section .text.unlock_car_without_key,"ax",@progbits
	.globl unlock_car_without_key
	.type unlock_car_without_key,@function
unlock_car_without_key:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov r14d, esi
	mov rbx, rdi
	call get_entity_from_handle
	mov rdi, rax
	mov r15, rax
	call is_entity_vehicle
	test eax, eax
	je .L155184
	mov r15d, dword ptr [r15 + 156]
	mov eax, GAME_CODE_4029D0
	mov edi, r15d
	call rax
	mov r12, rax
	mov eax, GAME_CODE_68BDB0
	mov edi, r15d
	call rax
	mov r15, rax
	test r12, r12
	je .L15518d
	mov ecx, dword ptr [r12 + 3916]
	jmp .L155190
.L155184:
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
.L15518d:
	push -1
	pop rcx
.L155190:
	mov rdx, qword ptr [rbx]
	test r15, r15
	je .L1551bb
	mov r8d, dword ptr [r15 + 16]
	lea rdi, [rip + aNokeyDCarXLock]
	mov esi, r14d
	xor eax, eax
	and r8d, 536580
	call write_log_line
	and byte ptr [r15 + 18], -9
	jmp .L1551d2
.L1551bb:
	lea rdi, [rip + aNokeyDCarXLock]
	mov r8d, 4294967295
	mov esi, r14d
	xor eax, eax
	call write_log_line
.L1551d2:
	cmp dword ptr [rip + is_car_unlock_disabled], 0
	jne .L155206
	cmp dword ptr [rip + is_driving_ped_vehicle], 0
	jne .L155206
	cmp dword ptr [rip + is_passenger_ride_active], 0
	jne .L155206
	push 3
	pop rdx
	push 1
	pop rcx
	mov edi, NATIVE_SET_VEHICLE_DOORS_LOCKED
	mov rsi, rbx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
.L155206:
	push 3
	pop r14
	mov edi, NATIVE_SET_VEHICLE_NEEDS_KEYS
	mov rsi, rbx
	mov edx, r14d
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	mov edi, NATIVE_SET_VEHICLE_NEVER_UNLOCKS
	mov rsi, rbx
	mov edx, r14d
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	jmp call_native_int
	.size unlock_car_without_key, . - unlock_car_without_key
.endif

// Queues the car saved in a garage slot for spawning.
.ifndef FROM_C_request_garage_car_spawn
	.section .text.request_garage_car_spawn,"ax",@progbits
	.globl request_garage_car_spawn
	.type request_garage_car_spawn,@function
request_garage_car_spawn:
	cmp edi, 10
	jne .L15d315
	mov rax, qword ptr [rip + garage_file_io_request]
	jmp .L15d32b
.L15d315:
	movsxd rax, edi
	mov rcx, qword ptr [rip + garage_file_buffer]
	imul rax, rax, 1016
	lea rax, [rcx + rax + 16]
.L15d32b:
	mov rcx, qword ptr [rax]
	xor eax, eax
	test rcx, rcx
	je .L15d383
	cmp dword ptr [rip + is_garage_spawn_pending], 0
	jne .L15d383
	lea rax, [rip + forced_weapon_hash]
	mov qword ptr [rax], rcx
	mov dword ptr [rip + is_garage_spawn_pending], 1
	mov dword ptr [rip + garage_spawn_kind], edi
	mov eax, dword ptr [rip + menu_frame_counter]
	mov rdx, qword ptr [rip + current_vehicle_handle]
	mov rcx, qword ptr [rip + data_2e3488]
	mov dword ptr [rip + garage_spawn_request_frame], eax
	mov qword ptr [rip + long_2deae0], rdx
	mov qword ptr [rip + long_2deae8], rcx
	push 1
	pop rax
.L15d383:
	ret
	.size request_garage_car_spawn, . - request_garage_car_spawn
.endif

// Returns the index of a model in the 327 entry vehicle table, or -1.
.ifndef FROM_C_find_vehicle_table_index
	.section .text.find_vehicle_table_index,"ax",@progbits
	.globl find_vehicle_table_index
	.type find_vehicle_table_index,@function
find_vehicle_table_index:
	push -1
	pop rax
	test rdi, rdi
	je .L15d3ae
	lea rdx, [rip + data_2668f0]
	xor ecx, ecx
.L15d395:
	cmp rcx, 327
	je .L15d3ae
	cmp qword ptr [rdx], rdi
	je .L15d3ac
	inc rcx
	add rdx, 16
	jmp .L15d395
.L15d3ac:
	mov eax, ecx
.L15d3ae:
	ret
	.size find_vehicle_table_index, . - find_vehicle_table_index
.endif

// Checks an entity's model against the vehicle table.
.ifndef FROM_C_is_known_vehicle_model
	.section .text.is_known_vehicle_model,"ax",@progbits
	.globl is_known_vehicle_model
	.type is_known_vehicle_model,@function
is_known_vehicle_model:
	mov rcx, qword ptr [rdi + 32]
	xor eax, eax
	test rcx, rcx
	je .L161a28
	mov rcx, qword ptr [rcx + 96]
	test rcx, rcx
	je .L161a28
	mov edx, 4294966978
	xor eax, eax
	lea rsi, [rip + data_2668f0]
	xor edi, edi
.L161a09:
	cmp rdi, 5232
	je .L161a28
	cmp qword ptr [rdi + rsi], rcx
	je .L161a20
	inc edx
	add rdi, 16
	jmp .L161a09
.L161a20:
	xor eax, eax
	cmp edx, 9
	setb al
.L161a28:
	ret
	.size is_known_vehicle_model, . - is_known_vehicle_model
.endif

// Checks no pool entity's box covers the chosen spot.
.ifndef FROM_C_is_spawn_spot_clear
	.section .text.is_spawn_spot_clear,"ax",@progbits
	.globl is_spawn_spot_clear
	.type is_spawn_spot_clear,@function
is_spawn_spot_clear:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 72
	mov r12, rdi
	mov edi, GAME_DC27180
	mov qword ptr [rbp - 72], rdx
	mov qword ptr [rbp - 56], rsi
	call read_game_global_pointer
	mov r13, rax
	push 1
	pop rax
	test r13, r13
	je .L16406f
	mov rcx, qword ptr [r13]
	mov r15, qword ptr [r13 + 32]
	test rcx, rcx
	mov qword ptr [rbp - 64], rcx
	setne dl
	test r15, r15
	setne cl
	and cl, dl
	cmp cl, 1
	jne .L16406f
	vbroadcastss xmm0, dword ptr [rip + int_2402b4]
	vbroadcastss xmm1, dword ptr [rip + int_240984]
	mov eax, dword ptr [r13 + 12]
	mov r14d, 1024
	cmp eax, r14d
	cmovb r14d, eax
	xor ebx, ebx
	vmovaps xmmword ptr [rbp - 112], xmm0
	vmovapd xmmword ptr [rbp - 96], xmm1
.L163fd0:
	cmp r14, rbx
	je .L164068
	mov eax, dword ptr [r15 + 4*rbx]
	not eax
	test eax, 131071
	jne .L164060
	mov edi, dword ptr [r13 + 8]
	imul rdi, rbx
	add rdi, qword ptr [rbp - 64]
	cmp rdi, qword ptr [rbp - 72]
	je .L164060
	lea rsi, [rbp - 48]
	call get_entity_coords_2d
	mov rax, qword ptr [rbp - 56]
	vmovss xmm1, dword ptr [rbp - 44]
	vmovss xmm0, dword ptr [rbp - 48]
	vsubss xmm1, xmm1, dword ptr [r12 + 4]
	vsubss xmm0, xmm0, dword ptr [r12]
	vmovsd xmm2, qword ptr [rax]
	vxorps xmm3, xmm2, xmmword ptr [rbp - 112]
	vbroadcastss xmm1, xmm1
	vbroadcastss xmm0, xmm0
	vmovshdup xmm4, xmm2
	vinsertps xmm3, xmm4, xmm3, 16
	vmulps xmm1, xmm1, xmm3
	vfmadd213ps xmm0, xmm2, xmm1
	vandps xmm0, xmm0, xmmword ptr [rbp - 96]
	vpcmpeqd xmm1, xmm1, xmm1
	vcmpltps xmm0, xmm0, xmmword ptr [rip + vehicle_spawn_block_2417f0]
	vshufps xmm0, xmm0, xmm0, 80
	vtestpd xmm0, xmm1
	jb .L16406d
.L164060:
	inc rbx
	jmp .L163fd0
.L164068:
	push 1
	pop rax
	jmp .L16406f
.L16406d:
	xor eax, eax
.L16406f:
	add rsp, 72
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size is_spawn_spot_clear, . - is_spawn_spot_clear
.endif

// Returns a model's name from the table or from the game.
.ifndef FROM_C_get_vehicle_display_name
	.section .text.get_vehicle_display_name,"ax",@progbits
	.globl get_vehicle_display_name
	.type get_vehicle_display_name,@function
get_vehicle_display_name:
	push rbp
	mov rbp, rsp
	sub rsp, 16
	movabs rax, -4294967296
	mov esi, edi
	mov qword ptr [rbp - 8], rax
	push -2
	pop rcx
	lea rax, [rip + data_2668f0]
.L168fe4:
	lea rdx, [rcx + 16]
	cmp rdx, 5246
	je .L16900a
	cmp dword ptr [rcx + rax + 10], esi
	mov rcx, rdx
	jne .L168fe4
	movzx ecx, word ptr [rdx + rax]
	lea rax, [rip + data_26eb50]
	add rax, rcx
	jmp .L169015
.L16900a:
	lea rdi, [rbp - 8]
	mov eax, GAME_CODE_3D1DC90
	call rax
.L169015:
	add rsp, 16
	pop rbp
	ret
	.size get_vehicle_display_name, . - get_vehicle_display_name
.endif

// Returns a vehicle's name from the model table.
.ifndef FROM_C_get_vehicle_name_by_hash
	.section .text.get_vehicle_name_by_hash,"ax",@progbits
	.globl get_vehicle_name_by_hash
	.type get_vehicle_name_by_hash,@function
get_vehicle_name_by_hash:
	push -2
	pop rcx
	lea rax, [rip + data_2668f0]
.L1b7de9:
	lea rdx, [rcx + 16]
	cmp rdx, 5246
	je find_or_queue_cached_entry
	cmp dword ptr [rcx + rax + 10], edi
	mov rcx, rdx
	jne .L1b7de9
	movzx ecx, word ptr [rdx + rax]
	lea rax, [rip + data_26eb50]
	add rax, rcx
	ret
	.size get_vehicle_name_by_hash, . - get_vehicle_name_by_hash
.endif

// Returns the translated name of a vehicle class.
.ifndef FROM_C_get_vehicle_class_name
	.section .text.get_vehicle_class_name,"ax",@progbits
	.globl get_vehicle_class_name
	.type get_vehicle_class_name,@function
get_vehicle_class_name:
	movsxd rax, edi
	lea rcx, [rip + data_267d60]
	lea rdi, [rip + data_26eb50]
	imul rax, rax, 12
	mov eax, dword ptr [rax + rcx + 4]
	add rdi, rax
	jmp translate_text
	.size get_vehicle_class_name, . - get_vehicle_class_name
.endif

// Returns the nth available vehicle of the selected class.
.ifndef FROM_C_get_nth_class_vehicle
	.section .text.get_nth_class_vehicle,"ax",@progbits
	.globl get_nth_class_vehicle
	.type get_nth_class_vehicle,@function
get_nth_class_vehicle:
	movsxd rax, dword ptr [rip + open_vehicle_class]
	lea rdx, [rip + data_267d60]
	imul rax, rax, 12
	movzx ecx, word ptr [rax + rdx]
	movzx edx, word ptr [rax + rdx + 2]
	add rdx, rcx
	push -1
	pop rax
	lea rsi, [rip + data_2f68e0]
.L1b7e5b:
	cmp rcx, rdx
	jae .L1b7e72
	cmp byte ptr [rcx + rsi], 0
	je .L1b7e6b
	sub edi, 1
	jb .L1b7e70
.L1b7e6b:
	inc rcx
	jmp .L1b7e5b
.L1b7e70:
	mov eax, ecx
.L1b7e72:
	ret
	.size get_nth_class_vehicle, . - get_nth_class_vehicle
.endif

// Removes a personal vehicle's blip and clears its record.
.ifndef FROM_C_remove_vehicle_blip_record
	.section .text.remove_vehicle_blip_record,"ax",@progbits
	.globl remove_vehicle_blip_record
	.type remove_vehicle_blip_record,@function
remove_vehicle_blip_record:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	movsxd rax, edi
	lea rcx, [rip + personal_vehicle_blips]
	mov rbx, rsi
	imul rax, rax, 24
	lea r14, [rax + rcx + 16]
	mov r15d, dword ptr [r14]
	mov rdi, r14
	call remove_blip_if_possible
	mov ecx, eax
	lea rdi, [rip + aPvRemovedSBlip]
	mov rsi, rbx
	mov rdx, r15
	xor eax, eax
	call write_log_line
	vxorps xmm0, xmm0, xmm0
	vmovups xmmword ptr [r14 - 16], xmm0
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size remove_vehicle_blip_record, . - remove_vehicle_blip_record
.endif

// Combines a 16 byte handle into one key.
.ifndef FROM_C_make_entity_key
	.section .text.make_entity_key,"ax",@progbits
	.globl make_entity_key
	.type make_entity_key,@function
make_entity_key:
	test rsi, rsi
	je .L1be62c
	imul rax, qword ptr [rdi], 31
	add rax, qword ptr [rdi + 8]
	ret
.L1be62c:
	xor eax, eax
	ret
	.size make_entity_key, . - make_entity_key
.endif

// Checks a vehicle against a model and the tracked records.
.ifndef FROM_C_is_tracked_personal_vehicle
	.section .text.is_tracked_personal_vehicle,"ax",@progbits
	.globl is_tracked_personal_vehicle
	.type is_tracked_personal_vehicle,@function
is_tracked_personal_vehicle:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	push 3
	pop rdx
	mov edi, NATIVE_GET_BLIP_FROM_ENTITY
	mov ecx, 3576200908
	mov rsi, rbx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	mov rcx, rax
	xor eax, eax
	test rcx, rcx
	setne al
	push 16
	pop rcx
	lea rdx, [rip + personal_vehicle_blips]
.L1be6c2:
	cmp rcx, 208
	je .L1be6f2
	cmp dword ptr [rcx + rdx], 0
	je .L1be6ec
	mov rsi, qword ptr [rcx + rdx - 16]
	cmp rsi, qword ptr [rbx]
	jne .L1be6ec
	mov rsi, qword ptr [rcx + rdx - 8]
	xor edi, edi
	cmp rsi, qword ptr [rbx + 8]
	sete dil
	or eax, edi
.L1be6ec:
	add rcx, 24
	jmp .L1be6c2
.L1be6f2:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size is_tracked_personal_vehicle, . - is_tracked_personal_vehicle
.endif

// Returns the chosen garage slot from a setting.
.ifndef FROM_C_get_selected_garage_slot
	.section .text.get_selected_garage_slot,"ax",@progbits
	.globl get_selected_garage_slot
	.type get_selected_garage_slot,@function
get_selected_garage_slot:
	mov ecx, dword ptr [rip + vehicle_spawn_int_2cb8bc]
	xor eax, eax
	lea edx, [rcx - 1]
	add ecx, -2
	cmp ecx, 9
	cmovb eax, edx
	ret
	.size get_selected_garage_slot, . - get_selected_garage_slot
.endif

// Stores the garage status message and redraws.
.ifndef FROM_C_set_garage_status_text
	.section .text.set_garage_status_text,"ax",@progbits
	.globl set_garage_status_text
	.type set_garage_status_text,@function
set_garage_status_text:
	push rbp
	mov rbp, rsp
	mov rdx, rdi
	lea rdi, [rip + vehicle_spawn_data_2f6540]
	lea rsi, [rip + log_flush_requested]
	call copy_utf8_string
	inc dword ptr [rip + garage_list_revision]
	inc dword ptr [rip + game_native_call_count]
	pop rbp
	ret
	.size set_garage_status_text, . - set_garage_status_text
.endif

// Adds and removes recipes until a vehicle matches the saved parts.
.ifndef FROM_C_apply_saved_vehicle_parts
	.section .text.apply_saved_vehicle_parts,"ax",@progbits
	.globl apply_saved_vehicle_parts
	.type apply_saved_vehicle_parts,@function
apply_saved_vehicle_parts:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 1144
	mov rbx, rdi
	mov edi, dword ptr [rsi + 156]
	mov eax, GAME_CODE_A9CB50
	mov dword ptr [rbp - 68], r9d
	mov dword ptr [rbp - 48], r8d
	mov qword ptr [rbp - 96], rcx
	mov dword ptr [rbp - 44], edx
	mov qword ptr [rbp - 64], rsi
	call rax
	mov qword ptr [rbp - 80], rax
	test rax, rax
	je .L1bf5bc
	mov r13, qword ptr [rax + 776]
	jmp .L1bf5bf
.L1bf5bc:
	xor r13d, r13d
.L1bf5bf:
	vmovups xmm0, xmmword ptr [rbx]
	mov rdi, r13
	vmovaps xmmword ptr [rbp - 144], xmm0
	and qword ptr [rbp - 128], 0
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [rbp - 176], ymm0
	vzeroupper
	call is_valid_pointer
	cmp dword ptr [rbp - 48], 0
	je .L1bf8fd
	test eax, eax
	je .L1bf8fd
	xor ecx, ecx
	cmp dword ptr [rbp - 44], 10
	mov edx, dword ptr [rbp - 48]
	mov eax, 250
	sete cl
	cmp edx, eax
	cmovb eax, edx
	xor ebx, ebx
	mov qword ptr [rbp - 104], rax
	mov eax, ecx
	push 1
	pop r14
.L1bf61b:
	test eax, eax
	je .L1bf647
	cmp rbx, qword ptr [rbp - 104]
	jae .L1bf647
	mov rax, qword ptr [rbp - 96]
	cmp dword ptr [rax + 4*rbx], 4276940801
	mov eax, r14d
	jne .L1bf642
	mov edi, 4276940801
	call is_missing_custom_part
	xor eax, 1
.L1bf642:
	inc rbx
	jmp .L1bf61b
.L1bf647:
	mov dword ptr [rbp - 72], eax
	mov rax, qword ptr [rbp - 104]
	xor ebx, ebx
	xor r15d, r15d
	mov qword ptr [rbp - 112], 0
	mov qword ptr [rbp - 88], 0
	lea rax, [4*rax]
	mov qword ptr [rbp - 56], rax
.L1bf66f:
	cmp qword ptr [rbp - 56], rbx
	je .L1bf71d
	mov rax, qword ptr [rbp - 96]
	mov edi, dword ptr [rax + rbx]
	call find_vehicle_model_info
	test rax, rax
	je .L1bf6c2
	cmp byte ptr [rax + 25], 1
	jne .L1bf6c2
	mov rdi, rax
	call get_model_info_type_hash
	lea r14, [rbp + rbx - 1184]
	mov dword ptr [r14], eax
	cmp eax, 2354512418
	je .L1bf6e3
	mov r12d, eax
	cmp eax, 2787289408
	je .L1bf6e3
	mov rax, qword ptr [rbp - 88]
	lea r14, [rbp + 4*rax - 1184]
	jmp .L1bf6d1
.L1bf6c2:
	lea r14, [rbp + rbx - 1184]
	xor r12d, r12d
	and dword ptr [r14], 0
.L1bf6d1:
	cmp dword ptr [rbp - 72], 0
	je .L1bf6ea
	mov edi, r12d
	call is_model_saveable
	test eax, eax
	jne .L1bf6ea
.L1bf6e3:
	and dword ptr [r14], 0
	xor r12d, r12d
.L1bf6ea:
	mov rdi, qword ptr [rbp - 64]
	mov esi, r12d
	call is_protagonist_model_vehicle
	test eax, eax
	je .L1bf708
	and dword ptr [r14], 0
	xor r12d, r12d
	push 1
	pop rax
	mov qword ptr [rbp - 112], rax
.L1bf708:
	cmp r12d, 1
	sbb r15d, -1
	inc qword ptr [rbp - 88]
	add rbx, 4
	jmp .L1bf66f
.L1bf71d:
	cmp dword ptr [rbp - 68], 1
	jne .L1bf743
	cmp dword ptr [rbp - 44], 10
	je .L1bf743
	cmp dword ptr [rbp - 112], 0
	je .L1bf743
	lea rdi, [rip + aNoNitrousOrKer]
	call translate_text
	mov rdi, rax
	call set_game_text_translated
.L1bf743:
	test r15d, r15d
	je .L1bf8fd
	mov rax, qword ptr [rbp - 80]
	mov r12d, dword ptr [rbp - 48]
	xor ebx, ebx
	mov qword ptr [rbp - 56], 0
	mov r15d, dword ptr [rax + 772]
.L1bf765:
	cmp r15d, 1023
	ja .L1bf81a
	cmp rbx, r15
	jae .L1bf81a
	mov r14, qword ptr [r13 + 8*rbx]
	mov rdi, r14
	call is_valid_pointer
	test eax, eax
	je .L1bf796
	mov rdi, r14
	call get_model_info_type_hash
	jmp .L1bf798
.L1bf796:
	xor eax, eax
.L1bf798:
	xor ecx, ecx
	xor edx, edx
.L1bf79c:
	test dl, 1
	jne .L1bf7be
	cmp rcx, r12
	jae .L1bf7be
	cmp rcx, 250
	jae .L1bf7be
	cmp dword ptr [rbp + 4*rcx - 1184], eax
	sete dl
	inc rcx
	jmp .L1bf79c
.L1bf7be:
	test dl, 1
	je .L1bf7c8
.L1bf7c3:
	inc rbx
	jmp .L1bf765
.L1bf7c8:
	cmp eax, 2354512418
	je .L1bf7c3
	cmp eax, 2787289408
	je .L1bf7c3
	test eax, eax
	je .L1bf7c3
	cmp dword ptr [rbp - 72], 0
	je .L1bf7eb
	mov edi, eax
	call is_model_saveable
	test eax, eax
	je .L1bf7c3
.L1bf7eb:
	mov eax, dword ptr [r14 + 28]
	mov edi, NATIVE_REMOVE_MOD_ITEM_FROM_VEHICLE
	lea rsi, [rbp - 144]
	mov qword ptr [rbp - 128], rax
	push 3
	pop rdx
	lea rcx, [rbp - 176]
	call call_native_guarded
	mov rax, qword ptr [rbp - 56]
	inc eax
	mov qword ptr [rbp - 56], rax
	jmp .L1bf7c3
.L1bf81a:
	mov r15, qword ptr [rbp - 80]
	xor r14d, r14d
	mov qword ptr [rbp - 64], 0
.L1bf829:
	cmp r14, qword ptr [rbp - 104]
	je .L1bf8df
	mov eax, dword ptr [rbp + 4*r14 - 1184]
	test eax, eax
	je .L1bf8d7
	mov r15d, dword ptr [r15 + 772]
	mov dword ptr [rbp - 88], eax
	xor eax, eax
	xor ebx, ebx
.L1bf851:
	cmp r15d, 1023
	ja .L1bf88f
	cmp rbx, r15
	jae .L1bf88f
	test eax, eax
	jne .L1bf88f
	mov r12, qword ptr [r13 + 8*rbx]
	mov rdi, r12
	call is_valid_pointer
	test eax, eax
	je .L1bf888
	mov rdx, qword ptr [rbp - 96]
	mov ecx, dword ptr [r12 + 28]
	xor eax, eax
	cmp ecx, dword ptr [rdx + 4*r14]
	sete al
	jmp .L1bf88a
.L1bf888:
	xor eax, eax
.L1bf88a:
	inc rbx
	jmp .L1bf851
.L1bf88f:
	cmp dword ptr [rbp - 88], 2354512418
	je .L1bf8d3
	mov r15, qword ptr [rbp - 80]
	test eax, eax
	jne .L1bf8d7
	mov rax, qword ptr [rbp - 96]
	mov edi, NATIVE_ADD_MOD_ITEM_TO_VEHICLE
	lea rsi, [rbp - 144]
	mov eax, dword ptr [rax + 4*r14]
	mov qword ptr [rbp - 128], rax
	push 3
	pop rdx
	lea rcx, [rbp - 176]
	call call_native_guarded
	mov rax, qword ptr [rbp - 64]
	inc eax
	mov qword ptr [rbp - 64], rax
	jmp .L1bf8d7
.L1bf8d3:
	mov r15, qword ptr [rbp - 80]
.L1bf8d7:
	inc r14
	jmp .L1bf829
.L1bf8df:
	mov esi, dword ptr [rbp - 44]
	mov edx, dword ptr [rbp - 68]
	lea rdi, [rip + aGarageSlotDTry]
	xor eax, eax
	mov rcx, qword ptr [rbp - 64]
	mov r8, qword ptr [rbp - 56]
	inc esi
	call write_log_line
.L1bf8fd:
	add rsp, 1144
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size apply_saved_vehicle_parts, . - apply_saved_vehicle_parts
.endif

// Applies saved paint and dirt values to a spawned vehicle.
.ifndef FROM_C_apply_saved_vehicle_look
	.section .text.apply_saved_vehicle_look,"ax",@progbits
	.globl apply_saved_vehicle_look
	.type apply_saved_vehicle_look,@function
apply_saved_vehicle_look:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 56
	mov r15, qword ptr [rip + vehicle_shared_state]
	mov r13d, ecx
	mov r12d, edx
	mov qword ptr [rbp - 80], rsi
	mov r14, rdi
	call find_model_record
	mov qword ptr [rbp - 64], r14
	test rax, rax
	jne .L1bf9d2
	mov ecx, dword ptr [r15 + 3180]
	cmp rcx, 74
	jae .L1bf966
	lea eax, [rcx + 1]
	mov dword ptr [r15 + 3180], eax
	imul rax, rcx, 40
	add rax, r15
	jmp .L1bf9d2
.L1bf966:
	xor r14d, r14d
	mov rbx, r15
.L1bf96c:
	mov rsi, qword ptr [r15 + 2960]
	mov eax, ecx
	cmp r14, rax
	jae .L1bf9a2
	mov rdi, rbx
	cmp rbx, rsi
	je .L1bf996
	call get_entity_from_handle
	test rax, rax
	je .L1bf9cb
	mov ecx, dword ptr [r15 + 3180]
	mov rdi, rbx
.L1bf996:
	add rdi, 40
	inc r14
	mov rbx, rdi
	jmp .L1bf96c
.L1bf9a2:
	mov edi, dword ptr [r15 + 3184]
.L1bf9a9:
	mov eax, edi
	xor edx, edx
	lea edi, [rax + 1]
	div ecx
	imul rax, rdx, 40
	add rax, r15
	cmp rax, rsi
	je .L1bf9a9
	mov r14, qword ptr [rbp - 64]
	mov dword ptr [r15 + 3184], edi
	jmp .L1bf9d2
.L1bf9cb:
	mov r14, qword ptr [rbp - 64]
	mov rax, rbx
.L1bf9d2:
	mov rcx, qword ptr [r14]
	xor edx, edx
	cmp r13d, 11
	cmovae r13d, edx
	xor r15d, r15d
	mov qword ptr [rax], rcx
	mov rcx, qword ptr [r14 + 8]
	xor r14d, r14d
	mov qword ptr [rax + 8], rcx
	mov ecx, dword ptr [rip + menu_frame_counter]
	mov dword ptr [rax + 16], ecx
	mov ecx, 0
	mov byte ptr [rax + 21], r13b
	mov byte ptr [rax + 20], -1
	mov word ptr [rax + 22], 127
	mov qword ptr [rbp - 72], rcx
	mov qword ptr [rbp - 56], rax
	mov eax, r12d
	mov qword ptr [rbp - 88], rax
	mov dword ptr [rbp - 44], 0
.L1bfa22:
	cmp qword ptr [rbp - 88], r15
	je .L1bfacb
	mov rax, qword ptr [rbp - 80]
	mov r12d, dword ptr [rax + 4*r15]
	mov edi, r12d
	call is_missing_part_code
	test eax, eax
	je .L1bfa7b
	mov eax, 1036
	bextr r13d, r12d, eax
	add r13d, -9
	push 1
	pop rax
	mov ecx, dword ptr [rbp - 44]
	shlx ebx, eax, r13d
	and ebx, ecx
	bts ecx, r13d
	or ebx, r14d
	mov dword ptr [rbp - 44], ecx
	cmp r13d, 4
	jne .L1bfa80
	and r12d, 4095
	mov eax, r12d
	mov qword ptr [rbp - 72], rax
	jmp .L1bfac0
.L1bfa7b:
	mov ebx, r14d
	jmp .L1bfac0
.L1bfa80:
	mov eax, 1542
	bextr edi, r12d, eax
	and r12d, 63
	cmp edi, 37
	setae al
	cmp r12d, 37
	setae cl
	or cl, al
	movzx eax, cl
	or ebx, eax
	call decode_plate_character
	mov r14, qword ptr [rbp - 56]
	add r13d, r13d
	mov edi, r12d
	mov byte ptr [r14 + r13 + 24], al
	call decode_plate_character
	mov byte ptr [r14 + r13 + 25], al
.L1bfac0:
	inc r15
	mov r14d, ebx
	jmp .L1bfa22
.L1bfacb:
	mov edi, dword ptr [rbp - 44]
	test dil, 16
	je .L1bfb10
	mov eax, r14d
	and eax, 16
	jne .L1bfb10
	mov rax, qword ptr [rbp - 72]
	and eax, 15
	cmp eax, 11
	ja .L1bfb10
	mov rdx, qword ptr [rbp - 72]
	mov ecx, edx
	shr ecx, 4
	cmp edx, 1616
	setae dl
	cmp ecx, 127
	setne sil
	test dl, sil
	jne .L1bfb10
	mov rdx, qword ptr [rbp - 56]
	mov byte ptr [rdx + 20], al
	mov byte ptr [rdx + 22], cl
.L1bfb10:
	not edi
	test dil, 15
	jne .L1bfb2a
	and r14d, 15
	jne .L1bfb2a
	mov rax, qword ptr [rbp - 56]
	mov byte ptr [rax + 32], 0
	mov byte ptr [rax + 23], 1
.L1bfb2a:
	mov rax, qword ptr [rbp - 56]
	mov al, byte ptr [rax + 22]
	cmp al, 100
	ja .L1bfb6d
	movsx eax, al
	vcvtsi2ss xmm0, xmm15, eax
	vmulss xmm0, xmm0, dword ptr [rip + int_2403c8]
	vmovd ecx, xmm0
	push 3
	pop rdx
	mov rsi, qword ptr [rbp - 64]
	mov edi, NATIVE_SET_VEHICLE_DIRT_LEVEL
	xor r8d, r8d
	xor r9d, r9d
	add rsp, 56
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp call_native_int
.L1bfb6d:
	add rsp, 56
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size apply_saved_vehicle_look, . - apply_saved_vehicle_look
.endif

// Checks a marked custom id that the game does not know.
.ifndef FROM_C_is_missing_custom_part
	.section .text.is_missing_custom_part,"ax",@progbits
	.globl is_missing_custom_part
	.type is_missing_custom_part,@function
is_missing_custom_part:
	mov ecx, edi
	xor eax, eax
	and ecx, 4294901760
	cmp ecx, 4276879360
	jne .L1bfba3
	push rbp
	mov rbp, rsp
	call find_vehicle_model_info
	mov rcx, rax
	xor eax, eax
	test rcx, rcx
	sete al
	pop rbp
.L1bfba3:
	ret
	.size is_missing_custom_part, . - is_missing_custom_part
.endif

// Checks a code in a certain range for a missing custom part.
.ifndef FROM_C_is_missing_part_code
	.section .text.is_missing_part_code,"ax",@progbits
	.globl is_missing_part_code
	.type is_missing_part_code,@function
is_missing_part_code:
	mov eax, 1036
	bextr eax, edi, eax
	add eax, -9
	cmp eax, 4
	jbe is_missing_custom_part
	xor eax, eax
	ret
	.size is_missing_part_code, . - is_missing_part_code
.endif

// Returns the next filled and valid save slot from an index.
.ifndef FROM_C_find_next_used_slot
	.section .text.find_next_used_slot,"ax",@progbits
	.globl find_next_used_slot
	.type find_next_used_slot,@function
find_next_used_slot:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov r12d, esi
	cmp edi, 1
	push 30
	pop rax
	push 10
	pop rbx
	mov rcx, qword ptr [rip + outfit_config_data]
	mov r13d, esi
	cmove rbx, rax
	mov rax, qword ptr [rip + garage_file_buffer]
	mov dword ptr [rbp - 44], edi
	mov rdx, r13
	shl rdx, 4
	lea r15, [rdx + rcx + 26]
	imul rdx, r13, 1016
	lea r14, [rdx + rax + 16]
.L1c082c:
	test r12d, r12d
	js .L1c086a
	cmp r13, rbx
	jae .L1c086a
	cmp edi, 1
	jne .L1c0854
	cmp word ptr [r15], 0
	je .L1c085a
	mov rdi, qword ptr [r15 - 10]
	call is_model_allowed
	mov edi, dword ptr [rbp - 44]
	test eax, eax
	je .L1c086f
	jmp .L1c085a
.L1c0854:
	cmp qword ptr [r14], 0
	jne .L1c086f
.L1c085a:
	inc r13
	add r15, 16
	add r14, 1016
	jmp .L1c082c
.L1c086a:
	push -1
	pop rax
	jmp .L1c0872
.L1c086f:
	mov eax, r13d
.L1c0872:
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size find_next_used_slot, . - find_next_used_slot
.endif
