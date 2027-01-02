// The exact code of menu/vehicles.c, function by function. Assembled, it is byte for byte what the original has.
	.include "menu/names.inc"
	.intel_syntax noprefix

// Unsure: hands a held vehicle back to the game if one is stored.
.ifndef FROM_C_release_held_vehicle
	.section .text.release_held_vehicle,"ax",@progbits
	.globl release_held_vehicle
	.type release_held_vehicle,@function
release_held_vehicle:
	cmp dword ptr [rip + int_2df70c], 0
	je .L4a8ab
	push rbp
	mov rbp, rsp
	lea rdi, [rip + block_2df6f0]
	call release_vehicle_to_game
	pop rbp
.L4a8ab:
	and dword ptr [rip + int_2df70c], 0
	ret
	.size release_held_vehicle, . - release_held_vehicle
.endif

// Runs nitrous, air and water driving, handling copy and similar car options.
.ifndef FROM_C_update_vehicle_driving_options
	.section .text.update_vehicle_driving_options,"ax",@progbits
	.globl update_vehicle_driving_options
	.type update_vehicle_driving_options,@function
update_vehicle_driving_options:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 536
	vxorps xmm0, xmm0, xmm0
	lea rdi, [rbp - 304]
	lea rsi, [rbp - 460]
	vmovups ymmword ptr [rbp - 512], ymm0
	vmovups ymmword ptr [rbp - 560], ymm0
	vzeroupper
	call get_player_position
	test eax, eax
	je .L823a5
	lea r14, [rbp - 112]
	vxorps xmm0, xmm0, xmm0
	lea rdi, [rbp - 304]
	mov rsi, r14
	vmovups ymmword ptr [r14], ymm0
	vzeroupper
	call get_ped_vehicle
	cmp dword ptr [rip + int_2eff6c], 0
	je .L8088b
	lea rdi, [rbp - 112]
	mov dword ptr [rip + int_2eff6c], 0
	call get_entity_from_handle
	test rax, rax
	je .L8088b
	lea rdi, [rbp - 112]
	call launch_entity_upward
.L8088b:
	lea rbx, [rbp - 432]
	vxorps xmm0, xmm0, xmm0
	mov edi, NATIVE_GET_LAST_DRIVEN_VEHICLE
	xor esi, esi
	xor edx, edx
	mov rcx, rbx
	vmovups ymmword ptr [rbx], ymm0
	vzeroupper
	call call_native_guarded
	mov eax, dword ptr [rip + vehicles_int_2eff5c]
	or eax, dword ptr [rip + vehicle_door_open_bits]
	je .L80913
	mov eax, dword ptr [rip + menu_frame_counter]
	xor edx, edx
	push 10
	pop rcx
	div ecx
	cmp edx, 3
	jne .L80913
	lea rdi, [rbp - 432]
	call get_entity_from_handle
	mov rdi, rax
	call is_entity_vehicle
	test eax, eax
	je .L80913
	mov esi, dword ptr [rip + vehicle_door_open_bits]
	lea rdi, [rbp - 432]
	call set_vehicle_doors_or_parts
	mov eax, dword ptr [rip + vehicles_int_2eff5c]
	dec eax
	cmp dword ptr [rip + vehicle_door_open_bits], 0
	push 6
	pop rcx
	cmovne eax, ecx
	mov dword ptr [rip + vehicles_int_2eff5c], eax
.L80913:
	mov eax, dword ptr [rip + vehicles_int_2eff60]
	mov ecx, dword ptr [rip + vehicles_int_2eff74]
	or ecx, eax
	je .L809c9
	mov ecx, dword ptr [rip + vehicles_int_2eff74]
	cmp ecx, eax
	jne .L80947
	mov eax, dword ptr [rip + menu_frame_counter]
	xor edx, edx
	push 30
	pop rcx
	div ecx
	cmp edx, 17
	jne .L809c9
.L80947:
	lea rdi, [rbp - 112]
	call get_entity_from_handle
	test rax, rax
	je .L809c9
	vxorps xmm0, xmm0, xmm0
	lea rcx, [rbp - 400]
	lea rsi, [rbp - 112]
	vmovups ymmword ptr [rcx], ymm0
	push 2
	pop rdx
	mov edi, NATIVE_IS_VEHICLE_ALARM_ACTIVATED
	vzeroupper
	call call_native_guarded
	cmp dword ptr [rip + vehicles_int_2eff74], 0
	je .L809a4
	test byte ptr [rbp - 400], 1
	jne .L809bd
	lea rsi, [rbp - 112]
	push 2
	pop rdx
	lea rcx, [rbp - 400]
	mov edi, NATIVE_START_VEHICLE_ALARM
	call call_native_guarded
	jmp .L809bd
.L809a4:
	lea rsi, [rbp - 112]
	push 3
	pop rdx
	mov edi, NATIVE_SET_VEHICLE_ALARM_TIME
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
.L809bd:
	mov eax, dword ptr [rip + vehicles_int_2eff74]
	mov dword ptr [rip + vehicles_int_2eff60], eax
.L809c9:
	mov eax, dword ptr [rip + menu_frame_counter]
	xor edx, edx
	push 15
	pop rcx
	div ecx
	cmp edx, 7
	jne .L809f8
	lea rdi, [rbp - 432]
	xor esi, esi
	call turn_on_vehicle_lights
	lea rdi, [rip + current_vehicle_handle]
	push 1
	pop rsi
	call turn_on_vehicle_lights
.L809f8:
	cmp dword ptr [rip + vehicles_int_2eff78], 0
	mov eax, dword ptr [rip + vehicles_int_2eff78]
	cmove r14, rbx
	cmp eax, dword ptr [rip + vehicles_int_2eff64]
	jne .L80a2c
	cmp dword ptr [rip + vehicles_int_2eff78], 0
	je .L80a53
	mov eax, dword ptr [rip + menu_frame_counter]
	xor edx, edx
	push 30
	pop rcx
	div ecx
	cmp edx, 19
	jne .L80a53
.L80a2c:
	mov rdi, r14
	call get_entity_from_handle
	test rax, rax
	je .L80a53
	mov esi, dword ptr [rip + vehicles_int_2eff78]
	mov rdi, r14
	call set_ped_movement_override
	mov eax, dword ptr [rip + vehicles_int_2eff78]
	mov dword ptr [rip + vehicles_int_2eff64], eax
.L80a53:
	cmp dword ptr [rip + is_car_unlock_disabled], 0
	je .L80a91
	lea rdi, [rbp - 432]
	call get_entity_from_handle
	lea rdi, [rbp - 304]
	mov rbx, rax
	call get_entity_from_handle
	mov r14, rax
	test rbx, rbx
	je .L80aa5
	lea rdi, [rbp - 112]
	lea rsi, [rbp - 432]
	call are_handles_equal
	jmp .L80aa7
.L80a91:
	xor ebx, ebx
	cmp dword ptr [rip + vehicles_int_2eff68], 0
	jne .L80bf9
	jmp .L80c3c
.L80aa5:
	xor eax, eax
.L80aa7:
	movzx eax, al
	test al, al
	je .L80ac3
	cmp dword ptr [rip + vehicles_int_2f000c], 0
	jne .L80ac3
	mov ecx, dword ptr [rip + menu_frame_counter]
	mov dword ptr [rip + vehicles_int_2f0008], ecx
.L80ac3:
	test rbx, rbx
	mov dword ptr [rip + vehicles_int_2f000c], eax
	setne cl
	test r14, r14
	setne dl
	and dl, cl
	cmp dl, 1
	jne .L80b70
	test eax, eax
	je .L80b7e
	mov eax, dword ptr [rip + menu_frame_counter]
	sub eax, dword ptr [rip + vehicles_int_2f0008]
	lea rbx, [rip + driven_guard_entity]
	lea r14, [rbp - 432]
	cmp eax, 240
	setb al
	xor r12d, r12d
	xor r13d, r13d
.L80b10:
	cmp r13, 49
	ja .L80bd4
	test al, 1
	jne .L80bd4
	mov r15, qword ptr [rip + bodyguard_handle_list]
	cmp dword ptr [r15 + r12 + 28], 0
	js .L80b65
	mov eax, dword ptr [rip + menu_frame_counter]
	sub eax, dword ptr [r15 + r12 + 56]
	cmp eax, 239
	ja .L80b65
	mov rdi, rbx
	mov rsi, r14
	call are_handles_equal
	test eax, eax
	je .L80b65
	add r15, r12
	mov rdi, r15
	call get_entity_from_handle
	test rax, rax
	setne al
	jmp .L80b67
.L80b65:
	xor eax, eax
.L80b67:
	inc r13
	add r12, 104
	jmp .L80b10
.L80b70:
	push 2
	pop rbx
	cmp dword ptr [rip + vehicles_int_2eff68], 2
	je .L80be7
	jmp .L80bf9
.L80b7e:
	lea r15, [rbp - 400]
	mov rdi, rbx
	mov rsi, r15
	call get_entity_coords_2d
	lea rbx, [rbp - 256]
	mov rdi, r14
	mov rsi, rbx
	call get_entity_coords_2d
	vmovss xmm1, dword ptr [r15 + 4]
	vmovss xmm0, dword ptr [r15]
	vmovss xmm2, dword ptr [rip + int_23fc24]
	vsubss xmm1, xmm1, dword ptr [rbx + 4]
	vsubss xmm0, xmm0, dword ptr [rbx]
	xor ebx, ebx
	vmulss xmm1, xmm1, xmm1
	vfmadd231ss xmm1, xmm0, xmm0
	vucomiss xmm2, xmm1
	setbe bl
	inc ebx
	jmp .L80bdf
.L80bd4:
	movzx eax, al
	and eax, 1
	push 2
	pop rbx
	sub ebx, eax
.L80bdf:
	cmp ebx, dword ptr [rip + vehicles_int_2eff68]
	jne .L80bf9
.L80be7:
	mov eax, dword ptr [rip + menu_frame_counter]
	xor edx, edx
	push 30
	pop rcx
	div ecx
	cmp edx, 23
	jne .L80c3c
.L80bf9:
	lea rdi, [rbp - 432]
	call get_entity_from_handle
	mov rdi, rax
	call is_entity_vehicle
	test eax, eax
	je .L80c3c
	xor ecx, ecx
	cmp ebx, 2
	lea rsi, [rbp - 432]
	sete cl
	inc rcx
	push 3
	pop rdx
	mov edi, NATIVE_SET_VEHICLE_DOORS_LOCKED
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	mov dword ptr [rip + vehicles_int_2eff68], ebx
.L80c3c:
	lea rdi, [rbp - 112]
	call get_entity_from_handle
	lea rdi, [rbp - 432]
	mov rbx, rax
	call get_entity_from_handle
	cmp dword ptr [rip + vehicles_int_2f0198], 0
	je .L80c86
	mov edi, GAME_DC27180
	mov r14, rax
	mov byte ptr [rip + vehicles_byte_2f0194], 1
	call read_game_global_pointer
	mov r15, rax
	test rax, rax
	je .L80dad
	mov r12, qword ptr [r15 + 32]
	jmp .L80db0
.L80c86:
	lea r12, [rip + vehicles_data_2f001d]
	xor r15d, r15d
	lea r14, [rbp - 400]
.L80c97:
	cmp byte ptr [rip + vehicles_byte_2f0194], 1
	jne .L80da4
	cmp r15, 24
	jae .L80da4
	mov r13, qword ptr [r12 - 13]
	test r13, r13
	je .L80d92
	cmp r13, rbx
	je .L80d92
	mov rdi, r13
	call is_entity_vehicle
	test eax, eax
	je .L80d92
	mov eax, dword ptr [r13 + 156]
	cmp eax, dword ptr [r12 - 5]
	jne .L80d92
	mov rdi, r13
	mov rsi, r14
	call get_entity_script_handle
	mov rax, qword ptr [rbp - 392]
	or rax, qword ptr [rbp - 400]
	je .L80d92
	movzx r13d, byte ptr [r12 - 1]
	mov edi, r13d
	call is_value_in_set
	test eax, eax
	je .L80d31
	mov edi, NATIVE_SET_VEHICLE_DOORS_LOCKED
	mov rsi, r14
	push 3
	pop rdx
	mov rcx, r13
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
.L80d31:
	mov al, byte ptr [r12]
	test al, 1
	je .L80d55
	mov edi, NATIVE_SET_VEHICLE_IS_CONSIDERED_BY_PLAYER
	mov rsi, r14
	push 3
	pop rdx
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	mov al, byte ptr [r12]
.L80d55:
	test al, 2
	je .L80d75
	mov edi, NATIVE_SET_CAN_BE_ENTERED_BY_PLAYER
	mov rsi, r14
	push 3
	pop rdx
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	mov al, byte ptr [r12]
.L80d75:
	test al, 4
	je .L80d92
	mov edi, NATIVE_SET_VEHICLE_NEEDS_KEYS
	mov rsi, r14
	push 3
	pop rdx
	push 1
	pop rcx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
.L80d92:
	and qword ptr [r12 - 13], 0
	inc r15
	add r12, 16
	jmp .L80c97
.L80da4:
	mov byte ptr [rip + vehicles_byte_2f0194], 0
	jmp .L80dd9
.L80dad:
	xor r12d, r12d
.L80db0:
	mov eax, dword ptr [rip + menu_frame_counter]
	test rbx, rbx
	jne .L80dd9
	and eax, 7
	cmp eax, 5
	jne .L80dd9
	cmp dword ptr [rip + is_driving_ped_vehicle], 0
	jne .L80dd9
	cmp dword ptr [rip + is_passenger_ride_active], 0
	je .L83c9a
.L80dd9:
	lea rdi, [rbp - 112]
	call get_entity_from_handle
	cmp dword ptr [rip + is_frame_rate_high], 0
	mov rbx, rax
	push 60
	pop rcx
	push 30
	pop rax
	vmovaps xmm0, xmmword ptr [rbp - 304]
	cmove ecx, eax
	mov dword ptr [rbp - 64], ecx
	vmovaps xmmword ptr [rbp - 256], xmm0
	vxorps xmm0, xmm0, xmm0
	and qword ptr [rbp - 240], 0
	vmovups ymmword ptr [rbp - 400], ymm0
	mov eax, dword ptr [rip + menu_frame_counter]
	and eax, 7
	cmp eax, 2
	jne .L80e58
	lea rsi, [rbp - 256]
	push 3
	pop rdx
	lea r14, [rbp - 400]
	mov edi, NATIVE_GET_VEHICLE_PED_IS_ENTERING
	mov rcx, r14
	vzeroupper
	call call_native_with_result
	mov rdi, r14
	call get_entity_from_handle
	mov r14, rax
	jmp .L80e5b
.L80e58:
	xor r14d, r14d
.L80e5b:
	xor r13d, r13d
	lea r12, [rip + spawned_car_key_handles]
.L80e65:
	cmp r13, 192
	je .L80edd
	lea r15, [r12 + r13]
	mov rdi, r15
	vzeroupper
	call get_entity_from_handle
	test rax, rax
	je .L80ed7
	mov edx, dword ptr [rip + menu_frame_counter]
	mov cl, byte ptr [r13 + r12 + 20]
	cmp cl, 1
	ja .L80eaa
	sub edx, dword ptr [r13 + r12 + 16]
	test cl, cl
	setne sil
	add sil, sil
	shlx esi, dword ptr [rbp - 64], esi
	cmp edx, esi
	jae .L80ec5
.L80eaa:
	push 2
	pop rsi
	cmp rax, r14
	je .L80ecf
	cmp rax, rbx
	jne .L80ed7
	push 3
	pop rsi
	cmp rbx, qword ptr [rip + vehicles_long_2f01a0]
	jne .L80ecf
	jmp .L80ed7
.L80ec5:
	inc cl
	mov byte ptr [r13 + r12 + 20], cl
	push 1
	pop rsi
.L80ecf:
	mov rdi, r15
	call unlock_car_without_key
.L80ed7:
	add r13, 24
	jmp .L80e65
.L80edd:
	mov qword ptr [rip + vehicles_long_2f01a0], rbx
	cmp dword ptr [rip + vehicles_int_2eff7c], 0
	je .L80f92
	mov eax, dword ptr [rip + menu_frame_counter]
	xor edx, edx
	push 30
	pop rcx
	div ecx
	cmp edx, 11
	jne .L80f92
	lea rdi, [rbp - 112]
	vzeroupper
	call get_entity_from_handle
	test rax, rax
	je .L80f92
	vmovaps xmm0, xmmword ptr [rbp - 112]
	lea rsi, [rbp - 400]
	lea rbx, [rbp - 256]
	vmovaps xmmword ptr [rsi], xmm0
	vxorps xmm0, xmm0, xmm0
	mov qword ptr [rsi + 16], 1
	vmovups xmmword ptr [rsi + 24], xmm0
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [rbx], ymm0
	push 2
	pop rdx
	mov edi, NATIVE_IS_ENTITY_UPSIDEDOWN
	mov rcx, rbx
	vzeroupper
	call call_native_guarded
	test byte ptr [rbx], 1
	je .L80f92
	lea rdi, [rbp - 112]
	call get_entity_speed
	vmovss xmm1, dword ptr [rip + int_2407dc]
	vucomiss xmm1, xmm0
	jbe .L80f92
	lea rsi, [rbp - 400]
	push 5
	pop rdx
	lea rcx, [rbp - 256]
	mov edi, NATIVE_SET_VEHICLE_ON_GROUND_PROPERLY
	call call_native_guarded
.L80f92:
	cmp dword ptr [rip + vehicles_int_2eff98], 0
	je .L80fe6
	lea rdi, [rbp - 112]
	vzeroupper
	call get_entity_from_handle
	mov rcx, rax
	mov eax, dword ptr [rip + menu_frame_counter]
	xor edx, edx
	push 15
	pop rsi
	div esi
	cmp edx, 4
	jne .L8101b
	test rcx, rcx
	je .L80ffc
	mov rax, qword ptr [rbp - 112]
	mov rdx, qword ptr [rip + vehicles_long_2eff80]
	mov rcx, qword ptr [rip + vehicles_long_2eff88]
	mov r14b, 1
	cmp rax, rdx
	jne .L81029
	cmp qword ptr [rbp - 104], rcx
	jne .L8102c
	jmp .L810a5
.L80fe6:
	mov eax, dword ptr [rip + menu_frame_counter]
	xor edx, edx
	push 15
	pop rcx
	div ecx
	cmp edx, 4
	jne .L81129
.L80ffc:
	mov rax, qword ptr [rip + vehicles_long_2eff80]
	mov rcx, qword ptr [rip + vehicles_long_2eff88]
	mov rdx, rax
	or rdx, rcx
	je .L81129
	xor r14d, r14d
	jmp .L8102c
.L8101b:
	test rcx, rcx
	jne .L810a5
	jmp .L81129
.L81029:
	mov rax, rdx
.L8102c:
	or rcx, rax
	je .L81068
	lea rdi, [rip + vehicles_long_2eff80]
	vzeroupper
	call get_entity_from_handle
	test rax, rax
	je .L81068
	lea rbx, [rip + vehicles_long_2eff80]
	xor esi, esi
	mov rdi, rbx
	call set_vehicle_lock_natives
	mov rdi, rbx
	call get_entity_from_handle
	mov rdi, rax
	xor esi, esi
	call toggle_vehicle_wheel_values
.L81068:
	mov rcx, qword ptr [rbp - 112]
	and qword ptr [rip + vehicle_wheel_value_backup], 0
	xor eax, eax
	test r14b, r14b
	cmove rcx, rax
	cmovne rax, qword ptr [rbp - 104]
	mov qword ptr [rip + vehicles_long_2eff80], rcx
	mov qword ptr [rip + vehicles_long_2eff88], rax
	je .L81129
	lea rdi, [rbp - 112]
	push 1
	pop rsi
	vzeroupper
	call set_vehicle_lock_natives
.L810a5:
	mov rax, qword ptr [rbp - 112]
	cmp rax, qword ptr [rip + vehicles_long_2eff80]
	jne .L810d3
	mov rax, qword ptr [rbp - 104]
	cmp rax, qword ptr [rip + vehicles_long_2eff88]
	jne .L810d3
	lea rdi, [rbp - 112]
	call get_entity_from_handle
	push 1
	pop rsi
	mov rdi, rax
	call toggle_vehicle_wheel_values
.L810d3:
	mov eax, dword ptr [rip + menu_frame_counter]
	xor edx, edx
	push 30
	pop rcx
	div ecx
	cmp edx, 9
	jne .L81129
	vxorps xmm0, xmm0, xmm0
	lea rcx, [rbp - 400]
	lea rsi, [rbp - 112]
	vmovups ymmword ptr [rcx], ymm0
	push 2
	pop rdx
	mov edi, NATIVE_REMOVE_DECALS_FROM_VEHICLE
	vzeroupper
	call call_native_guarded
	cmp dword ptr [rip + vehicle_driving_saved_value], 0
	jne .L81129
	lea rsi, [rbp - 112]
	push 2
	pop rdx
	lea rcx, [rbp - 400]
	mov edi, NATIVE_RESET_ALL_VEHICLE_DIRT
	call call_native_guarded
.L81129:
	cmp dword ptr [rip + ped_contact_mode], 0
	je .L8114b
	cmp dword ptr [rip + integrity_block_frame], 0
	jne .L8114b
	vzeroupper
	call is_game_flag_set
	test eax, eax
	je .L82181
.L8114b:
	xor eax, eax
.L8114d:
	and qword ptr [rip + vehicles_long_2f01b8], 0
	and qword ptr [rip + vehicles_long_2f01b0], 0
	mov ecx, dword ptr [rip + vehicles_int_2de798]
	test al, al
	jne .L8116f
	test ecx, ecx
	je .L81285
.L8116f:
	lea rdi, [rbp - 112]
	vzeroupper
	call get_entity_from_handle
	test rax, rax
	je .L81285
	lea rdi, [rbp - 112]
	call get_entity_from_handle
	test rax, rax
	je .L81297
	mov rbx, qword ptr [rax + 56]
	test rbx, rbx
	je .L81297
	cmp dword ptr [rbx + 16], 0
	je .L81297
	cmp rbx, qword ptr [rip + contact_hooked_vehicle]
	jne .L811d0
	mov rax, qword ptr [rbp - 112]
	cmp rax, qword ptr [rip + contact_hooked_vehicle_handle]
	jne .L811d0
	mov rax, qword ptr [rbp - 104]
	cmp rax, qword ptr [rip + vehicles_data_2de7a8]
	je .L811f3
.L811d0:
	cmp qword ptr [rip + contact_hooked_vehicle], 0
	je .L811df
	call restore_vehicle_contact_table
.L811df:
	mov qword ptr [rip + contact_hooked_vehicle], rbx
	vmovaps xmm0, xmmword ptr [rbp - 112]
	vmovaps xmmword ptr [rip + contact_hooked_vehicle_handle], xmm0
.L811f3:
	mov r14, qword ptr [rbx]
	lea rax, [rip + hook_ignore_carried_ped_contact]
	cmp qword ptr [r14 + 528], rax
	lea rdx, [r14 - GAME_EBC8001]
	sete cl
	cmp rdx, -GAME_E7C8001
	setb dl
	or dl, cl
	jne .L81297
	cmp r14, qword ptr [rip + vehicle_contact_table_address]
	je .L8125f
	lea rsi, [r14 - 32]
	lea rdi, [rip + vehicles_data_2d9960]
	mov ecx, 4128
	rep movsb byte ptr es:[rdi], byte ptr [rsi]
	lea rdi, [rip + vehicle_contact_hook_table]
	mov rcx, qword ptr [r14 + 528]
	mov qword ptr [rip + original_contact_function], rcx
	mov qword ptr [rip + vehicles_long_2d9b90], rax
	call install_contact_hook
	mov qword ptr [rip + vehicle_contact_table_address], r14
.L8125f:
	lea rax, [rip + vehicle_contact_hook_table]
	lea rdi, [rip + aNocontactOnIns]
	mov esi, ebx
	mov edx, r14d
	mov qword ptr [rbx], rax
	xor eax, eax
	mov rcx, qword ptr [rip + original_contact_function]
	call write_log_line
	jmp .L81297
.L81285:
	cmp qword ptr [rip + contact_hooked_vehicle], 0
	je .L81297
	vzeroupper
	call restore_vehicle_contact_table
.L81297:
	cmp dword ptr [rip + int_2effa0], 0
	je .L812be
	vmovss xmm0, dword ptr [rip + int_23fc14]
	lea rdi, [rbp - 112]
	mov dword ptr [rip + int_2effa0], 0
	vzeroupper
	call boost_vehicle_forward
.L812be:
	lea rdi, [rbp - 112]
	vzeroupper
	call get_entity_from_handle
	cmp dword ptr [rip + vehicles_int_2effb0], 0
	mov rbx, rax
	je .L8132c
	lea rdi, [rbp - 112]
	call get_entity_from_handle
	mov rdi, rax
	mov esi, 3475208003
	call is_protagonist_model_vehicle
	test eax, eax
	je .L8132c
	mov rax, qword ptr [rbp - 112]
	cmp qword ptr [rip + vehicle_last_handled_entity], rax
	je .L813cf
	lea rdi, [rbp - 112]
	xor esi, esi
	mov qword ptr [rip + vehicle_last_handled_entity], rax
	call set_vehicle_nitrous_recipe
	lea rdi, [rip + aNoNitrousOrKer]
	call translate_text
	mov rdi, rax
	call set_game_text_translated
	jmp .L813cf
.L8132c:
	cmp dword ptr [rip + vehicles_int_2effb0], 0
	jne .L8133d
	and qword ptr [rip + vehicle_last_handled_entity], 0
.L8133d:
	mov eax, dword ptr [rip + vehicles_int_2effb0]
	cmp eax, dword ptr [rip + vehicles_int_2eff58]
	jne .L81383
	test rbx, rbx
	setne al
	cmp dword ptr [rip + vehicles_int_2effb0], 0
	setne cl
	and cl, al
	cmp cl, 1
	jne .L813cf
	mov eax, dword ptr [rip + menu_frame_counter]
	xor edx, edx
	push 30
	pop rcx
	div ecx
	cmp edx, 17
	jne .L813cf
	lea rdi, [rbp - 112]
	call has_vehicle_nitrous_recipe
	test eax, eax
	je .L81388
	jmp .L813cf
.L81383:
	test rbx, rbx
	je .L813c3
.L81388:
	mov esi, dword ptr [rip + vehicles_int_2effb0]
	lea rbx, [rbp - 112]
	mov rdi, rbx
	call set_vehicle_nitrous_recipe
	cmp dword ptr [rip + vehicles_int_2effb0], 0
	mov edx, dword ptr [rbx]
	lea rax, [rip + data_255a86]
	lea rsi, [rip + data_252677]
	lea rdi, [rip + aNitroSCarX]
	cmove rsi, rax
	xor eax, eax
	call write_log_line
.L813c3:
	mov eax, dword ptr [rip + vehicles_int_2effb0]
	mov dword ptr [rip + vehicles_int_2eff58], eax
.L813cf:
	cmp dword ptr [rip + vehicles_int_2effb4], 0
	je .L813e1
	lea rdi, [rbp - 112]
	call refill_vehicle_boost_gauge
.L813e1:
	vxorps xmm0, xmm0, xmm0
	and qword ptr [rbp - 368], 0
	vmovups ymmword ptr [rbp - 400], ymm0
	vmovups ymmword ptr [rbp - 256], ymm0
	cmp dword ptr [rip + vehicles_int_2f0210], 0
	je .L81413
	cmp dword ptr [rip + integrity_block_frame], 0
	je .L81af8
.L81413:
	xor ebx, ebx
.L81415:
	xor eax, eax
.L81417:
	mov rdx, qword ptr [rip + vehicles_long_2f0200]
	mov rdi, qword ptr [rip + vehicles_long_2f0208]
	mov ecx, 2424539667
	mov rsi, rdx
	or rsi, rdi
	sete sil
	cmp al, sil
	je .L81442
	test al, al
	jne .L81493
	jmp .L8161b
.L81442:
	test al, al
	je .L815db
	mov rax, qword ptr [rbp - 304]
	mov rcx, qword ptr [rbp - 296]
	lea rsi, [rbp - 400]
	mov qword ptr [rsi], rax
	mov qword ptr [rsi + 8], rcx
	mov qword ptr [rip + vehicles_long_2f0200], rax
	mov qword ptr [rip + vehicles_long_2f0208], rcx
	mov qword ptr [rsi + 16], 1203982336
	push 3
	pop rdx
	lea rcx, [rbp - 256]
	mov edi, NATIVE_SET_PED_MAX_TIME_UNDERWATER
	vzeroupper
	call call_native_guarded
.L81493:
	mov r12d, dword ptr [rbx + 156]
	mov eax, GAME_CODE_4029D0
	mov edi, r12d
	vzeroupper
	call rax
	mov r15, rax
	mov eax, GAME_CODE_5725E0
	mov edi, r12d
	call rax
	mov r14, rax
	mov eax, GAME_CODE_68BDB0
	mov edi, r12d
	call rax
	xor ecx, ecx
	test rax, rax
	je .L814e5
	mov rdx, qword ptr [rax + 240]
	test rdx, rdx
	je .L814e5
	mov eax, dword ptr [rax + 236]
	cmp eax, 8
	push 8
	pop rsi
	cmovae eax, esi
	jmp .L814e9
.L814e5:
	xor edx, edx
	xor eax, eax
.L814e9:
	imul rax, rax, 288
	xor esi, esi
.L814f2:
	cmp rax, rsi
	je .L8150a
	movzx edi, byte ptr [rdx + rsi + 237]
	add rsi, 288
	or ecx, edi
	jmp .L814f2
.L8150a:
	test ecx, ecx
	je .L81516
	mov rdi, rbx
	call reset_vehicle_visual_damage
.L81516:
	test r15, r15
	je .L8153f
	test dword ptr [r15 + 3956], 1535
	je .L8153f
	push 5
	pop rsi
	mov eax, GAME_CODE_3766730
	mov rdi, r15
	xor edx, edx
	call rax
	mov rdi, rbx
	call reset_vehicle_visual_damage
.L8153f:
	test r14, r14
	je .L8161b
	vmovss xmm0, dword ptr [r14 + 68]
	vucomiss xmm0, dword ptr [rip + int_240138]
	jbe .L8155d
	and byte ptr [r14 + 16], -2
.L8155d:
	test r15, r15
	je .L815c7
	vmovss xmm0, dword ptr [r14 + 68]
	vucomiss xmm0, dword ptr [rip + int_240138]
	jbe .L815c7
	vmovaps xmm0, xmmword ptr [rbp - 112]
	lea rbx, [rbp - 400]
	vmovaps xmmword ptr [rbx], xmm0
	mov qword ptr [rbx + 16], 1065353216
	push 3
	pop rdx
	lea r15, [rbp - 256]
	mov edi, NATIVE_SET_VEHICLE_ENGINE_HEALTH
	mov rsi, rbx
	mov rcx, r15
	call call_native_guarded
	push 1
	pop rax
	mov qword ptr [rbx + 16], rax
	mov qword ptr [rbx + 24], rax
	and qword ptr [rbx + 32], 0
	push 5
	pop rdx
	mov edi, NATIVE_SET_VEHICLE_ENGINE_ON
	mov rsi, rbx
	mov rcx, r15
	call call_native_guarded
.L815c7:
	vmovss xmm0, dword ptr [r14 + 68]
	vucomiss xmm0, dword ptr [rip + int_240138]
	seta r14b
	jmp .L8161e
.L815db:
	lea rsi, [rbp - 400]
	lea rax, [rcx + 788297197]
	mov qword ptr [rsi], rdx
	mov qword ptr [rsi + 8], rdi
	mov qword ptr [rsi + 16], rax
	push 3
	pop rdx
	lea rcx, [rbp - 256]
	mov edi, NATIVE_SET_PED_MAX_TIME_UNDERWATER
	vzeroupper
	call call_native_guarded
	and qword ptr [rip + vehicles_long_2f0208], 0
	and qword ptr [rip + vehicles_long_2f0200], 0
.L8161b:
	xor r14d, r14d
.L8161e:
	cmp dword ptr [rip + vehicle_drive_mode_choice], 0
	jle .L8163f
	mov eax, dword ptr [rip + vehicle_drive_mode_choice]
	cmp eax, 4
	jg .L8163f
	cmp dword ptr [rip + integrity_block_frame], 0
	sete r15b
	jmp .L81642
.L8163f:
	xor r15d, r15d
.L81642:
	and qword ptr [rbp - 240], 0
	vxorps xmm0, xmm0, xmm0
	lea rdi, [rbp - 112]
	vmovaps xmmword ptr [rbp - 256], xmm0
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [rbp - 400], ymm0
	vzeroupper
	call get_entity_from_handle
	cmp dword ptr [rip + vehicles_int_2f021c], 0
	je .L816a7
	cmp dword ptr [rip + integrity_block_frame], 0
	jne .L816a7
	test rax, rax
	je .L816a7
	cmp dword ptr [rip + vehicle_drive_time_mode], 0
	jne .L816a7
	cmp dword ptr [rip + slow_motion_level], 0
	jne .L816a7
	push 8
	pop rdi
	call take_button_press
	test eax, eax
	je .L845e3
.L816a7:
	cmp dword ptr [rip + vehicles_int_2f0218], 0
	je .L816e0
	lea rsi, [rbp - 256]
	mov qword ptr [rsi], 1065353216
	push 1
	pop rdx
	lea rcx, [rbp - 400]
	mov edi, NATIVE_SET_TIME_SCALE
	call call_native_guarded
	and dword ptr [rip + vehicles_int_2f0218], 0
	and dword ptr [rip + vehicles_int_2f0214], 0
.L816e0:
	cmp dword ptr [rip + vehicles_int_2effbc], 0
	mov ecx, r14d
	setne al
	or cl, r15b
	or cl, al
	test cl, 1
	je .L817f6
	lea rdi, [rbp - 112]
	call get_entity_from_handle
	test rax, rax
	je .L817f6
	lea rdi, [rbp - 112]
	call get_entity_from_handle
	test rax, rax
	je .L8172e
	cmp byte ptr [rax + 48], 2
	jne .L8172e
	cmp byte ptr [rax + 250], 0
	je .L84220
.L8172e:
	xor ebx, ebx
.L81730:
	mov rax, qword ptr [rip + stored_vehicle_handle]
	cmp rax, qword ptr [rbp - 112]
	jne .L8174a
	mov rax, qword ptr [rip + vehicles_data_2effc8]
	cmp rax, qword ptr [rbp - 104]
	je .L8174f
.L8174a:
	call release_stored_vehicle_handle
.L8174f:
	test rbx, rbx
	je .L8176b
	vmovaps xmm0, xmmword ptr [rbp - 112]
	vmovaps xmmword ptr [rip + stored_vehicle_handle], xmm0
	mov dword ptr [rbx + 1080], 1105933108
.L8176b:
	not r15b
	or r15b, r14b
	test r15b, 1
	jne .L817bd
	lea rdi, [rip + stored_vehicle_handle]
	call get_entity_from_handle
	test rax, rax
	je .L817bd
	mov edi, dword ptr [rax + 156]
	mov eax, GAME_CODE_574910
	call rax
	test rax, rax
	je .L817bd
	movsxd rcx, dword ptr [rip + vehicle_drive_mode_choice]
	lea rdx, [rip + vehicles_data_27b040]
	vmovss xmm0, dword ptr [rdx + 4*rcx]
	vmulss xmm0, xmm0, dword ptr [rip + vehicles_int_23fc28]
	vmovss dword ptr [rax + 1080], xmm0
.L817bd:
	lea rdi, [rip + stored_vehicle_handle]
	call get_entity_from_handle
	test rax, rax
	setne cl
	and r14b, cl
	cmp r14b, 1
	jne .L8180b
	mov edi, dword ptr [rax + 156]
	mov eax, GAME_CODE_574910
	call rax
	test rax, rax
	je .L8180b
	mov dword ptr [rax + 1080], 1105933108
	jmp .L8180b
.L817f6:
	mov rax, qword ptr [rip + vehicles_data_2effc8]
	or rax, qword ptr [rip + stored_vehicle_handle]
	je .L8180b
	call release_stored_vehicle_handle
.L8180b:
	lea rdi, [rbp - 112]
	call get_entity_from_handle
	and qword ptr [rbp - 168], 0
	and dword ptr [rbp - 472], 0
	mov qword ptr [rbp - 144], rax
	test rax, rax
	je .L81836
	vmovss xmm0, dword ptr [rax + 120]
	jmp .L8183a
.L81836:
	vxorps xmm0, xmm0, xmm0
.L8183a:
	vmovss dword ptr [rbp - 120], xmm0
	mov r15d, dword ptr [rip + vehicles_int_2f0234]
	cmp dword ptr [rip + vehicles_int_2f0310], 0
	jle .L81871
	cmp dword ptr [rip + vehicles_int_2f030c], 0
	jg .L81871
	cmp dword ptr [rip + vehicles_int_2f023c], 0
	jne .L81871
	mov dword ptr [rip + vehicles_int_2f023c], 1
	inc dword ptr [rip + game_native_call_count]
.L81871:
	mov eax, dword ptr [rip + vehicles_int_2f023c]
	mov dl, byte ptr [rip + vehicles_byte_2f02fe]
	test eax, eax
	setne cl
	test dl, dl
	sete sil
	or sil, cl
	mov ecx, dword ptr [rip + vehicles_int_2f0310]
	je .L81907
	test dl, dl
	mov dword ptr [rip + vehicles_int_2f030c], ecx
	sete dl
	test eax, eax
	setne sil
	and sil, dl
	cmp sil, 1
	jne .L81937
	lea rdi, [rip + aDriveInAirR1Ra]
	call translate_text
	lea rbx, [rip + vehicles_data_2f0320]
	lea r14, [rip + vehicle_hint_text_buffer]
	mov rdx, rax
	mov rdi, rbx
	mov rsi, r14
	call expand_button_names_to_icons
	lea rdi, [rip + aNTheRoadIsRead]
	mov r12, rax
	call translate_text
	mov rdi, r12
	mov rsi, r14
	mov rdx, rax
	call copy_utf8_string
	mov rdi, rbx
	call set_game_text_translated
	mov byte ptr [rip + vehicles_byte_2f02fe], 1
	jmp .L81942
.L81907:
	test ecx, ecx
	je .L8191b
	mov dword ptr [rip + vehicles_int_2f0310], 0
	inc dword ptr [rip + game_native_call_count]
.L8191b:
	mov eax, dword ptr [rip + vehicles_int_2f0310]
	mov byte ptr [rip + vehicles_byte_2f02fe], 0
	mov dword ptr [rip + vehicles_int_2f030c], eax
.L8192e:
	and dword ptr [rip + vehicles_int_2f02f8], 0
	jmp .L81947
.L81937:
	test eax, eax
	setne byte ptr [rip + vehicles_byte_2f02fe]
	je .L8192e
.L81942:
	test r15d, r15d
	jne .L81978
.L81947:
	cmp byte ptr [rip + vehicles_byte_2f02fd], 0
	je .L8196e
	cmp dword ptr [rip + vehicles_int_2f0310], 0
	je .L8196e
	xor eax, eax
	mov dword ptr [rip + vehicles_int_2f0310], eax
	and dword ptr [rip + vehicles_int_2f02f8], 0
	inc dword ptr [rip + game_native_call_count]
.L8196e:
	xor r15d, r15d
	mov byte ptr [rip + vehicles_byte_2f02fc], 0
.L81978:
	xor r13d, r13d
	lea rbx, [rip + driving_zone_objects]
	mov byte ptr [rip + vehicles_byte_2f02fd], r15b
	mov dword ptr [rip + vehicles_int_2f0234], r15d
	push 1
	pop r15
	lea r12, [rip + oriented_zone_table]
	xor r14d, r14d
	mov dword ptr [rbp - 64], 0
.L819a5:
	cmp r14, 144
	je .L81ac1
	cmp dword ptr [rip + vehicles_int_2f023c], 0
	jne .L819c4
	cmp dword ptr [rip + vehicles_int_2f0240], 0
	je .L81a43
.L819c4:
	mov rdi, rbx
	call get_entity_from_handle
	test rax, rax
	je .L81a1b
	mov al, byte ptr [r14 + r12 + 20]
	cmp al, 74
	ja .L81a3e
	inc al
	mov byte ptr [r14 + r12 + 20], al
	cmp al, 8
	jne .L81a83
	mov rdi, rbx
	mov esi, 4062554402
	call get_vehicle_recipe_value
	test eax, eax
	je .L81a7e
	cmp eax, 2424539667
	jne .L81aa2
	mov edi, NATIVE_REMOVE_MOD_ITEM_FROM_VEHICLE
	mov ecx, 2424539667
	mov rsi, rbx
	push 3
	pop rdx
	jmp .L81a95
.L81a1b:
	and word ptr [r14 + r12 + 20], 0
	vxorps xmm0, xmm0, xmm0
	vmovaps xmmword ptr [rbx], xmm0
	test r13d, r13d
	jne .L81a36
	mov dword ptr [rip + int_2deac4], r15d
.L81a36:
	push 1
	pop rax
	mov r13d, eax
	jmp .L81ab1
.L81a3e:
	inc dword ptr [rbp - 64]
	jmp .L81ab1
.L81a43:
	mov rdi, rbx
	call get_entity_from_handle
	test rax, rax
	je .L81a5f
	mov rdi, rbx
	lea rsi, [rbp - 304]
	call delete_entity_by_handle_15446a
.L81a5f:
	and word ptr [r14 + r12 + 20], 0
	and dword ptr [rip + vehicles_int_2f0234], 0
	vxorps xmm0, xmm0, xmm0
	mov byte ptr [rip + vehicles_byte_2f0238], 0
	vmovaps xmmword ptr [rbx], xmm0
	jmp .L81ab1
.L81a7e:
	mov al, byte ptr [r14 + r12 + 20]
.L81a83:
	cmp al, 75
	jne .L81ab1
	mov edi, NATIVE_FREEZE_ENTITY_POSITION
	mov rsi, rbx
	push 3
	pop rdx
	push 1
	pop rcx
.L81a95:
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	jmp .L81ab1
.L81aa2:
	mov rdi, rbx
	lea rsi, [rbp - 304]
	call delete_entity_by_handle_15446a
.L81ab1:
	add rbx, 16
	add r14, 24
	inc r15d
	jmp .L819a5
.L81ac1:
	cmp dword ptr [rip + vehicles_int_2f023c], 0
	jne .L81ad3
	cmp dword ptr [rip + vehicles_int_2f0240], 0
	je .L81b2c
.L81ad3:
	mov eax, dword ptr [rip + vehicle_hint_text_buffer]
	mov r15, qword ptr [rbp - 144]
	mov ebx, dword ptr [rbp - 64]
	test eax, eax
	jne .L81b4f
	cmp dword ptr [rip + menu_frame_counter], 0
	je .L81b46
	mov eax, dword ptr [rip + menu_frame_counter]
	jmp .L81b49
.L81af8:
	lea rdi, [rbp - 112]
	vzeroupper
	call get_entity_from_handle
	test rax, rax
	je .L81413
	cmp byte ptr [rax + 48], 2
	mov rbx, rax
	jne .L81415
	mov al, byte ptr [rbx + 250]
	add al, -11
	cmp al, -2
	setb al
	jmp .L81417
.L81b2c:
	and dword ptr [rip + vehicle_hint_text_buffer], 0
	mov r15, qword ptr [rbp - 144]
	mov ebx, dword ptr [rbp - 64]
	mov byte ptr [rip + vehicles_byte_2f0454], 0
	jmp .L81b8e
.L81b46:
	push 1
	pop rax
.L81b49:
	mov dword ptr [rip + vehicle_hint_text_buffer], eax
.L81b4f:
	cmp ebx, 6
	jne .L81b8e
	test byte ptr [rip + vehicles_byte_2f0454], 1
	jne .L81b8e
	mov byte ptr [rip + vehicles_byte_2f0454], 1
	lea rdi, [rip + aAirWaterRoadRe]
	mov esi, dword ptr [rip + menu_frame_counter]
	sub esi, eax
	xor eax, eax
	call write_log_line
	lea rdi, [rip + aDriveInAirOnWa]
	call translate_text
	mov rdi, rax
	call set_game_text_translated
.L81b8e:
	cmp dword ptr [rip + vehicles_int_2f023c], 0
	jne .L81ba4
	cmp dword ptr [rip + vehicles_int_2f0240], 0
	je .L820a6
.L81ba4:
	cmp ebx, 6
	setne al
	test r15, r15
	sete cl
	or cl, al
	jne .L81bda
	cmp byte ptr [r15 + 48], 2
	jne .L81bc9
	cmp byte ptr [r15 + 250], 0
	je .L8225a
.L81bc9:
	vmovss xmm3, dword ptr [rip + int_2408d0]
.L81bd1:
	and dword ptr [rip + vehicles_int_2f0234], 0
	jmp .L81bf2
.L81bda:
	vmovss xmm3, dword ptr [rip + int_2408d0]
	and dword ptr [rip + vehicles_int_2f0234], 0
	test r15, r15
	je .L8214f
.L81bf2:
	vmovsd xmm0, qword ptr [r15 + 80]
.L81bf8:
	vucomiss xmm3, dword ptr [rip + vehicles_int_240790]
	vmovaps xmmword ptr [rbp - 64], xmm0
	jbe .L81d09
	vmovaps xmm1, xmmword ptr [rbp - 64]
	vmulps xmm0, xmm1, xmm1
	vmovshdup xmm0, xmm0
	vfmadd231ss xmm0, xmm1, xmm1
	vsqrtss xmm0, xmm0, xmm0
	vucomiss xmm0, dword ptr [rip + int_2403c8]
	vmovaps xmmword ptr [rbp - 144], xmm0
	jbe .L81d09
	vmovss xmm0, dword ptr [rip + vehicle_road_probe_point]
	vmovsd xmm2, qword ptr [rbp - 168]
	vmovss xmm1, dword ptr [rip + vehicles_int_2f0230]
	and word ptr [rbp - 252], 0
	and dword ptr [rbp - 256], 0
	and word ptr [rbp - 276], 0
	and dword ptr [rbp - 280], 0
	lea r14, [rip + vehicles_data_2f0265]
	xor ebx, ebx
	vmovss dword ptr [rbp - 68], xmm3
	vmovss dword ptr [rbp - 192], xmm0
	vmovaps xmmword ptr [rbp - 208], xmm2
	vmovss dword ptr [rbp - 152], xmm1
.L81c93:
	cmp rbx, 6
	je .L81db8
	cmp byte ptr [rip + vehicles_byte_2f0238], 0
	je .L81cfc
	cmp dword ptr [rip + vehicles_int_2f0234], 0
	jne .L81cbd
	mov eax, dword ptr [rip + vehicle_lift_started_at]
	cmp eax, dword ptr [rip + menu_frame_counter]
	jne .L81d00
.L81cbd:
	cmp byte ptr [r14], 0
	je .L81d00
	vmovss xmm0, dword ptr [r14 - 5]
	vucomiss xmm0, xmm3
	jne .L81cd1
	jnp .L81d00
.L81cd1:
	vmovss xmm0, dword ptr [r14 - 21]
	vmovss xmm1, dword ptr [r14 - 17]
	vmovss xmm2, dword ptr [r14 - 13]
	vmovss xmm3, dword ptr [r14 - 9]
	vmovss xmm4, dword ptr [rbp - 68]
	mov edi, ebx
	call place_oriented_zone_object
	vmovss xmm3, dword ptr [rbp - 68]
	jmp .L81d00
.L81cfc:
	mov byte ptr [r14], 0
.L81d00:
	inc rbx
	add r14, 24
	jmp .L81c93
.L81d09:
	cmp byte ptr [rip + vehicles_byte_2f0238], 0
	jne .L81d28
	mov eax, dword ptr [rip + menu_frame_counter]
	xor edx, edx
	push 60
	pop rcx
	div ecx
	cmp edx, 13
	jne .L82079
.L81d28:
	lea r12, [rip + vehicles_data_2f0265]
	lea rbx, [rip + driving_zone_objects]
	xor r13d, r13d
	lea r14, [rbp - 400]
	lea r15, [rbp - 256]
.L81d47:
	cmp r13, 6
	je .L82072
	mov rdi, r14
	mov rsi, r15
	call get_player_position
	test eax, eax
	je .L82072
	cmp byte ptr [r12 - 1], 75
	jne .L81dab
	vmovss xmm0, dword ptr [rbp - 256]
	vmovss xmm2, dword ptr [rip + int_23fd88]
	vmovss xmm1, dword ptr [rbp - 252]
	mov rdi, rbx
	mov byte ptr [r12], 0
	vaddss xmm3, xmm2, dword ptr [rbp - 248]
	vcvtsi2ss xmm2, xmm15, r13d
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x61,0x99,0x15,0x3a,0xea,0x1b,0x00
.else
	.byte 0xc4,0xe2,0x61,0x99,0x15,0x7b,0xed,0x1b,0x00
.endif
	vxorps xmm3, xmm3, xmm3
	call set_entity_position
.L81dab:
	inc r13
	add r12, 24
	add rbx, 16
	jmp .L81d47
.L81db8:
	vbroadcastss xmm0, dword ptr [rbp - 144]
	vmovaps xmm1, xmmword ptr [rbp - 64]
	vmovaps xmm2, xmmword ptr [rbp - 208]
	lea r12, [rbp - 316]
	vdivps xmm0, xmm1, xmm0
	vsubss xmm1, xmm2, dword ptr [rbp - 192]
	vmovshdup xmm2, xmm2
	vmovaps xmmword ptr [rbp - 448], xmm2
	vsubss xmm2, xmm2, dword ptr [rbp - 152]
	vmovshdup xmm3, xmm0
	vmulss xmm2, xmm3, xmm2
	vfmadd231ss xmm2, xmm0, xmm1
	vmovss xmm1, dword ptr [rip + int_23ffe4]
	vucomiss xmm1, xmm2
	vbroadcastss xmm1, dword ptr [rip + int_2402b4]
	seta al
	xor r13d, r13d
	vmovd xmm2, eax
	vpbroadcastb xmm2, xmm2
	vxorps xmm1, xmm0, xmm1
	vpslld xmm2, xmm2, 31
	vblendvps xmm0, xmm0, xmm1, xmm2
	vmovaps xmmword ptr [rbp - 144], xmm0
.L81e3d:
	cmp r13, 6
	je .L81f02
	lea eax, [r13 - 1]
	vbroadcastss xmm1, dword ptr [rip + int_2401d4]
	mov r15b, 1
	lea rbx, [rip + vehicles_data_2f0265]
	xor r14d, r14d
	mov byte ptr [rbp + r13 - 280], 1
	vcvtsi2ss xmm0, xmm15, eax
	vbroadcastss xmm0, xmm0
	vmulps xmm0, xmm0, xmmword ptr [rbp - 144]
	vfmadd213ps xmm0, xmm1, xmmword ptr [rbp - 208]
	vmovlps qword ptr [rbp - 400], xmm0
.L81e8c:
	test r15b, r15b
	je .L81efa
	cmp r14, 6
	je .L81efa
	cmp byte ptr [rbx], 0
	mov r15b, 1
	je .L81ef1
	mov edi, r14d
	lea rsi, [rbp - 400]
	lea rdx, [rbp - 320]
	mov rcx, r12
	call get_offset_in_zone_axes
	vmovss xmm0, dword ptr [rip + int_23ffd4]
	vucomiss xmm0, dword ptr [rbp - 320]
	jb .L81ef1
	vmovss xmm0, dword ptr [rip + int_2405d4]
	vucomiss xmm0, dword ptr [rbp - 316]
	jb .L81ef1
	xor r15d, r15d
	mov byte ptr [rbp + r14 - 256], 1
	mov byte ptr [rbp + r13 - 280], 0
.L81ef1:
	inc r14
	add rbx, 24
	jmp .L81e8c
.L81efa:
	inc r13
	jmp .L81e3d
.L81f02:
	vmovshdup xmm0, xmmword ptr [rbp - 144]
	xor ebx, ebx
	lea r12, [rbp - 316]
	vmovaps xmmword ptr [rbp - 192], xmm0
.L81f1b:
	cmp rbx, 6
	je .L82069
	lea eax, [rbx - 1]
	vmovss xmm1, dword ptr [rip + int_2401d4]
	lea r15, [rip + vehicles_data_2f0265]
	xor r14d, r14d
	vcvtsi2ss xmm0, xmm15, eax
	vmulss xmm2, xmm0, dword ptr [rbp - 144]
	vmulss xmm0, xmm0, dword ptr [rbp - 192]
	vfmadd213ss xmm2, xmm1, dword ptr [rbp - 208]
	vfmadd213ss xmm0, xmm1, dword ptr [rbp - 448]
	vmovss dword ptr [rbp - 152], xmm2
	vmovss dword ptr [rbp - 264], xmm0
	push -1
	pop r13
	vmovss xmm1, dword ptr [rip + int_23ffc8]
.L81f7c:
	cmp r14, 6
	je .L82024
	cmp byte ptr [rbp + rbx - 280], 0
	je .L82024
	cmp byte ptr [rbp + r14 - 256], 0
	jne .L82018
	vmovss xmm0, dword ptr [rip + int_2406f8]
	cmp byte ptr [r15], 0
	je .L8200c
	mov edi, r14d
	lea rsi, [rbp - 168]
	lea rdx, [rbp - 320]
	mov rcx, r12
	vmovss dword ptr [rbp - 64], xmm1
	call get_offset_in_zone_axes
	vmovss xmm0, dword ptr [rbp - 320]
	vmovss xmm1, dword ptr [rip + vehicles_int_2402e0]
	vucomiss xmm1, xmm0
	vmovss xmm1, dword ptr [rbp - 316]
	jbe .L81ffe
	vmovss xmm2, dword ptr [rip + vehicles_int_240690]
	vucomiss xmm2, xmm1
	jbe .L81ffe
	vmovss xmm1, dword ptr [rbp - 64]
	jmp .L82018
.L81ffe:
	vmulss xmm1, xmm1, xmm1
	vfmadd213ss xmm0, xmm0, xmm1
	vmovss xmm1, dword ptr [rbp - 64]
.L8200c:
	vucomiss xmm0, xmm1
	vmaxss xmm1, xmm0, xmm1
	cmova r13d, r14d
.L82018:
	inc r14
	add r15, 24
	jmp .L81f7c
.L82024:
	test r13d, r13d
	js .L82061
	vmovss xmm0, dword ptr [rbp - 152]
	vmovss xmm1, dword ptr [rbp - 264]
	vmovaps xmm2, xmmword ptr [rbp - 144]
	vmovaps xmm3, xmmword ptr [rbp - 192]
	vmovss xmm4, dword ptr [rbp - 68]
	mov edi, r13d
	call place_oriented_zone_object
	mov eax, r13d
	mov byte ptr [rbp + rax - 256], 1
.L82061:
	inc rbx
	jmp .L81f1b
.L82069:
	mov byte ptr [rip + vehicles_byte_2f0238], 1
	jmp .L82079
.L82072:
	mov byte ptr [rip + vehicles_byte_2f0238], 0
.L82079:
	vmovss xmm0, dword ptr [rbp - 120]
	vmovss xmm2, dword ptr [rbp - 168]
	vmovss xmm1, dword ptr [rbp - 164]
	vmovss dword ptr [rip + vehicles_int_2f0228], xmm0
	vmovss dword ptr [rip + vehicle_road_probe_point], xmm2
	vmovss dword ptr [rip + vehicles_int_2f0230], xmm1
.L820a6:
	cmp byte ptr [rip + byte_2ed254], 0
	je .L823a5
	lea rdi, [rip + ufo_pilot_entity]
	call get_entity_from_handle
	mov ebx, dword ptr [rip + menu_frame_counter]
	sub ebx, dword ptr [rip + int_2ed250]
	test rax, rax
	je .L8237e
	lea rdi, [rbp - 112]
	mov r15, rax
	call get_entity_from_handle
	mov r13b, byte ptr [r15 + 250]
	cmp r15, rax
	mov r14, rax
	sete r12b
	xor esi, esi
	cmp r13b, 1
	sete dil
	cmp dword ptr [rip + integrity_block_frame], 0
	je .L82158
.L82104:
	cmp r15, r14
	lea rsi, [rip + ufo_pilot_entity]
	sete r14b
	push 3
	pop rdx
	mov edi, NATIVE_FREEZE_ENTITY_POSITION
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	mov al, byte ptr [rip + byte_2ed254]
	cmp al, 1
	setne cl
	or cl, r14b
	jne .L82387
	cmp dword ptr [rip + integrity_block_frame], 0
	je .L8236b
	mov al, 1
	jmp .L82384
.L8214f:
	vxorps xmm0, xmm0, xmm0
	jmp .L81bf8
.L82158:
	mov al, byte ptr [rip + byte_2ed254]
	cmp al, 1
	jne .L822d9
	cmp dword ptr [rip + is_frame_rate_high], 0
	push 90
	pop rcx
	mov edx, 180
	cmove edx, ecx
	cmp ebx, edx
	ja .L82104
	jmp .L822e2
.L82181:
	lea rdi, [rbp - 112]
	call get_entity_from_handle
	test rax, rax
	je .L8114b
	cmp qword ptr [rbp - 112], 0
	mov al, 1
	je .L8114d
	cmp dword ptr [rip + ped_contact_mode], 0
	jle .L8114d
	mov ecx, dword ptr [rip + ped_contact_mode]
	cmp ecx, 3
	jg .L8114d
	lea rbx, [rbp - 112]
	lea rsi, [rbp - 168]
	mov rdi, rbx
	call get_entity_local_speed
	mov r15, qword ptr [rip + vehicles_long_2f01b0]
	mov rax, qword ptr [rbx]
	mov rdx, qword ptr [rbx + 8]
	cmp r15, rax
	jne .L85415
	cmp qword ptr [rip + vehicles_long_2f01b8], rdx
	jne .L85412
	movsxd rax, dword ptr [rip + ped_contact_mode]
	lea rcx, [rip + vehicles_data_2402ac]
	movzx eax, byte ptr [rax + rcx]
	lea rcx, [rip + vehicles_long_2f01c0]
	vcvtsi2ss xmm0, xmm15, eax
	vaddss xmm1, xmm0, dword ptr [rip + int_23ffc8]
	vaddss xmm0, xmm0, dword ptr [rip + int_23fd10]
	xor eax, eax
	vdivss xmm1, xmm1, xmm0
	vxorps xmm0, xmm0, xmm0
.L8222a:
	cmp rax, 12
	je .L850b5
	vmovss xmm2, dword ptr [rax + rcx]
	vsubss xmm2, xmm2, dword ptr [rbp + rax - 168]
	vfmadd231ss xmm0, xmm2, xmm2
	vmulss xmm2, xmm1, xmm2
	vmovss dword ptr [rbp + rax - 280], xmm2
	add rax, 4
	jmp .L8222a
.L8225a:
	vmovaps xmm0, xmmword ptr [rbp - 112]
	lea rbx, [rbp - 256]
	lea r14, [rbp - 400]
	lea rsi, [rbp - 168]
	mov rdi, r15
	vmovaps xmmword ptr [rbx], xmm0
	and qword ptr [rbx + 16], 0
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [r14], ymm0
	vzeroupper
	call get_entity_coords_2d
	push 3
	pop rdx
	mov edi, NATIVE_GET_ENTITY_HEIGHT_ABOVE_GROUND
	mov rsi, rbx
	mov rcx, r14
	call call_native_guarded
	vmovss xmm4, dword ptr [r14]
	cmp dword ptr [rip + vehicles_int_2f0234], 0
	jne .L84094
	vmovss xmm0, dword ptr [rip + int_24099c]
	vucomiss xmm0, xmm4
	jbe .L84094
	vmovaps xmm0, xmm4
	vmovss dword ptr [rip + vehicles_int_2cb230], xmm4
	jmp .L8409c
.L822d9:
	cmp r15, r14
	jne .L82104
.L822e2:
	vmovaps xmm0, xmmword ptr [rip + ufo_pilot_entity]
	vmovaps xmmword ptr [rbp - 400], xmm0
	push 1
	pop rcx
	mov qword ptr [rbp - 384], rcx
	mov qword ptr [rbp - 376], rcx
	and qword ptr [rbp - 368], 0
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [rbp - 256], ymm0
	cmp al, 2
	ja .L82346
	lea rsi, [rip + ufo_pilot_entity]
	push 3
	pop rdx
	mov r12d, edi
	mov edi, NATIVE_FREEZE_ENTITY_POSITION
	xor r8d, r8d
	xor r9d, r9d
	vzeroupper
	call call_native_int
	mov al, byte ptr [rip + byte_2ed254]
	mov edi, r12d
	xor esi, esi
.L82346:
	cmp al, 2
	je .L8434c
	movzx eax, al
	cmp eax, 1
	jne .L843c4
	cmp r15, r14
	jne .L823a5
	mov byte ptr [rip + byte_2ed254], 2
	jmp .L843b3
.L8236b:
	lea rdi, [rip + ufo_pilot_entity]
	lea rsi, [rbp - 304]
	call delete_entity_by_handle_15446a
.L8237e:
	mov al, byte ptr [rip + byte_2ed254]
.L82384:
	xor r12d, r12d
.L82387:
	movzx esi, al
	movzx edx, r12b
	lea rdi, [rip + aSkySpawnEndedS]
	mov ecx, ebx
	xor eax, eax
	call write_log_line
.L8239e:
	mov byte ptr [rip + byte_2ed254], 0
.L823a5:
	mov rax, qword ptr [rip + vehicles_data_2f0468]
	or rax, qword ptr [rip + vehicle_hint_vehicle]
	push 100
	pop r8
	jne .L823ef
	cmp dword ptr [rip + is_handling_reset_requested], 0
	jne .L823ef
	mov eax, dword ptr [rip + handling_loaded_model]
	cmp eax, dword ptr [rip + handling_applied_model]
	jne .L823ef
	cmp dword ptr [rip + handling_loaded_model], 0
	jne .L823ef
	cmp dword ptr [rip + vehicle_drive_option_choice], 0
	jne .L823ef
	cmp dword ptr [rip + vehicle_menu_entry_argument], 0
	je .L846ca
.L823ef:
	lea rdi, [rbp - 304]
	lea rsi, [rbp - 460]
	vzeroupper
	call get_player_position
	test eax, eax
	je .L82e82
	vxorps xmm0, xmm0, xmm0
	lea rsi, [rbp - 112]
	lea rdi, [rbp - 304]
	vmovups ymmword ptr [rsi], ymm0
	vzeroupper
	call get_ped_vehicle
	cmp dword ptr [rip + integrity_block_frame], 0
	je .L82436
	call reset_handling_sliders
.L82436:
	lea rdi, [rbp - 112]
	call get_entity_from_handle
	lea rdi, [rip + vehicles_block_2f0480]
	mov r13, rax
	call get_entity_from_handle
	mov r12d, dword ptr [rip + vehicle_drive_option_choice]
	mov r15, rax
	test r12d, r12d
	je .L82580
	xor ebx, ebx
	mov dword ptr [rip + vehicle_drive_option_choice], 0
	test r13, r13
	je .L82492
	cmp byte ptr [r13 + 48], 2
	jne .L82492
	mov edi, dword ptr [r13 + 156]
	mov eax, GAME_CODE_A5A6C0
	call rax
	test rax, rax
	je .L82492
	mov r14, qword ptr [rax + 88]
	jmp .L82495
.L82492:
	xor r14d, r14d
.L82495:
	cmp r12d, 1
	je .L824f9
	cmp r12d, 2
	je .L824b5
	cmp r12d, 51
	je .L824b5
	cmp r12d, 3
	jne .L824ed
	mov ebx, dword ptr [rip + handling_vehicle_record_id]
	jmp .L824f9
.L824b5:
	mov ebx, dword ptr [rip + handling_slider_state]
	test r14, r14
	setne al
	cmp r12d, 2
	jne .L824ff
	test r14, r14
	je .L824ff
	mov eax, dword ptr [r14 + 8]
	lea rdi, [rip + aRememberedTheH]
	mov dword ptr [rip + handling_vehicle_record_id], eax
	mov esi, dword ptr [rip + handling_vehicle_record_id]
.L824e3:
	call notify_with_vehicle_name
	jmp .L8257a
.L824ed:
	lea edi, [r12 - 1]
	call get_part_hash_by_id
	mov ebx, eax
.L824f9:
	test r14, r14
	setne al
.L824ff:
	cmp r12d, 51
	jne .L82529
	test al, al
	je .L82529
	mov ebx, dword ptr [r14 + 8]
	mov edi, ebx
	call get_vehicle_display_name
	push 2
	pop rdi
	push 4
	pop rsi
	mov rdx, rbx
	xor ecx, ecx
	mov r8, rax
	call queue_favorite_change
	jmp .L8257a
.L82529:
	lea r14, [rip + aGetInACarFirst]
	cmp r12d, 2
	je .L8255a
	cmp r12d, 51
	je .L8255a
	cmp r12d, 3
	jne .L828a5
	cmp dword ptr [rip + handling_vehicle_record_id], 0
	jne .L828b5
	lea r14, [rip + aRememberACarSH]
.L8255a:
	mov rdi, r14
	call translate_text
	mov rdi, rax
	call set_game_text_translated
	mov rdi, r14
.L8256d:
	call translate_text
	mov rdi, rax
	call show_refusal_message
.L8257a:
	inc dword ptr [rip + game_native_call_count]
.L82580:
	mov rax, qword ptr [rip + vehicles_data_2f0488]
	or rax, qword ptr [rip + vehicles_block_2f0480]
	sete al
	cmp r15, r13
	sete cl
	or cl, al
	jne .L825bc
	test r15, r15
	je .L825a8
	mov rdi, r15
	call restore_handling_sliders
.L825a8:
	mov rdi, r15
	call restore_vehicle_wheel_data
	vxorps xmm0, xmm0, xmm0
	vmovaps xmmword ptr [rip + vehicles_block_2f0480], xmm0
.L825bc:
	test r13, r13
	je .L82903
	cmp byte ptr [r13 + 48], 2
	jne .L82903
	mov ebx, dword ptr [rip + handling_slider_state]
	cmp ebx, dword ptr [rip + vehicles_int_2f0494]
	jne .L825e7
	test ebx, ebx
	jne .L825ff
	jmp .L82903
.L825e7:
	mov rdi, r13
	call restore_handling_sliders
	mov rdi, r13
	call restore_vehicle_wheel_data
	test ebx, ebx
	je .L828f7
.L825ff:
	mov dword ptr [rbp - 68], ebx
	xor ebx, ebx
	lea r14, [rip + saved_wheel_field_values]
	xor r15d, r15d
.L8260e:
	cmp r15, 60
	je .L8263e
	lea rax, [rip + vehicles_data_222660]
	mov r12, qword ptr [r14]
	mov rdi, r13
	mov esi, dword ptr [r15 + rax]
	call find_entity_component_by_type
	xor ecx, ecx
	cmp r12, rax
	setne cl
	add r14, 8
	add r15, 12
	or ebx, ecx
	jmp .L8260e
.L8263e:
	mov eax, dword ptr [rip + vehicles_int_2f0494]
	mov r15d, dword ptr [rbp - 68]
	test ebx, ebx
	sete cl
	cmp eax, r15d
	setne dl
	or dl, cl
	je .L82663
	xor eax, r15d
	or ebx, eax
	jne .L8266b
	jmp .L8289e
.L82663:
	mov rdi, r13
	call restore_handling_sliders
.L8266b:
	mov edi, r15d
	call find_data_object_by_hash
	mov rbx, rax
	xor r12d, r12d
	mov qword ptr [rbp - 120], r13
	mov qword ptr [rbp - 312], rax
.L82684:
	cmp r12, 5
	je .L82897
	imul rcx, r12, 12
	lea rax, [rip + vehicles_data_222660]
	mov rdi, r13
	mov r14d, dword ptr [rcx + rax]
	mov qword ptr [rbp - 144], rcx
	mov esi, r14d
	call find_entity_component_by_type
	lea rdx, [rip + saved_wheel_field_values]
	mov rcx, rax
	mov rsi, qword ptr [rdx + 8*r12]
	cmp dword ptr [rip + vehicles_int_2f0494], r15d
	jne .L826cf
	cmp rcx, rsi
	je .L827ba
.L826cf:
	mov al, 1
	mov qword ptr [rbp - 208], rcx
	mov dword ptr [rbp - 192], eax
	test rsi, rsi
	je .L82701
	mov rdi, r13
	call has_entity_component
	test eax, eax
	je .L82701
	mov edi, r12d
	call restore_wheel_field_block
	mov dword ptr [rbp - 192], 0
.L82701:
	cmp dword ptr [rip + vehicles_int_2f0494], r15d
	mov qword ptr [rbp - 64], r12
	setne r12b
	test rbx, rbx
	je .L8274e
	mov rax, qword ptr [rbx + 24]
	mov ecx, dword ptr [rbx + 20]
	test rax, rax
	setne dl
	cmp ecx, 65
	setb sil
	and sil, dl
	cmp sil, 1
	jne .L8274e
	mov ecx, ecx
	xor edx, edx
.L82736:
	cmp rcx, rdx
	je .L8274e
	mov r15, qword ptr [rax + 8*rdx]
	test r15, r15
	je .L82749
	cmp qword ptr [r15], r14
	je .L82751
.L82749:
	inc rdx
	jmp .L82736
.L8274e:
	xor r15d, r15d
.L82751:
	mov r14, qword ptr [rbp - 64]
	mov edi, r14d
	call get_wheel_backup_offset
	mov rcx, qword ptr [rbp - 208]
	mov ebx, eax
	lea rax, [rip + saved_wheel_field_values]
	mov qword ptr [rax + 8*r14], rcx
	test r15, r15
	je .L82792
	mov rdi, r15
	mov esi, r14d
	xor edx, edx
	lea rcx, [rbp - 256]
	call get_wheel_field_pointer
	mov eax, dword ptr [rbp - 256]
	jmp .L82794
.L82792:
	xor eax, eax
.L82794:
	xor r14d, r14d
	sub eax, 1
	jae .L827c2
.L8279c:
	mov r12, qword ptr [rbp - 64]
	mov r13, qword ptr [rbp - 120]
	mov r15d, dword ptr [rbp - 68]
	mov rbx, qword ptr [rbp - 312]
	lea rax, [rip + wheel_field_changed_marks]
	mov byte ptr [r12 + rax], r14b
.L827ba:
	inc r12
	jmp .L82684
.L827c2:
	mov dword ptr [rbp - 264], eax
	lea rax, [rip + vehicles_data_222660]
	movsxd rcx, ebx
	add rcx, qword ptr [rip + long_2f0598]
	mov qword ptr [rbp - 152], r15
	mov r15, qword ptr [rbp - 64]
	lea r13, [rbp - 400]
	add qword ptr [rbp - 144], rax
	mov eax, dword ptr [rbp - 192]
	or al, r12b
	mov qword ptr [rbp - 448], rcx
	mov dword ptr [rbp - 192], eax
.L82808:
	mov rdi, qword ptr [rbp - 208]
	mov esi, r15d
	mov edx, r14d
	mov rcx, r13
	call get_wheel_field_pointer
	test rax, rax
	je .L8279c
	mov rcx, qword ptr [rbp - 144]
	cmp byte ptr [rbp - 192], 0
	mov rbx, rax
	movzx r12d, word ptr [rcx + 10]
	je .L82857
	mov edi, r14d
	mov rsi, rbx
	mov rdx, r12
	imul edi, r12d
	add rdi, qword ptr [rbp - 448]
	call memcpy
.L82857:
	mov edx, dword ptr [rbp - 264]
	mov r15, qword ptr [rbp - 64]
	mov rdi, qword ptr [rbp - 152]
	lea r13, [rbp - 400]
	mov rcx, r13
	cmp r14d, edx
	mov esi, r15d
	cmovl edx, r14d
	call get_wheel_field_pointer
	mov rdi, rbx
	mov rsi, rax
	mov rdx, r12
	call memcpy
	inc r14d
	jmp .L82808
.L82897:
	mov dword ptr [rip + vehicles_int_2f0494], r15d
.L8289e:
	vmovaps xmm0, xmmword ptr [rbp - 112]
	jmp .L828fb
.L828a5:
	setle al
	test ebx, ebx
	setne cl
	or cl, al
	je .L84241
.L828b5:
	test ebx, ebx
	je .L842b0
	mov edi, ebx
	call find_data_object_by_hash
	test rax, rax
	je .L8466e
	mov dword ptr [rip + handling_slider_state], ebx
	push 3
	pop rdi
	call play_ui_sound
	test r13, r13
	lea rax, [rip + aNextCarGetsThe]
	lea rdi, [rip + aHandlingOf]
	mov esi, ebx
	cmove rdi, rax
	jmp .L824e3
.L828f7:
	vxorps xmm0, xmm0, xmm0
.L828fb:
	vmovaps xmmword ptr [rip + vehicles_block_2f0480], xmm0
.L82903:
	vmovss xmm0, dword ptr [rip + int_2403c8]
	xor eax, eax
	lea rcx, [rip + vehicle_handling_slider_values]
	lea r13, [rip + handling_slider_display_values]
.L8291b:
	cmp rax, 32
	je .L82936
	vcvtsi2ss xmm1, xmm15, dword ptr [rax + rcx]
	vmulss xmm1, xmm1, xmm0
	vmovss dword ptr [rax + r13], xmm1
	add rax, 4
	jmp .L8291b
.L82936:
	lea rdi, [rbp - 112]
	call get_entity_from_handle
	lea rdi, [rip + vehicle_hint_vehicle]
	mov r12, rax
	call get_entity_from_handle
	test rax, rax
	je .L82960
	cmp rax, r12
	je .L82960
	mov rdi, rax
	call restore_handling_sliders
.L82960:
	test r12, r12
	je .L82b57
	vmovaps xmm0, xmmword ptr [rbp - 112]
	vmovaps xmmword ptr [rip + vehicle_hint_vehicle], xmm0
	cmp byte ptr [r12 + 48], 2
	jne .L82b63
	lea rbx, [rip + handling_base_multipliers]
	xor r14d, r14d
	lea r15, [rbp - 400]
	mov qword ptr [rbp - 208], r12
.L8299a:
	cmp r14, 8
	je .L82b63
	vxorps xmm0, xmm0, xmm0
	cmp r14, 6
	je .L829b6
	vmovss xmm0, dword ptr [rip + int_23fd10]
.L829b6:
	mov rax, r14
	lea rcx, [rip + pointer_224970]
	mov rdi, r12
	vmovss dword ptr [rbp - 64], xmm0
	shl rax, 5
	mov esi, dword ptr [rax + rcx + 8]
	call find_entity_component_by_type
	vmovss xmm0, dword ptr [rbp - 64]
	test rax, rax
	je .L82b44
	vmovss xmm2, dword ptr [r13 + 4*r14]
	mov r12, rax
	vucomiss xmm0, xmm2
	setnp al
	sete cl
	and cl, al
	lea rax, [rip + saved_handling_values]
	mov rsi, qword ptr [rax + 8*r14]
	test rsi, rsi
	sete al
	test cl, al
	jne .L82b44
	cmp rsi, r12
	je .L82af7
	vmovaps xmm1, xmm0
	test rsi, rsi
	je .L82a72
	mov rdi, qword ptr [rbp - 208]
	call has_entity_component
	vmovss xmm0, dword ptr [rbp - 64]
	vmovaps xmm1, xmm0
	test eax, eax
	je .L82a72
	lea rax, [rip + handling_original_values]
	mov esi, r14d
	vmovss xmm1, dword ptr [rax + 4*r14]
	lea rax, [rip + saved_handling_values]
	mov rdi, qword ptr [rax + 8*r14]
	vmovss dword ptr [rbp - 144], xmm1
	call apply_handling_multiplier
	vmovss xmm1, dword ptr [rbp - 144]
	vmovss xmm0, dword ptr [rbp - 64]
.L82a72:
	xor r13d, r13d
	vmovss dword ptr [rbp - 144], xmm1
.L82a7d:
	cmp r13, 4
	je .L82acb
	mov rdi, r12
	mov esi, r14d
	mov edx, r13d
	mov rcx, r15
	call get_handling_field_pointer
	test rax, rax
	je .L82aad
	vmovss xmm0, dword ptr [rax]
	cmp r14, 6
	jne .L82ab3
	vsubss xmm1, xmm0, dword ptr [rbp - 144]
	jmp .L82abb
.L82aad:
	vxorps xmm1, xmm1, xmm1
	jmp .L82abb
.L82ab3:
	vdivss xmm1, xmm0, dword ptr [rbp - 144]
.L82abb:
	vmovss xmm0, dword ptr [rbp - 64]
	vmovss dword ptr [rbx + 4*r13], xmm1
	inc r13
	jmp .L82a7d
.L82acb:
	lea r13, [rip + handling_slider_display_values]
	lea rax, [rip + saved_handling_values]
	vmovaps xmm1, xmm0
	vmovss xmm2, dword ptr [r13 + 4*r14]
	mov qword ptr [rax + 8*r14], r12
	lea rax, [rip + handling_original_values]
	vmovss dword ptr [rax + 4*r14], xmm0
	jmp .L82b04
.L82af7:
	lea rax, [rip + handling_original_values]
	vmovss xmm1, dword ptr [rax + 4*r14]
.L82b04:
	vucomiss xmm1, xmm2
	jne .L82b0c
	jnp .L82b30
.L82b0c:
	mov rdi, r12
	mov esi, r14d
	vmovaps xmm0, xmm2
	vmovss dword ptr [rbp - 144], xmm2
	call apply_handling_multiplier
	vmovss xmm2, dword ptr [rbp - 144]
	vmovss xmm0, dword ptr [rbp - 64]
.L82b30:
	vucomiss xmm2, xmm0
	jne .L82b44
	jp .L82b44
	lea rax, [rip + saved_handling_values]
	and qword ptr [rax + 8*r14], 0
.L82b44:
	mov r12, qword ptr [rbp - 208]
	inc r14
	add rbx, 16
	jmp .L8299a
.L82b57:
	vxorps xmm0, xmm0, xmm0
	vmovaps xmmword ptr [rip + vehicle_hint_vehicle], xmm0
.L82b63:
	cmp dword ptr [rip + is_handling_reset_requested], 0
	jne .L82c17
	mov eax, dword ptr [rip + handling_loaded_model]
	cmp eax, dword ptr [rip + handling_applied_model]
	jne .L82c17
	lea rdi, [rbp - 112]
	call get_entity_from_handle
	cmp dword ptr [rip + handling_loaded_model], 0
	je .L83948
	mov rbx, rax
	test rax, rax
	je .L82bbe
	mov rax, qword ptr [rbp - 112]
	cmp rax, qword ptr [rip + handling_applied_vehicle]
	jne .L82bbe
	mov rax, qword ptr [rbp - 104]
	cmp rax, qword ptr [rip + vehicles_data_2f05a8]
	je .L82c4c
.L82bbe:
	mov eax, dword ptr [rip + menu_frame_counter]
	push 30
	pop rcx
	xor edx, edx
	div ecx
	cmp edx, 27
	jne .L82c4c
	mov rax, qword ptr [rip + vehicles_data_2f05a8]
	or rax, qword ptr [rip + handling_applied_vehicle]
	je .L82c01
	lea rdi, [rip + handling_applied_vehicle]
	call get_entity_from_handle
	test rax, rax
	je .L82c01
	lea rdi, [rip + handling_applied_vehicle]
	vxorps xmm0, xmm0, xmm0
	call set_vehicle_float_setting
.L82c01:
	test rbx, rbx
	je .L83948
	vmovaps xmm0, xmmword ptr [rbp - 112]
	vmovaps xmmword ptr [rip + handling_applied_vehicle], xmm0
.L82c17:
	mov dword ptr [rip + is_handling_reset_requested], 0
	lea rdi, [rbp - 112]
	mov eax, dword ptr [rip + handling_loaded_model]
	mov dword ptr [rip + handling_applied_model], eax
	call get_entity_from_handle
	test rax, rax
	je .L82c4c
	vcvtsi2ss xmm0, xmm15, dword ptr [rip + handling_loaded_model]
	lea rdi, [rbp - 112]
	call set_vehicle_float_setting
.L82c4c:
	call get_loader_file_channel
	lea rdi, [rbp - 112]
	mov r12, rax
	call get_entity_from_handle
	and dword ptr [rbp - 432], 0
	and dword ptr [rbp - 168], 0
	mov r14d, dword ptr [rip + vehicle_menu_entry_argument]
	test r14d, r14d
	je .L82e82
	mov ecx, r14d
	mov rbx, rax
	and ecx, -2
	cmp ecx, 60
	jne .L82d67
	test rbx, rbx
	je .L82d95
	cmp byte ptr [rbx + 48], 2
	lea r15, [rip + aNeedsTheLoader]
	jne .L82e5c
	lea rdi, [rbp - 112]
	call get_model_hash_by_handle
	mov rdi, rax
	call find_vehicle_table_index
	mov rdx, r12
	test eax, eax
	mov r12d, eax
	setns al
	test rdx, rdx
	setne cl
	test al, cl
	je .L83a0a
	lea rsi, [rbp - 400]
	mov rdi, rbx
	mov qword ptr [rbp - 152], rdx
	call read_handling_values
	mov eax, r12d
	lea rcx, [rip + data_2668f0]
	lea rbx, [rip + data_26eb50]
	shl rax, 4
	movzx eax, word ptr [rax + rcx + 14]
	xor ecx, ecx
	add rbx, rax
	push 95
	pop rdx
	lea rax, [rip + handling_file_suffix_text]
	mov rsi, rbx
.L82d13:
	movzx r8d, byte ptr [rsi]
	movsxd rdi, ecx
	test r8d, r8d
	je .L83a22
	cmp ecx, 26
	jg .L83a22
	lea r9d, [r8 - 48]
	cmp r9b, 10
	jb .L82d53
	mov r9d, r8d
	or r9b, 32
	add r9b, -97
	cmp r9b, 26
	jb .L82d53
	cmp r8d, 45
	je .L82d53
	cmp r8d, 32
	jne .L82d62
.L82d53:
	cmp r8d, 32
	cmove r8d, edx
	inc ecx
	mov byte ptr [rdi + rax + 4], r8b
.L82d62:
	inc rsi
	jmp .L82d13
.L82d67:
	test r12, r12
	je .L82db9
	lea rdi, [rip + vehicles_data_2f05b0]
	lea rdx, [rbp - 432]
	lea rcx, [rbp - 168]
	mov rsi, r12
	call poll_loader_file_reply
	mov r15d, eax
	test eax, eax
	jne .L82dbd
	jmp .L82e82
.L82d95:
	test r12, r12
	lea rax, [rip + aNeedsTheLoader]
	lea r15, [rip + aGetInACarFirst]
	mov dword ptr [rip + vehicle_menu_entry_argument], 0
	cmove r15, rax
	jmp .L82e72
.L82db9:
	push -2
	pop r15
.L82dbd:
	xor ecx, ecx
	cmp r15d, -1
	lea eax, [r14 - 2]
	cmove ecx, eax
	mov dword ptr [rip + vehicle_menu_entry_argument], ecx
	je .L82e82
	mov r12d, dword ptr [rbp - 432]
	mov r13d, dword ptr [rbp - 168]
	cmp r14d, 63
	lea rax, [rip + data_25a8c6]
	lea rdx, [rip + aWrite]
	lea rdi, [rip + aHandlingFileSS]
	lea rsi, [rip + vehicles_data_2f06ac]
	mov ecx, r15d
	cmove rdx, rax
	xor eax, eax
	mov r8d, r12d
	mov r9d, r13d
	call write_log_line
	test r15d, r15d
	setns al
	test r12d, r12d
	sete cl
	test al, cl
	jne .L8396c
	test r15d, r15d
	js .L8424d
	cmp r12d, -27
	je .L846b2
	cmp r12d, -2
	je .L846a6
	cmp r12d, -22
	jne .L846be
	lea rdi, [rip + aLoaderUpdateNe_1]
	jmp .L82e75
.L82e5c:
	mov dword ptr [rip + vehicle_menu_entry_argument], 0
	test r12, r12
	je .L82e72
.L82e6b:
	lea r15, [rip + aThisModelCanTB]
.L82e72:
	mov rdi, r15
.L82e75:
	call translate_text
	mov rdi, rax
.L82e7d:
	call show_refusal_message
.L82e82:
	mov eax, dword ptr [rip + menu_frame_counter]
	xor edx, edx
	push 15
	pop rcx
	div ecx
	cmp edx, 7
	jne .L82ed8
	lea rdi, [rbp - 304]
	lea rsi, [rbp - 460]
	vzeroupper
	call get_player_position
	test eax, eax
	je .L82ed8
	lea rbx, [rbp - 512]
	lea rdi, [rbp - 304]
	mov rsi, rbx
	call get_ped_vehicle
	mov rdi, rbx
	call remove_vehicle_recipe_token
	lea rdi, [rip + current_vehicle_handle]
	call remove_vehicle_recipe_token
.L82ed8:
	mov ebx, dword ptr [rip + vehicle_menu_option_value]
	test ebx, ebx
	je .L82fa6
	cmp ebx, 4
	je .L83015
	lea rdi, [rbp - 400]
	mov dword ptr [rip + vehicle_menu_option_value], 0
	vzeroupper
	call get_player_ped
	test rax, rax
	je .L83001
	lea rdi, [rbp - 400]
	lea rsi, [rbp - 256]
	call get_ped_vehicle
	test rax, rax
	je .L83001
	lea rdi, [rbp - 256]
	call get_entity_from_handle
	test rax, rax
	je .L83001
	lea rdi, [rbp - 256]
	call get_entity_from_handle
	mov rdi, rax
	mov esi, 2721688626
	call get_vehicle_part_value
	test eax, eax
	je .L839fe
	cmp ebx, 3
	je .L8395d
	cmp ebx, 2
	jne .L84259
	lea rbx, [rbp - 256]
	mov rdi, rbx
	call forget_tracked_vehicle
	push 2
	pop rdx
	mov edi, NATIVE_RESET_VEHICLE_NUMBER_PLATE_TEXT
	mov rsi, rbx
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	push 3
	pop rdi
	call play_ui_sound
	jmp .L83015
.L82fa6:
	cmp byte ptr [rip + is_vehicle_task_running], 1
	jne .L83015
	cmp dword ptr [GAME_C7757FC], 0
	je .L83015
	mov byte ptr [rip + is_vehicle_task_running], 0
	mov eax, dword ptr [GAME_C7757FC]
	cmp eax, 1
	jne .L83015
	mov eax, GAME_C775810
.L82fd1:
	mov cl, byte ptr [rax]
	inc rax
	cmp cl, 32
	je .L82fd1
	xor edx, edx
	lea rsi, [rip + custom_plate_text]
.L82fe4:
	test cl, cl
	je .L83959
	cmp rdx, 7
	ja .L83959
	mov byte ptr [rdx + rsi], cl
	mov cl, byte ptr [rax + rdx]
	inc rdx
	jmp .L82fe4
.L83001:
	lea rdi, [rip + aGetInAVehicleF]
.L83008:
	call translate_text
	mov rdi, rax
	call show_refusal_message
.L83015:
	mov eax, dword ptr [rip + menu_frame_counter]
	xor edx, edx
	push 10
	pop rcx
	div ecx
	cmp edx, 3
	jne .L831e3
	vxorps xmm0, xmm0, xmm0
	lea rdi, [rbp - 400]
	vmovaps xmmword ptr [rbp - 256], xmm0
	vzeroupper
	call get_player_ped
	test rax, rax
	je .L83074
	lea rdi, [rbp - 400]
	lea rsi, [rbp - 256]
	call get_ped_vehicle
	test rax, rax
	je .L83074
	lea rdi, [rbp - 256]
	call get_entity_from_handle
	mov r15, rax
	jmp .L83077
.L83074:
	xor r15d, r15d
.L83077:
	mov rdi, r15
	call is_entity_vehicle
	test eax, eax
	je .L830c0
	mov edi, dword ptr [r15 + 156]
	mov eax, GAME_CODE_A9CB50
	call rax
	test rax, rax
	je .L830c0
	mov rdi, r15
	mov esi, 2721688626
	mov r12, rax
	call get_vehicle_part_value
	mov rdi, r15
	mov esi, 3860399160
	mov r14d, eax
	mov dword ptr [rbp - 112], eax
	call get_vehicle_part_value
	mov ebx, eax
	mov dil, 1
	jmp .L830ce
.L830c0:
	and dword ptr [rbp - 112], 0
	xor r14d, r14d
	xor r12d, r12d
	xor edi, edi
	xor ebx, ebx
.L830ce:
	mov rdx, qword ptr [rbp - 256]
	mov rsi, qword ptr [rbp - 248]
	mov rcx, qword ptr [rip + vehicles_long_2f16d8]
	mov r8, qword ptr [rip + vehicles_long_2f16e0]
	test r14d, r14d
	mov dword ptr [rbp - 432], r14d
	mov dword ptr [rbp - 108], ebx
	mov dword ptr [rbp - 428], ebx
	sete al
	and al, dil
	movzx eax, al
	xor rcx, rdx
	xor r8, rsi
	or r8, rcx
	sete cl
	test dil, dil
	je .L831aa
	cmp rdx, qword ptr [rip + vehicles_long_2f16c8]
	jne .L831aa
	cmp rsi, qword ptr [rip + vehicles_long_2f16d0]
	jne .L831aa
	mov edi, dword ptr [rip + menu_frame_counter]
	sub edi, dword ptr [rip + vehicle_action_started_at]
	cmp edi, 30
	jl .L831e3
	mov edi, dword ptr [rip + handling_file_row_value]
	cmp edi, dword ptr [rip + vehicles_int_2f16f4]
	jne .L83903
	cmp edi, eax
	je .L84569
	mov edx, dword ptr [rip + menu_frame_counter]
	sub edx, dword ptr [rip + handling_apply_started_at]
	cmp edx, 60
	jb .L84569
	test eax, eax
	jne .L83193
	cmp ebx, 551014314
	jne .L83193
	xor edx, edx
	test cl, cl
	je .L8318d
	mov edx, dword ptr [rip + vehicles_int_2f16ec]
.L8318d:
	mov dword ptr [rbp - 428], edx
.L83193:
	mov dword ptr [rip + vehicles_int_2f16f4], eax
	mov dword ptr [rip + handling_file_row_value], eax
	inc dword ptr [rip + game_native_call_count]
	jmp .L84569
.L831aa:
	mov qword ptr [rip + vehicles_long_2f16c8], rdx
	mov qword ptr [rip + vehicles_long_2f16d0], rsi
	mov ecx, dword ptr [rip + menu_frame_counter]
	add ecx, -60
	mov dword ptr [rip + handling_apply_started_at], ecx
	mov ecx, dword ptr [rip + handling_file_row_value]
	cmp ecx, eax
	je .L831dd
	mov dword ptr [rip + handling_file_row_value], eax
	inc dword ptr [rip + game_native_call_count]
.L831dd:
	mov dword ptr [rip + vehicles_int_2f16f4], eax
.L831e3:
	cmp dword ptr [rip + is_plate_skip_current_car], 0
	je .L83299
	lea rdi, [rbp - 400]
	vzeroupper
	call get_player_ped
	test rax, rax
	je .L8327e
	lea rdi, [rbp - 400]
	lea rsi, [rbp - 256]
	call get_ped_vehicle
	test rax, rax
	je .L8327e
	lea rdi, [rbp - 256]
	call get_entity_from_handle
	test rax, rax
	je .L8327e
	cmp byte ptr [rax + 48], 2
	jne .L8327e
	mov ecx, dword ptr [rip + is_plate_skip_current_car]
	cmp ecx, 2
	je .L84042
	cmp ecx, 1
	jne .L83299
	lea rsi, [rbp - 256]
	push 2
	pop rdx
	mov edi, NATIVE_RESET_VEHICLE_NUMBER_PLATE_TEXT
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	mov dword ptr [rip + is_plate_skip_current_car], 2
	mov eax, dword ptr [rip + menu_frame_counter]
	add eax, 6
	mov dword ptr [rip + vehicles_int_2effdc], eax
	jmp .L83299
.L8327e:
	and dword ptr [rip + is_plate_skip_current_car], 0
	lea rdi, [rip + aNotInAVehicle]
.L8328c:
	call translate_text
	mov rdi, rax
	call show_refusal_message
.L83299:
	mov eax, dword ptr [rip + vehicle_menu_option_value]
	cmp eax, 4
	jne .L833e7
	cmp byte ptr [rip + vehicles_byte_2effe8], 0
	jne .L8331b
	mov eax, 2424539667
	lea rbx, [rbp - 256]
	vxorps xmm0, xmm0, xmm0
	lea r14, [rbp - 400]
	add rax, 143205801
	vmovups ymmword ptr [r14], ymm0
	mov qword ptr [rbx], rax
	push 1
	pop r15
	mov edi, NATIVE_TEXT_BLOCK_REQUEST
	mov rsi, rbx
	mov edx, r15d
	mov rcx, r14
	vzeroupper
	call call_native_guarded
	mov edi, NATIVE_TEXT_BLOCK_IS_LOADED
	mov rsi, rbx
	mov edx, r15d
	mov rcx, r14
	call call_native_guarded
	cmp qword ptr [r14], 0
	je .L838ee
	and dword ptr [rip + vehicles_int_2effe4], 0
	mov byte ptr [rip + vehicles_byte_2effe8], 1
.L8331b:
	push 4
	pop r13
	lea rbx, [rip + vehicles_int_2effe4]
	lea r15, [rip + data_25feb6]
	lea r14, [rip + aPdXS]
.L83334:
	sub r13d, 1
	jb .L833e7
	cmp dword ptr [rip + open_menu_page_id], 0
	mov edi, 2721688626
	js .L83368
	mov eax, dword ptr [rip + open_menu_page_id]
	cmp eax, 122
	jg .L83368
	movsxd rax, dword ptr [rip + open_menu_page_id]
	lea rcx, [rip + data_271590]
	mov edi, dword ptr [rcx + 8*rax]
.L83368:
	mov rsi, rbx
	vzeroupper
	call find_recipe_token_entry
	test rax, rax
	je .L833d6
	mov r12, rax
	movabs rax, -4294967296
	mov rdi, r12
	mov qword ptr [rbp - 400], rax
	call find_part_definition
	test eax, eax
	je .L833bf
	mov esi, eax
	lea rdi, [rbp - 400]
	mov eax, GAME_CODE_3D1DC90
	call rax
	mov esi, dword ptr [r12 + 28]
	test rax, rax
	je .L833c4
	cmp byte ptr [rax], 0
	mov rdx, r15
	je .L833c7
	mov rdx, rax
	jmp .L833c7
.L833bf:
	mov esi, dword ptr [r12 + 28]
.L833c4:
	mov rdx, r15
.L833c7:
	mov rdi, r14
	xor eax, eax
	call write_log_line
	jmp .L83334
.L833d6:
	mov dword ptr [rip + vehicle_menu_option_value], 0
	mov byte ptr [rip + vehicles_byte_2effe8], 0
.L833e7:
	cmp dword ptr [rip + int_2effec], 0
	je .L8366b
	mov edi, GAME_DC27180
	mov dword ptr [rip + int_2effec], 0
	vzeroupper
	call read_game_global_pointer
	mov r14, rax
	xor ebx, ebx
	test rax, rax
	je .L8341b
	mov r12, qword ptr [r14 + 32]
	jmp .L8341e
.L8341b:
	xor r12d, r12d
.L8341e:
	mov rdi, r12
	call is_valid_pointer
	test eax, eax
	je .L835b9
	cmp qword ptr [r14], 0
	je .L835b9
	lea rdi, [rbp - 112]
	lea rsi, [rbp - 168]
	call get_player_position
	test eax, eax
	je .L835b9
	vmovss xmm0, dword ptr [rbp - 168]
	vmovss xmm1, dword ptr [rbp - 164]
	mov ebx, dword ptr [r14 + 12]
	xor r15d, r15d
	mov qword ptr [rbp - 192], 0
	mov qword ptr [rbp - 64], r12
	vmovss dword ptr [rbp - 144], xmm0
	vmovss dword ptr [rbp - 208], xmm1
.L83486:
	cmp ebx, 65535
	ja .L835b2
	cmp r15, rbx
	jae .L835b2
	mov eax, dword ptr [r12 + 4*r15]
	not eax
	test eax, 131071
	jne .L835aa
	mov r13d, dword ptr [r14 + 8]
	imul r13, r15
	add r13, qword ptr [r14]
	cmp byte ptr [r13 + 48], 2
	jne .L835aa
	mov rdi, r13
	lea rsi, [rbp - 280]
	vzeroupper
	call get_entity_coords_2d
	vmovss xmm1, dword ptr [rbp - 276]
	vmovss xmm0, dword ptr [rbp - 280]
	vmovss xmm2, dword ptr [rip + int_2407f4]
	xor r12d, r12d
	vsubss xmm1, xmm1, dword ptr [rbp - 208]
	vsubss xmm0, xmm0, dword ptr [rbp - 144]
	vmulss xmm1, xmm1, xmm1
	vfmadd231ss xmm1, xmm0, xmm0
	vucomiss xmm2, xmm1
	jb .L8351e
	mov rdi, r13
	mov esi, 2354512418
	call get_vehicle_part_value
	mov r12d, eax
.L8351e:
	vxorps xmm0, xmm0, xmm0
	vmovaps xmmword ptr [rbp - 432], xmm0
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [rbp - 400], ymm0
	test r12d, r12d
	je .L835a6
	mov rdi, r13
	lea rsi, [rbp - 432]
	vzeroupper
	call get_entity_script_handle
	mov rcx, qword ptr [rbp - 424]
	mov rax, qword ptr [rbp - 432]
	mov rdx, rcx
	or rdx, rax
	je .L835a6
	mov qword ptr [rbp - 256], rax
	mov eax, r12d
	mov qword ptr [rbp - 248], rcx
	mov edi, NATIVE_REMOVE_MOD_ITEM_FROM_VEHICLE
	lea rsi, [rbp - 256]
	mov qword ptr [rbp - 240], rax
	push 3
	pop rdx
	lea rcx, [rbp - 400]
	call call_native_guarded
	mov rax, qword ptr [rbp - 192]
	inc eax
	mov qword ptr [rbp - 192], rax
.L835a6:
	mov r12, qword ptr [rbp - 64]
.L835aa:
	inc r15
	jmp .L83486
.L835b2:
	mov rbx, qword ptr [rbp - 192]
.L835b9:
	lea rdi, [rip + aTrackersRemove]
	mov esi, ebx
	xor eax, eax
	vzeroupper
	call write_log_line
	lea rdi, [rip + aTrackersRemove_0]
	lea r14, [rbp - 336]
	lea r15, [rbp - 348]
	call translate_text
	lea rdi, [rbp - 400]
	mov rsi, r15
	mov rdx, rax
	call copy_utf8_string
	mov rdi, rax
	mov esi, ebx
	call append_number
	mov r15, rax
	test ebx, ebx
	je .L83631
	lea rdx, [rip + data_265828]
	mov rdi, r15
	mov rsi, r14
	call copy_utf8_string
	lea rdi, [rbp - 400]
	call set_game_text_translated
	push 3
	pop rdi
	call play_ui_sound
	jmp .L8366b
.L83631:
	lea rdi, [rip + aNoneWithin150M]
	call translate_text
	mov rdi, r15
	mov rsi, r14
	mov rdx, rax
	call copy_utf8_string
	lea rdi, [rbp - 400]
	call set_game_text_translated
	lea rdi, [rip + aNoTrackersWith]
	call translate_text
	mov rdi, rax
	call show_refusal_message
.L8366b:
	mov ebx, dword ptr [rip + vehicle_menu_offset_choice]
	test ebx, ebx
	je .L83717
	lea rdi, [rbp - 304]
	lea rsi, [rbp - 460]
	vzeroupper
	call get_player_position
	test eax, eax
	je .L83717
	mov eax, ebx
	mov dword ptr [rip + vehicle_menu_offset_choice], 0
	and eax, -2
	cmp eax, 8
	jne .L836c2
	lea rcx, [rbp - 512]
	mov edi, NATIVE_GET_LAST_DRIVEN_VEHICLE
	xor esi, esi
	xor edx, edx
	call call_native_guarded
	jmp .L836d5
.L836c2:
	lea rdi, [rbp - 304]
	lea rsi, [rbp - 512]
	call get_ped_vehicle
.L836d5:
	lea rdi, [rbp - 512]
	call get_entity_from_handle
	test rax, rax
	je .L83703
	lea r14, [rbp - 512]
	mov rdi, r14
	call is_locked_target_entity
	mov rdi, r14
	mov esi, ebx
	mov edx, eax
	call apply_vehicle_action
	jmp .L83717
.L83703:
	lea rdi, [rip + aNoVehicle]
	call translate_text
	mov rdi, rax
	call show_refusal_message
.L83717:
	mov r15d, dword ptr [rip + int_2efff4]
	mov r12d, dword ptr [rip + vehicle_driving_saved_value]
	cmp dword ptr [rip + vehicles_int_2efffc], 0
	je .L83733
	push 1
	pop rbx
	jmp .L8373f
.L83733:
	xor ebx, ebx
	cmp dword ptr [rip + is_vehicle_input_locked], 0
	setne bl
.L8373f:
	xor r14d, r14d
	cmp dword ptr [rip + vehicles_int_2f0000], 0
	setne r14b
	lea r13d, [rbx + 2*r14]
	cmp r13d, dword ptr [rip + vehicles_int_2efff8]
	jne .L83774
	test r13d, r13d
	je .L837f2
	mov eax, dword ptr [rip + menu_frame_counter]
	xor edx, edx
	push 15
	pop rcx
	div ecx
	test edx, edx
	jne .L837f2
.L83774:
	vxorps xmm0, xmm0, xmm0
	lea rdi, [rbp - 304]
	lea rsi, [rbp - 460]
	mov dword ptr [rbp - 64], r12d
	mov r12d, r15d
	add r14d, r14d
	vmovaps xmmword ptr [rbp - 512], xmm0
	vzeroupper
	call get_player_position
	test eax, eax
	je .L837b7
	lea rdi, [rbp - 304]
	lea rsi, [rbp - 512]
	call get_ped_vehicle
.L837b7:
	lea r15, [rbp - 512]
	xor edi, edi
	mov edx, ebx
	mov rsi, r15
	call apply_vehicle_protection
	shr r14d
	push 1
	pop rdi
	mov rsi, r15
	mov edx, r14d
	call apply_vehicle_protection
	vxorps xmm0, xmm0, xmm0
	mov dword ptr [rip + vehicles_int_2efff8], r13d
	vmovaps xmmword ptr [r15], xmm0
	mov r15d, r12d
	mov r12d, dword ptr [rbp - 64]
.L837f2:
	test r15d, r15d
	jne .L83804
	cmp r12d, dword ptr [rip + vehicle_driving_entity_value]
	je .L838ee
.L83804:
	lea rdi, [rbp - 304]
	lea rsi, [rbp - 460]
	mov dword ptr [rip + int_2efff4], 0
	mov dword ptr [rip + vehicle_driving_entity_value], r12d
	vzeroupper
	call get_player_position
	test eax, eax
	je .L838ee
	lea rbx, [rbp - 512]
	lea rdi, [rbp - 304]
	mov rsi, rbx
	call get_ped_vehicle
	mov rdi, rbx
	call get_entity_from_handle
	test rax, rax
	je .L8388f
	test r15d, r15d
	je .L838a5
	lea rsi, [rbp - 512]
	push 2
	pop rdx
	lea rcx, [rbp - 560]
	mov edi, NATIVE_RESET_ALL_VEHICLE_DIRT
	call call_native_guarded
	and dword ptr [rip + vehicle_driving_entity_value], 0
	mov dword ptr [rip + vehicle_driving_saved_value], 0
	inc dword ptr [rip + game_native_call_count]
	jmp .L838e6
.L8388f:
	lea rdi, [rip + aNotInAVehicle]
	call translate_text
	mov rdi, rax
	call show_refusal_message
	jmp .L838ee
.L838a5:
	test r12d, r12d
	js .L838e6
	vmovaps xmm0, xmmword ptr [rbp - 512]
	lea rsi, [rbp - 400]
	vmovaps xmmword ptr [rsi], xmm0
	vcvtsi2ss xmm0, xmm15, r12d
	vmulss xmm0, xmm0, dword ptr [rip + int_2403c8]
	vmovd eax, xmm0
	mov qword ptr [rsi + 16], rax
	push 3
	pop rdx
	lea rcx, [rbp - 560]
	mov edi, NATIVE_SET_VEHICLE_DIRT_LEVEL
	call call_native_guarded
.L838e6:
	push 3
	pop rdi
	call play_ui_sound
.L838ee:
	add rsp, 536
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
.L83903:
	cmp dword ptr [rip + handling_file_row_value], 0
	je .L8417c
	movabs rax, 2366588458257874944
	mov edi, 551014314
	mov qword ptr [rip + vehicles_long_2f16d8], rdx
	mov qword ptr [rip + vehicles_long_2f16e0], rsi
	mov dword ptr [rip + vehicles_int_2f16e8], r14d
	mov dword ptr [rip + vehicles_int_2f16ec], ebx
	mov qword ptr [rbp - 432], rax
	xor eax, eax
	jmp .L84532
.L83948:
	vxorps xmm0, xmm0, xmm0
	vmovaps xmmword ptr [rip + handling_applied_vehicle], xmm0
	jmp .L82c4c
.L83959:
	mov byte ptr [rdx + rsi], 0
.L8395d:
	mov dword ptr [rip + is_plate_skip_current_car], 1
	jmp .L83015
.L8396c:
	cmp r14d, 62
	jne .L841a1
	lea rdi, [rip + aHandlingSaved]
	call translate_text
	lea rbx, [rip + handling_file_path_text]
	lea rsi, [rip + vehicles_data_2f061c]
	mov rdx, rax
	mov rdi, rbx
	call copy_utf8_string
	lea rsi, [rip + vehicles_data_2f06ac]
	mov rdi, rax
	call append_string
	lea rsi, [rip + aTxtN]
	mov rdi, rax
	call append_string
	lea rdi, [rip + aFolder]
	mov r14, rax
	lea r15, [rax + 40]
	call translate_text
	mov rdi, r14
	mov rsi, r15
	mov rdx, rax
	call copy_utf8_string
	lea rsi, [rip + aDataLeonidaHan]
	mov rdi, rax
	call append_string
	mov rdi, rbx
.L839ec:
	call set_game_text_translated
	push 3
	pop rdi
	call play_ui_sound
	jmp .L82e82
.L839fe:
	lea rdi, [rip + aNoPlate]
	jmp .L83008
.L83a0a:
	mov dword ptr [rip + vehicle_menu_entry_argument], 0
	test rdx, rdx
	jne .L82e6b
	jmp .L82e72
.L83a22:
	mov byte ptr [rdi + rax + 4], 0
	cmp r14d, 60
	jne .L842d7
	lea rdi, [rip + handling_export_text]
	lea rsi, [rip + aLeonidaHandlin]
	call append_string
	mov rdi, rax
	mov rsi, rbx
	call append_string
	lea rsi, [rip + aChangeTheNumbe]
	mov rdi, rax
	call append_string
	mov r12, rax
	xor r15d, r15d
	lea rbx, [rip + vehicles_text_2656c1]
.L83a6b:
	cmp r15, 8
	je .L83afe
	cmp r15, 9
	je .L842de
	mov eax, dword ptr [rbp - 336]
	bt eax, r15d
	jae .L83b43
	mov rax, r15
	lea rcx, [rip + vehicles_data_27b280]
	shl rax, 6
	vmovss xmm0, dword ptr [rax + rcx]
	lea r13, [rcx + rax]
	vmulss xmm2, xmm0, dword ptr [rbp + 4*r15 - 400]
	vmulss xmm3, xmm0, dword ptr [rbp + 4*r15 - 368]
	vmovaps xmmword ptr [rbp - 208], xmm2
	vmovss dword ptr [rbp - 192], xmm3
	cmp r15, 6
	jne .L83b7b
	vbroadcastss xmm0, xmm2
	vaddps xmm0, xmm0, xmmword ptr [rip + vehicles_block_240d30]
	vmovaps xmmword ptr [rbp - 144], xmm0
	push 6
	pop rdi
	vmovss xmm0, dword ptr [rip + int_240a00]
	vmovss dword ptr [rbp - 64], xmm0
	jmp .L83bb8
.L83afe:
	vcvtsi2ss xmm0, xmm15, dword ptr [rbp - 332]
	vmovss dword ptr [rbp - 192], xmm0
	vxorps xmm0, xmm0, xmm0
	vmovaps xmmword ptr [rbp - 208], xmm0
	push 8
	pop rdi
	vmovss xmm0, dword ptr [rip + int_23fc90]
	vmovsd xmm1, qword ptr [rip + vehicles_long_241080]
	lea r13, [rip + vehicles_data_27b480]
	vmovss dword ptr [rbp - 64], xmm0
	vmovaps xmmword ptr [rbp - 144], xmm1
	jmp .L83bb8
.L83b43:
	mov rdi, r12
	mov rsi, rbx
	call append_string
	mov edi, r15d
	mov r12, rax
	call get_handling_slider_name
	mov rdi, r12
	mov rsi, rax
	call append_string
	mov rdi, rax
	lea rsi, [rip + aThisCarHasNoSu]
	call append_string
	mov r12, rax
	jmp .L83c92
.L83b7b:
	mov rax, r15
	lea rcx, [rip + data_27b4c0]
	vbroadcastss xmm3, dword ptr [rip + int_2403c8]
	vbroadcastss xmm1, xmm2
	mov edi, r15d
	vmovss dword ptr [rbp - 64], xmm2
	shl rax, 4
	vmovsd xmm0, qword ptr [rax + rcx]
	vcvtdq2ps xmm0, xmm0
	vmulps xmm0, xmm1, xmm0
	vmulps xmm0, xmm0, xmm3
	vmovaps xmmword ptr [rbp - 144], xmm0
.L83bb8:
	call get_handling_slider_name
	mov rdi, r12
	mov rsi, rax
	call append_string
	mov rdi, rax
	lea rsi, [rip + vehicles_data_2654aa]
	call append_string
	vmovss xmm0, dword ptr [rbp - 192]
	vmovss xmm1, dword ptr [rbp - 64]
	mov rdi, rax
	call format_float_by_size
	mov rcx, rax
	sub rcx, r12
.L83bf2:
	mov byte ptr [rax], 32
	inc rax
	inc rcx
	cmp rcx, 26
	jl .L83bf2
	mov rdi, rax
	mov rsi, rbx
	call append_string
	add r13, 4
	mov rdi, rax
	mov rsi, r13
	call append_string
	mov rdi, rax
	lea rsi, [rip + aThisCarSOwn]
	call append_string
	vmovaps xmm0, xmmword ptr [rbp - 208]
	vmovss xmm1, dword ptr [rbp - 64]
	mov rdi, rax
	call format_float_by_size
	mov rdi, rax
	lea rsi, [rip + aAllowed]
	call append_string
	vmovaps xmm0, xmmword ptr [rbp - 144]
	vmovss xmm1, dword ptr [rbp - 64]
	mov rdi, rax
	call format_float_by_size
	mov rdi, rax
	lea rsi, [rip + aTo]
	call append_string
	vmovshdup xmm0, xmmword ptr [rbp - 144]
	vmovss xmm1, dword ptr [rbp - 64]
	mov rdi, rax
	call format_float_by_size
	mov r12, rax
	mov word ptr [rax], 10
	inc r12
.L83c92:
	inc r15
	jmp .L83a6b
.L83c9a:
	mov rdi, r12
	call is_valid_pointer
	test eax, eax
	je .L80dd9
	cmp qword ptr [r15], 0
	je .L80dd9
	mov eax, dword ptr [r15 + 12]
	cmp eax, 65535
	ja .L80dd9
	vmovss xmm0, dword ptr [rbp - 460]
	vmovss xmm2, dword ptr [rbp - 456]
	vmovss xmm1, dword ptr [rbp - 452]
	mov ecx, eax
	xor r13d, r13d
	mov qword ptr [rbp - 64], rcx
	vmovss dword ptr [rbp - 144], xmm0
	vmovss dword ptr [rbp - 208], xmm2
	vmovss dword ptr [rbp - 192], xmm1
.L83cfc:
	cmp r13, rcx
	je .L80dd9
	mov eax, dword ptr [r12 + 4*r13]
	not eax
	test eax, 131071
	jne .L8403a
	mov ebx, dword ptr [r15 + 8]
	imul rbx, r13
	add rbx, qword ptr [r15]
	cmp byte ptr [rbx + 48], 2
	jne .L8403a
	cmp dword ptr [rip + is_car_unlock_disabled], 0
	je .L83d3d
	cmp rbx, r14
	je .L8403a
.L83d3d:
	mov rdi, rbx
	lea rsi, [rbp - 256]
	call get_entity_coords_2d
	vmovss xmm1, dword ptr [rbp - 252]
	vmovss xmm0, dword ptr [rbp - 256]
	mov rcx, qword ptr [rbp - 64]
	vsubss xmm1, xmm1, dword ptr [rbp - 208]
	vsubss xmm0, xmm0, dword ptr [rbp - 144]
	vmulss xmm1, xmm1, xmm1
	vfmadd231ss xmm1, xmm0, xmm0
	vucomiss xmm1, dword ptr [rip + int_240458]
	ja .L8403a
	vmovss xmm0, dword ptr [rbx + 120]
	vsubss xmm0, xmm0, dword ptr [rbp - 192]
	vmulss xmm0, xmm0, xmm0
	vucomiss xmm0, dword ptr [rip + int_23ff6c]
	ja .L8403a
	mov rdi, rbx
	call is_entity_vehicle
	mov rcx, qword ptr [rbp - 64]
	test eax, eax
	je .L8403a
	mov edi, dword ptr [rbx + 156]
	mov eax, GAME_CODE_4029D0
	mov dword ptr [rbp - 152], edi
	call rax
	mov edi, dword ptr [rbp - 152]
	mov qword ptr [rbp - 264], rax
	mov eax, GAME_CODE_4FCE40
	call rax
	test al, 1
	jne .L83de9
	xor eax, eax
	jmp .L83df6
.L83de9:
	mov edi, dword ptr [rbp - 152]
	mov eax, GAME_CODE_4012E0
	call rax
.L83df6:
	mov qword ptr [rbp - 312], rax
	mov rax, qword ptr [rbp - 264]
	mov edi, 0
	mov dword ptr [rbp - 448], 0
	test rax, rax
	je .L83e1e
	mov edi, dword ptr [rax + 3916]
.L83e1e:
	mov dword ptr [rbp - 68], edi
	call is_value_in_set
	mov edi, dword ptr [rbp - 152]
	mov dword ptr [rbp - 120], eax
	mov eax, GAME_CODE_68BDB0
	call rax
	mov rdx, qword ptr [rbp - 264]
	test rdx, rdx
	je .L83e53
	mov ecx, 283
	bextr ecx, dword ptr [rdx + 16], ecx
	mov dword ptr [rbp - 448], ecx
.L83e53:
	mov rcx, qword ptr [rbp - 312]
	xor esi, esi
	mov edi, 0
	test rcx, rcx
	je .L83e75
	xor edi, edi
	cmp byte ptr [rcx + 473], 0
	sete dil
	add edi, edi
.L83e75:
	cmp dword ptr [rbp - 68], 20
	sete cl
	test rax, rax
	setne dl
	and dl, cl
	cmp dl, 1
	jne .L83e92
	mov esi, dword ptr [rax + 16]
	shr esi, 11
	and esi, 4
.L83e92:
	mov ecx, edi
	or ecx, dword ptr [rbp - 448]
	mov eax, dword ptr [rbp - 120]
	mov dword ptr [rbp - 312], edi
	or ecx, esi
	mov dword ptr [rbp - 264], ecx
	or eax, ecx
	mov rcx, qword ptr [rbp - 64]
	je .L8403a
	mov dword ptr [rbp - 268], esi
	mov rdi, rbx
	lea rsi, [rbp - 400]
	call get_entity_script_handle
	mov rax, qword ptr [rbp - 392]
	mov r8d, dword ptr [rbp - 68]
	mov rcx, qword ptr [rbp - 64]
	or rax, qword ptr [rbp - 400]
	je .L8403a
	mov esi, dword ptr [rbp - 152]
	lea rax, [rip + vehicles_data_2f0018]
	xor edx, edx
.L83ef7:
	cmp rdx, 24
	je .L83f10
	cmp qword ptr [rax - 8], rbx
	jne .L83f07
	cmp dword ptr [rax], esi
	je .L83f6a
.L83f07:
	inc rdx
	add rax, 16
	jmp .L83ef7
.L83f10:
	mov eax, dword ptr [rip + vehicles_int_2f0190]
	xor edx, edx
	lea ecx, [rax + 1]
	mov dword ptr [rip + vehicles_int_2f0190], ecx
	push 24
	pop rcx
	div ecx
	mov eax, edx
	lea rcx, [rip + vehicle_contact_records]
	mov qword ptr [rbp - 480], rdx
	lea rdi, [rip + aStealCarXLockD]
	mov edx, r8d
	shl eax, 4
	mov qword ptr [rax + rcx], rbx
	mov dword ptr [rax + rcx + 8], esi
	mov word ptr [rax + rcx + 12], 1
	mov ecx, dword ptr [rbp - 264]
	xor eax, eax
	call write_log_line
	mov rdx, qword ptr [rbp - 480]
	mov rcx, qword ptr [rbp - 64]
.L83f6a:
	cmp dword ptr [rbp - 120], 0
	mov ebx, edx
	je .L83fa8
	mov edx, dword ptr [rbp - 68]
	mov rax, rbx
	lea rcx, [rip + vehicle_contact_records]
	mov edi, NATIVE_SET_VEHICLE_DOORS_LOCKED
	lea rsi, [rbp - 400]
	shl rax, 4
	mov byte ptr [rax + rcx + 12], dl
	push 3
	pop rdx
	push 1
	pop rcx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	mov rcx, qword ptr [rbp - 64]
.L83fa8:
	cmp dword ptr [rbp - 448], 0
	je .L83fd2
	mov edi, NATIVE_SET_VEHICLE_IS_CONSIDERED_BY_PLAYER
	lea rsi, [rbp - 400]
	push 3
	pop rdx
	push 1
	pop rcx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	mov rcx, qword ptr [rbp - 64]
.L83fd2:
	cmp dword ptr [rbp - 312], 0
	je .L83ffc
	mov edi, NATIVE_SET_CAN_BE_ENTERED_BY_PLAYER
	lea rsi, [rbp - 400]
	push 3
	pop rdx
	push 1
	pop rcx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	mov rcx, qword ptr [rbp - 64]
.L83ffc:
	cmp dword ptr [rbp - 268], 0
	je .L84025
	mov edi, NATIVE_SET_VEHICLE_NEEDS_KEYS
	lea rsi, [rbp - 400]
	push 3
	pop rdx
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	mov rcx, qword ptr [rbp - 64]
.L84025:
	mov edx, dword ptr [rbp - 264]
	shl rbx, 4
	lea rax, [rip + vehicle_contact_records]
	or byte ptr [rbx + rax + 13], dl
.L8403a:
	inc r13
	jmp .L83cfc
.L84042:
	mov ecx, dword ptr [rip + menu_frame_counter]
	cmp ecx, dword ptr [rip + vehicles_int_2effdc]
	js .L83299
	mov ecx, dword ptr [rip + menu_frame_counter]
	sub ecx, dword ptr [rip + vehicle_action_started_at]
	cmp ecx, 30
	jl .L83299
	and dword ptr [rip + is_plate_skip_current_car], 0
	lea rsi, [rip + custom_plate_text]
	mov rdi, rax
	call set_number_plate_text
	test eax, eax
	je .L8476c
	push 3
	pop rdi
	call play_ui_sound
	jmp .L83299
.L84094:
	vmovss xmm0, dword ptr [rip + vehicles_int_2cb230]
.L8409c:
	vmovss xmm1, dword ptr [rbp - 120]
	mov ebx, dword ptr [rip + vehicles_int_2f0310]
	and dword ptr [rbp - 280], 0
	mov rax, qword ptr [rbp - 112]
	mov rcx, qword ptr [rbp - 104]
	vsubss xmm2, xmm1, xmm0
	cmp rax, qword ptr [rip + vehicles_long_2f02e0]
	jne .L840ef
	cmp rcx, qword ptr [rip + vehicles_long_2f02e8]
	jne .L840ef
	cmp byte ptr [rip + vehicles_byte_2f02fc], 1
	jne .L84105
	vmovss xmm0, dword ptr [rip + vehicles_int_2f02f4]
	mov al, 2
	vaddss xmm0, xmm0, dword ptr [rip + int_23fd10]
	vucomiss xmm2, xmm0
	ja .L840ff
	jmp .L84105
.L840ef:
	mov qword ptr [rip + vehicles_long_2f02e0], rax
	mov qword ptr [rip + vehicles_long_2f02e8], rcx
	xor eax, eax
.L840ff:
	mov byte ptr [rip + vehicles_byte_2f02fc], al
.L84105:
	cmp dword ptr [rip + vehicles_int_2f023c], 0
	vmovss dword ptr [rbp - 64], xmm4
	je .L847d9
	cmp ebx, dword ptr [rip + vehicles_int_2f02f8]
	je .L847d9
	vmovss xmm0, dword ptr [rbp - 120]
	vmovss dword ptr [rbp - 208], xmm2
	vaddss xmm2, xmm2, dword ptr [rip + int_2401d4]
	vmovss xmm1, dword ptr [rbp - 164]
	lea rdi, [rbp - 280]
	mov dword ptr [rip + vehicles_int_2f02f8], ebx
	vsubss xmm0, xmm0, xmm4
	vmovss dword ptr [rbp - 192], xmm0
	vmovss xmm0, dword ptr [rbp - 168]
	call get_ground_height_at
	cmp eax, 1
	je .L8442c
	vmovss xmm2, dword ptr [rbp - 192]
	jmp .L84440
.L8417c:
	test cl, cl
	je .L844ab
	mov eax, dword ptr [rip + vehicles_int_2f16e8]
	mov edi, dword ptr [rip + vehicles_int_2f16ec]
	mov dword ptr [rbp - 432], eax
	mov dword ptr [rbp - 428], edi
	jmp .L84532
.L841a1:
	test rbx, rbx
	je .L84235
	mov rax, qword ptr [rbp - 112]
	cmp rax, qword ptr [rip + vehicles_long_2f05d0]
	jne .L84235
	mov rax, qword ptr [rbp - 104]
	cmp rax, qword ptr [rip + vehicles_long_2f05d8]
	jne .L84235
	lea rsi, [rbp - 400]
	mov rdi, rbx
	call read_handling_values
	mov r14d, 4096
	lea r15, [rip + handling_file_suffix_text]
	mov dword ptr [rbp - 68], r13d
	cmp r13d, r14d
	cmovb r14d, r13d
	cmp r13d, 3
	jb .L84a2e
	lea rbx, [rip + handling_export_text]
	lea rsi, [rip + vehicles_data_2469e4]
	push 3
	pop rdx
	mov rdi, rbx
	call memcmp
	test eax, eax
	lea r13, [rip + vehicles_data_2f06cb]
	cmovne r13, rbx
	jmp .L84a35
.L84220:
	mov edi, dword ptr [rax + 156]
	mov eax, GAME_CODE_574910
	call rax
	mov rbx, rax
	jmp .L81730
.L84235:
	lea rdi, [rip + aGetInACarFirst]
	jmp .L82e75
.L84241:
	lea rdi, [rip + aThisFavouriteW]
	jmp .L8256d
.L8424d:
	lea rdi, [rip + aHelperNotAnswe]
	jmp .L82e75
.L84259:
	cmp byte ptr [rip + is_vehicle_task_running], 0
	jne .L84340
	cmp dword ptr [rip + is_ped_control_taken], 0
	jne .L84340
	cmp dword ptr [GAME_C7757FC], 0
	je .L84340
	lea rdi, [rip + aPlateText8Lett]
	call translate_text
	lea rsi, [rip + custom_plate_text]
	mov rdi, rax
	call show_two_line_text
	test eax, eax
	je .L84340
	mov byte ptr [rip + is_vehicle_task_running], 1
	jmp .L83015
.L842b0:
	mov dword ptr [rip + handling_slider_state], ebx
	push 3
	pop rdi
	call play_ui_sound
	lea rdi, [rip + aCarSOwnHandlin]
	call translate_text
	mov rdi, rax
	call set_game_text_translated
	jmp .L8257a
.L842d7:
	xor r12d, r12d
	push 29
	jmp .L842ee
.L842de:
	lea rax, [rip + handling_file_suffix_text]
	sub r12d, eax
	add r12d, -32
	push 30
.L842ee:
	pop rdx
	mov rsi, qword ptr [rbp - 152]
	lea rdi, [rip + vehicles_data_2f05b0]
	lea rcx, [rip + handling_file_suffix_text]
	mov r8d, 4128
	mov r9d, r12d
	call send_loader_file_request
	test eax, eax
	je .L82e82
	or r14d, 2
	mov dword ptr [rip + vehicle_menu_entry_argument], r14d
	mov rax, qword ptr [rbp - 112]
	mov rcx, qword ptr [rbp - 104]
	mov qword ptr [rip + vehicles_long_2f05d0], rax
	mov qword ptr [rip + vehicles_long_2f05d8], rcx
	jmp .L82e82
.L84340:
	lea rdi, [rip + aTheGameSKeyboa]
	jmp .L83008
.L8434c:
	lea rsi, [rbp - 400]
	push 5
	pop rdx
	lea rcx, [rbp - 256]
	mov edi, NATIVE_SET_VEHICLE_ENGINE_ON
	vzeroupper
	call call_native_guarded
	cmp r13b, 1
	push 20
	pop rax
	mov ecx, 150
	cmove ecx, eax
	cmp dword ptr [rip + is_frame_rate_high], 0
	setne al
	shlx eax, ecx, eax
	cmp ebx, eax
	jb .L823a5
	lea rsi, [rip + ufo_pilot_entity]
	push 3
	pop rdx
	mov edi, NATIVE_FREEZE_ENTITY_POSITION
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	mov byte ptr [rip + byte_2ed254], 3
.L843b3:
	mov eax, dword ptr [rip + menu_frame_counter]
	mov dword ptr [rip + int_2ed250], eax
	jmp .L823a5
.L843c4:
	cmp r13b, 1
	jne .L8468d
	cmp dword ptr [rip + is_frame_rate_high], 0
	push 30
	pop rax
	push 60
	pop rcx
	cmove ecx, eax
	cmp ebx, ecx
	jae .L8468d
	vbroadcastss xmm0, dword ptr [rip + int_23fd10]
	lea rsi, [rbp - 400]
	vinsertps xmm0, xmm0, dword ptr [r15 + 88], 32
	vmovlps xmm0, xmm0, qword ptr [r15 + 80]
	vmulps xmm0, xmm0, xmmword ptr [rip + block_2423f0]
	vmovaps xmmword ptr [rsi + 16], xmm0
	push 4
	pop rdx
	lea rcx, [rbp - 256]
	mov edi, NATIVE_SET_ENTITY_VELOCITY
	vzeroupper
	call call_native_guarded
	jmp .L823a5
.L8442c:
	vmovss xmm0, dword ptr [rbp - 280]
	vmovss xmm2, dword ptr [rbp - 192]
	vmaxss xmm2, xmm0, xmm2
.L84440:
	vucomiss xmm2, dword ptr [rip + int_24068c]
	vmovss xmm1, dword ptr [rbp - 208]
	vmovss dword ptr [rip + vehicles_int_2f02f4], xmm2
	jbe .L84492
	vmovss xmm0, dword ptr [rip + int_24077c]
	vucomiss xmm0, xmm2
	jbe .L84492
	test ebx, ebx
	jle .L84722
	cmp dword ptr [rip + vehicles_int_2f0234], 0
	je .L84778
	cmp byte ptr [rip + vehicles_byte_2f02fc], 1
	jne .L84799
	push 1
	pop rdx
	jmp .L847a4
.L84492:
	vcvttss2si edx, xmm2
	lea rdi, [rip + aLiftDMNoGround]
	mov esi, ebx
	xor eax, eax
	call write_log_line
	jmp .L847d4
.L844ab:
	mov r13, qword ptr [rip + vehicle_upgrade_buffer]
	mov edx, 992
	xor esi, esi
	mov qword ptr [rbp - 64], r12
	xor r12d, r12d
	mov rdi, r13
	call memset
	mov rsi, qword ptr [rbp - 64]
	mov rdi, r15
	xor edx, edx
	xor ecx, ecx
	mov r8, r13
	call list_vehicle_mod_options
	lea rax, [rip + data_271590]
	lea rcx, [rip + data_2447f0]
.L844e9:
	cmp r12, 123
	je .L84517
	mov edx, dword ptr [rax + 8*r12]
	xor esi, esi
.L844f5:
	cmp rsi, 8
	je .L84512
	cmp edx, dword ptr [rsi + rcx]
	jne .L8450c
	mov edi, dword ptr [r13 + 4*r12]
	mov dword ptr [rbp + rsi - 432], edi
.L8450c:
	add rsi, 4
	jmp .L844f5
.L84512:
	inc r12
	jmp .L844e9
.L84517:
	mov eax, dword ptr [rbp - 432]
	test eax, eax
	je .L84743
	mov rdx, qword ptr [rbp - 256]
	mov edi, dword ptr [rbp - 428]
.L84532:
	mov ecx, dword ptr [rip + handling_file_row_value]
	mov r8d, eax
	mov eax, edi
	mov r9d, ebx
	lea rdi, [rip + aNoPlateDXDesig]
	mov dword ptr [rip + vehicles_int_2f16f4], ecx
	mov ecx, r14d
	mov esi, dword ptr [rip + handling_file_row_value]
	mov qword ptr [rsp], rax
	xor eax, eax
	call write_log_line
	push 3
	pop rdi
	call play_ui_sound
.L84569:
	xor r12d, r12d
	lea rbx, [rbp - 256]
	push 3
	pop r14
.L84577:
	cmp r12, 2
	je .L831e3
	mov ecx, dword ptr [rbp + 4*r12 - 112]
	mov r15d, dword ptr [rbp + 4*r12 - 432]
	cmp ecx, r15d
	je .L845de
	test rcx, rcx
	je .L845ae
	mov edi, NATIVE_REMOVE_MOD_ITEM_FROM_VEHICLE
	mov rsi, rbx
	mov edx, r14d
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
.L845ae:
	test r15, r15
	je .L845cc
	mov edi, NATIVE_ADD_MOD_ITEM_TO_VEHICLE
	mov rsi, rbx
	mov edx, r14d
	mov rcx, r15
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
.L845cc:
	mov eax, dword ptr [rip + menu_frame_counter]
	mov dword ptr [rip + vehicle_action_started_at], eax
	mov dword ptr [rip + handling_apply_started_at], eax
.L845de:
	inc r12
	jmp .L84577
.L845e3:
	vmovaps xmm0, xmmword ptr [rbp - 112]
	lea rsi, [rbp - 256]
	vmovaps xmmword ptr [rsi], xmm0
	push 2
	pop rdx
	lea rbx, [rbp - 400]
	mov edi, NATIVE_IS_VEHICLE_ON_ALL_WHEELS
	mov rcx, rbx
	call call_native_guarded
	mov ecx, dword ptr [rip + vehicles_int_2f0214]
	xor eax, eax
	inc ecx
	test byte ptr [rbx], 1
	cmove eax, ecx
	xor ebx, ebx
	cmp eax, 8
	mov dword ptr [rip + vehicles_int_2f0214], eax
	setge bl
	cmp dword ptr [rip + vehicles_int_2f0218], ebx
	je .L816e0
	cmp eax, 8
	mov eax, 1051931443
	mov ecx, 1065353216
	lea rsi, [rbp - 256]
	cmovge rcx, rax
	mov qword ptr [rsi], rcx
	push 1
	pop rdx
	lea rcx, [rbp - 400]
	mov edi, NATIVE_SET_TIME_SCALE
	call call_native_guarded
	mov dword ptr [rip + vehicles_int_2f0218], ebx
	jmp .L816e0
.L8466e:
	lea rbx, [rip + aTheGameHasNoHa_1]
	mov rdi, rbx
	call translate_text
	mov rdi, rax
	call set_game_text_translated
	mov rdi, rbx
	jmp .L8256d
.L8468d:
	mov sil, dil
	lea rdi, [rip + aSkySpawnFlying]
	xor eax, eax
	vzeroupper
	call write_log_line
	jmp .L8239e
.L846a6:
	lea rdi, [rip + aNoFileForThisC]
	jmp .L82e75
.L846b2:
	lea rdi, [rip + aThisFileIsTooL]
	jmp .L82e75
.L846be:
	lea rdi, [rip + aFileError]
	jmp .L82e75
.L846ca:
	cmp dword ptr [rip + handling_slider_state], 0
	jne .L823ef
	cmp qword ptr [rip + vehicles_block_2f0480], 0
	jne .L823ef
	cmp qword ptr [rip + vehicles_data_2f0488], 0
	jne .L823ef
	xor eax, eax
	lea rcx, [rip + vehicle_handling_slider_values]
	xor edx, edx
.L846fe:
	cmp rdx, 32
	je .L82e82
	mov esi, dword ptr [rdx + rcx]
	cmp rdx, 24
	mov edi, r8d
	cmove edi, eax
	add rdx, 4
	cmp esi, edi
	je .L846fe
	jmp .L823ef
.L84722:
	cmp dword ptr [rip + vehicles_int_2f0234], 0
	mov dword ptr [rip + vehicle_lift_target_height], 3463342888
	setne al
	add al, al
	mov byte ptr [rip + vehicles_byte_2f02fc], al
	jmp .L847d4
.L84743:
	mov dword ptr [rip + handling_file_row_value], 1
	lea rdi, [rip + aVehiclePartUna]
	inc dword ptr [rip + game_native_call_count]
	call translate_text
	mov rdi, rax
	call show_refusal_message
	jmp .L831e3
.L8476c:
	lea rdi, [rip + aThisPlateCanno]
	jmp .L8328c
.L84778:
	vaddss xmm0, xmm1, dword ptr [rip + int_240848]
	mov dword ptr [rip + vehicles_int_2f0234], 1
	vmovss dword ptr [rip + vehicle_lift_road_height], xmm0
	push 1
	pop rdx
	mov al, 1
	jmp .L8479e
.L84799:
	push 2
	pop rdx
	mov al, 2
.L8479e:
	mov byte ptr [rip + vehicles_byte_2f02fc], al
.L847a4:
	vcvttss2si r9d, dword ptr [rip + vehicle_lift_road_height]
	vcvtsi2ss xmm0, xmm15, ebx
	vcvttss2si ecx, xmm2
	vcvttss2si r8d, xmm1
	lea rdi, [rip + aLiftDMStDBaseD]
	mov esi, ebx
	xor eax, eax
	vaddss xmm0, xmm2, xmm0
	vmovss dword ptr [rip + vehicle_lift_target_height], xmm0
	call write_log_line
.L847d4:
	vmovss xmm4, dword ptr [rbp - 64]
.L847d9:
	cmp dword ptr [rip + vehicles_int_2f0240], 0
	je .L848ce
	cmp byte ptr [rip + vehicles_byte_2f02fc], 1
	je .L848ce
	vmovss xmm2, dword ptr [rbp - 120]
	vmovss xmm0, dword ptr [rbp - 168]
	vmovss xmm1, dword ptr [rbp - 164]
	lea rdi, [rbp - 472]
	vaddss xmm2, xmm2, dword ptr [rip + int_2401d4]
	call get_ground_height_at
	vmovss xmm4, dword ptr [rbp - 64]
	cmp eax, 1
	jne .L848ce
	vmovss xmm0, dword ptr [rbp - 120]
	vsubss xmm1, xmm0, dword ptr [rip + vehicles_int_2cb230]
	vmovss xmm0, dword ptr [rbp - 472]
	mov eax, dword ptr [rip + menu_frame_counter]
	sub eax, dword ptr [rip + vehicle_lift_started_at]
	cmp eax, 3
	ja .L84866
	vmovss xmm3, dword ptr [rip + vehicles_int_2f0300]
	vaddss xmm2, xmm3, dword ptr [rip + int_240848]
	vucomiss xmm2, xmm1
	jbe .L84891
.L84866:
	vaddss xmm2, xmm0, dword ptr [rip + int_240138]
	vucomiss xmm1, xmm2
	jae .L848ce
	vaddss xmm1, xmm1, dword ptr [rip + int_23ffe4]
	and dword ptr [rip + vehicle_lift_wait_frames], 0
	vminss xmm3, xmm1, xmm0
	vmovss dword ptr [rip + vehicles_int_2f0300], xmm3
	jmp .L848a3
.L84891:
	vmaxss xmm2, xmm3, xmm0
	vaddss xmm2, xmm2, dword ptr [rip + int_240138]
	vucomiss xmm1, xmm2
	jae .L848ce
.L848a3:
	vsubss xmm0, xmm0, xmm3
	vucomiss xmm0, dword ptr [rip + int_2403e8]
	jbe .L84a00
	vminss xmm0, xmm0, dword ptr [rip + int_240764]
	vaddss xmm3, xmm3, xmm0
	vmovss dword ptr [rip + vehicles_int_2f0300], xmm3
	jmp .L84a0e
.L848ce:
	vmovss xmm3, dword ptr [rip + int_2408d0]
	cmp dword ptr [rip + vehicles_int_2f023c], 0
	je .L81bf2
	mov ecx, dword ptr [rip + vehicles_int_2f0234]
	test ecx, ecx
	jne .L8492d
	vucomiss xmm4, dword ptr [rip + int_23ffdc]
	jbe .L8492d
	vmovss xmm0, dword ptr [rip + vehicles_int_2f0228]
	vucomiss xmm0, dword ptr [rbp - 120]
	jb .L8492d
	vmovss xmm0, dword ptr [rbp - 120]
	mov al, byte ptr [rip + vehicles_byte_2f02fc]
	mov dword ptr [rip + vehicles_int_2f0234], 1
	vsubss xmm0, xmm0, dword ptr [rip + vehicles_int_2cb230]
	vaddss xmm0, xmm0, dword ptr [rip + int_23ffe4]
	jmp .L84972
.L8492d:
	mov al, byte ptr [rip + vehicles_byte_2f02fc]
	test ecx, ecx
	setne dl
	cmp al, 1
	setne sil
	and sil, dl
	cmp sil, 1
	jne .L84962
	vmovss xmm0, dword ptr [rip + vehicles_int_2cb230]
	vaddss xmm0, xmm0, dword ptr [rip + int_240234]
	vucomiss xmm0, xmm4
	jbe .L8496a
	jmp .L81bd1
.L84962:
	test ecx, ecx
	je .L81bf2
.L8496a:
	vmovss xmm0, dword ptr [rip + vehicle_lift_road_height]
.L84972:
	vmovd xmm1, dword ptr [rip + pressed_pad_buttons]
	vpbroadcastq xmm2, qword ptr [rip + long_2446e8]
	vpbroadcastd xmm3, dword ptr [rip + int_240764]
	vpinsrd xmm1, xmm1, dword ptr [rip + pressed_pad_buttons], 1
	vpand xmm1, xmm1, xmm2
	vpcmpeqd xmm1, xmm1, xmm2
	vpand xmm1, xmm1, xmm3
	vhsubps xmm1, xmm1, xmm1
	test al, al
	je .L849c2
	vmovss xmm2, dword ptr [rip + vehicle_lift_target_height]
	cmp al, 2
	jne .L849de
	vpxor xmm3, xmm3, xmm3
	vucomiss xmm1, xmm3
	jne .L849c2
	jnp .L849de
.L849c2:
	vmovaps xmm2, xmm1
	mov byte ptr [rip + vehicles_byte_2f02fc], 0
.L849cd:
	vaddss xmm3, xmm0, xmm2
	vmovss dword ptr [rip + vehicle_lift_road_height], xmm3
	jmp .L81bf2
.L849de:
	vsubss xmm1, xmm2, xmm0
	vmovss xmm2, dword ptr [rip + int_240764]
	vucomiss xmm1, xmm2
	ja .L849cd
	vmovss xmm2, dword ptr [rip + int_2407e4]
	vucomiss xmm2, xmm1
	jbe .L849c2
	jmp .L849cd
.L84a00:
	vucomiss xmm0, dword ptr [rip + int_23fd90]
	jbe .L8516c
.L84a0e:
	and dword ptr [rip + vehicle_lift_wait_frames], 0
.L84a15:
	mov eax, dword ptr [rip + menu_frame_counter]
	vmovss dword ptr [rbp - 472], xmm3
	mov dword ptr [rip + vehicle_lift_started_at], eax
	jmp .L81bd1
.L84a2e:
	lea r13, [rip + handling_export_text]
.L84a35:
	mov ecx, dword ptr [rbp - 336]
	lea rax, [r14 + r15 + 32]
	movabs rsi, 576601524151517184
	xor ebx, ebx
	xor edi, edi
	mov dword ptr [rbp - 268], 0
	mov qword ptr [rbp - 152], 0
	mov qword ptr [rbp - 120], 0
	mov dword ptr [rbp - 448], 0
	mov qword ptr [rbp - 264], rax
	mov dword ptr [rbp - 480], ecx
.L84a82:
	mov r9, r13
	mov dword ptr [rbp - 312], ebx
.L84a8b:
	mov rdx, qword ptr [rbp - 264]
.L84a92:
	cmp r9, rdx
	jae .L84f39
	lea r12, [r9 + 1]
	xor r14d, r14d
	mov r13, r12
.L84aa5:
	lea rbx, [r13 - 1]
	cmp rbx, rdx
	jae .L84ac3
	movzx eax, byte ptr [rbx]
	cmp eax, 10
	je .L84ac3
	cmp eax, 13
	je .L84ac3
	inc r13
	inc r14
	jmp .L84aa5
.L84ac3:
	cmp r13, rdx
	jae .L84adb
	cmp byte ptr [rbx], 13
	jne .L84adb
	xor r8d, r8d
	cmp byte ptr [r13], 10
	sete r8b
	jmp .L84ade
.L84adb:
	xor r8d, r8d
.L84ade:
	lea rax, [r13 + r8]
	inc edi
	mov r15, r9
.L84ae8:
	cmp r15, rbx
	jae .L84b06
	movzx ecx, byte ptr [r15]
	cmp ecx, 32
	je .L84afb
	cmp ecx, 9
	jne .L84b06
.L84afb:
	inc r15
	dec r14
	inc r12
	jmp .L84ae8
.L84b06:
	mov r9, rax
	test r14, r14
	je .L84a92
	movzx ecx, byte ptr [r15]
	cmp rcx, 59
	ja .L84b25
	bt rsi, rcx
	mov r9, rax
	jb .L84a92
.L84b25:
	lea r9, [r13 + r8]
	xor eax, eax
.L84b2c:
	lea r10, [r15 + rax]
	cmp r10, rbx
	jae .L84b43
	cmp byte ptr [r10], 61
	je .L84b43
	inc rax
	inc r12
	jmp .L84b2c
.L84b43:
	xor r11d, r11d
	mov qword ptr [rbp - 144], rax
	mov dword ptr [rbp - 72], edi
	mov qword ptr [rbp - 208], r8
	mov qword ptr [rbp - 192], r9
	mov qword ptr [rbp - 520], r10
.L84b65:
	cmp r11d, 9
	je .L84e6a
	mov edi, r11d
	mov dword ptr [rbp - 64], r11d
	call get_handling_slider_name
	mov rcx, qword ptr [rbp - 144]
	mov r11d, dword ptr [rbp - 64]
	mov r9, qword ptr [rbp - 192]
	mov r8, qword ptr [rbp - 208]
	lea r10, [r15 + rcx]
	mov rcx, r15
.L84b9b:
	cmp rcx, r10
	jae .L84bb2
	mov dl, byte ptr [rcx]
	or dl, 32
	add dl, -123
	cmp dl, -27
	ja .L84bb2
.L84bad:
	inc rcx
	jmp .L84b9b
.L84bb2:
	inc rax
	mov dl, byte ptr [rax - 1]
	test dl, dl
	je .L84bda
	mov esi, edx
	or sil, 32
	add sil, -123
	cmp sil, -27
	jbe .L84bb2
	cmp rcx, r10
	je .L84bdf
	xor dl, byte ptr [rcx]
	test dl, -33
	jne .L84bdf
	jmp .L84bad
.L84bda:
	cmp rcx, r10
	je .L84be4
.L84bdf:
	inc r11d
	jmp .L84b65
.L84be4:
	cmp r14, qword ptr [rbp - 144]
	push 100
	pop rsi
	lea rdx, [rip + data_243ea0]
	je .L84efd
.L84bfb:
	cmp r12, rbx
	jae .L84c2f
	movzx eax, byte ptr [r12]
	cmp eax, 9
	je .L84c0f
	cmp eax, 32
	jne .L84c14
.L84c0f:
	inc r12
	jmp .L84bfb
.L84c14:
	cmp eax, 43
	je .L84c1e
	cmp eax, 45
	jne .L84c2f
.L84c1e:
	inc r12
	xor ecx, ecx
	cmp al, 45
	sete cl
	vmovss xmm0, dword ptr [rdx + 4*rcx]
	jmp .L84c37
.L84c2f:
	vmovss xmm0, dword ptr [rip + int_23fd10]
.L84c37:
	xor eax, eax
	vxorps xmm2, xmm2, xmm2
	vxorps xmm1, xmm1, xmm1
.L84c41:
	cmp r12, rbx
	jae .L84c9f
	mov cl, byte ptr [r12]
	lea edx, [rcx - 48]
	cmp dl, 9
	ja .L84c7c
	vmovss xmm3, dword ptr [rip + int_2404f4]
	inc eax
	vucomiss xmm3, xmm2
	jbe .L84c9a
	vmovss xmm4, dword ptr [rip + int_23fd18]
	movsx ecx, dl
	vcvtsi2ss xmm3, xmm15, ecx
	vfmadd213ss xmm1, xmm4, xmm3
	vmulss xmm2, xmm2, xmm4
	jmp .L84c9a
.L84c7c:
	cmp cl, 46
	je .L84c86
	cmp cl, 44
	jne .L84c9f
.L84c86:
	vxorps xmm3, xmm3, xmm3
	vucomiss xmm2, xmm3
	jne .L84c9f
	jp .L84c9f
	vmovss xmm2, dword ptr [rip + int_23fd10]
.L84c9a:
	inc r12
	jmp .L84c41
.L84c9f:
	mov rcx, r12
.L84ca2:
	cmp rcx, rbx
	jae .L84cb9
	movzx edx, byte ptr [rcx]
	cmp edx, 32
	je .L84cb4
	cmp edx, 9
	jne .L84cb9
.L84cb4:
	inc rcx
	jmp .L84ca2
.L84cb9:
	test eax, eax
	je .L84e61
	cmp rcx, rbx
	je .L84ce7
	movzx eax, byte ptr [rcx]
	cmp rax, 59
	ja .L84e32
	movabs rdx, 576601661590470656
	bt rdx, rax
	jae .L84e32
.L84ce7:
	vdivss xmm3, xmm1, xmm2
	vxorps xmm4, xmm4, xmm4
	mov eax, r11d
	vcmpneqss xmm2, xmm2, xmm4
	vblendvps xmm1, xmm1, xmm3, xmm2
	vmulss xmm0, xmm0, xmm1
	cmp r11d, 7
	ja .L84d61
	mov ecx, dword ptr [rbp - 480]
	bt ecx, r11d
	jae .L84f09
	mov rdx, rax
	lea rsi, [rip + data_27b4c0]
	shl rdx, 4
	mov ecx, dword ptr [rdx + rsi]
	mov esi, dword ptr [rdx + rsi + 4]
	cmp r11d, 6
	jne .L84d66
	mov rdx, rax
	lea rdi, [rip + vehicles_data_27b280]
	shl rdx, 6
	vdivss xmm1, xmm0, dword ptr [rdx + rdi]
	vmovss xmm0, dword ptr [rip + int_24057c]
	vmulss xmm0, xmm0, dword ptr [rbp + 4*rax - 400]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x71,0xb9,0x05,0xa1,0xbc,0x1b,0x00
.else
	.byte 0xc4,0xe2,0x71,0xb9,0x05,0xe2,0xbf,0x1b,0x00
.endif
	jmp .L84d8e
.L84d61:
	push -99
	pop rcx
	jmp .L84d8e
.L84d66:
	mov rdx, rax
	vmovss xmm1, dword ptr [rbp + 4*rax - 400]
	lea rdi, [rip + vehicles_data_27b280]
	shl rdx, 6
	vmulss xmm1, xmm1, dword ptr [rdx + rdi]
	vdivss xmm0, xmm0, xmm1
	vmulss xmm0, xmm0, dword ptr [rip + int_240a00]
.L84d8e:
	vcvtsi2ss xmm1, xmm15, esi
	vaddss xmm4, xmm1, dword ptr [rip + int_240138]
	vcvtsi2ss xmm2, xmm15, ecx
	vaddss xmm3, xmm2, dword ptr [rip + int_24022c]
	mov edx, 0
	lea rdi, [rip + aTooHighTheHigh]
	vucomiss xmm0, xmm4
	cmova rdx, rdi
	vucomiss xmm3, xmm0
	lea rdi, [rip + aTooLowTheLowes]
	cmova rdx, rdi
	vucomiss xmm2, xmm0
	jae .L84e00
	vucomiss xmm0, xmm1
	mov ecx, esi
	jae .L84e00
	vbroadcastss xmm2, dword ptr [rip + int_24022c]
	vbroadcastss xmm3, dword ptr [rip + int_240138]
	vxorps xmm1, xmm1, xmm1
	vcmpltss xmm1, xmm0, xmm1
	vblendvps xmm1, xmm3, xmm2, xmm1
	vaddss xmm0, xmm0, xmm1
	vcvttss2si ecx, xmm0
.L84e00:
	mov dword ptr [rbp + 4*rax - 256], ecx
	mov ecx, dword ptr [rbp - 448]
	bts ecx, r11d
	test rdx, rdx
	mov dword ptr [rbp - 448], ecx
	push -1
	pop rcx
	mov edi, dword ptr [rbp - 72]
	movabs rsi, 576601524151517184
	je .L84a8b
	jmp .L84e89
.L84e32:
	cmp rcx, r12
	jbe .L84f15
	add al, -48
	cmp al, 10
	push 100
	pop rsi
	mov r8, qword ptr [rbp - 208]
	mov r9, qword ptr [rbp - 192]
	mov r10, qword ptr [rbp - 520]
	mov r11d, dword ptr [rbp - 64]
	jae .L84ce7
.L84e61:
	lea rdx, [rip + aNotANumber]
	jmp .L84e83
.L84e6a:
	cmp r14, qword ptr [rbp - 144]
	lea rdx, [rip + aUnknownName]
	lea rax, [rip + aNoSign]
	cmove rdx, rax
.L84e83:
	push -1
	pop rcx
	mov edi, dword ptr [rbp - 72]
.L84e89:
	mov rax, qword ptr [rbp - 152]
	cmp r11d, 9
	mov esi, dword ptr [rbp - 72]
	mov r15, r8
	cmove r11d, ecx
	cmp r10, rbx
	mov ebx, dword ptr [rbp - 312]
	cmovae r11d, ecx
	test eax, eax
	lea r14d, [rax + 1]
	mov eax, dword ptr [rbp - 268]
	cmove ebx, r11d
	cmove eax, edi
	lea rdi, [rip + aHandlingFileLi]
	mov dword ptr [rbp - 268], eax
	mov rax, qword ptr [rbp - 120]
	cmove rax, rdx
	mov qword ptr [rbp - 120], rax
	xor eax, eax
	call write_log_line
	mov edi, dword ptr [rbp - 72]
	mov eax, r14d
	movabs rsi, 576601524151517184
	add r13, r15
	mov qword ptr [rbp - 152], rax
	jmp .L84a82
.L84efd:
	lea rdx, [rip + aNoSign]
	jmp .L84e83
.L84f09:
	lea rdx, [rip + aThisCarHasNoSu_0]
	jmp .L84e83
.L84f15:
	lea rdx, [rip + aNotANumber]
	push -1
	pop rcx
	mov edi, dword ptr [rbp - 72]
	mov r8, qword ptr [rbp - 208]
	mov r10, qword ptr [rbp - 520]
	mov r11d, dword ptr [rbp - 64]
	jmp .L84e89
.L84f39:
	mov ebx, dword ptr [rbp - 448]
	mov r13, qword ptr [rbp - 152]
	xor eax, eax
	lea rcx, [rip + handling_loaded_model]
	lea rdi, [rip + vehicle_handling_slider_values]
.L84f56:
	cmp rax, 9
	je .L84f7e
	bt ebx, eax
	jae .L84f75
	mov edx, dword ptr [rbp + 4*rax - 256]
	cmp rax, 8
	mov rsi, rdi
	cmove rsi, rcx
	mov dword ptr [rsi], edx
.L84f75:
	inc rax
	add rdi, 4
	jmp .L84f56
.L84f7e:
	inc dword ptr [rip + game_native_call_count]
	lea rax, [rip + aThisFileIsEmpt]
	lea rcx, [rip + aNoHandlingValu]
	lea rdi, [rip + aHandlingLoaded]
	cmp dword ptr [rbp - 68], 0
	cmove rcx, rax
	test ebx, ebx
	cmove rdi, rcx
	call translate_text
	lea rdi, [rip + handling_file_path_text]
	lea rsi, [rip + handling_file_suffix_text]
	mov rdx, rax
	call copy_utf8_string
	test ebx, ebx
	je .L8501e
	popcnt esi, ebx
	mov rdi, rax
	call append_number
	lea rdi, [rip + aOf]
	mov r14, rax
	call translate_text
	lea r12, [rip + handling_file_suffix_text]
	mov rdi, r14
	mov rdx, rax
	mov rsi, r12
	call copy_utf8_string
	push 9
	pop rsi
	mov rdi, rax
	call append_number
	lea rdi, [rip + vehicles_data_24ddfa]
	mov r14, rax
	call translate_text
	mov rdi, r14
	mov rsi, r12
	mov rdx, rax
	call copy_utf8_string
.L8501e:
	test r13d, r13d
	je .L852cd
	lea r14, [rip + handling_file_suffix_text]
	lea rdx, [rip + data_2656a8]
	mov rdi, rax
	mov rsi, r14
	call copy_utf8_string
	lea rdi, [rip + aLine]
	mov r12, rax
	call translate_text
	mov rdi, r12
	mov rsi, r14
	mov rdx, rax
	call copy_utf8_string
	mov esi, dword ptr [rbp - 268]
	mov rdi, rax
	call append_number
	mov r15d, dword ptr [rbp - 312]
	test r15d, r15d
	js .L85243
	lea rsi, [rip + handling_file_suffix_text]
	lea rdx, [rip + data_264f0c]
	mov rdi, rax
	call copy_utf8_string
	mov r14, rax
	cmp r15d, 7
	ja .L85210
	mov eax, r15d
	lea rcx, [rip + pointer_224970]
	shl rax, 5
	mov rdi, qword ptr [rax + rcx]
	jmp .L85217
.L850b5:
	vsqrtss xmm1, xmm0, xmm0
	vucomiss xmm1, dword ptr [rip + int_23fd10]
	jbe .L85412
	vmovss xmm0, dword ptr [rip + int_240580]
	vucomiss xmm0, xmm1
	jbe .L85412
	xor r14d, r14d
	lea r12, [rip + contacted_ped_indices]
	lea r13, [rip + vehicles_data_2de7e0]
	xor ebx, ebx
	mov qword ptr [rbp - 64], rdx
	vmovss dword ptr [rbp - 192], xmm1
.L850f8:
	cmp rbx, 4
	je .L8519a
	cmp dword ptr [r12 + 4*rbx], 0
	je .L85124
	mov eax, dword ptr [rip + menu_frame_counter]
	sub eax, dword ptr [r13 + 4*rbx]
	cmp eax, 2
	ja .L85124
	mov edi, dword ptr [r12 + 4*rbx]
	call get_entity_by_script_index
	jmp .L85126
.L85124:
	xor eax, eax
.L85126:
	mov ecx, r14d
	xor edx, edx
	sar ecx, 31
	andn ecx, ecx, r14d
.L85133:
	cmp rcx, rdx
	je .L8514e
	cmp qword ptr [rbp + 8*rdx - 400], rax
	mov esi, 0
	cmove rax, rsi
	inc rdx
	jmp .L85133
.L8514e:
	test rax, rax
	je .L85167
	cmp byte ptr [rax + 48], 2
	jne .L85167
	movsxd rcx, r14d
	inc r14d
	mov qword ptr [rbp + 8*rcx - 400], rax
.L85167:
	inc rbx
	jmp .L850f8
.L8516c:
	mov eax, dword ptr [rip + vehicle_lift_wait_frames]
	inc eax
	mov dword ptr [rip + vehicle_lift_wait_frames], eax
	cmp eax, 151
	jb .L84a15
	vaddss xmm3, xmm3, dword ptr [rip + int_23ffe4]
	vmovss dword ptr [rip + vehicles_int_2f0300], xmm3
	jmp .L84a15
.L8519a:
	mov ecx, dword ptr [rip + menu_frame_counter]
	sub ecx, dword ptr [rip + vehicles_int_2f01cc]
	xor eax, eax
	cmp ecx, 11
	jae .L851b3
	mov eax, dword ptr [rip + vehicle_cycle_index]
.L851b3:
	mov rdx, qword ptr [rbp - 64]
	mov dword ptr [rip + vehicle_cycle_index], eax
	test r14d, r14d
	je .L85412
	mov ecx, dword ptr [rip + menu_frame_counter]
	lea esi, [rax + 1]
	mov dword ptr [rip + vehicle_cycle_index], esi
	mov dword ptr [rip + vehicles_int_2f01cc], ecx
	cmp eax, 7
	ja .L85412
	xor eax, eax
.L851e6:
	cmp rax, 3
	je .L852e1
	vmovss xmm0, dword ptr [rbp + 4*rax - 280]
	vaddss xmm0, xmm0, dword ptr [rbp + 4*rax - 168]
	vmovss dword ptr [rbp + 4*rax - 168], xmm0
	inc rax
	jmp .L851e6
.L85210:
	lea rdi, [rip + aTopSpeed]
.L85217:
	call translate_text
	lea r15, [rip + handling_file_suffix_text]
	mov rdi, r14
	mov rdx, rax
	mov rsi, r15
	call copy_utf8_string
	lea rdx, [rip + data_264efd]
	mov rdi, rax
	mov rsi, r15
	call copy_utf8_string
.L85243:
	lea r14, [rip + handling_file_suffix_text]
	lea rdx, [rip + data_2655e6]
	mov rdi, rax
	mov rsi, r14
	call copy_utf8_string
	mov rdi, qword ptr [rbp - 120]
	mov r15, rax
	call translate_text
	mov rdi, r15
	mov rsi, r14
	mov rdx, rax
	call copy_utf8_string
	cmp r13d, 1
	je .L852cd
	lea r15, [rip + handling_file_suffix_text]
	lea rdx, [rip + vehicles_text_2656bc]
	mov rdi, rax
	mov rsi, r15
	call copy_utf8_string
	lea esi, [r13 - 1]
	mov rdi, rax
	call append_number
	mov r14, rax
	cmp r13d, 2
	lea rax, [rip + aMoreLine]
	lea rdi, [rip + aMoreLines]
	cmove rdi, rax
	call translate_text
	mov rdi, r14
	mov rsi, r15
	mov rdx, rax
	call copy_utf8_string
.L852cd:
	lea rdi, [rip + handling_file_path_text]
	test ebx, ebx
	je .L82e7d
	jmp .L839ec
.L852e1:
	vmovss xmm0, dword ptr [rbp - 168]
	vmovss xmm1, dword ptr [rbp - 164]
	vmovss xmm2, dword ptr [rbp - 160]
	lea rdi, [rbp - 112]
	xor esi, esi
	xor r13d, r13d
	call set_entity_velocity
	vmovss xmm2, dword ptr [rbp - 276]
	vcvtsi2ss xmm0, xmm15, r14d
	vmovss xmm1, dword ptr [rbp - 280]
	mov eax, r14d
	lea rbx, [rbp - 256]
	sar eax, 31
	andn r15d, eax, r14d
	vdivss xmm3, xmm2, xmm0
	vmovss xmm2, dword ptr [rbp - 272]
	vdivss xmm1, xmm1, xmm0
	vdivss xmm0, xmm2, xmm0
	vmovss dword ptr [rbp - 64], xmm1
	vmovss dword ptr [rbp - 144], xmm3
	vmovss dword ptr [rbp - 208], xmm0
	push 1
	pop r12
.L8535b:
	cmp r15, r13
	je .L853bc
	mov rdi, qword ptr [rbp + 8*r13 - 400]
	mov rsi, rbx
	call get_entity_script_handle
	mov rdi, rbx
	lea rsi, [rbp - 472]
	call get_entity_local_speed
	vmovss xmm0, dword ptr [rbp - 64]
	vmovss xmm1, dword ptr [rbp - 144]
	vmovss xmm2, dword ptr [rbp - 208]
	mov rdi, rbx
	mov esi, r12d
	vaddss xmm0, xmm0, dword ptr [rbp - 472]
	vaddss xmm1, xmm1, dword ptr [rbp - 468]
	vaddss xmm2, xmm2, dword ptr [rbp - 464]
	call set_entity_velocity
	inc r13
	jmp .L8535b
.L853bc:
	vmovss xmm0, dword ptr [rbp - 192]
	movsxd rax, dword ptr [rip + ped_contact_mode]
	lea rdx, [rip + vehicles_data_2402ac]
	lea rdi, [rip + aHeavyCarLostDC]
	vmulss xmm0, xmm0, dword ptr [rip + int_240a00]
	movzx eax, byte ptr [rax + rdx]
	movsxd rcx, dword ptr [rip + ped_contact_mode]
	movzx ecx, byte ptr [rcx + rdx]
	dec eax
	vcvttss2si esi, xmm0
	inc ecx
	imul eax, esi
	cdq
	idiv ecx
	mov ecx, r14d
	mov edx, eax
	xor eax, eax
	call write_log_line
	mov r15, qword ptr [rbp - 112]
	mov rdx, qword ptr [rbp - 104]
.L85412:
	mov rax, r15
.L85415:
	mov qword ptr [rip + vehicles_long_2f01b0], rax
	mov rax, qword ptr [rbp - 168]
	mov qword ptr [rip + vehicles_long_2f01b8], rdx
	mov qword ptr [rip + vehicles_long_2f01c0], rax
	mov eax, dword ptr [rbp - 160]
	mov dword ptr [rip + vehicles_int_2f01c8], eax
	mov eax, dword ptr [rip + vehicles_int_2de798]
	jmp .L8116f
	.size update_vehicle_driving_options, . - update_vehicle_driving_options
.endif

// Runs paint, odometer, hover, plane and personal vehicle options.
.ifndef FROM_C_update_vehicle_paint_and_flight
	.section .text.update_vehicle_paint_and_flight,"ax",@progbits
	.globl update_vehicle_paint_and_flight
	.type update_vehicle_paint_and_flight,@function
update_vehicle_paint_and_flight:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	and rsp, -32
	sub rsp, 1120
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [rsp + 64], ymm0
	push 1
	pop rax
	mov ecx, dword ptr [rip + vehicles_int_2ff8a0]
	xor edi, edi
	mov dword ptr [rsp + 128], eax
	mov r8d, ecx
	mov qword ptr [rsp + 32], rcx
.L85484:
	mov r12d, r8d
	xor edx, edx
	mov ecx, 149
	mov rax, r12
	div rcx
	cmp edi, 149
	je .L85c8b
	mov r14, rax
	mov rax, qword ptr [rsp + 32]
	xor edx, edx
	mov ecx, 149
	add eax, edi
	div ecx
	mov rcx, qword ptr [rip + custom_vehicle_records]
	mov r15d, edx
	shl r15d, 8
	mov rax, qword ptr [rcx + r15 + 8]
	or rax, qword ptr [rcx + r15]
	je .L857ba
	add r15, rcx
	mov qword ptr [rsp + 16], rdi
	mov r13d, edx
	mov dword ptr [rsp + 192], r8d
	mov qword ptr [rsp + 48], rcx
	mov al, byte ptr [r15 + 222]
	mov rdi, r15
	cmp al, 1
	adc al, -1
	mov byte ptr [r15 + 222], al
	vzeroupper
	call get_entity_from_handle
	test rax, rax
	je .L8576e
	cmp byte ptr [r15 + 222], 0
	mov rbx, rax
	je .L85539
	mov rdi, rbx
	call is_entity_vehicle
	test eax, eax
	je .L8554d
.L85527:
	mov edi, dword ptr [rbx + 156]
	mov eax, GAME_CODE_A9CB50
	call rax
	mov rdi, rax
	jmp .L8554f
.L85539:
	cmp byte ptr [r15 + 226], 0
	je .L8576e
	cmp byte ptr [rbx + 48], 2
	je .L85527
.L8554d:
	xor edi, edi
.L8554f:
	mov qword ptr [rsp + 96], rdi
	call is_valid_pointer
	test eax, eax
	je .L857ad
	mov edi, GAME_C99FE10
	mov qword ptr [rsp + 144], r12
	call read_game_global_pointer
	mov edi, GAME_CA2B998
	mov r12, rax
	call read_game_global_pointer
	mov edi, GAME_CA2B9C8
	mov rbx, rax
	call read_game_global_pointer
	test r12, r12
	je .L857ad
	mov rdi, qword ptr [rsp + 16]
	test rbx, rbx
	je .L857b2
	test rax, rax
	je .L857b2
	mov rcx, qword ptr [rsp + 96]
	mov ecx, dword ptr [rcx + 100]
	cmp ecx, -1
	je .L857b2
	cmp word ptr [r12 + 12], 76
	jne .L857b2
	imul ecx, ecx, 48
	movzx ecx, word ptr [rbx + rcx]
	cmp rcx, 65535
	je .L857b2
	imul rcx, rcx, 20
	mov r8d, dword ptr [rsp + 192]
	cmp byte ptr [rax + rcx + 16], 0
	jne .L857ba
	movzx ebx, word ptr [rax + rcx + 12]
	cmp byte ptr [rax + rcx + 17], 0
	lea esi, [rbx - 257]
	setne dl
	cmp si, 65280
	setb sil
	or sil, dl
	jne .L857b2
	mov esi, dword ptr [rax + rcx + 8]
	mov ecx, dword ptr [r12 + 8]
	movzx edx, bx
	lea rax, [rdx + rsi]
	lea rax, [rax + 2*rax]
	cmp rax, rcx
	ja .L857b2
	mov r12, qword ptr [r12 + 24]
	mov qword ptr [rsp], rsi
	mov qword ptr [rsp + 272], rdx
	mov rdi, r12
	call is_valid_pointer
	test eax, eax
	je .L857ad
	mov rdi, qword ptr [rsp + 16]
	test r12, r12
	je .L857b2
	movzx eax, word ptr [r15 + 220]
	mov rcx, qword ptr [rsp]
	cmp ecx, dword ptr [r15 + 24]
	jne .L857c4
	cmp bx, ax
	jne .L857c9
	mov al, byte ptr [r15 + 223]
	lea rbx, [r15 + 223]
	test al, al
	jne .L857f1
	mov rdx, r12
	mov r12, qword ptr [rsp + 144]
	imul rax, r14, 38144
	imul rcx, rcx, 228
	mov r8d, dword ptr [rsp + 192]
	shl r12, 8
	add rdx, rcx
	sub r12, rax
	mov al, byte ptr [r15 + 226]
	mov qword ptr [rsp + 240], rdx
	test al, al
	je .L857ff
	movzx ecx, byte ptr [r15 + 227]
	imul rcx, rcx, 228
	mov edx, dword ptr [rdx + rcx + 4]
	mov esi, dword ptr [r15 + 20]
	mov r14, qword ptr [rsp + 48]
	mov r9, qword ptr [rsp + 96]
	cmp edx, esi
	sete cl
	cmp byte ptr [r15 + 222], 0
	je .L85b85
	cmp edx, esi
	jne .L85817
	mov r13, qword ptr [rsp + 240]
.L85722:
	add r14, r12
	xor ebx, ebx
.L85727:
	movzx eax, al
	cmp rbx, rax
	jae .L85b37
	movzx eax, byte ptr [r14 + rbx + 227]
	mov edx, dword ptr [r15 + 16]
	xor ecx, ecx
	imul rdi, rax, 228
	mov esi, edx
	or esi, 4278190080
	add rdi, r13
	cmp dword ptr [r14 + 8*rbx + 32], 0
	setne cl
	call set_three_record_fields
	mov al, byte ptr [r15 + 226]
	inc rbx
	jmp .L85727
.L8576e:
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [r15 + 224], ymm0
	vmovups ymmword ptr [r15 + 192], ymm0
	vmovups ymmword ptr [r15 + 160], ymm0
	vmovups ymmword ptr [r15 + 128], ymm0
	vmovups ymmword ptr [r15 + 96], ymm0
	vmovups ymmword ptr [r15 + 64], ymm0
	vmovups ymmword ptr [r15 + 32], ymm0
	vmovups ymmword ptr [r15], ymm0
.L857ad:
	mov rdi, qword ptr [rsp + 16]
.L857b2:
	mov r8d, dword ptr [rsp + 192]
.L857ba:
	inc edi
	inc r8d
	jmp .L85484
.L857c4:
	cmp bx, ax
	je .L857d1
.L857c9:
	mov byte ptr [r15 + 226], 0
.L857d1:
	mov dword ptr [r15 + 24], ecx
	mov word ptr [r15 + 220], bx
	mov byte ptr [r15 + 223], 3
	add r15, 223
	mov al, 3
	mov rbx, r15
.L857f1:
	mov r8d, dword ptr [rsp + 192]
	dec al
	mov byte ptr [rbx], al
	jmp .L857ba
.L857ff:
	cmp byte ptr [r15 + 222], 0
	mov r14, qword ptr [rsp + 48]
	mov r9, qword ptr [rsp + 96]
	je .L85b83
.L85817:
	cmp dword ptr [rsp + 128], 0
	je .L85b73
	and dword ptr [rsp + 352], 0
	inc r13d
	vxorps xmm0, xmm0, xmm0
	xor r14d, r14d
	mov qword ptr [rsp + 112], 0
	mov dword ptr [rip + vehicles_int_2ff8a0], r13d
	xor r13d, r13d
	vmovups ymmword ptr [rsp + 784], ymm0
	vmovups ymmword ptr [rsp + 752], ymm0
	vmovups ymmword ptr [rsp + 720], ymm0
	vmovups ymmword ptr [rsp + 688], ymm0
	vmovups ymmword ptr [rsp + 656], ymm0
	vmovups ymmword ptr [rsp + 624], ymm0
	vmovups ymmword ptr [rsp + 592], ymm0
	vmovups ymmword ptr [rsp + 560], ymm0
.L85892:
	mov eax, r13d
	mov qword ptr [rsp + 128], rax
.L8589d:
	mov rdi, r9
	lea rsi, [rsp + 352]
	vzeroupper
	call get_next_pool_vehicle
	mov esi, r13d
	test rax, rax
	je .L8595f
	mov rcx, qword ptr [rax]
	mov edx, dword ptr [rax + 12]
	mov edi, dword ptr [rax + 16]
	mov r9, qword ptr [rsp + 96]
	cmp edx, 2707501238
	je .L858e2
	cmp edx, 2128047007
	je .L858e2
	cmp edx, 1279526521
	jne .L8589d
.L858e2:
	cmp rcx, GAME_A514138
	jne .L858fa
	cmp r13d, 64
	setb dl
	and dl, byte ptr [rax + 30]
	cmp dl, 1
	je .L8592e
.L858fa:
	cmp r14d, 6
	setb al
	add rcx, -GAME_A5141B8
	test rcx, -129
	sete cl
	and cl, al
	cmp cl, 1
	jne .L8589d
	call find_paint_definition
	mov r9, qword ptr [rsp + 96]
	test rax, rax
	je .L8589d
	jmp .L85945
.L8592e:
	inc qword ptr [rsp + 128]
	inc r13d
	mov dword ptr [rsp + 4*rsi + 816], edi
	jmp .L8589d
.L85945:
	inc qword ptr [rsp + 112]
	mov eax, dword ptr [rax + 40]
	mov ecx, r14d
	inc r14d
	mov dword ptr [rsp + 4*rcx + 160], eax
	jmp .L85892
.L8595f:
	and dword ptr [rsp + 352], 0
	mov rdi, qword ptr [rsp + 96]
	mov qword ptr [rsp], rsi
	mov dword ptr [rsp + 12], r13d
	mov qword ptr [rsp + 264], r14
	mov qword ptr [rsp + 232], rbx
.L85985:
	lea rsi, [rsp + 352]
	call get_next_pool_vehicle
	test rax, rax
	je .L85a45
	cmp qword ptr [rax], GAME_A5140B8
	mov rdi, qword ptr [rsp + 96]
	jne .L85985
	mov rdx, qword ptr [rax + 32]
	mov ecx, dword ptr [rax + 28]
	mov rsi, qword ptr [rsp + 128]
	mov qword ptr [rsp + 144], rdx
	push -1
	pop rdx
	mov r9, qword ptr [rsp]
.L859c7:
	sub rsi, 1
	jb .L859e0
	mov r8d, dword ptr [rsp + 4*rdx + 820]
	inc rdx
	cmp r8d, dword ptr [rax + 12]
	jne .L859c7
	jmp .L859e3
.L859e0:
	mov rdx, r9
.L859e3:
	cmp rdx, r9
	setae al
	cmp ecx, 257
	setae dl
	or dl, al
	jne .L85985
	mov rbx, qword ptr [rsp + 144]
	mov r14d, ecx
	xor r13d, r13d
	and rbx, -8
.L85a08:
	cmp r14, r13
	je .L85985
	mov rdi, rbx
	call is_valid_pointer
	mov rdi, qword ptr [rsp + 96]
	test eax, eax
	je .L85985
	mov rax, qword ptr [rsp + 144]
	movzx eax, byte ptr [rax + r13]
	inc r13
	movzx eax, byte ptr [rdi + rax + 104]
	mov byte ptr [rsp + rax + 560], 1
	jmp .L85a08
.L85a45:
	mov r13, qword ptr [rsp + 240]
	mov r8, qword ptr [rsp + 272]
	mov r14, qword ptr [rsp + 112]
	xor eax, eax
	xor esi, esi
	xor ecx, ecx
	xor edx, edx
	lea rbx, [rsp + 160]
	mov byte ptr [r15 + 226], 0
.L85a72:
	mov rdi, qword ptr [rsp + 16]
	cmp edx, 2
	je .L85c1d
	test sil, sil
	jne .L85c21
	test edx, edx
	je .L85aa2
	cmp dword ptr [r15 + 20], 0
	je .L85aa2
	cmp byte ptr [r15 + 225], 0
	je .L85c1d
.L85aa2:
	xor esi, esi
	xor edi, edi
.L85aa6:
	cmp rdi, r8
	je .L85b30
	cmp byte ptr [rsp + rdi + 560], 0
	je .L85b28
	imul r8, rdi, 228
	mov r10, r14
	mov r11, rbx
	mov r9d, dword ptr [r13 + r8 + 4]
.L85acb:
	sub r10, 1
	jb .L85adc
	cmp dword ptr [r11], r9d
	lea r11, [r11 + 4]
	jne .L85acb
	jmp .L85aee
.L85adc:
	mov r10d, dword ptr [r15 + 20]
	test r10d, r10d
	je .L85aea
	cmp r9d, r10d
	je .L85b4b
.L85aea:
	test edx, edx
	je .L85b20
.L85aee:
	inc ecx
	mov byte ptr [r15 + 225], dl
	cmp al, 23
	ja .L85b1e
	movzx esi, al
	inc al
	mov dword ptr [r15 + 8*rsi + 28], r9d
	mov r8d, dword ptr [r13 + r8 + 32]
	mov dword ptr [r15 + 8*rsi + 32], r8d
	mov byte ptr [r15 + 226], al
	mov byte ptr [r15 + rsi + 227], dil
.L85b1e:
	mov esi, eax
.L85b20:
	mov r8, qword ptr [rsp + 272]
.L85b28:
	inc rdi
	jmp .L85aa6
.L85b30:
	inc edx
	jmp .L85a72
.L85b37:
	mov eax, dword ptr [r15 + 16]
	mov ecx, 4278190080
	or eax, ecx
	mov dword ptr [r15 + 20], eax
	jmp .L857ad
.L85b4b:
	mov rdi, qword ptr [rsp + 16]
	mov byte ptr [r15 + 226], 0
.L85b58:
	mov rax, qword ptr [rsp + 232]
	mov dword ptr [rsp + 128], 0
	mov byte ptr [rax], 15
	jmp .L857b2
.L85b73:
	mov dword ptr [rsp + 128], 0
	jmp .L857ba
.L85b83:
	xor ecx, ecx
.L85b85:
	add r14, r12
	mov r12, qword ptr [rsp + 240]
	xor ebx, ebx
.L85b92:
	test cl, 1
	je .L85bd9
	movzx eax, byte ptr [r15 + 226]
	cmp rbx, rax
	jae .L85bd9
	movzx eax, byte ptr [r14 + rbx + 227]
	mov edx, dword ptr [r14 + 8*rbx + 32]
	mov esi, dword ptr [r14 + 8*rbx + 28]
	xor ecx, ecx
	imul rdi, rax, 228
	add rdi, r12
	test edx, edx
	setne cl
	call set_three_record_fields
	mov rdi, qword ptr [rsp + 16]
	inc rbx
	mov cl, 1
	jmp .L85b92
.L85bd9:
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [r15 + 224], ymm0
	vmovups ymmword ptr [r15 + 192], ymm0
	vmovups ymmword ptr [r15 + 160], ymm0
	vmovups ymmword ptr [r15 + 128], ymm0
	vmovups ymmword ptr [r15 + 96], ymm0
	vmovups ymmword ptr [r15 + 64], ymm0
	vmovups ymmword ptr [r15 + 32], ymm0
	vmovups ymmword ptr [r15], ymm0
	jmp .L857b2
.L85c1d:
	test al, al
	je .L85c7b
.L85c21:
	mov byte ptr [r15 + 224], 1
	mov rsi, qword ptr [r15]
	mov edx, dword ptr [r15 + 24]
	sub rsp, 8
	mov r9d, dword ptr [rsp + 20]
	lea rdi, [rip + aPaintCarXBaseU]
	xor eax, eax
	mov dword ptr [rsp + 136], 0
	push qword ptr [rsp + 272]
	call write_log_line
	mov rdi, qword ptr [rsp + 32]
	add rsp, 16
	mov al, byte ptr [r15 + 226]
	mov r14, qword ptr [rsp + 48]
	test al, al
	jne .L85722
	jmp .L85b58
.L85c7b:
	cmp byte ptr [r15 + 224], 0
	jne .L85b58
	jmp .L85c21
.L85c8b:
	lea rdi, [rsp + 448]
	lea rsi, [rsp + 1084]
	vzeroupper
	call get_player_position
	test eax, eax
	je .L8b2e6
	lea rbx, [rsp + 64]
	lea rdi, [rsp + 448]
	mov rsi, rbx
	call get_ped_vehicle
	mov rdi, rbx
	call get_entity_from_handle
	vmovss xmm3, dword ptr [rip + int_23ffc8]
	mov r15, rax
	vmovaps xmm2, xmm3
	test rax, rax
	je .L85d15
	cmp dword ptr [rip + speedometer_style], 0
	vmovaps xmm2, xmm3
	je .L85d15
	lea rdi, [rsp + 64]
	call get_entity_speed
	mov eax, dword ptr [rip + speedometer_style]
	xor ecx, ecx
	vmovss xmm3, dword ptr [rip + int_23ffc8]
	cmp eax, 2
	lea rax, [rip + vehicles_data_2430e8]
	sete cl
	vmulss xmm2, xmm0, dword ptr [rax + 4*rcx]
.L85d15:
	vmovss xmm1, dword ptr [rip + int_240138]
	vxorps xmm4, xmm4, xmm4
	vucomiss xmm4, xmm2
	vaddss xmm0, xmm2, xmm1
	vcvttss2si eax, xmm0
	push -1
	pop rbx
	vmovss xmm0, dword ptr [rip + int_23fd18]
	cmova eax, ebx
	mov dword ptr [rip + speedometer_speed_value], eax
	vfmadd213ss xmm0, xmm2, xmm1
	vcvttss2si eax, xmm0
	cmova eax, ebx
	vucomiss xmm2, xmm4
	mov dword ptr [rip + speedometer_gear_value], eax
	vmovss dword ptr [rsp + 16], xmm2
	jb .L85dc8
	lea rdi, [rsp + 64]
	call get_entity_from_handle
	test rax, rax
	je .L85db6
	cmp byte ptr [rax + 48], 2
	jne .L85db6
	push 18
	pop rsi
	mov rdi, rax
	call get_entity_extension
	test rax, rax
	je .L85db6
	vmovss xmm0, dword ptr [rax + 168]
	vmovss xmm2, dword ptr [rsp + 16]
	vmovss xmm3, dword ptr [rip + int_23ffc8]
	vxorps xmm1, xmm1, xmm1
	vxorps xmm4, xmm4, xmm4
	vucomiss xmm0, xmm1
	jbe .L85dc8
	vmovss xmm1, dword ptr [rax + 164]
	vdivss xmm3, xmm1, xmm0
	jmp .L85dc8
.L85db6:
	vmovss xmm2, dword ptr [rsp + 16]
	vmovss xmm3, dword ptr [rip + int_23ffc8]
	vxorps xmm4, xmm4, xmm4
.L85dc8:
	vmovss xmm0, dword ptr [rip + int_240a00]
	vucomiss xmm4, xmm3
	mov qword ptr [rsp + 192], rbx
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x79,0xa9,0x1d,0x53,0xa3,0x1b,0x00
.else
	.byte 0xc4,0xe2,0x79,0xa9,0x1d,0x98,0xa6,0x1b,0x00
.endif
	vcvttss2si eax, xmm3
	cmova eax, ebx
	mov dword ptr [rip + speedometer_rpm_fraction], eax
	test r15, r15
	je .L85e0c
	lea rdi, [rsp + 64]
	call get_entity_from_handle
	vmovss xmm2, dword ptr [rsp + 16]
	mov r14, rax
	jmp .L85e0f
.L85e0c:
	xor r14d, r14d
.L85e0f:
	vxorps xmm0, xmm0, xmm0
	vucomiss xmm0, xmm2
	ja .L85e33
	mov eax, dword ptr [rip + speedometer_style]
	xor ecx, ecx
	cmp eax, 2
	lea rax, [rip + vehicles_data_2430e8]
	sete cl
	vdivss xmm0, xmm2, dword ptr [rax + 4*rcx]
.L85e33:
	and dword ptr [rsp + 312], 0
	and dword ptr [rsp + 400], 0
	and dword ptr [rsp + 348], 0
	and dword ptr [rsp + 308], 0
	and dword ptr [rsp + 332], 0
	or dword ptr [rsp + 340], -1
	or dword ptr [rsp + 336], -1
	mov dword ptr [rsp + 344], 99
	push 100
	pop rax
	mov dword ptr [rsp + 328], eax
	mov dword ptr [rsp + 324], eax
	xor eax, eax
	cmp dword ptr [rip + speedometer_style], eax
	je .L85e9b
	cmp dword ptr [rip + speedometer_unit_choice], 0
	setne al
.L85e9b:
	test al, al
	jne .L85eac
	cmp dword ptr [rip + vehicles_int_2ff8a4], 0
	je .L867ad
.L85eac:
	test al, al
	mov r13d, 0
	movzx ecx, al
	mov qword ptr [rsp + 16], r15
	vmovss dword ptr [rsp + 128], xmm0
	cmovne r13, r14
	mov dword ptr [rip + vehicles_int_2ff8a4], ecx
	test r13, r13
	je .L85f0c
	push 18
	pop rsi
	mov rdi, r14
	call get_entity_extension
	mov rbx, rax
	push 16
	pop rsi
	mov rdi, r14
	call get_entity_extension
	test rbx, rbx
	je .L85f3e
	cmp dword ptr [rbx + 236], 0
	je .L85f4c
	mov rcx, qword ptr [rbx + 240]
	mov qword ptr [rsp + 144], rcx
	jmp .L85f58
.L85f0c:
	mov al, 1
	mov qword ptr [rsp + 32], 0
	mov qword ptr [rsp + 272], 0
	mov qword ptr [rsp + 144], 0
	mov qword ptr [rsp + 96], 0
	mov dword ptr [rsp + 48], eax
	jmp .L85fac
.L85f3e:
	mov qword ptr [rsp + 144], 0
	jmp .L85f6a
.L85f4c:
	mov qword ptr [rsp + 144], 0
.L85f58:
	cmp dword ptr [rbx + 196], 0
	je .L85f6a
	mov rdx, qword ptr [rbx + 200]
	jmp .L85f6c
.L85f6a:
	xor edx, edx
.L85f6c:
	mov qword ptr [rsp + 32], rdx
	test rax, rax
	je .L85f91
	mov qword ptr [rsp + 272], rax
	mov rax, qword ptr [rax + 24]
	mov dword ptr [rsp + 48], 0
	mov qword ptr [rsp + 96], rax
	jmp .L85fac
.L85f91:
	mov cl, 1
	mov qword ptr [rsp + 272], 0
	mov qword ptr [rsp + 96], 0
	mov dword ptr [rsp + 48], ecx
.L85fac:
	lea rdi, [rsp + 64]
	mov rsi, r13
	call make_entity_key
	mov r15, rax
	call get_loader_file_channel
	mov r12, rax
	vxorps xmm0, xmm0, xmm0
	test r15, r15
	je .L85ff7
	cmp qword ptr [rip + vehicles_long_2ff910], r15
	jne .L85ff7
	vmovss xmm0, dword ptr [rip + vehicle_saved_float_value]
	vmovss dword ptr [rsp], xmm0
	call get_frame_time_seconds
	vmovss xmm1, dword ptr [rsp]
	vfmadd132ss xmm0, xmm1, dword ptr [rsp + 128]
.L85ff7:
	cmp dword ptr [rip + vehicles_int_2ff8f0], 0
	vmovss dword ptr [rip + vehicle_saved_float_value], xmm0
	je .L86084
	test r12, r12
	je .L8613a
	lea rdi, [rip + vehicle_file_request]
	lea rdx, [rsp + 160]
	lea rcx, [rsp + 352]
	mov rsi, r12
	call poll_loader_file_reply
	test eax, eax
	je .L861ff
	and dword ptr [rip + vehicles_int_2ff8f0], 0
	cmp eax, 1
	jne .L86144
	cmp dword ptr [rip + vehicle_file_operation], 1
	mov edx, dword ptr [rsp + 160]
	mov ecx, dword ptr [rsp + 352]
	lea rax, [rip + data_25a8c6]
	lea rsi, [rip + aWrite]
	lea rdi, [rip + aOdometerCfgSRe]
	cmove rsi, rax
	xor eax, eax
	call write_log_line
	push 1
	jmp .L86143
.L86084:
	cmp dword ptr [rip + vehicle_file_operation], 0
	je .L862e0
	cmp dword ptr [rip + vehicles_int_2ff908], 0
	je .L8631a
	cmp dword ptr [rip + is_vehicle_file_failed], 0
	jne .L8631a
	test r13, r13
	je .L860c7
	mov eax, dword ptr [rip + menu_frame_counter]
	sub eax, dword ptr [rip + vehicle_file_attempted_at]
	cmp eax, 901
	jb .L86323
.L860c7:
	mov rbx, qword ptr [rip + vehicle_file_data]
	mov dword ptr [rbx + 4], 827278415
	lea rdi, [rbx + 16]
	mov r15d, dword ptr [rbx + 8]
	lea esi, [8*r15]
	call compute_fnv1a_checksum
	mov dword ptr [rbx + 12], eax
	lea r9d, [8*r15 + 16]
	lea rdi, [rip + vehicle_file_request]
	push 28
	pop rdx
	mov rsi, r12
	mov rcx, rbx
	mov r8d, 4016
	call send_loader_file_request
	test eax, eax
	je .L861ff
	and dword ptr [rip + vehicles_int_2ff908], 0
	mov dword ptr [rip + vehicle_file_operation], 3
	mov eax, dword ptr [rip + menu_frame_counter]
	mov dword ptr [rip + vehicle_file_attempted_at], eax
	jmp .L861ff
.L8613a:
	and dword ptr [rip + vehicles_int_2ff8f0], 0
	push -2
.L86143:
	pop rax
.L86144:
	mov ebx, dword ptr [rip + vehicle_file_operation]
	mov r15d, eax
	not r15d
	cmp ebx, 1
	setne cl
	cmp eax, -1
	sete dl
	or dl, cl
	jne .L861d9
	mov ecx, dword ptr [rsp + 160]
	test eax, eax
	mov r12, qword ptr [rip + vehicle_file_data]
	sets dl
	lea esi, [rcx + 2]
	test esi, 4294967293
	setne sil
	or sil, dl
	movzx edx, sil
	mov dword ptr [rip + is_vehicle_file_failed], edx
	test eax, eax
	js .L861d1
	test ecx, ecx
	jne .L861d1
	cmp dword ptr [rsp + 352], 16
	jb .L861d1
	cmp dword ptr [r12 + 4], 827278415
	jne .L861d1
	mov esi, dword ptr [r12 + 8]
	cmp esi, 500
	ja .L861d1
	mov eax, dword ptr [r12 + 12]
	lea rdi, [r12 + 16]
	shl esi, 3
	mov dword ptr [rsp], eax
	call compute_fnv1a_checksum
	cmp dword ptr [rsp], eax
	je .L861ec
.L861d1:
	and dword ptr [r12 + 8], 0
	jmp .L861ec
.L861d9:
	mov eax, ebx
	xor ecx, ecx
	xor eax, 3
	or eax, r15d
	sete cl
	or dword ptr [rip + vehicles_int_2ff908], ecx
.L861ec:
	xor ebx, 1
	xor eax, eax
	or r15d, ebx
	setne al
	add eax, eax
	mov dword ptr [rip + vehicle_file_operation], eax
.L861ff:
	mov rbx, qword ptr [rip + vehicle_paint_data_pointer]
	lea rdi, [rsp + 64]
	mov rsi, r13
	call make_entity_key
	xor ecx, ecx
	cmp rbx, rax
	jne .L86220
	mov ecx, dword ptr [rip + data_2ff8cc]
.L86220:
	mov r12, qword ptr [rsp + 32]
.L86225:
	lea rdi, [rsp + 64]
	mov rsi, r13
	mov dword ptr [rsp + 332], ecx
	call make_entity_key
	cmp rbx, rax
	je .L8624c
	and dword ptr [rip + vehicles_int_2ff8d8], 0
	and dword ptr [rip + vehicles_int_2ff8dc], 0
.L8624c:
	mov r15, qword ptr [rsp + 16]
	mov qword ptr [rip + vehicle_paint_data_pointer], rax
	test r13, r13
	je .L8672b
	mov rbx, qword ptr [rsp + 144]
	mov rdi, rbx
	call is_valid_pointer
	mov r15d, dword ptr [rsp + 48]
	mov r13, qword ptr [rsp + 96]
	test eax, eax
	je .L863c1
	vmovss xmm0, dword ptr [rbx + 112]
	mov rax, rbx
	vucomiss xmm0, dword ptr [rip + int_23fd10]
	jbe .L863c1
	vmovss xmm1, dword ptr [rip + vehicles_int_240a18]
	mov rdi, r13
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x71,0xa9,0x05,0x8b,0x9e,0x1b,0x00
.else
	.byte 0xc4,0xe2,0x71,0xa9,0x05,0xd0,0xa1,0x1b,0x00
.endif
	vcvttss2si ebx, xmm0
	mov dword ptr [rsp + 400], ebx
	vmulss xmm0, xmm1, dword ptr [rax + 52]
	vcvttss2si eax, xmm0
	mov dword ptr [rsp + 312], eax
	call is_valid_pointer
	test eax, eax
	je .L8636e
	vmovss xmm0, dword ptr [r13 + 92]
	jmp .L86372
.L862e0:
	test r12, r12
	je .L86487
	mov rcx, qword ptr [rip + vehicle_file_data]
	lea rdi, [rip + vehicle_file_request]
	push 27
	pop rdx
	mov rsi, r12
	mov r8d, 4016
	xor r9d, r9d
	call send_loader_file_request
	test eax, eax
	je .L861ff
	push 1
	jmp .L86489
.L8631a:
	test r13, r13
	je .L864a3
.L86323:
	cmp qword ptr [rip + vehicles_long_2ff910], r15
	je .L87426
	lea rsi, [rsp + 560]
	mov rdi, r14
	call find_plate_material_data
	lea rdi, [rsp + 64]
	mov rbx, rax
	call get_model_hash_by_handle
	mov qword ptr [rsp + 816], rax
	mov qword ptr [rsp], rbx
	test rbx, rbx
	je .L870b3
	mov rax, qword ptr [rbx + 160]
	jmp .L870b5
.L8636e:
	vxorps xmm0, xmm0, xmm0
.L86372:
	vcmpltss xmm2, xmm0, dword ptr [rip + int_23fd10]
	vmovss xmm3, dword ptr [rip + int_23fd1c]
	vmovss xmm4, dword ptr [rip + int_240138]
	vcvtsi2ss xmm1, xmm15, ebx
	mov esi, 500
	vblendvps xmm2, xmm3, xmm0, xmm2
	vcmpltss xmm0, xmm4, xmm0
	vblendvps xmm0, xmm3, xmm2, xmm0
	vmulss xmm0, xmm0, xmm1
	vcvttss2si ecx, xmm0
	add ecx, 250
	mov eax, ecx
	cdq
	idiv esi
	sub ecx, edx
	mov dword ptr [rsp + 348], ecx
.L863c1:
	test r15b, r15b
	jne .L864c5
	mov rax, qword ptr [rsp + 272]
	mov rdi, r13
	vmovss xmm0, dword ptr [rax + 208]
	mov r15d, dword ptr [rax + 212]
	sub r15d, dword ptr [rax + 248]
	lea ebx, [r15 + 1]
	vmovss dword ptr [rsp + 32], xmm0
	call is_valid_pointer
	test eax, eax
	je .L8640c
	cmp byte ptr [r13 + 181], 0
	push 98
	pop rax
	cmovne ebx, eax
.L8640c:
	call get_frame_time_seconds
	vaddss xmm0, xmm0, dword ptr [rip + vehicles_int_2ff8dc]
	vmovss xmm3, dword ptr [rsp + 32]
	vxorps xmm1, xmm1, xmm1
	vucomiss xmm1, xmm3
	vcmpeqss xmm2, xmm3, xmm1
	vandps xmm0, xmm2, xmm0
	vmovss dword ptr [rip + vehicles_int_2ff8dc], xmm0
	jbe .L86446
	or dword ptr [rip + vehicles_int_2ff8d8], -1
	push -1
	pop rbx
	jmp .L864be
.L86446:
	vucomiss xmm3, xmm1
	setbe al
	test r15d, r15d
	sets cl
	or cl, al
	jne .L8645f
	mov dword ptr [rip + vehicles_int_2ff8d8], ebx
	jmp .L864be
.L8645f:
	vmovss xmm1, dword ptr [rip + int_23ff68]
	vucomiss xmm1, dword ptr [rsp + 128]
	jbe .L864b8
	vucomiss xmm0, dword ptr [rip + int_240138]
	jbe .L864b8
	and dword ptr [rip + vehicles_int_2ff8d8], 0
	xor ebx, ebx
	jmp .L864be
.L86487:
	push 2
.L86489:
	pop rax
	xor ecx, ecx
	test r12, r12
	mov dword ptr [rip + vehicle_file_operation], eax
	sete cl
	mov dword ptr [rip + is_vehicle_file_failed], ecx
	jmp .L861ff
.L864a3:
	and qword ptr [rip + vehicle_file_buffer_owner], 0
	and qword ptr [rip + vehicles_long_2ff910], 0
	jmp .L861ff
.L864b8:
	mov ebx, dword ptr [rip + vehicles_int_2ff8d8]
.L864be:
	mov dword ptr [rsp + 344], ebx
.L864c5:
	mov rdi, r12
	call is_valid_pointer
	test eax, eax
	je .L8651f
	vmovss xmm1, dword ptr [r12]
	vxorps xmm0, xmm0, xmm0
	vucomiss xmm1, xmm0
	jbe .L8651f
	vmovss xmm2, dword ptr [r12 + 4]
	vdivss xmm1, xmm2, xmm1
	vmovss xmm2, dword ptr [rip + int_240138]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x71,0xb9,0x15,0x03,0xa5,0x1b,0x00
.else
	.byte 0xc4,0xe2,0x71,0xb9,0x15,0x44,0xa8,0x1b,0x00
.endif
	vucomiss xmm1, dword ptr [rip + int_23fd10]
	vcvttss2si eax, xmm2
	push 100
	pop rcx
	cmova eax, ecx
	xor ecx, ecx
	vucomiss xmm0, xmm1
	cmovbe ecx, eax
	mov dword ptr [rsp + 340], ecx
.L8651f:
	mov eax, dword ptr [rip + speedometer_rpm_fraction]
	lea rsi, [rsp + 64]
	mov dword ptr [rsp + 336], eax
	push 2
	pop rbx
	mov edi, NATIVE_GET_VEHICLE_ENGINE_HEALTH
	mov edx, ebx
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	mov dword ptr [rsp + 32], eax
	push 3
	pop rsi
	mov rdi, r14
	call read_vehicle_light_bit
	xor r12d, r12d
	cmp eax, 1
	setne r13b
	sete r12b
	push 4
	pop rsi
	mov rdi, r14
	call read_vehicle_light_bit
	mov rdi, r14
	mov esi, ebx
	mov r15d, eax
	call read_vehicle_light_bit
	cmp eax, 1
	vmovss xmm0, dword ptr [rip + int_23ff64]
	sete al
	xor ecx, ecx
	and al, r13b
	vucomiss xmm0, dword ptr [rsp + 32]
	movzx eax, al
	seta cl
	shl r12d, 2
	lea r13d, [r12 + 2*rcx]
	or r13d, eax
	cmp r15d, 1
	jne .L865b6
	push 16
	pop rcx
	or r13d, 8
	jmp .L865e3
.L865b6:
	mov rdi, r14
	xor esi, esi
	call read_vehicle_light_bit
	xor ecx, ecx
	cmp eax, 1
	sete cl
	lea r13d, [r13 + 8*rcx]
	push 1
	pop rsi
	mov rdi, r14
	call read_vehicle_light_bit
	xor ecx, ecx
	cmp eax, 1
	sete cl
	shl ecx, 4
.L865e3:
	or r13d, ecx
	mov dword ptr [rsp + 308], r13d
	mov eax, dword ptr [rip + speedometer_unit_choice]
	cmp eax, 2
	jne .L866ed
	vmovss xmm0, dword ptr [rip + int_240a00]
	vmovss xmm1, dword ptr [rsp + 32]
	and dword ptr [rsp + 816], 0
	lea rsi, [rsp + 64]
	mov edi, NATIVE_GET_VEHICLE_BODY_HEALTH
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x79,0xa9,0x0d,0x12,0x9b,0x1b,0x00
.else
	.byte 0xc4,0xe2,0x79,0xa9,0x0d,0x57,0x9e,0x1b,0x00
.endif
	vcvttss2si eax, xmm1
	mov dword ptr [rsp + 328], eax
	call read_health_as_byte
	movzx eax, al
	mov cx, 5
	xor edx, edx
	add eax, eax
	div cx
	movzx eax, ax
	mov dword ptr [rsp + 324], eax
	test dword ptr [rip + menu_frame_counter], 7
	je .L8665f
	push 6
	pop rbx
	jmp .L86668
.L8665f:
	and dword ptr [rip + vehicles_int_2ff8e0], 0
	xor ebx, ebx
.L86668:
	lea r15, [rsp + 64]
	push 4
	pop r12
.L86671:
	cmp rbx, 6
	je .L866a1
	mov edi, NATIVE_IS_VEHICLE_TYRE_BURST
	mov rsi, r15
	mov edx, r12d
	mov rcx, rbx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	shl eax, 6
	inc rbx
	and eax, 64
	or dword ptr [rip + vehicles_int_2ff8e0], eax
	jmp .L86671
.L866a1:
	mov r15d, dword ptr [rip + vehicles_int_2ff8e0]
	mov rdi, r14
	call get_vehicle_audio_component
	lea rbx, [rsp + 816]
	mov rdi, rax
	mov esi, 673079717
	mov rdx, rbx
	call read_motion_parameter
	vmovss xmm0, dword ptr [rbx]
	vucomiss xmm0, dword ptr [rip + int_240138]
	seta cl
	or r15d, r13d
	and cl, al
	movzx eax, cl
	shl eax, 5
	or r15d, eax
	mov dword ptr [rsp + 308], r15d
.L866ed:
	push 1
	pop rbx
	vmovss xmm0, dword ptr [rip + int_23fd10]
	vucomiss xmm0, dword ptr [GAME_AFAB488]
	jbe .L8670a
	mov r15, qword ptr [rsp + 16]
	jmp .L86725
.L8670a:
	call get_cellphone_ui_state
	mov r15, qword ptr [rsp + 16]
	cmp eax, 1
	je .L86725
	xor ebx, ebx
	cmp dword ptr [rip + is_emote_wheel_enabled], 0
	setne bl
.L86725:
	mov dword ptr [rip + is_speedometer_suppressed], ebx
.L8672b:
	mov eax, dword ptr [rsp + 312]
	mov dword ptr [rip + speedometer_values_block], eax
	mov eax, dword ptr [rsp + 400]
	mov dword ptr [rip + data_2ff8b4], eax
	mov eax, dword ptr [rsp + 348]
	mov dword ptr [rip + data_2ff8b8], eax
	mov eax, dword ptr [rsp + 344]
	mov dword ptr [rip + data_2ff8bc], eax
	mov eax, dword ptr [rsp + 340]
	mov dword ptr [rip + data_2ff8c0], eax
	mov eax, dword ptr [rsp + 336]
	mov dword ptr [rip + data_2ff8c4], eax
	mov eax, dword ptr [rsp + 308]
	mov dword ptr [rip + data_2ff8c8], eax
	mov eax, dword ptr [rsp + 332]
	mov dword ptr [rip + data_2ff8cc], eax
	mov eax, dword ptr [rsp + 328]
	mov dword ptr [rip + speedometer_extra_values], eax
	mov eax, dword ptr [rsp + 324]
	mov dword ptr [rip + vehicles_data_2ff8d4], eax
.L867ad:
	mov eax, dword ptr [rip + vehicles_int_2f64a4]
	test r15, r15
	je .L867eb
	test eax, eax
	je .L867eb
	mov eax, dword ptr [rip + menu_frame_counter]
	xor edx, edx
	push 30
	pop rcx
	div ecx
	cmp edx, 5
	jne .L867eb
	lea rsi, [rsp + 64]
	push 3
	pop rdx
	mov edi, NATIVE_SET_PETROL_LEVEL_FRACTION
	mov ecx, 1065353216
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
.L867eb:
	lea rdi, [rsp + 64]
	call get_entity_from_handle
	mov ecx, dword ptr [rip + vehicle_hotkey_feature_mode]
	mov rbx, rax
	cmp ecx, 1
	jle .L86809
	push 2
	pop r15
	jmp .L86810
.L86809:
	mov r15d, dword ptr [rip + vehicle_hotkey_feature_mode]
.L86810:
	mov eax, dword ptr [rip + vehicles_int_2ff934]
	xor ecx, ecx
	inc eax
	cmp r15d, dword ptr [rip + vehicles_int_2ff930]
	cmovne ecx, eax
	mov dword ptr [rip + vehicles_int_2ff934], ecx
	cmp ecx, 21
	jl .L8689f
	mov dword ptr [rip + vehicles_int_2ff930], r15d
	test r15d, r15d
	je .L8689f
	cmp r15d, 1
	jne .L8684a
	lea rdi, [rip + aHoverR1UpL1Dow]
	jmp .L86851
.L8684a:
	lea rdi, [rip + aPlaneDriveFast]
.L86851:
	call translate_text
	lea rdi, [rip + vehicles_data_2ff940]
	lea rsi, [rip + vehicle_keys_hint_entity]
	mov rdx, rax
	call expand_button_names_to_icons
	cmp r15d, 2
	jne .L86893
	lea rdi, [rip + aNR2ThrottleL2A]
	mov r14, rax
	call translate_text
	lea rsi, [rip + vehicle_keys_hint_entity]
	mov rdi, r14
	mov rdx, rax
	call expand_button_names_to_icons
.L86893:
	lea rdi, [rip + vehicles_data_2ff940]
	call set_game_text_translated
.L8689f:
	mov eax, dword ptr [rip + vehicles_int_2ffacc]
	test eax, eax
	je .L8694c
	cmp eax, r15d
	sete al
	test rbx, rbx
	setne cl
	and cl, al
	cmp cl, 1
	jne .L868dc
	mov rax, qword ptr [rsp + 64]
	cmp rax, qword ptr [rip + vehicle_keys_hint_entity]
	jne .L868dc
	mov rax, qword ptr [rsp + 72]
	cmp rax, qword ptr [rip + vehicles_data_2ffab8]
	je .L8694c
.L868dc:
	lea rdi, [rip + vehicle_keys_hint_entity]
	call get_entity_from_handle
	mov r14, rax
	test rax, rax
	je .L86905
	cmp dword ptr [rip + vehicle_drive_time_mode], 0
	je .L86905
	lea rdi, [rip + vehicle_keys_hint_entity]
	call apply_native_to_entity
.L86905:
	xor edx, edx
	test r14, r14
	lea rdi, [rip + aVflyOffAirDCar]
	setne dl
	xor r14d, r14d
	xor eax, eax
	mov dword ptr [rip + is_vehicle_input_locked], r14d
	mov esi, dword ptr [rip + vehicle_drive_time_mode]
	call write_log_line
	and dword ptr [rip + vehicles_int_2ffad8], 0
	mov dword ptr [rip + vehicle_drive_time_mode], r14d
	vxorps xmm0, xmm0, xmm0
	and dword ptr [rip + vehicles_int_2ffacc], 0
	vmovaps xmmword ptr [rip + vehicle_keys_hint_entity], xmm0
.L8694c:
	test rbx, rbx
	sete al
	test r15d, r15d
	sete cl
	or cl, al
	jne .L887cc
	mov edi, dword ptr [rbx + 156]
	mov eax, GAME_CODE_574910
	call rax
	test rax, rax
	je .L887cc
	cmp dword ptr [rip + vehicles_int_2ffacc], 0
	mov r14, rax
	jne .L86a08
	vmovaps xmm0, xmmword ptr [rsp + 64]
	mov rdi, rbx
	vmovaps xmmword ptr [rip + vehicle_keys_hint_entity], xmm0
	mov dword ptr [rip + vehicles_int_2ffacc], r15d
	mov dword ptr [rip + vehicle_drive_time_mode], 0
	mov eax, dword ptr [rip + menu_frame_counter]
	mov dword ptr [rip + vehicle_flight_started_at], eax
	mov dword ptr [rip + vehicle_flight_timer], 1091567616
	call get_vehicle_kind
	cmp eax, 3
	jne .L869cd
	push 1
	pop rax
	jmp .L869de
.L869cd:
	mov cl, byte ptr [rbx + 250]
	xor eax, eax
	add cl, -12
	cmp cl, 3
	setb al
.L869de:
	mov dword ptr [rip + vehicles_int_2ffad0], eax
	cmp r15d, 2
	lea rax, [rip + aPlane]
	lea rsi, [rip + aHover]
	lea rdi, [rip + aVflyOnS]
	cmove rsi, rax
	xor eax, eax
	call write_log_line
.L86a08:
	cmp dword ptr [rip + is_game_input_blocked], 0
	jne .L887cc
	cmp r15d, 1
	jne .L86d16
	vmovaps xmm0, xmmword ptr [rsp + 64]
	xor r12d, r12d
	vmovaps xmmword ptr [rsp + 816], xmm0
	vxorps xmm0, xmm0, xmm0
	mov qword ptr [rsp + 832], 1
	and qword ptr [rsp + 840], 0
	vmovups ymmword ptr [rsp + 560], ymm0
	mov eax, dword ptr [rip + is_menu_open]
	test eax, eax
	jne .L86a64
	mov r12d, dword ptr [rip + pressed_pad_buttons]
.L86a64:
	vmovss xmm0, dword ptr [rip + int_23fd10]
	mov r15d, r12d
	vxorps xmm1, xmm1, xmm1
	vxorps xmm2, xmm2, xmm2
	and r15d, 2048
	je .L86a84
	vmovaps xmm2, xmm0
.L86a84:
	vmovss dword ptr [rsp + 32], xmm2
	bt r12d, 10
	vxorps xmm2, xmm2, xmm2
	jae .L86a99
	vmovaps xmm2, xmm0
.L86a99:
	vmovss dword ptr [rsp + 48], xmm2
	bt r12d, 9
	vxorps xmm2, xmm2, xmm2
	jae .L86aae
	vmovaps xmm2, xmm0
.L86aae:
	bt r12d, 8
	jae .L86ab9
	vmovaps xmm1, xmm0
.L86ab9:
	vxorps xmm0, xmm0, xmm0
	vmovss dword ptr [rsp + 144], xmm2
	vmovss dword ptr [rsp + 96], xmm1
	test eax, eax
	jne .L86b11
	vpbroadcastd xmm0, dword ptr [rip + int_23fe18]
	vpbroadcastd xmm1, dword ptr [rip + int_23fe18]
	movzx eax, byte ptr [rip + left_stick_x]
	movzx ecx, byte ptr [rip + left_stick_y]
	vbroadcastss xmm2, dword ptr [rip + int_2403d8]
	vpinsrd xmm0, xmm0, eax, 0
	vpinsrd xmm1, xmm1, ecx, 1
	vpsubd xmm0, xmm0, xmm1
	vcvtdq2ps xmm0, xmm0
	vdivps xmm0, xmm0, xmm2
.L86b11:
	vmovaps xmmword ptr [rsp + 16], xmm0
	vzeroupper
	call get_frame_time_seconds
	vmovaps xmm4, xmmword ptr [rsp + 16]
	vbroadcastss xmm1, dword ptr [rip + int_240984]
	vxorps xmm3, xmm3, xmm3
	vandps xmm2, xmm4, xmm1
	vbroadcastss xmm1, dword ptr [rip + int_2400cc]
	vcmpltps xmm1, xmm2, xmm1
	vxorps xmm2, xmm2, xmm2
	vshufps xmm1, xmm1, xmm1, 80
	vmovmskpd eax, xmm1
	test al, 1
	jne .L86b59
	vmovaps xmm3, xmm4
.L86b59:
	test al, 2
	jne .L86b61
	vmovshdup xmm2, xmm4
.L86b61:
	vmovss xmm4, dword ptr [rip + vehicle_flight_throttle_value]
	mov eax, dword ptr [rip + vehicles_int_2ffad8]
	mov ecx, r15d
	shr ecx, 11
	test r15d, r15d
	je .L86bb4
	cmp dword ptr [rip + vehicles_int_2ffad4], 0
	jne .L86bb4
	vmovss xmm1, dword ptr [rip + int_240568]
	cmp dword ptr [rip + vehicle_drive_time_mode], 0
	setne dl
	vucomiss xmm1, xmm4
	vxorps xmm4, xmm4, xmm4
	seta sil
	test eax, eax
	sete al
	and al, dl
	and al, sil
	movzx eax, al
	mov dword ptr [rip + vehicles_int_2ffad8], eax
.L86bb4:
	vaddss xmm1, xmm0, xmm4
	bt r12d, 10
	vxorps xmm4, xmm4, xmm4
	mov dword ptr [rip + vehicles_int_2ffad4], ecx
	vmovss dword ptr [rip + vehicle_flight_throttle_value], xmm1
	jae .L86bd9
	vmovss xmm4, dword ptr [rip + int_23ffc8]
.L86bd9:
	mov qword ptr [rsp + 128], r12
	test eax, eax
	jne .L86bf1
	vmovss xmm1, dword ptr [rsp + 32]
	vsubss xmm4, xmm1, dword ptr [rsp + 48]
.L86bf1:
	cmp dword ptr [rip + vehicle_drive_time_mode], 0
	jne .L86c08
	vxorps xmm1, xmm1, xmm1
	vucomiss xmm1, xmm4
	jae .L887cc
.L86c08:
	lea r15, [rsp + 816]
	vmovss dword ptr [rsp + 32], xmm4
	vmovss dword ptr [rsp], xmm0
	vmovss dword ptr [rsp + 272], xmm3
	vmovaps xmmword ptr [rsp + 48], xmm2
	push 3
	pop r12
	lea r13, [rsp + 560]
	mov edi, NATIVE_GET_ENTITY_HEIGHT_ABOVE_GROUND
	mov rsi, r15
	mov edx, r12d
	mov rcx, r13
	call call_native_guarded
	vmovss xmm0, dword ptr [r13]
	and qword ptr [r15 + 16], 0
	mov edi, NATIVE_GET_ENTITY_SPEED_VECTOR
	mov rsi, r15
	mov edx, r12d
	mov rcx, r13
	vmovss dword ptr [rsp + 16], xmm0
	call call_native_guarded
	mov rax, qword ptr [r13 + 8]
	mov r15, qword ptr [r13]
	vxorps xmm0, xmm0, xmm0
	mov qword ptr [rsp + 160], r15
	mov qword ptr [rsp + 168], rax
	vmovd xmm5, eax
	cmp dword ptr [rip + vehicle_drive_time_mode], 0
	je .L87000
	vmovss xmm8, dword ptr [rsp + 32]
	vmovss xmm7, dword ptr [rsp]
	vucomiss xmm0, xmm8
	jb .L87053
	vmovss xmm0, dword ptr [rip + int_23ffdc]
	vucomiss xmm0, dword ptr [rsp + 16]
	jbe .L87053
	vmovss xmm0, dword ptr [rip + int_240138]
	vucomiss xmm0, xmm5
	jbe .L87053
	and dword ptr [rip + vehicles_int_2ffad8], 0
	lea rdi, [rsp + 64]
	mov dword ptr [rip + vehicle_drive_time_mode], 0
	call apply_native_to_entity
	vmovss xmm0, dword ptr [rsp + 16]
	lea rdi, [rip + aVflyLandedHeig]
	xor eax, eax
	vmulss xmm0, xmm0, dword ptr [rip + int_240a00]
	vcvttss2si esi, xmm0
	call write_log_line
	jmp .L887cc
.L86d16:
	mov r12d, dword ptr [rip + vehicle_hotkey_feature_mode]
	mov r13, qword ptr [rbx + 32]
	call get_frame_time_seconds
	and dword ptr [rsp + 312], 0
	vmovss dword ptr [rsp + 16], xmm0
	movzx edi, byte ptr [rip + vehicle_stick_raw_value]
	vmovss xmm0, dword ptr [rbx + 120]
	vmovss dword ptr [rsp + 96], xmm0
	call read_stick_axis
	movzx edi, byte ptr [rip + vehicles_data_2ffae1]
	vmovaps xmmword ptr [rsp + 32], xmm0
	call read_stick_axis
	vbroadcastss xmm3, dword ptr [rip + int_2402b4]
	mov r15b, byte ptr [rbx + 250]
	cmp dword ptr [rip + vehicles_int_2f6474], 0
	vmovaps xmm2, xmm0
	vxorps xmm1, xmm0, xmm3
	je .L86d82
	vmovaps xmm2, xmm1
.L86d82:
	vmaxss xmm0, xmm1, xmm0
	xor eax, eax
	vmulss xmm1, xmm0, xmm2
	vmovss xmm0, dword ptr [rsp + 16]
	vucomiss xmm1, dword ptr [rip + int_240038]
	vaddss xmm0, xmm0, dword ptr [rip + vehicle_flight_timer]
	vmovss dword ptr [rip + vehicle_flight_timer], xmm0
	jbe .L86dc1
	vucomiss xmm1, dword ptr [rsp + 32]
	jbe .L86dc1
	vxorps xmm0, xmm3, xmmword ptr [rsp + 32]
	vucomiss xmm1, xmm0
	seta al
.L86dc1:
	mov rdi, r13
	mov dword ptr [rsp + 48], eax
	vmovaps xmmword ptr [rsp + 128], xmm1
	vmovaps xmmword ptr [rsp + 272], xmm3
	mov qword ptr [rsp + 144], r13
	call is_valid_pointer
	test eax, eax
	je .L887a4
	cmp dword ptr [rip + vehicle_drive_time_mode], 0
	je .L86ed1
.L86dfc:
	and r12d, 3
	lea r13, [rip + vehicles_data_2c0e28]
	lea rsi, [rsp + 64]
	mov edi, NATIVE_GET_ENTITY_SPEED_VECTOR
	xor edx, edx
	xor r12, 2
	lea rax, [r12 + 2*r12]
	lea r12, [rsp + 160]
	mov rcx, r12
	add r13, rax
	call call_native_vector_result
	lea rsi, [rsp + 464]
	mov rdi, rbx
	call get_entity_coords_2d
	vmovss xmm1, dword ptr [r12 + 4]
	vmovss xmm0, dword ptr [r12]
	vmovss dword ptr [rsp + 232], xmm1
	vmulss xmm1, xmm1, dword ptr [rbx + 84]
	vmovss dword ptr [rsp + 112], xmm0
	vfmadd231ss xmm1, xmm0, dword ptr [rbx + 80]
	vmovss xmm0, dword ptr [r12 + 8]
	vfmadd231ss xmm1, xmm0, dword ptr [rbx + 88]
	vmovss dword ptr [rsp], xmm0
	cmp dword ptr [rip + vehicle_drive_time_mode], 0
	je .L871c7
.L86e84:
	add r15b, -9
	vmovaps xmmword ptr [rsp + 240], xmm1
	mov byte ptr [rsp + 264], r15b
	cmp r15b, 3
	jb .L86f03
	vmovss xmm0, dword ptr [rbx + 104]
	vucomiss xmm0, dword ptr [rip + int_240138]
	jbe .L86f03
	lea rsi, [rsp + 64]
	push 2
	pop rdx
	mov edi, NATIVE_IS_VEHICLE_ON_ALL_WHEELS
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	mov r12, rax
	and r12b, 1
	jmp .L86f06
.L86ed1:
	cmp dword ptr [rip + vehicles_int_2ffad0], 0
	jne .L887a4
	cmp byte ptr [rsp + 48], 0
	jne .L86dfc
	mov eax, dword ptr [rip + menu_frame_counter]
	push 5
	pop rcx
	xor edx, edx
	div ecx
	test edx, edx
	je .L86dfc
	jmp .L887a4
.L86f03:
	xor r12d, r12d
.L86f06:
	cmp dword ptr [rip + vehicle_drive_time_mode], 0
	setne al
	or al, byte ptr [rsp + 48]
	jne .L86f32
	vmovss xmm0, dword ptr [rip + int_23fd10]
	vucomiss xmm0, dword ptr [rip + vehicle_flight_timer]
	seta al
	or al, r12b
	jne .L887a4
.L86f32:
	vmovss xmm2, dword ptr [rsp + 96]
	vmovss xmm0, dword ptr [rsp + 464]
	vmovss xmm1, dword ptr [rsp + 468]
	lea rdi, [rsp + 312]
	vaddss xmm2, xmm2, dword ptr [rip + int_240138]
	call get_ground_height_at
	mov r15d, eax
	lea rsi, [rsp + 64]
	push 2
	pop rdx
	mov edi, NATIVE_IS_ENTITY_IN_WATER
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	test r15d, r15d
	je .L872c2
	mov rcx, qword ptr [rsp + 144]
	vmovss xmm0, dword ptr [rsp + 96]
	vmovaps xmm6, xmmword ptr [rsp + 240]
	vaddss xmm0, xmm0, dword ptr [rcx + 56]
	vsubss xmm7, xmm0, dword ptr [rsp + 312]
	test al, 1
	jne .L872de
	vmovss xmm0, dword ptr [rip + int_2407e0]
	mov dl, 1
	vucomiss xmm0, xmm7
	jbe .L877f2
	vmovss xmm0, dword ptr [rbx + 104]
	vucomiss xmm0, dword ptr [rip + int_23fd1c]
	jbe .L877f2
	vmovss xmm0, dword ptr [rbx + 88]
	vmovss xmm1, dword ptr [rip + int_240038]
	vucomiss xmm1, xmm0
	jbe .L877f2
	vucomiss xmm0, dword ptr [rip + int_2407e8]
	seta al
	jmp .L877f4
.L87000:
	vucomiss xmm0, dword ptr [rsp + 32]
	jae .L887cc
	mov dword ptr [rip + vehicle_drive_time_mode], 1
	lea rdi, [rip + aVflyLiftOffHei]
	xor eax, eax
	vmovss dword ptr [rsp + 240], xmm5
	vmovss xmm0, dword ptr [rsp + 16]
	vmulss xmm0, xmm0, dword ptr [rip + int_240a00]
	vcvttss2si esi, xmm0
	call write_log_line
	vmovss xmm5, dword ptr [rsp + 240]
	vmovss xmm8, dword ptr [rsp + 32]
	vmovss xmm7, dword ptr [rsp]
.L87053:
	vmovss xmm0, dword ptr [rsp + 144]
	and dword ptr [r14 + 1080], 0
	vxorps xmm3, xmm3, xmm3
	vsubss xmm2, xmm0, dword ptr [rsp + 96]
	vmovsd xmm0, qword ptr [rbx + 80]
	vmovshdup xmm1, xmm0
	vucomiss xmm2, xmm3
	jbe .L8722e
	vmovss xmm3, dword ptr [rip + int_23fc10]
	xor eax, eax
.L8708b:
	cmp rax, 3
	je .L874f1
	vmulss xmm4, xmm3, dword ptr [rbx + 4*rax + 80]
	vfmadd213ss xmm4, xmm7, dword ptr [rsp + 4*rax + 160]
	vmovss dword ptr [rsp + 4*rax + 160], xmm4
	inc rax
	jmp .L8708b
.L870b3:
	xor eax, eax
.L870b5:
	mov qword ptr [rsp + 824], rax
	lea rdi, [rip + aVehYears]
	mov r12, qword ptr [r14 + 32]
	push 8
	pop rsi
	lea rdx, [rsp + 464]
	call get_data_file_entry
	mov rbx, rax
	cmp qword ptr [rip + vehicle_file_buffer_owner], r15
	je .L870fc
	mov qword ptr [rip + vehicle_file_buffer_owner], r15
	mov eax, 4294966516
	add eax, dword ptr [rip + menu_frame_counter]
	mov dword ptr [rip + vehicle_file_attempted_at], eax
.L870fc:
	cmp qword ptr [rsp], 0
	setne al
	test rbx, rbx
	setne cl
	test al, cl
	jne .L87125
	mov eax, dword ptr [rip + menu_frame_counter]
	sub eax, dword ptr [rip + vehicle_file_attempted_at]
	cmp eax, 870
	jb .L861ff
.L87125:
	mov rdi, r12
	call is_valid_pointer
	mov ecx, dword ptr [rsp + 464]
	xor r8d, r8d
	xor edx, edx
.L87139:
	test eax, eax
	je .L87156
	cmp rdx, rcx
	jae .L87156
	mov esi, dword ptr [rbx + 8*rdx]
	cmp esi, dword ptr [r12 + 104]
	jne .L87151
	mov r8d, dword ptr [rbx + 8*rdx + 4]
.L87151:
	inc rdx
	jmp .L87139
.L87156:
	mov rbx, qword ptr [rip + vehicle_file_data]
	mov qword ptr [rip + vehicles_long_2ff910], r15
	lea rdi, [rsp + 816]
	push 16
	pop rsi
	mov qword ptr [rsp], r8
	call compute_fnv1a_checksum
	lea rdi, [rsp + 64]
	mov r15d, eax
	call is_tracked_personal_vehicle
	mov r8, qword ptr [rsp]
	mov r9d, dword ptr [rbx + 8]
	mov ecx, eax
	xor r12d, r12d
.L87192:
	cmp r9, r12
	je .L871a3
	cmp dword ptr [rbx + 8*r12 + 16], r15d
	je .L871b5
	inc r12
	jmp .L87192
.L871a3:
	test ecx, ecx
	je .L872e7
	mov esi, 2147483648
	jmp .L87384
.L871b5:
	mov r15d, dword ptr [rbx + 8*r12 + 16]
	mov esi, dword ptr [rbx + 8*r12 + 20]
	mov edx, r12d
	jmp .L87387
.L871c7:
	movzx eax, byte ptr [r13]
	vcvtsi2ss xmm0, xmm15, eax
	vucomiss xmm0, xmm1
	ja .L887a4
	vmovss xmm0, dword ptr [rip + int_240138]
	vucomiss xmm0, dword ptr [rbx + 104]
	ja .L887a4
	mov rdi, rbx
	xor esi, esi
	vmovaps xmmword ptr [rsp + 240], xmm1
	call get_vehicle_seat_occupant
	mov edi, eax
	call get_ped_by_pool_index
	lea rdi, [rsp + 448]
	mov r12, rax
	call get_entity_from_handle
	vmovaps xmm1, xmmword ptr [rsp + 240]
	cmp r12, rax
	je .L86e84
	jmp .L887a4
.L8722e:
	vucomiss xmm3, xmm2
	jbe .L874c1
	mov rax, r15
	vmovd xmm3, r15d
	vbroadcastss xmm6, dword ptr [rip + int_2402b4]
	vmovss xmm9, dword ptr [rip + int_23fd10]
	shr rax, 32
	vmovd xmm4, eax
	xor eax, eax
	vmulss xmm4, xmm1, xmm4
	vfmadd231ss xmm4, xmm0, xmm3
	vfmadd231ss xmm4, xmm5, dword ptr [rbx + 88]
	vmovss xmm3, dword ptr [rip + int_2402e4]
	vbroadcastss xmm5, dword ptr [rip + int_23fc94]
	vcmpltss xmm3, xmm3, xmm4
	vcmpltss xmm4, xmm9, xmm4
	vblendvps xmm3, xmm6, xmm5, xmm3
	vbroadcastss xmm6, dword ptr [rip + int_240500]
	vblendvps xmm3, xmm3, xmm6, xmm4
.L8729a:
	cmp rax, 3
	je .L874f1
	vmulss xmm4, xmm3, dword ptr [rbx + 4*rax + 80]
	vfmadd213ss xmm4, xmm7, dword ptr [rsp + 4*rax + 160]
	vmovss dword ptr [rsp + 4*rax + 160], xmm4
	inc rax
	jmp .L8729a
.L872c2:
	vmovss xmm7, dword ptr [rip + int_23fc90]
	vmovaps xmm6, xmmword ptr [rsp + 240]
	and eax, 1
	sete dl
	jmp .L877f4
.L872de:
	mov al, 1
	xor edx, edx
	jmp .L877f4
.L872e7:
	mov eax, 2026
	mov edi, r15d
	mov qword ptr [rsp + 240], r9
	mov dword ptr [rsp + 112], ecx
	sub eax, r8d
	mov dword ptr [rsp + 232], eax
	call mix_hash_bits
	mov edx, dword ptr [rsp + 232]
	mov r9, qword ptr [rsp + 240]
	mov r8, qword ptr [rsp]
	mov ecx, eax
	mov eax, edx
	sar eax, 31
	andn eax, eax, edx
	cmp eax, 18
	push 18
	pop rdx
	cmovl edx, eax
	cmp r8d, 1901
	push 8
	pop rdi
	cmovge edi, edx
	mov esi, 12000
	mov eax, ecx
	xor edx, edx
	div esi
	mov eax, ecx
	mov esi, edx
	xor edx, edx
	shr eax, 16
	add esi, 4000
	imul esi, edi
	mov di, 4000
	div di
	mov eax, ecx
	mov ecx, dword ptr [rsp + 112]
	movzx edi, dx
	xor edx, edx
	add edi, esi
	mov esi, 1000
	div esi
	imul eax, edi, 1000
	lea esi, [rax + rdx + 150000]
.L87384:
	mov edx, r9d
.L87387:
	cmp r9, r12
	sete dil
	test esi, esi
	setns al
	and al, cl
	mov ecx, 2147483648
	cmove ecx, esi
	cmp edx, 500
	setne sil
	test dil, sil
	je .L873b8
	lea edx, [r9 + 1]
	mov rsi, r9
	mov dword ptr [rbx + 8], edx
	jmp .L873d2
.L873b8:
	cmp edx, 500
	mov esi, 499
	cmovne esi, edx
	jmp .L873d2
.L873c8:
	mov rdx, qword ptr [rbx + 8*rsi + 16]
	mov qword ptr [rbx + 8*rsi + 24], rdx
.L873d2:
	mov dword ptr [rbx + 8*rsi + 16], r15d
	mov dword ptr [rbx + 8*rsi + 20], ecx
	sub rsi, 1
	jae .L873c8
	cmp r9, r12
	mov edi, 1000
	sete cl
	xor edx, edx
	or cl, al
	movzx eax, cl
	or dword ptr [rip + vehicles_int_2ff908], eax
	mov rax, qword ptr [rip + vehicle_file_data]
	mov esi, dword ptr [rax + 16]
	mov eax, dword ptr [rax + 20]
	mov ecx, eax
	and eax, 2147483640
	div edi
	mov edx, r8d
	shr ecx, 31
	lea rdi, [rip + aOdometerCarXYe]
	mov r8d, eax
	xor eax, eax
	call write_log_line
.L87426:
	mov eax, dword ptr [rip + menu_frame_counter]
	xor edx, edx
	push 30
	pop rcx
	div ecx
	mov rsi, qword ptr [rip + vehicle_file_data]
	mov r12, qword ptr [rsp + 32]
	cmp edx, 11
	jne .L87470
	cmp dword ptr [rsi + 20], 0
	js .L87470
	lea rdi, [rsp + 64]
	call is_tracked_personal_vehicle
	mov rsi, qword ptr [rip + vehicle_file_data]
	test eax, eax
	je .L87470
	mov dword ptr [rsi + 20], 2147483648
	mov dword ptr [rip + vehicles_int_2ff908], 1
.L87470:
	vmovss xmm0, dword ptr [rip + vehicle_saved_float_value]
	vucomiss xmm0, dword ptr [rip + int_23fd10]
	jae .L87487
	mov ecx, dword ptr [rsi + 20]
	jmp .L874af
.L87487:
	vcvttps2dq xmm1, xmm0
	vcvttss2si ecx, xmm0
	add ecx, dword ptr [rsi + 20]
	vcvtdq2ps xmm1, xmm1
	mov dword ptr [rsi + 20], ecx
	mov dword ptr [rip + vehicles_int_2ff908], 1
	vsubss xmm0, xmm0, xmm1
	vmovss dword ptr [rip + vehicle_saved_float_value], xmm0
.L874af:
	mov rbx, qword ptr [rip + vehicle_paint_data_pointer]
	and ecx, 2147483647
	jmp .L86225
.L874c1:
	vmovss xmm3, dword ptr [rip + int_2407e8]
	xor eax, eax
.L874cb:
	cmp rax, 2
	je .L874f1
	vmovss xmm4, dword ptr [rsp + 4*rax + 160]
	vmulss xmm5, xmm4, xmm3
	vfmadd213ss xmm5, xmm7, xmm4
	vmovss dword ptr [rsp + 4*rax + 160], xmm5
	inc rax
	jmp .L874cb
.L874f1:
	vmulss xmm3, xmm8, dword ptr [rip + int_240a0c]
	cmp dword ptr [rip + vehicles_int_2ffad8], 0
	vfmadd213ss xmm3, xmm7, dword ptr [rsp + 168]
	vmovss dword ptr [rsp + 168], xmm3
	je .L87544
	vxorps xmm4, xmm4, xmm4
	vucomiss xmm8, xmm4
	jne .L87544
	jp .L87544
	vmovss xmm4, dword ptr [rip + int_23fc0c]
	vmovss xmm5, dword ptr [rip + int_23fd10]
	vaddss xmm2, xmm7, xmm7
	vsubss xmm4, xmm4, xmm3
	vminss xmm2, xmm5, xmm2
	vfmadd231ss xmm3, xmm4, xmm2
	jmp .L87576
.L87544:
	vxorps xmm4, xmm4, xmm4
	vucomiss xmm8, xmm4
	jne .L8757f
	jp .L8757f
	vcmpneqss xmm2, xmm2, xmm4
	vbroadcastss xmm4, dword ptr [rip + int_24022c]
	vbroadcastss xmm5, dword ptr [rip + int_23fc18]
	vblendvps xmm2, xmm5, xmm4, xmm2
	vmulss xmm2, xmm2, xmm3
	vfmadd231ss xmm3, xmm7, xmm2
.L87576:
	vmovss dword ptr [rsp + 168], xmm3
.L8757f:
	vmulss xmm1, xmm1, xmm1
	vfmadd231ss xmm1, xmm0, xmm0
	vsqrtss xmm2, xmm1, xmm1
	vmovsd xmm1, qword ptr [rsp + 160]
	vucomiss xmm2, dword ptr [rip + int_240764]
	jbe .L875e6
	vbroadcastss xmm2, xmm2
	vmulss xmm4, xmm7, dword ptr [rip + int_23fd78]
	vmovss xmm5, dword ptr [rip + int_23fd10]
	vdivps xmm0, xmm0, xmm2
	vminss xmm4, xmm5, xmm4
	vmulps xmm2, xmm0, xmm1
	vmovshdup xmm2, xmm2
	vfmadd231ss xmm2, xmm1, xmm0
	vbroadcastss xmm2, xmm2
	vfnmadd213ps xmm2, xmm0, xmm1
	vbroadcastss xmm0, xmm4
	vfnmadd231ps xmm1, xmm2, xmm0
	vmovlps qword ptr [rsp + 160], xmm1
.L875e6:
	vmulps xmm0, xmm1, xmm1
	vmovshdup xmm0, xmm0
	vfmadd231ss xmm0, xmm1, xmm1
	vfmadd213ss xmm3, xmm3, xmm0
	vsqrtss xmm2, xmm3, xmm3
	vcvtsi2ss xmm0, xmm15, dword ptr [rip + int_2cb888]
	vdivss xmm3, xmm0, dword ptr [rip + int_2404e4]
	vucomiss xmm2, xmm3
	jbe .L8763f
	vucomiss xmm2, dword ptr [rip + int_2403c8]
	jbe .L8763f
	vdivss xmm0, xmm3, xmm2
	xor eax, eax
.L87622:
	cmp rax, 3
	je .L8763f
	vmulss xmm1, xmm0, dword ptr [rsp + 4*rax + 160]
	vmovss dword ptr [rsp + 4*rax + 160], xmm1
	inc rax
	jmp .L87622
.L8763f:
	and dword ptr [rsp + 172], 0
	lea r14, [rsp + 816]
	vmovss dword ptr [rsp + 96], xmm3
	vmovss dword ptr [rsp + 32], xmm2
	vmovaps xmm0, xmmword ptr [rsp + 160]
	mov r13, qword ptr [rsp + 168]
	vmovaps xmmword ptr [r14 + 16], xmm0
	push 4
	pop r15
	lea r12, [rsp + 560]
	mov edi, NATIVE_SET_ENTITY_VELOCITY
	mov rsi, r14
	mov edx, r15d
	mov rcx, r12
	call call_native_guarded
	vmovss xmm3, dword ptr [rbx + 88]
	vmovss xmm0, dword ptr [rip + int_23fc9c]
	vmovss xmm4, dword ptr [rbx + 72]
	vmovss xmm2, dword ptr [rip + int_24091c]
	vmovss xmm5, dword ptr [rsp + 272]
	vmovss xmm1, dword ptr [rip + int_2407dc]
	mov edi, NATIVE_SET_ENTITY_ANGULAR_VELOCITY
	mov rsi, r14
	mov edx, r15d
	mov rcx, r12
	vfmsub132ss xmm0, xmm3, dword ptr [rsp + 48]
	vfmadd213ss xmm2, xmm5, xmm4
	vmovss dword ptr [rsp], xmm3
	vmovss dword ptr [rsp + 144], xmm4
	vmulss xmm0, xmm0, xmm1
	vmulss xmm1, xmm2, xmm1
	vmulss xmm2, xmm5, dword ptr [rip + int_23ffe8]
	vmovsd xmm5, qword ptr [rbx + 64]
	vmulss xmm3, xmm3, xmm1
	vbroadcastss xmm1, xmm1
	vfmadd231ss xmm3, xmm4, xmm0
	vmovsd xmm4, qword ptr [rbx + 80]
	vbroadcastss xmm0, xmm0
	vaddss xmm2, xmm3, xmm2
	vmulps xmm1, xmm4, xmm1
	vfmadd213ps xmm0, xmm5, xmm1
	vmovlps qword ptr [r14 + 16], xmm0
	vmovss dword ptr [r14 + 24], xmm2
	and dword ptr [r14 + 28], 0
	call call_native_guarded
	vmovss xmm4, dword ptr [rsp + 272]
	vmovaps xmm3, xmmword ptr [rsp + 48]
	mov eax, dword ptr [rip + menu_frame_counter]
	sub eax, dword ptr [rip + vehicle_flight_started_at]
	cmp eax, 30
	jb .L887cc
	vmovss xmm2, dword ptr [rip + int_240a00]
	mov eax, dword ptr [rip + menu_frame_counter]
	vmovd xmm0, r13d
	mov r14, qword ptr [rsp + 128]
	lea rdi, [rip + aVflyAirSpeedDC]
	vmulss xmm1, xmm2, dword ptr [rsp + 32]
	and r14d, 3840
	mov dword ptr [rip + vehicle_flight_started_at], eax
	xor eax, eax
	vmulss xmm0, xmm0, xmm2
	vmulss xmm4, xmm4, xmm2
	vcvttss2si esi, xmm1
	vmulss xmm1, xmm2, dword ptr [rsp + 96]
	vcvttss2si r8d, xmm0
	vmulss xmm0, xmm2, dword ptr [rsp]
	vcvttss2si r11d, xmm4
	vcvttss2si edx, xmm1
	vmulss xmm1, xmm2, dword ptr [rsp + 16]
	vcvttss2si r9d, xmm0
	vmovss xmm0, dword ptr [rsp + 144]
	vmulss xmm0, xmm0, dword ptr [rip + int_24057c]
	vcvttss2si ecx, xmm1
	vmulss xmm1, xmm3, xmm2
	vcvttss2si r10d, xmm0
	vcvttss2si ebx, xmm1
	push r14
	push rbx
	push r11
	push r10
	call write_log_line
	add rsp, 32
	jmp .L887cc
.L877f2:
	xor eax, eax
.L877f4:
	or r12b, al
	cmp dword ptr [rip + vehicle_drive_time_mode], 0
	jne .L878c1
	cmp byte ptr [rsp + 48], 0
	je .L8784d
	mov dword ptr [rsp + 12], edx
	mov dword ptr [rip + vehicle_drive_time_mode], 2
	vxorps xmm0, xmm0, xmm0
	lea rsi, [rip + aPulled]
	vmovss xmm1, dword ptr [rsp]
	and qword ptr [rip + vehicle_flight_timer], 0
	vmaxss xmm0, xmm1, xmm0
	vaddss xmm0, xmm0, dword ptr [rip + int_240a64]
	vmovss dword ptr [rsp], xmm0
	vmovss dword ptr [rsp + 168], xmm0
	jmp .L87882
.L8784d:
	vmovss xmm0, dword ptr [rip + int_23ff68]
	vucomiss xmm0, xmm7
	seta al
	or al, r12b
	jne .L887a4
	mov dword ptr [rsp + 12], edx
	mov dword ptr [rip + vehicle_drive_time_mode], 2
	lea rsi, [rip + vehicles_data_251127]
	and qword ptr [rip + vehicle_flight_timer], 0
.L87882:
	vmovss xmm1, dword ptr [rip + int_240a00]
	lea rdi, [rip + aPlaneUpSDCmSHD]
	xor eax, eax
	vmovss dword ptr [rsp + 96], xmm7
	vmulss xmm0, xmm6, xmm1
	vmulss xmm1, xmm7, xmm1
	vcvttss2si edx, xmm0
	vcvttss2si ecx, xmm1
	call write_log_line
	vmovss xmm7, dword ptr [rsp + 96]
	vmovaps xmm6, xmmword ptr [rsp + 240]
	mov edx, dword ptr [rsp + 12]
.L878c1:
	movzx eax, byte ptr [r13]
	vmovss xmm5, dword ptr [rsp + 16]
	vxorps xmm1, xmm1, xmm1
	vcvtsi2ss xmm2, xmm15, eax
	vmulss xmm0, xmm2, dword ptr [rip + int_240778]
	vucomiss xmm0, xmm6
	jbe .L87922
	vmovss xmm3, dword ptr [rip + int_23ff68]
	vucomiss xmm3, xmm7
	ja .L8791a
	vbroadcastss xmm3, dword ptr [rip + int_240984]
	vmovss xmm4, dword ptr [rip + int_2401d4]
	vandps xmm3, xmm6, xmm3
	vucomiss xmm4, xmm3
	jbe .L87922
	vmovss xmm3, dword ptr [rsp]
	vucomiss xmm3, dword ptr [rip + int_23fd6c]
	jbe .L87922
.L8791a:
	vaddss xmm1, xmm5, dword ptr [rip + vehicles_data_2ffac8]
.L87922:
	vmovss dword ptr [rip + vehicles_data_2ffac8], xmm1
	vmovss xmm3, dword ptr [rip + vehicle_flight_timer]
	vucomiss xmm3, dword ptr [rip + int_240138]
	seta al
	and al, r12b
	cmp al, 1
	jne .L8796a
	cmp byte ptr [rsp + 264], 3
	mov ecx, dword ptr [rsp + 48]
	setb al
	or al, dl
	and cl, al
	cmp cl, 1
	jne .L87afa
	vucomiss xmm2, xmm6
	ja .L87afa
.L8796a:
	vucomiss xmm1, dword ptr [rip + int_23ff68]
	ja .L87afa
	mov al, byte ptr [rip + vehicles_data_2ffae5]
	vmovss dword ptr [rsp + 412], xmm3
	vmovss dword ptr [rsp + 96], xmm7
	mov dword ptr [rsp + 12], r15d
	mov r12, rbx
	add r12, 96
	mov byte ptr [rsp + 416], al
	mov al, byte ptr [rip + vehicle_trigger_raw_values]
	mov byte ptr [rsp + 384], al
	mov r15d, dword ptr [rip + pressed_pad_buttons]
	mov eax, dword ptr [rip + pressed_pad_buttons]
	mov dword ptr [rsp + 124], eax
	mov eax, dword ptr [rip + pressed_pad_buttons]
	vmovss xmm6, dword ptr [rsp + 232]
	vmovss xmm4, dword ptr [rsp + 112]
	vmovss xmm2, dword ptr [rsp]
	and dword ptr [r14 + 1080], 0
	vmovss xmm3, dword ptr [rbx + 80]
	mov dword ptr [rsp + 432], eax
	vmulss xmm1, xmm6, xmm6
	vmovaps xmmword ptr [rsp + 496], xmm3
	vfmadd231ss xmm1, xmm4, xmm4
	vfmadd231ss xmm1, xmm2, xmm2
	vsqrtss xmm1, xmm1, xmm1
	vmovss dword ptr [rsp + 300], xmm1
	vmovss xmm1, dword ptr [rbx + 72]
	vmovaps xmmword ptr [rsp + 544], xmm1
	vmovss xmm1, dword ptr [rbx + 84]
	vmovaps xmmword ptr [rsp + 512], xmm1
	vmulss xmm1, xmm6, xmm1
	vfmadd231ss xmm1, xmm3, xmm4
	vmovss xmm3, dword ptr [rbx + 88]
	vfmadd231ss xmm1, xmm2, xmm3
	vxorps xmm2, xmm2, xmm2
	vmovss dword ptr [rsp + 112], xmm3
	vdivss xmm0, xmm1, xmm0
	vmovss dword ptr [rsp + 232], xmm1
	vcmpltss xmm1, xmm2, xmm1
	vandps xmm2, xmm1, xmm0
	vmovss xmm1, dword ptr [rip + int_23fd10]
	vmulss xmm0, xmm2, xmm2
	vmovaps xmmword ptr [rsp + 528], xmm2
	vcmpless xmm3, xmm1, xmm2
	vbroadcastss xmm2, dword ptr [rip + int_23fd10]
	vblendvps xmm0, xmm0, xmm2, xmm3
	vmovss xmm2, dword ptr [rbx + 104]
	vmovaps xmmword ptr [rsp + 48], xmm0
	vmulss xmm0, xmm0, dword ptr [rip + int_2405d4]
	vmovss dword ptr [rsp + 304], xmm2
	vmulss xmm0, xmm5, xmm0
	call clamp_symmetric
	vmovss xmm5, dword ptr [rsp + 300]
	mov cl, byte ptr [r13 + 1]
	mov al, byte ptr [r13 + 2]
	vxorps xmm6, xmm6, xmm6
	xor edx, edx
.L87ac4:
	cmp rdx, 3
	je .L87b69
	vmovss xmm1, dword ptr [rsp + 4*rdx + 160]
	vmovss xmm2, dword ptr [rbx + 4*rdx + 80]
	vfmsub132ss xmm2, xmm1, xmm5
	vfmadd213ss xmm2, xmm0, xmm1
	vmovss dword ptr [rsp + 4*rdx + 160], xmm2
	vfmadd231ss xmm6, xmm2, xmm2
	inc rdx
	jmp .L87ac4
.L87afa:
	vmovss xmm1, dword ptr [rip + int_240a00]
	lea rax, [rip + vehicles_data_24da29]
	lea rcx, [rip + vehicles_data_254ace]
	test r12b, r12b
	lea rsi, [rip + vehicles_data_25019a]
	lea rdi, [rip + aPlaneDownSDCmS]
	vmulss xmm2, xmm1, dword ptr [rsp]
	cmovne rcx, rax
	test dl, dl
	cmovne rsi, rcx
	xor eax, eax
	xor ebx, ebx
	vmulss xmm0, xmm6, xmm1
	vmulss xmm1, xmm7, xmm1
	vcvttss2si edx, xmm0
	vcvttss2si ecx, xmm2
	vcvttss2si r8d, xmm1
	call write_log_line
	mov dword ptr [rip + vehicle_drive_time_mode], ebx
	lea rdi, [rsp + 64]
	and dword ptr [rip + vehicle_flight_timer], 0
	call apply_native_to_entity
	jmp .L887a4
.L87b69:
	movzx edx, byte ptr [rsp + 416]
	vmovss xmm1, dword ptr [rip + int_240660]
	vmovss xmm2, dword ptr [rsp + 232]
	movzx ecx, cl
	vmovss xmm3, dword ptr [rip + int_240034]
	and r15d, 2
	movzx eax, al
	vcvtsi2ss xmm0, xmm15, edx
	movzx edx, byte ptr [rsp + 384]
	vdivss xmm4, xmm0, xmm1
	vcvtsi2ss xmm0, xmm15, edx
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x59,0xa9,0x1d,0x2f,0x86,0x1b,0x00
.else
	.byte 0xc4,0xe2,0x59,0xa9,0x1d,0x74,0x89,0x1b,0x00
.endif
	vdivss xmm1, xmm0, xmm1
	vcvtsi2ss xmm0, xmm15, ecx
	vmulss xmm1, xmm1, dword ptr [rip + int_240670]
	vdivss xmm0, xmm2, xmm0
	vmovss dword ptr [rsp + 384], xmm4
	vcvtsi2ss xmm4, xmm15, r15d
	vcvtsi2ss xmm2, xmm15, eax
	xor eax, eax
	vaddss xmm3, xmm3, xmm4
	vmulss xmm4, xmm0, xmm0
	vfnmadd213ss xmm4, xmm0, xmm3
	vmovss xmm0, dword ptr [rsp + 112]
	vmovss xmm3, dword ptr [rip + int_2403c8]
	vmulss xmm0, xmm0, dword ptr [rip + vehicles_int_23fc28]
	vmulss xmm0, xmm0, dword ptr [rsp + 48]
	vcmpltss xmm3, xmm3, xmm6
	vfmsub231ss xmm0, xmm2, xmm4
	vbroadcastss xmm4, dword ptr [rip + int_23fd10]
	vsqrtss xmm2, xmm6, xmm6
	vmovss xmm6, dword ptr [rip + int_23fd10]
	vdivss xmm2, xmm5, xmm2
	vblendvps xmm2, xmm4, xmm2, xmm3
	vdivss xmm3, xmm5, dword ptr [rip + int_24076c]
	vdivss xmm4, xmm6, xmm5
	vcmpltss xmm5, xmm5, dword ptr [rip + int_24014c]
	vblendvps xmm3, xmm4, xmm3, xmm5
	vmovss xmm4, dword ptr [rsp + 96]
	vmulss xmm1, xmm1, xmm3
	vmovss xmm3, dword ptr [rsp + 16]
	vfnmadd213ss xmm1, xmm3, xmm6
	vmulss xmm1, xmm1, xmm2
.L87c5f:
	cmp rax, 3
	je .L87c87
	vmulss xmm2, xmm0, dword ptr [rbx + 4*rax + 80]
	vmulss xmm2, xmm3, xmm2
	vfmadd231ss xmm2, xmm1, dword ptr [rsp + 4*rax + 160]
	vmovss dword ptr [rsp + 4*rax + 160], xmm2
	inc rax
	jmp .L87c5f
.L87c87:
	mov r13d, dword ptr [rsp + 432]
	shl r13d, 20
	sar r13d, 31
	bt dword ptr [rsp + 124], 10
	adc r13d, 0
	cmp byte ptr [rsp + 264], 3
	push 2
	pop rax
	sbb eax, 0
	cmp dword ptr [rsp + 12], eax
	je .L87cbd
	vmovss xmm4, dword ptr [rip + int_23fc90]
.L87cbd:
	vmovaps xmm0, xmmword ptr [rsp + 512]
	vmovaps xmm1, xmmword ptr [rsp + 496]
	test r15d, r15d
	vmovaps xmmword ptr [rsp + 416], xmm4
	sete r15b
	vmulss xmm0, xmm0, xmm0
	vfmadd231ss xmm0, xmm1, xmm1
	vmovss xmm1, dword ptr [rsp + 304]
	vsqrtss xmm0, xmm0, xmm0
	vmovaps xmmword ptr [rsp + 432], xmm0
	vbroadcastss xmm0, dword ptr [rip + int_2402b4]
	vxorps xmm0, xmm0, xmmword ptr [rsp + 544]
	call atan2_approx
	vmovaps xmm8, xmm0
	vmovaps xmm1, xmmword ptr [rsp + 128]
	vbroadcastss xmm0, dword ptr [rip + int_2402b4]
	vmovss xmm2, dword ptr [rip + int_23fd10]
	vmovss xmm5, dword ptr [rsp + 16]
	vsubss xmm10, xmm2, dword ptr [rsp + 48]
	vmulss xmm3, xmm10, dword ptr [rip + vehicles_int_240928]
	vfmadd213ss xmm3, xmm5, dword ptr [rsp + 168]
	vxorps xmm0, xmm1, xmm0
	vmaxss xmm0, xmm0, xmm1
	vsubss xmm9, xmm2, xmm0
	vmovss xmm0, dword ptr [rip + int_240764]
	vucomiss xmm0, xmm1
	vmovss xmm0, dword ptr [rip + int_23fd1c]
	vmovss dword ptr [rsp + 124], xmm3
	vmovss dword ptr [rsp + 168], xmm3
	seta al
	test al, r15b
	je .L87ede
	vucomiss xmm1, dword ptr [rip + int_2407e4]
	vmovss xmm6, dword ptr [rsp + 112]
	mov r15d, dword ptr [rsp + 12]
	jbe .L87ee9
	vbroadcastss xmm1, dword ptr [rip + int_240984]
	vmovss xmm2, dword ptr [rip + int_240138]
	vandps xmm1, xmm8, xmm1
	vucomiss xmm2, xmm1
	jbe .L87ee9
	vmovss xmm1, dword ptr [rip + int_2407e0]
	vucomiss xmm1, xmm6
	jbe .L87ee9
	vucomiss xmm6, dword ptr [rip + int_24022c]
	jbe .L87ee9
	vmovss xmm1, dword ptr [rip + int_23ff68]
	vmovss xmm4, dword ptr [rip + int_23ff7c]
	vmovss xmm7, dword ptr [rsp + 384]
	vbroadcastss xmm2, dword ptr [rip + int_23fc90]
	vmovss xmm3, dword ptr [rip + int_2400c8]
	vcmpltss xmm1, xmm1, dword ptr [rsp + 412]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x41,0xa9,0x25,0xef,0x7f,0x1b,0x00
.else
	.byte 0xc4,0xe2,0x41,0xa9,0x25,0x34,0x83,0x1b,0x00
.endif
	vblendvps xmm2, xmm2, xmmword ptr [rsp + 416], xmm1
	vsubss xmm1, xmm3, xmm2
	vucomiss xmm4, xmm2
	ja .L87e41
	vucomiss xmm1, dword ptr [rsp]
	jbe .L87ee9
.L87e41:
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x69,0xb9,0x1d,0xe2,0x83,0x1b,0x00
.else
	.byte 0xc4,0xe2,0x69,0xb9,0x1d,0x27,0x87,0x1b,0x00
.endif
	vmovss xmm4, dword ptr [rsp]
	vmovaps xmmword ptr [rsp + 384], xmm8
	vmovss dword ptr [rsp + 416], xmm9
	vmovss dword ptr [rsp + 300], xmm10
	vcmpltss xmm2, xmm4, xmm1
	vminss xmm0, xmm3, xmm4
	vblendvps xmm0, xmm0, xmm1, xmm2
	vmovss xmm1, dword ptr [rip + int_23fd10]
	vsubss xmm0, xmm0, xmm4
	vmovss dword ptr [rsp + 124], xmm0
	vmulss xmm0, xmm5, dword ptr [rip + int_23fe10]
	call clamp_symmetric
	vmovss xmm1, dword ptr [rsp + 124]
	vmovss xmm10, dword ptr [rsp + 300]
	vmovss xmm9, dword ptr [rsp + 416]
	vmovaps xmm8, xmmword ptr [rsp + 384]
	vmovss xmm6, dword ptr [rsp + 112]
	vfmadd213ss xmm0, xmm1, dword ptr [rsp]
	vmovss dword ptr [rsp + 124], xmm0
	vmovss dword ptr [rsp + 168], xmm0
	vmovss xmm0, dword ptr [rip + int_23fd78]
	jmp .L87ee9
.L87ede:
	vmovss xmm6, dword ptr [rsp + 112]
	mov r15d, dword ptr [rsp + 12]
.L87ee9:
	vmovss xmm4, dword ptr [rip + int_2407e0]
	vmulss xmm2, xmm10, dword ptr [rip + int_23fd78]
	vaddss xmm3, xmm6, dword ptr [rip + int_24099c]
	vmulss xmm1, xmm9, xmm0
	vucomiss xmm4, dword ptr [rsp + 432]
	ja .L87f2e
	vmovss xmm0, dword ptr [rip + int_24099c]
	vucomiss xmm0, xmm9
	jbe .L87f3e
	vxorps xmm0, xmm0, xmm0
	vucomiss xmm0, dword ptr [rsp + 304]
	jbe .L87f3e
.L87f2e:
	vmovaps xmm0, xmmword ptr [rsp + 32]
	vmulss xmm0, xmm0, dword ptr [rip + int_23fd78]
	jmp .L87f92
.L87f3e:
	vmovaps xmm0, xmmword ptr [rsp + 32]
	vmovss dword ptr [rsp + 32], xmm1
	vmovss xmm1, dword ptr [rip + int_2407dc]
	vmovss dword ptr [rsp + 12], xmm2
	vmovss dword ptr [rsp + 384], xmm3
.if GAME_VERSION == 1002
	.byte 0xc4,0x62,0x79,0xbb,0x05,0xf2,0x80,0x1b,0x00
.else
	.byte 0xc4,0x62,0x79,0xbb,0x05,0x37,0x84,0x1b,0x00
.endif
	vmulss xmm0, xmm8, dword ptr [rip + int_2405d4]
	call clamp_symmetric
	vmovss xmm3, dword ptr [rsp + 384]
	vmovss xmm2, dword ptr [rsp + 12]
	vmovss xmm1, dword ptr [rsp + 32]
	vmovss xmm6, dword ptr [rsp + 112]
.L87f92:
	vmovss dword ptr [rsp], xmm0
	vmulss xmm0, xmm6, xmm1
	vmovss xmm1, dword ptr [rip + int_23fd10]
	vmovaps xmmword ptr [rsp + 32], xmm0
	vmulss xmm0, xmm2, xmm3
	vmovss dword ptr [rsp + 12], xmm0
	vmovaps xmm0, xmmword ptr [rsp + 528]
	vmulss xmm0, xmm0, dword ptr [rip + int_240138]
	call clamp_symmetric
	vmovss xmm2, dword ptr [rsp + 112]
	vmovaps xmm4, xmmword ptr [rsp + 528]
	vmovss xmm5, dword ptr [rip + int_23fd10]
	vmovss xmm1, dword ptr [rip + int_24099c]
	vaddss xmm3, xmm2, dword ptr [rip + int_23fd90]
	vaddss xmm2, xmm4, dword ptr [rip + int_23ffc8]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x79,0xa9,0x0d,0xdf,0x87,0x1b,0x00
.else
	.byte 0xc4,0xe2,0x79,0xa9,0x0d,0x20,0x8b,0x1b,0x00
.endif
	vmovaps xmm0, xmmword ptr [rsp + 128]
	vmulss xmm0, xmm0, dword ptr [rip + int_240840]
	vcmpltss xmm4, xmm5, xmm4
	vandps xmm2, xmm4, xmm2
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x61,0x99,0x15,0xa4,0x80,0x1b,0x00
.else
	.byte 0xc4,0xe2,0x61,0x99,0x15,0xe9,0x83,0x1b,0x00
.endif
	vxorps xmm3, xmm3, xmm3
	vmulss xmm0, xmm0, xmm1
	vucomiss xmm2, xmm3
	jbe .L8806c
	vmovss xmm4, dword ptr [rsp + 304]
	vmovaps xmm6, xmmword ptr [rsp + 240]
	vmovss xmm7, dword ptr [rsp + 96]
	vucomiss xmm4, xmm3
	jbe .L8807b
	vmovaps xmm8, xmmword ptr [rsp + 32]
	vmovss xmm9, dword ptr [rsp]
	vucomiss xmm0, xmm3
	jbe .L88086
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x69,0xb9,0x05,0x12,0x7f,0x1b,0x00
.else
	.byte 0xc4,0xe2,0x69,0xb9,0x05,0x57,0x82,0x1b,0x00
.endif
	jmp .L88086
.L8806c:
	vmovaps xmm6, xmmword ptr [rsp + 240]
	vmovss xmm7, dword ptr [rsp + 96]
.L8807b:
	vmovaps xmm8, xmmword ptr [rsp + 32]
	vmovss xmm9, dword ptr [rsp]
.L88086:
	vmovss xmm3, dword ptr [rsp + 12]
	vcvtsi2ss xmm2, xmm15, r13d
	vfnmsub132ss xmm8, xmm3, dword ptr [rsp + 48]
	push 24
	pop rax
	vmovss xmm3, dword ptr [rip + int_23ff64]
.L880a3:
	cmp rax, 27
	je .L880d6
	vmulss xmm4, xmm9, dword ptr [rbx + 4*rax - 16]
	vmulss xmm5, xmm3, dword ptr [rbx + 4*rax]
	vmulss xmm4, xmm1, xmm4
	vfmadd231ss xmm4, xmm0, dword ptr [rbx + 4*rax - 32]
	vmulss xmm5, xmm5, xmm2
	vfmadd213ss xmm5, xmm1, xmm4
	vmovss dword ptr [rsp + 4*rax + 256], xmm5
	inc rax
	jmp .L880a3
.L880d6:
	vmovaps xmm3, xmmword ptr [rsp + 432]
	vucomiss xmm3, dword ptr [rip + int_2403e8]
	jbe .L8812f
	vmovaps xmm0, xmmword ptr [rsp + 496]
	vmovaps xmm2, xmmword ptr [rsp + 512]
	vmovsd xmm1, qword ptr [rsp + 352]
	vxorps xmm0, xmm0, xmmword ptr [rsp + 272]
	vinsertps xmm0, xmm2, xmm0, 16
	vbroadcastss xmm2, xmm3
	vdivps xmm0, xmm0, xmm2
	vbroadcastss xmm2, xmm8
	vfmadd213ps xmm2, xmm0, xmm1
	vmovlps qword ptr [rsp + 352], xmm2
.L8812f:
	vmovss xmm0, dword ptr [rip + int_23fd18]
	vmovss xmm1, dword ptr [rsp + 232]
	vmovss xmm2, dword ptr [rip + int_23fe1c]
	xor eax, eax
	vmaxss xmm1, xmm1, xmm0
	vdivss xmm1, xmm2, xmm1
	vmovaps xmm2, xmmword ptr [rsp + 48]
	vaddss xmm1, xmm1, dword ptr [rip + int_23ff64]
	vmulss xmm1, xmm1, dword ptr [rsp + 544]
	vfmadd213ss xmm1, xmm2, dword ptr [rsp + 360]
	vmovss dword ptr [rsp + 32], xmm1
	vmovss dword ptr [rsp + 360], xmm1
	vmovss xmm1, dword ptr [rip + int_23fd10]
	vucomiss xmm1, xmm2
	vmulss xmm1, xmm6, xmm0
	vxorps xmm2, xmm2, xmm2
	vmulss xmm0, xmm7, xmm0
	vcmpltss xmm3, xmm6, xmm2
	seta al
	vandnps xmm1, xmm3, xmm1
	vcvttss2si ecx, xmm0
	mov dword ptr [rip + int_2ffaf0], eax
	vcvttss2si eax, xmm1
	mov dword ptr [rip + int_2ffae8], eax
	xor eax, eax
	vucomiss xmm2, xmm7
	cmova ecx, eax
	cmp r15d, 1
	sbb eax, eax
	or eax, ecx
	mov dword ptr [rip + int_2ffaec], eax
	movzx eax, byte ptr [rbx + 250]
	cmp eax, 2
	je .L881e2
	cmp eax, 7
	jne .L881f8
.L881e2:
	mov r15, qword ptr [rbx + 56]
	mov rdi, r15
	call is_valid_pointer
	test eax, eax
	je .L8821c
	mov r15, qword ptr [r15 + 8]
	jmp .L8821f
.L881f8:
	cmp byte ptr [rsp + 264], 2
	ja .L8858b
	mov rax, qword ptr [rsp + 144]
	cmp byte ptr [rax + 1032], 0
	js .L881e2
	jmp .L8858b
.L8821c:
	xor r15d, r15d
.L8821f:
	mov rdi, rbx
	mov esi, GAME_A6B27F0
	call find_entity_component_by_type
	mov rdi, r15
	mov r13, rax
	call is_valid_pointer
	test r13, r13
	mov qword ptr [rsp + 48], r13
	setne cl
	and cl, al
	cmp cl, 1
	jne .L8858b
	vmovss xmm1, dword ptr [rsp + 356]
	vmovss xmm0, dword ptr [rsp + 352]
	vmovss xmm3, dword ptr [rsp + 32]
	lea rdi, [rbx + 64]
	mov rsi, r12
	vmulss xmm2, xmm1, dword ptr [rbx + 68]
	vfmadd231ss xmm2, xmm0, dword ptr [rbx + 64]
	vfmadd231ss xmm2, xmm3, dword ptr [rbx + 72]
	vmovaps xmmword ptr [rsp + 96], xmm2
	vmulss xmm2, xmm1, dword ptr [rbx + 84]
	vmulss xmm1, xmm1, dword ptr [rbx + 100]
	vfmadd231ss xmm2, xmm0, dword ptr [rbx + 80]
	vfmadd231ss xmm1, xmm0, dword ptr [rbx + 96]
	vmovss xmm0, dword ptr [rbx + 104]
	vfmadd231ss xmm2, xmm3, dword ptr [rbx + 88]
	vmovss dword ptr [rsp], xmm0
	vfmadd231ss xmm1, xmm0, xmm3
	vmovaps xmmword ptr [rsp + 128], xmm2
	vmovaps xmmword ptr [rsp + 144], xmm1
	call get_pitch_angle
	lea rdi, [rbx + 80]
	mov rsi, r12
	vmovaps xmmword ptr [rsp + 32], xmm0
	call get_pitch_angle
	cmp byte ptr [rbx + 250], 7
	jne .L883ce
	mov edi, dword ptr [rbx + 156]
	mov eax, GAME_CODE_A6A320
	vmovss dword ptr [rsp], xmm0
	call rax
	mov rdi, rax
	mov r13, rax
	call is_valid_pointer
	vmovss xmm3, dword ptr [rsp + 16]
	test eax, eax
	je .L8858b
	vmovss xmm1, dword ptr [rsp + 164]
	vmovss xmm2, dword ptr [rsp + 160]
	vaddss xmm0, xmm3, dword ptr [r13 + 2432]
	vmovss xmm4, dword ptr [rbx + 104]
	vmulss xmm0, xmm0, dword ptr [rip + int_2407f0]
	vmovss dword ptr [rsp + 232], xmm1
	vmulss xmm1, xmm1, xmm1
	vmovss dword ptr [rsp + 112], xmm2
	vfmadd231ss xmm1, xmm2, xmm2
	vmovss xmm2, dword ptr [rsp + 124]
	vfmadd231ss xmm1, xmm2, xmm2
	vxorps xmm2, xmm2, xmm2
	vucomiss xmm4, xmm2
	vsqrtss xmm1, xmm1, xmm1
	vmulss xmm0, xmm0, xmm1
	jbe .L88455
	vbroadcastss xmm1, dword ptr [rip + int_240984]
	vmovss xmm2, dword ptr [rip + int_2405f4]
	vandps xmm1, xmm1, xmmword ptr [rsp + 128]
	vucomiss xmm2, xmm1
	jbe .L88455
	mov r13, qword ptr [rsp + 48]
	vmulss xmm1, xmm3, dword ptr [rip + int_23ff6c]
	vmovss xmm2, dword ptr [r13 + 8]
	vmulss xmm1, xmm1, xmm2
	vmulss xmm1, xmm1, dword ptr [r13 + 40]
	vmovss dword ptr [rsp + 264], xmm2
	vmulss xmm1, xmm1, dword ptr [rsp + 32]
	vmovss dword ptr [rsp + 240], xmm1
	jmp .L88476
.L883ce:
	vmovss xmm5, dword ptr [rsp + 16]
	vmovss xmm3, dword ptr [rip + int_2407e0]
	vmovss xmm9, dword ptr [rsp]
	vmovss xmm1, dword ptr [rip + int_23fd1c]
	vxorps xmm8, xmm8, xmm8
	vmulss xmm2, xmm5, dword ptr [rip + int_23fd18]
	vucomiss xmm9, xmm3
	vmulss xmm0, xmm2, xmm0
	ja .L88412
	vmovaps xmm4, xmmword ptr [rsp + 96]
	vmovaps xmm6, xmmword ptr [rsp + 32]
	vxorps xmm2, xmm2, xmm2
	jmp .L88434
.L88412:
	vmovaps xmm6, xmmword ptr [rsp + 32]
	vmovaps xmm4, xmmword ptr [rsp + 128]
	vmulss xmm2, xmm2, xmm6
	vfmsub213ss xmm4, xmm1, xmm2
	vmovaps xmm2, xmm4
	vmovaps xmm4, xmmword ptr [rsp + 96]
.L88434:
	vmovaps xmm7, xmmword ptr [rsp + 144]
	vfmadd213ss xmm4, xmm1, xmm0
	vmulss xmm0, xmm7, xmm1
	vcmpltss xmm1, xmm3, xmm9
	vandps xmm0, xmm1, xmm0
	jmp .L8851e
.L88455:
	mov r13, qword ptr [rsp + 48]
	vxorps xmm1, xmm1, xmm1
	vmovss dword ptr [rsp + 240], xmm1
	vmovss xmm1, dword ptr [r13 + 8]
	vmovss dword ptr [rsp + 264], xmm1
.L88476:
	vmovaps xmm1, xmmword ptr [rsp + 96]
	vmulss xmm1, xmm1, dword ptr [rip + int_240138]
	vmovss dword ptr [rsp + 48], xmm1
	vmovss xmm1, dword ptr [rip + int_23fd10]
	call clamp_symmetric
	vmulss xmm0, xmm0, dword ptr [rsp + 264]
	vmovss xmm1, dword ptr [rsp]
	vmovss xmm2, dword ptr [rsp + 112]
	vaddss xmm4, xmm1, dword ptr [rip + int_2407e8]
	vmulss xmm1, xmm0, dword ptr [r13 + 36]
	vmovss xmm0, dword ptr [rsp + 232]
	vmulss xmm0, xmm0, dword ptr [rbx + 84]
	vfmadd231ss xmm0, xmm2, dword ptr [rbx + 80]
	vmovss xmm2, dword ptr [rsp + 124]
	vfmadd231ss xmm0, xmm2, dword ptr [rbx + 88]
	vmovss xmm2, dword ptr [rip + int_23fd10]
	vucomiss xmm2, xmm0
	vcmpnless xmm0, xmm0, xmm2
	vandps xmm0, xmm0, xmmword ptr [rsp + 144]
	vmovaps xmm2, xmmword ptr [rsp + 128]
	jb .L88502
	vxorps xmm2, xmm2, xmm2
.L88502:
	vfnmadd213ss xmm4, xmm1, dword ptr [rsp + 48]
	vmovss xmm5, dword ptr [rsp + 16]
	vmovaps xmm6, xmmword ptr [rsp + 32]
	vmovss xmm8, dword ptr [rsp + 240]
.L8851e:
	vaddss xmm1, xmm8, xmm2
	vbroadcastss xmm2, dword ptr [rip + int_240984]
	vmovss xmm3, dword ptr [rip + vehicles_int_23fc2c]
	xor eax, eax
	vandps xmm2, xmm6, xmm2
	vcmpltss xmm2, xmm3, xmm2
	vandnps xmm2, xmm2, xmm4
.L88542:
	cmp rax, 3
	je .L8858b
	vmulss xmm4, xmm1, dword ptr [r12 + 4*rax - 16]
	vmulss xmm3, xmm2, dword ptr [r12 + 4*rax - 32]
	vmulss xmm4, xmm4, dword ptr [r15 + 68]
	vfmadd231ss xmm4, xmm3, dword ptr [r15 + 64]
	vmulss xmm3, xmm0, dword ptr [r12 + 4*rax]
	vfmadd132ss xmm3, xmm4, dword ptr [r15 + 72]
	vdivss xmm3, xmm3, xmm5
	vaddss xmm3, xmm3, dword ptr [r14 + 4*rax + 1024]
	vmovss dword ptr [r14 + 4*rax + 1024], xmm3
	inc rax
	jmp .L88542
.L8858b:
	lea r14, [rsp + 64]
	push 4
	pop r15
	lea rcx, [rsp + 160]
	mov edi, NATIVE_SET_ENTITY_VELOCITY
	mov rsi, r14
	mov edx, r15d
	xor r8d, r8d
	xor r9d, r9d
	call call_native_with_position
	lea rcx, [rsp + 352]
	mov edi, NATIVE_SET_ENTITY_ANGULAR_VELOCITY
	mov rsi, r14
	mov edx, r15d
	xor r8d, r8d
	xor r9d, r9d
	call call_native_with_position
	vmovss xmm0, dword ptr [rbx + 104]
	movzx edi, byte ptr [rip + vehicles_data_2ffae2]
	vmovss dword ptr [rsp + 32], xmm0
	call read_stick_axis
	vxorps xmm1, xmm1, xmm1
	vucomiss xmm0, xmm1
	jne .L8879d
	jp .L8879d
	movzx edi, byte ptr [rip + vehicles_data_2ffae3]
	call read_stick_axis
	vxorps xmm2, xmm2, xmm2
	vucomiss xmm0, xmm2
	jne .L8879d
	jp .L8879d
	test dword ptr [rip + pressed_pad_buttons], 4
	jne .L8879d
	vmovss xmm0, dword ptr [rsp + 16]
	vmovss xmm1, dword ptr [rip + int_23fd10]
	vaddss xmm0, xmm0, dword ptr [rip + vehicle_effect_timer]
	vucomiss xmm1, xmm0
	vmovss dword ptr [rip + vehicle_effect_timer], xmm0
	ja .L887a4
	vmovss xmm0, dword ptr [rbx + 88]
	vbroadcastss xmm1, dword ptr [rip + int_240984]
	vandps xmm0, xmm0, xmm1
	vucomiss xmm0, dword ptr [rip + int_2402cc]
	ja .L887a4
	vmovss xmm0, dword ptr [rsp + 32]
	vbroadcastss xmm1, dword ptr [rip + int_23ffc8]
	vbroadcastss xmm3, dword ptr [rip + int_23fd10]
	lea r14, [rsp + 560]
	lea r15, [rsp + 816]
	and qword ptr [r14 + 16], 0
	vcmpltss xmm0, xmm0, xmm2
	vblendvps xmm0, xmm3, xmm1, xmm0
	vmovaps xmmword ptr [rsp + 48], xmm0
	vmovaps xmm0, xmmword ptr [rip + vehicles_block_2c0e40]
	vmovaps xmmword ptr [r14], xmm0
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [r15], ymm0
	push 1
	pop rdx
	mov edi, NATIVE_GET_GAMEPLAY_CAM_ROT
	mov rsi, r14
	mov rcx, r15
	vzeroupper
	call call_native_guarded
	vmovss xmm0, dword ptr [r15 + 8]
	vmovaps xmm1, xmmword ptr [rsp + 48]
	vmovss dword ptr [rsp + 32], xmm0
	vmovss xmm0, dword ptr [rbx + 80]
	vxorps xmm0, xmm0, xmmword ptr [rsp + 272]
	vmulss xmm0, xmm1, xmm0
	vmulss xmm1, xmm1, dword ptr [rbx + 84]
	call atan2_approx
	vsubss xmm0, xmm0, dword ptr [rsp + 32]
	vmovss xmm2, dword ptr [rip + int_23fc04]
	vbroadcastss xmm3, dword ptr [rip + int_240700]
	vcmpltss xmm1, xmm0, dword ptr [rip + int_240560]
	vandps xmm1, xmm1, xmm2
	vmovss xmm2, dword ptr [rip + int_240844]
	vcmpltss xmm2, xmm2, xmm0
	vblendvps xmm1, xmm1, xmm3, xmm2
	vaddss xmm0, xmm0, xmm1
	vmovss xmm1, dword ptr [rip + int_23fd10]
	vmovss dword ptr [rsp + 48], xmm0
	vmovss xmm0, dword ptr [rsp + 16]
	vmulss xmm0, xmm0, dword ptr [rip + int_2407dc]
	call clamp_symmetric
	vmovss xmm1, dword ptr [rsp + 48]
	vfmadd213ss xmm0, xmm1, dword ptr [rsp + 32]
	vmovd eax, xmm0
	mov qword ptr [r14], rax
	and qword ptr [r14 + 8], 0
	mov qword ptr [r14 + 16], 1
	push 3
	pop rdx
	mov edi, NATIVE_CAM_SET_GAMEPLAY_WORLD_HEADING
	mov rsi, r14
	mov rcx, r15
	call call_native_guarded
	jmp .L887a4
.L8879d:
	and dword ptr [rip + vehicle_effect_timer], 0
.L887a4:
	cmp dword ptr [rip + vehicle_drive_time_mode], 0
	vmovss xmm0, dword ptr [rip + int_2401d4]
	setne al
	vucomiss xmm0, dword ptr [rip + vehicle_flight_timer]
	seta cl
	or cl, al
	movzx eax, cl
	mov dword ptr [rip + is_vehicle_input_locked], eax
.L887cc:
	lea rdi, [rsp + 64]
	call get_entity_from_handle
	cmp dword ptr [rip + vehicles_int_2f6478], 0
	jne .L887e8
	cmp dword ptr [rip + vehicles_int_2f647c], 0
	je .L887f1
.L887e8:
	cmp dword ptr [rip + integrity_block_frame], 0
	je .L887f5
.L887f1:
	xor ebx, ebx
	jmp .L88800
.L887f5:
	mov rdi, rax
	call get_vehicle_model_instance
	mov rbx, rax
.L88800:
	mov rax, qword ptr [rip + vehicle_tuning_target_entity]
	test rax, rax
	je .L88857
	cmp rbx, rax
	jne .L88830
	mov rax, qword ptr [rsp + 64]
	cmp rax, qword ptr [rip + vehicle_last_update_entity]
	jne .L88830
	mov r14, rbx
	mov rax, qword ptr [rsp + 72]
	cmp rax, qword ptr [rip + vehicles_data_2ffb08]
	je .L88897
.L88830:
	lea rdi, [rip + vehicle_last_update_entity]
	call get_entity_from_handle
	mov rdi, rax
	call get_vehicle_model_instance
	cmp rax, qword ptr [rip + vehicle_tuning_target_entity]
	je .L8885c
	vmovss xmm0, dword ptr [rip + vehicle_tuning_original_value]
	jmp .L8887a
.L88857:
	xor r14d, r14d
	jmp .L88897
.L8885c:
	vmovss xmm0, dword ptr [rax + 100]
	vucomiss xmm0, dword ptr [rip + int_23fc90]
	vmovss xmm0, dword ptr [rip + vehicle_tuning_original_value]
	jne .L8887a
	jp .L8887a
	vmovss dword ptr [rax + 100], xmm0
.L8887a:
	vcvttss2si esi, xmm0
	lea rdi, [rip + aSpeedCapBackDM]
	xor eax, eax
	xor r14d, r14d
	call write_log_line
	and qword ptr [rip + vehicle_tuning_target_entity], 0
.L88897:
	test rbx, rbx
	je .L88926
	vmovss xmm0, dword ptr [rbx + 100]
	vmovss xmm1, dword ptr [rip + int_240a00]
	vucomiss xmm1, xmm0
	ja .L88926
	vucomiss xmm0, dword ptr [rip + int_2407ec]
	ja .L88926
	test r14, r14
	je .L888d5
	mov eax, dword ptr [rip + menu_frame_counter]
	sub eax, dword ptr [rip + vehicles_int_2ffb20]
	cmp eax, 300
	jb .L8891f
.L888d5:
	mov eax, dword ptr [rip + menu_frame_counter]
	vcvttss2si esi, xmm0
	lea rdi, [rip + aSpeedCapLifted]
	mov dword ptr [rip + vehicles_int_2ffb20], eax
	xor eax, eax
	call write_log_line
	cmp qword ptr [rip + vehicle_tuning_target_entity], 0
	jne .L8891f
	mov qword ptr [rip + vehicle_tuning_target_entity], rbx
	vmovaps xmm1, xmmword ptr [rsp + 64]
	vmovss xmm0, dword ptr [rbx + 100]
	vmovss dword ptr [rip + vehicle_tuning_original_value], xmm0
	vmovaps xmmword ptr [rip + vehicle_last_update_entity], xmm1
.L8891f:
	mov dword ptr [rbx + 100], 1148846080
.L88926:
	lea rdi, [rsp + 64]
	vmovaps xmm0, xmmword ptr [rdi]
	vmovaps xmmword ptr [rsp + 560], xmm0
	vxorps xmm0, xmm0, xmm0
	mov qword ptr [rsp + 576], 1
	vmovups ymmword ptr [rsp + 816], ymm0
	vzeroupper
	call get_entity_from_handle
	test rax, rax
	je .L88964
	mov rbx, qword ptr [rax + 32]
	jmp .L88966
.L88964:
	xor ebx, ebx
.L88966:
	cmp dword ptr [rip + vehicles_int_2f647c], 0
	je .L88c07
.L88973:
	mov r14d, dword ptr [rip + vehicles_int_2f647c]
.L8897a:
	test r14d, r14d
	je .L889a8
	cmp dword ptr [rip + is_menu_open], 0
	jne .L889a8
	cmp dword ptr [rip + is_game_input_blocked], 0
	jne .L889a8
	bt dword ptr [rip + pressed_pad_buttons], 9
	jae .L889a8
	cmp dword ptr [rip + vehicle_drive_time_mode], 0
	je .L8955c
.L889a8:
	lea rdi, [rsp + 64]
	call get_entity_from_handle
	mov qword ptr [rsp + 32], rax
	test rax, rax
	je .L88b7f
	mov rax, qword ptr [rsp + 64]
	mov r13, qword ptr [rip + vehicle_record_pointer]
	cmp rax, qword ptr [r13]
	jne .L88b24
	mov rcx, qword ptr [rsp + 72]
	cmp rcx, qword ptr [r13 + 8]
	jne .L88b24
	mov ebx, dword ptr [rip + data_2deaa4]
	test ebx, ebx
	je .L88a43
	lea rdi, [rip + spawned_vehicle_handle]
	lea rsi, [rsp + 64]
	call is_same_handle
	test eax, eax
	je .L88a43
	mov eax, dword ptr [rip + menu_frame_counter]
	cmp dword ptr [rip + integrity_block_frame], 0
	jne .L88a3c
	test byte ptr [r13 + 237], 2
	jne .L88a3c
	sub eax, ebx
	cmp dword ptr [rip + vehicles_int_2f6424], 0
	setne cl
	cmp eax, 181
	setae dl
	or dl, cl
	cmp dl, 1
	jne .L89719
.L88a3c:
	and dword ptr [rip + data_2deaa4], 0
.L88a43:
	mov eax, dword ptr [r13 + 232]
	test eax, eax
	je .L88aa2
	sub eax, dword ptr [rip + menu_frame_counter]
	test eax, eax
	jle .L88aa2
	mov eax, dword ptr [rip + menu_frame_counter]
	xor edx, edx
	push 10
	pop rcx
	div ecx
	test edx, edx
	jne .L88aa2
	vmovaps xmm0, xmmword ptr [rsp + 64]
	lea rsi, [rsp + 560]
	lea rcx, [rsp + 816]
	vmovaps xmmword ptr [rsi], xmm0
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [rcx], ymm0
	push 2
	pop rdx
	mov edi, NATIVE_ACTIVATE_PHYSICS
	vzeroupper
	call call_native_guarded
	mov r13, qword ptr [rip + vehicle_record_pointer]
.L88aa2:
	xor r15d, r15d
	lea rdx, [rip + vehicle_slider_values]
	xor ebx, ebx
.L88aae:
	cmp rbx, 108
	je .L88b7f
	mov ecx, dword ptr [rbx + rdx]
	cmp ecx, dword ptr [r13 + rbx + 240]
	je .L88b1b
	mov eax, dword ptr [rip + menu_frame_counter]
	sub eax, dword ptr [r13 + rbx + 124]
	cmp eax, 8
	jb .L88b1b
	cmp r15, 20
	mov dword ptr [rsp + 16], ecx
	setb r12b
	test ecx, ecx
	setne r14b
	je .L894a0
	cmp r15, 19
	ja .L894a0
	mov edx, dword ptr [rsp + 16]
	lea rdi, [rsp + 816]
	mov esi, r15d
	call build_mod_part_key
	lea rdx, [rip + vehicle_slider_values]
	test rax, rax
	jne .L8949a
.L88b1b:
	inc r15
	add rbx, 4
	jmp .L88aae
.L88b24:
	mov qword ptr [r13], rax
	lea rcx, [rip + vehicle_slider_values]
	mov rax, qword ptr [rsp + 72]
	mov qword ptr [r13 + 8], rax
	and dword ptr [r13 + 236], 0
	xor eax, eax
.L88b42:
	cmp rax, 108
	je .L88b5e
	mov dword ptr [rax + rcx], 0
	and dword ptr [r13 + rax + 240], 0
	add rax, 4
	jmp .L88b42
.L88b5e:
	inc dword ptr [rip + game_native_call_count]
	lea rdi, [rsp + 64]
	call get_entity_from_handle
	mov rsi, rax
	lea rdi, [rip + aStanceNewCarXS]
	xor eax, eax
	call write_log_line
.L88b7f:
	mov ebx, dword ptr [rip + vehicle_parts_keep_setting]
	xor r14d, r14d
	test ebx, ebx
	setne r14b
	je .L88c8a
	cmp dword ptr [rip + vehicles_int_2ffb30], 0
	je .L88c8a
	mov eax, dword ptr [rip + menu_frame_counter]
	xor edx, edx
	push 30
	pop rcx
	div ecx
	cmp edx, 21
	jne .L88c8a
	lea rdi, [rsp + 64]
	call get_entity_from_handle
	test rax, rax
	je .L88c8a
	mov rax, qword ptr [rsp + 64]
	cmp rax, qword ptr [rip + vehicle_parts_entity]
	jne .L88c50
	mov rax, qword ptr [rsp + 72]
	cmp rax, qword ptr [rip + vehicles_data_2ffb48]
	jne .L88c50
	cmp dword ptr [rip + vehicles_int_2ffb34], 4
	jg .L88c8a
	lea rdi, [rsp + 64]
	xor esi, esi
	call apply_vehicle_part_set
	add eax, dword ptr [rip + vehicles_int_2ffb34]
	jmp .L88c84
.L88c07:
	cmp dword ptr [rip + vehicles_int_2f6480], 0
	je .L88973
	mov rdi, rbx
	call is_valid_pointer
	test eax, eax
	je .L88973
	movabs rax, -8167000777574760550
	cmp qword ptr [rbx + 96], rax
	jne .L88973
	movsxd rax, dword ptr [rip + vehicles_int_2f6480]
	lea rcx, [rip + vehicles_data_2402b0]
	movzx r14d, byte ptr [rax + rcx]
	jmp .L8897a
.L88c50:
	lea rdi, [rip + vehicle_parts_entity]
	call get_entity_from_handle
	mov rdi, rax
	call is_entity_vehicle
	test eax, eax
	je .L88c7b
	lea rdi, [rip + vehicle_parts_entity]
	lea rsi, [rip + vehicle_part_set_values]
	call apply_vehicle_part_set
.L88c7b:
	and dword ptr [rip + vehicles_int_2ffb30], 0
	xor eax, eax
.L88c84:
	mov dword ptr [rip + vehicles_int_2ffb34], eax
.L88c8a:
	cmp dword ptr [rip + vehicles_int_2ffb30], r14d
	je .L88dce
	test dword ptr [rip + menu_frame_counter], 7
	jne .L88dce
	test ebx, ebx
	lea r12, [rip + vehicle_parts_entity]
	lea rdi, [rsp + 64]
	cmove rdi, r12
	mov qword ptr [rsp + 16], rdi
	call get_entity_from_handle
	test rax, rax
	je .L88d1d
	test ebx, ebx
	je .L88d38
	mov dword ptr [rsp + 32], ebx
	xor r13d, r13d
	lea rbx, [rip + data_2c1250]
	lea r15, [rsp + 64]
.L88cdf:
	cmp r13, 20
	je .L88cfd
	mov esi, dword ptr [r13 + rbx]
	mov rdi, r15
	call get_vehicle_recipe_value
	mov dword ptr [r13 + r12 + 16], eax
	add r13, 4
	jmp .L88cdf
.L88cfd:
	mov rdi, qword ptr [rsp + 16]
	xor esi, esi
	call apply_vehicle_part_set
	vmovaps xmm0, xmmword ptr [rsp + 64]
	mov ebx, dword ptr [rsp + 32]
	vmovaps xmmword ptr [rip + vehicle_parts_entity], xmm0
	jmp .L88d4b
.L88d1d:
	test ebx, ebx
	jne .L88dce
	and dword ptr [rip + vehicles_int_2ffb64], 0
	and dword ptr [rip + vehicles_int_2ffb30], 0
	jmp .L88dce
.L88d38:
	lea rdi, [rip + vehicle_parts_entity]
	lea rsi, [rip + vehicle_part_set_values]
	call apply_vehicle_part_set
.L88d4b:
	mov dword ptr [rip + vehicles_int_2ffb64], r14d
	mov dword ptr [rip + vehicles_int_2ffb30], r14d
	mov edx, dword ptr [rip + vehicle_part_set_values]
	mov ecx, dword ptr [rip + vehicles_int_2ffb54]
	mov r8d, dword ptr [rip + vehicles_int_2ffb58]
	mov r9d, dword ptr [rip + vehicles_int_2ffb5c]
	mov r10d, dword ptr [rip + vehicles_int_2ffb60]
	sub rsp, 8
	lea rdi, [rip + aMaxPerformance]
	mov esi, r14d
	xor eax, eax
	push r10
	call write_log_line
	pop rax
	pop rcx
	test ebx, ebx
	je .L88dc6
	lea rdi, [rsp + 64]
	call get_entity_from_handle
	mov rdi, rax
	mov esi, 3475208003
	call is_protagonist_model_vehicle
	test eax, eax
	je .L88dc6
	lea rdi, [rip + aNoNitrousOrKer]
	call translate_text
	mov rdi, rax
	call set_game_text_translated
.L88dc6:
	push 3
	pop rdi
	call play_ui_sound
.L88dce:
	mov eax, dword ptr [rip + vehicle_part_save_state]
	cmp eax, 1
	jne .L88df8
	mov edi, GAME_DC27180
	call read_game_global_pointer
	test rax, rax
	je .L88e66
	mov rbx, qword ptr [rax]
	mov edx, dword ptr [rax + 8]
	mov r12d, dword ptr [rax + 12]
	mov r15, qword ptr [rax + 32]
	jmp .L88e70
.L88df8:
	mov eax, dword ptr [rip + vehicle_part_save_state]
	cmp eax, 2
	jne .L890ad
	movsxd rax, dword ptr [rip + vehicles_int_2ffd70]
	test rax, rax
	je .L89039
	dec rax
	lea rbx, [rip + vehicle_part_option_records]
	mov dword ptr [rip + vehicles_int_2ffd70], eax
	shl rax, 4
	add rbx, rax
	mov rdi, rbx
	call get_entity_from_handle
	mov rdi, rax
	call is_entity_vehicle
	test eax, eax
	je .L890ad
	push 2
	pop rsi
	mov rdi, rbx
	call upgrade_vehicle_mods
	mov rdi, rbx
	xor esi, esi
	call apply_vehicle_part_set
	inc dword ptr [rip + vehicles_int_2ffd74]
	jmp .L890ad
.L88e66:
	xor r12d, r12d
	xor ebx, ebx
	xor edx, edx
	xor r15d, r15d
.L88e70:
	mov dword ptr [rip + vehicle_part_save_state], 2
	and dword ptr [rip + vehicles_int_2ffd74], 0
	and dword ptr [rip + vehicles_int_2ffd70], 0
	test rbx, rbx
	setne al
	test r15, r15
	setne cl
	and cl, al
	cmp cl, 1
	jne .L890ad
	lea rdi, [rsp + 816]
	lea rsi, [rsp + 560]
	mov qword ptr [rsp + 16], rdx
	call get_player_position
	mov rcx, qword ptr [rsp + 16]
	test eax, eax
	je .L890ad
	vmovss xmm0, dword ptr [rsp + 560]
	vmovss xmm1, dword ptr [rsp + 564]
	mov r13d, dword ptr [rip + vehicles_int_2ffd70]
	xor r14d, r14d
	vmovss dword ptr [rsp + 32], xmm0
	vmovss dword ptr [rsp + 48], xmm1
.L88eee:
	cmp r14, r12
	jae .L88ffd
	cmp r13d, 32
	jge .L88ffd
	mov eax, dword ptr [r15 + 4*r14]
	not eax
	test eax, 131071
	jne .L88ff2
	cmp byte ptr [rbx + 48], 2
	jne .L88ff2
	mov rdi, rbx
	call get_vehicle_kind
	dec eax
	cmp eax, 1
	ja .L88fed
	mov rdi, rbx
	lea rsi, [rsp + 160]
	call get_entity_coords_2d
	vmovss xmm1, dword ptr [rsp + 164]
	vmovss xmm0, dword ptr [rsp + 160]
	vsubss xmm1, xmm1, dword ptr [rsp + 48]
	vsubss xmm0, xmm0, dword ptr [rsp + 32]
	vmulss xmm1, xmm1, xmm1
	vfmadd231ss xmm1, xmm0, xmm0
	vucomiss xmm1, dword ptr [rip + int_240a08]
	ja .L88fed
	mov rdi, rbx
	call is_entity_type_state_three
	test eax, eax
	je .L88f97
	lea rdi, [rsp + 64]
	call get_entity_from_handle
	mov rcx, qword ptr [rsp + 16]
	mov r13d, dword ptr [rip + vehicles_int_2ffd70]
	cmp rbx, rax
	jne .L88ff2
.L88f97:
	movsxd rsi, r13d
	lea rax, [rip + vehicle_part_option_records]
	mov rdi, rbx
	shl rsi, 4
	add rsi, rax
	call get_entity_script_handle
	movsxd r13, dword ptr [rip + vehicles_int_2ffd70]
	lea rax, [rip + vehicle_part_option_records]
	mov rcx, r13
	shl rcx, 4
	cmp qword ptr [rcx + rax], 0
	push 1
	pop rax
	jne .L88fe3
	lea rax, [rip + vehicle_part_option_records]
	add rcx, rax
	xor eax, eax
	cmp qword ptr [rcx + 8], 0
	setne al
.L88fe3:
	add r13d, eax
	mov dword ptr [rip + vehicles_int_2ffd70], r13d
.L88fed:
	mov rcx, qword ptr [rsp + 16]
.L88ff2:
	inc r14
	add rbx, rcx
	jmp .L88eee
.L88ffd:
	test r13d, r13d
	jne .L890ad
	lea rbx, [rip + aNoCarsNearby]
	mov dword ptr [rip + vehicle_part_save_state], 0
	mov rdi, rbx
	call translate_text
	mov rdi, rax
	call show_refusal_message
	mov rdi, rbx
	call translate_text
	mov rdi, rax
	call set_game_text_translated
	jmp .L890ad
.L89039:
	lea rdi, [rip + aMaxedOut]
	call translate_text
	lea rbx, [rip + vehicles_data_2ffd80]
	mov rsi, rax
	mov rdi, rbx
	call append_string
	mov esi, dword ptr [rip + vehicles_int_2ffd74]
	mov rdi, rax
	call append_number
	lea rdi, [rip + vehicles_data_24cf34]
	mov r14, rax
	call translate_text
	mov rdi, r14
	mov rsi, rax
	call append_string
	mov dword ptr [rip + vehicle_part_save_state], 0
	push 3
	pop rdi
	call play_ui_sound
	mov rdi, rbx
	call set_game_text_translated
	mov esi, dword ptr [rip + vehicles_int_2ffd74]
	lea rdi, [rip + aMaxOutNearbyDC]
	xor eax, eax
	call write_log_line
.L890ad:
	cmp dword ptr [rip + vehicle_color_effect_mode], 0
	je .L890c3
	cmp dword ptr [rip + integrity_block_frame], 0
	sete r14b
	jmp .L890c6
.L890c3:
	xor r14d, r14d
.L890c6:
	mov eax, dword ptr [rip + custom_vehicle_cycle_retries]
	test eax, eax
	setne cl
	or cl, r14b
	cmp cl, 1
	jne .L897d0
	xor r15d, r15d
.L890e0:
	cmp r15d, eax
	jge .L8915c
	mov rdi, qword ptr [rip + custom_vehicle_list]
	movsxd rbx, r15d
	shl rbx, 5
	add rdi, rbx
	vzeroupper
	call get_entity_from_handle
	test rax, rax
	je .L89129
	test r14b, r14b
	je .L89151
	mov eax, dword ptr [rip + vehicle_color_effect_mode]
	cmp eax, 1
	jne .L89151
	add rbx, qword ptr [rip + custom_vehicle_list]
	mov esi, 14210260
	mov rdi, rbx
	call mark_vehicle_custom_record
	jmp .L89151
.L89129:
	movsxd rcx, dword ptr [rip + custom_vehicle_cycle_retries]
	mov rax, qword ptr [rip + custom_vehicle_list]
	dec r15d
	dec rcx
	mov dword ptr [rip + custom_vehicle_cycle_retries], ecx
	shl rcx, 5
	vmovups ymm0, ymmword ptr [rax + rcx]
	vmovups ymmword ptr [rax + rbx], ymm0
.L89151:
	mov eax, dword ptr [rip + custom_vehicle_cycle_retries]
	inc r15d
	jmp .L890e0
.L8915c:
	test r14b, r14b
	je .L8918a
	mov edi, GAME_DC27180
	vzeroupper
	call read_game_global_pointer
	test rax, rax
	je .L89230
	mov r14, qword ptr [rax]
	mov r12d, dword ptr [rax + 8]
	mov ebx, dword ptr [rax + 12]
	mov r15, qword ptr [rax + 32]
	jmp .L8923b
.L8918a:
	xor ecx, ecx
	cmp dword ptr [rip + integrity_block_frame], 0
	mov r14d, eax
	setne cl
	lea ebx, [rcx + 2*rcx + 1]
.L8919d:
	mov r15, r14
	shl r15, 5
.L891a4:
	test r14d, r14d
	jle .L8920d
	test ebx, ebx
	je .L8920d
	mov rdi, qword ptr [rip + custom_vehicle_list]
	add r15, -32
	dec r14
	add rdi, r15
	vzeroupper
	call get_entity_from_handle
	mov rdi, rax
	call is_entity_vehicle
	test eax, eax
	je .L891a4
	mov rdi, qword ptr [rip + custom_vehicle_list]
	xor esi, esi
	add rdi, r15
	call sync_vehicle_wheel_recipes
	movsxd rcx, dword ptr [rip + custom_vehicle_cycle_retries]
	mov rax, qword ptr [rip + custom_vehicle_list]
	dec ebx
	dec rcx
	mov dword ptr [rip + custom_vehicle_cycle_retries], ecx
	shl rcx, 5
	vmovups ymm0, ymmword ptr [rax + rcx]
	vmovups ymmword ptr [rax + r15], ymm0
	jmp .L8919d
.L8920d:
	cmp dword ptr [rip + custom_vehicle_cycle_retries], 0
	jne .L897d0
	lea rdi, [rip + aMirrorPaintEve]
	xor eax, eax
	vzeroupper
	call write_log_line
	jmp .L897d0
.L89230:
	xor ebx, ebx
	xor r14d, r14d
	xor r12d, r12d
	xor r15d, r15d
.L8923b:
	mov eax, dword ptr [rip + menu_frame_counter]
	cmp eax, dword ptr [rip + custom_vehicle_cycle_next_at]
	setns al
	cmp dword ptr [rip + custom_vehicle_cycle_retries], 96
	setl cl
	test r14, r14
	setne dl
	and dl, al
	and dl, cl
	test r15, r15
	setne al
	and al, dl
	cmp al, 1
	jne .L897d0
	lea rdi, [rsp + 816]
	lea rsi, [rsp + 560]
	call get_player_position
	test eax, eax
	je .L897d0
	mov eax, dword ptr [rip + menu_frame_counter]
	vmovss xmm0, dword ptr [rsp + 560]
	vmovss xmm1, dword ptr [rsp + 564]
	mov qword ptr [rsp], rbx
	mov qword ptr [rsp + 240], r14
	mov qword ptr [rsp + 128], r12
	mov qword ptr [rsp + 32], r15
	add eax, 15
	mov dword ptr [rip + custom_vehicle_cycle_next_at], eax
	xor eax, eax
	vmovss dword ptr [rsp + 96], xmm0
	vmovss dword ptr [rsp + 144], xmm1
.L892d6:
	cmp eax, ebx
	je .L897d0
	mov qword ptr [rsp + 16], rax
	mov eax, dword ptr [rip + custom_vehicle_cycle_index]
	xor edx, edx
	inc eax
	div ebx
	mov r13d, edx
	mov dword ptr [rip + custom_vehicle_cycle_index], edx
	mov eax, dword ptr [r15 + 4*r13]
	not eax
	test eax, 131071
	jne .L89489
	imul r13, r12
	add r13, r14
	mov rdi, r13
	call is_entity_vehicle
	test eax, eax
	je .L89489
	mov rdi, r13
	lea rsi, [rsp + 160]
	call get_entity_coords_2d
	vmovss xmm1, dword ptr [rsp + 164]
	vmovss xmm0, dword ptr [rsp + 160]
	vsubss xmm1, xmm1, dword ptr [rsp + 144]
	vsubss xmm0, xmm0, dword ptr [rsp + 96]
	vmulss xmm1, xmm1, xmm1
	vfmadd231ss xmm1, xmm0, xmm0
	vucomiss xmm1, dword ptr [rip + int_23fe14]
	ja .L89489
	mov eax, dword ptr [r13 + 156]
	mov rdi, r13
	mov dword ptr [rsp + 48], eax
	call is_entity_type_state_three
	mov r14b, 1
	test eax, eax
	je .L893b5
	lea rdi, [rsp + 64]
	call get_entity_from_handle
	cmp r13, rax
	je .L893b5
	lea rdi, [rip + current_vehicle_handle]
	call get_entity_from_handle
	cmp r13, rax
	je .L893b5
	lea rdi, [rip + previous_vehicle_handle]
	call get_entity_from_handle
	cmp r13, rax
	sete r14b
.L893b5:
	mov rax, qword ptr [rip + custom_vehicle_list]
	movsxd r15, dword ptr [rip + custom_vehicle_cycle_retries]
	mov edx, dword ptr [rsp + 48]
	xor ecx, ecx
	mov qword ptr [rsp + 272], rax
	add rax, 16
.L893d5:
	cmp rcx, r15
	jge .L893ef
	test r14b, 1
	je .L893ef
	cmp dword ptr [rax], edx
	setne r14b
	inc rcx
	add rax, 32
	jmp .L893d5
.L893ef:
	push 48
	pop rbx
	xor r12d, r12d
.L893f5:
	call get_picture_shared_block
	movsxd rax, dword ptr [rax + 8]
	cmp r12, rax
	jge .L89425
	cmp r12, 15
	ja .L89425
	test r14b, 1
	je .L89425
	call get_picture_shared_block
	cmp qword ptr [rax + rbx], r13
	setne r14b
	inc r12
	add rbx, 40
	jmp .L893f5
.L89425:
	mov rbx, qword ptr [rsp]
	mov r12, qword ptr [rsp + 128]
	test r14b, 1
	mov r14, qword ptr [rsp + 240]
	je .L89489
	mov rdi, r13
	call get_vehicle_kind
	test eax, eax
	je .L89489
	mov r12, qword ptr [rsp + 272]
	shl r15, 5
	mov rdi, r13
	lea rax, [r12 + r15]
	mov rsi, rax
	mov r13, rax
	call get_entity_script_handle
	mov eax, dword ptr [rsp + 48]
	mov dword ptr [r12 + r15 + 16], eax
	mov rax, qword ptr [r12 + r15 + 8]
	or rax, qword ptr [r12 + r15]
	mov r12, qword ptr [rsp + 128]
	jne .L89791
.L89489:
	mov rax, qword ptr [rsp + 16]
	mov r15, qword ptr [rsp + 32]
	inc eax
	jmp .L892d6
.L8949a:
	mov r14b, 1
	mov r12b, 1
.L894a0:
	lea rax, [rip + vehicles_data_2c0e60]
	lea rdi, [rsp + 64]
	mov esi, dword ptr [rbx + rax]
	mov dword ptr [rsp + 48], esi
	call get_vehicle_recipe_value
	mov r13, qword ptr [rip + vehicle_record_pointer]
	mov ecx, eax
	mov eax, dword ptr [r13 + 236]
	bt eax, r15d
	jb .L894e2
	push 1
	pop rax
	shlx eax, eax, r15d
	mov dword ptr [r13 + rbx + 16], ecx
	or dword ptr [r13 + 236], eax
.L894e2:
	test r12b, r12b
	je .L89514
	test r14b, r14b
	je .L895d7
	lea rsi, [rsp + 816]
	xor edi, edi
	mov r14d, ecx
	call update_joaat_hash
	mov edi, eax
	call finish_joaat_hash
	mov ecx, r14d
	mov r13d, eax
	jmp .L895dc
.L89514:
	mov rdi, qword ptr [rsp + 32]
	mov r14d, dword ptr [r13 + rbx + 16]
	mov r12d, ecx
	call get_vehicle_kind
	mov esi, dword ptr [rsp + 16]
	lea r8, [rsp + 560]
	mov edi, r15d
	mov edx, r14d
	mov ecx, eax
	call get_mod_choice_value
	test eax, eax
	je .L896e8
	mov r13d, dword ptr [rsp + 560]
	mov r14d, dword ptr [rsp + 16]
	mov ecx, r12d
	jmp .L895e9
.L8955c:
	lea rdi, [rsp + 64]
	call get_entity_from_handle
	test rax, rax
	je .L889a8
	lea rsi, [rsp + 560]
	push 3
	pop rdx
	lea rbx, [rsp + 816]
	mov edi, NATIVE_GET_ENTITY_SPEED_VECTOR
	mov rcx, rbx
	call call_native_guarded
	vmovss xmm0, dword ptr [rbx + 4]
	vmulss xmm0, xmm0, dword ptr [rip + int_2404e4]
	vcvtsi2ss xmm1, xmm15, r14d
	vucomiss xmm1, xmm0
	jbe .L889a8
	xor ebx, ebx
	cmp dword ptr [rip + vehicles_int_2f647c], 0
	sete bl
	call get_frame_time_seconds
	lea rax, [rip + vehicles_data_244218]
	lea rdi, [rsp + 64]
	vmulss xmm0, xmm0, dword ptr [rax + 4*rbx]
	call boost_vehicle_forward
	jmp .L889a8
.L895d7:
	mov r13d, dword ptr [r13 + rbx + 16]
.L895dc:
	mov r14d, dword ptr [rsp + 16]
	mov dword ptr [rsp + 560], r13d
.L895e9:
	cmp r15, 18
	jb .L8962c
	test r13d, r13d
	je .L8962c
	cmp r13d, ecx
	je .L8962c
	mov edi, r13d
	mov r12d, ecx
	call find_vehicle_model_info
	test rax, rax
	je .L896ca
	cmp byte ptr [rax + 25], 1
	jne .L896ca
	mov rdi, rax
	call get_model_info_type_hash
	mov ecx, r12d
	cmp eax, dword ptr [rsp + 48]
	jne .L896ca
.L8962c:
	mov r12d, ecx
	mov r8d, r13d
	cmp r13d, ecx
	je .L89686
	test ecx, ecx
	je .L89660
	lea rsi, [rsp + 64]
	push 3
	pop rdx
	mov qword ptr [rsp + 16], r8
	mov edi, NATIVE_REMOVE_MOD_ITEM_FROM_VEHICLE
	mov rcx, r12
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	mov r8, qword ptr [rsp + 16]
.L89660:
	test r13d, r13d
	je .L89686
	lea rsi, [rsp + 64]
	push 3
	pop rdx
	mov edi, NATIVE_ADD_MOD_ITEM_TO_VEHICLE
	mov rcx, r8
	mov r13, r8
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	mov r8, r13
.L89686:
	lea rdi, [rip + aStanceDDXX]
	mov esi, r15d
	mov edx, r14d
	mov rcx, r12
	xor eax, eax
	call write_log_line
	mov rax, qword ptr [rip + vehicle_record_pointer]
	mov dword ptr [rax + rbx + 240], r14d
	mov ecx, dword ptr [rip + menu_frame_counter]
	mov dword ptr [rax + rbx + 124], ecx
	mov ecx, dword ptr [rip + menu_frame_counter]
	add ecx, 60
	mov dword ptr [rax + 232], ecx
	jmp .L88b7f
.L896ca:
	mov rax, qword ptr [rip + vehicle_record_pointer]
	lea rcx, [rip + vehicle_slider_values]
	lea rdi, [rip + aVehiclePartUna]
	mov eax, dword ptr [rax + rbx + 240]
	jmp .L896fe
.L896e8:
	mov eax, dword ptr [r13 + rbx + 240]
	lea rcx, [rip + vehicle_slider_values]
	lea rdi, [rip + aSelectACarOrMo]
.L896fe:
	mov dword ptr [rbx + rcx], eax
	inc dword ptr [rip + game_native_call_count]
	call translate_text
	mov rdi, rax
	call set_game_text_translated
	jmp .L88b7f
.L89719:
	cmp eax, 8
	setb cl
	test al, 3
	setne al
	or al, cl
	jne .L88a43
	lea rdi, [rsp + 64]
	mov esi, 970318419
	call get_vehicle_recipe_value
	mov r13, qword ptr [rip + vehicle_record_pointer]
	cmp eax, 4121508657
	jne .L88a43
	mov eax, dword ptr [rip + spawned_vehicle_setup_state]
	mov dword ptr [r13 + 52], eax
	or byte ptr [r13 + 237], 2
	push 13
	pop rax
	mov dword ptr [rip + vehicles_int_2f6424], eax
	mov dword ptr [r13 + 276], eax
	mov eax, dword ptr [rip + menu_frame_counter]
	add eax, 60
	mov dword ptr [r13 + 232], eax
	and dword ptr [rip + data_2deaa4], 0
	inc dword ptr [rip + game_native_call_count]
	jmp .L88a43
.L89791:
	push 1
	pop rsi
	mov rdi, r13
	call sync_vehicle_wheel_recipes
	mov eax, dword ptr [rip + menu_frame_counter]
	add eax, 3
	mov dword ptr [rip + custom_vehicle_cycle_next_at], eax
	mov eax, dword ptr [rip + custom_vehicle_cycle_retries]
	lea ecx, [rax + 1]
	mov dword ptr [rip + custom_vehicle_cycle_retries], ecx
	test eax, eax
	jne .L897d0
	mov esi, dword ptr [rsp + 48]
	lea rdi, [rip + aMirrorPaintFir]
	xor eax, eax
	call write_log_line
.L897d0:
	mov eax, dword ptr [rip + menu_frame_counter]
	push 15
	pop rcx
	xor edx, edx
	div ecx
	cmp edx, 9
	jne .L898cd
	lea rbx, [rip + personal_vehicle_blips]
	xor r14d, r14d
	push 3
	pop r15
	lea r12, [rsp + 816]
.L897fc:
	cmp r14, 8
	je .L898cd
	cmp dword ptr [rbx + 16], 0
	je .L8981f
	mov rdi, rbx
	vzeroupper
	call get_entity_from_handle
	mov r13, rax
	mov eax, dword ptr [rbx + 16]
	jmp .L89824
.L8981f:
	xor eax, eax
	xor r13d, r13d
.L89824:
	mov ecx, eax
	vxorps xmm0, xmm0, xmm0
	mov qword ptr [rsp + 560], rcx
	vmovups xmmword ptr [rsp + 568], xmm0
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [rsp + 816], ymm0
	test eax, eax
	je .L898c1
	test r13, r13
	je .L898a7
	mov rdi, r13
	lea rsi, [rsp + 160]
	vzeroupper
	call get_entity_coords_2d
	vmovss xmm0, dword ptr [r13 + 120]
	vmovsd xmm1, qword ptr [rsp + 160]
	mov edi, NATIVE_SET_BLIP_COORDS
	lea rsi, [rsp + 560]
	mov edx, r15d
	mov rcx, r12
	vmovsd qword ptr [rsp + 568], xmm1
	vmovss dword ptr [rsp + 576], xmm0
	and dword ptr [rsp + 580], 0
	call call_native_guarded
	jmp .L898c1
.L898a7:
	lea rdi, [rip + aCarGone]
	vzeroupper
	call translate_text
	mov edi, r14d
	mov rsi, rax
	call remove_vehicle_blip_record
.L898c1:
	inc r14
	add rbx, 24
	jmp .L897fc
.L898cd:
	mov ecx, dword ptr [rip + vehicle_paint_menu_choice]
	mov ebx, dword ptr [rip + menu_frame_counter]
	mov eax, dword ptr [rip + vehicles_int_2ce8dc]
	xor ecx, 5
	or ecx, eax
	je .L8992c
	test eax, eax
	je .L89c77
	sub ebx, dword ptr [rip + paint_effect_last_frame]
	cmp dword ptr [rip + int_2ce8d8], 0
	je .L899b7
	mov eax, dword ptr [GAME_C759740]
	cmp eax, 6
	je .L8991b
	cmp dword ptr [GAME_C45D768], 0
	jle .L89a58
.L8991b:
	mov eax, dword ptr [rip + menu_frame_counter]
.L89921:
	mov dword ptr [rip + paint_effect_last_frame], eax
	jmp .L89c77
.L8992c:
	lea rdi, [rsp + 64]
	lea rsi, [rsp + 448]
	vzeroupper
	call fit_vehicle_part_1bece0
	mov rbx, rax
	test rax, rax
	je .L89967
.L89949:
	mov dword ptr [rip + int_2ce8d8], 0
	mov rdi, rbx
	and dword ptr [rip + vehicles_int_2ce8dc], 0
	call show_refusal_message
	jmp .L89c77
.L89967:
	mov rax, qword ptr [rsp + 64]
	cmp qword ptr [rip + taxi_or_vehicle_last_position], rax
	jne .L8998b
	mov edx, dword ptr [rip + menu_frame_counter]
	mov ecx, dword ptr [rip + vehicles_int_2ce8fc]
	sub edx, ecx
	cmp edx, 150
	jb .L899e4
.L8998b:
	mov qword ptr [rip + taxi_or_vehicle_last_position], rax
	lea rdi, [rip + aPressAgainToRe_2]
	mov eax, dword ptr [rip + menu_frame_counter]
	mov dword ptr [rip + vehicles_int_2ce8fc], eax
	call translate_text
	mov rdi, rax
	call set_game_text_translated
	jmp .L89c77
.L899b7:
	cmp eax, 2
	je .L89a2b
	cmp eax, 1
	jne .L89aa7
	cmp dword ptr [rip + int_2ce8ec], 0
	js .L89a95
	je .L89ba4
	lea rdi, [rip + aThisVehicleIsY]
	jmp .L89c63
.L899e4:
	lea rdi, [rsp + 64]
	add ecx, 4294967146
	mov rax, qword ptr [rdi + 8]
	mov dword ptr [rip + vehicles_int_2ce8fc], ecx
	mov qword ptr [rip + vehicles_data_2ce908], rax
	call get_entity_attached_id
	mov dword ptr [rip + int_2ce8e0], eax
	mov eax, dword ptr [rip + menu_frame_counter]
	mov dword ptr [rip + paint_effect_last_frame], eax
	push 1
	pop rax
	mov dword ptr [rip + int_2ce8d8], eax
	mov dword ptr [rip + vehicles_int_2ce8dc], eax
	jmp .L89c77
.L89a2b:
	lea rdi, [rip + taxi_or_vehicle_last_position]
	mov esi, 2354512418
	vzeroupper
	call get_vehicle_recipe_value
	test eax, eax
	je .L89aa1
	cmp ebx, 61
	jb .L89c77
	lea rdi, [rip + aItsTrackerDoes]
	jmp .L89c63
.L89a58:
	cmp ebx, 151
	jb .L89c77
	lea rdi, [rip + aTheGameDidNotA]
	vzeroupper
	call translate_text
	mov esi, dword ptr [rip + int_2ce8d8]
	mov edx, dword ptr [rip + int_2ce8f0]
	mov rbx, rax
	lea rdi, [rip + aRegisterNoAnsw]
	xor eax, eax
	call write_log_line
	jmp .L89c6e
.L89a95:
	lea rdi, [rip + aTheGameDidNotA]
	jmp .L89c63
.L89aa1:
	mov eax, dword ptr [rip + vehicles_int_2ce8dc]
.L89aa7:
	cmp eax, 3
	je .L89aeb
	cmp eax, 2
	jne .L89c77
	lea rdi, [rsp + 64]
	vzeroupper
	call get_entity_from_handle
	lea rdi, [rip + taxi_or_vehicle_last_position]
	mov rbx, rax
	call get_entity_from_handle
	cmp rbx, rax
	je .L89bf9
	lea rdi, [rip + aGetInAVehicleF]
	call translate_text
	jmp .L89c0b
.L89aeb:
	cmp dword ptr [rip + int_2ce8ec], 0
	jle .L89c3c
	and dword ptr [rip + vehicles_int_2ce8dc], 0
	lea rdi, [rip + current_vehicle_handle]
	vzeroupper
	call get_entity_from_handle
	lea rdi, [rip + taxi_or_vehicle_last_position]
	mov rbx, rax
	call get_entity_from_handle
	cmp rbx, rax
	jne .L89b2e
	vxorps xmm0, xmm0, xmm0
	vmovaps xmmword ptr [rip + current_vehicle_handle], xmm0
.L89b2e:
	push 3
	pop rdi
	call play_ui_sound
	lea rdi, [rip + aRegisteredYour]
	call translate_text
	mov rdi, rax
	call set_game_text_translated
	xor ebx, ebx
	lea r14, [rsp + 64]
	lea r15, [rip + vehicles_data_259bec]
	lea r12, [rip + personal_vehicle_blips]
.L89b5f:
	cmp rbx, 8
	je .L89c77
	cmp dword ptr [r12 + 16], 0
	je .L89b9b
	mov rdi, r12
	call get_entity_from_handle
	mov rdi, r14
	mov r13, rax
	call get_entity_from_handle
	cmp r13, rax
	jne .L89b9b
	mov rdi, r15
	call translate_text
	mov edi, ebx
	mov rsi, rax
	call remove_vehicle_blip_record
.L89b9b:
	inc rbx
	add r12, 24
	jmp .L89b5f
.L89ba4:
	mov eax, dword ptr [rip + int_2ce8e8]
	cmp eax, dword ptr [rip + int_2ce8e4]
	jge .L89c5c
	lea rdi, [rip + taxi_or_vehicle_last_position]
	mov esi, 2354512418
	vzeroupper
	call get_vehicle_recipe_value
	test eax, eax
	je .L89bea
	mov ecx, eax
	lea rsi, [rip + taxi_or_vehicle_last_position]
	push 3
	pop rdx
	mov edi, NATIVE_REMOVE_MOD_ITEM_FROM_VEHICLE
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
.L89bea:
	mov dword ptr [rip + vehicles_int_2ce8dc], 2
	jmp .L8991b
.L89bf9:
	lea rdi, [rsp + 64]
	lea rsi, [rsp + 448]
	call fit_vehicle_part_1bece0
.L89c0b:
	mov rbx, rax
	test rax, rax
	jne .L89949
	mov dword ptr [rip + vehicles_int_2ce8dc], 3
	mov dword ptr [rip + int_2ce8d8], 2
	mov eax, dword ptr [rip + menu_frame_counter]
	mov dword ptr [rip + vehicles_int_2ce8f8], eax
	jmp .L89921
.L89c3c:
	mov eax, dword ptr [rip + menu_frame_counter]
	sub eax, dword ptr [rip + vehicles_int_2ce8f8]
	cmp eax, 301
	jb .L8b632
	lea rdi, [rip + aTheGameDidNotR]
	jmp .L89c63
.L89c5c:
	lea rdi, [rip + aNoFreeGarageSp]
.L89c63:
	vzeroupper
	call translate_text
	mov rbx, rax
.L89c6e:
	test rbx, rbx
	jne .L89949
.L89c77:
	mov eax, dword ptr [rip + vehicle_paint_menu_choice]
	cmp eax, 5
	jne .L89c8c
	mov dword ptr [rip + vehicle_paint_menu_choice], 0
.L89c8c:
	cmp dword ptr [rip + is_vehicle_color_synced], 0
	je .L89cfc
	mov rax, qword ptr [rsp + 72]
	or rax, qword ptr [rsp + 64]
	je .L89cfc
	mov eax, dword ptr [rip + int_2ca8d8]
	mov ecx, dword ptr [rip + is_frame_rate_high]
	cmp ecx, 1
	mov ecx, 0
	adc cl, 5
	xor edx, edx
	shlx eax, eax, ecx
	add eax, dword ptr [rip + vehicles_int_2ffdd8]
	mov ecx, 38400
	div ecx
	mov cx, 25
	mov ebx, edx
	mov dword ptr [rip + vehicles_int_2ffdd8], edx
	xor edx, edx
	mov eax, ebx
	div cx
	movzx edi, ax
	vzeroupper
	call get_squared_rainbow_color
	lea rdi, [rsp + 64]
	mov esi, eax
	call mark_vehicle_custom_record
	mov dword ptr [rip + int_2eb2e4], ebx
.L89cfc:
	xor r12d, r12d
	xchg dword ptr [rip + int_2ffdfc], r12d
	xor ebx, ebx
	cmp dword ptr [rip + int_2f34f0], 0
	je .L89d20
	cmp dword ptr [rip + colour_picker_state], 60
	jne .L89d20
	mov ebx, dword ptr [rip + int_2f34f4]
.L89d20:
	lea rdi, [rsp + 64]
	vzeroupper
	call get_entity_from_handle
	mov r14, rax
	test ebx, ebx
	je .L89d52
	cmp ebx, dword ptr [rip + vehicles_int_2ffdf0]
	je .L89d52
	vmovaps xmm0, xmmword ptr [rsp + 64]
	mov dword ptr [rip + vehicles_int_2ffdf0], ebx
	vmovaps xmmword ptr [rip + custom_vehicle_last_entity], xmm0
	jmp .L89d5c
.L89d52:
	mov dword ptr [rip + vehicles_int_2ffdf0], ebx
	test ebx, ebx
	je .L89d80
.L89d5c:
	test r14, r14
	je .L89d76
	lea rdi, [rip + custom_vehicle_last_entity]
	lea rsi, [rsp + 64]
	call is_same_entity_handle
	test eax, eax
	jne .L89d80
.L89d76:
	mov dword ptr [rip + colour_picker_owner], 1
.L89d80:
	mov dword ptr [rsp + 16], ebx
	test r12d, r12d
	je .L89e93
	lea rdi, [rip + custom_vehicle_last_entity]
	call get_entity_from_handle
	test rax, rax
	je .L89e93
	cmp dword ptr [rip + integrity_block_frame], 0
	jne .L89e93
	lea rbx, [rip + pending_vehicle_requests]
	xor r13d, r13d
	lea r15, [rip + custom_vehicle_last_entity]
.L89dc0:
	cmp r13, 4
	je .L89dfb
	mov rdi, rbx
	mov rsi, r15
	call is_same_entity_handle
	test eax, eax
	je .L89de2
.L89dd5:
	mov eax, r13d
	mov qword ptr [rsp + 192], rax
	jmp .L89df2
.L89de2:
	cmp dword ptr [rsp + 192], 0
	jns .L89df2
	cmp dword ptr [rbx + 16], 0
	je .L89dd5
.L89df2:
	inc r13
	add rbx, 32
	jmp .L89dc0
.L89dfb:
	mov rcx, qword ptr [rsp + 192]
	test ecx, ecx
	jns .L89e19
	mov ecx, dword ptr [rip + vehicles_int_2ffdf4]
	lea eax, [rcx + 1]
	and ecx, 3
	mov dword ptr [rip + vehicles_int_2ffdf4], eax
.L89e19:
	vmovaps xmm0, xmmword ptr [rip + custom_vehicle_last_entity]
	mov eax, ecx
	lea rcx, [rip + pending_vehicle_requests]
	mov esi, r12d
	shl rax, 5
	shr esi, 8
	vmovaps xmmword ptr [rax + rcx], xmm0
	mov dword ptr [rax + rcx + 16], r12d
	mov edx, dword ptr [rip + menu_frame_counter]
	mov dword ptr [rax + rcx + 20], edx
	and dword ptr [rax + rcx + 24], 0
	mov ecx, 2064
	mov edx, 255
	xor eax, eax
	bextr ecx, r12d, ecx
	and esi, edx
	and r12d, edx
	mov dword ptr [rip + is_vehicle_color_synced], eax
	mov dword ptr [rip + int_2cb1f4], ecx
	mov dword ptr [rip + int_2efd88], esi
	mov dword ptr [rip + int_2efd8c], r12d
	mov dword ptr [rip + int_2efd94], eax
	mov byte ptr [rip + byte_2efda0], 1
	mov dword ptr [rip + int_2efd90], 1
.L89e93:
	test r14, r14
	setne al
	cmp dword ptr [rip + is_vehicle_color_synced], 0
	setne cl
	and cl, al
	cmp cl, 1
	jne .L89eb6
	lea rdi, [rsp + 64]
	xor esi, esi
	call clear_pending_vehicle_request
.L89eb6:
	xor r12d, r12d
	lea r15, [rip + pending_vehicle_requests]
	xor r13d, r13d
.L89ec3:
	cmp r13, 4
	je .L89f96
	cmp dword ptr [rip + integrity_block_frame], 0
	jne .L89f49
	cmp dword ptr [rip + vehicle_color_effect_mode], 0
	je .L89ee8
	cmp dword ptr [rip + vehicles_int_2ffdf8], 0
	je .L89f49
.L89ee8:
	mov rdi, r15
	call get_entity_from_handle
	test rax, rax
	je .L89f49
	cmp dword ptr [r15 + 16], 0
	je .L89f4e
	mov ebx, dword ptr [rip + menu_frame_counter]
	sub ebx, dword ptr [r15 + 20]
	mov edi, 300
	call scale_by_frame_rate
	cmp ebx, eax
	jbe .L89f60
	mov ebx, dword ptr [rip + menu_frame_counter]
	add ebx, r13d
	push 30
	pop rdi
	call scale_by_frame_rate
	mov ecx, eax
	mov eax, ebx
	xor edx, edx
	div ecx
	test edx, edx
	jne .L89f60
	mov rdi, r15
	call get_vehicle_part_color
	mov ecx, dword ptr [r15 + 24]
	test eax, eax
	je .L89f5a
	test ecx, ecx
	je .L89f5c
	cmp eax, ecx
	je .L89f5c
.L89f49:
	and dword ptr [r15 + 16], 0
.L89f4e:
	inc r13
	add r15, 32
	jmp .L89ec3
.L89f5a:
	mov eax, ecx
.L89f5c:
	mov dword ptr [r15 + 24], eax
.L89f60:
	mov edi, dword ptr [r15 + 16]
	mov eax, 16777215
	and edi, eax
	call square_color_channels
	mov rdi, r15
	mov esi, eax
	call mark_vehicle_custom_record
	test r14, r14
	je .L89f4e
	mov rdi, r15
	lea rsi, [rsp + 64]
	call is_same_entity_handle
	test eax, eax
	je .L89f4e
	mov r12d, dword ptr [r15 + 16]
	jmp .L89f4e
.L89f96:
	mov eax, dword ptr [rip + vehicle_color_effect_mode]
	mov dword ptr [rip + vehicles_int_2ffdf8], eax
	test r14, r14
	je .L89fdc
	cmp dword ptr [rip + integrity_block_frame], 0
	jne .L89fdc
	push 60
	pop rdi
	lea rsi, [rsp + 816]
	call get_preview_color
	test eax, eax
	je .L89fdc
	mov edi, dword ptr [rsp + 816]
	call square_color_channels
	lea rdi, [rsp + 64]
	mov esi, eax
	call mark_vehicle_custom_record
.L89fdc:
	cmp r12d, dword ptr [rip + picker_vehicle_color_value]
	mov ecx, dword ptr [rsp + 16]
	je .L89ff6
	mov dword ptr [rip + picker_vehicle_color_value], r12d
	inc dword ptr [rip + option_change_revision]
.L89ff6:
	mov eax, dword ptr [rip + vehicle_paint_color_setting]
	cmp eax, dword ptr [rip + paint_target_model]
	je .L8a01c
	mov eax, dword ptr [rip + vehicle_paint_color_setting]
	mov dword ptr [rip + paint_target_model], eax
	mov eax, dword ptr [rip + menu_frame_counter]
	mov dword ptr [rip + vehicles_int_2ffe00], eax
.L8a01c:
	test r14, r14
	je .L8a098
	mov eax, dword ptr [rip + menu_page_number]
	test ecx, ecx
	jne .L8a0a2
	cmp eax, 42
	jne .L8a0a2
	mov ebx, dword ptr [rip + menu_frame_counter]
	sub ebx, dword ptr [rip + vehicles_int_2ffe00]
	push 20
	pop rdi
	call scale_by_frame_rate
	cmp ebx, eax
	jbe .L8a0a2
	mov ebx, dword ptr [rip + menu_frame_counter]
	push 8
	pop rdi
	call scale_by_frame_rate
	mov ecx, eax
	mov eax, ebx
	xor edx, edx
	div ecx
	test edx, edx
	jne .L8a0a2
	lea rdi, [rsp + 64]
	call get_vehicle_part_color
	cmp eax, dword ptr [rip + picker_vehicle_color_extra]
	mov ecx, dword ptr [rip + paint_target_model]
	jne .L8a084
	mov edx, dword ptr [rip + picker_color_owner]
	cmp edx, ecx
	je .L8a0a2
.L8a084:
	mov dword ptr [rip + picker_vehicle_color_extra], eax
	mov dword ptr [rip + picker_color_owner], ecx
	inc dword ptr [rip + option_change_revision]
	jmp .L8a0a2
.L8a098:
	mov dword ptr [rip + picker_vehicle_color_extra], 0
.L8a0a2:
	mov eax, dword ptr [rip + convoy_vehicle_choice]
	mov qword ptr [rsp + 32], rax
	mov eax, dword ptr [rip + vehicle_paint_menu_choice]
	mov dword ptr [rsp + 16], eax
	call get_loader_file_channel
	cmp dword ptr [rip + is_garage_file_loaded], 0
	mov rbx, rax
	je .L8a150
	mov eax, dword ptr [rip + garage_io_operation]
	test eax, eax
	je .L8a177
	test rbx, rbx
	je .L8a206
	mov eax, dword ptr [rbx + 12]
	cmp eax, dword ptr [rip + garage_io_sequence]
	jne .L8a1a1
	mov ecx, dword ptr [rbx + 8]
	cmp ecx, eax
	jne .L8a1a1
	mov ecx, dword ptr [rbx + 4]
	cmp ecx, dword ptr [rip + garage_io_operation]
	jne .L8a1a1
	mov rdx, qword ptr [rbx + 16]
	cmp rdx, qword ptr [rip + garage_file_buffer]
	jne .L8a1a1
	mov eax, dword ptr [rbx + 32]
	test cl, 1
	jne .L8b51d
	lea rcx, [rip + aLoaderUpdateNe_2]
	cmp eax, -22
	lea rdx, [rip + aWriteError]
	lea rdi, [rip + data_259566]
	cmove rdx, rcx
	test eax, eax
	cmovne rdi, rdx
	jmp .L8a216
.L8a150:
	test rbx, rbx
	je .L8a1bf
	xor edi, edi
	call request_garage_file_io
	test eax, eax
	je .L8a22a
	mov dword ptr [rip + is_garage_file_loaded], 1
	lea rdi, [rip + aReading]
	jmp .L8a1de
.L8a177:
	cmp dword ptr [rip + has_unsaved_garage_changes], 0
	je .L8a500
	cmp dword ptr [rip + garage_io_result_bits], 0
	je .L8a586
	and dword ptr [rip + has_unsaved_garage_changes], 0
	lea rdi, [rip + aFileNotReadKep]
	jmp .L8a1de
.L8a1a1:
	cmp eax, dword ptr [rbx + 8]
	jne .L8a1ed
	mov eax, dword ptr [rip + garage_io_operation]
	not eax
	and eax, 1
	or dword ptr [rip + has_unsaved_garage_changes], eax
	mov dword ptr [rip + is_garage_file_loaded], eax
	jmp .L8a223
.L8a1bf:
	call get_old_loader_block
	mov dword ptr [rip + is_garage_file_loaded], 1
	test rax, rax
	je .L8a5e0
.L8a1d7:
	lea rdi, [rip + aLoaderUpdateNe_2]
.L8a1de:
	call translate_text
	mov rdi, rax
	call set_garage_status_text
	jmp .L8a22a
.L8a1ed:
	mov eax, dword ptr [rip + menu_frame_counter]
	sub eax, dword ptr [rip + int_2edb30]
	cmp eax, 301
	jb .L8a22a
	mov eax, dword ptr [rip + garage_io_operation]
.L8a206:
	and eax, 1
	lea rdi, [rip + aHelperNotAnswe]
	or dword ptr [rip + garage_io_result_bits], eax
.L8a216:
	call translate_text
	mov rdi, rax
	call set_garage_status_text
.L8a223:
	and dword ptr [rip + garage_io_operation], 0
.L8a22a:
	mov r14d, dword ptr [rip + is_garage_spawn_pending]
	mov esi, dword ptr [rip + garage_spawn_kind]
	test r14d, r14d
	setne al
	cmp esi, 10
	sete cl
	and cl, al
	cmp cl, 1
	jne .L8a316
	mov r15, qword ptr [rip + spawn_queue_state]
	cmp dword ptr [r15], 1
	jne .L8a313
	cmp qword ptr [r15 + 1288], 0
	je .L8a313
	movsxd rbx, dword ptr [r15 + 8]
	test rbx, rbx
	js .L8a313
	cmp r14d, 2
	jne .L8a297
	mov eax, dword ptr [rip + menu_frame_counter]
	sub eax, dword ptr [rip + garage_spawn_request_frame]
	cmp eax, 601
	jae .L8a61a
.L8a297:
	mov rax, rbx
	lea rsi, [rip + current_vehicle_handle]
	shl rax, 4
	lea rdi, [r15 + rax + 40]
	call is_same_handle
	test eax, eax
	je .L8a859
	cmp dword ptr [r15 + 1884], 0
	push 10
	pop rsi
	je .L8a316
	mov rax, qword ptr [rip + garage_file_io_request]
	and dword ptr [rip + int_2e34b0], 0
	and dword ptr [rip + int_2e34b4], 0
	cmp word ptr [rax + 8], 0
	je .L8a61a
	mov eax, dword ptr [rip + menu_frame_counter]
	mov dword ptr [r15 + 8*rbx + 1296], eax
	mov byte ptr [r15 + 8*rbx + 1300], 1
	and word ptr [r15 + 8*rbx + 1301], 0
	mov byte ptr [r15 + 8*rbx + 1303], 0
	jmp .L8a61a
.L8a313:
	push 10
	pop rsi
.L8a316:
	cmp r14d, 2
	je .L8a389
	cmp r14d, 1
	jne .L8a621
	mov rax, qword ptr [rip + data_2e3488]
	mov rcx, qword ptr [rip + current_vehicle_handle]
	mov rdx, rax
	or rdx, rcx
	je .L8a356
	cmp rcx, qword ptr [rip + long_2deae0]
	jne .L8a4b1
	cmp rax, qword ptr [rip + long_2deae8]
	jne .L8a4b1
.L8a356:
	mov eax, dword ptr [rip + menu_frame_counter]
	sub eax, dword ptr [rip + garage_spawn_request_frame]
	cmp eax, 901
	jb .L8a621
	and dword ptr [rip + is_garage_spawn_pending], 0
	inc esi
	lea rdi, [rip + aGarageSpawnOfS]
	xor eax, eax
	call write_log_line
	jmp .L8a621
.L8a389:
	lea rdi, [rip + current_vehicle_handle]
	call get_entity_from_handle
	cmp dword ptr [rip + is_garage_spawn_pending], 2
	mov r14, rax
	jne .L8a3d1
	test r14, r14
	je .L8a61a
	lea rdi, [rip + current_vehicle_handle]
	lea rsi, [rip + player_handling_vehicle]
	call is_same_handle
	test eax, eax
	je .L8a61a
	cmp byte ptr [r14 + 48], 2
	je .L8a3da
	jmp .L8a61a
.L8a3d1:
	test r14, r14
	je .L8a621
.L8a3da:
	mov eax, dword ptr [rip + menu_frame_counter]
	sub eax, dword ptr [rip + garage_spawn_request_frame]
	cmp dword ptr [rip + vehicle_update_sequence], 0
	push 10
	pop rcx
	push 30
	pop rdx
	cmovne ecx, edx
	cmp eax, ecx
	jb .L8a621
	mov rdi, r14
	call is_entity_vehicle
	test eax, eax
	je .L8a621
	mov rdi, qword ptr [r14 + 32]
	call is_valid_pointer
	test eax, eax
	je .L8a613
	lea rdi, [rip + current_vehicle_handle]
	call get_model_hash_by_handle
	movsxd rcx, dword ptr [rip + garage_spawn_kind]
	mov rdi, qword ptr [rip + garage_file_buffer]
	mov rsi, qword ptr [rip + garage_file_io_request]
	imul rdx, rcx, 1016
	cmp rcx, 10
	lea rdx, [rdi + rdx + 16]
	cmove rdx, rsi
	cmp rax, qword ptr [rdx]
	jne .L8a613
	mov eax, dword ptr [rip + vehicle_update_sequence]
	mov edx, ecx
	lea r9d, [rax + 1]
	mov dword ptr [rip + vehicle_update_sequence], r9d
	test eax, eax
	jne .L8b585
	xor r15d, r15d
	lea r12, [rip + vehicles_data_2c0e60]
	lea rbx, [rip + current_vehicle_handle]
	lea r13, [rip + player_handling_vehicle]
.L8a490:
	cmp r15, 108
	je .L8b567
	mov esi, dword ptr [r15 + r12]
	mov rdi, rbx
	call get_vehicle_recipe_value
	mov dword ptr [r15 + r13 + 24], eax
	add r15, 4
	jmp .L8a490
.L8a4b1:
	and dword ptr [rip + int_2e34b0], 0
	and dword ptr [rip + int_2e34b4], 0
	mov dword ptr [rip + is_garage_spawn_pending], 2
	mov eax, dword ptr [rip + menu_frame_counter]
	and dword ptr [rip + vehicle_update_sequence], 0
	mov dword ptr [rip + garage_spawn_request_frame], eax
	call restore_player_handling_after_car
	vmovaps xmm0, xmmword ptr [rip + current_vehicle_handle]
	vmovaps xmmword ptr [rip + player_handling_vehicle], xmm0
	mov dword ptr [rip + player_handling_apply_state], 1
	jmp .L8a621
.L8a500:
	call get_selected_garage_slot
	cmp eax, dword ptr [rip + garage_last_io_kind]
	je .L8a22a
	mov r14d, dword ptr [rip + is_garage_spawn_pending]
	mov esi, dword ptr [rip + garage_spawn_kind]
	test r14d, r14d
	setne al
	cmp esi, 10
	setl cl
	and cl, al
	cmp cl, 1
	je .L8a316
	test rbx, rbx
	je .L8a546
	mov eax, dword ptr [rbx + 8]
	cmp eax, dword ptr [rbx + 12]
	jne .L8a22a
.L8a546:
	call get_selected_garage_slot
	mov rdi, qword ptr [rip + garage_file_buffer]
	and dword ptr [rip + garage_io_result_bits], 0
	and dword ptr [rip + is_garage_file_loaded], 0
	mov esi, eax
	mov dword ptr [rip + garage_last_io_kind], eax
	mov ecx, 2544
	xor eax, eax
	inc esi
	rep stosd dword ptr es:[rdi], eax
	lea rdi, [rip + aGarageBankD]
	xor eax, eax
	call write_log_line
	jmp .L8a22a
.L8a586:
	mov r14, qword ptr [rip + garage_file_buffer]
	movabs rax, 2814754889549644
	mov esi, 10160
	lea rdi, [r14 + 16]
	mov qword ptr [r14], rax
	mov dword ptr [r14 + 12], 250
	call compute_fnv1a_checksum
	mov dword ptr [r14 + 8], eax
	test rbx, rbx
	je .L8b431
	push 1
	pop rdi
	call request_garage_file_io
	test eax, eax
	je .L8a22a
	and dword ptr [rip + has_unsaved_garage_changes], 0
	lea rdi, [rip + aSaving]
	jmp .L8a1de
.L8a5e0:
	mov esi, dword ptr [rip + garage_last_io_kind]
	lea rdi, [rsp + 816]
	call get_garage_file_path
	mov rsi, qword ptr [rip + garage_file_buffer]
	mov rdi, rax
	mov edx, 10176
	call read_file_into_buffer
	mov edi, eax
	call check_loaded_garage_file
	jmp .L8a22a
.L8a613:
	and dword ptr [rip + player_handling_apply_state], 0
.L8a61a:
	and dword ptr [rip + is_garage_spawn_pending], 0
.L8a621:
	cmp dword ptr [rip + integrity_block_frame], 0
	je .L8a631
	and dword ptr [rip + player_handling_apply_state], 0
.L8a631:
	lea rdi, [rsp + 64]
	call get_entity_from_handle
	mov rbx, rax
	test rax, rax
	je .L8a663
	mov rax, qword ptr [rsp + 64]
	cmp rax, qword ptr [rip + player_handling_vehicle]
	jne .L8a663
	mov rax, qword ptr [rsp + 72]
	cmp rax, qword ptr [rip + vehicles_data_2ffe18]
	sete r14b
	jmp .L8a666
.L8a663:
	xor r14d, r14d
.L8a666:
	cmp dword ptr [rip + player_handling_apply_state], 2
	jl .L8a8a1
	lea r13, [rip + player_handling_vehicle]
	mov rdi, r13
	call get_entity_from_handle
	test rax, rax
	je .L8a6a3
	mov eax, dword ptr [rip + player_handling_apply_state]
	test rbx, rbx
	sete cl
	cmp eax, 3
	setne dl
	or cl, r14b
	or cl, dl
	test cl, 1
	jne .L8a6ae
.L8a6a3:
	call restore_player_handling_after_car
	mov eax, dword ptr [rip + player_handling_apply_state]
.L8a6ae:
	cmp eax, 2
	sete al
	and al, r14b
	cmp al, 1
	jne .L8a8a1
	mov rax, qword ptr [rip + vehicle_record_pointer]
	mov rcx, qword ptr [rsp + 64]
	cmp rcx, qword ptr [rax]
	jne .L8a8a1
	mov rcx, qword ptr [rsp + 72]
	cmp rcx, qword ptr [rax + 8]
	jne .L8a8a1
	xor r12d, r12d
	lea r14, [rsp + 816]
.L8a6ee:
	cmp r12, 27
	je .L8a817
	lea rax, [rip + vehicles_data_2c0e60]
	lea rdi, [rsp + 64]
	mov esi, dword ptr [rax + 4*r12]
	call get_vehicle_recipe_value
	test eax, eax
	mov ebx, eax
	mov dword ptr [rsp + 192], 0
	setne al
	cmp r12, 20
	setae cl
	or cl, al
	cmp cl, 1
	jne .L8a77b
	mov eax, dword ptr [r13 + 4*r12 + 24]
	cmp ebx, eax
	je .L8a77d
	cmp r12, 20
	jb .L8a7ab
	mov dword ptr [rsp + 48], eax
	push 1
	pop r15
.L8a744:
	cmp r15d, 3
	je .L8a7f3
	xor r13d, r13d
.L8a751:
	inc r13d
	mov edi, r12d
	mov edx, ebx
	mov ecx, r15d
	mov r8, r14
	mov esi, r13d
	call get_mod_choice_value
	test eax, eax
	je .L8a776
	cmp ebx, dword ptr [rsp + 816]
	jne .L8a751
	jmp .L8a7e7
.L8a776:
	inc r15d
	jmp .L8a744
.L8a77b:
	xor ebx, ebx
.L8a77d:
	mov rax, qword ptr [rip + vehicle_record_pointer]
	mov edx, dword ptr [rsp + 192]
	lea rcx, [rip + vehicle_slider_values]
	mov dword ptr [rax + 4*r12 + 16], ebx
	mov dword ptr [rax + 4*r12 + 240], edx
	mov dword ptr [rcx + 4*r12], edx
	inc r12
	jmp .L8a6ee
.L8a7ab:
	push -30
	pop r15
.L8a7af:
	test r15d, r15d
	je .L8a7e2
	cmp r15d, 31
	je .L8a77d
	mov rdi, r14
	mov esi, r12d
	mov edx, r15d
	call build_mod_part_key
	test rax, rax
	je .L8a7e2
	xor edi, edi
	mov rsi, r14
	call update_joaat_hash
	mov edi, eax
	call finish_joaat_hash
	cmp eax, ebx
	je .L8a7fc
.L8a7e2:
	inc r15d
	jmp .L8a7af
.L8a7e7:
	mov ebx, dword ptr [rsp + 48]
	mov dword ptr [rsp + 192], r13d
.L8a7f3:
	lea r13, [rip + player_handling_vehicle]
	jmp .L8a77d
.L8a7fc:
	test r15d, r15d
	je .L8a77d
	mov ebx, dword ptr [r13 + 4*r12 + 24]
	mov dword ptr [rsp + 192], r15d
	jmp .L8a77d
.L8a817:
	mov dword ptr [rax + 236], 134217727
	mov ecx, dword ptr [rip + menu_frame_counter]
	add ecx, 60
	mov dword ptr [rax + 232], ecx
	cmp dword ptr [rip + is_player_handling_changed], 0
	je .L8a887
	lea rdi, [rip + vehicles_data_2ffeb8]
	call read_handling_settings
	lea rdi, [rip + vehicles_data_2ffe94]
	call write_handling_settings
	mov esi, dword ptr [rip + is_player_handling_changed]
	jmp .L8a889
.L8a859:
	cmp dword ptr [r15 + 1880], 0
	jne .L8a621
	mov rax, qword ptr [rip + spawn_mod_data]
	cmp dword ptr [rax], 0
	je .L8a61a
	inc ebx
	cmp dword ptr [rax + 24], ebx
	jne .L8a61a
	jmp .L8a621
.L8a887:
	xor esi, esi
.L8a889:
	lea rdi, [rip + aGarageLoadedCa]
	xor eax, eax
	mov dword ptr [rip + player_handling_apply_state], 3
	call write_log_line
.L8a8a1:
	mov eax, dword ptr [rip + menu_frame_counter]
	mov r14d, dword ptr [rsp + 16]
	and eax, 7
	cmp eax, 1
	jne .L8aa5e
	mov eax, dword ptr [rip + convoy_vehicle_choice]
	lea ecx, [rax - 11]
	cmp ecx, -10
	jb .L8aa5e
	mov ecx, dword ptr [rip + garage_list_revision]
	dec eax
	cmp eax, dword ptr [rip + vehicles_int_2cb95c]
	jne .L8a8e6
	cmp dword ptr [rip + vehicles_int_2ffee0], ecx
	je .L8aa5e
.L8a8e6:
	mov dword ptr [rip + vehicles_int_2cb95c], eax
	mov eax, eax
	mov r15, qword ptr [rip + garage_file_buffer]
	mov dword ptr [rip + vehicles_int_2ffee0], ecx
	imul r12, rax, 1016
	mov rdi, qword ptr [r15 + r12 + 16]
	test rdi, rdi
	je .L8a953
	call find_vehicle_table_index
	test eax, eax
	js .L8a953
	mov eax, eax
	lea rcx, [rip + data_2668f0]
	lea rdx, [rip + data_26eb50]
	lea rbx, [rip + vehicles_data_2f64c0]
	shl rax, 4
	movzx ecx, word ptr [rax + rcx + 14]
	xor eax, eax
.L8a937:
	lea rsi, [rcx + rax]
	mov sil, byte ptr [rdx + rsi]
	test sil, sil
	je .L8a97a
	cmp rax, 24
	jae .L8a97a
	mov byte ptr [rax + rbx], sil
	inc rax
	jmp .L8a937
.L8a953:
	lea rdi, [rip + data_246c27]
	call translate_text
	lea rdi, [rip + vehicles_data_2f64c0]
	lea rsi, [rip + start_panel_state]
	mov rdx, rax
	call copy_utf8_string
	jmp .L8aa58
.L8a97a:
	add rbx, rax
	xor r14d, r14d
	xor r13d, r13d
.L8a983:
	movzx eax, word ptr [r15 + r12 + 24]
	cmp r13, rax
	jae .L8a9b1
	lea rax, [r12 + 32]
	add r15, rax
	mov edi, dword ptr [r15 + 4*r13]
	call is_missing_custom_part
	mov r15, qword ptr [rip + garage_file_buffer]
	xor eax, 1
	inc r13
	add r14d, eax
	jmp .L8a983
.L8a9b1:
	lea rsi, [rip + data_264f0c]
	mov rdi, rbx
	call append_string
	mov rdi, rax
	mov esi, r14d
	call append_number
	lea rdi, [rip + vehicles_data_24c32a]
	mov rbx, rax
	call translate_text
	lea rsi, [rip + start_panel_state]
	mov rdi, rbx
	mov rdx, rax
	call copy_utf8_string
	cmp byte ptr [r15 + r12 + 26], 0
	mov rbx, rax
	je .L8aa44
	lea rdi, [rip + aNeon]
	add r15, r12
	call translate_text
	lea r14, [rip + start_panel_state]
	mov rdi, rbx
	mov rdx, rax
	mov rsi, r14
	call copy_utf8_string
	mov rbx, rax
	movzx eax, byte ptr [r15 + 26]
	lea rcx, [rip + vehicles_pointer_23ace0]
	mov rdi, qword ptr [rcx + 8*rax]
	call translate_text
	mov rdi, rbx
	mov rsi, r14
	mov rdx, rax
	call copy_utf8_string
	mov rbx, rax
.L8aa44:
	mov r14d, dword ptr [rsp + 16]
	lea rsi, [rip + data_264efd]
	mov rdi, rbx
	call append_string
.L8aa58:
	inc dword ptr [rip + game_native_call_count]
.L8aa5e:
	cmp r14d, 4
	ja .L8aaba
	call get_selected_garage_slot
	mov edx, dword ptr [rip + garage_last_io_kind]
	mov ecx, dword ptr [rip + garage_io_operation]
	cmp r14d, 2
	jb .L8acfb
	cmp eax, edx
	je .L8acfb
	test ecx, ecx
	jne .L8acfb
	cmp dword ptr [rip + has_unsaved_garage_changes], 0
	jne .L8acfb
	mov dword ptr [rip + vehicle_paint_menu_choice], 0
	lea rdi, [rip + aGarageFileNotL]
.L8aaad:
	call translate_text
	mov rdi, rax
	call show_refusal_message
.L8aaba:
	mov rdi, qword ptr [rip + vehicle_shared_state]
	cmp dword ptr [rip + integrity_block_frame], 0
	je .L8ab92
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [rip + vehicles_block_2df6c0], ymm0
	vmovups ymmword ptr [rip + vehicles_block_2df6a0], ymm0
	vmovups ymmword ptr [rip + vehicles_block_2df680], ymm0
	vmovups ymmword ptr [rip + vehicles_block_2df660], ymm0
	vmovups ymmword ptr [rip + vehicles_block_2df640], ymm0
	vmovups ymmword ptr [rip + vehicles_block_2df620], ymm0
	vmovups ymmword ptr [rip + vehicles_block_2df600], ymm0
	vmovups ymmword ptr [rip + tracked_plate_vehicles], ymm0
	cmp dword ptr [rdi + 3180], 0
	jne .L8ab34
	cmp dword ptr [rdi + 3176], 0
	jne .L8ab34
	mov rax, qword ptr [rdi + 2976]
	or rax, qword ptr [rdi + 2968]
	je .L8ab3d
.L8ab34:
	mov ecx, 800
	xor eax, eax
	rep stosd dword ptr es:[rdi], eax
.L8ab3d:
	mov eax, dword ptr [rip + vehicle_primary_color_value]
	xor esi, esi
	lea rdx, [rsp + 816]
	cmp eax, 11
	sete sil
	xor edi, edi
	vzeroupper
	call get_theme_color
	test eax, eax
	je .L8abee
	mov eax, dword ptr [rsp + 816]
	lea rsi, [rsp + 560]
	lea rdi, [rsp + 64]
	mov ecx, eax
	shr ecx, 16
	mov byte ptr [rsi], cl
	mov byte ptr [rsp + 561], ah
	mov byte ptr [rsi + 2], al
	call draw_vehicle_glow_lights
	jmp .L8abfe
.L8ab92:
	cmp qword ptr [rdi + 2960], 0
	mov qword ptr [rsp + 192], rdi
	je .L8afd4
.L8aba8:
	vmovaps xmm0, xmmword ptr [rsp + 64]
	xor ebx, ebx
	lea r15, [rip + tracked_plate_vehicles]
	vmovups xmmword ptr [rdi + 2968], xmm0
.L8abbf:
	cmp rbx, 256
	je .L8acc2
	mov rax, qword ptr [rbx + r15 + 8]
	or rax, qword ptr [rbx + r15]
	je .L8abe8
	lea rdi, [r15 + rbx]
	call apply_queued_plate
	mov rdi, qword ptr [rsp + 192]
.L8abe8:
	add rbx, 32
	jmp .L8abbf
.L8abee:
	mov esi, dword ptr [rip + vehicle_primary_color_value]
	lea rdi, [rsp + 64]
	call draw_colored_vehicle_glow
.L8abfe:
	mov eax, dword ptr [rip + vehicle_paint_menu_choice]
	cmp eax, 1
	jne .L8b2e6
	lea rbx, [rsp + 352]
	vxorps xmm0, xmm0, xmm0
	mov edi, NATIVE_GET_LAST_DRIVEN_VEHICLE
	xor esi, esi
	xor edx, edx
	mov rcx, rbx
	vmovups ymmword ptr [rbx], ymm0
	mov dword ptr [rip + vehicle_paint_menu_choice], 0
	vzeroupper
	call call_native_guarded
	mov rdi, rbx
	call get_entity_from_handle
	test rax, rax
	je .L8afc8
	lea r14, [rsp + 352]
	vxorps xmm0, xmm0, xmm0
	mov rdi, r14
	vmovups ymmword ptr [rsp + 560], ymm0
	vzeroupper
	call get_entity_from_handle
	vmovups ymm0, ymmword ptr [r14]
	mov rbx, rax
	mov rax, qword ptr [r14]
	mov rcx, qword ptr [r14 + 8]
	push -1
	pop r15
	lea rdx, [rip + vehicles_data_2ff7f0]
	xor r14d, r14d
.L8ac89:
	cmp r14, 8
	je .L8ada4
	cmp dword ptr [rdx], 0
	je .L8acaf
	mov esi, r15d
	cmp qword ptr [rdx - 16], rax
	jne .L8acb2
	mov esi, r15d
	cmp qword ptr [rdx - 8], rcx
	jne .L8acb2
	jmp .L8b174
.L8acaf:
	mov esi, r14d
.L8acb2:
	test r15d, r15d
	cmovs r15d, esi
	inc r14
	add rdx, 24
	jmp .L8ac89
.L8acc2:
	cmp dword ptr [rdi + 3180], 0
	je .L8ab3d
	mov r15, qword ptr [rdi + 2960]
	lea rdi, [rsp + 64]
	call get_entity_from_handle
	test rax, rax
	je .L8b061
	lea rdi, [rsp + 64]
	call find_model_record
	mov rbx, rax
	jmp .L8b063
.L8acfb:
	cmp r14d, 2
	jb .L8aaba
	cmp eax, edx
	jne .L8aaba
	cmp dword ptr [rip + is_garage_file_loaded], 0
	je .L8aaba
	test ecx, ecx
	je .L8ad2f
	mov eax, r14d
	and ecx, 1
	xor eax, 3
	or ecx, eax
	jne .L8aaba
.L8ad2f:
	mov dword ptr [rip + vehicle_paint_menu_choice], 0
	mov rax, qword ptr [rsp + 32]
	add eax, -11
	cmp eax, -10
	jb .L8aaba
	mov rax, qword ptr [rsp + 32]
	dec eax
	mov ebx, eax
	cmp r14d, 4
	je .L8b4cd
	mov rsi, rax
	cmp r14d, 3
	jne .L8b50e
	mov edi, esi
	call request_garage_car_spawn
	test eax, eax
	jne .L8b501
	mov rax, qword ptr [rip + garage_file_buffer]
	imul rcx, rbx, 1016
	lea rdi, [rip + aAnotherCarIsBe]
	cmp qword ptr [rax + rcx + 16], 0
	lea rax, [rip + aSlotEmpty]
	cmove rdi, rax
	jmp .L8aaad
.L8ada4:
	test r15d, r15d
	setns al
	test rbx, rbx
	setne cl
	test al, cl
	je .L8b047
	lea r14, [rsp + 312]
	mov rdi, rbx
	vmovaps ymmword ptr [rsp + 192], ymm0
	mov rsi, r14
	vzeroupper
	call get_entity_coords_2d
	vbroadcastsd ymm0, qword ptr [rip + long_243378]
	vmovaps xmm1, xmmword ptr [rip + vehicles_block_2c1290]
	lea rsi, [rsp + 464]
	vblendps ymm0, ymm0, ymmword ptr [rsp + 192], 15
	vmovaps xmmword ptr [rsi], xmm1
	vmovsd xmm1, qword ptr [r14]
	vmovaps xmmword ptr [rsp + 192], xmm1
	vmovups ymmword ptr [rsp + 160], ymm0
	vmovss xmm0, dword ptr [rbx + 120]
	vmovsd qword ptr [rsi + 8], xmm1
	vmovss dword ptr [rsi + 16], xmm0
	and dword ptr [rsi + 20], 0
	push 3
	pop rdx
	lea rbx, [rsp + 560]
	mov edi, NATIVE_BLIP_ADD_FOR_COORDS
	mov rcx, rbx
	vzeroupper
	call call_native_guarded
	mov r12, qword ptr [rbx]
	and qword ptr [rbx], 0
	lea rsi, [rsp + 400]
	mov r14d, r12d
	mov qword ptr [rsi], r14
	push 1
	pop rdx
	mov edi, NATIVE_DOES_BLIP_EXIST
	mov rcx, rbx
	call call_native_guarded
	vmovaps xmm0, xmmword ptr [rsp + 192]
	mov edx, dword ptr [rbx]
	lea rdi, [rip + aPvCoordsBlipXE]
	mov rsi, r14
	xor eax, eax
	and edx, 1
	vcvttss2si ecx, xmm0
	vmovshdup xmm0, xmm0
	vcvttss2si r8d, xmm0
	call write_log_line
	test r12d, r12d
	jne .L8aefc
	vmovaps xmm0, xmmword ptr [rsp + 352]
	mov eax, 3576200908
	lea rsi, [rsp + 816]
	lea rbx, [rsp + 560]
	mov qword ptr [rsi], rax
	and qword ptr [rbx], 0
	vmovups xmmword ptr [rsi + 8], xmm0
	vmovss xmm0, dword ptr [rip + vehicles_int_240358]
	vmovups ymmword ptr [rsi + 24], ymm0
	and qword ptr [rsi + 56], 0
	push 8
	pop rdx
	mov edi, NATIVE_BLIP_ADD_FOR_ENTITY
	mov rcx, rbx
	vzeroupper
	call call_native_guarded
	mov r12, qword ptr [rbx]
	lea rdi, [rip + aPvEntityBlipKe]
	xor eax, eax
	mov esi, r12d
	call write_log_line
.L8aefc:
	vmovaps xmm0, xmmword ptr [rsp + 352]
	mov eax, r15d
	lea rcx, [rip + personal_vehicle_blips]
	imul rax, rax, 24
	mov dword ptr [rax + rcx + 16], r12d
	vmovups xmmword ptr [rax + rcx], xmm0
	test r12d, r12d
	je .L8b275
	mov edi, GAME_EB69488
	call read_game_global_pointer
	xor ebx, ebx
	mov r14d, 0
	test rax, rax
	je .L8af4d
	mov eax, dword ptr [rax + 12]
	mov r14d, 4096
	cmp eax, r14d
	cmovb r14d, eax
.L8af4d:
	push 16
	pop r15
.L8af51:
	cmp ebx, r14d
	je .L8b1a2
	mov edi, ebx
	call get_vehicle_pool_entry
	test rax, rax
	je .L8afc4
	cmp dword ptr [rax + 136], 3576200908
	jne .L8afc4
	cmp qword ptr [rax + 192], 0
	jne .L8afc4
	mov eax, dword ptr [rax + 200]
	test eax, eax
	je .L8afc4
	xor ecx, ecx
	mov rdx, r15
.L8af8b:
	cmp rdx, 208
	je .L8afbc
	lea rsi, [rip + personal_vehicle_blips]
	mov esi, dword ptr [rdx + rsi]
	test esi, esi
	setne dil
	shr esi, 8
	cmp esi, ebx
	sete sil
	add rdx, 24
	and sil, dil
	movzx esi, sil
	or ecx, esi
	jmp .L8af8b
.L8afbc:
	test ecx, ecx
	je .L8b1a4
.L8afc4:
	inc ebx
	jmp .L8af51
.L8afc8:
	lea rdi, [rip + aNoVehicle]
	jmp .L8b2d6
.L8afd4:
	mov rax, qword ptr [rdi + 2976]
	or rax, qword ptr [rdi + 2968]
	je .L8aba8
	lea rbx, [rdi + 2968]
	lea rsi, [rsp + 64]
	mov rdi, rbx
	call is_same_handle
	mov rdi, qword ptr [rsp + 192]
	test eax, eax
	jne .L8aba8
	lea r12, [rdi + 2984]
	xor r13d, r13d
	mov r15, r12
.L8b019:
	cmp r13, 8
	je .L8b482
	mov rdi, rbx
	mov rsi, r15
	call is_same_handle
	test eax, eax
	jne .L8b499
	mov rdi, qword ptr [rsp + 192]
	inc r13
	add r15, 24
	jmp .L8b019
.L8b047:
	test rbx, rbx
	lea rax, [rip + aAll8PersonalVe]
	lea rdi, [rip + aVehicleNotFoun]
	cmovne rdi, rax
	jmp .L8b2d6
.L8b061:
	xor ebx, ebx
.L8b063:
	mov rdx, qword ptr [rsp + 192]
	cmp r15, rbx
	je .L8b312
	test r15, r15
	je .L8b0c5
	mov eax, dword ptr [rip + vehicle_primary_color_value]
	mov byte ptr [r15 + 21], al
	mov eax, dword ptr [rdx + 3192]
	mov dword ptr [rip + vehicle_primary_color_value], eax
	cmp byte ptr [r15 + 20], 0
	js .L8b0ac
	mov eax, dword ptr [rip + vehicle_secondary_color_value]
	mov byte ptr [r15 + 20], al
	mov eax, dword ptr [rdx + 3188]
	mov dword ptr [rip + vehicle_secondary_color_value], eax
.L8b0ac:
	cmp byte ptr [r15 + 22], 100
	ja .L8b0c5
	mov eax, dword ptr [rdx + 3196]
	mov dword ptr [rip + vehicle_driving_entity_value], eax
	mov dword ptr [rip + vehicle_driving_saved_value], eax
.L8b0c5:
	test rbx, rbx
	je .L8b305
	mov eax, dword ptr [rip + vehicle_primary_color_value]
	mov dword ptr [rdx + 3192], eax
	movsx eax, byte ptr [rbx + 21]
	mov dword ptr [rip + vehicle_primary_color_value], eax
	movsx eax, byte ptr [rbx + 20]
	test eax, eax
	js .L8b0fe
	mov ecx, dword ptr [rip + vehicle_secondary_color_value]
	mov dword ptr [rdx + 3188], ecx
	mov dword ptr [rip + vehicle_secondary_color_value], eax
.L8b0fe:
	cmp byte ptr [rbx + 22], 100
	ja .L8b305
	lea rsi, [rsp + 64]
	push 2
	pop rdx
	mov edi, NATIVE_GET_VEHICLE_DIRT_LEVEL
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	vmovd xmm0, eax
	mov rdx, qword ptr [rsp + 192]
	mov ecx, dword ptr [rip + vehicle_driving_saved_value]
	vxorps xmm1, xmm1, xmm1
	vucomiss xmm0, xmm1
	mov dword ptr [rdx + 3196], ecx
	jb .L8b2f5
	vmovss xmm1, dword ptr [rip + int_23fd10]
	vucomiss xmm1, xmm0
	jb .L8b2f5
	vmovss xmm1, dword ptr [rip + int_240a00]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x79,0xa9,0x0d,0xcd,0x4f,0x1b,0x00
.else
	.byte 0xc4,0xe2,0x79,0xa9,0x0d,0x12,0x53,0x1b,0x00
.endif
	vcvttss2si eax, xmm1
	jmp .L8b2f9
.L8b174:
	lea rdi, [rip + vehicles_data_252b33]
	vzeroupper
	call translate_text
	mov edi, r14d
	mov rsi, rax
	call remove_vehicle_blip_record
	push 3
	pop rdi
	call play_ui_sound
	lea rdi, [rip + aPersonalVehicl]
	jmp .L8b266
.L8b1a2:
	xor eax, eax
.L8b1a4:
	mov ecx, r12d
	lea rbx, [rsp + 816]
	test eax, eax
	lea r14, [rip + aFromTheCharact]
	mov qword ptr [rbx], rcx
	mov ecx, 3576200908
	cmovne ecx, eax
	lea rax, [rip + aDefaultPersona]
	mov qword ptr [rbx + 8], rcx
	cmove r14, rax
	push 2
	pop rdx
	lea r15, [rsp + 560]
	mov edi, NATIVE_BLIP_SET_TEXT_BY_HASH
	mov rsi, rbx
	mov rcx, r15
	call call_native_guarded
	mov rsi, qword ptr [rbx + 8]
	lea rdi, [rip + aPvNameXS]
	mov rdx, r14
	xor eax, eax
	call write_log_line
	lea rsi, [rsp + 160]
	push 4
	pop rdx
	mov edi, NATIVE_SET_ENTITY_AS_MISSION_ENTITY
	mov rcx, r15
	call call_native_guarded
	lea rbx, [rsp + 352]
	push 3
	pop r14
	push 1
	pop rcx
	mov edi, NATIVE_SET_VEHICLE_HAS_BEEN_OWNED_BY_PLAYER
	mov rsi, rbx
	mov edx, r14d
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	mov edi, NATIVE_SET_VEHICLE_IS_STOLEN
	mov rsi, rbx
	mov edx, r14d
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	mov edi, r14d
	call play_ui_sound
	lea rdi, [rip + aMarkedForThisS]
.L8b266:
	call translate_text
	mov rdi, rax
	call set_game_text_translated
	jmp .L8b2e6
.L8b275:
	lea rsi, [rsp + 160]
	push 4
	pop rdx
	lea rcx, [rsp + 560]
	mov edi, NATIVE_SET_ENTITY_AS_MISSION_ENTITY
	call call_native_guarded
	lea rbx, [rsp + 352]
	push 3
	pop r14
	push 1
	pop rcx
	mov edi, NATIVE_SET_VEHICLE_HAS_BEEN_OWNED_BY_PLAYER
	mov rsi, rbx
	mov edx, r14d
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	mov edi, NATIVE_SET_VEHICLE_IS_STOLEN
	mov rsi, rbx
	mov edx, r14d
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	lea rdi, [rip + aTheGameGaveNoB]
.L8b2d6:
	vzeroupper
	call translate_text
	mov rdi, rax
	call show_refusal_message
.L8b2e6:
	lea rsp, [rbp - 40]
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L8b2f5:
	movzx eax, byte ptr [rbx + 22]
.L8b2f9:
	mov dword ptr [rip + vehicle_driving_entity_value], eax
	mov dword ptr [rip + vehicle_driving_saved_value], eax
.L8b305:
	mov qword ptr [rdx + 2960], rbx
	inc dword ptr [rip + game_native_call_count]
.L8b312:
	lea r12, [rdx + 23]
	xor r15d, r15d
.L8b319:
	mov eax, dword ptr [rdx + 3180]
	cmp r15, rax
	jae .L8ab3d
	imul rbx, r15, 40
	mov al, byte ptr [rdx + rbx + 23]
	test al, al
	je .L8b3a1
	add rbx, rdx
	mov r14d, dword ptr [rip + menu_frame_counter]
	sub r14d, dword ptr [rbx + 16]
	cmp al, 1
	push 8
	pop rax
	push 30
	pop rcx
	cmove eax, ecx
	cmp r14d, eax
	jb .L8b3a1
	mov rdi, rbx
	call get_entity_from_handle
	test rax, rax
	je .L8b395
	cmp r14d, 180
	ja .L8b395
	cmp byte ptr [rax + 48], 2
	mov r13, rax
	jne .L8b395
	mov rsi, qword ptr [rip + vehicle_shared_state]
	mov eax, 2968
	mov rdi, rbx
	add rsi, rax
	call is_same_handle
	test eax, eax
	je .L8b3ad
	cmp dword ptr [rip + is_plate_skip_current_car], 0
	je .L8b3ad
.L8b395:
	mov byte ptr [rbx + 23], 0
.L8b399:
	mov rdx, qword ptr [rsp + 192]
.L8b3a1:
	inc r15
	add r12, 40
	jmp .L8b319
.L8b3ad:
	mov rdi, r13
	call is_entity_vehicle
	mov rdx, qword ptr [rsp + 192]
	test eax, eax
	je .L8b3a1
	cmp byte ptr [rbx + 23], 1
	jne .L8b403
	mov rdi, r13
	lea rsi, [rsp + 816]
	call find_plate_material_data
	test rax, rax
	je .L8b399
	mov edi, NATIVE_RESET_VEHICLE_NUMBER_PLATE_TEXT
	mov rsi, rbx
	push 2
	pop rdx
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	mov byte ptr [rbx + 23], 2
	mov eax, dword ptr [rip + menu_frame_counter]
	mov dword ptr [rbx + 16], eax
	jmp .L8b399
.L8b403:
	mov rsi, r12
.L8b406:
	cmp byte ptr [rsi + 1], 32
	lea rsi, [rsi + 1]
	je .L8b406
	mov rdi, r13
	call set_number_plate_text
	mov rdx, qword ptr [rsp + 192]
	test eax, eax
	je .L8b3a1
	mov byte ptr [rbx + 23], 0
	jmp .L8b3a1
.L8b431:
	and dword ptr [rip + has_unsaved_garage_changes], 0
	call get_old_loader_block
	test rax, rax
	jne .L8a1d7
	mov esi, dword ptr [rip + garage_last_io_kind]
	lea rdi, [rsp + 816]
	call get_garage_file_path
	mov rdi, rax
	mov rsi, r14
	mov edx, 10176
	call write_file_atomically
	test eax, eax
	lea rax, [rip + aWriteError]
	lea rdi, [rip + data_259566]
	cmovs rdi, rax
	jmp .L8a1de
.L8b482:
	mov r13d, dword ptr [rdi + 3176]
	lea eax, [r13 + 1]
	and r13d, 7
	mov dword ptr [rdi + 3176], eax
	jmp .L8b4a1
.L8b499:
	mov rdi, qword ptr [rsp + 192]
.L8b4a1:
	vmovups xmm0, xmmword ptr [rbx]
	mov eax, r13d
	imul rax, rax, 24
	vmovups xmmword ptr [r12 + rax], xmm0
	mov ecx, dword ptr [rip + vehicle_secondary_color_value]
	mov dword ptr [r12 + rax + 16], ecx
	mov ecx, dword ptr [rip + vehicle_primary_color_value]
	mov dword ptr [r12 + rax + 20], ecx
	jmp .L8aba8
.L8b4cd:
	mov rax, qword ptr [rip + garage_file_buffer]
	imul rcx, rbx, 1016
	cmp qword ptr [rax + rcx + 16], 0
	je .L8b55b
	lea rdi, [rax + rcx + 16]
	mov ecx, 1016
	xor eax, eax
	rep stosb byte ptr es:[rdi], al
	mov dword ptr [rip + has_unsaved_garage_changes], 1
	inc dword ptr [rip + garage_list_revision]
.L8b501:
	push 3
	pop rdi
	call play_ui_sound
	jmp .L8aaba
.L8b50e:
	lea rdi, [rsp + 64]
	call save_current_car_to_garage
	jmp .L8aaba
.L8b51d:
	lea ecx, [rax + 22]
	cmp ecx, 22
	ja .L8b75a
	mov edx, 5242881
	bt edx, ecx
	jae .L8b75a
	and dword ptr [rip + garage_io_result_bits], 0
	test eax, eax
	je .L8b755
	cmp eax, -22
	jne .L8b770
	lea rdi, [rip + aLoaderUpdateNe_2]
	jmp .L8a216
.L8b55b:
	lea rdi, [rip + aSlotEmpty]
	jmp .L8aaad
.L8b567:
	mov edx, dword ptr [rip + garage_spawn_kind]
	mov rsi, qword ptr [rip + garage_file_io_request]
	mov rdi, qword ptr [rip + garage_file_buffer]
	mov r9d, dword ptr [rip + vehicle_update_sequence]
	movsxd rcx, edx
.L8b585:
	mov eax, dword ptr [rip + menu_frame_counter]
	mov dword ptr [rip + garage_spawn_request_frame], eax
	imul rax, rcx, 1016
	cmp edx, 10
	lea rcx, [rdi + rax + 16]
	lea rdi, [rip + current_vehicle_handle]
	cmove rcx, rsi
	mov rsi, r14
	movzx r8d, word ptr [rcx + 8]
	add rcx, 16
	call apply_saved_vehicle_parts
	cmp dword ptr [rip + vehicle_update_sequence], 3
	jl .L8a621
	and dword ptr [rip + is_player_handling_changed], 0
	and dword ptr [rip + is_garage_spawn_pending], 0
	xor eax, eax
	cmp dword ptr [rip + player_handling_apply_state], 1
	sete al
	add eax, eax
	mov dword ptr [rip + player_handling_apply_state], eax
	push -9
	pop rcx
	xor eax, eax
	lea r14, [rip + player_handling_vehicle]
.L8b5f7:
	test rcx, rcx
	je .L8b61c
	cmp rcx, -3
	push 100
	pop rdx
	mov rsi, rcx
	cmove edx, eax
	inc rsi
	cmove edx, eax
	mov dword ptr [r14 + 4*rcx + 168], edx
	mov rcx, rsi
	jmp .L8b5f7
.L8b61c:
	movsxd rax, dword ptr [rip + garage_spawn_kind]
	cmp rax, 10
	jne .L8b65f
	mov rax, qword ptr [rip + garage_file_io_request]
	jmp .L8b672
.L8b632:
	cmp ebx, 10
	jb .L89c77
	lea rdi, [rip + taxi_or_vehicle_last_position]
	vzeroupper
	call get_entity_attached_id
	mov dword ptr [rip + int_2ce8e0], eax
	mov dword ptr [rip + int_2ce8d8], 1
	jmp .L8991b
.L8b65f:
	imul rax, rax, 1016
	mov rcx, qword ptr [rip + garage_file_buffer]
	lea rax, [rcx + rax + 16]
.L8b672:
	movzx edx, word ptr [rax + 8]
	movzx ecx, byte ptr [rax + 10]
	lea rsi, [rax + 16]
	lea rdi, [rip + current_vehicle_handle]
	call apply_saved_vehicle_look
	xor r15d, r15d
	mov r12d, 1036
	lea r13, [rip + data_27b4c0]
.L8b69a:
	movsxd rax, dword ptr [rip + garage_spawn_kind]
	cmp rax, 10
	jne .L8b6b0
	mov rax, qword ptr [rip + garage_file_io_request]
	jmp .L8b6c3
.L8b6b0:
	imul rax, rax, 1016
	mov rcx, qword ptr [rip + garage_file_buffer]
	lea rax, [rcx + rax + 16]
.L8b6c3:
	movzx ecx, word ptr [rax + 8]
	cmp r15, rcx
	jae .L8a621
	cmp r15, 249
	ja .L8a621
	mov ebx, dword ptr [rax + 4*r15 + 16]
	mov edi, ebx
	call is_missing_custom_part
	test eax, eax
	je .L8b74d
	bextr eax, ebx, r12d
	cmp eax, 15
	jne .L8b703
	mov dword ptr [rip + is_player_handling_changed], 1
	jmp .L8b74d
.L8b703:
	shl ebx, 20
	sar ebx, 20
	cmp eax, 7
	ja .L8b730
	mov edx, eax
	shl edx, 4
	mov ecx, dword ptr [rdx + r13]
	cmp ebx, ecx
	jl .L8b726
	add rdx, r13
	mov ecx, dword ptr [rdx + 4]
	cmp ebx, ecx
	cmovl ecx, ebx
.L8b726:
	mov dword ptr [r14 + 4*rax + 132], ecx
	jmp .L8b74d
.L8b730:
	cmp eax, 8
	jne .L8b74d
	cmp ebx, -98
	push -99
	pop rax
	cmovl ebx, eax
	cmp ebx, 100
	push 100
	pop rax
	cmovge ebx, eax
	mov dword ptr [rip + vehicles_int_2ffeb4], ebx
.L8b74d:
	inc r15
	jmp .L8b69a
.L8b755:
	mov edi, dword ptr [rbx + 28]
	jmp .L8b773
.L8b75a:
	mov dword ptr [rip + garage_io_result_bits], 1
	lea rdi, [rip + aReadErrorKeptU]
	jmp .L8a216
.L8b770:
	push -1
	pop rdi
.L8b773:
	call check_loaded_garage_file
	jmp .L8a223
	.size update_vehicle_paint_and_flight, . - update_vehicle_paint_and_flight
.endif

// Runs features of the car being driven, such as cruise control and its effects.
.ifndef FROM_C_update_current_vehicle_features
	.section .text.update_current_vehicle_features,"ax",@progbits
	.globl update_current_vehicle_features
	.type update_current_vehicle_features,@function
update_current_vehicle_features:
	mov eax, dword ptr [rip + cruise_control_switch]
	or eax, dword ptr [rip + vehicle_feature_hotkey_mode]
	or eax, dword ptr [rip + vehicles_int_2f546c]
	jne .L9f7fd
	mov rax, qword ptr [rip + current_vehicle_state]
	cmp qword ptr [rax], 0
	jne .L9f7fd
	cmp qword ptr [rax + 8], 0
	je .L9fb0a
.L9f7fd:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 2840
	vxorps xmm0, xmm0, xmm0
	lea rdi, [rbp - 240]
	vmovaps xmmword ptr [rbp - 192], xmm0
	call get_player_ped
	test rax, rax
	je .L9f8d3
	lea rdi, [rbp - 240]
	lea rsi, [rbp - 192]
	call get_ped_vehicle
	test rax, rax
	je .L9f8d3
	lea rdi, [rbp - 192]
	call get_entity_from_handle
	mov rdi, rax
	call is_entity_vehicle
	test eax, eax
	je .L9f8d3
	lea rdi, [rbp - 192]
	call get_entity_from_handle
	test rax, rax
	je .L9f8d3
	mov rdi, rax
	xor esi, esi
	mov r12, rax
	call get_vehicle_seat_occupant
	mov edi, eax
	call get_ped_by_pool_index
	lea rdi, [rbp - 240]
	mov r14, rax
	call get_entity_from_handle
	xor edx, edx
	cmp r14, rax
	lea rsi, [rbp - 192]
	mov rdi, r12
	mov r15, rax
	sete dl
	call update_cruise_control
	mov bl, 1
	cmp r14, r15
	jne .L9f8e8
	lea rsi, [rbp - 192]
	lea rdx, [rbp - 240]
	mov rdi, r12
	call clear_traffic_ahead
	jmp .L9f8e8
.L9f8d3:
	lea rsi, [rbp - 192]
	xor edi, edi
	xor edx, edx
	xor ebx, ebx
	call update_cruise_control
	xor r12d, r12d
.L9f8e8:
	mov eax, dword ptr [rip + vehicle_feature_hotkey_mode]
	test bl, bl
	je .L9faf9
	test eax, eax
	je .L9faf9
	cmp qword ptr [rip + route_arrow_buffer], 0
	je .L9faf9
	cmp dword ptr [rip + is_game_input_blocked], 0
	jne .L9faf9
	test dword ptr [rip + game_blocking_state_flags], 12
	jne .L9faf9
	call read_cpu_timestamp
	mov r14, rax
	mov ecx, dword ptr [rip + menu_frame_counter]
	mov rax, qword ptr [rip + current_vehicle_state]
	sub ecx, dword ptr [rax + 32]
	cmp dword ptr [rip + is_frame_rate_high], 0
	push 10
	pop rdx
	push 20
	pop rsi
	cmove esi, edx
	cmp ecx, esi
	jb .L9f963
	mov ecx, dword ptr [rip + menu_frame_counter]
	mov dword ptr [rax + 32], ecx
	call collect_gps_route_points
.L9f963:
	lea rsi, [rbp - 88]
	mov rdi, r12
	call get_entity_coords_2d
	mov eax, dword ptr [rip + vehicle_feature_hotkey_mode]
	cmp eax, 2
	jne .L9fa20
	mov qword ptr [rbp - 312], r14
	mov qword ptr [rbp - 200], r12
	lea r14, [rbp - 340]
	lea rdx, [rbp - 88]
	vmovss xmm0, dword ptr [GAME_EB9961C]
	mov r13, qword ptr [rip + current_vehicle_state]
	mov rcx, r14
	mov esi, dword ptr [r13 + 28]
	lea r12, [r13 + 52]
	mov rdi, r12
	vmovss dword ptr [rbp - 48], xmm0
	call get_distance_along_route
	vmovss xmm1, dword ptr [r13 + 40]
	vxorps xmm2, xmm2, xmm2
	mov r15, qword ptr [rip + vehicle_feature_data]
	mov al, 1
	vmaxss xmm1, xmm1, dword ptr [r14]
	vucomiss xmm2, xmm0
	mov r14b, 1
	vsubss xmm0, xmm1, xmm0
	vmovss dword ptr [rbp - 56], xmm0
	ja .L9faa7
	vmovss xmm0, dword ptr [rip + int_24033c]
	vmovss xmm1, dword ptr [rbp - 56]
	vucomiss xmm0, xmm1
	jbe .L9fa2e
	vmovss xmm0, dword ptr [r13 + 44]
	vmovss dword ptr [r15 + 960], xmm0
	vmovss xmm1, dword ptr [r13 + 48]
	vmovss dword ptr [r15 + 964], xmm1
	jmp .L9fa56
.L9fa20:
	lea rdi, [rbp - 88]
	call draw_route_markers
	jmp .L9fad2
.L9fa2e:
	vucomiss xmm1, dword ptr [rip + int_240238]
	jbe .L9fa4d
	vmovss xmm0, dword ptr [rip + int_2408bc]
	mov dword ptr [r15 + 960], 1315859240
	jmp .L9fa56
.L9fa4d:
	vmovss xmm0, dword ptr [r15 + 960]
.L9fa56:
	vsubss xmm0, xmm0, dword ptr [r13 + 44]
	call absolute_float_198274
	vmovss xmm1, dword ptr [rip + int_23ffcc]
	vucomiss xmm1, xmm0
	jbe .L9fa93
	vmovss xmm0, dword ptr [r15 + 964]
	vsubss xmm0, xmm0, dword ptr [r13 + 48]
	call absolute_float_198274
	vmovss xmm1, dword ptr [rip + int_23ffcc]
	mov al, 1
	vucomiss xmm1, xmm0
	ja .L9faa7
.L9fa93:
	mov eax, dword ptr [rip + menu_frame_counter]
	sub eax, dword ptr [r15 + 980]
	cmp eax, 60
	jbe .L9fb0b
	xor eax, eax
.L9faa7:
	and dword ptr [r15 + 968], 0
	mov byte ptr [r15 + 117], 0
	and word ptr [r15 + 112], 0
	mov ecx, dword ptr [rip + menu_frame_counter]
	mov dword ptr [r15 + 980], ecx
	test al, al
	je .L9fb21
.L9facb:
	mov r14, qword ptr [rbp - 312]
.L9fad2:
	mov ebx, dword ptr [rip + vehicles_int_2ceca0]
	call read_cpu_timestamp
	mov ecx, dword ptr [rip + vehicles_int_2ceca0]
	add r14, rcx
	sub rax, r14
	push 16
	pop rcx
	cqo
	idiv rcx
	add eax, ebx
	mov dword ptr [rip + vehicles_int_2ceca0], eax
.L9faf9:
	add rsp, 2840
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
.L9fb0a:
	ret
.L9fb0b:
	mov eax, dword ptr [rip + menu_frame_counter]
	mov dword ptr [r15 + 980], eax
	cmp byte ptr [r15 + 112], 0
	sete r14b
.L9fb21:
	vmovss xmm0, dword ptr [rbp - 48]
	vmovss xmm2, dword ptr [rip + int_240a0c]
	xor esi, esi
	vaddss xmm0, xmm0, dword ptr [r15 + 956]
	vaddss xmm1, xmm0, dword ptr [rip + int_2402e4]
	vcmpltss xmm2, xmm2, xmm0
	vblendvps xmm0, xmm0, xmm1, xmm2
	vmovss xmm1, dword ptr [rip + int_23fe10]
	vbroadcastss xmm2, dword ptr [rip + int_24033c]
	vmovss dword ptr [r15 + 956], xmm0
	vmovss xmm0, dword ptr [rbp - 56]
	vaddss xmm4, xmm0, dword ptr [rip + int_23ffc8]
	vmulss xmm0, xmm4, dword ptr [rip + int_240138]
	vminss xmm1, xmm1, xmm0
	vcmpltss xmm0, xmm0, dword ptr [rip + int_24033c]
	vblendvps xmm0, xmm1, xmm2, xmm0
	vmovaps xmmword ptr [rbp - 224], xmm0
	test r14b, r14b
	je .L9fc50
.L9fb9f:
	mov ebx, dword ptr [r13 + 32]
	cmp dword ptr [r15 + 976], ebx
	je .L9fd1d
	vmovss xmm0, dword ptr [r13 + 40]
	vmovss xmm1, dword ptr [rip + int_2401d4]
	vmovss xmm2, dword ptr [rip + int_240500]
	vmovss xmm3, dword ptr [rip + int_240798]
	mov dword ptr [rbp - 44], esi
	mov esi, dword ptr [r13 + 28]
	lea rdx, [rbp - 88]
	lea r13, [rbp - 2880]
	push 104
	pop r8
	vmovss dword ptr [rbp - 80], xmm4
	vxorps xmm4, xmm4, xmm4
	mov rdi, r12
	mov rcx, r13
	vzeroupper
	call sample_route_ahead
	vmovss xmm0, dword ptr [rbp - 80]
	lea rdx, [rbp - 376]
	mov rdi, r13
	mov esi, eax
	mov r14d, eax
	mov dword ptr [r15 + 976], ebx
	vminss xmm0, xmm0, dword ptr [rip + int_240870]
	vmovss dword ptr [rbp - 80], xmm0
	call smooth_route_turns
	test eax, eax
	je .L9fcce
	cmp byte ptr [rbp - 342], 0
	je .La05e2
	cmp byte ptr [r15 + 112], 0
	setne al
	or byte ptr [r15 + 115], al
	xor eax, eax
	jmp .L9fcd6
.L9fc50:
	vmovss xmm0, dword ptr [r15]
	vmovss xmm2, dword ptr [r15 + 4]
	vmovss xmm1, dword ptr [r15 + 20]
	vmovss xmm5, dword ptr [rip + int_23fc14]
	mov r14b, 1
	vsubss xmm3, xmm0, dword ptr [rbp - 88]
	vsubss xmm0, xmm2, dword ptr [rbp - 84]
	vmovss xmm2, dword ptr [r15 + 24]
	vmulss xmm0, xmm0, xmm2
	vfmadd231ss xmm0, xmm1, xmm3
	vucomiss xmm5, xmm0
	vmovss dword ptr [r15 + 28], xmm0
	jae .La0530
	vmovss xmm3, dword ptr [rip + int_2403cc]
	vucomiss xmm3, xmm0
	jbe .La052d
	mov rax, qword ptr [rbp - 200]
	vmulss xmm2, xmm2, dword ptr [rax + 84]
	vfmadd132ss xmm1, xmm2, dword ptr [rax + 80]
	vmovss xmm2, dword ptr [rip + vehicles_int_24058c]
	vucomiss xmm2, xmm1
	seta r14b
	jmp .La0530
.L9fcce:
	mov al, byte ptr [r15 + 114]
	cmp al, 99
	adc al, 0
.L9fcd6:
	mov byte ptr [r15 + 114], al
	mov byte ptr [r15 + 113], 0
.L9fcdf:
	vmovaps xmm0, xmmword ptr [rbp - 224]
	vmovss xmm1, dword ptr [rbp - 80]
	mov esi, dword ptr [r15 + 968]
	add r15, 120
	lea rdx, [rbp - 2880]
	mov ecx, r14d
	mov rdi, r15
	vzeroupper
	call build_route_marker_list
	mov r15, qword ptr [rip + vehicle_feature_data]
	mov esi, dword ptr [rbp - 44]
	mov dword ptr [r15 + 968], eax
.L9fd1d:
	test esi, esi
	je .La0002
	vmovss xmm0, dword ptr [r15 + 24]
	vbroadcastss xmm1, dword ptr [rip + int_2402b4]
	movsx eax, byte ptr [r15 + 32]
	mov r12d, 888
	xor r13d, r13d
	lea rbx, [rbp - 136]
	vxorps xmm0, xmm0, xmm1
	vcvtsi2ss xmm1, xmm15, eax
	vmulss xmm0, xmm0, xmm1
	vmovss dword ptr [rbp - 160], xmm0
	vmulss xmm0, xmm1, dword ptr [r15 + 20]
	vmovss dword ptr [rbp - 52], xmm0
	vmovss xmm0, dword ptr [rip + int_2408d0]
.L9fd70:
	cmp r13, 4
	je .L9fecd
	vmovss xmm2, dword ptr [rip + int_24022c]
	mov eax, r13d
	mov ecx, r13d
	vmovss dword ptr [rbp - 80], xmm0
	mov r14, qword ptr [rip + vehicle_feature_data]
	shr eax
	and ecx, 1
	cmp byte ptr [r15 + 33], 0
	vcvtsi2ss xmm1, xmm15, eax
	vcvtsi2ss xmm0, xmm15, ecx
	vaddss xmm3, xmm1, xmm2
	vaddss xmm2, xmm0, xmm2
	vmulss xmm0, xmm2, dword ptr [rip + int_2408c0]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x61,0xb9,0x05,0x75,0xfe,0x19,0x00
.else
	.byte 0xc4,0xe2,0x61,0xb9,0x05,0xbe,0x01,0x1a,0x00
.endif
	je .L9fe1e
	vaddss xmm0, xmm1, dword ptr [rip + int_240138]
	vmulss xmm2, xmm2, dword ptr [rip + int_24091c]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x79,0xb9,0x15,0x6e,0x03,0x1a,0x00
.else
	.byte 0xc4,0xe2,0x79,0xb9,0x15,0xb3,0x06,0x1a,0x00
.endif
	vaddss xmm0, xmm2, dword ptr [rip + int_23fca8]
	vmovss dword ptr [rbp - 176], xmm2
	vzeroupper
	call cos_approx
	vmulss xmm0, xmm0, dword ptr [rip + int_2407dc]
	vmovss dword ptr [rbp - 44], xmm0
	vmovss xmm0, dword ptr [rbp - 176]
	call cos_approx
	vmulss xmm0, xmm0, dword ptr [rip + int_240584]
	vmovss xmm4, dword ptr [rbp - 176]
	jmp .L9fe2f
.L9fe1e:
	vmovss xmm4, dword ptr [rip + int_240148]
	vxorps xmm1, xmm1, xmm1
	vmovss dword ptr [rbp - 44], xmm1
.L9fe2f:
	vmovss xmm3, dword ptr [rip + int_23ffc8]
	vmovss xmm1, dword ptr [r15 + 20]
	vmovss xmm2, dword ptr [rip + int_24033c]
	lea rdi, [r14 + r12]
	mov rsi, rbx
	vfmadd213ss xmm1, xmm2, dword ptr [r15 + 12]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x61,0x99,0x05,0x1d,0xff,0x19,0x00
.else
	.byte 0xc4,0xe2,0x61,0x99,0x05,0x66,0x02,0x1a,0x00
.endif
	vfmadd231ss xmm1, xmm0, dword ptr [rbp - 160]
	vmovss dword ptr [r14 + r12], xmm1
	vmovss xmm1, dword ptr [r15 + 24]
	vfmadd213ss xmm1, xmm2, dword ptr [r15 + 16]
	vfmadd231ss xmm1, xmm0, dword ptr [rbp - 52]
	vmovss dword ptr [r14 + r12 + 4], xmm1
	vmovss xmm0, dword ptr [r15 + 8]
	vmovss dword ptr [r14 + r12 + 8], xmm0
	movsx eax, byte ptr [r15 + 32]
	vcvtsi2ss xmm0, xmm15, eax
	vmulss xmm0, xmm4, xmm0
	vmovss dword ptr [r14 + r12 + 12], xmm0
	vzeroupper
	call probe_ground_height
	vmovss xmm1, dword ptr [rbp - 80]
	vmovss xmm2, dword ptr [rbp - 44]
	inc r13
	vmovss dword ptr [r14 + r12 + 8], xmm2
	vmaxss xmm0, xmm0, xmm1
	add r12, 16
	jmp .L9fd70
.L9fecd:
	vaddss xmm0, xmm0, dword ptr [rip + vehicles_int_23feb4]
	xor ebx, ebx
	lea r15, [rbp - 104]
	vaddss xmm1, xmm0, dword ptr [rip + int_23fd6c]
	vmovss dword ptr [rbp - 160], xmm0
	vaddss xmm0, xmm0, dword ptr [rip + int_240a0c]
	vmovss dword ptr [rbp - 44], xmm1
	vmovss dword ptr [rbp - 176], xmm0
	vxorps xmm0, xmm0, xmm0
	vmovss dword ptr [rbp - 80], xmm0
	push 1
	pop r12
	lea r13, [rbp - 304]
.L9ff14:
	cmp rbx, 64
	je .L9ffb3
	mov r14, qword ptr [rip + vehicle_feature_data]
	vmovss xmm1, dword ptr [rbp - 44]
	lea rdi, [rbp - 120]
	mov rsi, r15
	mov edx, r12d
	xor ecx, ecx
	mov r8, r13
	xor r9d, r9d
	vmovsd xmm0, qword ptr [r14 + rbx + 888]
	vmovsd qword ptr [rbp - 120], xmm0
	vmovss dword ptr [rbp - 112], xmm1
	vmovss xmm1, dword ptr [rbp - 176]
	vmovsd qword ptr [rbp - 104], xmm0
	vmovss dword ptr [rbp - 96], xmm1
	vzeroupper
	call cast_ray
	test eax, eax
	je .L9ffaa
	vmovss xmm1, dword ptr [rbp - 160]
	vmovss xmm0, dword ptr [rip + int_23fd90]
	vaddss xmm1, xmm1, dword ptr [r14 + rbx + 896]
	vaddss xmm0, xmm0, dword ptr [rbp - 296]
	vaddss xmm1, xmm1, dword ptr [rip + int_23ffd4]
	vsubss xmm0, xmm0, xmm1
	vmovss xmm1, dword ptr [rbp - 80]
	vminss xmm1, xmm0, xmm1
	vmovss dword ptr [rbp - 80], xmm1
.L9ffaa:
	add rbx, 16
	jmp .L9ff14
.L9ffb3:
	vmovss xmm0, dword ptr [rbp - 80]
	xor eax, eax
	mov r15, qword ptr [rip + vehicle_feature_data]
	vucomiss xmm0, dword ptr [rip + int_24022c]
	vaddss xmm0, xmm0, dword ptr [rbp - 160]
	seta al
	mov dword ptr [r15 + 972], eax
	and dword ptr [r15 + 952], 0
	mov eax, 896
.L9ffe8:
	cmp rax, 960
	je .La0002
	vaddss xmm1, xmm0, dword ptr [r15 + rax]
	vmovss dword ptr [r15 + rax], xmm1
	add rax, 16
	jmp .L9ffe8
.La0002:
	vmovss xmm0, dword ptr [rip + int_2407fc]
	mov rax, qword ptr [rip + current_vehicle_state]
	xor ebx, ebx
	vsubss xmm0, xmm0, dword ptr [rbp - 56]
	vmulss xmm0, xmm0, dword ptr [rip + int_240804]
	cmp dword ptr [rax + 824], 2
	sete bl
	vzeroupper
	call smoothstep_unit_198241
	lea rax, [rbx + 2*rbx]
	lea rcx, [rip + vehicles_data_27e414]
	xor edx, edx
	add rax, rcx
.La0042:
	cmp rdx, 3
	je .La006e
	movzx esi, byte ptr [rax + rdx]
	movzx edi, byte ptr [rdx + rcx + 6]
	sub edi, esi
	vcvtsi2ss xmm1, xmm15, esi
	vcvtsi2ss xmm2, xmm15, edi
	vfmadd213ss xmm2, xmm0, xmm1
	vmovss dword ptr [rbp + 4*rdx - 136], xmm2
	inc rdx
	jmp .La0042
.La006e:
	vmovss xmm0, dword ptr [rbp - 48]
	vmovss xmm2, dword ptr [rip + int_24099c]
	vaddss xmm1, xmm0, dword ptr [r15 + 952]
	vdivss xmm0, xmm1, dword ptr [rip + int_240034]
	vucomiss xmm2, xmm1
	vmovss dword ptr [r15 + 952], xmm1
	jbe .La00c3
	vmulss xmm1, xmm1, dword ptr [rip + vehicles_int_240a1c]
	lea rcx, [rip + vehicles_data_242f90]
	vcvttss2si eax, xmm1
	and eax, 7
	movzx eax, byte ptr [rax + rcx]
	vcvtsi2ss xmm1, xmm15, eax
	vmulss xmm1, xmm1, dword ptr [rip + int_240764]
	jmp .La00cb
.La00c3:
	vmovss xmm1, dword ptr [rip + int_23fd10]
.La00cb:
	vmovss dword ptr [rbp - 52], xmm1
	vcvttps2dq xmm1, xmm0
	cmp byte ptr [r15 + 112], 0
	vcvtdq2ps xmm1, xmm1
	vsubss xmm0, xmm0, xmm1
	je .La00fa
	xor eax, eax
	cmp dword ptr [r15 + 972], 0
	sete al
	lea r13, [4*rax - 4]
	jmp .La00fd
.La00fa:
	xor r13d, r13d
.La00fd:
	vmulss xmm0, xmm0, dword ptr [rip + int_24033c]
	vmovss xmm1, dword ptr [rbp - 132]
	vmovss xmm2, dword ptr [rip + int_240254]
	vmovss xmm4, dword ptr [rip + int_240660]
	vmovss xmm5, dword ptr [rip + int_2408c0]
	mov r14d, 2147483648
	vmovss dword ptr [rbp - 124], xmm0
	vmovss xmm0, dword ptr [rbp - 136]
	vsubss xmm3, xmm0, xmm2
	vcvttss2si rcx, xmm0
	vsubss xmm0, xmm1, xmm2
	vcvttss2si rsi, xmm0
	vmovss xmm0, dword ptr [rbp - 128]
	vcvttss2si rax, xmm3
	mov rdx, rcx
	sar rdx, 63
	and rdx, rax
	or rdx, rcx
	vcvttss2si rcx, xmm1
	mov qword ptr [rbp - 336], rdx
	mov rdx, rcx
	vsubss xmm1, xmm0, xmm2
	sar rdx, 63
	vbroadcastss xmm2, dword ptr [rip + int_23fd10]
	and rdx, rsi
	or rdx, rcx
	vcvttss2si rcx, xmm0
	vmovaps xmm0, xmmword ptr [rbp - 224]
	vcvttss2si rax, xmm1
	vmovss xmm1, dword ptr [rip + int_23fd90]
	mov qword ptr [rbp - 328], rdx
	mov rdx, rcx
	sar rdx, 63
	and rdx, rax
	or rdx, rcx
	mov qword ptr [rbp - 320], rdx
	vfmadd231ss xmm1, xmm0, xmm0
	vmovss dword ptr [rbp - 224], xmm1
	vmovss xmm1, dword ptr [rbp - 48]
	vmulss xmm0, xmm1, dword ptr [rip + int_23ffcc]
	vcmpltss xmm1, xmm1, dword ptr [rip + int_240234]
	vblendvps xmm0, xmm2, xmm0, xmm1
	vmovaps xmmword ptr [rbp - 176], xmm0
.La01ed:
	movsxd rax, dword ptr [r15 + 968]
	cmp r13, rax
	jge .L9facb
	mov eax, r13d
	sar eax, 31
	andn eax, eax, r13d
	shl rax, 5
	lea r12, [r15 + rax + 120]
	test r13, r13
	js .La028e
	vmovss xmm0, dword ptr [rbp - 56]
	vmovss xmm1, dword ptr [rip + int_240778]
	vxorps xmm2, xmm2, xmm2
	vsubss xmm0, xmm0, dword ptr [r12 + 24]
	vmulss xmm1, xmm1, dword ptr [r15 + 956]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x79,0xb9,0x0d,0xa8,0x01,0x1a,0x00
.else
	.byte 0xc4,0xe2,0x79,0xb9,0x0d,0xed,0x04,0x1a,0x00
.endif
	vcvttps2dq xmm0, xmm1
	vcvtdq2ps xmm0, xmm0
	vsubss xmm0, xmm1, xmm0
	vucomiss xmm0, dword ptr [rip + int_24099c]
	jbe .La02cd
	vaddss xmm0, xmm0, dword ptr [rip + vehicles_int_240b0c]
	call absolute_float_198274
	vdivss xmm0, xmm0, dword ptr [rip + int_24071c]
	vaddss xmm0, xmm0, dword ptr [rip + int_23fd10]
	call smoothstep_unit_198241
	vmovss xmm5, dword ptr [rip + int_2408c0]
	vmovss xmm4, dword ptr [rip + int_240660]
	vmovaps xmm2, xmm0
	jmp .La02cd
.La028e:
	vmovss xmm1, dword ptr [rbp - 124]
	lea eax, [r13 + 4]
	vmovss xmm3, dword ptr [rip + int_23fd10]
	vcvtsi2ss xmm0, xmm15, eax
	vsubss xmm0, xmm1, xmm0
	vmulss xmm1, xmm0, dword ptr [rip + int_24033c]
	vsubss xmm2, xmm3, xmm0
	vmulss xmm1, xmm1, xmm2
	vcmpltss xmm2, xmm0, xmm3
	vandps xmm1, xmm2, xmm1
	vxorps xmm2, xmm2, xmm2
	vcmpltss xmm0, xmm2, xmm0
	vandps xmm2, xmm0, xmm1
.La02cd:
	mov rax, r13
	shl rax, 4
	lea rbx, [r15 + rax]
	lea rdi, [r15 + rax + 952]
	xor eax, eax
.La02e2:
	cmp rax, 3
	je .La0309
	vmovss xmm0, dword ptr [rbp + 4*rax - 136]
	vsubss xmm1, xmm4, xmm0
	vmulss xmm1, xmm2, xmm1
	vfmadd132ss xmm1, xmm0, xmm5
	vmovss dword ptr [rbp + 4*rax - 120], xmm1
	inc rax
	jmp .La02e2
.La0309:
	test r13, r13
	js .La03fa
	vmovss xmm1, dword ptr [r12 + 4]
	mov rax, qword ptr [rbp - 200]
	vmovss xmm0, dword ptr [r12]
	vsubss xmm1, xmm1, dword ptr [rbp - 84]
	vsubss xmm0, xmm0, dword ptr [rbp - 88]
	vmulss xmm1, xmm1, dword ptr [rax + 84]
	vfmadd231ss xmm1, xmm0, dword ptr [rax + 80]
	vxorps xmm0, xmm0, xmm0
	vucomiss xmm1, xmm0
	jbe .La0374
	mov rdi, r12
	lea rsi, [rbp - 88]
	vmovaps xmmword ptr [rbp - 80], xmm2
	call get_flat_distance_squared
	vmovss xmm1, dword ptr [rbp - 224]
	vmovss xmm3, dword ptr [rip + int_23fd10]
	vmovaps xmm2, xmmword ptr [rbp - 80]
	vcmpltss xmm0, xmm1, xmm0
	vandps xmm0, xmm0, xmm3
.La0374:
	mov eax, dword ptr [r12 + 12]
	mov rdi, r12
	lea rsi, [rbp - 304]
	lea rdx, [rbp - 120]
	xor eax, r14d
	mov dword ptr [rbp - 304], eax
	mov eax, dword ptr [r12 + 16]
	xor eax, r14d
	mov dword ptr [rbp - 300], eax
	mov eax, dword ptr [r12 + 20]
	xor eax, r14d
	mov dword ptr [rbp - 296], eax
	vmovss xmm1, dword ptr [r12 + 28]
	vsubss xmm0, xmm0, xmm1
	vfmadd132ss xmm0, xmm1, dword ptr [rbp - 176]
	vmovss xmm1, dword ptr [rip + int_23ff64]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x71,0x99,0x15,0xaf,0x05,0x1a,0x00
.else
	.byte 0xc4,0xe2,0x71,0x99,0x15,0xf0,0x08,0x1a,0x00
.endif
	vxorps xmm1, xmm1, xmm1
	vmovss dword ptr [r12 + 28], xmm0
	vmulss xmm3, xmm2, xmm0
	vmovss xmm0, dword ptr [rip + int_23fca8]
	vmovss xmm2, dword ptr [rip + int_240354]
	call queue_route_arrow
	jmp .La050e
.La03fa:
	vmovsd xmm0, qword ptr [r15 + 20]
	vmovaps xmmword ptr [rbp - 80], xmm2
	lea rsi, [rbp - 104]
	lea rdx, [rbp - 120]
	vmovsd qword ptr [rbp - 104], xmm0
	vmovaps xmmword ptr [rbp - 160], xmm0
	and dword ptr [rbp - 96], 0
	vmovss xmm0, dword ptr [rbp - 52]
	vmulss xmm3, xmm0, dword ptr [r15 + 108]
	vmovss xmm0, dword ptr [rip + int_240138]
	vmovss xmm1, dword ptr [rbx + 964]
	vfmadd213ss xmm0, xmm2, xmm0
	vmovss xmm2, dword ptr [rip + int_23fd78]
	vmovss dword ptr [rbp - 44], xmm3
	vmulss xmm3, xmm0, xmm3
	vxorps xmm0, xmm0, xmm0
	call queue_route_arrow
	vmovss xmm2, dword ptr [rbp - 44]
	vmovaps xmm1, xmmword ptr [rbp - 80]
	vmulss xmm0, xmm1, xmm2
	vucomiss xmm0, dword ptr [rip + int_2403e8]
	jbe .La050e
	vxorps xmm0, xmm0, xmm0
	mov rax, qword ptr [rbp - 336]
	mov edi, NATIVE_DRAW_LIGHT_WITH_RANGE
	lea rsi, [rbp - 304]
	vmovaps xmmword ptr [rbp - 304], xmm0
	vmulss xmm0, xmm1, dword ptr [rip + int_2403d0]
	vbroadcastss xmm1, dword ptr [rip + int_23ff74]
	mov qword ptr [rbp - 288], rax
	mov rax, qword ptr [rbp - 328]
	mov qword ptr [rbp - 280], rax
	mov rax, qword ptr [rbp - 320]
	vmulss xmm0, xmm0, xmm2
	mov qword ptr [rbp - 272], rax
	mov qword ptr [rbp - 264], 1088421888
	vmovd eax, xmm0
	mov qword ptr [rbp - 256], rax
	vmovsd xmm0, qword ptr [rbx + 952]
	vfmadd231ps xmm0, xmm1, xmmword ptr [rbp - 160]
	vmovss xmm1, dword ptr [rbx + 960]
	vmovlhps xmm0, xmm0, xmm1
	vmovaps xmmword ptr [rbp - 304], xmm0
	push 7
	pop rdx
	call call_native_no_result_buffer
.La050e:
	vmovss xmm4, dword ptr [rip + int_240660]
	vmovss xmm5, dword ptr [rip + int_2408c0]
	mov r15, qword ptr [rip + vehicle_feature_data]
	inc r13
	jmp .La01ed
.La052d:
	xor r14d, r14d
.La0530:
	or r14b, byte ptr [r15 + 115]
	mov byte ptr [r15 + 115], r14b
	jne .La0545
	cmp byte ptr [r15 + 116], 0
	je .La0612
.La0545:
	vmovss xmm0, dword ptr [rbp - 48]
	mov al, 1
	vmulss xmm1, xmm0, dword ptr [rip + int_2403d0]
	vxorps xmm0, xmm0, xmm0
.La0558:
	vmovss xmm2, dword ptr [r15 + 108]
	vsubss xmm3, xmm0, xmm2
	vminss xmm0, xmm1, dword ptr [rip + int_23fd10]
	vfmadd213ss xmm0, xmm3, xmm2
	vmovss dword ptr [r15 + 108], xmm0
	test al, al
	je .L9fb9f
	vucomiss xmm0, dword ptr [rip + int_2403c8]
	ja .L9fb9f
	test r14b, r14b
	je .La05a8
	mov eax, dword ptr [r15 + 32]
	mov dword ptr [r15 + 104], eax
	vmovups ymm0, ymmword ptr [r15]
	vmovups ymmword ptr [r15 + 72], ymm0
	mov byte ptr [r15 + 117], 1
.La05a8:
	mov byte ptr [r15 + 112], 0
	cmp byte ptr [r15 + 116], 0
	je .L9fb9f
	cmp byte ptr [r15 + 113], 0
	je .L9fb9f
	push 1
	pop rbx
	mov rdi, r15
	vmovss dword ptr [rbp - 80], xmm4
	vzeroupper
	call reset_route_marker_blend
	vmovss xmm4, dword ptr [rbp - 80]
	mov esi, ebx
	jmp .L9fb9f
.La05e2:
	mov byte ptr [r15 + 114], 0
	mov r12b, byte ptr [r15 + 112]
	test r12b, r12b
	je .La064c
	lea rsi, [rbp - 376]
	mov rdi, r15
	call are_route_markers_close
	test eax, eax
	je .La066b
	xor eax, eax
	mov byte ptr [r15 + 116], al
	mov byte ptr [r15 + 113], al
	jmp .L9fcdf
.La0612:
	mov cl, byte ptr [r15 + 114]
	cmp cl, 8
	setae al
	vucomiss xmm0, dword ptr [rip + int_240664]
	seta dl
	or dl, al
	je .La0692
	vmovss xmm0, dword ptr [rbp - 48]
	mov al, 1
	vmulss xmm1, xmm0, dword ptr [rip + int_2405d4]
	vxorps xmm0, xmm0, xmm0
	cmp cl, 7
	ja .La0558
	jmp .La0737
.La064c:
	cmp byte ptr [r15 + 117], 0
	je .La066b
	lea rdi, [r15 + 72]
	lea rsi, [rbp - 376]
	call are_route_markers_close
	test eax, eax
	jne .L9fcdf
.La066b:
	mov bl, byte ptr [r15 + 113]
	test bl, bl
	je .La06c2
	lea rdi, [r15 + 36]
	lea rsi, [rbp - 376]
	call are_route_markers_close
	inc bl
	test eax, eax
	movzx ecx, bl
	push 1
	pop rax
	cmovne eax, ecx
	jmp .La06c4
.La0692:
	vaddss xmm0, xmm0, dword ptr [rip + int_2409a8]
	vmovss dword ptr [rbp - 80], xmm4
	vdivss xmm0, xmm0, dword ptr [rip + int_24007c]
	call smoothstep_unit_198241
	vucomiss xmm0, dword ptr [rip + int_2403f0]
	jbe .La0723
	vmovss xmm4, dword ptr [rbp - 80]
	xor esi, esi
	jmp .La0743
.La06c2:
	mov al, 1
.La06c4:
	mov byte ptr [r15 + 113], al
	vmovups ymm0, ymmword ptr [rbp - 376]
	vmovups ymmword ptr [r15 + 36], ymm0
	mov ecx, dword ptr [rbp - 344]
	mov dword ptr [r15 + 68], ecx
	test r12b, r12b
	je .La0705
	mov cl, 1
	cmp al, 2
	ja .La06fc
	vmovss xmm0, dword ptr [rip + int_23ff7c]
	vucomiss xmm0, dword ptr [r15 + 28]
	seta cl
.La06fc:
	or byte ptr [r15 + 116], cl
	jmp .L9fcdf
.La0705:
	cmp al, 2
	jb .L9fcdf
	mov rdi, r15
	vzeroupper
	call reset_route_marker_blend
	push 1
	pop rax
	mov dword ptr [rbp - 44], eax
	jmp .L9fcdf
.La0723:
	vmovss xmm1, dword ptr [rbp - 48]
	vmovss xmm4, dword ptr [rbp - 80]
	xor esi, esi
	vmulss xmm1, xmm1, dword ptr [rip + int_2405d4]
.La0737:
	vmovss xmm2, dword ptr [r15 + 108]
	vucomiss xmm2, xmm0
	jbe .La074e
.La0743:
	vmovss dword ptr [r15 + 108], xmm0
	jmp .L9fb9f
.La074e:
	xor eax, eax
	jmp .La0558
	.size update_current_vehicle_features, . - update_current_vehicle_features
.endif

// Unsure: applies a chosen 1 to 7 mode to the current vehicle and sets flags on it.
.ifndef FROM_C_update_vehicle_surface_effect
	.section .text.update_vehicle_surface_effect,"ax",@progbits
	.globl update_vehicle_surface_effect
	.type update_vehicle_surface_effect,@function
update_vehicle_surface_effect:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 88
	test edi, edi
	sete al
	test sil, 85
	setne cl
	xor ebx, ebx
	or cl, al
	jne .La962a
	cmp dword ptr [rip + vehicle_surface_effect_choice], 0
	jle .La962a
	mov eax, dword ptr [rip + vehicle_surface_effect_choice]
	cmp eax, 7
	jg .La962a
	mov ebx, dword ptr [rip + vehicle_surface_effect_choice]
.La962a:
	test ebx, ebx
	jne .La963c
	cmp qword ptr [rip + vehicles_data_2f9178], 0
	je .La9bc2
.La963c:
	vxorps xmm0, xmm0, xmm0
	vmovaps xmmword ptr [rbp - 80], xmm0
	test ebx, ebx
	je .La9693
	lea rdi, [rbp - 128]
	call get_player_ped
	test rax, rax
	je .La9693
	lea rdi, [rbp - 128]
	lea rsi, [rbp - 80]
	call get_ped_vehicle
	test rax, rax
	je .La9693
	lea rdi, [rbp - 80]
	call get_entity_from_handle
	test rax, rax
	je .La9693
	mov rdi, rax
	mov r14, rax
	call is_entity_vehicle
	test eax, eax
	je .La9696
	mov rdi, r14
	call get_ped_weapon_value_1b9d0d
	mov r15, rax
	jmp .La9699
.La9693:
	xor r14d, r14d
.La9696:
	xor r15d, r15d
.La9699:
	mov rax, qword ptr [rip + vehicles_data_2f9178]
	test rax, rax
	je .La97b1
	test ebx, ebx
	setne cl
	cmp r15, rax
	sete al
	and al, cl
	cmp al, 1
	jne .La96d8
	mov rax, qword ptr [rbp - 80]
	cmp rax, qword ptr [rip + vehicles_block_2f9168]
	jne .La96d8
	mov rax, qword ptr [rbp - 72]
	cmp rax, qword ptr [rip + vehicles_data_2f9170]
	je .La97b1
.La96d8:
	mov qword ptr [rbp - 56], r14
	lea r14, [rip + vehicles_block_2f9168]
	mov rdi, r14
	call get_entity_from_handle
	mov rdi, rax
	mov r12, rax
	call get_ped_weapon_value_1b9d0d
	mov r13, qword ptr [rip + vehicles_data_2f9178]
	cmp rax, r13
	jne .La9791
	cmp dword ptr [rip + is_surface_effect_engaged], 0
	mov qword ptr [rbp - 96], rbx
	je .La9728
	mov rdi, r12
	call get_weapon_info_pointer
	mov r13, qword ptr [rip + vehicles_data_2f9178]
	mov qword ptr [rbp - 48], rax
	jmp .La9730
.La9728:
	mov qword ptr [rbp - 48], 0
.La9730:
	xor ebx, ebx
	lea r12, [rip + vehicles_data_2438a8]
.La9739:
	cmp rbx, 8
	je .La9770
	mov esi, dword ptr [rbx + r12]
	mov rdi, r13
	call find_parameter_entry
	test rax, rax
	je .La976a
	vmovss xmm0, dword ptr [rax]
	vucomiss xmm0, dword ptr [rbx + r14 + 44]
	jne .La976a
	jp .La976a
	vmovss xmm0, dword ptr [rbx + r14 + 36]
	vmovss dword ptr [rax], xmm0
.La976a:
	add rbx, 4
	jmp .La9739
.La9770:
	mov rax, qword ptr [rbp - 48]
	mov rbx, qword ptr [rbp - 96]
	test rax, rax
	je .La9791
	vmovss xmm0, dword ptr [rip + vehicles_data_2f919c]
	mov rax, qword ptr [rax + 104]
	vmovss dword ptr [rax + 536], xmm0
.La9791:
	mov r14, qword ptr [rbp - 56]
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [rip + vehicles_data_2f91a0], ymm0
	vmovups ymmword ptr [rip + vehicles_block_2f9188], ymm0
	vmovups ymmword ptr [rip + vehicles_block_2f9168], ymm0
.La97b1:
	test r15, r15
	je .La9bc2
	mov r13d, dword ptr [GAME_EB99610]
	mov rax, qword ptr [rbp - 80]
	cmp qword ptr [rip + vehicles_data_2f9180], r15
	jne .La97ed
	cmp qword ptr [rip + vehicles_block_2f9168], rax
	jne .La97ed
	mov rcx, qword ptr [rip + vehicles_data_2f9170]
	cmp rcx, qword ptr [rbp - 72]
	jne .La97ed
	mov eax, dword ptr [rip + vehicles_block_2f9188]
	jmp .La9810
.La97ed:
	mov qword ptr [rip + vehicles_data_2f9180], r15
	mov qword ptr [rip + vehicles_block_2f9168], rax
	mov rax, qword ptr [rbp - 72]
	mov qword ptr [rip + vehicles_data_2f9170], rax
	mov eax, r13d
	mov dword ptr [rip + vehicles_block_2f9188], r13d
.La9810:
	mov ecx, r13d
	sub ecx, eax
	cmp ecx, 1000
	jb .La9bc2
	mov rdi, r14
	vzeroupper
	call get_weapon_info_pointer
	mov r12, rax
	push 16
	pop rsi
	mov rdi, r14
	call get_entity_extension
	mov qword ptr [rbp - 112], rax
	push 46
	pop rsi
	mov rdi, r14
	call get_entity_extension
	mov qword ptr [rbp - 48], r12
	test r12, r12
	je .La9974
	movsxd rcx, ebx
	lea r12, [rip + vehicles_data_2841e0]
	mov qword ptr [rbp - 88], rax
	imul rcx, rcx, 12
	add r12, rcx
	mov qword ptr [rbp - 64], r12
	test ebx, ebx
	je .La9912
	vmovss xmm0, dword ptr [r12]
	mov dword ptr [rbp - 100], r13d
	mov r13, qword ptr [rip + vehicles_data_2f9178]
	mov qword ptr [rbp - 96], rbx
	xor r12d, r12d
	lea r14, [rip + vehicles_data_2438a8]
	lea rbx, [rip + vehicles_block_2f9168]
	vmulss xmm0, xmm0, dword ptr [rip + vehicles_int_23fec0]
	vmovss dword ptr [rbp - 56], xmm0
.La98aa:
	cmp r12, 8
	je .La98ff
	mov esi, dword ptr [r12 + r14]
	mov rdi, r15
	call find_parameter_entry
	vmovss xmm0, dword ptr [rip + vehicles_int_23fec0]
	test r12, r12
	je .La98ce
	vmovss xmm0, dword ptr [rbp - 56]
.La98ce:
	test rax, rax
	je .La98f9
	vmovss xmm1, dword ptr [rax]
	cmp r13, r15
	jne .La98e7
	vucomiss xmm1, dword ptr [r12 + rbx + 44]
	jne .La98e7
	jnp .La98ee
.La98e7:
	vmovss dword ptr [r12 + rbx + 36], xmm1
.La98ee:
	vmovss dword ptr [r12 + rbx + 44], xmm0
	vmovss dword ptr [rax], xmm0
.La98f9:
	add r12, 4
	jmp .La98aa
.La98ff:
	mov rbx, qword ptr [rbp - 96]
	mov r12, qword ptr [rbp - 64]
	mov r13d, dword ptr [rbp - 100]
	mov qword ptr [rip + vehicles_data_2f9178], r15
.La9912:
	mov rax, qword ptr [rbp - 48]
	mov rax, qword ptr [rax + 104]
	vmovss xmm0, dword ptr [rax + 532]
	mov r15, rax
	vmovss dword ptr [rbp - 56], xmm0
	vmovss xmm0, dword ptr [rax + 944]
	vmovss dword ptr [rbp - 48], xmm0
	mov r14d, dword ptr [rax + 520]
	call get_random_number
	vmovss xmm2, dword ptr [rbp - 56]
	vucomiss xmm2, dword ptr [rip + int_240764]
	jbe .La998d
	mov cl, byte ptr [r12 + 8]
	mov r8, qword ptr [rbp - 88]
	movabs rax, 4294967296
	xor r12d, r12d
	mov qword ptr [rip + vehicles_long_2f91a8], rax
	jmp .La9a56
.La9974:
	and qword ptr [rip + vehicles_long_2f91b0], 0
	vxorps xmm0, xmm0, xmm0
	vmovups xmmword ptr [rip + vehicles_data_2f91a0], xmm0
	jmp .La9bc2
.La998d:
	vxorps xmm0, xmm0, xmm0
	vucomiss xmm0, xmm2
	jb .La99e2
	cmp dword ptr [rip + vehicles_data_2f91ac], 0
	je .La99e2
	movzx ecx, byte ptr [r12 + 9]
	and dword ptr [rip + vehicles_data_2f91ac], 0
	vmovss xmm1, dword ptr [rip + int_23fd10]
	vminss xmm1, xmm1, dword ptr [rbp - 48]
	add ecx, r13d
	mov dword ptr [rip + vehicles_data_2f91a4], ecx
	movzx ecx, byte ptr [r12 + 8]
	vcvtsi2ss xmm0, xmm15, ecx
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x79,0xa9,0x0d,0x62,0x67,0x19,0x00
.else
	.byte 0xc4,0xe2,0x79,0xa9,0x0d,0xa7,0x6a,0x19,0x00
.endif
	vcvttss2si edx, xmm1
	mov dword ptr [rip + vehicles_long_2f91a8], edx
	jmp .La99ed
.La99e2:
	mov edx, dword ptr [rip + vehicles_long_2f91a8]
	mov cl, byte ptr [r12 + 8]
.La99ed:
	mov r8, qword ptr [rbp - 88]
	movzx esi, cl
	cmp edx, esi
	jle .La9a00
	mov edx, esi
	mov dword ptr [rip + vehicles_long_2f91a8], esi
.La9a00:
	xor r12d, r12d
	test edx, edx
	jle .La9a56
	cmp r13d, dword ptr [rip + vehicles_data_2f91a4]
	js .La9a56
	mov esi, ebx
	and esi, -2
	cmp esi, 6
	je .La9a32
	vmovss xmm0, dword ptr [rbp - 48]
	vucomiss xmm0, dword ptr [rip + int_240764]
	ja .La9a32
	and dword ptr [rip + vehicles_long_2f91a8], 0
	jmp .La9a56
.La9a32:
	dec edx
	mov dword ptr [rip + vehicles_long_2f91a8], edx
	mov rdx, qword ptr [rbp - 64]
	movzx esi, byte ptr [rdx + 9]
	xor edx, edx
	add r13d, esi
	div esi
	add edx, r13d
	mov dword ptr [rip + vehicles_data_2f91a4], edx
	push 1
	pop r12
.La9a56:
	cmp dword ptr [rip + vehicles_long_2f91b0], 0
	je .La9ac0
	cmp r14d, dword ptr [rip + vehicles_data_2f91a0]
	je .La9ac0
	vmovss xmm0, dword ptr [rip + int_240858]
	vucomiss xmm0, dword ptr [rbp - 48]
	push 4
	pop rax
	jae .La9abd
	vxorps xmm0, xmm0, xmm0
	vucomiss xmm2, xmm0
	ja .La9abd
	test cl, cl
	je .La9abd
	lea ecx, [rbx - 8]
	mov eax, 516
	cmp ecx, -2
	jb .La9abd
	mov rax, qword ptr [rbp - 64]
	movzx ecx, byte ptr [rax + 10]
	mov eax, dword ptr [rip + vehicles_data_2f91b4]
	inc eax
	mov dword ptr [rip + vehicles_data_2f91b4], eax
	cdq
	idiv ecx
	xor eax, eax
	test edx, edx
	sete al
	shl eax, 9
	add eax, 516
.La9abd:
	or r12d, eax
.La9ac0:
	mov dword ptr [rip + vehicles_data_2f91a0], r14d
	mov dword ptr [rip + vehicles_long_2f91b0], 1
	test ebx, ebx
	je .La9b17
	vmovss xmm0, dword ptr [rip + int_23ff64]
	vucomiss xmm0, dword ptr [r15 + 536]
	jbe .La9b17
	cmp dword ptr [rip + is_surface_effect_engaged], 0
	jne .La9b0c
	mov dword ptr [rip + is_surface_effect_engaged], 1
	vmovss xmm0, dword ptr [r15 + 536]
	vmovss dword ptr [rip + vehicles_data_2f919c], xmm0
.La9b0c:
	mov dword ptr [r15 + 536], 1058642330
.La9b17:
	mov r14, qword ptr [rbp - 112]
	mov r13, r15
	mov r15, r8
	mov rdi, r14
	call is_valid_pointer
	test eax, eax
	je .La9b36
	mov eax, dword ptr [r14 + 212]
	jmp .La9b38
.La9b36:
	xor eax, eax
.La9b38:
	vmovss xmm0, dword ptr [rbp - 56]
	cmp ebx, 4
	jl .La9b75
	vucomiss xmm0, dword ptr [rip + int_240138]
	jbe .La9b75
	mov ecx, dword ptr [rip + surface_effect_last_value]
	cmp eax, ecx
	jle .La9b75
	test ecx, ecx
	jle .La9b75
	vmovss xmm0, dword ptr [rbp - 48]
	vucomiss xmm0, dword ptr [rip + int_240138]
	jbe .La9b75
	mov ecx, dword ptr [rip + menu_frame_counter]
	mov dword ptr [rip + surface_effect_active_at], ecx
.La9b75:
	mov dword ptr [rip + surface_effect_last_value], eax
	test r12b, 1
	je .La9ba5
	mov rax, qword ptr [rbp - 64]
	vmovss xmm0, dword ptr [rax + 4]
	vucomiss xmm0, dword ptr [rbp - 48]
	jbe .La9b9a
	vmovss dword ptr [r13 + 944], xmm0
.La9b9a:
	mov dword ptr [r13 + 1120], 0
.La9ba5:
	and r12d, 1536
	je .La9bc2
	mov rdi, r15
	call is_valid_pointer
	test eax, eax
	je .La9bc2
	lock
	or dword ptr [r15 + 596], r12d
.La9bc2:
	add rsp, 88
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
	.size update_vehicle_surface_effect, . - update_vehicle_surface_effect
.endif

// Changes the game's burnout values and puts them back when switched off.
.ifndef FROM_C_update_burnout_tuning
	.section .text.update_burnout_tuning,"ax",@progbits
	.globl update_burnout_tuning
	.type update_burnout_tuning,@function
update_burnout_tuning:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 104
	cmp dword ptr [rip + int_2f4b5c], 0
	je .Lad8b1
	cmp dword ptr [rip + integrity_block_frame], 0
	sete bl
	jmp .Lad8b3
.Lad8b1:
	xor ebx, ebx
.Lad8b3:
	test bl, bl
	jne .Lad8c4
	cmp dword ptr [rip + is_burnout_tuning_applied], 0
	jne .Lad8c4
	xor eax, eax
	jmp .Lad8ce
.Lad8c4:
	mov edi, 37821276
	call get_model_info_by_hash
.Lad8ce:
	mov rcx, rax
	cmp rax, qword ptr [rip + vehicles_long_2f63d8]
	je .Lad8eb
	and dword ptr [rip + is_burnout_tuning_applied], 0
	and qword ptr [rip + vehicles_long_2f63d8], 0
	xor ecx, ecx
.Lad8eb:
	test rax, rax
	setne dl
	test rcx, rcx
	jne .Lada96
	and dl, bl
	je .Lada96
	mov qword ptr [rip + vehicles_long_2f63d8], rax
	vxorps xmm0, xmm0, xmm0
	xor eax, eax
	vmovaps xmmword ptr [rbp - 144], xmm0
.Lad917:
	cmp rax, 3
	je .Ladaf5
	lea rcx, [rip + vehicles_data_27e8a0]
	mov qword ptr [rbp - 72], rax
	mov edi, dword ptr [rcx + 4*rax]
	call get_model_info_by_hash
	test rax, rax
	je .Lada8a
	xor edx, edx
	mov qword ptr [rbp - 80], rax
.Lad943:
	movzx ecx, word ptr [rax + 64]
	cmp rdx, rcx
	jae .Lada8a
	mov rcx, qword ptr [rax + 56]
	mov rcx, qword ptr [rcx + 8*rdx]
	mov r12, qword ptr [rcx + 88]
	mov r13, qword ptr [rcx + 48]
	movzx esi, byte ptr [r12 + 387]
	and esi, 1
	test rdx, rdx
	je .Lad979
	test esi, esi
	je .Lada82
.Lad979:
	mov r15, qword ptr [rcx + 80]
	vmovss xmm0, dword ptr [r15 + 736]
	vucomiss xmm0, dword ptr [r15 + 748]
	jne .Lada82
	jp .Lada82
	lea rbx, [r15 + 736]
	xor r14d, r14d
	mov qword ptr [rbp - 64], rsi
	mov qword ptr [rbp - 88], rdx
.Lad9ad:
	cmp r14, 12
	je .Lad9cc
	vmovss xmm0, dword ptr [rbx + r14]
	lea rdi, [rbx + r14]
	vaddss xmm0, xmm0, xmm0
	call override_float_with_backup
	add r14, 4
	jmp .Lad9ad
.Lad9cc:
	add r15, 72
	mov rdi, r15
	call scale_all_entry_distances
	mov rdi, r13
	call is_valid_pointer
	test eax, eax
	je .Lada36
	xor ebx, ebx
	mov qword ptr [rbp - 56], r12
	mov qword ptr [rbp - 48], r13
.Lad9ee:
	movzx eax, word ptr [r13 + 24]
	cmp rbx, rax
	jae .Lada36
	mov r13, qword ptr [r13 + 16]
	imul r12, rbx, 24
	xor r14d, r14d
	mov r15, qword ptr [r13 + r12]
.Lada08:
	movzx eax, word ptr [r13 + r12 + 8]
	cmp r14, rax
	jae .Lada29
	mov esi, dword ptr [r13 + r12 + 16]
	mov rdi, r15
	call scale_entry_distances
	inc r14
	add r15, 48
	jmp .Lada08
.Lada29:
	mov r12, qword ptr [rbp - 56]
	mov r13, qword ptr [rbp - 48]
	inc rbx
	jmp .Lad9ee
.Lada36:
	mov rax, qword ptr [rbp - 64]
	cmp r12, qword ptr [rbp + 8*rax - 144]
	je .Lada6e
	xor ebx, ebx
.Lada46:
	movzx eax, word ptr [r12 + 400]
	cmp rbx, rax
	jae .Lada6e
	mov rax, qword ptr [r12 + 392]
	mov rdi, qword ptr [rax + 8*rbx]
	add rdi, 8
	call scale_all_entry_distances
	inc rbx
	jmp .Lada46
.Lada6e:
	mov rax, qword ptr [rbp - 64]
	mov rdx, qword ptr [rbp - 88]
	mov qword ptr [rbp + 8*rax - 144], r12
	mov rax, qword ptr [rbp - 80]
.Lada82:
	inc rdx
	jmp .Lad943
.Lada8a:
	mov rax, qword ptr [rbp - 72]
	inc rax
	jmp .Lad917
.Lada96:
	test rcx, rcx
	sete al
	or al, bl
	jne .Ladbfe
	mov edi, GAME_EB7DFA0
	call read_game_global_pointer
	mov edi, GAME_EB7DFB8
	mov qword ptr [rbp - 48], rax
	call read_game_global_pointer
	mov edx, dword ptr [rip + is_burnout_tuning_applied]
	mov r14, rax
	mov rax, qword ptr [rip + burnout_float_backup]
	lea ecx, [rdx - 1]
	shl rdx, 4
.Ladad3:
	test rdx, rdx
	je .Ladb0e
	mov dword ptr [rip + is_burnout_tuning_applied], ecx
	dec ecx
	vmovss xmm0, dword ptr [rax + rdx - 8]
	mov rsi, qword ptr [rax + rdx - 16]
	add rdx, -16
	vmovss dword ptr [rsi], xmm0
	jmp .Ladad3
.Ladaf5:
	mov esi, dword ptr [rip + is_burnout_tuning_applied]
	lea rdi, [rip + aBurnoutsUValue]
	xor eax, eax
	call write_log_line
	jmp .Ladbfe
.Ladb0e:
	cmp qword ptr [rbp - 48], 0
	je .Ladbe8
	xor edx, edx
	lea r15, [rip + vehicles_data_27e8a0]
	lea r13, [rbp - 144]
.Ladb29:
	test r14, r14
	je .Ladbe8
	cmp edx, 511
	ja .Ladbe8
	mov rcx, qword ptr [rbp - 48]
	mov eax, edx
	mov qword ptr [rbp - 56], rdx
	shr eax, 3
	movzx eax, byte ptr [rcx + rax + 1088]
	mov ecx, edx
	and ecx, 7
	bt eax, ecx
	jae .Ladb62
	mov rbx, qword ptr [r14]
	jmp .Ladb64
.Ladb62:
	xor ebx, ebx
.Ladb64:
	mov rdi, rbx
	call is_valid_pointer
	test eax, eax
	je .Ladbd6
	xor r12d, r12d
.Ladb73:
	cmp r12, 12
	je .Ladbd6
	mov eax, dword ptr [rbx + 560]
	cmp eax, dword ptr [r12 + r15]
	jne .Ladbd0
	vxorps xmm0, xmm0, xmm0
	mov edi, NATIVE_REMOVE_PARTICLE_FX_IN_RANGE
	lea rsi, [rbp - 112]
	vmovups ymmword ptr [rbp - 144], ymm0
	vmovss xmm0, dword ptr [r14 + 584]
	vmovsd xmm1, qword ptr [r14 + 576]
	vmovsd qword ptr [rbp - 112], xmm1
	vmovss dword ptr [rbp - 104], xmm0
	and dword ptr [rbp - 100], 0
	mov qword ptr [rbp - 96], 1056964608
	push 3
	pop rdx
	mov rcx, r13
	vzeroupper
	call call_native_guarded
.Ladbd0:
	add r12, 4
	jmp .Ladb73
.Ladbd6:
	mov rdx, qword ptr [rbp - 56]
	add r14, 4256
	inc edx
	jmp .Ladb29
.Ladbe8:
	lea rdi, [rip + aBurnoutsGameVa]
	xor eax, eax
	call write_log_line
	and qword ptr [rip + vehicles_long_2f63d8], 0
.Ladbfe:
	add rsp, 104
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size update_burnout_tuning, . - update_burnout_tuning
.endif

// Refuses a vehicle preset change that would remove a tow bar in use.
.ifndef FROM_C_block_tow_bar_change
	.section .text.block_tow_bar_change,"ax",@progbits
	.globl block_tow_bar_change
	.type block_tow_bar_change,@function
block_tow_bar_change:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 56
	movabs rax, 627065227316
	xor ebx, ebx
	mov eax, dword ptr [rax]
	test al, al
	jns .Le06c2
	mov r14, rsi
	mov r15, rdi
	cmp rdi, NATIVE_APPLY_VEHICLE_PRESET_BY_HASH
	je .Le0657
	mov edi, dword ptr [r14 + 16]
	call find_vehicle_model_info
	cmp r15, NATIVE_ADD_MOD_ITEM_TO_VEHICLE
	je .Le0648
	cmp r15, NATIVE_REMOVE_MOD_ITEM_FROM_VEHICLE
	jne .Le0657
	test rax, rax
	je .Le06c2
	test byte ptr [rax + 102], 8
	jne .Le0657
	jmp .Le06c2
.Le0648:
	mov rdi, rax
	call get_model_info_type_hash
	cmp eax, 2371915761
	jne .Le06c2
.Le0657:
	vmovups xmm0, xmmword ptr [r14]
	lea rsi, [rbp - 48]
	lea r14, [rbp - 80]
	vmovaps xmmword ptr [rsi], xmm0
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [r14], ymm0
	push 2
	pop rdx
	mov edi, NATIVE_IS_VEHICLE_ATTACHED_TO_TRAILER
	mov rcx, r14
	vzeroupper
	call call_native_guarded
	xor ebx, ebx
	test byte ptr [r14], 1
	je .Le06c2
	mov eax, dword ptr [rip + menu_frame_counter]
	push 1
	pop rbx
	cmp eax, dword ptr [rip + vehicles_int_2d3b8c]
	js .Le06c2
	mov eax, 150
	add eax, dword ptr [rip + menu_frame_counter]
	lea rdi, [rip + aTheTowBarStays]
	mov dword ptr [rip + vehicles_int_2d3b8c], eax
	call translate_text
	mov rdi, rax
	call set_game_text_translated
.Le06c2:
	mov eax, ebx
	add rsp, 56
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size block_tow_bar_change, . - block_tow_bar_change
.endif

// Looks up a vehicle's model record by hash with a binary search.
.ifndef FROM_C_find_vehicle_model_info
	.section .text.find_vehicle_model_info,"ax",@progbits
	.globl find_vehicle_model_info
	.type find_vehicle_model_info,@function
find_vehicle_model_info:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov ebx, edi
	mov edi, GAME_D065280
	call read_game_global_pointer
	mov edi, GAME_EA7DAC0
	mov r14, rax
	call read_game_global_pointer
	test r14, r14
	je .Le06fa
	mov rdx, qword ptr [r14 + 24]
	jmp .Le06fc
.Le06fa:
	xor edx, edx
.Le06fc:
	test r14, r14
	setne cl
	test rax, rax
	setne sil
	and sil, cl
	test rdx, rdx
	setne cl
	and cl, sil
	cmp cl, 1
	jne .Le0722
	mov esi, dword ptr [r14 + 20]
	dec esi
	jmp .Le0725
.Le0722:
	push -1
	pop rsi
.Le0725:
	xor ecx, ecx
	xor edi, edi
.Le0729:
	cmp edi, esi
	jg .Le0775
	lea r8d, [rdi + rsi]
	shr r8d
	mov r9d, dword ptr [rdx + 4*r8]
	lea r10, [rax + r9]
	test r9, r9
	cmovne r9, r10
	test r9, r9
	je .Le074e
	mov r11d, dword ptr [r10 + 28]
	jmp .Le0751
.Le074e:
	xor r11d, r11d
.Le0751:
	cmp r11d, ebx
	je .Le0768
	ja .Le0760
	inc r8d
	mov edi, r8d
	jmp .Le0729
.Le0760:
	dec r8d
	mov esi, r8d
	jmp .Le0729
.Le0768:
	xor ecx, ecx
	cmp qword ptr [r10], GAME_A515B30
	cmove rcx, r9
.Le0775:
	mov rax, rcx
	pop rbx
	pop r14
	pop rbp
	ret
	.size find_vehicle_model_info, . - find_vehicle_model_info
.endif

// Reads one hash from a model record.
.ifndef FROM_C_get_model_info_type_hash
	.section .text.get_model_info_type_hash,"ax",@progbits
	.globl get_model_info_type_hash
	.type get_model_info_type_hash,@function
get_model_info_type_hash:
	xor eax, eax
	test rdi, rdi
	je .Le0790
	mov rcx, qword ptr [rdi + 16]
	test rcx, rcx
	je .Le0790
	mov eax, dword ptr [rcx + 12]
.Le0790:
	ret
	.size get_model_info_type_hash, . - get_model_info_type_hash
.endif

// Returns the pool handle that stays unique for a vehicle.
.ifndef FROM_C_get_vehicle_pool_handle
	.section .text.get_vehicle_pool_handle,"ax",@progbits
	.globl get_vehicle_pool_handle
	.type get_vehicle_pool_handle,@function
get_vehicle_pool_handle:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	lea rsi, [rbp - 12]
	mov rbx, rdi
	and dword ptr [rsi], 0
	call is_live_vehicle_pointer
	test eax, eax
	je .Le1c1d
	mov ecx, 4294836224
	mov eax, 131071
	and ecx, dword ptr [rbp - 12]
	and eax, dword ptr [rbx + 156]
	or eax, ecx
	jmp .Le1c1f
.Le1c1d:
	xor eax, eax
.Le1c1f:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size get_vehicle_pool_handle, . - get_vehicle_pool_handle
.endif

// Checks that a pointer is a vehicle in the vehicle pool.
.ifndef FROM_C_is_live_vehicle_pointer
	.section .text.is_live_vehicle_pointer,"ax",@progbits
	.globl is_live_vehicle_pointer
	.type is_live_vehicle_pointer,@function
is_live_vehicle_pointer:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	mov rdx, rsi
	mov edi, GAME_DC27180
	mov rsi, rbx
	call get_pool_handle_of_pointer
	test eax, eax
	je .Le1c4e
	xor eax, eax
	cmp byte ptr [rbx + 48], 2
	sete al
	jmp .Le1c50
.Le1c4e:
	xor eax, eax
.Le1c50:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size is_live_vehicle_pointer, . - is_live_vehicle_pointer
.endif

// Clears the state of the cab takeover.
.ifndef FROM_C_reset_taxi_ride_state
	.section .text.reset_taxi_ride_state,"ax",@progbits
	.globl reset_taxi_ride_state
	.type reset_taxi_ride_state,@function
reset_taxi_ride_state:
	and dword ptr [rip + int_2cea44], 0
	and qword ptr [rip + long_2cea30], 0
	and dword ptr [rip + int_2cea3c], 0
	and qword ptr [rip + long_2cea54], 0
	and dword ptr [rip + int_2cea4c], 0
	vxorps xmm0, xmm0, xmm0
	mov dword ptr [rip + taxi_ride_reason], edi
	vmovups xmmword ptr [rip + taxi_driver_handle], xmm0
	ret
	.size reset_taxi_ride_state, . - reset_taxi_ride_state
.endif

// Gets the handle of the vehicle a ped is in.
.ifndef FROM_C_get_ped_vehicle
	.section .text.get_ped_vehicle,"ax",@progbits
	.globl get_ped_vehicle
	.type get_ped_vehicle,@function
get_ped_vehicle:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 64
	vmovups xmm0, xmmword ptr [rdi]
	lea rax, [rbp - 48]
	lea r14, [rbp - 80]
	mov rbx, rsi
	vmovaps xmmword ptr [rax], xmm0
	and qword ptr [rax + 16], 0
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [r14], ymm0
	push 3
	pop rdx
	mov edi, NATIVE_GET_VEHICLE_PED_IS_USING
	mov rsi, rax
	mov rcx, r14
	vzeroupper
	call call_native_with_result
	mov rcx, qword ptr [r14]
	mov qword ptr [rbx], rcx
	mov rax, qword ptr [r14 + 8]
	mov qword ptr [rbx + 8], rax
	or rax, rcx
	add rsp, 64
	pop rbx
	pop r14
	pop rbp
	ret
	.size get_ped_vehicle, . - get_ped_vehicle
.endif

// Checks that an entity is a live vehicle with a valid model.
.ifndef FROM_C_is_entity_vehicle
	.section .text.is_entity_vehicle,"ax",@progbits
	.globl is_entity_vehicle
	.type is_entity_vehicle,@function
is_entity_vehicle:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	xor ebx, ebx
	test rdi, rdi
	je .Le24d9
	cmp byte ptr [rdi + 48], 2
	mov r14, rdi
	jne .Le24d9
	mov rdi, qword ptr [r14 + 56]
	call is_valid_pointer
	test eax, eax
	je .Le24d9
	mov edi, dword ptr [r14 + 156]
	mov eax, GAME_CODE_422430
	call rax
	xor ebx, ebx
	test rax, rax
	setne bl
.Le24d9:
	mov eax, ebx
	pop rbx
	pop r14
	pop rbp
	ret
	.size is_entity_vehicle, . - is_entity_vehicle
.endif

// Returns the pool index of the ped in a seat.
.ifndef FROM_C_get_vehicle_seat_occupant
	.section .text.get_vehicle_seat_occupant,"ax",@progbits
	.globl get_vehicle_seat_occupant
	.type get_vehicle_seat_occupant,@function
get_vehicle_seat_occupant:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov edi, dword ptr [rdi + 156]
	mov eax, GAME_CODE_4029D0
	mov ebx, esi
	call rax
	test rax, rax
	mov ecx, 131071
	sete dl
	cmp ebx, 16
	setge sil
	or sil, dl
	jne .Le253b
	movsxd rdx, ebx
	and ecx, dword ptr [rax + 4*rdx + 132]
.Le253b:
	mov eax, ecx
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size get_vehicle_seat_occupant, . - get_vehicle_seat_occupant
.endif

// Remembers a cab with no driving seat and tells the player.
.ifndef FROM_C_mark_cab_without_seat
	.section .text.mark_cab_without_seat,"ax",@progbits
	.globl mark_cab_without_seat
	.type mark_cab_without_seat,@function
mark_cab_without_seat:
	xor eax, eax
	lea rcx, [rip + data_2d8f10]
.Le254d:
	cmp rax, 16
	je .Le2569
	mov rdx, qword ptr [rcx + 8*rax]
	inc rax
	test rdx, rdx
	je .Le2564
	cmp rdx, rdi
	jne .Le254d
.Le2564:
	mov qword ptr [rcx + 8*rax - 8], rdi
.Le2569:
	push rbp
	mov rbp, rsp
	lea rdi, [rip + aNoDrivingSeatH]
	call translate_text
	mov rdi, rax
	pop rbp
	jmp show_refusal_message
	.size mark_cab_without_seat, . - mark_cab_without_seat
.endif

// Unsure: returns a vehicle's model hash if a native confirms its kind.
.ifndef FROM_C_get_taxi_model_if_cab
	.section .text.get_taxi_model_if_cab,"ax",@progbits
	.globl get_taxi_model_if_cab
	.type get_taxi_model_if_cab,@function
get_taxi_model_if_cab:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	call is_entity_vehicle
	test eax, eax
	je .Le25a0
	mov rdi, rbx
	call is_entity_owned_by_online
	test eax, eax
	je .Le25a9
.Le25a0:
	xor eax, eax
.Le25a2:
	add rsp, 8
	pop rbx
	pop rbp
	ret
.Le25a9:
	mov rdi, rbx
	call get_entity_model_hash
	test rax, rax
	je .Le25a0
	and qword ptr [rsp], 0
	mov rbx, rax
	push 1
	pop rsi
	mov edi, NATIVE_IS_THIS_MODEL_A_TRAIN
	mov rdx, rax
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_with_arguments
	and eax, 1
	neg rax
	and rax, rbx
	jmp .Le25a2
	.size get_taxi_model_if_cab, . - get_taxi_model_if_cab
.endif

// Makes the cab driver get out and gives up after a time.
.ifndef FROM_C_update_taxi_driver_exit
	.section .text.update_taxi_driver_exit,"ax",@progbits
	.globl update_taxi_driver_exit
	.type update_taxi_driver_exit,@function
update_taxi_driver_exit:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 40
	mov r14, rdi
	lea rdi, [rip + taxi_driver_handle]
	mov ebx, esi
	call get_entity_from_handle
	mov rdi, rax
	mov r15, rax
	call is_entity_vehicle
	test eax, eax
	je .Le2725
	mov rdi, r15
	call get_entity_model_hash
	cmp rax, qword ptr [rip + long_2cea20]
	jne .Le2725
	mov rdi, r15
	call is_entity_owned_by_online
	test eax, eax
	je .Le273a
.Le2725:
	mov edi, dword ptr [rip + taxi_ride_reason]
	add rsp, 40
	pop rbx
	pop r14
	pop r15
	pop rbp
	jmp reset_taxi_ride_state
.Le273a:
	cmp dword ptr [rip + vehicles_data_2cea58], 0
	jne .Le278a
	mov rdi, r15
	xor esi, esi
	call get_vehicle_seat_occupant
	cmp eax, 131071
	jne .Le278a
	vmovups xmm0, xmmword ptr [r14]
	vmovups xmm1, xmmword ptr [rip + taxi_driver_handle]
	lea rsi, [rbp - 64]
	vmovaps xmmword ptr [rsi + 16], xmm1
	vmovaps xmmword ptr [rsi], xmm0
	or qword ptr [rsi + 32], -1
	push 5
	pop rdx
	mov edi, NATIVE_SET_PED_INTO_VEHICLE
	call call_native_no_result_buffer
	mov dword ptr [rip + vehicles_data_2cea58], 1
.Le278a:
	add ebx, dword ptr [rip + int_2cea38]
	mov dword ptr [rip + int_2cea38], ebx
	cmp ebx, 1500
	jb .Le27d4
	cmp dword ptr [rip + vehicles_data_2cea58], 0
	je .Le27b5
	mov rdi, qword ptr [rip + long_2cea20]
	call mark_cab_without_seat
	jmp .Le27c9
.Le27b5:
	lea rdi, [rip + aTheDriverCould]
	call translate_text
	mov rdi, rax
	call show_refusal_message
.Le27c9:
	mov edi, dword ptr [rip + taxi_ride_reason]
	call reset_taxi_ride_state
.Le27d4:
	add rsp, 40
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size update_taxi_driver_exit, . - update_taxi_driver_exit
.endif

// Limits a speed to between zero and about 69 metres per second.
.ifndef FROM_C_clamp_speed_value
	.section .text.clamp_speed_value,"ax",@progbits
	.globl clamp_speed_value
	.type clamp_speed_value,@function
clamp_speed_value:
	vmovss xmm1, dword ptr [rip + int_2402b8]
	vxorps xmm2, xmm2, xmm2
	vminss xmm1, xmm1, xmm0
	vcmpltss xmm0, xmm0, xmm2
	vandnps xmm0, xmm0, xmm1
	ret
	.size clamp_speed_value, . - clamp_speed_value
.endif

// Returns the number of slots of the vehicle pool, at most 1024.
.ifndef FROM_C_get_vehicle_pool_size
	.section .text.get_vehicle_pool_size,"ax",@progbits
	.globl get_vehicle_pool_size
	.type get_vehicle_pool_size,@function
get_vehicle_pool_size:
	push rbp
	mov rbp, rsp
	mov edi, GAME_DC27180
	call read_game_global_pointer
	test rax, rax
	je .Le296f
	mov ecx, dword ptr [rax + 12]
	mov eax, 1024
	cmp ecx, eax
	cmovb eax, ecx
	pop rbp
	ret
.Le296f:
	xor eax, eax
	pop rbp
	ret
	.size get_vehicle_pool_size, . - get_vehicle_pool_size
.endif

// Returns the live vehicle in a pool slot.
.ifndef FROM_C_get_vehicle_by_pool_index
	.section .text.get_vehicle_by_pool_index,"ax",@progbits
	.globl get_vehicle_by_pool_index
	.type get_vehicle_by_pool_index,@function
get_vehicle_by_pool_index:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov ebx, edi
	mov edi, GAME_DC27180
	call read_game_global_pointer
	mov edi, ebx
	mov r14, rax
	call get_vehicle_slot_handle
	not eax
	test eax, 131071
	jne .Le29bc
	mov rcx, qword ptr [r14]
	test rcx, rcx
	je .Le29bc
	mov edx, dword ptr [r14 + 8]
	mov eax, ebx
	imul rdx, rax
	xor eax, eax
	cmp byte ptr [rcx + rdx + 48], 2
	lea rsi, [rcx + rdx]
	cmove rax, rsi
	jmp .Le29be
.Le29bc:
	xor eax, eax
.Le29be:
	pop rbx
	pop r14
	pop rbp
	ret
	.size get_vehicle_by_pool_index, . - get_vehicle_by_pool_index
.endif

// Reads how many seats a vehicle's model has.
.ifndef FROM_C_get_vehicle_seat_count
	.section .text.get_vehicle_seat_count,"ax",@progbits
	.globl get_vehicle_seat_count
	.type get_vehicle_seat_count,@function
get_vehicle_seat_count:
	push rbp
	mov rbp, rsp
	mov edi, dword ptr [rdi + 156]
	mov eax, GAME_CODE_422430
	call rax
	mov rcx, rax
	xor eax, eax
	test rcx, rcx
	je .Le29fd
	mov rdx, qword ptr [rcx + 1648]
	test rdx, rdx
	jne .Le29f6
	mov rdx, qword ptr [rcx + 1640]
	test rdx, rdx
	je .Le29fd
.Le29f6:
	movzx eax, byte ptr [rdx + 2109]
.Le29fd:
	pop rbp
	ret
	.size get_vehicle_seat_count, . - get_vehicle_seat_count
.endif

// Returns the handle word of a vehicle pool slot.
.ifndef FROM_C_get_vehicle_slot_handle
	.section .text.get_vehicle_slot_handle,"ax",@progbits
	.globl get_vehicle_slot_handle
	.type get_vehicle_slot_handle,@function
get_vehicle_slot_handle:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov r14d, edi
	mov edi, GAME_DC27180
	call read_game_global_pointer
	xor ebx, ebx
	test rax, rax
	je .Le2a37
	mov r15, qword ptr [rax + 32]
	test r15, r15
	je .Le2a37
	call get_vehicle_pool_size
	cmp r14d, eax
	jae .Le2a37
	mov eax, r14d
	mov ebx, dword ptr [r15 + 4*rax]
.Le2a37:
	mov eax, ebx
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size get_vehicle_slot_handle, . - get_vehicle_slot_handle
.endif

// Reattaches or forgets the trailer remembered for a resized vehicle.
.ifndef FROM_C_release_scaled_vehicle_trailer
	.section .text.release_scaled_vehicle_trailer,"ax",@progbits
	.globl release_scaled_vehicle_trailer
	.type release_scaled_vehicle_trailer,@function
release_scaled_vehicle_trailer:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 16
	lea r14, [rdi + 56]
	mov rbx, rdi
	lea rsi, [rbp - 32]
	mov rdi, r14
	call get_vehicle_trailer
	test eax, eax
	jne .Le2ab1
	lea rdi, [rbx + 58440]
	call get_entity_from_handle
	test rax, rax
	je .Le2aa5
	mov rdi, r14
	call get_entity_from_handle
	test rax, rax
	je .Le2aa5
	mov rcx, qword ptr [rbx + 58440]
	mov r8, qword ptr [rbx + 58448]
	push 5
	pop rdx
	mov edi, NATIVE_ATTACH_VEHICLE_TO_TRAILER
	mov rsi, r14
	xor r9d, r9d
	call call_native_int
.Le2aa5:
	vxorps xmm0, xmm0, xmm0
	vmovups xmmword ptr [rbx + 58440], xmm0
.Le2ab1:
	add rsp, 16
	pop rbx
	pop r14
	pop rbp
	ret
	.size release_scaled_vehicle_trailer, . - release_scaled_vehicle_trailer
.endif

// Keeps up to 17 attached things in place and on the ground while resized.
.ifndef FROM_C_update_scaled_vehicle_attachments
	.section .text.update_scaled_vehicle_attachments,"ax",@progbits
	.globl update_scaled_vehicle_attachments
	.type update_scaled_vehicle_attachments,@function
update_scaled_vehicle_attachments:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 168
	vbroadcastss xmm0, dword ptr [rip + int_2402b4]
	mov ebx, esi
	lea r12, [rdi + 57056]
	xor r14d, r14d
	mov qword ptr [rbp - 104], rdi
	vmovaps xmmword ptr [rbp - 128], xmm0
.Le2aec:
	cmp r14, 17
	je .Le2dd6
	imul r15, r14, 80
	cmp qword ptr [r12 + r15], 0
	je .Le2b27
	add r15, r12
	lea r13, [r15 + 8]
	mov rdi, r13
	call get_entity_from_handle
	mov rdi, qword ptr [r15]
	test rdi, rdi
	je .Le2b27
	bt ebx, r14d
	jb .Le2b27
	cmp rax, rdi
	je .Le2b2c
.Le2b23:
	and qword ptr [r15], 0
.Le2b27:
	inc r14
	jmp .Le2aec
.Le2b2c:
	vmovss xmm0, dword ptr [r15 + 40]
	vxorps xmm1, xmm1, xmm1
	vucomiss xmm0, xmm1
	jne .Le2b3e
	jnp .Le2b53
.Le2b3e:
	vmovss xmm0, dword ptr [rip + int_23fd10]
	lea rsi, [r15 + 40]
	call set_entity_physics_scale
	test eax, eax
	je .Le2b27
.Le2b53:
	cmp dword ptr [r15 + 76], 30
	jg .Le2b23
	mov rdi, r13
	lea rsi, [rbp - 192]
	call get_ped_vehicle
	test rax, rax
	jne .Le2b23
	mov rax, qword ptr [r15]
	mov edi, dword ptr [rax + 156]
	mov eax, GAME_CODE_417710
	call rax
	mov rdi, rax
	mov qword ptr [rbp - 96], rax
	call is_valid_pointer
	test eax, eax
	je .Le2b99
	mov rax, qword ptr [rbp - 96]
	cmp qword ptr [rax + 16], 0
	jne .Le2b27
.Le2b99:
	mov rax, qword ptr [rbp - 104]
	inc dword ptr [r15 + 76]
	cmp dword ptr [rax + 58416], 4
	je .Le2b27
	mov rdi, qword ptr [r15]
	mov esi, dword ptr [rdi + 156]
	mov dword ptr [rbp - 96], esi
	call find_entity_physics_record
	mov dword ptr [rbp - 64], ebx
	test rax, rax
	je .Le2bdf
	mov edi, dword ptr [rbp - 96]
	mov eax, GAME_CODE_4113B0
	call rax
.if GAME_VERSION == 1002
	mov rax, qword ptr [rax + 2328]
.else
	mov rax, qword ptr [rax + 2336]
.endif
	vmovss xmm0, dword ptr [rax + 40]
	jmp .Le2be3
.Le2bdf:
	vxorps xmm0, xmm0, xmm0
.Le2be3:
	mov rbx, qword ptr [r15]
	lea rsi, [rbp - 144]
	vmovss dword ptr [rbp - 44], xmm0
	mov rdi, rbx
	call get_entity_coords_2d
	vmovsd xmm5, qword ptr [rbp - 144]
	vmovss xmm0, dword ptr [rbx + 120]
	vmovss xmm3, dword ptr [r15 + 64]
	vmovss xmm2, dword ptr [r15 + 60]
	vmovshdup xmm1, xmm5
	vmovss dword ptr [rbp - 60], xmm0
	vsubss xmm0, xmm5, dword ptr [r15 + 48]
	vmovaps xmmword ptr [rbp - 160], xmm1
	vsubss xmm1, xmm1, dword ptr [r15 + 52]
	vmulss xmm4, xmm1, xmm3
	vfmadd231ss xmm4, xmm0, xmm2
	vmulss xmm0, xmm0, xmm3
	vfmsub231ss xmm0, xmm1, xmm2
	vmovss xmm2, dword ptr [rip + int_240764]
	vmovss dword ptr [rbp - 68], xmm0
	vmovss xmm0, dword ptr [r15 + 68]
	vxorps xmm1, xmm0, xmmword ptr [rbp - 128]
	vcmpltss xmm2, xmm2, xmm4
	vblendvps xmm2, xmm1, xmm0, xmm2
	vcmpltss xmm0, xmm4, xmm0
	vcmpltss xmm1, xmm1, xmm4
	vblendvps xmm0, xmm4, xmm2, xmm0
	vblendvps xmm2, xmm4, xmm0, xmm1
	push 2
	pop rbx
.Le2c7e:
	vmovaps xmm3, xmmword ptr [rbp - 160]
	sub ebx, 1
	vmovaps xmm4, xmm5
	jb .Le2d33
	vmovss xmm0, dword ptr [r15 + 60]
	vmovss xmm4, dword ptr [r15 + 48]
	vmovss xmm3, dword ptr [r15 + 64]
	vmovss xmm1, dword ptr [rbp - 68]
	lea rdi, [r15 + 48]
	lea rsi, [rbp - 56]
	vfmadd231ss xmm4, xmm0, xmm2
	vfnmadd231ss xmm4, xmm3, xmm1
	vmovss dword ptr [rbp - 56], xmm4
	vmovss dword ptr [rbp - 76], xmm4
	vfmadd213ss xmm3, xmm2, dword ptr [r15 + 52]
	vfmadd231ss xmm3, xmm1, xmm0
	vmovss dword ptr [rbp - 52], xmm3
	vmovss dword ptr [rbp - 72], xmm3
	vmovss xmm0, dword ptr [r15 + 56]
	vmovss dword ptr [rbp - 48], xmm0
	push 19
	pop rdx
	lea rcx, [r15 + 24]
	lea r8, [rbp - 208]
	xor r9d, r9d
	vmovaps xmmword ptr [rbp - 96], xmm5
	vmovaps xmmword ptr [rbp - 176], xmm2
	call cast_ray
	vmovss xmm4, dword ptr [rbp - 76]
	vmovss xmm3, dword ptr [rbp - 72]
	vmovaps xmm2, xmmword ptr [rbp - 176]
	vmovaps xmm5, xmmword ptr [rbp - 96]
	test eax, eax
	je .Le2d33
	vxorps xmm2, xmm2, xmmword ptr [rbp - 128]
	vmovlps qword ptr [rbp - 56], xmm5
	jmp .Le2c7e
.Le2d33:
	vmovss xmm1, dword ptr [rbp - 44]
	vxorps xmm0, xmm0, xmm0
	vucomiss xmm1, xmm0
	jbe .Le2dce
	vmovss xmm2, dword ptr [r15 + 56]
	vmovaps xmm0, xmm4
	vmovaps xmm1, xmm3
	lea rdi, [rbp - 80]
	call get_ground_height_at
	cmp eax, 2
	jne .Le2dce
	vmovss xmm0, dword ptr [rbp - 80]
	vmovss xmm1, dword ptr [rbp - 60]
	vmovss xmm2, dword ptr [rip + int_2407e4]
	vsubss xmm1, xmm1, xmm0
	vsubss xmm1, xmm1, dword ptr [rbp - 44]
	vucomiss xmm2, xmm1
	ja .Le2da9
	cmp dword ptr [r15 + 72], 0
	je .Le2dce
	vmovss xmm2, dword ptr [rip + int_24033c]
	vucomiss xmm2, xmm1
	jbe .Le2dce
	vucomiss xmm1, dword ptr [rip + int_240038]
	jbe .Le2dce
	cmp dword ptr [r15 + 76], 5
	jg .Le2dce
.Le2da9:
	vaddss xmm0, xmm0, dword ptr [rbp - 44]
	mov edi, NATIVE_SET_ENTITY_COORDS_NO_OFFSET
	mov rsi, r13
	vmovss dword ptr [rbp - 48], xmm0
	push 8
	pop rdx
	lea rcx, [rbp - 56]
	push 1
	pop r8
	xor r9d, r9d
	call call_native_with_position
.Le2dce:
	mov ebx, dword ptr [rbp - 64]
	jmp .Le2b27
.Le2dd6:
	add rsp, 168
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size update_scaled_vehicle_attachments, . - update_scaled_vehicle_attachments
.endif

// Checks that a resized vehicle still has the same wheel objects.
.ifndef FROM_C_are_scaled_wheels_unchanged
	.section .text.are_scaled_wheels_unchanged,"ax",@progbits
	.globl are_scaled_wheels_unchanged
	.type are_scaled_wheels_unchanged,@function
are_scaled_wheels_unchanged:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov r14, rdi
	call is_scaled_vehicle_alive
	xor ebx, ebx
	test eax, eax
	je .Le2e24
	mov rdi, r14
	call is_vehicle_physics_intact
	test eax, eax
	je .Le2e24
	mov r12, qword ptr [r14]
	push 50
	pop rsi
	mov rdi, r12
	call get_entity_extension
	mov r15, qword ptr [r14 + 32]
	cmp rax, r15
	je .Le2e2f
.Le2e24:
	mov eax, ebx
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
.Le2e2f:
	test rax, rax
	je .Le2e52
	mov rdi, r15
	mov rsi, r12
	call are_vehicle_wheels_consistent
	test eax, eax
	je .Le2e24
	mov eax, dword ptr [r15 + 148]
	cmp eax, dword ptr [r14 + 48]
	jne .Le2e24
	jmp .Le2e56
.Le2e52:
	mov eax, dword ptr [r14 + 48]
.Le2e56:
	add r14, 47696
	mov eax, eax
	xor ecx, ecx
	push 1
	pop rbx
.Le2e64:
	cmp rax, rcx
	je .Le2e24
	mov rdx, qword ptr [r15 + 152]
	mov rdx, qword ptr [rdx + 8*rcx]
	inc rcx
	cmp rdx, qword ptr [r14]
	lea r14, [r14 + 48]
	je .Le2e64
	xor ebx, ebx
	jmp .Le2e24
	.size are_scaled_wheels_unchanged, . - are_scaled_wheels_unchanged
.endif

// Checks that the resize record still points at the same vehicle.
.ifndef FROM_C_is_scaled_vehicle_alive
	.section .text.is_scaled_vehicle_alive,"ax",@progbits
	.globl is_scaled_vehicle_alive
	.type is_scaled_vehicle_alive,@function
is_scaled_vehicle_alive:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov r14, rdi
	mov rdi, qword ptr [rdi]
	xor esi, esi
	xor ebx, ebx
	call is_vehicle_of_model
	test eax, eax
	je .Le2eb0
	mov rax, qword ptr [r14]
	xor ebx, ebx
	mov eax, dword ptr [rax + 156]
	cmp eax, dword ptr [r14 + 40]
	sete bl
.Le2eb0:
	mov eax, ebx
	pop rbx
	pop r14
	pop rbp
	ret
	.size is_scaled_vehicle_alive, . - is_scaled_vehicle_alive
.endif

// Restores resized vehicles to normal size and resets the records.
.ifndef FROM_C_end_vehicle_resizing
	.section .text.end_vehicle_resizing,"ax",@progbits
	.globl end_vehicle_resizing
	.type end_vehicle_resizing,@function
end_vehicle_resizing:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov r15, rdi
	push 100
	pop rbx
	push 1
	pop r14
.Le2ecc:
	mov rdi, r15
	mov dword ptr [r15 + 58420], 100
	call reapply_trailer_after_resize
	mov rdi, r15
	call is_scaled_vehicle_alive
	test eax, eax
	je .Le2f6f
	mov rdi, r15
	call are_scaled_wheels_unchanged
	test eax, eax
	je .Le2f31
	xor eax, eax
	cmp dword ptr [r15 + 72], 100
	je .Le2f0c
	mov rdi, r15
	call is_vehicle_parked_on_wheels
.Le2f0c:
	mov rdi, r15
	mov esi, ebx
	mov dword ptr [r15 + 58460], eax
	call set_vehicle_size
	mov rdi, r15
	call update_scaled_vehicle_riders
	mov rdi, r15
	xor esi, esi
	call hook_scaled_vehicle_vtables
	jmp .Le2f6f
.Le2f31:
	and dword ptr [r15 + 58460], 0
	mov rdi, r15
	mov esi, ebx
	call set_vehicle_size
	mov rdi, r15
	call update_scaled_vehicle_riders
	mov rdi, r15
	xor esi, esi
	call hook_scaled_vehicle_vtables
	mov rdi, qword ptr [r15]
	call is_entity_vehicle
	test eax, eax
	je .Le2f6f
	mov rsi, qword ptr [r15]
	mov rdi, r15
	mov edx, r14d
	call begin_vehicle_resizing
.Le2f6f:
	cmp dword ptr [r15 + 58416], 3
	jne .Le2f9d
	mov rdi, r15
	call is_scaled_vehicle_alive
	test eax, eax
	je .Le2f95
	vmovss xmm0, dword ptr [rip + int_23fd10]
	mov rdi, r15
	call scale_vehicle_suspension_data
.Le2f95:
	and qword ptr [rip + scaled_suspension_owner], 0
.Le2f9d:
	cmp r15, qword ptr [rip + resized_vehicle]
	jne .Le2fb8
	mov rdi, r15
	call is_scaled_vehicle_alive
	mov rdi, r15
	mov esi, eax
	call restore_all_scaled_values
.Le2fb8:
	mov rdi, r15
	xor esi, esi
	call hook_scaled_vehicle_vtables
	mov r12d, 55648
.Le2fc8:
	cmp r12, 57056
	je .Le2fe7
	cmp qword ptr [r15 + r12], 0
	je .Le2fe1
	lea rdi, [r15 + r12]
	call release_carried_entity
.Le2fe1:
	add r12, 88
	jmp .Le2fc8
.Le2fe7:
	and qword ptr [r15], 0
	and dword ptr [r15 + 58424], 0
	cmp r15, qword ptr [rip + resized_vehicle]
	jne .Le3036
	and dword ptr [rip + resize_ride_state], 0
	and qword ptr [rip + scaled_camera_vehicle], 0
	mov dword ptr [rip + vehicle_size_scale], 1065353216
	mov dword ptr [rip + vehicle_size_percent], 100
	inc dword ptr [rip + game_native_call_count]
	mov r15, qword ptr [rip + vehicle_scale_records]
	cmp qword ptr [r15], 0
	jne .Le2ecc
.Le3036:
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size end_vehicle_resizing, . - end_vehicle_resizing
.endif

// Records a vehicle's original data and installs what resizing needs.
.ifndef FROM_C_begin_vehicle_resizing
	.section .text.begin_vehicle_resizing,"ax",@progbits
	.globl begin_vehicle_resizing
	.type begin_vehicle_resizing,@function
begin_vehicle_resizing:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 56
	mov rbx, qword ptr [rsi + 56]
	mov r14d, edx
	mov r15, rsi
	mov qword ptr [rbp - 72], rdi
	push 50
	pop rsi
	mov rdi, r15
	call get_entity_extension
	mov rdi, r15
	mov r13, rax
	call get_vehicle_kind
	mov r12d, eax
	test r13, r13
	je .Le308d
	mov rdi, r13
	mov rsi, r15
	call are_vehicle_wheels_consistent
	test eax, eax
	je .Le3093
	jmp .Le3097
.Le308d:
	cmp r12d, 3
	jae .Le3097
.Le3093:
	xor ebx, ebx
	jmp .Le30bd
.Le3097:
	vmovss xmm1, dword ptr [r15 + 92]
	vxorps xmm0, xmm0, xmm0
	mov qword ptr [rbp - 80], rbx
	xor ebx, ebx
	vucomiss xmm1, xmm0
	jne .Le30bd
	jp .Le30bd
	vmovss xmm1, dword ptr [r15 + 108]
	vucomiss xmm1, xmm0
	jne .Le30bd
	jnp .Le30ce
.Le30bd:
	mov eax, ebx
	add rsp, 56
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.Le30ce:
	mov dword ptr [rbp - 48], r14d
	mov r14, qword ptr [rbp - 80]
	mov rdi, r14
	call is_valid_pointer
	test eax, eax
	je .Le30bd
	mov rdx, qword ptr [r14 + 352]
	xor ebx, ebx
	mov dword ptr [rbp - 44], 0
	test r13, r13
	je .Le3101
	mov eax, dword ptr [r13 + 148]
	mov dword ptr [rbp - 44], eax
.Le3101:
	mov rax, qword ptr [rbp - 72]
	mov rsi, qword ptr [rbp - 80]
	lea r9, [rbp - 84]
	mov rdi, r15
	mov r8d, 192
	mov qword ptr [rbp - 64], rdx
	lea rcx, [rax + 80]
	mov qword ptr [rbp - 56], rcx
	call match_fragment_joints
	test rax, rax
	je .Le30bd
	vmovss xmm0, dword ptr [rip + int_240858]
	vmovss xmm1, dword ptr [rip + int_23fd78]
	mov rdx, qword ptr [rbp - 72]
	mov ecx, dword ptr [rbp - 44]
	mov r14, rax
	xor esi, esi
	lea rdi, [rip + vehicles_data_266810]
	lea rax, [rdx + 47696]
	add rdx, 47704
.Le315d:
	cmp rsi, rcx
	je .Le31bd
	mov r8, qword ptr [r13 + 152]
	xor ebx, ebx
	mov r8, qword ptr [r8 + 8*rsi]
	vmovss xmm2, dword ptr [r8 + 4752]
	vucomiss xmm2, xmm0
	jbe .Le30bd
	vucomiss xmm1, xmm2
	jbe .Le30bd
	imul r9, rsi, 48
	mov qword ptr [rax + r9], r8
	xor r9d, r9d
.Le3197:
	cmp r9, 18
	je .Le31b4
	movzx r10d, word ptr [r9 + rdi]
	vmovss xmm2, dword ptr [r8 + r10]
	vmovss dword ptr [rdx + 2*r9], xmm2
	add r9, 2
	jmp .Le3197
.Le31b4:
	inc rsi
	add rdx, 48
	jmp .Le315d
.Le31bd:
	vmovss xmm0, dword ptr [rip + int_240764]
	vmovss xmm1, dword ptr [rip + int_2403c8]
	vmovss xmm2, dword ptr [rip + int_240674]
	vmovss xmm3, dword ptr [rip + vehicles_int_240410]
	vmovss xmm4, dword ptr [rip + int_23ffc8]
	vbroadcastss xmm5, dword ptr [rip + int_240984]
	vmovss xmm6, dword ptr [rip + int_240918]
	vmovss xmm7, dword ptr [rip + int_23fd6c]
	mov ecx, dword ptr [rbp - 84]
	mov rdi, qword ptr [rbp - 56]
	xor ebx, ebx
	lea rax, [rip + vehicles_data_266830]
	xor r11d, r11d
.Le3211:
	cmp r11, rcx
	je .Le335c
	mov rdx, qword ptr [r14 + 112]
	imul rsi, r11, 248
	mov rdx, qword ptr [rdx + 8*r11]
	mov rsi, qword ptr [rdi + rsi]
	cmp rdx, rsi
	je .Le3354
	cmp byte ptr [rdx + 16], 8
	jne .Le3354
	cmp dword ptr [rdx + 60], 1
	jne .Le3354
	vmovss xmm8, dword ptr [rsi + 20]
	vucomiss xmm8, xmm0
	jbe .Le3354
	vmovss xmm9, dword ptr [rsi + 44]
	vucomiss xmm9, xmm1
	jbe .Le3354
	vmovss xmm10, dword ptr [rdx + 20]
	vdivss xmm10, xmm10, xmm8
	vucomiss xmm10, xmm2
	jb .Le3354
	vucomiss xmm3, xmm10
	jb .Le3354
	vaddss xmm11, xmm10, xmm4
	vandps xmm11, xmm11, xmm5
	vucomiss xmm11, xmm1
	jbe .Le3354
	vfnmadd213ss xmm10, xmm9, dword ptr [rdx + 44]
	vandps xmm10, xmm10, xmm5
	vucomiss xmm6, xmm10
	jbe .Le3354
	mov rdi, qword ptr [rbp - 64]
	lea r8d, [r11 + 2*r11]
	mov rdi, qword ptr [rdi + 360]
	movzx r9d, word ptr [rdi + 2*r8]
	mov edi, dword ptr [r13 + 148]
	xor r8d, r8d
.Le32cc:
	cmp rdi, r8
	je .Le3346
	mov r10, qword ptr [r13 + 152]
	mov r10, qword ptr [r10 + 8*r8]
	cmp r9w, word ptr [r10 + 4520]
	jne .Le3322
	test byte ptr [r10 + 4500], 64
	jne .Le3322
	vmovss xmm10, dword ptr [r10 + 4752]
	vsubss xmm10, xmm10, xmm8
	vandps xmm10, xmm10, xmm5
	vucomiss xmm6, xmm10
	jbe .Le3322
	vmovss xmm10, dword ptr [r10 + 4760]
	vfmadd231ss xmm10, xmm9, xmm7
	vandps xmm10, xmm10, xmm5
	vucomiss xmm6, xmm10
	ja .Le3327
.Le3322:
	inc r8
	jmp .Le32cc
.Le3327:
	xor r9d, r9d
.Le332a:
	cmp r9, 18
	je .Le3346
	movzx r10d, byte ptr [r9 + rax]
	inc r9
	vmovss xmm8, dword ptr [rsi + r10]
	vmovss dword ptr [rdx + r10], xmm8
	jmp .Le332a
.Le3346:
	xor edx, edx
	cmp rdi, r8
	mov rdi, qword ptr [rbp - 56]
	setne dl
	or ebx, edx
.Le3354:
	inc r11
	jmp .Le3211
.Le335c:
	test ebx, ebx
	je .Le3370
	mov rdi, r14
	mov qword ptr [rbp - 96], rcx
	call refresh_fragment_group
	mov rcx, qword ptr [rbp - 96]
.Le3370:
	cmp dword ptr [rbp - 48], 0
	jne .Le30bd
	vmovss xmm0, dword ptr [rip + int_23fd10]
	mov rdx, qword ptr [rbp - 56]
	mov rdi, qword ptr [rbp - 64]
	mov rsi, r14
	mov rbx, rcx
	vmovss dword ptr [rbp - 56], xmm0
	call refresh_joint_base_values
	test eax, eax
	je .Le3093
	mov rdx, qword ptr [rbp - 72]
	mov rcx, qword ptr [rbp - 64]
	mov r8, qword ptr [rbp - 80]
	mov esi, dword ptr [rbp - 44]
	mov qword ptr [rbp - 64], r14
	mov qword ptr [rdx], r15
	lea rdi, [rdx + 49728]
	mov eax, dword ptr [r15 + 156]
	and dword ptr [rdx + 49712], 0
	and dword ptr [rdx + 58456], 0
	mov dword ptr [rdx + 40], eax
	mov qword ptr [rdx + 8], r8
	mov qword ptr [rdx + 16], rcx
	mov qword ptr [rdx + 24], r14
	mov qword ptr [rdx + 32], r13
	mov dword ptr [rdx + 49716], ebx
	mov dword ptr [rdx + 44], ebx
	mov dword ptr [rdx + 48], esi
	mov dword ptr [rdx + 72], 100
	mov ecx, 1408
	mov eax, 0
	mov r14, rbx
	vmovss xmm0, dword ptr [r8 + 172]
	rep stosd dword ptr es:[rdi], eax
	mov dword ptr [rdx + 58416], r12d
.if GAME_VERSION == 1002
	.byte 0xc4,0xe3,0x79,0x0c,0x05,0x2d,0xee,0x15,0x00,0x02
.else
	.byte 0xc4,0xe3,0x79,0x0c,0x05,0x68,0xf0,0x15,0x00,0x02
.endif
	vmovlps qword ptr [rdx + 55360], xmm0
	vxorps xmm0, xmm0, xmm0
	mov dword ptr [rdx + 55372], 1065353216
	test r13, r13
	je .Le3447
	vmovss xmm0, dword ptr [r13 + 256]
.Le3447:
	mov r13, qword ptr [rbp - 72]
	mov rdi, r13
	vmovss dword ptr [r13 + 55368], xmm0
	call get_lowest_wheel_offset
	imul rbx, r14, 248
	xor r14d, r14d
	vmovss dword ptr [rbp - 48], xmm0
.Le346b:
	cmp rbx, r14
	je .Le34df
	vmovss xmm0, dword ptr [rbp - 48]
	movzx edi, byte ptr [r13 + r14 + 96]
	vaddss xmm0, xmm0, dword ptr [r13 + r14 + 300]
	vaddss xmm0, xmm0, dword ptr [r13 + r14 + 128]
	vmovss dword ptr [rbp - 44], xmm0
	call is_joint_type_four_or_five
	test eax, eax
	je .Le34d6
	vmovss xmm1, dword ptr [rbp - 44]
	vxorps xmm0, xmm0, xmm0
	vucomiss xmm1, xmm0
	jbe .Le34d6
	vmovss xmm0, dword ptr [rbp - 56]
	vucomiss xmm0, xmm1
	jbe .Le34d6
	mov rdi, r13
	call is_resized_boat_low
	test eax, eax
	jne .Le34d6
	vmovss xmm0, dword ptr [rbp - 44]
	vmovss dword ptr [r13 + 55364], xmm0
	vmovss dword ptr [rbp - 56], xmm0
.Le34d6:
	add r14, 248
	jmp .Le346b
.Le34df:
	cmp r12d, 3
	jne .Le368a
	push 20
	pop rsi
	mov rdi, r15
	call get_entity_extension
	mov rdi, r13
	mov rbx, rax
	call is_resized_boat_low
	test eax, eax
	je .Le351b
	mov rax, qword ptr [rbp - 64]
	vbroadcastss xmm1, dword ptr [rip + int_2402b4]
	vmovss xmm0, dword ptr [rax + 56]
	vxorps xmm0, xmm0, xmm1
	jmp .Le3523
.Le351b:
	mov rdi, r13
	call get_lowest_wheel_offset
.Le3523:
	mov rdi, rbx
	vmovss dword ptr [rip + vehicles_int_2d9820], xmm0
	call is_valid_pointer
	xor ecx, ecx
	test eax, eax
	mov rdx, rbx
	cmove rdx, rcx
	mov qword ptr [rip + scaled_suspension_data], rdx
	je .Le359e
	mov eax, dword ptr [rbx + 516]
	vxorps xmm0, xmm0, xmm0
	mov dword ptr [rip + scaled_suspension_owner], eax
	vmovss xmm1, dword ptr [rbx + 720]
	vucomiss xmm1, xmm0
	jne .Le3587
	jp .Le3587
	vmovss xmm1, dword ptr [rbx + 724]
	vucomiss xmm1, xmm0
	jne .Le3587
	jp .Le3587
	vcmpeqss xmm0, xmm0, dword ptr [rbx + 728]
	vmovd ecx, xmm0
	and ecx, 1
.Le3587:
	mov dword ptr [rip + vehicles_data_2d97bc], ecx
	cmp eax, 4
	jbe .Le35a8
	and dword ptr [rip + scaled_suspension_owner], 0
	jmp .Le36a2
.Le359e:
	and qword ptr [rip + scaled_suspension_owner], 0
	xor eax, eax
.Le35a8:
	mov r14d, eax
	lea r15, [rip + vehicles_data_2d97c0]
	xor ebx, ebx
.Le35b4:
	cmp r14, rbx
	je .Le35ec
	mov rdi, r13
	mov esi, ebx
	call get_vehicle_suspension_entry
	test rax, rax
	je .Le35e3
	mov ecx, dword ptr [rax + 8]
	mov dword ptr [r15 + 8], ecx
	mov rcx, qword ptr [rax]
	mov qword ptr [r15], rcx
	mov rcx, qword ptr [rax]
	mov qword ptr [r15 + 48], rcx
	mov eax, dword ptr [rax + 8]
	mov dword ptr [r15 + 56], eax
.Le35e3:
	inc rbx
	add r15, 12
	jmp .Le35b4
.Le35ec:
	mov rax, qword ptr [rbp - 80]
	vxorps xmm0, xmm0, xmm0
	xor ebx, ebx
	lea r15, [rip + scaled_suspension_data]
	vmovups ymmword ptr [rip + vehicles_block_2d9938], ymm0
	vmovups ymmword ptr [rip + vehicles_block_2d9918], ymm0
	vmovups ymmword ptr [rip + vehicles_block_2d98f8], ymm0
	vmovups ymmword ptr [rip + scaled_suspension_originals], ymm0
	mov r14, qword ptr [rax + 408]
.Le3624:
	cmp rbx, 4
	je .Le368a
	mov rdi, r13
	mov esi, ebx
	vzeroupper
	call get_vehicle_wheel_entry
	test rax, rax
	je .Le3671
	movzx ecx, word ptr [rax + 180]
	cmp cx, word ptr [r14 + 54]
	jae .Le3671
	mov rdx, qword ptr [r14 + 40]
	imul rcx, rcx, 80
	mov rcx, qword ptr [rdx + rcx + 48]
	test rcx, rcx
	je .Le3671
	cmp byte ptr [rcx + 16], 8
	jne .Le3671
	mov qword ptr [r15 + 8*rbx + 120], rcx
	vmovss xmm0, dword ptr [rax + 1164]
	jmp .Le367b
.Le3671:
	and qword ptr [r15 + 8*rbx + 120], 0
	vxorps xmm0, xmm0, xmm0
.Le367b:
	vmovss dword ptr [r15 + 4*rbx + 152], xmm0
	inc rbx
	jmp .Le3624
.Le368a:
	push 1
	pop rbx
	mov rdi, r13
	mov esi, ebx
	vzeroupper
	call hook_scaled_vehicle_vtables
	test eax, eax
	jne .Le30bd
.Le36a2:
	mov rax, qword ptr [rbp - 72]
	and qword ptr [rax], 0
	jmp .Le3093
	.size begin_vehicle_resizing, . - begin_vehicle_resizing
.endif

// Unsure: tells whether an entity carries 17 or more attached objects of type 4.
.ifndef FROM_C_has_many_type_four_children
	.section .text.has_many_type_four_children,"ax",@progbits
	.globl has_many_type_four_children
	.type has_many_type_four_children,@function
has_many_type_four_children:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov rbx, rdi
	mov edi, dword ptr [rdi + 156]
	mov eax, GAME_CODE_417710
	call rax
	mov rdi, rax
	mov r14, rax
	call is_valid_pointer
	xor r13d, r13d
	test eax, eax
	je .Le36e5
	mov r14, qword ptr [r14 + 24]
	jmp .Le36e8
.Le36e5:
	xor r14d, r14d
.Le36e8:
	push -64
	pop r12
.Le36ec:
	mov rdi, r14
	call is_valid_pointer
	test eax, eax
	je .Le3736
	test r12d, r12d
	je .Le3736
	mov edi, dword ptr [r14 + 156]
	mov eax, GAME_CODE_417710
	call rax
	mov rdi, rax
	mov r15, rax
	call is_valid_pointer
	test eax, eax
	je .Le3736
	cmp qword ptr [r15 + 16], rbx
	jne .Le3736
	xor eax, eax
	cmp byte ptr [r14 + 48], 4
	mov r14, qword ptr [r15 + 32]
	sete al
	inc r12d
	add r13d, eax
	jmp .Le36ec
.Le3736:
	xor eax, eax
	cmp r13d, 17
	setae al
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size has_many_type_four_children, . - has_many_type_four_children
.endif

// Unsure: returns a distance for a mode, unlimited for mode 3.
.ifndef FROM_C_get_distance_limit_for_mode
	.section .text.get_distance_limit_for_mode,"ax",@progbits
	.globl get_distance_limit_for_mode
	.type get_distance_limit_for_mode,@function
get_distance_limit_for_mode:
	xor eax, eax
	cmp edi, 4
	sete cl
	cmp edi, 3
	je .Le376a
	mov al, cl
	lea rdx, [rip + vehicles_data_243288]
	vmovss xmm0, dword ptr [rdx + 4*rax]
	ret
.Le376a:
	vmovss xmm0, dword ptr [rip + int_2408bc]
	ret
	.size get_distance_limit_for_mode, . - get_distance_limit_for_mode
.endif

// Returns the message that trains cannot be resized.
.ifndef FROM_C_get_resize_refusal_text
	.section .text.get_resize_refusal_text,"ax",@progbits
	.globl get_resize_refusal_text
	.type get_resize_refusal_text,@function
get_resize_refusal_text:
	push rbp
	mov rbp, rsp
	call get_vehicle_kind
	test eax, eax
	je .Le3784
	xor eax, eax
	pop rbp
	ret
.Le3784:
	lea rdi, [rip + aTrainsCannotBe]
	pop rbp
	jmp translate_text
	.size get_resize_refusal_text, . - get_resize_refusal_text
.endif

// Looks up a vehicle's model in a table and returns its kind from 1 to 4.
.ifndef FROM_C_get_vehicle_kind
	.section .text.get_vehicle_kind,"ax",@progbits
	.globl get_vehicle_kind
	.type get_vehicle_kind,@function
get_vehicle_kind:
	mov rcx, qword ptr [rdi + 32]
	xor eax, eax
	test rcx, rcx
	je .Le37f1
	mov rdx, qword ptr [rcx + 96]
	test rdx, rdx
	je .Le37f1
	lea rsi, [rip + data_2668f0]
	xor eax, eax
	xor ecx, ecx
.Le37b0:
	cmp rcx, -327
	je .Le37f1
	cmp qword ptr [rsi], rdx
	je .Le37c7
	dec rcx
	add rsi, 16
	jmp .Le37b0
.Le37c7:
	movzx edx, byte ptr [rsi + 13]
	test dl, 4
	jne .Le37ea
	test dl, 8
	jne .Le37ee
	test dl, 3
	jne .Le37f1
	mov edx, 4294967137
	xor eax, eax
	sub edx, ecx
	cmp edx, 27
	adc eax, 1
	ret
.Le37ea:
	push 3
	jmp .Le37f0
.Le37ee:
	push 4
.Le37f0:
	pop rax
.Le37f1:
	ret
	.size get_vehicle_kind, . - get_vehicle_kind
.endif

// Moves a vehicle's size a step toward the chosen value.
.ifndef FROM_C_step_vehicle_size_toward_target
	.section .text.step_vehicle_size_toward_target,"ax",@progbits
	.globl step_vehicle_size_toward_target
	.type step_vehicle_size_toward_target,@function
step_vehicle_size_toward_target:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov r15d, dword ptr [rdi + 72]
	cmp dword ptr [rdi + 58456], 0
	mov r14d, dword ptr [rdi + 58420]
	mov rbx, rdi
	mov edi, r15d
	jne .Le3839
	mov rdi, rbx
	mov dword ptr [rbx + 58456], 1
	call is_vehicle_parked_on_wheels
	mov rdi, rbx
	mov dword ptr [rbx + 58460], eax
	call reapply_trailer_after_resize
	mov edi, dword ptr [rbx + 72]
.Le3839:
	sub r14d, r15d
	imul ecx, r15d, 12
	push 100
	pop rsi
	mov eax, ecx
	add ecx, 99
	cdq
	idiv esi
	cmp ecx, 199
	push 1
	pop rcx
	cmovae ecx, eax
	mov esi, ecx
	neg esi
	cmp r14d, esi
	cmovg esi, r14d
	cmp r14d, ecx
	cmovg esi, ecx
	add esi, edi
	mov rdi, rbx
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	jmp set_vehicle_size
	.size step_vehicle_size_toward_target, . - step_vehicle_size_toward_target
.endif

// Writes the chosen size to every part of a resized vehicle each frame.
.ifndef FROM_C_apply_vehicle_scale_each_frame
	.section .text.apply_vehicle_scale_each_frame,"ax",@progbits
	.globl apply_vehicle_scale_each_frame
	.type apply_vehicle_scale_each_frame,@function
apply_vehicle_scale_each_frame:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 120
	vcvtsi2ss xmm0, xmm15, dword ptr [rdi + 72]
	mov r15, rdi
	vdivss xmm0, xmm0, dword ptr [rip + int_240a00]
	vmovaps xmm1, xmm0
	vmovss dword ptr [rbp - 44], xmm0
	call scale_vehicle_fragment_list
	vmovss xmm0, dword ptr [rbp - 44]
	mov rdi, r15
	call write_vehicle_scale_fields
	push 1
	pop r14
	mov rdi, r15
	mov esi, r14d
	call scale_vehicle_model_parts
	mov rdi, r15
	xor esi, esi
	call switch_vehicle_extra_effects
	vmovss xmm0, dword ptr [rbp - 44]
	mov rdi, r15
	call reposition_scaled_vehicle_occupants
	cmp qword ptr [r15 + 32], 0
	je .Le38f6
	vmovss xmm0, dword ptr [rbp - 44]
	mov rdi, r15
	vmovaps xmm1, xmm0
	call scale_vehicle_collision_shapes
.Le38f6:
	mov rax, qword ptr [r15 + 16]
	vmovss xmm0, dword ptr [rax + 76]
	vucomiss xmm0, dword ptr [r15 + 55376]
	jne .Le390c
	jnp .Le3914
.Le390c:
	mov rdi, r15
	call refresh_vehicle_physics
.Le3914:
	mov rdi, r15
	xor esi, esi
	xor ebx, ebx
	call set_scaled_part_flags
	vbroadcastss xmm0, dword ptr [rip + int_240984]
	vmovss xmm4, dword ptr [rbp - 44]
	mov eax, dword ptr [r15 + 48]
	lea rcx, [r15 + 47696]
	lea rdx, [r15 + 47704]
	lea rsi, [rip + vehicles_data_266810]
	xor edi, edi
.Le3949:
	cmp rdi, rax
	je .Le39c3
	imul r8, rdi, 48
	xor r9d, r9d
	mov r8, qword ptr [rcx + r8]
.Le3959:
	cmp r9, 18
	je .Le39ba
	movzx r10d, word ptr [r9 + rsi]
	vmovss xmm2, dword ptr [rdx + 2*r9]
	vmovss xmm1, dword ptr [r8 + r10]
	vmulss xmm3, xmm4, xmm2
	vucomiss xmm1, xmm3
	jne .Le397c
	jnp .Le39b4
.Le397c:
	vsubss xmm3, xmm1, xmm2
	vfnmadd213ss xmm2, xmm4, xmm1
	vandps xmm3, xmm3, xmm0
	vandps xmm2, xmm2, xmm0
	vucomiss xmm2, xmm3
	jbe .Le39aa
	vmovss dword ptr [rdx + 2*r9], xmm1
	mov ebx, r14d
	vmulss xmm1, xmm4, dword ptr [r8 + r10]
	vmovss dword ptr [r8 + r10], xmm1
	jmp .Le39b4
.Le39aa:
	vdivss xmm1, xmm1, xmm4
	vmovss dword ptr [rdx + 2*r9], xmm1
.Le39b4:
	add r9, 2
	jmp .Le3959
.Le39ba:
	inc rdi
	add rdx, 48
	jmp .Le3949
.Le39c3:
	test ebx, ebx
	je .Le39d8
	mov rdi, qword ptr [r15 + 32]
	call mark_vehicle_parts_dirty
	mov rdi, r15
	call scale_wheel_positions
.Le39d8:
	mov rcx, qword ptr [r15 + 16]
	mov esi, dword ptr [r15 + 44]
	mov qword ptr [rbp - 152], r15
	mov rdx, qword ptr [r15 + 24]
	lea r12, [r15 + 80]
	xor r13d, r13d
	mov rax, qword ptr [rcx + 256]
	mov qword ptr [rbp - 144], rcx
	mov rcx, qword ptr [rcx + 360]
	imul r15, rsi, 248
	mov rax, qword ptr [rax + 408]
	mov qword ptr [rbp - 112], rcx
	add r15, 248
	mov qword ptr [rbp - 120], rax
	movzx eax, word ptr [rdx + 154]
	mov qword ptr [rbp - 104], rdx
	mov qword ptr [rbp - 128], rax
	mov qword ptr [rbp - 96], rsi
	push 48
	pop r14
	mov dword ptr [rbp - 84], 0
	mov dword ptr [rbp - 60], 0
	mov qword ptr [rbp - 80], r12
.Le3a4d:
	cmp r13, qword ptr [rbp - 128]
	je .Le3c74
	mov rdi, qword ptr [rbp - 120]
	call is_valid_pointer
	test eax, eax
	je .Le3c74
	mov rdi, qword ptr [rbp - 112]
	call is_valid_pointer
	test eax, eax
	je .Le3c74
	mov qword ptr [rbp - 56], r14
	mov rax, qword ptr [rbp - 104]
	mov rbx, qword ptr [rax + 112]
	mov r14, qword ptr [rbx + 8*r13]
	mov rdi, r14
	call is_valid_pointer
	test eax, eax
	je .Le3abf
	cmp r13, qword ptr [rbp - 96]
	jae .Le3aa8
	imul rax, r13, 248
	cmp qword ptr [r12 + rax], r14
	je .Le3abf
.Le3aa8:
	xor eax, eax
.Le3aaa:
	lea rcx, [rax + 248]
	cmp r15, rcx
	je .Le3ac8
	cmp qword ptr [r12 + rax], r14
	mov rax, rcx
	jne .Le3aaa
.Le3abf:
	mov r14, qword ptr [rbp - 56]
	jmp .Le3b83
.Le3ac8:
	imul rax, r13, 6
	mov rcx, qword ptr [rbp - 112]
	movzx eax, word ptr [rcx + rax]
	mov rcx, qword ptr [rbp - 120]
	cmp ax, word ptr [rcx + 54]
	jae .Le3aed
	mov rcx, qword ptr [rcx + 40]
	imul rax, rax, 80
	mov r12, qword ptr [rcx + rax + 48]
	jmp .Le3af0
.Le3aed:
	xor r12d, r12d
.Le3af0:
	mov rdi, r12
	call is_valid_pointer
	test eax, eax
	je .Le3b7b
	mov al, byte ptr [r12 + 16]
	cmp al, byte ptr [r14 + 16]
	jne .Le3b7b
	mov rdi, r14
	mov qword ptr [rbp - 72], r12
	call get_joint_scalable_value_count
	test eax, eax
	je .Le3b7b
	mov r12, qword ptr [rbp - 80]
	cmp r14, qword ptr [rbp - 72]
	jne .Le3b3e
	mov rdi, qword ptr [rbp - 144]
	mov esi, r13d
	mov eax, GAME_CODE_2DD5710
	call rax
	mov rax, qword ptr [rbp - 104]
	mov rbx, qword ptr [rax + 112]
	mov r14, qword ptr [rbx + 8*r13]
.Le3b3e:
	mov edx, dword ptr [rbp - 60]
	mov rcx, qword ptr [rbp - 96]
	cmp edx, ecx
	mov eax, edx
	cmovbe edx, ecx
	mov dword ptr [rbp - 60], edx
.Le3b4f:
	cmp rax, rcx
	jae .Le3b92
	imul rcx, rax, 248
	xor edx, edx
	add rcx, r12
.Le3b60:
	cmp qword ptr [rbp - 128], rdx
	je .Le3b8f
	mov rsi, qword ptr [rbx + 8*rdx]
	inc rdx
	cmp rsi, qword ptr [rcx]
	jne .Le3b60
	mov rcx, qword ptr [rbp - 96]
	inc rax
	jmp .Le3b4f
.Le3b7b:
	mov r14, qword ptr [rbp - 56]
.Le3b7f:
	mov r12, qword ptr [rbp - 80]
.Le3b83:
	inc r13
	add r14, 64
	jmp .Le3a4d
.Le3b8f:
	mov dword ptr [rbp - 60], eax
.Le3b92:
	mov rdi, r14
	call is_valid_pointer
	test eax, eax
	je .Le3abf
	mov rsi, qword ptr [rbp - 72]
	cmp r14, rsi
	je .Le3abf
	mov eax, dword ptr [rbp - 60]
	cmp eax, dword ptr [rbp - 96]
	je .Le3abf
	cmp dword ptr [r14 + 60], 1
	jne .Le3abf
	mov eax, dword ptr [rbp - 60]
	mov rdi, r14
	imul rbx, rax, 248
	lea rax, [r12 + rbx]
	mov qword ptr [rbp - 136], rax
	vmovss xmm0, dword ptr [rbp - 44]
	call choose_joint_scale_factor
	lea rbx, [r12 + rbx + 212]
	mov r12, qword ptr [rbp - 136]
	mov rax, qword ptr [rbp - 72]
	mov rsi, r14
	vmovss dword ptr [rbp - 72], xmm0
	mov rdi, r12
	mov qword ptr [rbx - 204], rax
	call save_joint_base_values
	vmovss xmm1, dword ptr [rbp - 44]
	mov r14, qword ptr [rbp - 56]
	xor eax, eax
.Le3c1d:
	cmp rax, 2
	je .Le3c53
	mov rcx, qword ptr [rbp - 104]
	xor edx, edx
	mov rcx, qword ptr [rcx + 8*rax + 120]
	add rcx, r14
.Le3c31:
	cmp rdx, 3
	je .Le3c4a
	vmovss xmm0, dword ptr [rcx + 4*rdx]
	vdivss xmm0, xmm0, xmm1
	vmovss dword ptr [rbx + 4*rdx], xmm0
	inc rdx
	jmp .Le3c31
.Le3c4a:
	inc rax
	add rbx, 12
	jmp .Le3c1d
.Le3c53:
	vmovss xmm0, dword ptr [rbp - 72]
	mov rdi, r12
	vcmpneqss xmm2, xmm0, xmm1
	vmovd esi, xmm2
	and esi, 1
	call apply_scale_to_joint
	or dword ptr [rbp - 84], eax
	jmp .Le3b7f
.Le3c74:
	cmp dword ptr [rbp - 84], 0
	mov rbx, qword ptr [rbp - 152]
	je .Le3c8a
	mov rdi, qword ptr [rbx + 24]
	call refresh_fragment_group
.Le3c8a:
	mov rdi, rbx
	call apply_scale_to_all_joints
	cmp dword ptr [rbx + 58416], 3
	jne .Le3cab
	vmovss xmm0, dword ptr [rbx + 55372]
	mov rdi, rbx
	call scale_vehicle_suspension_data
.Le3cab:
	cmp rbx, qword ptr [rip + resized_vehicle]
	je .Le3cc3
	add rsp, 120
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.Le3cc3:
	vmovss xmm0, dword ptr [rbx + 55372]
	mov rdi, rbx
	call scale_vehicle_attached_systems
	vmovss xmm0, dword ptr [rbx + 55372]
	mov rdi, rbx
	vmovaps xmm1, xmm0
	add rsp, 120
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp scale_matching_vehicle_values
	.size apply_vehicle_scale_each_frame, . - apply_vehicle_scale_each_frame
.endif

// Handles the player and other entities around a resized vehicle.
.ifndef FROM_C_update_scaled_vehicle_riders
	.section .text.update_scaled_vehicle_riders,"ax",@progbits
	.globl update_scaled_vehicle_riders
	.type update_scaled_vehicle_riders,@function
update_scaled_vehicle_riders:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 104
	mov rbx, rdi
	lea rdi, [rbp - 144]
	call get_player_ped
	test rax, rax
	je .Le3d2c
	lea rdi, [rbp - 144]
	call get_entity_from_handle
	mov qword ptr [rbp - 64], rax
	jmp .Le3d34
.Le3d2c:
	mov qword ptr [rbp - 64], 0
.Le3d34:
	mov rax, qword ptr [rbx]
	mov qword ptr [rbp - 48], rbx
	mov edi, dword ptr [rax + 156]
	mov eax, GAME_CODE_417710
	call rax
	mov rdi, rax
	mov r14, rax
	call is_valid_pointer
	mov qword ptr [rbp - 72], 0
	test eax, eax
	je .Le3d65
	mov rcx, qword ptr [r14 + 24]
	jmp .Le3d67
.Le3d65:
	xor ecx, ecx
.Le3d67:
	mov r14, qword ptr [rbp - 48]
	and dword ptr [rbp - 88], 0
	and qword ptr [rbp - 96], 0
	lea rax, [r14 + 57056]
	mov qword ptr [rbp - 104], rax
	push 64
	pop rbx
.Le3d82:
	mov rdi, rcx
	mov r13, rcx
	call is_valid_pointer
	add ebx, -1
	setb cl
	test eax, eax
	je .Le40ae
	test cl, cl
	je .Le40ae
	mov edi, dword ptr [r13 + 156]
	mov eax, GAME_CODE_417710
	call rax
	mov rdi, rax
	mov r12, rax
	call is_valid_pointer
	test eax, eax
	je .Le40ae
	mov r15, qword ptr [r14]
	cmp qword ptr [r12 + 16], r15
	jne .Le40ae
	cmp byte ptr [r13 + 48], 3
	mov rcx, qword ptr [r12 + 32]
	jne .Le3d82
	cmp byte ptr [r12 + 332], 2
	jne .Le3d82
	mov rdi, r15
	mov qword ptr [rbp - 56], rcx
	call get_vehicle_seat_count
	mov r14d, eax
.Le3df8:
	test r14d, r14d
	jle .Le4083
	dec r14d
	mov rdi, r15
	mov esi, r14d
	call get_vehicle_seat_occupant
	mov ecx, dword ptr [r13 + 156]
	mov edx, 131071
	and ecx, edx
	cmp eax, ecx
	jne .Le3df8
	mov r14, qword ptr [rbp - 48]
	movsx esi, word ptr [r12 + 328]
	lea rdx, [rbp - 116]
	mov rdi, r14
	call get_bone_world_position
	vmovss xmm1, dword ptr [rip + int_23fd10]
	vmovss xmm2, dword ptr [rip + int_23ffc8]
	mov rdx, qword ptr [rbp - 64]
	test rax, rax
	je .Le3e97
	xor ecx, ecx
.Le3e55:
	cmp rcx, 3
	je .Le3e97
	vdivss xmm0, xmm1, dword ptr [r14 + 55372]
	vaddss xmm0, xmm0, xmm2
	vmulss xmm0, xmm0, dword ptr [rbp + 4*rcx - 116]
	vmovss dword ptr [r12 + 4*rcx + 80], xmm0
	cmp r13, rdx
	jne .Le3e92
	vdivss xmm0, xmm1, dword ptr [r14 + 55372]
	vaddss xmm0, xmm0, xmm2
	vmulss xmm0, xmm0, dword ptr [rax + 4*rcx]
	vmovss dword ptr [rbp + 4*rcx - 96], xmm0
.Le3e92:
	inc rcx
	jmp .Le3e55
.Le3e97:
	mov rcx, qword ptr [rbp - 104]
	xor eax, eax
	push 17
	pop r14
.Le3ea1:
	cmp rax, 17
	je .Le3ec2
	mov rdx, qword ptr [rcx]
	cmp rdx, r13
	je .Le3ebf
	test rdx, rdx
	cmove r14d, eax
	inc rax
	add rcx, 80
	jmp .Le3ea1
.Le3ebf:
	mov r14d, eax
.Le3ec2:
	mov rax, qword ptr [rbp - 48]
	mov rcx, qword ptr [rbp - 56]
	vmovss xmm0, dword ptr [rax + 55372]
	vucomiss xmm0, xmm1
	jne .Le3ede
	jnp .Le3fa8
.Le3ede:
	cmp r14d, 17
	je .Le3fa8
	mov eax, r14d
	mov rcx, qword ptr [rbp - 104]
	imul rax, rax, 80
	cmp qword ptr [rcx + rax], 0
	lea r12, [rcx + rax]
	jne .Le3f21
	lea rsi, [r12 + 8]
	mov rdi, r13
	mov qword ptr [r12], r13
	call get_entity_script_handle
	mov rax, qword ptr [rbp - 48]
	and dword ptr [r12 + 40], 0
	vmovss xmm0, dword ptr [rax + 55372]
.Le3f21:
	mov rax, qword ptr [rbp - 48]
	lea rsi, [r12 + 48]
	mov r15, qword ptr [rax]
	mov rax, qword ptr [r15 + 32]
	vmovss xmm1, dword ptr [r15 + 68]
	mov rdi, r15
	vmulss xmm0, xmm0, dword ptr [rax + 64]
	vmulss xmm1, xmm1, xmm1
	vmovss dword ptr [rbp - 80], xmm0
	vmovss xmm0, dword ptr [r15 + 64]
	vfmadd231ss xmm1, xmm0, xmm0
	vsqrtss xmm0, xmm1, xmm1
	vmovss dword ptr [rbp - 76], xmm0
	call get_entity_coords_2d
	mov rax, qword ptr [rbp - 48]
	vmovss xmm1, dword ptr [rbp - 76]
	vmovss xmm0, dword ptr [rip + int_23fd10]
	vucomiss xmm1, dword ptr [rip + int_240764]
	mov rax, qword ptr [rax]
	vaddss xmm0, xmm0, dword ptr [rax + 120]
	vmovss dword ptr [r12 + 56], xmm0
	jbe .Le3fb1
	vmovss xmm0, dword ptr [r15 + 64]
	vdivss xmm0, xmm0, xmm1
	vmovss dword ptr [r12 + 60], xmm0
	vmovss xmm0, dword ptr [r15 + 68]
	vdivss xmm0, xmm0, xmm1
	jmp .Le3fbe
.Le3fa8:
	mov r14, qword ptr [rbp - 48]
	jmp .Le3d82
.Le3fb1:
	vxorps xmm0, xmm0, xmm0
	mov dword ptr [r12 + 60], 1065353216
.Le3fbe:
	vmovss xmm1, dword ptr [rbp - 80]
	vmovss dword ptr [r12 + 64], xmm0
	mov rax, qword ptr [rbp - 48]
	mov rdx, qword ptr [rbp - 64]
	vaddss xmm0, xmm1, dword ptr [rip + int_240568]
	vcmpltss xmm1, xmm1, dword ptr [rip + int_23ffdc]
	mov eax, dword ptr [rax + 58416]
	cmp eax, 3
	jne .Le3ffd
	vbroadcastss xmm2, dword ptr [rip + int_2408c4]
	vblendvps xmm0, xmm2, xmm0, xmm1
.Le3ffd:
	xor ecx, ecx
	vmovss dword ptr [r12 + 68], xmm0
	cmp eax, 2
	jg .Le4024
	mov rax, qword ptr [rbp - 48]
	xor ecx, ecx
	vmovss xmm0, dword ptr [rax + 55372]
	vucomiss xmm0, dword ptr [rip + int_240034]
	seta cl
.Le4024:
	mov rax, qword ptr [rbp - 48]
	mov dword ptr [r12 + 72], ecx
	vmovups xmm0, xmmword ptr [rax + 56]
	mov rax, qword ptr [rbp - 72]
	and dword ptr [r12 + 76], 0
	bts eax, r14d
	mov qword ptr [rbp - 72], rax
	vmovups xmmword ptr [r12 + 24], xmm0
	cmp r13, rdx
	je .Le4059
	call is_game_flag_set
	test eax, eax
	je .Le4090
.Le4059:
	vmovss xmm0, dword ptr [r12 + 40]
	vxorps xmm1, xmm1, xmm1
	vucomiss xmm0, xmm1
	jne .Le406c
	jnp .Le4083
.Le406c:
	vmovss xmm0, dword ptr [rip + int_23fd10]
	add r12, 40
	mov rdi, r13
	mov rsi, r12
	call set_entity_physics_scale
.Le4083:
	mov r14, qword ptr [rbp - 48]
.Le4087:
	mov rcx, qword ptr [rbp - 56]
	jmp .Le3d82
.Le4090:
	mov r14, qword ptr [rbp - 48]
	add r12, 40
	mov rdi, r13
	mov rsi, r12
	vmovss xmm0, dword ptr [r14 + 55372]
	call set_entity_physics_scale
	jmp .Le4087
.Le40ae:
	mov rdi, r14
	mov rsi, qword ptr [rbp - 72]
	call update_scaled_vehicle_attachments
	cmp r14, qword ptr [rip + resized_vehicle]
	jne .Le40d7
	mov eax, dword ptr [rbp - 88]
	mov rcx, qword ptr [rbp - 96]
	mov dword ptr [rip + int_2de7f8], eax
	mov qword ptr [rip + long_2de7f0], rcx
.Le40d7:
	add rsp, 104
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size update_scaled_vehicle_riders, . - update_scaled_vehicle_riders
.endif

// Gets the trailer hitched to a vehicle.
.ifndef FROM_C_get_vehicle_trailer
	.section .text.get_vehicle_trailer,"ax",@progbits
	.globl get_vehicle_trailer
	.type get_vehicle_trailer,@function
get_vehicle_trailer:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 24
	vxorps xmm0, xmm0, xmm0
	mov rbx, rsi
	mov r15, rdi
	vmovaps xmmword ptr [rbp - 48], xmm0
	call get_entity_from_handle
	mov rdi, rax
	call is_entity_vehicle
	xor r14d, r14d
	test eax, eax
	je .Le4169
	push 3
	pop rdx
	lea rcx, [rbp - 48]
	mov edi, NATIVE_GET_VEHICLE_TRAILER_VEHICLE
	mov rsi, r15
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	test al, 1
	je .Le4169
	mov rax, qword ptr [r15]
	cmp rax, qword ptr [rbp - 48]
	jne .Le4147
	mov rax, qword ptr [r15 + 8]
	cmp rax, qword ptr [rbp - 40]
	je .Le4169
.Le4147:
	lea rdi, [rbp - 48]
	call get_entity_from_handle
	mov rdi, rax
	call is_entity_vehicle
	test eax, eax
	je .Le4169
	vmovaps xmm0, xmmword ptr [rbp - 48]
	vmovups xmmword ptr [rbx], xmm0
	push 1
	pop r14
.Le4169:
	mov eax, r14d
	add rsp, 24
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size get_vehicle_trailer, . - get_vehicle_trailer
.endif

// Applies a size factor to an entity's physics record and drawing.
.ifndef FROM_C_set_entity_physics_scale
	.section .text.set_entity_physics_scale,"ax",@progbits
	.globl set_entity_physics_scale
	.type set_entity_physics_scale,@function
set_entity_physics_scale:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov ebx, dword ptr [rdi + 156]
	mov r15, rsi
	vmovss dword ptr [rbp - 64], xmm0
	mov r12, rdi
	mov esi, ebx
	call find_entity_physics_record
	test rax, rax
	je .Le42cd
	vmovss xmm4, dword ptr [rax + 48]
	vmovss xmm1, dword ptr [rbp - 64]
	mov r13b, byte ptr [rax + 16]
	mov r14, rax
	vmulss xmm0, xmm1, xmm4
	vcmpeqss xmm1, xmm1, dword ptr [rip + int_23fd10]
	vandnps xmm0, xmm1, xmm0
	vmovaps xmm3, xmm0
	test r13b, 1
	je .Le41e8
	vmovss xmm1, dword ptr [r14 + 52]
	vmovss xmm2, dword ptr [r15]
	vucomiss xmm1, xmm2
	jne .Le41e8
	jnp .Le41f0
.Le41e8:
	and dword ptr [r15], 0
	vxorps xmm2, xmm2, xmm2
.Le41f0:
	vxorps xmm1, xmm1, xmm1
	vucomiss xmm3, xmm1
	jne .Le41fc
	jnp .Le4229
.Le41fc:
	mov rdi, r12
	mov esi, ebx
	vmovaps xmmword ptr [rbp - 64], xmm0
	vmovss dword ptr [rbp - 48], xmm3
	vmovss dword ptr [rbp - 44], xmm4
	call remember_scaled_entity
	vmovss xmm4, dword ptr [rbp - 44]
	vmovss xmm3, dword ptr [rbp - 48]
	vmovaps xmm0, xmmword ptr [rbp - 64]
	vmovss xmm2, dword ptr [r15]
.Le4229:
	push 1
	pop r12
	vucomiss xmm3, xmm2
	jne .Le4239
	jnp .Le42d0
.Le4239:
	test r13b, 1
	je .Le424f
	vxorps xmm1, xmm1, xmm1
	vucomiss xmm2, xmm1
	jne .Le424f
	jnp .Le42d0
.Le424f:
	vucomiss xmm4, dword ptr [rip + int_240138]
	jb .Le42d0
	vmovss xmm1, dword ptr [rip + int_23ff68]
	vucomiss xmm1, xmm4
	jb .Le42d0
	vxorps xmm1, xmm1, xmm1
	vucomiss xmm2, xmm1
	jne .Le427f
	jp .Le427f
	vmovss xmm2, dword ptr [r14 + 52]
	vmovss dword ptr [r15 + 4], xmm2
.Le427f:
	vucomiss xmm3, xmm1
	vmovss dword ptr [r15], xmm0
	jne .Le4292
	jp .Le4292
	vmovss xmm0, dword ptr [r15 + 4]
.Le4292:
	vmovss dword ptr [r14 + 52], xmm0
	vucomiss xmm3, xmm1
	mov rdi, r14
	mov dl, byte ptr [r14 + 16]
	setp al
	setne cl
	or cl, al
	mov eax, GAME_CODE_5E8E190
	and dl, -2
	or dl, cl
	mov byte ptr [r14 + 16], dl
	call rax
	mov eax, GAME_CODE_4113B0
	mov edi, ebx
	call rax
	or byte ptr [rax + 556], 32
	jmp .Le42d0
.Le42cd:
	xor r12d, r12d
.Le42d0:
	mov eax, r12d
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size set_entity_physics_scale, . - set_entity_physics_scale
.endif

// Keeps an entity and its factor in a 48-entry cache for 300 frames.
.ifndef FROM_C_remember_scaled_entity
	.section .text.remember_scaled_entity,"ax",@progbits
	.globl remember_scaled_entity
	.type remember_scaled_entity,@function
remember_scaled_entity:
	lea rdx, [rip + scaled_entity_list]
	xor ecx, ecx
	mov rax, rdx
.Le43a6:
	cmp rcx, 1920
	je .Le43e8
	mov r9d, dword ptr [rcx + rdx + 28]
	lea r8, [rdx + rcx]
	test r9d, r9d
	je .Le43d6
	cmp qword ptr [r8], rdi
	jne .Le43d6
	cmp dword ptr [rcx + rdx + 24], esi
	jne .Le43d6
	vmovss xmm1, dword ptr [rcx + rdx + 32]
	vucomiss xmm1, xmm0
	jne .Le43d6
	jnp .Le4406
.Le43d6:
	cmp r9d, dword ptr [rax + 28]
	jb .Le43df
	mov r8, rax
.Le43df:
	add rcx, 40
	mov rax, r8
	jmp .Le43a6
.Le43e8:
	mov qword ptr [rax], rdi
	mov dword ptr [rax + 24], esi
	vmovss dword ptr [rax + 32], xmm0
	mov dword ptr [rax + 28], 300
	add rax, 8
	mov rsi, rax
	jmp get_entity_script_handle
.Le4406:
	lea rax, [rip + scaled_entity_list]
	mov dword ptr [rcx + rax + 28], 300
	ret
	.size remember_scaled_entity, . - remember_scaled_entity
.endif

// Puts the player into a chosen vehicle seat.
.ifndef FROM_C_warp_player_into_seat
	.section .text.warp_player_into_seat,"ax",@progbits
	.globl warp_player_into_seat
	.type warp_player_into_seat,@function
warp_player_into_seat:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov r14, rdi
	lea rdi, [rip + aWarpVehXSeatD]
	xor eax, eax
	vmovss dword ptr [rbp - 32], xmm1
	vmovss dword ptr [rbp - 28], xmm0
	mov r15d, edx
	mov rbx, rsi
	call write_log_line
	lea rsi, [rip + vehicles_block_2d9770]
	mov rdi, rbx
	call get_entity_script_handle
	mov esi, r15d
	mov rdi, r14
	not esi
	shr esi, 31
	call set_ped_seat_config_flag
	mov qword ptr [rip + seat_warp_vehicle], rbx
	mov dword ptr [rip + int_2d9798], r15d
	inc r15d
	mov rdi, rbx
	mov esi, r15d
	call get_vehicle_seat_occupant
	mov edi, GAME_E0DBCB0
	mov r15d, eax
	call read_game_global_pointer
	test rax, rax
	je .Le46f1
	mov ecx, 131071
	and ecx, dword ptr [rax + 156]
	cmp r15d, ecx
	je .Le472a
.Le46f1:
	mov rdi, r14
	call retry_seat_warp
	vmovss xmm0, dword ptr [rbp - 28]
	mov dword ptr [rip + has_pending_seat_warp], 1
	vmovss dword ptr [rip + int_2d9780], xmm0
	vmovss xmm0, dword ptr [rbp - 32]
	vmovss dword ptr [rip + int_2d9784], xmm0
	vmovss xmm0, dword ptr [rbx + 120]
	vmovss dword ptr [rip + int_2d9788], xmm0
.Le472a:
	push 3
	pop rdi
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	jmp play_ui_sound
	.size warp_player_into_seat, . - warp_player_into_seat
.endif

// Switches ped config flag 51 on or off.
.ifndef FROM_C_set_ped_seat_config_flag
	.section .text.set_ped_seat_config_flag,"ax",@progbits
	.globl set_ped_seat_config_flag
	.type set_ped_seat_config_flag,@function
set_ped_seat_config_flag:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 72
	vmovups xmm0, xmmword ptr [rdi]
	mov ebx, esi
	lea rsi, [rbp - 80]
	lea rcx, [rbp - 48]
	mov eax, ebx
	vmovaps xmmword ptr [rsi], xmm0
	vxorps xmm0, xmm0, xmm0
	mov qword ptr [rsi + 16], 51
	mov qword ptr [rsi + 24], rax
	vmovups ymmword ptr [rcx], ymm0
	push 4
	pop rdx
	mov edi, NATIVE_SET_PED_CONFIG_FLAG
	vzeroupper
	call call_native_guarded
	mov dword ptr [rip + int_2d97a0], ebx
	add rsp, 72
	pop rbx
	pop rbp
	ret
	.size set_ped_seat_config_flag, . - set_ped_seat_config_flag
.endif

// Sends the ped into the stored vehicle seat by native.
.ifndef FROM_C_retry_seat_warp
	.section .text.retry_seat_warp,"ax",@progbits
	.globl retry_seat_warp
	.type retry_seat_warp,@function
retry_seat_warp:
	push rbp
	mov rbp, rsp
	sub rsp, 80
	vmovups xmm0, xmmword ptr [rdi]
	vmovups xmm1, xmmword ptr [rip + vehicles_block_2d9770]
	movsxd rax, dword ptr [rip + int_2d9798]
	lea rsi, [rbp - 80]
	lea rcx, [rbp - 32]
	vmovaps xmmword ptr [rsi], xmm0
	vxorps xmm0, xmm0, xmm0
	vmovaps xmmword ptr [rsi + 16], xmm1
	mov qword ptr [rsi + 32], rax
	vmovups ymmword ptr [rcx], ymm0
	push 5
	pop rdx
	mov edi, NATIVE_SET_PED_INTO_VEHICLE
	vzeroupper
	call call_native_guarded
	and dword ptr [rip + int_2d979c], 0
	add rsp, 80
	pop rbp
	ret
	.size retry_seat_warp, . - retry_seat_warp
.endif

// Checks that a resized vehicle's physics objects still belong together.
.ifndef FROM_C_is_vehicle_physics_intact
	.section .text.is_vehicle_physics_intact,"ax",@progbits
	.globl is_vehicle_physics_intact
	.type is_vehicle_physics_intact,@function
is_vehicle_physics_intact:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov rdx, qword ptr [rdi]
	mov rcx, qword ptr [rdi + 8]
	xor ebx, ebx
	mov rax, qword ptr [rdx + 56]
	cmp rax, rcx
	jne .Le4821
	cmp qword ptr [rcx + 72], rdx
	jne .Le4821
	mov rdx, qword ptr [rdi + 16]
	cmp qword ptr [rcx + 352], rdx
	jne .Le4821
	cmp qword ptr [rdx + 256], rax
	jne .Le4821
	mov r14, qword ptr [rdi + 24]
	cmp qword ptr [rdx + 264], r14
	je .Le4828
.Le4821:
	mov eax, ebx
	pop rbx
	pop r14
	pop rbp
	ret
.Le4828:
	mov rdi, qword ptr [r14 + 112]
	call is_valid_pointer
	test eax, eax
	je .Le4821
	mov rdi, qword ptr [r14 + 120]
	call is_valid_pointer
	test eax, eax
	je .Le4821
	mov rdi, qword ptr [r14 + 128]
	call is_valid_pointer
	test eax, eax
	je .Le4821
	movzx eax, word ptr [r14 + 154]
	cmp ax, word ptr [r14 + 152]
	ja .Le4821
	xor ebx, ebx
	cmp ax, 193
	setb bl
	jmp .Le4821
	.size is_vehicle_physics_intact, . - is_vehicle_physics_intact
.endif

// Checks the wheel and part lists of a vehicle against each other.
.ifndef FROM_C_are_vehicle_wheels_consistent
	.section .text.are_vehicle_wheels_consistent,"ax",@progbits
	.globl are_vehicle_wheels_consistent
	.type are_vehicle_wheels_consistent,@function
are_vehicle_wheels_consistent:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov rbx, rsi
	mov r12, rdi
	call is_valid_pointer
	xor r15d, r15d
	test eax, eax
	je .Le4914
	cmp qword ptr [r12 + 8], rbx
	je .Le4926
.Le4914:
	mov eax, r15d
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.Le4926:
	mov r14, qword ptr [r12 + 152]
	mov rdi, r14
	call is_valid_pointer
	test eax, eax
	je .Le4914
	mov qword ptr [rbp - 56], r14
	mov r14d, dword ptr [r12 + 100]
	mov r13d, dword ptr [r12 + 148]
	lea eax, [r14 - 23]
	lea ecx, [r13 - 23]
	cmp eax, -22
	setb al
	cmp ecx, -21
	setb cl
	or cl, al
	jne .Le4914
	mov rdi, qword ptr [r12 + 104]
	mov qword ptr [rbp - 64], rdi
	call is_valid_pointer
	test eax, eax
	je .Le4914
	mov eax, r13d
	xor r12d, r12d
	mov qword ptr [rbp - 48], rax
.Le497f:
	cmp r14, r12
	je .Le49b4
	mov rax, qword ptr [rbp - 64]
	mov r13, qword ptr [rax + 8*r12]
	mov rdi, r13
	call is_valid_pointer
	xor r15d, r15d
	test eax, eax
	je .Le4914
	mov rdi, qword ptr [r13 + 8]
	call is_valid_pointer
	inc r12
	test eax, eax
	jne .Le497f
	jmp .Le4914
.Le49b4:
	mov r12, qword ptr [rbp - 56]
	xor ecx, ecx
.Le49ba:
	mov r14, rcx
	cmp qword ptr [rbp - 48], rcx
	je .Le49f0
	mov r15, qword ptr [r12 + 8*r14]
	mov rdi, r15
	call is_valid_pointer
	test eax, eax
	je .Le49f0
	cmp qword ptr [r15 + 4448], rbx
	jne .Le49f0
	mov rdi, qword ptr [r15 + 4480]
	call is_valid_pointer
	lea rcx, [r14 + 1]
	test eax, eax
	jne .Le49ba
.Le49f0:
	xor r15d, r15d
	cmp r14, qword ptr [rbp - 48]
	setae r15b
	jmp .Le4914
	.size are_vehicle_wheels_consistent, . - are_vehicle_wheels_consistent
.endif

// Checks that a pointer is a pool vehicle, optionally of one model.
.ifndef FROM_C_is_vehicle_of_model
	.section .text.is_vehicle_of_model,"ax",@progbits
	.globl is_vehicle_of_model
	.type is_vehicle_of_model,@function
is_vehicle_of_model:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov r14, rdi
	mov edi, GAME_DC27180
	mov ebx, esi
	call read_game_global_pointer
	mov rcx, rax
	test r14, r14
	setne al
	test rcx, rcx
	setne dl
	and dl, al
	xor eax, eax
	cmp dl, 1
	jne .Le4a48
	mov rdi, qword ptr [rcx + 32]
	mov rdx, r14
	test rdi, rdi
	sete sil
	sub rdx, qword ptr [rcx]
	setb r8b
	or r8b, sil
	je .Le4a4d
.Le4a48:
	pop rbx
	pop r14
	pop rbp
	ret
.Le4a4d:
	mov esi, dword ptr [rcx + 8]
	mov rax, rdx
	xor edx, edx
	div rsi
	mov rsi, rax
	xor eax, eax
	test rdx, rdx
	jne .Le4a48
	mov ecx, dword ptr [rcx + 12]
	cmp rsi, rcx
	jae .Le4a48
	mov ecx, dword ptr [rdi + 4*rsi]
	not ecx
	test ecx, 131071
	jne .Le4a48
	cmp byte ptr [r14 + 48], 2
	jne .Le4a48
	test ebx, ebx
	je .Le4a90
	mov rcx, qword ptr [r14 + 32]
	xor eax, eax
	cmp dword ptr [rcx + 104], ebx
	sete al
	jmp .Le4a48
.Le4a90:
	push 1
	pop rax
	jmp .Le4a48
	.size is_vehicle_of_model, . - is_vehicle_of_model
.endif

// Refreshes the trailer link when the size of the towing vehicle changes.
.ifndef FROM_C_reapply_trailer_after_resize
	.section .text.reapply_trailer_after_resize,"ax",@progbits
	.globl reapply_trailer_after_resize
	.type reapply_trailer_after_resize,@function
reapply_trailer_after_resize:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 40
	cmp rdi, qword ptr [rip + resized_vehicle]
	jne .Le4af3
	mov rbx, rdi
	mov eax, dword ptr [rdi + 72]
	cmp eax, dword ptr [rdi + 58420]
	je .Le4af3
	lea rdi, [rbx + 56]
	lea rsi, [rbp - 32]
	call get_vehicle_trailer
	test eax, eax
	je .Le4af3
	vmovaps xmm0, xmmword ptr [rbp - 32]
	vmovups xmmword ptr [rbx + 58440], xmm0
	mov rdx, qword ptr [rbx + 56]
	mov rcx, qword ptr [rbx + 64]
	and qword ptr [rsp], 0
	push 2
	pop rsi
	mov edi, NATIVE_DETACH_VEHICLE_FROM_TRAILER
	xor r8d, r8d
	xor r9d, r9d
	call call_native_with_arguments
.Le4af3:
	add rsp, 40
	pop rbx
	pop rbp
	ret
	.size reapply_trailer_after_resize, . - reapply_trailer_after_resize
.endif

// Tells whether a vehicle stands upright, on its wheels and nearly still.
.ifndef FROM_C_is_vehicle_parked_on_wheels
	.section .text.is_vehicle_parked_on_wheels,"ax",@progbits
	.globl is_vehicle_parked_on_wheels
	.type is_vehicle_parked_on_wheels,@function
is_vehicle_parked_on_wheels:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov eax, dword ptr [rdi + 48]
	mov rbx, rdi
	xor ecx, ecx
	xor esi, esi
	imul rdx, rax, 48
.Le4b12:
	cmp rdx, rsi
	je .Le4b2f
	mov rdi, qword ptr [rbx + rsi + 47696]
	cmp dword ptr [rdi + 160], 1
	sbb ecx, -1
	add rsi, 48
	jmp .Le4b12
.Le4b2f:
	test ecx, ecx
	sete dl
	add ecx, ecx
	cmp ecx, eax
	setb al
	xor r14d, r14d
	or al, dl
	jne .Le4b8c
	mov rax, qword ptr [rbx]
	vmovss xmm0, dword ptr [rax + 104]
	vucomiss xmm0, dword ptr [rip + int_24006c]
	jbe .Le4b8c
	lea r15, [rbx + 56]
	mov rdi, r15
	call get_entity_from_handle
	mov rdi, qword ptr [rbx]
	cmp rax, rdi
	jne .Le4b8c
	call is_entity_vehicle
	test eax, eax
	je .Le4b8c
	mov rdi, r15
	call get_entity_speed
	vmovss xmm1, dword ptr [rip + int_240138]
	xor r14d, r14d
	vucomiss xmm1, xmm0
	setae r14b
.Le4b8c:
	mov eax, r14d
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size is_vehicle_parked_on_wheels, . - is_vehicle_parked_on_wheels
.endif

// Changes a vehicle's size and lifts it so it does not sink into the ground.
.ifndef FROM_C_set_vehicle_size
	.section .text.set_vehicle_size,"ax",@progbits
	.globl set_vehicle_size
	.type set_vehicle_size,@function
set_vehicle_size:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 72
	vmovss xmm1, dword ptr [rip + int_240a00]
	vcvtsi2ss xmm0, xmm15, esi
	cmp dword ptr [rdi + 58416], 3
	mov ebx, esi
	mov r14, rdi
	vdivss xmm2, xmm0, xmm1
	vcvtsi2ss xmm0, xmm15, dword ptr [rdi + 72]
	vmovss dword ptr [rbp - 44], xmm2
	vdivss xmm0, xmm0, xmm1
	vmovss dword ptr [rbp - 48], xmm0
	jne .Le4ca8
	mov r15, qword ptr [r14]
	lea r12, [rbp - 104]
	mov rsi, r12
	vmovss xmm0, dword ptr [r15 + 120]
	mov rdi, r15
	vmovss dword ptr [rbp - 64], xmm0
	call get_entity_coords_2d
	lea r13, [rbp - 92]
	mov rdi, r15
	mov rsi, r13
	call get_entity_coords_2d
	vmovss xmm1, dword ptr [rbp - 64]
	vaddss xmm0, xmm1, dword ptr [rip + int_23fd10]
	vmovss dword ptr [r12 + 8], xmm0
	vmovss xmm0, dword ptr [rbp - 48]
	vmulss xmm0, xmm0, dword ptr [rip + vehicles_int_2d9820]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x71,0x99,0x05,0xe2,0xaf,0x15,0x00
.else
	.byte 0xc4,0xe2,0x71,0x99,0x05,0x3d,0xb2,0x15,0x00
.endif
	vxorps xmm1, xmm1, xmm1
	vmovss dword ptr [rbp - 52], xmm1
	vaddss xmm0, xmm0, dword ptr [rip + int_2407e4]
	vmovss dword ptr [r13 + 8], xmm0
	vmovss xmm0, dword ptr [r15 + 104]
	vucomiss xmm0, dword ptr [rip + int_24099c]
	jbe .Le4cca
	lea rcx, [r14 + 56]
	lea rdi, [rbp - 104]
	lea rsi, [rbp - 92]
	push 19
	pop rdx
	lea r8, [rbp - 80]
	xor r9d, r9d
	call cast_ray
	test eax, eax
	je .Le4cca
	vmovss xmm0, dword ptr [rbp - 72]
	vmovss xmm3, dword ptr [rbp - 64]
	vmovss xmm2, dword ptr [rbp - 44]
	vmovss xmm1, dword ptr [rbp - 48]
	vucomiss xmm3, xmm0
	jbe .Le4cda
	vdivss xmm1, xmm2, xmm1
	vsubss xmm0, xmm3, xmm0
	vaddss xmm1, xmm1, dword ptr [rip + int_23ffc8]
	jmp .Le4cc4
.Le4ca8:
	cmp dword ptr [r14 + 58460], 0
	je .Le4cd1
	mov rdi, r14
	call get_lowest_wheel_offset
	vmovss xmm2, dword ptr [rbp - 44]
	vsubss xmm1, xmm2, dword ptr [rbp - 48]
.Le4cc4:
	vmulss xmm0, xmm1, xmm0
	jmp .Le4cd5
.Le4cca:
	vmovss xmm2, dword ptr [rbp - 44]
	jmp .Le4cda
.Le4cd1:
	vxorps xmm0, xmm0, xmm0
.Le4cd5:
	vmovss dword ptr [rbp - 52], xmm0
.Le4cda:
	cmp r14, qword ptr [rip + resized_vehicle]
	jne .Le4cf5
	mov rax, qword ptr [r14]
	vmovss dword ptr [rip + vehicle_size_scale], xmm2
	mov qword ptr [rip + scaled_camera_vehicle], rax
.Le4cf5:
	mov rdi, r14
	call is_vehicle_physics_intact
	vmovss xmm1, dword ptr [rbp - 44]
	mov rdi, r14
	vmovss dword ptr [r14 + 55372], xmm1
	test eax, eax
	je .Le4de5
	vmovss xmm0, dword ptr [rbp - 48]
	call scale_vehicle_fragment_list
	vmovss xmm0, dword ptr [rbp - 44]
	mov rdi, r14
	call write_vehicle_scale_fields
	vmovss xmm0, dword ptr [rbp - 48]
	vmovss xmm1, dword ptr [rbp - 44]
	mov esi, dword ptr [r14 + 44]
	mov rdx, qword ptr [r14 + 24]
	lea rdi, [r14 + 80]
	call scale_fragment_joints
	mov r12, qword ptr [r14 + 8]
	mov r13, qword ptr [r12 + 48]
	mov r15, qword ptr [r12 + 32]
	mov rdi, r13
	call is_valid_pointer
	test eax, eax
	je .Le4da4
	cmp dword ptr [r13 + 20], 0
	je .Le4da4
	cmp dword ptr [r12 + 16], 0
	je .Le4da4
	mov eax, GAME_CODE_926C70
	mov rdi, r12
	xor esi, esi
	xor edx, edx
	call rax
	mov rdi, r15
	call is_valid_pointer
	test eax, eax
	je .Le4da4
	test byte ptr [r15 + 622], 2
	je .Le4da4
	mov rdi, qword ptr [r14 + 8]
	mov eax, GAME_CODE_4DC2A0
	xor esi, esi
	xor edx, edx
	call rax
.Le4da4:
	mov rdi, r14
	call refresh_vehicle_physics
	vmovss xmm0, dword ptr [rbp - 44]
	mov rdi, r14
	vcmpeqss xmm0, xmm0, dword ptr [rip + int_23fd10]
	vmovd esi, xmm0
	and esi, 1
	call set_scaled_part_flags
	vmovss xmm1, dword ptr [rbp - 44]
	mov rax, qword ptr [r14 + 8]
	vmulss xmm0, xmm1, dword ptr [r14 + 55360]
	vmovss dword ptr [rax + 172], xmm0
	jmp .Le4df3
.Le4de5:
	vmovaps xmm0, xmm1
	call write_vehicle_scale_fields
	vmovss xmm1, dword ptr [rbp - 44]
.Le4df3:
	vcmpneqss xmm0, xmm1, dword ptr [rip + int_23fd10]
	mov rdi, r14
	vmovd esi, xmm0
	and esi, 1
	call scale_vehicle_model_parts
	vmovss xmm0, dword ptr [rip + int_23fd10]
	mov rdi, r14
	vcmpeqss xmm0, xmm0, dword ptr [rbp - 44]
	vmovd esi, xmm0
	and esi, 1
	call switch_vehicle_extra_effects
	vmovss xmm0, dword ptr [rbp - 44]
	mov rdi, r14
	call reposition_scaled_vehicle_occupants
	mov r12, qword ptr [r14]
	push 50
	pop rsi
	mov rdi, r12
	call get_entity_extension
	cmp rax, qword ptr [r14 + 32]
	je .Le4f42
.Le4e4d:
	cmp dword ptr [r14 + 58416], 3
	jne .Le4e64
	vmovss xmm0, dword ptr [rbp - 44]
	mov rdi, r14
	call scale_vehicle_suspension_data
.Le4e64:
	cmp r14, qword ptr [rip + resized_vehicle]
	jne .Le4e95
	vcvtsi2ss xmm0, xmm15, dword ptr [r14 + 72]
	vmovss xmm1, dword ptr [rbp - 44]
	mov rdi, r14
	vdivss xmm0, xmm0, dword ptr [rip + int_240a00]
	call scale_matching_vehicle_values
	vmovss xmm0, dword ptr [rbp - 44]
	mov rdi, r14
	call scale_vehicle_attached_systems
.Le4e95:
	lea r15, [r14 + 56]
	mov rdi, r15
	call get_entity_from_handle
	mov rdi, qword ptr [r14]
	cmp rax, rdi
	jne .Le4f2f
	call is_entity_vehicle
	test eax, eax
	je .Le4f2f
	vmovss xmm1, dword ptr [rbp - 52]
	vxorps xmm0, xmm0, xmm0
	vucomiss xmm1, xmm0
	jne .Le4ec7
	jnp .Le4f17
.Le4ec7:
	mov r12, qword ptr [r14]
	lea r13, [rbp - 80]
	vmovss dword ptr [rbp - 52], xmm1
	mov rsi, r13
	mov rdi, r12
	call get_entity_coords_2d
	vmovss xmm0, dword ptr [rbp - 52]
	vaddss xmm0, xmm0, dword ptr [r12 + 120]
	vmovss dword ptr [r13 + 8], xmm0
	push 8
	pop rdx
	push 1
	pop r8
	mov edi, NATIVE_SET_ENTITY_COORDS_NO_OFFSET
	mov rsi, r15
	mov rcx, r13
	xor r9d, r9d
	call call_native_with_position
	vmovss xmm0, dword ptr [rbp - 44]
	mov rdi, r14
	call write_vehicle_scale_fields
.Le4f17:
	push 2
	pop rdx
	mov edi, NATIVE_ACTIVATE_PHYSICS
	mov rsi, r15
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
.Le4f2f:
	mov dword ptr [r14 + 72], ebx
	add rsp, 72
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.Le4f42:
	mov rdi, rax
	mov rsi, r12
	mov r15, rax
	call are_vehicle_wheels_consistent
	test eax, eax
	je .Le4e4d
	vmovss xmm0, dword ptr [rbp - 48]
	vmovss xmm1, dword ptr [rbp - 44]
	mov rdi, r14
	call scale_vehicle_collision_shapes
	vmovss xmm4, dword ptr [rbp - 48]
	vmovss xmm3, dword ptr [rbp - 44]
	mov eax, dword ptr [r15 + 148]
	lea rcx, [r14 + 47696]
	xor r9d, r9d
	lea rsi, [rip + vehicles_data_266810]
	mov qword ptr [rbp - 64], rax
	push 1
	pop rdi
	xor r8d, r8d
.Le4f96:
	cmp r8, qword ptr [rbp - 64]
	je .Le5024
	mov rdx, qword ptr [r15 + 152]
	mov r11d, dword ptr [r14 + 48]
	mov rax, r15
	lea r12, [r14 + 47704]
	xor r13d, r13d
	mov r10, qword ptr [rdx + 8*r8]
.Le4fbc:
	cmp r13, r11
	je .Le5019
	imul rdx, r13, 48
	cmp r10, qword ptr [rcx + rdx]
	je .Le4fd4
.Le4fcb:
	inc r13
	add r12, 48
	jmp .Le4fbc
.Le4fd4:
	xor edx, edx
.Le4fd6:
	cmp rdx, 18
	je .Le4fcb
	movzx r15d, word ptr [rdx + rsi]
	cmp ebx, 100
	jne .Le5000
	vmovss xmm0, dword ptr [r12 + 2*rdx]
	vmovss xmm1, dword ptr [r10 + r15]
	vmulss xmm2, xmm4, xmm0
	vucomiss xmm1, xmm2
	jne .Le5013
	jnp .Le5006
	jmp .Le5013
.Le5000:
	vmovss xmm0, dword ptr [r12 + 2*rdx]
.Le5006:
	vmulss xmm0, xmm3, xmm0
	mov r9d, edi
	vmovss dword ptr [r10 + r15], xmm0
.Le5013:
	add rdx, 2
	jmp .Le4fd6
.Le5019:
	inc r8
	mov r15, rax
	jmp .Le4f96
.Le5024:
	test r9d, r9d
	je .Le4e4d
	mov rdi, qword ptr [r14]
	call is_entity_vehicle
	test eax, eax
	je .Le4e4d
	mov rdi, r15
	call mark_vehicle_parts_dirty
	lea rdi, [r14 + 55380]
	mov ecx, 264
	xor eax, eax
	rep stosb byte ptr es:[rdi], al
	mov rdi, r14
	call scale_wheel_positions
	jmp .Le4e4d
	.size set_vehicle_size, . - set_vehicle_size
.endif

// Installs or removes the replaced function tables of a resized vehicle.
.ifndef FROM_C_hook_scaled_vehicle_vtables
	.section .text.hook_scaled_vehicle_vtables,"ax",@progbits
	.globl hook_scaled_vehicle_vtables
	.type hook_scaled_vehicle_vtables,@function
hook_scaled_vehicle_vtables:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov rbx, rdi
	test esi, esi
	je .Le50fd
	and qword ptr [rbx + 59104], 0
	mov r13d, 256
	mov eax, dword ptr [GAME_E0DBC74]
	cmp eax, r13d
	cmovb r13d, eax
	xor r15d, r15d
	xor r14d, r14d
.Le509d:
	cmp r13d, r14d
	je .Le5163
	test r15, r15
	jne .Le516c
	mov r12, qword ptr [rbx]
	mov esi, r14d
	mov rdi, r12
	call get_entity_extension
	mov rdi, rax
	mov r15, rax
	call is_valid_pointer
	test eax, eax
	je .Le50f5
	mov rax, qword ptr [r15]
	cmp rax, GAME_A78A868
	je .Le50df
	cmp rax, GAME_A78A648
	jne .Le50f5
.Le50df:
	mov rax, qword ptr [r15 + 8]
	and rax, -16
	cmp rax, r12
	jne .Le50f5
	mov qword ptr [rbx + 59104], r15
	jmp .Le50f8
.Le50f5:
	xor r15d, r15d
.Le50f8:
	inc r14d
	jmp .Le509d
.Le50fd:
	mov rax, qword ptr [rbx + 59104]
	test rax, rax
	je .Le511f
	lea rcx, [rbx + 59184]
	cmp qword ptr [rax], rcx
	jne .Le511f
	mov rcx, qword ptr [rbx + 59112]
	mov qword ptr [rax], rcx
.Le511f:
	mov rax, qword ptr [rbx + 8]
	lea rcx, [rbx + 59824]
	cmp qword ptr [rax], rcx
	jne .Le5156
	mov rdi, rbx
	mov qword ptr [rax], GAME_A7B4F20
	call is_scaled_vehicle_alive
	test eax, eax
	je .Le5156
	mov rdi, rbx
	call is_vehicle_physics_intact
	test eax, eax
	je .Le5156
	mov rdi, rbx
	call refresh_vehicle_physics
.Le5156:
	and qword ptr [rbx + 59104], 0
	jmp .Le525a
.Le5163:
	test r15, r15
	je .Le526c
.Le516c:
	mov rsi, qword ptr [r15]
	lea rdi, [rbx + 59120]
	mov ecx, 640
	lea rax, [rip + hook_scaled_wheel_force]
	lea rdx, [rip + hook_scaled_physics_step]
	lea r14, [rbx + 59824]
	mov qword ptr [rbx + 59112], rsi
	add rsi, -64
	rep movsb byte ptr es:[rdi], byte ptr [rsi]
	lea rcx, [rip + hook_wheel_update_first]
	mov qword ptr [rbx + 59256], rax
	mov qword ptr [rbx + 59296], rdx
	lea rdx, [rip + hook_wheel_update_second]
	lea rax, [rbx + 59184]
	lea rdi, [rbx + 59760]
	mov esi, GAME_A7B4EE0
	mov qword ptr [rbx + 59280], rcx
	lea rcx, [rip + hook_wheel_update_third]
	mov qword ptr [rbx + 59320], rdx
	mov qword ptr [rbx + 59368], rcx
	lock
	or dword ptr [rsp - 64], 0
	mov rcx, qword ptr [rbx + 59104]
	mov qword ptr [rcx], rax
	mov ecx, 1664
	lea rax, [rip + hook_scaled_mass_properties]
	rep movsb byte ptr es:[rdi], byte ptr [rsi]
	mov qword ptr [rbx + 59960], rax
	lea rax, [rip + hook_scaled_force_check]
	mov rdi, r14
	mov qword ptr [rbx + 60000], rax
	lea rax, [rip + scale_impulse_array]
	mov qword ptr [rbx + 61352], rax
	mov rax, qword ptr [rbx + 60352]
	mov qword ptr [rip + original_contact_function], rax
	lea rax, [rip + hook_ignore_carried_ped_contact]
	mov qword ptr [rbx + 60352], rax
	call install_contact_hook
	lock
	or dword ptr [rsp - 64], 0
	mov rax, qword ptr [rbx + 8]
	mov qword ptr [rax], r14
.Le525a:
	push 1
	pop rax
.Le525d:
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.Le526c:
	xor eax, eax
	jmp .Le525d
	.size hook_scaled_vehicle_vtables, . - hook_scaled_vehicle_vtables
.endif

// Finds how far the lowest wheel reaches below its mount.
.ifndef FROM_C_get_lowest_wheel_offset
	.section .text.get_lowest_wheel_offset,"ax",@progbits
	.globl get_lowest_wheel_offset
	.type get_lowest_wheel_offset,@function
get_lowest_wheel_offset:
	mov eax, dword ptr [rdi + 48]
	vxorps xmm0, xmm0, xmm0
	xor ecx, ecx
	imul rax, rax, 48
.Le527d:
	cmp rax, rcx
	je .Le52a5
	mov rdx, qword ptr [rdi + rcx + 47696]
	vmovss xmm1, dword ptr [rdi + rcx + 47716]
	add rcx, 48
	vsubss xmm1, xmm1, dword ptr [rdx + 4616]
	vmaxss xmm0, xmm1, xmm0
	jmp .Le527d
.Le52a5:
	ret
	.size get_lowest_wheel_offset, . - get_lowest_wheel_offset
.endif

// Walks a vehicle's part groups and applies the size to each.
.ifndef FROM_C_scale_vehicle_fragment_list
	.section .text.scale_vehicle_fragment_list,"ax",@progbits
	.globl scale_vehicle_fragment_list
	.type scale_vehicle_fragment_list,@function
scale_vehicle_fragment_list:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 72
	vmovss dword ptr [rbp - 44], xmm1
	vaddss xmm1, xmm1, dword ptr [rip + int_23ffc8]
	mov r14d, 1160
	add r14, qword ptr [rdi + 16]
	lea rax, [rdi + 48752]
	mov r15, rdi
	lea r12, [rdi + 80]
	vmovss dword ptr [rbp - 92], xmm0
	mov qword ptr [rbp - 64], 0
	mov qword ptr [rbp - 104], rax
	lea rax, [rdi + 48780]
	mov qword ptr [rbp - 112], rax
	vmovss dword ptr [rbp - 68], xmm1
	push 64
	pop r13
	mov qword ptr [rbp - 56], rdi
.Le5305:
	mov r14, qword ptr [r14]
	mov rdi, r14
	call is_valid_pointer
	add r13d, -1
	setb cl
	test eax, eax
	je .Le552f
	test cl, cl
	je .Le552f
	vmovss xmm0, dword ptr [rbp - 44]
	mov eax, dword ptr [r15 + 49712]
	mov rsi, qword ptr [r14 + 256]
	mov r15, qword ptr [rbp - 112]
	mov rbx, r12
	xor r12d, r12d
.Le5344:
	cmp rax, r12
	je .Le535c
	cmp qword ptr [r15 - 20], r14
	je .Le5488
	inc r12
	add r15, 40
	jmp .Le5344
.Le535c:
	vucomiss xmm0, dword ptr [rip + int_23fd10]
	setnp cl
	sete dl
	and dl, cl
	cmp eax, 24
	setae al
	or al, dl
	jne .Le549b
	mov r15, qword ptr [rbp - 56]
	mov r8d, 192
	mov rdx, r14
	lea r9, [rbp - 96]
	mov r12, rbx
	mov qword ptr [rbp - 88], rsi
	mov eax, dword ptr [r15 + 49716]
	mov rdi, qword ptr [r15]
	imul rcx, rax, 248
	sub r8d, eax
	add rcx, rbx
	call match_fragment_joints
	test rax, rax
	je .Le54a2
	mov rbx, rax
	mov eax, dword ptr [r15 + 49716]
	vmovss xmm0, dword ptr [rbp - 44]
	mov ecx, dword ptr [rbp - 96]
	mov rdi, r14
	mov rsi, rbx
	imul rdx, rax, 248
	mov dword ptr [rbp - 80], ecx
	add rdx, r12
	call refresh_joint_base_values
	test eax, eax
	je .Le54a2
	vmovss xmm0, dword ptr [rbp - 68]
	mov rax, qword ptr [rbp - 88]
	vmovss xmm1, dword ptr [rbp - 44]
	mov esi, dword ptr [rbp - 80]
	mov rdx, rbx
	vmovss dword ptr [rax + 124], xmm0
	vmovss dword ptr [rax + 108], xmm0
	vmovss xmm0, dword ptr [rip + int_23fd10]
	mov eax, dword ptr [r15 + 49716]
	imul rdi, rax, 248
	add rdi, r12
	call scale_fragment_joints
	mov ecx, dword ptr [r15 + 49716]
	mov r8d, dword ptr [rbp - 80]
	mov eax, dword ptr [r15 + 49712]
	mov rsi, qword ptr [rbp - 104]
	mov rdi, qword ptr [rbp - 88]
	vmovd xmm1, ecx
	vmovd xmm0, r8d
	imul rdx, rax, 40
	add ecx, r8d
	vpunpckldq xmm0, xmm1, xmm0
	vmovq xmm0, xmm0
	mov qword ptr [rsi + rdx], rdi
	mov qword ptr [rsi + rdx + 8], r14
	mov qword ptr [rsi + rdx + 16], rbx
	vmovdqu xmmword ptr [rsi + rdx + 24], xmm0
	mov rdx, qword ptr [rbp - 64]
	bts edx, eax
	inc eax
	mov dword ptr [r15 + 49712], eax
	mov dword ptr [r15 + 49716], ecx
	mov qword ptr [rbp - 64], rdx
	jmp .Le54a2
.Le5488:
	cmp qword ptr [r15 - 28], rsi
	jne .Le549b
	mov rax, qword ptr [r15 - 12]
	cmp rax, qword ptr [r14 + 264]
	je .Le54ae
.Le549b:
	mov r15, qword ptr [rbp - 56]
	mov r12, rbx
.Le54a2:
	add r14, 1144
	jmp .Le5305
.Le54ae:
	mov rdi, rsi
	mov qword ptr [rbp - 80], rax
	mov qword ptr [rbp - 88], rsi
	call is_valid_pointer
	test eax, eax
	je .Le549b
	vmovss xmm0, dword ptr [rbp - 44]
	mov rdx, qword ptr [rbp - 88]
	mov rcx, qword ptr [rbp - 56]
	mov rax, qword ptr [rdx + 72]
	cmp rax, qword ptr [rcx]
	jne .Le549b
	vmovss xmm1, dword ptr [rbp - 92]
	mov rax, qword ptr [rbp - 64]
	bts eax, r12d
	mov qword ptr [rbp - 64], rax
	vucomiss xmm1, xmm0
	jne .Le54f1
	jnp .Le549b
.Le54f1:
	vmovaps xmm0, xmm1
	vmovss xmm1, dword ptr [rbp - 68]
	mov r12, rbx
	vmovss dword ptr [rdx + 124], xmm1
	vmovss dword ptr [rdx + 108], xmm1
	vmovss xmm1, dword ptr [rbp - 44]
	mov rdx, qword ptr [rbp - 80]
	mov eax, dword ptr [r15 - 4]
	mov esi, dword ptr [r15]
	imul rdi, rax, 248
	add rdi, rbx
	call scale_fragment_joints
	mov r15, qword ptr [rbp - 56]
	jmp .Le54a2
.Le552f:
	mov eax, dword ptr [r15 + 49712]
	mov rdx, qword ptr [rbp - 64]
	add r15, 48760
	xor ecx, ecx
.Le5543:
	cmp rax, rcx
	je .Le555a
	bt edx, ecx
	jb .Le5551
	and qword ptr [r15], 0
.Le5551:
	inc rcx
	add r15, 40
	jmp .Le5543
.Le555a:
	add rsp, 72
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size scale_vehicle_fragment_list, . - scale_vehicle_fragment_list
.endif

// Writes the size factor into the vehicle's and its parts' scale fields.
.ifndef FROM_C_write_vehicle_scale_fields
	.section .text.write_vehicle_scale_fields,"ax",@progbits
	.globl write_vehicle_scale_fields
	.type write_vehicle_scale_fields,@function
write_vehicle_scale_fields:
	vaddss xmm0, xmm0, dword ptr [rip + int_23ffc8]
	mov rcx, qword ptr [rdi]
	vmovss dword ptr [rcx + 108], xmm0
	vmovss dword ptr [rcx + 92], xmm0
	mov rax, qword ptr [rdi + 8]
	cmp qword ptr [rcx + 56], rax
	jne .Le5598
	cmp qword ptr [rax + 72], rcx
	jne .Le5598
	vmovss dword ptr [rax + 124], xmm0
	vmovss dword ptr [rax + 108], xmm0
.Le5598:
	mov eax, dword ptr [rdi + 49712]
	xor ecx, ecx
	imul rax, rax, 40
.Le55a4:
	cmp rax, rcx
	je .Le55cc
	cmp qword ptr [rdi + rcx + 48760], 0
	je .Le55c6
	mov rdx, qword ptr [rdi + rcx + 48752]
	vmovss dword ptr [rdx + 124], xmm0
	vmovss dword ptr [rdx + 108], xmm0
.Le55c6:
	add rcx, 40
	jmp .Le55a4
.Le55cc:
	ret
	.size write_vehicle_scale_fields, . - write_vehicle_scale_fields
.endif

// Applies the size to each joint of a part group.
.ifndef FROM_C_scale_fragment_joints
	.section .text.scale_fragment_joints,"ax",@progbits
	.globl scale_fragment_joints
	.type scale_fragment_joints,@function
scale_fragment_joints:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov rbx, rdx
	mov r14, rdi
	mov r12d, esi
	xor r15d, r15d
	vmovss dword ptr [rbp - 48], xmm1
	vmovss dword ptr [rbp - 44], xmm0
.Le55f1:
	movzx eax, word ptr [rbx + 154]
	cmp r15, rax
	jae .Le56a1
	mov rax, qword ptr [rbx + 112]
	mov r13, qword ptr [rax + 8*r15]
	mov rdi, r13
	call is_valid_pointer
	test eax, eax
	je .Le5699
	cmp dword ptr [r13 + 60], 1
	jne .Le5699
	cmp r15, r12
	jae .Le5635
	imul rcx, r15, 248
	mov rax, r15
	cmp qword ptr [r14 + rcx], r13
	je .Le5655
.Le5635:
	mov rcx, r14
	xor eax, eax
.Le563a:
	cmp r12, rax
	je .Le5699
	cmp qword ptr [rcx], r13
	je .Le5650
	inc rax
	add rcx, 248
	jmp .Le563a
.Le5650:
	cmp r12d, eax
	je .Le5699
.Le5655:
	mov eax, eax
	mov cl, byte ptr [r13 + 16]
	imul r13, rax, 248
	cmp cl, byte ptr [r14 + r13 + 16]
	jne .Le5699
	vmovss xmm0, dword ptr [rbp - 44]
	vmovss xmm1, dword ptr [rbp - 48]
	add r13, r14
	mov rdi, r13
	push 1
	pop rsi
	call apply_scale_to_joint
	vmovss xmm0, dword ptr [rbp - 44]
	vmovss xmm1, dword ptr [rbp - 48]
	mov rdi, r13
	mov rsi, rbx
	mov edx, r15d
	call detect_game_joint_changes
.Le5699:
	inc r15
	jmp .Le55f1
.Le56a1:
	mov rdi, rbx
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp refresh_fragment_group
	.size scale_fragment_joints, . - scale_fragment_joints
.endif

// Calls a method on the vehicle's physics object.
.ifndef FROM_C_refresh_vehicle_physics
	.section .text.refresh_vehicle_physics,"ax",@progbits
	.globl refresh_vehicle_physics
	.type refresh_vehicle_physics,@function
refresh_vehicle_physics:
	mov rdi, qword ptr [rdi + 8]
	mov rax, qword ptr [rdi]
	jmp qword ptr [rax + 136]
	.size refresh_vehicle_physics, . - refresh_vehicle_physics
.endif

// Sets or clears a flag on the scaled parts and refreshes the vehicle.
.ifndef FROM_C_set_scaled_part_flags
	.section .text.set_scaled_part_flags,"ax",@progbits
	.globl set_scaled_part_flags
	.type set_scaled_part_flags,@function
set_scaled_part_flags:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov r8, qword ptr [rdi + 8]
	mov r14d, esi
	mov r15, rdi
	lea rax, [rdi + 48784]
	mov r12, qword ptr [r8 + 32]
	push 1
	pop rcx
	xor edx, edx
	xor esi, esi
	mov qword ptr [rbp - 64], r8
.Le56f5:
	test r14d, r14d
	je .Le572e
	mov edi, dword ptr [r15 + 49712]
	cmp rdx, rdi
	jae .Le5732
	cmp qword ptr [rax - 24], 0
	je .Le5725
	cmp dword ptr [rax], 0
	je .Le5725
	mov rsi, qword ptr [rax - 32]
	and dword ptr [rsi + 424], 2147483647
	and dword ptr [rax], 0
	mov esi, ecx
.Le5725:
	inc rdx
	add rax, 40
	jmp .Le56f5
.Le572e:
	xor eax, eax
	jmp .Le5734
.Le5732:
	mov eax, esi
.Le5734:
	xor ebx, ebx
	mov qword ptr [rbp - 56], rax
	mov dword ptr [rbp - 44], eax
.Le573d:
	test r14d, r14d
	jne .Le583a
	mov rdi, r12
	call is_valid_pointer
	test eax, eax
	je .Le5835
	test byte ptr [r12 + 622], 2
	je .Le5835
	movzx eax, byte ptr [r12 + 1044]
	cmp rbx, rax
	jae .Le5835
	cmp rbx, 31
	jae .Le5835
	mov r13, qword ptr [r12 + 8*rbx + 1048]
	mov rdi, r13
	call is_valid_pointer
	test eax, eax
	je .Le57b1
	cmp qword ptr [r13], GAME_A7A0228
	jne .Le57b1
	movzx eax, byte ptr [r13 + 909]
	mov r13, qword ptr [r12 + 8*rax + 784]
	jmp .Le57b4
.Le57b1:
	xor r13d, r13d
.Le57b4:
	mov rdi, r13
	call is_valid_pointer
	test eax, eax
	je .Le582d
	movzx edx, word ptr [r13 + 474]
	mov rcx, qword ptr [r12 + 1336]
	mov rax, qword ptr [r12 + 1320]
	shl edx, 6
	movzx ecx, word ptr [rcx + rdx + 44]
	xor edx, edx
	shl ecx, 5
	mov rax, qword ptr [rax + rcx]
	lea rcx, [r15 + 48784]
.Le57f0:
	mov esi, dword ptr [r15 + 49712]
	cmp rdx, rsi
	jae .Le582d
	cmp qword ptr [rcx - 24], 0
	je .Le5824
	mov rsi, qword ptr [rcx - 32]
	cmp rsi, rax
	jne .Le5824
	cmp dword ptr [rcx], 0
	jne .Le5824
	or byte ptr [rsi + 427], -128
	mov dword ptr [rcx], 1
	push 1
	pop rsi
	mov dword ptr [rbp - 44], esi
.Le5824:
	inc rdx
	add rcx, 40
	jmp .Le57f0
.Le582d:
	inc rbx
	jmp .Le573d
.Le5835:
	mov eax, dword ptr [rbp - 44]
	jmp .Le583e
.Le583a:
	mov rax, qword ptr [rbp - 56]
.Le583e:
	mov rdi, qword ptr [rbp - 64]
	test eax, eax
	je .Le5865
	cmp dword ptr [rdi + 16], 0
	je .Le5865
	mov eax, GAME_CODE_4DC2A0
	xor esi, esi
	xor edx, edx
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp rax
.Le5865:
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size set_scaled_part_flags, . - set_scaled_part_flags
.endif

// Scales the drawn model parts and installs the scaled draw function.
.ifndef FROM_C_scale_vehicle_model_parts
	.section .text.scale_vehicle_model_parts,"ax",@progbits
	.globl scale_vehicle_model_parts
	.type scale_vehicle_model_parts,@function
scale_vehicle_model_parts:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 104
	mov rax, qword ptr [rdi]
	mov rbx, rdi
	mov r14d, esi
	mov r15, qword ptr [rax + 40]
	mov rdi, r15
	call is_valid_pointer
	xor r12d, r12d
	test eax, eax
	je .Le58aa
	mov rdi, qword ptr [r15 + 2120]
	jmp .Le58ac
.Le58aa:
	xor edi, edi
.Le58ac:
	mov qword ptr [rbp - 64], rdi
	call is_valid_pointer
	test eax, eax
	je .Le58c0
	mov r12d, dword ptr [r15 + 2116]
.Le58c0:
	cmp qword ptr [rbx + 58592], 0
	jne .Le58eb
	lea rdi, [rbx + 58464]
	mov ecx, 640
	mov esi, GAME_A660388
	lea rax, [rip + draw_scaled_vehicle_hook]
	rep movsb byte ptr es:[rdi], byte ptr [rsi]
	mov qword ptr [rbx + 58592], rax
.Le58eb:
	lea rax, [rbx + 58528]
	test r14d, r14d
	mov ecx, GAME_A6603C8
	mov edx, GAME_A6603C8
	cmove rdx, rax
	cmovne rcx, rax
	mov rax, qword ptr [rbp - 64]
	mov qword ptr [rbp - 128], rdx
	mov qword ptr [rbp - 112], rcx
	cmp r12d, 256
	ja .Le5b16
	mov ecx, r12d
	mov qword ptr [rbp - 96], rcx
	xor ecx, ecx
.Le5929:
	cmp rcx, qword ptr [rbp - 96]
	je .Le5b16
	mov rdi, qword ptr [rax + 8*rcx]
	mov qword ptr [rbp - 104], rcx
	mov qword ptr [rbp - 88], rdi
	call is_valid_pointer
	test eax, eax
	je .Le5b06
	mov rax, qword ptr [rbp - 88]
	mov ecx, dword ptr [rax + 20]
	cmp ecx, 16
	push 16
	pop rax
	cmovae ecx, eax
	xor r15d, r15d
	mov qword ptr [rbp - 136], rcx
.Le5966:
	cmp r15, qword ptr [rbp - 136]
	je .Le5b06
	mov rax, qword ptr [rbp - 88]
	mov r14, qword ptr [rax + 8*r15 + 24]
	mov rdi, r14
	call is_valid_pointer
	test eax, eax
	je .Le59ac
	mov rax, qword ptr [r14]
	cmp rax, qword ptr [rbp - 128]
	jne .Le599a
	mov rax, qword ptr [rbp - 112]
	mov qword ptr [r14], rax
	jmp .Le59ac
.Le599a:
	cmp rax, GAME_A78AD80
	jne .Le59ac
	cmp dword ptr [r14 + 368], 0
	je .Le59b1
.Le59ac:
	inc r15
	jmp .Le5966
.Le59b1:
	mov r12, qword ptr [r14 + 416]
	mov rax, qword ptr [r14 + 296]
	mov r13, qword ptr [r14 + 112]
	mov rdi, r12
	mov qword ptr [rbp - 72], rax
	call is_valid_pointer
	test eax, eax
	je .Le59ac
	mov qword ptr [rbp - 56], r13
	mov rdi, qword ptr [rbp - 56]
	call is_valid_pointer
	mov rdi, qword ptr [rbp - 56]
	test eax, eax
	je .Le59ac
	mov eax, dword ptr [r14 + 404]
	lea r13, [r12 + 48]
	xor r8d, r8d
	mov qword ptr [rbp - 120], rax
.Le59fb:
	cmp r8, qword ptr [rbp - 120]
	je .Le59ac
	mov eax, dword ptr [rdi + 4]
	cmp r8, rax
	jae .Le59ac
	cmp r8, 21
	ja .Le59ac
	mov ecx, dword ptr [rbx + 48]
	vmovss xmm1, dword ptr [rip + int_23fd10]
	imul rax, r8, 80
	mov r14, qword ptr [rdi + 8*r8 + 8]
	xor edx, edx
	vxorps xmm2, xmm2, xmm2
	imul rcx, rcx, 48
.Le5a2d:
	cmp rcx, rdx
	je .Le5a66
	vmovss xmm0, dword ptr [r12 + rax + 52]
	vucomiss xmm0, xmm2
	jbe .Le5a66
	mov rsi, qword ptr [rbx + rdx + 47696]
	mov esi, dword ptr [rsi + 4516]
	cmp esi, dword ptr [r12 + rax]
	jne .Le5a60
	vmovss xmm1, dword ptr [rbx + rdx + 47716]
	vdivss xmm1, xmm1, xmm0
.Le5a60:
	add rdx, 48
	jmp .Le5a2d
.Le5a66:
	vucomiss xmm1, dword ptr [rip + int_240990]
	jbe .Le5a7e
	vmovss xmm0, dword ptr [rip + int_240888]
	vucomiss xmm0, xmm1
	ja .Le5afa
.Le5a7e:
	mov rdi, r14
	mov qword ptr [rbp - 80], r8
	vmovss dword ptr [rbp - 44], xmm1
	call is_valid_pointer
	vmovss xmm1, dword ptr [rbp - 44]
	mov r8, qword ptr [rbp - 80]
	mov rdi, qword ptr [rbp - 56]
	test eax, eax
	je .Le5afa
	xor eax, eax
.Le5aa2:
	cmp rax, 4
	je .Le5ac9
	vmulss xmm0, xmm1, dword ptr [r13 + 4*rax]
	vmovss dword ptr [r13 + 4*rax], xmm0
	vmulss xmm0, xmm1, dword ptr [r14 + 4*rax + 32]
	vmovss dword ptr [r14 + 4*rax + 32], xmm0
	inc rax
	jmp .Le5aa2
.Le5ac9:
	mov rdi, qword ptr [rbp - 72]
	call is_valid_pointer
	vmovss xmm0, dword ptr [rbp - 44]
	mov r8, qword ptr [rbp - 80]
	mov rdi, qword ptr [rbp - 56]
	test eax, eax
	je .Le5afa
	mov rcx, qword ptr [rbp - 72]
	mov rax, r8
	shl rax, 4
	vmulss xmm0, xmm0, dword ptr [rcx + rax + 12]
	vmovss dword ptr [rcx + rax + 12], xmm0
.Le5afa:
	inc r8
	add r13, 80
	jmp .Le59fb
.Le5b06:
	mov rcx, qword ptr [rbp - 104]
	mov rax, qword ptr [rbp - 64]
	inc rcx
	jmp .Le5929
.Le5b16:
	add rsp, 104
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size scale_vehicle_model_parts, . - scale_vehicle_model_parts
.endif

// Unsure: detaches or restores one pointer in a vehicle's effect objects.
.ifndef FROM_C_switch_vehicle_extra_effects
	.section .text.switch_vehicle_extra_effects,"ax",@progbits
	.globl switch_vehicle_extra_effects
	.type switch_vehicle_extra_effects,@function
switch_vehicle_extra_effects:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov rax, qword ptr [rdi]
	mov dword ptr [rbp - 44], esi
	mov edi, dword ptr [rax + 156]
	mov eax, GAME_CODE_D4CF20
	call rax
	mov rdi, rax
	mov r15, rax
	call is_valid_pointer
	test eax, eax
	je .Le5b5b
	mov r14, qword ptr [r15 + 32]
	jmp .Le5b5e
.Le5b5b:
	xor r14d, r14d
.Le5b5e:
	mov rdi, r14
	call is_valid_pointer
	test eax, eax
	je .Le5bc4
	mov eax, dword ptr [r15 + 28]
	cmp eax, 64
	push 64
	pop r13
	cmovb r13d, eax
	xor ebx, ebx
.Le5b7b:
	cmp r13, rbx
	je .Le5bc4
	mov r15, qword ptr [r14 + 8*rbx]
	mov rdi, r15
	call is_valid_pointer
	test eax, eax
	je .Le5bbf
	mov r12, qword ptr [r15]
	mov rdi, r12
	call is_valid_pointer
	test eax, eax
	je .Le5bbf
	cmp qword ptr [r12], GAME_A7B6D40
	jne .Le5bbf
	cmp dword ptr [rbp - 44], 0
	je .Le5bb5
	mov rax, qword ptr [r15 + 40]
	jmp .Le5bb7
.Le5bb5:
	xor eax, eax
.Le5bb7:
	mov qword ptr [r12 + 248], rax
.Le5bbf:
	inc rbx
	jmp .Le5b7b
.Le5bc4:
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size switch_vehicle_extra_effects, . - switch_vehicle_extra_effects
.endif

// Moves riders and attached entities to fit the new size.
.ifndef FROM_C_reposition_scaled_vehicle_occupants
	.section .text.reposition_scaled_vehicle_occupants,"ax",@progbits
	.globl reposition_scaled_vehicle_occupants
	.type reposition_scaled_vehicle_occupants,@function
reposition_scaled_vehicle_occupants:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 136
	mov rax, qword ptr [rdi]
	mov r14, rdi
	vmovss dword ptr [rbp - 44], xmm0
	mov edi, dword ptr [rax + 156]
	mov eax, GAME_CODE_417710
	call rax
	mov rdi, rax
	mov rbx, rax
	call is_valid_pointer
	test eax, eax
	je .Le5c14
	mov r13, qword ptr [rbx + 24]
	jmp .Le5c17
.Le5c14:
	xor r13d, r13d
.Le5c17:
	vmovss xmm1, dword ptr [rbp - 44]
	lea r12, [r14 + 55648]
	lea rax, [r14 + 56]
	mov qword ptr [rbp - 104], 0
	mov qword ptr [rbp - 160], rax
	vmulss xmm0, xmm1, xmm1
	vmovss dword ptr [rbp - 124], xmm0
	vmulss xmm0, xmm1, xmm0
	vmulss xmm0, xmm1, xmm0
	vmovss dword ptr [rbp - 116], xmm0
	vmovss xmm0, dword ptr [rip + int_23fd10]
	vdivss xmm0, xmm0, xmm1
	vmovss dword ptr [rbp - 120], xmm0
	push 64
	pop rbx
	mov qword ptr [rbp - 80], r14
.Le5c64:
	mov rdi, r13
	call is_valid_pointer
	add ebx, -1
	setb cl
	test eax, eax
	je .Le60d3
	test cl, cl
	je .Le60d3
	mov edi, dword ptr [r13 + 156]
	mov eax, GAME_CODE_417710
	call rax
	mov rdi, rax
	mov r15, rax
	call is_valid_pointer
	test eax, eax
	je .Le60d3
	mov rax, qword ptr [r15 + 16]
	cmp rax, qword ptr [r14]
	jne .Le60d3
	mov rdi, qword ptr [r15 + 32]
	mov r8, r15
	mov rcx, r12
	xor eax, eax
	mov dword ptr [rbp - 60], ebx
	push 16
	pop rdx
	vmovss xmm0, dword ptr [rbp - 44]
	vmovss xmm1, dword ptr [rip + int_23fd10]
	mov ebx, edx
.Le5cd1:
	cmp rax, 16
	je .Le5cee
	mov rdx, qword ptr [rcx]
	cmp rdx, r13
	je .Le5cf4
	test rdx, rdx
	cmove ebx, eax
	inc rax
	add rcx, 88
	jmp .Le5cd1
.Le5cee:
	push 16
	pop r9
	jmp .Le5cf7
.Le5cf4:
	mov r9d, eax
.Le5cf7:
	cmp byte ptr [r13 + 48], 4
	jne .Le5d1c
	vucomiss xmm0, xmm1
	setnp dl
	sete cl
	cmp ebx, 16
	sete sil
	cmp r9d, 16
	jne .Le5d24
	and cl, dl
	or cl, sil
	je .Le5d24
.Le5d1c:
	mov ebx, dword ptr [rbp - 60]
	jmp .Le60cb
.Le5d24:
	and dword ptr [rbp - 128], 0
	and qword ptr [rbp - 136], 0
	cmp rax, 16
	mov qword ptr [rbp - 72], r8
	mov qword ptr [rbp - 168], rdi
	mov dword ptr [rbp - 96], r9d
	cmovb ebx, r9d
	imul rax, rbx, 88
	add rax, r12
	mov qword ptr [rbp - 56], rax
	cmp r9d, 16
	jne .Le5db5
	lea r14, [rax + 8]
	mov rdi, r13
	mov qword ptr [rax], r13
	mov rsi, r14
	call get_entity_script_handle
	mov rax, qword ptr [rbp - 72]
	vmovss xmm1, dword ptr [rip + int_23fd10]
	mov rcx, qword ptr [rbp - 56]
	vaddss xmm0, xmm1, dword ptr [rax + 80]
	vmovss dword ptr [rcx + 60], xmm0
	vaddss xmm0, xmm1, dword ptr [rax + 48]
	vmovss dword ptr [rcx + 72], xmm0
	mov eax, dword ptr [rax + 336]
	and eax, 1
	mov dword ptr [rcx + 24], eax
	je .Le5db5
	mov edi, NATIVE_SET_ENTITY_COLLISION
	mov rsi, r14
	push 5
	pop rdx
	xor ecx, ecx
	push 1
	pop r8
	xor r9d, r9d
	call call_native_int
.Le5db5:
	mov rax, qword ptr [rbp - 56]
	lea r12, [r15 + 80]
	mov rdi, r12
	lea rsi, [rax + 60]
	push 12
	pop rdx
	call memcmp
	mov rcx, qword ptr [rbp - 56]
	test eax, eax
	je .Le5de4
	mov eax, dword ptr [r12 + 8]
	mov dword ptr [rcx + 44], eax
	mov rax, qword ptr [r12]
	mov qword ptr [rcx + 36], rax
.Le5de4:
	add r15, 48
	lea r14, [rcx + 72]
	mov rdi, r15
	mov rsi, r14
	push 12
	pop rdx
	call memcmp
	test eax, eax
	je .Le5e10
	mov eax, dword ptr [r15 + 8]
	mov rcx, qword ptr [rbp - 56]
	mov dword ptr [rcx + 56], eax
	mov rax, qword ptr [r15]
	mov qword ptr [rcx + 48], rax
.Le5e10:
	mov r15, qword ptr [rbp - 72]
	mov rdi, qword ptr [rbp - 80]
	lea rdx, [rbp - 136]
	movsx esi, word ptr [r15 + 328]
	call get_bone_world_position
	cmp dword ptr [rbp - 96], 16
	jne .Le5e6a
	mov rsi, qword ptr [rbp - 56]
	xor r9d, r9d
	vmovss xmm0, dword ptr [rbp - 44]
	vmovss xmm7, dword ptr [rip + int_23fd10]
	and dword ptr [rsi + 32], 0
	lea rdi, [rsi + 32]
	lea r8, [rsi + 28]
	cmp byte ptr [r15 + 332], 2
	sete r9b
	add r9d, r9d
	mov dword ptr [rsi + 28], r9d
	jmp .Le6009
.Le5e6a:
	mov rsi, qword ptr [rbp - 56]
	vmovss xmm0, dword ptr [rbp - 44]
	vmovss xmm7, dword ptr [rip + int_23fd10]
	cmp dword ptr [rsi + 32], 10
	mov r9d, dword ptr [rsi + 28]
	lea r8, [rsi + 28]
	lea rdi, [rsi + 32]
	jl .Le6009
	vucomiss xmm0, xmm7
	setnp al
	sete dl
	and dl, al
	mov rax, qword ptr [rbp - 80]
	mov ecx, dword ptr [rax + 58456]
	test ecx, ecx
	setne al
	or al, dl
	jne .Le6013
	mov qword ptr [rbp - 72], rdi
	mov rdi, qword ptr [rbp - 160]
	mov dword ptr [rbp - 84], r9d
	mov qword ptr [rbp - 96], r8
	call get_entity_speed
	vmovss xmm7, dword ptr [rip + int_23fd10]
	vucomiss xmm7, xmm0
	jbe .Le5f3a
	mov rax, qword ptr [rbp - 80]
	vmovss xmm0, dword ptr [r13 + 120]
	mov rdi, r13
	lea rsi, [rbp - 152]
	mov r15, qword ptr [rax]
	vmovss xmm1, dword ptr [r15 + 120]
	vmovss dword ptr [rbp - 112], xmm0
	vmovss dword ptr [rbp - 108], xmm1
	call get_entity_coords_2d
	mov rdi, r15
	lea rsi, [rbp - 144]
	call get_entity_coords_2d
	vxorps xmm0, xmm0, xmm0
	xor eax, eax
.Le5f1b:
	cmp rax, 3
	je .Le5f54
	vmovss xmm1, dword ptr [rbp + 4*rax - 136]
	vaddss xmm1, xmm1, dword ptr [r12 + 4*rax]
	inc rax
	vfmadd231ss xmm0, xmm1, xmm1
	jmp .Le5f1b
.Le5f3a:
	vmovss xmm0, dword ptr [rbp - 44]
	mov rsi, qword ptr [rbp - 56]
	mov rdi, qword ptr [rbp - 72]
	mov r8, qword ptr [rbp - 96]
	mov r9d, dword ptr [rbp - 84]
	jmp .Le6009
.Le5f54:
	vmovss xmm1, dword ptr [rbp - 112]
	vmovss xmm3, dword ptr [rbp - 148]
	vucomiss xmm0, dword ptr [rip + int_2408f0]
	vmovss xmm7, dword ptr [rip + int_23fd10]
	mov rsi, qword ptr [rbp - 56]
	mov rdi, qword ptr [rbp - 72]
	mov r8, qword ptr [rbp - 96]
	mov r9d, dword ptr [rbp - 84]
	vsubss xmm2, xmm1, dword ptr [rbp - 108]
	vmovss xmm1, dword ptr [rbp - 152]
	vsubss xmm4, xmm1, dword ptr [rbp - 144]
	vsubss xmm1, xmm3, dword ptr [rbp - 140]
	vmulss xmm1, xmm1, xmm1
	vfmadd231ss xmm1, xmm4, xmm4
	vfmadd231ss xmm1, xmm2, xmm2
	vaddss xmm2, xmm1, dword ptr [rip + int_2408b8]
	jbe .Le6004
	vmovss xmm3, dword ptr [rip + int_2408bc]
	xor eax, eax
.Le5fc0:
	vmovaps xmm4, xmm7
	test eax, eax
	je .Le5fdc
	vmovss xmm4, dword ptr [rbp - 124]
	cmp eax, 1
	je .Le5fdc
	cmp eax, 3
	je .Le6004
	vmovss xmm4, dword ptr [rbp - 116]
.Le5fdc:
	vmulss xmm4, xmm0, xmm4
	vdivss xmm5, xmm1, xmm4
	vdivss xmm6, xmm4, xmm2
	vcmpltss xmm4, xmm4, xmm1
	vblendvps xmm4, xmm6, xmm5, xmm4
	vucomiss xmm3, xmm4
	jbe .Le6000
	vmovaps xmm3, xmm4
	mov dword ptr [r8], eax
.Le6000:
	inc eax
	jmp .Le5fc0
.Le6004:
	vmovss xmm0, dword ptr [rbp - 44]
.Le6009:
	mov rax, qword ptr [rbp - 80]
	mov ecx, dword ptr [rax + 58456]
.Le6013:
	mov eax, dword ptr [r8]
	xor edx, edx
	test ecx, ecx
	jne .Le602b
	mov rcx, qword ptr [rbp - 104]
	cmp eax, r9d
	jne .Le602f
	mov edx, dword ptr [rdi]
	inc edx
	jmp .Le602f
.Le602b:
	mov rcx, qword ptr [rbp - 104]
.Le602f:
	vmovaps xmm1, xmm0
	mov dword ptr [rdi], edx
	test eax, eax
	je .Le603d
	vmovaps xmm1, xmm7
.Le603d:
	vmovss xmm3, dword ptr [rbp - 120]
	cmp eax, 2
	je .Le604b
	vmovaps xmm3, xmm1
.Le604b:
	bts ecx, ebx
	mov ebx, dword ptr [rbp - 60]
	xor eax, eax
.Le6053:
	cmp rax, 3
	je .Le6094
	vmovss xmm1, dword ptr [rbp + 4*rax - 136]
	vaddss xmm2, xmm1, dword ptr [r14 + 4*rax - 36]
	vfmsub213ss xmm2, xmm3, xmm1
	vmovss dword ptr [r12 + 4*rax], xmm2
	vmovss dword ptr [r14 + 4*rax - 12], xmm2
	vmulss xmm1, xmm0, dword ptr [r14 + 4*rax - 24]
	vmovss dword ptr [r12 + 4*rax - 32], xmm1
	vmovss dword ptr [r14 + 4*rax], xmm1
	inc rax
	jmp .Le6053
.Le6094:
	vucomiss xmm0, xmm7
	mov qword ptr [rbp - 104], rcx
	jne .Le60a0
	jnp .Le60b9
.Le60a0:
	add rsi, 8
	mov rdi, r13
	call hook_entity_scale
	vmovss xmm0, dword ptr [rbp - 44]
	mov rdi, r13
	call set_matrix_scale
.Le60b9:
	mov r14, qword ptr [rbp - 80]
	mov rdi, qword ptr [rbp - 168]
	lea r12, [r14 + 55648]
.Le60cb:
	mov r13, rdi
	jmp .Le5c64
.Le60d3:
	vmovss xmm0, dword ptr [rbp - 44]
	mov r14, qword ptr [rbp - 104]
	xor ebx, ebx
.Le60de:
	cmp rbx, 16
	je .Le6115
	cmp qword ptr [r12], 0
	je .Le610c
	vucomiss xmm0, dword ptr [rip + int_23fd10]
	jne .Le6106
	jp .Le6106
.Le60f7:
	mov rdi, r12
	call release_carried_entity
	vmovss xmm0, dword ptr [rbp - 44]
	jmp .Le610c
.Le6106:
	bt r14d, ebx
	jae .Le60f7
.Le610c:
	inc rbx
	add r12, 88
	jmp .Le60de
.Le6115:
	add rsp, 136
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size reposition_scaled_vehicle_occupants, . - reposition_scaled_vehicle_occupants
.endif

// Makes scaled copies of the collision shapes of a vehicle.
.ifndef FROM_C_scale_vehicle_collision_shapes
	.section .text.scale_vehicle_collision_shapes,"ax",@progbits
	.globl scale_vehicle_collision_shapes
	.type scale_vehicle_collision_shapes,@function
scale_vehicle_collision_shapes:
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 120
	vmovss xmm3, dword ptr [rip + int_2402c0]
	mov rcx, qword ptr [rdi + 32]
	vbroadcastss xmm4, dword ptr [rip + int_2402b4]
	vmovss xmm5, dword ptr [rip + int_23fd10]
	mov r10d, 22
	mov rax, rdi
	lea r11, [rdi + 49728]
	lea rbx, [rdi + 55360]
	lea rdx, [rsp - 128]
	movabs r15, 48
	mov ecx, dword ptr [rcx + 100]
	vmaxss xmm2, xmm1, xmm3
	vmaxss xmm3, xmm0, xmm3
	cmp ecx, 22
	vdivss xmm3, xmm2, xmm3
	cmovb r10d, ecx
	xor r14d, r14d
.Le618e:
	cmp r14, r10
	je .Le62b3
	mov rcx, qword ptr [rax + 32]
	mov rcx, qword ptr [rcx + 104]
	mov r12, qword ptr [rcx + 8*r14]
	mov rcx, r14
	shl rcx, 8
	add rcx, r11
	mov rsi, qword ptr [r12 + 8]
	cmp rsi, r11
	setae dil
	cmp rsi, rbx
	setb r8b
	test dil, r8b
	je .Le61cf
	cmp qword ptr [rcx], r12
	je .Le61d6
	jmp .Le62ab
.Le61cf:
	mov qword ptr [rcx], r12
	mov qword ptr [rcx + 8], rsi
.Le61d6:
	mov r8, qword ptr [rcx + 8]
	xor esi, esi
.Le61dc:
	mov ecx, esi
	inc esi
	mov r9, rcx
	shl r9, 8
	cmp qword ptr [r11 + r9 + 8], r8
	jne .Le61dc
	add r9, r11
	add r9, 16
	cmp r14, rcx
	jne .Le6267
	mov ecx, 240
	mov rdi, rdx
	mov rsi, r8
	rep movsb byte ptr es:[rdi], byte ptr [rsi]
	mov ecx, 140
	vmovss xmm6, dword ptr [rsp + 28]
	vxorps xmm7, xmm6, xmm4
.Le6216:
	cmp rcx, 145
	jae .Le6236
	vaddss xmm8, xmm6, dword ptr [rsp + rcx - 128]
	vfmadd213ss xmm8, xmm2, xmm7
	vmovss dword ptr [rsp + rcx - 128], xmm8
	add rcx, 4
	jmp .Le6216
.Le6236:
	vmulss xmm6, xmm1, dword ptr [rsp + 32]
	mov ecx, 240
	mov rdi, r9
	mov rsi, rdx
	vmovss dword ptr [rsp + 32], xmm6
	vmulss xmm6, xmm1, dword ptr [rsp + 48]
	vmovss dword ptr [rsp + 48], xmm6
	vmulss xmm6, xmm1, dword ptr [rsp + 64]
	vmovss dword ptr [rsp + 64], xmm6
	rep movsb byte ptr es:[rdi], byte ptr [rsi]
.Le6267:
	vucomiss xmm1, xmm5
	cmovne r8, r9
	cmovp r8, r9
	vucomiss xmm1, xmm0
	mov qword ptr [r12 + 8], r8
	jne .Le6280
	jnp .Le62ab
.Le6280:
	mov rcx, r15
.Le6283:
	cmp rcx, 108
	ja .Le62ab
	cmp rcx, 95
	ja .Le6299
	cmp ecx, 60
	je .Le6299
	cmp ecx, 48
	jne .Le62a5
.Le6299:
	vmulss xmm6, xmm3, dword ptr [r12 + rcx]
	vmovss dword ptr [r12 + rcx], xmm6
.Le62a5:
	add rcx, 4
	jmp .Le6283
.Le62ab:
	inc r14
	jmp .Le618e
.Le62b3:
	add rsp, 120
	pop rbx
	pop r12
	pop r14
	pop r15
	ret
	.size scale_vehicle_collision_shapes, . - scale_vehicle_collision_shapes
.endif

// Flags wheels and parts as changed and refreshes the vehicle.
.ifndef FROM_C_mark_vehicle_parts_dirty
	.section .text.mark_vehicle_parts_dirty,"ax",@progbits
	.globl mark_vehicle_parts_dirty
	.type mark_vehicle_parts_dirty,@function
mark_vehicle_parts_dirty:
	xor eax, eax
.Le62c1:
	mov ecx, dword ptr [rdi + 148]
	cmp rax, rcx
	jae .Le62e3
	mov rcx, qword ptr [rdi + 152]
	mov rcx, qword ptr [rcx + 8*rax]
	inc rax
	or byte ptr [rcx + 4505], 8
	jmp .Le62c1
.Le62e3:
	xor eax, eax
.Le62e5:
	mov ecx, dword ptr [rdi + 100]
	cmp rax, rcx
	jae .Le6301
	mov rcx, qword ptr [rdi + 104]
	mov rcx, qword ptr [rcx + 8*rax]
	inc rax
	or byte ptr [rcx + 148], 1
	jmp .Le62e5
.Le6301:
	mov eax, GAME_CODE_8A4FF0
	xor esi, esi
	jmp rax
	.size mark_vehicle_parts_dirty, . - mark_vehicle_parts_dirty
.endif

// Moves wheel positions out to match the vehicle size.
.ifndef FROM_C_scale_wheel_positions
	.section .text.scale_wheel_positions,"ax",@progbits
	.globl scale_wheel_positions
	.type scale_wheel_positions,@function
scale_wheel_positions:
	vmovss xmm0, dword ptr [rdi + 55372]
	vxorps xmm1, xmm1, xmm1
	vaddss xmm0, xmm0, dword ptr [rip + int_23ffc8]
	vucomiss xmm0, xmm1
	jne .Le632a
	jnp .Le646b
.Le632a:
	push r15
	push r14
	push rbx
	mov rax, qword ptr [rdi + 8]
	mov edx, dword ptr [rdi + 48]
	lea rcx, [rdi + 47696]
	add rdi, 55380
	vbroadcastss xmm1, xmm0
	xor esi, esi
	lea r8, [rip + vehicles_data_2430c0]
.Le6352:
	cmp rsi, rdx
	je .Le6466
	imul r9, rsi, 48
	imul r11, rsi, 12
	mov r9, qword ptr [rcx + r9]
	lea r10, [rdi + r11]
	vmovsd xmm2, qword ptr [r9 + 4608]
	vmulps xmm2, xmm1, xmm2
	vmovlps qword ptr [rsp - 16], xmm2
	vmulss xmm3, xmm0, dword ptr [r9 + 4616]
	vmovss dword ptr [rsp - 8], xmm3
	vmovss xmm4, dword ptr [r9 + 2448]
	vucomiss xmm4, dword ptr [rdi + r11]
	jne .Le63cb
	jp .Le63cb
	vmovss xmm4, dword ptr [r9 + 2452]
	vucomiss xmm4, dword ptr [r10 + 4]
	jne .Le63cb
	jp .Le63cb
	vmovss xmm4, dword ptr [r9 + 2456]
	vucomiss xmm4, dword ptr [r10 + 8]
	jne .Le63cb
	jp .Le63cb
.Le63c6:
	inc rsi
	jmp .Le6352
.Le63cb:
	vmovshdup xmm4, xmm2
	xor r11d, r11d
.Le63d2:
	cmp r11, 3
	je .Le63c6
	vmovss xmm6, dword ptr [rax + 4*r11 + 80]
	vmovss xmm7, dword ptr [rax + 4*r11 + 96]
	vmovss xmm5, dword ptr [rax + 4*r11 + 112]
	vmovss xmm8, dword ptr [rsp + 4*r11 - 16]
	lea rbx, [r9 + 4*r11]
	xor r14d, r14d
.Le63fb:
	cmp r14, 8
	je .Le6418
	movzx r15d, word ptr [r14 + r8]
	add r14, 2
	vaddss xmm9, xmm8, dword ptr [rbx + r15]
	vmovss dword ptr [rbx + r15], xmm9
	jmp .Le63fb
.Le6418:
	vmulss xmm7, xmm4, xmm7
	vfmadd213ss xmm6, xmm2, xmm7
	vfmadd213ss xmm5, xmm3, xmm6
	vaddss xmm6, xmm5, dword ptr [r9 + 4*r11 + 4672]
	vmovss dword ptr [r9 + 4*r11 + 4672], xmm6
	vaddss xmm5, xmm5, dword ptr [r9 + 4*r11 + 4720]
	vmovss dword ptr [r9 + 4*r11 + 4720], xmm5
	vmovss xmm5, dword ptr [r9 + 4*r11 + 2448]
	vmovss dword ptr [r10 + 4*r11], xmm5
	inc r11
	jmp .Le63d2
.Le6466:
	pop rbx
	pop r14
	pop r15
.Le646b:
	ret
	.size scale_wheel_positions, . - scale_wheel_positions
.endif

// Scales the values of four entries in a vehicle data block.
.ifndef FROM_C_scale_vehicle_suspension_data
	.section .text.scale_vehicle_suspension_data,"ax",@progbits
	.globl scale_vehicle_suspension_data
	.type scale_vehicle_suspension_data,@function
scale_vehicle_suspension_data:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	cmp dword ptr [rip + vehicles_data_2d97bc], 0
	mov r12, rdi
	vmovss dword ptr [rbp - 44], xmm0
	je .Le64b8
	mov rdi, qword ptr [r12]
	push 20
	pop rsi
	call get_entity_extension
	vmovss xmm0, dword ptr [rbp - 44]
	mov rcx, qword ptr [rip + scaled_suspension_data]
	xor ebx, ebx
	lea rdx, [rcx + 720]
	cmp rax, rcx
	cmove rbx, rdx
	jmp .Le64ba
.Le64b8:
	xor ebx, ebx
.Le64ba:
	test rbx, rbx
	je .Le652e
	vmaxss xmm1, xmm0, dword ptr [rip + int_2402c0]
	vmovss xmm2, dword ptr [rip + int_23fd10]
	xor r14d, r14d
	vmulss xmm1, xmm1, xmm1
	vmovss dword ptr [rbp - 48], xmm1
.Le64db:
	cmp r14, 4
	je .Le652e
	vucomiss xmm0, xmm2
	vxorps xmm1, xmm1, xmm1
	jne .Le64ed
	jnp .Le6523
.Le64ed:
	mov rdi, r12
	call is_vehicle_physics_intact
	vmovss xmm2, dword ptr [rip + int_23fd10]
	vmovss xmm0, dword ptr [rbp - 44]
	test eax, eax
	je .Le652e
	mov rax, qword ptr [r12 + 16]
	cmp r14, 3
	mov ecx, 0
	cmovne rcx, r14
	vmovss xmm1, dword ptr [rax + 4*rcx + 64]
	vdivss xmm1, xmm1, dword ptr [rbp - 48]
.Le6523:
	vmovss dword ptr [rbx + 4*r14], xmm1
	inc r14
	jmp .Le64db
.Le652e:
	vmovss xmm1, dword ptr [rip + int_23fd10]
	mov eax, dword ptr [rip + scaled_suspension_owner]
	lea r13, [rip + vehicles_data_2d97f0]
	xor ebx, ebx
	mov ecx, eax
	sar ecx, 31
	andn eax, ecx, eax
	mov qword ptr [rbp - 72], rax
	vsubss xmm0, xmm1, xmm0
	vmovss dword ptr [rbp - 64], xmm0
.Le655c:
	cmp rbx, qword ptr [rbp - 72]
	je .Le670f
	mov rdi, r12
	mov esi, ebx
	call get_vehicle_suspension_entry
	vmovss xmm3, dword ptr [rbp - 44]
	test rax, rax
	je .Le6703
	mov r15, rax
	mov eax, dword ptr [rax - 76]
	mov qword ptr [rbp - 80], rbx
	mov r14, r12
	vxorps xmm4, xmm4, xmm4
	lea rbx, [rip + scaled_suspension_originals]
	xor r12d, r12d
	vxorps xmm5, xmm5, xmm5
	mov dword ptr [rbp - 60], eax
.Le65a0:
	cmp r12, 4
	je .Le6691
	lea rax, [rip + scaled_suspension_data]
	vxorps xmm0, xmm0, xmm0
	vmovss xmm1, dword ptr [rax + 4*r12 + 152]
	vucomiss xmm1, xmm0
	jbe .Le65fa
	mov rdi, r14
	mov esi, r12d
	vmovss dword ptr [rbp - 52], xmm1
	vmovss dword ptr [rbp - 56], xmm5
	vmovss dword ptr [rbp - 48], xmm4
	call get_vehicle_wheel_entry
	test rax, rax
	je .Le6600
	vmovss xmm3, dword ptr [rbp - 44]
	mov ecx, dword ptr [rbp - 60]
	cmp dword ptr [rax + 52], ecx
	jne .Le6607
	mov rcx, qword ptr [rax + 192]
	jmp .Le6609
.Le65fa:
	xor eax, eax
	xor ecx, ecx
	jmp .Le6618
.Le6600:
	vmovss xmm3, dword ptr [rbp - 44]
	xor eax, eax
.Le6607:
	xor ecx, ecx
.Le6609:
	vmovss xmm4, dword ptr [rbp - 48]
	vmovss xmm5, dword ptr [rbp - 56]
	vmovss xmm1, dword ptr [rbp - 52]
.Le6618:
	test rcx, rcx
	je .Le6685
	vmulss xmm0, xmm1, dword ptr [rbp - 64]
	mov eax, dword ptr [rax + 188]
	mov edx, eax
	sar edx, 31
	andn eax, edx, eax
	cmp eax, 8
	push 8
	pop rdx
	cmovge eax, edx
	add rcx, 100
	xor edx, edx
.Le6641:
	cmp rax, rdx
	je .Le6685
	vmovss xmm1, dword ptr [rcx]
	vucomiss xmm1, dword ptr [rbx + 4*rdx]
	jne .Le6653
	jnp .Le665b
.Le6653:
	vmovss dword ptr [rbx + 4*rdx - 128], xmm1
	jmp .Le6661
.Le665b:
	vmovss xmm1, dword ptr [rbx + 4*rdx - 128]
.Le6661:
	vmovaps xmm2, xmm3
	vfmadd231ss xmm5, xmm3, xmm1
	vfmadd213ss xmm2, xmm1, xmm0
	vmovss dword ptr [rbx + 4*rdx], xmm2
	vmovss dword ptr [rcx], xmm2
	vaddss xmm4, xmm4, xmm2
	inc rdx
	add rcx, 120
	jmp .Le6641
.Le6685:
	inc r12
	add rbx, 32
	jmp .Le65a0
.Le6691:
	vmulss xmm0, xmm5, dword ptr [rip + int_240234]
	vbroadcastss xmm2, dword ptr [rip + int_23fd10]
	mov rbx, qword ptr [rbp - 80]
	vxorps xmm1, xmm1, xmm1
	xor eax, eax
	mov r12, r14
	vcmpltss xmm1, xmm1, xmm4
	vdivss xmm0, xmm0, xmm4
	vaddss xmm0, xmm0, dword ptr [rip + int_24006c]
	vblendvps xmm0, xmm2, xmm0, xmm1
.Le66c6:
	cmp rax, 3
	je .Le6703
	vmovss xmm1, dword ptr [r15 + 4*rax]
	vucomiss xmm1, dword ptr [r13 + 4*rax]
	jne .Le66dd
	jnp .Le66e6
.Le66dd:
	vmovss dword ptr [r13 + 4*rax - 48], xmm1
	jmp .Le66ed
.Le66e6:
	vmovss xmm1, dword ptr [r13 + 4*rax - 48]
.Le66ed:
	vdivss xmm1, xmm1, xmm0
	vmovss dword ptr [r13 + 4*rax], xmm1
	vmovss dword ptr [r15 + 4*rax], xmm1
	inc rax
	jmp .Le66c6
.Le6703:
	inc rbx
	add r13, 12
	jmp .Le655c
.Le670f:
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size scale_vehicle_suspension_data, . - scale_vehicle_suspension_data
.endif

// Pairs the joints of a part group with the records kept for them.
.ifndef FROM_C_match_fragment_joints
	.section .text.match_fragment_joints,"ax",@progbits
	.globl match_fragment_joints
	.type match_fragment_joints,@function
match_fragment_joints:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	mov r14, rdi
	mov rdi, rsi
	mov r15, r9
	mov r12d, r8d
	mov qword ptr [rbp - 64], rcx
	mov r13, rdx
	mov rbx, rsi
	call is_valid_pointer
	test eax, eax
	je .Le678f
	mov rax, qword ptr [rbx]
	cmp rax, GAME_A7B4F20
	je .Le6765
	lea rcx, [rip + vehicle_contact_hook_table]
	cmp rax, rcx
	jne .Le678f
.Le6765:
	cmp dword ptr [rbx + 16], 0
	je .Le678f
	cmp qword ptr [rbx + 72], r14
	jne .Le678f
	vmovss xmm1, dword ptr [rbx + 108]
	vxorps xmm0, xmm0, xmm0
	vucomiss xmm1, xmm0
	jne .Le678f
	jp .Le678f
	vmovss xmm1, dword ptr [rbx + 124]
	vucomiss xmm1, xmm0
	jne .Le678f
	jnp .Le67a3
.Le678f:
	xor ebx, ebx
.Le6791:
	mov rax, rbx
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.Le67a3:
	mov r14, qword ptr [rbx + 408]
	mov rdi, r13
	call is_valid_pointer
	test eax, eax
	je .Le678f
	cmp qword ptr [rbx + 352], r13
	jne .Le678f
	cmp qword ptr [rbx + 8], r13
	jne .Le678f
	cmp qword ptr [r13 + 256], rbx
	jne .Le678f
	mov rdi, r14
	call is_valid_pointer
	test eax, eax
	je .Le678f
	mov rax, qword ptr [r14 + 40]
	mov qword ptr [rbp - 80], r14
	movzx r14d, word ptr [r13 + 356]
	mov rbx, qword ptr [r13 + 264]
	mov rdi, qword ptr [r13 + 360]
	test r14d, r14d
	mov qword ptr [rbp - 56], rax
	mov dword ptr [r15], r14d
	sete al
	cmp r12d, r14d
	setb cl
	or cl, al
	jne .Le678f
	mov r15, rdi
	call is_valid_pointer
	test eax, eax
	je .Le678f
	mov rdi, qword ptr [rbp - 56]
	call is_valid_pointer
	test eax, eax
	je .Le678f
	mov rdi, rbx
	call is_valid_pointer
	test eax, eax
	je .Le678f
	cmp rbx, qword ptr [r13 + 32]
	jne .Le678f
	cmp byte ptr [rbx + 16], 6
	jne .Le678f
	cmp r14w, word ptr [rbx + 154]
	jne .Le678f
	cmp r14w, word ptr [rbx + 152]
	ja .Le678f
	mov rdi, qword ptr [rbx + 112]
	mov qword ptr [rbp - 72], rdi
	call is_valid_pointer
	test eax, eax
	je .Le678f
	mov rdi, qword ptr [rbx + 120]
	call is_valid_pointer
	test eax, eax
	je .Le678f
	mov rdi, qword ptr [rbx + 128]
	call is_valid_pointer
	test eax, eax
	je .Le678f
	mov rdi, qword ptr [rbx + 160]
	test rdi, rdi
	je .Le68c3
	call is_valid_pointer
	test eax, eax
	je .Le678f
.Le68c3:
	mov qword ptr [rbp - 48], 0
.Le68cb:
	cmp r14, qword ptr [rbp - 48]
	je .Le6791
	movzx r12d, word ptr [r15]
	mov rax, qword ptr [rbp - 80]
	cmp r12w, word ptr [rax + 54]
	jae .Le678f
	mov rax, qword ptr [rbp - 72]
	mov rcx, qword ptr [rbp - 48]
	mov r13, qword ptr [rax + 8*rcx]
	mov rdi, r13
	call get_joint_scalable_value_count
	test eax, eax
	je .Le678f
	imul rax, r12, 80
	mov rcx, qword ptr [rbp - 56]
	mov r12, qword ptr [rcx + rax + 48]
	mov rdi, r12
	call is_valid_pointer
	test eax, eax
	je .Le678f
	mov al, byte ptr [r12 + 16]
	cmp al, byte ptr [r13 + 16]
	jne .Le678f
	cmp r13, r12
	je .Le6940
	cmp dword ptr [r13 + 60], 1
	jne .Le678f
.Le6940:
	mov rax, qword ptr [rbp - 64]
	inc qword ptr [rbp - 48]
	add r15, 6
	mov qword ptr [rax], r12
	add rax, 248
	mov qword ptr [rbp - 64], rax
	jmp .Le68cb
	.size match_fragment_joints, . - match_fragment_joints
.endif

// Rereads original values for joints the game has replaced.
.ifndef FROM_C_refresh_joint_base_values
	.section .text.refresh_joint_base_values,"ax",@progbits
	.globl refresh_joint_base_values
	.type refresh_joint_base_values,@function
refresh_joint_base_values:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	lea rax, [rdx + 212]
	mov r15, rsi
	xor r13d, r13d
	vmovss dword ptr [rbp - 44], xmm0
	mov dword ptr [rbp - 48], ecx
	mov qword ptr [rbp - 64], rdi
	mov qword ptr [rbp - 56], rdx
	mov qword ptr [rbp - 72], rax
.Le6990:
	cmp r13d, dword ptr [rbp - 48]
	je .Le6a4b
	mov rax, qword ptr [r15 + 112]
	mov r14d, r13d
	mov rcx, qword ptr [rbp - 56]
	imul r12, r14, 248
	mov rbx, qword ptr [rax + 8*r14]
	cmp rbx, qword ptr [rcx + r12]
	jne .Le69cc
	mov rdi, qword ptr [rbp - 64]
	mov esi, r13d
	mov eax, GAME_CODE_2DD5710
	call rax
	mov rax, qword ptr [r15 + 112]
	mov rbx, qword ptr [rax + 8*r14]
.Le69cc:
	mov rdi, rbx
	call is_valid_pointer
	mov ecx, eax
	xor eax, eax
	test ecx, ecx
	je .Le6a4e
	add r12, qword ptr [rbp - 56]
	mov rsi, qword ptr [r12]
	cmp rbx, rsi
	je .Le6a4e
	cmp dword ptr [rbx + 60], 1
	jne .Le6a4e
	vmovss xmm0, dword ptr [rbp - 44]
	imul r14, r14, 248
	add r14, qword ptr [rbp - 72]
	mov rdi, rbx
	mov qword ptr [r12 + 8], rsi
	call choose_joint_scale_factor
	mov rdi, r12
	mov rsi, rbx
	call save_joint_base_values
	mov eax, r13d
	xor ecx, ecx
	shl eax, 6
.Le6a1f:
	cmp rcx, 2
	je .Le6a43
	mov rdx, qword ptr [r15 + 8*rcx + 120]
	inc rcx
	mov esi, dword ptr [rdx + rax + 56]
	mov dword ptr [r14 + 8], esi
	mov rdx, qword ptr [rdx + rax + 48]
	mov qword ptr [r14], rdx
	add r14, 12
	jmp .Le6a1f
.Le6a43:
	inc r13d
	jmp .Le6990
.Le6a4b:
	push 1
	pop rax
.Le6a4e:
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size refresh_joint_base_values, . - refresh_joint_base_values
.endif

// Returns how many values a joint of a type has.
.ifndef FROM_C_get_joint_scalable_value_count
	.section .text.get_joint_scalable_value_count,"ax",@progbits
	.globl get_joint_scalable_value_count
	.type get_joint_scalable_value_count,@function
get_joint_scalable_value_count:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov r14, rdi
	call is_valid_pointer
	xor ebx, ebx
	test eax, eax
	je .Le6abc
	movzx r15d, byte ptr [r14 + 16]
	mov edi, r15d
	call is_joint_type_four_or_five
	test eax, eax
	je .Le6aab
	mov rdi, qword ptr [r14 + 136]
	mov ebx, dword ptr [r14 + 212]
	call is_valid_pointer
	dec ebx
	cmp ebx, 8192
	setb cl
	and cl, al
	movzx ebx, cl
	jmp .Le6abc
.Le6aab:
	cmp r15b, 15
	jae .Le6abc
	lea rax, [rip + vehicles_data_2c73f0]
	mov ebx, dword ptr [rax + 4*r15]
.Le6abc:
	mov eax, ebx
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size get_joint_scalable_value_count, . - get_joint_scalable_value_count
.endif

// Tells whether a joint type is 4 or 5.
.ifndef FROM_C_is_joint_type_four_or_five
	.section .text.is_joint_type_four_or_five,"ax",@progbits
	.globl is_joint_type_four_or_five
	.type is_joint_type_four_or_five,@function
is_joint_type_four_or_five:
	and dil, -2
	xor eax, eax
	cmp dil, 4
	sete al
	ret
	.size is_joint_type_four_or_five, . - is_joint_type_four_or_five
.endif

// Stores a joint's values divided back to normal size.
.ifndef FROM_C_save_joint_base_values
	.section .text.save_joint_base_values,"ax",@progbits
	.globl save_joint_base_values
	.type save_joint_base_values,@function
save_joint_base_values:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 216
	mov r14, rsi
	mov rbx, rdi
	lea rsi, [rbp - 256]
	vmovss dword ptr [rbp - 48], xmm0
	mov rdi, r14
	call list_joint_scalable_fields
	mov qword ptr [rbx], r14
	mov dword ptr [rbp - 52], eax
	mov al, byte ptr [r14 + 16]
	movzx r15d, al
	mov byte ptr [rbx + 16], al
	mov edi, r15d
	call is_joint_type_four_or_five
	test eax, eax
	push 18
	pop rax
	push 24
	pop r13
	cmove r13d, eax
	xor r12d, r12d
.Le6b2e:
	cmp r13d, r12d
	jbe .Le6b69
	lea rax, [rip + vehicles_data_266830]
	movzx edi, byte ptr [r12 + rax]
	vmovss xmm0, dword ptr [r14 + rdi]
	vmovss dword ptr [rbp - 44], xmm0
	vmovss xmm0, dword ptr [rbp - 48]
	call get_field_scale_factor
	vmovss xmm1, dword ptr [rbp - 44]
	vdivss xmm0, xmm1, xmm0
	vmovss dword ptr [rbx + 4*r12 + 20], xmm0
	inc r12
	jmp .Le6b2e
.Le6b69:
	mov r13d, dword ptr [rbp - 52]
	xor r12d, r12d
.Le6b70:
	cmp r13, r12
	je .Le6bab
	mov rax, qword ptr [rbp + 8*r12 - 256]
	mov edi, r15d
	mov esi, r12d
	vmovss xmm0, dword ptr [rax]
	vmovss dword ptr [rbp - 44], xmm0
	vmovss xmm0, dword ptr [rbp - 48]
	call get_limit_scale_factor
	vmovss xmm1, dword ptr [rbp - 44]
	vdivss xmm0, xmm1, xmm0
	vmovss dword ptr [rbx + 4*r12 + 116], xmm0
	inc r12
	jmp .Le6b70
.Le6bab:
	vmovss xmm0, dword ptr [r14 + 236]
	vmovss dword ptr [rbx + 240], xmm0
	vdivss xmm0, xmm0, dword ptr [rbp - 48]
	vmovss dword ptr [rbx + 236], xmm0
	add rsp, 216
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size save_joint_base_values, . - save_joint_base_values
.endif

// Unsure: picks a scale of one or the given value by comparing two measures.
.ifndef FROM_C_choose_joint_scale_factor
	.section .text.choose_joint_scale_factor,"ax",@progbits
	.globl choose_joint_scale_factor
	.type choose_joint_scale_factor,@function
choose_joint_scale_factor:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 40
	mov rbx, rdi
	mov rdi, rsi
	vmovaps xmmword ptr [rbp - 48], xmm0
	call sum_joint_range_extent
	mov rdi, rbx
	vmovaps xmmword ptr [rbp - 32], xmm0
	call sum_joint_range_extent
	vmovaps xmm4, xmmword ptr [rbp - 32]
	vmovaps xmm3, xmmword ptr [rbp - 48]
	vbroadcastss xmm2, dword ptr [rip + int_240984]
	vsubss xmm1, xmm0, xmm4
	vfnmadd213ss xmm4, xmm3, xmm0
	vandps xmm1, xmm1, xmm2
	vandps xmm0, xmm4, xmm2
	vbroadcastss xmm2, dword ptr [rip + int_23fd10]
	vcmpless xmm0, xmm1, xmm0
	vblendvps xmm0, xmm3, xmm2, xmm0
	add rsp, 40
	pop rbx
	pop rbp
	ret
	.size choose_joint_scale_factor, . - choose_joint_scale_factor
.endif

// Collects the addresses of a joint's size-dependent values.
.ifndef FROM_C_list_joint_scalable_fields
	.section .text.list_joint_scalable_fields,"ax",@progbits
	.globl list_joint_scalable_fields
	.type list_joint_scalable_fields,@function
list_joint_scalable_fields:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov rbx, rsi
	movzx esi, byte ptr [rdi + 16]
	cmp esi, 5
	jne .Le6c60
	mov r14, qword ptr [rdi + 304]
	jmp .Le6c63
.Le6c60:
	xor r14d, r14d
.Le6c63:
	add rdi, 112
	xor ecx, ecx
	push 3
	pop rax
	mov rdx, rdi
.Le6c6f:
	cmp rcx, 3
	je .Le6c8e
	cmp esi, 2
	je .Le6c7f
	cmp esi, 14
	jne .Le6c8c
.Le6c7f:
	mov qword ptr [rbx + 8*rcx], rdx
	inc rcx
	add rdx, 4
	jmp .Le6c6f
.Le6c8c:
	mov eax, ecx
.Le6c8e:
	mov r15d, eax
	xor ecx, ecx
	push 3
	pop r12
.Le6c97:
	mov rax, rcx
	xor edx, edx
	div r12
	cmp esi, 13
	jne .Le6cbd
	cmp ecx, 24
	jae .Le6cbd
	lea rax, [rdi + 4*rax]
	inc rcx
	add rdi, 4
	mov qword ptr [rbx + 8*r15], rax
	inc r15
	jmp .Le6c97
.Le6cbd:
	mov rdi, r14
	call is_valid_pointer
	mov ecx, eax
	lea rdi, [r15 + 15]
	xor esi, esi
.Le6ccd:
	mov rax, rsi
	xor edx, edx
	div r12
	cmp esi, 15
	je .Le6cf2
	test ecx, ecx
	je .Le6cf5
	lea rax, [r14 + 4*rax]
	inc rsi
	add r14, 4
	mov qword ptr [rbx + 8*r15], rax
	inc r15
	jmp .Le6ccd
.Le6cf2:
	mov r15d, edi
.Le6cf5:
	mov eax, r15d
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size list_joint_scalable_fields, . - list_joint_scalable_fields
.endif

// Raises the size factor to the power a field needs.
.ifndef FROM_C_get_field_scale_factor
	.section .text.get_field_scale_factor,"ax",@progbits
	.globl get_field_scale_factor
	.type get_field_scale_factor,@function
get_field_scale_factor:
	cmp edi, 108
	jne .Le6d0f
	vmulss xmm1, xmm0, xmm0
	vmulss xmm0, xmm0, xmm1
	ret
.Le6d0f:
	add edi, -96
	cmp edi, 12
	jae .Le6d1b
	vmulss xmm0, xmm0, xmm0
.Le6d1b:
	ret
	.size get_field_scale_factor, . - get_field_scale_factor
.endif

// Returns the factor or its inverse for a joint limit.
.ifndef FROM_C_get_limit_scale_factor
	.section .text.get_limit_scale_factor,"ax",@progbits
	.globl get_limit_scale_factor
	.type get_limit_scale_factor,@function
get_limit_scale_factor:
	add esi, -9
	cmp esi, 3
	jb .Le6d2a
	vmovaps xmm1, xmm0
	jmp .Le6d36
.Le6d2a:
	vmovss xmm1, dword ptr [rip + int_23fd10]
	vdivss xmm1, xmm1, xmm0
.Le6d36:
	cmp edi, 5
	je .Le6d3f
	vmovaps xmm1, xmm0
.Le6d3f:
	vmovaps xmm0, xmm1
	ret
	.size get_limit_scale_factor, . - get_limit_scale_factor
.endif

// Adds up the ranges between upper and lower joint limits.
.ifndef FROM_C_sum_joint_range_extent
	.section .text.sum_joint_range_extent,"ax",@progbits
	.globl sum_joint_range_extent
	.type sum_joint_range_extent,@function
sum_joint_range_extent:
	vmovss xmm0, dword ptr [rdi + 32]
	vsubss xmm0, xmm0, dword ptr [rdi + 48]
	vaddss xmm0, xmm0, dword ptr [rdi + 36]
	vsubss xmm0, xmm0, dword ptr [rdi + 52]
	vaddss xmm0, xmm0, dword ptr [rdi + 40]
	vsubss xmm0, xmm0, dword ptr [rdi + 56]
	ret
	.size sum_joint_range_extent, . - sum_joint_range_extent
.endif

// Writes one joint's values for the chosen size.
.ifndef FROM_C_apply_scale_to_joint
	.section .text.apply_scale_to_joint,"ax",@progbits
	.globl apply_scale_to_joint
	.type apply_scale_to_joint,@function
apply_scale_to_joint:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 232
	mov rbx, rdi
	mov r15, qword ptr [rdi]
	movzx edi, byte ptr [rdi + 16]
	mov r12d, esi
	vmovss dword ptr [rbp - 48], xmm1
	vmovss dword ptr [rbp - 44], xmm0
	call is_joint_type_four_or_five
	lea rsi, [rbp - 272]
	mov rdi, r15
	mov r14d, eax
	call list_joint_scalable_fields
	test r14d, r14d
	vmovss xmm0, dword ptr [rbp - 44]
	mov eax, eax
	mov dword ptr [rbp - 56], r14d
	sete cl
	vucomiss xmm0, dword ptr [rip + int_23fd10]
	mov qword ptr [rbp - 72], rax
	setnp dl
	sete sil
	and sil, dl
	or sil, cl
	jne .Le6ed8
	vxorps xmm1, xmm1, xmm1
	push 12
	pop rax
	vxorps xmm0, xmm0, xmm0
.Le6de0:
	cmp rax, 15
	je .Le6e0c
	vmovss xmm2, dword ptr [r15 + 4*rax - 16]
	vsubss xmm2, xmm2, dword ptr [r15 + 4*rax]
	vaddss xmm1, xmm1, xmm2
	vmovss xmm2, dword ptr [rbx + 4*rax - 24]
	vsubss xmm2, xmm2, dword ptr [rbx + 4*rax - 8]
	inc rax
	vaddss xmm0, xmm0, xmm2
	jmp .Le6de0
.Le6e0c:
	vsubss xmm2, xmm1, xmm0
	vfnmadd231ss xmm1, xmm0, dword ptr [rbp - 44]
	vbroadcastss xmm3, dword ptr [rip + int_240984]
	vandps xmm2, xmm2, xmm3
	vandps xmm1, xmm1, xmm3
	vucomiss xmm1, xmm2
	jbe .Le6ed8
	vmulss xmm0, xmm0, dword ptr [rip + int_240568]
	vucomiss xmm0, xmm2
	jbe .Le6ed8
	xor r14d, r14d
	lea r13, [rip + vehicles_data_266830]
.Le6e4d:
	cmp r14, 24
	je .Le6eb5
	movzx r12d, byte ptr [r14 + r13]
	vmovss xmm0, dword ptr [r15 + r12]
	mov edi, r12d
	vmovss dword ptr [rbp - 52], xmm0
	vmovss xmm0, dword ptr [rbx + 4*r14 + 20]
	vmovss dword ptr [rbp - 64], xmm0
	vmovss xmm0, dword ptr [rbp - 44]
	call get_field_scale_factor
	vmovss dword ptr [rbp - 60], xmm0
	vmovss xmm0, dword ptr [rbp - 44]
	mov rdi, rbx
	mov esi, r12d
	call get_extra_suspension_margin
	vmovss xmm1, dword ptr [rbp - 60]
	vfmadd231ss xmm0, xmm1, dword ptr [rbp - 64]
	vmovss xmm1, dword ptr [rbp - 52]
	vucomiss xmm1, xmm0
	jne .Le6ea9
	jnp .Le6eb0
.Le6ea9:
	vmovss dword ptr [rbx + 4*r14 + 20], xmm1
.Le6eb0:
	inc r14
	jmp .Le6e4d
.Le6eb5:
	xor eax, eax
	push 1
	pop r12
.Le6ebb:
	cmp qword ptr [rbp - 72], rax
	je .Le6ed8
	mov rcx, qword ptr [rbp + 8*rax - 272]
	vmovss xmm0, dword ptr [rcx]
	vmovss dword ptr [rbx + 4*rax + 116], xmm0
	inc rax
	jmp .Le6ebb
.Le6ed8:
	cmp dword ptr [rbp - 56], 0
	je .Le6f91
	mov rdi, rbx
	call find_scale_record_for_address
	mov rcx, qword ptr [rbx]
	vxorps xmm0, xmm0, xmm0
	mov rdx, qword ptr [rax + 32]
	vucomiss xmm0, dword ptr [rcx + 232]
	setp sil
	setne dil
	or dil, sil
	test rdx, rdx
	setne sil
	and sil, dil
	cmp sil, 1
	jne .Le6f91
	mov rsi, qword ptr [rax + 59104]
	test rsi, rsi
	je .Le6f91
	vmovss xmm0, dword ptr [rcx + 236]
	vucomiss xmm0, dword ptr [rbx + 240]
	jne .Le6f38
	jnp .Le6f74
.Le6f38:
	vmovss xmm1, dword ptr [rsi + 1356]
	vmovss xmm2, dword ptr [rax + 55368]
	vmovss xmm3, dword ptr [rbp - 44]
	vsubss xmm2, xmm2, xmm1
	vfmadd213ss xmm2, xmm3, xmm0
	vmovss xmm0, dword ptr [rdx + 256]
	vsubss xmm0, xmm0, xmm1
	vsubss xmm0, xmm2, xmm0
	vdivss xmm0, xmm0, xmm3
	vmovss dword ptr [rbx + 236], xmm0
	jmp .Le6f7c
.Le6f74:
	vmovss xmm0, dword ptr [rbx + 236]
.Le6f7c:
	vmulss xmm0, xmm0, dword ptr [rbp - 48]
	vmovss dword ptr [rbx + 240], xmm0
	vmovss dword ptr [rcx + 236], xmm0
.Le6f91:
	test r12d, r12d
	je .Le710f
	cmp dword ptr [rbp - 56], 0
	push 24
	pop rax
	push 18
	pop r12
	cmovne r12d, eax
	xor r14d, r14d
.Le6fac:
	vmovss xmm0, dword ptr [rbp - 48]
	cmp r12d, r14d
	jbe .Le7014
	vmovss xmm1, dword ptr [rbx + 4*r14 + 20]
	lea rax, [rip + vehicles_data_266830]
	movzx r13d, byte ptr [r14 + rax]
	mov edi, r13d
	vmovss dword ptr [rbp - 44], xmm1
	call get_field_scale_factor
	cmp dword ptr [rbp - 56], 0
	vmovaps xmm1, xmm0
	je .Le6ffc
	vmovss xmm0, dword ptr [rbp - 48]
	mov rdi, rbx
	mov esi, r13d
	vmovss dword ptr [rbp - 52], xmm1
	call get_extra_suspension_margin
	vmovss xmm1, dword ptr [rbp - 52]
	jmp .Le7000
.Le6ffc:
	vxorps xmm0, xmm0, xmm0
.Le7000:
	vfmadd132ss xmm1, xmm0, dword ptr [rbp - 44]
	mov eax, r13d
	inc r14
	vmovss dword ptr [r15 + rax], xmm1
	jmp .Le6fac
.Le7014:
	xor r15d, r15d
	push 3
	pop r12
.Le701b:
	mov eax, r15d
	xor edx, edx
	div r12d
	cmp qword ptr [rbp - 72], r15
	je .Le7099
	vmovss xmm1, dword ptr [rbx + 4*r15 + 116]
	mov r14b, byte ptr [rbx + 16]
	mov esi, r15d
	lea r13d, [rax + 2*rax + 2]
	movzx edi, r14b
	vmovss dword ptr [rbp - 44], xmm1
	call get_limit_scale_factor
	vmovaps xmm1, xmm0
	vxorps xmm0, xmm0, xmm0
	cmp r13d, r15d
	jne .Le707d
	cmp r15, 8
	ja .Le707d
	cmp r14b, 5
	jne .Le707d
	mov rdi, rbx
	push 40
	pop rsi
	vmovss xmm0, dword ptr [rbp - 48]
	vmovss dword ptr [rbp - 52], xmm1
	call get_extra_suspension_margin
	vmovss xmm1, dword ptr [rbp - 52]
.Le707d:
	vfmadd132ss xmm1, xmm0, dword ptr [rbp - 44]
	vmovss xmm0, dword ptr [rbp - 48]
	mov rax, qword ptr [rbp + 8*r15 - 272]
	inc r15
	vmovss dword ptr [rax], xmm1
	jmp .Le701b
.Le7099:
	cmp dword ptr [rbp - 56], 0
	je .Le710a
	mov rdx, qword ptr [rbx]
	mov rsi, qword ptr [rbx + 8]
	mov rax, qword ptr [rdx + 136]
	mov rcx, qword ptr [rsi + 136]
	cmp rax, rcx
	je .Le710a
	mov edx, dword ptr [rdx + 212]
	cmp edx, dword ptr [rsi + 212]
	jne .Le710a
	shl rdx, 4
	xor esi, esi
	push 22
	pop rdi
.Le70d0:
	cmp rdx, rsi
	je .Le710a
	lea r8d, [rsi + 3]
	movzx r8d, byte ptr [rax + r8]
	and r8d, 7
	cmp r8d, 4
	ja .Le7104
	bt edi, r8d
	jae .Le7104
	mov r8d, esi
	vmovss xmm0, dword ptr [rbp - 48]
	vmulss xmm0, xmm0, dword ptr [rcx + r8 + 4]
	vmovss dword ptr [rax + r8 + 4], xmm0
.Le7104:
	add rsi, 16
	jmp .Le70d0
.Le710a:
	push 1
	pop rax
	jmp .Le7111
.Le710f:
	xor eax, eax
.Le7111:
	add rsp, 232
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size apply_scale_to_joint, . - apply_scale_to_joint
.endif

// Notices values the game reset and updates the stored originals.
.ifndef FROM_C_detect_game_joint_changes
	.section .text.detect_game_joint_changes,"ax",@progbits
	.globl detect_game_joint_changes
	.type detect_game_joint_changes,@function
detect_game_joint_changes:
	shl edx, 6
	add rdi, 212
	xor eax, eax
.Le712f:
	cmp rax, 2
	je .Le71e5
	mov rcx, qword ptr [rsi + 8*rax + 120]
	test rax, rax
	je .Le714d
	cmp rcx, qword ptr [rsi + 120]
	je .Le71e5
.Le714d:
	lea rcx, [rcx + rdx + 48]
	vxorps xmm2, xmm2, xmm2
	xor r8d, r8d
	vxorps xmm3, xmm3, xmm3
.Le715d:
	cmp r8, 3
	je .Le718c
	vmovss xmm4, dword ptr [rcx + 4*r8]
	vmovss xmm5, dword ptr [rdi + 4*r8]
	vmovaps xmm6, xmm0
	inc r8
	vfnmadd213ss xmm6, xmm5, xmm4
	vfnmadd213ss xmm5, xmm1, xmm4
	vfmadd231ss xmm2, xmm6, xmm6
	vfmadd231ss xmm3, xmm5, xmm5
	jmp .Le715d
.Le718c:
	vucomiss xmm1, xmm0
	jne .Le7194
	jnp .Le71a3
.Le7194:
	vucomiss xmm2, xmm3
	jbe .Le71a3
.Le719a:
	inc rax
	add rdi, 12
	jmp .Le712f
.Le71a3:
	xor r8d, r8d
.Le71a6:
	cmp r8, 3
	je .Le719a
	vmovss xmm2, dword ptr [rdi + 4*r8]
	vmovss xmm3, dword ptr [rcx + 4*r8]
	vmulss xmm4, xmm0, xmm2
	vucomiss xmm3, xmm4
	jne .Le71c4
	jnp .Le71ce
.Le71c4:
	vdivss xmm2, xmm3, xmm0
	vmovss dword ptr [rdi + 4*r8], xmm2
.Le71ce:
	vucomiss xmm1, xmm0
	jne .Le71d6
	jnp .Le71e0
.Le71d6:
	vmulss xmm2, xmm1, xmm2
	vmovss dword ptr [rcx + 4*r8], xmm2
.Le71e0:
	inc r8
	jmp .Le71a6
.Le71e5:
	ret
	.size detect_game_joint_changes, . - detect_game_joint_changes
.endif

// Tells the game a part group changed.
.ifndef FROM_C_refresh_fragment_group
	.section .text.refresh_fragment_group,"ax",@progbits
	.globl refresh_fragment_group
	.type refresh_fragment_group,@function
refresh_fragment_group:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov eax, GAME_CODE_D7ECA0
	mov rbx, rdi
	call rax
	mov rdi, qword ptr [rbx + 160]
	call is_valid_pointer
	test eax, eax
	je .Le7218
	mov eax, GAME_CODE_D7B7E0
	mov rdi, rbx
	xor esi, esi
	add rsp, 8
	pop rbx
	pop rbp
	jmp rax
.Le7218:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size refresh_fragment_group, . - refresh_fragment_group
.endif

// Returns a small extra value for shrunk vehicles on certain fields.
.ifndef FROM_C_get_extra_suspension_margin
	.section .text.get_extra_suspension_margin,"ax",@progbits
	.globl get_extra_suspension_margin
	.type get_extra_suspension_margin,@function
get_extra_suspension_margin:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	vmovss dword ptr [rbp - 12], xmm0
	mov ebx, esi
	call find_scale_record_for_address
	vmovss xmm2, dword ptr [rbp - 12]
	vmovss xmm0, dword ptr [rip + int_23fd10]
	vucomiss xmm0, xmm2
	vxorps xmm0, xmm0, xmm0
	jbe .Le7284
	vmovss xmm1, dword ptr [rax + 55364]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x71,0xad,0x15,0x37,0x8d,0x15,0x00
.else
	.byte 0xc4,0xe2,0x71,0xad,0x15,0x8e,0x8f,0x15,0x00
.endif
	vxorps xmm1, xmm1, xmm1
	vucomiss xmm2, xmm1
	jbe .Le7284
	mov eax, ebx
	and eax, 239
	cmp eax, 40
	je .Le727c
	cmp ebx, 168
	je .Le727c
	cmp ebx, 72
	jne .Le7284
.Le727c:
	vminss xmm0, xmm2, dword ptr [rip + int_240858]
.Le7284:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size get_extra_suspension_margin, . - get_extra_suspension_margin
.endif

// Returns which of the two resize records an address belongs to.
.ifndef FROM_C_find_scale_record_for_address
	.section .text.find_scale_record_for_address,"ax",@progbits
	.globl find_scale_record_for_address
	.type find_scale_record_for_address,@function
find_scale_record_for_address:
	mov rax, qword ptr [rip + vehicle_scale_records]
	mov rsi, qword ptr [rip + resized_vehicle]
	lea rdx, [rax + 47696]
	lea rcx, [rax + 80]
	cmp rdi, rdx
	cmovae rax, rsi
	cmp rdi, rcx
	cmovb rax, rsi
	ret
	.size find_scale_record_for_address, . - find_scale_record_for_address
.endif

// Draw hook that fixes up the matrices of a resized vehicle.
.ifndef FROM_C_draw_scaled_vehicle_hook
	.section .text.draw_scaled_vehicle_hook,"ax",@progbits
	.globl draw_scaled_vehicle_hook
	.type draw_scaled_vehicle_hook,@function
draw_scaled_vehicle_hook:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	and rsp, -32
	sub rsp, 192
	vmovups ymm0, ymmword ptr [rcx + 32]
	vmovss xmm2, dword ptr [rcx + 28]
	mov r13, r8
	mov rbx, rdx
	mov r14, rsi
	mov r15, rdi
	vaddss xmm8, xmm2, dword ptr [rip + int_23fd10]
	vmovaps ymmword ptr [rsp + 64], ymm0
	vmovss dword ptr [rsp + 12], xmm2
	vmovups ymm0, ymmword ptr [rcx]
	vmovaps xmmword ptr [rsp + 16], xmm8
	vmovaps ymmword ptr [rsp + 32], ymm0
	vmovups ymm1, ymmword ptr [r8 + 32]
	vmovups ymm0, ymmword ptr [r8]
	vmovaps ymmword ptr [rsp + 128], ymm1
	vxorps xmm1, xmm1, xmm1
	vmovaps ymmword ptr [rsp + 96], ymm0
	vucomiss xmm2, xmm1
	jne .Le732b
	jnp .Le7346
.Le732b:
	lea rdi, [rsp + 32]
	vmovaps xmm0, xmm8
	vzeroupper
	call scale_matrix_axes
	vmovaps xmm8, xmmword ptr [rsp + 16]
	vxorps xmm1, xmm1, xmm1
.Le7346:
	vmovss xmm0, dword ptr [r13 + 28]
	lea r12, [rsp + 96]
	vucomiss xmm0, xmm1
	jne .Le7359
	jnp .Le7372
.Le7359:
	vaddss xmm0, xmm0, dword ptr [rip + int_23fd10]
	mov rdi, r12
	vzeroupper
	call scale_matrix_axes
	vmovaps xmm8, xmmword ptr [rsp + 16]
.Le7372:
	vmovss xmm1, dword ptr [rsp + 12]
	vxorps xmm0, xmm0, xmm0
	vucomiss xmm1, xmm0
	jne .Le7388
	jnp .Le7430
.Le7388:
	mov al, byte ptr [r15 + 668]
	and al, 3
	cmp al, 1
	jne .Le7430
.if GAME_VERSION == 1002
	.byte 0xc4,0xe3,0x39,0x0c,0x05,0xad,0xae,0x15,0x00,0x0e
.else
	.byte 0xc4,0xe3,0x39,0x0c,0x05,0xe8,0xb0,0x15,0x00,0x0e
.endif
	vbroadcastss xmm1, dword ptr [rip + int_2402b4]
	vmovss xmm2, dword ptr [rip + int_23ffc8]
	vbroadcastss xmm3, dword ptr [rip + int_240984]
	mov eax, 320
	vshufps xmm0, xmm0, xmm0, 64
	vxorps xmm1, xmm8, xmm1
.Le73cb:
	cmp eax, 431
	ja .Le7430
	mov ecx, eax
	vmovss xmm5, dword ptr [r15 + rcx + 4]
	vmovsd xmm4, qword ptr [r15 + rcx]
	vmulss xmm6, xmm5, xmm5
	vmovss xmm5, dword ptr [r15 + rcx + 8]
	vfmadd231ss xmm6, xmm4, xmm4
	vfmadd231ss xmm6, xmm5, xmm5
	vaddss xmm7, xmm6, xmm2
	vfmadd231ss xmm6, xmm1, xmm8
	vandps xmm7, xmm7, xmm3
	vandps xmm6, xmm6, xmm3
	vucomiss xmm6, xmm7
	jbe .Le741d
	vinsertps xmm4, xmm4, xmm5, 40
	vmulps xmm4, xmm4, xmm0
	vmovups xmmword ptr [r15 + rcx], xmm4
.Le741d:
	xor ecx, ecx
	cmp eax, 352
	sete cl
	shl ecx, 4
	lea eax, [rcx + rax + 16]
	jmp .Le73cb
.Le7430:
	lea rcx, [rsp + 32]
	mov rdi, r15
	mov rsi, r14
	mov rdx, rbx
	mov r8, r12
	vzeroupper
	call qword ptr [GAME_A660408]
	lea rsp, [rbp - 40]
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size draw_scaled_vehicle_hook, . - draw_scaled_vehicle_hook
.endif

// Multiplies the rotation part of a matrix and clears the fourth column.
.ifndef FROM_C_scale_matrix_axes
	.section .text.scale_matrix_axes,"ax",@progbits
	.globl scale_matrix_axes
	.type scale_matrix_axes,@function
scale_matrix_axes:
	xor eax, eax
.Le745c:
	cmp rax, 12
	je .Le747e
	mov ecx, eax
	vxorps xmm1, xmm1, xmm1
	not ecx
	test cl, 3
	je .Le7474
	vmulss xmm1, xmm0, dword ptr [rdi + 4*rax]
.Le7474:
	vmovss dword ptr [rdi + 4*rax], xmm1
	inc rax
	jmp .Le745c
.Le747e:
	ret
	.size scale_matrix_axes, . - scale_matrix_axes
.endif

// Lets go of one carried entity and undoes its protection.
.ifndef FROM_C_release_carried_entity
	.section .text.release_carried_entity,"ax",@progbits
	.globl release_carried_entity
	.type release_carried_entity,@function
release_carried_entity:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov rbx, rdi
	mov rdi, qword ptr [rdi]
	call release_entity_scale_slots
	cmp dword ptr [rbx + 24], 0
	je .Le77f2
	lea r14, [rbx + 8]
	mov rdi, r14
	call get_entity_from_handle
	cmp rax, qword ptr [rbx]
	jne .Le77f2
	push 5
	pop rdx
	push 1
	pop rcx
	mov edi, NATIVE_SET_ENTITY_COLLISION
	mov rsi, r14
	mov r8, rcx
	xor r9d, r9d
	call call_native_int
.Le77f2:
	and qword ptr [rbx], 0
	pop rbx
	pop r14
	pop rbp
	ret
	.size release_carried_entity, . - release_carried_entity
.endif

// Returns one 144-byte entry of the saved vehicle data.
.ifndef FROM_C_get_vehicle_suspension_entry
	.section .text.get_vehicle_suspension_entry,"ax",@progbits
	.globl get_vehicle_suspension_entry
	.type get_vehicle_suspension_entry,@function
get_vehicle_suspension_entry:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov r14, qword ptr [rip + scaled_suspension_data]
	mov ebx, esi
	test r14, r14
	je .Le79aa
	mov rdi, qword ptr [rdi]
	push 20
	pop rsi
	call get_entity_extension
	cmp rax, r14
	jne .Le79aa
	mov eax, dword ptr [r14 + 516]
	cmp eax, dword ptr [rip + scaled_suspension_owner]
	jne .Le79aa
	mov r14, qword ptr [r14 + 520]
	jmp .Le79ad
.Le79aa:
	xor r14d, r14d
.Le79ad:
	mov rdi, r14
	call is_valid_pointer
	imul edx, ebx, 144
	xor ecx, ecx
	test eax, eax
	movsxd rax, edx
	lea rax, [r14 + rax + 112]
	cmovne rcx, rax
	mov rax, rcx
	pop rbx
	pop r14
	pop rbp
	ret
	.size get_vehicle_suspension_entry, . - get_vehicle_suspension_entry
.endif

// Unsure: returns one entry of a vehicle's 1328-byte record list.
.ifndef FROM_C_get_vehicle_wheel_entry
	.section .text.get_vehicle_wheel_entry,"ax",@progbits
	.globl get_vehicle_wheel_entry
	.type get_vehicle_wheel_entry,@function
get_vehicle_wheel_entry:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov rdi, qword ptr [rdi]
	mov ebx, esi
	push 39
	pop rsi
	call get_entity_extension
	mov rdi, rax
	mov r14, rax
	call is_valid_pointer
	test eax, eax
	je .Le7a10
	cmp ebx, dword ptr [r14 + 708]
	jge .Le7a10
	imul eax, ebx, 1328
	cdqe
	add rax, qword ptr [r14 + 712]
	jmp .Le7a12
.Le7a10:
	xor eax, eax
.Le7a12:
	pop rbx
	pop r14
	pop rbp
	ret
	.size get_vehicle_wheel_entry, . - get_vehicle_wheel_entry
.endif

// Scales one value in all game records that match this vehicle model.
.ifndef FROM_C_scale_matching_vehicle_values
	.section .text.scale_matching_vehicle_values,"ax",@progbits
	.globl scale_matching_vehicle_values
	.type scale_matching_vehicle_values,@function
scale_matching_vehicle_values:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov qword ptr [rbp - 56], rdi
	mov edi, GAME_EB7DFA0
	vmovss dword ptr [rbp - 48], xmm1
	vmovss dword ptr [rbp - 44], xmm0
	call read_game_global_pointer
	mov edi, GAME_EB7DFB8
	mov rbx, rax
	call read_game_global_pointer
	mov rdi, rbx
	mov r15, rax
	mov qword ptr [rbp - 64], rbx
	call is_valid_pointer
	test eax, eax
	je .Le7b1a
	mov r12, r15
	lea r13, [rip + vehicles_data_2daea0]
	xor ebx, ebx
	mov r14d, 4256
	add r12, 860
.Le7a7d:
	mov rdi, r15
	call is_valid_pointer
	test eax, eax
	je .Le7b1a
	cmp rbx, 512
	jae .Le7b1a
	mov rcx, qword ptr [rbp - 64]
	mov rax, rbx
	shr rax, 3
	movzx eax, byte ptr [rcx + rax + 1088]
	mov ecx, ebx
	and ecx, 7
	bt eax, ecx
	jae .Le7b03
	mov rcx, qword ptr [rbp - 56]
	mov eax, dword ptr [r12 + 160]
	mov rcx, qword ptr [rcx]
	cmp eax, dword ptr [rcx + 160]
	jne .Le7b03
	vmovss xmm0, dword ptr [r12]
	vmovss xmm1, dword ptr [rbp - 48]
	vucomiss xmm0, dword ptr [r13]
	vmulss xmm0, xmm1, xmm0
	jne .Le7af5
	jp .Le7af5
	vucomiss xmm1, dword ptr [rbp - 44]
	jne .Le7af0
	jnp .Le7b08
.Le7af0:
	vdivss xmm0, xmm0, dword ptr [rbp - 44]
.Le7af5:
	vmovss dword ptr [r13], xmm0
	vmovss dword ptr [r12], xmm0
	jmp .Le7b08
.Le7b03:
	and dword ptr [r13], 0
.Le7b08:
	inc rbx
	add r13, 4
	add r12, r14
	add r15, r14
	jmp .Le7a7d
.Le7b1a:
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size scale_matching_vehicle_values, . - scale_matching_vehicle_values
.endif

// Scales lights, effects and similar data of a resized vehicle.
.ifndef FROM_C_scale_vehicle_attached_systems
	.section .text.scale_vehicle_attached_systems,"ax",@progbits
	.globl scale_vehicle_attached_systems
	.type scale_vehicle_attached_systems,@function
scale_vehicle_attached_systems:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 168
	mov r14, rdi
	mov edi, dword ptr [rdi + 40]
	mov eax, GAME_CODE_1215F20
	vmovss dword ptr [rbp - 52], xmm0
	call rax
	mov rdi, rax
	mov r15, rax
	call is_valid_pointer
	test eax, eax
	je .Le7b67
	mov rbx, qword ptr [r15 + 160]
	jmp .Le7b69
.Le7b67:
	xor ebx, ebx
.Le7b69:
	mov rdi, qword ptr [r14]
	push 48
	pop rsi
	call get_entity_extension
	vmovss xmm0, dword ptr [rip + applied_system_scale]
	vxorps xmm1, xmm1, xmm1
	mov qword ptr [rbp - 80], rax
	vucomiss xmm0, xmm1
	jne .Le7b8c
	jnp .Le7bb0
.Le7b8c:
	vmovss xmm0, dword ptr [rbp - 52]
	vucomiss xmm0, dword ptr [rip + int_23fd10]
	jne .Le84ba
	jp .Le84ba
.Le7ba5:
	push 1
	pop rsi
	mov rdi, r14
	call restore_all_scaled_values
.Le7bb0:
	vmovss xmm0, dword ptr [rbp - 52]
	vucomiss xmm0, dword ptr [rip + int_23fd10]
	jne .Le7bd3
	jp .Le7bd3
.Le7bc1:
	add rsp, 168
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.Le7bd3:
	mov rdi, rbx
	call is_valid_pointer
	test eax, eax
	je .Le7bc1
	test byte ptr [rbx], 1
	je .Le7bc1
	vmovss xmm0, dword ptr [rip + applied_system_scale]
	xor eax, eax
	cmp dword ptr [r14 + 58416], 3
	mov qword ptr [rbp - 136], rbx
	lea rbx, [rip + scaled_system_originals]
	mov qword ptr [rbp - 96], r14
	mov qword ptr [rbp - 152], r15
	sete al
	xor r12d, r12d
	mov dword ptr [rip + vehicles_int_2db74c], eax
	mov rax, qword ptr [rbp - 80]
	vmovss dword ptr [rbp - 100], xmm0
	vmovss xmm0, dword ptr [rip + int_23fd10]
	vdivss xmm0, xmm0, dword ptr [rbp - 52]
	lea rcx, [rax + 368]
	mov qword ptr [rbp - 192], rcx
	lea rcx, [rax + 672]
	mov qword ptr [rbp - 184], rcx
	lea rcx, [rax + 416]
	mov qword ptr [rbp - 176], rcx
	lea rcx, [rax + 1312]
	add rax, 1328
	mov qword ptr [rbp - 160], rax
	lea rax, [rip + vehicles_data_266824]
	mov qword ptr [rbp - 168], rcx
	mov qword ptr [rbp - 144], rax
	vmovss dword ptr [rbp - 84], xmm0
.Le7c89:
	cmp r12, 10
	je .Le84d8
	mov rcx, qword ptr [rbp - 80]
	mov rdi, r14
	mov esi, r12d
	mov rdx, r15
	call find_scaled_system_object
	mov rdx, qword ptr [rbx + 8*r12]
	test rdx, rdx
	je .Le7ce8
	cmp rax, rdx
	je .Le7ce8
	xor rdx, qword ptr [rbp - 136]
	mov rcx, r12
	xor esi, esi
	mov edi, r12d
	xor rcx, 1
	or rdx, rcx
	sete sil
	call release_scaled_system_values
	mov rcx, qword ptr [rbp - 80]
	mov rdi, r14
	mov esi, r12d
	mov rdx, r15
	call find_scaled_system_object
	mov rdx, qword ptr [rbx + 8*r12]
.Le7ce8:
	mov qword ptr [rbp - 48], rax
	test rdx, rdx
	je .Le7d13
.Le7cf1:
	add qword ptr [rbp - 144], 12
	mov r14, qword ptr [rbp - 96]
	mov r15, qword ptr [rbp - 152]
	inc r12
	lea rbx, [rip + scaled_system_originals]
	jmp .Le7c89
.Le7d13:
	mov rdi, qword ptr [rbp - 48]
	call is_valid_pointer
	test eax, eax
	je .Le7cf1
	mov r14d, dword ptr [rip + saved_float_value_count]
	cmp r12, 1
	jne .Le7dc5
	cmp qword ptr [rip + scaled_system_originals], 0
	je .Le7cf1
	mov rdi, qword ptr [rbp - 48]
	mov eax, GAME_CODE_655E7C0
	call rax
	lea rbx, [rax - 48]
	mov r13, rax
	mov rdi, rbx
	call is_valid_pointer
	test eax, eax
	je .Le7cf1
	mov rax, qword ptr [rbp - 48]
	mov rdi, qword ptr [rax + 192]
	call is_valid_pointer
	test eax, eax
	je .Le7cf1
	mov rax, qword ptr [rbp - 48]
	mov rdi, qword ptr [rax + 208]
	call is_valid_pointer
	test eax, eax
	je .Le7cf1
	xor r15d, r15d
.Le7d88:
	cmp r15, 16
	je .Le81d6
	movzx eax, word ptr [r13 + 4*r15 - 40]
	mov dword ptr [rbp + r15 - 128], eax
	cmp eax, 8192
	ja .Le7cf1
	test ax, ax
	je .Le7dbf
	mov rdi, qword ptr [r13 + 4*r15 - 48]
	call is_valid_pointer
	test eax, eax
	je .Le7cf1
.Le7dbf:
	add r15, 4
	jmp .Le7d88
.Le7dc5:
	lea eax, [r12 - 2]
	cmp eax, 2
	jb .Le7de2
	cmp r12d, 7
	je .Le7f20
	test r12d, r12d
	jne .Le803b
.Le7de2:
	imul rdx, r12, 24
	lea rcx, [rip + vehicles_pointer_222800]
	mov rax, qword ptr [rbp - 96]
	mov esi, dword ptr [rdx + rcx + 12]
	mov r15, qword ptr [rax]
	mov r13, qword ptr [rdx + rcx]
	mov qword ptr [rbp - 208], rdx
	mov dword ptr [rbp - 48], esi
	mov esi, dword ptr [rdx + rcx + 16]
	mov rdi, r15
	mov qword ptr [rbp - 64], rsi
	call find_entity_component_by_type
	mov qword ptr [rbp - 72], r15
	test rax, rax
	je .Le7e82
	mov edi, dword ptr [r15 + 156]
	mov rbx, rax
	mov eax, GAME_CODE_A5A6C0
	call rax
	mov rdi, r15
	mov rsi, rbx
	mov qword ptr [rbp - 200], rax
	call has_entity_component
	test eax, eax
	je .Le7e84
	mov rbx, qword ptr [rbp - 200]
	mov rdi, rbx
	call is_valid_pointer
	test eax, eax
	je .Le7e82
	mov r15, qword ptr [rbx + 88]
	mov rdi, r15
	call is_valid_pointer
	test eax, eax
	je .Le7e82
	mov edi, dword ptr [rbp - 48]
	add rbx, 16
	mov rsi, r15
	mov eax, GAME_CODE_281CEA0
	mov rdx, rbx
	call rax
	mov rbx, rax
	jmp .Le7e84
.Le7e82:
	xor ebx, ebx
.Le7e84:
	mov rdi, rbx
	mov qword ptr [rbp - 48], rbx
	call is_valid_pointer
	test eax, eax
	je .Le7cf1
	mov rax, qword ptr [rbp - 48]
	mov rcx, qword ptr [rbp - 64]
	cmp qword ptr [rax], rcx
	jne .Le7cf1
	mov rdi, qword ptr [rbp - 72]
	mov rsi, qword ptr [rbp - 48]
	call has_entity_component
	test eax, eax
	jne .Le7cf1
	mov rcx, qword ptr [rbp - 208]
	lea rax, [rip + vehicles_pointer_222800]
	xor r15d, r15d
	add rcx, rax
	mov eax, dword ptr [rcx + 8]
	mov ecx, eax
	sar ecx, 31
	andn ebx, ecx, eax
.Le7edf:
	cmp ebx, r15d
	je .Le812c
	movzx ecx, byte ptr [r13 + 4*r15 + 3]
	vxorps xmm0, xmm0, xmm0
	cmp ecx, 8
	jne .Le7f03
	mov rax, qword ptr [rbp - 48]
	vmovss xmm0, dword ptr [rax + 284]
.Le7f03:
	movzx esi, word ptr [r13 + 4*r15]
	add rsi, qword ptr [rbp - 48]
	movzx edx, byte ptr [r13 + 4*r15 + 2]
	mov edi, r12d
	call save_original_float_values
	inc r15
	jmp .Le7edf
.Le7f20:
	mov rax, qword ptr [rbp - 96]
	mov rdi, qword ptr [rbp - 192]
	mov qword ptr [rbp - 64], r14
	mov rsi, qword ptr [rax]
	mov eax, GAME_CODE_804D030
	call rax
	push 6
	pop r15
	mov r13, qword ptr [rbp - 184]
.Le7f44:
	sub r15, 1
	jb .Le7f7e
	lea rsi, [r13 - 16]
	vxorps xmm0, xmm0, xmm0
	push 7
	pop r14
	mov edi, r14d
	push 3
	pop rbx
	mov edx, ebx
	xor ecx, ecx
	call save_original_float_values
	vxorps xmm0, xmm0, xmm0
	mov edi, r14d
	mov rsi, r13
	mov edx, ebx
	xor ecx, ecx
	call save_original_float_values
	add r13, 112
	jmp .Le7f44
.Le7f7e:
	mov r13, qword ptr [rbp - 176]
	xor r15d, r15d
.Le7f88:
	mov rax, qword ptr [rbp - 80]
	mov eax, dword ptr [rax + 576]
	cmp r15, rax
	jae .Le7fba
	cmp r15, 10
	jae .Le7fba
	vxorps xmm0, xmm0, xmm0
	push 7
	pop rdi
	mov rsi, r13
	push 3
	pop rdx
	xor ecx, ecx
	call save_original_float_values
	inc r15
	add r13, 16
	jmp .Le7f88
.Le7fba:
	vxorps xmm0, xmm0, xmm0
	push 7
	pop r14
	mov rsi, qword ptr [rbp - 168]
	mov edi, r14d
	push 3
	pop rbx
	mov edx, ebx
	xor ecx, ecx
	call save_original_float_values
	mov rsi, qword ptr [rbp - 160]
	vxorps xmm0, xmm0, xmm0
	mov edi, r14d
	mov edx, ebx
	xor ecx, ecx
	call save_original_float_values
	mov r14, qword ptr [rbp - 64]
.Le7ff3:
	mov r15, qword ptr [rbp - 48]
	lea rbx, [rip + scaled_system_originals]
.Le7ffe:
	mov qword ptr [rbx + 8*r12], r15
	imul rax, r14, 24
	mov r15d, dword ptr [rip + saved_float_value_count]
	lea rbx, [rax + rbx + 176]
.Le8015:
	cmp r14, r15
	jae .Le7cf1
	vmovss xmm0, dword ptr [rbp - 52]
	mov edi, r14d
	call compute_value_for_scale
	mov rax, qword ptr [rbx]
	inc r14
	add rbx, 24
	vmovss dword ptr [rax], xmm0
	jmp .Le8015
.Le803b:
	cmp r12, 7
	jbe .Le8099
	mov rax, qword ptr [rbp - 48]
	mov rbx, r12
	xor r15d, r15d
	shl rbx, 4
	lea r13, [rax + 32]
.Le8053:
	mov rax, qword ptr [rbp - 152]
	cmp r15d, dword ptr [rax + rbx - 36]
	jae .Le7ff3
	cmp r15d, 31
	ja .Le7ff3
	lea rsi, [r13 - 16]
	vxorps xmm0, xmm0, xmm0
	mov edi, r12d
	push 3
	pop rdx
	xor ecx, ecx
	call save_original_float_values
	vxorps xmm0, xmm0, xmm0
	mov edi, r12d
	mov rsi, r13
	push 1
	pop rdx
	xor ecx, ecx
	call save_original_float_values
	inc r15d
	add r13, 48
	jmp .Le8053
.Le8099:
	imul rax, r12, 12
	lea rcx, [rip + vehicles_data_266850]
	mov r15, qword ptr [rbp - 48]
	xor r13d, r13d
	lea rdx, [rcx + rax]
	movzx eax, word ptr [rax + rcx - 48]
	mov qword ptr [rbp - 72], rdx
	mov qword ptr [rbp - 64], rax
.Le80bc:
	mov rax, qword ptr [rbp - 80]
	mov rcx, qword ptr [rbp - 64]
	cmp r13d, dword ptr [rax + rcx]
	jae .Le7ff3
	cmp r13d, 15
	ja .Le7ff3
	mov rbx, qword ptr [rbp - 144]
.Le80df:
	movzx esi, word ptr [rbx]
	test rsi, rsi
	je .Le8101
	add rsi, r15
	vxorps xmm0, xmm0, xmm0
	mov edi, r12d
	push 3
	pop rdx
	xor ecx, ecx
	call save_original_float_values
	add rbx, 2
	jmp .Le80df
.Le8101:
	cmp r12, 6
	jne .Le811c
	lea rsi, [r15 + 72]
	vxorps xmm0, xmm0, xmm0
	push 6
	pop rdi
	push 1
	pop rdx
	xor ecx, ecx
	call save_original_float_values
.Le811c:
	mov rax, qword ptr [rbp - 72]
	inc r13d
	movzx eax, word ptr [rax - 46]
	add r15, rax
	jmp .Le80bc
.Le812c:
	test r12, r12
	jne .Le7ff3
	mov rbx, qword ptr [rbp - 48]
	cmp byte ptr [rbx + 212], 1
	jne .Le815a
	lea rsi, [rbx + 204]
	vxorps xmm0, xmm0, xmm0
	xor edi, edi
	push 2
	pop rdx
	push 7
	pop rcx
	call save_original_float_values
.Le815a:
	mov r13, qword ptr [rbx + 440]
	xor ebx, ebx
.Le8163:
	mov rdi, r13
	call is_valid_pointer
	test eax, eax
	je .Le7ff3
	mov rax, qword ptr [rbp - 48]
	movzx eax, word ptr [rax + 448]
	cmp ebx, eax
	jae .Le7ff3
	cmp ebx, 15
	ja .Le7ff3
	xor r15d, r15d
.Le8192:
	cmp r15, 17
	jae .Le81cb
	cmp r15, 4
	je .Le81c5
	vmovss xmm0, dword ptr [r13 + r15]
	vxorps xmm1, xmm1, xmm1
	vucomiss xmm0, xmm1
	jb .Le81c5
	lea rsi, [r13 + r15]
	vxorps xmm0, xmm0, xmm0
	xor edi, edi
	push 1
	pop rdx
	push 6
	pop rcx
	call save_original_float_values
.Le81c5:
	add r15, 4
	jmp .Le8192
.Le81cb:
	inc ebx
	add r13, 256
	jmp .Le8163
.Le81d6:
	cmp dword ptr [rbp - 128], 0
	je .Le7cf1
	cmp dword ptr [rbp - 124], 0
	je .Le7cf1
	mov qword ptr [rbp - 72], rbx
	xor ebx, ebx
	lea r15, [rip + deferred_release_blocks]
.Le81f7:
	cmp rbx, 64
	je .Le8218
	mov rdi, qword ptr [rbx + r15]
	test rdi, rdi
	je .Le8212
	mov eax, GAME_CODE_7A4CA0
	call rax
	and qword ptr [rbx + r15], 0
.Le8212:
	add rbx, 8
	jmp .Le81f7
.Le8218:
	xor r13d, r13d
	lea rdx, [rip + vehicles_data_2451a0]
	xor r15d, r15d
.Le8225:
	mov rcx, qword ptr [rbp - 72]
	cmp r15, 16
	je .Le828d
	mov rax, qword ptr [rcx + 4*r15]
	mov edi, dword ptr [rbp + r15 - 128]
	lea rbx, [rip + scaled_system_originals]
	mov qword ptr [rbx + 2*r15 + 80], rax
	mov dword ptr [r15 + rbx + 144], edi
	and qword ptr [rbx + 2*r15 + 112], 0
	test edi, edi
	je .Le8280
	imul edi, dword ptr [rdx]
	push 16
	pop rsi
	mov eax, GAME_CODE_9D0100
	mov qword ptr [rbp - 64], rdx
	call rax
	mov rdi, rax
	mov qword ptr [rbx + 2*r15 + 112], rax
	call is_valid_pointer
	mov rdx, qword ptr [rbp - 64]
	test eax, eax
	je .Le835c
.Le8280:
	inc r13d
	add r15, 4
	add rdx, 8
	jmp .Le8225
.Le828d:
	mov r13, qword ptr [rbp - 48]
	xor eax, eax
	lea rbx, [rip + scaled_system_originals]
	lea r15, [r13 + 224]
	mov qword ptr [rip + scaled_system_object], r13
	cmp rcx, r15
	setne al
	mov dword ptr [rip + is_system_array_redirected], eax
	jne .Le83f8
	mov rax, qword ptr [rbp - 96]
	vmovss xmm0, dword ptr [r13 + 180]
	vsubss xmm0, xmm0, dword ptr [r13 + 164]
	mov rax, qword ptr [rax]
	mov rax, qword ptr [rax + 32]
	vmovss xmm1, dword ptr [rax + 68]
	vsubss xmm1, xmm1, dword ptr [rax + 52]
	vsubss xmm2, xmm0, xmm1
	vfnmadd132ss xmm1, xmm0, dword ptr [rbp - 52]
	vmulss xmm0, xmm2, xmm2
	vmulss xmm1, xmm1, xmm1
	vucomiss xmm1, xmm0
	jae .Le83f8
	mov qword ptr [rbp - 64], r15
	xor r15d, r15d
.Le8304:
	cmp r15, 4
	je .Le8399
	mov r13d, dword ptr [rbp + 4*r15 - 128]
	xor ebx, ebx
.Le8315:
	cmp r13d, ebx
	je .Le834c
	lea rax, [rip + vehicles_data_2451a0]
	vmovss xmm0, dword ptr [rbp - 84]
	mov edx, dword ptr [rax + 8*r15]
	mov ecx, dword ptr [rax + 8*r15 + 4]
	lea rax, [rip + scaled_system_originals]
	mov edi, edx
	imul edi, ebx
	add rdi, qword ptr [rax + 8*r15 + 80]
	mov rsi, rdi
	call copy_and_scale_values
	inc ebx
	jmp .Le8315
.Le834c:
	mov r13, qword ptr [rbp - 48]
	inc r15
	lea rbx, [rip + scaled_system_originals]
	jmp .Le8304
.Le835c:
	and qword ptr [rbx + 2*r15 + 112], 0
.Le8362:
	test r13d, r13d
	js .Le7cf1
	mov ebx, r13d
	lea r14, [rip + scaled_system_originals]
	mov rdi, qword ptr [r14 + 8*rbx + 112]
	call queue_block_for_release
	and qword ptr [r14 + 8*rbx + 80], 0
	and qword ptr [r14 + 8*rbx + 112], 0
	and dword ptr [r14 + 4*rbx + 144], 0
	dec r13d
	jmp .Le8362
.Le8399:
	push 44
	pop rax
	mov r15, qword ptr [rbp - 64]
.Le83a0:
	cmp rax, 47
	je .Le83d4
	vmovss xmm0, dword ptr [r13 + 4*rax - 16]
	vmovss xmm2, dword ptr [rbp - 52]
	vmovss xmm1, dword ptr [r13 + 4*rax]
	vdivss xmm0, xmm0, xmm2
	vdivss xmm1, xmm1, xmm2
	vmovss dword ptr [r13 + 4*rax - 16], xmm0
	vmovss dword ptr [r13 + 4*rax], xmm1
	inc rax
	jmp .Le83a0
.Le83d4:
	vmovss xmm0, dword ptr [r13 + 360]
	mov rdi, r13
	vdivss xmm0, xmm0, dword ptr [rbp - 52]
	vmovss dword ptr [r13 + 360], xmm0
	vmovss xmm0, dword ptr [rbp - 84]
	call scale_curve_values
.Le83f8:
	vmovss xmm0, dword ptr [rbp - 52]
	call scale_copied_arrays
	vmovss xmm0, dword ptr [rbp - 52]
	mov rdi, r13
	call scale_curve_values
	mov rdi, r13
	lea rsi, [rip + vehicles_data_2db6f0]
	lea rdx, [rip + scaled_system_array_copy]
	call redirect_array_pointers
	push 48
	pop rax
	push 3
	pop rcx
.Le842b:
	test ecx, ecx
	js .Le8459
	mov edx, ecx
	mov edi, eax
	dec ecx
	add eax, -16
	mov rsi, qword ptr [rbx + 8*rdx + 112]
	mov qword ptr [r15 + rdi], rsi
	lock
	or dword ptr [rsp - 64], 0
	mov edx, dword ptr [rbp + 4*rdx - 128]
	mov esi, edx
	shl esi, 16
	or esi, edx
	mov dword ptr [r15 + rdi + 8], esi
	jmp .Le842b
.Le8459:
	lea rsi, [r13 + 160]
	vxorps xmm0, xmm0, xmm0
	push 1
	pop r13
	mov edi, r13d
	push 3
	pop r15
	mov edx, r15d
	xor ecx, ecx
	call save_original_float_values
	mov rax, qword ptr [rbp - 48]
	vxorps xmm0, xmm0, xmm0
	mov edi, r13d
	mov edx, r15d
	xor ecx, ecx
	lea rsi, [rax + 176]
	call save_original_float_values
	mov rax, qword ptr [rbp - 48]
	mov r15, qword ptr [rbp - 48]
	vxorps xmm0, xmm0, xmm0
	mov edi, r13d
	mov edx, r13d
	xor ecx, ecx
	lea rsi, [rax + 360]
	call save_original_float_values
	jmp .Le7ffe
.Le84ba:
	mov rdi, rbx
	call is_valid_pointer
	test eax, eax
	je .Le7ba5
	test byte ptr [rbx], 1
	je .Le7ba5
	jmp .Le7bb0
.Le84d8:
	vmovss xmm2, dword ptr [rbp - 100]
	vxorps xmm1, xmm1, xmm1
	vcmpneqss xmm0, xmm2, dword ptr [rbp - 52]
	vcmpneqss xmm1, xmm2, xmm1
	vandps xmm0, xmm1, xmm0
	vmovd r14d, xmm0
	test r14b, 1
	je .Le8528
	cmp qword ptr [rip + scaled_system_object], 0
	je .Le8528
	vmovss xmm0, dword ptr [rbp - 52]
	call scale_copied_arrays
	vmovss xmm0, dword ptr [rbp - 52]
	mov rdi, qword ptr [rbp - 136]
	vdivss xmm0, xmm0, dword ptr [rip + applied_system_scale]
	call scale_curve_values
.Le8528:
	mov r15d, dword ptr [rip + saved_float_value_count]
	lea r12, [rip + vehicles_data_2db758]
	xor ebx, ebx
.Le8538:
	cmp r15, rbx
	je .Le8573
	mov r13, qword ptr [r12 - 8]
	test r14b, 1
	jne .Le8558
	vmovss xmm0, dword ptr [r13]
	vucomiss xmm0, dword ptr [r12]
	jne .Le856a
	jp .Le856a
.Le8558:
	vmovss xmm0, dword ptr [rbp - 52]
	mov edi, ebx
	call compute_value_for_scale
	vmovss dword ptr [r13], xmm0
.Le856a:
	inc rbx
	add r12, 24
	jmp .Le8538
.Le8573:
	vmovss xmm0, dword ptr [rbp - 52]
	vmovss dword ptr [rip + applied_system_scale], xmm0
	jmp .Le7bc1
	.size scale_vehicle_attached_systems, . - scale_vehicle_attached_systems
.endif

// Restores every value the size change saved and clears the table.
.ifndef FROM_C_restore_all_scaled_values
	.section .text.restore_all_scaled_values,"ax",@progbits
	.globl restore_all_scaled_values
	.type restore_all_scaled_values,@function
restore_all_scaled_values:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov ebx, esi
	mov qword ptr [rbp - 48], rdi
	test esi, esi
	je .Le85bd
	mov r14, rdi
	mov edi, dword ptr [rdi + 40]
	mov eax, GAME_CODE_1215F20
	call rax
	mov rdi, qword ptr [r14]
	mov r15, rax
	push 48
	pop rsi
	call get_entity_extension
	mov r12, rax
	jmp .Le85c3
.Le85bd:
	xor r15d, r15d
	xor r12d, r12d
.Le85c3:
	lea r14, [rip + scaled_system_originals]
	xor r13d, r13d
.Le85cd:
	cmp r13, 10
	je .Le860f
	cmp qword ptr [r14], 0
	je .Le8606
	test ebx, ebx
	je .Le85fc
	mov rdi, qword ptr [rbp - 48]
	mov esi, r13d
	mov rdx, r15
	mov rcx, r12
	call find_scaled_system_object
	xor esi, esi
	cmp rax, qword ptr [r14]
	sete sil
	add esi, esi
	jmp .Le85fe
.Le85fc:
	xor esi, esi
.Le85fe:
	mov edi, r13d
	call release_scaled_system_values
.Le8606:
	inc r13
	add r14, 8
	jmp .Le85cd
.Le860f:
	lea rdi, [rip + scaled_system_originals]
	mov ecx, 12464
	xor eax, eax
	rep stosb byte ptr es:[rdi], al
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size restore_all_scaled_values, . - restore_all_scaled_values
.endif

// Returns the object behind one of the ten scaled systems.
.ifndef FROM_C_find_scaled_system_object
	.section .text.find_scaled_system_object,"ax",@progbits
	.globl find_scaled_system_object
	.type find_scaled_system_object,@function
find_scaled_system_object:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov r15, rdi
	mov rdi, rdx
	mov r14, rcx
	mov r12, rdx
	mov r13d, esi
	call is_valid_pointer
	test eax, eax
	je .Le865e
	mov rbx, qword ptr [r12 + 160]
	jmp .Le8660
.Le865e:
	xor ebx, ebx
.Le8660:
	cmp r13d, 7
	ja .Le86f7
	mov r12d, r13d
	lea rax, [rip + jpt_E867B]
	movsxd rcx, dword ptr [rax + 4*r12]
	add rcx, rax
	jmp rcx
	mov rdi, r14
	call is_valid_pointer
	test eax, eax
	je .Le870d
	shl r12, 4
	mov rbx, qword ptr [r14 + r12 + 2440]
	jmp .Le870f
	mov rdi, qword ptr [r15]
	mov esi, GAME_A6B2B70
	jmp .Le86bc
	mov rbx, r14
	jmp .Le870f
	mov rdi, qword ptr [r15]
	mov esi, GAME_A6B2BF0
	jmp .Le86bc
	mov rdi, qword ptr [r15]
	mov esi, GAME_A6B2B30
.Le86bc:
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp find_entity_component_by_type
	mov rdi, rbx
	call is_valid_pointer
	test eax, eax
	je .Le870f
	cmp qword ptr [rip + scaled_system_object], 0
	je .Le870f
	mov rax, qword ptr [rbx + 224]
	cmp rax, qword ptr [rip + scaled_system_array_copy]
	jne .Le870d
	jmp .Le870f
.Le86f7:
	test eax, eax
	je .Le870d
	shl r13d, 4
	add r13d, -128
	movsxd rax, r13d
	mov rbx, qword ptr [r12 + rax + 96]
	jmp .Le870f
.Le870d:
	xor ebx, ebx
.Le870f:
	mov rax, rbx
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size find_scaled_system_object, . - find_scaled_system_object
.endif

// Restores or forgets the saved values of one system.
.ifndef FROM_C_release_scaled_system_values
	.section .text.release_scaled_system_values,"ax",@progbits
	.globl release_scaled_system_values
	.type release_scaled_system_values,@function
release_scaled_system_values:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov edx, dword ptr [rip + saved_float_value_count]
	mov r14d, edi
	xor r15d, r15d
	lea rbx, [rip + vehicles_data_2db750]
	lea r13, [rip + scaled_system_originals]
	xor r12d, r12d
	mov dword ptr [rbp - 44], edi
	mov dword ptr [rbp - 48], esi
.Le8755:
	cmp rdx, r15
	je .Le87ef
	movzx eax, byte ptr [rbx + 16]
	cmp r14d, eax
	jne .Le8775
	test esi, esi
	je .Le87e3
	cmp esi, 2
	jne .Le879b
	mov r14, qword ptr [rbx]
	jmp .Le87ce
.Le8775:
	mov eax, r12d
	mov rcx, qword ptr [rbx + 16]
	inc r12d
	imul rax, rax, 24
	mov qword ptr [rax + r13 + 192], rcx
	vmovups xmm0, xmmword ptr [rbx]
	vmovups xmmword ptr [rax + r13 + 176], xmm0
	jmp .Le87e3
.Le879b:
	mov r14, qword ptr [rbx]
	mov edi, r15d
	mov r13, rdx
	vmovss xmm0, dword ptr [r14]
	vmovss dword ptr [rbp - 52], xmm0
	vmovss xmm0, dword ptr [rip + applied_system_scale]
	call compute_value_for_scale
	vmovss xmm1, dword ptr [rbp - 52]
	mov esi, dword ptr [rbp - 48]
	mov rdx, r13
	vucomiss xmm1, xmm0
	jne .Le87d8
	jp .Le87d8
.Le87ce:
	vmovss xmm0, dword ptr [rbx + 8]
	vmovss dword ptr [r14], xmm0
.Le87d8:
	mov r14d, dword ptr [rbp - 44]
	lea r13, [rip + scaled_system_originals]
.Le87e3:
	inc r15
	add rbx, 24
	jmp .Le8755
.Le87ef:
	mov dword ptr [rip + saved_float_value_count], r12d
	cmp r14d, 1
	mov r15, qword ptr [rip + scaled_system_object]
	sete al
	test r15, r15
	setne cl
	test al, cl
	je .Le88ef
	cmp esi, 2
	jne .Le88a9
	vmovss xmm0, dword ptr [rip + int_23fd10]
	mov rdi, r15
	vdivss xmm0, xmm0, dword ptr [rip + applied_system_scale]
	call scale_curve_values
	lea rsi, [rip + scaled_system_array_copy]
	lea rdx, [rip + vehicles_data_2db6f0]
	mov rdi, r15
	call redirect_array_pointers
	xor ebx, ebx
	lock
	or dword ptr [rsp - 64], 0
.Le8851:
	cmp rbx, 8
	je .Le88c9
	xor eax, eax
	cmp dword ptr [rip + is_system_array_redirected], 0
	jne .Le8871
	mov ecx, dword ptr [r13 + 2*rbx + 144]
	mov eax, ecx
	shl eax, 16
	or eax, ecx
.Le8871:
	mov dword ptr [r15 + 8*rbx + 232], eax
	lock
	or dword ptr [rsp - 64], 0
	cmp dword ptr [rip + is_system_array_redirected], 0
	je .Le888c
	xor eax, eax
	jmp .Le8891
.Le888c:
	mov rax, qword ptr [r13 + 4*rbx + 80]
.Le8891:
	mov qword ptr [r15 + 8*rbx + 224], rax
	mov rdi, qword ptr [r13 + 4*rbx + 112]
	call queue_block_for_release
	add rbx, 2
	jmp .Le8851
.Le88a9:
	xor ebx, ebx
.Le88ab:
	cmp dword ptr [rip + is_system_array_redirected], 0
	jne .Le88c9
	cmp rbx, 3
	ja .Le88c9
	mov rdi, qword ptr [r13 + 8*rbx + 80]
	call queue_block_for_release
	inc rbx
	jmp .Le88ab
.Le88c9:
	push -8
	pop rax
.Le88cc:
	test rax, rax
	je .Le88ef
	and qword ptr [r13 + 4*rax + 144], 0
	and qword ptr [r13 + 4*rax + 112], 0
	and dword ptr [r13 + 2*rax + 160], 0
	add rax, 2
	jmp .Le88cc
.Le88ef:
	movsxd rax, r14d
	and qword ptr [r13 + 8*rax], 0
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size release_scaled_system_values, . - release_scaled_system_values
.endif

// Applies the size factor to the copied data arrays.
.ifndef FROM_C_scale_copied_arrays
	.section .text.scale_copied_arrays,"ax",@progbits
	.globl scale_copied_arrays
	.type scale_copied_arrays,@function
scale_copied_arrays:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 16
	xor ebx, ebx
	lea r14, [rip + scaled_system_originals]
	lea r15, [rip + vehicles_data_2451a0]
	vmovss dword ptr [rbp - 36], xmm0
.Le892b:
	cmp rbx, 4
	je .Le896e
	xor r12d, r12d
.Le8934:
	cmp r12d, dword ptr [r14 + 4*rbx + 144]
	jae .Le8969
	mov edx, dword ptr [r15 + 8*rbx]
	mov rdi, qword ptr [r14 + 8*rbx + 80]
	vmovss xmm0, dword ptr [rbp - 36]
	mov ecx, dword ptr [r15 + 8*rbx + 4]
	mov esi, edx
	imul esi, r12d
	add rdi, rsi
	add rsi, qword ptr [r14 + 8*rbx + 112]
	call copy_and_scale_values
	inc r12d
	jmp .Le8934
.Le8969:
	inc rbx
	jmp .Le892b
.Le896e:
	add rsp, 16
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size scale_copied_arrays, . - scale_copied_arrays
.endif

// Multiplies the values of a list of keyed points.
.ifndef FROM_C_scale_curve_values
	.section .text.scale_curve_values,"ax",@progbits
	.globl scale_curve_values
	.type scale_curve_values,@function
scale_curve_values:
	movzx ecx, word ptr [rdi + 216]
	mov rax, qword ptr [rdi + 208]
	xor edx, edx
	imul rcx, rcx, 24
.Le898f:
	cmp rcx, rdx
	je .Le89a6
	vmulss xmm1, xmm0, dword ptr [rax + rdx + 8]
	vmovss dword ptr [rax + rdx + 8], xmm1
	add rdx, 24
	jmp .Le898f
.Le89a6:
	ret
	.size scale_curve_values, . - scale_curve_values
.endif

// Computes a new value by the rule of its field type.
.ifndef FROM_C_compute_value_for_scale
	.section .text.compute_value_for_scale,"ax",@progbits
	.globl compute_value_for_scale
	.type compute_value_for_scale,@function
compute_value_for_scale:
	mov eax, edi
	lea rdx, [rip + scaled_system_originals]
	imul rcx, rax, 24
	cmp dword ptr [rip + vehicles_int_2db74c], 0
	movzx eax, byte ptr [rcx + rdx + 193]
	je .Le89cf
	vmovss xmm3, dword ptr [rip + int_23fd10]
	jmp .Le89d3
.Le89cf:
	vsqrtss xmm3, xmm0, xmm0
.Le89d3:
	vbroadcastss xmm5, dword ptr [rip + int_23fd10]
	vmulss xmm4, xmm0, xmm3
	vmovss dword ptr [rsp - 40], xmm0
	vmovss xmm1, dword ptr [rcx + rdx + 184]
	vmovss xmm2, dword ptr [rcx + rdx + 188]
	vmovss dword ptr [rsp - 36], xmm4
	vmulss xmm4, xmm0, xmm0
	vmovss dword ptr [rsp - 32], xmm3
	vmulss xmm4, xmm0, xmm4
	vinsertps xmm6, xmm5, xmm0, 48
	vinsertps xmm7, xmm5, xmm3, 48
	vmulps xmm6, xmm6, xmm6
	vmulps xmm6, xmm6, xmm7
	vdivps xmm5, xmm5, xmm6
	vinsertps xmm6, xmm0, xmm3, 32
	vshufps xmm3, xmm6, xmm3, 34
	vinsertps xmm3, xmm3, xmm4, 32
	vdivps xmm3, xmm5, xmm3
	vmovups xmmword ptr [rsp - 28], xmm3
	vextractps dword ptr [rsp - 12], xmm5, 3
	cmp rax, 8
	jne .Le8a72
	vmovss xmm3, dword ptr [rip + int_23fd10]
	vsubss xmm3, xmm3, xmm0
	vmulss xmm2, xmm2, xmm3
	vfmsub231ss xmm2, xmm1, xmm0
	vcmpltss xmm0, xmm1, dword ptr [rip + int_24057c]
	vblendvps xmm0, xmm2, xmm1, xmm0
	ret
.Le8a72:
	vmulss xmm0, xmm1, dword ptr [rsp + 4*rax - 40]
	ret
	.size compute_value_for_scale, . - compute_value_for_scale
.endif

// Repoints pointers into an old array to the scaled copy.
.ifndef FROM_C_redirect_array_pointers
	.section .text.redirect_array_pointers,"ax",@progbits
	.globl redirect_array_pointers
	.type redirect_array_pointers,@function
redirect_array_pointers:
	push r15
	push r14
	push r12
	push rbx
	xor eax, eax
	lea rcx, [rip + vehicles_data_240338]
	lea r8, [rip + scaled_system_originals]
	lea r9, [rip + vehicles_data_2451a0]
	lea r10, [rip + vehicles_data_240ae0]
.Le8b0a:
	cmp rax, 2
	je .Le8b54
	movzx ebx, word ptr [rcx + 2*rax]
	mov r11, qword ptr [rdi + rbx]
	movzx ebx, word ptr [rdi + rbx + 8]
.Le8b1d:
	sub ebx, 1
	jb .Le8b4f
	mov r15d, dword ptr [r8 + 4*rax + 144]
	mov r12d, dword ptr [r9 + 8*rax]
	mov r14, qword ptr [r11]
	sub r14, qword ptr [rsi + 8*rax]
	imul r12, r15
	cmp r14, r12
	jae .Le8b45
	add r14, qword ptr [rdx + 8*rax]
	mov qword ptr [r11], r14
.Le8b45:
	movzx r14d, word ptr [r10 + 2*rax]
	add r11, r14
	jmp .Le8b1d
.Le8b4f:
	inc rax
	jmp .Le8b0a
.Le8b54:
	pop rbx
	pop r12
	pop r14
	pop r15
	ret
	.size redirect_array_pointers, . - redirect_array_pointers
.endif

// Puts a memory block into a list of eight to be freed.
.ifndef FROM_C_queue_block_for_release
	.section .text.queue_block_for_release,"ax",@progbits
	.globl queue_block_for_release
	.type queue_block_for_release,@function
queue_block_for_release:
	test rdi, rdi
	je .Le8b83
	xor ecx, ecx
	lea rax, [rip + deferred_release_blocks]
.Le8b6a:
	cmp rcx, 8
	je .Le8b83
	cmp qword ptr [rax + 8*rcx], 0
	lea rdx, [rcx + 1]
	mov rcx, rdx
	jne .Le8b6a
	mov qword ptr [rax + 8*rdx - 8], rdi
.Le8b83:
	ret
	.size queue_block_for_release, . - queue_block_for_release
.endif

// Remembers floats and their field type before they are scaled.
.ifndef FROM_C_save_original_float_values
	.section .text.save_original_float_values,"ax",@progbits
	.globl save_original_float_values
	.type save_original_float_values,@function
save_original_float_values:
	vbroadcastss xmm1, dword ptr [rip + int_240984]
	vmovss xmm2, dword ptr [rip + int_240850]
	mov eax, dword ptr [rip + saved_float_value_count]
	lea r8, [rip + scaled_system_originals]
.Le8ba2:
	sub edx, 1
	jb .Le8bfd
	cmp eax, 511
	ja .Le8bf7
	vmovss xmm3, dword ptr [rsi]
	vandps xmm4, xmm3, xmm1
	vucomiss xmm2, xmm4
	jbe .Le8bf7
	mov r9d, eax
	inc eax
	imul r9, r9, 24
	mov qword ptr [r9 + r8 + 176], rsi
	vmovss dword ptr [r9 + r8 + 184], xmm3
	vmovss dword ptr [r9 + r8 + 188], xmm0
	mov byte ptr [r9 + r8 + 193], cl
	mov dword ptr [rip + saved_float_value_count], eax
	mov byte ptr [r9 + r8 + 192], dil
.Le8bf7:
	add rsi, 4
	jmp .Le8ba2
.Le8bfd:
	ret
	.size save_original_float_values, . - save_original_float_values
.endif

// Copies a record and scales the fields marked in a mask.
.ifndef FROM_C_copy_and_scale_values
	.section .text.copy_and_scale_values,"ax",@progbits
	.globl copy_and_scale_values
	.type copy_and_scale_values,@function
copy_and_scale_values:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	movsxd r15, edx
	mov r14, rsi
	mov rsi, rdi
	vmovss dword ptr [rbp - 28], xmm0
	mov ebx, ecx
	mov rdi, r14
	mov rdx, r15
.if GAME_VERSION == 1002
	.byte 0x67,0xe8,0x6a,0x74,0xf1,0xff
.else
	.byte 0x67,0xe8,0x45,0x72,0xf1,0xff
.endif
	vmovss xmm1, dword ptr [rbp - 28]
	push 4
	pop rcx
	mov eax, r15d
	cdq
	idiv ecx
	mov ecx, eax
	sar ecx, 31
	andn eax, ecx, eax
	xor ecx, ecx
.Le8c3e:
	cmp rax, rcx
	je .Le8c59
	bt ebx, ecx
	jae .Le8c54
	vmulss xmm0, xmm1, dword ptr [r14 + 4*rcx]
	vmovss dword ptr [r14 + 4*rcx], xmm0
.Le8c54:
	inc rcx
	jmp .Le8c3e
.Le8c59:
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size copy_and_scale_values, . - copy_and_scale_values
.endif

// Hook that scales the velocity change for a resized vehicle.
.ifndef FROM_C_hook_scaled_wheel_force
	.section .text.hook_scaled_wheel_force,"ax",@progbits
	.globl hook_scaled_wheel_force
	.type hook_scaled_wheel_force,@function
hook_scaled_wheel_force:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	vmovss dword ptr [rbp - 48], xmm1
	vmovss dword ptr [rbp - 44], xmm0
	mov qword ptr [rbp - 56], rcx
	mov r15, rdx
	mov r12, rsi
	mov r13, rdi
	call get_scale_record_for_object
	mov rbx, rax
	cmp r13, qword ptr [rax + 59104]
	je .Le8da5
.Le8d11:
	xor r14d, r14d
.Le8d14:
	mov rdi, r14
	call is_valid_pointer
	test eax, eax
	je .Le8e0d
	xor eax, eax
.Le8d26:
	cmp rax, 3
	je .Le8d41
	vmovss xmm0, dword ptr [r14 + 4*rax + 672]
	vmovss dword ptr [rbp + 4*rax - 68], xmm0
	inc rax
	jmp .Le8d26
.Le8d41:
	vmovss xmm0, dword ptr [rbp - 44]
	vmovss xmm1, dword ptr [rbp - 48]
	mov rax, qword ptr [rbx + 59112]
	mov rcx, qword ptr [rbp - 56]
	mov rdi, r13
	mov rsi, r12
	mov rdx, r15
	call qword ptr [rax + 72]
	xor eax, eax
.Le8d64:
	cmp rax, 3
	je .Le8d96
	vmovss xmm0, dword ptr [rbp + 4*rax - 68]
	vmovss xmm1, dword ptr [r14 + 4*rax + 672]
	vsubss xmm1, xmm1, xmm0
	vfmadd132ss xmm1, xmm0, dword ptr [rbx + 55372]
	vmovss dword ptr [r14 + 4*rax + 672], xmm1
	inc rax
	jmp .Le8d64
.Le8d96:
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.Le8da5:
	cmp qword ptr [rbx], 0
	je .Le8d11
	vmovss xmm0, dword ptr [rbx + 55372]
	vucomiss xmm0, dword ptr [rip + int_23fd10]
	jne .Le8dc3
	jnp .Le8de4
.Le8dc3:
	mov rdi, rbx
	call is_vehicle_physics_intact
	test eax, eax
	je .Le8de4
	mov rdi, rbx
	call apply_scale_to_all_joints
	cmp r13, qword ptr [rbx + 59104]
	jne .Le8d11
.Le8de4:
	mov rax, qword ptr [rbx]
	test rax, rax
	je .Le8d11
	mov al, byte ptr [rax + 250]
	add al, -7
	cmp al, 1
	ja .Le8d11
	mov rax, qword ptr [rbx + 8]
	mov r14, qword ptr [rax + 32]
	jmp .Le8d14
.Le8e0d:
	mov rax, qword ptr [rbx + 59112]
	vmovss xmm0, dword ptr [rbp - 44]
	vmovss xmm1, dword ptr [rbp - 48]
	mov rcx, qword ptr [rbp - 56]
	mov rdi, r13
	mov rsi, r12
	mov rdx, r15
	mov rax, qword ptr [rax + 72]
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp rax
	.size hook_scaled_wheel_force, . - hook_scaled_wheel_force
.endif

// Hook that prepares resized joints before the game's own method.
.ifndef FROM_C_hook_scaled_physics_step
	.section .text.hook_scaled_physics_step,"ax",@progbits
	.globl hook_scaled_physics_step
	.type hook_scaled_physics_step,@function
hook_scaled_physics_step:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov rbx, rdx
	mov r14, rsi
	mov r15, rdi
	call get_scale_record_for_object
	mov r12, rax
	cmp r15, qword ptr [rax + 59104]
	je .Le8e83
.Le8e64:
	mov rax, qword ptr [r12 + 59112]
	mov rdi, r15
	mov rsi, r14
	mov rdx, rbx
	mov rax, qword ptr [rax + 112]
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	jmp rax
.Le8e83:
	cmp qword ptr [r12], 0
	je .Le8e64
	vmovss xmm0, dword ptr [r12 + 55372]
	vucomiss xmm0, dword ptr [rip + int_23fd10]
	jne .Le8ea0
	jnp .Le8e64
.Le8ea0:
	mov rdi, r12
	call is_vehicle_physics_intact
	test eax, eax
	je .Le8e64
	mov rdi, r12
	call apply_scale_to_all_joints
	jmp .Le8e64
	.size hook_scaled_physics_step, . - hook_scaled_physics_step
.endif

// Runs the original method and then repositions scaled wheels.
.ifndef FROM_C_hook_wheel_update_first
	.section .text.hook_wheel_update_first,"ax",@progbits
	.globl hook_wheel_update_first
	.type hook_wheel_update_first,@function
hook_wheel_update_first:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov r14, rdi
	call get_scale_record_for_object
	mov rbx, rax
	mov rax, qword ptr [rax + 59112]
	mov rdi, r14
	call qword ptr [rax + 96]
	cmp r14, qword ptr [rbx + 59104]
	je .Le8ee3
.Le8ede:
	pop rbx
	pop r14
	pop rbp
	ret
.Le8ee3:
	cmp qword ptr [rbx], 0
	je .Le8ede
	mov rdi, rbx
	pop rbx
	pop r14
	pop rbp
	jmp scale_wheel_positions
	.size hook_wheel_update_first, . - hook_wheel_update_first
.endif

// Second method hook that repositions scaled wheels.
.ifndef FROM_C_hook_wheel_update_second
	.section .text.hook_wheel_update_second,"ax",@progbits
	.globl hook_wheel_update_second
	.type hook_wheel_update_second,@function
hook_wheel_update_second:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov r14, rdi
	call get_scale_record_for_object
	mov rbx, rax
	mov rax, qword ptr [rax + 59112]
	mov rdi, r14
	call qword ptr [rax + 136]
	cmp r14, qword ptr [rbx + 59104]
	je .Le8f25
.Le8f20:
	pop rbx
	pop r14
	pop rbp
	ret
.Le8f25:
	cmp qword ptr [rbx], 0
	je .Le8f20
	mov rdi, rbx
	pop rbx
	pop r14
	pop rbp
	jmp scale_wheel_positions
	.size hook_wheel_update_second, . - hook_wheel_update_second
.endif

// Third method hook that repositions scaled wheels.
.ifndef FROM_C_hook_wheel_update_third
	.section .text.hook_wheel_update_third,"ax",@progbits
	.globl hook_wheel_update_third
	.type hook_wheel_update_third,@function
hook_wheel_update_third:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov r14, rdi
	call get_scale_record_for_object
	mov rbx, rax
	mov rax, qword ptr [rax + 59112]
	mov rdi, r14
	call qword ptr [rax + 184]
	cmp r14, qword ptr [rbx + 59104]
	je .Le8f67
.Le8f62:
	pop rbx
	pop r14
	pop rbp
	ret
.Le8f67:
	cmp qword ptr [rbx], 0
	je .Le8f62
	mov rdi, rbx
	pop rbx
	pop r14
	pop rbp
	jmp scale_wheel_positions
	.size hook_wheel_update_third, . - hook_wheel_update_third
.endif

// Scales mass, inertia and centre around the game's physics update.
.ifndef FROM_C_hook_scaled_mass_properties
	.section .text.hook_scaled_mass_properties,"ax",@progbits
	.globl hook_scaled_mass_properties
	.type hook_scaled_mass_properties,@function
hook_scaled_mass_properties:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	vmovss xmm0, dword ptr [rdi + 108]
	mov r14, qword ptr [rdi + 352]
	mov r15, qword ptr [rdi + 408]
	mov rbx, rdi
	vaddss xmm1, xmm0, dword ptr [rip + int_23fd10]
	vmovss dword ptr [rbp - 44], xmm1
	test r14, r14
	je .Le8ffc
	xor r13d, r13d
	test byte ptr [r14 + 1306], 8
	lea rax, [r14 + 208]
	cmove rax, r13
	test rax, rax
	je .Le9004
	xor ecx, ecx
.Le8fcf:
	cmp rcx, 3
	je .Le8ff4
	vmovss xmm0, dword ptr [rax + 4*rcx]
	vmovss dword ptr [rbp + 4*rcx - 80], xmm0
	vmulss xmm0, xmm1, xmm0
	vmovss dword ptr [rbp + 4*rcx - 68], xmm0
	vmovss dword ptr [rax + 4*rcx], xmm0
	inc rcx
	jmp .Le8fcf
.Le8ff4:
	mov r12b, 1
	mov r13, rax
	jmp .Le9007
.Le8ffc:
	xor r12d, r12d
	xor r13d, r13d
	jmp .Le9007
.Le9004:
	xor r12d, r12d
.Le9007:
	mov rdi, rbx
	call qword ptr [GAME_A7B4FA8]
	vmovss xmm6, dword ptr [rbp - 44]
	test r12b, r12b
	je .Le9046
	xor eax, eax
.Le901d:
	cmp rax, 3
	je .Le9046
	vmovss xmm0, dword ptr [r13 + 4*rax]
	vucomiss xmm0, dword ptr [rbp + 4*rax - 68]
	jne .Le9041
	jp .Le9041
	vmovss xmm0, dword ptr [rbp + 4*rax - 80]
	vmovss dword ptr [r13 + 4*rax], xmm0
.Le9041:
	inc rax
	jmp .Le901d
.Le9046:
	test r14, r14
	sete al
	or al, r12b
	jne .Le914b
	vucomiss xmm6, dword ptr [rip + int_23fd10]
	jne .Le9065
	jnp .Le914b
.Le9065:
	cmp byte ptr [r15 + 185], 0
	jns .Le914b
	test byte ptr [rbx + 425], 1
	jne .Le914b
	mov rax, qword ptr [r14 + 384]
	cmp word ptr [rax], -1
	je .Le914b
	mov rcx, qword ptr [r15 + 16]
	vmovss xmm0, dword ptr [r14 + 76]
	vmulss xmm2, xmm6, xmm6
	mov rax, qword ptr [r14 + 264]
	xor edx, edx
	vmulss xmm2, xmm6, xmm2
	vdivss xmm1, xmm0, dword ptr [rcx + 76]
	vmovss xmm0, dword ptr [rip + int_23fd10]
	mov rcx, qword ptr [rcx + 32]
	vminss xmm4, xmm1, xmm0
	vdivss xmm1, xmm1, xmm2
	vminss xmm1, xmm1, xmm0
	vmulss xmm3, xmm1, xmm1
	vsubss xmm2, xmm4, xmm1
	vxorps xmm1, xmm1, xmm1
	vfmsub231ss xmm3, xmm4, xmm4
.Le90da:
	cmp rdx, 3
	je .Le911f
	vmovss xmm4, dword ptr [rcx + 4*rdx + 80]
	vmovss xmm5, dword ptr [rax + 4*rdx + 80]
	vsubss xmm4, xmm4, dword ptr [r15 + 4*rdx + 96]
	vmulss xmm4, xmm6, xmm4
	vfmadd231ss xmm5, xmm4, xmm2
	vmovss dword ptr [rax + 4*rdx + 80], xmm5
	vmulss xmm5, xmm4, dword ptr [r14 + 76]
	vmulss xmm5, xmm3, xmm5
	vmulss xmm4, xmm4, xmm5
	vmovss dword ptr [rbp + 4*rdx - 56], xmm4
	vaddss xmm1, xmm1, xmm4
	inc rdx
	jmp .Le90da
.Le911f:
	xor eax, eax
.Le9121:
	cmp rax, 3
	je .Le914b
	vsubss xmm2, xmm1, dword ptr [rbp + 4*rax - 56]
	vaddss xmm2, xmm2, dword ptr [r14 + 4*rax + 64]
	vmovss dword ptr [r14 + 4*rax + 64], xmm2
	vdivss xmm2, xmm0, xmm2
	vmovss dword ptr [r14 + 4*rax + 80], xmm2
	inc rax
	jmp .Le9121
.Le914b:
	mov rax, qword ptr [rip + vehicle_scale_records]
	cmp rbx, qword ptr [rax + 8]
	je .Le915f
	mov rax, qword ptr [rip + resized_vehicle]
.Le915f:
	test r14, r14
	je .Le9178
	cmp rbx, qword ptr [rax + 8]
	jne .Le9178
	vmovss xmm0, dword ptr [r14 + 76]
	vmovss dword ptr [rax + 55376], xmm0
.Le9178:
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size hook_scaled_mass_properties, . - hook_scaled_mass_properties
.endif

// Scales a force before and after the game's function.
.ifndef FROM_C_hook_scaled_force_check
	.section .text.hook_scaled_force_check,"ax",@progbits
	.globl hook_scaled_force_check
	.type hook_scaled_force_check,@function
hook_scaled_force_check:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 16
	vmovss xmm2, dword ptr [rdi + 108]
	mov r14, qword ptr [rdi + 352]
	mov rbx, rsi
	vaddss xmm2, xmm2, dword ptr [rip + int_23fd10]
	vmulss xmm1, xmm1, xmm2
	vmovss dword ptr [rbp - 20], xmm2
	vmulss xmm1, xmm2, xmm1
	vmulss xmm1, xmm2, xmm1
	call qword ptr [GAME_A7B4FD0]
	vmovss xmm1, dword ptr [rbp - 20]
	and eax, 255
	setne cl
	test r14, r14
	setne dl
	and dl, cl
	cmp dl, 1
	jne .Le91fc
	xor ecx, ecx
.Le91dd:
	test byte ptr [r14 + 1306], 8
	je .Le91fc
	cmp rcx, 3
	jae .Le91fc
	vmulss xmm0, xmm1, dword ptr [rbx + 4*rcx]
	vmovss dword ptr [rbx + 4*rcx], xmm0
	inc rcx
	jmp .Le91dd
.Le91fc:
	add rsp, 16
	pop rbx
	pop r14
	pop rbp
	ret
	.size hook_scaled_force_check, . - hook_scaled_force_check
.endif

// Divides and recombines a list of impulses by the size factors.
.ifndef FROM_C_scale_impulse_array
	.section .text.scale_impulse_array,"ax",@progbits
	.globl scale_impulse_array
	.type scale_impulse_array,@function
scale_impulse_array:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 856
	mov eax, edx
	mov r13, rsi
	mov r15, rdi
	xor ebx, ebx
	mov dword ptr [rbp - 72], r8d
	mov qword ptr [rbp - 64], rcx
	mov dword ptr [rbp - 44], edx
	mov qword ptr [rbp - 56], rsi
	sar eax, 31
	andn eax, eax, edx
	mov qword ptr [rbp - 80], rax
.Le923e:
	cmp rbx, qword ptr [rbp - 80]
	je .Le929b
	mov r14, rbx
	xor r12d, r12d
	shl r14, 4
	add r14, qword ptr [rbp - 56]
.Le9252:
	cmp r12, 4
	je .Le927a
	mov rdi, r15
	mov esi, r12d
	call get_impulse_scale_factor
	vmovss xmm1, dword ptr [r13 + 4*r12]
	vdivss xmm0, xmm1, xmm0
	vmovss dword ptr [r13 + 4*r12], xmm0
	inc r12
	jmp .Le9252
.Le927a:
	cmp rbx, 192
	jae .Le9292
	vmovss xmm0, dword ptr [r14 + 12]
	vmovss dword ptr [rbp + 4*rbx - 896], xmm0
.Le9292:
	inc rbx
	add r13, 16
	jmp .Le923e
.Le929b:
	mov r13d, dword ptr [rbp - 44]
	mov rsi, qword ptr [rbp - 56]
	mov rcx, qword ptr [rbp - 64]
	mov r8d, dword ptr [rbp - 72]
	mov rdi, r15
	mov edx, r13d
	call qword ptr [GAME_A7B5518]
	mov rdx, qword ptr [r15 + 352]
	test r13d, r13d
	mov qword ptr [rbp - 88], rax
	setg al
	test rdx, rdx
	setne cl
	and cl, al
	cmp cl, 1
	jne .Le9427
	mov rax, qword ptr [r15 + 408]
	xor ecx, ecx
	mov qword ptr [rbp - 72], rdx
	mov rax, qword ptr [rax + 32]
	mov qword ptr [rbp - 104], rax
	movzx eax, word ptr [rdx + 340]
	mov qword ptr [rbp - 96], rax
.Le92fa:
	cmp rcx, qword ptr [rbp - 96]
	je .Le9427
	mov rax, qword ptr [rdx + 344]
	imul rsi, rcx, 24
	xor r8d, r8d
	mov qword ptr [rbp - 112], rcx
	mov qword ptr [rbp - 128], rax
	movsx eax, word ptr [rax + rsi + 8]
	mov qword ptr [rbp - 120], rsi
.Le9323:
	mov rsi, qword ptr [rbp - 128]
	mov rdi, qword ptr [rbp - 120]
	vxorps xmm0, xmm0, xmm0
	vucomiss xmm0, dword ptr [rsi + rdi]
	jbe .Le941f
	cmp r8d, 2
	jae .Le941f
	mov dword ptr [rbp - 64], r8d
	test eax, eax
	js .Le940d
	mov eax, eax
	mov rcx, qword ptr [rbp - 104]
	imul rax, rax, 112
	movzx r14d, word ptr [rcx + rax + 26]
	movzx eax, word ptr [rcx + rax + 30]
	mov qword ptr [rbp - 80], rax
.Le9369:
	cmp r14, qword ptr [rbp - 80]
	jae .Le940d
	movzx eax, word ptr [rdx + 376]
	cmp r14, rax
	jae .Le940d
	mov rax, qword ptr [rdx + 368]
	movzx r12d, word ptr [rax + 2*r14]
	cmp r12d, 192
	setae al
	cmp r13d, r12d
	setle cl
	or cl, al
	jne .Le9401
	mov rax, qword ptr [rbp - 56]
	mov ebx, r12d
	shl ebx, 4
	vmovss xmm0, dword ptr [rax + rbx + 12]
	vucomiss xmm0, dword ptr [rbp + 4*r12 - 896]
	jne .Le93c1
	jnp .Le9401
.Le93c1:
	add rbx, qword ptr [rbp - 56]
	xor r13d, r13d
.Le93c8:
	cmp r13, 4
	je .Le93ee
	mov rdi, r15
	mov esi, r13d
	call get_impulse_scale_factor
	vmovss xmm1, dword ptr [rbx + 4*r13]
	vdivss xmm0, xmm1, xmm0
	vmovss dword ptr [rbx + 4*r13], xmm0
	inc r13
	jmp .Le93c8
.Le93ee:
	vmovss xmm0, dword ptr [rbx + 12]
	mov r13d, dword ptr [rbp - 44]
	vmovss dword ptr [rbp + 4*r12 - 896], xmm0
.Le9401:
	mov rdx, qword ptr [rbp - 72]
	inc r14
	jmp .Le9369
.Le940d:
	mov r8d, dword ptr [rbp - 64]
	mov rcx, qword ptr [rbp - 112]
	inc r8d
	mov eax, ecx
	jmp .Le9323
.Le941f:
	inc rcx
	jmp .Le92fa
.Le9427:
	mov rax, qword ptr [rbp - 88]
	add rsp, 856
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size scale_impulse_array, . - scale_impulse_array
.endif

// Unsure: refuses one contact case for the protected vehicle and a ped.
.ifndef FROM_C_hook_ignore_carried_ped_contact
	.section .text.hook_ignore_carried_ped_contact,"ax",@progbits
	.globl hook_ignore_carried_ped_contact
	.type hook_ignore_carried_ped_contact,@function
hook_ignore_carried_ped_contact:
	mov eax, dword ptr [rip + vehicles_int_2de798]
	test rsi, rsi
	je .Le9470
	test eax, eax
	je .Le9470
	cmp rdi, qword ptr [rip + contact_hooked_vehicle]
	jne .Le9470
	test byte ptr [rsi + 332], 1
	je .Le9470
	mov rax, qword ptr [rsi + 72]
	test rax, rax
	je .Le9470
	cmp byte ptr [rax + 48], 2
	jne .Le9470
	xor eax, eax
	ret
.Le9470:
	mov rax, qword ptr [rip + original_contact_function]
	jmp rax
	.size hook_ignore_carried_ped_contact, . - hook_ignore_carried_ped_contact
.endif

// Replaces an object's contact function with the menu's one.
.ifndef FROM_C_install_contact_hook
	.section .text.install_contact_hook,"ax",@progbits
	.globl install_contact_hook
	.type install_contact_hook,@function
install_contact_hook:
	mov rax, qword ptr [rdi + 584]
	lea rcx, [rip + hook_record_ped_contacts]
	mov qword ptr [rip + vehicles_long_2de7b8], rax
	mov qword ptr [rdi + 584], rcx
	ret
	.size install_contact_hook, . - install_contact_hook
.endif

// Returns the resize record that owns a hooked object.
.ifndef FROM_C_get_scale_record_for_object
	.section .text.get_scale_record_for_object,"ax",@progbits
	.globl get_scale_record_for_object
	.type get_scale_record_for_object,@function
get_scale_record_for_object:
	mov rax, qword ptr [rip + vehicle_scale_records]
	cmp rdi, qword ptr [rax + 59104]
	je .Le94ad
	mov rax, qword ptr [rip + resized_vehicle]
.Le94ad:
	ret
	.size get_scale_record_for_object, . - get_scale_record_for_object
.endif

// Brings every recorded joint in line with the current size.
.ifndef FROM_C_apply_scale_to_all_joints
	.section .text.apply_scale_to_all_joints,"ax",@progbits
	.globl apply_scale_to_all_joints
	.type apply_scale_to_all_joints,@function
apply_scale_to_all_joints:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	vbroadcastss xmm0, dword ptr [rip + int_240984]
	lea r8, [rdi + 80]
	mov r12, rdi
	xor r14d, r14d
	xor r13d, r13d
	mov qword ptr [rbp - 64], rdi
	mov qword ptr [rbp - 56], r8
	vmovaps xmmword ptr [rbp - 80], xmm0
.Le94e2:
	mov rdi, qword ptr [r12 + 24]
	movzx eax, word ptr [rdi + 154]
	cmp r14, rax
	jae .Le9621
	mov ecx, dword ptr [r12 + 44]
	mov eax, r14d
	mov esi, ecx
.Le9501:
	add esi, -1
	jae .Le95eb
	cmp eax, ecx
	jae .Le95eb
	mov edx, eax
	mov r9, qword ptr [rdi + 112]
	imul r15, rdx, 248
	mov rbx, qword ptr [r8 + r15]
	cmp rbx, qword ptr [r9 + 8*r14]
	je .Le9533
	inc eax
	xor edx, edx
	div ecx
	mov eax, edx
	jmp .Le9501
.Le9533:
	vmovss xmm0, dword ptr [r12 + 55372]
	add r15, r8
	xor esi, esi
	cmp dword ptr [r12 + 58416], 3
	vmovss dword ptr [rbp - 48], xmm0
	jne .Le95b5
	cmp byte ptr [r15 + 16], 8
	jne .Le95b5
	mov r12, qword ptr [r15 + 8]
	mov dword ptr [rbp - 44], r13d
	xor r13d, r13d
	lea rcx, [rip + scaled_suspension_data]
.Le956b:
	cmp r13, 4
	je .Le95ab
	cmp r12, qword ptr [rcx + 8*r13 + 120]
	jne .Le95a6
	mov rdi, qword ptr [rbp - 64]
	mov esi, r13d
	call get_vehicle_wheel_entry
	lea rcx, [rip + scaled_suspension_data]
	test rax, rax
	je .Le95a6
	vmovss xmm0, dword ptr [rax + 1164]
	vucomiss xmm0, dword ptr [rcx + 4*r13 + 152]
	jne .Le95a6
	jnp .Le95f3
.Le95a6:
	inc r13
	jmp .Le956b
.Le95ab:
	mov r12, qword ptr [rbp - 64]
	mov r13d, dword ptr [rbp - 44]
	xor esi, esi
.Le95b5:
	vmovss xmm0, dword ptr [rbp - 48]
	mov rdi, r15
	vmovaps xmm1, xmm0
	call apply_scale_to_joint
	vmovss xmm0, dword ptr [r12 + 55372]
	mov rsi, qword ptr [r12 + 24]
	mov rdi, r15
	mov edx, r14d
	or r13d, eax
	vmovaps xmm1, xmm0
	call detect_game_joint_changes
	mov r8, qword ptr [rbp - 56]
.Le95eb:
	inc r14
	jmp .Le94e2
.Le95f3:
	vmovss xmm0, dword ptr [r15 + 20]
	vmovss xmm1, dword ptr [rbp - 48]
	xor esi, esi
	mov r12, qword ptr [rbp - 64]
	mov r13d, dword ptr [rbp - 44]
	vfnmadd213ss xmm0, xmm1, dword ptr [rbx + 20]
	vandps xmm0, xmm0, xmmword ptr [rbp - 80]
	vucomiss xmm0, dword ptr [rip + int_240a60]
	seta sil
	jmp .Le95b5
.Le9621:
	test r13d, r13d
	je .Le962f
	call refresh_fragment_group
	mov r8, qword ptr [rbp - 56]
.Le962f:
	lea rbx, [r12 + 48752]
	xor r15d, r15d
.Le963a:
	mov eax, dword ptr [r12 + 49712]
	cmp r15, rax
	jae .Le9700
	imul r13, r15, 40
	mov rax, qword ptr [rbx + r13 + 8]
	test rax, rax
	je .Le96f8
	add r13, rbx
	mov rcx, qword ptr [rax + 256]
	cmp rcx, qword ptr [r13]
	jne .Le96f8
	mov rcx, qword ptr [r13 + 16]
	cmp qword ptr [rax + 264], rcx
	jne .Le96f8
	movzx eax, word ptr [rcx + 154]
	cmp dword ptr [r13 + 28], eax
	jne .Le96f8
	xor r14d, r14d
	xor ebx, ebx
.Le9690:
	mov ecx, eax
	cmp rbx, rcx
	jae .Le96de
	mov edx, dword ptr [r13 + 24]
	mov rcx, qword ptr [r13 + 16]
	add edx, ebx
	mov rcx, qword ptr [rcx + 112]
	imul rdi, rdx, 248
	mov rcx, qword ptr [rcx + 8*rbx]
	cmp rcx, qword ptr [r8 + rdi]
	jne .Le96d9
	vmovss xmm0, dword ptr [r12 + 55372]
	add rdi, r8
	xor esi, esi
	vmovaps xmm1, xmm0
	call apply_scale_to_joint
	or r14d, eax
	mov r8, qword ptr [rbp - 56]
	mov eax, dword ptr [r13 + 28]
.Le96d9:
	inc rbx
	jmp .Le9690
.Le96de:
	lea rbx, [r12 + 48752]
	test r14d, r14d
	je .Le96f8
	mov rdi, qword ptr [r13 + 16]
	call refresh_fragment_group
	mov r8, qword ptr [rbp - 56]
.Le96f8:
	inc r15
	jmp .Le963a
.Le9700:
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size apply_scale_to_all_joints, . - apply_scale_to_all_joints
.endif

// Returns the power of the size that applies to one component.
.ifndef FROM_C_get_impulse_scale_factor
	.section .text.get_impulse_scale_factor,"ax",@progbits
	.globl get_impulse_scale_factor
	.type get_impulse_scale_factor,@function
get_impulse_scale_factor:
	vmovss xmm0, dword ptr [rdi + 108]
	vaddss xmm1, xmm0, dword ptr [rip + int_23fd10]
	vmulss xmm0, xmm1, xmm1
	vmulss xmm0, xmm1, xmm0
	cmp esi, 3
	je .Le9741
	vmulss xmm0, xmm1, xmm0
	vmulss xmm0, xmm1, xmm0
	vmaxss xmm1, xmm1, dword ptr [rip + int_2402c0]
	vmulss xmm1, xmm1, xmm1
	vdivss xmm0, xmm0, xmm1
.Le9741:
	ret
	.size get_impulse_scale_factor, . - get_impulse_scale_factor
.endif

// Notes which peds touch the resized vehicle.
.ifndef FROM_C_hook_record_ped_contacts
	.section .text.hook_record_ped_contacts,"ax",@progbits
	.globl hook_record_ped_contacts
	.type hook_record_ped_contacts,@function
hook_record_ped_contacts:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov rax, qword ptr [rip + vehicles_long_2de7b8]
	mov rbx, rsi
	mov r14, rdi
	call rax
	mov ecx, dword ptr [rbx]
	not ecx
	and ecx, 1
	mov rcx, qword ptr [rbx + 8*rcx + 32]
	test rcx, rcx
	je .Le9772
	test byte ptr [rcx + 332], 1
	jne .Le9776
.Le9772:
	xor ecx, ecx
	jmp .Le977a
.Le9776:
	mov rcx, qword ptr [rcx + 72]
.Le977a:
	cmp dword ptr [rip + ped_contact_mode], 0
	je .Le97f4
	cmp r14, qword ptr [rip + contact_hooked_vehicle]
	jne .Le97f4
	test rcx, rcx
	je .Le97f4
	cmp byte ptr [rcx + 48], 2
	jne .Le97f4
	add rbx, 24
	xor edx, edx
	xor esi, esi
.Le979f:
	mov rbx, qword ptr [rbx]
	test rbx, rbx
	je .Le97bf
	cmp edx, 63
	ja .Le97bf
	test esi, esi
	jne .Le97bf
	movzx esi, byte ptr [rbx + 139]
	inc edx
	add rbx, 32
	jmp .Le979f
.Le97bf:
	test esi, esi
	je .Le97f4
	push 1
	pop rdx
	lock
	xadd dword ptr [rip + vehicles_int_2de7c4], edx
	lea rsi, [rip + contacted_ped_indices]
	mov ecx, dword ptr [rcx + 156]
	and edx, 3
	shl edx, 2
	mov dword ptr [rdx + rsi], ecx
	lea rsi, [rip + vehicles_data_2de7e0]
	mov ecx, dword ptr [rip + menu_frame_counter]
	mov dword ptr [rdx + rsi], ecx
.Le97f4:
	pop rbx
	pop r14
	pop rbp
	ret
	.size hook_record_ped_contacts, . - hook_record_ped_contacts
.endif

// Unsure: tells whether a vehicle of kind 3 has no parts or very low ones.
.ifndef FROM_C_is_resized_boat_low
	.section .text.is_resized_boat_low,"ax",@progbits
	.globl is_resized_boat_low
	.type is_resized_boat_low,@function
is_resized_boat_low:
	xor eax, eax
	cmp dword ptr [rdi + 58416], 3
	jne .Le981f
	cmp dword ptr [rdi + 48], 0
	je .Le9820
	vmovss xmm0, dword ptr [rip + int_240764]
	xor eax, eax
	vucomiss xmm0, dword ptr [rdi + 47716]
	seta al
.Le981f:
	ret
.Le9820:
	push 1
	pop rax
	ret
	.size is_resized_boat_low, . - is_resized_boat_low
.endif

// Unsure: flags a vehicle for removal if two natives say it is free.
.ifndef FROM_C_release_vehicle_to_game
	.section .text.release_vehicle_to_game,"ax",@progbits
	.globl release_vehicle_to_game
	.type release_vehicle_to_game,@function
release_vehicle_to_game:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov r14, rdi
	call get_entity_from_handle
	mov rdi, rax
	mov rbx, rax
	call is_entity_vehicle
	test eax, eax
	je .Leb954
	push 2
	pop rdx
	mov edi, NATIVE_GET_ENTITY_ALPHA
	mov rsi, r14
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	test eax, eax
	jne .Leb954
	push 2
	pop rdx
	mov edi, NATIVE_RESET_ENTITY_ALPHA
	mov rsi, r14
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	lock
	or byte ptr [rbx + 148], -128
	mov byte ptr [rbx + 144], -1
.Leb954:
	pop rbx
	pop r14
	pop rbp
	ret
	.size release_vehicle_to_game, . - release_vehicle_to_game
.endif

// Searches the vehicle pool for the closest fitting vehicle.
.ifndef FROM_C_find_nearest_vehicle
	.section .text.find_nearest_vehicle,"ax",@progbits
	.globl find_nearest_vehicle
	.type find_nearest_vehicle,@function
find_nearest_vehicle:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 104
	mov qword ptr [rbp - 112], rdi
	mov edi, GAME_DC27180
	vmovss dword ptr [rbp - 44], xmm0
	mov ebx, r9d
	mov qword ptr [rbp - 56], r8
	mov r14, rcx
	mov dword ptr [rbp - 68], edx
	mov r15, rsi
	call read_game_global_pointer
	test rax, rax
	je .Lf8794
	mov r13, qword ptr [rax]
	mov r12, qword ptr [rax + 32]
	test r13, r13
	setne cl
	test r12, r12
	setne dl
	and dl, cl
	cmp dl, 1
	jne .Lf8794
	vmovss xmm0, dword ptr [rbp - 44]
	vmovss xmm1, dword ptr [rip + int_240998]
	mov qword ptr [rbp - 96], r14
	mov dword ptr [rbp - 60], ebx
	mov ecx, dword ptr [rax + 8]
	mov r14d, dword ptr [rax + 12]
	mov rbx, qword ptr [rbp - 56]
	mov qword ptr [rbp - 88], r15
	xor r15d, r15d
	mov qword ptr [rbp - 80], 0
	mov qword ptr [rbp - 104], rcx
	vmulss xmm0, xmm0, xmm0
	vmovss dword ptr [rbp - 44], xmm1
	vmovss dword ptr [rbp - 72], xmm0
.Lf86b9:
	cmp r14, r15
	je .Lf8798
	mov eax, dword ptr [r12 + 4*r15]
	not eax
	test eax, 131071
	jne .Lf8789
	cmp r13, rbx
	je .Lf8789
	cmp byte ptr [r13 + 48], 2
	jne .Lf8789
	mov rdi, r13
	lea rsi, [rbp - 120]
	call get_entity_coords_2d
	vmovsd xmm2, qword ptr [rbp - 120]
	mov rax, qword ptr [rbp - 112]
	vsubss xmm1, xmm2, dword ptr [rax]
	vmovshdup xmm0, xmm2
	vsubss xmm0, xmm0, dword ptr [rax + 4]
	vmulss xmm3, xmm0, xmm0
	vfmadd231ss xmm3, xmm1, xmm1
	vucomiss xmm3, dword ptr [rbp - 44]
	jae .Lf8785
	vmovss xmm0, dword ptr [rbp - 72]
	vucomiss xmm0, xmm3
	ja .Lf8785
	mov ebx, dword ptr [rbp - 60]
	vmovss dword ptr [rbp - 64], xmm3
	vmovaps xmmword ptr [rbp - 144], xmm2
	test ebx, ebx
	je .Lf8744
	mov rdi, r13
	call get_vehicle_kind
	cmp eax, ebx
	jne .Lf8781
.Lf8744:
	mov esi, dword ptr [rbp - 68]
	mov rdi, r13
	push 1
	pop rdx
	call find_free_vehicle_seat
	mov rbx, qword ptr [rbp - 56]
	cmp eax, -99
	je .Lf8785
	vmovaps xmm0, xmmword ptr [rbp - 144]
	mov rcx, qword ptr [rbp - 88]
	vmovss xmm1, dword ptr [rbp - 64]
	mov qword ptr [rbp - 80], r13
	vmovlps qword ptr [rcx], xmm0
	mov rcx, qword ptr [rbp - 96]
	vmovss dword ptr [rbp - 44], xmm1
	mov dword ptr [rcx], eax
	jmp .Lf8785
.Lf8781:
	mov rbx, qword ptr [rbp - 56]
.Lf8785:
	mov rcx, qword ptr [rbp - 104]
.Lf8789:
	inc r15
	add r13, rcx
	jmp .Lf86b9
.Lf8794:
	xor eax, eax
	jmp .Lf879c
.Lf8798:
	mov rax, qword ptr [rbp - 80]
.Lf879c:
	add rsp, 104
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size find_nearest_vehicle, . - find_nearest_vehicle
.endif

// Checks that a recorded vehicle is still the same model.
.ifndef FROM_C_is_recorded_vehicle_valid
	.section .text.is_recorded_vehicle_valid,"ax",@progbits
	.globl is_recorded_vehicle_valid
	.type is_recorded_vehicle_valid,@function
is_recorded_vehicle_valid:
	mov rax, qword ptr [rdi + 32]
	mov esi, dword ptr [rdi + 24]
	mov rdi, rax
	jmp is_vehicle_of_model
	.size is_recorded_vehicle_valid, . - is_recorded_vehicle_valid
.endif

// Finds a pool vehicle close to a position.
.ifndef FROM_C_find_vehicle_at_position
	.section .text.find_vehicle_at_position,"ax",@progbits
	.globl find_vehicle_at_position
	.type find_vehicle_at_position,@function
find_vehicle_at_position:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	mov qword ptr [rbp - 72], rdi
	mov edi, GAME_DC27180
	call read_game_global_pointer
	test rax, rax
	je .Lf88d9
	mov r14, qword ptr [rax + 32]
	test r14, r14
	je .Lf88d9
	mov r13d, dword ptr [rax + 12]
	mov r15, qword ptr [rbp - 72]
	xor ebx, ebx
	mov qword ptr [rbp - 64], rax
.Lf884f:
	cmp r13, rbx
	je .Lf88d9
	mov esi, dword ptr [r14 + 4*rbx]
	not esi
	test esi, 131071
	jne .Lf88d1
	mov r12d, dword ptr [rax + 8]
	imul r12, rbx
	add r12, qword ptr [rax]
	cmp byte ptr [r12 + 48], 2
	jne .Lf88d1
	vmovss xmm0, dword ptr [r12 + 120]
	mov rdi, r12
	lea rsi, [rbp - 52]
	vsubss xmm0, xmm0, dword ptr [r15 + 8]
	vmovss dword ptr [rbp - 44], xmm0
	call get_entity_coords_2d
	vmovss xmm1, dword ptr [rbp - 48]
	vmovss xmm0, dword ptr [rbp - 52]
	vmovss xmm3, dword ptr [rbp - 44]
	vmovss xmm2, dword ptr [rip + int_23fd10]
	mov rax, qword ptr [rbp - 64]
	vsubss xmm1, xmm1, dword ptr [r15 + 4]
	vsubss xmm0, xmm0, dword ptr [r15]
	vmulss xmm1, xmm1, xmm1
	vfmadd231ss xmm1, xmm0, xmm0
	vfmadd231ss xmm1, xmm3, xmm3
	vucomiss xmm2, xmm1
	ja .Lf88dc
.Lf88d1:
	inc rbx
	jmp .Lf884f
.Lf88d9:
	xor r12d, r12d
.Lf88dc:
	mov rax, r12
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size find_vehicle_at_position, . - find_vehicle_at_position
.endif

// Returns a free passenger or driver seat.
.ifndef FROM_C_find_free_vehicle_seat
	.section .text.find_free_vehicle_seat,"ax",@progbits
	.globl find_free_vehicle_seat
	.type find_free_vehicle_seat,@function
find_free_vehicle_seat:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov r15d, edx
	mov r12d, esi
	mov rbx, rdi
	call get_vehicle_seat_count
	mov r14d, eax
	test r12d, r12d
	je .Lf895a
	push -99
	pop r13
	test r15d, r15d
	je .Lf8931
	mov rdi, rbx
	xor esi, esi
	call get_vehicle_seat_occupant
	cmp eax, 131071
	jne .Lf8931
.Lf892c:
	mov r15d, r13d
	jmp .Lf8964
.Lf8931:
	xor r15d, r15d
.Lf8934:
	lea r12d, [r15 + 1]
	cmp r12d, r14d
	jae .Lf892c
	cmp r12d, 15
	ja .Lf892c
	mov rdi, rbx
	mov esi, r12d
	call get_vehicle_seat_occupant
	cmp eax, 131071
	je .Lf8964
	mov r15d, r12d
	jmp .Lf8934
.Lf895a:
	neg r14d
	sbb r15d, r15d
	or r15d, -99
.Lf8964:
	mov eax, r15d
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size find_free_vehicle_seat, . - find_free_vehicle_seat
.endif

// Finds a handle in the list of up to 64 picked entities.
.ifndef FROM_C_find_picked_vehicle_index
	.section .text.find_picked_vehicle_index,"ax",@progbits
	.globl find_picked_vehicle_index
	.type find_picked_vehicle_index,@function
find_picked_vehicle_index:
	mov rcx, qword ptr [rip + picked_entity_list]
	xor edx, edx
	add rcx, 8
	push -1
	pop rax
.L100120:
	movsxd rsi, dword ptr [rip + picked_entity_count]
	cmp rdx, rsi
	jge .L10014f
	cmp rdx, 63
	ja .L10014f
	mov rsi, qword ptr [rcx - 8]
	cmp rsi, qword ptr [rdi]
	jne .L100144
	mov rsi, qword ptr [rcx]
	cmp rsi, qword ptr [rdi + 8]
	je .L10014d
.L100144:
	inc rdx
	add rcx, 16
	jmp .L100120
.L10014d:
	mov eax, edx
.L10014f:
	ret
	.size find_picked_vehicle_index, . - find_picked_vehicle_index
.endif

// Adds a handle to the picked list or removes it.
.ifndef FROM_C_toggle_picked_entity
	.section .text.toggle_picked_entity,"ax",@progbits
	.globl toggle_picked_entity
	.type toggle_picked_entity,@function
toggle_picked_entity:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	call find_picked_vehicle_index
	movsxd rcx, dword ptr [rip + picked_entity_count]
	test eax, eax
	js .L10018c
	mov rdx, qword ptr [rip + picked_entity_list]
	dec rcx
	mov eax, eax
	mov rsi, rcx
	shl rax, 4
	shl rsi, 4
	vmovups xmm0, xmmword ptr [rdx + rsi]
	vmovups xmmword ptr [rdx + rax], xmm0
	jmp .L1001b1
.L10018c:
	cmp ecx, 63
	jg .L1001b7
	mov rax, qword ptr [rbx]
	mov rdx, qword ptr [rip + picked_entity_list]
	mov rsi, rcx
	inc ecx
	shl rsi, 4
	mov qword ptr [rdx + rsi], rax
	mov rax, qword ptr [rbx + 8]
	mov qword ptr [rdx + rsi + 8], rax
.L1001b1:
	mov dword ptr [rip + picked_entity_count], ecx
.L1001b7:
	inc dword ptr [rip + game_native_call_count]
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size toggle_picked_entity, . - toggle_picked_entity
.endif

// Unsure: returns a game value for the entity behind a handle.
.ifndef FROM_C_get_vehicle_game_value
	.section .text.get_vehicle_game_value,"ax",@progbits
	.globl get_vehicle_game_value
	.type get_vehicle_game_value,@function
get_vehicle_game_value:
	push rbp
	mov rbp, rsp
	call get_entity_from_handle
	test rax, rax
	je .L1027d4
	mov edi, dword ptr [rax + 156]
	mov eax, GAME_CODE_2B626B0
	pop rbp
	jmp rax
.L1027d4:
	xor eax, eax
	pop rbp
	ret
	.size get_vehicle_game_value, . - get_vehicle_game_value
.endif

// Copies the valid handles of nearby vehicles from one of two scan lists.
.ifndef FROM_C_get_nearby_vehicle_handles
	.section .text.get_nearby_vehicle_handles,"ax",@progbits
	.globl get_nearby_vehicle_handles
	.type get_nearby_vehicle_handles,@function
get_nearby_vehicle_handles:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov eax, dword ptr [rip + nearby_vehicle_filter]
	lea rcx, [rip + picked_vehicle_count]
	mov rbx, rdi
	mov dword ptr [rbp - 44], eax
	test eax, eax
	lea rax, [rip + nearby_vehicle_count]
	cmove rcx, rax
	mov eax, dword ptr [rcx]
	mov ecx, eax
	sar ecx, 31
	andn eax, ecx, eax
	cmp eax, 64
	push 64
	pop r13
	cmovl r13d, eax
	xor r12d, r12d
	xor r14d, r14d
.L102bd4:
	cmp r12, r13
	je .L102c29
	mov r15, r12
	imul rax, r12, 24
	add rax, qword ptr [rip + nearby_vehicle_list]
	shl r15, 4
	add r15, qword ptr [rip + picked_vehicle_handles]
	cmp dword ptr [rbp - 44], 0
	cmovne r15, rax
	mov rdi, r15
	call get_entity_from_handle
	test rax, rax
	je .L102c24
	mov rax, qword ptr [r15]
	movsxd r14, r14d
	mov rcx, r14
	inc r14d
	shl rcx, 4
	mov qword ptr [rbx + rcx], rax
	mov rax, qword ptr [r15 + 8]
	mov qword ptr [rbx + rcx + 8], rax
.L102c24:
	inc r12
	jmp .L102bd4
.L102c29:
	mov eax, r14d
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size get_nearby_vehicle_handles, . - get_nearby_vehicle_handles
.endif

// Finds a handle in the nearby vehicle list.
.ifndef FROM_C_find_nearby_vehicle_index
	.section .text.find_nearby_vehicle_index,"ax",@progbits
	.globl find_nearby_vehicle_index
	.type find_nearby_vehicle_index,@function
find_nearby_vehicle_index:
	mov rcx, qword ptr [rip + picked_vehicle_handles]
	xor edx, edx
	add rcx, 8
	push -1
	pop rax
.L102cfc:
	movsxd rsi, dword ptr [rip + nearby_vehicle_count]
	cmp rdx, rsi
	jge .L102d2b
	cmp rdx, 63
	ja .L102d2b
	mov rsi, qword ptr [rcx - 8]
	cmp rsi, qword ptr [rdi]
	jne .L102d20
	mov rsi, qword ptr [rcx]
	cmp rsi, qword ptr [rdi + 8]
	je .L102d29
.L102d20:
	inc rdx
	add rcx, 16
	jmp .L102cfc
.L102d29:
	mov eax, edx
.L102d2b:
	ret
	.size find_nearby_vehicle_index, . - find_nearby_vehicle_index
.endif

// Checks that no player or mission ped sits in any vehicle seat.
.ifndef FROM_C_are_vehicle_seats_clear
	.section .text.are_vehicle_seats_clear,"ax",@progbits
	.globl are_vehicle_seats_clear
	.type are_vehicle_seats_clear,@function
are_vehicle_seats_clear:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov rbx, rdi
	mov edi, GAME_E0DBCB0
	call read_game_global_pointer
	mov r15, rax
	xor r14d, r14d
	push 1
	pop r12
.L102e44:
	cmp r14d, 16
	je .L102ebb
	mov rdi, rbx
	mov esi, r14d
	call get_vehicle_seat_occupant
	cmp eax, 131071
	jne .L102e61
	xor r13d, r13d
	jmp .L102e6b
.L102e61:
	mov edi, eax
	call get_ped_by_pool_index
	mov r13, rax
.L102e6b:
	mov edi, GAME_B4F6398
	call read_game_global_pointer
	test r13, r13
	setne cl
	test rax, rax
	setne dl
	and dl, cl
	cmp dl, 1
	jne .L102e9d
	mov ecx, dword ptr [r13 + 156]
	and ecx, 131071
	cmp byte ptr [rax + rcx], 4
	jbe .L102ea2
	jmp .L102eb6
.L102e9d:
	test r13, r13
	je .L102eb6
.L102ea2:
	cmp r13, r15
	je .L102ebb
	mov rdi, r13
	mov esi, r12d
	call is_entity_population_type
	test eax, eax
	je .L102ebb
.L102eb6:
	inc r14d
	jmp .L102e44
.L102ebb:
	xor eax, eax
	cmp r14d, 16
	setae al
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size are_vehicle_seats_clear, . - are_vehicle_seats_clear
.endif

// Unsure: applies a script call to every part of a vehicle fragment list.
.ifndef FROM_C_set_vehicle_doors_or_parts
	.section .text.set_vehicle_doors_or_parts,"ax",@progbits
	.globl set_vehicle_doors_or_parts
	.type set_vehicle_doors_or_parts,@function
set_vehicle_doors_or_parts:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 88
	mov ebx, esi
	mov r14, rdi
	call get_entity_from_handle
	test rax, rax
	je .L10346b
	cmp byte ptr [rax + 48], 2
	jne .L10346b
	mov edi, dword ptr [rax + 156]
	mov eax, GAME_CODE_411310
	call rax
	test rax, rax
	je .L10346b
	mov rcx, qword ptr [rax + 48]
	mov qword ptr [rbp - 48], rcx
	jmp .L103475
.L10346b:
	xor eax, eax
	mov qword ptr [rbp - 48], 0
.L103475:
	vmovups xmm0, xmmword ptr [r14]
	vmovaps xmmword ptr [rbp - 96], xmm0
	vxorps xmm0, xmm0, xmm0
	vmovups xmmword ptr [rbp - 72], xmm0
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [rbp - 128], ymm0
	test ebx, ebx
	je .L1034b4
	cmp qword ptr [rbp - 48], 0
	je .L1034d4
	mov eax, dword ptr [rax + 36]
	mov ecx, eax
	sar ecx, 31
	andn ecx, ecx, eax
	cmp ecx, 16
	push 16
	pop rax
	cmovl eax, ecx
	jmp .L1034d6
.L1034b4:
	lea rsi, [rbp - 96]
	mov qword ptr [rsi + 16], 1
	push 3
	pop rdx
	lea rcx, [rbp - 128]
	mov edi, NATIVE_SET_VEHICLE_DOORS_SHUT
	vzeroupper
	call call_native_guarded
.L1034d4:
	xor eax, eax
.L1034d6:
	imul r13, rax, 192
	xor r12d, r12d
	lea rbx, [rbp - 96]
	push 5
	pop r14
	lea r15, [rbp - 128]
.L1034ec:
	cmp r13, r12
	je .L10351d
	mov rax, qword ptr [rbp - 48]
	mov edi, NATIVE_SET_VEHICLE_DOOR_OPEN
	mov rsi, rbx
	mov edx, r14d
	mov rcx, r15
	mov eax, dword ptr [rax + r12 + 96]
	mov qword ptr [rbp - 80], rax
	vzeroupper
	call call_native_guarded
	add r12, 192
	jmp .L1034ec
.L10351d:
	add rsp, 88
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
	.size set_vehicle_doors_or_parts, . - set_vehicle_doors_or_parts
.endif

// Returns the living ambient driver of a vehicle.
.ifndef FROM_C_get_vehicle_driver_ped
	.section .text.get_vehicle_driver_ped,"ax",@progbits
	.globl get_vehicle_driver_ped
	.type get_vehicle_driver_ped,@function
get_vehicle_driver_ped:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov rbx, rsi
	xor esi, esi
	call get_vehicle_seat_occupant
	cmp eax, 131071
	jne .L1035ad
	vxorps xmm0, xmm0, xmm0
	vmovups xmmword ptr [rbx], xmm0
	jmp .L1035df
.L1035ad:
	mov edi, eax
	call get_ped_by_pool_index
	vxorps xmm0, xmm0, xmm0
	vmovups xmmword ptr [rbx], xmm0
	test rax, rax
	je .L1035df
	mov r14, rax
	push 1
	pop rsi
	mov rdi, rax
	call is_entity_population_type
	test eax, eax
	je .L1035df
	mov rdi, r14
	call is_entity_type_state_three
	test eax, eax
	je .L1035e6
.L1035df:
	xor eax, eax
.L1035e1:
	pop rbx
	pop r14
	pop rbp
	ret
.L1035e6:
	mov rdi, r14
	mov rsi, rbx
	call get_entity_script_handle
	mov rdi, rbx
	call get_entity_from_handle
	mov rcx, rax
	xor eax, eax
	cmp rcx, r14
	cmove rax, r14
	jmp .L1035e1
	.size get_vehicle_driver_ped, . - get_vehicle_driver_ped
.endif

// Runs one of several repair, damage or state actions on a vehicle.
.ifndef FROM_C_apply_vehicle_action
	.section .text.apply_vehicle_action,"ax",@progbits
	.globl apply_vehicle_action
	.type apply_vehicle_action,@function
apply_vehicle_action:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 248
	mov r13d, edx
	mov r15d, esi
	mov r14, rdi
	cmp esi, 1
	jne .L1036d2
	mov rdi, r14
	call sync_player_vehicle_scale_state
	mov rax, qword ptr [r14]
	vxorps xmm0, xmm0, xmm0
	mov qword ptr [rbp - 80], rax
	mov rcx, qword ptr [r14 + 8]
	vmovups ymmword ptr [rbp - 112], ymm0
	mov qword ptr [rbp - 72], rcx
	mov qword ptr [rbp - 64], 1065353216
	jmp .L10370b
.L1036d2:
	mov rax, qword ptr [r14]
	vxorps xmm0, xmm0, xmm0
	mov qword ptr [rbp - 80], rax
	mov rcx, qword ptr [r14 + 8]
	vmovups ymmword ptr [rbp - 112], ymm0
	mov qword ptr [rbp - 72], rcx
	mov qword ptr [rbp - 64], 1065353216
	cmp r15d, 5
	je .L103799
	cmp r15d, 3
	jne .L10370b
	lea rsi, [rbp - 80]
	jmp .L1037a2
.L10370b:
	mov qword ptr [rbp - 160], rax
	mov qword ptr [rbp - 152], rcx
	and qword ptr [rbp - 144], 0
	mov qword ptr [rbp - 136], 1
	mov qword ptr [rbp - 192], rax
	mov qword ptr [rbp - 184], rcx
	and qword ptr [rbp - 128], 0
	and qword ptr [rbp - 176], 0
	test r13d, r13d
	je .L103767
	lea rsi, [rbp - 192]
	push 3
	pop rdx
	lea rcx, [rbp - 112]
	mov edi, NATIVE_SET_ENTITY_INVINCIBLE
	vzeroupper
	call call_native_guarded
.L103767:
	lea eax, [r15 - 4]
	cmp eax, 5
	ja .L1038ee
	lea rcx, [rip + jpt_103782]
	movsxd rax, dword ptr [rcx + 4*rax]
	add rax, rcx
	jmp rax
	mov rdi, r14
	mov esi, 2243836350
	vzeroupper
	call call_vehicle_damage_native
	jmp .L103a02
.L103799:
	lea rsi, [rbp - 80]
	and qword ptr [rsi + 16], 0
.L1037a2:
	push 3
	pop rdx
	lea rcx, [rbp - 112]
	mov edi, NATIVE_SET_PETROL_LEVEL_FRACTION
	jmp .L103a22
	mov rdi, r14
	vzeroupper
	call get_entity_from_handle
	test rax, rax
	je .L10386b
	vmovss xmm0, dword ptr [rax + 80]
	vbroadcastss xmm1, dword ptr [rip + int_2402b4]
	mov r12, rax
	vxorps xmm0, xmm0, xmm1
	vmovss xmm1, dword ptr [rax + 84]
	call atan2_approx
	vmulss xmm1, xmm0, dword ptr [rip + int_240344]
	lea rax, [rbp - 208]
	lea rcx, [rbp - 288]
	mov ebx, r13d
	lea r13, [rbp - 232]
	mov rdi, r12
	vmovss dword ptr [rbp - 44], xmm0
	and qword ptr [rax], 0
	mov rsi, r13
	vmovss dword ptr [rax + 8], xmm1
	mov rax, qword ptr [r14]
	mov qword ptr [rcx], rax
	mov rax, qword ptr [r14 + 8]
	mov qword ptr [rcx + 8], rax
	call get_entity_coords_2d
	vmovss xmm2, dword ptr [r12 + 120]
	vmovss xmm0, dword ptr [r13]
	vmovss xmm1, dword ptr [r13 + 4]
	vmovss xmm3, dword ptr [rbp - 44]
	lea rdi, [rbp - 288]
	mov r13d, ebx
	vaddss xmm2, xmm2, dword ptr [rip + int_23fd10]
	call set_entity_position
	mov rdi, r14
	lea rsi, [rbp - 208]
	call set_entity_rotation_radians
.L10386b:
	mov rax, qword ptr [r14]
	lea rsi, [rbp - 288]
	vmovss xmm0, dword ptr [rip + int_2404fc]
	xor edx, edx
	cmp r15d, 8
	mov edi, NATIVE_SET_VEHICLE_ON_GROUND_PROPERLY
	lea rcx, [rbp - 112]
	sete dl
	mov qword ptr [rsi], rax
	mov rax, qword ptr [r14 + 8]
	mov qword ptr [rsi + 8], rax
	mov eax, NATIVE_EXPLODE_VEHICLE
	vmovups ymmword ptr [rsi + 16], ymm0
	cmove rdi, rax
	add edx, 5
	vzeroupper
	call call_native_guarded
	cmp r15d, 4
	je .L1038f9
	cmp r15d, 7
	jne .L1038ee
	xor ebx, ebx
.L1038c1:
	cmp rbx, 4
	je .L1038ee
	vmovaps xmm0, xmmword ptr [rip + vehicles_block_242340]
	mov rdi, r14
	vmovaps xmmword ptr [rbp - 224], xmm0
	mov esi, dword ptr [rbp + 4*rbx - 224]
	vzeroupper
	call call_vehicle_damage_native
	inc rbx
	jmp .L1038c1
.L1038ee:
	cmp r15d, 4
	jle .L1038fe
	jmp .L103a02
.L1038f9:
	and qword ptr [rbp - 64], 0
.L1038fe:
	lea rsi, [rbp - 80]
	push 3
	pop rdx
	lea rcx, [rbp - 112]
	mov edi, NATIVE_SET_VEHICLE_ENGINE_HEALTH
	vzeroupper
	call call_native_guarded
	cmp r15d, 1
	jne .L103993
	lea rbx, [rbp - 80]
	mov dword ptr [rbp - 44], r13d
	push 3
	pop r12
	lea r13, [rbp - 112]
	mov edi, NATIVE_SET_VEHICLE_BODY_HEALTH
	mov rsi, rbx
	mov edx, r12d
	mov rcx, r13
	call call_native_guarded
	mov edi, NATIVE_SET_VEHICLE_PETROL_TANK_HEALTH
	mov rsi, rbx
	mov edx, r12d
	mov rcx, r13
	call call_native_guarded
	xor eax, eax
	lea rbx, [rbp - 160]
.L10395b:
	mov qword ptr [rbp - 144], rax
	cmp rax, 7
	ja .L103987
	mov edi, NATIVE_SET_VEHICLE_TYRE_FIXED
	mov rsi, rbx
	mov edx, r12d
	mov rcx, r13
	call call_native_guarded
	mov rax, qword ptr [rbp - 144]
	inc rax
	jmp .L10395b
.L103987:
	and qword ptr [rbp - 144], 0
	mov r13d, dword ptr [rbp - 44]
.L103993:
	cmp r15d, 2
	jg .L103a02
	lea rsi, [rbp - 160]
	push 3
	pop rdx
	lea rcx, [rbp - 112]
	mov edi, NATIVE_SET_VEHICLE_UNDRIVEABLE
	call call_native_guarded
	cmp r15d, 1
	jne .L1039cc
	lea rsi, [rbp - 160]
	push 2
	pop rdx
	lea rcx, [rbp - 112]
	mov edi, NATIVE_SET_VEHICLE_FIXED
	jmp .L1039fd
.L1039cc:
	cmp r15d, 2
	jne .L103a02
	mov rdi, r14
	call get_entity_from_handle
	mov rdi, rax
	call reset_vehicle_visual_damage
	lea rsi, [rbp - 160]
	mov qword ptr [rsi + 16], 1
	push 5
	pop rdx
	lea rcx, [rbp - 112]
	mov edi, NATIVE_SET_VEHICLE_ENGINE_ON
.L1039fd:
	call call_native_guarded
.L103a02:
	test r13d, r13d
	je .L103a2a
	lea rsi, [rbp - 192]
	mov qword ptr [rsi + 16], 1
	push 3
	pop rdx
	lea rcx, [rbp - 112]
	mov edi, NATIVE_SET_ENTITY_INVINCIBLE
.L103a22:
	vzeroupper
	call call_native_guarded
.L103a2a:
	add rsp, 248
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
	.size apply_vehicle_action, . - apply_vehicle_action
.endif

// Tells whether a handle equals the stored one.
.ifndef FROM_C_is_locked_target_entity
	.section .text.is_locked_target_entity,"ax",@progbits
	.globl is_locked_target_entity
	.type is_locked_target_entity,@function
is_locked_target_entity:
	xor eax, eax
	cmp byte ptr [rip + vehicles_byte_2e3510], 0
	je .L103a66
	mov rcx, qword ptr [rip + protected_vehicle_handles]
	cmp rcx, qword ptr [rdi]
	jne .L103a66
	mov rcx, qword ptr [rip + vehicles_long_2e3508]
	xor eax, eax
	cmp rcx, qword ptr [rdi + 8]
	sete al
.L103a66:
	ret
	.size is_locked_target_entity, . - is_locked_target_entity
.endif

// Adds speed to a vehicle along its forward direction.
.ifndef FROM_C_boost_vehicle_forward
	.section .text.boost_vehicle_forward,"ax",@progbits
	.globl boost_vehicle_forward
	.type boost_vehicle_forward,@function
boost_vehicle_forward:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 88
	vmovaps xmmword ptr [rbp - 48], xmm0
	mov r14, rdi
	call get_entity_from_handle
	test rax, rax
	je .L103b1a
	cmp byte ptr [rax + 48], 2
	mov rbx, rax
	jne .L103b1a
	vmovups xmm0, xmmword ptr [r14]
	lea r14, [rbp - 112]
	lea r15, [rbp - 80]
	vmovaps xmmword ptr [r14], xmm0
	vxorps xmm0, xmm0, xmm0
	vmovaps xmmword ptr [r14 + 16], xmm0
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [r15], ymm0
	push 3
	pop rdx
	mov edi, NATIVE_GET_ENTITY_SPEED_VECTOR
	mov rsi, r14
	mov rcx, r15
	vzeroupper
	call call_native_guarded
	vmovaps xmm3, xmmword ptr [rbp - 48]
	vmovss xmm0, dword ptr [rbx + 88]
	vmovsd xmm1, qword ptr [r15]
	vmovsd xmm2, qword ptr [rbx + 80]
	vfmadd213ss xmm0, xmm3, dword ptr [r15 + 8]
	vbroadcastss xmm3, xmm3
	vfmadd213ps xmm3, xmm2, xmm1
	vmovlps qword ptr [r14 + 16], xmm3
	vmovss dword ptr [r14 + 24], xmm0
	and dword ptr [r14 + 28], 0
	push 4
	pop rdx
	mov edi, NATIVE_SET_ENTITY_VELOCITY
	mov rsi, r14
	mov rcx, r15
	call call_native_guarded
.L103b1a:
	add rsp, 88
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size boost_vehicle_forward, . - boost_vehicle_forward
.endif

// Adds upward velocity to an entity.
.ifndef FROM_C_launch_entity_upward
	.section .text.launch_entity_upward,"ax",@progbits
	.globl launch_entity_upward
	.type launch_entity_upward,@function
launch_entity_upward:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 64
	vmovups xmm0, xmmword ptr [rdi]
	lea rbx, [rbp - 80]
	lea r14, [rbp - 48]
	vmovaps xmmword ptr [rbx], xmm0
	vxorps xmm0, xmm0, xmm0
	vmovaps xmmword ptr [rbx + 16], xmm0
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [r14], ymm0
	push 3
	pop rdx
	mov edi, NATIVE_GET_ENTITY_SPEED_VECTOR
	mov rsi, rbx
	mov rcx, r14
	vzeroupper
	call call_native_guarded
	vmovss xmm0, dword ptr [r14 + 8]
	mov rax, qword ptr [r14]
	vaddss xmm0, xmm0, dword ptr [rip + int_23fe10]
	mov qword ptr [rbx + 16], rax
	vmovss dword ptr [rbx + 24], xmm0
	and dword ptr [rbx + 28], 0
	push 4
	pop rdx
	mov edi, NATIVE_SET_ENTITY_VELOCITY
	mov rsi, rbx
	mov rcx, r14
	call call_native_guarded
	add rsp, 64
	pop rbx
	pop r14
	pop rbp
	ret
	.size launch_entity_upward, . - launch_entity_upward
.endif

// Chooses and applies mods, paint or random parts to a vehicle.
.ifndef FROM_C_upgrade_vehicle_mods
	.section .text.upgrade_vehicle_mods,"ax",@progbits
	.globl upgrade_vehicle_mods
	.type upgrade_vehicle_mods,@function
upgrade_vehicle_mods:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 120
	mov dword ptr [rbp - 44], esi
	mov r13, rdi
	call get_entity_from_handle
	mov rbx, rax
	test rax, rax
	je .L103e86
	cmp byte ptr [rbx + 48], 2
	jne .L103e86
	mov edi, dword ptr [rbx + 156]
	mov eax, GAME_CODE_A9CB50
	call rax
	mov r15, rax
	jmp .L103e89
.L103e86:
	xor r15d, r15d
.L103e89:
	vmovups xmm0, xmmword ptr [r13]
	vmovaps xmmword ptr [rbp - 96], xmm0
	and qword ptr [rbp - 80], 0
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [rbp - 160], ymm0
	test r15, r15
	je .L104288
	mov r14, qword ptr [rip + vehicle_upgrade_buffer]
	mov edx, 992
	xor esi, esi
	mov rdi, r14
	vzeroupper
	call memset
	imul eax, dword ptr [rip + menu_frame_counter], 2654435761
	mov r12d, dword ptr [rbp - 44]
	mov rdi, rbx
	mov rsi, r15
	mov r8, r14
	mov qword ptr [rbp - 120], rbx
	xor dword ptr [rip + vehicle_mod_random_state], eax
	xor eax, eax
	cmp r12d, 2
	sete al
	xor ecx, ecx
	test r12d, r12d
	sete cl
	xor edx, edx
	mov dword ptr [rip + vehicle_mod_list_mode], eax
	call list_vehicle_mod_options
	and dword ptr [rip + vehicle_mod_list_mode], 0
	test r12d, r12d
	je .L1040e7
	and dword ptr [rbp - 72], 0
	mov rdi, r15
	mov esi, 1606258253
	mov qword ptr [rbp - 104], r13
	mov qword ptr [rbp - 112], r15
	call find_vehicle_part_of_slot
	and dword ptr [rbp - 68], 0
	test rax, rax
	je .L103f90
	mov r15, rax
	xor ebx, ebx
	lea r13, [rbp - 68]
.L103f41:
	mov edi, 1606258253
	mov rsi, r13
	call find_recipe_token_entry
	test rax, rax
	je .L103f90
	mov rdi, rax
	mov r14, rax
	call count_slots_of_type_sixteen
	mov rdi, r15
	mov r12d, eax
	call count_slots_of_type_sixteen
	cmp r12d, eax
	jne .L103f41
	cmp dword ptr [rbp - 44], 2
	je .L103f81
	inc ebx
	mov edi, ebx
	call get_random_below_1049e0
	test eax, eax
	jne .L103f41
.L103f81:
	mov eax, dword ptr [r14 + 28]
	mov rcx, qword ptr [rip + vehicle_upgrade_buffer]
	mov dword ptr [rcx], eax
	jmp .L103f41
.L103f90:
	cmp dword ptr [rbp - 44], 2
	jne .L103fc4
	mov eax, dword ptr [rip + vehicle_upgrade_level]
	cmp eax, 2
	jl .L103fc4
	mov eax, dword ptr [rip + vehicle_upgrade_level]
	mov rdx, qword ptr [rip + vehicle_upgrade_buffer]
	mov esi, 3370806902
	mov ecx, 4162717170
	cmp eax, 2
	cmove ecx, esi
	mov dword ptr [rdx + 336], ecx
.L103fc4:
	lea rcx, [rip + data_271590]
	lea r15, [rbp - 96]
	xor r13d, r13d
	mov qword ptr [rbp - 64], 0
.L103fda:
	cmp r13, 123
	je .L104099
	mov rax, qword ptr [rip + vehicle_upgrade_buffer]
	mov ebx, dword ptr [rax + 4*r13]
	test ebx, ebx
	je .L10408d
	mov r12, r15
	mov r15d, dword ptr [rcx]
	mov rdi, qword ptr [rbp - 112]
	mov qword ptr [rbp - 56], rcx
	mov esi, r15d
	call find_vehicle_part_of_slot
	mov r14, rax
	test rax, rax
	je .L10401b
	cmp dword ptr [r14 + 28], ebx
	je .L10402b
.L10401b:
	mov rdi, qword ptr [rbp - 120]
	mov esi, r15d
	call is_protagonist_model_vehicle
	test eax, eax
	je .L104030
.L10402b:
	mov r15, r12
	jmp .L104089
.L104030:
	mov r15, r12
	test r14, r14
	push 3
	pop rdx
	lea r12, [rbp - 160]
	je .L104069
	mov eax, dword ptr [r14 + 28]
	mov edi, NATIVE_REMOVE_MOD_ITEM_FROM_VEHICLE
	mov rsi, r15
	mov rcx, r12
	mov ebx, edx
	mov qword ptr [rbp - 80], rax
	call call_native_guarded
	mov rax, qword ptr [rip + vehicle_upgrade_buffer]
	mov edx, ebx
	mov ebx, dword ptr [rax + 4*r13]
.L104069:
	mov eax, ebx
	mov edi, NATIVE_ADD_MOD_ITEM_TO_VEHICLE
	mov rsi, r15
	mov rcx, r12
	mov qword ptr [rbp - 80], rax
	call call_native_guarded
	mov rax, qword ptr [rbp - 64]
	inc eax
	mov qword ptr [rbp - 64], rax
.L104089:
	mov rcx, qword ptr [rbp - 56]
.L10408d:
	inc r13
	add rcx, 8
	jmp .L103fda
.L104099:
	xor r15d, r15d
	lea r12, [rbp - 72]
	xor r13d, r13d
.L1040a3:
	cmp dword ptr [rbp - 44], 2
	je .L104135
	mov edi, 4256499915
	mov rsi, r12
	call find_recipe_token_entry
	test rax, rax
	je .L10415f
	mov rdi, rax
	mov r14, rax
	call get_token_paint_data
	test eax, eax
	je .L1040a3
	inc r13d
	mov edi, r13d
	call get_random_below_1049e0
	test eax, eax
	jne .L1040a3
	mov r15d, dword ptr [r14 + 28]
	jmp .L1040a3
.L1040e7:
	mov rax, qword ptr [rip + vehicle_upgrade_buffer]
	mov ecx, 0
	mov eax, dword ptr [rax + 984]
	mov qword ptr [rbp - 80], rax
	test rax, rax
	je .L104127
	lea rsi, [rbp - 96]
	push 3
	pop rdx
	lea rcx, [rbp - 160]
	mov edi, NATIVE_APPLY_VEHICLE_PRESET_BY_HASH
	call call_native_guarded
	mov rax, qword ptr [rip + vehicle_upgrade_buffer]
	mov ecx, dword ptr [rax + 984]
.L104127:
	lea rax, [rip + vehicle_upgrade_context]
	mov dword ptr [rax], ecx
	jmp .L104288
.L104135:
	mov eax, dword ptr [rip + vehicle_upgrade_level]
	mov rbx, qword ptr [rbp - 104]
	cmp eax, 1
	jg .L104182
	xor edi, edi
	mov esi, 200
	mov edx, 200
	mov ecx, 206
	call find_closest_paint_token
	mov r15d, eax
	jmp .L104163
.L10415f:
	mov rbx, qword ptr [rbp - 104]
.L104163:
	test r15d, r15d
	je .L104178
	push 2
	pop rcx
	mov rdi, rbx
	mov esi, r15d
	xor edx, edx
	call apply_vehicle_recipe_token
.L104178:
	cmp dword ptr [rbp - 44], 2
	jne .L10427a
.L104182:
	mov eax, dword ptr [rip + vehicle_upgrade_level]
	cmp eax, 1
	jne .L1041bd
	mov edi, 3599834048
	call find_vehicle_model_info
	test rax, rax
	je .L1041bd
	mov eax, 3599834048
	lea rsi, [rbp - 96]
	mov qword ptr [rsi + 16], rax
	push 3
	pop rdx
	lea rcx, [rbp - 160]
	mov edi, NATIVE_ADD_MOD_ITEM_TO_VEHICLE
	call call_native_guarded
.L1041bd:
	lea rax, [rip + data_272264]
	xor ebx, ebx
	lea rsi, [rbp - 96]
	push 3
	pop rdx
	lea rcx, [rbp - 160]
.L1041d4:
	cmp dword ptr [rip + vehicle_upgrade_level], 0
	jne .L10427a
	cmp rbx, 3
	jae .L10427a
	mov r15, rsi
	mov esi, dword ptr [rax]
	mov rdi, qword ptr [rbp - 112]
	mov r13, rcx
	mov r12d, edx
	mov qword ptr [rbp - 56], rax
	call find_vehicle_part_of_slot
	test rax, rax
	je .L10423b
	lea rcx, [rip + data_2682e0]
	mov eax, dword ptr [rax + 28]
	mov rsi, r15
	mov edx, r12d
	mov r14d, dword ptr [rcx + 4*rbx + 72]
	mov rcx, r13
	cmp eax, r14d
	je .L10426a
	mov edi, NATIVE_REMOVE_MOD_ITEM_FROM_VEHICLE
	mov rsi, r15
	mov edx, r12d
	mov qword ptr [rbp - 80], rax
	call call_native_guarded
	jmp .L104247
.L10423b:
	lea rax, [rip + data_2682e0]
	mov r14d, dword ptr [rax + 4*rbx + 72]
.L104247:
	mov eax, r14d
	mov rcx, r13
	mov edi, NATIVE_ADD_MOD_ITEM_TO_VEHICLE
	mov rsi, r15
	mov edx, r12d
	mov qword ptr [rbp - 80], rax
	call call_native_guarded
	mov rcx, r13
	mov edx, r12d
	mov rsi, r15
.L10426a:
	mov rax, qword ptr [rbp - 56]
	inc rbx
	add rax, 4
	jmp .L1041d4
.L10427a:
	lea rax, [rip + vehicle_upgrade_context]
	mov rcx, qword ptr [rbp - 64]
	mov dword ptr [rax + 4], ecx
.L104288:
	add rsp, 120
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
	.size upgrade_vehicle_mods, . - upgrade_vehicle_mods
.endif

// Unsure: records the player vehicle for a pending refresh.
.ifndef FROM_C_sync_player_vehicle_scale_state
	.section .text.sync_player_vehicle_scale_state,"ax",@progbits
	.globl sync_player_vehicle_scale_state
	.type sync_player_vehicle_scale_state,@function
sync_player_vehicle_scale_state:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov rbx, qword ptr [rip + resized_vehicle]
	mov r15, qword ptr [rbx]
	test r15, r15
	je .L104349
	mov r14, rdi
	call get_entity_from_handle
	cmp r15, rax
	jne .L104349
	mov r15d, dword ptr [rbx + 58420]
	mov rdi, rbx
	call end_vehicle_resizing
	cmp r15d, 100
	je .L104349
	mov dword ptr [rbx + 58428], r15d
	mov dword ptr [rbx + 58432], 90
	mov rax, qword ptr [r14]
	mov qword ptr [rbx + 56], rax
	mov rax, qword ptr [r14 + 8]
	mov qword ptr [rbx + 64], rax
.L104349:
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size sync_player_vehicle_scale_state, . - sync_player_vehicle_scale_state
.endif

// Unsure: calls a nine argument script function on a vehicle.
.ifndef FROM_C_call_vehicle_damage_native
	.section .text.call_vehicle_damage_native,"ax",@progbits
	.globl call_vehicle_damage_native
	.type call_vehicle_damage_native,@function
call_vehicle_damage_native:
	push rbp
	mov rbp, rsp
	sub rsp, 112
	vmovups xmm0, xmmword ptr [rdi]
	lea rax, [rbp - 112]
	mov ecx, esi
	vmovaps xmmword ptr [rax], xmm0
	vmovaps ymm0, ymmword ptr [rip + block_244e40]
	mov qword ptr [rax + 16], rcx
	lea rcx, [rbp - 32]
	vmovups ymmword ptr [rax + 24], ymm0
	vxorps xmm0, xmm0, xmm0
	vmovups xmmword ptr [rax + 56], xmm0
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [rcx], ymm0
	push 9
	pop rdx
	mov edi, GAME_4EF2620
	mov rsi, rax
	vzeroupper
	call call_native_guarded
	add rsp, 112
	pop rbp
	ret
	.size call_vehicle_damage_native, . - call_vehicle_damage_native
.endif

// Clears damage and deformation records of a vehicle.
.ifndef FROM_C_reset_vehicle_visual_damage
	.section .text.reset_vehicle_visual_damage,"ax",@progbits
	.globl reset_vehicle_visual_damage
	.type reset_vehicle_visual_damage,@function
reset_vehicle_visual_damage:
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
	mov eax, GAME_CODE_68BDB0
	mov edi, ebx
	call rax
	mov rbx, rax
	test rax, rax
	je .L1043df
	mov r15, qword ptr [rbx + 240]
	jmp .L1043e2
.L1043df:
	xor r15d, r15d
.L1043e2:
	test r14, r14
	je .L1043f6
	push 2
	pop rsi
	mov eax, GAME_CODE_3766730
	mov rdi, r14
	xor edx, edx
	call rax
.L1043f6:
	test r15, r15
	je .L10440c
	mov ecx, dword ptr [rbx + 236]
	cmp ecx, 8
	push 8
	pop rax
	cmovb eax, ecx
	jmp .L10440e
.L10440c:
	xor eax, eax
.L10440e:
	imul rax, rax, 288
	xor ecx, ecx
.L104417:
	cmp rax, rcx
	je .L10442e
	mov byte ptr [r15 + rcx + 237], 0
	add rcx, 288
	jmp .L104417
.L10442e:
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size reset_vehicle_visual_damage, . - reset_vehicle_visual_damage
.endif

// Clears pending requests that match a vehicle or an id.
.ifndef FROM_C_clear_pending_vehicle_request
	.section .text.clear_pending_vehicle_request,"ax",@progbits
	.globl clear_pending_vehicle_request
	.type clear_pending_vehicle_request,@function
clear_pending_vehicle_request:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov rbx, rdi
	test esi, esi
	je .L1046fc
	cmp esi, dword ptr [rip + int_2e3530]
	jne .L1046fc
	and dword ptr [rip + int_2e3530], 0
.L1046f1:
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
.L1046fc:
	xor r14d, r14d
	lea r15, [rip + pending_vehicle_requests]
.L104706:
	cmp r14, 128
	je .L1046f1
	lea rdi, [r15 + r14]
	mov rsi, rbx
	call is_same_entity_handle
	test eax, eax
	je .L104725
	and dword ptr [r14 + r15 + 16], 0
.L104725:
	add r14, 32
	jmp .L104706
	.size clear_pending_vehicle_request, . - clear_pending_vehicle_request
.endif

// Collects the mod options of a vehicle from the game's kit data.
.ifndef FROM_C_list_vehicle_mod_options
	.section .text.list_vehicle_mod_options,"ax",@progbits
	.globl list_vehicle_mod_options
	.type list_vehicle_mod_options,@function
list_vehicle_mod_options:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	mov r14, rdi
	mov edi, GAME_D065208
	mov qword ptr [rbp - 64], r8
	mov dword ptr [rbp - 72], ecx
	mov dword ptr [rbp - 68], edx
	mov r15, rsi
	call read_game_global_pointer
	mov edi, GAME_EA7DAC0
	mov rbx, rax
	call read_game_global_pointer
	mov r12, rax
	mov rax, qword ptr [r14 + 32]
	xor r13d, r13d
	test rbx, rbx
	je .L104793
	mov rdi, qword ptr [rbx + 24]
	mov ebx, dword ptr [rbx + 20]
	jmp .L104797
.L104793:
	xor edi, edi
	xor ebx, ebx
.L104797:
	test rax, rax
	sete cl
	test r12, r12
	sete dl
	test rdi, rdi
	sete sil
	or sil, dl
	cmp ebx, 100001
	setae dl
	or dl, sil
	or dl, cl
	je .L1047cf
.L1047bd:
	mov eax, r13d
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L1047cf:
	mov rax, qword ptr [rax + 96]
	mov qword ptr [rbp - 56], rdi
	mov rdi, r14
	mov esi, GAME_A6B3FB0
	mov qword ptr [rbp - 48], rax
	call find_entity_component_by_type
	cmp dword ptr [rip + vehicle_mod_list_mode], 0
	mov qword ptr [rip + vehicles_long_2e35d0], rax
	je .L104802
	mov dword ptr [rip + vehicle_mod_list_mode], 1
.L104802:
	xor r13d, r13d
	cmp dword ptr [rbp - 72], 0
	mov r9, qword ptr [rbp - 56]
	mov r10, qword ptr [rbp - 48]
	je .L104907
.L104817:
	cmp dword ptr [rip + vehicle_mod_list_mode], 0
	je .L10482a
	mov dword ptr [rip + vehicle_mod_list_mode], 2
.L10482a:
	mov rsi, qword ptr [rbp - 64]
	mov ebx, ebx
	xor r14d, r14d
.L104833:
	cmp r14, rbx
	jae .L1047bd
	cmp r13d, 2559
	jg .L1047bd
	mov r15d, dword ptr [r9 + 4*r14]
	test r15, r15
	je .L1048ff
	cmp qword ptr [r12 + r15], GAME_A516330
	jne .L1048ff
	cmp byte ptr [r12 + r15 + 25], 1
	jne .L1048ff
	cmp qword ptr [r12 + r15 + 40], r10
	jne .L1048ff
	cmp dword ptr [rbp - 72], 0
	je .L10489f
	test rsi, rsi
	je .L1048d0
	mov edi, dword ptr [rsi + 988]
	inc edi
	mov dword ptr [rsi + 988], edi
	call get_random_below_1049e0
	test eax, eax
	je .L1048e8
	mov rsi, qword ptr [rbp - 64]
	jmp .L1048f7
.L10489f:
	mov rax, qword ptr [r12 + r15 + 16]
	test rax, rax
	je .L1048ff
	mov rdi, qword ptr [rax + 40]
	mov esi, dword ptr [rax + 32]
	mov edx, dword ptr [rbp - 68]
	mov r8, qword ptr [rbp - 64]
	mov ecx, r13d
	call collect_mod_group_tokens
	mov r10, qword ptr [rbp - 48]
	mov r9, qword ptr [rbp - 56]
	mov rsi, qword ptr [rbp - 64]
	mov r13d, eax
	jmp .L1048ff
.L1048d0:
	mov eax, dword ptr [r12 + r15 + 28]
	mov rcx, qword ptr [rip + model_entry_table]
	movsxd rdx, r13d
	inc r13d
	mov qword ptr [rcx + 8*rdx], rax
	jmp .L1048ff
.L1048e8:
	mov eax, dword ptr [r12 + r15 + 28]
	mov rsi, qword ptr [rbp - 64]
	mov dword ptr [rsi + 984], eax
.L1048f7:
	mov r9, qword ptr [rbp - 56]
	mov r10, qword ptr [rbp - 48]
.L1048ff:
	inc r14
	jmp .L104833
.L104907:
	mov edi, GAME_E0ECDD8
	call read_game_global_pointer
	test rax, rax
	je .L10492b
	mov rdx, qword ptr [rax + 24]
	mov ecx, dword ptr [r15 + 736]
	test rdx, rdx
	je .L104932
	mov eax, dword ptr [rax + 20]
	jmp .L104936
.L10492b:
	mov ecx, dword ptr [r15 + 736]
.L104932:
	xor edx, edx
	xor eax, eax
.L104936:
	mov r9, qword ptr [rbp - 56]
	mov r10, qword ptr [rbp - 48]
	test ecx, ecx
	je .L104817
	cmp eax, 9999
	ja .L104817
	mov eax, eax
	xor r13d, r13d
	xor esi, esi
.L104958:
	cmp rax, rsi
	je .L104817
	mov edi, dword ptr [rdx + 4*rsi]
	test rdi, rdi
	je .L104984
	cmp qword ptr [r12 + rdi], GAME_A5167A0
	jne .L104984
	cmp dword ptr [r12 + rdi + 28], ecx
	jne .L104984
	mov r8, qword ptr [r12 + rdi + 16]
	test r8, r8
	jne .L104989
.L104984:
	inc rsi
	jmp .L104958
.L104989:
	mov rdi, qword ptr [r8 + 48]
	mov esi, dword ptr [r8 + 40]
	mov edx, dword ptr [rbp - 68]
	mov r8, qword ptr [rbp - 64]
	xor ecx, ecx
	call collect_mod_group_tokens
	mov r10, qword ptr [rbp - 48]
	mov r9, qword ptr [rbp - 56]
	mov r13d, eax
	jmp .L104817
	.size list_vehicle_mod_options, . - list_vehicle_mod_options
.endif

// Counts entries of type 16 in a vehicle part list.
.ifndef FROM_C_count_slots_of_type_sixteen
	.section .text.count_slots_of_type_sixteen,"ax",@progbits
	.globl count_slots_of_type_sixteen
	.type count_slots_of_type_sixteen,@function
count_slots_of_type_sixteen:
	mov rcx, qword ptr [rdi + 80]
	mov edx, dword ptr [rdi + 72]
	movzx esi, byte ptr [rdi + 113]
	xor eax, eax
.L1049bc:
	test rcx, rcx
	je .L1049df
	cmp edx, 255
	ja .L1049df
	cmp rsi, rdx
	jae .L1049df
	xor edi, edi
	cmp dword ptr [rcx + 4*rsi], 16
	sete dil
	inc rsi
	add eax, edi
	jmp .L1049bc
.L1049df:
	ret
	.size count_slots_of_type_sixteen, . - count_slots_of_type_sixteen
.endif

// Tells whether an entity's model is one of two special hashes.
.ifndef FROM_C_is_protagonist_model_vehicle
	.section .text.is_protagonist_model_vehicle,"ax",@progbits
	.globl is_protagonist_model_vehicle
	.type is_protagonist_model_vehicle,@function
is_protagonist_model_vehicle:
	test rdi, rdi
	sete al
	cmp esi, 3475208003
	setne cl
	or cl, al
	jne .L104a31
	mov rax, qword ptr [rdi + 32]
	test rax, rax
	je .L104a31
	mov rax, qword ptr [rax + 96]
	jmp .L104a33
.L104a31:
	xor eax, eax
.L104a33:
	movabs rcx, -6983036599244723621
	movabs rdx, 9179884299607972142
	cmp rax, rcx
	sete cl
	cmp rax, rdx
	sete al
	or al, cl
	movzx eax, al
	ret
	.size is_protagonist_model_vehicle, . - is_protagonist_model_vehicle
.endif

// Counts and collects a vehicle's mod tokens by group.
.ifndef FROM_C_collect_mod_group_tokens
	.section .text.collect_mod_group_tokens,"ax",@progbits
	.globl collect_mod_group_tokens
	.type collect_mod_group_tokens,@function
collect_mod_group_tokens:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 56
	test r8, r8
	mov dword ptr [rbp - 44], ecx
	mov dword ptr [rbp - 48], edx
	mov r12, rdi
	mov qword ptr [rbp - 56], r8
	mov dword ptr [rbp - 76], esi
	sete al
	test rdi, rdi
	sete cl
	cmp esi, 4096
	setae dl
	or cl, al
	mov eax, esi
	or cl, dl
	mov qword ptr [rbp - 88], rax
	jne .L104ba8
	xor ebx, ebx
	lea r15, [rip + data_271590]
.L104aa8:
	cmp rbx, qword ptr [rbp - 88]
	je .L104ba8
	mov edi, dword ptr [r12 + 4*rbx]
	call find_vehicle_model_info
	mov qword ptr [rbp - 64], rax
	test rax, rax
	je .L104ba0
	mov rax, qword ptr [rbp - 64]
	cmp byte ptr [rax + 25], 1
	jne .L104ba0
	mov rdi, qword ptr [rbp - 64]
	call get_model_info_type_hash
	test eax, eax
	je .L104ba0
	mov r14d, eax
	xor r13d, r13d
.L104aed:
	cmp r13, 123
	je .L104ba0
	cmp dword ptr [r15 + 8*r13], r14d
	jne .L104b98
	cmp byte ptr [r15 + 8*r13 + 6], 0
	je .L104b98
	mov eax, dword ptr [rip + vehicle_mod_list_mode]
	cmp eax, 1
	je .L104b8c
	cmp eax, 2
	jne .L104b6d
	mov rax, qword ptr [rbp - 56]
	mov eax, dword ptr [rax + 4*r13]
	mov dword ptr [rbp - 72], eax
	test eax, eax
	je .L104b8c
	mov edi, r14d
	call find_mod_group_info
	test rax, rax
	je .L104b98
	cmp byte ptr [rax + 6], 1
	je .L104b98
	mov rsi, qword ptr [rbp - 64]
	mov rdi, rax
	mov qword ptr [rbp - 96], rax
	call find_current_group_choice
	mov edi, dword ptr [rbp - 72]
	mov dword ptr [rbp - 68], eax
	call find_vehicle_model_info
	mov rdi, qword ptr [rbp - 96]
	mov rsi, rax
	call find_current_group_choice
	cmp dword ptr [rbp - 68], eax
	ja .L104b8c
	jmp .L104b98
.L104b6d:
	mov rax, qword ptr [rbp - 56]
	mov edi, dword ptr [rax + 4*r13 + 492]
	inc edi
	mov dword ptr [rax + 4*r13 + 492], edi
	call get_random_below_1049e0
	test eax, eax
	jne .L104b98
.L104b8c:
	mov eax, dword ptr [r12 + 4*rbx]
	mov rcx, qword ptr [rbp - 56]
	mov dword ptr [rcx + 4*r13], eax
.L104b98:
	inc r13
	jmp .L104aed
.L104ba0:
	inc rbx
	jmp .L104aa8
.L104ba8:
	test r12, r12
	mov r14d, dword ptr [rbp - 44]
	setne al
	cmp qword ptr [rbp - 56], 0
	sete bl
	xor r15d, r15d
	and bl, al
.L104bbf:
	test bl, bl
	je .L104c51
	cmp dword ptr [rbp - 76], 4095
	ja .L104c56
	cmp r15, qword ptr [rbp - 88]
	jae .L104c56
	cmp r14d, 2559
	jg .L104c56
	mov rax, qword ptr [rip + model_entry_table]
	movsxd r13, r14d
	mov dl, 1
	xor ecx, ecx
.L104bf1:
	cmp rcx, r13
	jge .L104c0a
	test dl, 1
	je .L104c0a
	mov edx, dword ptr [r12 + 4*r15]
	cmp edx, dword ptr [rax + 8*rcx]
	setne dl
	inc rcx
	jmp .L104bf1
.L104c0a:
	test dl, 1
	je .L104c49
	mov edi, dword ptr [r12 + 4*r15]
	call find_vehicle_model_info
	test rax, rax
	je .L104c49
	cmp byte ptr [rax + 25], 1
	mov ecx, dword ptr [rbp - 48]
	jne .L104c49
	test ecx, ecx
	je .L104c37
	mov rdi, rax
	call get_model_info_type_hash
	cmp eax, dword ptr [rbp - 48]
	jne .L104c49
.L104c37:
	mov eax, dword ptr [r12 + 4*r15]
	mov rcx, qword ptr [rip + model_entry_table]
	inc r14d
	mov qword ptr [rcx + 8*r13], rax
.L104c49:
	inc r15
	jmp .L104bbf
.L104c51:
	mov eax, dword ptr [rbp - 44]
	jmp .L104c59
.L104c56:
	mov eax, r14d
.L104c59:
	add rsp, 56
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size collect_mod_group_tokens, . - collect_mod_group_tokens
.endif

// Finds a mod group record in a small table by id.
.ifndef FROM_C_find_mod_group_info
	.section .text.find_mod_group_info,"ax",@progbits
	.globl find_mod_group_info
	.type find_mod_group_info,@function
find_mod_group_info:
	xor eax, eax
	lea rcx, [rip + vehicles_data_272270]
	xor edx, edx
.L104c73:
	cmp rdx, 56
	je .L104c8a
	lea rsi, [rdx + 8]
	cmp dword ptr [rdx + rcx], edi
	mov rdx, rsi
	jne .L104c73
	lea rax, [rsi + rcx - 8]
.L104c8a:
	ret
	.size find_mod_group_info, . - find_mod_group_info
.endif

// Finds which option of a mod group is fitted on a vehicle.
.ifndef FROM_C_find_current_group_choice
	.section .text.find_current_group_choice,"ax",@progbits
	.globl find_current_group_choice
	.type find_current_group_choice,@function
find_current_group_choice:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov rbx, rsi
	mov r14, rdi
	test rdi, rdi
	je .L104cb9
	mov rdi, rbx
	call is_valid_pointer
	test eax, eax
	je .L104cb9
	mov r13, qword ptr [rbx + 48]
	jmp .L104cbc
.L104cb9:
	xor r13d, r13d
.L104cbc:
	mov rdi, r13
	call is_valid_pointer
	test eax, eax
	je .L104ccf
	movzx r12d, byte ptr [rbx + 112]
	jmp .L104cd3
.L104ccf:
	push 64
	pop r12
.L104cd3:
	mov rax, qword ptr [rip + vehicles_long_2e35d0]
	lea r15, [rip + vehicles_data_2722b0]
	mov qword ptr [rbp - 64], rbx
	mov qword ptr [rbp - 56], r13
	mov qword ptr [rbp - 48], rax
.L104ced:
	cmp r12, 63
	ja .L104de0
	mov eax, dword ptr [rbx + 44]
	cmp r12, rax
	jae .L104de0
	mov r13, qword ptr [r13 + 8*r12]
	mov rdi, r13
	call is_valid_pointer
	test eax, eax
	je .L104d1a
	mov r13, qword ptr [r13 + 16]
	jmp .L104d1d
.L104d1a:
	xor r13d, r13d
.L104d1d:
	mov rdi, r13
	call is_valid_pointer
	test eax, eax
	je .L104dcc
	cmp qword ptr [r13], GAME_A51AE08
	jne .L104dcc
	cmp byte ptr [r14 + 6], 2
	mov ebx, dword ptr [r13 + 12]
	jne .L104dae
	mov rax, qword ptr [rbp - 48]
	test rax, rax
	je .L104d55
	mov r13, qword ptr [rax + 16]
	jmp .L104d58
.L104d55:
	xor r13d, r13d
.L104d58:
	mov rdi, r13
	call is_valid_pointer
	xor ecx, ecx
	mov edx, 0
	test eax, eax
	je .L104d7d
	mov rax, qword ptr [rbp - 48]
	mov edx, dword ptr [rax + 8]
	shl edx, 4
	cmp edx, 1024
	ja .L104dae
.L104d7d:
	cmp edx, ecx
	je .L104dae
	mov eax, ecx
	mov esi, ecx
	shr eax, 4
	and esi, 15
	imul eax, eax, 144
	add rax, r13
	cmp byte ptr [rsi + rax], 0
	js .L104da2
	mov esi, esi
	cmp dword ptr [rax + 8*rsi + 16], ebx
	je .L104da6
.L104da2:
	inc ecx
	jmp .L104d7d
.L104da6:
	add rax, 16
	mov ebx, dword ptr [rax + 8*rsi + 4]
.L104dae:
	movzx eax, byte ptr [r14 + 5]
	xor ecx, ecx
.L104db5:
	cmp eax, ecx
	je .L104dcc
	movzx edx, byte ptr [r14 + 4]
	add rdx, rcx
	inc rcx
	cmp dword ptr [r15 + 4*rdx], ebx
	jne .L104db5
	jmp .L104ddc
.L104dcc:
	mov rbx, qword ptr [rbp - 64]
	mov r13, qword ptr [rbp - 56]
	inc r12
	jmp .L104ced
.L104ddc:
	mov eax, ecx
	jmp .L104de2
.L104de0:
	xor eax, eax
.L104de2:
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size find_current_group_choice, . - find_current_group_choice
.endif

// Returns the stored size percent of the player's vehicle, else 100.
.ifndef FROM_C_get_vehicle_scale_percent
	.section .text.get_vehicle_scale_percent,"ax",@progbits
	.globl get_vehicle_scale_percent
	.type get_vehicle_scale_percent,@function
get_vehicle_scale_percent:
	push 100
	pop rax
	test rdi, rdi
	je .L1062e7
	mov rcx, qword ptr [rip + resized_vehicle]
	cmp qword ptr [rcx], rdi
	jne .L1062e7
	mov eax, dword ptr [rcx + 58420]
.L1062e7:
	ret
	.size get_vehicle_scale_percent, . - get_vehicle_scale_percent
.endif

// Stores a vehicle handle and requested size.
.ifndef FROM_C_set_vehicle_scale_request
	.section .text.set_vehicle_scale_request,"ax",@progbits
	.globl set_vehicle_scale_request
	.type set_vehicle_scale_request,@function
set_vehicle_scale_request:
	vmovups xmm0, xmmword ptr [rdi]
	vmovaps xmmword ptr [rip + block_2d8fa0], xmm0
	mov dword ptr [rip + int_2d8fb0], esi
	ret
	.size set_vehicle_scale_request, . - set_vehicle_scale_request
.endif

// Returns a per-type data entry for a vehicle.
.ifndef FROM_C_get_vehicle_type_data
	.section .text.get_vehicle_type_data,"ax",@progbits
	.globl get_vehicle_type_data
	.type get_vehicle_type_data,@function
get_vehicle_type_data:
	push rbp
	mov rbp, rsp
	mov edi, dword ptr [rdi + 156]
	mov eax, GAME_CODE_9E7D50
	call rax
	test rax, rax
	je .L11dc14
	movsx rax, byte ptr [rax + 16]
	test rax, rax
	js .L11dc14
	lea rdi, [8*rax + GAME_D17DC98]
	pop rbp
	jmp read_game_global_pointer
.L11dc14:
	xor eax, eax
	pop rbp
	ret
	.size get_vehicle_type_data, . - get_vehicle_type_data
.endif

// Returns the definition of one vehicle part by index.
.ifndef FROM_C_get_vehicle_part_definition
	.section .text.get_vehicle_part_definition,"ax",@progbits
	.globl get_vehicle_part_definition
	.type get_vehicle_part_definition,@function
get_vehicle_part_definition:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov rbx, rdi
	mov edi, GAME_D0680F0
	mov r14d, esi
	call read_game_global_pointer
	test rbx, rbx
	setne cl
	test rax, rax
	setne dl
	and dl, cl
	xor ecx, ecx
	cmp dl, 1
	jne .L11dc6b
	cmp r14d, 127
	ja .L11dc6b
	cmp r14d, dword ptr [rbx + 5140]
	jae .L11dc6b
	mov ecx, r14d
	movzx ecx, word ptr [rbx + 2*rcx + 5144]
	imul rcx, rcx, 752
	add rax, rcx
	mov rcx, rax
.L11dc6b:
	mov rax, rcx
	pop rbx
	pop r14
	pop rbp
	ret
	.size get_vehicle_part_definition, . - get_vehicle_part_definition
.endif

// Unsure: returns an unused definition entry by index from a game table.
.ifndef FROM_C_get_wheel_definition
	.section .text.get_wheel_definition,"ax",@progbits
	.globl get_wheel_definition
	.type get_wheel_definition,@function
get_wheel_definition:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov ebx, edi
	mov edi, GAME_D17DB58
	call read_game_global_pointer
	test rax, rax
	je .L11ec79
	cmp ebx, dword ptr [GAME_D17DB54]
	jae .L11ec79
	mov ecx, ebx
	mov rbx, qword ptr [rax + 8*rcx]
	jmp .L11ec7b
.L11ec79:
	xor ebx, ebx
.L11ec7b:
	mov rdi, rbx
	call is_valid_pointer
	test eax, eax
	je .L11ec93
	xor eax, eax
	cmp dword ptr [rbx + 4], 0
	cmove rax, rbx
	jmp .L11ec95
.L11ec93:
	xor eax, eax
.L11ec95:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size get_wheel_definition, . - get_wheel_definition
.endif

// Unsure: looks a hash up in a game table and returns its array and count.
.ifndef FROM_C_find_handling_array
	.section .text.find_handling_array,"ax",@progbits
	.globl find_handling_array
	.type find_handling_array,@function
find_handling_array:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov r14d, edi
	mov edi, GAME_D17DC10
	mov rbx, rsi
	call read_game_global_pointer
	mov esi, dword ptr [GAME_D17DC18]
	xor r12d, r12d
	cmp r14d, 2
	jb .L11ed1f
	mov rcx, rax
	test rax, rax
	je .L11ed1f
	test esi, esi
	je .L11ed1f
	mov eax, r14d
	xor edx, edx
	div esi
	mov r12, qword ptr [rcx + 8*rdx]
.L11ed1f:
	xor r15d, r15d
.L11ed22:
	mov rdi, r12
	call is_valid_pointer
	test eax, eax
	je .L11ed40
	cmp dword ptr [r12], r14d
	je .L11ed3b
	mov r12, qword ptr [r12 + 16]
	jmp .L11ed22
.L11ed3b:
	mov r15, qword ptr [r12 + 8]
.L11ed40:
	mov rdi, r15
	call is_valid_pointer
	test eax, eax
	je .L11ed6e
	mov r14, qword ptr [r15 + 64]
	mov rdi, r14
	call is_valid_pointer
	test eax, eax
	je .L11ed6e
	mov eax, dword ptr [r15 + 60]
	mov ecx, 128
	cmp eax, ecx
	cmovb ecx, eax
	mov dword ptr [rbx], ecx
	jmp .L11ed71
.L11ed6e:
	xor r14d, r14d
.L11ed71:
	mov rax, r14
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size find_handling_array, . - find_handling_array
.endif

// Tells whether an entity is a vehicle of the ordinary car classes.
.ifndef FROM_C_is_automobile_entity
	.section .text.is_automobile_entity,"ax",@progbits
	.globl is_automobile_entity
	.type is_automobile_entity,@function
is_automobile_entity:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov r14, qword ptr [rdi]
	mov rbx, rdi
	mov rdi, r14
	call is_valid_pointer
	mov ecx, eax
	xor eax, eax
	test ecx, ecx
	je .L1322d8
	cmp qword ptr [r14 + 376], GAME_CODE_57CB90
	jne .L1322d8
	xor eax, eax
	cmp byte ptr [rbx + 250], 12
	setb al
.L1322d8:
	pop rbx
	pop r14
	pop rbp
	ret
	.size is_automobile_entity, . - is_automobile_entity
.endif

// Removes the UFO object and returns the player to the previous vehicle.
.ifndef FROM_C_turn_off_ufo
	.section .text.turn_off_ufo,"ax",@progbits
	.globl turn_off_ufo
	.type turn_off_ufo,@function
turn_off_ufo:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov rbx, rdi
	lea rdi, [rip + ufo_craft_entity]
	call get_entity_from_handle
	lea rdi, [rip + data_2ed2a0]
	mov r15, rax
	call get_entity_from_handle
	mov r14, rax
	mov dword ptr [rip + int_2ed2d0], 0
	test r15, r15
	je .L155299
	lea rsi, [rip + ufo_craft_entity]
	push 4
	pop rdx
	push 1
	pop rcx
	mov edi, NATIVE_DETACH_ENTITY
	mov r8, rcx
	xor r9d, r9d
	call call_native_int
.L155299:
	lea r15, [rip + ufo_craft_entity]
	mov rdi, r15
	call remove_from_spawned_list
	push 4
	pop rsi
	mov rdi, r15
	call delete_tracked_entity
	test r14, r14
	je .L1552d1
	cmp byte ptr [r14 + 48], 2
	jne .L1552d1
	lea rsi, [rip + data_2ed2a0]
	push 1
	pop rdx
	mov rdi, r14
	call set_entity_invincible
.L1552d1:
	lea rdi, [rip + data_2ed2a0]
	mov rsi, rbx
	call delete_entity_by_handle_15446a
	test eax, eax
	jne .L155303
	lea rdi, [rip + previous_vehicle_handle]
	mov rsi, rbx
	call delete_entity_by_handle_15446a
	vmovups xmm0, xmmword ptr [rip + data_2ed2a0]
	vmovaps xmmword ptr [rip + previous_vehicle_handle], xmm0
.L155303:
	mov esi, dword ptr [rip + ufo_passenger_entities]
	lea rdi, [rip + aUfoOffStD]
	xor eax, eax
	call write_log_line
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [rip + ufo_craft_entity], ymm0
	vmovups ymmword ptr [rip + ufo_passenger_entities], ymm0
	mov dword ptr [rip + is_ufo_active], 0
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
	.size turn_off_ufo, . - turn_off_ufo
.endif

// Records the current car's model, parts and neon into a garage slot.
.ifndef FROM_C_save_current_car_to_garage
	.section .text.save_current_car_to_garage,"ax",@progbits
	.globl save_current_car_to_garage
	.type save_current_car_to_garage,@function
save_current_car_to_garage:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 1160
	mov dword ptr [rbp - 44], esi
	mov qword ptr [rbp - 72], rdi
	call get_entity_from_handle
	mov r13, rax
	test rax, rax
	je .L15cdb0
	mov r15, qword ptr [r13 + 32]
	jmp .L15cdb3
.L15cdb0:
	xor r15d, r15d
.L15cdb3:
	mov rdi, r13
	call is_entity_vehicle
	mov r12b, 1
	test eax, eax
	je .L15cde4
	mov edi, dword ptr [r13 + 156]
	mov eax, GAME_CODE_A9CB50
	call rax
	test rax, rax
	je .L15cde4
	mov r14, qword ptr [rax + 776]
	mov rbx, rax
	xor r12d, r12d
	jmp .L15cde9
.L15cde4:
	xor ebx, ebx
	xor r14d, r14d
.L15cde9:
	mov rdi, r15
	mov qword ptr [rbp - 64], r13
	call is_valid_pointer
	test eax, eax
	je .L15cdff
	mov r13, qword ptr [r15 + 96]
	jmp .L15ce02
.L15cdff:
	xor r13d, r13d
.L15ce02:
	mov r15d, dword ptr [rbp - 44]
	test r12b, r12b
	je .L15ce21
	cmp r15d, 10
	jae .L15d1f2
	lea rdi, [rip + aNotInACar]
	jmp .L15d1e5
.L15ce21:
	mov rdi, r13
	call find_vehicle_table_index
	test eax, eax
	js .L15cf03
	vxorps xmm0, xmm0, xmm0
	vmovaps xmmword ptr [rbp - 128], xmm0
	cmp r15d, 10
	je .L15ce63
	mov rax, qword ptr [rbp - 64]
	mov edi, dword ptr [rax + 156]
	mov eax, GAME_CODE_574910
	call rax
	test rax, rax
	je .L15ce63
	vmovss xmm0, dword ptr [rax + 1104]
	vmovaps xmmword ptr [rbp - 128], xmm0
.L15ce63:
	mov rdi, r14
	call is_valid_pointer
	xor edx, edx
	mov ecx, 0
	test eax, eax
	je .L15ce88
	mov ecx, dword ptr [rbx + 772]
	cmp ecx, 1023
	ja .L15d1f2
.L15ce88:
	mov qword ptr [rbp - 96], r13
	mov r13d, ecx
	xor r12d, r12d
.L15ce92:
	mov eax, edx
	mov qword ptr [rbp - 56], rdx
	mov qword ptr [rbp - 88], rax
	cmp r13, r12
	je .L15cf19
	mov rbx, qword ptr [r14 + 8*r12]
	mov rdi, rbx
	call is_valid_pointer
	test eax, eax
	je .L15cefa
	mov rdi, rbx
	call get_model_info_type_hash
	cmp r15d, 10
	jne .L15ceca
	mov edi, eax
	call is_model_saveable
	test eax, eax
	jmp .L15ced6
.L15ceca:
	cmp eax, 2354512418
	je .L15cefa
	cmp eax, 2787289408
.L15ced6:
	mov rdx, qword ptr [rbp - 56]
	je .L15cefe
	cmp edx, 250
	je .L15d1f2
	mov eax, dword ptr [rbx + 28]
	mov rcx, qword ptr [rbp - 88]
	inc edx
	mov dword ptr [rbp + 4*rcx - 1200], eax
	jmp .L15cefe
.L15cefa:
	mov rdx, qword ptr [rbp - 56]
.L15cefe:
	inc r12
	jmp .L15ce92
.L15cf03:
	cmp r15d, 9
	ja .L15d1f2
	lea rdi, [rip + aThisModelCanTB]
	jmp .L15d1e5
.L15cf19:
	mov r13, qword ptr [rbp - 72]
	mov rdi, r13
	call find_model_record
	mov rbx, qword ptr [rip + vehicle_shared_state]
	mov rdi, r13
	mov r14, rax
	lea rsi, [rbx + 2968]
	call is_same_handle
	test eax, eax
	je .L15cf55
	mov ebx, dword ptr [rip + vehicle_secondary_color_value]
	mov r14d, dword ptr [rip + vehicle_primary_color_value]
.L15cf4f:
	mov r12, qword ptr [rbp - 64]
	jmp .L15cf6c
.L15cf55:
	mov r12, qword ptr [rbp - 64]
	test r14, r14
	je .L15d2cb
	movsx ebx, byte ptr [r14 + 20]
	movsx r14d, byte ptr [r14 + 21]
.L15cf6c:
	mov edi, r14d
	call resolve_theme_color_index_nine
	mov edi, ebx
	mov r14d, eax
	call resolve_theme_color_index_eleven
	xor r15d, r15d
	cmp r14d, 11
	mov ebx, eax
	cmovae r14d, r15d
	push 2
	pop rdx
	mov edi, NATIVE_GET_VEHICLE_DIRT_LEVEL
	mov rsi, r13
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	vmovss xmm1, dword ptr [rip + int_240a00]
	vmovd xmm0, eax
	mov ecx, 2032
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x79,0xa9,0x0d,0x7b,0x31,0x0e,0x00
.else
	.byte 0xc4,0xe2,0x79,0xa9,0x0d,0x6e,0x32,0x0e,0x00
.endif
	vcvttss2si rax, xmm1
	vmovss xmm1, dword ptr [rip + int_23fd10]
	shl eax, 4
	vucomiss xmm1, xmm0
	vxorps xmm1, xmm1, xmm1
	cmovb eax, ecx
	vucomiss xmm0, xmm1
	cmovb eax, ecx
	cmp ebx, 12
	cmovae ebx, r15d
	or ebx, eax
	mov eax, GAME_CODE_A9B3A0
	and ebx, 4095
	or ebx, 4276932608
	mov dword ptr [rbp - 192], ebx
	mov edi, dword ptr [r12 + 156]
	call rax
	mov rdi, rax
	mov rbx, rax
	call is_valid_pointer
	add rbx, 1288
	mov dword ptr [rbp - 76], r14d
	test eax, eax
	cmove rbx, r15
	mov qword ptr [rbp - 104], rbx
	je .L15d0b9
	push 1
	pop rcx
	mov edx, 4276916224
	xor ebx, ebx
	xor r15d, r15d
.L15d03c:
	cmp rbx, 4
	je .L15d0a7
	mov r13, qword ptr [rbp - 104]
	mov dword ptr [rbp - 64], ecx
	mov dword ptr [rbp - 72], edx
	movsx r14d, byte ptr [r13 + 2*rbx]
	mov edi, r14d
	call encode_plate_character
	movsx r13d, byte ptr [r13 + 2*rbx + 1]
	mov r12d, eax
	shl r12d, 6
	mov edi, r13d
	call encode_plate_character
	mov edx, dword ptr [rbp - 72]
	or eax, r12d
	mov ecx, dword ptr [rbp - 64]
	xor r14b, 32
	xor r13b, 32
	or r15d, eax
	and eax, 4095
	add eax, edx
	mov dword ptr [rbp + 4*rbx - 188], eax
	inc rbx
	or r13b, r14b
	mov eax, 0
	cmovne ecx, eax
	add edx, 4096
	jmp .L15d03c
.L15d0a7:
	xor eax, eax
	or r15d, ecx
	setne al
	lea r12d, [4*rax + 1]
	jmp .L15d0bd
.L15d0b9:
	push 1
	pop r12
.L15d0bd:
	vmovaps xmm3, xmmword ptr [rbp - 128]
	mov r15d, dword ptr [rbp - 44]
	cmp r15d, 10
	jne .L15d0e7
	mov rdx, qword ptr [rbp - 56]
	xor eax, eax
	lea ebx, [r12 + rdx]
	cmp ebx, 250
	ja .L15d1f4
	jmp .L15d206
.L15d0e7:
	mov eax, r12d
	inc r12d
	mov ecx, 4276879360
	xor edx, edx
	lea rsi, [rip + vehicle_handling_slider_values]
	mov dword ptr [rbp + 4*rax - 192], 4276940801
	push 100
	pop rdi
	mov r8d, 4095
	xor r9d, r9d
.L15d112:
	mov eax, r12d
	cmp r9, 32
	je .L15d150
	mov r10d, dword ptr [r9 + rsi]
	cmp r9, 24
	mov r11d, edi
	cmove r11d, edx
	cmp r10d, r11d
	je .L15d144
	mov r10d, dword ptr [r9 + rsi]
	inc r12d
	and r10d, r8d
	add r10d, ecx
	mov dword ptr [rbp + 4*rax - 192], r10d
.L15d144:
	add ecx, 4096
	add r9, 4
	jmp .L15d112
.L15d150:
	vbroadcastss xmm0, dword ptr [rip + int_240984]
	vandps xmm0, xmm3, xmm0
	vucomiss xmm0, dword ptr [rip + int_240138]
	jae .L15d16d
	mov rdx, qword ptr [rbp - 56]
	jmp .L15d1d2
.L15d16d:
	vmovss xmm0, dword ptr [rip + vehicles_int_23fc58]
	mov rdx, qword ptr [rbp - 56]
	mov ecx, 4276916125
	vucomiss xmm0, xmm3
	ja .L15d1c8
	vucomiss xmm3, dword ptr [rip + int_240a00]
	mov ecx, 4276912228
	ja .L15d1c8
	vbroadcastss xmm1, dword ptr [rip + int_24022c]
	vbroadcastss xmm2, dword ptr [rip + int_240138]
	vxorps xmm0, xmm0, xmm0
	vcmpltss xmm0, xmm3, xmm0
	vblendvps xmm0, xmm2, xmm1, xmm0
	vaddss xmm0, xmm3, xmm0
	vcvttss2si ecx, xmm0
	and ecx, 4095
	or ecx, 4276912128
.L15d1c8:
	inc r12d
	mov dword ptr [rbp + 4*rax - 192], ecx
.L15d1d2:
	lea ebx, [r12 + rdx]
	cmp ebx, 250
	jbe .L15d206
	lea rdi, [rip + aTooManyPartsTo]
.L15d1e5:
	call translate_text
	mov rdi, rax
	call show_refusal_message
.L15d1f2:
	xor eax, eax
.L15d1f4:
	add rsp, 1160
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L15d206:
	mov eax, r15d
	mov rcx, qword ptr [rip + garage_file_buffer]
	imul rax, rax, 1016
	lea r14, [rcx + rax + 16]
	mov eax, r15d
	mov r15, r14
	cmp eax, 10
	jne .L15d22e
	mov r15, qword ptr [rip + garage_file_io_request]
.L15d22e:
	lea r13, [rip + memcpy]
	lea rdi, [r15 + 16]
	shl edx, 2
	lea rsi, [rbp - 1200]
	call r13
	mov rax, qword ptr [rbp - 88]
	shl r12d, 2
	lea rsi, [rbp - 192]
	mov rdx, r12
	lea rdi, [r15 + 4*rax + 16]
	call r13
	mov rdx, qword ptr [rbp - 96]
	mov eax, dword ptr [rbp - 76]
	mov esi, dword ptr [rbp - 44]
	mov qword ptr [r15], rdx
	mov word ptr [r15 + 8], bx
	mov byte ptr [r15 + 10], al
	cmp esi, 9
	ja .L15d2ac
	mov dword ptr [rip + has_unsaved_garage_changes], 1
	inc dword ptr [rip + garage_list_revision]
	inc esi
	lea rdi, [rip + aGarageSlotDSav]
	mov ecx, ebx
	xor eax, eax
	movzx r8d, byte ptr [r14 + 10]
	call write_log_line
	push 3
	pop rdi
	call play_ui_sound
	jmp .L15d2c3
.L15d2ac:
	movzx r8d, al
	lea rdi, [rip + aGarageSlotDSav]
	push 11
	pop rsi
	mov ecx, ebx
	xor eax, eax
	call write_log_line
.L15d2c3:
	push 1
	pop rax
	jmp .L15d1f4
.L15d2cb:
	add rbx, 2984
	xor r14d, r14d
	push 8
	pop r15
	xor r12d, r12d
.L15d2dc:
	sub r15, 1
	jb .L15d2ff
	mov rdi, r13
	mov rsi, rbx
	call is_same_handle
	test eax, eax
	je .L15d2f9
	mov r12d, dword ptr [rbx + 16]
	mov r14d, dword ptr [rbx + 20]
.L15d2f9:
	add rbx, 24
	jmp .L15d2dc
.L15d2ff:
	mov ebx, r12d
	jmp .L15cf4f
	.size save_current_car_to_garage, . - save_current_car_to_garage
.endif

// Returns false for zero or a model on the excluded list.
.ifndef FROM_C_is_model_saveable
	.section .text.is_model_saveable,"ax",@progbits
	.globl is_model_saveable
	.type is_model_saveable,@function
is_model_saveable:
	xor eax, eax
	lea rcx, [rip + vehicles_data_279950]
.L15d3b8:
	cmp rax, 92
	je .L15d3ca
	cmp edi, dword ptr [rax + rcx]
	lea rax, [rax + 4]
	jne .L15d3b8
	xor eax, eax
	ret
.L15d3ca:
	xor eax, eax
	test edi, edi
	setne al
	ret
	.size is_model_saveable, . - is_model_saveable
.endif

// Searches the 40 byte records for a matching key and returns the record.
.ifndef FROM_C_find_model_record
	.section .text.find_model_record,"ax",@progbits
	.globl find_model_record
	.type find_model_record,@function
find_model_record:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov rsi, qword ptr [rip + vehicle_shared_state]
	mov r14, rdi
	xor ebx, ebx
	mov r15d, dword ptr [rsi + 3180]
	inc r15
.L15d3f3:
	dec r15
	je .L15d412
	mov rdi, r14
	lea r12, [rsi + 40]
	call is_same_handle
	mov rsi, r12
	test eax, eax
	je .L15d3f3
	add r12, -40
	mov rbx, r12
.L15d412:
	mov rax, rbx
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size find_model_record, . - find_model_record
.endif

// Unsure: for two model data entries, stores a value and writes -1 to them.
.ifndef FROM_C_save_and_override_model_values
	.section .text.save_and_override_model_values,"ax",@progbits
	.globl save_and_override_model_values
	.type save_and_override_model_values,@function
save_and_override_model_values:
	test rdi, rdi
	je .L15f467
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	vmovss xmm1, dword ptr [rip + int_23ffc8]
	mov rbx, rsi
	mov r14, rdi
	xor r12d, r12d
	lea r13, [rip + long_2ee0e8]
.L15f3fa:
	cmp r12, 8
	je .L15f459
	mov r15, qword ptr [r14 + 2*r12 + 112]
	vmovaps xmm0, xmm1
	test r15, r15
	je .L15f44d
	mov rax, qword ptr [r15 + 112]
	test rax, rax
	je .L15f420
	test byte ptr [rax + 217], 16
	jne .L15f447
.L15f420:
	test rbx, rbx
	je .L15f435
	lea rdi, [r15 + 8]
	mov rsi, rbx
	mov eax, GAME_CODE_23FB760
	call rax
	jmp .L15f43f
.L15f435:
	mov rdi, r15
	mov eax, GAME_CODE_42108F0
	call rax
.L15f43f:
	vmovss xmm1, dword ptr [rip + int_23ffc8]
.L15f447:
	vmovss xmm0, dword ptr [r15 + 80]
.L15f44d:
	vmovss dword ptr [r12 + r13], xmm0
	add r12, 4
	jmp .L15f3fa
.L15f459:
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
.L15f467:
	ret
	.size save_and_override_model_values, . - save_and_override_model_values
.endif

// Returns two values from the vehicle model's data, or defaults.
.ifndef FROM_C_get_vehicle_model_class_values
	.section .text.get_vehicle_model_class_values,"ax",@progbits
	.globl get_vehicle_model_class_values
	.type get_vehicle_model_class_values,@function
get_vehicle_model_class_values:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov rbx, rdx
	mov r14, rsi
	call get_entity_from_handle
	test rax, rax
	je .L163a56
	mov edi, dword ptr [rax + 156]
	mov eax, GAME_CODE_4788D0
	call rax
	test rax, rax
	je .L163a56
	mov ecx, dword ptr [rax + 296]
	mov dword ptr [r14], ecx
	movzx eax, byte ptr [rax + 300]
	jmp .L163a5d
.L163a56:
	and dword ptr [r14], 0
	push 99
	pop rax
.L163a5d:
	mov dword ptr [rbx], eax
	pop rbx
	pop r14
	pop rbp
	ret
	.size get_vehicle_model_class_values, . - get_vehicle_model_class_values
.endif

// Checks the first seat of a vehicle holds the given ped.
.ifndef FROM_C_is_ped_vehicle_driver
	.section .text.is_ped_vehicle_driver,"ax",@progbits
	.globl is_ped_vehicle_driver
	.type is_ped_vehicle_driver,@function
is_ped_vehicle_driver:
	test rdi, rdi
	sete cl
	test rsi, rsi
	sete dl
	xor eax, eax
	or dl, cl
	jne .L163c71
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rsi
	xor esi, esi
	call get_vehicle_seat_occupant
	mov edx, 131071
	and edx, dword ptr [rbx + 156]
	mov ecx, eax
	xor eax, eax
	cmp ecx, edx
	sete al
	add rsp, 8
	pop rbx
	pop rbp
.L163c71:
	ret
	.size is_ped_vehicle_driver, . - is_ped_vehicle_driver
.endif

// Removes a queued recipe from a vehicle if it has one.
.ifndef FROM_C_remove_vehicle_recipe_token
	.section .text.remove_vehicle_recipe_token,"ax",@progbits
	.globl remove_vehicle_recipe_token
	.type remove_vehicle_recipe_token,@function
remove_vehicle_recipe_token:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 56
	mov esi, 2354512418
	mov rbx, rdi
	call get_vehicle_recipe_value
	vmovups xmm0, xmmword ptr [rbx]
	mov ecx, eax
	vmovaps xmmword ptr [rbp - 32], xmm0
	vxorps xmm0, xmm0, xmm0
	mov qword ptr [rbp - 16], rcx
	vmovups ymmword ptr [rbp - 64], ymm0
	test eax, eax
	je .L163cc5
	cmp dword ptr [rip + vehicles_int_2cb154], 0
	je .L163cc5
	lea rsi, [rbp - 32]
	push 3
	pop rdx
	lea rcx, [rbp - 64]
	mov edi, NATIVE_REMOVE_MOD_ITEM_FROM_VEHICLE
	vzeroupper
	call call_native_guarded
.L163cc5:
	add rsp, 56
	pop rbx
	pop rbp
	vzeroupper
	ret
	.size remove_vehicle_recipe_token, . - remove_vehicle_recipe_token
.endif

// Resolves an entity and reads its recipe value for a hash.
.ifndef FROM_C_get_vehicle_recipe_value
	.section .text.get_vehicle_recipe_value,"ax",@progbits
	.globl get_vehicle_recipe_value
	.type get_vehicle_recipe_value,@function
get_vehicle_recipe_value:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov ebx, esi
	call get_entity_from_handle
	mov rdi, rax
	mov esi, ebx
	add rsp, 8
	pop rbx
	pop rbp
	jmp get_vehicle_part_value
	.size get_vehicle_recipe_value, . - get_vehicle_recipe_value
.endif

// Unsure: checks component 45 of an entity has a valid pointer.
.ifndef FROM_C_has_vehicle_attached_part
	.section .text.has_vehicle_attached_part,"ax",@progbits
	.globl has_vehicle_attached_part
	.type has_vehicle_attached_part,@function
has_vehicle_attached_part:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	test rdi, rdi
	je .L1640b3
	push 45
	pop rsi
	call get_entity_extension
	mov rbx, rax
	jmp .L1640b5
.L1640b3:
	xor ebx, ebx
.L1640b5:
	mov rdi, rbx
	call is_valid_pointer
	test eax, eax
	je .L1640d3
	mov rdi, qword ptr [rbx + 136]
	add rsp, 8
	pop rbx
	pop rbp
	jmp is_valid_pointer
.L1640d3:
	xor eax, eax
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size has_vehicle_attached_part, . - has_vehicle_attached_part
.endif

// Unsure: calls five vehicle toggle natives from one on or off value.
.ifndef FROM_C_set_vehicle_lock_natives
	.section .text.set_vehicle_lock_natives,"ax",@progbits
	.globl set_vehicle_lock_natives
	.type set_vehicle_lock_natives,@function
set_vehicle_lock_natives:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov ebx, esi
	mov r12d, esi
	mov r14, rdi
	xor ebx, 1
	push 3
	pop r15
	mov edi, NATIVE_SET_VEHICLE_CAN_BE_VISIBLY_DAMAGED
	mov rsi, r14
	mov edx, r15d
	mov rcx, rbx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	mov r12d, r12d
	mov edi, NATIVE_SET_VEHICLE_STRONG
	mov rsi, r14
	mov edx, r15d
	xor r8d, r8d
	xor r9d, r9d
	mov rcx, r12
	call call_native_int
	mov edi, NATIVE_SET_VEHICLE_CAN_BREAK
	mov rsi, r14
	mov edx, r15d
	mov rcx, rbx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	mov edi, NATIVE_SET_VEHICLE_HAS_UNBREAKABLE_LIGHTS
	mov rsi, r14
	mov edx, r15d
	mov rcx, r12
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	mov edi, NATIVE_SET_VEHICLE_WHEELS_CAN_BREAK
	mov rsi, r14
	mov edx, r15d
	mov rcx, rbx
	xor r8d, r8d
	xor r9d, r9d
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	jmp call_native_int
	.size set_vehicle_lock_natives, . - set_vehicle_lock_natives
.endif

// Unsure: zeroes two vehicle component values and restores them later.
.ifndef FROM_C_toggle_vehicle_wheel_values
	.section .text.toggle_vehicle_wheel_values,"ax",@progbits
	.globl toggle_vehicle_wheel_values
	.type toggle_vehicle_wheel_values,@function
toggle_vehicle_wheel_values:
	test rdi, rdi
	je .L168572
	cmp byte ptr [rdi + 48], 2
	jne .L168572
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov ebx, esi
	push 1
	pop rsi
	call get_entity_extension
	test rax, rax
	je .L16856c
	xor ecx, ecx
	lea rdx, [rip + vehicle_wheel_value_backup]
.L16852e:
	cmp rcx, 8
	je .L16856c
	mov esi, dword ptr [rax + rcx + 620]
	test ebx, ebx
	je .L168550
	test esi, esi
	je .L168566
	mov dword ptr [rcx + rdx], esi
	and dword ptr [rax + rcx + 620], 0
	jmp .L168566
.L168550:
	test esi, esi
	jne .L168566
	mov esi, dword ptr [rcx + rdx]
	test esi, esi
	je .L168566
	mov dword ptr [rax + rcx + 620], esi
	and dword ptr [rcx + rdx], 0
.L168566:
	add rcx, 4
	jmp .L16852e
.L16856c:
	add rsp, 8
	pop rbx
	pop rbp
.L168572:
	ret
	.size toggle_vehicle_wheel_values, . - toggle_vehicle_wheel_values
.endif

// Puts back the original vtable after no contact mode.
.ifndef FROM_C_restore_vehicle_contact_table
	.section .text.restore_vehicle_contact_table,"ax",@progbits
	.globl restore_vehicle_contact_table
	.type restore_vehicle_contact_table,@function
restore_vehicle_contact_table:
	push rbp
	mov rbp, rsp
	lea rdi, [rip + contact_hooked_vehicle_handle]
	call get_entity_from_handle
	cmp qword ptr [rip + contact_hooked_vehicle], 0
	setne cl
	test rax, rax
	setne dl
	and dl, cl
	cmp dl, 1
	jne .L1685dd
	mov rax, qword ptr [rax + 56]
	cmp rax, qword ptr [rip + contact_hooked_vehicle]
	jne .L1685dd
	mov rax, qword ptr [rip + contact_hooked_vehicle]
	lea rcx, [rip + vehicle_contact_hook_table]
	mov rax, qword ptr [rax]
	cmp rax, rcx
	jne .L1685dd
	mov rsi, qword ptr [rip + vehicle_contact_table_address]
	mov rax, qword ptr [rip + contact_hooked_vehicle]
	lea rdi, [rip + aNocontactOffVt]
	mov qword ptr [rax], rsi
	xor eax, eax
	call write_log_line
.L1685dd:
	vxorps xmm0, xmm0, xmm0
	mov qword ptr [rip + contact_hooked_vehicle], 0
	vmovaps xmmword ptr [rip + contact_hooked_vehicle_handle], xmm0
	pop rbp
	ret
	.size restore_vehicle_contact_table, . - restore_vehicle_contact_table
.endif

// Unsure: adds or removes a special recipe on a car and refills it.
.ifndef FROM_C_set_vehicle_nitrous_recipe
	.section .text.set_vehicle_nitrous_recipe,"ax",@progbits
	.globl set_vehicle_nitrous_recipe
	.type set_vehicle_nitrous_recipe,@function
set_vehicle_nitrous_recipe:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 56
	mov r15d, esi
	mov rbx, rdi
	test esi, esi
	je .L16862b
	mov rdi, rbx
	call has_vehicle_nitrous_recipe
	test eax, eax
	je .L16862b
	mov rdi, rbx
	add rsp, 56
	pop rbx
	pop r14
	pop r15
	pop rbp
	jmp refill_vehicle_boost_gauge
.L16862b:
	mov rdi, rbx
	mov esi, 3475208003
	call get_vehicle_recipe_value
	vmovups xmm0, xmmword ptr [rbx]
	mov rdi, rbx
	mov r14d, eax
	vmovaps xmmword ptr [rbp - 48], xmm0
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [rbp - 80], ymm0
	vzeroupper
	call get_entity_from_handle
	test rax, rax
	je .L168762
	test r15d, r15d
	setne al
	cmp r14d, 1484464372
	setne cl
	xor cl, al
	jne .L168762
	test r15d, r15d
	je .L1686f7
	mov rdi, rbx
	call get_entity_from_handle
	mov rdi, rax
	mov esi, 3475208003
	call is_protagonist_model_vehicle
	test eax, eax
	jne .L168762
	mov rax, qword ptr [rbx]
	mov qword ptr [rip + vehicles_long_2f01e0], rax
	mov rax, qword ptr [rbx + 8]
	mov dword ptr [rip + nitrous_recipe_choice], r14d
	mov qword ptr [rip + vehicles_long_2f01e8], rax
	test r14d, r14d
	je .L1686d8
	mov eax, r14d
	lea rsi, [rbp - 48]
	mov qword ptr [rsi + 16], rax
	push 3
	pop rdx
	lea rcx, [rbp - 80]
	mov edi, NATIVE_REMOVE_MOD_ITEM_FROM_VEHICLE
	call call_native_guarded
.L1686d8:
	lea rsi, [rbp - 48]
	mov qword ptr [rsi + 16], 1484464372
	push 3
	pop rdx
	lea rcx, [rbp - 80]
	mov edi, NATIVE_ADD_MOD_ITEM_TO_VEHICLE
	call call_native_guarded
	jmp .L168762
.L1686f7:
	xor r14d, r14d
	mov rax, qword ptr [rip + vehicles_long_2f01e0]
	cmp rax, qword ptr [rbx]
	jne .L16871d
	xor r14d, r14d
	mov rax, qword ptr [rip + vehicles_long_2f01e8]
	cmp rax, qword ptr [rbx + 8]
	jne .L16871d
	mov r14d, dword ptr [rip + nitrous_recipe_choice]
.L16871d:
	lea rsi, [rbp - 48]
	mov qword ptr [rsi + 16], 1484464372
	push 3
	pop rdx
	lea rcx, [rbp - 80]
	mov edi, NATIVE_REMOVE_MOD_ITEM_FROM_VEHICLE
	call call_native_guarded
	test r14d, r14d
	je .L16875b
	mov eax, r14d
	lea rsi, [rbp - 48]
	mov qword ptr [rsi + 16], rax
	push 3
	pop rdx
	lea rcx, [rbp - 80]
	mov edi, NATIVE_ADD_MOD_ITEM_TO_VEHICLE
	call call_native_guarded
.L16875b:
	and dword ptr [rip + nitrous_recipe_choice], 0
.L168762:
	add rsp, 56
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size set_vehicle_nitrous_recipe, . - set_vehicle_nitrous_recipe
.endif

// Unsure: checks the car's recipe value equals the expected one.
.ifndef FROM_C_has_vehicle_nitrous_recipe
	.section .text.has_vehicle_nitrous_recipe,"ax",@progbits
	.globl has_vehicle_nitrous_recipe
	.type has_vehicle_nitrous_recipe,@function
has_vehicle_nitrous_recipe:
	push rbp
	mov rbp, rsp
	mov esi, 3475208003
	call get_vehicle_recipe_value
	xor ecx, ecx
	cmp eax, 1484464372
	sete cl
	mov eax, ecx
	pop rbp
	ret
	.size has_vehicle_nitrous_recipe, . - has_vehicle_nitrous_recipe
.endif

// Raises the current boost value of the vehicle to its maximum.
.ifndef FROM_C_refill_vehicle_boost_gauge
	.section .text.refill_vehicle_boost_gauge,"ax",@progbits
	.globl refill_vehicle_boost_gauge
	.type refill_vehicle_boost_gauge,@function
refill_vehicle_boost_gauge:
	push rbp
	mov rbp, rsp
	call get_entity_from_handle
	test rax, rax
	je .L1687d1
	cmp byte ptr [rax + 48], 2
	jne .L1687d1
	push 18
	pop rsi
	mov rdi, rax
	call get_entity_extension
	test rax, rax
	je .L1687d1
	vmovss xmm0, dword ptr [rax + 168]
	vxorps xmm1, xmm1, xmm1
	vucomiss xmm0, xmm1
	jbe .L1687d1
	vucomiss xmm0, dword ptr [rax + 164]
	jbe .L1687d1
	vmovss dword ptr [rax + 164], xmm0
.L1687d1:
	pop rbp
	ret
	.size refill_vehicle_boost_gauge, . - refill_vehicle_boost_gauge
.endif

// Calls a native on a stored entity if present and clears it.
.ifndef FROM_C_release_stored_vehicle_handle
	.section .text.release_stored_vehicle_handle,"ax",@progbits
	.globl release_stored_vehicle_handle
	.type release_stored_vehicle_handle,@function
release_stored_vehicle_handle:
	push rbp
	mov rbp, rsp
	sub rsp, 64
	vmovaps xmm0, xmmword ptr [rip + stored_vehicle_handle]
	lea rdi, [rip + stored_vehicle_handle]
	vmovaps xmmword ptr [rbp - 32], xmm0
	vxorps xmm0, xmm0, xmm0
	mov qword ptr [rbp - 16], 1
	vmovups ymmword ptr [rbp - 64], ymm0
	vzeroupper
	call get_entity_from_handle
	test rax, rax
	je .L168822
	lea rsi, [rbp - 32]
	push 3
	pop rdx
	lea rcx, [rbp - 64]
	mov edi, NATIVE_SET_VEHICLE_GRAVITY
	call call_native_guarded
.L168822:
	vxorps xmm0, xmm0, xmm0
	vmovaps xmmword ptr [rip + stored_vehicle_handle], xmm0
	add rsp, 64
	pop rbp
	ret
	.size release_stored_vehicle_handle, . - release_stored_vehicle_handle
.endif

// Sets the eight handling percentages back to defaults.
.ifndef FROM_C_reset_handling_sliders
	.section .text.reset_handling_sliders,"ax",@progbits
	.globl reset_handling_sliders
	.type reset_handling_sliders,@function
reset_handling_sliders:
	xor eax, eax
	push 100
	pop rcx
	lea rdx, [rip + vehicle_handling_slider_values]
	xor esi, esi
.L168842:
	cmp rsi, 32
	je .L16885a
	cmp rsi, 24
	mov edi, ecx
	cmove edi, eax
	mov dword ptr [rsi + rdx], edi
	add rsi, 4
	jmp .L168842
.L16885a:
	xor eax, eax
	mov dword ptr [rip + handling_loaded_model], eax
	mov dword ptr [rip + is_handling_reset_requested], 1
	mov dword ptr [rip + handling_slider_state], eax
	ret
	.size reset_handling_sliders, . - reset_handling_sliders
.endif

// Calls a native to set one float on a vehicle.
.ifndef FROM_C_set_vehicle_float_setting
	.section .text.set_vehicle_float_setting,"ax",@progbits
	.globl set_vehicle_float_setting
	.type set_vehicle_float_setting,@function
set_vehicle_float_setting:
	push rbp
	mov rbp, rsp
	sub rsp, 64
	vmovss dword ptr [rbp - 4], xmm0
	vmovups xmm0, xmmword ptr [rdi]
	vmovaps xmmword ptr [rbp - 32], xmm0
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [rbp - 64], ymm0
	vzeroupper
	call get_entity_from_handle
	test rax, rax
	je .L1688c2
	vmovss xmm0, dword ptr [rbp - 4]
	lea rsi, [rbp - 32]
	vmovss dword ptr [rsi + 16], xmm0
	and dword ptr [rsi + 20], 0
	push 3
	pop rdx
	lea rcx, [rbp - 64]
	mov edi, NATIVE_MODIFY_VEHICLE_TOP_SPEED
	call call_native_guarded
.L1688c2:
	add rsp, 64
	pop rbp
	ret
	.size set_vehicle_float_setting, . - set_vehicle_float_setting
.endif

// Moves an invincibility or similar protection to the current vehicle and restores the old one.
.ifndef FROM_C_apply_vehicle_protection
	.section .text.apply_vehicle_protection,"ax",@progbits
	.globl apply_vehicle_protection
	.type apply_vehicle_protection,@function
apply_vehicle_protection:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov ebx, edi
	mov rdi, rsi
	mov r15d, edx
	mov r14, rsi
	call get_entity_from_handle
	test rax, rax
	je .L1688f8
	mov rdi, rax
	call is_entity_vehicle
	mov r13d, eax
	jmp .L1688fb
.L1688f8:
	xor r13d, r13d
.L1688fb:
	mov eax, ebx
	lea rcx, [rip + protected_vehicle_handles]
	imul rax, rax, 24
	cmp byte ptr [rax + rcx + 16], 0
	lea r12, [rcx + rax]
	je .L168997
	mov rdi, r12
	call get_entity_from_handle
	test rax, rax
	je .L168991
	cmp byte ptr [r12 + 16], 0
	je .L168997
	mov edi, ebx
	mov rsi, r12
	call is_vehicle_protection_off
	test eax, eax
	jne .L168940
	mov byte ptr [r12 + 17], 0
.L168940:
	cmp byte ptr [r12 + 16], 0
	je .L168997
	test r15d, r15d
	je .L168966
	test r13b, r13b
	je .L1689d1
	mov rax, qword ptr [r14]
	cmp rax, qword ptr [r12]
	jne .L168966
	mov rax, qword ptr [r14 + 8]
	cmp rax, qword ptr [r12 + 8]
	je .L1689d1
.L168966:
	cmp byte ptr [r12 + 17], 0
	je .L168973
	push 1
	pop rsi
	jmp .L16898a
.L168973:
	xor edi, edi
	test ebx, ebx
	mov rsi, r12
	setne dil
	shl edi, 4
	inc edi
	call is_entity_in_effect_list
	mov esi, eax
.L16898a:
	mov edi, ebx
	call set_vehicle_protection_flag
.L168991:
	mov byte ptr [r12 + 16], 0
.L168997:
	test r15d, r15d
	setne al
	and al, r13b
	cmp al, 1
	jne .L1689e9
	mov rax, qword ptr [r14]
	mov edi, ebx
	mov rsi, r14
	mov qword ptr [r12], rax
	mov rax, qword ptr [r14 + 8]
	mov qword ptr [r12 + 8], rax
	mov byte ptr [r12 + 16], 1
	call is_vehicle_protection_off
	mov byte ptr [r12 + 17], al
	cmp byte ptr [r12 + 16], 0
	je .L1689e9
.L1689d1:
	push 1
	pop rsi
	mov edi, ebx
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp set_vehicle_protection_flag
.L1689e9:
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size apply_vehicle_protection, . - apply_vehicle_protection
.endif

// Checks a type number against a fixed set of values.
.ifndef FROM_C_is_value_in_set
	.section .text.is_value_in_set,"ax",@progbits
	.globl is_value_in_set
	.type is_value_in_set,@function
is_value_in_set:
	lea eax, [rdi - 2]
	mov edx, 323
	cmp eax, 9
	shrx eax, edx, eax
	setb cl
	and al, cl
	cmp edi, 20
	sete cl
	or cl, al
	movzx eax, cl
	ret
	.size is_value_in_set, . - is_value_in_set
.endif

// Records a position and heading and places an object there.
.ifndef FROM_C_place_oriented_zone_object
	.section .text.place_oriented_zone_object,"ax",@progbits
	.globl place_oriented_zone_object
	.type place_oriented_zone_object,@function
place_oriented_zone_object:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 24
	movsxd rax, edi
	lea rdx, [rip + oriented_zone_table]
	vmovss dword ptr [rbp - 20], xmm1
	vmovss dword ptr [rbp - 16], xmm0
	lea rbx, [rip + driving_zone_objects]
	imul rcx, rax, 24
	shl rax, 4
	add rbx, rax
	vmovss dword ptr [rcx + rdx], xmm0
	vaddss xmm0, xmm4, dword ptr [rip + int_240090]
	vmovss dword ptr [rcx + rdx + 4], xmm1
	vmovaps xmm1, xmm3
	vmovss dword ptr [rcx + rdx + 8], xmm2
	vmovss dword ptr [rcx + rdx + 12], xmm3
	vmovss dword ptr [rcx + rdx + 16], xmm4
	mov byte ptr [rcx + rdx + 21], 1
	vmovss dword ptr [rbp - 12], xmm0
	vbroadcastss xmm0, dword ptr [rip + int_2402b4]
	vxorps xmm0, xmm2, xmm0
	call atan2_approx
	vaddss xmm3, xmm0, dword ptr [rip + int_240148]
	vmovss xmm0, dword ptr [rbp - 16]
	vmovss xmm1, dword ptr [rbp - 20]
	vmovss xmm2, dword ptr [rbp - 12]
	mov rdi, rbx
	add rsp, 24
	pop rbx
	pop rbp
	jmp set_entity_position
	.size place_oriented_zone_object, . - place_oriented_zone_object
.endif

// Returns a point's absolute offsets in a zone's local axes.
.ifndef FROM_C_get_offset_in_zone_axes
	.section .text.get_offset_in_zone_axes,"ax",@progbits
	.globl get_offset_in_zone_axes
	.type get_offset_in_zone_axes,@function
get_offset_in_zone_axes:
	movsxd rax, edi
	lea rdi, [rip + oriented_zone_table]
	vmovss xmm1, dword ptr [rsi + 4]
	vmovss xmm0, dword ptr [rsi]
	imul rax, rax, 24
	vsubss xmm1, xmm1, dword ptr [rax + rdi + 4]
	vmovss xmm3, dword ptr [rax + rdi + 12]
	vmovss xmm2, dword ptr [rax + rdi + 8]
	vsubss xmm0, xmm0, dword ptr [rax + rdi]
	vmulss xmm4, xmm1, xmm3
	vmulss xmm1, xmm1, xmm2
	vfmadd231ss xmm4, xmm0, xmm2
	vfmsub231ss xmm1, xmm0, xmm3
	vmovss dword ptr [rdx], xmm4
	vmovss dword ptr [rcx], xmm1
	vbroadcastss xmm1, dword ptr [rip + int_2402b4]
	vmovss xmm0, dword ptr [rdx]
	vxorps xmm2, xmm0, xmm1
	vmaxss xmm0, xmm2, xmm0
	vmovss dword ptr [rdx], xmm0
	vmovss xmm0, dword ptr [rcx]
	vxorps xmm1, xmm0, xmm1
	vmaxss xmm0, xmm1, xmm0
	vmovss dword ptr [rcx], xmm0
	ret
	.size get_offset_in_zone_axes, . - get_offset_in_zone_axes
.endif

// Shows a message followed by the car's name or "this car".
.ifndef FROM_C_notify_with_vehicle_name
	.section .text.notify_with_vehicle_name,"ax",@progbits
	.globl notify_with_vehicle_name
	.type notify_with_vehicle_name,@function
notify_with_vehicle_name:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 96
	mov ebx, esi
	call translate_text
	lea rdi, [rbp - 112]
	mov rsi, rax
	call append_string
	mov edi, ebx
	mov r14, rax
	call get_vehicle_display_name
	lea rsi, [rip + data_265711]
	mov rdi, r14
	mov rbx, rax
	call append_string
	mov r14, rax
	test rbx, rbx
	je .L168f96
	cmp byte ptr [rbx], 0
	jne .L168fa5
.L168f96:
	lea rdi, [rip + vehicles_data_250c41]
	call translate_text
	mov rbx, rax
.L168fa5:
	mov rdi, r14
	mov rsi, rbx
	call append_string
	lea rdi, [rbp - 112]
	call set_game_text_translated
	add rsp, 96
	pop rbx
	pop r14
	pop rbp
	ret
	.size notify_with_vehicle_name, . - notify_with_vehicle_name
.endif

// Resets the changed handling fields to their original values.
.ifndef FROM_C_restore_handling_sliders
	.section .text.restore_handling_sliders,"ax",@progbits
	.globl restore_handling_sliders
	.type restore_handling_sliders,@function
restore_handling_sliders:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	lea r15, [rip + handling_original_values]
	xor r14d, r14d
	lea r12, [rip + saved_handling_values]
	xor r13d, r13d
	mov qword ptr [rbp - 48], rdi
.L16908a:
	cmp r13, 64
	je .L1690fd
	mov rbx, qword ptr [r13 + r12]
	test rbx, rbx
	je .L1690d3
	lea rax, [rip + pointer_224970]
	mov rdi, qword ptr [rbp - 48]
	mov esi, dword ptr [rax + 4*r13 + 8]
	call find_entity_component_by_type
	cmp rbx, rax
	jne .L1690d3
	vxorps xmm0, xmm0, xmm0
	cmp r13, 48
	je .L1690c6
	vmovss xmm0, dword ptr [rip + int_23fd10]
.L1690c6:
	mov rdi, qword ptr [r13 + r12]
	mov esi, r14d
	call apply_handling_multiplier
.L1690d3:
	and qword ptr [r13 + r12], 0
	vxorps xmm0, xmm0, xmm0
	cmp r13, 48
	je .L1690eb
	vmovss xmm0, dword ptr [rip + int_23fd10]
.L1690eb:
	vmovss dword ptr [r15], xmm0
	add r13, 8
	add r15, 4
	inc r14d
	jmp .L16908a
.L1690fd:
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size restore_handling_sliders, . - restore_handling_sliders
.endif

// Restores saved wheel arrays for vehicle data still in place.
.ifndef FROM_C_restore_vehicle_wheel_data
	.section .text.restore_vehicle_wheel_data,"ax",@progbits
	.globl restore_vehicle_wheel_data
	.type restore_vehicle_wheel_data,@function
restore_vehicle_wheel_data:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov rbx, rdi
	lea r15, [rip + saved_wheel_field_values]
	lea r12, [rip + vehicles_data_222660]
	xor r14d, r14d
.L16912e:
	cmp r14, 5
	je .L169183
	mov r13, qword ptr [r15]
	test r13, r13
	je .L169166
	mov esi, dword ptr [r12]
	mov rdi, rbx
	call find_entity_component_by_type
	cmp r13, rax
	je .L16915c
	mov rsi, qword ptr [r15]
	mov rdi, rbx
	call has_entity_component
	test eax, eax
	je .L169166
.L16915c:
	mov edi, r14d
	call restore_wheel_field_block
	jmp .L169176
.L169166:
	and qword ptr [r15], 0
	lea rax, [rip + wheel_field_changed_marks]
	mov byte ptr [r14 + rax], 0
.L169176:
	inc r14
	add r15, 8
	add r12, 12
	jmp .L16912e
.L169183:
	and dword ptr [rip + vehicles_int_2f0494], 0
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size restore_vehicle_wheel_data, . - restore_vehicle_wheel_data
.endif

// Applies a slider value to the matching handling fields.
.ifndef FROM_C_apply_handling_multiplier
	.section .text.apply_handling_multiplier,"ax",@progbits
	.globl apply_handling_multiplier
	.type apply_handling_multiplier,@function
apply_handling_multiplier:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	movsxd rax, esi
	lea r13, [rip + handling_base_multipliers]
	mov ebx, esi
	mov r14, rdi
	xor r15d, r15d
	lea r12, [rbp - 60]
	vmovss dword ptr [rbp - 44], xmm0
	mov qword ptr [rbp - 56], rax
	shl rax, 4
	add r13, rax
.L1691d0:
	mov rdi, r14
	mov esi, ebx
	mov edx, r15d
	mov rcx, r12
	call get_handling_field_pointer
	test rax, rax
	je .L16923a
	mov rdi, r14
	mov esi, ebx
	mov edx, r15d
	mov rcx, r12
	call get_handling_field_pointer
	vmovss xmm0, dword ptr [r13 + 4*r15]
	cmp ebx, 6
	jne .L16920c
	vaddss xmm0, xmm0, dword ptr [rbp - 44]
	vmovss dword ptr [rax], xmm0
	jmp .L169235
.L16920c:
	vmulss xmm0, xmm0, dword ptr [rbp - 44]
	vmovss dword ptr [rax], xmm0
	cmp ebx, 7
	jne .L169235
	vucomiss xmm0, dword ptr [rip + int_240a60]
	jbe .L169235
	vmovss xmm1, dword ptr [rip + int_23fd10]
	vdivss xmm0, xmm1, xmm0
	vmovss dword ptr [rax + 4], xmm0
.L169235:
	inc r15
	jmp .L1691d0
.L16923a:
	vmovss xmm0, dword ptr [rbp - 44]
	mov rcx, qword ptr [rbp - 56]
	lea rax, [rip + handling_original_values]
	vmovss dword ptr [rax + 4*rcx], xmm0
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size apply_handling_multiplier, . - apply_handling_multiplier
.endif

// Returns the address and count of a handling field.
.ifndef FROM_C_get_handling_field_pointer
	.section .text.get_handling_field_pointer,"ax",@progbits
	.globl get_handling_field_pointer
	.type get_handling_field_pointer,@function
get_handling_field_pointer:
	and dword ptr [rcx], 0
	test rdi, rdi
	je .L1692d5
	movsxd rsi, esi
	lea rax, [rip + pointer_224970]
	mov r8, rsi
	shl r8, 5
	add rax, r8
	mov r8d, 167
	bt r8, rsi
	jae .L169292
	mov dword ptr [rcx], 1
	test edx, edx
	je .L1692cd
	jmp .L1692d5
.L169292:
	movzx r8d, word ptr [rax + 12]
	mov rsi, qword ptr [rdi + r8]
	test rsi, rsi
	je .L1692b8
	movzx edi, word ptr [rdi + r8 + 8]
	cmp di, 4
	push 4
	pop r8
	cmovb r8d, edi
	movzx edi, r8w
	jmp .L1692ba
.L1692b8:
	xor edi, edi
.L1692ba:
	mov dword ptr [rcx], edi
	cmp edx, edi
	jge .L1692d5
	movzx ecx, word ptr [rax + 14]
	imul edx, ecx
	add rsi, rdx
	mov rdi, rsi
.L1692cd:
	movzx eax, word ptr [rax + 16]
	add rax, rdi
	ret
.L1692d5:
	xor eax, eax
	ret
	.size get_handling_field_pointer, . - get_handling_field_pointer
.endif

// Copies saved wheel field bytes back into each entry.
.ifndef FROM_C_restore_wheel_field_block
	.section .text.restore_wheel_field_block,"ax",@progbits
	.globl restore_wheel_field_block
	.type restore_wheel_field_block,@function
restore_wheel_field_block:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov ebx, edi
	call get_wheel_backup_offset
	movsxd rbx, ebx
	movsxd r13, eax
	lea rcx, [rip + wheel_field_changed_marks]
	add r13, qword ptr [rip + long_2f0598]
	lea r15, [rip + vehicles_data_222660]
	xor r14d, r14d
	imul rax, rbx, 12
	movzx r12d, byte ptr [rbx + rcx]
	add r15, rax
.L169317:
	lea rax, [rip + saved_wheel_field_values]
	cmp r12d, r14d
	je .L169355
	mov rdi, qword ptr [rax + 8*rbx]
	mov esi, ebx
	mov edx, r14d
	lea rcx, [rbp - 44]
	call get_wheel_field_pointer
	test rax, rax
	je .L169350
	movzx edx, word ptr [r15 + 10]
	mov esi, r14d
	mov rdi, rax
	imul esi, edx
	add rsi, r13
	call memcpy
.L169350:
	inc r14d
	jmp .L169317
.L169355:
	and qword ptr [rax + 8*rbx], 0
	lea rax, [rip + wheel_field_changed_marks]
	mov byte ptr [rbx + rax], 0
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size restore_wheel_field_block, . - restore_wheel_field_block
.endif

// Sums the sizes of earlier fields to find a backup offset.
.ifndef FROM_C_get_wheel_backup_offset
	.section .text.get_wheel_backup_offset,"ax",@progbits
	.globl get_wheel_backup_offset
	.type get_wheel_backup_offset,@function
get_wheel_backup_offset:
	mov eax, edi
	lea rdx, [rip + vehicles_data_222660]
	xor esi, esi
	sar eax, 31
	andn eax, eax, edi
	imul rcx, rax, 12
	xor eax, eax
.L16938d:
	cmp rcx, rsi
	je .L1693af
	movzx edi, word ptr [rsi + rdx + 10]
	cmp rsi, 12
	sete r8b
	add rsi, 12
	add r8b, r8b
	shlx edi, edi, r8d
	add eax, edi
	jmp .L16938d
.L1693af:
	ret
	.size get_wheel_backup_offset, . - get_wheel_backup_offset
.endif

// Returns the address of a wheel field for one entry.
.ifndef FROM_C_get_wheel_field_pointer
	.section .text.get_wheel_field_pointer,"ax",@progbits
	.globl get_wheel_field_pointer
	.type get_wheel_field_pointer,@function
get_wheel_field_pointer:
	and dword ptr [rcx], 0
	test rdi, rdi
	je .L16941d
	movsxd rsi, esi
	lea rax, [rip + vehicles_data_222660]
	imul r8, rsi, 12
	add rax, r8
	cmp esi, 1
	jne .L1693f4
	movzx r8d, word ptr [rax + 4]
	mov rsi, qword ptr [rdi + r8]
	test rsi, rsi
	je .L169400
	movzx edi, word ptr [rdi + r8 + 8]
	cmp di, 4
	push 4
	pop r8
	cmovb r8d, edi
	movzx edi, r8w
	jmp .L169402
.L1693f4:
	mov dword ptr [rcx], 1
	test edx, edx
	je .L169415
	jmp .L16941d
.L169400:
	xor edi, edi
.L169402:
	mov dword ptr [rcx], edi
	cmp edx, edi
	jge .L16941d
	movzx ecx, word ptr [rax + 6]
	imul edx, ecx
	add rsi, rdx
	mov rdi, rsi
.L169415:
	movzx eax, word ptr [rax + 8]
	add rax, rdi
	ret
.L16941d:
	xor eax, eax
	ret
	.size get_wheel_field_pointer, . - get_wheel_field_pointer
.endif

// Reads current and original handling values into a display buffer.
.ifndef FROM_C_read_handling_values
	.section .text.read_handling_values,"ax",@progbits
	.globl read_handling_values
	.type read_handling_values,@function
read_handling_values:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	and dword ptr [rsi + 64], 0
	mov qword ptr [rbp - 64], rdi
	lea rcx, [rsi + 32]
	xor r15d, r15d
	lea r12, [rip + saved_handling_values]
	lea r14, [rip + handling_base_multipliers]
	xor ebx, ebx
	mov eax, dword ptr [rip + handling_loaded_model]
	mov qword ptr [rbp - 56], rsi
	mov qword ptr [rbp - 48], rcx
	mov dword ptr [rsi + 68], eax
.L169461:
	cmp rbx, 32
	je .L1694fd
	lea rax, [rip + pointer_224970]
	mov rdi, qword ptr [rbp - 64]
	mov esi, dword ptr [rax + 8*rbx + 8]
	call find_entity_component_by_type
	mov rdi, rax
	mov esi, r15d
	xor edx, edx
	lea rcx, [rbp - 68]
	mov r13, rax
	call get_handling_field_pointer
	test rax, rax
	je .L1694dc
	vmovss xmm0, dword ptr [rax]
	mov rcx, qword ptr [rbp - 48]
	lea rax, [rcx + rbx]
	vmovss dword ptr [rcx + rbx], xmm0
	cmp qword ptr [r12], r13
	cmove rax, r14
	vmovss xmm0, dword ptr [rax]
	vmovss dword ptr [rcx + rbx - 32], xmm0
	cmp rbx, 24
	je .L1694cb
	vucomiss xmm0, dword ptr [rip + int_240918]
	jbe .L1694e9
.L1694cb:
	push 1
	pop rax
	mov rcx, qword ptr [rbp - 56]
	shlx eax, eax, r15d
	or dword ptr [rcx + 64], eax
	jmp .L1694e9
.L1694dc:
	mov rax, qword ptr [rbp - 48]
	and dword ptr [rax + rbx], 0
	and dword ptr [rax + rbx - 32], 0
.L1694e9:
	add rbx, 4
	inc r15d
	add r12, 8
	add r14, 16
	jmp .L169461
.L1694fd:
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size read_handling_values, . - read_handling_values
.endif

// Returns the name of a handling slider.
.ifndef FROM_C_get_handling_slider_name
	.section .text.get_handling_slider_name,"ax",@progbits
	.globl get_handling_slider_name
	.type get_handling_slider_name,@function
get_handling_slider_name:
	cmp edi, 7
	jg .L169524
	movsxd rax, edi
	lea rcx, [rip + pointer_224970]
	shl rax, 5
	mov rax, qword ptr [rax + rcx]
	ret
.L169524:
	lea rax, [rip + aTopSpeed_0]
	ret
	.size get_handling_slider_name, . - get_handling_slider_name
.endif

// Reads the matching state native and returns true if unset.
.ifndef FROM_C_is_vehicle_protection_off
	.section .text.is_vehicle_protection_off,"ax",@progbits
	.globl is_vehicle_protection_off
	.type is_vehicle_protection_off,@function
is_vehicle_protection_off:
	push rbp
	mov rbp, rsp
	test edi, edi
	mov eax, NATIVE_GET_ENTITY_CAN_BE_DAMAGED
	mov edi, NATIVE_GET_VEHICLE_TYRES_CAN_BURST
	cmove rdi, rax
	push 2
	pop rdx
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	not eax
	and eax, 1
	pop rbp
	ret
	.size is_vehicle_protection_off, . - is_vehicle_protection_off
.endif

// Sets invincibility or the other protection on a stored vehicle.
.ifndef FROM_C_set_vehicle_protection_flag
	.section .text.set_vehicle_protection_flag,"ax",@progbits
	.globl set_vehicle_protection_flag
	.type set_vehicle_protection_flag,@function
set_vehicle_protection_flag:
	test edi, edi
	mov edx, NATIVE_SET_ENTITY_INVINCIBLE
	mov eax, NATIVE_SET_VEHICLE_TYRES_CAN_BURST
	mov ecx, esi
	lea rsi, [rip + protected_vehicle_handles]
	cmove rax, rdx
	mov edx, edi
	xor ecx, edi
	imul rdx, rdx, 24
	add rsi, rdx
	push 3
	pop rdx
	mov rdi, rax
	xor r8d, r8d
	xor r9d, r9d
	jmp call_native_int
	.size set_vehicle_protection_flag, . - set_vehicle_protection_flag
.endif

// Drives to the waypoint and stops on arrival, with notices.
.ifndef FROM_C_update_auto_drive_task
	.section .text.update_auto_drive_task,"ax",@progbits
	.globl update_auto_drive_task
	.type update_auto_drive_task,@function
update_auto_drive_task:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 176
	mov r12d, dword ptr [rip + auto_drive_mode]
	mov eax, dword ptr [rip + auto_drive_applied_mode]
	mov r14, rsi
	cmp r12d, eax
	jne .L18e8ab
	test r12d, r12d
	sete al
	cmp r12d, 3
	setge cl
	or cl, al
	jne .L18ea58
	mov eax, dword ptr [rip + menu_frame_counter]
	push 30
	pop rcx
	xor edx, edx
	div ecx
	test edx, edx
	jne .L18ea58
	lea rdi, [rbp - 48]
	call get_waypoint_position
	test eax, eax
	je .L18ea58
	vmovss xmm1, dword ptr [rbp - 44]
	vmovss xmm0, dword ptr [rbp - 48]
	vmovss xmm2, dword ptr [rip + int_240040]
	vsubss xmm1, xmm1, dword ptr [r14 + 4]
	vsubss xmm0, xmm0, dword ptr [r14]
	vmulss xmm1, xmm1, xmm1
	vfmadd231ss xmm1, xmm0, xmm0
	vucomiss xmm2, xmm1
	jbe .L18ea58
	mov dword ptr [rip + auto_drive_mode], 0
	jmp .L18ea58
.L18e8ab:
	mov rbx, rdi
	test eax, eax
	je .L18e8f0
	lea r15, [rbp - 56]
	lea rdx, [rbp - 52]
	mov rdi, rbx
	mov rsi, r15
	call get_vehicle_model_class_values
	mov eax, dword ptr [r15]
	cmp eax, 251
	je .L18e8d6
	cmp eax, 172
	jne .L18e8f0
.L18e8d6:
	lea rdx, [rip + data_27918c]
	push 7
	pop rcx
	mov edi, NATIVE_CLEAR_PED_TASKS_ADVANCED
	mov rsi, rbx
	xor r8d, r8d
	call call_native_with_format
.L18e8f0:
	mov dword ptr [rip + auto_drive_applied_mode], r12d
	test r12d, r12d
	je .L18ea58
	lea r15, [rbp - 96]
	mov rdi, rbx
	mov rsi, r15
	call get_ped_vehicle
	mov rax, qword ptr [r15 + 8]
	or rax, qword ptr [r15]
	je .L18e921
	lea r14, [rip + aInAVehicle]
	jmp .L18e995
.L18e921:
	call has_free_task_slots
	test eax, eax
	je .L18e975
	cmp r12d, 2
	jg .L18e9ca
	lea rdi, [rbp - 48]
	call get_waypoint_position
	test eax, eax
	je .L18e97e
	lea rdi, [rbp - 40]
	vmovss xmm2, dword ptr [rip + int_24023c]
	vmovss xmm0, dword ptr [rdi - 8]
	vmovss xmm1, dword ptr [rdi - 4]
	call get_ground_height_at
	cmp eax, 2
	je .L18e9f9
	vmovss xmm0, dword ptr [r14 + 8]
	vmovss dword ptr [rbp - 40], xmm0
	jmp .L18e9f9
.L18e975:
	lea r14, [rip + aGameTaskPoolIs]
	jmp .L18e995
.L18e97e:
	lea r14, [rip + aSetAWaypointFi]
	mov rdi, r14
	call translate_text
	mov rdi, rax
	call set_game_text_translated
.L18e995:
	mov rdi, r14
	call translate_text
	test rax, rax
	je .L18e9ca
	and dword ptr [rip + auto_drive_applied_mode], 0
	mov dword ptr [rip + auto_drive_mode], 0
	mov rdi, rax
	add rsp, 176
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	jmp show_refusal_message
.L18e9ca:
	cmp r12d, 3
	jne .L18e9f9
	lea rdx, [rip + data_25d6d0]
	push 4
	pop rcx
	mov edi, NATIVE_TASK_WANDER_WITH_FLAGS
	mov rsi, rbx
	xor r8d, r8d
	add rsp, 176
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	jmp call_native_with_format
.L18e9f9:
	vxorps xmm1, xmm1, xmm1
	lea rsi, [rbp - 208]
	vmovss xmm0, dword ptr [rbp - 40]
	vmovsd xmm2, qword ptr [rbp - 48]
	xor eax, eax
	cmp r12d, 2
	vmovups ymmword ptr [rsi + 48], ymm1
	vmovups ymmword ptr [rsi + 32], ymm1
	sete al
	vmovups xmm1, xmmword ptr [rbx]
	shl eax, 23
	add rax, 1065353216
	vmovaps xmmword ptr [rsi], xmm1
	vmovsd qword ptr [rsi + 16], xmm2
	vmovss dword ptr [rsi + 24], xmm0
	and dword ptr [rsi + 28], 0
	mov qword ptr [rsi + 32], rax
	push 6
	pop rdx
	lea rcx, [rbp - 128]
	mov edi, NATIVE_TASK_SHARK_CIRCLE_COORD
	vzeroupper
	call call_native_with_result
.L18ea58:
	add rsp, 176
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size update_auto_drive_task, . - update_auto_drive_task
.endif

// Thunk that returns the vehicle of a ped.
.ifndef FROM_C_get_ped_vehicle_thunk
	.section .text.get_ped_vehicle_thunk,"ax",@progbits
	.globl get_ped_vehicle_thunk
	.type get_ped_vehicle_thunk,@function
get_ped_vehicle_thunk:
	jmp get_ped_vehicle
	.size get_ped_vehicle_thunk, . - get_ped_vehicle_thunk
.endif

// Returns the player's last or current vehicle and checks it is valid.
.ifndef FROM_C_get_current_or_last_vehicle
	.section .text.get_current_or_last_vehicle,"ax",@progbits
	.globl get_current_or_last_vehicle
	.type get_current_or_last_vehicle,@function
get_current_or_last_vehicle:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 32
	vxorps xmm0, xmm0, xmm0
	mov rbx, rsi
	vmovaps xmmword ptr [rbp - 32], xmm0
	vmovups xmmword ptr [rsi], xmm0
	test edi, edi
	je .L18ea9f
	mov edi, NATIVE_GET_LAST_DRIVEN_VEHICLE
	xor esi, esi
	xor edx, edx
	mov rcx, rbx
	call call_native_with_result
	jmp .L18eab6
.L18ea9f:
	lea r14, [rbp - 48]
	mov rdi, r14
	call get_player_ped
	mov rdi, r14
	mov rsi, rbx
	call get_ped_vehicle
.L18eab6:
	mov rdi, rbx
	call get_entity_from_handle
	mov rdi, rax
	add rsp, 32
	pop rbx
	pop r14
	pop rbp
	jmp is_entity_vehicle
	.size get_current_or_last_vehicle, . - get_current_or_last_vehicle
.endif

// Sets a vehicle's angular velocity relative to its orientation.
.ifndef FROM_C_spin_vehicle
	.section .text.spin_vehicle,"ax",@progbits
	.globl spin_vehicle
	.type spin_vehicle,@function
spin_vehicle:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 120
	vmovss dword ptr [rbp - 36], xmm3
	vmovss dword ptr [rbp - 32], xmm2
	vmovaps xmmword ptr [rbp - 80], xmm1
	vmovss dword ptr [rbp - 28], xmm0
	mov r14, rdi
	call get_entity_from_handle
	test rax, rax
	je .L18ebee
	vmovups xmm0, xmmword ptr [r14]
	lea r14, [rbp - 112]
	mov rbx, rax
	vmovaps xmmword ptr [r14], xmm0
	vxorps xmm0, xmm0, xmm0
	vmovaps xmmword ptr [r14 + 16], xmm0
	push 3
	pop rdx
	lea r15, [rbp - 144]
	mov edi, NATIVE_GET_ENTITY_SPEED_VECTOR
	mov rsi, r14
	mov rcx, r15
	call call_native_with_result
	vmovaps xmm0, xmmword ptr [r15]
	vmovaps xmm3, xmmword ptr [rbp - 80]
	xor r15d, r15d
	vmovaps xmmword ptr [rbp - 64], xmm0
	vmovss xmm0, dword ptr [rbx + 88]
	vmovsd xmm1, qword ptr [rbp - 64]
	vmovsd xmm2, qword ptr [rbx + 80]
	vfmadd213ss xmm0, xmm3, dword ptr [rbp - 56]
	vbroadcastss xmm3, xmm3
	vaddss xmm0, xmm0, dword ptr [rbp - 28]
	vfmadd213ps xmm3, xmm2, xmm1
	vmovlps qword ptr [r14 + 16], xmm3
	vmovss dword ptr [r14 + 24], xmm0
	and dword ptr [r14 + 28], 0
	push 4
	pop rdx
	mov edi, NATIVE_SET_ENTITY_VELOCITY
	mov rsi, r14
	xor ecx, ecx
	call call_native_with_result
	vmovss xmm2, dword ptr [rbp - 36]
	vmovss xmm3, dword ptr [rbp - 32]
	vxorps xmm0, xmm0, xmm0
.L18eb9c:
	cmp r15, 3
	je .L18ebc3
	vmulss xmm1, xmm2, dword ptr [rbx + 4*r15 + 64]
	vfmadd231ss xmm1, xmm3, dword ptr [rbx + 4*r15 + 80]
	vfmadd231ss xmm1, xmm0, dword ptr [rbx + 4*r15 + 96]
	vmovss dword ptr [rbp + 4*r15 - 64], xmm1
	inc r15
	jmp .L18eb9c
.L18ebc3:
	vmovss xmm0, dword ptr [rbp - 56]
	vmovsd xmm1, qword ptr [rbp - 64]
	lea rsi, [rbp - 112]
	vmovsd qword ptr [rsi + 16], xmm1
	vmovss dword ptr [rsi + 24], xmm0
	and dword ptr [rsi + 28], 0
	push 4
	pop rdx
	mov edi, NATIVE_SET_ENTITY_ANGULAR_VELOCITY
	xor ecx, ecx
	call call_native_with_result
.L18ebee:
	add rsp, 120
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size spin_vehicle, . - spin_vehicle
.endif

// Gives nearby entities an outward and upward velocity from a point.
.ifndef FROM_C_push_nearby_vehicles_away
	.section .text.push_nearby_vehicles_away,"ax",@progbits
	.globl push_nearby_vehicles_away
	.type push_nearby_vehicles_away,@function
push_nearby_vehicles_away:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov rbx, rsi
	mov r14, rdi
	call apply_area_entity_options
	mov rax, qword ptr [rip + world_options_shared]
	mov ecx, dword ptr [rax + 1172]
	test ecx, ecx
	je .L193de4
	dec ecx
	mov dword ptr [rax + 1172], ecx
	push 2
	pop r13
	lea r15, [rbp - 64]
.L193d46:
	sub r13d, 1
	jb .L193de4
	vmovss xmm1, dword ptr [rip + int_24014c]
	vxorps xmm0, xmm0, xmm0
	mov rdi, r14
	call find_next_entity_in_ring
	test rax, rax
	je .L193de4
	mov rdi, rax
	mov rsi, r15
	mov rdx, rbx
	mov r12, rax
	call get_entity_handle_limited
	test eax, eax
	je .L193de4
	mov rdi, r12
	lea rsi, [rbp - 48]
	call get_entity_coords_2d
	vmovss xmm1, dword ptr [rbp - 44]
	vmovss xmm0, dword ptr [rbp - 48]
	vmovss xmm3, dword ptr [rip + int_2402c8]
	mov rdi, r15
	vsubss xmm1, xmm1, dword ptr [r14 + 4]
	vsubss xmm0, xmm0, dword ptr [r14]
	vmulss xmm2, xmm1, xmm1
	vfmadd231ss xmm2, xmm0, xmm0
	vsqrtss xmm2, xmm2, xmm2
	vaddss xmm2, xmm2, dword ptr [rip + int_240764]
	vdivss xmm0, xmm0, xmm2
	vdivss xmm1, xmm1, xmm2
	vmovss xmm2, dword ptr [rip + int_24033c]
	vmulss xmm0, xmm0, xmm3
	vmulss xmm1, xmm1, xmm3
	push 1
	pop rsi
	call set_entity_velocity
	jmp .L193d46
.L193de4:
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size push_nearby_vehicles_away, . - push_nearby_vehicles_away
.endif

// Holds the vehicle at a set speed and shows messages when it turns off or cannot start.
.ifndef FROM_C_update_cruise_control
	.section .text.update_cruise_control,"ax",@progbits
	.globl update_cruise_control
	.type update_cruise_control,@function
update_cruise_control:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 16
	cmp dword ptr [rip + cruise_control_switch], 0
	mov r14, qword ptr [rip + current_vehicle_state]
	je .L196df0
	mov rax, qword ptr [r14]
	mov rbx, rsi
	test rax, rax
	jne .L196d0a
	cmp qword ptr [r14 + 8], 0
	je .L196e02
.L196d0a:
	test edx, edx
	je .L196dbb
.L196d12:
	cmp qword ptr [rbx], rax
	jne .L196dbb
	mov rax, qword ptr [rbx + 8]
	cmp rax, qword ptr [r14 + 8]
	jne .L196dbb
	mov rdi, rbx
	call get_entity_speed
	mov r14, qword ptr [rip + current_vehicle_state]
	mov eax, dword ptr [r14 + 24]
	cmp eax, dword ptr [rip + cruise_control_speed_setting]
	je .L196d7d
	mov eax, dword ptr [rip + cruise_control_speed_setting]
	vmovaps xmm2, xmm0
	mov dword ptr [r14 + 24], eax
	cmp dword ptr [rip + cruise_control_speed_setting], 0
	je .L196d6b
	vcvtsi2ss xmm1, xmm15, dword ptr [rip + cruise_control_speed_setting]
	vdivss xmm2, xmm1, dword ptr [rip + int_2404e4]
.L196d6b:
	vmovss xmm1, dword ptr [rip + int_240734]
	vmaxss xmm1, xmm1, xmm2
	vmovss dword ptr [r14 + 16], xmm1
.L196d7d:
	xor eax, eax
	cmp dword ptr [rip + is_menu_open], 0
	jne .L196d95
	cmp dword ptr [rip + is_spooner_camera_active], 0
	je .L196f0c
.L196d95:
	vmovss xmm2, dword ptr [r14 + 20]
	vxorps xmm1, xmm1, xmm1
	vucomiss xmm2, xmm1
	jb .L196e43
	vaddss xmm1, xmm2, dword ptr [rip + int_2402e8]
	vucomiss xmm1, xmm0
	jbe .L196e43
.L196dbb:
	vxorps xmm0, xmm0, xmm0
	lea rdi, [rip + aCruiseControlO]
	vmovups xmmword ptr [r14], xmm0
	mov dword ptr [rip + cruise_control_switch], 0
	inc dword ptr [rip + game_native_call_count]
	call translate_text
	mov rdi, rax
	add rsp, 16
	pop rbx
	pop r14
	pop rbp
	jmp set_game_text_translated
.L196df0:
	vxorps xmm0, xmm0, xmm0
	vmovups xmmword ptr [r14], xmm0
.L196df9:
	add rsp, 16
	pop rbx
	pop r14
	pop rbp
	ret
.L196e02:
	test edx, edx
	je .L196e17
	call get_vehicle_kind
	add eax, -3
	cmp eax, -3
	ja .L196ef1
.L196e17:
	mov dword ptr [rip + cruise_control_switch], 0
	lea rdi, [rip + aCruiseControlD]
	inc dword ptr [rip + game_native_call_count]
	call translate_text
	mov rdi, rax
	add rsp, 16
	pop rbx
	pop r14
	pop rbp
	jmp show_refusal_message
.L196e43:
	vmovss dword ptr [r14 + 20], xmm0
	xor ecx, ecx
	lea rdx, [rip + data_2438b8]
	vmovss xmm1, dword ptr [r14 + 16]
	cmp dword ptr [rip + is_frame_rate_high], 0
	vmovss dword ptr [rbp - 20], xmm0
	vmovss xmm0, dword ptr [rbp - 20]
	sete cl
	vmovss xmm2, dword ptr [rdx + 4*rcx]
	mov ecx, 265
	bextr edi, eax, ecx
	call step_speed_toward_target
	vmovss xmm1, dword ptr [rbp - 20]
	vaddss xmm2, xmm1, dword ptr [rip + int_240a60]
	vucomiss xmm0, xmm2
	ja .L196ea5
	vaddss xmm1, xmm1, dword ptr [rip + int_23fe94]
	vucomiss xmm1, xmm0
	jbe .L196df9
.L196ea5:
	push 2
	pop rdx
	mov edi, NATIVE_IS_VEHICLE_ON_ALL_WHEELS
	mov rsi, rbx
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	vmovss dword ptr [rbp - 20], xmm0
	call call_native_int
	vmovd xmm0, dword ptr [rbp - 20]
	test al, 1
	je .L196df9
	vmovd ecx, xmm0
	push 4
	pop rdx
	mov edi, NATIVE_SET_VEHICLE_FORWARD_SPEED
	mov rsi, rbx
	xor r8d, r8d
	xor r9d, r9d
	add rsp, 16
	pop rbx
	pop r14
	pop rbp
	jmp call_native_int
.L196ef1:
	mov rax, qword ptr [rbx]
	mov qword ptr [r14], rax
	mov rcx, qword ptr [rbx + 8]
	mov qword ptr [r14 + 8], rcx
	mov qword ptr [r14 + 20], -1082130432
	jmp .L196d12
.L196f0c:
	mov eax, dword ptr [rip + pressed_pad_buttons]
	test ax, 16640
	je .L196d95
	jmp .L196dbb
	.size update_cruise_control, . - update_cruise_control
.endif

// While driving fast, tasks nearby vehicles to move aside.
.ifndef FROM_C_clear_traffic_ahead
	.section .text.clear_traffic_ahead,"ax",@progbits
	.globl clear_traffic_ahead
	.type clear_traffic_ahead,@function
clear_traffic_ahead:
	cmp dword ptr [rip + vehicles_int_2f546c], 0
	je .L196faf
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 184
	mov eax, dword ptr [rip + menu_frame_counter]
	mov rcx, qword ptr [rip + current_vehicle_state]
	mov r12, rdx
	sub eax, dword ptr [rcx + 36]
	cmp dword ptr [rip + is_frame_rate_high], 0
	push 10
	pop rcx
	push 20
	pop rdx
	cmove edx, ecx
	cmp eax, edx
	jb .L196f9e
	mov rbx, rsi
	mov r15, rdi
	push 2
	pop rdx
	mov edi, NATIVE_IS_VEHICLE_SIREN_ON
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	test al, 1
	je .L196f9e
	mov rdi, rbx
	call get_entity_speed
	vmovss xmm1, dword ptr [rip + int_23fd78]
	vucomiss xmm1, xmm0
	jbe .L196fb0
.L196f9e:
	add rsp, 184
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
.L196faf:
	ret
.L196fb0:
	vxorps xmm0, xmm0, xmm0
	lea rax, [rbp - 192]
	lea r13, [rbp - 224]
	lea r14, [rbp - 52]
	mov rdi, r15
	lea rbx, [r15 + 80]
	vmovups ymmword ptr [rax], ymm0
	vmovups ymmword ptr [r13], ymm0
	mov rsi, r14
	mov eax, dword ptr [rip + menu_frame_counter]
	mov rcx, qword ptr [rip + current_vehicle_state]
	mov dword ptr [rcx + 36], eax
	vzeroupper
	call get_entity_coords_2d
	vmovss xmm0, dword ptr [r15 + 120]
	mov edi, NATIVE_GET_LAST_DRIVEN_VEHICLE
	xor esi, esi
	xor edx, edx
	mov rcx, r13
	mov qword ptr [rbp - 64], 0
	vmovss dword ptr [r14 + 8], xmm0
	call call_native_with_result
	mov edi, NATIVE_GET_PARTNER_PED
	xor esi, esi
	xor edx, edx
	lea rcx, [rbp - 192]
	call call_native_with_result
	mov rdi, r12
	mov r12, r14
	call get_entity_from_handle
	mov rcx, qword ptr [rip + world_options_shared]
	lea rdi, [rbp - 192]
	mov qword ptr [rcx + 368], rax
	call get_entity_from_handle
	mov rcx, qword ptr [rip + world_options_shared]
	mov rdi, r13
	mov qword ptr [rcx + 376], rax
	mov qword ptr [rcx + 384], r15
	call get_entity_from_handle
	mov rcx, qword ptr [rip + world_options_shared]
	xor r14d, r14d
	mov qword ptr [rcx + 392], rax
	lea rcx, [rbp - 68]
	mov dword ptr [rcx], 8
.L197089:
	cmp r14d, 23
	ja .L196f9e
	cmp dword ptr [rbp - 64], 3
	jg .L196f9e
	vmovss xmm0, dword ptr [rip + int_24033c]
	vmovss xmm1, dword ptr [rip + int_2405ec]
	mov rdi, r12
	call find_next_entity_in_ring
	test rax, rax
	je .L196f9e
	lea r13, [rbp - 80]
	mov rdi, rax
	mov r15, rax
	mov rsi, r13
	call get_entity_coords_2d
	vmovss xmm0, dword ptr [r15 + 120]
	mov rdi, r12
	mov rsi, rbx
	mov rdx, r13
	vmovss dword ptr [rbp - 72], xmm0
	call get_traffic_evade_action
	test eax, eax
	je .L1971ac
	mov rdi, r15
	xor esi, esi
	mov r13d, eax
	call get_vehicle_seat_occupant
	cmp eax, 131071
	je .L1971ac
	mov edi, eax
	mov r12, rbx
	call get_ped_by_pool_index
	test rax, rax
	je .L1971a5
	mov rdi, rax
	mov rbx, rax
	call is_ped_safe_to_use
	test eax, eax
	je .L1971a5
	call has_free_task_slots
	test eax, eax
	je .L1971a5
	mov rdi, r15
	lea r15, [rbp - 68]
	lea rsi, [rbp - 112]
	mov rdx, r15
	call get_entity_handle_limited
	test eax, eax
	je .L1971a5
	mov rdi, rbx
	lea rsi, [rbp - 96]
	mov rdx, r15
	call get_entity_handle_limited
	test eax, eax
	je .L1971a5
	vmovaps xmm0, xmmword ptr [rbp - 96]
	vmovaps xmm1, xmmword ptr [rbp - 112]
	mov eax, r13d
	mov edi, NATIVE_TASK_VEHICLE_TEMP_ACTION
	lea rsi, [rbp - 160]
	vmovaps xmmword ptr [rbp - 144], xmm1
	vmovaps xmmword ptr [rbp - 160], xmm0
	mov qword ptr [rbp - 128], rax
	mov qword ptr [rbp - 120], 950
	push 6
	pop rdx
	call call_native_no_result_buffer
	mov rax, qword ptr [rbp - 64]
	inc eax
	mov qword ptr [rbp - 64], rax
.L1971a5:
	mov rbx, r12
	lea r12, [rbp - 52]
.L1971ac:
	inc r14d
	jmp .L197089
	.size clear_traffic_ahead, . - clear_traffic_ahead
.endif

// Moves a speed value toward a target at an acceleration or braking rate.
.ifndef FROM_C_step_speed_toward_target
	.section .text.step_speed_toward_target,"ax",@progbits
	.globl step_speed_toward_target
	.type step_speed_toward_target,@function
step_speed_toward_target:
	vucomiss xmm1, xmm0
	jbe .L1974b7
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x69,0xb9,0x05,0x8a,0x8e,0x0a,0x00
.else
	.byte 0xc4,0xe2,0x69,0xb9,0x05,0xcf,0x8e,0x0a,0x00
.endif
	vminss xmm0, xmm0, xmm1
	ret
.L1974b7:
	test edi, edi
	je .L1974bc
	ret
.L1974bc:
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x69,0xb9,0x05,0x97,0x90,0x0a,0x00
.else
	.byte 0xc4,0xe2,0x69,0xb9,0x05,0xdc,0x90,0x0a,0x00
.endif
	vmaxss xmm0, xmm0, xmm1
	ret
	.size step_speed_toward_target, . - step_speed_toward_target
.endif

// Picks a move-aside action from where a vehicle is relative to the player.
.ifndef FROM_C_get_traffic_evade_action
	.section .text.get_traffic_evade_action,"ax",@progbits
	.globl get_traffic_evade_action
	.type get_traffic_evade_action,@function
get_traffic_evade_action:
	vmovss xmm1, dword ptr [rdx + 4]
	vmovss xmm0, dword ptr [rdx]
	vmovss xmm3, dword ptr [rsi]
	vmovss xmm4, dword ptr [rsi + 4]
	vmovss xmm2, dword ptr [rdx + 8]
	xor eax, eax
	vsubss xmm1, xmm1, dword ptr [rdi + 4]
	vsubss xmm0, xmm0, dword ptr [rdi]
	vsubss xmm2, xmm2, dword ptr [rdi + 8]
	vmulss xmm5, xmm1, xmm4
	vmulss xmm1, xmm1, xmm3
	vfmsub231ss xmm1, xmm0, xmm4
	vucomiss xmm1, dword ptr [rip + int_240584]
	vfmadd231ss xmm5, xmm0, xmm3
	vbroadcastss xmm0, dword ptr [rip + int_240984]
	vmovss xmm3, dword ptr [rip + int_2405ec]
	vmovss xmm4, dword ptr [rip + int_2405d4]
	vandps xmm2, xmm2, xmm0
	vandps xmm0, xmm1, xmm0
	vcmpltps xmm3, xmm3, xmm5
	vcmpltps xmm4, xmm5, xmm4
	vorps xmm3, xmm4, xmm3
	setb al
	xor edx, edx
	vucomiss xmm0, dword ptr [rip + int_23fe1c]
	vmovd ecx, xmm3
	lea eax, [rax + 2*rax + 21]
	cmova eax, edx
	test cl, 1
	cmovne eax, edx
	vucomiss xmm2, dword ptr [rip + int_23ffcc]
	cmova eax, edx
	ret
	.size get_traffic_evade_action, . - get_traffic_evade_action
.endif

// Unsure: reads vehicle components and writes a changed state flag into one of them.
.ifndef FROM_C_set_vehicle_part_flag
	.section .text.set_vehicle_part_flag,"ax",@progbits
	.globl set_vehicle_part_flag
	.type set_vehicle_part_flag,@function
set_vehicle_part_flag:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov ebx, esi
	call get_entity_from_handle
	mov rdi, rax
	mov r14, rax
	call is_entity_vehicle
	test eax, eax
	je .L198534
	push 44
	pop rsi
	mov rdi, r14
	call get_entity_extension
	mov r15, rax
	push 17
	pop rsi
	mov rdi, r14
	call get_entity_extension
	mov rdi, r15
	mov rsi, rax
	mov edx, ebx
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	.byte 0xe9,0x13,0x00,0x00,0x00
.L198534:
	and qword ptr [rip + vehicle_part_data], 0
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	mov dword ptr [rbp - 52], edx
	mov rbx, rsi
	mov r15, rdi
	call is_valid_pointer
	test eax, eax
	je .L198570
	mov r15, qword ptr [r15 + 120]
	jmp .L198573
.L198570:
	xor r15d, r15d
.L198573:
	mov rdi, r15
	call is_valid_pointer
	xor r12d, r12d
	mov qword ptr [rbp - 72], rbx
	test eax, eax
	je .L198597
	mov eax, dword ptr [r15 + 16]
	cmp rax, 7
	ja .L198597
	mov r15, qword ptr [r15 + 8*rax + 32]
	jmp .L19859a
.L198597:
	xor r15d, r15d
.L19859a:
	vmovss xmm0, dword ptr [rip + vehicle_part_original_value]
	vmovss xmm1, dword ptr [rip + vehicle_part_changed_value]
	mov rax, qword ptr [rip + vehicle_part_data]
	mov r13d, dword ptr [rip + vehicles_int_2f54b4]
	mov r14d, dword ptr [rip + vehicles_int_2f54b0]
	xor ebx, ebx
	mov qword ptr [rbp - 64], rax
	vmovss dword ptr [rbp - 44], xmm0
	vmovaps xmm0, xmm1
.L1985ce:
	cmp r12d, -5
	je .L19879f
	mov rdi, r15
	vmovss dword ptr [rbp - 48], xmm0
	call is_valid_pointer
	test eax, eax
	je .L19879a
	mov eax, dword ptr [r15 + 208]
	mov ecx, 2047
	and eax, ecx
	sub r12d, 1
	jae .L198646
	lea ecx, [rax - 462]
	cmp ecx, 20
	ja .L1987c0
	mov edx, 1572865
	bt edx, ecx
	jae .L1987c0
	vmovss xmm0, dword ptr [r15 + 468]
	cmp r15, qword ptr [rbp - 64]
	je .L1986a8
	vmovss dword ptr [rip + vehicle_part_original_value], xmm0
	vmovss dword ptr [rbp - 44], xmm0
	mov r14d, dword ptr [r15 + 320]
	jmp .L1986e5
.L198646:
	vmovss xmm0, dword ptr [rbp - 48]
	lea ecx, [rax - 526]
	cmp ecx, -64
	jb .L19879f
	test ebx, ebx
	je .L198681
	add eax, 4294966834
	cmp eax, 54
	ja .L198681
	movabs rcx, 18014398509482001
	bt rcx, rax
	jae .L198681
	vmovss dword ptr [r15 + 468], xmm0
.L198681:
	mov eax, dword ptr [r15 + 320]
	mov edx, r13d
	mov ecx, 4294950731
	xor ebx, ebx
	and edx, 16564
	and eax, ecx
	or edx, eax
	mov dword ptr [r15 + 320], edx
	jmp .L198782
.L1986a8:
	vucomiss xmm0, dword ptr [rbp - 48]
	jne .L1986b1
	jnp .L1986be
.L1986b1:
	vmovss dword ptr [rip + vehicle_part_original_value], xmm0
	vmovss dword ptr [rbp - 44], xmm0
.L1986be:
	mov ecx, dword ptr [r15 + 320]
	xor r13d, ecx
	test r13w, 16564
	je .L1986d5
	mov r14d, ecx
	jmp .L1986e5
.L1986d5:
	and ecx, 4294950731
	and r14d, 16564
	or r14d, ecx
.L1986e5:
	cmp dword ptr [rbp - 52], 0
	mov dword ptr [rip + vehicles_int_2f54b0], r14d
	mov qword ptr [rip + vehicle_part_data], r15
	je .L19874d
	cmp dword ptr [rip + vehicle_part_flag_value], 0
	vmovss xmm0, dword ptr [rbp - 44]
	jle .L198717
	vcvtsi2ss xmm0, xmm15, dword ptr [rip + vehicle_part_flag_value]
	vdivss xmm0, xmm0, dword ptr [rip + int_2404e4]
.L198717:
	mov ecx, r14d
	vmovss dword ptr [rip + vehicle_part_changed_value], xmm0
	and ecx, 4294967115
	or ecx, 52
	cmp dword ptr [rip + int_2f548c], 0
	cmove ecx, r14d
	mov r13d, ecx
	and r13d, 4294950911
	cmp dword ptr [rip + vehicle_part_flag_value], 0
	cmovle r13d, ecx
	jmp .L19875d
.L19874d:
	vmovss xmm0, dword ptr [rbp - 44]
	mov r13d, r14d
	vmovss dword ptr [rip + vehicle_part_changed_value], xmm0
.L19875d:
	xor ebx, ebx
	cmp eax, 462
	mov dword ptr [rip + vehicles_int_2f54b4], r13d
	vmovss dword ptr [r15 + 468], xmm0
	mov dword ptr [r15 + 320], r13d
	mov qword ptr [rbp - 64], r15
	setne bl
.L198782:
	cmp dword ptr [r15 + 104], 0
	jle .L198792
	mov r15, qword ptr [r15 + 32]
	jmp .L1985ce
.L198792:
	xor r15d, r15d
	jmp .L1985ce
.L19879a:
	test r12d, r12d
	je .L1987c0
.L19879f:
	mov rbx, qword ptr [rbp - 72]
	mov rdi, rbx
	call is_valid_pointer
	test eax, eax
	je .L1987bb
	mov rbx, qword ptr [rbx + 1792]
	xor r14d, r14d
	jmp .L1987c5
.L1987bb:
	xor r14d, r14d
	jmp .L1987c3
.L1987c0:
	mov r14b, 1
.L1987c3:
	xor ebx, ebx
.L1987c5:
	mov rdi, rbx
	call is_valid_pointer
	test eax, eax
	je .L198802
	movzx eax, byte ptr [rbx + 5652]
	shr r13d, 14
	mov ecx, r13d
	and ecx, 1
	cmp ecx, eax
	je .L198802
	and r13b, 1
	mov byte ptr [rbx + 5652], r13b
	mov byte ptr [rbx + 5657], 1
	mov dword ptr [rbx + 7312], 3212836864
.L198802:
	test r14b, r14b
	je .L19880f
	and qword ptr [rip + vehicle_part_data], 0
.L19880f:
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size set_vehicle_part_flag, . - set_vehicle_part_flag
.endif

// Saves two floats and forces them to 1, or restores the saved ones.
.ifndef FROM_C_override_value_pair
	.section .text.override_value_pair,"ax",@progbits
	.globl override_value_pair
	.type override_value_pair,@function
override_value_pair:
	vmovss xmm0, dword ptr [rip + int_23fd10]
	xor eax, eax
	lea rcx, [rip + long_2f5490]
.L19882f:
	cmp rax, 2
	je .L198862
	vmovss xmm1, dword ptr [rdi + 4*rax]
	test esi, esi
	je .L19884a
	vmovss dword ptr [rcx + 4*rax + 56], xmm1
	vmovaps xmm1, xmm0
	jmp .L198858
.L19884a:
	vucomiss xmm1, xmm0
	jne .L19885d
	jp .L19885d
	vmovss xmm1, dword ptr [rcx + 4*rax + 56]
.L198858:
	vmovss dword ptr [rdi + 4*rax], xmm1
.L19885d:
	inc rax
	jmp .L19882f
.L198862:
	ret
	.size override_value_pair, . - override_value_pair
.endif

// Returns a checked sub-object of the vehicle's component 45.
.ifndef FROM_C_get_vehicle_damage_component
	.section .text.get_vehicle_damage_component,"ax",@progbits
	.globl get_vehicle_damage_component
	.type get_vehicle_damage_component,@function
get_vehicle_damage_component:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	push 45
	pop rsi
	call get_entity_extension
	mov rdi, rax
	mov rbx, rax
	call is_valid_pointer
	test eax, eax
	je .L198889
	test byte ptr [rbx + 289], 4
	jne .L19888d
.L198889:
	xor ebx, ebx
	jmp .L198894
.L19888d:
	mov rbx, qword ptr [rbx + 216]
.L198894:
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
	.size get_vehicle_damage_component, . - get_vehicle_damage_component
.endif

// Returns one 240 byte entry of an array owned by the object.
.ifndef FROM_C_get_vehicle_array_entry
	.section .text.get_vehicle_array_entry,"ax",@progbits
	.globl get_vehicle_array_entry
	.type get_vehicle_array_entry,@function
get_vehicle_array_entry:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov ebx, esi
	mov r14, rdi
	call is_valid_pointer
	xor r12d, r12d
	test eax, eax
	je .L1988d0
	mov r15, qword ptr [r14 + 8]
	jmp .L1988d3
.L1988d0:
	xor r15d, r15d
.L1988d3:
	mov rdi, r15
	call is_valid_pointer
	test eax, eax
	je .L1988e4
	movzx r12d, word ptr [r14 + 16]
.L1988e4:
	imul ecx, ebx, 240
	xor eax, eax
	cmp ebx, r12d
	movsxd rcx, ecx
	lea rcx, [r15 + rcx + 160]
	cmovl rax, rcx
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size get_vehicle_array_entry, . - get_vehicle_array_entry
.endif

// Unsure: reads a float from vehicle component 1 or returns -1.
.ifndef FROM_C_get_vehicle_engine_value
	.section .text.get_vehicle_engine_value,"ax",@progbits
	.globl get_vehicle_engine_value
	.type get_vehicle_engine_value,@function
get_vehicle_engine_value:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	push 1
	pop rsi
	call get_entity_extension
	mov rdi, rax
	mov rbx, rax
	call is_valid_pointer
	test eax, eax
	je .L19892e
	vmovss xmm0, dword ptr [rbx + 628]
	jmp .L198936
.L19892e:
	vmovss xmm0, dword ptr [rip + int_23ffc8]
.L198936:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size get_vehicle_engine_value, . - get_vehicle_engine_value
.endif

// Remembers the original of a value the menu overrides and reports when to restore it.
.ifndef FROM_C_track_scaled_value_original
	.section .text.track_scaled_value_original,"ax",@progbits
	.globl track_scaled_value_original
	.type track_scaled_value_original,@function
track_scaled_value_original:
	vmovaps xmm2, xmm0
	vmovss xmm0, dword ptr [rdi + 16]
	vxorps xmm3, xmm3, xmm3
	vucomiss xmm0, xmm3
	jne .L198952
	jnp .L19896b
.L198952:
	vucomiss xmm2, xmm0
	jne .L19895a
	jnp .L19899e
.L19895a:
	and qword ptr [rdi], 0
	and dword ptr [rdi + 16], 0
.L198962:
	vmovss xmm0, dword ptr [rip + int_23ffc8]
	ret
.L19896b:
	vmovss xmm0, dword ptr [rip + int_23ffc8]
	vucomiss xmm2, xmm1
	jne .L19897b
	jnp .L19899d
.L19897b:
	vucomiss xmm2, dword ptr [rip + int_23fd10]
	ja .L19899d
	vucomiss xmm1, dword ptr [rip + int_23fd10]
	jae .L19899d
	vmovss dword ptr [rdi + 12], xmm2
.L198994:
	vmovaps xmm0, xmm1
	vmovss dword ptr [rdi + 16], xmm1
.L19899d:
	ret
.L19899e:
	vucomiss xmm1, dword ptr [rip + int_23fd10]
	jae .L1989b2
	vucomiss xmm1, xmm0
	jne .L198994
	jnp .L198962
	jmp .L198994
.L1989b2:
	and qword ptr [rdi], 0
	and dword ptr [rdi + 16], 0
	vmovss xmm0, dword ptr [rdi + 12]
	ret
	.size track_scaled_value_original, . - track_scaled_value_original
.endif

// Sets a vehicle's crumple scale and logs old and new values.
.ifndef FROM_C_set_vehicle_crumple_scale
	.section .text.set_vehicle_crumple_scale,"ax",@progbits
	.globl set_vehicle_crumple_scale
	.type set_vehicle_crumple_scale,@function
set_vehicle_crumple_scale:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 32
	lea r14, [rbp - 48]
	vmovd dword ptr [rbp - 20], xmm0
	vpxor xmm0, xmm0, xmm0
	vmovss dword ptr [rbp - 24], xmm1
	mov rbx, rdi
	mov rsi, r14
	vmovdqa xmmword ptr [r14], xmm0
	call get_entity_script_handle
	mov rax, qword ptr [r14 + 8]
	or rax, qword ptr [r14]
	je .L198a16
	vmovd xmm0, dword ptr [rbp - 20]
	lea rsi, [rbp - 48]
	vmovd ecx, xmm0
	push 3
	pop rdx
	mov edi, NATIVE_SET_VEHICLE_DEFORMATION_SCALE
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
.L198a16:
	vmovss xmm0, dword ptr [rip + int_240a00]
	mov esi, dword ptr [rbx + 156]
	lea rdi, [rip + aCrumpleCarXSca]
	xor eax, eax
	vmulss xmm1, xmm0, dword ptr [rbp - 24]
	vmulss xmm0, xmm0, dword ptr [rbp - 20]
	vcvttss2si edx, xmm1
	vcvttss2si ecx, xmm0
	call write_log_line
	add rsp, 32
	pop rbx
	pop r14
	pop rbp
	ret
	.size set_vehicle_crumple_scale, . - set_vehicle_crumple_scale
.endif

// Unsure: returns the address of a chosen field in a 192 byte record.
.ifndef FROM_C_get_handling_field_address
	.section .text.get_handling_field_address,"ax",@progbits
	.globl get_handling_field_address
	.type get_handling_field_address,@function
get_handling_field_address:
	mov rax, qword ptr [rip + long_2f5a70]
	mov ecx, GAME_DB45650
	cmp edi, dword ptr [rax + 8]
	jae .L198a67
	imul ecx, edi, 192
	add rcx, qword ptr [rax]
.L198a67:
	mov eax, esi
	lea rdx, [rip + vehicles_data_27e444]
	movzx eax, byte ptr [rax + rdx]
	add rax, rcx
	ret
	.size get_handling_field_address, . - get_handling_field_address
.endif

// Unsure: looks up an entry and returns its value at offset 16.
.ifndef FROM_C_get_looked_up_entry_value
	.section .text.get_looked_up_entry_value,"ax",@progbits
	.globl get_looked_up_entry_value
	.type get_looked_up_entry_value,@function
get_looked_up_entry_value:
	test edi, edi
	je .L198a90
	push rbp
	mov rbp, rsp
	call get_item_data_object
	test rax, rax
	je .L198a93
	mov rax, qword ptr [rax + 16]
	jmp .L198a95
.L198a90:
	xor eax, eax
	ret
.L198a93:
	xor eax, eax
.L198a95:
	pop rbp
	ret
	.size get_looked_up_entry_value, . - get_looked_up_entry_value
.endif

// Sets or clears a flag bit on selected entries of the vehicle model data.
.ifndef FROM_C_set_vehicle_model_flags
	.section .text.set_vehicle_model_flags,"ax",@progbits
	.globl set_vehicle_model_flags
	.type set_vehicle_model_flags,@function
set_vehicle_model_flags:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov edi, dword ptr [rdi + 156]
	mov eax, GAME_CODE_48DB50
	mov ebx, esi
	call rax
	mov rdi, rax
	mov r14, rax
	call is_valid_pointer
	mov ecx, eax
	xor eax, eax
	test ecx, ecx
	je .L198b06
	mov rcx, qword ptr [r14 + 272]
	test rcx, rcx
	je .L198b06
	test ebx, ebx
	setne dl
	add rcx, 232
	xor esi, esi
	shl dl, 3
	push 1
	pop rax
	mov edi, 4600
.L198ae5:
	cmp rsi, 19
	je .L198b06
	bt edi, esi
	jae .L198afd
	mov r8b, byte ptr [rcx]
	and r8b, -9
	or r8b, dl
	mov byte ptr [rcx], r8b
.L198afd:
	inc rsi
	add rcx, 12
	jmp .L198ae5
.L198b06:
	pop rbx
	pop r14
	pop rbp
	ret
	.size set_vehicle_model_flags, . - set_vehicle_model_flags
.endif

// Walks a checked list and returns the entry following the given one, wrapping around.
.ifndef FROM_C_find_next_list_entry
	.section .text.find_next_list_entry,"ax",@progbits
	.globl find_next_list_entry
	.type find_next_list_entry,@function
find_next_list_entry:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	mov r12, rdi
	mov qword ptr [rbp - 56], rdx
	mov qword ptr [rbp - 72], rsi
	test rdi, rdi
	je .L198b3b
	mov r15, qword ptr [r12 + 952]
	mov r14d, dword ptr [r12 + 8]
	jmp .L198b41
.L198b3b:
	xor r15d, r15d
	xor r14d, r14d
.L198b41:
	mov rax, qword ptr [rbp - 56]
	mov rdi, r15
	and dword ptr [rax], 0
	call is_valid_pointer
	mov qword ptr [rbp - 64], 0
	test eax, eax
	je .L198b70
	mov eax, dword ptr [r12 + 948]
	mov ebx, 1024
	cmp eax, ebx
	cmovb ebx, eax
	jmp .L198b72
.L198b70:
	xor ebx, ebx
.L198b72:
	xor r12d, r12d
	mov qword ptr [rbp - 48], 0
.L198b7d:
	test r14d, r14d
	je .L198bf4
	cmp r12, rbx
	jae .L198bf4
	mov r13, qword ptr [r15 + 8*r12]
	mov rdi, r13
	call is_valid_pointer
	test eax, eax
	je .L198bef
	cmp qword ptr [r13 + 72], GAME_A7685F0
	jne .L198bef
	cmp dword ptr [r13 + 92], r14d
	jne .L198bef
	mov rdi, r13
	call get_item_hash
	mov edi, eax
	call find_weapon_index
	test eax, eax
	sets cl
	add eax, -104
	cmp eax, 7
	setb al
	or al, cl
	jne .L198bef
	mov rcx, qword ptr [rbp - 64]
	mov rax, qword ptr [rbp - 56]
	inc ecx
	cmp r13, qword ptr [rbp - 72]
	mov qword ptr [rbp - 64], rcx
	mov dword ptr [rax], ecx
	mov rcx, qword ptr [rbp - 48]
	cmove r13, rcx
	test rcx, rcx
	cmove rcx, r13
	mov qword ptr [rbp - 48], rcx
.L198bef:
	inc r12
	jmp .L198b7d
.L198bf4:
	mov rax, qword ptr [rbp - 48]
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size find_next_list_entry, . - find_next_list_entry
.endif

// Returns the data of the wheel with a given index if intact.
.ifndef FROM_C_get_vehicle_wheel_data
	.section .text.get_vehicle_wheel_data,"ax",@progbits
	.globl get_vehicle_wheel_data
	.type get_vehicle_wheel_data,@function
get_vehicle_wheel_data:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov r14d, esi
	push 15
	pop rsi
	call get_entity_extension
	mov rdi, rax
	mov r12, rax
	call is_valid_pointer
	xor ebx, ebx
	test eax, eax
	je .L19e523
	lea rdi, [r12 + 48]
	call read_pointer_safely
	test rax, rax
	je .L19e523
	mov r15, rax
	mov eax, dword ptr [r12 + 36]
	jmp .L19e528
.L19e523:
	xor r15d, r15d
	xor eax, eax
.L19e528:
	xor ecx, ecx
.L19e52a:
	cmp ecx, eax
	jge .L19e567
	cmp ecx, 11
	ja .L19e567
	cmp dword ptr [r15 + 96], r14d
	je .L19e544
	inc ecx
	add r15, 192
	jmp .L19e52a
.L19e544:
	lea rdi, [r15 + 8]
	call read_pointer_safely
	test rax, rax
	je .L19e565
	test byte ptr [r15 + 90], 4
	jne .L19e565
	xor ebx, ebx
	test byte ptr [rax + 24], 1
	cmove rbx, r15
	jmp .L19e567
.L19e565:
	xor ebx, ebx
.L19e567:
	mov rax, rbx
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size get_vehicle_wheel_data, . - get_vehicle_wheel_data
.endif

// Converts a wheel's health into a 0-200 byte or 255 if absent.
.ifndef FROM_C_get_wheel_health_byte
	.section .text.get_wheel_health_byte,"ax",@progbits
	.globl get_wheel_health_byte
	.type get_wheel_health_byte,@function
get_wheel_health_byte:
	test rdi, rdi
	je .L19e5d2
	push rbp
	mov rbp, rsp
	add rdi, 8
	call read_pointer_safely
	vmovss xmm0, dword ptr [rax + 8]
	vxorps xmm2, xmm2, xmm2
	vmovss xmm3, dword ptr [rip + int_240554]
	vsubss xmm1, xmm0, xmm0
	vcmpeqss xmm1, xmm1, xmm2
	vandps xmm0, xmm1, xmm0
	vmovss xmm1, dword ptr [rip + int_23fd10]
	vminss xmm1, xmm1, xmm0
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x71,0xa9,0x1d,0x80,0x1b,0x0a,0x00
.else
	.byte 0xc4,0xe2,0x71,0xa9,0x1d,0xc5,0x1b,0x0a,0x00
.endif
	vbroadcastss xmm1, dword ptr [rip + int_240138]
	vcmpltss xmm0, xmm0, xmm2
	vblendvps xmm0, xmm3, xmm1, xmm0
	vcvttss2si eax, xmm0
	pop rbp
	ret
.L19e5d2:
	mov al, -1
	ret
	.size get_wheel_health_byte, . - get_wheel_health_byte
.endif

// Follows checked pointers to the model of an indexed vehicle part.
.ifndef FROM_C_get_vehicle_part_model
	.section .text.get_vehicle_part_model,"ax",@progbits
	.globl get_vehicle_part_model
	.type get_vehicle_part_model,@function
get_vehicle_part_model:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov rbx, rcx
	mov r14, rdx
	mov r15d, esi
	push 69
	pop rsi
	call get_entity_component_data
	test rax, rax
	je .L1a386e
	cmp byte ptr [rax + 146], 0
	je .L1a386e
	cmp r15d, dword ptr [rax + 28]
	jae .L1a386e
	add rax, 32
	mov rdi, rax
	call read_pointer_safely
	test rax, rax
	je .L1a386e
	shl r15d, 3
	movsxd rcx, r15d
	add rax, rcx
	mov rdi, rax
	call read_pointer_safely
	test rax, rax
	je .L1a386e
	mov rdi, rax
	call read_pointer_safely
	test rax, rax
	je .L1a386e
	cmp byte ptr [rax + 333], 3
	mov r15, rax
	jne .L1a38bb
	lea rdi, [r15 + 352]
	call read_pointer_safely
	test rax, rax
	je .L1a38bb
	mov rdi, r15
	mov r13, rax
	add rdi, 408
	call read_pointer_safely
	add r13, 384
	mov r12, rax
	mov rdi, r13
	call read_pointer_safely
	jmp .L1a3876
.L1a386e:
	xor r12d, r12d
	xor r15d, r15d
.L1a3874:
	xor eax, eax
.L1a3876:
	mov qword ptr [r14], rax
	test r12, r12
	je .L1a3897
	test rax, rax
	je .L1a3897
	movzx eax, word ptr [r12 + 52]
	cmp ax, 9
	jl .L1a389f
	mov dword ptr [rbx], 8
	jmp .L1a38a9
.L1a3897:
	and dword ptr [rbx], 0
.L1a389a:
	xor r15d, r15d
	jmp .L1a38a9
.L1a389f:
	movsx ecx, ax
	mov dword ptr [rbx], ecx
	test ax, ax
	jle .L1a389a
.L1a38a9:
	mov rax, r15
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L1a38bb:
	xor r12d, r12d
	jmp .L1a3874
	.size get_vehicle_part_model, . - get_vehicle_part_model
.endif

// Reads the address and size of the vehicle's deformation data.
.ifndef FROM_C_get_vehicle_deformation_layout
	.section .text.get_vehicle_deformation_layout,"ax",@progbits
	.globl get_vehicle_deformation_layout
	.type get_vehicle_deformation_layout,@function
get_vehicle_deformation_layout:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	lea r14, [rbp - 80]
	mov rbx, rdi
	mov rdi, r14
	call read_item_component_info
	mov rdi, qword ptr [r14]
	test rdi, rdi
	je .L1a3936
	add rdi, 352
	call read_pointer_safely
	test rax, rax
	je .L1a3936
	mov rdi, rax
	mov r14, rax
	add rdi, 256
	call read_pointer_safely
	test rax, rax
	je .L1a393e
	add rax, 400
	mov rdi, rax
	call read_pointer_safely
	test rax, rax
	je .L1a393e
	mov r13d, dword ptr [rax + 468]
	mov r12d, dword ptr [rax + 472]
	mov rdi, rax
	jmp .L1a3946
.L1a3936:
	xor r13d, r13d
	xor r14d, r14d
	jmp .L1a3941
.L1a393e:
	xor r13d, r13d
.L1a3941:
	xor edi, edi
	xor r12d, r12d
.L1a3946:
	lea eax, [r13 - 4097]
	cmp eax, 4294963200
	setb al
	cmp r12d, 4097
	setae cl
	or cl, al
	jne .L1a398e
	call read_pointer_safely
	test rax, rax
	je .L1a398e
	lea rdi, [r14 + 456]
	mov r15, rax
	mov qword ptr [rbp - 48], rdi
	call read_pointer_safely
	test rax, rax
	je .L1a398e
	cmp dword ptr [r14 + 452], r13d
	jae .L1a39ad
.L1a398e:
	and qword ptr [rbx + 16], 0
	vxorps xmm0, xmm0, xmm0
	vmovups xmmword ptr [rbx], xmm0
.L1a399b:
	mov rax, rbx
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L1a39ad:
	imul eax, r12d, 96
	mov rdi, qword ptr [rbp - 48]
	add r15, rax
	mov eax, r13d
	lea rax, [r15 + 4*rax + 48]
	mov qword ptr [rbx], rax
	call read_pointer_safely
	mov ecx, 512
	mov qword ptr [rbx + 8], rax
	cmp r13d, ecx
	cmovb ecx, r13d
	mov dword ptr [rbx + 16], ecx
	and dword ptr [rbx + 20], 0
	jmp .L1a399b
	.size get_vehicle_deformation_layout, . - get_vehicle_deformation_layout
.endif

// Checks the vehicle has deformation data.
.ifndef FROM_C_has_deformation_data
	.section .text.has_deformation_data,"ax",@progbits
	.globl has_deformation_data
	.type has_deformation_data,@function
has_deformation_data:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	push 97
	pop rsi
	call get_entity_component_data
	xor ebx, ebx
	test rax, rax
	je .L1a3ee2
	add rax, 24
	mov rdi, rax
	call read_pointer_safely
	test rax, rax
	je .L1a3ee2
	add rax, 352
	mov rdi, rax
	call read_pointer_safely
	mov r14, rax
	jmp .L1a3ee5
.L1a3ee2:
	xor r14d, r14d
.L1a3ee5:
	push 1
	pop rdi
	call lock_fragment_manager
	test r14, r14
	je .L1a3f12
	add r14, 280
	mov rdi, r14
	call read_pointer_safely
	test rax, rax
	je .L1a3f12
	xor ebx, ebx
	cmp dword ptr [rax + 244], 0
	setne bl
.L1a3f12:
	xor edi, edi
	call lock_fragment_manager
	mov eax, ebx
	pop rbx
	pop r14
	pop rbp
	ret
	.size has_deformation_data, . - has_deformation_data
.endif

// Collects pointers and count of the vehicle's deformable vertex data.
.ifndef FROM_C_get_vehicle_deformation_vertices
	.section .text.get_vehicle_deformation_vertices,"ax",@progbits
	.globl get_vehicle_deformation_vertices
	.type get_vehicle_deformation_vertices,@function
get_vehicle_deformation_vertices:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 56
	mov rbx, rsi
	push 97
	pop rsi
	call get_entity_component_data
	vxorps xmm0, xmm0, xmm0
	xor r14d, r14d
	vmovups ymmword ptr [rbx], ymm0
	vmovups ymmword ptr [rbx + 24], ymm0
	test rax, rax
	je .L1a4340
	add rax, 24
	mov rdi, rax
	vzeroupper
	call read_pointer_safely
	test rax, rax
	je .L1a4340
	lea rdi, [rax + 352]
	mov r12, rax
	call read_pointer_safely
	add r12, 408
	mov r15, rax
	mov rdi, r12
	call read_pointer_safely
	test rax, rax
	je .L1a4156
	add rax, 160
	mov rdi, rax
	call read_pointer_safely
	mov r12, rax
	jmp .L1a4159
.L1a4156:
	xor r12d, r12d
.L1a4159:
	xor r14d, r14d
	test r15, r15
	je .L1a41a9
	add r15, 280
	mov rdi, r15
	call read_pointer_safely
	test rax, rax
	je .L1a41a9
	cmp qword ptr [rax], GAME_A79D8A8
	mov r15, rax
	jne .L1a41a9
	cmp word ptr [r15 + 144], -1
	je .L1a41a9
	mov rdi, r15
	add rdi, 112
	call read_pointer_safely
	mov r13, rax
	mov dword ptr [rbp - 44], 0
	test rax, rax
	je .L1a41b1
	jmp .L1a41bd
.L1a41a9:
	mov al, 1
	xor r15d, r15d
	mov dword ptr [rbp - 44], eax
.L1a41b1:
	mov r13, r12
	test r12, r12
	je .L1a4340
.L1a41bd:
	lea rdi, [r13 + 48]
	call read_pointer_safely
	xor r14d, r14d
	mov qword ptr [rbx], rax
	test rax, rax
	je .L1a4340
	lea rdi, [r13 + 64]
	call read_pointer_safely
	mov qword ptr [rbx + 8], rax
	test rax, rax
	je .L1a4340
	movzx r12d, word ptr [r13 + 56]
	cmp byte ptr [rbp - 44], 0
	mov qword ptr [rbp - 64], 0
	mov dword ptr [rbx + 40], r12d
	movzx eax, word ptr [r13 + 72]
	mov dword ptr [rbx + 44], eax
	mov dword ptr [rbp - 68], eax
	jne .L1a425b
	cmp dword ptr [r15 + 316], eax
	jne .L1a425b
	lea r14, [r15 + 320]
	mov rdi, r14
	call read_pointer_safely
	test rax, rax
	je .L1a425b
	mov rdi, r14
	mov qword ptr [rbx + 24], r15
	call read_pointer_safely
	mov qword ptr [rbx + 16], rax
	cmp dword ptr [r15 + 300], r12d
	jne .L1a4355
	add r15, 304
	mov rdi, r15
	call read_pointer_safely
	jmp .L1a4357
.L1a425b:
	mov qword ptr [rbp - 56], 0
.L1a4263:
	mov eax, r12d
	xor r12d, r12d
	xor r13d, r13d
	xor r14d, r14d
	mov dword ptr [rbp - 44], 0
	mov qword ptr [rbp - 88], rax
.L1a427a:
	cmp qword ptr [rbp - 88], r13
	je .L1a431a
	mov rdi, rbx
	mov esi, r13d
	lea rdx, [rbp - 76]
	lea rcx, [rbp - 72]
	call get_deform_part_info
	test eax, eax
	je .L1a42f8
	xor r15d, r15d
	mov eax, 0
	test r13, r13
	je .L1a42cc
	cmp qword ptr [rbp - 56], 0
	je .L1a42cc
	mov rax, qword ptr [rbp - 56]
	mov al, byte ptr [rax + r13]
	and al, 7
	lea ecx, [rax - 2]
	cmp cl, 2
	ja .L1a4300
	mov rdi, rbx
	mov esi, r13d
	call get_deform_part_mask
.L1a42cc:
	mov ecx, dword ptr [rbp - 44]
	or ecx, eax
	mov dword ptr [rbp - 44], ecx
	mov dword ptr [rbx + 48], ecx
.L1a42d7:
	or r12d, r15d
	mov dword ptr [rbx + 52], r12d
	mov eax, dword ptr [rbp - 72]
	mov ecx, dword ptr [rbp - 76]
	add ecx, eax
	cmp ecx, dword ptr [rbp - 68]
	ja .L1a433d
	mov rcx, qword ptr [rbp - 64]
	inc r14d
	add ecx, eax
	mov qword ptr [rbp - 64], rcx
.L1a42f8:
	inc r13
	jmp .L1a427a
.L1a4300:
	mov ecx, dword ptr [rbp - 44]
	mov dword ptr [rbx + 48], ecx
	cmp al, 5
	jne .L1a42d7
	mov rdi, rbx
	mov esi, r13d
	call get_deform_part_mask
	mov r15d, eax
	jmp .L1a42d7
.L1a431a:
	mov rcx, qword ptr [rbp - 64]
	xor eax, eax
	cmp r14d, 257
	mov r14d, 0
	cmovb r14d, ecx
	cmp ecx, 1537
	cmovae r14d, eax
	jmp .L1a4340
.L1a433d:
	xor r14d, r14d
.L1a4340:
	mov eax, r14d
	add rsp, 56
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
.L1a4355:
	xor eax, eax
.L1a4357:
	mov qword ptr [rbp - 56], rax
	mov qword ptr [rbx + 32], rax
	jmp .L1a4263
	.size get_vehicle_deformation_vertices, . - get_vehicle_deformation_vertices
.endif

// Reads two counts and a flag from a 22 byte part entry.
.ifndef FROM_C_get_deform_part_info
	.section .text.get_deform_part_info,"ax",@progbits
	.globl get_deform_part_info
	.type get_deform_part_info,@function
get_deform_part_info:
	mov rax, qword ptr [rdi]
	imul esi, esi, 22
	movzx edi, word ptr [rax + rsi + 4]
	mov dword ptr [rcx], edi
	movzx ecx, word ptr [rax + rsi + 6]
	mov dword ptr [rdx], ecx
	movzx eax, word ptr [rax + rsi]
	and eax, 4
	ret
	.size get_deform_part_info, . - get_deform_part_info
.endif

// Returns the bit mask for a part's type.
.ifndef FROM_C_get_deform_part_mask
	.section .text.get_deform_part_mask,"ax",@progbits
	.globl get_deform_part_mask
	.type get_deform_part_mask,@function
get_deform_part_mask:
	mov rax, qword ptr [rdi]
	imul ecx, esi, 22
	mov al, byte ptr [rax + rcx + 16]
	and al, 15
	push 1
	pop rcx
	shlx eax, ecx, eax
	ret
	.size get_deform_part_mask, . - get_deform_part_mask
.endif

// Returns bit 4 of a vehicle component.
.ifndef FROM_C_is_vehicle_component_bit_set
	.section .text.is_vehicle_component_bit_set,"ax",@progbits
	.globl is_vehicle_component_bit_set
	.type is_vehicle_component_bit_set,@function
is_vehicle_component_bit_set:
	push rbp
	mov rbp, rsp
	push 79
	pop rsi
	call get_entity_component_data
	test rax, rax
	je .L1a443b
	movzx eax, byte ptr [rax + 16]
	mov ecx, 260
	bextr eax, eax, ecx
	jmp .L1a443d
.L1a443b:
	xor eax, eax
.L1a443d:
	pop rbp
	ret
	.size is_vehicle_component_bit_set, . - is_vehicle_component_bit_set
.endif

// Unsure: calls a game function on a vehicle part and releases the lock.
.ifndef FROM_C_break_vehicle_part_locked
	.section .text.break_vehicle_part_locked,"ax",@progbits
	.globl break_vehicle_part_locked
	.type break_vehicle_part_locked,@function
break_vehicle_part_locked:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov r14, rdi
	mov eax, GAME_CODE_401050
	mov edi, GAME_EAB6F10
	mov ebx, esi
	call rax
	mov eax, GAME_CODE_3E0BC10
	mov rdi, r14
	mov esi, ebx
	call rax
	mov eax, GAME_CODE_401000
	mov edi, GAME_EAB6F10
	pop rbx
	pop r14
	pop rbp
	jmp rax
	.size break_vehicle_part_locked, . - break_vehicle_part_locked
.endif

// Unsure: calls a game function for one part id and releases the lock.
.ifndef FROM_C_fix_vehicle_part_locked
	.section .text.fix_vehicle_part_locked,"ax",@progbits
	.globl fix_vehicle_part_locked
	.type fix_vehicle_part_locked,@function
fix_vehicle_part_locked:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 16
	mov rbx, rdi
	lea r14, [rbp - 24]
	mov eax, GAME_CODE_401050
	mov edi, GAME_EAB6F10
	mov qword ptr [r14], rsi
	call rax
	push 1
	pop rcx
	mov eax, GAME_CODE_85150E0
	mov edi, ecx
	mov rsi, r14
	mov rdx, rbx
	xor r8d, r8d
	xor r9d, r9d
	call rax
	mov eax, GAME_CODE_401000
	mov edi, GAME_EAB6F10
	call rax
	add rsp, 16
	pop rbx
	pop r14
	pop rbp
	ret
	.size fix_vehicle_part_locked, . - fix_vehicle_part_locked
.endif

// Returns the one based seat of a ped in a vehicle, or 0.
.ifndef FROM_C_get_occupant_seat_number
	.section .text.get_occupant_seat_number,"ax",@progbits
	.globl get_occupant_seat_number
	.type get_occupant_seat_number,@function
get_occupant_seat_number:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov r15d, edx
	mov rbx, rsi
	call get_entity_from_handle
	mov rdi, rbx
	mov r12, rax
	call get_entity_from_handle
	mov rbx, rax
	test r12, r12
	setne al
	test rbx, rbx
	setne cl
	xor r14d, r14d
	and cl, al
	cmp cl, 1
	jne .L1be186
	cmp byte ptr [rbx + 48], 2
	jne .L1be186
	mov r13d, dword ptr [r12 + 156]
	mov eax, 131071
	and r13d, eax
	cmp r13d, eax
	je .L1be186
	test r15d, r15d
	je .L1be198
	mov rdi, rbx
	call get_vehicle_seat_count
	mov r15d, eax
	add eax, -17
	cmp eax, -16
	jae .L1be19c
.L1be186:
	mov eax, r14d
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L1be198:
	push 1
	pop r15
.L1be19c:
	xor r14d, r14d
	mov r12d, r14d
.L1be1a2:
	cmp r15d, r12d
	je .L1be186
	mov rdi, rbx
	mov esi, r12d
	call get_vehicle_seat_occupant
	cmp eax, r13d
	je .L1be1bc
	inc r12d
	jmp .L1be1a2
.L1be1bc:
	test r14d, r14d
	jne .L1be1c9
	inc r12d
	mov r14d, r12d
	jmp .L1be1a2
.L1be1c9:
	xor r14d, r14d
	jmp .L1be186
	.size get_occupant_seat_number, . - get_occupant_seat_number
.endif

// Returns the vehicle's embedded sub object if it matches.
.ifndef FROM_C_get_vehicle_model_instance
	.section .text.get_vehicle_model_instance,"ax",@progbits
	.globl get_vehicle_model_instance
	.type get_vehicle_model_instance,@function
get_vehicle_model_instance:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	test rdi, rdi
	je .L1be7e4
	cmp byte ptr [rdi + 48], 2
	jne .L1be7e4
	mov rbx, qword ptr [rdi + 56]
	jmp .L1be7e6
.L1be7e4:
	xor ebx, ebx
.L1be7e6:
	mov rdi, rbx
	call is_valid_pointer
	test eax, eax
	je .L1be7f8
	mov rcx, qword ptr [rbx + 8]
	jmp .L1be7fa
.L1be7f8:
	xor ecx, ecx
.L1be7fa:
	add rbx, 464
	xor eax, eax
	cmp rcx, rbx
	cmove rax, rcx
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size get_vehicle_model_instance, . - get_vehicle_model_instance
.endif

// Returns 0 if an extra is absent, else 1 or 2 for off or on.
.ifndef FROM_C_get_vehicle_extra_state
	.section .text.get_vehicle_extra_state,"ax",@progbits
	.globl get_vehicle_extra_state
	.type get_vehicle_extra_state,@function
get_vehicle_extra_state:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov r14, rdi
	mov ebx, esi
	xor r15d, r15d
	push 3
	pop rdx
	mov edi, NATIVE_DECOR_EXIST_ON
	mov rsi, r14
	mov rcx, rbx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	test al, 1
	je .L1bf218
	push 3
	pop rdx
	mov edi, NATIVE_DECOR_GET_BOOL
	mov rsi, r14
	mov rcx, rbx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	mov r15, rax
	and r15d, 1
	inc r15d
.L1bf218:
	mov eax, r15d
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size get_vehicle_extra_state, . - get_vehicle_extra_state
.endif

// Restores the player's handling settings after leaving a loaded car.
.ifndef FROM_C_restore_player_handling_after_car
	.section .text.restore_player_handling_after_car,"ax",@progbits
	.globl restore_player_handling_after_car
	.type restore_player_handling_after_car,@function
restore_player_handling_after_car:
	push rbp
	mov rbp, rsp
	sub rsp, 48
	lea rdi, [rbp - 48]
	call read_handling_settings
	push 1
	pop rax
	xor ecx, ecx
	lea rdx, [rip + player_handling_vehicle]
	xor esi, esi
.L1bf51d:
	cmp rsi, 9
	je .L1bf536
	mov edi, dword ptr [rbp + 4*rsi - 48]
	cmp edi, dword ptr [rdx + 4*rsi + 132]
	cmovne eax, ecx
	inc rsi
	jmp .L1bf51d
.L1bf536:
	cmp dword ptr [rip + player_handling_apply_state], 3
	jne .L1bf566
	cmp dword ptr [rip + is_player_handling_changed], 0
	je .L1bf566
	test eax, eax
	je .L1bf566
	lea rdi, [rip + vehicles_data_2ffeb8]
	call write_handling_settings
	lea rdi, [rip + aGarageLeftTheL]
	xor eax, eax
	call write_log_line
.L1bf566:
	and dword ptr [rip + player_handling_apply_state], 0
	add rsp, 48
	pop rbp
	ret
	.size restore_player_handling_after_car, . - restore_player_handling_after_car
.endif

// Copies the nine current handling values out.
.ifndef FROM_C_read_handling_settings
	.section .text.read_handling_settings,"ax",@progbits
	.globl read_handling_settings
	.type read_handling_settings,@function
read_handling_settings:
	xor eax, eax
	lea rcx, [rip + vehicle_handling_slider_values]
.L1bfbad:
	cmp rax, 32
	je .L1bfbbf
	mov edx, dword ptr [rax + rcx]
	mov dword ptr [rdi + rax], edx
	add rax, 4
	jmp .L1bfbad
.L1bfbbf:
	mov eax, dword ptr [rip + handling_loaded_model]
	mov dword ptr [rdi + 32], eax
	ret
	.size read_handling_settings, . - read_handling_settings
.endif

// Copies nine handling values back and redraws.
.ifndef FROM_C_write_handling_settings
	.section .text.write_handling_settings,"ax",@progbits
	.globl write_handling_settings
	.type write_handling_settings,@function
write_handling_settings:
	xor eax, eax
	lea rcx, [rip + vehicle_handling_slider_values]
.L1bfbd2:
	cmp rax, 32
	je .L1bfbe4
	mov edx, dword ptr [rdi + rax]
	mov dword ptr [rax + rcx], edx
	add rax, 4
	jmp .L1bfbd2
.L1bfbe4:
	mov eax, dword ptr [rdi + 32]
	mov dword ptr [rip + handling_loaded_model], eax
	inc dword ptr [rip + game_native_call_count]
	ret
	.size write_handling_settings, . - write_handling_settings
.endif
