// The exact code of menu/camera.c, function by function. Assembled, it is byte for byte what the original has.
	.include "menu/names.inc"
	.intel_syntax noprefix

// Fills camera position and direction and the reach used for picking.
.ifndef FROM_C_setup_camera_aim_ray
	.section .text.setup_camera_aim_ray,"ax",@progbits
	.globl setup_camera_aim_ray
	.type setup_camera_aim_ray,@function
setup_camera_aim_ray:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 40
	movsxd rax, dword ptr [GAME_EAB6FE8]
	mov r14, rsi
	mov rbx, rdi
	xor ecx, ecx
	mov edx, 2147483648
	xor rax, 1
	imul rax, rax, 1840
.Lfffaa:
	cmp rcx, 3
	je .Lfffd0
	mov esi, dword ptr [rax + 4*rcx + GAME_E0C8430]
	xor esi, edx
	mov dword ptr [rbx + 4*rcx + 12], esi
	vmovss xmm0, dword ptr [rax + 4*rcx + GAME_E0C8440]
	vmovss dword ptr [rbx + 4*rcx], xmm0
	inc rcx
	jmp .Lfffaa
.Lfffd0:
	lea r15, [rbp - 64]
	mov rdi, r15
	call get_player_ped
	lea rsi, [rbp - 48]
	mov rdi, r15
	call get_ped_vehicle
	xor ecx, ecx
	test rax, rax
	lea rax, [rip + camera_data_2434d8]
	sete cl
	vmovss xmm0, dword ptr [rax + 4*rcx]
	vmovss dword ptr [rbx + 28], xmm0
	vmovss xmm1, dword ptr [r14 + 4]
	vmovss xmm0, dword ptr [r14]
	vsubss xmm1, xmm1, dword ptr [rbx + 4]
	vsubss xmm0, xmm0, dword ptr [rbx]
	vmulss xmm1, xmm1, dword ptr [rbx + 16]
	vfmadd231ss xmm1, xmm0, dword ptr [rbx + 12]
	vmovss xmm0, dword ptr [r14 + 8]
	vsubss xmm0, xmm0, dword ptr [rbx + 8]
	vfmadd132ss xmm0, xmm1, dword ptr [rbx + 20]
	vmovss dword ptr [rbx + 24], xmm0
	add rsp, 40
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size setup_camera_aim_ray, . - setup_camera_aim_ray
.endif

// Returns how closely an entity lies along the view direction, or -1.
.ifndef FROM_C_score_entity_in_view
	.section .text.score_entity_in_view,"ax",@progbits
	.globl score_entity_in_view
	.type score_entity_in_view,@function
score_entity_in_view:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	lea r15, [rbp - 32]
	mov r14, rdi
	mov rbx, rsi
	mov rdi, rsi
	mov rsi, r15
	call get_entity_coords_2d
	vmovss xmm1, dword ptr [r15 + 4]
	vmovss xmm0, dword ptr [r15]
	vmovss xmm4, dword ptr [r14 + 24]
	vsubss xmm3, xmm1, dword ptr [r14 + 4]
	vmovss xmm1, dword ptr [rbx + 120]
	vsubss xmm0, xmm0, dword ptr [r14]
	vaddss xmm4, xmm4, dword ptr [r14 + 28]
	vaddss xmm1, xmm1, dword ptr [rip + int_2407e0]
	vsubss xmm2, xmm1, dword ptr [r14 + 8]
	vmulss xmm1, xmm3, dword ptr [r14 + 16]
	vfmadd231ss xmm1, xmm0, dword ptr [r14 + 12]
	vfmadd231ss xmm1, xmm2, dword ptr [r14 + 20]
	vucomiss xmm1, xmm4
	jbe .L1000cd
	vmulss xmm3, xmm3, xmm3
	vfmadd213ss xmm0, xmm0, xmm3
	vfmadd213ss xmm2, xmm2, xmm0
	vsqrtss xmm0, xmm2, xmm2
	vaddss xmm0, xmm0, dword ptr [rip + int_2403c8]
	vdivss xmm0, xmm1, xmm0
	jmp .L1000d5
.L1000cd:
	vmovss xmm0, dword ptr [rip + int_23ffc8]
.L1000d5:
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size score_entity_in_view, . - score_entity_in_view
.endif

// Gets the camera position and a normalized view direction.
.ifndef FROM_C_get_camera_ray
	.section .text.get_camera_ray,"ax",@progbits
	.globl get_camera_ray
	.type get_camera_ray,@function
get_camera_ray:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 64
	mov r14, rsi
	mov esi, dword ptr [GAME_EAB6FE8]
	xor ebx, ebx
	cmp esi, 1
	ja .L130b76
	lea r12, [rbp - 88]
	mov r15, rdi
	vxorps xmm0, xmm0, xmm0
	mov rdi, r12
	call get_camera_view_matrix
	vmovss xmm1, dword ptr [r12 + 28]
	vmovss xmm0, dword ptr [r12 + 24]
	vmulss xmm1, xmm1, xmm1
	vfmadd231ss xmm1, xmm0, xmm0
	vmovss xmm0, dword ptr [r12 + 32]
	vfmadd213ss xmm0, xmm0, xmm1
	vsqrtss xmm0, xmm0, xmm0
	vucomiss xmm0, dword ptr [rip + int_240138]
	jb .L130b76
	vmovss xmm1, dword ptr [rip + int_23ff68]
	vucomiss xmm1, xmm0
	jb .L130b76
	xor eax, eax
	push 1
	pop rbx
	vbroadcastss xmm1, dword ptr [rip + int_2402b4]
.L130b4b:
	cmp rax, 3
	je .L130b76
	vmovss xmm2, dword ptr [rbp + 4*rax - 64]
	vxorps xmm2, xmm2, xmm1
	vdivss xmm2, xmm2, xmm0
	vmovss dword ptr [r14 + 4*rax], xmm2
	vcvtss2sd xmm2, xmm15, dword ptr [rbp + 4*rax - 52]
	vmovsd qword ptr [r15 + 8*rax], xmm2
	inc rax
	jmp .L130b4b
.L130b76:
	mov eax, ebx
	add rsp, 64
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size get_camera_ray, . - get_camera_ray
.endif

// Reads the current camera position, axes and projection values.
.ifndef FROM_C_get_camera_view_matrix
	.section .text.get_camera_view_matrix,"ax",@progbits
	.globl get_camera_view_matrix
	.type get_camera_view_matrix,@function
get_camera_view_matrix:
	movsxd rcx, esi
	xor esi, 1
	vxorps xmm5, xmm5, xmm5
	movsxd rax, esi
	imul r9, rcx, 1840
	mov esi, GAME_E0C8350
	mov ecx, GAME_E0C8410
	imul r8, rax, 1840
	vmovss xmm2, dword ptr [r9 + GAME_E0C8430]
	vmovss xmm7, dword ptr [r9 + GAME_E0C8434]
	vmovss xmm3, dword ptr [r9 + GAME_E0C8438]
	vmovss xmm1, dword ptr [r8 + GAME_E0C8430]
	vmovss xmm6, dword ptr [r8 + GAME_E0C8434]
	vmovss xmm4, dword ptr [r8 + GAME_E0C8438]
	lea rax, [r8 + rsi]
	lea rdx, [r8 + rcx]
	add rsi, r9
	add rcx, r9
	xor r8d, r8d
.L130cd9:
	cmp r8, 3
	je .L130cfd
	vmovss xmm8, dword ptr [rax + 4*r8 + 240]
	vsubss xmm8, xmm8, dword ptr [rsi + 4*r8 + 240]
	inc r8
	vfmadd231ss xmm5, xmm8, xmm8
	jmp .L130cd9
.L130cfd:
	vmulss xmm6, xmm6, xmm7
	vfmadd213ss xmm2, xmm1, xmm6
	vmovss xmm1, dword ptr [rip + int_23ff6c]
	vfmadd213ss xmm3, xmm4, xmm2
	vcmpltss xmm2, xmm3, dword ptr [rip + int_23fd1c]
	vcmpltss xmm1, xmm1, xmm5
	vorps xmm1, xmm2, xmm1
	vmovd esi, xmm1
	vxorps xmm1, xmm1, xmm1
	test sil, 1
	jne .L130d37
	vmovaps xmm1, xmm0
.L130d37:
	vmovss xmm0, dword ptr [rip + int_23fd10]
	vmovss xmm2, dword ptr [rip + int_240918]
	vbroadcastss xmm3, dword ptr [rip + int_23fd10]
	xor esi, esi
	mov r8, rdi
.L130d55:
	cmp rsi, 4
	je .L130dd5
	vxorps xmm4, xmm4, xmm4
	xor r9d, r9d
.L130d62:
	cmp r9, 3
	je .L130d8a
	vmovss xmm5, dword ptr [rdx + 4*r9]
	vsubss xmm6, xmm5, dword ptr [rcx + 4*r9]
	vfmadd213ss xmm6, xmm1, xmm5
	vmovss dword ptr [rsp + 4*r9 - 12], xmm6
	vfmadd231ss xmm4, xmm6, xmm6
	inc r9
	jmp .L130d62
.L130d8a:
	cmp rsi, 3
	jne .L130d96
	vmovaps xmm4, xmm0
	jmp .L130da9
.L130d96:
	vsqrtss xmm5, xmm4, xmm4
	vcmpltss xmm4, xmm2, xmm4
	vdivss xmm5, xmm0, xmm5
	vblendvps xmm4, xmm3, xmm5, xmm4
.L130da9:
	xor r9d, r9d
.L130dac:
	cmp r9, 3
	je .L130dc4
	vmulss xmm5, xmm4, dword ptr [rsp + 4*r9 - 12]
	vmovss dword ptr [r8 + 4*r9], xmm5
	inc r9
	jmp .L130dac
.L130dc4:
	inc rsi
	add rcx, 16
	add rdx, 16
	add r8, 12
	jmp .L130d55
.L130dd5:
	vmovss xmm0, dword ptr [rax + 128]
	vmovss dword ptr [rdi + 48], xmm0
	vmovss xmm0, dword ptr [rax + 148]
	vmovss dword ptr [rdi + 52], xmm0
	ret
	.size get_camera_view_matrix, . - get_camera_view_matrix
.endif

// Unsure: checks two game view-state values.
.ifndef FROM_C_is_in_first_person_view
	.section .text.is_in_first_person_view,"ax",@progbits
	.globl is_in_first_person_view
	.type is_in_first_person_view,@function
is_in_first_person_view:
	mov ecx, dword ptr [rip + is_game_input_blocked]
	xor eax, eax
	cmp ecx, 1
	jne .L14e979
	mov cl, byte ptr [GAME_EB586B2]
	xor eax, eax
	cmp cl, 2
	sete al
.L14e979:
	ret
	.size is_in_first_person_view, . - is_in_first_person_view
.endif

// Reads the camera's rotation and position.
.ifndef FROM_C_get_camera_position_rotation
	.section .text.get_camera_position_rotation,"ax",@progbits
	.globl get_camera_position_rotation
	.type get_camera_position_rotation,@function
get_camera_position_rotation:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 48
	lea r15, [rbp - 80]
	mov rbx, rsi
	mov r14, rdi
	vxorps xmm0, xmm0, xmm0
	mov edi, NATIVE_GET_FINAL_RENDERED_CAM_COORD
	xor esi, esi
	xor edx, edx
	xor r12d, r12d
	mov rcx, r15
	vmovups ymmword ptr [r15], ymm0
	vzeroupper
	call call_native_guarded
	vmovaps xmm0, xmmword ptr [r15]
	vmovaps xmmword ptr [rbp - 48], xmm0
.L152ddb:
	cmp r12, 3
	je .L152e03
	vmovss xmm0, dword ptr [rbp + 4*r12 - 48]
	vmovss dword ptr [r14 + 4*r12], xmm0
	vmovss xmm0, dword ptr [4*r12 + GAME_DC26980]
	vmovss dword ptr [rbx + 4*r12], xmm0
	inc r12
	jmp .L152ddb
.L152e03:
	add rsp, 48
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size get_camera_position_rotation, . - get_camera_position_rotation
.endif

// Scales the camera direction, with a raised minimum height, to a given length.
.ifndef FROM_C_scale_camera_forward_vector
	.section .text.scale_camera_forward_vector,"ax",@progbits
	.globl scale_camera_forward_vector
	.type scale_camera_forward_vector,@function
scale_camera_forward_vector:
	vaddss xmm0, xmm0, dword ptr [GAME_DC26988]
	vmovss xmm3, dword ptr [GAME_DC26980]
	xor eax, eax
	vmovss dword ptr [rsp - 12], xmm3
	vmovss xmm4, dword ptr [GAME_DC26984]
	vmaxss xmm0, xmm1, xmm0
	vmulss xmm1, xmm4, xmm4
	vmovss dword ptr [rsp - 8], xmm4
	vmovss dword ptr [rsp - 4], xmm0
	vfmadd231ss xmm1, xmm3, xmm3
	vfmadd231ss xmm1, xmm0, xmm0
	vsqrtss xmm0, xmm1, xmm1
	vdivss xmm0, xmm2, xmm0
.L16c4cb:
	cmp rax, 3
	je .L16c4e1
	vmulss xmm1, xmm0, dword ptr [rsp + 4*rax - 12]
	vmovss dword ptr [rdi + 4*rax], xmm1
	inc rax
	jmp .L16c4cb
.L16c4e1:
	ret
	.size scale_camera_forward_vector, . - scale_camera_forward_vector
.endif

// Unsure: checks whether either of two scale settings differs from one.
.ifndef FROM_C_is_speed_scale_changed
	.section .text.is_speed_scale_changed,"ax",@progbits
	.globl is_speed_scale_changed
	.type is_speed_scale_changed,@function
is_speed_scale_changed:
	xor eax, eax
	cmp dword ptr [rip + integrity_block_frame], 0
	je .L17614a
	ret
.L17614a:
	vmovss xmm0, dword ptr [rip + int_23fd10]
	vcmpneqss xmm1, xmm0, dword ptr [rip + camera_world_scale]
	vcmpneqss xmm0, xmm0, dword ptr [rip + vehicle_size_scale]
	vorps xmm0, xmm0, xmm1
	vmovd eax, xmm0
	and eax, 1
	ret
	.size is_speed_scale_changed, . - is_speed_scale_changed
.endif

// Checks whether any camera override differs from its default.
.ifndef FROM_C_is_camera_setting_changed
	.section .text.is_camera_setting_changed,"ax",@progbits
	.globl is_camera_setting_changed
	.type is_camera_setting_changed,@function
is_camera_setting_changed:
	xor eax, eax
	cmp dword ptr [rip + integrity_block_frame], 0
	je .L17617c
.L17617b:
	ret
.L17617c:
	mov ecx, dword ptr [rip + camera_step_setting]
	push 1
	pop rax
	cmp ecx, 10
	jne .L17617b
	vmovss xmm0, dword ptr [rip + camera_data_2cb448]
	vucomiss xmm0, dword ptr [rip + int_23fd10]
	jne .L17617b
	jp .L17617b
	cmp dword ptr [rip + camera_offset_setting], 0
	jne .L17617b
	vmovss xmm0, dword ptr [rip + long_2cb450]
	vxorps xmm1, xmm1, xmm1
	vucomiss xmm0, xmm1
	jne .L17617b
	jp .L17617b
	cmp dword ptr [rip + camera_percent_setting], 0
	jne .L17617b
	vxorps xmm0, xmm0, xmm0
	vcmpneqss xmm0, xmm0, dword ptr [rip + int_2cb458]
	vmovd eax, xmm0
	and eax, 1
	ret
	.size is_camera_setting_changed, . - is_camera_setting_changed
.endif

// Per frame camera hook for first person, free, portal and drone views.
.ifndef FROM_C_update_custom_camera
	.section .text.update_custom_camera,"ax",@progbits
	.globl update_custom_camera
	.type update_custom_camera,@function
update_custom_camera:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 648
	mov rbx, rdi
	call qword ptr [rip + long_2f3f48]
	xor esi, esi
	cmp dword ptr [rip + is_portal_view_blocking], 0
	lea rax, [rip + int_2cb420]
	lea rcx, [rip + int_2cb424]
	lea rdi, [rip + int_2cb42c]
	cmovne rcx, rax
	vcvtsi2ss xmm0, xmm15, dword ptr [rcx]
	vmovss xmm1, dword ptr [GAME_EB9961C]
	setne sil
	vdivss xmm0, xmm0, dword ptr [rip + int_2400c4]
	call blend_camera_mode_value
	vmovss xmm1, dword ptr [rbx + 464]
	vmovss xmm2, dword ptr [rip + int_240768]
	vucomiss xmm2, xmm1
	jbe .L176256
	vmovss xmm0, dword ptr [rip + int_23fd10]
	jmp .L1762cd
.L176256:
	vmovss xmm2, dword ptr [rip + int_240058]
	vucomiss xmm2, xmm1
	jbe .L176288
	vaddss xmm0, xmm0, dword ptr [rip + int_23ffc8]
	vaddss xmm2, xmm1, dword ptr [rip + camera_int_240210]
	vmulss xmm0, xmm0, xmm2
	vdivss xmm0, xmm0, dword ptr [rip + int_2407dc]
	vaddss xmm0, xmm0, dword ptr [rip + int_23fd10]
.L176288:
	vmovss xmm2, dword ptr [rip + int_23fd10]
	vucomiss xmm0, xmm2
	vmovss dword ptr [rbp - 44], xmm2
	jne .L17629d
	jnp .L1762d2
.L17629d:
	vmovss xmm2, dword ptr [rip + int_23fd30]
	vmulss xmm1, xmm1, xmm0
	vbroadcastss xmm3, dword ptr [rip + int_2405d4]
	vminss xmm2, xmm2, xmm1
	vcmpltss xmm1, xmm1, dword ptr [rip + int_2405d4]
	vblendvps xmm1, xmm2, xmm3, xmm1
	vmovss dword ptr [rbx + 464], xmm1
.L1762cd:
	vmovss dword ptr [rbp - 44], xmm0
.L1762d2:
	mov r15, qword ptr [rip + scaled_camera_vehicle]
	test r15, r15
	jne .L1762e5
	mov r15, qword ptr [rip + camera_long_2f3f68]
.L1762e5:
	vmovss xmm0, dword ptr [rip + vehicle_size_scale]
	mov qword ptr [rip + camera_long_2f3f68], r15
	test r15, r15
	je .L176319
	vucomiss xmm0, dword ptr [rip + int_23fd10]
	vmovss xmm1, dword ptr [rip + camera_world_scale]
	jne .L176337
	jp .L176337
	vucomiss xmm1, dword ptr [rip + int_23fd10]
	jne .L176337
	jp .L176337
.L176319:
	and qword ptr [rip + camera_long_2f3f68], 0
	mov eax, 1065353216
	mov dword ptr [rip + camera_blend_end_factor], eax
	mov dword ptr [rip + camera_blend_start_factor], eax
	jmp .L17679b
.L176337:
	mov r14, qword ptr [rbx + 568]
	vmovss dword ptr [rbp - 80], xmm1
	vmovaps xmmword ptr [rbp - 64], xmm0
	mov rdi, r14
	call is_valid_pointer
	test eax, eax
	je .L17636d
	mov rax, qword ptr [r14 + 600]
	test rax, rax
	je .L17636d
	cmp qword ptr [r14], GAME_A6DF1D8
	sete sil
	jmp .L176371
.L17636d:
	xor eax, eax
	xor esi, esi
.L176371:
	vmovaps xmm9, xmmword ptr [rbp - 64]
	cmp rax, r15
	je .L176394
	mov dword ptr [rip + camera_world_scale], 1065353216
	mov dword ptr [rip + int_2f3f70], 0
	jmp .L17679b
.L176394:
	test sil, sil
	je .L176406
	vmulss xmm1, xmm9, dword ptr [rip + int_240778]
	vmulss xmm2, xmm9, dword ptr [rip + int_2405d8]
	vmovss xmm0, dword ptr [GAME_EB9961C]
	vmovss xmm3, dword ptr [rbp - 80]
	vmulss xmm4, xmm9, dword ptr [rip + int_23fd28]
	vmulss xmm0, xmm0, dword ptr [rip + int_24066c]
	vminss xmm0, xmm0, dword ptr [rip + int_23fd10]
	vminss xmm2, xmm2, xmm3
	vcmpltss xmm3, xmm3, xmm1
	vblendvps xmm1, xmm2, xmm1, xmm3
	vsubss xmm2, xmm9, xmm1
	vfmadd213ss xmm0, xmm2, xmm1
	vsubss xmm3, xmm9, xmm0
	vsubss xmm1, xmm0, xmm9
	vcmpltss xmm3, xmm3, xmm4
	vcmpltss xmm1, xmm1, xmm4
	vblendvps xmm3, xmm0, xmm9, xmm3
	vblendvps xmm9, xmm0, xmm3, xmm1
.L176406:
	push 1
	pop rdx
	vmovss xmm1, dword ptr [rip + int_2409f8]
	lea rcx, [rax + 124]
	vxorps xmm0, xmm0, xmm0
	xor edi, edi
	vmovss dword ptr [rip + camera_world_scale], xmm9
.L176423:
	cmp rdi, 6
	je .L176474
	vxorps xmm2, xmm2, xmm2
	cmp rdi, 4
	je .L17644d
	movsx r8d, word ptr [rbx + rdi + 444]
	movsx r9d, word ptr [rcx + rdi]
	sub r8d, r9d
	vcvtsi2ss xmm2, xmm15, r8d
	vmulss xmm2, xmm2, xmm1
.L17644d:
	vmovss xmm3, dword ptr [rbx + 2*rdi + 432]
	vsubss xmm3, xmm3, dword ptr [rcx + 2*rdi - 12]
	vaddss xmm2, xmm3, xmm2
	vmovss dword ptr [rbp + 2*rdi - 320], xmm2
	vfmadd231ss xmm0, xmm2, xmm2
	add rdi, 2
	jmp .L176423
.L176474:
	vucomiss xmm0, dword ptr [rip + int_240a08]
	ja .L17679b
	mov dword ptr [rip + int_2f3f70], 0
	test sil, sil
	je .L17653b
	vxorps xmm2, xmm2, xmm2
	xor edx, edx
	vxorps xmm3, xmm3, xmm3
.L17649f:
	cmp rdx, 6
	je .L17656e
	vxorps xmm4, xmm4, xmm4
	vxorps xmm5, xmm5, xmm5
	cmp rdx, 4
	je .L1764e3
	movsx esi, word ptr [r14 + rdx + 2828]
	movsx edi, word ptr [r14 + rdx + 3564]
	movsx r8d, word ptr [rcx + rdx]
	sub esi, edi
	sub edi, r8d
	vcvtsi2ss xmm4, xmm15, esi
	vcvtsi2ss xmm5, xmm15, edi
	vmulss xmm4, xmm4, xmm1
	vmulss xmm5, xmm5, xmm1
.L1764e3:
	vmovss xmm6, dword ptr [r14 + 2*rdx + 2816]
	vmovss xmm7, dword ptr [r14 + 2*rdx + 3552]
	vsubss xmm6, xmm6, xmm7
	vaddss xmm4, xmm6, xmm4
	vsubss xmm6, xmm7, dword ptr [rcx + 2*rdx - 12]
	vfmadd231ss xmm2, xmm4, xmm4
	vaddss xmm5, xmm5, xmm6
	vmovss xmm6, dword ptr [rbp + 2*rdx - 320]
	vmovss dword ptr [rbp + 2*rdx - 384], xmm5
	vfmadd231ss xmm3, xmm5, xmm5
	vsubss xmm6, xmm6, xmm5
	vmovss dword ptr [rbp + 2*rdx - 240], xmm6
	add rdx, 2
	jmp .L17649f
.L17653b:
	cmp r15, qword ptr [rip + camera_long_2f3f90]
	je .L176552
	and dword ptr [rip + is_custom_camera_applied], 0
	mov qword ptr [rip + camera_long_2f3f90], rax
.L176552:
	cmp byte ptr [rax + 250], 0
	je .L17729b
	mov dword ptr [rip + is_custom_camera_applied], 1
	jmp .L179ad7
.L17656e:
	vmovss xmm4, dword ptr [rip + int_23ffe0]
	vucomiss xmm4, xmm3
	jbe .L1766d6
	vmovss xmm3, dword ptr [rip + int_240a08]
	vucomiss xmm3, xmm2
	jbe .L1766d6
	vmovss xmm4, dword ptr [rbp - 236]
	vmovss xmm3, dword ptr [rbp - 240]
	vmulss xmm4, xmm4, xmm4
	vfmadd231ss xmm4, xmm3, xmm3
	vmovss xmm3, dword ptr [rbp - 232]
	vfmadd213ss xmm3, xmm3, xmm4
	vpcmpeqd xmm4, xmm4, xmm4
	vinsertps xmm2, xmm3, xmm2, 16
	vsqrtps xmm3, xmm2
	vbroadcastss xmm2, dword ptr [rip + int_2403e8]
	vinsertps xmm2, xmm2, xmm3, 28
	vcmpltps xmm2, xmm2, xmm3
	vshufps xmm2, xmm2, xmm2, 80
	vtestpd xmm2, xmm4
	vmovss xmm4, dword ptr [rip + int_23fd10]
	vmovaps xmm2, xmm9
	setb dl
	vucomiss xmm4, xmm9
	jbe .L176618
	vmovaps xmm2, xmm9
	test dl, dl
	je .L176618
	vmovshdup xmm2, xmm3
	vmulss xmm5, xmm9, xmm2
	vmovaps xmm2, xmm4
	vucomiss xmm3, xmm5
	jbe .L176618
	vdivss xmm2, xmm5, xmm3
.L176618:
	vmovss xmm3, dword ptr [rip + camera_blend_end_factor]
	vmovss xmm4, dword ptr [rip + camera_blend_start_factor]
	vbroadcastss xmm6, dword ptr [rip + int_23fd10]
	vbroadcastss xmm7, dword ptr [rip + int_240764]
	xor edx, edx
	lea rsi, [rip + data_2f3f74]
	lea rdi, [rip + data_2f3f80]
	mov r8, rcx
	vsubss xmm5, xmm3, xmm4
	vcmpltss xmm3, xmm3, xmm4
	vblendvps xmm3, xmm7, xmm6, xmm3
	vfmadd213ss xmm3, xmm5, xmm4
	vmovss dword ptr [rip + camera_blend_start_factor], xmm3
.L176669:
	cmp rdx, 12
	je .L176701
	vxorps xmm4, xmm4, xmm4
	cmp rdx, 8
	je .L17668a
	movsx r9d, word ptr [r8]
	vcvtsi2ss xmm4, xmm15, r9d
	vmulss xmm4, xmm4, xmm1
.L17668a:
	vaddss xmm4, xmm4, dword ptr [rcx + rdx - 12]
	vmovss xmm5, dword ptr [rbp + rdx - 384]
	vmovss xmm6, dword ptr [rbp + rdx - 240]
	add r8, 2
	vfmadd231ss xmm4, xmm5, xmm9
	vmovss dword ptr [rdx + rsi], xmm4
	vfmadd231ss xmm4, xmm6, xmm2
	vmovss dword ptr [rdx + rdi], xmm4
	vmulss xmm4, xmm2, xmm6
	vmulss xmm4, xmm3, xmm4
	vfmadd231ss xmm4, xmm9, xmm5
	vmovss dword ptr [rbp + rdx - 320], xmm4
	add rdx, 4
	jmp .L176669
.L1766d6:
	vmovsd xmm1, qword ptr [rbp - 320]
	vbroadcastss xmm2, xmm9
	vmulps xmm1, xmm2, xmm1
	vmovlps qword ptr [rbp - 320], xmm1
	vmulss xmm1, xmm9, dword ptr [rbp - 312]
	vmovss dword ptr [rbp - 312], xmm1
	jmp .L176716
.L176701:
	mov edx, dword ptr [rip + camera_preset_index]
	xor esi, esi
	cmp edx, 5
	setl sil
	mov dword ptr [rip + int_2f3f70], esi
.L176716:
	vxorps xmm1, xmm1, xmm1
	xor edx, edx
.L17671c:
	cmp rdx, 3
	je .L176744
	vmovss xmm2, dword ptr [rbp + 4*rdx - 320]
	vaddss xmm3, xmm2, dword ptr [rax + 4*rdx + 112]
	vfmadd231ss xmm1, xmm2, xmm2
	vmovss dword ptr [rbx + 4*rdx + 432], xmm3
	inc rdx
	jmp .L17671c
.L176744:
	mov eax, dword ptr [rcx]
	vucomiss xmm0, dword ptr [rip + int_240918]
	mov dword ptr [rbx + 444], eax
	vmulss xmm2, xmm9, dword ptr [rbx + 468]
	vmaxss xmm2, xmm2, dword ptr [rip + int_2403c8]
	vmovss dword ptr [rbx + 468], xmm2
	jbe .L176786
	vdivss xmm0, xmm1, xmm0
	vsqrtss xmm0, xmm0, xmm0
	vmulss xmm0, xmm0, dword ptr [rbx + 500]
	vmovss dword ptr [rbx + 500], xmm0
.L176786:
	vmovss xmm0, dword ptr [rbx + 496]
	vdivss xmm0, xmm0, xmm9
	vmovss dword ptr [rbx + 496], xmm0
.L17679b:
	mov eax, dword ptr [rip + camera_preset_index]
	cmp eax, 5
	jl .L1767c9
	mov r14, qword ptr [rbx + 568]
	mov rdi, r14
	call is_valid_pointer
	test eax, eax
	je .L176927
	mov rax, qword ptr [r14 + 600]
	jmp .L176929
.L1767c9:
	mov ecx, dword ptr [rip + int_2f3f64]
	mov eax, dword ptr [rip + camera_preset_index]
	and dword ptr [rbp - 312], 0
	and qword ptr [rbp - 320], 0
	cmp ecx, 2
	lea edx, [rax - 1]
	sete cl
	cmp edx, 4
	setb dl
	and dl, cl
	cmp dl, 1
	jne .L17682b
	mov eax, eax
	lea rcx, [rip + camera_data_27cde0]
	imul rax, rax, 12
	vmovsd xmm0, qword ptr [rax + rcx - 12]
	vmovsd qword ptr [rbp - 320], xmm0
	vmovss xmm0, dword ptr [rax + rcx - 4]
	vaddss xmm0, xmm0, dword ptr [rip + int_23ffc8]
	vmovss dword ptr [rbp - 312], xmm0
.L17682b:
	vmovss xmm0, dword ptr [rip + int_240764]
	xor eax, eax
	lea rcx, [rip + camera_smoothed_values]
.L17683c:
	cmp rax, 12
	je .L176864
	vmovss xmm1, dword ptr [rbp + rax - 320]
	vmovss xmm2, dword ptr [rax + rcx]
	vsubss xmm1, xmm1, xmm2
	vfmadd132ss xmm1, xmm2, xmm0
	vmovss dword ptr [rax + rcx], xmm1
	add rax, 4
	jmp .L17683c
.L176864:
	vmovss xmm0, dword ptr [rip + camera_world_scale]
	vmovss xmm1, dword ptr [rip + camera_data_2f3f54]
	xor eax, eax
	vmulss xmm2, xmm0, dword ptr [rip + camera_smoothed_values]
.L17687e:
	cmp rax, 3
	je .L1768a5
	vmovss xmm3, dword ptr [rbx + 4*rax + 400]
	vfnmadd213ss xmm3, xmm2, dword ptr [rbx + 4*rax + 432]
	vmovss dword ptr [rbx + 4*rax + 432], xmm3
	inc rax
	jmp .L17687e
.L1768a5:
	vmulss xmm0, xmm0, xmm1
	vaddss xmm0, xmm0, dword ptr [rbx + 440]
	xor eax, eax
	vmovss dword ptr [rbx + 440], xmm0
	vmovss xmm0, dword ptr [rip + int_2f3f58]
	vaddss xmm0, xmm0, dword ptr [rip + int_23fd10]
	vmulss xmm0, xmm0, dword ptr [rbx + 464]
	vmovss dword ptr [rbx + 464], xmm0
.L1768db:
	cmp rax, 3
	je .L17690a
	vmovss xmm0, dword ptr [rbx + 4*rax + 400]
	vmovss xmm1, dword ptr [rip + dive_aim_offsets]
	vfnmadd213ss xmm1, xmm0, dword ptr [rbx + 4*rax + 432]
	vmovss dword ptr [rbx + 4*rax + 432], xmm1
	inc rax
	jmp .L1768db
.L17690a:
	vmovss xmm0, dword ptr [rip + camera_data_2f426c]
	vaddss xmm0, xmm0, dword ptr [rbx + 440]
	vmovss dword ptr [rbx + 440], xmm0
	jmp .L176d03
.L176927:
	xor eax, eax
.L176929:
	test rax, rax
	mov r15d, dword ptr [rip + camera_preset_index]
	setne cl
	cmp rax, qword ptr [rip + camera_target_vehicle]
	sete r13b
	and r13b, cl
	cmp r13b, 1
	jne .L176abd
	cmp qword ptr [r14], GAME_A6DF1D8
	sete r14b
	cmp r15d, 5
	jl .L176cf5
.L176963:
	vxorps xmm0, xmm0, xmm0
	vmovss xmm1, dword ptr [rip + int_240764]
	vbroadcastss xmm2, dword ptr [rip + int_2400fc]
	vmovups ymmword ptr [rbp - 296], ymm0
	vmovups ymmword ptr [rbp - 316], ymm0
	vmovss xmm0, dword ptr [GAME_EB9961C]
	mov cl, byte ptr [rip + byte_2f4061]
	vminss xmm1, xmm1, xmm0
	vcmpltss xmm0, xmm0, dword ptr [rip + int_2400fc]
	vblendvps xmm0, xmm1, xmm2, xmm0
	vmovss xmm1, dword ptr [rip + int_2f4028]
	vmovss dword ptr [rbp - 320], xmm0
	vmovaps xmmword ptr [rbp - 64], xmm0
	vmovss dword ptr [rbp - 288], xmm1
	mov byte ptr [rbp - 268], cl
	test r13b, r13b
	je .L176aff
	vmovsd xmm1, qword ptr [rax + 80]
	vmovsd qword ptr [rbp - 316], xmm1
	vmovss xmm0, dword ptr [rax + 88]
	vmovss dword ptr [rbp - 308], xmm0
	vmovss xmm0, dword ptr [rax + 72]
	vmovss dword ptr [rbp - 292], xmm0
	vbroadcastss xmm0, dword ptr [rip + int_2402b4]
	vxorps xmm0, xmm1, xmm0
	vmovshdup xmm1, xmm1
	call arctangent_of_pair
	vmovss dword ptr [rip + camera_int_2f401c], xmm0
	cmp byte ptr [rip + data_2f405f], 0
	je .L176b0e
	vmovsd xmm0, qword ptr [rax + 112]
	vmovsd xmm1, qword ptr [rip + camera_block_2f400c]
	vpmovsxwd xmm2, qword ptr [rip + camera_data_2f4018]
	vsubps xmm0, xmm0, xmm1
	vmovd xmm1, dword ptr [rax + 124]
	vpmovsxwd xmm1, xmm1
	vpsubd xmm1, xmm1, xmm2
	vbroadcastss xmm2, dword ptr [rip + int_2409f8]
	vcvtdq2ps xmm1, xmm1
	vmulps xmm1, xmm1, xmm2
	vaddps xmm0, xmm0, xmm1
	vxorps xmm1, xmm1, xmm1
	vmovlps qword ptr [rbp - 304], xmm0
	vmovshdup xmm2, xmm0
	vfmadd213ss xmm0, xmm0, xmm1
	vfmadd213ss xmm2, xmm2, xmm0
	vmovss xmm0, dword ptr [rax + 120]
	vsubss xmm0, xmm0, dword ptr [rip + camera_data_2f4014]
	vaddss xmm0, xmm0, xmm1
	vmovups xmm1, xmmword ptr [rax + 112]
	vfmadd231ss xmm2, xmm0, xmm0
	vucomiss xmm2, dword ptr [rip + int_24076c]
	vmovups xmmword ptr [rip + camera_block_2f400c], xmm1
	jbe .L176b27
	and qword ptr [rbp - 304], 0
	mov byte ptr [rip + is_follow_camera_active], 0
	jmp .L176b23
.L176abd:
	cmp r15d, 5
	jl .L176cf5
	cmp byte ptr [rip + data_2f405f], 0
	je .L176cf5
	xor r14d, r14d
	cmp byte ptr [rip + camera_short_2f405e], 0
	jne .L176963
	vmovss xmm0, dword ptr [rip + camera_int_2f4020]
	vucomiss xmm0, dword ptr [rip + int_23fd10]
	jb .L176963
	jmp .L176cf5
.L176aff:
	vmovss xmm0, dword ptr [rip + camera_world_scale]
	vmovss dword ptr [rbp - 80], xmm0
	jmp .L176b40
.L176b0e:
	and qword ptr [rbp - 304], 0
	vmovups xmm0, xmmword ptr [rax + 112]
	vmovups xmmword ptr [rip + camera_block_2f400c], xmm0
.L176b23:
	vxorps xmm0, xmm0, xmm0
.L176b27:
	vmovss xmm1, dword ptr [rip + camera_world_scale]
	vdivss xmm0, xmm0, xmm1
	vmovss dword ptr [rbp - 80], xmm1
	vmovss dword ptr [rbp - 296], xmm0
.L176b40:
	and qword ptr [rbp - 240], 0
	and dword ptr [rbp - 232], 0
	vbroadcastss xmm1, dword ptr [rip + int_2402b4]
	lea eax, [r15 - 5]
	vmovss xmm0, dword ptr [rbx + 400]
	mov dword ptr [rbp - 112], eax
	vxorps xmm0, xmm0, xmm1
	vmovss xmm1, dword ptr [rbx + 404]
	call arctangent_of_pair
	vmovss dword ptr [rbp - 228], xmm0
	vmovss xmm0, dword ptr [rbx + 408]
	vzeroupper
	call arccosine_clamped
	vmovss dword ptr [rbp - 224], xmm0
	vbroadcastss xmm1, dword ptr [rip + int_2402b4]
	vmovss xmm0, dword ptr [rbx + 392]
	vxorps xmm0, xmm0, xmm1
	vmovss xmm1, dword ptr [rbx + 424]
	call arctangent_of_pair
	vmovss dword ptr [rbp - 220], xmm0
	vmovss xmm3, dword ptr [rbp - 80]
	xor eax, eax
	lea r12, [rip + camera_target_vehicle]
	vmovss xmm0, dword ptr [rbx + 464]
	vdivss xmm0, xmm0, dword ptr [rbp - 44]
	vmovss dword ptr [rbp - 216], xmm0
	vmovups xmm0, xmmword ptr [rbp - 228]
	vmovups xmmword ptr [rbp - 180], xmm0
	vmovups xmm0, xmmword ptr [rbp - 240]
	vmovaps xmmword ptr [rbp - 192], xmm0
	vmovss xmm0, dword ptr [rip + int_2409f8]
.L176c0d:
	cmp rax, 6
	je .L176c5c
	vxorps xmm1, xmm1, xmm1
	cmp rax, 4
	je .L176c35
	movsx ecx, word ptr [rbx + rax + 444]
	movsx edx, word ptr [rax + r12 + 120]
	sub ecx, edx
	vcvtsi2ss xmm1, xmm15, ecx
	vmulss xmm1, xmm1, xmm0
.L176c35:
	vmovss xmm2, dword ptr [rbx + 2*rax + 432]
	vsubss xmm2, xmm2, dword ptr [r12 + 2*rax + 108]
	vaddss xmm1, xmm2, xmm1
	vdivss xmm1, xmm1, xmm3
	vmovss dword ptr [rbp + 2*rax - 240], xmm1
	add rax, 2
	jmp .L176c0d
.L176c5c:
	test r13b, r13b
	je .L176cca
	cmp byte ptr [rip + data_2f405f], 0
	je .L176c73
	cmp byte ptr [rip + camera_byte_2f4060], r14b
	je .L176cae
.L176c73:
	vmovss xmm0, dword ptr [rip + camera_int_2f401c]
	lea rdi, [rip + camera_block_2f3fd4]
	lea rsi, [rbp - 240]
	push 1
	pop rdx
	vzeroupper
	call rotate_quaternion_about_axis
	mov byte ptr [rip + camera_byte_2f4060], r14b
	mov word ptr [rip + camera_short_2f405e], 256
	mov dword ptr [rip + camera_int_2f4020], 1065353216
.L176cae:
	mov rax, qword ptr [rip + camera_pool_object_two]
	test rax, rax
	je .L176e01
	mov eax, dword ptr [rax + 36]
	shr al
	and al, 1
	jmp .L176e03
.L176cca:
	vmovss xmm1, dword ptr [rbp - 236]
	vmovss xmm0, dword ptr [rbp - 240]
	vmulss xmm1, xmm1, xmm1
	vfmadd231ss xmm1, xmm0, xmm0
	vsqrtss xmm0, xmm1, xmm1
	vucomiss xmm0, dword ptr [rip + int_240238]
	jbe .L176e41
.L176cf5:
	xor eax, eax
	mov byte ptr [rip + data_2f405f], al
	mov byte ptr [rip + is_follow_camera_active], al
.L176d03:
	mov eax, dword ptr [rip + camera_view_mode]
	lea r15, [rbp - 320]
	lea r13, [rbx + 384]
	and eax, -5
	cmp eax, 1
	jne .L177c43
	cmp dword ptr [rip + camera_view_setup_step], 0
	je .L177c43
	mov edi, dword ptr [rip + camera_working_data]
	vzeroupper
	call get_pool_object_by_handle
	test rax, rax
	je .L177c43
	cmp dword ptr [rip + camera_view_mode], 5
	mov r12, rax
	jne .L176dbc
	call is_load_stage_reached
	test eax, eax
	je .L176df4
	vmovss xmm2, dword ptr [GAME_EB9961C]
	vmovss xmm1, dword ptr [rip + sky_flight_elapsed_seconds]
	mov eax, dword ptr [rip + sky_flight_stage]
	cmp eax, 9
	jne .L177315
	vxorps xmm0, xmm0, xmm0
	vucomiss xmm2, xmm0
	jbe .L177315
	cmp dword ptr [rip + is_game_input_blocked], 0
	jne .L177315
	vmovss dword ptr [rbp - 64], xmm2
	vmovss dword ptr [rbp - 44], xmm1
	call is_in_first_person_view
	test eax, eax
	je .L1772ff
	vmovss xmm1, dword ptr [rbp - 44]
	jmp .L177315
.L176dbc:
	vmovss xmm0, dword ptr [GAME_EB9961C]
	lea rdi, [rbx + 400]
	call move_free_camera
	lea rdx, [rip + free_camera_position_xy]
	mov rdi, r12
	mov rsi, r13
	call write_camera_transform
	mov eax, dword ptr [rip + menu_frame_counter]
	mov dword ptr [rip + int_2d8010], eax
	jmp .L177c43
.L176df4:
	mov rdi, r12
	call update_drone_flight
	jmp .L177c43
.L176e01:
	xor eax, eax
.L176e03:
	mov byte ptr [rip + byte_2f4063], al
	mov cl, byte ptr [rip + is_camera_pool_flag_wanted]
	test cl, cl
	je .L176e26
	mov rdx, qword ptr [rip + camera_pool_object_one]
	test dword ptr [rdx + 340], 4
	jne .L176e53
.L176e26:
	vmovss xmm0, dword ptr [rip + camera_minimum_clip_value]
	cmp byte ptr [rip + byte_2f4062], 0
	je .L176e74
	vmaxss xmm0, xmm0, dword ptr [rip + int_240038]
	jmp .L176e74
.L176e41:
	cmp byte ptr [rip + data_2f405f], 0
	je .L176c73
	jmp .L176cae
.L176e53:
	vmovss xmm0, dword ptr [rip + camera_minimum_clip_value]
	xor edx, edx
	cmp byte ptr [GAME_D05CEC0], 0
	lea rsi, [rip + camera_data_243710]
	sete dl
	vmaxss xmm0, xmm0, dword ptr [rsi + 4*rdx]
.L176e74:
	vsubss xmm1, xmm0, dword ptr [rbp - 64]
	vxorps xmm0, xmm0, xmm0
	add r15d, -4
	xor edx, edx
	vucomiss xmm0, xmm1
	vmovss dword ptr [rip + camera_minimum_clip_value], xmm1
	cmovb r15d, edx
	test cl, cl
	cmove r15d, edx
	test r14b, r14b
	cmove r15d, edx
	movzx edx, byte ptr [rip + camera_short_2f405e]
	cmp r15d, edx
	jne .L176eb6
	vmovss xmm0, dword ptr [rip + camera_int_2f4020]
	jmp .L176ee4
.L176eb6:
	mov byte ptr [rip + camera_short_2f405e], r15b
	mov byte ptr [rip + is_follow_camera_active], 0
	vmovups xmm1, xmmword ptr [rip + camera_block_2f3fd4]
	vmovups xmmword ptr [rip + camera_block_2f3ff0], xmm1
	vmovups xmm1, xmmword ptr [rip + camera_data_2f3fe0]
	vmovups xmmword ptr [rip + camera_data_2f3ffc], xmm1
.L176ee4:
	vmovaps xmm1, xmmword ptr [rbp - 64]
	vdivss xmm1, xmm1, dword ptr [rip + int_23ff64]
	vaddss xmm0, xmm1, xmm0
	vmovss dword ptr [rip + camera_int_2f4020], xmm0
	test r15d, r15d
	je .L176f6b
	mov cl, byte ptr [rip + right_stick_x]
	mov dl, byte ptr [rip + right_stick_y]
	vmovsd xmm0, qword ptr [rbp - 228]
	add cl, 107
	vmovsd qword ptr [rbp - 284], xmm0
	movzx esi, byte ptr [rip + left_stick_x]
	add esi, -128
	cmp cl, -41
	vcvtsi2ss xmm0, xmm15, esi
	vdivss xmm0, xmm0, dword ptr [rip + int_2403d8]
	setb sil
	add dl, 107
	cmp dl, -41
	setb cl
	or cl, sil
	vmovss dword ptr [rbp - 276], xmm0
	mov byte ptr [rbp - 271], al
	mov byte ptr [rbp - 272], cl
	cmp dword ptr [rip + is_menu_open], 0
	je .L176f8d
	xor eax, eax
	jmp .L176f98
.L176f6b:
	vmovups xmm2, xmmword ptr [rbp - 228]
	vmovups xmm1, xmmword ptr [rbp - 240]
	vmovups xmmword ptr [rbp - 180], xmm2
	vmovaps xmmword ptr [rbp - 192], xmm1
	jmp .L176fda
.L176f8d:
	mov eax, dword ptr [rip + pressed_pad_buttons]
	shr eax, 9
	and al, 1
.L176f98:
	mov byte ptr [rbp - 270], al
	mov esi, dword ptr [rbp - 112]
	cmp dword ptr [rip + is_menu_open], 0
	je .L176fae
	xor eax, eax
	jmp .L176fb9
.L176fae:
	mov eax, dword ptr [rip + pressed_pad_buttons]
	shr eax, 8
	and al, 1
.L176fb9:
	lea rdi, [rbp - 320]
	lea rdx, [rbp - 192]
	mov byte ptr [rdi + 51], al
	vzeroupper
	call update_follow_camera
	vmovss xmm0, dword ptr [rip + camera_int_2f4020]
.L176fda:
	vmovss xmm1, dword ptr [rip + int_23fd10]
	vucomiss xmm1, xmm0
	vmovss xmm1, dword ptr [rip + camera_int_2f401c]
	jbe .L1770da
	mov r14, rbx
	call smoothstep_unit
	vmovaps xmmword ptr [rbp - 80], xmm0
	lea rsi, [rip + camera_block_2f3ff0]
	lea rdi, [rbp - 448]
	vmovaps xmm0, xmm1
	xor edx, edx
	xor ebx, ebx
	vmovss dword ptr [rbp - 64], xmm1
	vzeroupper
	call rotate_quaternion_about_axis
	vmovaps xmm6, xmmword ptr [rbp - 80]
.L177029:
	cmp rbx, 3
	je .L177058
	vmovss xmm0, dword ptr [rbp + 4*rbx - 448]
	vmovss xmm1, dword ptr [rbp + 4*rbx - 192]
	vsubss xmm1, xmm1, xmm0
	vfmadd213ss xmm1, xmm6, xmm0
	vmovss dword ptr [rbp + 4*rbx - 192], xmm1
	inc rbx
	jmp .L177029
.L177058:
	vmovss xmm0, dword ptr [rbp - 180]
	vmovups xmm4, xmmword ptr [rbp - 436]
	vmovss xmm3, dword ptr [rbp - 168]
	vmovss xmm1, dword ptr [rbp - 176]
	vmovss xmm2, dword ptr [rbp - 172]
	vsubss xmm5, xmm1, dword ptr [rbp - 432]
	vsubss xmm1, xmm2, dword ptr [rbp - 428]
	vsubss xmm3, xmm3, dword ptr [rbp - 424]
	vsubss xmm0, xmm0, xmm4
	call wrap_angle_signed
	vmovaps xmm2, xmm0
	vmovaps xmm0, xmm1
	call wrap_angle_signed
	vinsertps xmm1, xmm2, xmm5, 16
	mov rbx, r14
	vinsertps xmm0, xmm1, xmm0, 32
	vbroadcastss xmm1, xmm6
	vinsertps xmm0, xmm0, xmm3, 48
	vfmadd213ps xmm1, xmm0, xmm4
	vmovups xmmword ptr [rbp - 180], xmm1
	vmovss xmm1, dword ptr [rbp - 64]
.L1770da:
	lea rdi, [rip + camera_block_2f3fd4]
	lea rsi, [rbp - 192]
	push 1
	pop rdx
	vmovaps xmm0, xmm1
	vzeroupper
	call rotate_quaternion_about_axis
	test r15d, r15d
	jne .L177112
	vmovss xmm0, dword ptr [rip + camera_int_2f4020]
	vucomiss xmm0, dword ptr [rip + int_23fd10]
	jae .L176d03
.L177112:
	vmovss xmm2, dword ptr [rbp - 180]
	vmovaps xmm0, xmm2
	call sine_radians
	vmovaps xmm1, xmm0
	vmovaps xmm0, xmm2
	call cosine_radians
	vmovss xmm3, dword ptr [rbp - 176]
	vmovaps xmm2, xmm0
	vmovaps xmm0, xmm3
	call sine_radians
	vmovaps xmm4, xmm0
	vmovaps xmm0, xmm3
	call cosine_radians
	vmovss xmm5, dword ptr [rbp - 172]
	vmovaps xmm3, xmm0
	vmovaps xmm0, xmm5
	call sine_radians
	vmovaps xmm6, xmm0
	vmovaps xmm0, xmm5
	call cosine_radians
	vmulss xmm5, xmm1, xmm4
	vmulss xmm10, xmm2, xmm4
	vbroadcastss xmm9, dword ptr [rip + int_2402b4]
	xor eax, eax
	vmulss xmm7, xmm5, xmm6
	vmulss xmm8, xmm10, xmm6
	vfmsub231ss xmm7, xmm2, xmm0
	vfmadd231ss xmm8, xmm1, xmm0
	vmovss dword ptr [rbp - 384], xmm7
	vmovss dword ptr [rbp - 380], xmm8
	vxorps xmm8, xmm9, xmm3
	vmulss xmm8, xmm8, xmm6
	vmovss dword ptr [rbp - 376], xmm8
	vxorps xmm8, xmm9, xmm1
	vmulss xmm9, xmm2, xmm3
	vmulss xmm8, xmm8, xmm3
	vmovss dword ptr [rbp - 372], xmm8
	vmovss dword ptr [rbp - 368], xmm9
	vmovss dword ptr [rbp - 364], xmm4
	vmulss xmm4, xmm5, xmm0
	vfmadd231ss xmm4, xmm6, xmm2
	vmovss dword ptr [rbp - 360], xmm4
	vmulss xmm4, xmm10, xmm0
	vmulss xmm0, xmm3, xmm0
	vfmsub231ss xmm4, xmm1, xmm6
	vmovss dword ptr [rbp - 356], xmm4
	vmovss dword ptr [rbp - 352], xmm0
	vmovss xmm0, dword ptr [rip + camera_world_scale]
.L177213:
	cmp rax, 3
	je .L17726d
	vmovss xmm1, dword ptr [rbp + 4*rax - 384]
	vmovss dword ptr [rbx + 4*rax + 384], xmm1
	vmovss xmm1, dword ptr [rbp + 4*rax - 372]
	vmovss dword ptr [rbx + 4*rax + 400], xmm1
	vmovss xmm1, dword ptr [rbp + 4*rax - 360]
	vmovss dword ptr [rbx + 4*rax + 416], xmm1
	vmovss xmm1, dword ptr [rbp + 4*rax - 192]
	vfmadd213ss xmm1, xmm0, dword ptr [r12 + 4*rax + 108]
	vmovss dword ptr [rbx + 4*rax + 432], xmm1
	inc rax
	jmp .L177213
.L17726d:
	mov eax, dword ptr [rip + camera_data_2f4018]
	vmovss xmm0, dword ptr [rbp - 44]
	mov dword ptr [rbx + 444], eax
	vmulss xmm0, xmm0, dword ptr [rbp - 168]
	vminss xmm0, xmm0, dword ptr [rip + int_23fd30]
	vmovss dword ptr [rbx + 464], xmm0
	jmp .L176d03
.L17729b:
	cmp qword ptr [r14], GAME_A6DEF70
	jne .L179a0b
	vucomiss xmm9, dword ptr [rip + int_23fd10]
	jne .L1772b8
	jnp .L179a0b
.L1772b8:
	vmovss xmm1, dword ptr [rbp - 320]
	vmovss xmm2, dword ptr [rbp - 316]
	vmovss xmm3, dword ptr [rbp - 312]
	xor edx, edx
.L1772d2:
	cmp rdx, 12
	je .L179a16
	vmulss xmm4, xmm2, dword ptr [rax + 4*rdx + 68]
	vfmadd231ss xmm4, xmm1, dword ptr [rax + 4*rdx + 64]
	vfmadd231ss xmm4, xmm3, dword ptr [rax + 4*rdx + 72]
	vmovss dword ptr [rbp + rdx - 384], xmm4
	add rdx, 4
	jmp .L1772d2
.L1772ff:
	vmovss xmm0, dword ptr [rbp - 64]
	vmovss xmm1, dword ptr [rbp - 44]
	vminss xmm0, xmm0, dword ptr [rip + int_240764]
	vaddss xmm1, xmm1, xmm0
.L177315:
	mov al, byte ptr [rip + sky_flight_target_status]
	cmp al, 1
	je .L177329
	mov al, byte ptr [rip + sky_flight_target_status]
	cmp al, 2
	jne .L17733b
.L177329:
	vucomiss xmm1, dword ptr [rip + sky_flight_descent_time]
	jbe .L17733b
	vmovss xmm1, dword ptr [rip + sky_flight_descent_time]
.L17733b:
	vucomiss xmm1, dword ptr [rip + sky_flight_end_time]
	jbe .L17734d
	vmovss xmm1, dword ptr [rip + sky_flight_end_time]
.L17734d:
	vmovss dword ptr [rbp - 44], xmm1
	vmovss dword ptr [rip + sky_flight_elapsed_seconds], xmm1
	vbroadcastss xmm2, dword ptr [rip + int_2409f8]
	vmovd xmm0, dword ptr [rbx + 444]
	vmovsd xmm1, qword ptr [rbx + 432]
	mov r14d, dword ptr [rip + sky_camera_path_index]
	mov edi, r14d
	vpmovsxwd xmm0, xmm0
	vcvtdq2ps xmm0, xmm0
	vfmadd213ps xmm2, xmm0, xmm1
	vmovlps qword ptr [rbp - 448], xmm2
	vmovss xmm0, dword ptr [rbx + 440]
	vmovss dword ptr [rbp - 440], xmm0
	vmovss xmm0, dword ptr [rbx + 464]
	vmovss dword ptr [rbp - 456], xmm0
	call get_flight_stage_weight
	vmovss xmm1, dword ptr [rbp - 44]
	vsubss xmm0, xmm1, xmm0
	vxorps xmm1, xmm1, xmm1
	vucomiss xmm1, xmm0
	jbe .L1774a1
	vaddss xmm0, xmm0, dword ptr [rip + int_2403d0]
	vmovss dword ptr [rbp - 80], xmm0
	vdivss xmm0, xmm0, dword ptr [rip + camera_int_240430]
	call smootherstep
	vmovss dword ptr [rbp - 64], xmm0
	vmovss xmm0, dword ptr [rip + sky_flight_heading]
	vmovss xmm1, dword ptr [rbp - 44]
	lea rsi, [rbp - 320]
	mov edi, r14d
	vaddss xmm0, xmm0, dword ptr [rip + int_240844]
	call evaluate_camera_path_pose
	vmovss xmm1, dword ptr [rbp - 64]
	vxorps xmm0, xmm0, xmm0
	vucomiss xmm0, xmm1
	jae .L177ab5
	vmovss xmm1, dword ptr [rip + data_2d8eb0]
	vucomiss xmm1, xmm0
	ja .L177ab5
	vmovss xmm1, dword ptr [rip + data_2d8e94]
	vmovss xmm2, dword ptr [rip + int_23fff4]
	xor eax, eax
	lea rcx, [rip + camera_working_data]
	lea rdx, [rip + sky_flight_stage]
.L177457:
	cmp rax, 12
	je .L17788e
	vucomiss xmm1, xmm0
	jbe .L177472
	vmovss xmm3, dword ptr [rax + rdx + 1552]
	jmp .L177480
.L177472:
	vmovaps xmm3, xmm2
	cmp rax, 8
	je .L177480
	vxorps xmm3, xmm3, xmm3
.L177480:
	vaddss xmm3, xmm3, dword ptr [rax + rcx + 140]
	vsubss xmm3, xmm3, dword ptr [rbp + rax - 272]
	vmovss dword ptr [rbp + rax - 384], xmm3
	add rax, 4
	jmp .L177457
.L1774a1:
	vmovss dword ptr [rbp - 336], xmm0
	vdivss xmm0, xmm0, dword ptr [rip + int_2404e4]
	call smootherstep
	vmovss dword ptr [rbp - 80], xmm0
	vmovss xmm0, dword ptr [rbp - 336]
	vaddss xmm0, xmm0, dword ptr [rip + camera_int_240630]
	vmovss dword ptr [rbp - 560], xmm0
	vdivss xmm0, xmm0, dword ptr [rip + int_240068]
	vmovss dword ptr [rbp - 112], xmm0
	vaddss xmm0, xmm0, dword ptr [rip + camera_int_2400a0]
	vdivss xmm0, xmm0, dword ptr [rip + int_240a28]
	call smootherstep
	vmovss dword ptr [rbp - 88], xmm0
	vmovss xmm0, dword ptr [rip + data_2d8e94]
	and qword ptr [rbp - 240], 0
	mov dword ptr [rbp - 232], 1057300152
	vmovss dword ptr [rbp - 64], xmm0
	vmovss xmm0, dword ptr [rip + data_2d8e88]
	vmovss dword ptr [rbp - 120], xmm0
	vmovss xmm0, dword ptr [rip + sky_flight_path_end]
	vmovss dword ptr [rbp - 544], xmm0
	vmovss xmm0, dword ptr [rbp - 112]
	vdivss xmm0, xmm0, dword ptr [rip + int_24091c]
	call smootherstep
	vmovss dword ptr [rbp - 116], xmm0
	vmovss xmm0, dword ptr [rip + data_2d8e9c]
	vmovss dword ptr [rbp - 480], xmm0
	vmovss xmm0, dword ptr [rbp - 112]
	vaddss xmm0, xmm0, dword ptr [rip + int_24022c]
	vaddss xmm0, xmm0, xmm0
	call smootherstep
	vmovaps xmm1, xmm0
	vmovss xmm0, dword ptr [rip + int_24091c]
	vmovss xmm3, dword ptr [rbp - 64]
	vxorps xmm2, xmm2, xmm2
	vmulss xmm0, xmm0, dword ptr [rbp - 80]
	vucomiss xmm3, xmm2
	vcmpltss xmm2, xmm2, xmm3
	vandnps xmm0, xmm2, xmm0
	vmovss xmm2, dword ptr [rbp - 120]
	vsubss xmm2, xmm2, xmm0
	vmovss xmm0, dword ptr [rbp - 544]
	vsubss xmm0, xmm0, xmm2
	vfmadd132ss xmm0, xmm2, dword ptr [rbp - 116]
	ja .L1775c7
	vmovss xmm2, dword ptr [rip + int_240714]
	vmovss dword ptr [rbp - 480], xmm2
.L1775c7:
	vmovss xmm2, dword ptr [rip + int_23ff80]
	vsubss xmm2, xmm2, xmm0
	vfmadd213ss xmm1, xmm2, xmm0
	vmovss xmm0, dword ptr [rip + data_2d8e84]
	ja .L1775f5
	vmovss xmm2, dword ptr [rbp - 80]
	vmulss xmm2, xmm2, dword ptr [rip + int_2401e0]
	vmulss xmm2, xmm2, xmm0
	jmp .L1775fd
.L1775f5:
	vmovss xmm2, dword ptr [rip + data_2d8e98]
.L1775fd:
	vmovss xmm4, dword ptr [rip + int_240844]
	vmovss xmm3, dword ptr [rip + int_23fd10]
	vmovss xmm5, dword ptr [rbp - 88]
	vmovss xmm6, dword ptr [rbp - 480]
	lea rdi, [rbp - 384]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x79,0xa9,0x25,0x56,0x18,0x16,0x00
.else
	.byte 0xc4,0xe2,0x79,0xa9,0x25,0x60,0x14,0x16,0x00
.endif
	vsubss xmm3, xmm3, xmm5
	vmulss xmm0, xmm5, xmm4
	vfmadd231ss xmm0, xmm2, xmm3
	vmovss xmm2, dword ptr [rip + int_2405fc]
	vsubss xmm2, xmm2, xmm6
	vfmadd213ss xmm2, xmm5, xmm6
	call compute_orbit_offset
	vmovss xmm0, dword ptr [rbp - 64]
	vxorps xmm1, xmm1, xmm1
	vucomiss xmm0, xmm1
	jbe .L1776b2
	vmovss xmm0, dword ptr [rbp - 112]
	vdivss xmm0, xmm0, dword ptr [rip + int_240980]
	call smootherstep
	vmovss xmm1, dword ptr [rip + int_23fd10]
	xor eax, eax
	lea rcx, [rip + sky_flight_stage]
	vsubss xmm0, xmm1, xmm0
.L177683:
	cmp rax, 3
	je .L1776b2
	vmovss xmm1, dword ptr [rcx + 4*rax + 1552]
	vmovss xmm2, dword ptr [rbp + 4*rax - 240]
	vsubss xmm1, xmm1, xmm2
	vfmadd213ss xmm1, xmm0, xmm2
	vmovss dword ptr [rbp + 4*rax - 240], xmm1
	inc rax
	jmp .L177683
.L1776b2:
	xor eax, eax
.L1776b4:
	cmp rax, 3
	je .L1776e2
	vmovss xmm0, dword ptr [rbp + 4*rax - 240]
	and dword ptr [rbp + 4*rax - 260], 0
	vsubss xmm0, xmm0, dword ptr [rbp + 4*rax - 384]
	vmovss dword ptr [rbp + 4*rax - 192], xmm0
	inc rax
	jmp .L1776b4
.L1776e2:
	lea rdi, [rbp - 192]
	call normalize_path_vector
	vmovss xmm0, dword ptr [rip + int_23fd10]
	vmovss xmm4, dword ptr [rbp - 64]
	vsubss xmm0, xmm0, dword ptr [rbp - 80]
	push 35
	pop rax
	vmovss xmm1, dword ptr [rip + int_240138]
	lea rcx, [rip + camera_working_data]
.L177712:
	cmp rax, 38
	je .L17774f
	vxorps xmm2, xmm2, xmm2
	vucomiss xmm4, xmm2
	jbe .L17772f
	vmulss xmm2, xmm1, dword ptr [rbp + 4*rax - 332]
	vmulss xmm2, xmm0, xmm2
.L17772f:
	vmovss xmm3, dword ptr [rcx + 4*rax]
	vaddss xmm3, xmm3, dword ptr [rbp + 4*rax - 524]
	vsubss xmm2, xmm3, xmm2
	vmovss dword ptr [rbp + 4*rax - 412], xmm2
	inc rax
	jmp .L177712
.L17774f:
	lea r14, [rbp - 320]
	lea rsi, [rbp - 192]
	vxorps xmm0, xmm0, xmm0
	mov rdi, r14
	call build_camera_axes
	vmovss xmm0, dword ptr [rip + data_2d8e90]
	vmovss xmm1, dword ptr [rip + int_2400c4]
	vmovss xmm2, dword ptr [rbp - 88]
	vsubss xmm1, xmm1, xmm0
	vfmadd213ss xmm2, xmm1, xmm0
	vmovss xmm1, dword ptr [rbp - 336]
	vucomiss xmm1, dword ptr [rip + int_2404e4]
	vmovss dword ptr [r14 + 72], xmm2
	jbe .L177ab5
	vmovss xmm0, dword ptr [rbp - 560]
	vaddss xmm0, xmm0, dword ptr [rip + camera_int_240000]
	vdivss xmm0, xmm0, dword ptr [rip + camera_int_240520]
	call smootherstep
	xor eax, eax
	lea r14, [rbx + 384]
.L1777c9:
	cmp rax, 12
	je .L177841
	vmovss xmm2, dword ptr [rbp + rax - 448]
	vmovss xmm1, dword ptr [rbp + rax - 272]
	vsubss xmm2, xmm2, xmm1
	vfmadd213ss xmm2, xmm0, xmm1
	vmovss dword ptr [rbp + rax - 272], xmm2
	vmovss xmm3, dword ptr [rbx + rax + 400]
	vmovss xmm1, dword ptr [rbp + rax - 304]
	vmovss xmm2, dword ptr [rbp + rax - 288]
	vsubss xmm3, xmm3, xmm1
	vfmadd213ss xmm3, xmm0, xmm1
	vmovss dword ptr [rbp + rax - 384], xmm3
	vmovss xmm1, dword ptr [rbx + rax + 416]
	vsubss xmm1, xmm1, xmm2
	vfmadd213ss xmm1, xmm0, xmm2
	vmovss dword ptr [rbp + rax - 240], xmm1
	add rax, 4
	jmp .L1777c9
.L177841:
	vucomiss xmm0, dword ptr [rip + int_23fd10]
	jae .L17786e
	lea rdi, [rbp - 384]
	vmovss dword ptr [rbp - 64], xmm0
	call normalize_path_vector
	vmovss xmm1, dword ptr [rip + int_2403e8]
	vucomiss xmm1, xmm0
	jbe .L17797f
.L17786e:
	xor eax, eax
.L177870:
	cmp rax, 12
	je .L177972
	vmovss xmm0, dword ptr [r14 + 4*rax]
	vmovss dword ptr [rbp + 4*rax - 320], xmm0
	inc rax
	jmp .L177870
.L17788e:
	lea rdi, [rbp - 384]
	call normalize_path_vector
	vmovss xmm4, dword ptr [rbp - 64]
	vmovss xmm0, dword ptr [rip + int_23fd10]
	vmovss xmm2, dword ptr [rbp - 312]
	vmovss xmm1, dword ptr [rbp - 296]
	xor eax, eax
	vsubss xmm0, xmm0, xmm4
.L1778bd:
	cmp rax, 3
	je .L1778e4
	vmulss xmm3, xmm4, dword ptr [rbp + 4*rax - 384]
	vfmadd231ss xmm3, xmm0, dword ptr [rbp + 4*rax - 304]
	vmovss dword ptr [rbp + 4*rax - 384], xmm3
	inc rax
	jmp .L1778bd
.L1778e4:
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x71,0xad,0x0d,0x23,0x84,0x0c,0x00
.else
	.byte 0xc4,0xe2,0x71,0xad,0x0d,0xad,0x84,0x0c,0x00
.endif
	vbroadcastss xmm3, dword ptr [rip + int_2402b4]
	lea r14, [rbp - 384]
	mov rdi, r14
	vaddss xmm1, xmm1, dword ptr [rip + int_2408b8]
	vxorps xmm2, xmm2, xmm3
	vsqrtss xmm1, xmm1, xmm1
	vdivss xmm1, xmm2, xmm1
	vmulss xmm0, xmm0, xmm1
	vmovss dword ptr [rbp - 64], xmm0
	call normalize_path_vector
	vmovss xmm0, dword ptr [rbp - 64]
	mov rdi, r15
	mov rsi, r14
	call build_camera_axes
	vmovss xmm1, dword ptr [rbp - 248]
	vmovss xmm0, dword ptr [rip + data_2d8e90]
	vsubss xmm0, xmm0, xmm1
	vmovss dword ptr [rbp - 112], xmm1
	vmovss dword ptr [rbp - 64], xmm0
	vmovss xmm0, dword ptr [rbp - 80]
	vdivss xmm0, xmm0, dword ptr [rip + int_2403d0]
	call smootherstep
	vmovss xmm1, dword ptr [rbp - 112]
	vfmadd132ss xmm0, xmm1, dword ptr [rbp - 64]
	jmp .L177aad
.L177972:
	vmovss xmm0, dword ptr [rbp - 456]
	jmp .L177aad
.L17797f:
	vmovsd xmm1, qword ptr [rbp - 380]
	vmovss xmm2, dword ptr [rbp - 384]
	xor eax, eax
	vmovshdup xmm0, xmm1
	vmovaps xmmword ptr [rbp - 112], xmm1
	vmulss xmm1, xmm1, dword ptr [rbp - 236]
	vmovaps xmmword ptr [rbp - 80], xmm2
	vfmadd231ss xmm1, xmm2, dword ptr [rbp - 240]
	vfmadd231ss xmm1, xmm0, dword ptr [rbp - 232]
	vbroadcastss xmm0, dword ptr [rip + int_2402b4]
	vxorps xmm0, xmm1, xmm0
.L1779c6:
	cmp rax, 3
	je .L1779ed
	vmovss xmm1, dword ptr [rbp + 4*rax - 384]
	vfmadd213ss xmm1, xmm0, dword ptr [rbp + 4*rax - 240]
	vmovss dword ptr [rbp + 4*rax - 240], xmm1
	inc rax
	jmp .L1779c6
.L1779ed:
	lea r14, [rbp - 240]
	mov rdi, r14
	call normalize_path_vector
	vmovaps xmm4, xmmword ptr [rbp - 80]
	vmovaps xmm5, xmmword ptr [rbp - 112]
	vmovsd xmm1, qword ptr [r14 + 4]
	vmovss xmm0, dword ptr [r14]
	xor eax, eax
	vbroadcastss xmm2, xmm4
	vmovshdup xmm3, xmm1
	vinsertps xmm2, xmm2, xmm5, 76
	vinsertps xmm3, xmm3, xmm0, 16
	vmulss xmm0, xmm5, xmm0
	vmulps xmm2, xmm2, xmm1
	vfmsub231ss xmm0, xmm4, xmm1
	vfmsub213ps xmm3, xmm5, xmm2
	vmovss xmm2, dword ptr [rbp - 64]
	vmovlps qword ptr [rbp - 192], xmm3
	vmovss dword ptr [rbp - 184], xmm0
.L177a4f:
	cmp rax, 3
	je .L177a90
	vmovss xmm0, dword ptr [rbp + 4*rax - 192]
	vmovss xmm3, dword ptr [rbp + 4*rax - 384]
	vmovss xmm1, dword ptr [rbp + 4*rax - 240]
	vmovss dword ptr [rbp + 4*rax - 320], xmm0
	vmovss dword ptr [rbp + 4*rax - 304], xmm3
	vmovss dword ptr [rbp + 4*rax - 288], xmm1
	inc rax
	jmp .L177a4f
.L177a90:
	vmovss xmm0, dword ptr [rbp - 248]
	vmovss xmm1, dword ptr [rbp - 456]
	vsubss xmm1, xmm1, xmm0
	vfmadd213ss xmm2, xmm1, xmm0
	vmovaps xmm0, xmm2
.L177aad:
	vmovss dword ptr [rbp - 248], xmm0
.L177ab5:
	lea r13, [rbp - 272]
	xor ecx, ecx
	mov dl, 3
	mov eax, dword ptr [r13 + 8]
	mov r8, qword ptr [r13]
	mov esi, dword ptr [r13 + 20]
	mov rdi, qword ptr [r13 + 12]
	mov dword ptr [rip + drone_position_z], eax
	mov qword ptr [rip + drone_position_xy], r8
	mov dword ptr [rip + drone_velocity_z], esi
	lea rsi, [rip + fpv_drone_data]
	mov qword ptr [rip + drone_velocity_xy], rdi
.L177af1:
	movzx eax, cl
	div dl
	cmp rcx, 9
	je .L177b15
	add al, cl
	movzx eax, al
	vmovss xmm0, dword ptr [rbp + 4*rax - 320]
	vmovss dword ptr [rsi + 4*rcx + 40], xmm0
	inc rcx
	jmp .L177af1
.L177b15:
	vmovss xmm0, dword ptr [rip + data_2d8e94]
	vxorps xmm1, xmm1, xmm1
	vucomiss xmm0, xmm1
	ja .L177b97
	cmp byte ptr [rip + sky_flight_target_status], 0
	jne .L177b97
	vmovss xmm0, dword ptr [rbp - 44]
	vsubss xmm0, xmm0, dword ptr [rip + sky_flight_descent_time]
	vmovss dword ptr [rbp - 80], xmm0
	vaddss xmm0, xmm0, dword ptr [rip + int_23ffcc]
	vmulss xmm0, xmm0, dword ptr [rip + int_240038]
	call smootherstep
	vmovss dword ptr [rbp - 64], xmm0
	vmovss xmm0, dword ptr [rbp - 80]
	vaddss xmm0, xmm0, dword ptr [rip + camera_int_240630]
	vaddss xmm0, xmm0, dword ptr [rip + camera_int_2404ac]
	vdivss xmm0, xmm0, dword ptr [rip + camera_int_2407c4]
	call smootherstep
	vmovss xmm1, dword ptr [rip + int_23fd10]
	vsubss xmm0, xmm1, xmm0
	vmulss xmm0, xmm0, dword ptr [rbp - 64]
	vdivss xmm1, xmm0, dword ptr [rip + int_240a00]
.L177b97:
	vmovss dword ptr [rbp - 64], xmm1
	vmovss xmm2, dword ptr [rip + int_24033c]
	mov edi, 16765616
	vcvtsi2ss xmm0, xmm15, dword ptr [rip + camera_int_2cb4b0]
	vmulss xmm3, xmm1, xmm0
	vmovss xmm0, dword ptr [rip + int_2400c8]
	vmovss xmm1, dword ptr [rip + int_2402cc]
	call draw_camera_light
	vcvtsi2ss xmm0, xmm15, dword ptr [rip + camera_int_2cb4b4]
	vmovss xmm1, dword ptr [rip + int_2408c4]
	vmovss xmm2, dword ptr [rip + int_2407dc]
	mov edi, 7320831
	vmulss xmm3, xmm0, dword ptr [rbp - 64]
	vmovss xmm0, dword ptr [rip + int_23fd78]
	call draw_camera_light
	lea r14, [rbp - 320]
	mov rdi, r12
	mov rdx, r13
	mov rsi, r14
	call write_camera_transform
	vmovss xmm0, dword ptr [r14 + 72]
	vmovss xmm1, dword ptr [rbp - 44]
	vmovss dword ptr [r12 + 112], xmm0
	vucomiss xmm1, dword ptr [rip + sky_flight_end_time]
	jb .L177c3c
	mov eax, dword ptr [rip + sky_flight_stage]
	cmp eax, 9
	jne .L177c3c
	mov byte ptr [rip + is_sky_camera_updating], 1
.L177c3c:
	lea r13, [rbx + 384]
.L177c43:
	xor eax, eax
	mov rcx, r13
.L177c48:
	cmp rax, 36
	je .L177c6d
	mov edx, dword ptr [rcx + 8]
	mov dword ptr [rbp + rax - 184], edx
	mov rdx, qword ptr [rcx]
	add rcx, 16
	mov qword ptr [rbp + rax - 192], rdx
	add rax, 12
	jmp .L177c48
.L177c6d:
	lea rdi, [rbx + 432]
	lea rsi, [rbp - 156]
	vzeroupper
	call get_world_position
	mov edi, GAME_E0DBCB0
	call read_game_global_pointer
	and dword ptr [rbp - 128], 0
	and qword ptr [rbp - 136], 0
	test rax, rax
	je .L177d2b
	add rax, 112
	lea rsi, [rbp - 136]
	mov rdi, rax
	call get_world_position
	cmp byte ptr [rip + portal_view_blend_flags], 0
	je .L177d2b
	mov qword ptr [rbp - 456], r13
	xor eax, eax
	lea rcx, [rip + portal_view_spring_state]
	vmovss xmm0, dword ptr [GAME_EB9961C]
	mov r13b, byte ptr [rip + camera_data_2f20b9]
	mov r14b, byte ptr [rip + data_2f20ba]
	vmovss dword ptr [rbp - 80], xmm0
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [rbp - 624], ymm0
	vmovups ymmword ptr [rbp - 640], ymm0
	vxorps xmm0, xmm0, xmm0
.L177d02:
	cmp rax, 2
	ja .L177d86
	test r13b, r13b
	jne .L177d86
	test r14b, r14b
	jne .L177d86
	vmovss xmm1, dword ptr [rbp + 4*rax - 136]
	vsubss xmm1, xmm1, dword ptr [rcx + 4*rax + 104]
	inc rax
	vfmadd231ss xmm0, xmm1, xmm1
	jmp .L177d02
.L177d2b:
	mov byte ptr [rip + camera_byte_2cb4d0], -1
	mov dword ptr [rip + portal_view_roll_amount], 0
	xor eax, eax
	vmovups ymm0, ymmword ptr [rbp - 192]
	vmovups ymm1, ymmword ptr [rbp - 176]
	mov rdx, qword ptr [rbp - 136]
	mov ecx, dword ptr [rbp - 128]
	mov byte ptr [rip + is_portal_view_passing], al
	vmovups ymmword ptr [rip + portal_view_frame], ymm0
	vmovups ymmword ptr [rip + data_2f2040], ymm1
	mov byte ptr [rip + portal_view_blend_flags], al
	mov qword ptr [rip + portal_blend_offset], rdx
	mov dword ptr [rip + int_2f208c], ecx
	jmp .L1795a2
.L177d86:
	vucomiss xmm0, dword ptr [rip + int_2403d0]
	jbe .L177da7
	mov eax, dword ptr [rip + int_2f21e8]
	mov rcx, qword ptr [rip + long_2f21e0]
	mov dword ptr [rbp - 128], eax
	mov qword ptr [rbp - 136], rcx
.L177da7:
	mov cl, byte ptr [rip + right_stick_x]
	mov al, 1
	cmp cl, 108
	jb .L177dd5
	mov cl, byte ptr [rip + right_stick_x]
	cmp cl, -108
	ja .L177dd5
	mov cl, byte ptr [rip + right_stick_y]
	cmp cl, 108
	jb .L177dd5
	mov al, byte ptr [rip + right_stick_y]
	cmp al, -107
	setae al
.L177dd5:
	vmovups ymm0, ymmword ptr [rip + data_2f2040]
	vmovups ymm1, ymmword ptr [rip + portal_view_frame]
	mov qword ptr [rbp - 520], rbx
	mov byte ptr [rbp - 88], r14b
	vmovups ymmword ptr [rbp - 368], ymm0
	vmovups ymmword ptr [rbp - 384], ymm1
	test r13b, r13b
	je .L177efb
	test al, al
	je .L177efb
	lea r12, [rbp - 180]
	lea rdi, [rip + camera_data_2f206c]
	mov rsi, r12
	vzeroupper
	call dot_product_3d
	vucomiss xmm0, dword ptr [rip + int_23fdb0]
	jbe .L177efb
	lea rsi, [rbp - 168]
	lea rdi, [rip + camera_data_2f2078]
	mov qword ptr [rbp - 112], rsi
	call dot_product_3d
	vucomiss xmm0, dword ptr [rip + int_23fdb0]
	jbe .L177f0d
	lea rbx, [rbp - 384]
	xor r12d, r12d
.L177e67:
	cmp r12, 3
	je .L178e81
	imul r14, r12, 12
	lea rax, [rip + portal_view_frame]
	lea rsi, [rip + camera_block_2f2060]
	add r14, rax
	mov rdi, r14
	call dot_product_3d
	mov rdi, r14
	lea rsi, [rip + camera_data_2f206c]
	vmovss dword ptr [rbp - 44], xmm0
	call dot_product_3d
	mov rdi, r14
	lea rsi, [rip + camera_data_2f2078]
	vmovss dword ptr [rbp - 64], xmm0
	call dot_product_3d
	vmovss xmm3, dword ptr [rbp - 64]
	vmovss xmm2, dword ptr [rbp - 44]
	xor eax, eax
.L177ec2:
	cmp rax, 3
	je .L177eef
	vmulss xmm1, xmm3, dword ptr [rbp + 4*rax - 180]
	vfmadd231ss xmm1, xmm2, dword ptr [rbp + 4*rax - 192]
	vfmadd231ss xmm1, xmm0, dword ptr [rbp + 4*rax - 168]
	vmovss dword ptr [rbx + 4*rax], xmm1
	inc rax
	jmp .L177ec2
.L177eef:
	inc r12
	add rbx, 12
	jmp .L177e67
.L177efb:
	lea rax, [rbp - 168]
	lea r12, [rbp - 180]
	mov qword ptr [rbp - 112], rax
.L177f0d:
	vmovss xmm0, dword ptr [rip + int_240764]
	vmovss xmm1, dword ptr [rbp - 80]
	mov eax, dword ptr [rbp - 160]
	cmp r13b, -56
	adc r13b, 0
	mov byte ptr [rip + camera_data_2f20b9], r13b
	mov dword ptr [rip + camera_int_2f2080], eax
	vminss xmm2, xmm0, xmm1
	vxorps xmm0, xmm0, xmm0
	vcmpltss xmm3, xmm1, xmm0
	vmovups ymm0, ymmword ptr [rbp - 192]
	vmovups ymmword ptr [rip + camera_block_2f2060], ymm0
	vxorps xmm0, xmm0, xmm0
	vmovss xmm1, dword ptr [rip + camera_data_2f20b0]
	vucomiss xmm1, xmm0
	vmovss dword ptr [rbp - 44], xmm1
	jbe .L177f76
	vmovss xmm1, dword ptr [rip + camera_int_2f20b4]
	jmp .L178036
.L177f76:
	lea rdi, [rbp - 372]
	mov rsi, r12
	vmovaps xmmword ptr [rbp - 64], xmm2
	vmovaps xmmword ptr [rbp - 80], xmm3
	vmovss xmm1, dword ptr [rdi - 8]
	vmovss xmm0, dword ptr [rdi - 12]
	vmulss xmm1, xmm1, dword ptr [rbp - 188]
	vfmadd231ss xmm1, xmm0, dword ptr [rbp - 192]
	vmovss xmm0, dword ptr [rdi - 4]
	vfmadd132ss xmm0, xmm1, dword ptr [rbp - 184]
	vmovss dword ptr [rbp - 336], xmm0
	vzeroupper
	call dot_product_3d
	vaddss xmm0, xmm0, dword ptr [rbp - 336]
	mov rsi, qword ptr [rbp - 112]
	lea rdi, [rbp - 360]
	vmovss dword ptr [rbp - 336], xmm0
	call dot_product_3d
	vaddss xmm0, xmm0, dword ptr [rbp - 336]
	vmovss xmm1, dword ptr [rip + int_240138]
	vmovss xmm2, dword ptr [rip + int_24006c]
	vmovaps xmm3, xmmword ptr [rbp - 80]
	vaddss xmm0, xmm0, dword ptr [rip + int_23ffc8]
	vmulss xmm0, xmm0, xmm1
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x79,0xb9,0x0d,0xcb,0x81,0x0c,0x00
.else
	.byte 0xc4,0xe2,0x79,0xb9,0x0d,0x51,0x82,0x0c,0x00
.endif
	vcmpltss xmm0, xmm2, xmm0
	vbroadcastss xmm2, dword ptr [rip + int_23ff68]
	vblendvps xmm1, xmm1, xmm2, xmm0
	vmovaps xmm2, xmmword ptr [rbp - 64]
	vmovss dword ptr [rip + camera_int_2f20b4], xmm1
.L178036:
	vandnps xmm0, xmm3, xmm2
	vmovaps xmmword ptr [rbp - 80], xmm1
	vmovaps xmmword ptr [rbp - 336], xmm0
	vmovss xmm0, dword ptr [rbp - 44]
	vdivss xmm0, xmm0, xmm1
	vzeroupper
	call smoothstep_clamped
	vmovss xmm1, dword ptr [rbp - 44]
	vmovss dword ptr [rbp - 64], xmm0
	vxorps xmm0, xmm0, xmm0
	vucomiss xmm1, xmm0
	vmovss xmm1, dword ptr [rip + data_2f20a8]
	vmovss dword ptr [rbp - 484], xmm1
	ja .L17809e
	vucomiss xmm1, xmm0
	ja .L17809e
	test r14b, r14b
	vmovss dword ptr [rbp - 112], xmm0
	sete al
	cmp byte ptr [rip + camera_byte_2f2111], 0
	setne cl
	and cl, al
	cmp cl, 1
	jne .L1780c2
.L17809e:
	vmovss xmm0, dword ptr [rbp - 44]
	vaddss xmm0, xmm0, dword ptr [rbp - 336]
	vdivss xmm0, xmm0, dword ptr [rbp - 80]
	call smoothstep_clamped
	vmovss xmm1, dword ptr [rbp - 484]
	vmovss dword ptr [rbp - 112], xmm0
.L1780c2:
	vmovsd xmm0, qword ptr [rbp - 136]
	vmovss xmm2, dword ptr [rip + portal_blend_offset]
	mov rax, qword ptr [rbp - 136]
	vmovss xmm3, dword ptr [rip + data_2f2088]
	vmovaps xmmword ptr [rbp - 80], xmm0
	vmovsd qword ptr [rbp - 576], xmm0
	vmovss xmm0, dword ptr [rbp - 128]
	vmovss dword ptr [rbp - 120], xmm2
	vmovss xmm2, dword ptr [rip + int_2f208c]
	mov qword ptr [rip + portal_blend_offset], rax
	mov eax, dword ptr [rbp - 128]
	vmovss dword ptr [rbp - 544], xmm3
	mov dword ptr [rip + int_2f208c], eax
	xor eax, eax
	vmovss dword ptr [rbp - 480], xmm0
	vaddss xmm0, xmm0, dword ptr [rip + int_240980]
	vmovss dword ptr [rbp - 116], xmm2
	vmovss dword ptr [rbp - 568], xmm0
.L178137:
	cmp rax, 3
	je .L17815d
	vmovss xmm0, dword ptr [rbp + 4*rax - 156]
	vsubss xmm0, xmm0, dword ptr [rbp + 4*rax - 136]
	vmovss dword ptr [rbp + 4*rax - 400], xmm0
	inc rax
	jmp .L178137
.L17815d:
	vdivss xmm0, xmm1, dword ptr [rip + int_23ff68]
	call smoothstep_clamped
	vmovaps xmm9, xmm0
	vmovshdup xmm0, xmmword ptr [rbp - 80]
	vmovss xmm3, dword ptr [rbp - 64]
	vmovss xmm2, dword ptr [rip + int_23fd10]
	vmovss dword ptr [rbp - 44], xmm9
	vmovaps xmmword ptr [rbp - 560], xmm0
	vmovss xmm0, dword ptr [rbp - 112]
	vsubss xmm1, xmm2, xmm3
	vsubss xmm0, xmm0, xmm3
	vdivss xmm0, xmm0, xmm1
	vcmpltss xmm1, xmm3, xmm2
	vbroadcastss xmm3, dword ptr [rip + int_23fd10]
	vblendvps xmm0, xmm3, xmm0, xmm1
	vucomiss xmm0, xmm2
	jae .L17821e
	lea rax, [rbp - 448]
	xor ecx, ecx
.L1781c1:
	cmp rcx, 3
	je .L178278
	vmovss xmm1, dword ptr [rbp + 4*rcx - 384]
	vmovss xmm2, dword ptr [rbp + 4*rcx - 372]
	vmovss xmm3, dword ptr [rbp + 4*rcx - 360]
	xor edx, edx
.L1781e8:
	cmp rdx, 3
	je .L178215
	vmulss xmm4, xmm2, dword ptr [rbp + 4*rdx - 180]
	vfmadd231ss xmm4, xmm1, dword ptr [rbp + 4*rdx - 192]
	vfmadd231ss xmm4, xmm3, dword ptr [rbp + 4*rdx - 168]
	vmovss dword ptr [rax + 4*rdx], xmm4
	inc rdx
	jmp .L1781e8
.L178215:
	inc rcx
	add rax, 12
	jmp .L1781c1
.L17821e:
	vmovups ymm0, ymmword ptr [rbp - 192]
	vmovups ymm1, ymmword ptr [rbp - 176]
	vmovups ymmword ptr [rbp - 304], ymm1
	vmovups ymmword ptr [rbp - 320], ymm0
	push 9
	pop rax
	vxorps xmm0, xmm0, xmm0
.L178245:
	cmp rax, 12
	je .L17858c
	vmovss xmm1, dword ptr [rbp + 4*rax - 384]
	vmovss xmm2, dword ptr [rbp + 4*rax - 192]
	vsubss xmm2, xmm2, xmm1
	vfmadd213ss xmm2, xmm0, xmm1
	vmovss dword ptr [rbp + 4*rax - 320], xmm2
	inc rax
	jmp .L178245
.L178278:
	vmovss xmm1, dword ptr [rbp - 448]
	vmovss xmm2, dword ptr [rbp - 432]
	vmovss xmm3, dword ptr [rbp - 416]
	vxorps xmm5, xmm5, xmm5
	vaddss xmm4, xmm1, xmm2
	vaddss xmm4, xmm4, xmm3
	vucomiss xmm4, xmm5
	jbe .L178328
	vaddss xmm1, xmm4, dword ptr [rip + int_23fd10]
	vmovss xmm3, dword ptr [rbp - 420]
	vbroadcastss xmm4, dword ptr [rbp - 444]
	vblendps xmm3, xmm3, xmmword ptr [rbp - 444], 14
	vblendps xmm4, xmm4, xmmword ptr [rbp - 428], 3
	vinsertps xmm3, xmm3, dword ptr [rbp - 436], 32
	vsqrtss xmm1, xmm1, xmm1
	vaddss xmm2, xmm1, xmm1
.if GAME_VERSION == 1002
	.byte 0xc4,0xe3,0x69,0x0c,0x15,0xa1,0x8e,0x0c,0x00,0x0e
.else
	.byte 0xc4,0xe3,0x69,0x0c,0x15,0x0b,0x8f,0x0c,0x00,0x0e
.endif
	vinsertps xmm1, xmm3, xmm1, 48
	vsubps xmm3, xmm3, xmm4
	vaddps xmm1, xmm1, xmm1
	vblendps xmm1, xmm3, xmm1, 8
	vshufps xmm2, xmm2, xmm2, 64
	vdivps xmm3, xmm3, xmm2
	vmulps xmm1, xmm1, xmm2
	vblendps xmm2, xmm3, xmm1, 8
	vshufps xmm1, xmm1, xmm1, 255
	vmovaps xmmword ptr [rbp - 512], xmm2
	jmp .L17842a
.L178328:
	xor eax, eax
	vucomiss xmm1, xmm3
	setbe al
	xor ecx, ecx
	add eax, eax
	vucomiss xmm2, xmm3
	setbe cl
	inc ecx
	vucomiss xmm1, xmm2
	cmova ecx, eax
	xor eax, eax
	lea esi, [rcx + 1]
	cmp esi, 3
	cmove esi, eax
	lea eax, [rcx + 2]
	push 3
	pop rdi
	xor edx, edx
	vmovss xmm2, dword ptr [rip + int_24033c]
	vbroadcastss xmm3, dword ptr [rip + camera_int_2407c8]
	div edi
	imul rax, rcx, 12
	imul rdi, rsi, 12
	shl ecx, 2
	imul r8, rdx, 12
	shl esi, 2
	shl edx, 2
	lea rax, [rbp + rax - 448]
	lea rdi, [rbp + rdi - 448]
	lea r8, [rbp + r8 - 448]
	vmovss xmm1, dword ptr [rcx + rax]
	vaddss xmm1, xmm1, dword ptr [rip + int_23fd10]
	vsubss xmm1, xmm1, dword ptr [rsi + rdi]
	vsubss xmm1, xmm1, dword ptr [rdx + r8]
	vminss xmm2, xmm2, xmm1
	vcmpltss xmm1, xmm1, dword ptr [rip + int_240b34]
	vsqrtss xmm2, xmm2, xmm2
	vaddss xmm2, xmm2, xmm2
	vblendvps xmm1, xmm2, xmm3, xmm1
	vmulss xmm2, xmm1, dword ptr [rip + int_240038]
	vmovss dword ptr [rbp + rcx - 512], xmm2
	vmovss xmm2, dword ptr [rsi + r8]
	vsubss xmm2, xmm2, dword ptr [rdx + rdi]
	vdivss xmm2, xmm2, xmm1
	vmovss dword ptr [rbp - 500], xmm2
	vmovss xmm2, dword ptr [rcx + rdi]
	vaddss xmm2, xmm2, dword ptr [rsi + rax]
	vdivss xmm2, xmm2, xmm1
	vmovss dword ptr [rbp + rsi - 512], xmm2
	vmovss xmm2, dword ptr [rcx + r8]
	vaddss xmm2, xmm2, dword ptr [rdx + rax]
	vdivss xmm1, xmm2, xmm1
	vmovss dword ptr [rbp + rdx - 512], xmm1
	vmovss xmm1, dword ptr [rbp - 500]
.L17842a:
	vmovss xmm2, dword ptr [rip + int_23fd10]
	vbroadcastss xmm4, dword ptr [rip + int_2402b4]
	xor eax, eax
	vsubss xmm3, xmm2, xmm0
	vxorps xmm2, xmm2, xmm2
.L178445:
	cmp rax, 4
	je .L17848d
	vxorps xmm5, xmm5, xmm5
	vmovaps xmm6, xmm0
	cmp rax, 3
	je .L17845d
	vxorps xmm6, xmm6, xmm6
.L17845d:
	vmovss xmm7, dword ptr [rbp + 4*rax - 512]
	vcmpltss xmm5, xmm1, xmm5
	vxorps xmm8, xmm7, xmm4
	vblendvps xmm5, xmm7, xmm8, xmm5
	vfmadd213ss xmm5, xmm3, xmm6
	vmovss dword ptr [rbp + 4*rax - 512], xmm5
	vfmadd231ss xmm2, xmm5, xmm5
	inc rax
	jmp .L178445
.L17848d:
	vsqrtss xmm0, xmm2, xmm2
	vmovss xmm1, dword ptr [rip + int_23fd10]
	xor eax, eax
	vdivss xmm0, xmm1, xmm0
.L17849f:
	cmp rax, 4
	je .L1784bc
	vmulss xmm1, xmm0, dword ptr [rbp + 4*rax - 512]
	vmovss dword ptr [rbp + 4*rax - 512], xmm1
	inc rax
	jmp .L17849f
.L1784bc:
	lea r12, [rbp - 512]
	lea rbx, [rbp - 192]
	xor r14d, r14d
	lea r13, [rbp - 676]
	vmovss xmm2, dword ptr [r12 + 12]
	vmovss dword ptr [rbp - 64], xmm2
.L1784e0:
	cmp r14, 3
	je .L17858c
	imul rax, r14, 12
	mov rdi, r12
	mov rdx, r13
	lea rsi, [rbp + rax - 192]
	call cross_product_16d853
	mov rdi, r12
	mov rsi, r13
	lea rdx, [rbp - 664]
	call cross_product_16d853
	vmovss xmm1, dword ptr [rip + int_2401d4]
	vmovss xmm2, dword ptr [rbp - 64]
	xor eax, eax
.L178522:
	cmp rax, 3
	je .L17854c
	vmovss xmm0, dword ptr [rbp + 4*rax - 676]
	vfmadd213ss xmm0, xmm2, dword ptr [rbp + 4*rax - 664]
	vfmadd213ss xmm0, xmm1, dword ptr [rbx + 4*rax]
	vmovss dword ptr [r15 + 4*rax], xmm0
	inc rax
	jmp .L178522
.L17854c:
	vmovss xmm0, dword ptr [rbp + 4*r14 - 348]
	vmovss xmm1, dword ptr [rbp + 4*r14 - 156]
	vmovss xmm9, dword ptr [rbp - 44]
	vxorps xmm3, xmm3, xmm3
	add rbx, 12
	add r15, 12
	vsubss xmm1, xmm1, xmm0
	vfmadd213ss xmm1, xmm3, xmm0
	vmovss dword ptr [rbp + 4*r14 - 284], xmm1
	inc r14
	jmp .L1784e0
.L17858c:
	vmovups ymm1, ymmword ptr [rbp - 304]
	vmovups ymm0, ymmword ptr [rbp - 320]
	lea r12, [rbp - 448]
	lea r14, [rbp - 192]
	xor ebx, ebx
	lea r15, [rbp - 400]
	vmovups ymmword ptr [rbp - 224], ymm1
	vmovups ymmword ptr [rbp - 240], ymm0
	vmovaps xmm0, xmmword ptr [rbp - 80]
	vsubss xmm0, xmm0, dword ptr [rbp - 120]
	vmovss dword ptr [rbp - 64], xmm0
	vmovaps xmm0, xmmword ptr [rbp - 560]
	vsubss xmm0, xmm0, dword ptr [rbp - 544]
	vmovss dword ptr [rbp - 120], xmm0
	vmovss xmm0, dword ptr [rbp - 480]
	vsubss xmm0, xmm0, dword ptr [rbp - 116]
	vmovss dword ptr [rbp - 80], xmm0
.L1785f9:
	cmp rbx, 3
	je .L178624
	mov rdi, r15
	mov rsi, r14
	vzeroupper
	call dot_product_3d
	vmovss xmm9, dword ptr [rbp - 44]
	vmovss dword ptr [rbp + 4*rbx - 652], xmm0
	inc rbx
	add r14, 12
	jmp .L1785f9
.L178624:
	vmovss xmm0, dword ptr [rip + int_23fd10]
	vmovss xmm4, dword ptr [rip + long_2f209c]
	mov rbx, qword ptr [rbp - 520]
	mov dil, byte ptr [rbp - 88]
	lea rsi, [rbp - 204]
	lea rax, [rbp - 240]
	xor ecx, ecx
	lea r13, [rip + portal_view_frame]
	vsubss xmm3, xmm0, xmm9
.L17865b:
	cmp rcx, 3
	je .L1786b5
	vmovss xmm0, dword ptr [rbp + 4*rcx - 136]
	mov rdx, rax
	xor r8d, r8d
	vmovss dword ptr [rbp + 4*rcx - 204], xmm0
.L178679:
	cmp r8, 3
	je .L1786ac
	vmulss xmm1, xmm4, dword ptr [r13 + 4*r8 + 96]
	vmulss xmm2, xmm9, dword ptr [rbp + 4*r8 - 652]
	inc r8
	vfmadd231ss xmm2, xmm3, xmm1
	vfmadd231ss xmm0, xmm2, dword ptr [rdx]
	add rdx, 12
	vmovss dword ptr [rbp + 4*rcx - 204], xmm0
	jmp .L178679
.L1786ac:
	inc rcx
	add rax, 4
	jmp .L17865b
.L1786b5:
	test dil, dil
	je .L178754
	lea rax, [rbp - 240]
	xor ecx, ecx
.L1786c7:
	cmp rcx, 3
	je .L178710
	vmovss xmm0, dword ptr [rbp + 4*rcx - 136]
	mov rdx, rax
	xor esi, esi
	vmovss dword ptr [rbp + 4*rcx - 204], xmm0
.L1786e4:
	cmp rsi, 3
	je .L178707
	vmovss xmm1, dword ptr [rdx]
	add rdx, 12
	vfmadd231ss xmm0, xmm1, dword ptr [r13 + 4*rsi + 96]
	inc rsi
	vmovss dword ptr [rbp + 4*rcx - 204], xmm0
	jmp .L1786e4
.L178707:
	inc rcx
	add rax, 4
	jmp .L1786c7
.L178710:
	vmovups ymm0, ymmword ptr [rbp - 240]
	vmovups ymm1, ymmword ptr [rbp - 224]
	movzx r8d, byte ptr [rip + portal_view_exit_index]
	mov dl, 1
	xor r15d, r15d
	xor esi, esi
	vmovups ymmword ptr [rip + data_2f2040], ymm1
	vmovups ymmword ptr [rbp - 448], ymm0
	vmovups ymmword ptr [rip + portal_view_frame], ymm0
	vmovups ymmword ptr [rbp - 432], ymm1
	jmp .L178ed4
.L178754:
	vmovss xmm2, dword ptr [rip + data_2f20ac]
	vxorps xmm5, xmm5, xmm5
	vucomiss xmm2, xmm5
	vmovss dword ptr [rbp - 44], xmm2
	jbe .L178916
	vaddss xmm0, xmm2, dword ptr [rip + int_240400]
	vmovss xmm1, dword ptr [rip + int_2407e0]
	lea r14, [rbp - 592]
	lea rdi, [rip + portal_exit_frame]
	vmovss dword ptr [rbp - 64], xmm3
	mov rdx, r14
	vminss xmm1, xmm1, xmm0
	vcmpltss xmm0, xmm0, xmm5
	vandnps xmm0, xmm0, xmm1
	vmovaps xmmword ptr [rbp - 80], xmm0
	vzeroupper
	call to_portal_local_coordinates
	vmovaps xmm1, xmmword ptr [rbp - 336]
	vmovss xmm0, dword ptr [rbp - 44]
	vmovss xmm2, dword ptr [rbp - 484]
	vmovss xmm3, dword ptr [rbp - 64]
	vaddss xmm0, xmm1, xmm0
	vmovss dword ptr [rbp - 44], xmm0
	vmovss dword ptr [rip + data_2f20ac], xmm0
	vxorps xmm0, xmm0, xmm0
	vcmpltss xmm0, xmm0, xmm2
	vandps xmm0, xmm0, xmm1
	vmovaps xmm1, xmmword ptr [rbp - 80]
	vaddss xmm0, xmm2, xmm0
	vmovss dword ptr [rip + data_2f20a8], xmm0
	vmovss xmm0, dword ptr [r14 + 8]
	mov r15b, byte ptr [rip + camera_data_2f20bb]
	vucomiss xmm1, xmm0
	setbe al
	test r15b, r15b
	sete cl
	or cl, al
	je .L178e91
.L17881a:
	lea rsi, [rbp - 204]
	lea r14, [rbp - 320]
	lea rdi, [rip + portal_exit_frame]
	mov eax, dword ptr [rsi + 8]
	mov rcx, qword ptr [rsi]
	mov rdx, r14
	mov dword ptr [rbp - 392], eax
	mov qword ptr [rbp - 400], rcx
	call to_portal_local_coordinates
	vmovss xmm1, dword ptr [r14 + 4]
	vmovss xmm0, dword ptr [r14]
	vmovss dword ptr [rbp - 480], xmm1
	vdivss xmm1, xmm1, dword ptr [rip + data_2f2154]
	vmovss dword ptr [rbp - 88], xmm0
	vdivss xmm0, xmm0, dword ptr [rip + camera_data_2f2150]
	vmulss xmm1, xmm1, xmm1
	vfmadd231ss xmm1, xmm0, xmm0
	vsqrtss xmm0, xmm1, xmm1
	vmovss dword ptr [rbp - 80], xmm0
	vmovss xmm0, dword ptr [r14 + 8]
	call absolute_float_16da5d
	vmovss xmm1, dword ptr [rip + int_23ffdc]
	vmovss xmm4, dword ptr [rbp - 480]
	vmovss xmm3, dword ptr [rbp - 88]
	vmovss xmm2, dword ptr [rbp - 44]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x79,0xa9,0x0d,0xc6,0x7e,0x0c,0x00
.else
	.byte 0xc4,0xe2,0x79,0xa9,0x0d,0x48,0x7f,0x0c,0x00
.endif
	vmovss xmm0, dword ptr [rbp - 80]
	vucomiss xmm0, xmm1
	jbe .L178bbb
	vdivss xmm0, xmm1, xmm0
	vmovss xmm1, dword ptr [rip + int_23fd10]
	vbroadcastss xmm5, dword ptr [rip + int_2402b4]
	xor eax, eax
	vsubss xmm0, xmm1, xmm0
	vxorps xmm0, xmm0, xmm5
.L1788e0:
	cmp rax, 3
	je .L178bbb
	vmulss xmm1, xmm4, dword ptr [r13 + 4*rax + 256]
	vfmadd231ss xmm1, xmm3, dword ptr [r13 + 4*rax + 244]
	vfmadd213ss xmm1, xmm0, dword ptr [rbp + 4*rax - 400]
	vmovss dword ptr [rbp + 4*rax - 400], xmm1
	inc rax
	jmp .L1788e0
.L178916:
	lea r14, [rip + portal_exit_frame]
	lea rbx, [rbp - 592]
	vmovss dword ptr [rbp - 88], xmm4
	mov rdi, r14
	mov rdx, rbx
	vzeroupper
	call to_portal_local_coordinates
	lea rsi, [rip + portal_view_position]
	lea rdx, [rbp - 320]
	mov rdi, r14
	call to_portal_local_coordinates
	lea r15, [rbp - 688]
	lea rsi, [rbp - 576]
	mov rdi, r14
	mov rdx, r15
	call to_portal_local_coordinates
	vmovss xmm0, dword ptr [r15 + 8]
	vmovss xmm8, dword ptr [rbx + 8]
	vbroadcastss xmm2, dword ptr [rip + int_2402b4]
	vmovss xmm3, dword ptr [rip + int_2403c8]
	vmovsd xmm9, qword ptr [rbx]
	vsubss xmm1, xmm0, xmm8
	vxorps xmm2, xmm8, xmm2
	vdivss xmm2, xmm2, xmm1
	vcmpltss xmm1, xmm3, xmm1
	vbroadcastss xmm3, dword ptr [rip + int_23fd10]
	vblendvps xmm1, xmm3, xmm2, xmm1
	vmovsd xmm2, qword ptr [r15]
	vbroadcastss xmm1, xmm1
	vsubps xmm2, xmm2, xmm9
	vfmadd213ps xmm1, xmm2, xmm9
	vmovss xmm2, dword ptr [rip + camera_data_2f20a0]
	vmovlps qword ptr [rbp - 448], xmm1
	vxorps xmm1, xmm1, xmm1
	and dword ptr [rbp - 440], 0
	vucomiss xmm0, xmm1
	vmovss xmm0, dword ptr [rip + int_23fc94]
	jbe .L178a3f
	vucomiss xmm1, xmm8
	jbe .L178a3f
	vmovss xmm0, dword ptr [rip + int_23ffdc]
	lea rdi, [rip + portal_exit_frame]
	lea rsi, [rbp - 448]
	vmovaps xmmword ptr [rbp - 480], xmm8
	vmovaps xmmword ptr [rbp - 544], xmm9
	vmovss dword ptr [rbp - 116], xmm2
	call is_inside_portal_ellipse
	vmovss xmm2, dword ptr [rbp - 116]
	vmovaps xmm9, xmmword ptr [rbp - 544]
	vmovaps xmm8, xmmword ptr [rbp - 480]
	test eax, eax
	push 6
	pop rax
	push -6
	pop rcx
	cmove ecx, eax
	vcvtsi2ss xmm0, xmm15, ecx
.L178a3f:
	vmovaps xmm3, xmmword ptr [rbp - 336]
	vmovss xmm1, dword ptr [rip + int_2401d4]
	vmovss xmm4, dword ptr [rip + int_23fc30]
	vbroadcastss xmm5, dword ptr [rip + int_23fc30]
	vmovshdup xmm6, xmm9
	mov rbx, qword ptr [rbp - 520]
	lea rsi, [rbp - 204]
	vfmadd213ss xmm0, xmm3, xmm2
	vminss xmm2, xmm1, xmm0
	vxorps xmm1, xmm1, xmm1
	vcmpltss xmm0, xmm0, xmm1
	vandnps xmm0, xmm0, xmm2
	vmovss xmm2, dword ptr [rbp - 88]
	vmovss dword ptr [rip + camera_data_2f20a0], xmm0
	vfnmadd231ss xmm2, xmm3, xmm0
	vmovss xmm0, dword ptr [rip + int_23fd10]
	vminss xmm0, xmm0, xmm2
	vcmpltss xmm2, xmm2, xmm1
	vandnps xmm0, xmm2, xmm0
	vmovss xmm2, dword ptr [rip + int_23ffdc]
	vmovss dword ptr [rip + long_2f209c], xmm0
	vmulps xmm0, xmm9, xmm9
	vmulss xmm3, xmm8, xmm2
	vsubss xmm3, xmm4, xmm3
	vcmpltss xmm4, xmm8, xmm1
	vblendvps xmm5, xmm5, xmm3, xmm4
	vmovsd xmm3, qword ptr [rip + camera_data_2f2150]
	vmulps xmm3, xmm3, xmm3
	vdivps xmm0, xmm0, xmm3
	vhaddps xmm0, xmm0, xmm0
	vsqrtss xmm0, xmm0, xmm0
	vdivss xmm4, xmm5, xmm0
	vucomiss xmm0, xmm5
	vcmpltss xmm0, xmm5, xmm0
	vmulss xmm7, xmm6, xmm4
	vblendvps xmm0, xmm6, xmm7, xmm0
	jbe .L178b0d
	vmulss xmm9, xmm9, xmm4
.L178b0d:
	vmovsd xmm4, qword ptr [rbp - 320]
	vmulps xmm4, xmm4, xmm4
	vdivps xmm3, xmm4, xmm3
	vhaddps xmm3, xmm3, xmm3
	vsqrtss xmm3, xmm3, xmm3
	vsubss xmm4, xmm2, xmm3
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x69,0xa9,0x25,0xb2,0x7c,0x0c,0x00
.else
	.byte 0xc4,0xe2,0x69,0xa9,0x25,0x34,0x7d,0x0c,0x00
.endif
	vcmpltss xmm2, xmm2, xmm3
	vbroadcastss xmm3, dword ptr [rip + int_2404f4]
	vblendvps xmm2, xmm3, xmm4, xmm2
	vmovss xmm4, dword ptr [rbp - 312]
	vcmpltss xmm3, xmm2, xmm8
	vcmpltss xmm1, xmm4, xmm1
	vandps xmm1, xmm1, xmm3
	vmovd eax, xmm1
	test al, 1
	je .L178b69
	vmaxss xmm8, xmm4, xmm2
.L178b69:
	push -3
	pop rax
.L178b6c:
	test rax, rax
	je .L178bfe
	vmovss xmm1, dword ptr [r13 + 4*rax + 256]
	vfmadd213ss xmm1, xmm9, dword ptr [r13 + 4*rax + 244]
	vfmadd231ss xmm1, xmm0, dword ptr [r13 + 4*rax + 268]
	vfmadd231ss xmm1, xmm8, dword ptr [r13 + 4*rax + 280]
	vmovss dword ptr [rbp + 4*rax - 192], xmm1
	vsubss xmm1, xmm1, dword ptr [r13 + 4*rax + 48]
	vmovss dword ptr [rbp + 4*rax - 388], xmm1
	inc rax
	jmp .L178b6c
.L178bbb:
	test r15b, r15b
	je .L178d70
	vmovss xmm3, dword ptr [rbp - 64]
	xor eax, eax
.L178bcb:
	cmp rax, 3
	je .L178d70
	vmovss xmm0, dword ptr [rbp + 4*rax - 400]
	vmovss xmm1, dword ptr [rbp + 4*rax - 204]
	vsubss xmm0, xmm0, xmm1
	vfmadd213ss xmm0, xmm3, xmm1
	vmovss dword ptr [rbp + 4*rax - 204], xmm0
	inc rax
	jmp .L178bcb
.L178bfe:
	vmovss xmm1, dword ptr [rbp - 396]
	vmovss xmm0, dword ptr [rbp - 400]
	vmovss xmm2, dword ptr [rbp - 64]
	vmovaps xmm6, xmmword ptr [rbp - 336]
	vmovss dword ptr [rbp - 88], xmm4
	vbroadcastss xmm4, dword ptr [rip + int_24014c]
	vbroadcastss xmm5, dword ptr [rip + int_23ffd8]
	vmulss xmm1, xmm1, xmm1
	vmovaps xmm3, xmm6
	vfmadd231ss xmm1, xmm0, xmm0
	vmovss xmm0, dword ptr [rbp - 392]
	vfmadd213ss xmm0, xmm0, xmm1
	vmovss xmm1, dword ptr [rbp - 120]
	vsqrtss xmm0, xmm0, xmm0
	vmulss xmm1, xmm1, xmm1
	vfmadd213ss xmm2, xmm2, xmm1
	vmovss xmm1, dword ptr [rbp - 80]
	vfmadd213ss xmm1, xmm1, xmm2
	vsqrtss xmm1, xmm1, xmm1
	vmulss xmm2, xmm1, dword ptr [rip + int_24005c]
	vmovss xmm1, dword ptr [rip + block_2f20a4]
	vfmadd213ss xmm3, xmm1, xmm2
	vcmpltss xmm3, xmm3, xmm0
	vblendvps xmm3, xmm5, xmm4, xmm3
	vbroadcastss xmm4, dword ptr [rip + int_23ff68]
	vfmadd213ss xmm3, xmm6, xmm1
	vmovss xmm1, dword ptr [rip + int_24066c]
	vminss xmm1, xmm1, xmm3
	vcmpltss xmm3, xmm3, dword ptr [rip + int_23ff68]
	vblendvps xmm3, xmm1, xmm4, xmm3
	vmovaps xmm1, xmm6
	vfmadd213ss xmm1, xmm3, xmm2
	vmovss dword ptr [rip + block_2f20a4], xmm3
	vucomiss xmm0, xmm1
	jbe .L178cf6
	xor eax, eax
.L178cce:
	cmp rax, 3
	je .L178cf6
	vmulss xmm2, xmm1, dword ptr [rbp + 4*rax - 400]
	vdivss xmm2, xmm2, xmm0
	vaddss xmm2, xmm2, dword ptr [r13 + 4*rax + 36]
	vmovss dword ptr [rbp + 4*rax - 204], xmm2
	inc rax
	jmp .L178cce
.L178cf6:
	lea r14, [rbp - 592]
	lea rdi, [rip + portal_exit_frame]
	mov rdx, r14
	call to_portal_local_coordinates
	vmovss xmm0, dword ptr [r14 + 8]
	vmovss xmm2, dword ptr [rbp - 44]
	vucomiss xmm0, dword ptr [rip + int_23ffe4]
	jbe .L178d70
	vxorps xmm0, xmm0, xmm0
	vucomiss xmm0, dword ptr [rbp - 88]
	vmovups ymm0, ymmword ptr [rbp - 240]
	vmovups ymm1, ymmword ptr [rbp - 224]
	lea rdi, [rbp - 136]
	seta byte ptr [rip + camera_data_2f20bb]
	vmovups ymmword ptr [rip + portal_view_frame], ymm0
	vmovups ymmword ptr [rip + data_2f2040], ymm1
	vzeroupper
	call store_offset_in_view_frame
	vmovaps xmm2, xmmword ptr [rbp - 336]
	vmovss dword ptr [rip + data_2f20ac], xmm2
.L178d70:
	vmovss xmm1, dword ptr [rbp - 112]
	vxorps xmm0, xmm0, xmm0
	vucomiss xmm1, xmm0
	jbe .L178d97
	vmovaps xmm0, xmmword ptr [rbp - 336]
	vaddss xmm0, xmm0, dword ptr [rip + camera_data_2f20b0]
	vmovss dword ptr [rip + camera_data_2f20b0], xmm0
.L178d97:
	vmovss xmm0, dword ptr [rip + data_2f20a8]
	vucomiss xmm0, dword ptr [rip + int_23ff68]
	jb .L178de2
	vmovss xmm0, dword ptr [rip + camera_data_2f20b0]
	vucomiss xmm0, dword ptr [rip + camera_int_2f20b4]
	jb .L178de2
	vmovups ymm0, ymmword ptr [rbp - 192]
	vmovups ymm1, ymmword ptr [rbp - 176]
	mov byte ptr [rip + portal_view_blend_flags], 0
	vmovups ymmword ptr [rbp - 240], ymm0
	vmovups ymmword ptr [rbp - 224], ymm1
.L178de2:
	vmovups ymm0, ymmword ptr [rbp - 240]
	vmovups ymm1, ymmword ptr [rbp - 224]
	movzx r8d, byte ptr [rip + portal_view_exit_index]
	vmovups ymmword ptr [rip + data_2f2040], ymm1
	vmovups ymmword ptr [rbp - 448], ymm0
	vmovups ymmword ptr [rip + portal_view_frame], ymm0
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [rbp - 432], ymm1
	vucomiss xmm2, xmm0
	jbe .L178e2e
	xor r15d, r15d
	mov dl, 1
	jmp .L178ed2
.L178e2e:
	mov r14, r8
	mov edi, r14d
	vzeroupper
	call is_portal_seen_recently
	mov r15b, 1
	test eax, eax
	je .L178ec7
	mov eax, r14d
	mov r8, r14
	imul rcx, rax, 92
	lea rax, [rip + long_2f1ef8]
	mov ecx, dword ptr [rcx + rax + 88]
	cmp ecx, dword ptr [rip + camera_int_2f2114]
	jne .L178ed0
	mov rcx, r8
	xor rcx, 1
	imul rcx, rcx, 92
	mov eax, dword ptr [rcx + rax + 88]
	cmp eax, dword ptr [rip + camera_int_2f2170]
	sete sil
	xor edx, edx
	jmp .L178ed4
.L178e81:
	mov r14b, byte ptr [rbp - 88]
	lea r12, [rbp - 180]
	jmp .L177f0d
.L178e91:
	vsubss xmm0, xmm1, xmm0
	xor eax, eax
	vmulss xmm0, xmm3, xmm0
.L178e9b:
	cmp rax, 3
	je .L17881a
	vmovss xmm1, dword ptr [r13 + 4*rax + 268]
	vfmadd213ss xmm1, xmm0, dword ptr [rbp + 4*rax - 204]
	vmovss dword ptr [rbp + 4*rax - 204], xmm1
	inc rax
	jmp .L178e9b
.L178ec7:
	xor edx, edx
	xor esi, esi
	mov r8, r14
	jmp .L178ed4
.L178ed0:
	xor edx, edx
.L178ed2:
	xor esi, esi
.L178ed4:
	movzx r14d, byte ptr [rip + camera_data_2f20b9]
	cmp r14d, 89
	ja .L179040
	cmp r14b, 6
	setae al
	test r14b, 3
	setne cl
	test al, cl
	jne .L179040
	lea rax, [rip + camera_data_254b42]
	lea rcx, [rip + aThisSide]
	test dl, dl
	lea rdi, [rip + data_25feb6]
	mov dword ptr [rbp - 44], r15d
	lea r15, [rbp - 320]
	mov dword ptr [rbp - 64], edx
	mov dword ptr [rbp - 80], esi
	mov qword ptr [rbp - 112], r8
	cmovne rcx, rax
	test sil, sil
	lea rax, [rip + camera_data_255f38]
	lea rsi, [rbp - 136]
	mov rdx, r15
	cmovne rdi, rax
	mov qword ptr [rbp - 336], rcx
	mov qword ptr [rbp - 88], rdi
	lea rdi, [rip + portal_exit_frame]
	vzeroupper
	call to_portal_local_coordinates
	vmovss xmm0, dword ptr [rip + int_240a00]
	lea rbx, [rbp - 320]
	lea rdi, [rip + portal_exit_frame]
	vmulss xmm0, xmm0, dword ptr [r15 + 8]
	lea r15, [rbp - 412]
	mov rdx, rbx
	mov rsi, r15
	vcvttss2si eax, xmm0
	mov dword ptr [rbp - 480], eax
	call to_portal_local_coordinates
	vmovss xmm2, dword ptr [rip + int_240a00]
	vmulss xmm0, xmm2, dword ptr [rbx + 8]
	vcvttss2si r9d, xmm0
	vmovss xmm0, dword ptr [rip + int_23fc90]
	vmulss xmm1, xmm0, dword ptr [rip + data_2f20ac]
	vcvttss2si r10d, xmm1
	vmulss xmm1, xmm2, dword ptr [rip + long_2f209c]
	vmovss xmm2, dword ptr [r15 - 20]
	vmulss xmm2, xmm2, dword ptr [rbp - 176]
	vcvttss2si r11d, xmm1
	vmovss xmm1, dword ptr [r15 - 24]
	vfmadd231ss xmm2, xmm1, dword ptr [rbp - 180]
	vmovss xmm1, dword ptr [r15 - 16]
	vfmadd132ss xmm1, xmm2, dword ptr [rbp - 172]
	vmulss xmm0, xmm1, xmm0
	vcvttss2si ebx, xmm0
	sub rsp, 8
	mov rdx, qword ptr [rbp - 336]
	mov r8d, dword ptr [rbp - 480]
	mov rcx, qword ptr [rbp - 88]
	mov esi, r14d
	lea rdi, [rip + aPortalViewDSSH]
	xor eax, eax
	push rbx
	mov rbx, qword ptr [rbp - 520]
	mov r15d, dword ptr [rbp - 44]
	push r11
	push r10
	call write_log_line
	mov r8, qword ptr [rbp - 112]
	mov esi, dword ptr [rbp - 80]
	mov edx, dword ptr [rbp - 64]
	add rsp, 32
.L179040:
	cmp byte ptr [rip + data_2f20ba], 0
	je .L1790a6
	mov r13, qword ptr [rbp - 456]
	xor eax, eax
	mov byte ptr [rip + camera_byte_2cb4d0], -1
.L179059:
	cmp rax, 48
	je .L179081
	mov ecx, dword ptr [r12 + 8]
	mov rdx, qword ptr [r12]
	add r12, 12
	mov dword ptr [rbp + rax - 632], ecx
	mov qword ptr [rbp + rax - 640], rdx
	add rax, 16
	jmp .L179059
.L179081:
	add rbx, 352
	lea rdx, [rbp - 412]
	lea rsi, [rbp - 640]
	mov rdi, rbx
	vzeroupper
	call write_camera_transform
	jmp .L1795a2
.L1790a6:
	movsx edi, byte ptr [rip + camera_byte_2cb4d0]
	mov eax, esi
	xor al, 1
	movzx ecx, al
	xor ecx, r8d
	test edi, edi
	cmovs edi, r8d
	cmp ecx, edi
	je .L1791a9
	lea rax, [rip + portal_blend_start_view]
	mov dword ptr [rbp - 44], r15d
	mov edi, GAME_E0CA190
	lea r15, [rip + portal_exit_frame]
	test sil, sil
	mov dword ptr [rbp - 112], ecx
	mov dword ptr [rbp - 64], edx
	mov dword ptr [rbp - 80], esi
	mov r14, rax
	cmovne r14, r15
	cmovne r15, rax
	vzeroupper
	call read_game_global_pointer
	vmovups ymm0, ymmword ptr [rip + data_2cd968]
	vmovups ymm1, ymmword ptr [rip + block_2cd950]
	vmovups ymmword ptr [rbp - 296], ymm0
	vmovups ymmword ptr [rbp - 320], ymm1
	test rax, rax
	je .L17919c
	test byte ptr [rax + 2208], 8
	mov r12, rax
	je .L17919c
	add r12, 2096
	xor ebx, ebx
.L179135:
	cmp rbx, 64
	je .L179179
	xor ecx, ecx
	cmp rbx, 48
	lea rdx, [r12 + rbx]
	mov rdi, r14
	mov rsi, r15
	lea r8, [rbp - 384]
	setne cl
	vzeroupper
	call transform_vector_between_frames
	mov eax, dword ptr [rbp - 376]
	mov dword ptr [r12 + rbx + 8], eax
	mov rax, qword ptr [rbp - 384]
	mov qword ptr [r12 + rbx], rax
	add rbx, 16
	jmp .L179135
.L179179:
	lea rcx, [rip + block_2cd950]
	lea rdx, [rbp - 320]
	mov rdi, r14
	mov rsi, r15
	vzeroupper
	call transform_matrix_through_portal
	mov rbx, qword ptr [rbp - 520]
.L17919c:
	mov r15d, dword ptr [rbp - 44]
	mov edx, dword ptr [rbp - 64]
	mov esi, dword ptr [rbp - 80]
	mov ecx, dword ptr [rbp - 112]
.L1791a9:
	mov byte ptr [rip + camera_byte_2cb4d0], cl
	test sil, sil
	je .L1791dd
	lea rcx, [rbp - 448]
	lea rdi, [rip + portal_exit_frame]
	lea rsi, [rip + portal_blend_start_view]
	mov rdx, rcx
	vzeroupper
	call map_frame_through_portals
	vxorps xmm1, xmm1, xmm1
	jmp .L179477
.L1791dd:
	vxorps xmm1, xmm1, xmm1
	test dl, dl
	jne .L179477
	vmovss xmm0, dword ptr [rbx + 464]
	lea rsi, [rbp - 412]
	lea rdi, [rip + portal_exit_frame]
	lea rdx, [rbp - 320]
	vmovss dword ptr [rbp - 64], xmm0
	vzeroupper
	call to_portal_local_coordinates
	cmp byte ptr [rip + byte_2f216d], 0
	vxorps xmm0, xmm0, xmm0
	mov dword ptr [rbp - 44], r15d
	jne .L1792e6
	vmovss xmm1, dword ptr [rbp - 312]
	vucomiss xmm1, dword ptr [rip + int_2406a8]
	ja .L1792e6
	vmovss xmm2, dword ptr [rip + int_23fc94]
	vucomiss xmm2, xmm1
	ja .L1792e6
	vmovss xmm0, dword ptr [rbp - 316]
	vbroadcastss xmm2, dword ptr [rip + int_2402b4]
	vaddss xmm0, xmm0, dword ptr [rip + data_2f2154]
	vaddss xmm0, xmm0, dword ptr [rip + int_2400cc]
	vxorps xmm1, xmm1, xmm2
	vxorps xmm0, xmm0, xmm2
	call compute_atan2_fast
	vmovss dword ptr [rbp - 80], xmm0
	vmovss xmm0, dword ptr [rbp - 428]
	vmovss xmm2, dword ptr [rip + int_23fd10]
	vxorps xmm3, xmm3, xmm3
	vmovaps xmm1, xmm0
	vfnmadd213ss xmm1, xmm0, xmm2
	vminss xmm2, xmm2, xmm1
	vcmpltss xmm1, xmm1, xmm3
	vsqrtss xmm2, xmm2, xmm2
	vandnps xmm1, xmm1, xmm2
	call compute_atan2_fast
	vmovss xmm1, dword ptr [rbp - 64]
	vxorps xmm2, xmm2, xmm2
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x71,0xb9,0x05,0x44,0x70,0x0c,0x00
.else
	.byte 0xc4,0xe2,0x71,0xb9,0x05,0xca,0x70,0x0c,0x00
.endif
	vmovss xmm1, dword ptr [rbp - 80]
	vsubss xmm0, xmm1, xmm0
	vmovss xmm1, dword ptr [rip + int_240568]
	vminss xmm1, xmm1, xmm0
	vcmpltss xmm0, xmm0, xmm2
	vandnps xmm0, xmm0, xmm1
.L1792e6:
	push -3
	pop r12
	lea r14, [rbp - 384]
	lea r15, [rbp - 240]
	mov rdi, r14
	mov rsi, r15
	call compute_sine_cosine
	vmovss xmm0, dword ptr [r14]
	vmovss xmm1, dword ptr [r15]
	lea r14, [rbp - 436]
	xor eax, eax
.L179316:
	cmp rax, 3
	je .L179357
	vmovss xmm3, dword ptr [rbp + 4*rax - 424]
	vmovss xmm2, dword ptr [rbp + 4*rax - 436]
	vmulss xmm4, xmm1, xmm3
	vfmadd231ss xmm4, xmm0, xmm2
	vmulss xmm2, xmm1, xmm2
	vfmsub231ss xmm2, xmm0, xmm3
	vmovss dword ptr [rbp + 4*rax - 320], xmm4
	vmovss dword ptr [rbp + 4*rax - 424], xmm2
	inc rax
	jmp .L179316
.L179357:
	lea rdi, [rbp - 320]
	vmovsd xmm1, qword ptr [rip + portal_exit_frame]
	lea rsi, [rip + camera_data_2f213c]
	mov eax, dword ptr [rdi + 8]
	mov rcx, qword ptr [rdi]
	mov dword ptr [r14 + 8], eax
	mov qword ptr [r14], rcx
	vmovsd xmm0, qword ptr [rbp - 412]
	vsubps xmm0, xmm0, xmm1
	vmovlps qword ptr [rdi], xmm0
	vmovss xmm0, dword ptr [rbp - 404]
	vsubss xmm0, xmm0, dword ptr [rip + camera_data_2f2120]
	vmovss dword ptr [rdi + 8], xmm0
	call dot_product_3d
	vxorps xmm1, xmm1, xmm1
	vucomiss xmm0, xmm1
	jae .L179458
	lea rsi, [rip + camera_data_2f213c]
	mov rdi, r14
	call dot_product_3d
	vmovss xmm1, dword ptr [rip + int_2402c0]
	mov r15d, dword ptr [rbp - 44]
	vucomiss xmm1, xmm0
	vxorps xmm1, xmm1, xmm1
	ja .L179477
	vmovss xmm1, dword ptr [rip + camera_data_2f2150]
	vmovss xmm0, dword ptr [rip + int_2408bc]
	vmovss xmm2, dword ptr [rip + data_2f2154]
	xor eax, eax
	lea rcx, [rip + data_27b840]
.L1793fc:
	cmp rax, 12
	je .L17945e
	vmulss xmm3, xmm1, dword ptr [rcx + 8*rax]
	vmulss xmm5, xmm2, dword ptr [rcx + 8*rax + 4]
	vxorps xmm4, xmm4, xmm4
	mov rdx, r12
.L179414:
	test rdx, rdx
	je .L17944f
	vmovss xmm6, dword ptr [r13 + 4*rdx + 256]
	vfmadd213ss xmm6, xmm3, dword ptr [r13 + 4*rdx + 244]
	vfmadd231ss xmm6, xmm5, dword ptr [r13 + 4*rdx + 268]
	vsubss xmm6, xmm6, dword ptr [rbp + 4*rdx - 400]
	vfmadd231ss xmm4, xmm6, dword ptr [rbp + 4*rdx - 424]
	inc rdx
	jmp .L179414
.L17944f:
	vminss xmm0, xmm4, xmm0
	inc rax
	jmp .L1793fc
.L179458:
	mov r15d, dword ptr [rbp - 44]
	jmp .L179477
.L17945e:
	vaddss xmm1, xmm0, dword ptr [rip + int_2406a8]
	vmovss xmm2, dword ptr [rip + int_240764]
	vcmpltss xmm0, xmm2, xmm0
	vandps xmm1, xmm0, xmm1
.L179477:
	vmovss xmm0, dword ptr [rip + data_2f20a8]
	vmovaps xmmword ptr [rbp - 64], xmm1
	vxorps xmm1, xmm1, xmm1
	mov byte ptr [rip + is_portal_view_passing], r15b
	vucomiss xmm0, xmm1
	jbe .L1794ab
	mov dword ptr [rip + portal_view_roll_amount], 0
	mov r13, qword ptr [rbp - 456]
	jmp .L179540
.L1794ab:
	lea r14, [rbp - 320]
	lea rdi, [rip + portal_view_forward_axis]
	lea rsi, [rip + portal_view_right_axis]
	mov rdx, r14
	vzeroupper
	call get_flat_exit_direction
	lea r15, [rbp - 384]
	lea rdi, [rbp - 180]
	lea rsi, [rbp - 168]
	mov rdx, r15
	call get_flat_exit_direction
	mov rdi, r14
	call get_heading_from_direction
	mov rdi, r15
	vmovss dword ptr [rbp - 44], xmm0
	call get_heading_from_direction
	vmovss xmm1, dword ptr [rbp - 44]
	mov r13, qword ptr [rbp - 456]
	vsubss xmm0, xmm1, xmm0
	vucomiss xmm0, dword ptr [rip + int_240844]
	jbe .L179521
	vaddss xmm0, xmm0, dword ptr [rip + int_240700]
	jmp .L179538
.L179521:
	vaddss xmm1, xmm0, dword ptr [rip + int_23fc04]
	vcmpltss xmm2, xmm0, dword ptr [rip + int_240560]
	vblendvps xmm0, xmm0, xmm1, xmm2
.L179538:
	vmovss dword ptr [rip + portal_view_roll_amount], xmm0
.L179540:
	lea rax, [rbp - 448]
	xor ecx, ecx
.L179549:
	cmp rcx, 48
	je .L17956e
	mov edx, dword ptr [rax + 8]
	mov rsi, qword ptr [rax]
	add rax, 12
	mov dword ptr [rbp + rcx - 632], edx
	mov qword ptr [rbp + rcx - 640], rsi
	add rcx, 16
	jmp .L179549
.L17956e:
	lea rdi, [rbx + 352]
	lea rdx, [rbp - 412]
	lea rsi, [rbp - 640]
	vzeroupper
	call write_camera_transform
	vmovaps xmm0, xmmword ptr [rbp - 64]
	vucomiss xmm0, dword ptr [rbx + 468]
	jbe .L1795a2
	vmovss dword ptr [rbx + 468], xmm0
.L1795a2:
	lea rdi, [rip + camera_data_2cb478]
	vzeroupper
	call get_frame_delta_seconds
	vmovss dword ptr [rbp - 44], xmm0
	vmovss xmm1, dword ptr [rip + int_240764]
	vmovss xmm2, dword ptr [rip + int_23fd28]
	vmovaps xmm3, xmm0
	lea rdi, [rip + camera_data_2cb464]
	movsx eax, byte ptr [rip + byte_2f43c8]
	vcvtsi2ss xmm0, xmm15, eax
	call smooth_value_double
	vmovss xmm1, dword ptr [rip + int_23fd10]
	vmovss xmm2, dword ptr [rip + int_23fd28]
	lea rdi, [rip + camera_data_2cb45c]
	vsubss xmm0, xmm1, xmm0
	vmovss xmm1, dword ptr [rip + int_2403e8]
	vmovss dword ptr [rbp - 64], xmm0
	movsx eax, byte ptr [rip + byte_2f43c9]
	vmovss xmm3, dword ptr [rbp - 44]
	vcvtsi2ss xmm0, xmm15, eax
	call smooth_value_double
	vcvtsi2ss xmm1, xmm15, dword ptr [rip + camera_step_setting]
	vmovss xmm4, dword ptr [rip + int_23fd10]
	mov ecx, dword ptr [rip + camera_int_2cb4d4]
	cmp ecx, 5
	vdivss xmm2, xmm1, dword ptr [rip + int_23fd18]
	push 1
	pop rax
	vmovss xmm1, dword ptr [rbp - 44]
	cmovb eax, ecx
	lea rcx, [rip + camera_data_27cfd0]
	vmovaps xmm5, xmm1
	vmulss xmm1, xmm1, dword ptr [rip + camera_int_23ff48]
	vdivss xmm1, xmm1, dword ptr [rcx + 8*rax]
	vaddss xmm3, xmm1, xmm4
	vmulss xmm1, xmm1, xmm1
	vmulss xmm1, xmm1, dword ptr [rip + int_240138]
	vaddss xmm1, xmm3, xmm1
	vmovss xmm3, dword ptr [rip + camera_setting_floats]
	vucomiss xmm2, xmm3
	jbe .L17968e
	vmulss xmm1, xmm3, xmm1
	vminss xmm3, xmm1, xmm2
	jmp .L179696
.L17968e:
	vdivss xmm1, xmm3, xmm1
	vmaxss xmm3, xmm1, xmm2
.L179696:
	vsubss xmm0, xmm4, xmm0
	vmovss xmm1, dword ptr [rcx + 8*rax + 4]
	vmovss dword ptr [rip + camera_setting_floats], xmm3
	lea rdi, [rip + camera_data_2cb444]
	vmovaps xmmword ptr [rbp - 80], xmm0
	vmulss xmm0, xmm2, dword ptr [rip + int_240a48]
	vcmpeqss xmm2, xmm3, xmm2
	vandps xmm2, xmm2, xmm0
	vmovaps xmm0, xmm3
	vmovaps xmm3, xmm5
	call smooth_value_double
	vmovss dword ptr [rbp - 112], xmm0
	vmovss xmm1, dword ptr [rip + int_2405f8]
	vmovss xmm2, dword ptr [rip + int_240858]
	lea rdi, [rip + camera_data_2cb44c]
	vcvtsi2ss xmm0, xmm15, dword ptr [rip + camera_offset_setting]
	vmovss xmm3, dword ptr [rbp - 44]
	call smooth_value_double
	vmovss xmm3, dword ptr [rbp - 44]
	vmovss dword ptr [rbp - 336], xmm0
	vmovss xmm2, dword ptr [rip + int_240a60]
	lea rdi, [rip + camera_data_2cb454]
	vmulss xmm1, xmm3, dword ptr [rip + int_2404f4]
	vcvttss2si rax, xmm1
	vsubss xmm1, xmm1, dword ptr [rip + int_240254]
	mov rcx, rax
	sar rcx, 63
	vcvttss2si rbx, xmm1
	vmovss xmm1, dword ptr [rip + int_240234]
	and rbx, rcx
	or rbx, rax
	add rbx, qword ptr [rip + camera_long_2cb470]
	mov qword ptr [rip + camera_long_2cb470], rbx
	vcvtsi2ss xmm0, xmm15, dword ptr [rip + camera_percent_setting]
	vdivss xmm0, xmm0, dword ptr [rip + int_240a00]
	call smooth_value_double
	vmovss xmm13, dword ptr [rbp - 64]
	vmovss xmm1, dword ptr [rip + int_240980]
	vmovss xmm2, dword ptr [rip + int_23ffc8]
	vmovss xmm3, dword ptr [rip + int_23ffcc]
	vmovss xmm4, dword ptr [rip + int_2409a8]
	vmovss xmm5, dword ptr [rip + int_23fd18]
	vmovss xmm6, dword ptr [rip + int_2406d8]
	xor ecx, ecx
	lea rsi, [rip + camera_data_27d000]
	vmulss xmm0, xmm13, xmm0
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x79,0xa9,0x0d,0xab,0x67,0x0c,0x00
.else
	.byte 0xc4,0xe2,0x79,0xa9,0x0d,0x31,0x68,0x0c,0x00
.endif
	vmulss xmm0, xmm0, xmm1
	vxorps xmm1, xmm1, xmm1
.L1797c1:
	cmp rcx, 3
	je .L179906
	and dword ptr [rbp + 4*rcx - 320], 0
	vucomiss xmm0, xmm1
	jbe .L1798fe
	lea rdi, [rcx + 2*rcx + 1]
	vxorps xmm7, xmm7, xmm7
	xor r8d, r8d
.L1797e9:
	cmp r8, 3
	je .L1798f5
	mov rax, r8
	lea r10d, [rdi + r8]
	xor r11d, r11d
	shl rax, 4
	mov r9d, dword ptr [rax + rsi]
	lea rdx, [rsi + rax]
	mov rax, rbx
	vmovss xmm8, dword ptr [rdx + 4*rcx + 4]
	xor edx, edx
	div r9
.L179817:
	cmp r11, 2
	je .L17986f
	lea r14d, [r11 + rax]
	mov r15d, r10d
	imul r14d, r14d, 2654435769
	xor r15d, r14d
	shr r14d, 16
	xor r14d, r15d
	imul r14d, r14d, 2246822507
	mov r15d, r14d
	shr r15d, 13
	xor r15d, r14d
	imul r14d, r15d, 3266489909
	mov r15d, r14d
	shr r15d, 16
	xor r15d, r14d
	vcvtsi2ss xmm9, xmm15, r15d
	vmulss xmm9, xmm9, xmm6
	vmovss dword ptr [rbp + 4*r11 - 384], xmm9
	inc r11
	jmp .L179817
.L17986f:
	test rdx, rdx
	js .L17987b
	vcvtsi2ss xmm9, xmm15, rdx
	jmp .L179891
.L17987b:
	mov rax, rdx
	and edx, 1
	shr rax
	or rdx, rax
	vcvtsi2ss xmm9, xmm15, rdx
	vaddss xmm9, xmm9, xmm9
.L179891:
	mov eax, r9d
	vmulss xmm8, xmm8, xmm0
	inc r8
	vcvtsi2ss xmm10, xmm15, rax
	vdivss xmm9, xmm9, xmm10
	vmovss xmm10, dword ptr [rbp - 384]
	vaddss xmm11, xmm9, xmm2
	vmulss xmm12, xmm10, xmm9
	vfmsub231ss xmm12, xmm11, dword ptr [rbp - 380]
	vmulss xmm11, xmm9, xmm12
	vmovaps xmm12, xmm3
	vfmadd213ss xmm12, xmm9, xmm4
	vmulss xmm11, xmm9, xmm11
	vfmadd213ss xmm12, xmm9, xmm5
	vmulss xmm11, xmm9, xmm11
	vmulss xmm11, xmm12, xmm11
	vfmadd231ss xmm11, xmm10, xmm9
	vaddss xmm9, xmm11, xmm11
	vfmadd231ss xmm7, xmm8, xmm9
	jmp .L1797e9
.L1798f5:
	vmovss dword ptr [rbp + 4*rcx - 320], xmm7
.L1798fe:
	inc rcx
	jmp .L1797c1
.L179906:
	vmovss xmm0, dword ptr [rbp - 112]
	vmovss xmm2, dword ptr [rip + int_23fd10]
	vmovsd xmm3, qword ptr [rbp - 320]
	vbroadcastss xmm4, dword ptr [rbp - 80]
	vmulss xmm1, xmm13, dword ptr [rbp - 336]
	cmp dword ptr [rip + camera_view_mode], 1
	vaddss xmm0, xmm0, dword ptr [rip + int_23ffc8]
	vmulps xmm3, xmm4, xmm3
	vfmadd213ss xmm0, xmm13, xmm2
	vmovlps qword ptr [rbp - 320], xmm3
	jg .L179960
	cmp dword ptr [rip + is_spooner_mode_on], 0
	vmovaps xmm2, xmm0
	je .L179960
	vmovss xmm2, dword ptr [rip + int_23fd10]
.L179960:
	lea rsi, [rbp - 320]
	mov rdi, r13
	vmovss dword ptr [rip + camera_frame_scale], xmm2
	vmovss dword ptr [rbp - 44], xmm0
	vmovss dword ptr [rbp - 64], xmm1
	call apply_camera_zoom_and_tilt
	cmp dword ptr [rip + camera_view_mode], 1
	jne .L1799f9
	cmp dword ptr [rip + camera_view_setup_step], 0
	je .L1799f9
	mov edi, dword ptr [rip + camera_working_data]
	call get_pool_object_by_handle
	test rax, rax
	je .L1799f9
	mov ecx, dword ptr [rip + camera_working_data]
	cmp dword ptr [rip + camera_int_2cb4d8], ecx
	jne .L1799bb
	vmovss xmm0, dword ptr [rip + camera_int_2f43cc]
	jmp .L1799ce
.L1799bb:
	mov dword ptr [rip + camera_int_2cb4d8], ecx
	vmovss xmm0, dword ptr [rax + 112]
	vmovss dword ptr [rip + camera_int_2f43cc], xmm0
.L1799ce:
	vmovss dword ptr [rax + 112], xmm0
	cmp dword ptr [rip + is_spooner_mode_on], 0
	jne .L1799f9
	vmovss xmm0, dword ptr [rbp - 44]
	vmovss xmm1, dword ptr [rbp - 64]
	add rax, 32
	lea rsi, [rbp - 320]
	mov rdi, rax
	call apply_camera_zoom_and_tilt
.L1799f9:
	add rsp, 648
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L179a0b:
	mov edx, dword ptr [rip + is_custom_camera_applied]
	jmp .L179ad7
.L179a16:
	vmovss xmm1, dword ptr [rip + int_23fd10]
	vmovss xmm4, dword ptr [rip + int_240778]
	mov edx, dword ptr [rip + is_custom_camera_applied]
	xor esi, esi
	lea rdi, [rip + long_2de7f0]
	vxorps xmm2, xmm2, xmm2
	vsubss xmm3, xmm1, xmm9
	vxorps xmm1, xmm1, xmm1
.L179a42:
	cmp rsi, 12
	je .L179a89
	vmovaps xmm5, xmm4
	cmp rsi, 8
	je .L179a56
	vxorps xmm5, xmm5, xmm5
.L179a56:
	vmovss xmm7, dword ptr [rsi + rdi]
	vmovss xmm6, dword ptr [rbp + rsi - 384]
	add rsi, 4
	vmulss xmm8, xmm9, xmm7
	vdivss xmm8, xmm8, xmm3
	vsubss xmm6, xmm6, xmm8
	vsubss xmm5, xmm6, xmm5
	vfmadd231ss xmm2, xmm5, xmm5
	vsubss xmm5, xmm5, xmm7
	vfmadd231ss xmm1, xmm5, xmm5
	jmp .L179a42
.L179a89:
	vucomiss xmm2, dword ptr [rip + int_240674]
	jbe .L179aa6
	vmulss xmm3, xmm2, dword ptr [rip + int_240138]
	vucomiss xmm3, xmm1
	jbe .L179aa6
	push 1
	pop rdx
	jmp .L179ad1
.L179aa6:
	vmulss xmm3, xmm1, dword ptr [rip + int_240138]
	vmovss xmm4, dword ptr [rip + int_240674]
	xor edi, edi
	vcmpltss xmm1, xmm4, xmm1
	vcmpltss xmm2, xmm2, xmm3
	vandps xmm1, xmm1, xmm2
	vmovd esi, xmm1
	test sil, 1
	cmovne edx, edi
.L179ad1:
	mov dword ptr [rip + is_custom_camera_applied], edx
.L179ad7:
	vmovss xmm1, dword ptr [rip + long_2de7f0]
	vmovss xmm2, dword ptr [rip + camera_data_2de7f4]
	vmovss xmm3, dword ptr [rip + int_2de7f8]
	xor esi, esi
.L179af1:
	cmp rsi, 3
	je .L176716
	vxorps xmm4, xmm4, xmm4
	test edx, edx
	je .L179b20
	cmp qword ptr [r14], GAME_A6DEF70
	jne .L179b20
	vmulss xmm4, xmm2, dword ptr [rax + 4*rsi + 80]
	vfmadd231ss xmm4, xmm1, dword ptr [rax + 4*rsi + 64]
	vfmadd231ss xmm4, xmm3, dword ptr [rax + 4*rsi + 96]
.L179b20:
	vmovss xmm5, dword ptr [rbp + 4*rsi - 320]
	vsubss xmm4, xmm5, xmm4
	vmulss xmm4, xmm9, xmm4
	vmovss dword ptr [rbp + 4*rsi - 320], xmm4
	inc rsi
	jmp .L179af1
	.size update_custom_camera, . - update_custom_camera
.endif

// Smoothly blends a value when the camera mode switches.
.ifndef FROM_C_blend_camera_mode_value
	.section .text.blend_camera_mode_value,"ax",@progbits
	.globl blend_camera_mode_value
	.type blend_camera_mode_value,@function
blend_camera_mode_value:
	mov eax, dword ptr [rdi]
	cmp eax, esi
	jne .L179b4c
	vmovss xmm2, dword ptr [rdi + 8]
	jmp .L179b5f
.L179b4c:
	vmovss xmm2, dword ptr [rdi + 12]
	shr eax, 31
	vmovss dword ptr [rdi + 4], xmm2
	vcvtsi2ss xmm2, xmm15, eax
	mov dword ptr [rdi], esi
.L179b5f:
	vdivss xmm1, xmm1, dword ptr [rip + int_23ff64]
	vaddss xmm1, xmm1, xmm2
	vmovss xmm2, dword ptr [rip + int_23fd10]
	vucomiss xmm2, xmm1
	vminss xmm2, xmm1, xmm2
	vmovss dword ptr [rdi + 8], xmm2
	jbe .L179ba9
	vmovss xmm2, dword ptr [rdi + 4]
	vsubss xmm0, xmm0, xmm2
	vmulss xmm0, xmm1, xmm0
	vmulss xmm3, xmm1, xmm0
	vmovss xmm0, dword ptr [rip + int_23fd6c]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x71,0xa9,0x05,0x38,0x6c,0x0c,0x00
.else
	.byte 0xc4,0xe2,0x71,0xa9,0x05,0xba,0x6c,0x0c,0x00
.endif
	vfmadd213ss xmm0, xmm3, xmm2
.L179ba9:
	vmovss dword ptr [rdi + 12], xmm0
	ret
	.size blend_camera_mode_value, . - blend_camera_mode_value
.endif

// Moves a value toward a target by a time based factor.
.ifndef FROM_C_smooth_value_toward
	.section .text.smooth_value_toward,"ax",@progbits
	.globl smooth_value_toward
	.type smooth_value_toward,@function
smooth_value_toward:
	push rbp
	mov rbp, rsp
	and rsp, -32
	sub rsp, 96
	vmovups ymmword ptr [rbp - 48], ymm3
	vmovups ymmword ptr [rbp - 80], ymm2
	vmovaps xmm2, xmm1
	vmovaps xmm1, xmm0
	vmovss xmm0, dword ptr [rdi]
	vmovss xmm3, dword ptr [rip + camera_frame_delta_time]
	call approach_value_exponential
	vmovups ymm2, ymmword ptr [rbp - 80]
	vmovups ymm3, ymmword ptr [rbp - 48]
	vmovss dword ptr [rdi], xmm0
	mov rsp, rbp
	pop rbp
	vzeroupper
	ret
	.size smooth_value_toward, . - smooth_value_toward
.endif

// Projects a point by angle and field of view, returning -1 if behind.
.ifndef FROM_C_project_to_screen_height
	.section .text.project_to_screen_height,"ax",@progbits
	.globl project_to_screen_height
	.type project_to_screen_height,@function
project_to_screen_height:
	push rbp
	mov rbp, rsp
	vmovaps xmm6, xmm0
	vmovaps xmm0, xmm3
	call cosine_radians
	vmovaps xmm5, xmm0
	vmovaps xmm0, xmm3
	call sine_radians
	vsubss xmm1, xmm2, xmm1
	vmovss xmm3, dword ptr [rip + int_240764]
	vmulss xmm2, xmm1, xmm0
	vfmadd231ss xmm2, xmm6, xmm5
	vucomiss xmm3, xmm2
	jae .L17dbe9
	vmulss xmm0, xmm6, xmm0
	vmovss xmm3, dword ptr [rip + int_240138]
	vfmsub213ss xmm5, xmm1, xmm0
	vmulss xmm0, xmm5, xmm3
	vmulss xmm5, xmm0, dword ptr [rip + camera_int_240830]
	vmulss xmm0, xmm4, xmm3
	vmulss xmm1, xmm0, dword ptr [rip + int_240a68]
	vmovaps xmm0, xmm1
	call cosine_radians
	vmulss xmm4, xmm5, xmm0
	vmovaps xmm0, xmm1
	call sine_radians
	vmulss xmm0, xmm2, xmm0
	vdivss xmm0, xmm4, xmm0
	vaddss xmm0, xmm0, xmm3
	jmp .L17dbf1
.L17dbe9:
	vmovss xmm0, dword ptr [rip + int_23ffc8]
.L17dbf1:
	pop rbp
	ret
	.size project_to_screen_height, . - project_to_screen_height
.endif

// Returns the camera distance kept within limits.
.ifndef FROM_C_get_clamped_camera_distance
	.section .text.get_clamped_camera_distance,"ax",@progbits
	.globl get_clamped_camera_distance
	.type get_clamped_camera_distance,@function
get_clamped_camera_distance:
	vmovss xmm0, dword ptr [rip + camera_subject_length]
	vmovss xmm2, dword ptr [rip + floor_height_ahead]
	vmaxss xmm1, xmm0, dword ptr [rip + int_240054]
	vaddss xmm2, xmm2, dword ptr [rip + int_240848]
	vmulss xmm0, xmm0, dword ptr [rip + int_23ff64]
	vaddss xmm1, xmm1, dword ptr [rip + int_2403d4]
	vminss xmm1, xmm1, xmm2
	vmaxss xmm0, xmm1, xmm0
	ret
	.size get_clamped_camera_distance, . - get_clamped_camera_distance
.endif

// Moves the free camera from stick input with speed limits.
.ifndef FROM_C_move_free_camera
	.section .text.move_free_camera,"ax",@progbits
	.globl move_free_camera
	.type move_free_camera,@function
move_free_camera:
	cmp dword ptr [rip + is_menu_open], 0
	je .L182acb
	cmp dword ptr [rip + is_spooner_mode_on], 0
	je .L182ae0
	cmp dword ptr [rip + free_camera_input_override], 0
	je .L182ae0
.L182acb:
	cmp dword ptr [rip + is_game_input_blocked], 0
	jne .L182ae0
	test dword ptr [rip + game_blocking_state_flags], 12
	je .L182ae1
.L182ae0:
	ret
.L182ae1:
	xor eax, eax
	xchg dword ptr [rip + is_camera_jump_requested], eax
	test eax, eax
	je .L182b07
	mov eax, dword ptr [rip + int_2edb50]
	mov rcx, qword ptr [rip + long_2edb48]
	mov dword ptr [rip + free_camera_position_z], eax
	mov qword ptr [rip + free_camera_position_xy], rcx
.L182b07:
	vcmpless xmm1, xmm0, dword ptr [rip + int_240764]
	vmovss xmm2, dword ptr [rip + int_240460]
	vxorps xmm6, xmm6, xmm6
	vpbroadcastd xmm4, dword ptr [rip + int_23fe18]
	vbroadcastss xmm7, dword ptr [rip + int_240234]
	vpbroadcastq xmm8, qword ptr [rip + long_2446e8]
	vblendvps xmm1, xmm2, xmm0, xmm1
	vcmpltss xmm0, xmm6, xmm0
	vblendvps xmm2, xmm2, xmm1, xmm0
	vmovsd xmm1, qword ptr [rdi]
	vmovss xmm0, dword ptr [rdi + 8]
	movzx eax, byte ptr [rip + left_stick_x]
	movzx ecx, byte ptr [rip + left_stick_y]
	vpinsrd xmm4, xmm4, ecx, 0
	vmulps xmm3, xmm1, xmm1
	vmovshdup xmm5, xmm3
	vpbroadcastd xmm3, dword ptr [rip + int_23fe18]
	vpinsrd xmm3, xmm3, eax, 1
	vpsubd xmm3, xmm3, xmm4
	vbroadcastss xmm4, dword ptr [rip + int_2403d8]
	vcvtdq2ps xmm3, xmm3
	vdivps xmm4, xmm3, xmm4
	vbroadcastss xmm3, dword ptr [rip + int_240984]
	vandps xmm3, xmm4, xmm3
	vcmpnltps xmm7, xmm3, xmm7
	vmovd xmm3, dword ptr [rip + pressed_pad_buttons]
	vandps xmm4, xmm7, xmm4
	vpinsrd xmm3, xmm3, dword ptr [rip + pressed_pad_buttons], 1
	vpand xmm3, xmm8, xmm3
	vpcmpeqd xmm3, xmm8, xmm3
	vpbroadcastd xmm8, dword ptr [rip + int_23fd10]
	vpand xmm3, xmm8, xmm3
	vpxor xmm8, xmm8, xmm8
	vhsubps xmm3, xmm3, xmm3
	vcmpneqps xmm7, xmm8, xmm4
	vshufps xmm7, xmm7, xmm7, 80
	vmovmskpd eax, xmm7
	test al, 2
	jne .L182bf9
	test al, 1
	jne .L182bf9
	vxorps xmm7, xmm7, xmm7
	vucomiss xmm3, xmm7
	jne .L182bf9
	jnp .L182c09
.L182bf9:
	vaddss xmm6, xmm2, dword ptr [rip + camera_int_2f43c4]
	vminss xmm6, xmm6, dword ptr [rip + int_2401d4]
.L182c09:
	vmovss dword ptr [rip + camera_int_2f43c4], xmm6
	xor eax, eax
	vmulss xmm6, xmm6, xmm6
	vmulss xmm7, xmm6, dword ptr [rip + int_240038]
	lea rcx, [rip + camera_data_2427a8]
	vmovss xmm6, dword ptr [rip + int_24086c]
	vfmadd231ss xmm5, xmm1, xmm1
	test dword ptr [rip + pressed_pad_buttons], 2
	sete al
	cmp dword ptr [rip + is_spooner_mode_on], 0
	vmovss xmm8, dword ptr [rcx + 4*rax]
	je .L182c68
	xor eax, eax
	cmp dword ptr [rip + is_spooner_fast_move], 0
	lea rcx, [rip + data_244210]
	sete al
	vmovss xmm9, dword ptr [rcx + 4*rax]
	jmp .L182c70
.L182c68:
	vmovss xmm9, dword ptr [rip + int_23fd10]
.L182c70:
	vsqrtss xmm5, xmm5, xmm5
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x41,0xa9,0x35,0x67,0xd9,0x0b,0x00
.else
	.byte 0xc4,0xe2,0x41,0xa9,0x35,0xed,0xd9,0x0b,0x00
.endif
	mov eax, dword ptr [rip + free_camera_speed_level]
	vmulss xmm8, xmm8, xmm9
	cmp eax, 2
	jge .L182c97
	vmovss xmm7, dword ptr [rip + int_2401d4]
	jmp .L182c9f
.L182c97:
	vcvtsi2ss xmm7, xmm15, dword ptr [rip + free_camera_speed_level]
.L182c9f:
	vmulss xmm7, xmm8, xmm7
	vucomiss xmm5, dword ptr [rip + int_2403c8]
	vbroadcastss xmm5, xmm5
	vfmadd213ss xmm0, xmm4, xmm3
	lea rcx, [rip + camera_working_data]
	vmulss xmm6, xmm6, xmm7
	vmovshdup xmm7, xmm1
	vmulss xmm2, xmm2, xmm6
	vbroadcastss xmm6, dword ptr [rip + int_2402b4]
	seta al
	vxorps xmm6, xmm1, xmm6
	vinsertps xmm6, xmm7, xmm6, 16
	vmovss xmm7, dword ptr [rip + int_23fd10]
	vdivps xmm5, xmm6, xmm5
	vmovd xmm6, eax
	xor eax, eax
	vpbroadcastb xmm6, xmm6
	vpslld xmm6, xmm6, 31
	vblendvps xmm5, xmm7, xmm5, xmm6
	vmovshdup xmm6, xmm4
	vmulps xmm5, xmm5, xmm6
	vbroadcastss xmm6, xmm4
	vfmadd213ps xmm6, xmm1, xmm5
	vmovsd xmm1, qword ptr [rip + free_camera_position_xy]
	vbroadcastss xmm5, xmm2
	vfmadd213ps xmm5, xmm6, xmm1
	vmovss xmm1, dword ptr [rip + camera_int_23fc68]
	vmovlps qword ptr [rip + free_camera_position_xy], xmm5
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x69,0xa9,0x05,0xab,0x52,0x15,0x00
.else
	.byte 0xc4,0xe2,0x69,0xa9,0x05,0xb5,0x4e,0x15,0x00
.endif
	vmovss dword ptr [rip + free_camera_position_z], xmm0
	vmovss xmm0, dword ptr [rip + int_240a04]
.L182d4d:
	cmp rax, 2
	je .L182ae0
	vmovss xmm2, dword ptr [rcx + 4*rax + 128]
	vmovaps xmm3, xmm0
	vucomiss xmm2, xmm0
	ja .L182d78
	vucomiss xmm1, xmm2
	vmovaps xmm3, xmm1
	ja .L182d78
	vmovaps xmm3, xmm2
.L182d78:
	vmovss dword ptr [rcx + 4*rax + 128], xmm3
	inc rax
	jmp .L182d4d
	.size move_free_camera, . - move_free_camera
.endif

// Writes the camera matrix and sector based position into a structure.
.ifndef FROM_C_write_camera_transform
	.section .text.write_camera_transform,"ax",@progbits
	.globl write_camera_transform
	.type write_camera_transform,@function
write_camera_transform:
	vmovups ymm0, ymmword ptr [rsi]
	vmovups ymm1, ymmword ptr [rsi + 16]
	xor eax, eax
	vmovups ymmword ptr [rdi + 48], ymm1
	vmovups ymmword ptr [rdi + 32], ymm0
	vmovss xmm0, dword ptr [rip + int_240340]
	vmovss xmm1, dword ptr [rip + int_2401d0]
.L182dab:
	cmp rax, 2
	je .L182dda
	vmovss xmm2, dword ptr [rdx + 4*rax]
	vmulss xmm3, xmm2, xmm0
	vcvttss2si ecx, xmm3
	mov word ptr [rsp + 2*rax - 4], cx
	movsx ecx, cx
	vcvtsi2ss xmm3, xmm15, ecx
	vfmadd132ss xmm3, xmm2, xmm1
	vmovss dword ptr [rdi + 4*rax + 80], xmm3
	inc rax
	jmp .L182dab
.L182dda:
	vmovss xmm0, dword ptr [rdx + 8]
	vmovss dword ptr [rdi + 88], xmm0
	mov eax, dword ptr [rsp - 4]
	mov dword ptr [rdi + 92], eax
	vzeroupper
	ret
	.size write_camera_transform, . - write_camera_transform
.endif

// Draws a light in front of the camera.
.ifndef FROM_C_draw_camera_light
	.section .text.draw_camera_light,"ax",@progbits
	.globl draw_camera_light
	.type draw_camera_light,@function
draw_camera_light:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 88
	vmovss dword ptr [rbp - 12], xmm0
	vaddss xmm0, xmm0, dword ptr [rip + int_240148]
	vmovss dword ptr [rbp - 32], xmm3
	vmovss dword ptr [rbp - 24], xmm2
	mov ebx, edi
	vmovss dword ptr [rbp - 36], xmm1
	call fast_sine
	vmovss dword ptr [rbp - 28], xmm0
	vmovss xmm0, dword ptr [rbp - 12]
	call fast_sine
	vmovss dword ptr [rbp - 12], xmm0
	vmovss xmm0, dword ptr [rip + data_2d8e78]
	vmovss dword ptr [rbp - 16], xmm0
	call fast_sine
	vmovss dword ptr [rbp - 20], xmm0
	vmovss xmm0, dword ptr [rbp - 16]
	vaddss xmm0, xmm0, dword ptr [rip + int_240148]
	call fast_sine
	vmovd xmm1, dword ptr [rbp - 24]
	vmovss xmm4, dword ptr [rbp - 12]
	vmovss xmm7, dword ptr [rbp - 20]
	vmovss xmm6, dword ptr [rbp - 28]
	vmovsd xmm2, qword ptr [rip + camera_rotation_pitch_roll]
	vmovd xmm5, dword ptr [rbp - 32]
	vmovd eax, xmm1
	vmovd xmm1, ebx
	vmulss xmm3, xmm4, xmm7
	vmulss xmm4, xmm4, xmm0
	vpinsrd xmm1, xmm1, eax, 1
	vpshufb xmm1, xmm1, xmmword ptr [rip + camera_block_240c90]
	vfmadd231ss xmm3, xmm6, xmm0
	vfnmadd231ss xmm4, xmm7, xmm6
	vmovd eax, xmm5
	vinsertps xmm0, xmm4, xmm3, 16
	vbroadcastss xmm3, dword ptr [rip + int_240034]
	vpmovzxdq ymm1, xmm1
	vmovdqu ymmword ptr [rbp - 80], ymm1
	vmovss xmm1, dword ptr [rbp - 36]
	mov qword ptr [rbp - 48], rax
	vaddss xmm1, xmm1, dword ptr [rip + camera_rotation_yaw]
	vfmadd213ps xmm3, xmm0, xmm2
	vmovlps qword ptr [rbp - 96], xmm3
	vmovss dword ptr [rbp - 88], xmm1
	and dword ptr [rbp - 84], 0
	vucomiss xmm5, dword ptr [rip + int_2403c8]
	jbe .L182f01
	lea rsi, [rbp - 96]
	push 7
	pop rdx
	mov edi, NATIVE_DRAW_LIGHT_WITH_RANGE
	vzeroupper
	call call_native_no_result_buffer
.L182f01:
	add rsp, 88
	pop rbx
	pop rbp
	vzeroupper
	ret
	.size draw_camera_light, . - draw_camera_light
.endif

// Computes position, roll and field of view at a time on a camera path.
.ifndef FROM_C_evaluate_camera_path_pose
	.section .text.evaluate_camera_path_pose,"ax",@progbits
	.globl evaluate_camera_path_pose
	.type evaluate_camera_path_pose,@function
evaluate_camera_path_pose:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 96
	vmovss dword ptr [rbp - 24], xmm0
	mov rbx, rsi
	lea rdx, [rsi + 60]
	lea rsi, [rbp - 96]
	lea rcx, [rbp - 108]
	vmovaps xmm0, xmm1
	vmovss dword ptr [rbp - 20], xmm1
	mov r14d, edi
	call interpolate_camera_keyframes
	vmovss xmm0, dword ptr [rbp - 24]
	vmovss xmm1, dword ptr [rbp - 20]
	lea rsi, [rbp - 40]
	mov edi, r14d
	call get_smoothed_path_direction
	vmovss xmm0, dword ptr [rbp - 20]
	lea rsi, [rbp - 64]
	mov edi, r14d
	vaddss xmm1, xmm0, dword ptr [rip + int_23ff74]
	vmovss xmm0, dword ptr [rbp - 24]
	vmovss dword ptr [rbp - 28], xmm1
	call get_smoothed_path_direction
	vmovss xmm0, dword ptr [rip + int_23ffdc]
	lea rsi, [rbp - 52]
	mov edi, r14d
	vaddss xmm1, xmm0, dword ptr [rbp - 20]
	vmovss xmm0, dword ptr [rbp - 24]
	call get_smoothed_path_direction
	vmovss xmm0, dword ptr [rbp - 20]
	vucomiss xmm0, dword ptr [rip + int_23ffdc]
	vxorps xmm0, xmm0, xmm0
	jbe .L183016
	vmovss xmm1, dword ptr [rbp - 60]
	vmovss xmm4, dword ptr [rbp - 48]
	vmovss xmm2, dword ptr [rbp - 64]
	vmovss xmm3, dword ptr [rbp - 52]
	vmulss xmm5, xmm1, xmm1
	vmulss xmm6, xmm4, xmm4
	vfmadd231ss xmm5, xmm2, xmm2
	vfmadd231ss xmm6, xmm3, xmm3
	vmulss xmm5, xmm5, xmm6
	vsqrtss xmm5, xmm5, xmm5
	vucomiss xmm5, dword ptr [rip + int_2403c8]
	jbe .L183016
	vmulss xmm0, xmm2, xmm4
	vfmsub213ss xmm3, xmm1, xmm0
	vdivss xmm0, xmm3, xmm5
	vdivss xmm0, xmm0, dword ptr [rip + int_2405d8]
	vmulss xmm0, xmm0, dword ptr [rip + int_24070c]
	vmovss dword ptr [rbp - 20], xmm0
	vmovss xmm0, dword ptr [rbp - 28]
	vdivss xmm0, xmm0, dword ptr [rip + int_2407dc]
	call smootherstep
	vmulss xmm0, xmm0, dword ptr [rbp - 20]
.L183016:
	vmovss xmm1, dword ptr [rbp - 80]
	vmovss xmm2, dword ptr [rip + int_240a68]
	xor eax, eax
	lea rcx, [rip + data_27e408]
.L18302c:
	cmp rax, 12
	je .L183056
	vmovss xmm3, dword ptr [rbp + rax - 96]
	vmovss dword ptr [rbx + rax + 48], xmm3
	vmulss xmm3, xmm1, dword ptr [rax + rcx]
	vfmadd213ss xmm3, xmm2, dword ptr [rbp + rax - 40]
	vmovss dword ptr [rbp + rax - 40], xmm3
	add rax, 4
	jmp .L18302c
.L183056:
	vbroadcastss xmm1, dword ptr [rip + int_2402b4]
	vmovss xmm2, dword ptr [rip + int_24033c]
	lea r14, [rbp - 40]
	mov rdi, r14
	vxorps xmm1, xmm0, xmm1
	vmaxss xmm1, xmm1, xmm0
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x71,0xa9,0x15,0x91,0xcc,0x0b,0x00
.else
	.byte 0xc4,0xe2,0x71,0xa9,0x15,0x1b,0xcd,0x0b,0x00
.endif
	vdivss xmm0, xmm0, xmm2
	vmovss dword ptr [rbp - 20], xmm0
	call normalize_path_vector
	vmovss xmm0, dword ptr [rbp - 20]
	mov rdi, rbx
	mov rsi, r14
	call build_camera_axes
	mov dword ptr [rbx + 72], 1112014848
	add rsp, 96
	pop rbx
	pop r14
	pop rbp
	ret
	.size evaluate_camera_path_pose, . - evaluate_camera_path_pose
.endif

// Builds camera axes from a direction and roll.
.ifndef FROM_C_build_camera_axes
	.section .text.build_camera_axes,"ax",@progbits
	.globl build_camera_axes
	.type build_camera_axes,@function
build_camera_axes:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 72
	vmovss xmm1, dword ptr [rsi + 4]
	lea r15, [rbp - 40]
	vbroadcastss xmm2, dword ptr [rip + int_2402b4]
	vmovss dword ptr [rbp - 28], xmm0
	vaddss xmm0, xmm0, dword ptr [rip + int_240148]
	mov r14, rsi
	mov rbx, rdi
	vmovss dword ptr [r15], xmm1
	vmovss dword ptr [rbp - 44], xmm1
	vmovss xmm1, dword ptr [rsi]
	vmovaps xmmword ptr [rbp - 96], xmm1
	vxorps xmm1, xmm1, xmm2
	vmovss dword ptr [r15 + 4], xmm1
	and dword ptr [r15 + 8], 0
	vmovaps xmmword ptr [rbp - 80], xmm1
	call fast_sine
	vmovss dword ptr [rbp - 48], xmm0
	vmovss xmm0, dword ptr [rbp - 28]
	call fast_sine
	mov rdi, r15
	vmovss dword ptr [rbp - 28], xmm0
	call normalize_path_vector
	vmovss xmm1, dword ptr [rip + int_240918]
	vucomiss xmm1, xmm0
	jbe .L183196
	vmovss xmm0, dword ptr [rip + int_23fd10]
	vxorps xmm1, xmm1, xmm1
	vmovlps qword ptr [rbp - 40], xmm0
	vmovss xmm0, dword ptr [rip + int_23fd10]
	jmp .L1831a0
.L183196:
	vmovss xmm0, dword ptr [rbp - 40]
	vmovss xmm1, dword ptr [rbp - 36]
.L1831a0:
	vmovss xmm3, dword ptr [rbp - 32]
	vmovss xmm5, dword ptr [rbp - 44]
	vmovss xmm2, dword ptr [r14 + 8]
	xor eax, eax
	vmulss xmm4, xmm3, xmm5
	vfmsub231ss xmm4, xmm1, xmm2
	vmulss xmm2, xmm0, xmm2
	vmulss xmm1, xmm1, dword ptr [rbp - 80]
	vmovss dword ptr [rbp - 60], xmm4
	vmovaps xmm4, xmmword ptr [rbp - 96]
	vfmadd231ss xmm1, xmm0, xmm5
	vfmsub213ss xmm4, xmm3, xmm2
	vmovss xmm3, dword ptr [rbp - 48]
	vmovss dword ptr [rbp - 56], xmm4
	vmovss xmm4, dword ptr [rbp - 28]
	vmovss dword ptr [rbp - 52], xmm1
.L1831ec:
	cmp rax, 3
	je .L18322c
	vmovss xmm1, dword ptr [rbp + 4*rax - 60]
	vmovss xmm0, dword ptr [rbp + 4*rax - 40]
	vmulss xmm2, xmm4, xmm1
	vfmsub231ss xmm2, xmm3, xmm0
	vmulss xmm0, xmm4, xmm0
	vfmadd231ss xmm0, xmm3, xmm1
	vmovss dword ptr [rbx + 4*rax], xmm2
	vmovss xmm2, dword ptr [r14 + 4*rax]
	vmovss dword ptr [rbx + 4*rax + 16], xmm2
	vmovss dword ptr [rbx + 4*rax + 32], xmm0
	inc rax
	jmp .L1831ec
.L18322c:
	and dword ptr [rbx + 44], 0
	and dword ptr [rbx + 28], 0
	and dword ptr [rbx + 12], 0
	add rsp, 72
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size build_camera_axes, . - build_camera_axes
.endif

// Spline interpolates position and tangent between keyframes.
.ifndef FROM_C_interpolate_camera_keyframes
	.section .text.interpolate_camera_keyframes,"ax",@progbits
	.globl interpolate_camera_keyframes
	.type interpolate_camera_keyframes,@function
interpolate_camera_keyframes:
	vdivss xmm2, xmm0, dword ptr [rip + int_240778]
	vxorps xmm1, xmm1, xmm1
	xor eax, eax
	vucomiss xmm1, xmm2
	jae .L183265
	vcvttss2si eax, xmm2
	add edi, -4
	cmp edi, eax
	cmovge edi, eax
	mov eax, edi
.L183265:
	vucomiss xmm1, xmm0
	jae .L18327f
	vcvtsi2ss xmm0, xmm15, eax
	vmovss xmm1, dword ptr [rip + int_23fd10]
	vsubss xmm0, xmm2, xmm0
	vminss xmm1, xmm1, xmm0
.L18327f:
.if GAME_VERSION == 1002
	.byte 0xc5,0xfb,0x12,0x1d,0x79,0xf7,0x0b,0x00
.else
	.byte 0xc5,0xfb,0x12,0x1d,0xe3,0xf7,0x0b,0x00
.endif
	vmulss xmm8, xmm1, dword ptr [rip + int_23ffcc]
	vbroadcastss xmm2, xmm1
	vmovss xmm4, dword ptr [rip + int_23fd10]
	cdqe
	lea rdi, [rip + sky_flight_stage]
	imul rax, rax, 20
	lea rax, [rax + rdi + 60]
	xor edi, edi
	vmulps xmm6, xmm2, xmm3
	vsubss xmm0, xmm4, xmm1
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x69,0xa8,0x1d,0x3f,0xe5,0x0b,0x00
.else
	.byte 0xc4,0xe2,0x69,0xa8,0x1d,0xa9,0xe5,0x0b,0x00
.endif
	vmulss xmm8, xmm8, xmm1
	vmovshdup xmm9, xmm6
	vmulss xmm7, xmm1, xmm6
	vmulss xmm5, xmm0, xmm0
	vmovss dword ptr [rsp - 56], xmm0
	vmulss xmm9, xmm9, xmm1
	vfmsub231ss xmm8, xmm7, xmm1
	vaddss xmm8, xmm8, dword ptr [rip + int_24033c]
	vmulss xmm5, xmm0, xmm5
	vfmadd213ss xmm9, xmm1, xmm7
.if GAME_VERSION == 1002
	.byte 0xc4,0x62,0x71,0xb9,0x0d,0xe2,0xd4,0x0b,0x00
.else
	.byte 0xc4,0x62,0x71,0xb9,0x0d,0x64,0xd5,0x0b,0x00
.endif
	vmulss xmm7, xmm1, xmm1
	vmulss xmm10, xmm1, xmm7
	vmovlps qword ptr [rsp - 52], xmm3
	vmovss dword ptr [rsp - 44], xmm1
	vmovss xmm1, dword ptr [rip + int_240570]
	vinsertps xmm5, xmm5, xmm8, 16
	vaddss xmm4, xmm9, xmm4
	vinsertps xmm4, xmm5, xmm4, 32
	vbroadcastss xmm5, dword ptr [rip + int_23ffcc]
	vinsertps xmm4, xmm4, xmm10, 48
	vdivps xmm4, xmm4, xmm5
	vmulps xmm5, xmm2, xmmword ptr [rip + camera_block_2414f0]
	vmovaps xmmword ptr [rsp - 24], xmm4
	vbroadcastss xmm4, dword ptr [rip + int_2402b4]
	vfmadd231ps xmm5, xmm2, xmm6
	vaddps xmm5, xmm5, xmmword ptr [rip + camera_block_241c60]
	vbroadcastss xmm6, dword ptr [rip + int_240138]
	vxorps xmm4, xmm0, xmm4
	vmulss xmm4, xmm0, xmm4
	vmovss xmm0, dword ptr [rip + int_240778]
	vmovlhps xmm4, xmm4, xmm5
	vshufps xmm4, xmm4, xmm5, 216
	vinsertps xmm4, xmm4, xmm7, 48
	vmulps xmm4, xmm4, xmm6
	vmovaps xmmword ptr [rsp - 40], xmm4
.L18338f:
	cmp rdi, 5
	je .L1833f6
	vxorps xmm3, xmm3, xmm3
	mov r8, rax
	xor r9d, r9d
	vxorps xmm4, xmm4, xmm4
	vxorps xmm2, xmm2, xmm2
.L1833a7:
	cmp r9, 4
	je .L1833d0
	vmovss xmm5, dword ptr [r8]
	add r8, 20
	vfmadd231ss xmm3, xmm5, dword ptr [rsp + 4*r9 - 24]
	vfmadd231ss xmm4, xmm5, dword ptr [rsp + 4*r9 - 40]
	vfmadd231ss xmm2, xmm5, dword ptr [rsp + 4*r9 - 56]
	inc r9
	jmp .L1833a7
.L1833d0:
	vmovss dword ptr [rsi + 4*rdi], xmm3
	cmp rdi, 3
	jae .L1833ed
	vdivss xmm3, xmm4, xmm0
	vdivss xmm2, xmm2, xmm1
	vmovss dword ptr [rdx + 4*rdi], xmm3
	vmovss dword ptr [rcx + 4*rdi], xmm2
.L1833ed:
	inc rdi
	add rax, 4
	jmp .L18338f
.L1833f6:
	ret
	.size interpolate_camera_keyframes, . - interpolate_camera_keyframes
.endif

// Averages the path direction around a time.
.ifndef FROM_C_get_smoothed_path_direction
	.section .text.get_smoothed_path_direction,"ax",@progbits
	.globl get_smoothed_path_direction
	.type get_smoothed_path_direction,@function
get_smoothed_path_direction:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 184
	mov rbx, rsi
	vmovss dword ptr [rbp - 44], xmm1
	vmovss dword ptr [rbp - 80], xmm0
	mov r14d, edi
	call get_flight_stage_weight
	vmovss dword ptr [rbp - 56], xmm0
	vmovss xmm0, dword ptr [rbp - 80]
	call fast_sine
	vbroadcastss xmm1, dword ptr [rip + int_2402b4]
	vxorps xmm0, xmm0, xmm1
	vmovaps xmmword ptr [rbp - 112], xmm0
	vmovss xmm0, dword ptr [rbp - 80]
	vaddss xmm0, xmm0, dword ptr [rip + int_240148]
	call fast_sine
	vmovaps xmmword ptr [rbp - 96], xmm0
	vmovss xmm0, dword ptr [rbp - 44]
	lea r13, [rbp - 224]
	lea rcx, [rbp - 204]
	lea rdx, [rbp - 124]
	mov edi, r14d
	mov rsi, r13
	mov r12, rcx
	call interpolate_camera_keyframes
	vxorps xmm0, xmm0, xmm0
	vmaxss xmm1, xmm0, dword ptr [rbp - 44]
	and dword ptr [rbx + 8], 0
	and qword ptr [rbx], 0
	vxorps xmm2, xmm2, xmm2
	vmovss dword ptr [rbp - 52], xmm1
	vmovsd xmm1, qword ptr [r13]
	vmovaps xmmword ptr [rbp - 176], xmm1
	vmovss xmm1, dword ptr [r13 + 8]
	vmovss dword ptr [rbp - 48], xmm1
	vmovaps xmm1, xmmword ptr [rbp - 112]
	vinsertps xmm1, xmm1, dword ptr [rbp - 96], 28
	vmovaps xmmword ptr [rbp - 160], xmm1
	push 1
	pop r15
	lea r13, [rbp - 144]
.L1834cf:
	cmp r15d, 5
	je .L18358b
	vmovss xmm1, dword ptr [rip + int_2403d4]
	vmovss dword ptr [rbp - 44], xmm0
	vcvtsi2ss xmm0, xmm15, r15d
	vmovaps xmmword ptr [rbp - 80], xmm2
	vmovss xmm2, dword ptr [rbp - 56]
	mov edi, r14d
	mov rsi, r13
	lea rdx, [rbp - 124]
	mov rcx, r12
	vfmadd213ss xmm0, xmm1, dword ptr [rbp - 52]
	vsubss xmm1, xmm0, xmm2
	vmulss xmm1, xmm1, dword ptr [rip + int_24033c]
	vcmpltss xmm2, xmm2, xmm0
	vandps xmm1, xmm2, xmm1
	vmovaps xmmword ptr [rbp - 192], xmm1
	call interpolate_camera_keyframes
	vmovsd xmm0, qword ptr [rbp - 144]
	vbroadcastss xmm1, dword ptr [rbp - 192]
	vmovaps xmm2, xmmword ptr [rbp - 80]
	inc r15d
	vsubps xmm0, xmm0, xmmword ptr [rbp - 176]
	vfmadd132ps xmm1, xmm0, xmmword ptr [rbp - 160]
	vaddps xmm2, xmm2, xmm1
	vmovss xmm1, dword ptr [rbp - 44]
	vmovlps qword ptr [rbx], xmm2
	vmovss xmm0, dword ptr [rbp - 136]
	vsubss xmm0, xmm0, dword ptr [rbp - 48]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x79,0xb9,0x0d,0x65,0xca,0x0b,0x00
.else
	.byte 0xc4,0xe2,0x79,0xb9,0x0d,0xeb,0xca,0x0b,0x00
.endif
	vmovss dword ptr [rbp - 44], xmm1
	vmovss xmm0, dword ptr [rbp - 44]
	vmovss dword ptr [rbx + 8], xmm0
	jmp .L1834cf
.L18358b:
	mov rdi, rbx
	call normalize_path_vector
	vmovss xmm1, dword ptr [rip + int_2403c8]
	vucomiss xmm1, xmm0
	jbe .L1835b8
	vmovaps xmm0, xmmword ptr [rbp - 112]
	vmovss dword ptr [rbx], xmm0
	vmovaps xmm0, xmmword ptr [rbp - 96]
	vmovss dword ptr [rbx + 4], xmm0
	and dword ptr [rbx + 8], 0
.L1835b8:
	add rsp, 184
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size get_smoothed_path_direction, . - get_smoothed_path_direction
.endif

// Adjusts field of view for zoom and rotates the camera axes.
.ifndef FROM_C_apply_camera_zoom_and_tilt
	.section .text.apply_camera_zoom_and_tilt,"ax",@progbits
	.globl apply_camera_zoom_and_tilt
	.type apply_camera_zoom_and_tilt,@function
apply_camera_zoom_and_tilt:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 16
	vucomiss xmm0, dword ptr [rip + int_23fd10]
	vmovss dword ptr [rbp - 40], xmm1
	vmovaps xmm1, xmm0
	vmovss xmm0, dword ptr [rdi + 80]
	mov rbx, rsi
	mov r14, rdi
	jne .L183ed5
	jnp .L183f32
.L183ed5:
	vmulss xmm2, xmm0, dword ptr [rip + int_240aac]
	vmovaps xmm0, xmm2
	call sine_radians
	vmovaps xmm3, xmm0
	vmovaps xmm0, xmm2
	call cosine_radians
	vmulss xmm1, xmm1, xmm0
	vmovaps xmm0, xmm3
	call arctangent_of_pair
	vmulss xmm0, xmm0, dword ptr [rip + camera_int_2403a8]
	vmovss xmm1, dword ptr [rip + int_23fd30]
	vbroadcastss xmm2, dword ptr [rip + int_2401d4]
	vminss xmm1, xmm1, xmm0
	vcmpltss xmm0, xmm0, dword ptr [rip + int_2401d4]
	vblendvps xmm0, xmm1, xmm2, xmm0
	vmovss dword ptr [r14 + 80], xmm0
.L183f32:
	vdivss xmm0, xmm0, dword ptr [rip + int_2400c4]
	lea r15, [r14 + 16]
	mov rdi, r14
	mov rsi, r15
	vminss xmm0, xmm0, dword ptr [rip + int_240680]
	vsqrtss xmm1, xmm0, xmm0
	vmulss xmm0, xmm0, xmm1
	vsqrtss xmm0, xmm0, xmm0
	vmovss dword ptr [rbp - 36], xmm0
	vmulss xmm0, xmm0, dword ptr [rbx]
	call rotate_axis_pair
	vmovss xmm0, dword ptr [rbp - 36]
	lea r12, [r14 + 32]
	mov rdi, r15
	vmulss xmm0, xmm0, dword ptr [rbx + 4]
	mov rsi, r12
	call rotate_axis_pair
	vmovss xmm0, dword ptr [rbp - 40]
	vmovss xmm1, dword ptr [rbp - 36]
	mov rdi, r14
	mov rsi, r12
	vfmadd231ss xmm0, xmm1, dword ptr [rbx + 8]
	add rsp, 16
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	.byte 0xe9,0x12,0x00,0x00,0x00
	.size apply_camera_zoom_and_tilt, . - apply_camera_zoom_and_tilt
.endif

// Rotates two axis vectors by an angle.
.ifndef FROM_C_rotate_axis_pair
	.section .text.rotate_axis_pair,"ax",@progbits
	.globl rotate_axis_pair
	.type rotate_axis_pair,@function
rotate_axis_pair:
	vxorps xmm1, xmm1, xmm1
	vucomiss xmm0, xmm1
	jne .L183fc4
	jnp .L184024
.L183fc4:
	push rbp
	mov rbp, rsp
	vmulss xmm2, xmm0, dword ptr [rip + int_240a68]
	vmovaps xmm0, xmm2
	call cosine_radians
	vmovaps xmm1, xmm0
	vmovaps xmm0, xmm2
	call sine_radians
	vbroadcastss xmm2, dword ptr [rip + int_2402b4]
	xor eax, eax
	vxorps xmm2, xmm0, xmm2
	pop rbp
.L183ff6:
	cmp rax, 3
	je .L184024
	vmulss xmm4, xmm0, dword ptr [rsi + 4*rax]
	vmovss xmm3, dword ptr [rdi + 4*rax]
	vfmadd231ss xmm4, xmm3, xmm1
	vmulss xmm3, xmm3, xmm2
	vmovss dword ptr [rdi + 4*rax], xmm4
	vfmadd231ss xmm3, xmm1, dword ptr [rsi + 4*rax]
	vmovss dword ptr [rsi + 4*rax], xmm3
	inc rax
	jmp .L183ff6
.L184024:
	ret
	.size rotate_axis_pair, . - rotate_axis_pair
.endif

// Unsure: checks the current mode code is 140 or 168.
.ifndef FROM_C_is_view_mode_140_or_168
	.section .text.is_view_mode_140_or_168,"ax",@progbits
	.globl is_view_mode_140_or_168
	.type is_view_mode_140_or_168,@function
is_view_mode_140_or_168:
	cmp dword ptr [rip + is_menu_open], 0
	je .L18403f
	mov eax, dword ptr [rip + menu_page_number]
	cmp eax, 140
	jne .L184042
	push 1
	pop rax
	ret
.L18403f:
	xor eax, eax
	ret
.L184042:
	mov ecx, dword ptr [rip + menu_page_number]
	xor eax, eax
	cmp ecx, 168
	sete al
	ret
	.size is_view_mode_140_or_168, . - is_view_mode_140_or_168
.endif

// Unsure: raycasts with points scaled around an origin and maps the hit back.
.ifndef FROM_C_raycast_in_scaled_space
	.section .text.raycast_in_scaled_space,"ax",@progbits
	.globl raycast_in_scaled_space
	.type raycast_in_scaled_space,@function
raycast_in_scaled_space:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 32
	vmovss xmm0, dword ptr [rip + camera_world_scale]
	mov rbx, rdx
	xor eax, eax
	lea r12, [rip + camera_subject_position]
.L18530d:
	cmp rax, 12
	je .L18533b
	vmovss xmm1, dword ptr [rax + r12]
	vmovss xmm2, dword ptr [rdi + rax]
	vfmadd132ss xmm2, xmm1, xmm0
	vmovss dword ptr [rbp + rax - 56], xmm2
	vfmadd231ss xmm1, xmm0, dword ptr [rsi + rax]
	vmovss dword ptr [rbp + rax - 44], xmm1
	add rax, 4
	jmp .L18530d
.L18533b:
	xor r15d, r15d
	lea rdi, [rbp - 56]
	lea rsi, [rbp - 44]
	push 1
	pop r14
	mov edx, r14d
	xor ecx, ecx
	mov r8, rbx
	xor r9d, r9d
	call cast_ray
	test eax, eax
	je .L18538b
	vmovss xmm0, dword ptr [rip + camera_world_scale]
	xor eax, eax
.L185368:
	cmp rax, 12
	je .L185388
	vmovss xmm1, dword ptr [rbx + rax]
	vsubss xmm1, xmm1, dword ptr [rax + r12]
	vdivss xmm1, xmm1, xmm0
	vmovss dword ptr [rbx + rax], xmm1
	add rax, 4
	jmp .L185368
.L185388:
	mov r15d, r14d
.L18538b:
	mov eax, r15d
	add rsp, 32
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size raycast_in_scaled_space, . - raycast_in_scaled_space
.endif

// Restores the camera options to their defaults.
.ifndef FROM_C_reset_camera_settings
	.section .text.reset_camera_settings,"ax",@progbits
	.globl reset_camera_settings
	.type reset_camera_settings,@function
reset_camera_settings:
	xor eax, eax
	mov dword ptr [rip + int_2f46e4], eax
	mov dword ptr [rip + camera_percent_setting], eax
	mov dword ptr [rip + camera_offset_setting], eax
	mov dword ptr [rip + int_2f46ec], eax
	mov dword ptr [rip + int_2f46f0], eax
	mov dword ptr [rip + scripted_camera_step], eax
	mov dword ptr [rip + camera_step_setting], 10
	mov dword ptr [rip + camera_int_2cb4d4], 1
	inc dword ptr [rip + game_native_call_count]
	ret
	.size reset_camera_settings, . - reset_camera_settings
.endif

// Manages the menu's script cameras and gives the view back when needed.
.ifndef FROM_C_update_scripted_cameras
	.section .text.update_scripted_cameras,"ax",@progbits
	.globl update_scripted_cameras
	.type update_scripted_cameras,@function
update_scripted_cameras:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 48
	mov ecx, dword ptr [rip + menu_page_number]
	cmp dword ptr [rip + is_menu_open], 0
	mov al, 1
	je .L18d280
	cmp dword ptr [rip + is_model_changer_camera_on], 0
	je .L18d280
	cmp dword ptr [rip + game_blocking_state_flags], 0
	jne .L18d280
	cmp dword ptr [rip + integrity_block_frame], 0
	jne .L18d280
	test dword ptr [rip + player_state_flags], 16
	jne .L18d280
	xor edx, edx
	cmp ecx, 120
	je .L18d2aa
	cmp ecx, 158
	je .L18d2aa
	cmp dword ptr [rip + dress_target_mode], 0
	je .L18d8d3
.L18d280:
	test al, al
	je .L18d2a8
	test byte ptr [rip + camera_byte_2f52ec], 1
	mov edx, eax
	je .L18d2aa
	mov byte ptr [rip + camera_byte_2f52ec], 0
	mov dword ptr [rip + camera_second_view_state], 0
.L18d2a0:
	inc dword ptr [rip + game_native_call_count]
	jmp .L18d2ed
.L18d2a8:
	mov edx, eax
.L18d2aa:
	test dl, dl
	jne .L18d2ed
	test byte ptr [rip + camera_byte_2f52ec], 1
	jne .L18d2ed
	cmp dword ptr [rip + camera_second_view_state], 0
	jne .L18d2ed
	cmp dword ptr [rip + is_spooner_camera_active], 0
	jne .L18d2ed
	cmp dword ptr [rip + camera_third_view_state], 0
	jne .L18d2ed
	mov eax, dword ptr [rip + camera_view_mode]
	or eax, dword ptr [rip + camera_first_view_state]
	jne .L18d2ed
	cmp dword ptr [rip + is_map_switch_streaming], 0
	je .L18d923
.L18d2ed:
	xor eax, eax
	cmp dword ptr [rip + is_spooner_camera_active], 0
	setne al
	xor ecx, ecx
	cmp dword ptr [rip + camera_third_view_state], 0
	setne cl
	lea eax, [rax + 2*rcx]
	xor ecx, ecx
	cmp dword ptr [rip + camera_second_view_state], 0
	setne cl
	xor edx, edx
	cmp dword ptr [rip + camera_first_view_state], 0
	lea eax, [rax + 4*rcx]
	setne dl
	lea ecx, [rax + 8*rdx]
	xor eax, eax
	cmp dword ptr [rip + is_custom_camera_view_active], 0
	setne al
	xor edx, edx
	shl eax, 4
	or eax, ecx
	mov ecx, dword ptr [rip + camera_int_2d7fbc]
	andn ecx, ecx, eax
.L18d344:
	cmp edx, 5
	je .L18d358
	bt ecx, edx
	jae .L18d354
	mov dword ptr [rip + scripted_camera_index], edx
.L18d354:
	inc edx
	jmp .L18d344
.L18d358:
	blsr ecx, eax
	push 1
	pop rbx
	je .L18d3a9
	mov edx, dword ptr [rip + scripted_camera_index]
	tzcnt ecx, eax
	lea rsi, [rip + camera_pointer_2253f0]
	bt eax, edx
	cmovb ecx, edx
	xor edx, edx
	lea rax, [8*rcx]
.L18d383:
	cmp rdx, 40
	je .L18d39e
	cmp rax, rdx
	je .L18d398
	mov rdi, qword ptr [rdx + rsi]
	mov dword ptr [rdi], 0
.L18d398:
	add rdx, 8
	jmp .L18d383
.L18d39e:
	inc dword ptr [rip + game_native_call_count]
	shlx eax, ebx, ecx
.L18d3a9:
	mov dword ptr [rip + camera_int_2d7fbc], eax
	cmp dword ptr [rip + is_spooner_camera_active], 0
	je .L18d3e6
	cmp dword ptr [rip + is_map_switch_streaming], 0
	je .L18d3e6
	cmp dword ptr [rip + camera_view_mode], 1
	lea rax, [rip + is_spooner_camera_active]
	lea rcx, [rip + is_map_switch_streaming]
	cmove rcx, rax
	mov dword ptr [rcx], 0
	inc dword ptr [rip + game_native_call_count]
.L18d3e6:
	cmp dword ptr [rip + is_custom_camera_view_active], 0
	je .L18d421
	cmp dword ptr [rip + is_map_switch_streaming], 0
	mov eax, dword ptr [rip + camera_view_mode]
	je .L18d427
	cmp eax, 5
	lea rcx, [rip + is_custom_camera_view_active]
	lea rdx, [rip + is_map_switch_streaming]
	cmove rdx, rcx
	mov dword ptr [rdx], 0
	inc dword ptr [rip + game_native_call_count]
	jmp .L18d427
.L18d421:
	mov eax, dword ptr [rip + camera_view_mode]
.L18d427:
	cmp eax, 5
	jne .L18d445
	cmp dword ptr [rip + teleport_state], 0
	je .L18d445
	mov dword ptr [rip + is_custom_camera_view_active], 0
	inc dword ptr [rip + game_native_call_count]
.L18d445:
	mov ecx, dword ptr [rip + is_custom_camera_view_active]
	cmp eax, 5
	jne .L18d454
	test ecx, ecx
	jne .L18d463
.L18d454:
	mov ecx, dword ptr [rip + is_spooner_camera_active]
	cmp eax, 1
	jne .L18d473
	test ecx, ecx
	je .L18d473
.L18d463:
	test dword ptr [rip + game_blocking_state_flags], 112
	je .L18d63b
.L18d473:
	cmp dword ptr [rip + is_spooner_camera_active], 0
	jne .L18d4a4
	cmp dword ptr [rip + camera_third_view_state], 0
	jne .L18d4a4
	cmp dword ptr [rip + camera_second_view_state], 0
	jne .L18d4a4
	cmp dword ptr [rip + camera_first_view_state], 0
	jne .L18d4a4
	cmp dword ptr [rip + is_custom_camera_view_active], 0
	je .L18d53b
.L18d4a4:
	test dword ptr [rip + game_blocking_state_flags], 112
	je .L18d5d2
.L18d4b4:
	xor eax, eax
	lea rdi, [rip + aTheGameTookThe]
	mov dword ptr [rip + is_custom_camera_view_active], eax
	mov dword ptr [rip + camera_first_view_state], eax
	mov dword ptr [rip + camera_second_view_state], eax
	mov dword ptr [rip + camera_third_view_state], eax
	mov dword ptr [rip + is_spooner_camera_active], eax
	inc dword ptr [rip + game_native_call_count]
	call translate_text
	mov rdi, rax
	call show_refusal_message
	mov r14d, dword ptr [rip + camera_view_mode]
	mov r15d, dword ptr [rip + game_blocking_state_flags]
	movsxd rsi, dword ptr [rip + camera_working_data]
	mov edi, NATIVE_DOES_CAM_EXIST
	call call_native_one_argument
	movsxd rsi, dword ptr [rip + camera_working_data]
	mov edi, NATIVE_IS_CAM_RENDERING
	mov r12d, eax
	call call_native_one_argument
	mov r8d, eax
	lea rdi, [rip + aCamModeDGuardX]
	mov esi, r14d
	mov rdx, r15
	mov ecx, r12d
	xor eax, eax
	call write_log_line
.L18d53b:
	cmp dword ptr [rip + camera_second_view_state], 0
	je .L18d5b1
	lea rdi, [rbp - 48]
	lea rsi, [rbp - 60]
	call get_player_position
	test eax, eax
	je .L18d5b1
	lea r14, [rbp - 48]
	lea r15, [rbp - 80]
	mov rdi, r14
	mov rsi, r15
	call get_vehicle_or_self_entity
	mov rax, qword ptr [r15]
	cmp rax, qword ptr [r14]
	jne .L18d57a
	mov rax, qword ptr [rbp - 72]
	cmp rax, qword ptr [rbp - 40]
	je .L18d5b1
.L18d57a:
	mov dword ptr [rip + camera_second_view_state], 0
	lea r14, [rip + aWardrobeCamOnF]
	inc dword ptr [rip + game_native_call_count]
	mov rdi, r14
	call translate_text
	mov rdi, rax
	call show_refusal_message
	mov rdi, r14
	call translate_text
	mov rdi, rax
	call set_game_text_translated
.L18d5b1:
	cmp dword ptr [rip + is_spooner_camera_active], 0
	jne .L18d72d
	cmp dword ptr [rip + camera_third_view_state], 0
	je .L18d710
	push 2
	jmp .L18d72c
.L18d5d2:
	cmp dword ptr [rip + camera_view_mode], 0
	je .L18d53b
	movsxd rsi, dword ptr [rip + camera_working_data]
	mov edi, NATIVE_DOES_CAM_EXIST
	call call_native_one_argument
	test eax, eax
	je .L18d4b4
	cmp dword ptr [rip + camera_view_mode], 0
	je .L18d53b
	mov eax, dword ptr [rip + camera_view_setup_step]
	lea ecx, [rax + 1]
	mov dword ptr [rip + camera_view_setup_step], ecx
	cmp eax, 10
	jl .L18d53b
	movsxd rsi, dword ptr [rip + camera_working_data]
	mov edi, NATIVE_IS_CAM_RENDERING
	call call_native_one_argument
	test eax, eax
	je .L18d4b4
	jmp .L18d53b
.L18d63b:
	lea rdi, [rip + camera_subject_handle]
	call get_entity_from_handle
	test rax, rax
	je .L18d473
	call is_model_loaded
	test eax, eax
	je .L18d473
	movsxd rsi, dword ptr [rip + camera_working_data]
	mov edi, NATIVE_DOES_CAM_EXIST
	call call_native_one_argument
	test eax, eax
	jne .L18d473
	call create_first_person_camera
	test eax, eax
	je .L18d473
	mov r14d, dword ptr [rip + camera_subject_saved_physics]
	call get_zero_value
	mov edx, eax
	lea rdi, [rip + aCamItsScriptEn]
	mov rsi, r14
	xor eax, eax
	call write_log_line
	cmp dword ptr [rip + is_camera_holding_subject], 0
	je .L18d6e2
	lea rdi, [rip + camera_subject_handle]
	call get_entity_from_handle
	mov rdi, rax
	call is_ped_or_vehicle
	test eax, eax
	je .L18d6e2
	call release_camera_subject
	lea rdi, [rip + camera_subject_handle]
	push 1
	pop rsi
	call set_entity_frozen
	call get_zero_value
	mov dword ptr [rip + camera_subject_saved_physics], eax
.L18d6e2:
	vmovss xmm0, dword ptr [rip + free_camera_position_xy]
	vmovss xmm1, dword ptr [rip + data_2d7fe4]
	vmovss xmm2, dword ptr [rip + free_camera_position_z]
	mov edi, NATIVE_SET_CAM_COORD
	xor esi, esi
	call set_camera_vector
	call activate_custom_camera
	jmp .L18d473
.L18d710:
	cmp dword ptr [rip + camera_second_view_state], 0
	je .L18d71d
	push 3
	jmp .L18d72c
.L18d71d:
	cmp dword ptr [rip + camera_first_view_state], 0
	je .L18d8af
	push 4
.L18d72c:
	pop rbx
.L18d72d:
	xor edi, edi
	call release_expired_scene_handle
	mov eax, ebx
	cmp dword ptr [rip + camera_view_mode], ebx
	je .L18d749
	call finish_pending_load_scene
	mov eax, dword ptr [rip + camera_view_mode]
.L18d749:
	test ebx, ebx
	sete cl
	test eax, eax
	setne dl
	or dl, cl
	push 42
	pop r14
	jne .L18d78a
	call is_model_loaded
	test eax, eax
	je .L18d784
	cmp ebx, 5
	ja .L18d77d
	bt r14d, ebx
	jae .L18d77d
	mov eax, dword ptr [rip + teleport_state]
	or eax, dword ptr [rip + is_dive_move_active]
	jne .L18d784
.L18d77d:
	mov edi, ebx
	call start_camera_view
.L18d784:
	mov eax, dword ptr [rip + camera_view_mode]
.L18d78a:
	cmp eax, 1
	jne .L18d79a
	call update_camera_controls
	mov eax, dword ptr [rip + camera_view_mode]
.L18d79a:
	cmp eax, 2
	jne .L18d7aa
	call update_orbit_camera
	mov eax, dword ptr [rip + camera_view_mode]
.L18d7aa:
	cmp eax, 4
	jne .L18d7ba
	call update_camera_zoom_position
	mov eax, dword ptr [rip + camera_view_mode]
.L18d7ba:
	cmp eax, 3
	jne .L18d7ca
	call update_first_person_camera
	mov eax, dword ptr [rip + camera_view_mode]
.L18d7ca:
	cmp dword ptr [rip + is_camera_holding_subject], 0
	je .L18d890
	cmp eax, 5
	ja .L18d7e6
	bt r14d, eax
	jb .L18d890
.L18d7e6:
	call release_camera_subject
	lea rdi, [rbp - 48]
	lea rsi, [rbp - 60]
	call get_player_position
	test eax, eax
	je .L18d830
	vmovss xmm1, dword ptr [rbp - 56]
	vmovss xmm0, dword ptr [rbp - 60]
	vmovss xmm2, dword ptr [rip + int_24076c]
	vsubss xmm1, xmm1, dword ptr [rip + data_2d7ff0]
	vsubss xmm0, xmm0, dword ptr [rip + camera_rotation_pitch_roll]
	vmulss xmm1, xmm1, xmm1
	vfmadd231ss xmm1, xmm0, xmm0
	vucomiss xmm2, xmm1
	setbe al
	jmp .L18d832
.L18d830:
	mov al, 1
.L18d832:
	cmp dword ptr [rip + is_camera_focus_moved], 0
	je .L18d883
	cmp dword ptr [rip + teleport_state], 0
	setne cl
	or al, cl
	jne .L18d883
	cmp dword ptr [rip + is_map_switch_streaming], 0
	jne .L18d883
	test dword ptr [rip + game_blocking_state_flags], 112
	jne .L18d883
	vmovss xmm0, dword ptr [rip + camera_rotation_pitch_roll]
	vmovss xmm1, dword ptr [rip + data_2d7ff0]
	vmovss xmm2, dword ptr [rip + camera_rotation_yaw]
	vmovss xmm3, dword ptr [rip + int_2408bc]
	call teleport_player_to_coords
.L18d883:
	and dword ptr [rip + is_camera_holding_subject], 0
	mov eax, dword ptr [rip + camera_view_mode]
.L18d890:
	add rsp, 48
	cmp eax, 2
	jne .L18d8a6
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	jmp draw_camera_guide_line
.L18d8a6:
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
.L18d8af:
	cmp dword ptr [rip + is_custom_camera_view_active], 0
	je .L18d8cc
	xor eax, eax
	cmp byte ptr [rip + byte_2f490c], 0
	setne al
	lea ebx, [rax + 4*rax]
	jmp .L18d72d
.L18d8cc:
	xor ebx, ebx
	jmp .L18d72d
.L18d8d3:
	cmp ecx, 23
	je .L18d97b
	cmp ecx, 255
	je .L18d97b
	cmp ecx, 31
	je .L18d97b
	cmp ecx, 68
	je .L18d97b
	cmp ecx, 25
	jne .L18d280
	mov ecx, dword ptr [rip + open_submenu_kind]
	mov esi, 387
	cmp ecx, 9
	shrx ecx, esi, ecx
	setb dl
	test dl, cl
	je .L18d280
	jmp .L18d9a2
.L18d923:
	lea rdi, [rbp - 48]
	lea rsi, [rbp - 60]
	call get_player_position
	test eax, eax
	je .L18d2ed
	lea rbx, [rbp - 48]
	lea r14, [rbp - 80]
	mov rdi, rbx
	mov rsi, r14
	call get_vehicle_or_self_entity
	mov rax, qword ptr [r14]
	cmp rax, qword ptr [rbx]
	jne .L18d2ed
	mov rax, qword ptr [rbp - 72]
	cmp rax, qword ptr [rbp - 40]
	jne .L18d2ed
	mov dword ptr [rip + camera_second_view_state], 1
	mov byte ptr [rip + camera_byte_2f52ec], 1
	jmp .L18d2a0
.L18d97b:
	mov ecx, dword ptr [rip + open_submenu_index]
	mov rax, qword ptr [rip + item_info_records]
	imul rcx, rcx, 20
	test byte ptr [rax + rcx + 19], 2
	jne .L18d9a2
	add rax, rcx
	cmp byte ptr [rax + 18], 1
	setne al
	jmp .L18d280
.L18d9a2:
	xor edx, edx
	jmp .L18d2aa
	.size update_scripted_cameras, . - update_scripted_cameras
.endif

// Releases one camera override slot if it is in use.
.ifndef FROM_C_release_camera_override_slot
	.section .text.release_camera_override_slot,"ax",@progbits
	.globl release_camera_override_slot
	.type release_camera_override_slot,@function
release_camera_override_slot:
	mov rax, qword ptr [rip + camera_frame_data]
	test rax, rax
	je .L19a037
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	movsxd rcx, edi
	vxorps xmm1, xmm1, xmm1
	imul rcx, rcx, 37264
	lea rbx, [rax + rcx + 429904]
	vmovss xmm0, dword ptr [rbx + 24]
	vucomiss xmm0, xmm1
	jbe .L19a031
	cmp qword ptr [rbx + 37256], 0
	jne .L19a031
	lea rdi, [rbx + 8]
	call try_lock_spinlock
	test eax, eax
	je .L19a031
	call get_time_microseconds
	mov qword ptr [rbx + 37256], rax
	mov dword ptr [rbx + 8], 0
.L19a031:
	add rsp, 8
	pop rbx
	pop rbp
.L19a037:
	ret
	.size release_camera_override_slot, . - release_camera_override_slot
.endif

// Writes a camera frame into a triple buffer read by the game.
.ifndef FROM_C_publish_camera_override
	.section .text.publish_camera_override,"ax",@progbits
	.globl publish_camera_override
	.type publish_camera_override,@function
publish_camera_override:
	mov rax, qword ptr [rip + camera_frame_data]
	mov rsi, rdi
	mov ecx, dword ptr [rax + 1664]
	mov dword ptr [rdi + 144], ecx
	cmp dword ptr [rdi + 148], 0
	je .L19e725
	lea edx, [rcx + 1]
	cmp edx, 1
	adc ecx, 1
	mov dword ptr [rsi + 144], ecx
	mov dword ptr [rax + 1664], ecx
.L19e725:
	mov edx, dword ptr [rip + camera_override_write_index]
	imul rcx, rdx, 152
	or edx, 4
	lea rdi, [rax + rcx + 1208]
	mov ecx, 152
	rep movsb byte ptr es:[rdi], byte ptr [rsi]
	xchg dword ptr [rip + int_2c99c4], edx
	and edx, 3
	mov dword ptr [rip + camera_override_write_index], edx
	ret
	.size publish_camera_override, . - publish_camera_override
.endif

// Copies a camera frame into one of the game's camera override slots.
.ifndef FROM_C_submit_camera_frame
	.section .text.submit_camera_frame,"ax",@progbits
	.globl submit_camera_frame
	.type submit_camera_frame,@function
submit_camera_frame:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov r13, qword ptr [rip + camera_frame_data]
	mov r12d, edi
	mov rdi, rsi
	mov qword ptr [rbp - 64], rdx
	mov r15, rsi
	call get_ped_skeleton
	mov ebx, dword ptr [r15 + 156]
	mov rdi, rax
	mov r14, rax
	call is_valid_pointer
	test eax, eax
	je .L1a789f
	movsxd rax, r12d
	imul rax, rax, 37264
	lea r15, [r13 + rax + 429904]
	lea rdi, [r15 + 8]
	mov qword ptr [rbp - 56], rdi
	call try_lock_spinlock
	test eax, eax
	je .L1a789f
	mov dword ptr [rbp - 44], r12d
	cmp dword ptr [r15 + 16], ebx
	jne .L1a7796
	mov rax, qword ptr [r15]
	test rax, rax
	je .L1a77c7
	cmp rax, r14
	je .L1a77c7
.L1a7796:
	lea rdi, [r15 + 208]
	mov ecx, 3120
	xor eax, eax
	mov qword ptr [r15], 0
	rep stosb byte ptr es:[rdi], al
	and qword ptr [r15 + 40], 0
	mov dword ptr [r15 + 16], ebx
	mov eax, dword ptr [GAME_EB99614]
	add eax, -9
	mov dword ptr [r15 + 37248], eax
.L1a77c7:
	mov rsi, qword ptr [rbp - 64]
	lea rdi, [r15 + 4240]
	mov ecx, 3392
	vxorps xmm0, xmm0, xmm0
	xor ebx, ebx
	rep movsb byte ptr es:[rdi], byte ptr [rsi]
	and word ptr [r15 + 6976], 0
	mov dword ptr [r15 + 4248], 1
	vmovaps xmmword ptr [r15 + 4304], xmm0
	vmovaps xmm0, xmmword ptr [rip + block_2414b0]
	vmovaps xmmword ptr [r15 + 4320], xmm0
	inc dword ptr [r15 + 4160]
	mov eax, dword ptr [GAME_EB99614]
	mov dword ptr [r15 + 12], eax
	mov eax, dword ptr [rbp - 44]
	mov dword ptr [r15 + 24], 1065353216
	and qword ptr [r15 + 37256], 0
	imul r12, rax, 37264
	add r12, -37264
.L1a7840:
	cmp rbx, 596224
	je .L1a78a7
	cmp r12, rbx
	je .L1a7896
	cmp qword ptr [r13 + rbx + 467168], r14
	jne .L1a7896
	lea rax, [r13 + 467176]
	lea rdi, [rax + rbx]
	call try_lock_spinlock
	test eax, eax
	je .L1a7896
	and dword ptr [r13 + rbx + 467192], 0
	and qword ptr [r13 + rbx + 504424], 0
	mov qword ptr [r13 + rbx + 467168], 0
	mov dword ptr [r13 + rbx + 467176], 0
.L1a7896:
	add rbx, 37264
	jmp .L1a7840
.L1a789f:
	inc dword ptr [rip + camera_int_2d0de0]
	jmp .L1a7920
.L1a78a7:
	mov eax, dword ptr [r13 + 1084128]
	cmp eax, dword ptr [GAME_EB99614]
	je .L1a78cd
	mov eax, dword ptr [GAME_EB99614]
	mov dword ptr [r13 + 1084128], eax
	and dword ptr [r13 + 1084132], 0
.L1a78cd:
	cmp qword ptr [r15], 0
	mov esi, dword ptr [rbp - 44]
	jne .L1a78fc
	mov eax, dword ptr [r13 + 1084132]
	test esi, esi
	setne cl
	cmp eax, 3
	setae dl
	test cl, dl
	jne .L1a78fc
	cmp esi, 1
	sbb eax, -1
	mov dword ptr [r13 + 1084132], eax
	mov qword ptr [r15], r14
.L1a78fc:
	mov rax, qword ptr [rbp - 56]
	mov dword ptr [rax], 0
	mov rax, qword ptr [rip + remote_pose_apply_callback]
	test rax, rax
	jne .L1a7920
	lea rax, [rip + apply_pose_for_remote_ped]
	mov qword ptr [rip + remote_pose_apply_callback], rax
.L1a7920:
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size submit_camera_frame, . - submit_camera_frame
.endif

// Interpolates the recorded camera and submits it, or releases the override.
.ifndef FROM_C_update_rewind_camera
	.section .text.update_rewind_camera,"ax",@progbits
	.globl update_rewind_camera
	.type update_rewind_camera,@function
update_rewind_camera:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 184
	mov qword ptr [rbp - 56], rdx
	cmp esi, 301
	ja .L1a7f9d
	mov r13d, edi
	cmp edi, 301
	ja .L1a7f9d
	mov rbx, qword ptr [rip + camera_frame_data]
	test rbx, rbx
	je .L1a7f9d
	mov rdi, qword ptr [rbp - 56]
	mov r15, rcx
	mov r12d, esi
	vmovss dword ptr [rbp - 44], xmm0
	call is_valid_pointer
	vmovss xmm1, dword ptr [rbp - 44]
	vmovss xmm0, dword ptr [rip + int_23fd10]
	vucomiss xmm0, xmm1
	jb .L1a7f9d
	vxorps xmm0, xmm0, xmm0
	vucomiss xmm1, xmm0
	jb .L1a7f9d
	test eax, eax
	je .L1a7f9d
	mov rax, qword ptr [rip + game_world_state]
	cmp byte ptr [rax + 10402], 0
	je .L1a7fb3
.L1a7f9d:
	add rsp, 184
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp release_rewind_camera
.L1a7fb3:
	mov rax, qword ptr [rbp - 56]
	vxorps xmm0, xmm0, xmm0
	mov ecx, r12d
	mov edx, dword ptr [rax + 156]
	mov esi, dword ptr [GAME_EB99614]
	vmovups ymmword ptr [rbp - 104], ymm0
	vmovups ymmword ptr [rbp - 124], ymm0
	vmovups ymmword ptr [rbp - 156], ymm0
	vmovups ymmword ptr [rbp - 188], ymm0
	mov eax, r13d
	mov qword ptr [rbp - 72], rbx
	mov eax, dword ptr [rbx + 4*rax]
	mov ecx, dword ptr [rbx + 4*rcx]
	mov dword ptr [rbp - 224], 2
	mov dword ptr [rbp - 220], edx
	mov dword ptr [rbp - 60], esi
	mov dword ptr [rbp - 216], esi
	mov dword ptr [rbp - 44], edx
	mov dword ptr [rbp - 212], eax
	mov dword ptr [rbp - 208], ecx
	mov dword ptr [rbp - 204], r13d
	mov dword ptr [rbp - 200], r12d
	vmovss dword ptr [rbp - 196], xmm1
	mov dword ptr [rbp - 192], edx
	test r15, r15
	je .L1a815c
	xor r13d, r13d
	xor r14d, r14d
.L1a8045:
	cmp r14, 3
	je .L1a815c
	imul rbx, r14, 24
	mov r12, qword ptr [r15 + rbx + 16]
	mov rdi, r12
	vzeroupper
	call is_valid_pointer
	cmp r12, qword ptr [rbp - 56]
	je .L1a8081
	test eax, eax
	je .L1a8081
	add rbx, r15
	cmp dword ptr [rbx], 301
	ja .L1a8081
	cmp dword ptr [rbx + 4], 301
	jbe .L1a808a
.L1a8081:
	inc r14
	add r13, 36
	jmp .L1a8045
.L1a808a:
	vmovss xmm0, dword ptr [rbx + 8]
	vxorps xmm1, xmm1, xmm1
	vucomiss xmm0, xmm1
	jb .L1a8081
	vmovss xmm1, dword ptr [rip + int_23fd10]
	vucomiss xmm1, xmm0
	jb .L1a8081
	mov r12d, dword ptr [r12 + 156]
	cmp r12d, dword ptr [rbp - 44]
	je .L1a8081
	mov edi, r12d
	and edi, 131071
	call get_ped_by_pool_index
	cmp rax, qword ptr [rbx + 16]
	jne .L1a8081
	xor eax, eax
.L1a80cb:
	cmp r13, rax
	je .L1a80ea
	cmp dword ptr [rbp + rax - 188], 0
	je .L1a80e4
	cmp dword ptr [rbp + rax - 156], r12d
	je .L1a8081
.L1a80e4:
	add rax, 36
	jmp .L1a80cb
.L1a80ea:
	movsxd rcx, dword ptr [rbx]
	mov rdi, qword ptr [rbp - 72]
	movsxd rsi, dword ptr [rbx + 4]
	vmovss xmm0, dword ptr [rbx + 8]
	imul rax, r14, 36
	mov r8d, dword ptr [rbp - 44]
	mov r9d, dword ptr [rbp - 60]
	mov edx, dword ptr [rdi + 4*rcx]
	mov edi, dword ptr [rdi + 4*rsi]
	mov dword ptr [rbp + rax - 188], 2
	mov dword ptr [rbp + rax - 184], r8d
	mov dword ptr [rbp + rax - 180], r9d
	mov dword ptr [rbp + rax - 176], edx
	mov dword ptr [rbp + rax - 172], edi
	mov dword ptr [rbp + rax - 168], ecx
	mov dword ptr [rbp + rax - 164], esi
	vmovss dword ptr [rbp + rax - 160], xmm0
	mov dword ptr [rbp + rax - 156], r12d
	inc dword ptr [rbp - 76]
	jmp .L1a8081
.L1a815c:
	mov rdi, qword ptr [rbp - 56]
	vzeroupper
	call get_ped_skeleton
	mov rdi, rax
	mov r15, rax
	call is_valid_pointer
	mov rbx, qword ptr [rbp - 72]
	test eax, eax
	je .L1a81c2
	lea rdi, [rbx + 1080560]
	mov rsi, r15
	call build_skeleton_bone_map
	test eax, eax
	je .L1a81c2
	mov rcx, qword ptr [rbx + 1080560]
	lea r15, [rbx + 1080736]
	lea rdx, [rbp - 224]
	mov rsi, rbx
	mov rdi, r15
	call blend_stored_pose_frames
	test eax, eax
	je .L1a81c2
	mov rsi, qword ptr [rbp - 56]
	xor edi, edi
	mov rdx, r15
	call submit_camera_frame
	jmp .L1a81c9
.L1a81c2:
	xor edi, edi
	call release_camera_override_slot
.L1a81c9:
	lea rdi, [rbp - 224]
	call publish_camera_override
	add rsp, 184
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size update_rewind_camera, . - update_rewind_camera
.endif
