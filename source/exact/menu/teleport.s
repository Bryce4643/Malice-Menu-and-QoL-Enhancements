// The exact code of menu/teleport.c, function by function. Assembled, it is byte for byte what the original has.
	.include "menu/names.inc"
	.intel_syntax noprefix

// Sends and receives the helper requests for saved location XML files.
.ifndef FROM_C_handle_teleport_xml_request
	.section .text.handle_teleport_xml_request,"ax",@progbits
	.globl handle_teleport_xml_request
	.type handle_teleport_xml_request,@function
handle_teleport_xml_request:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	call get_loader_file_channel
	mov ebx, dword ptr [rip + teleport_file_request]
	test ebx, ebx
	je .L67986
	mov r14, rax
	test rax, rax
	je .L677f3
	mov rcx, qword ptr [rip + teleport_file_data]
	test rcx, rcx
	jne .L6775f
	push 16
	pop rsi
	mov eax, GAME_CODE_9D0100
	mov edi, 16096
	call rax
	mov rcx, rax
	mov qword ptr [rip + teleport_file_data], rax
	test rax, rax
	je .L67896
.L6775f:
	cmp dword ptr [rip + teleport_int_2ebaf0], 0
	je .L6781d
	lea rdi, [rip + teleport_data_2ebae8]
	lea rdx, [rbp - 28]
	lea rcx, [rbp - 32]
	mov rsi, r14
	call poll_loader_file_reply
	test eax, eax
	je .L67986
	and dword ptr [rip + teleport_int_2ebaf0], 0
	cmp eax, -1
	je .L67986
	test eax, eax
	js .L678a2
	mov r14d, dword ptr [rbp - 28]
	mov r15, qword ptr [rip + teleport_file_data]
	test r14d, r14d
	je .L678ef
	mov ecx, dword ptr [rip + teleport_entry_count]
	mov r8d, dword ptr [r15 + 8]
	movzx esi, bl
	lea rdi, [rip + aTpxmlOpDResDND]
	mov edx, r14d
	xor eax, eax
	call write_log_line
	cmp r14d, -22
	jne .L678d2
	lea rdi, [rip + aLoaderUpdateNe_1]
	call translate_text
	push -1
	pop rdx
	jmp .L6796d
.L677f3:
	lea rdi, [rip + aNeedsTheLoader]
.L677fa:
	call translate_text
	lea rdi, [rip + teleport_data_2ebb00]
	push -1
	pop rdx
	mov rsi, rax
	call set_spawn_status_text
	and dword ptr [rip + teleport_int_2ebaf0], 0
	jmp .L6797c
.L6781d:
	lea rsi, [rcx + 16]
	movzx r8d, bl
	cmp r8d, 11
	jne .L67834
	lea rax, [rip + long_2e0e1c]
	jmp .L6784b
.L67834:
	shr ebx, 8
	mov edi, 200
	xor edx, edx
	mov eax, ebx
	div edi
	imul rax, rdx, 80
	lea rax, [rcx + rax + 96]
.L6784b:
	vmovups ymm0, ymmword ptr [rax]
	vmovups ymm1, ymmword ptr [rax + 32]
	vmovups ymm2, ymmword ptr [rax + 48]
	mov edx, r8d
	lea rdi, [rip + teleport_data_2ebae8]
	mov r8d, 16096
	xor r9d, r9d
	vmovups ymmword ptr [rsi + 48], ymm2
	vmovups ymmword ptr [rsi + 32], ymm1
	vmovups ymmword ptr [rsi], ymm0
	mov rsi, r14
	mov rcx, qword ptr [rip + teleport_file_data]
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	vzeroupper
	jmp send_loader_file_request
.L67896:
	lea rdi, [rip + aOutOfMemory]
	jmp .L677fa
.L678a2:
	mov rax, qword ptr [rip + teleport_file_data]
	mov dword ptr [rbp - 28], 4294967236
	movzx esi, bl
	lea rdi, [rip + aTpxmlOpDResDND]
	mov ecx, dword ptr [rip + teleport_entry_count]
	mov r8d, dword ptr [rax + 8]
	push -60
	pop r14
	mov edx, r14d
	xor eax, eax
	call write_log_line
.L678d2:
	lea rdi, [rip + aFileError]
	call translate_text
	mov ecx, r14d
	neg ecx
	cmp r14d, -22
	push -1
	pop rdx
	cmovne edx, ecx
	jmp .L6796d
.L678ef:
	mov eax, dword ptr [r15 + 4]
	xor ecx, ecx
	cmp eax, 201
	cmovb ecx, eax
	mov dword ptr [rip + teleport_entry_count], ecx
	mov eax, dword ptr [r15 + 12]
	mov dword ptr [rip + teleport_entry_total], eax
	cmp byte ptr [r15 + 64], 0
	je .L6792d
	cmp dword ptr [rip + int_2e0e14], 0
	jne .L6792d
	lea rax, [r15 + 64]
	vmovups ymm0, ymmword ptr [rax]
	vmovups ymmword ptr [rip + teleport_selected_entry_data], ymm0
.L6792d:
	mov ecx, dword ptr [rip + teleport_entry_count]
	mov r8d, dword ptr [r15 + 8]
	movzx esi, bl
	lea rdi, [rip + aTpxmlOpDResDND]
	xor edx, edx
	xor eax, eax
	vzeroupper
	call write_log_line
	cmp dword ptr [r15 + 8], 0
	lea rax, [rip + aLocations]
	lea rdi, [rip + aLocationsBadFi]
	cmove rdi, rax
	call translate_text
	mov edx, dword ptr [r15 + 12]
.L6796d:
	lea rdi, [rip + teleport_data_2ebb00]
	mov rsi, rax
	call set_spawn_status_text
.L6797c:
	mov dword ptr [rip + teleport_file_request], 0
.L67986:
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size handle_teleport_xml_request, . - handle_teleport_xml_request
.endif

// Moves an entity to coordinates with a heading.
.ifndef FROM_C_set_entity_position
	.section .text.set_entity_position,"ax",@progbits
	.globl set_entity_position
	.type set_entity_position,@function
set_entity_position:
	push rbp
	mov rbp, rsp
	sub rsp, 96
	vxorps xmm4, xmm4, xmm4
	lea rsi, [rbp - 96]
	lea rcx, [rbp - 32]
	vmovups ymmword ptr [rsi + 32], ymm4
	vmovups xmm5, xmmword ptr [rdi]
	vmovups ymmword ptr [rcx], ymm4
	vmovaps xmmword ptr [rsi], xmm5
	vmovss dword ptr [rsi + 16], xmm0
	vmovss dword ptr [rsi + 20], xmm1
	vmovss dword ptr [rsi + 24], xmm2
	and dword ptr [rsi + 28], 0
	vmovss dword ptr [rsi + 32], xmm3
	push 8
	pop rdx
	mov edi, NATIVE_SET_ENTITY_COORDS_AND_HEADING_NO_OFFSET
	vzeroupper
	call call_native_guarded
	add rsp, 96
	pop rbp
	ret
	.size set_entity_position, . - set_entity_position
.endif

// Moves a ped to a spot offset from a vehicle's side.
.ifndef FROM_C_teleport_beside_vehicle
	.section .text.teleport_beside_vehicle,"ax",@progbits
	.globl teleport_beside_vehicle
	.type teleport_beside_vehicle,@function
teleport_beside_vehicle:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 40
	mov rbx, rdi
	mov edi, esi
	call get_ped_by_pool_index
	test rax, rax
	je .Le28f6
	lea r14, [rbp - 64]
	vxorps xmm0, xmm0, xmm0
	mov rdi, rax
	mov rsi, r14
	vmovaps xmmword ptr [r14], xmm0
	call get_entity_script_handle
	vmovss xmm0, dword ptr [rbx + 80]
	vmovss xmm1, dword ptr [rbx + 84]
	lea r15, [rbp - 40]
	mov rdi, rbx
	mov rsi, r15
	vmovss dword ptr [rbp - 32], xmm0
	vmovss dword ptr [rbp - 28], xmm1
	call get_entity_coords_2d
	vmovss xmm0, dword ptr [rip + int_24055c]
	vmovss xmm1, dword ptr [rbp - 28]
	vmovss xmm2, dword ptr [rbp - 32]
	vmovss xmm3, dword ptr [rip + int_2408bc]
	mov rdi, r14
	vfmadd213ss xmm0, xmm1, dword ptr [r15]
	vmovss xmm1, dword ptr [rip + int_2407dc]
	vfmadd213ss xmm1, xmm2, dword ptr [r15 + 4]
	vmovss xmm2, dword ptr [rbx + 120]
	vaddss xmm2, xmm2, dword ptr [rip + int_23fd10]
	call set_entity_position
.Le28f6:
	add rsp, 40
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size teleport_beside_vehicle, . - teleport_beside_vehicle
.endif

// Teleports, using a fixed spot when the target lies in a listed area.
.ifndef FROM_C_teleport_with_area_fix
	.section .text.teleport_with_area_fix,"ax",@progbits
	.globl teleport_with_area_fix
	.type teleport_with_area_fix,@function
teleport_with_area_fix:
	push -1
	pop rax
	push 24
	pop rdx
	mov ecx, dword ptr [rip + switched_map_part_id]
	lea rsi, [rip + teleport_data_271100]
.Lf8552:
	cmp rdx, 360
	je .Lf85ac
	vmovss xmm4, dword ptr [rdx + rsi - 20]
	vucomiss xmm4, xmm0
	ja .Lf85a4
	vucomiss xmm0, dword ptr [rdx + rsi - 12]
	ja .Lf85a4
	vmovss xmm4, dword ptr [rdx + rsi - 16]
	vucomiss xmm4, xmm1
	ja .Lf85a4
	vucomiss xmm1, dword ptr [rdx + rsi - 8]
	ja .Lf85a4
	vmovss xmm4, dword ptr [rdx + rsi - 4]
	vucomiss xmm4, xmm2
	ja .Lf85a4
	vucomiss xmm2, dword ptr [rdx + rsi]
	ja .Lf85a4
	movsx edi, byte ptr [rdx + rsi - 24]
	cmp ecx, edi
	je .Lf85aa
	test eax, eax
	cmovs eax, edi
.Lf85a4:
	add rdx, 28
	jmp .Lf8552
.Lf85aa:
	mov eax, ecx
.Lf85ac:
	test eax, eax
	.byte 0x0f,0x88,0x45,0x00,0x00,0x00
	cmp dword ptr [rip + map_switch_state], 0
	.byte 0x0f,0x85,0x38,0x00,0x00,0x00
	cmp dword ptr [rip + is_map_teleport_pending], 0
	.byte 0x0f,0x85,0x2b,0x00,0x00,0x00
	lea ecx, [rax + 1]
	add eax, 2
	vmovss dword ptr [rip + int_2e23bc], xmm0
	vmovss dword ptr [rip + teleport_int_2e23c0], xmm1
	vmovss dword ptr [rip + teleport_int_2e23c4], xmm2
	mov dword ptr [rip + int_2e23c8], ecx
	mov dword ptr [rip + int_2e23cc], eax
	ret
	.size teleport_with_area_fix, . - teleport_with_area_fix
.endif

// Teleports the player to a point.
.ifndef FROM_C_teleport_player_to_coords
	.section .text.teleport_player_to_coords,"ax",@progbits
	.globl teleport_player_to_coords
	.type teleport_player_to_coords,@function
teleport_player_to_coords:
	vmovaps xmm5, xmm3
	vaddss xmm3, xmm2, dword ptr [rip + int_23fd10]
	vmovaps xmm4, xmm2
	vmovaps xmm6, xmm1
	vmovaps xmm2, xmm5
	vmovaps xmm5, xmm0
	vmovaps xmm7, xmm4
	jmp start_teleport
	.size teleport_player_to_coords, . - teleport_player_to_coords
.endif

// Reads the coordinates of the map waypoint.
.ifndef FROM_C_get_waypoint_position
	.section .text.get_waypoint_position,"ax",@progbits
	.globl get_waypoint_position
	.type get_waypoint_position,@function
get_waypoint_position:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	mov edi, GAME_B392958
	call read_game_global_pointer
	mov rcx, rax
	xor eax, eax
	test rcx, rcx
	je .Lf89b8
	cmp byte ptr [rcx + 330], 0
	jne .Lf89b8
	vmovss xmm0, dword ptr [rcx + 208]
	vmovss dword ptr [rbx], xmm0
	vmovss xmm0, dword ptr [rcx + 212]
	vmovss dword ptr [rbx + 4], xmm0
	push 1
	pop rax
.Lf89b8:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size get_waypoint_position, . - get_waypoint_position
.endif

// Teleports to an X and Y with the height found on arrival.
.ifndef FROM_C_teleport_to_map_point
	.section .text.teleport_to_map_point,"ax",@progbits
	.globl teleport_to_map_point
	.type teleport_to_map_point,@function
teleport_to_map_point:
	push rbp
	mov rbp, rsp
	sub rsp, 48
	lea rdi, [rbp - 48]
	lea rsi, [rbp - 20]
	vmovss dword ptr [rbp - 8], xmm1
	vmovss dword ptr [rbp - 4], xmm0
	call get_player_position
	test eax, eax
	je .Lf8a1a
	vmovss xmm5, dword ptr [rbp - 20]
	vmovss xmm6, dword ptr [rbp - 16]
	vmovss xmm7, dword ptr [rbp - 12]
	vmovss xmm2, dword ptr [rip + int_2408bc]
	vmovss xmm3, dword ptr [rip + int_23fc90]
	vmovss xmm4, dword ptr [rip + int_2403cc]
	vmovss xmm0, dword ptr [rbp - 4]
	vmovss xmm1, dword ptr [rbp - 8]
	call start_teleport
	jmp .Lf8a2e
.Lf8a1a:
	lea rdi, [rip + aNoPlayer]
	call translate_text
	mov rdi, rax
	call show_refusal_message
.Lf8a2e:
	mov dword ptr [rip + teleport_data_2df798], 1
	add rsp, 48
	pop rbp
	ret
	.size teleport_to_map_point, . - teleport_to_map_point
.endif

// Unsure: finds another map marker than the waypoint and returns its position.
.ifndef FROM_C_get_mission_marker_position
	.section .text.get_mission_marker_position,"ax",@progbits
	.globl get_mission_marker_position
	.type get_mission_marker_position,@function
get_mission_marker_position:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov rbx, rdi
	mov edi, GAME_B392958
	call read_game_global_pointer
	mov r15d, dword ptr [GAME_B393110]
	mov r14, rax
	mov edi, r15d
	shr edi, 8
	call get_vehicle_pool_entry
	xor r12d, r12d
	xor ecx, ecx
	test rax, rax
	je .Lf8a84
	cmp dword ptr [rax + 320], r15d
	cmove rcx, rax
.Lf8a84:
	mov edi, GAME_EB69488
	cmp rcx, r14
	mov r13d, 0
	cmovne r13, rcx
	call read_game_global_pointer
	test rax, rax
	je .Lf8aa4
	mov r12d, dword ptr [rax + 12]
.Lf8aa4:
	xor r15d, r15d
.Lf8aa7:
	test r13, r13
	jne .Lf8aeb
	cmp r15d, r12d
	jae .Lf8aeb
	mov edi, r15d
	call get_vehicle_pool_entry
	test rax, rax
	je .Lf8ade
	mov r13d, 0
	cmp rax, r14
	je .Lf8ae6
	cmp dword ptr [rax + 136], 408396114
	je .Lf8ae3
	test byte ptr [rax + 276], 8
	jne .Lf8ae3
.Lf8ade:
	xor r13d, r13d
	jmp .Lf8ae6
.Lf8ae3:
	mov r13, rax
.Lf8ae6:
	inc r15d
	jmp .Lf8aa7
.Lf8aeb:
	test r13, r13
	je .Lf8b10
	vmovss xmm0, dword ptr [r13 + 208]
	vmovss dword ptr [rbx], xmm0
	vmovss xmm0, dword ptr [r13 + 212]
	vmovss dword ptr [rbx + 4], xmm0
	push 1
	pop rax
	jmp .Lf8b12
.Lf8b10:
	xor eax, eax
.Lf8b12:
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size get_mission_marker_position, . - get_mission_marker_position
.endif

// Teleports to a stored location entry.
.ifndef FROM_C_teleport_to_saved_location
	.section .text.teleport_to_saved_location,"ax",@progbits
	.globl teleport_to_saved_location
	.type teleport_to_saved_location,@function
teleport_to_saved_location:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 40
	vmovss xmm7, dword ptr [rdi + 8]
	vmovss xmm0, dword ptr [rdi]
	vmovss xmm1, dword ptr [rdi + 4]
	mov rbx, rdi
	vucomiss xmm7, dword ptr [rip + teleport_int_240414]
	jbe .Lf8b5f
	vaddss xmm3, xmm7, dword ptr [rip + int_2401d4]
	vaddss xmm4, xmm7, dword ptr [rip + int_23fd10]
	vmovaps xmm5, xmm0
	vmovaps xmm6, xmm1
	jmp .Lf8bb6
.Lf8b5f:
	lea rdi, [rbp - 48]
	lea rsi, [rbp - 32]
	vmovss dword ptr [rbp - 20], xmm7
	vmovss dword ptr [rbp - 16], xmm0
	vmovss dword ptr [rbp - 12], xmm1
	call get_player_position
	vmovss xmm6, dword ptr [rbp - 12]
	vmovss xmm5, dword ptr [rbp - 16]
	vmovss xmm7, dword ptr [rbp - 20]
	test eax, eax
	je .Lf8b9d
	vmovss xmm5, dword ptr [rbp - 32]
	vmovss xmm6, dword ptr [rbp - 28]
	vmovss xmm7, dword ptr [rbp - 24]
.Lf8b9d:
	vmovss xmm0, dword ptr [rbx]
	vmovss xmm1, dword ptr [rbx + 4]
	vmovss xmm4, dword ptr [rip + int_2403cc]
	vmovss xmm3, dword ptr [rip + int_23fc90]
.Lf8bb6:
	vmovss xmm2, dword ptr [rbx + 12]
	add rsp, 40
	pop rbx
	pop rbp
	jmp start_teleport
	.size teleport_to_saved_location, . - teleport_to_saved_location
.endif

// Returns an entity handle, replaced by its vehicle when it is in one.
.ifndef FROM_C_get_vehicle_or_self_entity
	.section .text.get_vehicle_or_self_entity,"ax",@progbits
	.globl get_vehicle_or_self_entity
	.type get_vehicle_or_self_entity,@function
get_vehicle_or_self_entity:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 24
	mov rax, qword ptr [rdi]
	mov rbx, rsi
	mov qword ptr [rsi], rax
	mov rax, qword ptr [rdi + 8]
	mov qword ptr [rsi + 8], rax
	lea rsi, [rbp - 32]
	call get_ped_vehicle
	test rax, rax
	je .Lfd14d
	vmovaps xmm0, xmmword ptr [rbp - 32]
	vmovups xmmword ptr [rbx], xmm0
.Lfd14d:
	add rsp, 24
	pop rbx
	pop rbp
	ret
	.size get_vehicle_or_self_entity, . - get_vehicle_or_self_entity
.endif

// Finishes a teleport at the ground position, restoring velocity and heading and logging timing.
.ifndef FROM_C_land_after_teleport
	.section .text.land_after_teleport,"ax",@progbits
	.globl land_after_teleport
	.type land_after_teleport,@function
land_after_teleport:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 96
	vmovss dword ptr [rbp - 44], xmm2
	vmovss dword ptr [rbp - 40], xmm1
	vmovss dword ptr [rbp - 36], xmm0
	mov r9d, dword ptr [rip + data_2df794]
	mov r10d, dword ptr [rip + teleport_probe_state]
	mov r14d, esi
	mov rbx, rdi
	vcvttss2si esi, xmm0
	vcvttss2si edx, xmm1
	vcvttss2si ecx, xmm2
	lea rdi, [rip + aTpLandDDDVehDS]
	xor eax, eax
	mov r11d, dword ptr [rip + menu_frame_counter]
	sub r11d, dword ptr [rip + int_2df7b8]
	mov r12d, dword ptr [rip + int_2df7bc]
	mov r15d, dword ptr [rip + scene_load_handle]
	mov r8d, r14d
	push r12
	push r15
	push r11
	push r10
	call write_log_line
	add rsp, 32
	call stop_held_native_effect
	vmovss xmm0, dword ptr [rbp - 36]
	vmovss xmm1, dword ptr [rbp - 40]
	vmovss xmm2, dword ptr [rbp - 44]
	mov rdi, rbx
	call stop_and_place_entity
	test r14d, r14d
	je .Lfd23e
	vmovups xmm0, xmmword ptr [rbx]
	lea rsi, [rbp - 128]
	lea rcx, [rbp - 80]
	vmovaps xmmword ptr [rsi], xmm0
	vxorps xmm0, xmm0, xmm0
	vmovaps xmmword ptr [rsi + 16], xmm0
	and qword ptr [rsi + 32], 0
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [rcx], ymm0
	push 5
	pop rdx
	mov edi, NATIVE_SET_VEHICLE_ON_GROUND_PROPERLY
	vzeroupper
	call call_native_guarded
	push 1
	pop rsi
	vmovss xmm0, dword ptr [rbp - 36]
	vmovss xmm1, dword ptr [rbp - 40]
	vmovss xmm2, dword ptr [rbp - 44]
	mov rdi, rbx
	call move_entity_with_trailers
	jmp .Lfd26f
.Lfd23e:
	vmovups xmm0, xmmword ptr [rbx]
	lea rsi, [rbp - 128]
	lea rcx, [rbp - 80]
	vmovaps xmmword ptr [rsi], xmm0
	vxorps xmm0, xmm0, xmm0
	vmovaps xmmword ptr [rsi + 16], xmm0
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [rcx], ymm0
	push 4
	pop rdx
	mov edi, NATIVE_CLEAR_PED_TASKS_IMMEDIATELY
	vzeroupper
	call call_native_guarded
.Lfd26f:
	call get_game_timer_value
	vmovss xmm0, dword ptr [rip + teleport_int_240a3c]
	and dword ptr [rip + teleport_state], 0
	mov eax, dword ptr [rip + long_2ca1bc]
	vmovups xmm1, xmmword ptr [rip + teleport_heading_values]
	vmovaps xmmword ptr [rip + block_2df7f0], xmm0
	vxorps xmm0, xmm0, xmm0
	vmovaps xmmword ptr [rip + teleport_preview_entity], xmm0
	vmovss xmm0, dword ptr [rbp - 36]
	vmovss dword ptr [rip + long_2df810], xmm0
	vmovss xmm0, dword ptr [rbp - 40]
	vmovss dword ptr [rip + data_2df814], xmm0
	vmovss xmm0, dword ptr [rbp - 44]
	vmovss dword ptr [rip + int_2df818], xmm0
	vmovsd xmm0, qword ptr [rip + teleport_extra_value]
	vshufps xmm0, xmm1, xmm0, 76
	vmovups xmmword ptr [rip + teleport_data_2df81c], xmm0
	and dword ptr [rip + teleport_int_2df82c], 0
	or eax, dword ptr [rip + int_2df7a4]
	jne .Lfd31e
	push 3
	pop rdx
	push 1
	pop rcx
	mov edi, NATIVE_SET_ENTITY_SHOULD_FREEZE_WAITING_ON_COLLISION
	mov rsi, rbx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	mov rax, qword ptr [rbx]
	mov qword ptr [rip + teleport_preview_entity], rax
	mov rax, qword ptr [rbx + 8]
	mov qword ptr [rip + data_2df808], rax
.Lfd31e:
	add rsp, 96
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size land_after_teleport, . - land_after_teleport
.endif

// Zeroes an entity's velocity and moves it, with its trailers, to a position.
.ifndef FROM_C_stop_and_place_entity
	.section .text.stop_and_place_entity,"ax",@progbits
	.globl stop_and_place_entity
	.type stop_and_place_entity,@function
stop_and_place_entity:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 24
	vmovss xmm3, dword ptr [rip + teleport_heading_values]
	vmovss dword ptr [rbp - 20], xmm2
	vmovss dword ptr [rbp - 16], xmm1
	vmovss dword ptr [rbp - 12], xmm0
	mov rbx, rdi
	call set_entity_position
	lea rcx, [rbp - 32]
	and dword ptr [rcx + 8], 0
	and qword ptr [rcx], 0
	push 4
	pop rdx
	mov edi, NATIVE_SET_ENTITY_VELOCITY
	mov rsi, rbx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_with_position
	vmovss xmm0, dword ptr [rbp - 12]
	vmovss xmm1, dword ptr [rbp - 16]
	vmovss xmm2, dword ptr [rbp - 20]
	mov rdi, rbx
	xor esi, esi
	add rsp, 24
	pop rbx
	pop rbp
	jmp move_entity_with_trailers
	.size stop_and_place_entity, . - stop_and_place_entity
.endif

// Unsure: asks a script function about a position and returns its yes or no.
.ifndef FROM_C_is_position_scene_ready
	.section .text.is_position_scene_ready,"ax",@progbits
	.globl is_position_scene_ready
	.type is_position_scene_ready,@function
is_position_scene_ready:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 56
	lea rsi, [rbp - 32]
	vxorps xmm3, xmm3, xmm3
	lea rbx, [rbp - 64]
	vmovss dword ptr [rsi], xmm0
	vmovss dword ptr [rsi + 4], xmm1
	vmovss dword ptr [rsi + 8], xmm2
	and dword ptr [rsi + 12], 0
	vmovups ymmword ptr [rbx], ymm3
	push 2
	pop rdx
	mov edi, NATIVE_HAS_COLLISION_LOADED_AROUND_POSITION
	mov rcx, rbx
	vzeroupper
	call call_native_guarded
	mov eax, dword ptr [rbx]
	and eax, 1
	add rsp, 56
	pop rbx
	pop rbp
	ret
	.size is_position_scene_ready, . - is_position_scene_ready
.endif

// Probes the ground at a teleport target and lands or starts a scene load.
.ifndef FROM_C_probe_teleport_ground
	.section .text.probe_teleport_ground,"ax",@progbits
	.globl probe_teleport_ground
	.type probe_teleport_ground,@function
probe_teleport_ground:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 168
	vmovsd xmm1, qword ptr [rip + teleport_target_xy]
	cmp edx, 1
	mov ebx, esi
	mov r14, rdi
	setne al
	test esi, esi
	sete cl
	or cl, al
	vmovaps xmmword ptr [rbp - 64], xmm1
	jne .Lfd4f5
	mov rdi, r14
	vmovaps xmmword ptr [rbp - 48], xmm0
	call get_entity_from_handle
	vmovaps xmm0, xmmword ptr [rbp - 48]
	vmovaps xmm1, xmmword ptr [rbp - 64]
	test rax, rax
	je .Lfd445
	cmp byte ptr [rax + 48], 2
	jne .Lfd445
	mov al, byte ptr [rax + 250]
	add al, -9
	cmp al, 2
	jb .Lfd4f5
.Lfd445:
	lea rcx, [rbp - 32]
	lea rax, [rbp - 96]
	vinsertps xmm0, xmm1, xmm0, 40
	lea rsi, [rbp - 192]
	vxorps xmm2, xmm2, xmm2
	lea r15, [rbp - 128]
	vmovaps xmmword ptr [rsi], xmm0
	mov qword ptr [rsi + 16], rax
	mov qword ptr [rsi + 24], rcx
	mov qword ptr [rsi + 32], 1
	mov qword ptr [rsi + 40], 1077936128
	and dword ptr [rcx], 0
	and qword ptr [rsi + 48], 0
	vmovups ymmword ptr [rax], ymm2
	vmovups ymmword ptr [r15], ymm2
	push 7
	pop rdx
	mov edi, NATIVE_GET_CLOSEST_VEHICLE_NODE_WITH_HEADING
	mov rcx, r15
	vzeroupper
	call call_native_guarded
	cmp qword ptr [r15], 0
	je .Lfd4eb
	vmovsd xmm0, qword ptr [rbp - 96]
	vmovsd qword ptr [rip + teleport_target_xy], xmm0
	vmovss xmm0, dword ptr [rbp - 88]
	vaddss xmm0, xmm0, dword ptr [rip + int_2407dc]
	vmovss dword ptr [rip + data_2df7cc], xmm0
	vmovss xmm0, dword ptr [rbp - 32]
	vmulss xmm0, xmm0, dword ptr [rip + int_240a40]
	vmovss dword ptr [rip + teleport_heading_values], xmm0
	and dword ptr [rip + int_2df7a0], 0
	jmp .Lfd5a9
.Lfd4eb:
	vmovaps xmm1, xmmword ptr [rbp - 64]
	vmovaps xmm0, xmmword ptr [rbp - 48]
.Lfd4f5:
	vmovlps qword ptr [rip + teleport_target_xy], xmm1
	vmovss dword ptr [rip + int_2df7e0], xmm0
	vaddss xmm0, xmm0, dword ptr [rip + int_23fd10]
	vxorps xmm2, xmm2, xmm2
	lea r15, [rbp - 192]
	lea rsi, [rbp - 128]
	vmovups ymmword ptr [r15], ymm2
	vmovaps xmmword ptr [rbp - 48], xmm0
	vinsertps xmm0, xmm1, xmm0, 40
	vmovaps xmmword ptr [rsi], xmm0
	push 2
	pop rdx
	mov edi, NATIVE_GET_INTERIOR_AT_COORDS
	mov rcx, r15
	vzeroupper
	call call_native_guarded
	mov rax, qword ptr [r15]
	mov dword ptr [rip + data_2df7b4], eax
	test eax, eax
	je .Lfd591
	cmp dword ptr [rip + int_2df7a8], 0
	jne .Lfd591
	mov eax, eax
	lea rsi, [rbp - 32]
	vxorps xmm0, xmm0, xmm0
	lea rcx, [rbp - 96]
	mov qword ptr [rsi], rax
	vmovups ymmword ptr [rcx], ymm0
	push 1
	pop rdx
	mov edi, NATIVE_PIN_INTERIOR_IN_MEMORY
	vzeroupper
	call call_native_guarded
	mov dword ptr [rip + data_2df794], 1
	and dword ptr [rip + teleport_probe_state], 0
	jmp .Lfd5a9
.Lfd591:
	vmovaps xmm0, xmmword ptr [rbp - 64]
	vmovaps xmm2, xmmword ptr [rbp - 48]
	mov rdi, r14
	mov esi, ebx
	vmovshdup xmm1, xmm0
	call land_after_teleport
.Lfd5a9:
	add rsp, 168
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size probe_teleport_ground, . - probe_teleport_ground
.endif

// Unsure: calls a script function with a position vector.
.ifndef FROM_C_call_position_query_native
	.section .text.call_position_query_native,"ax",@progbits
	.globl call_position_query_native
	.type call_position_query_native,@function
call_position_query_native:
	push rbp
	mov rbp, rsp
	sub rsp, 48
	lea rsi, [rbp - 16]
	vxorps xmm3, xmm3, xmm3
	lea rcx, [rbp - 48]
	vmovss dword ptr [rsi], xmm0
	vmovss dword ptr [rsi + 4], xmm1
	vmovss dword ptr [rsi + 8], xmm2
	and dword ptr [rsi + 12], 0
	vmovups ymmword ptr [rcx], ymm3
	push 2
	pop rdx
	mov edi, NATIVE_REQUEST_ADDITIONAL_COLLISION_AT_COORD
	vzeroupper
	call call_native_guarded
	add rsp, 48
	pop rbp
	ret
	.size call_position_query_native, . - call_position_query_native
.endif

// Moves an entity to coordinates and repositions its recorded trailer chain.
.ifndef FROM_C_move_entity_with_trailers
	.section .text.move_entity_with_trailers,"ax",@progbits
	.globl move_entity_with_trailers
	.type move_entity_with_trailers,@function
move_entity_with_trailers:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 184
	cmp dword ptr [rip + trailer_chain_entities], 0
	vmovss dword ptr [rbp - 68], xmm2
	vmovss dword ptr [rbp - 64], xmm1
	vmovss dword ptr [rbp - 60], xmm0
	je .Lfd826
	mov rax, qword ptr [rdi]
	cmp rax, qword ptr [rip + teleport_long_2e2338]
	jne .Lfd826
	mov rax, qword ptr [rdi + 8]
	cmp rax, qword ptr [rip + teleport_long_2e2340]
	jne .Lfd826
	mov r14d, esi
	mov qword ptr [rbp - 88], rdi
	call get_entity_from_handle
	and dword ptr [rbp - 96], 0
	and qword ptr [rbp - 104], 0
	test rax, rax
	je .Lfd826
	lea rsi, [rbp - 76]
	mov rdi, rax
	call get_horizontal_forward_vector
	test eax, eax
	je .Lfd826
	vmovss xmm0, dword ptr [rbp - 76]
	vbroadcastss xmm1, dword ptr [rip + int_2402b4]
	lea r15, [rip + teleport_data_2e2348]
	lea r12, [rip + teleport_data_2e2388]
	xor ebx, ebx
	vmovss dword ptr [rbp - 44], xmm0
	vmovss xmm0, dword ptr [rbp - 72]
	vmovaps xmmword ptr [rbp - 160], xmm1
	vmovaps xmmword ptr [rbp - 176], xmm0
	vxorps xmm0, xmm0, xmm1
	vmovaps xmmword ptr [rbp - 144], xmm0
.Lfd6be:
	movsxd rax, dword ptr [rip + trailer_chain_entities]
	cmp rbx, rax
	jge .Lfd826
	mov rdi, r15
	call get_entity_from_handle
	test rax, rax
	je .Lfd826
	vmovss xmm0, dword ptr [r12 - 16]
	vmovss xmm3, dword ptr [rbp - 44]
	vmovss xmm1, dword ptr [r12 - 12]
	vmovaps xmm4, xmmword ptr [rbp - 176]
	vmovaps xmm2, xmm0
	vfmadd213ss xmm2, xmm3, dword ptr [rbp - 60]
	vfmadd231ss xmm2, xmm1, dword ptr [rbp - 144]
	vfmadd213ss xmm1, xmm3, dword ptr [rbp - 64]
	vfmadd231ss xmm1, xmm4, xmm0
	vmovss xmm0, dword ptr [rbp - 68]
	vmovss dword ptr [rbp - 56], xmm2
	vmovss xmm2, dword ptr [r12]
	vaddss xmm0, xmm0, dword ptr [r12 - 8]
	vmovss dword ptr [rbp - 48], xmm1
	vmovss xmm1, dword ptr [r12 - 4]
	vmovss dword ptr [rbp - 52], xmm0
	vmulss xmm0, xmm4, xmm2
	vfmsub231ss xmm0, xmm3, xmm1
	vmulss xmm1, xmm4, xmm1
	vxorps xmm0, xmm0, xmmword ptr [rbp - 160]
	vfmadd231ss xmm1, xmm3, xmm2
	call atan2_approx
	vmovaps xmm3, xmm0
	vmovss xmm0, dword ptr [rbp - 56]
	vmovss xmm1, dword ptr [rbp - 48]
	vmovss xmm2, dword ptr [rbp - 52]
	mov rdi, r15
	call set_entity_position
	mov edi, NATIVE_SET_ENTITY_VELOCITY
	mov rsi, r15
	push 4
	pop rdx
	lea rcx, [rbp - 104]
	xor r8d, r8d
	xor r9d, r9d
	call call_native_with_position
	test r14d, r14d
	je .Lfd816
	vmovups xmm0, xmmword ptr [r15]
	test rbx, rbx
	lea r13, [r15 - 16]
	mov edi, NATIVE_SET_VEHICLE_ON_GROUND_PROPERLY
	lea rsi, [rbp - 224]
	cmove r13, qword ptr [rbp - 88]
	vmovaps xmmword ptr [rbp - 224], xmm0
	vxorps xmm0, xmm0, xmm0
	vmovaps xmmword ptr [rbp - 208], xmm0
	and qword ptr [rbp - 192], 0
	push 5
	pop rdx
	call call_native_no_result_buffer
	mov rdi, r13
	lea rsi, [rbp - 128]
	call get_vehicle_trailer
	mov rcx, qword ptr [r15]
	test eax, eax
	je .Lfd7ff
	mov r8, qword ptr [r15 + 8]
	cmp qword ptr [rbp - 128], rcx
	jne .Lfd803
	cmp qword ptr [rbp - 120], r8
	jne .Lfd803
	jmp .Lfd816
.Lfd7ff:
	mov r8, qword ptr [r15 + 8]
.Lfd803:
	mov edi, NATIVE_ATTACH_VEHICLE_TO_TRAILER
	mov rsi, r13
	push 5
	pop rdx
	xor r9d, r9d
	call call_native_int
.Lfd816:
	inc rbx
	add r15, 16
	add r12, 20
	jmp .Lfd6be
.Lfd826:
	add rsp, 184
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size move_entity_with_trailers, . - move_entity_with_trailers
.endif

// Normalizes an entity's forward vector and reports whether it is usable.
.ifndef FROM_C_get_horizontal_forward_vector
	.section .text.get_horizontal_forward_vector,"ax",@progbits
	.globl get_horizontal_forward_vector
	.type get_horizontal_forward_vector,@function
get_horizontal_forward_vector:
	vmovsd xmm0, qword ptr [rdi + 80]
	xor eax, eax
	vmulps xmm1, xmm0, xmm0
	vmovshdup xmm1, xmm1
	vfmadd231ss xmm1, xmm0, xmm0
	vsqrtss xmm1, xmm1, xmm1
	vucomiss xmm1, dword ptr [rip + int_2403c8]
	jbe .Lfd895
	vbroadcastss xmm1, xmm1
	vdivps xmm0, xmm0, xmm1
	vmovlps qword ptr [rsi], xmm0
	push 1
	pop rax
.Lfd895:
	ret
	.size get_horizontal_forward_vector, . - get_horizontal_forward_vector
.endif

// Records a teleport destination and heading, loads the scene and logs it.
.ifndef FROM_C_start_teleport
	.section .text.start_teleport,"ax",@progbits
	.globl start_teleport
	.type start_teleport,@function
start_teleport:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 72
	cmp dword ptr [rip + teleport_state], 0
	vmovss dword ptr [rbp - 40], xmm4
	vmovss dword ptr [rbp - 36], xmm1
	vmovss dword ptr [rbp - 32], xmm0
	jne .Lfd928
	lea rdi, [rbp - 64]
	vmovss dword ptr [rbp - 28], xmm7
	vmovss dword ptr [rbp - 24], xmm3
	vmovss dword ptr [rbp - 20], xmm6
	vmovss dword ptr [rbp - 16], xmm5
	vmovss dword ptr [rbp - 12], xmm2
	call get_player_ped
	vmovss xmm2, dword ptr [rbp - 12]
	vmovss xmm5, dword ptr [rbp - 16]
	vmovss xmm6, dword ptr [rbp - 20]
	vmovss xmm3, dword ptr [rbp - 24]
	vmovss xmm7, dword ptr [rbp - 28]
	test rax, rax
	je .Lfd928
	lea rbx, [rbp - 80]
	lea rdi, [rbp - 64]
	mov rsi, rbx
	call get_vehicle_or_self_entity
	mov rdi, rbx
	call record_trailer_chain
	vmovss xmm2, dword ptr [rbp - 12]
	vmovss xmm5, dword ptr [rbp - 16]
	vmovss xmm6, dword ptr [rbp - 20]
	vmovss xmm3, dword ptr [rbp - 24]
	vmovss xmm7, dword ptr [rbp - 28]
.Lfd928:
	vmovss xmm0, dword ptr [rip + int_2404fc]
	vmovss xmm1, dword ptr [rbp - 32]
	vmovss xmm8, dword ptr [rbp - 36]
	vmovss xmm4, dword ptr [rbp - 40]
	and dword ptr [rip + block_2df7f0], 0
	vcvttss2si ecx, xmm3
	lea rdi, [rip + aTpToDDProbeDHo]
	xor eax, eax
	vmovaps xmmword ptr [rip + teleport_state], xmm0
	and qword ptr [rip + teleport_probe_state], 0
	and dword ptr [rip + int_2df7a0], 0
	and dword ptr [rip + int_2df7a8], 0
	vcvttss2si esi, xmm1
	vcvttss2si edx, xmm8
	vcvttss2si r8d, xmm4
	vmovss dword ptr [rip + teleport_target_xy], xmm1
	vmovss dword ptr [rip + data_2df7c4], xmm8
	vmovss dword ptr [rip + teleport_heading_values], xmm2
	vmovss dword ptr [rip + data_2df7cc], xmm3
	vmovss dword ptr [rip + data_2df7d0], xmm4
	vmovss dword ptr [rip + data_2df7d4], xmm5
	vmovss dword ptr [rip + teleport_extra_value], xmm6
	vmovss dword ptr [rip + data_2df7dc], xmm7
	call write_log_line
	call delete_preview_entity
	vmovss xmm0, dword ptr [rbp - 32]
	vmovss xmm1, dword ptr [rbp - 36]
	vmovss xmm2, dword ptr [rbp - 40]
	call request_scene_load_at
	push 3
	pop rdi
	call play_ui_sound
	add rsp, 72
	pop rbx
	pop rbp
	ret
	.size start_teleport, . - start_teleport
.endif

// Records the trailers attached behind a vehicle with their offsets before teleporting.
.ifndef FROM_C_record_trailer_chain
	.section .text.record_trailer_chain,"ax",@progbits
	.globl record_trailer_chain
	.type record_trailer_chain,@function
record_trailer_chain:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 120
	mov rbx, rdi
	call get_entity_from_handle
	and dword ptr [rip + trailer_chain_entities], 0
	mov r12, rax
	mov rax, qword ptr [rbx]
	mov qword ptr [rip + teleport_long_2e2338], rax
	mov rax, qword ptr [rbx + 8]
	mov qword ptr [rip + teleport_long_2e2340], rax
	test r12, r12
	je .Lfdbfc
	cmp byte ptr [r12 + 48], 2
	jne .Lfdbfc
	lea rsi, [rbp - 56]
	mov rdi, r12
	call get_horizontal_forward_vector
	test eax, eax
	je .Lfdbfc
	mov r14, rbx
	lea rbx, [rbp - 152]
	mov rdi, r12
	mov rsi, rbx
	call get_entity_coords_2d
	vmovsd xmm0, qword ptr [rbx]
	vbroadcastss xmm1, dword ptr [rbp - 56]
	vbroadcastss xmm2, dword ptr [rbp - 52]
	xor r13d, r13d
	mov rdi, r14
	vmovaps xmmword ptr [rbp - 144], xmm0
	vmovaps xmmword ptr [rbp - 128], xmm1
	vbroadcastss xmm1, dword ptr [rip + int_2402b4]
	vmovaps xmmword ptr [rbp - 112], xmm2
	vmovaps xmmword ptr [rbp - 96], xmm1
	mov qword ptr [rbp - 64], r14
.Lfda9b:
	cmp r13d, 2
	jg .Lfdbdd
	movsxd rax, r13d
	lea rbx, [rip + trailer_chain_entities]
	shl rax, 4
	lea rsi, [rax + rbx + 24]
	call get_vehicle_trailer
	mov r13d, dword ptr [rip + trailer_chain_entities]
	test eax, eax
	je .Lfdbd8
	movsxd r14, r13d
	mov rax, r14
	shl rax, 4
	lea rdi, [rax + rbx + 24]
	call get_entity_from_handle
	test rax, rax
	je .Lfdbd1
	mov rdi, rax
	lea rsi, [rbp - 72]
	mov r15, rax
	call get_horizontal_forward_vector
	mov r13d, dword ptr [rip + trailer_chain_entities]
	test eax, eax
	je .Lfdbd8
	mov rcx, qword ptr [rbp - 64]
	movsxd rax, r13d
	shl rax, 4
	lea rdx, [rax + rbx + 24]
	mov rax, qword ptr [rdx]
	cmp rax, qword ptr [rcx]
	jne .Lfdb2d
	mov rax, qword ptr [rdx + 8]
	cmp rax, qword ptr [rcx + 8]
	je .Lfdbd8
.Lfdb2d:
	imul rax, r14, 20
	lea rcx, [rip + trailer_chain_entities]
	mov rdi, r15
	lea rsi, [rbp - 48]
	mov rbx, rdx
	lea r14, [rax + rcx + 72]
	call get_entity_coords_2d
	vmovsd xmm0, qword ptr [rbp - 48]
	vmovaps xmm4, xmmword ptr [rbp - 112]
	vmovaps xmm3, xmmword ptr [rbp - 128]
	vmovsd xmm5, qword ptr [rbp - 72]
	inc r13d
	mov rdi, rbx
	vsubps xmm0, xmm0, xmmword ptr [rbp - 144]
	vmovshdup xmm1, xmm0
	vmovlps qword ptr [rbp - 48], xmm0
	vmulss xmm2, xmm1, xmm4
	vfmadd231ss xmm2, xmm3, xmm0
	vmulss xmm0, xmm4, xmm0
	vfmsub231ss xmm0, xmm3, xmm1
	vxorps xmm1, xmm5, xmmword ptr [rbp - 96]
	vmovss dword ptr [r14], xmm2
	vmovshdup xmm2, xmm5
	vmovss dword ptr [r14 + 4], xmm0
	vmovss xmm0, dword ptr [r15 + 120]
	vsubss xmm0, xmm0, dword ptr [r12 + 120]
	vinsertps xmm1, xmm2, xmm1, 16
	vmulps xmm1, xmm4, xmm1
	vfmadd231ps xmm1, xmm3, xmm5
	vmovss dword ptr [r14 + 8], xmm0
	vmovlps qword ptr [r14 + 12], xmm1
	mov dword ptr [rip + trailer_chain_entities], r13d
	jmp .Lfda9b
.Lfdbd1:
	mov r13d, dword ptr [rip + trailer_chain_entities]
.Lfdbd8:
	test r13d, r13d
	je .Lfdbfc
.Lfdbdd:
	lea rdi, [rip + aTpTrailerChain]
	mov esi, r13d
	xor eax, eax
	add rsp, 120
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp write_log_line
.Lfdbfc:
	add rsp, 120
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size record_trailer_chain, . - record_trailer_chain
.endif

// Starts loading the world around a target position and times it.
.ifndef FROM_C_request_scene_load_at
	.section .text.request_scene_load_at,"ax",@progbits
	.globl request_scene_load_at
	.type request_scene_load_at,@function
request_scene_load_at:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 64
	vxorps xmm3, xmm3, xmm3
	lea rbx, [rbp - 80]
	lea rcx, [rbp - 48]
	vmovaps xmmword ptr [rbx + 16], xmm3
	vmovss dword ptr [rbx], xmm0
	vmovss dword ptr [rbx + 4], xmm1
	vmovss dword ptr [rbx + 8], xmm2
	and dword ptr [rbx + 12], 0
	vxorps xmm3, xmm3, xmm3
	vmovups ymmword ptr [rcx], ymm3
	push 4
	pop r14
	mov edi, NATIVE_SET_FOCUS_POS_AND_VEL
	mov rsi, rbx
	mov edx, r14d
	vzeroupper
	call call_native_guarded
	call stop_held_native_effect
	mov eax, dword ptr [rip + menu_frame_counter]
	mov edi, NATIVE_LOAD_SCENE_START_SPHERE
	mov rsi, rbx
	mov edx, r14d
	mov qword ptr [rbx + 16], 1101004800
	mov qword ptr [rbx + 24], 1
	mov dword ptr [rip + int_2df7b8], eax
	and dword ptr [rip + int_2df7bc], 0
	call call_native_no_result_buffer
	and eax, 1
	mov dword ptr [rip + scene_load_handle], eax
	add rsp, 64
	pop rbx
	pop r14
	pop rbp
	ret
	.size request_scene_load_at, . - request_scene_load_at
.endif

// Unsure: passes a position to the helper that moves there.
.ifndef FROM_C_move_focus_to_point
	.section .text.move_focus_to_point,"ax",@progbits
	.globl move_focus_to_point
	.type move_focus_to_point,@function
move_focus_to_point:
	push rbp
	mov rbp, rsp
	sub rsp, 16
	vmovss xmm0, dword ptr [rdi]
	vmovss xmm2, dword ptr [rdi + 4]
	vmovss xmm1, dword ptr [rdi + 8]
	xor eax, eax
	vmovss dword ptr [rbp - 12], xmm0
	vmovss dword ptr [rbp - 8], xmm2
	vmovss dword ptr [rbp - 4], xmm1
	mov dword ptr [rip + is_spooner_camera_active], eax
	inc dword ptr [rip + game_native_call_count]
	and dword ptr [rip + is_camera_focus_moved], 0
	call finish_pending_load_scene
	vmovss xmm3, dword ptr [rip + int_2408bc]
	vmovss xmm0, dword ptr [rbp - 12]
	vmovss xmm1, dword ptr [rbp - 8]
	vmovss xmm2, dword ptr [rbp - 4]
	add rsp, 16
	pop rbp
	jmp teleport_player_to_coords
	.size move_focus_to_point, . - move_focus_to_point
.endif

// Calls the position jump with the stored free camera coordinates.
.ifndef FROM_C_teleport_to_free_camera
	.section .text.teleport_to_free_camera,"ax",@progbits
	.globl teleport_to_free_camera
	.type teleport_to_free_camera,@function
teleport_to_free_camera:
	lea rdi, [rip + free_camera_position_xy]
	jmp move_focus_to_point
	.size teleport_to_free_camera, . - teleport_to_free_camera
.endif

// Unsure: ends a pending state-5 request and stops the related streaming-style natives.
.ifndef FROM_C_finish_pending_load_scene
	.section .text.finish_pending_load_scene,"ax",@progbits
	.globl finish_pending_load_scene
	.type finish_pending_load_scene,@function
finish_pending_load_scene:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 88
	mov eax, dword ptr [rip + camera_view_mode]
	cmp eax, 5
	jne .L15cc01
	cmp byte ptr [rip + is_sky_camera_updating], 0
	je .L15cc01
	mov ecx, dword ptr [rip + integrity_block_frame]
	and qword ptr [rbp - 64], 0
	xor edx, edx
	xor ebx, ebx
	test ecx, ecx
	mov ecx, 1200
	sete bl
	cmovne rcx, rdx
	mov qword ptr [rbp - 56], rbx
	jmp .L15cc0e
.L15cc01:
	vxorps xmm0, xmm0, xmm0
	xor ebx, ebx
	xor ecx, ecx
	vmovaps xmmword ptr [rbp - 64], xmm0
.L15cc0e:
	vxorps xmm0, xmm0, xmm0
	mov qword ptr [rbp - 48], rcx
	mov qword ptr [rbp - 40], 1
	vmovaps xmmword ptr [rbp - 32], xmm0
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [rbp - 96], ymm0
	test eax, eax
	je .L15ccee
	push 1
	pop rdi
	vzeroupper
	call release_expired_scene_handle
	movsxd rsi, dword ptr [rip + camera_working_data]
	mov edi, NATIVE_DOES_CAM_EXIST
	call call_native_one_argument
	test eax, eax
	je .L15ccc7
	cmp dword ptr [rip + camera_view_setup_step], 10
	jl .L15cc72
	movsxd rsi, dword ptr [rip + camera_working_data]
	mov edi, NATIVE_IS_CAM_RENDERING
	call call_native_one_argument
	test eax, eax
	je .L15cc87
.L15cc72:
	lea rsi, [rbp - 64]
	push 6
	pop rdx
	lea rcx, [rbp - 96]
	mov edi, NATIVE_RENDER_SCRIPT_CAMS
	call call_native_guarded
.L15cc87:
	movsxd rax, dword ptr [rip + camera_working_data]
	mov qword ptr [rbp - 64], rax
	mov qword ptr [rbp - 56], 1
	test bl, bl
	je .L15ccb2
	mov dword ptr [rip + load_scene_started_at], eax
	mov eax, dword ptr [rip + menu_frame_counter]
	mov dword ptr [rip + teleport_int_2edb14], eax
	jmp .L15ccc7
.L15ccb2:
	lea rsi, [rbp - 64]
	push 2
	pop rdx
	lea rcx, [rbp - 96]
	mov edi, NATIVE_DESTROY_CAM
	call call_native_guarded
.L15ccc7:
	mov eax, dword ptr [rip + camera_view_mode]
	and eax, -5
	cmp eax, 1
	jne .L15cce7
	lea rcx, [rbp - 96]
	mov edi, NATIVE_CLEAR_FOCUS
	xor esi, esi
	xor edx, edx
	call call_native_guarded
.L15cce7:
	and dword ptr [rip + camera_view_mode], 0
.L15ccee:
	add rsp, 88
	pop rbx
	pop rbp
	vzeroupper
	ret
	.size finish_pending_load_scene, . - finish_pending_load_scene
.endif

// Unsure: after a delay or when forced, stops the stored native handle and clears it.
.ifndef FROM_C_release_expired_scene_handle
	.section .text.release_expired_scene_handle,"ax",@progbits
	.globl release_expired_scene_handle
	.type release_expired_scene_handle,@function
release_expired_scene_handle:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 48
	movsxd rbx, dword ptr [rip + load_scene_started_at]
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [rbp - 64], ymm0
	mov qword ptr [rbp - 32], rbx
	mov qword ptr [rbp - 24], 1
	test rbx, rbx
	je .L15cd76
	test edi, edi
	jne .L15cd46
	mov r14d, dword ptr [rip + menu_frame_counter]
	sub r14d, dword ptr [rip + teleport_int_2edb14]
	push 42
	pop rdi
	vzeroupper
	call scale_by_frame_rate
	cmp r14d, eax
	jb .L15cd76
.L15cd46:
	mov edi, NATIVE_DOES_CAM_EXIST
	mov rsi, rbx
	vzeroupper
	call call_native_one_argument
	test eax, eax
	je .L15cd6f
	lea rsi, [rbp - 32]
	push 2
	pop rdx
	lea rcx, [rbp - 64]
	mov edi, NATIVE_DESTROY_CAM
	call call_native_guarded
.L15cd6f:
	and dword ptr [rip + load_scene_started_at], 0
.L15cd76:
	add rsp, 48
	pop rbx
	pop r14
	pop rbp
	vzeroupper
	ret
	.size release_expired_scene_handle, . - release_expired_scene_handle
.endif

// Gets the waypoint, a point ahead or the aimed-at point.
.ifndef FROM_C_find_destination_point
	.section .text.find_destination_point,"ax",@progbits
	.globl find_destination_point
	.type find_destination_point,@function
find_destination_point:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 48
	cmp dword ptr [rip + is_destination_from_waypoint], 0
	mov rbx, rcx
	mov r12d, edx
	mov r14, rsi
	mov r15, rdi
	je .L16614c
	mov rdi, rbx
	call get_waypoint_position
	test eax, eax
	je .L166218
.L16614c:
	lea rdi, [rbp - 68]
	lea rsi, [rbp - 56]
	call get_camera_position_rotation
	mov eax, dword ptr [rip + is_destination_from_waypoint]
	test r12d, r12d
	je .L16618e
	test eax, eax
	jne .L16618e
	vmovss xmm0, dword ptr [rbp - 56]
	vmovss xmm1, dword ptr [rip + int_23ff6c]
	vfmadd213ss xmm0, xmm1, dword ptr [r15]
	vmovss dword ptr [rbx], xmm0
	vmovss xmm0, dword ptr [rbp - 52]
	vfmadd213ss xmm0, xmm1, dword ptr [r15 + 4]
	vmovss dword ptr [rbx + 4], xmm0
.L16618e:
	or r12d, dword ptr [rip + is_destination_from_waypoint]
	je .L1661ba
	vmovss xmm0, dword ptr [rbx]
	vmovss xmm1, dword ptr [rbx + 4]
	cmp dword ptr [rip + is_destination_from_waypoint], 0
	je .L166231
	vmovss xmm2, dword ptr [rip + int_23fc90]
	jmp .L16623f
.L1661ba:
	vmovss xmm0, dword ptr [rip + int_2407ec]
	xor eax, eax
.L1661c4:
	cmp rax, 3
	je .L1661e2
	vmovss xmm1, dword ptr [rbp + 4*rax - 56]
	vfmadd213ss xmm1, xmm0, dword ptr [rbp + 4*rax - 68]
	vmovss dword ptr [rbp + 4*rax - 44], xmm1
	inc rax
	jmp .L1661c4
.L1661e2:
	xor r15d, r15d
	lea rdi, [rbp - 68]
	lea rsi, [rbp - 44]
	push 23
	pop rdx
	mov rcx, r14
	mov r8, rbx
	xor r9d, r9d
	call cast_ray
	test eax, eax
	jne .L166267
	lea rdi, [rip + aNothingInSight_0]
	call translate_text
	mov rdi, rax
	call show_refusal_message
	jmp .L16626b
.L166218:
	lea rdi, [rip + aSetAWaypointOn]
	call translate_text
	mov rdi, rax
	call show_refusal_message
	xor r15d, r15d
	jmp .L16626b
.L166231:
	vmovss xmm2, dword ptr [r15 + 8]
	vaddss xmm2, xmm2, dword ptr [rip + int_2400c4]
.L16623f:
	lea rdi, [rbp - 44]
	call get_ground_height_at
	cmp eax, 2
	jne .L166254
	vmovss xmm0, dword ptr [rbp - 44]
	jmp .L166262
.L166254:
	vmovss xmm0, dword ptr [r15 + 8]
	vaddss xmm0, xmm0, dword ptr [rip + int_23ffc8]
.L166262:
	vmovss dword ptr [rbx + 8], xmm0
.L166267:
	push 1
	pop r15
.L16626b:
	mov eax, r15d
	add rsp, 48
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size find_destination_point, . - find_destination_point
.endif

// Formats a saved place name with its source kind in brackets.
.ifndef FROM_C_format_place_label
	.section .text.format_place_label,"ax",@progbits
	.globl format_place_label
	.type format_place_label,@function
format_place_label:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov r15d, dword ptr [rsi + 8]
	mov rbx, rsi
	mov r14, rdi
	test r15b, 3
	je .L1b78f6
.L1b78e8:
	lea rsi, [rbx + 12]
	mov rdi, r14
	call append_string
	jmp .L1b7911
.L1b78f6:
	mov edi, dword ptr [rbx]
	mov esi, dword ptr [rbx + 4]
	call find_animation_table_index
	test eax, eax
	js .L1b78e8
	push 40
	pop rsi
	mov rdi, r14
	mov edx, eax
	call copy_animation_label
.L1b7911:
	mov ecx, dword ptr [rbx + 8]
	and ecx, 3
	cmp ecx, 2
	jne .L1b7927
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
.L1b7927:
	mov ecx, 1028
	lea rsi, [rip + data_264f0c]
	mov rdi, rax
	bextr r14d, r15d, ecx
	call append_string
	mov rbx, rax
	xor eax, eax
	cmp r14d, 7
	lea rcx, [rip + teleport_data_281730]
	cmovb eax, r14d
	movsxd rdi, dword ptr [rcx + 4*rax]
	add rdi, rcx
	call translate_text
	mov rdi, rbx
	mov rsi, rax
	call append_string
	lea rsi, [rip + data_264efd]
	mov rdi, rax
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	jmp append_string
	.size format_place_label, . - format_place_label
.endif

// Returns the squared distance to a stored point.
.ifndef FROM_C_get_distance_squared_from_stored
	.section .text.get_distance_squared_from_stored,"ax",@progbits
	.globl get_distance_squared_from_stored
	.type get_distance_squared_from_stored,@function
get_distance_squared_from_stored:
	vsubss xmm2, xmm0, dword ptr [rip + int_2f3ae4]
	vsubss xmm0, xmm1, dword ptr [rip + int_2f3ae8]
	vmulss xmm0, xmm0, xmm0
	vfmadd231ss xmm0, xmm2, xmm2
	ret
	.size get_distance_squared_from_stored, . - get_distance_squared_from_stored
.endif
