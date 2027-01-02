// The exact code of menu/movement.c, function by function. Assembled, it is byte for byte what the original has.
	.include "menu/names.inc"
	.intel_syntax noprefix

// Runs the dive and slide move with its animation and feet handling.
.ifndef FROM_C_update_dive_move
	.section .text.update_dive_move,"ax",@progbits
	.globl update_dive_move
	.type update_dive_move,@function
update_dive_move:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 232
	vxorps xmm0, xmm0, xmm0
	xor r13d, r13d
	vmovups ymmword ptr [rbp - 256], ymm0
	cmp dword ptr [rip + is_menu_open], 0
	jne .L95933
	mov r13d, dword ptr [rip + pressed_pad_buttons]
.L95933:
	mov r12d, dword ptr [rip + movement_int_2f4270]
	mov ebx, dword ptr [rip + dive_move_mode]
	mov eax, 16384
	cmp ebx, 2
	cmove eax, ebx
	mov dword ptr [rbp - 48], eax
	cmp dword ptr [rip + is_dive_move_enabled], 0
	jne .L95964
	cmp dword ptr [rip + dive_move_mode], 0
	je .L95be9
.L95964:
	cmp dword ptr [rip + integrity_block_frame], 0
	sete r14b
.L9596f:
	mov dword ptr [rip + movement_int_2f4270], r13d
	test r14b, r14b
	jne .L959bf
	cmp dword ptr [rip + dive_state], 0
	jne .L959bf
	vmovsd xmm0, qword ptr [rip + dive_aim_offsets]
	vbroadcastss xmm1, dword ptr [rip + int_240984]
	vmovss xmm2, dword ptr [rip + int_240858]
	vandps xmm0, xmm0, xmm1
	vhaddps xmm0, xmm0, xmm0
	vucomiss xmm2, xmm0
	jbe .L959bf
	and dword ptr [rip + dive_blend_value], 0
	and qword ptr [rip + dive_aim_offsets], 0
	jmp .L970cd
.L959bf:
	lea rdi, [rbp - 80]
	lea rsi, [rbp - 128]
	vzeroupper
	call get_player_position
	test eax, eax
	je .L959e2
	lea rdi, [rbp - 80]
	call get_entity_from_handle
	mov qword ptr [rbp - 88], rax
	jmp .L959ea
.L959e2:
	mov qword ptr [rbp - 88], 0
.L959ea:
	lea r15, [rbp - 256]
	mov edi, NATIVE_GET_FRAME_TIME
	xor esi, esi
	xor edx, edx
	mov rcx, r15
	call call_native_guarded
	vmovss xmm0, dword ptr [r15]
	vxorps xmm1, xmm1, xmm1
	vmovaps xmmword ptr [rbp - 112], xmm1
	test dword ptr [rip + game_blocking_state_flags], 2
	jne .L95a52
	vucomiss xmm0, xmm1
	jbe .L95a35
	vmovss xmm1, dword ptr [rip + int_240764]
	vmovaps xmmword ptr [rbp - 112], xmm0
	vucomiss xmm1, xmm0
	ja .L95a52
.L95a35:
	xor eax, eax
	cmp dword ptr [rip + is_frame_rate_high], 0
	lea rcx, [rip + data_2438b8]
	sete al
	vmovss xmm0, dword ptr [rcx + 4*rax]
	vmovaps xmmword ptr [rbp - 112], xmm0
.L95a52:
	cmp qword ptr [rbp - 88], 0
	je .L95a69
	test dword ptr [rip + game_blocking_state_flags], 4294967293
	je .L95b46
.L95a69:
	xor r15d, r15d
.L95a6c:
	andn eax, r12d, r13d
	xor esi, esi
	cmp qword ptr [rbp - 88], 0
	lea rdi, [rbp - 80]
	mov dword ptr [rbp - 44], eax
	setne sil
	call update_dive_arm_offsets
	mov eax, dword ptr [rip + dive_state]
	mov dword ptr [rbp - 56], r13d
	test eax, eax
	je .L95ab1
	cmp dword ptr [rip + integrity_block_frame], 0
	mov dword ptr [rbp - 160], eax
	je .L95bb6
	push 1
.L95aab:
	pop rdi
	jmp .L95c63
.L95ab1:
	mov eax, 264
	bextr eax, r13d, eax
	test al, r15b
	je .L95bd6
	lea rdi, [rbp - 80]
	call get_vehicle_ped_is_in
	and dword ptr [rip + dive_lean_offset], 0
	vxorps xmm1, xmm1, xmm1
	test eax, eax
	je .L95be1
	mov edi, eax
	mov r12d, eax
	call is_dive_weapon_allowed
	test eax, eax
	je .L95d24
	lea rsi, [rbp - 80]
	push 2
	pop rdx
	mov edi, NATIVE_IS_PED_AIMING
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	test al, 1
	je .L95d24
	lea rsi, [rbp - 80]
	push 2
	pop rdx
	mov edi, NATIVE_IS_PED_RELOADING
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	test al, 1
	jne .L95d24
	vmovaps xmm0, xmmword ptr [rbp - 112]
	vaddss xmm1, xmm0, dword ptr [rip + dive_start_move_speed]
	jmp .L95d28
.L95b46:
	lea rdi, [rbp - 80]
	lea rsi, [rbp - 272]
	call get_ped_vehicle
	xor r15d, r15d
	test rax, rax
	jne .L95a6c
	cmp dword ptr [rip + is_dive_move_active], 0
	jne .L95a6c
	cmp dword ptr [rip + is_scenario_on_ped_active], 0
	jne .L95a6c
	xor r15d, r15d
	cmp dword ptr [rip + is_spooner_camera_active], 0
	jne .L95a6c
	cmp dword ptr [rip + long_2f1bf8], 0
	jne .L95a6c
	cmp dword ptr [rip + int_2ebbe8], 0
	jne .L95a6c
	cmp dword ptr [rip + is_emote_targeting_active], 0
	sete r15b
	jmp .L95a6c
.L95bb6:
	xor edi, edi
	cmp eax, 4
	jg .L95bf1
	cmp dword ptr [rip + dive_move_mode], 0
	setne al
	test al, r15b
	jne .L95c04
.L95bcc:
	mov dil, al
	inc edi
	jmp .L95c63
.L95bd6:
	and dword ptr [rip + dive_lean_offset], 0
	vxorps xmm1, xmm1, xmm1
.L95be1:
	xor r12d, r12d
	jmp .L95d28
.L95be9:
	xor r14d, r14d
	jmp .L9596f
.L95bf1:
	cmp dword ptr [rip + is_dive_move_enabled], 0
	setne al
	and r15b, al
	cmp r15b, 1
	jne .L95bcc
.L95c04:
	lea rsi, [rip + diving_ped]
	lea rdi, [rbp - 80]
	call are_handles_equal
	test eax, eax
	je .L964a4
	vmovsd xmm0, qword ptr [rbp - 128]
	vmovsd xmm1, qword ptr [rip + movement_data_2f4228]
	vmovss xmm2, dword ptr [rbp - 120]
	xor eax, eax
	vsubss xmm2, xmm2, dword ptr [rip + dive_current_height]
	vsubps xmm0, xmm0, xmm1
	vbroadcastss xmm1, dword ptr [rip + int_240984]
	vandps xmm0, xmm0, xmm1
	vandps xmm1, xmm2, xmm1
	vhaddps xmm0, xmm0, xmm0
	vaddss xmm0, xmm0, xmm1
	vucomiss xmm0, dword ptr [rip + int_2401d4]
	seta al
	lea edi, [rax + 2*rax]
.L95c63:
	lea rbx, [rip + movement_data_27d048]
	xor r14d, r14d
	lea r12, [rbp - 80]
	push 2
	pop r13
	xor r15d, r15d
.L95c78:
	cmp r15, 2
	ja .L95caa
	test edi, edi
	jne .L95caa
	mov edi, dword ptr [rbx]
	mov rsi, r12
	mov edx, r13d
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	lea edi, [r15 + 4]
	test al, 1
	cmove edi, r14d
	inc r15
	add rbx, 4
	jmp .L95c78
.L95caa:
	test edi, edi
	jne .L970c8
	cmp dword ptr [rip + dive_focus_drain_state], 2
	jne .L95cd3
	vmovaps xmm1, xmmword ptr [rbp - 112]
	vxorps xmm0, xmm0, xmm0
	vucomiss xmm1, xmm0
	jbe .L95cd3
	lea rdi, [rbp - 80]
	call drain_focus_during_dive
.L95cd3:
	mov eax, dword ptr [rip + movement_int_2f4288]
	and eax, dword ptr [rbp - 56]
	mov dword ptr [rip + movement_int_2f4288], eax
	or eax, dword ptr [rip + weapon_effect_flags]
	or eax, 30720
	mov dword ptr [rip + weapon_effect_flags], eax
	mov edi, dword ptr [rip + dive_weapon_hash]
	mov r13d, dword ptr [rip + dive_state]
	call is_dive_weapon_allowed
	test eax, eax
	je .L9626f
	lea rdi, [rbp - 80]
	call get_vehicle_ped_is_in
	cmp eax, dword ptr [rip + dive_weapon_hash]
	sete bl
	jmp .L96271
.L95d24:
	vxorps xmm1, xmm1, xmm1
.L95d28:
	vucomiss xmm1, dword ptr [rip + int_2407e0]
	vmovss dword ptr [rip + dive_start_move_speed], xmm1
	jbe .L95da2
	vmovss xmm0, dword ptr [rip + int_23ffdc]
	vucomiss xmm0, xmm1
	jbe .L95da2
	cmp qword ptr [rip + dive_pose_state], 0
	jne .L95da2
	cmp qword ptr [rip + flip_pose_data], 0
	jne .L95da2
	lea rsi, [rbp - 128]
	vmovaps xmm1, xmmword ptr [rbp - 112]
	mov dword ptr [rip + dive_weapon_hash], r12d
	mov dword ptr [rip + dive_lean_offset], 1
	and dword ptr [rip + dive_aim_rotation_weight], 0
	lea rdi, [rbp - 80]
	vmovss xmm0, dword ptr [rsi + 8]
	vaddss xmm0, xmm0, dword ptr [rip + int_240980]
	call compute_dive_aim_rotation
	mov rdi, qword ptr [rbp - 88]
	vxorps xmm0, xmm0, xmm0
	call pose_body_during_dive
	jmp .L95db7
.L95da2:
	cmp qword ptr [rip + dive_pose_skeleton], 0
	je .L95db7
	mov qword ptr [rip + dive_pose_skeleton], 0
.L95db7:
	vmovsd xmm1, qword ptr [rbp - 128]
	vmovsd xmm0, qword ptr [rip + movement_long_2f4250]
	vmovaps xmm3, xmmword ptr [rbp - 112]
	vmovss xmm4, dword ptr [rip + int_23fc14]
	mov rax, qword ptr [rbp - 128]
	vaddss xmm5, xmm3, dword ptr [rip + int_240918]
	mov qword ptr [rip + movement_long_2f4250], rax
	mov eax, dword ptr [rbp - 120]
	vsubps xmm0, xmm1, xmm0
	vmovaps xmmword ptr [rbp - 160], xmm1
	mov dword ptr [rip + movement_int_2f4258], eax
	vmovshdup xmm1, xmm0
	vmulss xmm2, xmm1, xmm1
	vfmadd231ss xmm2, xmm0, xmm0
	vsqrtss xmm2, xmm2, xmm2
	vdivss xmm3, xmm2, xmm5
	vucomiss xmm4, xmm3
	jbe .L95e8a
	vucomiss xmm3, dword ptr [rip + dive_entry_flat_speed]
	ja .L95e3e
	mov eax, dword ptr [rip + menu_frame_counter]
	sub eax, dword ptr [rip + movement_int_2f4274]
	cmp dword ptr [rip + is_frame_rate_high], 0
	push 8
	pop rcx
	push 15
	pop rdx
	cmove edx, ecx
	cmp eax, edx
	jbe .L95e8a
.L95e3e:
	vucomiss xmm2, dword ptr [rip + int_240a60]
	vbroadcastss xmm2, xmm2
	vmovss dword ptr [rip + dive_entry_flat_speed], xmm3
	vmovsd xmm4, qword ptr [rip + block_242250]
	mov eax, dword ptr [rip + menu_frame_counter]
	vdivps xmm2, xmm0, xmm2
	mov dword ptr [rip + movement_int_2f4274], eax
	seta al
	vmovd xmm3, eax
	vpbroadcastb xmm3, xmm3
	vpslld xmm3, xmm3, 31
	vblendvps xmm2, xmm4, xmm2, xmm3
	vmovlps qword ptr [rip + movement_long_2f4260], xmm2
.L95e8a:
	vmovss xmm2, dword ptr [rip + dive_blend_value]
	vxorps xmm3, xmm3, xmm3
	vucomiss xmm2, xmm3
	jbe .L95f6e
	vdivss xmm4, xmm2, dword ptr [rip + int_2407e0]
	vmovss dword ptr [rbp - 88], xmm5
	vmovss xmm5, dword ptr [rip + int_23fd10]
	vmulss xmm1, xmm1, dword ptr [rip + movement_data_2f4224]
	and qword ptr [rbp - 192], 0
	and r14b, r15b
	mov eax, 264
	bextr eax, r13d, eax
	xor r14b, 1
	or r14b, al
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x79,0xb9,0x0d,0x3e,0xe3,0x25,0x00
.else
	.byte 0xc4,0xe2,0x79,0xb9,0x0d,0x07,0xe2,0x25,0x00
.endif
	vsubss xmm0, xmm2, dword ptr [rbp - 112]
	vmovss dword ptr [rbp - 132], xmm1
	vminss xmm5, xmm5, xmm4
	vcmpltss xmm3, xmm4, xmm3
	vandnps xmm3, xmm3, xmm5
	vmulss xmm3, xmm3, dword ptr [rip + movement_int_2f42d8]
	vmovss dword ptr [rip + dive_blend_value], xmm0
	vmovss dword ptr [rbp - 52], xmm3
	jne .L95f67
	lea rdi, [rbp - 80]
	xor esi, esi
	call is_ped_free_to_act
	test eax, eax
	je .L95f67
	lea rdi, [rbp - 192]
	call get_stick_direction_in_world
	vmovss xmm1, dword ptr [rip + int_240138]
	vucomiss xmm1, xmm0
	ja .L95f67
	vmovss xmm2, dword ptr [rbp - 188]
	vmovss xmm0, dword ptr [rbp - 192]
	vmulss xmm2, xmm2, dword ptr [rip + movement_data_2f4224]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x79,0xb9,0x15,0xc3,0xe2,0x25,0x00
.else
	.byte 0xc4,0xe2,0x79,0xb9,0x15,0x8c,0xe1,0x25,0x00
.endif
	vucomiss xmm1, xmm2
	jbe .L969fc
.L95f67:
	and dword ptr [rip + dive_blend_value], 0
.L95f6e:
	mov eax, r13d
	mov edx, r15d
	shr eax, 8
	cmp dword ptr [rip + is_dive_move_enabled], 0
	not dl
	sete cl
	or dl, al
	or dl, cl
	test dl, 1
	je .L95f91
	xor r14d, r14d
	jmp .L95fa5
.L95f91:
	vmovss xmm0, dword ptr [rip + dive_entry_flat_speed]
	vucomiss xmm0, dword ptr [rip + int_23fc98]
	seta r14b
.L95fa5:
	mov eax, 264
	bextr eax, r13d, eax
	cmp dword ptr [rip + dive_move_mode], 0
	mov edx, dword ptr [rip + movement_int_2f4294]
	setne cl
	and r15b, al
	and r15b, cl
	test r14b, r14b
	je .L95fdd
	mov dword ptr [rip + movement_int_2f4294], 1
	and dword ptr [rip + dive_start_lean_value], 0
	jmp .L95ff9
.L95fdd:
	movzx eax, r15b
	lea ecx, [rax + rax]
	mov dword ptr [rip + movement_int_2f4294], ecx
	and dword ptr [rip + dive_start_lean_value], 0
	test al, al
	je .L960be
.L95ff9:
	mov dword ptr [rbp - 112], ebx
	mov ebx, r14d
	lea r12, [rip + movement_data_27d054]
	xor r13d, r13d
	mov dword ptr [rbp - 88], edx
.L9600c:
	cmp r13, 3
	je .L9604b
	mov eax, dword ptr [rip + menu_frame_counter]
	and eax, 15
	cmp r13, rax
	jne .L96042
	mov r14d, dword ptr [r12]
	mov edi, NATIVE_HAS_ANIM_DICT_LOADED
	mov rsi, r14
	call call_native_one_argument
	test eax, eax
	jne .L96042
	mov edi, NATIVE_REQUEST_ANIM_DICT
	mov rsi, r14
	call call_native_one_argument
.L96042:
	inc r13
	add r12, 4
	jmp .L9600c
.L9604b:
	mov edi, dword ptr [rbp - 88]
	xor eax, eax
	mov r14d, ebx
	test r14b, r14b
	je .L96073
	or dword ptr [rip + weapon_effect_flags], 8192
	mov eax, dword ptr [rbp - 44]
	shr eax, 13
	cmp edi, 1
	sete cl
	and cl, al
	movzx eax, cl
.L96073:
	mov esi, dword ptr [rbp - 112]
	mov r13d, dword ptr [rbp - 56]
	cmp esi, 2
	setne cl
	test r13b, 4
	sete dl
	or dl, cl
	je .L960d1
	test r15b, r15b
	je .L960d8
	mov eax, dword ptr [rbp - 48]
	or dword ptr [rip + weapon_effect_flags], eax
	test dword ptr [rbp - 44], eax
	setne al
	cmp edi, 2
	sete cl
	test al, cl
	je .L964ab
	mov ecx, dword ptr [rip + menu_frame_counter]
	mov dword ptr [rip + dive_step_started_at], ecx
	jmp .L964b1
.L960be:
	cmp ebx, 2
	setne cl
	test r13b, 4
	sete dl
	xor eax, eax
	or dl, cl
	jne .L960d8
.L960d1:
	and dword ptr [rip + dive_step_started_at], 0
.L960d8:
	test dword ptr [rbp - 48], r13d
	setne cl
	and cl, r15b
	cmp cl, 1
	jne .L960ef
	test eax, eax
	je .L970cd
.L960ef:
	and dword ptr [rip + dive_step_started_at], 0
	test eax, eax
	je .L970cd
	mov eax, dword ptr [rip + menu_frame_counter]
	sub eax, dword ptr [rip + movement_int_2f4278]
	cmp dword ptr [rip + is_frame_rate_high], 0
	push 10
	pop rcx
	push 20
	pop rdx
	cmove edx, ecx
	cmp eax, edx
	jb .L970cd
	lea rdi, [rbp - 80]
	xor esi, esi
	call is_ped_free_to_act
	test eax, eax
	je .L970cd
	lea rsi, [rbp - 80]
	push 2
	pop rdx
	mov edi, NATIVE_IS_PED_RELOADING
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	test al, 1
	jne .L970cd
	lea rsi, [rbp - 80]
	push 4
	pop rdx
	push -1
	pop rcx
	mov edi, NATIVE_IS_PED_PERFORMING_MELEE_ACTION
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	test al, 1
	jne .L970cd
	vmovaps xmm0, xmmword ptr [rbp - 160]
	lea rsi, [rbp - 176]
	lea rdi, [rbp - 128]
	vmovlps qword ptr [rsi], xmm0
	vmovss xmm0, dword ptr [rdi + 8]
	vmovss dword ptr [rbp - 112], xmm0
	vaddss xmm0, xmm0, dword ptr [rip + int_23ffec]
	vmovss dword ptr [rsi + 8], xmm0
	push 19
	pop rdx
	lea rcx, [rbp - 80]
	lea r8, [rbp - 192]
	xor r9d, r9d
	call cast_ray
	test eax, eax
	je .L970cd
	vmovss xmm0, dword ptr [rbp - 184]
	vmovss dword ptr [rbp - 88], xmm0
	test r14b, r14b
	je .L96aae
	vmovsd xmm0, qword ptr [rip + movement_long_2f4260]
	vmovss xmm1, dword ptr [rip + int_23fe1c]
	vmovsd qword ptr [rip + dive_direction], xmm0
	vmovss xmm0, dword ptr [rip + dive_entry_flat_speed]
	vmovss dword ptr [rip + movement_int_2f424c], xmm0
	vmulss xmm0, xmm0, dword ptr [rip + int_24086c]
	vminss xmm0, xmm1, xmm0
	vxorps xmm1, xmm1, xmm1
	vmovaps xmmword ptr [rip + dive_state], xmm1
	vmovss dword ptr [rip + dive_speed], xmm0
	vmovups xmmword ptr [rip + dive_progress_values], xmm1
	mov dword ptr [rip + dive_animation_phase], 1064849900
	and qword ptr [rip + dive_blend_weights], 0
	vmovups xmmword ptr [rip + movement_data_2f41f8], xmm1
	push 5
	pop rdi
	call set_dive_state
.L9624c:
	vmovss xmm0, dword ptr [rbp - 88]
	lea rdi, [rbp - 80]
	lea rsi, [rbp - 128]
	call start_dive
	mov eax, dword ptr [rip + menu_frame_counter]
	mov dword ptr [rip + dive_last_active_frame], eax
	jmp .L970cd
.L9626f:
	xor ebx, ebx
.L96271:
	vmovss xmm0, dword ptr [rip + dive_height_above_start]
	vaddss xmm0, xmm0, dword ptr [rip + dive_animation_phase]
	vmovss dword ptr [rbp - 48], xmm0
	vmovss xmm0, dword ptr [rip + movement_data_2f41f8]
	call cos_approx
	vmovss xmm1, dword ptr [rbp - 48]
	lea r12, [rbp - 80]
	lea rsi, [rbp - 128]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x71,0x99,0x05,0xd7,0xa6,0x1a,0x00
.else
	.byte 0xc4,0xe2,0x71,0x99,0x05,0x18,0xaa,0x1a,0x00
.endif
	vmovaps xmm1, xmmword ptr [rbp - 112]
	mov rdi, r12
	call compute_dive_aim_rotation
	push 2
	pop rdx
	mov edi, NATIVE_IS_PED_AIMING
	mov rsi, r12
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	vmovaps xmm1, xmmword ptr [rbp - 112]
	vxorps xmm0, xmm0, xmm0
	and eax, 1
	mov dword ptr [rip + movement_int_2f42c8], eax
	vucomiss xmm1, xmm0
	jbe .L96311
	mov ecx, dword ptr [rbp - 56]
	and ecx, 256
	je .L96311
	test bl, bl
	je .L96311
	test eax, eax
	jne .L96311
	cmp dword ptr [rip + dive_state], 4
	je .L96311
	mov esi, dword ptr [rbp - 56]
	mov edx, dword ptr [rbp - 44]
	lea rdi, [rbp - 80]
	call fire_weapon_during_dive
.L96311:
	lea rdi, [rbp - 176]
	call get_stick_direction_in_world
	vmovss dword ptr [rbp - 48], xmm0
	vbroadcastss xmm1, dword ptr [rip + int_2402b4]
	vmovss xmm0, dword ptr [GAME_DC26980]
	vxorps xmm0, xmm0, xmm1
	vmovss xmm1, dword ptr [GAME_DC26984]
	call atan2_approx
	vmovss dword ptr [rbp - 132], xmm0
	vmovss xmm0, dword ptr [rip + dive_heading]
	vbroadcastss xmm1, dword ptr [rip + int_2402b4]
	vmovss dword ptr [rbp - 164], xmm0
	vmovss xmm0, dword ptr [rip + dive_direction]
	vxorps xmm0, xmm0, xmm1
	vmovss xmm1, dword ptr [rip + movement_data_2f4224]
	call atan2_approx
	vmovss dword ptr [rbp - 52], xmm0
	cmp r13d, 4
	jg .L963d2
	cmp dword ptr [rip + dive_state], 3
	jg .L963d2
	mov eax, 264
	bextr ecx, dword ptr [rbp - 56], eax
	mov eax, dword ptr [rip + is_dive_second_mode]
	test eax, eax
	sete dl
	xor edi, edi
	or dl, cl
	cmp dl, 1
	jne .L966b6
	cmp dword ptr [rip + movement_int_2f4868], 0
	je .L9669f
	mov eax, dword ptr [rip + movement_int_2f4868]
	and eax, 7
	jmp .L966a9
.L963d2:
	cmp dword ptr [rip + dive_time_scale_divisor], 0
	je .L963e2
	xor edi, edi
	call set_dive_slow_motion
.L963e2:
	cmp r13d, 4
	jle .L966bb
	vmovss xmm0, dword ptr [rbp - 132]
	vsubss xmm0, xmm0, dword ptr [rbp - 52]
	call wrap_angle_radians_18665d
	bt dword ptr [rbp - 56], 8
	jae .L96450
	vbroadcastss xmm1, dword ptr [rip + int_240984]
	vandps xmm1, xmm0, xmm1
	vucomiss xmm1, dword ptr [rip + int_240aec]
	jbe .L96450
	vaddss xmm1, xmm0, dword ptr [rbp - 52]
	vbroadcastss xmm4, dword ptr [rip + int_240aec]
	vbroadcastss xmm3, dword ptr [rip + movement_int_240698]
	vxorps xmm2, xmm2, xmm2
	vcmpltss xmm0, xmm2, xmm0
	vblendvps xmm0, xmm3, xmm4, xmm0
	vsubss xmm0, xmm1, xmm0
	call wrap_angle_radians_18665d
	vmovss dword ptr [rbp - 52], xmm0
.L96450:
	vmovaps xmm0, xmmword ptr [rbp - 112]
	vmulss xmm1, xmm0, dword ptr [rip + int_24066c]
	vmovss xmm0, dword ptr [rbp - 52]
	call turn_dive_heading
	vmovss xmm1, dword ptr [rbp - 48]
	vxorps xmm0, xmm0, xmm0
	vucomiss xmm1, xmm0
	jbe .L964e1
	vmovss xmm1, dword ptr [rbp - 172]
	vmovss xmm0, dword ptr [rbp - 176]
	vmulss xmm1, xmm1, dword ptr [rip + movement_data_2f4224]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x79,0xb9,0x0d,0x89,0xdd,0x25,0x00
.else
	.byte 0xc4,0xe2,0x79,0xb9,0x0d,0x52,0xdc,0x25,0x00
.endif
	vucomiss xmm1, dword ptr [rip + int_2407e0]
	seta al
	jmp .L964e3
.L964a4:
	push 2
	jmp .L95aab
.L964ab:
	mov ecx, dword ptr [rip + dive_step_started_at]
.L964b1:
	cmp esi, 2
	setne sil
	xor eax, eax
	test ecx, ecx
	sete dil
	setne dl
	or dil, sil
	je .L964cf
	mov al, dl
	jmp .L960d8
.L964cf:
	test r13b, 2
	jne .L969d8
	push 1
	pop rax
	jmp .L960d8
.L964e1:
	xor eax, eax
.L964e3:
	vmovss xmm0, dword ptr [rip + movement_int_2f424c]
	vmovss xmm3, dword ptr [rip + int_23ff80]
	test al, al
	jne .L964fd
	vmovaps xmm1, xmm3
	jmp .L96521
.L964fd:
	vmulss xmm1, xmm0, dword ptr [rip + int_24006c]
	vmovss xmm2, dword ptr [rip + int_240780]
	vbroadcastss xmm4, dword ptr [rip + int_23ff80]
	vcmpltss xmm2, xmm2, xmm0
	vblendvps xmm1, xmm4, xmm1, xmm2
.L96521:
	vmovss xmm2, dword ptr [rip + dive_entry_speed]
	cmp dword ptr [rip + dive_state], 7
	vaddss xmm2, xmm2, dword ptr [rip + int_23ffc8]
	vmovaps xmm4, xmm2
	jl .L96542
	vmovaps xmm4, xmm1
.L96542:
	vcmpltss xmm2, xmm2, xmm1
	vblendvps xmm4, xmm1, xmm4, xmm2
	vcvtsi2ss xmm1, xmm15, dword ptr [rip + movement_int_2cb4f4]
	vmovss xmm2, dword ptr [rip + movement_data_2f4240]
	vmaxss xmm3, xmm4, xmm3
	vmulss xmm1, xmm1, dword ptr [rip + int_2403c8]
	test al, al
	je .L96593
	vmovss xmm4, dword ptr [rip + movement_int_2409a4]
	vbroadcastss xmm5, dword ptr [rip + int_2404e4]
	vminss xmm4, xmm4, xmm0
	vcmpltss xmm0, xmm0, dword ptr [rip + int_2404e4]
	vblendvps xmm4, xmm4, xmm5, xmm0
	jmp .L965b5
.L96593:
	vxorps xmm0, xmm0, xmm0
	vcmpltss xmm0, xmm0, dword ptr [rbp - 48]
	vbroadcastss xmm4, dword ptr [rip + int_23ff68]
	vbroadcastss xmm5, dword ptr [rip + int_23ff64]
	vblendvps xmm4, xmm5, xmm4, xmm0
.L965b5:
	vmovaps xmm0, xmmword ptr [rbp - 112]
	call update_dive_physics
	bt dword ptr [rbp - 44], 13
	mov eax, dword ptr [rip + dive_state]
	jae .L965f5
	cmp eax, 6
	jg .L965f5
	vmovss xmm0, dword ptr [rip + movement_data_2f41dc]
	vucomiss xmm0, dword ptr [rip + int_240234]
	jbe .L965f5
	lea rdi, [rbp - 80]
	push 1
	pop rsi
	call manage_focus_meter
	mov eax, dword ptr [rip + dive_state]
.L965f5:
	cmp eax, 7
	setne cl
	cmp dword ptr [rbp - 160], 7
	sete dl
	or dl, cl
	jne .L9661a
	lea rdi, [rbp - 80]
	xor esi, esi
	call manage_focus_meter
	mov eax, dword ptr [rip + dive_state]
.L9661a:
	test eax, eax
	je .L96d9c
	vmovss xmm1, dword ptr [rip + int_240568]
	vmovss xmm2, dword ptr [rip + int_240138]
	vmovaps xmm0, xmmword ptr [rbp - 112]
	lea rdi, [rbp - 80]
	xor esi, esi
	call move_dive_with_collision
	cmp eax, 1
	mov r15d, eax
	mov eax, dword ptr [rip + dive_state]
	setne cl
	cmp eax, 7
	setl dl
	and dl, cl
	cmp dl, 1
	jne .L969bd
	and dword ptr [rip + dive_speed], 0
	push 7
	pop rdi
	call set_dive_state
	test r15d, r15d
	lea rax, [rip + aAWall]
	lea rsi, [rip + aAnEdge]
	lea rdi, [rip + aDiveSlideStopp]
	cmove rsi, rax
	xor eax, eax
	call write_log_line
	mov eax, dword ptr [rip + dive_state]
	jmp .L969ca
.L9669f:
	xor ecx, ecx
	test eax, eax
	setne cl
	lea eax, [rcx + 2*rcx]
.L966a9:
	mov eax, eax
	lea rcx, [rip + movement_data_244200]
	movzx edi, byte ptr [rax + rcx]
.L966b6:
	call set_dive_slow_motion
.L966bb:
	vmovss xmm0, dword ptr [rip + dive_heading]
	vmovss dword ptr [rbp - 196], xmm0
	call cos_approx
	vmovss dword ptr [rbp - 44], xmm0
	vmovss xmm0, dword ptr [rbp - 196]
	call sine_wrapped
	vmulss xmm0, xmm0, dword ptr [rip + dive_direction]
	vmovss xmm1, dword ptr [rbp - 44]
	mov eax, dword ptr [rip + dive_state]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x71,0xbb,0x05,0x26,0xdb,0x25,0x00
.else
	.byte 0xc4,0xe2,0x71,0xbb,0x05,0xef,0xd9,0x25,0x00
.endif
	vmovss dword ptr [rbp - 44], xmm0
	cmp eax, 3
	jne .L9674e
	vmovss xmm0, dword ptr [rip + dive_entry_speed]
	vmulss xmm0, xmm0, dword ptr [rip + int_23ff64]
	vucomiss xmm0, dword ptr [rip + dive_speed]
	jbe .L9674e
	vmovss xmm0, dword ptr [rbp - 44]
	vmovss xmm2, dword ptr [rbp - 52]
	vucomiss xmm0, dword ptr [rip + int_2400c8]
	ja .L96773
	vmovss xmm0, dword ptr [rbp - 52]
	vaddss xmm0, xmm0, dword ptr [rip + int_240844]
	call wrap_angle_radians_18665d
	vmovaps xmm2, xmm0
	jmp .L96773
.L9674e:
	vmovss xmm2, dword ptr [rbp - 132]
	cmp eax, 3
	jl .L96763
	vmovss xmm2, dword ptr [rbp - 164]
.L96763:
	test word ptr [rbp - 56], 256
	jne .L96773
	vmovss xmm2, dword ptr [rbp - 164]
.L96773:
	vmovaps xmm0, xmmword ptr [rbp - 112]
	vmulss xmm1, xmm0, dword ptr [rip + int_23fc10]
	vmovaps xmm0, xmm2
	call turn_dive_heading
	mov eax, dword ptr [rip + dive_state]
	cmp eax, 3
	jg .L96d53
	vmovss xmm0, dword ptr [rbp - 44]
	vmovss xmm1, dword ptr [rip + int_23fd10]
	vmovss xmm2, dword ptr [rip + dive_height_correction]
	vmovss xmm3, dword ptr [rip + movement_data_2f4240]
	vmulss xmm0, xmm0, xmm0
	vsubss xmm1, xmm1, xmm0
	vmulss xmm1, xmm1, dword ptr [rip + int_23feac]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x79,0xb9,0x0d,0x2a,0x9e,0x1a,0x00
.else
	.byte 0xc4,0xe2,0x79,0xb9,0x0d,0x6f,0xa1,0x1a,0x00
.endif
	cmp eax, 2
	jne .L967e4
	vxorps xmm0, xmm0, xmm0
	vcmpltss xmm0, xmm0, dword ptr [rip + dive_progress_values]
	vandnps xmm3, xmm0, xmm3
.L967e4:
	vmovaps xmm0, xmmword ptr [rbp - 112]
	call update_dive_animation_phase
	mov eax, dword ptr [rip + dive_state]
	mov edx, dword ptr [rbp - 160]
	mov ecx, eax
	xor edx, 2
	xor ecx, 3
	or edx, ecx
	jne .L96861
	vmovss xmm0, dword ptr [rip + dive_height_above_start]
	lea rdi, [rip + aDiveDownAfterD]
	xor eax, eax
	vsubss xmm0, xmm0, dword ptr [rip + dive_height_correction]
	vmovss dword ptr [rip + dive_height_above_start], xmm0
	and dword ptr [rip + dive_height_correction], 0
	vmovss xmm0, dword ptr [rip + movement_data_2f41dc]
	vmulss xmm0, xmm0, dword ptr [rip + int_23fc90]
	vcvttss2si esi, xmm0
	vmovss xmm0, dword ptr [rip + movement_data_2f41f0]
	vmulss xmm0, xmm0, dword ptr [rip + int_240a00]
	vcvttss2si edx, xmm0
	call write_log_line
	mov eax, dword ptr [rip + dive_state]
.L96861:
	cmp eax, 3
	jg .L96d53
	vmovss xmm0, dword ptr [rip + int_2407e0]
	vmaxss xmm0, xmm0, dword ptr [rip + dive_animation_phase]
	vmovss dword ptr [rbp - 160], xmm0
	vmovss xmm0, dword ptr [rip + movement_data_2f41f8]
	call smoothstep_dive
	vmovss xmm2, dword ptr [rip + int_240138]
	lea rdi, [rbp - 80]
	vfmadd213ss xmm2, xmm0, xmm2
	push 1
	pop rsi
	vmovaps xmm0, xmmword ptr [rbp - 112]
	vmovss xmm1, dword ptr [rbp - 160]
	call move_dive_with_collision
	cmp eax, 2
	jne .L968c2
	push 7
	pop rdi
	jmp .L970c8
.L968c2:
	mov r15d, eax
	mov eax, dword ptr [rip + dive_state]
	cmp eax, 3
	jne .L968f7
	vmovss xmm0, dword ptr [rip + dive_height_correction]
	vucomiss xmm0, dword ptr [rip + int_24091c]
	jbe .L968f7
	and dword ptr [rip + dive_progress_values], 0
	push 2
	pop rdi
	call set_dive_state
	mov eax, dword ptr [rip + dive_state]
.L968f7:
	test r15d, r15d
	jne .L9691d
	and dword ptr [rip + dive_speed], 0
	cmp eax, 1
	jne .L9691d
	and dword ptr [rip + dive_progress_values], 0
	push 2
	pop rdi
	call set_dive_state
	mov eax, dword ptr [rip + dive_state]
.L9691d:
	cmp eax, 3
	jne .L96d53
	vmovss xmm0, dword ptr [rip + int_240234]
	vucomiss xmm0, dword ptr [rip + dive_speed]
	ja .L9694e
	vmovss xmm0, dword ptr [rip + movement_data_2f41d8]
	vucomiss xmm0, dword ptr [rip + int_240034]
	jbe .L96d9c
.L9694e:
	vmovss xmm0, dword ptr [rbp - 44]
	vucomiss xmm0, dword ptr [rip + int_2400c8]
	jbe .L96c7d
	push 4
	pop rdi
	call set_dive_state
	vmovd xmm0, dword ptr [rbp - 52]
	lea rsi, [rbp - 80]
	vmovd ecx, xmm0
	vmovd dword ptr [rip + dive_heading], xmm0
	push 3
	pop rdx
	mov edi, NATIVE_SET_ENTITY_HEADING
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	vmovss xmm1, dword ptr [rbp - 48]
	vpxor xmm0, xmm0, xmm0
	mov ecx, 4191597071
	mov eax, 2437807374
	mov edx, 2316290504
	vucomiss xmm1, xmm0
	cmova eax, ecx
	mov ecx, 3427175626
	cmova ecx, edx
	jmp .L96cd4
.L969bd:
	cmp r15d, 1
	je .L969ca
	and dword ptr [rip + dive_speed], 0
.L969ca:
	cmp eax, 6
	jg .L96da8
	jmp .L96d9c
.L969d8:
	mov edx, dword ptr [rip + menu_frame_counter]
	xor eax, eax
	sub edx, ecx
	cmp dword ptr [rip + is_frame_rate_high], 0
	setne al
	lea ecx, [rax + rax + 2]
	xor eax, eax
	cmp edx, ecx
	setae al
	jmp .L960d8
.L969fc:
	vmovss xmm0, dword ptr [rbp - 132]
	vmovss xmm2, dword ptr [rbp - 52]
	vdivss xmm0, xmm0, dword ptr [rbp - 88]
	vucomiss xmm2, xmm0
	jbe .L95f6e
	mov eax, dword ptr [rbp - 120]
	vmovss xmm1, dword ptr [rbp - 120]
	lea rdi, [rbp - 80]
	xor esi, esi
	mov dword ptr [rip + dive_current_height], eax
	mov rax, qword ptr [rbp - 128]
	mov qword ptr [rip + movement_data_2f4228], rax
	vsubss xmm1, xmm1, dword ptr [rip + dive_ground_height]
	vmovss dword ptr [rip + dive_height_above_start], xmm1
	vxorps xmm1, xmm1, xmm1
	and dword ptr [rip + dive_height_correction], 0
	vmaxss xmm0, xmm0, xmm1
	vmovss xmm1, dword ptr [rip + int_23fd1c]
	vsubss xmm0, xmm2, xmm0
	vmovss xmm2, dword ptr [rip + int_240138]
	vmovss dword ptr [rip + dive_speed], xmm0
	vmovaps xmm0, xmmword ptr [rbp - 112]
	mov dword ptr [rip + dive_animation_phase], 1064849900
	call move_dive_with_collision
	cmp eax, 1
	jne .L95f67
	mov eax, dword ptr [rip + dive_current_height]
	mov dword ptr [rip + movement_int_2f4258], eax
	mov rax, qword ptr [rip + movement_data_2f4228]
	mov qword ptr [rip + movement_long_2f4250], rax
	jmp .L95f6e
.L96aae:
	lea rdi, [rip + dive_direction]
	call get_stick_direction_in_world
	mov eax, dword ptr [rip + dive_move_mode]
	xor ecx, ecx
	vbroadcastss xmm1, dword ptr [rip + int_240034]
	lea rsi, [rbp - 224]
	lea rdi, [rbp - 128]
	cmp eax, 2
	sete cl
	mov dword ptr [rip + is_dive_second_mode], ecx
	vmovsd xmm0, qword ptr [rip + dive_direction]
	vfmadd213ps xmm1, xmm0, xmmword ptr [rbp - 160]
	vmovss xmm0, dword ptr [rbp - 112]
	vmovlps qword ptr [rsi], xmm1
	vmovss dword ptr [rsi + 8], xmm0
	push 19
	pop rdx
	lea rcx, [rbp - 80]
	lea r8, [rbp - 192]
	xor r9d, r9d
	call cast_ray
	test eax, eax
	jne .L970cd
	vcvtsi2ss xmm0, xmm15, dword ptr [rip + movement_int_2cb4f4]
	vmovss xmm2, dword ptr [rip + movement_data_2f4264]
	vmovss xmm1, dword ptr [rip + movement_long_2f4260]
	xor eax, eax
	cmp dword ptr [rip + is_dive_second_mode], 0
	lea rcx, [rip + movement_data_243eb0]
	vmulss xmm2, xmm2, dword ptr [rip + movement_data_2f4224]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x71,0xb9,0x15,0xc8,0xd6,0x25,0x00
.else
	.byte 0xc4,0xe2,0x71,0xb9,0x15,0x91,0xd5,0x25,0x00
.endif
	sete al
	vmulss xmm0, xmm0, dword ptr [rcx + 4*rax]
	vmulss xmm1, xmm2, dword ptr [rip + dive_entry_flat_speed]
	vxorps xmm2, xmm2, xmm2
	vmaxss xmm1, xmm1, xmm2
	vxorps xmm2, xmm2, xmm2
	vmovaps xmmword ptr [rip + dive_state], xmm2
	vmovss dword ptr [rip + dive_speed], xmm1
	vaddss xmm1, xmm0, dword ptr [rip + int_23ffc8]
	vmovups xmmword ptr [rip + dive_progress_values], xmm2
	mov dword ptr [rip + dive_animation_phase], 1064849900
	vmovups xmmword ptr [rip + movement_data_2f41f8], xmm2
	vmovss xmm2, dword ptr [rip + int_240aec]
	and qword ptr [rip + dive_blend_weights], 0
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x71,0xa9,0x15,0x6d,0x91,0x1a,0x00
.else
	.byte 0xc4,0xe2,0x71,0xa9,0x15,0xb6,0x94,0x1a,0x00
.endif
	vmovss xmm1, dword ptr [rip + movement_int_24069c]
	vfmadd231ss xmm1, xmm2, xmm2
	vmovss dword ptr [rip + movement_data_2f41ec], xmm2
	vsqrtss xmm1, xmm1, xmm1
	vmulss xmm0, xmm0, dword ptr [rip + movement_int_24015c]
	vaddss xmm1, xmm2, xmm1
	vdivss xmm1, xmm1, dword ptr [rip + int_23fe0c]
	vdivss xmm0, xmm0, xmm1
	vmovss dword ptr [rip + movement_data_2f41e8], xmm0
	push 1
	pop rdi
	call set_dive_state
	mov eax, dword ptr [rbp - 48]
	lea rbx, [rbp - 208]
	mov rdi, rbx
	mov dword ptr [rip + movement_int_2f4288], eax
	movabs rax, 4575657221408423936
	mov qword ptr [rbx], rax
	call get_player_facing_direction
	vmovss xmm0, dword ptr [rbx]
	vmovss xmm1, dword ptr [rbx + 4]
	xor eax, eax
	vmulss xmm0, xmm0, dword ptr [rip + movement_data_2f4224]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x71,0xbb,0x05,0xdf,0xd5,0x25,0x00
.else
	.byte 0xc4,0xe2,0x71,0xbb,0x05,0xa8,0xd4,0x25,0x00
.endif
	vxorps xmm1, xmm1, xmm1
	vucomiss xmm1, xmm0
	seta al
	mov dword ptr [rip + movement_data_2f41d4], eax
	cmp dword ptr [rip + is_dive_second_mode], 0
	jne .L9624c
	cmp dword ptr [rip + movement_int_2f4868], 0
	jne .L9624c
	lea rdi, [rbp - 80]
	push 1
	pop rsi
	call manage_focus_meter
	jmp .L9624c
.L96c7d:
	vmovss xmm0, dword ptr [rbp - 52]
	vaddss xmm0, xmm0, dword ptr [rip + int_240844]
	call wrap_angle_radians_18665d
	vmovss dword ptr [rbp - 160], xmm0
	push 4
	pop rdi
	call set_dive_state
	vmovd xmm0, dword ptr [rbp - 160]
	lea rsi, [rbp - 80]
	vmovd ecx, xmm0
	vmovd dword ptr [rip + dive_heading], xmm0
	push 3
	pop rdx
	mov edi, NATIVE_SET_ENTITY_HEADING
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	mov ecx, 1794781103
	mov eax, 3656318575
.L96cd4:
	mov esi, eax
	mov edi, NATIVE_HAS_ANIM_DICT_LOADED
	mov dword ptr [rip + dive_animation_dictionary], eax
	mov dword ptr [rip + dive_animation_name_id], ecx
	call call_native_one_argument
	test eax, eax
	je .L96d30
	call has_free_task_slots
	test eax, eax
	je .L96d30
	vmovss xmm0, dword ptr [rip + int_2400c8]
	vmovss xmm1, dword ptr [rip + int_2402c0]
	mov esi, dword ptr [rip + dive_animation_dictionary]
	mov edx, dword ptr [rip + dive_animation_name_id]
	lea rdi, [rbp - 80]
	vcmpltss xmm0, xmm0, dword ptr [rbp - 44]
	vandnps xmm0, xmm0, xmm1
	call play_dive_animation
	mov edx, dword ptr [rip + dive_animation_name_id]
	jmp .L96d39
.L96d30:
	and dword ptr [rip + dive_animation_name_id], 0
	xor edx, edx
.L96d39:
	mov esi, dword ptr [rip + dive_animation_dictionary]
	lea rdi, [rip + aDiveUpClipXX]
	xor eax, eax
	call write_log_line
	mov eax, dword ptr [rip + dive_state]
.L96d53:
	cmp eax, 4
	jne .L96d9c
	vmovsd xmm0, qword ptr [rip + movement_data_2f41d8]
	vbroadcastss xmm1, dword ptr [rbp - 112]
	vaddps xmm1, xmm1, xmm0
	vmovlps qword ptr [rip + movement_data_2f41d8], xmm1
	mov edx, dword ptr [rip + dive_animation_name_id]
	test edx, edx
	je .L96ee4
	mov esi, dword ptr [rip + dive_animation_dictionary]
	lea rdi, [rbp - 80]
	call get_animation_progress
	vmovss xmm1, dword ptr [rip + movement_data_2f41d8]
	jmp .L96ee8
.L96d9c:
	mov eax, dword ptr [rip + menu_frame_counter]
	mov dword ptr [rip + dive_last_active_frame], eax
.L96da8:
	mov eax, dword ptr [rip + dive_state]
	vxorps xmm0, xmm0, xmm0
	cmp eax, 4
	je .L96dbf
	vmovss xmm0, dword ptr [rip + int_23fd10]
.L96dbf:
	test bl, 1
	jne .L96dc8
	vxorps xmm0, xmm0, xmm0
.L96dc8:
	test word ptr [rbp - 56], 256
	jne .L96dd4
	vxorps xmm0, xmm0, xmm0
.L96dd4:
	vmovss xmm1, dword ptr [rip + dive_start_lean_value]
	vmovaps xmm3, xmmword ptr [rbp - 112]
	vmulss xmm2, xmm3, dword ptr [rip + int_24035c]
	vmulss xmm3, xmm3, dword ptr [rip + int_23fe10]
	vsubss xmm0, xmm0, xmm1
	vminss xmm3, xmm3, xmm0
	vcmpltss xmm0, xmm0, xmm2
	vblendvps xmm0, xmm3, xmm2, xmm0
	vaddss xmm0, xmm1, xmm0
	vmovss dword ptr [rip + dive_start_lean_value], xmm0
	test eax, eax
	je .L96e87
	mov rdi, qword ptr [rbp - 88]
	call get_weapon_flags_pointer
	test rax, rax
	je .L96e55
	cmp dword ptr [rip + dive_shot_count], 0
	mov rbx, rax
	jne .L96e52
	movzx eax, word ptr [rbx]
	mov ecx, 515
	lea rdi, [rip + aDiveFeetIkMode]
	bextr esi, eax, ecx
	lea eax, [rsi + 1]
	mov dword ptr [rip + dive_shot_count], eax
	xor eax, eax
	call write_log_line
.L96e52:
	and byte ptr [rbx], -25
.L96e55:
	cmp r13d, 5
	jl .L96e71
	cmp dword ptr [rip + dive_state], 6
	jg .L96e71
	mov rsi, qword ptr [rbp - 88]
	lea rdi, [rbp - 80]
	call knock_down_peds_in_dive
.L96e71:
	vmovss xmm0, dword ptr [rip + dive_blend_weights]
	mov rdi, qword ptr [rbp - 88]
	call pose_body_during_dive
	jmp .L970cd
.L96e87:
	mov eax, 264
	vmovss xmm0, dword ptr [rbp - 48]
	bextr eax, dword ptr [rbp - 56], eax
	vucomiss xmm0, dword ptr [rip + int_240138]
	setbe cl
	xor edi, edi
	or cl, al
	jne .L96ed7
	vmovss xmm1, dword ptr [rbp - 172]
	vmovss xmm0, dword ptr [rbp - 176]
	xor edi, edi
	vmulss xmm1, xmm1, dword ptr [rip + movement_data_2f4224]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x79,0xb9,0x0d,0x55,0xd3,0x25,0x00
.else
	.byte 0xc4,0xe2,0x79,0xb9,0x0d,0x1e,0xd2,0x25,0x00
.endif
	vucomiss xmm1, dword ptr [rip + int_240138]
	seta dil
.L96ed7:
	vmovss xmm0, dword ptr [rip + dive_speed]
	jmp .L970c1
.L96ee4:
	vaddss xmm0, xmm1, xmm1
.L96ee8:
	vmovss dword ptr [rbp - 44], xmm0
	vaddss xmm0, xmm1, dword ptr [rip + int_23feb0]
	vmovaps xmmword ptr [rbp - 160], xmm1
	vmulss xmm0, xmm0, dword ptr [rip + int_24033c]
	call smoothstep_dive
	vmovss xmm1, dword ptr [rip + int_23fd10]
	vsubss xmm0, xmm1, xmm0
	vmovaps xmm1, xmmword ptr [rbp - 160]
	vmovss dword ptr [rip + dive_blend_weights], xmm0
	vmovss xmm0, dword ptr [rip + int_240138]
	vucomiss xmm0, xmm1
	jbe .L96f6a
	vxorps xmm0, xmm0, xmm0
	lea rsi, [rbp - 192]
	vmovaps xmmword ptr [rsi], xmm0
	or dword ptr [rip + weapon_effect_flags], 512
	push 2
	pop rdx
	mov edi, NATIVE_DISABLE_PLAYER_FIRING
	call call_native_no_result_buffer
	vmovss xmm0, dword ptr [rip + int_240138]
	vmovss xmm1, dword ptr [rip + movement_data_2f41d8]
.L96f6a:
	vmovss xmm3, dword ptr [rbp - 44]
	vucomiss xmm0, xmm3
	jbe .L96f8f
	vmovss xmm0, dword ptr [rip + int_23ffdc]
	vucomiss xmm0, xmm1
	jbe .L96f8f
	mov eax, dword ptr [rip + menu_frame_counter]
	mov dword ptr [rip + dive_last_active_frame], eax
.L96f8f:
	cmp dword ptr [rip + dive_animation_name_id], 2316290504
	jne .L9703b
	vmovss xmm0, dword ptr [rbp - 48]
	vucomiss xmm0, dword ptr [rip + int_240138]
	jbe .L9703b
	vmovss xmm1, dword ptr [rbp - 172]
	vmovss xmm0, dword ptr [rbp - 176]
	vmulss xmm1, xmm1, dword ptr [rip + movement_data_2f4224]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x79,0xb9,0x0d,0x4d,0xd2,0x25,0x00
.else
	.byte 0xc4,0xe2,0x79,0xb9,0x0d,0x16,0xd1,0x25,0x00
.endif
	vucomiss xmm1, dword ptr [rip + int_240138]
	jbe .L9703b
	vaddss xmm0, xmm3, dword ptr [rip + int_240848]
	vdivss xmm0, xmm0, dword ptr [rip + int_2407e0]
	call smoothstep_dive
	vmulss xmm0, xmm0, dword ptr [rip + int_2404e4]
	vmovss xmm3, dword ptr [rbp - 44]
	vxorps xmm1, xmm1, xmm1
	vucomiss xmm0, xmm1
	vmovss dword ptr [rip + dive_speed], xmm0
	jbe .L9703b
	vmovss xmm1, dword ptr [rip + int_23fd1c]
	vmovss xmm2, dword ptr [rip + int_240138]
	vmovaps xmm0, xmmword ptr [rbp - 112]
	lea rdi, [rbp - 80]
	xor esi, esi
	call move_dive_with_collision
	vmovss xmm3, dword ptr [rbp - 44]
	cmp eax, 1
	je .L97056
.L9703b:
	and dword ptr [rip + dive_speed], 0
	mov rax, qword ptr [rbp - 128]
	mov ecx, dword ptr [rbp - 120]
	mov qword ptr [rip + movement_data_2f4228], rax
	mov dword ptr [rip + dive_current_height], ecx
.L97056:
	vucomiss xmm3, dword ptr [rip + int_23fd1c]
	vmovss xmm0, dword ptr [rip + movement_data_2f41d8]
	ja .L97093
	vucomiss xmm0, dword ptr [rip + int_23ff68]
	ja .L97093
	vmovss xmm2, dword ptr [rbp - 48]
	vxorps xmm1, xmm1, xmm1
	vucomiss xmm2, xmm1
	jbe .L96da8
	vucomiss xmm3, dword ptr [rip + int_2405fc]
	jbe .L96da8
.L97093:
	vucomiss xmm0, dword ptr [rip + int_240980]
	jbe .L96da8
	bt dword ptr [rbp - 56], 8
	vmovss xmm0, dword ptr [rip + dive_speed]
	setae al
	vucomiss xmm0, dword ptr [rip + int_23fd10]
	seta cl
	and cl, al
	movzx edi, cl
.L970c1:
	call set_dive_blend_value
	xor edi, edi
.L970c8:
	call end_dive
.L970cd:
	add rsp, 232
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
	.size update_dive_move, . - update_dive_move
.endif

// Manages the super jump fall window and restores it, with a log line.
.ifndef FROM_C_update_super_jump_fall_guard
	.section .text.update_super_jump_fall_guard,"ax",@progbits
	.globl update_super_jump_fall_guard
	.type update_super_jump_fall_guard,@function
update_super_jump_fall_guard:
	mov eax, dword ptr [rip + data_2edf64]
	or eax, edi
	je .L15e783
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 40
	mov ebx, edi
	lea rdi, [rip + super_jump_guard_ped]
	call get_entity_from_handle
	mov rdi, rax
	mov r14, rax
	call is_valid_pointer
	test eax, eax
	je .L15e67d
	mov rdi, r14
	call get_ped_model_flag_bit
	test eax, eax
	js .L15e6cb
	test ebx, ebx
	sete cl
	test eax, eax
	setne dl
	or dl, cl
	je .L15e691
	test ebx, ebx
	jne .L15e6cb
	cmp dword ptr [rip + movement_int_2edf68], 0
	je .L15e6cb
	and dword ptr [rip + movement_int_2edf68], 0
	test eax, eax
	jne .L15e69b
	jmp .L15e6cb
.L15e67d:
	and qword ptr [rip + super_jump_guard_state], 0
	and dword ptr [rip + movement_int_2edf68], 0
	jmp .L15e779
.L15e691:
	mov dword ptr [rip + movement_int_2edf68], 1
.L15e69b:
	vmovaps xmm0, xmmword ptr [rip + super_jump_guard_ped]
	lea rsi, [rbp - 64]
	test ebx, ebx
	mov eax, NATIVE_CLEAR_RAGDOLL_BLOCKING_FLAGS
	mov edi, NATIVE_SET_RAGDOLL_BLOCKING_FLAGS
	cmove rdi, rax
	vmovaps xmmword ptr [rsi], xmm0
	mov qword ptr [rsi + 16], 512
	push 3
	pop rdx
	call call_native_no_result_buffer
.L15e6cb:
	call is_menu_blocking_game_input
	test eax, eax
	je .L15e6dd
	and dword ptr [rip + super_jump_guard_state], 0
	jmp .L15e72a
.L15e6dd:
	push 10
	pop rsi
	mov rdi, r14
	call get_movement_data_float
	lea rdi, [rip + super_jump_guard_state]
	lea rdx, [rbp - 28]
	mov esi, ebx
	call latch_fall_window_value
	test eax, eax
	je .L15e72a
	vmovaps xmm0, xmmword ptr [rip + super_jump_guard_ped]
	mov eax, dword ptr [rbp - 28]
	lea rsi, [rbp - 64]
	vmovaps xmmword ptr [rsi], xmm0
	mov qword ptr [rsi + 16], 10
	mov qword ptr [rsi + 24], rax
	push 4
	pop rdx
	mov edi, NATIVE_SET_PED_DAMAGE_TYPE_MODIFIER
	call call_native_no_result_buffer
.L15e72a:
	cmp dword ptr [rip + data_2edf64], ebx
	je .L15e773
	push 10
	pop rsi
	mov rdi, r14
	call get_movement_data_float
	vxorps xmm1, xmm1, xmm1
	mov rdi, r14
	vcmpeqss xmm0, xmm0, xmm1
	vmovd r15d, xmm0
	and r15d, 1
	call get_ped_model_flag_bit
	mov r8d, dword ptr [rip + movement_int_2edf68]
	mov ecx, eax
	lea rdi, [rip + aSuperJumpFallW]
	mov esi, ebx
	mov edx, r15d
	xor eax, eax
	call write_log_line
.L15e773:
	mov dword ptr [rip + data_2edf64], ebx
.L15e779:
	add rsp, 40
	pop rbx
	pop r14
	pop r15
	pop rbp
.L15e783:
	ret
	.size update_super_jump_fall_guard, . - update_super_jump_fall_guard
.endif

// Unsure: records the game's top value and overrides it on the player's movement data.
.ifndef FROM_C_raise_movement_speed_value
	.section .text.raise_movement_speed_value,"ax",@progbits
	.globl raise_movement_speed_value
	.type raise_movement_speed_value,@function
raise_movement_speed_value:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	cmp dword ptr [rip + movement_speed_mode], 10
	jne .L15e9e5
	cmp dword ptr [rip + movement_speed_option], 0
	je .L15e9e5
	mov ebx, esi
	mov r15, rdi
	call is_valid_pointer
	test eax, eax
	je .L15e9e5
	mov rdi, r15
	call get_ped_movement_data
	mov rdi, rax
	mov r14, rax
	call is_valid_pointer
	test eax, eax
	je .L15e9e5
	test r15, r15
	je .L15e9e5
	test r14, r14
	je .L15e9e5
	cmp dword ptr [rip + movement_speed_mode], 10
	jne .L15e9e5
	cmp dword ptr [rip + movement_speed_option], 0
	je .L15e9e5
	mov rax, qword ptr [r14 + 8]
	and rax, -16
	cmp rax, r15
	jne .L15e9e5
	vmovss xmm0, dword ptr [r14 + 27936]
	vxorps xmm1, xmm1, xmm1
	vucomiss xmm0, xmm1
	jbe .L15e9c3
	vmovss xmm1, dword ptr [rip + int_240a00]
	vucomiss xmm1, xmm0
	jbe .L15e9c3
	vmulss xmm0, xmm0, dword ptr [rip + int_240a00]
	vcvttss2si eax, xmm0
	cmp dword ptr [rip + data_2ee01c], eax
	jge .L15e9c3
	mov dword ptr [rip + data_2ee01c], eax
.L15e9c3:
	add r14, 27944
	lea rdi, [rip + movement_data_2ee00c]
	mov edx, ebx
	mov rsi, r14
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	jmp apply_capped_value_override
.L15e9e5:
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size raise_movement_speed_value, . - raise_movement_speed_value
.endif

// Unsure: for the player's task of type 0x1B6, overrides one float while remembering the original.
.ifndef FROM_C_override_move_task_value
	.section .text.override_move_task_value,"ax",@progbits
	.globl override_move_task_value
	.type override_move_task_value,@function
override_move_task_value:
	test rdi, rdi
	mov rax, rdi
	sete cl
	test rsi, rsi
	sete dil
	or dil, cl
	cmp dword ptr [rip + movement_speed_mode], 10
	mov ecx, dword ptr [rip + data_2ee018]
	setne r8b
	or r8b, dil
	cmp dword ptr [rip + movement_speed_option], 0
	sete dil
	test ecx, ecx
	sete r9b
	or r9b, dil
	or r9b, r8b
	jne .L15ea9d
	cmp qword ptr [rax], GAME_A62A0F8
	jne .L15ea9d
	cmp qword ptr [rax + 16], rsi
	jne .L15ea9d
	mov esi, 2047
	and esi, dword ptr [rax + 208]
	cmp esi, 438
	jne .L15ea9d
	mov rsi, qword ptr [rip + movement_data_2ee030]
	test rsi, rsi
	je .L15ea63
	cmp rsi, rax
	jne .L15ea9d
.L15ea63:
	mov edi, dword ptr [rax + 1020]
	test edx, edx
	jne .L15ea79
	inc dword ptr [rip + int_2ee044]
	mov dword ptr [rip + data_2ee040], edi
.L15ea79:
	and edi, 3088
	cmp edi, 3072
	jne .L15ea9d
	test edx, edx
	setne dil
	cmp ecx, 5
	setge cl
	test rsi, rsi
	jne .L15ea9e
	or dil, cl
	je .L15ea9e
.L15ea9d:
	ret
.L15ea9e:
	mov qword ptr [rip + movement_data_2ee030], rax
	add rax, 1532
	lea rdi, [rip + data_2ee038]
	mov rsi, rax
	jmp apply_capped_value_override
	.size override_move_task_value, . - override_move_task_value
.endif

// Unsure: adjusts values and flags of the player's task of type 0x1B5.
.ifndef FROM_C_tune_jump_task_values
	.section .text.tune_jump_task_values,"ax",@progbits
	.globl tune_jump_task_values
	.type tune_jump_task_values,@function
tune_jump_task_values:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 16
	test rdi, rdi
	mov r14d, edx
	sete al
	test rsi, rsi
	sete dl
	or dl, al
	jne .L15ef44
	cmp qword ptr [rdi], GAME_A6269C8
	mov rbx, rdi
	jne .L15ef44
	cmp qword ptr [rbx + 16], rsi
	jne .L15ef44
	mov eax, dword ptr [rbx + 208]
	mov edx, eax
	and edx, 2047
	cmp edx, 437
	jne .L15ef44
	mov rdx, qword ptr [rip + jump_task_address]
	test rdx, rdx
	je .L15eba1
	cmp rdx, rbx
	jne .L15ef44
.L15eba1:
	vmovss xmm4, dword ptr [rbx + 1904]
	vmovss xmm1, dword ptr [rip + movement_data_2ee028]
	mov edx, 1810
	vxorps xmm0, xmm0, xmm0
	bextr eax, eax, edx
	vucomiss xmm1, xmm0
	jne .L15ebc7
	jnp .L15ec12
.L15ebc7:
	test ecx, ecx
	je .L15ebf0
.L15ebcb:
	vmovss xmm2, dword ptr [rbx + 1900]
	vxorps xmm0, xmm0, xmm0
	vucomiss xmm2, xmm0
	jne .L15ebe7
	jp .L15ebe7
	vmovss dword ptr [rbx + 1900], xmm1
.L15ebe7:
	and dword ptr [rip + movement_data_2ee028], 0
	jmp .L15ec16
.L15ebf0:
	cmp eax, 1
	jne .L15ebcb
	cmp dword ptr [rip + data_2edff8], 0
	jne .L15ebcb
	vmovss xmm0, dword ptr [rbx + 1900]
	vxorps xmm2, xmm2, xmm2
	vucomiss xmm0, xmm2
	jne .L15ebcb
	jp .L15ebcb
.L15ec12:
	vmovaps xmm0, xmm1
.L15ec16:
	mov edx, dword ptr [rip + data_2edffc]
	lea r15, [rbx + 2080]
	lea r12, [rbx + 2144]
	test edx, edx
	je .L15ec48
	mov edi, dword ptr [rip + data_2edff8]
	or edi, ecx
	je .L15ecf8
	lock
	or dword ptr [r12], edx
	and dword ptr [rip + data_2edffc], 0
.L15ec48:
	test ecx, ecx
	je .L15ecf8
	cmp dword ptr [rip + int_2ee048], 0
	mov eax, dword ptr [rip + movement_speed_option]
	je .L15ec6c
	test eax, eax
	je .L15ec6c
	lock
	or dword ptr [r12], 128
.L15ec6c:
	and dword ptr [rip + int_2ee048], 0
	test eax, eax
	je .L15eca9
	cmp dword ptr [rip + data_2ee008], 0
	je .L15eca9
	cmp qword ptr [rbx + 1440], rsi
	jne .L15eca9
	lea rsi, [rbx + 1300]
	lea rdi, [rip + block_2ee004]
	push 1
	pop rdx
	vmovss dword ptr [rbp - 36], xmm4
	call apply_capped_value_override
	vmovss xmm4, dword ptr [rbp - 36]
.L15eca9:
	cmp dword ptr [rip + block_2edfe4], 0
	je .L15ecb7
	lock
	and dword ptr [r15], -17
.L15ecb7:
	and dword ptr [rip + block_2edfe4], 0
	cmp dword ptr [rip + movement_speed_option], 0
	je .L15ef44
	vucomiss xmm4, dword ptr [rip + jump_original_value_low]
	jb .L15ef44
	vmovss xmm0, dword ptr [rip + jump_override_value_cap]
	vucomiss xmm0, xmm4
	jbe .L15ef44
	vmovss dword ptr [rbx + 1904], xmm0
	jmp .L15ef44
.L15ecf8:
	mov qword ptr [rip + jump_task_address], rbx
	inc dword ptr [rip + data_2edfd8]
	test r14d, r14d
	je .L15ed56
	vmovss xmm1, dword ptr [rip + jump_original_value_low]
	vucomiss xmm4, xmm1
	jbe .L15ed56
	vmovss xmm3, dword ptr [rip + int_240a00]
	vsubss xmm2, xmm4, xmm1
	vucomiss xmm3, xmm2
	jbe .L15ed56
	mov ecx, dword ptr [rip + movement_speed_option]
	test ecx, ecx
	je .L15ed3e
	vucomiss xmm4, dword ptr [rip + jump_override_value_cap]
	jbe .L15ed46
.L15ed3e:
	vmovss dword ptr [rip + jump_override_value_cap], xmm4
.L15ed46:
	inc ecx
	vmovss dword ptr [rbx + 1904], xmm1
	mov dword ptr [rip + movement_speed_option], ecx
.L15ed56:
	mov dword ptr [rip + data_2edfec], eax
	mov r8d, eax
	mov edi, dword ptr [r12]
	xor r8d, 1
	mov dword ptr [rip + data_2edff0], edi
	mov ecx, dword ptr [rip + movement_speed_mode]
	mov edx, ecx
	xor edx, 10
	or r8d, edx
	jne .L15eeb3
	push 10
	pop rcx
	push 1
	pop rax
	test r14d, r14d
	je .L15eeb3
	cmp dword ptr [rip + movement_speed_option], 0
	je .L15eeb3
	vmovss xmm1, dword ptr [rbx + 1932]
	vbroadcastss xmm2, dword ptr [rip + int_240984]
	vmovss xmm3, dword ptr [rip + int_240664]
	mov r8d, 9999
	vandps xmm2, xmm1, xmm2
	vmulss xmm1, xmm1, dword ptr [rip + int_23fd18]
	vucomiss xmm3, xmm2
	vcvttss2si edx, xmm1
	cmovae r8d, edx
	and edi, 67108993
	mov dword ptr [rip + int_2ee04c], r8d
	xor edi, 67108992
	mov edx, dword ptr [rip + data_2edff8]
	or edi, edx
	jne .L15ee04
	lock
	btr dword ptr [r12], 7
	jae .L15ee04
	mov dword ptr [rip + int_2ee048], 1
.L15ee04:
	vmovss xmm2, dword ptr [rbx + 1884]
	vmovss xmm3, dword ptr [rip + int_240a00]
	vmovss xmm1, dword ptr [rbx + 1900]
	vmulss xmm4, xmm2, dword ptr [rip + int_23fc90]
	vucomiss xmm3, xmm2
	vcvttss2si r8d, xmm4
	push -1
	pop rdi
	vxorps xmm4, xmm4, xmm4
	cmovbe r8d, edi
	vucomiss xmm2, xmm4
	cmovb r8d, edi
	vucomiss xmm0, xmm4
	mov dword ptr [rip + data_2ee020], r8d
	jne .L15ee71
	jp .L15ee71
	vmulss xmm0, xmm1, dword ptr [rip + int_23fc90]
	vucomiss xmm3, xmm1
	vcvttss2si r8d, xmm0
	cmovbe r8d, edi
	vucomiss xmm1, xmm4
	cmovb r8d, edi
	mov dword ptr [rip + block_2ee024], r8d
.L15ee71:
	test edx, edx
	je .L15ef51
.L15ee79:
	movzx edx, byte ptr [rbx + 1332]
	mov dword ptr [rip + data_2ee014], edx
	cmp qword ptr [rbx + 1440], rsi
	jne .L15eeb3
	add rbx, 1300
	lea rdi, [rip + block_2ee004]
	xor edx, edx
	mov rsi, rbx
	call apply_capped_value_override
	mov ecx, dword ptr [rip + movement_speed_mode]
	mov eax, dword ptr [rip + data_2edfec]
.L15eeb3:
	mov edx, ecx
	xor eax, 1
	xor edx, 10
	or eax, edx
	sete al
	jne .L15eece
	cmp dword ptr [rip + data_2edff4], 500
	jg .L15eee1
.L15eece:
	test r14d, r14d
	je .L15ef44
	cmp ecx, 7
	jl .L15ef44
	cmp dword ptr [rip + movement_speed_option], 0
	je .L15ef44
.L15eee1:
	cmp dword ptr [rip + data_2edff8], 0
	sete cl
	and al, cl
	cmp al, 1
	jne .L15ef25
	test byte ptr [rip + movement_data_2edff2], 28
	je .L15ef25
	mov eax, dword ptr [r12]
.L15eefe:
	mov ecx, eax
	and ecx, 4293132287
	lock
	cmpxchg dword ptr [r12], ecx
	jne .L15eefe
	and eax, 1835008
	or eax, dword ptr [rip + data_2edffc]
	mov dword ptr [rip + data_2edffc], eax
	or dword ptr [rip + data_2ee000], eax
.L15ef25:
	mov eax, dword ptr [r15]
	test al, 16
	jne .L15ef3e
	lock
	bts dword ptr [r15], 4
	jb .L15ef3e
	mov dword ptr [rip + block_2edfe4], 1
.L15ef3e:
	inc dword ptr [rip + data_2edfe8]
.L15ef44:
	add rsp, 16
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
.L15ef51:
	cmp dword ptr [rip + data_2edff4], 126
	jl .L15ee79
	vxorps xmm0, xmm0, xmm0
	vucomiss xmm1, xmm0
	jbe .L15ee79
	vmovss xmm0, dword ptr [rip + int_23fd10]
	vucomiss xmm0, xmm1
	jb .L15ee79
	vucomiss xmm0, xmm2
	jb .L15ee79
	vucomiss xmm2, xmm1
	jb .L15ee79
	test byte ptr [r15], 16
	je .L15ee79
	vmovss dword ptr [rip + movement_data_2ee028], xmm1
	mov dword ptr [rbx + 1900], 0
	jmp .L15ee79
	.size tune_jump_task_values, . - tune_jump_task_values
.endif

// Adds horizontal velocity toward a stored direction up to a target speed.
.ifndef FROM_C_accelerate_along_wish_direction
	.section .text.accelerate_along_wish_direction,"ax",@progbits
	.globl accelerate_along_wish_direction
	.type accelerate_along_wish_direction,@function
accelerate_along_wish_direction:
	vxorps xmm1, xmm1, xmm1
	xor eax, eax
	vucomiss xmm0, xmm1
	jbe .L15f00b
	vmovss xmm1, dword ptr [rdi + 4]
	vmovss xmm2, dword ptr [rdi]
	vmovss xmm3, dword ptr [rip + int_2ee068]
	vmulss xmm4, xmm1, dword ptr [rip + int_2ee06c]
	vfmadd231ss xmm4, xmm2, xmm3
	vucomiss xmm4, dword ptr [rip + int_2407e8]
	jb .L15f00b
	vucomiss xmm0, xmm4
	jbe .L15f00b
	vsubss xmm0, xmm0, xmm4
	vfmadd213ss xmm3, xmm0, xmm2
	vmovss dword ptr [rdi], xmm3
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x79,0xb9,0x0d,0x69,0xf0,0x18,0x00
.else
	.byte 0xc4,0xe2,0x79,0xb9,0x0d,0xe0,0xec,0x18,0x00
.endif
	vmovss dword ptr [rdi + 4], xmm1
	push 1
	pop rax
.L15f00b:
	ret
	.size accelerate_along_wish_direction, . - accelerate_along_wish_direction
.endif

// Returns bit 5 of a flags word in the ped's model data, or -1.
.ifndef FROM_C_get_ped_model_flag_bit
	.section .text.get_ped_model_flag_bit,"ax",@progbits
	.globl get_ped_model_flag_bit
	.type get_ped_model_flag_bit,@function
get_ped_model_flag_bit:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov edi, dword ptr [rdi + 156]
	mov eax, GAME_CODE_9875E0
	call rax
	mov rdi, rax
	mov rbx, rax
	call is_valid_pointer
	test eax, eax
	je .L15f03e
	mov eax, 261
	bextr eax, dword ptr [rbx + 520], eax
	jmp .L15f041
.L15f03e:
	push -1
	pop rax
.L15f041:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size get_ped_model_flag_bit, . - get_ped_model_flag_bit
.endif

// Zeroes a value while remembering it, and puts it back later.
.ifndef FROM_C_latch_fall_window_value
	.section .text.latch_fall_window_value,"ax",@progbits
	.globl latch_fall_window_value
	.type latch_fall_window_value,@function
latch_fall_window_value:
	test esi, esi
	vxorps xmm1, xmm1, xmm1
	sete al
	vucomiss xmm0, xmm1
	setbe cl
	or cl, al
	jne .L15f067
	vmovss dword ptr [rdi], xmm0
	and dword ptr [rdx], 0
	push 1
	pop rax
	ret
.L15f067:
	xor eax, eax
	test esi, esi
	je .L15f06e
.L15f06d:
	ret
.L15f06e:
	vmovss xmm2, dword ptr [rdi]
	vucomiss xmm2, xmm1
	jbe .L15f06d
	vmovss dword ptr [rdx], xmm2
	vcmpeqss xmm0, xmm0, xmm1
	and dword ptr [rdi], 0
	vmovd eax, xmm0
	and eax, 1
	ret
	.size latch_fall_window_value, . - latch_fall_window_value
.endif

// Reads an indexed float from the ped model's movement data, default 1.
.ifndef FROM_C_get_movement_data_float
	.section .text.get_movement_data_float,"ax",@progbits
	.globl get_movement_data_float
	.type get_movement_data_float,@function
get_movement_data_float:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov edi, dword ptr [rdi + 156]
	mov eax, GAME_CODE_48DB50
	mov ebx, esi
	call rax
	vmovss xmm0, dword ptr [rip + int_23fd10]
	test rax, rax
	je .L15f0c9
	mov rax, qword ptr [rax + 272]
	test rax, rax
	je .L15f0c9
	mov ecx, ebx
	imul rcx, rcx, 12
	vmovss xmm0, dword ptr [rax + rcx + 228]
.L15f0c9:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size get_movement_data_float, . - get_movement_data_float
.endif

// Replaces a game value with a stored one, or restores it, counting uses.
.ifndef FROM_C_apply_capped_value_override
	.section .text.apply_capped_value_override,"ax",@progbits
	.globl apply_capped_value_override
	.type apply_capped_value_override,@function
apply_capped_value_override:
	vmovss xmm0, dword ptr [rsi]
	test edx, edx
	je .L15f528
	cmp dword ptr [rdi + 4], 0
	je .L15f523
	vucomiss xmm0, dword ptr [rip + jump_original_value_low]
	jne .L15f523
	jp .L15f523
	vmovss xmm0, dword ptr [rdi]
	vmovss dword ptr [rsi], xmm0
.L15f523:
	and dword ptr [rdi + 4], 0
	ret
.L15f528:
	vmovss xmm1, dword ptr [rip + jump_original_value_low]
	vucomiss xmm0, xmm1
	jbe .L15f54f
	vmovss xmm2, dword ptr [rip + jump_override_value_cap]
	vucomiss xmm2, xmm0
	jb .L15f54f
	vmovss dword ptr [rdi], xmm0
	inc dword ptr [rdi + 4]
	vmovss dword ptr [rsi], xmm1
.L15f54f:
	ret
	.size apply_capped_value_override, . - apply_capped_value_override
.endif

// Stores a normalised two dimensional stick direction if it is in range.
.ifndef FROM_C_store_normalized_direction
	.section .text.store_normalized_direction,"ax",@progbits
	.globl store_normalized_direction
	.type store_normalized_direction,@function
store_normalized_direction:
	vmulss xmm2, xmm1, xmm1
	xor eax, eax
	vfmadd231ss xmm2, xmm0, xmm0
	vucomiss xmm2, dword ptr [rip + int_240a60]
	jbe .L160b0b
	vmovss xmm3, dword ptr [rip + int_24033c]
	vucomiss xmm3, xmm2
	jbe .L160b0b
	vsqrtss xmm2, xmm2, xmm2
	vmovss xmm3, dword ptr [rip + int_23fd10]
	vdivss xmm2, xmm3, xmm2
	vmulss xmm0, xmm0, xmm2
	vmulss xmm1, xmm1, xmm2
	vmovss dword ptr [rdi + 12], xmm0
	vmovss dword ptr [rdi + 16], xmm1
	push 1
	pop rax
.L160b0b:
	ret
	.size store_normalized_direction, . - store_normalized_direction
.endif

// Sets an entity's facing and velocity from the given direction.
.ifndef FROM_C_launch_entity_with_velocity
	.section .text.launch_entity_with_velocity,"ax",@progbits
	.globl launch_entity_with_velocity
	.type launch_entity_with_velocity,@function
launch_entity_with_velocity:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 144
	vmovaps xmmword ptr [rbp - 80], xmm1
	vmulss xmm1, xmm1, xmm1
	vmovaps xmmword ptr [rbp - 64], xmm0
	vmovaps xmmword ptr [rbp - 96], xmm2
	vmovups xmm2, xmmword ptr [rdi]
	lea rbx, [rbp - 160]
	vmovss dword ptr [rbp - 20], xmm3
	vfmadd231ss xmm1, xmm0, xmm0
	vsqrtss xmm0, xmm1, xmm1
	vmovaps xmmword ptr [rbx], xmm2
	vxorps xmm2, xmm2, xmm2
	vmovaps xmmword ptr [rbx + 16], xmm2
	vaddss xmm0, xmm0, dword ptr [rip + int_2403c8]
	vmovaps xmmword ptr [rbp - 48], xmm0
	push 2
	pop rdx
	lea r14, [rbp - 128]
	mov edi, NATIVE_ACTIVATE_PHYSICS
	mov rsi, rbx
	mov rcx, r14
	call call_native_guarded
	vmovaps xmm0, xmmword ptr [rbp - 64]
	vbroadcastss xmm1, dword ptr [rbp - 48]
	vinsertps xmm0, xmm0, dword ptr [rbp - 80], 16
	vdivps xmm0, xmm0, xmm1
	vbroadcastss xmm1, dword ptr [rbp - 96]
	vmulps xmm0, xmm1, xmm0
	vmovss xmm1, dword ptr [rbp - 20]
	vmovlps qword ptr [rbx + 16], xmm0
	vmovss dword ptr [rbx + 24], xmm1
	and dword ptr [rbx + 28], 0
	push 4
	pop rdx
	mov edi, NATIVE_SET_ENTITY_VELOCITY
	mov rsi, rbx
	mov rcx, r14
	call call_native_guarded
	add rsp, 144
	pop rbx
	pop r14
	pop rbp
	ret
	.size launch_entity_with_velocity, . - launch_entity_with_velocity
.endif

// Fetches the oldest recorded entry of a history buffer.
.ifndef FROM_C_get_oldest_history_point
	.section .text.get_oldest_history_point,"ax",@progbits
	.globl get_oldest_history_point
	.type get_oldest_history_point,@function
get_oldest_history_point:
	mov esi, dword ptr [rdi + 8212]
	test esi, esi
	je .L165279
	push rbp
	mov rbp, rsp
	sub rsp, 16
	vmovss xmm0, dword ptr [rdi + 8204]
	dec esi
	vmovss dword ptr [rbp - 4], xmm0
	call get_history_entry
	vmovss xmm0, dword ptr [rbp - 4]
	vsubss xmm0, xmm0, dword ptr [rax + 12]
	add rsp, 16
	pop rbp
	ret
.L165279:
	vxorps xmm0, xmm0, xmm0
	ret
	.size get_oldest_history_point, . - get_oldest_history_point
.endif

// Returns the entry a given number of steps back in a 512 ring buffer.
.ifndef FROM_C_get_history_entry
	.section .text.get_history_entry,"ax",@progbits
	.globl get_history_entry
	.type get_history_entry,@function
get_history_entry:
	mov eax, dword ptr [rdi + 8208]
	mov ecx, 512
	sub eax, esi
	add eax, ecx
	cdq
	idiv ecx
	movsxd rax, edx
	shl rax, 4
	add rax, rdi
	ret
	.size get_history_entry, . - get_history_entry
.endif

// Interpolates the recorded position at a time in the past.
.ifndef FROM_C_sample_history_position
	.section .text.sample_history_position,"ax",@progbits
	.globl sample_history_position
	.type sample_history_position,@function
sample_history_position:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov r12d, dword ptr [rdi + 8212]
	test r12d, r12d
	je .L165644
	vmovss xmm1, dword ptr [rdi + 8204]
	vxorps xmm2, xmm2, xmm2
	dec r12d
	mov qword ptr [rbp - 64], rsi
	mov r15, rdi
	lea r14, [rdi + 8192]
	vmaxss xmm0, xmm0, xmm2
	mov esi, r12d
	vsubss xmm0, xmm1, xmm0
	vmovss dword ptr [rbp - 48], xmm0
	call get_history_entry
	vmovss xmm0, dword ptr [rax + 12]
	xor ebx, ebx
	vmovss dword ptr [rbp - 52], xmm0
.L1655aa:
	cmp ebx, r12d
	jge .L1655da
	lea r13d, [rbx + r12]
	mov rdi, r15
	shr r13d
	mov esi, r13d
	call get_history_entry
	vmovss xmm0, dword ptr [rbp - 48]
	vucomiss xmm0, dword ptr [rax + 12]
	jb .L1655d2
	mov r12d, r13d
	jmp .L1655aa
.L1655d2:
	inc r13d
	mov ebx, r13d
	jmp .L1655aa
.L1655da:
	vmovss xmm0, dword ptr [rbp - 48]
	xor r12d, r12d
	mov rdi, r15
	mov esi, ebx
	vucomiss xmm0, dword ptr [rbp - 52]
	setae byte ptr [rbp - 41]
	call get_history_entry
	mov r13, rax
	test ebx, ebx
	je .L16560b
	dec ebx
	mov rdi, r15
	mov esi, ebx
	call get_history_entry
	mov r14, rax
.L16560b:
	vmovss xmm1, dword ptr [rbp - 48]
	vxorps xmm0, xmm0, xmm0
	vucomiss xmm1, dword ptr [rbp - 52]
	jb .L165659
	vmovss xmm1, dword ptr [r14 + 12]
	vmovss xmm2, dword ptr [r13 + 12]
	mov rcx, qword ptr [rbp - 64]
	vucomiss xmm1, xmm2
	jbe .L16565d
	vmovss xmm0, dword ptr [rbp - 48]
	vsubss xmm1, xmm1, xmm2
	vsubss xmm0, xmm0, xmm2
	vdivss xmm0, xmm0, xmm1
	jmp .L16565d
.L165644:
	xor r12d, r12d
.L165647:
	mov eax, r12d
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L165659:
	mov rcx, qword ptr [rbp - 64]
.L16565d:
	mov al, byte ptr [rbp - 41]
	mov r12b, al
	xor eax, eax
.L165665:
	cmp rax, 3
	je .L165647
	vmovss xmm1, dword ptr [r13 + 4*rax]
	vmovss xmm2, dword ptr [r14 + 4*rax]
	vsubss xmm2, xmm2, xmm1
	vfmadd213ss xmm2, xmm0, xmm1
	vmovss dword ptr [rcx + 4*rax], xmm2
	inc rax
	jmp .L165665
	.size sample_history_position, . - sample_history_position
.endif

// Derives horizontal velocity from recorded positions around a time.
.ifndef FROM_C_get_history_velocity
	.section .text.get_history_velocity,"ax",@progbits
	.globl get_history_velocity
	.type get_history_velocity,@function
get_history_velocity:
	cmp dword ptr [rdi + 8212], 0
	je .L16571c
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 32
	vmovss dword ptr [rbp - 36], xmm0
	vaddss xmm0, xmm0, dword ptr [rip + int_240038]
	lea r15, [rbp - 64]
	mov rbx, rsi
	mov r14, rdi
	mov rsi, r15
	call sample_history_position
	vmovss xmm0, dword ptr [rbp - 36]
	lea r12, [rbp - 48]
	mov rdi, r14
	vaddss xmm0, xmm0, dword ptr [rip + int_2407e8]
	mov rsi, r12
	call sample_history_position
	vmovsd xmm0, qword ptr [r12]
	vmovsd xmm1, qword ptr [r15]
	xor eax, eax
	vsubps xmm0, xmm0, xmm1
	vmulps xmm1, xmm0, xmm0
	vmovlps qword ptr [rbx], xmm0
	vmovshdup xmm1, xmm1
	vfmadd231ss xmm1, xmm0, xmm0
	vucomiss xmm1, dword ptr [rip + int_240918]
	seta al
	add rsp, 32
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
.L16571c:
	xor eax, eax
	ret
	.size get_history_velocity, . - get_history_velocity
.endif

// Detects an incoming attack and plays a dodge.
.ifndef FROM_C_update_auto_dodge
	.section .text.update_auto_dodge,"ax",@progbits
	.globl update_auto_dodge
	.type update_auto_dodge,@function
update_auto_dodge:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 184
	mov r14d, edx
	mov qword ptr [rbp - 56], rsi
	mov qword ptr [rbp - 136], rdi
	call get_entity_from_handle
	mov ecx, dword ptr [rip + is_frame_rate_high]
	test r14d, r14d
	mov qword ptr [rbp - 104], rax
	mov r14d, 0
	mov dword ptr [rbp - 116], 2
	setne dl
	test rax, rax
	setne al
	xor r15d, r15d
	and al, dl
	mov dword ptr [rbp - 112], ecx
	cmp al, 1
	jne .L16a3b9
	test dword ptr [rip + game_blocking_state_flags], 40
	sete r14b
.L16a3b9:
	vxorps xmm0, xmm0, xmm0
	lea r13, [rbp - 176]
	vmovss dword ptr [rbp - 68], xmm0
	vmovss xmm0, dword ptr [rip + movement_int_24010c]
	vmovss dword ptr [rbp - 60], xmm0
	push 2
	pop rbx
	vxorps xmm0, xmm0, xmm0
	mov qword ptr [rbp - 96], 0
	mov qword ptr [rbp - 88], 0
	mov dword ptr [rbp - 72], 0
	mov dword ptr [rbp - 48], 0
	mov qword ptr [rbp - 128], 0
	mov qword ptr [rbp - 80], 0
	vmovss dword ptr [rbp - 64], xmm0
.L16a410:
	cmp r15d, 600
	setb al
	test r14b, al
	je .L16a627
	mov edi, r15d
	vzeroupper
	call get_ped_by_pool_index
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [rbp - 224], ymm0
	test rax, rax
	je .L16a488
	mov r12, rax
	cmp rax, qword ptr [rbp - 104]
	je .L16a488
	cmp byte ptr [r12 + 48], 3
	jne .L16a488
	mov rsi, qword ptr [rbp - 56]
	mov rdi, r12
	lea rdx, [rbp - 156]
	vzeroupper
	call get_squared_distance_to_entity
	vucomiss xmm0, dword ptr [rip + int_23fea4]
	ja .L16a488
	mov rdi, r12
	call is_ped_safe_to_use
	test eax, eax
	je .L16a488
	mov rdi, r12
	call is_entity_owned_by_online
	test eax, eax
	je .L16a48d
.L16a488:
	inc r15d
	jmp .L16a410
.L16a48d:
	mov rdi, r12
	call get_motion_node_data
	test rax, rax
	je .L16a488
	mov edx, dword ptr [rax + 120]
	test edx, 67108872
	jne .L16a4b6
	xor esi, esi
	test edx, 50331728
	jne .L16a4c9
	cmp word ptr [rax + 112], 0
	je .L16a4c9
.L16a4b6:
	mov ecx, edx
	mov esi, 0
	and ecx, 67108896
	cmp ecx, 1
	adc esi, 1
.L16a4c9:
	lea rcx, [rip + movement_data_2c9050]
	cmp dword ptr [rcx], 0
	setne cl
	and edx, 67108896
	cmp edx, 67108864
	sete dl
	test esi, esi
	je .L16a488
	mov byte ptr [rbp - 41], dl
	mov dword ptr [rbp - 108], esi
	mov rdi, r12
	mov rsi, r13
	lea rdx, [rbp - 116]
	mov byte ptr [rbp - 42], cl
	mov qword ptr [rbp - 184], rax
	call get_entity_handle_limited
	test eax, eax
	je .L16a488
	mov edi, NATIVE_IS_PED_HUMAN
	lea rsi, [rbp - 176]
	mov edx, ebx
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	test al, 1
	je .L16a488
	mov edi, NATIVE_GET_MELEE_TARGET_FOR_PED
	lea rsi, [rbp - 176]
	push 2
	pop rdx
	lea rcx, [rbp - 224]
	call call_native_with_result
	lea rdi, [rbp - 224]
	call get_entity_from_handle
	cmp rax, qword ptr [rbp - 104]
	jne .L16a488
	mov dl, byte ptr [rbp - 42]
	and dl, byte ptr [rbp - 41]
	mov eax, edx
	xor al, 1
	cmp dword ptr [rbp - 108], 2
	setne cl
	test cl, al
	jne .L16a61c
	mov rax, qword ptr [rbp - 56]
	vmovss xmm1, dword ptr [rbp - 152]
	vmovss xmm0, dword ptr [rbp - 156]
	vmovss xmm3, dword ptr [rbp - 60]
	vsubss xmm1, xmm1, dword ptr [rax + 4]
	vsubss xmm0, xmm0, dword ptr [rax]
	vmulss xmm2, xmm1, xmm1
	vfmadd231ss xmm2, xmm0, xmm0
	vucomiss xmm3, xmm2
	jbe .L16a61c
	vmovss xmm3, dword ptr [rbp - 148]
	vmovss xmm4, dword ptr [rip + int_240244]
	vsubss xmm3, xmm3, dword ptr [rax + 8]
	vmulss xmm3, xmm3, xmm3
	vucomiss xmm4, xmm3
	push 1
	pop rax
	mov dword ptr [rbp - 48], eax
	jbe .L16a488
	movzx eax, dl
	mov rsi, qword ptr [rbp - 176]
	mov rdx, qword ptr [rbp - 168]
	mov dword ptr [rbp - 72], eax
	mov qword ptr [rbp - 88], rsi
	mov qword ptr [rbp - 96], rdx
	push 1
	pop rax
	mov rcx, qword ptr [rbp - 184]
	mov dword ptr [rbp - 48], eax
	vmovss dword ptr [rbp - 60], xmm2
	vmovss dword ptr [rbp - 68], xmm1
	vmovss dword ptr [rbp - 64], xmm0
	mov qword ptr [rbp - 80], r12
	mov qword ptr [rbp - 128], rcx
	jmp .L16a488
.L16a61c:
	push 1
	pop rax
	mov dword ptr [rbp - 48], eax
	jmp .L16a488
.L16a627:
	cmp qword ptr [rbp - 80], 0
	mov rax, qword ptr [rbp - 96]
	mov rcx, qword ptr [rbp - 88]
	mov qword ptr [rbp - 216], rax
	mov qword ptr [rbp - 224], rcx
	je .L16a65d
	mov rdi, qword ptr [rbp - 136]
	mov esi, dword ptr [rbp - 72]
	vzeroupper
	call is_ped_free_to_act
	test eax, eax
	sete al
	jmp .L16a65f
.L16a65d:
	mov al, 1
.L16a65f:
	cmp dword ptr [rbp - 112], 0
	mov ecx, dword ptr [rip + menu_frame_counter]
	setne r13b
	push 10
	pop rdx
	cmp dword ptr [rbp - 48], 0
	shlx edx, edx, r13d
	je .L16a686
	mov dword ptr [rip + movement_int_2f1b28], ecx
	push 1
	pop rsi
	jmp .L16a694
.L16a686:
	mov edi, ecx
	sub edi, dword ptr [rip + movement_int_2f1b28]
	xor esi, esi
	cmp edi, edx
	jb .L16a69a
.L16a694:
	mov dword ptr [rip + int_2f1b34], esi
.L16a69a:
	test al, al
	jne .L16a6b4
	mov eax, dword ptr [rip + auto_dodge_count]
	test eax, eax
	je .L16a6ca
	mov esi, ecx
	sub esi, dword ptr [rip + auto_dodge_started_at]
	cmp esi, edx
	jae .L16a6ca
.L16a6b4:
	and r14b, byte ptr [rip + int_2f1b34]
	movzx eax, r14b
	mov dword ptr [rip + int_2f1b38], eax
	jmp .L16a872
.L16a6ca:
	and r14b, byte ptr [rip + int_2f1b34]
	mov dword ptr [rip + auto_dodge_started_at], ecx
	inc eax
	mov dword ptr [rip + auto_dodge_count], eax
	movzx ecx, r14b
	mov dword ptr [rip + int_2f1b38], ecx
	push 5
	pop rcx
	xor edx, edx
	lea rdi, [rbp - 144]
	lea r14, [rip + data_27b650]
	xor r15d, r15d
	div ecx
	vsqrtss xmm0, xmm15, dword ptr [rbp - 60]
	imul rax, rdx, 12
	add r14, rax
	vmovss dword ptr [rbp - 56], xmm0
	vzeroupper
	call get_player_facing_direction
	test eax, eax
	je .L16a74e
	vmovss xmm0, dword ptr [rbp - 68]
	vmovss xmm1, dword ptr [rbp - 64]
	vmulss xmm0, xmm0, dword ptr [rbp - 140]
	vfmadd231ss xmm0, xmm1, dword ptr [rbp - 144]
	vmovss xmm1, dword ptr [rbp - 56]
	vmulss xmm1, xmm1, dword ptr [rip + int_240138]
	vucomiss xmm1, xmm0
	seta r15b
.L16a74e:
	mov rsi, qword ptr [rbp - 80]
	lea rdi, [rbp - 224]
	mov rdx, r14
	call insert_clip_into_network
	mov ebx, eax
	test eax, eax
	je .L16a799
	test r15b, r15b
	je .L16a799
	vmovd xmm0, dword ptr [rbp - 64]
	vmovss xmm1, dword ptr [rbp - 68]
	call compute_atan2
	vmovd ecx, xmm0
	push 3
	pop rdx
	mov rsi, qword ptr [rbp - 136]
	mov edi, NATIVE_SET_ENTITY_HEADING
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
.L16a799:
	mov eax, dword ptr [rip + int_2f1ad0]
	xor ecx, ecx
	cmp eax, 39
	jg .L16a7aa
	mov ecx, dword ptr [r14 + 4]
.L16a7aa:
	vmovss xmm0, dword ptr [rbp - 56]
	mov rdx, qword ptr [rbp - 88]
	mov rsi, qword ptr [rbp - 96]
	mov dword ptr [rip + movement_int_2f1b20], ecx
	mov qword ptr [rip + movement_long_2f1b08], rdx
	mov qword ptr [rip + movement_long_2f1b10], rsi
	test ecx, ecx
	je .L16a872
	inc eax
	cmp dword ptr [rbp - 72], 0
	mov edx, dword ptr [rip + auto_dodge_count]
	movzx ecx, r15b
	lea r12, [rip + data_25d10b]
	mov dword ptr [rip + int_2f1ad0], eax
	mov rax, qword ptr [rbp - 128]
	mov dword ptr [rbp - 96], ecx
	lea rcx, [rip + aBlow]
	mov dword ptr [rbp - 88], edx
	cmove r12, rcx
	test rax, rax
	je .L16a813
	mov eax, dword ptr [rax + 16]
	mov qword ptr [rbp - 80], rax
	jmp .L16a81b
.L16a813:
	mov qword ptr [rbp - 80], 0
.L16a81b:
	vmulss xmm0, xmm0, dword ptr [rip + int_240a00]
	mov eax, dword ptr [r14]
	mov r14d, dword ptr [r14 + 8]
	xor esi, esi
	xor edx, edx
	mov qword ptr [rbp - 56], rax
	mov eax, GAME_CODE_1A66760
	mov edi, r14d
	vcvttss2si r15d, xmm0
	call rax
	mov esi, dword ptr [rbp - 88]
	mov rcx, qword ptr [rbp - 80]
	mov r9d, dword ptr [rbp - 96]
	mov r10d, eax
	lea rdi, [rip + aAutoDodgeUSXDC]
	mov rdx, r12
	mov r8d, r15d
	xor eax, eax
	and r10d, 1
	push r10
	push r14
	push qword ptr [rbp - 56]
	push rbx
	call write_log_line
	add rsp, 32
.L16a872:
	mov eax, dword ptr [rip + menu_frame_counter]
	cmp dword ptr [rip + movement_int_2f1b20], 0
	je .L16a924
	cmp qword ptr [rbp - 104], 0
	je .L16a924
	sub eax, dword ptr [rip + auto_dodge_started_at]
	shrx r14d, eax, r13d
	test r14d, r14d
	je .L16a924
	mov rdi, qword ptr [rbp - 104]
	vzeroupper
	call get_motion_node_data
	mov rbx, rax
	test rax, rax
	je .L16a8bd
	mov eax, dword ptr [rbx + 16]
	jmp .L16a8bf
.L16a8bd:
	xor eax, eax
.L16a8bf:
	cmp eax, dword ptr [rip + movement_int_2f1b20]
	je .L16a8cd
	cmp r14d, 9
	jb .L16a924
.L16a8cd:
	mov r15d, dword ptr [rip + auto_dodge_count]
	lea rdi, [rip + movement_long_2f1b08]
	call get_entity_from_handle
	mov rdi, rax
	call get_motion_node_data
	test rax, rax
	je .L16a8f2
	mov ecx, dword ptr [rax + 16]
	jmp .L16a8f4
.L16a8f2:
	xor ecx, ecx
.L16a8f4:
	test rbx, rbx
	je .L16a903
	mov r8d, dword ptr [rbx + 16]
	mov r9d, dword ptr [rbx + 120]
	jmp .L16a909
.L16a903:
	xor r8d, r8d
	xor r9d, r9d
.L16a909:
	lea rdi, [rip + aAutoDodgeUFram]
	mov esi, r15d
	mov edx, r14d
	xor eax, eax
	call write_log_line
	and dword ptr [rip + movement_int_2f1b20], 0
.L16a924:
	add rsp, 184
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
	.size update_auto_dodge, . - update_auto_dodge
.endif

// Smooths the arm offsets used while diving.
.ifndef FROM_C_update_dive_arm_offsets
	.section .text.update_dive_arm_offsets,"ax",@progbits
	.globl update_dive_arm_offsets
	.type update_dive_arm_offsets,@function
update_dive_arm_offsets:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 80
	mov eax, dword ptr [rip + dive_state]
	mov r14d, esi
	mov rbx, rdi
	vxorps xmm1, xmm1, xmm1
	test eax, eax
	sete cl
	jne .L185cfe
	vxorps xmm0, xmm0, xmm0
	jmp .L185d0e
.L185cfe:
	vmovss xmm0, dword ptr [rip + int_240470]
	vsubss xmm0, xmm0, dword ptr [rip + dive_animation_phase]
.L185d0e:
	cmp eax, 4
	setge al
	or cl, al
	jne .L185d3f
	vmovss dword ptr [rbp - 20], xmm0
	vmovss xmm0, dword ptr [rip + movement_data_2f41f8]
	vdivss xmm0, xmm0, dword ptr [rip + int_240680]
	call smoothstep_dive
	vmulss xmm1, xmm0, dword ptr [rip + int_23ffdc]
	vmovss xmm0, dword ptr [rbp - 20]
.L185d3f:
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x79,0xb9,0x0d,0xd4,0xab,0x0b,0x00
.else
	.byte 0xc4,0xe2,0x79,0xb9,0x0d,0x56,0xac,0x0b,0x00
.endif
	vmulss xmm0, xmm0, dword ptr [rip + movement_int_23fc70]
	vmovss dword ptr [rbp - 40], xmm1
	vmovss dword ptr [rbp - 36], xmm0
	test r14d, r14d
	je .L185e29
	vucomiss xmm1, dword ptr [rip + int_2403e8]
	jbe .L185e29
	lea rdi, [rbp - 32]
	lea rsi, [rbp - 52]
	vmovss dword ptr [rbp - 20], xmm1
	call get_camera_position_rotation
	vmovss xmm1, dword ptr [rbp - 20]
	vmovss xmm0, dword ptr [rip + dive_aim_offsets]
	xor eax, eax
	vaddss xmm1, xmm1, dword ptr [rip + int_2407e0]
.L185d9a:
	cmp rax, 3
	je .L185dc7
	vmovss xmm2, dword ptr [rbp + 4*rax - 52]
	vmovss xmm3, dword ptr [rbp + 4*rax - 32]
	vfmadd231ss xmm3, xmm2, xmm0
	vmovss dword ptr [rbp + 4*rax - 32], xmm3
	vfnmadd231ss xmm3, xmm1, xmm2
	vmovss dword ptr [rbp + 4*rax - 92], xmm3
	inc rax
	jmp .L185d9a
.L185dc7:
	lea rdi, [rbp - 32]
	lea rsi, [rbp - 92]
	push 19
	pop rdx
	lea r8, [rbp - 80]
	mov rcx, rbx
	xor r9d, r9d
	call cast_ray
	test eax, eax
	je .L185e29
	vmovss xmm1, dword ptr [rbp - 28]
	vmovss xmm0, dword ptr [rbp - 32]
	vsubss xmm1, xmm1, dword ptr [rbp - 76]
	vsubss xmm0, xmm0, dword ptr [rbp - 80]
	vmulss xmm1, xmm1, dword ptr [rbp - 48]
	vfmadd231ss xmm1, xmm0, dword ptr [rbp - 52]
	vmovss xmm0, dword ptr [rbp - 24]
	vsubss xmm0, xmm0, dword ptr [rbp - 72]
	vfmadd132ss xmm0, xmm1, dword ptr [rbp - 44]
	vaddss xmm0, xmm0, dword ptr [rip + int_240848]
	vxorps xmm1, xmm1, xmm1
	vmaxss xmm0, xmm0, xmm1
	vmovss dword ptr [rbp - 40], xmm0
.L185e29:
	xor eax, eax
	lea rcx, [rip + dive_state]
	lea rdx, [rip + movement_data_244430]
.L185e39:
	cmp rax, 2
	je .L185e73
	vmovss xmm0, dword ptr [rbp + 4*rax - 40]
	vmovss xmm1, dword ptr [rcx + 4*rax + 152]
	xor esi, esi
	cmp dword ptr [rip + is_frame_rate_high], 0
	sete sil
	vsubss xmm0, xmm0, xmm1
	vfmadd132ss xmm0, xmm1, dword ptr [rdx + 4*rsi]
	vmovss dword ptr [rcx + 4*rax + 152], xmm0
	inc rax
	jmp .L185e39
.L185e73:
	add rsp, 80
	pop rbx
	pop r14
	pop rbp
	ret
	.size update_dive_arm_offsets, . - update_dive_arm_offsets
.endif

// Stops the dive animation, restores state and logs the result.
.ifndef FROM_C_end_dive
	.section .text.end_dive,"ax",@progbits
	.globl end_dive
	.type end_dive,@function
end_dive:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov r8d, dword ptr [rip + dive_animation_name_id]
	mov ebx, edi
	test r8, r8
	je .L185eb0
	mov ecx, dword ptr [rip + dive_animation_dictionary]
	lea rsi, [rip + diving_ped]
	push 5
	pop rdx
	mov edi, NATIVE_STOP_ANIM_TASK
	mov r9d, 1045220557
	call call_native_int
.L185eb0:
	lea rdi, [rip + diving_ped]
	call get_entity_from_handle
	test rax, rax
	je .L185efb
	cmp dword ptr [rip + dive_shot_count], 0
	je .L185efb
	lea rdi, [rip + diving_ped]
	call get_entity_from_handle
	mov rdi, rax
	call get_weapon_flags_pointer
	test rax, rax
	je .L185efb
	movzx ecx, word ptr [rax]
	mov edx, dword ptr [rip + dive_shot_count]
	and ecx, -25
	lea edx, [8*rdx - 8]
	or edx, ecx
	mov word ptr [rax], dx
.L185efb:
	and dword ptr [rip + dive_shot_count], 0
	cmp dword ptr [rip + dive_focus_drain_state], 0
	je .L185f19
	lea rdi, [rip + diving_ped]
	xor esi, esi
	call manage_focus_meter
.L185f19:
	cmp dword ptr [rip + dive_time_scale_divisor], 0
	je .L185f29
	xor edi, edi
	call set_dive_slow_motion
.L185f29:
	cmp ebx, 7
	jne .L185f5a
	vmovss xmm1, dword ptr [rip + dive_speed]
	vmovss xmm2, dword ptr [rip + dive_progress_values]
	lea rdi, [rip + diving_ped]
	vmulss xmm0, xmm1, dword ptr [rip + dive_direction]
	vmulss xmm1, xmm1, dword ptr [rip + movement_data_2f4224]
	call set_entity_velocity_14ed36
.L185f5a:
	vmovss xmm0, dword ptr [rip + movement_data_2f41dc]
	mov r11d, dword ptr [rip + int_2cd9dc]
	mov edx, dword ptr [rip + dive_state]
	mov r9d, dword ptr [rip + long_2cd9d4]
	mov r10d, dword ptr [rip + data_2cd9d8]
	lea rdi, [rip + aDiveEndDStateD]
	mov esi, ebx
	xor eax, eax
	vmulss xmm0, xmm0, dword ptr [rip + int_23fc90]
	vcvttss2si ecx, xmm0
	vmovss xmm0, dword ptr [rip + movement_data_2f41f0]
	vmulss xmm0, xmm0, dword ptr [rip + int_240a00]
	vcvttss2si r8d, xmm0
	push r11
	push r10
	call write_log_line
	pop rax
	pop rcx
	mov qword ptr [rip + dive_pose_skeleton], 0
	lea rdi, [rip + movement_data_2f42f0]
	mov edx, 192
	xor esi, esi
	and dword ptr [rip + int_2cd9dc], 0
	and dword ptr [rip + dive_state], 0
	and qword ptr [rip + long_2cd9d4], 0
	and dword ptr [rip + dive_animation_name_id], 0
	mov eax, dword ptr [rip + menu_frame_counter]
	mov dword ptr [rip + movement_int_2f4278], eax
	and dword ptr [rip + dive_entry_flat_speed], 0
	add rsp, 8
	pop rbx
	pop rbp
	jmp memset
	.size end_dive, . - end_dive
.endif

// Lowers the focus meter while diving and ends focus when empty.
.ifndef FROM_C_drain_focus_during_dive
	.section .text.drain_focus_during_dive,"ax",@progbits
	.globl drain_focus_during_dive
	.type drain_focus_during_dive,@function
drain_focus_during_dive:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 16
	lea rdx, [rbp - 40]
	lea rsi, [rbp - 44]
	mov rbx, rdi
	and dword ptr [rdx], 0
	call find_focus_meter
	mov r14d, eax
	test eax, eax
	js .L18604f
	mov ecx, r14d
	push 3
	pop rdx
	mov edi, NATIVE_GET_PLAYER_SPECIAL_ABILITY_METER
	mov rsi, rbx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	vmovd xmm0, eax
	jmp .L186053
.L18604f:
	vpxor xmm0, xmm0, xmm0
.L186053:
	xor r15d, r15d
	cmp dword ptr [rip + is_frame_rate_high], 0
	sete r12b
	test r14d, r14d
	js .L186082
	mov esi, r14d
	mov rdi, rbx
	vmovd dword ptr [rbp - 36], xmm0
	xor esi, 1
	call is_focus_meter_active
	vmovd xmm0, dword ptr [rbp - 36]
	test eax, eax
	je .L1860e8
.L186082:
	mov r15b, r12b
	lea rax, [rip + data_2438b8]
	vxorps xmm2, xmm2, xmm2
	vsubss xmm0, xmm0, dword ptr [rax + 4*r15]
	vucomiss xmm0, xmm2
	jbe .L1860d2
	vmovss xmm1, dword ptr [rbp - 40]
	vucomiss xmm1, xmm2
	jbe .L1860d2
	vdivss xmm0, xmm0, xmm1
	movsxd rcx, r14d
	vmovd r8d, xmm0
	push 4
	pop rdx
	mov edi, NATIVE_SET_PLAYER_SPECIAL_ABILITY_METER
	mov rsi, rbx
	xor r9d, r9d
	add rsp, 16
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	jmp call_native_int
.L1860d2:
	mov rdi, rbx
	xor esi, esi
	add rsp, 16
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	jmp manage_focus_meter
.L1860e8:
	and dword ptr [rip + dive_focus_drain_state], 0
	add rsp, 16
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size drain_focus_during_dive, . - drain_focus_during_dive
.endif

// Checks the weapon's type allows aiming during a dive.
.ifndef FROM_C_is_dive_weapon_allowed
	.section .text.is_dive_weapon_allowed,"ax",@progbits
	.globl is_dive_weapon_allowed
	.type is_dive_weapon_allowed,@function
is_dive_weapon_allowed:
	push rbp
	mov rbp, rsp
	call get_weapon_type_flags
	xor ecx, ecx
	test al, 19
	sete cl
	mov eax, ecx
	pop rbp
	ret
	.size is_dive_weapon_allowed, . - is_dive_weapon_allowed
.endif

// Computes the body rotation toward the camera's aim point.
.ifndef FROM_C_compute_dive_aim_rotation
	.section .text.compute_dive_aim_rotation,"ax",@progbits
	.globl compute_dive_aim_rotation
	.type compute_dive_aim_rotation,@function
compute_dive_aim_rotation:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 144
	vmovss dword ptr [rbp - 48], xmm0
	mov rbx, rsi
	mov r14, rdi
	vxorps xmm0, xmm0, xmm0
	lea rdi, [rbp - 72]
	lea rsi, [rbp - 120]
	vmovss dword ptr [rbp - 32], xmm1
	vmovaps xmmword ptr [rbp - 144], xmm0
	call get_camera_position_rotation
	vxorps xmm0, xmm0, xmm0
	xor eax, eax
.L18614d:
	cmp rax, 3
	je .L18616a
	vmovss xmm1, dword ptr [rbx + 4*rax]
	vsubss xmm1, xmm1, dword ptr [rbp + 4*rax - 72]
	vfmadd231ss xmm0, xmm1, dword ptr [rbp + 4*rax - 120]
	inc rax
	jmp .L18614d
.L18616a:
	vmovss xmm1, dword ptr [rip + int_23fe10]
	vxorps xmm2, xmm2, xmm2
	xor eax, eax
	vminss xmm1, xmm1, xmm0
	vcmpltss xmm0, xmm0, xmm2
	vandnps xmm0, xmm0, xmm1
	vmovss xmm1, dword ptr [rip + int_240a00]
.L18618d:
	cmp rax, 3
	je .L1861c1
	vmovss xmm2, dword ptr [rbp + 4*rax - 72]
	vmovss xmm3, dword ptr [rbp + 4*rax - 120]
	vmovaps xmm4, xmm0
	vfmadd213ss xmm4, xmm3, xmm2
	vfmadd231ss xmm2, xmm3, xmm1
	vmovss dword ptr [rbp + 4*rax - 156], xmm4
	vmovss dword ptr [rbp + 4*rax - 60], xmm2
	inc rax
	jmp .L18618d
.L1861c1:
	lea rdi, [rbp - 156]
	lea rsi, [rbp - 60]
	push 31
	pop rdx
	lea r8, [rbp - 144]
	mov rcx, r14
	xor r9d, r9d
	call cast_ray
	vmovss xmm0, dword ptr [rip + int_240238]
	vmovss xmm5, dword ptr [rbp - 48]
	vmovaps xmm1, xmm0
	test eax, eax
	je .L186225
	vxorps xmm1, xmm1, xmm1
	xor eax, eax
.L1861fc:
	cmp rax, 3
	je .L186221
	vmovss xmm2, dword ptr [rbp + 4*rax - 144]
	vmovss dword ptr [rbp + 4*rax - 60], xmm2
	vsubss xmm2, xmm2, dword ptr [rbp + 4*rax - 72]
	inc rax
	vfmadd231ss xmm1, xmm2, xmm2
	jmp .L1861fc
.L186221:
	vsqrtss xmm1, xmm1, xmm1
.L186225:
	vminss xmm0, xmm0, xmm1
	vcmpltss xmm1, xmm1, dword ptr [rip + int_2405d4]
	vbroadcastss xmm2, dword ptr [rip + int_2405d4]
	mov eax, dword ptr [rbp - 52]
	mov rcx, qword ptr [rbp - 60]
	mov dword ptr [rip + movement_int_2f42e4], eax
	mov qword ptr [rip + movement_long_2f42dc], rcx
	vblendvps xmm0, xmm0, xmm2, xmm1
	vmovss xmm1, dword ptr [rip + dive_aim_rotation_weight]
	vxorps xmm2, xmm2, xmm2
	vucomiss xmm1, xmm2
	jbe .L186292
	vsubss xmm3, xmm0, xmm1
	vmovss xmm0, dword ptr [rbp - 32]
	vmovss xmm4, dword ptr [rip + int_23fd10]
	vmulss xmm0, xmm0, dword ptr [rip + int_23fd18]
	vminss xmm4, xmm4, xmm0
	vcmpltss xmm0, xmm0, xmm2
	vandnps xmm0, xmm0, xmm4
	vfmadd213ss xmm0, xmm3, xmm1
.L186292:
	xor eax, eax
	vmovss dword ptr [rip + dive_aim_rotation_weight], xmm0
.L18629c:
	cmp rax, 12
	je .L1862ce
	vmovaps xmm1, xmm5
	cmp rax, 8
	je .L1862b1
	vmovss xmm1, dword ptr [rbx + rax]
.L1862b1:
	vmovss xmm2, dword ptr [rbp + rax - 120]
	vfmadd213ss xmm2, xmm0, dword ptr [rbp + rax - 72]
	vsubss xmm1, xmm2, xmm1
	vmovss dword ptr [rbp + rax - 108], xmm1
	add rax, 4
	jmp .L18629c
.L1862ce:
	vmovss xmm2, dword ptr [rbp - 108]
	vbroadcastss xmm0, dword ptr [rip + int_2402b4]
	vmovss xmm1, dword ptr [rbp - 104]
	vxorps xmm0, xmm2, xmm0
	vmovaps xmmword ptr [rbp - 48], xmm2
	vmovss dword ptr [rbp - 96], xmm1
	call atan2_approx
	vmulss xmm0, xmm0, dword ptr [rip + int_240138]
	vmovss xmm1, dword ptr [rbp - 96]
	vmovaps xmm2, xmmword ptr [rbp - 48]
	vmulss xmm1, xmm1, xmm1
	vmovss dword ptr [rbp - 32], xmm0
	vmovss xmm0, dword ptr [rbp - 100]
	vfmadd231ss xmm1, xmm2, xmm2
	vsqrtss xmm1, xmm1, xmm1
	call atan2_approx
	vmulss xmm0, xmm0, dword ptr [rip + int_240138]
	vmovss dword ptr [rbp - 48], xmm0
	vmovss xmm0, dword ptr [rbp - 32]
	call sine_wrapped
	vmovaps xmmword ptr [rbp - 96], xmm0
	vmovss xmm0, dword ptr [rbp - 32]
	call cos_approx
	vmovaps xmm1, xmmword ptr [rbp - 96]
	vinsertps xmm0, xmm1, xmm0, 28
	vxorps xmm1, xmm1, xmm1
	vmovlhps xmm0, xmm1, xmm0
	vmovaps xmmword ptr [rbp - 32], xmm0
	vmovss xmm0, dword ptr [rbp - 48]
	call sine_wrapped
	vmovaps xmmword ptr [rbp - 96], xmm0
	vmovss xmm0, dword ptr [rbp - 48]
	call cos_approx
	vmovaps xmm1, xmmword ptr [rbp - 96]
	vinsertps xmm1, xmm1, xmm0, 54
	vmovaps xmm0, xmmword ptr [rbp - 32]
	call multiply_quaternions
	vmovaps xmmword ptr [rip + movement_block_2f42b0], xmm0
	add rsp, 144
	pop rbx
	pop r14
	pop rbp
	ret
	.size compute_dive_aim_rotation, . - compute_dive_aim_rotation
.endif

// Fires the held weapon at the aim point while diving.
.ifndef FROM_C_fire_weapon_during_dive
	.section .text.fire_weapon_during_dive,"ax",@progbits
	.globl fire_weapon_during_dive
	.type fire_weapon_during_dive,@function
fire_weapon_during_dive:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 72
	mov rbx, rdi
	mov edi, dword ptr [rip + dive_weapon_hash]
	mov r15d, edx
	mov r14d, esi
	call find_weapon_index
	test eax, eax
	js .L1863e5
	mov eax, eax
	lea rcx, [rip + data_26f930]
	imul rax, rax, 28
	mov eax, dword ptr [rax + rcx + 24]
	mov ecx, 148
	bt ecx, eax
	setae al
	jmp .L1863e7
.L1863e5:
	mov al, 1
.L1863e7:
	bt r15d, 9
	jae .L1863fa
	mov ecx, dword ptr [rip + menu_frame_counter]
	mov dword ptr [rip + dive_last_shot_at], ecx
.L1863fa:
	shr r14d, 9
	xor al, 1
	test r14b, al
	jne .L18641c
	mov eax, dword ptr [rip + dive_last_shot_at]
	test eax, eax
	je .L186486
	mov ecx, dword ptr [rip + menu_frame_counter]
	sub ecx, eax
	cmp ecx, 7
	ja .L186486
.L18641c:
	push 2
	pop rdx
	mov edi, NATIVE_IS_PED_WEAPON_READY_TO_SHOOT
	mov rsi, rbx
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	test al, 1
	je .L186486
	vmovups xmm0, xmmword ptr [rbx]
	vmovaps ymm3, ymmword ptr [rip + movement_block_244dc0]
	vmovss xmm2, dword ptr [rip + movement_int_2f42e4]
	vmovsd xmm1, qword ptr [rip + movement_long_2f42dc]
	lea rsi, [rbp - 96]
	vmovaps xmmword ptr [rsi], xmm0
	vmovups ymmword ptr [rsi + 32], ymm3
	vmovsd qword ptr [rsi + 16], xmm1
	vmovss dword ptr [rsi + 24], xmm2
	and dword ptr [rsi + 28], 0
	push 8
	pop rdx
	mov edi, NATIVE_SHOOT_TRIGGER_AT_COORDS
	vzeroupper
	call call_native_no_result_buffer
	and dword ptr [rip + dive_last_shot_at], 0
.L186486:
	add rsp, 72
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size fire_weapon_during_dive, . - fire_weapon_during_dive
.endif

// Turns the left stick into a world direction relative to the camera.
.ifndef FROM_C_get_stick_direction_in_world
	.section .text.get_stick_direction_in_world,"ax",@progbits
	.globl get_stick_direction_in_world
	.type get_stick_direction_in_world,@function
get_stick_direction_in_world:
	movzx ecx, byte ptr [rip + left_stick_x]
	movzx eax, byte ptr [rip + left_stick_y]
	vmovss xmm2, dword ptr [GAME_DC26980]
	vmovss xmm3, dword ptr [GAME_DC26984]
	vmovss xmm1, dword ptr [rip + int_2403e8]
	vmulss xmm0, xmm3, xmm3
	vfmadd231ss xmm0, xmm2, xmm2
	vsqrtss xmm4, xmm0, xmm0
	vxorps xmm0, xmm0, xmm0
	vucomiss xmm1, xmm4
	ja .L18656b
	vmovss xmm5, dword ptr [rip + int_2403d8]
	add ecx, -128
	vinsertps xmm3, xmm2, xmm3, 16
	vbroadcastss xmm4, xmm4
	vcvtsi2ss xmm0, xmm15, ecx
	mov ecx, 128
	sub ecx, eax
	vdivss xmm1, xmm0, xmm5
	vcvtsi2ss xmm0, xmm15, ecx
	vdivss xmm6, xmm0, xmm5
	vmulss xmm0, xmm6, xmm6
	vfmadd231ss xmm0, xmm1, xmm1
	vsqrtss xmm5, xmm0, xmm0
	vmovss xmm0, dword ptr [rip + int_2407e0]
	vucomiss xmm0, xmm5
	vcmpltss xmm0, xmm5, xmm0
	vandnps xmm0, xmm0, xmm5
	ja .L18652b
	vdivss xmm2, xmm6, xmm5
	jmp .L186533
.L18652b:
	vmovss xmm2, dword ptr [rip + int_23fd10]
.L186533:
	vdivps xmm3, xmm3, xmm4
	vxorps xmm4, xmm4, xmm4
	ja .L186541
	vdivss xmm4, xmm1, xmm5
.L186541:
	vbroadcastss xmm1, dword ptr [rip + int_2402b4]
	vshufps xmm5, xmm3, xmm3, 225
	vbroadcastss xmm2, xmm2
	vxorps xmm1, xmm4, xmm1
	vinsertps xmm1, xmm4, xmm1, 28
	vmulps xmm1, xmm5, xmm1
	vfmadd213ps xmm2, xmm3, xmm1
	vmovlps qword ptr [rdi], xmm2
.L18656b:
	ret
	.size get_stick_direction_in_world, . - get_stick_direction_in_world
.endif

// Turns the dive heading toward a target with a limited step.
.ifndef FROM_C_turn_dive_heading
	.section .text.turn_dive_heading,"ax",@progbits
	.globl turn_dive_heading
	.type turn_dive_heading,@function
turn_dive_heading:
	push rbp
	mov rbp, rsp
	sub rsp, 32
	vmovss xmm2, dword ptr [rip + dive_heading]
	vmovaps xmmword ptr [rbp - 32], xmm1
	vsubss xmm0, xmm0, xmm2
	vmovss dword ptr [rbp - 4], xmm2
	call wrap_angle_radians_18665d
	vbroadcastss xmm1, dword ptr [rip + int_2402b4]
	vmovaps xmm2, xmmword ptr [rbp - 32]
	vxorps xmm1, xmm2, xmm1
	vminss xmm2, xmm2, xmm0
	vcmpltss xmm0, xmm0, xmm1
	vblendvps xmm0, xmm2, xmm1, xmm0
	vaddss xmm0, xmm0, dword ptr [rbp - 4]
	call wrap_angle_radians_18665d
	vmovss dword ptr [rip + dive_heading], xmm0
	add rsp, 32
	pop rbp
	ret
	.size turn_dive_heading, . - turn_dive_heading
.endif

// Advances timing and pose values for the current dive phase.
.ifndef FROM_C_update_dive_animation_phase
	.section .text.update_dive_animation_phase,"ax",@progbits
	.globl update_dive_animation_phase
	.type update_dive_animation_phase,@function
update_dive_animation_phase:
	push rbp
	mov rbp, rsp
	sub rsp, 64
	vmovss dword ptr [rbp - 4], xmm3
	vmovsd xmm3, qword ptr [rip + movement_data_2f41d8]
	vmovss dword ptr [rbp - 20], xmm2
	vmovss dword ptr [rbp - 8], xmm1
	vbroadcastss xmm1, xmm0
	vmovaps xmmword ptr [rbp - 48], xmm0
	vaddps xmm1, xmm1, xmm3
	vmovshdup xmm0, xmm1
	vdivss xmm0, xmm0, dword ptr [rip + int_240674]
	vmovaps xmmword ptr [rbp - 64], xmm1
	vmovlps qword ptr [rip + movement_data_2f41d8], xmm1
	call smoothstep_dive
	vmovss dword ptr [rip + dive_blend_weights], xmm0
	mov eax, dword ptr [rip + dive_state]
	cmp eax, 3
	je .L18693a
	cmp eax, 2
	je .L186848
	cmp eax, 1
	jne .L1869de
	vmovss xmm1, dword ptr [rip + dive_entry_speed]
	vmovss xmm0, dword ptr [rip + movement_data_2f41e8]
	vmovss xmm2, dword ptr [rip + int_24033c]
	vmovaps xmm3, xmmword ptr [rbp - 48]
	vxorps xmm5, xmm5, xmm5
	vmovss xmm6, dword ptr [rip + int_240400]
	vmulss xmm1, xmm1, xmm1
	vfmsub231ss xmm1, xmm0, xmm0
	vdivss xmm1, xmm1, dword ptr [rip + int_24005c]
	vmaxss xmm1, xmm1, xmm2
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x61,0xa9,0x0d,0x41,0xda,0x16,0x00
.else
	.byte 0xc4,0xe2,0x61,0xa9,0x0d,0x4b,0xd6,0x16,0x00
.endif
	vminss xmm0, xmm0, xmm1
	vmovss dword ptr [rip + dive_speed], xmm0
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x79,0xa9,0x1d,0x3c,0xda,0x16,0x00
.else
	.byte 0xc4,0xe2,0x79,0xa9,0x1d,0x46,0xd6,0x16,0x00
.endif
	vmovss xmm0, dword ptr [rip + int_2408c0]
	vdivss xmm1, xmm3, xmm0
	vmovss dword ptr [rip + movement_data_2f41f0], xmm3
	vmovss xmm3, dword ptr [rip + int_23fd10]
	vminss xmm4, xmm3, xmm1
	vcmpltss xmm1, xmm1, xmm5
	vandnps xmm1, xmm1, xmm4
	vmulss xmm2, xmm1, xmm2
	vsubss xmm4, xmm3, xmm1
	vmulss xmm5, xmm1, xmm1
	vucomiss xmm1, xmm3
	vmulss xmm2, xmm2, xmm4
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x69,0xa9,0x35,0x76,0x9c,0x0b,0x00
.else
	.byte 0xc4,0xe2,0x69,0xa9,0x35,0xfc,0x9c,0x0b,0x00
.endif
	vmulss xmm0, xmm5, xmm0
	vmulss xmm0, xmm0, dword ptr [rip + int_2408d8]
	vfmadd231ss xmm0, xmm6, xmm6
	vsqrtss xmm0, xmm0, xmm0
	vmovss dword ptr [rip + dive_animation_phase], xmm0
	vmulss xmm0, xmm1, dword ptr [rip + int_23fe90]
	vmulss xmm0, xmm1, xmm0
	vmovss dword ptr [rip + movement_data_2f41f8], xmm0
	jb .L1869de
	vmovss xmm0, dword ptr [rip + movement_data_2f41ec]
	vmovss dword ptr [rip + dive_progress_values], xmm0
	push 2
	jmp .L18692f
.L186848:
	vmovss xmm0, dword ptr [rip + dive_speed]
	vmovaps xmm1, xmmword ptr [rbp - 48]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x71,0xa9,0x05,0x92,0xd9,0x16,0x00
.else
	.byte 0xc4,0xe2,0x71,0xa9,0x05,0x9c,0xd5,0x16,0x00
.endif
	vmovss dword ptr [rip + movement_data_2f41f0], xmm0
	vmulss xmm0, xmm1, dword ptr [rip + int_24034c]
	vmovss xmm2, dword ptr [rip + dive_progress_values]
	vmulss xmm0, xmm0, xmm1
	vfmsub231ss xmm0, xmm2, xmm1
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x71,0xb9,0x15,0xec,0x9e,0x0b,0x00
.else
	.byte 0xc4,0xe2,0x71,0xb9,0x15,0x6e,0x9f,0x0b,0x00
.endif
	vaddss xmm0, xmm0, dword ptr [rip + dive_animation_phase]
	vmovss dword ptr [rip + dive_animation_phase], xmm0
	vmovss dword ptr [rbp - 12], xmm0
	vmovss dword ptr [rip + dive_progress_values], xmm2
	vmovss dword ptr [rbp - 48], xmm2
	vmovss xmm1, dword ptr [rip + movement_data_2f4200]
	vmovss dword ptr [rbp - 16], xmm1
	vmovss xmm0, dword ptr [rbp - 4]
	vaddss xmm0, xmm0, dword ptr [rip + movement_int_23ffb4]
	vsubss xmm0, xmm0, xmm1
	vmovss dword ptr [rbp - 4], xmm0
	vmovaps xmm0, xmmword ptr [rbp - 64]
	vaddss xmm0, xmm0, dword ptr [rip + int_240af0]
	vdivss xmm0, xmm0, dword ptr [rip + int_2407e0]
	call smoothstep_dive
	vmovss xmm1, dword ptr [rbp - 16]
	vfmadd132ss xmm0, xmm1, dword ptr [rbp - 4]
	vmovss xmm1, dword ptr [rbp - 8]
	vmovss dword ptr [rip + movement_data_2f41f8], xmm0
	vxorps xmm0, xmm0, xmm0
	vucomiss xmm0, dword ptr [rbp - 48]
	jbe .L1869de
	vsubss xmm0, xmm1, dword ptr [rbp - 20]
	vucomiss xmm0, dword ptr [rbp - 12]
	jb .L1869de
	vmovss dword ptr [rip + dive_animation_phase], xmm1
	and dword ptr [rip + dive_progress_values], 0
	push 3
.L18692f:
	pop rdi
	add rsp, 64
	pop rbp
	jmp set_dive_state
.L18693a:
	vmovss xmm0, dword ptr [rip + dive_entry_speed]
	vmovss xmm1, dword ptr [rip + int_2403e8]
	vmovaps xmm3, xmmword ptr [rbp - 48]
	vmovss xmm4, dword ptr [rip + int_23fd10]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x79,0xa9,0x0d,0x7c,0x96,0x0b,0x00
.else
	.byte 0xc4,0xe2,0x79,0xa9,0x0d,0x02,0x97,0x0b,0x00
.endif
	vmulss xmm0, xmm0, xmm0
	vaddss xmm1, xmm1, xmm1
	vdivss xmm0, xmm0, xmm1
	vxorps xmm1, xmm1, xmm1
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x61,0xad,0x05,0x67,0xd8,0x16,0x00
.else
	.byte 0xc4,0xe2,0x61,0xad,0x05,0x71,0xd4,0x16,0x00
.endif
	vmaxss xmm0, xmm0, xmm1
	vmovss dword ptr [rip + dive_speed], xmm0
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x61,0xa9,0x05,0x62,0xd8,0x16,0x00
.else
	.byte 0xc4,0xe2,0x61,0xa9,0x05,0x6c,0xd4,0x16,0x00
.endif
	vmulss xmm3, xmm3, dword ptr [rip + int_240a0c]
	vminss xmm4, xmm4, xmm3
	vcmpltss xmm1, xmm3, xmm1
	vandnps xmm1, xmm1, xmm4
	vmovss dword ptr [rip + movement_data_2f41f0], xmm0
	vmovss xmm0, dword ptr [rbp - 8]
	vmovss dword ptr [rip + dive_animation_phase], xmm0
	vmovss xmm0, dword ptr [rbp - 4]
	vaddss xmm0, xmm0, dword ptr [rip + movement_int_23ffb4]
	vmovss xmm2, dword ptr [rip + movement_data_2f41f8]
	vsubss xmm0, xmm0, xmm2
	vfmadd213ss xmm1, xmm0, xmm2
	vmovss dword ptr [rip + movement_data_2f41f8], xmm1
.L1869de:
	add rsp, 64
	pop rbp
	ret
	.size update_dive_animation_phase, . - update_dive_animation_phase
.endif

// Moves the diving player along the path and detects what it hits.
.ifndef FROM_C_move_dive_with_collision
	.section .text.move_dive_with_collision,"ax",@progbits
	.globl move_dive_with_collision
	.type move_dive_with_collision,@function
move_dive_with_collision:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 104
	vmovss dword ptr [rbp - 44], xmm0
	vmulss xmm0, xmm0, dword ptr [rip + dive_speed]
	xor r15d, r15d
	lea r12, [rbp - 80]
	mov dword ptr [rbp - 60], esi
	vmovss dword ptr [rbp - 64], xmm1
	mov qword ptr [rbp - 56], rdi
	vmovaps xmmword ptr [rbp - 144], xmm0
	vaddss xmm0, xmm2, xmm0
	vbroadcastss xmm0, xmm0
	vmovaps xmmword ptr [rbp - 112], xmm0
	push 19
	pop r13
	lea r14, [rbp - 128]
.L186a33:
	test r15d, r15d
	je .L186a5c
	cmp r15d, 2
	je .L186ae4
	vmovss xmm0, dword ptr [rip + dive_current_height]
	vsubss xmm0, xmm0, dword ptr [rip + dive_ground_height]
	vaddss xmm0, xmm0, dword ptr [rip + int_23fd10]
	jmp .L186a69
.L186a5c:
	vmovss xmm0, dword ptr [rbp - 64]
	vaddss xmm0, xmm0, dword ptr [rip + dive_height_above_start]
.L186a69:
	vmovsd xmm1, qword ptr [rip + movement_data_2f4228]
	vmovsd xmm2, qword ptr [rip + dive_direction]
	mov rcx, qword ptr [rbp - 56]
	lea rdi, [rbp - 96]
	mov rsi, r12
	mov edx, r13d
	mov r8, r14
	xor r9d, r9d
	xor ebx, ebx
	vfmadd132ps xmm2, xmm1, xmmword ptr [rbp - 112]
	vmovsd qword ptr [rbp - 96], xmm1
	vmovss dword ptr [rbp - 88], xmm0
	vmovlps qword ptr [rbp - 80], xmm2
	vmovss dword ptr [rbp - 72], xmm0
	call cast_ray
	vmovss xmm0, dword ptr [rip + raycast_hit_position_z]
	inc r15d
	test eax, eax
	je .L186a33
	vmovss xmm1, dword ptr [rip + int_23ff64]
	vucomiss xmm1, xmm0
	jbe .L186a33
.L186ad3:
	mov eax, ebx
	add rsp, 104
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L186ae4:
	vmovsd xmm0, qword ptr [rip + movement_data_2f4228]
	vmovsd xmm1, qword ptr [rip + dive_direction]
	vbroadcastss xmm2, dword ptr [rbp - 144]
	mov r14d, dword ptr [rbp - 60]
	xor eax, eax
	lea rcx, [rip + movement_data_244438]
	lea rdi, [rbp - 96]
	lea rsi, [rbp - 80]
	test r14d, r14d
	sete al
	shl eax, 2
	vfmadd213ps xmm2, xmm1, xmm0
	vmovss xmm0, dword ptr [rip + dive_height_above_start]
	vaddss xmm1, xmm0, dword ptr [rax + rcx]
	lea rcx, [rip + movement_data_242d98]
	vsubss xmm0, xmm0, dword ptr [rax + rcx]
	vmovlps qword ptr [rdi], xmm2
	vmovlps qword ptr [rsi], xmm2
	vmovaps xmmword ptr [rbp - 112], xmm2
	vmovss dword ptr [rdi + 8], xmm1
	vmovss dword ptr [rsi + 8], xmm0
	push 19
	pop rdx
	mov rcx, qword ptr [rbp - 56]
	lea r8, [rbp - 128]
	xor r9d, r9d
	call cast_ray
	push 2
	pop rcx
	test eax, eax
	je .L186c1f
	vmovss xmm0, dword ptr [rip + raycast_hit_position_z]
	vmovss xmm1, dword ptr [rip + int_2407e0]
	vucomiss xmm1, xmm0
	jae .L186c26
	vmovss xmm3, dword ptr [rip + movement_data_2d9754]
	vmovss xmm2, dword ptr [rip + raycast_hit_position_xy]
	vmovss xmm4, dword ptr [rip + int_23fd10]
	vxorps xmm5, xmm5, xmm5
	vmovss xmm1, dword ptr [rbp - 120]
	vmulss xmm3, xmm3, dword ptr [rip + movement_data_2f4224]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x69,0xb9,0x1d,0x66,0xd6,0x16,0x00
.else
	.byte 0xc4,0xe2,0x69,0xb9,0x1d,0x70,0xd2,0x16,0x00
.endif
	vmovss xmm2, dword ptr [rip + int_24099c]
	vdivss xmm0, xmm3, xmm0
	vbroadcastss xmm3, dword ptr [rip + int_240474]
	vminss xmm2, xmm2, xmm0
	vcmpltss xmm0, xmm0, dword ptr [rip + int_240474]
	vblendvps xmm0, xmm2, xmm3, xmm0
	vmovss xmm3, dword ptr [rbp - 44]
	vmovss xmm2, dword ptr [rip + movement_data_2f4240]
	vmulss xmm3, xmm3, dword ptr [rip + int_23fd18]
	vsubss xmm0, xmm0, xmm2
	vminss xmm4, xmm4, xmm3
	vcmpltss xmm3, xmm3, xmm5
	vandnps xmm3, xmm3, xmm4
	vfmadd213ss xmm3, xmm0, xmm2
	vmovss dword ptr [rip + movement_data_2f4240], xmm3
	vmovss xmm0, dword ptr [rip + dive_height_above_start]
	jmp .L186c36
.L186c1f:
	mov ebx, ecx
	jmp .L186ad3
.L186c26:
	vmovss xmm0, dword ptr [rip + dive_height_above_start]
	vsubss xmm1, xmm0, dword ptr [rip + dive_height_correction]
.L186c36:
	vaddss xmm2, xmm0, dword ptr [rip + int_24091c]
	xor ebx, ebx
	vucomiss xmm1, xmm2
	ja .L186ad3
	vaddss xmm2, xmm0, dword ptr [rip + int_2403ec]
	vucomiss xmm2, xmm1
	jbe .L186c71
	mov ebx, ecx
	test r14d, r14d
	je .L186ad3
	vsubss xmm1, xmm0, xmm1
	vmovss dword ptr [rip + dive_height_correction], xmm1
	jmp .L186caf
.L186c71:
	vsubss xmm2, xmm1, xmm0
	vmovss xmm1, dword ptr [rbp - 44]
	and dword ptr [rip + dive_height_correction], 0
	vmulss xmm3, xmm1, dword ptr [rip + int_240040]
	vmovss xmm1, dword ptr [rip + int_23fd10]
	vminss xmm4, xmm1, xmm3
	vxorps xmm1, xmm1, xmm1
	vcmpltss xmm3, xmm3, xmm1
	vandnps xmm3, xmm3, xmm4
	vfmadd231ss xmm0, xmm2, xmm3
	vmovss dword ptr [rip + dive_height_above_start], xmm0
.L186caf:
	vmovaps xmm2, xmmword ptr [rbp - 112]
	vmovlps qword ptr [rip + movement_data_2f4228], xmm2
	vxorps xmm2, xmm2, xmm2
	vmovss xmm3, dword ptr [rip + dive_ground_height]
	vucomiss xmm1, xmm2
	jbe .L186cea
	vaddss xmm2, xmm0, dword ptr [rip + dive_animation_phase]
	vsubss xmm0, xmm0, xmm1
	vaddss xmm0, xmm0, xmm3
	vucomiss xmm2, xmm0
	ja .L186cf2
	vmovaps xmm2, xmm0
	jmp .L186cf2
.L186cea:
	vsubss xmm0, xmm0, xmm1
	vaddss xmm2, xmm0, xmm3
.L186cf2:
	vmovss dword ptr [rip + dive_current_height], xmm2
	lea rcx, [rip + movement_data_2f4228]
	push 8
	pop rdx
	push 1
	pop r8
	mov rsi, qword ptr [rbp - 56]
	mov edi, NATIVE_SET_ENTITY_COORDS_NO_OFFSET
	xor r9d, r9d
	call call_native_with_position
	push 1
	pop rbx
	jmp .L186ad3
	.size move_dive_with_collision, . - move_dive_with_collision
.endif

// Changes the dive state and saves the current values.
.ifndef FROM_C_set_dive_state
	.section .text.set_dive_state,"ax",@progbits
	.globl set_dive_state
	.type set_dive_state,@function
set_dive_state:
	mov dword ptr [rip + dive_state], edi
	and dword ptr [rip + movement_data_2f41d8], 0
	vmovsd xmm0, qword ptr [rip + dive_animation_phase]
	vmovsd qword ptr [rip + dive_previous_phase], xmm0
	vmovss xmm0, dword ptr [rip + dive_speed]
	vmovss dword ptr [rip + dive_entry_speed], xmm0
	ret
	.size set_dive_state, . - set_dive_state
.endif

// Fills the parameters and calls the play animation task.
.ifndef FROM_C_play_dive_animation
	.section .text.play_dive_animation,"ax",@progbits
	.globl play_dive_animation
	.type play_dive_animation,@function
play_dive_animation:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 40
	vmovups xmm1, xmmword ptr [rdi]
	mov ebx, edx
	mov r14d, esi
	lea r15, [rbp - 64]
	lea rdi, [rip + movement_data_2f4870]
	mov edx, 152
	xor esi, esi
	vmovss dword ptr [rbp - 28], xmm0
	vmovaps xmmword ptr [r15], xmm1
	mov qword ptr [r15 + 16], rdi
	call memset
	vmovss xmm0, dword ptr [rbp - 28]
	vmovsd xmm2, qword ptr [rip + movement_long_240e50]
	vmovsd xmm1, qword ptr [rip + movement_long_2424e0]
	mov dword ptr [rip + movement_int_2f4878], r14d
	mov dword ptr [rip + movement_int_2f487c], ebx
	vmovss dword ptr [rip + movement_int_2f4880], xmm0
	vmovsd qword ptr [rip + movement_long_2f4884], xmm2
	and dword ptr [rip + movement_int_2f488c], 0
	mov dword ptr [rip + movement_int_2f48c0], 1048576000
	vmovsd qword ptr [rip + movement_long_2f4890], xmm1
	or dword ptr [rip + movement_int_2f4898], -1
	mov qword ptr [rip + movement_long_2f48a8], 2
	mov qword ptr [rip + movement_long_2f48b0], 1
	push 3
	pop rdx
	mov edi, NATIVE_PLAY_ENTITY_SCRIPTED_ANIM
	mov rsi, r15
	call call_native_no_result_buffer
	add rsp, 40
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size play_dive_animation, . - play_dive_animation
.endif

// Stores a weight, a value and the start frame.
.ifndef FROM_C_set_dive_blend_value
	.section .text.set_dive_blend_value,"ax",@progbits
	.globl set_dive_blend_value
	.type set_dive_blend_value,@function
set_dive_blend_value:
	xor eax, eax
	vxorps xmm1, xmm1, xmm1
	test edi, edi
	je .L186e52
	vmovss xmm1, dword ptr [rip + int_23ff64]
.L186e52:
	vmovss dword ptr [rip + dive_blend_value], xmm1
	vmovss dword ptr [rip + movement_int_2f42d8], xmm0
	je .L186e6a
	mov eax, dword ptr [rip + menu_frame_counter]
.L186e6a:
	mov dword ptr [rip + dive_blend_set_at], eax
	ret
	.size set_dive_blend_value, . - set_dive_blend_value
.endif

// Advances flight, landing and state changes of the dive.
.ifndef FROM_C_update_dive_physics
	.section .text.update_dive_physics,"ax",@progbits
	.globl update_dive_physics
	.type update_dive_physics,@function
update_dive_physics:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 88
	vmovaps xmm5, xmm0
	vmovsd xmm0, qword ptr [rip + movement_data_2f41d8]
	vbroadcastss xmm6, xmm5
	vaddps xmm0, xmm6, xmm0
	vmovlps qword ptr [rip + movement_data_2f41d8], xmm0
	mov ebx, dword ptr [rip + dive_state]
	cmp ebx, 7
	jne .L186fb8
	vmulss xmm2, xmm5, dword ptr [rip + int_2405d4]
	vmovss xmm6, dword ptr [rip + dive_speed]
	vmovss xmm3, dword ptr [rip + int_23fd10]
	vdivss xmm0, xmm0, dword ptr [rip + int_23ff88]
	vsubss xmm1, xmm4, xmm6
	vxorps xmm4, xmm4, xmm4
	vminss xmm3, xmm3, xmm2
	vcmpltss xmm2, xmm2, xmm4
	vandnps xmm2, xmm2, xmm3
	vfmadd213ss xmm2, xmm1, xmm6
	vmovss xmm1, dword ptr [rip + int_240470]
	vmovss dword ptr [rip + dive_speed], xmm2
	vmovss dword ptr [rbp - 32], xmm0
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x51,0xa9,0x15,0xf2,0xd2,0x16,0x00
.else
	.byte 0xc4,0xe2,0x51,0xa9,0x15,0xfc,0xce,0x16,0x00
.endif
	vmovss dword ptr [rip + movement_data_2f41f0], xmm2
	vmovss xmm2, dword ptr [rip + dive_previous_phase]
	vsubss xmm1, xmm1, xmm2
	vmovss dword ptr [rbp - 16], xmm2
	vmovss dword ptr [rbp - 12], xmm1
	call smoothstep_dive
	vmovss xmm1, dword ptr [rbp - 16]
	vfmadd132ss xmm0, xmm1, dword ptr [rbp - 12]
	vmovss dword ptr [rip + dive_animation_phase], xmm0
	vmovss xmm0, dword ptr [rip + movement_data_2f4200]
	vmovss dword ptr [rbp - 12], xmm0
	vmovss xmm0, dword ptr [rbp - 32]
	vmulss xmm0, xmm0, dword ptr [rip + int_240680]
	call smoothstep_dive
	vmovss xmm1, dword ptr [rip + int_23fd10]
	vsubss xmm0, xmm1, xmm0
	vmulss xmm0, xmm0, dword ptr [rbp - 12]
	vmovss dword ptr [rip + movement_data_2f41f8], xmm0
	vmovss xmm0, dword ptr [rbp - 32]
	vaddss xmm0, xmm0, dword ptr [rip + int_23fc9c]
	vdivss xmm0, xmm0, dword ptr [rip + int_2403d4]
	call smoothstep_dive
	vmovss xmm1, dword ptr [rip + int_23fd10]
	vmovss xmm2, dword ptr [rbp - 32]
	xor eax, eax
	vsubss xmm0, xmm1, xmm0
	vucomiss xmm2, xmm1
	vmovss dword ptr [rip + dive_blend_weights], xmm0
	push 7
	pop rcx
	cmovae ecx, eax
	mov dword ptr [rip + dive_state], ecx
.L186fb1:
	add rsp, 88
	pop rbx
	pop rbp
	ret
.L186fb8:
	vaddss xmm4, xmm3, dword ptr [rip + int_23fd10]
	vmovaps xmmword ptr [rbp - 80], xmm0
	vmovss xmm0, dword ptr [rip + dive_entry_speed]
	vmaxss xmm0, xmm0, xmm4
	vmovss dword ptr [rbp - 64], xmm0
	vmovaps xmm0, xmm2
	vmovss dword ptr [rbp - 36], xmm2
	vmovaps xmmword ptr [rbp - 32], xmm5
	vmovss dword ptr [rbp - 12], xmm1
	vmovss dword ptr [rbp - 16], xmm3
	call sine_wrapped
	vmovss xmm1, dword ptr [rbp - 64]
	vmovss xmm2, dword ptr [rbp - 12]
	vmovaps xmm3, xmmword ptr [rbp - 32]
	vsubss xmm1, xmm1, dword ptr [rbp - 16]
	vmulss xmm2, xmm2, dword ptr [rip + int_23fc50]
	vdivss xmm1, xmm1, xmm2
	vxorps xmm2, xmm2, xmm2
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x79,0xbb,0x0d,0x6c,0x92,0x0b,0x00
.else
	.byte 0xc4,0xe2,0x79,0xbb,0x0d,0xf2,0x92,0x0b,0x00
.endif
	vmovss xmm0, dword ptr [rip + int_240a0c]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x61,0xa9,0x0d,0xaf,0xd1,0x16,0x00
.else
	.byte 0xc4,0xe2,0x61,0xa9,0x0d,0xb9,0xcd,0x16,0x00
.endif
	vminss xmm0, xmm0, xmm1
	vcmpltss xmm1, xmm1, xmm2
	vandnps xmm0, xmm1, xmm0
	vmovaps xmm1, xmm3
	vmovss dword ptr [rip + dive_speed], xmm0
	vmovaps xmmword ptr [rbp - 96], xmm0
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x79,0xa9,0x0d,0x98,0xd1,0x16,0x00
.else
	.byte 0xc4,0xe2,0x79,0xa9,0x0d,0xa2,0xcd,0x16,0x00
.endif
	vmovaps xmmword ptr [rbp - 32], xmm1
	vmovss dword ptr [rip + movement_data_2f41f0], xmm1
	vmovshdup xmm0, xmmword ptr [rbp - 80]
	vmovaps xmmword ptr [rbp - 64], xmm0
	vdivss xmm0, xmm0, dword ptr [rip + int_240810]
	call smoothstep_dive
	vmovss dword ptr [rbp - 40], xmm0
	vmovaps xmm0, xmmword ptr [rbp - 64]
	vdivss xmm0, xmm0, dword ptr [rip + int_2405f8]
	call smoothstep_dive
	vmovss dword ptr [rip + dive_blend_weights], xmm0
	vmovss xmm0, dword ptr [rip + movement_int_240b40]
	vmovss xmm1, dword ptr [rbp - 40]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x71,0xa9,0x05,0xbf,0x93,0x0b,0x00
.else
	.byte 0xc4,0xe2,0x71,0xa9,0x05,0x45,0x94,0x0b,0x00
.endif
	vmulss xmm1, xmm1, dword ptr [rip + int_23fe90]
	vmovss dword ptr [rip + dive_animation_phase], xmm0
	vmovss dword ptr [rip + movement_data_2f41f8], xmm1
	cmp ebx, 5
	jne .L1870ee
	vmovaps xmm0, xmmword ptr [rbp - 80]
	vucomiss xmm0, dword ptr [rip + int_240810]
	jb .L1870ee
	vmovss xmm2, dword ptr [rbp - 12]
	mov dword ptr [rip + dive_state], 6
	jmp .L1870fc
.L1870ee:
	vmovss xmm2, dword ptr [rbp - 12]
	cmp ebx, 6
	jne .L186fb1
.L1870fc:
	vmovss xmm0, dword ptr [rbp - 16]
	vucomiss xmm0, dword ptr [rbp - 96]
	jae .L187147
	vmulss xmm0, xmm2, dword ptr [rip + int_2403a0]
	vmovss xmm1, dword ptr [rbp - 36]
	vcmpltss xmm1, xmm1, dword ptr [rip + int_240070]
	vcmpltss xmm0, xmm0, dword ptr [rbp - 32]
	vandps xmm0, xmm1, xmm0
	vmovd eax, xmm0
	test al, 1
	jne .L187147
	vmulss xmm0, xmm2, dword ptr [rip + int_2408a0]
	vmovaps xmm1, xmmword ptr [rbp - 64]
	vucomiss xmm1, xmm0
	jbe .L186fb1
.L187147:
	push 7
	pop rdi
	add rsp, 88
	pop rbx
	pop rbp
	jmp set_dive_state
	.size update_dive_physics, . - update_dive_physics
.endif

// Activates or releases the focus meter for slow motion and logs it.
.ifndef FROM_C_manage_focus_meter
	.section .text.manage_focus_meter,"ax",@progbits
	.globl manage_focus_meter
	.type manage_focus_meter,@function
manage_focus_meter:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov r15d, esi
	lea rsi, [rbp - 48]
	lea rdx, [rbp - 52]
	mov rbx, rdi
	and dword ptr [rsi], 0
	call find_focus_meter
	test eax, eax
	js .L187209
	mov esi, dword ptr [rip + dive_focus_drain_state]
	test r15d, r15d
	mov r14d, eax
	sete al
	test esi, esi
	setne cl
	or cl, al
	je .L1871ec
	test esi, esi
	setne al
	test r15d, r15d
	sete cl
	and cl, al
	cmp cl, 1
	jne .L187209
	dec esi
	mov rdi, rbx
	xor esi, r14d
	call is_focus_meter_active
	test eax, eax
	je .L1871e3
	mov eax, dword ptr [rip + dive_focus_drain_state]
	dec eax
	xor eax, r14d
	movsxd rcx, eax
	push 4
	pop rdx
	mov edi, NATIVE_SPECIAL_ABILITY_DEACTIVATE
	mov rsi, rbx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
.L1871e3:
	and dword ptr [rip + dive_focus_drain_state], 0
	jmp .L187209
.L1871ec:
	mov rdi, rbx
	xor esi, esi
	call is_focus_meter_active
	test eax, eax
	jne .L187209
	push 1
	pop rsi
	mov rdi, rbx
	call is_focus_meter_active
	test eax, eax
	je .L187218
.L187209:
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L187218:
	xor r13d, r13d
	mov ecx, r14d
	push 3
	pop r15
	mov edi, NATIVE_GET_PLAYER_SPECIAL_ABILITY_METER
	mov rsi, rbx
	mov edx, r15d
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	mov dword ptr [rbp - 44], eax
	mov eax, dword ptr [rip + dive_focus_drain_state]
.L187241:
	cmp r13d, 1
	ja .L187295
	test eax, eax
	jne .L187295
	vmovss xmm0, dword ptr [rbp - 44]
	vucomiss xmm0, dword ptr [rip + int_240234]
	jbe .L187295
	mov r12d, r13d
	mov edi, NATIVE_SPECIAL_ABILITY_ACTIVATE
	mov rsi, rbx
	mov edx, r15d
	xor r8d, r8d
	xor r9d, r9d
	xor r12d, r14d
	mov rcx, r12
	call call_native_int
	mov rdi, rbx
	mov esi, r12d
	call is_focus_meter_active
	inc r13d
	test eax, eax
	cmovne eax, r13d
	mov dword ptr [rip + dive_focus_drain_state], eax
	jmp .L187241
.L187295:
	vcvttss2si esi, dword ptr [rbp - 44]
	vcvttss2si edx, dword ptr [rbp - 48]
	mov ecx, eax
	lea rdi, [rip + aDiveFocusMeter]
	xor eax, eax
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp write_log_line
	.size manage_focus_meter, . - manage_focus_meter
.endif

// Applies force to peds swept by the dive and logs the speed.
.ifndef FROM_C_knock_down_peds_in_dive
	.section .text.knock_down_peds_in_dive,"ax",@progbits
	.globl knock_down_peds_in_dive
	.type knock_down_peds_in_dive,@function
knock_down_peds_in_dive:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 264
	mov qword ptr [rbp - 56], rdi
	mov edi, GAME_B4F6398
	mov r14, rsi
	call read_game_global_pointer
	mov dword ptr [rbp - 44], 2
	mov qword ptr [rbp - 72], rax
	test rax, rax
	je .L18762e
	push 2
	pop rax
	lea r15, [rip + dive_state]
	xor ebx, ebx
.L187392:
	cmp ebx, 599
	ja .L18762e
	test eax, eax
	je .L18762e
	mov edi, ebx
	call get_ped_by_pool_index
	mov r12, rax
	test rax, rax
	je .L1873c7
	mov r13d, 0
	cmp r12, r14
	je .L1873ca
	mov r13, qword ptr [r12 + 32]
	jmp .L1873ca
.L1873c7:
	xor r13d, r13d
.L1873ca:
	mov rdi, r13
	call is_valid_pointer
	test eax, eax
	je .L1874dc
	cmp dword ptr [r13 + 612], 4138141302
	jne .L1874dc
	mov rdi, r12
	lea rsi, [rip + movement_data_2f4228]
	lea rdx, [rbp - 84]
	call get_squared_distance_to_entity
	vucomiss xmm0, dword ptr [rip + int_2405d4]
	ja .L1874dc
	mov eax, dword ptr [r12 + 156]
	mov rcx, qword ptr [rbp - 72]
	and eax, 131071
	cmp byte ptr [rcx + rax], 4
	ja .L1874dc
	vmovss xmm0, dword ptr [rbp - 84]
	vmovss xmm1, dword ptr [rbp - 80]
	vmovss xmm3, dword ptr [rip + dive_direction]
	vmovss xmm4, dword ptr [rip + movement_data_2f4224]
	xor r13d, r13d
	vsubss xmm2, xmm0, dword ptr [rip + movement_data_2f4228]
	vsubss xmm0, xmm1, dword ptr [rip + movement_data_2f422c]
	vmulss xmm1, xmm0, xmm4
	vmulss xmm0, xmm0, xmm3
	vfmadd231ss xmm1, xmm2, xmm3
	vfmsub231ss xmm0, xmm2, xmm4
.L187466:
	cmp r13, 192
	je .L187487
	mov rax, qword ptr [r13 + r15 + 304]
	cmp rax, r12
	je .L187487
	test rax, rax
	je .L187487
	add r13, 32
	jmp .L187466
.L187487:
	vmovss xmm2, dword ptr [rip + int_23fd90]
	vucomiss xmm2, xmm1
	ja .L1874dc
	vmovss xmm2, dword ptr [rip + dive_speed]
	vmovss xmm3, dword ptr [rip + int_23fd1c]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x61,0x99,0x15,0xc2,0x8b,0x0b,0x00
.else
	.byte 0xc4,0xe2,0x61,0x99,0x15,0x48,0x8c,0x0b,0x00
.endif
	vucomiss xmm1, xmm2
	ja .L1874dc
	cmp r13, 192
	vmulss xmm0, xmm0, xmm0
	sete al
	vucomiss xmm0, dword ptr [rip + int_240138]
	seta cl
	or cl, al
	jne .L1874dc
	cmp qword ptr [r13 + r15 + 304], 0
	je .L1874e6
.L1874dc:
	mov eax, dword ptr [rbp - 44]
	inc ebx
	jmp .L187392
.L1874e6:
	mov rdi, r12
	call is_ped_safe_to_use
	test eax, eax
	je .L1874dc
	mov rsi, qword ptr [rbp - 56]
	mov rdi, r12
	call is_ped_free_to_target
	test eax, eax
	jne .L1874dc
	mov rdi, r12
	call is_entity_owned_by_online
	test eax, eax
	jne .L1874dc
	lea rsi, [r13 + r15 + 288]
	mov rdi, r12
	lea rdx, [rbp - 44]
	mov qword ptr [rbp - 64], rsi
	call get_entity_handle_limited
	test eax, eax
	je .L1874dc
	lea rdi, [r13 + r15 + 288]
	lea rsi, [rbp - 304]
	call get_ped_vehicle
	test rax, rax
	jne .L1874dc
	vxorps xmm0, xmm0, xmm0
	movabs rax, 3865960780056
	mov edi, NATIVE_APPLY_DAMAGE_TO_PED
	lea rsi, [rbp - 160]
	vmovups ymmword ptr [rbp - 288], ymm0
	vmovups ymmword ptr [rbp - 192], ymm0
	vmovups ymmword ptr [rbp - 224], ymm0
	vmovups ymmword ptr [rbp - 256], ymm0
	vmovaps xmm0, xmmword ptr [r13 + r15 + 288]
	mov qword ptr [rbp - 288], rax
	mov rax, qword ptr [rbp - 56]
	mov dword ptr [rbp - 280], 2500
	vmovaps xmmword ptr [rbp - 160], xmm0
	mov qword ptr [rbp - 144], 5
	and qword ptr [rbp - 136], 0
	vmovups xmm0, xmmword ptr [rax]
	mov qword ptr [r13 + r15 + 304], r12
	and dword ptr [r13 + r15 + 312], 0
	vmovaps xmmword ptr [rbp - 128], xmm0
	and qword ptr [rbp - 112], 0
	mov qword ptr [rbp - 104], 1435859023
	push 8
	pop rdx
	vzeroupper
	call call_native_no_result_buffer
	mov rsi, qword ptr [rbp - 64]
	mov edi, NATIVE_REQUEST_RAGDOLL_FOR_PED
	push 3
	pop rdx
	lea rcx, [rbp - 288]
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	vmovss xmm0, dword ptr [rip + int_240a00]
	lea rdi, [rip + aDiveSweptSomeb]
	xor eax, eax
	vmulss xmm0, xmm0, dword ptr [rip + dive_speed]
	vcvttss2si esi, xmm0
	call write_log_line
	jmp .L1874dc
.L18762e:
	xor r13d, r13d
	lea r15, [rip + dive_state]
	push 5
	pop rbx
	push 1
	pop r14
.L18763f:
	cmp r13, 192
	je .L187787
	cmp qword ptr [r13 + r15 + 304], 0
	je .L18777e
	lea r12, [r13 + r15 + 288]
	mov rdi, r12
	call get_entity_from_handle
	cmp rax, qword ptr [r12 + 16]
	jne .L18777e
	mov eax, dword ptr [r13 + r15 + 312]
	lea ecx, [rax + 1]
	mov dword ptr [r13 + r15 + 312], ecx
	cmp eax, 29
	jg .L18777e
	mov rcx, qword ptr [r13 + r15 + 288]
	mov r8, qword ptr [r13 + r15 + 296]
	mov rsi, qword ptr [rbp - 56]
	mov edi, NATIVE_SET_ENTITY_NO_COLLISION_ENTITY
	mov edx, ebx
	mov r9, r14
	call call_native_int
	cmp dword ptr [r13 + r15 + 312], 5
	jg .L18777e
	mov edi, NATIVE_IS_PED_RAGDOLL
	mov rsi, r12
	push 2
	pop rdx
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	test al, 1
	je .L18777e
	vmovaps xmm1, xmmword ptr [r12]
	vmovss xmm0, dword ptr [rip + int_240138]
	vbroadcastss xmm2, dword ptr [rip + int_23fd10]
	mov edi, NATIVE_APPLY_FORCE_TO_ENTITY
	lea rsi, [rbp - 288]
	vmulss xmm0, xmm0, dword ptr [rip + dive_speed]
	vmovaps xmmword ptr [rbp - 288], xmm1
	vmovaps ymm1, ymmword ptr [rip + block_244a20]
	mov qword ptr [rbp - 272], 3
	vmovups ymmword ptr [rbp - 232], ymm1
	vxorps xmm1, xmm1, xmm1
	vmovups xmmword ptr [rbp - 200], xmm1
.if GAME_VERSION == 1002
	.byte 0xc5,0xf8,0xc6,0x0d,0x49,0xa4,0x0b,0x00,0xe0
.else
	.byte 0xc5,0xf8,0xc6,0x0d,0xb3,0xa4,0x0b,0x00,0xe0
.endif
	vinsertps xmm0, xmm2, xmm0, 32
.if GAME_VERSION == 1002
	.byte 0xc4,0xe3,0x79,0x0c,0x05,0xc9,0xca,0x16,0x00,0x03
.else
	.byte 0xc4,0xe3,0x79,0x0c,0x05,0xd3,0xc6,0x16,0x00,0x03
.endif
	vmulps xmm0, xmm1, xmm0
	vmovaps xmm1, xmmword ptr [rip + movement_block_241500]
	vmovups xmmword ptr [rbp - 264], xmm0
	vmovups xmmword ptr [rbp - 248], xmm1
	push 13
	pop rdx
	vzeroupper
	call call_native_no_result_buffer
.L18777e:
	add r13, 32
	jmp .L18763f
.L187787:
	add rsp, 264
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size knock_down_peds_in_dive, . - knock_down_peds_in_dive
.endif

// Computes the body pose values for the dive from its direction.
.ifndef FROM_C_pose_body_during_dive
	.section .text.pose_body_during_dive,"ax",@progbits
	.globl pose_body_during_dive
	.type pose_body_during_dive,@function
pose_body_during_dive:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 240
	vmovss dword ptr [rbp - 68], xmm0
	vmovss xmm0, dword ptr [rip + dive_heading]
	mov r12d, dword ptr [rip + dive_state]
	xor r14d, r14d
	mov rbx, rdi
	cmp r12d, 5
	setl r14b
	vmovss dword ptr [rbp - 64], xmm0
	call cos_approx
	vmovss dword ptr [rbp - 36], xmm0
	vmovss xmm0, dword ptr [rbp - 64]
	call sine_wrapped
	vmovss xmm4, dword ptr [rip + movement_data_2f4224]
	vmovss xmm3, dword ptr [rip + dive_direction]
	vmovss xmm5, dword ptr [rbp - 36]
	vmulss xmm1, xmm3, xmm0
	vmulss xmm2, xmm0, xmm4
	vmovaps xmmword ptr [rbp - 96], xmm3
	vmovaps xmmword ptr [rbp - 128], xmm4
	vfmsub231ss xmm1, xmm4, xmm5
	vfmadd231ss xmm2, xmm3, xmm5
	cmp r12d, 2
	je .L187874
	cmp r12d, 1
	jne .L1878c3
	vmovss xmm0, dword ptr [rip + movement_data_2f41f0]
	vmovss dword ptr [rbp - 36], xmm1
	vmovss dword ptr [rbp - 64], xmm2
	vdivss xmm3, xmm0, dword ptr [rip + int_2408c0]
	vmovss xmm0, dword ptr [rip + int_240034]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x61,0xa9,0x05,0xda,0x89,0x0b,0x00
.else
	.byte 0xc4,0xe2,0x61,0xa9,0x05,0x60,0x8a,0x0b,0x00
.endif
	call smoothstep_dive
	vmulss xmm0, xmm0, dword ptr [rip + int_240568]
	vmovss xmm2, dword ptr [rbp - 64]
	vmovss xmm1, dword ptr [rbp - 36]
	xor r15d, r15d
	push 3
.L18786e:
	pop rdx
	jmp .L187917
.L187874:
	vxorps xmm0, xmm0, xmm0
	vucomiss xmm0, dword ptr [rip + dive_progress_values]
	vmovss dword ptr [rbp - 64], xmm2
	vmovss dword ptr [rbp - 36], xmm1
	jbe .L1878dd
	vmovss xmm0, dword ptr [rip + int_2405fc]
	vsubss xmm0, xmm0, dword ptr [rip + dive_animation_phase]
	vsubss xmm0, xmm0, dword ptr [rip + dive_height_correction]
	vdivss xmm0, xmm0, dword ptr [rip + int_240980]
	call smoothstep_dive
	vxorps xmm1, xmm1, xmm1
	vucomiss xmm0, xmm1
	jbe .L1878dd
	push 3
	pop r15
	push 6
	jmp .L18790c
.L1878c3:
	cmp r12d, 5
	jge .L187ae6
	vmovss xmm0, dword ptr [rip + int_23fd10]
	push 6
	pop rdx
	mov r15d, edx
	jmp .L187917
.L1878dd:
	vmovss xmm0, dword ptr [rip + movement_data_2f41d8]
	vdivss xmm0, xmm0, dword ptr [rip + int_240afc]
	call smoothstep_dive
	vmovaps xmm1, xmm0
	vmovss xmm0, dword ptr [rip + int_2403d4]
	xor r15d, r15d
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x71,0xa9,0x05,0x5e,0x8c,0x0b,0x00
.else
	.byte 0xc4,0xe2,0x71,0xa9,0x05,0xe4,0x8c,0x0b,0x00
.endif
	push 3
.L18790c:
	pop rdx
	vmovss xmm1, dword ptr [rbp - 36]
	vmovss xmm2, dword ptr [rbp - 64]
.L187917:
	mov r8d, dword ptr [rip + movement_data_2f41d4]
	lea rdi, [rbp - 272]
	mov esi, r15d
	mov ecx, r14d
	call blend_dive_pose
	lea rdi, [rip + int_2cdb5c]
	call try_lock_spinlock
	test eax, eax
	je .L187ad6
	vbroadcastss xmm0, dword ptr [rip + int_2402b4]
	lea rdi, [rip + movement_data_2cda10]
	lea rsi, [rbp - 272]
	mov ecx, 144
	vmovaps xmmword ptr [rbp - 112], xmm0
	vmovss xmm0, dword ptr [rip + int_240138]
	rep movsb byte ptr es:[rdi], byte ptr [rsi]
	vmulss xmm1, xmm0, dword ptr [rip + dive_heading]
	vmulss xmm0, xmm0, dword ptr [rip + movement_data_2f41f8]
	vmovss dword ptr [rbp - 36], xmm1
	vmovss dword ptr [rbp - 64], xmm0
	call sine_wrapped
	cmp r12d, 5
	jl .L1879a0
	vmovaps xmm1, xmmword ptr [rbp - 128]
	vmovaps xmm2, xmmword ptr [rbp - 112]
	jmp .L1879b1
.L1879a0:
	vmovss xmm1, dword ptr [rip + movement_data_2f4224]
	vmovaps xmm2, xmmword ptr [rbp - 112]
	vxorps xmm1, xmm1, xmm2
.L1879b1:
	vmulss xmm1, xmm0, xmm1
	jl .L1879be
	vxorps xmm2, xmm2, xmmword ptr [rbp - 96]
	jmp .L1879c6
.L1879be:
	vmovss xmm2, dword ptr [rip + dive_direction]
.L1879c6:
	vmulss xmm0, xmm0, xmm2
	vinsertps xmm0, xmm1, xmm0, 28
	vmovaps xmmword ptr [rbp - 96], xmm0
	vmovss xmm0, dword ptr [rbp - 64]
	call cos_approx
	vmovaps xmm1, xmmword ptr [rbp - 96]
	vinsertps xmm0, xmm1, xmm0, 52
	vmovaps xmmword ptr [rbp - 64], xmm0
	vmovss xmm0, dword ptr [rbp - 36]
	call sine_wrapped
	vmovaps xmmword ptr [rbp - 96], xmm0
	vmovss xmm0, dword ptr [rbp - 36]
	call cos_approx
	vmovaps xmm1, xmmword ptr [rbp - 96]
	vinsertps xmm0, xmm1, xmm0, 28
	vxorps xmm1, xmm1, xmm1
	vmovlhps xmm1, xmm1, xmm0
	vmovaps xmm0, xmmword ptr [rbp - 64]
	call multiply_quaternions
	vmovaps xmmword ptr [rip + block_2cda00], xmm0
	vmovss xmm0, dword ptr [rbp - 68]
	vmovss xmm2, dword ptr [rip + dive_current_height]
	lea rax, [rbx + 64]
	mov rdi, rbx
	vmovss dword ptr [rip + dive_pose_blend], xmm0
	vmovss xmm0, dword ptr [rip + dive_start_lean_value]
	vmovss dword ptr [rip + int_2cd9e4], xmm0
	vmovss xmm0, dword ptr [rip + dive_height_above_start]
	vaddss xmm1, xmm0, dword ptr [rip + dive_animation_phase]
	vsubss xmm0, xmm0, dword ptr [rip + dive_height_correction]
	vaddss xmm0, xmm0, dword ptr [rip + int_240a70]
	vsubss xmm1, xmm1, xmm2
	vsubss xmm0, xmm0, xmm2
	vmovss dword ptr [rip + movement_int_2cd9e8], xmm1
	vmovss dword ptr [rip + int_2cd9ec], xmm0
	mov qword ptr [rip + dive_pose_entity_matrix], rax
	mov eax, dword ptr [rip + menu_frame_counter]
	vmovaps xmm0, xmmword ptr [rip + movement_block_2f42b0]
	mov dword ptr [rip + int_2cd9d0], eax
	mov eax, dword ptr [rip + dive_lean_offset]
	vmovaps xmmword ptr [rip + dive_target_position], xmm0
	mov dword ptr [rip + int_2cdae0], eax
	mov dword ptr [rip + int_2cdb5c], 0
	call get_ped_skeleton
	mov qword ptr [rip + dive_pose_skeleton], rax
.L187ad6:
	add rsp, 240
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
.L187ae6:
	push 10
	pop r15
	cmp r12d, 7
	je .L187b37
	vxorps xmm0, xmm0, xmm0
	cmp r12d, 5
	jne .L187b77
	vmovss xmm0, dword ptr [rip + movement_data_2f41d8]
	vmovss dword ptr [rbp - 36], xmm1
	vmovss dword ptr [rbp - 64], xmm2
	vaddss xmm0, xmm0, dword ptr [rip + movement_int_240118]
	vdivss xmm0, xmm0, dword ptr [rip + movement_int_2403ac]
	call smoothstep_dive
	vmovss xmm2, dword ptr [rbp - 64]
	vmovss xmm1, dword ptr [rbp - 36]
	mov edx, r15d
	push 9
	pop r15
	jmp .L187917
.L187b37:
	vmovss xmm0, dword ptr [rip + movement_data_2f41d8]
	vmovss dword ptr [rbp - 36], xmm1
	vmovss dword ptr [rbp - 64], xmm2
	vdivss xmm0, xmm0, dword ptr [rip + int_23ff88]
	vaddss xmm0, xmm0, dword ptr [rip + int_2407e4]
	vmulss xmm0, xmm0, dword ptr [rip + int_240354]
	call smoothstep_dive
	vmovss xmm2, dword ptr [rbp - 64]
	vmovss xmm1, dword ptr [rbp - 36]
	push 11
	jmp .L18786e
.L187b77:
	mov edx, r15d
	jmp .L187917
	.size pose_body_during_dive, . - pose_body_during_dive
.endif

// Initialises a dive or slide from position and speed and logs it.
.ifndef FROM_C_start_dive
	.section .text.start_dive,"ax",@progbits
	.globl start_dive
	.type start_dive,@function
start_dive:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 16
	mov rax, qword ptr [rdi]
	lea r14, [rbp - 24]
	mov rbx, rdi
	mov qword ptr [rip + diving_ped], rax
	mov rax, qword ptr [rdi + 8]
	mov rdi, r14
	mov qword ptr [rip + movement_long_2f4218], rax
	vmovss dword ptr [rip + dive_height_above_start], xmm0
	vmovss xmm1, dword ptr [rsi + 8]
	vsubss xmm0, xmm1, xmm0
	vmovss dword ptr [rip + dive_ground_height], xmm0
	and qword ptr [rip + dive_height_correction], 0
	mov rax, qword ptr [rsi]
	mov qword ptr [rip + movement_data_2f4228], rax
	mov eax, dword ptr [rsi + 8]
	mov dword ptr [rip + dive_current_height], eax
	movabs rax, 4575657221408423936
	mov qword ptr [r14], rax
	call get_player_facing_direction
	vbroadcastss xmm0, dword ptr [rip + int_2402b4]
	vmovss xmm1, dword ptr [r14]
	vxorps xmm0, xmm1, xmm0
	vmovss xmm1, dword ptr [r14 + 4]
	call atan2_approx
	mov rdi, rbx
	vmovss dword ptr [rip + dive_heading], xmm0
	call get_vehicle_ped_is_in
	mov ebx, eax
	cmp eax, dword ptr [rip + dive_weapon_hash]
	je .L187c93
	lea rdi, [rip + int_2cdb5c]
	call try_lock_spinlock
	test eax, eax
	je .L187c93
	vmovaps xmm0, xmmword ptr [rip + movement_block_241df0]
	vmovaps xmm2, xmmword ptr [rip + movement_block_2416f0]
.if GAME_VERSION == 1002
	.byte 0xc5,0xfb,0x12,0x0d,0x0a,0xca,0x0b,0x00
.else
	.byte 0xc5,0xfb,0x12,0x0d,0x74,0xca,0x0b,0x00
.endif
	vmovaps xmmword ptr [rip + movement_block_2cdaf0], xmm0
	vmovaps xmm0, xmmword ptr [rip + movement_block_242380]
	vmovaps xmmword ptr [rip + movement_block_2cdb00], xmm0
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [rip + block_2cdb10], ymm0
	vmovaps xmmword ptr [rip + dive_start_rotation], xmm2
	vmovaps xmmword ptr [rip + movement_block_2cdb40], xmm1
	mov dword ptr [rip + int_2cdb5c], 0
	and dword ptr [rip + dive_start_move_speed], 0
.L187c93:
	vmovss xmm0, dword ptr [rip + int_2407e0]
	vmovss xmm1, dword ptr [rip + int_23fd10]
	xor eax, eax
	lea rcx, [rip + aPayne]
	lea rsi, [rip + aSlide]
	lea rdi, [rip + aDiveSSpeedDCmS]
	vcmpltss xmm0, xmm0, dword ptr [rip + dive_start_move_speed]
	vandps xmm0, xmm0, xmm1
	vmovss dword ptr [rip + dive_start_lean_value], xmm0
	mov dword ptr [rip + dive_weapon_hash], ebx
	and dword ptr [rip + dive_lean_offset], 0
	and dword ptr [rip + dive_last_shot_at], 0
	and dword ptr [rip + dive_aim_rotation_weight], 0
	vmovss xmm0, dword ptr [rip + int_240a00]
	vmulss xmm1, xmm0, dword ptr [rip + dive_speed]
	vmulss xmm2, xmm0, dword ptr [rip + dive_direction]
	vmulss xmm0, xmm0, dword ptr [rip + movement_data_2f4224]
	cmp dword ptr [rip + is_dive_second_mode], eax
	lea rax, [rip + movement_data_258534]
	cmove rcx, rax
	cmp dword ptr [rip + dive_state], 5
	vcvttss2si r8d, xmm0
	vmovss xmm0, dword ptr [rip + dive_ground_height]
	cmovne rsi, rcx
	vcvttss2si edx, xmm1
	vcvttss2si ecx, xmm2
	xor eax, eax
	vmulss xmm0, xmm0, dword ptr [rip + int_23fc90]
	vcvttss2si r9d, xmm0
	add rsp, 16
	pop rbx
	pop r14
	pop rbp
	vzeroupper
	jmp write_log_line
	.size start_dive, . - start_dive
.endif

// Asks a native whether one meter is active.
.ifndef FROM_C_is_focus_meter_active
	.section .text.is_focus_meter_active,"ax",@progbits
	.globl is_focus_meter_active
	.type is_focus_meter_active,@function
is_focus_meter_active:
	push rbp
	mov rbp, rsp
	mov rax, rdi
	movsxd rcx, esi
	push 3
	pop rdx
	mov edi, NATIVE_IS_SPECIAL_ABILITY_ACTIVE
	mov rsi, rax
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	and eax, 1
	pop rbp
	ret
	.size is_focus_meter_active, . - is_focus_meter_active
.endif

// Blends two pose tables into bone rotations.
.ifndef FROM_C_blend_dive_pose
	.section .text.blend_dive_pose,"ax",@progbits
	.globl blend_dive_pose
	.type blend_dive_pose,@function
blend_dive_pose:
	push rbp
	push r15
	push r14
	push r13
	push r12
	push rbx
	vxorps xmm3, xmm3, xmm3
	xor eax, eax
	test ecx, ecx
	vmovss xmm8, dword ptr [rip + movement_int_240ac8]
	vmovss xmm9, dword ptr [rip + movement_int_23fcf0]
	vmovss xmm10, dword ptr [rip + movement_int_240acc]
	vmovss xmm11, dword ptr [rip + int_2403c8]
	vmulss xmm5, xmm1, xmm1
	vmulss xmm6, xmm2, xmm2
	mov dword ptr [rsp - 12], r8d
	lea r8, [rip + movement_data_27d060]
	vxorps xmm7, xmm7, xmm7
	lea r10, [rip + movement_data_244148]
	lea r11, [rip + movement_data_2428d0]
	vmovups ymmword ptr [rdi + 112], ymm3
	vmovups ymmword ptr [rdi + 96], ymm3
	vmovups ymmword ptr [rdi + 64], ymm3
	vmovups ymmword ptr [rdi + 32], ymm3
	vmovups ymmword ptr [rdi], ymm3
	vmovss xmm3, dword ptr [rip + int_23fd10]
	setne al
	xor r9d, r9d
	lea rax, [rax + rax + 1]
	mov qword ptr [rsp - 8], rax
	mov eax, edx
	mov edx, esi
	imul rdx, rdx, 36
	imul rsi, rax, 36
	add rdx, r8
	add rsi, r8
	vsubss xmm4, xmm3, xmm0
.L187e1b:
	cmp r9, qword ptr [rsp - 8]
	je .L187f62
	vmovaps xmm12, xmm3
	test ecx, ecx
	je .L187e5a
	vmovaps xmm12, xmm6
	cmp r9, 1
	je .L187e5a
	vxorps xmm12, xmm12, xmm12
	vucomiss xmm1, xmm12
	vmovaps xmm12, xmm5
	seta al
	test r9, r9
	setne r8b
	xor r8b, al
	jne .L187e5a
	vxorps xmm12, xmm12, xmm12
.L187e5a:
	xor eax, eax
	cmp dword ptr [rsp - 12], 0
	mov r14, rdi
	setne al
	xor ebx, ebx
	vucomiss xmm7, xmm2
	seta bl
	cmp r9, 1
	cmovne ebx, eax
	test ecx, ecx
	cmove ebx, eax
	xor r15d, r15d
.L187e7f:
	cmp r15, 12
	je .L187f52
	cmp r15, 2
	mov r8d, r15d
	setae al
	xor ebp, ebp
	and al, bl
	movzx eax, al
	xor r8, rax
	lea r12, [r8 + 2*r8]
	lea r13, [rdx + r12]
	add r12, rsi
.L187ea8:
	cmp rbp, 3
	je .L187f46
	movsx eax, byte ptr [r13 + rbp]
	vcvtsi2ss xmm14, xmm2, eax
	movsx eax, byte ptr [r12 + rbp]
	vcvtsi2ss xmm13, xmm2, eax
	xor eax, eax
	vmulss xmm13, xmm13, xmm0
	vfmadd231ss xmm13, xmm4, xmm14
	cmp r15, 7
	ja .L187ee9
	cmp rbp, 2
	setne r8b
	test bl, bl
	jne .L187efb
	vmovaps xmm14, xmm8
	jmp .L187f04
.L187ee9:
	test rbp, rbp
	sete r8b
	test bl, bl
	jne .L187f24
	vmovaps xmm14, xmm11
	jmp .L187f2d
.L187efb:
	mov al, r8b
	vmovss xmm14, dword ptr [r10 + 4*rax]
.L187f04:
	vmulss xmm13, xmm14, xmm13
	vmulss xmm15, xmm13, xmm9
	vmulss xmm14, xmm13, xmm13
	vfmadd213ss xmm15, xmm13, xmm10
	vfmadd213ss xmm15, xmm14, xmm3
	vmulss xmm13, xmm13, xmm15
	jmp .L187f32
.L187f24:
	mov al, r8b
	vmovss xmm14, dword ptr [r11 + 4*rax]
.L187f2d:
	vmulss xmm13, xmm14, xmm13
.L187f32:
	vfmadd213ss xmm13, xmm12, dword ptr [r14 + 4*rbp]
	vmovss dword ptr [r14 + 4*rbp], xmm13
	inc rbp
	jmp .L187ea8
.L187f46:
	inc r15
	add r14, 12
	jmp .L187e7f
.L187f52:
	inc r9
	add rdx, 36
	add rsi, 36
	jmp .L187e1b
.L187f62:
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
	.size blend_dive_pose, . - blend_dive_pose
.endif
