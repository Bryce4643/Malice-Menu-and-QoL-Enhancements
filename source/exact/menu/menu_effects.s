// The exact code of menu/menu_effects.c, function by function. Assembled, it is byte for byte what the original has.
	.include "menu/names.inc"
	.intel_syntax noprefix

// Unsure: calls one native to end something the menu started and clears the flag.
.ifndef FROM_C_stop_held_native_effect
	.section .text.stop_held_native_effect,"ax",@progbits
	.globl stop_held_native_effect
	.type stop_held_native_effect,@function
stop_held_native_effect:
	cmp dword ptr [rip + scene_load_handle], 0
	je .L4a8e4
	push rbp
	mov rbp, rsp
	sub rsp, 16
	and qword ptr [rsp], 0
	mov edi, NATIVE_LOAD_SCENE_STOP
	xor esi, esi
	xor edx, edx
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_with_arguments
	add rsp, 16
	pop rbp
.L4a8e4:
	and dword ptr [rip + scene_load_handle], 0
	ret
	.size stop_held_native_effect, . - stop_held_native_effect
.endif

// Unsure: builds and queues geometry for an effect drawn by the render hook.
.ifndef FROM_C_update_overlay_effect_geometry
	.section .text.update_overlay_effect_geometry,"ax",@progbits
	.globl update_overlay_effect_geometry
	.type update_overlay_effect_geometry,@function
update_overlay_effect_geometry:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 600
	mov r14, qword ptr [rip + long_2f6040]
	mov r15d, esi
	test edi, edi
	je .La9c1e
	cmp dword ptr [rip + menu_effects_int_2f6048], 0
	jne .La9c08
	cmp dword ptr [rip + menu_effects_int_2f604c], 0
	je .La9c1e
.La9c08:
	call is_game_flag_set
	test eax, eax
	jne .La9c1e
	cmp dword ptr [rip + player_state_flags], 0
	je .La9cfb
.La9c1e:
	xor ebx, ebx
.La9c20:
	test r14, r14
	je .Lac0a9
	test bl, bl
	je .La9c3c
	test r15b, 21
	je .La9ca7
	mov eax, dword ptr [r14 + 45064]
	jmp .La9c55
.La9c3c:
	mov eax, dword ptr [r14 + 45064]
	test eax, eax
	jne .La9c55
	cmp qword ptr [rip + overlay_effect_texture], 0
	je .Lac0a9
.La9c55:
	test eax, eax
	je .La9c6f
	mov ecx, 45204
	xor eax, eax
	mov rdi, r14
	rep stosb byte ptr es:[rdi], al
	push 4
	pop rdi
	xor esi, esi
	call set_flag_bits
.La9c6f:
	cmp qword ptr [rip + overlay_effect_texture], 0
	sete al
	or bl, al
	jne .La9c98
	lea rdi, [rip + overlay_effect_texture]
	call queue_deferred_release
	test eax, eax
	je .La9c98
	mov dword ptr [rip + overlay_vertex_count], 0
.La9c98:
	mov dword ptr [rip + menu_effects_int_2f606c], 0
	jmp .Lac0a9
.La9ca7:
	vxorps xmm0, xmm0, xmm0
	vmovaps xmmword ptr [rbp - 624], xmm0
	mov eax, dword ptr [rip + overlay_vertex_count]
	mov qword ptr [rbp - 88], r14
	mov dword ptr [rbp - 200], r15d
	cmp eax, 256
	jb .La9d0a
	mov eax, dword ptr [rip + overlay_vertex_count]
	cmp eax, 256
	jne .Laa431
	mov eax, dword ptr [rip + menu_frame_counter]
	mov dword ptr [rip + menu_effects_int_2f6064], eax
	mov rax, qword ptr [rip + overlay_effect_texture]
	mov qword ptr [rbp - 232], rax
	jmp .Laa43c
.La9cfb:
	call is_sky_switch_active
	test eax, eax
	sete bl
	jmp .La9c20
.La9d0a:
	cmp qword ptr [rip + overlay_effect_texture], 0
	jne .La9d32
	lea rdi, [rip + overlay_effect_texture]
	mov esi, 1024
	mov edx, 256
	call create_paint_texture
	test eax, eax
	je .Laa41f
.La9d32:
	vmovss xmm2, dword ptr [rip + int_240138]
	vmovss xmm0, dword ptr [rip + int_23fd10]
	mov rax, qword ptr [rip + menu_effects_long_2f6058]
	lea r15, [rbp - 528]
	xor ecx, ecx
	mov qword ptr [rbp - 232], 0
	mov qword ptr [rbp - 376], rax
.La9d64:
	cmp ecx, 6
	je .Laa43c
	mov eax, dword ptr [rip + overlay_vertex_count]
	cmp eax, 255
	ja .Laa43c
	mov dword ptr [rbp - 204], ecx
	vmovaps xmm3, xmm0
	xor r13d, r13d
	mov r12d, dword ptr [rip + overlay_vertex_count]
	lea eax, [r12 + 1]
	mov dword ptr [rip + overlay_vertex_count], eax
	mov eax, r12d
	and eax, 127
	mov ebx, dword ptr [rip + menu_effects_int_2f6060]
	vcvtsi2ss xmm0, xmm15, eax
	mov eax, r12d
	shr eax, 7
	imul r14d, eax, 14
	imul ebx, r12d
	add rbx, qword ptr [rbp - 376]
	vaddss xmm0, xmm0, xmm2
	vmulss xmm1, xmm0, dword ptr [rip + menu_effects_int_23ff10]
	vmulss xmm0, xmm0, dword ptr [rip + int_2400e4]
	vaddss xmm4, xmm1, xmm3
	vmulss xmm1, xmm4, xmm4
	vmovss dword ptr [rbp - 240], xmm4
	vmovss dword ptr [rbp - 44], xmm1
	vmovss xmm1, dword ptr [rip + int_2403d0]
	vmovaps xmm5, xmm1
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x59,0xb9,0x2d,0x54,0x62,0x19,0x00
.else
	.byte 0xc4,0xe2,0x59,0xb9,0x2d,0x99,0x65,0x19,0x00
.endif
	vmovss dword ptr [rbp - 288], xmm5
	vmovaps xmm5, xmm1
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x59,0xb9,0x2d,0xcf,0x66,0x19,0x00
.else
	.byte 0xc4,0xe2,0x59,0xb9,0x2d,0x14,0x6a,0x19,0x00
.endif
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x59,0xb9,0x0d,0x5e,0x6c,0x19,0x00
.else
	.byte 0xc4,0xe2,0x59,0xb9,0x0d,0x9f,0x6f,0x19,0x00
.endif
	vmovss xmm4, dword ptr [rip + int_23ff68]
	vmovss dword ptr [rbp - 576], xmm5
	vaddss xmm5, xmm0, xmm3
	vmovss xmm0, dword ptr [rip + int_24005c]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x51,0xa9,0x25,0xd9,0x5e,0x19,0x00
.else
	.byte 0xc4,0xe2,0x51,0xa9,0x25,0x22,0x62,0x19,0x00
.endif
	vmovss dword ptr [rbp - 280], xmm1
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x51,0xa9,0x05,0xe4,0x61,0x19,0x00
.else
	.byte 0xc4,0xe2,0x51,0xa9,0x05,0x29,0x65,0x19,0x00
.endif
	vmovss dword ptr [rbp - 80], xmm5
	vmovss dword ptr [rbp - 368], xmm4
	vmulss xmm0, xmm5, xmm0
	vmovss dword ptr [rbp - 60], xmm0
	vsubss xmm0, xmm3, xmm5
	vmovss xmm3, dword ptr [rip + int_2408d8]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x51,0xa9,0x1d,0x6d,0x6c,0x19,0x00
.else
	.byte 0xc4,0xe2,0x51,0xa9,0x1d,0xae,0x6f,0x19,0x00
.endif
	vsqrtss xmm0, xmm0, xmm0
	vmulss xmm0, xmm0, dword ptr [rip + int_23ffdc]
	vmovss dword ptr [rbp - 320], xmm3
	vmovss dword ptr [rbp - 256], xmm0
.La9e9b:
	cmp r13, 1024
	je .Laa40a
	mov eax, r13d
	cmp r13, 895
	ja .Laa1ff
	and eax, 63
	vmovss xmm1, dword ptr [rip + int_23ffc8]
	vcvtsi2ss xmm0, xmm15, eax
	mov eax, r13d
	shr eax, 6
	add eax, r14d
	vaddss xmm0, xmm0, xmm2
	vmulss xmm0, xmm0, dword ptr [rip + int_240340]
	vaddss xmm0, xmm0, xmm1
	vmovaps xmmword ptr [rbp - 128], xmm0
	vcvtsi2ss xmm0, xmm15, eax
	vdivss xmm0, xmm0, dword ptr [rip + int_240508]
	vmulss xmm1, xmm0, dword ptr [rip + int_23fc0c]
	vmovss dword ptr [rbp - 56], xmm0
	vmovss xmm0, dword ptr [rip + int_2401d4]
	vfmadd231ss xmm1, xmm0, dword ptr [rbp - 80]
	vmovss xmm0, dword ptr [rip + int_240a64]
	push 4
	pop rdi
	push 11
	pop rsi
	call get_tiled_value_noise
	vmovss xmm1, dword ptr [rip + int_24022c]
	vmovss xmm2, dword ptr [rbp - 80]
	vaddss xmm0, xmm0, xmm1
	vmulss xmm1, xmm0, dword ptr [rbp - 60]
	vmovss xmm0, dword ptr [rip + int_2405d8]
	vfmadd213ss xmm1, xmm0, dword ptr [rbp - 128]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x71,0xa9,0x05,0x7c,0x63,0x19,0x00
.else
	.byte 0xc4,0xe2,0x71,0xa9,0x05,0xc1,0x66,0x19,0x00
.endif
	vmovaps xmmword ptr [rbp - 112], xmm1
	vmovss xmm1, dword ptr [rbp - 56]
	vmulss xmm1, xmm1, dword ptr [rip + int_24035c]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x69,0xb9,0x0d,0x11,0x61,0x19,0x00
.else
	.byte 0xc4,0xe2,0x69,0xb9,0x0d,0x56,0x64,0x19,0x00
.endif
	push 8
	pop rdi
	push 12
	pop rsi
	call get_tiled_value_noise
	vmovss dword ptr [rbp - 176], xmm0
	vmovss xmm0, dword ptr [rip + int_240160]
	vmovaps xmm1, xmmword ptr [rbp - 112]
	vmovss xmm2, dword ptr [rbp - 80]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x71,0xa9,0x05,0x37,0x64,0x19,0x00
.else
	.byte 0xc4,0xe2,0x71,0xa9,0x05,0x7c,0x67,0x19,0x00
.endif
	vmovss xmm1, dword ptr [rbp - 56]
	vmulss xmm1, xmm1, dword ptr [rip + menu_effects_int_24047c]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x69,0xb9,0x0d,0xf1,0x67,0x19,0x00
.else
	.byte 0xc4,0xe2,0x69,0xb9,0x0d,0x32,0x6b,0x19,0x00
.endif
	push 16
	pop rdi
	push 13
	pop rsi
	call get_tiled_value_noise
	vmovaps xmmword ptr [rbp - 224], xmm0
	vmovss xmm0, dword ptr [rip + int_24066c]
	vmovaps xmm1, xmmword ptr [rbp - 112]
	vmovss xmm2, dword ptr [rbp - 80]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x71,0xa9,0x05,0x5f,0x62,0x19,0x00
.else
	.byte 0xc4,0xe2,0x71,0xa9,0x05,0xa4,0x65,0x19,0x00
.endif
	vmovss xmm1, dword ptr [rbp - 56]
	vmulss xmm1, xmm1, dword ptr [rip + int_2401d0]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x69,0xb9,0x0d,0x29,0x5d,0x19,0x00
.else
	.byte 0xc4,0xe2,0x69,0xb9,0x0d,0x72,0x60,0x19,0x00
.endif
	push 32
	pop rdi
	push 14
	pop rsi
	call get_tiled_value_noise
	vmovaps xmm3, xmmword ptr [rbp - 224]
	vmovss xmm2, dword ptr [rbp - 176]
	vmulss xmm1, xmm3, dword ptr [rip + int_2407e0]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x69,0xb9,0x0d,0xa5,0x68,0x19,0x00
.else
	.byte 0xc4,0xe2,0x69,0xb9,0x0d,0xe6,0x6b,0x19,0x00
.endif
	vmovss xmm2, dword ptr [rbp - 80]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x79,0xb9,0x0d,0x0b,0x62,0x19,0x00
.else
	.byte 0xc4,0xe2,0x79,0xb9,0x0d,0x50,0x65,0x19,0x00
.endif
	vaddss xmm0, xmm1, dword ptr [rip + int_24022c]
	vmovss xmm1, dword ptr [rip + int_23fd10]
	vmulss xmm0, xmm0, dword ptr [rbp - 368]
	vmovss dword ptr [rbp - 176], xmm0
	vmovss xmm0, dword ptr [rip + int_2401d4]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x79,0xa9,0x1d,0x6e,0x5f,0x19,0x00
.else
	.byte 0xc4,0xe2,0x79,0xa9,0x1d,0xb3,0x62,0x19,0x00
.endif
	vbroadcastss xmm0, dword ptr [rip + int_240984]
	vandps xmm0, xmm3, xmm0
	vsubss xmm0, xmm1, xmm0
	vmovss xmm1, dword ptr [rip + int_240afc]
	vmovss dword ptr [rbp - 56], xmm0
	vxorps xmm0, xmm0, xmm0
	call smoothstep_range
	vmovss xmm1, dword ptr [rip + int_240140]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x71,0x99,0x05,0xf6,0x5e,0x19,0x00
.else
	.byte 0xc4,0xe2,0x71,0x99,0x05,0x3b,0x62,0x19,0x00
.endif
	vmulss xmm2, xmm0, dword ptr [rbp - 256]
	vbroadcastss xmm0, dword ptr [rip + int_240984]
	vandps xmm1, xmm0, xmmword ptr [rbp - 112]
	vmovss xmm0, dword ptr [rip + int_240858]
	vaddss xmm2, xmm2, xmm0
	vdivss xmm1, xmm1, xmm2
	vmovss xmm2, dword ptr [rip + int_23fd10]
	vsubss xmm2, xmm2, xmm1
	vmovss xmm1, dword ptr [rbp - 176]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x71,0x99,0x15,0x17,0x6a,0x19,0x00
.else
	.byte 0xc4,0xe2,0x71,0x99,0x15,0x58,0x6d,0x19,0x00
.endif
	vmovss xmm1, dword ptr [rbp - 80]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x71,0xb9,0x15,0x25,0x63,0x19,0x00
.else
	.byte 0xc4,0xe2,0x71,0xb9,0x15,0x6a,0x66,0x19,0x00
.endif
	vmovss xmm1, dword ptr [rip + int_240360]
	vmovss dword ptr [rbp - 176], xmm2
	call smoothstep_range
	vmovss xmm1, dword ptr [rip + int_240764]
	vmovss xmm2, dword ptr [rbp - 80]
	vmovss dword ptr [rbp - 112], xmm0
	vxorps xmm0, xmm0, xmm0
	call smoothstep_range
	vmovss dword ptr [rbp - 224], xmm0
	vmovss xmm0, dword ptr [rip + int_23fd10]
	vmovss xmm1, dword ptr [rip + int_240a28]
	vmovss xmm2, dword ptr [rbp - 80]
	call smoothstep_range
	vmovss dword ptr [rbp - 272], xmm0
	vbroadcastss xmm0, dword ptr [rip + int_240984]
	vmovss xmm1, dword ptr [rip + int_23fd1c]
	vandps xmm2, xmm0, xmmword ptr [rbp - 128]
	vmovss xmm0, dword ptr [rip + int_23fd10]
	call smoothstep_range
	vmovss xmm1, dword ptr [rbp - 56]
	vmovss xmm2, dword ptr [rbp - 176]
	vxorps xmm3, xmm3, xmm3
	vaddss xmm1, xmm1, dword ptr [rip + int_24022c]
	vmulss xmm1, xmm1, dword ptr [rip + int_240038]
	vfmadd231ss xmm1, xmm2, dword ptr [rbp - 320]
	vmovss xmm2, dword ptr [rip + int_23fd10]
	vminss xmm2, xmm2, xmm1
	vcmpltss xmm1, xmm1, xmm3
	vmovss xmm3, dword ptr [rip + int_240568]
	vandnps xmm1, xmm1, xmm2
	vmovss xmm2, dword ptr [rbp - 224]
	vmulss xmm2, xmm2, dword ptr [rbp - 112]
	vmulss xmm2, xmm2, dword ptr [rbp - 272]
	vmulss xmm0, xmm2, xmm0
	vmulss xmm2, xmm1, dword ptr [rip + int_2402cc]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x71,0xa9,0x15,0x17,0x62,0x19,0x00
.else
	.byte 0xc4,0xe2,0x71,0xa9,0x15,0x5c,0x65,0x19,0x00
.endif
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x61,0x99,0x0d,0x42,0x67,0x19,0x00
.else
	.byte 0xc4,0xe2,0x61,0x99,0x0d,0x83,0x6a,0x19,0x00
.endif
	vmulss xmm2, xmm0, xmm2
	vmulss xmm1, xmm0, xmm1
	vmovss dword ptr [rbp - 520], xmm2
	vmovss dword ptr [rbp - 524], xmm2
	vmovss dword ptr [rbp - 528], xmm2
	jmp .Laa3e6
.Laa1ff:
	and eax, 127
	vmovss xmm1, dword ptr [rip + int_23ffdc]
	vcvtsi2ss xmm0, xmm15, eax
	vaddss xmm0, xmm0, xmm2
	vmulss xmm0, xmm0, dword ptr [rip + int_240804]
	vaddss xmm0, xmm0, dword ptr [rip + int_23ffc8]
	vmovss dword ptr [rbp - 112], xmm0
	vfmadd213ss xmm0, xmm0, dword ptr [rbp - 44]
	vsqrtss xmm2, xmm0, xmm0
	vmovss xmm0, dword ptr [rip + int_23fd10]
	vmovss dword ptr [rbp - 56], xmm2
	call smoothstep_range
	vmovaps xmm1, xmm0
	cmp r12d, 127
	ja .Laa3a0
	vmovss xmm0, dword ptr [rip + int_2403d0]
	vmovss xmm2, dword ptr [rbp - 112]
	vmovss dword ptr [rbp - 128], xmm1
	vmovss xmm1, dword ptr [rbp - 288]
	mov edi, 1000
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x69,0xb9,0x05,0xdb,0x5d,0x19,0x00
.else
	.byte 0xc4,0xe2,0x69,0xb9,0x05,0x20,0x61,0x19,0x00
.endif
	push 21
	pop rsi
	call get_tiled_value_noise
	vmovss dword ptr [rbp - 176], xmm0
	vmovss xmm0, dword ptr [rip + int_2403d0]
	vmovss xmm1, dword ptr [rbp - 112]
	mov edi, 1000
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x71,0xb9,0x05,0x40,0x62,0x19,0x00
.else
	.byte 0xc4,0xe2,0x71,0xb9,0x05,0x85,0x65,0x19,0x00
.endif
	vmovss xmm1, dword ptr [rbp - 576]
	push 22
	pop rsi
	call get_tiled_value_noise
	vmulss xmm1, xmm0, dword ptr [rip + int_2407e0]
	vmovss xmm0, dword ptr [rip + int_240138]
	mov edi, 1000
	vfmadd231ss xmm1, xmm0, dword ptr [rbp - 176]
	vmovss xmm0, dword ptr [rbp - 112]
	vmovss dword ptr [rbp - 176], xmm1
	vmovss xmm1, dword ptr [rip + int_2403d0]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x71,0x99,0x05,0x8c,0x67,0x19,0x00
.else
	.byte 0xc4,0xe2,0x71,0x99,0x05,0xcd,0x6a,0x19,0x00
.endif
	vmovss xmm1, dword ptr [rbp - 280]
	push 23
	pop rsi
	call get_tiled_value_noise
	vmovss xmm1, dword ptr [rbp - 176]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x71,0x99,0x05,0xaf,0x5f,0x19,0x00
.else
	.byte 0xc4,0xe2,0x71,0x99,0x05,0xf4,0x62,0x19,0x00
.endif
	vaddss xmm1, xmm0, dword ptr [rip + int_24022c]
	vmovss xmm0, dword ptr [rip + int_24006c]
	vsubss xmm2, xmm0, dword ptr [rbp - 56]
	vmovss xmm0, dword ptr [rip + int_2407e4]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x71,0xb9,0x15,0x09,0x65,0x19,0x00
.else
	.byte 0xc4,0xe2,0x71,0xb9,0x15,0x4a,0x68,0x19,0x00
.endif
	vmovss dword ptr [rbp - 176], xmm1
	vmovss xmm1, dword ptr [rip + int_23fd10]
	call smoothstep_range
	vmulss xmm0, xmm0, dword ptr [rbp - 128]
	vmovss xmm2, dword ptr [rbp - 176]
	vmovss xmm1, dword ptr [rip + int_240568]
	vmovss dword ptr [rbp - 112], xmm0
	vmovss xmm0, dword ptr [rip + int_240138]
	vfmadd231ss xmm2, xmm0, dword ptr [rbp - 240]
	vmovss xmm0, dword ptr [rip + int_23fc9c]
	call smoothstep_range
	vmovss xmm1, dword ptr [rip + int_2405fc]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x71,0x99,0x05,0x63,0x5c,0x19,0x00
.else
	.byte 0xc4,0xe2,0x71,0x99,0x05,0xa8,0x5f,0x19,0x00
.endif
	vmovss xmm1, dword ptr [rbp - 112]
	vmulss xmm0, xmm1, xmm0
	jmp .Laa3ce
.Laa3a0:
	vmovss xmm3, dword ptr [rbp - 56]
	vmovss xmm2, dword ptr [rip + int_23fd10]
	vmulss xmm0, xmm3, dword ptr [rip + int_2403d0]
	vfmadd213ss xmm0, xmm3, xmm2
	vdivss xmm0, xmm2, xmm0
	vmulss xmm1, xmm0, xmm1
	vsqrtss xmm0, xmm0, xmm0
	vmulss xmm0, xmm0, xmm1
	vxorps xmm1, xmm1, xmm1
.Laa3ce:
	vmovss dword ptr [rbp - 520], xmm0
	vmovss dword ptr [rbp - 524], xmm0
	vmovss dword ptr [rbp - 528], xmm0
.Laa3e6:
	mov rdi, r15
	vmovss dword ptr [rbp - 516], xmm1
	call pack_float_color
	vmovss xmm2, dword ptr [rip + int_240138]
	mov dword ptr [rbx + 4*r13], eax
	inc r13
	jmp .La9e9b
.Laa40a:
	vmovss xmm0, dword ptr [rip + int_23fd10]
	mov ecx, dword ptr [rbp - 204]
	inc ecx
	jmp .La9d64
.Laa41f:
	and qword ptr [rip + overlay_effect_texture], 0
	mov dword ptr [rip + overlay_vertex_count], 4294967295
.Laa431:
	mov qword ptr [rbp - 232], 0
.Laa43c:
	call get_time_microseconds
	mov qword ptr [rbp - 584], rax
	lea rdi, [rbp - 608]
	vmovss xmm0, dword ptr [GAME_EB9961C]
	vmovss dword ptr [rbp - 80], xmm0
	call get_player_ped
	test rax, rax
	je .Laa4a7
	lea rdi, [rbp - 608]
	call get_entity_from_handle
	test rax, rax
	je .Laa4a7
	lea rdi, [rbp - 608]
	lea rsi, [rbp - 624]
	mov r15, rax
	call get_ped_vehicle
	mov r12b, 1
	test rax, rax
	je .Laa4ad
	lea rdi, [rbp - 624]
	call get_entity_from_handle
	mov rbx, rax
	jmp .Laa4af
.Laa4a7:
	xor r12d, r12d
	xor r15d, r15d
.Laa4ad:
	xor ebx, ebx
.Laa4af:
	vmovss xmm2, dword ptr [rbp - 80]
	mov rcx, qword ptr [rbp - 88]
	vxorps xmm1, xmm1, xmm1
	vminss xmm0, xmm2, dword ptr [rip + int_240764]
	cmp dword ptr [rcx + 45064], 0
	lea rax, [rcx + 45064]
	mov qword ptr [rbp - 176], rax
	vcmpltss xmm1, xmm1, xmm2
	vandps xmm3, xmm1, xmm0
	jne .Laa4f7
	mov rax, qword ptr [rbp - 584]
	or eax, 1
	lea rdx, [rcx + 45064]
	mov dword ptr [rdx], eax
.Laa4f7:
	vcvtsi2ss xmm1, xmm15, dword ptr [rip + menu_effects_int_2cb7f8]
	vaddss xmm0, xmm3, dword ptr [rcx + 45068]
	mov rsi, qword ptr [rbp - 88]
	vaddss xmm1, xmm1, dword ptr [rip + int_23fc34]
	vmovss dword ptr [rcx + 45068], xmm0
	mov eax, dword ptr [rcx + 45056]
	mov ecx, dword ptr [rcx + 45060]
.Laa527:
	cmp eax, ecx
	je .Laa54d
	mov edx, ecx
	and edx, 1023
	imul rdx, rdx, 44
	vsubss xmm2, xmm0, dword ptr [rsi + rdx + 24]
	vucomiss xmm2, xmm1
	jbe .Laa558
	inc ecx
	mov dword ptr [rsi + 45060], ecx
	jmp .Laa527
.Laa54d:
	mov rax, qword ptr [rbp - 88]
	and dword ptr [rax + 45068], 0
.Laa558:
	vmovups xmm0, xmmword ptr [rip + menu_effects_block_27e754]
	vmovups xmm1, xmmword ptr [rip + menu_effects_data_27e760]
	lea r14, [rbp - 448]
	vmovaps xmmword ptr [rbp - 112], xmm3
	xor esi, esi
	and dword ptr [r14], 0
	vmovaps xmmword ptr [rbp - 560], xmm0
	vmovups xmmword ptr [rbp - 548], xmm1
	mov eax, dword ptr [rip + overlay_color_mode]
	cmp eax, 7
	sete sil
	push 10
	pop rdi
	mov rdx, r14
	call get_theme_color
	test eax, eax
	je .Laa61f
	mov edi, dword ptr [rbp - 448]
	lea rsi, [rbp - 528]
	call unpack_rgb_color
	vmovaps xmm5, xmmword ptr [rbp - 112]
.Laa5bd:
	vmovss xmm0, dword ptr [rip + menu_effects_int_240594]
	vmovss xmm1, dword ptr [rip + int_24093c]
	vmovss xmm2, dword ptr [rip + int_2403e0]
	vmovss xmm3, dword ptr [rip + int_24099c]
	xor eax, eax
.Laa5df:
	cmp rax, 3
	je .Laa69d
	mov ecx, dword ptr [rbp + 4*rax - 528]
	imul ecx, ecx
	vcvtsi2ss xmm4, xmm15, rcx
	vmulss xmm4, xmm4, xmm0
	vdivss xmm4, xmm4, xmm1
	vaddss xmm4, xmm4, xmm2
	vmovss dword ptr [rbp + 4*rax - 560], xmm4
	vmulss xmm4, xmm4, xmm3
	vmovss dword ptr [rbp + 4*rax - 548], xmm4
	inc rax
	jmp .Laa5df
.Laa61f:
	mov eax, dword ptr [rip + overlay_color_mode]
	vmovaps xmm5, xmmword ptr [rbp - 112]
	cmp eax, 6
	jne .Laa63b
	mov dword ptr [rbp - 536], 1
	jmp .Laa69d
.Laa63b:
	cmp dword ptr [rip + overlay_color_mode], 0
	jle .Laa69d
	mov eax, dword ptr [rip + overlay_color_mode]
	cmp eax, 5
	jg .Laa69d
	movsxd rax, dword ptr [rip + overlay_color_mode]
	lea rcx, [rip + data_27d658]
	lea rax, [rax + 2*rax]
	movzx eax, byte ptr [rcx + rax - 3]
	mov dword ptr [rbp - 528], eax
	movsxd rax, dword ptr [rip + overlay_color_mode]
	lea rax, [rax + 2*rax]
	movzx eax, byte ptr [rcx + rax - 2]
	mov dword ptr [rbp - 524], eax
	movsxd rax, dword ptr [rip + overlay_color_mode]
	lea rax, [rax + 2*rax]
	movzx eax, byte ptr [rcx + rax - 1]
	mov dword ptr [rbp - 520], eax
	jmp .Laa5bd
.Laa69d:
	vxorps xmm0, xmm0, xmm0
	mov al, 1
	vucomiss xmm5, xmm0
	seta cl
	test byte ptr [rbp - 200], 104
	jne .Laa6e0
	and r12b, cl
	je .Laa6e0
	cmp dword ptr [rip + is_rewind_effect_on], 0
	mov r12, qword ptr [rbp - 88]
	jne .Laa6e4
	test rbx, rbx
	je .Laab27
	cmp dword ptr [rip + menu_effects_int_2f6048], 0
	jne .Laab34
	jmp .Laab58
.Laa6e0:
	mov r12, qword ptr [rbp - 88]
.Laa6e4:
	test rbx, rbx
	setne cl
	and dword ptr [r12 + 45124], 0
	and dword ptr [r12 + 45096], 0
	or cl, al
	test cl, cl
	jne .Lab2d3
.Laa706:
	cmp dword ptr [rip + menu_effects_int_2f604c], 0
	je .Lab2d3
	mov rdi, r15
	call is_ped_safe_to_use
	test eax, eax
	je .Lab2d3
	and dword ptr [rbp - 192], 0
	lea rax, [r12 + 45180]
	lea rsi, [rbp - 144]
	mov rdi, r15
	mov qword ptr [rbp - 56], rax
	call get_entity_coords_3d
	vmovaps xmm0, xmmword ptr [rbp - 112]
	vaddss xmm0, xmm0, dword ptr [r12 + 45192]
	vucomiss xmm0, dword ptr [rip + int_2403e0]
	vmovss dword ptr [r12 + 45192], xmm0
	jbe .Laaa6b
	mov eax, 11292
.Laa771:
	cmp rax, 11295
	je .Laa79a
	vmovss xmm0, dword ptr [rbp + 4*rax - 45312]
	vsubss xmm1, xmm0, dword ptr [r12 + 4*rax]
	vmovss dword ptr [r12 + 4*rax + 12], xmm1
	vmovss dword ptr [r12 + 4*rax], xmm0
	inc rax
	jmp .Laa771
.Laa79a:
	and dword ptr [r12 + 45188], 0
	lea rsi, [rip + menu_effects_data_27e4ac]
	lea rdi, [r12 + 45180]
	vmovss xmm1, dword ptr [r12 + 45184]
	vmovss xmm0, dword ptr [r12 + 45180]
	vmulss xmm1, xmm1, xmm1
	vfmadd231ss xmm1, xmm0, xmm0
	vsqrtss xmm0, xmm1, xmm1
	vdivss xmm0, xmm0, dword ptr [r12 + 45192]
	vmovss dword ptr [rbp - 80], xmm0
	call normalize_vector_192282
	vmovss xmm0, dword ptr [rip + int_240238]
	vmovss xmm3, dword ptr [rbp - 80]
	vmovss xmm1, dword ptr [rip + int_23ff64]
	lea r14, [r12 + 45128]
	xor r12d, r12d
	vcmpltss xmm0, xmm0, xmm3
	vcmpltss xmm2, xmm3, xmm1
	vorps xmm0, xmm2, xmm0
	vmovd r13d, xmm0
	vmulss xmm0, xmm3, xmm1
	not r13b
	vmovss dword ptr [rbp - 224], xmm0
	vmulss xmm0, xmm3, dword ptr [rip + int_240568]
	vmovss dword ptr [rbp - 44], xmm0
	vmovss xmm0, dword ptr [rip + menu_effects_int_240a2c]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x61,0xa9,0x05,0xb5,0x62,0x19,0x00
.else
	.byte 0xc4,0xe2,0x61,0xa9,0x05,0xf6,0x65,0x19,0x00
.endif
	vmovss dword ptr [rbp - 128], xmm0
	vmulss xmm0, xmm0, dword ptr [rip + int_240980]
	vmovss dword ptr [rbp - 176], xmm0
.Laa85c:
	cmp r12, 2
	je .Laaa5e
	vmovaps xmm0, xmmword ptr [rbp - 608]
	lea rax, [rip + menu_effects_data_2438a0]
	mov edi, NATIVE_GET_PED_BONE_COORDS
	lea rsi, [rbp - 528]
	mov eax, dword ptr [rax + 4*r12]
	vmovaps xmmword ptr [rbp - 528], xmm0
	vxorps xmm0, xmm0, xmm0
	mov qword ptr [rbp - 512], rax
	vmovups xmmword ptr [rbp - 504], xmm0
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [rbp - 448], ymm0
	push 5
	pop rdx
	lea rcx, [rbp - 448]
	vzeroupper
	call call_native_guarded
	vmovsd xmm3, qword ptr [rbp - 448]
	imul rcx, r12, 20
	mov rax, qword ptr [rbp - 88]
	vmovss xmm4, dword ptr [rbp - 440]
	vsubss xmm0, xmm3, dword ptr [r14 + rcx]
	vmovshdup xmm1, xmm3
	vsubss xmm2, xmm1, dword ptr [r14 + rcx + 4]
	vmovaps xmmword ptr [rbp - 80], xmm3
	vmulss xmm2, xmm2, xmm2
	vfmadd231ss xmm2, xmm0, xmm0
	vsqrtss xmm0, xmm2, xmm2
	vdivss xmm0, xmm0, dword ptr [rax + 45192]
	vmovsd qword ptr [r14 + rcx], xmm3
	vmovss dword ptr [r14 + rcx + 8], xmm4
	lea rax, [r14 + rcx]
	cmp dword ptr [r14 + rcx + 16], 0
	mov dword ptr [r14 + rcx + 16], 1
	setne cl
	test r13b, cl
	jne .Laa938
	mov dword ptr [rax + 12], 1
.Laa930:
	inc r12
	jmp .Laa85c
.Laa938:
	vucomiss xmm0, dword ptr [rbp - 224]
	jbe .Laa94a
	and dword ptr [rax + 12], 0
	mov cl, 1
	jmp .Laa951
.Laa94a:
	cmp dword ptr [rax + 12], 0
	sete cl
.Laa951:
	test cl, cl
	je .Laa930
	vmovss xmm2, dword ptr [rbp - 44]
	vucomiss xmm2, xmm0
	jbe .Laa930
	vaddss xmm2, xmm4, dword ptr [rip + int_240980]
	vmovaps xmm0, xmmword ptr [rbp - 80]
	lea rdi, [rbp - 192]
	mov dword ptr [rax + 12], 1
	vmovss dword ptr [rbp - 272], xmm4
	call get_ground_height_at
	vmovss xmm0, dword ptr [rbp - 272]
	cmp eax, 2
	jne .Laa930
	vmovss xmm1, dword ptr [rbp - 192]
	vmovss xmm2, dword ptr [rip + int_24070c]
	vsubss xmm0, xmm0, xmm1
	vmovss dword ptr [rbp - 112], xmm1
	vucomiss xmm2, xmm0
	jbe .Laa930
	xor eax, eax
	cmp r12, 1
	setne al
	lea ebx, [rax + rax + 1]
	push -1
	pop r15
.Laa9c9:
	cmp r15d, 2
	je .Laa930
	vmovss xmm3, dword ptr [rip + int_240864]
	vcvtsi2ss xmm1, xmm15, r15d
	mov rdi, qword ptr [rbp - 88]
	mov rdx, qword ptr [rbp - 56]
	test r15d, r15d
	mov ecx, 0
	lea rsi, [rbp - 160]
	cmove ecx, ebx
	vmovsd xmm2, qword ptr [rdi + 45180]
	vmovaps xmm0, xmm3
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x71,0xb9,0x05,0x55,0x5d,0x19,0x00
.else
	.byte 0xc4,0xe2,0x71,0xb9,0x05,0x96,0x60,0x19,0x00
.endif
	vbroadcastss xmm0, xmm0
	vfmadd213ps xmm0, xmm2, xmmword ptr [rbp - 80]
	vmovss xmm2, dword ptr [rbp - 176]
	vmovlps qword ptr [rbp - 160], xmm0
	vmovss xmm0, dword ptr [rbp - 112]
	vmovss dword ptr [rbp - 152], xmm0
	vmovss xmm0, dword ptr [rip + int_2400e0]
	vaddss xmm0, xmm0, dword ptr [rdi + 45068]
	vfmadd231ss xmm0, xmm3, xmm1
	vmovss xmm1, dword ptr [rbp - 128]
	call add_trail_point
	inc r15d
	jmp .Laa9c9
.Laaa5e:
	mov r12, qword ptr [rbp - 88]
	and dword ptr [r12 + 45192], 0
.Laaa6b:
	mov eax, dword ptr [r12 + 45056]
	cmp eax, dword ptr [r12 + 45060]
	je .Lab2e5
	dec eax
	vmovss xmm0, dword ptr [r12 + 45068]
	vmovss xmm2, dword ptr [rip + int_23ff64]
	and eax, 1023
	imul rax, rax, 44
	vsubss xmm1, xmm0, dword ptr [r12 + rax + 24]
	vucomiss xmm2, xmm1
	jbe .Lab2e5
	lea r14, [rbp - 144]
	mov rax, qword ptr [rbp - 56]
	vbroadcastss xmm3, dword ptr [rip + int_23fd90]
	vmulss xmm0, xmm0, dword ptr [rip + int_2403d0]
	vmovss xmm1, dword ptr [r14 + 8]
	vaddss xmm1, xmm1, dword ptr [rip + int_240854]
	vmovss dword ptr [r14 + 8], xmm1
	vmovsd xmm1, qword ptr [rax]
	vmovsd xmm2, qword ptr [r14]
	vfmadd213ps xmm3, xmm1, xmm2
	vmovlps qword ptr [r14], xmm3
	push 32
	pop rsi
	vxorps xmm1, xmm1, xmm1
	mov edi, 1024
	call get_tiled_value_noise
	vaddss xmm1, xmm0, dword ptr [rip + int_2405d8]
	vmovss xmm0, dword ptr [rip + int_240078]
	lea rsi, [rbp - 560]
	mov rdi, r14
	call draw_colored_light
	jmp .Lab2e5
.Laab27:
	cmp dword ptr [rip + menu_effects_int_2f604c], 0
	je .Laabee
.Laab34:
	lea rdi, [r12 + 45196]
	lea rsi, [r12 + 45200]
	lea rcx, [rbp - 608]
	mov rdx, r15
	call probe_sky_exposure
	test rbx, rbx
	je .Laabd7
.Laab58:
	cmp dword ptr [rip + menu_effects_int_2f6048], 0
	je .Laabc0
	mov rdi, rbx
	xor esi, esi
	mov qword ptr [rbp - 320], 0
	call is_live_vehicle_pointer
	test eax, eax
	je .Laabc0
	lea rdi, [rbp - 624]
	call get_entity_speed
	and dword ptr [rbp - 184], 0
	and qword ptr [rbp - 192], 0
	vucomiss xmm0, dword ptr [rip + int_23fe24]
	vmovss dword ptr [rbp - 60], xmm0
	jbe .Laaea2
	mov rdi, rbx
	call is_ped_motion_state_kind
	mov qword ptr [rbp - 272], rbx
	test eax, eax
	je .Laabf5
	xor r12d, r12d
	jmp .Laac0e
.Laabc0:
	and dword ptr [r12 + 45124], 0
	and dword ptr [r12 + 45096], 0
	jmp .Lab2d3
.Laabd7:
	and dword ptr [r12 + 45124], 0
	and dword ptr [r12 + 45096], 0
	jmp .Laa706
.Laabee:
	xor eax, eax
	jmp .Laa6e4
.Laabf5:
	lea rsi, [rbp - 528]
	mov rdi, rbx
	call copy_ped_task_list
	mov ecx, eax
	sar ecx, 31
	andn r12d, ecx, eax
.Laac0e:
	vmovss xmm0, dword ptr [rip + int_2408bc]
	or qword ptr [rbp - 144], -1
	xor ebx, ebx
	mov r15d, 4612
.Laac26:
	cmp r12, rbx
	je .Laac58
	mov rdi, qword ptr [rbp + 8*rbx - 528]
	vmovss dword ptr [rbp - 80], xmm0
	add rdi, r15
	call sanitize_float
	vmovss xmm1, dword ptr [rbp - 80]
	inc rbx
	vminss xmm1, xmm0, xmm1
	vmovss dword ptr [rbp - 80], xmm1
	vmovss xmm0, dword ptr [rbp - 80]
	jmp .Laac26
.Laac58:
	vaddss xmm0, xmm0, dword ptr [rip + int_240980]
	xor r13d, r13d
	vmovss dword ptr [rbp - 56], xmm0
	vxorps xmm0, xmm0, xmm0
	vmovss dword ptr [rbp - 44], xmm0
	vbroadcastss xmm0, dword ptr [rip + int_240984]
	vmovaps xmmword ptr [rbp - 224], xmm0
	vxorps xmm0, xmm0, xmm0
	vmovss dword ptr [rbp - 128], xmm0
.Laac8b:
	cmp r12, r13
	je .Laad28
	mov r15, qword ptr [rbp + 8*r13 - 528]
	lea rdi, [r15 + 4608]
	call sanitize_float
	add r15, 4612
	vmovaps xmmword ptr [rbp - 80], xmm0
	mov rdi, r15
	call sanitize_float
	vmovss xmm1, dword ptr [rbp - 56]
	vucomiss xmm1, xmm0
	jbe .Laad20
	vmovaps xmm2, xmmword ptr [rbp - 80]
	xor eax, eax
	vmovss xmm1, dword ptr [rbp - 128]
	vucomiss xmm2, dword ptr [rip + int_2400cc]
	seta cl
	ja .Laace5
	vmovss xmm1, dword ptr [rbp - 44]
.Laace5:
	vandps xmm0, xmm2, xmmword ptr [rbp - 224]
	mov al, cl
	shl eax, 2
	cmp dword ptr [rbp + rax - 144], 0
	js .Laad02
	vucomiss xmm0, xmm1
	jbe .Laad20
.Laad02:
	vucomiss xmm2, dword ptr [rip + int_2400cc]
	mov dword ptr [rbp + rax - 144], r13d
	jbe .Laad1b
	vmovss dword ptr [rbp - 128], xmm0
	jmp .Laad20
.Laad1b:
	vmovss dword ptr [rbp - 44], xmm0
.Laad20:
	inc r13
	jmp .Laac8b
.Laad28:
	mov r12, qword ptr [rbp - 88]
	lea r13, [rbp - 448]
	xor r15d, r15d
	mov qword ptr [rbp - 320], 0
.Laad41:
	cmp r15, 2
	je .Laaea2
	movsxd rax, dword ptr [rbp + 4*r15 - 144]
	test rax, rax
	js .Laae96
	mov rbx, qword ptr [rbp + 8*rax - 528]
	cmp dword ptr [rbx + 160], 0
	je .Laae96
	lea rdi, [rbx + 4752]
	call sanitize_float
	lea rdi, [rbx + 4608]
	vmovss dword ptr [rbp - 80], xmm0
	call sanitize_float
	lea rdi, [rbx + 4612]
	vmovss dword ptr [rbp - 56], xmm0
	call sanitize_float
	lea rdi, [rbx + 4616]
	vmovss dword ptr [rbp - 128], xmm0
	call sanitize_float
	vsubss xmm2, xmm0, dword ptr [rbp - 80]
	vmovss xmm0, dword ptr [rbp - 56]
	vmovss xmm1, dword ptr [rbp - 128]
	mov rdi, qword ptr [rbp - 272]
	lea rsi, [rbp - 160]
	call transform_bound_vertex
	imul rax, r15, 12
	add rbx, 176
	xor r12d, r12d
	lea rax, [rbp + rax - 448]
	mov qword ptr [rbp - 56], rax
.Laadec:
	cmp r12, 12
	je .Laae08
	lea rdi, [rbx + r12]
	call sanitize_float
	vmovss dword ptr [r13 + r12], xmm0
	add r12, 4
	jmp .Laadec
.Laae08:
	mov rbx, qword ptr [rbp - 56]
	lea rsi, [rbp - 160]
	mov rdi, rbx
	call get_vector_distance
	vmovss xmm1, dword ptr [rip + int_23fd10]
	vucomiss xmm1, xmm0
	ja .Laae3c
	mov eax, dword ptr [rbp - 152]
	mov rcx, qword ptr [rbp - 160]
	mov dword ptr [rbx + 8], eax
	mov qword ptr [rbx], rcx
.Laae3c:
	vmovss xmm0, dword ptr [rip + int_23fd1c]
	vmovss xmm2, dword ptr [rbp - 80]
	vmovss xmm1, dword ptr [rip + int_2406a0]
	mov rax, qword ptr [rbp - 320]
	mov r12, qword ptr [rbp - 88]
	bts eax, r15d
	mov qword ptr [rbp - 320], rax
	vminss xmm0, xmm0, xmm2
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x71,0x99,0x05,0x04,0x59,0x19,0x00
.else
	.byte 0xc4,0xe2,0x71,0x99,0x05,0x45,0x5c,0x19,0x00
.endif
	vcmpltss xmm1, xmm2, dword ptr [rip + int_2402c0]
	vbroadcastss xmm2, dword ptr [rip + int_23fd9c]
	vblendvps xmm0, xmm0, xmm2, xmm1
	vmovss dword ptr [rbp + 4*r15 - 348], xmm0
.Laae96:
	inc r15
	add r13, 12
	jmp .Laad41
.Laaea2:
	popcnt eax, dword ptr [rbp - 320]
	vmovss xmm3, dword ptr [rip + int_23fd30]
	vmovss xmm4, dword ptr [rip + int_2400e0]
	vmovss xmm5, dword ptr [rip + int_240980]
	lea r13, [r12 + 45072]
	xor r12d, r12d
	vcvtsi2ss xmm2, xmm15, eax
	vmulss xmm0, xmm2, dword ptr [rip + int_24005c]
	vcvtsi2ss xmm1, xmm15, dword ptr [rip + menu_effects_int_2cb7f8]
	mov r15, qword ptr [rbp - 176]
	mov qword ptr [rbp - 288], r13
	vmovss dword ptr [rbp - 44], xmm2
	vmulss xmm0, xmm0, xmm1
	vmulss xmm0, xmm0, dword ptr [rbp - 60]
	vmulss xmm0, xmm0, dword ptr [rip + int_23fec4]
	vmaxss xmm1, xmm0, dword ptr [rip + int_240810]
	vmovaps xmm0, xmmword ptr [rbp - 112]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x79,0xa9,0x1d,0xc1,0x58,0x19,0x00
.else
	.byte 0xc4,0xe2,0x79,0xa9,0x1d,0x02,0x5c,0x19,0x00
.endif
	vmovss dword ptr [rbp - 60], xmm1
	vmulss xmm1, xmm1, dword ptr [rip + int_2408c0]
	vmovss dword ptr [rbp - 576], xmm3
	vbroadcastss xmm3, dword ptr [rip + int_2402b4]
	vmovss dword ptr [rbp - 280], xmm1
	vxorps xmm0, xmm0, xmm3
	vmovaps xmmword ptr [rbp - 256], xmm3
	vmovss xmm3, dword ptr [rip + int_240a60]
	vmovaps xmmword ptr [rbp - 368], xmm0
.Laaf5d:
	cmp r12, 2
	je .Lab262
	mov rax, qword ptr [rbp - 320]
	bt eax, r12d
	jae .Lab1b7
	vmovss xmm0, dword ptr [rbp + 4*r12 - 348]
	imul rax, r12, 12
	imul rbx, r12, 28
	add rbx, qword ptr [rbp - 288]
	lea rax, [rbp + rax - 448]
	mov qword ptr [rbp - 240], rax
	xor eax, eax
	vmovss dword ptr [rbp - 128], xmm0
	vxorps xmm0, xmm0, xmm0
.Laafab:
	cmp rax, 3
	je .Laafd1
	vmovss xmm1, dword ptr [r14 + 4*rax]
	vsubss xmm1, xmm1, dword ptr [r13 + 4*rax]
	vmovss dword ptr [rbp + 4*rax - 528], xmm1
	vfmadd231ss xmm0, xmm1, xmm1
	inc rax
	jmp .Laafab
.Laafd1:
	cmp dword ptr [rbx + 24], 0
	je .Lab1d7
	vsqrtss xmm6, xmm0, xmm0
	vucomiss xmm6, dword ptr [rbp - 576]
	ja .Lab1d7
	vmovss xmm0, dword ptr [rbp - 128]
	vucomiss xmm6, xmm3
	vmulss xmm1, xmm0, xmm4
	vmulss xmm0, xmm0, xmm5
	vmovss dword ptr [rbp - 224], xmm1
	vmovss xmm1, dword ptr [rbx + 12]
	jbe .Lab21d
	vmaxss xmm0, xmm0, dword ptr [rbp - 280]
	vmovss dword ptr [rbp - 80], xmm6
	vmovss dword ptr [rbp - 272], xmm0
.Lab026:
	vucomiss xmm6, xmm1
	jb .Lab205
	mov rdi, r15
	vmovss dword ptr [rbp - 56], xmm1
	call random_unit_float
	mov rdi, r15
	vmovss dword ptr [rbp - 112], xmm0
	call random_unit_float
	vmovss xmm2, dword ptr [rbp - 80]
	xor eax, eax
.Lab051:
	cmp rax, 3
	je .Lab072
	vmovss xmm1, dword ptr [rbp + 4*rax - 528]
	vdivss xmm1, xmm1, xmm2
	vmovss dword ptr [rbp + 4*rax - 160], xmm1
	inc rax
	jmp .Lab051
.Lab072:
	vmovss xmm1, dword ptr [rbp - 56]
	vmovss xmm3, dword ptr [rbp - 156]
	xor eax, eax
	vxorps xmm3, xmm3, xmmword ptr [rbp - 256]
	vdivss xmm1, xmm1, xmm2
	vmovss xmm2, dword ptr [rip + int_23ffc8]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x69,0x99,0x05,0x36,0x51,0x19,0x00
.else
	.byte 0xc4,0xe2,0x69,0x99,0x05,0x7b,0x54,0x19,0x00
.endif
	vmovss xmm2, dword ptr [rbp - 160]
	vmulss xmm0, xmm0, dword ptr [rbp - 224]
.Lab0ae:
	cmp rax, 12
	je .Lab0f3
	vmovaps xmm4, xmm2
	cmp rax, 4
	je .Lab0c2
	vxorps xmm4, xmm4, xmm4
.Lab0c2:
	vmovaps xmm5, xmm3
	test rax, rax
	je .Lab0cf
	vmovaps xmm5, xmm4
.Lab0cf:
	vmovss xmm4, dword ptr [rbp + rax - 528]
	vfmadd213ss xmm4, xmm1, dword ptr [r13 + rax]
	vfmadd231ss xmm4, xmm0, xmm5
	vmovss dword ptr [rbp + rax - 144], xmm4
	add rax, 4
	jmp .Lab0ae
.Lab0f3:
	vmovss xmm0, dword ptr [rip + int_24099c]
	vmovss xmm2, dword ptr [rbp - 112]
	mov rdi, qword ptr [rbp - 88]
	xor eax, eax
	lea rsi, [rbp - 144]
	lea rdx, [rbp - 160]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x79,0x99,0x15,0x47,0x4e,0x19,0x00
.else
	.byte 0xc4,0xe2,0x79,0x99,0x15,0x8c,0x51,0x19,0x00
.endif
	vmulss xmm0, xmm2, dword ptr [rbp - 60]
	vmovss xmm2, dword ptr [rbp - 272]
	vmovaps xmmword ptr [rbp - 112], xmm0
	vmovss xmm0, dword ptr [rip + int_23fd10]
	vsubss xmm0, xmm0, xmm1
	vmovaps xmm1, xmmword ptr [rbp - 368]
	vfmadd213ss xmm0, xmm1, dword ptr [rdi + 45068]
	vxorps xmm1, xmm1, xmm1
	vucomiss xmm1, dword ptr [rbx + 16]
	setae al
	xor ecx, ecx
	vucomiss xmm1, dword ptr [rbx + 20]
	vmovss xmm1, dword ptr [rbp - 128]
	setae cl
	lea ecx, [rax + 2*rcx]
	call add_trail_point
	vmovsd xmm0, qword ptr [rbx + 16]
	vmovsd xmm2, qword ptr [rip + menu_effects_long_241170]
	vxorps xmm1, xmm1, xmm1
	vmovss xmm6, dword ptr [rbp - 80]
	vcmpnleps xmm1, xmm0, xmm1
	vblendvps xmm0, xmm2, xmm0, xmm1
	vmovaps xmm2, xmmword ptr [rbp - 112]
	vbroadcastss xmm1, xmm2
	vsubps xmm0, xmm0, xmm1
	vmovlps qword ptr [rbx + 16], xmm0
	vaddss xmm1, xmm2, dword ptr [rbx + 12]
	vmovss xmm2, dword ptr [rbp - 44]
	vmovss dword ptr [rbx + 12], xmm1
	jmp .Lab026
.Lab1b7:
	imul rax, r12, 28
	mov rcx, qword ptr [rbp - 88]
	and dword ptr [rcx + rax + 45096], 0
.Lab1c7:
	inc r12
	add r14, 12
	add r13, 28
	jmp .Laaf5d
.Lab1d7:
	mov rax, qword ptr [rbp - 240]
	vmovss xmm0, dword ptr [rax + 8]
	vmovsd xmm1, qword ptr [rax]
	movabs rax, 4294967296
	vmovsd qword ptr [rbx], xmm1
	vmovss dword ptr [rbx + 8], xmm0
	and qword ptr [rbx + 12], 0
	mov qword ptr [rbx + 20], rax
	jmp .Lab239
.Lab205:
	vmovss xmm3, dword ptr [rip + int_240a60]
	vmovss xmm4, dword ptr [rip + int_2400e0]
	vmovss xmm5, dword ptr [rip + int_240980]
.Lab21d:
	vsubss xmm0, xmm1, xmm6
	mov rcx, qword ptr [rbp - 240]
	vmovss dword ptr [rbx + 12], xmm0
	mov rax, qword ptr [rcx]
	mov qword ptr [rbx], rax
	mov eax, dword ptr [rcx + 8]
	mov dword ptr [rbx + 8], eax
.Lab239:
	xor eax, eax
.Lab23b:
	cmp rax, 3
	je .Lab1c7
	vmovss xmm0, dword ptr [r14 + 4*rax]
	vdivss xmm0, xmm0, xmm2
	vaddss xmm0, xmm0, dword ptr [rbp + 4*rax - 192]
	vmovss dword ptr [rbp + 4*rax - 192], xmm0
	inc rax
	jmp .Lab23b
.Lab262:
	cmp dword ptr [rbp - 320], 0
	mov r12, qword ptr [rbp - 88]
	je .Lab2d3
	lea rbx, [rbp - 192]
	vmovss xmm0, dword ptr [rbx + 8]
	vaddss xmm0, xmm0, dword ptr [rip + int_240568]
	vmovss dword ptr [rbx + 8], xmm0
	vmovss xmm0, dword ptr [r12 + 45068]
	vmulss xmm0, xmm0, dword ptr [rip + int_2403d0]
	push 32
	pop rsi
	vxorps xmm1, xmm1, xmm1
	mov edi, 1024
	call get_tiled_value_noise
	vmovss xmm1, dword ptr [rip + int_2401d4]
	lea rsi, [rbp - 560]
	mov rdi, rbx
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x79,0xa9,0x0d,0x0e,0x53,0x19,0x00
.else
	.byte 0xc4,0xe2,0x79,0xa9,0x0d,0x53,0x56,0x19,0x00
.endif
	vmovss xmm0, dword ptr [rip + int_23ffcc]
	call draw_colored_light
.Lab2d3:
	and dword ptr [r12 + 45164], 0
	and dword ptr [r12 + 45144], 0
.Lab2e5:
	mov eax, dword ptr [r12 + 45056]
	sub eax, dword ptr [r12 + 45060]
	mov dword ptr [rip + menu_effects_int_2f606c], eax
	cmp qword ptr [rbp - 232], 0
	je .Lab94a
	xor esi, esi
	cmp dword ptr [rip + menu_effects_int_2f606c], 0
	setne sil
	push 4
	pop rdi
	call set_flag_bits
	cmp dword ptr [rip + menu_effects_int_2f606c], 0
	je .Lac098
	movsxd rbx, dword ptr [rip + portal_geometry_buffer_index]
	mov r14, qword ptr [rip + portal_view_buffers]
	call get_scene_light_level
	mov edi, dword ptr [rip + sky_exposure_bits]
	call apply_exposure_bits
	vmovss xmm4, dword ptr [rip + int_23fd10]
	vmovss xmm1, dword ptr [rip + int_24099c]
	vsqrtss xmm2, xmm0, xmm0
	vmovss xmm6, dword ptr [rip + int_2403c8]
	vfmadd213ss xmm1, xmm0, xmm4
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x71,0x99,0x15,0xcd,0x54,0x19,0x00
.else
	.byte 0xc4,0xe2,0x71,0x99,0x15,0x0e,0x58,0x19,0x00
.endif
	mov eax, dword ptr [rip + menu_effects_int_2cb800]
	vcvtsi2ss xmm3, xmm15, rax
	mov eax, dword ptr [rip + menu_effects_int_2cb804]
	vmulss xmm1, xmm2, dword ptr [rip + menu_effects_int_2400e8]
	vmulss xmm2, xmm0, dword ptr [rip + int_240674]
	vmulss xmm2, xmm2, xmm3
	vmulss xmm5, xmm2, xmm6
	vcvtsi2ss xmm2, xmm15, rax
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x59,0x99,0x05,0x16,0x4f,0x19,0x00
.else
	.byte 0xc4,0xe2,0x59,0x99,0x05,0x5b,0x52,0x19,0x00
.endif
	xor eax, eax
	vmovss dword ptr [rbp - 112], xmm5
	vmulss xmm2, xmm2, xmm6
	vmulss xmm1, xmm1, xmm2
	vmovss dword ptr [rbp - 396], xmm1
	vmulss xmm1, xmm1, dword ptr [rip + int_2405e4]
	vdivss xmm0, xmm1, xmm0
	vaddss xmm2, xmm5, xmm0
.Lab3d1:
	cmp rax, 3
	je .Lab3f2
	vmulss xmm1, xmm0, dword ptr [rbp + 4*rax - 560]
	vdivss xmm1, xmm1, xmm2
	vmovss dword ptr [rbp + 4*rax - 636], xmm1
	inc rax
	jmp .Lab3d1
.Lab3f2:
	imul rax, rbx, 394208
	mov edi, GAME_DC269A0
	vmovss dword ptr [rbp - 80], xmm2
	add r14, rax
	xor eax, eax
	test ebx, ebx
	cmovs r14, rax
	mov qword ptr [rbp - 328], r14
	lea r14, [rbp - 408]
	mov rsi, r14
	call unpack_packed_position
	push 1
	pop r8
	vmovss xmm0, dword ptr [rbp - 80]
	mov rdi, qword ptr [rbp - 328]
	mov rcx, qword ptr [rbp - 232]
	mov rbx, qword ptr [rbp - 328]
	mov esi, 1536
	mov rdx, r14
	call allocate_vertex_batch
	mov qword ptr [rbp - 280], rax
	test rax, rax
	je .Lab96b
	vcvtsi2ss xmm0, xmm15, dword ptr [rip + menu_effects_int_2cb7f8]
	lea rsi, [rbp - 408]
	mov rdi, r12
	vmovss dword ptr [rbp - 376], xmm0
	vmovss xmm0, dword ptr [rbp - 112]
	vdivss xmm0, xmm0, dword ptr [rbp - 80]
	vmovss dword ptr [rbp - 204], xmm0
	call get_nearer_trail_end
	xor r15d, r15d
	xor r14d, r14d
	mov dword ptr [rbp - 200], eax
.Lab49c:
	mov eax, dword ptr [r12 + 45056]
	sub eax, dword ptr [r12 + 45060]
	cmp r14d, eax
	jae .Lab959
	mov esi, dword ptr [rbp - 200]
	mov rdi, r12
	mov edx, r14d
	call get_trail_point
	vmovss xmm0, dword ptr [rbp - 376]
	mov r13, rax
	mov eax, dword ptr [rax + 36]
	lea rbx, [rbp - 336]
	mov rdi, rbx
	mov dword ptr [rbp - 336], eax
	call jitter_value
	mov rdi, rbx
	vmovss dword ptr [rbp - 44], xmm0
	call random_unit_float
	vmovss xmm1, dword ptr [rip + int_240138]
	vmovaps xmm2, xmm0
	test byte ptr [r13 + 40], 2
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x71,0xa9,0x15,0x24,0x4d,0x19,0x00
.else
	.byte 0xc4,0xe2,0x71,0xa9,0x15,0x69,0x50,0x19,0x00
.endif
	je .Lab942
	vmovss xmm0, dword ptr [r12 + 45068]
	vsubss xmm0, xmm0, dword ptr [r13 + 24]
	vsubss xmm1, xmm0, xmm2
	vxorps xmm0, xmm0, xmm0
	vucomiss xmm0, xmm1
	ja .Lab942
	mov rdi, r13
	lea rsi, [rbp - 408]
	lea rdx, [rbp - 528]
	lea rcx, [rbp - 132]
	vmovss dword ptr [rbp - 256], xmm1
	vmovss dword ptr [rbp - 60], xmm2
	call is_point_in_view
	test eax, eax
	je .Lab942
	vmovss xmm8, dword ptr [rbp - 256]
	vbroadcastss xmm1, dword ptr [rip + int_2407e0]
	vbroadcastss xmm2, dword ptr [rip + int_23fd10]
	vmovss xmm3, dword ptr [rip + int_23fd10]
	vmovss xmm4, dword ptr [rip + int_240138]
	vmovss xmm5, dword ptr [rip + int_240980]
	vmovss xmm6, dword ptr [rip + int_23fc34]
	vmovss xmm7, dword ptr [rbp - 60]
	mov qword ptr [rbp - 592], r14
	vdivss xmm0, xmm8, dword ptr [rip + int_240680]
	vcvttss2si r12d, xmm0
	vmovsd xmm0, qword ptr [rbp - 528]
	mov eax, r12d
	dec eax
	mov ecx, eax
	sar ecx, 31
	andn ecx, ecx, eax
	vmovaps xmmword ptr [rbp - 320], xmm0
	vmovss xmm0, dword ptr [rbp - 520]
	mov dword ptr [rbp - 368], ecx
	vmovss dword ptr [rbp - 240], xmm0
	vmovss xmm0, dword ptr [rbp - 132]
	vmovss dword ptr [rbp - 288], xmm0
	vcmpltss xmm0, xmm0, dword ptr [rip + int_23ff68]
	vblendvps xmm0, xmm2, xmm1, xmm0
	vmovaps xmmword ptr [rbp - 576], xmm0
.Lab618:
	cmp r12d, ecx
	jl .Lab937
	cmp r15d, 1532
	jg .Lab937
	vcvtsi2ss xmm2, xmm15, r12d
	vmovaps xmm9, xmm8
.if GAME_VERSION == 1002
	.byte 0xc4,0x62,0x69,0xb9,0x0d,0x8f,0x4c,0x19,0x00
.else
	.byte 0xc4,0x62,0x69,0xb9,0x0d,0xd4,0x4f,0x19,0x00
.endif
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x41,0x99,0x15,0x36,0x50,0x19,0x00
.else
	.byte 0xc4,0xe2,0x41,0x99,0x15,0x77,0x53,0x19,0x00
.endif
	vmovss xmm0, dword ptr [r13 + 28]
	imul eax, r12d, 2654435761
	add eax, dword ptr [r13 + 36]
	mov dword ptr [rbp - 196], eax
	vdivss xmm1, xmm9, xmm5
	vucomiss xmm9, xmm6
	vmulss xmm1, xmm1, xmm4
	jae .Lab847
	vucomiss xmm2, dword ptr [rbp - 44]
	ja .Lab847
	vbroadcastss xmm7, dword ptr [rip + int_240138]
	vcmpltss xmm2, xmm9, xmm5
	lea r14, [rbp - 196]
	lea ebx, [r15 + 4]
	vmovss dword ptr [rbp - 80], xmm9
	mov rdi, r14
	vblendvps xmm1, xmm7, xmm1, xmm2
	vdivss xmm2, xmm9, xmm6
	vsubss xmm2, xmm3, xmm2
	vmulss xmm1, xmm2, xmm1
	vmovss xmm2, dword ptr [rip + int_23ff64]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x69,0x99,0x05,0x1a,0x49,0x19,0x00
.else
	.byte 0xc4,0xe2,0x69,0x99,0x05,0x5f,0x4c,0x19,0x00
.endif
	vmovss dword ptr [rbp - 112], xmm1
	vmovaps xmm1, xmm4
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x31,0xa9,0x0d,0x48,0x52,0x19,0x00
.else
	.byte 0xc4,0xe2,0x31,0xa9,0x0d,0x89,0x55,0x19,0x00
.endif
	vmulss xmm0, xmm1, xmm0
	vmovss dword ptr [rbp - 56], xmm0
	vmulss xmm0, xmm9, dword ptr [rip + int_240038]
	vmovaps xmmword ptr [rbp - 128], xmm0
	call random_unit_float
	vmovaps xmmword ptr [rbp - 272], xmm0
	vmovss xmm0, dword ptr [rbp - 80]
	mov rdi, r14
	vmulss xmm0, xmm0, dword ptr [rip + int_2401e0]
	vmovaps xmmword ptr [rbp - 176], xmm0
	vmovss xmm0, dword ptr [r13 + 12]
	vmovaps xmmword ptr [rbp - 224], xmm0
	call random_unit_float
	vmovaps xmm1, xmmword ptr [rbp - 272]
	vbroadcastss xmm2, dword ptr [rip + int_2401d4]
	lea rdi, [rbp - 144]
	lea rsi, [rbp - 448]
	lea rdx, [rbp - 160]
	vinsertps xmm0, xmm1, xmm0, 16
	vbroadcastss xmm1, dword ptr [rip + int_23ffc8]
	vfmadd213ps xmm0, xmm2, xmm1
	vbroadcastss xmm1, dword ptr [rbp - 128]
	vmovaps xmm2, xmmword ptr [rbp - 224]
	vfmadd213ps xmm1, xmm0, xmmword ptr [rbp - 320]
	vbroadcastss xmm0, dword ptr [rbp - 176]
	vinsertps xmm2, xmm2, dword ptr [r13 + 16], 16
	vfmadd213ps xmm2, xmm0, xmm1
	vmovss xmm1, dword ptr [rbp - 240]
	vmovlps qword ptr [rbp - 144], xmm2
	vmovss xmm0, dword ptr [r13 + 28]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x71,0x99,0x05,0xf5,0x51,0x19,0x00
.else
	.byte 0xc4,0xe2,0x71,0x99,0x05,0x36,0x55,0x19,0x00
.endif
	vmovss xmm1, dword ptr [rbp - 80]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x71,0xb9,0x05,0xc3,0x4f,0x19,0x00
.else
	.byte 0xc4,0xe2,0x71,0xb9,0x05,0x04,0x53,0x19,0x00
.endif
	vmovss xmm1, dword ptr [rbp - 56]
	vaddss xmm2, xmm1, xmm1
	vsubss xmm0, xmm0, xmm1
	vmovss dword ptr [rbp - 136], xmm0
	vmovss xmm0, dword ptr [rbp - 288]
	call compute_trail_side_vectors
	vmovss xmm2, dword ptr [rip + int_240680]
	vmovss xmm3, dword ptr [rbp - 80]
	vmovss xmm1, dword ptr [rip + int_23fd10]
	vmovss xmm4, dword ptr [rbp - 204]
	xor eax, eax
	vdivss xmm0, xmm3, xmm2
	vsubss xmm0, xmm1, xmm0
	vcmpltss xmm1, xmm3, xmm2
	vmulss xmm0, xmm0, xmm0
	vandps xmm0, xmm1, xmm0
	vmulss xmm1, xmm0, dword ptr [rip + int_2407e0]
.Lab813:
	cmp rax, 3
	je .Lab84f
	vmovss xmm2, dword ptr [rbp + 4*rax - 636]
	vmovaps xmm3, xmm2
	vfmadd213ss xmm2, xmm1, xmm4
	vfmadd213ss xmm3, xmm0, xmm4
	vmovss dword ptr [rbp + 4*rax - 348], xmm2
	vmovss dword ptr [rbp + 4*rax - 192], xmm3
	inc rax
	jmp .Lab813
.Lab847:
	mov ebx, r15d
	jmp .Lab92c
.Lab84f:
	vmovss xmm0, dword ptr [rbp - 112]
	movsxd rax, r15d
	and qword ptr [rbp - 392], 0
	and dword ptr [rbp - 384], 0
	lea rdi, [rbp - 192]
	vmulss xmm0, xmm0, dword ptr [rbp - 576]
	imul r15, rax, 24
	add r15, qword ptr [rbp - 280]
	vmovaps xmm1, xmm0
	vmovss dword ptr [rbp - 80], xmm0
	call pack_color_with_alpha
	vmovss xmm0, dword ptr [rbp - 80]
	lea rdi, [rbp - 348]
	mov dword ptr [rbp - 296], eax
	vmovaps xmm1, xmm0
	call pack_color_with_alpha
	mov ecx, 264
	mov dword ptr [rbp - 292], eax
	mov rdi, r15
	lea rsi, [rbp - 144]
	lea rdx, [rbp - 448]
	lea r8, [rbp - 392]
	lea r9, [rbp - 296]
	bextr eax, dword ptr [rbp - 196], ecx
	lea rcx, [rbp - 160]
	push rax
	push 128
	push 0
	push 896
	call build_textured_quad
	vmovss xmm3, dword ptr [rip + int_23fd10]
	add rsp, 32
	vmovss xmm4, dword ptr [rip + int_240138]
	vmovss xmm5, dword ptr [rip + int_240980]
	vmovss xmm6, dword ptr [rip + int_23fc34]
	vmovss xmm7, dword ptr [rbp - 60]
	vmovss xmm8, dword ptr [rbp - 256]
	mov ecx, dword ptr [rbp - 368]
.Lab92c:
	dec r12d
	mov r15d, ebx
	jmp .Lab618
.Lab937:
	mov r12, qword ptr [rbp - 88]
	mov r14, qword ptr [rbp - 592]
.Lab942:
	inc r14d
	jmp .Lab49c
.Lab94a:
	push 4
	pop rdi
	xor esi, esi
	call set_flag_bits
	jmp .Lac098
.Lab959:
	mov rbx, qword ptr [rbp - 328]
	mov esi, r15d
	mov rdi, rbx
	call pop_render_state_entry
.Lab96b:
	lea rdx, [rbp - 408]
	push 1
	pop r8
	vmovss xmm0, dword ptr [rbp - 396]
	mov rcx, qword ptr [rbp - 232]
	mov rdi, rbx
	mov esi, 6400
	call allocate_vertex_batch
	mov qword ptr [rbp - 56], rax
	test rax, rax
	je .Lac098
	vcvtsi2ss xmm0, xmm15, dword ptr [rip + menu_effects_int_2cb7f8]
	lea rsi, [rbp - 408]
	mov rdi, r12
	vmovss dword ptr [rbp - 224], xmm0
	call get_nearer_trail_end
	xor ebx, ebx
	xor r14d, r14d
	mov dword ptr [rbp - 272], eax
.Lab9c9:
	cmp r14d, 2
	je .Lac08a
	xor edx, edx
.Lab9d5:
	mov eax, dword ptr [r12 + 45056]
	sub eax, dword ptr [r12 + 45060]
	cmp edx, eax
	jae .Lac082
	cmp ebx, 6397
	jge .Lac082
	mov esi, dword ptr [rbp - 272]
	mov rdi, r12
	mov dword ptr [rbp - 176], edx
	call get_trail_point
	mov r13, rax
	mov eax, dword ptr [rax + 36]
	lea rdi, [rbp - 132]
	mov dword ptr [rbp - 132], eax
	vmovss xmm0, dword ptr [r12 + 45068]
	vsubss xmm0, xmm0, dword ptr [r13 + 24]
	vmovss dword ptr [rbp - 128], xmm0
	vmovss xmm0, dword ptr [rbp - 224]
	call jitter_value
	vmovss xmm2, dword ptr [rbp - 128]
	vxorps xmm1, xmm1, xmm1
	vucomiss xmm1, xmm2
	ja .Lac075
	vdivss xmm1, xmm2, xmm0
	vmovss xmm0, dword ptr [rip + int_23fd10]
	vucomiss xmm1, xmm0
	jae .Lac075
	test r14d, r14d
	jne .Laba7b
	test byte ptr [r13 + 40], 1
	je .Lac075
.Laba7b:
	mov rdi, r13
	lea rsi, [rbp - 408]
	lea rdx, [rbp - 528]
	lea rcx, [rbp - 196]
	vmovss dword ptr [rbp - 112], xmm1
	call is_point_in_view
	test eax, eax
	je .Lac075
	vmovss xmm4, dword ptr [rbp - 128]
	vmovss xmm1, dword ptr [rbp - 112]
	vmovss xmm3, dword ptr [rip + int_23fd10]
	vmulss xmm0, xmm4, dword ptr [rip + int_23ffcc]
	vucomiss xmm1, dword ptr [rip + int_240138]
	vmovss dword ptr [rbp - 80], xmm3
	jbe .Labaf0
	vaddss xmm1, xmm1, dword ptr [rip + int_24022c]
	vmulss xmm2, xmm1, dword ptr [rip + int_23ffdc]
	vmulss xmm1, xmm2, xmm1
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x61,0x99,0x0d,0x21,0x41,0x19,0x00
.else
	.byte 0xc4,0xe2,0x61,0x99,0x0d,0x6a,0x44,0x19,0x00
.endif
	vmovss dword ptr [rbp - 80], xmm1
.Labaf0:
	vfmadd213ss xmm0, xmm4, xmm3
	mov r15d, dword ptr [r13 + 36]
	lea rdi, [rbp - 132]
	vdivss xmm0, xmm3, xmm0
	vmovss dword ptr [rbp - 44], xmm0
	vmovss xmm0, dword ptr [r13 + 28]
	vmovss dword ptr [rbp - 256], xmm0
	call random_unit_float
	vmovss xmm1, dword ptr [rbp - 196]
	vmovaps xmm2, xmm0
	xor eax, eax
	vmovss dword ptr [rbp - 60], xmm1
.Labb2f:
	cmp rax, 3
	je .Labb5e
	vmovss xmm0, dword ptr [rbp + 4*rax - 560]
	vmovss xmm1, dword ptr [rbp + 4*rax - 548]
	vmovss dword ptr [rbp + 4*rax - 192], xmm0
	vmovss dword ptr [rbp + 4*rax - 348], xmm1
	inc rax
	jmp .Labb2f
.Labb5e:
	vmovss xmm0, dword ptr [rbp - 128]
	mov eax, 2568
	mov edi, 1024
	vmulss xmm0, xmm0, dword ptr [rip + int_24066c]
	bextr eax, r15d, eax
	vcvtsi2ss xmm1, xmm15, eax
	push 31
	pop rsi
	vmovss dword ptr [rbp - 368], xmm2
	call get_tiled_value_noise
	vmovss xmm1, dword ptr [rbp - 128]
	vmovss xmm11, dword ptr [rip + int_23fd10]
	vmovss xmm3, dword ptr [rbp - 44]
	vmovss xmm13, dword ptr [rbp - 368]
	vmovss xmm5, dword ptr [rip + int_240778]
	vmovss xmm6, dword ptr [rbp - 60]
	vmovss xmm12, dword ptr [rbp - 112]
	cmp dword ptr [rbp - 536], 0
	vmulss xmm1, xmm1, dword ptr [rip + int_24099c]
.if GAME_VERSION == 1002
	.byte 0xc4,0x62,0x51,0xa9,0x2d,0x92,0x43,0x19,0x00
.else
	.byte 0xc4,0x62,0x51,0xa9,0x2d,0xd7,0x46,0x19,0x00
.endif
	vdivss xmm1, xmm1, dword ptr [rip + int_2400cc]
	vsubss xmm4, xmm11, xmm12
	vmulss xmm4, xmm4, dword ptr [rip + int_24033c]
	vaddss xmm2, xmm1, dword ptr [rip + int_2407e0]
	vmovaps xmm1, xmm11
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x61,0xb9,0x0d,0x3c,0x45,0x19,0x00
.else
	.byte 0xc4,0xe2,0x61,0xb9,0x0d,0x81,0x48,0x19,0x00
.endif
	vmovss xmm3, dword ptr [rip + int_240980]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x79,0xa9,0x1d,0xcf,0x43,0x19,0x00
.else
	.byte 0xc4,0xe2,0x79,0xa9,0x1d,0x14,0x47,0x19,0x00
.endif
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x51,0x99,0x05,0x22,0x44,0x19,0x00
.else
	.byte 0xc4,0xe2,0x51,0x99,0x05,0x67,0x47,0x19,0x00
.endif
	vaddss xmm5, xmm6, dword ptr [rip + int_23fd90]
	vcmpltss xmm6, xmm6, dword ptr [rip + int_23ff68]
	vdivss xmm5, xmm5, dword ptr [rip + int_24005c]
	je .Labd25
	vmovss xmm7, dword ptr [r13 + 24]
	vmovss xmm9, dword ptr [rip + int_23ff64]
	xor eax, eax
	vmulss xmm8, xmm9, xmm7
	vcvttps2dq xmm8, xmm8
	vcvtdq2ps xmm8, xmm8
	vfmsub231ss xmm8, xmm9, xmm7
	vaddss xmm7, xmm8, xmm11
.Labc5d:
	cmp rax, 3
	je .Labcfe
	vmovss xmm9, dword ptr [rip + int_23ff70]
	vxorps xmm8, xmm8, xmm8
	cmp rax, 2
	je .Labc7f
	vxorps xmm9, xmm9, xmm9
.Labc7f:
	vmovss xmm10, dword ptr [rip + menu_effects_int_2401e8]
	cmp rax, 1
	je .Labc92
	vmovaps xmm10, xmm9
.Labc92:
	vaddss xmm9, xmm10, xmm7
	vcvttps2dq xmm10, xmm9
	vcvtdq2ps xmm10, xmm10
	vsubss xmm9, xmm9, xmm10
	vmovss xmm10, dword ptr [rip + int_24055c]
.if GAME_VERSION == 1002
	.byte 0xc4,0x62,0x29,0x99,0x0d,0x16,0x43,0x19,0x00
.else
	.byte 0xc4,0x62,0x29,0x99,0x0d,0x5b,0x46,0x19,0x00
.endif
	vbroadcastss xmm10, dword ptr [rip + int_240984]
	vandps xmm9, xmm9, xmm10
	vaddss xmm9, xmm9, dword ptr [rip + int_23ffc8]
	vminss xmm10, xmm11, xmm9
	vcmpltss xmm8, xmm9, xmm8
	vandnps xmm8, xmm8, xmm10
	vmulss xmm9, xmm8, dword ptr [rip + int_2400c0]
.if GAME_VERSION == 1002
	.byte 0xc4,0x62,0x39,0xa9,0x0d,0x6b,0x4b,0x19,0x00
.else
	.byte 0xc4,0x62,0x39,0xa9,0x0d,0xac,0x4e,0x19,0x00
.endif
	vmovss dword ptr [rbp + 4*rax - 192], xmm9
	inc rax
	jmp .Labc5d
.Labcfe:
	xor eax, eax
.Labd00:
	cmp rax, 3
	je .Labd25
	vmovss xmm7, dword ptr [rip + int_24099c]
	vmulss xmm7, xmm7, dword ptr [rbp + 4*rax - 192]
	vmovss dword ptr [rbp + 4*rax - 348], xmm7
	inc rax
	jmp .Labd00
.Labd25:
	vmovss xmm7, dword ptr [rbp - 128]
	movsxd rbx, ebx
	xor r12d, r12d
	vcmpltss xmm7, xmm7, dword ptr [rip + int_2400cc]
	vblendvps xmm2, xmm11, xmm2, xmm7
	vmulss xmm2, xmm2, dword ptr [rbp - 256]
	vmulss xmm1, xmm1, xmm2
	vmulss xmm1, xmm1, dword ptr [rbp - 80]
	vmulss xmm1, xmm13, xmm1
	vmulss xmm1, xmm1, xmm3
	vmovss dword ptr [rbp - 256], xmm1
	vmovss xmm1, dword ptr [rip + int_240778]
	vcmpltss xmm1, xmm1, xmm12
	vblendvps xmm1, xmm11, xmm4, xmm1
	vmulss xmm0, xmm1, xmm0
	vblendvps xmm1, xmm11, xmm5, xmm6
	vmulss xmm0, xmm1, xmm0
	vmovss dword ptr [rbp - 112], xmm0
.Labd87:
	vmovss xmm6, dword ptr [rip + int_240864]
	test r14d, r14d
	jne .Labef8
	cmp r12d, 1
	ja .Labef8
	cmp rbx, 6397
	jge .Labfa1
	vmovss xmm1, dword ptr [r13 + 28]
	vmovss xmm0, dword ptr [rip + int_2408c0]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x71,0xb9,0x05,0x66,0x3f,0x19,0x00
.else
	.byte 0xc4,0xe2,0x71,0xb9,0x05,0xaf,0x42,0x19,0x00
.endif
	vmovaps xmm3, xmm0
	test r12d, r12d
	je .Labddb
	vmulss xmm0, xmm1, dword ptr [rip + int_2408c0]
	vaddss xmm3, xmm1, xmm1
.Labddb:
	vbroadcastss xmm2, dword ptr [rip + int_2402b4]
	vaddss xmm1, xmm3, xmm3
	lea r15, [rbx + 4]
	xor eax, eax
	vxorps xmm3, xmm3, xmm2
.Labdf2:
	cmp rax, 3
	je .Labe62
	cmp eax, 1
	je .Labe15
	vxorps xmm4, xmm4, xmm4
	test eax, eax
	jne .Labe1b
	vmovss xmm4, dword ptr [r13 + 16]
	vxorps xmm4, xmm4, xmm2
	vmulss xmm4, xmm0, xmm4
	jmp .Labe1b
.Labe15:
	vmulss xmm4, xmm0, dword ptr [r13 + 12]
.Labe1b:
	vmovss dword ptr [rbp + 4*rax - 448], xmm4
	vmovss xmm4, dword ptr [r13 + 4*rax + 12]
	vmulss xmm5, xmm1, xmm4
	vmovss dword ptr [rbp + 4*rax - 160], xmm5
	vmovaps xmm5, xmm6
	cmp rax, 2
	je .Labe46
	vxorps xmm5, xmm5, xmm5
.Labe46:
	vfmadd213ss xmm4, xmm3, dword ptr [rbp + 4*rax - 528]
	vaddss xmm4, xmm5, xmm4
	vmovss dword ptr [rbp + 4*rax - 144], xmm4
	inc rax
	jmp .Labdf2
.Labe62:
	xor eax, eax
	test r12d, r12d
	lea rcx, [rip + menu_effects_data_242768]
	vmovss xmm0, dword ptr [rbp - 112]
	vxorps xmm1, xmm1, xmm1
	lea rdi, [rbp - 192]
	sete al
	vmulss xmm0, xmm0, dword ptr [rcx + 4*rax]
	vmulss xmm0, xmm0, dword ptr [rbp - 80]
	call pack_color_with_alpha
	imul rdi, rbx, 24
	and qword ptr [rbp - 392], 0
	and dword ptr [rbp - 384], 0
	add rdi, qword ptr [rbp - 56]
	mov dword ptr [rbp - 296], eax
	mov dword ptr [rbp - 292], eax
	lea rsi, [rbp - 144]
	lea rdx, [rbp - 448]
	lea rcx, [rbp - 160]
	lea r8, [rbp - 392]
	lea r9, [rbp - 296]
	push 0
	mov eax, 128
	push rax
	push rax
	push 896
	call build_textured_quad
	add rsp, 32
	inc r12d
	mov rbx, r15
	jmp .Labd87
.Labef8:
	mov r12, qword ptr [rbp - 88]
	test r14d, r14d
	je .Lac075
	lea rdi, [rbp - 132]
	call random_unit_float
	vmovss xmm2, dword ptr [rbp - 256]
	vmovss dword ptr [rbp - 80], xmm0
	lea rdi, [rbp - 528]
	lea rsi, [rbp - 448]
	lea rdx, [rbp - 160]
	vmulss xmm0, xmm2, dword ptr [r13 + 32]
	vmulss xmm2, xmm2, dword ptr [rip + int_24040c]
	vdivss xmm1, xmm0, dword ptr [r13 + 28]
	vmovss xmm0, dword ptr [rbp - 60]
	call compute_trail_side_vectors
	vmovss xmm0, dword ptr [rbp - 520]
	vmovss xmm1, dword ptr [rbp - 256]
	vmovss xmm2, dword ptr [rbp - 128]
	xor eax, eax
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x71,0xb9,0x05,0x37,0x47,0x19,0x00
.else
	.byte 0xc4,0xe2,0x71,0xb9,0x05,0x78,0x4a,0x19,0x00
.endif
	vmovss dword ptr [rbp - 520], xmm0
	vmulss xmm0, xmm1, dword ptr [rip + int_24091c]
	vmulss xmm0, xmm0, dword ptr [rbp - 44]
.Labf86:
	cmp rax, 3
	je .Labfaa
	vmulss xmm1, xmm0, dword ptr [r13 + 4*rax + 12]
	vmovss dword ptr [rbp + 4*rax - 144], xmm1
	inc rax
	jmp .Labf86
.Labfa1:
	mov r12, qword ptr [rbp - 88]
	jmp .Lac075
.Labfaa:
	vmovss xmm0, dword ptr [rbp - 80]
	xor edx, edx
	vmulss xmm0, xmm0, dword ptr [rip + int_240508]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x69,0xb9,0x05,0xa6,0x47,0x19,0x00
.else
	.byte 0xc4,0xe2,0x69,0xb9,0x05,0xe7,0x4a,0x19,0x00
.endif
	vcvttss2si rax, xmm0
	push 28
	pop rcx
	div ecx
	vmovss xmm0, dword ptr [rbp - 112]
	movsxd rax, ebx
	lea rdi, [rbp - 192]
	imul r15, rax, 24
	add r15, qword ptr [rbp - 56]
	mov dword ptr [rbp - 80], edx
	vmovaps xmm1, xmm0
	call pack_color_with_alpha
	vmovss xmm0, dword ptr [rbp - 112]
	lea rdi, [rbp - 348]
	mov dword ptr [rbp - 336], eax
	vmovaps xmm1, xmm0
	call pack_color_with_alpha
	mov ecx, dword ptr [rbp - 80]
	mov dword ptr [rbp - 332], eax
	xor r11d, r11d
	mov rdi, r15
	lea rsi, [rbp - 528]
	lea rdx, [rbp - 448]
	lea r8, [rbp - 144]
	lea r9, [rbp - 336]
	mov eax, ecx
	shl eax, 6
	cmp ecx, 14
	mov ecx, 286
	lea r10d, [rax - 896]
	setae r11b
	cmovb r10d, eax
	bextr eax, dword ptr [r13 + 36], ecx
	shl r11d, 7
	lea rcx, [rbp - 160]
	push rax
	push 64
	push r11
	push r10
	call build_textured_quad
	add rsp, 32
	add ebx, 4
.Lac075:
	mov edx, dword ptr [rbp - 176]
	inc edx
	jmp .Lab9d5
.Lac082:
	inc r14d
	jmp .Lab9c9
.Lac08a:
	mov rdi, qword ptr [rbp - 328]
	mov esi, ebx
	call pop_render_state_entry
.Lac098:
	call get_time_microseconds
	sub eax, dword ptr [rbp - 584]
	mov dword ptr [rip + menu_effects_int_2f6070], eax
.Lac0a9:
	add rsp, 600
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size update_overlay_effect_geometry, . - update_overlay_effect_geometry
.endif

// Gives back the background blur requests the menu made.
.ifndef FROM_C_release_blur_requests
	.section .text.release_blur_requests,"ax",@progbits
	.globl release_blur_requests
	.type release_blur_requests,@function
release_blur_requests:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	movabs rax, 627065227264
	cmp qword ptr [rax], 0
	je .Ld78f2
	mov ebx, 31744
	add rbx, qword ptr [rax]
	je .Ld78f2
	movabs r14, 5932731931963049800
	cmp qword ptr [rbx], r14
	jne .Ld78f2
	cmp dword ptr [rbx + 400], 0
	je .Ld78b6
	lock
	dec dword ptr [GAME_C30D454]
	lea rdi, [rip + aBlurReleasedCo]
	xor eax, eax
	and dword ptr [rbx + 400], 0
	mov esi, dword ptr [GAME_C30D454]
	call write_log_line
	cmp qword ptr [rbx], r14
	jne .Ld78f2
.Ld78b6:
	cmp dword ptr [rbx + 504], 0
	je .Ld78d3
	lock
	dec dword ptr [GAME_C30D454]
	and dword ptr [rbx + 504], 0
	cmp qword ptr [rbx], r14
	jne .Ld78f2
.Ld78d3:
	mov eax, dword ptr [rbx + 992]
	test eax, eax
	je .Ld78f2
	lock
	sub dword ptr [GAME_C30D454], eax
	and dword ptr [rbx + 992], 0
	inc dword ptr [rip + blur_release_generation]
.Ld78f2:
	pop rbx
	pop r14
	pop rbp
	ret
	.size release_blur_requests, . - release_blur_requests
.endif

// Draws all queued world shapes through a script call and empties the queue.
.ifndef FROM_C_draw_queued_marker_lines
	.section .text.draw_queued_marker_lines,"ax",@progbits
	.globl draw_queued_marker_lines
	.type draw_queued_marker_lines,@function
draw_queued_marker_lines:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 72
	lea r12, [rip + menu_effects_data_2e36d0]
	xor r13d, r13d
	lea rbx, [rbp - 80]
	push 5
	pop r14
	lea r15, [rbp - 112]
.L104fa1:
	movsxd rax, dword ptr [rip + marker_line_count]
	cmp r13, rax
	jge .L104ffa
	vmovss xmm0, dword ptr [r12 - 8]
	vmovsd xmm1, qword ptr [r12 - 16]
	mov rax, qword ptr [r12]
	mov qword ptr [rbp - 64], 1109393408
	mov edi, NATIVE_REMOVE_MODEL_HIDE
	mov rsi, rbx
	mov edx, r14d
	mov rcx, r15
	mov qword ptr [rbp - 56], rax
	and qword ptr [rbp - 48], 0
	vmovsd qword ptr [rbp - 80], xmm1
	vmovss dword ptr [rbp - 72], xmm0
	and dword ptr [rbp - 68], 0
	call call_native_guarded
	inc r13
	add r12, 24
	jmp .L104fa1
.L104ffa:
	and dword ptr [rip + marker_line_count], 0
	add rsp, 72
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size draw_queued_marker_lines, . - draw_queued_marker_lines
.endif

// Unsure: ages, moves and writes the menu's own particles into game buffers.
.ifndef FROM_C_update_custom_particles
	.section .text.update_custom_particles,"ax",@progbits
	.globl update_custom_particles
	.type update_custom_particles,@function
update_custom_particles:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 792
	movabs r12, 627065227264
	cmp qword ptr [r12], 0
	je .L150d7a
	vmovaps xmm1, xmm0
	vxorps xmm0, xmm0, xmm0
	vmovss dword ptr [rbp - 44], xmm1
	call shift_particle_times
	vmovss xmm0, dword ptr [rbp - 44]
	vxorps xmm1, xmm1, xmm1
	mov r15, qword ptr [GAME_C54EF98]
	vucomiss xmm0, xmm1
	jbe .L1507ac
	mov rax, qword ptr [r12]
	cmp dword ptr [rax + 24576], 0
	sete al
	test r15, r15
	setne cl
	and cl, al
	cmp cl, 1
	jne .L150c13
	cmp word ptr [r15 + 8], 7216
	jne .L150c13
	mov rax, qword ptr [r15]
	lea rcx, [r15 + 312]
	xor edi, edi
	mov qword ptr [rbp - 120], rcx
	lea rcx, [rax + 28]
	mov qword ptr [rbp - 80], rax
	add rax, 24
	mov qword ptr [rbp - 112], rcx
	mov qword ptr [rbp - 104], rax
	push 1
	pop r13
	xor r10d, r10d
	xor ecx, ecx
	mov qword ptr [rbp - 64], r15
.L150547:
	movsxd rax, ecx
	mov dword ptr [rbp - 56], r10d
	mov qword ptr [rbp - 88], rax
	cmp rdi, 4080
	je .L150970
	imul rax, rdi, 12
	mov dword ptr [rbp - 48], ecx
	lea rcx, [r15 + 312]
	lea rsi, [rbp - 96]
	mov qword ptr [rbp - 72], rdi
	movsx rbx, word ptr [rcx + rax + 8]
	movsx r15, word ptr [rcx + rax + 10]
	mov qword ptr [rbp - 128], rbx
	add rbx, r15
	call get_atlas_cell_coords
	vmovss xmm5, dword ptr [rip + int_23fd9c]
	vmovss xmm4, dword ptr [rip + int_2408bc]
	vmovss xmm0, dword ptr [rip + int_240190]
	imul rax, r15, 40
	mov rcx, qword ptr [rbp - 80]
	mov r14, qword ptr [rbp - 96]
	mov rdi, r15
	xor edx, edx
	lea rsi, [rcx + rax]
	xor ecx, ecx
.L1505bc:
	cmp rdi, rbx
	jge .L150608
	vmovss xmm1, dword ptr [rsi + 24]
	vucomiss xmm1, xmm0
	jbe .L1505d7
	vucomiss xmm5, xmm1
	jbe .L1505d7
	mov ecx, r13d
	jmp .L1505f8
.L1505d7:
	vcmpltss xmm2, xmm1, xmm4
	vcmpltss xmm3, xmm5, xmm1
	vandps xmm2, xmm3, xmm2
	vmovd r8d, xmm2
	test r8b, 1
	jne .L1505f4
	vmovaps xmm1, xmm4
.L1505f4:
	vmovaps xmm4, xmm1
.L1505f8:
	cmp qword ptr [rsi], r14
	cmove edx, r13d
	inc rdi
	add rsi, 40
	jmp .L1505bc
.L150608:
	vmovss xmm0, dword ptr [rbp - 44]
	cmp word ptr [rbp - 128], 0
	mov r10d, dword ptr [rbp - 56]
	je .L150696
	vmovss xmm5, dword ptr [rip + int_24020c]
	test edx, edx
	jne .L150696
	test ecx, ecx
	je .L150630
	vmovss xmm4, dword ptr [rip + int_2407e0]
.L150630:
	vaddss xmm1, xmm4, dword ptr [rip + int_23fe84]
	vaddss xmm2, xmm4, dword ptr [rip + int_2403c8]
	mov rdx, qword ptr [rbp - 112]
	mov r8, r15
	lea rsi, [rdx + rax]
	mov rdi, rsi
	push -1
	pop rdx
.L150651:
	vucomiss xmm5, xmm4
	jb .L150682
	cmp r8, rbx
	jge .L150682
	cmp byte ptr [rdi], 0
	jne .L150679
	vmovss xmm3, dword ptr [rdi - 4]
	mov r9d, edx
	vucomiss xmm2, xmm3
	cmova r9d, r8d
	vucomiss xmm3, xmm1
	cmova edx, r9d
.L150679:
	inc r8
	add rdi, 40
	jmp .L150651
.L150682:
	test edx, edx
	js .L1506a9
	mov rax, qword ptr [r12]
	cmp dword ptr [rax + 24576], 351
	jle .L1506f4
.L150696:
	mov r15, qword ptr [rbp - 64]
.L15069a:
	mov rdi, qword ptr [rbp - 72]
	mov ecx, dword ptr [rbp - 48]
.L1506a1:
	inc rdi
	jmp .L150547
.L1506a9:
	vmovss xmm2, dword ptr [rip + int_2408d0]
	add rax, qword ptr [rbp - 104]
	mov rdi, qword ptr [rbp - 72]
	mov ecx, dword ptr [rbp - 48]
.L1506bc:
	cmp r15, rbx
	jge .L1506d2
	vmovss xmm1, dword ptr [rax]
	inc r15
	add rax, 40
	vmaxss xmm2, xmm1, xmm2
	jmp .L1506bc
.L1506d2:
	cmp ecx, 70
	jge .L1506ee
	mov rax, qword ptr [rbp - 88]
	inc ecx
	mov word ptr [rbp + 2*rax - 272], di
	vmovss dword ptr [rbp + 4*rax - 832], xmm2
.L1506ee:
	mov r15, qword ptr [rbp - 64]
	jmp .L1506a1
.L1506f4:
	mov eax, edx
	test ecx, ecx
	je .L15074b
.L1506fa:
	cmp r15, rbx
	jge .L150747
	cmp r10d, 130
	jg .L150747
	cmp rax, r15
	je .L15073e
	cmp byte ptr [rsi], 0
	jne .L15073e
	vmovss xmm0, dword ptr [rsi - 4]
	vucomiss xmm0, dword ptr [rip + menu_effects_int_240618]
	jbe .L15073e
	vmovss xmm1, dword ptr [rip + menu_effects_int_2409c8]
	vucomiss xmm1, xmm0
	jbe .L15073e
	movsxd rcx, r10d
	inc r10d
	mov word ptr [rbp + 2*rcx - 544], r15w
.L15073e:
	inc r15
	add rsi, 40
	jmp .L1506fa
.L150747:
	mov dword ptr [rbp - 56], r10d
.L15074b:
	mov rcx, qword ptr [r12]
	mov rsi, qword ptr [r12]
	imul rbx, rax, 40
	movsxd rsi, dword ptr [rsi + 24576]
	mov word ptr [rcx + 2*rsi + 24584], dx
	mov rcx, qword ptr [r12]
	mov rdx, qword ptr [r12]
	mov r15, qword ptr [rbp - 80]
	movsxd rsi, dword ptr [rdx + 24576]
	lea edi, [rsi + 1]
	mov dword ptr [rdx + 24576], edi
	lea rdi, [rcx + 8*rsi + 25288]
	lea rsi, [r15 + rbx]
	push 8
	pop rdx
	call memcpy
	mov qword ptr [r15 + rbx], r14
	vmovss xmm0, dword ptr [rbp - 44]
	mov r15, qword ptr [rbp - 64]
	mov r10d, dword ptr [rbp - 56]
	jmp .L15069a
.L1507ac:
	test r15, r15
	je .L15094a
	mov rbx, qword ptr [r15]
	vxorps xmm0, xmm0, xmm0
	add r15, 312
	call expire_particle_entries
	mov rax, qword ptr [r12]
	and dword ptr [rax + 29568], 0
.L1507d3:
	mov rax, qword ptr [r12]
	cmp dword ptr [rax + 24580], 0
	je .L1508f2
	mov rax, qword ptr [r12]
	dec dword ptr [rax + 24580]
	mov rax, qword ptr [r12]
	mov rcx, qword ptr [r12]
	movsxd rcx, dword ptr [rcx + 24580]
	imul rcx, rcx, 24
	mov eax, dword ptr [rax + rcx + 28124]
	mov rcx, qword ptr [r12]
	mov rdx, qword ptr [r12]
	movsxd rdx, dword ptr [rdx + 24580]
	imul rdx, rdx, 24
	movzx ecx, word ptr [rcx + rdx + 28104]
	imul rcx, rcx, 12
	mov dword ptr [r15 + rcx + 8], eax
	mov rax, qword ptr [r12]
	mov rcx, qword ptr [r12]
	movsxd rcx, dword ptr [rcx + 24580]
	imul rcx, rcx, 24
	vmovss xmm0, dword ptr [rax + rcx + 28116]
	mov rax, qword ptr [r12]
	mov rsi, qword ptr [r12]
	movsxd rcx, dword ptr [rsi + 24580]
	imul rcx, rcx, 24
	movzx eax, word ptr [rax + rcx + 28104]
	imul rax, rax, 12
	vmovss dword ptr [r15 + rax], xmm0
	mov rax, qword ptr [r12]
	mov rcx, qword ptr [r12]
	movsxd rcx, dword ptr [rcx + 24580]
	imul rcx, rcx, 24
	vmovss xmm0, dword ptr [rax + rcx + 28120]
	mov rax, qword ptr [r12]
	mov rdx, qword ptr [r12]
	movsxd rcx, dword ptr [rdx + 24580]
	imul rcx, rcx, 24
	movzx eax, word ptr [rax + rcx + 28104]
	imul rax, rax, 12
	vmovss dword ptr [r15 + rax + 4], xmm0
	mov rax, qword ptr [r12]
	mov rcx, qword ptr [r12]
	movsxd rcx, dword ptr [rcx + 24580]
	imul rcx, rcx, 24
	mov rax, qword ptr [rax + rcx + 28108]
	mov rcx, qword ptr [r12]
	mov rdx, qword ptr [r12]
	movsxd rdx, dword ptr [rdx + 24580]
	imul rdx, rdx, 24
	movzx ecx, word ptr [rcx + rdx + 28106]
	imul rcx, rcx, 40
	mov qword ptr [rbx + rcx], rax
	jmp .L1507d3
.L1508f2:
	vmovss xmm0, dword ptr [rbp - 44]
.L1508f7:
	mov rax, qword ptr [r12]
	cmp dword ptr [rax + 24576], 0
	je .L150c1d
	mov rax, qword ptr [r12]
	dec dword ptr [rax + 24576]
	mov rax, qword ptr [r12]
	mov rcx, qword ptr [r12]
	movsxd rcx, dword ptr [rcx + 24576]
	mov rax, qword ptr [rax + 8*rcx + 25288]
	mov rcx, qword ptr [r12]
	mov rdx, qword ptr [r12]
	movsxd rdx, dword ptr [rdx + 24576]
	movzx ecx, word ptr [rcx + 2*rdx + 24584]
	imul rcx, rcx, 40
	mov qword ptr [rbx + rcx], rax
	jmp .L1508f7
.L15094a:
	mov rax, qword ptr [r12]
	and dword ptr [rax + 29568], 0
	mov rax, qword ptr [r12]
	and dword ptr [rax + 24580], 0
	mov rax, qword ptr [r12]
	and dword ptr [rax + 24576], 0
	jmp .L150c1d
.L150970:
	add r15, 320
	xor ebx, ebx
	xor ecx, ecx
.L15097b:
	movsxd r14, ecx
	cmp rbx, 4079
	ja .L150aab
	cmp ecx, r10d
	jge .L150aab
	mov rax, qword ptr [r12]
	cmp dword ptr [rax + 24580], 61
	jge .L150aab
	cmp word ptr [r15], 0
	jne .L150a9f
	movzx r14d, word ptr [rbp + 2*r14 - 544]
	inc ecx
	mov edi, ebx
	lea rsi, [rbp - 96]
	lea r13, [r15 - 8]
	mov dword ptr [rbp - 72], ecx
	call get_atlas_cell_coords
	mov rax, qword ptr [r12]
	mov rcx, qword ptr [r12]
	movsxd rcx, dword ptr [rcx + 24580]
	imul rcx, rcx, 24
	mov word ptr [rax + rcx + 28104], bx
	mov rax, qword ptr [r12]
	mov rcx, qword ptr [r12]
	movsxd rcx, dword ptr [rcx + 24580]
	imul rcx, rcx, 24
	mov word ptr [rax + rcx + 28106], r14w
	mov rax, qword ptr [r12]
	mov rcx, qword ptr [r12]
	mov edx, dword ptr [r13 + 8]
	movsxd rcx, dword ptr [rcx + 24580]
	imul rcx, rcx, 24
	mov dword ptr [rax + rcx + 28124], edx
	mov rdx, qword ptr [r13]
	imul r13, r14, 40
	mov qword ptr [rax + rcx + 28116], rdx
	mov rax, qword ptr [r12]
	mov rcx, qword ptr [r12]
	mov qword ptr [rbp - 64], r15
	mov r15, qword ptr [rbp - 80]
	movsxd rdx, dword ptr [rcx + 24580]
	lea esi, [rdx + 1]
	mov dword ptr [rcx + 24580], esi
	imul rcx, rdx, 24
	lea rsi, [r15 + r13]
	lea rdi, [rax + rcx + 28108]
	push 8
	pop rdx
	call memcpy
	mov rax, qword ptr [rbp - 96]
	mov ecx, dword ptr [rbp - 72]
	mov r10d, dword ptr [rbp - 56]
	vmovss xmm0, dword ptr [rbp - 44]
	shl r14d, 16
	inc r14d
	mov qword ptr [r15 + r13], rax
	vmovss xmm1, dword ptr [r15 + r13 + 24]
	mov r15, qword ptr [rbp - 64]
	vmovss dword ptr [r15 - 4], xmm1
	vmovss dword ptr [r15 - 8], xmm1
	mov dword ptr [r15], r14d
.L150a9f:
	inc rbx
	add r15, 12
	jmp .L15097b
.L150aab:
	movsxd r15, r10d
	xor r13d, r13d
	push 8
	pop rbx
.L150ab4:
	cmp r13, qword ptr [rbp - 88]
	jge .L150c13
	lea rax, [r14 + r13]
	cmp rax, r15
	jge .L150c13
	vmovss xmm1, dword ptr [rbp + 4*r13 - 832]
	vmovss xmm0, dword ptr [rip + menu_effects_int_240820]
	vucomiss xmm0, xmm1
	ja .L150af5
	vmovss xmm0, dword ptr [rip + int_240608]
	vucomiss xmm1, xmm0
	ja .L150af5
	vmovaps xmm0, xmm1
.L150af5:
	movzx eax, word ptr [rbp + 2*r13 - 272]
	vmovss xmm2, dword ptr [rip + int_240990]
	vxorps xmm1, xmm1, xmm1
	vcmpltss xmm1, xmm1, xmm0
	movzx ecx, ax
	lea rax, [rbp + 2*r14 - 544]
	movzx eax, word ptr [rax + 2*r13]
	mov rdx, qword ptr [r12]
	mov rsi, qword ptr [r12]
	vandps xmm1, xmm1, xmm2
	movsxd rsi, dword ptr [rsi + 29568]
	movzx eax, ax
	imul rsi, rsi, 28
	mov word ptr [rdx + rsi + 29572], cx
	imul rcx, rcx, 12
	mov rdx, qword ptr [r12]
	mov rsi, qword ptr [r12]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x79,0xb9,0x0d,0xc2,0xf1,0x0e,0x00
.else
	.byte 0xc4,0xe2,0x79,0xb9,0x0d,0xb9,0xf2,0x0e,0x00
.endif
	movsxd rsi, dword ptr [rsi + 29568]
	imul rsi, rsi, 28
	mov word ptr [rdx + rsi + 29574], ax
	vcvttss2si edx, xmm1
	mov rsi, qword ptr [r12]
	mov rdi, qword ptr [r12]
	movsxd rdi, dword ptr [rdi + 29568]
	imul rdi, rdi, 28
	mov word ptr [rsi + rdi + 29596], dx
	mov rdx, qword ptr [r12]
	mov rsi, qword ptr [r12]
	mov r8, qword ptr [rbp - 120]
	movsxd rsi, dword ptr [rsi + 29568]
	mov edi, dword ptr [r8 + rcx + 8]
	imul rsi, rsi, 28
	mov dword ptr [rdx + rsi + 29592], edi
	mov rcx, qword ptr [r8 + rcx]
	mov qword ptr [rdx + rsi + 29584], rcx
	mov rcx, qword ptr [r12]
	mov rdx, qword ptr [r12]
	movsxd rdx, dword ptr [rdx + 29568]
	imul rdx, rdx, 28
	mov byte ptr [rcx + rdx + 29598], 0
	mov rcx, qword ptr [r12]
	mov rdx, qword ptr [r12]
	movsxd rsi, dword ptr [rdx + 29568]
	lea edi, [rsi + 1]
	mov dword ptr [rdx + 29568], edi
	imul rdx, rsi, 28
	imul rsi, rax, 40
	add rsi, qword ptr [rbp - 80]
	lea rdi, [rcx + rdx + 29576]
	mov rdx, rbx
	call memcpy
	vmovss xmm0, dword ptr [rbp - 44]
	inc r13
	jmp .L150ab4
.L150c13:
	call expire_particle_entries
	vmovss xmm0, dword ptr [rbp - 44]
.L150c1d:
	vxorps xmm1, xmm1, xmm1
	xor ecx, ecx
	mov rax, qword ptr [r12]
	vucomiss xmm0, xmm1
	seta cl
	cmp dword ptr [rax + 31532], ecx
	je .L150d6a
	vucomiss xmm0, xmm1
	mov r13d, 6976
	mov dword ptr [rbp - 88], ecx
	setbe byte ptr [rbp - 80]
	xor ebx, ebx
.L150c4d:
	cmp rbx, 2
	je .L150d5d
	vucomiss xmm0, xmm1
	lea r15d, [rbx + 1]
	vxorps xmm0, xmm0, xmm0
	mov qword ptr [rbp - 56], r13
	mov r13, r12
	mov edi, r15d
	seta r12b
	call find_effect_resource
	vmovss xmm0, dword ptr [rip + int_23fd10]
	mov edi, r15d
	mov r14, rax
	call find_effect_resource
	mov r15, rax
	test r14, r14
	setne al
	test r15, r15
	setne cl
	and al, r12b
	and al, cl
	cmp al, 1
	jne .L150ce4
	mov r12, r13
	mov rax, qword ptr [r13]
	mov r13, qword ptr [rbp - 56]
	mov rsi, r14
	lea rdi, [rax + r13 + 24576]
	push 32
	pop rdx
	call memcpy
	mov rax, qword ptr [r12]
	mov rdi, r14
	mov rsi, r15
	mov qword ptr [rax + 8*rbx + 31536], r14
	push 32
	pop rdx
	call memcpy
	vmovss xmm0, dword ptr [rbp - 44]
	vxorps xmm1, xmm1, xmm1
	jmp .L150d51
.L150ce4:
	test r14, r14
	mov r12, r13
	setne al
	and al, byte ptr [rbp - 80]
	cmp al, 1
	jne .L150d31
	mov rax, qword ptr [r12]
	vmovss xmm0, dword ptr [rbp - 44]
	mov r13, qword ptr [rbp - 56]
	vxorps xmm1, xmm1, xmm1
	cmp r14, qword ptr [rax + 8*rbx + 31536]
	jne .L150d44
	mov rax, qword ptr [r12]
	mov rdi, r14
	lea rsi, [rax + r13 + 24576]
	push 32
	pop rdx
	call memcpy
	vmovss xmm0, dword ptr [rbp - 44]
	vxorps xmm1, xmm1, xmm1
	jmp .L150d44
.L150d31:
	vmovss xmm0, dword ptr [rbp - 44]
	vxorps xmm1, xmm1, xmm1
	mov r13, qword ptr [rbp - 56]
	vucomiss xmm0, xmm1
	ja .L150d51
.L150d44:
	mov rax, qword ptr [r12]
	and qword ptr [rax + 8*rbx + 31536], 0
.L150d51:
	inc rbx
	add r13, 32
	jmp .L150c4d
.L150d5d:
	mov rax, qword ptr [r12]
	mov ecx, dword ptr [rbp - 88]
	mov dword ptr [rax + 31532], ecx
.L150d6a:
	call shift_particle_times
	mov dword ptr [GAME_E08B864], 0
.L150d7a:
	add rsp, 792
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size update_custom_particles, . - update_custom_particles
.endif

// Moves the timestamps of the game's particle entries by a time difference.
.ifndef FROM_C_shift_particle_times
	.section .text.shift_particle_times,"ax",@progbits
	.globl shift_particle_times
	.type shift_particle_times,@function
shift_particle_times:
	movabs rax, 627065227264
	mov rcx, qword ptr [GAME_C54EF98]
	mov rdx, qword ptr [rax]
	test rcx, rcx
	je .L150e2a
	vsubss xmm1, xmm0, dword ptr [rdx + 31616]
	vxorps xmm2, xmm2, xmm2
	vucomiss xmm1, xmm2
	jne .L150dbe
	jnp .L150e2a
.L150dbe:
	movzx esi, word ptr [rcx + 8]
	cmp si, word ptr [rcx + 10]
	ja .L150e2a
	mov rdx, qword ptr [rcx]
	imul rsi, rsi, 40
	xor edi, edi
.L150dd1:
	cmp rsi, rdi
	je .L150de8
	vaddss xmm2, xmm1, dword ptr [rdx + rdi + 24]
	vmovss dword ptr [rdx + rdi + 24], xmm2
	add rdi, 40
	jmp .L150dd1
.L150de8:
	vbroadcastss xmm1, xmm1
	xor edx, edx
.L150def:
	cmp rdx, 48960
	je .L150e1f
	cmp word ptr [rcx + rdx + 320], 0
	jle .L150e19
	vmovsd xmm2, qword ptr [rcx + rdx + 312]
	vaddps xmm2, xmm1, xmm2
	vmovlps qword ptr [rcx + rdx + 312], xmm2
.L150e19:
	add rdx, 12
	jmp .L150def
.L150e1f:
	mov rax, qword ptr [rax]
	vmovss dword ptr [rax + 31616], xmm0
.L150e2a:
	ret
	.size shift_particle_times, . - shift_particle_times
.endif

// Unsure: advances each particle group and writes its draw entries.
.ifndef FROM_C_expire_particle_entries
	.section .text.expire_particle_entries,"ax",@progbits
	.globl expire_particle_entries
	.type expire_particle_entries,@function
expire_particle_entries:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	mov r15, qword ptr [GAME_C54EF98]
	test r15, r15
	je .L150fcc
	vaddss xmm2, xmm0, dword ptr [rip + int_2407e0]
	vmovss xmm4, dword ptr [rip + int_240764]
	vmovss xmm5, dword ptr [rip + int_2403e8]
	mov rsi, qword ptr [r15]
	movabs rdx, 627065227264
	add r15, 312
	mov ebx, 5022
	xor r13d, r13d
	vxorps xmm3, xmm3, xmm3
	vmovss dword ptr [rbp - 48], xmm0
	mov qword ptr [rbp - 56], rsi
	vmovss dword ptr [rbp - 44], xmm2
.L150e93:
	mov rax, qword ptr [rdx]
	movsxd rax, dword ptr [rax + 29568]
	cmp r13, rax
	jge .L150fcc
	cmp r13, 69
	ja .L150fcc
	mov rax, qword ptr [rdx]
	vucomiss xmm0, xmm3
	lea r14, [rax + 24576]
	jbe .L150f69
	movsx ecx, word ptr [r14 + rbx - 2]
	vcvtsi2ss xmm1, xmm15, ecx
	vfmadd213ss xmm1, xmm4, xmm5
	vucomiss xmm2, xmm1
	setae cl
	cmp byte ptr [r14 + rbx], cl
	je .L150fc0
	vucomiss xmm2, xmm1
	jb .L150f76
	movzx edi, word ptr [r14 + rbx - 26]
	lea rsi, [rbp - 72]
	lea r12, [r14 + rbx]
	mov qword ptr [rbp - 64], rdi
	call get_atlas_cell_coords
	movzx ecx, word ptr [r14 + rbx - 24]
	mov rsi, qword ptr [rbp - 56]
	mov rax, qword ptr [rbp - 72]
	vmovss xmm2, dword ptr [rbp - 44]
	vmovss xmm0, dword ptr [rbp - 48]
	vmovss xmm5, dword ptr [rip + int_2403e8]
	vmovss xmm4, dword ptr [rip + int_240764]
	vxorps xmm3, xmm3, xmm3
	imul rdx, rcx, 40
	shl ecx, 16
	inc ecx
	mov qword ptr [rsi + rdx], rax
	vmovss xmm1, dword ptr [rsi + rdx + 24]
	imul rax, qword ptr [rbp - 64], 12
	movabs rdx, 627065227264
	vmovss dword ptr [r15 + rax + 4], xmm1
	vmovss dword ptr [r15 + rax], xmm1
	mov dword ptr [r15 + rax + 8], ecx
	mov al, 1
	jmp .L150fbc
.L150f69:
	cmp byte ptr [r14 + rbx], 0
	je .L150fc0
	lea r12, [r14 + rbx]
	jmp .L150f86
.L150f76:
	imul rcx, r13, 28
	lea r12, [rax + rcx + 29572]
	add r12, 26
.L150f86:
	movzx ecx, word ptr [r14 + rbx - 26]
	mov eax, dword ptr [r14 + rbx - 6]
	imul rcx, rcx, 12
	mov dword ptr [r15 + rcx + 8], eax
	vmovsd xmm1, qword ptr [r14 + rbx - 14]
	vmovsd qword ptr [r15 + rcx], xmm1
	movzx ecx, word ptr [r14 + rbx - 24]
	mov rax, qword ptr [r14 + rbx - 22]
	imul rcx, rcx, 40
	mov qword ptr [rsi + rcx], rax
	xor eax, eax
.L150fbc:
	mov byte ptr [r12], al
.L150fc0:
	inc r13
	add rbx, 28
	jmp .L150e93
.L150fcc:
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size expire_particle_entries, . - expire_particle_entries
.endif

// Computes the texture coordinates of a cell in a 68-wide atlas.
.ifndef FROM_C_get_atlas_cell_coords
	.section .text.get_atlas_cell_coords,"ax",@progbits
	.globl get_atlas_cell_coords
	.type get_atlas_cell_coords,@function
get_atlas_cell_coords:
	mov eax, edi
	push 68
	pop rcx
	cdq
	idiv ecx
	vmovd xmm0, eax
	vpinsrw xmm0, xmm0, edx, 1
	vpsllw xmm0, xmm0, 9
	vpbroadcastd xmm0, xmm0
	vpaddw xmm0, xmm0, xmmword ptr [rip + menu_effects_block_242370]
	vmovq qword ptr [rsi], xmm0
	ret
	.size get_atlas_cell_coords, . - get_atlas_cell_coords
.endif

// Unsure: finds an entry of type 4 in a game list matching a size.
.ifndef FROM_C_find_effect_resource
	.section .text.find_effect_resource,"ax",@progbits
	.globl find_effect_resource
	.type find_effect_resource,@function
find_effect_resource:
	mov rcx, qword ptr [GAME_E090980]
	movzx eax, word ptr [GAME_E090988]
	test rcx, rcx
	setne dl
	cmp ax, 64
	setb sil
	and sil, dl
	cmp sil, 1
	jne .L151082
	movzx eax, ax
	mov edx, edi
	xor r8d, r8d
	imul rsi, rax, 48
	shl rdx, 4
	xor eax, eax
.L15103c:
	cmp rsi, r8
	je .L151089
	vucomiss xmm0, dword ptr [rcx + r8 + 4]
	mov r9, qword ptr [rcx + r8 + 8]
	setnp r10b
	sete r11b
	and r11b, r10b
	test r9, r9
	setne r10b
	and r10b, r11b
	cmp r10b, 1
	jne .L15107c
	movzx r10d, word ptr [rcx + r8 + 16]
	cmp edi, r10d
	jae .L15107c
	cmp word ptr [r9 + rdx + 8], 4
	je .L151085
.L15107c:
	add r8, 48
	jmp .L15103c
.L151082:
	xor eax, eax
	ret
.L151085:
	mov rax, qword ptr [r9 + rdx]
.L151089:
	ret
	.size find_effect_resource, . - find_effect_resource
.endif

// Maintains the started particle effects and starts new ones.
.ifndef FROM_C_update_spawned_particle_effects
	.section .text.update_spawned_particle_effects,"ax",@progbits
	.globl update_spawned_particle_effects
	.type update_spawned_particle_effects,@function
update_spawned_particle_effects:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 312
	lea rdi, [rbp - 160]
	vxorps xmm0, xmm0, xmm0
	vmovaps xmmword ptr [rdi], xmm0
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [rbp - 192], ymm0
	vmovups ymmword ptr [rbp - 240], ymm0
	vzeroupper
	call get_alive_player_target
	mov rsi, qword ptr [rip + tornado_effect_state]
	mov ecx, dword ptr [rsi + 832]
	test ecx, ecx
	je .L18c18a
	mov edx, dword ptr [rip + menu_frame_counter]
	sub edx, ecx
	cmp edx, 13
	jb .L18c18a
	and dword ptr [rsi + 832], 0
	mov dword ptr [rip + pending_ped_effect_action], 5
.L18c18a:
	mov qword ptr [rbp - 88], rax
	test rax, rax
	je .L18c1cf
	lea rbx, [rbp - 192]
	lea rdi, [rbp - 160]
	mov rsi, rbx
	call get_ped_vehicle
	mov rdi, rbx
	call get_entity_from_handle
	test rax, rax
	je .L18c1cf
	mov rdi, rax
	mov rbx, rax
	call is_entity_vehicle
	xor ecx, ecx
	test eax, eax
	cmovne rcx, rbx
	mov qword ptr [rbp - 72], rcx
	jmp .L18c1d7
.L18c1cf:
	mov qword ptr [rbp - 72], 0
.L18c1d7:
	mov r14d, dword ptr [rip + vehicle_secondary_color_value]
	lea rdx, [rbp - 144]
	movabs rbx, 627065227316
	xor esi, esi
	and dword ptr [rdx], 0
	cmp r14d, 12
	sete sil
	push 2
	pop rdi
	call get_theme_color
	cmp dword ptr [rip + integrity_block_frame], 0
	jne .L18c2c5
	test eax, eax
	lea edx, [r14 - 1]
	sete cl
	cmp edx, 11
	setae dl
	test dl, cl
	jne .L18c2c5
	mov ecx, dword ptr [rbx]
	test cl, cl
	js .L18c266
	cmp dword ptr [rbx + 1580], 0
	js .L18c266
	test r14d, r14d
	je .L18c2c5
	mov dword ptr [rip + vehicle_secondary_color_value], 0
	lea rdi, [rip + aNeedsLoaderUpd]
	inc dword ptr [rip + game_native_call_count]
	call translate_text
	mov rdi, rax
	call set_game_text_translated
	jmp .L18c2c5
.L18c266:
	cmp qword ptr [rbp - 72], 0
	je .L18c2c5
	mov rcx, qword ptr [rbp - 184]
	or rcx, qword ptr [rbp - 192]
	je .L18c2c5
	mov rcx, qword ptr [rbp - 72]
	cmp byte ptr [rcx + 48], 2
	jne .L18c2c5
	mov rcx, qword ptr [rbp - 72]
	mov edi, dword ptr [rcx + 156]
	mov ecx, edi
	and ecx, 4063232
	cmp ecx, 262144
	jne .L18c2c5
	test eax, eax
	je .L18c2b5
	mov esi, dword ptr [rbp - 144]
	call pack_argb_with_value
	mov r14, rax
	jmp .L18c2da
.L18c2b5:
	mov esi, r14d
	call get_packed_glow_color
	mov r14, rax
	test rax, rax
	jne .L18c2da
.L18c2c5:
	cmp dword ptr [rip + integrity_block_frame], 0
	jne .L18c2d7
	mov r14, qword ptr [rip + online_effect_callback]
	jmp .L18c2da
.L18c2d7:
	xor r14d, r14d
.L18c2da:
	mov eax, dword ptr [rbx]
	test al, al
	js .L18c2fc
	mov rax, qword ptr [rbx + 1572]
	cmp rax, r14
	je .L18c53a
	mov qword ptr [rbx + 1572], r14
	jmp .L18c53a
.L18c2fc:
	mov rax, qword ptr [rip + menu_effects_long_2f52e0]
	or rax, r14
	je .L18c53a
	mov eax, dword ptr [GAME_EB94B10]
	test eax, eax
	jg .L18c53a
	lea ecx, [rax - 1]
	lock
	cmpxchg dword ptr [GAME_EB94B10], ecx
	jne .L18c53a
	mov edi, GAME_EB94AE0
	call read_game_global_pointer
	mov edi, GAME_EB7DFA0
	mov qword ptr [rbp - 64], rax
	call read_game_global_pointer
	mov edi, GAME_EB7DFB8
	mov qword ptr [rbp - 128], rax
	call read_game_global_pointer
	mov qword ptr [rbp - 120], rax
	test r14, r14
	je .L18c376
	mov edi, r14d
	call get_entity_by_script_index
	test rax, rax
	je .L18c376
	push 50
	pop rsi
	mov rdi, rax
	call get_entity_extension
	jmp .L18c378
.L18c376:
	xor eax, eax
.L18c378:
	mov rdi, qword ptr [rbp - 64]
	mov qword ptr [rbp - 80], rax
	test rdi, rdi
	setne al
	cmp qword ptr [rbp - 128], 0
	setne cl
	and cl, al
	cmp qword ptr [rbp - 120], 0
	setne al
	and al, cl
	cmp al, 1
	jne .L18c3a8
	mov r8d, dword ptr [GAME_EB94AD8]
	jmp .L18c3ab
.L18c3a8:
	xor r8d, r8d
.L18c3ab:
	mov r9, qword ptr [rip + menu_effects_long_2f52e0]
	xor r13d, r13d
	mov qword ptr [rbp - 48], r8
	mov qword ptr [rbp - 56], r9
.L18c3bd:
	cmp r13, r8
	je .L18c52b
	mov r12, r13
	shl r12, 5
	mov r15d, dword ptr [rdi + r12]
	cmp r15d, r14d
	je .L18c3df
	cmp r15d, r9d
	jne .L18c523
.L18c3df:
	add r12, rdi
	cmp qword ptr [r12 + 16], 5
	ja .L18c523
	mov rbx, qword ptr [r12 + 24]
	mov rdi, rbx
	call is_valid_pointer
	mov r9, qword ptr [rbp - 56]
	mov r8, qword ptr [rbp - 48]
	mov rdi, qword ptr [rbp - 64]
	test eax, eax
	je .L18c523
	mov ecx, dword ptr [rbx + 24]
	movzx eax, cx
	cmp eax, 512
	setae dl
	cmp ecx, 65536
	setb sil
	or sil, dl
	jne .L18c523
	mov rdx, qword ptr [rbp - 128]
	shr ecx, 16
	movzx edx, word ptr [rdx + 2*rax]
	cmp ecx, edx
	jne .L18c523
	mov rdi, r9
	lea rsi, [rbp - 304]
	imul rbx, rax, 4256
	call unpack_color_to_floats
	mov rax, qword ptr [rbp - 120]
	mov r9, qword ptr [rbp - 56]
	lea rbx, [rax + rbx + 768]
	cmp r9, r14
	je .L18c49b
	cmp r15d, r9d
	jne .L18c49b
	mov rdi, rbx
	lea rsi, [rbp - 304]
	push 16
	pop rdx
	call memcmp
	mov r9, qword ptr [rbp - 56]
	test eax, eax
	jne .L18c49b
	xor edi, edi
	mov rsi, rbx
	call unpack_color_to_floats
	mov r9, qword ptr [rbp - 56]
.L18c49b:
	mov rdi, qword ptr [rbp - 64]
	mov r8, qword ptr [rbp - 48]
	mov qword ptr [rbp - 200], rbx
	cmp r15d, r14d
	jne .L18c523
	mov rbx, qword ptr [rbp - 80]
	mov r15, qword ptr [r12 + 8]
	mov rdi, rbx
	call is_valid_pointer
	test eax, eax
	je .L18c4cd
	mov rbx, qword ptr [rbx + 152]
	jmp .L18c4cf
.L18c4cd:
	xor ebx, ebx
.L18c4cf:
	mov rdi, rbx
	call is_valid_pointer
	mov rdi, qword ptr [rbp - 64]
	mov r8, qword ptr [rbp - 48]
	mov r9, qword ptr [rbp - 56]
	test eax, eax
	je .L18c523
	xor eax, eax
.L18c4e9:
	cmp rax, 22
	je .L18c523
	mov rcx, qword ptr [rbp - 80]
	mov ecx, dword ptr [rcx + 148]
	cmp rax, rcx
	jae .L18c523
	cmp qword ptr [rbx + 8*rax], r15
	lea rax, [rax + 1]
	jne .L18c4e9
	mov rsi, qword ptr [rbp - 200]
	mov rdi, r14
	call unpack_color_to_floats
	mov r9, qword ptr [rbp - 56]
	mov r8, qword ptr [rbp - 48]
	mov rdi, qword ptr [rbp - 64]
.L18c523:
	inc r13
	jmp .L18c3bd
.L18c52b:
	lock
	inc dword ptr [GAME_EB94B10]
	mov qword ptr [rip + menu_effects_long_2f52e0], r14
.L18c53a:
	call update_burnout_tuning
	mov eax, GAME_CODE_2CD14D0
	call rax
	mov r14, rax
	mov ebx, 248
	lea r12, [rip + aFxPendHDRemove]
	xor r15d, r15d
.L18c558:
	cmp r15, 32
	je .L18c5f9
	mov rax, qword ptr [rip + tornado_effect_state]
	mov r13d, dword ptr [rax + rbx]
	test r13d, r13d
	jle .L18c5ed
	test r14, r14
	je .L18c5aa
	cmp qword ptr [rax + rbx - 8], r14
	jne .L18c5aa
	mov edi, r13d
	call set_particle_flag
	mov rax, qword ptr [rip + tornado_effect_state]
	mov edi, r13d
	and dword ptr [rax + rbx], 0
	call does_particle_exist
	mov edx, eax
	mov rdi, r12
	mov esi, r13d
	xor eax, eax
	call write_log_line
	jmp .L18c5ed
.L18c5aa:
	mov ecx, dword ptr [rip + menu_frame_counter]
	xor edx, edx
	lea eax, [rcx + r15]
	push 30
	pop rsi
	div esi
	imul eax, eax, 30
	sub eax, ecx
	cmp eax, r15d
	jne .L18c5ed
	mov edi, r13d
	call does_particle_exist
	test eax, eax
	jne .L18c5ed
	mov rax, qword ptr [rip + tornado_effect_state]
	lea rdi, [rip + aFxPendHDGoneOw]
	mov esi, r13d
	and dword ptr [rax + rbx], 0
	xor eax, eax
	call write_log_line
.L18c5ed:
	inc r15
	add rbx, 16
	jmp .L18c558
.L18c5f9:
	mov esi, dword ptr [rip + effect_color_choice]
	push 7
	pop rdi
	call resolve_effect_color_index
	mov esi, dword ptr [rip + particle_color_choice]
	mov r15d, eax
	push 8
	pop rdi
	call resolve_effect_color_index
	mov rcx, r15
	mov r14d, eax
	shl rcx, 56
	mov qword ptr [rbp - 48], rcx
	vcvtsi2ss xmm0, xmm15, dword ptr [rip + particle_effect_scale_tenths]
	mov rbx, qword ptr [rbp - 88]
	test rbx, rbx
	je .L18c653
	cmp dword ptr [rip + is_particle_switch_three_on], 0
	je .L18c653
	mov esi, dword ptr [rip + is_particle_switch_three_on]
	shl rsi, 40
	xor rsi, rbx
	xor rsi, qword ptr [rbp - 48]
	jmp .L18c655
.L18c653:
	xor esi, esi
.L18c655:
	vmulss xmm0, xmm0, dword ptr [rip + int_240764]
	xor edi, edi
	vmovss dword ptr [rbp - 64], xmm0
	mov edx, dword ptr [rip + particle_effect_scale_tenths]
	call load_effect_assets
	test eax, eax
	je .L18c6b2
	movsxd rax, dword ptr [rip + is_particle_switch_three_on]
	lea rcx, [rip + data_27d3d0]
	mov dword ptr [rsp], r15d
	mov esi, dword ptr [rcx + 4*rax - 4]
	push 1
	pop rdi
	vmovss xmm0, dword ptr [rbp - 64]
	lea rcx, [rbp - 160]
	mov edx, 3082165970
	xor r8d, r8d
	xor r9d, r9d
	call start_particle_effect
	mov rcx, qword ptr [rip + tornado_effect_state]
	mov dword ptr [rcx + 16], eax
.L18c6b2:
	mov qword ptr [rbp - 80], r14
	test rbx, rbx
	je .L18c6d1
	mov rax, qword ptr [rbp - 48]
	xor esi, esi
	xor rax, rbx
	cmp dword ptr [rip + is_particle_switch_two_on], 0
	cmovne rsi, rax
	jmp .L18c6d3
.L18c6d1:
	xor esi, esi
.L18c6d3:
	mov edx, dword ptr [rip + particle_effect_scale_tenths]
	push 1
	pop rdi
	call load_effect_assets
	test eax, eax
	je .L18c737
	xor r12d, r12d
	lea r14, [rip + data_27a0f0]
	push 1
	pop r13
	lea rbx, [rbp - 160]
.L18c6fa:
	cmp r12, 12
	je .L18c737
	vmovss xmm0, dword ptr [rbp - 64]
	mov r8d, dword ptr [r12 + r14]
	mov edi, r13d
	mov esi, 1690834266
	mov edx, 3082165970
	mov rcx, rbx
	xor r9d, r9d
	mov dword ptr [rsp], r15d
	call start_particle_effect
	mov rcx, qword ptr [rip + tornado_effect_state]
	mov dword ptr [rcx + r12 + 56], eax
	add r12, 4
	jmp .L18c6fa
.L18c737:
	mov qword ptr [rbp - 56], r15
	cmp dword ptr [rip + is_particle_switch_two_on], 0
	push 1
	pop rbx
	jne .L18c74d
	mov ebx, dword ptr [rip + int_2f4b78]
.L18c74d:
	mov rdx, qword ptr [rbp - 72]
	mov rax, rbx
	mov rcx, qword ptr [rip + tornado_effect_state]
	xor esi, esi
	shl rax, 40
	xor rax, rdx
	xor rax, qword ptr [rbp - 48]
	test ebx, ebx
	cmovne rsi, rax
	xor eax, eax
	test rdx, rdx
	setne al
	cmove rsi, rdx
	mov dword ptr [rcx + 792], eax
	mov edx, dword ptr [rip + particle_effect_scale_tenths]
	push 2
	pop rdi
	call load_effect_assets
	test eax, eax
	je .L18c7f3
	movsxd rax, ebx
	lea rcx, [rip + data_27d3d0]
	xor r13d, r13d
	lea r15, [rip + menu_effects_data_241e90]
	mov r14d, dword ptr [rcx + 4*rax - 4]
	push 1
	pop rbx
	lea r12, [rbp - 192]
.L18c7b5:
	cmp r13, 16
	je .L18c7f3
	vmovss xmm0, dword ptr [rbp - 64]
	mov rax, qword ptr [rbp - 56]
	mov r8d, dword ptr [r13 + r15]
	mov edi, ebx
	mov esi, r14d
	mov edx, 3082165970
	mov rcx, r12
	xor r9d, r9d
	mov dword ptr [rsp], eax
	call start_particle_effect
	mov rcx, qword ptr [rip + tornado_effect_state]
	mov dword ptr [rcx + r13 + 96], eax
	add r13, 4
	jmp .L18c7b5
.L18c7f3:
	vxorps xmm0, xmm0, xmm0
	vmovaps xmmword ptr [rbp - 144], xmm0
	cmp dword ptr [rip + is_particle_switch_five_on], 0
	jne .L18c813
	mov eax, dword ptr [rip + effect_target_mode]
	cmp eax, 1
	jne .L18c818
.L18c813:
	call record_effect_frame
.L18c818:
	cmp qword ptr [rbp - 88], 0
	mov r15, qword ptr [rbp - 56]
	je .L18c88f
	cmp dword ptr [rip + is_particle_switch_five_on], 0
	mov rbx, qword ptr [rbp - 72]
	je .L18c893
	lea rdi, [rbp - 144]
	xor esi, esi
	xor r14d, r14d
	call load_stored_entity_handle
	mov rdi, rax
	call validate_effect_target
	test rax, rax
	je .L18c896
	mov r14d, dword ptr [rip + is_particle_switch_five_on]
	shl r14, 40
	xor r14, rax
	xor r14, qword ptr [rbp - 48]
	je .L18c893
	mov rax, qword ptr [rip + tornado_effect_state]
	mov rcx, qword ptr [rax + 120]
	test rcx, rcx
	je .L18c896
	cmp r14, rcx
	je .L18c896
	mov eax, dword ptr [rip + menu_frame_counter]
	xor edx, edx
	add eax, 3
	push 30
	pop rsi
	div esi
	test edx, edx
	cmovne r14, rcx
	jmp .L18c896
.L18c88f:
	mov rbx, qword ptr [rbp - 72]
.L18c893:
	xor r14d, r14d
.L18c896:
	mov edx, dword ptr [rip + particle_effect_scale_tenths]
	push 3
	pop rdi
	mov rsi, r14
	call load_effect_assets
	test eax, eax
	je .L18c8ed
	movsxd rax, dword ptr [rip + is_particle_switch_five_on]
	lea rcx, [rip + data_27d3d0]
	mov dword ptr [rsp], r15d
	mov esi, dword ptr [rcx + 4*rax - 4]
	push 1
	pop rdi
	vmovss xmm0, dword ptr [rbp - 64]
	lea rcx, [rbp - 144]
	mov edx, 3082165970
	xor r8d, r8d
	xor r9d, r9d
	call start_particle_effect
	mov rcx, qword ptr [rip + tornado_effect_state]
	mov dword ptr [rcx + 136], eax
.L18c8ed:
	test rbx, rbx
	je .L18c90e
	cmp dword ptr [rip + is_particle_switch_four_on], 0
	je .L18c90e
	mov esi, dword ptr [rip + is_particle_switch_four_on]
	shl rsi, 40
	xor rsi, rbx
	xor rsi, qword ptr [rbp - 48]
	jmp .L18c910
.L18c90e:
	xor esi, esi
.L18c910:
	mov edx, dword ptr [rip + particle_effect_scale_tenths]
	push 4
	pop rdi
	call load_effect_assets
	test eax, eax
	je .L18c964
	movsxd rax, dword ptr [rip + is_particle_switch_four_on]
	lea rcx, [rip + data_27d3d0]
	mov dword ptr [rsp], r15d
	mov esi, dword ptr [rcx + 4*rax - 4]
	push 1
	pop rdi
	vmovss xmm0, dword ptr [rbp - 64]
	lea rcx, [rbp - 192]
	mov edx, 3082165970
	xor r8d, r8d
	xor r9d, r9d
	call start_particle_effect
	mov rcx, qword ptr [rip + tornado_effect_state]
	mov dword ptr [rcx + 176], eax
.L18c964:
	xor r14d, r14d
	test rbx, rbx
	je .L18c98c
	cmp dword ptr [rip + particle_effect_mode], 0
	push 2
	pop rdx
	jle .L18c98f
	mov eax, dword ptr [rip + particle_effect_mode]
	cmp eax, 4
	jg .L18c98f
	mov r14d, dword ptr [rip + particle_effect_mode]
	jmp .L18c98f
.L18c98c:
	push 2
	pop rdx
.L18c98f:
	cmp dword ptr [rip + is_menu_open], 0
	je .L18c99d
	xor r12d, r12d
	jmp .L18c9ab
.L18c99d:
	mov eax, 265
	bextr r12d, dword ptr [rip + pressed_pad_buttons], eax
.L18c9ab:
	mov al, 1
	cmp r14d, 2
	je .L18c9c4
	cmp r14d, 4
	je .L18c9c4
	mov eax, r12d
	cmp r14d, 3
	je .L18c9c4
	xor eax, eax
.L18c9c4:
	mov ecx, dword ptr [rip + particle_effect_count]
	cmp ecx, 2
	jl .L18c9e5
	mov ecx, dword ptr [rip + particle_effect_count]
	cmp ecx, 10
	jle .L18c9df
	push 10
	pop rdx
	jmp .L18c9e5
.L18c9df:
	mov edx, dword ptr [rip + particle_effect_count]
.L18c9e5:
	vcvtsi2ss xmm0, xmm15, edx
	vmulss xmm0, xmm0, dword ptr [rip + int_240764]
	mov rcx, qword ptr [rbp - 80]
	mov rsi, r14
	shl rsi, 40
	shl rcx, 56
	xor rcx, rbx
	xor rcx, rsi
	xor esi, esi
	test al, al
	cmovne rsi, rcx
	vmovss dword ptr [rbp - 48], xmm0
	push 5
	pop rdi
	mov r13d, edx
	call load_effect_assets
	test eax, eax
	je .L18caaa
	mov r15, qword ptr [rip + tornado_effect_state]
	movsxd rax, r14d
	lea rdx, [rip + menu_effects_data_242540]
	mov ebx, dword ptr [rdx + 4*rax - 4]
	lea rcx, [r15 + 216]
	push 1
	pop rdi
	vmovss xmm0, dword ptr [rbp - 48]
	lea rdx, [rbp - 192]
	mov esi, ebx
	call start_effect_on_body_bones
	mov edx, dword ptr [r15 + 216]
	mov ecx, dword ptr [r15 + 220]
	mov r8d, dword ptr [r15 + 224]
	mov r9d, dword ptr [r15 + 228]
	mov r15, qword ptr [rbp - 56]
	mov eax, dword ptr [rip + particle_color_choice]
	mov rsi, qword ptr [rip + tornado_effect_state]
	lea rdi, [rip + aFx5StartFxXHDD]
	mov rsi, qword ptr [rsi + 208]
	mov dword ptr [rsp + 8], eax
	xor eax, eax
	mov dword ptr [rsp], r13d
	mov qword ptr [rsp + 16], rsi
	mov rsi, rbx
	call write_log_line
.L18caaa:
	cmp r14d, 1
	movzx r12d, r12b
	mov dword ptr [rbp - 56], r13d
	setne al
	cmp dword ptr [rip + menu_effects_int_2f52d4], 0
	mov edx, r12d
	sete cl
	or dl, al
	or dl, cl
	test dl, 1
	je .L18caf1
	vmovd xmm0, dword ptr [rbp - 48]
	mov r13, r15
	cmp r14d, 1
	je .L18cb74
	and dword ptr [rip + particle_retry_count], 0
	mov r15, qword ptr [rbp - 80]
	jmp .L18cbcb
.L18caf1:
	vmovaps xmm0, xmmword ptr [rbp - 192]
	lea rsi, [rbp - 304]
	vmovaps xmmword ptr [rsi], xmm0
	and qword ptr [rsi + 16], 0
	push 3
	pop rdx
	lea rbx, [rbp - 240]
	mov edi, NATIVE_GET_ENTITY_SPEED_VECTOR
	mov rcx, rbx
	call call_native_guarded
	vmovss xmm1, dword ptr [rbx + 4]
	vmovss xmm0, dword ptr [rbx]
	mov r13, r15
	vmulss xmm1, xmm1, xmm1
	vfmadd231ss xmm1, xmm0, xmm0
	vucomiss xmm1, dword ptr [rip + menu_effects_int_24031c]
	jbe .L18cb6f
	mov dword ptr [rip + particle_retry_count], 3
	lea rdi, [rip + aFx5PopsColDSca]
	mov eax, dword ptr [rip + menu_frame_counter]
	add eax, -99
	mov dword ptr [rip + particle_last_started_at], eax
	xor eax, eax
	mov esi, dword ptr [rip + particle_color_choice]
	mov edx, dword ptr [rbp - 56]
	call write_log_line
.L18cb6f:
	vmovd xmm0, dword ptr [rbp - 48]
.L18cb74:
	mov eax, dword ptr [rip + particle_retry_count]
	mov r15, qword ptr [rbp - 80]
	test eax, eax
	je .L18cbcb
	mov ecx, dword ptr [rip + menu_frame_counter]
	sub ecx, dword ptr [rip + particle_last_started_at]
	xor edx, edx
	cmp dword ptr [rip + is_frame_rate_high], 0
	setne dl
	lea edx, [rdx + 2*rdx + 3]
	cmp ecx, edx
	jb .L18cbcb
	dec eax
	lea rdx, [rbp - 192]
	xor edi, edi
	mov esi, 787941204
	xor ecx, ecx
	mov dword ptr [rip + particle_retry_count], eax
	mov eax, dword ptr [rip + menu_frame_counter]
	mov dword ptr [rip + particle_last_started_at], eax
	call start_effect_on_body_bones
.L18cbcb:
	cmp r13d, 6
	mov dword ptr [rip + menu_effects_int_2f52d4], r12d
	setge al
	cmp r15d, 6
	setge cl
	or cl, al
	cmp cl, 1
	jne .L18cc0b
	mov eax, dword ptr [rip + menu_frame_counter]
	xor ecx, ecx
	cmp dword ptr [rip + is_frame_rate_high], 0
	setne cl
	xor edx, edx
	xor ebx, ebx
	lea ecx, [rcx + 2*rcx + 3]
	div ecx
	test edx, edx
	je .L18ced2
.L18cc0b:
	mov rdi, qword ptr [rip + tornado_effect_state]
	cmp dword ptr [rdi + 800], 0
	je .L18cc27
	call update_effect_asset_states
	mov rdi, qword ptr [rip + tornado_effect_state]
.L18cc27:
	cmp dword ptr [rip + int_2f4b88], 0
	mov rbx, qword ptr [rbp - 88]
	je .L18cce6
	mov eax, dword ptr [rip + menu_frame_counter]
	sub eax, dword ptr [rdi + 824]
	mov ecx, dword ptr [rip + menu_effects_int_2cb600]
	xor edx, edx
	cmp dword ptr [rip + is_frame_rate_high], 0
	setne dl
	lea edx, [rdx + 2*rdx + 3]
	imul edx, ecx
	cmp eax, edx
	jb .L18cce6
	mov eax, dword ptr [rip + menu_frame_counter]
	mov dword ptr [rdi + 824], eax
	lea rdi, [rbp - 304]
	call get_effect_target_entity
	mov r14, rax
	test rax, rax
	je .L18cf45
	movsxd rax, dword ptr [rip + particle_effect_choice]
	lea rcx, [rip + data_27d380]
	xor edi, edi
	xor r9d, r9d
	mov esi, dword ptr [rcx + 8*rax]
	movsxd rax, dword ptr [rip + particle_effect_choice]
	mov edx, dword ptr [rcx + 8*rax + 4]
	movsxd rax, dword ptr [rip + int_2f4c74]
	vmovd xmm0, dword ptr [rbp - 64]
	lea rcx, [rip + data_27a0f0]
	and dword ptr [rsp], 0
	mov r8d, dword ptr [rcx + 4*rax]
	lea rcx, [rbp - 304]
	call start_particle_effect
.L18ccd1:
	mov rdi, qword ptr [rip + tornado_effect_state]
	xor eax, eax
	test r14, r14
	sete al
	mov dword ptr [rdi + 804], eax
.L18cce6:
	cmp dword ptr [rdi + 768], 0
	je .L18cd13
	add rdi, 752
	call get_entity_from_handle
	cmp rax, rbx
	je .L18cd13
	mov edi, 752
	add rdi, qword ptr [rip + tornado_effect_state]
	xor esi, esi
	call set_entity_hidden_for_effect
.L18cd13:
	test rbx, rbx
	je .L18cd4a
	mov eax, dword ptr [rip + is_particle_switch_three_on]
	push 1
	pop rsi
	cmp eax, 1
	je .L18cd3e
	mov eax, dword ptr [rip + is_particle_switch_three_on]
	cmp eax, 7
	je .L18cd3e
	xor esi, esi
	cmp dword ptr [rip + is_particle_switch_two_on], 0
	setne sil
.L18cd3e:
	lea rdi, [rbp - 160]
	call set_entity_hidden_for_effect
.L18cd4a:
	mov eax, dword ptr [rip + int_2f4b60]
	test eax, eax
	push 31
	pop rdx
	cmove edx, eax
	mov rax, qword ptr [rip + tornado_effect_state]
	lea rdi, [rip + menu_effects_pointer_2253c0]
	xor r8d, r8d
	mov esi, dword ptr [rax + 816]
	xor esi, edx
	push 1
	pop rcx
.L18cd74:
	cmp r8, 5
	je .L18cdec
	mov r10d, dword ptr [rax + 812]
	shlx r9d, ecx, r8d
	bt r10d, r8d
	jae .L18cda1
	mov r11, qword ptr [rdi]
	cmp dword ptr [r11], 0
	jne .L18cda1
	andn r10d, r9d, r10d
	mov dword ptr [rax + 812], r10d
.L18cda1:
	test r9d, esi
	je .L18cde3
	test r9d, edx
	je .L18cdc4
	mov r10, qword ptr [rdi]
	cmp dword ptr [r10], 0
	jne .L18cde3
	mov dword ptr [r10], 1
	or r9d, dword ptr [rax + 812]
	jmp .L18cddc
.L18cdc4:
	test r10d, r9d
	je .L18cde3
	mov r10, qword ptr [rdi]
	mov dword ptr [r10], 0
	andn r9d, r9d, dword ptr [rax + 812]
.L18cddc:
	mov dword ptr [rax + 812], r9d
.L18cde3:
	inc r8
	add rdi, 8
	jmp .L18cd74
.L18cdec:
	mov dword ptr [rax + 816], edx
	mov edx, dword ptr [rax + 776]
	test edx, edx
	je .L18ce24
	cmp dword ptr [rip + selected_chaos_effect], 0
	je .L18ce26
	mov esi, dword ptr [rip + selected_chaos_effect]
	cmp esi, 2253777601
	je .L18ce26
	and dword ptr [rax + 776], 0
	xor edx, edx
	mov dword ptr [rip + is_weapon_particle_effect_on], edx
	jmp .L18ce26
.L18ce24:
	xor edx, edx
.L18ce26:
	xor esi, esi
	cmp dword ptr [rip + is_weapon_particle_effect_on], 0
	setne sil
	cmp edx, esi
	je .L18ce57
	xor edx, edx
	cmp dword ptr [rip + is_weapon_particle_effect_on], 0
	mov esi, 2253777601
	setne dl
	cmovne ecx, esi
	mov dword ptr [rax + 776], edx
	mov dword ptr [rip + selected_chaos_effect], ecx
.L18ce57:
	xor ecx, ecx
	cmp dword ptr [rip + is_particle_option_attached], 0
	setne cl
	cmp dword ptr [rax + 780], ecx
	je .L18cfa7
	mov ecx, dword ptr [rip + outfit_apply_stage]
	test rbx, rbx
	je .L18cfa7
	test ecx, ecx
	jne .L18cfa7
	mov rdi, qword ptr [rbx + 32]
	xor ecx, ecx
	cmp dword ptr [rip + is_particle_option_attached], 0
	setne cl
	mov dword ptr [rax + 780], ecx
	mov eax, 1155669136
	mov dword ptr [rip + is_weapon_particle_effect_on], ecx
	je .L18cf9a
.L18cead:
	mov dword ptr [rip + chosen_variant_value], eax
	call get_protagonist_index
	test eax, eax
	mov eax, 2799983302
	mov ecx, 2496340194
	cmove ecx, eax
	mov dword ptr [rip + outfit_apply_stage], ecx
	jmp .L18cfa7
.L18ced2:
	mov r14d, 740
	xor r12d, r12d
.L18cedb:
	cmp r12, 32
	je .L18cc0b
	mov eax, r12d
	mov esi, r15d
	shr eax, 2
	cmp eax, 5
	je .L18cf09
	cmp r12, 24
	jb .L18cf06
	mov ecx, dword ptr [rip + effect_color_choice]
	xor esi, esi
	cmp ecx, 6
	jl .L18cf09
.L18cf06:
	mov esi, r13d
.L18cf09:
	mov eax, eax
	mov rcx, qword ptr [rip + tornado_effect_state]
	mov edx, r12d
	imul rax, rax, 40
	and edx, 3
	add rax, rcx
	add rcx, r14
	cmp r12, 24
	lea rax, [rax + 4*rdx + 16]
	cmovae rax, rcx
	cmp esi, 6
	mov edi, dword ptr [rax]
	cmovl esi, ebx
	call set_looped_effect_color
	inc r12
	add r14, 4
	jmp .L18cedb
.L18cf45:
	test rbx, rbx
	je .L18ccd1
	cmp dword ptr [rip + effect_target_mode], 0
	je .L18ccd1
	mov rax, qword ptr [rip + tornado_effect_state]
	cmp dword ptr [rax + 804], 0
	jne .L18ccd1
	mov eax, dword ptr [rip + effect_target_mode]
	xor ecx, ecx
	cmp eax, 2
	lea rax, [rip + pointer_2253a0]
	sete cl
	mov rdi, qword ptr [rax + 8*rcx]
	call translate_text
	mov rdi, rax
	call set_game_text_translated
	jmp .L18ccd1
.L18cf9a:
	cmp dword ptr [rip + integrity_block_frame], 0
	je .L18d03e
.L18cfa7:
	cmp dword ptr [rip + is_frame_rate_high], 0
	lea rdx, [rbp - 108]
	setne al
	xor esi, esi
	shrx r14d, dword ptr [rip + menu_frame_counter], eax
	and dword ptr [rdx], 0
	mov eax, dword ptr [rip + particle_color_mode]
	cmp eax, 8
	sete sil
	push 9
	pop rdi
	call get_theme_color
	test eax, eax
	push 8
	pop rdx
	jne .L18cfe5
	mov edx, dword ptr [rip + particle_color_mode]
.L18cfe5:
	test rbx, rbx
	setne al
	test edx, edx
	setne cl
	and cl, al
	cmp cl, 1
	jne .L18d0fa
	cmp edx, 6
	jne .L18d00c
	mov eax, r14d
	and eax, 8
	je .L18d0fa
.L18d00c:
	cmp edx, 6
	je .L18d022
	cmp edx, 7
	jne .L18d026
	xor edx, edx
	bt r14d, 3
	adc edx, 1
	jmp .L18d055
.L18d022:
	xor edx, edx
	jmp .L18d055
.L18d026:
	cmp edx, 8
	je .L18d045
	cmp edx, 5
	jne .L18d053
	lea rsi, [rbp - 104]
	mov edi, r14d
	call convert_hue_to_rgb_18f0fa
	jmp .L18d07c
.L18d03e:
	xor eax, eax
	jmp .L18cead
.L18d045:
	mov edi, dword ptr [rbp - 108]
	lea rsi, [rbp - 104]
	call unpack_rgb_color
	jmp .L18d07c
.L18d053:
	dec edx
.L18d055:
	mov eax, edx
	lea rcx, [rip + data_27da0b]
	lea rax, [rax + 2*rax]
	movzx edx, word ptr [rcx + rax]
	movzx eax, byte ptr [rcx + rax + 2]
	vmovd xmm0, edx
	vpmovzxbd xmm0, xmm0
	vmovq qword ptr [rbp - 104], xmm0
	mov dword ptr [rbp - 96], eax
.L18d07c:
	vmovss xmm2, dword ptr [rip + int_240138]
	mov rdi, qword ptr [rbp - 88]
	lea rbx, [rbp - 320]
	vpxor xmm0, xmm0, xmm0
	vxorps xmm1, xmm1, xmm1
	mov rsi, rbx
	call transform_bound_vertex
	vmovss xmm0, dword ptr [rbx + 8]
	vmovsd xmm1, qword ptr [rbx]
	lea rsi, [rbp - 304]
	mov eax, dword ptr [rbp - 96]
	vmovsd qword ptr [rsi], xmm1
	vmovss dword ptr [rsi + 8], xmm0
	vpmovzxdq xmm0, qword ptr [rbp - 104]
	and dword ptr [rsi + 12], 0
	vmovdqa xmmword ptr [rsi + 16], xmm0
	mov qword ptr [rsi + 32], rax
	vcvtsi2ss xmm0, xmm15, dword ptr [rip + menu_effects_int_2cb604]
	vmovd eax, xmm0
	mov qword ptr [rsi + 40], rax
	mov qword ptr [rsi + 48], 1082130432
	push 7
	pop rdx
	lea rcx, [rbp - 240]
	mov edi, NATIVE_DRAW_LIGHT_WITH_RANGE
	call call_native_guarded
.L18d0fa:
	cmp dword ptr [rip + is_particle_switch_one_on], 0
	je .L18d118
	movsxd rax, dword ptr [rip + is_particle_switch_one_on]
	lea rcx, [rip + menu_effects_data_2446d8]
	mov r14d, dword ptr [rcx + 4*rax - 4]
	jmp .L18d11b
.L18d118:
	xor r14d, r14d
.L18d11b:
	mov rcx, qword ptr [rip + tornado_effect_state]
	mov eax, dword ptr [rcx + 808]
	cmp r14d, eax
	jne .L18d178
	mov edx, dword ptr [rip + applied_effect_scale_tenths]
	cmp edx, dword ptr [rcx + 796]
	jne .L18d178
	test r14d, r14d
	je .L18d1f1
	mov eax, dword ptr [rip + menu_frame_counter]
	xor edx, edx
	push 30
	pop rcx
	div ecx
	test edx, edx
	jne .L18d1f1
	lea rbx, [rbp - 240]
	mov edi, NATIVE_IS_GAMEPLAY_CAM_SHAKING
	xor esi, esi
	xor edx, edx
	mov rcx, rbx
	call call_native_guarded
	test byte ptr [rbx], 1
	je .L18d1b8
	jmp .L18d1f1
.L18d178:
	test eax, eax
	je .L18d19e
	lea rsi, [rbp - 304]
	mov qword ptr [rsi], 1
	push 1
	pop rdx
	lea rcx, [rbp - 240]
	mov edi, NATIVE_STOP_GAMEPLAY_CAM_SHAKING
	call call_native_guarded
.L18d19e:
	test r14d, r14d
	je .L18d1f1
	lea rcx, [rbp - 240]
	mov edi, NATIVE_IS_GAMEPLAY_CAM_SHAKING
	xor esi, esi
	xor edx, edx
	call call_native_guarded
.L18d1b8:
	mov eax, r14d
	lea rsi, [rbp - 304]
	mov qword ptr [rsi], rax
	vcvtsi2ss xmm0, xmm15, dword ptr [rip + applied_effect_scale_tenths]
	vmulss xmm0, xmm0, dword ptr [rip + int_240764]
	vmovd eax, xmm0
	mov qword ptr [rsi + 8], rax
	push 2
	pop rdx
	lea rcx, [rbp - 240]
	mov edi, NATIVE_SHAKE_GAMEPLAY_CAM
	call call_native_guarded
.L18d1f1:
	mov rax, qword ptr [rip + tornado_effect_state]
	mov dword ptr [rax + 808], r14d
	mov ecx, dword ptr [rip + applied_effect_scale_tenths]
	mov dword ptr [rax + 796], ecx
	add rsp, 312
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size update_spawned_particle_effects, . - update_spawned_particle_effects
.endif

// Fetches the target handle and resolves it to the player, held item or vehicle by the chosen mode.
.ifndef FROM_C_get_effect_target_entity
	.section .text.get_effect_target_entity,"ax",@progbits
	.globl get_effect_target_entity
	.type get_effect_target_entity,@function
get_effect_target_entity:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 16
	lea r14, [rbp - 32]
	mov rbx, rdi
	mov rdi, r14
	call get_alive_player_target
	vmovaps xmm0, xmmword ptr [r14]
	vmovups xmmword ptr [rbx], xmm0
	test rax, rax
	je .L18ece5
	cmp dword ptr [rip + effect_target_mode], 0
	je .L18ed05
	mov eax, dword ptr [rip + effect_target_mode]
	cmp eax, 1
	jne .L18ece9
	mov rdi, rbx
	xor esi, esi
	call load_stored_entity_handle
	jmp .L18ecfd
.L18ece5:
	xor eax, eax
	jmp .L18ed05
.L18ece9:
	lea rdi, [rbp - 32]
	mov rsi, rbx
	call get_ped_vehicle
	mov rdi, rbx
	call get_entity_from_handle
.L18ecfd:
	mov rdi, rax
	call validate_effect_target
.L18ed05:
	add rsp, 16
	pop rbx
	pop r14
	pop rbp
	ret
	.size get_effect_target_entity, . - get_effect_target_entity
.endif

// Starts a particle effect (looped or one-shot) on a target with offset, bone and scale, and colors it.
.ifndef FROM_C_start_particle_effect
	.section .text.start_particle_effect,"ax",@progbits
	.globl start_particle_effect
	.type start_particle_effect,@function
start_particle_effect:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 152
	mov eax, esi
	vmovss dword ptr [rbp - 48], xmm0
	mov r13, r9
	mov ebx, r8d
	mov r14, rcx
	mov r12d, edx
	mov dword ptr [rbp - 44], edi
	mov qword ptr [rbp - 192], rax
	vmovups xmm0, xmmword ptr [rcx]
	vmovups xmmword ptr [rbp - 184], xmm0
	or qword ptr [rbp - 168], -1
	push 32
	pop rax
.L18ed56:
	and qword ptr [rbp + rax - 192], 0
	add rax, 8
	cmp rax, 112
	jne .L18ed56
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [rbp - 80], ymm0
	vzeroupper
	call is_model_loaded
	xor r15d, r15d
	test eax, eax
	je .L18ee41
	test ebx, ebx
	je .L18ed9c
	mov rdi, r14
	mov esi, ebx
	call get_entity_bone_index
	cdqe
	mov qword ptr [rbp - 168], rax
.L18ed9c:
	test r13, r13
	lea rax, [rip + data_27d640]
	mov edi, r12d
	cmovne rax, r13
	vmovss xmm0, dword ptr [rax + 8]
	vmovsd xmm1, qword ptr [rax]
	vmovsd qword ptr [rbp - 160], xmm1
	vmovss dword ptr [rbp - 152], xmm0
	and dword ptr [rbp - 148], 0
	vmovsd xmm1, qword ptr [rax + 12]
	vmovss xmm0, dword ptr [rax + 20]
	vmovsd qword ptr [rbp - 144], xmm1
	vmovd xmm1, dword ptr [rbp - 48]
	vmovss dword ptr [rbp - 136], xmm0
	and dword ptr [rbp - 132], 0
	vmovd eax, xmm1
	mov qword ptr [rbp - 128], rax
	call request_particle_asset
	test eax, eax
	je .L18ee41
	lea rcx, [rbp - 80]
	mov ebx, dword ptr [rbp - 44]
	mov eax, NATIVE_START_PARTICLE_FX_NON_LOOPED_ON_ENTITY_BONE
	mov edi, NATIVE_START_PTFX_LOOPED_ON_ENTITY_BONE
	lea rsi, [rbp - 192]
	and qword ptr [rcx], 0
	test ebx, ebx
	cmove rdi, rax
	push 14
	pop rdx
	call call_native_guarded
	test ebx, ebx
	je .L18ee41
	mov edi, dword ptr [rbp - 80]
	mov esi, dword ptr [rbp + 16]
	call set_looped_effect_color
	mov r15d, dword ptr [rbp - 80]
.L18ee41:
	mov eax, r15d
	add rsp, 152
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size start_particle_effect, . - start_particle_effect
.endif

// Checks that at least the requested number of the 32 effect slots are free.
.ifndef FROM_C_has_free_effect_slots
	.section .text.has_free_effect_slots,"ax",@progbits
	.globl has_free_effect_slots
	.type has_free_effect_slots,@function
has_free_effect_slots:
	mov eax, 248
	add rax, qword ptr [rip + tornado_effect_state]
	xor ecx, ecx
.L18ee64:
	cmp rcx, 31
	ja .L18ee81
	test edi, edi
	jle .L18ee81
	xor edx, edx
	cmp dword ptr [rax], 0
	setle dl
	inc rcx
	add rax, 16
	sub edi, edx
	jmp .L18ee64
.L18ee81:
	xor eax, eax
	test edi, edi
	setle al
	ret
	.size has_free_effect_slots, . - has_free_effect_slots
.endif

// Polls eight effect asset handles and stores whether any is still not ready.
.ifndef FROM_C_update_effect_asset_states
	.section .text.update_effect_asset_states,"ax",@progbits
	.globl update_effect_asset_states
	.type update_effect_asset_states,@function
update_effect_asset_states:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	xor r14d, r14d
	mov r15d, 836
	push 8
	pop rbx
.L18ee9f:
	mov rdi, qword ptr [rip + tornado_effect_state]
	cmp r15, 868
	je .L18eecd
	mov rsi, qword ptr [rdi + 2*r15 - 800]
	add rdi, r15
	mov edx, ebx
	call remove_tornado_effect
	xor eax, 1
	add r15, 4
	or r14d, eax
	jmp .L18ee9f
.L18eecd:
	mov dword ptr [rdi + 800], r14d
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size update_effect_asset_states, . - update_effect_asset_states
.endif

// Sets the color of a running looped particle effect from the chosen color index.
.ifndef FROM_C_set_looped_effect_color
	.section .text.set_looped_effect_color,"ax",@progbits
	.globl set_looped_effect_color
	.type set_looped_effect_color,@function
set_looped_effect_color:
	push rbp
	mov rbp, rsp
	sub rsp, 80
	movsxd rax, edi
	vxorps xmm0, xmm0, xmm0
	and qword ptr [rbp - 16], 0
	test eax, eax
	vmovups ymmword ptr [rbp - 48], ymm0
	mov qword ptr [rbp - 48], rax
	vmovups ymmword ptr [rbp - 80], ymm0
	setle al
	test esi, esi
	setle cl
	or cl, al
	jne .L18ef47
	cmp dword ptr [rip + is_frame_rate_high], 0
	lea rdx, [rbp - 40]
	mov edi, esi
	setne al
	shrx eax, dword ptr [rip + menu_frame_counter], eax
	mov esi, eax
	vzeroupper
	call get_effect_color_rgb
	lea rsi, [rbp - 48]
	push 5
	pop rdx
	lea rcx, [rbp - 80]
	mov edi, NATIVE_SET_PARTICLE_FX_LOOPED_COLOUR
	call call_native_guarded
.L18ef47:
	add rsp, 80
	pop rbp
	vzeroupper
	ret
	.size set_looped_effect_color, . - set_looped_effect_color
.endif

// Returns the color index to use for an effect, falling back to the given value.
.ifndef FROM_C_resolve_effect_color_index
	.section .text.resolve_effect_color_index,"ax",@progbits
	.globl resolve_effect_color_index
	.type resolve_effect_color_index,@function
resolve_effect_color_index:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 16
	mov ebx, esi
	xor esi, esi
	lea rdx, [rbp - 20]
	mov r14d, edi
	cmp ebx, 7
	sete sil
	call get_theme_color
	xor ecx, ecx
	cmp r14d, 8
	sete cl
	add ecx, 7
	test eax, eax
	cmove ecx, ebx
	mov eax, ecx
	add rsp, 16
	pop rbx
	pop r14
	pop rbp
	ret
	.size resolve_effect_color_index, . - resolve_effect_color_index
.endif

// Returns the entity only if its ped or vehicle check passes.
.ifndef FROM_C_validate_effect_target
	.section .text.validate_effect_target,"ax",@progbits
	.globl validate_effect_target
	.type validate_effect_target,@function
validate_effect_target:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	test rdi, rdi
	je .L18efc0
	movzx eax, byte ptr [rdi + 48]
	mov rbx, rdi
	cmp eax, 2
	je .L18efb4
	cmp eax, 3
	jne .L18efc2
	mov rdi, rbx
	call is_ped_safe_to_use
	jmp .L18efbc
.L18efb4:
	mov rdi, rbx
	call is_entity_vehicle
.L18efbc:
	test eax, eax
	jne .L18efc2
.L18efc0:
	xor ebx, ebx
.L18efc2:
	mov rax, rbx
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size validate_effect_target, . - validate_effect_target
.endif

// Copies one of two stored 16-byte entity handles and resolves it.
.ifndef FROM_C_load_stored_entity_handle
	.section .text.load_stored_entity_handle,"ax",@progbits
	.globl load_stored_entity_handle
	.type load_stored_entity_handle,@function
load_stored_entity_handle:
	test esi, esi
	lea rax, [rip + long_2f4838]
	lea rcx, [rip + long_2f4848]
	lea rdx, [rip + long_2f4840]
	cmove rcx, rax
	mov rax, qword ptr [rcx]
	lea rcx, [rip + long_2f4850]
	cmove rcx, rdx
	mov qword ptr [rdi], rax
	mov rax, qword ptr [rcx]
	mov qword ptr [rdi + 8], rax
	jmp get_entity_from_handle
	.size load_stored_entity_handle, . - load_stored_entity_handle
.endif

// Turns a color index (presets, rainbow, custom) into three float color channels.
.ifndef FROM_C_get_effect_color_rgb
	.section .text.get_effect_color_rgb,"ax",@progbits
	.globl get_effect_color_rgb
	.type get_effect_color_rgb,@function
get_effect_color_rgb:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 16
	mov rbx, rdx
	mov dword ptr [rbp - 20], 16777215
	cmp edi, 6
	jne .L18f074
	lea rax, [rbp - 32]
	mov edi, esi
	mov rsi, rax
	call convert_hue_to_rgb_18f0fa
	jmp .L18f0c7
.L18f074:
	cmp edi, 7
	jb .L18f09f
	setne al
	movzx edi, al
	add edi, 7
	push 1
	pop rsi
	lea r14, [rbp - 20]
	mov rdx, r14
	call get_theme_color
	mov edi, dword ptr [r14]
	lea rsi, [rbp - 32]
	call unpack_rgb_color
	jmp .L18f0c7
.L18f09f:
	mov eax, edi
	lea rcx, [rip + data_27d658]
	lea rax, [rax + 2*rax]
	movzx edx, word ptr [rcx + rax - 3]
	movzx eax, byte ptr [rcx + rax - 1]
	vmovd xmm0, edx
	vpmovzxbd xmm0, xmm0
	vmovq qword ptr [rbp - 32], xmm0
	mov dword ptr [rbp - 24], eax
.L18f0c7:
	vmovss xmm0, dword ptr [rip + int_240660]
	xor eax, eax
.L18f0d1:
	cmp rax, 3
	je .L18f0f1
	mov ecx, dword ptr [rbp + 4*rax - 32]
	vcvtsi2ss xmm1, xmm15, rcx
	vdivss xmm1, xmm1, xmm0
	vmovd ecx, xmm1
	mov qword ptr [rbx + 8*rax], rcx
	inc rax
	jmp .L18f0d1
.L18f0f1:
	add rsp, 16
	pop rbx
	pop r14
	pop rbp
	ret
	.size get_effect_color_rgb, . - get_effect_color_rgb
.endif

// Converts a hue in degrees into red, green and blue values for the rainbow color.
.ifndef FROM_C_convert_hue_to_rgb_18f0fa
	.section .text.convert_hue_to_rgb_18f0fa,"ax",@progbits
	.globl convert_hue_to_rgb_18f0fa
	.type convert_hue_to_rgb_18f0fa,@function
convert_hue_to_rgb_18f0fa:
	mov r8d, 180
	mov ecx, 180
	mov r9w, 90
	xor r10d, r10d
	sub r8d, edi
.L18f110:
	mov eax, edi
	xor edx, edx
	div ecx
	cmp r10, 3
	je .L18f14a
	imul eax, eax, 180
	add eax, r8d
	cmp edx, 90
	cmovb eax, edx
	xor edx, edx
	add edi, 60
	add r8d, -60
	imul eax, eax, 255
	div r9w
	movzx eax, ax
	mov dword ptr [rsi + 4*r10], eax
	inc r10
	jmp .L18f110
.L18f14a:
	ret
	.size convert_hue_to_rgb_18f0fa, . - convert_hue_to_rgb_18f0fa
.endif

// Splits a packed 24-bit color into three integers.
.ifndef FROM_C_unpack_rgb_color
	.section .text.unpack_rgb_color,"ax",@progbits
	.globl unpack_rgb_color
	.type unpack_rgb_color,@function
unpack_rgb_color:
	mov edx, edi
	mov eax, edi
	mov ecx, 255
	shr edx, 8
	shr eax, 16
	and edi, ecx
	and edx, ecx
	mov dword ptr [rsi], eax
	mov dword ptr [rsi + 4], edx
	mov dword ptr [rsi + 8], edi
	ret
	.size unpack_rgb_color, . - unpack_rgb_color
.endif

// Removes the custom render callback and disables its hook.
.ifndef FROM_C_clear_render_callback
	.section .text.clear_render_callback,"ax",@progbits
	.globl clear_render_callback
	.type clear_render_callback,@function
clear_render_callback:
	mov qword ptr [rip + portal_render_callback], 0
	push 2
	pop rdi
	xor esi, esi
	jmp set_flag_bits
	.size clear_render_callback, . - clear_render_callback
.endif

// Stores a render callback with its argument and enables the hook.
.ifndef FROM_C_set_render_callback
	.section .text.set_render_callback,"ax",@progbits
	.globl set_render_callback
	.type set_render_callback,@function
set_render_callback:
	mov dword ptr [rip + int_2d0e30], esi
	mov qword ptr [rip + portal_render_callback], rdi
	push 2
	pop rdi
	push 1
	pop rsi
	jmp set_flag_bits
	.size set_render_callback, . - set_render_callback
.endif

// Sets up time and distance scaled drawing and runs a geometry callback at an object.
.ifndef FROM_C_draw_effect_at_object
	.section .text.draw_effect_at_object,"ax",@progbits
	.globl draw_effect_at_object
	.type draw_effect_at_object,@function
draw_effect_at_object:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 136
	vmovaps xmmword ptr [rbp - 64], xmm0
	vmovss xmm2, dword ptr [rip + int_23fd10]
	mov r14, rsi
	mov r15, rdi
	lea rsi, [rbp - 92]
	mov edi, GAME_DC269A0
	mov rbx, rdx
	vmovss xmm0, dword ptr [GAME_DB9B164]
	vcmpltss xmm1, xmm0, dword ptr [rip + int_240554]
	vblendvps xmm1, xmm2, xmm0, xmm1
	vcmpltss xmm0, xmm2, xmm0
	vblendvps xmm0, xmm2, xmm1, xmm0
	vmovaps xmmword ptr [rbp - 80], xmm0
	call unpack_packed_position
	vmovss xmm1, dword ptr [rip + int_2405e4]
	vmovss xmm2, dword ptr [rip + int_23fd10]
	vmovaps xmm3, xmmword ptr [rbp - 80]
	vbroadcastss xmm0, dword ptr [rbp - 64]
	lea r13, [rbp - 132]
	vmulps xmm0, xmm0, xmmword ptr [rip + menu_effects_block_242630]
	vfmadd213ss xmm1, xmm3, xmm2
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x61,0xb9,0x15,0x47,0xf9,0x0a,0x00
.else
	.byte 0xc4,0xe2,0x61,0xb9,0x15,0x88,0xf9,0x0a,0x00
.endif
	vmovss dword ptr [rbp - 44], xmm1
	vmovaps xmmword ptr [rbp - 64], xmm2
	push 1
	pop r12
.if GAME_VERSION == 1002
	.byte 0xc5,0xf9,0x14,0x05,0xfd,0x0a,0x0b,0x00
.else
	.byte 0xc5,0xf9,0x14,0x05,0x26,0x0b,0x0b,0x00
.endif
	vmovaps xmmword ptr [rbp - 176], xmm0
.L190f3b:
	test r12d, r12d
	js .L190ffa
	vmovaps xmm0, xmmword ptr [rbp - 176]
	movabs rax, 11166914969600
	mov qword ptr [rbp - 144], rax
	mov dword ptr [rbp - 136], r12d
	and dword ptr [r13 + 8], 0
	and qword ptr [r13], 0
	sub r12d, 1
	vmovups xmmword ptr [rbp - 120], xmm0
	mov qword ptr [rbp - 104], 1065353216
	push 16
	pop r8
	push 1
	pop rax
	vmovaps xmm0, xmmword ptr [rbp - 64]
	cmovb r8d, eax
	jb .L190f96
	vmovss xmm0, dword ptr [rbp - 44]
.L190f96:
	vmulss xmm0, xmm0, dword ptr [rbp - 80]
	mov rdi, r15
	mov esi, 2600
	mov rdx, r14
	xor ecx, ecx
	call allocate_vertex_batch
	mov qword ptr [rbp - 152], rax
	test rax, rax
	je .L190ffa
	xor eax, eax
.L190fbb:
	cmp rax, 3
	je .L190fdb
	vmovss xmm0, dword ptr [rbp + 4*rax - 92]
	vsubss xmm0, xmm0, dword ptr [r14 + 4*rax]
	vmovss dword ptr [rbp + 4*rax - 132], xmm0
	inc rax
	jmp .L190fbb
.L190fdb:
	lea rdi, [rbp - 152]
	mov rsi, r14
	call rbx
	mov esi, dword ptr [rbp - 144]
	mov rdi, r15
	call pop_render_state_entry
	jmp .L190f3b
.L190ffa:
	add rsp, 136
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size draw_effect_at_object, . - draw_effect_at_object
.endif

// Restores the previous entry of a small render state stack.
.ifndef FROM_C_pop_render_state_entry
	.section .text.pop_render_state_entry,"ax",@progbits
	.globl pop_render_state_entry
	.type pop_render_state_entry,@function
pop_render_state_entry:
	mov eax, dword ptr [rdi + 4]
	lea ecx, [rax - 1]
	imul rcx, rcx, 40
	mov edx, dword ptr [rdi + rcx + 32]
	add edx, esi
	cmp esi, 1
	sbb eax, 0
	mov dword ptr [rdi], edx
	mov dword ptr [rdi + rcx + 36], esi
	mov dword ptr [rdi + 4], eax
	ret
	.size pop_render_state_entry, . - pop_render_state_entry
.endif

// Draws a soft glowing line from a point as several offset ribbons.
.ifndef FROM_C_draw_glow_line
	.section .text.draw_glow_line,"ax",@progbits
	.globl draw_glow_line
	.type draw_glow_line,@function
draw_glow_line:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 56
	vmovss dword ptr [rbp - 48], xmm0
	vmovsd xmm0, qword ptr [rdi + 20]
	vmovsd xmm2, qword ptr [rsi]
	vmovss dword ptr [rbp - 44], xmm1
	vsubps xmm0, xmm0, xmm2
	vmovlps qword ptr [rbp - 72], xmm0
	vmovss xmm0, dword ptr [rdi + 28]
	vsubss xmm0, xmm0, dword ptr [rsi + 8]
	vmovss dword ptr [rbp - 64], xmm0
	mov eax, dword ptr [rdi + 8]
	add eax, 24
	cmp eax, dword ptr [rdi + 12]
	jle .L191529
.L19151a:
	add rsp, 56
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L191529:
	lea r12, [rbp - 72]
	mov r14, rsi
	mov r15, rdi
	lea rsi, [rip + menu_effects_data_27d868]
	mov rbx, rdx
	mov rdi, r12
	call normalize_vector_192282
	lea rsi, [rbp - 96]
	lea rdx, [rbp - 84]
	mov rdi, r12
	call build_perpendicular_axes
	lea r12, [rip + menu_effects_data_27d884]
	xor eax, eax
.L19155e:
	cmp eax, 11
	ja .L19151a
	vmovss xmm2, dword ptr [rbp - 44]
	vxorps xmm0, xmm0, xmm0
	vxorps xmm1, xmm1, xmm1
	mov rdi, r15
	mov rsi, r14
	lea rdx, [rbp - 96]
	lea rcx, [rbp - 84]
	mov r8, rbx
	mov qword ptr [rbp - 56], rax
	call add_effect_vertex
	xor r13d, r13d
.L19158d:
	cmp r13, 3
	je .L1915c4
	vmovss xmm1, dword ptr [rbp - 48]
	vxorps xmm2, xmm2, xmm2
	mov rdi, r15
	mov rsi, r14
	lea rdx, [rbp - 96]
	lea rcx, [rbp - 84]
	mov r8, rbx
	vmulss xmm0, xmm1, dword ptr [r12 + 8*r13 - 4]
	vmulss xmm1, xmm1, dword ptr [r12 + 8*r13]
	call add_effect_vertex
	inc r13
	jmp .L19158d
.L1915c4:
	mov rax, qword ptr [rbp - 56]
	add r12, 16
	add rax, 2
	jmp .L19155e
	.size draw_glow_line, . - draw_glow_line
.endif

// Draws layered glow lines with width and alpha based on camera distance.
.ifndef FROM_C_draw_glow_line_layers
	.section .text.draw_glow_line_layers,"ax",@progbits
	.globl draw_glow_line_layers
	.type draw_glow_line_layers,@function
draw_glow_line_layers:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 56
	cmp dword ptr [rip + is_glow_line_override_on], 0
	mov r14, rdx
	mov r12, rsi
	mov r15, rdi
	mov qword ptr [rbp - 56], rcx
	je .L191603
	vmovss xmm0, dword ptr [rip + int_2f5138]
	jmp .L19160b
.L191603:
	vmovss xmm0, dword ptr [rip + menu_effects_int_240640]
.L19160b:
	lea rsi, [rip + menu_effects_data_27d8e8]
	mov rdi, r14
	vmovss dword ptr [rbp - 44], xmm0
	call get_vector_distance
	vmaxss xmm0, xmm0, dword ptr [rip + int_23fd10]
	vmovss xmm1, dword ptr [rip + int_240680]
	vmovss xmm3, dword ptr [rbp - 44]
	xor ebx, ebx
	lea r13, [rbp - 92]
	vdivss xmm0, xmm1, xmm0
	vmovss xmm1, dword ptr [rip + menu_effects_int_2408a8]
	vmovss dword ptr [rbp - 44], xmm3
	vmulss xmm2, xmm0, xmm1
	vdivss xmm1, xmm3, xmm1
	vcmpltss xmm2, xmm2, xmm3
	vblendvps xmm0, xmm0, xmm1, xmm2
	vmovss xmm2, dword ptr [rip + portal_effect_animation_phase]
	vmovaps xmmword ptr [rbp - 80], xmm0
	vaddss xmm1, xmm2, xmm2
	vroundss xmm1, xmm2, xmm1, 9
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x69,0xbb,0x0d,0x56,0xeb,0x0a,0x00
.else
	.byte 0xc4,0xe2,0x69,0xbb,0x0d,0x9b,0xeb,0x0a,0x00
.endif
	vmovaps xmm2, xmm3
	vmovss dword ptr [rbp - 48], xmm1
.L191687:
	cmp ebx, 48
	je .L191757
	vcvtsi2ss xmm0, xmm15, ebx
	vaddss xmm0, xmm0, dword ptr [rbp - 48]
	vmulss xmm1, xmm0, dword ptr [rbp - 80]
	vucomiss xmm2, xmm1
	jbe .L191757
	vmovss xmm0, dword ptr [rip + int_23fe0c]
	cmp dword ptr [rip + portal_effect_line_style], 1
	je .L1916bd
	vxorps xmm0, xmm0, xmm0
.L1916bd:
	mov rdi, r12
	mov rsi, r14
	mov rdx, r13
	call predict_ballistic_point
	mov rdi, r13
	lea rsi, [r15 + 20]
	call get_vector_distance
	vmovaps xmm2, xmm0
	vmovss xmm0, dword ptr [rbp - 48]
	test ebx, ebx
	je .L1916ec
	vmovss xmm0, dword ptr [rip + int_23fd10]
.L1916ec:
	vmovss xmm1, dword ptr [rip + int_23fd10]
	xor eax, eax
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x69,0xb9,0x0d,0xa9,0xf3,0x0a,0x00
.else
	.byte 0xc4,0xe2,0x69,0xb9,0x0d,0xea,0xf3,0x0a,0x00
.endif
	vdivss xmm1, xmm0, xmm1
	vmovss dword ptr [r15 + 48], xmm1
	vmulss xmm2, xmm2, dword ptr [r15 + 40]
	cmp dword ptr [r15 + 16], 0
	sete cl
	je .L191721
	vmovss xmm1, dword ptr [rip + int_23fd10]
.L191721:
	mov al, cl
	mov rdx, qword ptr [rbp - 56]
	mov rdi, r15
	mov rsi, r13
	lea ecx, [rax + rax + 1]
	vcvtsi2ss xmm3, xmm15, ecx
	lea rcx, [rip + menu_effects_data_242cd8]
	vmulss xmm2, xmm2, xmm3
	vfmadd132ss xmm0, xmm2, dword ptr [rcx + 4*rax]
	call draw_glow_line
	vmovss xmm2, dword ptr [rbp - 44]
	inc ebx
	jmp .L191687
.L191757:
	mov dword ptr [r15 + 48], 1065353216
	add rsp, 56
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size draw_glow_line_layers, . - draw_glow_line_layers
.endif

// Shortens a beam length to where it meets a plane.
.ifndef FROM_C_clip_length_at_plane
	.section .text.clip_length_at_plane,"ax",@progbits
	.globl clip_length_at_plane
	.type clip_length_at_plane,@function
clip_length_at_plane:
	vmovss xmm4, dword ptr [rcx + 4]
	vmovss xmm1, dword ptr [rcx]
	vmovss xmm3, dword ptr [rcx + 8]
	vmulss xmm2, xmm4, dword ptr [rsi + 4]
	vfmadd231ss xmm2, xmm1, dword ptr [rsi]
	vfmadd231ss xmm2, xmm3, dword ptr [rsi + 8]
	vmulss xmm5, xmm2, xmm2
	vucomiss xmm5, dword ptr [rip + int_2408f0]
	vmovaps xmm5, xmm0
	jbe .L1917cc
	vmovss xmm6, dword ptr [rdx + 4]
	vmovss xmm5, dword ptr [rdx]
	vsubss xmm6, xmm6, dword ptr [rdi + 4]
	vsubss xmm5, xmm5, dword ptr [rdi]
	vmulss xmm4, xmm4, xmm6
	vfmadd213ss xmm1, xmm5, xmm4
	vmovss xmm4, dword ptr [rdx + 8]
	vsubss xmm4, xmm4, dword ptr [rdi + 8]
	vfmadd213ss xmm3, xmm4, xmm1
	vdivss xmm5, xmm3, xmm2
.L1917cc:
	vmovss xmm1, dword ptr [rip + int_2401d4]
	vmovss xmm2, dword ptr [rip + int_2403e8]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x79,0xa9,0x0d,0xef,0xed,0x0a,0x00
.else
	.byte 0xc4,0xe2,0x79,0xa9,0x0d,0x34,0xee,0x0a,0x00
.endif
	vcmpltss xmm2, xmm2, xmm5
	vcmpltss xmm1, xmm5, xmm1
	vblendvps xmm1, xmm0, xmm5, xmm1
	vblendvps xmm0, xmm0, xmm1, xmm2
	ret
	.size clip_length_at_plane, . - clip_length_at_plane
.endif

// Draws an animated beam made of segments from one point to another.
.ifndef FROM_C_draw_beam_between_points
	.section .text.draw_beam_between_points,"ax",@progbits
	.globl draw_beam_between_points
	.type draw_beam_between_points,@function
draw_beam_between_points:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 152
	vmovsd xmm0, qword ptr [rdx]
	vmovsd xmm1, qword ptr [rsi]
	xor r14d, r14d
	cmp dword ptr [rdi + 16], 0
	mov r15, rdi
	mov r13, rsi
	mov rdi, rsi
	mov rbx, r8
	mov dword ptr [rbp - 68], ecx
	sete r12b
	vsubps xmm0, xmm0, xmm1
	vmovlps qword ptr [rbp - 96], xmm0
	vmovss xmm0, dword ptr [rdx + 8]
	vsubss xmm0, xmm0, dword ptr [rsi + 8]
	mov rsi, rdx
	vmovss dword ptr [rbp - 88], xmm0
	call get_vector_distance
	vmovss xmm1, dword ptr [rip + int_2403e8]
	vmovss dword ptr [rbp - 60], xmm0
	vucomiss xmm1, xmm0
	ja .L191bf9
	mov eax, 312
	add eax, dword ptr [r15 + 8]
	cmp eax, dword ptr [r15 + 12]
	jg .L191bf9
	mov r14b, r12b
	lea rsi, [rip + menu_effects_data_27d8f4]
	lea rdi, [rbp - 96]
	lea rax, [r14 + r14 + 4]
	mov qword ptr [rbp - 160], rax
	call normalize_vector_192282
	vxorps xmm0, xmm0, xmm0
	xor r14d, r14d
	lea r12, [rbp - 188]
	mov qword ptr [rbp - 168], r13
	vmovss dword ptr [rbp - 56], xmm0
	vmovss xmm0, dword ptr [rip + int_23fd10]
	vmovss dword ptr [rbp - 64], xmm0
	vxorps xmm0, xmm0, xmm0
	vmovss dword ptr [rbp - 52], xmm0
.L1918cb:
	cmp r14d, 14
	je .L191bf1
	test r14d, r14d
	je .L191907
	vcvtsi2ss xmm0, xmm15, r14d
	vdivss xmm0, xmm0, dword ptr [rip + int_240ad4]
	vmulss xmm1, xmm0, dword ptr [rip + int_24006c]
	vmulss xmm1, xmm0, xmm1
	vmulss xmm1, xmm0, xmm1
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x79,0xb9,0x0d,0x34,0xe9,0x0a,0x00
.else
	.byte 0xc4,0xe2,0x79,0xb9,0x0d,0x79,0xe9,0x0a,0x00
.endif
	vmulss xmm2, xmm1, dword ptr [rbp - 60]
	jmp .L19190b
.L191907:
	vxorps xmm2, xmm2, xmm2
.L19190b:
	cmp r14d, 1
	jne .L19191d
	vmovss xmm0, dword ptr [rip + int_2407e0]
	vminss xmm2, xmm0, xmm2
.L19191d:
	xor eax, eax
.L19191f:
	cmp rax, 12
	je .L191952
	vmovss xmm0, dword ptr [rbp + rax - 96]
	vfmadd213ss xmm0, xmm2, dword ptr [r13 + rax]
	vmovss dword ptr [rbp + rax - 120], xmm0
	vmovss xmm1, dword ptr [r15 + rax + 20]
	vsubss xmm0, xmm1, xmm0
	vmovss dword ptr [rbp + rax - 188], xmm0
	add rax, 4
	jmp .L19191f
.L191952:
	mov rdi, r12
	lea rsi, [rip + menu_effects_data_27d900]
	vmovss dword ptr [rbp - 44], xmm2
	call get_vector_distance
	cmp dword ptr [rbp - 68], 0
	je .L191976
	vmovss xmm2, dword ptr [rip + int_23fd10]
	jmp .L191994
.L191976:
	vmovss xmm1, dword ptr [rbp - 44]
	vmovss xmm3, dword ptr [rip + int_23fd10]
	vdivss xmm1, xmm1, dword ptr [rbp - 60]
	vsubss xmm2, xmm3, xmm1
	vaddss xmm1, xmm1, xmm3
	vmulss xmm2, xmm2, xmm1
.L191994:
	vxorps xmm1, xmm1, xmm1
	test r14d, r14d
	je .L1919a1
	vmovaps xmm1, xmm2
.L1919a1:
	xor eax, eax
	xor ecx, ecx
	cmp dword ptr [r15 + 16], 0
	vmulss xmm2, xmm0, dword ptr [r15 + 40]
	sete al
	setne cl
	lea eax, [rax + rax + 1]
	vcvtsi2ss xmm3, xmm15, eax
	vmulss xmm2, xmm2, xmm3
	vmovss xmm3, dword ptr [rip + int_23fd10]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x61,0x99,0x05,0xd5,0xf0,0x0a,0x00
.else
	.byte 0xc4,0xe2,0x61,0x99,0x05,0x16,0xf1,0x0a,0x00
.endif
	vdivss xmm3, xmm3, xmm0
	vmaxss xmm0, xmm2, dword ptr [r15 + 4*rcx + 32]
	je .L1919f0
	vmulss xmm0, xmm1, xmm0
	vmovss dword ptr [rbp - 48], xmm3
	vmovss dword ptr [rbp - 44], xmm0
	jmp .L1919fe
.L1919f0:
	vmulss xmm3, xmm1, xmm3
	vmovss dword ptr [rbp - 44], xmm0
	vmovss dword ptr [rbp - 48], xmm3
.L1919fe:
	mov rsi, r12
	lea r12, [rbp - 108]
	lea rdi, [rbp - 96]
	mov rdx, r12
	call cross_product_1923da
	mov rdi, r12
	lea rsi, [rip + menu_effects_data_27d8f4]
	call normalize_vector_192282
	vmovss xmm0, dword ptr [rbp - 44]
	vmovss xmm1, dword ptr [rbp - 48]
	mov qword ptr [rbp - 176], r14
	test r14d, r14d
	je .L191ba0
	mov r12, qword ptr [rbp - 160]
	lea r13, [rip + menu_effects_data_27d918]
.L191a48:
	sub r12, 1
	jb .L191ba0
	vmovss xmm0, dword ptr [rbp - 64]
	vmovss xmm1, dword ptr [rbp - 56]
	movsxd rax, dword ptr [r15 + 16]
	vmovss dword ptr [r15 + 48], xmm0
	test rax, rax
	je .L191a73
	vmovss xmm1, dword ptr [rip + int_23fd10]
.L191a73:
	imul r14, rax, 56
	lea rcx, [rbp - 136]
	mov rdi, r15
	lea rsi, [rbp - 152]
	mov r8, rbx
	mov rdx, rcx
	vmovss xmm0, dword ptr [r13 + r14 - 8]
	vmovss xmm2, dword ptr [r13 + r14 - 4]
	vmovss dword ptr [rbp - 84], xmm0
	vmulss xmm0, xmm0, dword ptr [rbp - 52]
	vmovss dword ptr [rbp - 80], xmm2
	vmulss xmm2, xmm1, xmm2
	vxorps xmm1, xmm1, xmm1
	call add_effect_vertex
	vmovss xmm0, dword ptr [r13 + r14]
	vmovss xmm2, dword ptr [r13 + r14 + 4]
	vmovss xmm1, dword ptr [rbp - 56]
	cmp dword ptr [r15 + 16], 0
	je .L191ada
	vmovss xmm1, dword ptr [rip + int_23fd10]
.L191ada:
	vmovss dword ptr [rbp - 76], xmm0
	vmulss xmm0, xmm0, dword ptr [rbp - 52]
	vmovss dword ptr [rbp - 72], xmm2
	vmulss xmm2, xmm2, xmm1
	lea rcx, [rbp - 136]
	vxorps xmm1, xmm1, xmm1
	mov rdi, r15
	lea rsi, [rbp - 152]
	mov r8, rbx
	mov rdx, rcx
	call add_effect_vertex
	vmovss xmm1, dword ptr [rbp - 48]
	vmovss dword ptr [r15 + 48], xmm1
	cmp dword ptr [r15 + 16], 0
	je .L191b27
	vmovss xmm1, dword ptr [rip + int_23fd10]
.L191b27:
	vmovss xmm0, dword ptr [rbp - 76]
	vmulss xmm2, xmm1, dword ptr [rbp - 72]
	lea rcx, [rbp - 108]
	vxorps xmm1, xmm1, xmm1
	mov rdi, r15
	lea rsi, [rbp - 120]
	mov r8, rbx
	vmulss xmm0, xmm0, dword ptr [rbp - 44]
	mov rdx, rcx
	call add_effect_vertex
	vmovss xmm1, dword ptr [rbp - 48]
	cmp dword ptr [r15 + 16], 0
	je .L191b64
	vmovss xmm1, dword ptr [rip + int_23fd10]
.L191b64:
	vmovss xmm0, dword ptr [rbp - 44]
	vmulss xmm2, xmm1, dword ptr [rbp - 80]
	lea rcx, [rbp - 108]
	vxorps xmm1, xmm1, xmm1
	mov rdi, r15
	lea rsi, [rbp - 120]
	mov r8, rbx
	vmulss xmm0, xmm0, dword ptr [rbp - 84]
	mov rdx, rcx
	call add_effect_vertex
	vmovss xmm0, dword ptr [rbp - 44]
	vmovss xmm1, dword ptr [rbp - 48]
	add r13, 8
	jmp .L191a48
.L191ba0:
	mov r14, qword ptr [rbp - 176]
	mov eax, dword ptr [rbp - 112]
	mov rsi, qword ptr [rbp - 120]
	mov rdx, qword ptr [rbp - 108]
	mov ecx, dword ptr [rbp - 100]
	mov r13, qword ptr [rbp - 168]
	vmovss dword ptr [rbp - 64], xmm1
	vmovss dword ptr [rbp - 56], xmm1
	vmovss dword ptr [rbp - 52], xmm0
	lea r12, [rbp - 188]
	mov dword ptr [rbp - 144], eax
	mov qword ptr [rbp - 152], rsi
	mov qword ptr [rbp - 136], rdx
	mov dword ptr [rbp - 128], ecx
	inc r14d
	jmp .L1918cb
.L191bf1:
	mov dword ptr [r15 + 48], 1065353216
.L191bf9:
	add rsp, 152
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size draw_beam_between_points, . - draw_beam_between_points
.endif

// Draws the rings and glow discs at the end of a beam.
.ifndef FROM_C_draw_beam_impact
	.section .text.draw_beam_impact,"ax",@progbits
	.globl draw_beam_impact
	.type draw_beam_impact,@function
draw_beam_impact:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 56
	vmovss dword ptr [rbp - 48], xmm0
	vmovss xmm0, dword ptr [rip + int_240858]
	mov rbx, rcx
	mov r12, rdx
	mov r15, rsi
	mov r14, rdi
	lea rax, [rdi + 20]
	xor ecx, ecx
	vmovss dword ptr [rbp - 44], xmm1
.L191c40:
	cmp rcx, 12
	je .L191c72
	vmovss xmm1, dword ptr [r15 + rcx]
	vmovss xmm2, dword ptr [r12 + rcx]
	vfmadd213ss xmm2, xmm0, xmm1
	vmovss dword ptr [rbp + rcx - 72], xmm2
	vmovss xmm2, dword ptr [rax + rcx]
	vsubss xmm1, xmm2, xmm1
	vmovss dword ptr [rbp + rcx - 60], xmm1
	add rcx, 4
	jmp .L191c40
.L191c72:
	lea rsi, [rbp - 96]
	lea rdx, [rbp - 84]
	mov rdi, r12
	call build_perpendicular_axes
	cmp dword ptr [r14 + 16], 0
	jne .L191ced
	vmovss xmm0, dword ptr [rbp - 48]
	vmovss xmm1, dword ptr [rbp - 44]
	lea r13, [rbp - 72]
	lea rdx, [rbp - 96]
	lea rcx, [rbp - 84]
	mov rdi, r14
	mov r8, rbx
	vmulss xmm0, xmm0, dword ptr [rip + int_2402c0]
	mov rsi, r13
	call draw_glow_disc
	vmovss xmm2, dword ptr [rbp - 44]
	vmovss xmm1, dword ptr [rbp - 48]
	mov rdi, r14
	mov rsi, r13
	lea rdx, [rbp - 96]
	lea rcx, [rbp - 84]
	mov r8, rbx
	vmulss xmm0, xmm1, dword ptr [rip + int_23fea0]
	vmulss xmm1, xmm1, dword ptr [rip + int_2403e8]
	vmulss xmm2, xmm2, dword ptr [rip + int_24091c]
	call draw_glow_ring
.L191ced:
	lea rdi, [rbp - 60]
	mov rsi, r12
	call normalize_vector_192282
	vmovss xmm0, dword ptr [rip + int_240764]
	xor eax, eax
.L191d03:
	cmp rax, 3
	je .L191d20
	vmovss xmm1, dword ptr [rbp + 4*rax - 60]
	vfmadd213ss xmm1, xmm0, dword ptr [r15 + 4*rax]
	vmovss dword ptr [rbp + 4*rax - 72], xmm1
	inc rax
	jmp .L191d03
.L191d20:
	lea r15, [rbp - 96]
	lea r12, [rbp - 84]
	lea rdi, [rbp - 60]
	mov rsi, r15
	mov rdx, r12
	call build_perpendicular_axes
	xor eax, eax
	cmp dword ptr [r14 + 16], 0
	lea rcx, [rip + menu_effects_data_244660]
	vmovss xmm0, dword ptr [rbp - 48]
	sete al
	vmulss xmm0, xmm0, dword ptr [rcx + 4*rax]
	je .L191d5e
	vmovss xmm1, dword ptr [rip + int_23fd10]
	jmp .L191d6b
.L191d5e:
	vmovss xmm1, dword ptr [rbp - 44]
	vmulss xmm1, xmm1, dword ptr [rip + int_23ffdc]
.L191d6b:
	lea rsi, [rbp - 72]
	mov rdi, r14
	mov rdx, r15
	mov rcx, r12
	mov r8, rbx
	call draw_glow_disc
	add rsp, 56
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size draw_beam_impact, . - draw_beam_impact
.endif

// Returns a time based brightness flicker between 0.86 and 1.
.ifndef FROM_C_get_flicker_factor
	.section .text.get_flicker_factor,"ax",@progbits
	.globl get_flicker_factor
	.type get_flicker_factor,@function
get_flicker_factor:
	imul eax, dword ptr [GAME_EB99614], 2654435761
	shl edi, 3
	add dil, 8
	shrx eax, eax, edi
	movzx eax, al
	vcvtsi2ss xmm0, xmm15, eax
	vmulss xmm0, xmm0, dword ptr [rip + int_2400e0]
	vdivss xmm0, xmm0, dword ptr [rip + int_240660]
	vaddss xmm0, xmm0, dword ptr [rip + int_240a28]
	ret
	.size get_flicker_factor, . - get_flicker_factor
.endif

// Draws a 32 segment glowing ring in a plane.
.ifndef FROM_C_draw_glow_ring
	.section .text.draw_glow_ring,"ax",@progbits
	.globl draw_glow_ring
	.type draw_glow_ring,@function
draw_glow_ring:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 104
	mov eax, 256
	add eax, dword ptr [rdi + 8]
	vmovss dword ptr [rbp - 64], xmm2
	mov qword ptr [rbp - 136], r8
	vmovss dword ptr [rbp - 72], xmm1
	vmovss dword ptr [rbp - 56], xmm0
	mov qword ptr [rbp - 128], rcx
	mov qword ptr [rbp - 120], rdx
	mov qword ptr [rbp - 112], rsi
	mov qword ptr [rbp - 104], rdi
	cmp eax, dword ptr [rdi + 12]
	jle .L191e8f
.L191e80:
	add rsp, 104
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L191e8f:
	vmovss xmm0, dword ptr [rip + int_23fd10]
	mov rbx, qword ptr [rbp - 104]
	mov r13, qword ptr [rbp - 112]
	mov r12, qword ptr [rbp - 120]
	mov r15, qword ptr [rbp - 128]
	mov r14, qword ptr [rbp - 136]
	vxorps xmm1, xmm1, xmm1
	xor eax, eax
	vmovss dword ptr [rbp - 48], xmm1
	vmovss dword ptr [rbp - 44], xmm0
.L191ebe:
	cmp eax, 32
	je .L191e80
	vmovss xmm0, dword ptr [rbp - 48]
	vmovss xmm1, dword ptr [rip + int_23fd10]
	vmulss xmm0, xmm0, dword ptr [rip + int_240ab4]
	vmovss dword ptr [rbp - 52], xmm1
	cmp eax, 31
	je .L191ef5
	vmovss xmm1, dword ptr [rbp - 44]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x71,0xb9,0x05,0xc8,0xeb,0x0a,0x00
.else
	.byte 0xc4,0xe2,0x71,0xb9,0x05,0x09,0xec,0x0a,0x00
.endif
	vmovss dword ptr [rbp - 52], xmm0
.L191ef5:
	vmovss xmm0, dword ptr [rbp - 44]
	vxorps xmm1, xmm1, xmm1
	vmulss xmm0, xmm0, dword ptr [rip + int_23fffc]
	je .L191f1a
	vmovss xmm1, dword ptr [rbp - 48]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x71,0xb9,0x05,0xa2,0xeb,0x0a,0x00
.else
	.byte 0xc4,0xe2,0x71,0xb9,0x05,0xe3,0xeb,0x0a,0x00
.endif
	vmovaps xmm1, xmm0
.L191f1a:
	vmovss xmm0, dword ptr [rbp - 56]
	vmovss dword ptr [rbp - 60], xmm1
	vmulss xmm2, xmm0, dword ptr [rbp - 44]
	vmulss xmm4, xmm0, dword ptr [rbp - 48]
	vmulss xmm3, xmm0, dword ptr [rbp - 52]
	vmulss xmm0, xmm0, xmm1
	vmovss dword ptr [rbp - 88], xmm2
	vmovss dword ptr [rbp - 84], xmm4
	vmovss dword ptr [rbp - 80], xmm3
	vmovss dword ptr [rbp - 76], xmm0
	push -1
	pop rcx
	mov dword ptr [rbp - 92], eax
.L191f51:
	cmp ecx, 2
	jge .L19200f
	vmovss xmm0, dword ptr [rbp - 88]
	vmovss xmm1, dword ptr [rbp - 84]
	vmovss xmm2, dword ptr [rbp - 64]
	mov dword ptr [rbp - 68], ecx
	mov rdi, rbx
	mov rsi, r13
	mov rdx, r12
	mov rcx, r15
	mov r8, r14
	call add_effect_vertex
	vcvtsi2ss xmm1, xmm15, dword ptr [rbp - 68]
	vmovss xmm0, dword ptr [rbp - 56]
	vxorps xmm2, xmm2, xmm2
	mov rdi, rbx
	mov rsi, r13
	mov rdx, r12
	mov rcx, r15
	mov r8, r14
	vfmadd132ss xmm1, xmm0, dword ptr [rbp - 72]
	vmulss xmm0, xmm1, dword ptr [rbp - 44]
	vmovss dword ptr [rbp - 96], xmm1
	vmulss xmm1, xmm1, dword ptr [rbp - 48]
	call add_effect_vertex
	vmovss xmm1, dword ptr [rbp - 96]
	vxorps xmm2, xmm2, xmm2
	mov rdi, rbx
	mov rsi, r13
	mov rdx, r12
	mov rcx, r15
	mov r8, r14
	vmulss xmm0, xmm1, dword ptr [rbp - 52]
	vmulss xmm1, xmm1, dword ptr [rbp - 60]
	call add_effect_vertex
	vmovss xmm0, dword ptr [rbp - 80]
	vmovss xmm1, dword ptr [rbp - 76]
	vmovss xmm2, dword ptr [rbp - 64]
	mov rdi, rbx
	mov rsi, r13
	mov rdx, r12
	mov rcx, r15
	mov r8, r14
	call add_effect_vertex
	mov ecx, dword ptr [rbp - 68]
	mov eax, dword ptr [rbp - 92]
	add ecx, 2
	jmp .L191f51
.L19200f:
	vmovss xmm0, dword ptr [rbp - 60]
	vmovss xmm1, dword ptr [rbp - 52]
	inc eax
	vmovss dword ptr [rbp - 48], xmm0
	vmovss dword ptr [rbp - 44], xmm1
	jmp .L191ebe
	.size draw_glow_ring, . - draw_glow_ring
.endif

// Draws a soft 12 segment disc with a fading outer edge.
.ifndef FROM_C_draw_glow_disc
	.section .text.draw_glow_disc,"ax",@progbits
	.globl draw_glow_disc
	.type draw_glow_disc,@function
draw_glow_disc:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 72
	mov eax, dword ptr [rdi + 8]
	mov qword ptr [rbp - 80], r8
	vmovss dword ptr [rbp - 56], xmm0
	mov qword ptr [rbp - 72], rcx
	mov qword ptr [rbp - 112], rdx
	mov qword ptr [rbp - 104], rsi
	mov qword ptr [rbp - 88], rdi
	add eax, 72
	cmp eax, dword ptr [rdi + 12]
	jle .L19206e
.L19205f:
	add rsp, 72
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L19206e:
	vmovss xmm0, dword ptr [rbp - 56]
	vmovss dword ptr [rbp - 44], xmm1
	vmulss xmm1, xmm1, dword ptr [rip + int_240244]
	mov r15, qword ptr [rbp - 88]
	mov r14, qword ptr [rbp - 104]
	mov r13, qword ptr [rbp - 112]
	xor ebx, ebx
	vmulss xmm0, xmm0, dword ptr [rip + int_240980]
	vmovss dword ptr [rbp - 48], xmm1
	vmovss dword ptr [rbp - 52], xmm0
.L1920a0:
	cmp rbx, 12
	jae .L192179
	vmovss xmm2, dword ptr [rbp - 44]
	mov r12, qword ptr [rbp - 72]
	mov r8, qword ptr [rbp - 80]
	vxorps xmm0, xmm0, xmm0
	vxorps xmm1, xmm1, xmm1
	mov rdi, r15
	mov rsi, r14
	mov rdx, r13
	mov rcx, r12
	call add_effect_vertex
	vmovss xmm1, dword ptr [rbp - 52]
	lea rax, [rip + menu_effects_data_27d880]
	vmovss xmm2, dword ptr [rbp - 48]
	mov rcx, r12
	mov r12, qword ptr [rbp - 80]
	mov rdi, r15
	mov rsi, r14
	mov rdx, r13
	vmulss xmm0, xmm1, dword ptr [rax + 8*rbx]
	vmulss xmm1, xmm1, dword ptr [rax + 8*rbx + 4]
	mov r8, r12
	call add_effect_vertex
	vmovss xmm1, dword ptr [rbp - 52]
	lea rax, [rip + menu_effects_data_27d880]
	vmovss xmm2, dword ptr [rbp - 48]
	mov rcx, qword ptr [rbp - 72]
	mov rdi, r15
	mov rsi, r14
	mov rdx, r13
	mov r8, r12
	vmulss xmm0, xmm1, dword ptr [rax + 8*rbx + 8]
	vmulss xmm1, xmm1, dword ptr [rax + 8*rbx + 12]
	call add_effect_vertex
	lea rcx, [rip + menu_effects_data_27d880]
	vmovss xmm1, dword ptr [rbp - 52]
	vmovss xmm2, dword ptr [rbp - 48]
	lea rax, [rbx + 2]
	mov rdi, r15
	mov rsi, r14
	mov rdx, r13
	mov r8, r12
	vmulss xmm0, xmm1, dword ptr [rcx + 8*rbx + 16]
	vmulss xmm1, xmm1, dword ptr [rcx + 8*rbx + 20]
	mov rcx, qword ptr [rbp - 72]
	mov qword ptr [rbp - 64], rax
	call add_effect_vertex
	mov rbx, qword ptr [rbp - 64]
	jmp .L1920a0
.L192179:
	mov r13, qword ptr [rbp - 104]
	mov r12, qword ptr [rbp - 112]
	mov r15, qword ptr [rbp - 72]
	xor ebx, ebx
.L192187:
	cmp rbx, 12
	je .L19205f
	lea rax, [rip + menu_effects_data_27d880]
	vmovss xmm1, dword ptr [rbp - 52]
	vmovss xmm2, dword ptr [rbp - 48]
	mov r14, qword ptr [rbp - 88]
	mov r8, qword ptr [rbp - 80]
	mov rsi, r13
	mov rdx, r12
	mov rcx, r15
	vmovss xmm0, dword ptr [rax + 8*rbx]
	vmovss xmm3, dword ptr [rax + 8*rbx + 4]
	mov rdi, r14
	vmovss dword ptr [rbp - 44], xmm0
	vmulss xmm0, xmm1, xmm0
	vmulss xmm1, xmm1, xmm3
	vmovss dword ptr [rbp - 64], xmm3
	call add_effect_vertex
	vmovss xmm1, dword ptr [rbp - 56]
	mov rdi, r14
	mov r14, qword ptr [rbp - 80]
	vxorps xmm2, xmm2, xmm2
	mov rsi, r13
	mov rdx, r12
	mov rcx, r15
	vmulss xmm0, xmm1, dword ptr [rbp - 44]
	vmulss xmm1, xmm1, dword ptr [rbp - 64]
	mov r8, r14
	call add_effect_vertex
	lea rcx, [rip + menu_effects_data_27d880]
	vmovss xmm1, dword ptr [rbp - 56]
	lea rax, [rbx + 1]
	mov rsi, r13
	mov rdx, r12
	mov r8, r14
	vmovss xmm0, dword ptr [rcx + 8*rbx + 8]
	vmovss xmm2, dword ptr [rcx + 8*rbx + 12]
	mov rbx, qword ptr [rbp - 88]
	mov rcx, r15
	mov qword ptr [rbp - 64], rax
	mov rdi, rbx
	vmovss dword ptr [rbp - 44], xmm0
	vmulss xmm0, xmm1, xmm0
	vmulss xmm1, xmm1, xmm2
	vmovss dword ptr [rbp - 92], xmm2
	vxorps xmm2, xmm2, xmm2
	call add_effect_vertex
	vmovss xmm1, dword ptr [rbp - 52]
	vmovss xmm2, dword ptr [rbp - 48]
	mov rdi, rbx
	mov rsi, r13
	mov rdx, r12
	mov rcx, r15
	mov r8, r14
	vmulss xmm0, xmm1, dword ptr [rbp - 44]
	vmulss xmm1, xmm1, dword ptr [rbp - 92]
	call add_effect_vertex
	mov rbx, qword ptr [rbp - 64]
	jmp .L192187
	.size draw_glow_disc, . - draw_glow_disc
.endif

// Writes one vertex with position and color into the draw buffer.
.ifndef FROM_C_add_effect_vertex
	.section .text.add_effect_vertex,"ax",@progbits
	.globl add_effect_vertex
	.type add_effect_vertex,@function
add_effect_vertex:
	mov r9d, dword ptr [rdi + 16]
	mov eax, 4278190080
	test r9d, r9d
	jne .L1922ff
	vmulss xmm3, xmm2, dword ptr [rdi + 44]
	vmovss xmm4, dword ptr [rip + int_240660]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x61,0xa9,0x25,0x41,0xde,0x0a,0x00
.else
	.byte 0xc4,0xe2,0x61,0xa9,0x25,0x86,0xde,0x0a,0x00
.endif
	vcvttss2si rax, xmm4
	shl eax, 24
.L1922ff:
	push rbx
	vmovss xmm3, dword ptr [rip + int_240660]
	vmovss xmm4, dword ptr [rip + int_240138]
	vmovss xmm6, dword ptr [rip + int_23fd10]
	vmovss xmm7, dword ptr [rip + int_24006c]
	xor r10d, r10d
	vxorps xmm5, xmm5, xmm5
	xor r11d, r11d
.L19232a:
	cmp r11, 24
	je .L19237c
	vmovss xmm8, dword ptr [r8]
	test r9d, r9d
	je .L19234f
	vsubss xmm9, xmm6, xmm8
	vmulss xmm9, xmm9, xmm7
	vfmadd213ss xmm9, xmm2, xmm8
	vmulss xmm8, xmm9, dword ptr [rdi + 48]
	jmp .L192353
.L19234f:
	vmulss xmm8, xmm8, xmm2
.L192353:
	vfmadd213ss xmm8, xmm3, xmm4
	vucomiss xmm5, xmm8
	vminss xmm8, xmm3, xmm8
	vcvttss2si rbx, xmm8
	cmova ebx, r10d
	add r8, 4
	shlx ebx, ebx, r11d
	add r11, 8
	or eax, ebx
	jmp .L19232a
.L19237c:
	movsxd r9, dword ptr [rdi + 8]
	mov r8, qword ptr [rdi]
	lea r10d, [r9 + 1]
	imul r9, r9, 24
	mov dword ptr [rdi + 8], r10d
	vmovsd xmm3, qword ptr [rsi]
	vmovsd xmm4, qword ptr [rdx]
	vmovss xmm2, dword ptr [rdx + 8]
	vfmadd213ss xmm2, xmm0, dword ptr [rsi + 8]
	vbroadcastss xmm0, xmm0
	vfmadd231ss xmm2, xmm1, dword ptr [rcx + 8]
	vbroadcastss xmm1, xmm1
	vfmadd213ps xmm0, xmm4, xmm3
	vmovsd xmm4, qword ptr [rcx]
	vfmadd213ps xmm1, xmm4, xmm0
	vmovlps qword ptr [r8 + r9], xmm1
	vmovss dword ptr [r8 + r9 + 8], xmm2
	mov dword ptr [r8 + r9 + 12], eax
	and qword ptr [r8 + r9 + 16], 0
	pop rbx
	ret
	.size add_effect_vertex, . - add_effect_vertex
.endif

// Requests the assets of one effect entry and reports when all four are ready.
.ifndef FROM_C_load_effect_assets
	.section .text.load_effect_assets,"ax",@progbits
	.globl load_effect_assets
	.type load_effect_assets,@function
load_effect_assets:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov r13d, edi
	mov rax, qword ptr [rip + tornado_effect_state]
	mov r12d, edx
	mov r14, rsi
	mov r15d, edi
	imul rbx, r13, 40
	mov rcx, qword ptr [rax + rbx]
	test rsi, rsi
	je .L19427b
	cmp r14, rcx
	jne .L1942d3
	add rax, rbx
	mov qword ptr [rbp - 56], r13
	mov dword ptr [rbp - 44], r12d
	cmp r12d, dword ptr [rax + 32]
	jne .L194285
.L194235:
	mov eax, dword ptr [rip + menu_frame_counter]
	xor r12d, r12d
	add eax, r15d
	push 30
	pop rcx
	xor edx, edx
	div ecx
	test edx, edx
	jne .L19434e
	add rbx, 16
	xor r12d, r12d
	xor r13d, r13d
.L19425a:
	cmp r13, 4
	je .L1942c6
	mov rax, qword ptr [rip + tornado_effect_state]
	add rax, rbx
	mov edi, dword ptr [rax + 4*r13]
	call does_particle_exist
	or r12d, eax
	inc r13
	jmp .L19425a
.L19427b:
	test rcx, rcx
	jne .L1942df
	jmp .L194323
.L194285:
	mov ecx, dword ptr [rbp - 44]
	lea r12, [rbx + 16]
	xor r13d, r13d
	vcvtsi2ss xmm0, xmm15, ecx
	vmulss xmm0, xmm0, dword ptr [rip + int_240764]
	mov dword ptr [rax + 32], ecx
	vmovss dword ptr [rbp - 48], xmm0
.L1942a3:
	cmp r13, 4
	je .L194235
	mov rax, qword ptr [rip + tornado_effect_state]
	vmovss xmm0, dword ptr [rbp - 48]
	add rax, r12
	mov edi, dword ptr [rax + 4*r13]
	call set_particle_value
	inc r13
	jmp .L1942a3
.L1942c6:
	mov r13, qword ptr [rbp - 56]
	test r12d, r12d
	mov r12d, dword ptr [rbp - 44]
	jne .L194323
.L1942d3:
	mov eax, GAME_CODE_2CD14D0
	call rax
	test rax, rax
	je .L194323
.L1942df:
	push 4
	pop rdi
	call has_free_effect_slots
	test eax, eax
	je .L194323
	imul rbx, r13, 40
	mov dword ptr [rbp - 44], r12d
	xor r13d, r13d
	lea r12, [rbx + 16]
.L1942fa:
	mov rdi, qword ptr [rip + tornado_effect_state]
	lea rax, [rdi + rbx]
	cmp r13, 16
	je .L194328
	mov rsi, qword ptr [rax + 8]
	add rdi, r12
	mov edx, r15d
	add rdi, r13
	call remove_tornado_effect
	add r13, 4
	jmp .L1942fa
.L194323:
	xor r12d, r12d
	jmp .L19434e
.L194328:
	mov ecx, dword ptr [rbp - 44]
	xor r12d, r12d
	test r14, r14
	mov qword ptr [rax], r14
	setne r12b
	mov dword ptr [rax + 32], ecx
	mov eax, GAME_CODE_2CD14D0
	call rax
	mov rcx, qword ptr [rip + tornado_effect_state]
	mov qword ptr [rcx + rbx + 8], rax
.L19434e:
	mov eax, r12d
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size load_effect_assets, . - load_effect_assets
.endif

// Starts the effect on up to four bones, or once on the body if none exist.
.ifndef FROM_C_start_effect_on_body_bones
	.section .text.start_effect_on_body_bones,"ax",@progbits
	.globl start_effect_on_body_bones
	.type start_effect_on_body_bones,@function
start_effect_on_body_bones:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov eax, edi
	mov rbx, rcx
	mov r14, rdx
	xor r12d, r12d
	xor r15d, r15d
	vmovss dword ptr [rbp - 52], xmm0
	mov dword ptr [rbp - 48], edi
	mov dword ptr [rbp - 44], esi
	xor eax, 1
	add dword ptr [rip + body_effect_bone_count], eax
.L194393:
	cmp r15, 16
	je .L1943e8
	lea rax, [rip + menu_effects_data_241790]
	mov rdi, r14
	mov r13d, dword ptr [r15 + rax]
	mov esi, r13d
	call get_entity_bone_index
	test eax, eax
	js .L1943e2
	vmovss xmm0, dword ptr [rbp - 52]
	imul r9d, dword ptr [rip + body_effect_bone_count], 30
	mov edi, dword ptr [rbp - 48]
	mov esi, dword ptr [rbp - 44]
	mov rdx, r14
	mov ecx, r13d
	xor r8d, r8d
	call start_colored_effect
	test rbx, rbx
	je .L1943df
	movsxd rcx, r12d
	mov dword ptr [rbx + 4*rcx], eax
.L1943df:
	inc r12d
.L1943e2:
	add r15, 4
	jmp .L194393
.L1943e8:
	test r12d, r12d
	jne .L194418
	vmovss xmm0, dword ptr [rbp - 52]
	imul r9d, dword ptr [rip + body_effect_bone_count], 30
	mov edi, dword ptr [rbp - 48]
	mov esi, dword ptr [rbp - 44]
	lea r8, [rip + menu_effects_data_27da20]
	mov rdx, r14
	xor ecx, ecx
	call start_colored_effect
	test rbx, rbx
	je .L194418
	mov dword ptr [rbx], eax
.L194418:
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size start_effect_on_body_bones, . - start_effect_on_body_bones
.endif

// Saves an entity's alpha, hides it, and restores it later.
.ifndef FROM_C_set_entity_hidden_for_effect
	.section .text.set_entity_hidden_for_effect,"ax",@progbits
	.globl set_entity_hidden_for_effect
	.type set_entity_hidden_for_effect,@function
set_entity_hidden_for_effect:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 64
	vmovups xmm0, xmmword ptr [rdi]
	mov rax, qword ptr [rip + tornado_effect_state]
	vmovaps xmmword ptr [rbp - 48], xmm0
	vxorps xmm0, xmm0, xmm0
	vmovaps xmmword ptr [rbp - 32], xmm0
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [rbp - 80], ymm0
	mov ecx, dword ptr [rax + 768]
	test esi, esi
	je .L1944c0
	test ecx, ecx
	jne .L194537
	mov rbx, rdi
	lea rsi, [rbp - 48]
	push 2
	pop rdx
	lea r14, [rbp - 80]
	mov edi, NATIVE_GET_ENTITY_PROOFS
	mov rcx, r14
	vzeroupper
	call call_native_guarded
	mov eax, dword ptr [r14]
	mov rdx, qword ptr [rip + tornado_effect_state]
	mov ecx, eax
	or eax, 2
	and ecx, 2
	movzx eax, al
	mov dword ptr [rdx + 772], ecx
	mov rcx, qword ptr [rbx]
	mov qword ptr [rdx + 752], rcx
	mov rcx, qword ptr [rbx + 8]
	mov qword ptr [rdx + 760], rcx
	mov dword ptr [rdx + 768], 1
	jmp .L19451e
.L1944c0:
	test ecx, ecx
	je .L194537
	vmovups xmm0, xmmword ptr [rax + 752]
	lea rdi, [rax + 752]
	vmovaps xmmword ptr [rbp - 48], xmm0
	and dword ptr [rax + 768], 0
	vzeroupper
	call get_entity_from_handle
	test rax, rax
	je .L194537
	lea rsi, [rbp - 48]
	push 2
	pop rdx
	lea rbx, [rbp - 80]
	mov edi, NATIVE_GET_ENTITY_PROOFS
	mov rcx, rbx
	call call_native_guarded
	mov rax, qword ptr [rip + tornado_effect_state]
	mov rcx, qword ptr [rbx]
	movsxd rax, dword ptr [rax + 772]
	and ecx, 253
	or rax, rcx
.L19451e:
	lea rsi, [rbp - 48]
	mov qword ptr [rsi + 16], rax
	push 4
	pop rdx
	lea rcx, [rbp - 80]
	mov edi, NATIVE_SET_ENTITY_PROOFS
	call call_native_guarded
.L194537:
	add rsp, 64
	pop rbx
	pop r14
	pop rbp
	vzeroupper
	ret
	.size set_entity_hidden_for_effect, . - set_entity_hidden_for_effect
.endif

// Converts a packed color into four floats with default alpha.
.ifndef FROM_C_unpack_color_to_floats
	.section .text.unpack_color_to_floats,"ax",@progbits
	.globl unpack_color_to_floats
	.type unpack_color_to_floats,@function
unpack_color_to_floats:
	push 32
	pop rax
	vmovss xmm0, dword ptr [rip + int_23fd10]
	vmovss xmm1, dword ptr [rip + int_240644]
	mov rcx, rsi
.L194559:
	cmp rax, 56
	je .L194586
	vmovaps xmm2, xmm0
	test rdi, rdi
	je .L194578
	shrx rdx, rdi, rax
	movzx edx, dl
	vcvtsi2ss xmm2, xmm15, edx
	vmulss xmm2, xmm2, xmm1
.L194578:
	vmovss dword ptr [rcx], xmm2
	add rcx, 4
	add rax, 8
	jmp .L194559
.L194586:
	xor eax, eax
	test rdi, rdi
	lea rcx, [rip + menu_effects_data_2434e8]
	sete al
	vmovss xmm0, dword ptr [rcx + 4*rax]
	vmovss dword ptr [rsi + 12], xmm0
	ret
	.size unpack_color_to_floats, . - unpack_color_to_floats
.endif

// Sets the effect color, starts the particle effect, then resets the color.
.ifndef FROM_C_start_colored_effect
	.section .text.start_colored_effect,"ax",@progbits
	.globl start_colored_effect
	.type start_colored_effect,@function
start_colored_effect:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 104
	vmovss dword ptr [rbp - 48], xmm0
	vxorps xmm0, xmm0, xmm0
	mov qword ptr [rbp - 64], r8
	mov dword ptr [rbp - 44], ecx
	mov qword ptr [rbp - 56], rdx
	mov r12d, esi
	mov r15d, r9d
	mov r13d, edi
	vmovups ymmword ptr [rbp - 96], ymm0
	mov esi, dword ptr [rip + particle_color_choice]
	push 8
	pop rdi
	vzeroupper
	call resolve_effect_color_index
	xor ebx, ebx
	test r13d, r13d
	mov r14d, eax
	cmove ebx, eax
	test ebx, ebx
	jle .L194618
	lea rdx, [rbp - 128]
	mov esi, r15d
	mov edi, ebx
	mov r15, rdx
	call get_effect_color_rgb
	push 3
	pop rdx
	lea rcx, [rbp - 96]
	mov edi, NATIVE_SET_PARTICLE_FX_NON_LOOPED_COLOUR
	mov rsi, r15
	call call_native_guarded
.L194618:
	vmovss xmm0, dword ptr [rbp - 48]
	mov rcx, qword ptr [rbp - 56]
	mov r8d, dword ptr [rbp - 44]
	mov r9, qword ptr [rbp - 64]
	mov edi, r13d
	mov esi, r12d
	mov edx, 2373904949
	mov dword ptr [rsp], r14d
	call start_particle_effect
	mov r14d, eax
	test ebx, ebx
	jle .L194669
	mov eax, 3212836864
	lea rsi, [rbp - 128]
	mov qword ptr [rsi + 16], rax
	mov qword ptr [rsi + 8], rax
	mov qword ptr [rsi], rax
	push 3
	pop rdx
	lea rcx, [rbp - 96]
	mov edi, NATIVE_SET_PARTICLE_FX_NON_LOOPED_COLOUR
	call call_native_guarded
.L194669:
	mov eax, r14d
	add rsp, 104
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size start_colored_effect, . - start_colored_effect
.endif

// Unsure: completes a queued job once the matching game state is reached.
.ifndef FROM_C_finish_pending_effect_job
	.section .text.finish_pending_effect_job,"ax",@progbits
	.globl finish_pending_effect_job
	.type finish_pending_effect_job,@function
finish_pending_effect_job:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, qword ptr [rip + rewind_effect_job_data]
	xor edi, edi
	and dword ptr [rbx + 2949132], 0
	call advance_aligned_offset
	mov eax, dword ptr [rip + rewind_effect_job_state]
	cmp eax, 1
	je .L19adee
	mov eax, dword ptr [rip + rewind_effect_job_state]
	cmp eax, 2
	jne .L19ae01
	cmp dword ptr [rip + integrity_block_frame], 0
	jne .L19adee
	cmp dword ptr [rip + is_menu_shutting_down], 0
	je .L19ae01
.L19adee:
	mov edi, GAME_EBBB860
	call read_game_global_pointer
	cmp rax, qword ptr [rbx + 2949120]
	je .L19ae08
.L19ae01:
	add rsp, 8
	pop rbx
	pop rbp
	ret
.L19ae08:
	mov rdi, rbx
	add rsp, 8
	pop rbx
	pop rbp
	.byte 0xe9,0x64,0x00,0x00,0x00
	.size finish_pending_effect_job, . - finish_pending_effect_job
.endif

// Advances an 8 byte aligned write offset by a size.
.ifndef FROM_C_advance_aligned_offset
	.section .text.advance_aligned_offset,"ax",@progbits
	.globl advance_aligned_offset
	.type advance_aligned_offset,@function
advance_aligned_offset:
	mov eax, dword ptr [rip + aligned_allocation_offset]
	and eax, -8
	lea eax, [rdi + rax + 8]
	mov dword ptr [rip + aligned_allocation_offset], eax
	ret
	.size advance_aligned_offset, . - advance_aligned_offset
.endif

// Atomically clears the job's buffer flags.
.ifndef FROM_C_release_effect_job_buffer
	.section .text.release_effect_job_buffer,"ax",@progbits
	.globl release_effect_job_buffer
	.type release_effect_job_buffer,@function
release_effect_job_buffer:
	mov rax, qword ptr [rdi + 2949120]
	xor edx, edx
	xor ecx, ecx
	xchg qword ptr [rax + 8], rdx
	mov rax, qword ptr [rdi + 2949120]
	xor edx, edx
	xchg byte ptr [rax + 249107], dl
	xchg dword ptr [rip + rewind_effect_job_state], ecx
	ret
	.size release_effect_job_buffer, . - release_effect_job_buffer
.endif

// Resets the particle counters for a new frame.
.ifndef FROM_C_begin_particle_frame
	.section .text.begin_particle_frame,"ax",@progbits
	.globl begin_particle_frame
	.type begin_particle_frame,@function
begin_particle_frame:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov rbx, rdi
	xor edi, edi
	xor r14d, r14d
	call set_particle_render_hook
	and dword ptr [rbx + 196636], 0
	and qword ptr [rbx + 255400], 0
	mov dword ptr [rip + int_2f5b78], r14d
	mov eax, dword ptr [rbx + 196608]
	sub eax, dword ptr [rbx + 196612]
	mov dword ptr [rip + int_2f5b7c], eax
	pop rbx
	pop r14
	pop rbp
	ret
	.size begin_particle_frame, . - begin_particle_frame
.endif

// Installs or removes the particle drawing callback.
.ifndef FROM_C_set_particle_render_hook
	.section .text.set_particle_render_hook,"ax",@progbits
	.globl set_particle_render_hook
	.type set_particle_render_hook,@function
set_particle_render_hook:
	test edi, edi
	je .L19aef7
	mov esi, dword ptr [GAME_EB99614]
	lea rdi, [rip + draw_spawn_particles]
	jmp set_render_callback
.L19aef7:
	mov rax, qword ptr [rip + portal_render_callback]
	lea rcx, [rip + draw_spawn_particles]
	cmp rax, rcx
	je clear_render_callback
	ret
	.size set_particle_render_hook, . - set_particle_render_hook
.endif

// Unsure: simulates and draws the menu's lit ember and ash particles.
.ifndef FROM_C_draw_spawn_particles
	.section .text.draw_spawn_particles,"ax",@progbits
	.globl draw_spawn_particles
	.type draw_spawn_particles,@function
draw_spawn_particles:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 680
	mov qword ptr [rbp - 648], rdi
	vmovss xmm2, dword ptr [rip + int_23fd10]
	lea rsi, [rbp - 460]
	mov edi, GAME_DC269A0
	vmovss xmm0, dword ptr [GAME_DB9B164]
	vcmpltss xmm1, xmm0, dword ptr [rip + int_240554]
	vblendvps xmm1, xmm2, xmm0, xmm1
	vcmpltss xmm0, xmm2, xmm0
	vblendvps xmm0, xmm2, xmm1, xmm0
	vmovaps xmmword ptr [rbp - 80], xmm0
	call unpack_packed_position
	call get_scene_light_level
	mov edi, dword ptr [rip + sky_exposure_bits]
	call apply_exposure_bits
	vmovss xmm1, dword ptr [rip + int_24099c]
	vmovss xmm4, dword ptr [rip + int_23fd10]
	vsqrtss xmm2, xmm0, xmm0
	xor ecx, ecx
	lea r12, [rbp - 124]
	vfmadd213ss xmm1, xmm0, xmm4
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x71,0x99,0x15,0x9d,0x58,0x0a,0x00
.else
	.byte 0xc4,0xe2,0x71,0x99,0x15,0xde,0x58,0x0a,0x00
.endif
	vmovss xmm1, dword ptr [rip + int_240864]
	vmulss xmm3, xmm2, dword ptr [rip + menu_effects_int_2400e8]
	vmovaps xmm2, xmmword ptr [rbp - 80]
	vfmadd213ss xmm1, xmm2, xmm4
	mov eax, dword ptr [rip + menu_effects_int_2cb73c]
	mov r15, qword ptr [rip + spawn_particle_data]
	vmovss dword ptr [rbp - 500], xmm3
	and dword ptr [r15 + 255408], 0
	mov qword ptr [rbp - 56], r15
	vmulss xmm1, xmm2, xmm1
	vcvtsi2ss xmm2, xmm15, rax
	vmulss xmm2, xmm2, dword ptr [rip + int_2403c8]
	lea rax, [r15 + 196648]
	mov qword ptr [rbp - 296], rax
	vmulss xmm2, xmm0, xmm2
	vmaxss xmm0, xmm1, xmm3
	vdivss xmm1, xmm3, xmm0
	vmovss dword ptr [rbp - 496], xmm0
	vdivss xmm0, xmm2, xmm0
	vmovss dword ptr [rbp - 492], xmm2
	vmulss xmm0, xmm0, dword ptr [rip + int_2402c8]
	vmovss dword ptr [rbp - 248], xmm1
	vmovss dword ptr [rbp - 288], xmm0
.L19b035:
	movsxd rax, dword ptr [r15 + 255400]
	cmp rcx, rax
	jge .L19b58b
	mov rdi, qword ptr [rbp - 296]
	mov rax, rcx
	lea r13, [rbp - 432]
	mov qword ptr [rbp - 320], rcx
	shl rax, 4
	mov rcx, r13
	mov ebx, dword ptr [rdi + rax]
	lea rdx, [rdi + rax]
	mov qword ptr [rbp - 80], rdx
	shl rbx, 6
	lea rdx, [r15 + rbx]
	mov qword ptr [rbp - 112], rdx
	lea rdx, [r15 + rbx + 24]
	imul esi, dword ptr [rdx + 24], 2654435761
	mov dword ptr [rbp - 124], esi
	mov dword ptr [rbp - 160], esi
	mov esi, dword ptr [rdi + rax + 4]
	mov rdi, r15
	call follow_anchor_point
	lea r15, [r15 + rbx + 36]
	mov rdi, r13
	mov rsi, r15
	call get_vector_distance
	xor eax, eax
.L19b0ae:
	cmp rax, 12
	je .L19b0f9
	vmovss xmm1, dword ptr [r15 + rax]
	vmovss xmm2, dword ptr [rbp + rax - 432]
	vmovss xmm4, dword ptr [rbp + rax - 460]
	vsubss xmm3, xmm1, xmm2
	vsubss xmm1, xmm1, xmm4
	vsubss xmm2, xmm2, xmm4
	vmovss dword ptr [rbp + rax - 560], xmm3
	vmovss dword ptr [rbp + rax - 224], xmm1
	vmovss dword ptr [rbp + rax - 432], xmm2
	add rax, 4
	jmp .L19b0ae
.L19b0f9:
	vminss xmm0, xmm0, dword ptr [rip + int_240580]
	lea rdi, [rbp - 560]
	lea rsi, [rip + menu_effects_data_27e4ac]
	vmovss dword ptr [rbp - 96], xmm0
	call normalize_vector_192282
	mov rax, qword ptr [rbp - 80]
	vmovss xmm0, dword ptr [rax + 8]
	vmovss xmm1, dword ptr [rax + 12]
	vucomiss xmm0, xmm1
	jae .L19b19a
	vmovss xmm6, dword ptr [rbp - 96]
	vmovss xmm3, dword ptr [rip + int_23fc10]
	vbroadcastss xmm4, dword ptr [rip + int_23ffdc]
	vmulss xmm2, xmm6, dword ptr [rip + int_240568]
	vminss xmm3, xmm3, xmm2
	vcmpltss xmm2, xmm2, dword ptr [rip + int_23ffdc]
	vblendvps xmm2, xmm3, xmm4, xmm2
	vmovss xmm3, dword ptr [rip + int_240400]
	vxorps xmm4, xmm4, xmm4
	vaddss xmm5, xmm0, xmm3
	vucomiss xmm5, xmm4
	vmovss dword ptr [rbp - 48], xmm5
	jbe .L19b43c
	vmulss xmm0, xmm6, xmm5
	vaddss xmm1, xmm1, xmm3
	vdivss xmm0, xmm0, xmm1
	vaddss xmm1, xmm2, xmm0
	vmovss dword ptr [rbp - 192], xmm1
	jmp .L19b454
.L19b19a:
	mov rcx, qword ptr [rbp - 112]
	vsubss xmm1, xmm0, xmm1
	xor r14d, r14d
	mov ebx, 0
	vmovss dword ptr [rbp - 96], xmm1
	mov al, byte ptr [rcx + 60]
	dec al
	cmp al, 1
	ja .L19b20b
	cmp byte ptr [rcx + 61], 0
	push 26
	pop rbx
	push 7
	pop rax
	vmovss xmm0, dword ptr [rip + int_240af0]
	cmove ebx, eax
	vucomiss xmm0, xmm1
	jbe .L19b20b
	vdivss xmm0, xmm1, dword ptr [rip + int_240528]
	vmovss xmm1, dword ptr [rip + int_23fd10]
	mov rdi, qword ptr [rbp - 56]
	lea rsi, [rbp - 224]
	lea rdx, [rip + menu_effects_data_27e4a0]
	vaddss xmm1, xmm0, xmm1
	vmovss xmm0, dword ptr [rip + int_2405e4]
	call add_particle_simple
	vmovss xmm1, dword ptr [rbp - 96]
.L19b20b:
	vmovss xmm2, dword ptr [rip + int_23ffcc]
	vmovss xmm3, dword ptr [rip + int_23fd10]
	vaddss xmm0, xmm1, dword ptr [rip + menu_effects_int_24074c]
	vfmadd213ss xmm2, xmm1, xmm3
	vmulss xmm1, xmm1, dword ptr [rip + menu_effects_int_23ffbc]
	vmovss dword ptr [rbp - 192], xmm0
	vmovss dword ptr [rbp - 272], xmm2
	vmovss dword ptr [rbp - 336], xmm1
.L19b248:
	cmp r14d, ebx
	je .L19b578
	mov rdi, r12
	call random_signed_float
	mov rdi, r12
	vmovss dword ptr [rbp - 80], xmm0
	call random_signed_float
	mov rdi, r12
	vmovss dword ptr [rbp - 112], xmm0
	call random_signed_float
	xor r13d, r13d
	vmovss dword ptr [rbp - 48], xmm0
.L19b27b:
	cmp r13, 3
	je .L19b2b3
	mov rdi, r12
	call random_signed_float
	vmovss xmm1, dword ptr [rip + int_23ff74]
	vmulss xmm1, xmm1, dword ptr [rbp + 4*r13 - 560]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x79,0xb9,0x0d,0x78,0x4a,0x0a,0x00
.else
	.byte 0xc4,0xe2,0x79,0xb9,0x0d,0xc1,0x4a,0x0a,0x00
.endif
	vmovss dword ptr [rbp + 4*r13 - 640], xmm1
	inc r13
	jmp .L19b27b
.L19b2b3:
	vmovss xmm0, dword ptr [rip + int_24099c]
	vmovss xmm1, dword ptr [rbp - 112]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x79,0x99,0x0d,0x17,0x55,0x0a,0x00
.else
	.byte 0xc4,0xe2,0x79,0x99,0x0d,0x58,0x55,0x0a,0x00
.endif
	vmulss xmm0, xmm1, dword ptr [rip + int_240800]
	vmovss xmm1, dword ptr [rbp - 96]
	vdivss xmm0, xmm1, xmm0
	vmovss xmm1, dword ptr [rip + int_23fd10]
	vaddss xmm1, xmm0, xmm1
	vxorps xmm0, xmm0, xmm0
	vucomiss xmm0, xmm1
	jae .L19b434
	vmovss xmm0, dword ptr [rbp - 192]
	vmovss xmm2, dword ptr [rbp - 48]
	vmovss xmm3, dword ptr [rbp - 80]
	mov r15, r12
	mov r12d, ebx
	lea rbx, [rbp - 640]
	lea rsi, [rip + menu_effects_data_27e4ac]
	vmovss dword ptr [rbp - 160], xmm1
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x79,0x99,0x15,0x9d,0x55,0x0a,0x00
.else
	.byte 0xc4,0xe2,0x79,0x99,0x15,0xde,0x55,0x0a,0x00
.endif
	vmovss xmm0, dword ptr [rip + int_23fee0]
	mov rdi, rbx
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x79,0x99,0x1d,0x95,0x52,0x0a,0x00
.else
	.byte 0xc4,0xe2,0x79,0x99,0x1d,0xda,0x52,0x0a,0x00
.endif
	vxorps xmm0, xmm0, xmm0
	vmaxss xmm0, xmm2, xmm0
	vmovss dword ptr [rbp - 80], xmm3
	vmovss dword ptr [rbp - 112], xmm0
	call normalize_vector_192282
	vmovss xmm0, dword ptr [rbp - 80]
	mov dword ptr [rbp - 48], r14d
	lea r14, [rbp - 224]
	lea r13, [rbp - 144]
	mov rsi, rbx
	vmulss xmm0, xmm0, dword ptr [rbp - 96]
	mov rdi, r14
	mov rdx, r13
	vdivss xmm0, xmm0, dword ptr [rbp - 272]
	call add_scaled_vector
	vmovss xmm3, dword ptr [rbp - 112]
	vmovss xmm1, dword ptr [rip + int_23ffcc]
	vmovss xmm2, dword ptr [rip + int_23fd10]
	mov rdi, r14
	lea r14, [rbp - 352]
	mov rsi, rbx
	mov ebx, r12d
	mov r12, r15
	vmulss xmm0, xmm3, dword ptr [rbp - 80]
	mov rdx, r14
	vfmadd213ss xmm1, xmm3, xmm2
	vdivss xmm0, xmm0, xmm1
	call add_scaled_vector
	vmovss xmm0, dword ptr [rbp - 136]
	vmovss xmm1, dword ptr [rbp - 336]
	vmovss xmm2, dword ptr [rbp - 160]
	mov rdx, r14
	mov r14d, dword ptr [rbp - 48]
	mov rdi, qword ptr [rbp - 56]
	vxorps xmm3, xmm3, xmm3
	mov rsi, r13
	lea rcx, [rip + menu_effects_data_27e4a0]
	vfmadd231ss xmm0, xmm1, dword ptr [rbp - 96]
	vmovss xmm1, dword ptr [rbp - 112]
	vmovss dword ptr [rbp - 136], xmm0
	vmulss xmm0, xmm1, dword ptr [rip + menu_effects_int_23ffbc]
	vfmadd213ss xmm0, xmm1, dword ptr [rbp - 344]
	vxorps xmm1, xmm1, xmm1
	vmovss dword ptr [rbp - 344], xmm0
	vxorps xmm0, xmm0, xmm0
	push 4
	pop r8
	call add_particle_with_life
.L19b434:
	inc r14d
	jmp .L19b248
.L19b43c:
	vmulss xmm0, xmm2, xmm0
	vdivss xmm0, xmm0, dword ptr [rip + int_2405e4]
	vmovss dword ptr [rbp - 192], xmm0
	vxorps xmm0, xmm0, xmm0
.L19b454:
	mov r14, qword ptr [rbp - 56]
	lea rbx, [rbp - 432]
	lea r15, [rbp - 560]
	lea r13, [rbp - 144]
	mov rdi, rbx
	mov rsi, r15
	mov rdx, r13
	call add_scaled_vector
	vmovss xmm0, dword ptr [rbp - 192]
	mov rdi, rbx
	lea rbx, [rbp - 352]
	mov rsi, r15
	vminss xmm0, xmm0, dword ptr [rbp - 96]
	mov rdx, rbx
	call add_scaled_vector
	vmovss xmm1, dword ptr [rip + menu_effects_int_240a2c]
	vmovss xmm0, dword ptr [rip + menu_effects_int_240294]
	vmovss xmm2, dword ptr [rip + int_23ff64]
	vxorps xmm3, xmm3, xmm3
	mov rdi, r14
	mov rsi, r13
	mov rdx, rbx
	lea rcx, [rip + menu_effects_data_27e494]
	push 2
	pop r8
	call add_particle_with_life
	vmovss xmm1, dword ptr [rbp - 48]
	vxorps xmm0, xmm0, xmm0
	vucomiss xmm1, xmm0
	vmovss xmm1, dword ptr [rip + int_24099c]
	ja .L19b502
	mov rax, qword ptr [rbp - 80]
	vmovss xmm0, dword ptr [rip + int_24099c]
	vmulss xmm0, xmm0, dword ptr [rax + 8]
	vdivss xmm1, xmm0, dword ptr [rip + int_2405e4]
.L19b502:
	vmovss xmm0, dword ptr [rip + int_240a94]
	mov rdi, r14
	lea rsi, [rbp - 144]
	lea rdx, [rip + menu_effects_data_27e494]
	call add_particle_simple
	vxorps xmm0, xmm0, xmm0
	vucomiss xmm0, dword ptr [rbp - 48]
	vmovss xmm1, dword ptr [rip + int_240400]
	jb .L19b578
	mov rax, qword ptr [rbp - 112]
	cmp byte ptr [rax + 61], 0
	je .L19b578
	mov rax, qword ptr [rbp - 80]
	mov rdi, qword ptr [rbp - 56]
	mov ecx, dword ptr [rbp - 160]
	lea rsi, [rbp - 432]
	lea rdx, [rbp - 560]
	vmovss xmm0, dword ptr [rax + 8]
	vdivss xmm0, xmm0, xmm1
	vmovss xmm1, dword ptr [rip + int_23fd10]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x71,0x99,0x05,0x29,0x54,0x0a,0x00
.else
	.byte 0xc4,0xe2,0x71,0x99,0x05,0x6a,0x54,0x0a,0x00
.endif
	call emit_spark_burst
.L19b578:
	mov rcx, qword ptr [rbp - 320]
	mov r15, qword ptr [rbp - 56]
	inc rcx
	jmp .L19b035
.L19b58b:
	vmovss xmm1, dword ptr [rip + int_240138]
	mov rax, qword ptr [r15 + 255424]
	vmulss xmm0, xmm1, dword ptr [rbp - 288]
	mov qword ptr [rbp - 280], rax
	mov rax, qword ptr [rip + spawn_particle_data]
	vmovss dword ptr [rbp - 352], xmm0
	vmovss dword ptr [rbp - 348], xmm0
	vmovss dword ptr [rbp - 344], xmm0
	mov r14d, dword ptr [rax + 375688]
	cmp r14d, 64
	push 64
	pop r15
	vmulss xmm0, xmm1, dword ptr [rbp - 248]
	cmovb r15d, r14d
	lea rcx, [rax + 373128]
	add rax, 373136
	lea r13, [rbp - 576]
	mov qword ptr [rbp - 448], rcx
	mov qword ptr [rbp - 712], rax
	lea eax, [r14 + 63]
	xor ecx, ecx
	mov dword ptr [rbp - 504], r15d
	mov dword ptr [rbp - 164], eax
	vmovss dword ptr [rbp - 488], xmm0
.L19b620:
	mov qword ptr [rbp - 368], rcx
	cmp ecx, r15d
	je .L19c6b4
	dec r14d
	mov rsi, qword ptr [rbp - 280]
	mov eax, r14d
	and eax, 63
	imul rbx, rax, 40
	add rbx, qword ptr [rbp - 448]
	mov rdi, rbx
	call get_effect_age_scaled
	vucomiss xmm0, dword ptr [rip + int_23ff68]
	jae .L19c6b4
	vmovaps xmm2, xmm0
	vxorps xmm0, xmm0, xmm0
	vucomiss xmm2, xmm0
	jb .L19c698
	mov al, byte ptr [rbx + 36]
	mov byte ptr [rbp - 248], al
	test al, al
	je .L19c698
	imul ecx, dword ptr [rbx + 28], 2654435761
	movzx eax, byte ptr [rbp - 164]
	lea rdx, [rbp - 560]
	xor esi, esi
	add ecx, dword ptr [rbx]
	and eax, 63
	imul rax, rax, 40
	add rax, qword ptr [rbp - 712]
	mov dword ptr [rbp - 576], ecx
	vmovss xmm0, dword ptr [rbx + 20]
	mov ecx, dword ptr [rbx + 32]
	vmovss dword ptr [rbp - 48], xmm0
	vxorps xmm0, xmm0, xmm0
.L19b6c2:
	cmp rsi, 24
	je .L19b703
	shrx r8d, ecx, esi
	xor edi, edi
	cmp rsi, 8
	movzx r8d, r8b
	sete dil
	add rsi, 8
	vcvtsi2ss xmm1, xmm15, r8d
	vdivss xmm1, xmm1, dword ptr [rip + int_240660]
	lea r8, [rip + menu_effects_data_242da8]
	vfmadd231ss xmm0, xmm1, dword ptr [r8 + 4*rdi]
	vmovss dword ptr [rdx], xmm1
	add rdx, 4
	jmp .L19b6c2
.L19b703:
	xor edx, edx
.L19b705:
	cmp rdx, 12
	je .L19b738
	vmovss xmm1, dword ptr [rbp + rdx - 560]
	lea rsi, [rip + menu_effects_data_27e524]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x79,0x99,0x0d,0xb0,0x4c,0x0a,0x00
.else
	.byte 0xc4,0xe2,0x79,0x99,0x0d,0xf5,0x4c,0x0a,0x00
.endif
	vmulss xmm1, xmm1, dword ptr [rdx + rsi]
	vmovss dword ptr [rbp + rdx - 560], xmm1
	add rdx, 4
	jmp .L19b705
.L19b738:
	xor edx, edx
.L19b73a:
	cmp rdx, 3
	je .L19b75c
	vmovss xmm0, dword ptr [rax + 4*rdx]
	vsubss xmm0, xmm0, dword ptr [rbp + 4*rdx - 460]
	vmovss dword ptr [rbp + 4*rdx - 640], xmm0
	inc rdx
	jmp .L19b73a
.L19b75c:
	vmovss xmm0, dword ptr [rip + int_23fd98]
	vmovss xmm1, dword ptr [rbp - 48]
	vmovss xmm3, dword ptr [rip + int_23fd10]
	cmp byte ptr [rbp - 248], 1
	lea rdi, [rbp - 640]
	lea rsi, [rip + menu_effects_data_27e530]
	mov qword ptr [rbp - 480], r14
	vmovss dword ptr [rbp - 96], xmm2
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x79,0x99,0x0d,0xdd,0x4f,0x0a,0x00
.else
	.byte 0xc4,0xe2,0x79,0x99,0x0d,0x1e,0x50,0x0a,0x00
.endif
	vmovss xmm0, dword ptr [rip + int_23ff68]
	sete al
	cmp ecx, 2
	setae r15b
	and r15b, al
	vsubss xmm0, xmm0, xmm2
	vmulss xmm0, xmm0, dword ptr [rip + int_2407dc]
	vmovss dword ptr [rbp - 48], xmm1
	vminss xmm0, xmm0, xmm3
	vmovss dword ptr [rbp - 440], xmm0
	call get_vector_distance
	vmovss dword ptr [rbp - 360], xmm0
	vucomiss xmm0, dword ptr [rip + int_2403cc]
	vmovss xmm0, dword ptr [rbp - 632]
	vmovss dword ptr [rbp - 296], xmm0
	vsubss xmm0, xmm0, dword ptr [rbx + 24]
	vmovss dword ptr [rbp - 80], xmm0
	mov eax, dword ptr [rip + menu_effects_int_2cb740]
	mov dword ptr [rbp - 472], eax
	push 9
	pop r14
	push 3
	pop rax
	vmovss xmm3, dword ptr [rip + int_23fd10]
	vmovss xmm0, dword ptr [rbp - 96]
	vmovsd xmm1, qword ptr [rbp - 640]
	cmova r14d, eax
	mov byte ptr [rbp - 288], r15b
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x79,0xb9,0x1d,0x9c,0x4d,0x0a,0x00
.else
	.byte 0xc4,0xe2,0x79,0xb9,0x1d,0xe1,0x4d,0x0a,0x00
.endif
	vdivss xmm0, xmm0, dword ptr [rip + int_2400cc]
	vmovaps xmmword ptr [rbp - 112], xmm1
	vmulss xmm0, xmm0, dword ptr [rip + int_240138]
	vmovaps xmmword ptr [rbp - 704], xmm3
	cmp r15b, 1
	jne .L19ba1d
	vmovss xmm2, dword ptr [rip + int_23fd10]
	xor r15d, r15d
	vdivss xmm1, xmm2, xmm3
	vsubss xmm1, xmm2, xmm1
	vbroadcastss xmm2, dword ptr [rip + int_240138]
	vmovss dword ptr [rbp - 320], xmm1
	vmovss xmm1, dword ptr [rbp - 96]
	vcmpltss xmm1, xmm1, dword ptr [rip + int_2400cc]
	vblendvps xmm0, xmm2, xmm0, xmm1
	vmulss xmm0, xmm0, dword ptr [rbp - 440]
	vmovss dword ptr [rbp - 240], xmm0
.L19b8a7:
	cmp r14d, r15d
	je .L19ba1d
	mov rdi, r13
	call random_signed_float
	mov rdi, r13
	vmovaps xmmword ptr [rbp - 192], xmm0
	call random_signed_float
	mov rdi, r13
	vmovaps xmmword ptr [rbp - 272], xmm0
	call random_signed_float
	mov rdi, r13
	vmovss dword ptr [rbp - 160], xmm0
	call random_signed_float
	mov rdi, r13
	vmovss dword ptr [rbp - 336], xmm0
	call random_signed_float
	mov rdi, r13
	call random_signed_float
	vmovaps xmm3, xmmword ptr [rbp - 272]
	vmovaps xmm2, xmmword ptr [rbp - 192]
	vmovss xmm4, dword ptr [rip + int_24099c]
	vmovss xmm6, dword ptr [rbp - 336]
	vmovss xmm5, dword ptr [rbp - 48]
	vmovss xmm7, dword ptr [rbp - 160]
	mov dword ptr [rbp - 124], 1065353216
	mov eax, r15d
	xor ecx, ecx
	mov rdi, qword ptr [rbp - 56]
	lea rdx, [rbp - 224]
	lea r8, [rbp - 560]
	and eax, 3
	vmulss xmm1, xmm3, xmm3
	vfmadd231ss xmm1, xmm2, xmm2
	vinsertps xmm2, xmm2, xmm3, 16
	vmovaps xmm3, xmm4
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x49,0xa9,0x1d,0xf2,0x46,0x0a,0x00
.else
	.byte 0xc4,0xe2,0x49,0xa9,0x1d,0x37,0x47,0x0a,0x00
.endif
	vsqrtss xmm1, xmm1, xmm1
	vmulss xmm3, xmm5, xmm3
	vmulss xmm3, xmm3, dword ptr [rbp - 320]
	vaddss xmm1, xmm1, dword ptr [rip + int_2403c8]
	vmulss xmm3, xmm3, dword ptr [rip + int_23ff68]
	vbroadcastss xmm1, xmm1
	vbroadcastss xmm3, xmm3
	vmulps xmm2, xmm2, xmm3
	vmovss xmm3, dword ptr [rip + int_2407e0]
	vdivps xmm2, xmm2, xmm1
	vmovss xmm1, dword ptr [rip + int_240244]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x71,0x99,0x3d,0x5f,0x50,0x0a,0x00
.else
	.byte 0xc4,0xe2,0x71,0x99,0x3d,0xa0,0x50,0x0a,0x00
.endif
	vaddps xmm2, xmm2, xmmword ptr [rbp - 112]
	vmulss xmm0, xmm0, xmm3
	vfmadd231ss xmm7, xmm3, dword ptr [rbp - 96]
	vmovss dword ptr [rbp - 120], xmm0
	vmovlps qword ptr [rbp - 224], xmm2
	vmovaps xmm2, xmm4
	vmulss xmm1, xmm5, xmm7
	vfmadd213ss xmm2, xmm1, dword ptr [rbp - 80]
	vmovaps xmm0, xmm1
	vmovss xmm1, dword ptr [rbp - 240]
	vmovss dword ptr [rbp - 216], xmm2
	vxorps xmm2, xmm2, xmm2
	vucomiss xmm6, xmm2
	vmovaps xmm2, xmm1
	seta cl
	shl ecx, 5
	lea esi, [rax + rcx + 8]
	mov rcx, r12
	push 32
	pop r9
	call add_directed_particle
	inc r15d
	jmp .L19b8a7
.L19ba1d:
	vmovss xmm0, dword ptr [rbp - 360]
	xor eax, eax
	vmovss xmm1, dword ptr [rbp - 96]
	vmovss xmm2, dword ptr [rbp - 48]
	vucomiss xmm0, dword ptr [rip + int_2403cc]
	vmovss xmm0, dword ptr [rip + int_23fd10]
	vmulss xmm2, xmm2, dword ptr [rip + int_24091c]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x71,0xb9,0x05,0x22,0x43,0x0a,0x00
.else
	.byte 0xc4,0xe2,0x71,0xb9,0x05,0x6b,0x43,0x0a,0x00
.endif
	seta cl
	vucomiss xmm1, dword ptr [rip + int_2400cc]
	vmovss dword ptr [rbp - 240], xmm2
	vmovaps xmmword ptr [rbp - 688], xmm0
	vmulss xmm0, xmm1, dword ptr [rip + int_24080c]
	vmovss dword ptr [rbp - 508], xmm0
	vmovss xmm0, dword ptr [rip + int_24099c]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x71,0xa9,0x05,0xd6,0x44,0x0a,0x00
.else
	.byte 0xc4,0xe2,0x71,0xa9,0x05,0x1b,0x45,0x0a,0x00
.endif
	vmovss dword ptr [rbp - 320], xmm0
	vaddss xmm0, xmm1, dword ptr [rip + int_23feb0]
	vcmpltss xmm1, xmm1, dword ptr [rip + int_240980]
	vdivss xmm0, xmm0, dword ptr [rip + int_2408f8]
	jbe .L19bc9c
	vbroadcastss xmm3, dword ptr [rip + int_23fd10]
	vmovshdup xmm2, xmmword ptr [rbp - 112]
	mov al, cl
	xor r15d, r15d
	lea eax, [rax + rax + 1]
	mov dword ptr [rbp - 376], eax
	vblendvps xmm0, xmm3, xmm0, xmm1
	vmulss xmm0, xmm0, dword ptr [rbp - 440]
	vmovaps xmmword ptr [rbp - 592], xmm2
	vmovss dword ptr [rbp - 232], xmm0
.L19baf0:
	xor ecx, ecx
	cmp byte ptr [rbp - 248], 1
	mov r14b, byte ptr [rbx + 38]
	movzx edx, byte ptr [rbp - 288]
	sete cl
	xor eax, eax
	test r14b, r14b
	setne al
	cmove ecx, edx
	xor edx, edx
	lea eax, [rax + 4*rax + 3]
	div dword ptr [rbp - 376]
	cmp r15d, eax
	jae .L19bc9c
	test cl, cl
	je .L19bc9c
	mov rdi, r13
	call random_signed_float
	mov rdi, r13
	vmovss dword ptr [rbp - 272], xmm0
	call random_signed_float
	mov rdi, r13
	vmovss dword ptr [rbp - 192], xmm0
	call random_signed_float
	mov rdi, r13
	vmovss dword ptr [rbp - 160], xmm0
	call random_signed_float
	mov rdi, r13
	vmovss dword ptr [rbp - 336], xmm0
	call random_signed_float
	mov rdi, r13
	vmovss dword ptr [rbp - 124], xmm0
	call random_signed_float
	vmovss dword ptr [rbp - 120], xmm0
	vmovss xmm0, dword ptr [rbp - 240]
	vmovss xmm1, dword ptr [rbp - 272]
	vmovss xmm4, dword ptr [rbp - 160]
	vmovss xmm2, dword ptr [rbp - 48]
	vmovss xmm3, dword ptr [rbp - 336]
	xor eax, eax
	test r14b, r14b
	lea r8, [rip + menu_effects_data_27e518]
	lea rcx, [rbp - 560]
	mov rdi, qword ptr [rbp - 56]
	vfmadd213ss xmm1, xmm0, dword ptr [rbp - 112]
	sete al
	cmove r8, rcx
	lea rcx, [rip + menu_effects_data_244270]
	xor edx, edx
	shl eax, 2
	vmovss dword ptr [rbp - 224], xmm1
	vmovss xmm1, dword ptr [rbp - 192]
	vfmadd213ss xmm1, xmm0, dword ptr [rbp - 592]
	vmovss xmm0, dword ptr [rip + int_240234]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x61,0xa9,0x05,0xb8,0x4c,0x0a,0x00
.else
	.byte 0xc4,0xe2,0x61,0xa9,0x05,0xf9,0x4c,0x0a,0x00
.endif
	vmovss dword ptr [rbp - 220], xmm1
	vmovss xmm1, dword ptr [rip + int_240568]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x71,0xa9,0x25,0x17,0x45,0x0a,0x00
.else
	.byte 0xc4,0xe2,0x71,0xa9,0x25,0x5c,0x45,0x0a,0x00
.endif
	vmovss xmm1, dword ptr [rbp - 96]
	vmulss xmm0, xmm2, xmm0
	vmulss xmm0, xmm0, dword ptr [rbp - 320]
	vfmadd213ss xmm4, xmm2, dword ptr [rbp - 296]
	vfmadd231ss xmm4, xmm1, dword ptr [rax + rcx]
	vmovss xmm1, dword ptr [rbp - 232]
	lea rcx, [rip + menu_effects_data_243a60]
	vmulss xmm2, xmm1, dword ptr [rax + rcx]
	mov ecx, r15d
	and ecx, 3
	vxorps xmm1, xmm1, xmm1
	vucomiss xmm3, xmm1
	seta dl
	vmovss dword ptr [rbp - 216], xmm4
	shl edx, 5
	lea esi, [rcx + rdx + 8]
	lea rcx, [rip + data_242ee0]
	lea rdx, [rbp - 224]
	vmulss xmm1, xmm2, dword ptr [rax + rcx]
	mov rcx, r12
	push 32
	pop r9
	call add_directed_particle
	inc r15d
	jmp .L19baf0
.L19bc9c:
	vmovss xmm2, dword ptr [rbp - 96]
	vmovss xmm3, dword ptr [rbp - 508]
	vmovss xmm1, dword ptr [rip + int_23fd10]
	vfmadd213ss xmm3, xmm2, dword ptr [rbp - 688]
	vdivss xmm0, xmm1, xmm3
	vsubss xmm0, xmm1, xmm0
	vmovss xmm1, dword ptr [rbp - 360]
	vucomiss xmm1, dword ptr [rip + int_2403cc]
	push 16
	pop r14
	push 5
	pop rax
	cmova r14d, eax
	mov eax, dword ptr [rbp - 472]
	vmulss xmm2, xmm2, dword ptr [rip + int_23fd1c]
	cmp byte ptr [rbp - 248], 1
	vcvtsi2ss xmm1, xmm15, rax
	vmulss xmm1, xmm1, dword ptr [rip + int_2403c8]
	vmovss dword ptr [rbp - 592], xmm2
	vmovss dword ptr [rbp - 376], xmm1
	vmovss xmm1, dword ptr [rip + int_2403d4]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x79,0xa9,0x0d,0x48,0x48,0x0a,0x00
.else
	.byte 0xc4,0xe2,0x79,0xa9,0x0d,0x8d,0x48,0x0a,0x00
.endif
	vmovss dword ptr [rbp - 240], xmm1
	vmovss xmm1, dword ptr [rbp - 48]
	vmulss xmm1, xmm1, dword ptr [rip + int_240aec]
	jne .L19c026
	vmulss xmm0, xmm0, xmm1
	xor r15d, r15d
	vmovss dword ptr [rbp - 232], xmm0
.L19bd4a:
	cmp r14d, r15d
	je .L19c026
	mov rdi, r13
	call random_signed_float
	mov rdi, r13
	vmovaps xmmword ptr [rbp - 336], xmm0
	call random_signed_float
	mov rdi, r13
	vmovaps xmmword ptr [rbp - 320], xmm0
	call random_signed_float
	mov rdi, r13
	vmovaps xmmword ptr [rbp - 160], xmm0
	call random_signed_float
	mov rdi, r13
	vmovaps xmmword ptr [rbp - 192], xmm0
	call random_signed_float
	mov rdi, r13
	vmovss dword ptr [rbp - 272], xmm0
	call random_signed_float
	vmovaps xmm5, xmmword ptr [rbp - 192]
	vmovss xmm1, dword ptr [rip + int_2400e0]
	vmovss xmm7, dword ptr [rbp - 96]
	vmovaps xmm11, xmmword ptr [rbp - 160]
	vmovss xmm2, dword ptr [rip + int_2402c0]
	vmovss xmm3, dword ptr [rbp - 240]
	vmovss xmm4, dword ptr [rip + int_23fd10]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x51,0xa9,0x0d,0x4f,0x43,0x0a,0x00
.else
	.byte 0xc4,0xe2,0x51,0xa9,0x0d,0x94,0x43,0x0a,0x00
.endif
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x21,0xa9,0x15,0x9e,0x44,0x0a,0x00
.else
	.byte 0xc4,0xe2,0x21,0xa9,0x15,0xe3,0x44,0x0a,0x00
.endif
	vdivss xmm1, xmm7, xmm1
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x71,0xb9,0x1d,0x35,0x44,0x0a,0x00
.else
	.byte 0xc4,0xe2,0x71,0xb9,0x1d,0x7a,0x44,0x0a,0x00
.endif
	vucomiss xmm1, xmm4
	jae .L19c01e
	vmulss xmm2, xmm2, dword ptr [rbp - 48]
	vmovaps xmm10, xmmword ptr [rbp - 320]
	vmovaps xmm9, xmmword ptr [rbp - 336]
	vbroadcastss xmm6, dword ptr [rip + int_240984]
	vmovss xmm4, dword ptr [rip + int_240568]
	vmulss xmm8, xmm2, xmm3
	vmulss xmm2, xmm10, xmm10
	vandps xmm3, xmm5, xmm6
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x59,0x99,0x1d,0xf3,0x42,0x0a,0x00
.else
	.byte 0xc4,0xe2,0x59,0x99,0x1d,0x38,0x43,0x0a,0x00
.endif
	vinsertps xmm4, xmm9, xmm10, 16
	vfmadd231ss xmm2, xmm9, xmm9
	vmulss xmm3, xmm3, dword ptr [rbp - 232]
	vfmadd231ss xmm2, xmm11, xmm11
	vsqrtss xmm2, xmm2, xmm2
	vbroadcastss xmm5, xmm3
	vmulps xmm4, xmm4, xmm5
	vaddss xmm2, xmm2, dword ptr [rip + int_2403c8]
	vbroadcastss xmm5, xmm2
	vdivps xmm4, xmm4, xmm5
	vmovaps xmm5, xmm9
	vaddps xmm4, xmm4, xmmword ptr [rbp - 112]
	vmovlps qword ptr [rbp - 224], xmm4
	vandps xmm4, xmm11, xmm6
	vxorps xmm6, xmm6, xmm6
	vmulss xmm3, xmm4, xmm3
	vmovaps xmm4, xmm10
	vdivss xmm2, xmm3, xmm2
	vmovss xmm3, dword ptr [rbp - 296]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x39,0xb9,0x1d,0xb3,0x40,0x0a,0x00
.else
	.byte 0xc4,0xe2,0x39,0xb9,0x1d,0xf8,0x40,0x0a,0x00
.endif
	vaddss xmm2, xmm3, xmm2
	vfmadd231ss xmm2, xmm7, dword ptr [rbp - 592]
	vmovss xmm3, dword ptr [rip + int_24091c]
	vucomiss xmm3, xmm1
	vmovss dword ptr [rbp - 216], xmm2
	ja .L19bef6
	vaddss xmm2, xmm1, dword ptr [rip + int_2403ec]
	vucomiss xmm1, dword ptr [rip + int_24099c]
	vmulss xmm6, xmm2, dword ptr [rip + int_24033c]
	jbe .L19bef6
	vmovss xmm6, dword ptr [rip + int_23fd10]
.L19bef6:
	vmulss xmm2, xmm4, xmm0
	vxorps xmm3, xmm3, xmm3
	xor ebx, ebx
	vucomiss xmm5, xmm3
	vaddss xmm2, xmm2, xmm2
	vfmadd213ss xmm2, xmm7, dword ptr [rbp - 272]
	seta bl
	shl ebx, 5
	vucomiss xmm6, xmm3
	vmovss dword ptr [rbp - 124], xmm2
	vmulss xmm2, xmm4, xmm2
	vmulss xmm2, xmm2, dword ptr [rip + int_23fd6c]
	vfmadd213ss xmm2, xmm7, xmm0
	vmovss dword ptr [rbp - 120], xmm2
	jbe .L19bfd1
	vmovss xmm3, dword ptr [rip + int_23fd10]
	vcmpltss xmm2, xmm6, dword ptr [rip + int_240240]
	mov rdi, qword ptr [rbp - 56]
	mov eax, r15d
	lea rdx, [rbp - 224]
	mov rcx, r12
	lea r8, [rip + menu_effects_data_27e500]
	xor r9d, r9d
	vmovss dword ptr [rbp - 160], xmm8
	vmovss dword ptr [rbp - 192], xmm6
	and eax, 3
	lea esi, [rax + rbx + 4]
	vsubss xmm0, xmm3, xmm1
	vmulss xmm0, xmm0, dword ptr [rip + int_24033c]
	vcmpltss xmm1, xmm1, dword ptr [rip + int_240778]
	vblendvps xmm0, xmm0, xmm3, xmm1
	vmulss xmm1, xmm6, dword ptr [rip + int_2407dc]
	vblendvps xmm1, xmm3, xmm1, xmm2
	vmulss xmm2, xmm0, xmm1
	vmulss xmm0, xmm8, dword ptr [rip + int_240aec]
	vmulss xmm1, xmm2, dword ptr [rbp - 376]
	call add_directed_particle
	vmovss xmm6, dword ptr [rbp - 192]
	vmovss xmm8, dword ptr [rbp - 160]
.L19bfd1:
	vmovss xmm0, dword ptr [rip + int_23fd10]
	vucomiss xmm0, xmm6
	jbe .L19c01e
	vmovss xmm0, dword ptr [rip + int_23fd10]
	mov eax, r15d
	mov rdi, qword ptr [rbp - 56]
	lea rdx, [rbp - 224]
	mov rcx, r12
	lea r8, [rip + menu_effects_data_27e500]
	xor r9d, r9d
	and eax, 3
	or ebx, eax
	mov esi, ebx
	vsubss xmm2, xmm0, xmm6
	vmulss xmm1, xmm2, dword ptr [rbp - 376]
	vmovaps xmm0, xmm8
	call add_directed_particle
.L19c01e:
	inc r15d
	jmp .L19bd4a
.L19c026:
	vmovss xmm0, dword ptr [rbp - 360]
	vucomiss xmm0, dword ptr [rip + int_2403cc]
	push 32
	pop r14
	push 10
	pop rax
	vmovss xmm1, dword ptr [rip + int_23fe28]
	vmovss xmm0, dword ptr [rbp - 48]
	vmovss xmm2, dword ptr [rbp - 96]
	cmova r14d, eax
	cmp byte ptr [rbp - 288], 0
	mov r15, qword ptr [rbp - 56]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x79,0xa9,0x0d,0xfd,0x3e,0x0a,0x00
.else
	.byte 0xc4,0xe2,0x79,0xa9,0x0d,0x42,0x3f,0x0a,0x00
.endif
	vmovss xmm0, dword ptr [rip + int_240038]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x69,0xa9,0x05,0x00,0x44,0x0a,0x00
.else
	.byte 0xc4,0xe2,0x69,0xa9,0x05,0x45,0x44,0x0a,0x00
.endif
	vmovss dword ptr [rbp - 240], xmm1
	je .L19c2b2
	vmulss xmm0, xmm0, dword ptr [rbp - 48]
	xor ebx, ebx
	vmovss dword ptr [rbp - 288], xmm0
.L19c095:
	cmp ebx, r14d
	je .L19c2b2
	mov rdi, r13
	call random_signed_float
	mov rdi, r13
	vmovaps xmmword ptr [rbp - 160], xmm0
	call random_signed_float
	mov rdi, r13
	vmovaps xmmword ptr [rbp - 192], xmm0
	call random_signed_float
	mov rdi, r13
	vmovss dword ptr [rbp - 272], xmm0
	call random_signed_float
	mov rdi, r13
	vmovss dword ptr [rbp - 320], xmm0
	call random_signed_float
	mov rdi, r13
	vmovss dword ptr [rbp - 336], xmm0
	vmovss dword ptr [rbp - 124], xmm0
	call random_signed_float
	vmovss xmm6, dword ptr [rbp - 320]
	vmovss xmm1, dword ptr [rip + int_240ac4]
	vmovss xmm3, dword ptr [rbp - 336]
	vmovss xmm4, dword ptr [rip + int_23fd10]
	xor eax, eax
	vmovss dword ptr [rbp - 120], xmm0
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x71,0x99,0x35,0x1d,0x3c,0x0a,0x00
.else
	.byte 0xc4,0xe2,0x71,0x99,0x35,0x66,0x3c,0x0a,0x00
.endif
	vmovss xmm1, dword ptr [rbp - 96]
	vmulss xmm3, xmm3, dword ptr [rip + int_2407dc]
	vmulss xmm2, xmm6, dword ptr [rip + menu_effects_int_24052c]
	vminss xmm1, xmm1, xmm2
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x71,0xbb,0x15,0x87,0x40,0x0a,0x00
.else
	.byte 0xc4,0xe2,0x71,0xbb,0x15,0xcc,0x40,0x0a,0x00
.endif
	vmulss xmm2, xmm3, xmm2
	vaddss xmm3, xmm2, xmm2
	vfnmadd213ss xmm2, xmm2, xmm4
	vmovss xmm4, dword ptr [rip + int_240360]
	vmovss dword ptr [rbp - 144], xmm2
	vmovaps xmm2, xmm0
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x59,0x99,0x15,0x49,0x41,0x0a,0x00
.else
	.byte 0xc4,0xe2,0x59,0x99,0x15,0x8e,0x41,0x0a,0x00
.endif
	vmovss dword ptr [rbp - 140], xmm3
.L19c17f:
	cmp rax, 3
	je .L19c19c
	vmulss xmm3, xmm2, dword ptr [rbp + 4*rax - 560]
	vmovss dword ptr [rbp + 4*rax - 432], xmm3
	inc rax
	jmp .L19c17f
.L19c19c:
	vmovaps xmm5, xmmword ptr [rbp - 192]
	vmovaps xmm4, xmmword ptr [rbp - 160]
	vmovss xmm2, dword ptr [rip + int_24024c]
	vmovss xmm7, dword ptr [rbp - 272]
	movzx eax, bl
	mov cl, 5
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x69,0xa9,0x3d,0x7e,0x3b,0x0a,0x00
.else
	.byte 0xc4,0xe2,0x69,0xa9,0x3d,0xc7,0x3b,0x0a,0x00
.endif
	vmulss xmm2, xmm5, xmm5
	vmovaps xmm3, xmm4
	vfmadd213ss xmm3, xmm4, xmm2
	vsqrtss xmm2, xmm3, xmm3
	vaddss xmm2, xmm2, dword ptr [rip + int_2403c8]
	div cl
	vmulss xmm3, xmm0, dword ptr [rip + int_2403e8]
	movzx eax, ah
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x79,0xa9,0x1d,0xcb,0x3b,0x0a,0x00
.else
	.byte 0xc4,0xe2,0x79,0xa9,0x1d,0x14,0x3c,0x0a,0x00
.endif
	vmovss xmm0, dword ptr [rbp - 288]
	cmp al, 4
	je .L19c209
	vmovaps xmm0, xmm3
.L19c209:
	vmulss xmm3, xmm7, dword ptr [rbp - 240]
	vinsertps xmm4, xmm4, xmm5, 16
	vfmadd213ss xmm6, xmm1, dword ptr [rbp - 80]
	vbroadcastss xmm2, xmm2
	vmulss xmm3, xmm3, xmm1
	vbroadcastss xmm3, xmm3
	vmulps xmm3, xmm4, xmm3
	vdivps xmm2, xmm3, xmm2
	vmulss xmm3, xmm1, dword ptr [rip + menu_effects_int_23fdf4]
	vaddps xmm2, xmm2, xmmword ptr [rbp - 112]
	vfmadd213ss xmm3, xmm1, xmm6
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x79,0xb9,0x1d,0x16,0x3d,0x0a,0x00
.else
	.byte 0xc4,0xe2,0x79,0xb9,0x1d,0x5b,0x3d,0x0a,0x00
.endif
	vmovlps qword ptr [rbp - 224], xmm2
	vmovss dword ptr [rbp - 216], xmm3
	jne .L19c276
	mov eax, ebx
	xor edx, edx
	push 5
	pop rcx
	div ecx
	mov rcx, r12
	mov esi, eax
	and esi, 1
	or esi, 12
	jmp .L19c285
.L19c276:
	mov esi, ebx
	lea rcx, [rbp - 144]
	and esi, 3
	or esi, 16
.L19c285:
	vmovss xmm1, dword ptr [rbp - 440]
	mov rdi, r15
	lea rdx, [rbp - 224]
	lea r8, [rbp - 432]
	vmovaps xmm2, xmm1
	push 32
	pop r9
	call add_directed_particle
	inc ebx
	jmp .L19c095
.L19c2b2:
	vmovss xmm0, dword ptr [rbp - 360]
	vucomiss xmm0, dword ptr [rip + int_2403cc]
	push 80
	pop rbx
	push 26
	pop rax
	vmovss xmm0, dword ptr [rbp - 96]
	cmova ebx, eax
	cmp byte ptr [rbp - 248], 1
	vaddss xmm1, xmm0, dword ptr [rip + int_240498]
	vmulss xmm0, xmm0, dword ptr [rip + menu_effects_int_240530]
	vmovss dword ptr [rbp - 336], xmm1
	jne .L19c579
	vmulss xmm0, xmm0, dword ptr [rbp - 96]
	xor r14d, r14d
	vmovss dword ptr [rbp - 320], xmm0
.L19c305:
	cmp r14d, ebx
	je .L19c579
	mov rdi, r13
	call random_signed_float
	mov rdi, r13
	vmovss dword ptr [rbp - 432], xmm0
	call random_signed_float
	mov rdi, r13
	vmovss dword ptr [rbp - 428], xmm0
	call random_signed_float
	mov rdi, r13
	vmovaps xmmword ptr [rbp - 192], xmm0
	call random_signed_float
	mov rdi, r13
	vmovss dword ptr [rbp - 160], xmm0
	vmovss dword ptr [rbp - 420], xmm0
	call random_signed_float
	mov rdi, r13
	vmovss dword ptr [rbp - 80], xmm0
	call random_signed_float
	vmovss xmm3, dword ptr [rbp - 160]
	vmovss xmm1, dword ptr [rip + int_240354]
	vmovss xmm2, dword ptr [rbp - 80]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x71,0xa9,0x1d,0x4b,0x42,0x0a,0x00
.else
	.byte 0xc4,0xe2,0x71,0xa9,0x1d,0x90,0x42,0x0a,0x00
.endif
	vmovss xmm1, dword ptr [rip + int_23fff4]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x71,0x99,0x15,0x26,0x3f,0x0a,0x00
.else
	.byte 0xc4,0xe2,0x71,0x99,0x15,0x6b,0x3f,0x0a,0x00
.endif
	vmovss xmm1, dword ptr [rbp - 96]
	vdivss xmm1, xmm1, xmm2
	vmovss xmm2, dword ptr [rip + int_23fd10]
	vsubss xmm1, xmm2, xmm1
	vmulss xmm2, xmm1, dword ptr [rip + int_23fd78]
	vxorps xmm1, xmm1, xmm1
	vucomiss xmm1, xmm2
	vmovss dword ptr [rbp - 160], xmm2
	jae .L19c571
	vmulss xmm1, xmm3, dword ptr [rbp - 48]
	lea rdi, [rbp - 432]
	lea rsi, [rip + menu_effects_data_27e4ac]
	vmovss dword ptr [rbp - 80], xmm1
	vmovss xmm1, dword ptr [rbp - 336]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x71,0x99,0x05,0x4a,0x40,0x0a,0x00
.else
	.byte 0xc4,0xe2,0x71,0x99,0x05,0x8f,0x40,0x0a,0x00
.endif
	vxorps xmm1, xmm1, xmm1
	vmaxss xmm0, xmm0, xmm1
	vmovss xmm1, dword ptr [rip + int_240764]
	vmovss dword ptr [rbp - 272], xmm0
	vbroadcastss xmm0, dword ptr [rip + int_240984]
	vandps xmm0, xmm0, xmmword ptr [rbp - 192]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x71,0x99,0x05,0x34,0x3c,0x0a,0x00
.else
	.byte 0xc4,0xe2,0x71,0x99,0x05,0x79,0x3c,0x0a,0x00
.endif
	vmovss dword ptr [rbp - 424], xmm0
	call normalize_vector_192282
	vmovss xmm9, dword ptr [rbp - 272]
	vmovss xmm0, dword ptr [rip + int_2405d4]
	vmovss xmm1, dword ptr [rip + int_23fd10]
	vmovss xmm6, dword ptr [rbp - 96]
	vmovaps xmm7, xmmword ptr [rbp - 704]
	vmovss xmm8, dword ptr [rbp - 320]
	xor eax, eax
	vfmadd213ss xmm0, xmm9, xmm1
	vmulss xmm1, xmm9, dword ptr [rip + menu_effects_int_240530]
	vmulss xmm1, xmm9, xmm1
.L19c475:
	cmp rax, 12
	je .L19c4ea
	vmovss xmm2, dword ptr [rbp - 80]
	vmovaps xmm4, xmm8
	vmulss xmm2, xmm2, dword ptr [rbp + rax - 432]
	vmulss xmm2, xmm2, dword ptr [rip + int_2405d4]
	cmp rax, 8
	je .L19c49f
	vxorps xmm4, xmm4, xmm4
.L19c49f:
	vmulss xmm5, xmm6, xmm2
	vmovss xmm3, dword ptr [rbp + rax - 640]
	vdivss xmm5, xmm5, xmm7
	vaddss xmm5, xmm3, xmm5
	vsubss xmm4, xmm5, xmm4
	vmovss dword ptr [rbp + rax - 224], xmm4
	vmovaps xmm4, xmm1
	je .L19c4cb
	vxorps xmm4, xmm4, xmm4
.L19c4cb:
	vmulss xmm2, xmm9, xmm2
	vdivss xmm2, xmm2, xmm0
	vaddss xmm2, xmm3, xmm2
	vsubss xmm2, xmm2, xmm4
	vmovss dword ptr [rbp + rax - 144], xmm2
	add rax, 4
	jmp .L19c475
.L19c4ea:
	lea rdi, [rbp - 224]
	lea rsi, [rip + menu_effects_data_27e530]
	call get_vector_distance
	vucomiss xmm0, dword ptr [rip + int_23ff68]
	jbe .L19c571
	lea rdi, [rbp - 144]
	lea rsi, [rip + menu_effects_data_27e530]
	call get_vector_distance
	vucomiss xmm0, dword ptr [rip + int_23ff68]
	jbe .L19c571
	vmovss xmm0, dword ptr [rip + int_23fd10]
	vmovss xmm1, dword ptr [rbp - 160]
	vxorps xmm3, xmm3, xmm3
	mov rdi, r15
	lea rsi, [rbp - 224]
	lea rdx, [rbp - 144]
	lea rcx, [rip + menu_effects_data_27e50c]
	vminss xmm0, xmm1, xmm0
	vmulss xmm2, xmm0, dword ptr [rbp - 488]
	vmovss xmm0, dword ptr [rip + int_23fde4]
	vxorps xmm1, xmm1, xmm1
	push 4
	pop r8
	call add_particle_with_life
.L19c571:
	inc r14d
	jmp .L19c305
.L19c579:
	vmovss xmm0, dword ptr [rip + int_2405f8]
	vmovss xmm1, dword ptr [rbp - 96]
	vucomiss xmm0, xmm1
	jbe .L19c684
	vdivss xmm0, xmm1, dword ptr [rip + int_240398]
	vmovss xmm1, dword ptr [rip + int_23fd10]
	xor ebx, ebx
	cmp byte ptr [rbp - 248], 1
	vmovss xmm2, dword ptr [rip + int_240138]
	lea rax, [rip + menu_effects_data_243130]
	mov rdi, r15
	sete bl
	shl ebx, 2
	vaddss xmm3, xmm0, xmm1
	vmovaps xmm0, xmmword ptr [rbp - 112]
	vmovss xmm1, dword ptr [rbp - 48]
	vmovss dword ptr [rbp - 80], xmm3
	vmovlps qword ptr [rbp - 224], xmm0
	vmovss xmm0, dword ptr [rbp - 296]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x71,0xb9,0x05,0x7b,0x3f,0x0a,0x00
.else
	.byte 0xc4,0xe2,0x71,0xb9,0x05,0xc0,0x3f,0x0a,0x00
.endif
	vmovss dword ptr [rbp - 216], xmm0
	vmulss xmm0, xmm1, dword ptr [rbx + rax]
	vmovaps xmm1, xmm2
	vfmadd213ss xmm1, xmm3, xmm2
	vmulss xmm2, xmm3, xmm2
	vmulss xmm0, xmm1, xmm0
	vmovsd xmm1, qword ptr [rip + menu_effects_long_241510]
	vmovsd qword ptr [rbp - 664], xmm1
	push 15
	pop rsi
	lea r14, [rbp - 224]
	lea rcx, [rbp - 664]
	vmovaps xmm1, xmm3
	lea r8, [rip + menu_effects_data_27e500]
	xor r9d, r9d
	mov rdx, r14
	call add_directed_particle
	vmovsd xmm1, qword ptr [rip + menu_effects_long_241420]
	lea rax, [rip + menu_effects_data_243968]
	vmovss xmm0, dword ptr [rbp - 48]
	mov rdi, r15
	mov rsi, r14
	lea rdx, [rbp - 144]
	vmulss xmm0, xmm0, dword ptr [rbx + rax]
	vmovsd qword ptr [rbp - 144], xmm1
	vmovss xmm1, dword ptr [rbp - 80]
	mov dword ptr [rbp - 136], 1043878380
	call add_particle_simple
.L19c684:
	inc dword ptr [rip + menu_effects_int_2f5bbc]
	mov r14, qword ptr [rbp - 480]
	mov r15d, dword ptr [rbp - 504]
.L19c698:
	mov eax, dword ptr [rbp - 164]
	mov rcx, qword ptr [rbp - 368]
	add al, 63
	inc ecx
	mov dword ptr [rbp - 164], eax
	jmp .L19b620
.L19c6b4:
	mov r11d, 255536
	xor eax, eax
.L19c6bc:
	cmp rax, 24
	je .L19cb1b
	mov rcx, qword ptr [rip + spawn_particle_data]
	mov qword ptr [rbp - 96], rax
	imul rax, rax, 4904
	cmp dword ptr [rcx + rax + 255516], 0
	mov qword ptr [rbp - 80], rcx
	je .L19c891
	mov rcx, qword ptr [rbp - 80]
	mov rbx, qword ptr [rbp - 280]
	lea rax, [rcx + rax + 255432]
	sub rbx, qword ptr [rax]
	mov qword ptr [rbp - 112], rax
	jb .L19c891
	mov rax, qword ptr [rbp - 112]
	cmp qword ptr [rax + 56], 0
	jne .L19c72a
	mov rcx, qword ptr [rbp - 112]
	mov rax, qword ptr [rbp - 280]
	cmp rax, qword ptr [rcx + 8]
	jae .L19c891
.L19c72a:
	mov r15, qword ptr [rbp - 112]
	mov rsi, qword ptr [rbp - 280]
	lea r14, [rbp - 224]
	lea rdx, [rbp - 640]
	lea rcx, [rbp - 560]
	mov qword ptr [rbp - 160], r11
	mov r8, r14
	mov rdi, r15
	call sample_motion_history
	mov rdi, r14
	lea rsi, [rip + menu_effects_data_27e4ac]
	call normalize_vector_192282
	test rbx, rbx
	js .L19c777
	vcvtsi2ss xmm0, xmm15, rbx
	jmp .L19c78c
.L19c777:
	mov rax, rbx
	and ebx, 1
	shr rax
	or rbx, rax
	vcvtsi2ss xmm0, xmm15, rbx
	vaddss xmm0, xmm0, xmm0
.L19c78c:
	vmovss xmm1, dword ptr [rip + int_2408b8]
	mov rbx, qword ptr [rbp - 56]
	vmulss xmm0, xmm0, xmm1
	vmovss dword ptr [rbp - 48], xmm0
	call get_effect_duration_factor
	cmp byte ptr [r15 + 92], 0
	je .L19c868
	cmp byte ptr [r15 + 93], 0
	jne .L19c868
	vmovss xmm1, dword ptr [rbp - 48]
	vdivss xmm1, xmm1, xmm0
	vmovss xmm0, dword ptr [rip + int_2405e4]
	vucomiss xmm0, xmm1
	jbe .L19c868
	mov eax, dword ptr [r15 + 84]
	mov edi, 200
	mov ecx, 0
	vmovss dword ptr [rbp - 48], xmm1
	movsx esi, byte ptr [r15 + 98]
	sub eax, edi
	cmovb eax, ecx
	xor edx, edx
	lea rcx, [rbp - 124]
	div edi
	imul rax, rdx, 24
	mov rdi, rbx
	lea rdx, [r15 + rax + 104]
	call follow_anchor_point
	vmovss xmm1, dword ptr [rip + int_240400]
	xor eax, eax
.L19c817:
	cmp rax, 3
	je .L19c837
	vmovss xmm0, dword ptr [rbp + 4*rax - 124]
	vsubss xmm0, xmm0, dword ptr [rbp + 4*rax - 460]
	vmovss dword ptr [rbp + 4*rax - 124], xmm0
	inc rax
	jmp .L19c817
.L19c837:
	vmovss xmm0, dword ptr [rbp - 48]
	mov ecx, dword ptr [r15 + 64]
	mov rdi, rbx
	lea rsi, [rbp - 124]
	lea rdx, [rbp - 224]
	vdivss xmm0, xmm0, xmm1
	vmovss xmm1, dword ptr [rip + int_23fd10]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x71,0x99,0x05,0x39,0x41,0x0a,0x00
.else
	.byte 0xc4,0xe2,0x71,0x99,0x05,0x7a,0x41,0x0a,0x00
.endif
	call emit_spark_burst
.L19c868:
	vmovss xmm3, dword ptr [rip + int_23fc9c]
	vmovss xmm4, dword ptr [rip + int_23fc18]
	cmp byte ptr [r15 + 94], 0
	mov r11, qword ptr [rbp - 160]
	je .L19c891
	mov rax, qword ptr [rbp - 112]
	cmp qword ptr [rax + 56], 0
	je .L19c8a4
.L19c891:
	mov rax, qword ptr [rbp - 96]
	add r11, 4904
	inc rax
	jmp .L19c6bc
.L19c8a4:
	mov rbx, qword ptr [rbp - 56]
	xor eax, eax
.L19c8aa:
	cmp rax, 3
	je .L19c8f6
	vmovss xmm0, dword ptr [rbp + 4*rax - 640]
	vmovss xmm1, dword ptr [rbp + 4*rax - 224]
	vsubss xmm0, xmm0, dword ptr [rbp + 4*rax - 460]
	vmovaps xmm2, xmm0
	vmovss dword ptr [rbp + 4*rax - 640], xmm0
	vfmadd231ss xmm0, xmm1, xmm4
	vfmadd231ss xmm2, xmm1, xmm3
	vmovss dword ptr [rbp + 4*rax - 124], xmm0
	vmovss dword ptr [rbp + 4*rax - 144], xmm2
	inc rax
	jmp .L19c8aa
.L19c8f6:
	vmovss xmm0, dword ptr [rip + int_24091c]
	vmovss xmm1, dword ptr [rip + int_23fd10]
	lea r15, [rbp - 144]
	lea r14, [rip + menu_effects_data_27e4f4]
	mov rdi, rbx
	mov rsi, r15
	mov rdx, r14
	call add_particle_simple
	vmovss xmm0, dword ptr [rip + int_2408f8]
	vmovss xmm1, dword ptr [rip + int_240070]
	vmovss xmm2, dword ptr [rip + int_23fd10]
	vxorps xmm3, xmm3, xmm3
	mov rdi, rbx
	mov rsi, r15
	lea rdx, [rbp - 124]
	mov rcx, r14
	xor r8d, r8d
	call add_particle_with_life
	mov rdx, qword ptr [rbp - 112]
	mov r11, qword ptr [rbp - 160]
	vmovss xmm2, dword ptr [rip + int_2408b8]
	mov rcx, qword ptr [rbp - 280]
	mov r10d, dword ptr [rdx + 84]
	mov eax, dword ptr [rdx]
	add qword ptr [rbp - 80], r11
	mov r15d, ecx
	lea rcx, [rdx + 100]
	mov qword ptr [rbp - 48], rcx
	sub r15d, eax
	lea ebx, [r10 - 2]
	lea r12d, [r10 - 1]
	mov r8d, r10d
.L19c990:
	mov ecx, ebx
	xor edx, edx
	mov r9d, 200
	mov esi, r12d
	mov r14d, r10d
	mov rax, rcx
	div r9
	xor edx, edx
	mov rdi, rax
	mov rax, rsi
	div r9
	sub r14d, 200
	mov edx, 0
	cmovb r14d, edx
	inc r14d
	mov r9, rax
	cmp r8d, r14d
	jbe .L19c891
	lea r14d, [r8 - 1]
	add r8d, -2
	xor edx, edx
	mov eax, r8d
	mov r8d, 200
	div r8d
	imul rax, rdx, 24
	mov r13, qword ptr [rbp - 48]
	mov edx, r15d
	sub edx, dword ptr [r13 + rax]
	vcvtsi2ss xmm0, xmm15, rdx
	vmulss xmm3, xmm0, xmm2
	jb .L19cb0e
	imul rcx, rcx, 24
	imul rax, rdi, 4800
	imul rsi, rsi, 24
	mov rdx, qword ptr [rbp - 80]
	sub rcx, rax
	imul rax, r9, 4800
	add rcx, rdx
	sub rsi, rax
	mov eax, r14d
	add rsi, rdx
	xor edx, edx
	div r8d
	imul rax, rdx, 24
	xor edx, edx
	mov eax, dword ptr [r13 + rax]
.L19ca3e:
	cmp rdx, 12
	je .L19ca87
	vmovss xmm0, dword ptr [rbp + rdx - 460]
	cmp eax, r15d
	jbe .L19ca5d
	vmovss xmm1, dword ptr [rbp + rdx - 144]
	jmp .L19ca66
.L19ca5d:
	vmovss xmm1, dword ptr [rsi + rdx]
	vsubss xmm1, xmm1, xmm0
.L19ca66:
	vmovss dword ptr [rbp + rdx - 432], xmm1
	vmovss xmm1, dword ptr [rcx + rdx]
	vsubss xmm0, xmm1, xmm0
	vmovss dword ptr [rbp + rdx - 420], xmm0
	add rdx, 4
	jmp .L19ca3e
.L19ca87:
	vmovss xmm0, dword ptr [rip + int_2407dc]
	vucomiss xmm0, xmm3
	jbe .L19cb0e
	vmovss xmm1, dword ptr [rip + int_2402c0]
	vmovss xmm2, dword ptr [rip + int_2408fc]
	vmovss xmm4, dword ptr [rip + int_240800]
	mov rdi, qword ptr [rbp - 56]
	lea rsi, [rbp - 432]
	lea rdx, [rbp - 420]
	lea rcx, [rbp - 352]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x61,0xa9,0x15,0xf1,0x3d,0x0a,0x00
.else
	.byte 0xc4,0xe2,0x61,0xa9,0x15,0x32,0x3e,0x0a,0x00
.endif
	vmovaps xmm0, xmm1
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x61,0xa9,0x05,0x04,0x36,0x0a,0x00
.else
	.byte 0xc4,0xe2,0x61,0xa9,0x05,0x49,0x36,0x0a,0x00
.endif
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x61,0xa9,0x0d,0xef,0x3d,0x0a,0x00
.else
	.byte 0xc4,0xe2,0x61,0xa9,0x0d,0x30,0x3e,0x0a,0x00
.endif
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x59,0xa9,0x1d,0x4a,0x36,0x0a,0x00
.else
	.byte 0xc4,0xe2,0x59,0xa9,0x1d,0x8f,0x36,0x0a,0x00
.endif
	push 8
	pop r8
	call add_particle_with_life
	mov rax, qword ptr [rbp - 112]
	vmovss xmm2, dword ptr [rip + int_2408b8]
	mov r11, qword ptr [rbp - 160]
	mov r10d, dword ptr [rax + 84]
.L19cb0e:
	dec ebx
	dec r12d
	mov r8d, r14d
	jmp .L19c990
.L19cb1b:
	vmovss xmm1, dword ptr [rbp - 496]
	vmovss xmm2, dword ptr [rbp - 492]
	vmovss xmm3, dword ptr [rbp - 500]
	xor r15d, r15d
	xor edx, edx
	vmulss xmm0, xmm1, dword ptr [rip + int_2405d8]
	vmovss dword ptr [rbp - 224], xmm0
	vmovss dword ptr [rbp - 220], xmm2
	vmovss dword ptr [rbp - 216], xmm3
	vmovss dword ptr [rbp - 212], xmm2
	vmovss dword ptr [rbp - 208], xmm1
	vdivss xmm1, xmm1, dword ptr [rip + int_2402c8]
	vmovss dword ptr [rbp - 204], xmm1
.L19cb78:
	cmp rdx, 6
	je .L19d7d8
	vmovss xmm1, dword ptr [rip + int_240a60]
	and dword ptr [rbp - 424], 0
	xor eax, eax
	test rdx, rdx
	mov esi, 5120
	mov ecx, 512
	vxorps xmm0, xmm0, xmm0
	mov qword ptr [rbp - 368], rdx
	cmove esi, ecx
	sete al
	mov dword ptr [rbp - 420], esi
	mov dword ptr [rbp - 416], eax
	lea rax, [rbp - 412]
	and dword ptr [rax + 16], 0
	vmovups xmmword ptr [rax], xmm0
	lea eax, [rdx - 4]
	vmovlps qword ptr [rbp - 392], xmm1
	mov qword ptr [rbp - 384], 1065353216
	cmp eax, -3
	jae .L19cbeb
	xor ecx, ecx
	jmp .L19cc18
.L19cbeb:
	mov rcx, qword ptr [rip + rewind_paint_texture]
	test rcx, rcx
	je .L19d7c9
	mov eax, dword ptr [rip + rewind_texture_index]
	cmp eax, 512
	jne .L19d7c9
	mov eax, dword ptr [rip + menu_frame_counter]
	mov dword ptr [rip + menu_effects_int_2f5bd4], eax
.L19cc18:
	mov rbx, qword ptr [rbp - 368]
	test rbx, rbx
	push 1
	pop r8
	push 16
	pop rax
	vmovss xmm0, dword ptr [rbp + 4*rbx - 224]
	mov rdi, qword ptr [rbp - 648]
	cmove r8d, eax
	lea rdx, [rbp - 460]
	call allocate_vertex_batch
	mov qword ptr [rbp - 432], rax
	test rax, rax
	je .L19d7d8
	mov rax, qword ptr [rip + spawn_particle_data]
	lea edx, [rbx - 1]
	mov dword ptr [rbp - 688], edx
	mov edx, ebx
	mov qword ptr [rbp - 472], rdx
	lea rcx, [rax + 198056]
	lea rdx, [rax + 198096]
	mov qword ptr [rbp - 488], rax
	add rax, 198068
	mov qword ptr [rbp - 360], rdx
	mov qword ptr [rbp - 480], rcx
	mov rdx, rcx
	xor ecx, ecx
	mov qword ptr [rbp - 448], rax
.L19cca7:
	mov rax, qword ptr [rbp - 488]
	movsxd rax, dword ptr [rax + 255408]
	cmp rcx, rax
	jge .L19d7b7
	imul rax, rcx, 56
	mov rdi, qword ptr [rbp - 480]
	mov qword ptr [rbp - 280], rcx
	mov qword ptr [rbp - 232], rdx
	movzx r14d, byte ptr [rdi + rax + 52]
	lea rsi, [rdi + rax]
	mov eax, 0
	mov qword ptr [rbp - 48], rsi
	lea rsi, [rip + menu_effects_data_27e53c]
	test r14b, 4
	cmove rax, qword ptr [rbp - 472]
	imul rcx, rax, 36
	lea rax, [rip + menu_effects_data_27e560]
	add rcx, rax
	test r14b, 8
	cmovne rcx, rsi
	mov qword ptr [rbp - 112], rcx
	test r14b, 16
	je .L19d028
	push 2
	pop rax
	test r14b, 32
	je .L19cd3f
	mov rax, qword ptr [rbp - 48]
	xor ecx, ecx
	mov al, byte ptr [rax + 53]
	and al, 28
	cmp al, 12
	setae cl
	lea rax, [rcx + rcx + 1]
.L19cd3f:
	cmp qword ptr [rbp - 368], rax
	jne .L19d1a6
	mov rbx, qword ptr [rbp - 48]
	vmovsd xmm0, qword ptr [rbp - 412]
	lea rdi, [rbp - 560]
	lea rsi, [rbp - 352]
	vmovsd xmm1, qword ptr [rbx]
	vsubps xmm0, xmm0, xmm1
	vmovlps qword ptr [rbp - 560], xmm0
	vmovss xmm0, dword ptr [rbp - 404]
	vsubss xmm0, xmm0, dword ptr [rbx + 8]
	and qword ptr [rbp - 352], 0
	and dword ptr [rbp - 344], 0
	vmovss dword ptr [rbp - 552], xmm0
	call get_vector_distance
	movzx eax, byte ptr [rbx + 53]
	xor r12d, r12d
	mov ecx, 256
	mov esi, 384
	test al, 16
	mov ebx, eax
	sete r12b
	shl r12d, 6
	test al, 1
	lea edx, [r12 + 320]
	cmove edx, ecx
	mov ecx, eax
	and ecx, 3
	shl ecx, 7
	test al, 16
	cmovne ecx, edx
	shl eax, 5
	mov edx, eax
	and eax, esi
	and edx, 448
	add edx, esi
	movsxd rsi, dword ptr [rbp - 424]
	test bl, 16
	cmovne eax, edx
	lea edx, [rsi + 4]
	cmp edx, dword ptr [rbp - 420]
	jg .L19d021
	vmovss xmm1, dword ptr [rip + int_2407e0]
	vucomiss xmm1, xmm0
	ja .L19d021
	vcvtsi2ss xmm0, xmm15, ecx
	vmovss xmm1, dword ptr [rip + int_240660]
	vmovss xmm2, dword ptr [rip + int_23fd10]
	add r12d, 64
	mov rcx, qword ptr [rbp - 360]
	mov dword ptr [rbp - 272], r14d
	vmovaps xmmword ptr [rbp - 80], xmm0
	vcvtsi2ss xmm0, xmm15, eax
	mov rax, qword ptr [rbp - 48]
	vmovaps xmmword ptr [rbp - 96], xmm0
	vmovss xmm0, dword ptr [rax + 36]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x79,0xa9,0x0d,0xdf,0x32,0x0a,0x00
.else
	.byte 0xc4,0xe2,0x79,0xa9,0x0d,0x24,0x33,0x0a,0x00
.endif
	vcvttss2si r13, xmm1
	shl r13d, 24
	vucomiss xmm2, xmm0
	vmovss xmm0, dword ptr [rax + 32]
	mov eax, 4278190080
	cmovbe r13d, eax
	xor eax, eax
.L19ce76:
	cmp rax, 24
	je .L19ceb8
	vmulss xmm1, xmm0, dword ptr [rcx]
	vmovss xmm2, dword ptr [rip + int_240660]
	vxorps xmm3, xmm3, xmm3
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x69,0xa9,0x0d,0xa3,0x32,0x0a,0x00
.else
	.byte 0xc4,0xe2,0x69,0xa9,0x0d,0xe8,0x32,0x0a,0x00
.endif
	vucomiss xmm3, xmm1
	vminss xmm1, xmm2, xmm1
	vcvttss2si rdx, xmm1
	cmova edx, r15d
	add rcx, 4
	shlx edx, edx, eax
	add rax, 8
	or r13d, edx
	jmp .L19ce76
.L19ceb8:
	lea r14, [rbp - 560]
	mov r15, rsi
	lea rsi, [rip + menu_effects_data_27e4ac]
	mov rdi, r14
	call normalize_vector_192282
	mov rdi, r14
	lea rsi, [rbp - 640]
	lea rdx, [rbp - 144]
	call build_perpendicular_axes
	vmovsd xmm0, qword ptr [rbp - 640]
	vmovaps xmm5, xmmword ptr [rbp - 80]
	vmovsd xmm1, qword ptr [rbp - 144]
	vmovss xmm2, dword ptr [rbp - 632]
	vmovss xmm3, dword ptr [rbp - 136]
	mov rax, qword ptr [rbp - 432]
	imul rcx, r15, 24
	vinsertps xmm5, xmm5, dword ptr [rbp - 96], 16
	lea rcx, [rax + rcx + 16]
	xor eax, eax
	vcvtsi2ss xmm4, xmm15, r12d
	vbroadcastss xmm4, xmm4
.L19cf2f:
	cmp eax, 4
	je .L19d00d
	lea edx, [rax - 1]
	mov esi, 0
	cmp edx, 2
	adc esi, -1
	or esi, 1
	vcvtsi2ss xmm7, xmm15, esi
	vmovaps xmm6, xmm7
	test bl, 32
	je .L19cf63
	vbroadcastss xmm6, dword ptr [rip + int_2402b4]
	vxorps xmm6, xmm7, xmm6
.L19cf63:
	mov rsi, qword ptr [rbp - 48]
	mov edx, eax
	inc eax
	and edx, 2
	dec edx
	vcvtsi2ss xmm8, xmm15, edx
	vmovss xmm11, dword ptr [rsi + 16]
	vmovss xmm10, dword ptr [rsi + 12]
	vmovss xmm9, dword ptr [rsi + 24]
	vmovss xmm13, dword ptr [rsi + 8]
	vinsertps xmm6, xmm6, xmm8, 16
	vmulss xmm12, xmm11, xmm8
	vfmsub231ss xmm12, xmm7, xmm10
	vmulss xmm10, xmm10, xmm8
	vfmadd231ss xmm10, xmm7, xmm11
	vmulss xmm12, xmm9, xmm12
	vmulss xmm7, xmm9, xmm10
	vmovsd xmm10, qword ptr [rsi]
	vfmadd231ss xmm13, xmm12, xmm2
	vbroadcastss xmm11, xmm12
	vfmadd231ss xmm13, xmm7, xmm3
	vbroadcastss xmm7, xmm7
	vfmadd213ps xmm11, xmm0, xmm10
	vfmadd213ps xmm7, xmm1, xmm11
	vmovlps qword ptr [rcx - 16], xmm7
	vbroadcastss xmm7, dword ptr [rip + int_240138]
	vmovss dword ptr [rcx - 8], xmm13
	mov dword ptr [rcx - 4], r13d
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x41,0x98,0x35,0xb2,0x3f,0x0a,0x00
.else
	.byte 0xc4,0xe2,0x41,0x98,0x35,0xdb,0x3f,0x0a,0x00
.endif
	vbroadcastss xmm7, dword ptr [rip + int_240614]
	vfmadd213ps xmm6, xmm4, xmm5
	vmulps xmm6, xmm6, xmm7
	vmovlps qword ptr [rcx], xmm6
	add rcx, 24
	jmp .L19cf2f
.L19d00d:
	mov r14d, dword ptr [rbp - 272]
	add r15d, eax
	mov dword ptr [rbp - 424], r15d
	xor r15d, r15d
.L19d021:
	mov rdx, qword ptr [rbp - 232]
.L19d028:
	cmp dword ptr [rbp - 688], 3
	jb .L19d1a6
	mov eax, r14d
	and eax, 16
	jne .L19d1a6
	mov rax, qword ptr [rbp - 368]
	cmp eax, 4
	je .L19d05c
	test eax, eax
	jne .L19d067
	test r14b, 2
	jne .L19d071
	jmp .L19d1a6
.L19d05c:
	test r14b, 8
	je .L19d071
	jmp .L19d1a6
.L19d067:
	test r14b, 4
	jne .L19d1a6
.L19d071:
	xor eax, eax
	test r14b, 8
	sete cl
	cmp qword ptr [rbp - 368], 5
	je .L19d08e
	vmovss xmm0, dword ptr [rip + int_240778]
	jmp .L19d09c
.L19d08e:
	mov al, cl
	lea rsi, [rip + menu_effects_data_243970]
	vmovss xmm0, dword ptr [rsi + 4*rax]
.L19d09c:
	vmovss dword ptr [rbp - 388], xmm0
	test r14b, 1
	jne .L19d120
	mov rax, qword ptr [rbp - 112]
	mov ecx, r14d
	and cl, 8
	movsxd rsi, dword ptr [rax]
	mov eax, dword ptr [rbp - 416]
	test eax, eax
	mov dword ptr [rbp - 56], eax
	setne al
	shr cl, 3
	or cl, al
	mov eax, ecx
	mov byte ptr [rbp - 160], cl
	lea ecx, [8*rsi - 8]
	xor al, 1
	movzx eax, al
	lea edi, [rax + rax + 1]
	imul ecx, edi
	add ecx, dword ptr [rbp - 424]
	cmp ecx, dword ptr [rbp - 420]
	jg .L19d1a3
	mov rcx, qword ptr [rbp - 448]
	xor eax, eax
.L19d100:
	cmp rax, 3
	je .L19d1c9
	vmovss xmm0, dword ptr [rcx + 4*rax]
	vsubss xmm0, xmm0, dword ptr [rcx + 4*rax - 12]
	vmovss dword ptr [rbp + 4*rax - 124], xmm0
	inc rax
	jmp .L19d100
.L19d120:
	vmovss xmm0, dword ptr [rip + int_2405d4]
	mov rbx, qword ptr [rbp - 48]
	lea rdi, [rbp - 412]
	vmulss xmm0, xmm0, dword ptr [rbp - 392]
	mov rsi, rbx
	vmovss dword ptr [rbp - 80], xmm0
	call get_vector_distance
	vmovsd xmm2, qword ptr [rbp - 412]
	vmovsd xmm3, qword ptr [rbx]
	mov rcx, qword ptr [rbp - 112]
	vmovss xmm1, dword ptr [rbx + 24]
	mov eax, dword ptr [rbp - 424]
	mov ecx, dword ptr [rcx]
	vsubps xmm2, xmm2, xmm3
	mov dword ptr [rbp - 96], ecx
	imul ecx, ecx, 48
	vmovlps qword ptr [rbp - 560], xmm2
	vmovss xmm2, dword ptr [rbp - 404]
	lea eax, [rax + rcx - 48]
	vsubss xmm2, xmm2, dword ptr [rbx + 8]
	vmovss dword ptr [rbp - 552], xmm2
	cmp eax, dword ptr [rbp - 420]
	jle .L19d41d
.L19d19c:
	mov rdx, qword ptr [rbp - 232]
.L19d1a3:
	xor r15d, r15d
.L19d1a6:
	mov rcx, qword ptr [rbp - 280]
	add qword ptr [rbp - 360], 56
	add qword ptr [rbp - 448], 56
	add rdx, 56
	inc rcx
	jmp .L19cca7
.L19d1c9:
	vmovss xmm0, dword ptr [rip + int_24033c]
	lea eax, [rdi + 1]
	lea r15, [rbp - 560]
	xor r13d, r13d
	mov dword ptr [rbp - 272], r14d
	mov qword ptr [rbp - 320], rdi
	mov qword ptr [rbp - 296], rsi
	vmulss xmm0, xmm0, dword ptr [rbp - 392]
	mov qword ptr [rbp - 192], rax
	vmovss dword ptr [rbp - 336], xmm0
.L19d20a:
	cmp r13, qword ptr [rbp - 192]
	je .L19d4bd
	cmp byte ptr [rbp - 160], 0
	je .L19d22c
	test r13, r13
	js .L19d23e
	vcvtsi2ss xmm2, xmm15, r13
	jmp .L19d256
.L19d22c:
	imul rax, r13, 12
	lea rcx, [rip + menu_effects_data_27e660]
	vmovss xmm2, dword ptr [rax + rcx]
	jmp .L19d256
.L19d23e:
	mov ecx, r13d
	mov rax, r13
	shr rax
	and ecx, 1
	or rcx, rax
	vcvtsi2ss xmm0, xmm15, rcx
	vaddss xmm2, xmm0, xmm0
.L19d256:
	xor eax, eax
.L19d258:
	cmp rax, 12
	je .L19d28c
	vmovss xmm0, dword ptr [rbp + rax - 124]
	vmovss xmm1, dword ptr [rbp + rax - 412]
	vfmadd213ss xmm0, xmm2, dword ptr [rdx + rax]
	vmovss dword ptr [r15 + rax], xmm0
	vsubss xmm0, xmm1, xmm0
	vmovss dword ptr [rbp + rax - 664], xmm0
	add rax, 4
	jmp .L19d258
.L19d28c:
	and qword ptr [rbp - 576], 0
	and dword ptr [rbp - 568], 0
	lea r14, [rbp - 664]
	lea rsi, [rbp - 576]
	vmovss dword ptr [rbp - 80], xmm2
	mov rdi, r14
	call get_vector_distance
	imul r12, r13, 12
	lea rdi, [rbp - 124]
	mov rsi, r14
	vmovss dword ptr [rbp - 96], xmm0
	lea rbx, [rbp + r12 - 640]
	mov rdx, rbx
	call cross_product_1923da
	mov rdi, rbx
	lea rsi, [rip + menu_effects_data_27e4ac]
	call normalize_vector_192282
	mov rsi, qword ptr [rbp - 296]
	cmp esi, 2
	jne .L19d34b
	vmovss xmm1, dword ptr [rbp - 96]
	cmp dword ptr [rbp - 56], 0
	vxorps xmm0, xmm0, xmm0
	jne .L19d309
	mov rax, qword ptr [rbp - 48]
	vmovss xmm0, dword ptr [rax + 24]
.L19d309:
	vmulss xmm1, xmm1, dword ptr [rip + menu_effects_int_2407cc]
	vmaxss xmm0, xmm0, dword ptr [rip + int_23fd28]
	mov rdx, qword ptr [rbp - 232]
	lea rax, [rbp + 4*r13 - 144]
	vmulss xmm2, xmm1, dword ptr [rip + int_240778]
	vmulss xmm1, xmm1, dword ptr [rip + int_24005c]
	vmaxss xmm0, xmm0, xmm2
	vmovss xmm2, dword ptr [rbp - 80]
	vminss xmm0, xmm0, xmm1
	vmovss dword ptr [rax], xmm0
	jmp .L19d395
.L19d34b:
	mov rax, qword ptr [rbp - 48]
	vmovss xmm0, dword ptr [rbp - 96]
	vmovss xmm3, dword ptr [rbp - 80]
	vmulss xmm1, xmm0, dword ptr [rbp - 336]
	vmovss xmm2, dword ptr [rax + 24]
	vmovss xmm0, dword ptr [rax + 28]
	lea rax, [rbp + 4*r13 - 144]
	vsubss xmm0, xmm0, xmm2
	vfmadd213ss xmm0, xmm3, xmm2
	vmovaps xmm2, xmm3
	vucomiss xmm0, xmm1
	vmovss dword ptr [rax], xmm0
	ja .L19d38e
	vmovaps xmm0, xmm1
.L19d38e:
	mov rdx, qword ptr [rbp - 232]
.L19d395:
	cmp dword ptr [rbp - 56], 0
	je .L19d3b9
	vmovss xmm1, dword ptr [rip + int_23fd10]
	vsubss xmm1, xmm1, xmm2
	vmulss xmm0, xmm1, xmm0
	vmovss dword ptr [rax], xmm0
	vmovss xmm0, dword ptr [rip + int_23ffdc]
	jmp .L19d407
.L19d3b9:
	test byte ptr [rbp - 272], 8
	je .L19d3df
	mov rcx, qword ptr [rbp - 48]
	vmovss dword ptr [rax], xmm0
	vmovss xmm1, dword ptr [rcx + 32]
	vmovss xmm0, dword ptr [rcx + 36]
	vsubss xmm0, xmm0, xmm1
	vfmadd213ss xmm0, xmm2, xmm1
	jmp .L19d407
.L19d3df:
	lea rax, [rip + menu_effects_data_27e660]
	mov rcx, qword ptr [rbp - 48]
	vmulss xmm0, xmm0, dword ptr [r12 + rax + 4]
	vmovss dword ptr [rbp + 4*r13 - 144], xmm0
	vmovss xmm0, dword ptr [rcx + 32]
	vmulss xmm0, xmm0, dword ptr [r12 + rax + 8]
.L19d407:
	vmovss dword ptr [rbp + 4*r13 - 352], xmm0
	inc r13
	add r15, 12
	jmp .L19d20a
.L19d41d:
	vmulss xmm0, xmm0, dword ptr [rbp - 80]
	mov rax, qword ptr [rbp - 280]
	xor edx, edx
	vmaxss xmm0, xmm1, xmm0
	vmovss dword ptr [rbp - 80], xmm0
	push 3
	pop rcx
	lea r14, [rbp - 560]
	div ecx
	lea rsi, [rip + menu_effects_data_27e4ac]
	mov rdi, r14
	mov ebx, edx
	call normalize_vector_192282
	mov rdi, r14
	lea rsi, [rbp - 640]
	lea rdx, [rbp - 144]
	call build_perpendicular_axes
	lea rax, [rip + menu_effects_data_27e640]
	vmovss xmm0, dword ptr [rax + 8*rbx]
	vmovss xmm1, dword ptr [rax + 8*rbx + 4]
	xor eax, eax
.L19d47b:
	cmp rax, 3
	je .L19d712
	vmovss xmm3, dword ptr [rbp + 4*rax - 144]
	vmovss xmm2, dword ptr [rbp + 4*rax - 640]
	vmulss xmm4, xmm1, xmm3
	vfmadd231ss xmm4, xmm0, xmm2
	vmulss xmm2, xmm1, xmm2
	vfmsub231ss xmm2, xmm0, xmm3
	vmovss dword ptr [rbp + 4*rax - 352], xmm4
	vmovss dword ptr [rbp + 4*rax - 124], xmm2
	inc rax
	jmp .L19d47b
.L19d4bd:
	xor eax, eax
	cmp esi, 2
	sete al
	add qword ptr [rbp - 48], 40
	xor ecx, ecx
	lea eax, [rax + rax - 1]
	mov dword ptr [rbp - 164], eax
	mov eax, dword ptr [rbp - 320]
	mov qword ptr [rbp - 704], rax
.L19d4e3:
	cmp rcx, qword ptr [rbp - 704]
	je .L19d1a3
	imul rax, rcx, 12
	mov qword ptr [rbp - 248], rcx
	inc rcx
	mov qword ptr [rbp - 320], rcx
	lea rdx, [rbp + rax - 560]
	lea rdi, [rbp + rax - 640]
	lea rcx, [rbp + rax - 548]
	lea rax, [rbp + rax - 628]
	mov qword ptr [rbp - 376], rax
	mov eax, dword ptr [rbp - 164]
	mov qword ptr [rbp - 288], rdx
	mov qword ptr [rbp - 440], rdi
	mov qword ptr [rbp - 240], rcx
.L19d547:
	cmp eax, 1
	jg .L19d6ff
	vcvtsi2ss xmm0, xmm15, eax
	mov dword ptr [rbp - 592], eax
	vmovss dword ptr [rbp - 336], xmm0
	push 1
	pop r14
.L19d566:
	cmp r14, rsi
	jge .L19d6f1
	vmovss xmm1, dword ptr [rip + int_23ffc8]
	cmp esi, 2
	je .L19d58f
	mov rax, qword ptr [rbp - 112]
	vmovss xmm0, dword ptr [rbp - 336]
	vmulss xmm1, xmm0, dword ptr [rax + 8*r14 - 4]
.L19d58f:
	mov rax, qword ptr [rbp - 112]
	vmovss xmm0, dword ptr [rbp - 336]
	mov rcx, qword ptr [rbp - 248]
	vmovss dword ptr [rbp - 160], xmm1
	mov rbx, qword ptr [rbp - 288]
	mov r13, qword ptr [rbp - 440]
	mov r15, qword ptr [rbp - 48]
	lea r12, [rbp - 432]
	mov rdi, r12
	vmulss xmm0, xmm0, dword ptr [rax + 8*r14 + 4]
	vmovss xmm3, dword ptr [rbp + 4*rcx - 352]
	vmovss xmm2, dword ptr [rax + 8*r14]
	mov rsi, rbx
	mov rdx, r13
	mov r8, r15
	vmovss dword ptr [rbp - 56], xmm2
	vmulss xmm2, xmm2, xmm3
	vmovss dword ptr [rbp - 272], xmm3
	vmovss dword ptr [rbp - 80], xmm0
	vmovss xmm0, dword ptr [rbp + 4*rcx - 144]
	mov rcx, r13
	vmovss dword ptr [rbp - 192], xmm0
	vmulss xmm0, xmm1, xmm0
	vmovss xmm1, dword ptr [rax + 8*r14 + 8]
	vmovss dword ptr [rbp - 96], xmm1
	vxorps xmm1, xmm1, xmm1
	call add_effect_vertex
	vmovss xmm0, dword ptr [rbp - 192]
	vmovss xmm1, dword ptr [rbp - 272]
	mov rdi, r12
	mov rsi, rbx
	mov rdx, r13
	mov rcx, r13
	mov r8, r15
	vmulss xmm2, xmm1, dword ptr [rbp - 96]
	vmulss xmm0, xmm0, dword ptr [rbp - 80]
	vxorps xmm1, xmm1, xmm1
	call add_effect_vertex
	mov rax, qword ptr [rbp - 320]
	mov r13, qword ptr [rbp - 376]
	mov rbx, qword ptr [rbp - 240]
	mov rdi, r12
	mov r8, r15
	vmovss xmm0, dword ptr [rbp + 4*rax - 144]
	vmovss xmm1, dword ptr [rbp + 4*rax - 352]
	mov rsi, rbx
	mov rdx, r13
	mov rcx, r13
	vmulss xmm2, xmm1, dword ptr [rbp - 96]
	vmovss dword ptr [rbp - 192], xmm0
	vmulss xmm0, xmm0, dword ptr [rbp - 80]
	vmovss dword ptr [rbp - 80], xmm1
	vxorps xmm1, xmm1, xmm1
	call add_effect_vertex
	vmovss xmm0, dword ptr [rbp - 192]
	vmovss xmm1, dword ptr [rbp - 80]
	mov rdi, r12
	mov rsi, rbx
	mov rdx, r13
	mov rcx, r13
	mov r8, r15
	vmulss xmm2, xmm1, dword ptr [rbp - 56]
	vmulss xmm0, xmm0, dword ptr [rbp - 160]
	vxorps xmm1, xmm1, xmm1
	call add_effect_vertex
	mov rsi, qword ptr [rbp - 296]
	inc r14
	jmp .L19d566
.L19d6f1:
	mov eax, dword ptr [rbp - 592]
	add eax, 2
	jmp .L19d547
.L19d6ff:
	mov rcx, qword ptr [rbp - 320]
	mov rdx, qword ptr [rbp - 232]
	jmp .L19d4e3
.L19d712:
	mov rax, qword ptr [rbp - 48]
	xor r15d, r15d
	lea rbx, [rax + 40]
.L19d71d:
	cmp r15d, 12
	je .L19d19c
	push 1
	pop r12
.L19d72b:
	cmp r12d, dword ptr [rbp - 96]
	jge .L19d7af
	xor r13d, r13d
	push 4
	pop r14
.L19d738:
	sub r14d, 1
	jb .L19d7a7
	lea eax, [r13 - 1]
	mov rdi, qword ptr [rbp - 112]
	mov ecx, r12d
	mov rsi, qword ptr [rbp - 48]
	vmovss xmm0, dword ptr [rbp - 80]
	lea rdx, [rip + menu_effects_data_27d880]
	mov r8, rbx
	cmp eax, 2
	mov eax, r15d
	adc eax, 0
	cmp r13d, 2
	sbb ecx, 0
	movsxd rcx, ecx
	vmovss xmm2, dword ptr [rsi + 32]
	vmulss xmm1, xmm0, dword ptr [rdi + 8*rcx + 4]
	vmulss xmm2, xmm2, dword ptr [rdi + 8*rcx + 8]
	lea rdi, [rbp - 432]
	lea rcx, [rbp - 124]
	vmulss xmm0, xmm1, dword ptr [rdx + 8*rax]
	vmulss xmm1, xmm1, dword ptr [rdx + 8*rax + 4]
	lea rdx, [rbp - 352]
	call add_effect_vertex
	inc r13d
	jmp .L19d738
.L19d7a7:
	inc r12d
	jmp .L19d72b
.L19d7af:
	inc r15d
	jmp .L19d71d
.L19d7b7:
	mov esi, dword ptr [rbp - 424]
	mov rdi, qword ptr [rbp - 648]
	call pop_render_state_entry
.L19d7c9:
	mov rdx, qword ptr [rbp - 368]
	inc rdx
	jmp .L19cb78
.L19d7d8:
	add rsp, 680
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size draw_spawn_particles, . - draw_spawn_particles
.endif

// Scales a light value by factors chosen from a visibility bit mask.
.ifndef FROM_C_apply_exposure_bits
	.section .text.apply_exposure_bits,"ax",@progbits
	.globl apply_exposure_bits
	.type apply_exposure_bits,@function
apply_exposure_bits:
	vmovaps xmm1, xmm0
	vmovss xmm0, dword ptr [rip + int_23ff68]
	vdivss xmm1, xmm1, xmm0
	test dil, 8
	je .L19d804
	vmulss xmm0, xmm1, xmm0
.L19d804:
	push 4
	pop rax
	vmovss xmm2, dword ptr [rip + int_23fd10]
.L19d80f:
	test eax, eax
	je .L19d82b
	vsqrtss xmm1, xmm1, xmm1
	vmovaps xmm3, xmm2
	test eax, edi
	je .L19d823
	vmovaps xmm3, xmm1
.L19d823:
	vmulss xmm0, xmm0, xmm3
	shr eax
	jmp .L19d80f
.L19d82b:
	ret
	.size apply_exposure_bits, . - apply_exposure_bits
.endif

// Computes ambient brightness from the game's sun height and weather values.
.ifndef FROM_C_get_scene_light_level
	.section .text.get_scene_light_level,"ax",@progbits
	.globl get_scene_light_level
	.type get_scene_light_level,@function
get_scene_light_level:
	vmovss xmm2, dword ptr [GAME_DB9AB98]
	vmovss xmm0, dword ptr [GAME_DB96D80]
	vxorps xmm1, xmm1, xmm1
	vucomiss xmm2, xmm1
	jbe .L19d864
	vmovss xmm1, dword ptr [rip + int_240980]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x69,0xa9,0x0d,0x0b,0x27,0x0a,0x00
.else
	.byte 0xc4,0xe2,0x69,0xa9,0x0d,0x50,0x27,0x0a,0x00
.endif
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x69,0xa9,0x0d,0x4a,0x29,0x0a,0x00
.else
	.byte 0xc4,0xe2,0x69,0xa9,0x0d,0x8f,0x29,0x0a,0x00
.endif
	jmp .L19d88b
.L19d864:
	vmovss xmm3, dword ptr [rip + int_23fd18]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x69,0xa9,0x1d,0x9b,0x24,0x0a,0x00
.else
	.byte 0xc4,0xe2,0x69,0xa9,0x1d,0xe4,0x24,0x0a,0x00
.endif
	vucomiss xmm3, xmm1
	jbe .L19d88b
	vmulss xmm1, xmm3, dword ptr [rip + menu_effects_int_2401ac]
	vmulss xmm1, xmm3, xmm1
	vmulss xmm1, xmm3, xmm1
.L19d88b:
	vmovss xmm2, dword ptr [rip + int_24005c]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x79,0xa9,0x15,0x30,0x28,0x0a,0x00
.else
	.byte 0xc4,0xe2,0x79,0xa9,0x15,0x75,0x28,0x0a,0x00
.endif
	vminss xmm0, xmm2, dword ptr [rip + int_23fd10]
	vmulss xmm0, xmm0, dword ptr [rip + int_240798]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x71,0xa9,0x05,0x3b,0x32,0x0a,0x00
.else
	.byte 0xc4,0xe2,0x71,0xa9,0x05,0x7c,0x32,0x0a,0x00
.endif
	ret
	.size get_scene_light_level, . - get_scene_light_level
.endif

// Moves a point with its parent object's matrix when it is still close.
.ifndef FROM_C_follow_anchor_point
	.section .text.follow_anchor_point,"ax",@progbits
	.globl follow_anchor_point
	.type follow_anchor_point,@function
follow_anchor_point:
	mov eax, dword ptr [rdx + 8]
	mov dword ptr [rcx + 8], eax
	mov rax, qword ptr [rdx]
	mov qword ptr [rcx], rax
	test esi, esi
	js .L19d96d
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 16
	mov eax, esi
	lea rsi, [rbp - 44]
	mov rbx, rcx
	mov r14, rdx
	shl rax, 5
	lea r12, [rdi + rax + 197672]
	mov r15, qword ptr [r12 + 8]
	mov rdi, r15
	call get_entity_coords_3d
	add r15, 64
	xor eax, eax
.L19d904:
	cmp rax, 3
	je .L19d93a
	vmovss xmm0, dword ptr [r12 + 4*rax + 16]
	xor ecx, ecx
.L19d913:
	cmp rcx, 3
	je .L19d931
	vmovss xmm1, dword ptr [r15 + 4*rcx]
	vfmadd213ss xmm1, xmm0, dword ptr [rbp + 4*rcx - 44]
	vmovss dword ptr [rbp + 4*rcx - 44], xmm1
	inc rcx
	jmp .L19d913
.L19d931:
	inc rax
	add r15, 16
	jmp .L19d904
.L19d93a:
	lea rdi, [rbp - 44]
	mov rsi, r14
	call get_distance_squared
	vmovss xmm1, dword ptr [rip + int_24056c]
	vucomiss xmm1, xmm0
	jbe .L19d961
	mov eax, dword ptr [rbp - 36]
	mov dword ptr [rbx + 8], eax
	mov rax, qword ptr [rbp - 44]
	mov qword ptr [rbx], rax
.L19d961:
	add rsp, 16
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
.L19d96d:
	ret
	.size follow_anchor_point, . - follow_anchor_point
.endif

// Adds a particle with position and velocity.
.ifndef FROM_C_add_particle_simple
	.section .text.add_particle_simple,"ax",@progbits
	.globl add_particle_simple
	.type add_particle_simple,@function
add_particle_simple:
	mov rcx, rdx
	push 1
	pop r8
	mov rdx, rsi
	jmp add_particle
	.size add_particle_simple, . - add_particle_simple
.endif

// Adds a particle and sets two extra size or life values.
.ifndef FROM_C_add_particle_with_life
	.section .text.add_particle_with_life,"ax",@progbits
	.globl add_particle_with_life
	.type add_particle_with_life,@function
add_particle_with_life:
	push rbp
	mov rbp, rsp
	sub rsp, 16
	vmovss dword ptr [rbp - 4], xmm1
	vmovaps xmm1, xmm2
	vmovss dword ptr [rbp - 8], xmm3
	call add_particle
	vmovss xmm0, dword ptr [rbp - 4]
	vmovss xmm1, dword ptr [rbp - 8]
	vmovss dword ptr [rax + 28], xmm0
	vmovss dword ptr [rax + 36], xmm1
	add rsp, 16
	pop rbp
	ret
	.size add_particle_with_life, . - add_particle_with_life
.endif

// Emits eight particles in random directions around a normal.
.ifndef FROM_C_emit_spark_burst
	.section .text.emit_spark_burst,"ax",@progbits
	.globl emit_spark_burst
	.type emit_spark_burst,@function
emit_spark_burst:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 72
	lea r12, [rbp - 76]
	mov rbx, rdx
	xor r15d, r15d
	lea r14, [rbp - 100]
	vmovss dword ptr [rbp - 52], xmm0
	mov qword ptr [rbp - 72], rsi
	mov qword ptr [rbp - 64], rdi
	mov dword ptr [r12], ecx
.L19da26:
	cmp r15, 8
	je .L19db42
	mov rdi, r12
	call random_signed_float
	mov rdi, r12
	vmovss dword ptr [rbp - 44], xmm0
	call random_signed_float
	vmovaps xmm1, xmm0
	xor r13d, r13d
	vmovss dword ptr [rbp - 48], xmm0
.L19da51:
	cmp r13, 3
	je .L19da8c
	cmp r15, 2
	ja .L19da65
	vmovss xmm0, dword ptr [rbx + 4*r13]
	jmp .L19da80
.L19da65:
	mov rdi, r12
	call random_signed_float
	vmovss xmm1, dword ptr [rip + int_240980]
	vfmadd231ss xmm0, xmm1, dword ptr [rbx + 4*r13]
	vmovss xmm1, dword ptr [rbp - 48]
.L19da80:
	vmovss dword ptr [rbp + 4*r13 - 88], xmm0
	inc r13
	jmp .L19da51
.L19da8c:
	vmovss xmm0, dword ptr [rip + int_240af0]
	vmovss xmm2, dword ptr [rbp - 44]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x79,0x99,0x15,0xb6,0x2d,0x0a,0x00
.else
	.byte 0xc4,0xe2,0x79,0x99,0x15,0xf7,0x2d,0x0a,0x00
.endif
	vmovss xmm0, dword ptr [rip + int_2405e4]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x79,0x99,0x0d,0xdd,0x24,0x0a,0x00
.else
	.byte 0xc4,0xe2,0x79,0x99,0x0d,0x22,0x25,0x0a,0x00
.endif
	vmovss xmm0, dword ptr [rip + int_2407e0]
	cmp r15, 3
	jae .L19dadd
	imul rax, r15, 12
	lea rcx, [rip + menu_effects_data_27e4d0]
	vmovss xmm2, dword ptr [rax + rcx]
	vmovss xmm1, dword ptr [rax + rcx + 4]
	vmovss xmm0, dword ptr [rax + rcx + 8]
.L19dadd:
	lea r13, [rbp - 88]
	lea rsi, [rip + menu_effects_data_27e4ac]
	vmovss dword ptr [rbp - 44], xmm2
	vmovss dword ptr [rbp - 48], xmm1
	vmovss dword ptr [rbp - 56], xmm0
	mov rdi, r13
	call normalize_vector_192282
	vmovss xmm0, dword ptr [rbp - 44]
	mov rdi, qword ptr [rbp - 72]
	mov rsi, r13
	mov rdx, r14
	vmulss xmm0, xmm0, dword ptr [rbp - 52]
	call add_scaled_vector
	vmovss xmm1, dword ptr [rbp - 52]
	mov rdi, qword ptr [rbp - 64]
	mov rsi, r14
	lea rdx, [rip + menu_effects_data_27e4b8]
	vmulss xmm0, xmm1, dword ptr [rbp - 48]
	vmulss xmm1, xmm1, dword ptr [rbp - 56]
	call add_particle_simple
	inc r15
	jmp .L19da26
.L19db42:
	add rsp, 72
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size emit_spark_burst, . - emit_spark_burst
.endif

// Takes the next of 1024 particle slots and fills it.
.ifndef FROM_C_add_particle
	.section .text.add_particle,"ax",@progbits
	.globl add_particle
	.type add_particle,@function
add_particle:
	movsxd rax, dword ptr [rdi + 255408]
	cmp rax, 1023
	jg .L19dba4
	lea r9d, [rax + 1]
	imul rax, rax, 56
	mov dword ptr [rdi + 255408], r9d
	lea rax, [rdi + rax + 198056]
	jmp .L19dbab
.L19dba4:
	lea rax, [rip + menu_effects_data_2f5b84]
.L19dbab:
	vmovss xmm3, dword ptr [rsi + 8]
	vmovss xmm2, dword ptr [rcx + 8]
	vmovsd xmm4, qword ptr [rdx + 4]
	vmovsd xmm5, qword ptr [rcx]
	vshufps xmm0, xmm0, xmm1, 0
	vmovddup xmm3, xmm3
	vinsertps xmm3, xmm3, dword ptr [rdx], 48
	vmovlps xmm3, xmm3, qword ptr [rsi]
	vmovups xmmword ptr [rax], xmm3
	vmovsd qword ptr [rax + 16], xmm4
	vmovups xmmword ptr [rax + 24], xmm0
	vmovsd qword ptr [rax + 40], xmm5
	vmovss dword ptr [rax + 48], xmm2
	mov byte ptr [rax + 52], r8b
	mov byte ptr [rax + 53], 0
	and word ptr [rax + 54], 0
	ret
	.size add_particle, . - add_particle
.endif

// Returns elapsed seconds since a start time divided by the duration factor.
.ifndef FROM_C_get_effect_age_scaled
	.section .text.get_effect_age_scaled,"ax",@progbits
	.globl get_effect_age_scaled
	.type get_effect_age_scaled,@function
get_effect_age_scaled:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov rbx, rsi
	mov r14, rdi
	call get_effect_duration_factor
	sub rbx, qword ptr [r14]
	vcvtsi2ss xmm1, xmm15, rbx
	vmulss xmm1, xmm1, dword ptr [rip + int_2408b8]
	vmaxss xmm0, xmm0, dword ptr [rip + int_23fd10]
	vdivss xmm0, xmm1, xmm0
	pop rbx
	pop r14
	pop rbp
	ret
	.size get_effect_age_scaled, . - get_effect_age_scaled
.endif

// Interpolates position, rotation and speed from recorded samples at a time.
.ifndef FROM_C_sample_motion_history
	.section .text.sample_motion_history,"ax",@progbits
	.globl sample_motion_history
	.type sample_motion_history,@function
sample_motion_history:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	mov r10d, dword ptr [rdi + 84]
	mov rax, qword ptr [rdi]
	mov r9d, esi
	mov qword ptr [rbp - 56], rcx
	xor ecx, ecx
	mov rbx, r8
	mov r14, rdx
	mov r12d, 200
	sub r9d, eax
	cmp rsi, rax
	mov r11d, r10d
	lea eax, [r10 - 1]
	mov r13d, r10d
	cmovbe r9d, ecx
	sub r11d, 200
	mov r8d, eax
	cmovb r11d, ecx
	add rdi, 100
	cmp r11d, eax
	cmovb r8d, r11d
.L19dc84:
	xor edx, edx
	mov esi, eax
	mov ecx, r13d
	div r12d
	cmp esi, r11d
	jbe .L19dcae
	imul edx, eax, 4294967096
	lea eax, [rsi - 1]
	lea r13d, [rcx - 1]
	add edx, esi
	imul r15, rdx, 24
	cmp dword ptr [rdi + r15], r9d
	ja .L19dc84
	jmp .L19dcbc
.L19dcae:
	mov r11d, 200
	mov eax, r8d
	xor edx, edx
	div r11d
.L19dcbc:
	imul r12, rdx, 24
	inc esi
	add r12, rdi
	mov r13, r12
	cmp esi, r10d
	jae .L19dce2
	mov esi, 200
	mov eax, ecx
	xor edx, edx
	div esi
	imul rax, rdx, 24
	add rdi, rax
	mov r13, rdi
.L19dce2:
	mov eax, dword ptr [r13]
	mov ecx, dword ptr [r12]
	vmovss xmm1, dword ptr [rip + int_2408b8]
	sub eax, ecx
	sub r9d, ecx
	vcvtsi2ss xmm0, xmm15, rax
	vmulss xmm3, xmm0, xmm1
	vxorps xmm0, xmm0, xmm0
	ja .L19dd0c
	vxorps xmm1, xmm1, xmm1
	jmp .L19dd19
.L19dd0c:
	vcvtsi2ss xmm2, xmm15, r9
	vmulss xmm1, xmm2, xmm1
	vdivss xmm1, xmm1, xmm3
.L19dd19:
	vcmpltss xmm0, xmm0, xmm3
	vmovss dword ptr [rbp - 44], xmm3
	vpmovsxwd xmm3, qword ptr [r13 + 16]
	vandps xmm2, xmm0, xmm1
	vpmovsxwd xmm0, qword ptr [r12 + 16]
	vbroadcastss xmm1, dword ptr [rip + menu_effects_int_2401b0]
	vmovaps xmmword ptr [rbp - 80], xmm2
	vcvtdq2ps xmm3, xmm3
	vcvtdq2ps xmm0, xmm0
	vmulps xmm0, xmm0, xmm1
	vmulps xmm1, xmm3, xmm1
	call slerp_quaternions
	vmovss xmm3, dword ptr [rbp - 44]
	mov rax, qword ptr [rbp - 56]
	vmovups xmmword ptr [rax], xmm0
	xor eax, eax
.L19dd66:
	cmp rax, 3
	je .L19ddb0
	vmovss xmm1, dword ptr [r12 + 4*rax + 4]
	vmovss xmm2, dword ptr [r13 + 4*rax + 4]
	vxorps xmm0, xmm0, xmm0
	vucomiss xmm3, xmm0
	vsubss xmm2, xmm2, xmm1
	vfmadd132ss xmm2, xmm1, dword ptr [rbp - 80]
	vmovss dword ptr [r14 + 4*rax], xmm2
	jbe .L19dda6
	vmovss xmm0, dword ptr [r13 + 4*rax + 4]
	vsubss xmm0, xmm0, dword ptr [r12 + 4*rax + 4]
	vdivss xmm0, xmm0, xmm3
.L19dda6:
	vmovss dword ptr [rbx + 4*rax], xmm0
	inc rax
	jmp .L19dd66
.L19ddb0:
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size sample_motion_history, . - sample_motion_history
.endif

// Returns a duration multiplier from the speed setting.
.ifndef FROM_C_get_effect_duration_factor
	.section .text.get_effect_duration_factor,"ax",@progbits
	.globl get_effect_duration_factor
	.type get_effect_duration_factor,@function
get_effect_duration_factor:
	mov eax, dword ptr [rip + time_effect_duration_choice]
	cmp eax, 3
	ja .L19dddf
	mov eax, dword ptr [rip + time_effect_duration_choice]
	inc eax
	vcvtsi2ss xmm0, xmm15, eax
	vmulss xmm0, xmm0, dword ptr [rip + int_240138]
	ret
.L19dddf:
	vmovss xmm0, dword ptr [rip + int_23fd10]
	ret
	.size get_effect_duration_factor, . - get_effect_duration_factor
.endif

// Adds a particle with a normalized direction, color kind and size.
.ifndef FROM_C_add_directed_particle
	.section .text.add_directed_particle,"ax",@progbits
	.globl add_directed_particle
	.type add_directed_particle,@function
add_directed_particle:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 56
	vmovss dword ptr [rbp - 56], xmm2
	vmovss dword ptr [rbp - 48], xmm1
	vmovsd xmm2, qword ptr [rcx]
	vmovss xmm1, dword ptr [rip + int_23fd10]
	mov dword ptr [rbp - 52], esi
	lea r14, [rbp - 88]
	lea rsi, [rbp - 72]
	mov r13, rdi
	mov ebx, r9d
	mov r15, r8
	vmovss dword ptr [rbp - 44], xmm0
	mov r12, rdx
	mov rdi, r14
	vmovsd qword ptr [r14], xmm2
	vmovlps qword ptr [rsi], xmm1
	and dword ptr [r14 + 8], 0
	and dword ptr [rsi + 8], 0
	call normalize_vector_192282
	vmovss xmm0, dword ptr [rbp - 44]
	vmovss xmm1, dword ptr [rbp - 48]
	or ebx, 16
	mov rdi, r13
	mov rsi, r12
	mov rdx, r14
	mov rcx, r15
	mov r8d, ebx
	call add_particle
	vmovss xmm0, dword ptr [rbp - 56]
	mov ecx, dword ptr [rbp - 52]
	vmovss dword ptr [rax + 36], xmm0
	mov byte ptr [rax + 53], cl
	add rsp, 56
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size add_directed_particle, . - add_directed_particle
.endif

// Builds a request record from an entry and looks up its object.
.ifndef FROM_C_resolve_effect_resource
	.section .text.resolve_effect_resource,"ax",@progbits
	.globl resolve_effect_resource
	.type resolve_effect_resource,@function
resolve_effect_resource:
	push rbp
	mov rbp, rsp
	sub rsp, 208
	lea rax, [rbp - 208]
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [rax + 160], ymm0
	vmovups ymmword ptr [rax + 128], ymm0
	vmovups ymmword ptr [rax + 96], ymm0
	vmovups ymmword ptr [rax + 64], ymm0
	vmovups ymmword ptr [rax + 32], ymm0
	vmovups ymmword ptr [rax], ymm0
	and qword ptr [rax + 192], 0
	mov ecx, dword ptr [rdi + 64]
	mov dword ptr [rax + 12], ecx
	mov rcx, qword ptr [rdi + 56]
	mov rdi, rax
	mov qword ptr [rax + 24], rcx
	vzeroupper
	call resolve_hit_target_slot
	add rsp, 208
	pop rbp
	ret
	.size resolve_effect_resource, . - resolve_effect_resource
.endif

// Frees effect entries that no active particle group uses anymore.
.ifndef FROM_C_release_finished_effect_entities
	.section .text.release_finished_effect_entities,"ax",@progbits
	.globl release_finished_effect_entities
	.type release_finished_effect_entities,@function
release_finished_effect_entities:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov ebx, edi
	xor eax, eax
	mov r14d, 255529
	lea r15, [rip + effect_entity_slots]
.L19df07:
	cmp rax, 8
	je .L19dfae
	mov rdx, qword ptr [rip + spawn_particle_data]
	lea r12, [rax + 1]
	xor ecx, ecx
	xor esi, esi
	add rdx, r14
.L19df23:
	test ebx, ebx
	jne .L19df4a
	cmp rsi, 24
	jae .L19df4a
	movsx rdi, byte ptr [rdx]
	xor r8d, r8d
	cmp r12, rdi
	sete r8b
	inc rsi
	add rdx, 4904
	or ecx, r8d
	jmp .L19df23
.L19df4a:
	imul rax, rax, 24
	cmp byte ptr [rax + r15 + 20], 0
	lea r13, [r15 + rax]
	mov rax, r12
	je .L19df07
	mov rax, r12
	test ecx, ecx
	jne .L19df07
	cmp byte ptr [r13 + 8], 0
	je .L19df88
	mov edi, dword ptr [r13]
	call get_entity_by_script_index
	test rax, rax
	je .L19dfa1
	mov rdi, rax
	call remove_entity_from_world
	cmp byte ptr [r13 + 8], 0
	jne .L19dfa1
.L19df88:
	mov ecx, dword ptr [rip + menu_frame_counter]
	sub ecx, dword ptr [r13 + 16]
	mov rax, r12
	cmp ecx, 601
	jb .L19df07
.L19dfa1:
	mov byte ptr [r13 + 20], 0
	mov rax, r12
	jmp .L19df07
.L19dfae:
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size release_finished_effect_entities, . - release_finished_effect_entities
.endif

// Pushes a pointer onto the game's release queue after a short delay.
.ifndef FROM_C_queue_deferred_release
	.section .text.queue_deferred_release,"ax",@progbits
	.globl queue_deferred_release
	.type queue_deferred_release,@function
queue_deferred_release:
	cmp qword ptr [rdi], 0
	je .L19e033
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov ecx, dword ptr [rip + menu_frame_counter]
	sub ecx, dword ptr [rdi + 20]
	mov rbx, rdi
	xor eax, eax
	cmp ecx, 16
	jb .L19e02c
	mov eax, GAME_CODE_401050
	mov edi, GAME_E7B5380
	call rax
	mov eax, dword ptr [GAME_E7B53A4]
	inc eax
	and eax, 4095
	cmp eax, dword ptr [GAME_E7B53A0]
	je .L19e017
	mov rcx, qword ptr [rbx]
	mov edx, eax
	mov qword ptr [8*rdx + GAME_E7B53B0], rcx
	mov dword ptr [GAME_E7B53A4], eax
	and qword ptr [rbx], 0
.L19e017:
	mov eax, GAME_CODE_401000
	mov edi, GAME_E7B5380
	call rax
	xor eax, eax
	cmp qword ptr [rbx], 0
	sete al
.L19e02c:
	add rsp, 8
	pop rbx
	pop rbp
	ret
.L19e033:
	push 1
	pop rax
	ret
	.size queue_deferred_release, . - queue_deferred_release
.endif

// Passes the effect state to the sky exposure probe.
.ifndef FROM_C_update_sky_probe
	.section .text.update_sky_probe,"ax",@progbits
	.globl update_sky_probe
	.type update_sky_probe,@function
update_sky_probe:
	mov rdx, qword ptr [rsi + 48]
	lea rax, [rdi + 255412]
	lea r8, [rdi + 255416]
	lea rcx, [rsi + 16]
	mov rdi, rax
	mov rsi, r8
	jmp probe_sky_exposure
	.size update_sky_probe, . - update_sky_probe
.endif

// Unsure: returns the game table index plus one for a set bit.
.ifndef FROM_C_get_resource_slot_index
	.section .text.get_resource_slot_index,"ax",@progbits
	.globl get_resource_slot_index
	.type get_resource_slot_index,@function
get_resource_slot_index:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov r12, qword ptr [GAME_DC27998]
	mov r15, qword ptr [GAME_DC279A8]
	mov r14d, edi
	mov rdi, r12
	call is_valid_pointer
	xor ebx, ebx
	test eax, eax
	je .L19fdde
	mov rdi, r15
	call is_valid_pointer
	test eax, eax
	je .L19fdde
	push 32
	pop rcx
	mov eax, r14d
	cdq
	idiv ecx
	cdqe
	mov eax, dword ptr [r12 + 4*rax]
	bt eax, r14d
	jae .L19fdde
	movsxd rax, r14d
	movzx ebx, word ptr [r15 + 2*rax]
	inc ebx
.L19fdde:
	mov eax, ebx
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size get_resource_slot_index, . - get_resource_slot_index
.endif

// Unsure: updates 2048 entries' indices and visits the game's objects if any changed.
.ifndef FROM_C_refresh_tracked_drawables
	.section .text.refresh_tracked_drawables,"ax",@progbits
	.globl refresh_tracked_drawables
	.type refresh_tracked_drawables,@function
refresh_tracked_drawables:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov r12d, 378276
	add r12, qword ptr [rip + spawn_particle_data]
	mov ebx, esi
	mov r14, rdi
	xor r15d, r15d
	xor r13d, r13d
	mov qword ptr [rbp - 48], rdi
.L19fe13:
	cmp r15, 2048
	je .L19fe4a
	cmp qword ptr [r12 - 12], r14
	jbe .L19fe41
	mov edi, r15d
	call get_resource_slot_index
	test eax, eax
	je .L19fe41
	test ebx, ebx
	jne .L19fe39
	cmp dword ptr [r12], eax
	je .L19fe41
.L19fe39:
	mov dword ptr [r12], eax
	push 1
	pop r13
.L19fe41:
	inc r15
	add r12, 16
	jmp .L19fe13
.L19fe4a:
	test r13d, r13d
	je .L19fe79
	mov eax, GAME_CODE_401050
	mov edi, GAME_EAB6F10
	call rax
	lea rsi, [rip + visit_drawable_block]
	lea rdi, [rbp - 48]
	mov eax, GAME_CODE_3505880
	call rax
	mov eax, GAME_CODE_401000
	mov edi, GAME_EAB6F10
	call rax
.L19fe79:
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size refresh_tracked_drawables, . - refresh_tracked_drawables
.endif

// Iteration callback that walks the items of one block.
.ifndef FROM_C_visit_drawable_block
	.section .text.visit_drawable_block,"ax",@progbits
	.globl visit_drawable_block
	.type visit_drawable_block,@function
visit_drawable_block:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rsi
	mov ecx, edx
	mov rsi, rdi
	lea rdx, [rip + count_matching_drawable]
	mov eax, GAME_CODE_859C0D0
	mov rdi, rbx
	call rax
	xor eax, eax
	cmp dword ptr [rbx + 96], 0
	sete al
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size visit_drawable_block, . - visit_drawable_block
.endif

// Unsure: per item callback that counts items matching a tracked entry.
.ifndef FROM_C_count_matching_drawable
	.section .text.count_matching_drawable,"ax",@progbits
	.globl count_matching_drawable
	.type count_matching_drawable,@function
count_matching_drawable:
	mov rax, rsi
	sub rax, qword ptr [GAME_DC27990]
	xor ecx, ecx
	cmp rax, 557055
	ja .L19ff14
	mov r8d, 272
	xor edx, edx
	xor ecx, ecx
	div r8d
	mov rdx, qword ptr [rip + spawn_particle_data]
	shl eax, 4
	mov rax, qword ptr [rdx + rax + 378264]
	cmp rax, qword ptr [rdi]
	jbe .L19ff14
	cmp qword ptr [rsi + 104], 0
	jne .L19ff14
	mov rax, qword ptr [rsi + 96]
	test rax, rax
	je .L19ff09
	test byte ptr [rax + 292], 68
	jne .L19ff14
.L19ff09:
	xor ecx, ecx
	inc dword ptr [rip + menu_effects_int_2f5d9c]
	setne cl
.L19ff14:
	mov eax, ecx
	ret
	.size count_matching_drawable, . - count_matching_drawable
.endif

// Appends time, position and rotation to a ring of 200 samples.
.ifndef FROM_C_record_motion_sample
	.section .text.record_motion_sample,"ax",@progbits
	.globl record_motion_sample
	.type record_motion_sample,@function
record_motion_sample:
	mov eax, dword ptr [rdi + 84]
	mov r8, rdx
	mov r10d, 200
	vmovss xmm0, dword ptr [rip + int_23ff0c]
	xor r9d, r9d
	lea edx, [rax + 1]
	mov dword ptr [rdi + 84], edx
	xor edx, edx
	div r10d
	imul rax, rdx, 24
	sub esi, dword ptr [rdi]
	lea rax, [rdi + rax + 100]
	mov dword ptr [rax], esi
	mov rdx, qword ptr [r8]
	mov qword ptr [rax + 4], rdx
	mov edx, dword ptr [r8 + 8]
	mov dword ptr [rax + 12], edx
.L19ff54:
	cmp r9, 4
	je .L19ff6f
	vmulss xmm1, xmm0, dword ptr [rcx + 4*r9]
	vcvttss2si edx, xmm1
	mov word ptr [rax + 2*r9 + 16], dx
	inc r9
	jmp .L19ff54
.L19ff6f:
	ret
	.size record_motion_sample, . - record_motion_sample
.endif

// Packs four floats into a 32 bit color.
.ifndef FROM_C_pack_float_color
	.section .text.pack_float_color,"ax",@progbits
	.globl pack_float_color
	.type pack_float_color,@function
pack_float_color:
	vmovss xmm1, dword ptr [rip + int_23fd10]
	vmovss xmm2, dword ptr [rip + int_240660]
	vmovss xmm3, dword ptr [rip + int_240138]
	xor eax, eax
	vxorps xmm0, xmm0, xmm0
	xor ecx, ecx
.L1a00df:
	cmp rcx, 32
	je .L1a0117
	vmovss xmm4, dword ptr [rdi]
	xor edx, edx
	vucomiss xmm0, xmm4
	ja .L1a0106
	vucomiss xmm4, xmm1
	mov edx, 255
	ja .L1a0106
	vfmadd213ss xmm4, xmm2, xmm3
	vcvttss2si rdx, xmm4
.L1a0106:
	shlx edx, edx, ecx
	add rcx, 8
	add rdi, 4
	or eax, edx
	jmp .L1a00df
.L1a0117:
	ret
	.size pack_float_color, . - pack_float_color
.endif

// Interpolates a color from a gradient table and scales it.
.ifndef FROM_C_sample_color_ramp
	.section .text.sample_color_ramp,"ax",@progbits
	.globl sample_color_ramp
	.type sample_color_ramp,@function
sample_color_ramp:
	vmovss xmm2, dword ptr [rip + int_2403f0]
	vxorps xmm3, xmm3, xmm3
	lea rax, [rip + menu_effects_data_27e6e0]
	vminss xmm2, xmm2, xmm0
	vcmpltss xmm0, xmm0, xmm3
	vandnps xmm0, xmm0, xmm2
	push -1
	pop rcx
.L1a025e:
	vmovss xmm2, dword ptr [rax]
	add rax, 16
	inc rcx
	vucomiss xmm0, xmm2
	ja .L1a025e
	mov ecx, ecx
	lea rdx, [rip + menu_effects_data_27e6d0]
	add rax, -12
	shl rcx, 4
	lea rcx, [rcx + rdx + 4]
	xor edx, edx
	vmovss xmm3, dword ptr [rcx - 4]
	vsubss xmm0, xmm0, xmm3
	vsubss xmm2, xmm2, xmm3
	vdivss xmm0, xmm0, xmm2
.L1a0298:
	cmp rdx, 3
	je .L1a02c2
	vmovss xmm3, dword ptr [rax]
	vmovss xmm2, dword ptr [rcx + 4*rdx]
	add rax, 4
	vsubss xmm3, xmm3, xmm2
	vfmadd213ss xmm3, xmm0, xmm2
	vmulss xmm2, xmm1, xmm3
	vmovss dword ptr [rdi + 4*rdx], xmm2
	inc rdx
	jmp .L1a0298
.L1a02c2:
	ret
	.size sample_color_ramp, . - sample_color_ramp
.endif

// Casts a rotating upward ray each call and counts how many of eight are open.
.ifndef FROM_C_probe_sky_exposure
	.section .text.probe_sky_exposure,"ax",@progbits
	.globl probe_sky_exposure
	.type probe_sky_exposure,@function
probe_sky_exposure:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	mov eax, dword ptr [rdi]
	mov r15, rcx
	mov rbx, rsi
	mov rcx, rdx
	mov r14, rdi
	lea esi, [rax + 1]
	mov dword ptr [rdi], esi
	push 12
	pop rdi
	xor edx, edx
	div edi
	test edx, edx
	jne .L1a05fd
	mov eax, esi
	xor edx, edx
	lea r13, [rbp - 72]
	div edi
	mov rdi, rcx
	mov rsi, r13
	mov r12d, eax
	and r12d, 3
	call get_entity_coords_3d
	vmovss xmm0, dword ptr [r13 + 8]
	lea rax, [rip + menu_effects_data_2452c0]
	vbroadcastss xmm3, dword ptr [rip + int_240238]
	lea rsi, [rbp - 56]
	mov rdi, r13
	mov edx, 131073
	mov rcx, r15
	xor r8d, r8d
	xor r9d, r9d
	vaddss xmm0, xmm0, dword ptr [rip + int_240034]
	vmovsd xmm2, qword ptr [rax + 8*r12]
	vmovss dword ptr [r13 + 8], xmm0
	vaddss xmm0, xmm0, dword ptr [rip + int_240238]
	vmovsd xmm1, qword ptr [r13]
	vfmadd213ps xmm3, xmm2, xmm1
	vmovlps qword ptr [rsi], xmm3
	vmovss dword ptr [rsi + 8], xmm0
	call cast_ray
	xor eax, 1
	cmp dword ptr [r14], 1
	jne .L1a05e9
	imul eax, eax, 255
	jmp .L1a05ee
.L1a05e9:
	mov ecx, dword ptr [rbx]
	lea eax, [rax + 2*rcx]
.L1a05ee:
	mov dword ptr [rbx], eax
	movzx eax, al
	popcnt eax, eax
	mov dword ptr [rip + sky_exposure_bits], eax
.L1a05fd:
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size probe_sky_exposure, . - probe_sky_exposure
.endif

// Computes an effect's end time, longer for larger distances.
.ifndef FROM_C_get_distance_based_end_time
	.section .text.get_distance_based_end_time,"ax",@progbits
	.globl get_distance_based_end_time
	.type get_distance_based_end_time,@function
get_distance_based_end_time:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	add rdi, 24
	vmovss dword ptr [rbp - 12], xmm0
	lea rsi, [rbx + 36]
	call get_vector_distance
	vminss xmm0, xmm0, dword ptr [rip + int_240b2c]
	vmovss xmm1, dword ptr [rip + int_23fd28]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x79,0xa9,0x0d,0x87,0x87,0x09,0x00
.else
	.byte 0xc4,0xe2,0x79,0xa9,0x0d,0xcc,0x87,0x09,0x00
.endif
	vmulss xmm0, xmm1, dword ptr [rbp - 12]
	vmulss xmm0, xmm0, dword ptr [rip + int_2404f4]
	vcvttss2si rcx, xmm0
	vsubss xmm0, xmm0, dword ptr [rip + int_240254]
	mov rdx, rcx
	sar rdx, 63
	vcvttss2si rax, xmm0
	and rax, rdx
	or rax, rcx
	add rax, qword ptr [rbx]
	mov rcx, qword ptr [rbx + 8]
	cmp rcx, rax
	cmova rax, rcx
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size get_distance_based_end_time, . - get_distance_based_end_time
.endif

// Finds or creates one of 12 anchor objects that particles follow.
.ifndef FROM_C_get_particle_anchor_slot
	.section .text.get_particle_anchor_slot,"ax",@progbits
	.globl get_particle_anchor_slot
	.type get_particle_anchor_slot,@function
get_particle_anchor_slot:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 88
	movsxd r13, dword ptr [rdi + 255404]
	mov r14d, ecx
	mov r15d, esi
	lea rsi, [rdi + 197672]
	lea rcx, [rdi + 197680]
	mov eax, r13d
	sar eax, 31
	andn r12d, eax, r13d
	xor eax, eax
.L1a7bb3:
	cmp r12, rax
	je .L1a7bcd
	cmp dword ptr [rcx - 8], r15d
	jne .L1a7bc4
	cmp dword ptr [rcx - 4], r14d
	je .L1a7c25
.L1a7bc4:
	inc rax
	add rcx, 32
	jmp .L1a7bb3
.L1a7bcd:
	push -1
	pop rbx
	cmp r13d, 12
	je .L1a7d07
	lea eax, [r13 + 1]
	shl r13, 5
	vxorps xmm0, xmm0, xmm0
	mov qword ptr [rbp - 48], rsi
	mov dword ptr [rdi + 255404], eax
	mov dword ptr [rsi + r13], r15d
	mov dword ptr [rsi + r13 + 4], r14d
	and qword ptr [rsi + r13 + 24], 0
	vmovups xmmword ptr [rsi + r13 + 8], xmm0
	mov edi, r15d
	mov rsi, rdx
	call resolve_ped_handle
	test rax, rax
	je .L1a7c40
	mov eax, GAME_CODE_798130
	mov edi, r15d
	call rax
	mov r15, rax
	jmp .L1a7c43
.L1a7c25:
	cmp rax, 11
	ja .L1a7c38
	cmp qword ptr [rcx], 1
	sbb ebx, ebx
	or ebx, eax
	jmp .L1a7d07
.L1a7c38:
	push -1
	pop rbx
	jmp .L1a7d07
.L1a7c40:
	xor r15d, r15d
.L1a7c43:
	mov rdi, r15
	call is_valid_pointer
	test eax, eax
	je .L1a7c67
	add r15, 5136
	mov eax, GAME_CODE_792A50
	xor esi, esi
	mov rdi, r15
	call rax
	mov r15, rax
	jmp .L1a7c6a
.L1a7c67:
	xor r15d, r15d
.L1a7c6a:
	mov rdi, r15
	call is_valid_pointer
	test eax, eax
	je .L1a7c85
	cmp dword ptr [r15 + 16], r14d
	jne .L1a7c85
	mov r14, qword ptr [r15 + 832]
	jmp .L1a7c88
.L1a7c85:
	xor r14d, r14d
.L1a7c88:
	mov rdi, r14
	call is_valid_pointer
	test eax, eax
	je .L1a7d07
	cmp byte ptr [r14 + 48], 4
	jne .L1a7d07
	mov rax, qword ptr [rbp - 48]
	lea rsi, [rbp - 128]
	mov rdi, r15
	lea rbx, [rax + r13]
	lea r13, [rax + r13 + 8]
	call get_entity_bone_matrix
	lea rsi, [rbp - 60]
	mov rdi, r14
	call get_entity_coords_3d
	lea rax, [r14 + 64]
	xor ecx, ecx
.L1a7cc6:
	cmp rcx, 3
	je .L1a7d00
	vmovss xmm0, dword ptr [rbx + 4*rcx + 16]
	xor edx, edx
.L1a7cd4:
	cmp rdx, 3
	je .L1a7cf7
	vmovss xmm1, dword ptr [rbp + 4*rdx - 80]
	vsubss xmm1, xmm1, dword ptr [rbp + 4*rdx - 60]
	vfmadd231ss xmm0, xmm1, dword ptr [rax + 4*rdx]
	inc rdx
	vmovss dword ptr [rbx + 4*rcx + 16], xmm0
	jmp .L1a7cd4
.L1a7cf7:
	inc rcx
	add rax, 16
	jmp .L1a7cc6
.L1a7d00:
	mov qword ptr [r13], r14
	mov ebx, r12d
.L1a7d07:
	mov eax, ebx
	add rsp, 88
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size get_particle_anchor_slot, . - get_particle_anchor_slot
.endif

// Draws a warm orange light with range and intensity at a point.
.ifndef FROM_C_draw_orange_light
	.section .text.draw_orange_light,"ax",@progbits
	.globl draw_orange_light
	.type draw_orange_light,@function
draw_orange_light:
	push rbp
	mov rbp, rsp
	sub rsp, 64
	lea rsi, [rbp - 64]
	vinsertps xmm0, xmm0, xmm1, 42
	mov qword ptr [rsi + 16], 255
	mov qword ptr [rsi + 24], 176
	mov qword ptr [rsi + 32], 92
	vmovups xmmword ptr [rsi + 40], xmm0
	vmovss xmm0, dword ptr [rdi + 8]
	vmovsd xmm1, qword ptr [rdi]
	vmovsd qword ptr [rsi], xmm1
	vmovss dword ptr [rsi + 8], xmm0
	and dword ptr [rsi + 12], 0
	push 7
	pop rdx
	mov edi, NATIVE_DRAW_LIGHT_WITH_RANGE
	call call_native_no_result_buffer
	add rsp, 64
	pop rbp
	ret
	.size draw_orange_light, . - draw_orange_light
.endif

// Returns seconds elapsed for an effect including its offset.
.ifndef FROM_C_get_effect_elapsed_seconds
	.section .text.get_effect_elapsed_seconds,"ax",@progbits
	.globl get_effect_elapsed_seconds
	.type get_effect_elapsed_seconds,@function
get_effect_elapsed_seconds:
	mov rax, qword ptr [rdi + 32]
	sub rax, rsi
	vcvtsi2ss xmm1, xmm15, rax
	vmovss xmm0, dword ptr [rip + int_2408b8]
	vfmadd213ss xmm0, xmm1, dword ptr [rdi + 40]
	ret
	.size get_effect_elapsed_seconds, . - get_effect_elapsed_seconds
.endif

// Returns the entity an effect is bound to if it is still the same.
.ifndef FROM_C_resolve_effect_entity
	.section .text.resolve_effect_entity,"ax",@progbits
	.globl resolve_effect_entity
	.type resolve_effect_entity,@function
resolve_effect_entity:
	movsx rax, byte ptr [rdi + 97]
	test rax, rax
	je .L1a7e65
	imul rcx, rax, 24
	lea rax, [rip + effect_entity_slots]
	cmp byte ptr [rcx + rax - 16], 0
	je .L1a7e65
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	add rax, rcx
	mov rbx, rdi
	mov edi, dword ptr [rax - 24]
	call get_entity_by_script_index
	test rax, rax
	je .L1a7e68
	cmp byte ptr [rax + 48], 4
	mov r14, rax
	jne .L1a7e68
	mov rdi, r14
	call get_entity_model_hash
	mov rcx, rax
	xor eax, eax
	cmp rcx, qword ptr [rbx + 16]
	cmove rax, r14
	jmp .L1a7e6a
.L1a7e65:
	xor eax, eax
	ret
.L1a7e68:
	xor eax, eax
.L1a7e6a:
	pop rbx
	pop r14
	pop rbp
	ret
	.size resolve_effect_entity, . - resolve_effect_entity
.endif

// Draws a light with a given color and intensity at a point.
.ifndef FROM_C_draw_colored_light
	.section .text.draw_colored_light,"ax",@progbits
	.globl draw_colored_light
	.type draw_colored_light,@function
draw_colored_light:
	push rbp
	mov rbp, rsp
	sub rsp, 64
	vxorps xmm2, xmm2, xmm2
	vmovaps xmmword ptr [rbp - 48], xmm2
	and qword ptr [rbp - 32], 0
	mov eax, dword ptr [rip + menu_effects_int_2cb7fc]
	vcvtsi2ss xmm2, xmm15, rax
	vmulss xmm1, xmm1, xmm2
	vmulss xmm1, xmm1, dword ptr [rip + int_2403c8]
	vinsertps xmm0, xmm0, xmm1, 42
	vmovups xmmword ptr [rbp - 24], xmm0
	push 2
	pop rax
	vmovss xmm0, dword ptr [rip + int_240660]
	vmovss xmm1, dword ptr [rip + int_240254]
.L1a8496:
	cmp rax, 5
	je .L1a84cb
	vsqrtss xmm2, xmm15, dword ptr [rsi + 4*rax - 8]
	vmulss xmm2, xmm2, xmm0
	vcvttss2si rcx, xmm2
	vsubss xmm2, xmm2, xmm1
	vcvttss2si r8, xmm2
	mov rdx, rcx
	sar rdx, 63
	and r8, rdx
	or r8, rcx
	mov qword ptr [rbp + 8*rax - 64], r8
	inc rax
	jmp .L1a8496
.L1a84cb:
	vmovss xmm0, dword ptr [rdi + 8]
	vmovsd xmm1, qword ptr [rdi]
	lea rsi, [rbp - 64]
	vmovsd qword ptr [rsi], xmm1
	vmovss dword ptr [rsi + 8], xmm0
	and dword ptr [rsi + 12], 0
	push 7
	pop rdx
	mov edi, NATIVE_DRAW_LIGHT_WITH_RANGE
	call call_native_no_result_buffer
	add rsp, 64
	pop rbp
	ret
	.size draw_colored_light, . - draw_colored_light
.endif

// Appends a point to a ring of 1024 trail points.
.ifndef FROM_C_add_trail_point
	.section .text.add_trail_point,"ax",@progbits
	.globl add_trail_point
	.type add_trail_point,@function
add_trail_point:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 16
	mov rbx, rdi
	add rdi, 45064
	mov r14d, ecx
	vmovss dword ptr [rbp - 44], xmm2
	vmovss dword ptr [rbp - 40], xmm1
	vmovss dword ptr [rbp - 36], xmm0
	mov r15, rdx
	mov r12, rsi
	call random_unit_float
	mov eax, dword ptr [rbx + 45056]
	mov ecx, dword ptr [rbx + 45064]
	vmovss xmm2, dword ptr [rbp - 40]
	lea edx, [rax + 1]
	mov esi, eax
	add eax, 4294966273
	mov dword ptr [rbx + 45056], edx
	and esi, 1023
	vmovss xmm0, dword ptr [r12 + 8]
	vmovsd xmm1, qword ptr [r15 + 4]
	imul rsi, rsi, 44
	vmovddup xmm0, xmm0
	vinsertps xmm0, xmm0, dword ptr [r15], 48
	vmovlps xmm0, xmm0, qword ptr [r12]
	vmovups xmmword ptr [rbx + rsi], xmm0
	vmovsd qword ptr [rbx + rsi + 16], xmm1
	vmovss xmm1, dword ptr [rbp - 36]
	vmovss dword ptr [rbx + rsi + 24], xmm1
	vmovss xmm1, dword ptr [rbp - 44]
	vmovss dword ptr [rbx + rsi + 28], xmm2
	vmovss dword ptr [rbx + rsi + 32], xmm1
	mov dword ptr [rbx + rsi + 36], ecx
	mov dword ptr [rbx + rsi + 40], r14d
	mov ecx, dword ptr [rbx + 45060]
	sub edx, ecx
	cmp edx, 1025
	cmovb eax, ecx
	mov dword ptr [rbx + 45060], eax
	add rsp, 16
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size add_trail_point, . - add_trail_point
.endif

// Returns -1 or 1 for which end of the trail is closer to a point.
.ifndef FROM_C_get_nearer_trail_end
	.section .text.get_nearer_trail_end,"ax",@progbits
	.globl get_nearer_trail_end
	.type get_nearer_trail_end,@function
get_nearer_trail_end:
	mov ecx, dword ptr [rdi + 45056]
	mov eax, dword ptr [rdi + 45060]
	vxorps xmm0, xmm0, xmm0
	xor edx, edx
	dec ecx
	and eax, 1023
	and ecx, 1023
	imul rax, rax, 44
	imul rcx, rcx, 44
	add rax, rdi
	add rcx, rdi
.L1a8614:
	cmp rdx, 3
	je .L1a8643
	vmovss xmm1, dword ptr [rax + 4*rdx]
	vmovss xmm2, dword ptr [rsi + 4*rdx]
	vmovss xmm3, dword ptr [rcx + 4*rdx]
	inc rdx
	vsubss xmm1, xmm1, xmm2
	vsubss xmm2, xmm3, xmm2
	vmulss xmm2, xmm2, xmm2
	vfmsub231ss xmm2, xmm1, xmm1
	vaddss xmm0, xmm0, xmm2
	jmp .L1a8614
.L1a8643:
	vxorps xmm1, xmm1, xmm1
	xor eax, eax
	vucomiss xmm0, xmm1
	seta al
	lea eax, [rax + rax - 1]
	ret
	.size get_nearer_trail_end, . - get_nearer_trail_end
.endif

// Returns a trail point counted from either end.
.ifndef FROM_C_get_trail_point
	.section .text.get_trail_point,"ax",@progbits
	.globl get_trail_point
	.type get_trail_point,@function
get_trail_point:
	mov rax, rdi
	test esi, esi
	jle .L1a8664
	add edx, dword ptr [rax + 45060]
	jmp .L1a866c
.L1a8664:
	not edx
	add edx, dword ptr [rax + 45056]
.L1a866c:
	and edx, 1023
	imul rcx, rdx, 44
	add rax, rcx
	ret
	.size get_trail_point, . - get_trail_point
.endif

// Scales a value by a random factor between 0.7 and 1.
.ifndef FROM_C_jitter_value
	.section .text.jitter_value,"ax",@progbits
	.globl jitter_value
	.type jitter_value,@function
jitter_value:
	push rbp
	mov rbp, rsp
	sub rsp, 16
	vmovss dword ptr [rbp - 4], xmm0
	call random_unit_float
	vmovss xmm1, dword ptr [rip + int_2407e0]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x79,0xa9,0x0d,0xff,0x82,0x09,0x00
.else
	.byte 0xc4,0xe2,0x79,0xa9,0x0d,0x40,0x83,0x09,0x00
.endif
	vmulss xmm0, xmm1, dword ptr [rbp - 4]
	add rsp, 16
	pop rbp
	ret
	.size jitter_value, . - jitter_value
.endif

// Returns distance and direction to a point and whether it is in front.
.ifndef FROM_C_is_point_in_view
	.section .text.is_point_in_view,"ax",@progbits
	.globl is_point_in_view
	.type is_point_in_view,@function
is_point_in_view:
	vxorps xmm0, xmm0, xmm0
	xor eax, eax
	vxorps xmm1, xmm1, xmm1
.L1a86b2:
	cmp rax, 3
	je .L1a86db
	vmovss xmm2, dword ptr [rdi + 4*rax]
	vsubss xmm2, xmm2, dword ptr [rsi + 4*rax]
	vmovss dword ptr [rdx + 4*rax], xmm2
	vfmadd231ss xmm1, xmm2, xmm2
	vfmadd231ss xmm0, xmm2, dword ptr [4*rax + GAME_DC26980]
	inc rax
	jmp .L1a86b2
.L1a86db:
	vsqrtss xmm1, xmm1, xmm1
	vmovss xmm2, dword ptr [rip + int_23ffc8]
	vmovss xmm3, dword ptr [rip + int_240980]
	vcmpltss xmm0, xmm2, xmm0
	vmovss dword ptr [rcx], xmm1
	vcmpltss xmm1, xmm3, xmm1
	vandps xmm0, xmm0, xmm1
	vmovd eax, xmm0
	and eax, 1
	ret
	.size is_point_in_view, . - is_point_in_view
.endif

// Computes sideways and upward offset vectors for a direction.
.ifndef FROM_C_compute_trail_side_vectors
	.section .text.compute_trail_side_vectors,"ax",@progbits
	.globl compute_trail_side_vectors
	.type compute_trail_side_vectors,@function
compute_trail_side_vectors:
	vmovss xmm4, dword ptr [rdi + 4]
	vmovss xmm3, dword ptr [rdi]
	vbroadcastss xmm6, dword ptr [rip + int_2402b4]
	xor eax, eax
	vmulss xmm5, xmm4, xmm4
	vfmadd231ss xmm5, xmm3, xmm3
	vsqrtss xmm3, xmm5, xmm5
	vmovss xmm5, dword ptr [rdi + 8]
	vaddss xmm3, xmm3, dword ptr [rip + int_240a60]
	vxorps xmm5, xmm5, xmm6
	vdivss xmm0, xmm5, xmm0
	vdivss xmm4, xmm4, xmm3
	vmulss xmm4, xmm1, xmm4
	vmovss dword ptr [rsi], xmm4
	vmovss xmm4, dword ptr [rdi]
	vxorps xmm4, xmm4, xmm6
	vdivss xmm4, xmm4, xmm3
	vmulss xmm1, xmm1, xmm4
	vmovss xmm4, dword ptr [rip + int_24099c]
	vmovss dword ptr [rsi + 4], xmm1
	and dword ptr [rsi + 8], 0
	vmovss xmm1, dword ptr [rdi]
	vdivss xmm1, xmm1, xmm3
	vmulss xmm1, xmm0, xmm1
	vmulss xmm1, xmm1, xmm4
	vmovss dword ptr [rdx], xmm1
	vmovss xmm5, dword ptr [rdi + 4]
	vdivss xmm3, xmm5, xmm3
	vmulss xmm0, xmm0, xmm3
	vmulss xmm0, xmm0, xmm4
	vmovss dword ptr [rdx + 4], xmm0
	vmulss xmm0, xmm0, xmm0
	mov dword ptr [rdx + 8], 1065353216
	vfmadd231ss xmm0, xmm1, xmm1
	vaddss xmm0, xmm0, dword ptr [rip + int_23fd10]
	vsqrtss xmm0, xmm0, xmm0
	vdivss xmm0, xmm2, xmm0
.L1a87b6:
	cmp rax, 3
	je .L1a87cb
	vmulss xmm1, xmm0, dword ptr [rdx + 4*rax]
	vmovss dword ptr [rdx + 4*rax], xmm1
	inc rax
	jmp .L1a87b6
.L1a87cb:
	ret
	.size compute_trail_side_vectors, . - compute_trail_side_vectors
.endif

// Writes the four vertices of a textured quad.
.ifndef FROM_C_build_textured_quad
	.section .text.build_textured_quad,"ax",@progbits
	.globl build_textured_quad
	.type build_textured_quad,@function
build_textured_quad:
	push rbp
	push rbx
	vcvtsi2ss xmm0, xmm15, dword ptr [rsp + 24]
	vmovss xmm3, dword ptr [rip + int_23fd10]
	vbroadcastss xmm4, dword ptr [rip + int_2402b4]
	vmovss xmm5, dword ptr [rip + int_240138]
	vmovss xmm6, dword ptr [rip + int_2409f4]
	vmovsd xmm7, qword ptr [rip + menu_effects_long_241ba0]
	mov eax, dword ptr [rsp + 48]
	add rdi, 16
	xor r10d, r10d
	vcvtsi2ss xmm1, xmm15, dword ptr [rsp + 40]
	vcvtsi2ss xmm2, xmm15, dword ptr [rsp + 32]
.L1a8814:
	cmp r10, 4
	je .L1a88df
	lea r11d, [r10 - 1]
	mov ebp, 0
	vmovaps xmm8, xmm3
	cmp r11d, 2
	adc ebp, -1
	xor r11d, r11d
	cmp r10, 2
	setae bl
	jae .L1a8843
	vxorps xmm8, xmm8, xmm8
.L1a8843:
	or ebp, 1
	vcvtsi2ss xmm11, xmm13, ebp
	vbroadcastss xmm10, xmm11
	vmovaps xmm9, xmm11
	test eax, eax
	je .L1a885c
	vxorps xmm9, xmm10, xmm4
.L1a885c:
	vmovsd xmm13, qword ptr [rsi]
	vmovsd xmm14, qword ptr [rdx]
	vmovss xmm12, dword ptr [rdx + 8]
	vmovsd xmm15, qword ptr [r8]
	vfmadd213ss xmm9, xmm5, xmm5
	mov r11b, bl
	inc r10
	vfmadd213ss xmm12, xmm11, dword ptr [rsi + 8]
	vmovss xmm11, dword ptr [rcx + 8]
	mov r11d, dword ptr [r9 + 4*r11]
	vaddss xmm11, xmm11, dword ptr [r8 + 8]
	vfmadd213ss xmm9, xmm1, xmm0
	vfmadd213ps xmm14, xmm10, xmm13
	vmovsd xmm10, qword ptr [rcx]
	vfmadd213ss xmm11, xmm8, xmm12
	vsubss xmm12, xmm3, xmm8
	vbroadcastss xmm8, xmm8
	vaddps xmm10, xmm10, xmm15
	vfmadd132ss xmm12, xmm2, xmm6
	vfmadd213ps xmm8, xmm10, xmm14
	vmovlps qword ptr [rdi - 16], xmm8
	vinsertps xmm8, xmm9, xmm12, 16
	vmovss dword ptr [rdi - 8], xmm11
	mov dword ptr [rdi - 4], r11d
	vmulps xmm8, xmm8, xmm7
	vmovlps qword ptr [rdi], xmm8
	add rdi, 24
	jmp .L1a8814
.L1a88df:
	pop rbx
	pop rbp
	ret
	.size build_textured_quad, . - build_textured_quad
.endif

// Packs scaled RGB and alpha into one 32 bit color.
.ifndef FROM_C_pack_color_with_alpha
	.section .text.pack_color_with_alpha,"ax",@progbits
	.globl pack_color_with_alpha
	.type pack_color_with_alpha,@function
pack_color_with_alpha:
	vminss xmm2, xmm1, dword ptr [rip + int_23fd10]
	vmovss xmm1, dword ptr [rip + int_240660]
	xor ecx, ecx
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x71,0xa9,0x15,0x3b,0x78,0x09,0x00
.else
	.byte 0xc4,0xe2,0x71,0xa9,0x15,0x80,0x78,0x09,0x00
.endif
	vcvttss2si rax, xmm2
	vmovss xmm2, dword ptr [rip + int_240138]
	shl eax, 24
.L1a890d:
	cmp rcx, 24
	je .L1a8936
	vmulss xmm3, xmm0, dword ptr [rdi]
	add rdi, 4
	vfmadd213ss xmm3, xmm1, xmm2
	vminss xmm3, xmm1, xmm3
	vcvttss2si rdx, xmm3
	shlx edx, edx, ecx
	add rcx, 8
	or eax, edx
	jmp .L1a890d
.L1a8936:
	ret
	.size pack_color_with_alpha, . - pack_color_with_alpha
.endif

// Animates and draws the menu's background shapes over time through Flash graphics.
.ifndef FROM_C_draw_menu_backdrop_effects
	.section .text.draw_menu_backdrop_effects,"ax",@progbits
	.globl draw_menu_backdrop_effects
	.type draw_menu_backdrop_effects,@function
draw_menu_backdrop_effects:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 232
	lea rax, [rip + clock_gettime_function]
	vxorpd xmm0, xmm0, xmm0
	mov dword ptr [rbp - 92], esi
	mov rbx, rdi
	vmovapd xmmword ptr [rbp - 224], xmm0
	cmp qword ptr [rax], 0
	je .L1d0cf6
	mov rax, qword ptr [rax]
	lea r14, [rbp - 224]
	mov rdi, r14
	call rax
	imul rax, qword ptr [r14], 1000000
	add rax, qword ptr [r14 + 8]
	jmp .L1d0cf8
.L1d0cf6:
	xor eax, eax
.L1d0cf8:
	mov rcx, rax
	sub rcx, qword ptr [rip + menu_effects_long_30ddd0]
	mov esi, 16667
	mov qword ptr [rbp - 192], rax
	mov qword ptr [rip + menu_effects_long_30ddd0], rax
	cmp rcx, 200001
	cmovae rcx, rsi
	add rcx, qword ptr [rip + menu_effects_long_30ddd8]
	mov rax, rcx
	cqo
	idiv rsi
	movsxd r14, eax
	imul rdx, r14, -16667
	add rdx, rcx
	cmp r14d, 12
	mov qword ptr [rip + menu_effects_long_30ddd8], rdx
	push 12
	pop rcx
	cmovl ecx, eax
	mov qword ptr [rbp - 184], rax
	mov dword ptr [rbp - 96], ecx
	call get_active_theme_id
	test r14d, r14d
	setne cl
	cmp dword ptr [rbp - 92], 0
	mov dword ptr [rbp - 140], ecx
	je .L1d0de5
	cmp eax, 16
	jne .L1d0de5
	cmp dword ptr [rbp - 184], 0
	je .L1d0de5
	movabs rax, 627065230636
	cmp dword ptr [rax - 3208], 0
	je .L1d0de5
	mov eax, dword ptr [rip + menu_effects_int_30dde0]
	add eax, dword ptr [rbp - 96]
	mov dword ptr [rip + menu_effects_int_30dde0], eax
	cmp eax, 2
	jl .L1d0de5
	mov ecx, eax
	and eax, 1
	and ecx, 2147483646
	mov dword ptr [rip + menu_effects_int_30dde0], eax
	vcvtsi2sd xmm0, xmm15, ecx
	vdivsd xmm0, xmm0, qword ptr [rip + long_243c48]
	vaddsd xmm0, xmm0, qword ptr [rip + menu_animation_time]
	vmovsd qword ptr [rip + menu_animation_time], xmm0
	mov edi, dword ptr [rip + menu_page_number]
	call get_visible_row_height_count
	mov rdi, rbx
	mov esi, eax
	call draw_footer_button_icons
.L1d0de5:
	call get_active_theme_id
	cmp eax, 17
	jne .L1d1937
	cmp dword ptr [rbp - 184], 0
	je .L1d1937
	mov edi, dword ptr [rip + menu_page_number]
	call get_visible_row_height_count
	mov edi, eax
	mov dword ptr [rbp - 104], eax
	call get_row_top_position
	vcvtsi2sd xmm2, xmm15, dword ptr [rbp - 96]
	vmovsd xmm1, qword ptr [rip + screen_stage_width]
	cmp dword ptr [rbp - 92], 0
	vdivsd xmm2, xmm2, qword ptr [rip + long_243c48]
	vaddsd xmm2, xmm2, qword ptr [rip + menu_effects_long_30ddf0]
	vmovsd qword ptr [rbp - 160], xmm2
	vmovsd qword ptr [rip + menu_effects_long_30ddf0], xmm2
	je .L1d123c
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0xf1,0xb9,0x05,0x9b,0x2f,0x07,0x00
.else
	.byte 0xc4,0xe2,0xf1,0xb9,0x05,0x84,0x2f,0x07,0x00
.endif
	mov eax, dword ptr [rip + menu_effects_int_30ddf8]
	cmp eax, dword ptr [rip + menu_frame_counter]
	jne .L1d0e77
	vmovsd xmm1, qword ptr [rip + menu_effects_long_30de00]
	vucomisd xmm1, xmm0
	jne .L1d0e77
	jnp .L1d1937
.L1d0e77:
	mov eax, dword ptr [rip + menu_frame_counter]
	vmovsd qword ptr [rip + menu_effects_long_30de00], xmm0
	mov dword ptr [rip + menu_effects_int_30ddf8], eax
	push 1
	pop rsi
	mov rdi, rbx
	call get_effect_shape_layer
	test rax, rax
	je .L1d1937
	mov r13, rax
	call is_new_menu_style_active
	vmovsd xmm1, qword ptr [rip + screen_stage_width]
	vmovapd xmm0, xmm1
	test eax, eax
	je .L1d0f14
	vmovsd qword ptr [rbp - 48], xmm1
	call get_selected_theme_id
	xor ecx, ecx
	cmp eax, 55
	lea rax, [rip + data_242090]
	sete cl
	vmovsd xmm0, qword ptr [rax + 8*rcx]
	call scale_to_screen_pixels
	vmovsd xmm1, qword ptr [rbp - 48]
	vsubsd xmm0, xmm1, xmm0
	vmovsd qword ptr [rbp - 80], xmm0
	call get_selected_theme_id
	xor ecx, ecx
	cmp eax, 55
	lea rax, [rip + data_240f30]
	sete cl
	vmovsd xmm0, qword ptr [rax + 8*rcx]
	call scale_to_screen_pixels
	vmovsd xmm2, qword ptr [rbp - 80]
	vmovsd xmm1, qword ptr [rbp - 48]
	vsubsd xmm0, xmm2, xmm0
.L1d0f14:
	vmovapd xmm2, xmm0
	vmovsd qword ptr [rbp - 128], xmm0
	vaddsd xmm0, xmm1, qword ptr [rip + screen_stage_height]
	mov edi, dword ptr [rbp - 104]
	vsubsd xmm0, xmm0, xmm2
	vmovsd qword ptr [rbp - 168], xmm0
	vmovsd xmm0, qword ptr [rip + data_2cb630]
	vmovsd qword ptr [rbp - 136], xmm0
	call get_row_top_position
	vmovsd qword ptr [rbp - 152], xmm0
	vmovsd xmm0, qword ptr [rip + menu_stage_scale]
	vmovsd qword ptr [rbp - 208], xmm0
	vmovsd xmm0, qword ptr [rip + long_243c48]
	call scale_to_screen_pixels
	vmovsd xmm3, qword ptr [rip + long_2436a0]
	vmovsd qword ptr [rbp - 200], xmm0
	vmovsd xmm2, qword ptr [rip + long_243380]
	vmulsd xmm0, xmm3, qword ptr [rbp - 160]
	vcvttpd2dq xmm1, xmm0
	vcvtdq2pd xmm1, xmm1
	vsubsd xmm0, xmm0, xmm1
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0xf9,0xa9,0x15,0x2d,0x1b,0x07,0x00
.else
	.byte 0xc4,0xe2,0xf9,0xa9,0x15,0x16,0x1b,0x07,0x00
.endif
	vaddsd xmm1, xmm0, xmm0
	vcmpltsd xmm0, xmm0, xmm3
	vblendvpd xmm0, xmm2, xmm1, xmm0
	vmovsd xmm2, qword ptr [rip + long_244618]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0xf9,0xa9,0x15,0xa5,0x25,0x07,0x00
.else
	.byte 0xc4,0xe2,0xf9,0xa9,0x15,0x8e,0x25,0x07,0x00
.endif
	vmulsd xmm0, xmm3, qword ptr [rbp - 168]
	vaddsd xmm0, xmm0, qword ptr [rbp - 128]
	vmovsd qword ptr [rbp - 80], xmm2
	vmovsd qword ptr [rbp - 56], xmm0
	vmovsd xmm0, qword ptr [rip + long_2427c0]
	call scale_to_screen_pixels
	vmovsd qword ptr [rbp - 48], xmm0
	call get_width_scale
	vmovapd xmm1, xmm0
	vmovsd qword ptr [rbp - 88], xmm0
	vmovsd xmm0, qword ptr [rbp - 48]
	vfnmadd213sd xmm0, xmm1, qword ptr [rbp - 136]
	vmovsd qword ptr [rbp - 48], xmm0
	vmovsd xmm0, qword ptr [rip + menu_effects_long_244150]
	call scale_to_screen_pixels
	vmulsd xmm3, xmm0, qword ptr [rbp - 88]
	vmovsd xmm0, qword ptr [rbp - 80]
	vmovsd xmm1, qword ptr [rbp - 56]
	vmovsd xmm2, qword ptr [rbp - 48]
	mov rdi, rbx
	mov rsi, r13
	mov edx, 16771488
	call draw_filled_circle
	vmovsd xmm0, qword ptr [rbp - 160]
	xor r14d, r14d
	vmulsd xmm0, xmm0, qword ptr [rip + long_2437d0]
	vcvttsd2si eax, xmm0
	and eax, 3
	mov qword ptr [rbp - 176], rax
.L1d105f:
	cmp r14, 4
	je .L1d124f
	xor r12d, r12d
.L1d106c:
	cmp r12d, 2
	je .L1d1234
	test r12d, r12d
	jne .L1d1084
	cmp r14, rax
	jne .L1d122c
.L1d1084:
	lea rcx, [rip + menu_effects_data_241a00]
	mov edx, dword ptr [rcx + 4*r14]
	test r12d, r12d
	je .L1d10af
	cmp r14, rax
	je .L1d10af
	vmovsd xmm0, qword ptr [rip + long_2446f0]
	mov edi, edx
	mov esi, 1052688
	call blend_colors
	mov edx, eax
.L1d10af:
	xor r15d, r15d
	test r12d, r12d
	lea rax, [rip + menu_effects_data_240ca0]
	mov rdi, rbx
	mov rsi, r13
	mov dword ptr [rbp - 120], r12d
	setne r15b
	shl r15d, 3
	vmovsd xmm0, qword ptr [r15 + rax]
	call begin_shape_fill
	lea rax, [rip + menu_effects_data_241920]
	xor r12d, r12d
	vmovsd xmm0, qword ptr [r15 + rax]
	vmovsd qword ptr [rbp - 112], xmm0
.L1d10ee:
	test r12d, r12d
	je .L1d1134
	cmp r12d, 2
	je .L1d120a
	mov edi, dword ptr [rbp - 104]
	call get_row_top_position
	vmovsd qword ptr [rbp - 48], xmm0
	vmovsd xmm0, qword ptr [rip + long_2429a0]
	call scale_to_screen_pixels
	vmovsd xmm1, qword ptr [rbp - 48]
	vsubsd xmm0, xmm1, xmm0
	vmovsd xmm1, qword ptr [rip + long_243370]
	vmovsd qword ptr [rbp - 88], xmm0
	vmovsd qword ptr [rbp - 80], xmm1
	jmp .L1d1168
.L1d1134:
	call get_width_scale
	vmovsd qword ptr [rbp - 80], xmm0
	vmovsd xmm0, qword ptr [rip + menu_top_position]
	vmovsd qword ptr [rbp - 48], xmm0
	vmovsd xmm0, qword ptr [rip + long_243ee0]
	call scale_to_screen_pixels
	vmovsd xmm1, qword ptr [rbp - 48]
	vfnmadd132sd xmm0, xmm1, qword ptr [rbp - 80]
	vmovsd qword ptr [rbp - 88], xmm0
.L1d1168:
	mov r15d, r14d
.L1d116b:
	cmp r15d, 20
	jae .L1d1202
	vcvtsi2sd xmm0, xmm15, r15d
	vaddsd xmm0, xmm0, qword ptr [rip + long_2436a0]
	vmovsd xmm2, qword ptr [rbp - 168]
	vmovsd xmm1, qword ptr [rbp - 128]
	vmovsd xmm3, qword ptr [rbp - 88]
	vmovsd xmm4, qword ptr [rbp - 80]
	vmulsd xmm0, xmm2, xmm0
	vdivsd xmm0, xmm0, qword ptr [rip + long_2445e8]
	vaddsd xmm0, xmm1, xmm0
	vmovsd qword ptr [rbp - 56], xmm0
	call compute_wave_offset
	vmovsd qword ptr [rbp - 48], xmm0
	vmovsd xmm0, qword ptr [rip + long_2438f8]
	call scale_to_screen_pixels
	vmovsd xmm1, qword ptr [rbp - 48]
	vfmadd231sd xmm1, xmm0, qword ptr [rbp - 80]
	vmovsd xmm0, qword ptr [rbp - 112]
	vmovsd qword ptr [rbp - 48], xmm1
	call scale_to_screen_pixels
	vmulsd xmm2, xmm0, qword ptr [rbp - 80]
	vmovsd xmm0, qword ptr [rbp - 56]
	vmovsd xmm1, qword ptr [rbp - 48]
	mov rdi, rbx
	mov rsi, r13
	call add_circle_to_shape
	add r15d, 4
	jmp .L1d116b
.L1d1202:
	inc r12d
	jmp .L1d10ee
.L1d120a:
	mov rdi, rbx
	mov rsi, r13
	lea rdx, [rip + aEndfill]
	xor ecx, ecx
	xor r8d, r8d
	call invoke_flash_method
	mov rax, qword ptr [rbp - 176]
	mov r12d, dword ptr [rbp - 120]
.L1d122c:
	inc r12d
	jmp .L1d106c
.L1d1234:
	inc r14
	jmp .L1d105f
.L1d123c:
	push 1
	pop rsi
	mov rdi, rbx
	call get_effect_shape_layer
	xor r14d, r14d
	jmp .L1d1e59
.L1d124f:
	vmovsd xmm0, qword ptr [rbp - 208]
	xor r14d, r14d
	lea r15, [rip + jpt_1D1336]
	vaddsd xmm0, xmm0, qword ptr [rbp - 152]
	vmovsd qword ptr [rbp - 120], xmm0
	vsubsd xmm0, xmm0, qword ptr [rbp - 136]
	vmovsd qword ptr [rbp - 104], xmm0
	vaddsd xmm0, xmm0, qword ptr [rbp - 200]
	vmovsd qword ptr [rbp - 176], xmm0
	vmovsd xmm0, qword ptr [rbp - 168]
	vaddsd xmm0, xmm0, qword ptr [rbp - 128]
	vmovsd qword ptr [rbp - 152], xmm0
.L1d12a0:
	cmp r14d, 12
	je .L1d147d
	vcvtsi2sd xmm0, xmm15, r14d
	vmulsd xmm0, xmm0, qword ptr [rip + long_243408]
	vmovsd xmm1, qword ptr [rip + long_244670]
	vfmadd231sd xmm0, xmm1, qword ptr [rbp - 160]
	vmulsd xmm0, xmm0, qword ptr [rip + long_243a68]
	call compute_sine
	vmovsd xmm2, qword ptr [rip + long_242d68]
	vmovapd xmm1, xmm0
	vucomisd xmm2, xmm1
	jae .L1d1475
	mov ecx, r14d
	vmovsd qword ptr [rbp - 48], xmm1
	mov eax, r14d
	shr ecx, 2
	and eax, 3
	vcvtsi2sd xmm0, xmm15, ecx
	vaddsd xmm0, xmm0, qword ptr [rip + long_2436a0]
	mov ecx, r14d
	movsxd rax, dword ptr [r15 + 4*rax]
	and ecx, 1
	add rax, r15
	vcvtsi2sd xmm1, xmm15, ecx
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0xf9,0x99,0x0d,0x96,0x20,0x07,0x00
.else
	.byte 0xc4,0xe2,0xf9,0x99,0x0d,0x7f,0x20,0x07,0x00
.endif
	vmovsd xmm0, qword ptr [rip + long_243370]
	vdivsd xmm1, xmm1, qword ptr [rip + long_243978]
	vsubsd xmm2, xmm0, xmm1
	jmp rax
	vmovsd xmm0, qword ptr [rbp - 168]
	vfmadd213sd xmm1, xmm0, qword ptr [rbp - 128]
	vmovsd xmm0, qword ptr [rip + long_242ad0]
	vmovsd qword ptr [rbp - 80], xmm1
	call scale_to_screen_pixels
	vmovsd xmm1, qword ptr [rbp - 136]
	vsubsd xmm0, xmm1, xmm0
	jmp .L1d138b
	vmovsd xmm0, qword ptr [rbp - 168]
	vfmadd213sd xmm2, xmm0, qword ptr [rbp - 128]
	vmovsd xmm0, qword ptr [rip + long_242ad0]
	vmovsd qword ptr [rbp - 80], xmm2
	call scale_to_screen_pixels
	vaddsd xmm0, xmm0, qword ptr [rbp - 120]
.L1d138b:
	vmovsd qword ptr [rbp - 56], xmm0
	jmp .L1d13d1
	vmovsd xmm0, qword ptr [rbp - 104]
	vfmadd213sd xmm2, xmm0, qword ptr [rbp - 136]
	vmovsd xmm0, qword ptr [rbp - 128]
	vmovsd qword ptr [rbp - 80], xmm0
	vmovsd qword ptr [rbp - 56], xmm2
	jmp .L1d13d1
	vmovsd xmm0, qword ptr [rbp - 104]
	vfmadd213sd xmm1, xmm0, qword ptr [rbp - 136]
	vmovsd xmm0, qword ptr [rbp - 152]
	vmovsd qword ptr [rbp - 80], xmm0
	vmovsd qword ptr [rbp - 56], xmm1
.L1d13d1:
	vmovsd xmm0, qword ptr [rip + long_242ba0]
	call scale_to_screen_pixels
	vmovsd xmm1, qword ptr [rbp - 48]
	vmovsd xmm2, qword ptr [rbp - 56]
	mov rdi, rbx
	mov rsi, r13
	mov edx, 16771488
	vmulsd xmm3, xmm1, xmm0
	vmulsd xmm0, xmm1, qword ptr [rip + long_244308]
	vmovsd xmm1, qword ptr [rbp - 80]
	vmovsd qword ptr [rbp - 112], xmm3
	call draw_filled_circle
	vmovsd xmm0, qword ptr [rbp - 112]
	vmovsd xmm1, qword ptr [rbp - 80]
	vmovsd xmm2, qword ptr [rbp - 56]
	mov rdi, rbx
	mov rsi, r13
	mov edx, 16774864
	vmulsd xmm3, xmm0, qword ptr [rip + long_244440]
	vmulsd xmm4, xmm0, qword ptr [rip + long_2446f0]
	vmovsd xmm0, qword ptr [rbp - 48]
	vmovsd qword ptr [rbp - 88], xmm3
	vmovsd qword ptr [rbp - 112], xmm4
	call draw_filled_ellipse
	vmovsd xmm0, qword ptr [rbp - 48]
	vmovsd xmm1, qword ptr [rbp - 80]
	vmovsd xmm2, qword ptr [rbp - 56]
	vmovsd xmm3, qword ptr [rbp - 112]
	vmovsd xmm4, qword ptr [rbp - 88]
	mov rdi, rbx
	mov rsi, r13
	mov edx, 16774864
	call draw_filled_ellipse
.L1d1475:
	inc r14d
	jmp .L1d12a0
.L1d147d:
	lea r14, [rip + menu_effects_data_241270]
	xor r15d, r15d
.L1d1487:
	cmp r15, 4
	je .L1d1735
	vmovsd xmm0, qword ptr [rip + long_243ee0]
	call scale_to_screen_pixels
	vmovsd qword ptr [rbp - 112], xmm0
	vmovsd xmm0, qword ptr [rip + data_2cb650]
	xor r12d, r12d
	cmp r15, 2
	lea rax, [rip + menu_effects_data_240db0]
	setb r12b
	shl r12d, 3
	vmovsd xmm1, qword ptr [r12 + rax]
	lea rax, [rip + menu_effects_data_241460]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0xf9,0xa9,0x0d,0x69,0xa1,0x0f,0x00
.else
	.byte 0xc4,0xe2,0xf9,0xa9,0x0d,0x02,0x9d,0x0f,0x00
.endif
	vmovsd qword ptr [rbp - 120], xmm0
	vmovsd xmm0, qword ptr [r12 + rax]
	vmovsd qword ptr [rbp - 88], xmm1
	call scale_to_screen_pixels
	vmovsd qword ptr [rbp - 104], xmm0
	vcvtsi2sd xmm0, xmm15, r15d
	vmulsd xmm0, xmm0, qword ptr [rip + menu_effects_long_244158]
	vmovsd xmm1, qword ptr [rip + long_243600]
	vfmadd231sd xmm0, xmm1, qword ptr [rbp - 160]
	call compute_sine
	vmulsd xmm0, xmm0, qword ptr [rip + long_243608]
	vmovsd qword ptr [rbp - 80], xmm0
	call compute_sine
	vmovsd qword ptr [rbp - 48], xmm0
	vmovsd xmm0, qword ptr [rbp - 80]
	vaddsd xmm0, xmm0, qword ptr [rip + long_243cd0]
	call compute_sine
	lea rax, [rip + menu_effects_data_241740]
	vmovsd qword ptr [rbp - 56], xmm0
	vmovsd xmm0, qword ptr [r12 + rax]
	call scale_to_screen_pixels
	vmovsd qword ptr [rbp - 80], xmm0
	vmovsd xmm0, qword ptr [rip + long_242ad0]
	call scale_to_screen_pixels
	vmovsd xmm1, qword ptr [rip + long_243370]
	mov rdi, rbx
	mov rsi, r13
	mov edx, 14857534
	call set_line_style
	vmovsd xmm0, qword ptr [rip + long_244710]
	call scale_to_screen_pixels
	test r15b, 1
	je .L1d15a0
	vmovsd xmm1, qword ptr [rbp - 112]
	vaddsd xmm2, xmm1, qword ptr [rbp - 152]
	jmp .L1d15aa
.L1d15a0:
	vmovsd xmm1, qword ptr [rbp - 128]
	vsubsd xmm2, xmm1, qword ptr [rbp - 112]
.L1d15aa:
	vmovsd xmm4, qword ptr [rbp - 48]
	vmovsd xmm3, qword ptr [rbp - 56]
	vxorpd xmm1, xmm1, xmm1
	je .L1d15bf
	vmovsd xmm1, qword ptr [rbp - 120]
.L1d15bf:
	vaddsd xmm1, xmm1, qword ptr [rbp - 88]
	vmovsd xmm5, qword ptr [rbp - 104]
	vfmadd213sd xmm4, xmm5, xmm2
	vfmadd213sd xmm3, xmm5, xmm1
	vmovsd qword ptr [rbp - 48], xmm4
	vmovsd qword ptr [rbp - 56], xmm3
	je .L1d15eb
.if GAME_VERSION == 1002
	.byte 0xc5,0xfb,0x12,0x1d,0xd9,0x20,0x07,0x00
.else
	.byte 0xc5,0xfb,0x12,0x1d,0xc2,0x20,0x07,0x00
.endif
	vxorpd xmm0, xmm0, xmm3
.L1d15eb:
	vaddsd xmm0, xmm2, xmm0
	mov rdi, rbx
	mov rsi, r13
	vmovapd xmm3, xmm1
	vmovsd qword ptr [rbp - 104], xmm2
	vmovsd qword ptr [rbp - 112], xmm1
	call draw_line
	vmovsd xmm0, qword ptr [rbp - 56]
	vmovsd xmm1, qword ptr [rbp - 112]
	vmovsd xmm2, qword ptr [rbp - 48]
	mov rdi, rbx
	mov rsi, r13
	vsubsd xmm3, xmm0, qword ptr [rbp - 80]
	vmovsd xmm0, qword ptr [rbp - 104]
	vmovsd qword ptr [rbp - 88], xmm3
	call draw_line
	vxorps xmm0, xmm0, xmm0
	vxorps xmm1, xmm1, xmm1
	mov rdi, rbx
	mov rsi, r13
	xor edx, edx
	call set_line_style
	vmovsd xmm0, qword ptr [rip + long_243370]
	vmovsd xmm1, qword ptr [rbp - 48]
	vmovsd xmm2, qword ptr [rbp - 56]
	vmovsd xmm3, qword ptr [rbp - 80]
	mov edx, dword ptr [r14]
	mov rdi, rbx
	mov rsi, r13
	call draw_filled_circle
	vmovsd xmm0, qword ptr [rip + long_242ba8]
	vmovsd xmm3, qword ptr [rbp - 80]
	vmovsd xmm2, qword ptr [rbp - 56]
	mov rdi, rbx
	mov rsi, r13
	mov edx, 16777215
	vmovapd xmm1, xmm0
	vfnmadd213sd xmm1, xmm3, qword ptr [rbp - 48]
	vfnmadd231sd xmm2, xmm3, xmm0
	vmulsd xmm3, xmm3, qword ptr [rip + long_243608]
	vmovsd xmm0, qword ptr [rip + long_2436a0]
	call draw_filled_circle
	vmovsd xmm0, qword ptr [rbp - 48]
	vmovsd xmm1, qword ptr [rbp - 80]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0xf1,0xb9,0x05,0x39,0x27,0x07,0x00
.else
	.byte 0xc4,0xe2,0xf1,0xb9,0x05,0x22,0x27,0x07,0x00
.endif
	vmovsd qword ptr [rbp - 48], xmm0
	vmovsd xmm0, qword ptr [rip + long_243570]
	call scale_to_screen_pixels
	vmovsd xmm1, qword ptr [rbp - 88]
	vsubsd xmm0, xmm1, xmm0
	vmovsd qword ptr [rbp - 56], xmm0
	vmovsd xmm0, qword ptr [rbp - 80]
	vmulsd xmm0, xmm0, qword ptr [rip + long_2430e0]
	vmovsd qword ptr [rbp - 80], xmm0
	vmovsd xmm0, qword ptr [rip + long_242890]
	call scale_to_screen_pixels
	vmovapd xmm4, xmm0
	vmovsd xmm0, qword ptr [rip + long_243370]
	vmovsd xmm1, qword ptr [rbp - 48]
	vmovsd xmm2, qword ptr [rbp - 56]
	vmovsd xmm3, qword ptr [rbp - 80]
	mov rdi, rbx
	mov rsi, r13
	mov edx, 14857534
	call draw_filled_rect
	inc r15
	add r14, 4
	jmp .L1d1487
.L1d1735:
	xor eax, eax
	mov r14d, 2578
.L1d173d:
	cmp eax, 2
	je .L1d1937
	xor r12d, r12d
	test eax, eax
	mov qword ptr [rbp - 152], rax
	mov r15d, 2654435769
	mov eax, 625341585
	mov rdi, rbx
	mov rsi, r13
	mov edx, 16777215
	sete r12b
	cmove r15d, eax
	lea rax, [rip + data_242120]
	shl r12d, 3
	vmovsd xmm0, qword ptr [r12 + rax]
	call begin_shape_fill
	lea rax, [rip + menu_effects_data_241860]
	vmovsd xmm0, qword ptr [r12 + rax]
	lea rax, [rip + menu_effects_data_241f70]
	vmovsd xmm1, qword ptr [r12 + rax]
	vmovsd qword ptr [rbp - 104], xmm0
	vmovsd qword ptr [rbp - 120], xmm1
	push 32
	pop r12
.L1d17ae:
	sub r12d, 1
	jb .L1d1912
	imul r15d, r15d, 1103515245
	vmovsd xmm1, qword ptr [rip + menu_effects_long_243818]
	mov eax, 2568
	add r15d, 12345
	bextr eax, r15d, eax
	vcvtsi2sd xmm0, xmm15, eax
	bextr eax, r15d, r14d
	vdivsd xmm0, xmm0, xmm1
	vmovsd qword ptr [rbp - 48], xmm0
	vcvtsi2sd xmm0, xmm15, eax
	vdivsd xmm0, xmm0, xmm1
	vmovsd qword ptr [rbp - 80], xmm0
	vmovsd xmm0, qword ptr [rbp - 104]
	call scale_to_screen_pixels
	movzx eax, r15b
	vmovsd xmm2, qword ptr [rbp - 176]
	vcvtsi2sd xmm1, xmm15, eax
	vdivsd xmm1, xmm1, qword ptr [rip + long_2429e8]
	vaddsd xmm1, xmm1, qword ptr [rip + long_244318]
	vmulsd xmm0, xmm1, xmm0
	vmulsd xmm0, xmm0, qword ptr [rbp - 160]
	vfmadd231sd xmm0, xmm2, qword ptr [rbp - 80]
	vdivsd xmm1, xmm0, xmm2
	vcvttpd2dq xmm1, xmm1
	vcvtdq2pd xmm1, xmm1
	vfnmadd213sd xmm1, xmm2, xmm0
	vmovsd xmm0, qword ptr [rip + long_2445e8]
	vmovapd xmmword ptr [rbp - 80], xmm1
	call scale_to_screen_pixels
	vmovsd xmm1, qword ptr [rbp - 128]
	vsubsd xmm0, xmm1, xmm0
	vmovsd qword ptr [rbp - 88], xmm0
	vmovsd xmm0, qword ptr [rip + long_243d80]
	call scale_to_screen_pixels
	vmovsd qword ptr [rbp - 56], xmm0
	vaddsd xmm0, xmm0, qword ptr [rbp - 168]
	vmovsd xmm1, qword ptr [rbp - 88]
	vfmadd132sd xmm0, xmm1, qword ptr [rbp - 48]
	vmovsd qword ptr [rbp - 88], xmm0
	vmovsd xmm0, qword ptr [rip + long_242ba0]
	call scale_to_screen_pixels
	vmovsd qword ptr [rbp - 112], xmm0
	vmovsd xmm0, qword ptr [rbp - 48]
	vmovsd xmm1, qword ptr [rbp - 160]
	vmulsd xmm0, xmm0, qword ptr [rip + long_2427c0]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0xf1,0xb9,0x05,0x9a,0x28,0x07,0x00
.else
	.byte 0xc4,0xe2,0xf1,0xb9,0x05,0x83,0x28,0x07,0x00
.endif
	call compute_sine
	vmovsd xmm1, qword ptr [rbp - 112]
	vfmadd213sd xmm0, xmm1, qword ptr [rbp - 88]
	vmovsd qword ptr [rbp - 48], xmm0
	vmovsd xmm0, qword ptr [rbp - 136]
	vsubsd xmm0, xmm0, qword ptr [rbp - 56]
	vaddsd xmm0, xmm0, qword ptr [rbp - 80]
	vmovsd qword ptr [rbp - 80], xmm0
	vmovsd xmm0, qword ptr [rbp - 120]
	call scale_to_screen_pixels
	vmovapd xmm2, xmm0
	vmovsd xmm0, qword ptr [rbp - 48]
	vmovsd xmm1, qword ptr [rbp - 80]
	mov rdi, rbx
	mov rsi, r13
	call add_circle_to_shape
	jmp .L1d17ae
.L1d1912:
	mov rdi, rbx
	mov rsi, r13
	lea rdx, [rip + aEndfill]
	xor ecx, ecx
	xor r8d, r8d
	call invoke_flash_method
	mov rax, qword ptr [rbp - 152]
	inc eax
	jmp .L1d173d
.L1d1937:
	xor r14d, r14d
	cmp dword ptr [rbp - 92], 0
	je .L1d1e59
	cmp dword ptr [rbp - 184], 0
	je .L1d1e59
	call get_selected_theme_id
	mov edi, eax
	call is_theme_33_or_34
	mov r14b, 1
	test eax, eax
	je .L1d1e59
	movabs rax, 627065230636
	mov r13d, dword ptr [rax - 3208]
	mov eax, dword ptr [rbp - 96]
	test r13d, r13d
	cmove eax, r13d
	add eax, dword ptr [rip + menu_effects_int_30de84]
	mov dword ptr [rip + menu_effects_int_30de84], eax
	test r13d, r13d
	je .L1d199b
	cmp eax, 3
	jb .L1d19a4
	jmp .L1d19d0
.L1d199b:
	cmp dword ptr [rip + int_30de98], 0
	je .L1d19d0
.L1d19a4:
	vmovsd xmm0, qword ptr [rip + menu_effects_long_30de88]
	vucomisd xmm0, qword ptr [rip + screen_stage_width]
	jne .L1d19d0
	jp .L1d19d0
	vmovsd xmm0, qword ptr [rip + menu_effects_long_30de90]
	vucomisd xmm0, qword ptr [rip + data_2cb630]
	jne .L1d19d0
	jnp .L1d1e59
.L1d19d0:
	add dword ptr [rip + menu_effects_int_30de80], eax
	and dword ptr [rip + menu_effects_int_30de84], 0
	push 1
	pop rsi
	mov rdi, rbx
	call get_effect_shape_layer
	test rax, rax
	je .L1d1e59
	vmovsd xmm1, qword ptr [rip + screen_stage_height]
	vxorpd xmm0, xmm0, xmm0
	vucomisd xmm0, xmm1
	vmovsd qword ptr [rbp - 120], xmm1
	jae .L1d1e59
	vmovsd xmm1, qword ptr [rip + menu_row_height]
	vucomisd xmm0, xmm1
	vmovsd qword ptr [rbp - 136], xmm1
	jae .L1d1e59
	mov r15, rax
	mov r14d, r13d
	test r13d, r13d
	je .L1d1a38
	mov r14d, dword ptr [rip + menu_effects_int_30de80]
.L1d1a38:
	vmovsd xmm0, qword ptr [rip + screen_stage_width]
	vmovsd xmm1, qword ptr [rip + data_2cb630]
	vmovsd qword ptr [rbp - 176], xmm0
	vmovsd qword ptr [rbp - 104], xmm1
	call is_new_menu_style_active
	test eax, eax
	je .L1d1a6d
	xor edi, edi
	call is_picture_feature_enabled
	test eax, eax
	sete r12b
	jmp .L1d1a70
.L1d1a6d:
	xor r12d, r12d
.L1d1a70:
	vmovsd xmm1, qword ptr [rbp - 104]
	vmovsd xmm0, qword ptr [rbp - 176]
	xor eax, eax
	test r13d, r13d
	mov rdi, rbx
	mov rsi, r15
	mov edx, r14d
	vcmpeqsd xmm2, xmm1, qword ptr [rip + menu_effects_long_30de90]
	vcmpeqsd xmm3, xmm0, qword ptr [rip + menu_effects_long_30de88]
	sete al
	mov dword ptr [rip + int_30de98], eax
	vmovsd qword ptr [rip + menu_effects_long_30de88], xmm0
	vmovsd qword ptr [rip + menu_effects_long_30de90], xmm1
	vandpd xmm2, xmm3, xmm2
	vmovsd xmm3, qword ptr [rbp - 136]
	vmovd r13d, xmm2
	vmovsd xmm2, qword ptr [rbp - 120]
	call draw_rain_effect
	test r12b, r12b
	je .L1d1baa
	vmovsd xmm0, qword ptr [rip + screen_stage_width]
	vmovsd qword ptr [rbp - 48], xmm0
	call get_selected_theme_id
	vmovsd xmm0, qword ptr [rip + long_243228]
	vmovsd xmm1, qword ptr [rip + long_2440e8]
	cmp eax, 55
	je .L1d1b05
	vmovapd xmm0, xmm1
.L1d1b05:
	call scale_to_screen_pixels
	vmovsd xmm1, qword ptr [rbp - 48]
	vsubsd xmm0, xmm1, xmm0
	vmovsd qword ptr [rbp - 48], xmm0
	call get_selected_theme_id
	xor ecx, ecx
	cmp eax, 55
	lea rax, [rip + data_240f30]
	sete cl
	vmovsd xmm0, qword ptr [rax + 8*rcx]
	call scale_to_screen_pixels
	vmovsd qword ptr [rbp - 80], xmm0
	call get_selected_theme_id
	vmovsd xmm0, qword ptr [rip + long_243228]
	cmp eax, 55
	je .L1d1b55
	vmovsd xmm0, qword ptr [rip + long_2440e8]
.L1d1b55:
	vmovsd xmm1, qword ptr [rbp - 48]
	vsubsd xmm1, xmm1, qword ptr [rbp - 80]
	vmovsd qword ptr [rbp - 48], xmm1
	call scale_to_screen_pixels
	vmovsd qword ptr [rbp - 80], xmm0
	call get_selected_theme_id
	cmp eax, 55
	jne .L1d1b85
	cmp dword ptr [rip + is_menu_in_alternate_style], 0
	je .L1d2a79
.L1d1b85:
	vmovsd xmm3, qword ptr [rip + menu_row_height]
.L1d1b8d:
	vmovsd xmm0, qword ptr [rbp - 48]
	vmovsd xmm1, qword ptr [rbp - 104]
	vmovsd xmm2, qword ptr [rbp - 80]
	mov rdi, rbx
	mov rsi, r15
	mov edx, r14d
	call draw_rain_effect
.L1d1baa:
	and r13b, byte ptr [rip + byte_30dea4]
	movzx edi, r12b
	test r13b, 1
	je .L1d1bdf
	mov ecx, dword ptr [rip + menu_effects_int_30de9c]
	push 60
	pop rsi
	mov eax, r14d
	xor edx, edx
	div esi
	mov r14d, eax
	cmp ecx, eax
	jne .L1d1bec
	cmp dword ptr [rip + menu_effects_int_30dea0], edi
	jne .L1d1bec
	jmp .L1d1e56
.L1d1bdf:
	push 60
	pop rcx
	mov eax, r14d
	xor edx, edx
	div ecx
	mov r14d, eax
.L1d1bec:
	mov r15d, edi
	mov rdi, rbx
	xor esi, esi
	call get_effect_shape_layer
	mov ecx, r15d
	mov dword ptr [rip + menu_effects_int_30de9c], r14d
	mov dword ptr [rip + menu_effects_int_30dea0], r15d
	mov byte ptr [rip + byte_30dea4], 1
	test rax, rax
	je .L1d1e56
	mov r15, rax
	inc ecx
	xor eax, eax
	mov dword ptr [rbp - 152], ecx
.L1d1c27:
	cmp eax, ecx
	je .L1d1e56
	vmovsd xmm1, qword ptr [rbp - 120]
	vmovsd xmm0, qword ptr [rbp - 176]
	vmovsd xmm2, qword ptr [rbp - 136]
	mov r14d, dword ptr [rip + menu_effects_int_30de9c]
	mov qword ptr [rbp - 160], rax
	test eax, eax
	je .L1d1d0f
	vmovsd xmm0, qword ptr [rip + screen_stage_width]
	vmovsd qword ptr [rbp - 48], xmm0
	call get_selected_theme_id
	vmovsd xmm0, qword ptr [rip + long_243228]
	cmp eax, 55
	je .L1d1c81
	vmovsd xmm0, qword ptr [rip + long_2440e8]
.L1d1c81:
	call scale_to_screen_pixels
	vmovsd qword ptr [rbp - 80], xmm0
	call get_selected_theme_id
	xor ecx, ecx
	cmp eax, 55
	lea rax, [rip + data_240f30]
	sete cl
	vmovsd xmm0, qword ptr [rax + 8*rcx]
	call scale_to_screen_pixels
	vmovsd qword ptr [rbp - 56], xmm0
	call get_selected_theme_id
	vmovsd xmm0, qword ptr [rip + long_243228]
	cmp eax, 55
	je .L1d1cc8
	vmovsd xmm0, qword ptr [rip + long_2440e8]
.L1d1cc8:
	vmovsd xmm1, qword ptr [rbp - 48]
	vsubsd xmm1, xmm1, qword ptr [rbp - 80]
	vsubsd xmm1, xmm1, qword ptr [rbp - 56]
	vmovsd qword ptr [rbp - 56], xmm1
	call scale_to_screen_pixels
	vmovsd qword ptr [rbp - 88], xmm0
	call get_selected_theme_id
	cmp eax, 55
	jne .L1d1cfd
	cmp dword ptr [rip + is_menu_in_alternate_style], 0
	je .L1d1e40
.L1d1cfd:
	vmovsd xmm2, qword ptr [rip + menu_row_height]
.L1d1d05:
	vmovsd xmm0, qword ptr [rbp - 56]
	vmovsd xmm1, qword ptr [rbp - 88]
.L1d1d0f:
	lea rdi, [rbp - 264]
	vmovsd qword ptr [rbp - 56], xmm0
	vmovsd qword ptr [rbp - 88], xmm1
	vmovsd qword ptr [rbp - 112], xmm2
	call init_effect_area
	vmovsd xmm2, qword ptr [rip + long_243370]
	lea r14d, [r14 + 2*r14]
	xor ecx, ecx
.L1d1d38:
	cmp rcx, 10
	je .L1d1e17
	vmovsd xmm1, qword ptr [rip + long_243560]
	vcvtsi2sd xmm0, xmm15, ecx
	lea rax, [rip + menu_effects_data_2c43b0]
	xor r12d, r12d
	mov qword ptr [rbp - 168], rcx
	mov dword ptr [rbp - 128], r14d
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0xf1,0x99,0x05,0xcc,0x13,0x07,0x00
.else
	.byte 0xc4,0xe2,0xf1,0x99,0x05,0xb5,0x13,0x07,0x00
.endif
	movzx r13d, word ptr [rax + 2*rcx]
	vmulsd xmm0, xmm0, qword ptr [rbp - 112]
	vxorpd xmm1, xmm1, xmm1
	vdivsd xmm0, xmm0, qword ptr [rip + long_244630]
	vaddsd xmm0, xmm0, qword ptr [rbp - 104]
	vmovsd qword ptr [rbp - 80], xmm0
.L1d1d8c:
	cmp r12d, 8
	je .L1d1e00
	bt r13d, r12d
	jae .L1d1df3
	vmovsd xmm0, qword ptr [rip + menu_effects_long_2432a0]
	vmovsd qword ptr [rbp - 48], xmm1
	vmovsd xmm2, qword ptr [rip + long_243370]
	vxorpd xmm3, xmm3, xmm3
	mov rdi, rbx
	mov rsi, r15
	lea rdx, [rbp - 264]
	mov ecx, r14d
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0xf1,0xa9,0x05,0x16,0x19,0x07,0x00
.else
	.byte 0xc4,0xe2,0xf1,0xa9,0x05,0xff,0x18,0x07,0x00
.endif
	vmovsd xmm1, qword ptr [rbp - 80]
	vmulsd xmm0, xmm0, qword ptr [rbp - 88]
	vdivsd xmm0, xmm0, qword ptr [rip + menu_effects_long_243e00]
	vaddsd xmm0, xmm0, qword ptr [rbp - 56]
	call draw_effect_glyph
	vmovsd xmm1, qword ptr [rbp - 48]
	vmovsd xmm2, qword ptr [rip + long_243370]
.L1d1df3:
	vaddsd xmm1, xmm1, xmm2
	inc r12d
	add r14d, 7
	jmp .L1d1d8c
.L1d1e00:
	mov rcx, qword ptr [rbp - 168]
	mov r14d, dword ptr [rbp - 128]
	inc rcx
	add r14d, 5
	jmp .L1d1d38
.L1d1e17:
	vxorpd xmm0, xmm0, xmm0
	vxorpd xmm1, xmm1, xmm1
	mov rdi, rbx
	mov rsi, r15
	xor edx, edx
	call set_line_style
	mov rax, qword ptr [rbp - 160]
	mov ecx, dword ptr [rbp - 152]
	inc eax
	jmp .L1d1c27
.L1d1e40:
	vmovsd xmm0, qword ptr [rip + long_242ac0]
	call scale_to_screen_pixels
	vmovaps xmm2, xmm0
	jmp .L1d1d05
.L1d1e56:
	mov r14b, 1
.L1d1e59:
	call is_smooth_highlight_enabled
	mov r12d, eax
	vxorpd xmm0, xmm0, xmm0
	test eax, eax
	je .L1d1ebe
	call get_active_theme_id
	mov r13d, r14d
	cmp eax, 51
	jne .L1d1eae
	call get_theme_settings_block
	test byte ptr [rax + 40], 64
	jne .L1d1eae
	mov rax, qword ptr [rbp - 192]
	mov ecx, 4020000
	cqo
	idiv rcx
	vcvtsi2sd xmm0, xmm15, rdx
	vmulsd xmm0, xmm0, qword ptr [rip + menu_effects_long_243a70]
	call compute_sine
	vmulsd xmm0, xmm0, qword ptr [rip + long_243718]
	jmp .L1d1ecb
.L1d1eae:
	mov dword ptr [rbp - 140], 0
	vxorpd xmm0, xmm0, xmm0
	jmp .L1d1ecb
.L1d1ebe:
	mov r13d, r14d
	mov dword ptr [rbp - 140], 0
.L1d1ecb:
	cmp dword ptr [rbp - 92], 0
	vmovsd qword ptr [rip + highlight_horizontal_scale], xmm0
	je .L1d1ffe
	call is_new_menu_style_active
	test eax, eax
	je .L1d1ffe
	lea rdi, [rip + menu_effects_data_30dea8]
	call get_elapsed_frames_time
	mov r14, qword ptr [rip + menu_effect_objects]
	test r14, r14
	je .L1d1ffe
	mov r15d, eax
	movabs rcx, 627065230636
	mov rax, qword ptr [r14]
	cmp rax, qword ptr [rcx - 1316]
	jne .L1d1ffe
	cmp dword ptr [r14 + 4264], 0
	je .L1d1ffe
	test r15d, r15d
	je .L1d1ffe
	vmovsd xmm2, qword ptr [r14 + 4288]
	vmovsd xmm0, qword ptr [r14 + 4296]
	vxorpd xmm1, xmm1, xmm1
	vucomisd xmm2, xmm1
	jne .L1d1f64
	jp .L1d1f64
	vucomisd xmm0, xmm1
	jne .L1d1f64
	jnp .L1d1ffe
.L1d1f64:
	vmovsd xmm1, qword ptr [rip + long_2426b8]
	mov eax, dword ptr [rip + menu_scroll_smoothness]
	vmovsd qword ptr [rbp - 48], xmm2
	cmp eax, 10
	jl .L1d1f8f
	mov eax, dword ptr [rip + menu_scroll_smoothness]
	cmp eax, 95
	jg .L1d1f8f
	vcvtsi2sd xmm1, xmm15, dword ptr [rip + menu_scroll_smoothness]
.L1d1f8f:
	vdivsd xmm1, xmm1, qword ptr [rip + long_2436a8]
	mov edi, r15d
	call decay_value_over_time
	vmovsd xmm1, qword ptr [rip + long_243b40]
	vmovsd qword ptr [r14 + 4296], xmm0
	mov eax, dword ptr [rip + menu_animation_speed]
	cmp eax, 10
	jl .L1d1fd5
	mov eax, dword ptr [rip + menu_animation_speed]
	vmovsd xmm0, qword ptr [rbp - 48]
	cmp eax, 95
	jg .L1d1fda
	vcvtsi2sd xmm1, xmm15, dword ptr [rip + menu_animation_speed]
	jmp .L1d1fda
.L1d1fd5:
	vmovsd xmm0, qword ptr [rbp - 48]
.L1d1fda:
	vdivsd xmm1, xmm1, qword ptr [rip + long_2436a8]
	mov edi, r15d
	call decay_value_over_time
	mov rdi, rbx
	mov rsi, r14
	vmovsd qword ptr [r14 + 4288], xmm0
	call position_scroll_layers
.L1d1ffe:
	mov dword ptr [rbp - 48], r12d
	test r13b, r13b
	je .L1d2105
	call get_active_theme_id
	cmp eax, 48
	je .L1d2023
	call get_active_theme_id
	cmp eax, 56
	jne .L1d2105
.L1d2023:
	push 16
	pop r12
	lea r14, [rip + visible_row_draw_records]
.L1d202e:
	cmp r12, 112
	je .L1d2105
	mov r15d, dword ptr [r12 + r14 - 4]
	sub r15d, dword ptr [rip + menu_scroll_top_index]
	cmp dword ptr [rbp - 184], 0
	jle .L1d20c9
	cmp qword ptr [r12 + r14 - 16], 0
	je .L1d20c9
	mov r13d, dword ptr [r12 + r14]
	add r13d, dword ptr [rbp - 96]
	mov edi, dword ptr [r12 + r14 - 8]
	mov dword ptr [r12 + r14], r13d
	cmp r13d, 13
	jl .L1d2072
	and qword ptr [r12 + r14 - 16], 0
.L1d2072:
	cmp edi, dword ptr [rip + menu_page_number]
	jne .L1d20c9
	mov eax, dword ptr [rip + menu_scroll_top_index]
	cmp eax, dword ptr [rip + highlight_last_scroll_top]
	jne .L1d20c9
	movabs rax, 627065230636
	mov eax, dword ptr [rax]
	cmp eax, dword ptr [rip + game_native_call_count]
	jne .L1d20c9
	test r15d, r15d
	js .L1d20c9
	call get_visible_row_height_count
	cmp r15d, eax
	jge .L1d20c9
	cmp r13d, 12
	jg .L1d20be
	mov edi, r15d
	call get_row_flag_address
	cmp byte ptr [rax], -2
	jne .L1d20d2
.L1d20be:
	mov rdi, rbx
	push 1
	pop rsi
	call draw_option_list
.L1d20c9:
	add r12, 24
	jmp .L1d202e
.L1d20d2:
	mov rdi, rbx
	mov esi, r15d
	push 1
	pop rdx
	call draw_option_row
	movabs rax, 627065230636
	mov eax, dword ptr [rax - 4]
	sub eax, dword ptr [rip + menu_scroll_top_index]
	cmp r15d, eax
	jne .L1d20c9
	mov rdi, rbx
	mov esi, r15d
	call resize_highlight_to_text
	jmp .L1d20c9
.L1d2105:
	cmp dword ptr [rbp - 92], 0
	je .L1d2181
	mov r15d, dword ptr [rip + grid_visible_item_bits]
	test r15d, r15d
	je .L1d2181
	cmp dword ptr [rbp - 184], 0
	je .L1d2181
	movabs rax, 627065230636
	mov r14, qword ptr [rax - 3372]
	test r14, r14
	je .L1d2173
	movabs rax, 3552864306453825095
	cmp qword ptr [r14], rax
	jne .L1d2173
	movabs rcx, 627065230636
	mov rax, qword ptr [r14 + 8]
	cmp rax, qword ptr [rcx - 1316]
	jne .L1d2173
	call get_selected_theme_id
	cmp eax, 55
	jne .L1d2173
	cmp dword ptr [rip + is_menu_in_alternate_style], 0
	je .L1d29a2
.L1d2173:
	and dword ptr [rip + grid_item_count], 0
	and dword ptr [rip + grid_visible_item_bits], 0
.L1d2181:
	call get_active_theme_id
	mov r13d, dword ptr [rbp - 48]
	cmp eax, 53
	jne .L1d2352
	mov eax, dword ptr [rip + highlight_pulse_width]
	mov r9d, dword ptr [rip + menu_page_number]
	mov r8d, dword ptr [rip + selected_menu_row]
	mov r10d, dword ptr [rip + int_303170]
	cmp dword ptr [rbp - 92], 0
	je .L1d221f
	push 60
	pop rcx
	mov edx, dword ptr [rbp - 96]
	add edx, dword ptr [rip + menu_effects_int_30e220]
	cmp byte ptr [rip + menu_effects_byte_30e224], 1
	mov edi, edx
	mov dword ptr [rip + menu_effects_int_30e220], edx
	push 2
	pop rdx
	jne .L1d222b
	cmp dword ptr [rip + menu_effects_int_30e234], r10d
	jne .L1d222b
	mov r11d, dword ptr [rip + menu_tab_depth]
	cmp dword ptr [rip + menu_effects_int_30e228], r9d
	jne .L1d225b
	cmp dword ptr [rip + menu_effects_int_30e22c], r11d
	jne .L1d225b
	cmp dword ptr [rip + menu_effects_int_30e230], r8d
	je .L1d225b
	mov dword ptr [rip + highlight_pulse_width], 40
	mov byte ptr [rip + menu_effects_byte_30e218], 1
	mov dword ptr [rip + menu_effects_int_30e220], 2
	push 40
	pop rsi
	jmp .L1d225f
.L1d221f:
	mov byte ptr [rip + menu_effects_byte_30e224], 0
	jmp .L1d2377
.L1d222b:
	mov r11d, dword ptr [rip + menu_tab_depth]
	mov sil, 1
	mov dword ptr [rip + highlight_pulse_width], 60
	mov dword ptr [rip + menu_effects_int_30e220], 2
	mov byte ptr [rip + menu_effects_byte_30e21c], sil
	mov byte ptr [rip + menu_effects_byte_30e218], sil
	mov esi, ecx
	jmp .L1d225f
.L1d225b:
	mov esi, eax
	mov edx, edi
.L1d225f:
	push 40
	pop rdi
	mov dword ptr [rip + menu_effects_int_30e234], r10d
	mov dword ptr [rip + menu_effects_int_30e22c], r11d
	mov r11b, byte ptr [rip + menu_effects_byte_30e21c]
	mov r10b, byte ptr [rip + menu_effects_byte_30e218]
	mov dword ptr [rip + menu_effects_int_30e228], r9d
	mov dword ptr [rip + menu_effects_int_30e230], r8d
	lea r8, [rip + menu_effects_byte_30e21c]
	lea r9, [rip + menu_effects_byte_30e218]
	mov byte ptr [rip + menu_effects_byte_30e224], 1
.L1d22a1:
	cmp edx, 2
	jl .L1d2319
	test r11b, 1
	je .L1d22c8
	mov r11b, 1
	mov r15d, edi
	mov r12, r8
	mov r14d, r10d
	cmp esi, 44
	lea esi, [rsi - 4]
	mov dword ptr [rip + highlight_pulse_width], esi
	jl .L1d22ee
	jmp .L1d230b
.L1d22c8:
	test r10b, 1
	je .L1d2305
	mov r14b, 1
	xor r10d, r10d
	mov r15d, ecx
	mov r12, r9
	mov r11d, 0
	cmp esi, 57
	lea esi, [rsi + 4]
	mov dword ptr [rip + highlight_pulse_width], esi
	jl .L1d230b
.L1d22ee:
	xor r11d, r11d
	mov esi, r15d
	mov r14d, r10d
	mov dword ptr [rip + highlight_pulse_width], r15d
	mov byte ptr [r12], 0
	jmp .L1d230b
.L1d2305:
	xor r14d, r14d
	xor r11d, r11d
.L1d230b:
	add edx, -2
	mov r10d, r14d
	mov dword ptr [rip + menu_effects_int_30e220], edx
	jmp .L1d22a1
.L1d2319:
	movabs rcx, 627065230636
	cmp dword ptr [rcx - 3208], 0
	jne .L1d2347
	xor ecx, ecx
	mov dword ptr [rip + highlight_pulse_width], 60
	mov byte ptr [rip + menu_effects_byte_30e21c], cl
	mov byte ptr [rip + menu_effects_byte_30e218], cl
	push 60
	pop rsi
.L1d2347:
	cmp esi, eax
	je .L1d2352
	mov byte ptr [rip + byte_30d578], 1
.L1d2352:
	cmp dword ptr [rbp - 92], 0
	je .L1d2377
	mov eax, dword ptr [rip + is_menu_open]
	xor r14d, r14d
	test r13d, r13d
	je .L1d237a
	test eax, eax
	je .L1d237a
	cmp dword ptr [rip + is_menu_in_alternate_style], 0
	je .L1d2789
.L1d2377:
	xor r14d, r14d
.L1d237a:
	movzx eax, r14b
	cmp dword ptr [rip + menu_effects_int_30de18], eax
	jne .L1d23e9
	test r14b, r14b
	je .L1d251d
	mov eax, dword ptr [rip + backdrop_shown_page_key]
	cmp eax, dword ptr [rip + menu_page_number]
	mov r15d, dword ptr [rip + menu_tab_depth]
	jne .L1d23e0
	cmp dword ptr [rip + menu_effects_int_30de20], r15d
	jne .L1d23e0
	movabs rax, 627065230636
	mov eax, dword ptr [rax]
	cmp eax, dword ptr [rip + game_native_call_count]
	jne .L1d23e0
	cmp byte ptr [rip + is_row_fade_active], 1
	jne .L1d2532
	mov eax, dword ptr [rip + menu_effects_int_30de30]
	cmp eax, dword ptr [rip + menu_frame_counter]
	je .L1d2528
.L1d23e0:
	mov r12d, dword ptr [rip + menu_page_number]
	jmp .L1d23fe
.L1d23e9:
	mov r12d, dword ptr [rip + menu_page_number]
	mov r15d, dword ptr [rip + menu_tab_depth]
	xor eax, eax
	test r14b, r14b
	je .L1d2409
.L1d23fe:
	mov edi, dword ptr [rip + menu_page_number]
	call get_visible_row_count
.L1d2409:
	mov esi, dword ptr [rip + menu_frame_counter]
	mov ecx, dword ptr [rip + menu_effects_int_30de20]
	mov edx, dword ptr [rip + backdrop_shown_page_key]
	mov edi, ecx
	xor edx, r12d
	xor edi, r15d
	or edi, edx
	movabs rdx, 4607182418800017408
	setne dil
	test r14b, r14b
	je .L1d24bf
	test eax, eax
	jle .L1d24bf
	cmp dword ptr [rip + menu_effects_int_30de18], 0
	je .L1d24bf
	cmp eax, dword ptr [rip + backdrop_stable_frame_count]
	sete r8b
	or r8b, dil
	cmp r8b, 1
	jne .L1d24bf
	test dil, dil
	je .L1d2850
	vmovsd xmm0, qword ptr [rip + menu_effects_long_30de48]
	xor edx, edx
	cmp r15d, ecx
	mov dword ptr [rip + backdrop_stable_frame_count], eax
	mov rax, qword ptr [rbp - 192]
	mov dword ptr [rip + backdrop_shown_page_key], r12d
	mov dword ptr [rip + menu_effects_int_30de20], r15d
	mov dword ptr [rip + menu_effects_int_30de30], esi
	mov byte ptr [rip + is_row_fade_active], 1
	setl dl
	and qword ptr [rip + row_fade_progress], 0
	mov dword ptr [rip + menu_effects_int_30de28], edx
	mov qword ptr [rip + menu_effects_long_30de38], rax
	vmovsd qword ptr [rip + menu_effects_long_30de40], xmm0
	push 1
	pop rcx
	jmp .L1d250e
.L1d24bf:
	test eax, eax
	mov sil, byte ptr [rip + is_row_fade_active]
	vcvtsi2sd xmm0, xmm15, eax
	mov byte ptr [rip + is_row_fade_active], 0
	mov dword ptr [rip + backdrop_shown_page_key], r12d
	mov dword ptr [rip + menu_effects_int_30de20], r15d
	mov dword ptr [rip + backdrop_stable_frame_count], eax
	mov qword ptr [rip + row_fade_progress], rdx
	setg cl
	and r14b, cl
	movzx ecx, r14b
	vmovsd qword ptr [rip + menu_effects_long_30de48], xmm0
	mov dword ptr [rip + menu_effects_int_30de18], ecx
	xor ecx, ecx
	cmp sil, 1
	jne .L1d2532
.L1d250e:
	movabs rax, 627065230636
	or dword ptr [rax], -1
	jmp .L1d2524
.L1d251d:
	movzx ecx, byte ptr [rip + is_row_fade_active]
.L1d2524:
	test ecx, ecx
	je .L1d2532
.L1d2528:
	vmovsd xmm0, qword ptr [rip + menu_effects_long_30de48]
	jmp .L1d253a
.L1d2532:
	vmovsd xmm0, qword ptr [rip + long_243298]
.L1d253a:
	vmovsd qword ptr [rip + menu_visible_height], xmm0
	test r13d, r13d
	je .L1d25f4
	cmp dword ptr [rbp - 92], 0
	je .L1d2803
	mov eax, dword ptr [rip + menu_page_number]
	cmp eax, dword ptr [rip + menu_effects_int_2cba48]
	jne .L1d260d
	mov eax, dword ptr [rip + menu_effects_int_30e238]
	cmp eax, dword ptr [rip + menu_tab_depth]
	jne .L1d260d
	lea rdi, [rip + int_30e250]
	call get_elapsed_frames_time
	test eax, eax
	je .L1d26bb
	mov r14d, eax
	xor r15d, r15d
	lea r12, [rip + highlight_decay_values]
.L1d259a:
	cmp r15, 16
	je .L1d2815
	vmovsd xmm0, qword ptr [r15 + r12]
	vmovsd xmm1, qword ptr [rip + long_243b40]
	mov eax, dword ptr [rip + menu_animation_speed]
	cmp eax, 10
	jl .L1d25d8
	vmovsd xmm1, qword ptr [rip + long_243b40]
	mov eax, dword ptr [rip + menu_animation_speed]
	cmp eax, 95
	jg .L1d25d8
	vcvtsi2sd xmm1, xmm15, dword ptr [rip + menu_animation_speed]
.L1d25d8:
	vdivsd xmm1, xmm1, qword ptr [rip + long_2436a8]
	mov edi, r14d
	call decay_value_over_time
	vmovsd qword ptr [r15 + r12], xmm0
	add r15, 8
	jmp .L1d259a
.L1d25f4:
	and qword ptr [rip + list_scroll_animation_offset], 0
	vxorpd xmm0, xmm0, xmm0
	vmovapd xmmword ptr [rip + highlight_decay_values], xmm0
	jmp .L1d2803
.L1d260d:
	and qword ptr [rip + menu_effects_long_30de78], 0
	and qword ptr [rip + list_scroll_speed], 0
	and qword ptr [rip + list_scroll_animation_offset], 0
	call get_active_theme_id
	vxorpd xmm0, xmm0, xmm0
	cmp eax, 51
	jne .L1d2669
	movabs rax, 627065230636
	mov ecx, dword ptr [rip + highlight_last_scroll_top]
	mov eax, dword ptr [rax - 4]
	add ecx, dword ptr [rip + selected_menu_row]
	sub eax, ecx
	add eax, dword ptr [rip + menu_scroll_top_index]
	vcvtsi2sd xmm1, xmm15, eax
	vmovsd xmm0, qword ptr [rip + data_2cb650]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0xf1,0xa9,0x05,0x07,0xaf,0x13,0x00
.else
	.byte 0xc4,0xe2,0xf1,0xa9,0x05,0x90,0xaa,0x13,0x00
.endif
.L1d2669:
	vmovsd qword ptr [rip + list_scroll_start_offset], xmm0
	and qword ptr [rip + data_30de68], 0
	and qword ptr [rip + long_30e248], 0
	movabs rcx, 627065230636
	mov eax, dword ptr [rip + menu_scroll_top_index]
	mov dword ptr [rip + highlight_last_scroll_top], eax
	mov eax, dword ptr [rip + selected_menu_row]
	mov dword ptr [rcx - 4], eax
	mov eax, dword ptr [rip + menu_page_number]
	mov edx, dword ptr [rip + menu_tab_depth]
	mov dword ptr [rip + menu_effects_int_2cba48], eax
	mov dword ptr [rip + menu_effects_int_30e238], edx
	or dword ptr [rcx], -1
.L1d26bb:
	cmp byte ptr [rbp - 140], 0
	je .L1d272f
	movabs rax, 627065230636
	cmp dword ptr [rax + 2892], 0
	je .L1d272f
	vmovsd xmm0, qword ptr [rip + screen_stage_width]
	vmovsd qword ptr [rbp - 48], xmm0
	vmovsd xmm0, qword ptr [rip + long_2437d0]
	call scale_to_screen_pixels
	vaddsd xmm0, xmm0, qword ptr [rbp - 48]
	vmovsd xmm1, qword ptr [rip + highlight_horizontal_scale]
	movabs rax, 627065230636
	lea rdx, [rip + data_248a8d]
	lea rsi, [rax + 2868]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0xf9,0x99,0x0d,0x01,0x8f,0x0f,0x00
.else
	.byte 0xc4,0xe2,0xf9,0x99,0x0d,0x9a,0x8a,0x0f,0x00
.endif
	vmovq r8, xmm1
	push 5
	pop rcx
	mov rdi, rbx
	call set_flash_property
.L1d272f:
	lea rdi, [rip + backdrop_last_frame_stamp]
	call get_elapsed_frames_time
	vmovsd xmm0, qword ptr [rip + list_scroll_start_offset]
	vxorpd xmm2, xmm2, xmm2
	mov r14d, eax
	vucomisd xmm2, xmm0
	setp al
	setne cl
	or cl, al
	test r14d, r14d
	setne al
	and al, cl
	cmp al, 1
	jne .L1d2803
	vmovsd xmm1, qword ptr [rip + menu_effects_long_30de78]
	vucomisd xmm1, xmm2
	jne .L1d2776
	jnp .L1d27b1
.L1d2776:
	mov eax, r14d
	vcvtsi2sd xmm2, xmm15, rax
	vmulsd xmm1, xmm1, xmm2
	call move_toward_zero
	jmp .L1d27cc
.L1d2789:
	call get_selected_theme_id
	mov edi, eax
	call is_video_theme_index
	test eax, eax
	je .L1d2377
	lea rax, [rip + clock_gettime_function]
	cmp qword ptr [rax], 0
	setne r14b
	jmp .L1d237a
.L1d27b1:
	vmovsd qword ptr [rbp - 48], xmm0
	call get_scroll_smoothness_factor
	vmovapd xmm1, xmm0
	vmovsd xmm0, qword ptr [rbp - 48]
	mov edi, r14d
	call decay_value_over_time
.L1d27cc:
	vxorpd xmm1, xmm1, xmm1
	vmovsd qword ptr [rip + list_scroll_start_offset], xmm0
	vucomisd xmm0, xmm1
	jne .L1d27e8
	jp .L1d27e8
	and qword ptr [rip + menu_effects_long_30de78], 0
.L1d27e8:
	movabs rax, 627065230636
	mov rdi, rbx
	mov esi, dword ptr [rax - 4]
	sub esi, dword ptr [rip + highlight_last_scroll_top]
	call draw_selection_highlight
.L1d2803:
	add rsp, 232
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L1d2815:
	vmovsd xmm2, qword ptr [rip + list_scroll_speed]
	vmovsd xmm0, qword ptr [rip + list_scroll_animation_offset]
	vxorpd xmm1, xmm1, xmm1
	vucomisd xmm2, xmm1
	vmovsd qword ptr [rbp - 48], xmm0
	jne .L1d283a
	jnp .L1d2902
.L1d283a:
	mov eax, r14d
	vcvtsi2sd xmm1, xmm15, rax
	vmulsd xmm1, xmm2, xmm1
	call move_toward_zero
	jmp .L1d2938
.L1d2850:
	movzx ecx, byte ptr [rip + is_row_fade_active]
	cmp ecx, 1
	jne .L1d2524
	cmp esi, dword ptr [rip + menu_effects_int_30de30]
	je .L1d2524
	vmovsd xmm0, qword ptr [rip + menu_effects_long_30de40]
	cmp dword ptr [rip + menu_effects_int_30de28], 0
	mov dword ptr [rip + menu_effects_int_30de30], esi
	mov esi, 210000
	vcvtsi2sd xmm1, xmm15, eax
	mov eax, 250000
	cmove esi, eax
	mov eax, 150000
	vucomisd xmm1, xmm0
	cmovne eax, esi
	cmovp eax, esi
	mov rsi, qword ptr [rbp - 192]
	sub rsi, qword ptr [rip + menu_effects_long_30de38]
	js .L1d2a5c
	cmp rsi, rax
	jge .L1d2a5c
	vcvtsi2sd xmm2, xmm15, rsi
	vcvtsi2sd xmm3, xmm15, eax
	vmovsd xmm4, qword ptr [rip + long_243380]
	vsubsd xmm1, xmm1, xmm0
	vdivsd xmm2, xmm2, xmm3
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0xe9,0xa9,0x25,0x10,0x11,0x07,0x00
.else
	.byte 0xc4,0xe2,0xe9,0xa9,0x25,0xf9,0x10,0x07,0x00
.endif
	vmulsd xmm3, xmm2, xmm2
	vmovsd qword ptr [rip + row_fade_progress], xmm2
	vmulsd xmm2, xmm3, xmm4
	vfmadd213sd xmm1, xmm2, xmm0
	vmovsd qword ptr [rip + menu_effects_long_30de48], xmm1
	jmp .L1d250e
.L1d2902:
	vmovsd xmm1, qword ptr [rip + long_243b40]
	mov eax, dword ptr [rip + menu_animation_speed]
	cmp eax, 10
	jl .L1d2928
	mov eax, dword ptr [rip + menu_animation_speed]
	cmp eax, 95
	jg .L1d2928
	vcvtsi2sd xmm1, xmm15, dword ptr [rip + menu_animation_speed]
.L1d2928:
	vdivsd xmm1, xmm1, qword ptr [rip + long_2436a8]
	mov edi, r14d
	call decay_value_over_time
.L1d2938:
	vxorpd xmm1, xmm1, xmm1
	vmovsd qword ptr [rip + list_scroll_animation_offset], xmm0
	vucomisd xmm0, xmm1
	jne .L1d2954
	jp .L1d2954
	and qword ptr [rip + list_scroll_speed], 0
.L1d2954:
	vmovsd xmm1, qword ptr [rbp - 48]
	movabs rax, 627065230636
	cmp dword ptr [rax], -1
	je .L1d26bb
	vxorpd xmm0, xmm0, xmm0
	vucomisd xmm1, xmm0
	jne .L1d297c
	jnp .L1d2a24
.L1d297c:
	push 1
	pop rsi
	mov rdi, rbx
	call draw_option_list
	mov eax, dword ptr [rip + option_change_revision]
	movabs rcx, 627065230636
	mov dword ptr [rcx + 2764], eax
	jmp .L1d26bb
.L1d29a2:
	mov r12d, dword ptr [rbp - 96]
	lea r13, [rip + grid_item_records]
	neg r12d
.L1d29b0:
	test r15d, r15d
	je .L1d2181
	tzcnt edx, r15d
	movabs rdi, 627065230636
	imul rsi, rdx, 40
	lea rax, [r13 + rsi]
	mov ecx, dword ptr [rsi + r13 + 16]
	mov esi, dword ptr [rsi + r13 + 20]
	cmp dword ptr [rdi - 3208], 0
	je .L1d29f2
	mov edi, esi
	sub edi, ecx
	cmp edi, dword ptr [rbp - 96]
	jg .L1d2a04
	cmp edi, r12d
	jl .L1d2a04
.L1d29f2:
	mov dword ptr [rax + 16], esi
	push -2
	pop rax
	mov ecx, edx
	rol eax, cl
	and dword ptr [rip + grid_visible_item_bits], eax
	jmp .L1d2a12
.L1d2a04:
	mov esi, dword ptr [rbp - 96]
	test edi, edi
	cmovs esi, r12d
	add esi, ecx
	mov dword ptr [rax + 16], esi
.L1d2a12:
	mov rdi, rbx
	mov rsi, r14
	call draw_fading_glow_pair
	blsr r15d, r15d
	jmp .L1d29b0
.L1d2a24:
	vmovsd xmm1, qword ptr [rip + highlight_decay_values]
	vucomisd xmm1, xmm0
	jne .L1d2a4c
	jp .L1d2a4c
	vmovsd xmm0, qword ptr [rip + data_30de68]
	vxorpd xmm1, xmm1, xmm1
	vucomisd xmm0, xmm1
	jne .L1d2a4c
	jnp .L1d26bb
.L1d2a4c:
	push 1
	pop rsi
	mov rdi, rbx
	call draw_scrollbar
	jmp .L1d26bb
.L1d2a5c:
	vmovsd qword ptr [rip + menu_effects_long_30de48], xmm1
	mov qword ptr [rip + row_fade_progress], rdx
	mov byte ptr [rip + is_row_fade_active], 0
	xor ecx, ecx
	jmp .L1d250e
.L1d2a79:
	vmovsd xmm0, qword ptr [rip + long_242ac0]
	call scale_to_screen_pixels
	vmovapd xmm3, xmm0
	jmp .L1d1b8d
	.size draw_menu_backdrop_effects, . - draw_menu_backdrop_effects
.endif

// Creates and plays the animated clip shown on the start page with fades.
.ifndef FROM_C_animate_menu_intro
	.section .text.animate_menu_intro,"ax",@progbits
	.globl animate_menu_intro
	.type animate_menu_intro,@function
animate_menu_intro:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 296
	movabs r13, 627065227264
	mov r15d, esi
	cmp qword ptr [r13], 0
	je .L1d3e3a
	mov r14d, 49152
	add r14, qword ptr [r13]
	jmp .L1d3e3d
.L1d3e3a:
	xor r14d, r14d
.L1d3e3d:
	cmp dword ptr [rip + int_2cba50], 0
	je .L1d4810
	cmp dword ptr [rip + is_flash_menu_ready], 0
	je .L1d4810
	test r14, r14
	je .L1d4810
	movabs rax, 3552576281517770311
	cmp qword ptr [r14], rax
	jne .L1d3e80
	mov rax, qword ptr [r14 + 8]
	cmp rax, qword ptr [r13 + 2056]
	je .L1d3f1b
.L1d3e80:
	test r15d, r15d
	je .L1d4810
	mov eax, dword ptr [rip + menu_page_number]
	cmp eax, 10
	jne .L1d4810
	mov r12, rdi
	mov edx, 7688
	mov rdi, r14
	xor esi, esi
	call memset
	lea rbx, [r14 + 16]
	mov rdi, rbx
	call clear_flash_value
	mov rsi, rbx
	lea rdx, [rip + aFlashDisplaySp]
	mov eax, GAME_CODE_214F9B0
	mov rdi, r12
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	movabs rbx, 3552576281517770311
	call rax
	test al, al
	je .L1d4810
	lea rsi, [r13 + 2072]
	lea rdx, [rip + aAddchild]
	push 1
	pop r8
	mov rdi, r12
	lea rcx, [r14 + 16]
	call invoke_flash_method
	or dword ptr [r14 + 7624], -1
	mov rdi, r12
	mov rax, qword ptr [r13 + 2056]
	mov qword ptr [r14 + 8], rax
	mov qword ptr [r14], rbx
.L1d3f1b:
	cmp dword ptr [r14 + 7664], 0
	jne .L1d3fea
	vmovsd xmm1, qword ptr [rip + menu_panel_width]
	vxorps xmm0, xmm0, xmm0
	mov r12, rdi
	vmovaps xmmword ptr [rbp - 144], xmm0
	vmovsd qword ptr [rbp - 48], xmm1
	vmovsd qword ptr [rbp - 128], xmm1
	call get_active_theme_id
	vmovsd xmm0, qword ptr [rbp - 48]
	cmp eax, 52
	jne .L1d3f66
	vmovsd xmm0, qword ptr [rip + long_2436b0]
	call scale_to_screen_pixels
.L1d3f66:
	lea r13, [rbp - 336]
	xor ebx, ebx
	vmovsd qword ptr [rbp - 120], xmm0
.L1d3f74:
	cmp rbx, 4
	je .L1d3f94
	vmovsd xmm0, qword ptr [rbp + 8*rbx - 144]
	mov rdi, r13
	call set_flash_number
	inc rbx
	add r13, 48
	jmp .L1d3f74
.L1d3f94:
	lea r13, [r14 + 7640]
	mov rdi, r13
	call clear_flash_value
	lea rdx, [rip + aFlashGeomRecta]
	lea rcx, [rbp - 336]
	push 4
	pop r8
	mov eax, GAME_CODE_214F9B0
	mov rdi, r12
	mov rsi, r13
	xor r9d, r9d
	call rax
	test al, al
	je .L1d3fdf
	lea rsi, [r14 + 16]
	lea rdx, [rip + aScrollrect]
	mov rdi, r12
	mov rcx, r13
	call set_flash_member
.L1d3fdf:
	or dword ptr [r14 + 7624], -1
	mov rdi, r12
.L1d3fea:
	cmp byte ptr [rip + menu_effects_byte_30e640], 0
	jne .L1d4002
	or dword ptr [r14 + 7624], -1
	mov byte ptr [rip + menu_effects_byte_30e640], 1
.L1d4002:
	test r15d, r15d
	je .L1d4017
	mov eax, dword ptr [rip + menu_page_number]
	xor ebx, ebx
	cmp eax, 10
	sete bl
	jmp .L1d4019
.L1d4017:
	xor ebx, ebx
.L1d4019:
	mov r12d, dword ptr [rip + selected_menu_row]
	cmp dword ptr [r14 + 7628], ebx
	je .L1d404c
	lea rsi, [r14 + 16]
	mov r8d, ebx
	lea rdx, [rip + data_25812e]
	push 2
	pop rcx
	mov r15, rdi
	call set_flash_property
	mov rdi, r15
	mov dword ptr [r14 + 7628], ebx
.L1d404c:
	test ebx, ebx
	sete al
	cmp r12d, 36
	setae cl
	or cl, al
	jne .L1d4810
	mov eax, dword ptr [rip + menu_frame_counter]
	cmp eax, dword ptr [r14 + 7632]
	je .L1d4810
	mov eax, dword ptr [rip + menu_frame_counter]
	lea r13, [rip + pointer_23e040]
	mov dword ptr [r14 + 7632], eax
	imul rax, r12, 56
	add r13, rax
	mov al, byte ptr [r14 + r12 + 7552]
	test al, al
	jne .L1d42db
	imul rbx, r12, 48
	mov qword ptr [rbp - 56], rdi
	mov byte ptr [r14 + r12 + 7552], 2
	lea r15, [r14 + rbx + 64]
	mov rdi, r15
	call clear_flash_value
	mov qword ptr [rbp - 48], r13
	cmp r12d, 33
	ja .L1d4160
	mov rdx, qword ptr [r13 + 8]
	mov r13, qword ptr [rbp - 56]
	mov eax, GAME_CODE_214F9B0
	mov rsi, r15
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	mov rdi, r13
	call rax
	test al, al
	je .L1d42cc
	lea rdx, [rip + data_25812e]
	push 2
	pop rcx
	mov rdi, r13
	mov rsi, r15
	xor r8d, r8d
	call set_flash_property
	lea rsi, [r14 + 16]
	lea rdx, [rip + aAddchild]
	push 1
	pop r8
	mov rdi, r13
	mov rcx, r15
	call invoke_flash_method
	mov r13, qword ptr [rbp - 48]
	vmovss xmm0, dword ptr [r13 + 36]
	vmovss xmm1, dword ptr [r13 + 40]
	vmovss dword ptr [r14 + 4*r12 + 6976], xmm0
	vmovss dword ptr [r14 + 4*r12 + 7120], xmm1
	vmovss xmm0, dword ptr [r13 + 44]
	vmovss dword ptr [r14 + 4*r12 + 7264], xmm0
	vmovss xmm0, dword ptr [r13 + 48]
	jmp .L1d42b3
.L1d4160:
	mov r13, qword ptr [rbp - 56]
	lea rdx, [rip + aFlashDisplaySp]
	mov eax, GAME_CODE_214F9B0
	mov rsi, r15
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	mov rdi, r13
	call rax
	test al, al
	je .L1d42cc
	lea rdx, [rip + data_25812e]
	push 2
	pop rcx
	mov rdi, r13
	mov rsi, r15
	xor r8d, r8d
	call set_flash_property
	lea rsi, [r14 + 16]
	lea rdx, [rip + aAddchild]
	push 1
	pop r8
	mov rdi, r13
	mov rcx, r15
	call invoke_flash_method
	mov rax, qword ptr [rbp - 48]
	lea rsi, [r14 + rbx + 5248]
	lea rbx, [r14 + rbx + 3520]
	mov rdi, r13
	mov rdx, rbx
	mov rcx, qword ptr [rax + 16]
	call create_picture_loader
	test eax, eax
	je .L1d42cc
	mov rax, qword ptr [rbp - 48]
	lea rdx, [rip + data_248a8d]
	movzx eax, word ptr [rax + 26]
	mov dword ptr [rbp - 64], eax
	neg eax
	vcvtsi2sd xmm0, xmm15, eax
	vmulsd xmm0, xmm0, qword ptr [rip + long_2436a0]
	mov dword ptr [rbp - 72], eax
	vmovq r8, xmm0
	push 5
	pop rcx
	mov rdi, r13
	mov rsi, rbx
	call set_flash_property
	mov rax, qword ptr [rbp - 48]
	mov rsi, rbx
	mov qword ptr [rbp - 80], rbx
	lea rdx, [rip + data_2476bd]
	mov rdi, r13
	movzx eax, word ptr [rax + 28]
	mov ebx, eax
	mov dword ptr [rbp - 88], eax
	neg ebx
	vcvtsi2sd xmm0, xmm15, ebx
	vmulsd xmm0, xmm0, qword ptr [rip + long_2436a0]
	vmovq r8, xmm0
	push 5
	pop rcx
	call set_flash_property
	lea rdx, [rip + aAddchild]
	push 1
	pop r8
	mov rcx, qword ptr [rbp - 80]
	mov rdi, r13
	mov r13, qword ptr [rbp - 48]
	mov rsi, r15
	call invoke_flash_method
	vcvtsi2ss xmm0, xmm15, dword ptr [rbp - 72]
	vmovss xmm1, dword ptr [rip + int_240138]
	vmulss xmm0, xmm0, xmm1
	vmovss dword ptr [r14 + 4*r12 + 6976], xmm0
	vcvtsi2ss xmm0, xmm15, ebx
	vmulss xmm0, xmm0, xmm1
	vmovss dword ptr [r14 + 4*r12 + 7120], xmm0
	vcvtsi2ss xmm0, xmm15, dword ptr [rbp - 64]
	vmovss dword ptr [r14 + 4*r12 + 7264], xmm0
	vcvtsi2ss xmm0, xmm15, dword ptr [rbp - 88]
.L1d42b3:
	mov rdi, qword ptr [rbp - 56]
	vmovss dword ptr [r14 + 4*r12 + 7408], xmm0
	mov byte ptr [r14 + r12 + 7552], 1
	jmp .L1d42e3
.L1d42cc:
	mov rdi, r13
	mov al, byte ptr [r14 + r12 + 7552]
	mov r13, qword ptr [rbp - 48]
.L1d42db:
	cmp al, 1
	jne .L1d4810
.L1d42e3:
	mov eax, dword ptr [r14 + 7624]
	cmp eax, r12d
	je .L1d4582
	test eax, eax
	js .L1d4323
	cmp byte ptr [r14 + rax + 7552], 1
	jne .L1d4323
	imul rax, rax, 48
	lea rdx, [rip + data_25812e]
	lea rsi, [r14 + rax + 64]
	push 2
	pop rcx
	xor r8d, r8d
	mov rbx, rdi
	call set_flash_property
	mov rdi, rbx
.L1d4323:
	mov dword ptr [r14 + 7624], r12d
	mov r15, rdi
	vmovss xmm1, dword ptr [r13 + 44]
	vmovss xmm2, dword ptr [r13 + 48]
	vcvtss2sd xmm4, xmm1, xmm1
	vcvtss2sd xmm3, xmm2, xmm2
	vmovsd xmm0, qword ptr [rip + menu_scale_factors]
	vucomiss xmm1, xmm2
	vmulsd xmm0, xmm0, qword ptr [rip + long_244720]
	vmovaps xmm1, xmm4
	vmovsd qword ptr [rbp - 104], xmm4
	ja .L1d4364
	vmovaps xmm1, xmm3
.L1d4364:
	vdivsd xmm0, xmm0, xmm1
	vmovsd qword ptr [rbp - 88], xmm3
	mov qword ptr [rbp - 48], r13
	vmovsd qword ptr [rbp - 56], xmm0
	vcvtss2sd xmm0, xmm15, dword ptr [r13 + 36]
	vmovsd qword ptr [rbp - 96], xmm0
	vcvtss2sd xmm0, xmm15, dword ptr [r13 + 40]
	vmovsd qword ptr [rbp - 80], xmm0
	vmovsd xmm0, qword ptr [rip + menu_panel_width]
	vmulsd xmm0, xmm0, qword ptr [rip + long_2436a0]
	vmovsd qword ptr [rbp - 64], xmm0
	call get_active_theme_id
	vmovsd xmm0, qword ptr [rbp - 64]
	cmp eax, 52
	jne .L1d43c5
	vmovsd xmm0, qword ptr [rip + long_2436b0]
	call scale_to_screen_pixels
	vmulsd xmm0, xmm0, qword ptr [rip + long_2436a0]
.L1d43c5:
	mov r8, qword ptr [rip + menu_left_edge]
	lea rbx, [r14 + 16]
	vmovsd qword ptr [rbp - 72], xmm0
	lea rdx, [rip + data_248a8d]
	push 5
	pop r13
	mov rdi, r15
	mov rsi, rbx
	mov ecx, r13d
	call set_flash_property
	vmovsd xmm0, qword ptr [rip + menu_footer_height]
	lea rdx, [rip + data_2476bd]
	mov rdi, r15
	mov rsi, rbx
	mov ecx, r13d
	vaddsd xmm0, xmm0, qword ptr [rip + data_2cb650]
	vmovq r8, xmm0
	call set_flash_property
	vmovq xmm0, qword ptr [rbp - 56]
	imul rax, r12, 48
	lea rdx, [rip + aScalex]
	mov rdi, r15
	lea rbx, [r14 + rax + 64]
	mov rsi, rbx
	vmovq r13, xmm0
	push 5
	pop rcx
	mov r8, r13
	call set_flash_property
	lea rdx, [rip + aScaley]
	mov rdi, r15
	mov rsi, rbx
	push 5
	pop rcx
	mov r8, r13
	call set_flash_property
	cmp r12d, 34
	jae .L1d4509
	vmovsd xmm0, qword ptr [rip + long_2436a0]
	vmovsd xmm1, qword ptr [rbp - 56]
	lea rdx, [rip + data_248a8d]
	vmulsd xmm0, xmm0, qword ptr [rbp - 104]
	vaddsd xmm0, xmm0, qword ptr [rbp - 96]
	vfnmadd213sd xmm0, xmm1, qword ptr [rbp - 64]
	vmovq r8, xmm0
	push 5
	pop r13
	mov rdi, r15
	mov rsi, rbx
	mov ecx, r13d
	call set_flash_property
	vmovsd xmm0, qword ptr [rip + long_2436a0]
	vmovsd xmm1, qword ptr [rbp - 56]
	lea rdx, [rip + data_2476bd]
	mov rdi, r15
	mov rsi, rbx
	mov ecx, r13d
	vmulsd xmm0, xmm0, qword ptr [rbp - 88]
	vaddsd xmm0, xmm0, qword ptr [rbp - 80]
	vfnmadd213sd xmm0, xmm1, qword ptr [rbp - 72]
	vmovq r8, xmm0
	call set_flash_property
	vmovq xmm0, qword ptr [rip + long_243370]
	lea r13, [rbp - 336]
	mov rdi, r13
	call set_flash_number
	lea rdx, [rip + aGotoandplay]
	push 1
	pop r8
	mov rdi, r15
	mov rsi, rbx
	mov rcx, r13
	call invoke_flash_method
	jmp .L1d454b
.L1d4509:
	vmovq xmm0, qword ptr [rbp - 64]
	lea rdx, [rip + data_248a8d]
	vmovq r8, xmm0
	push 5
	pop r13
	mov rdi, r15
	mov rsi, rbx
	mov ecx, r13d
	call set_flash_property
	vmovq xmm0, qword ptr [rbp - 72]
	lea rdx, [rip + data_2476bd]
	mov rdi, r15
	mov rsi, rbx
	mov ecx, r13d
	vmovq r8, xmm0
	call set_flash_property
.L1d454b:
	lea rdx, [rip + data_25812e]
	push 2
	pop rcx
	push 1
	pop r8
	mov rdi, r15
	mov rsi, rbx
	call set_flash_property
	mov ebx, dword ptr [rip + menu_frame_counter]
	push 15
	pop rdi
	call scale_by_frame_rate
	mov r13, qword ptr [rbp - 48]
	add eax, ebx
	mov rdi, r15
	mov dword ptr [r14 + 7636], eax
.L1d4582:
	cmp r12d, 33
	ja .L1d4640
	mov eax, dword ptr [rip + menu_frame_counter]
	cmp eax, dword ptr [r14 + 7636]
	js .L1d4810
	mov ebx, dword ptr [rip + menu_frame_counter]
	mov r15, rdi
	push 15
	pop rdi
	call scale_by_frame_rate
	add eax, ebx
	lea rdx, [rip + aCurrentframe]
	mov rdi, r15
	mov dword ptr [r14 + 7636], eax
	imul rax, r12, 48
	lea r14, [r14 + rax + 64]
	mov rsi, r14
	call get_flash_number_member
	lea rdx, [rip + aTotalframes]
	mov rdi, r15
	mov rsi, r14
	vmovsd qword ptr [rbp - 48], xmm0
	call get_flash_number_member
	vucomisd xmm0, qword ptr [rip + long_243370]
	jbe .L1d4810
	vmovsd xmm1, qword ptr [rbp - 48]
	vucomisd xmm1, xmm0
	jb .L1d4810
	vmovsd xmm0, qword ptr [rip + long_243370]
	mov rbx, r15
	lea r15, [rbp - 336]
	mov rdi, r15
	call set_flash_number
	lea rdx, [rip + aGotoandplay]
	push 1
	pop r8
	mov rdi, rbx
	mov rsi, r14
	mov rcx, r15
	call invoke_flash_method
	jmp .L1d4810
.L1d4640:
	cmp byte ptr [r14 + r12 + 7588], 0
	jne .L1d4709
	mov eax, dword ptr [rip + menu_frame_counter]
	cmp eax, dword ptr [r14 + 7636]
	js .L1d4709
	mov qword ptr [rbp - 48], r13
	mov r13, rdi
	mov ebx, dword ptr [rip + menu_frame_counter]
	push 15
	pop rdi
	call scale_by_frame_rate
	add eax, ebx
	imul rbx, r12, 48
	lea rdx, [rip + data_25497f]
	mov rdi, r13
	mov r15, r13
	mov dword ptr [r14 + 7636], eax
	lea rsi, [r14 + rbx + 3520]
	mov qword ptr [rbp - 56], rsi
	call get_flash_number_member
	vxorps xmm1, xmm1, xmm1
	vucomisd xmm0, xmm1
	jbe .L1d46bb
	mov r13, qword ptr [rbp - 48]
	mov byte ptr [r14 + r12 + 7588], 1
	jmp .L1d4706
.L1d46bb:
	cmp r12d, 35
	movabs rax, 8486224716504694811
	movabs rdi, 6413636497244849068
	cmove rdi, rax
	call is_game_object_alive
	mov r13, qword ptr [rbp - 48]
	mov rdi, r15
	test eax, eax
	je .L1d4709
	lea rcx, [r14 + rbx + 5248]
	lea rdx, [rip + data_25a855]
	push 1
	pop r8
	mov rsi, qword ptr [rbp - 56]
	mov rdi, r15
	call invoke_flash_method
.L1d4706:
	mov rdi, r15
.L1d4709:
	vmovss xmm0, dword ptr [r13 + 32]
	mov eax, dword ptr [rip + menu_frame_counter]
	xor edx, edx
	vmulss xmm0, xmm0, dword ptr [rip + int_24014c]
	vcvtss2sd xmm0, xmm0, xmm0
	vaddsd xmm0, xmm0, qword ptr [rip + long_2436a0]
	vcvttsd2si rcx, xmm0
	div ecx
	cmp r12d, 34
	jne .L1d476c
	imul rax, r12, 48
	lea rsi, [r14 + rax + 64]
	mov eax, edx
	lea rdx, [rip + data_252025]
	vcvtsi2sd xmm0, xmm15, rax
	vmulsd xmm0, xmm0, qword ptr [rip + menu_effects_long_2432a8]
	mov eax, ecx
	vcvtsi2sd xmm1, xmm15, rax
	vdivsd xmm0, xmm0, xmm1
	vmovq r8, xmm0
	jmp .L1d4808
.L1d476c:
	mov eax, edx
	vmovsd xmm1, qword ptr [rip + long_244308]
	vcvtsi2sd xmm0, xmm15, rax
	vdivsd xmm0, xmm0, qword ptr [rip + long_2426b0]
	vucomisd xmm1, xmm0
	jbe .L1d47a3
	vmulsd xmm0, xmm0, qword ptr [rip + long_2435c8]
	vdivsd xmm0, xmm0, qword ptr [rip + long_244308]
	vaddsd xmm0, xmm0, qword ptr [rip + long_243370]
	jmp .L1d47f3
.L1d47a3:
	vmovsd xmm1, qword ptr [rip + long_242d78]
	vucomisd xmm1, xmm0
	jbe .L1d47bb
	vmovsd xmm0, qword ptr [rip + long_2436a0]
	jmp .L1d47f3
.L1d47bb:
	vmovsd xmm1, qword ptr [rip + long_242770]
	vucomisd xmm1, xmm0
	jbe .L1d47eb
	vaddsd xmm0, xmm0, qword ptr [rip + long_243ce0]
	vmovsd xmm1, qword ptr [rip + long_2436a0]
	vmulsd xmm0, xmm0, xmm1
	vdivsd xmm0, xmm0, qword ptr [rip + long_244308]
	vaddsd xmm0, xmm0, xmm1
	jmp .L1d47f3
.L1d47eb:
	vmovsd xmm0, qword ptr [rip + long_243370]
.L1d47f3:
	imul rax, r12, 48
	vmovq r8, xmm0
	lea rdx, [rip + aAlpha]
	lea rsi, [r14 + rax + 64]
.L1d4808:
	push 5
	pop rcx
	call set_flash_property
.L1d4810:
	add rsp, 296
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size animate_menu_intro, . - animate_menu_intro
.endif

// Advances the smooth scrolling offset of the highlight with easing.
.ifndef FROM_C_animate_scroll_offset
	.section .text.animate_scroll_offset,"ax",@progbits
	.globl animate_scroll_offset
	.type animate_scroll_offset,@function
animate_scroll_offset:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 40
	vmovapd xmmword ptr [rbp - 32], xmm0
	call get_active_theme_id
	cmp eax, 51
	jne .L1e76fb
	mov eax, dword ptr [rip + menu_scroll_repeat_phase]
	vmovapd xmm2, xmmword ptr [rbp - 32]
	vxorpd xmm0, xmm0, xmm0
	jmp .L1e775f
.L1e76fb:
	vmovsd xmm0, qword ptr [rip + data_2cb650]
	vmovapd xmm2, xmmword ptr [rbp - 32]
	vmulsd xmm1, xmm0, qword ptr [rip + long_2429a0]
	vucomisd xmm2, xmm1
	ja .L1e774b
	vmulsd xmm0, xmm0, qword ptr [rip + long_242e80]
	vucomisd xmm0, xmm2
	ja .L1e774b
	mov eax, dword ptr [rip + menu_scroll_repeat_phase]
	test eax, eax
	je .L1e7759
.if GAME_VERSION == 1002
	.byte 0xc5,0xfb,0x12,0x05,0x8a,0xbf,0x05,0x00
.else
	.byte 0xc5,0xfb,0x12,0x05,0x73,0xbf,0x05,0x00
.endif
	mov ecx, eax
	vxorpd xmm0, xmm2, xmm0
	vmaxsd xmm0, xmm0, xmm2
	vcvtsi2sd xmm1, xmm15, rcx
	vdivsd xmm0, xmm0, xmm1
	jmp .L1e775f
.L1e774b:
	and qword ptr [rip + menu_effects_long_30de78], 0
	vxorpd xmm0, xmm0, xmm0
	jmp .L1e77d1
.L1e7759:
	vxorpd xmm0, xmm0, xmm0
	xor eax, eax
.L1e775f:
	vmovsd qword ptr [rip + menu_effects_long_30de78], xmm0
	vxorpd xmm1, xmm1, xmm1
	mov ecx, dword ptr [rip + menu_frame_counter]
	vucomisd xmm0, xmm1
	mov dword ptr [rip + backdrop_last_frame_stamp], ecx
	jne .L1e777f
	jnp .L1e779b
.L1e777f:
	mov ecx, dword ptr [rip + menu_repeat_phase_remaining]
	mov eax, eax
	vcvtsi2sd xmm0, xmm15, rcx
	vmulsd xmm0, xmm2, xmm0
	vcvtsi2sd xmm1, xmm15, rax
	vdivsd xmm0, xmm0, xmm1
	jmp .L1e77d1
.L1e779b:
	vmovsd xmm0, qword ptr [rip + list_scroll_start_offset]
	vmovsd qword ptr [rbp - 32], xmm0
	vsubsd xmm0, xmm2, xmm0
	vmovsd qword ptr [rbp - 40], xmm0
	mov ebx, dword ptr [rip + frame_time_microseconds]
	call get_scroll_smoothness_factor
	vmovapd xmm1, xmm0
	vmovsd xmm0, qword ptr [rbp - 40]
	mov edi, ebx
	call decay_value_over_time
	vaddsd xmm0, xmm0, qword ptr [rbp - 32]
.L1e77d1:
	add rsp, 40
	pop rbx
	pop rbp
	ret
	.size animate_scroll_offset, . - animate_scroll_offset
.endif

// Returns the time passed since the last call, capped at four frames.
.ifndef FROM_C_get_elapsed_frames_time
	.section .text.get_elapsed_frames_time,"ax",@progbits
	.globl get_elapsed_frames_time
	.type get_elapsed_frames_time,@function
get_elapsed_frames_time:
	mov ecx, dword ptr [rip + menu_frame_counter]
	sub ecx, dword ptr [rdi]
	mov eax, dword ptr [rip + menu_frame_counter]
	mov dword ptr [rdi], eax
	cmp ecx, 4
	push 4
	pop rax
	cmovb eax, ecx
	imul eax, dword ptr [rip + frame_time_microseconds]
	ret
	.size get_elapsed_frames_time, . - get_elapsed_frames_time
.endif

// Shrinks an offset by a factor per time step until below 0.5.
.ifndef FROM_C_decay_value_over_time
	.section .text.decay_value_over_time,"ax",@progbits
	.globl decay_value_over_time
	.type decay_value_over_time,@function
decay_value_over_time:
	mov eax, 16667
.L1f707a:
	cmp eax, 501
	jb .L1f7097
	mov ecx, edi
.L1f7083:
	sub ecx, eax
	jb .L1f708f
	vmulsd xmm0, xmm1, xmm0
	mov edi, ecx
	jmp .L1f7083
.L1f708f:
	shr eax
	vsqrtsd xmm1, xmm1, xmm1
	jmp .L1f707a
.L1f7097:
.if GAME_VERSION == 1002
	.byte 0xc5,0xfb,0x12,0x0d,0xe9,0xc2,0x04,0x00
.else
	.byte 0xc5,0xfb,0x12,0x0d,0xd2,0xc2,0x04,0x00
.endif
	vandpd xmm1, xmm0, xmm1
	vcmpltsd xmm1, xmm1, qword ptr [rip + long_2436a0]
	vandnpd xmm0, xmm1, xmm0
	ret
	.size decay_value_over_time, . - decay_value_over_time
.endif

// Returns the per step factor used to ease scrolling.
.ifndef FROM_C_get_scroll_smoothness_factor
	.section .text.get_scroll_smoothness_factor,"ax",@progbits
	.globl get_scroll_smoothness_factor
	.type get_scroll_smoothness_factor,@function
get_scroll_smoothness_factor:
	push rbp
	mov rbp, rsp
	call get_active_theme_id
	cmp eax, 51
	jne .L1f70c9
	vmovsd xmm0, qword ptr [rip + long_2436c8]
	jmp .L1f710a
.L1f70c9:
	call is_smooth_highlight_enabled
	test eax, eax
	je .L1f7102
	vmovsd xmm0, qword ptr [rip + long_2426b8]
	mov eax, dword ptr [rip + menu_scroll_smoothness]
	cmp eax, 10
	jl .L1f70f8
	mov eax, dword ptr [rip + menu_scroll_smoothness]
	cmp eax, 95
	jg .L1f70f8
	vcvtsi2sd xmm0, xmm15, dword ptr [rip + menu_scroll_smoothness]
.L1f70f8:
	vdivsd xmm0, xmm0, qword ptr [rip + long_2436a8]
	jmp .L1f710a
.L1f7102:
	vmovsd xmm0, qword ptr [rip + long_2430e0]
.L1f710a:
	pop rbp
	ret
	.size get_scroll_smoothness_factor, . - get_scroll_smoothness_factor
.endif

// Returns a position shifted by a periodic wave.
.ifndef FROM_C_compute_wave_offset
	.section .text.compute_wave_offset,"ax",@progbits
	.globl compute_wave_offset
	.type compute_wave_offset,@function
compute_wave_offset:
	push rbp
	mov rbp, rsp
	sub rsp, 32
	vsubsd xmm0, xmm0, xmm1
	vmovsd qword ptr [rbp - 24], xmm4
	vmovsd qword ptr [rbp - 16], xmm3
	vdivsd xmm0, xmm0, xmm2
	vmulsd xmm0, xmm0, qword ptr [rip + long_2429a0]
	vcvttpd2dq xmm1, xmm0
	vcvtdq2pd xmm1, xmm1
	vsubsd xmm0, xmm0, xmm1
	vmulsd xmm0, xmm0, qword ptr [rip + long_243a68]
	call compute_sine
	vmovsd qword ptr [rbp - 8], xmm0
	vmovsd xmm0, qword ptr [rip + long_244730]
	call scale_to_screen_pixels
	vmulsd xmm0, xmm0, qword ptr [rbp - 8]
	vmovsd xmm1, qword ptr [rbp - 16]
	vfmadd132sd xmm0, xmm1, qword ptr [rbp - 24]
	add rsp, 32
	pop rbp
	ret
	.size compute_wave_offset, . - compute_wave_offset
.endif

// Unsure: draws animated soft ellipses moving over a given area.
.ifndef FROM_C_draw_rain_effect
	.section .text.draw_rain_effect,"ax",@progbits
	.globl draw_rain_effect
	.type draw_rain_effect,@function
draw_rain_effect:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 168
	lea r12, [rbp - 200]
	vmovsd qword ptr [rbp - 56], xmm1
	mov qword ptr [rbp - 72], rdi
	vmovsd qword ptr [rbp - 48], xmm2
	vmovapd xmm1, xmm2
	vmovapd xmm2, xmm3
	mov ebx, edx
	mov qword ptr [rbp - 80], rsi
	vmovsd qword ptr [rbp - 96], xmm0
	vmovsd qword ptr [rbp - 64], xmm3
	mov rdi, r12
	call init_effect_area
	vmovsd xmm3, qword ptr [rip + long_243370]
	vmovsd xmm4, qword ptr [rip + menu_effects_long_243f88]
	vmovsd xmm5, qword ptr [rip + long_243278]
	mov esi, 1920
	mov eax, ebx
	xor edx, edx
	mov dword ptr [rbp - 116], ebx
	xor ecx, ecx
	vxorpd xmm1, xmm1, xmm1
	div esi
	mov dword ptr [rbp - 120], edx
	push 36
	pop r15
.L1f7ae7:
	cmp ecx, 2
	je .L1f7c4c
	vmovsd xmm0, qword ptr [rip + menu_effects_long_243458]
	lea eax, [rcx + 1]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0xf1,0xa9,0x05,0x5c,0xb5,0x04,0x00
.else
	.byte 0xc4,0xe2,0xf1,0xa9,0x05,0x45,0xb5,0x04,0x00
.endif
	mov dword ptr [rbp - 124], eax
	imul eax, dword ptr [rbp - 120]
	vaddsd xmm1, xmm1, xmm3
	vmovsd qword ptr [rbp - 136], xmm1
	vcvtsi2sd xmm1, xmm15, eax
	vmulsd xmm1, xmm1, qword ptr [rip + menu_effects_long_242c28]
	vcvttsd2si eax, xmm1
	push 72
	pop rdx
	vcvttpd2dq xmm2, xmm1
	mov r13d, edx
	lea ebx, [rcx + 4*rcx]
	xor r14d, r14d
	sub r13d, eax
	vcvtdq2pd xmm2, xmm2
	vsubsd xmm1, xmm1, xmm2
	vmulsd xmm2, xmm0, qword ptr [rbp - 48]
	vmulsd xmm0, xmm0, qword ptr [rbp - 64]
	vmulsd xmm0, xmm0, qword ptr [rip + menu_effects_long_244390]
	vmovsd qword ptr [rbp - 160], xmm1
	vmovsd qword ptr [rbp - 152], xmm2
	vxorpd xmm2, xmm2, xmm2
	vmovsd qword ptr [rbp - 144], xmm0
.L1f7b70:
	cmp r14d, 10
	je .L1f7c3a
	vaddsd xmm0, xmm1, xmm2
	vmulsd xmm0, xmm0, xmm4
	vucomisd xmm5, xmm0
	ja .L1f7c2e
	vucomisd xmm0, qword ptr [rip + menu_effects_long_2446b8]
	ja .L1f7c2e
	vmovsd qword ptr [rbp - 104], xmm0
	vmovsd qword ptr [rbp - 88], xmm2
	call compute_sine
	vmovsd qword ptr [rbp - 112], xmm0
	vmovsd xmm0, qword ptr [rip + long_243cd0]
	vsubsd xmm0, xmm0, qword ptr [rbp - 104]
	call compute_sine
	lea eax, [r13 + r14]
	vmovapd xmm3, xmm0
	cdq
	idiv r15d
	vmovsd xmm4, qword ptr [rbp - 112]
	vmovsd xmm1, qword ptr [rbp - 152]
	vmovsd xmm2, qword ptr [rbp - 144]
	mov rdi, qword ptr [rbp - 72]
	mov rsi, qword ptr [rbp - 80]
	lea ecx, [rdx + rbx]
	mov rdx, r12
	vfmadd213sd xmm0, xmm1, qword ptr [rbp - 96]
	vmovapd xmm1, xmm4
	vfmadd213sd xmm1, xmm2, qword ptr [rbp - 56]
	vmovapd xmm2, xmm4
	call draw_effect_glyph
	vmovsd xmm2, qword ptr [rbp - 88]
	vmovsd xmm1, qword ptr [rbp - 160]
	vmovsd xmm5, qword ptr [rip + long_243278]
	vmovsd xmm4, qword ptr [rip + menu_effects_long_243f88]
	vmovsd xmm3, qword ptr [rip + long_243370]
.L1f7c2e:
	vaddsd xmm2, xmm2, xmm3
	inc r14d
	jmp .L1f7b70
.L1f7c3a:
	vmovsd xmm1, qword ptr [rbp - 136]
	mov eax, dword ptr [rbp - 124]
	mov ecx, eax
	jmp .L1f7ae7
.L1f7c4c:
	mov rdi, qword ptr [rbp - 72]
	mov rsi, qword ptr [rbp - 80]
	vxorpd xmm0, xmm0, xmm0
	vxorpd xmm1, xmm1, xmm1
	xor edx, edx
	call set_line_style
	mov eax, dword ptr [rbp - 116]
	mov ecx, 2682
	xor edx, edx
	div ecx
	push 1
	pop rsi
	lea rax, [rip + menu_effects_data_2c43a0]
.L1f7c79:
	mov rcx, rsi
	cmp rsi, 7
	je .L1f7c8c
	lea rsi, [rcx + 1]
	cmp word ptr [rax + 2*rcx], dx
	jbe .L1f7c79
.L1f7c8c:
	vmovsd xmm3, qword ptr [rbp - 48]
	movzx eax, word ptr [rax + 2*rcx - 2]
	sub edx, eax
	cmp edx, 62
	ja .L1f7e68
	movzx eax, dl
	mov cl, 9
	lea rdx, [rip + menu_effects_data_241da0]
	div cl
	movzx ecx, ah
	movzx eax, al
	movzx esi, word ptr [rdx + 2*rax]
	movzx eax, word ptr [rdx + 2*rax + 2]
	sub eax, esi
	vcvtsi2sd xmm0, xmm15, esi
	imul eax, ecx
	vcvtsi2sd xmm1, xmm15, rax
	vdivsd xmm1, xmm1, qword ptr [rip + long_242ba0]
	vaddsd xmm0, xmm1, xmm0
	vdivsd xmm0, xmm0, qword ptr [rip + menu_effects_long_242c30]
	vxorpd xmm1, xmm1, xmm1
	vucomisd xmm0, xmm1
	jbe .L1f7e68
	vucomisd xmm0, qword ptr [rip + long_2441a8]
	vmulsd xmm4, xmm3, xmm0
	vmovsd qword ptr [rbp - 88], xmm4
	jbe .L1f7dbd
	vmulsd xmm1, xmm3, qword ptr [rip + long_243920]
	vucomisd xmm1, xmm4
	jbe .L1f7dbd
	vaddsd xmm0, xmm0, qword ptr [rip + menu_effects_long_243430]
	vaddsd xmm1, xmm4, qword ptr [rbp - 96]
	vmovsd xmm2, qword ptr [rip + long_244698]
	vmovsd xmm4, qword ptr [rbp - 64]
	vmulsd xmm3, xmm3, qword ptr [rip + menu_effects_long_242948]
	mov r14, qword ptr [rbp - 72]
	mov rbx, qword ptr [rbp - 80]
	mov edx, 14090239
	vfmadd213sd xmm2, xmm4, qword ptr [rbp - 56]
	vmulsd xmm4, xmm4, qword ptr [rip + long_243638]
	vmulsd xmm0, xmm0, qword ptr [rip + long_242af8]
	mov rdi, r14
	mov rsi, rbx
	vmovsd qword ptr [rbp - 104], xmm1
	vmovsd qword ptr [rbp - 112], xmm0
	call draw_filled_ellipse
	vmovsd xmm1, qword ptr [rbp - 64]
	vmovsd xmm2, qword ptr [rip + long_242f38]
	vmovsd xmm0, qword ptr [rbp - 48]
	mov rdi, r14
	mov rsi, rbx
	mov edx, 14090239
	vfmadd213sd xmm2, xmm1, qword ptr [rbp - 56]
	vmulsd xmm3, xmm0, qword ptr [rip + menu_effects_long_243458]
	vmulsd xmm4, xmm1, qword ptr [rip + long_242b98]
	vmovsd xmm0, qword ptr [rbp - 112]
	vmovsd xmm1, qword ptr [rbp - 104]
	call draw_filled_ellipse
	vmovsd xmm4, qword ptr [rbp - 88]
	vmovsd xmm3, qword ptr [rbp - 48]
.L1f7dbd:
	vmovsd xmm0, qword ptr [rbp - 64]
	vmovsd xmm1, qword ptr [rbp - 56]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0xf9,0xb9,0x0d,0x98,0xb2,0x04,0x00
.else
	.byte 0xc4,0xe2,0xf9,0xb9,0x0d,0x81,0xb2,0x04,0x00
.endif
	vmovsd qword ptr [rbp - 56], xmm1
	push 5
	pop rax
	mov ebx, eax
.L1f7dda:
	sub ebx, 1
	jb .L1f7e68
	vcvtsi2sd xmm2, xmm15, eax
	mov rdi, qword ptr [rbp - 72]
	mov rsi, qword ptr [rbp - 80]
	mov edx, 13041663
	vmulsd xmm0, xmm3, xmm2
	vmulsd xmm0, xmm0, qword ptr [rip + long_2427e0]
	vsubsd xmm1, xmm4, xmm0
	vcmpltsd xmm3, xmm4, xmm0
	vaddsd xmm0, xmm4, xmm0
	vandnpd xmm3, xmm3, xmm1
	vmovsd xmm1, qword ptr [rbp - 48]
	vminsd xmm4, xmm1, xmm0
	vmovsd xmm0, qword ptr [rip + menu_effects_long_242950]
	vaddsd xmm1, xmm3, xmm4
	vmulsd xmm1, xmm1, qword ptr [rip + long_2436a0]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0xe9,0xa9,0x05,0xd1,0xc4,0x04,0x00
.else
	.byte 0xc4,0xe2,0xe9,0xa9,0x05,0xba,0xc4,0x04,0x00
.endif
	vmulsd xmm2, xmm2, qword ptr [rbp - 64]
	vsubsd xmm3, xmm4, xmm3
	vmulsd xmm4, xmm2, qword ptr [rip + long_2426e0]
	vaddsd xmm1, xmm1, qword ptr [rbp - 96]
	vmovsd xmm2, qword ptr [rbp - 56]
	call draw_filled_ellipse
	vmovsd xmm4, qword ptr [rbp - 88]
	vmovsd xmm3, qword ptr [rbp - 48]
	mov eax, ebx
	jmp .L1f7dda
.L1f7e68:
	add rsp, 168
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size draw_rain_effect, . - draw_rain_effect
.endif

// Fills an effect's area, size and theme colours.
.ifndef FROM_C_init_effect_area
	.section .text.init_effect_area,"ax",@progbits
	.globl init_effect_area
	.type init_effect_area,@function
init_effect_area:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	movabs rax, 32650422996172643
	vmovsd qword ptr [rdi], xmm0
	vmovsd qword ptr [rdi + 8], xmm1
	vmovsd qword ptr [rdi + 16], xmm2
	mov rbx, rdi
	mov qword ptr [rdi + 24], rax
	and dword ptr [rdi + 32], 0
	call get_selected_theme_id
	xor ecx, ecx
	cmp eax, 34
	sete cl
	mov dword ptr [rbx + 36], ecx
	jne .L1f7ecb
	push 12
	pop rdi
	call get_shifted_accent_color
	mov dword ptr [rbx + 24], eax
	push 13
	pop rdi
	call get_shifted_accent_color
	mov dword ptr [rbx + 28], eax
.L1f7ecb:
	mov rax, rbx
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size init_effect_area, . - init_effect_area
.endif

// Draws one of 16 small line figures in the effect colour.
.ifndef FROM_C_draw_effect_glyph
	.section .text.draw_effect_glyph,"ax",@progbits
	.globl draw_effect_glyph
	.type draw_effect_glyph,@function
draw_effect_glyph:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 152
	mov r13d, dword ptr [rdx + 24]
	mov r14d, dword ptr [rdx + 36]
	mov r12d, ecx
	mov rbx, rdx
	vmovsd qword ptr [rbp - 96], xmm3
	vmovsd qword ptr [rbp - 88], xmm2
	vmovsd qword ptr [rbp - 80], xmm1
	mov qword ptr [rbp - 56], rsi
	mov qword ptr [rbp - 48], rdi
	vmovsd qword ptr [rbp - 72], xmm0
	test r14d, r14d
	je .L1f7f2f
	vsubsd xmm0, xmm0, qword ptr [rbx]
	mov esi, dword ptr [rbx + 28]
	mov edi, r13d
	vdivsd xmm0, xmm0, qword ptr [rbx + 8]
	call blend_colors
	mov r13d, eax
.L1f7f2f:
	cmp r13d, dword ptr [rbx + 32]
	je .L1f7f6a
	vmovsd xmm0, qword ptr [rbx + 8]
	xor eax, eax
	test r14d, r14d
	lea rcx, [rip + menu_effects_data_240cc0]
	mov rdi, qword ptr [rbp - 48]
	mov rsi, qword ptr [rbp - 56]
	mov edx, r13d
	vdivsd xmm0, xmm0, qword ptr [rip + menu_effects_long_242a68]
	sete al
	vmovsd xmm1, qword ptr [rcx + 8*rax]
	call set_line_style
	mov dword ptr [rbx + 32], r13d
.L1f7f6a:
	and r12d, 15
	xor r13d, r13d
	lea rax, [r12 + 8*r12]
	lea r12, [rip + menu_effects_data_2c4310]
	add r12, rax
.L1f7f7f:
	mov r14b, byte ptr [r12 + r13]
	cmp r14b, -1
	je .L1f806c
	mov eax, r14d
	mov cl, 3
	and al, 15
	movzx eax, al
	div cl
	vmovsd xmm5, qword ptr [rbx + 16]
	vmovsd xmm6, qword ptr [rbp - 96]
	vmovsd xmm8, qword ptr [rbx + 8]
	vmovsd xmm7, qword ptr [rbp - 88]
	movzx ecx, ah
	vdivsd xmm1, xmm5, qword ptr [rip + long_2428b0]
	dec ecx
	vcvtsi2sd xmm2, xmm15, ecx
	movzx eax, al
	add eax, -2
	vcvtsi2sd xmm3, xmm15, eax
	vdivsd xmm0, xmm8, qword ptr [rip + menu_effects_long_243070]
	vmulsd xmm4, xmm6, xmm3
	vfmadd231sd xmm4, xmm2, xmm7
	vmulsd xmm2, xmm6, xmm2
	vfmsub231sd xmm2, xmm7, xmm3
	vfmadd213sd xmm1, xmm2, qword ptr [rbp - 80]
	vfmadd213sd xmm0, xmm4, qword ptr [rbp - 72]
	test r14b, 32
	jne .L1f804f
	lea r15, [rbp - 192]
	vmovsd qword ptr [rbp - 64], xmm1
	mov rdi, r15
	call set_flash_number
	vmovsd xmm0, qword ptr [rbp - 64]
	lea rdi, [rbp - 144]
	call set_flash_number
	lea rcx, [rip + aMoveto]
	mov rdi, qword ptr [rbp - 48]
	mov rsi, qword ptr [rbp - 56]
	test r14b, 16
	lea rax, [rip + aLineto]
	mov rdx, rcx
	cmove rdx, rax
	test r13, r13
	cmove rdx, rcx
	mov rcx, r15
	push 2
	pop r8
	call invoke_flash_method
	jmp .L1f8064
.L1f804f:
	vdivsd xmm2, xmm8, qword ptr [rip + menu_effects_long_2431b8]
	mov rdi, qword ptr [rbp - 48]
	mov rsi, qword ptr [rbp - 56]
	call add_circle_to_shape
.L1f8064:
	inc r13
	jmp .L1f7f7f
.L1f806c:
	add rsp, 152
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size draw_effect_glyph, . - draw_effect_glyph
.endif

// Fades in two glow pictures around a position.
.ifndef FROM_C_draw_fading_glow_pair
	.section .text.draw_fading_glow_pair,"ax",@progbits
	.globl draw_fading_glow_pair
	.type draw_fading_glow_pair,@function
draw_fading_glow_pair:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	mov dword ptr [rbp - 44], edx
	movsxd rdx, edx
	lea rcx, [rip + grid_item_records]
	vmovsd xmm2, qword ptr [rip + long_243380]
	vmovsd xmm4, qword ptr [rip + long_243370]
	mov rbx, rsi
	mov r15, rdi
	imul rax, rdx, 40
	vcvtsi2sd xmm0, xmm15, dword ptr [rax + rcx + 16]
	lea r14, [rcx + rax]
	vdivsd xmm0, xmm0, qword ptr [rip + long_243560]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0xf9,0xa9,0x15,0x16,0xb8,0x04,0x00
.else
	.byte 0xc4,0xe2,0xf9,0xa9,0x15,0xff,0xb7,0x04,0x00
.endif
	vmulsd xmm1, xmm0, xmm0
	vmovsd xmm0, qword ptr [rip + data_2cb668]
	vmulsd xmm0, xmm0, qword ptr [rip + long_2433e0]
	vmulsd xmm3, xmm1, xmm2
	vmulsd xmm2, xmm3, qword ptr [rip + menu_effects_long_243768]
	vsubsd xmm1, xmm4, xmm3
	vmovsd qword ptr [rbp - 56], xmm3
	vfmadd213sd xmm2, xmm1, xmm4
	vmulsd xmm1, xmm0, xmm2
	vaddsd xmm0, xmm0, xmm1
	vmulsd xmm0, xmm0, qword ptr [rip + long_2435c8]
	vmovsd qword ptr [rbp - 80], xmm1
	vaddsd xmm0, xmm0, qword ptr [rip + menu_right_edge]
	vmovsd qword ptr [rbp - 72], xmm0
	vmulsd xmm0, xmm3, qword ptr [rax + rcx + 32]
	call set_layer_alpha
	add rbx, 1216
	mov qword ptr [rbp - 64], rbx
	xor ebx, ebx
.L1f8242:
	cmp ebx, 2
	je .L1f8300
	vmovsd xmm0, qword ptr [rbp - 56]
	vmovsd xmm1, qword ptr [rip + long_243370]
	xor eax, eax
	vucomisd xmm1, xmm0
	vxorpd xmm1, xmm1, xmm1
	seta al
	xor ecx, ecx
	vucomisd xmm0, xmm1
	seta cl
	test ebx, ebx
	push 19
	pop r12
	vmovsd xmm0, qword ptr [rip + data_2cb668]
	vmovsd xmm1, qword ptr [r14 + 24]
	vmovsd xmm2, qword ptr [rbp - 80]
	cmove ecx, eax
	cmove r12d, ebx
	add r12d, dword ptr [rbp - 44]
	mov rdi, r15
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0xf9,0xb9,0x0d,0x5a,0xbb,0x04,0x00
.else
	.byte 0xc4,0xe2,0xf9,0xb9,0x0d,0x43,0xbb,0x04,0x00
.endif
	vmulsd xmm3, xmm0, qword ptr [rip + long_2430e0]
	vmovsd xmm0, qword ptr [rbp - 72]
	movzx r13d, cl
	mov edx, r13d
	mov esi, r12d
	call place_glow_sprite
	cmp r13b, 1
	jne .L1f82f9
	vmovsd xmm0, qword ptr [rip + long_243370]
	test ebx, ebx
	je .L1f82d1
	vmovsd xmm0, qword ptr [rbp - 56]
.L1f82d1:
	vmulsd xmm0, xmm0, qword ptr [r14 + 32]
	movsxd rax, r12d
	mov rdi, r15
	lea rdx, [rip + aAlpha]
	imul rsi, rax, 48
	add rsi, qword ptr [rbp - 64]
	vmovq r8, xmm0
	push 5
	pop rcx
	call set_flash_property
.L1f82f9:
	inc ebx
	jmp .L1f8242
.L1f8300:
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size draw_fading_glow_pair, . - draw_fading_glow_pair
.endif

// Positions, scales and shows or hides one glow sprite.
.ifndef FROM_C_place_glow_sprite
	.section .text.place_glow_sprite,"ax",@progbits
	.globl place_glow_sprite
	.type place_glow_sprite,@function
place_glow_sprite:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 56
	vmovsd qword ptr [rbp - 88], xmm3
	vmovsd qword ptr [rbp - 80], xmm2
	vmovq qword ptr [rbp - 72], xmm1
	vmovsd qword ptr [rbp - 64], xmm0
	movabs rax, 627065227264
	mov r14, rdi
	mov edi, esi
	mov ebx, edx
	mov r15d, esi
	mov r13, qword ptr [rax]
	call get_picture_slot_type
	movsxd r12, r15d
	imul rcx, r12, 48
	cmp dword ptr [r13 + rcx + 1240], 0
	je .L1f8522
	lea r15, [r13 + rcx + 1216]
	test ebx, ebx
	je .L1f84f5
	movzx ecx, al
	lea rdx, [rip + menu_effects_text_2c43c4]
	movzx edx, word ptr [rdx + 2*rcx]
	vcvtsi2sd xmm0, xmm15, edx
	vmovsd qword ptr [rbp - 56], xmm0
	cmp cl, 4
	jne .L1f8444
	vmovsd xmm0, qword ptr [rip + long_2429a0]
	jmp .L1f846a
.L1f8444:
	jbe .L1f8450
	vmovsd xmm0, qword ptr [rip + long_2442c0]
	jmp .L1f846a
.L1f8450:
	cmp al, 3
	jne .L1f845e
	vmovsd xmm0, qword ptr [rip + long_242c98]
	jmp .L1f846a
.L1f845e:
	cmp al, 2
	jae .L1f846a
	vmovsd xmm0, qword ptr [rip + long_243580]
.L1f846a:
	vmovq xmm1, qword ptr [rbp - 64]
	vmovsd qword ptr [rbp - 48], xmm0
	lea rdx, [rip + data_248a8d]
	vmovq r8, xmm1
	push 5
	pop rcx
	mov rdi, r14
	mov rsi, r15
	call set_flash_property
	vmovq xmm0, qword ptr [rbp - 72]
	lea rdx, [rip + data_2476bd]
	mov rdi, r14
	mov rsi, r15
	vmovq r8, xmm0
	push 5
	pop rcx
	call set_flash_property
	vmovsd xmm0, qword ptr [rbp - 80]
	lea rdx, [rip + aScalex]
	mov rdi, r14
	mov rsi, r15
	vdivsd xmm0, xmm0, qword ptr [rbp - 56]
	vmovq r8, xmm0
	push 5
	pop rcx
	call set_flash_property
	vmovsd xmm0, qword ptr [rbp - 88]
	lea rdx, [rip + aScaley]
	mov rdi, r14
	mov rsi, r15
	vdivsd xmm0, xmm0, qword ptr [rbp - 48]
	vmovq r8, xmm0
	push 5
	pop rcx
	call set_flash_property
.L1f84f5:
	movzx eax, byte ptr [r13 + r12 + 4842]
	cmp ebx, eax
	je .L1f8522
	mov r8d, ebx
	lea rdx, [rip + data_25812e]
	push 2
	pop rcx
	mov rdi, r14
	mov rsi, r15
	call set_flash_property
	mov byte ptr [r13 + r12 + 4842], bl
.L1f8522:
	add rsp, 56
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size place_glow_sprite, . - place_glow_sprite
.endif

// Returns the effects memory block, initialising its sections by their markers.
.ifndef FROM_C_get_effects_shared_block
	.section .text.get_effects_shared_block,"ax",@progbits
	.globl get_effects_shared_block
	.type get_effects_shared_block,@function
get_effects_shared_block:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	movabs r14, 627065227264
	cmp qword ptr [r14], 0
	je .L1f8d43
	mov ebx, 57344
	add rbx, qword ptr [r14]
	je .L1f8d43
	movabs r15, 6360868638393124423
	cmp qword ptr [rbx], r15
	jne .L1f8c4c
	mov rax, qword ptr [rbx + 8]
	cmp rax, qword ptr [r14 + 2056]
	je .L1f8c69
.L1f8c4c:
	mov edx, 1016
	mov rdi, rbx
	xor esi, esi
	call memset
	mov qword ptr [rbx], r15
	mov rax, qword ptr [r14 + 2056]
	mov qword ptr [rbx + 8], rax
.L1f8c69:
	movabs r14, 3626617399211870022
	cmp qword ptr [rbx + 304], r14
	je .L1f8c94
	lea rdi, [rbx + 312]
	push 96
	pop rdx
	xor esi, esi
	call memset
	mov qword ptr [rbx + 304], r14
.L1f8c94:
	movabs r14, 3694153814321284934
	cmp qword ptr [rbx + 408], r14
	je .L1f8cbf
	lea rdi, [rbx + 416]
	push 96
	pop rdx
	xor esi, esi
	call memset
	mov qword ptr [rbx + 408], r14
.L1f8cbf:
	movabs r14, 3838560334022985287
	cmp qword ptr [rbx + 616], r14
	je .L1f8cea
	lea rdi, [rbx + 624]
	push 96
	pop rdx
	xor esi, esi
	call memset
	mov qword ptr [rbx + 616], r14
.L1f8cea:
	movabs r15, 3768473095187613510
	cmp qword ptr [rbx + 512], r15
	je .L1f8d14
	lea r14, [rbx + 512]
	push 104
	pop rdx
	mov rdi, r14
	xor esi, esi
	call memset
	mov qword ptr [r14], r15
.L1f8d14:
	movabs r14, 3915963783960741702
	cmp qword ptr [rbx + 720], r14
	je .L1f8d45
	lea rdi, [rbx + 720]
	mov edx, 296
	xor esi, esi
	call memset
	mov qword ptr [rbx + 720], r14
	jmp .L1f8d45
.L1f8d43:
	xor ebx, ebx
.L1f8d45:
	mov rax, rbx
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size get_effects_shared_block, . - get_effects_shared_block
.endif

// Returns a row's alpha near the list edges and during the opening animation.
.ifndef FROM_C_get_row_fade_alpha
	.section .text.get_row_fade_alpha,"ax",@progbits
	.globl get_row_fade_alpha
	.type get_row_fade_alpha,@function
get_row_fade_alpha:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 16
	mov r14d, edi
	mov edi, dword ptr [rip + menu_page_number]
	call get_visible_row_height_count
	vcvtsi2sd xmm0, xmm15, r14d
	mov edi, r14d
	mov ebx, eax
	vmovsd qword ptr [rbp - 32], xmm0
	vmovsd xmm0, qword ptr [rip + data_2cb650]
	vmovsd qword ptr [rbp - 24], xmm0
	call get_style_offset
	vmovsd xmm4, qword ptr [rbp - 32]
	vmovsd xmm6, qword ptr [rbp - 24]
	vfmsub231sd xmm0, xmm4, xmm6
	vaddsd xmm1, xmm0, qword ptr [rip + list_scroll_animation_offset]
	vxorpd xmm0, xmm0, xmm0
	vucomisd xmm0, xmm1
	jbe .L1fd5c0
	vaddsd xmm0, xmm6, xmm1
	jmp .L1fd5d1
.L1fd5c0:
	vcvtsi2sd xmm0, xmm15, ebx
	vminsd xmm0, xmm0, qword ptr [rip + menu_visible_height]
	vfmsub213sd xmm0, xmm6, xmm1
.L1fd5d1:
	vmovsd xmm1, qword ptr [rip + long_243370]
	cmp byte ptr [rip + is_row_fade_active], 1
	vmovapd xmm2, xmm1
	jne .L1fd673
	mov eax, dword ptr [rip + backdrop_stable_frame_count]
	vxorpd xmm3, xmm3, xmm3
	cmp eax, 2
	jge .L1fd5ff
	vxorpd xmm4, xmm4, xmm4
	jmp .L1fd609
.L1fd5ff:
	dec eax
	vcvtsi2sd xmm2, xmm15, eax
	vdivsd xmm4, xmm4, xmm2
.L1fd609:
	vmovsd xmm2, qword ptr [rip + long_243370]
	cmp dword ptr [rip + menu_effects_int_30de28], 0
	je .L1fd61e
	vsubsd xmm4, xmm2, xmm4
.L1fd61e:
	vmovsd xmm5, qword ptr [rip + menu_effects_long_243df8]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0xd9,0xa9,0x2d,0x21,0x08,0x11,0x00
.else
	.byte 0xc4,0xe2,0xd9,0xa9,0x2d,0xaa,0x03,0x11,0x00
.endif
	vdivsd xmm4, xmm5, qword ptr [rip + long_243840]
	vucomisd xmm3, xmm4
	jae .L1fd66b
	vucomisd xmm4, xmm2
	jae .L1fd673
	vmulsd xmm2, xmm4, qword ptr [rip + long_243840]
	vmulsd xmm3, xmm4, xmm2
	vmovsd xmm2, qword ptr [rip + long_243380]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0xd9,0xa9,0x15,0x90,0x63,0x04,0x00
.else
	.byte 0xc4,0xe2,0xd9,0xa9,0x15,0x79,0x63,0x04,0x00
.endif
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0xe1,0xa9,0x15,0x3f,0x55,0x04,0x00
.else
	.byte 0xc4,0xe2,0xe1,0xa9,0x15,0x28,0x55,0x04,0x00
.endif
	jmp .L1fd673
.L1fd66b:
	vmovsd xmm2, qword ptr [rip + long_242ba8]
.L1fd673:
	vdivsd xmm0, xmm0, xmm6
.if GAME_VERSION == 1002
	.byte 0xc5,0xfb,0x12,0x25,0xf1,0x5c,0x04,0x00
.else
	.byte 0xc5,0xfb,0x12,0x25,0xda,0x5c,0x04,0x00
.endif
	vxorpd xmm3, xmm3, xmm3
	vmaxsd xmm3, xmm3, xmm0
	vcmpltsd xmm0, xmm1, xmm0
	vblendvpd xmm0, xmm3, xmm4, xmm0
	vmulsd xmm0, xmm0, xmm2
	add rsp, 16
	pop rbx
	pop r14
	pop rbp
	ret
	.size get_row_fade_alpha, . - get_row_fade_alpha
.endif

// Draws a glow around a box in a lightened theme colour.
.ifndef FROM_C_draw_accent_glow
	.section .text.draw_accent_glow,"ax",@progbits
	.globl draw_accent_glow
	.type draw_accent_glow,@function
draw_accent_glow:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 48
	vmovsd qword ptr [rbp - 64], xmm5
	vmovsd qword ptr [rbp - 56], xmm4
	vmovsd qword ptr [rbp - 48], xmm3
	vmovsd qword ptr [rbp - 40], xmm2
	vmovsd qword ptr [rbp - 32], xmm1
	vmovsd qword ptr [rbp - 24], xmm0
	mov rbx, rsi
	mov r14, rdi
	push 6
	pop rdi
	call get_shifted_accent_color
	push 24
	pop rdx
	mov edi, eax
	mov esi, 16777215
	call mix_colors
	vmovsd xmm5, qword ptr [rip + long_243370]
	vmovsd xmm0, qword ptr [rbp - 24]
	vmovsd xmm1, qword ptr [rbp - 32]
	vmovsd xmm2, qword ptr [rbp - 40]
	vmovsd xmm3, qword ptr [rbp - 48]
	vmovsd xmm4, qword ptr [rbp - 56]
	vmovsd xmm6, qword ptr [rbp - 64]
	mov rdi, r14
	mov rsi, rbx
	mov edx, eax
	xor ecx, ecx
	add rsp, 48
	pop rbx
	pop r14
	pop rbp
	jmp draw_glow_outline
	.size draw_accent_glow, . - draw_accent_glow
.endif

// Draws a soft glow from several rounded outlines.
.ifndef FROM_C_draw_glow_outline
	.section .text.draw_glow_outline,"ax",@progbits
	.globl draw_glow_outline
	.type draw_glow_outline,@function
draw_glow_outline:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 88
	vmovsd qword ptr [rbp - 56], xmm5
	vmovsd qword ptr [rbp - 112], xmm6
	vmulsd xmm6, xmm6, qword ptr [rip + menu_effects_long_243f90]
	vucomisd xmm6, xmm3
	vmovsd qword ptr [rbp - 48], xmm6
	jae .L1fe74b
	vxorpd xmm5, xmm5, xmm5
	vucomisd xmm5, qword ptr [rbp - 56]
	jae .L1fe74b
	vmovsd xmm5, qword ptr [rbp - 48]
	vucomisd xmm5, xmm2
	jae .L1fe74b
	vmovsd xmm5, qword ptr [rip + long_2436a0]
	vmovsd xmm8, qword ptr [rbp - 48]
	xor eax, eax
	test ecx, ecx
	lea rcx, [rip + menu_effects_data_241e60]
	mov r15d, edx
	mov rbx, rsi
	mov r14, rdi
	sete al
	shl eax, 3
	vmulsd xmm7, xmm3, xmm5
	vmulsd xmm6, xmm8, xmm5
	vmulsd xmm5, xmm2, xmm5
	vsubsd xmm2, xmm2, xmm8
	vminsd xmm4, xmm7, xmm4
	vaddsd xmm0, xmm0, xmm6
	vminsd xmm4, xmm5, xmm4
	vsubsd xmm5, xmm4, xmm6
	vcmpltsd xmm4, xmm6, xmm4
	vaddsd xmm5, xmm5, xmm5
	vandpd xmm4, xmm4, xmm5
	vmovapd xmmword ptr [rbp - 128], xmm4
	vmovsd xmm4, qword ptr [rax + rcx]
	lea rcx, [rip + menu_effects_data_241bf0]
	vmovsd qword ptr [rbp - 64], xmm4
	vmovsd xmm4, qword ptr [rax + rcx]
	vmovsd qword ptr [rbp - 104], xmm4
	vaddsd xmm4, xmm1, xmm6
	vsubsd xmm1, xmm3, xmm8
	vmovsd qword ptr [rbp - 96], xmm0
	vmovsd qword ptr [rbp - 88], xmm4
	vmovsd qword ptr [rbp - 80], xmm2
	vmovsd qword ptr [rbp - 72], xmm1
	push 6
	pop rax
	push 1
	pop r12
.L1fe6b6:
	test eax, eax
	js .L1fe728
	vmovsd xmm1, qword ptr [rbp - 104]
	mov r13d, eax
	sub r13d, 1
	jb .L1fe6d2
	vcvtsi2sd xmm0, xmm15, r12d
	vmulsd xmm1, xmm0, qword ptr [rbp - 64]
.L1fe6d2:
	vcvtsi2sd xmm0, xmm15, eax
	vmulsd xmm0, xmm0, qword ptr [rbp - 112]
	vmovsd xmm2, qword ptr [rip + long_2435b8]
	vmulsd xmm1, xmm1, qword ptr [rbp - 56]
	mov rdi, r14
	mov rsi, rbx
	mov edx, r15d
	vfmadd213sd xmm0, xmm2, qword ptr [rbp - 48]
	call set_line_style
	vmovsd xmm0, qword ptr [rbp - 96]
	vmovsd xmm1, qword ptr [rbp - 88]
	vmovsd xmm2, qword ptr [rbp - 80]
	vmovsd xmm3, qword ptr [rbp - 72]
	vmovapd xmm4, xmmword ptr [rbp - 128]
	mov rdi, r14
	mov rsi, rbx
	call add_round_rect_to_shape
	inc r12d
	mov eax, r13d
	jmp .L1fe6b6
.L1fe728:
	vxorpd xmm0, xmm0, xmm0
	vxorpd xmm1, xmm1, xmm1
	mov rdi, r14
	mov rsi, rbx
	xor edx, edx
	add rsp, 88
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp set_line_style
.L1fe74b:
	add rsp, 88
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size draw_glow_outline, . - draw_glow_outline
.endif

// Draws pseudo randomly placed small shapes over an area.
.ifndef FROM_C_draw_header_sparkles
	.section .text.draw_header_sparkles,"ax",@progbits
	.globl draw_header_sparkles
	.type draw_header_sparkles,@function
draw_header_sparkles:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 56
	mov eax, edx
	mov r13d, 625341585
	xor r15d, r15d
	vmovsd qword ptr [rbp - 88], xmm3
	vmovsd qword ptr [rbp - 80], xmm2
	vmovsd qword ptr [rbp - 72], xmm1
	vmovsd qword ptr [rbp - 64], xmm0
	mov qword ptr [rbp - 56], rsi
	mov qword ptr [rbp - 48], rdi
	sar eax, 31
	andn r12d, eax, edx
	push 3
	pop rbx
.L20f0d6:
	mov eax, r15d
	xor edx, edx
	div ebx
	cmp r12d, r15d
	je .L20f1bb
	mov ecx, r15d
	imul r13d, r13d, 1103515245
	lea r14d, [rax + 2*rax]
	and ecx, 1
	or ecx, 2
	vcvtsi2sd xmm0, xmm15, ecx
	add r13d, 12345
	call scale_to_screen_pixels
	mov eax, 2068
	vmovapd xmm4, xmm0
	lea rcx, [rip + menu_effects_data_240eb0]
	bextr eax, r13d, eax
	vcvtsi2sd xmm0, xmm15, eax
	xor eax, eax
	cmp r14d, r15d
	vdivsd xmm2, xmm0, qword ptr [rip + long_244558]
	sete al
	xor edx, edx
	vmovsd xmm0, qword ptr [rcx + 8*rax]
	mov eax, 2568
	xor ecx, ecx
	bextr eax, r13d, eax
	vcvtsi2sd xmm1, xmm15, eax
	vdivsd xmm3, xmm1, qword ptr [rip + menu_effects_long_243818]
	vmovsd xmm1, qword ptr [rbp - 80]
	mov eax, r15d
	vsubsd xmm1, xmm1, xmm4
	vfmadd213sd xmm1, xmm3, qword ptr [rbp - 64]
	div ebx
	vmovsd xmm7, qword ptr [rbp - 88]
	vaddsd xmm5, xmm2, qword ptr [rip + long_244298]
	vcmpltsd xmm6, xmm2, qword ptr [rip + long_244618]
	mov rdi, qword ptr [rbp - 48]
	mov rsi, qword ptr [rbp - 56]
	mov edx, 16777215
	vblendvpd xmm5, xmm5, xmm2, xmm6
	vsubsd xmm2, xmm7, xmm4
	vmovapd xmm6, xmm4
	vcvtsi2sd xmm3, xmm15, eax
	vfmadd213sd xmm3, xmm7, qword ptr [rbp - 72]
	vfmadd213sd xmm2, xmm5, xmm3
	vxorpd xmm3, xmm3, xmm3
	vmovapd xmm5, xmm4
	call draw_quad
	inc r15d
	jmp .L20f0d6
.L20f1bb:
	add rsp, 56
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size draw_header_sparkles, . - draw_header_sparkles
.endif

// Draws the header's triangle and line figure pattern.
.ifndef FROM_C_draw_header_pattern_art
	.section .text.draw_header_pattern_art,"ax",@progbits
	.globl draw_header_pattern_art
	.type draw_header_pattern_art,@function
draw_header_pattern_art:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 424
	vmovapd xmm2, xmm1
	vxorpd xmm1, xmm1, xmm1
	mov qword ptr [rbp - 64], rsi
	mov qword ptr [rbp - 56], rdi
	vmovapd xmmword ptr [rbp - 96], xmm0
	vucomisd xmm1, xmm0
	jae .L20f3b4
	vucomisd xmm1, xmm2
	jae .L20f3b4
	vmovsd qword ptr [rbp - 48], xmm2
	vmovapd xmm1, xmmword ptr [rbp - 96]
	lea r15, [rbp - 176]
	vxorpd xmm0, xmm0, xmm0
	vmovsd xmm2, qword ptr [rbp - 48]
	mov rdi, r15
	call init_effect_area
	vmovsd xmm2, qword ptr [rbp - 48]
	cmp dword ptr [r15 + 36], 0
	je .L20f3c6
.L20f239:
	xor r12d, r12d
	lea r13, [rip + menu_effects_data_2c5610]
	lea r15, [rbp - 176]
.L20f24a:
	cmp r12, 9
	je .L20f2d4
	movzx ebx, byte ptr [r13 + 4*r12 + 2]
	xor r14d, r14d
.L20f25d:
	cmp r14d, ebx
	je .L20f2cc
	movzx eax, byte ptr [r13 + 4*r12]
	imul edx, r14d, 7
	vxorpd xmm3, xmm3, xmm3
	movzx ecx, byte ptr [r13 + 4*r12 + 3]
	mov rdi, qword ptr [rbp - 56]
	mov rsi, qword ptr [rbp - 64]
	add edx, eax
	movzx eax, byte ptr [r13 + 4*r12 + 1]
	add ecx, r14d
	vcvtsi2sd xmm0, xmm15, edx
	vmulsd xmm0, xmm0, qword ptr [rbp - 96]
	mov rdx, r15
	vdivsd xmm0, xmm0, qword ptr [rip + menu_effects_long_243e00]
	vaddsd xmm0, xmm0, xmm3
	vcvtsi2sd xmm1, xmm15, eax
	vmulsd xmm1, xmm2, xmm1
	vdivsd xmm1, xmm1, qword ptr [rip + long_244630]
	vmovsd xmm2, qword ptr [rip + long_243370]
	vaddsd xmm1, xmm1, xmm3
	call draw_effect_glyph
	vmovsd xmm2, qword ptr [rbp - 48]
	inc r14d
	jmp .L20f25d
.L20f2cc:
	inc r12
	jmp .L20f24a
.L20f2d4:
	xor r13d, r13d
	lea r14, [rip + menu_effects_data_2c5640]
	lea r15, [rbp - 176]
.L20f2e5:
	cmp r13, 13
	je .L20f39d
	vmovq xmm0, r13
.if GAME_VERSION == 1002
	.byte 0xc5,0xf9,0x62,0x05,0x74,0x1d,0x03,0x00
.else
	.byte 0xc5,0xf9,0x62,0x05,0x5d,0x1d,0x03,0x00
.endif
	vmovsd xmm1, qword ptr [rip + long_243560]
	movzx r12d, word ptr [r14 + 2*r13]
	mov ebx, 251
	vsubpd xmm0, xmm0, xmmword ptr [rip + block_240b70]
	vhaddpd xmm0, xmm0, xmm0
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0xf1,0x99,0x05,0x5d,0x44,0x03,0x00
.else
	.byte 0xc4,0xe2,0xf1,0x99,0x05,0x46,0x44,0x03,0x00
.endif
	vxorpd xmm1, xmm1, xmm1
	vmulsd xmm0, xmm2, xmm0
	vdivsd xmm0, xmm0, qword ptr [rip + long_244630]
	vaddsd xmm0, xmm0, xmm1
	vmovsd qword ptr [rbp - 72], xmm0
.L20f33c:
	test r12d, r12d
	je .L20f395
	test r12b, 15
	je .L20f38c
	mov eax, ebx
	vxorpd xmm1, xmm1, xmm1
	vmovsd xmm2, qword ptr [rip + long_243370]
	mov rdi, qword ptr [rbp - 56]
	mov rsi, qword ptr [rbp - 64]
	vxorpd xmm3, xmm3, xmm3
	mov rdx, r15
	mov ecx, r12d
	vcvtsi2sd xmm0, xmm15, rax
	vmulsd xmm0, xmm0, qword ptr [rbp - 96]
	vdivsd xmm0, xmm0, qword ptr [rip + menu_effects_long_243e00]
	vaddsd xmm0, xmm0, xmm1
	vmovsd xmm1, qword ptr [rbp - 72]
	call draw_effect_glyph
	vmovsd xmm2, qword ptr [rbp - 48]
.L20f38c:
	shr r12d, 4
	add ebx, 8
	jmp .L20f33c
.L20f395:
	inc r13
	jmp .L20f2e5
.L20f39d:
	mov rdi, qword ptr [rbp - 56]
	mov rsi, qword ptr [rbp - 64]
	vxorpd xmm0, xmm0, xmm0
	vxorpd xmm1, xmm1, xmm1
	xor edx, edx
	call set_line_style
.L20f3b4:
	add rsp, 424
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L20f3c6:
	vmovapd xmm1, xmmword ptr [rbp - 96]
	lea rcx, [rbp - 464]
	vmulsd xmm0, xmm1, qword ptr [rip + menu_effects_long_243878]
	vmovq xmm0, xmm0
	vmovdqa xmmword ptr [rcx], xmm0
	vmovq xmm0, xmm1
	vmovdqa xmmword ptr [rcx + 16], xmm0
	vmulsd xmm0, xmm2, qword ptr [rip + long_243650]
	vmovsd qword ptr [rcx + 32], xmm1
	vmovsd qword ptr [rcx + 40], xmm0
	vmovsd xmm0, qword ptr [rip + long_242ef8]
	push 3
	pop r8
	mov rdi, qword ptr [rbp - 56]
	mov rsi, qword ptr [rbp - 64]
	mov edx, 16777215
	call fill_polygon
	xor r14d, r14d
	vxorpd xmm1, xmm1, xmm1
.L20f422:
	vmovsd xmm2, qword ptr [rbp - 48]
	cmp r14d, 2
	je .L20f239
	vmovsd xmm0, qword ptr [rip + menu_effects_long_243458]
	vmovapd xmm3, xmmword ptr [rbp - 96]
	vmovsd qword ptr [rbp - 104], xmm1
	vmovsd xmm4, qword ptr [rip + menu_effects_long_244390]
	lea r15, [rbp - 184]
	lea r12, [rbp - 456]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0xf1,0xa9,0x05,0x86,0x3d,0x03,0x00
.else
	.byte 0xc4,0xe2,0xf1,0xa9,0x05,0x6f,0x3d,0x03,0x00
.endif
	vmulsd xmm1, xmm3, xmm0
	vmovsd qword ptr [rbp - 136], xmm1
	vmulsd xmm1, xmm2, xmm0
	vaddsd xmm0, xmm0, qword ptr [rip + menu_effects_long_243d60]
	vmulsd xmm1, xmm1, xmm4
	vmovsd qword ptr [rbp - 128], xmm1
	vmulsd xmm1, xmm3, xmm0
	vmulsd xmm0, xmm2, xmm0
	vmulsd xmm0, xmm0, xmm4
	vmovsd qword ptr [rbp - 120], xmm1
	vmovsd qword ptr [rbp - 112], xmm0
	push 8
	pop rbx
	xor r13d, r13d
.L20f49f:
	cmp r13, 9
	je .L20f514
	vmovsd xmm1, qword ptr [rip + menu_effects_long_242c48]
	vcvtsi2sd xmm0, xmm15, ebx
	vmulsd xmm0, xmm0, xmm1
	call compute_sine
	vmovsd qword ptr [rbp - 72], xmm0
	vcvtsi2sd xmm0, xmm15, r13d
	vmulsd xmm0, xmm0, qword ptr [rip + menu_effects_long_242c48]
	call compute_sine
	vmovsd xmm2, qword ptr [rbp - 72]
	vmulsd xmm3, xmm0, qword ptr [rbp - 128]
	vmulsd xmm0, xmm0, qword ptr [rbp - 112]
	inc r13
	dec ebx
	vmulsd xmm1, xmm2, qword ptr [rbp - 136]
	vmulsd xmm2, xmm2, qword ptr [rbp - 120]
	vmovsd qword ptr [r12 - 8], xmm1
	vmovsd qword ptr [r12], xmm3
	vmovsd qword ptr [r15 - 8], xmm2
	vmovsd qword ptr [r15], xmm0
	add r12, 16
	add r15, -16
	jmp .L20f49f
.L20f514:
	vmovsd xmm0, qword ptr [rip + long_242cb0]
	mov rdi, qword ptr [rbp - 56]
	mov rsi, qword ptr [rbp - 64]
	mov edx, 1063747
	lea rcx, [rbp - 464]
	push 18
	pop r8
	call fill_polygon
	vmovsd xmm1, qword ptr [rbp - 104]
	inc r14d
	vaddsd xmm1, xmm1, qword ptr [rip + long_243370]
	jmp .L20f422
	.size draw_header_pattern_art, . - draw_header_pattern_art
.endif
