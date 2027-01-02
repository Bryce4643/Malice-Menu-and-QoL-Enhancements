// The exact code of menu/drone.c, function by function. Assembled, it is byte for byte what the original has.
	.include "menu/names.inc"
	.intel_syntax noprefix

// Simulates the FPV drone's physics, controls, collisions and tricks.
.ifndef FROM_C_update_drone_flight
	.section .text.update_drone_flight,"ax",@progbits
	.globl update_drone_flight
	.type update_drone_flight,@function
update_drone_flight:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 872
	vmovss xmm0, dword ptr [GAME_EB9961C]
	mov r14, rdi
	vmovaps xmmword ptr [rbp - 160], xmm0
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [rbp - 880], ymm0
	vmovups ymmword ptr [rbp - 896], ymm0
	mov r15d, dword ptr [rip + int_2d8864]
	test r15d, r15d
	je .L17dd2b
	cmp qword ptr [rip + drone_physics_parameters], 0
	je .L17dd2b
	cmp qword ptr [rip + fpv_drone_data], 0
	je .L17dd2b
	cmp dword ptr [rip + is_menu_open], 0
	jne .L17dd2b
	cmp dword ptr [rip + is_game_input_blocked], 0
	je .L17e7b7
.L17dd2b:
	vxorps xmm0, xmm0, xmm0
	vmovaps xmmword ptr [rbp - 160], xmm0
.L17dd37:
	vzeroupper
	call is_in_first_person_view
	add dword ptr [rip + int_2d8888], eax
	vmovups xmm0, xmmword ptr [rip + drone_stick_inputs]
	vshufps xmm1, xmm0, xmm0, 147
	vmovaps xmmword ptr [rbp - 496], xmm1
	vxorps xmm1, xmm1, xmm1
	vmovaps xmmword ptr [rbp - 480], xmm1
	vmovups xmmword ptr [rbp - 468], xmm1
	mov eax, dword ptr [rip + is_drone_hud_alternate]
	mov dword ptr [rbp - 452], eax
	mov r13d, dword ptr [rip + drone_int_2cb4bc]
	mov dword ptr [rbp - 448], r13d
	and dword ptr [rbp - 444], 0
	cmp dword ptr [rip + drone_int_2f43b4], 0
	je .L17dda8
	vmovsd xmm1, qword ptr [rip + drone_long_2d8148]
	vmovsd qword ptr [rbp - 480], xmm1
.L17dda8:
	vmovaps xmm2, xmmword ptr [rbp - 160]
	vxorps xmm1, xmm1, xmm1
	xor ebx, ebx
	vucomiss xmm2, xmm1
	jbe .L17ddca
	xchg dword ptr [rip + drone_pending_buttons], ebx
	vmovss xmm0, dword ptr [rbp - 492]
.L17ddca:
	mov r12d, dword ptr [rip + is_drone_hud_alternate]
	call absolute_value_drone
	vucomiss xmm0, dword ptr [rip + int_2407e0]
	mov qword ptr [rbp - 776], r14
	mov qword ptr [rbp - 256], r15
	ja .L17de09
	vmovss xmm0, dword ptr [rbp - 488]
	call absolute_value_drone
	vucomiss xmm0, dword ptr [rip + int_2407e0]
	jbe .L17de9c
.L17de09:
	xor r15d, r15d
.L17de0c:
	bt ebx, 9
	jae .L17de55
	cmp r12d, 2
	jl .L17de55
	cmp byte ptr [rip + data_2d80d8], 0
	jne .L17de55
	vmovss xmm0, dword ptr [rip + int_240138]
	vucomiss xmm0, dword ptr [rip + data_2d8060]
	jbe .L17de50
	call reset_drone_attitude
	vmovss xmm0, dword ptr [rip + drone_position_z]
	vaddss xmm0, xmm0, dword ptr [rip + int_240234]
	vmovss dword ptr [rip + drone_position_z], xmm0
.L17de50:
	call arm_drone
.L17de55:
	bt ebx, 14
	jae .L17deef
	mov al, byte ptr [rip + data_2d80d8]
	cmp r12d, 2
	jl .L17de78
	test al, al
	je .L17de78
	cmp byte ptr [rip + data_2d80da], 0
	je .L17deef
.L17de78:
	and dword ptr [rip + int_2d8640], 0
	test al, al
	jne .L17dee8
	vmovss xmm0, dword ptr [rip + int_2403e8]
	vucomiss xmm0, dword ptr [rbp - 496]
	jbe .L17dee8
	call arm_drone
	jmp .L17deef
.L17de9c:
	vmovss xmm0, dword ptr [rbp - 484]
	cmp r12d, 2
	setge r14b
	call absolute_value_drone
	vucomiss xmm0, dword ptr [rip + int_2407e0]
	setbe r15b
	and r14b, r15b
	cmp r14b, 1
	jne .L17de0c
	vmovss xmm0, dword ptr [rbp - 496]
	call absolute_value_drone
	vucomiss xmm0, dword ptr [rip + int_2407e0]
	setbe r15b
	jmp .L17de0c
.L17dee8:
	mov byte ptr [rip + data_2d80d8], 0
.L17deef:
	bt ebx, 13
	jb .L17df4f
	cmp dword ptr [rip + is_drone_hud_alternate], 0
	je .L17df75
	vmovss xmm0, dword ptr [rip + int_240138]
	vucomiss xmm0, dword ptr [rip + data_2d8060]
	jbe .L17df75
	lea rdi, [rip + drone_velocity_xy]
	mov rsi, rdi
	call dot_product_18378e
	vmovss xmm1, dword ptr [rip + int_23fd10]
	vucomiss xmm1, xmm0
	jbe .L17df75
	vmovaps xmm0, xmmword ptr [rbp - 160]
	vaddss xmm0, xmm0, dword ptr [rip + drone_elapsed_time]
	vucomiss xmm0, dword ptr [rip + int_23ffdc]
	vmovss dword ptr [rip + drone_elapsed_time], xmm0
	jbe .L17df7c
.L17df4f:
	call reset_drone_attitude
	vmovss xmm0, dword ptr [rip + drone_position_z]
	vaddss xmm0, xmm0, dword ptr [rip + int_240234]
	vmovss dword ptr [rip + drone_position_z], xmm0
	and dword ptr [rip + drone_peak_impact_value], 0
	jmp .L17df7c
.L17df75:
	and dword ptr [rip + drone_elapsed_time], 0
.L17df7c:
	vmovsd xmm0, qword ptr [rip + camera_rotation_pitch_roll]
	vmovss xmm1, dword ptr [rip + drone_home_position_z]
	mov rax, qword ptr [rip + drone_physics_parameters]
	vmovsd qword ptr [rbp - 800], xmm0
	test rax, rax
	je .L17dfaa
	vmovss xmm2, dword ptr [rax + 180]
	jmp .L17dfae
.L17dfaa:
	vxorps xmm2, xmm2, xmm2
.L17dfae:
	mov r14d, dword ptr [rip + int_2d8640]
	bt ebx, 12
	vsubss xmm1, xmm1, xmm2
	mov dword ptr [rbp - 276], r12d
	setae al
	vmovss dword ptr [rbp - 792], xmm1
	test r14d, r14d
	setne cl
	or cl, al
	je .L17e00b
	bt ebx, 12
	jb .L17dffc
	mov ecx, dword ptr [rip + drone_data_2d865c]
	movzx eax, r15b
	or ecx, eax
	sete dl
	mov dword ptr [rip + drone_data_2d865c], ecx
	or al, dl
	jne .L17e13e
.L17dffc:
	and dword ptr [rip + int_2d8640], 0
	xor r14d, r14d
	jmp .L17e25a
.L17e00b:
	vmovsd xmm2, qword ptr [rip + drone_position_xy]
	lea rdi, [rbp - 384]
	vmovss dword ptr [rbp - 64], xmm1
	vsubps xmm0, xmm2, xmm0
	vmovlps qword ptr [rdi], xmm0
	and dword ptr [rdi + 8], 0
	call normalize_drone_vector
	vmovss xmm1, dword ptr [rip + int_240568]
	vmovss xmm5, dword ptr [rip + drone_position_z]
	vucomiss xmm1, dword ptr [rip + data_2d8060]
	jbe .L17e063
	vmovss dword ptr [rbp - 96], xmm0
	vmovss dword ptr [rbp - 80], xmm5
	call reset_drone_attitude
	vmovss xmm5, dword ptr [rbp - 80]
	vmovss xmm0, dword ptr [rbp - 96]
.L17e063:
	vmovss xmm3, dword ptr [rip + int_240138]
	vmovss xmm1, dword ptr [rip + int_24033c]
	vmovss xmm4, dword ptr [rbp - 64]
	xor eax, eax
	lea rcx, [rip + fpv_drone_data]
.L17e081:
	cmp rax, 2
	je .L17e0b9
	vucomiss xmm0, xmm3
	jbe .L17e098
	vmovss xmm2, dword ptr [rbp + 4*rax - 384]
	jmp .L17e0a1
.L17e098:
	mov edx, eax
	xor edx, 1
	vcvtsi2ss xmm2, xmm15, edx
.L17e0a1:
	vfmadd213ss xmm2, xmm1, dword ptr [rbp + 4*rax - 800]
	vmovss dword ptr [rcx + 4*rax + 1580], xmm2
	inc rax
	jmp .L17e081
.L17e0b9:
	vaddss xmm1, xmm0, dword ptr [rip + int_23fc0c]
	vmovss xmm2, dword ptr [rip + drone_int_240744]
	vbroadcastss xmm3, dword ptr [rip + int_23ff6c]
	vsubss xmm5, xmm5, xmm4
	vmovss dword ptr [rip + drone_int_2d864c], xmm4
	vcmpltss xmm2, xmm2, xmm0
	vblendvps xmm1, xmm3, xmm1, xmm2
	vmovss xmm2, dword ptr [rip + int_23ff6c]
	vmovss dword ptr [rip + drone_int_2d8654], xmm1
	vaddss xmm1, xmm5, dword ptr [rip + int_23fd18]
	and qword ptr [rip + drone_button_latch], 0
	mov dword ptr [rip + int_2d8640], 1
	vmaxss xmm1, xmm1, dword ptr [rip + int_23fd74]
	vcmpltss xmm2, xmm2, xmm5
	vblendvps xmm0, xmm1, xmm5, xmm2
	vaddss xmm0, xmm4, xmm0
	vmovss dword ptr [rip + drone_int_2d8650], xmm0
	call arm_drone
	mov r14d, dword ptr [rip + int_2d8640]
.L17e13e:
	vmovaps xmm1, xmmword ptr [rbp - 160]
	vxorps xmm0, xmm0, xmm0
	vucomiss xmm1, xmm0
	setbe al
	test r14d, r14d
	sete cl
	or cl, al
	jne .L17e25a
	vxorps xmm0, xmm0, xmm0
	lea rdi, [rbp - 384]
	vmovaps xmmword ptr [rbp - 496], xmm0
	vmovups xmmword ptr [rbp - 472], xmm0
	and qword ptr [rbp - 456], 0
	mov r13d, dword ptr [rip + drone_int_2cb4bc]
	mov rbx, qword ptr [rip + drone_physics_parameters]
	mov dword ptr [rbp - 448], r13d
	mov r15b, byte ptr [rip + byte_2d8860]
	vmovss xmm0, dword ptr [rip + drone_hud_distance_value]
	vmovsd xmm1, qword ptr [rip + drone_position_xy]
	vmovaps xmmword ptr [rbp - 96], xmm0
	vmovsd xmm0, qword ptr [rip + long_2d8644]
	vsubps xmm0, xmm0, xmm1
	vmovlps qword ptr [rdi], xmm0
	and dword ptr [rdi + 8], 0
	call normalize_drone_vector
	vmovss xmm1, dword ptr [rip + drone_position_z]
	vmovss xmm10, dword ptr [rip + drone_int_2d864c]
	and dword ptr [rbp - 104], 0
	and qword ptr [rbp - 112], 0
	vmovaps xmmword ptr [rbp - 64], xmm0
	cmp r14d, 1
	jne .L17e730
	vmovss xmm2, dword ptr [rip + int_23fe10]
	vucomiss xmm2, xmm0
	ja .L17e722
	vmovss xmm2, dword ptr [rip + drone_int_2d8650]
	vaddss xmm3, xmm2, dword ptr [rip + int_23fc18]
	vucomiss xmm1, xmm3
	jae .L17e722
	vsubss xmm0, xmm2, xmm1
	vmulss xmm0, xmm0, dword ptr [rip + int_23ffdc]
	vmovss xmm1, dword ptr [rip + int_240780]
	vbroadcastss xmm2, dword ptr [rip + int_23ff68]
	vminss xmm1, xmm1, xmm0
	vcmpltss xmm0, xmm0, dword ptr [rip + int_23ff68]
	vblendvps xmm5, xmm1, xmm2, xmm0
	vmovss dword ptr [rbp - 104], xmm5
	jmp .L17f0ad
.L17e25a:
	vmovaps xmm1, xmmword ptr [rbp - 160]
	cmp r12d, 2
	vxorps xmm0, xmm0, xmm0
	mov dl, 1
	setl al
	mov dword ptr [rbp - 164], edx
	vucomiss xmm1, xmm0
	setbe cl
	or cl, al
	jne .L17f39f
	vxorps xmm0, xmm0, xmm0
	vmovss xmm1, dword ptr [rip + int_24014c]
	vbroadcastss xmm2, dword ptr [rip + int_24033c]
	lea rdi, [rip + drone_velocity_xy]
	vmovaps xmmword ptr [rbp - 496], xmm0
	vmovups xmmword ptr [rbp - 472], xmm0
	and qword ptr [rbp - 456], 0
	mov rsi, rdi
	mov eax, dword ptr [rip + drone_int_2cb4bc]
	mov rbx, qword ptr [rip + drone_physics_parameters]
	mov dword ptr [rbp - 448], eax
	mov dword ptr [rbp - 272], eax
	and dword ptr [rbp - 444], 0
	mov r15d, dword ptr [rip + drone_int_2cb4c0]
	vmovss xmm0, dword ptr [rip + drone_hud_distance_value]
	vmovss dword ptr [rbp - 80], xmm0
	vmovss xmm0, dword ptr [rbx + 120]
	vmulss xmm0, xmm0, dword ptr [rip + int_2408c0]
	vminss xmm1, xmm1, xmm0
	vcmpltss xmm0, xmm0, dword ptr [rip + int_24033c]
	vblendvps xmm0, xmm1, xmm2, xmm0
	vmovaps xmmword ptr [rbp - 96], xmm0
	call dot_product_18378e
	and r15d, 3
	vmovss dword ptr [rbp - 64], xmm0
	lea rdi, [rbp - 112]
	imul r12, r15, 20
	lea r15, [rip + drone_data_27cf70]
	vmovss xmm0, dword ptr [r12 + r15]
	vmovss dword ptr [rbp - 144], xmm0
	vmovss xmm0, dword ptr [r12 + r15 + 16]
	vmovss dword ptr [rbp - 304], xmm0
	vmovsd xmm0, qword ptr [rip + drone_angle_values]
	vmovsd qword ptr [rdi], xmm0
	and dword ptr [rdi + 8], 0
	call normalize_drone_vector
	vmovss xmm1, dword ptr [rip + int_2403e8]
	vucomiss xmm1, xmm0
	jbe .L17e393
	vmovsd xmm0, qword ptr [rip + drone_data_2d8058]
	vbroadcastss xmm1, dword ptr [rip + int_2402b4]
	lea rdi, [rbp - 112]
	vxorps xmm0, xmm0, xmm1
	vmovlps qword ptr [rdi], xmm0
	call normalize_drone_vector
.L17e393:
	vsqrtss xmm0, xmm15, dword ptr [rbp - 64]
	add r15, r12
	xor r13d, r13d
	lea r12, [rip + fpv_drone_data]
	vmovss dword ptr [rbp - 100], xmm0
	vmovss xmm0, dword ptr [rbp - 144]
	vminss xmm0, xmm0, dword ptr [rbp - 96]
	vmovaps xmmword ptr [rbp - 144], xmm0
.L17e3bf:
	cmp r13, 4
	je .L17e3fe
	vmovss xmm0, dword ptr [r12 + 4*r13 + 208]
	vmovss dword ptr [rbp - 64], xmm0
	call absolute_value_drone
	vmovss xmm1, dword ptr [rip + int_240568]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x71,0x99,0x05,0xea,0x1f,0x0c,0x00
.else
	.byte 0xc4,0xe2,0x71,0x99,0x05,0x70,0x20,0x0c,0x00
.endif
	vmulss xmm0, xmm0, dword ptr [rbp - 64]
	vmovss dword ptr [rbp + 4*r13 - 384], xmm0
	inc r13
	jmp .L17e3bf
.L17e3fe:
	vmovss xmm0, dword ptr [rbp - 376]
	vmovss xmm1, dword ptr [rip + drone_int_2d8134]
	vmovaps xmm4, xmmword ptr [rbp - 160]
	vmovss xmm6, dword ptr [rip + int_240138]
	vmovss xmm8, dword ptr [rbp - 380]
	vmovaps xmm7, xmmword ptr [rbp - 144]
	vfmsub132ss xmm0, xmm1, dword ptr [r15 + 12]
	vmulss xmm3, xmm4, dword ptr [rip + int_2402c8]
	vmulss xmm2, xmm4, dword ptr [rip + int_240500]
	vminss xmm3, xmm3, xmm0
	vcmpltss xmm0, xmm0, xmm2
	vblendvps xmm0, xmm3, xmm2, xmm0
	vmovsd xmm2, qword ptr [rbp - 112]
	vaddss xmm0, xmm1, xmm0
	vmovss dword ptr [rip + drone_int_2d8134], xmm0
	vmulss xmm1, xmm4, xmm0
	vmovsd xmm3, qword ptr [rip + drone_long_2d812c]
	vbroadcastss xmm1, xmm1
	vmovshdup xmm4, xmm2
	vmulps xmm5, xmm2, xmm3
	vmovshdup xmm5, xmm5
	vfmadd231ss xmm5, xmm2, xmm3
	vucomiss xmm6, xmm5
	seta al
	vmovd xmm5, eax
	vpbroadcastb xmm5, xmm5
	vpslld xmm5, xmm5, 31
	vblendvps xmm3, xmm3, xmm2, xmm5
	vbroadcastss xmm5, dword ptr [rip + int_2402b4]
	vmovshdup xmm6, xmm3
	vmovaps xmmword ptr [rbp - 208], xmm5
	vxorps xmm5, xmm3, xmm5
	vinsertps xmm5, xmm6, xmm5, 16
	vmovss xmm6, dword ptr [rip + int_23fd10]
	vfmadd213ps xmm1, xmm5, xmm3
	vbroadcastss xmm5, dword ptr [rip + int_2403f8]
	vmulps xmm3, xmm1, xmm1
	vmovshdup xmm3, xmm3
	vfmadd231ss xmm3, xmm1, xmm1
	vsqrtss xmm3, xmm3, xmm3
	vbroadcastss xmm3, xmm3
	vdivps xmm1, xmm1, xmm3
	vmovshdup xmm3, xmm1
	vmovlps qword ptr [rip + drone_long_2d812c], xmm1
	vmulss xmm2, xmm2, xmm3
	vfmsub231ss xmm2, xmm1, xmm4
	vmulss xmm2, xmm2, dword ptr [rip + int_2405d4]
	vmovss xmm4, dword ptr [rip + int_23fd78]
	vminss xmm4, xmm4, xmm2
	vcmpltss xmm2, xmm2, dword ptr [rip + int_2403f8]
	vblendvps xmm2, xmm4, xmm5, xmm2
	vmulss xmm4, xmm8, xmm8
	vaddss xmm0, xmm0, xmm2
	vmovss dword ptr [rbp - 456], xmm0
	vmovss xmm0, dword ptr [rbp - 384]
	vfmadd231ss xmm4, xmm0, xmm0
	vsqrtss xmm4, xmm4, xmm4
	vdivss xmm5, xmm7, xmm4
	vcmpltss xmm4, xmm6, xmm4
	vblendvps xmm4, xmm7, xmm5, xmm4
	vmulss xmm5, xmm0, xmm3
	vmulss xmm0, xmm1, xmm0
	vfmadd231ss xmm5, xmm1, xmm8
	vfmsub231ss xmm0, xmm3, xmm8
	vxorps xmm1, xmm1, xmm1
	vmulss xmm5, xmm4, xmm5
	vmulss xmm0, xmm4, xmm0
	vmovss dword ptr [rbp - 224], xmm5
	vmovss dword ptr [rbp - 220], xmm0
	vmovss xmm0, dword ptr [rbp - 372]
	vucomiss xmm0, xmm1
	jbe .L17e5ae
	vmovaps xmm2, xmmword ptr [rbp - 96]
	vmovss xmm1, dword ptr [r15 + 4]
	vmulss xmm2, xmm2, dword ptr [rip + int_240980]
	vminss xmm1, xmm1, xmm2
	jmp .L17e5b4
.L17e5ae:
	vmovss xmm1, dword ptr [r15 + 8]
.L17e5b4:
	vmulss xmm1, xmm0, xmm1
	vmovss xmm0, dword ptr [rip + data_2d8038]
	vmovss xmm2, dword ptr [rip + drone_velocity_xy]
	vmovss xmm6, dword ptr [rbp - 80]
	mov r13d, dword ptr [rbp - 272]
	mov r15, qword ptr [rbp - 256]
	vmovss dword ptr [rbp - 216], xmm1
	vmulss xmm0, xmm0, xmm0
	vfmadd231ss xmm0, xmm2, xmm2
	vsqrtss xmm2, xmm0, xmm0
	vmulss xmm2, xmm2, dword ptr [rip + int_2405e4]
	vminss xmm2, xmm2, dword ptr [rip + int_240034]
	vsubss xmm7, xmm2, xmm6
	vxorps xmm2, xmm2, xmm2
	vucomiss xmm2, xmm1
	jbe .L17e655
	vmovss xmm3, dword ptr [rip + drone_int_23ff4c]
	vmovss xmm4, dword ptr [rip + int_23fe98]
	vbroadcastss xmm5, dword ptr [rip + drone_int_23fe60]
	vcmpltss xmm2, xmm6, xmm2
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x49,0xa9,0x1d,0xb7,0x1d,0x0c,0x00
.else
	.byte 0xc4,0xe2,0x49,0xa9,0x1d,0x3d,0x1e,0x0c,0x00
.endif
	vcmpltss xmm4, xmm4, xmm6
	vblendvps xmm3, xmm3, xmm5, xmm4
	vbroadcastss xmm5, dword ptr [rip + int_2403ec]
	vblendvps xmm2, xmm3, xmm5, xmm2
	vmaxss xmm1, xmm2, xmm1
	jmp .L17e66e
.L17e655:
	vucomiss xmm7, xmm2
	jbe .L17e676
	vmulss xmm2, xmm7, dword ptr [rip + int_23fe10]
	and byte ptr [rip + drone_int_2d813c], -3
	vmaxss xmm1, xmm1, xmm2
.L17e66e:
	vmovss dword ptr [rbp - 216], xmm1
.L17e676:
	vmovss xmm1, dword ptr [rip + data_2d80f4]
	vxorps xmm2, xmm2, xmm2
	vucomiss xmm2, xmm1
	jbe .L17e6be
	vmovss xmm2, dword ptr [rip + int_2400cc]
	mov al, 1
	vucomiss xmm2, xmm6
	vmovaps xmm2, xmmword ptr [rbp - 160]
	vaddss xmm2, xmm2, dword ptr [rip + drone_int_2d8138]
	ja .L17e8e9
	cmp byte ptr [rip + data_2d80da], 0
	je .L17e8e3
	jmp .L17e8e9
.L17e6be:
	vucomiss xmm1, xmm2
	jne .L17e8e3
	jp .L17e8e3
	vmovss xmm3, dword ptr [rip + drone_stick_inputs]
	vucomiss xmm3, xmm2
	jne .L17e8e3
	jp .L17e8e3
	vmovss xmm3, dword ptr [rip + data_2d80ec]
	vucomiss xmm3, xmm2
	jne .L17e8e3
	jp .L17e8e3
	vmovss xmm3, dword ptr [rip + drone_int_2d8138]
	cmp byte ptr [rip + data_2d80da], 0
	vaddss xmm2, xmm3, dword ptr [rbp - 160]
	je .L17e8c9
	mov al, 1
	jmp .L17e8e9
.L17e722:
	push 2
	pop r14
	mov dword ptr [rip + int_2d8640], 2
.L17e730:
	vmovss xmm2, dword ptr [rip + int_23fd78]
	cmp r14d, 2
	vsubss xmm1, xmm1, xmm10
	setne al
	vucomiss xmm2, xmm0
	setbe cl
	or cl, al
	jne .L17e75f
	mov dword ptr [rip + int_2d8640], 3
	push 3
	pop r14
	jmp .L17e77b
.L17e75f:
	cmp r14d, 2
	jne .L17e77b
	test r15b, r15b
	je .L17efa0
	vmovsd xmm0, qword ptr [rip + drone_long_242620]
	jmp .L17f08e
.L17e77b:
	vmovaps xmm3, xmmword ptr [rbp - 96]
	vcmpltss xmm2, xmm3, dword ptr [rip + int_2403cc]
	vblendvps xmm4, xmm1, xmm3, xmm2
	vucomiss xmm4, dword ptr [rip + int_23fc14]
	jbe .L17e7a3
	vmovss xmm5, dword ptr [rip + int_240718]
	jmp .L17e80c
.L17e7a3:
	vucomiss xmm4, dword ptr [rip + int_2405d4]
	jbe .L17e7e7
	vmovss xmm5, dword ptr [rip + int_240898]
	jmp .L17e80c
.L17e7b7:
	mov eax, dword ptr [rip + menu_frame_counter]
	sub eax, dword ptr [rip + drone_last_update_frame]
	cmp eax, 20
	ja .L17dd2b
	vmovaps xmm1, xmmword ptr [rbp - 160]
	vxorps xmm0, xmm0, xmm0
	vucomiss xmm1, xmm0
	jbe .L17dd2b
	jmp .L17dd37
.L17e7e7:
	vmovss xmm1, dword ptr [rip + int_23ff68]
	vbroadcastss xmm2, dword ptr [rip + drone_int_23ff4c]
	vbroadcastss xmm3, dword ptr [rip + int_24022c]
	vcmpltss xmm1, xmm1, xmm4
	vblendvps xmm5, xmm3, xmm2, xmm1
.L17e80c:
	vmovss xmm1, dword ptr [rip + int_2401d4]
	vxorps xmm2, xmm2, xmm2
	vmovss dword ptr [rbp - 104], xmm5
	vcmpltss xmm2, xmm0, xmm2
	vminss xmm1, xmm1, xmm0
	vmovsd xmm0, qword ptr [rbp - 384]
	vandnps xmm1, xmm2, xmm1
	vbroadcastss xmm1, xmm1
	vmulps xmm1, xmm1, xmm0
	vmovss xmm0, dword ptr [rip + drone_button_latch]
	vucomiss xmm0, dword ptr [rip + int_240764]
	vmovlps qword ptr [rbp - 112], xmm1
	ja .L17e8a0
	cmp byte ptr [rip + data_2d80da], 0
	jne .L17e8a0
	vmovss xmm1, dword ptr [rip + int_2407e0]
	vxorps xmm2, xmm2, xmm2
	vucomiss xmm1, xmm4
	jbe .L17e8a8
	vmovss dword ptr [rbp - 80], xmm0
	vmovss xmm0, dword ptr [rip + drone_velocity_z]
	vmovaps xmmword ptr [rbp - 96], xmm5
	call absolute_value_drone
	vmovss xmm1, dword ptr [rip + int_240234]
	vmovaps xmm5, xmmword ptr [rbp - 96]
	vxorps xmm2, xmm2, xmm2
	vucomiss xmm1, xmm0
	vmovss xmm0, dword ptr [rbp - 80]
	jbe .L17e8a8
.L17e8a0:
	vaddss xmm2, xmm0, dword ptr [rbp - 160]
.L17e8a8:
	xor r15d, r15d
	cmp r14d, 3
	vmovss dword ptr [rip + drone_button_latch], xmm2
	setne r15b
	lea eax, [r15 + 4*r15 + 4]
	vcvtsi2ss xmm0, xmm15, eax
	jmp .L17f0b8
.L17e8c9:
	vmovss xmm4, dword ptr [rip + int_2400cc]
	vucomiss xmm4, xmm6
	jbe .L17e8e3
	vxorps xmm4, xmm4, xmm4
	mov al, 1
	vucomiss xmm3, xmm4
	ja .L17e8e9
.L17e8e3:
	vxorps xmm2, xmm2, xmm2
	xor eax, eax
.L17e8e9:
	vmovss dword ptr [rip + drone_int_2d8138], xmm2
	test al, al
	jne .L17e972
	cmp byte ptr [rip + data_2d80d8], 0
	je .L17e972
	vmovss xmm3, dword ptr [rip + drone_stick_inputs]
	vxorps xmm2, xmm2, xmm2
	mov r15d, dword ptr [rip + drone_int_2d813c]
	vucomiss xmm3, xmm2
	jne .L17e9d5
	jp .L17e9d5
	vmovss xmm3, dword ptr [rip + data_2d80ec]
	vucomiss xmm3, xmm2
	jne .L17e9d5
	jp .L17e9d5
	test r15b, 1
	jne .L17e9e0
	vmovss xmm2, dword ptr [rip + int_240138]
	vucomiss xmm2, xmm0
	jbe .L17e9e0
	or r15d, 1
	mov dword ptr [rip + drone_int_2d813c], r15d
	vmovsd xmm0, qword ptr [rip + drone_position_xy]
	vmovsd qword ptr [rip + drone_previous_position], xmm0
	jmp .L17e9e0
.L17e972:
	vmovaps xmm1, xmmword ptr [rip + block_241970]
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [rip + drone_data_2d8118], ymm0
	vmovups ymmword ptr [rip + drone_data_2d8108], ymm0
	and dword ptr [rip + drone_int_2d813c], 0
	vmovups xmmword ptr [rbp - 468], xmm1
	mov dword ptr [rbp - 444], 1
	and dword ptr [rbp - 496], 0
	vucomiss xmm2, dword ptr [rip + int_2407dc]
	jbe .L17e9bf
	mov byte ptr [rip + data_2d80d8], 0
.L17e9bf:
	mov r12d, dword ptr [rbp - 276]
	mov dword ptr [rbp - 164], 0
	jmp .L17f3a6
.L17e9d5:
	and r15d, -2
	mov dword ptr [rip + drone_int_2d813c], r15d
.L17e9e0:
	vxorps xmm0, xmm0, xmm0
	vucomiss xmm1, xmm0
	jne .L17e9ec
	jnp .L17e9f9
.L17e9ec:
	and r15d, -3
	mov dword ptr [rip + drone_int_2d813c], r15d
	jmp .L17ea45
.L17e9f9:
	test r15b, 2
	jne .L17ea45
	vmovss xmm0, dword ptr [rip + drone_velocity_z]
	vmovss dword ptr [rbp - 64], xmm7
	call absolute_value_drone
	vmovss xmm1, dword ptr [rip + int_240138]
	vucomiss xmm1, xmm0
	jbe .L17ea45
	vxorps xmm0, xmm0, xmm0
	vucomiss xmm0, dword ptr [rbp - 64]
	jb .L17ea45
	or r15d, 2
	mov dword ptr [rip + drone_int_2d813c], r15d
	vmovss xmm0, dword ptr [rip + drone_position_z]
	vmovss dword ptr [rip + drone_int_2d811c], xmm0
.L17ea45:
	lea r14, [rip + drone_velocity_xy]
	lea rsi, [rip + drone_forward_vector]
	mov rdi, r14
	call dot_product_18378e
	lea rsi, [rip + drone_angle_values]
	mov rdi, r14
	vmovss dword ptr [rbp - 416], xmm0
	call dot_product_18378e
	lea rsi, [rip + drone_data_2d8058]
	mov rdi, r14
	vmovss dword ptr [rbp - 412], xmm0
	call dot_product_18378e
	vxorps xmm1, xmm1, xmm1
	vmovss dword ptr [rbp - 408], xmm0
	vucomiss xmm0, xmm1
	jbe .L17eaa0
	vdivss xmm1, xmm0, dword ptr [rbx + 120]
.L17eaa0:
	vmovss xmm0, dword ptr [rip + data_2d8070]
	mov rdi, rbx
	vmovss dword ptr [rbp - 116], xmm1
	vaddss xmm0, xmm0, dword ptr [rip + drone_data_2d8074]
	vaddss xmm0, xmm0, dword ptr [rip + drone_data_2d8078]
	vaddss xmm0, xmm0, dword ptr [rip + drone_data_2d807c]
	vmulss xmm0, xmm0, dword ptr [rip + int_240038]
	vdivss xmm0, xmm0, dword ptr [rbx + 116]
	vmovss dword ptr [rbp - 64], xmm0
	call compute_propeller_reference_speed
	vmovss xmm1, dword ptr [rbp - 64]
	xor r14d, r14d
	vdivss xmm0, xmm1, xmm0
	vmovss xmm1, dword ptr [rbx + 72]
	vmovss dword ptr [rbp - 144], xmm1
	vmovss dword ptr [rbp - 192], xmm0
.L17eb00:
	vxorps xmm0, xmm0, xmm0
	cmp r14, 2
	je .L17eb20
	cmp r14, 3
	je .L17eb7f
	vmovss xmm0, dword ptr [rbp - 192]
	vmulss xmm0, xmm0, dword ptr [rbx + 144]
.L17eb20:
	vmovss dword ptr [rbp - 64], xmm0
	vmovss xmm0, dword ptr [rip + drone_int_23fce4]
	vmovss xmm1, dword ptr [rbp + 4*r14 - 416]
	vmulss xmm0, xmm0, dword ptr [rbx + 4*r14 + 132]
	vmovss dword ptr [rbp - 80], xmm1
	vmovss dword ptr [rbp - 96], xmm0
	vmovaps xmm0, xmm1
	call absolute_value_drone
	vmulss xmm0, xmm0, dword ptr [rbp - 96]
	vmovss xmm1, dword ptr [rbp - 80]
	vmulss xmm0, xmm1, xmm0
	vdivss xmm0, xmm0, dword ptr [rbp - 144]
	vfmadd231ss xmm0, xmm1, dword ptr [rbp - 64]
	vmovss dword ptr [rbp + 4*r14 - 416], xmm0
	inc r14
	jmp .L17eb00
.L17eb7f:
	vmovss xmm1, dword ptr [rbp - 416]
	vmovss xmm0, dword ptr [rbp - 304]
	vmovss xmm2, dword ptr [rbp - 412]
	xor r14d, r14d
	vmulss xmm0, xmm0, dword ptr [rbp - 160]
	vmovss dword ptr [rbp - 272], xmm1
	vmovss xmm1, dword ptr [rbp - 408]
	vmovss dword ptr [rbp - 240], xmm2
	vmovss dword ptr [rbp - 192], xmm0
	vmovss dword ptr [rbp - 336], xmm1
.L17ebca:
	vmovss xmm1, dword ptr [rip + int_240680]
	cmp r14, 3
	je .L17edb0
	xor eax, eax
	cmp r14, 2
	sete al
	inc eax
	test eax, r15d
	je .L17ec31
	vmovss xmm0, dword ptr [r12 + 4*r14 + 252]
	vbroadcastss xmm2, dword ptr [rip + int_2403f8]
	vsubss xmm0, xmm0, dword ptr [r12 + 4*r14 + 16]
	vmulss xmm0, xmm0, xmm1
	vmovss xmm1, dword ptr [rip + int_23fd78]
	vminss xmm1, xmm1, xmm0
	vcmpltss xmm0, xmm0, dword ptr [rip + int_2403f8]
	vblendvps xmm0, xmm1, xmm2, xmm0
	vmovss dword ptr [rbp + 4*r14 - 224], xmm0
	jmp .L17ec3b
.L17ec31:
	vmovss xmm0, dword ptr [rbp + 4*r14 - 224]
.L17ec3b:
	vmovss xmm1, dword ptr [r12 + 4*r14 + 240]
	vmovaps xmmword ptr [rbp - 96], xmm0
	vmovss dword ptr [rbp - 64], xmm1
	call absolute_value_drone
	vmovss dword ptr [rbp - 80], xmm0
	vmovss xmm0, dword ptr [rbp - 64]
	call absolute_value_drone
	vmovss xmm1, dword ptr [rbp - 64]
	vmovaps xmm4, xmmword ptr [rbp - 96]
	vmovss xmm5, dword ptr [rbp - 80]
	vxorps xmm2, xmm2, xmm2
	vmovaps xmm3, xmm1
	vmulss xmm1, xmm1, xmm4
	vcmpltss xmm0, xmm5, xmm0
	vcmpltss xmm1, xmm1, xmm2
	vorps xmm0, xmm0, xmm1
	vmovd eax, xmm0
	vmovss xmm0, dword ptr [rip + int_240680]
	test al, 1
	jne .L17eca4
	vmovss xmm0, dword ptr [rip + int_23fd10]
.L17eca4:
	vmulss xmm0, xmm0, dword ptr [rbp - 192]
	vsubss xmm1, xmm4, xmm3
	vxorps xmm2, xmm0, xmmword ptr [rbp - 208]
	vminss xmm0, xmm0, xmm1
	vcmpltss xmm1, xmm1, xmm2
	vblendvps xmm0, xmm0, xmm2, xmm1
	vaddss xmm0, xmm3, xmm0
	vmovss dword ptr [r12 + 4*r14 + 240], xmm0
	vmovss dword ptr [rbp - 96], xmm0
	vsubss xmm0, xmm0, dword ptr [r12 + 4*r14 + 28]
	vmovss xmm1, dword ptr [r12 + 4*r14 + 264]
	vmovss dword ptr [rbp - 80], xmm1
	vmovss dword ptr [rbp - 144], xmm0
	call absolute_value_drone
	vmovss xmm4, dword ptr [rbp - 144]
	vcmpltss xmm0, xmm0, dword ptr [rip + int_23ff68]
	vmovaps xmm2, xmmword ptr [rbp - 160]
	vbroadcastss xmm3, dword ptr [rip + int_23fc0c]
	vmulss xmm1, xmm4, dword ptr [rip + int_240354]
	vandps xmm0, xmm0, xmm1
	vfmadd213ss xmm0, xmm2, dword ptr [rbp - 80]
	vmovss xmm1, dword ptr [rip + int_24033c]
	vminss xmm1, xmm1, xmm0
	vcmpltss xmm0, xmm0, dword ptr [rip + int_23fc0c]
	vblendvps xmm0, xmm1, xmm3, xmm0
	vmovss xmm1, dword ptr [rbp - 96]
	vsubss xmm1, xmm1, dword ptr [rbp - 64]
	vmovss dword ptr [r12 + 4*r14 + 264], xmm0
	vdivss xmm1, xmm1, xmm2
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x59,0xb9,0x0d,0x0b,0x13,0x0c,0x00
.else
	.byte 0xc4,0xe2,0x59,0xb9,0x0d,0x91,0x13,0x0c,0x00
.endif
	vaddss xmm0, xmm1, xmm0
	vmovss xmm1, dword ptr [rbp - 272]
	vfmadd231ss xmm0, xmm1, dword ptr [r12 + 4*r14 + 40]
	vmovss xmm1, dword ptr [rbp - 240]
	vfmadd231ss xmm0, xmm1, dword ptr [r12 + 4*r14 + 52]
	vmovss xmm1, dword ptr [rbp - 336]
	vfmadd231ss xmm0, xmm1, dword ptr [r12 + 4*r14 + 64]
	vmovss dword ptr [rbp + 4*r14 - 404], xmm0
	inc r14
	jmp .L17ebca
.L17edb0:
	vmovss xmm1, dword ptr [rbp - 400]
	vmovss xmm0, dword ptr [rbp - 404]
	vmovss xmm3, dword ptr [rbp - 304]
	mov r12d, dword ptr [rbp - 276]
	mov r15, qword ptr [rbp - 256]
	vmulss xmm2, xmm1, xmm1
	vfmadd231ss xmm2, xmm0, xmm0
	vsqrtss xmm1, xmm2, xmm2
	vmovss xmm0, dword ptr [rbp - 100]
	vmulss xmm0, xmm0, dword ptr [rip + int_240038]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x61,0xb9,0x05,0x6f,0x11,0x0c,0x00
.else
	.byte 0xc4,0xe2,0x61,0xb9,0x05,0xf5,0x11,0x0c,0x00
.endif
	vxorps xmm3, xmm3, xmm3
	vucomiss xmm2, xmm3
	vminss xmm0, xmm0, dword ptr [rip + int_240a0c]
	vminss xmm0, xmm1, xmm0
	jbe .L17ee32
	vdivss xmm1, xmm0, xmm1
	xor eax, eax
.L17ee15:
	cmp rax, 2
	je .L17ee32
	vmulss xmm2, xmm1, dword ptr [rbp + 4*rax - 404]
	vmovss dword ptr [rbp + 4*rax - 404], xmm2
	inc rax
	jmp .L17ee15
.L17ee32:
	vmovss xmm2, dword ptr [rip + drone_int_23ff50]
	vmovss xmm3, dword ptr [rbp - 100]
	vbroadcastss xmm4, dword ptr [rip + int_240234]
	lea r14, [rbp - 404]
	lea rcx, [rbp - 468]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x61,0xa9,0x15,0x05,0x11,0x0c,0x00
.else
	.byte 0xc4,0xe2,0x61,0xa9,0x15,0x8b,0x11,0x0c,0x00
.endif
	vmovss xmm3, dword ptr [rip + int_240138]
	vmovss xmm1, dword ptr [r14 + 8]
	mov rdi, r14
	vminss xmm3, xmm3, xmm2
	vcmpltss xmm2, xmm2, dword ptr [rip + int_240234]
	vblendvps xmm2, xmm3, xmm4, xmm2
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x79,0xa9,0x15,0xd0,0x14,0x0c,0x00
.else
	.byte 0xc4,0xe2,0x79,0xa9,0x15,0x56,0x15,0x0c,0x00
.endif
	vmovss xmm0, dword ptr [rip + int_2403d0]
	vminss xmm0, xmm0, xmm1
	vcmpltss xmm1, xmm1, xmm2
	vblendvps xmm0, xmm0, xmm2, xmm1
	vaddss xmm0, xmm0, dword ptr [rip + int_23fe0c]
	vmovss dword ptr [r14 + 8], xmm0
	mov rax, qword ptr [r14]
	mov edx, dword ptr [r14 + 8]
	mov qword ptr [rcx], rax
	mov dword ptr [rcx + 8], edx
	call normalize_drone_vector
	lea rsi, [rip + drone_data_2d8058]
	mov rdi, r14
	vmovss dword ptr [rbp - 64], xmm0
	call dot_product_18378e
	mov dword ptr [rbp - 444], 1
	vmovss xmm1, dword ptr [rbp - 64]
	vmaxss xmm0, xmm0, dword ptr [rip + int_2407e0]
	vmovss xmm2, dword ptr [rip + int_23fd10]
	mov rdi, rbx
	vmulss xmm1, xmm1, dword ptr [rbx + 72]
	vaddss xmm2, xmm2, dword ptr [rbx + 128]
	vmulss xmm0, xmm0, xmm1
	vmovss xmm1, dword ptr [rbx + 112]
	vmulss xmm1, xmm1, dword ptr [rip + int_24033c]
	vmulss xmm1, xmm1, xmm2
	vbroadcastss xmm2, dword ptr [rip + int_2403e8]
	vdivss xmm0, xmm0, xmm1
	vmovss xmm1, dword ptr [rbp - 116]
	vfmadd213ss xmm1, xmm1, xmm0
	vmovss xmm0, dword ptr [rip + int_240034]
	vminss xmm0, xmm0, xmm1
	vcmpltss xmm1, xmm1, dword ptr [rip + int_2408f0]
	vsqrtss xmm0, xmm0, xmm0
	vblendvps xmm0, xmm0, xmm2, xmm1
	vmovss xmm1, dword ptr [rip + drone_throttle_state]
	call compute_motor_thrust
	vmovss xmm1, dword ptr [rip + int_23fd10]
	vbroadcastss xmm2, dword ptr [rip + int_240070]
	mov r14d, dword ptr [rip + int_2d8640]
	mov dword ptr [rbp - 164], 0
	vminss xmm1, xmm1, xmm0
	vcmpltss xmm0, xmm0, dword ptr [rip + int_240070]
	vblendvps xmm0, xmm1, xmm2, xmm0
	vmovss dword ptr [rbp - 496], xmm0
	jmp .L17f3a6
.L17efa0:
	vmovss xmm2, dword ptr [rbx + 120]
	vmovss xmm3, dword ptr [rip + int_24014c]
	vmovss xmm4, dword ptr [rip + int_23ffcc]
	vmovss xmm5, dword ptr [rip + int_240058]
	vmovss xmm6, dword ptr [rip + int_240a0c]
	vbroadcastss xmm7, dword ptr [rip + int_240a0c]
	vxorps xmm9, xmm9, xmm9
	vmulss xmm2, xmm2, dword ptr [rip + int_240138]
	vminss xmm3, xmm3, xmm2
	vcmpltss xmm2, xmm2, xmm4
	vblendvps xmm2, xmm3, xmm4, xmm2
	vmulss xmm4, xmm0, dword ptr [rip + int_2408d4]
	vmovss xmm3, dword ptr [rip + drone_int_2d8650]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe3,0x69,0x0c,0x15,0xbc,0x21,0x0c,0x00,0x0e
.else
	.byte 0xc4,0xe3,0x69,0x0c,0x15,0x26,0x22,0x0c,0x00,0x0e
.endif
	vminss xmm5, xmm5, xmm4
	vcmpltss xmm4, xmm4, xmm6
	vblendvps xmm4, xmm5, xmm7, xmm4
	vdivss xmm5, xmm0, dword ptr [rip + drone_int_2d8654]
	vmovss xmm7, dword ptr [rip + int_23fd10]
	vsubss xmm5, xmm7, xmm5
	vminss xmm8, xmm7, xmm5
	vcmpltss xmm5, xmm5, xmm9
	vsubss xmm9, xmm3, xmm10
	vmovss xmm10, dword ptr [rip + int_23fd6c]
	vandnps xmm5, xmm5, xmm8
.if GAME_VERSION == 1002
	.byte 0xc4,0x62,0x51,0xa9,0x15,0x90,0x17,0x0c,0x00
.else
	.byte 0xc4,0x62,0x51,0xa9,0x15,0x12,0x18,0x0c,0x00
.endif
	vmulss xmm3, xmm5, xmm5
	vmulss xmm3, xmm10, xmm3
	vsubss xmm5, xmm7, xmm3
	vmulss xmm3, xmm3, xmm6
	vfmadd231ss xmm3, xmm9, xmm5
	vmaxss xmm3, xmm3, xmm4
	vsubss xmm1, xmm3, xmm1
	vinsertps xmm0, xmm0, xmm1, 16
	vmulps xmm0, xmm0, xmmword ptr [rip + drone_block_240bc0]
.if GAME_VERSION == 1002
	.byte 0xc5,0xfb,0x12,0x0d,0x51,0x3e,0x0c,0x00
.else
	.byte 0xc5,0xfb,0x12,0x0d,0xbb,0x3e,0x0c,0x00
.endif
	vcmpltps xmm3, xmm0, xmm1
	vminps xmm0, xmm2, xmm0
	vblendvps xmm0, xmm0, xmm1, xmm3
.L17f08e:
	vmovsd xmm1, qword ptr [rbp - 384]
	vmovshdup xmm5, xmm0
	vbroadcastss xmm0, xmm0
	vmovss dword ptr [rbp - 104], xmm5
	vmulps xmm0, xmm0, xmm1
	vmovlps qword ptr [rbp - 112], xmm0
.L17f0ad:
	vmovss xmm0, dword ptr [rip + int_2403d0]
	mov r15b, 1
.L17f0b8:
	vbroadcastss xmm1, dword ptr [rip + int_2402b4]
	xor eax, eax
	lea r14, [rip + fpv_drone_data]
	vxorps xmm1, xmm0, xmm1
.L17f0ce:
	cmp rax, 2
	je .L17f106
	vmovss xmm2, dword ptr [rbp + 4*rax - 112]
	vsubss xmm2, xmm2, dword ptr [r14 + 4*rax + 28]
	vmulss xmm2, xmm2, dword ptr [rip + int_240034]
	vminss xmm3, xmm0, xmm2
	vcmpltss xmm2, xmm2, xmm1
	vblendvps xmm2, xmm3, xmm1, xmm2
	vmovss dword ptr [rbp + 4*rax - 224], xmm2
	inc rax
	jmp .L17f0ce
.L17f106:
	vsubss xmm0, xmm5, dword ptr [rip + drone_velocity_z]
	vmovss xmm1, dword ptr [rip + int_23fe10]
	vbroadcastss xmm2, dword ptr [rip + drone_int_240110]
	lea rdi, [rip + drone_velocity_xy]
	mov rsi, rdi
	vmulss xmm0, xmm0, dword ptr [rip + int_23fd78]
	vminss xmm1, xmm1, xmm0
	vaddss xmm1, xmm1, dword ptr [rip + int_23fe0c]
	vcmpltss xmm0, xmm0, dword ptr [rip + int_23fc94]
	vblendvps xmm0, xmm1, xmm2, xmm0
	vmovss dword ptr [rbp - 216], xmm0
	vmovss xmm0, dword ptr [rbx + 144]
	vmovss dword ptr [rbp - 96], xmm0
	call dot_product_18378e
	vsqrtss xmm0, xmm0, xmm0
	vmovss xmm1, dword ptr [rbx + 136]
	vmovss xmm2, dword ptr [rbx + 72]
	xor eax, eax
	vmulss xmm1, xmm1, dword ptr [rip + drone_int_23fce4]
	vmovss dword ptr [rbp - 80], xmm2
	vmulss xmm0, xmm0, xmm1
	vdivss xmm0, xmm0, xmm2
	vaddss xmm0, xmm0, dword ptr [rbp - 96]
.L17f193:
	cmp rax, 2
	je .L17f1b8
	vmovss xmm1, dword ptr [r14 + 4*rax + 28]
	vfmadd213ss xmm1, xmm0, dword ptr [rbp + 4*rax - 224]
	vmovss dword ptr [rbp + 4*rax - 224], xmm1
	inc rax
	jmp .L17f193
.L17f1b8:
	lea r14, [rbp - 224]
	mov rdi, r14
	call normalize_drone_vector
	lea rsi, [rip + drone_data_2d8058]
	mov rdi, r14
	vmovss dword ptr [rbp - 96], xmm0
	call dot_product_18378e
	vmovss xmm6, dword ptr [rip + drone_button_latch]
	vmovss xmm2, dword ptr [rbx + 112]
	vmovss xmm1, dword ptr [rbx + 128]
	mov eax, dword ptr [r14 + 8]
	lea rcx, [rbp - 468]
	vxorps xmm4, xmm4, xmm4
	vxorps xmm3, xmm3, xmm3
	vucomiss xmm6, dword ptr [rip + int_240764]
	mov dword ptr [rcx + 8], eax
	mov rax, qword ptr [r14]
	mov qword ptr [rcx], rax
	mov dword ptr [rbp - 444], 1
	ja .L17f2bc
	vmovss xmm3, dword ptr [rbp - 96]
	vmulss xmm2, xmm2, dword ptr [rip + int_24033c]
	vaddss xmm1, xmm1, dword ptr [rip + int_23fd10]
	vmaxss xmm0, xmm0, dword ptr [rip + int_2407e0]
	mov rdi, rbx
	vmovss dword ptr [rbp - 96], xmm6
	vmulss xmm3, xmm3, dword ptr [rbp - 80]
	vmulss xmm1, xmm2, xmm1
	vbroadcastss xmm2, dword ptr [rip + int_2403e8]
	vmulss xmm0, xmm3, xmm0
	vdivss xmm0, xmm0, xmm1
	vmovss xmm1, dword ptr [rip + int_240034]
	vminss xmm1, xmm1, xmm0
	vsqrtss xmm1, xmm1, xmm1
	vcmpltss xmm0, xmm0, dword ptr [rip + int_2408f0]
	vblendvps xmm0, xmm1, xmm2, xmm0
	vmovss xmm1, dword ptr [rip + drone_throttle_state]
	call compute_motor_thrust
	vmovss xmm1, dword ptr [rip + int_23fd10]
	vbroadcastss xmm2, dword ptr [rip + int_240070]
	vmovss xmm6, dword ptr [rbp - 96]
	vxorps xmm4, xmm4, xmm4
	vminss xmm1, xmm1, xmm0
	vcmpltss xmm0, xmm0, dword ptr [rip + int_240070]
	vblendvps xmm3, xmm1, xmm2, xmm0
.L17f2bc:
	vmovaps xmm0, xmmword ptr [rbp - 64]
	vmovss dword ptr [rbp - 496], xmm3
	vucomiss xmm0, dword ptr [rip + int_2407dc]
	jbe .L17f359
	vmovss xmm2, dword ptr [rbp - 380]
	vmovss xmm3, dword ptr [rip + drone_angle_values]
	vmovss xmm0, dword ptr [rip + data_2d8050]
	vmovss xmm1, dword ptr [rbp - 384]
	vbroadcastss xmm5, dword ptr [rip + int_23fd10]
	vmulss xmm4, xmm2, xmm3
	vfmsub231ss xmm4, xmm1, xmm0
	vmulss xmm0, xmm0, xmm2
	vfmadd231ss xmm0, xmm1, xmm3
	vbroadcastss xmm3, dword ptr [rip + int_23ffc8]
	vxorps xmm1, xmm1, xmm1
	vcmpltss xmm2, xmm4, xmm1
	vcmpltss xmm0, xmm0, xmm1
	vmovss xmm1, dword ptr [rip + int_23ff64]
	vblendvps xmm2, xmm5, xmm3, xmm2
	vblendvps xmm0, xmm4, xmm2, xmm0
	vbroadcastss xmm2, dword ptr [rip + int_2400c8]
	vminss xmm1, xmm1, xmm0
	vcmpltss xmm0, xmm0, dword ptr [rip + int_2400c8]
	vblendvps xmm4, xmm1, xmm2, xmm0
.L17f359:
	vucomiss xmm6, dword ptr [rip + int_24091c]
	vmovss dword ptr [rbp - 484], xmm4
	setbe al
	xor r14d, r14d
	or al, r15b
	je .L17f387
	mov r15, qword ptr [rbp - 256]
	mov dword ptr [rbp - 164], 0
	jmp .L17f3b1
.L17f387:
	mov byte ptr [rip + data_2d80d8], 0
	and dword ptr [rip + int_2d8640], 0
	mov dword ptr [rbp - 164], 0
.L17f39f:
	mov r15, qword ptr [rbp - 256]
.L17f3a6:
	cmp r12d, 2
	jl .L17f3b1
	test r14d, r14d
	je .L17f3c5
.L17f3b1:
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [rip + drone_data_2d8120], ymm0
	vmovups ymmword ptr [rip + drone_data_2d8108], ymm0
.L17f3c5:
	vmovaps xmm0, xmmword ptr [rbp - 160]
	mov eax, r15d
	vxorps xmm1, xmm1, xmm1
	lea r12, [rip + fpv_drone_data]
	and eax, 1
	imul r14, rax, 620
	lea rax, [r14 + r12 + 336]
	mov qword ptr [rbp - 176], rax
	vucomiss xmm0, xmm1
	jbe .L17f5c4
	cmp dword ptr [rip + drone_int_2f43b8], r15d
	je .L17f5c4
	lea rax, [r14 + r12 + 336]
	mov dword ptr [rip + drone_int_2f43b8], r15d
	vmovss xmm0, dword ptr [rax + 576]
	vmovss dword ptr [rip + drone_hud_distance_value], xmm0
	cmp byte ptr [rax + 592], 0
	je .L17f5c4
	mov rbx, qword ptr [rip + drone_physics_parameters]
	lea rax, [r14 + r12 + 944]
	xor ecx, ecx
.L17f448:
	cmp rcx, 3
	je .L17f473
	vmovss xmm0, dword ptr [rax + 4*rcx - 44]
	vmovss xmm1, dword ptr [rax + 4*rcx]
	vsubss xmm0, xmm0, dword ptr [rax + 4*rcx - 12]
	vmovss dword ptr [rbp + 4*rcx - 384], xmm1
	vmovss dword ptr [rbp + 4*rcx - 112], xmm0
	inc rcx
	jmp .L17f448
.L17f473:
	vmovss xmm1, dword ptr [rbp - 108]
	lea rsi, [rbp - 384]
	vmovss xmm0, dword ptr [rbp - 112]
	vbroadcastss xmm3, dword ptr [rip + int_23ffc8]
	vbroadcastss xmm2, dword ptr [rip + int_23fd10]
	lea rdi, [rip + drone_velocity_xy]
	mov dword ptr [rbp - 272], r13d
	vmulss xmm1, xmm1, dword ptr [rsi + 4]
	vfmadd231ss xmm1, xmm0, dword ptr [rsi]
	vmovss xmm0, dword ptr [rbp - 104]
	vfmadd132ss xmm0, xmm1, dword ptr [rsi + 8]
	vxorps xmm1, xmm1, xmm1
	vcmpltss xmm0, xmm1, xmm0
	vblendvps xmm0, xmm2, xmm3, xmm0
	vmovaps xmmword ptr [rbp - 64], xmm0
	vzeroupper
	call dot_product_18378e
	vmulss xmm0, xmm0, dword ptr [rbp - 64]
	lea r15, [r14 + r12 + 932]
	xor r13d, r13d
	vmulss xmm1, xmm0, dword ptr [rip + int_240034]
	vmovaps xmmword ptr [rbp - 240], xmm0
	vmovss dword ptr [rbp - 208], xmm1
	vxorps xmm1, xmm1, xmm1
	vcmpltss xmm0, xmm0, xmm1
	vmovaps xmmword ptr [rbp - 192], xmm0
.L17f50e:
	cmp r13, 3
	je .L17f598
	vmovss xmm0, dword ptr [r15 + 4*r13]
	mov rdi, rbx
	vmovss dword ptr [rbp - 96], xmm0
	vmovss xmm0, dword ptr [rbp + 4*r13 - 384]
	vmovss dword ptr [rbp - 80], xmm0
	vmulss xmm0, xmm0, dword ptr [rbp - 64]
	vmovss dword ptr [rbp - 144], xmm0
	call get_drone_stick_magnitude
	vaddss xmm0, xmm0, dword ptr [rip + int_240858]
	vmovss xmm1, dword ptr [rbp - 144]
	vfmadd213ss xmm0, xmm1, dword ptr [rbp - 96]
	vmovss dword ptr [r12 + 4*r13 + 16], xmm0
	vmovss xmm0, dword ptr [rbp - 80]
	vmulss xmm0, xmm0, dword ptr [rbp - 208]
	vmovss xmm1, dword ptr [r12 + 4*r13 + 28]
	vmulss xmm0, xmm0, dword ptr [rbp - 64]
	vandps xmm0, xmm0, xmmword ptr [rbp - 192]
	vsubss xmm0, xmm1, xmm0
	vmovss dword ptr [r12 + 4*r13 + 28], xmm0
	inc r13
	jmp .L17f50e
.L17f598:
	vbroadcastss xmm0, dword ptr [rip + int_2402b4]
	mov r13d, dword ptr [rbp - 272]
	vxorps xmm1, xmm1, xmm1
	vxorps xmm0, xmm0, xmmword ptr [rbp - 240]
	vmaxss xmm0, xmm0, dword ptr [rip + drone_peak_impact_value]
	vmovss dword ptr [rip + drone_peak_impact_value], xmm0
.L17f5c4:
	vmovaps xmm0, xmmword ptr [rbp - 160]
	vucomiss xmm0, xmm1
	jbe .L17f5f7
	mov rax, qword ptr [rip + fpv_drone_data]
	mov ecx, dword ptr [rax + 24]
	mov edx, dword ptr [rip + drone_int_2cb4c0]
	and edx, 3
	shl edx, 5
	add rdx, rax
	add rdx, rcx
	mov qword ptr [rbp - 664], rdx
	jmp .L17f602
.L17f5f7:
	mov qword ptr [rbp - 664], 0
.L17f602:
	vmovaps xmm0, xmmword ptr [rbp - 160]
	mov eax, dword ptr [rbp - 164]
	lea rbx, [rip + drone_data_243800]
	vminss xmm0, xmm0, dword ptr [rip + int_240764]
	vaddss xmm3, xmm0, dword ptr [rip + drone_boost_timer]
	xor al, 1
	test r13d, r13d
	mov dword ptr [rbp - 164], eax
	sete al
	vmovd xmm0, eax
	lea rax, [r14 + r12 + 360]
	mov qword ptr [rbp - 520], rax
	lea rax, [r14 + r12 + 348]
	mov qword ptr [rbp - 672], rax
	vmovdqa xmmword ptr [rbp - 912], xmm0
.L17f65f:
	vmovaps xmm0, xmmword ptr [rbp - 160]
	vxorps xmm1, xmm1, xmm1
	vmovss dword ptr [rip + drone_boost_timer], xmm3
	vucomiss xmm0, xmm1
	jbe .L181046
	vmovss xmm0, dword ptr [rip + int_240a60]
	vucomiss xmm3, xmm0
	jb .L181046
	mov rax, qword ptr [rbp - 176]
	mov r13, qword ptr [rip + fpv_drone_data]
	mov r14, qword ptr [rip + drone_physics_parameters]
	vmovss dword ptr [rbp - 316], xmm3
	mov eax, dword ptr [rax + 560]
	mov r15d, dword ptr [r13 + 72]
	mov rdi, r14
	mov dword ptr [rbp - 512], eax
	vzeroupper
	call compute_propeller_reference_speed
	vmovaps xmmword ptr [rbp - 752], xmm0
	vmovss xmm0, dword ptr [r14 + 96]
	vmovss xmm1, dword ptr [rbp - 476]
	and dword ptr [rbp - 576], 0
	and qword ptr [rbp - 584], 0
	mov qword ptr [rbp - 96], r14
	xor r14d, r14d
	vmovss dword ptr [rbp - 80], xmm0
	vmovss xmm0, dword ptr [rbp - 480]
	vmulss xmm1, xmm1, xmm1
	vfmadd231ss xmm1, xmm0, xmm0
	vmovss xmm0, dword ptr [rbp - 472]
	vfmadd213ss xmm0, xmm0, xmm1
	vsqrtss xmm0, xmm0, xmm0
	vmulss xmm0, xmm0, dword ptr [rip + int_240568]
	vmovss dword ptr [rbp - 64], xmm0
.L17f727:
	cmp r14, 12
	je .L17f78d
	call next_random_number
	vmulss xmm0, xmm0, dword ptr [rbp - 64]
	vmovss xmm2, dword ptr [r14 + r12 + 156]
	vmovss xmm1, dword ptr [r14 + r12 + 28]
	xor eax, eax
	cmp r14, 8
	vsubss xmm1, xmm1, dword ptr [rbp + r14 - 480]
	sete al
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x69,0x9b,0x05,0xa4,0x0d,0x0c,0x00
.else
	.byte 0xc4,0xe2,0x69,0x9b,0x05,0x2a,0x0e,0x0c,0x00
.endif
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x69,0x99,0x05,0xcf,0x0e,0x0c,0x00
.else
	.byte 0xc4,0xe2,0x69,0x99,0x05,0x55,0x0f,0x0c,0x00
.endif
	vfnmadd231ss xmm1, xmm0, dword ptr [rbx + 4*rax]
	vmovss dword ptr [r14 + r12 + 156], xmm0
	vmovss dword ptr [rbp + r14 - 836], xmm1
	add r14, 4
	jmp .L17f727
.L17f78d:
	lea r14, [rbp - 836]
	lea rsi, [rip + drone_forward_vector]
	mov rdi, r14
	call dot_product_18378e
	mov rdi, r14
	lea rsi, [rip + drone_angle_values]
	vmovss dword ptr [rbp - 116], xmm0
	vmovss dword ptr [rbp - 696], xmm0
	call dot_product_18378e
	mov rdi, r14
	lea rsi, [rip + drone_data_2d8058]
	vmovss dword ptr [rbp - 312], xmm0
	vmovss dword ptr [rbp - 692], xmm0
	call dot_product_18378e
	vmovaps xmmword ptr [rbp - 64], xmm0
	vmovss dword ptr [rbp - 688], xmm0
	vmovss xmm0, dword ptr [rbp - 488]
	mov r14, qword ptr [rbp - 664]
	mov rdi, r14
	push 1
	pop rsi
	vmovss dword ptr [rbp - 208], xmm0
	call apply_stick_rate_curve
	vmovaps xmmword ptr [rbp - 144], xmm0
	vmovss xmm0, dword ptr [rbp - 492]
	mov rdi, r14
	xor esi, esi
	vmovss dword ptr [rbp - 192], xmm0
	call apply_stick_rate_curve
	vmovaps xmm1, xmmword ptr [rbp - 144]
	mov rdi, r14
	vinsertps xmm0, xmm1, xmm0, 16
	vdivps xmm0, xmm0, xmmword ptr [rip + drone_block_241610]
	vmovlps qword ptr [rbp - 568], xmm0
	vmovss xmm0, dword ptr [rbp - 484]
	push 2
	pop rsi
	call apply_stick_rate_curve
	vdivss xmm0, xmm0, dword ptr [rip + int_2401f4]
	mov eax, dword ptr [rbp - 452]
	test eax, eax
	setne cl
	or cl, byte ptr [rbp - 164]
	vmovss dword ptr [rbp - 560], xmm0
	je .L17fa94
	vmovsd xmm1, qword ptr [rip + drone_angle_values]
	vmovsd xmm0, qword ptr [rbp - 468]
	vmovss xmm2, dword ptr [rbp - 460]
	test eax, eax
	sete al
	vmovsd qword ptr [rbp - 112], xmm1
	and dword ptr [rbp - 104], 0
	or al, byte ptr [rbp - 164]
	vmovsd qword ptr [rbp - 384], xmm0
	vmovss dword ptr [rbp - 376], xmm2
	jne .L17f9a6
	vmovss xmm0, dword ptr [rip + drone_int_2401a8]
	vmulss xmm0, xmm0, dword ptr [rbp - 192]
	call sine_approximation
	vmovss dword ptr [rbp - 144], xmm0
	vmovss xmm0, dword ptr [rip + drone_int_2401a8]
	vmulss xmm0, xmm0, dword ptr [rbp - 208]
	call sine_approximation
	lea rdi, [rbp - 112]
	vmovss dword ptr [rbp - 208], xmm0
	call normalize_drone_vector
	vmovss xmm1, dword ptr [rip + int_240a60]
	vucomiss xmm1, xmm0
	jbe .L17f930
	vmovsd xmm0, qword ptr [rip + drone_data_2d8058]
	lea rdi, [rbp - 112]
	vmovsd qword ptr [rbp - 112], xmm0
	call normalize_drone_vector
.L17f930:
	vmovss xmm1, dword ptr [rbp - 108]
	vmovss xmm3, dword ptr [rbp - 144]
	vmovss xmm0, dword ptr [rbp - 112]
	vmovss xmm4, dword ptr [rbp - 208]
	vmulss xmm2, xmm3, xmm1
	vfmadd231ss xmm2, xmm0, xmm4
	vmulss xmm0, xmm0, xmm3
	vfmsub231ss xmm0, xmm1, xmm4
	vmovss xmm1, dword ptr [rip + int_23fd10]
	vmovss dword ptr [rbp - 384], xmm2
	vmovss dword ptr [rbp - 380], xmm0
	vfnmadd213ss xmm2, xmm2, xmm1
	vfnmadd231ss xmm2, xmm0, xmm0
	vminss xmm0, xmm1, xmm2
	vcmpltss xmm1, xmm2, dword ptr [rip + int_240af0]
	vbroadcastss xmm2, dword ptr [rip + int_2402c0]
	vsqrtss xmm0, xmm0, xmm0
	vblendvps xmm0, xmm0, xmm2, xmm1
	vmovss dword ptr [rbp - 376], xmm0
.L17f9a6:
	mov r14, r13
	lea r13, [rbp - 384]
	mov qword ptr [rbp - 144], r15
	mov rdi, r13
	call normalize_drone_vector
	lea rbx, [rbp - 224]
	lea r15, [rip + drone_data_2d8058]
	mov rdx, r13
	mov rdi, rbx
	mov rsi, r15
	call cross_product_drone
	mov rdi, r15
	mov rsi, r13
	call dot_product_18378e
	vxorps xmm1, xmm1, xmm1
	vucomiss xmm1, xmm0
	jbe .L17fa20
	mov rdi, rbx
	call normalize_drone_vector
	vmovss xmm1, dword ptr [rip + int_2403e8]
	vucomiss xmm1, xmm0
	jbe .L17fa20
	mov eax, dword ptr [rip + drone_orientation]
	mov rcx, qword ptr [rip + drone_angle_values]
	mov dword ptr [rbp - 216], eax
	mov qword ptr [rbp - 224], rcx
.L17fa20:
	mov rdi, rbx
	lea rsi, [rip + drone_forward_vector]
	call dot_product_18378e
	mov rdi, rbx
	lea rsi, [rip + drone_angle_values]
	vmovaps xmmword ptr [rbp - 208], xmm0
	call dot_product_18378e
	vmovaps xmm1, xmmword ptr [rbp - 208]
	vbroadcastss xmm2, dword ptr [rip + int_2402e8]
	vbroadcastss xmm3, dword ptr [rip + int_24066c]
	mov r15, qword ptr [rbp - 144]
	mov r13, r14
	vinsertps xmm0, xmm1, xmm0, 16
	vbroadcastss xmm1, dword ptr [rip + int_2403d0]
	vmulps xmm0, xmm0, xmm1
	vcmpltps xmm1, xmm0, xmm2
	vminps xmm0, xmm3, xmm0
	vblendvps xmm0, xmm0, xmm2, xmm1
	vmovlps qword ptr [rbp - 568], xmm0
.L17fa94:
	vmovss xmm0, dword ptr [rip + drone_int_240114]
	vbroadcastss xmm1, dword ptr [rip + int_2402b4]
	vmovss xmm7, dword ptr [rip + int_240038]
	vmovss xmm10, dword ptr [rip + int_23fd10]
	mov rdi, qword ptr [rbp - 96]
	add r13, r15
	lea rax, [rip + drone_int_2d8048]
	xor ecx, ecx
	vdivss xmm0, xmm0, dword ptr [rbp - 80]
	vmovaps xmmword ptr [rbp - 272], xmm1
	vmovss dword ptr [rbp - 432], xmm0
	vmovss xmm0, dword ptr [rbp - 456]
	vxorps xmm0, xmm0, xmm1
.L17fae6:
	cmp rcx, 3
	je .L17fb0c
	vmovss xmm1, dword ptr [rax]
	add rax, 12
	vfmadd213ss xmm1, xmm0, dword ptr [rbp + 4*rcx - 568]
	vmovss dword ptr [rbp + 4*rcx - 568], xmm1
	inc rcx
	jmp .L17fae6
.L17fb0c:
	lea rax, [rbp - 496]
	vxorps xmm2, xmm2, xmm2
	vmovss xmm5, dword ptr [rdi + 116]
	vmovss xmm9, dword ptr [rip + drone_throttle_state]
	vmovss xmm3, dword ptr [rdi + 100]
	mov r8b, byte ptr [rip + drone_data_2d80d9]
	mov qword ptr [rbp - 784], r13
	vmovss xmm0, dword ptr [rax]
	mov al, byte ptr [rip + data_2d80d8]
	vmovss dword ptr [rbp - 304], xmm9
	vminss xmm1, xmm10, xmm0
	vcmpltss xmm0, xmm0, xmm2
	vmovss xmm2, dword ptr [rdi + 112]
	vandnps xmm8, xmm0, xmm1
	vmovss xmm0, dword ptr [rip + data_2d8070]
	vmovss xmm1, dword ptr [rdi + 108]
	vaddss xmm0, xmm0, dword ptr [rip + drone_data_2d8074]
	vmovaps xmmword ptr [rbp - 544], xmm8
	vaddss xmm0, xmm0, dword ptr [rip + drone_data_2d8078]
	vaddss xmm0, xmm0, dword ptr [rip + drone_data_2d807c]
	vaddss xmm2, xmm2, xmm2
	vmulss xmm4, xmm2, dword ptr [rdi + 124]
	vmulss xmm0, xmm0, xmm7
	vdivss xmm6, xmm0, xmm5
	vdivss xmm0, xmm5, dword ptr [rip + drone_int_240114]
	vdivss xmm5, xmm5, dword ptr [rdi + 96]
	vmovaps xmmword ptr [rbp - 736], xmm6
	vcmpltss xmm6, xmm6, dword ptr [rip + int_2402c0]
	test al, al
	je .L17fbf0
	test r8b, r8b
	setne r15b
	vucomiss xmm8, dword ptr [rip + int_2403e8]
	seta dl
	or r15b, dl
	vucomiss xmm8, xmm7
	setbe sil
	seta cl
	and sil, dl
	cmp sil, 1
	jne .L17fbf5
	cmp byte ptr [rip + data_2d80da], 0
	sete cl
	jmp .L17fbf5
.L17fbf0:
	xor r15d, r15d
	xor ecx, ecx
.L17fbf5:
	vmovss xmm8, dword ptr [rip + int_240034]
	vmovaps xmm11, xmmword ptr [rbp - 736]
	vbroadcastss xmm9, dword ptr [rip + int_2402c0]
	vmovss xmm12, dword ptr [rbp - 432]
	or r8b, cl
	lea rbx, [rdi + 124]
	lea r13, [rdi + 88]
	xor r14d, r14d
	and r8b, al
	movzx eax, r15b
	mov byte ptr [rbp - 552], r8b
	mov byte ptr [rip + drone_data_2d80d9], r8b
	vminss xmm8, xmm8, xmm11
	vmulss xmm7, xmm12, xmm12
	vblendvps xmm6, xmm8, xmm9, xmm6
	vmovaps xmm9, xmmword ptr [rbp - 752]
	vmulss xmm8, xmm4, xmm6
	vdivss xmm7, xmm7, xmm3
	vdivss xmm8, xmm8, xmm12
	vfmadd213ss xmm8, xmm3, xmm5
	vminss xmm3, xmm10, xmm11
	vcmpltss xmm5, xmm11, xmm9
	vblendvps xmm3, xmm3, xmm9, xmm5
	vmulss xmm3, xmm4, xmm3
	vdivss xmm0, xmm3, xmm0
	vaddss xmm0, xmm7, xmm0
	vdivss xmm0, xmm1, xmm0
	vmulss xmm1, xmm2, xmm6
	vmulss xmm1, xmm1, dword ptr [rbp - 304]
	vmovss xmm2, dword ptr [rip + drone_int_23fce8]
	vdivss xmm4, xmm2, xmm0
	vdivss xmm5, xmm1, xmm8
	vcvtsi2ss xmm6, xmm1, eax
	lea rax, [rdi + 92]
	mov qword ptr [rbp - 640], rax
	vmovss dword ptr [rbp - 100], xmm6
	vmovss dword ptr [rbp - 336], xmm4
	vmovss dword ptr [rbp - 256], xmm5
.L17fcc5:
	cmp r14, 3
	je .L17fee7
	vmovss xmm7, dword ptr [rbp + 4*r14 - 568]
	vmovss xmm8, dword ptr [r12 + 4*r14 + 76]
	xor eax, eax
	cmp r14, 2
	lea rcx, [rip + data_243cb0]
	vxorps xmm0, xmm0, xmm0
	sete al
	cmp byte ptr [rip + drone_data_2d80d9], 0
	vmovss xmm3, dword ptr [rcx + 4*rax]
	setne al
	and al, r15b
	vsubss xmm9, xmm7, xmm8
	cmp al, 1
	jne .L17fdd5
	vmovss xmm0, dword ptr [r12 + 4*r14 + 120]
	vmovss dword ptr [rbp - 80], xmm7
	vmovss dword ptr [rbp - 144], xmm8
	vmovaps xmmword ptr [rbp - 208], xmm9
	vmovss dword ptr [rbp - 192], xmm3
	vmovss dword ptr [rbp - 240], xmm0
	vmovaps xmm0, xmm9
	call absolute_value_drone
	vmovss xmm10, dword ptr [rip + int_23fd10]
	vmovaps xmm9, xmmword ptr [rbp - 208]
	vmovss xmm4, dword ptr [rbp - 336]
	vmovss xmm3, dword ptr [rbp - 192]
	vmovss xmm1, dword ptr [rip + int_240a60]
	vbroadcastss xmm2, dword ptr [rip + int_2404f0]
	vmovss xmm8, dword ptr [rbp - 144]
	vmovss xmm7, dword ptr [rbp - 80]
	vmovss xmm6, dword ptr [rbp - 100]
	vmovss xmm5, dword ptr [rbp - 256]
	mov rdi, qword ptr [rbp - 96]
	vcmpltss xmm0, xmm0, xmm10
	vandps xmm0, xmm9, xmm0
	vmulss xmm0, xmm4, xmm0
	vmulss xmm0, xmm3, xmm0
	vmulss xmm0, xmm0, dword ptr [rip + int_23ffcc]
	vfmadd213ss xmm0, xmm1, dword ptr [rbp - 240]
	vmovss xmm1, dword ptr [rip + int_240238]
	vminss xmm1, xmm1, xmm0
	vcmpltss xmm0, xmm0, dword ptr [rip + int_2404f0]
	vblendvps xmm0, xmm1, xmm2, xmm0
.L17fdd5:
	vmovss dword ptr [r12 + 4*r14 + 120], xmm0
	vmovaps xmm2, xmm10
	vsubss xmm1, xmm8, dword ptr [r12 + 4*r14 + 132]
	vmulss xmm1, xmm1, dword ptr [rip + int_23fc34]
	cmp r14, 2
	jne .L17fdfc
	vxorps xmm2, xmm2, xmm2
.L17fdfc:
	vdivss xmm1, xmm1, dword ptr [rip + int_23fe94]
	vmulss xmm3, xmm4, xmm3
	vfmadd213ss xmm9, xmm3, xmm0
	vsubss xmm0, xmm7, dword ptr [r12 + 4*r14 + 144]
	vbroadcastss xmm3, dword ptr [rip + drone_int_23ffac]
	vmovss dword ptr [r12 + 4*r14 + 132], xmm8
	vmovss dword ptr [r12 + 4*r14 + 144], xmm7
	vfmadd213ss xmm1, xmm2, xmm9
	vmovss xmm2, dword ptr [rip + int_240a60]
	vdivss xmm0, xmm0, xmm2
	vmovss xmm2, dword ptr [rip + int_24076c]
	vminss xmm2, xmm2, xmm0
	vcmpltss xmm0, xmm0, dword ptr [rip + drone_int_23ffac]
	vblendvps xmm0, xmm2, xmm3, xmm0
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x71,0x99,0x05,0x73,0x01,0x0c,0x00
.else
	.byte 0xc4,0xe2,0x71,0x99,0x05,0xf9,0x01,0x0c,0x00
.endif
	cmp r14d, 1
	je .L17fe80
	mov rax, rbx
	test r14d, r14d
	jne .L17fe83
	mov rax, qword ptr [rbp - 640]
	jmp .L17fe83
.L17fe80:
	mov rax, r13
.L17fe83:
	vmovss xmm1, dword ptr [rip + int_24033c]
	xor ecx, ecx
	cmp r14, 2
	vmulss xmm1, xmm1, dword ptr [rdi + 4*r14 + 76]
	sete cl
	shl ecx, 2
	vmulss xmm1, xmm1, dword ptr [rax]
	lea rax, [rip + drone_data_243dd8]
	vmulss xmm1, xmm5, xmm1
	vdivss xmm0, xmm0, xmm1
	vmovss xmm1, dword ptr [rcx + rax]
	lea rax, [rip + drone_data_244868]
	vmovss xmm2, dword ptr [rcx + rax]
	vminss xmm2, xmm2, xmm0
	vcmpltss xmm0, xmm0, xmm1
	vblendvps xmm0, xmm2, xmm1, xmm0
	vmulss xmm0, xmm0, xmm6
	vmovss dword ptr [rbp + 4*r14 - 684], xmm0
	inc r14
	jmp .L17fcc5
.L17fee7:
	vmovss xmm0, dword ptr [rbp - 684]
	vbroadcastss xmm5, dword ptr [rip + int_2402b4]
	vmovss xmm1, dword ptr [rbp - 680]
	vmovss xmm4, dword ptr [rbp - 676]
	mov cl, byte ptr [rbp - 552]
	vxorps xmm11, xmm11, xmm11
	xor eax, eax
	vxorps xmm12, xmm12, xmm12
	vxorps xmm2, xmm0, xmm5
	vxorps xmm3, xmm1, xmm5
	vxorps xmm5, xmm4, xmm5
.L17ff26:
	cmp rax, 4
	je .L17ff82
	vmovaps xmm6, xmm0
	test al, 1
	je .L17ff38
	vmovaps xmm6, xmm2
.L17ff38:
	vmovaps xmm7, xmm3
	cmp rax, 2
	jb .L17ff46
	vmovaps xmm7, xmm1
.L17ff46:
	vmovaps xmm8, xmm4
	cmp rax, 3
	je .L17ff54
	vmovaps xmm8, xmm5
.L17ff54:
	vmovaps xmm9, xmm4
	test rax, rax
	je .L17ff62
	vmovaps xmm9, xmm8
.L17ff62:
	vaddss xmm6, xmm7, xmm6
	vaddss xmm6, xmm9, xmm6
	vmovss dword ptr [rbp + 4*rax - 384], xmm6
	vminss xmm12, xmm6, xmm12
	vmaxss xmm11, xmm6, xmm11
	inc rax
	jmp .L17ff26
.L17ff82:
	vsubss xmm0, xmm11, xmm12
	vbroadcastss xmm2, dword ptr [rip + int_23fd10]
	vdivss xmm1, xmm10, xmm0
	vcmpltss xmm0, xmm10, xmm0
	vblendvps xmm0, xmm2, xmm1, xmm0
	vmovaps xmmword ptr [rbp - 768], xmm0
	test cl, cl
	jne .L17ffbd
	vmovaps xmm0, xmmword ptr [rbp - 544]
	vucomiss xmm0, dword ptr [rip + int_240138]
	jbe .L17fff5
.L17ffbd:
	vxorps xmm0, xmm12, xmmword ptr [rbp - 272]
	vmovaps xmm1, xmmword ptr [rbp - 768]
	vmovaps xmm2, xmmword ptr [rbp - 544]
	vmulss xmm0, xmm1, xmm0
	vfnmadd213ss xmm1, xmm11, xmm10
	vminss xmm1, xmm1, xmm2
	vcmpltss xmm2, xmm2, xmm0
	vblendvps xmm0, xmm1, xmm0, xmm2
	vmovaps xmmword ptr [rbp - 544], xmm0
.L17fff5:
	vmovss xmm1, dword ptr [rdi + 148]
	vmovss xmm2, dword ptr [rdi + 152]
	mov ecx, dword ptr [rbp - 512]
	vmovss xmm0, dword ptr [rdi + 172]
	xor r14d, r14d
	vmovaps xmmword ptr [rbp - 512], xmm10
	vmovss dword ptr [rbp - 208], xmm11
	vmovaps xmmword ptr [rbp - 192], xmm12
	mov eax, ecx
	sar eax, 31
	andn eax, eax, ecx
	imul rbx, rax, 28
	mov qword ptr [rbp - 552], rax
	vmovss dword ptr [rbp - 392], xmm1
	vmovss xmm1, dword ptr [rdi + 156]
	vmovss dword ptr [rbp - 388], xmm2
	vmovsd xmm2, qword ptr [rip + drone_position_xy]
	vmovss dword ptr [rbp - 256], xmm0
	vmovss dword ptr [rbp - 100], xmm1
	vmovss xmm1, dword ptr [rip + drone_position_z]
	vmovaps xmmword ptr [rbp - 240], xmm2
	vmovss dword ptr [rbp - 336], xmm1
.L180088:
	cmp rbx, r14
	je .L1801c8
	mov r15, qword ptr [rbp - 520]
	vmovaps xmm1, xmmword ptr [rbp - 240]
	mov rax, qword ptr [rbp - 672]
	lea rdi, [rbp - 112]
	vmovsd xmm0, qword ptr [r15 + r14 - 24]
	lea rsi, [rax + r14]
	vsubps xmm0, xmm1, xmm0
	vmovaps xmmword ptr [rbp - 144], xmm0
	vmovlps qword ptr [rbp - 112], xmm0
	vmovss xmm0, dword ptr [rbp - 336]
	vsubss xmm0, xmm0, dword ptr [r15 + r14 - 16]
	vmovss dword ptr [rbp - 80], xmm0
	vmovss dword ptr [rbp - 104], xmm0
	call dot_product_18378e
	vmovss xmm1, dword ptr [r15 + r14 - 4]
	vucomiss xmm1, dword ptr [rip + int_24099c]
	jbe .L1801a7
	vmovss xmm10, dword ptr [rip + int_23fd10]
	vxorps xmm1, xmm1, xmm1
	vucomiss xmm0, xmm1
	jbe .L1801af
	vmovaps xmm2, xmmword ptr [rbp - 144]
	vmovss xmm3, dword ptr [rbp - 80]
	mov rax, qword ptr [rbp - 520]
	vmovss xmm11, dword ptr [rbp - 208]
	vmovaps xmm12, xmmword ptr [rbp - 192]
	vmulps xmm1, xmm2, xmm2
	vmovshdup xmm1, xmm1
	vfmadd231ss xmm1, xmm2, xmm2
	vfmadd213ss xmm3, xmm3, xmm1
	vmovss xmm1, dword ptr [rax + r14]
	vfnmadd231ss xmm3, xmm0, xmm0
	vmulss xmm1, xmm1, xmm1
	vucomiss xmm1, xmm3
	jbe .L1801bf
	vmulss xmm2, xmm0, dword ptr [rip + int_24033c]
	vmovss xmm1, dword ptr [r13]
	vbroadcastss xmm3, dword ptr [rip + int_23fd10]
	vmulss xmm1, xmm1, xmm1
	vmulss xmm0, xmm0, xmm2
	vxorps xmm2, xmm2, xmm2
	vdivss xmm0, xmm1, xmm0
	vmovss xmm1, dword ptr [rip + int_2407e0]
	vminss xmm1, xmm1, xmm0
	vcmpltss xmm0, xmm0, xmm2
	vaddss xmm1, xmm10, xmm1
	vblendvps xmm0, xmm1, xmm3, xmm0
	vmovaps xmmword ptr [rbp - 512], xmm0
	jmp .L1801bf
.L1801a7:
	vmovss xmm10, dword ptr [rip + int_23fd10]
.L1801af:
	vmovss xmm11, dword ptr [rbp - 208]
	vmovaps xmm12, xmmword ptr [rbp - 192]
.L1801bf:
	add r14, 28
	jmp .L180088
.L1801c8:
	vxorps xmm2, xmm2, xmm2
	vxorps xmm1, xmm1, xmm1
	vmovss dword ptr [rbp - 80], xmm1
	vcmpltss xmm0, xmm12, xmm2
	vcmpltss xmm1, xmm2, xmm11
	vorps xmm0, xmm1, xmm0
	vmovd eax, xmm0
	test al, 1
	jne .L1801f8
	vxorps xmm0, xmm0, xmm0
	vmovaps xmmword ptr [rbp - 768], xmm0
.L1801f8:
	vmovss xmm1, dword ptr [rbp - 312]
	vmovaps xmm0, xmmword ptr [rbp - 64]
	vmovss xmm3, dword ptr [rbp - 116]
	vmovss xmm2, dword ptr [rbp - 392]
	vmovaps xmm5, xmmword ptr [rbp - 736]
	vmovaps xmm4, xmmword ptr [rbp - 752]
	lea r14, [rip + data_2438c0]
	vxorps xmm0, xmm0, xmmword ptr [rbp - 272]
	vmulss xmm1, xmm1, xmm1
	vfmadd213ss xmm3, xmm3, xmm1
	vsubss xmm1, xmm0, xmm2
	vmovss xmm0, dword ptr [rbp - 388]
	vinsertps xmm1, xmm5, xmm1, 16
	vsubss xmm2, xmm0, xmm2
	vdivss xmm0, xmm3, dword ptr [rip + int_24014c]
	vinsertps xmm2, xmm4, xmm2, 16
	vdivps xmm1, xmm1, xmm2
	vxorps xmm2, xmm2, xmm2
	vcmpltps xmm2, xmm1, xmm2
	vshufps xmm2, xmm2, xmm2, 80
	vmovmskpd eax, xmm2
	vxorps xmm2, xmm2, xmm2
	test al, 2
	jne .L180284
	vmovshdup xmm2, xmm1
	vminss xmm2, xmm10, xmm2
.L180284:
	vxorps xmm3, xmm3, xmm3
	test al, 1
	jne .L180290
	vminss xmm3, xmm10, xmm1
.L180290:
	vaddss xmm0, xmm10, xmm0
	vmovss xmm1, dword ptr [rbp - 256]
	vdivss xmm1, xmm1, dword ptr [rbp - 304]
	vdivss xmm0, xmm2, xmm0
	vmulss xmm0, xmm0, dword ptr [rbp - 100]
	vmulss xmm0, xmm3, xmm0
	vmovss dword ptr [rbp - 144], xmm1
	vmovss dword ptr [rbp - 192], xmm0
	vmovaps xmm0, xmmword ptr [rbp - 64]
	call absolute_value_drone
	vmovss xmm7, dword ptr [rip + int_23fd10]
	vmovss xmm2, dword ptr [rbp - 192]
	vmovss dword ptr [rbp - 208], xmm0
	vmovaps xmm9, xmmword ptr [rbp - 544]
	mov rdx, qword ptr [rbp - 96]
	xor ebx, ebx
	vxorps xmm5, xmm5, xmm5
	vmovaps xmm0, xmm7
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x69,0xb9,0x05,0xde,0xfe,0x0b,0x00
.else
	.byte 0xc4,0xe2,0x69,0xb9,0x05,0x64,0xff,0x0b,0x00
.endif
	vmovss dword ptr [rbp - 392], xmm0
	vmulss xmm0, xmm2, dword ptr [rip + int_24091c]
	vxorps xmm2, xmm2, xmm2
	vmovss dword ptr [rbp - 388], xmm0
	vmovaps xmm0, xmmword ptr [rbp - 64]
	vmulss xmm0, xmm0, xmm0
	vmovss dword ptr [rbp - 588], xmm0
.L18032f:
	cmp rbx, 4
	je .L180653
	mov al, byte ptr [rip + data_2d80d8]
	vxorps xmm4, xmm4, xmm4
	vxorps xmm6, xmm6, xmm6
	vmovss dword ptr [rbp - 312], xmm0
	vmovaps xmmword ptr [rbp - 192], xmm2
	test al, al
	je .L180389
	vmovss xmm0, dword ptr [rbp + 4*rbx - 384]
	vbroadcastss xmm2, dword ptr [rip + int_2403dc]
	vfmadd132ss xmm0, xmm9, dword ptr [rbp - 768]
	vminss xmm1, xmm7, xmm0
	vcmpltss xmm0, xmm0, dword ptr [rip + int_2403dc]
	vblendvps xmm6, xmm1, xmm2, xmm0
.L180389:
	vmovss xmm0, dword ptr [r12 + 4*rbx + 88]
	vdivss xmm1, xmm0, dword ptr [rip + drone_int_240114]
	test al, al
	je .L1803d3
	vdivss xmm2, xmm0, dword ptr [rdx + 96]
	vmovss xmm3, dword ptr [rip + int_240554]
	vbroadcastss xmm4, dword ptr [rip + int_2404f0]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x49,0xbb,0x15,0xc9,0x7c,0x15,0x00
.else
	.byte 0xc4,0xe2,0x49,0xbb,0x15,0xd3,0x78,0x15,0x00
.endif
	vdivss xmm2, xmm2, dword ptr [rdx + 100]
	vminss xmm3, xmm3, xmm2
	vcmpltss xmm2, xmm2, dword ptr [rip + int_2404f0]
	vblendvps xmm4, xmm3, xmm4, xmm2
.L1803d3:
	vmovss xmm2, dword ptr [rdx + 116]
	vmovaps xmmword ptr [rbp - 240], xmm5
	vucomiss xmm1, xmm7
	vmovaps xmmword ptr [rbp - 256], xmm6
	vdivss xmm5, xmm0, xmm2
	vmulss xmm3, xmm5, dword ptr [rdx + 120]
	vmovss dword ptr [rbp - 116], xmm5
	vmovss dword ptr [rbp - 304], xmm3
	vmovss xmm3, dword ptr [rdx + 112]
	vmulss xmm3, xmm3, dword ptr [rdx + 124]
	vmulss xmm3, xmm5, xmm3
	vmulss xmm3, xmm5, xmm3
	vxorps xmm5, xmm5, xmm5
	jbe .L180427
	vmovss xmm1, dword ptr [rbp - 432]
	vmulss xmm5, xmm1, dword ptr [rdx + 104]
.L180427:
	vfmsub231ss xmm5, xmm4, dword ptr [rbp - 432]
	vmovaps xmmword ptr [rbp - 336], xmm4
	vsubss xmm1, xmm5, xmm3
	vdivss xmm1, xmm1, dword ptr [rdx + 108]
	vmovss xmm3, dword ptr [rip + int_240a60]
	vmovss dword ptr [rbp - 100], xmm5
	vmulss xmm1, xmm1, xmm3
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x71,0xb9,0x05,0xb9,0xfc,0x0b,0x00
.else
	.byte 0xc4,0xe2,0x71,0xb9,0x05,0x3f,0xfd,0x0b,0x00
.endif
	vmulss xmm1, xmm2, dword ptr [rip + int_23ff68]
	vxorps xmm2, xmm2, xmm2
	vminss xmm1, xmm1, xmm0
	vcmpltss xmm0, xmm0, xmm2
	vandnps xmm0, xmm0, xmm1
	vmovss dword ptr [r12 + 4*rbx + 88], xmm0
	call next_random_number
	vmovss xmm1, dword ptr [r12 + 4*rbx + 168]
	vmovss xmm2, dword ptr [rip + int_240a60]
	mov rdx, qword ptr [rbp - 96]
	vmovss xmm4, dword ptr [rbp - 116]
	vmovss xmm5, dword ptr [rbp - 208]
	vmovss xmm7, dword ptr [rip + int_23fd10]
	vxorps xmm6, xmm6, xmm6
	vmovaps xmm8, xmmword ptr [rbp - 64]
	vmovss xmm9, dword ptr [rbp - 304]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x71,0x9b,0x05,0x0b,0xff,0x0b,0x00
.else
	.byte 0xc4,0xe2,0x71,0x9b,0x05,0x91,0xff,0x0b,0x00
.endif
	vucomiss xmm8, xmm6
	vmulss xmm0, xmm0, xmm2
	vdivss xmm0, xmm0, dword ptr [rip + int_2403e0]
	vaddss xmm0, xmm1, xmm0
	vmovss dword ptr [r12 + 4*rbx + 168], xmm0
	vmovss xmm3, dword ptr [rdx + 112]
	vmovss xmm2, dword ptr [rdx + 120]
	vmulss xmm1, xmm4, xmm3
	vmulss xmm1, xmm4, xmm1
	vmulss xmm4, xmm2, dword ptr [rip + int_2400c8]
	vmulss xmm1, xmm1, dword ptr [rbp - 512]
	vdivss xmm4, xmm5, xmm4
	vaddss xmm4, xmm4, xmm7
	vminss xmm5, xmm7, xmm4
	vcmpltss xmm4, xmm4, xmm6
	vandnps xmm4, xmm4, xmm5
	vfmadd132ss xmm4, xmm7, dword ptr [rdx + 128]
	vmulss xmm1, xmm1, xmm4
	vmulss xmm4, xmm9, xmm9
	jbe .L18054c
	vmovss xmm5, dword ptr [rbp - 588]
	vcmpltss xmm6, xmm8, xmm9
	vdivss xmm5, xmm5, xmm4
	vsubss xmm5, xmm7, xmm5
	vandps xmm5, xmm6, xmm5
	vmulss xmm1, xmm5, xmm1
.L18054c:
	vucomiss xmm8, xmm9
	vmovaps xmm9, xmmword ptr [rbp - 544]
	vmovaps xmm5, xmmword ptr [rbp - 256]
	jbe .L180580
	vmulss xmm3, xmm3, dword ptr [rip + int_240848]
	vfmsub231ss xmm4, xmm8, xmm8
	vmulss xmm2, xmm2, xmm2
	vmulss xmm3, xmm4, xmm3
	vdivss xmm2, xmm3, xmm2
	vaddss xmm1, xmm1, xmm2
.L180580:
	mov rsi, qword ptr [rbp - 640]
	xor eax, eax
	cmp rbx, 3
	sete cl
	vmovss xmm2, dword ptr [rsi]
	test bl, 1
	je .L1805a6
	vbroadcastss xmm3, dword ptr [rip + int_2402b4]
	vxorps xmm2, xmm2, xmm3
.L1805a6:
	vmovss xmm3, dword ptr [r13]
	cmp rbx, 2
	jae .L1805bf
	vbroadcastss xmm4, dword ptr [rip + int_2402b4]
	vxorps xmm3, xmm3, xmm4
.L1805bf:
	vmovss xmm4, dword ptr [rbp - 388]
	vfmadd213ss xmm0, xmm4, dword ptr [rbp - 392]
	vmulss xmm1, xmm0, xmm1
	vmovaps xmm0, xmm1
	test rbx, rbx
	je .L1805e5
	vaddss xmm0, xmm1, dword ptr [rbp - 312]
.L1805e5:
	vmovaps xmm4, xmm7
	je .L1805f3
	mov al, cl
	vmovss xmm4, dword ptr [r14 + 4*rax]
.L1805f3:
	vmovaps xmm8, xmmword ptr [rbp - 336]
	vxorps xmm6, xmm6, xmm6
	inc rbx
	vmulss xmm5, xmm8, xmm5
	vcmpltss xmm6, xmm6, xmm8
	vandps xmm5, xmm6, xmm5
	vmovss xmm6, dword ptr [rbp - 144]
	vaddss xmm6, xmm6, xmm5
	vmovaps xmm5, xmmword ptr [rbp - 240]
	vmovss dword ptr [rbp - 144], xmm6
	vfmadd231ss xmm5, xmm1, xmm2
	vmovaps xmm2, xmmword ptr [rbp - 192]
	vfmadd231ss xmm2, xmm1, xmm3
	vmovss xmm3, dword ptr [rbp - 80]
	vfmadd231ss xmm3, xmm4, dword ptr [rbp - 100]
	vmovss dword ptr [rbp - 80], xmm3
	jmp .L18032f
.L180653:
	vmovss dword ptr [rbp - 592], xmm0
	vmovss dword ptr [rbp - 584], xmm5
	vmovss dword ptr [rbp - 580], xmm2
	vmovss xmm0, dword ptr [rbp - 80]
	vmovss xmm2, dword ptr [rip + int_240a60]
	vmovss xmm3, dword ptr [rbp - 144]
	vmovdqa xmm1, xmmword ptr [rbp - 912]
	xor eax, eax
	cmp byte ptr [rip + data_2d80d8], 0
	mov rdi, qword ptr [rbp - 784]
	sete al
	vmovss dword ptr [rbp - 576], xmm0
	vmulss xmm0, xmm3, xmm2
	vdivss xmm0, xmm0, dword ptr [rip + int_2404e4]
	vpinsrd xmm1, xmm1, eax, 1
	vpslld xmm1, xmm1, 31
	vpsrad xmm1, xmm1, 31
	vinsertps xmm0, xmm0, xmm2, 28
	vpandn xmm0, xmm1, xmm0
	vmovsd xmm1, qword ptr [rip + data_2d8088]
	vaddps xmm0, xmm0, xmm1
	vmovlps qword ptr [rip + data_2d8088], xmm0
	vmovss xmm1, dword ptr [rip + drone_data_2d8080]
	vsubss xmm2, xmm3, xmm1
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x71,0x99,0x15,0xf6,0xfc,0x0b,0x00
.else
	.byte 0xc4,0xe2,0x71,0x99,0x15,0x7c,0xfd,0x0b,0x00
.endif
	vmovss dword ptr [rip + drone_data_2d8080], xmm2
	vmovss dword ptr [rbp - 144], xmm2
	vdivss xmm0, xmm0, dword ptr [rdx + 164]
	vmovss xmm1, dword ptr [rdx + 160]
	vmovss dword ptr [rbp - 80], xmm1
	vsubss xmm0, xmm7, xmm0
	call interpolate_ten_point_curve
	mov rcx, qword ptr [rbp - 96]
	vmovss xmm1, dword ptr [rbp - 144]
	vmovss xmm2, dword ptr [rbp - 80]
	vmovaps xmm3, xmmword ptr [rbp - 64]
	xor ebx, ebx
	lea r15, [rbp - 812]
	lea r13, [rbp - 824]
	vmulss xmm1, xmm1, dword ptr [rcx + 168]
	vfmsub231ss xmm1, xmm2, xmm0
	vmulss xmm0, xmm2, dword ptr [rip + int_23ff68]
	vmulss xmm2, xmm2, dword ptr [rip + drone_int_23fc64]
	vminss xmm2, xmm2, xmm1
	vcmpltss xmm1, xmm1, xmm0
	vblendvps xmm0, xmm2, xmm0, xmm1
	vmovaps xmm1, xmmword ptr [rbp - 736]
	vmovss dword ptr [rip + drone_throttle_state], xmm0
	vxorps xmm1, xmm1, xmmword ptr [rbp - 272]
	vmovss xmm0, dword ptr [rcx + 72]
	vmulss xmm0, xmm0, dword ptr [rcx + 144]
	vmulss xmm0, xmm0, xmm1
	vdivss xmm0, xmm0, dword ptr [rbp - 752]
	vmovss dword ptr [rbp - 192], xmm0
.L1807ab:
	cmp rbx, 2
	je .L1807f2
	cmp rbx, 3
	je .L180831
	vmovss xmm0, dword ptr [rbp + 4*rbx - 696]
	vmulss xmm1, xmm0, dword ptr [rbp - 192]
	vmovss dword ptr [rbp - 144], xmm0
	vmovss dword ptr [rbp - 80], xmm1
	call absolute_value_drone
	vmovss xmm4, dword ptr [rbp - 144]
	vmovss xmm2, dword ptr [rbp - 80]
	vmovaps xmm3, xmmword ptr [rbp - 64]
	mov rcx, qword ptr [rbp - 96]
	jmp .L180806
.L1807f2:
	vmovss xmm2, dword ptr [rbp - 592]
	vmovss xmm0, dword ptr [rbp - 208]
	vmovaps xmm4, xmm3
.L180806:
	vmovss xmm1, dword ptr [rip + drone_int_23fce4]
	vmulss xmm1, xmm1, dword ptr [rcx + 4*rbx + 132]
	vmulss xmm0, xmm1, xmm0
	vfnmadd213ss xmm0, xmm4, xmm2
	vmovss dword ptr [rbp + 4*rbx - 600], xmm0
	inc rbx
	jmp .L1807ab
.L180831:
	vmovss xmm2, dword ptr [rbp - 592]
	vmovss xmm0, dword ptr [rbp - 600]
	vmovss xmm1, dword ptr [rbp - 596]
	xor eax, eax
	vmovss dword ptr [rbp - 512], xmm2
.L180853:
	cmp rax, 3
	je .L180910
	vmovss xmm2, dword ptr [rip + int_23fe0c]
	cmp rax, 2
	je .L18086f
	vxorps xmm2, xmm2, xmm2
.L18086f:
	vmulss xmm3, xmm1, dword ptr [r12 + 4*rax + 52]
	vmovss xmm4, dword ptr [rbp - 512]
	vmovss xmm5, dword ptr [rip + int_240a60]
	vfmadd231ss xmm3, xmm0, dword ptr [r12 + 4*rax + 40]
	vfmadd231ss xmm3, xmm4, dword ptr [r12 + 4*rax + 64]
	vdivss xmm3, xmm3, dword ptr [rcx + 72]
	vsubss xmm2, xmm3, xmm2
	vfmadd213ss xmm2, xmm5, dword ptr [r12 + 4*rax + 28]
	vmovss xmm3, dword ptr [rbp + 4*rax - 584]
	vmovss dword ptr [r12 + 4*rax + 28], xmm2
	vfmadd213ss xmm2, xmm5, dword ptr [r12 + 4*rax + 16]
	vmovss dword ptr [r12 + 4*rax + 16], xmm2
	vmovss xmm2, dword ptr [r12 + 4*rax + 76]
	vmulss xmm4, xmm2, dword ptr [rip + int_2400c8]
	vfmadd231ss xmm4, xmm3, dword ptr [rcx + 4*rax + 76]
	vfmadd213ss xmm4, xmm5, xmm2
	vmovss xmm2, dword ptr [rip + int_24025c]
	vcmpltss xmm3, xmm4, dword ptr [rip + int_240264]
	vbroadcastss xmm5, dword ptr [rip + int_240264]
	vminss xmm2, xmm2, xmm4
	vblendvps xmm2, xmm2, xmm5, xmm3
	vmovss dword ptr [r12 + 4*rax + 76], xmm2
	inc rax
	jmp .L180853
.L180910:
	vmovss xmm0, dword ptr [rip + drone_motor_state]
	vmovss xmm1, dword ptr [rip + drone_data_2d8068]
	vmovss xmm2, dword ptr [rip + drone_data_2d806c]
	xor eax, eax
.L18092a:
	cmp rax, 3
	je .L18095f
	vmulss xmm3, xmm1, dword ptr [r12 + 4*rax + 52]
	vmovss xmm4, dword ptr [rip + int_240a60]
	vfmadd231ss xmm3, xmm0, dword ptr [r12 + 4*rax + 40]
	vfmadd231ss xmm3, xmm2, dword ptr [r12 + 4*rax + 64]
	vmulss xmm3, xmm3, xmm4
	vmovss dword ptr [rbp + 4*rax - 824], xmm3
	inc rax
	jmp .L18092a
.L18095f:
	lea rbx, [rip + drone_angle_values]
	push 1
	pop r14
.L18096a:
	cmp r14, 3
	je .L1809ad
	imul rax, r14, 12
	mov rdi, r15
	mov rsi, r13
	lea rdx, [rax + r12 + 40]
	call cross_product_drone
	xor eax, eax
.L180986:
	cmp rax, 3
	je .L1809a4
	vmovss xmm0, dword ptr [rbp + 4*rax - 812]
	vaddss xmm0, xmm0, dword ptr [rbx + 4*rax]
	vmovss dword ptr [rbx + 4*rax], xmm0
	inc rax
	jmp .L180986
.L1809a4:
	inc r14
	add rbx, 12
	jmp .L18096a
.L1809ad:
	lea r15, [rip + drone_data_2d8058]
	mov rdi, r15
	call normalize_drone_vector
	lea r14, [rip + drone_forward_vector]
	lea rbx, [rip + drone_angle_values]
	mov rdx, r15
	mov rdi, r14
	mov rsi, rbx
	call cross_product_drone
	mov rdi, r14
	call normalize_drone_vector
	mov rdi, rbx
	mov rsi, r15
	mov rdx, r14
	call cross_product_drone
	mov rcx, qword ptr [rbp - 96]
	vbroadcastss xmm1, dword ptr [rip + int_2405d8]
	vmovss xmm3, dword ptr [rbp - 316]
	mov rbx, qword ptr [rbp - 672]
	mov r13, qword ptr [rbp - 176]
	xor eax, eax
	xor edx, edx
	mov qword ptr [rbp - 544], 0
	vmovsd xmm0, qword ptr [rcx + 88]
	mov byte ptr [rip + data_2d80da], 0
	vmulps xmm0, xmm0, xmm1
	vmovaps xmmword ptr [rbp - 208], xmm0
	vxorps xmm0, xmm0, xmmword ptr [rbp - 272]
	vmovaps xmmword ptr [rbp - 192], xmm0
.L180a48:
	cmp rdx, qword ptr [rbp - 552]
	je .L180fa7
	mov qword ptr [rbp - 432], rax
	imul rax, rdx, 28
	mov rcx, qword ptr [rbp - 176]
	lea rdi, [rip + drone_velocity_xy]
	mov qword ptr [rbp - 312], rdx
	lea rsi, [rcx + rax + 12]
	lea r15, [rcx + rax]
	mov qword ptr [rbp - 144], rsi
	call dot_product_18378e
	mov rcx, qword ptr [rbp - 96]
	mov rax, r15
	lea r14, [rip + drone_forward_vector]
	vxorps xmm1, xmm1, xmm1
	xor r15d, r15d
	vmovaps xmmword ptr [rbp - 640], xmm0
	mov dword ptr [rbp - 304], 0
	mov qword ptr [rbp - 80], rax
.L180ab5:
	cmp r15d, 8
	je .L180eda
	vmovss dword ptr [rbp - 64], xmm1
	vpbroadcastq xmm1, qword ptr [rip + drone_long_243958]
	vmovd xmm0, r15d
	vpbroadcastd xmm0, xmm0
	vpand xmm0, xmm0, xmm1
	vpcmpeqd xmm0, xmm0, xmm1
	vmovaps xmm1, xmmword ptr [rbp - 192]
	vblendvps xmm0, xmm1, xmmword ptr [rbp - 208], xmm0
	vmovlps qword ptr [rbp - 112], xmm0
	vmovss xmm1, dword ptr [rcx + 180]
	cmp r15d, 4
	jae .L180b0c
	vxorps xmm1, xmm1, xmmword ptr [rbp - 272]
.L180b0c:
	vmovshdup xmm2, xmm0
	xor eax, eax
	vmovss dword ptr [rbp - 104], xmm1
.L180b17:
	cmp rax, 3
	je .L180b4e
	vmulss xmm3, xmm2, dword ptr [r12 + 4*rax + 52]
	vfmadd231ss xmm3, xmm0, dword ptr [r12 + 4*rax + 40]
	vfmadd231ss xmm3, xmm1, dword ptr [r12 + 4*rax + 64]
	vaddss xmm3, xmm3, dword ptr [r12 + 4*rax + 16]
	vsubss xmm3, xmm3, dword ptr [r13 + 4*rax]
	vmovss dword ptr [rbp + 4*rax - 224], xmm3
	inc rax
	jmp .L180b17
.L180b4e:
	mov rsi, qword ptr [rbp - 144]
	lea rdi, [rbp - 224]
	call dot_product_18378e
	vmovaps xmm2, xmm0
	vxorps xmm0, xmm0, xmm0
	vucomiss xmm2, xmm0
	jae .L180c3d
	vmovss xmm0, dword ptr [rip + int_24022c]
	mov rcx, qword ptr [rbp - 96]
	mov rax, qword ptr [rbp - 80]
	vucomiss xmm0, xmm2
	ja .L180c45
	vmovss xmm1, dword ptr [rbp - 220]
	vmovss xmm0, dword ptr [rbp - 224]
	vmovss xmm3, dword ptr [rbp - 216]
	vmulss xmm1, xmm1, xmm1
	vfmadd231ss xmm1, xmm0, xmm0
	vfmadd213ss xmm3, xmm3, xmm1
	vmovss xmm1, dword ptr [rax + 24]
	vfnmadd231ss xmm3, xmm2, xmm2
	vmulss xmm1, xmm1, xmm1
	vucomiss xmm3, xmm1
	ja .L180c45
	vmovss xmm0, dword ptr [rax + 20]
	lea rdi, [rbp - 404]
	lea rsi, [rip + drone_motor_state]
	lea rdx, [rbp - 112]
	vmovss dword ptr [rbp - 256], xmm2
	vmovss dword ptr [rbp - 240], xmm0
	call cross_product_drone
	vmovss xmm0, dword ptr [rbp - 404]
	vmovss xmm1, dword ptr [rbp - 400]
	vmovss xmm2, dword ptr [rbp - 396]
	push -3
	pop rax
.L180c0e:
	test rax, rax
	je .L180c4f
	vmovss xmm3, dword ptr [r12 + 4*rax + 52]
	vfmadd213ss xmm3, xmm0, dword ptr [r12 + 4*rax + 40]
	vfmadd231ss xmm3, xmm1, dword ptr [r12 + 4*rax + 64]
	vfmadd231ss xmm3, xmm2, dword ptr [r12 + 4*rax + 76]
	vmovss dword ptr [rbp + 4*rax - 404], xmm3
	inc rax
	jmp .L180c0e
.L180c3d:
	mov rcx, qword ptr [rbp - 96]
	mov rax, qword ptr [rbp - 80]
.L180c45:
	vmovss xmm1, dword ptr [rbp - 64]
	jmp .L180ed2
.L180c4f:
	vmovss xmm0, dword ptr [rbp - 240]
	mov dword ptr [rbp - 240], r15d
	mov r15, qword ptr [rbp - 144]
	lea rdi, [rbp - 416]
	vucomiss xmm0, dword ptr [rip + int_24099c]
	mov rsi, r15
	seta byte ptr [rbp - 100]
	call dot_product_18378e
	mov rdi, r15
	mov rsi, r14
	vmovaps xmmword ptr [rbp - 336], xmm0
	call dot_product_18378e
	mov rdi, r15
	lea rsi, [rip + drone_angle_values]
	vmovss dword ptr [rbp - 708], xmm0
	call dot_product_18378e
	mov rdi, r15
	mov r15d, dword ptr [rbp - 240]
	lea rsi, [rip + drone_data_2d8058]
	vmovss dword ptr [rbp - 704], xmm0
	call dot_product_18378e
	vmovaps xmm1, xmmword ptr [rbp - 336]
	vmovss dword ptr [rbp - 700], xmm0
	vxorps xmm0, xmm0, xmm0
	vucomiss xmm1, xmm0
	jae .L180eac
	lea rdi, [rbp - 612]
	lea rsi, [rbp - 112]
	lea rdx, [rbp - 708]
	call cross_product_drone
	mov rax, qword ptr [rbp - 96]
	vmovaps xmm9, xmmword ptr [rbp - 336]
	vmovss xmm5, dword ptr [rbp - 612]
	vmovss xmm3, dword ptr [rbp - 608]
	vmovss xmm2, dword ptr [rbp - 604]
	vmovss xmm8, dword ptr [rip + int_23fd10]
	vxorps xmm6, xmm9, xmmword ptr [rbp - 272]
	vmovss xmm4, dword ptr [rax + 72]
	vmovss xmm0, dword ptr [rax + 76]
	vmovss xmm1, dword ptr [rax + 80]
	vmovss xmm10, dword ptr [rax + 84]
	xor eax, eax
.L180d47:
	cmp rax, 3
	je .L180d6a
	vmovss xmm7, dword ptr [rbx + 4*rax]
	vfmadd213ss xmm7, xmm6, dword ptr [rbp + 4*rax - 416]
	vmovss dword ptr [rbp + 4*rax - 652], xmm7
	inc rax
	jmp .L180d47
.L180d6a:
	vdivss xmm4, xmm8, xmm4
	vmulss xmm5, xmm5, xmm5
	vmulss xmm3, xmm3, xmm3
	lea rdi, [rbp - 652]
	vfmadd213ss xmm0, xmm5, xmm4
	vfmadd213ss xmm1, xmm3, xmm0
	vmulss xmm0, xmm2, xmm2
	vbroadcastss xmm3, dword ptr [rip + int_23ffc8]
	vbroadcastss xmm2, dword ptr [rip + int_240584]
	vfmadd213ss xmm10, xmm0, xmm1
	vcmpltss xmm0, xmm9, dword ptr [rip + int_240848]
	vmovss dword ptr [rbp - 116], xmm10
	vblendvps xmm0, xmm3, xmm2, xmm0
	vmulss xmm0, xmm9, xmm0
	vdivss xmm0, xmm0, xmm10
	vmovss dword ptr [rbp - 336], xmm0
	call normalize_drone_vector
	vdivss xmm0, xmm0, dword ptr [rbp - 116]
	vmovss xmm3, dword ptr [rbp - 336]
	mov rcx, qword ptr [rbp - 96]
	vxorps xmm2, xmm2, xmm2
	xor eax, eax
	vmulss xmm1, xmm3, dword ptr [rip + int_2408c0]
	vminss xmm1, xmm1, xmm0
	vcmpltss xmm0, xmm0, xmm2
	vandnps xmm0, xmm0, xmm1
.L180df8:
	cmp rax, 3
	je .L180e2e
	vmulss xmm1, xmm0, dword ptr [rbp + 4*rax - 652]
	vfmsub231ss xmm1, xmm3, dword ptr [rbx + 4*rax]
	vmovss dword ptr [rbp + 4*rax - 652], xmm1
	vdivss xmm1, xmm1, dword ptr [rcx + 72]
	vaddss xmm1, xmm1, dword ptr [r12 + 4*rax + 28]
	vmovss dword ptr [r12 + 4*rax + 28], xmm1
	inc rax
	jmp .L180df8
.L180e2e:
	xor r15d, r15d
.L180e31:
	cmp r15, 3
	je .L180e59
	lea rdi, [rbp - 652]
	mov rsi, r14
	call dot_product_18378e
	vmovss dword ptr [rbp + 4*r15 - 848], xmm0
	inc r15
	add r14, 12
	jmp .L180e31
.L180e59:
	lea rdi, [rbp - 612]
	lea rsi, [rbp - 112]
	lea rdx, [rbp - 848]
	call cross_product_drone
	mov rcx, qword ptr [rbp - 96]
	mov r15d, dword ptr [rbp - 240]
	xor eax, eax
	lea r14, [rip + drone_forward_vector]
.L180e84:
	cmp rax, 3
	je .L180eac
	vmovss xmm0, dword ptr [rbp + 4*rax - 612]
	vmovss xmm1, dword ptr [rcx + 4*rax + 76]
	vfmadd213ss xmm1, xmm0, dword ptr [r12 + 4*rax + 76]
	vmovss dword ptr [r12 + 4*rax + 76], xmm1
	inc rax
	jmp .L180e84
.L180eac:
	vmovss xmm1, dword ptr [rbp - 64]
	vmovss xmm0, dword ptr [rbp - 256]
	mov cl, byte ptr [rbp - 100]
	xor eax, eax
	mov al, cl
	mov rcx, qword ptr [rbp - 96]
	add dword ptr [rbp - 304], eax
	mov rax, qword ptr [rbp - 80]
	vminss xmm1, xmm0, xmm1
.L180ed2:
	inc r15d
	jmp .L180ab5
.L180eda:
	vmovss xmm3, dword ptr [rbp - 316]
	vxorps xmm0, xmm0, xmm0
	mov rdx, qword ptr [rbp - 312]
	vucomiss xmm0, xmm1
	jbe .L180f85
	vbroadcastss xmm2, dword ptr [rip + int_2402b4]
	vmovss xmm4, dword ptr [rip + int_23fd10]
	mov rsi, qword ptr [rbp - 544]
	vxorps xmm0, xmm2, xmmword ptr [rbp - 640]
	vmaxss xmm0, xmm0, dword ptr [rip + drone_peak_impact_value]
	vmovss dword ptr [rip + drone_peak_impact_value], xmm0
	vmovss xmm0, dword ptr [rax + 20]
	vucomiss xmm0, dword ptr [rip + int_240138]
	vmovaps xmm0, xmm1
	vaddss xmm1, xmm1, dword ptr [rip + int_2400fc]
	vcmpltss xmm0, xmm0, dword ptr [rip + drone_int_23fcec]
	vandps xmm0, xmm0, xmm4
	seta al
	vxorps xmm1, xmm1, xmm2
	or sil, al
	xor eax, eax
	mov qword ptr [rbp - 544], rsi
	mov byte ptr [rip + data_2d80da], sil
.L180f67:
	cmp rax, 3
	je .L180f85
	vmulss xmm2, xmm1, dword ptr [rbx + 4*rax]
	vfmadd213ss xmm2, xmm0, dword ptr [r12 + 4*rax + 16]
	vmovss dword ptr [r12 + 4*rax + 16], xmm2
	inc rax
	jmp .L180f67
.L180f85:
	mov rax, qword ptr [rbp - 432]
	mov esi, dword ptr [rbp - 304]
	cmp esi, eax
	cmovg eax, esi
	inc rdx
	add r13, 28
	add rbx, 28
	jmp .L180a48
.L180fa7:
	lea rbx, [rip + drone_data_243800]
	cmp eax, 2
	jle .L181039
	vmovss xmm0, dword ptr [rip + int_240138]
	vmulss xmm0, xmm0, dword ptr [rcx + 72]
	vmulss xmm0, xmm0, dword ptr [rip + int_23fe0c]
	vucomiss xmm0, dword ptr [rbp - 512]
	jbe .L181039
	lea rdi, [rip + drone_velocity_xy]
	mov rsi, rdi
	call dot_product_18378e
	vmovss xmm1, dword ptr [rip + int_2403c8]
	vmovss xmm3, dword ptr [rbp - 316]
	vucomiss xmm1, xmm0
	jbe .L181039
	lea rdi, [rip + drone_motor_state]
	mov rsi, rdi
	call dot_product_18378e
	vmovss xmm1, dword ptr [rip + int_240138]
	vmovss xmm3, dword ptr [rbp - 316]
	vucomiss xmm1, xmm0
	jbe .L181039
	xor eax, eax
.L181022:
	cmp rax, 3
	je .L181039
	and dword ptr [r12 + 4*rax + 76], 0
	and dword ptr [r12 + 4*rax + 28], 0
	inc rax
	jmp .L181022
.L181039:
	vaddss xmm3, xmm3, dword ptr [rip + int_23fe94]
	jmp .L17f65f
.L181046:
	vmovss xmm0, dword ptr [rip + drone_peak_impact_value]
	vucomiss xmm0, dword ptr [rip + int_2403d0]
	jbe .L181076
	cmp byte ptr [rip + data_2d80d8], 0
	je .L181076
	mov byte ptr [rip + data_2d80d8], 0
	mov byte ptr [rip + data_2d80db], 1
	and dword ptr [rip + int_2d8640], 0
.L181076:
	vmovaps xmm1, xmmword ptr [rbp - 160]
	vxorps xmm0, xmm0, xmm0
	vucomiss xmm1, xmm0
	jbe .L181451
	cmp dword ptr [rip + int_2cb4c4], 0
	je .L181451
	cmp dword ptr [rip + int_2d8640], 0
	jne .L181451
	vmovss xmm0, dword ptr [rbp - 496]
	mov rbx, qword ptr [rip + fpv_drone_data]
	lea rdi, [rip + drone_velocity_xy]
	mov rsi, rdi
	mov r15d, dword ptr [rbx + 32]
	vmovss dword ptr [rbp - 100], xmm0
	mov r14d, dword ptr [rip + drone_mode_index]
	vmovss xmm0, dword ptr [rip + drone_hud_distance_value]
	vmovss dword ptr [rbp - 336], xmm0
	vmovss xmm0, dword ptr [rip + drone_position_z]
	vmovaps xmmword ptr [rbp - 192], xmm0
	vzeroupper
	call dot_product_18378e
	vmovaps xmm4, xmm0
	vmovss xmm0, dword ptr [rip + drone_velocity_xy]
	vmovaps xmm3, xmmword ptr [rbp - 160]
	xor eax, eax
	vmovss dword ptr [rbp - 64], xmm0
	vmovss xmm0, dword ptr [rip + data_2d8038]
	vmovss dword ptr [rbp - 96], xmm0
	vaddss xmm0, xmm3, dword ptr [rip + drone_flight_clock]
	vmovss dword ptr [rip + drone_flight_clock], xmm0
	vmovss xmm0, dword ptr [rip + int_2d8850]
	vsubss xmm1, xmm0, xmm3
	vmovss xmm0, dword ptr [rip + int_23fd10]
	vminss xmm2, xmm0, xmm1
	vxorps xmm0, xmm0, xmm0
	vcmpltss xmm1, xmm1, xmm0
	vandnps xmm1, xmm1, xmm2
	vmovss dword ptr [rip + int_2d8850], xmm1
	vaddss xmm1, xmm3, dword ptr [rip + int_2d8854]
	vmovss dword ptr [rip + int_2d8854], xmm1
.L18116c:
	cmp rax, 9
	je .L1811a8
	vmovss xmm1, dword ptr [r12 + 4*rax + 1744]
	vmovss xmm2, dword ptr [rip + int_2403d0]
	vsubss xmm1, xmm1, dword ptr [rbp - 160]
	vminss xmm2, xmm2, xmm1
	vcmpltss xmm1, xmm1, xmm0
	vandnps xmm1, xmm1, xmm2
	vmovss dword ptr [r12 + 4*rax + 1744], xmm1
	inc rax
	jmp .L18116c
.L1811a8:
	mov eax, dword ptr [rip + drone_trick_count]
	test eax, eax
	je .L1811f5
	cmp byte ptr [rip + drone_byte_2d8858], 0
	jne .L1811f5
	vmovss xmm0, dword ptr [rip + drone_combo_time_left]
	vxorps xmm1, xmm1, xmm1
	vsubss xmm0, xmm0, dword ptr [rbp - 160]
	vucomiss xmm1, xmm0
	vmovss dword ptr [rip + drone_combo_time_left], xmm0
	jb .L1811f5
	push 2
	pop rdi
	vmovss dword ptr [rbp - 80], xmm4
	call finish_trick_combo
	vmovss xmm4, dword ptr [rbp - 80]
	mov eax, dword ptr [rip + drone_trick_count]
.L1811f5:
	test eax, eax
	jne .L18122b
	cmp dword ptr [rip + drone_combo_state], 2
	jl .L18122b
	vmovss xmm0, dword ptr [rip + drone_combo_message_time]
	vxorps xmm1, xmm1, xmm1
	vsubss xmm0, xmm0, dword ptr [rbp - 160]
	vucomiss xmm1, xmm0
	vmovss dword ptr [rip + drone_combo_message_time], xmm0
	jb .L18122b
	and dword ptr [rip + drone_combo_state], 0
.L18122b:
	mov cl, byte ptr [rip + data_2d80db]
	mov dl, byte ptr [rip + drone_byte_2d8859]
	test cl, cl
	jne .L1812af
	cmp byte ptr [rip + data_2d80d8], 0
	je .L1812af
	cmp byte ptr [rip + data_2d80da], 0
	jne .L1812af
	vsqrtss xmm3, xmm4, xmm4
	test dl, dl
	jne .L181277
	vbroadcastss xmm0, dword ptr [rip + int_2403d0]
	mov byte ptr [rip + drone_byte_2d8859], 1
	vinsertps xmm0, xmm0, dword ptr [rbp - 192], 16
	vmovlps qword ptr [rip + drone_long_2d86a8], xmm0
.L181277:
	mov rcx, qword ptr [rbp - 176]
	vmovss xmm1, dword ptr [rip + int_23fd18]
	vmovss xmm0, dword ptr [rcx + 580]
	vcmpltss xmm2, xmm0, dword ptr [rip + int_23ff68]
	vcmpltss xmm1, xmm1, xmm3
	vandps xmm1, xmm2, xmm1
	vmovd ecx, xmm1
	test cl, 1
	jne .L1812f9
	vxorps xmm1, xmm1, xmm1
	jmp .L181309
.L1812af:
	test dl, dl
	je .L1812c8
	cmp cl, 1
	push 3
	pop rdi
	sbb edi, 0
	call finish_trick_combo
	mov byte ptr [rip + drone_byte_2d8859], 0
.L1812c8:
	mov byte ptr [rip + drone_byte_2d8858], 0
	and dword ptr [rip + drone_int_2d86d4], 0
	and dword ptr [rip + drone_int_2d86a0], 0
	and dword ptr [rip + drone_int_2d8698], 0
	and qword ptr [rip + drone_long_2d86b0], 0
	and qword ptr [rip + drone_data_2d8690], 0
	jmp .L181444
.L1812f9:
	vmovaps xmm1, xmmword ptr [rbp - 160]
	vaddss xmm1, xmm1, dword ptr [rip + drone_data_2d86b4]
.L181309:
	add rbx, r15
	vucomiss xmm1, dword ptr [rip + int_2407e0]
	vmovss dword ptr [rip + drone_data_2d86b4], xmm1
	vmovss dword ptr [rbp - 240], xmm3
	jae .L181332
	mov byte ptr [rip + drone_byte_2d8858], 0
	jmp .L1813b3
.L181332:
	cmp byte ptr [rip + drone_byte_2d8858], 0
	jne .L18136d
	mov byte ptr [rip + drone_byte_2d8858], 1
	push 8
	pop rsi
	mov rdi, rbx
	vmovaps xmm1, xmm3
	call record_drone_trick
	movsxd rax, dword ptr [rip + drone_trick_count]
	vmovss xmm3, dword ptr [rbp - 240]
	imul rcx, rax, 12
	and dword ptr [rcx + r12 + 1772], 0
.L18136d:
	mov ecx, eax
	inc eax
	imul rcx, rcx, 12
	lea rcx, [rcx + r12 + 1784]
.L18137d:
	dec eax
	test eax, eax
	jle .L1813a9
	cmp byte ptr [rcx - 16], 8
	lea rdx, [rcx - 12]
	mov rcx, rdx
	jne .L18137d
	vmovss xmm0, dword ptr [rip + int_2400c4]
	vmovaps xmm1, xmmword ptr [rbp - 160]
	vfmadd213ss xmm0, xmm1, dword ptr [rdx]
	vmovss dword ptr [rdx], xmm0
.L1813a9:
	mov dword ptr [rip + drone_combo_time_left], 1077936128
.L1813b3:
	mov rax, qword ptr [rbp - 176]
	cmp dword ptr [rax + 588], 0
	je .L181409
	vucomiss xmm3, dword ptr [rip + int_2405d4]
	jbe .L181409
	vmovss xmm0, dword ptr [rip + drone_int_2d86f8]
	vxorps xmm1, xmm1, xmm1
	vucomiss xmm0, xmm1
	jne .L181409
	jp .L181409
	mov rax, qword ptr [rbp - 176]
	vmovss xmm0, dword ptr [rax + 580]
	push 9
	pop rsi
	mov rdi, rbx
	vmovaps xmm1, xmm3
	call record_drone_trick
	mov dword ptr [rip + drone_int_2d86f8], 1073741824
.L181409:
	vmovaps xmm0, xmmword ptr [rbp - 160]
	vmovss xmm1, dword ptr [rbp - 336]
	vaddss xmm0, xmm0, dword ptr [rip + drone_int_2d86b8]
	vcmpltss xmm1, xmm1, dword ptr [rip + int_23fd10]
	vandps xmm0, xmm1, xmm0
	vucomiss xmm0, dword ptr [rip + int_2402c0]
	vmovss dword ptr [rip + drone_int_2d86b8], xmm0
	jbe .L181837
.L181444:
	vmovaps xmm0, xmmword ptr [rbp - 192]
	call reset_motor_state
.L181451:
	mov eax, dword ptr [rip + drone_mode_index]
	cmp eax, -20
	jl .L181476
	vmovss xmm1, dword ptr [rip + int_240824]
	vcvtsi2ss xmm0, xmm15, eax
	vminss xmm0, xmm1, xmm0
	vdivss xmm0, xmm0, dword ptr [rip + int_240344]
	jmp .L18147e
.L181476:
	vmovss xmm0, dword ptr [rip + int_23fe54]
.L18147e:
	vmovss dword ptr [rbp - 96], xmm0
	vzeroupper
	call sine_approximation
	vmovss dword ptr [rbp - 64], xmm0
	vmovss xmm0, dword ptr [rip + int_240348]
	vsubss xmm0, xmm0, dword ptr [rbp - 96]
	call sine_approximation
	vmovss dword ptr [rbp - 96], xmm0
	vmovss xmm0, dword ptr [rip + data_2d8104]
	vmovss dword ptr [rbp - 80], xmm0
	call absolute_value_drone
	vmulss xmm1, xmm0, dword ptr [rbp - 80]
	vmovaps xmm0, xmmword ptr [rbp - 160]
	vmovss xmm2, dword ptr [rip + drone_int_2d8144]
	vmovss xmm3, dword ptr [rip + int_23fd10]
	vxorps xmm4, xmm4, xmm4
	cmp dword ptr [rbp - 276], 2
	vmulss xmm0, xmm0, dword ptr [rip + int_23fd18]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x69,0x9b,0x0d,0xfa,0xeb,0x0b,0x00
.else
	.byte 0xc4,0xe2,0x69,0x9b,0x0d,0x80,0xec,0x0b,0x00
.endif
	vminss xmm3, xmm3, xmm0
	vcmpltss xmm0, xmm0, xmm4
	vandnps xmm0, xmm0, xmm3
	vfmadd213ss xmm0, xmm1, xmm2
	vmovss dword ptr [rip + drone_int_2d8144], xmm0
	jl .L181557
	vmovaps xmm1, xmmword ptr [rbp - 160]
	vbroadcastss xmm2, dword ptr [rip + drone_int_24000c]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x71,0xa9,0x05,0x18,0x6c,0x15,0x00
.else
	.byte 0xc4,0xe2,0x71,0xa9,0x05,0x22,0x68,0x15,0x00
.endif
	mov eax, dword ptr [rip + drone_mode_index]
	sub eax, dword ptr [rip + drone_applied_mode]
	vcvtsi2ss xmm1, xmm15, eax
	vaddss xmm0, xmm0, xmm1
	vmovss xmm1, dword ptr [rip + int_240238]
	vminss xmm1, xmm1, xmm0
	vcmpltss xmm0, xmm0, dword ptr [rip + drone_int_24000c]
	vblendvps xmm4, xmm1, xmm2, xmm0
.L181557:
	vmovss dword ptr [rip + drone_heading_degrees], xmm4
	cmp dword ptr [rbp - 276], 2
	mov ecx, dword ptr [rip + drone_mode_index]
	vmovss xmm5, dword ptr [rbp - 64]
	vmovss xmm6, dword ptr [rbp - 96]
	mov dword ptr [rip + drone_applied_mode], ecx
	setge al
	cmp byte ptr [rip + data_2d80db], 0
	sete r15b
	and r15b, al
	cmp r15b, 1
	jne .L181746
	vmovsd xmm0, qword ptr [rip + drone_long_2d812c]
	vxorps xmm1, xmm1, xmm1
	lea rdi, [rbp - 112]
	vmovaps xmmword ptr [rbp - 80], xmm4
	vmovshdup xmm3, xmm0
	vcmpeqss xmm2, xmm0, xmm1
	vcmpeqss xmm1, xmm3, xmm1
	vmovsd xmm3, qword ptr [rip + drone_angle_values]
	vandps xmm1, xmm2, xmm1
	vbroadcastss xmm1, xmm1
	vpslld xmm1, xmm1, 31
	vblendvps xmm0, xmm0, xmm3, xmm1
	vmovlps qword ptr [rdi], xmm0
	and dword ptr [rdi + 8], 0
	call normalize_drone_vector
	vmovss xmm1, dword ptr [rip + int_2403e8]
	vucomiss xmm1, xmm0
	jbe .L181613
	vmovsd xmm0, qword ptr [rip + drone_data_2d8058]
	vbroadcastss xmm1, dword ptr [rip + int_2402b4]
	lea rdi, [rbp - 112]
	vxorps xmm0, xmm0, xmm1
	vmovlps qword ptr [rdi], xmm0
	call normalize_drone_vector
.L181613:
	vmovaps xmm0, xmmword ptr [rbp - 80]
	vmovss xmm1, dword ptr [rip + drone_orientation]
	vbroadcastss xmm2, dword ptr [rip + int_23fc18]
	vdivss xmm0, xmm0, dword ptr [rip + int_240344]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x79,0x99,0x0d,0x92,0xea,0x0b,0x00
.else
	.byte 0xc4,0xe2,0x79,0x99,0x0d,0x18,0xeb,0x0b,0x00
.endif
	vmovss xmm0, dword ptr [rip + int_23ff68]
	vminss xmm0, xmm0, xmm1
	vcmpltss xmm1, xmm1, dword ptr [rip + int_23fc18]
	vblendvps xmm0, xmm0, xmm2, xmm1
	vmovaps xmmword ptr [rbp - 144], xmm0
	call sine_approximation
	vmovss dword ptr [rbp - 80], xmm0
	vmovaps xmm0, xmmword ptr [rbp - 144]
	call absolute_value_drone
	vmovss xmm1, dword ptr [rip + int_240348]
	vsubss xmm0, xmm1, xmm0
	call sine_approximation
	lea rbx, [rbp - 112]
	vmovss dword ptr [rbp - 144], xmm0
	lea r14, [rbp - 404]
	mov eax, 2147483648
	vmovss xmm0, dword ptr [rbx + 4]
	xor eax, dword ptr [rbx]
	mov rdi, r14
	vmovss dword ptr [r14], xmm0
	vmovss xmm0, dword ptr [rip + drone_int_2d8048]
	mov dword ptr [r14 + 4], eax
	vmulss xmm0, xmm0, dword ptr [rip + int_2407e0]
	vmovss dword ptr [r14 + 8], xmm0
	call normalize_drone_vector
	lea rdi, [rbp - 224]
	mov rsi, r14
	mov rdx, rbx
	call cross_product_drone
	vmovss xmm4, dword ptr [rbp - 144]
	vmovss xmm3, dword ptr [rbp - 80]
	vmovss xmm5, dword ptr [rbp - 64]
	vmovss xmm6, dword ptr [rbp - 96]
	xor eax, eax
.L1816f6:
	cmp rax, 3
	je .L181746
	vmovss xmm0, dword ptr [rbp + 4*rax - 404]
	vmovss xmm1, dword ptr [rbp + 4*rax - 224]
	vmovss dword ptr [rbp + 4*rax - 384], xmm0
	vmovss xmm0, dword ptr [rbp + 4*rax - 112]
	vmulss xmm2, xmm3, xmm1
	vfmadd231ss xmm2, xmm4, xmm0
	vmulss xmm0, xmm3, xmm0
	vfmsub231ss xmm0, xmm4, xmm1
	vmovss dword ptr [rbp + 4*rax - 372], xmm2
	vmovss dword ptr [rbp + 4*rax - 360], xmm0
	inc rax
	jmp .L1816f6
.L181746:
	vxorps xmm0, xmm0, xmm0
	vcmpltss xmm0, xmm0, dword ptr [rbp - 160]
	vmovss xmm1, dword ptr [rip + drone_boost_timer]
	xor eax, eax
	vandps xmm0, xmm0, xmm1
	vmovss xmm1, dword ptr [rip + int_240864]
.L181769:
	cmp rax, 12
	je .L1817fe
	test r15b, r15b
	lea rcx, [rbp + rax - 384]
	lea rdx, [rax + r12 + 40]
	cmovne rdx, rcx
	vmovss xmm2, dword ptr [rdx]
	vmovss dword ptr [rbp + rax - 896], xmm2
	je .L1817aa
	vmovss xmm2, dword ptr [rbp + rax - 372]
	vmovss xmm3, dword ptr [rbp + rax - 360]
	jmp .L1817ca
.L1817aa:
	vmovss xmm4, dword ptr [rax + r12 + 64]
	vmovss xmm3, dword ptr [rax + r12 + 52]
	vmulss xmm2, xmm5, xmm4
	vfmadd231ss xmm2, xmm6, xmm3
	vmulss xmm3, xmm5, xmm3
	vfmsub231ss xmm3, xmm6, xmm4
.L1817ca:
	vmovss xmm4, dword ptr [rax + r12 + 28]
	vmovss dword ptr [rbp + rax - 880], xmm2
	vmovss dword ptr [rbp + rax - 864], xmm3
	vfmadd213ss xmm4, xmm0, dword ptr [rax + r12 + 16]
	vfmadd231ss xmm4, xmm2, xmm1
	vmovss dword ptr [rbp + rax - 112], xmm4
	add rax, 4
	jmp .L181769
.L1817fe:
	vmovsd xmm0, qword ptr [rbp - 880]
	mov rdi, qword ptr [rbp - 776]
	lea rdx, [rbp - 112]
	lea rsi, [rbp - 896]
	vmovsd qword ptr [rip + long_2d815c], xmm0
	call write_camera_transform
	add rsp, 872
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L181837:
	vmovss xmm1, dword ptr [rip + int_23fea8]
	vbroadcastss xmm3, dword ptr [rip + int_23fea8]
	vcvtsi2ss xmm0, xmm15, r14d
	vmulss xmm2, xmm1, dword ptr [rip + drone_motor_state]
	vdivss xmm1, xmm0, xmm1
	vmovss dword ptr [rbp - 116], xmm2
	vmovss dword ptr [rbp - 384], xmm2
	vmovsd xmm2, qword ptr [rip + drone_data_2d8068]
	vmovss dword ptr [rbp - 272], xmm1
	vmulps xmm3, xmm2, xmm3
	vmovshdup xmm2, xmm3
	vmovlps qword ptr [rbp - 380], xmm3
	vmovaps xmmword ptr [rbp - 304], xmm3
	vmovaps xmmword ptr [rbp - 80], xmm2
	vmulss xmm2, xmm2, xmm2
	vfmadd231ss xmm2, xmm3, xmm3
	vsqrtss xmm2, xmm2, xmm2
	vmovss xmm0, dword ptr [rip + int_240348]
	vsubss xmm0, xmm0, xmm1
	vmovaps xmmword ptr [rbp - 208], xmm2
	call sine_approximation
	vmovss dword ptr [rbp - 144], xmm0
	vmovss xmm0, dword ptr [rbp - 272]
	call sine_approximation
	vmovaps xmm4, xmm0
	vmovaps xmm0, xmmword ptr [rbp - 208]
	test r14d, r14d
	jle .L181a97
	vucomiss xmm0, dword ptr [rip + int_240238]
	jbe .L181a97
	vmovaps xmm0, xmmword ptr [rbp - 304]
	vxorps xmm1, xmm1, xmm1
	vbroadcastss xmm2, dword ptr [rip + int_23ffc8]
	vmovss dword ptr [rbp - 272], xmm4
	vcmpltss xmm3, xmm0, xmm1
	vbroadcastss xmm1, dword ptr [rip + int_23fd10]
	vblendvps xmm1, xmm1, xmm2, xmm3
	vmovaps xmmword ptr [rbp - 256], xmm1
	call absolute_value_drone
	vmovaps xmm5, xmmword ptr [rbp - 256]
	vmovaps xmm4, xmm0
	vmulss xmm0, xmm0, dword ptr [rip + drone_int_2400ac]
	vmulss xmm3, xmm5, dword ptr [rbp - 80]
	vucomiss xmm3, xmm0
	jbe .L1819bc
	vmovss xmm2, dword ptr [rbp - 144]
	vmovss xmm1, dword ptr [rip + drone_int_23fc60]
	vfmadd213ss xmm1, xmm2, dword ptr [rbp - 272]
	vmulss xmm0, xmm3, xmm2
	vmovaps xmm2, xmmword ptr [rbp - 208]
	vmulss xmm2, xmm2, dword ptr [rip + int_23feac]
	vfmadd231ss xmm2, xmm4, xmm1
	vucomiss xmm2, xmm0
	jbe .L1819bc
	vmulss xmm1, xmm5, dword ptr [rbp - 208]
	vmovss xmm4, dword ptr [rbp - 272]
	vxorps xmm0, xmm0, xmm0
	vmovaps xmmword ptr [rbp - 304], xmm1
	vmovss xmm1, xmm0, xmm1
	vxorps xmm0, xmm0, xmm0
	vmovlps qword ptr [rbp - 380], xmm1
	vmovaps xmmword ptr [rbp - 80], xmm0
	jmp .L181a9f
.L1819bc:
	vmovaps xmm0, xmmword ptr [rbp - 80]
	vmovss dword ptr [rbp - 432], xmm3
	vmovss dword ptr [rbp - 256], xmm4
	call absolute_value_drone
	vmulss xmm0, xmm0, dword ptr [rip + drone_int_23fc60]
	vmovss xmm2, dword ptr [rbp - 256]
	vmovaps xmm3, xmmword ptr [rbp - 208]
	vmovss xmm4, dword ptr [rbp - 272]
	vucomiss xmm0, xmm2
	ja .L181a55
	vmovss xmm0, dword ptr [rbp - 432]
	vxorps xmm1, xmm1, xmm1
	vucomiss xmm1, xmm0
	jbe .L181a97
	vmulss xmm1, xmm2, dword ptr [rbp - 144]
	vmovss dword ptr [rbp - 256], xmm1
	call absolute_value_drone
	vmovss xmm4, dword ptr [rbp - 272]
	vmovaps xmm3, xmmword ptr [rbp - 208]
	vaddss xmm1, xmm4, dword ptr [rip + drone_int_23fc60]
	vmulss xmm0, xmm1, xmm0
	vucomiss xmm0, dword ptr [rbp - 256]
	vmovaps xmm1, xmmword ptr [rbp - 304]
	jbe .L181a9f
.L181a55:
	vxorps xmm1, xmm1, xmm1
	vbroadcastss xmm0, dword ptr [rip + int_2402b4]
	vxorps xmm2, xmm2, xmm2
	vmovaps xmmword ptr [rbp - 304], xmm1
	vmovaps xmm1, xmmword ptr [rbp - 80]
	vxorps xmm0, xmm3, xmm0
	vcmpltss xmm1, xmm1, xmm2
	vblendvps xmm0, xmm3, xmm0, xmm1
	vinsertps xmm1, xmm0, xmm0, 29
	vmovaps xmmword ptr [rbp - 80], xmm0
	vmovlps qword ptr [rbp - 380], xmm1
	jmp .L181a9f
.L181a97:
	vmovaps xmm1, xmmword ptr [rbp - 304]
.L181a9f:
	vmovaps xmmword ptr [rbp - 272], xmm1
	vmovss xmm1, dword ptr [rip + drone_int_2d8048]
	vmovss xmm2, dword ptr [rip + data_2d8060]
	vmovss xmm0, dword ptr [rip + drone_orientation]
	mov r14b, 1
	vucomiss xmm2, dword ptr [rip + int_24091c]
	vmulss xmm1, xmm1, xmm1
	vmovss dword ptr [rbp - 256], xmm2
	vfmadd231ss xmm1, xmm2, xmm2
	vsqrtss xmm1, xmm1, xmm1
	vmaxss xmm1, xmm1, dword ptr [rip + int_240234]
	vdivss xmm3, xmm2, xmm1
	ja .L181b22
	vxorps xmm1, xmm1, xmm1
	vmovss xmm2, dword ptr [rip + drone_int_240478]
	vucomiss xmm1, xmm0
	vmovss xmm1, dword ptr [rip + int_24099c]
	vcmpltss xmm2, xmm2, dword ptr [rbp - 256]
	seta al
	vcmpltss xmm1, xmm1, xmm3
	vandps xmm1, xmm2, xmm1
	vmovd r14d, xmm1
	and r14b, al
.L181b22:
	vmulss xmm0, xmm0, xmm4
	vmovss xmm1, dword ptr [rip + data_2d8050]
	lea rsi, [rip + drone_angle_values]
	lea rdi, [rip + drone_velocity_xy]
	vmovss dword ptr [rbp - 312], xmm3
	vmovss dword ptr [rbp - 432], xmm0
	vmovss xmm0, dword ptr [rip + drone_angle_values]
	vmulss xmm2, xmm1, xmm1
	vmulss xmm1, xmm1, dword ptr [rip + data_2d8038]
	vfmadd231ss xmm2, xmm0, xmm0
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x79,0xb9,0x0d,0xc6,0x64,0x15,0x00
.else
	.byte 0xc4,0xe2,0x79,0xb9,0x0d,0xd0,0x60,0x15,0x00
.endif
	vsqrtss xmm2, xmm2, xmm2
	vmaxss xmm0, xmm2, dword ptr [rip + int_240764]
	vmovss dword ptr [rbp - 520], xmm1
	vmovss dword ptr [rbp - 640], xmm0
	call dot_product_18378e
	vmovss dword ptr [rbp - 512], xmm0
	test r14b, r14b
	jne .L181ba2
	vxorps xmm0, xmm0, xmm0
	jmp .L181bd9
.L181ba2:
	vmovaps xmm0, xmmword ptr [rbp - 208]
	vmovss xmm1, dword ptr [rbp - 116]
	vmulss xmm0, xmm0, xmm0
	vfmadd231ss xmm0, xmm1, xmm1
	vmovaps xmm1, xmmword ptr [rbp - 160]
	vaddss xmm1, xmm1, dword ptr [rip + drone_int_2d866c]
	vsqrtss xmm0, xmm0, xmm0
	vcmpltss xmm0, xmm0, dword ptr [rip + int_2400ec]
	vandps xmm0, xmm0, xmm1
.L181bd9:
	vmovss xmm2, dword ptr [rbp - 144]
	vmovss xmm1, dword ptr [rbp - 432]
	vucomiss xmm0, dword ptr [rip + int_240568]
	vmovss dword ptr [rip + drone_int_2d866c], xmm0
	vfmsub132ss xmm2, xmm1, dword ptr [rbp - 256]
	vmovss xmm1, dword ptr [rbp - 520]
	vdivss xmm1, xmm1, dword ptr [rbp - 640]
	vmovaps xmmword ptr [rbp - 432], xmm1
	jbe .L181c39
	vmovaps xmm0, xmmword ptr [rbp - 192]
	vmovss dword ptr [rbp - 144], xmm2
	call reset_motor_state
	vmovss xmm2, dword ptr [rbp - 144]
.L181c39:
	vmovss xmm0, dword ptr [rbp - 256]
	vmovaps xmm3, xmmword ptr [rbp - 160]
	vmaxss xmm0, xmm0, xmm2
	vbroadcastss xmm2, xmm3
	vmovss dword ptr [rbp - 144], xmm0
	vmovss xmm0, dword ptr [rip + long_2d8660]
	vfmadd231ss xmm0, xmm3, dword ptr [rbp - 116]
	vmovss dword ptr [rip + long_2d8660], xmm0
	vmovsd xmm1, qword ptr [rip + drone_data_2d8664]
	vfmadd132ps xmm2, xmm1, xmmword ptr [rbp - 272]
	vmovss xmm1, dword ptr [rbp - 312]
	vcmpltss xmm1, xmm1, dword ptr [rip + int_23fd90]
	vandps xmm1, xmm1, xmm3
	vmovlps qword ptr [rip + drone_data_2d8664], xmm2
	vmovaps xmmword ptr [rbp - 208], xmm2
	vaddss xmm1, xmm1, dword ptr [rip + drone_int_2d8684]
	vmovss dword ptr [rip + drone_int_2d8684], xmm1
	call absolute_value_drone
	vmovss xmm2, dword ptr [rip + drone_data_2d868c]
	vmovaps xmm3, xmmword ptr [rbp - 160]
	vmovss xmm1, dword ptr [rip + int_23fd90]
	vbroadcastss xmm0, xmm0
	vcmpltps xmm0, xmm0, xmmword ptr [rip + drone_block_240e40]
	vfmadd231ss xmm2, xmm3, dword ptr [rbp - 80]
	vucomiss xmm1, dword ptr [rbp - 256]
	vmovups xmm1, xmmword ptr [rip + drone_block_2d8688]
	vinsertps xmm1, xmm1, xmm2, 16
	vxorps xmm2, xmm2, xmm2
	vblendps xmm2, xmm2, xmmword ptr [rbp - 432], 1
	vblendvps xmm0, xmm1, xmm2, xmm0
	vbroadcastss xmm1, dword ptr [rbp - 192]
	vmovlps qword ptr [rip + drone_block_2d8688], xmm0
	vmovsd xmm0, qword ptr [rip + drone_long_2d8678]
	vmovss xmm2, xmm0, xmm1
	vblendps xmm3, xmm0, xmm1, 2
	vcmpltps xmm2, xmm2, xmm3
	vblendvps xmm0, xmm0, xmm1, xmm2
	vmovlps qword ptr [rip + drone_long_2d8678], xmm0
	jbe .L181da2
	vmovss xmm1, dword ptr [rip + drone_int_2d8670]
	vxorps xmm0, xmm0, xmm0
	vucomiss xmm1, xmm0
	jne .L181d92
	jp .L181d92
	vmovaps xmm0, xmmword ptr [rbp - 192]
	vmovss dword ptr [rip + drone_int_2d8674], xmm0
	vmovaps xmm0, xmmword ptr [rbp - 208]
	vmovss dword ptr [rbp - 208], xmm1
	call absolute_value_drone
	vmovss xmm1, dword ptr [rbp - 208]
	vmovss dword ptr [rip + drone_int_2d8680], xmm0
.L181d92:
	vaddss xmm0, xmm1, dword ptr [rbp - 160]
	vmovss dword ptr [rip + drone_int_2d8670], xmm0
.L181da2:
	vmovss xmm0, dword ptr [rbp - 96]
	vmovss xmm1, dword ptr [rbp - 144]
	vucomiss xmm1, dword ptr [rip + int_24099c]
	vmulss xmm3, xmm0, xmm0
	jbe .L181ddb
	vmovaps xmm0, xmmword ptr [rbp - 80]
	vmovss dword ptr [rbp - 96], xmm3
	call absolute_value_drone
	vucomiss xmm0, dword ptr [rip + int_240664]
	vmovss xmm3, dword ptr [rbp - 96]
	jae .L181e14
.L181ddb:
	vmovaps xmm0, xmmword ptr [rbp - 160]
	vaddss xmm0, xmm0, dword ptr [rip + drone_int_2d869c]
	vucomiss xmm0, dword ptr [rip + int_240764]
	vmovss dword ptr [rip + drone_int_2d869c], xmm0
	jae .L181e07
	vmovss xmm0, dword ptr [rip + drone_int_2d8698]
	jmp .L181e4a
.L181e07:
	and dword ptr [rip + drone_int_2d8698], 0
	vxorps xmm0, xmm0, xmm0
	jmp .L181e4a
.L181e14:
	vmovss xmm0, dword ptr [rip + drone_int_2d8698]
	vmovaps xmm2, xmmword ptr [rbp - 80]
	vmulss xmm1, xmm2, xmm0
	vfmadd132ss xmm2, xmm0, dword ptr [rbp - 160]
	vxorps xmm0, xmm0, xmm0
	vcmpltss xmm0, xmm1, xmm0
	vandnps xmm0, xmm0, xmm2
	vmovss dword ptr [rip + drone_int_2d8698], xmm0
	and dword ptr [rip + drone_int_2d869c], 0
.L181e4a:
	vmovss xmm1, dword ptr [rbp - 64]
	mov dword ptr [rbp - 272], r14d
	vfmadd213ss xmm1, xmm1, xmm3
	vmovss dword ptr [rbp - 64], xmm1
	call absolute_value_drone
	vucomiss xmm0, dword ptr [rip + int_2407ec]
	jb .L181eeb
	vmovss xmm0, dword ptr [rip + drone_int_2d86f0]
	vxorps xmm1, xmm1, xmm1
	vucomiss xmm0, xmm1
	jne .L181eeb
	jp .L181eeb
	mov rax, qword ptr [rbp - 176]
	vmovss xmm0, dword ptr [rax + 580]
	push 10
	pop rsi
	vmovss xmm1, dword ptr [rbp - 240]
	mov rdi, rbx
	call record_drone_trick
	mov dword ptr [rip + drone_int_2d86f0], 1059481190
	vbroadcastss xmm2, dword ptr [rip + int_240558]
	vbroadcastss xmm3, dword ptr [rip + int_24004c]
	vxorps xmm1, xmm1, xmm1
	vmovss xmm0, dword ptr [rip + drone_int_2d8698]
	vcmpltss xmm1, xmm1, xmm0
	vblendvps xmm1, xmm3, xmm2, xmm1
	vsubss xmm0, xmm0, xmm1
	vmovss dword ptr [rip + drone_int_2d8698], xmm0
	and dword ptr [rip + drone_int_2d8668], 0
.L181eeb:
	vsqrtss xmm0, xmm15, dword ptr [rbp - 64]
	mov r15, rbx
	lea r13, [rip + drone_data_2d86c4]
	xor ebx, ebx
	vmovss dword ptr [rbp - 312], xmm0
	vmovaps xmm0, xmmword ptr [rbp - 160]
	vmulss xmm0, xmm0, dword ptr [rip + int_2405f0]
	vmovss dword ptr [rbp - 208], xmm0
.L181f1c:
	cmp rbx, 2
	je .L1820ba
	vmovaps xmm2, xmmword ptr [rbp - 160]
	vmovss xmm0, dword ptr [rbp + 4*rbx - 384]
	mov rax, rbx
	vfmadd213ss xmm0, xmm2, dword ptr [r13 - 8]
	xor rax, 1
	vmulss xmm1, xmm2, dword ptr [rbp + 4*rax - 384]
	vmovss dword ptr [rbp - 80], xmm1
	vmovss dword ptr [rbp - 96], xmm0
	vmovss dword ptr [r13 - 8], xmm0
	call absolute_value_drone
	vmovss dword ptr [rbp - 144], xmm0
	vmovss xmm0, dword ptr [r13 - 4]
	vmovss dword ptr [rbp - 64], xmm0
	call absolute_value_drone
	vmovss xmm1, dword ptr [rbp - 144]
	vmovss xmm3, dword ptr [rbp - 64]
	vmovss xmm2, dword ptr [rbp - 96]
	vucomiss xmm1, xmm0
	ja .L181fc6
	vmulss xmm0, xmm2, xmm3
	vxorps xmm1, xmm1, xmm1
	vucomiss xmm1, xmm0
	ja .L181fc6
	vmovaps xmm0, xmmword ptr [rbp - 160]
	vmovss xmm1, dword ptr [rip + int_240034]
	vaddss xmm0, xmm0, dword ptr [r13]
	vucomiss xmm1, xmm0
	vmovss dword ptr [r13], xmm0
	setae r14b
	jmp .L181fd9
.L181fc6:
	vmovss dword ptr [r13 - 4], xmm2
	and dword ptr [r13], 0
	mov r14b, 1
	vmovss dword ptr [rbp - 64], xmm2
.L181fd9:
	vmovss xmm0, dword ptr [rbp - 80]
	call absolute_value_drone
	vucomiss xmm0, dword ptr [rbp - 208]
	vmovss xmm0, dword ptr [rbp - 64]
	jbe .L182000
	and qword ptr [r13 - 8], 0
	vxorps xmm0, xmm0, xmm0
	vmovss dword ptr [rbp - 96], xmm0
.L182000:
	vmovss dword ptr [rbp - 64], xmm0
	call absolute_value_drone
	vucomiss xmm0, dword ptr [rip + int_23fd88]
	jb .L1820ae
	vmovss xmm1, dword ptr [rip + int_240b24]
	vucomiss xmm1, xmm0
	jbe .L1820ae
	vmovss xmm0, dword ptr [rbp - 64]
	vsubss xmm0, xmm0, dword ptr [rbp - 96]
	call absolute_value_drone
	vucomiss xmm0, dword ptr [rip + int_240b08]
	jb .L1820ae
	and r14b, byte ptr [rbp - 272]
	cmp r14b, 1
	jne .L1820ae
	vmovss xmm0, dword ptr [rip + drone_int_2d86fc]
	vxorps xmm1, xmm1, xmm1
	vucomiss xmm0, xmm1
	jne .L1820ae
	jp .L1820ae
	mov rax, qword ptr [rbp - 176]
	mov rdi, r15
	vmovss xmm0, dword ptr [rax + 580]
	push 11
	pop rsi
	vmovss xmm1, dword ptr [rbp - 240]
	call record_drone_trick
	vbroadcastss xmm0, dword ptr [rip + int_240138]
	mov dword ptr [rip + drone_int_2d86fc], 1067030938
	vmovlps qword ptr [rip + drone_long_2d86e8], xmm0
	vmovaps xmm0, xmmword ptr [rbp - 192]
	call reset_motor_state
.L1820ae:
	inc rbx
	add r13, 12
	jmp .L181f1c
.L1820ba:
	vmovss xmm0, dword ptr [rip + drone_int_2d86d4]
	vxorps xmm3, xmm3, xmm3
	vucomiss xmm0, xmm3
	jne .L18217c
	jp .L18217c
	vmovss xmm0, dword ptr [rip + data_2d8060]
	xor ebx, ebx
	vmovss dword ptr [rbp - 96], xmm0
.L1820e5:
	vmovss xmm3, dword ptr [rip + int_240038]
	cmp rbx, 2
	je .L182222
	vmovss xmm0, dword ptr [rbp + 4*rbx - 384]
	vmovss dword ptr [rbp - 64], xmm0
	call absolute_value_drone
	vucomiss xmm0, dword ptr [rip + int_240304]
	jbe .L182174
	vmovss xmm0, dword ptr [rbp - 96]
	vucomiss xmm0, dword ptr [rip + int_24099c]
	jbe .L182174
	vcvtsi2ss xmm0, xmm15, ebx
	vaddss xmm0, xmm0, dword ptr [rip + int_23fd10]
	vmovss xmm1, dword ptr [rbp - 64]
	vbroadcastss xmm3, dword ptr [rip + int_23fd10]
	vbroadcastss xmm2, dword ptr [rip + int_23ffc8]
	vmovss dword ptr [rip + drone_int_2d86d4], xmm0
	vxorps xmm0, xmm0, xmm0
	vcmpltss xmm0, xmm1, xmm0
	vblendvps xmm0, xmm3, xmm2, xmm0
	vmovss dword ptr [rip + drone_int_2d86d8], xmm0
	and dword ptr [rip + drone_int_2d86e4], 0
	and qword ptr [rip + drone_long_2d86dc], 0
.L182174:
	inc rbx
	jmp .L1820e5
.L18217c:
	vcvttss2si eax, xmm0
	vmovaps xmm2, xmmword ptr [rbp - 160]
	vaddss xmm4, xmm2, dword ptr [rip + drone_int_2d86e4]
	cdqe
	vmovss xmm0, dword ptr [rbp + 4*rax - 388]
	vmulss xmm0, xmm0, dword ptr [rip + drone_int_2d86d8]
	vmovss dword ptr [rip + drone_int_2d86e4], xmm4
	vmulss xmm1, xmm2, xmm0
	vmovss xmm0, dword ptr [rip + drone_data_2d86e0]
	vucomiss xmm1, xmm3
	vmovss xmm3, dword ptr [rip + int_240038]
	jbe .L1821e5
	vmovss xmm2, dword ptr [rip + int_2405d4]
	vucomiss xmm2, xmm0
	jbe .L1821e5
	vaddss xmm1, xmm1, dword ptr [rip + drone_long_2d86dc]
	vmovss dword ptr [rip + drone_long_2d86dc], xmm1
	jmp .L1821fb
.L1821e5:
	vxorps xmm2, xmm2, xmm2
	vucomiss xmm2, xmm1
	jbe .L1821fb
	vsubss xmm0, xmm0, xmm1
	vmovss dword ptr [rip + drone_data_2d86e0], xmm0
.L1821fb:
	vucomiss xmm4, dword ptr [rip + int_23ffdc]
	ja .L18221b
	vmovss xmm1, dword ptr [rip + drone_long_2d86dc]
	vucomiss xmm1, dword ptr [rip + int_240b08]
	jbe .L182952
.L18221b:
	and dword ptr [rip + drone_int_2d86d4], 0
.L182222:
	vmovss xmm0, dword ptr [rbp - 336]
	vmovss xmm4, dword ptr [rbp - 240]
	vucomiss xmm0, dword ptr [rip + int_23ff68]
	jb .L182324
	vucomiss xmm4, dword ptr [rip + int_23fe10]
	jb .L182324
	vmovss xmm0, dword ptr [rip + data_2d8060]
	vmovss xmm1, dword ptr [rip + int_2403d4]
	vucomiss xmm1, xmm0
	jbe .L182324
	vucomiss xmm0, dword ptr [rip + int_2401e0]
	jbe .L182324
	mov rax, qword ptr [rbp - 176]
	vmovss xmm0, dword ptr [rip + int_24024c]
	vucomiss xmm0, dword ptr [rax + 584]
	jbe .L182324
	vmovaps xmm0, xmmword ptr [rbp - 160]
	vaddss xmm0, xmm0, dword ptr [rip + drone_int_2d86a0]
	vmovss dword ptr [rip + drone_int_2d86a0], xmm0
	and dword ptr [rip + drone_int_2d86a4], 0
	vucomiss xmm0, dword ptr [rip + int_2408c0]
	jb .L18234d
	vsubss xmm0, xmm0, dword ptr [rbp - 160]
	vmovss xmm1, dword ptr [rip + int_2408c0]
	vucomiss xmm1, xmm0
	jbe .L18234d
	vmovss xmm0, dword ptr [rip + drone_int_2d8708]
	vxorps xmm1, xmm1, xmm1
	vucomiss xmm0, xmm1
	jne .L18234d
	jp .L18234d
	mov rax, qword ptr [rbp - 176]
	vmovss xmm0, dword ptr [rax + 580]
	push 15
	pop rsi
	mov rdi, r15
	vmovaps xmm1, xmm4
	call record_drone_trick
	vmovss xmm4, dword ptr [rbp - 240]
	vmovss xmm3, dword ptr [rip + int_240038]
	mov dword ptr [rip + drone_int_2d8708], 1068708659
	jmp .L18234d
.L182324:
	vmovaps xmm0, xmmword ptr [rbp - 160]
	vaddss xmm0, xmm0, dword ptr [rip + drone_int_2d86a4]
	vucomiss xmm0, dword ptr [rip + int_240764]
	vmovss dword ptr [rip + drone_int_2d86a4], xmm0
	jb .L18234d
	and dword ptr [rip + drone_int_2d86a0], 0
.L18234d:
	vucomiss xmm4, dword ptr [rip + int_23fd18]
	jae .L182369
	vmovaps xmm0, xmmword ptr [rbp - 160]
	vaddss xmm0, xmm0, dword ptr [rip + drone_long_2d86a8]
	jmp .L18237d
.L182369:
	vmovaps xmm0, xmmword ptr [rbp - 192]
	vmovss dword ptr [rip + drone_data_2d86ac], xmm0
	vxorps xmm0, xmm0, xmm0
.L18237d:
	vucomiss xmm3, dword ptr [rbp - 100]
	vmovss dword ptr [rip + drone_long_2d86a8], xmm0
	jbe .L1823df
	vmovss xmm1, dword ptr [rip + int_2407dc]
	vucomiss xmm1, xmm4
	jbe .L1823df
	vmovss xmm1, dword ptr [rip + int_23fd78]
	vucomiss xmm1, xmm0
	jb .L1823df
	vmovaps xmm0, xmmword ptr [rbp - 192]
	vsubss xmm0, xmm0, dword ptr [rip + drone_data_2d86ac]
	vucomiss xmm0, dword ptr [rip + int_2401d4]
	vmovss xmm0, dword ptr [rip + drone_velocity_z]
	jb .L1823e7
	vmovaps xmm1, xmmword ptr [rbp - 160]
	vaddss xmm2, xmm1, dword ptr [rip + drone_long_2d86b0]
	jmp .L182493
.L1823df:
	vmovss xmm0, dword ptr [rip + drone_velocity_z]
.L1823e7:
	vmovss xmm1, dword ptr [rip + drone_long_2d86b0]
	vxorps xmm2, xmm2, xmm2
	vucomiss xmm1, xmm2
	jbe .L18249b
	vucomiss xmm1, dword ptr [rip + int_2402c0]
	jb .L182469
	vmovss xmm2, dword ptr [rip + int_23fc18]
	vucomiss xmm2, xmm0
	jbe .L182469
	vmovss xmm2, dword ptr [rip + drone_int_2d8700]
	vxorps xmm3, xmm3, xmm3
	vucomiss xmm2, xmm3
	jne .L182469
	jp .L182469
	mov rax, qword ptr [rbp - 176]
	vmovss xmm0, dword ptr [rax + 580]
	push 14
	pop rsi
	mov rdi, r15
	vmovaps xmm1, xmm4
	call record_drone_trick
	mov dword ptr [rip + drone_int_2d8700], 1065353216
	vmovss xmm4, dword ptr [rbp - 240]
	vmovss xmm0, dword ptr [rip + drone_velocity_z]
	vmovss xmm1, dword ptr [rip + drone_long_2d86b0]
.L182469:
	vmovss xmm2, dword ptr [rip + int_2407dc]
	vcmpltss xmm3, xmm0, dword ptr [rip + int_23fc18]
	vcmpless xmm2, xmm2, xmm4
	vorps xmm2, xmm2, xmm3
	vmovd eax, xmm2
	vxorps xmm2, xmm2, xmm2
	test al, 1
	jne .L182493
	vmovaps xmm2, xmm1
.L182493:
	vmovss dword ptr [rip + drone_long_2d86b0], xmm2
.L18249b:
	vmovss xmm1, dword ptr [rbp - 336]
	vucomiss xmm1, dword ptr [rip + int_2407dc]
	vmovss xmm1, dword ptr [rip + drone_data_2d8690]
	jbe .L182510
	vmovss xmm2, dword ptr [rip + int_2409a8]
	vucomiss xmm2, xmm0
	jbe .L182510
	vmovaps xmm2, xmmword ptr [rbp - 160]
	mov rax, qword ptr [rbp - 176]
	vaddss xmm0, xmm2, xmm1
	vmovss dword ptr [rip + drone_data_2d8690], xmm0
	vmovss xmm0, dword ptr [rax + 584]
	vcmpltss xmm0, xmm0, dword ptr [rip + int_23ffcc]
	vandps xmm0, xmm0, xmm2
	vaddss xmm0, xmm0, dword ptr [rip + drone_data_2d8694]
	vmovss xmm2, dword ptr [rip + int_23fd90]
	vmovss dword ptr [rip + drone_data_2d8694], xmm0
	jmp .L1825ba
.L182510:
	vmovss xmm2, dword ptr [rbp - 256]
	vucomiss xmm2, dword ptr [rip + int_24091c]
	jbe .L182592
	vucomiss xmm0, dword ptr [rip + int_23fc0c]
	jbe .L182592
	vucomiss xmm1, dword ptr [rip + int_23fd1c]
	jb .L182592
	vmovss xmm2, dword ptr [rip + drone_int_2d86f4]
	vxorps xmm3, xmm3, xmm3
	vucomiss xmm2, xmm3
	jne .L182592
	jp .L182592
	vmovss xmm0, dword ptr [rip + drone_data_2d8694]
	vucomiss xmm0, dword ptr [rip + int_240980]
	push 16
	pop rax
	push 5
	pop rsi
	mov rcx, qword ptr [rbp - 176]
	cmovae esi, eax
	mov rdi, r15
	vmovaps xmm1, xmm4
	vmovss xmm0, dword ptr [rcx + 580]
	call record_drone_trick
	vmovss xmm2, dword ptr [rip + int_23fd90]
	mov dword ptr [rip + drone_int_2d86f4], 1067030938
	jmp .L1825b2
.L182592:
	vucomiss xmm0, dword ptr [rip + int_24035c]
	vmovss xmm2, dword ptr [rip + int_23fd90]
	jbe .L1825ba
	vmovss xmm0, dword ptr [rip + int_23fd1c]
	vucomiss xmm0, xmm1
	jbe .L1825ba
.L1825b2:
	and qword ptr [rip + drone_data_2d8690], 0
.L1825ba:
	vucomiss xmm2, dword ptr [rbp - 256]
	jbe .L182622
	vmovss xmm0, dword ptr [rip + drone_int_2d86f0]
	vxorps xmm1, xmm1, xmm1
	vucomiss xmm0, xmm1
	jne .L182622
	jp .L182622
	vmovss xmm0, dword ptr [rip + drone_int_2d8668]
	call absolute_value_drone
	vucomiss xmm0, dword ptr [rip + drone_int_240438]
	jb .L182622
	mov rax, qword ptr [rbp - 176]
	vmovss xmm0, dword ptr [rax + 580]
	push 4
	pop rsi
	vmovss xmm1, dword ptr [rbp - 240]
	mov rdi, r15
	call record_drone_trick
	mov dword ptr [rip + drone_int_2d86f0], 1059481190
	and dword ptr [rip + drone_int_2d8668], 0
.L182622:
	vmovss xmm2, dword ptr [rip + drone_long_2d86e8]
	vxorps xmm3, xmm3, xmm3
	vucomiss xmm2, xmm3
	jne .L1826d5
	jp .L1826d5
	vucomiss xmm3, dword ptr [rip + drone_data_2d86ec]
	setp al
	setne cl
	or cl, al
	mov eax, dword ptr [rbp - 272]
	xor al, 1
	or al, cl
	jne .L1826d5
	vmovss xmm0, dword ptr [rip + drone_int_2d8680]
	vucomiss xmm0, dword ptr [rip + int_2402dc]
	jb .L1826d5
	vmovss xmm0, dword ptr [rip + drone_data_2d8664]
	vmovss dword ptr [rbp - 64], xmm2
	call absolute_value_drone
	vucomiss xmm0, dword ptr [rip + int_240580]
	vmovss xmm2, dword ptr [rbp - 64]
	vxorps xmm3, xmm3, xmm3
	jb .L1826d5
	vmovss xmm1, dword ptr [rip + drone_int_23fdf0]
	vucomiss xmm1, xmm0
	jbe .L1826d5
	vmovss xmm0, dword ptr [rip + drone_int_2d8670]
	vucomiss xmm0, dword ptr [rip + int_2405e4]
	jb .L1826d5
	vmovss xmm0, dword ptr [rip + long_2d8660]
	call absolute_value_drone
	vucomiss xmm0, dword ptr [rip + int_240b2c]
	vmovss xmm2, dword ptr [rbp - 64]
	vxorps xmm3, xmm3, xmm3
	jae .L182a44
.L1826d5:
	vucomiss xmm2, xmm3
	jne .L182892
	jp .L182892
	vmovss xmm0, dword ptr [rip + drone_int_2d8670]
	vucomiss xmm0, dword ptr [rip + int_2405e4]
	jb .L182892
	vmovss xmm0, dword ptr [rip + long_2d8660]
	vmovss dword ptr [rbp - 64], xmm0
	call absolute_value_drone
	vucomiss xmm0, dword ptr [rip + int_2407ec]
	jb .L182892
	vmovss xmm3, dword ptr [rbp - 64]
	vxorps xmm0, xmm0, xmm0
	vucomiss xmm0, xmm3
	jbe .L182750
	vmovss xmm1, dword ptr [rip + drone_block_2d8688]
	vucomiss xmm1, dword ptr [rip + int_2401d4]
	jbe .L182750
	vmovss xmm1, dword ptr [rip + int_23fd6c]
	mov bl, 1
	vucomiss xmm1, dword ptr [rbp - 432]
	ja .L18276e
.L182750:
	vmovss xmm1, dword ptr [rbp - 512]
	vcmpltss xmm0, xmm0, xmm3
	vcmpltss xmm1, xmm1, dword ptr [rip + int_23fd6c]
	vandps xmm0, xmm0, xmm1
	vmovd ebx, xmm0
.L18276e:
	vxorps xmm0, xmm0, xmm0
	vmovss xmm1, dword ptr [rip + int_240780]
	vmovss xmm2, dword ptr [rip + int_23fc98]
	vucomiss xmm0, xmm3
	vmovss xmm0, dword ptr [rip + drone_data_2d867c]
	vcmpless xmm1, xmm1, dword ptr [rbp - 312]
	vsubss xmm0, xmm0, dword ptr [rip + drone_long_2d8678]
	vcmpless xmm0, xmm2, xmm0
	vandps xmm0, xmm0, xmm1
	vmovd r14d, xmm0
	jbe .L1827f1
	vmovss xmm0, dword ptr [rip + drone_data_2d868c]
	call absolute_value_drone
	movzx eax, bl
	vmovss xmm3, dword ptr [rbp - 64]
	and eax, 1
	or eax, 6
	vucomiss xmm0, dword ptr [rip + int_23fd30]
	setae cl
	push 13
	pop rsi
	vmovss xmm1, dword ptr [rbp - 240]
	cmovb esi, eax
	or r14b, bl
	or r14b, cl
	test r14b, 1
	jne .L18281d
	jmp .L18280d
.L1827f1:
	vmovss xmm1, dword ptr [rbp - 240]
	or r14b, bl
	test r14b, 1
	je .L18280d
	movzx esi, bl
	and esi, 1
	or esi, 6
	jmp .L18281d
.L18280d:
	vxorps xmm0, xmm0, xmm0
	xor esi, esi
	vucomiss xmm3, xmm0
	seta sil
	inc esi
.L18281d:
	mov rax, qword ptr [rbp - 176]
	mov rdi, r15
	vmovss xmm0, dword ptr [rax + 580]
	call record_drone_trick
	mov dword ptr [rip + drone_long_2d86e8], 1058642330
	vbroadcastss xmm2, dword ptr [rip + int_240558]
	vbroadcastss xmm3, dword ptr [rip + int_24004c]
	vxorps xmm1, xmm1, xmm1
	vmovss xmm0, dword ptr [rip + long_2d8660]
	vcmpltss xmm1, xmm1, xmm0
	vblendvps xmm1, xmm3, xmm2, xmm1
	vsubss xmm0, xmm0, xmm1
	vmovss dword ptr [rip + long_2d8660], xmm0
	vmovaps xmm0, xmmword ptr [rbp - 192]
	and dword ptr [rip + drone_int_2d8670], 0
	vmovss dword ptr [rip + drone_data_2d867c], xmm0
	vmovss dword ptr [rip + drone_long_2d8678], xmm0
.L182892:
	vmovss xmm0, dword ptr [rip + drone_data_2d86ec]
	vxorps xmm1, xmm1, xmm1
	vucomiss xmm0, xmm1
	jne .L181451
	jp .L181451
	vmovss xmm0, dword ptr [rip + drone_int_2d8684]
	vucomiss xmm0, dword ptr [rip + int_240864]
	jb .L181451
	vmovss xmm0, dword ptr [rip + drone_data_2d8664]
	call absolute_value_drone
	vucomiss xmm0, dword ptr [rip + drone_int_2404b8]
	jb .L181451
	mov rax, qword ptr [rbp - 176]
	vmovss xmm1, dword ptr [rbp - 240]
	mov rdi, r15
	xor esi, esi
	vmovss xmm0, dword ptr [rax + 580]
	call record_drone_trick
	mov dword ptr [rip + drone_data_2d86ec], 1057803469
	vbroadcastss xmm2, dword ptr [rip + int_240558]
	vbroadcastss xmm3, dword ptr [rip + int_24004c]
	vxorps xmm1, xmm1, xmm1
	vmovss xmm0, dword ptr [rip + drone_data_2d8664]
	vcmpltss xmm1, xmm1, xmm0
	vblendvps xmm1, xmm3, xmm2, xmm1
	vsubss xmm0, xmm0, xmm1
	vmovss dword ptr [rip + drone_data_2d8664], xmm0
	and dword ptr [rip + drone_int_2d8684], 0
	and dword ptr [rip + drone_int_2d8670], 0
	jmp .L181451
.L182952:
	vucomiss xmm1, dword ptr [rip + int_2402d4]
	vmovss dword ptr [rbp - 64], xmm4
	jb .L182222
	vaddss xmm1, xmm1, dword ptr [rip + int_23fd94]
	vucomiss xmm0, xmm1
	jbe .L182222
	vmovss xmm0, dword ptr [rbp - 116]
	call absolute_value_drone
	vmovss xmm1, dword ptr [rip + int_240580]
	vmovss xmm3, dword ptr [rip + int_240038]
	vucomiss xmm1, xmm0
	jbe .L182222
	vmovaps xmm0, xmmword ptr [rbp - 304]
	call absolute_value_drone
	vmovss xmm1, dword ptr [rip + int_240580]
	vmovss xmm3, dword ptr [rip + int_240038]
	vucomiss xmm1, xmm0
	jbe .L182222
	vmovss xmm0, dword ptr [rip + data_2d8060]
	vmovss xmm1, dword ptr [rbp - 64]
	vucomiss xmm0, dword ptr [rip + int_23ffdc]
	jbe .L18221b
	vmovss xmm0, dword ptr [rip + int_2403d4]
	vucomiss xmm0, xmm1
	jb .L18221b
	vmovss xmm0, dword ptr [rip + drone_int_2d8704]
	vxorps xmm1, xmm1, xmm1
	vucomiss xmm0, xmm1
	jne .L18221b
	jp .L18221b
	mov rax, qword ptr [rbp - 176]
	vmovss xmm0, dword ptr [rax + 580]
	push 12
	pop rsi
	vmovss xmm1, dword ptr [rbp - 240]
	mov rdi, r15
	call record_drone_trick
	vmovss xmm3, dword ptr [rip + int_240038]
	mov dword ptr [rip + drone_int_2d8704], 1065353216
	jmp .L18221b
.L182a44:
	vmovss xmm0, dword ptr [rip + drone_int_2d8674]
	vsubss xmm0, xmm0, dword ptr [rbp - 192]
	vucomiss xmm0, dword ptr [rip + int_240a64]
	jb .L1826d5
	vmovss xmm0, dword ptr [rip + int_24033c]
	vucomiss xmm0, dword ptr [rip + drone_velocity_z]
	jbe .L1826d5
	mov rax, qword ptr [rbp - 176]
	vmovss xmm0, dword ptr [rax + 580]
	push 3
	pop rsi
	vmovss xmm1, dword ptr [rbp - 240]
	mov rdi, r15
	call record_drone_trick
	vbroadcastss xmm0, dword ptr [rip + int_24099c]
	vmovlps qword ptr [rip + drone_long_2d86e8], xmm0
	jmp .L181444
	.size update_drone_flight, . - update_drone_flight
.endif

// Levels the drone from its heading and zeroes its rates.
.ifndef FROM_C_reset_drone_attitude
	.section .text.reset_drone_attitude,"ax",@progbits
	.globl reset_drone_attitude
	.type reset_drone_attitude,@function
reset_drone_attitude:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 24
	vmovsd xmm0, qword ptr [rip + drone_angle_values]
	lea rbx, [rbp - 24]
	mov rdi, rbx
	vmovsd qword ptr [rbx], xmm0
	and dword ptr [rbx + 8], 0
	call normalize_drone_vector
	vmovss xmm1, dword ptr [rip + int_240a60]
	lea rcx, [rip + fpv_drone_data]
	vucomiss xmm1, xmm0
	vmovsd xmm0, qword ptr [rbx]
	seta al
	and dword ptr [rip + drone_int_2d8048], 0
	vmovd xmm1, eax
	xor eax, eax
	vpbroadcastb xmm1, xmm1
	vpslld xmm1, xmm1, 31
	vblendvps xmm0, xmm0, xmmword ptr [rip + block_242250], xmm1
	vbroadcastss xmm1, dword ptr [rip + int_2402b4]
	vxorps xmm1, xmm0, xmm1
	vextractps dword ptr [rip + drone_forward_vector], xmm0, 1
	vmovss dword ptr [rip + drone_int_2d8044], xmm1
	vmovaps xmm1, xmmword ptr [rip + block_2414b0]
	vmovlps qword ptr [rip + drone_angle_values], xmm0
	vmovups xmmword ptr [rip + drone_orientation], xmm1
	mov byte ptr [rip + data_2d80db], 0
.L18367a:
	cmp rax, 3
	je .L183694
	and dword ptr [rcx + 4*rax + 28], 0
	and dword ptr [rcx + 4*rax + 120], 0
	and dword ptr [rcx + 4*rax + 76], 0
	inc rax
	jmp .L18367a
.L183694:
	add rsp, 24
	pop rbx
	pop rbp
	ret
	.size reset_drone_attitude, . - reset_drone_attitude
.endif

// Initialises the drone's motor state once.
.ifndef FROM_C_arm_drone
	.section .text.arm_drone,"ax",@progbits
	.globl arm_drone
	.type arm_drone,@function
arm_drone:
	cmp byte ptr [rip + data_2d80d8], 0
	jne .L1836d0
	mov rax, qword ptr [rip + drone_physics_parameters]
	vmovss xmm0, dword ptr [rip + data_2d8088]
	vmovss xmm1, dword ptr [rax + 164]
	vmulss xmm1, xmm1, dword ptr [rip + int_24006c]
	vucomiss xmm0, xmm1
	jb .L1836d0
	and dword ptr [rip + data_2d8088], 0
.L1836d0:
	mov byte ptr [rip + data_2d80db], 0
	and dword ptr [rip + drone_peak_impact_value], 0
	mov byte ptr [rip + data_2d80d8], 1
	ret
	.size arm_drone, . - arm_drone
.endif

// Computes motor output from the craft's parameters and speed.
.ifndef FROM_C_compute_motor_thrust
	.section .text.compute_motor_thrust,"ax",@progbits
	.globl compute_motor_thrust
	.type compute_motor_thrust,@function
compute_motor_thrust:
	vmovss xmm3, dword ptr [rdi + 112]
	vmovss xmm2, dword ptr [rdi + 96]
	vmulss xmm3, xmm3, dword ptr [rdi + 124]
	vmulss xmm3, xmm0, xmm3
	vmulss xmm3, xmm0, xmm3
	vmulss xmm0, xmm0, dword ptr [rdi + 116]
	vmulss xmm3, xmm2, xmm3
	vdivss xmm3, xmm3, dword ptr [rip + drone_int_240114]
	vdivss xmm0, xmm0, xmm2
	vaddss xmm2, xmm3, dword ptr [rdi + 104]
	vfmadd132ss xmm2, xmm0, dword ptr [rdi + 100]
	vdivss xmm0, xmm2, xmm1
	ret
	.size compute_motor_thrust, . - compute_motor_thrust
.endif

// Computes a reference speed from mass and thrust factors.
.ifndef FROM_C_compute_propeller_reference_speed
	.section .text.compute_propeller_reference_speed,"ax",@progbits
	.globl compute_propeller_reference_speed
	.type compute_propeller_reference_speed,@function
compute_propeller_reference_speed:
	vmovss xmm1, dword ptr [rdi + 112]
	vmovss xmm2, dword ptr [rdi + 128]
	vmovss xmm0, dword ptr [rdi + 72]
	vmulss xmm1, xmm1, dword ptr [rip + int_24033c]
	vaddss xmm2, xmm2, dword ptr [rip + int_23fd10]
	vmulss xmm0, xmm0, dword ptr [rip + int_23fe0c]
	vmulss xmm1, xmm1, xmm2
	vdivss xmm0, xmm0, xmm1
	vsqrtss xmm0, xmm0, xmm0
	ret
	.size compute_propeller_reference_speed, . - compute_propeller_reference_speed
.endif

// Returns a scaled magnitude of two stored components.
.ifndef FROM_C_get_drone_stick_magnitude
	.section .text.get_drone_stick_magnitude,"ax",@progbits
	.globl get_drone_stick_magnitude
	.type get_drone_stick_magnitude,@function
get_drone_stick_magnitude:
	vmovss xmm1, dword ptr [rdi + 92]
	vmovss xmm0, dword ptr [rdi + 88]
	vmulss xmm1, xmm1, xmm1
	vfmadd231ss xmm1, xmm0, xmm0
	vsqrtss xmm0, xmm1, xmm1
	vmulss xmm0, xmm0, dword ptr [rip + int_2405d8]
	ret
	.size get_drone_stick_magnitude, . - get_drone_stick_magnitude
.endif

// Turns a stick value into a rotation rate using the rate settings.
.ifndef FROM_C_apply_stick_rate_curve
	.section .text.apply_stick_rate_curve,"ax",@progbits
	.globl apply_stick_rate_curve
	.type apply_stick_rate_curve,@function
apply_stick_rate_curve:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 16
	mov ebx, esi
	mov r14, rdi
	vmovss dword ptr [rbp - 20], xmm0
	call absolute_value_drone
	mov eax, ebx
	cmp byte ptr [r14 + 20], 0
	movzx ecx, byte ptr [r14 + rax + 27]
	vcvtsi2ss xmm1, xmm15, ecx
	vdivss xmm1, xmm1, dword ptr [rip + int_240a00]
	movzx ecx, byte ptr [r14 + rax + 21]
	movzx eax, byte ptr [r14 + rax + 24]
	vcvtsi2ss xmm2, xmm15, ecx
	vcvtsi2ss xmm5, xmm15, eax
	je .L183910
	vmovss xmm4, dword ptr [rip + int_23fd18]
	vmovss xmm6, dword ptr [rbp - 20]
	vsubss xmm3, xmm5, xmm2
	vcmpltss xmm5, xmm2, xmm5
	vmulss xmm3, xmm3, xmm4
	vmulss xmm2, xmm6, xmm2
	vandps xmm3, xmm5, xmm3
	vmulss xmm5, xmm6, xmm0
	vmulss xmm3, xmm0, xmm3
	vmulss xmm5, xmm0, xmm5
	vmulss xmm5, xmm0, xmm5
	vmulss xmm0, xmm0, xmm5
	vmovss xmm5, dword ptr [rip + int_23fd10]
	vsubss xmm5, xmm5, xmm1
	vmulss xmm5, xmm6, xmm5
	vfmadd231ss xmm5, xmm1, xmm0
	vmulss xmm0, xmm5, xmm3
	vfmadd231ss xmm0, xmm4, xmm2
	jmp .L1839bb
.L183910:
	vmovss xmm4, dword ptr [rbp - 20]
	vmovss dword ptr [rbp - 24], xmm5
	vmulss xmm3, xmm4, xmm0
	vmulss xmm3, xmm0, xmm3
	vmulss xmm3, xmm0, xmm3
	vmovss xmm0, dword ptr [rip + int_23fd10]
	vsubss xmm0, xmm0, xmm1
	vmulss xmm0, xmm4, xmm0
	vfmadd231ss xmm0, xmm1, xmm3
	vdivss xmm1, xmm2, dword ptr [rip + int_240a00]
	vmovss xmm3, dword ptr [rip + int_2401d4]
	vaddss xmm2, xmm1, dword ptr [rip + int_23fd6c]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x71,0x99,0x15,0x2c,0xc9,0x0b,0x00
.else
	.byte 0xc4,0xe2,0x71,0x99,0x15,0xb2,0xc9,0x0b,0x00
.endif
	vcmpltss xmm3, xmm3, xmm1
	vblendvps xmm1, xmm1, xmm2, xmm3
	vmulss xmm1, xmm1, dword ptr [rip + int_240554]
	vmulss xmm1, xmm0, xmm1
	vmovss dword ptr [rbp - 20], xmm1
	call absolute_value_drone
	vmulss xmm0, xmm0, dword ptr [rbp - 24]
	vmovss xmm1, dword ptr [rip + int_23fd10]
	vbroadcastss xmm2, dword ptr [rip + int_2403c8]
	vdivss xmm0, xmm0, dword ptr [rip + int_240a00]
	vsubss xmm0, xmm1, xmm0
	vminss xmm1, xmm1, xmm0
	vcmpltss xmm0, xmm0, dword ptr [rip + int_2403c8]
	vblendvps xmm0, xmm1, xmm2, xmm0
	vmovss xmm2, dword ptr [rbp - 20]
	vdivss xmm0, xmm2, xmm0
.L1839bb:
	add rsp, 16
	pop rbx
	pop r14
	pop rbp
	ret
	.size apply_stick_rate_curve, . - apply_stick_rate_curve
.endif

// Linearly interpolates a value from a curve of points.
.ifndef FROM_C_interpolate_ten_point_curve
	.section .text.interpolate_ten_point_curve,"ax",@progbits
	.globl interpolate_ten_point_curve
	.type interpolate_ten_point_curve,@function
interpolate_ten_point_curve:
	vmovss xmm1, dword ptr [rip + int_23fd10]
	vmovss xmm2, dword ptr [rip + int_23fd18]
	vxorps xmm3, xmm3, xmm3
	vminss xmm1, xmm1, xmm0
	vcmpltss xmm0, xmm0, xmm3
	vmulss xmm1, xmm1, xmm2
	vandnps xmm0, xmm0, xmm1
	vucomiss xmm0, xmm2
	vcvttss2si eax, xmm0
	push 9
	pop rcx
	cmovb ecx, eax
	movsxd rax, ecx
	vmovss xmm1, dword ptr [rdi + 4*rax]
	vmovss xmm2, dword ptr [rdi + 4*rax + 4]
	vcvtsi2ss xmm3, xmm15, eax
	vsubss xmm0, xmm0, xmm3
	vsubss xmm2, xmm2, xmm1
	vfmadd213ss xmm0, xmm2, xmm1
	ret
	.size interpolate_ten_point_curve, . - interpolate_ten_point_curve
.endif

// Banks the trick combo score and keeps the best.
.ifndef FROM_C_finish_trick_combo
	.section .text.finish_trick_combo,"ax",@progbits
	.globl finish_trick_combo
	.type finish_trick_combo,@function
finish_trick_combo:
	cmp dword ptr [rip + drone_trick_count], 0
	je .L183aed
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov ebx, edi
	call compute_combo_score
	mov r14d, eax
	mov dword ptr [rip + int_2d8838], eax
	call get_combo_multiplier
	mov dword ptr [rip + int_2d8834], eax
	xor eax, eax
	xor ecx, ecx
	cmp ebx, 2
	lea rdx, [rip + drone_data_244038]
	mov dword ptr [rip + drone_combo_state], ebx
	sete cl
	cmove eax, r14d
	vmovss xmm0, dword ptr [rdx + 4*rcx]
	vmovss dword ptr [rip + drone_combo_message_time], xmm0
	add eax, dword ptr [rip + int_2d883c]
	mov dword ptr [rip + int_2d883c], eax
	mov ecx, dword ptr [rip + drone_combo_score]
	cmp eax, ecx
	cmovbe eax, ecx
	mov dword ptr [rip + drone_combo_score], eax
	and dword ptr [rip + drone_trick_count], 0
	and dword ptr [rip + drone_combo_time_left], 0
	mov byte ptr [rip + drone_byte_2d8858], 0
	and dword ptr [rip + int_2d8854], 0
	pop rbx
	pop r14
	pop rbp
.L183aed:
	ret
	.size finish_trick_combo, . - finish_trick_combo
.endif

// Sets the motor speeds to a value and clears related state.
.ifndef FROM_C_reset_motor_state
	.section .text.reset_motor_state,"ax",@progbits
	.globl reset_motor_state
	.type reset_motor_state,@function
reset_motor_state:
	and dword ptr [rip + drone_data_2d868c], 0
	and dword ptr [rip + drone_int_2d8684], 0
	and dword ptr [rip + drone_int_2d8670], 0
	and dword ptr [rip + drone_int_2d8668], 0
	and qword ptr [rip + long_2d8660], 0
	vmovss dword ptr [rip + drone_data_2d867c], xmm0
	vmovss dword ptr [rip + drone_long_2d8678], xmm0
	and qword ptr [rip + drone_long_2d86cc], 0
	vxorps xmm0, xmm0, xmm0
	vmovups xmmword ptr [rip + drone_block_2d86bc], xmm0
	ret
	.size reset_motor_state, . - reset_motor_state
.endif

// Adds a trick to the combo, reducing points for repeats.
.ifndef FROM_C_record_drone_trick
	.section .text.record_drone_trick,"ax",@progbits
	.globl record_drone_trick
	.type record_drone_trick,@function
record_drone_trick:
	mov r8d, dword ptr [rip + drone_trick_count]
	xor ecx, ecx
	xor r9d, r9d
	mov eax, r8d
	sar eax, 31
	andn eax, eax, r8d
	imul rdx, rax, 12
	lea rax, [rip + fpv_drone_data]
.L183b59:
	cmp rdx, r9
	je .L183b7a
	movzx r10d, byte ptr [r9 + rax + 1780]
	xor r11d, r11d
	cmp esi, r10d
	sete r11b
	add r9, 12
	add ecx, r11d
	jmp .L183b59
.L183b7a:
	vcmpltss xmm0, xmm0, dword ptr [rip + int_2407dc]
	vbroadcastss xmm2, dword ptr [rip + int_23ffd4]
	vbroadcastss xmm3, dword ptr [rip + int_23fd10]
	vmovss xmm4, dword ptr [rip + int_2402c8]
	mov edx, esi
	imul r9, rdx, 20
	lea rdx, [rdi + r9]
	vblendvps xmm0, xmm3, xmm2, xmm0
	vmovss xmm3, dword ptr [rip + int_240038]
	vcmpltss xmm1, xmm4, xmm1
	vandps xmm1, xmm1, xmm3
	vaddss xmm0, xmm0, xmm1
	test r8d, r8d
	jle .L183c0f
	cmp byte ptr [rdi + r9 + 18], 0
	je .L183c0f
	lea edi, [r8 - 1]
	mov edi, edi
	imul r9, rdi, 12
	movzx r10d, byte ptr [r9 + rax + 1780]
	cmp esi, r10d
	jne .L183c0f
	lea r9, [r9 + rax + 1780]
	vmovss xmm1, dword ptr [rip + drone_flight_clock]
	vmovss xmm3, dword ptr [rip + int_23fd10]
	vsubss xmm2, xmm1, dword ptr [r9 + 8]
	vucomiss xmm3, xmm2
	jae .L183cd4
.L183c0f:
	cmp r8d, 24
	jne .L183c50
	xor edi, edi
.L183c17:
	cmp rdi, 276
	je .L183c46
	mov r8d, dword ptr [rdi + rax + 1800]
	mov dword ptr [rdi + rax + 1788], r8d
	mov r8, qword ptr [rdi + rax + 1792]
	mov qword ptr [rdi + rax + 1780], r8
	add rdi, 12
	jmp .L183c17
.L183c46:
	mov r8d, dword ptr [rip + drone_trick_count]
	dec r8d
.L183c50:
	movsxd rdi, r8d
	lea r9d, [r8 + 1]
	imul r8, rdi, 12
	mov dword ptr [rip + drone_trick_count], r9d
	mov byte ptr [r8 + rax + 1780], sil
	mov byte ptr [r8 + rax + 1781], 1
	vmovss xmm1, dword ptr [rip + drone_flight_clock]
.L183c7b:
	movzx edx, word ptr [rdx + 16]
	cmp ecx, 2
	vcvtsi2ss xmm2, xmm15, edx
	vmulss xmm0, xmm0, xmm2
	push 2
	pop rdx
	cmovl edx, ecx
	lea rsi, [rip + drone_data_27cfc0]
	movsxd rcx, edx
	vmulss xmm0, xmm0, dword ptr [rsi + 4*rcx]
	imul rcx, rdi, 12
	vmovss dword ptr [rcx + rax + 1784], xmm0
	vmovss dword ptr [rcx + rax + 1788], xmm1
	mov dword ptr [rip + drone_combo_time_left], 1077936128
	mov dword ptr [rip + int_2d8850], 1058642330
	mov dword ptr [rip + drone_combo_state], 1
	ret
.L183cd4:
	mov sil, byte ptr [r9 + 1]
	inc sil
	mov byte ptr [r9 + 1], sil
	cmp sil, 2
	je .L183d03
	movzx esi, sil
	vmovss xmm2, dword ptr [rip + int_23ff68]
	add esi, -3
	vcvtsi2ss xmm3, xmm15, esi
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x61,0xa9,0x15,0x3b,0xc6,0x0b,0x00
.else
	.byte 0xc4,0xe2,0x61,0xa9,0x15,0xc1,0xc6,0x0b,0x00
.endif
	jmp .L183d0b
.L183d03:
	vmovss xmm2, dword ptr [rip + int_23fd78]
.L183d0b:
	vmulss xmm0, xmm0, xmm2
	cmp ecx, 2
	push 1
	pop rsi
	cmovge esi, ecx
	dec esi
	mov ecx, esi
	jmp .L183c7b
	.size record_drone_trick, . - record_drone_trick
.endif

// Sums trick points and multiplies by the combo multiplier.
.ifndef FROM_C_compute_combo_score
	.section .text.compute_combo_score,"ax",@progbits
	.globl compute_combo_score
	.type compute_combo_score,@function
compute_combo_score:
	mov eax, dword ptr [rip + drone_trick_count]
	vxorps xmm0, xmm0, xmm0
	lea rdx, [rip + fpv_drone_data]
	mov ecx, eax
	sar ecx, 31
	andn eax, ecx, eax
	xor ecx, ecx
	imul rax, rax, 12
.L183d42:
	cmp rax, rcx
	je .L183d56
	vaddss xmm0, xmm0, dword ptr [rcx + rdx + 1784]
	add rcx, 12
	jmp .L183d42
.L183d56:
	push rbp
	mov rbp, rsp
	sub rsp, 16
	vmovss dword ptr [rbp - 4], xmm0
	call get_combo_multiplier
	vmovss xmm1, dword ptr [rbp - 4]
	vcvtsi2ss xmm0, xmm15, eax
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x71,0xa9,0x05,0xbe,0xc3,0x0b,0x00
.else
	.byte 0xc4,0xe2,0x71,0xa9,0x05,0x44,0xc4,0x0b,0x00
.endif
	vcvttss2si rax, xmm0
	add rsp, 16
	pop rbp
	ret
	.size compute_combo_score, . - compute_combo_score
.endif

// Counts distinct tricks, from 1 to 10.
.ifndef FROM_C_get_combo_multiplier
	.section .text.get_combo_multiplier,"ax",@progbits
	.globl get_combo_multiplier
	.type get_combo_multiplier,@function
get_combo_multiplier:
	mov eax, dword ptr [rip + drone_trick_count]
	lea rdx, [rip + fpv_drone_data]
	xor esi, esi
	mov ecx, eax
	sar ecx, 31
	andn eax, ecx, eax
	imul rcx, rax, 12
	xor eax, eax
.L183da4:
	cmp rcx, rsi
	je .L183dba
	mov dil, byte ptr [rsi + rdx + 1780]
	add rsi, 12
	bts eax, edi
	jmp .L183da4
.L183dba:
	popcnt ecx, eax
	cmp ecx, 10
	push 10
	pop rdx
	cmovb edx, ecx
	test eax, eax
	push 1
	pop rax
	cmovne eax, edx
	ret
	.size get_combo_multiplier, . - get_combo_multiplier
.endif

// Unsure: puts the player into or out of a pose when the drone mode changes.
.ifndef FROM_C_set_drone_pilot_stance
	.section .text.set_drone_pilot_stance,"ax",@progbits
	.globl set_drone_pilot_stance
	.type set_drone_pilot_stance,@function
set_drone_pilot_stance:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 152
	vmovaps ymm0, ymmword ptr [rip + drone_block_2450e0]
	mov eax, 3212836864
	vmovups ymmword ptr [rbp - 96], ymm0
	mov qword ptr [rbp - 64], rax
	and qword ptr [rbp - 56], 0
	cmp edi, dword ptr [rip + drone_int_2d8878]
	je .L188051
	mov ebx, edi
	lea rdi, [rbp - 48]
	vzeroupper
	call get_player_ped
	test rax, rax
	je .L188051
	mov r14, qword ptr [rbp - 48]
	mov r15, qword ptr [rbp - 40]
	mov qword ptr [rbp - 112], r14
	mov qword ptr [rbp - 104], r15
	test ebx, ebx
	je .L187ffe
	lea rdi, [rbp - 48]
	lea rsi, [rbp - 176]
	call get_ped_vehicle
	test rax, rax
	jne .L188051
	call has_free_task_slots
	test eax, eax
	je .L188051
	lea rsi, [rbp - 112]
	push 8
	pop rdx
	mov edi, NATIVE_TASK_START_SCENARIO_IN_PLACE_HASH
	jmp .L188043
.L187ffe:
	lea rsi, [rbp - 48]
	push 3
	pop rdx
	mov edi, NATIVE_IS_PED_USING_ANY_SCENARIO
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	test al, 1
	je .L18804b
	vmovaps ymm0, ymmword ptr [rip + block_244a20]
	lea rsi, [rbp - 176]
	mov qword ptr [rsi], r14
	mov qword ptr [rsi + 8], r15
	vmovups ymmword ptr [rsi + 16], ymm0
	and qword ptr [rsi + 48], 0
	push 7
	pop rdx
	mov edi, NATIVE_CLEAR_PED_TASKS_ADVANCED
.L188043:
	vzeroupper
	call call_native_no_result_buffer
.L18804b:
	mov dword ptr [rip + drone_int_2d8878], ebx
.L188051:
	add rsp, 152
	pop rbx
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
	.size set_drone_pilot_stance, . - set_drone_pilot_stance
.endif

// Places the drone at a position and heading and zeroes its state.
.ifndef FROM_C_reset_drone_at_position
	.section .text.reset_drone_at_position,"ax",@progbits
	.globl reset_drone_at_position
	.type reset_drone_at_position,@function
reset_drone_at_position:
	push rbp
	mov rbp, rsp
	sub rsp, 16
	mov rax, rdi
	vbroadcastss xmm3, dword ptr [rip + int_2402b4]
	mov rdx, qword ptr [rip + fpv_drone_data]
	mov rcx, qword ptr [rip + drone_physics_parameters]
	vmovss xmm2, dword ptr [rax + 8]
	vmovsd xmm4, qword ptr [rax]
	movabs rax, 4575657221408423936
	mov edi, dword ptr [rdx + 72]
	vxorps xmm3, xmm0, xmm3
	add rdi, rdx
	vmovsd qword ptr [rip + drone_position_xy], xmm4
	vmovss dword ptr [rip + drone_position_z], xmm2
	and qword ptr [rip + drone_velocity_xy], 0
	and dword ptr [rip + drone_velocity_z], 0
	vmovss dword ptr [rip + drone_forward_vector], xmm1
	vmovss dword ptr [rip + drone_int_2d8044], xmm3
	and dword ptr [rip + drone_int_2d8048], 0
	vmovss dword ptr [rip + drone_angle_values], xmm0
	vmovss dword ptr [rip + data_2d8050], xmm1
	mov qword ptr [rip + drone_data_2d805c], rax
	vxorps xmm0, xmm0, xmm0
	mov eax, 2654435769
	and qword ptr [rip + drone_orientation], 0
	vmovups ymmword ptr [rip + drone_block_2d80a4], ymm0
	vmovups ymmword ptr [rip + drone_motor_state], ymm0
	vmovups ymmword ptr [rip + drone_throttle_state], ymm0
	vmovups ymmword ptr [rip + drone_data_2d80b4], ymm0
	mov qword ptr [rip + drone_status_block], rax
	vmovss xmm0, dword ptr [rcx + 160]
	vmovss dword ptr [rbp - 4], xmm0
	vmovss xmm0, dword ptr [rip + int_23fd10]
	vzeroupper
	call interpolate_ten_point_curve
	vmulss xmm0, xmm0, dword ptr [rbp - 4]
	xor eax, eax
	vmovss dword ptr [rip + drone_throttle_state], xmm0
	mov dword ptr [rip + int_2d8864], eax
	mov byte ptr [rip + byte_2d886c], 1
	and dword ptr [rip + int_2d8640], 0
	mov dword ptr [rip + drone_pending_buttons], eax
	and dword ptr [rip + drone_heading_degrees], 0
	mov eax, dword ptr [rip + drone_mode_index]
	mov dword ptr [rip + drone_applied_mode], eax
	add rsp, 16
	pop rbp
	ret
	.size reset_drone_at_position, . - reset_drone_at_position
.endif

// Raycasts for the drone and returns the hit point and normal.
.ifndef FROM_C_raycast_drone
	.section .text.raycast_drone,"ax",@progbits
	.globl raycast_drone
	.type raycast_drone,@function
raycast_drone:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 24
	mov rbx, rcx
	mov rcx, qword ptr [rip + long_2f4920]
	mov r14, rdx
	xor r15d, r15d
	push 23
	pop rdx
	lea r8, [rbp - 48]
	xor r9d, r9d
	call cast_ray
	test eax, eax
	je .L1881da
	mov eax, dword ptr [rbp - 40]
	mov dword ptr [r14 + 8], eax
	mov rax, qword ptr [rbp - 48]
	mov qword ptr [r14], rax
	mov eax, dword ptr [rip + raycast_hit_position_z]
	mov dword ptr [rbx + 8], eax
	mov rax, qword ptr [rip + raycast_hit_position_xy]
	mov qword ptr [rbx], rax
	push 1
	pop r15
.L1881da:
	mov eax, r15d
	add rsp, 24
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size raycast_drone, . - raycast_drone
.endif
