// The exact code of menu/first_person.c, function by function. Assembled, it is byte for byte what the original has.
	.include "menu/names.inc"
	.intel_syntax noprefix

// Loads and checks the fpv.bin data file.
.ifndef FROM_C_load_fpv_data
	.section .text.load_fpv_data,"ax",@progbits
	.globl load_fpv_data
	.type load_fpv_data,@function
load_fpv_data:
	cmp qword ptr [rip + fpv_drone_data], 0
	jne .L14e7c2
	test byte ptr [rip + first_person_byte_2eba78], 1
	jne .L14e7c2
	push rbp
	mov rbp, rsp
	sub rsp, 16
	lea rdi, [rip + aFpv]
	lea rdx, [rbp - 4]
	xor esi, esi
	call get_data_file_entry
	test rax, rax
	je .L14e7bd
	mov esi, dword ptr [rbp - 4]
	mov rcx, rax
	lea eax, [rsi - 262145]
	cmp eax, 4294705231
	jb .L14e7a8
	cmp dword ptr [rcx], 827740230
	jne .L14e7a8
	cmp dword ptr [rcx + 4], 1
	jne .L14e7a8
	cmp dword ptr [rcx + 8], esi
	jne .L14e7a8
	mov eax, dword ptr [rcx + 12]
	mov edx, 2166136261
	push 16
	pop rdi
.L14e69e:
	cmp esi, edi
	je .L14e6b5
	movzx r8d, byte ptr [rcx + rdi]
	inc rdi
	xor edx, r8d
	imul edx, edx, 16777619
	jmp .L14e69e
.L14e6b5:
	cmp eax, edx
	jne .L14e7a8
	xor edi, edi
	lea r8, [rip + first_person_data_243688]
.L14e6c6:
	cmp rdi, 8
	je .L14e70f
	mov edx, dword ptr [rcx + 8*rdi + 16]
	cmp edx, esi
	ja .L14e7a8
	cmp edx, 80
	jb .L14e7a8
	mov eax, edx
	and eax, 3
	jne .L14e7a8
	movzx r10d, byte ptr [rdi + r8]
	mov eax, esi
	mov r9d, dword ptr [rcx + 8*rdi + 20]
	inc rdi
	sub eax, edx
	xor edx, edx
	div r10d
	dec r9d
	cmp r9d, eax
	jb .L14e6c6
	jmp .L14e7a8
.L14e70f:
	mov r8d, dword ptr [rcx + 48]
	mov edx, dword ptr [rcx + 40]
	mov edi, dword ptr [rcx + 56]
	mov eax, dword ptr [rcx + 52]
	xor r9d, r9d
	lea r8, [r8 + rcx + 4]
.L14e724:
	cmp rax, r9
	je .L14e74b
	cmp word ptr [r8 + 8*r9], 0
	je .L14e7a8
	movzx r10d, word ptr [r8 + 8*r9 - 4]
	movzx r11d, word ptr [r8 + 8*r9 - 2]
	inc r9
	add r11d, r10d
	cmp r11d, dword ptr [rcx + 60]
	jbe .L14e724
	jmp .L14e7a8
.L14e74b:
	mov r8d, dword ptr [rcx + 60]
	lea rdi, [rdi + rcx + 2]
	xor r9d, r9d
.L14e757:
	cmp r8, r9
	je .L14e77b
	movzx r10d, word ptr [rdi + 4*r9]
	cmp r10d, 3
	jb .L14e7a8
	movzx r11d, word ptr [rdi + 4*r9 - 2]
	inc r9
	add r11d, r10d
	cmp r11d, dword ptr [rcx + 68]
	jbe .L14e757
	jmp .L14e7a8
.L14e77b:
	mov edi, dword ptr [rcx + 44]
	lea r8, [rdx + rcx + 18]
	push 1
	pop rdx
.L14e786:
	lea r9, [rdi + rdx]
	cmp r9, 1
	je .L14e7ca
	movzx r9d, byte ptr [r8]
	dec rdx
	add r8, 32
	cmp eax, r9d
	ja .L14e786
	neg rdx
	cmp rdx, rdi
	jae .L14e7ca
.L14e7a8:
	lea rdi, [rip + aFpvFpvBinIsNot]
	xor eax, eax
	mov byte ptr [rip + first_person_byte_2eba78], 1
	call write_log_line
.L14e7bd:
	add rsp, 16
	pop rbp
.L14e7c2:
	mov rax, qword ptr [rip + fpv_drone_data]
	ret
.L14e7ca:
	cmp dword ptr [rcx + 20], 11
	jne .L14e7bd
	cmp dword ptr [rcx + 28], 4
	jb .L14e7bd
	cmp dword ptr [rcx + 36], 17
	jb .L14e7bd
	mov qword ptr [rip + fpv_drone_data], rcx
	jmp .L14e7bd
	.size load_fpv_data, . - load_fpv_data
.endif

// Computes the custom camera pose from presets, movement and input.
.ifndef FROM_C_update_follow_camera
	.section .text.update_follow_camera,"ax",@progbits
	.globl update_follow_camera
	.type update_follow_camera,@function
update_follow_camera:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 232
	vmovss xmm0, dword ptr [rdi]
	mov bl, byte ptr [rip + is_follow_camera_active]
	mov r14d, esi
	mov r15, rdi
	lea rsi, [rbp - 240]
	mov qword ptr [rbp - 80], rdx
	mov edi, r14d
	vmovaps xmmword ptr [rbp - 96], xmm0
	vmovss dword ptr [rip + camera_frame_delta_time], xmm0
	call compute_camera_preset_pose
	xor r12d, r12d
	mov qword ptr [rbp - 64], r15
	test bl, bl
	sete bl
	jne .L179f46
	lea rdi, [rip + follow_camera_state]
	mov ecx, 340
	xor eax, eax
	vbroadcastss xmm3, dword ptr [rip + int_2402b4]
	rep stosb byte ptr es:[rdi], al
	vmovaps xmm0, xmmword ptr [rbp - 240]
	vmovups xmmword ptr [rip + follow_camera_pose], xmm0
	mov byte ptr [rip + is_follow_camera_active], 1
	vmovss xmm0, dword ptr [r15 + 4]
	vmovss xmm1, dword ptr [r15 + 8]
	vxorps xmm0, xmm0, xmm3
	call arctangent_of_pair
	vmovss dword ptr [rip + first_person_int_2f40d0], xmm0
	vmovss dword ptr [rip + first_person_int_2f4080], xmm0
	vmovss dword ptr [rip + follow_camera_yaw_offset], xmm0
	vmovaps xmm1, xmm0
	vmovss dword ptr [rip + first_person_data_2f40c4], xmm0
	call sine_radians
	vmovaps xmm2, xmm0
	vxorps xmm0, xmm0, xmm3
	vmovss dword ptr [rip + first_person_int_2f40b4], xmm0
	vmovss dword ptr [rip + follow_camera_state], xmm0
	vmovaps xmm0, xmm1
	call cosine_radians
	vmovss dword ptr [rip + first_person_int_2f40b8], xmm0
	vmovss dword ptr [rip + first_person_data_2f407c], xmm0
	vmovaps xmm4, xmmword ptr [rbp - 96]
	cmp byte ptr [rip + first_person_data_2f3fcd], 0
	vmovss xmm1, dword ptr [r15 + 16]
	vdivss xmm1, xmm1, xmm4
	vmovss dword ptr [rip + vehicle_camera_side_speed], xmm1
	vmovss xmm3, dword ptr [r15 + 20]
	vdivss xmm3, xmm3, xmm4
	vmulss xmm4, xmm3, xmm3
	vmovss dword ptr [rip + vehicle_camera_forward_speed], xmm3
	vfmadd231ss xmm4, xmm1, xmm1
	vsqrtss xmm4, xmm4, xmm4
	vmulss xmm0, xmm0, xmm3
	vfnmadd231ss xmm0, xmm1, xmm2
	vmovss dword ptr [rip + follow_camera_flat_speed], xmm4
	vmovss dword ptr [rip + first_person_int_2f4148], xmm4
	vmovss dword ptr [rip + follow_camera_slip_values], xmm0
	vmovss xmm0, dword ptr [rbp - 236]
	vmovss dword ptr [rip + first_person_int_2f408c], xmm0
	vxorps xmm0, xmm0, xmm0
	jne .L179f0e
	vmovss xmm0, dword ptr [r15 + 32]
	vmovss xmm1, dword ptr [rip + int_23fe10]
	vucomiss xmm1, xmm0
	ja .L179eea
	vmovss xmm0, dword ptr [r15 + 12]
	call arccosine_clamped
	mov r15, qword ptr [rbp - 64]
.L179eea:
	vmovss xmm1, dword ptr [rip + int_2400dc]
	vbroadcastss xmm2, dword ptr [rip + first_person_int_2400a4]
	vminss xmm1, xmm1, xmm0
	vcmpltss xmm0, xmm0, dword ptr [rip + first_person_int_2400a4]
	vblendvps xmm0, xmm1, xmm2, xmm0
.L179f0e:
	vmovss dword ptr [rip + follow_camera_speed_blend], xmm0
	vbroadcastss xmm1, dword ptr [rip + int_23fd10]
	mov eax, 1065353216
	vmovss xmm0, dword ptr [r15 + 40]
	vmovss dword ptr [rip + follow_camera_last_height], xmm0
	mov dword ptr [rip + first_person_int_2f4110], eax
	mov dword ptr [rip + first_person_int_2f411c], eax
	vmovlps qword ptr [rip + first_person_long_2f41a4], xmm1
.L179f46:
	vmovss xmm2, dword ptr [rip + int_2405d4]
	mov r12b, bl
	xor eax, eax
	lea rcx, [rip + follow_camera_pose]
.L179f5a:
	cmp rax, 16
	je .L179f7c
	vmovss xmm0, dword ptr [rbp + rax - 240]
	lea rdi, [rcx + rax]
	vmovaps xmm1, xmm2
	call smooth_value_toward
	add rax, 4
	jmp .L179f5a
.L179f7c:
	lea rdx, [rbp - 272]
	mov rdi, r15
	mov esi, r14d
	call update_vehicle_camera_motion
	xor eax, eax
	cmp byte ptr [rip + first_person_byte_2f41c5], 0
	vmovups xmm0, xmmword ptr [rip + follow_camera_slip_values]
	lea rcx, [rip + first_person_data_244788]
	vbroadcastss xmm2, dword ptr [rip + int_240898]
	sete al
	vinsertps xmm1, xmm0, dword ptr [rcx + 4*rax], 16
	vinsertps xmm0, xmm2, xmm0, 28
	vbroadcastss xmm2, dword ptr [rbp - 96]
	vcmpltps xmm0, xmm1, xmm0
	vmovsd xmm1, qword ptr [rip + first_person_long_2f40f0]
	vaddps xmm1, xmm2, xmm1
	vandps xmm0, xmm0, xmm1
	vmovlps qword ptr [rip + first_person_long_2f40f0], xmm0
	je .L179ffc
	vmovshdup xmm0, xmm0
	vucomiss xmm0, dword ptr [rip + int_2400cc]
	ja .L17a033
	mov rsi, qword ptr [rbp - 64]
	cmp byte ptr [rsi + 50], 0
	jmp .L17a020
.L179ffc:
	vucomiss xmm0, dword ptr [rip + int_23fd10]
	jbe .L17a033
	cmp byte ptr [rip + first_person_data_2f3fcd], 0
	mov rsi, qword ptr [rbp - 64]
	sete al
	cmp r14d, 3
	setae cl
	and cl, al
	cmp cl, 1
.L17a020:
	vmovss xmm4, dword ptr [rip + int_2405d4]
	jne .L17a03f
	cmp byte ptr [rsi + 49], 0
	sete cl
	jmp .L17a041
.L17a033:
	vmovss xmm4, dword ptr [rip + int_2405d4]
	mov rsi, qword ptr [rbp - 64]
.L17a03f:
	xor ecx, ecx
.L17a041:
	mov byte ptr [rip + first_person_byte_2f41c5], cl
	vxorps xmm2, xmm2, xmm2
	mov al, byte ptr [rsi + 49]
	test al, al
	jne .L17a0a3
	test cl, cl
	jne .L17a05c
	vxorps xmm1, xmm1, xmm1
	jmp .L17a079
.L17a05c:
	vmovss xmm0, dword ptr [rip + first_person_data_2f40fc]
	vmovss xmm1, dword ptr [rip + int_23fd10]
	vcmpltss xmm0, xmm0, dword ptr [rip + int_240764]
	vandps xmm1, xmm0, xmm1
.L17a079:
	vmovss xmm0, dword ptr [rip + first_person_long_2f40f8]
	jne .L17a08d
	vmovss xmm2, dword ptr [rip + int_240354]
	jmp .L17a095
.L17a08d:
	vmovss xmm2, dword ptr [rip + int_23fd1c]
.L17a095:
	vmovaps xmm3, xmmword ptr [rbp - 96]
	call approach_value_exponential
	vmovaps xmm2, xmm0
.L17a0a3:
	vmovss dword ptr [rip + first_person_long_2f40f8], xmm2
	vmovss xmm0, dword ptr [rsi + 36]
	vsubss xmm0, xmm0, dword ptr [rip + first_person_data_2f40c4]
	call wrap_angle_signed
	vmovaps xmm5, xmm0
	vmovss xmm0, dword ptr [rsi + 40]
	vsubss xmm0, xmm0, dword ptr [rip + follow_camera_last_height]
	vmovss dword ptr [rbp - 96], xmm0
	test al, al
	je .L17a0e2
	mov byte ptr [rip + first_person_byte_2f41c8], al
	jmp .L17a273
.L17a0e2:
	cmp byte ptr [rsi + 48], 0
	mov bl, 1
	jne .L17a15a
	mov al, byte ptr [rip + first_person_byte_2f41c8]
	or al, byte ptr [rip + first_person_byte_2f41c7]
	jne .L17a0fc
	xor ebx, ebx
	jmp .L17a15a
.L17a0fc:
	vmovaps xmm0, xmm5
	vmovss dword ptr [rbp - 44], xmm5
	vmovss dword ptr [rbp - 112], xmm2
	call absolute_value_camera
	vucomiss xmm0, dword ptr [rip + int_240764]
	vmovss xmm2, dword ptr [rbp - 112]
	vmovss xmm5, dword ptr [rbp - 44]
	vmovss xmm4, dword ptr [rip + int_2405d4]
	mov rsi, qword ptr [rbp - 64]
	ja .L17a15a
	vmovss xmm0, dword ptr [rbp - 96]
	call absolute_value_camera
	vucomiss xmm0, dword ptr [rip + int_240070]
	vmovss xmm2, dword ptr [rbp - 112]
	vmovss xmm5, dword ptr [rbp - 44]
	vmovss xmm4, dword ptr [rip + int_2405d4]
	mov rsi, qword ptr [rbp - 64]
	seta bl
.L17a15a:
	movzx eax, bl
	mov byte ptr [rip + first_person_byte_2f41c7], bl
	vcvtsi2ss xmm0, xmm15, eax
	test al, al
	je .L17a190
	vmovss xmm1, dword ptr [rip + int_2403e8]
	vbroadcastss xmm4, dword ptr [rip + int_24033c]
	vbroadcastss xmm3, dword ptr [rip + int_23fc10]
	vcmpltss xmm1, xmm1, xmm2
	vblendvps xmm4, xmm3, xmm4, xmm1
.L17a190:
	lea rdi, [rip + first_person_data_2f40fc]
	vmovaps xmm1, xmm4
	call smooth_value_toward
	cmp byte ptr [rip + first_person_byte_2f41c8], 0
	mov al, byte ptr [rip + first_person_byte_2f41c7]
	je .L17a1c0
	movzx ecx, al
	vcvtsi2ss xmm0, xmm15, ecx
	vmovss dword ptr [rip + first_person_data_2f40fc], xmm0
	jmp .L17a1c8
.L17a1c0:
	vmovss xmm0, dword ptr [rip + first_person_data_2f40fc]
.L17a1c8:
	test al, al
	jne .L17a1f7
	vmovss xmm1, dword ptr [rip + int_240858]
	vucomiss xmm1, xmm0
	jbe .L17a1f7
	vmovss xmm0, dword ptr [rsi + 40]
	vmovss xmm1, dword ptr [rip + int_2401d4]
	lea rdi, [rip + follow_camera_last_height]
	call smooth_value_toward
	vxorps xmm0, xmm0, xmm0
.L17a1f7:
	vmovss xmm1, dword ptr [rip + int_23fe3c]
	vbroadcastss xmm2, dword ptr [rip + int_23fd10]
	vcmpltss xmm1, xmm1, xmm0
	vblendvps xmm0, xmm0, xmm2, xmm1
	vucomiss xmm0, dword ptr [rip + int_23fd10]
	vmovss dword ptr [rip + first_person_data_2f40fc], xmm0
	jne .L17a227
	jnp .L17a25a
.L17a227:
	xor eax, eax
	cmp byte ptr [rip + first_person_byte_2f41c7], 0
	lea rcx, [rip + first_person_data_244650]
	sete al
	vmovss xmm1, dword ptr [rcx + 4*rax]
	vucomiss xmm1, xmm0
	ja .L17a25a
	vmovss xmm1, dword ptr [rip + first_person_int_2f4104]
	vsubss xmm0, xmm5, xmm1
	call wrap_angle_signed
	vaddss xmm5, xmm1, xmm0
.L17a25a:
	vmovss dword ptr [rip + first_person_int_2f4104], xmm5
	mov al, byte ptr [rsi + 49]
	mov byte ptr [rip + first_person_byte_2f41c8], al
	test al, al
	je .L17a2fa
.L17a273:
	vmovss xmm0, dword ptr [rip + int_240844]
.L17a27b:
	mov rdi, rsi
	lea rdx, [rbp - 272]
	mov esi, r14d
	vmovaps xmmword ptr [rbp - 112], xmm0
	cmp r14d, 3
	jb .L17a2a1
	mov rcx, qword ptr [rbp - 80]
	call update_camera_orientation
	jmp .L17a3ff
.L17a2a1:
	mov r8, qword ptr [rbp - 80]
	mov ecx, r12d
	call update_camera_shake_motion
	cmp r14d, 2
	jne .L17a3ff
	vmovss xmm0, dword ptr [rip + first_person_int_2f4198]
	vxorps xmm1, xmm1, xmm1
	vucomiss xmm0, xmm1
	vmovss xmm0, dword ptr [rip + camera_subject_length]
	jbe .L17a320
	vmovss xmm1, dword ptr [rip + first_person_int_2f4140]
	vaddss xmm2, xmm0, dword ptr [rip + int_23fd48]
	vaddss xmm1, xmm1, dword ptr [rip + int_240584]
	vmaxss xmm1, xmm1, xmm2
	vucomiss xmm1, dword ptr [rip + first_person_int_2f419c]
	seta al
	jmp .L17a322
.L17a2fa:
	vmovss xmm1, dword ptr [rip + first_person_int_2f4104]
	vmovss xmm2, dword ptr [rip + first_person_long_2f40f8]
	vmulss xmm0, xmm1, dword ptr [rip + first_person_data_2f40fc]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x69,0xb9,0x05,0x29,0x65,0x0c,0x00
.else
	.byte 0xc4,0xe2,0x69,0xb9,0x05,0xab,0x65,0x0c,0x00
.endif
	jmp .L17a27b
.L17a320:
	xor eax, eax
.L17a322:
	vmovss xmm1, dword ptr [rip + camera_subject_height]
	vmovss xmm2, dword ptr [rip + first_person_int_24079c]
	vaddss xmm0, xmm0, dword ptr [rip + int_240568]
	movzx eax, al
	vaddss xmm1, xmm1, dword ptr [rip + first_person_int_2406dc]
	vmaxss xmm0, xmm0, dword ptr [rip + first_person_int_2400a8]
	vmaxss xmm1, xmm2, xmm1
	vmovss dword ptr [rbp - 136], xmm1
	vaddss xmm1, xmm1, dword ptr [rip + int_240500]
	and dword ptr [rbp - 132], 0
	vmovss dword ptr [rbp - 128], xmm0
	vaddss xmm0, xmm0, dword ptr [rip + first_person_int_240960]
	vmovss dword ptr [rbp - 124], xmm1
	vmovss xmm1, dword ptr [rip + first_person_int_2f4120]
	and dword ptr [rbp - 120], 0
	vmovss dword ptr [rbp - 116], xmm0
	vcvtsi2ss xmm0, xmm15, eax
	test al, al
	jne .L17a39d
	vmovss xmm2, dword ptr [rip + int_2408c4]
	jmp .L17a3a5
.L17a39d:
	vmovss xmm2, dword ptr [rip + int_240054]
.L17a3a5:
	vcmpltss xmm1, xmm1, dword ptr [rip + int_23ff64]
	vbroadcastss xmm3, dword ptr [rip + int_2403d0]
	lea rdi, [rip + first_person_int_2f41a0]
	vblendvps xmm1, xmm2, xmm3, xmm1
	call smooth_value_toward
	vmovss xmm0, dword ptr [rip + first_person_int_2f41a0]
	vucomiss xmm0, dword ptr [rip + int_240a60]
	jbe .L17a3ff
	vmovss xmm1, dword ptr [rip + follow_camera_yaw_offset]
	vmovss xmm2, dword ptr [rip + int_240170]
	mov rdi, qword ptr [rbp - 80]
	lea rsi, [rbp - 136]
	lea rdx, [rbp - 124]
	call smooth_camera_offsets
.L17a3ff:
	vmovss xmm0, dword ptr [rip + first_person_data_2f40fc]
	vxorps xmm1, xmm1, xmm1
	vucomiss xmm0, xmm1
	jbe .L17a448
	mov rax, qword ptr [rbp - 64]
	cmp byte ptr [rax + 49], 0
	jne .L17a448
	vmovss xmm1, dword ptr [rip + first_person_int_240a4c]
	vmovss xmm2, dword ptr [rbp - 96]
	vbroadcastss xmm3, dword ptr [rip + first_person_int_23fcdc]
	vminss xmm1, xmm1, xmm2
	vcmpltss xmm2, xmm2, dword ptr [rip + first_person_int_23fcdc]
	vblendvps xmm1, xmm1, xmm3, xmm2
	vmulss xmm1, xmm1, xmm0
.L17a448:
	mov rax, qword ptr [rbp - 80]
	vmovss dword ptr [rbp - 192], xmm1
	vmovss xmm2, dword ptr [rip + camera_subject_length]
	vmulss xmm3, xmm2, dword ptr [rip + int_23ff64]
	vmovss xmm0, dword ptr [rax + 4]
	vmovss xmm1, dword ptr [rax]
	vmovss dword ptr [rbp - 48], xmm0
	vmulss xmm0, xmm0, xmm0
	vmovss dword ptr [rbp - 52], xmm1
	vfmadd231ss xmm0, xmm1, xmm1
	vsqrtss xmm1, xmm0, xmm0
	vmovss xmm0, dword ptr [rax + 8]
	vsubss xmm0, xmm0, xmm3
	vmulss xmm4, xmm0, xmm0
	vfmadd231ss xmm4, xmm1, xmm1
	vmovss dword ptr [rbp - 224], xmm1
	vsqrtss xmm4, xmm4, xmm4
	vmaxss xmm4, xmm4, dword ptr [rip + int_2402c0]
	call arctangent_of_pair
	vmovss dword ptr [rbp - 68], xmm0
	vmovss xmm0, dword ptr [rip + camera_subject_height]
	vmovss dword ptr [rbp - 96], xmm3
	vmovss dword ptr [rbp - 44], xmm4
	vaddss xmm1, xmm0, dword ptr [rip + first_person_int_2406dc]
	vaddss xmm0, xmm1, dword ptr [rip + int_2403e8]
	vucomiss xmm4, xmm0
	jbe .L17a4fd
	vmulss xmm0, xmm1, xmm1
	vfmsub231ss xmm0, xmm4, xmm4
	vsqrtss xmm0, xmm0, xmm0
	call arctangent_of_pair
	vbroadcastss xmm1, dword ptr [rip + int_2402b4]
	vxorps xmm0, xmm0, xmm1
	jmp .L17a51c
.L17a4fd:
	vaddss xmm0, xmm2, dword ptr [rip + first_person_int_2406dc]
	vsubss xmm0, xmm0, xmm3
	vdivss xmm0, xmm0, xmm4
	call arccosine_clamped
	vmovss xmm4, dword ptr [rbp - 44]
	vmovss xmm3, dword ptr [rbp - 96]
.L17a51c:
	vmovaps xmmword ptr [rbp - 208], xmm0
	vmovss xmm0, dword ptr [rip + int_2407e0]
	vsubss xmm0, xmm0, xmm3
	vdivss xmm0, xmm0, xmm4
	call arccosine_clamped
	vmovaps xmm1, xmmword ptr [rbp - 208]
	vmovss xmm9, dword ptr [rbp - 68]
	vmovss xmm6, dword ptr [rbp - 192]
	vmaxss xmm2, xmm9, dword ptr [rip + first_person_int_23fdcc]
	vmaxss xmm0, xmm1, xmm0
	vsubss xmm1, xmm9, xmm6
	vminss xmm0, xmm9, xmm0
	vminss xmm2, xmm2, xmm1
	vcmpltss xmm1, xmm1, xmm0
	vblendvps xmm1, xmm2, xmm0, xmm1
	vmovss xmm2, dword ptr [rbp - 224]
	vucomiss xmm2, dword ptr [rip + int_2403c8]
	jbe .L17a5a4
	vmovaps xmm0, xmm1
	call cosine_radians
	vmovss xmm8, dword ptr [rbp - 44]
	vmovaps xmm5, xmmword ptr [rbp - 112]
	mov rdx, qword ptr [rbp - 64]
	vmulss xmm0, xmm8, xmm0
	vdivss xmm3, xmm0, xmm2
	jmp .L17a5ba
.L17a5a4:
	vmovss xmm3, dword ptr [rip + int_23fd10]
	vmovaps xmm5, xmmword ptr [rbp - 112]
	vmovss xmm8, dword ptr [rbp - 44]
	mov rdx, qword ptr [rbp - 64]
.L17a5ba:
	vmovaps xmm0, xmm5
	call sine_radians
	vmovaps xmm2, xmm0
	vmovaps xmm0, xmm5
	call cosine_radians
	vxorps xmm4, xmm4, xmm4
	vucomiss xmm6, xmm4
	jne .L17a5e0
	jp .L17a5e0
	vmovaps xmm1, xmm9
.L17a5e0:
	jne .L17a5ec
	jp .L17a5ec
	vmovss xmm3, dword ptr [rip + int_23fd10]
.L17a5ec:
	vmovss xmm7, dword ptr [rbp - 48]
	vmovss xmm6, dword ptr [rbp - 52]
	mov rax, qword ptr [rbp - 80]
	vmulss xmm4, xmm7, xmm2
	vfmsub231ss xmm4, xmm6, xmm0
	vmulss xmm0, xmm7, xmm0
	vfmadd231ss xmm0, xmm6, xmm2
	vmulss xmm4, xmm3, xmm4
	vmulss xmm0, xmm3, xmm0
	vmovss dword ptr [rax], xmm4
	vmovss dword ptr [rax + 4], xmm0
	vmovaps xmm0, xmm1
	call sine_radians
	vfmadd213ss xmm0, xmm8, dword ptr [rbp - 96]
	mov dword ptr [rbp - 140], r14d
	vmovss dword ptr [rax + 8], xmm0
	vsubss xmm0, xmm9, xmm1
	vmovsd xmm1, qword ptr [rax + 12]
	vinsertps xmm0, xmm5, xmm0, 16
	vaddps xmm0, xmm0, xmm1
	vmovlps qword ptr [rax + 12], xmm0
	cmp r14d, 3
	jb .L17acbe
	vmovss xmm2, dword ptr [rip + first_person_data_2f3fc8]
	movzx ebx, byte ptr [rip + first_person_data_2f3fcf]
	vmovss dword ptr [rbp - 44], xmm2
	test rbx, rbx
	je .L17a67e
	vbroadcastss xmm0, dword ptr [rip + int_23fd10]
	jmp .L17a6c5
.L17a67e:
	vmovups xmm0, xmmword ptr [rip + camera_probe_info]
	vmovss xmm1, dword ptr [rip + int_2403a0]
.if GAME_VERSION == 1002
	.byte 0xc5,0xfb,0x12,0x25,0xba,0x93,0x0c,0x00
.else
	.byte 0xc5,0xfb,0x12,0x25,0x24,0x94,0x0c,0x00
.endif
	vbroadcastss xmm3, dword ptr [rip + int_23fd10]
	vdivps xmm0, xmm0, xmm1
	vmulss xmm1, xmm2, dword ptr [rip + int_240138]
	vbroadcastss xmm1, xmm1
	vblendps xmm0, xmm0, xmm1, 2
	vcmpltps xmm2, xmm0, xmm4
	vminps xmm0, xmm3, xmm0
	vblendvps xmm0, xmm0, xmm4, xmm2
.L17a6c5:
	vmovaps xmmword ptr [rbp - 96], xmm0
	vmovss xmm0, dword ptr [rip + camera_subject_height]
	vmovss dword ptr [rbp - 52], xmm0
	vmovss xmm0, dword ptr [rip + camera_subject_length]
	vmovss dword ptr [rbp - 112], xmm0
	vmovss xmm0, dword ptr [rdx]
	vmovss dword ptr [rbp - 68], xmm0
	vmovss xmm0, dword ptr [rip + vehicle_camera_motion_offsets]
	vmovss dword ptr [rbp - 48], xmm0
	vmovss xmm0, dword ptr [rdx + 44]
	call absolute_value_camera
	vmovss xmm2, dword ptr [rbp - 48]
	vmovss xmm1, dword ptr [rip + int_24091c]
	vmovaps xmm10, xmm0
	vucomiss xmm2, xmm1
	ja .L17a721
	vxorps xmm0, xmm0, xmm0
	jmp .L17a729
.L17a721:
	vmovss xmm0, dword ptr [rip + int_23fd10]
.L17a729:
	vbroadcastss xmm11, dword ptr [rip + int_23ffd4]
	vbroadcastss xmm12, dword ptr [rip + int_2405d8]
	vmovss xmm13, dword ptr [rip + int_240138]
	vcmpltss xmm1, xmm1, xmm2
	lea rdi, [rip + first_person_int_2f4118]
	vblendvps xmm1, xmm12, xmm11, xmm1
	call smooth_value_toward
	vmovss xmm0, dword ptr [rip + int_2407e0]
	vucomiss xmm0, dword ptr [rip + first_person_int_2f4118]
	jbe .L17a7e0
	vmovss xmm0, dword ptr [rip + first_person_data_2f40c8]
	vmovss dword ptr [rbp - 48], xmm10
	vmovss dword ptr [rbp - 192], xmm0
	call absolute_value_camera
	vucomiss xmm0, dword ptr [rip + first_person_int_240a4c]
	vmovss xmm13, dword ptr [rip + int_240138]
	vbroadcastss xmm12, dword ptr [rip + int_2405d8]
	vbroadcastss xmm11, dword ptr [rip + int_23ffd4]
	vmovss xmm10, dword ptr [rbp - 48]
	jbe .L17a7e0
	vmovss xmm1, dword ptr [rbp - 192]
	vbroadcastss xmm3, dword ptr [rip + int_23fd10]
	vbroadcastss xmm2, dword ptr [rip + int_23ffc8]
	vxorps xmm0, xmm0, xmm0
	vcmpltss xmm0, xmm1, xmm0
	vblendvps xmm0, xmm2, xmm3, xmm0
	vmovss dword ptr [rip + first_person_int_2f411c], xmm0
.L17a7e0:
	vmovss xmm2, dword ptr [rbp - 44]
	vmovss xmm0, dword ptr [rbp - 52]
	mov rdx, qword ptr [rbp - 64]
	vmovss xmm3, dword ptr [rip + int_23fe10]
	vmovss xmm5, dword ptr [rip + int_24033c]
	vmovss xmm7, dword ptr [rip + int_23fd78]
	vxorps xmm1, xmm1, xmm1
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x11,0xa9,0x15,0xb5,0x57,0x0c,0x00
.else
	.byte 0xc4,0xe2,0x11,0xa9,0x15,0x3b,0x58,0x0c,0x00
.endif
	vaddss xmm4, xmm0, dword ptr [rip + first_person_int_23fdd0]
	vmovss xmm0, dword ptr [rbp - 112]
	vaddss xmm6, xmm0, dword ptr [rip + int_23fc18]
	cmp byte ptr [rdx + 50], 0
	je .L17a8cb
	cmp byte ptr [rdx + 51], 0
	je .L17a8cb
	cmp byte ptr [rip + first_person_data_2f3fcd], 0
	jne .L17a8cb
	vmovss xmm0, dword ptr [rip + follow_camera_slip_values]
	vmovss dword ptr [rbp - 48], xmm10
	vmovss dword ptr [rbp - 44], xmm2
	vmovss dword ptr [rbp - 112], xmm4
	vmovss dword ptr [rbp - 52], xmm6
	call absolute_value_camera
	vmovss xmm3, dword ptr [rip + int_23fe10]
	vmovss xmm7, dword ptr [rip + int_23fd78]
	vmovss xmm5, dword ptr [rip + int_24033c]
	vmovss xmm6, dword ptr [rbp - 52]
	vmovss xmm4, dword ptr [rbp - 112]
	vmovss xmm13, dword ptr [rip + int_240138]
	vbroadcastss xmm12, dword ptr [rip + int_2405d8]
	vbroadcastss xmm11, dword ptr [rip + int_23ffd4]
	vmovss xmm2, dword ptr [rbp - 44]
	vmovss xmm10, dword ptr [rbp - 48]
	mov rdx, qword ptr [rbp - 64]
	vxorps xmm1, xmm1, xmm1
	vucomiss xmm3, xmm0
	jbe .L17a8cb
	vmovss xmm0, dword ptr [rbp - 68]
	vaddss xmm1, xmm0, dword ptr [rip + first_person_int_2f4108]
.L17a8cb:
	vxorps xmm0, xmm0, xmm0
	vminss xmm7, xmm7, xmm2
	vucomiss xmm1, xmm13
	vminss xmm3, xmm3, xmm4
	vminss xmm5, xmm5, xmm6
	vmovss dword ptr [rip + first_person_int_2f4108], xmm1
	vcmpltss xmm8, xmm2, xmm0
	vmovss xmm2, dword ptr [rip + int_23fd10]
	vcmpltss xmm4, xmm4, xmm0
	vcmpltss xmm6, xmm6, xmm0
	vmovaps xmm0, xmm2
	jae .L17a909
	vxorps xmm0, xmm0, xmm0
.L17a909:
	vandnps xmm9, xmm4, xmm3
	vandnps xmm3, xmm6, xmm5
	vandnps xmm6, xmm8, xmm7
	vbroadcastss xmm4, dword ptr [rip + int_2401d4]
	vbroadcastss xmm7, dword ptr [rip + int_24024c]
	vcmpless xmm1, xmm13, xmm1
	lea r13, [rip + first_person_int_2f410c]
	imul rax, rbx, 24
	lea r12, [rip + first_person_data_27cf10]
	mov rdi, r13
	vblendvps xmm1, xmm7, xmm4, xmm1
	call smooth_value_toward
	vmovss xmm4, dword ptr [rip + int_240980]
	vucomiss xmm10, xmm4
	ja .L17a95e
	vxorps xmm2, xmm2, xmm2
.L17a95e:
	vcmpltss xmm0, xmm4, xmm10
	lea rdi, [rip + first_person_int_2f4114]
	add r12, rax
	vblendvps xmm1, xmm12, xmm11, xmm0
	vmovaps xmm0, xmm2
	call smooth_value_toward
	vucomiss xmm10, xmm4
	jbe .L17a9bb
	vxorps xmm0, xmm0, xmm0
	vcmpltss xmm0, xmm0, dword ptr [rdx + 44]
	vbroadcastss xmm1, dword ptr [rip + int_23fd10]
	vbroadcastss xmm2, dword ptr [rip + int_23ffc8]
	lea rdi, [rip + first_person_int_2f4110]
	vblendvps xmm0, xmm2, xmm1, xmm0
	vmovss xmm1, dword ptr [rip + int_2401d4]
	call smooth_value_toward
	jmp .L17a9d7
.L17a9bb:
	vmovss xmm0, dword ptr [rip + int_2403c8]
	vucomiss xmm0, dword ptr [rip + first_person_int_2f410c]
	jbe .L17a9d7
	mov dword ptr [rip + first_person_int_2f4110], 1065353216
.L17a9d7:
	movsx eax, word ptr [r12]
	movsx ecx, word ptr [r12 + 14]
	vmovss xmm14, dword ptr [rip + int_2403c8]
	vmulss xmm15, xmm9, dword ptr [rip + int_240568]
	vmovaps xmm1, xmmword ptr [rbp - 96]
	vmulss xmm2, xmm6, dword ptr [rip + int_240038]
	vmulss xmm13, xmm3, dword ptr [rip + int_240980]
	sub ecx, eax
	vcvtsi2ss xmm5, xmm12, eax
	movsx eax, word ptr [r12 + 2]
	vcvtsi2ss xmm7, xmm12, ecx
	movsx ecx, word ptr [r12 + 16]
	vcvtsi2ss xmm8, xmm12, eax
	sub ecx, eax
	movsx eax, word ptr [r12 + 4]
	vcvtsi2ss xmm10, xmm12, ecx
	movsx ecx, word ptr [r12 + 18]
	vcvtsi2ss xmm11, xmm12, eax
	sub ecx, eax
	movsx eax, word ptr [r12 + 6]
	vcvtsi2ss xmm12, xmm12, ecx
	movsx ecx, word ptr [r12 + 20]
	vcvtsi2ss xmm0, xmm9, eax
	movsx eax, word ptr [r12 + 8]
	vmulss xmm0, xmm14, xmm0
	vfmadd231ss xmm15, xmm1, xmm0
	vcvtsi2ss xmm0, xmm9, eax
	movsx eax, word ptr [r12 + 10]
	vmovshdup xmm1, xmm1
	vmovaps xmmword ptr [rbp - 112], xmm1
	sub ecx, eax
	vmulss xmm0, xmm14, xmm0
	vfmadd231ss xmm2, xmm1, xmm0
	vcvtsi2ss xmm0, xmm9, eax
	vmulss xmm1, xmm3, dword ptr [rip + int_2402c0]
	vmovss dword ptr [rbp - 52], xmm0
	vcvtsi2ss xmm0, xmm9, ecx
	vmovss dword ptr [rbp - 44], xmm2
	vmovss dword ptr [rbp - 48], xmm0
	vmovss dword ptr [rbp - 68], xmm1
	push 1
	pop rax
	vmovss xmm4, dword ptr [rip + int_23fd10]
	lea r15, [rip + first_person_int_2f411c]
	lea rbx, [rbp - 124]
	vmovaps xmmword ptr [rbp - 192], xmm9
	vmovaps xmmword ptr [rbp - 224], xmm6
	vmovss dword ptr [rbp - 208], xmm5
	vmovss dword ptr [rbp - 168], xmm7
	vmovss dword ptr [rbp - 164], xmm8
	vmovss dword ptr [rbp - 160], xmm10
	vmovss dword ptr [rbp - 156], xmm11
	vmovss dword ptr [rbp - 152], xmm12
	vmovss dword ptr [rbp - 148], xmm13
	vmovss dword ptr [rbp - 144], xmm15
.L17ab04:
	test eax, eax
	js .L17acbe
	lea rcx, [rip + first_person_int_2f4118]
	cmovbe rcx, r13
	vmovss xmm0, dword ptr [rcx]
	call smoothstep_unit
	cmp byte ptr [rdx + 49], 0
	je .L17ab2c
	vxorps xmm1, xmm1, xmm1
	jmp .L17ab49
.L17ab2c:
	vmovsd xmm1, qword ptr [rip + first_person_long_2f40f8]
	vbroadcastss xmm2, dword ptr [rip + int_23fd10]
	vsubps xmm1, xmm2, xmm1
	vmovshdup xmm2, xmm1
	vmulss xmm1, xmm2, xmm1
.L17ab49:
	vmulss xmm3, xmm0, xmm1
	mov r14d, eax
	mov rcx, r15
	vmovaps xmm0, xmm4
	sub r14d, 1
	jae .L17ab71
	vmovss xmm0, dword ptr [rip + first_person_int_2f4114]
	call smoothstep_unit
	lea rcx, [rip + first_person_int_2f4110]
.L17ab71:
	vmovaps xmm2, xmm0
	vmovss xmm1, dword ptr [rcx]
	vucomiss xmm3, dword ptr [rip + int_240a60]
	vfmadd213ss xmm2, xmm7, xmm5
	vmulss xmm2, xmm14, xmm2
	vfmadd132ss xmm2, xmm9, dword ptr [rbp - 96]
	vmovss dword ptr [rbp - 136], xmm2
	vmovaps xmm2, xmm0
	vfmadd213ss xmm2, xmm10, xmm8
	vmulss xmm2, xmm14, xmm2
	vfmadd132ss xmm2, xmm6, dword ptr [rbp - 112]
	vmulss xmm2, xmm1, xmm2
	vmulss xmm1, xmm1, dword ptr [rbp - 44]
	vmovss dword ptr [rbp - 132], xmm2
	vmovaps xmm2, xmm0
	vfmadd213ss xmm2, xmm12, xmm11
	vfmadd213ss xmm2, xmm14, xmm13
	vmovss dword ptr [rbp - 128], xmm2
	vsubss xmm2, xmm4, xmm0
	vmulss xmm4, xmm15, xmm2
	vmulss xmm1, xmm2, xmm1
	vmovss xmm2, dword ptr [rbp - 48]
	vmovss dword ptr [rbp - 124], xmm4
	vmovss dword ptr [rbp - 120], xmm1
	vmovaps xmm1, xmm0
	vfmadd213ss xmm1, xmm2, dword ptr [rbp - 52]
	vfmadd213ss xmm1, xmm14, dword ptr [rbp - 68]
	vmovss dword ptr [rbp - 116], xmm1
	jbe .L17acae
	xor ecx, ecx
	test eax, eax
	lea rax, [rip + follow_camera_pose]
	movsx edx, word ptr [r12 + 22]
	mov rdi, qword ptr [rbp - 80]
	lea rsi, [rbp - 136]
	setne cl
	shl ecx, 6
	vmovss xmm1, dword ptr [rcx + rax + 28]
	movsx eax, word ptr [r12 + 12]
	sub edx, eax
	vcvtsi2ss xmm2, xmm15, eax
	vcvtsi2ss xmm4, xmm15, edx
	mov rdx, rbx
	vfmadd213ss xmm0, xmm4, xmm2
	vmulss xmm2, xmm14, xmm0
	vmovaps xmm0, xmm3
	call smooth_camera_offsets
	vmovss xmm15, dword ptr [rbp - 144]
	vmovss xmm14, dword ptr [rip + int_2403c8]
	vmovss xmm13, dword ptr [rbp - 148]
	vmovss xmm12, dword ptr [rbp - 152]
	vmovss xmm11, dword ptr [rbp - 156]
	vmovss xmm10, dword ptr [rbp - 160]
	vmovss xmm8, dword ptr [rbp - 164]
	vmovss xmm7, dword ptr [rbp - 168]
	vmovss xmm5, dword ptr [rbp - 208]
	vmovaps xmm6, xmmword ptr [rbp - 224]
	vmovaps xmm9, xmmword ptr [rbp - 192]
	mov rdx, qword ptr [rbp - 64]
.L17acae:
	vmovss xmm4, dword ptr [rip + int_23fd10]
	mov eax, r14d
	jmp .L17ab04
.L17acbe:
	mov rbx, qword ptr [rbp - 80]
	mov esi, dword ptr [rbp - 140]
	mov rdi, rdx
	mov rdx, rbx
	call update_speed_camera_effects
	vmovss xmm1, dword ptr [rbx + 24]
	vmovss xmm0, dword ptr [rbx + 12]
	vminss xmm1, xmm1, dword ptr [rip + first_person_int_240434]
	vmovss dword ptr [rbx + 24], xmm1
	call wrap_angle_signed
	vmovss dword ptr [rbx + 12], xmm0
	add rsp, 232
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size update_follow_camera, . - update_follow_camera
.endif

// Reads a camera preset row and computes its offset for the current view size.
.ifndef FROM_C_compute_camera_preset_pose
	.section .text.compute_camera_preset_pose,"ax",@progbits
	.globl compute_camera_preset_pose
	.type compute_camera_preset_pose,@function
compute_camera_preset_pose:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 96
	mov eax, edi
	lea rcx, [rip + first_person_data_27ce10]
	vmovss xmm2, dword ptr [rip + int_2403c8]
	vmovss xmm3, dword ptr [rip + camera_subject_height]
	vbroadcastss xmm9, dword ptr [rip + int_24091c]
	vmovsd xmm7, qword ptr [rip + first_person_long_2414e0]
	mov rbx, rsi
	shl rax, 4
	movsx edx, word ptr [rax + rcx]
	vcvtsi2ss xmm0, xmm15, edx
	movsx edx, word ptr [rax + rcx + 2]
	vmulss xmm1, xmm0, xmm2
	vcvtsi2ss xmm0, xmm15, edx
	mov edx, edi
	and edx, 2147483646
	cmp edx, 8
	sete r8b
	cmp edi, 3
	sete sil
	vmulss xmm0, xmm0, xmm2
	vmovd xmm2, dword ptr [rax + rcx + 4]
	mov al, byte ptr [rip + first_person_data_2f3fce]
	vpmovsxwd xmm2, xmm2
	vcvtdq2ps xmm2, xmm2
	vmulps xmm8, xmm2, xmmword ptr [rip + first_person_block_2418e0]
	vmovss xmm2, dword ptr [rip + camera_probe_info]
	vinsertps xmm4, xmm3, xmm2, 16
	vdivps xmm4, xmm4, xmmword ptr [rip + first_person_block_240f90]
	vmovshdup xmm5, xmm4
	vmaxss xmm4, xmm4, xmm5
	vmovss xmm5, dword ptr [rip + camera_subject_length]
	vmovaps xmmword ptr [rbp - 80], xmm5
	vdivss xmm5, xmm5, dword ptr [rip + int_23ff68]
	vinsertps xmm4, xmm5, xmm4, 16
	vcmpltps xmm6, xmm4, xmm9
	vminps xmm4, xmm7, xmm4
	vblendvps xmm4, xmm4, xmm9, xmm6
	test al, al
	je .L17af83
	cmp edi, 2
	ja .L17b003
.L17af5d:
	vmovshdup xmm2, xmm4
	cmp edi, 2
	jne .L17af72
	vmovss xmm4, dword ptr [rip + int_23fd10]
	vmaxss xmm2, xmm2, xmm4
.L17af72:
	vmulss xmm1, xmm1, xmm2
	vmulss xmm0, xmm0, xmm4
	vmovss dword ptr [rbx], xmm1
	jmp .L17b264
.L17af83:
	cmp byte ptr [rip + first_person_data_2f3fcc], 0
	je .L17afb2
	vmovshdup xmm5, xmm8
	mov cl, 1
	vmovaps xmmword ptr [rbp - 96], xmm5
	vbroadcastss xmm5, dword ptr [rip + int_23fd10]
	cmp edx, 8
	je .L17b018
	cmp edi, 3
	je .L17b018
	mov dl, 1
	cmp edi, 5
	je .L17b01a
.L17afb2:
	or sil, r8b
	cmp byte ptr [rip + first_person_data_2f3fcd], 0
	sete cl
	xor sil, 1
	or sil, cl
	jne .L17b277
	vmovss xmm5, dword ptr [rip + int_23fd18]
	vucomiss xmm5, xmm2
	jb .L17b277
	vmovss xmm5, dword ptr [rip + int_23fd48]
	vucomiss xmm5, dword ptr [rbp - 80]
	jb .L17b280
	vbroadcastss xmm5, dword ptr [rip + int_23fd10]
	vmovshdup xmm4, xmm8
	xor ecx, ecx
	jmp .L17b013
.L17b003:
	vbroadcastss xmm5, dword ptr [rip + int_23fd10]
	vmovshdup xmm4, xmm8
	mov cl, 1
.L17b013:
	vmovaps xmmword ptr [rbp - 96], xmm4
.L17b018:
	mov dl, 1
.L17b01a:
	mov sil, byte ptr [rip + first_person_data_2f3fcd]
	vxorps xmm4, xmm4, xmm4
	test sil, sil
	je .L17b032
	vmovss xmm4, dword ptr [rip + int_240568]
.L17b032:
	test dl, dl
	jne .L17b03a
	vxorps xmm4, xmm4, xmm4
.L17b03a:
	vaddss xmm3, xmm3, dword ptr [rip + first_person_int_2406dc]
	or sil, byte ptr [rip + first_person_data_2f3fcc]
	vmovshdup xmm6, xmm5
	vmulss xmm5, xmm0, xmm5
	vmovaps xmmword ptr [rbp - 48], xmm5
	je .L17b083
	vmovss xmm5, dword ptr [rip + int_240034]
	vucomiss xmm5, dword ptr [rbp - 80]
	jbe .L17b083
	vucomiss xmm0, dword ptr [rip + first_person_int_23fdd4]
	jbe .L17b083
	vmovaps xmm5, xmmword ptr [rbp - 48]
	vmaxss xmm5, xmm5, dword ptr [rip + first_person_int_2404b0]
	vmovaps xmmword ptr [rbp - 48], xmm5
.L17b083:
	vmulss xmm5, xmm1, xmm6
	vaddss xmm4, xmm3, xmm4
	test cl, cl
	jne .L17b0b5
	vmovaps xmm6, xmmword ptr [rbp - 80]
	vmovaps xmm7, xmmword ptr [rbp - 48]
	vaddss xmm3, xmm6, dword ptr [rip + int_2408d4]
	vcmpnless xmm6, xmm6, xmm0
	vmaxss xmm3, xmm7, xmm3
	vblendvps xmm7, xmm3, xmm7, xmm6
	vmovaps xmmword ptr [rbp - 48], xmm7
.L17b0b5:
	vmaxss xmm3, xmm5, xmm4
	test dl, dl
	je .L17b13c
	cmp edi, 8
	vmovaps xmmword ptr [rbp - 112], xmm8
	setne dl
	xor cl, 1
	or cl, dl
	jne .L17b24b
	test al, al
	vmovsd xmm1, qword ptr [rip + first_person_long_241d00]
	sete al
	vmovd xmm0, eax
	vpbroadcastb xmm0, xmm0
	vpslld xmm0, xmm0, 31
	vblendvps xmm0, xmm1, xmmword ptr [rip + first_person_block_241c50], xmm0
	vinsertps xmm1, xmm2, dword ptr [rbp - 80], 16
	vbroadcastss xmm2, dword ptr [rip + int_23fc50]
	vdivps xmm0, xmm1, xmm0
	vmovshdup xmm1, xmm0
	vmaxss xmm0, xmm0, xmm1
	vmovss xmm1, dword ptr [rip + first_person_int_23fed4]
	vminss xmm1, xmm1, xmm0
	vcmpltss xmm0, xmm0, dword ptr [rip + int_23fc50]
	vblendvps xmm0, xmm1, xmm2, xmm0
	vmulss xmm0, xmm3, xmm0
	vmaxss xmm2, xmm0, xmm4
	jmp .L17b24f
.L17b13c:
	vmovss xmm2, dword ptr [rip + int_23fd1c]
	vsubss xmm0, xmm2, xmm0
	call arctangent_of_pair
	vsubss xmm0, xmm8, xmm0
	vmovss xmm1, dword ptr [rip + int_23ff64]
	vmovss dword ptr [rbp - 60], xmm0
	vmovaps xmm0, xmmword ptr [rbp - 48]
	vfmsub132ss xmm1, xmm0, dword ptr [rbp - 80]
	vmovss dword ptr [rbp - 56], xmm1
	push 11
	pop r14
	vmovss xmm0, dword ptr [rip + first_person_int_2f3fc0]
	vmovss dword ptr [rbp - 52], xmm0
.L17b17f:
	vmovss xmm0, dword ptr [rbp - 56]
	vmovaps xmm1, xmm3
	vmovaps xmm2, xmm3
	call arctangent_of_pair
	vaddss xmm0, xmm0, dword ptr [rbp - 60]
	vmovss xmm1, dword ptr [rip + first_person_int_23ffa4]
	vbroadcastss xmm3, dword ptr [rip + first_person_int_240524]
	dec r14d
	vminss xmm1, xmm1, xmm0
	vcmpltss xmm0, xmm0, dword ptr [rip + first_person_int_240524]
	vblendvps xmm3, xmm1, xmm3, xmm0
	vmovaps xmmword ptr [rbp - 112], xmm3
	je .L17b24f
	vmovaps xmm0, xmm2
	vmovss dword ptr [rbp - 24], xmm2
	vmovaps xmm1, xmmword ptr [rbp - 48]
	vmovss xmm2, dword ptr [rbp - 52]
	vmovaps xmm4, xmmword ptr [rbp - 96]
	call project_to_screen_height
	vmovss dword ptr [rbp - 20], xmm0
	vmovss xmm0, dword ptr [rbp - 24]
	vmovaps xmm1, xmmword ptr [rbp - 48]
	vmovaps xmm2, xmmword ptr [rbp - 80]
	vmovaps xmm3, xmmword ptr [rbp - 112]
	vmovaps xmm4, xmmword ptr [rbp - 96]
	call project_to_screen_height
	vmovss xmm2, dword ptr [rbp - 24]
	vucomiss xmm0, dword ptr [rip + int_240af0]
	vmulss xmm3, xmm2, dword ptr [rip + first_person_int_240004]
	jb .L17b17f
	vmovss xmm1, dword ptr [rbp - 20]
	vxorps xmm0, xmm0, xmm0
	vucomiss xmm1, xmm0
	jb .L17b17f
	vmovss xmm0, dword ptr [rip + int_2408dc]
	vucomiss xmm0, dword ptr [rbp - 20]
	jb .L17b17f
	jmp .L17b24f
.L17b24b:
	vmovaps xmm2, xmm3
.L17b24f:
	vmovaps xmm8, xmmword ptr [rbp - 112]
	vmovaps xmm0, xmmword ptr [rbp - 48]
	vmovss dword ptr [rbx], xmm2
	vinsertps xmm8, xmm8, dword ptr [rbp - 96], 16
.L17b264:
	vmovss dword ptr [rbx + 4], xmm0
	vmovlps qword ptr [rbx + 8], xmm8
	add rsp, 96
	pop rbx
	pop r14
	pop rbp
	ret
.L17b277:
	cmp edi, 3
	jb .L17af5d
.L17b280:
	movzx ecx, byte ptr [rip + first_person_data_2f3fd0]
	vmovshdup xmm6, xmm8
	vbroadcastss xmm7, dword ptr [rip + int_2403cc]
	xor edx, edx
	vcvtsi2ss xmm5, xmm15, ecx
	xor ecx, ecx
	vaddss xmm5, xmm6, xmm5
	vmovss xmm6, dword ptr [rip + int_23fe98]
	vminss xmm6, xmm6, xmm5
	vcmpltss xmm5, xmm5, dword ptr [rip + int_2403cc]
	vblendvps xmm5, xmm6, xmm7, xmm5
	vmovaps xmmword ptr [rbp - 96], xmm5
	vmovaps xmm5, xmm4
	jmp .L17b01a
	.size compute_camera_preset_pose, . - compute_camera_preset_pose
.endif

// Unsure: computes camera sway and offsets from movement speed.
.ifndef FROM_C_update_vehicle_camera_motion
	.section .text.update_vehicle_camera_motion,"ax",@progbits
	.globl update_vehicle_camera_motion
	.type update_vehicle_camera_motion,@function
update_vehicle_camera_motion:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 112
	vmovss xmm1, dword ptr [rdi + 8]
	vmovss xmm0, dword ptr [rdi + 4]
	mov eax, esi
	vmovss xmm9, dword ptr [rdi]
	lea rcx, [rip + first_person_data_27ce10]
	mov rbx, rdx
	mov r14, rdi
	shl rax, 4
	movsx r12d, word ptr [rax + rcx + 10]
	movsx r15d, word ptr [rax + rcx + 12]
	vmulss xmm2, xmm1, xmm1
	vfmadd231ss xmm2, xmm0, xmm0
	vsqrtss xmm2, xmm2, xmm2
	vucomiss xmm2, dword ptr [rip + int_2403e8]
	jbe .L17b382
	vbroadcastss xmm2, dword ptr [rip + int_2402b4]
	vxorps xmm0, xmm0, xmm2
	call arctangent_of_pair
	vmovss xmm6, dword ptr [rip + first_person_data_2f40c4]
	vmovaps xmm11, xmm0
	jmp .L17b38e
.L17b382:
	vmovss xmm6, dword ptr [rip + first_person_data_2f40c4]
	vmovaps xmm11, xmm6
.L17b38e:
	vmovaps xmm0, xmm11
	call sine_radians
	vbroadcastss xmm10, dword ptr [rip + int_2402b4]
	vmovaps xmm2, xmm0
	vxorps xmm4, xmm10, xmm0
	vmovaps xmm0, xmm11
	call cosine_radians
	vmovaps xmm3, xmm0
	vaddss xmm0, xmm9, dword ptr [rip + first_person_int_2f40a8]
	xor eax, eax
	cmp byte ptr [rip + first_person_data_2f3fcc], 0
	vmovss xmm1, dword ptr [rip + int_23fd18]
	lea rcx, [rip + first_person_data_244028]
	vaddss xmm7, xmm0, dword ptr [rip + int_240770]
	sete al
	vmovss xmm5, dword ptr [rcx + 4*rax]
	vcmpltss xmm8, xmm1, xmm0
	vblendvps xmm0, xmm0, xmm7, xmm8
	vmovss dword ptr [rip + first_person_int_2f40a8], xmm0
	vsubss xmm0, xmm11, xmm6
	call wrap_angle_signed
	vdivss xmm0, xmm0, xmm9
	lea rdi, [rip + first_person_data_2f40c8]
	call smooth_value_toward
	lea rdi, [rip + follow_camera_state]
	vmovaps xmm0, xmm4
	vmovaps xmm1, xmm5
	vmovss dword ptr [rip + first_person_data_2f40c4], xmm11
	call smooth_value_toward
	lea rdi, [rip + first_person_data_2f407c]
	vmovaps xmm0, xmm3
	vmovaps xmm1, xmm5
	call smooth_value_toward
	vmovss xmm0, dword ptr [r14 + 16]
	vmovss xmm5, dword ptr [rip + int_23ffcc]
	lea rdi, [rip + vehicle_camera_side_speed]
	vdivss xmm0, xmm0, xmm9
	vmovaps xmm1, xmm5
	call smooth_value_toward
	vmovss xmm0, dword ptr [r14 + 20]
	lea rdi, [rip + vehicle_camera_forward_speed]
	vmovaps xmm1, xmm5
	vdivss xmm0, xmm0, xmm9
	call smooth_value_toward
	lea rdi, [rip + first_person_int_2f40b4]
	vmovaps xmm0, xmm4
	vmovaps xmm1, xmm5
	call smooth_value_toward
	lea rdi, [rip + first_person_int_2f40b8]
	vmovaps xmm0, xmm3
	vmovaps xmm1, xmm5
	call smooth_value_toward
	vmovss xmm1, dword ptr [rip + vehicle_camera_forward_speed]
	vmovss xmm0, dword ptr [rip + vehicle_camera_side_speed]
	lea rdi, [rip + follow_camera_slip_values]
	vmulss xmm1, xmm1, xmm1
	vfmadd231ss xmm1, xmm0, xmm0
	vsqrtss xmm0, xmm1, xmm1
	vmovss dword ptr [rip + follow_camera_flat_speed], xmm0
	vmulss xmm0, xmm3, dword ptr [r14 + 20]
	vfnmadd231ss xmm0, xmm2, dword ptr [r14 + 16]
	vmovss xmm2, dword ptr [rip + int_23fe10]
	vmovaps xmm1, xmm2
	vdivss xmm0, xmm0, xmm9
	call smooth_value_toward
	vmovss xmm3, dword ptr [rip + follow_camera_flat_speed]
	vucomiss xmm3, dword ptr [rip + int_23fd10]
	jbe .L17b525
	vmovss xmm0, dword ptr [rip + vehicle_camera_side_speed]
	vmovss xmm1, dword ptr [rip + vehicle_camera_forward_speed]
	vxorps xmm0, xmm10, xmm0
	call arctangent_of_pair
	vmovaps xmm11, xmm0
.L17b525:
	vmovss xmm5, dword ptr [r14 + 32]
	vucomiss xmm2, xmm5
	ja .L17b568
	vmovss xmm0, dword ptr [r14 + 12]
	vmovss dword ptr [rbp - 44], xmm9
	vmovaps xmmword ptr [rbp - 80], xmm10
	vmovss dword ptr [rbp - 36], xmm11
	vmovss dword ptr [rbp - 40], xmm3
	call arccosine_clamped
	vmovss xmm3, dword ptr [rbp - 40]
	vmovss xmm11, dword ptr [rbp - 36]
	vmovaps xmm10, xmmword ptr [rbp - 80]
	vmovss xmm9, dword ptr [rbp - 44]
	vmovaps xmm5, xmm0
.L17b568:
	vmovss xmm0, dword ptr [rip + first_person_int_2f40b4]
	vmovss xmm1, dword ptr [rip + first_person_int_2f40b8]
	vxorps xmm0, xmm10, xmm0
	call arctangent_of_pair
	vsubss xmm0, xmm11, xmm0
	call wrap_angle_signed
	vmovss xmm4, dword ptr [rip + int_23fd10]
	vcmpltss xmm1, xmm4, xmm3
	vandps xmm1, xmm1, xmm4
	vmulss xmm0, xmm0, xmm1
	vmovss dword ptr [rip + first_person_data_2f40cc], xmm0
	vmovss xmm7, dword ptr [rip + first_person_int_2f40d0]
	vsubss xmm0, xmm11, xmm7
	call wrap_angle_signed
	vmovss xmm2, dword ptr [rip + int_23fe10]
	vmovaps xmm1, xmm0
	vxorps xmm0, xmm0, xmm0
	vmovaps xmm3, xmm9
	vxorps xmm6, xmm6, xmm6
	call approach_value_exponential
	vaddss xmm0, xmm7, xmm0
	call wrap_angle_signed
	cmp byte ptr [rip + first_person_data_2f3fcd], 0
	vmovss dword ptr [rip + first_person_int_2f40d0], xmm0
	jne .L17b613
	vmovss xmm0, dword ptr [rip + first_person_int_23fed8]
	vcmpltss xmm1, xmm5, dword ptr [rip + first_person_int_240310]
	vbroadcastss xmm2, dword ptr [rip + first_person_int_240310]
	vminss xmm0, xmm0, xmm5
	vblendvps xmm6, xmm0, xmm2, xmm1
.L17b613:
	vmovss xmm1, dword ptr [rip + int_240160]
	lea rdi, [rip + follow_camera_speed_blend]
	vmovaps xmm0, xmm6
	call smooth_value_toward
	vxorps xmm2, xmm2, xmm2
	vmovups xmmword ptr [rbx + 12], xmm2
	vmovups xmmword ptr [rbx], xmm2
	mov dword ptr [rbx + 28], 1065353216
	cmp byte ptr [rip + first_person_data_2f3fcd], 0
	je .L17b67b
	vmovss xmm1, dword ptr [rip + int_23fd10]
	lea rdi, [rip + first_person_int_2f40d8]
	vxorps xmm0, xmm0, xmm0
	call smooth_value_toward
	and dword ptr [rip + camera_shake_impact_amount], 0
	and dword ptr [rip + first_person_int_2f40ec], 0
	vmovups xmmword ptr [rip + vehicle_camera_motion_offsets], xmm2
	jmp .L17bb17
.L17b67b:
	vmovss xmm6, dword ptr [rip + int_2403c8]
	vcvtsi2ss xmm0, xmm15, r12d
	vmovaps xmmword ptr [rbp - 80], xmm10
	vcvtsi2ss xmm7, xmm15, r15d
	vmulss xmm5, xmm0, xmm6
	vmovss xmm0, dword ptr [rip + follow_camera_flat_speed]
	vaddss xmm0, xmm0, dword ptr [rip + int_2409a8]
	vdivss xmm0, xmm0, dword ptr [rip + int_2403cc]
	call smoothstep_unit
	vmovss xmm1, dword ptr [rip + int_23ff68]
	lea rdi, [rip + first_person_int_2f40ec]
	call smooth_value_toward
	mov al, byte ptr [r14 + 52]
	test al, al
	je .L17b6d8
	cmp byte ptr [rip + first_person_byte_2f41c6], 0
	je .L17b6f9
.L17b6d8:
	vmovss xmm0, dword ptr [rip + first_person_data_2f40e4]
	vmovss xmm2, dword ptr [rip + int_2407dc]
	vxorps xmm1, xmm1, xmm1
	vmovaps xmm3, xmm9
	call approach_value_exponential
	vmovaps xmm4, xmm0
.L17b6f9:
	vmulss xmm0, xmm7, xmm6
	vmovss dword ptr [rip + first_person_data_2f40e4], xmm4
	xor ecx, ecx
	test al, al
	mov byte ptr [rip + first_person_byte_2f41c6], al
	movzx eax, al
	lea rdi, [rip + first_person_data_2f40e0]
	vmovss dword ptr [rbp - 44], xmm9
	sete cl
	vmovss dword ptr [rbp - 40], xmm0
	vcvtsi2ss xmm0, xmm15, eax
	lea rax, [rip + first_person_data_243a58]
	vmovss xmm1, dword ptr [rax + 4*rcx]
	call smooth_value_toward
	vmovss xmm0, dword ptr [rip + first_person_data_2f40e4]
	vmovss xmm1, dword ptr [rip + int_240670]
	lea rdi, [rip + first_person_data_2f40e8]
	call smooth_value_toward
	vmovss xmm3, dword ptr [rip + first_person_data_2f40e0]
	vmovss xmm2, dword ptr [rip + first_person_data_2f40e8]
	vmovss xmm0, dword ptr [rip + int_23ff64]
	vmovss xmm4, dword ptr [rip + first_person_int_2f40ec]
	vmovss xmm7, dword ptr [rip + first_person_int_2f40a8]
	vmovss xmm8, dword ptr [rip + int_240764]
	vmovss xmm9, dword ptr [rip + first_person_int_240634]
	vmovss xmm10, dword ptr [rip + int_2407e0]
	vmovss xmm11, dword ptr [rip + int_240138]
	vmovss xmm12, dword ptr [rip + int_2402c0]
	lea rax, [rip + first_person_data_27ceb5]
	xor ecx, ecx
	vfmadd213ss xmm0, xmm2, xmm3
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x59,0xb9,0x05,0x02,0x4b,0x0c,0x00
.else
	.byte 0xc4,0xe2,0x59,0xb9,0x05,0x88,0x4b,0x0c,0x00
.endif
	vmulss xmm6, xmm5, xmm0
.L17b7c2:
	cmp rcx, 5
	je .L17b859
	movzx edx, byte ptr [rax - 5]
	vcvtsi2ss xmm0, xmm15, edx
	movzx edx, byte ptr [rax - 2]
	vmulss xmm1, xmm7, xmm0
	vcvtsi2ss xmm0, xmm15, edx
	vmulss xmm0, xmm8, xmm0
	vfmadd231ss xmm0, xmm9, xmm1
	call sine_radians
	movzx edx, byte ptr [rax - 4]
	vmovaps xmm1, xmm0
	vcvtsi2ss xmm0, xmm15, edx
	movzx edx, byte ptr [rax - 1]
	vmulss xmm13, xmm7, xmm0
	vcvtsi2ss xmm0, xmm15, edx
	vmulss xmm0, xmm8, xmm0
	vfmadd231ss xmm0, xmm9, xmm13
	call sine_radians
	movzx edx, byte ptr [rax - 3]
	vmulss xmm13, xmm10, xmm0
	vfmadd231ss xmm13, xmm1, xmm11
	vcvtsi2ss xmm0, xmm15, edx
	movzx edx, byte ptr [rax]
	vmulss xmm1, xmm7, xmm0
	vcvtsi2ss xmm0, xmm15, edx
	vmulss xmm0, xmm8, xmm0
	vfmadd231ss xmm0, xmm9, xmm1
	call sine_radians
	vfmadd132ss xmm0, xmm13, xmm12
	add rax, 6
	vmulss xmm0, xmm6, xmm0
	vmovss dword ptr [rbp + 4*rcx - 112], xmm0
	inc rcx
	jmp .L17b7c2
.L17b859:
	vmovss xmm7, dword ptr [rip + int_23fd10]
	vmulss xmm6, xmm2, dword ptr [rip + int_2408c0]
	vmulss xmm0, xmm5, dword ptr [rip + int_23ffcc]
	vxorps xmm8, xmm8, xmm8
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x61,0xb9,0x35,0x55,0x4b,0x0c,0x00
.else
	.byte 0xc4,0xe2,0x61,0xb9,0x35,0xdb,0x4b,0x0c,0x00
.endif
	vminss xmm1, xmm7, xmm5
	vmulss xmm1, xmm1, dword ptr [rip + int_2407dc]
	vminss xmm7, xmm7, xmm6
	vcmpltss xmm6, xmm6, xmm8
	vandnps xmm6, xmm6, xmm7
	vmulss xmm1, xmm1, xmm6
	vfmadd213ss xmm4, xmm0, xmm1
	vmulss xmm0, xmm3, dword ptr [rip + int_23ff64]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x69,0xb9,0x05,0xa1,0x4a,0x0c,0x00
.else
	.byte 0xc4,0xe2,0x69,0xb9,0x05,0x27,0x4b,0x0c,0x00
.endif
	vmovss dword ptr [rbx], xmm4
	vmulss xmm4, xmm5, dword ptr [rip + int_240980]
	vmovss xmm1, dword ptr [rbp - 96]
	vmulss xmm2, xmm4, xmm2
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x71,0xbb,0x15,0xbf,0x46,0x0c,0x00
.else
	.byte 0xc4,0xe2,0x71,0xbb,0x15,0x45,0x47,0x0c,0x00
.endif
.if GAME_VERSION == 1002
	.byte 0xc4,0xe3,0x51,0x0c,0x0d,0x05,0x65,0x0c,0x00,0x0e
.else
	.byte 0xc4,0xe3,0x51,0x0c,0x0d,0x6f,0x65,0x0c,0x00,0x0e
.endif
	vinsertps xmm0, xmm0, xmm2, 16
	vshufps xmm0, xmm0, xmmword ptr [rbp - 112], 52
	vmulps xmm0, xmm1, xmm0
	vmovups xmmword ptr [rbx + 4], xmm0
	vmovsd xmm0, qword ptr [rbp - 108]
	vmulps xmm0, xmm0, xmmword ptr [rip + first_person_block_240d80]
	vmovlps qword ptr [rbx + 20], xmm0
	vmovss xmm0, dword ptr [rip + first_person_data_2f40cc]
	call absolute_value_camera
	vdivss xmm2, xmm0, dword ptr [rip + int_240a68]
	vmovss xmm0, dword ptr [rbp - 44]
	vmulss xmm0, xmm0, dword ptr [rip + first_person_int_23fdd8]
	vmovaps xmmword ptr [rbp - 144], xmm0
	vmovss xmm0, dword ptr [rip + int_240580]
	vucomiss xmm0, xmm2
	vxorps xmm0, xmm0, xmm0
	jbe .L17b981
	cmp byte ptr [rip + first_person_byte_2f41c5], 0
	jne .L17b981
	vaddss xmm0, xmm2, dword ptr [rip + int_2402e4]
	vdivss xmm0, xmm0, dword ptr [rip + int_240670]
	call smoothstep_unit
	vmovaps xmm1, xmm0
	vmovss xmm0, dword ptr [rip + follow_camera_flat_speed]
	vaddss xmm0, xmm0, dword ptr [rip + int_24035c]
	vmulss xmm0, xmm0, dword ptr [rip + int_240038]
	call smoothstep_unit
	vmulss xmm0, xmm1, xmm0
.L17b981:
	vmovss xmm1, dword ptr [rip + int_24033c]
	lea rdi, [rip + camera_shake_impact_amount]
	vmovss dword ptr [rbp - 48], xmm2
	call smooth_value_toward
	vmovss xmm0, dword ptr [rbp - 40]
	vmovss xmm1, dword ptr [rip + first_person_int_23ffa8]
	vbroadcastss xmm2, dword ptr [rip + first_person_int_2409d4]
	vmulss xmm0, xmm0, dword ptr [rip + first_person_data_2f40cc]
	vmulss xmm0, xmm0, dword ptr [rip + camera_shake_impact_amount]
	vminss xmm1, xmm1, xmm0
	vcmpltss xmm0, xmm0, dword ptr [rip + first_person_int_2409d4]
	vblendvps xmm1, xmm1, xmm2, xmm0
	vmovss xmm0, dword ptr [rip + first_person_int_2f40d8]
	vmovaps xmmword ptr [rbp - 128], xmm1
	vmovss dword ptr [rbp - 36], xmm0
	vmovaps xmm0, xmm1
	call absolute_value_camera
	vmovss dword ptr [rbp - 52], xmm0
	vmovss xmm0, dword ptr [rbp - 36]
	call absolute_value_camera
	vcmpltss xmm0, xmm0, dword ptr [rbp - 52]
	vbroadcastss xmm1, dword ptr [rip + int_240840]
	vbroadcastss xmm2, dword ptr [rip + int_23fd10]
	vmovss xmm3, dword ptr [rbp - 44]
	vblendvps xmm2, xmm2, xmm1, xmm0
	vmovss xmm0, dword ptr [rbp - 36]
	vmovaps xmm1, xmmword ptr [rbp - 128]
	call approach_value_exponential
	vmovss xmm3, dword ptr [rbp - 36]
	vmovaps xmm2, xmmword ptr [rbp - 144]
	vxorps xmm1, xmm2, xmmword ptr [rbp - 80]
	vsubss xmm0, xmm0, xmm3
	vminss xmm2, xmm2, xmm0
	vcmpltss xmm0, xmm0, xmm1
	vblendvps xmm0, xmm2, xmm1, xmm0
	vmovss xmm1, dword ptr [rip + int_240354]
	vaddss xmm0, xmm3, xmm0
	vmovss dword ptr [rip + first_person_int_2f40d8], xmm0
	cmp byte ptr [rip + first_person_byte_2f41c5], 0
	jne .L17bacb
	vmovss xmm0, dword ptr [rip + follow_camera_flat_speed]
	vucomiss xmm0, dword ptr [rip + int_23ffcc]
	jbe .L17bacb
	vmovss xmm0, dword ptr [rip + first_person_data_2f40c8]
	call absolute_value_camera
	vucomiss xmm0, dword ptr [rip + first_person_int_240828]
	vmovss xmm1, dword ptr [rip + int_240354]
	vmovss xmm3, dword ptr [rip + int_23fd10]
	vxorps xmm0, xmm0, xmm0
	jbe .L17bad7
	vmovss xmm0, dword ptr [rbp - 48]
	vucomiss xmm0, dword ptr [rip + int_23ff6c]
	jbe .L17bb24
	vmovss xmm1, dword ptr [rip + int_23ff80]
	vmovaps xmm0, xmm3
	jmp .L17bad7
.L17bacb:
	vmovss xmm3, dword ptr [rip + int_23fd10]
	vxorps xmm0, xmm0, xmm0
.L17bad7:
	lea rdi, [rip + vehicle_camera_motion_offsets]
	call smooth_value_toward
	vmovss xmm0, dword ptr [rip + camera_shake_impact_amount]
	vmovss xmm1, dword ptr [rbp - 40]
	vmulss xmm0, xmm0, dword ptr [rip + int_2408fc]
	vfmadd213ss xmm1, xmm0, xmm3
	vmovss xmm0, dword ptr [rip + vehicle_camera_motion_offsets]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x61,0x99,0x05,0x8e,0x41,0x0c,0x00
.else
	.byte 0xc4,0xe2,0x61,0x99,0x05,0x18,0x42,0x0c,0x00
.endif
	vmulss xmm0, xmm1, xmm0
	vmovss dword ptr [rbx + 28], xmm0
.L17bb17:
	add rsp, 112
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
.L17bb24:
	vmovss xmm2, dword ptr [rip + vehicle_camera_motion_offsets]
	vmovss xmm1, dword ptr [rip + int_240568]
	vucomiss xmm2, xmm1
	ja .L17bb40
	vxorps xmm0, xmm0, xmm0
	jmp .L17bb48
.L17bb40:
	vmovss xmm0, dword ptr [rip + int_23fd10]
.L17bb48:
	vcmpltss xmm4, xmm1, xmm2
	vbroadcastss xmm1, dword ptr [rip + int_23ff80]
	vbroadcastss xmm5, dword ptr [rip + int_240354]
	vblendvps xmm1, xmm5, xmm1, xmm4
	jmp .L17bad7
	.size update_vehicle_camera_motion, . - update_vehicle_camera_motion
.endif

// Unsure: builds the camera position and rotation with smoothed turning.
.ifndef FROM_C_update_camera_orientation
	.section .text.update_camera_orientation,"ax",@progbits
	.globl update_camera_orientation
	.type update_camera_orientation,@function
update_camera_orientation:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 72
	vmovss xmm1, dword ptr [rdi]
	mov qword ptr [rbp - 112], rcx
	mov r14, rdx
	mov r12d, esi
	mov r15, rdi
	vmovss dword ptr [rbp - 44], xmm1
	call cosine_radians
	vmovss dword ptr [rbp - 60], xmm0
	vbroadcastss xmm1, dword ptr [rip + int_2402b4]
	vmovss xmm0, dword ptr [rip + follow_camera_state]
	vmovaps xmmword ptr [rbp - 96], xmm1
	vxorps xmm0, xmm0, xmm1
	vmovss xmm1, dword ptr [rip + first_person_data_2f407c]
	call arctangent_of_pair
	vmovss dword ptr [rbp - 80], xmm0
	vsubss xmm0, xmm0, dword ptr [rip + first_person_int_2f4080]
	call wrap_angle_signed
	call absolute_value_camera
	mov ebx, r12d
	lea r12, [rip + first_person_data_27ce10]
	vmovaps xmm4, xmm0
	vmovss xmm5, dword ptr [rbp - 80]
	mov r13b, byte ptr [rip + first_person_data_2f3fcc]
	shl rbx, 4
	movsx eax, word ptr [rbx + r12 + 8]
	vcvtsi2ss xmm0, xmm15, eax
	vmulss xmm2, xmm0, dword ptr [rip + int_2403c8]
	vmovss dword ptr [rip + first_person_int_2f4080], xmm5
	test r13b, r13b
	je .L17bdaf
	vmovss xmm3, dword ptr [rip + follow_camera_flat_speed]
	vucomiss xmm3, dword ptr [rip + int_23ff64]
	jbe .L17bcf6
	vmovss xmm0, dword ptr [rip + vehicle_camera_side_speed]
	vmovss xmm1, dword ptr [rip + vehicle_camera_forward_speed]
	vxorps xmm0, xmm0, xmmword ptr [rbp - 96]
	call arctangent_of_pair
	vsubss xmm0, xmm0, xmm5
	call wrap_angle_signed
	vmovaps xmm1, xmm0
	vaddss xmm0, xmm3, dword ptr [rip + int_2400c8]
	call smoothstep_unit
	vmulss xmm3, xmm3, dword ptr [rip + int_240568]
	vmulss xmm1, xmm1, xmm0
	vmovss xmm0, dword ptr [rip + follow_camera_slip_values]
	vdivss xmm0, xmm0, xmm3
	call smoothstep_unit
	vfmadd231ss xmm5, xmm1, xmm0
.L17bcf6:
	vmulss xmm0, xmm2, dword ptr [rip + int_240710]
	vmovss xmm1, dword ptr [rip + int_240034]
	vbroadcastss xmm2, dword ptr [rip + first_person_int_23fddc]
	vminss xmm1, xmm1, xmm0
	vmulss xmm1, xmm1, dword ptr [rip + int_2403a0]
	vcmpltss xmm0, xmm0, dword ptr [rip + int_240778]
	vblendvps xmm0, xmm1, xmm2, xmm0
	vmovaps xmmword ptr [rbp - 80], xmm0
	vmovss xmm0, dword ptr [rip + follow_camera_yaw_offset]
	vmovss dword ptr [rbp - 48], xmm0
	vsubss xmm0, xmm5, xmm0
	call wrap_angle_signed
	vmovss xmm1, dword ptr [rip + int_23fe1c]
	vmovss dword ptr [rbp - 56], xmm0
	vsubss xmm1, xmm1, dword ptr [rbp - 80]
	vmovss dword ptr [rbp - 52], xmm1
	call absolute_value_camera
	vdivss xmm0, xmm0, dword ptr [rip + int_240a68]
	vmovss xmm8, dword ptr [rbp - 48]
	vaddss xmm0, xmm0, dword ptr [rip + int_2402e8]
	vdivss xmm0, xmm0, dword ptr [rip + int_23fe1c]
	call smoothstep_unit
	vmovss xmm2, dword ptr [rbp - 52]
	vmovss xmm7, dword ptr [rbp - 44]
	vmovss xmm1, dword ptr [rbp - 56]
	vfmadd213ss xmm2, xmm0, dword ptr [rbp - 80]
	vxorps xmm0, xmm0, xmm0
	vmovaps xmm3, xmm7
	call approach_value_exponential
	vmovss xmm6, dword ptr [rbp - 60]
	jmp .L17be7a
.L17bdaf:
	vmovss xmm0, dword ptr [rip + int_24066c]
	vucomiss xmm0, dword ptr [rip + first_person_data_2f406c]
	jbe .L17be05
	vmovss xmm0, dword ptr [rip + first_person_data_2f4070]
	vmovss xmm6, dword ptr [rbp - 60]
	vmovss xmm7, dword ptr [rbp - 44]
	vucomiss xmm0, dword ptr [rip + first_person_int_2405ac]
	jbe .L17be0f
	vaddss xmm1, xmm5, dword ptr [rip + first_person_int_2f40d8]
	vmovss xmm0, dword ptr [rip + first_person_int_2f40d0]
	vsubss xmm0, xmm0, xmm1
	call wrap_angle_signed
	vmovaps xmm5, xmm0
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x71,0x99,0x2d,0xd9,0x82,0x17,0x00
.else
	.byte 0xc4,0xe2,0x71,0x99,0x2d,0xe3,0x7e,0x17,0x00
.endif
	jmp .L17be0f
.L17be05:
	vmovss xmm6, dword ptr [rbp - 60]
	vmovss xmm7, dword ptr [rbp - 44]
.L17be0f:
	vmovss xmm8, dword ptr [rip + follow_camera_yaw_offset]
	vsubss xmm0, xmm5, xmm8
	call wrap_angle_signed
	vmulss xmm3, xmm7, dword ptr [rip + first_person_int_23fce0]
	vmulss xmm2, xmm2, dword ptr [r14 + 28]
	vmovaps xmm1, xmm0
	vucomiss xmm3, xmm4
	jbe .L17be50
	vmaxss xmm2, xmm2, dword ptr [rip + int_240160]
	vxorps xmm0, xmm0, xmm0
	vmovaps xmm3, xmm7
	call approach_value_exponential
	jmp .L17be7a
.L17be50:
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x41,0xb9,0x25,0x43,0x43,0x0c,0x00
.else
	.byte 0xc4,0xe2,0x41,0xb9,0x25,0xc9,0x43,0x0c,0x00
.endif
	vxorps xmm0, xmm0, xmm0
	vmovaps xmm3, xmm7
	call approach_value_exponential
	vxorps xmm1, xmm4, xmmword ptr [rbp - 96]
	vminss xmm2, xmm4, xmm0
	vcmpltss xmm0, xmm0, xmm1
	vblendvps xmm0, xmm2, xmm1, xmm0
.L17be7a:
	vaddss xmm0, xmm8, xmm0
	call wrap_angle_signed
	vmovss dword ptr [rip + follow_camera_yaw_offset], xmm0
	vmovss xmm4, dword ptr [rip + int_23fe10]
	lea rdi, [rip + first_person_int_2f4090]
	vmovss xmm0, dword ptr [r15 + 24]
	vmovaps xmm1, xmm4
	vdivss xmm0, xmm0, xmm7
	call smooth_value_toward
	vmovss xmm1, dword ptr [rip + first_person_int_2f4088]
	vmovss xmm2, dword ptr [r15 + 24]
	vmovss xmm5, dword ptr [rip + int_240040]
	vmovaps xmm3, xmm7
	vxorps xmm10, xmm10, xmm10
	vsubss xmm0, xmm1, xmm2
	vcmpltss xmm1, xmm1, xmm2
	vblendvps xmm2, xmm4, xmm5, xmm1
	vxorps xmm1, xmm1, xmm1
	call approach_value_exponential
	vmovss dword ptr [rip + first_person_int_2f4088], xmm0
	lea rdi, [rip + first_person_int_2f408c]
	vaddss xmm1, xmm0, dword ptr [rip + first_person_data_2f406c]
	vmaxss xmm0, xmm10, dword ptr [rip + first_person_int_2f4090]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x71,0x99,0x05,0xc0,0x41,0x0c,0x00
.else
	.byte 0xc4,0xe2,0x71,0x99,0x05,0x46,0x42,0x0c,0x00
.endif
	vmovss xmm1, dword ptr [rip + first_person_int_2f408c]
	vsubss xmm1, xmm1, dword ptr [r15 + 24]
	vmovss dword ptr [rip + first_person_int_2f408c], xmm1
	vcmpltss xmm1, xmm1, xmm0
	vblendvps xmm1, xmm4, xmm5, xmm1
	call smooth_value_toward
	vmulss xmm8, xmm6, dword ptr [rip + follow_camera_speed_blend]
	vmovaps xmm0, xmm8
	call sine_radians
	vmovss xmm1, dword ptr [rip + follow_camera_pose]
	vmaxss xmm5, xmm10, xmm0
	vxorps xmm0, xmm0, xmmword ptr [rbp - 96]
	vaddss xmm9, xmm1, dword ptr [r14 + 4]
	vmaxss xmm0, xmm10, xmm0
	vmulss xmm11, xmm9, xmm0
	vucomiss xmm11, dword ptr [rip + int_2403c8]
	jbe .L17bfa5
	vmovss xmm0, dword ptr [rip + first_person_data_2f406c]
	vmovss xmm1, dword ptr [rip + int_240778]
	vbroadcastss xmm3, dword ptr [rip + int_24091c]
	vcmpltss xmm2, xmm0, dword ptr [rip + int_24091c]
	vminss xmm1, xmm1, xmm0
	vblendvps xmm1, xmm1, xmm3, xmm2
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x21,0xb9,0x0d,0x1f,0x49,0x0c,0x00
.else
	.byte 0xc4,0xe2,0x21,0xb9,0x0d,0xa1,0x49,0x0c,0x00
.endif
	vsubss xmm10, xmm1, xmm0
.L17bfa5:
	vmovss xmm0, dword ptr [rip + first_person_int_2f409c]
	vmovaps xmm1, xmm5
	vucomiss xmm5, xmm0
	ja .L17bfe2
	vmovss xmm1, dword ptr [rip + int_2402cc]
	vucomiss xmm1, xmm6
	vmovaps xmm1, xmm5
	ja .L17bfe2
	vmovss xmm2, dword ptr [rip + int_2405d8]
	vmovaps xmm1, xmm5
	vmovaps xmm3, xmm7
	call approach_value_exponential
	vmovaps xmm1, xmm0
.L17bfe2:
	vsubss xmm0, xmm1, xmm5
	vmulss xmm0, xmm0, dword ptr [rip + int_23fff8]
	vxorps xmm2, xmm2, xmm2
	vmovss dword ptr [rip + first_person_int_2f409c], xmm1
	lea rdi, [rip + first_person_int_2f4098]
	vcmpltss xmm1, xmm2, xmm6
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x51,0xb9,0x05,0x91,0x46,0x0c,0x00
.else
	.byte 0xc4,0xe2,0x51,0xb9,0x05,0x13,0x47,0x0c,0x00
.endif
	vmulss xmm0, xmm9, xmm0
	vandps xmm0, xmm1, xmm0
	vmovss xmm1, dword ptr [rip + int_23ff68]
	call smooth_value_toward
	vmovss xmm7, dword ptr [rip + camera_subject_length]
	vmovss xmm3, dword ptr [rip + first_person_data_2f406c]
	vaddss xmm5, xmm7, dword ptr [rip + int_23ffe4]
	test r13b, r13b
	je .L17c103
	vmovss xmm0, dword ptr [r15 + 32]
	vucomiss xmm4, xmm0
	jbe .L17c103
	vmovss dword ptr [rbp - 100], xmm0
	vmovss xmm0, dword ptr [r15 + 12]
	vmovss dword ptr [rbp - 64], xmm7
	vmovss dword ptr [rbp - 48], xmm5
	vmovss dword ptr [rbp - 52], xmm3
	vmovss dword ptr [rbp - 56], xmm11
	vmovss dword ptr [rbp - 80], xmm10
	vmovss dword ptr [rbp - 44], xmm9
	vmovss dword ptr [rbp - 96], xmm8
	call arccosine_clamped
	vsubss xmm2, xmm0, dword ptr [rbp - 100]
	vucomiss xmm2, dword ptr [rip + first_person_int_23fe4c]
	jbe .L17c0db
	vmovss xmm3, dword ptr [rbp - 52]
	vmovss xmm5, dword ptr [rbp - 48]
	vmovss xmm6, dword ptr [rbp - 60]
	vmovss xmm8, dword ptr [rbp - 96]
	vmovss xmm9, dword ptr [rbp - 44]
	vmovss xmm10, dword ptr [rbp - 80]
	vmovss xmm11, dword ptr [rbp - 56]
	vmovss xmm7, dword ptr [rbp - 64]
	vxorps xmm0, xmm0, xmm0
	vucomiss xmm5, xmm3
	ja .L17c128
	vaddss xmm0, xmm2, dword ptr [rip + int_240090]
	vmovss xmm1, dword ptr [rip + int_24051c]
	jmp .L17c117
.L17c0db:
	vmovss xmm6, dword ptr [rbp - 60]
	vmovss xmm8, dword ptr [rbp - 96]
	vmovss xmm9, dword ptr [rbp - 44]
	vmovss xmm10, dword ptr [rbp - 80]
	vmovss xmm11, dword ptr [rbp - 56]
	vmovss xmm3, dword ptr [rbp - 52]
	vmovss xmm5, dword ptr [rbp - 48]
	vmovss xmm7, dword ptr [rbp - 64]
.L17c103:
	vmovss xmm0, dword ptr [rip + int_240090]
	vmovss xmm1, dword ptr [rip + int_2405fc]
	vsubss xmm0, xmm0, xmm2
.L17c117:
	vdivss xmm0, xmm0, dword ptr [rip + int_2408f8]
	call smoothstep_unit
	vmulss xmm0, xmm0, xmm1
.L17c128:
	vmovss xmm1, dword ptr [rip + int_23ffcc]
	vxorps xmm2, xmm2, xmm2
	lea rdi, [rip + first_person_int_2f40a0]
	vucomiss xmm6, xmm2
	setbe al
	test r13b, r13b
	sete cl
	call smooth_value_toward
	or cl, al
	vxorps xmm0, xmm0, xmm0
	jne .L17c1da
	vmovss xmm0, dword ptr [r15 + 28]
	vmovss dword ptr [rbp - 96], xmm8
	vmovss dword ptr [rbp - 44], xmm9
	vmovss dword ptr [rbp - 80], xmm10
	vmovss dword ptr [rbp - 56], xmm11
	vmovss dword ptr [rbp - 52], xmm3
	vmovss dword ptr [rbp - 48], xmm5
	vmovss dword ptr [rbp - 64], xmm7
	call arccosine_clamped
	vmulss xmm0, xmm0, dword ptr [rip + int_23ff28]
	vmovss xmm1, dword ptr [rip + first_person_int_23fde0]
	vbroadcastss xmm2, dword ptr [rip + first_person_int_2403a4]
	vmovss xmm7, dword ptr [rbp - 64]
	vmovss xmm5, dword ptr [rbp - 48]
	vmovss xmm3, dword ptr [rbp - 52]
	vmovss xmm11, dword ptr [rbp - 56]
	vmovss xmm10, dword ptr [rbp - 80]
	vmovss xmm9, dword ptr [rbp - 44]
	vmovss xmm8, dword ptr [rbp - 96]
	vminss xmm1, xmm1, xmm0
	vcmpltss xmm0, xmm0, dword ptr [rip + first_person_int_2403a4]
	vblendvps xmm0, xmm1, xmm2, xmm0
	vxorps xmm2, xmm2, xmm2
.L17c1da:
	vmovss xmm1, dword ptr [rip + int_23ff80]
	lea rdi, [rip + first_person_int_2f40a4]
	add r12, rbx
	call smooth_value_toward
	vaddss xmm0, xmm7, dword ptr [rip + int_240764]
	vmaxss xmm1, xmm2, xmm10
	test r13b, r13b
	je .L17c217
	vbroadcastss xmm4, dword ptr [rip + int_24070c]
	vcmpltss xmm2, xmm3, xmm5
	vblendvps xmm0, xmm0, xmm4, xmm2
.L17c217:
	vmovss xmm2, dword ptr [rip + int_24091c]
	movsx eax, word ptr [r12 + 14]
	vmovss xmm5, dword ptr [rip + int_2403c8]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x21,0xa9,0x15,0x56,0x7e,0x17,0x00
.else
	.byte 0xc4,0xe2,0x21,0xa9,0x15,0x60,0x7a,0x17,0x00
.endif
	vaddss xmm2, xmm1, xmm2
	vaddss xmm2, xmm2, dword ptr [rip + first_person_int_2f4098]
	vaddss xmm2, xmm2, dword ptr [rip + first_person_int_2f40a0]
	vaddss xmm2, xmm2, dword ptr [r14 + 8]
	vmaxss xmm4, xmm2, xmm0
	vcvtsi2ss xmm0, xmm15, eax
	vfmadd213ss xmm5, xmm0, dword ptr [r14 + 12]
	vmovss xmm2, dword ptr [rip + follow_camera_yaw_offset]
	vmovaps xmm0, xmm2
	call sine_radians
	vmovaps xmm3, xmm0
	vmovaps xmm0, xmm2
	call cosine_radians
	vmulss xmm7, xmm9, xmm0
	vmulss xmm6, xmm9, xmm3
	vfmsub231ss xmm7, xmm3, xmm5
	vmovss xmm3, dword ptr [rip + int_23fd1c]
	vfmadd231ss xmm6, xmm0, xmm5
	vmovaps xmm0, xmm1
	vmovaps xmm1, xmm9
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x39,0xa9,0x1d,0xc9,0x7d,0x17,0x00
.else
	.byte 0xc4,0xe2,0x39,0xa9,0x1d,0xd3,0x79,0x17,0x00
.endif
	call arctangent_of_pair
	vmovups xmm1, xmmword ptr [rip + first_person_data_2f4074]
	vsubss xmm0, xmm3, xmm0
	vmovups xmm3, xmmword ptr [r14]
	mov rax, qword ptr [rbp - 112]
	vinsertps xmm0, xmm1, xmm0, 16
	vmovsd xmm1, qword ptr [r14 + 16]
	vinsertps xmm1, xmm1, dword ptr [r14 + 24], 32
	vinsertps xmm0, xmm0, xmm2, 32
.if GAME_VERSION == 1002
	.byte 0xc4,0xe3,0x79,0x21,0x05,0xc0,0x7d,0x17,0x00,0x30
.else
	.byte 0xc4,0xe3,0x79,0x21,0x05,0xca,0x79,0x17,0x00,0x30
.endif
	vmovss dword ptr [rax], xmm6
	vmovss dword ptr [rax + 4], xmm7
	vmovss dword ptr [rax + 8], xmm4
	vmovsd xmm2, xmm1, xmm3
	vshufps xmm0, xmm0, xmm0, 54
	vshufps xmm1, xmm1, xmm2, 33
	vaddps xmm0, xmm0, xmm1
	vmovups xmmword ptr [rax + 12], xmm0
	add rsp, 72
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size update_camera_orientation, . - update_camera_orientation
.endif

// Unsure: adds head bob, sway and lean to the camera from speed.
.ifndef FROM_C_update_camera_shake_motion
	.section .text.update_camera_shake_motion,"ax",@progbits
	.globl update_camera_shake_motion
	.type update_camera_shake_motion,@function
update_camera_shake_motion:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 184
	vmovss xmm0, dword ptr [rdi]
	vmovss xmm1, dword ptr [rip + follow_camera_flat_speed]
	mov rbx, r8
	mov dword ptr [rbp - 48], ecx
	mov qword ptr [rbp - 152], rdx
	mov r15d, esi
	mov r13, rdi
	vmovss dword ptr [rbp - 52], xmm0
	vaddss xmm0, xmm0, dword ptr [rip + first_person_int_2f4120]
	vmovss dword ptr [rbp - 60], xmm1
	vmovss dword ptr [rip + first_person_int_2f4120], xmm0
	vmovss dword ptr [rbp - 56], xmm0
	vmovss xmm0, dword ptr [rip + first_person_data_2f40c8]
	vdivss xmm0, xmm0, dword ptr [rip + first_person_int_23fe50]
	vmovss dword ptr [rbp - 144], xmm0
	call absolute_value_camera
	vmovss xmm5, dword ptr [rip + int_23fd10]
	vmovss xmm2, dword ptr [rbp - 144]
	vmovaps xmm1, xmm0
	vbroadcastss xmm4, dword ptr [rip + int_23ffc8]
	vmovss xmm3, dword ptr [rip + camera_probe_info]
	vmovss xmm9, dword ptr [rip + int_240160]
	mov cl, byte ptr [rip + first_person_data_2f3fcc]
	test cl, cl
	setne dl
	vminss xmm0, xmm5, xmm2
	vcmpltss xmm2, xmm2, dword ptr [rip + int_23ffc8]
	vucomiss xmm9, xmm3
	seta al
	or al, dl
	vblendvps xmm0, xmm0, xmm4, xmm2
	vmovss xmm2, dword ptr [rip + first_person_data_2f40c4]
	vmovaps xmmword ptr [rbp - 144], xmm0
	vmovaps xmm0, xmm2
	call sine_radians
	vbroadcastss xmm7, dword ptr [rip + int_2402b4]
	vmovaps xmm4, xmm0
	vxorps xmm11, xmm0, xmm7
	vmovaps xmm0, xmm2
	call cosine_radians
	vmovss xmm13, dword ptr [rip + camera_subject_length]
	vmovaps xmm6, xmm0
	vmovaps xmmword ptr [rbp - 224], xmm4
	vmaxss xmm8, xmm13, dword ptr [rip + int_240054]
	vmovss dword ptr [rbp - 44], xmm13
	test al, al
	jne .L17c43d
	vmovss xmm10, dword ptr [rip + int_24024c]
	jmp .L17c44a
.L17c43d:
	vmovss xmm10, dword ptr [rip + first_person_int_240964]
	vmovaps xmm13, xmm8
.L17c44a:
	vmovss xmm0, dword ptr [rip + first_person_data_2f4074]
	vminss xmm12, xmm1, xmm5
	vmovss xmm15, dword ptr [rip + follow_camera_pose]
	vmovss xmm14, dword ptr [rip + first_person_data_2f406c]
	vinsertps xmm2, xmm11, xmm6, 28
	vmovaps xmmword ptr [rbp - 192], xmm11
	vmovss dword ptr [rbp - 64], xmm0
	vmovsd xmm0, qword ptr [rip + follow_camera_state]
	vmulps xmm1, xmm0, xmm0
	vmovshdup xmm1, xmm1
	vfmadd231ss xmm1, xmm0, xmm0
	vsqrtss xmm1, xmm1, xmm1
	vucomiss xmm1, dword ptr [rip + int_2403e8]
	vbroadcastss xmm1, xmm1
	vdivps xmm0, xmm0, xmm1
	seta dl
	vmovd xmm1, edx
	vpbroadcastb xmm1, xmm1
	vpslld xmm1, xmm1, 31
	vblendvps xmm0, xmm2, xmm0, xmm1
	vmovshdup xmm4, xmm0
	vmovaps xmmword ptr [rbp - 112], xmm0
	vxorps xmm0, xmm0, xmm7
	vmovaps xmm1, xmm4
	call arctangent_of_pair
	vmovss xmm7, dword ptr [rbp - 60]
	vmovss dword ptr [rip + follow_camera_yaw_offset], xmm0
	vaddss xmm0, xmm7, dword ptr [rip + int_2402e4]
	vdivss xmm0, xmm0, dword ptr [rip + int_23fe8c]
	call smoothstep_unit
	vmovss xmm1, dword ptr [rip + int_2405d8]
	lea rdi, [rip + first_person_int_2f4150]
	call smooth_value_toward
	vmovss xmm2, dword ptr [rip + int_2408c4]
	lea rdi, [rip + first_person_int_2f4148]
	vmovaps xmm0, xmm7
	vmovaps xmm1, xmm2
	call smooth_value_toward
	vmovss xmm0, dword ptr [rip + first_person_int_2f4150]
	vmovss xmm1, dword ptr [rip + int_240aec]
	lea rdi, [rip + first_person_int_2f414c]
	call smooth_value_toward
	vaddss xmm0, xmm13, dword ptr [rip + int_2407e0]
	vmovss xmm11, dword ptr [rbp - 52]
	vmaxss xmm14, xmm14, xmm0
	vminss xmm0, xmm10, xmm14
	vmovaps xmmword ptr [rbp - 128], xmm0
	cmp r15d, 1
	jne .L17c713
	vaddss xmm0, xmm7, dword ptr [rip + int_23fc0c]
	vucomiss xmm9, xmm3
	vdivss xmm0, xmm0, dword ptr [rip + int_23fd18]
	setbe r8b
	test cl, cl
	sete dil
	call smoothstep_unit
	vsubss xmm1, xmm5, xmm0
	vaddss xmm0, xmm7, dword ptr [rip + first_person_int_240b3c]
	vdivss xmm0, xmm0, dword ptr [rip + int_240670]
	vmovss dword ptr [rbp - 164], xmm1
	call smoothstep_unit
	vsubss xmm1, xmm5, xmm1
	vmovss dword ptr [rbp - 156], xmm0
	vxorps xmm3, xmm3, xmm3
	vxorps xmm9, xmm9, xmm9
	vmulss xmm13, xmm11, dword ptr [rip + int_23fd6c]
	vmovss xmm14, dword ptr [rip + int_23fd18]
	vmovss xmm15, dword ptr [rip + int_240764]
	lea r10, [rip + follow_camera_pose]
	lea r11, [rip + first_person_data_27cece]
	vmovaps xmmword ptr [rbp - 96], xmm3
	vmovss xmm3, dword ptr [rip + int_23fe1c]
	vsubss xmm0, xmm1, xmm0
	vminss xmm1, xmm5, xmm0
	vmovss xmm5, dword ptr [rip + int_240058]
	vcmpltss xmm0, xmm0, xmm9
	vandnps xmm0, xmm0, xmm1
	vmovss dword ptr [rbp - 160], xmm0
	vcmpless xmm3, xmm3, xmm7
	vcmpltss xmm1, xmm7, xmm5
	vucomiss xmm7, xmm5
	vandps xmm1, xmm3, xmm1
	vmovss xmm3, dword ptr [rip + int_24099c]
	vmovd ecx, xmm1
	vmovss xmm1, dword ptr [rip + int_24033c]
	setae dl
	vucomiss xmm1, xmm7
	seta sil
	and dil, r8b
	lea r8, [rip + first_person_data_27cee0]
	xor r9d, r9d
	xor dil, 1
	movzx edi, dil
	imul rdi, rdi, 24
	add r8, rdi
.L17c65e:
	cmp r9, 3
	je .L17c732
	mov edi, edx
	test r9, r9
	je .L17c679
	mov edi, ecx
	cmp r9d, 1
	je .L17c679
	mov edi, esi
.L17c679:
	vmovss xmm0, dword ptr [rbp + 4*r9 - 164]
	xor r12d, r12d
.L17c686:
	cmp r12, 4
	je .L17c6a9
	movsx r14d, word ptr [r8 + 2*r12]
	vcvtsi2ss xmm1, xmm6, r14d
	vfmadd213ss xmm1, xmm0, dword ptr [rbp + 4*r12 - 96]
	vmovss dword ptr [rbp + 4*r12 - 96], xmm1
	inc r12
	jmp .L17c686
.L17c6a9:
	vmovaps xmm0, xmm11
	test dil, 1
	jne .L17c6b7
	vmovaps xmm0, xmm13
.L17c6b7:
	lea rdi, [r10 + 4*r9 + 260]
	movzx r12d, byte ptr [r11 + 2*r9]
	vaddss xmm0, xmm0, dword ptr [rdi - 12]
	vminss xmm1, xmm14, xmm0
	vcmpltss xmm0, xmm0, xmm9
	vandnps xmm0, xmm0, xmm1
	vcvtsi2ss xmm1, xmm6, r12d
	movzx r12d, byte ptr [r11 + 2*r9 + 1]
	vmovss dword ptr [rdi - 12], xmm0
	vfnmadd213ss xmm1, xmm15, xmm0
	vcvtsi2ss xmm0, xmm6, r12d
	vmulss xmm0, xmm15, xmm0
	vdivss xmm0, xmm1, xmm0
	call smoothstep_unit
	vmovaps xmm1, xmm3
	call smooth_value_toward
	inc r9
	add r8, 8
	jmp .L17c65e
.L17c713:
	vmaxss xmm8, xmm15, dword ptr [rip + int_2405d4]
	vmovss xmm13, dword ptr [rbp - 56]
	mov r8d, dword ptr [rbp - 48]
	vxorps xmm0, xmm0, xmm0
	vmovss dword ptr [rbp - 68], xmm0
	jmp .L17c8bd
.L17c732:
	vmovss xmm1, dword ptr [rip + first_person_int_240ac0]
	vmulss xmm0, xmm1, dword ptr [rbp - 56]
	call sine_radians
	vmovaps xmm10, xmm6
	test al, al
	jne .L17c756
	vmovss xmm14, dword ptr [rip + int_23fd10]
	jmp .L17c75e
.L17c756:
	vmovss xmm14, dword ptr [rip + int_2403d4]
.L17c75e:
	vmulss xmm3, xmm12, dword ptr [rip + int_23ff74]
	vmovss xmm15, dword ptr [rip + int_2403c8]
	vmovss xmm13, dword ptr [rip + int_23fe24]
	vmulss xmm0, xmm0, dword ptr [rip + int_23fd1c]
	vmovaps xmm5, xmm12
	vmovss xmm7, dword ptr [rip + first_person_int_2f416c]
	vmovss xmm9, dword ptr [rip + first_person_int_2f4174]
	mov r8d, dword ptr [rbp - 48]
	vmovaps xmm6, xmm5
	vfmadd231ss xmm3, xmm15, dword ptr [rbp - 96]
	vmaxss xmm12, xmm13, xmm3
	vmovss xmm3, dword ptr [rip + first_person_int_2f4170]
	vmulss xmm0, xmm0, xmm3
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x41,0xb9,0x05,0x8f,0x35,0x0c,0x00
.else
	.byte 0xc4,0xe2,0x41,0xb9,0x05,0x19,0x36,0x0c,0x00
.endif
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x31,0xb9,0x05,0x8a,0x40,0x0c,0x00
.else
	.byte 0xc4,0xe2,0x31,0xb9,0x05,0x0c,0x41,0x0c,0x00
.endif
	vfmadd213ss xmm0, xmm14, xmm12
	vmulss xmm12, xmm5, dword ptr [rip + int_2408d4]
	vmovss xmm5, dword ptr [rbp - 44]
	vfmadd231ss xmm12, xmm15, dword ptr [rbp - 92]
	vmulss xmm15, xmm3, dword ptr [rip + int_2402c0]
.if GAME_VERSION == 1002
	.byte 0xc4,0x62,0x41,0xb9,0x3d,0x8d,0x3f,0x0c,0x00
.else
	.byte 0xc4,0x62,0x41,0xb9,0x3d,0x0f,0x40,0x0c,0x00
.endif
	vaddss xmm12, xmm12, dword ptr [rip + first_person_data_2f406c]
.if GAME_VERSION == 1002
	.byte 0xc4,0x62,0x31,0xb9,0x3d,0x20,0x3f,0x0c,0x00
.else
	.byte 0xc4,0x62,0x31,0xb9,0x3d,0xa2,0x3f,0x0c,0x00
.endif
	vaddss xmm12, xmm12, dword ptr [rip + int_2403f8]
	vfmadd213ss xmm15, xmm14, xmm12
	vaddss xmm14, xmm5, dword ptr [rip + int_240568]
	jne .L17c81a
	vxorps xmm8, xmm8, xmm8
	jmp .L17c822
.L17c81a:
	vaddss xmm8, xmm8, dword ptr [rip + int_2400cc]
.L17c822:
	vmaxss xmm8, xmm14, xmm8
	vmovss xmm12, dword ptr [rip + int_23ffcc]
	vmaxss xmm14, xmm15, xmm8
	vmaxss xmm8, xmm0, xmm13
	vmovaps xmm0, xmmword ptr [rbp - 128]
	vmovss xmm13, dword ptr [rbp - 56]
	vfmadd213ss xmm12, xmm7, dword ptr [rbp - 88]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x11,0xa9,0x0d,0xee,0x3f,0x0c,0x00
.else
	.byte 0xc4,0xe2,0x11,0xa9,0x0d,0x70,0x40,0x0c,0x00
.endif
	vminss xmm0, xmm0, xmm14
	vmovaps xmmword ptr [rbp - 128], xmm0
	vmovss xmm0, dword ptr [rbp - 84]
	vaddss xmm0, xmm0, dword ptr [rip + int_240a0c]
	vmovss dword ptr [rbp - 68], xmm0
	vmovaps xmm0, xmm1
	call sine_radians
	vmulss xmm0, xmm0, dword ptr [rip + int_23fd78]
	vmovss xmm7, dword ptr [rbp - 60]
	vfmadd213ss xmm3, xmm0, xmm12
	vaddss xmm0, xmm7, dword ptr [rip + int_24035c]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x31,0xb9,0x1d,0xa2,0x3a,0x0c,0x00
.else
	.byte 0xc4,0xe2,0x31,0xb9,0x1d,0x28,0x3b,0x0c,0x00
.endif
	vmulss xmm0, xmm0, dword ptr [rip + int_240340]
	call smoothstep_unit
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x61,0x99,0x05,0x60,0x35,0x0c,0x00
.else
	.byte 0xc4,0xe2,0x61,0x99,0x05,0xe6,0x35,0x0c,0x00
.endif
	vmovaps xmm12, xmm6
	vmovaps xmm6, xmm10
	vmovss dword ptr [rbp - 64], xmm0
.L17c8bd:
	vmovss xmm1, dword ptr [rip + int_2403d4]
	xor eax, eax
	vmovaps xmm10, xmmword ptr [rbp - 144]
	cmp r15d, 2
	lea rcx, [rip + first_person_data_243950]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x19,0xa9,0x0d,0x85,0x3c,0x0c,0x00
.else
	.byte 0xc4,0xe2,0x19,0xa9,0x0d,0x0b,0x3d,0x0c,0x00
.endif
	sete al
	vmulss xmm0, xmm10, dword ptr [rcx + 4*rax]
	vmulss xmm15, xmm1, xmm0
	jne .L17c9bd
	vmovss xmm1, dword ptr [rip + first_person_int_2f4150]
	vmulss xmm0, xmm13, dword ptr [rip + first_person_int_240008]
	vmulss xmm3, xmm1, dword ptr [rip + int_24035c]
	vfnmadd231ss xmm3, xmm8, xmm2
	call sine_radians
	vmovss xmm7, dword ptr [rip + int_2408c0]
	vmulss xmm0, xmm0, dword ptr [rip + int_240680]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x71,0xa9,0x3d,0xec,0x3f,0x0c,0x00
.else
	.byte 0xc4,0xe2,0x71,0xa9,0x3d,0x6e,0x40,0x0c,0x00
.endif
	vfmadd213ss xmm7, xmm0, xmm3
	vmulss xmm0, xmm8, dword ptr [rip + int_23fd1c]
	vbroadcastss xmm3, dword ptr [rip + int_2402b4]
	vmovss xmm8, dword ptr [rip + int_23fd18]
	vxorps xmm3, xmm0, xmm3
	vcmpltss xmm0, xmm8, xmm0
	vbroadcastss xmm8, dword ptr [rip + int_240770]
	vblendvps xmm0, xmm8, xmm3, xmm0
	vmovss xmm3, dword ptr [rip + int_23ffcc]
	vminss xmm8, xmm7, xmm0
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x71,0xa9,0x1d,0xc5,0x36,0x0c,0x00
.else
	.byte 0xc4,0xe2,0x71,0xa9,0x1d,0x4b,0x37,0x0c,0x00
.endif
	vmovss xmm1, dword ptr [rip + int_24005c]
	vmovss xmm0, dword ptr [rip + int_240190]
	vfmadd213ss xmm0, xmm13, xmm1
	call sine_radians
	vfmadd213ss xmm0, xmm1, xmm3
	vmovss xmm1, dword ptr [rip + first_person_int_2406e0]
	vmovss xmm3, dword ptr [rip + first_person_data_2f406c]
	vmovss xmm14, dword ptr [rbp - 44]
	vaddss xmm9, xmm15, xmm0
	vmovaps xmm15, xmmword ptr [rbp - 112]
	jmp .L17cba3
.L17c9bd:
	vmulss xmm0, xmm13, dword ptr [rip + int_240af8]
	vsubss xmm7, xmm7, dword ptr [rip + first_person_int_2f4148]
	vmovaps xmmword ptr [rbp - 208], xmm6
	vmovss xmm6, dword ptr [rip + first_person_int_2f414c]
	vmovaps xmm5, xmm12
	call sine_radians
	vmovaps xmm1, xmm0
	vmovss xmm0, dword ptr [rip + first_person_int_24089c]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x11,0xa9,0x05,0xe1,0x35,0x0c,0x00
.else
	.byte 0xc4,0xe2,0x11,0xa9,0x05,0x67,0x36,0x0c,0x00
.endif
	call sine_radians
	vmovaps xmm2, xmm0
	vmulss xmm0, xmm13, dword ptr [rip + int_23fc5c]
	call sine_radians
	vmovaps xmm3, xmm0
	vmulss xmm0, xmm13, dword ptr [rip + int_240364]
	call sine_radians
	vaddss xmm8, xmm8, dword ptr [rip + int_240034]
	vbroadcastss xmm9, dword ptr [rip + int_2402b4]
	vmulss xmm7, xmm7, dword ptr [rip + int_2402c0]
	vbroadcastss xmm12, dword ptr [rip + first_person_int_240638]
	vxorps xmm8, xmm8, xmm9
	vmovss xmm9, dword ptr [rip + int_23fc98]
	vminss xmm9, xmm9, xmm7
	vcmpltss xmm7, xmm7, dword ptr [rip + first_person_int_240638]
	vblendvps xmm7, xmm9, xmm12, xmm7
	vmovss xmm9, dword ptr [rip + int_240070]
	vmovss xmm12, dword ptr [rip + int_2403e8]
	vsubss xmm8, xmm8, xmm7
	vmovss xmm7, dword ptr [rip + int_2407e0]
	vfmadd213ss xmm12, xmm6, xmm9
.if GAME_VERSION == 1002
	.byte 0xc4,0x62,0x49,0xb9,0x0d,0x3e,0x36,0x0c,0x00
.else
	.byte 0xc4,0x62,0x49,0xb9,0x0d,0xc4,0x36,0x0c,0x00
.endif
	vfmadd213ss xmm7, xmm6, xmm14
	vfmadd213ss xmm12, xmm1, xmm7
.if GAME_VERSION == 1002
	.byte 0xc4,0x62,0x69,0xb9,0x25,0xc3,0x3d,0x0c,0x00
.else
	.byte 0xc4,0x62,0x69,0xb9,0x25,0x45,0x3e,0x0c,0x00
.endif
	vaddss xmm2, xmm14, dword ptr [rip + int_240568]
	vmovaps xmm7, xmmword ptr [rbp - 128]
	vmaxss xmm2, xmm2, dword ptr [rip + int_2407dc]
.if GAME_VERSION == 1002
	.byte 0xc4,0x62,0x61,0xb9,0x25,0xa5,0x3c,0x0c,0x00
.else
	.byte 0xc4,0x62,0x61,0xb9,0x25,0x27,0x3d,0x0c,0x00
.endif
	vfmadd213ss xmm9, xmm0, xmm15
	vmaxss xmm1, xmm12, xmm7
	vminss xmm3, xmm1, xmm2
	vmovss xmm1, dword ptr [rip + int_2403c8]
	vmovss xmm2, dword ptr [rip + first_person_int_2401a0]
	cmp r15d, 1
	jne .L17cb88
	vmovaps xmm6, xmm7
	vmovss xmm0, dword ptr [rip + first_person_int_2f4150]
	vmovss xmm7, dword ptr [rip + int_24091c]
	vmulss xmm12, xmm10, dword ptr [rip + int_240680]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x79,0xa9,0x3d,0xb5,0x3d,0x0c,0x00
.else
	.byte 0xc4,0xe2,0x79,0xa9,0x3d,0x37,0x3e,0x0c,0x00
.endif
	vmulss xmm0, xmm13, dword ptr [rip + first_person_int_240284]
	call sine_radians
	vmulss xmm0, xmm0, dword ptr [rip + int_240034]
	vmulss xmm0, xmm7, xmm0
	vfmadd231ss xmm0, xmm5, xmm12
	vmovaps xmm12, xmm5
	vaddss xmm9, xmm9, xmm0
	vmovss xmm0, dword ptr [rip + first_person_int_2405b0]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x11,0xa9,0x05,0xda,0x31,0x0c,0x00
.else
	.byte 0xc4,0xe2,0x11,0xa9,0x05,0x64,0x32,0x0c,0x00
.endif
	call sine_radians
	vmulss xmm0, xmm0, dword ptr [rip + int_23ff64]
	vmovss xmm11, dword ptr [rbp - 52]
	vfmadd213ss xmm0, xmm7, xmm3
	vaddss xmm3, xmm14, dword ptr [rip + int_2402cc]
	vmaxss xmm3, xmm3, dword ptr [rip + int_2404e4]
	vminss xmm3, xmm3, xmm0
	vcmpltss xmm0, xmm0, xmm6
	vblendvps xmm3, xmm3, xmm6, xmm0
	vsubss xmm0, xmm3, xmm14
.if GAME_VERSION == 1002
	.byte 0xc4,0x62,0x79,0xb9,0x05,0x12,0x3d,0x0c,0x00
.else
	.byte 0xc4,0x62,0x79,0xb9,0x05,0x94,0x3d,0x0c,0x00
.endif
	jmp .L17cb91
.L17cb88:
	vmovss xmm11, dword ptr [rbp - 52]
	vmovaps xmm12, xmm5
.L17cb91:
	vmovss xmm14, dword ptr [rbp - 44]
	vmovaps xmm15, xmmword ptr [rbp - 112]
	vmovaps xmm6, xmmword ptr [rbp - 208]
.L17cba3:
	mov eax, r15d
	lea rcx, [rip + first_person_data_27ce10]
	shl rax, 4
	movsx edx, word ptr [rax + rcx + 8]
	vcvtsi2ss xmm0, xmm4, edx
	vmulss xmm10, xmm1, xmm0
	test r8d, r8d
	je .L17cbe3
	vmovlps qword ptr [rip + first_person_long_2f4124], xmm15
	vmovss dword ptr [rip + first_person_int_2f412c], xmm8
	vmovss dword ptr [rip + first_person_int_2f4130], xmm9
	vmovss dword ptr [rip + first_person_int_2f4134], xmm3
.L17cbe3:
	lea rdi, [rip + first_person_long_2f4124]
	vmovaps xmm0, xmm15
	vmovaps xmm1, xmm2
	call smooth_value_toward
	lea rdi, [rip + first_person_data_2f4128]
	vmovaps xmm0, xmm4
	vmovaps xmm1, xmm2
	call smooth_value_toward
	vmovss xmm2, dword ptr [rip + first_person_long_2f4124]
	vmovss xmm7, dword ptr [rip + first_person_data_2f4128]
	lea rdi, [rip + first_person_int_2f412c]
	vmovaps xmm0, xmm8
	vmovaps xmm1, xmm10
	call smooth_value_toward
	lea rdi, [rip + first_person_int_2f4130]
	vmovaps xmm0, xmm9
	vmovaps xmm1, xmm10
	call smooth_value_toward
	vmovss xmm1, dword ptr [rip + int_2406d0]
	lea rdi, [rip + first_person_int_2f4134]
	vmovaps xmm0, xmm3
	call smooth_value_toward
	vmulss xmm0, xmm7, xmm7
	vbroadcastss xmm9, dword ptr [rip + int_2402b4]
	vmovss xmm1, dword ptr [rip + first_person_int_2f4130]
	vmovsd xmm8, qword ptr [rip + first_person_long_2f4124]
	vbroadcastss xmm7, dword ptr [rip + first_person_int_2f412c]
	vfmadd231ss xmm0, xmm2, xmm2
	vsqrtss xmm0, xmm0, xmm0
	vxorps xmm2, xmm9, xmm1
	vinsertps xmm1, xmm1, xmm2, 28
	vshufps xmm2, xmm8, xmm8, 225
	vmulps xmm1, xmm2, xmm1
	vfmadd231ps xmm1, xmm7, xmm8
	vmaxss xmm0, xmm0, dword ptr [rip + int_2403e8]
	vbroadcastss xmm2, xmm0
	cmp r15d, 2
	je .L17cd1a
	vmovss xmm0, dword ptr [rip + follow_camera_speed_blend]
	vmovss xmm8, dword ptr [rip + int_240568]
	vbroadcastss xmm10, dword ptr [rip + int_23fc9c]
	vmovss xmm3, dword ptr [rip + first_person_int_2f4134]
	vminss xmm8, xmm8, xmm0
	vcmpltss xmm0, xmm0, dword ptr [rip + int_23fc9c]
	vblendvps xmm0, xmm8, xmm10, xmm0
	call sine_radians
	vmulss xmm0, xmm7, xmm0
	vmulss xmm0, xmm0, dword ptr [rip + int_240980]
	vmovss xmm7, dword ptr [rip + int_240034]
	vxorps xmm8, xmm8, xmm8
	vminss xmm7, xmm7, xmm0
	vcmpltss xmm0, xmm0, xmm8
	vandnps xmm0, xmm0, xmm7
	vaddss xmm3, xmm3, xmm0
.L17cd1a:
	vdivps xmm8, xmm1, xmm2
	test r8d, r8d
	je .L17cd3a
	vmovlps qword ptr [rip + first_person_long_2f4138], xmm8
	vmovss dword ptr [rip + first_person_int_2f4140], xmm3
	and dword ptr [rip + first_person_int_2f4144], 0
.L17cd3a:
	vmovss xmm5, dword ptr [rbp - 60]
	cmp r15d, 2
	jne .L17cd8c
	vmovlps qword ptr [rip + first_person_long_2f4138], xmm8
	vmovss xmm1, dword ptr [rip + first_person_int_2401a4]
	vbroadcastss xmm2, dword ptr [rip + first_person_int_2409d8]
	vmovss xmm0, dword ptr [rip + first_person_int_2f4140]
	vsubss xmm0, xmm0, dword ptr [r13 + 24]
	vminss xmm1, xmm1, xmm0
	vcmpltss xmm0, xmm0, dword ptr [rip + first_person_int_2409d8]
	vblendvps xmm0, xmm1, xmm2, xmm0
	vmovss dword ptr [rip + first_person_int_2f4140], xmm0
	jmp .L17ce95
.L17cd8c:
	vmovss xmm0, dword ptr [r13 + 24]
	vmovss xmm1, dword ptr [rip + int_24033c]
	xor edx, edx
	cmp r15d, 1
	lea rdi, [rip + first_person_int_2f4144]
	sete dl
	vdivss xmm0, xmm0, xmm11
	call smooth_value_toward
	vmovss xmm2, dword ptr [rip + int_23fd48]
	lea rdi, [rip + first_person_long_2f4138]
	vmovaps xmm0, xmm8
	vmovaps xmm1, xmm2
	call smooth_value_toward
	vmovshdup xmm0, xmm8
	lea rdi, [rip + first_person_data_2f413c]
	vmovaps xmm1, xmm2
	call smooth_value_toward
	vmovss xmm0, dword ptr [rip + first_person_int_2f4144]
	vmovss xmm2, dword ptr [rip + int_2406d0]
	vmovaps xmm1, xmm3
	vmovaps xmm3, xmm11
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x21,0xa9,0x05,0x3a,0x73,0x17,0x00
.else
	.byte 0xc4,0xe2,0x21,0xa9,0x05,0x44,0x6f,0x17,0x00
.endif
	vsubss xmm0, xmm0, dword ptr [r13 + 24]
	call approach_value_exponential
	vmovss dword ptr [rip + first_person_int_2f4140], xmm0
	vmulss xmm0, xmm0, dword ptr [rip + int_2408c0]
	lea rsi, [rip + first_person_data_243ca8]
	vmovss xmm1, dword ptr [rsi + 4*rdx]
	vmovsd xmm8, qword ptr [rip + first_person_long_2f4138]
	vmaxss xmm3, xmm1, xmm0
	vmovshdup xmm0, xmm8
	vmulss xmm0, xmm6, xmm0
	vfmadd231ss xmm0, xmm8, dword ptr [rbp - 192]
	vxorps xmm1, xmm9, xmm3
	vucomiss xmm0, xmm1
	jbe .L17ce95
	vmulss xmm0, xmm3, dword ptr [rbp - 224]
	vmovss xmm2, dword ptr [rip + int_23ff80]
	lea rdi, [rip + first_person_long_2f4138]
	vmovaps xmm1, xmm2
	call smooth_value_toward
	vxorps xmm0, xmm9, xmm6
	lea rdi, [rip + first_person_data_2f413c]
	vmovaps xmm1, xmm2
	vmulss xmm0, xmm3, xmm0
	call smooth_value_toward
	vmovsd xmm8, qword ptr [rip + first_person_long_2f4138]
.L17ce95:
	vmovshdup xmm0, xmm8
	vminss xmm3, xmm5, dword ptr [rip + int_2405ec]
	vmulss xmm1, xmm0, xmm0
	vfmadd231ss xmm1, xmm8, xmm8
	vsqrtss xmm2, xmm1, xmm1
	cmp r15d, 2
	jne .L17cec8
	vmovss xmm1, dword ptr [rip + int_23fde4]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x61,0xa9,0x0d,0x16,0x3a,0x0c,0x00
.else
	.byte 0xc4,0xe2,0x61,0xa9,0x0d,0x98,0x3a,0x0c,0x00
.endif
	jmp .L17ceee
.L17cec8:
	vmovss xmm1, dword ptr [rip + int_240360]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x61,0xa9,0x0d,0x67,0x31,0x0c,0x00
.else
	.byte 0xc4,0xe2,0x61,0xa9,0x0d,0xed,0x31,0x0c,0x00
.endif
	vmovss xmm3, dword ptr [rip + int_23ffcc]
	vcmpltss xmm6, xmm2, xmm3
	vandps xmm3, xmm6, xmm3
	vaddss xmm1, xmm1, xmm3
.L17ceee:
	vmulss xmm6, xmm14, dword ptr [rip + int_23ff64]
	vmovaps xmm7, xmm1
	vfmsub213ss xmm4, xmm1, xmm0
	vfmsub213ss xmm7, xmm15, xmm8
	vmovaps xmm1, xmm4
	vxorps xmm0, xmm9, xmm7
	call arctangent_of_pair
	vmovss xmm5, dword ptr [rip + first_person_int_2f4140]
	vmovaps xmm8, xmm0
	cmp r15d, 2
	jne .L17cf3b
	add rcx, rax
	movsx eax, word ptr [rcx + 4]
	vcvtsi2ss xmm0, xmm13, eax
	vmulss xmm7, xmm0, dword ptr [rip + first_person_int_240314]
	jmp .L17cff9
.L17cf3b:
	vsubss xmm0, xmm6, xmm5
	vmovaps xmm1, xmm2
	call arctangent_of_pair
	vmovaps xmm3, xmm0
	vmovss xmm0, dword ptr [rip + int_2408c0]
	vmulss xmm1, xmm4, xmm4
	vfmadd213ss xmm7, xmm7, xmm1
	vsubss xmm0, xmm0, xmm5
	vsqrtss xmm1, xmm7, xmm7
	call arctangent_of_pair
	vcmpltss xmm1, xmm2, dword ptr [rip + int_23ffcc]
	vbroadcastss xmm4, dword ptr [rip + first_person_int_2404b4]
	vbroadcastss xmm7, dword ptr [rip + int_23fe54]
	vblendvps xmm1, xmm7, xmm4, xmm1
	vmovss xmm4, dword ptr [rip + first_person_int_2403a4]
	vbroadcastss xmm7, dword ptr [rip + first_person_int_24082c]
	vminss xmm4, xmm4, xmm0
	vcmpltss xmm0, xmm0, xmm1
	vblendvps xmm0, xmm4, xmm1, xmm0
	vmovss xmm1, dword ptr [rip + int_24066c]
	vbroadcastss xmm4, dword ptr [rip + first_person_int_2406e4]
	vucomiss xmm1, xmm2
	vcmpltss xmm1, xmm2, xmm1
	vblendvps xmm1, xmm7, xmm4, xmm1
	ja .L17cfd7
	vmovss xmm4, dword ptr [rip + first_person_int_2409d4]
	jmp .L17cfdf
.L17cfd7:
	vmovss xmm4, dword ptr [rip + first_person_int_2406e8]
.L17cfdf:
	vaddss xmm1, xmm3, xmm1
	vmaxss xmm1, xmm1, xmm4
	vminss xmm7, xmm0, xmm1
	vmovss xmm1, dword ptr [rbp - 68]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x71,0xb9,0x3d,0x6f,0x3a,0x0c,0x00
.else
	.byte 0xc4,0xe2,0x71,0xb9,0x3d,0xf1,0x3a,0x0c,0x00
.endif
.L17cff9:
	vsubss xmm0, xmm5, xmm6
	vmulss xmm0, xmm0, xmm0
	vfmadd213ss xmm2, xmm2, xmm0
	vsqrtss xmm0, xmm2, xmm2
	cmp r15d, 2
	jne .L17d085
	vaddss xmm0, xmm0, dword ptr [rip + first_person_int_240a50]
	vmovss xmm1, dword ptr [rip + int_23fc10]
	vxorps xmm2, xmm2, xmm2
	vmulss xmm0, xmm0, dword ptr [rip + int_24070c]
	vminss xmm1, xmm1, xmm0
	vcmpltss xmm0, xmm0, xmm2
	vbroadcastss xmm2, dword ptr [rip + int_2403cc]
	vandnps xmm0, xmm0, xmm1
	vmovss xmm1, dword ptr [rbp - 64]
	vsubss xmm0, xmm1, xmm0
	vmovss xmm1, dword ptr [rip + first_person_int_2f4150]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x79,0x99,0x0d,0x08,0x3a,0x0c,0x00
.else
	.byte 0xc4,0xe2,0x79,0x99,0x0d,0x8a,0x3a,0x0c,0x00
.endif
	vmovss xmm0, dword ptr [rip + int_23fe98]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x19,0xb9,0x0d,0xef,0x34,0x0c,0x00
.else
	.byte 0xc4,0xe2,0x19,0xb9,0x0d,0x75,0x35,0x0c,0x00
.endif
	vminss xmm0, xmm0, xmm1
	vcmpltss xmm1, xmm1, dword ptr [rip + int_2403cc]
	vblendvps xmm4, xmm0, xmm2, xmm1
	jmp .L17d1dc
.L17d085:
	vmovss dword ptr [rbp - 192], xmm0
	vmovss xmm0, dword ptr [rip + first_person_data_2f40c8]
	vmovss dword ptr [rbp - 44], xmm12
	vmovss dword ptr [rbp - 128], xmm8
	vmovss dword ptr [rbp - 112], xmm7
	call absolute_value_camera
	vdivss xmm2, xmm0, dword ptr [rip + int_240a68]
	vmovss xmm7, dword ptr [rbp - 112]
	vmovss xmm8, dword ptr [rbp - 128]
	vmovss xmm12, dword ptr [rbp - 44]
	vmovss xmm11, dword ptr [rbp - 52]
	vmovss xmm13, dword ptr [rbp - 56]
	mov r8d, dword ptr [rbp - 48]
	vaddss xmm0, xmm2, dword ptr [rip + first_person_int_23fde8]
	vdivss xmm0, xmm0, dword ptr [rip + int_24014c]
	call smoothstep_unit
	vmovss xmm3, dword ptr [rip + int_24035c]
	vmovaps xmm1, xmm0
	vaddss xmm0, xmm2, xmm3
	vdivss xmm0, xmm0, dword ptr [rip + int_240670]
	call smoothstep_unit
	vmovaps xmm2, xmm0
	vaddss xmm0, xmm3, dword ptr [rbp - 60]
	vmulss xmm0, xmm0, dword ptr [rip + int_240340]
	call smoothstep_unit
	vmovss xmm4, dword ptr [rip + int_23fd10]
	vsubss xmm3, xmm4, xmm2
	vmulss xmm0, xmm0, xmm3
	vmovss xmm3, dword ptr [rbp - 64]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x79,0xb9,0x1d,0x98,0x2e,0x0c,0x00
.else
	.byte 0xc4,0xe2,0x79,0xb9,0x1d,0x1e,0x2f,0x0c,0x00
.endif
	vsubss xmm0, xmm4, xmm1
	vmaxss xmm1, xmm1, dword ptr [rip + camera_shake_impact_amount]
	vmovss xmm4, dword ptr [rbp - 192]
	vmulss xmm0, xmm2, xmm0
	vmovss xmm2, dword ptr [rip + int_23fe10]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x61,0x99,0x05,0x5f,0x31,0x0c,0x00
.else
	.byte 0xc4,0xe2,0x61,0x99,0x05,0xe5,0x31,0x0c,0x00
.endif
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x79,0x99,0x0d,0x06,0x35,0x0c,0x00
.else
	.byte 0xc4,0xe2,0x79,0x99,0x0d,0x88,0x35,0x0c,0x00
.endif
	vaddss xmm0, xmm4, dword ptr [rip + first_person_int_240a50]
	vxorps xmm3, xmm3, xmm3
	vmulss xmm0, xmm0, dword ptr [rip + int_240afc]
	vminss xmm2, xmm2, xmm0
	vcmpltss xmm0, xmm0, xmm3
	vandnps xmm0, xmm0, xmm2
	vmovss xmm2, dword ptr [rip + int_2405d4]
	vsubss xmm0, xmm1, xmm0
	vmovss xmm1, dword ptr [rip + int_240a0c]
	vsubss xmm1, xmm1, xmm4
	vmulss xmm1, xmm1, dword ptr [rip + int_2407e0]
	vminss xmm2, xmm2, xmm1
	vcmpltss xmm1, xmm1, xmm3
	vandnps xmm1, xmm1, xmm2
	vbroadcastss xmm2, dword ptr [rip + int_23ff84]
	vaddss xmm0, xmm1, xmm0
	vmovss xmm1, dword ptr [rip + first_person_int_23fdec]
	vminss xmm1, xmm1, xmm0
	vcmpltss xmm0, xmm0, dword ptr [rip + int_23ff84]
	vblendvps xmm4, xmm1, xmm2, xmm0
.L17d1dc:
	mov rdx, qword ptr [rbp - 152]
	test r8d, r8d
	je .L17d1fe
	vmovaps xmm6, xmm8
	vmovss dword ptr [rip + first_person_data_2f4158], xmm7
	vmovss dword ptr [rip + first_person_int_2f415c], xmm4
	jmp .L17d206
.L17d1fe:
	vmovss xmm6, dword ptr [rip + first_person_long_2f4154]
.L17d206:
	vsubss xmm0, xmm8, xmm6
	xor eax, eax
	cmp r15d, 2
	sete al
	call wrap_angle_signed
	lea rcx, [rip + first_person_data_244030]
	vmovaps xmm1, xmm0
	vxorps xmm0, xmm0, xmm0
	vmovaps xmm3, xmm11
	vxorps xmm5, xmm5, xmm5
	vmovss xmm2, dword ptr [rcx + 4*rax]
	call approach_value_exponential
	vaddss xmm0, xmm6, xmm0
	call wrap_angle_signed
	vmovss xmm1, dword ptr [rip + first_person_int_240a7c]
	vmovss dword ptr [rip + first_person_long_2f4154], xmm0
	lea rdi, [rip + first_person_data_2f4158]
	vmovaps xmm0, xmm7
	call smooth_value_toward
	vmovss xmm1, dword ptr [rip + int_23fd48]
	lea rdi, [rip + first_person_int_2f415c]
	vmovaps xmm0, xmm4
	call smooth_value_toward
	cmp r15d, 2
	jne .L17d296
	vmovss xmm3, dword ptr [rip + int_23ff80]
	vmovss xmm0, dword ptr [rip + int_23fd9c]
	vxorps xmm1, xmm1, xmm1
	jmp .L17d2b0
.L17d296:
	vmovss xmm5, dword ptr [rdx + 8]
	vmovss xmm1, dword ptr [rdx + 16]
	vmovss xmm3, dword ptr [rip + int_2405d4]
	vmovss xmm0, dword ptr [rip + first_person_int_23fe58]
.L17d2b0:
	vmovaps xmm6, xmmword ptr [rbp - 144]
	vmovsd xmm2, qword ptr [rip + first_person_long_2f4138]
	vmovss xmm4, dword ptr [rip + first_person_int_2f4140]
	vmovss xmm7, dword ptr [rdx + 20]
	vmulss xmm0, xmm13, xmm0
	vmulss xmm6, xmm12, xmm6
	vmulss xmm6, xmm6, xmm3
	vmovss xmm3, dword ptr [rip + int_240a68]
	vfnmadd213ss xmm6, xmm3, dword ptr [rdx + 24]
	call sine_radians
	cmp r15d, 2
	je .L17d315
	vmovss xmm8, dword ptr [rip + first_person_int_2f414c]
	vmovss xmm9, dword ptr [rip + int_240778]
.if GAME_VERSION == 1002
	.byte 0xc4,0x62,0x39,0xa9,0x0d,0x2d,0x2d,0x0c,0x00
.else
	.byte 0xc4,0x62,0x39,0xa9,0x0d,0xb3,0x2d,0x0c,0x00
.endif
	vmulss xmm8, xmm9, dword ptr [rip + int_240160]
	jmp .L17d31d
.L17d315:
	vmovss xmm8, dword ptr [rip + int_24091c]
.L17d31d:
	vmulss xmm0, xmm8, xmm0
	vaddss xmm4, xmm4, xmm5
	vmovsd xmm5, qword ptr [rip + first_person_long_2f4154]
	vinsertps xmm1, xmm7, xmm1, 16
	vfmadd213ss xmm3, xmm0, xmm6
	vmovss xmm0, dword ptr [rip + first_person_int_2f415c]
	vaddss xmm0, xmm0, dword ptr [rdx]
	vmovlps qword ptr [rbx], xmm2
	vmovss dword ptr [rbx + 8], xmm4
	vaddps xmm1, xmm1, xmm5
	vmovlps qword ptr [rbx + 12], xmm1
	vmovss dword ptr [rbx + 20], xmm3
	vmovss dword ptr [rbx + 24], xmm0
	add rsp, 184
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size update_camera_shake_motion, . - update_camera_shake_motion
.endif

// Eases the camera offset and angles toward new targets.
.ifndef FROM_C_smooth_camera_offsets
	.section .text.smooth_camera_offsets,"ax",@progbits
	.globl smooth_camera_offsets
	.type smooth_camera_offsets,@function
smooth_camera_offsets:
	push rbp
	mov rbp, rsp
	sub rsp, 16
	vmovaps xmm3, xmm0
	vmovaps xmm0, xmm1
	vmovaps xmm4, xmm1
	call sine_radians
	vmovaps xmm1, xmm0
	vmovaps xmm0, xmm4
	call cosine_radians
	vmovss xmm4, dword ptr [rsi]
	vmovss xmm6, dword ptr [rsi + 4]
	xor eax, eax
	vmulss xmm5, xmm1, xmm4
	vmulss xmm4, xmm0, xmm4
	vfmadd231ss xmm5, xmm0, xmm6
	vfmsub231ss xmm4, xmm1, xmm6
	vmovss dword ptr [rbp - 12], xmm5
	vmovss dword ptr [rbp - 8], xmm4
	vmovss xmm6, dword ptr [rsi + 8]
	vmovss dword ptr [rbp - 4], xmm6
	vmovss xmm7, dword ptr [rdx]
	vmovss xmm6, dword ptr [rdx + 4]
.L17d3d2:
	cmp rax, 3
	je .L17d3f7
	vmovss xmm8, dword ptr [rbp + 4*rax - 12]
	vmovss xmm9, dword ptr [rdi + 4*rax]
	vsubss xmm8, xmm8, xmm9
	vfmadd213ss xmm8, xmm3, xmm9
	vmovss dword ptr [rdi + 4*rax], xmm8
	inc rax
	jmp .L17d3d2
.L17d3f7:
	vmulss xmm8, xmm0, xmm7
	vfmsub231ss xmm8, xmm1, xmm6
	vmulss xmm1, xmm1, xmm7
	vfmadd231ss xmm1, xmm0, xmm6
	vmovss xmm0, dword ptr [rdx + 8]
	vsubss xmm0, xmm0, dword ptr [rsi + 8]
	vsubss xmm4, xmm8, xmm4
	vsubss xmm5, xmm1, xmm5
	vmulss xmm1, xmm4, xmm4
	vfmadd231ss xmm1, xmm5, xmm5
	vsqrtss xmm1, xmm1, xmm1
	call arctangent_of_pair
	vmovss xmm1, dword ptr [rdi + 16]
	vsubss xmm0, xmm0, xmm1
	vfmadd213ss xmm0, xmm3, xmm1
	vmovaps xmm1, xmm4
	vmovss dword ptr [rdi + 16], xmm0
	vbroadcastss xmm0, dword ptr [rip + int_2402b4]
	vxorps xmm0, xmm5, xmm0
	call arctangent_of_pair
	vmovss xmm1, dword ptr [rdi + 12]
	vsubss xmm0, xmm0, xmm1
	call wrap_angle_signed
	vfmadd213ss xmm0, xmm3, xmm1
	vmovss dword ptr [rdi + 12], xmm0
	vmovss xmm0, dword ptr [rdi + 24]
	vsubss xmm1, xmm2, xmm0
	vfmadd213ss xmm1, xmm3, xmm0
	vmovss xmm0, dword ptr [rip + int_23fd10]
	vmovss dword ptr [rdi + 24], xmm1
	vsubss xmm0, xmm0, xmm3
	vmulss xmm0, xmm0, dword ptr [rdi + 20]
	vmovss dword ptr [rdi + 20], xmm0
	add rsp, 16
	pop rbp
	ret
	.size smooth_camera_offsets, . - smooth_camera_offsets
.endif

// Unsure: adjusts camera lag and field of view from speed.
.ifndef FROM_C_update_speed_camera_effects
	.section .text.update_speed_camera_effects,"ax",@progbits
	.globl update_speed_camera_effects
	.type update_speed_camera_effects,@function
update_speed_camera_effects:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 56
	vmovss xmm0, dword ptr [rip + follow_camera_flat_speed]
	vmovss xmm10, dword ptr [rip + int_23fd10]
	vxorps xmm1, xmm1, xmm1
	vmovss xmm4, dword ptr [rip + first_person_int_240968]
	vmovss xmm8, dword ptr [rdi]
	mov rbx, rdx
	mov r14d, esi
	vdivss xmm2, xmm0, dword ptr [rip + int_240508]
	vminss xmm3, xmm10, xmm2
	vcmpltss xmm2, xmm2, xmm1
	vandnps xmm9, xmm2, xmm3
	vmovss xmm3, dword ptr [rip + floor_height_ahead]
	vminss xmm2, xmm3, dword ptr [rip + first_person_int_2cb4a4]
	vucomiss xmm4, xmm2
	jbe .L17d579
	vmovss dword ptr [rip + first_person_int_2f419c], xmm2
	vmovss xmm2, dword ptr [rip + int_24091c]
	vmovss xmm5, dword ptr [rip + int_23fe8c]
	vbroadcastss xmm6, dword ptr [rip + int_23fd18]
	vucomiss xmm4, xmm3
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x79,0xa9,0x15,0xe7,0x28,0x0c,0x00
.else
	.byte 0xc4,0xe2,0x79,0xa9,0x15,0x6d,0x29,0x0c,0x00
.endif
	vminss xmm5, xmm5, xmm2
	vcmpltss xmm2, xmm2, dword ptr [rip + int_23fd18]
	vblendvps xmm2, xmm5, xmm6, xmm2
	ja .L17d573
	vmovss xmm1, dword ptr [rip + int_240aec]
	vbroadcastss xmm3, dword ptr [rip + int_23fd74]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x79,0xa9,0x0d,0xb8,0x28,0x0c,0x00
.else
	.byte 0xc4,0xe2,0x79,0xa9,0x0d,0x3e,0x29,0x0c,0x00
.endif
	vmovss xmm0, dword ptr [rip + first_person_int_240318]
	vminss xmm0, xmm0, xmm1
	vcmpltss xmm1, xmm1, dword ptr [rip + int_23fd74]
	vblendvps xmm1, xmm0, xmm3, xmm1
.L17d573:
	vaddss xmm0, xmm2, xmm1
	jmp .L17d594
.L17d579:
	vmovss xmm2, dword ptr [rip + first_person_int_2f4198]
	vucomiss xmm2, xmm1
	jbe .L17d59c
	vmaxss xmm0, xmm0, dword ptr [rip + int_23fd18]
	vfnmadd213ss xmm0, xmm8, xmm2
.L17d594:
	vmovss dword ptr [rip + first_person_int_2f4198], xmm0
.L17d59c:
	cmp r14d, 2
	vmovss xmm0, dword ptr [rip + int_240138]
	movzx esi, byte ptr [rdi + 49]
	lea rdi, [rip + camera_probe_distances]
	sete al
	vucomiss xmm0, dword ptr [rip + first_person_int_2f41a0]
	mov ecx, esi
	seta dl
	shl ecx, 2
	vmovss xmm3, dword ptr [rcx + rdi]
	vucomiss xmm10, xmm3
	vmovaps xmm2, xmm3
	ja .L17d5db
	vmovss xmm2, dword ptr [rdi + 4*rsi + 8]
.L17d5db:
	vxorps xmm0, xmm0, xmm0
	vmovaps xmm1, xmm9
	cmp r14d, 3
	jae .L17d5ed
	vxorps xmm1, xmm1, xmm1
.L17d5ed:
	vmovss xmm4, dword ptr [rip + speed_effect_blend]
	and al, dl
	vxorps xmm5, xmm5, xmm5
	cmp r14d, 2
	je .L17d625
	vaddss xmm6, xmm8, dword ptr [rip + first_person_int_2f41c0]
	vmovss xmm5, dword ptr [rip + first_person_int_2cb49c]
	vcmpltss xmm7, xmm4, xmm10
	vcmpltss xmm5, xmm5, xmm10
	vandnps xmm5, xmm5, xmm6
	vandnps xmm5, xmm7, xmm5
.L17d625:
	vmovss xmm6, dword ptr [rip + camera_subject_length]
	vmovss xmm12, dword ptr [rbx + 4]
	vmovss xmm11, dword ptr [rbx + 8]
	vmovss xmm7, dword ptr [rbx]
	lea rdx, [rip + follow_camera_pose]
	vmovss dword ptr [rip + first_person_int_2f41c0], xmm5
	vmovss dword ptr [rbp - 36], xmm6
	vmovss dword ptr [rbp - 32], xmm12
	vmovss dword ptr [rbp - 40], xmm11
	je .L17d6c3
	vucomiss xmm10, xmm4
	jbe .L17d692
	vmovss xmm0, dword ptr [rip + int_23fd90]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x71,0xa9,0x05,0x9e,0x26,0x0c,0x00
.else
	.byte 0xc4,0xe2,0x71,0xa9,0x05,0x28,0x27,0x0c,0x00
.endif
	vmovss xmm1, dword ptr [rip + int_2407dc]
	vmulss xmm0, xmm0, dword ptr [rip + int_23fd78]
	vfmadd213ss xmm0, xmm8, dword ptr [rdx + 4*rsi + 336]
	vminss xmm0, xmm1, xmm0
	jmp .L17d6c3
.L17d692:
	vucomiss xmm5, dword ptr [rip + int_240980]
	vmovss xmm0, dword ptr [rdx + 4*rsi + 336]
	jb .L17d6c3
	vmovss xmm4, dword ptr [rip + int_23fc9c]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x71,0xa9,0x25,0x5a,0x26,0x0c,0x00
.else
	.byte 0xc4,0xe2,0x71,0xa9,0x25,0xe4,0x26,0x0c,0x00
.endif
	vfnmadd213ss xmm4, xmm8, xmm0
	vxorps xmm0, xmm0, xmm0
	vmaxss xmm0, xmm0, xmm4
.L17d6c3:
	vmovss dword ptr [rdx + 4*rsi + 336], xmm0
	vaddss xmm1, xmm0, dword ptr [rbx + 8]
	vmovss dword ptr [rbx + 8], xmm1
	vmovss xmm0, dword ptr [rip + first_person_int_2f419c]
	cmp r14d, 2
	jbe .L17d720
	vmovss xmm4, dword ptr [rip + camera_subject_length]
	vxorps xmm5, xmm5, xmm5
	vcmpltss xmm5, xmm5, dword ptr [rdx + 4*rsi + 336]
	vaddss xmm0, xmm0, dword ptr [rip + int_240848]
	vmaxss xmm4, xmm4, dword ptr [rip + int_240054]
	vaddss xmm4, xmm4, dword ptr [rip + int_240afc]
	vandps xmm5, xmm5, xmm1
	vmaxss xmm4, xmm4, xmm5
	vminss xmm4, xmm0, xmm4
	jmp .L17d728
.L17d720:
	vaddss xmm4, xmm0, dword ptr [rip + int_240854]
.L17d728:
	vxorps xmm0, xmm0, xmm0
	cmp r14d, 2
	je .L17d754
	vmovss xmm6, dword ptr [rip + first_person_int_2f4198]
	vxorps xmm5, xmm5, xmm5
	vucomiss xmm6, xmm5
	jbe .L17d754
	vmaxss xmm0, xmm4, dword ptr [rip + int_2402cc]
	vsubss xmm0, xmm0, xmm1
	vminss xmm0, xmm5, xmm0
.L17d754:
	vcmpltss xmm1, xmm0, dword ptr [rip + first_person_int_2f4194]
	vbroadcastss xmm4, dword ptr [rip + int_23fe24]
	vbroadcastss xmm5, dword ptr [rip + int_23fd10]
	lea rdi, [rip + first_person_int_2f4194]
	vblendvps xmm1, xmm5, xmm4, xmm1
	call smooth_value_toward
	vmovss xmm0, dword ptr [rip + first_person_int_2f4194]
	vaddss xmm0, xmm0, dword ptr [rbx + 8]
	vmovss dword ptr [rbx + 8], xmm0
	vmovss xmm0, dword ptr [rbx]
	vmovss dword ptr [rip + speed_effect_velocity], xmm0
	vmovss xmm0, dword ptr [rbx + 4]
	vmovss dword ptr [rip + first_person_data_2f4180], xmm0
	vmovss xmm0, dword ptr [rbx + 8]
	vmovss dword ptr [rip + first_person_int_2f4184], xmm0
	cmp r14d, 2
	je .L17d7f1
	vmovss xmm0, dword ptr [rip + obstacle_clearance_factor]
	vucomiss xmm10, xmm0
	jbe .L17d7f1
	vmovss xmm1, dword ptr [rip + int_2401d4]
	vucomiss xmm1, dword ptr [rip + follow_camera_flat_speed]
	vmovss xmm1, dword ptr [rip + speed_effect_amount]
	ja .L17d827
	vucomiss xmm1, dword ptr [rip + int_23fd10]
	ja .L17d827
.L17d7f1:
	and dword ptr [rip + speed_effect_amount], 0
.L17d7f8:
	xor esi, esi
.L17d7fa:
	lea r15, [rcx + rdx + 316]
	test al, al
	je .L17d85d
	vmovss xmm0, dword ptr [rip + int_23fd10]
	vucomiss xmm0, dword ptr [rip + speed_effect_blend]
	jbe .L17d846
	vmovss xmm0, dword ptr [rip + int_240584]
	vfmadd213ss xmm0, xmm8, dword ptr [r15]
	jmp .L17d855
.L17d827:
	vaddss xmm1, xmm8, xmm1
	vucomiss xmm1, dword ptr [rip + int_23fd10]
	vmovss dword ptr [rip + speed_effect_amount], xmm1
	jbe .L17d7f8
	vminss xmm2, xmm2, xmm0
	mov sil, 1
	jmp .L17d7fa
.L17d846:
	vucomiss xmm0, dword ptr [rip + first_person_int_2cb49c]
	jbe .L17d855
	vmovss xmm0, dword ptr [r15]
.L17d855:
	vminss xmm2, xmm3, xmm0
	vmovaps xmm3, xmm2
.L17d85d:
	vmovss xmm0, dword ptr [r15]
	vmovss dword ptr [rbp - 28], xmm8
	vmovss dword ptr [rbp - 44], xmm7
	vucomiss xmm0, xmm2
	jbe .L17d8b4
	vmovss xmm1, dword ptr [rip + int_240164]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x31,0xa9,0x0d,0xbd,0x27,0x0c,0x00
.else
	.byte 0xc4,0xe2,0x31,0xa9,0x0d,0x43,0x28,0x0c,0x00
.endif
	test sil, sil
	je .L17d89c
	vbroadcastss xmm4, dword ptr [rip + int_2407dc]
	vcmpltss xmm0, xmm2, xmm3
	vblendvps xmm1, xmm1, xmm4, xmm0
.L17d89c:
	mov rdi, r15
	vmovaps xmm0, xmm2
	call smooth_value_toward
	mov dword ptr [rip + first_person_int_2f41ac], 1048576000
	jmp .L17d8f8
.L17d8b4:
	vmovss xmm0, dword ptr [rip + first_person_int_2f41ac]
	vxorps xmm1, xmm1, xmm1
	vsubss xmm0, xmm0, xmm8
	vucomiss xmm1, xmm0
	vmovss dword ptr [rip + first_person_int_2f41ac], xmm0
	jb .L17d8f8
	vmovss xmm0, dword ptr [rip + int_2403ec]
	mov rdi, r15
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x31,0xa9,0x05,0x29,0x24,0x0c,0x00
.else
	.byte 0xc4,0xe2,0x31,0xa9,0x05,0xb3,0x24,0x0c,0x00
.endif
	vmulss xmm1, xmm0, dword ptr [rip + int_23fd78]
	vmovaps xmm0, xmm2
	call smooth_value_toward
.L17d8f8:
	vmovss xmm0, dword ptr [r15]
	vbroadcastss xmm2, dword ptr [rip + int_2403e8]
	vmovaps xmmword ptr [rbp - 64], xmm9
	vminss xmm0, xmm0, xmm3
	vminss xmm1, xmm10, xmm0
	vcmpltss xmm0, xmm0, dword ptr [rip + int_2403e8]
	vblendvps xmm0, xmm1, xmm2, xmm0
	vmovaps xmmword ptr [rbp - 80], xmm0
	vmovss dword ptr [r15], xmm0
	call get_clamped_camera_distance
	vmovss xmm2, dword ptr [rbx + 8]
	vmovss xmm3, dword ptr [rip + int_23fd10]
	vsubss xmm1, xmm2, xmm0
	cmp r14d, 2
	jne .L17d959
	vmovss xmm0, dword ptr [rip + first_person_int_2f41a0]
	call smoothstep_unit
	vmovaps xmm3, xmm0
.L17d959:
	vmovss xmm0, dword ptr [rbp - 32]
	vmovss xmm7, dword ptr [rbp - 44]
	vmulss xmm5, xmm1, xmm3
	cmp byte ptr [rip + first_person_data_2f3fcc], 0
	vmulss xmm0, xmm0, xmm0
	vfmadd213ss xmm7, xmm7, xmm0
	vmovaps xmm0, xmm5
	vfmadd213ss xmm0, xmm5, xmm7
	vsqrtss xmm1, xmm0, xmm0
	je .L17d98c
	vxorps xmm0, xmm0, xmm0
	jmp .L17d998
.L17d98c:
	vmovss xmm0, dword ptr [rip + int_2401d4]
	vminss xmm0, xmm0, xmm1
.L17d998:
	vmulss xmm1, xmm1, dword ptr [rbp - 80]
	vmovss xmm3, dword ptr [rbp - 28]
	vmovaps xmm6, xmmword ptr [rbp - 64]
	cmp r14d, 3
	jae .L17d9b1
	vxorps xmm0, xmm0, xmm0
.L17d9b1:
	vmulss xmm4, xmm1, xmm1
	lea rdi, [rip + first_person_int_2f41b0]
	vfmsub231ss xmm4, xmm0, xmm0
	vsqrtss xmm4, xmm4, xmm4
	vcmpltss xmm0, xmm1, xmm0
	vmovss xmm1, dword ptr [rip + int_23fc0c]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x49,0xa9,0x0d,0x35,0x24,0x0c,0x00
.else
	.byte 0xc4,0xe2,0x49,0xa9,0x0d,0xbb,0x24,0x0c,0x00
.endif
	vandps xmm0, xmm0, xmm4
	call smooth_value_toward
	vmovss xmm1, dword ptr [r15]
	vsubss xmm0, xmm2, xmm5
	vmulss xmm1, xmm1, dword ptr [rbx]
	vmovss dword ptr [rbx], xmm1
	vmovss xmm1, dword ptr [r15]
	vmulss xmm1, xmm1, dword ptr [rbx + 4]
	vmovss dword ptr [rbx + 4], xmm1
	vfmadd231ss xmm0, xmm5, dword ptr [r15]
	vaddss xmm0, xmm0, dword ptr [rip + first_person_int_2f41b0]
	vmovss dword ptr [rbx + 8], xmm0
	vmovss xmm1, dword ptr [rip + first_person_int_2cb4a8]
	cmp r14d, 2
	jbe .L17da2e
	vmovss xmm2, dword ptr [rip + int_2407e0]
	jmp .L17da62
.L17da2e:
	vmovss xmm2, dword ptr [rip + first_person_data_2f406c]
	vmovss xmm4, dword ptr [rip + first_person_int_2400a8]
	vbroadcastss xmm6, dword ptr [rip + int_23ff64]
	vaddss xmm2, xmm2, dword ptr [rip + first_person_int_23fe5c]
	vminss xmm5, xmm4, xmm2
	vcmpltss xmm2, xmm2, dword ptr [rip + int_23ff64]
	vblendvps xmm2, xmm5, xmm6, xmm2
.L17da62:
	vaddss xmm1, xmm1, xmm2
	vsubss xmm0, xmm1, xmm0
	vxorps xmm1, xmm1, xmm1
	vmaxss xmm4, xmm1, xmm0
	vmovss xmm0, dword ptr [rip + first_person_int_2f41b4]
	vucomiss xmm4, xmm0
	jbe .L17da9f
	vmovss xmm2, dword ptr [rip + int_2402c8]
	vmovaps xmm1, xmm4
	call approach_value_exponential
	vaddss xmm1, xmm4, dword ptr [rip + int_24071c]
	vmaxss xmm0, xmm0, xmm1
	jmp .L17dab0
.L17da9f:
	vmovss xmm2, dword ptr [rip + int_2407dc]
	vmovaps xmm1, xmm4
	call approach_value_exponential
.L17dab0:
	vmovss dword ptr [rip + first_person_int_2f41b4], xmm0
	vmovss xmm1, dword ptr [rbp - 36]
	vaddss xmm0, xmm0, dword ptr [rbx + 8]
	vmulss xmm2, xmm1, dword ptr [rip + int_23ff64]
	vmovss dword ptr [rbx + 8], xmm0
	vmovss xmm0, dword ptr [rbx]
	vmovss dword ptr [rip + first_person_long_2f4188], xmm0
	vmovss xmm0, dword ptr [rbx + 4]
	vmovss dword ptr [rip + first_person_data_2f418c], xmm0
	vmovss xmm0, dword ptr [rbx + 8]
	vmovss dword ptr [rip + first_person_int_2f4190], xmm0
	vsubss xmm0, xmm2, xmm0
	vmovss xmm4, dword ptr [rbx + 4]
	vmovss xmm1, dword ptr [rbx]
	vmovss xmm3, dword ptr [rbx + 16]
	vmulss xmm4, xmm4, xmm4
	vfmadd231ss xmm4, xmm1, xmm1
	vsqrtss xmm1, xmm4, xmm4
	call arctangent_of_pair
	vaddss xmm3, xmm3, xmm0
	vsubss xmm0, xmm2, dword ptr [rbp - 40]
	vsqrtss xmm1, xmm7, xmm7
	call arctangent_of_pair
	vmovss xmm1, dword ptr [rip + int_240680]
	vsubss xmm0, xmm3, xmm0
	vbroadcastss xmm2, dword ptr [rip + int_2402d0]
	vminss xmm1, xmm1, xmm0
	vcmpltss xmm0, xmm0, dword ptr [rip + int_2402d0]
	vblendvps xmm0, xmm1, xmm2, xmm0
	vmovss dword ptr [rbx + 16], xmm0
	add rsp, 56
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size update_speed_camera_effects, . - update_speed_camera_effects
.endif

// Unsure: spreads raycasts around the camera over frames within a time budget.
.ifndef FROM_C_probe_camera_surroundings
	.section .text.probe_camera_surroundings,"ax",@progbits
	.globl probe_camera_surroundings
	.type probe_camera_surroundings,@function
probe_camera_surroundings:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 280
	vxorps xmm0, xmm0, xmm0
	mov r14d, edi
	vmovaps xmmword ptr [rbp - 176], xmm0
	call read_cpu_timestamp
	mov r13d, dword ptr [rip + camera_preset_index]
	mov byte ptr [rip + is_camera_pool_flag_wanted], 0
	cmp r13d, 4
	jg .L1841a2
	mov byte ptr [rip + data_2f405f], 0
	jmp .L1841cb
.L1841a2:
	test r14d, r14d
	je .L1841cb
	cmp dword ptr [rip + is_spooner_camera_active], 0
	jne .L1841cb
	cmp dword ptr [rip + camera_first_view_state], 0
	jne .L1841cb
	cmp dword ptr [rip + camera_third_view_state], 0
	jne .L1841cb
	cmp dword ptr [rip + camera_second_view_state], 0
	je .L1841dd
.L1841cb:
	add rsp, 280
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L1841dd:
	lea rdi, [rbp - 240]
	mov rbx, rax
	call get_player_ped
	test rax, rax
	je .L1841cb
	lea rdi, [rbp - 240]
	lea rsi, [rbp - 176]
	call get_ped_vehicle
	test rax, rax
	je .L1841cb
	lea rdi, [rbp - 176]
	call get_entity_from_handle
	mov rdi, rax
	mov r14, rax
	call is_entity_vehicle
	test eax, eax
	je .L18422a
	mov r12, qword ptr [r14 + 32]
	jmp .L18422d
.L18422a:
	xor r12d, r12d
.L18422d:
	mov rdi, r12
	call is_valid_pointer
	test eax, eax
	je .L1841cb
	mov rdi, r14
	xor esi, esi
	call get_vehicle_seat_occupant
	mov edi, eax
	call get_ped_by_pool_index
	lea rdi, [rbp - 240]
	mov r15, rax
	call get_entity_from_handle
	cmp r15, rax
	jne .L1841cb
	mov rdi, r14
	call get_vehicle_kind
	vmovsd xmm2, qword ptr [r12 + 48]
	vmovsd xmm5, qword ptr [r12 + 64]
	vmovss xmm6, dword ptr [rip + int_240054]
	vmovss xmm0, dword ptr [r12 + 72]
	vmovss xmm1, dword ptr [r12 + 56]
	vbroadcastss xmm7, dword ptr [rip + int_2402b4]
	vmovss xmm3, dword ptr [r12 + 52]
	mov r15d, eax
	cmp eax, 2
	sete al
	cmp r15d, 4
	sete cl
	vsubps xmm2, xmm5, xmm2
	vsubss xmm4, xmm0, xmm1
	vxorps xmm3, xmm3, xmm7
	vmovaps xmmword ptr [rbp - 112], xmm7
	vmovshdup xmm5, xmm2
	vucomiss xmm6, xmm5
	seta dl
	and dl, al
	cmp r15d, 1
	jne .L184314
	vucomiss xmm5, dword ptr [rip + first_person_int_23fedc]
	mov dil, 4
	mov sil, 2
	jae .L184360
	vucomiss xmm4, dword ptr [rip + int_24020c]
	jae .L184360
	vmovss xmm6, dword ptr [rip + int_23ffb0]
	vmovss xmm7, dword ptr [rip + int_240734]
	vcmpless xmm6, xmm6, xmm4
	vcmpless xmm7, xmm7, xmm5
	vorps xmm6, xmm7, xmm6
	vmovd esi, xmm6
	and sil, 1
	jmp .L184334
.L184314:
	cmp r15d, 2
	sete dil
	xor esi, esi
	xor dil, 3
	cmp r15d, 2
	je .L184360
	cmp r15d, 3
	je .L18435b
	cmp r15d, 4
	je .L184360
.L184334:
	vmovss xmm6, dword ptr [rip + first_person_int_240748]
	vcmpltss xmm5, xmm5, dword ptr [rip + int_240ac4]
	vcmpless xmm4, xmm6, xmm4
	vorps xmm4, xmm4, xmm5
	vmovd edi, xmm4
	and dil, 1
	add dil, dil
	jmp .L184360
.L18435b:
	mov dil, 4
	xor esi, esi
.L184360:
	vmovss dword ptr [rip + camera_subject_height], xmm3
	vmovss dword ptr [rip + camera_subject_length], xmm0
	vmovss dword ptr [rip + first_person_int_2f3fc0], xmm1
	vshufps xmm1, xmm2, xmm2, 225
	vmovlps qword ptr [rip + camera_probe_info], xmm1
	mov byte ptr [rip + first_person_data_2f3fcc], al
	mov byte ptr [rip + first_person_data_2f3fcd], cl
	mov byte ptr [rip + first_person_data_2f3fce], dl
	mov byte ptr [rip + first_person_data_2f3fcf], sil
	mov byte ptr [rip + first_person_data_2f3fd0], dil
	and word ptr [rip + first_person_data_2f3fd1], 0
	mov edi, 2615394492
	mov byte ptr [rip + first_person_data_2f3fd3], 0
	mov qword ptr [rip + camera_target_vehicle], r14
	call find_pool_object_by_hash
	mov edi, 1358684908
	mov qword ptr [rip + camera_pool_object_one], rax
	call find_pool_object_by_hash
	mov qword ptr [rip + camera_pool_object_two], rax
	lea r12, [rbp - 176]
	push 2
	pop rdx
	mov edi, NATIVE_IS_NITROUS_ACTIVE
	mov rsi, r12
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	and al, 1
	lea rsi, [rbp - 240]
	mov byte ptr [rip + byte_2f4061], al
	push 3
	pop rdx
	mov edi, NATIVE_IS_SPECIAL_ABILITY_ACTIVE
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	and al, 1
	mov rdi, r12
	mov byte ptr [rip + byte_2f4062], al
	call get_entity_speed
	vmovss dword ptr [rbp - 44], xmm0
	mov dword ptr [rip + int_2f4028], 1091567616
	cmp r15d, 2
	jne .L18452e
	vxorps xmm0, xmm0, xmm0
	lea r15, [rbp - 304]
	lea r12, [rbp - 152]
	mov rdi, r14
	vmovups ymmword ptr [r15], ymm0
	mov rsi, r12
	vmovss xmm1, dword ptr [r14 + 84]
	vmovss xmm0, dword ptr [r14 + 80]
	vmulss xmm1, xmm1, xmm1
	vfmadd231ss xmm1, xmm0, xmm0
	vsqrtss xmm0, xmm1, xmm1
	vmovss dword ptr [rbp - 64], xmm0
	vzeroupper
	call get_entity_coords_2d
	vmovss xmm0, dword ptr [r14 + 120]
	vmovsd xmm1, qword ptr [r12]
	lea rax, [rbp - 244]
	vaddss xmm0, xmm0, dword ptr [rip + int_23ffdc]
	vmovsd qword ptr [r15], xmm1
	vmovss dword ptr [r15 + 8], xmm0
	and dword ptr [r15 + 12], 0
	mov qword ptr [r15 + 16], rax
	lea rax, [rbp - 224]
	mov qword ptr [r15 + 24], rax
	push 4
	pop rdx
	mov edi, NATIVE_GET_GROUND_Z_AND_NORMAL_FOR_3D_COORD
	mov rsi, r15
	call call_native_no_result_buffer
	vmovss xmm3, dword ptr [rbp - 64]
	vucomiss xmm3, dword ptr [rip + int_2403e8]
	jbe .L18452e
	and eax, 1
	je .L18452e
	vmovss xmm1, dword ptr [rbp - 216]
	vucomiss xmm1, dword ptr [rip + int_240038]
	jbe .L18452e
	vmovss xmm2, dword ptr [rbp - 220]
	vmovss xmm0, dword ptr [rbp - 224]
	vmulss xmm1, xmm3, xmm1
	vmulss xmm2, xmm2, dword ptr [r14 + 84]
	vfmadd231ss xmm2, xmm0, dword ptr [r14 + 80]
	vxorps xmm0, xmm2, xmmword ptr [rbp - 112]
	call arctangent_of_pair
	vmovss dword ptr [rip + int_2f4028], xmm0
.L18452e:
	mov qword ptr [rbp - 120], r14
	test dword ptr [rip + menu_frame_counter], 7
	je .L184547
	mov r14b, byte ptr [rip + first_person_byte_2f405d]
	jmp .L1845c5
.L184547:
	xor r14d, r14d
	lea rsi, [rbp - 176]
	push 2
	pop rdx
	mov edi, NATIVE_GET_INTERIOR_FROM_ENTITY
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	vzeroupper
	call call_native_int
	cmp dword ptr [rip + first_person_int_2f4058], eax
	je .L184578
	vmovss xmm0, dword ptr [rbp - 44]
	jmp .L184580
.L184578:
	vmovss xmm0, dword ptr [rip + first_person_int_2f4054]
.L184580:
	vmovss dword ptr [rip + first_person_int_2f4054], xmm0
	mov dword ptr [rip + first_person_int_2f4058], eax
	test eax, eax
	je .L1845be
	vmovss xmm1, dword ptr [rip + int_240a0c]
	vucomiss xmm1, xmm0
	jbe .L1845be
	cmp byte ptr [rip + first_person_byte_2f405d], 0
	vmovss xmm0, dword ptr [rip + int_24066c]
	setne al
	vucomiss xmm0, dword ptr [rbp - 44]
	seta r14b
	or r14b, al
.L1845be:
	mov byte ptr [rip + first_person_byte_2f405d], r14b
.L1845c5:
	test r14b, r14b
	je .L1845d2
	mov r14, qword ptr [rbp - 120]
.L1845ce:
	xor eax, eax
	jmp .L1845f5
.L1845d2:
	mov rdi, qword ptr [rip + camera_pool_object_one]
	vzeroupper
	call is_valid_pointer
	mov r14, qword ptr [rbp - 120]
	test eax, eax
	je .L1845ce
	mov rdi, qword ptr [rip + camera_pool_object_two]
	call is_valid_pointer
.L1845f5:
	cmp byte ptr [rip + is_follow_camera_active], 0
	mov byte ptr [rip + is_camera_pool_flag_wanted], al
	je .L18506e
	vmovss xmm0, dword ptr [rip + camera_subject_length]
	movzx eax, byte ptr [rip + byte_2f4063]
	lea rsi, [rip + camera_subject_position]
	mov rdi, r14
	vaddss xmm1, xmm0, dword ptr [rip + int_2403e8]
	vaddss xmm0, xmm0, dword ptr [rip + int_23fd48]
	mov qword ptr [rbp - 64], rax
	vmovss dword ptr [rbp - 44], xmm1
	vmovss xmm1, dword ptr [rip + follow_camera_flat_speed]
	vmovss dword ptr [rbp - 84], xmm1
	vmovss xmm1, dword ptr [rip + int_240138]
	mov eax, dword ptr [rip + camera_preset_index]
	vmovss xmm2, dword ptr [rip + first_person_int_2f4184]
	movzx r12d, byte ptr [rip + first_person_byte_2f4064]
	cmp eax, 7
	sete al
	vucomiss xmm1, dword ptr [rip + first_person_int_2f41a0]
	vmaxss xmm0, xmm2, xmm0
	vmaxss xmm0, xmm0, dword ptr [rip + int_2403d0]
	vaddss xmm0, xmm0, dword ptr [rip + int_23fd10]
	seta r15b
	and r15b, al
	lea eax, [r12 + 1]
	mov byte ptr [rip + first_person_byte_2f4064], al
	vmovss dword ptr [rbp - 52], xmm0
	vzeroupper
	call get_entity_coords_2d
	vmovss xmm0, dword ptr [r14 + 120]
	vmovss xmm2, dword ptr [rbp - 44]
	vmovss xmm3, dword ptr [rbp - 52]
	vxorps xmm1, xmm1, xmm1
	vmovss dword ptr [rip + camera_subject_base_z], xmm0
	vxorps xmm0, xmm0, xmm0
	call get_floor_height_ahead
	vmovss dword ptr [rip + floor_height_ahead], xmm0
	mov qword ptr [rbp - 96], r12
	test r12b, 1
	je .L184791
	test byte ptr [rbp - 96], 2
	jne .L184723
	vmovss xmm0, dword ptr [rip + int_240aec]
	vmovss xmm1, dword ptr [rbp - 84]
	vbroadcastss xmm2, dword ptr [rip + int_23fd74]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x71,0xa9,0x05,0x0a,0xb7,0x0b,0x00
.else
	.byte 0xc4,0xe2,0x71,0xa9,0x05,0x90,0xb7,0x0b,0x00
.endif
	vmovss xmm1, dword ptr [rip + int_2402d4]
	vminss xmm1, xmm1, xmm0
	vcmpltss xmm0, xmm0, dword ptr [rip + int_23fd74]
	vblendvps xmm1, xmm1, xmm2, xmm0
	jmp .L18472b
.L184723:
	vmovss xmm1, dword ptr [rip + int_23fd18]
.L18472b:
	vmulss xmm0, xmm1, dword ptr [rip + follow_camera_state]
	vmulss xmm1, xmm1, dword ptr [rip + first_person_data_2f407c]
	vmovss xmm2, dword ptr [rbp - 44]
	vmovss xmm3, dword ptr [rbp - 52]
	call get_floor_height_ahead
	vmovss xmm1, dword ptr [rip + int_2408a0]
	vbroadcastss xmm2, dword ptr [rip + int_2403cc]
	mov rax, qword ptr [rbp - 96]
	and eax, 2
	lea rcx, [rip + first_person_int_2f44a0]
	vcmpltss xmm1, xmm1, xmm0
	vblendvps xmm0, xmm2, xmm0, xmm1
	vmovss dword ptr [rcx + 2*rax], xmm0
	vmovss xmm0, dword ptr [rip + first_person_int_2f44a0]
	vminss xmm0, xmm0, dword ptr [rip + first_person_int_2f44a4]
	vmovss dword ptr [rip + first_person_int_2cb4a4], xmm0
.L184791:
	test r15b, r15b
	je .L1847a4
	vmovss xmm0, dword ptr [rip + first_person_int_2f4184]
	vmovaps xmm8, xmm0
	jmp .L1847b5
.L1847a4:
	call get_clamped_camera_distance
	vmovaps xmm8, xmm0
	vmovss xmm0, dword ptr [rip + first_person_int_2f4184]
.L1847b5:
	vmovsd xmm1, qword ptr [rip + speed_effect_velocity]
	vsubss xmm0, xmm0, xmm8
	and qword ptr [rbp - 152], 0
	vmovss dword ptr [rbp - 144], xmm8
	vmovss dword ptr [rbp - 44], xmm8
	vmovaps xmm3, xmm0
	vmulps xmm2, xmm1, xmm1
	vmovshdup xmm2, xmm2
	vfmadd231ss xmm2, xmm1, xmm1
	vfmadd213ss xmm3, xmm0, xmm2
	vsqrtss xmm10, xmm3, xmm3
	vucomiss xmm10, dword ptr [rip + int_240138]
	jbe .L184b06
	vdivss xmm5, xmm0, xmm10
	vmovss xmm3, dword ptr [rbp - 84]
	vmovss xmm9, dword ptr [rip + int_23fd10]
	vmovss xmm4, dword ptr [rip + int_23fd48]
	vbroadcastss xmm7, dword ptr [rip + int_2407e0]
	vsqrtss xmm2, xmm2, xmm2
	mov rax, qword ptr [rbp - 96]
	mov byte ptr [rbp - 45], r15b
	xor r15d, r15d
	lea r12, [rip + camera_target_vehicle]
	lea r14, [rbp - 304]
	vmovss dword ptr [rbp - 52], xmm10
	vmulss xmm3, xmm3, dword ptr [rip + int_2405e4]
	and al, 1
	mov qword ptr [rbp - 96], rax
	vmaxss xmm2, xmm2, dword ptr [rip + int_2403c8]
	vaddss xmm5, xmm9, xmm5
	vminss xmm3, xmm4, xmm3
	vaddss xmm4, xmm3, dword ptr [rip + int_23fd1c]
	vminss xmm6, xmm9, xmm5
	vcmpltss xmm5, xmm5, dword ptr [rip + int_2407e0]
	vbroadcastss xmm2, xmm2
	vblendvps xmm5, xmm6, xmm7, xmm5
	vxorps xmm6, xmm6, xmm6
	vmulss xmm4, xmm4, xmm5
	vdivss xmm4, xmm4, xmm10
	vaddss xmm5, xmm9, xmm4
	vbroadcastss xmm4, xmm5
	vfmadd213ss xmm5, xmm0, xmm8
	vdivss xmm0, xmm3, xmm10
	vfmadd231ps xmm6, xmm1, xmm4
	vmovaps xmmword ptr [rbp - 208], xmm5
	vmovaps xmmword ptr [rbp - 192], xmm6
	vxorps xmm6, xmm1, xmmword ptr [rbp - 112]
	vmovshdup xmm1, xmm1
	vmovss dword ptr [rbp - 140], xmm0
	vinsertps xmm1, xmm1, xmm6, 16
	vdivps xmm1, xmm1, xmm2
	vmovaps xmmword ptr [rbp - 320], xmm1
	vbroadcastss xmm1, dword ptr [rip + int_23fd10]
.L1848e3:
	vxorps xmm0, xmm0, xmm0
	test r15, r15
	je .L18491b
	cmp r15, 5
	je .L184a36
	cmp r15, 3
	setb al
	cmp al, byte ptr [rbp - 96]
	je .L184a20
	xor eax, eax
	test r15b, 1
	lea rcx, [rip + first_person_data_243bb8]
	sete al
	vmovss xmm0, dword ptr [rcx + 4*rax]
.L18491b:
	vmovaps xmmword ptr [rbp - 112], xmm1
	cmp r15, 3
	jb .L18492c
	vxorps xmm1, xmm1, xmm1
	jmp .L184934
.L18492c:
	vmovaps xmm1, xmm0
	vxorps xmm0, xmm0, xmm0
.L184934:
	vmovaps xmm2, xmmword ptr [rbp - 320]
	vbroadcastss xmm1, xmm1
	vaddss xmm0, xmm0, dword ptr [rbp - 208]
	lea rdi, [rbp - 152]
	lea rsi, [rbp - 80]
	mov rdx, r14
	vfmadd213ps xmm1, xmm2, xmmword ptr [rbp - 192]
	vmovlps qword ptr [rbp - 80], xmm1
	vbroadcastss xmm1, dword ptr [rip + int_23fd10]
	vmovss dword ptr [rbp - 72], xmm0
	vmovlps qword ptr [r12 + 8*r15 + 140], xmm1
	call raycast_in_scaled_space
	vmovss xmm8, dword ptr [rbp - 44]
	vmovss xmm3, dword ptr [rbp - 52]
	test eax, eax
	je .L184a1b
	vmovss xmm1, dword ptr [rbp - 300]
	vmovss xmm0, dword ptr [rbp - 304]
	vmovss xmm2, dword ptr [rbp - 296]
	vmulss xmm1, xmm1, xmm1
	vsubss xmm2, xmm2, xmm8
	vfmadd231ss xmm1, xmm0, xmm0
	vfmadd231ss xmm1, xmm2, xmm2
	vxorps xmm2, xmm2, xmm2
	vsqrtss xmm0, xmm1, xmm1
	vaddss xmm0, xmm0, dword ptr [rip + int_2408d8]
	vdivss xmm0, xmm0, xmm3
	vmovss xmm3, dword ptr [rip + int_23fd10]
	vminss xmm1, xmm3, xmm0
	vcmpltss xmm2, xmm0, xmm2
	vandnps xmm1, xmm2, xmm1
	vmovss xmm2, dword ptr [rbp - 140]
	vmovss dword ptr [r12 + 8*r15 + 140], xmm1
	vsubss xmm0, xmm0, xmm2
	vsubss xmm1, xmm1, xmm2
	vminss xmm2, xmm3, xmm0
	vcmpltss xmm0, xmm0, xmm1
	vblendvps xmm0, xmm2, xmm1, xmm0
	vmovss dword ptr [r12 + 8*r15 + 144], xmm0
.L184a1b:
	vmovaps xmm1, xmmword ptr [rbp - 112]
.L184a20:
	vmovsd xmm0, qword ptr [r12 + 8*r15 + 140]
	inc r15
	vminps xmm1, xmm1, xmm0
	jmp .L1848e3
.L184a36:
	cmp byte ptr [rbp - 45], 0
	mov rax, qword ptr [rbp - 64]
	lea rcx, [rip + camera_probe_distances]
	vmovss dword ptr [rcx + 4*rax], xmm1
	vextractps dword ptr [rcx + 4*rax + 8], xmm1, 1
	je .L184b06
	xor r15d, r15d
	lea r12, [rbp - 136]
	lea r14, [rbp - 304]
.L184a69:
	cmp r15, 2
	je .L184b06
	mov rax, qword ptr [rbp - 64]
	lea rcx, [rip + follow_camera_pose]
	vmovss xmm1, dword ptr [rip + int_2400cc]
	vcvtsi2ss xmm0, xmm15, r15d
	and qword ptr [rbp - 136], 0
	lea rdi, [rbp - 80]
	mov rsi, r12
	mov rdx, r14
	vfmadd213ss xmm0, xmm1, dword ptr [rcx + 4*rax + 316]
	vmovsd xmm1, qword ptr [rip + speed_effect_velocity]
	vminss xmm0, xmm0, dword ptr [rip + int_23fd10]
	vbroadcastss xmm0, xmm0
	vmulps xmm0, xmm1, xmm0
	vmovlps qword ptr [rbp - 80], xmm0
	vmovss xmm0, dword ptr [rip + int_240138]
	vmovss dword ptr [rbp - 72], xmm8
	vaddss xmm0, xmm0, dword ptr [rip + camera_subject_length]
	vmovss dword ptr [rbp - 128], xmm0
	call raycast_in_scaled_space
	vmovss xmm8, dword ptr [rbp - 44]
	xor eax, 1
	vcvtsi2ss xmm0, xmm15, eax
	lea rax, [rip + camera_probe_distances]
	vmovss dword ptr [rax + 4*r15 + 16], xmm0
	inc r15
	jmp .L184a69
.L184b06:
	add r13d, -5
	push 16
	pop r15
	vmovss xmm3, dword ptr [rip + int_23ff64]
	xor r14d, r14d
	lea rcx, [rip + follow_camera_pose]
	lea r12, [rip + camera_probe_distances]
.L184b27:
	mov eax, dword ptr [rip + camera_preset_index]
	cmp eax, 7
	je .L184be7
	cmp r14, 2
	jae .L184be7
	mov rax, qword ptr [rbp - 64]
	vmovsd xmm1, qword ptr [rip + first_person_long_2f4188]
	vmovss xmm0, dword ptr [rcx + 4*rax + 336]
	vmovsd qword ptr [rbp - 80], xmm1
	test r14, r14
	jne .L184b65
	vxorps xmm1, xmm1, xmm1
	jmp .L184b69
.L184b65:
	vminss xmm1, xmm0, xmm3
.L184b69:
	vmovss xmm2, dword ptr [rip + first_person_int_2f4190]
	and qword ptr [rbp - 136], 0
	vsubss xmm1, xmm2, xmm1
	vmulss xmm2, xmm3, dword ptr [rip + camera_subject_length]
	vmovss dword ptr [rbp - 72], xmm1
	vmovss dword ptr [rbp - 128], xmm2
	test r14, r14
	je .L184ba6
	vxorps xmm1, xmm1, xmm1
	vucomiss xmm1, xmm0
	vmovss xmm0, dword ptr [rip + int_23fd10]
	jae .L184bd8
.L184ba6:
	lea rdi, [rbp - 80]
	lea rsi, [rbp - 136]
	lea rdx, [rbp - 304]
	call raycast_in_scaled_space
	vmovss xmm3, dword ptr [rip + int_23ff64]
	vmovss xmm8, dword ptr [rbp - 44]
	xor eax, 1
	lea rcx, [rip + follow_camera_pose]
	vcvtsi2ss xmm0, xmm15, eax
.L184bd8:
	vmovss dword ptr [r12 + 4*r14 + 16], xmm0
	inc r14
	jmp .L184b27
.L184be7:
	vmovss xmm0, dword ptr [rip + int_2401d4]
	mov dword ptr [rip + obstacle_clearance_factor], 1065353216
	vucomiss xmm0, dword ptr [rbp - 84]
	vmovsd xmm0, qword ptr [rip + speed_effect_velocity]
	vmovshdup xmm1, xmm0
	ja .L184c22
	vmovss xmm2, dword ptr [rip + speed_effect_amount]
	vucomiss xmm2, dword ptr [rip + int_23fd10]
	jbe .L184cfc
.L184c22:
	vmulss xmm1, xmm1, xmm1
	lea rdi, [rbp - 80]
	lea rsi, [rip + speed_effect_velocity]
	lea rdx, [rbp - 304]
	vfmadd231ss xmm1, xmm0, xmm0
	vsqrtss xmm1, xmm1, xmm1
	vmaxss xmm2, xmm1, dword ptr [rip + int_240764]
	vmovss xmm1, dword ptr [rip + camera_subject_height]
	vmulss xmm1, xmm1, dword ptr [rip + int_24006c]
	vmovss dword ptr [rbp - 112], xmm2
	vdivss xmm1, xmm1, xmm2
	vbroadcastss xmm1, xmm1
	vmulps xmm0, xmm0, xmm1
	vmovlps qword ptr [rdi], xmm0
	vmovss xmm0, dword ptr [rip + first_person_int_2f3fc0]
	vaddss xmm0, xmm0, dword ptr [rip + camera_subject_length]
	vmulss xmm0, xmm0, dword ptr [rip + int_240138]
	vmovss dword ptr [rdi + 8], xmm0
	call raycast_in_scaled_space
	test eax, eax
	je .L184ce0
	vmovss xmm1, dword ptr [rbp - 300]
	vmovss xmm0, dword ptr [rbp - 304]
	vxorps xmm2, xmm2, xmm2
	vmulss xmm1, xmm1, xmm1
	vfmadd231ss xmm1, xmm0, xmm0
	vsqrtss xmm0, xmm1, xmm1
	vmovss xmm1, dword ptr [rip + int_240990]
	vaddss xmm0, xmm0, dword ptr [rip + int_2408d8]
	vdivss xmm0, xmm0, dword ptr [rbp - 112]
	vminss xmm1, xmm1, xmm0
	vcmpltss xmm0, xmm0, xmm2
	vandnps xmm0, xmm0, xmm1
	vmovss dword ptr [rip + obstacle_clearance_factor], xmm0
.L184ce0:
	vmovss xmm0, dword ptr [rip + speed_effect_velocity]
	vmovss xmm1, dword ptr [rip + first_person_data_2f4180]
	vmovss xmm8, dword ptr [rbp - 44]
	lea rcx, [rip + follow_camera_pose]
.L184cfc:
	mov rax, qword ptr [rbp - 64]
	vmovss xmm2, dword ptr [rip + camera_world_scale]
	lea rdi, [rbp - 80]
.if GAME_VERSION == 1002
	.byte 0xc4,0x62,0x69,0xa9,0x05,0x87,0xf7,0x16,0x00
.else
	.byte 0xc4,0x62,0x69,0xa9,0x05,0x91,0xf3,0x16,0x00
.endif
	vmulss xmm3, xmm2, dword ptr [rcx + 4*rax + 316]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x61,0xa9,0x05,0x6d,0xf7,0x16,0x00
.else
	.byte 0xc4,0xe2,0x61,0xa9,0x05,0x77,0xf3,0x16,0x00
.endif
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x61,0xa9,0x0d,0x68,0xf7,0x16,0x00
.else
	.byte 0xc4,0xe2,0x61,0xa9,0x0d,0x72,0xf3,0x16,0x00
.endif
	vmovaps xmm2, xmm8
	call get_ground_height_at
	test eax, eax
	je .L184d54
	vmovss xmm0, dword ptr [rbp - 80]
	vsubss xmm0, xmm0, dword ptr [rip + camera_subject_base_z]
	vdivss xmm0, xmm0, dword ptr [rip + camera_world_scale]
	jmp .L184d5c
.L184d54:
	vmovss xmm0, dword ptr [rip + int_2400d4]
.L184d5c:
	mov al, 1
	vmovss dword ptr [rip + first_person_int_2cb4a8], xmm0
	cmp r13d, 2
	jne .L184d83
	mov edi, NATIVE_GET_CLOCK_HOURS
	xor esi, esi
	xor edx, edx
	call call_native_no_result_buffer
	add eax, -6
	cmp eax, 14
	setb al
.L184d83:
	mov ecx, dword ptr [rip + esp_box_style]
	vmovss xmm0, dword ptr [rip + int_240138]
	mov dword ptr [rbp - 208], ecx
	mov ecx, dword ptr [rip + selection_box_kind]
	vucomiss xmm0, dword ptr [rip + first_person_int_2f41a0]
	mov dword ptr [rbp - 192], ecx
	jbe .L184e3c
	test al, al
	jne .L184e3c
	mov r12, qword ptr [rbp - 120]
	lea r14, [rbp - 152]
	mov rsi, r14
	mov rdi, r12
	call get_entity_coords_2d
	vmovss xmm0, dword ptr [rip + camera_world_scale]
	vmovss xmm1, dword ptr [rip + int_24066c]
	vmovsd xmm2, qword ptr [r14]
	lea rsi, [rbp - 304]
	vfmadd213ss xmm1, xmm0, dword ptr [r12 + 120]
	vmulss xmm0, xmm0, dword ptr [rip + int_240670]
	vmovsd qword ptr [rsi], xmm2
	vmovd eax, xmm0
	vmovss dword ptr [rsi + 8], xmm1
	and dword ptr [rsi + 12], 0
	mov qword ptr [rsi + 16], 255
	mov qword ptr [rsi + 24], 250
	mov qword ptr [rsi + 32], 235
	mov qword ptr [rsi + 40], rax
	mov qword ptr [rsi + 48], 1106247680
	push 7
	pop rdx
	mov edi, NATIVE_DRAW_LIGHT_WITH_RANGE
	call call_native_no_result_buffer
.L184e3c:
	vmovss xmm0, dword ptr [rip + int_240858]
	vucomiss xmm0, dword ptr [rip + first_person_data_2f40e0]
	ja .L18506e
	mov eax, r13d
	mov dword ptr [rip + esp_box_style], 28
	mov dword ptr [rip + selection_box_kind], 4
	lea rcx, [rip + first_person_data_27ce10]
	vmovss xmm1, dword ptr [rip + int_23ff68]
	lea r14, [rip + camera_probe_angles]
	shl rax, 4
	or dword ptr [rip + selection_box_color_index], -1
	movsx eax, word ptr [rax + rcx + 10]
	vcvtsi2ss xmm0, xmm15, eax
	vmulss xmm0, xmm0, dword ptr [rip + int_2403c8]
	vminss xmm0, xmm1, xmm0
	vmovss dword ptr [rbp - 44], xmm0
	push 10
	pop r13
	push 14
	pop r12
.L184eac:
	cmp r15, 576
	je .L185056
	vmovss xmm0, dword ptr [rip + camera_frame_delta_time]
	vaddss xmm4, xmm0, dword ptr [r15 + r14 - 4]
	vmovss dword ptr [r15 + r14 - 4], xmm4
	vmovss xmm0, dword ptr [r15 + r14]
	vucomiss xmm4, xmm0
	jae .L184efd
	vmovss xmm6, dword ptr [r15 + r14 - 16]
	vmovss xmm1, dword ptr [r15 + r14 - 12]
	vmovss xmm3, dword ptr [r15 + r14 - 8]
	vmovss xmm8, dword ptr [rip + int_2408c0]
	jmp .L184fc5
.L184efd:
	mov edi, 628
	call get_random_below_1049e0
	vmovss xmm1, dword ptr [rip + int_2403c8]
	mov eax, eax
	vcvtsi2ss xmm0, xmm15, rax
	vmulss xmm0, xmm0, xmm1
	vmovss dword ptr [rbp - 112], xmm0
	vmovss dword ptr [r15 + r14 - 16], xmm0
	push 25
	pop rdi
	call get_random_below_1049e0
	mov eax, eax
	vmovss xmm2, dword ptr [rip + int_2408c0]
	mov edi, r13d
	vcvtsi2ss xmm1, xmm15, rax
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x69,0x99,0x0d,0x7f,0xb4,0x0b,0x00
.else
	.byte 0xc4,0xe2,0x69,0x99,0x0d,0x05,0xb5,0x0b,0x00
.endif
	vmovss dword ptr [rbp - 64], xmm1
	vmovss dword ptr [r15 + r14 - 12], xmm1
	call get_random_below_1049e0
	mov eax, eax
	vmovss xmm2, dword ptr [rip + int_2403c8]
	mov edi, r12d
	vcvtsi2ss xmm1, xmm15, rax
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x69,0xa9,0x0d,0x6f,0xb6,0x0b,0x00
.else
	.byte 0xc4,0xe2,0x69,0xa9,0x0d,0xf5,0xb6,0x0b,0x00
.endif
	vmovss dword ptr [r15 + r14 - 8], xmm1
	and dword ptr [r15 + r14 - 4], 0
	vmovss dword ptr [rbp - 52], xmm1
	call get_random_below_1049e0
	mov eax, eax
	vmovss xmm2, dword ptr [rip + int_2403c8]
	vmovss xmm8, dword ptr [rip + int_2408c0]
	vmovss xmm6, dword ptr [rbp - 112]
	vmovss xmm3, dword ptr [rbp - 52]
	vmovss xmm1, dword ptr [rbp - 64]
	vxorps xmm4, xmm4, xmm4
	vcvtsi2ss xmm0, xmm15, rax
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x69,0xa9,0x05,0x15,0xb9,0x0b,0x00
.else
	.byte 0xc4,0xe2,0x69,0xa9,0x05,0x97,0xb9,0x0b,0x00
.endif
	vmovss dword ptr [r15 + r14], xmm0
.L184fc5:
	vdivss xmm7, xmm4, xmm0
	vmovss xmm5, dword ptr [rip + int_240138]
	vmovss xmm4, dword ptr [rip + first_person_data_2f40e0]
	vmovaps xmm0, xmm6
	vfmadd231ss xmm1, xmm7, xmm5
	vfmadd213ss xmm3, xmm4, xmm1
	call cosine_radians
	vmulss xmm2, xmm0, dword ptr [rip + first_person_int_2408a4]
	vmovaps xmm0, xmm6
	call sine_radians
	vmulss xmm0, xmm0, dword ptr [rip + first_person_int_23fc6c]
	vmovaps xmm6, xmm1
	vfmadd213ss xmm6, xmm2, xmm5
	vfmadd213ss xmm2, xmm3, xmm5
	vfmadd213ss xmm1, xmm0, xmm8
	vfmadd213ss xmm3, xmm0, xmm8
	vmulss xmm0, xmm4, dword ptr [rip + int_240b08]
	vmulss xmm4, xmm0, dword ptr [rbp - 44]
	vmulss xmm0, xmm7, dword ptr [rip + int_240844]
	call sine_radians
	vmulss xmm0, xmm4, xmm0
	xor edi, edi
	vcvttss2si esi, xmm0
	vmovaps xmm0, xmm6
	vzeroupper
	call draw_screen_line
	add r15, 20
	jmp .L184eac
.L185056:
	mov eax, dword ptr [rbp - 208]
	mov ecx, dword ptr [rbp - 192]
	mov dword ptr [rip + esp_box_style], eax
	mov dword ptr [rip + selection_box_kind], ecx
.L18506e:
	mov r14d, dword ptr [rip + first_person_int_2cec9c]
	vzeroupper
	call read_cpu_timestamp
	mov ecx, dword ptr [rip + first_person_int_2cec9c]
	add rbx, rcx
	sub rax, rbx
	push 16
	pop rcx
	cqo
	idiv rcx
	add eax, r14d
	mov dword ptr [rip + first_person_int_2cec9c], eax
	jmp .L1841cb
	.size probe_camera_surroundings, . - probe_camera_surroundings
.endif

// Samples three points ahead and returns the floor height, or 40 when steep.
.ifndef FROM_C_get_floor_height_ahead
	.section .text.get_floor_height_ahead,"ax",@progbits
	.globl get_floor_height_ahead
	.type get_floor_height_ahead,@function
get_floor_height_ahead:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 72
	vmovss dword ptr [rbp - 48], xmm0
	xor r12d, r12d
	vxorps xmm0, xmm0, xmm0
	lea r13, [rip + first_person_data_243010]
	lea rbx, [rbp - 84]
	lea r14, [rbp - 72]
	lea r15, [rbp - 112]
	vmovss dword ptr [rbp - 60], xmm3
	vmovss dword ptr [rbp - 56], xmm2
	vmovss dword ptr [rbp - 52], xmm1
.L185221:
	cmp r12d, 3
	je .L1852db
	xor eax, eax
	cmp r12d, 1
	vmovss dword ptr [rbp - 44], xmm0
	vxorps xmm0, xmm0, xmm0
	sete cl
	test r12d, r12d
	je .L18524b
	mov al, cl
	vmovss xmm0, dword ptr [r13 + 4*rax]
.L18524b:
	vmovss xmm1, dword ptr [rip + first_person_data_2f407c]
	vmovss xmm2, dword ptr [rbp - 52]
	mov rdi, rbx
	mov rsi, r14
	mov rdx, r15
	vfmadd213ss xmm1, xmm0, dword ptr [rbp - 48]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x69,0x9d,0x05,0x08,0xee,0x16,0x00
.else
	.byte 0xc4,0xe2,0x69,0x9d,0x05,0x12,0xea,0x16,0x00
.endif
	vmovss xmm2, dword ptr [rbp - 56]
	vmovss dword ptr [rbp - 84], xmm1
	vmovss dword ptr [rbp - 72], xmm1
	vmovss xmm1, dword ptr [rbp - 60]
	vmovss dword ptr [rbp - 80], xmm0
	vmovss dword ptr [rbp - 68], xmm0
	vmovss dword ptr [rbp - 76], xmm2
	vmovss dword ptr [rbp - 64], xmm1
	call raycast_in_scaled_space
	test eax, eax
	je .L1852d3
	vmovss xmm0, dword ptr [rbp - 104]
	test r12d, r12d
	je .L1852c1
	vsubss xmm0, xmm0, dword ptr [rbp - 44]
	call absolute_value_camera
	vucomiss xmm0, dword ptr [rip + int_2408c4]
	ja .L1852d3
	jmp .L1852c6
.L1852c1:
	vmovss dword ptr [rbp - 44], xmm0
.L1852c6:
	vmovss xmm0, dword ptr [rbp - 44]
	inc r12d
	jmp .L185221
.L1852d3:
	vmovss xmm0, dword ptr [rip + int_2403cc]
.L1852db:
	add rsp, 72
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size get_floor_height_ahead, . - get_floor_height_ahead
.endif

// Creates a camera and registers its handle for later cleanup.
.ifndef FROM_C_create_first_person_camera
	.section .text.create_first_person_camera,"ax",@progbits
	.globl create_first_person_camera
	.type create_first_person_camera,@function
create_first_person_camera:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 56
	vmovaps xmm0, xmmword ptr [rip + first_person_block_240ef0]
	lea rsi, [rbp - 32]
	lea rbx, [rbp - 64]
	vmovaps xmmword ptr [rsi], xmm0
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [rbx], ymm0
	push 2
	pop rdx
	mov edi, NATIVE_CREATE_CAMERA
	mov rcx, rbx
	vzeroupper
	call call_native_guarded
	mov rax, qword ptr [rbx]
	mov edi, NATIVE_DOES_CAM_EXIST
	mov dword ptr [rip + camera_working_data], eax
	and dword ptr [rip + camera_view_setup_step], 0
	movsxd rsi, eax
	call call_native_one_argument
	add rsp, 56
	pop rbx
	pop rbp
	ret
	.size create_first_person_camera, . - create_first_person_camera
.endif

// Unsure: releases the stored handle of the camera's subject entity.
.ifndef FROM_C_release_camera_subject
	.section .text.release_camera_subject,"ax",@progbits
	.globl release_camera_subject
	.type release_camera_subject,@function
release_camera_subject:
	mov esi, dword ptr [rip + camera_subject_saved_physics]
	lea rdi, [rip + camera_subject_handle]
	jmp restore_entity_physics
	.size release_camera_subject, . - release_camera_subject
.endif

// Passes a vector to a camera native for position or rotation.
.ifndef FROM_C_set_camera_vector
	.section .text.set_camera_vector,"ax",@progbits
	.globl set_camera_vector
	.type set_camera_vector,@function
set_camera_vector:
	push rbp
	mov rbp, rsp
	sub rsp, 48
	movsxd rcx, dword ptr [rip + camera_working_data]
	xor eax, eax
	xor edx, edx
	test esi, esi
	lea rsi, [rbp - 48]
	setne al
	sete dl
	add eax, eax
	xor edx, 5
	mov qword ptr [rsi], rcx
	mov qword ptr [rsi + 24], rax
	and qword ptr [rsi + 32], 0
	vmovss dword ptr [rsi + 8], xmm0
	vmovss dword ptr [rsi + 12], xmm1
	vmovss dword ptr [rsi + 16], xmm2
	and dword ptr [rsi + 20], 0
	call call_native_no_result_buffer
	add rsp, 48
	pop rbp
	ret
	.size set_camera_vector, . - set_camera_vector
.endif

// Makes the menu's camera active and starts rendering it.
.ifndef FROM_C_activate_custom_camera
	.section .text.activate_custom_camera,"ax",@progbits
	.globl activate_custom_camera
	.type activate_custom_camera,@function
activate_custom_camera:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 80
	movsxd rax, dword ptr [rip + camera_working_data]
	mov qword ptr [rbp - 64], rax
	mov qword ptr [rbp - 56], 1
	push 16
	pop rax
.L194758:
	and qword ptr [rbp + rax - 64], 0
	add rax, 8
	cmp rax, 48
	jne .L194758
	vxorps xmm0, xmm0, xmm0
	lea rbx, [rbp - 96]
	lea r14, [rbp - 64]
	vmovups ymmword ptr [rbx], ymm0
	push 2
	pop rdx
	mov edi, NATIVE_SET_CAM_ACTIVE
	mov rsi, r14
	mov rcx, rbx
	vzeroupper
	call call_native_guarded
	vmovaps ymm0, ymmword ptr [rip + block_244d80]
	vmovups ymmword ptr [r14], ymm0
	vxorps xmm0, xmm0, xmm0
	vmovaps xmmword ptr [r14 + 32], xmm0
	push 6
	pop rdx
	mov edi, NATIVE_RENDER_SCRIPT_CAMS
	mov rsi, r14
	mov rcx, rbx
	vzeroupper
	call call_native_guarded
	add rsp, 80
	pop rbx
	pop r14
	pop rbp
	ret
	.size activate_custom_camera, . - activate_custom_camera
.endif

// Starts the chosen camera view, refusing when the game or the ground does not allow it.
.ifndef FROM_C_start_camera_view
	.section .text.start_camera_view,"ax",@progbits
	.globl start_camera_view
	.type start_camera_view,@function
start_camera_view:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 208
	mov ebx, edi
	vxorps xmm0, xmm0, xmm0
	lea rdi, [rbp - 64]
	lea rsi, [rbp - 44]
	vmovups ymmword ptr [rbp - 208], ymm0
	vzeroupper
	call get_player_position
	test eax, eax
	je .L194b38
	cmp ebx, 5
	jne .L19489c
	cmp dword ptr [rip + sky_flight_stage], 0
	je .L1949b3
	mov eax, dword ptr [rip + sky_flight_stage]
	cmp eax, 6
	jne .L194b28
	cmp qword ptr [rip + drone_physics_parameters], 0
	je .L194b28
	mov edi, dword ptr [rip + sky_camera_path_index]
	lea rsi, [rbp - 176]
	vxorps xmm0, xmm0, xmm0
	vxorps xmm1, xmm1, xmm1
	call evaluate_camera_path_pose
	lea rdi, [rbp - 128]
	mov rdx, qword ptr [rip + sky_flight_path_start]
	mov ecx, dword ptr [rip + data_2d8e74]
	vmovss xmm0, dword ptr [rdi - 32]
	vmovss xmm1, dword ptr [rdi - 28]
	mov eax, dword ptr [rdi + 8]
	mov rsi, qword ptr [rdi]
	mov qword ptr [rip + drone_home_position_xy], rdx
	mov dword ptr [rip + drone_home_position_z], ecx
	mov dword ptr [rip + free_camera_position_z], eax
	mov qword ptr [rip + free_camera_position_xy], rsi
	call reset_drone_at_position
	lea rdi, [rip + long_2d8660]
	mov ecx, 508
	xor eax, eax
	rep stosb byte ptr es:[rdi], al
	mov byte ptr [rip + is_drone_tick_requested], 0
.L19489c:
	call create_first_person_camera
	test eax, eax
	je .L194974
	mov dword ptr [rip + camera_view_mode], ebx
	cmp ebx, 5
	ja .L194a8c
	push 42
	pop rax
	bt eax, ebx
	jae .L194a8c
	lea rdi, [rbp - 64]
	lea rsi, [rbp - 176]
	call get_vehicle_or_self_entity
	cmp dword ptr [rip + is_camera_holding_subject], 0
	jne .L19493d
	lea rdi, [rbp - 176]
	call get_entity_from_handle
	mov rdi, rax
	call is_ped_or_vehicle
	test eax, eax
	je .L19493d
	lea r14, [rbp - 176]
	push 1
	pop rsi
	mov rdi, r14
	call set_entity_frozen
	mov dword ptr [rip + is_camera_holding_subject], 1
	call get_zero_value
	vmovaps xmm0, xmmword ptr [r14]
	mov dword ptr [rip + camera_subject_saved_physics], eax
	mov rax, qword ptr [rbp - 44]
	mov ecx, dword ptr [rbp - 36]
	vmovups xmmword ptr [rip + camera_subject_handle], xmm0
	mov qword ptr [rip + camera_rotation_pitch_roll], rax
	mov dword ptr [rip + camera_rotation_yaw], ecx
.L19493d:
	and dword ptr [rip + first_person_int_2d7fdc], 0
	xor eax, eax
	cmp ebx, 3
	setne al
	mov dword ptr [rip + is_camera_focus_moved], eax
	cmp ebx, 5
	jne .L194a4d
	mov eax, dword ptr [rbp - 36]
	mov rcx, qword ptr [rbp - 44]
	mov dword ptr [rip + camera_rotation_yaw], eax
	mov qword ptr [rip + camera_rotation_pitch_roll], rcx
	jmp .L194a95
.L194974:
	xor eax, eax
	lea rdi, [rip + aTheGameRefused_9]
	mov dword ptr [rip + is_custom_camera_view_active], eax
	mov dword ptr [rip + camera_first_view_state], eax
	mov dword ptr [rip + camera_second_view_state], eax
	mov dword ptr [rip + camera_third_view_state], eax
	mov dword ptr [rip + is_spooner_camera_active], eax
	inc dword ptr [rip + game_native_call_count]
	call translate_text
	mov rdi, rax
	call show_refusal_message
	jmp .L194b38
.L1949b3:
	lea rdi, [rbp - 64]
	call get_entity_from_handle
	vmovss xmm0, dword ptr [GAME_DC26980]
	vmovss dword ptr [rbp - 32], xmm0
	vxorps xmm0, xmm0, xmm0
	vmovss xmm1, dword ptr [GAME_DC26984]
	vmovss xmm0, xmm0, xmm1
	vmovlps qword ptr [rbp - 28], xmm0
	test rax, rax
	je .L194ac0
	cmp qword ptr [rip + drone_physics_parameters], 0
	je .L194ac0
	lea rdi, [rbp - 32]
	call normalize_drone_vector
	vmovss xmm1, dword ptr [rip + int_2403e8]
	vucomiss xmm1, xmm0
	jbe .L194a1b
	vmovsd xmm0, qword ptr [rip + block_242250]
	vmovsd qword ptr [rbp - 32], xmm0
.L194a1b:
	vmovss xmm0, dword ptr [rip + int_2401d4]
	xor eax, eax
.L194a25:
	cmp rax, 3
	je .L194ace
	vmovss xmm1, dword ptr [rbp + 4*rax - 32]
	vfmadd213ss xmm1, xmm0, dword ptr [rbp + 4*rax - 44]
	vmovss dword ptr [rbp + 4*rax - 80], xmm1
	vmovss dword ptr [rbp + 4*rax - 92], xmm1
	inc rax
	jmp .L194a25
.L194a4d:
	dec ebx
	lea rax, [rip + jpt_194A5D]
	movsxd rcx, dword ptr [rax + 4*rbx]
	add rcx, rax
	jmp rcx
	lea rbx, [rbp - 208]
	mov edi, NATIVE_GET_FINAL_RENDERED_CAM_COORD
	xor esi, esi
	xor edx, edx
	mov rcx, rbx
	call call_native_guarded
	mov rax, qword ptr [rbx]
	mov ecx, dword ptr [rbx + 8]
	mov qword ptr [rip + free_camera_position_xy], rax
	mov dword ptr [rip + free_camera_position_z], ecx
	jmp .L194a95
.L194a8c:
	cmp ebx, 5
	jne .L194b44
.L194a95:
	vmovss xmm0, dword ptr [rip + free_camera_position_xy]
	vmovss xmm1, dword ptr [rip + data_2d7fe4]
	vmovss xmm2, dword ptr [rip + free_camera_position_z]
	mov edi, NATIVE_SET_CAM_COORD
	xor esi, esi
.L194ab4:
	call set_camera_vector
.L194ab9:
	call activate_custom_camera
	jmp .L194b38
.L194ac0:
	lea rdi, [rip + aFpv]
	call get_data_file_status_text
	jmp .L194b20
.L194ace:
	lea rsi, [rbp - 92]
	lea rdi, [rbp - 44]
	vmovss xmm0, dword ptr [rsi + 8]
	vaddss xmm0, xmm0, dword ptr [rip + int_23fd10]
	vmovss dword ptr [rsi + 8], xmm0
	vmovss xmm0, dword ptr [rbp - 72]
	vaddss xmm0, xmm0, dword ptr [rip + int_24035c]
	vmovss dword ptr [rbp - 72], xmm0
	push 23
	pop rdx
	lea rcx, [rbp - 64]
	xor r8d, r8d
	xor r9d, r9d
	call cast_ray
	test eax, eax
	je .L194c4d
.L194b14:
	lea rdi, [rip + aNoFlatGroundIn]
	call translate_text
.L194b20:
	mov rdi, rax
	call show_refusal_message
.L194b28:
	mov dword ptr [rip + is_custom_camera_view_active], 0
	inc dword ptr [rip + game_native_call_count]
.L194b38:
	add rsp, 208
	pop rbx
	pop r14
	pop rbp
	ret
.L194b44:
	cmp ebx, 4
	je .L194c2f
	cmp ebx, 3
	je .L194b98
	cmp ebx, 2
	jne .L194ab9
	mov eax, dword ptr [rip + camera_view_field_of_view]
	lea rsi, [rbp - 64]
	mov edi, NATIVE_ATTACH_CAM_TO_ENTITY
	xor edx, edx
	vcvtsi2ss xmm0, xmm15, eax
	mov dword ptr [rip + applied_camera_field_of_view], eax
	call call_camera_vector_native
	vmovss xmm0, dword ptr [rip + first_person_int_2404bc]
	push 1
	pop rsi
	mov edi, NATIVE_SET_CAM_ROT
	vxorps xmm1, xmm1, xmm1
	vxorps xmm2, xmm2, xmm2
	jmp .L194ab4
.L194b98:
	lea rdi, [rbp - 64]
	call get_entity_from_handle
	test rax, rax
	je .L194d38
	vmovss xmm1, dword ptr [rax + 80]
	vmovss xmm0, dword ptr [rax + 84]
	mov rbx, rax
	call atan2_approx
	or dword ptr [rip + camera_view_bone_index], -1
	vmovss dword ptr [rip + camera_view_yaw], xmm0
	vxorps xmm0, xmm0, xmm0
	vbroadcastss xmm1, dword ptr [rip + int_2402b4]
	vmovups ymmword ptr [rip + camera_view_smoothing_state], ymm0
	vmovups ymmword ptr [rip + first_person_data_2d7f98], ymm0
	vmovss xmm0, dword ptr [rbx + 80]
	vxorps xmm0, xmm0, xmm1
	vmovss xmm1, dword ptr [rbx + 84]
	vzeroupper
	call atan2_approx
	vmovss dword ptr [rip + camera_view_heading], xmm0
	and qword ptr [rsp], 0
	movsxd rdx, dword ptr [rip + camera_working_data]
	push 2
	pop rsi
	mov edi, NATIVE_SET_CAM_FOV
	mov ecx, 1107296256
	xor r8d, r8d
	xor r9d, r9d
	call call_native_with_arguments
	jmp .L194ab9
.L194c2f:
	vmovss xmm0, dword ptr [rip + int_240138]
	lea rsi, [rbp - 64]
	push 1
	pop rdx
	mov edi, NATIVE_POINT_CAM_AT_ENTITY
	call call_camera_vector_native
	jmp .L194ab9
.L194c4d:
	lea rdi, [rbp - 92]
	lea rsi, [rbp - 80]
	push 23
	pop rdx
	lea rcx, [rbp - 64]
	lea r8, [rbp - 176]
	xor r9d, r9d
	call cast_ray
	test eax, eax
	je .L194b14
	vmovss xmm0, dword ptr [rip + int_240138]
	vucomiss xmm0, dword ptr [rip + raycast_hit_position_z]
	ja .L194b14
	mov rax, qword ptr [rip + drone_physics_parameters]
	lea r14, [rbp - 176]
	vmovss xmm1, dword ptr [rbp - 28]
	mov rdi, r14
	vmovss xmm0, dword ptr [rax + 180]
	vaddss xmm0, xmm0, dword ptr [rip + int_240858]
	vaddss xmm0, xmm0, dword ptr [r14 + 8]
	vmovss dword ptr [r14 + 8], xmm0
	vmovss dword ptr [rbp - 68], xmm0
	vmovss xmm0, dword ptr [rbp - 32]
	mov rax, qword ptr [r14]
	mov ecx, dword ptr [r14 + 8]
	mov qword ptr [rip + drone_home_position_xy], rax
	mov dword ptr [rip + drone_home_position_z], ecx
	mov qword ptr [rip + free_camera_position_xy], rax
	mov dword ptr [rip + free_camera_position_z], ecx
	call reset_drone_at_position
	mov byte ptr [rip + is_drone_tick_requested], 0
	lea rdi, [rip + long_2d8660]
	mov ecx, 508
	xor eax, eax
	mov edx, dword ptr [rip + drone_combo_score]
	rep stosb byte ptr es:[rdi], al
	lea rdi, [rip + aFpvSAtDDD]
	xor eax, eax
	vcvttss2si ecx, dword ptr [r14 + 4]
	vcvttss2si r8d, dword ptr [rbp - 68]
	mov dword ptr [rip + drone_combo_score], edx
	vcvttss2si edx, dword ptr [r14]
	mov rsi, qword ptr [rip + drone_physics_parameters]
	call write_log_line
	jmp .L19489c
.L194d38:
	mov dword ptr [rip + camera_second_view_state], 0
	inc dword ptr [rip + game_native_call_count]
	call finish_pending_load_scene
	jmp .L194b38
	.size start_camera_view, . - start_camera_view
.endif

// Shows button hints, blocks game controls and handles leaving the camera view.
.ifndef FROM_C_update_camera_controls
	.section .text.update_camera_controls,"ax",@progbits
	.globl update_camera_controls
	.type update_camera_controls,@function
update_camera_controls:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 128
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [rbp - 48], ymm0
	cmp dword ptr [rip + is_menu_open], 0
	jne .L194d9c
	cmp dword ptr [rip + is_game_input_blocked], 0
	jne .L194d9c
	lea rdi, [rip + first_person_data_27da40]
	push 45
	pop rsi
	vzeroupper
	call call_native_for_hash_list
	lea rdi, [rip + first_person_data_27db00]
	push 39
	pop rsi
	call call_native_for_hash_list
.L194d9c:
	or dword ptr [rip + weapon_effect_flags], 3074
	xor eax, eax
	cmp dword ptr [rip + is_menu_open], 0
	jne .L194dd4
	cmp dword ptr [rip + is_game_input_blocked], 0
	jne .L194dd4
	test dword ptr [rip + game_blocking_state_flags], 12
	jne .L194dd4
	mov eax, 271
	bextr eax, dword ptr [rip + pressed_pad_buttons], eax
.L194dd4:
	test eax, eax
	je .L194dfe
	cmp dword ptr [rip + first_person_int_2d7fb8], 0
	jne .L194dfe
	mov dword ptr [rip + first_person_int_2d7fb8], 1
	add rsp, 128
	pop rbx
	pop r14
	pop rbp
	vzeroupper
	jmp teleport_to_free_camera
.L194dfe:
	mov dword ptr [rip + first_person_int_2d7fb8], eax
	mov eax, dword ptr [rip + menu_frame_counter]
	sub eax, dword ptr [rip + int_2d8010]
	cmp eax, 3
	jb .L194edf
	vmovss xmm0, dword ptr [GAME_DC26980]
	lea r14, [rbp - 60]
	lea rbx, [rbp - 48]
	mov edi, NATIVE_GET_FRAME_TIME
	xor esi, esi
	xor edx, edx
	mov rcx, rbx
	vmovss dword ptr [r14], xmm0
	vmovss xmm0, dword ptr [GAME_DC26984]
	vmovss dword ptr [r14 + 4], xmm0
	vmovss xmm0, dword ptr [GAME_DC26988]
	vmovss dword ptr [r14 + 8], xmm0
	vzeroupper
	call call_native_guarded
	vmovss xmm0, dword ptr [rbx]
	mov rdi, r14
	call move_free_camera
	vmovss xmm0, dword ptr [rip + free_camera_position_xy]
	vmovss xmm1, dword ptr [rip + data_2d7fe4]
	vmovss xmm2, dword ptr [rip + free_camera_position_z]
	mov edi, NATIVE_SET_CAM_COORD
	xor esi, esi
	call set_camera_vector
	push 2
	pop r14
	lea rsi, [rbp - 96]
	mov qword ptr [rsi], r14
	push 1
	pop rdx
	mov edi, NATIVE_GET_GAMEPLAY_CAM_ROT
	mov rcx, rbx
	call call_native_guarded
	vmovaps xmm0, xmmword ptr [rbx]
	movsxd rax, dword ptr [rip + camera_working_data]
	lea rsi, [rbp - 144]
	mov qword ptr [rsi], rax
	vmovups xmmword ptr [rsi + 8], xmm0
	mov qword ptr [rsi + 24], r14
	and qword ptr [rsi + 32], 0
	push 5
	pop rdx
	mov edi, NATIVE_SET_CAM_ROT
	mov rcx, rbx
	call call_native_guarded
.L194edf:
	cmp dword ptr [rip + teleport_state], 0
	jne .L194f26
	vmovss xmm0, dword ptr [rip + free_camera_position_z]
	vmovsd xmm1, qword ptr [rip + free_camera_position_xy]
	lea rsi, [rbp - 96]
	vmovsd qword ptr [rsi], xmm1
	vmovss dword ptr [rsi + 8], xmm0
	and dword ptr [rsi + 12], 0
	vxorps xmm0, xmm0, xmm0
	vmovaps xmmword ptr [rsi + 16], xmm0
	push 4
	pop rdx
	lea rcx, [rbp - 48]
	mov edi, NATIVE_SET_FOCUS_POS_AND_VEL
	vzeroupper
	call call_native_guarded
.L194f26:
	add rsp, 128
	pop rbx
	pop r14
	pop rbp
	vzeroupper
	ret
	.size update_camera_controls, . - update_camera_controls
.endif

// Computes and applies the camera position and angle around the subject.
.ifndef FROM_C_update_orbit_camera
	.section .text.update_orbit_camera,"ax",@progbits
	.globl update_orbit_camera
	.type update_orbit_camera,@function
update_orbit_camera:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 144
	vxorps xmm0, xmm0, xmm0
	lea rdi, [rbp - 128]
	lea rsi, [rbp - 32]
	mov qword ptr [rbp - 104], 2
	vmovups ymmword ptr [rbp - 160], ymm0
	vzeroupper
	call get_player_position
	test eax, eax
	je .L19511f
	mov eax, dword ptr [rip + applied_camera_field_of_view]
	cmp eax, dword ptr [rip + camera_view_field_of_view]
	je .L194f9d
	mov eax, dword ptr [rip + camera_view_field_of_view]
	lea rsi, [rbp - 128]
	mov edi, NATIVE_ATTACH_CAM_TO_ENTITY
	xor edx, edx
	vcvtsi2ss xmm0, xmm15, eax
	mov dword ptr [rip + applied_camera_field_of_view], eax
	call call_camera_vector_native
.L194f9d:
	lea rsi, [rbp - 104]
	push 1
	pop rbx
	lea r14, [rbp - 160]
	mov edi, NATIVE_GET_GAMEPLAY_CAM_ROT
	mov edx, ebx
	mov rcx, r14
	call call_native_guarded
	vmovss xmm0, dword ptr [r14]
	vmovss xmm2, dword ptr [r14 + 8]
	mov edi, NATIVE_SET_CAM_ROT
	vxorps xmm1, xmm1, xmm1
	mov esi, ebx
	vmovss dword ptr [rbp - 96], xmm0
	vmovss xmm0, dword ptr [rip + first_person_int_2404bc]
	vmovaps xmmword ptr [rbp - 48], xmm2
	call set_camera_vector
	vmovaps xmm2, xmmword ptr [rbp - 48]
	vucomiss xmm2, dword ptr [rip + int_240844]
	jbe .L195000
	vaddss xmm0, xmm2, dword ptr [rip + int_240700]
	jmp .L195017
.L195000:
	vaddss xmm0, xmm2, dword ptr [rip + int_23fc04]
	vcmpltss xmm1, xmm2, dword ptr [rip + int_240560]
	vblendvps xmm0, xmm2, xmm0, xmm1
.L195017:
	vmovaps xmmword ptr [rbp - 48], xmm0
	vmovss xmm0, dword ptr [rip + int_23fc18]
	vmovss xmm2, dword ptr [rbp - 96]
	vmovss xmm1, dword ptr [rip + int_23ff68]
	vbroadcastss xmm3, dword ptr [rip + int_23ff68]
	vmaxss xmm0, xmm0, xmm2
	vcmpltss xmm1, xmm1, xmm2
	vblendvps xmm0, xmm0, xmm3, xmm1
	vmovaps xmmword ptr [rbp - 80], xmm0
	call cos_approx
	vmulss xmm0, xmm0, dword ptr [rip + int_2400c4]
	vmovss xmm4, dword ptr [rip + int_240258]
	vmovaps xmm3, xmmword ptr [rbp - 48]
	vbroadcastss xmm1, dword ptr [rip + int_23fd10]
	vbroadcastss xmm2, dword ptr [rip + int_24055c]
	vmovaps xmmword ptr [rbp - 96], xmm0
	vcmpltss xmm0, xmm4, xmm3
	vblendvps xmm0, xmm2, xmm1, xmm0
	vfmadd213ss xmm0, xmm4, xmm3
	call cos_approx
	vmovaps xmmword ptr [rbp - 64], xmm0
	vmovss xmm0, dword ptr [rip + int_240258]
	vaddss xmm0, xmm0, dword ptr [rbp - 80]
	call cos_approx
	vmovss dword ptr [rbp - 80], xmm0
	vbroadcastss xmm0, dword ptr [rip + int_2402b4]
	mov rax, qword ptr [rbp - 32]
	vxorps xmm0, xmm0, xmmword ptr [rbp - 64]
	mov qword ptr [rip + orbit_guide_target_point], rax
	mov eax, dword ptr [rbp - 24]
	mov dword ptr [rip + first_person_int_2d8000], eax
	vmovaps xmmword ptr [rbp - 64], xmm0
	vmovaps xmm0, xmmword ptr [rbp - 48]
	call cos_approx
	vmovaps xmm2, xmmword ptr [rbp - 64]
	vmovsd xmm1, qword ptr [rbp - 32]
	vinsertps xmm0, xmm2, xmm0, 28
	vbroadcastss xmm2, dword ptr [rbp - 96]
	vfmadd213ps xmm2, xmm0, xmm1
	vmovss xmm0, dword ptr [rip + int_2400c4]
	vmovlps qword ptr [rip + first_person_long_2d8004], xmm2
	vmovss xmm2, dword ptr [rbp - 80]
	vfmadd213ss xmm2, xmm0, dword ptr [rbp - 24]
	vmovss dword ptr [rip + first_person_int_2d800c], xmm2
.L19511f:
	add rsp, 144
	pop rbx
	pop r14
	pop rbp
	ret
	.size update_orbit_camera, . - update_orbit_camera
.endif

// Changes camera distance from input and repositions it.
.ifndef FROM_C_update_camera_zoom_position
	.section .text.update_camera_zoom_position,"ax",@progbits
	.globl update_camera_zoom_position
	.type update_camera_zoom_position,@function
update_camera_zoom_position:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 88
	vxorps xmm0, xmm0, xmm0
	lea rdi, [rbp - 96]
	lea rsi, [rbp - 28]
	vmovups ymmword ptr [rbp - 80], ymm0
	vzeroupper
	call get_player_position
	test eax, eax
	je .L195278
	lea rbx, [rbp - 80]
	mov edi, NATIVE_GET_FRAME_TIME
	xor esi, esi
	xor edx, edx
	mov rcx, rbx
	call call_native_guarded
	vmovss xmm0, dword ptr [rbx]
	vmovss xmm2, dword ptr [rip + int_240460]
	vxorps xmm3, xmm3, xmm3
	vcmpless xmm1, xmm0, dword ptr [rip + int_240764]
	vblendvps xmm1, xmm2, xmm0, xmm1
	vcmpltss xmm0, xmm3, xmm0
	vblendvps xmm1, xmm2, xmm1, xmm0
	vcvtsi2ss xmm0, xmm15, dword ptr [rip + first_person_int_2cb610]
	vmulss xmm0, xmm0, dword ptr [rip + int_240a68]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x71,0xa9,0x05,0xc7,0x2d,0x14,0x00
.else
	.byte 0xc4,0xe2,0x71,0xa9,0x05,0x90,0x29,0x14,0x00
.endif
	mov eax, dword ptr [rip + first_person_int_2cb614]
	cmp eax, 2
	jge .L1951c2
	vmovss xmm1, dword ptr [rip + int_2401d4]
	jmp .L1951ca
.L1951c2:
	vcvtsi2ss xmm1, xmm15, dword ptr [rip + first_person_int_2cb614]
.L1951ca:
	vucomiss xmm0, dword ptr [rip + int_240844]
	vmovss dword ptr [rbp - 12], xmm1
	jbe .L1951e3
	vaddss xmm0, xmm0, dword ptr [rip + int_240700]
	jmp .L1951fa
.L1951e3:
	vaddss xmm1, xmm0, dword ptr [rip + int_23fc04]
	vcmpltss xmm2, xmm0, dword ptr [rip + int_240560]
	vblendvps xmm0, xmm0, xmm1, xmm2
.L1951fa:
	vmovss dword ptr [rip + first_person_int_2d7f74], xmm0
	vmovaps xmmword ptr [rbp - 48], xmm0
	call cos_approx
	vmovss xmm1, dword ptr [rip + int_240258]
	vmovaps xmm4, xmmword ptr [rbp - 48]
	vbroadcastss xmm2, dword ptr [rip + int_23fd10]
	vbroadcastss xmm3, dword ptr [rip + int_24055c]
	vmovss dword ptr [rbp - 16], xmm0
	vcmpltss xmm0, xmm1, xmm4
	vblendvps xmm0, xmm3, xmm2, xmm0
	vfmadd213ss xmm0, xmm1, xmm4
	call cos_approx
	vmovss xmm1, dword ptr [rbp - 12]
	vmovss xmm3, dword ptr [rbp - 16]
	mov edi, NATIVE_SET_CAM_COORD
	xor esi, esi
	vfmadd213ss xmm3, xmm1, dword ptr [rbp - 28]
	vfmadd213ss xmm1, xmm0, dword ptr [rbp - 24]
	vmovss xmm0, dword ptr [rbp - 20]
	vaddss xmm2, xmm0, dword ptr [rip + int_23ff68]
	vmovaps xmm0, xmm3
	call set_camera_vector
.L195278:
	add rsp, 88
	pop rbx
	pop rbp
	ret
	.size update_camera_zoom_position, . - update_camera_zoom_position
.endif

// Per frame places the first person camera at the player and turns the player with it.
.ifndef FROM_C_update_first_person_camera
	.section .text.update_first_person_camera,"ax",@progbits
	.globl update_first_person_camera
	.type update_first_person_camera,@function
update_first_person_camera:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 248
	vxorps xmm0, xmm0, xmm0
	lea rdi, [rbp - 224]
	lea rsi, [rbp - 236]
	vmovups ymmword ptr [rbp - 272], ymm0
	vzeroupper
	call get_player_position
	test eax, eax
	je .L19534c
	lea rdi, [rbp - 224]
	call get_entity_from_handle
	test rax, rax
	je .L195337
	cmp dword ptr [rip + is_camera_holding_subject], 0
	mov rbx, rax
	je .L1952fa
	mov rax, qword ptr [rbp - 224]
	cmp rax, qword ptr [rip + camera_subject_handle]
	jne .L195337
	mov rax, qword ptr [rbp - 216]
	cmp rax, qword ptr [rip + data_2d7fc8]
	jne .L195337
.L1952fa:
	vxorps xmm0, xmm0, xmm0
	and dword ptr [rbp - 164], 0
	vmovups xmmword ptr [rbp - 180], xmm0
	test byte ptr [rbx + 176], 16
	je .L19535e
	mov rax, qword ptr [rbx]
	mov rdi, rbx
	call qword ptr [rax + 176]
	test rax, rax
	je .L19535e
	mov r15, qword ptr [rax]
	mov rdi, qword ptr [rax + 24]
	mov r12d, dword ptr [rax + 472]
	jmp .L195366
.L195337:
	mov dword ptr [rip + camera_second_view_state], 0
	inc dword ptr [rip + game_native_call_count]
	call finish_pending_load_scene
.L19534c:
	add rsp, 248
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L19535e:
	xor edi, edi
	xor r15d, r15d
	xor r12d, r12d
.L195366:
	test r15, r15
	mov qword ptr [rbp - 160], rbx
	mov qword ptr [rbp - 144], 0
	setne al
	test rdi, rdi
	setne cl
	and cl, al
	lea eax, [r12 - 1]
	cmp eax, 4095
	setb al
	and al, cl
	cmp al, 1
	jne .L1953a3
	call get_drawable_bounds_cache
	mov r14, rax
	jmp .L1953a6
.L1953a3:
	xor r14d, r14d
.L1953a6:
	mov eax, dword ptr [rbp - 228]
	lea rcx, [rbp - 180]
	mov rdx, qword ptr [rbp - 236]
	vxorps xmm1, xmm1, xmm1
	xor r13d, r13d
	mov qword ptr [rbp - 96], r12
	mov dword ptr [rbp - 112], 0
	mov dword ptr [rcx - 4], eax
	imul eax, r12d, 96
	mov qword ptr [rcx - 12], rdx
	lea rax, [r15 + rax + 48]
	mov qword ptr [rbp - 208], rax
	imul eax, r12d, 48
	lea r15, [r15 + rax + 64]
.L1953ec:
	test r14, r14
	je .L19551c
	movsx rax, word ptr [r14 + 18]
	cmp r13, rax
	jge .L195532
	movzx ebx, word ptr [r14 + 2*r13 + 22]
	mov rax, qword ptr [r14 + 8]
	vmovss dword ptr [rbp - 80], xmm1
	imul rcx, rbx, 80
	mov rsi, qword ptr [rax + rcx + 48]
	test rsi, rsi
	je .L195433
	xor edi, edi
	call update_joaat_hash
	mov edi, eax
	call finish_joaat_hash
	mov r12d, eax
	jmp .L195436
.L195433:
	xor r12d, r12d
.L195436:
	movsx rax, word ptr [r14 + 20]
	cmp r13, rax
	je .L19545b
	cmp r12d, 2167660057
	je .L19545b
	cmp r12d, 1053014839
	je .L19545b
	cmp r12d, 2949526387
	jne .L1954b8
.L19545b:
	mov rax, qword ptr [rbp - 208]
	movsx eax, word ptr [rax + 2*rbx]
	cmp dword ptr [rbp - 96], eax
	jbe .L1954b8
	cdqe
	mov rdi, qword ptr [rbp - 160]
	lea rsi, [rbp - 56]
	imul rax, rax, 48
	vmovss xmm0, dword ptr [r15 + rax]
	vmovss xmm1, dword ptr [r15 + rax + 4]
	vmovss xmm2, dword ptr [r15 + rax + 8]
	call transform_bound_vertex
	vmovss xmm1, dword ptr [rbp - 56]
	vmovss xmm0, dword ptr [rbp - 48]
	vaddss xmm1, xmm1, dword ptr [rbp - 52]
	vaddss xmm1, xmm1, xmm0
	vmovd eax, xmm1
	and eax, 2147483647
	cmp eax, 2139095039
	jle .L1954c5
.L1954b8:
	vmovss xmm1, dword ptr [rbp - 80]
.L1954bd:
	inc r13
	jmp .L1953ec
.L1954c5:
	vmovss xmm1, dword ptr [rbp - 80]
	movsx rax, word ptr [r14 + 20]
	cmp r13, rax
	jne .L1954f4
	mov eax, dword ptr [rbp - 48]
	mov rdx, qword ptr [rbp - 56]
	lea rcx, [rbp - 180]
	mov dword ptr [rcx + 8], eax
	mov qword ptr [rcx], rdx
	push 1
	pop rax
	mov qword ptr [rbp - 144], rax
	jmp .L1954bd
.L1954f4:
	cmp r12d, 2167660057
	jne .L195513
	mov eax, dword ptr [rbp - 48]
	mov rcx, qword ptr [rbp - 56]
	mov dword ptr [rbp - 184], eax
	mov qword ptr [rbp - 192], rcx
	jmp .L1954bd
.L195513:
	inc dword ptr [rbp - 112]
	vaddss xmm1, xmm0, xmm1
	jmp .L1954bd
.L19551c:
	and qword ptr [rbp - 168], 0
	vxorps xmm0, xmm0, xmm0
	mov r15b, 1
	vmovss dword ptr [rbp - 80], xmm0
	jmp .L195569
.L195532:
	mov eax, dword ptr [rbp - 112]
	vmovss dword ptr [rbp - 168], xmm1
	mov dword ptr [rbp - 164], eax
	test eax, eax
	sete r15b
	je .L19555b
	vcvtsi2ss xmm0, xmm15, eax
	vdivss xmm1, xmm1, xmm0
	vmovss dword ptr [rbp - 168], xmm1
.L19555b:
	cmp dword ptr [rbp - 144], 0
	vmovss dword ptr [rbp - 80], xmm1
	jne .L19559b
.L195569:
	mov eax, dword ptr [rbp - 184]
	lea rcx, [rbp - 180]
	mov dword ptr [rcx + 8], eax
	mov rax, qword ptr [rbp - 192]
	mov qword ptr [rcx], rax
	vmovss xmm0, dword ptr [rbp - 172]
	vaddss xmm0, xmm0, dword ptr [rip + int_2405fc]
	vmovss dword ptr [rbp - 172], xmm0
.L19559b:
	lea r14, [rbp - 272]
	mov edi, NATIVE_GET_FRAME_TIME
	xor esi, esi
	xor edx, edx
	mov rcx, r14
	call call_native_guarded
	vmovss xmm0, dword ptr [r14]
	vmovss xmm3, dword ptr [rip + int_240460]
	vxorps xmm2, xmm2, xmm2
	vcmpless xmm1, xmm0, dword ptr [rip + int_240764]
	vblendvps xmm4, xmm3, xmm0, xmm1
	vxorps xmm1, xmm1, xmm1
	vmovaps xmmword ptr [rbp - 208], xmm1
	vcmpltss xmm1, xmm2, xmm0
	cmp dword ptr [rip + is_menu_open], 0
	je .L195653
	vcvtsd2ss xmm3, xmm15, qword ptr [rip + screen_stage_width]
	vmovss xmm0, dword ptr [rip + int_23ff14]
	vmovaps xmmword ptr [rbp - 112], xmm1
	vmovaps xmmword ptr [rbp - 96], xmm4
	vsubss xmm0, xmm0, xmm3
	vcvtsd2ss xmm2, xmm15, qword ptr [rip + screen_stage_height]
	vmovss dword ptr [rbp - 144], xmm3
	vsubss xmm0, xmm0, xmm2
	vmovss dword ptr [rbp - 44], xmm0
	mov edi, dword ptr [rip + menu_page_number]
	call is_special_menu_row_kind
	test eax, eax
	je .L195664
	vmovsd xmm0, qword ptr [rip + menu_left_edge]
	vmovss xmm4, dword ptr [rbp - 144]
	vcvtss2sd xmm1, xmm4, xmm4
	vucomisd xmm1, xmm0
	jbe .L19567b
	vcvtsd2ss xmm4, xmm0, xmm0
	jmp .L19566c
.L195653:
	vxorps xmm0, xmm0, xmm0
	vmovaps xmmword ptr [rbp - 144], xmm0
	jmp .L19571e
.L195664:
	vmovss xmm4, dword ptr [rbp - 144]
.L19566c:
	vmovss xmm2, dword ptr [rip + int_23ff14]
	vmovss xmm5, dword ptr [rbp - 44]
	jmp .L195693
.L19567b:
	vaddsd xmm0, xmm0, qword ptr [rip + menu_panel_width]
	vmovss xmm2, dword ptr [rip + int_23ff14]
	vcvtsd2ss xmm0, xmm0, xmm0
	vsubss xmm5, xmm2, xmm0
.L195693:
	vdivss xmm0, xmm4, xmm2
	vdivss xmm2, xmm5, xmm2
	vmovss xmm1, dword ptr [rip + int_23fd10]
	vmovss xmm3, dword ptr [rip + int_23ffc8]
	vcmpnless xmm4, xmm5, xmm4
	vsubss xmm0, xmm1, xmm0
	vaddss xmm2, xmm2, xmm3
	vblendvps xmm0, xmm0, xmm2, xmm4
	vminss xmm1, xmm1, xmm0
	vcmpltss xmm0, xmm0, xmm3
	vbroadcastss xmm3, dword ptr [rip + int_23ffc8]
	vblendvps xmm0, xmm1, xmm3, xmm0
	vmovaps xmmword ptr [rbp - 144], xmm0
	cmp dword ptr [rip + is_game_input_blocked], 0
	jne .L19570c
	mov eax, dword ptr [rip + pressed_pad_buttons]
	mov ecx, dword ptr [rip + pressed_pad_buttons]
	shl ecx, 23
	sar ecx, 31
	bt eax, 9
	adc ecx, 0
	vcvtsi2ss xmm0, xmm15, ecx
	vmovaps xmmword ptr [rbp - 208], xmm0
.L19570c:
	vmovss xmm3, dword ptr [rip + int_240460]
	vmovaps xmm4, xmmword ptr [rbp - 96]
	vmovaps xmm1, xmmword ptr [rbp - 112]
.L19571e:
	vblendvps xmm0, xmm3, xmm4, xmm1
	vmovaps xmmword ptr [rbp - 96], xmm0
	mov eax, dword ptr [rip + menu_page_number]
	mov edi, dword ptr [rip + selected_menu_row]
	cmp dword ptr [rip + is_menu_open], 0
	je .L195788
	lea ecx, [rax - 157]
	xor r14d, r14d
	cmp ecx, 2
	jb .L1957db
	push 2
	pop r12
	cmp eax, 27
	je .L19579a
	cmp eax, 120
	jne .L1957cb
	lea eax, [rdi - 11]
	cmp eax, -10
	jb .L1957db
	imul rax, rdi, 24
	lea rcx, [rip + data_222860]
	mov al, byte ptr [rax + rcx - 8]
	test al, al
	je .L1957db
	xor r14d, r14d
	cmp al, 2
	sete r14b
	or r14d, 2
	jmp .L1957db
.L195788:
	mov eax, dword ptr [rip + camera_view_bone_index]
	test eax, eax
	push 2
	pop r14
	cmovns r14d, eax
	jmp .L1957db
.L19579a:
	cmp edi, 4
	jl .L1957d8
	mov ebx, dword ptr [rip + first_person_option_choice]
	add edi, -4
	call find_active_toggle_entry
	test ebx, ebx
	je .L195e1d
	cmp eax, 6
	jl .L1957d8
	push 1
	pop rcx
	cmp eax, 20
	jae .L195fa0
	mov r14d, ecx
	jmp .L1957db
.L1957cb:
	cmp dword ptr [rip + dress_target_mode], 0
	je .L195dd9
.L1957d8:
	mov r14d, r12d
.L1957db:
	movzx edi, byte ptr [rip + right_stick_x]
	add edi, -128
	call apply_stick_deadzone
	vmovss dword ptr [rbp - 44], xmm0
	mov edi, 128
	movzx eax, byte ptr [rip + right_stick_y]
	sub edi, eax
	call apply_stick_deadzone
	mov r12d, dword ptr [rip + camera_view_bone_index]
	vmovss dword ptr [rbp - 112], xmm0
	cmp r14d, r12d
	jne .L19582a
	vmovss xmm0, dword ptr [rip + camera_view_smoothing_state]
	vmovss dword ptr [rbp - 116], xmm0
	vmovss xmm0, dword ptr [rip + first_person_data_2d7f88]
	jmp .L195896
.L19582a:
	cmp r14d, 5
	sete al
	cmp r12d, 5
	setne cl
	xor cl, al
	jne .L195859
	vmovss xmm0, dword ptr [rip + camera_view_yaw]
	vaddss xmm0, xmm0, dword ptr [rip + int_240844]
	call wrap_angle
	vmovss dword ptr [rip + camera_view_yaw], xmm0
.L195859:
	movsxd rax, r14d
	lea rcx, [rip + first_person_data_27df58]
	mov dword ptr [rip + camera_view_bone_index], r14d
	movzx ecx, byte ptr [rax + rcx]
	vcvtsi2ss xmm0, xmm15, ecx
	vmulss xmm0, xmm0, dword ptr [rip + int_240a68]
	lea rcx, [rip + first_person_data_27df5e]
	movzx eax, byte ptr [rax + rcx]
	vmovss dword ptr [rbp - 116], xmm0
	vcvtsi2ss xmm0, xmm15, eax
	vmulss xmm0, xmm0, dword ptr [rip + int_240764]
.L195896:
	vmovss dword ptr [rbp - 120], xmm0
	vmovaps xmm0, xmmword ptr [rbp - 96]
	shr r12d, 31
	vmulss xmm1, xmm0, dword ptr [rbp - 44]
	vmovss xmm0, dword ptr [rip + first_person_int_2408ac]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x71,0xa9,0x05,0xc6,0x26,0x14,0x00
.else
	.byte 0xc4,0xe2,0x71,0xa9,0x05,0x8f,0x22,0x14,0x00
.endif
	call wrap_angle
	vmovss xmm1, dword ptr [rbp - 112]
	vmovaps xmm2, xmmword ptr [rbp - 96]
	vmovaps xmm4, xmmword ptr [rbp - 208]
	vmovss xmm3, dword ptr [rip + int_24046c]
	vmovsd xmm5, qword ptr [rip + first_person_long_241d10]
	vmovss dword ptr [rip + camera_view_yaw], xmm0
	vxorps xmm6, xmm6, xmm6
	lea eax, [r14 - 3]
	xor ecx, ecx
	vmulss xmm1, xmm1, dword ptr [rip + first_person_int_2404c0]
	vfmadd213ss xmm4, xmm2, dword ptr [rbp - 116]
	vmulss xmm2, xmm2, xmm1
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x69,0xa9,0x1d,0x2a,0xa8,0x0a,0x00
.else
	.byte 0xc4,0xe2,0x69,0xa9,0x1d,0x6f,0xa8,0x0a,0x00
.endif
	vmovss xmm1, dword ptr [rip + int_23fd10]
	vfmadd213ss xmm3, xmm2, xmm1
	vfmadd213ss xmm3, xmm2, xmm1
	vmulss xmm2, xmm3, dword ptr [rbp - 120]
.if GAME_VERSION == 1002
	.byte 0xc5,0xfb,0x12,0x1d,0xe3,0xd0,0x0a,0x00
.else
	.byte 0xc5,0xfb,0x12,0x1d,0x0c,0xd1,0x0a,0x00
.endif
	vinsertps xmm2, xmm4, xmm2, 16
	vcmpltps xmm4, xmm2, xmm3
	vminps xmm2, xmm5, xmm2
	vblendvps xmm2, xmm2, xmm3, xmm4
	vmovss xmm3, dword ptr [rbp - 172]
	vmovshdup xmm4, xmm2
	vmovaps xmmword ptr [rbp - 112], xmm2
	vmovlps qword ptr [rip + camera_view_smoothing_state], xmm2
	vmovss xmm2, dword ptr [rbp - 184]
	vmovaps xmmword ptr [rbp - 208], xmm4
	vaddss xmm4, xmm4, dword ptr [rip + int_24084c]
	vdivss xmm4, xmm4, dword ptr [rip + int_23ff80]
	vminss xmm5, xmm1, xmm4
	vcmpltss xmm4, xmm4, xmm6
	vandnps xmm4, xmm4, xmm5
.L195988:
	cmp rcx, 3
	je .L1959c4
	cmp eax, 1
	ja .L19599e
	vmovss xmm5, dword ptr [rbp + 4*rcx - 192]
	jmp .L1959b9
.L19599e:
	vmovss xmm5, dword ptr [rbp + 4*rcx - 192]
	vmovss xmm6, dword ptr [rbp + 4*rcx - 180]
	vsubss xmm5, xmm5, xmm6
	vfmadd213ss xmm5, xmm4, xmm6
.L1959b9:
	vmovss dword ptr [rbp + 4*rcx - 56], xmm5
	inc rcx
	jmp .L195988
.L1959c4:
	vsubss xmm2, xmm3, xmm2
	cmp eax, 2
	jae .L195a13
	test r15b, r15b
	je .L195a37
	vmovss xmm4, dword ptr [rip + int_240034]
	vcmpltss xmm5, xmm2, dword ptr [rip + int_240980]
	vbroadcastss xmm6, dword ptr [rip + int_240980]
	xor eax, eax
	cmp r14d, 3
	lea rcx, [rip + first_person_data_242a18]
	sete al
	vmovss xmm3, dword ptr [rcx + 4*rax]
	vminss xmm4, xmm4, xmm2
	vblendvps xmm4, xmm4, xmm6, xmm5
	vfnmadd213ss xmm4, xmm3, dword ptr [rbp - 48]
	jmp .L195a29
.L195a13:
	vaddss xmm3, xmm4, dword ptr [rip + int_23fd10]
	vmovss xmm4, dword ptr [rip + int_240528]
	vfmadd213ss xmm4, xmm3, dword ptr [rbp - 48]
.L195a29:
	mov rbx, qword ptr [rbp - 160]
	vmovss dword ptr [rbp - 48], xmm4
	jmp .L195a73
.L195a37:
	cmp r14d, 3
	je .L195a4c
	vmovss xmm3, dword ptr [rbp - 80]
	vaddss xmm3, xmm3, dword ptr [rip + int_2400cc]
	jmp .L195a67
.L195a4c:
	vmovss xmm3, dword ptr [rbp - 80]
	vaddss xmm4, xmm3, dword ptr [rbp - 48]
	vmovss xmm3, dword ptr [rip + int_240138]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x59,0xa9,0x1d,0x41,0xac,0x0a,0x00
.else
	.byte 0xc4,0xe2,0x59,0xa9,0x1d,0x82,0xac,0x0a,0x00
.endif
.L195a67:
	mov rbx, qword ptr [rbp - 160]
	vmovss dword ptr [rbp - 48], xmm3
.L195a73:
	vmovss xmm4, dword ptr [rbp - 52]
	vmovss xmm3, dword ptr [rbp - 56]
	xor eax, eax
	lea rdx, [rip + first_person_data_2434f0]
	vsubss xmm4, xmm4, dword ptr [rip + first_person_int_2d7fa4]
	vsubss xmm3, xmm3, dword ptr [rip + first_person_data_2d7fa0]
	vmulss xmm4, xmm4, xmm4
	vfmadd231ss xmm4, xmm3, xmm3
	vucomiss xmm4, dword ptr [rip + int_23fd10]
	setae al
	xor ecx, ecx
	or r12d, eax
	lea rax, [rip + data_243cb0]
	sete cl
	vmovss xmm7, dword ptr [rax + 4*rcx]
	xor eax, eax
	lea rcx, [rip + camera_working_data]
.L195ac7:
	cmp rax, 3
	je .L195b1f
	xor esi, esi
	cmp rax, 2
	sete dil
	test r12d, r12d
	je .L195ae2
	vmovaps xmm3, xmm1
	jmp .L195aea
.L195ae2:
	mov sil, dil
	vmovss xmm3, dword ptr [rdx + 4*rsi]
.L195aea:
	vmovss xmm4, dword ptr [rbp + 4*rax - 56]
	vmovss xmm5, dword ptr [rcx + 4*rax + 64]
	vmovss xmm6, dword ptr [rcx + 4*rax + 76]
	vsubss xmm4, xmm4, xmm5
	vfmadd213ss xmm4, xmm3, xmm5
	vsubss xmm3, xmm4, xmm6
	vmovss dword ptr [rcx + 4*rax + 64], xmm4
	vfmadd213ss xmm3, xmm7, xmm6
	vmovss dword ptr [rcx + 4*rax + 76], xmm3
	inc rax
	jmp .L195ac7
.L195b1f:
	vdivss xmm1, xmm2, dword ptr [rip + int_23fe90]
	vmovss xmm2, dword ptr [rip + int_2405d8]
	vbroadcastss xmm3, dword ptr [rip + int_23fd10]
	xor eax, eax
	test r12d, r12d
	lea rcx, [rip + first_person_data_2428d8]
	vmovaps xmmword ptr [rbp - 96], xmm7
	sete al
	vminss xmm2, xmm2, xmm1
	vcmpltss xmm1, xmm1, dword ptr [rip + int_23fd10]
	vblendvps xmm1, xmm2, xmm3, xmm1
	vmovss xmm3, dword ptr [rip + first_person_data_2d7f9c]
	vsubss xmm1, xmm1, xmm3
	vfmadd132ss xmm1, xmm3, dword ptr [rcx + 4*rax]
	vmovss dword ptr [rip + first_person_data_2d7f9c], xmm1
	vmovaps xmmword ptr [rbp - 160], xmm1
	vmovss xmm1, dword ptr [rip + first_person_data_2d7f8c]
	vsubss xmm0, xmm0, xmm1
	vmovss dword ptr [rbp - 80], xmm1
	call wrap_angle
	vmovss xmm1, dword ptr [rbp - 80]
	vfmadd132ss xmm0, xmm1, dword ptr [rbp - 96]
	call wrap_angle
	vmovss dword ptr [rip + first_person_data_2d7f8c], xmm0
	vmovaps xmm1, xmmword ptr [rbp - 112]
	vmovaps xmm3, xmmword ptr [rbp - 96]
	vmovss dword ptr [rbp - 44], xmm0
	vmovss xmm2, dword ptr [rip + first_person_data_2d7f90]
	vsubss xmm1, xmm1, xmm2
	vfmadd213ss xmm1, xmm3, xmm2
	vmovaps xmm2, xmmword ptr [rbp - 160]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe3,0x69,0x0c,0x15,0xcf,0xb4,0x0a,0x00,0x0e
.else
	.byte 0xc4,0xe3,0x69,0x0c,0x15,0xf8,0xb4,0x0a,0x00,0x0e
.endif
	vmovss dword ptr [rip + first_person_data_2d7f90], xmm1
	vmovss dword ptr [rbp - 80], xmm1
	vmovaps xmm1, xmmword ptr [rbp - 208]
	vmovsd xmm4, qword ptr [rip + first_person_data_2d7f94]
	vinsertps xmm1, xmm1, dword ptr [rbp - 144], 16
	vfmsub213ps xmm2, xmm1, xmm4
	vbroadcastss xmm1, xmm3
	vfmadd213ps xmm1, xmm2, xmm4
	vmovaps xmmword ptr [rbp - 96], xmm1
	vmovlps qword ptr [rip + first_person_data_2d7f94], xmm1
	call cos_approx
	vmovss dword ptr [rbp - 208], xmm0
	vmovss xmm0, dword ptr [rbp - 44]
	vaddss xmm0, xmm0, dword ptr [rip + int_240258]
	call wrap_angle
	call cos_approx
	vmovss dword ptr [rbp - 160], xmm0
	vmovss xmm0, dword ptr [rbp - 80]
	call cos_approx
	vmovaps xmm1, xmmword ptr [rbp - 96]
	vmulss xmm0, xmm1, xmm0
	vmovss dword ptr [rbp - 144], xmm0
	vmovshdup xmm0, xmm1
	vmulss xmm0, xmm1, xmm0
	vmovss dword ptr [rbp - 112], xmm0
	vmovss xmm0, dword ptr [rip + int_240258]
	vaddss xmm0, xmm0, dword ptr [rbp - 80]
	call cos_approx
	vmulss xmm3, xmm0, dword ptr [rbp - 96]
	vmovss xmm0, dword ptr [rip + first_person_int_2d7fac]
	vmovss xmm2, dword ptr [rbp - 208]
	vmovss xmm4, dword ptr [rbp - 144]
	vmovss xmm1, dword ptr [rbp - 160]
	vmovss xmm5, dword ptr [rbp - 112]
	mov edi, NATIVE_SET_CAM_COORD
	xor esi, esi
	vfmadd231ss xmm0, xmm4, xmm2
	vfnmadd231ss xmm0, xmm5, xmm1
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x59,0xa9,0x0d,0xe2,0x22,0x14,0x00
.else
	.byte 0xc4,0xe2,0x59,0xa9,0x0d,0xab,0x1e,0x14,0x00
.endif
	vfmadd231ss xmm1, xmm5, xmm2
	vaddss xmm2, xmm3, dword ptr [rip + first_person_int_2d7fb4]
	call set_camera_vector
	vmovss xmm0, dword ptr [rip + first_person_data_2d7f90]
	vbroadcastss xmm1, dword ptr [rip + int_2402b4]
	vxorps xmm0, xmm0, xmm1
	vmovaps xmmword ptr [rbp - 80], xmm0
	vmovss xmm0, dword ptr [rip + first_person_data_2d7f8c]
	vaddss xmm0, xmm0, dword ptr [rip + int_240348]
	call wrap_angle
	vmovaps xmm2, xmm0
	push 1
	pop rsi
	vmovaps xmm0, xmmword ptr [rbp - 80]
	mov edi, NATIVE_SET_CAM_ROT
	vxorps xmm1, xmm1, xmm1
	call set_camera_vector
	vmovss xmm0, dword ptr [rip + first_person_data_2d7f94]
	and qword ptr [rsp], 0
	movsxd rdx, dword ptr [rip + camera_working_data]
	vaddss xmm0, xmm0, dword ptr [rip + int_24084c]
	vmaxss xmm0, xmm0, dword ptr [rip + int_2403e8]
	vmovd ecx, xmm0
	push 2
	pop rsi
	mov edi, NATIVE_SET_CAM_NEAR_CLIP
	xor r8d, r8d
	xor r9d, r9d
	call call_native_with_arguments
	vmovss xmm0, dword ptr [rbx + 80]
	vbroadcastss xmm1, dword ptr [rip + int_2402b4]
	vxorps xmm0, xmm0, xmm1
	vmovss xmm1, dword ptr [rbx + 84]
	call atan2_approx
	vmovss xmm1, dword ptr [rip + camera_view_heading]
	vsubss xmm0, xmm0, xmm1
	vmovss dword ptr [rbp - 80], xmm1
	call wrap_angle
	vbroadcastss xmm1, dword ptr [rip + int_240984]
	vandps xmm0, xmm0, xmm1
	vucomiss xmm0, dword ptr [rip + int_240858]
	jbe .L19534c
	vmovd xmm0, dword ptr [rbp - 80]
	lea rsi, [rbp - 224]
	vmovd ecx, xmm0
	push 3
	pop rdx
	mov edi, NATIVE_SET_ENTITY_HEADING
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	jmp .L19534c
.L195dd9:
	lea ecx, [rax - 22]
	cmp ecx, 9
	ja .L195e34
	lea rax, [rip + jpt_195DEF]
	movsxd rcx, dword ptr [rax + 4*rcx]
	add rcx, rax
	jmp rcx
	cmp dword ptr [rip + dress_target_mode], 0
	mov r14d, r12d
	setne al
	cmp edi, 3
	setge cl
	and cl, al
	movzx eax, cl
	lea eax, [rdi + rax - 4]
	cmp eax, 9
	ja .L1957db
	mov eax, eax
	jmp .L195ff1
.L195e1d:
	cmp eax, 38
	ja .L195f7f
	mov eax, eax
	lea rcx, [rip + first_person_data_27e380]
	jmp .L195ff8
.L195e34:
	cmp eax, 68
	je .L195e4f
	cmp eax, 214
	je .L195fde
	cmp eax, 255
	jne .L1957d8
.L195e4f:
	mov ecx, dword ptr [rip + open_submenu_index]
.L195e55:
	cmp ecx, 514
	ja .L1957d8
	mov ecx, ecx
	mov rax, qword ptr [rip + item_info_records]
	imul rcx, rcx, 20
	mov edx, dword ptr [rax + rcx]
	cmp edx, 2420881358
	je .L195fb1
	cmp edx, 2424853167
	je .L1957d8
	cmp edx, 2456782949
	je .L195fb1
	cmp edx, 2479913086
	je .L1957db
	cmp edx, 2894245227
	je .L1957d8
	cmp edx, 2981205392
	je .L1957db
	cmp edx, 3086216353
	je .L195f99
	cmp edx, 3323129377
	je .L19601f
	cmp edx, 3376847403
	je .L19601f
	cmp edx, 3764877471
	je .L1957d8
	cmp edx, 3784540190
	je .L195fb1
	cmp edx, 3828328183
	je .L195f99
	cmp edx, 3938320434
	je .L195f99
	cmp edx, 422456331
	je .L195f99
	cmp edx, 455796588
	je .L1957db
	cmp edx, 530786418
	je .L1957d8
	cmp edx, 676272421
	je .L195f99
	cmp edx, 1063893902
	je .L1957db
	cmp edx, 2145930910
	je .L195f99
	cmp edx, 1500363448
	je .L1957d8
	cmp edx, 2033822249
	je .L195f99
	cmp edx, 1358575123
	je .L1957db
	movzx eax, byte ptr [rax + rcx + 18]
	mov r14d, r12d
	cmp al, 9
	ja .L1957db
	jmp .L195ff1
.L195f7f:
	add eax, -70
	cmp eax, 23
	ja .L1957d8
	mov ecx, 12582913
	bt ecx, eax
	jae .L1957d8
.L195f99:
	push 1
	jmp .L196021
.L195fa0:
	mov r14d, r12d
	cmp eax, 28
	jb .L1957db
	cmp eax, 33
	jae .L196002
.L195fb1:
	push 3
	jmp .L196021
	cmp edi, dword ptr [rip + first_person_row_count]
	jae .L1957d8
	movsxd rax, dword ptr [rip + first_person_row_offset]
	movsxd rcx, edi
	lea rdx, [rip + data_27df70]
	add rcx, rax
	movzx ecx, word ptr [rdx + 2*rcx]
	jmp .L195e55
.L195fde:
	mov eax, dword ptr [rip + first_person_group_id]
	mov r14d, r12d
	cmp rax, 9
	ja .L1957db
.L195ff1:
	lea rcx, [rip + first_person_data_27e3e3]
.L195ff8:
	movzx r14d, byte ptr [rax + rcx]
	jmp .L1957db
.L196002:
	mov r14d, ecx
	cmp eax, 42
	jb .L1957db
	xor ecx, ecx
	cmp eax, 45
	setb cl
	lea r14d, [rcx + 4*rcx]
	jmp .L1957db
.L19601f:
	push 4
.L196021:
	pop r14
	jmp .L1957db
	.size update_first_person_camera, . - update_first_person_camera
.endif

// Draws a line between two world points while the camera mode is active.
.ifndef FROM_C_draw_camera_guide_line
	.section .text.draw_camera_guide_line,"ax",@progbits
	.globl draw_camera_guide_line
	.type draw_camera_guide_line,@function
draw_camera_guide_line:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 80
	mov esi, dword ptr [GAME_EAB6FE8]
	mov ebx, dword ptr [rip + esp_box_style]
	mov r14d, dword ptr [rip + selection_box_kind]
	cmp esi, 1
	ja .L19613e
	cmp dword ptr [rip + is_game_input_blocked], 0
	jne .L19613e
	test dword ptr [rip + game_blocking_state_flags], 12
	jne .L19613e
	lea rdi, [rbp - 96]
	vxorps xmm0, xmm0, xmm0
	call get_camera_view_matrix
	and dword ptr [rip + box_world_position_z], 0
	and qword ptr [rip + box_world_position_xy], 0
	or dword ptr [rip + selection_box_color_index], -1
	cmp dword ptr [rip + camera_view_mode], 2
	mov dword ptr [rip + esp_box_style], 24
	jne .L196131
	lea rsi, [rip + orbit_guide_target_point]
	lea rdi, [rbp - 96]
	lea rdx, [rbp - 40]
	lea rcx, [rbp - 36]
	mov dword ptr [rip + selection_box_kind], 4
	call project_world_to_screen
	test eax, eax
	je .L196131
	lea rsi, [rip + first_person_long_2d8004]
	lea rdi, [rbp - 96]
	lea rdx, [rbp - 32]
	lea rcx, [rbp - 28]
	call project_world_to_screen
	test eax, eax
	je .L196131
	vmovss xmm0, dword ptr [rbp - 40]
	vmovss xmm1, dword ptr [rbp - 36]
	lea rdi, [rip + orbit_guide_target_point]
	vmovss dword ptr [rbp - 24], xmm0
	vmovss dword ptr [rbp - 20], xmm1
	call set_world_draw_origin
	vmovss xmm2, dword ptr [rbp - 32]
	vmovss xmm3, dword ptr [rbp - 28]
	push 1
	pop rdi
	vmovss xmm0, dword ptr [rbp - 24]
	vmovss xmm1, dword ptr [rbp - 20]
	mov esi, 220
	call draw_screen_line
	or dword ptr [rip + selection_box_color_index], -1
.L196131:
	mov dword ptr [rip + esp_box_style], ebx
	mov dword ptr [rip + selection_box_kind], r14d
.L19613e:
	add rsp, 80
	pop rbx
	pop r14
	pop rbp
	ret
	.size draw_camera_guide_line, . - draw_camera_guide_line
.endif

// Calls a native with the camera handle, a vector and two extra values.
.ifndef FROM_C_call_camera_vector_native
	.section .text.call_camera_vector_native,"ax",@progbits
	.globl call_camera_vector_native
	.type call_camera_vector_native,@function
call_camera_vector_native:
	push rbp
	mov rbp, rsp
	sub rsp, 48
	movsxd rcx, dword ptr [rip + camera_working_data]
	lea rax, [rbp - 48]
	mov qword ptr [rax], rcx
	mov ecx, edx
	vmovups xmm1, xmmword ptr [rsi]
	vmovups xmmword ptr [rax + 8], xmm1
	mov qword ptr [rax + 40], rcx
	and qword ptr [rax + 24], 0
	vmovss dword ptr [rax + 32], xmm0
	and dword ptr [rax + 36], 0
	push 6
	pop rdx
	mov rsi, rax
	call call_native_no_result_buffer
	add rsp, 48
	pop rbp
	ret
	.size call_camera_vector_native, . - call_camera_vector_native
.endif
