// The exact code of menu/sky.c, function by function. Assembled, it is byte for byte what the original has.
	.include "menu/names.inc"
	.intel_syntax noprefix

// Drives the character switch flight through the sky with its camera and song.
.ifndef FROM_C_update_sky_switch_flight
	.section .text.update_sky_switch_flight,"ax",@progbits
	.globl update_sky_switch_flight
	.type update_sky_switch_flight,@function
update_sky_switch_flight:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 392
	movabs rax, 627065227264
	xor r14d, r14d
	mov rax, qword ptr [rax]
	mov ecx, dword ptr [rip + menu_frame_counter]
	test rax, rax
	je .L6563b
	add rax, 64800
	je .L6563b
	mov edx, dword ptr [rax]
	xor r14d, r14d
	cmp edx, 827084367
	cmove r14, rax
.L6563b:
	mov edx, dword ptr [rip + sky_int_2eba50]
	push 33
	pop r12
	test edx, edx
	je .L65665
	mov eax, ecx
	sub eax, edx
	cmp eax, 29
	ja .L65665
	imul eax, dword ptr [rip + frame_time_microseconds]
	mov esi, 1000
	xor edx, edx
	div esi
	mov r12d, eax
.L65665:
	mov r15d, dword ptr [rip + int_2e0ccc]
	mov ebx, dword ptr [rip + block_2e0cb0]
	mov dword ptr [rip + sky_int_2eba50], ecx
	mov dword ptr [rip + int_2e0cdc], ecx
	push 1
	pop rax
	cmp ebx, 7
	ja .L656ac
	mov ecx, 145
	bt ecx, ebx
	jae .L656ac
	xor eax, eax
	test r14, r14
	je .L656ac
	mov cl, byte ptr [r14 + 20]
	cmp cl, 3
	jb .L656ac
	mov cl, byte ptr [r14 + 20]
	xor eax, eax
	cmp cl, 8
	setb al
.L656ac:
	mov dword ptr [rip + is_flight_overlay_wanted], eax
	mov eax, dword ptr [rip + is_menu_in_alternate_style]
	or eax, ebx
	or eax, r15d
	je .L656c4
	call are_sky_textures_ready
.L656c4:
	mov eax, dword ptr [rip + integrity_block_frame]
	test ebx, ebx
	je .L65725
	test eax, eax
	je .L65725
	call end_sky_flight
	cmp byte ptr [rip + sky_byte_2e0ce0], 0
	je .L656f5
	mov edi, NATIVE_STOP_PLAYER_SWITCH
	xor esi, esi
	xor edx, edx
	call call_native_no_result_buffer
	mov byte ptr [rip + sky_byte_2e0ce0], 0
.L656f5:
	xor edi, edi
	xor ebx, ebx
	call hold_or_release_flight_vehicle
	xor edi, edi
	call switch_flight_song
	xor edi, edi
	call set_flight_audio_flags
	mov dword ptr [rip + int_2e0cd4], ebx
	and dword ptr [rip + block_2e0cb0], 0
	and dword ptr [rip + sky_data_2e0cb8], 0
	jmp .L66f88
.L65725:
	test r15d, r15d
	je .L65763
	mov dword ptr [rip + int_2e0ccc], 0
	mov eax, dword ptr [rip + int_2e0cd8]
	test r14, r14
	je .L6597f
	test eax, eax
	js .L6597f
	mov al, byte ptr [r14 + 20]
	cmp al, 4
	jb .L6597f
	mov al, byte ptr [r14 + 20]
	cmp al, 8
	jae .L6597f
.L65763:
	test ebx, ebx
	jne .L65a03
	test r14, r14
	je .L66f88
	movzx eax, word ptr [r14 + 44]
	cmp ax, 2
	jne .L66f88
	mov al, byte ptr [r14 + 20]
	cmp al, 4
	jb .L66f88
	mov al, byte ptr [r14 + 20]
	cmp al, 7
	ja .L66f88
	mov r15, qword ptr [rip + shared_helper_state]
	and qword ptr [rbp - 320], 0
	vxorps xmm0, xmm0, xmm0
	vmovaps xmmword ptr [rbp - 336], xmm0
	test r15, r15
	je .L66f88
	mov ebx, dword ptr [rip + menu_frame_counter]
	sub ebx, dword ptr [rip + sky_int_2eba7c]
	push 30
	pop rdi
	call scale_by_frame_rate
	cmp ebx, eax
	jb .L66f88
	mov eax, dword ptr [rip + menu_frame_counter]
	mov dword ptr [rip + sky_int_2eba7c], eax
	cmp dword ptr [rip + game_blocking_state_flags], 0
	jne .L66f88
	mov eax, dword ptr [rip + teleport_state]
	or eax, dword ptr [rip + integrity_block_frame]
	jne .L66f88
	cmp byte ptr [GAME_D05CEC0], 0
	jne .L66f88
	lea rbx, [rbp - 432]
	lea rsi, [rbp - 160]
	mov rdi, rbx
	call get_player_position
	test eax, eax
	je .L66f88
	lea r14, [rbp - 224]
	mov rdi, rbx
	mov rsi, r14
	call get_ped_vehicle
	test rax, rax
	cmove r14, rbx
	mov rdi, r14
	call get_entity_from_handle
	mov rdx, qword ptr [r14]
	mov rcx, qword ptr [r14 + 8]
	mov rbx, rax
	mov qword ptr [rbp - 336], rdx
	mov qword ptr [rbp - 328], rcx
	test rbx, rbx
	je .L66f88
	lea rsi, [rbp - 336]
	push 2
	pop rdx
	mov edi, NATIVE_IS_ENTITY_IN_WATER
	call call_native_no_result_buffer
	test al, 1
	jne .L66f88
	lea rsi, [rbp - 336]
	push 2
	pop rdx
	mov edi, NATIVE_IS_ENTITY_IN_AIR
	call call_native_no_result_buffer
	test al, 1
	jne .L66f88
	lea r14, [rbp - 336]
	push 3
	pop rdx
	mov edi, NATIVE_GET_ENTITY_HEIGHT_ABOVE_GROUND
	mov rsi, r14
	call call_native_no_result_buffer
	vmovsd xmm1, qword ptr [rbp - 160]
	vmovss xmm0, dword ptr [rbp - 152]
	vmovss xmm2, dword ptr [rip + int_24033c]
	vmovsd qword ptr [r14], xmm1
	vmovss dword ptr [r14 + 8], xmm0
	vmovss dword ptr [rbp - 68], xmm0
	vmovd xmm0, eax
	and dword ptr [r14 + 12], 0
	vmovaps xmmword ptr [rbp - 64], xmm1
	vucomiss xmm2, xmm0
	jbe .L66f88
	lea rsi, [rbp - 336]
	push 2
	pop rdx
	mov edi, NATIVE_GET_INTERIOR_AT_COORDS
	call call_native_no_result_buffer
	test eax, eax
	jne .L66f88
	vmovaps xmm0, xmmword ptr [rbp - 64]
	vbroadcastss xmm1, dword ptr [rip + int_2402b4]
	vmovss dword ptr [r15 + 601148], xmm0
	vextractps dword ptr [r15 + 601152], xmm0, 1
	vmovss xmm0, dword ptr [rbp - 68]
	vmovss dword ptr [r15 + 601156], xmm0
	vmovss xmm0, dword ptr [rbx + 80]
	vxorps xmm0, xmm0, xmm1
	vmovss xmm1, dword ptr [rbx + 84]
	call atan2_approx
	vmovss dword ptr [r15 + 601160], xmm0
	mov eax, dword ptr [r15 + 601144]
	inc eax
	mov dword ptr [r15 + 601144], eax
	jmp .L66f88
.L6597f:
	cmp ebx, 7
	ja .L65a03
	mov eax, 131
	bt eax, ebx
	jae .L65a03
	mov dword ptr [rip + int_2e0cd0], r15d
	mov dword ptr [rip + block_2e0cb0], 1
	and dword ptr [rip + sky_data_2e0cb8], 0
	call is_sky_data_available
	test eax, eax
	je .L659c0
	lea rdi, [rbp - 336]
	call get_fly_data
	call load_fpv_data
.L659c0:
	mov eax, dword ptr [rip + sky_flight_stage]
	cmp eax, 5
	jne .L659d0
	call end_sky_flight
.L659d0:
	call get_free_game_memory_mb
	mov esi, eax
	lea rdi, [rip + aSkyTheGameHasD]
	xor eax, eax
	call write_log_line
	cmp dword ptr [rip + sky_flight_stage], 0
	jne .L65a00
	cmp byte ptr [GAME_D05CEC0], 0
	jne .L65a00
	push 1
	pop rdi
	call set_flight_stage
.L65a00:
	push 1
	pop rbx
.L65a03:
	test r14, r14
	je .L65a18
	mov edx, dword ptr [r14 + 16]
	movzx r15d, byte ptr [r14 + 20]
	movzx eax, word ptr [r14 + 44]
	jmp .L65a1f
.L65a18:
	xor edx, edx
	xor r15d, r15d
	xor eax, eax
.L65a1f:
	and dword ptr [rbp - 140], 0
	mov dword ptr [rbp - 160], edx
	mov dword ptr [rbp - 156], r15d
	mov dword ptr [rbp - 152], eax
	mov dword ptr [rbp - 64], r12d
	mov qword ptr [rbp - 128], rax
	test r14, r14
	je .L65a56
	mov al, byte ptr [r14 + 344]
	mov sil, byte ptr [r14 + 345]
	jmp .L65a5a
.L65a56:
	xor eax, eax
	xor esi, esi
.L65a5a:
	mov byte ptr [rbp - 136], al
	mov dword ptr [rbp - 120], eax
	mov byte ptr [rbp - 135], sil
	and word ptr [rbp - 134], 0
	mov rax, qword ptr [rip + shared_helper_state]
	xor r12d, r12d
	test rax, rax
	je .L65abd
	mov r8d, 0
	mov edi, 0
	test sil, sil
	je .L65ac2
	mov dil, byte ptr [rax + 48737]
	mov r8d, esi
	mov byte ptr [rbp - 134], dil
	mov cl, byte ptr [rax + 48736]
	cmp cl, sil
	jbe .L65ab4
	mov r8b, byte ptr [rax + 48736]
.L65ab4:
	mov byte ptr [rbp - 133], r8b
	jmp .L65ac2
.L65abd:
	xor r8d, r8d
	xor edi, edi
.L65ac2:
	cmp byte ptr [rip + sky_byte_2e0ce0], 0
	mov dword ptr [rbp - 164], r8d
	mov dword ptr [rbp - 168], edi
	mov dword ptr [rbp - 116], esi
	mov dword ptr [rbp - 96], edx
	je .L65b34
	mov edi, NATIVE_GET_PLAYER_SWITCH_STATE
	xor esi, esi
	xor edx, edx
	xor r14d, r14d
	call call_native_no_result_buffer
	cmp byte ptr [rip + sky_byte_2e0ce0], 0
	mov r12, rax
	je .L65b37
	mov edi, NATIVE_IS_PLAYER_SWITCH_IN_PROGRESS
	xor esi, esi
	xor edx, edx
	call call_native_no_result_buffer
	mov r14, rax
	and r14b, 1
	cmp byte ptr [rip + sky_byte_2e0ce0], 0
	je .L65b37
	cmp r12d, 8
	mov edx, r14d
	setge cl
	cmp dword ptr [rip + sky_data_2e0cc4], 6001
	setae al
	or al, cl
	jmp .L65b4a
.L65b34:
	xor r14d, r14d
.L65b37:
	cmp dword ptr [rip + sky_data_2e0cc4], 351
	mov edx, r14d
	mov r14b, 1
	setae al
.L65b4a:
	movzx ecx, al
	mov eax, edx
	mov qword ptr [rbp - 360], r12
	xor al, 1
	mov dword ptr [rbp - 148], ecx
	mov byte ptr [rbp - 41], al
	movzx eax, al
	mov dword ptr [rbp - 144], eax
	test r14b, r14b
	jne .L65b8c
	cmp byte ptr [rip + sky_byte_2e0ce2], 0
	jne .L65b8c
	mov byte ptr [rip + sky_byte_2e0ce0], 0
	mov dword ptr [rbp - 148], 1
	push 1
	pop rcx
.L65b8c:
	xor r13d, r13d
	mov dword ptr [rbp - 172], r15d
	mov byte ptr [rbp - 42], dl
	mov dword ptr [rbp - 68], ecx
	cmp ebx, 2
	jl .L65bd2
	cmp dword ptr [rip + data_2e0cb4], 14
	mov r15d, 0
	jl .L65bd5
	lea rdi, [rbp - 160]
	call classify_flight_stage
	cmp eax, 4
	sete al
	cmp dword ptr [rip + sky_int_2e0cc8], 0
	setne r15b
	or r15b, al
	jmp .L65bd5
.L65bd2:
	xor r15d, r15d
.L65bd5:
	mov r12d, dword ptr [rip + menu_frame_counter]
	sub r12d, dword ptr [rip + sky_stage_start_frame]
	mov ecx, 1000
	xor edx, edx
	vxorpd xmm0, xmm0, xmm0
	imul r12d, dword ptr [rip + frame_time_microseconds]
	mov eax, r12d
	div ecx
	vmovupd ymmword ptr [rbp - 224], ymm0
	cmp dword ptr [rip + sky_flight_stage], 0
	je .L664d0
	lea rdi, [rbp - 256]
	lea rsi, [rbp - 112]
	mov dword ptr [rbp - 88], eax
	vzeroupper
	call get_player_position
	mov r14d, eax
	test eax, eax
	jne .L65c4f
	mov eax, dword ptr [rip + sky_flight_stage]
	cmp eax, 2
	jl .L65c4f
	cmp r12d, 3001000
	jb .L664c2
	call end_sky_flight
	jmp .L664c2
.L65c4f:
	cmp byte ptr [rip + is_game_clock_overridden], 0
	je .L65e2d
	imul eax, dword ptr [rip + sky_int_2d88c0], 60
	vxorps xmm3, xmm3, xmm3
	add eax, dword ptr [rip + sky_int_2d88c4]
	vcvtsi2sd xmm0, xmm15, eax
	vmovsd qword ptr [rbp - 336], xmm0
	mov eax, dword ptr [rip + sky_flight_stage]
	cmp eax, 5
	jne .L65cc5
	mov eax, dword ptr [rip + menu_frame_counter]
	sub eax, dword ptr [rip + sky_stage_start_frame]
	vcvtsi2ss xmm0, xmm15, rax
	mov eax, dword ptr [rip + frame_time_microseconds]
	vcvtsi2ss xmm1, xmm15, rax
	vmulss xmm0, xmm0, xmm1
	vdivss xmm0, xmm0, dword ptr [rip + int_2404f4]
	vdivss xmm0, xmm0, dword ptr [rip + int_2404e4]
	vaddss xmm0, xmm0, dword ptr [rip + int_2407e4]
	call smootherstep
	vmovaps xmm3, xmm0
.L65cc5:
	test dword ptr [rip + player_state_flags], 1
	je .L65cef
	vmovss dword ptr [rbp - 80], xmm3
	call get_monotonic_time_us
	lea rsi, [rbp - 336]
	mov rdi, rax
	call get_synced_clock_minutes
	vmovss xmm3, dword ptr [rbp - 80]
.L65cef:
	cmp byte ptr [rip + sky_flight_target_status], 0
	je .L65d0a
	vmovss xmm0, dword ptr [rip + sky_flight_elapsed_seconds]
	vucomiss xmm0, dword ptr [rip + sky_flight_descent_time]
	jae .L65d82
.L65d0a:
	vmovss xmm0, dword ptr [rip + sky_flight_elapsed_seconds]
	vmovss xmm1, dword ptr [rip + sky_flight_descent_time]
	vmovss xmm4, dword ptr [rip + data_2d8e94]
	vxorps xmm2, xmm2, xmm2
	mov ecx, 1360
	vucomiss xmm4, xmm2
	jbe .L65d9c
	vsubss xmm0, xmm0, xmm1
	vaddss xmm0, xmm0, dword ptr [rip + int_23fc10]
	vmovss dword ptr [rbp - 80], xmm3
	vmovss dword ptr [rbp - 100], xmm4
	vdivss xmm0, xmm0, dword ptr [rip + int_23fd18]
	call smootherstep
	vmovss xmm1, dword ptr [rip + int_23ffd0]
	vmovss xmm4, dword ptr [rbp - 100]
	vmovss xmm3, dword ptr [rbp - 80]
	mov ecx, 1440
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x79,0xa9,0x0d,0xc4,0xa3,0x1d,0x00
.else
	.byte 0xc4,0xe2,0x79,0xa9,0x0d,0x09,0xa7,0x1d,0x00
.endif
	vcvttss2si eax, xmm1
	add eax, 1360
	cdq
	idiv ecx
	jmp .L65d9a
.L65d82:
	vcvttsd2si eax, qword ptr [rbp - 336]
	mov ecx, 1440
	cdq
	idiv ecx
	vmovss xmm4, dword ptr [rip + data_2d8e94]
.L65d9a:
	mov ecx, edx
.L65d9c:
	vcvttsd2si eax, qword ptr [rbp - 336]
	mov esi, 1440
	vxorps xmm0, xmm0, xmm0
	mov edi, 960
	sub eax, ecx
	add eax, 2880
	cdq
	idiv esi
	vucomiss xmm4, xmm0
	mov eax, 720
	cmova edi, eax
	lea eax, [rdx - 1440]
	cmp edx, edi
	mov di, 60
	cmovle eax, edx
	add ecx, esi
	vcvtsi2ss xmm0, xmm15, eax
	vmulss xmm0, xmm3, xmm0
	vcvttss2si eax, xmm0
	add ecx, eax
	mov eax, ecx
	cdq
	idiv esi
	mov r8d, dword ptr [GAME_E0EC6E0]
	mov ecx, edx
	mov eax, ecx
	cwd
	idiv di
	movsx esi, ax
	cmp r8d, esi
	jne .L65e15
	mov ecx, dword ptr [GAME_E0EC6E4]
	movsx eax, dx
	cmp ecx, eax
	jne .L65e1f
	jmp .L65e2d
.L65e15:
	mov eax, ecx
	cwd
	idiv di
	movsx eax, dx
.L65e1f:
	mov dword ptr [GAME_E0EC6E0], esi
	mov dword ptr [GAME_E0EC6E4], eax
.L65e2d:
	call is_load_stage_reached
	test eax, eax
	je .L65e61
	mov eax, 2147483648
	xor eax, dword ptr [rip + sky_data_2d8e80]
	lea rsi, [rbp - 224]
	mov qword ptr [rsi], rax
	mov eax, 3170222735
	mov qword ptr [rsi + 8], rax
	push 2
	pop rdx
	mov edi, NATIVE_CUT_GAMEPLAY_CAM_TO_RELATIVE_HEADING_AND_PITCH
	call call_native_no_result_buffer
.L65e61:
	mov eax, dword ptr [rip + sky_flight_stage]
	dec eax
	cmp eax, 9
	ja .L664c2
	push 3
	pop rdx
	push 2
	pop r13
	lea rcx, [rip + jpt_65E87]
	movsxd rax, dword ptr [rcx + 4*rax]
	add rax, rcx
	jmp rax
	test r14d, r14d
	sete al
	xor r15b, 1
	or r15b, al
	jne .L664c2
	call is_sky_data_available
	test eax, eax
	je .L663b6
	call get_free_game_memory_mb
	cmp eax, 40
	setl byte ptr [rip + sky_byte_2d889e]
	jl .L663bd
	cmp r12d, 40001000
	jb .L66442
	jmp .L663da
	mov r13d, edx
	cmp r12d, 4201000
	jae .L661da
	jmp .L664d0
	cmp dword ptr [rip + camera_view_mode], 5
	sete al
	cmp r12d, 1000000
	mov r12d, dword ptr [rbp - 64]
	setb cl
	test al, cl
	jne .L664d4
	cmp byte ptr [rip + is_sky_camera_updating], 0
	mov rax, qword ptr [rip + shared_helper_state]
	mov r13d, edx
	setne cl
	test rax, rax
	setne dl
	and dl, cl
	cmp dl, 1
	jne .L65f2d
	mov byte ptr [rax + 601143], 1
.L65f2d:
	vxorpd xmm0, xmm0, xmm0
	call set_screen_effect_strength
	push 5
	pop rdi
	call set_flight_stage
	jmp .L664d4
	cmp byte ptr [rip + sky_byte_2d889e], 0
	jne .L65f7e
	mov edi, NATIVE_IS_PLAYER_SWITCH_IN_PROGRESS
	xor esi, esi
	xor edx, edx
	call call_native_no_result_buffer
	mov cl, 1
	test al, 1
	jne .L65f6c
	mov ecx, dword ptr [rip + game_blocking_state_flags]
	and ecx, 16
	shr ecx, 4
.L65f6c:
	cmp r12d, 3000000
	setb al
	test cl, al
	jne .L664c2
.L65f7e:
	mov eax, dword ptr [rip + sky_int_2d88b8]
	test eax, eax
	jne .L65f91
	mov eax, dword ptr [rip + menu_frame_counter]
	or eax, 1
.L65f91:
	mov dword ptr [rip + sky_int_2d88b8], eax
	mov ecx, dword ptr [rip + menu_frame_counter]
	sub ecx, eax
	imul ecx, dword ptr [rip + frame_time_microseconds]
	cmp ecx, 260000
	jb .L664c2
	and dword ptr [rip + sky_int_2e0d00], 0
	and qword ptr [rip + sky_long_2e0cf8], 0
	xor edi, edi
	call hold_or_release_flight_vehicle
	lea rdi, [rbp - 256]
	lea rsi, [rbp - 240]
	call get_ped_vehicle
	test rax, rax
	je .L6646c
	cmp r12d, 5001000
	jb .L66795
	lea rdi, [rip + aSkyNoFlightHeD]
	xor eax, eax
	xor r13d, r13d
	call write_log_line
	jmp .L661da
	cmp dword ptr [rip + teleport_state], 0
	jne .L664c2
	vmovsd xmm0, qword ptr [rip + sky_flight_path_start]
	vmovss xmm3, dword ptr [rbp - 108]
	vmovss xmm2, dword ptr [rbp - 112]
	vmovshdup xmm1, xmm0
	vsubss xmm2, xmm2, xmm0
	vsubss xmm3, xmm3, xmm1
	vmulss xmm3, xmm3, xmm3
	vfmadd231ss xmm3, xmm2, xmm2
	vucomiss xmm3, dword ptr [rip + int_240784]
	ja .L66060
	vmovss xmm2, dword ptr [rip + data_2d8e74]
	vaddss xmm3, xmm2, dword ptr [rip + int_24055c]
	vucomiss xmm3, dword ptr [rbp - 104]
	jbe .L66faf
.L66060:
	mov esi, dword ptr [rip + sky_flight_variant]
	lea rdi, [rip + aSkyNoFlightHeI]
	jmp .L661d0
	cmp ebx, 5
	jne .L6617c
	push 9
	pop rdi
	call set_flight_stage
	mov r12d, dword ptr [rbp - 64]
	jmp .L6618e
	cmp r12d, 700000
	jb .L664c2
	cmp byte ptr [rip + sky_byte_2e0ce0], 0
	je .L663d3
	mov edi, NATIVE_STOP_PLAYER_SWITCH
	xor esi, esi
	xor edx, edx
	call call_native_no_result_buffer
	mov byte ptr [rip + sky_byte_2e0ce0], 0
	jmp .L663d3
	cmp dword ptr [rip + camera_view_mode], 5
	jne .L661a4
	cmp dword ptr [rip + camera_view_setup_step], 4
	jl .L661a4
	vmovss xmm0, dword ptr [rip + sky_int_2d88e8]
	vmovsd xmm1, qword ptr [rip + sky_long_2d88e0]
	lea rsi, [rbp - 224]
	and dword ptr [rip + is_camera_focus_moved], 0
	vmovsd qword ptr [rsi], xmm1
	vmovss dword ptr [rsi + 8], xmm0
	and dword ptr [rsi + 12], 0
	mov qword ptr [rsi + 16], 1114636288
	mov qword ptr [rsi + 24], 1
	push 4
	pop rdx
	mov edi, NATIVE_LOAD_SCENE_START_SPHERE
	call call_native_no_result_buffer
	push 7
	jmp .L664bc
	cmp r12d, 1501000
	jb .L664c2
	call is_in_first_person_view
	test eax, eax
	je .L663e7
	cmp r12d, 6001000
	jae .L6640a
	jmp .L664c2
	cmp byte ptr [rip + sky_flight_target_status], 0
	vmovss xmm0, dword ptr [rip + sky_flight_elapsed_seconds]
	vmovss xmm1, dword ptr [rip + sky_flight_descent_time]
	je .L661e4
	vaddss xmm1, xmm1, dword ptr [rip + int_240a74]
	vxorps xmm2, xmm2, xmm2
	jmp .L661ec
.L6617c:
	cmp dword ptr [rip + is_custom_camera_view_active], 0
	mov r12d, dword ptr [rbp - 64]
	jne .L6618e
	call end_sky_flight
.L6618e:
	xor r13d, r13d
	cmp dword ptr [rip + sky_flight_stage], 0
	setne r13b
	add r13d, r13d
	jmp .L664d4
.L661a4:
	cmp dword ptr [rip + is_custom_camera_view_active], 0
	sete al
	cmp r12d, 6001000
	setae cl
	or cl, al
	cmp cl, 1
	jne .L664c2
	mov esi, dword ptr [rip + is_custom_camera_view_active]
	lea rdi, [rip + aSkyNoFlightThe]
.L661d0:
	xor eax, eax
	xor r13d, r13d
	call write_log_line
.L661da:
	call end_sky_flight
	jmp .L664d0
.L661e4:
	vmovss xmm2, dword ptr [rip + sky_data_2d8e7c]
.L661ec:
	call combine_two_pulses
	call set_screen_effect_strength
	mov al, byte ptr [rip + sky_flight_target_status]
	cmp al, 1
	jne .L66216
	vmovss xmm0, dword ptr [rip + sky_flight_elapsed_seconds]
	vucomiss xmm0, dword ptr [rip + sky_flight_descent_time]
	jae .L66355
.L66216:
	mov al, byte ptr [rip + sky_flight_target_status]
	cmp al, 2
	jne .L672da
	mov r14d, dword ptr [rip + menu_frame_counter]
	sub r14d, dword ptr [rip + sky_int_2d88a0]
	mov ecx, 1000
	xor edx, edx
	imul r14d, dword ptr [rip + frame_time_microseconds]
	mov eax, r14d
	div ecx
	mov dword ptr [rbp - 80], eax
	cmp r14d, 901000
	jb .L672da
	mov edi, NATIVE_IS_LOAD_SCENE_LOADED
	xor esi, esi
	xor edx, edx
	call call_native_no_result_buffer
	cmp r14d, 6000999
	ja .L66276
	and eax, 1
	je .L672da
.L66276:
	vmovsd xmm0, qword ptr [rip + camera_rotation_pitch_roll]
	lea rax, [rbp - 432]
	xor r14d, r14d
	mov qword ptr [rbp - 88], 0
	vmovsd qword ptr [rax], xmm0
	vmovss xmm0, dword ptr [rip + camera_rotation_yaw]
	vaddss xmm0, xmm0, dword ptr [rip + int_240138]
	vmovss dword ptr [rax + 8], xmm0
.L662a9:
	cmp r14d, 4
	je .L66ffb
	vcvtsi2ss xmm0, xmm15, r14d
	xor eax, eax
	cmp r14d, 2
	vmulss xmm0, xmm0, dword ptr [rip + int_23ffdc]
	lea rcx, [rip + sky_data_242ad8]
	vmovss xmm2, dword ptr [rip + int_240714]
	lea r15, [rbp - 240]
	setb al
	mov rdi, r15
	vmovss xmm1, dword ptr [rcx + 4*rax]
	call compute_orbit_offset
	vmovsd xmm0, qword ptr [rip + camera_rotation_pitch_roll]
	vmovsd xmm1, qword ptr [rbp - 240]
	lea rdi, [rbp - 432]
	mov rsi, r15
	vaddps xmm0, xmm0, xmm1
	vmovlps qword ptr [rbp - 240], xmm0
	vmovss xmm0, dword ptr [rip + camera_rotation_yaw]
	vaddss xmm0, xmm0, dword ptr [rbp - 232]
	vmovss dword ptr [rbp - 232], xmm0
	push 17
	pop rdx
	lea rcx, [rbp - 256]
	lea r8, [rbp - 336]
	xor r9d, r9d
	call cast_ray
	mov rcx, qword ptr [rbp - 88]
	inc r14d
	or ecx, eax
	mov qword ptr [rbp - 88], rcx
	jmp .L662a9
.L66355:
	vmovss xmm0, dword ptr [rip + data_2d8e74]
	vmovsd xmm1, qword ptr [rip + sky_flight_path_start]
	lea rsi, [rbp - 224]
	vaddss xmm0, xmm0, dword ptr [rip + int_23fd10]
	vmovsd qword ptr [rsi], xmm1
	vmovss dword ptr [rsi + 8], xmm0
	and dword ptr [rsi + 12], 0
	mov qword ptr [rsi + 16], 1114636288
	mov qword ptr [rsi + 24], 1
	push 4
	pop rdx
	mov edi, NATIVE_LOAD_SCENE_START_SPHERE
	call call_native_no_result_buffer
	mov byte ptr [rip + sky_flight_target_status], 2
	mov eax, dword ptr [rip + menu_frame_counter]
	mov dword ptr [rip + sky_int_2d88a0], eax
	jmp .L672da
.L663b6:
	mov byte ptr [rip + sky_byte_2d889e], 1
.L663bd:
	lea rdi, [rbp - 112]
	call set_flight_target
	test eax, eax
	je .L663da
	cmp byte ptr [rip + sky_byte_2d889e], 0
	je .L66442
.L663d3:
	push 3
	jmp .L664bc
.L663da:
	call end_sky_flight
	xor r13d, r13d
	jmp .L664d0
.L663e7:
	mov edi, NATIVE_IS_LOAD_SCENE_LOADED
	xor esi, esi
	xor edx, edx
	call call_native_no_result_buffer
	cmp r12d, 6001000
	setae cl
	or cl, al
	test cl, 1
	je .L664c2
.L6640a:
	mov edx, dword ptr [rip + sky_flight_variant]
	vcvttss2si ecx, dword ptr [rip + sky_flight_end_time]
	mov r8d, dword ptr [rip + sky_int_2d88b4]
	mov esi, dword ptr [rbp - 88]
	lea rdi, [rip + aSkyTheStartOfT]
	xor eax, eax
	call write_log_line
	mov edi, NATIVE_LOAD_SCENE_STOP
	xor esi, esi
	xor edx, edx
	call call_native_no_result_buffer
	push 8
	jmp .L664bc
.L66442:
	lea rdi, [rbp - 176]
	call get_fly_data
	test rax, rax
	je .L664c2
	call load_fpv_data
	test rax, rax
	je .L664c2
	cmp byte ptr [rip + sky_byte_2d889e], 1
	push 3
	pop rdi
	sbb edi, 0
	jmp .L664bd
.L6646c:
	mov eax, dword ptr [rbp - 104]
	mov rcx, qword ptr [rbp - 112]
	mov dword ptr [rip + sky_int_2d8ebc], eax
	mov qword ptr [rip + sky_long_2d8eb4], rcx
	cmp byte ptr [rip + sky_byte_2d889e], 0
	je .L67029
.L6648d:
	vmovss xmm2, dword ptr [rip + data_2d8e74]
	vmovss xmm0, dword ptr [rip + sky_flight_path_start]
	vmovss xmm1, dword ptr [rip + sky_data_2d8e70]
	vmovss xmm3, dword ptr [rip + data_2d8e78]
	vaddss xmm2, xmm2, dword ptr [rip + int_23fd10]
	call teleport_player_to_coords
	push 4
.L664bc:
	pop rdi
.L664bd:
	call set_flight_stage
.L664c2:
	xor r13d, r13d
	cmp dword ptr [rip + sky_flight_stage], 0
	setne r13b
.L664d0:
	mov r12d, dword ptr [rbp - 64]
.L664d4:
	lea rdi, [rbp - 160]
	mov dword ptr [rdi + 20], r13d
	vzeroupper
	call classify_flight_stage
	mov ecx, dword ptr [rip + sky_data_2e0cb8]
	add ecx, r12d
	mov dword ptr [rip + sky_data_2e0cb8], ecx
	mov r14d, dword ptr [rip + data_2e0cbc]
	add r14d, r12d
	mov dword ptr [rip + data_2e0cbc], r14d
	add dword ptr [rip + sky_data_2e0cc4], r12d
	mov edi, dword ptr [rip + block_2e0cb0]
	lea esi, [rdi - 1]
	cmp esi, 6
	ja .L66815
	mov r15d, eax
	push 7
	pop rax
	push 6
	pop rdx
	push 4
	pop r8
	lea rdi, [rip + jpt_6653B]
	movsxd rsi, dword ptr [rdi + 4*rsi]
	add rsi, rdi
	jmp rsi
	cmp dword ptr [rbp - 96], 1
	sete al
	test r15d, r15d
	setne dl
	or dl, al
	cmp dl, 1
	jne .L66710
	vmovss xmm0, dword ptr [rip + sky_int_2401dc]
	and dword ptr [rip + sky_int_2e0cc8], 0
	and qword ptr [rip + sky_long_2e0cc0], 0
	vmovapd xmmword ptr [rip + block_2e0cb0], xmm0
	jmp .L66812
	cmp r13d, 2
	jne .L666c8
	cmp ecx, 100001
	jae .L666c8
	push 5
	jmp .L66814
	xor eax, eax
	cmp dword ptr [rip + sky_int_2e0cc8], 0
	sete al
	add r12d, dword ptr [rip + sky_long_2e0cc0]
	xor edx, edx
	lea eax, [rax + rax + 2]
	cmp r15d, eax
	cmovb edx, r12d
	mov dword ptr [rip + sky_long_2e0cc0], edx
	cmp edx, 1501
	jb .L666ef
	mov rdi, r8
	jmp .L66694
	cmp dword ptr [rbp - 68], 0
	mov rdi, r8
	je .L6669e
	cmp ecx, 3601
	jb .L66815
	mov dword ptr [rip + block_2e0cb0], 6
	and dword ptr [rip + sky_data_2e0cb8], 0
	mov edi, edx
	jmp .L66815
	cmp dword ptr [rbp - 128], 2
	mov rdi, r8
	ja .L6661f
	cmp dword ptr [rbp - 96], 1
	sete dl
	test r15d, r15d
	setne sil
	xor eax, eax
	or sil, dl
	jne .L66629
.L6661f:
	add r12d, dword ptr [rip + sky_long_2e0cc0]
	mov eax, r12d
.L66629:
	cmp eax, 301
	mov dword ptr [rip + sky_long_2e0cc0], eax
	setb al
	cmp ecx, 60001
	setb cl
	test al, cl
	je .L66694
	cmp dword ptr [rbp - 68], 0
	mov edx, dword ptr [rip + data_2e0cb4]
	je .L667f1
	cmp r15d, 2
	mov edi, edx
	mov dword ptr [rbp - 64], edx
	sete al
	cmp r14d, 9001
	setae cl
	and cl, al
	movzx r12d, cl
	or r12d, dword ptr [rip + sky_int_2e0cc8]
	mov dword ptr [rip + sky_int_2e0cc8], r12d
	call get_varied_delay_ms
	cmp r14d, eax
	jae .L66734
	mov edx, dword ptr [rbp - 64]
	jmp .L667f8
.L66694:
	mov dword ptr [rip + block_2e0cb0], 4
.L6669e:
	and dword ptr [rip + sky_data_2e0cb8], 0
	jmp .L66815
	cmp ecx, 701
	setae sil
	test byte ptr [rbp - 41], sil
	jne .L666c8
	mov edi, edx
	cmp ecx, 15001
	jb .L66815
.L666c8:
	mov dword ptr [rip + block_2e0cb0], 7
	and dword ptr [rip + sky_data_2e0cb8], 0
	mov edi, eax
	jmp .L66815
	mov edi, eax
	cmp ecx, 8001
	jae .L66718
	jmp .L66815
.L666ef:
	cmp ecx, 2101
	jb .L6680e
	xor edi, edi
	cmp r13d, 2
	setne dil
	add edi, 5
	mov dword ptr [rip + block_2e0cb0], edi
	jmp .L6669e
.L66710:
	cmp ecx, 2001
	jb .L6672d
.L66718:
	and dword ptr [rip + block_2e0cb0], 0
	and dword ptr [rip + sky_data_2e0cb8], 0
	xor edi, edi
	jmp .L66815
.L6672d:
	push 1
	jmp .L66814
.L66734:
	mov esi, dword ptr [rbp - 64]
	lea rdx, [rip + sky_data_277e10]
	cmp r15d, 2
	sete al
	test r12d, r12d
	movsxd rcx, esi
	movzx edx, byte ptr [rcx + rdx]
	setne cl
	cmp r15d, edx
	mov edx, esi
	ja .L66761
	and al, cl
	je .L667f8
.L66761:
	cmp r14d, 8999
	ja .L667d5
	cmp edx, 11
	je .L6678b
	cmp edx, 16
	je .L667da
	cmp edx, 13
	jne .L667e9
	mov eax, dword ptr [rbp - 164]
	mov dword ptr [rbp - 116], eax
	mov eax, dword ptr [rbp - 168]
	mov dword ptr [rbp - 120], eax
.L6678b:
	mov eax, dword ptr [rbp - 116]
	cmp byte ptr [rbp - 120], al
	jae .L667e9
	jmp .L66812
.L66795:
	test dword ptr [rip + menu_frame_counter], 7
	jne .L664c2
	vmovss xmm2, dword ptr [rbp - 104]
	vmovss xmm0, dword ptr [rbp - 112]
	vmovss xmm1, dword ptr [rbp - 108]
	vmovss xmm3, dword ptr [rip + int_2408bc]
	lea rdi, [rbp - 256]
	vaddss xmm2, xmm2, dword ptr [rip + int_23ff68]
	call set_entity_position
	jmp .L664c2
.L667d5:
	cmp edx, 16
	jne .L667e9
.L667da:
	cmp r13d, 1
	jne .L667e9
	cmp r14d, 25000
	jb .L66812
.L667e9:
	inc edx
	mov dword ptr [rip + data_2e0cb4], edx
.L667f1:
	and dword ptr [rip + data_2e0cbc], 0
.L667f8:
	cmp edx, 17
	jne .L66812
	mov dword ptr [rip + block_2e0cb0], 3
	and dword ptr [rip + sky_data_2e0cb8], 0
.L6680e:
	push 3
	jmp .L66814
.L66812:
	push 2
.L66814:
	pop rdi
.L66815:
	mov r12, rdi
	cmp edi, ebx
	je .L6684b
	mov ecx, dword ptr [rip + data_2e0cb4]
	mov r8d, dword ptr [rbp - 96]
	mov r9d, dword ptr [rbp - 172]
	lea rdi, [rip + aSkyStageDDLine]
	mov esi, ebx
	mov edx, r12d
	xor eax, eax
	push qword ptr [rbp - 360]
	push qword ptr [rbp - 128]
	call write_log_line
	pop rax
	pop rcx
.L6684b:
	cmp ebx, 1
	jne .L668b9
	cmp r12d, 2
	jne .L668b9
	push 1
	pop r14
	mov edi, r14d
	call switch_flight_song
	mov edi, r14d
	call hold_or_release_flight_vehicle
	mov edi, r14d
	call set_flight_audio_flags
	lea rax, [rip + sky_long_2eba90]
	lea rdi, [rbp - 336]
	lea rsi, [rbp - 432]
	mov qword ptr [rbp - 224], rax
	call get_player_position
	test eax, eax
	je .L66959
	lea rdi, [rbp - 336]
	call get_entity_from_handle
	test rax, rax
	je .L66959
	mov r14, qword ptr [rax + 32]
	jmp .L6695c
.L668b9:
	cmp r12d, 6
	jne .L669ae
	cmp byte ptr [rip + sky_byte_2e0ce0], 0
	je .L66aa1
	cmp byte ptr [rip + sky_byte_2e0ce2], 0
	jne .L66aa1
	lea rdi, [rbp - 432]
	lea rsi, [rbp - 224]
	call get_player_position
	test eax, eax
	je .L66aa1
	lea rdi, [rbp - 432]
	call get_entity_from_handle
	vmovsd xmm1, qword ptr [rbp - 224]
	vmovd xmm0, dword ptr [rbp - 216]
	vmovsd qword ptr [rbp - 336], xmm1
	vmovd dword ptr [rbp - 328], xmm0
	and dword ptr [rbp - 324], 0
	test rax, rax
	je .L66a72
	vmovd xmm0, dword ptr [rax + 80]
	vpbroadcastd xmm1, dword ptr [rip + int_2402b4]
	vpxor xmm0, xmm0, xmm1
	vmovss xmm1, dword ptr [rax + 84]
	call atan2_approx
	vmovd eax, xmm0
	jmp .L66a74
.L66959:
	xor r14d, r14d
.L6695c:
	xor eax, eax
	mov rdi, r14
	mov byte ptr [rip + sky_byte_2e0ce2], al
	mov byte ptr [rip + sky_byte_2e0ce0], al
	call is_valid_pointer
	mov edx, dword ptr [rip + camera_view_mode]
	test eax, eax
	je .L6698f
	mov eax, dword ptr [rip + game_blocking_state_flags]
	or eax, edx
	jne .L6698f
	cmp dword ptr [rip + integrity_block_frame], 0
	je .L669cf
.L6698f:
	mov esi, dword ptr [rip + game_blocking_state_flags]
	lea rdi, [rip + aSkyNoSwitchGua]
	xor eax, eax
	call write_log_line
.L669a3:
	xor r14d, r14d
	xor r15d, r15d
	jmp .L66aac
.L669ae:
	cmp r12d, 4
	sete r15b
	test r12d, r12d
	sete r14b
	test r12d, 4294967291
	je .L66aa7
	jmp .L66aac
.L669cf:
	mov rax, qword ptr [rbp - 432]
	mov ecx, dword ptr [rbp - 424]
	vxorpd xmm0, xmm0, xmm0
	lea rsi, [rbp - 224]
	vmovupd ymmword ptr [rip + sky_data_2ebaa8], ymm0
	vmovupd ymmword ptr [rip + sky_block_2eba9c], ymm0
	mov dword ptr [rip + sky_int_2eba98], ecx
	mov qword ptr [rip + sky_long_2eba90], rax
	movabs rcx, 4295033376
	mov rax, qword ptr [r14 + 96]
	mov qword ptr [rip + sky_data_2ebab8], rax
	mov qword ptr [rip + sky_data_2ebab0], rax
	mov qword ptr [rip + sky_long_2ebac8], rcx
	push 1
	pop rdx
	mov edi, NATIVE_START_PLAYER_SWITCH_LONG
	vzeroupper
	call call_native_no_result_buffer
	mov edi, NATIVE_IS_PLAYER_SWITCH_IN_PROGRESS
	xor esi, esi
	xor edx, edx
	call call_native_no_result_buffer
	and al, 1
	lea rsi, [rip + sky_data_250edb]
	lea rdi, [rip + aSkySwitchS]
	mov byte ptr [rip + sky_byte_2e0ce0], al
	lea rax, [rip + sky_data_259818]
	cmove rsi, rax
	xor eax, eax
	call write_log_line
	jmp .L669a3
.L66a72:
	xor eax, eax
.L66a74:
	lea rsi, [rbp - 336]
	mov qword ptr [rsi + 16], rax
	push 3
	pop rdx
	mov edi, NATIVE_SET_SWITCH_TARGET_POS_AND_HEADING
	call call_native_no_result_buffer
	mov edi, NATIVE_CLEAR_HALT_DESCENT
	xor esi, esi
	xor edx, edx
	call call_native_no_result_buffer
	mov byte ptr [rip + sky_byte_2e0ce2], 1
.L66aa1:
	xor r14d, r14d
	xor r15d, r15d
.L66aa7:
	call end_sky_flight
.L66aac:
	add ebx, -5
	cmp ebx, 1
	ja .L66ae3
	cmp r12d, 7
	jne .L66ae3
	cmp byte ptr [rbp - 42], 0
	je .L66ace
	mov edi, NATIVE_STOP_PLAYER_SWITCH
	xor esi, esi
	xor edx, edx
	call call_native_no_result_buffer
.L66ace:
	xor edi, edi
	mov byte ptr [rip + sky_byte_2e0ce0], 0
	call hold_or_release_flight_vehicle
	xor edi, edi
	call set_flight_audio_flags
.L66ae3:
	test r14b, r14b
	je .L66aef
	xor edi, edi
	call switch_flight_song
.L66aef:
	call get_radio_station_list
	mov r14, qword ptr [rip + sky_long_2e0d08]
	mov rbx, rax
	test r14, r14
	je .L66b14
	lea rdi, [r14 + 448]
	call read_pointer_checked
	mov rdi, rax
	jmp .L66b16
.L66b14:
	xor edi, edi
.L66b16:
	test r14, r14
	mov r13d, dword ptr [rip + menu_frame_counter]
	setne al
	test rbx, rbx
	setne cl
	and cl, al
	cmp cl, 1
	jne .L66f69
	sub r13d, dword ptr [rip + sky_int_2e0d14]
	cmp byte ptr [r14 + 983], 0
	mov dword ptr [rbp - 64], r15d
	mov r15, r12
	mov qword ptr [rbp - 128], rbx
	mov qword ptr [rbp - 96], rdi
	je .L66b63
	call get_station_name_hash
	cmp eax, 2301169230
	sete bl
	jmp .L66b65
.L66b63:
	xor ebx, ebx
.L66b65:
	mov r12b, byte ptr [rip + sky_short_2e0d19]
	test r12b, r12b
	je .L66b7e
	test bl, bl
	jne .L66b7e
	call is_menu_state_in_range
	test eax, eax
	je .L66bca
.L66b7e:
	or r12b, bl
	mov byte ptr [rip + sky_short_2e0d19], r12b
	mov eax, dword ptr [rip + menu_frame_counter]
	mov dword ptr [rip + radio_last_change_frame], eax
	xor eax, eax
	test bl, bl
	je .L66bc1
	cmp qword ptr [rip + flight_song_track_list], 0
	mov r12, r15
	mov r15d, dword ptr [rbp - 64]
	je .L66bf9
	mov rdi, qword ptr [rbp - 96]
	call get_station_data
	cmp rax, qword ptr [rip + flight_song_track_list]
	je .L66bef
	xor eax, eax
	jmp .L66bf9
.L66bc1:
	mov r12, r15
	mov r15d, dword ptr [rbp - 64]
	jmp .L66bf9
.L66bca:
	and qword ptr [rip + sky_long_2e0d08], 0
	mov byte ptr [rip + data_2e0d1a], 0
	mov dword ptr [rip + flight_song_volume], 100
	mov r12, r15
	mov r15d, dword ptr [rbp - 64]
	jmp .L66f69
.L66bef:
	cmp dword ptr [rip + current_station_track_hash], 0
	sete al
.L66bf9:
	mov cl, byte ptr [rip + data_2e0d1a]
	cmp cl, 1
	jne .L66c55
	test bl, bl
	je .L66c55
	cmp dword ptr [rip + is_frame_rate_high], 0
	push 27
	pop rdx
	push 54
	pop rsi
	cmove esi, edx
	cmp r13d, esi
	jbe .L66c55
	mov rsi, qword ptr [rip + sky_block_2eba68]
	mov rdi, qword ptr [rbp - 96]
	call request_station_track_list
	mov qword ptr [rip + flight_song_track_list], rax
	test rax, rax
	je .L66cf8
	mov byte ptr [rip + data_2e0d1a], 2
	mov eax, dword ptr [rip + menu_frame_counter]
	mov dword ptr [rip + sky_int_2e0d14], eax
	jmp .L66cf8
.L66c55:
	cmp cl, 1
	not bl
	sete dl
	and dl, bl
	cmp r13d, 61
	setae sil
	and sil, dl
	mov dl, byte ptr [rip + sky_byte_2e0d1b]
	cmp dl, 4
	setl dil
	and dil, sil
	cmp dil, 1
	jne .L66cbf
	inc dl
	mov esi, 2301169230
	mov byte ptr [rip + sky_byte_2e0d1b], dl
	mov eax, dword ptr [rip + menu_frame_counter]
	mov rbx, qword ptr [rbp - 128]
	mov rdi, rbx
	mov dword ptr [rip + sky_int_2e0d14], eax
	call find_station_index_by_hash
	mov rdi, rbx
	mov esi, eax
	call get_station_by_index
	push 1
	pop rdx
	mov rdi, r14
	mov rsi, rax
	call query_station_track
	jmp .L66cf8
.L66cbf:
	cmp cl, 2
	sete sil
	and sil, al
	cmp r13d, 7
	setae dil
	and dil, sil
	cmp dil, 1
	jne .L66e10
	movsx esi, dl
	lea rdi, [rip + aSkyTheSongIsOn]
	xor eax, eax
	mov byte ptr [rip + data_2e0d1a], 3
	inc esi
	call write_log_line
.L66cf8:
	mov edi, NATIVE_GET_CURRENT_TRACK_TIME
	mov esi, 2301169230
	call read_float_native
	cmp byte ptr [rip + data_2e0d1a], 3
	jne .L66d24
	mov eax, dword ptr [rip + menu_frame_counter]
	sub eax, dword ptr [rip + sky_int_2ebae4]
	cmp eax, 1
	sete bl
	jmp .L66d26
.L66d24:
	xor ebx, ebx
.L66d26:
	vmovss xmm1, dword ptr [rip + sky_int_2ebad8]
	mov eax, dword ptr [rip + flight_song_position_ms]
	vucomiss xmm0, xmm1
	setnp dl
	sete cl
	cmp eax, 100001
	jb .L66d94
	and cl, dl
	and cl, bl
	jne .L66d94
	mov ecx, 1000
	xor edx, edx
	lea rdi, [rip + aSkyTheSongStoo]
	div ecx
	mov ecx, dword ptr [rip + block_2e0cb0]
	vmovss xmm1, dword ptr [rip + sky_flight_elapsed_seconds]
	vcvttss2si edx, xmm0
	vmovss dword ptr [rbp - 64], xmm0
	vmulss xmm1, xmm1, dword ptr [rip + int_23fc90]
	vcvttss2si r8d, xmm1
	mov esi, eax
	xor eax, eax
	call write_log_line
	vmovss xmm0, dword ptr [rbp - 64]
	vmovss xmm1, dword ptr [rip + sky_int_2ebad8]
.L66d94:
	vucomiss xmm0, xmm1
	setnp al
	sete cl
	and cl, al
	xor eax, eax
	and cl, bl
	cmp cl, 1
	jne .L66db5
	mov eax, dword ptr [rip + frame_time_microseconds]
	add eax, dword ptr [rip + flight_song_position_ms]
.L66db5:
	mov dword ptr [rip + flight_song_position_ms], eax
	test bl, bl
	je .L66df0
	cmp dword ptr [rip + sky_int_2d88b8], 0
	vmovss xmm2, dword ptr [rip + sky_int_2ebadc]
	mov ecx, dword ptr [rip + frame_time_microseconds]
	vcvtsi2ss xmm1, xmm15, rcx
	vdivss xmm1, xmm1, dword ptr [rip + int_2404f4]
	je .L66e59
	vmulss xmm1, xmm1, dword ptr [rip + int_240718]
	jmp .L66ece
.L66df0:
	mov al, byte ptr [rip + data_2e0d1a]
	cmp al, 3
	je .L66e03
	vxorps xmm2, xmm2, xmm2
	jmp .L66ef1
.L66e03:
	vmovss xmm2, dword ptr [rip + int_23fd10]
	jmp .L66ef1
.L66e10:
	cmp cl, 2
	sete dl
	cmp r13d, 131
	setae sil
	test dl, sil
	jne .L66e39
	cmp cl, 3
	setne cl
	or bl, al
	or bl, cl
	test bl, 1
	jne .L66cf8
.L66e39:
	mov rdi, qword ptr [rbp - 96]
	call get_station_data
	test rax, rax
	je .L66e6a
	cmp byte ptr [rax], 15
	jne .L66e6a
	mov edi, dword ptr [rax + 16]
	push 12
	pop rsi
	call find_audio_metadata_of_type
	jmp .L66e6c
.L66e59:
	cmp eax, 91000
	jae .L66ec6
	vmulss xmm1, xmm1, dword ptr [rip + int_23ffd4]
	jmp .L66ece
.L66e6a:
	xor eax, eax
.L66e6c:
	lea rcx, [rax + 12]
	test rax, rax
	lea rsi, [rip + aNothing]
	mov edx, dword ptr [rip + block_2e0cb0]
	lea rdi, [rip + aSkySPlaysInste]
	cmovne rsi, rcx
	movsx ecx, byte ptr [rip + sky_byte_2e0d1b]
	xor eax, eax
	inc ecx
	call write_log_line
	cmp dword ptr [rip + block_2e0cb0], 7
	je .L66eba
	mov al, byte ptr [rip + sky_byte_2e0d1b]
	inc al
	mov byte ptr [rip + sky_byte_2e0d1b], al
	cmp al, 5
	jl .L66f9a
.L66eba:
	xor edi, edi
	call switch_flight_song
	jmp .L66f69
.L66ec6:
	vmovss xmm1, dword ptr [rip + int_23ffc8]
.L66ece:
	vaddss xmm3, xmm2, xmm1
	vmovss xmm1, dword ptr [rip + int_23fd10]
	mov al, byte ptr [rip + data_2e0d1a]
	vxorps xmm2, xmm2, xmm2
	vcmpltss xmm2, xmm3, xmm2
	vminss xmm1, xmm1, xmm3
	vandnps xmm2, xmm2, xmm1
.L66ef1:
	xor ecx, ecx
	vmovss dword ptr [rip + sky_int_2ebadc], xmm2
	cmp al, 3
	jne .L66f4f
	mov ecx, dword ptr [rip + block_2e0cb0]
	mov eax, 5000
	cmp ecx, 7
	jne .L66f2e
	mov eax, 8000
	sub eax, dword ptr [rip + sky_data_2e0cb8]
	mov edx, eax
	sar edx, 31
	andn edx, edx, eax
	mov eax, 5000
	cmp edx, eax
	cmovl eax, edx
.L66f2e:
	test ecx, ecx
	cmove eax, ecx
	mov ecx, 250000
	xor edx, edx
	imul eax, eax
	div ecx
	vcvtsi2ss xmm1, xmm15, eax
	vmulss xmm1, xmm2, xmm1
	vmulss xmm1, xmm2, xmm1
	vcvttss2si ecx, xmm1
.L66f4f:
	mov dword ptr [rip + flight_song_volume], ecx
	vmovss dword ptr [rip + sky_int_2ebad8], xmm0
	mov eax, dword ptr [rip + menu_frame_counter]
	mov dword ptr [rip + sky_int_2ebae4], eax
.L66f69:
	mov ecx, dword ptr [rbp - 68]
	xor eax, eax
	cmp r12d, 3
	sete al
	test r15b, r15b
	cmovne eax, ecx
	cmp r12d, 2
	cmove eax, ecx
	mov dword ptr [rip + int_2e0cd4], eax
.L66f88:
	add rsp, 392
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L66f9a:
	mov byte ptr [rip + data_2e0d1a], 1
	mov eax, dword ptr [rip + menu_frame_counter]
	mov dword ptr [rip + sky_int_2e0d14], eax
	jmp .L66f69
.L66faf:
	cmp r12d, 400000
	jb .L664c2
	and dword ptr [rip + sky_int_2d88b8], 0
	cmp byte ptr [rip + sky_byte_2d889e], 0
	je .L67513
	mov ecx, dword ptr [rbp - 88]
	vcvttss2si esi, xmm0
	vcvttss2si edx, xmm1
	lea rdi, [rip + aSkyPutWhereHeW]
	xor eax, eax
	xor r13d, r13d
	call write_log_line
	push 1
	pop rdi
	call hold_or_release_flight_vehicle
	xor edi, edi
	jmp .L67336
.L66ffb:
	cmp dword ptr [rbp - 88], 0
	je .L67296
	vmovss xmm0, dword ptr [rip + sky_flight_end_time]
	lea r14, [rip + aAWallThere]
	vaddss xmm0, xmm0, dword ptr [rip + int_23ffc8]
	vmovss dword ptr [rip + sky_flight_elapsed_seconds], xmm0
	jmp .L6729d
.L67029:
	lea r14, [rbp - 176]
	mov rdi, r14
	call get_fly_data
	mov r15, rax
	xor r12d, r12d
	test rax, rax
	mov eax, dword ptr [r14]
	mov esi, eax
	cmove esi, r12d
	je .L6738c
	mov ecx, eax
	sar ecx, 31
	andn r14d, ecx, eax
	xor ecx, ecx
	imul rax, r14, 24
.L67060:
	cmp rax, rcx
	je .L67084
	cmp word ptr [r15 + rcx], 1
	jne .L67078
	movzx edx, word ptr [r15 + rcx + 2]
	cmp r12d, edx
	jb .L6707b
.L67078:
	mov edx, r12d
.L6707b:
	add rcx, 24
	mov r12d, edx
	jmp .L67060
.L67084:
	test r12d, r12d
	je .L6738c
	mov dword ptr [rbp - 100], esi
	cmp dword ptr [rip + sky_flight_variant], 0
	jle .L670a4
	mov eax, dword ptr [rip + sky_flight_variant]
	cmp eax, r12d
	jle .L670cd
.L670a4:
	call find_shared_marker_block
	mov rcx, rax
	xor eax, eax
	test rcx, rcx
	je .L670c0
	cmp word ptr [rcx + 28], 0
	je .L670c0
	movzx eax, word ptr [rcx + 28]
	dec eax
.L670c0:
	xor edx, edx
	div r12d
	inc edx
	mov dword ptr [rip + sky_flight_variant], edx
.L670cd:
	vmovaps xmm0, xmmword ptr [rip + sky_block_242550]
	mov eax, dword ptr [rip + sky_flight_variant]
	vmovss xmm10, dword ptr [rip + int_240a68]
	vmovaps xmm2, xmmword ptr [rip + sky_block_240c60]
	vmovss xmm3, dword ptr [rip + int_23fe98]
	vpbroadcastb xmm4, byte ptr [rip + sky_byte_244912]
	vmovss xmm5, dword ptr [rip + int_23ffc8]
	vmovaps xmm9, xmmword ptr [rip + sky_block_241b50]
	lea rdx, [rip + jpt_67196]
	lea r13, [rip + sky_flight_stage]
	vxorps xmm1, xmm1, xmm1
	xor r8d, r8d
	xor r12d, r12d
	mov qword ptr [rbp - 88], 0
	mov qword ptr [rbp - 80], 0
	vmovups xmmword ptr [rip + sky_data_2d8e80], xmm0
	vmovss xmm0, dword ptr [rip + int_23ff00]
	vmovlps qword ptr [rip + data_2d8e90], xmm0
	vmovaps xmm0, xmmword ptr [rip + sky_block_241a80]
.L67154:
	cmp r8d, 2
	je .L67398
	test r8d, r8d
	mov r9d, eax
	lea r10, [r15 + 4]
	cmove r9d, r8d
	xor r11d, r11d
.L6716f:
	cmp r11, r14
	je .L6728e
	imul rsi, r11, 24
	movzx edi, word ptr [r15 + rsi]
	cmp rdi, 3
	ja .L67282
	movsxd rdi, dword ptr [rdx + 4*rdi]
	lea rcx, [r15 + rsi]
	add rdi, rdx
	jmp rdi
	movzx ecx, word ptr [rcx + 2]
	cmp r9d, ecx
	jne .L67282
	cmp r12d, 71
	jg .L67282
	push 60
	pop rcx
.L671b2:
	cmp rcx, 80
	je .L67282
	vmovss xmm6, dword ptr [r10 + rcx - 60]
	movsxd r12, r12d
	imul rsi, r12, 20
	add rsi, rcx
	vmovss dword ptr [r13 + rsi], xmm6
	xor esi, esi
	cmp rcx, 76
	sete sil
	add rcx, 4
	add r12d, esi
	jmp .L671b2
	movzx esi, word ptr [rcx + 2]
	cmp eax, esi
	jne .L67282
	vmulss xmm6, xmm10, dword ptr [rcx + 4]
	xor esi, esi
	vmovss dword ptr [rip + sky_data_2d8e80], xmm6
	vucomiss xmm3, dword ptr [rcx + 20]
	vmovups xmm6, xmmword ptr [rcx + 8]
	vcmpltss xmm7, xmm6, xmm1
	vcmpltps xmm8, xmm2, xmm6
	vmovss xmm6, xmm6, xmm5
	vmovss xmm7, xmm8, xmm7
	seta sil
	vpinsrd xmm8, xmm4, esi, 3
	vandps xmm7, xmm8, xmm7
	vpslld xmm7, xmm7, 31
	vblendvps xmm6, xmm9, xmm6, xmm7
	vmovups xmmword ptr [rip + data_2d8e84], xmm6
	jmp .L67282
	movzx ecx, word ptr [rcx + 2]
	cmp eax, ecx
	jne .L67282
	lea rcx, [r15 + rsi + 4]
	mov qword ptr [rbp - 80], rcx
	jmp .L67282
	test r8d, r8d
	jne .L67282
	movzx esi, word ptr [rcx + 2]
	cmp eax, esi
	jne .L67282
	vmulps xmm6, xmm0, xmmword ptr [rcx + 4]
	vmovups xmmword ptr [rip + sky_flight_path_start], xmm6
	vmovss xmm6, dword ptr [rcx + 20]
	vmovss dword ptr [rip + sky_data_2d8e7c], xmm6
	push 1
	pop rcx
	mov qword ptr [rbp - 88], rcx
.L67282:
	inc r11
	add r10, 24
	jmp .L6716f
.L6728e:
	inc r8d
	jmp .L67154
.L67296:
	lea r14, [rip + data_265828]
.L6729d:
	mov r15d, dword ptr [rbp - 80]
	mov edi, NATIVE_LOAD_SCENE_STOP
	xor esi, esi
	xor edx, edx
	call call_native_no_result_buffer
	mov byte ptr [rip + sky_flight_target_status], 3
	lea rdi, [rip + aSkyTheFilmCuts]
	mov ecx, r15d
	mov r8, r14
	xor eax, eax
	vcvttss2si esi, dword ptr [rip + sky_flight_path_start]
	vcvttss2si edx, dword ptr [rip + sky_data_2d8e70]
	call write_log_line
.L672da:
	cmp byte ptr [rip + is_sky_camera_updating], 0
	jne .L672fb
	cmp dword ptr [rip + is_custom_camera_view_active], 0
	sete al
	cmp r12d, 90001000
	setae cl
	or cl, al
	je .L67340
.L672fb:
	vmovss xmm0, dword ptr [rip + sky_flight_elapsed_seconds]
	mov edx, dword ptr [rip + is_custom_camera_view_active]
	lea rdi, [rip + aSkyTheFlightIs]
	xor eax, eax
	vmulss xmm0, xmm0, dword ptr [rip + int_23fc90]
	vcvttss2si esi, xmm0
	call write_log_line
	mov dword ptr [rip + is_custom_camera_view_active], 0
	inc dword ptr [rip + game_native_call_count]
	push 10
	pop rdi
.L67336:
	call set_flight_stage
	jmp .L664d0
.L67340:
	cmp r12d, 3001000
	jb .L664d0
	vmovss xmm0, dword ptr [rip + sky_flight_elapsed_seconds]
	vxorps xmm1, xmm1, xmm1
	mov r12d, dword ptr [rbp - 64]
	vucomiss xmm0, xmm1
	jne .L664d4
	jp .L664d4
	cmp dword ptr [rip + is_game_input_blocked], 0
	jne .L664d4
	call is_in_first_person_view
	test eax, eax
	jne .L664d0
	jmp .L672fb
.L6738c:
	and dword ptr [rip + sky_camera_path_index], 0
	jmp .L674f7
.L67398:
	mov r15, qword ptr [rbp - 80]
	test r15, r15
	je .L674bf
	vmovss xmm1, dword ptr [r15 + 12]
	vmovss xmm0, dword ptr [rip + int_240148]
	vfmadd231ss xmm0, xmm1, xmm10
	vmovss dword ptr [rbp - 192], xmm1
	call fast_sine
	vmovaps xmmword ptr [rbp - 352], xmm0
	vmovss xmm0, dword ptr [rbp - 192]
	vmulss xmm0, xmm0, dword ptr [rip + int_240a68]
	call fast_sine
	vmovaps xmmword ptr [rbp - 192], xmm0
	mov dword ptr [rip + data_2d8e94], 1065353216
	vmovss xmm0, dword ptr [rip + int_240a68]
	lea r14, [rbp - 336]
	vmulss xmm0, xmm0, dword ptr [r15]
	mov rdi, r14
	vmovss dword ptr [rip + data_2d8e98], xmm0
	vmovss xmm1, dword ptr [r15 + 4]
	vmovss dword ptr [rip + data_2d8e88], xmm1
	vmovss xmm2, dword ptr [r15 + 8]
	vmovss dword ptr [rip + data_2d8e9c], xmm2
	call compute_orbit_offset
	vbroadcastss xmm0, dword ptr [rip + int_2402b4]
	vmovaps xmm2, xmmword ptr [rbp - 192]
	vmovsd xmm1, qword ptr [r14]
	vbroadcastss xmm3, dword ptr [rbp - 352]
	vxorps xmm0, xmm2, xmm0
	vshufps xmm4, xmm1, xmm1, 225
	vinsertps xmm0, xmm2, xmm0, 28
	vmulps xmm0, xmm0, xmm4
	vfmadd213ps xmm3, xmm1, xmm0
	vsubps xmm0, xmm1, xmm3
	vmovlps qword ptr [rip + sky_data_2d8ea0], xmm0
	vmovss xmm0, dword ptr [r15 + 4]
	vmovss dword ptr [rbp - 352], xmm0
	vmovss xmm0, dword ptr [r15 + 8]
	vmovss dword ptr [rbp - 192], xmm0
	vmovss xmm0, dword ptr [rip + int_240a68]
	vmulss xmm0, xmm0, dword ptr [r15 + 16]
	call fast_sine
	vmovss xmm1, dword ptr [rbp - 192]
	vfmadd132ss xmm0, xmm1, dword ptr [rbp - 352]
	vmovss dword ptr [rip + sky_data_2d8ea8], xmm0
.L674bf:
	cmp dword ptr [rbp - 88], 0
	vmovss xmm0, dword ptr [rip + data_2d8e78]
	mov esi, dword ptr [rbp - 100]
	sete al
	cmp r12d, 8
	setl cl
	xor edx, edx
	or cl, al
	cmove edx, r12d
	vmovlpd qword ptr [rip + sky_flight_heading], xmm0
	mov dword ptr [rip + sky_camera_path_index], edx
	cmp cl, 1
	jne .L6758a
.L674f7:
	mov edx, dword ptr [rip + sky_flight_variant]
	lea rdi, [rip + aSkyNoFlightDRo]
	xor eax, eax
	xor r13d, r13d
	call write_log_line
	jmp .L661da
.L67513:
	vaddss xmm1, xmm2, dword ptr [rip + int_23fd10]
	lea rsi, [rbp - 224]
	vmovlps qword ptr [rsi], xmm0
	vmovss dword ptr [rsi + 8], xmm1
	and dword ptr [rsi + 12], 0
	push 2
	pop rdx
	mov edi, NATIVE_GET_INTERIOR_AT_COORDS
	call call_native_no_result_buffer
	mov dword ptr [rip + sky_int_2d88b4], eax
	test eax, eax
	je .L6755f
	mov eax, eax
	lea rsi, [rbp - 224]
	mov qword ptr [rsi], rax
	push 1
	pop rdx
	mov edi, NATIVE_PIN_INTERIOR_IN_MEMORY
	call call_native_no_result_buffer
.L6755f:
	xor eax, eax
	mov dword ptr [rip + camera_first_view_state], eax
	mov dword ptr [rip + camera_second_view_state], eax
	mov dword ptr [rip + camera_third_view_state], eax
	mov dword ptr [rip + is_spooner_camera_active], eax
	mov dword ptr [rip + is_custom_camera_view_active], 1
	push 6
	jmp .L664bc
.L6758a:
	vmovups ymm0, ymmword ptr [rip + sky_flight_path_end]
	vmovups ymm1, ymmword ptr [rip + sky_flight_path_start]
	mov rax, qword ptr [rip + sky_flight_heading]
	lea rdi, [rbp - 336]
	mov qword ptr [rdi + 64], rax
	vmovups ymmword ptr [rdi + 32], ymm0
	vmovups ymmword ptr [rdi], ymm1
	vzeroupper
	call set_flight_target
	mov byte ptr [rip + sky_flight_target_status], al
	cmp byte ptr [rip + sky_flight_target_status], 0
	je .L675f8
	vmovaps xmm0, xmmword ptr [rip + sky_block_241b50]
	vmovss xmm1, dword ptr [rbp - 324]
	vmovups xmmword ptr [rip + data_2d8e84], xmm0
	vmovss dword ptr [rip + sky_flight_heading], xmm1
	mov dword ptr [rip + data_2d8eb0], 1065353216
	jmp .L67626
.L675f8:
	vmovups ymm0, ymmword ptr [rbp - 336]
	vmovups ymm1, ymmword ptr [rbp - 304]
	mov rax, qword ptr [rbp - 272]
	mov qword ptr [rip + sky_flight_heading], rax
	vmovups ymmword ptr [rip + sky_flight_path_end], ymm1
	vmovups ymmword ptr [rip + sky_flight_path_start], ymm0
.L67626:
	mov edi, dword ptr [rip + sky_camera_path_index]
	vzeroupper
	call get_flight_stage_weight
	vmovss dword ptr [rip + sky_flight_descent_time], xmm0
	xor eax, eax
	vmovss xmm0, dword ptr [rip + sky_flight_descent_time]
	vaddss xmm0, xmm0, dword ptr [rip + int_2404e4]
	vaddss xmm0, xmm0, dword ptr [rip + int_240068]
	vmovss dword ptr [rip + sky_flight_end_time], xmm0
	mov dword ptr [rip + sky_flight_elapsed_seconds], 0
	mov byte ptr [rip + is_sky_camera_updating], 0
.L6766f:
	cmp rax, 3
	je .L67686
	mov ecx, dword ptr [4*rax + GAME_E0EC6E0]
	mov dword ptr [r13 + 4*rax + 48], ecx
	inc rax
	jmp .L6766f
.L67686:
	lea rdi, [rbp - 256]
	mov byte ptr [rip + is_game_clock_overridden], 1
	call get_vehicle_ped_is_in
	cmp eax, 2725352035
	je .L6648d
	test eax, eax
	je .L6648d
	cmp eax, 1435859023
	je .L6648d
	mov edi, eax
	call is_long_gun_weapon
	test eax, eax
	jne .L6648d
	vmovapd xmm0, xmmword ptr [rbp - 256]
	vmovaps ymm1, ymmword ptr [rip + block_2451c0]
	lea rsi, [rbp - 432]
	vmovapd xmmword ptr [rsi], xmm0
	vmovups ymmword ptr [rsi + 16], ymm1
	mov qword ptr [rsi + 48], 1
	and qword ptr [rsi + 56], 0
	push 8
	pop rdx
	mov edi, NATIVE_SET_CURRENT_PED_WEAPON
	vzeroupper
	call call_native_no_result_buffer
	jmp .L6648d
	.size update_sky_switch_flight, . - update_sky_switch_flight
.endif

// Tells whether the sky flight of a switch is running.
.ifndef FROM_C_is_sky_switch_active
	.section .text.is_sky_switch_active,"ax",@progbits
	.globl is_sky_switch_active
	.type is_sky_switch_active,@function
is_sky_switch_active:
	mov ecx, dword ptr [rip + block_2e0cb0]
	xor eax, eax
	lea edx, [rcx - 2]
	cmp edx, 3
	ja .Lf0e82
	push 1
	pop rax
	cmp ecx, 5
	jne .Lf0e82
	vmovss xmm0, dword ptr [rip + sky_flight_end_time]
	vxorps xmm1, xmm1, xmm1
	vucomiss xmm0, xmm1
	jbe .Lf0e82
	vmovss xmm0, dword ptr [rip + sky_flight_elapsed_seconds]
	vmovss xmm1, dword ptr [rip + sky_flight_end_time]
	xor eax, eax
	vaddss xmm1, xmm1, dword ptr [rip + int_23ffec]
	vucomiss xmm0, xmm1
	setbe al
.Lf0e82:
	ret
	.size is_sky_switch_active, . - is_sky_switch_active
.endif

// Unsure: computes the address of a 96 byte entry in 14 tables of a big structure.
.ifndef FROM_C_get_cycle_entry_address
	.section .text.get_cycle_entry_address,"ax",@progbits
	.globl get_cycle_entry_address
	.type get_cycle_entry_address,@function
get_cycle_entry_address:
	imul eax, esi, 56
	mov ecx, esi
	imul rcx, rcx, 5376
	imul rax, rax, 96
	cmp esi, 9
	lea rcx, [rdi + rcx + 525852]
	lea rax, [rdi + rax + 64]
	cmovb rcx, rax
	movsxd rax, edx
	imul rax, rax, 96
	add rax, rcx
	ret
	.size get_cycle_entry_address, . - get_cycle_entry_address
.endif

// Loads all sky flight textures and reports whether every one is there.
.ifndef FROM_C_are_sky_textures_ready
	.section .text.are_sky_textures_ready,"ax",@progbits
	.globl are_sky_textures_ready
	.type are_sky_textures_ready,@function
are_sky_textures_ready:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 16
	call is_sky_data_available
	test eax, eax
	je .L14dbcb
	lea rdi, [rip + aSkyShade]
	call get_loaded_texture
	xor ebx, ebx
	test rax, rax
	lea r14, [rbp - 36]
	setne bl
	xor r12d, r12d
	xor r15d, r15d
.L14dbae:
	cmp r15d, 6
	je .L14dbce
	mov edi, r15d
	mov rsi, r14
	call get_sky_pen_texture
	test rax, rax
	cmove ebx, r12d
	inc r15d
	jmp .L14dbae
.L14dbcb:
	push 1
	pop rbx
.L14dbce:
	xor r15d, r15d
	xor r14d, r14d
.L14dbd4:
	cmp r14d, 19
	je .L14dbee
	mov edi, r14d
	call get_sky_sprite
	test rax, rax
	cmove ebx, r15d
	inc r14d
	jmp .L14dbd4
.L14dbee:
	mov eax, ebx
	add rsp, 16
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size are_sky_textures_ready, . - are_sky_textures_ready
.endif

// Restores camera, effects and settings after the sky flight.
.ifndef FROM_C_end_sky_flight
	.section .text.end_sky_flight,"ax",@progbits
	.globl end_sky_flight
	.type end_sky_flight,@function
end_sky_flight:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov eax, dword ptr [rip + sky_flight_stage]
	cmp eax, 4
	jne .L14dc3e
.L14dc0e:
	cmp dword ptr [rip + integrity_block_frame], 0
	jne .L14dc54
	vmovss xmm0, dword ptr [rip + sky_long_2d8eb4]
	vmovss xmm1, dword ptr [rip + sky_data_2d8eb8]
	vmovss xmm2, dword ptr [rip + sky_int_2d8ebc]
	vmovss xmm3, dword ptr [rip + int_2408bc]
	call teleport_player_to_coords
	jmp .L14dc54
.L14dc3e:
	mov eax, dword ptr [rip + sky_flight_stage]
	cmp eax, 6
	jl .L14dc54
	mov eax, dword ptr [rip + sky_flight_stage]
	cmp eax, 8
	jle .L14dc0e
.L14dc54:
	mov eax, dword ptr [rip + sky_flight_stage]
	cmp eax, 6
	jl .L14dc69
	mov dword ptr [rip + is_custom_camera_view_active], 0
.L14dc69:
	cmp byte ptr [rip + is_game_clock_overridden], 0
	je .L14dc9d
	mov byte ptr [rip + is_game_clock_overridden], 0
	mov eax, dword ptr [rip + player_state_flags]
	test al, 1
	jne .L14dc9d
	mov eax, dword ptr [rip + sky_int_2d88c0]
	mov dword ptr [GAME_E0EC6E0], eax
	mov eax, dword ptr [rip + sky_int_2d88c4]
	mov dword ptr [GAME_E0EC6E4], eax
.L14dc9d:
	mov eax, dword ptr [rip + sky_int_2d88b4]
	test rax, rax
	je .L14dcc3
	and dword ptr [rip + sky_int_2d88b4], 0
	lea rsi, [rbp - 16]
	mov qword ptr [rsi], rax
	push 1
	pop rdx
	mov edi, NATIVE_UNPIN_INTERIOR
	call call_native_no_result_buffer
.L14dcc3:
	vxorps xmm0, xmm0, xmm0
	call set_screen_effect_strength
	xor edi, edi
	xor ebx, ebx
	call set_flight_stage
	mov byte ptr [rip + is_sky_camera_updating], 0
	mov dword ptr [rip + sky_flight_variant], ebx
	and dword ptr [rip + sky_int_2d88b8], 0
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size end_sky_flight, . - end_sky_flight
.endif

// Freezes the entity for the flight and later restores its velocity.
.ifndef FROM_C_hold_or_release_flight_vehicle
	.section .text.hold_or_release_flight_vehicle,"ax",@progbits
	.globl hold_or_release_flight_vehicle
	.type hold_or_release_flight_vehicle,@function
hold_or_release_flight_vehicle:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 112
	mov al, byte ptr [rip + sky_byte_2e0ce1]
	test edi, edi
	vxorps xmm0, xmm0, xmm0
	sete cl
	vmovups ymmword ptr [rbp - 96], ymm0
	test al, al
	setne dl
	or dl, cl
	je .L14ddf2
	test al, al
	setne al
	test edi, edi
	sete cl
	and cl, al
	cmp cl, 1
	jne .L14deb6
	vmovss xmm1, dword ptr [rip + sky_data_2e0cfc]
	vmovss xmm0, dword ptr [rip + sky_long_2e0cf8]
	vmovss xmm2, dword ptr [rip + sky_int_2e0d00]
	mov esi, dword ptr [rip + sky_int_2e0d04]
	lea rdi, [rip + sky_block_2e0ce8]
	vmulss xmm1, xmm1, xmm1
	vfmadd231ss xmm1, xmm0, xmm0
	vfmadd213ss xmm2, xmm2, xmm1
	vmovss dword ptr [rbp - 20], xmm2
	vzeroupper
	call restore_entity_physics
	vmovss xmm1, dword ptr [rbp - 20]
	mov byte ptr [rip + sky_byte_2e0ce1], 0
	vucomiss xmm1, dword ptr [rip + int_23ff6c]
	jbe .L14deb6
	vmovss xmm0, dword ptr [rip + int_240850]
	vucomiss xmm0, xmm1
	jbe .L14deb6
	lea rdi, [rip + sky_block_2e0ce8]
	call get_entity_from_handle
	test rax, rax
	je .L14deb6
	vmovups xmm0, xmmword ptr [rip + sky_block_2e0ce8]
	vmovss xmm2, dword ptr [rip + sky_int_2e0d00]
	vmovsd xmm1, qword ptr [rip + sky_long_2e0cf8]
	lea rsi, [rbp - 64]
	vmovaps xmmword ptr [rsi], xmm0
	vmovsd qword ptr [rsi + 16], xmm1
	vmovss dword ptr [rsi + 24], xmm2
	and dword ptr [rsi + 28], 0
	push 4
	pop rdx
	mov edi, NATIVE_SET_ENTITY_VELOCITY
	call call_native_no_result_buffer
	jmp .L14deb6
.L14ddf2:
	lea rbx, [rbp - 128]
	mov rdi, rbx
	vzeroupper
	call get_player_ped
	test rax, rax
	je .L14deb6
	lea r14, [rbp - 112]
	mov rdi, rbx
	mov rsi, r14
	call get_ped_vehicle
	test rax, rax
	lea rdi, [rip + sky_block_2e0ce8]
	cmove r14, rbx
	mov rax, qword ptr [r14]
	mov qword ptr [rip + sky_block_2e0ce8], rax
	mov qword ptr [rbp - 64], rax
	mov rax, qword ptr [r14 + 8]
	mov qword ptr [rbp - 56], rax
	and qword ptr [rbp - 48], 0
	mov qword ptr [rip + sky_data_2e0cf0], rax
	call is_held_entity
	test eax, eax
	jne .L14deb6
	lea rdi, [rip + sky_block_2e0ce8]
	call get_entity_from_handle
	mov rdi, rax
	call is_ped_or_vehicle
	test eax, eax
	je .L14deb6
	lea rsi, [rbp - 64]
	push 3
	pop rdx
	lea rbx, [rbp - 96]
	mov edi, NATIVE_GET_ENTITY_SPEED_VECTOR
	mov rcx, rbx
	call call_native_guarded
	mov rax, qword ptr [rbx]
	mov ecx, dword ptr [rbx + 8]
	lea rdi, [rip + sky_block_2e0ce8]
	mov qword ptr [rip + sky_long_2e0cf8], rax
	mov dword ptr [rip + sky_int_2e0d00], ecx
	push 1
	pop rsi
	call set_entity_frozen
	call get_zero_value
	mov dword ptr [rip + sky_int_2e0d04], eax
	mov byte ptr [rip + sky_byte_2e0ce1], 1
.L14deb6:
	add rsp, 112
	pop rbx
	pop r14
	pop rbp
	vzeroupper
	ret
	.size hold_or_release_flight_vehicle, . - hold_or_release_flight_vehicle
.endif

// Plays a chosen song on the radio and restores the old one.
.ifndef FROM_C_switch_flight_song
	.section .text.switch_flight_song,"ax",@progbits
	.globl switch_flight_song
	.type switch_flight_song,@function
switch_flight_song:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov r13d, edi
	call get_radio_station_list
	mov r12, rax
	test rax, rax
	je .L14df3b
	mov rdi, r12
	call find_station_track_list
	mov rbx, rax
	test r13d, r13d
	je .L14df54
	test rbx, rbx
	je .L14dfc3
	mov rdi, r12
	mov esi, 2301169230
	call find_station_index_by_hash
	mov rdi, r12
	mov esi, eax
	call get_station_by_index
	push 1
	pop r11
	test rax, rax
	je .L14dfcd
	mov rdi, rax
	mov esi, 200
	mov r15, rax
	mov r14d, r11d
	call collect_station_tracks
	mov r11d, r14d
	mov r14d, eax
	jmp .L14dfd3
.L14df3b:
	xor r15d, r15d
	mov ebx, 0
	mov r11d, 0
	mov r14d, 0
	test r13d, r13d
	jne .L14dfd3
.L14df54:
	mov rax, qword ptr [rip + sky_long_2e0d08]
	test rax, rax
	je .L14dfb4
	cmp rbx, rax
	jne .L14df8f
	mov esi, dword ptr [rip + sky_int_2e0d10]
	mov rdi, r12
	call find_station_index_by_hash
	mov rdi, r12
	mov esi, eax
	call get_station_by_index
	movsx edx, byte ptr [rip + sky_byte_2e0d18]
	mov rdi, rbx
	mov rsi, rax
	call query_station_track
.L14df8f:
	and qword ptr [rip + sky_long_2e0d08], 0
	mov byte ptr [rip + data_2e0d1a], 0
	mov dword ptr [rip + flight_song_volume], 100
	mov eax, dword ptr [rip + menu_frame_counter]
	mov dword ptr [rip + radio_last_change_frame], eax
.L14dfb4:
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L14dfc3:
	xor r15d, r15d
	xor ebx, ebx
	xor r11d, r11d
	jmp .L14dfd0
.L14dfcd:
	xor r15d, r15d
.L14dfd0:
	xor r14d, r14d
.L14dfd3:
	mov r13, qword ptr [rip + station_track_table]
	mov eax, r14d
	lea rcx, [rip + aRunAwayWithMe]
	sar eax, 31
	andn r12d, eax, r14d
	xor eax, eax
	push 32
	pop rdx
.L14dff1:
	cmp rax, r12
	je .L14e042
	mov rsi, rax
	xor edi, edi
	shl rsi, 4
	mov rsi, qword ptr [r13 + rsi + 8]
.L14e004:
	cmp rdi, 16
	je .L14e034
	mov r9b, byte ptr [rsi + rdi + 12]
	mov r8b, byte ptr [rdi + rcx]
	mov r10d, r9d
	or r10b, 32
	cmp r9b, 95
	movzx r9d, r10b
	cmove r9d, edx
	or r8b, 32
	cmp r9b, r8b
	jne .L14e03a
	inc rdi
	jmp .L14e004
.L14e034:
	cmp byte ptr [rsi + 28], 0
	je .L14e03f
.L14e03a:
	inc rax
	jmp .L14dff1
.L14e03f:
	mov r12d, eax
.L14e042:
	mov dword ptr [rip + radio_list_cache_id], 4294967294
	cmp r12d, r14d
	jne .L14e073
	lea rdi, [rip + aSkyNoSongOwnRa]
	mov esi, r11d
	mov edx, r14d
	xor eax, eax
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp write_log_line
.L14e073:
	cmp qword ptr [rip + sky_long_2e0d08], 0
	jne .L14e0a5
	lea rdi, [rbx + 448]
	call read_pointer_checked
	mov rdi, rax
	call get_station_name_hash
	mov dword ptr [rip + sky_int_2e0d10], eax
	cmp byte ptr [rbx + 983], 0
	setne byte ptr [rip + sky_byte_2e0d18]
.L14e0a5:
	mov eax, r12d
	shl rax, 4
	vmovups xmm0, xmmword ptr [r13 + rax]
	vmovups xmmword ptr [rip + sky_block_2eba68], xmm0
	mov dword ptr [rip + flight_song_volume], 0
	push 1
	pop rdx
	mov rdi, rbx
	mov rsi, r15
	call query_station_track
	mov qword ptr [rip + sky_long_2e0d08], rbx
	mov word ptr [rip + sky_short_2e0d19], 256
	mov byte ptr [rip + sky_byte_2e0d1b], 0
	lea r9, [rip + data_252677]
	lea rdi, [rip + aSkySongDOfDTun]
	mov esi, r12d
	mov edx, r14d
	mov ecx, dword ptr [rip + menu_frame_counter]
	mov dword ptr [rip + sky_int_2e0d14], ecx
	lea rcx, [rip + data_255a86]
	cmp byte ptr [rip + sky_byte_2e0d18], 0
	mov r8d, dword ptr [rip + sky_int_2e0d10]
	cmove r9, rcx
	mov ecx, eax
	xor eax, eax
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp write_log_line
	.size switch_flight_song, . - switch_flight_song
.endif

// Unsure: calls a native for two indexes when the wanted state changes.
.ifndef FROM_C_set_flight_audio_flags
	.section .text.set_flight_audio_flags,"ax",@progbits
	.globl set_flight_audio_flags
	.type set_flight_audio_flags,@function
set_flight_audio_flags:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	movsx eax, byte ptr [rip + sky_byte_2e0d1c]
	mov ebx, edi
	cmp edi, eax
	jne .L14e16d
.L14e158:
	mov byte ptr [rip + sky_byte_2e0d1c], bl
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L14e16d:
	mov r12d, ebx
	xor r13d, r13d
	lea r14, [rbp - 64]
	xor r12d, 1
	push 2
	pop r15
.L14e17f:
	cmp r13, 2
	je .L14e158
	mov edi, NATIVE_UI_PROMPT_ALLOW_PROMPT_TYPE
	mov rsi, r14
	mov edx, r15d
	mov qword ptr [rbp - 64], r13
	mov qword ptr [rbp - 56], r12
	call call_native_no_result_buffer
	inc r13
	jmp .L14e17f
	.size set_flight_audio_flags, . - set_flight_audio_flags
.endif

// Maps a stage and substate to a small code.
.ifndef FROM_C_classify_flight_stage
	.section .text.classify_flight_stage,"ax",@progbits
	.globl classify_flight_stage
	.type classify_flight_stage,@function
classify_flight_stage:
	mov ecx, dword ptr [rdi + 4]
	cmp ecx, 3
	jne .L14e1ae
	push 1
	pop rax
	ret
.L14e1ae:
	add ecx, -8
	xor eax, eax
	cmp ecx, -4
	jb .L14e1c5
	xor eax, eax
	cmp dword ptr [rdi + 8], 2
	sete al
	lea eax, [rax + rax + 2]
.L14e1c5:
	ret
	.size classify_flight_stage, . - classify_flight_stage
.endif

// Returns the sky texture for a sprite index.
.ifndef FROM_C_get_sky_sprite
	.section .text.get_sky_sprite,"ax",@progbits
	.globl get_sky_sprite
	.type get_sky_sprite,@function
get_sky_sprite:
	test edi, edi
	je .L14e1db
	cmp edi, 9
	jge .L14e1e7
	lea rdi, [rip + aSkyDot]
	.byte 0xe9,0x7a,0x00,0x00,0x00
.L14e1db:
	lea rdi, [rip + aSkyVig]
	.byte 0xe9,0x6e,0x00,0x00,0x00
.L14e1e7:
	lea ecx, [rdi - 10]
	mov dl, -73
	cmp ecx, 8
	setb al
	shr dl, cl
	test al, dl
	je .L14e20a
	mov eax, ecx
	lea rdx, [rip + sky_pointer_23fb80]
	mov rdi, qword ptr [rdx + 8*rax]
	.byte 0xe9,0x4b,0x00,0x00,0x00
.L14e20a:
	cmp edi, 18
	lea rax, [rip + aSkySpark]
	lea rdi, [rip + aSkyGlow]
	cmovae rdi, rax
	.byte 0xe9,0x31,0x00,0x00,0x00
	.size get_sky_sprite, . - get_sky_sprite
.endif

// Checks that the loader's sky data flag is set.
.ifndef FROM_C_is_sky_data_available
	.section .text.is_sky_data_available,"ax",@progbits
	.globl is_sky_data_available
	.type is_sky_data_available,@function
is_sky_data_available:
	mov rcx, qword ptr [rip + shared_helper_state]
	cmp dword ptr [rip + sky_int_2eba58], 0
	je .L14e238
	push 1
	pop rax
.L14e237:
	ret
.L14e238:
	xor eax, eax
	test rcx, rcx
	je .L14e237
	cmp byte ptr [rcx + 601140], 0
	je .L14e237
	xor eax, eax
	cmp byte ptr [rcx + 601141], 0
	sete al
	ret
	.size is_sky_data_available, . - is_sky_data_available
.endif

// Returns a numbered sky pen picture and its width.
.ifndef FROM_C_get_sky_pen_texture
	.section .text.get_sky_pen_texture,"ax",@progbits
	.globl get_sky_pen_texture
	.type get_sky_pen_texture,@function
get_sky_pen_texture:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 16
	lea rax, [rbp - 32]
	movabs rcx, 3489838294571248499
	add dil, 48
	mov rbx, rsi
	mov qword ptr [rax], rcx
	mov byte ptr [rax + 8], 0
	mov byte ptr [rax + 7], dil
	mov rdi, rax
	call get_loaded_texture
	mov r14, rax
	test rax, rax
	je .L14e300
	lea rdi, [rbp - 32]
	lea rdx, [rbp - 20]
	xor esi, esi
	call get_data_file_entry
	movzx eax, word ptr [rax + 24]
	jmp .L14e302
.L14e300:
	xor eax, eax
.L14e302:
	mov dword ptr [rbx], eax
	mov rax, r14
	add rsp, 16
	pop rbx
	pop r14
	pop rbp
	ret
	.size get_sky_pen_texture, . - get_sky_pen_texture
.endif

// Applies or clears a screen modifier with the given strength.
.ifndef FROM_C_set_screen_effect_strength
	.section .text.set_screen_effect_strength,"ax",@progbits
	.globl set_screen_effect_strength
	.type set_screen_effect_strength,@function
set_screen_effect_strength:
	push rbp
	mov rbp, rsp
	sub rsp, 16
	vucomiss xmm0, dword ptr [rip + int_2403c8]
	mov eax, 4128693172
	mov qword ptr [rbp - 8], rax
	mov al, byte ptr [rip + sky_byte_2eba5c]
	jbe .L14e458
	test al, 1
	jne .L14e452
	mov byte ptr [rip + sky_byte_2eba5c], 1
	lea rsi, [rbp - 8]
	push 1
	pop rdx
	mov edi, NATIVE_SET_TIMECYCLE_MODIFIER_BY_HASH
	vmovss dword ptr [rbp - 12], xmm0
	call call_native_no_result_buffer
	vmovss xmm0, dword ptr [rbp - 12]
.L14e452:
	vmovd eax, xmm0
	jmp .L14e490
.L14e458:
	test al, 1
	je .L14e4a4
	mov eax, dword ptr [rip + screen_effect_handle]
	lea rsi, [rbp - 8]
	xor edx, edx
	mov edi, NATIVE_CLEAR_TIMECYCLE_MODIFIER
	mov byte ptr [rip + sky_byte_2eba5c], 0
	test rax, rax
	mov qword ptr [rsi], rax
	mov eax, NATIVE_SET_TIMECYCLE_MODIFIER_BY_HASH
	setne dl
	cmovne rdi, rax
	call call_native_no_result_buffer
	mov eax, 1065353216
.L14e490:
	lea rsi, [rbp - 8]
	mov qword ptr [rsi], rax
	push 1
	pop rdx
	mov edi, NATIVE_SET_TIMECYCLE_MODIFIER_STRENGTH
	call call_native_no_result_buffer
.L14e4a4:
	add rsp, 16
	pop rbp
	ret
	.size set_screen_effect_strength, . - set_screen_effect_strength
.endif

// Stores the flight stage and the frame it started.
.ifndef FROM_C_set_flight_stage
	.section .text.set_flight_stage,"ax",@progbits
	.globl set_flight_stage
	.type set_flight_stage,@function
set_flight_stage:
	mov dword ptr [rip + sky_flight_stage], edi
	mov eax, dword ptr [rip + menu_frame_counter]
	mov dword ptr [rip + sky_stage_start_frame], eax
	ret
	.size set_flight_stage, . - set_flight_stage
.endif

// Checks a handle against the one currently held.
.ifndef FROM_C_is_held_entity
	.section .text.is_held_entity,"ax",@progbits
	.globl is_held_entity
	.type is_held_entity,@function
is_held_entity:
	xor eax, eax
	cmp dword ptr [rip + is_camera_holding_subject], 0
	je .L14e4e4
	mov rcx, qword ptr [rip + camera_subject_handle]
	cmp rcx, qword ptr [rdi]
	jne .L14e4e4
	mov rcx, qword ptr [rip + data_2d7fc8]
	xor eax, eax
	cmp rcx, qword ptr [rdi + 8]
	sete al
.L14e4e4:
	ret
	.size is_held_entity, . - is_held_entity
.endif

// Restores a ped or vehicle after it was held.
.ifndef FROM_C_restore_entity_physics
	.section .text.restore_entity_physics,"ax",@progbits
	.globl restore_entity_physics
	.type restore_entity_physics,@function
restore_entity_physics:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov r14d, esi
	mov rbx, rdi
	call get_entity_from_handle
	mov r15, rax
	test rax, rax
	je .L14e58f
	cmp byte ptr [r15 + 48], 3
	jne .L14e58f
	mov eax, GAME_CODE_1A42400
	mov rdi, r15
	call rax
	mov r12, rax
	jmp .L14e592
.L14e58f:
	xor r12d, r12d
.L14e592:
	mov rdi, r12
	call is_valid_pointer
	test eax, eax
	je .L14e5c6
	add r12, 16
	mov eax, r14d
	movabs rdx, 5204221111037853696
	xor esi, esi
	or rdx, rax
	mov eax, GAME_CODE_3AD2390
	mov rdi, r12
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	jmp rax
.L14e5c6:
	mov rdi, r15
	call is_ped_or_vehicle
	test eax, eax
	je .L14e5e4
	mov rdi, rbx
	xor esi, esi
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	jmp set_entity_frozen
.L14e5e4:
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size restore_entity_physics, . - restore_entity_physics
.endif

// Loads the v2g_fly data block and returns its size.
.ifndef FROM_C_get_fly_data
	.section .text.get_fly_data,"ax",@progbits
	.globl get_fly_data
	.type get_fly_data,@function
get_fly_data:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 16
	mov rbx, rdi
	lea rdi, [rip + aV2gFly]
	push 24
	pop rsi
	lea r14, [rbp - 20]
	mov rdx, r14
	call get_data_file_entry
	mov ecx, dword ptr [r14]
	mov dword ptr [rbx], ecx
	add rsp, 16
	pop rbx
	pop r14
	pop rbp
	ret
	.size get_fly_data, . - get_fly_data
.endif

// Takes the stored destination and reports whether it is over 40 m away.
.ifndef FROM_C_set_flight_target
	.section .text.set_flight_target,"ax",@progbits
	.globl set_flight_target
	.type set_flight_target,@function
set_flight_target:
	mov rcx, qword ptr [rip + shared_helper_state]
	xor eax, eax
	test rcx, rcx
	je .L14e8e7
	cmp byte ptr [rcx + 601140], 0
	je .L14e8e7
	cmp byte ptr [rcx + 601142], 0
	je .L14e8e7
	vmovss xmm0, dword ptr [rcx + 601124]
	vmovss xmm1, dword ptr [rcx + 601128]
	vmovss xmm2, dword ptr [rcx + 601132]
	vxorps xmm5, xmm5, xmm5
	xor eax, eax
	vsubss xmm4, xmm1, dword ptr [rdi + 4]
	vsubss xmm3, xmm0, dword ptr [rdi]
	vmovups ymmword ptr [rip + data_2d8e94], ymm5
	vmovups ymmword ptr [rip + sky_data_2d8e7c], ymm5
	vmovss dword ptr [rip + sky_flight_path_start], xmm0
	vaddss xmm0, xmm2, dword ptr [rip + int_23ffc8]
	vmovss dword ptr [rip + sky_data_2d8e70], xmm1
	vmulss xmm1, xmm4, xmm4
	vfmadd231ss xmm1, xmm3, xmm3
	vucomiss xmm1, dword ptr [rip + int_240688]
	vmovss dword ptr [rip + data_2d8e74], xmm0
	vmovss xmm0, dword ptr [rcx + 601136]
	seta al
	vmovss dword ptr [rip + data_2d8e78], xmm0
.L14e8e7:
	vzeroupper
	ret
	.size set_flight_target, . - set_flight_target
.endif

// Returns 0.75 per step above three.
.ifndef FROM_C_get_flight_stage_weight
	.section .text.get_flight_stage_weight,"ax",@progbits
	.globl get_flight_stage_weight
	.type get_flight_stage_weight,@function
get_flight_stage_weight:
	vxorps xmm0, xmm0, xmm0
	cmp edi, 4
	jl .L14e92f
	add edi, -3
	vcvtsi2ss xmm0, xmm15, edi
	vmulss xmm0, xmm0, dword ptr [rip + int_240778]
.L14e92f:
	ret
	.size get_flight_stage_weight, . - get_flight_stage_weight
.endif

// Returns the larger of two smooth timing windows.
.ifndef FROM_C_combine_two_pulses
	.section .text.combine_two_pulses,"ax",@progbits
	.globl combine_two_pulses
	.type combine_two_pulses,@function
combine_two_pulses:
	push rbp
	mov rbp, rsp
	sub rsp, 16
	vmovss dword ptr [rbp - 16], xmm2
	vmovss dword ptr [rbp - 8], xmm1
	vmovss xmm1, dword ptr [rip + int_240764]
	vmovss xmm2, dword ptr [rip + int_24024c]
	vmovss dword ptr [rbp - 4], xmm0
	call smooth_pulse_window
	vmovss dword ptr [rbp - 12], xmm0
	vmovss xmm0, dword ptr [rbp - 4]
	vmovss xmm1, dword ptr [rip + int_240138]
	vmovss xmm2, dword ptr [rip + int_23ff68]
	vsubss xmm0, xmm0, dword ptr [rbp - 8]
	vaddss xmm0, xmm0, dword ptr [rbp - 16]
	call smooth_pulse_window
	vmovss xmm1, dword ptr [rbp - 12]
	vmaxss xmm0, xmm1, xmm0
	add rsp, 16
	pop rbp
	ret
	.size combine_two_pulses, . - combine_two_pulses
.endif

// Computes a rotated camera offset from two angles and a radius.
.ifndef FROM_C_compute_orbit_offset
	.section .text.compute_orbit_offset,"ax",@progbits
	.globl compute_orbit_offset
	.type compute_orbit_offset,@function
compute_orbit_offset:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 24
	vmovss dword ptr [rbp - 16], xmm0
	vmovss xmm0, dword ptr [rip + data_2d8e78]
	mov rbx, rdi
	vmovss dword ptr [rbp - 32], xmm2
	vmovss dword ptr [rbp - 28], xmm1
	vmovss dword ptr [rbp - 12], xmm0
	call fast_sine
	vmovss dword ptr [rbp - 24], xmm0
	vmovss xmm0, dword ptr [rbp - 12]
	vaddss xmm0, xmm0, dword ptr [rip + int_240148]
	call fast_sine
	vmovss dword ptr [rbp - 12], xmm0
	vmovss xmm0, dword ptr [rip + int_240148]
	vaddss xmm0, xmm0, dword ptr [rbp - 16]
	call fast_sine
	vmovss dword ptr [rbp - 20], xmm0
	vmovss xmm0, dword ptr [rbp - 16]
	call fast_sine
	vmovss xmm4, dword ptr [rbp - 12]
	vmovss xmm3, dword ptr [rbp - 24]
	vmovss xmm5, dword ptr [rbp - 20]
	vmovss xmm2, dword ptr [rbp - 28]
	vmulss xmm1, xmm4, xmm0
	vmulss xmm0, xmm3, xmm0
	vfnmadd231ss xmm1, xmm3, xmm5
	vfmadd231ss xmm0, xmm4, xmm5
	vmulss xmm1, xmm2, xmm1
	vmulss xmm0, xmm2, xmm0
	vmovss dword ptr [rbx], xmm1
	vmovss xmm1, dword ptr [rbp - 32]
	vmovss dword ptr [rbx + 4], xmm0
	vmovss dword ptr [rbx + 8], xmm1
	add rsp, 24
	pop rbx
	pop rbp
	ret
	.size compute_orbit_offset, . - compute_orbit_offset
.endif

// Returns a pseudo-varied delay from an index.
.ifndef FROM_C_get_varied_delay_ms
	.section .text.get_varied_delay_ms,"ax",@progbits
	.globl get_varied_delay_ms
	.type get_varied_delay_ms,@function
get_varied_delay_ms:
	imul eax, edi, 373
	push 5
	pop rcx
	xor edx, edx
	div ecx
	imul eax, edx, 80
	add eax, 700
	ret
	.size get_varied_delay_ms, . - get_varied_delay_ms
.endif
