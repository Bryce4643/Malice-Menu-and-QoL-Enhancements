// The exact code of menu/bodyguards.c, function by function. Assembled, it is byte for byte what the original has.
	.include "menu/names.inc"
	.intel_syntax noprefix

// Drives bodyguard orders, walk styles and the car convoy.
.ifndef FROM_C_update_guards_and_convoy
	.section .text.update_guards_and_convoy,"ax",@progbits
	.globl update_guards_and_convoy
	.type update_guards_and_convoy,@function
update_guards_and_convoy:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 440
	mov ebx, dword ptr [rip + convoy_spawn_request]
	cmp dword ptr [rip + integrity_block_frame], 0
	je .L78e1f
	mov eax, dword ptr [rip + bodyguards_int_2eeac0]
	cmp eax, dword ptr [rip + integrity_block_frame]
	setne r14b
	jmp .L78e22
.L78e1f:
	xor r14d, r14d
.L78e22:
	lea rdi, [rbp - 144]
	lea rsi, [rbp - 236]
	call get_player_position
	test eax, eax
	je .L7b712
	mov dword ptr [rip + convoy_spawn_request], 0
	test r14b, r14b
	je .L78e58
	mov eax, dword ptr [rip + integrity_block_frame]
	mov dword ptr [rip + bodyguards_int_2eeac0], eax
.L78e58:
	mov dword ptr [rbp - 60], r14d
	mov qword ptr [rbp - 168], rbx
	mov rbx, qword ptr [rbp - 144]
	mov r14, qword ptr [rbp - 136]
	and qword ptr [rsp], 0
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [rbp - 208], ymm0
	push 2
	pop rsi
	mov edi, NATIVE_IS_PED_SHOOTING
	mov rdx, rbx
	mov rcx, r14
	xor r8d, r8d
	xor r9d, r9d
	vzeroupper
	call call_native_with_arguments
	mov rdi, qword ptr [rip + guard_shared_state]
	test al, 1
	je .L78eb9
	mov eax, dword ptr [rip + menu_frame_counter]
	mov dword ptr [rdi + 20], eax
	mov byte ptr [rdi + 225], 1
.L78eb9:
	cmp byte ptr [rdi + 224], 0
	je .L79164
	call get_entity_from_handle
	mov edi, GAME_B4F6398
	mov r15, rax
	call read_game_global_pointer
	cmp dword ptr [rip + int_2eea80], 0
	je .L7911c
	cmp dword ptr [rip + int_2cb0ac], 0
	je .L7911c
	cmp dword ptr [rip + integrity_block_frame], 0
	sete cl
	test r15, r15
	setne dl
	and dl, cl
	cmp dl, 1
	jne .L7911c
	test rax, rax
	je .L78f29
	mov ecx, dword ptr [r15 + 156]
	and ecx, 131071
	cmp byte ptr [rax + rcx], 4
	ja .L7911c
.L78f29:
	mov eax, dword ptr [rip + menu_frame_counter]
	mov rcx, qword ptr [rip + guard_shared_state]
	sub eax, dword ptr [rcx + 16]
	cmp eax, 60
	ja .L7911c
	cmp qword ptr [rip + guard_spawned_ped], 0
	jne .L7911c
	cmp qword ptr [rip + data_2eea28], 0
	jne .L7911c
	cmp dword ptr [rip + bodyguard_model_hash], 0
	je .L79164
	mov eax, dword ptr [rip + menu_frame_counter]
	and eax, 7
	cmp eax, 5
	jne .L79164
	xor r13d, r13d
	xor r15d, r15d
.L78f83:
	cmp r15, 50
	je .L79164
	mov r12, qword ptr [rip + bodyguard_handle_list]
	lea rdi, [r12 + r13]
	call get_entity_from_handle
	test rax, rax
	je .L79110
	mov rax, qword ptr [rip + bodyguard_handle_list]
	cmp dword ptr [rax + r13 + 16], 2
	jne .L79110
	cmp dword ptr [rax + r13 + 32], 0
	je .L79110
	lea rdi, [r12 + r13]
	call is_playing_menu_animation
	test eax, eax
	jne .L79110
	lea rdi, [r12 + r13]
	call is_handle_registered
	test eax, eax
	jne .L79110
	lea rdi, [r12 + r13]
	lea rsi, [rbp - 400]
	call get_ped_vehicle
	lea rdi, [r12 + r13]
	lea rsi, [rbp - 48]
	lea rdx, [rbp - 116]
	call get_vehicle_model_class_values
	mov rax, qword ptr [rbp - 392]
	or rax, qword ptr [rbp - 400]
	jne .L79110
	mov rax, qword ptr [rip + guard_shared_state]
	cmp byte ptr [rax + r15 + 226], 0
	je .L79052
	mov ecx, dword ptr [rip + menu_frame_counter]
	sub ecx, dword ptr [rax + 4*r15 + 24]
	cmp ecx, 90
	jb .L79110
	cmp dword ptr [rbp - 48], 90
	jne .L79052
	cmp dword ptr [rbp - 116], 3
	jb .L79110
.L79052:
	call has_free_task_slots
	test eax, eax
	je .L79164
	mov rax, qword ptr [r12 + r13]
	mov rdx, qword ptr [rip + guard_shared_state]
	vmovaps ymm0, ymmword ptr [rip + bodyguards_block_244980]
	mov edi, NATIVE_TASK_GO_TO_ENTITY_WHILE_AIMING_AT_ENTITY
	lea rsi, [rbp - 336]
	mov qword ptr [rbp - 336], rax
	mov rax, qword ptr [r12 + r13 + 8]
	mov qword ptr [rbp - 328], rax
	mov qword ptr [rbp - 320], rbx
	mov qword ptr [rbp - 312], r14
	mov rcx, qword ptr [rdx]
	mov qword ptr [rbp - 304], rcx
	mov rax, qword ptr [rdx + 8]
	mov qword ptr [rbp - 296], rax
	mov eax, 3607063905
	vmovups ymmword ptr [rbp - 288], ymm0
	mov qword ptr [rbp - 256], rax
	push 11
	pop rdx
	lea rcx, [rbp - 208]
	vzeroupper
	call call_native_guarded
	mov rax, qword ptr [rip + guard_shared_state]
	lea rdi, [rip + aR46bHoldGuardD]
	mov esi, r15d
	mov byte ptr [rax + r15 + 226], 1
	mov ecx, dword ptr [rip + menu_frame_counter]
	mov dword ptr [rax + 4*r15 + 24], ecx
	mov rdx, qword ptr [rax]
	mov ecx, dword ptr [rbp - 48]
	mov r8d, dword ptr [rbp - 116]
	xor eax, eax
	call write_log_line
.L79110:
	inc r15
	add r13, 104
	jmp .L78f83
.L7911c:
	mov rcx, qword ptr [rip + bodyguard_handle_list]
	mov rax, qword ptr [rip + guard_shared_state]
	xor edx, edx
	add rcx, 44
.L79130:
	cmp rdx, 50
	je .L7915d
	cmp byte ptr [rax + rdx + 226], 0
	je .L79154
	mov byte ptr [rax + rdx + 226], 0
	and dword ptr [rcx], 0
	mov esi, dword ptr [rip + menu_frame_counter]
	mov dword ptr [rcx - 4], esi
.L79154:
	inc rdx
	add rcx, 104
	jmp .L79130
.L7915d:
	mov byte ptr [rax + 224], 0
.L79164:
	lea rbx, [rbp - 400]
	vxorps xmm0, xmm0, xmm0
	lea rdi, [rbp - 144]
	mov rsi, rbx
	vmovaps xmmword ptr [rbx + 16], xmm0
	call get_ped_vehicle
	mov rax, qword ptr [rbx + 8]
	or rax, qword ptr [rbx]
	mov cl, 1
	mov dword ptr [rbp - 244], ecx
	je .L791d1
	lea rdi, [rbp - 400]
	call get_entity_from_handle
	mov rbx, qword ptr [rbp - 168]
	mov r14d, dword ptr [rbp - 60]
	test rax, rax
	je .L791dc
	mov rdi, rax
	mov r12, rax
	call get_vehicle_kind
	cmp eax, 3
	mov dword ptr [rbp - 244], 0
	setb al
	mov qword ptr [rbp - 72], rax
	jmp .L791e7
.L791d1:
	mov rbx, qword ptr [rbp - 168]
	mov r14d, dword ptr [rbp - 60]
.L791dc:
	xor r12d, r12d
	mov qword ptr [rbp - 72], 0
.L791e7:
	mov ecx, dword ptr [rip + bodyguards_int_2cb0c4]
	test ecx, ecx
	js .L79294
.L791f5:
	cmp dword ptr [rip + int_2eea74], 0
	sete al
	or al, r14b
	jne .L7922b
	call is_game_flag_set
	test eax, eax
	je .L7922b
	lea rdi, [rip + aNotAllowedInAV]
	mov dword ptr [rip + int_2eea74], 0
	call translate_text
	mov rdi, rax
	call show_refusal_message
.L7922b:
	cmp ebx, 1
	mov ecx, r14d
	setne al
	xor cl, 1
	mov byte ptr [rbp - 61], cl
	test al, cl
	jne .L79248
	mov dword ptr [rip + int_2eea74], 0
.L79248:
	cmp dword ptr [rip + convoy_option_choice], 0
	je .L792eb
	movsxd rax, dword ptr [rip + convoy_option_choice]
	mov dword ptr [rip + convoy_option_choice], 0
	lea rdx, [rip + data_2668f0]
	dec rax
	mov rcx, rax
	shl rcx, 4
	test byte ptr [rcx + rdx + 13], 15
	je .L792c0
	lea rdi, [rip + aConvoyCarsCars]
.L79285:
	call translate_text
	mov rdi, rax
	call show_refusal_message
	jmp .L792eb
.L79294:
	xor eax, eax
.L79296:
	test ecx, ecx
	jns .L791f5
	cmp eax, 326
	ja .L791f5
	xor ecx, ecx
	cmp eax, 18
	setne cl
	inc eax
	neg ecx
	or ecx, 18
	mov dword ptr [rip + bodyguards_int_2cb0c4], ecx
	jmp .L79296
.L792c0:
	mov dword ptr [rip + bodyguards_int_2cb0c4], eax
	push 3
	pop rdi
	call play_ui_sound
	cmp byte ptr [rip + bodyguards_byte_2eeac8], 1
	jne .L792eb
	call count_convoy_cars
	cmp eax, 7
	jg .L79584
	inc dword ptr [rip + convoy_car_count]
.L792eb:
	mov qword ptr [rbp - 56], r12
	cmp ebx, 5
	jne .L79318
	cmp byte ptr [rbp - 72], 0
	je .L79536
	call count_convoy_cars
	cmp eax, 8
	jl .L79542
	lea rdi, [rip + aTheConvoyIsFul]
	jmp .L796db
.L79318:
	mov eax, ebx
	and eax, -2
	cmp eax, 6
	jne .L796e8
	vxorps xmm0, xmm0, xmm0
	lea rcx, [rbp - 208]
	mov edi, NATIVE_GET_LAST_DRIVEN_VEHICLE
	xor esi, esi
	xor edx, edx
	vmovups ymmword ptr [rbp - 336], ymm0
	vmovups ymmword ptr [rcx], ymm0
	vzeroupper
	call call_native_with_result
	cmp ebx, 6
	jne .L79563
	lea rdi, [rbp - 208]
	call get_entity_from_handle
	mov edi, GAME_DC27180
	mov qword ptr [rbp - 104], rax
	call read_game_global_pointer
	test rax, rax
	je .L795aa
	mov rcx, qword ptr [rax]
	mov rsi, qword ptr [rax + 32]
	test rcx, rcx
	mov qword ptr [rbp - 96], rcx
	mov qword ptr [rbp - 160], rsi
	setne dl
	test rsi, rsi
	setne cl
	and cl, dl
	cmp cl, 1
	jne .L795aa
	vmovss xmm0, dword ptr [rbp - 236]
	vmovss xmm2, dword ptr [rbp - 232]
	vmovss xmm1, dword ptr [rip + int_240688]
	xor r15d, r15d
	mov qword ptr [rbp - 360], 0
	mov qword ptr [rbp - 224], rax
	vmovss dword ptr [rbp - 448], xmm0
	vmovss dword ptr [rbp - 176], xmm2
	vmovss dword ptr [rbp - 352], xmm1
.L793e8:
	mov ecx, dword ptr [rax + 12]
	cmp r15, rcx
	jae .L79590
	cmp r15, 1024
	jae .L79590
	mov r13d, dword ptr [rax + 8]
	mov rax, qword ptr [rbp - 160]
	mov bl, 1
	imul r13, r15
	mov eax, dword ptr [rax + 4*r15]
	add r13, qword ptr [rbp - 96]
	not eax
	test eax, 131071
	jne .L79463
	cmp r13, r12
	je .L79463
	cmp r13, qword ptr [rbp - 104]
	je .L79463
	mov rdi, r13
	call is_entity_vehicle
	test eax, eax
	je .L79463
	mov rdi, r13
	call is_entity_type_state_three
	test eax, eax
	jne .L79463
	mov rdi, r13
	call get_vehicle_seat_count
	test eax, eax
	je .L79463
	mov rdi, r13
	call get_vehicle_kind
	add eax, -3
	cmp eax, -2
	setb bl
.L79463:
	xor r12d, r12d
.L79466:
	test bl, 1
	jne .L79496
	mov rdi, r13
	call get_vehicle_seat_count
	cmp r12d, eax
	jae .L79496
	cmp r12d, 16
	jae .L79496
	mov rdi, r13
	mov esi, r12d
	call get_vehicle_seat_occupant
	cmp eax, 131071
	setne bl
	inc r12d
	jmp .L79466
.L79496:
	xor bl, 1
	lea r12, [rip + convoy_car_records]
	xor r14d, r14d
.L794a3:
	test bl, 1
	je .L794c5
	cmp r14, 8
	jae .L794c5
	mov rdi, r12
	call get_entity_from_handle
	cmp rax, r13
	setne bl
	inc r14
	add r12, 64
	jmp .L794a3
.L794c5:
	test bl, 1
	je .L79523
	mov rdi, r13
	lea rsi, [rbp - 48]
	call get_entity_coords_2d
	vmovss xmm0, dword ptr [rbp - 48]
	vmovss xmm2, dword ptr [rbp - 352]
	mov r12, qword ptr [rbp - 56]
	mov rax, qword ptr [rbp - 224]
	vsubss xmm1, xmm0, dword ptr [rbp - 448]
	vmovss xmm0, dword ptr [rbp - 44]
	vsubss xmm0, xmm0, dword ptr [rbp - 176]
	vmulss xmm0, xmm0, xmm0
	vfmadd231ss xmm0, xmm1, xmm1
	vucomiss xmm2, xmm0
	jbe .L7952e
	vmovss dword ptr [rbp - 352], xmm0
	mov qword ptr [rbp - 360], r13
	jmp .L7952e
.L79523:
	mov r12, qword ptr [rbp - 56]
	mov rax, qword ptr [rbp - 224]
.L7952e:
	inc r15
	jmp .L793e8
.L79536:
	lea rdi, [rip + aGetIntoTheLead]
	jmp .L796db
.L79542:
	push 1
	pop rax
	mov dword ptr [rip + bodyguards_data_2eeadc], eax
	inc dword ptr [rip + convoy_car_count]
	mov byte ptr [rip + bodyguards_byte_2eeac8], 1
	mov dword ptr [rip + int_2eea74], eax
	jmp .L796e8
.L79563:
	vmovaps xmm0, xmmword ptr [rbp - 208]
	vmovaps xmmword ptr [rbp - 336], xmm0
.L79573:
	lea rdi, [rbp - 336]
	call get_entity_from_handle
	mov rbx, rax
	jmp .L795ac
.L79584:
	lea rdi, [rip + aTheConvoyIsFul]
	jmp .L79285
.L79590:
	mov rdi, qword ptr [rbp - 360]
	test rdi, rdi
	je .L795aa
	lea rsi, [rbp - 336]
	call get_entity_script_handle
	jmp .L79573
.L795aa:
	xor ebx, ebx
.L795ac:
	mov rdi, rbx
	call is_entity_vehicle
	xor r15d, r15d
	mov r14d, 0
	test eax, eax
	je .L795d8
	mov rdi, rbx
	call get_vehicle_kind
	cmp eax, 3
	je .L795d8
	xor r14d, r14d
	cmp eax, 4
	setne r14b
.L795d8:
	lea r12, [rip + convoy_car_records]
	xor r13d, r13d
.L795e2:
	cmp r13, 512
	je .L79601
	lea rdi, [r12 + r13]
	call get_entity_from_handle
	cmp rax, rbx
	cmove r14d, r15d
	add r13, 64
	jmp .L795e2
.L79601:
	test r14d, r14d
	je .L7969a
	cmp qword ptr [rip + convoy_extra_car], 0
	jne .L7969a
	cmp qword ptr [rip + bodyguards_data_2eeb18], 0
	jne .L7969a
	call count_convoy_cars
	mov r14, qword ptr [rbp - 168]
	mov r12, qword ptr [rbp - 56]
	cmp eax, 7
	jg .L796aa
	vmovaps xmm0, xmmword ptr [rbp - 336]
	lea rdi, [rip + current_vehicle_handle]
	mov byte ptr [rip + bodyguards_byte_2eeac8], 1
	vmovups xmmword ptr [rip + convoy_extra_car], xmm0
	mov dword ptr [rip + int_2eea74], 1
	call get_entity_from_handle
	cmp rax, rbx
	jne .L79675
	vxorps xmm0, xmm0, xmm0
	vmovaps xmmword ptr [rip + current_vehicle_handle], xmm0
.L79675:
	cmp r14d, 6
	lea rax, [rip + aConvoyCarAdded]
	lea rdi, [rip + aYourCarJoinsTh]
	cmove rdi, rax
	call translate_text
	mov rdi, rax
	call set_game_text_translated
	jmp .L796e8
.L7969a:
	mov rax, qword ptr [rbp - 168]
	mov r12, qword ptr [rbp - 56]
	test r14d, r14d
	je .L796c6
.L796aa:
	call count_convoy_cars
	cmp eax, 8
	lea rax, [rip + aASpawnIsOnItsW]
	lea rdi, [rip + aTheConvoyIsFul]
	cmovl rdi, rax
	jmp .L796db
.L796c6:
	cmp eax, 6
	lea rax, [rip + aNoEmptyCarWith]
	lea rdi, [rip + aNoCarOfYoursTo]
	cmove rdi, rax
.L796db:
	call translate_text
	mov rdi, rax
	call show_refusal_message
.L796e8:
	cmp dword ptr [rip + int_2eea74], 0
	mov al, byte ptr [rip + bodyguards_byte_2eeac8]
	sete cl
	or cl, al
	test cl, 1
	je .L7974b
	cmp dword ptr [rip + int_2eea74], 0
	sete cl
	and cl, al
	cmp cl, 1
	jne .L79798
	vxorps xmm0, xmm0, xmm0
	and qword ptr [rip + convoy_car_count], 0
	mov byte ptr [rip + bodyguards_byte_2eeac8], 0
	vmovups xmmword ptr [rip + convoy_extra_car], xmm0
	cmp dword ptr [rip + convoy_pending_car_slot], 1
	jne .L79d7c
	mov dword ptr [rip + is_convoy_update_pending], 1
	jmp .L79d83
.L7974b:
	cmp byte ptr [rbp - 72], 0
	je .L7977a
	mov byte ptr [rip + bodyguards_byte_2eeac8], 1
	mov ebx, dword ptr [rip + bodyguards_int_2cb0c8]
	call count_convoy_cars
	push 8
	pop rcx
	sub ecx, eax
	cmp ebx, ecx
	jge .L79772
	mov ecx, dword ptr [rip + bodyguards_int_2cb0c8]
.L79772:
	add dword ptr [rip + convoy_car_count], ecx
	jmp .L79798
.L7977a:
	lea rdi, [rip + aGetIntoTheLead]
	mov dword ptr [rip + int_2eea74], 0
	call translate_text
	mov rdi, rax
	call show_refusal_message
.L79798:
	mov eax, dword ptr [rip + convoy_last_menu_choice]
	cmp eax, dword ptr [rip + bodyguards_int_2cb0c8]
	jne .L79845
.L797aa:
	lea rdi, [rip + convoy_extra_car]
	call get_entity_from_handle
	mov qword ptr [rbp - 456], rax
	test rax, rax
	je .L798da
	mov eax, dword ptr [rip + convoy_pending_car_slot]
	test eax, eax
	jne .L798f4
	mov rdi, qword ptr [rbp - 456]
	xor esi, esi
	call get_vehicle_seat_occupant
	cmp eax, 131071
	jne .L79990
	call find_free_convoy_slot
	mov dword ptr [rip + convoy_current_car_index], eax
	cdqe
	lea rcx, [rip + convoy_car_records]
	vmovups xmm0, xmmword ptr [rip + convoy_extra_car]
	shl rax, 6
	mov dword ptr [rip + convoy_pending_car_slot], 2
	vmovaps xmmword ptr [rax + rcx], xmm0
	mov byte ptr [rax + rcx + 56], 1
	vxorps xmm0, xmm0, xmm0
	mov eax, dword ptr [rip + menu_frame_counter]
	mov dword ptr [rip + convoy_option_used_at], eax
	and dword ptr [rip + is_convoy_update_pending], 0
	vmovups xmmword ptr [rip + convoy_extra_car], xmm0
	jmp .L79fc6
.L79845:
	mov ebx, dword ptr [rip + bodyguards_int_2cb0c8]
	mov r15b, byte ptr [rip + bodyguards_byte_2eeac8]
	mov eax, r15d
	and al, byte ptr [rbp - 72]
	mov dword ptr [rip + convoy_last_menu_choice], ebx
	test al, 1
	je .L79871
	call count_convoy_cars
	sub ebx, eax
	jle .L79871
	add dword ptr [rip + convoy_car_count], ebx
.L79871:
	push 7
	pop rbx
	mov eax, dword ptr [rip + convoy_pending_car_slot]
	lea r14, [rbp - 144]
.L79881:
	test r15b, 1
	je .L797aa
	test eax, eax
	jne .L797aa
	call count_convoy_cars
	cmp eax, dword ptr [rip + convoy_last_menu_choice]
	jle .L797aa
	cmp ebx, -1
	je .L797aa
	mov edi, ebx
	call is_convoy_slot_used
	test eax, eax
	je .L798d1
	mov edi, ebx
	mov rsi, r14
	call remove_convoy_car
	mov r15b, byte ptr [rip + bodyguards_byte_2eeac8]
	mov eax, dword ptr [rip + convoy_pending_car_slot]
	jmp .L798d6
.L798d1:
	mov r15b, 1
	xor eax, eax
.L798d6:
	dec ebx
	jmp .L79881
.L798da:
	vxorps xmm0, xmm0, xmm0
	vmovups xmmword ptr [rip + convoy_extra_car], xmm0
	mov eax, dword ptr [rip + convoy_pending_car_slot]
	test eax, eax
	je .L79990
.L798f4:
	movsxd rbx, dword ptr [rip + convoy_current_car_index]
	lea r15, [rip + convoy_car_records]
	shl rbx, 6
	add rbx, r15
	cmp eax, 2
	je .L79c3c
	cmp eax, 1
	jne .L79d26
	mov r12, qword ptr [rip + bodyguards_data_2eeb08]
	mov r14, qword ptr [rip + bodyguards_block_2eeb00]
	mov rax, r12
	or rax, r14
	je .L79dd0
.L79935:
	call is_vehicle_spawn_pending
	test eax, eax
	jne .L79e01
	lea rdi, [rip + current_vehicle_handle]
	lea rsi, [rip + bodyguards_block_2eeb00]
	call are_handles_equal
	mov qword ptr [rbp - 96], r14
	test eax, eax
	je .L79ea9
	mov rax, qword ptr [rip + convoy_last_player_vehicle]
	mov rcx, qword ptr [rip + bodyguards_data_2eeaf8]
	and dword ptr [rip + int_2e34b0], 0
	and dword ptr [rip + int_2e34b4], 0
	mov qword ptr [rip + current_vehicle_handle], rax
	mov qword ptr [rip + data_2e3488], rcx
	jmp .L79eb7
.L79990:
	cmp byte ptr [rip + bodyguards_byte_2eeac8], 1
	jne .L79fc6
	cmp dword ptr [rip + convoy_car_count], 0
	jle .L79fc6
	cmp byte ptr [rbp - 72], 0
	je .L79e73
	cmp dword ptr [rip + bodyguards_int_2cb0c4], 0
	js .L79fc6
	cmp dword ptr [rip + ped_spawn_request_state], 0
	jne .L79fc6
	mov rax, qword ptr [rip + spawn_mod_data]
	cmp dword ptr [rax], 0
	jne .L79fc6
	cmp dword ptr [rip + ped_model_picker_choice], 0
	jns .L79fc6
	lea rax, [rip + forced_weapon_hash]
	cmp qword ptr [rax], 0
	jne .L79fc6
	cmp dword ptr [rip + is_spawn_request_pending], 0
	jne .L79fc6
	test byte ptr [rip + is_spawn_request_busy], 1
	jne .L79fc6
	mov rax, qword ptr [rip + spawn_queue_state]
	cmp dword ptr [rax + 1880], 0
	jne .L79fc6
	call is_vehicle_spawn_pending
	test eax, eax
	jne .L79fc6
	vmovss xmm0, dword ptr [rip + int_23fd18]
	vbroadcastss xmm1, dword ptr [rip + int_2402b4]
	lea rbx, [rbp - 336]
	lea r14, [rip + follow_anchor_position_xy]
	lea r15, [rbp - 208]
	lea r12, [rbp - 48]
	lea r13, [rip + follow_anchor_position_z]
	vmovaps xmmword ptr [rbp - 96], xmm0
	vmovaps xmmword ptr [rbp - 448], xmm1
.L79a75:
	mov rdi, qword ptr [rbp - 56]
	mov rsi, rbx
	vmovsd xmm1, qword ptr [rdi + 80]
	vmovss xmm0, dword ptr [rdi + 120]
	vmovss dword ptr [rbp - 104], xmm0
	vmulps xmm0, xmm1, xmm1
	vmovaps xmmword ptr [rbp - 160], xmm1
	vmovshdup xmm0, xmm0
	vfmadd231ss xmm0, xmm1, xmm1
	vsqrtss xmm0, xmm0, xmm0
	vaddss xmm0, xmm0, dword ptr [rip + int_240a60]
	vmovaps xmmword ptr [rbp - 224], xmm0
	call get_entity_coords_2d
	vbroadcastss xmm0, dword ptr [rbp - 224]
	vmovaps xmm1, xmmword ptr [rbp - 160]
	mov rdi, r14
	mov rsi, r15
	vdivps xmm0, xmm1, xmm0
	vmovaps xmmword ptr [rbp - 352], xmm0
	vmovaps xmm0, xmmword ptr [rbp - 96]
	call find_point_on_trail_behind
	vmovaps xmm6, xmmword ptr [rbp - 352]
	vmovss xmm1, dword ptr [rbp - 336]
	vmovshdup xmm5, xmm6
	test eax, eax
	je .L79b5f
	vmovsd xmm0, qword ptr [rip + follow_anchor_position_xy]
	vmovss xmm2, dword ptr [rbp - 332]
	vmovshdup xmm3, xmm0
	vsubss xmm4, xmm0, xmm1
	vsubss xmm3, xmm3, xmm2
	vmulss xmm3, xmm5, xmm3
	vfmadd231ss xmm3, xmm6, xmm4
	vucomiss xmm3, dword ptr [rip + int_24055c]
	ja .L79b67
	vmovss xmm1, dword ptr [rbp - 204]
	vmovss xmm2, dword ptr [rip + follow_anchor_position_z]
	vmovaps xmmword ptr [rbp - 160], xmm1
	vmovss xmm1, dword ptr [rbp - 208]
	vxorps xmm1, xmm1, xmmword ptr [rbp - 448]
	vmovaps xmmword ptr [rbp - 224], xmm1
	jmp .L79bad
.L79b5f:
	vmovss xmm2, dword ptr [rbp - 332]
.L79b67:
	vxorps xmm0, xmm6, xmmword ptr [rbp - 448]
	vbroadcastss xmm3, dword ptr [rbp - 96]
	vmovaps xmmword ptr [rbp - 160], xmm5
	vmovlps qword ptr [rbp - 208], xmm6
	vmovaps xmmword ptr [rbp - 224], xmm0
	vinsertps xmm0, xmm1, xmm2, 16
	vmovss xmm2, dword ptr [rbp - 104]
	vfnmadd231ps xmm0, xmm6, xmm3
	vmovlps qword ptr [rip + follow_anchor_position_xy], xmm0
	vmovss dword ptr [rip + follow_anchor_position_z], xmm2
.L79bad:
	vaddss xmm2, xmm2, dword ptr [rip + int_2407dc]
	vmovshdup xmm1, xmm0
	mov rdi, r12
	call get_ground_height_at
	cmp eax, 2
	mov rcx, r13
	vmovss xmm0, dword ptr [rip + int_23ff64]
	vmovaps xmm1, xmmword ptr [rbp - 160]
	cmove rcx, r12
	vaddss xmm0, xmm0, dword ptr [rcx]
	vmovss dword ptr [rip + follow_anchor_position_z], xmm0
	vmovaps xmm0, xmmword ptr [rbp - 224]
	call atan2_approx
	mov rdx, qword ptr [rbp - 56]
	mov rdi, r14
	mov rsi, r15
	vmovss dword ptr [rip + follow_anchor_heading], xmm0
	call is_spawn_spot_clear
	vmovss xmm0, dword ptr [rip + int_240a00]
	vmovaps xmm1, xmmword ptr [rbp - 96]
	vucomiss xmm0, xmm1
	jbe .L7bb6b
	test eax, eax
	jne .L7bb6b
	vaddss xmm0, xmm1, dword ptr [rip + int_2405d4]
	vmovaps xmmword ptr [rbp - 96], xmm0
	jmp .L79a75
.L79c3c:
	mov rdi, rbx
	call get_entity_from_handle
	test rax, rax
	je .L79fba
	mov r14, rax
	mov eax, dword ptr [rip + menu_frame_counter]
	sub eax, dword ptr [rip + convoy_option_used_at]
	cmp dword ptr [rip + is_frame_rate_high], 0
	mov ecx, 600
	mov edx, 1200
	cmove edx, ecx
	cmp eax, edx
	ja .L79fba
	mov rdi, r14
	call is_entity_vehicle
	test eax, eax
	je .L79fc6
	cmp dword ptr [rip + ped_spawn_request_state], 0
	jne .L79fc6
	mov rdi, r14
	xor esi, esi
	call get_vehicle_seat_occupant
	cmp eax, 131071
	jne .L79fc6
	movsxd rax, dword ptr [rip + convoy_current_car_index]
	shl rax, 6
	cmp byte ptr [rax + r15 + 56], 0
	jne .L79cf3
	push 5
	pop rdx
	push 1
	pop r14
	mov edi, NATIVE_SET_VEHICLE_ON_GROUND_PROPERLY
	mov rsi, rbx
	mov rcx, r14
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	push 3
	pop rdx
	mov edi, NATIVE_SET_ENTITY_SHOULD_FREEZE_WAITING_ON_COLLISION
	mov rsi, rbx
	mov rcx, r14
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
.L79cf3:
	cmp dword ptr [rip + bodyguard_formation_choice], 0
	jle .L79f66
	mov eax, dword ptr [rip + bodyguard_formation_choice]
	cmp eax, 5
	jg .L79f66
	movsxd rax, dword ptr [rip + bodyguard_formation_choice]
	lea rcx, [rip + data_279d70]
	lea rax, [rcx + 8*rax]
	jmp .L79f78
.L79d26:
	mov rax, qword ptr [rbx + 24]
	or rax, qword ptr [rbx + 16]
	je .L79e54
	mov rdi, rbx
	lea r14, [rbx + 16]
	call get_entity_from_handle
	mov rdi, r14
	mov rbx, rax
	call get_entity_from_handle
	mov rdi, rbx
	mov rsi, rax
	call is_ped_vehicle_driver
	test eax, eax
	je .L79e80
	and dword ptr [rip + convoy_pending_car_slot], 0
	xor eax, eax
	cmp dword ptr [rip + convoy_car_count], 0
	sete al
	mov dword ptr [rip + has_no_convoy_cars], eax
	jmp .L79fc6
.L79d7c:
	and dword ptr [rip + convoy_pending_car_slot], 0
.L79d83:
	cmp dword ptr [rip + ped_spawn_request_state], 0
	je .L79d9a
	cmp dword ptr [rip + ped_spawn_request_kind], 9
	jne .L79d9a
	call cancel_ped_spawn
.L79d9a:
	lea r15, [rip + bodyguards_data_2eeb28]
	xor ebx, ebx
	lea r14, [rbp - 144]
.L79daa:
	cmp rbx, 8
	je .L79798
	mov rax, qword ptr [r15]
	or rax, qword ptr [r15 - 8]
	je .L79dc7
	mov edi, ebx
	mov rsi, r14
	call remove_convoy_car
.L79dc7:
	inc rbx
	add r15, 64
	jmp .L79daa
.L79dd0:
	mov r12, qword ptr [rip + data_2e3488]
	mov r14, qword ptr [rip + current_vehicle_handle]
	mov rax, r12
	or rax, r14
	je .L79e01
	lea rdi, [rip + current_vehicle_handle]
	lea rsi, [rip + convoy_last_player_vehicle]
	call are_handles_equal
	test eax, eax
	je .L79f53
.L79e01:
	mov r12, qword ptr [rbp - 56]
	mov eax, dword ptr [rip + convoy_change_value]
	cmp eax, dword ptr [rip + bodyguards_int_2eeaec]
	jne .L79e3b
	mov eax, dword ptr [rip + menu_frame_counter]
	sub eax, dword ptr [rip + convoy_option_used_at]
	cmp dword ptr [rip + is_frame_rate_high], 0
	mov ecx, 900
	mov edx, 1800
	cmove edx, ecx
	cmp eax, edx
	jbe .L79fc6
.L79e3b:
	cmp dword ptr [rip + is_convoy_update_pending], 0
	je .L79fba
	and dword ptr [rip + convoy_pending_car_slot], 0
	jmp .L79fc6
.L79e54:
	cmp dword ptr [rip + ped_spawn_request_state], 0
	je .L79fba
	cmp dword ptr [rip + ped_spawn_request_kind], 9
	jne .L79fba
	jmp .L79fc6
.L79e73:
	and qword ptr [rip + convoy_car_count], 0
	jmp .L79fc6
.L79e80:
	mov eax, dword ptr [rip + menu_frame_counter]
	sub eax, dword ptr [rip + convoy_option_used_at]
	cmp dword ptr [rip + is_frame_rate_high], 0
	push 60
	pop rcx
	push 30
	pop rdx
	cmove ecx, edx
	cmp eax, ecx
	jbe .L79fc6
	jmp .L79fba
.L79ea9:
	mov rax, qword ptr [rip + current_vehicle_handle]
	mov rcx, qword ptr [rip + data_2e3488]
.L79eb7:
	xor r13d, r13d
	lea r15, [rip + spawned_ped_handles]
	lea r14, [rip + bodyguards_block_2eeb00]
	mov qword ptr [rip + follow_target_handle], rax
	mov qword ptr [rip + long_2e34a8], rcx
.L79ed6:
	cmp r13, 128
	je .L79f00
	lea rdi, [r15 + r13]
	mov rsi, r14
	call are_handles_equal
	test eax, eax
	je .L79efa
	vxorps xmm0, xmm0, xmm0
	vmovaps xmmword ptr [r13 + r15], xmm0
.L79efa:
	add r13, 16
	jmp .L79ed6
.L79f00:
	cmp dword ptr [rip + is_convoy_update_pending], 0
	je .L79f2c
	lea rdi, [rip + bodyguards_block_2eeb00]
	lea rsi, [rbp - 144]
	call delete_entity_by_handle_15446a
	and dword ptr [rip + convoy_pending_car_slot], 0
	mov r12, qword ptr [rbp - 56]
	jmp .L79fc6
.L79f2c:
	mov rax, qword ptr [rbp - 96]
	mov dword ptr [rip + convoy_pending_car_slot], 2
	mov qword ptr [rbx], rax
	mov qword ptr [rbx + 8], r12
	mov eax, dword ptr [rip + menu_frame_counter]
	mov r12, qword ptr [rbp - 56]
	mov dword ptr [rip + convoy_option_used_at], eax
	jmp .L79fc6
.L79f53:
	mov qword ptr [rip + bodyguards_block_2eeb00], r14
	mov qword ptr [rip + bodyguards_data_2eeb08], r12
	jmp .L79935
.L79f66:
	mov eax, dword ptr [rip + bodyguard_formation_choice]
	cmp eax, 6
	jne .L79f8c
	lea rax, [rip + picked_guard_model]
.L79f78:
	mov rbx, qword ptr [rax]
	test rbx, rbx
	je .L79f8c
	mov rdi, rbx
	call get_target_ped_gender
	test eax, eax
	jne .L79f96
.L79f8c:
	movabs rbx, 5499580397290095684
.L79f96:
	mov ecx, dword ptr [rip + convoy_current_car_index]
	push 1
	pop rsi
	push 9
	pop rdx
	mov rdi, rbx
	call request_ped_spawn
	test eax, eax
	je .L79fba
	mov dword ptr [rip + convoy_pending_car_slot], 3
	jmp .L79fc6
.L79fba:
	lea rdi, [rbp - 144]
	call fail_convoy_car_spawn
.L79fc6:
	mov eax, dword ptr [rip + menu_frame_counter]
	xor edx, edx
	push 30
	pop rcx
	div ecx
	mov ecx, dword ptr [rip + convoy_follower_count]
	mov eax, 140
	mov dword ptr [rbp - 224], edx
	cmp ecx, 1
	adc ecx, 0
	xor edx, edx
	idiv ecx
	mov r15d, eax
	mov eax, dword ptr [rip + convoy_follow_speed]
	add r15d, -13
	cmp r15d, dword ptr [rip + bodyguards_int_2cb0cc]
	jl .L7a00b
	mov r15d, dword ptr [rip + bodyguards_int_2cb0cc]
.L7a00b:
	cmp eax, r15d
	jne .L7a9a0
.L7a014:
	cmp dword ptr [rbp - 224], 11
	sete al
	and al, byte ptr [rbp - 72]
	cmp al, 1
	jne .L7a0d3
	push 1
	pop rbx
	lea r14, [rip + bodyguards_data_2eeb60]
.L7a033:
	cmp dword ptr [rip + convoy_pending_car_slot], 0
	jne .L7a0d3
	cmp rbx, 8
	jae .L7a0d3
	mov edi, ebx
	mov rsi, r12
	vzeroupper
	call get_convoy_car_distance
	vaddss xmm0, xmm0, dword ptr [rip + int_23fe10]
	dec rbx
	mov rsi, r12
	mov edi, ebx
	vmovss dword ptr [rbp - 96], xmm0
	call get_convoy_car_distance
	vucomiss xmm0, dword ptr [rbp - 96]
	jbe .L7a0c6
	vmovups ymm1, ymmword ptr [r14 + 32]
	vmovups ymm0, ymmword ptr [r14]
	vmovups ymm3, ymmword ptr [r14 - 64]
	vmovups ymmword ptr [rbp - 304], ymm1
	vmovups ymm1, ymmword ptr [r14 - 32]
	vmovups ymmword ptr [rbp - 336], ymm0
	vmovups ymmword ptr [r14], ymm3
	vmovups ymm2, ymmword ptr [rbp - 336]
	vmovups ymmword ptr [r14 + 32], ymm1
	vmovups ymm1, ymmword ptr [rbp - 304]
	vmovups ymmword ptr [r14 - 64], ymm2
	vmovups ymmword ptr [r14 - 32], ymm1
.L7a0c6:
	add r14, 64
	add rbx, 2
	jmp .L7a033
.L7a0d3:
	vcvtsi2ss xmm0, xmm15, r15d
	vaddss xmm0, xmm0, dword ptr [rip + int_23ff6c]
	vmovss dword ptr [rbp - 404], xmm0
	push -1
	pop rax
	vmovss xmm0, dword ptr [rip + int_23fd10]
	xor r13d, r13d
	mov qword ptr [rbp - 352], rax
	mov dword ptr [rbp - 108], 0
	mov dword ptr [rbp - 412], r15d
	vmovss dword ptr [rbp - 240], xmm0
.L7a113:
	cmp r13, 8
	je .L7a8e9
	mov rbx, r13
	lea r14, [rip + convoy_car_records]
	shl rbx, 6
	lea rdi, [r14 + rbx]
	mov qword ptr [rbp - 96], rdi
	vzeroupper
	call get_entity_from_handle
	lea r14, [rbx + r14 + 16]
	mov r15, rax
	mov rdi, r14
	call get_entity_from_handle
	mov rdi, r13
	mov r13, rax
	mov qword ptr [rbp - 160], rdi
	call is_convoy_slot_used
	test eax, eax
	je .L7a21d
	test r15, r15
	mov rbx, qword ptr [rbp - 96]
	setne sil
	cmp dword ptr [rbp - 224], 11
	jne .L7a403
	test r15, r15
	je .L7a229
	mov rdi, r13
	call is_ped_table_value_below_five
	test eax, eax
	je .L7a237
	mov rdi, r15
	call is_entity_vehicle
	test eax, eax
	je .L7a1b5
	mov rdi, r15
	mov rsi, r13
	call is_ped_vehicle_driver
	test eax, eax
	je .L7a237
.L7a1b5:
	mov rdi, rbx
	call remove_vehicle_recipe_token
	lea rdi, [rbx + 32]
	call get_entity_from_handle
	test rax, rax
	mov rdi, rbx
	mov rbx, rax
	setne al
	and al, byte ptr [rbp - 72]
	cmp al, 1
	jne .L7a3a5
	call get_entity_speed
	vmovss xmm1, dword ptr [rip + int_23fd10]
	vucomiss xmm1, xmm0
	jbe .L7a3ac
	mov rdi, r15
	mov rsi, rbx
	call get_flat_entity_distance
	vucomiss xmm0, dword ptr [rbp - 404]
	jbe .L7a3ac
	mov rbx, qword ptr [rbp - 96]
	mov al, byte ptr [rbx + 58]
	cmp al, 9
	adc al, 0
	jmp .L7a3b2
.L7a21d:
	mov r13, qword ptr [rbp - 160]
	jmp .L7a8da
.L7a229:
	vmovss xmm1, dword ptr [rip + int_2408bc]
	vxorps xmm0, xmm0, xmm0
	jmp .L7a24d
.L7a237:
	mov rdi, r15
	lea rsi, [rbp - 48]
	call get_entity_coords_2d
	vmovss xmm1, dword ptr [rbp - 48]
	vmovss xmm0, dword ptr [rbp - 44]
.L7a24d:
	vsubss xmm0, xmm0, dword ptr [rbp - 232]
	vsubss xmm1, xmm1, dword ptr [rbp - 236]
	xor ebx, ebx
	test r15, r15
	lea r15, [rip + aThrownAway]
	lea rax, [rip + aLeftToHim]
	mov rdi, r13
	setne bl
	vmulss xmm2, xmm0, xmm0
	vfmadd231ss xmm2, xmm1, xmm1
	vmovss xmm1, dword ptr [rip + int_240458]
	vmovss dword ptr [rbp - 104], xmm2
	vucomiss xmm1, xmm2
	cmova r15, rax
	xor r12d, r12d
	test r13, r13
	setne r12b
	call is_ped_table_value_below_five
	mov r13, qword ptr [rbp - 160]
	mov r9d, eax
	lea rdi, [rip + aConvoyCarDSCar]
	mov rdx, r15
	mov ecx, ebx
	mov r8d, r12d
	xor eax, eax
	mov esi, r13d
	call write_log_line
	vmovss xmm0, dword ptr [rip + int_240458]
	vucomiss xmm0, dword ptr [rbp - 104]
	jbe .L7a31d
	mov r15, qword ptr [rip + menu_job_work_area]
	xor r12d, r12d
	mov qword ptr [rbp - 208], r14
.L7a2e6:
	cmp r12, 768
	je .L7a335
	cmp byte ptr [r15 + r12 + 16], 9
	jne .L7a317
	lea rbx, [r15 + r12]
	mov rsi, r14
	mov rdi, rbx
	call are_handles_equal
	test eax, eax
	je .L7a317
	and qword ptr [rbx + 16], 0
	vxorps xmm0, xmm0, xmm0
	vmovups xmmword ptr [rbx], xmm0
.L7a317:
	add r12, 24
	jmp .L7a2e6
.L7a31d:
	mov edi, r13d
	lea rsi, [rbp - 144]
	call remove_convoy_car
	mov r12, qword ptr [rbp - 56]
	jmp .L7a8da
.L7a335:
	mov rdi, r14
	call get_entity_from_handle
	mov rbx, qword ptr [rbp - 96]
	test rax, rax
	je .L7a381
	and qword ptr [rsp], 0
	mov rdx, qword ptr [rbx + 16]
	mov rcx, qword ptr [rbx + 24]
	mov edi, NATIVE_SET_BLOCKING_OF_NON_TEMPORARY_EVENTS
	push 3
	pop rsi
	xor r8d, r8d
	xor r9d, r9d
	call call_native_with_arguments
	mov edi, NATIVE_SET_PED_AS_NO_LONGER_NEEDED
	lea rsi, [rbp - 208]
	push 1
	pop rdx
	lea rcx, [rbp - 336]
	call call_native_with_result
.L7a381:
	cmp byte ptr [rbx + 56], 0
	mov r12, qword ptr [rbp - 56]
	jne .L7a393
	mov rdi, rbx
	call call_entity_cleanup_native
.L7a393:
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [rbx + 32], ymm0
	vmovups ymmword ptr [rbx], ymm0
	jmp .L7a8da
.L7a3a5:
	xor eax, eax
	mov rbx, rdi
	jmp .L7a3b2
.L7a3ac:
	mov rbx, qword ptr [rbp - 96]
	xor eax, eax
.L7a3b2:
	cmp byte ptr [rbp - 244], 0
	vxorps xmm0, xmm0, xmm0
	mov byte ptr [rbx + 58], al
	jne .L7a3d6
	lea rdi, [rbp - 400]
	call get_entity_speed
	vaddss xmm0, xmm0, dword ptr [rip + int_23fd18]
.L7a3d6:
	vmaxss xmm0, xmm0, dword ptr [rip + int_2403cc]
	and qword ptr [rsp], 0
	mov rdx, qword ptr [rbx + 16]
	mov rcx, qword ptr [rbx + 24]
	mov edi, NATIVE_SET_DRIVE_TASK_CRUISE_SPEED
	vmovd r8d, xmm0
	push 3
	pop rsi
	xor r9d, r9d
	call call_native_with_arguments
	mov sil, 1
.L7a403:
	mov rax, qword ptr [rbp - 72]
	and al, sil
	xor al, 1
	cmp r15, r12
	sete cl
	or cl, al
	jne .L7a5b2
	cmp dword ptr [rbp - 224], 11
	je .L7a42d
	cmp byte ptr [rbx + 57], 0
	je .L7a813
.L7a42d:
	mov byte ptr [rbp - 104], sil
	call has_free_task_slots
	mov sil, byte ptr [rbp - 104]
	test eax, eax
	je .L7a5b2
	mov rbx, qword ptr [rbp - 352]
.L7a449:
	lea rax, [rbx + 1]
	test rax, rax
	jle .L7a4a2
	mov edi, ebx
	call is_convoy_slot_used
	test eax, eax
	je .L7a49d
	mov r13d, ebx
	lea rax, [rip + convoy_car_records]
	shl r13, 6
	cmp byte ptr [r13 + rax + 58], 3
	ja .L7a49d
	lea rax, [rip + convoy_car_records]
	add r13, rax
	mov rdi, r13
	call get_entity_from_handle
	lea rdi, [rbp - 400]
	mov r12, rax
	call get_entity_from_handle
	cmp r12, rax
	mov r12, qword ptr [rbp - 56]
	jne .L7a4bb
.L7a49d:
	dec rbx
	jmp .L7a449
.L7a4a2:
	cmp byte ptr [rip + convoy_trail_flag], 0
	lea r13, [rip + bodyguards_block_2eed50]
	lea rax, [rbp - 400]
	cmove r13, rax
.L7a4bb:
	mov rdi, r14
	lea rsi, [rbp - 336]
	lea rdx, [rbp - 208]
	call get_vehicle_model_class_values
	mov rbx, qword ptr [rbp - 96]
	mov rdi, r13
	lea rsi, [rbx + 32]
	call are_handles_equal
	test eax, eax
	je .L7a537
	cmp byte ptr [rbx + 57], 0
	je .L7a4fd
	mov rdi, r13
	call get_entity_speed
	vucomiss xmm0, dword ptr [rip + int_23fd10]
	ja .L7a537
.L7a4fd:
	cmp dword ptr [rbp - 336], 211
	jne .L7a516
	cmp dword ptr [rbp - 208], 3
	jb .L7a5ae
.L7a516:
	mov eax, dword ptr [rip + menu_frame_counter]
	sub eax, dword ptr [rbx + 48]
	cmp dword ptr [rip + is_frame_rate_high], 0
	mov ecx, 300
	mov edx, 150
	cmove ecx, edx
	cmp eax, ecx
	jbe .L7a5ae
.L7a537:
	mov rdi, r14
	mov rsi, rbx
	mov rdx, r13
	call task_convoy_follow
	mov byte ptr [rbx + 57], al
	test eax, eax
	lea r8, [rip + aThatStands]
	lea rax, [rip + data_265828]
	mov esi, dword ptr [rbp - 208]
	mov r9d, dword ptr [rbp - 412]
	lea rdi, [rip + aConvoyCarDXFol]
	cmove r8, rax
	mov eax, dword ptr [rbp - 336]
	mov rdx, qword ptr [rbx + 8]
	mov rcx, qword ptr [r13 + 8]
	mov qword ptr [rsp + 8], rsi
	mov rsi, qword ptr [rbp - 160]
	mov qword ptr [rsp], rax
	xor eax, eax
	call write_log_line
	mov rax, qword ptr [r13]
	mov qword ptr [rbx + 32], rax
	mov rax, qword ptr [r13 + 8]
	mov qword ptr [rbx + 40], rax
	mov eax, dword ptr [rip + menu_frame_counter]
	mov dword ptr [rbx + 48], eax
.L7a5ae:
	mov sil, byte ptr [rbp - 104]
.L7a5b2:
	inc dword ptr [rbp - 108]
	cmp r15, r12
	sete al
	cmp dword ptr [rbp - 224], 11
	sete cl
	cmp dword ptr [rip + bodyguards_int_2cb0d0], 0
	mov r13, qword ptr [rbp - 160]
	setne dl
	and cl, byte ptr [rbp - 72]
	and cl, sil
	and cl, dl
	xor cl, 1
	or cl, al
	jne .L7a8da
	mov eax, dword ptr [rip + menu_frame_counter]
	sub eax, dword ptr [rbx + 52]
	cmp dword ptr [rip + is_frame_rate_high], 0
	mov ecx, 240
	push 120
	pop rdx
	cmove ecx, edx
	cmp eax, ecx
	jbe .L7a8da
	mov rdi, rbx
	call get_entity_from_handle
	mov edi, r13d
	mov rsi, r12
	mov r14, rax
	call get_convoy_car_distance
	lea rdi, [rbp - 400]
	vmovss dword ptr [rbp - 172], xmm0
	call get_entity_speed
	mov ecx, dword ptr [rip + convoy_follow_speed]
	vmovaps xmm2, xmm0
	vmovss xmm0, dword ptr [rip + int_240a00]
	lea eax, [r13 + 1]
	add ecx, 13
	imul eax, ecx
	cmp eax, 60
	jl .L7a670
	vcvtsi2ss xmm0, xmm15, eax
	vaddss xmm0, xmm0, dword ptr [rip + int_2403cc]
	cmp eax, 105
	jb .L7a670
	vmovss xmm0, dword ptr [rip + int_2405cc]
.L7a670:
	vucomiss xmm0, dword ptr [rbp - 172]
	jbe .L7a699
	vmovss xmm1, dword ptr [rip + int_23fd94]
	vmovss xmm0, dword ptr [r14 + 120]
	vaddss xmm1, xmm1, dword ptr [r12 + 120]
	vucomiss xmm0, xmm1
	ja .L7a8da
.L7a699:
	lea rdi, [rbp - 336]
	lea rsi, [rbp - 236]
	vmovss dword ptr [rbp - 408], xmm2
	call setup_camera_aim_ray
	vmovss xmm1, dword ptr [rbp - 332]
	vmovss xmm2, dword ptr [rbp - 328]
	vmovss xmm0, dword ptr [rbp - 336]
	vmovss xmm4, dword ptr [rip + int_2402d4]
	vmovss dword ptr [rbp - 448], xmm1
	vmovss xmm1, dword ptr [rbp - 324]
	vmovss dword ptr [rbp - 176], xmm2
	vmovss xmm2, dword ptr [rbp - 320]
	vmovss dword ptr [rbp - 104], xmm0
	vmovss dword ptr [rbp - 360], xmm1
	vmovss xmm1, dword ptr [rbp - 316]
	vmovss dword ptr [rbp - 432], xmm2
	vmovss dword ptr [rbp - 428], xmm1
.L7a719:
	vmovss xmm0, dword ptr [rip + bodyguards_int_240924]
	vucomiss xmm0, xmm4
	jbe .L7a8da
	vmovaps xmm0, xmm4
	lea rdi, [rbp - 208]
	lea rsi, [rbp - 48]
	vmovss dword ptr [rbp - 96], xmm4
	call find_point_on_trail_behind
	vmovss xmm4, dword ptr [rbp - 96]
	test eax, eax
	je .L7a8da
	vmovss xmm1, dword ptr [rbp - 204]
	vmovss xmm0, dword ptr [rbp - 208]
	vmovss xmm5, dword ptr [rbp - 200]
	vsubss xmm2, xmm5, dword ptr [rbp - 176]
	vmovss dword ptr [rbp - 420], xmm1
	vsubss xmm1, xmm1, dword ptr [rbp - 448]
	vmovss dword ptr [rbp - 424], xmm0
	vsubss xmm0, xmm0, dword ptr [rbp - 104]
	vmulss xmm3, xmm1, dword ptr [rbp - 432]
	vfmadd231ss xmm3, xmm0, dword ptr [rbp - 360]
	vmulss xmm1, xmm1, xmm1
	vfmadd231ss xmm3, xmm2, dword ptr [rbp - 428]
	vfmadd231ss xmm1, xmm0, xmm0
	vfmadd231ss xmm1, xmm2, xmm2
	vsqrtss xmm0, xmm1, xmm1
	vmulss xmm0, xmm0, dword ptr [rip + int_240138]
	vucomiss xmm3, xmm0
	jbe .L7a7da
	vmovss xmm0, dword ptr [rip + int_240b08]
	vucomiss xmm0, dword ptr [rbp - 172]
	ja .L7a806
.L7a7da:
	lea rdi, [rbp - 208]
	lea rsi, [rbp - 48]
	mov rdx, r12
	vmovss dword ptr [rbp - 416], xmm5
	call is_spawn_spot_clear
	vmovss xmm0, dword ptr [rbp - 416]
	vmovss xmm4, dword ptr [rbp - 96]
	test eax, eax
	jne .L7a826
.L7a806:
	vaddss xmm4, xmm4, dword ptr [rip + int_23fd18]
	jmp .L7a719
.L7a813:
	mov rax, qword ptr [rbx + 40]
	or rax, qword ptr [rbx + 32]
	je .L7a42d
	jmp .L7a5b2
.L7a826:
	vaddss xmm0, xmm0, dword ptr [rip + int_240138]
	vmovss xmm1, dword ptr [rbp - 48]
	vmovss dword ptr [rbp - 104], xmm0
	vbroadcastss xmm0, dword ptr [rip + int_2402b4]
	vxorps xmm0, xmm1, xmm0
	vmovss xmm1, dword ptr [rbp - 44]
	call atan2_approx
	vmovaps xmm3, xmm0
	vmovss xmm0, dword ptr [rbp - 424]
	vmovss xmm1, dword ptr [rbp - 420]
	vmovss xmm2, dword ptr [rbp - 104]
	mov rdi, rbx
	call set_entity_position
	mov rdi, r14
	call is_entity_vehicle
	test eax, eax
	je .L7a8a6
	vmovss xmm0, dword ptr [rbp - 408]
	mov edi, NATIVE_SET_VEHICLE_FORWARD_SPEED
	mov rsi, rbx
	vminss xmm0, xmm0, dword ptr [rip + int_23ff6c]
	vmovd ecx, xmm0
	push 4
	pop rdx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
.L7a8a6:
	vxorps xmm0, xmm0, xmm0
	lea rdi, [rip + aConvoyCarDWasD]
	mov esi, r13d
	vmovaps xmmword ptr [rbx + 32], xmm0
	mov eax, dword ptr [rip + menu_frame_counter]
	vcvttss2si edx, dword ptr [rbp - 172]
	vcvttss2si ecx, dword ptr [rbp - 96]
	mov dword ptr [rbx + 52], eax
	xor eax, eax
	mov byte ptr [rbx + 58], 0
	call write_log_line
.L7a8da:
	inc qword ptr [rbp - 352]
	inc r13
	jmp .L7a113
.L7a8e9:
	cmp qword ptr [rbp - 456], 0
	mov eax, dword ptr [rbp - 108]
	mov dword ptr [rip + convoy_follower_count], eax
	jne .L7a92e
	test byte ptr [rip + bodyguards_byte_2eeac8], 1
	je .L7a92e
	cmp dword ptr [rbp - 108], 0
	jne .L7a92e
	cmp dword ptr [rip + convoy_pending_car_slot], 0
	jne .L7a92e
	cmp dword ptr [rip + convoy_car_count], 0
	jne .L7a92e
	mov byte ptr [rip + bodyguards_byte_2eeac8], 0
	mov dword ptr [rip + int_2eea74], 0
.L7a92e:
	cmp byte ptr [rbp - 72], 0
	mov r13, qword ptr [rbp - 168]
	je .L7aa02
	mov r14, qword ptr [rip + convoy_leader_trail]
	lea rbx, [rbp - 336]
	mov rdi, r12
	mov rsi, rbx
	mov r15d, dword ptr [r14 + 768]
	vzeroupper
	call get_entity_coords_2d
	vmovss xmm0, dword ptr [rbx]
	test r15, r15
	je .L7a9cc
	lea eax, [r15 - 1]
	vmovss xmm1, dword ptr [rbp - 332]
	and eax, 63
	imul rax, rax, 12
	vsubss xmm3, xmm1, dword ptr [r14 + rax + 4]
	vsubss xmm2, xmm0, dword ptr [r14 + rax]
	vmulss xmm3, xmm3, xmm3
	vfmadd231ss xmm3, xmm2, xmm2
	vucomiss xmm3, dword ptr [rip + int_23fc24]
	ja .L7a9d4
	jmp .L7aa02
.L7a9a0:
	xor eax, eax
	lea rcx, [rip + convoy_car_records]
	vxorps xmm0, xmm0, xmm0
	mov dword ptr [rip + convoy_follow_speed], r15d
.L7a9b4:
	cmp rax, 512
	je .L7a014
	vmovaps xmmword ptr [rax + rcx + 32], xmm0
	add rax, 64
	jmp .L7a9b4
.L7a9cc:
	vmovss xmm1, dword ptr [rbp - 332]
.L7a9d4:
	lea eax, [r15 + 1]
	and r15d, 63
	mov dword ptr [r14 + 768], eax
	imul rax, r15, 12
	vmovss dword ptr [r14 + rax], xmm0
	vmovss dword ptr [r14 + rax + 4], xmm1
	vmovss xmm0, dword ptr [r12 + 120]
	vmovss dword ptr [r14 + rax + 8], xmm0
.L7aa02:
	mov eax, dword ptr [rip + menu_frame_counter]
	xor edx, edx
	push 30
	pop rcx
	div ecx
	mov r15d, dword ptr [rbp - 60]
	cmp edx, 17
	setne al
	mov ecx, r15d
	not cl
	test cl, al
	jne .L7ac44
	and dword ptr [rbp - 48], 0
	lea rbx, [rbp - 336]
	vxorps xmm0, xmm0, xmm0
	mov edi, NATIVE_GET_PARTNER_PED
	xor esi, esi
	xor edx, edx
	mov dword ptr [rbp - 116], 9
	xor r14d, r14d
	mov rcx, rbx
	vmovups ymmword ptr [rbx], ymm0
	vmovups ymmword ptr [rbp - 208], ymm0
	vzeroupper
	call call_native_with_result
	mov rdi, rbx
	call get_entity_from_handle
	mov rbx, rax
	test rax, rax
	je .L7aab6
	lea r14, [rbp - 208]
	lea rdi, [rbp - 336]
	mov rsi, r14
	call get_ped_vehicle
	mov rax, qword ptr [r14 + 8]
	or rax, qword ptr [r14]
	je .L7aa9f
	lea rdi, [rbp - 208]
	call get_entity_from_handle
	mov r14, rax
	jmp .L7aaa2
.L7aa9f:
	xor r14d, r14d
.L7aaa2:
	lea rdi, [rbp - 336]
	lea rsi, [rbp - 48]
	lea rdx, [rbp - 116]
	call get_vehicle_model_class_values
.L7aab6:
	test r15b, r15b
	jne .L7aafd
	cmp dword ptr [rip + bodyguards_int_2eed68], 0
	je .L7aafd
	cmp dword ptr [rip + int_2eea74], 0
	mov rdx, qword ptr [rbp - 72]
	sete al
	xor dl, 1
	cmp r14, r12
	sete cl
	or cl, dl
	or cl, al
	jne .L7aafd
	mov rdi, r14
	call is_entity_vehicle
	test eax, eax
	je .L7aafd
	mov rdi, r14
	mov rsi, rbx
	call is_ped_vehicle_driver
	mov r14d, eax
	jmp .L7ab00
.L7aafd:
	xor r14d, r14d
.L7ab00:
	test rbx, rbx
	mov bl, byte ptr [rip + convoy_trail_flag]
	sete al
	test bl, bl
	sete cl
	or cl, al
	jne .L7ab40
	lea rsi, [rip + bodyguards_block_2eed40]
	lea rdi, [rbp - 336]
	call are_handles_equal
	xor ecx, ecx
	test eax, eax
	je .L7ab42
	cmp dword ptr [rbp - 48], 211
	jne .L7ab42
	cmp dword ptr [rbp - 116], 3
	setb cl
	jmp .L7ab42
.L7ab40:
	xor ecx, ecx
.L7ab42:
	test r14b, r14b
	je .L7ac01
	test cl, cl
	jne .L7ab62
	mov eax, dword ptr [rip + menu_frame_counter]
	sub eax, dword ptr [rip + bodyguards_int_2eed60]
	cmp eax, 150
	ja .L7ab89
.L7ab62:
	cmp byte ptr [rip + bodyguards_byte_2eed65], 0
	je .L7ac44
	lea rdi, [rbp - 400]
	call get_entity_speed
	vucomiss xmm0, dword ptr [rip + int_23fd10]
	jbe .L7ac44
.L7ab89:
	call has_free_task_slots
	test eax, eax
	je .L7ac44
	lea rbx, [rbp - 336]
	lea r14, [rbp - 208]
	lea rdx, [rbp - 400]
	mov rdi, rbx
	mov rsi, r14
	call task_convoy_follow
	vmovaps xmm0, xmmword ptr [rbx]
	vmovaps xmm1, xmmword ptr [r14]
	mov byte ptr [rip + bodyguards_byte_2eed65], al
	mov rsi, qword ptr [rbx]
	lea rdi, [rip + aConvoyCompanio]
	vmovaps xmmword ptr [rip + bodyguards_block_2eed50], xmm1
	vmovaps xmmword ptr [rip + bodyguards_block_2eed40], xmm0
	mov byte ptr [rip + convoy_trail_flag], 1
	mov eax, dword ptr [rip + menu_frame_counter]
	mov edx, dword ptr [rbp - 48]
	mov ecx, dword ptr [rbp - 116]
	mov dword ptr [rip + bodyguards_int_2eed60], eax
	xor eax, eax
	call write_log_line
	jmp .L7ac44
.L7ac01:
	test bl, bl
	je .L7ac44
	test cl, cl
	je .L7ac3d
	and qword ptr [rsp], 0
	mov rdx, qword ptr [rbp - 336]
	mov rcx, qword ptr [rbp - 328]
	push 4
	pop rsi
	mov edi, NATIVE_CLEAR_PED_TASKS
	xor r8d, r8d
	xor r9d, r9d
	call call_native_with_arguments
	lea rdi, [rip + aConvoyCompanio_0]
	xor eax, eax
	call write_log_line
.L7ac3d:
	mov byte ptr [rip + convoy_trail_flag], 0
.L7ac44:
	cmp dword ptr [rip + is_menu_open], 0
	push 15
	pop rcx
	je .L7ac6f
	mov eax, dword ptr [rip + menu_page_number]
	cmp eax, 159
	jne .L7ac6f
	mov eax, dword ptr [rip + menu_frame_counter]
	xor edx, edx
	div ecx
	cmp edx, 4
	sete al
	jmp .L7ac71
.L7ac6f:
	xor eax, eax
.L7ac71:
	test al, al
	jne .L7ac7e
	cmp dword ptr [rip + has_no_convoy_cars], 0
	je .L7acea
.L7ac7e:
	mov edi, dword ptr [rip + bodyguards_int_2cb0c4]
	vzeroupper
	call get_catalog_group_text
	mov esi, dword ptr [rbp - 108]
	lea rdi, [rip + bodyguards_data_2cb0e0]
	mov rbx, rax
	call append_number
	lea rdi, [rip + a8Cars]
	mov r14, rax
	call translate_text
	mov rdi, r14
	mov rsi, rax
	call append_string
	cmp dword ptr [rip + has_no_convoy_cars], 0
	je .L7accd
	lea rdi, [rip + bodyguards_data_2cb0e0]
	call set_game_text_translated
.L7accd:
	lea rdi, [rip + bodyguards_data_2cb120]
	lea rsi, [rip + bodyguards_data_2cb14f]
	mov rdx, rbx
	call copy_utf8_string
	and dword ptr [rip + has_no_convoy_cars], 0
.L7acea:
	mov eax, r13d
	vxorps xmm0, xmm0, xmm0
	and eax, -2
	vmovups ymmword ptr [rbp - 208], ymm0
	cmp eax, 2
	jne .L7ad8b
	lea rbx, [rbp - 336]
	mov edi, NATIVE_GET_LAST_DRIVEN_VEHICLE
	xor esi, esi
	xor edx, edx
	mov rcx, rbx
	vmovups ymmword ptr [rbx], ymm0
	vzeroupper
	call call_native_guarded
	mov rdi, rbx
	call get_entity_from_handle
	and qword ptr [rbp - 48], 0
	test rax, rax
	je .L7ae53
	lea rsi, [rbp - 48]
	mov rdi, rax
	mov rbx, rax
	call get_entity_coords_2d
	mov rdi, rbx
	call is_entity_vehicle
	test eax, eax
	je .L7ae0f
	and qword ptr [rsp], 0
	mov rdx, qword ptr [rbp - 336]
	mov rcx, qword ptr [rbp - 328]
	push 2
	pop rsi
	mov edi, NATIVE_IS_VEHICLE_ATTACHED_TO_TRAILER
	xor r8d, r8d
	xor r9d, r9d
	call call_native_with_arguments
	mov r14, rax
	and r14b, 1
	jmp .L7ae12
.L7ad8b:
	cmp dword ptr [rip + bodyguards_int_2eed70], 0
	je .L7b001
	lea rdi, [rip + convoy_last_leader_pose]
	vzeroupper
	call get_entity_from_handle
	test rax, rax
	je .L7affa
	mov rdi, rax
	mov rbx, rax
	call is_entity_vehicle
	test eax, eax
	je .L7affa
	lea rdi, [rip + bodyguards_data_2eed88]
	call get_entity_from_handle
	test rax, rax
	je .L7affa
	mov eax, dword ptr [rip + bodyguards_int_2eed70]
	cmp eax, 2
	je .L7aef0
	cmp eax, 1
	jne .L7af3a
	mov rdi, rbx
	call has_vehicle_attached_part
	test eax, eax
	je .L7b789
	mov dword ptr [rip + bodyguards_int_2eed70], 2
	jmp .L7b001
.L7ae0f:
	xor r14d, r14d
.L7ae12:
	mov rdi, rbx
	call is_entity_vehicle
	test eax, eax
	je .L7ae53
	vmovss xmm1, dword ptr [rbp - 44]
	vmovss xmm0, dword ptr [rbp - 48]
	vsubss xmm0, xmm0, dword ptr [rbp - 236]
	vmovss dword ptr [rbp - 224], xmm1
	vsubss xmm1, xmm1, dword ptr [rbp - 232]
	vmulss xmm1, xmm1, xmm1
	vfmadd231ss xmm1, xmm0, xmm0
	vucomiss xmm1, dword ptr [rip + int_24076c]
	jbe .L7ae7f
.L7ae53:
	lea rbx, [rip + aTowingGetInThe]
.L7ae5a:
	mov rdi, rbx
	call translate_text
	mov rdi, rax
	call set_game_text_translated
	mov rdi, rbx
	call translate_text
	mov rdi, rax
	call show_refusal_message
	jmp .L7b001
.L7ae7f:
	cmp r13d, 3
	jne .L7aecd
	test r14b, r14b
	je .L7afd3
	and qword ptr [rsp], 0
	mov rdx, qword ptr [rbp - 336]
	mov rcx, qword ptr [rbp - 328]
	push 2
	pop rsi
	mov edi, NATIVE_DETACH_VEHICLE_FROM_TRAILER
	xor r8d, r8d
	xor r9d, r9d
	call call_native_with_arguments
	lea rdi, [rip + aTrailerDetache]
	call translate_text
	mov rdi, rax
	call set_game_text_translated
	jmp .L7afc9
.L7aecd:
	cmp dword ptr [rip + bodyguards_int_2eed70], 0
	setne al
	or r14b, al
	cmp r14b, 1
	jne .L7b74b
	lea rbx, [rip + aATrailerIsCoup]
	jmp .L7ae5a
.L7aef0:
	vmovups ymm0, ymmword ptr [rip + convoy_last_leader_pose]
	lea rsi, [rbp - 336]
	vmovups ymmword ptr [rsi], ymm0
	and qword ptr [rsi + 32], 0
	push 5
	pop rdx
	lea rcx, [rbp - 208]
	mov edi, NATIVE_ATTACH_VEHICLE_TO_TRAILER
	vzeroupper
	call call_native_guarded
	mov eax, dword ptr [rip + menu_frame_counter]
	mov dword ptr [rip + convoy_step_started_at], eax
	mov dword ptr [rip + bodyguards_int_2eed70], 3
	jmp .L7b001
.L7af3a:
	mov eax, dword ptr [rip + menu_frame_counter]
	sub eax, dword ptr [rip + convoy_step_started_at]
	cmp eax, 15
	jb .L7b001
	and qword ptr [rsp], 0
	mov rdx, qword ptr [rip + convoy_last_leader_pose]
	mov rcx, qword ptr [rip + bodyguards_data_2eed80]
	push 2
	pop rsi
	mov edi, NATIVE_IS_VEHICLE_ATTACHED_TO_TRAILER
	xor r8d, r8d
	xor r9d, r9d
	call call_native_with_arguments
	mov rbx, rax
	mov rsi, qword ptr [rip + convoy_last_leader_pose]
	mov rdx, qword ptr [rip + bodyguards_data_2eed88]
	lea rax, [rip + aThisTrailerDoe]
	lea r14, [rip + aTrailerCoupled]
	lea rdi, [rip + aR46bTowAttachX]
	mov ecx, ebx
	and ecx, 1
	cmove r14, rax
	xor eax, eax
	call write_log_line
	mov rdi, r14
	call translate_text
	mov rdi, rax
	call set_game_text_translated
	and ebx, 1
	jne .L7afc9
	lea rdi, [rip + aThisTrailerDoe]
	jmp .L7afed
.L7afc9:
	push 3
	pop rdi
	call play_ui_sound
	jmp .L7affa
.L7afd3:
	lea rbx, [rip + aNoTrailerOnThi]
	mov rdi, rbx
	call translate_text
	mov rdi, rax
	call set_game_text_translated
	mov rdi, rbx
.L7afed:
	call translate_text
	mov rdi, rax
	call show_refusal_message
.L7affa:
	and dword ptr [rip + bodyguards_int_2eed70], 0
.L7b001:
	lea eax, [r13 - 16]
	cmp eax, 5
	ja .L7b0e0
	mov edi, GAME_E0DBCB0
	vzeroupper
	call read_game_global_pointer
	vmovss xmm0, dword ptr [rbp - 236]
	test rax, rax
	je .L7b02f
	vmovss xmm1, dword ptr [rax + 80]
	jmp .L7b033
.L7b02f:
	vxorps xmm1, xmm1, xmm1
.L7b033:
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x71,0xb9,0x05,0x3c,0x4d,0x1c,0x00
.else
	.byte 0xc4,0xe2,0x71,0xb9,0x05,0x85,0x50,0x1c,0x00
.endif
	vmovss dword ptr [rbp - 336], xmm0
	vmovss xmm0, dword ptr [rbp - 232]
	test rax, rax
	je .L7b05e
	vmovss xmm1, dword ptr [rax + 84]
	vmovss dword ptr [rbp - 240], xmm1
.L7b05e:
	vmovss xmm1, dword ptr [rbp - 240]
	lea rax, [rip + bodyguards_data_279df0]
	lea rcx, [rip + bodyguards_data_224ba0]
	lea rbx, [rbp - 336]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x71,0xb9,0x05,0xf4,0x4c,0x1c,0x00
.else
	.byte 0xc4,0xe2,0x71,0xb9,0x05,0x3d,0x50,0x1c,0x00
.endif
	mov r14, qword ptr [rax + 8*r13 - 128]
	imul rax, r13, 48
	vmovss xmm1, dword ptr [rbp - 228]
	mov rdi, qword ptr [rax + rcx - 568]
	vmovss dword ptr [rbx + 4], xmm0
	vmovss dword ptr [rbx + 8], xmm1
	call translate_text
	mov rdi, r14
	mov rsi, rbx
	xor edx, edx
	xor ecx, ecx
	mov r8, rax
	call queue_object_spawn
	test eax, eax
	je .L7b0cc
	push 3
	pop rdi
	call play_ui_sound
	jmp .L7b0e0
.L7b0cc:
	lea rdi, [rip + aSpawnQueueBusy]
	call translate_text
	mov rdi, rax
	call show_refusal_message
.L7b0e0:
	cmp r13d, 4
	vxorps xmm0, xmm0, xmm0
	setne al
	vmovups ymmword ptr [rbp - 208], ymm0
	test byte ptr [rbp - 61], al
	jne .L7b12c
	test r15b, r15b
	jne .L7b10d
	vzeroupper
	call stop_running_animations
	push 3
	pop rdi
	call play_ui_sound
.L7b10d:
	push 1
	pop rbx
.L7b110:
	mov edi, dword ptr [rip + parked_animation_count]
	test edi, edi
	je .L7b20f
	dec edi
	mov esi, ebx
	vzeroupper
	call remove_parked_animation
	jmp .L7b110
.L7b12c:
	cmp r13d, 64
	jl .L7b20f
	add r13d, -64
	cmp r13d, dword ptr [rip + guard_list_row_count]
	jge .L7b20f
	mov ecx, r13d
	mov rax, qword ptr [rip + guard_list_rows]
	mov r14d, dword ptr [rip + animation_request_state]
	imul rcx, rcx, 88
	cmp r14d, 2
	vmovups xmm0, xmmword ptr [rax + rcx]
	setge al
	cmp dword ptr [rip + data_2e2d44], 0
	sete cl
	and cl, al
	vmovaps xmmword ptr [rbp - 336], xmm0
	cmp cl, 1
	jne .L7b1ea
	mov r15d, dword ptr [rip + animation_run_stage]
	mov rsi, qword ptr [rip + animated_ped_handles]
	lea rbx, [rbp - 336]
	mov eax, r15d
	sar eax, 31
	andn r12d, eax, r15d
	inc r12
.L7b1a4:
	dec r12
	je .L7b1ea
	mov rdi, rbx
	lea r13, [rsi + 16]
	vzeroupper
	call are_handles_equal
	mov rsi, r13
	test eax, eax
	je .L7b1a4
	cmp r14d, 2
	jne .L7b77f
	cmp dword ptr [rip + paired_animation_index], 0
	jne .L7b77f
	cmp r15d, 1
	je .L7b77f
	call park_running_animations
	call stop_running_animations
.L7b1ea:
	lea rdi, [rbp - 336]
	vzeroupper
	call find_parked_animation_index
	test eax, eax
	js .L7b207
	push 1
	pop rsi
	mov edi, eax
	call remove_parked_animation
.L7b207:
	push 4
	pop rdi
	call play_ui_sound
.L7b20f:
	mov eax, dword ptr [rip + menu_frame_counter]
	xor edx, edx
	push 30
	pop rcx
	div ecx
	cmp edx, 17
	jne .L7b2f5
	mov ebx, dword ptr [rip + parked_animation_count]
	lea r14, [rbp - 336]
	push 5
	pop r15
	lea r12, [rbp - 208]
.L7b23d:
	test ebx, ebx
	jle .L7b2f5
	mov rax, qword ptr [rip + parked_animation_list]
	dec rbx
	mov ecx, ebx
	shl rcx, 6
	mov rdx, qword ptr [rax + rcx]
	lea r13, [rax + rcx]
	mov rdi, r13
	mov qword ptr [rbp - 336], rdx
	mov rdx, qword ptr [rax + rcx + 8]
	mov qword ptr [rbp - 328], rdx
	vpmovzxdq xmm0, qword ptr [rax + rcx + 16]
	and qword ptr [rbp - 208], 0
	vmovdqa xmmword ptr [rbp - 320], xmm0
	mov qword ptr [rbp - 304], 1
	vzeroupper
	call get_entity_from_handle
	test rax, rax
	je .L7b2b5
	mov edi, NATIVE_IS_ENTITY_PLAYING_ANIM
	mov rsi, r14
	mov edx, r15d
	mov rcx, r12
	call call_native_guarded
.L7b2b5:
	test byte ptr [rbp - 208], 1
	jne .L7b2eb
	mov rdi, r13
	call get_entity_from_handle
	test rax, rax
	je .L7b2dd
	mov al, byte ptr [r13 + 28]
	inc al
	mov byte ptr [r13 + 28], al
	cmp al, 2
	jb .L7b23d
.L7b2dd:
	mov edi, ebx
	xor esi, esi
	call remove_parked_animation
	jmp .L7b23d
.L7b2eb:
	mov byte ptr [r13 + 28], 0
	jmp .L7b23d
.L7b2f5:
	cmp dword ptr [rip + is_menu_open], 0
	je .L7b588
	mov eax, dword ptr [rip + menu_page_number]
	cmp eax, 161
	jne .L7b588
	cmp dword ptr [rip + has_parked_animations_changed], 0
	je .L7b573
.L7b320:
	xor r14d, r14d
	xor r13d, r13d
	xor ebx, ebx
	mov dword ptr [rip + has_parked_animations_changed], 0
.L7b332:
	cmp dword ptr [rip + animation_request_state], 2
	movsxd r15, r14d
	jl .L7b46d
	cmp dword ptr [rip + data_2e2d44], 0
	jne .L7b46d
	movsxd rax, dword ptr [rip + animation_run_stage]
	cmp rbx, rax
	jge .L7b46d
	cmp r14d, 40
	jge .L7b46d
	mov rdi, qword ptr [rip + animated_ped_handles]
	mov r12, qword ptr [rip + guard_list_rows]
	add rdi, r13
	vzeroupper
	call get_entity_from_handle
	test rax, rax
	je .L7b461
	mov rdi, qword ptr [rip + animated_ped_handles]
	add rdi, r13
	call is_playing_menu_animation
	test eax, eax
	je .L7b461
	mov rax, qword ptr [rip + animated_ped_handles]
	mov qword ptr [rbp - 96], r14
	imul r14, r15, 88
	mov rdx, qword ptr [rip + guard_list_rows]
	mov rcx, qword ptr [rax + r13]
	lea rsi, [rax + r13]
	lea rdi, [r12 + r14 + 16]
	mov qword ptr [rdx + r14], rcx
	mov rax, qword ptr [rax + r13 + 8]
	mov qword ptr [rdx + r14 + 8], rax
	lea rdx, [rbp - 144]
	call write_occupant_name
	mov rdi, rax
	lea rsi, [rip + data_2655e6]
	call append_string
	mov r12, rax
	movsxd rax, dword ptr [rip + paired_animation_index]
	mov r15, qword ptr [rip + guard_list_rows]
	cmp rax, 11
	setge cl
	test rax, rax
	sete dl
	or dl, cl
	jne .L7b42a
	shl rax, 4
	lea rcx, [rip + data_224d80]
	mov rdi, qword ptr [rax + rcx - 8]
	call translate_text
	mov rdx, rax
	jmp .L7b44d
.L7b42a:
	test r13, r13
	setne al
	cmp dword ptr [rip + animation_primary_id], 0
	setne cl
	and cl, al
	movzx eax, cl
	imul rdx, rax, 30
	lea rax, [rip + animation_status_names]
	add rdx, rax
.L7b44d:
	lea rsi, [r15 + r14 + 87]
	mov rdi, r12
	call copy_utf8_string
	mov r14, qword ptr [rbp - 96]
	inc r14d
.L7b461:
	inc rbx
	add r13, 16
	jmp .L7b332
.L7b46d:
	mov ebx, dword ptr [rip + parked_animation_count]
	imul r14, r15, 88
	mov r12, r15
	shl r12, 32
	mov r13, rbx
	add r14, 87
	shl r13, 6
	add r13, -64
.L7b48d:
	mov rax, qword ptr [rip + guard_list_rows]
	test ebx, ebx
	jle .L7b51e
	cmp r15, 40
	jge .L7b51e
	mov rdx, qword ptr [rip + parked_animation_list]
	lea rdi, [rax + r14 - 71]
	mov rcx, qword ptr [rdx + r13]
	lea rsi, [rdx + r13]
	mov qword ptr [rdi - 16], rcx
	mov rax, qword ptr [rdx + r13 + 8]
	lea rdx, [rbp - 144]
	mov qword ptr [rdi - 8], rax
	vzeroupper
	call write_occupant_name
	mov rdi, rax
	lea rsi, [rip + data_2655e6]
	call append_string
	mov rsi, qword ptr [rip + guard_list_rows]
	mov rcx, qword ptr [rip + parked_animation_list]
	mov rdi, rax
	add rsi, r14
	lea rdx, [rcx + r13 + 29]
	call copy_utf8_string
	mov eax, 3607063905
	inc r15
	add r13, -64
	dec ebx
	add r14, 88
	lea r12, [rax + r12 + 687903391]
	jmp .L7b48d
.L7b51e:
	sar r12, 32
	xor edx, edx
	mov ecx, r15d
.L7b527:
	cmp rdx, r12
	jge .L7b54b
	imul rsi, rdx, 88
	lea rsi, [rax + rsi + 16]
.L7b535:
	movzx edi, byte ptr [rsi]
	test edi, edi
	je .L7b546
	imul ecx, ecx, 31
	inc rsi
	add ecx, edi
	jmp .L7b535
.L7b546:
	inc rdx
	jmp .L7b527
.L7b54b:
	mov eax, dword ptr [rip + guard_list_row_count]
	cmp eax, r15d
	jne .L7b55e
	cmp ecx, dword ptr [rip + bodyguards_int_2eedb0]
	je .L7b588
.L7b55e:
	mov dword ptr [rip + guard_list_row_count], r15d
	mov dword ptr [rip + bodyguards_int_2eedb0], ecx
	inc dword ptr [rip + game_native_call_count]
	jmp .L7b588
.L7b573:
	mov eax, dword ptr [rip + menu_frame_counter]
	xor edx, edx
	push 15
	pop rcx
	div ecx
	test edx, edx
	je .L7b320
.L7b588:
	xor ebx, ebx
	cmp dword ptr [rip + integrity_block_frame], 0
	je .L7b724
.L7b597:
	mov eax, dword ptr [rip + bodyguards_int_2eedb8]
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [rbp - 208], ymm0
	test eax, eax
	je .L7b60c
	cmp ebx, eax
	jne .L7b5cb
	lea rsi, [rip + convoy_tracked_vehicle]
	lea rdi, [rbp - 144]
	vzeroupper
	call are_handles_equal
	test eax, eax
	jne .L7b610
.L7b5cb:
	lea rdi, [rip + convoy_tracked_vehicle]
	vzeroupper
	call get_entity_from_handle
	test rax, rax
	je .L7b605
	and qword ptr [rsp], 0
	mov rdx, qword ptr [rip + convoy_tracked_vehicle]
	mov rcx, qword ptr [rip + bodyguards_data_2eedc8]
	push 2
	pop rsi
	mov edi, NATIVE_PED_CLEAR_LOCO_MOTION
	xor r8d, r8d
	xor r9d, r9d
	call call_native_with_arguments
.L7b605:
	and dword ptr [rip + bodyguards_int_2eedb8], 0
.L7b60c:
	test ebx, ebx
	je .L7b636
.L7b610:
	lea rdi, [rbp - 144]
	vzeroupper
	call get_entity_from_handle
	test rax, rax
	je .L7b636
	mov edi, dword ptr [rax + 156]
	mov eax, GAME_CODE_41F230
	call rax
	mov r14, rax
	jmp .L7b639
.L7b636:
	xor r14d, r14d
.L7b639:
	mov rdi, r14
	vzeroupper
	call is_valid_pointer
	test eax, eax
	je .L7b712
	cmp dword ptr [rip + bodyguards_int_2eedb8], 0
	je .L7b68d
	mov eax, dword ptr [rip + menu_frame_counter]
	xor edx, edx
	push 60
	pop rcx
	div ecx
	test edx, edx
	jne .L7b712
	mov eax, dword ptr [rip + menu_frame_counter]
	sub eax, dword ptr [rip + bodyguards_int_2eedd0]
	cmp eax, 120
	jb .L7b712
	cmp dword ptr [r14 + 4276], -1
	jne .L7b712
.L7b68d:
	vmovaps xmm0, xmmword ptr [rbp - 144]
	vmovaps ymm1, ymmword ptr [rip + bodyguards_block_245080]
	movsxd rax, ebx
	lea rcx, [rip + bodyguards_data_279e20]
	lea rsi, [rbp - 336]
	mov r15d, dword ptr [rcx + 4*rax]
	vmovaps xmmword ptr [rsi], xmm0
	mov qword ptr [rsi + 16], r15
	vmovups ymmword ptr [rsi + 24], ymm1
	push 7
	pop rdx
	lea rcx, [rbp - 208]
	mov edi, NATIVE_PED_EMOTIONAL_PRESET_LOCO_MOTION
	vzeroupper
	call call_native_guarded
	vmovaps xmm0, xmmword ptr [rbp - 144]
	mov dword ptr [rip + bodyguards_int_2eedb8], ebx
	lea rdi, [rip + aR46bWalkStyleD]
	mov esi, ebx
	mov rdx, r15
	vmovups xmmword ptr [rip + convoy_tracked_vehicle], xmm0
	mov eax, dword ptr [rip + menu_frame_counter]
	mov dword ptr [rip + bodyguards_int_2eedd0], eax
	xor eax, eax
	movsxd rcx, dword ptr [r14 + 4276]
	call write_log_line
.L7b712:
	add rsp, 440
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L7b724:
	cmp dword ptr [rip + bodyguards_int_2eedb4], 0
	js .L7b597
	mov eax, dword ptr [rip + bodyguards_int_2eedb4]
	cmp eax, 16
	jg .L7b597
	mov ebx, dword ptr [rip + bodyguards_int_2eedb4]
	jmp .L7b597
.L7b74b:
	mov edi, GAME_DC27180
	call read_game_global_pointer
	xor edi, edi
	test rax, rax
	je .L7b7b1
	mov rdx, qword ptr [rax]
	mov r14, qword ptr [rax + 32]
	test rdx, rdx
	mov qword ptr [rbp - 96], rdx
	setne cl
	test r14, r14
	setne dl
	and dl, cl
	cmp dl, 1
	jne .L7b7bc
	mov edi, dword ptr [rax + 12]
	jmp .L7b7bc
.L7b77f:
	call stop_running_animations
	jmp .L7b207
.L7b789:
	mov eax, dword ptr [rip + menu_frame_counter]
	sub eax, dword ptr [rip + convoy_step_started_at]
	cmp eax, 121
	jb .L7b001
	and dword ptr [rip + bodyguards_int_2eed70], 0
	lea rbx, [rip + aTheTowBarGaveT]
	jmp .L7ae5a
.L7b7b1:
	xor r14d, r14d
	mov qword ptr [rbp - 96], 0
.L7b7bc:
	vmovss xmm0, dword ptr [rip + int_24076c]
	mov r15d, edi
	vxorps xmm1, xmm1, xmm1
	xor r12d, r12d
	mov qword ptr [rbp - 56], 0
	mov qword ptr [rbp - 160], rax
	vmovss dword ptr [rbp - 352], xmm0
.L7b7e5:
	cmp r15d, 1024
	ja .L7b90e
	cmp r12, r15
	jae .L7b90e
	mov r13d, dword ptr [rax + 8]
	vmovaps xmmword ptr [rbp - 400], xmm1
	mov ecx, dword ptr [r14 + 4*r12]
	not ecx
	test ecx, 131071
	jne .L7b8ff
	imul r13, r12
	add r13, qword ptr [rbp - 96]
	cmp r13, rbx
	je .L7b8ff
	mov rdi, r13
	call is_entity_vehicle
	test eax, eax
	je .L7b8f4
	mov rdi, r13
	call get_vehicle_seat_count
	test eax, eax
	jne .L7b8f4
	mov rdi, r13
	lea rsi, [rbp - 116]
	call get_entity_coords_2d
	vmovss xmm1, dword ptr [rbp - 112]
	vmovss xmm0, dword ptr [rbp - 116]
	vsubss xmm1, xmm1, dword ptr [rbp - 224]
	vsubss xmm0, xmm0, dword ptr [rbp - 48]
	vmulss xmm1, xmm1, xmm1
	vfmadd231ss xmm1, xmm0, xmm0
	vucomiss xmm1, dword ptr [rbp - 352]
	jae .L7b8f4
	mov rdi, r13
	lea rsi, [rbp - 400]
	vmovss dword ptr [rbp - 72], xmm1
	call get_entity_script_handle
	mov rcx, qword ptr [rbp - 392]
	mov rdx, qword ptr [rbp - 400]
	mov rax, rcx
	or rax, rdx
	je .L7b8f4
	and qword ptr [rsp], 0
	mov edi, NATIVE_IS_TRAILER_ATTACHED
	push 2
	pop rsi
	xor r8d, r8d
	xor r9d, r9d
	call call_native_with_arguments
	vxorps xmm1, xmm1, xmm1
	test al, 1
	mov rax, qword ptr [rbp - 160]
	jne .L7b8ff
	vmovaps xmm0, xmmword ptr [rbp - 400]
	vmovss xmm2, dword ptr [rbp - 72]
	mov qword ptr [rbp - 56], r13
	vmovups xmmword ptr [rip + bodyguards_data_2eed88], xmm0
	vmovss dword ptr [rbp - 352], xmm2
	jmp .L7b8ff
.L7b8f4:
	mov rax, qword ptr [rbp - 160]
	vxorps xmm1, xmm1, xmm1
.L7b8ff:
	mov r13, qword ptr [rbp - 168]
	inc r12
	jmp .L7b7e5
.L7b90e:
	cmp qword ptr [rbp - 56], 0
	je .L7b958
	vmovaps xmm0, xmmword ptr [rbp - 336]
	mov rdi, rbx
	vmovups xmmword ptr [rip + convoy_last_leader_pose], xmm0
	mov eax, dword ptr [rip + menu_frame_counter]
	mov dword ptr [rip + convoy_step_started_at], eax
	mov dword ptr [rip + bodyguards_int_2eed70], 2
	call has_vehicle_attached_part
	mov r15d, dword ptr [rbp - 60]
	test eax, eax
	je .L7b984
.L7b94b:
	push 3
	pop rdi
	call play_ui_sound
	jmp .L7b001
.L7b958:
	lea rbx, [rip + aNoFreeTrailerW]
	mov rdi, rbx
	call translate_text
	mov rdi, rax
	call set_game_text_translated
	mov rdi, rbx
	call translate_text
	mov rdi, rax
	call show_refusal_message
	jmp .L7bb62
.L7b984:
	mov edi, dword ptr [rbx + 156]
	mov eax, GAME_CODE_A9CB50
	call rax
	mov edi, GAME_E0ECDD8
	mov r14, rax
	call read_game_global_pointer
	mov edi, GAME_EA7DAC0
	mov rbx, rax
	call read_game_global_pointer
	xor ecx, ecx
	test rbx, rbx
	je .L7b9b8
	mov rdx, qword ptr [rbx + 24]
	jmp .L7b9ba
.L7b9b8:
	xor edx, edx
.L7b9ba:
	test r14, r14
	je .L7b9c6
	mov ecx, dword ptr [r14 + 736]
.L7b9c6:
	test rdx, rdx
	setne sil
	test rax, rax
	setne dil
	and dil, sil
	cmp dil, 1
	jne .L7b9fd
	mov edi, dword ptr [rbx + 20]
	test ecx, ecx
	setne sil
	cmp edi, 10000
	setb r8b
	test sil, r8b
	je .L7bb34
	xor esi, esi
	jmp .L7ba0e
.L7b9fd:
	test rax, rax
	sete sil
	xor edi, edi
	test ecx, ecx
	je .L7bb34
.L7ba0e:
	mov edi, edi
	xor r8d, r8d
.L7ba13:
	cmp rdi, r8
	je .L7bb34
	mov r9d, dword ptr [rdx + 4*r8]
	test r9, r9
	sete r10b
	or r10b, sil
	test r10b, 1
	jne .L7ba4b
	cmp qword ptr [rax + r9], GAME_A5167A0
	jne .L7ba4b
	cmp dword ptr [rax + r9 + 28], ecx
	jne .L7ba4b
	mov r9, qword ptr [rax + r9 + 16]
	test r9, r9
	jne .L7ba50
.L7ba4b:
	inc r8
	jmp .L7ba13
.L7ba50:
	mov r14, qword ptr [r9 + 48]
	mov eax, dword ptr [r9 + 40]
	test r14, r14
	sete cl
	cmp eax, 4096
	setae dl
	or dl, cl
	jne .L7bb34
	mov r15d, eax
	xor r12d, r12d
.L7ba74:
	cmp r12, r15
	je .L7bb34
	mov edi, dword ptr [r14 + 4*r12]
	call find_vehicle_model_info
	test rax, rax
	je .L7bab7
	mov r13, qword ptr [rax + 80]
	mov rbx, rax
	test r13, r13
	je .L7bab7
	cmp byte ptr [rbx + 25], 1
	jne .L7bab7
	mov rdi, rbx
	call get_model_info_type_hash
	cmp eax, 2371915761
	jne .L7bab7
	mov ecx, dword ptr [rbx + 72]
	cmp ecx, 255
	jbe .L7bac3
.L7bab7:
	mov r13, qword ptr [rbp - 168]
	inc r12
	jmp .L7ba74
.L7bac3:
	movzx eax, byte ptr [rbx + 113]
	mov ecx, ecx
.L7bac9:
	cmp rax, rcx
	jae .L7bab7
	cmp dword ptr [r13 + 4*rax], 115
	lea rax, [rax + 1]
	jne .L7bac9
	mov ebx, dword ptr [r14 + 4*r12]
	mov r13, qword ptr [rbp - 168]
	test rbx, rbx
	je .L7bb34
	and qword ptr [rsp], 0
	mov rdx, qword ptr [rbp - 336]
	mov rcx, qword ptr [rbp - 328]
	push 3
	pop rsi
	mov edi, NATIVE_ADD_MOD_ITEM_TO_VEHICLE
	mov r8, rbx
	xor r9d, r9d
	call call_native_with_arguments
	lea rdi, [rip + aR46bTowTowBarX]
	mov rsi, rbx
	xor eax, eax
	mov dword ptr [rip + bodyguards_int_2eed70], 1
	call write_log_line
	mov r15d, dword ptr [rbp - 60]
	jmp .L7b94b
.L7bb34:
	lea rbx, [rip + aNoTowHitchHere]
	mov rdi, rbx
	call translate_text
	mov rdi, rax
	call set_game_text_translated
	mov rdi, rbx
	call translate_text
	mov rdi, rax
	call show_refusal_message
	and dword ptr [rip + bodyguards_int_2eed70], 0
.L7bb62:
	mov r15d, dword ptr [rbp - 60]
	jmp .L7b001
.L7bb6b:
	cmp dword ptr [rip + bodyguards_data_2eeadc], 0
	mov dword ptr [rip + is_spawn_request_pending], 1
	mov byte ptr [rip + is_spawn_request_busy], 1
	je .L7bbc9
	mov edi, dword ptr [rip + convoy_vehicle_choice]
	dec edi
	call request_garage_car_spawn
	mov r12, qword ptr [rbp - 56]
	test eax, eax
	jne .L7bbd9
	and dword ptr [rip + is_spawn_request_pending], 0
	and qword ptr [rip + convoy_car_count], 0
	lea rdi, [rip + aNoCarSavedInTh]
	mov byte ptr [rip + is_spawn_request_busy], 0
	call translate_text
	mov rdi, rax
	call show_refusal_message
	jmp .L79fc6
.L7bbc9:
	mov eax, dword ptr [rip + bodyguards_int_2cb0c4]
	mov dword ptr [rip + ped_model_picker_choice], eax
	mov r12, qword ptr [rbp - 56]
.L7bbd9:
	mov dword ptr [rip + convoy_pending_car_slot], 1
	call find_free_convoy_slot
	mov dword ptr [rip + convoy_current_car_index], eax
	mov eax, dword ptr [rip + menu_frame_counter]
	vmovaps xmm0, xmmword ptr [rip + current_vehicle_handle]
	mov dword ptr [rip + convoy_option_used_at], eax
	mov eax, dword ptr [rip + convoy_change_value]
	mov dword ptr [rip + bodyguards_int_2eeaec], eax
	vmovups xmmword ptr [rip + convoy_last_player_vehicle], xmm0
	vxorps xmm0, xmm0, xmm0
	vmovups xmmword ptr [rip + bodyguards_block_2eeb00], xmm0
	dec dword ptr [rip + convoy_car_count]
	and qword ptr [rip + bodyguards_data_2eeadc], 0
	jmp .L79fc6
	.size update_guards_and_convoy, . - update_guards_and_convoy
.endif

// Returns a bodyguard record, or the first one in use.
.ifndef FROM_C_get_bodyguard_slot
	.section .text.get_bodyguard_slot,"ax",@progbits
	.globl get_bodyguard_slot
	.type get_bodyguard_slot,@function
get_bodyguard_slot:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov ebx, edi
	test edi, edi
	jns .Le17a1
	xor r14d, r14d
	push 49
	pop rbx
	xor r15d, r15d
.Le177b:
	cmp r14, 49
	je .Le17a1
	mov rdi, qword ptr [rip + bodyguard_handle_list]
	add rdi, r15
	call get_entity_from_handle
	test rax, rax
	jne .Le179e
	inc r14
	add r15, 104
	jmp .Le177b
.Le179e:
	mov ebx, r14d
.Le17a1:
	mov eax, ebx
	imul rax, rax, 104
	add rax, qword ptr [rip + bodyguard_handle_list]
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size get_bodyguard_slot, . - get_bodyguard_slot
.endif

// Returns the handle entry of a bodyguard by index, or the selected one for -1.
.ifndef FROM_C_get_bodyguard_handle
	.section .text.get_bodyguard_handle,"ax",@progbits
	.globl get_bodyguard_handle
	.type get_bodyguard_handle,@function
get_bodyguard_handle:
	test edi, edi
	js .Lfb937
	mov ecx, edi
	xor eax, eax
	shl rcx, 4
	add rcx, qword ptr [rip + bodyguard_handles]
	cmp edi, 32
	cmovb rax, rcx
	ret
.Lfb937:
	movsxd rcx, dword ptr [rip + selected_spooner_index]
	xor eax, eax
	shl rcx, 4
	add rcx, qword ptr [rip + bodyguard_handles]
	cmp dword ptr [rip + selected_spooner_list], 2
	cmove rax, rcx
	ret
	.size get_bodyguard_handle, . - get_bodyguard_handle
.endif

// Tells whether an entity is one of the 32 bodyguards.
.ifndef FROM_C_is_entity_a_bodyguard
	.section .text.is_entity_a_bodyguard,"ax",@progbits
	.globl is_entity_a_bodyguard
	.type is_entity_a_bodyguard,@function
is_entity_a_bodyguard:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov r14, rdi
	xor ebx, ebx
	push 1
	pop r15
	xor r12d, r12d
.Lffcbb:
	cmp r12, 512
	je .Lffcec
	mov rdi, qword ptr [rip + bodyguard_handles]
	mov rax, qword ptr [rdi + r12 + 8]
	or rax, qword ptr [rdi + r12]
	je .Lffce3
	add rdi, r12
	call get_entity_from_handle
	cmp rax, r14
	je .Lffce9
.Lffce3:
	add r12, 16
	jmp .Lffcbb
.Lffce9:
	mov ebx, r15d
.Lffcec:
	mov eax, ebx
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size is_entity_a_bodyguard, . - is_entity_a_bodyguard
.endif

// Removes the map blip stored in a bodyguard record.
.ifndef FROM_C_release_guard_blip
	.section .text.release_guard_blip,"ax",@progbits
	.globl release_guard_blip
	.type release_guard_blip,@function
release_guard_blip:
	movsxd rcx, edi
	mov rax, qword ptr [rip + bodyguard_handle_list]
	imul rcx, rcx, 104
	lea rdi, [rax + rcx + 96]
	.byte 0xe9,0x00,0x00,0x00,0x00
	.size release_guard_blip, . - release_guard_blip
.endif

// Applies invincibility, health, armour and weapons to a bodyguard.
.ifndef FROM_C_equip_bodyguard
	.section .text.equip_bodyguard,"ax",@progbits
	.globl equip_bodyguard
	.type equip_bodyguard,@function
equip_bodyguard:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 136
	vxorps xmm0, xmm0, xmm0
	movsxd rcx, edi
	mov rax, qword ptr [rip + bodyguard_handle_list]
	mov dword ptr [rbp - 44], edx
	mov dword ptr [rbp - 48], edi
	vmovups ymmword ptr [rbp - 128], ymm0
	vmovups ymmword ptr [rbp - 160], ymm0
	mov qword ptr [rbp - 88], rcx
	imul rcx, rcx, 104
	vmovups xmm0, xmmword ptr [rsi]
	mov qword ptr [rbp - 96], rcx
	lea r12, [rax + rcx]
	vmovaps xmmword ptr [rbp - 80], xmm0
	vxorps xmm0, xmm0, xmm0
	vmovaps xmmword ptr [rbp - 64], xmm0
	mov rdx, qword ptr [rax + rcx]
	mov rcx, qword ptr [rax + rcx + 8]
	movsxd r8, dword ptr [rip + bodyguard_weapon_hash]
	and qword ptr [rsp], 0
	push 3
	pop rsi
	mov edi, NATIVE_SET_ENTITY_INVINCIBLE
	xor r9d, r9d
	vzeroupper
	call call_native_with_arguments
	mov rdi, r12
	call set_ped_hostile_flags
	cmp dword ptr [rip + bodyguard_model_hash], 0
	je .L101e1a
	call is_model_loaded
	test eax, eax
	je .L101e1a
	lea rbx, [rbp - 80]
	push 2
	pop rdx
	lea r14, [rbp - 160]
	mov edi, NATIVE_GET_PED_GROUP_INDEX
	mov rsi, rbx
	mov rcx, r14
	call call_native_guarded
	mov rax, qword ptr [r12]
	vmovaps xmm0, xmmword ptr [r14]
	mov qword ptr [rbx], rax
	mov rax, qword ptr [r12 + 8]
	mov qword ptr [rbx + 8], rax
	vmovaps xmmword ptr [rbx + 16], xmm0
	push 4
	pop rdx
	lea rcx, [rbp - 128]
	mov edi, NATIVE_SET_PED_AS_GROUP_MEMBER
	mov rsi, rbx
	call call_native_guarded
	mov rdx, qword ptr [r12]
	mov rcx, qword ptr [r12 + 8]
	and qword ptr [rsp], 0
	mov r8, qword ptr [r14]
	mov r9, qword ptr [r14 + 8]
	push 5
	pop rsi
	mov edi, NATIVE_SET_PED_CAN_TELEPORT_TO_GROUP_LEADER
	call call_native_with_arguments
.L101e1a:
	xor r15d, r15d
	lea rbx, [rbp - 80]
	push 4
	pop r14
	lea r13, [rbp - 128]
.L101e29:
	cmp r15, 11
	je .L101e70
	mov rax, qword ptr [r12]
	mov edi, NATIVE_SET_PED_COMBAT_ATTRIBUTES
	mov rsi, rbx
	mov edx, r14d
	mov rcx, r13
	mov qword ptr [rbp - 80], rax
	mov rax, qword ptr [r12 + 8]
	mov qword ptr [rbp - 72], rax
	lea rax, [rip + bodyguards_data_27145b]
	movzx eax, byte ptr [r15 + rax]
	mov qword ptr [rbp - 64], rax
	mov qword ptr [rbp - 56], 1
	call call_native_guarded
	inc r15
	jmp .L101e29
.L101e70:
	xor r15d, r15d
	lea rbx, [rbp - 80]
	push 4
	pop r14
	lea r13, [rbp - 128]
.L101e7f:
	mov rdx, qword ptr [r12]
	cmp r15d, 2
	je .L101ec4
	mov qword ptr [rbp - 80], rdx
	test r15d, r15d
	mov rax, qword ptr [r12 + 8]
	mov qword ptr [rbp - 72], rax
	push 19
	pop rax
	push 8
	pop rcx
	cmove rax, rcx
	mov edi, NATIVE_SET_PED_COMBAT_ATTRIBUTES
	mov rsi, rbx
	mov edx, r14d
	mov rcx, r13
	mov qword ptr [rbp - 64], rax
	and qword ptr [rbp - 56], 0
	call call_native_guarded
	inc r15d
	jmp .L101e7f
.L101ec4:
	mov rcx, qword ptr [r12 + 8]
	and qword ptr [rsp], 0
	xor r15d, r15d
	push 3
	pop r14
	push 2
	pop rbx
	mov edi, NATIVE_SET_PED_COMBAT_ABILITY
	mov esi, r14d
	mov r8, rbx
	xor r9d, r9d
	call call_native_with_arguments
	mov rdx, qword ptr [r12]
	mov rcx, qword ptr [r12 + 8]
	and qword ptr [rsp], 0
	push 1
	pop r13
	mov edi, NATIVE_SET_PED_COMBAT_RANGE
	mov esi, r14d
	mov r8, r13
	xor r9d, r9d
	call call_native_with_arguments
	mov rdx, qword ptr [r12]
	mov rcx, qword ptr [r12 + 8]
	and qword ptr [rsp], 0
	mov edi, NATIVE_SET_PED_COMBAT_MOVEMENT
	mov esi, r14d
	mov r8, rbx
	xor r9d, r9d
	call call_native_with_arguments
	mov rdx, qword ptr [r12]
	mov rcx, qword ptr [r12 + 8]
	and qword ptr [rsp], 0
	push 60
	pop r8
	mov edi, NATIVE_SET_PED_ACCURACY
	mov esi, r14d
	xor r9d, r9d
	call call_native_with_arguments
	mov rax, qword ptr [r12]
	lea rsi, [rbp - 80]
	mov qword ptr [rsi], rax
	mov rax, qword ptr [r12 + 8]
	mov qword ptr [rsi + 8], rax
	mov qword ptr [rsi + 16], 8
	and qword ptr [rsi + 24], 0
	push 4
	pop rbx
	lea rcx, [rbp - 128]
	mov edi, NATIVE_SET_COMBAT_FLOAT
	mov edx, ebx
	call call_native_guarded
	mov rdx, qword ptr [r12]
	mov rcx, qword ptr [r12 + 8]
	and qword ptr [rsp], 0
	mov edi, NATIVE_SET_BLOCKING_OF_NON_TEMPORARY_EVENTS
	mov esi, r14d
	mov r8, r13
	xor r9d, r9d
	call call_native_with_arguments
	mov rdx, qword ptr [r12]
	mov rcx, qword ptr [r12 + 8]
	and qword ptr [rsp], 0
	mov edi, NATIVE_SET_PED_KEEP_TASK
	mov esi, r14d
	mov r8, r13
	xor r9d, r9d
	call call_native_with_arguments
	lea r14, [rip + bodyguards_data_2406f0]
.L101fd0:
	cmp r15, 4
	je .L101ffe
	mov rdx, qword ptr [r12]
	mov rcx, qword ptr [r12 + 8]
	movzx r8d, word ptr [r15 + r14]
	and qword ptr [rsp], 0
	mov edi, NATIVE_SET_PED_CONFIG_FLAG
	mov esi, ebx
	mov r9, r13
	call call_native_with_arguments
	add r15, 2
	jmp .L101fd0
.L101ffe:
	mov edi, dword ptr [rbp - 44]
	mov rcx, qword ptr [rip + bodyguard_handle_list]
	mov r8, qword ptr [rbp - 96]
	xor eax, eax
	test edi, edi
	sete al
	add eax, eax
	mov dword ptr [rcx + r8 + 16], eax
	and dword ptr [rcx + r8 + 20], 0
	and dword ptr [rcx + r8 + 36], 0
	push 8
	pop rsi
	mov r14d, dword ptr [rbp - 48]
	mov eax, r14d
	cdq
	idiv esi
	imul eax, edx, 11
	add eax, dword ptr [rip + menu_frame_counter]
	and dword ptr [rcx + r8 + 52], 0
	mov dword ptr [rcx + r8 + 40], eax
	mov dword ptr [rcx + r8 + 28], 4294967294
	test edi, edi
	je .L1020e0
	mov rdi, r12
	call get_entity_from_handle
	test rax, rax
	je .L102077
	mov edi, dword ptr [rax + 156]
	mov eax, GAME_CODE_1EDFF60
	call rax
	mov rbx, rax
	jmp .L102079
.L102077:
	xor ebx, ebx
.L102079:
	mov rdi, rbx
	call is_valid_pointer
	test eax, eax
	je .L102090
	mov rdi, qword ptr [rbx + 24]
	call is_valid_pointer
	jmp .L102092
.L102090:
	xor eax, eax
.L102092:
	mov rsi, qword ptr [rbp - 88]
	movzx ebx, al
	lea rdi, [rip + aGuardDInventor]
	xor eax, eax
	mov rdx, rbx
	call write_log_line
	mov eax, dword ptr [rip + bodyguard_count_limit]
	test bl, bl
	je .L1020e0
	test eax, eax
	jle .L1020e0
	mov eax, dword ptr [rip + bodyguard_count_limit]
	cmp eax, 6
	jg .L1020cc
	movsxd rax, dword ptr [rip + bodyguard_count_limit]
	jmp .L1020ce
.L1020cc:
	xor eax, eax
.L1020ce:
	lea rcx, [rip + data_271470]
	mov edi, r14d
	mov esi, dword ptr [rcx + 4*rax]
	call give_guard_weapon
.L1020e0:
	add rsp, 136
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size equip_bodyguard, . - equip_bodyguard
.endif

// Releases a stored ped and removes its record from the list.
.ifndef FROM_C_release_guard_record
	.section .text.release_guard_record,"ax",@progbits
	.globl release_guard_record
	.type release_guard_record,@function
release_guard_record:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 80
	movsxd r15, edi
	mov rax, qword ptr [rip + tracked_prop_list]
	mov ebx, edi
	lea rdi, [rbp - 112]
	imul r12, r15, 72
	vmovups ymm0, ymmword ptr [rax + r12 + 8216]
	vmovups ymm1, ymmword ptr [rax + r12 + 8248]
	vmovups ymmword ptr [rdi], ymm0
	vmovups ymmword ptr [rdi + 32], ymm1
	mov rax, qword ptr [rax + r12 + 8280]
	mov qword ptr [rdi + 64], rax
	vzeroupper
	call get_entity_from_handle
	test rax, rax
	je .L1021cf
	mov rdi, rax
	mov r14, rax
	call is_ped_safe_to_use
	test eax, eax
	je .L1021cf
	mov rdi, r14
	call is_entity_script_owned
	test eax, eax
	jne .L102173
	lea rdi, [rbp - 112]
	call call_entity_task_native
.L102173:
	lea r14, [rbp - 112]
	push 2
	pop rdx
	mov edi, NATIVE_REMOVE_ALL_NO_COLLISION_ENTITIES
	mov rsi, r14
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	cmp byte ptr [r14 + 68], 0
	je .L1021af
	lea rsi, [rbp - 112]
	push 3
	pop rdx
	mov edi, NATIVE_SET_BLOCKING_OF_NON_TEMPORARY_EVENTS
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
.L1021af:
	cmp byte ptr [rbp - 43], 0
	je .L1021cf
	lea rsi, [rbp - 112]
	push 4
	pop rdx
	push 67
	pop rcx
	mov edi, NATIVE_SET_PED_CONFIG_FLAG
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
.L1021cf:
	xor eax, eax
	cmp ebx, dword ptr [rip + marked_prop_count]
	setl al
	sub dword ptr [rip + marked_prop_count], eax
	movsxd rax, dword ptr [rip + tracked_prop_count]
	mov rcx, qword ptr [rip + tracked_prop_list]
	dec rax
	lea rcx, [r12 + rcx + 8288]
	mov dword ptr [rip + tracked_prop_count], eax
.L1021ff:
	cmp r15, rax
	jge .L102228
	mov rdx, qword ptr [rcx + 64]
	inc r15
	mov qword ptr [rcx - 8], rdx
	vmovups ymm0, ymmword ptr [rcx]
	vmovups ymm1, ymmword ptr [rcx + 32]
	vmovups ymmword ptr [rcx - 40], ymm1
	vmovups ymmword ptr [rcx - 72], ymm0
	add rcx, 72
	jmp .L1021ff
.L102228:
	add rsp, 80
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
	.size release_guard_record, . - release_guard_record
.endif

// Sets relationship group and three attributes on a ped.
.ifndef FROM_C_set_ped_hostile_flags
	.section .text.set_ped_hostile_flags,"ax",@progbits
	.globl set_ped_hostile_flags
	.type set_ped_hostile_flags,@function
set_ped_hostile_flags:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 88
	mov rdx, qword ptr [rdi]
	lea rbx, [rbp - 80]
	vxorps xmm0, xmm0, xmm0
	lea r14, [rbp - 112]
	xor r12d, r12d
	mov qword ptr [rbx], rdx
	mov rcx, qword ptr [rdi + 8]
	and qword ptr [rsp], 0
	vmovups ymmword ptr [r14], ymm0
	mov qword ptr [rbx + 8], rcx
	mov qword ptr [rbx + 24], 1
	push 3
	pop rsi
	mov edi, NATIVE_SET_PED_RELATIONSHIP_GROUP_HASH
	mov r8d, 2756243228
	xor r9d, r9d
	vzeroupper
	call call_native_with_arguments
	lea r13, [rip + data_27c9f0]
	push 4
	pop r15
.L1022d6:
	cmp r12, 3
	je .L1022fd
	movzx eax, byte ptr [r12 + r13]
	mov edi, NATIVE_SET_PED_COMBAT_ATTRIBUTES
	mov rsi, rbx
	mov edx, r15d
	mov rcx, r14
	mov qword ptr [rbp - 64], rax
	call call_native_guarded
	inc r12
	jmp .L1022d6
.L1022fd:
	add rsp, 88
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size set_ped_hostile_flags, . - set_ped_hostile_flags
.endif

// Arms a bodyguard and remembers the weapon in its record.
.ifndef FROM_C_give_guard_weapon
	.section .text.give_guard_weapon,"ax",@progbits
	.globl give_guard_weapon
	.type give_guard_weapon,@function
give_guard_weapon:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	movsxd rax, edi
	mov rdi, qword ptr [rip + bodyguard_handle_list]
	mov ebx, esi
	imul r14, rax, 104
	add rdi, r14
	call give_ped_weapon_by_hash
	test eax, eax
	je .L10235b
	mov rax, qword ptr [rip + bodyguard_handle_list]
	mov dword ptr [rax + r14 + 16], 1
	mov dword ptr [rax + r14 + 32], ebx
.L10235b:
	pop rbx
	pop r14
	pop rbp
	ret
	.size give_guard_weapon, . - give_guard_weapon
.endif

// Deletes one bodyguard with its blip and clears its records.
.ifndef FROM_C_remove_bodyguard_slot
	.section .text.remove_bodyguard_slot,"ax",@progbits
	.globl remove_bodyguard_slot
	.type remove_bodyguard_slot,@function
remove_bodyguard_slot:
	xor eax, eax
	cmp edi, 31
	ja .L105f3b
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 56
	mov ecx, dword ptr [rip + scaled_bodyguard_mask]
	mov ebx, edi
	bt ecx, edi
	jae .L105f2d
	mov r15d, ebx
	mov r13, qword ptr [rip + picked_up_entity_records]
	mov rdi, qword ptr [rip + bodyguard_handles]
	imul r12, r15, 72
	mov qword ptr [rbp - 64], r15
	shl r15, 4
	add rdi, r15
	lea rax, [r13 + r12]
	mov qword ptr [rbp - 72], rax
	call get_entity_from_handle
	mov r14, qword ptr [rip + bodyguard_handles]
	test rax, rax
	je .L105de3
	lea rdi, [r13 + r12 + 2304]
	lea r13, [r14 + r15]
	mov qword ptr [rbp - 56], rax
	mov rsi, r13
	mov qword ptr [rbp - 48], rdi
	call is_same_handle
	mov r12, r15
	test eax, eax
	je .L105de6
	push 2
	pop rdx
	mov rdi, qword ptr [rbp - 56]
	mov r8, qword ptr [rbp - 48]
	mov rsi, r13
	mov ecx, ebx
	xor r9d, r9d
	call restore_entity_record
	mov r14, qword ptr [rip + bodyguard_handles]
	jmp .L105de6
.L105de3:
	mov r12, r15
.L105de6:
	mov rax, qword ptr [rbp - 72]
	vxorps xmm0, xmm0, xmm0
	add r14, r12
	vmovups xmmword ptr [rax + 2304], xmm0
	push 2
	pop rdi
	mov esi, ebx
	mov rdx, r14
	xor ecx, ecx
	call get_spawned_entity_state
	mov rdi, qword ptr [rip + bodyguard_handles]
	mov r14, rax
	add rdi, r12
	call get_entity_from_handle
	test r14, r14
	setne cl
	test rax, rax
	setne dl
	and dl, cl
	cmp dl, 1
	jne .L105ed1
	cmp byte ptr [rax + 48], 3
	jne .L105ed1
	mov rdi, rax
	call is_ped_safe_to_use
	test eax, eax
	je .L105ed1
	lea r15, [r14 + 68]
	mov rdi, r15
	call get_guard_mode_value
	test eax, eax
	je .L105ed1
	mov rsi, qword ptr [rip + bodyguard_handles]
	add rsi, r12
	push 2
	pop rdx
	mov edi, NATIVE_GET_PED_RELATIONSHIP_GROUP_HASH
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	mov rdi, r15
	mov r13, rax
	call get_guard_mode_value
	cmp eax, 1
	mov eax, 2756243228
	mov ecx, 1269650476
	cmove ecx, eax
	cmp ecx, r13d
	jne .L105ebc
	lea rdi, [rbp - 96]
	call get_player_ped
	test rax, rax
	je .L105f3c
	lea rsi, [rbp - 96]
	mov rdi, r14
	xor edx, edx
	call set_guard_combat_mode
	jmp .L105ed1
.L105ebc:
	xor eax, eax
	and dword ptr [r14 + 68], 0
	mov byte ptr [r14 + 72], al
	and word ptr [r14 + 73], 0
	mov byte ptr [r14 + 75], al
.L105ed1:
	push 1
	pop rax
	mov rdx, qword ptr [rip + bodyguard_handles]
	shlx ecx, eax, ebx
	vxorps xmm0, xmm0, xmm0
	lea rsi, [rip + spawned_ped_slot_ids]
	not ecx
	and dword ptr [rip + scaled_bodyguard_mask], ecx
	and dword ptr [rip + spawned_ped_first_mask], ecx
	and dword ptr [rip + spawned_ped_second_mask], ecx
	vmovups xmmword ptr [rdx + r12], xmm0
	mov rdx, qword ptr [rbp - 64]
	or word ptr [rsi + 2*rdx], -1
	test r14, r14
	je .L105f2d
	xor ecx, ecx
	vmovups xmmword ptr [r14], xmm0
	and dword ptr [r14 + 68], 0
	mov byte ptr [r14 + 72], cl
	and word ptr [r14 + 73], 0
	mov byte ptr [r14 + 75], cl
.L105f2d:
	add rsp, 56
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
.L105f3b:
	ret
.L105f3c:
	xor eax, eax
	jmp .L105f2d
	.size remove_bodyguard_slot, . - remove_bodyguard_slot
.endif

// Returns a record's mode byte if below three, else zero.
.ifndef FROM_C_get_guard_mode_value
	.section .text.get_guard_mode_value,"ax",@progbits
	.globl get_guard_mode_value
	.type get_guard_mode_value,@function
get_guard_mode_value:
	mov eax, dword ptr [rdi + 4]
	xor ecx, ecx
	cmp al, 3
	cmovb ecx, eax
	movzx eax, cl
	ret
	.size get_guard_mode_value, . - get_guard_mode_value
.endif

// Changes a bodyguard's relationship group according to the chosen mode.
.ifndef FROM_C_set_guard_combat_mode
	.section .text.set_guard_combat_mode,"ax",@progbits
	.globl set_guard_combat_mode
	.type set_guard_combat_mode,@function
set_guard_combat_mode:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	test rdi, rdi
	je .L106100
	lea r15, [rdi + 68]
	mov rbx, rdi
	mov r14d, edx
	mov r12, rsi
	mov rdi, r15
	call get_guard_mode_value
	cmp r14d, eax
	je .L106100
	mov rdi, rbx
	mov rsi, r12
	call is_same_handle
	test eax, eax
	je .L106109
.L106100:
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
.L106109:
	mov rdi, rbx
	call get_entity_from_handle
	test rax, rax
	je .L106100
	cmp byte ptr [rax + 48], 3
	jne .L106100
	mov rdi, rax
	call is_ped_safe_to_use
	test eax, eax
	je .L106100
	push 2
	pop rdx
	mov edi, NATIVE_GET_PED_RELATIONSHIP_GROUP_HASH
	mov rsi, rbx
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	cmp r14d, 2
	ja .L106100
	mov cl, byte ptr [rbx + 72]
	test r14d, r14d
	je .L10616c
	test cl, cl
	jne .L106155
	mov dword ptr [r15], eax
.L106155:
	cmp r14d, 1
	mov edx, 2756243228
	mov ecx, 1269650476
	mov byte ptr [rbx + 72], r14b
	cmove ecx, edx
	jmp .L106184
.L10616c:
	test cl, cl
	je .L106100
	xor edx, edx
	mov ecx, dword ptr [rbx + 68]
	and dword ptr [rbx + 68], 0
	mov byte ptr [rbx + 72], dl
	and word ptr [rbx + 73], 0
	mov byte ptr [rbx + 75], dl
.L106184:
	cmp ecx, eax
	je .L106100
	mov ecx, ecx
	push 3
	pop rdx
	mov edi, NATIVE_SET_PED_RELATIONSHIP_GROUP_HASH
	mov rsi, rbx
	xor r8d, r8d
	xor r9d, r9d
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	jmp call_native_int
	.size set_guard_combat_mode, . - set_guard_combat_mode
.endif

// Cleans up or deletes guard entries and their vehicles and logs the count.
.ifndef FROM_C_sweep_protection_detail
	.section .text.sweep_protection_detail,"ax",@progbits
	.globl sweep_protection_detail
	.type sweep_protection_detail,@function
sweep_protection_detail:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 120
	lea rbx, [rbp - 160]
	mov r15d, edx
	mov r12d, esi
	mov qword ptr [rbp - 96], rdi
	vxorps xmm0, xmm0, xmm0
	mov edi, NATIVE_GET_PARTNER_PED
	xor esi, esi
	xor edx, edx
	xor r13d, r13d
	mov rcx, rbx
	vmovups ymmword ptr [rbx], ymm0
	vzeroupper
	call call_native_guarded
	mov edi, GAME_E0DBCB0
	call read_game_global_pointer
	mov rdi, rbx
	mov qword ptr [rbp - 112], rax
	call get_entity_from_handle
	mov edi, GAME_E0ECE80
	mov qword ptr [rbp - 104], rax
	call read_game_global_pointer
	mov dword ptr [rbp - 48], 0
	test rax, rax
	je .L16226a
	mov eax, dword ptr [rax + 12]
	mov ecx, 4096
	cmp eax, ecx
	cmovb ecx, eax
	mov dword ptr [rbp - 48], ecx
.L16226a:
	test r15d, r15d
	setne al
	cmp r12d, 3
	setne cl
	and cl, al
	mov byte ptr [rbp - 41], cl
	push 8
	pop rax
	xor r14d, r14d
	mov qword ptr [rbp - 88], rax
	mov dword ptr [rbp - 56], r15d
	mov dword ptr [rbp - 52], r12d
.L16228e:
	cmp r13d, dword ptr [rbp - 48]
	je .L162400
	mov edi, r13d
	mov qword ptr [rbp - 120], r13
	call get_ped_by_pool_index
	mov r13, rax
	xor ebx, ebx
	test rax, rax
	je .L1622cb
	cmp r13, qword ptr [rbp - 112]
	je .L1622cb
	cmp r13, qword ptr [rbp - 104]
	je .L1622cb
	cmp byte ptr [r13 + 48], 3
	jne .L1622cb
	mov rdi, r13
	call get_story_character_kind
	mov ebx, eax
.L1622cb:
	test ebx, r12d
	je .L1623f4
	cmp byte ptr [rbp - 41], 0
	je .L1622ef
	mov rdi, r13
	call is_tracked_menu_entity
	test eax, eax
	jne .L1623f4
	inc r14d
	jmp .L1622f7
.L1622ef:
	inc r14d
	test r15d, r15d
	je .L162304
.L1622f7:
	mov rdi, r13
	call remove_entity_from_world
	jmp .L1623f4
.L162304:
	vxorps xmm0, xmm0, xmm0
	mov rdi, r13
	lea rsi, [rbp - 80]
	mov dword ptr [rbp - 60], r14d
	vmovaps xmmword ptr [rbp - 80], xmm0
	call get_entity_script_handle
	cmp ebx, 2
	push 8
	pop r14
	push 50
	pop rax
	mov r15, qword ptr [rip + bodyguard_handle_list]
	cmove r14, rax
	xor eax, eax
	lea r12, [rip + protection_detail_members]
	xor r13d, r13d
.L16233e:
	cmp r13, r14
	jae .L162367
	test eax, eax
	jne .L162367
	cmp ebx, 2
	mov rsi, r12
	lea rdi, [rbp - 80]
	cmove rsi, r15
	call are_handles_equal
	inc r13
	add r15, 104
	add r12, 16
	jmp .L16233e
.L162367:
	lea r15, [rip + protection_detail_members]
	xor r12d, r12d
	xor r13d, r13d
.L162374:
	cmp r13, r14
	jae .L1623e8
	test eax, eax
	jne .L1623e8
	mov rdi, qword ptr [rip + bodyguard_handle_list]
	add rdi, r12
	cmp ebx, 2
	cmovne rdi, r15
	call get_entity_from_handle
	mov rcx, rax
	xor eax, eax
	test rcx, rcx
	jne .L1623db
	mov rax, qword ptr [rip + bodyguard_handle_list]
	mov rcx, qword ptr [rbp - 80]
	add rax, r12
	cmp ebx, 2
	cmovne rax, r15
	mov qword ptr [rax], rcx
	mov rcx, qword ptr [rbp - 72]
	mov qword ptr [rax + 8], rcx
	jne .L1623cf
	mov rsi, qword ptr [rbp - 96]
	mov edi, r13d
	xor edx, edx
	call equip_bodyguard
	jmp .L1623d8
.L1623cf:
	lea rdi, [rbp - 80]
	call set_ped_hostile_flags
.L1623d8:
	push 1
	pop rax
.L1623db:
	inc r13
	add r12, 104
	add r15, 16
	jmp .L162374
.L1623e8:
	mov r15d, dword ptr [rbp - 56]
	mov r12d, dword ptr [rbp - 52]
	mov r14d, dword ptr [rbp - 60]
.L1623f4:
	mov r13, qword ptr [rbp - 120]
	inc r13d
	jmp .L16228e
.L162400:
	mov r13d, r14d
	test r15d, r15d
	je .L16245f
	lea r14, [rip + bodyguards_data_2ee798]
	xor ebx, ebx
	vxorps xmm0, xmm0, xmm0
.L162415:
	cmp rbx, 50
	je .L16245f
	cmp rbx, 8
	setb al
	and al, r12b
	cmp al, 1
	jne .L16242f
	vmovaps xmmword ptr [r14 - 8], xmm0
.L16242f:
	cmp r12d, 2
	jb .L162451
	mov edi, ebx
	call release_guard_blip
	mov rax, qword ptr [rip + bodyguard_handle_list]
	mov rcx, qword ptr [rbp - 88]
	vxorps xmm0, xmm0, xmm0
	vmovups xmmword ptr [rax + rcx - 8], xmm0
.L162451:
	add qword ptr [rbp - 88], 104
	inc rbx
	add r14, 16
	jmp .L162415
.L16245f:
	mov esi, r12d
	mov edx, r15d
	movsxd rcx, r13d
	lea rdi, [rip + aPdSweepWhatDDe]
	xor eax, eax
	call write_log_line
	add rsp, 120
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size sweep_protection_detail, . - sweep_protection_detail
.endif

// Begins spawning a guard group after checking the model and cap.
.ifndef FROM_C_start_protection_detail_spawn
	.section .text.start_protection_detail_spawn,"ax",@progbits
	.globl start_protection_detail_spawn
	.type start_protection_detail_spawn,@function
start_protection_detail_spawn:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 152
	and qword ptr [rbp - 48], 0
	cmp dword ptr [rip + guard_spawn_state], 0
	vxorps xmm0, xmm0, xmm0
	vmovaps xmmword ptr [rbp - 64], xmm0
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [rbp - 96], ymm0
	vmovups ymmword ptr [rbp - 128], ymm0
	je .L1625a7
	lea rdi, [rip + aAlreadySpawnin]
	vzeroupper
	call translate_text
	mov rdi, rax
	add rsp, 152
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp show_refusal_message
.L1625a7:
	xor r13d, r13d
	cmp dword ptr [rip + bodyguard_formation_choice], 0
	mov ebx, edx
	mov r14d, esi
	mov r15, rdi
	mov r12d, 0
	jle .L1625d3
	mov eax, dword ptr [rip + bodyguard_formation_choice]
	cmp eax, 6
	jg .L1625d3
	mov r12d, dword ptr [rip + bodyguard_formation_choice]
.L1625d3:
	mov dword ptr [rip + guard_spawn_type], r14d
	mov dword ptr [rip + guards_left_to_spawn], ebx
	and dword ptr [rip + guard_spawn_wait_frames], 0
	and dword ptr [rip + spawned_guard_count], 0
	lzcnt eax, r14d
	lzcnt ecx, r12d
	mov edi, 65536
	or ecx, eax
	shr ecx, 5
	mov dword ptr [rip + is_guard_spawn_in_flight], ecx
	vzeroupper
	call get_random_below_1049e0
	mov dword ptr [rip + bodyguards_int_2ee9dc], eax
	cmp dword ptr [rip + is_guard_spawn_in_flight], r13d
	je .L162629
	mov rdi, r15
	call get_model_hash_by_handle
	jmp .L162646
.L162629:
	cmp r12d, 5
	jg .L16263f
	movsxd rax, r12d
	lea rcx, [rip + data_279d70]
	mov rax, qword ptr [rcx + 8*rax]
	jmp .L162646
.L16263f:
	mov rax, qword ptr [rip + picked_guard_model]
.L162646:
	mov qword ptr [rip + guard_model_hash], rax
	test rax, rax
	je .L16265e
	mov rdi, rax
	call is_model_allowed
	test eax, eax
	je .L16267d
.L16265e:
	and dword ptr [rip + is_guard_spawn_in_flight], 0
	xor edi, edi
	add rsp, 152
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp finish_protection_detail_spawn
.L16267d:
	cmp dword ptr [rip + is_guard_spawn_in_flight], 0
	je .L1626b7
	lea r12, [rbp - 96]
	mov edi, NATIVE_REQUEST_OUTFIT_COLLECTION
	xor esi, esi
	xor edx, edx
	mov rcx, r12
	call call_native_guarded
	mov rax, qword ptr [r12]
	mov dword ptr [rip + guard_spawn_weapon_choice], eax
	cmp ax, -1
	jne .L162723
	and dword ptr [rip + is_guard_spawn_in_flight], 0
	jmp .L1627b9
.L1626b7:
	mov rax, qword ptr [rip + guard_model_hash]
	lea rsi, [rbp - 64]
	mov qword ptr [rsi], rax
	and qword ptr [rsi + 8], 0
	push 2
	pop rdx
	lea rcx, [rbp - 96]
	mov edi, NATIVE_REQUEST_MODEL
	call call_native_guarded
	mov dword ptr [rip + guard_spawn_state], 1
	call pick_guard_outfit
	test eax, eax
	je .L1627b9
.L1626f2:
	mov dword ptr [rip + guard_spawn_state], 2
	mov esi, r14d
	movsxd rdx, ebx
	lea rdi, [rip + aPdSpawnGuardDN]
	xor eax, eax
	mov rcx, qword ptr [rip + guard_model_hash]
	movsxd r8, dword ptr [rip + is_guard_spawn_in_flight]
	call write_log_line
	jmp .L1627c0
.L162723:
	movzx ecx, ax
	lea rsi, [rbp - 64]
	mov eax, eax
	shl ecx, 7
	add rcx, GAME_B506570
	mov qword ptr [rip + bodyguards_long_2ee9e0], rcx
	vmovups xmm0, xmmword ptr [r15]
	and qword ptr [r12], 0
	vmovaps xmmword ptr [rsi], xmm0
	mov qword ptr [rsi + 16], rax
	push 3
	pop rdx
	mov edi, NATIVE_COPY_PED_OUTFIT_TO_COLLECTION
	mov rcx, r12
	call call_native_guarded
	test byte ptr [r12], 1
	je .L1627b9
	mov esi, dword ptr [rip + guard_spawn_weapon_choice]
	mov rdi, r15
	call capture_and_repair_outfit
	test byte ptr [rbp - 96], 1
	je .L1627b9
	vmovups ymm0, ymmword ptr [rbp - 128]
	mov edi, dword ptr [rip + guard_spawn_weapon_choice]
	vmovups ymmword ptr [rsp + 32], ymm0
	vmovups ymmword ptr [rsp], ymm0
	push 6
	pop rsi
	mov eax, GAME_CODE_6048470
	vzeroupper
	call rax
	test al, al
	je .L1627b9
	mov rax, qword ptr [rip + bodyguards_long_2ee9e0]
	vmovups xmm0, xmmword ptr [rax]
	vmovups xmmword ptr [rip + guard_model_request], xmm0
	jmp .L1626f2
.L1627b9:
	xor edi, edi
	call finish_protection_detail_spawn
.L1627c0:
	add rsp, 152
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size start_protection_detail_spawn, . - start_protection_detail_spawn
.endif

// Cleans up and clears one guard record.
.ifndef FROM_C_remove_guard_slot
	.section .text.remove_guard_slot,"ax",@progbits
	.globl remove_guard_slot
	.type remove_guard_slot,@function
remove_guard_slot:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	movsxd rbx, edi
	imul rdi, rbx, 104
	add rdi, qword ptr [rip + bodyguard_handle_list]
	call delete_spawned_entity
	mov edi, ebx
	add rsp, 8
	pop rbx
	pop rbp
	jmp release_guard_blip
	.size remove_guard_slot, . - remove_guard_slot
.endif

// Releases the model and reports how many guards were made.
.ifndef FROM_C_finish_protection_detail_spawn
	.section .text.finish_protection_detail_spawn,"ax",@progbits
	.globl finish_protection_detail_spawn
	.type finish_protection_detail_spawn,@function
finish_protection_detail_spawn:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 40
	mov eax, dword ptr [rip + guard_spawn_weapon_choice]
	cmp dword ptr [rip + guard_spawn_state], 2
	vxorps xmm0, xmm0, xmm0
	mov ebx, edi
	vmovups ymmword ptr [rbp - 48], ymm0
	mov qword ptr [rbp - 16], rax
	mov eax, dword ptr [rip + is_guard_spawn_in_flight]
	setl cl
	test eax, eax
	setne dl
	or dl, cl
	jne .L16365f
	lea rdi, [rip + guard_model_request]
	mov eax, GAME_CODE_2EEE7D0
	vzeroupper
	call rax
	mov eax, dword ptr [rip + is_guard_spawn_in_flight]
.L16365f:
	test eax, eax
	je .L16367d
	lea rsi, [rbp - 16]
	push 1
	pop rdx
	lea rcx, [rbp - 48]
	mov edi, NATIVE_RELEASE_OUTFIT_COLLECTION
	vzeroupper
	call call_native_guarded
	jmp .L16369a
.L16367d:
	cmp dword ptr [rip + guard_spawn_state], 0
	jle .L16369a
	mov rsi, qword ptr [rip + guard_model_hash]
	mov edi, NATIVE_SET_MODEL_AS_NO_LONGER_NEEDED
	vzeroupper
	call call_native_one_argument
.L16369a:
	movsxd rsi, dword ptr [rip + spawned_guard_count]
	lea rdi, [rip + aPdSpawnEndMade]
	xor eax, eax
	vzeroupper
	call write_log_line
	mov eax, dword ptr [rip + guard_spawn_state]
	and dword ptr [rip + guard_spawn_state], 0
	test ebx, ebx
	je .L1636d6
	cmp dword ptr [rip + spawned_guard_count], 0
	je .L1636d6
	push 3
	pop rdi
	call play_ui_sound
	jmp .L1636f3
.L1636d6:
	cmp eax, 2
	jg .L1636ec
	lea rdi, [rip + aModelDidNotLoa]
	call translate_text
	mov rdi, rax
	jmp .L1636ee
.L1636ec:
	xor edi, edi
.L1636ee:
	call show_refusal_message
.L1636f3:
	add rsp, 40
	pop rbx
	pop rbp
	ret
	.size finish_protection_detail_spawn, . - finish_protection_detail_spawn
.endif

// Chooses the next outfit variation for a spawned guard and applies it.
.ifndef FROM_C_pick_guard_outfit
	.section .text.pick_guard_outfit,"ax",@progbits
	.globl pick_guard_outfit
	.type pick_guard_outfit,@function
pick_guard_outfit:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 104
	mov rdi, qword ptr [rip + guard_model_hash]
	vxorps xmm0, xmm0, xmm0
	mov eax, GAME_CODE_2EC0430
	xor esi, esi
	xor r14d, r14d
	vmovups ymmword ptr [rbp - 80], ymm0
	vzeroupper
	call rax
	and dword ptr [rbp - 48], 0
	mov rbx, rax
	mov r15d, 4294967295
	cmp dword ptr [rip + int_2eea10], 0
	mov dword ptr [rbp - 44], edx
	setne al
	cmp dword ptr [rip + guard_spawn_type], 0
	setne cl
	and cl, al
	and r15, rbx
	setne al
	and al, cl
	cmp al, 1
	jne .L163778
	lea r13, [rbp - 48]
	mov rdi, rbx
	mov rsi, r13
	shr rdi, 32
	call get_ready_outfit_list
	mov r14d, dword ptr [r13]
	mov r12, rax
	jmp .L16377b
.L163778:
	xor r12d, r12d
.L16377b:
	mov rdi, r12
	call is_valid_pointer
	lea ecx, [r14 - 2]
	cmp ecx, 4095
	setb cl
	and cl, al
	cmp cl, 1
	jne .L1637f5
	mov eax, dword ptr [rip + spawned_guard_count]
	add eax, dword ptr [rip + bodyguards_int_2ee9dc]
	xor edx, edx
	div r14d
	mov rdi, qword ptr [rip + guard_model_hash]
	mov r13d, edx
	mov rax, r13
	shl rax, 5
	mov esi, dword ptr [r12 + rax]
	mov eax, GAME_CODE_2EC0430
	call rax
	mov r12d, dword ptr [rbp - 44]
	test eax, eax
	movsxd rsi, dword ptr [rip + spawned_guard_count]
	mov ecx, r14d
	lea rdi, [rip + aGuardLookDOutf]
	cmovne rbx, rax
	mov r15d, ebx
	mov r8, r15
	cmovne r12d, edx
	mov rdx, r13
	xor eax, eax
	call write_log_line
	jmp .L1637f9
.L1637f5:
	mov r12d, dword ptr [rbp - 44]
.L1637f9:
	mov qword ptr [rip + guard_model_request], rbx
	mov dword ptr [rip + data_2ee9f8], r12d
	test r15, r15
	je .L16383b
	vmovups ymm0, ymmword ptr [rbp - 80]
	lea rdi, [rip + guard_model_request]
	lea rdx, [rip + bodyguards_data_2eea00]
	mov eax, GAME_CODE_1D07E80
	xor esi, esi
	vmovups ymmword ptr [rsp + 32], ymm0
	vmovups ymmword ptr [rsp], ymm0
	vzeroupper
	call rax
	push 1
	pop rax
	jmp .L16383d
.L16383b:
	xor eax, eax
.L16383d:
	add rsp, 104
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size pick_guard_outfit, . - pick_guard_outfit
.endif

// Checks a guard is beyond the set distance from the player.
.ifndef FROM_C_is_guard_too_far
	.section .text.is_guard_too_far,"ax",@progbits
	.globl is_guard_too_far
	.type is_guard_too_far,@function
is_guard_too_far:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 24
	mov r14d, edi
	mov edi, GAME_E0DBCB0
	call read_game_global_pointer
	movsxd rcx, r14d
	mov rbx, rax
	imul rdi, rcx, 104
	add rdi, qword ptr [rip + bodyguard_handle_list]
	call get_entity_from_handle
	mov ecx, dword ptr [rip + bodyguards_int_2cb0bc]
	cmp dword ptr [rip + bodyguards_int_2cb0bc], 0
	mov r14, rax
	setg al
	test rbx, rbx
	setne dl
	test r14, r14
	setne sil
	and dl, al
	xor eax, eax
	and dl, sil
	cmp dl, 1
	jne .L1639f4
	vcvtsi2ss xmm0, xmm15, ecx
	lea r15, [rbp - 44]
	mov rdi, rbx
	mov rsi, r15
	vmovss dword ptr [rbp - 28], xmm0
	call get_entity_coords_2d
	lea rbx, [rbp - 36]
	mov rdi, r14
	mov rsi, rbx
	call get_entity_coords_2d
	vmovss xmm1, dword ptr [r15 + 4]
	vmovss xmm0, dword ptr [r15]
	xor eax, eax
	vsubss xmm1, xmm1, dword ptr [rbx + 4]
	vsubss xmm0, xmm0, dword ptr [rbx]
	vmulss xmm1, xmm1, xmm1
	vfmadd231ss xmm1, xmm0, xmm0
	vmovss xmm0, dword ptr [rbp - 28]
	vmulss xmm0, xmm0, xmm0
	vucomiss xmm1, xmm0
	seta al
.L1639f4:
	add rsp, 24
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size is_guard_too_far, . - is_guard_too_far
.endif

// Counts the convoy cars in use or being made.
.ifndef FROM_C_count_convoy_cars
	.section .text.count_convoy_cars,"ax",@progbits
	.globl count_convoy_cars
	.type count_convoy_cars,@function
count_convoy_cars:
	xor ecx, ecx
	cmp dword ptr [rip + convoy_pending_car_slot], 1
	mov rdx, qword ptr [rip + bodyguards_data_2eeb18]
	sete cl
	add ecx, dword ptr [rip + convoy_car_count]
	xor eax, eax
	or rdx, qword ptr [rip + convoy_extra_car]
	lea rdx, [rip + convoy_car_records]
	setne al
	add eax, ecx
	xor ecx, ecx
.L163a94:
	cmp rcx, 512
	je .L163ab4
	mov rsi, qword ptr [rcx + rdx + 8]
	xor edi, edi
	or rsi, qword ptr [rcx + rdx]
	setne dil
	add rcx, 64
	add eax, edi
	jmp .L163a94
.L163ab4:
	ret
	.size count_convoy_cars, . - count_convoy_cars
.endif

// Checks a convoy slot holds a finished car.
.ifndef FROM_C_is_convoy_slot_used
	.section .text.is_convoy_slot_used,"ax",@progbits
	.globl is_convoy_slot_used
	.type is_convoy_slot_used,@function
is_convoy_slot_used:
	movsxd rax, edi
	lea rcx, [rip + convoy_car_records]
	shl rax, 6
	mov rdx, qword ptr [rax + rcx + 24]
	or rdx, qword ptr [rax + rcx + 16]
	je .L163ae6
	mov ecx, dword ptr [rip + convoy_pending_car_slot]
	xor edi, dword ptr [rip + convoy_current_car_index]
	xor eax, eax
	xor ecx, 3
	or ecx, edi
	setne al
	ret
.L163ae6:
	xor eax, eax
	ret
	.size is_convoy_slot_used, . - is_convoy_slot_used
.endif

// Deletes a convoy car unless occupied and clears its slot.
.ifndef FROM_C_remove_convoy_car
	.section .text.remove_convoy_car,"ax",@progbits
	.globl remove_convoy_car
	.type remove_convoy_car,@function
remove_convoy_car:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	movsxd rax, edi
	lea rbx, [rip + convoy_car_records]
	mov qword ptr [rbp - 48], rsi
	shl rax, 6
	add rbx, rax
	mov rdi, rbx
	call get_entity_from_handle
	test rax, rax
	je .L163b49
	mov rdi, rax
	xor esi, esi
	call get_vehicle_seat_occupant
	mov r13b, 1
	cmp eax, 131071
	je .L163b4c
	mov edi, eax
	call get_ped_by_pool_index
	test rax, rax
	je .L163b4c
	mov rdi, rax
	call get_story_character_kind
	test eax, eax
	setne r13b
	jmp .L163b4c
.L163b49:
	xor r13d, r13d
.L163b4c:
	lea r15, [rbx + 16]
	xor r12d, r12d
	xor r14d, r14d
.L163b56:
	cmp r12, 32
	je .L163b8b
	mov rdi, qword ptr [rip + menu_job_work_area]
	cmp byte ptr [rdi + r14 + 16], 9
	jne .L163b82
	add rdi, r14
	mov rsi, r15
	call are_handles_equal
	test eax, eax
	je .L163b82
	mov edi, r12d
	call remove_job_entity
.L163b82:
	inc r12
	add r14, 24
	jmp .L163b56
.L163b8b:
	test r13b, r13b
	je .L163ba2
	cmp byte ptr [rbx + 56], 0
	jne .L163ba2
	mov rsi, qword ptr [rbp - 48]
	mov rdi, rbx
	call delete_entity_by_handle_15446a
.L163ba2:
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [rbx + 32], ymm0
	vmovups ymmword ptr [rbx], ymm0
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
	.size remove_convoy_car, . - remove_convoy_car
.endif

// Returns the first empty of seven convoy slots.
.ifndef FROM_C_find_free_convoy_slot
	.section .text.find_free_convoy_slot,"ax",@progbits
	.globl find_free_convoy_slot
	.type find_free_convoy_slot,@function
find_free_convoy_slot:
	lea rdx, [rip + bodyguards_data_2eeb28]
	xor ecx, ecx
	push 7
	pop rax
.L163bcd:
	cmp rcx, 7
	je .L163be7
	mov rsi, qword ptr [rdx]
	or rsi, qword ptr [rdx - 8]
	je .L163be5
	inc rcx
	add rdx, 64
	jmp .L163bcd
.L163be5:
	mov eax, ecx
.L163be7:
	ret
	.size find_free_convoy_slot, . - find_free_convoy_slot
.endif

// Returns the flat distance to a convoy car, or a huge value.
.ifndef FROM_C_get_convoy_car_distance
	.section .text.get_convoy_car_distance,"ax",@progbits
	.globl get_convoy_car_distance
	.type get_convoy_car_distance,@function
get_convoy_car_distance:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov rbx, rsi
	mov r14d, edi
	call is_convoy_slot_used
	test eax, eax
	je .L163c28
	movsxd rax, r14d
	lea rdi, [rip + convoy_car_records]
	shl rax, 6
	add rdi, rax
	call get_entity_from_handle
	test rax, rax
	je .L163c28
	mov rdi, rax
	mov rsi, rbx
	pop rbx
	pop r14
	pop rbp
	jmp get_flat_entity_distance
.L163c28:
	vmovss xmm0, dword ptr [rip + int_2408bc]
	pop rbx
	pop r14
	pop rbp
	ret
	.size get_convoy_car_distance, . - get_convoy_car_distance
.endif

// Gives a convoy driver a task to follow the target at a speed and gap.
.ifndef FROM_C_task_convoy_follow
	.section .text.task_convoy_follow,"ax",@progbits
	.globl task_convoy_follow
	.type task_convoy_follow,@function
task_convoy_follow:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 136
	mov qword ptr [rbp - 56], rdi
	mov rdi, rsi
	mov rbx, rdx
	mov r14, rsi
	call get_entity_from_handle
	mov rdi, rbx
	mov r13, rax
	call get_entity_from_handle
	vcvtsi2ss xmm2, xmm15, dword ptr [rip + convoy_follow_speed]
	mov r15, rax
	test r13, r13
	setne al
	test r15, r15
	setne cl
	xor r12d, r12d
	and cl, al
	cmp cl, 1
	jne .L163dc5
	mov rdi, rbx
	vmovss dword ptr [rbp - 44], xmm2
	call get_entity_speed
	vmovss xmm1, dword ptr [rip + int_23fd10]
	vucomiss xmm1, xmm0
	jbe .L163dc0
	mov rdi, r13
	mov rsi, r15
	call get_flat_entity_distance
	push 1
	pop r12
	vmovss xmm2, dword ptr [rbp - 44]
	vucomiss xmm0, xmm2
	jbe .L163dc5
	mov rdi, r13
	mov rsi, r15
	call get_flat_entity_distance
	vmovaps xmm2, xmm0
	jmp .L163dc5
.L163dc0:
	vmovss xmm2, dword ptr [rbp - 44]
.L163dc5:
	mov rax, qword ptr [rbp - 56]
	vxorps xmm0, xmm0, xmm0
	lea rcx, [rbp - 96]
	lea rsi, [rbp - 176]
	vmovups ymmword ptr [rcx], ymm0
	vmovups xmm1, xmmword ptr [r14]
	vmovups xmm0, xmmword ptr [rax]
	vmovd eax, xmm2
	vmovaps xmmword ptr [rsi + 16], xmm1
	vmovaps xmmword ptr [rsi], xmm0
	vmovups xmm0, xmmword ptr [rbx]
	vmovaps xmmword ptr [rsi + 32], xmm0
	and qword ptr [rsi + 48], 0
	mov qword ptr [rsi + 56], 1109393408
	mov qword ptr [rsi + 64], 1048631
	mov qword ptr [rsi + 72], rax
	push 10
	pop rdx
	mov edi, NATIVE_TASK_VEHICLE_ESCORT
	vzeroupper
	call call_native_guarded
	mov eax, r12d
	add rsp, 136
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size task_convoy_follow, . - task_convoy_follow
.endif

// Logs the failed step, cleans up and tells the player.
.ifndef FROM_C_fail_convoy_car_spawn
	.section .text.fail_convoy_car_spawn,"ax",@progbits
	.globl fail_convoy_car_spawn
	.type fail_convoy_car_spawn,@function
fail_convoy_car_spawn:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov esi, dword ptr [rip + convoy_current_car_index]
	mov edx, dword ptr [rip + convoy_pending_car_slot]
	mov rbx, rdi
	lea rdi, [rip + aConvoyCarDFail]
	xor eax, eax
	call write_log_line
	cmp dword ptr [rip + convoy_pending_car_slot], 2
	jl .L163e73
	mov edi, dword ptr [rip + convoy_current_car_index]
	mov rsi, rbx
	call remove_convoy_car
.L163e73:
	and qword ptr [rip + convoy_car_count], 0
	and dword ptr [rip + convoy_pending_car_slot], 0
	lea rdi, [rip + aTheConvoyCarCo]
	call translate_text
	mov rdi, rax
	add rsp, 8
	pop rbx
	pop rbp
	jmp show_refusal_message
	.size fail_convoy_car_spawn, . - fail_convoy_car_spawn
.endif

// Walks back 30 metres along the recorded path and returns position and direction.
.ifndef FROM_C_find_point_on_trail_behind
	.section .text.find_point_on_trail_behind,"ax",@progbits
	.globl find_point_on_trail_behind
	.type find_point_on_trail_behind,@function
find_point_on_trail_behind:
	vxorps xmm1, xmm1, xmm1
	push 1
	pop rdx
	push 62
	pop r8
	vmovss xmm2, dword ptr [rip + int_24014c]
	mov rcx, qword ptr [rip + convoy_leader_trail]
	xor eax, eax
.L163eb8:
	cmp r8d, -1
	je .L163f48
	mov r9d, dword ptr [rcx + 768]
	cmp edx, r9d
	jae .L163f48
	lea r10d, [r8 + r9]
	lea r9d, [r8 + r9 - 63]
	and r9d, 63
	and r10d, 63
	imul r11, r9, 12
	imul r9, r10, 12
	vmovsd xmm3, qword ptr [rcx + r11]
	vmovsd xmm4, qword ptr [rcx + r9]
	vsubps xmm3, xmm3, xmm4
	vmulps xmm5, xmm3, xmm3
	vmovshdup xmm5, xmm5
	vfmadd231ss xmm5, xmm3, xmm3
	vsqrtss xmm5, xmm5, xmm5
	vucomiss xmm5, xmm2
	ja .L163f48
	vaddss xmm1, xmm1, xmm5
	inc edx
	dec r8d
	vucomiss xmm1, xmm0
	jb .L163eb8
	add rcx, r9
	vmovss dword ptr [rdi], xmm4
	vmovss xmm0, dword ptr [rcx + 4]
	vmovss dword ptr [rdi + 4], xmm0
	vmovss xmm0, dword ptr [rcx + 8]
	vmovss dword ptr [rdi + 8], xmm0
	vbroadcastss xmm0, xmm5
	vdivps xmm0, xmm3, xmm0
	vmovlps qword ptr [rsi], xmm0
	push 1
	pop rax
.L163f48:
	ret
	.size find_point_on_trail_behind, . - find_point_on_trail_behind
.endif

// Writes Me, Bodyguard N, the ped's name or Ped for an occupant.
.ifndef FROM_C_write_occupant_name
	.section .text.write_occupant_name,"ax",@progbits
	.globl write_occupant_name
	.type write_occupant_name,@function
write_occupant_name:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov rbx, rdi
	mov rdi, rsi
	mov r12, rdx
	mov r14, rsi
	call get_entity_from_handle
	mov rdi, r14
	mov rsi, r12
	mov r15, rax
	call are_handles_equal
	test eax, eax
	je .L164132
	lea rdi, [rip + bodyguards_data_258ba8]
.L164114:
	call translate_text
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
.L164132:
	push -50
	pop r12
	mov r13, qword ptr [rip + bodyguard_handle_list]
.L16413d:
	test r12, r12
	je .L16415a
	mov rdi, r14
	mov rsi, r13
	call are_handles_equal
	test eax, eax
	jne .L164182
	inc r12
	add r13, 104
	jmp .L16413d
.L16415a:
	test r15, r15
	je .L1641b6
	mov rdi, r15
	call find_catalog_index_of_ped
	mov rdi, rbx
	mov esi, eax
	mov rdx, r14
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp build_ped_display_name
.L164182:
	lea rdi, [rip + aBodyguard_0]
	call translate_text
	mov rdi, rbx
	mov rsi, rax
	call append_string
	add r12d, 51
	mov rdi, rax
	mov esi, r12d
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp append_number
.L1641b6:
	lea rdi, [rip + aPed_1]
	jmp .L164114
	.size write_occupant_name, . - write_occupant_name
.endif

// Returns the first empty of 32 stored entity slots or -1.
.ifndef FROM_C_find_free_bodyguard_slot
	.section .text.find_free_bodyguard_slot,"ax",@progbits
	.globl find_free_bodyguard_slot
	.type find_free_bodyguard_slot,@function
find_free_bodyguard_slot:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	xor r14d, r14d
	push -1
	pop rbx
	xor r15d, r15d
.L196ac9:
	cmp r14, 32
	je .L196aef
	mov rdi, qword ptr [rip + menu_job_work_area]
	add rdi, r15
	call get_entity_from_handle
	test rax, rax
	je .L196aec
	inc r14
	add r15, 24
	jmp .L196ac9
.L196aec:
	mov ebx, r14d
.L196aef:
	mov eax, ebx
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size find_free_bodyguard_slot, . - find_free_bodyguard_slot
.endif

// Sets combat attributes on a companion ped and optionally syncs a task.
.ifndef FROM_C_setup_bodyguard_attributes
	.section .text.setup_bodyguard_attributes,"ax",@progbits
	.globl setup_bodyguard_attributes
	.type setup_bodyguard_attributes,@function
setup_bodyguard_attributes:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov dword ptr [rbp - 44], edx
	mov qword ptr [rbp - 56], rsi
	mov rdx, qword ptr [rdi]
	mov rcx, qword ptr [rdi + 8]
	and qword ptr [rsp], 0
	mov r14, rdi
	xor ebx, ebx
	push 3
	pop rsi
	mov edi, NATIVE_SET_PED_RELATIONSHIP_GROUP_HASH
	mov r8d, 1269650476
	xor r9d, r9d
	call call_native_with_arguments
	lea r15, [rip + data_2447e8]
	push 4
	pop r12
	push 1
	pop r13
.L196b4a:
	cmp rbx, 8
	je .L196b76
	mov rdx, qword ptr [r14]
	mov rcx, qword ptr [r14 + 8]
	movzx r8d, byte ptr [rbx + r15]
	and qword ptr [rsp], 0
	mov edi, NATIVE_SET_PED_COMBAT_ATTRIBUTES
	mov esi, r12d
	mov r9, r13
	call call_native_with_arguments
	inc rbx
	jmp .L196b4a
.L196b76:
	xor ebx, ebx
	lea r13, [rip + data_27c9f0]
	push 4
	pop r12
.L196b83:
	mov rdx, qword ptr [r14]
	mov rcx, qword ptr [r14 + 8]
	cmp rbx, 3
	je .L196baf
	movzx r8d, byte ptr [rbx + r13]
	and qword ptr [rsp], 0
	mov edi, NATIVE_SET_PED_COMBAT_ATTRIBUTES
	mov esi, r12d
	xor r9d, r9d
	call call_native_with_arguments
	inc rbx
	jmp .L196b83
.L196baf:
	and qword ptr [rsp], 0
	push 3
	pop r12
	push 2
	pop r8
	mov edi, NATIVE_SET_PED_COMBAT_ABILITY
	mov esi, r12d
	xor r9d, r9d
	call call_native_with_arguments
	mov rdx, qword ptr [r14]
	mov rcx, qword ptr [r14 + 8]
	and qword ptr [rsp], 0
	push 40
	pop r8
	mov edi, NATIVE_SET_PED_ACCURACY
	mov esi, r12d
	xor r9d, r9d
	call call_native_with_arguments
	mov rdx, qword ptr [r14]
	mov rcx, qword ptr [r14 + 8]
	and qword ptr [rsp], 0
	push 1
	pop r8
	mov edi, NATIVE_SET_BLOCKING_OF_NON_TEMPORARY_EVENTS
	mov esi, r12d
	xor r9d, r9d
	call call_native_with_arguments
	cmp dword ptr [rbp - 44], 0
	je .L196c44
	call has_free_task_slots
	test eax, eax
	je .L196c44
	lea rdx, [rip + data_27d6f0]
	push 8
	pop rcx
	mov r8, qword ptr [rbp - 56]
	mov edi, NATIVE_TASK_COMBAT_PED
	mov rsi, r14
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp call_native_with_format
.L196c44:
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size setup_bodyguard_attributes, . - setup_bodyguard_attributes
.endif

// Releases the stored group and clears its flag.
.ifndef FROM_C_remove_bodyguard_group
	.section .text.remove_bodyguard_group,"ax",@progbits
	.globl remove_bodyguard_group
	.type remove_bodyguard_group,@function
remove_bodyguard_group:
	push rbp
	mov rbp, rsp
	mov rax, qword ptr [rip + job_spawn_shared_state]
	mov edi, NATIVE_SET_MODEL_AS_NO_LONGER_NEEDED
	mov rsi, qword ptr [rax + 16]
	call call_native_one_argument
	mov rax, qword ptr [rip + job_spawn_shared_state]
	and dword ptr [rax], 0
	pop rbp
	ret
	.size remove_bodyguard_group, . - remove_bodyguard_group
.endif

// Unsure: sets one combat attribute and one flag on a ped.
.ifndef FROM_C_set_ped_hostile_attributes
	.section .text.set_ped_hostile_attributes,"ax",@progbits
	.globl set_ped_hostile_attributes
	.type set_ped_hostile_attributes,@function
set_ped_hostile_attributes:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 16
	mov rdx, qword ptr [rdi]
	mov rcx, qword ptr [rdi + 8]
	and qword ptr [rsp], 0
	mov rbx, rdi
	push 3
	pop r14
	mov edi, NATIVE_SET_PED_RELATIONSHIP_GROUP_HASH
	mov r8d, 2756243228
	mov esi, r14d
	xor r9d, r9d
	call call_native_with_arguments
	mov rdx, qword ptr [rbx]
	mov rcx, qword ptr [rbx + 8]
	and qword ptr [rsp], 0
	push 1
	pop r8
	mov edi, NATIVE_SET_BLOCKING_OF_NON_TEMPORARY_EVENTS
	mov esi, r14d
	xor r9d, r9d
	call call_native_with_arguments
	add rsp, 16
	pop rbx
	pop r14
	pop rbp
	ret
	.size set_ped_hostile_attributes, . - set_ped_hostile_attributes
.endif

// Returns the title showing which bodyguard is being edited.
.ifndef FROM_C_get_bodyguard_page_title
	.section .text.get_bodyguard_page_title,"ax",@progbits
	.globl get_bodyguard_page_title
	.type get_bodyguard_page_title,@function
get_bodyguard_page_title:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov eax, dword ptr [rip + dress_target_mode]
	mov rbx, rdi
	cmp eax, 2
	jne .L1b9838
	cmp dword ptr [rip + dress_bodyguard_number], 0
	je .L1b98b5
.L1b9838:
	mov eax, dword ptr [rip + dress_target_mode]
	cmp eax, 2
	jne .L1b9897
	lea rdi, [rip + aBodyguard_0]
	call translate_text
	lea rbx, [rip + bodyguard_title_buffer]
	lea rsi, [rip + bodyguards_data_2f6c78]
	mov rdx, rax
	mov rdi, rbx
	call copy_utf8_string
	mov esi, dword ptr [rip + dress_bodyguard_number]
	mov rdi, rax
	call append_number
	mov edi, dword ptr [rip + dress_bodyguard_number]
	dec edi
	call get_bodyguard_slot
	mov rdi, rax
	call get_entity_ped_gender
	mov rdi, rbx
	mov esi, eax
	call append_gender_tag
	jmp .L1b98ab
.L1b9897:
	mov eax, dword ptr [rip + dress_target_mode]
	lea rcx, [rip + bodyguard_name_title]
	cmp eax, 3
	cmove rbx, rcx
.L1b98ab:
	mov rax, rbx
	add rsp, 8
	pop rbx
	pop rbp
	ret
.L1b98b5:
	lea rdi, [rip + aAllBodyguards]
	add rsp, 8
	pop rbx
	pop rbp
	jmp translate_text
	.size get_bodyguard_page_title, . - get_bodyguard_page_title
.endif
