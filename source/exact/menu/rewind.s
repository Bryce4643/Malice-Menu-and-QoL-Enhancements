// The exact code of menu/rewind.c, function by function. Assembled, it is byte for byte what the original has.
	.include "menu/names.inc"
	.intel_syntax noprefix

// Records and plays back the rewind with its sound and time scale.
.ifndef FROM_C_update_time_rewind
	.section .text.update_time_rewind,"ax",@progbits
	.globl update_time_rewind
	.type update_time_rewind,@function
update_time_rewind:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 5816
	mov r15, qword ptr [rip + rewind_shared_state]
	test r15, r15
	je .La08c4
	cmp dword ptr [rip + is_rewind_active], 0
	mov r14d, esi
	mov r12d, edi
	jne .La079f
	cmp dword ptr [r15 + 2460], 0
	jne .La079f
	call is_rewind_busy
	test eax, eax
	je .La08c4
.La079f:
	cmp dword ptr [r15 + 26680], 0
	je .La08d6
.La07ad:
	test r14b, 85
	jne .La07c9
	call is_game_flag_set
	test eax, eax
	jne .La07c9
	cmp dword ptr [rip + player_state_flags], 0
	je .La09d2
.La07c9:
	xor ebx, ebx
.La07cb:
	cmp dword ptr [r15 + 26680], 0
	je .La091b
.La07d9:
	mov qword ptr [rbp - 88], r15
	movzx r15d, bl
	test r12d, r12d
	je .La0836
	mov eax, dword ptr [rip + is_rewind_active]
	xor r13d, r13d
	test r14d, r14d
	jne .La0839
	test eax, eax
	je .La0839
	test bl, bl
	je .La0839
	cmp dword ptr [rip + is_spooner_mode_on], 0
	jne .La0836
	cmp dword ptr [rip + is_custom_camera_view_active], 0
	jne .La0836
	cmp dword ptr [rip + is_map_switch_streaming], 0
	jne .La0836
	cmp dword ptr [rip + is_emote_wheel_enabled], 0
	jne .La0836
	cmp dword ptr [rip + selected_time_effect_entry], 0
	jne .La0836
	cmp dword ptr [rip + is_time_rewind_blocked], 0
	je .La0c66
.La0836:
	xor r13d, r13d
.La0839:
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [rbp - 368], ymm0
	vmovups ymmword ptr [rbp - 384], ymm0
	vmovups ymmword ptr [rbp - 416], ymm0
	test r15d, r15d
	je .La08b5
	test r13b, r13b
	jne .La086c
	mov rax, qword ptr [rbp - 88]
	cmp dword ptr [rax + 26680], 0
	je .La08b5
.La086c:
	lea rbx, [rbp - 400]
	vmovups ymmword ptr [rbp - 5808], ymm0
	mov rdi, rbx
	vzeroupper
	call get_player_ped
	test rax, rax
	je .La08b5
	mov rdi, rbx
	call get_entity_from_handle
	mov qword ptr [rbp - 368], rax
	test rax, rax
	je .La08b5
	mov edi, GAME_E0DBCB0
	mov r14, rax
	call read_game_global_pointer
	cmp r14, rax
	je .La0967
.La08b5:
	mov rdi, qword ptr [rbp - 88]
.La08b9:
	mov esi, r15d
	vzeroupper
	call reset_rewind_session
.La08c4:
	add rsp, 5816
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.La08d6:
	cmp dword ptr [r15 + 26676], 0
	je .La08f6
	mov rdi, r15
	call restore_time_scale_after_rewind
	cmp dword ptr [r15 + 26680], 0
	jne .La07ad
.La08f6:
	test r14b, 21
	jne .La07ad
	cmp dword ptr [r15 + 26684], 0
	je .La07ad
	mov rdi, r15
	call restore_player_after_rewind
	jmp .La07ad
.La091b:
	call is_camera_system_ready
	test eax, eax
	je .La0941
	xor edi, edi
	test r14b, 85
	sete dil
	call stop_rewind_visuals
	cmp dword ptr [r15 + 26680], 0
	jne .La07d9
.La0941:
	call has_pending_rewind_restores
	test eax, eax
	sete al
	test r14b, 21
	setne cl
	or cl, al
	jne .La07d9
	push 1
	pop rdi
	call reset_rewind_tracking
	jmp .La07d9
.La0967:
	lea rdx, [rbp - 404]
	mov edi, GAME_E0ECE80
	mov rsi, qword ptr [rdx + 36]
	call get_pool_handle_of_pointer
	test eax, eax
	je .La08b5
	mov r14, qword ptr [rbp - 368]
	mov rdi, r14
	call get_entity_model_hash
	mov qword ptr [rbp - 416], rax
	test rax, rax
	je .La08b5
	mov eax, dword ptr [r14 + 156]
	lea r14, [rbp - 384]
	mov rdi, rbx
	mov rsi, r14
	mov dword ptr [r14 - 24], eax
	call get_ped_vehicle
	test rax, rax
	je .La09e1
	mov rdi, r14
	call get_entity_from_handle
	mov r14, rax
	jmp .La09e4
.La09d2:
	call is_sky_switch_active
	test eax, eax
	sete bl
	jmp .La07cb
.La09e1:
	xor r14d, r14d
.La09e4:
	mov qword ptr [rbp - 360], r14
	mov rdi, qword ptr [rbp - 368]
	call get_model_fragment_data
	cmp r14, rax
	jne .La08b5
	mov rdi, qword ptr [rbp - 360]
	test rdi, rdi
	je .La0a6a
	xor esi, esi
	call is_live_vehicle_pointer
	test eax, eax
	je .La08b5
	mov r14, qword ptr [rbp - 360]
	mov rdi, r14
	call get_entity_model_hash
	test rax, rax
	je .La08b5
	mov rdi, r14
	call is_automobile_entity
	test eax, eax
	je .La08b5
	mov rdi, r14
	call can_vehicle_take_damage_state
	test eax, eax
	je .La08b5
	mov rdi, qword ptr [rbp - 360]
	call get_carried_or_linked_ped
	test rax, rax
	jne .La08b5
	jmp .La0ab7
.La0a6a:
	vmovaps xmm0, xmmword ptr [rbp - 400]
	lea rsi, [rbp - 896]
	vmovaps xmmword ptr [rsi], xmm0
	and qword ptr [rsi + 16], 0
	push 3
	pop rdx
	lea r14, [rbp - 5808]
	mov edi, NATIVE_GET_VEHICLE_PED_IS_ENTERING
	mov rcx, r14
	call call_native_with_result
	mov rax, qword ptr [r14 + 8]
	or rax, qword ptr [r14]
	jne .La0ab7
	lea rcx, [rbp - 5808]
	mov edi, NATIVE_GET_LAST_DRIVEN_VEHICLE
	xor esi, esi
	xor edx, edx
	call call_native_with_result
.La0ab7:
	lea rbx, [rbp - 348]
	lea rdi, [rbp - 5808]
	mov r14, qword ptr [rbx - 20]
	mov r12, qword ptr [rbx - 12]
	call get_entity_from_handle
	and qword ptr [rbx - 4], 0
	and dword ptr [rbx + 4], 0
	mov qword ptr [rbp - 64], rax
	test r12, r12
	je .La0b24
	mov rdi, r12
	mov rsi, rbx
	call is_live_vehicle_pointer
	test eax, eax
	je .La0b24
	mov ebx, 131071
	and ebx, dword ptr [r14 + 156]
	xor r14d, r14d
.La0b02:
	cmp r14d, 16
	je .La0c77
	mov rdi, r12
	mov esi, r14d
	call get_vehicle_seat_occupant
	cmp eax, ebx
	je .La0c90
	inc r14d
	jmp .La0b02
.La0b24:
	mov r12, qword ptr [rbp - 64]
	test r12, r12
	je .La0ccd
	add r14, 64
	mov rdi, r14
	call get_entity_position
	lea rsi, [rbp - 528]
	lea rdx, [rbp - 624]
	mov rdi, r12
	vmovaps xmmword ptr [rbp - 80], xmm0
	call read_bounds_with_height_check
	test eax, eax
	je .La0ccd
	mov r12, qword ptr [rbp - 64]
	add r12, 64
	mov rdi, r12
	call get_entity_rotation_quaternion
	vmulps xmm0, xmm0, xmmword ptr [rip + block_240d20]
	mov r14, qword ptr [rbp - 64]
	mov rdi, r12
	vmovaps xmmword ptr [rbp - 128], xmm0
	call get_entity_position
	vmovaps xmm1, xmmword ptr [rbp - 80]
	vsubps xmm1, xmm1, xmm0
	vmovaps xmm0, xmmword ptr [rbp - 128]
	call rotate_vector_by_quaternion
	vmovss xmm1, dword ptr [rbp - 528]
	vaddss xmm1, xmm1, dword ptr [rip + int_2407e4]
	vucomiss xmm0, xmm1
	jbe .La0ccd
	vmovss xmm1, dword ptr [rbp - 624]
	vaddss xmm1, xmm1, dword ptr [rip + int_240764]
	vucomiss xmm1, xmm0
	jbe .La0ccd
	vmovss xmm2, dword ptr [rbp - 524]
	vmovshdup xmm1, xmm0
	vaddss xmm2, xmm2, dword ptr [rip + int_2407e4]
	vucomiss xmm1, xmm2
	jbe .La0ccd
	vmovss xmm2, dword ptr [rbp - 620]
	vaddss xmm2, xmm2, dword ptr [rip + int_240764]
	vucomiss xmm2, xmm1
	jbe .La0ccd
	vmovss xmm1, dword ptr [rbp - 520]
	vshufpd xmm0, xmm0, xmm0, 1
	vaddss xmm1, xmm1, dword ptr [rip + int_24022c]
	vucomiss xmm0, xmm1
	jbe .La0ccd
	vmovss xmm1, dword ptr [rbp - 616]
	vaddss xmm1, xmm1, dword ptr [rip + int_2407e0]
	vucomiss xmm1, xmm0
	jbe .La0ccd
	mov rdi, r14
	mov rsi, rbx
	call is_live_vehicle_pointer
	test eax, eax
	je .La0ccd
	mov eax, dword ptr [r14 + 156]
	mov dword ptr [rbp - 352], eax
	mov byte ptr [rbp - 344], 2
	jmp .La0ccd
.La0c66:
	cmp byte ptr [GAME_D05CEC0], 0
	sete r13b
	jmp .La0839
.La0c77:
	mov eax, dword ptr [r12 + 156]
	mov cl, 2
	mov dword ptr [rbp - 352], eax
	mov byte ptr [rbp - 343], 16
	jmp .La0cc7
.La0c90:
	mov eax, dword ptr [r12 + 156]
	mov dword ptr [rbp - 352], eax
	mov byte ptr [rbp - 343], r14b
	push 2
	pop rdx
	mov edi, NATIVE_IS_PED_SITTING_IN_ANY_VEHICLE
	lea rsi, [rbp - 400]
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	and al, 1
	mov cl, 2
	sub cl, al
.La0cc7:
	mov byte ptr [rbp - 344], cl
.La0ccd:
	mov rbx, qword ptr [rbp - 88]
	cmp dword ptr [rbx + 2460], 0
	je .La0cfc
	lea rsi, [rbx + 2480]
	lea rdi, [rbp - 416]
	push 16
	pop rdx
	call memcmp
	test eax, eax
	je .La0cfc
	mov rdi, rbx
	jmp .La08b9
.La0cfc:
	mov rdi, qword ptr [rbp - 368]
	add rdi, 64
	call get_entity_position
	vmovaps xmm1, xmm0
	vmovaps xmmword ptr [rbp - 64], xmm0
	call dot_product_4d
	vmovss xmm1, dword ptr [rip + rewind_int_23fff0]
	vucomiss xmm1, xmm0
	jbe .La08b5
	call get_time_microseconds
	mov rdi, qword ptr [rbp - 88]
	mov r14, rax
	cmp dword ptr [rdi + 2460], 0
	je .La0e17
	cmp dword ptr [rdi + 26680], 0
	je .La0d62
	vmovss xmm0, dword ptr [rip + int_23ffe0]
	lea rax, [rdi + 26656]
	jmp .La0ded
.La0d62:
	mov rcx, r14
	sub rcx, qword ptr [rdi]
	movsxd rax, dword ptr [rdi + 2456]
	js .La0d78
	vcvtsi2ss xmm1, xmm15, rcx
	jmp .La0d8d
.La0d78:
	mov rdx, rcx
	and ecx, 1
	shr rdx
	or rcx, rdx
	vcvtsi2ss xmm0, xmm15, rcx
	vaddss xmm1, xmm0, xmm0
.La0d8d:
	vmovss xmm0, dword ptr [rip + int_2408b8]
	mov rsi, qword ptr [rbp - 88]
	imul rcx, rax, 80
	mov rdx, qword ptr [rsi + 8]
	sub rdx, qword ptr [rsi + 8*rax + 40]
	vmulss xmm1, xmm1, xmm0
	js .La0db3
	vcvtsi2ss xmm2, xmm15, rdx
	jmp .La0dc8
.La0db3:
	mov rax, rdx
	and edx, 1
	shr rax
	or rdx, rax
	vcvtsi2ss xmm2, xmm15, rdx
	vaddss xmm2, xmm2, xmm2
.La0dc8:
	vfmadd213ss xmm0, xmm2, xmm1
	vmulss xmm0, xmm0, dword ptr [rip + int_240080]
	mov rax, qword ptr [rbp - 88]
	vaddss xmm0, xmm0, dword ptr [rip + int_2402c8]
	lea rax, [rax + rcx + 2496]
	vmulss xmm0, xmm0, xmm0
.La0ded:
	vmovss dword ptr [rbp - 80], xmm0
	vmovaps xmm0, xmmword ptr [rbp - 64]
	vsubps xmm0, xmm0, xmmword ptr [rax]
	vmovaps xmm1, xmm0
	call dot_product_4d
	vmovss xmm1, dword ptr [rbp - 80]
	mov rdi, qword ptr [rbp - 88]
	vucomiss xmm1, xmm0
	jbe .La08b9
.La0e17:
	mov eax, dword ptr [rip + int_2f5af4]
	xor edx, edx
	mov dword ptr [rbp - 64], eax
	xchg dword ptr [rip + is_rewind_requested], edx
	mov r11d, dword ptr [rdi + 2460]
	test r11d, r11d
	jne .La0e44
	vmovaps xmm0, xmmword ptr [rbp - 416]
	vmovups xmmword ptr [rdi + 2480], xmm0
.La0e44:
	mov ebx, dword ptr [rdi + 2456]
	mov esi, dword ptr [rip + is_menu_open]
	mov eax, dword ptr [rdi + 2464]
	mov r8, qword ptr [rdi]
	mov r9, r14
	mov r12, r14
	test eax, eax
	sete cl
	sub r9, r8
	cmp r9, 300001
	lea r9, [rdi + 8]
	setb r10b
	or r10b, cl
	lea rcx, [rdi + 32]
	cmove r8, r14
	cmp dword ptr [rdi + 26680], 0
	cmove rcx, r9
	sub r12, r8
	test r8, r8
	mov rcx, qword ptr [rcx]
	cmove r12, r8
	mov qword ptr [rdi + 26688], rcx
	mov ecx, dword ptr [rip + time_effect_duration_choice]
	mov qword ptr [rdi], r14
	cmp r12, 300000
	ja .La08b9
	mov r9d, dword ptr [rbp - 64]
	movsxd rdi, ebx
	cmp r9d, 3
	sete r8b
	or esi, edx
	sete dl
	and r13b, dl
	and r13b, r10b
	cmp r9d, 1
	sete dl
	push 100
	pop rsi
	mov r9d, ebx
	mov qword ptr [rbp - 144], rsi
	mov qword ptr [rbp - 288], rdi
	cmp r13b, 1
	jne .La0f6f
	xor r8b, dl
	je .La0f6f
	mov rdx, qword ptr [rbp - 88]
	mov r13d, r9d
	mov dword ptr [rbp - 80], r11d
	mov rdx, qword ptr [rdx + 24]
	test rdx, rdx
	jne .La0f15
	mov rdx, qword ptr [rbp - 88]
	mov qword ptr [rdx + 24], r14
	mov rdx, r14
.La0f15:
	test eax, eax
	je .La10d4
	cmp dword ptr [rbp - 64], 3
	je .La1133
	lea eax, [rcx + 1]
	cmp ecx, 4
	push 2
	pop rcx
	cmovae eax, ecx
	mov r14, qword ptr [rbp - 88]
	imul r12, rax
	mov rax, qword ptr [rbp - 288]
	mov rdi, r14
	mov rbx, qword ptr [r14 + 8*rax + 40]
	shr r12
	call get_rewind_history_length
	mov rcx, qword ptr [r14 + 32]
	sub rax, rbx
	add rax, rcx
	cmp r12, rax
	cmovb rax, r12
	sub rcx, rax
	mov qword ptr [r14 + 32], rcx
	jmp .La112a
.La0f6f:
	mov rbx, qword ptr [rbp - 88]
	and qword ptr [rbx + 24], 0
	test eax, eax
	je .La13b8
	movsxd rcx, dword ptr [rbx + 2468]
	mov esi, 302
	vmovss xmm0, dword ptr [rip + int_240138]
	sub r9d, ecx
	add r9d, esi
	mov eax, r9d
	cdq
	idiv esi
	lea rsi, [rbx + 2496]
	sub r11d, edx
	mov qword ptr [rbp - 320], rsi
	mov dword ptr [rbx + 2460], r11d
	mov dword ptr [rbx + 2456], ecx
	mov rax, qword ptr [rbx + 32]
	mov qword ptr [rbx + 8], rax
	mov eax, 50000
	add rax, qword ptr [rbx + 8*rcx + 40]
	mov qword ptr [rbx + 16], rax
	and dword ptr [rbx + 2464], 0
	imul rax, rcx, 80
	vmovss xmm2, dword ptr [rbx + 2476]
	movsxd rsi, dword ptr [rbx + 2472]
	lea rax, [rbx + rax + 2496]
	mov r8, rsi
	imul rsi, rsi, 80
	vucomiss xmm0, xmm2
	lea rsi, [rbx + rsi + 2496]
	mov r14, rsi
	cmova r14, rax
	vmovaps xmm0, xmmword ptr [r14]
	vmovaps xmm1, xmmword ptr [r14 + 16]
	mov r12b, byte ptr [r14 + 52]
	vmovaps xmmword ptr [rbp - 64], xmm0
	vmovaps xmmword ptr [rbp - 80], xmm1
	cmp r12b, 2
	jne .La1403
	push -1
	pop r12
	push 1
	pop r13
	mov rsi, qword ptr [rbp - 88]
	cmp r14, rax
	lea r9, [rbp - 5808]
	cmove r8d, ecx
	mov qword ptr [rbp - 128], r8
	mov qword ptr [r9], rsi
	mov dword ptr [r9 + 8], r8d
	and dword ptr [r9 + 12], 0
	cmp r11d, 101
	push 101
	pop rbx
	mov rax, qword ptr [rbp - 144]
	cmovl ebx, r11d
	cmp edx, 100
	cmovl eax, edx
	mov qword ptr [rbp - 144], rax
.La107c:
	cmp r13d, ebx
	jl .La108e
	cmp r13d, dword ptr [rbp - 144]
	jg .La3730
.La108e:
	cmp r13d, ebx
	jge .La10ab
	lea rdi, [rbp - 5808]
	mov esi, r12d
	call get_history_frame_byte
	cmp eax, 2
	jne .La40a2
.La10ab:
	cmp r13d, dword ptr [rbp - 144]
	jg .La10cc
	lea rdi, [rbp - 5808]
	mov esi, r13d
	call get_history_frame_byte
	cmp eax, 2
	jne .La409f
.La10cc:
	inc r13d
	dec r12d
	jmp .La107c
.La10d4:
	mov rbx, qword ptr [rbp - 88]
	mov r11d, dword ptr [rbp - 80]
	sub r14, rdx
	mov r9d, r13d
	cmp r14, 220000
	jb .La13b8
	mov rdi, rbx
	call get_rewind_history_length
	mov r11d, dword ptr [rbp - 80]
	mov r9d, r13d
	cmp eax, 220000
	jb .La13b8
	mov rax, qword ptr [rbp - 288]
	mov dword ptr [rbx + 2464], 1
	mov rax, qword ptr [rbx + 8*rax + 40]
	mov qword ptr [rbx + 32], rax
	mov dword ptr [rbx + 2468], r9d
.La112a:
	mov rdi, qword ptr [rbp - 88]
	call find_rewind_playback_frame
.La1133:
	mov rax, qword ptr [rbp - 88]
	cmp dword ptr [rax + 26680], 0
	jne .La11d4
	vmovss xmm0, dword ptr [GAME_AFAB484]
	vucomiss xmm0, dword ptr [rip + int_240764]
	vmovss dword ptr [rbp - 80], xmm0
	jbe .La1197
	vmovss xmm0, dword ptr [rip + int_23fd10]
	vucomiss xmm0, dword ptr [rbp - 80]
	jb .La1197
	vmovss xmm0, dword ptr [rip + int_240764]
	call set_rain_level
	test eax, eax
	je .La1197
	vmovss xmm0, dword ptr [rbp - 80]
	mov rax, qword ptr [rbp - 88]
	vmovss dword ptr [rax + 26672], xmm0
	mov dword ptr [rax + 26676], 1
.La1197:
	push 1
	pop rax
	mov rcx, qword ptr [rbp - 88]
	lea rdi, [rip + aRewindStartUMs]
	mov dword ptr [rcx + 26680], eax
	mov dword ptr [rip + is_rewind_effect_on], eax
	mov dword ptr [rip + rewind_world_duration], 0
	xor eax, eax
	mov esi, dword ptr [rip + rewind_history_seconds]
	mov edx, dword ptr [rip + rewind_entity_flag_byte]
	mov ecx, dword ptr [rcx + 26676]
	call write_log_line
.La11d4:
	xor edi, edi
	cmp dword ptr [rbp - 64], 3
	je .La121a
	mov rcx, qword ptr [rbp - 88]
	mov rax, qword ptr [rcx + 32]
	cmp rax, qword ptr [rcx + 26688]
	je .La121a
	mov eax, dword ptr [rip + time_effect_duration_choice]
	push 2
	pop rcx
	mov edi, ecx
	cmp eax, 3
	ja .La121a
	mov eax, dword ptr [rip + time_effect_duration_choice]
	inc eax
	vcvtsi2ss xmm0, xmm15, eax
	vmulss xmm0, xmm0, dword ptr [rip + int_240138]
	vaddss xmm0, xmm0, xmm0
	vcvttss2si rdi, xmm0
.La121a:
	mov rax, qword ptr [rip + rewind_effect_job_data]
	cmp dword ptr [rip + rewind_int_2cb744], 0
	je .La1249
	test edi, edi
	jne .La1237
	cmp dword ptr [rax + 2949132], 0
	je .La1249
.La1237:
	add edi, 2
	mov dword ptr [rax + 2949132], 1
	call advance_aligned_offset
.La1249:
	mov rsi, qword ptr [rbp - 88]
	vmovss xmm0, dword ptr [rip + int_240138]
	vmovss xmm1, dword ptr [rsi + 2476]
	movsxd r14, dword ptr [rsi + 2468]
	movsxd r15, dword ptr [rsi + 2472]
	imul rax, r14, 80
	imul rdx, r15, 80
	vucomiss xmm0, xmm1
	lea rcx, [rsi + rax + 2496]
	lea rax, [rsi + rdx + 2496]
	vmovaps xmmword ptr [rbp - 80], xmm1
	mov rdx, rax
	cmova rdx, rcx
	and dword ptr [rbp - 904], 0
	and qword ptr [rbp - 912], 0
	mov qword ptr [rbp - 296], rdx
	mov sil, byte ptr [rcx + 52]
	mov dl, byte ptr [rax + 52]
	cmp sil, dl
	je .La12dd
	mov rdi, qword ptr [rbp - 296]
	vmovaps xmm0, xmmword ptr [rdi]
	vmovaps xmm1, xmmword ptr [rdi + 16]
	vmovaps xmmword ptr [rbp - 656], xmm0
	vmovaps xmmword ptr [rbp - 64], xmm1
	cmp sil, 1
	je .La1314
	cmp dl, 1
	je .La1314
.La12dd:
	vmovaps xmm3, xmmword ptr [rcx]
	vmovaps xmm4, xmmword ptr [rax]
	vmovaps xmm2, xmmword ptr [rbp - 80]
	vmovaps xmm0, xmmword ptr [rcx + 16]
	vmovaps xmm1, xmmword ptr [rax + 16]
	vsubps xmm4, xmm4, xmm3
	vbroadcastss xmm5, xmm2
	vfmadd213ps xmm4, xmm5, xmm3
	vmovaps xmmword ptr [rbp - 656], xmm4
	call slerp_quaternions
	vmovaps xmmword ptr [rbp - 64], xmm0
.La1314:
	cmp qword ptr [rip + rewind_history_data], 0
	je .La143e
	mov r13, qword ptr [rbp - 88]
	mov rdi, qword ptr [rbp - 368]
	lea r15, [rbp - 5808]
	mov rsi, r15
	mov rbx, qword ptr [r13 + 26688]
	mov r14, qword ptr [r13 + 32]
	call get_entity_coords_3d
	mov rdi, r14
	call unwind_history_to_time
	push 1
	pop r12
	mov rdi, r14
	mov esi, r12d
	call track_sound_slots_for_rewind
	mov rdi, r14
	mov esi, r12d
	call record_or_replay_world_objects
	xor edx, edx
	cmp rbx, r14
	mov rdi, r14
	mov esi, r12d
	seta dl
	call update_vehicle_damage_rewind
	mov rdi, r14
	xor esi, esi
	mov rdx, r15
	call replay_vehicle_records
	mov rax, qword ptr [rip + rewind_history_data]
	mov eax, dword ptr [rax + 1456300]
	mov dword ptr [rip + rewind_int_2f5db4], eax
	vmovss xmm0, dword ptr [r13 + 2476]
	mov r14d, dword ptr [r13 + 2468]
	mov r15d, dword ptr [r13 + 2472]
	jmp .La1443
.La13b8:
	add r12, qword ptr [rbx + 8]
	mov esi, r11d
	mov qword ptr [rbx + 8], r12
	test r11d, r11d
	je .La17d2
	cmp r12, qword ptr [rbx + 16]
	jb .La552c
	inc r9d
	mov ecx, 302
	mov eax, r9d
	cdq
	idiv ecx
	mov r13, qword ptr [rbp - 88]
	mov dword ptr [rbp - 64], edx
	mov dword ptr [r13 + 2456], edx
	cmp esi, 301
	jle .La17e3
	jmp .La17ec
.La1403:
	mov cl, byte ptr [rax + 52]
	cmp cl, byte ptr [rsi + 52]
	jne .La40df
	vmovaps xmm4, xmmword ptr [rax]
	vmovaps xmm5, xmmword ptr [rsi]
	vmovaps xmm0, xmmword ptr [rax + 16]
	vmovaps xmm1, xmmword ptr [rsi + 16]
	vbroadcastss xmm3, xmm2
	vsubps xmm5, xmm5, xmm4
	vfmadd213ps xmm5, xmm3, xmm4
	vmovaps xmmword ptr [rbp - 64], xmm5
	call slerp_quaternions
	jmp .La40da
.La143e:
	vmovaps xmm0, xmmword ptr [rbp - 80]
.La1443:
	mov edi, r14d
	mov esi, r15d
	xor edx, edx
	call update_rewind_frame
	cmp eax, dword ptr [rip + rewind_world_duration]
	jbe .La145e
	mov dword ptr [rip + rewind_world_duration], eax
.La145e:
	vmovaps xmm0, xmmword ptr [rbp - 656]
	vmovaps xmm1, xmmword ptr [rbp - 64]
	mov r14, qword ptr [rbp - 296]
	mov rbx, qword ptr [rbp - 88]
	lea rsi, [rbp - 416]
	lea rcx, [rbp - 912]
	lea rdx, [r14 + 44]
	mov rdi, rbx
	call apply_rewind_history_entry
	cmp byte ptr [r14 + 52], 0
	je .La1690
.La149b:
	vmovdqa xmm0, xmmword ptr [rbp - 656]
	vmovdqa xmmword ptr [rbx + 26656], xmm0
	mov rax, qword ptr [rbx + 32]
	mov rcx, qword ptr [rip + rewind_tracking_block]
	mov qword ptr [rbp - 80], rax
	mov qword ptr [rbp - 64], rcx
	test rcx, rcx
	je .La2922
	cmp qword ptr [rip + camera_frame_data], 0
	je .La2922
	mov rax, qword ptr [rbp - 88]
	mov rdi, qword ptr [rbp - 64]
	mov rsi, qword ptr [rbp - 80]
	mov r14, qword ptr [rax + 26688]
	call find_history_frame_at_time
	mov dword ptr [rbp - 128], eax
	test eax, eax
	js .La2922
	mov rsi, qword ptr [rbp - 368]
	mov rdx, qword ptr [rbp - 360]
	lea rdi, [rbp - 896]
	call capture_protected_entities
	mov rax, qword ptr [rbp - 80]
	mov rbx, qword ptr [rbp - 64]
	mov qword ptr [rbx + 2424], rax
	call clear_world_effects_for_rewind
	cmp dword ptr [rbx + 2440], 0
	jne .La1585
	mov rdi, qword ptr [rbp - 368]
	add rdi, 64
	call get_entity_position
	mov rbx, qword ptr [rbp - 64]
	lea rdx, [rbp - 896]
	mov rsi, r14
	mov rdi, rbx
	call record_ped_states
	mov rdi, rbx
	xor esi, esi
	mov dword ptr [rbx + 2440], 1
	call write_rewind_marker_values
	vpxor xmm0, xmm0, xmm0
	vmovdqu ymmword ptr [rbx + 2102340], ymm0
	vmovdqu ymmword ptr [rbx + 2102312], ymm0
	vmovdqu ymmword ptr [rbx + 2102280], ymm0
.La1585:
	mov rcx, qword ptr [rbp - 64]
	mov rbx, qword ptr [rbp - 80]
	mov r15, -1280
	xor r14d, r14d
	mov r12d, 2448
	lea rax, [rcx + 2004016]
	lea rdx, [rcx + 2448]
	mov dword ptr [rcx + 2102268], 2
	mov qword ptr [rbp - 264], rax
	mov qword ptr [rbp - 168], rdx
.La15c3:
	test r15, r15
	je .La1914
	lea r13, [rcx + r15 + 2005296]
	cmp byte ptr [r13 + 68], 3
	jb .La15ed
	mov rdi, r13
	mov esi, r14d
	vzeroupper
	call clear_tracked_ped_record
	mov rcx, qword ptr [rbp - 64]
.La15ed:
	mov byte ptr [rcx + r15 + 2005364], 0
	cmp dword ptr [rcx + r15 + 2005320], 0
	je .La1680
	mov rdi, rcx
	mov ecx, dword ptr [rbp - 128]
	lea rax, [rbp - 436]
	mov rsi, rbx
	mov edx, r14d
	lea r8, [rbp - 224]
	lea r9, [rbp - 220]
	mov qword ptr [rsp], rax
	vzeroupper
	call find_history_blend_frames
	mov rcx, qword ptr [rbp - 64]
	test eax, eax
	je .La165f
	movsxd rax, dword ptr [rbp - 224]
	lea rdi, [rcx + r15 + 2005312]
	imul rsi, rax, 928
	add rsi, rcx
	add rsi, r12
	call is_same_record_key
	mov rcx, qword ptr [rbp - 64]
	test eax, eax
	jne .La1680
.La165f:
	mov byte ptr [rcx + r15 + 2005339], 0
	mov rdi, r13
	mov esi, r14d
	lea rdx, [rbp - 896]
	xor ecx, ecx
	call restore_tracked_ped
	mov rcx, qword ptr [rbp - 64]
.La1680:
	add r15, 80
	inc r14d
	add r12, 32
	jmp .La15c3
.La1690:
	mov rax, qword ptr [rbp - 296]
	lea rdi, [rbp - 400]
	mov r14d, dword ptr [rax + 56]
	call get_vehicle_ped_is_in
	test r14d, r14d
	je .La149b
	cmp eax, r14d
	je .La149b
	mov ecx, dword ptr [rip + menu_frame_counter]
	sub ecx, dword ptr [rip + rewind_int_2f5fec]
	cmp ecx, 12
	jb .La149b
	cmp r14d, 1435859023
	je .La16e0
	cmp r14d, 2725352035
	jne .La16fe
.La16e0:
	cmp eax, 2725352035
	je .La149b
	test eax, eax
	je .La149b
	cmp eax, 1435859023
	je .La149b
.La16fe:
	mov edi, eax
	call is_long_gun_weapon
	test eax, eax
	jne .La149b
	mov ecx, 1435859023
	cmp r14d, 2725352035
	je .La1742
	mov rbx, qword ptr [rbp - 88]
	cmp r14d, 1435859023
	je .La1742
	lea rdi, [rbp - 400]
	mov esi, r14d
	call is_entity_query_true
	mov ecx, r14d
	test eax, eax
	je .La149b
.La1742:
	vmovaps ymm0, ymmword ptr [rip + rewind_block_244d00]
	mov eax, ecx
	lea rsi, [rbp - 5808]
	vmovaps xmm1, xmmword ptr [rbp - 400]
	mov qword ptr [rsi + 16], rax
	vmovups ymmword ptr [rsi + 24], ymm0
	vmovups ymm0, ymmword ptr [rbp - 400]
	and qword ptr [rsi + 56], 0
	vmovaps xmmword ptr [rsi], xmm1
.if GAME_VERSION == 1002
	.byte 0xc4,0xe3,0x7d,0x0c,0x05,0xe1,0x32,0x1a,0x00,0xf0
.else
	.byte 0xc4,0xe3,0x7d,0x0c,0x05,0x0a,0x36,0x1a,0x00,0xf0
.endif
	vmovups ymmword ptr [rbp - 896], ymm0
	push 8
	pop rdx
	mov edi, NATIVE_SET_CURRENT_PED_WEAPON
	vzeroupper
	call call_native_no_result_buffer
	cmp r14d, 1435859023
	je .La17a9
	cmp r14d, 2725352035
	jne .La17bd
.La17a9:
	lea rsi, [rbp - 896]
	push 4
	pop rdx
	mov edi, NATIVE_HIDE_PED_EQUIPPED_WEAPONS
	call call_native_no_result_buffer
.La17bd:
	mov eax, dword ptr [rip + menu_frame_counter]
	mov rbx, qword ptr [rbp - 88]
	mov dword ptr [rip + rewind_int_2f5fec], eax
	jmp .La149b
.La17d2:
	and dword ptr [rbx + 2456], 0
	mov r13, rbx
	mov dword ptr [rbp - 64], 0
.La17e3:
	inc esi
	mov dword ptr [r13 + 2460], esi
.La17ec:
	movsxd rsi, dword ptr [rbp - 64]
	mov r8d, 50000
	xor edx, edx
	mov qword ptr [r13 + 8*rsi + 40], r12
	imul r12, rsi, 80
	mov rcx, qword ptr [r13 + 8]
	mov rdi, qword ptr [r13 + 16]
	sub rcx, rdi
	mov rax, rcx
	add rcx, rdi
	div r8
	sub rcx, rdx
	add rcx, r8
	mov qword ptr [r13 + 16], rcx
	mov bl, byte ptr [rbp - 344]
	xor eax, eax
	cmp bl, 1
	sete al
	mov r14, qword ptr [rbp + 8*rax - 368]
	add r14, 64
	mov rdi, r14
	call get_entity_position
	mov rdi, r14
	vmovaps xmmword ptr [r13 + r12 + 2496], xmm0
	call get_entity_rotation_quaternion
	vmovaps xmm1, xmm0
	vmovaps xmmword ptr [r13 + r12 + 2512], xmm0
	call dot_product_4d
	vucomiss xmm0, dword ptr [rip + int_2400c0]
	jbe .La08b5
	vmovss xmm1, dword ptr [rip + int_24092c]
	vucomiss xmm1, xmm0
	jbe .La08b5
	mov rax, qword ptr [rbp - 88]
	cmp bl, 1
	lea rdi, [rbp - 400]
	lea r14, [rax + r12 + 2496]
	lea rax, [rbp - 384]
	cmove rdi, rax
	lea rsi, [r14 + 32]
	xor edx, edx
	call read_entity_position_velocity
	test eax, eax
	je .La08b5
	lea rax, [rbp - 352]
	mov ecx, dword ptr [rax + 8]
	mov dword ptr [r14 + 52], ecx
	mov rax, qword ptr [rax]
	mov qword ptr [r14 + 44], rax
	cmp bl, 1
	jne .La533c
	and dword ptr [r14 + 56], 0
	lea rbx, [rbp - 400]
	mov rdi, rbx
	call clear_ped_tasks
	mov rdi, rbx
	mov dword ptr [r14 + 60], eax
	call get_entity_recording_id
	mov dword ptr [r14 + 64], eax
	lea rsi, [rbp - 896]
	mov rdi, qword ptr [rbp - 360]
	call copy_ped_task_list
	jmp .La5369
.La1914:
	vbroadcastss xmm0, dword ptr [rip + int_240984]
	lea rax, [rcx + 282704]
	mov r15, qword ptr [rbp - 264]
	xor ebx, ebx
	mov qword ptr [rbp - 176], rax
	lea rax, [rcx + 2005376]
	mov qword ptr [rbp - 240], rax
	lea rax, [rcx + 2012160]
	mov qword ptr [rbp - 216], rax
	lea rax, [rcx + 2008768]
	mov qword ptr [rbp - 432], rax
	lea rax, [rcx + 2009104]
	mov qword ptr [rbp - 680], rax
	vmovaps xmmword ptr [rbp - 928], xmm0
.La1974:
	mov rsi, qword ptr [rbp - 80]
	mov rdi, qword ptr [rbp - 64]
	cmp rbx, 16
	je .La2312
	imul rax, rbx, 80
	mov ecx, dword ptr [rbp - 128]
	mov edx, ebx
	lea r8, [rbp - 224]
	lea r9, [rbp - 220]
	add rax, r15
	mov qword ptr [rbp - 160], rax
	lea rax, [rbp - 436]
	mov qword ptr [rsp], rax
	vzeroupper
	call find_history_blend_frames
	movsxd r14, dword ptr [rbp - 224]
	mov r13, rbx
	mov qword ptr [rbp - 112], rbx
	mov r12d, 0
	shl r13, 5
	add r13, qword ptr [rbp - 168]
	imul rdi, r14, 928
	add rdi, r13
	test eax, eax
	cmovne r12, rdi
	je .La1b5b
	lea rsi, [rbp - 896]
	lea rdx, [rbp - 624]
	mov qword ptr [rbp - 208], rdi
	call resolve_tracked_entity
	mov qword ptr [rbp - 192], rax
	test rax, rax
	je .La1b5b
	imul rdx, qword ptr [rbp - 112], 356
	imul rax, r14, 5696
	add rax, qword ptr [rbp - 176]
	vmovss xmm0, dword ptr [rbp - 436]
	and dword ptr [rbp - 536], 0
	and qword ptr [rbp - 544], 0
	mov rdi, qword ptr [rbp - 240]
	movsxd rbx, dword ptr [rbp - 220]
	lea rsi, [rdx + rax + 6]
	mov qword ptr [rbp - 288], rdx
	vmovss dword ptr [rbp - 320], xmm0
	movzx edx, word ptr [rsi - 2]
	call decode_input_hid_report
	test eax, eax
	je .La1b5b
	mov rdi, qword ptr [rbp - 216]
	mov rsi, qword ptr [rbp - 240]
	mov ecx, 3392
	rep movsb byte ptr es:[rdi], byte ptr [rsi]
	cmp r14d, ebx
	je .La1c01
	mov rax, qword ptr [rbp - 176]
	mov rcx, qword ptr [rbp - 288]
	imul rsi, rbx, 5696
	mov rdi, qword ptr [rbp - 432]
	add rax, rcx
	add rsi, rax
	movzx edx, word ptr [rsi + 4]
	add rsi, 6
	call decode_input_hid_report
	test eax, eax
	je .La1c01
	vmovss xmm0, dword ptr [rip + int_23fd10]
	vmovss xmm2, dword ptr [rbp - 320]
	vxorps xmm1, xmm1, xmm1
	mov r15, qword ptr [rbp - 64]
	mov rdi, qword ptr [rbp - 240]
	mov esi, 1000000
	mov qword ptr [r15 + 2005376], rsi
	mov qword ptr [r15 + 2008768], 1100000
	vminss xmm0, xmm0, xmm2
	vmulss xmm0, xmm0, dword ptr [rip + int_240850]
	vcmpltss xmm1, xmm2, xmm1
	vandnps xmm0, xmm1, xmm0
	vcvttss2si rax, xmm0
	vsubss xmm0, xmm0, dword ptr [rip + int_240254]
	mov rcx, rax
	sar rcx, 63
	vcvttss2si rdx, xmm0
	and rdx, rcx
	or rdx, rax
	add rdx, rsi
	push 2
	pop rsi
	mov rcx, qword ptr [rbp - 216]
	call interpolate_pose_snapshots
	mov rax, qword ptr [r15 + 8*rbx]
	sub rax, qword ptr [r15 + 8*r14]
	js .La1b7e
	vcvtsi2ss xmm0, xmm15, rax
	jmp .La1b93
.La1b5b:
	mov rbx, qword ptr [rbp - 112]
	mov rdi, qword ptr [rbp - 160]
	lea rdx, [rbp - 896]
	xor ecx, ecx
	mov esi, ebx
	call restore_tracked_ped
.La1b76:
	inc rbx
	jmp .La1974
.La1b7e:
	mov rcx, rax
	and eax, 1
	shr rcx
	or rax, rcx
	vcvtsi2ss xmm0, xmm15, rax
	vaddss xmm0, xmm0, xmm0
.La1b93:
	vmovss xmm1, dword ptr [rip + int_2404f4]
	mov rax, qword ptr [rbp - 64]
	mov r15, qword ptr [rbp - 264]
	vmovaps xmm2, xmmword ptr [rax + 2005392]
	vdivss xmm0, xmm1, xmm0
	vmovaps xmm1, xmmword ptr [rax + 2008784]
	xor eax, eax
.La1bbc:
	cmp rax, 3
	je .La1c01
	lea rcx, [4*rax]
	vmovaps xmmword ptr [rbp - 976], xmm1
	and ecx, 12
	vmovss xmm3, dword ptr [rbp + rcx - 976]
	vmovaps xmmword ptr [rbp - 992], xmm2
	vsubss xmm3, xmm3, dword ptr [rbp + rcx - 992]
	vmulss xmm3, xmm0, xmm3
	vmovss dword ptr [rbp + 4*rax - 544], xmm3
	inc rax
	jmp .La1bbc
.La1c01:
	mov rbx, qword ptr [rbp - 192]
	mov rdi, rbx
	call get_entity_population_type
	mov rdx, qword ptr [rbp - 160]
	mov rdi, rbx
	mov byte ptr [rbp - 464], al
	lea rcx, [rdx + 16]
	mov r14d, dword ptr [rdx + 24]
	mov qword ptr [rbp - 328], rcx
	mov rcx, qword ptr [rbp - 208]
	mov esi, dword ptr [rcx + 16]
	call remove_wounds_after_time
	mov dword ptr [rbp - 320], r14d
	test r14d, r14d
	je .La1caf
.La1c4a:
	cmp byte ptr [rbp - 464], 3
	jb .La1dde
.La1c57:
	mov rbx, qword ptr [rbp - 112]
	mov rdi, qword ptr [rbp - 64]
	mov rdx, qword ptr [rbp - 192]
	lea rcx, [rbp - 624]
	mov esi, ebx
	call recreate_removed_ped_state
	mov r14d, eax
	or eax, dword ptr [rbp - 320]
	je .La1b76
	cmp dword ptr [rbp - 320], 0
	setne al
	and al, r14b
	cmp al, 1
	jne .La1de1
	mov rdi, qword ptr [rbp - 192]
	push 1
	pop rsi
	call set_entity_physics_active
	mov r14b, 1
	jmp .La1dee
.La1caf:
	mov rax, qword ptr [rbp - 64]
	mov rbx, qword ptr [rbp - 192]
	vmovaps xmm0, xmmword ptr [rax + 2012176]
	mov rdi, rbx
	add rdi, 64
	mov qword ptr [rbp - 424], rdi
	vmovaps xmmword ptr [rbp - 640], xmm0
	call get_entity_position
	mov rdi, rbx
	vmovaps xmmword ptr [rbp - 672], xmm0
	call get_ped_motion_object
	mov rcx, qword ptr [rbp - 208]
	mov rbx, qword ptr [rbp - 112]
	mov cl, byte ptr [rcx + 26]
	shr cl, 3
	test rax, rax
	setne dl
	and dl, cl
	cmp dl, 1
	jne .La1d15
	cmp byte ptr [rax + 48], 4
	je .La1b76
.La1d15:
	vmovaps xmm0, xmmword ptr [rbp - 640]
	vsubps xmm0, xmm0, xmmword ptr [rbp - 672]
	vmovaps xmm1, xmm0
	call dot_product_4d
	vmovss xmm1, dword ptr [rip + int_23fc24]
	vucomiss xmm1, xmm0
	jbe .La1b76
	cmp byte ptr [rbp - 464], 3
	jb .La1f35
	mov rdi, qword ptr [rbp - 208]
	call is_tracked_entity_persistent
	mov r15, qword ptr [rbp - 264]
	test eax, eax
	je .La1c57
	mov rbx, qword ptr [rbp - 64]
	mov rdi, qword ptr [rbp - 424]
	vmovaps xmm0, xmmword ptr [rbx + 2012176]
	vmovaps xmmword ptr [rbp - 640], xmm0
	call get_entity_position
	mov r14d, dword ptr [rbx + 2432]
	xor r15d, r15d
	vmovaps xmmword ptr [rbp - 672], xmm0
.La1d9a:
	movsxd rbx, r14d
	mov rsi, r12
	imul rdi, rbx, 928
	add rdi, r13
	call is_same_record_key
	test eax, eax
	jne .La2068
	cmp r15d, 300
	ja .La2068
	add r14d, 301
	mov ecx, 302
	inc r15d
	mov eax, r14d
	cdq
	idiv ecx
	mov r14d, edx
	jmp .La1d9a
.La1dde:
	xor r14d, r14d
.La1de1:
	cmp dword ptr [rbp - 320], 0
	je .La1f38
.La1dee:
	mov rbx, qword ptr [rbp - 160]
	mov rsi, qword ptr [rbp - 192]
	mov rdi, rbx
	call suspend_ped_for_playback
.La1e04:
	mov rdi, qword ptr [rbp - 208]
	mov rax, qword ptr [rbp - 328]
	vmovups ymm0, ymmword ptr [rdi]
	vmovups ymmword ptr [rax], ymm0
	vmovsd xmm0, qword ptr [rbp - 544]
	vmovsd qword ptr [rbx + 52], xmm0
	vmovss xmm0, dword ptr [rbp - 536]
	vmovss dword ptr [rbx + 60], xmm0
	or byte ptr [rbx + 67], r14b
	vzeroupper
	call is_tracked_entity_persistent
	test eax, eax
	je .La1eb3
.La1e44:
	mov rax, qword ptr [rbp - 64]
	mov r14, qword ptr [rbp - 192]
	lea rsi, [rbp - 256]
	lea rdx, [rbp - 5808]
	xor ecx, ecx
	vmovaps xmm0, xmmword ptr [rax + 2012176]
	vmovaps xmm1, xmmword ptr [rax + 2012192]
	mov rdi, r14
	vmovlps qword ptr [rbp - 256], xmm0
	vextractps dword ptr [rbp - 248], xmm0, 2
	vmovaps xmmword ptr [rbp - 5808], xmm1
	call set_entity_pose_with_flag
	mov rbx, qword ptr [rbp - 112]
	mov rdx, qword ptr [rbp - 216]
	mov rsi, r14
	lea edi, [rbx + 1]
	call submit_camera_frame
	mov r15, qword ptr [rbp - 264]
	jmp .La1b76
.La1eb3:
	mov rax, qword ptr [rbp - 208]
	movzx edx, word ptr [rax + 24]
	test edx, edx
	je .La1ed5
	mov rdi, qword ptr [rbp - 192]
	lea rsi, [rbp - 624]
	call reset_ped_tasks
.La1ed5:
	mov rax, qword ptr [rbp - 208]
	mov rdi, qword ptr [rbp - 160]
	mov r14d, dword ptr [rax + 20]
	call get_vehicle_ped_is_in
	cmp r14d, 2725352035
	je .La1f07
	cmp r14d, 1435859023
	je .La1f07
	test r14d, r14d
	jne .La21ca
.La1f07:
	cmp eax, r14d
	je .La1e44
	cmp eax, 2725352035
	je .La1e44
	test eax, eax
	je .La1e44
	mov bl, 1
	cmp eax, 1435859023
	je .La1e44
	jmp .La21d5
.La1f35:
	xor r14d, r14d
.La1f38:
	mov rax, qword ptr [rbp - 208]
	mov rcx, qword ptr [rbp - 328]
	mov rdi, qword ptr [rbp - 192]
	vmovups ymm0, ymmword ptr [rax]
	mov rax, qword ptr [rbp - 160]
	vmovups ymmword ptr [rbp - 528], ymm0
	vmovaps xmm0, xmmword ptr [rbp - 624]
	vmovups xmmword ptr [rax], xmm0
	vmovups ymm0, ymmword ptr [rbp - 528]
	vmovups ymmword ptr [rcx], ymm0
	mov rcx, qword ptr [rbp - 64]
	vxorps xmm0, xmm0, xmm0
	and dword ptr [rax + 48], 0
	vmovups xmmword ptr [rax + 52], xmm0
	vmovups xmmword ptr [rax + 64], xmm0
	vmovaps xmm0, xmmword ptr [rcx + 2012176]
	vmovlps qword ptr [rbp - 5808], xmm0
	vextractps dword ptr [rbp - 5800], xmm0, 2
	vzeroupper
	call get_model_fragment_data
	test rax, rax
	je .La1fca
	mov rdi, qword ptr [rbp - 160]
	lea rsi, [rbp - 5808]
	call set_entity_coords_direct
	jmp .La1ffd
.La1fca:
	mov rdi, qword ptr [rbp - 192]
	call get_ped_motion_object
	test rax, rax
	jne .La1ffd
	mov rdi, qword ptr [rbp - 192]
	call is_ped_in_ragdoll_state
	test eax, eax
	jne .La1ffd
	mov rdi, qword ptr [rbp - 160]
	xor esi, esi
	call is_ped_in_queried_state
	test eax, eax
	je .La2021
.La1ffd:
	mov rbx, qword ptr [rbp - 160]
	mov edi, NATIVE_CLEAR_PED_TASKS_IMMEDIATELY
	mov rsi, rbx
	push 4
	pop rdx
	xor ecx, ecx
	push 1
	pop r8
	xor r9d, r9d
	call call_native_int
	mov byte ptr [rbx + 66], 1
.La2021:
	mov rdi, qword ptr [rbp - 192]
	call get_ped_motion_object
	test rax, rax
	jne .La2047
	mov rdi, qword ptr [rbp - 192]
	call get_model_fragment_data
	test rax, rax
	je .La22a7
.La2047:
	mov rax, qword ptr [rbp - 160]
	and dword ptr [rax + 24], 0
	inc dword ptr [rip + rewind_int_2f5ff0]
	mov r15, qword ptr [rbp - 264]
	mov rbx, qword ptr [rbp - 112]
	jmp .La1b76
.La2068:
	vmovaps xmm0, xmmword ptr [rbp - 640]
	vsubps xmm0, xmm0, xmmword ptr [rbp - 672]
	vmovaps xmm1, xmm0
	call dot_product_4d
	vmovss xmm1, dword ptr [rip + int_23fc38]
	mov r15, qword ptr [rbp - 264]
	vucomiss xmm1, xmm0
	jbe .La1c4a
	mov rax, qword ptr [rbp - 64]
	mov rdi, qword ptr [rbp - 424]
	vmovaps xmm0, xmmword ptr [rax + 2012192]
	vmovaps xmmword ptr [rbp - 640], xmm0
	call get_entity_rotation_quaternion
	vmovaps xmm1, xmm0
	vmovaps xmm0, xmmword ptr [rbp - 640]
	call dot_product_4d
	vandps xmm0, xmm0, xmmword ptr [rbp - 928]
	vmovss xmm1, dword ptr [rip + rewind_int_2403fc]
	vucomiss xmm1, xmm0
	ja .La1c4a
	imul rax, rbx, 5696
	add rax, qword ptr [rbp - 176]
	mov rcx, qword ptr [rbp - 288]
	mov rdi, qword ptr [rbp - 432]
	lea rsi, [rcx + rax + 6]
	movzx edx, word ptr [rsi - 2]
	call decode_input_hid_report
	test eax, eax
	je .La1c4a
	mov r12, qword ptr [rbp - 680]
	xor r14d, r14d
.La2121:
	mov r15, qword ptr [rbp - 264]
	mov rbx, qword ptr [rbp - 112]
	cmp r14, 30
	je .La1b76
	mov rax, qword ptr [rbp - 64]
	cmp byte ptr [rax + r14 + 2012416], 0
	je .La21be
	mov rax, qword ptr [rbp - 64]
	cmp byte ptr [rax + r14 + 2009024], 0
	je .La21be
	vmovaps xmm0, xmmword ptr [r12 + 4592]
	vmovaps xmm1, xmmword ptr [r12]
	vsubps xmm0, xmm0, xmmword ptr [r12 + 1200]
	vmovaps xmmword ptr [rbp - 288], xmm0
	vmovaps xmm0, xmmword ptr [r12 + 3392]
	call dot_product_4d
	vandps xmm0, xmm0, xmmword ptr [rbp - 928]
	vmovss xmm1, dword ptr [rip + rewind_int_2403fc]
	vucomiss xmm1, xmm0
	ja .La1c4a
	vmovaps xmm0, xmmword ptr [rbp - 288]
	vmovaps xmm1, xmm0
	call dot_product_4d
	vucomiss xmm0, dword ptr [rip + int_23fc38]
	ja .La1c4a
.La21be:
	inc r14
	add r12, 16
	jmp .La2121
.La21ca:
	cmp eax, r14d
	je .La1e44
	xor ebx, ebx
.La21d5:
	mov rcx, qword ptr [rbp - 160]
	mov r15b, byte ptr [rcx + 69]
	cmp r15b, 7
	ja .La1e44
	mov ecx, dword ptr [GAME_EB99614]
	mov rdx, qword ptr [rbp - 160]
	sub ecx, dword ptr [rdx + 72]
	cmp ecx, 12
	jb .La1e44
	mov edi, eax
	call is_long_gun_weapon
	test eax, eax
	jne .La1e44
	mov eax, dword ptr [GAME_EB99614]
	mov rcx, qword ptr [rbp - 160]
	inc r15b
	mov dword ptr [rcx + 72], eax
	mov eax, 1435859023
	mov byte ptr [rcx + 69], r15b
	test bl, bl
	jne .La224e
	mov rdi, qword ptr [rbp - 160]
	mov esi, r14d
	call is_entity_query_true
	test eax, eax
	je .La22f8
	mov eax, r14d
.La224e:
	mov rdx, qword ptr [rbp - 160]
	vmovaps ymm0, ymmword ptr [rip + rewind_block_244d00]
	mov eax, eax
	mov edi, NATIVE_SET_CURRENT_PED_WEAPON
	lea rsi, [rbp - 5808]
	mov rcx, qword ptr [rdx]
	mov qword ptr [rbp - 5808], rcx
	mov rcx, qword ptr [rdx + 8]
	mov qword ptr [rbp - 5800], rcx
	mov qword ptr [rbp - 5792], rax
	vmovups ymmword ptr [rbp - 5784], ymm0
	and qword ptr [rbp - 5752], 0
	push 8
	pop rdx
	vzeroupper
	call call_native_no_result_buffer
	jmp .La1e44
.La22a7:
	mov rdi, qword ptr [rbp - 192]
	call has_snapshot_flag_17
	test eax, eax
	jne .La22d1
	mov rdi, qword ptr [rbp - 192]
	push 1
	pop rsi
	call set_entity_physics_active
	mov rax, qword ptr [rbp - 160]
	mov byte ptr [rax + 64], 1
.La22d1:
	mov rbx, qword ptr [rbp - 160]
	mov rsi, qword ptr [rbp - 192]
	mov rdi, rbx
	call suspend_ped_for_playback
	inc dword ptr [rip + rewind_int_2f5b58]
	inc dword ptr [rip + rewind_int_2f5ff4]
	jmp .La1e04
.La22f8:
	mov rdi, qword ptr [rbp - 160]
	mov esi, r14d
	call give_ped_weapon_by_hash
	add dword ptr [rip + rewind_int_2f6004], eax
	jmp .La1e44
.La2312:
	lea r14, [rdi + 2960]
	push -12
	pop r15
.La231d:
	mov rbx, qword ptr [rbp - 80]
	mov rcx, qword ptr [rbp - 64]
	test r15, r15
	je .La23f6
	mov rdi, rcx
	mov ecx, dword ptr [rbp - 128]
	lea r12, [r15 + 28]
	lea rax, [rbp - 436]
	mov rsi, rbx
	lea r8, [rbp - 224]
	lea r9, [rbp - 220]
	mov edx, r12d
	mov qword ptr [rsp], rax
	vzeroupper
	call find_history_blend_frames
	test eax, eax
	je .La2381
	movsxd rax, dword ptr [rbp - 224]
	imul rbx, rax, 928
	lea r13, [r14 + rbx]
	mov rdi, r13
	call is_tracked_entity_persistent
	test eax, eax
	je .La238a
.La2381:
	inc r15
	add r14, 32
	jmp .La231d
.La238a:
	mov rdi, r13
	lea rsi, [rbp - 896]
	lea rdx, [rbp - 5808]
	call resolve_tracked_entity
	test rax, rax
	je .La2381
	mov rdi, rax
	mov r13, rax
	call get_entity_population_type
	cmp al, 3
	jb .La23ce
	mov rdi, qword ptr [rbp - 64]
	mov esi, r12d
	mov rdx, r13
	lea rcx, [rbp - 5808]
	call recreate_removed_ped_state
	test eax, eax
	je .La2381
.La23ce:
	mov esi, dword ptr [r14 + rbx + 16]
	mov rdi, r13
	call remove_wounds_after_time
	movzx edx, word ptr [r14 + rbx + 24]
	test edx, edx
	je .La2381
	mov rdi, r13
	lea rsi, [rbp - 5808]
	call reset_ped_tasks
	jmp .La2381
.La23f6:
	lea rax, [rcx + 2021048]
	lea r12, [rcx + 2094792]
	mov qword ptr [rbp - 112], rax
	push -64
	pop r13
.La240c:
	test r13, r13
	je .La25c2
	cmp dword ptr [rcx + 2102268], 0
	je .La25c2
	mov r15d, dword ptr [r12]
	mov dword ptr [rbp - 624], 1
	test r15, r15
	je .La2486
	cmp qword ptr [r12 - 16], rbx
	jbe .La2486
	mov edi, r15d
	and edi, 131071
	vzeroupper
	call get_ped_by_pool_index
	mov rcx, qword ptr [rbp - 64]
	test rax, rax
	je .La2486
	mov r14, rax
	mov eax, dword ptr [rax + 156]
	cmp eax, dword ptr [r12]
	jne .La2486
	mov rdi, r14
	call get_entity_population_type
	mov rcx, qword ptr [rbp - 64]
	cmp al, 3
	jb .La2486
	mov edi, dword ptr [r12]
	call is_entity_still_tracked
	mov rcx, qword ptr [rbp - 64]
	test eax, eax
	je .La2492
.La2486:
	add r12, 40
	inc r13
	jmp .La240c
.La2492:
	mov rdi, r14
	lea rsi, [rbp - 5808]
	lea rdx, [rbp - 624]
	call get_entity_handle_limited
	mov rcx, qword ptr [rbp - 64]
	test eax, eax
	je .La2486
	lea rdi, [r12 - 8]
	lea rsi, [rbp - 896]
	lea rdx, [rbp - 5808]
	call resolve_tracked_entity
	mov rcx, qword ptr [rbp - 64]
	cmp rax, r14
	jne .La2486
	mov rdi, rcx
	lea esi, [r13 + 92]
	mov rdx, r14
	lea rcx, [rbp - 5808]
	call recreate_removed_ped_state
	mov rcx, qword ptr [rbp - 64]
	test eax, eax
	je .La2486
	and r15d, 1023
	mov rdi, r14
	imul r15, r15, 72
	add r15, qword ptr [rbp - 112]
	inc dword ptr [rip + rewind_int_2f6008]
	mov esi, dword ptr [r15 + 4]
	call remove_wounds_after_time
	mov rdi, r14
	lea rsi, [rbp - 5808]
	mov edx, 200
	call reset_ped_tasks
	mov esi, dword ptr [r15 + 8]
	cmp esi, 2725352035
	je .La255c
	test esi, esi
	je .La255c
	cmp esi, 1435859023
	je .La255c
	lea rdi, [rbp - 5808]
	call is_entity_query_true
	test eax, eax
	jne .La255c
	mov esi, dword ptr [r15 + 8]
	lea rdi, [rbp - 5808]
	call give_ped_weapon_by_hash
.La255c:
	mov rdi, r14
	call get_model_fragment_data
	mov rbx, qword ptr [rbp - 80]
	mov rcx, qword ptr [rbp - 64]
	test rax, rax
	jne .La2486
	lea rsi, [r15 + 20]
	add r15, 32
	mov rdi, r14
	mov rdx, r15
	call set_entity_pose
	lea r14, [rbp - 5808]
	lea rsi, [rip + rewind_data_27e748]
	mov rdi, r14
	call set_entity_velocity_vector
	mov rdi, r14
	lea rsi, [rbp - 400]
	call reset_entity_motion
	mov esi, dword ptr [r12]
	mov rdi, r14
	call restore_ped_pose
	mov rcx, qword ptr [rbp - 64]
	jmp .La2486
.La25c2:
	vpbroadcastb xmm0, byte ptr [rip + rewind_byte_244914]
	mov r14, -3072
	lea r15, [rbp - 560]
	vmovdqa xmmword ptr [rbp - 112], xmm0
.La25de:
	test r14, r14
	je .La27d2
	mov r13d, dword ptr [rcx + r14 + 2102208]
	test r13d, r13d
	je .La26a5
	cmp byte ptr [rcx + r14 + 2102240], 0
	jne .La26a5
	cmp qword ptr [rcx + r14 + 2102200], rbx
	jbe .La26a5
	mov edi, r13d
	vzeroupper
	call is_entity_still_tracked
	mov rcx, qword ptr [rbp - 64]
	test eax, eax
	je .La26a5
	and r13d, 131071
	mov rbx, rcx
	mov edi, r13d
	call get_ped_by_pool_index
	mov edi, dword ptr [rbx + r14 + 2102212]
	mov r13, rax
	call get_entity_by_script_index
	vpxor xmm0, xmm0, xmm0
	mov dword ptr [rbp - 560], 2
	vmovdqu ymmword ptr [rbp - 5728], ymm0
	vmovdqu ymmword ptr [rbp - 5744], ymm0
	vmovdqu ymmword ptr [rbp - 5776], ymm0
	vmovdqu ymmword ptr [rbp - 5808], ymm0
	test rax, rax
	je .La2690
	mov rdi, rax
	mov r12, rax
	vzeroupper
	call get_ped_motion_object
	test rax, rax
	je .La26ae
.La2690:
	mov rax, qword ptr [rbp - 64]
	and dword ptr [rax + r14 + 2102208], 0
.La269d:
	mov rbx, qword ptr [rbp - 80]
	mov rcx, qword ptr [rbp - 64]
.La26a5:
	add r14, 48
	jmp .La25de
.La26ae:
	mov rdi, r12
	lea rsi, [rbp - 5808]
	mov rdx, r15
	call get_entity_handle_limited
	test eax, eax
	je .La2690
	mov rdi, r13
	lea rsi, [rbp - 624]
	mov rdx, r15
	call get_entity_handle_limited
	test eax, eax
	je .La2690
	mov rax, qword ptr [rbp - 64]
	lea rsi, [rbp - 256]
	lea r13, [rax + r14 + 2102228]
	mov rdi, r13
	call convert_quaternion_to_angles
	vmovaps xmm0, xmmword ptr [rbp - 624]
	vmovsd xmm2, qword ptr [rbp - 256]
	xor ecx, ecx
	mov edx, 262
	mov edi, NATIVE_ATTACH_ENTITY_TO_ENTITY
	lea rsi, [rbp - 5808]
	vmovaps xmmword ptr [rbp - 5792], xmm0
	movsx rax, word ptr [r13 + 8]
	mov qword ptr [rbp - 5776], rax
	vmovss xmm0, dword ptr [r13 - 4]
	vmovsd xmm1, qword ptr [r13 - 12]
	vmovsd qword ptr [rbp - 5768], xmm1
	vmovss dword ptr [rbp - 5760], xmm0
	vmovss xmm0, dword ptr [rbp - 248]
	and dword ptr [rbp - 5756], 0
	vmovsd qword ptr [rbp - 5752], xmm2
	vmovss dword ptr [rbp - 5744], xmm0
	and dword ptr [rbp - 5740], 0
	movzx eax, byte ptr [r13 + 10]
	test al, 3
	setne cl
	bextr edx, eax, edx
	mov qword ptr [rbp - 5736], rcx
	mov ecx, eax
	shr al, 5
	shr cl, 2
	vmovd xmm0, ecx
	vpinsrb xmm0, xmm0, eax, 1
	vpand xmm0, xmm0, xmmword ptr [rbp - 112]
	vpmovzxbq xmm0, xmm0
	vmovdqa xmmword ptr [rbp - 5728], xmm0
	mov qword ptr [rbp - 5712], rdx
	mov qword ptr [rbp - 5704], 2
	push 14
	pop rdx
	call call_native_no_result_buffer
	mov byte ptr [r13 + 12], 1
	inc dword ptr [rip + rewind_int_2f600c]
	jmp .La269d
.La27d2:
	mov eax, dword ptr [rbp - 128]
	mov rdi, qword ptr [rbp - 368]
	imul r14, rax, 928
	mov eax, dword ptr [rcx + r14 + 3352]
	cmp eax, dword ptr [rdi + 156]
	jne .La28f0
	vzeroupper
	call is_ped_safe_to_use
	test eax, eax
	je .La28f0
	mov rax, qword ptr [rbp - 64]
	cmp byte ptr [rax + 2005360], 0
	je .La2822
	mov rdi, qword ptr [rbp - 368]
	xor esi, esi
	call set_entity_physics_active
.La2822:
	mov rax, qword ptr [rbp - 64]
	mov rdi, qword ptr [rbp - 368]
	lea rbx, [rax + r14]
	lea r14, [rax + r14 + 3344]
	call is_ped_in_ragdoll_state
	test eax, eax
	je .La285f
	push 4
	pop rdx
	push 1
	pop r8
	mov edi, NATIVE_CLEAR_PED_TASKS_IMMEDIATELY
	lea rsi, [rbp - 400]
	xor ecx, ecx
	xor r9d, r9d
	call call_native_int
.La285f:
	vmovaps xmm0, xmmword ptr [rbp - 400]
	mov rax, qword ptr [rbp - 64]
	vmovups xmmword ptr [rax + 2005296], xmm0
	vmovdqu ymm0, ymmword ptr [r14]
	vmovdqu ymmword ptr [rax + 2005312], ymm0
	vpxor xmm0, xmm0, xmm0
	and dword ptr [rax + 2005344], 0
	vmovdqu xmmword ptr [rax + 2005348], xmm0
	vmovdqu xmmword ptr [rax + 2005360], xmm0
	movzx edx, word ptr [rbx + 3368]
	test edx, edx
	je .La28d2
	cmp dword ptr [rip + is_player_control_blocked], 0
	jne .La28d2
	cmp dword ptr [rip + is_invisibility_enabled], 0
	jne .La28d2
	mov rax, qword ptr [rbp - 64]
	mov rdi, qword ptr [rbp - 368]
	lea rsi, [rax + 2005296]
	vzeroupper
	call reset_ped_tasks
.La28d2:
	cmp dword ptr [rip + is_wound_healing_enabled], 0
	jne .La28f0
	mov rdi, qword ptr [rbp - 368]
	mov esi, dword ptr [rbx + 3360]
	vzeroupper
	call remove_wounds_after_time
.La28f0:
	mov rdi, qword ptr [rbp - 368]
	add rdi, 64
	vzeroupper
	call get_entity_position
	push 8
	pop rcx
	mov rdi, qword ptr [rbp - 64]
	mov rsi, qword ptr [rbp - 80]
	mov edx, dword ptr [rbp - 128]
	call remove_effects_after_time
	mov rax, qword ptr [rbp - 88]
	mov rax, qword ptr [rax + 32]
	mov qword ptr [rbp - 80], rax
.La2922:
	mov rbx, qword ptr [rip + spawn_particle_data]
	call get_effect_duration_factor
	vmovdqa xmmword ptr [rbp - 160], xmm0
	test rbx, rbx
	je .La333b
	cmp dword ptr [rbx + 196624], 0
	mov rdi, rbx
	je .La333b
	mov rax, qword ptr [rbp - 80]
	lea rsi, [rbp - 416]
	mov qword ptr [rbp - 64], rdi
	mov qword ptr [rdi + 255424], rax
	inc dword ptr [rdi + 196636]
	and qword ptr [rdi + 255400], 0
	call update_sky_probe
	mov eax, dword ptr [GAME_DB406E0]
	mov ecx, eax
	sar ecx, 31
	andn r12d, ecx, eax
	cmp r12d, 100
	push 100
	pop rax
	cmovge r12d, eax
	xor r13d, r13d
.La2997:
	cmp r13, r12
	je .La2a01
	mov eax, GAME_DB403C0
	mov r14, qword ptr [rax + 8*r13]
	mov rdi, r14
	call is_valid_pointer
	test eax, eax
	je .La29fc
	and dword ptr [r14 + 264], 0
	xor ebx, ebx
	inc dword ptr [rip + rewind_int_2f601c]
.La29c1:
	mov eax, dword ptr [r14 + 496]
	cmp rbx, rax
	jae .La29fc
	cmp rbx, 15
	ja .La29fc
	mov r15, qword ptr [r14 + 8*rbx + 368]
	mov rdi, r15
	call is_valid_pointer
	test eax, eax
	je .La29f7
	and dword ptr [r15 + 144], 0
	or byte ptr [r15 + 181], 1
.La29f7:
	inc rbx
	jmp .La29c1
.La29fc:
	inc r13
	jmp .La2997
.La2a01:
	mov r10, qword ptr [rbp - 64]
	mov r11d, 2047
	xor r14d, r14d
	xor r13d, r13d
	add r11d, dword ptr [r10 + 196616]
	sub r14d, dword ptr [r10 + 196620]
	lea r15, [r10 + 131072]
.La2a26:
	lea eax, [r14 + r11]
	cmp eax, 2047
	je .La2b27
	cmp r13d, 63
	jg .La2b27
	mov ebx, r11d
	and ebx, 2047
	shl ebx, 5
	mov r12, qword ptr [r15 + rbx]
	lea rax, [r12 + 1000000]
	cmp rax, qword ptr [rbp - 80]
	jb .La2b27
	add rbx, r15
	mov ecx, dword ptr [r10 + 196608]
	mov eax, dword ptr [r10 + 196612]
	mov edi, dword ptr [rbx + 24]
	sub ecx, eax
	mov edx, edi
	sub edx, eax
	mov rax, r12
	cmp edx, ecx
	jae .La2aa7
	vmovdqa xmm0, xmmword ptr [rbp - 160]
	and edi, 2047
	mov qword ptr [rbp - 128], r11
	shl edi, 6
	add rdi, r10
	call get_distance_based_end_time
	mov r11, qword ptr [rbp - 128]
	mov r10, qword ptr [rbp - 64]
.La2aa7:
	cmp qword ptr [rbp - 80], rax
	jae .La2b1f
	cmp byte ptr [rbx + 29], 0
	je .La2acd
	cmp dword ptr [r10 + 196636], 15
	ja .La2b1f
	add r12, 500000
	cmp r12, qword ptr [r10 + 196640]
	jb .La2b1f
.La2acd:
	movsxd rax, r13d
	mov byte ptr [rbx + 29], 1
	inc r13d
	xor ecx, ecx
	lea rdx, [rip + rewind_data_2442e8]
	imul rax, rax, 20
	cmp byte ptr [rbx + 28], 3
	vmovd xmm0, dword ptr [rbx + 16]
	vmovsd xmm2, qword ptr [rbx + 8]
	sete cl
	vmovss xmm1, dword ptr [rdx + 4*rcx]
	mov ecx, dword ptr [rbx + 20]
	vmovsd qword ptr [rbp + rax - 5808], xmm2
	vmovd dword ptr [rbp + rax - 5800], xmm0
	vmovss dword ptr [rbp + rax - 5796], xmm1
	mov dword ptr [rbp + rax - 5792], ecx
.La2b1f:
	dec r11d
	jmp .La2a26
.La2b27:
	lea rdi, [rbp - 5808]
	mov esi, r13d
	call flag_nearby_records_for_removal
	mov rax, qword ptr [rip + spawn_particle_data]
	cmp dword ptr [rax + 375696], 0
	je .La3129
	vmovaps xmm3, xmmword ptr [rbp - 160]
	vmovss xmm1, dword ptr [rip + int_240254]
	mov rbx, qword ptr [rbp - 80]
	lea r12, [rbp - 528]
	xor r15d, r15d
	vmulss xmm0, xmm3, dword ptr [rip + rewind_int_240b10]
	vsubss xmm2, xmm0, xmm1
	vcvttss2si rcx, xmm0
	vmulss xmm0, xmm3, dword ptr [rip + rewind_int_240720]
	vcvttss2si rax, xmm2
	mov rdx, rcx
	sar rdx, 63
	and rdx, rax
	or rdx, rcx
	mov qword ptr [rbp - 128], rdx
	vsubss xmm1, xmm0, xmm1
	vcvttss2si rcx, xmm0
	vcvttss2si rax, xmm1
	mov rdx, rcx
	sar rdx, 63
	and rdx, rax
	or rdx, rcx
	mov qword ptr [rbp - 112], rdx
.La2bb6:
	cmp r15, 24
	je .La2eef
	mov rax, qword ptr [rip + spawn_particle_data]
	imul rcx, r15, 4904
	cmp dword ptr [rax + rcx + 255516], 0
	je .La2e81
	lea r13, [rax + rcx + 255432]
	mov rdi, r13
	call resolve_effect_resource
	cmp byte ptr [r13 + 92], 0
	mov r14, rax
	je .La2c1d
	mov rax, qword ptr [r13]
	cmp rbx, rax
	jae .La2c24
	test r14, r14
	je .La2c0e
	mov rdi, r14
	mov eax, GAME_CODE_5D09280
	call rax
.La2c0e:
	and qword ptr [r13 + 56], 0
	mov byte ptr [r13 + 97], 0
	jmp .La2e81
.La2c1d:
	mov byte ptr [r13 + 98], -1
	jmp .La2ca2
.La2c24:
	mov byte ptr [r13 + 98], -1
	cmp byte ptr [r13 + 93], 0
	jne .La2ca2
	add rax, qword ptr [rbp - 128]
	cmp rbx, rax
	jae .La2ca2
	mov r12, qword ptr [rbp - 64]
	mov esi, dword ptr [r13 + 68]
	mov rdx, qword ptr [r13 + 24]
	mov ecx, dword ptr [r13 + 72]
	mov rdi, r12
	call get_particle_anchor_slot
	mov byte ptr [r13 + 98], al
	movsx esi, al
	mov edi, 200
	mov ecx, 0
	mov eax, dword ptr [r13 + 84]
	sub eax, edi
	cmovb eax, ecx
	xor edx, edx
	div edi
	imul rax, rdx, 24
	mov rdi, r12
	lea r12, [rbp - 528]
	mov rcx, r12
	lea rdx, [r13 + rax + 104]
	call follow_anchor_point
	vmovss xmm0, dword ptr [rip + int_23ffcc]
	vmovss xmm1, dword ptr [rip + int_240508]
	mov rdi, r12
	call draw_orange_light
.La2ca2:
	mov rdi, r13
	mov rsi, rbx
	mov rdx, r12
	lea rcx, [rbp - 5808]
	lea r8, [rbp - 624]
	call sample_motion_history
	test r14, r14
	je .La2d90
	mov rdi, r13
	mov rsi, rbx
	call get_effect_elapsed_seconds
	or qword ptr [r14 + 32], 8
	mov byte ptr [r13 + 95], 1
	xor edx, edx
	mov ecx, 200
	vmaxss xmm0, xmm0, dword ptr [rip + int_2403e8]
	vmovss dword ptr [r14 + 692], xmm0
	mov eax, dword ptr [r13 + 84]
	dec eax
	div ecx
	imul rax, rdx, 24
	mov eax, dword ptr [r13 + rax + 100]
	add rax, qword ptr [r13]
	cmp rbx, rax
	jae .La2e81
	cmp byte ptr [r13 + 96], 0
	jne .La2d26
	mov rdi, r14
	call freeze_projectile_in_place
	mov byte ptr [r13 + 96], 1
.La2d26:
	mov rdi, qword ptr [r14 + 8]
	lea r13, [rbp - 896]
	mov rsi, r13
	and rdi, -16
	call get_entity_script_handle
	mov rdi, qword ptr [r14 + 8]
	mov rsi, r12
	lea rdx, [rbp - 5808]
	and rdi, -16
	call refresh_entity_physics_pose
	vxorps xmm0, xmm0, xmm0
	vxorps xmm1, xmm1, xmm1
	vxorps xmm2, xmm2, xmm2
	mov rdi, r13
	xor esi, esi
	call set_entity_velocity
	mov eax, dword ptr [rbp - 520]
	mov dword ptr [r14 + 600], eax
	mov rax, qword ptr [rbp - 528]
	mov qword ptr [r14 + 592], rax
	inc dword ptr [rip + rewind_int_2f6020]
	jmp .La2e81
.La2d90:
	cmp byte ptr [r13 + 92], 0
	je .La2e81
	mov rax, qword ptr [r13 + 8]
	test rax, rax
	je .La2e81
	add rax, qword ptr [rbp - 112]
	cmp rbx, rax
	jae .La2e81
	cmp byte ptr [r13 + 97], 0
	je .La2e89
.La2dc0:
	mov rdi, r13
	call resolve_effect_entity
	mov rbx, qword ptr [rbp - 80]
	lea r12, [rbp - 528]
	test rax, rax
	je .La2e81
	mov rdi, rax
	lea rsi, [rbp - 896]
	mov r14, rax
	call get_entity_script_handle
	cmp byte ptr [r13 + 95], 0
	jne .La2e36
	lea rbx, [rbp - 896]
	mov byte ptr [r13 + 95], 1
	mov edi, NATIVE_SET_ENTITY_COLLISION
	mov rsi, rbx
	push 5
	pop rdx
	xor ecx, ecx
	push 1
	pop r12
	mov r8, r12
	xor r9d, r9d
	call call_native_int
	mov edi, NATIVE_FREEZE_ENTITY_POSITION
	mov rsi, rbx
	push 3
	pop rdx
	mov rcx, r12
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
.La2e36:
	mov rdi, qword ptr [r14 + 56]
	call is_valid_pointer
	test eax, eax
	jne .La2e5e
	vxorps xmm0, xmm0, xmm0
	vxorps xmm1, xmm1, xmm1
	vxorps xmm2, xmm2, xmm2
	lea rdi, [rbp - 896]
	push 1
	pop rsi
	call set_entity_velocity
.La2e5e:
	lea r12, [rbp - 528]
	mov rdi, r14
	lea rdx, [rbp - 5808]
	mov rsi, r12
	call refresh_entity_physics_pose
	inc dword ptr [rip + rewind_int_2f6020]
	mov rbx, qword ptr [rbp - 80]
.La2e81:
	inc r15
	jmp .La2bb6
.La2e89:
	lea r14, [rip + effect_entity_slots]
	push -8
	pop rbx
.La2e93:
	test rbx, rbx
	je .La2dc0
	cmp byte ptr [r14 + 20], 0
	je .La2eac
	inc rbx
	add r14, 24
	jmp .La2e93
.La2eac:
	call has_free_script_handle_slots
	test eax, eax
	je .La2dc0
	mov rsi, qword ptr [r13 + 16]
	lea rdi, [rbp - 528]
	mov rdx, r14
	call probe_for_ground_or_obstacle
	test eax, eax
	js .La2dc0
	mov byte ptr [r14 + 20], 1
	add bl, 9
	mov eax, dword ptr [rip + menu_frame_counter]
	mov dword ptr [r14 + 16], eax
	mov byte ptr [r13 + 97], bl
	jmp .La2dc0
.La2eef:
	xor edi, edi
	xor r14d, r14d
	call release_finished_effect_entities
	mov rax, qword ptr [rbp - 64]
	mov rcx, qword ptr [rip + spawn_particle_data]
	mov r15d, dword ptr [rcx + 375688]
	mov r12, qword ptr [rax + 196640]
	cmp r15d, 64
	push 64
	pop rbx
	cmovb ebx, r15d
	add r15d, 63
.La2f21:
	sub ebx, 1
	jb .La3090
	mov ecx, r15d
	mov rax, qword ptr [rip + spawn_particle_data]
	mov rsi, qword ptr [rbp - 80]
	and ecx, 63
	imul rcx, rcx, 40
	lea r13, [rax + rcx + 373128]
	mov rdi, r13
	call get_effect_age_scaled
	vucomiss xmm0, dword ptr [rip + int_23ff68]
	jae .La3090
	cmp byte ptr [r13 + 37], 0
	vmovaps xmm2, xmm0
	jne .La2fa4
	mov rax, qword ptr [r13]
	mov ecx, 15000000
	add rax, rcx
	cmp rax, r12
	jbe .La2fa4
	vmovss xmm0, dword ptr [r13 + 20]
	vmovss xmm1, dword ptr [rip + int_2401d4]
	lea rsi, [r13 + 8]
	mov edi, NATIVE_REMOVE_PARTICLE_FX_IN_RANGE
	vmovss dword ptr [rbp - 128], xmm2
	vfmadd132ss xmm0, xmm1, xmm1
	call call_point_value_native
	vmovss xmm2, dword ptr [rbp - 128]
.La2fa4:
	vmovss xmm0, dword ptr [rip + int_23ffc8]
	vcmpltss xmm1, xmm2, dword ptr [rip + int_240234]
	cmp r14d, 8
	mov byte ptr [r13 + 37], 1
	setl cl
	vcmpltss xmm0, xmm0, xmm2
	vandps xmm0, xmm1, xmm0
	vmovd eax, xmm0
	and cl, al
	cmp cl, 1
	jne .La3001
	vmovaps xmm0, xmmword ptr [rip + rewind_block_2424d0]
	movsxd rax, r14d
	mov ecx, dword ptr [r13 + 28]
	inc r14d
	vmulps xmm0, xmm0, xmmword ptr [r13 + 8]
	imul rax, rax, 20
	vmovups xmmword ptr [rbp + rax - 5808], xmm0
	mov dword ptr [rbp + rax - 5792], ecx
.La3001:
	mov al, byte ptr [r13 + 36]
	vxorps xmm0, xmm0, xmm0
	test al, al
	sete cl
	vucomiss xmm2, xmm0
	setb dl
	or dl, cl
	jne .La3088
	xor ecx, ecx
	cmp al, 2
	lea rax, [rip + rewind_data_243d90]
	sete cl
	vmovss xmm0, dword ptr [rax + 4*rcx]
	vucomiss xmm0, xmm2
	jbe .La3088
	vmovsd xmm0, qword ptr [r13 + 8]
	vdivss xmm1, xmm2, dword ptr [rip + int_2400c8]
	lea rdi, [rbp - 896]
	vmovsd qword ptr [rbp - 896], xmm0
	vmovss xmm0, dword ptr [rip + int_240138]
	vaddss xmm0, xmm0, dword ptr [r13 + 16]
	vaddss xmm1, xmm1, dword ptr [rip + int_23fd10]
	vmulss xmm1, xmm1, dword ptr [rip + int_2402dc]
	vmovss dword ptr [rbp - 888], xmm0
	vmovss xmm0, dword ptr [rip + int_2405d4]
	vmulss xmm0, xmm0, dword ptr [r13 + 20]
	call draw_orange_light
.La3088:
	dec r15d
	jmp .La2f21
.La3090:
	lea rdi, [rbp - 5808]
	mov esi, r14d
	call flag_nearby_records_for_removal
	mov ebx, 376216
	xor r14d, r14d
	lea r15, [rbp - 528]
.La30ae:
	cmp r14, 128
	je .La310f
	mov edi, r14d
	mov rsi, r15
	call get_pool_object_by_index
	test rax, rax
	je .La3106
	mov rdi, rax
	mov r13, rax
	call is_state_six_or_ten
	test eax, eax
	je .La3106
	mov rax, qword ptr [rip + spawn_particle_data]
	mov rcx, qword ptr [rbp - 80]
	cmp qword ptr [rax + rbx], rcx
	jbe .La3106
	vmovss xmm0, dword ptr [rip + int_240568]
	add r13, 32
	mov edi, GAME_6B54750
	mov rsi, r13
	call call_point_value_native
	inc dword ptr [rip + rewind_int_2f6024]
.La3106:
	inc r14
	add rbx, 16
	jmp .La30ae
.La310f:
	mov rax, qword ptr [rbp - 64]
	xor esi, esi
	mov rdi, qword ptr [rbp - 80]
	test byte ptr [rax + 196636], 7
	sete sil
	call refresh_tracked_drawables
.La3129:
	mov rdi, qword ptr [rbp - 64]
	vbroadcastss xmm0, dword ptr [rbp - 160]
	xor esi, esi
	mov edx, dword ptr [rdi + 196608]
	lea rax, [rdi + 196648]
	mov qword ptr [rbp - 168], rax
	vmovaps xmmword ptr [rbp - 208], xmm0
.La3154:
	mov r15d, dword ptr [rdi + 255400]
	cmp edx, dword ptr [rdi + 196612]
	je .La3320
	cmp r15d, 63
	jg .La3320
	dec edx
	mov rcx, qword ptr [rbp - 80]
	mov r13d, edx
	and r13d, 2047
	mov r14d, r13d
	shl r14d, 6
	mov rbx, rcx
	mov r12, qword ptr [rdi + r14]
	sub rbx, r12
	jae .La319b
	mov ebx, esi
	jmp .La3319
.La319b:
	lea rax, [r12 + 8000000]
	cmp rax, rcx
	jb .La3320
	vmovaps xmm0, xmmword ptr [rbp - 160]
	add r14, rdi
	mov qword ptr [rbp - 128], rsi
	mov dword ptr [rbp - 112], edx
	mov rdi, r14
	call get_distance_based_end_time
	sub rax, r12
	js .La31d2
	vcvtsi2ss xmm0, xmm15, rax
	jmp .La31e7
.La31d2:
	mov rcx, rax
	and eax, 1
	shr rcx
	or rax, rcx
	vcvtsi2ss xmm0, xmm15, rax
	vaddss xmm0, xmm0, xmm0
.La31e7:
	mov rdi, qword ptr [rbp - 64]
	mov edx, dword ptr [rbp - 112]
	mov rcx, qword ptr [rbp - 128]
	test rbx, rbx
	js .La31fe
	vcvtsi2ss xmm1, xmm15, rbx
	jmp .La3213
.La31fe:
	mov rax, rbx
	and ebx, 1
	shr rax
	or rbx, rax
	vcvtsi2ss xmm1, xmm15, rbx
	vaddss xmm1, xmm1, xmm1
.La3213:
	vinsertps xmm0, xmm1, xmm0, 16
	vbroadcastss xmm1, dword ptr [rip + int_2408b8]
	vmulps xmm0, xmm0, xmm1
	vdivps xmm1, xmm0, xmmword ptr [rbp - 208]
	vmovshdup xmm0, xmm1
	vaddss xmm0, xmm0, dword ptr [rip + int_2406a0]
	vucomiss xmm1, xmm0
	jbe .La3247
	mov ebx, ecx
	jmp .La3319
.La3247:
	movsxd rbx, r15d
	inc r15d
	vmovaps xmmword ptr [rbp - 192], xmm1
	mov dword ptr [rdi + 255400], r15d
	shl rbx, 4
	mov esi, dword ptr [r14 + 52]
	mov rdx, qword ptr [r14 + 16]
	mov ecx, dword ptr [r14 + 56]
	call get_particle_anchor_slot
	vmovaps xmm1, xmmword ptr [rbp - 192]
	mov rcx, qword ptr [rbp - 168]
	mov dword ptr [rcx + rbx], r13d
	mov dword ptr [rcx + rbx + 4], eax
	vmovlps qword ptr [rcx + rbx + 8], xmm1
	cmp byte ptr [r14 + 61], 0
	je .La330c
	vmovss xmm0, dword ptr [rip + int_2405e4]
	vucomiss xmm0, xmm1
	jbe .La330c
	mov rcx, qword ptr [rbp - 128]
	lea ebx, [rcx + 1]
	cmp ecx, 5
	jg .La3312
	mov r15, qword ptr [rbp - 64]
	add r14, 24
	mov esi, eax
	mov rdx, r14
	lea r14, [rbp - 5808]
	mov rcx, r14
	mov rdi, r15
	call follow_anchor_point
	vmovaps xmm0, xmmword ptr [rbp - 192]
	vmovss xmm1, dword ptr [rip + int_23fd10]
	mov rdi, r14
	vdivss xmm0, xmm0, dword ptr [rip + int_240400]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x71,0x99,0x05,0xaa,0xd6,0x19,0x00
.else
	.byte 0xc4,0xe2,0x71,0x99,0x05,0xeb,0xd9,0x19,0x00
.endif
	vmulss xmm1, xmm0, dword ptr [rip + int_240508]
	vmovss xmm0, dword ptr [rip + int_23ffcc]
	call draw_orange_light
	mov rdi, r15
	jmp .La3316
.La330c:
	mov rax, qword ptr [rbp - 128]
	mov ebx, eax
.La3312:
	mov rdi, qword ptr [rbp - 64]
.La3316:
	mov edx, dword ptr [rbp - 112]
.La3319:
	mov esi, ebx
	jmp .La3154
.La3320:
	mov dword ptr [rip + int_2f5b78], r15d
	mov eax, dword ptr [rip + int_2f5b78]
	add dword ptr [rip + rewind_int_2f6018], eax
	push 1
	pop rdi
	call set_particle_render_hook
.La333b:
	mov ecx, dword ptr [rip + int_2f6028]
	mov r14d, dword ptr [rip + rewind_int_2cb7f0]
	mov ebx, dword ptr [rip + int_2cb7f4]
	mov r15, qword ptr [rbp - 88]
	cmp byte ptr [rbp - 344], 0
	mov r12, qword ptr [rbp - 368]
	lea rax, [r15 + 2496]
	mov dword ptr [rbp - 128], ecx
	mov qword ptr [rbp - 216], rax
	setne al
	cmp ecx, 2
	setae cl
	or cl, al
	test r14d, r14d
	setle al
	test ebx, ebx
	setle dl
	or dl, al
	or dl, cl
	jne .La3702
	mov rdi, r12
	call is_human_ped
	test eax, eax
	je .La3702
	vpxor xmm0, xmm0, xmm0
	and qword ptr [rbp - 832], 0
	mov qword ptr [rbp - 192], r12
	vmovdqu ymmword ptr [rbp - 864], ymm0
	vmovdqu ymmword ptr [rbp - 896], ymm0
	cmp dword ptr [r15 + 2460], 2
	jl .La3740
	cmp r14d, 12
	push 12
	pop rax
	vmovss xmm0, dword ptr [rip + int_23fd10]
	cmovae r14d, eax
	imul eax, r14d, 36000
	add eax, 140000
	mov qword ptr [rbp - 208], rax
	vmovss dword ptr [rbp - 240], xmm0
	cmp ebx, 101
	jae .La3419
	vcvtsi2ss xmm0, xmm15, ebx
	vmulss xmm0, xmm0, dword ptr [rip + int_2403c8]
	vmovss dword ptr [rbp - 240], xmm0
.La3419:
	mov rax, qword ptr [rbp - 88]
	mov qword ptr [rbp - 64], 0
	mov qword ptr [rbp - 80], 0
	mov r14d, dword ptr [rax + 2468]
.La3434:
	mov rcx, qword ptr [rbp - 80]
	mov rdi, qword ptr [rbp - 88]
	mov r8d, 302
	mov qword ptr [rbp - 112], rcx
	cmp rcx, 3
	je .La3738
	mov rax, qword ptr [rbp - 112]
	movsxd rsi, dword ptr [rdi + 2456]
	lea rcx, [rax + 1]
	mov rax, qword ptr [rdi + 8*rsi + 40]
	mov qword ptr [rbp - 80], rcx
	imul rcx, qword ptr [rbp - 208]
	add rcx, qword ptr [rdi + 32]
	sub rax, rcx
	mov qword ptr [rbp - 168], rax
	jb .La3738
	mov r12d, r14d
.La3487:
	cmp r12d, esi
	je .La3738
	mov r14d, r12d
	lea eax, [r14 + 1]
	cdq
	idiv r8d
	movsxd rax, edx
	mov r12d, edx
	mov rdx, qword ptr [rdi + 8*rax + 40]
	cmp rdx, rcx
	jb .La3487
	movsxd rsi, r14d
	mov rdi, qword ptr [rdi + 8*rsi + 40]
	sub rdx, rdi
	jbe .La3434
	sub rcx, rdi
	jb .La3434
	cmp rdx, 150000
	ja .La3434
	test rcx, rcx
	js .La34de
	vcvtsi2ss xmm0, xmm15, rcx
	jmp .La34f3
.La34de:
	mov rdi, rcx
	and ecx, 1
	shr rdi
	or rcx, rdi
	vcvtsi2ss xmm0, xmm15, rcx
	vaddss xmm0, xmm0, xmm0
.La34f3:
	vcvtsi2ss xmm1, xmm15, rdx
	imul rdx, rsi, 80
	imul rax, rax, 80
	mov rcx, qword ptr [rbp - 216]
	vmovaps xmm2, xmmword ptr [rcx + rax]
	mov qword ptr [rbp - 288], rdx
	mov qword ptr [rbp - 320], rax
	vdivss xmm1, xmm0, xmm1
	vmovaps xmm0, xmmword ptr [rcx + rdx]
	vsubps xmm2, xmm2, xmm0
	vmovaps xmmword ptr [rbp - 464], xmm1
	vbroadcastss xmm1, xmm1
	vfmadd213ps xmm2, xmm1, xmm0
	vsubps xmm0, xmm2, xmmword ptr [rbp - 656]
	vmovaps xmmword ptr [rbp - 160], xmm2
	vmovaps xmm1, xmm0
	vzeroupper
	call dot_product_4d
	vucomiss xmm0, dword ptr [rip + int_240674]
	vmovss dword ptr [rbp - 176], xmm0
	jbe .La3434
	vmovss xmm0, dword ptr [rip + int_24013c]
	vucomiss xmm0, dword ptr [rbp - 176]
	jbe .La3434
	mov rax, qword ptr [rbp - 216]
	mov r13, qword ptr [rbp - 64]
	xor ebx, ebx
	lea r15, [rbp - 5792]
	add qword ptr [rbp - 288], rax
	add qword ptr [rbp - 320], rax
.La35a3:
	sub r13, 1
	jb .La35d7
	vmovaps xmm0, xmmword ptr [rbp - 160]
	vsubps xmm0, xmm0, xmmword ptr [r15]
	vmovaps xmm1, xmm0
	call dot_product_4d
	vmovss xmm1, dword ptr [rip + int_23ff8c]
	vucomiss xmm1, xmm0
	push 1
	pop rax
	cmova ebx, eax
	add r15, 48
	jmp .La35a3
.La35d7:
	test ebx, ebx
	jne .La3434
	cmp qword ptr [rbp - 168], 0
	js .La35f4
	vcvtsi2ss xmm0, xmm15, qword ptr [rbp - 168]
	jmp .La3610
.La35f4:
	mov rcx, qword ptr [rbp - 168]
	mov rax, rcx
	and ecx, 1
	shr rax
	or rcx, rax
	vcvtsi2ss xmm0, xmm15, rcx
	vaddss xmm0, xmm0, xmm0
.La3610:
	vdivss xmm0, xmm0, dword ptr [rip + int_240850]
	vmovss xmm1, dword ptr [rip + int_23fd10]
	vmovss xmm2, dword ptr [rbp - 176]
	vbroadcastss xmm3, dword ptr [rip + int_23fd10]
	imul eax, dword ptr [rbp - 112], -48
	add eax, 238
	vminss xmm0, xmm1, xmm0
	vaddss xmm1, xmm2, dword ptr [rip + rewind_int_2408e0]
	vcmpltss xmm2, xmm2, dword ptr [rip + int_240afc]
	vdivss xmm1, xmm1, dword ptr [rip + int_2405f8]
	vblendvps xmm1, xmm3, xmm1, xmm2
	vmulss xmm0, xmm0, xmm1
	vcvtsi2ss xmm1, xmm15, eax
	vmulss xmm1, xmm1, dword ptr [rbp - 240]
	vmulss xmm0, xmm1, xmm0
	vcvttss2si ebx, xmm0
	cmp ebx, 16
	jl .La3434
	mov rdx, qword ptr [rbp - 288]
	mov rcx, qword ptr [rbp - 320]
	vmovaps xmm2, xmmword ptr [rbp - 464]
	mov rax, qword ptr [rbp - 64]
	vmovaps xmm0, xmmword ptr [rdx + 16]
	vmovaps xmm1, xmmword ptr [rcx + 16]
	mov r15, rax
	mov eax, eax
	inc r15
	imul r13, rax, 48
	call slerp_quaternions
	vmovaps xmm1, xmmword ptr [rbp - 464]
	vmovaps xmm2, xmmword ptr [rbp - 160]
	mov dword ptr [rbp + r13 - 5808], r14d
	mov dword ptr [rbp + r13 - 5804], r12d
	mov qword ptr [rbp - 64], r15
	vmovss dword ptr [rbp + r13 - 5800], xmm1
	mov dword ptr [rbp + r13 - 5796], ebx
	vmovaps xmmword ptr [rbp + r13 - 5792], xmm2
	vmovaps xmmword ptr [rbp + r13 - 5776], xmm0
	jmp .La3434
.La3702:
	vmovss xmm0, dword ptr [r15 + 2476]
	mov edi, dword ptr [r15 + 2468]
	mov esi, dword ptr [r15 + 2472]
	mov rdx, r12
	xor ecx, ecx
	call update_rewind_camera
	push 1
	pop rdi
	call stop_rewind_visuals
	jmp .La3b17
.La3730:
	mov r12b, 2
	jmp .La40df
.La3738:
	cmp dword ptr [rbp - 64], 0
	mov bl, 1
	jne .La3761
.La3740:
	vzeroupper
	call is_camera_system_ready
	mov ecx, 0
	xor ebx, ebx
	mov dword ptr [rbp - 168], 0
	mov qword ptr [rbp - 64], rcx
	test eax, eax
	je .La3784
.La3761:
	push 1
	pop rdx
	mov rdi, qword ptr [rbp - 192]
	lea rsi, [rbp - 400]
	vzeroupper
	call update_rewind_ghosts
	mov rax, qword ptr [rbp - 64]
	mov dword ptr [rbp - 168], eax
.La3784:
	cmp dword ptr [rbp - 128], 0
	mov esi, dword ptr [GAME_EAB6FE8]
	setne al
	cmp esi, 2
	setb cl
	and cl, al
	mov byte ptr [rbp - 208], cl
	cmp cl, 1
	jne .La37c0
	lea rdi, [rbp - 624]
	vpxor xmm0, xmm0, xmm0
	call get_camera_view_matrix
	mov eax, dword ptr [rip + rewind_screen_tint]
	mov dword ptr [rbp - 112], eax
	jmp .La37d4
.La37c0:
	cmp dword ptr [rbp - 128], 0
	mov eax, dword ptr [rip + rewind_screen_tint]
	mov dword ptr [rbp - 112], eax
	sete al
	test al, bl
	jne .La37db
.La37d4:
	xor edi, edi
	call set_rewind_screen_tint
.La37db:
	push 16
	pop r15
	vmovsd xmm0, qword ptr [rbp - 588]
	movsxd rbx, dword ptr [rbp - 168]
	xor r14d, r14d
	lea r12, [rbp - 256]
	mov dword ptr [rbp - 64], 0
	mov dword ptr [rbp - 80], 0
	vmovaps xmmword ptr [rbp - 240], xmm0
.La380e:
	cmp r14, 3
	je .La3ac1
	mov edi, r14d
	mov rsi, r12
	call get_rewind_ghost_entity
	test rax, rax
	je .La3ab5
	mov ecx, dword ptr [rbp - 64]
	mov r13, rax
	bts ecx, r14d
	mov dword ptr [rbp - 64], ecx
	cmp r14, rbx
	jge .La39a0
	vmovaps xmm0, xmmword ptr [rbp + 2*r15 - 5824]
	vmovss xmm2, dword ptr [rbp + 2*r15 - 5816]
	vmovaps xmm1, xmmword ptr [rbp + 2*r15 - 5808]
	mov rdi, r12
	lea rsi, [rbp - 560]
	vmovlps qword ptr [rbp - 560], xmm0
	vmovaps xmmword ptr [rbp - 160], xmm0
	vmovss dword ptr [rbp - 192], xmm2
	vmovss dword ptr [rbp - 552], xmm2
	vmovaps xmmword ptr [rbp - 544], xmm1
	call set_entity_coords_direct
	lea rdi, [rbp - 544]
	call get_matrix_heading
	mov rdi, r12
	call set_entity_heading
	mov rdi, r12
	call get_entity_from_handle
	test rax, rax
	je .La391d
	mov edi, GAME_E0DBCB0
	mov r12, rax
	call read_game_global_pointer
	cmp r12, rax
	je .La391d
	mov rdi, r12
	call is_ped_spawned_by_menu
	test eax, eax
	je .La391d
	and dword ptr [rbp - 520], 0
	and qword ptr [rbp - 528], 0
	test byte ptr [r12 + 49], 2
	je .La390a
	mov edi, NATIVE_SET_ENTITY_COLLISION
	lea rsi, [rbp - 256]
	push 5
	pop rdx
	xor ecx, ecx
	push 1
	pop r8
	xor r9d, r9d
	call call_native_int
.La390a:
	lea rdi, [rbp - 256]
	lea rsi, [rbp - 528]
	call set_entity_velocity_vector
.La391d:
	vmovss xmm0, dword ptr [rbp + 2*r15 - 5832]
	mov rax, qword ptr [rbp + 2*r15 - 5840]
	mov r12d, dword ptr [rbp + 2*r15 - 5828]
	mov edi, NATIVE_SET_ENTITY_ALPHA
	lea rsi, [rbp - 256]
	mov qword ptr [rbp + r15 - 912], rax
	movsxd rcx, r12d
	vmovss dword ptr [rbp + r15 - 904], xmm0
	and dword ptr [rbp + r15 - 900], 0
	mov qword ptr [rbp + r15 - 896], r13
	push 4
	pop rdx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	mov eax, dword ptr [rbp - 128]
	or eax, dword ptr [rbp - 80]
	jne .La3987
	push 1
	pop rdi
	call set_rewind_screen_tint
.La3987:
	cmp dword ptr [rip + rewind_screen_tint], 0
	je .La39cd
	mov rdi, r13
	mov esi, r12d
	call set_ghost_glow
	jmp .La3aab
.La39a0:
	cmp dword ptr [rbp - 112], 0
	je .La39b0
	mov rdi, r13
	xor esi, esi
	call set_ghost_glow
.La39b0:
	mov edi, NATIVE_SET_ENTITY_ALPHA
	mov rsi, r12
	push 4
	pop rdx
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	jmp .La3ab5
.La39cd:
	cmp dword ptr [rbp - 112], 0
	je .La39dd
	mov rdi, r13
	xor esi, esi
	call set_ghost_glow
.La39dd:
	cmp byte ptr [rbp - 208], 0
	je .La3aab
	vmovaps xmm0, xmmword ptr [rbp - 240]
	vsubps xmm0, xmm0, xmmword ptr [rbp - 160]
	vmulps xmm1, xmm0, xmm0
	vmovshdup xmm1, xmm1
	vfmadd231ss xmm1, xmm0, xmm0
	vsqrtss xmm1, xmm1, xmm1
	vucomiss xmm1, dword ptr [rip + int_2403e8]
	jbe .La3aab
	vmovss xmm2, dword ptr [rip + int_2403cc]
	vucomiss xmm2, xmm1
	jbe .La3aab
	vmovaps ymm2, ymmword ptr [rip + rewind_block_244c20]
	mov edi, NATIVE_DRAW_LIGHT_WITH_RANGE
	lea rsi, [rbp - 528]
	vmovups ymmword ptr [rbp - 512], ymm2
	vcvtsi2ss xmm2, xmm15, r12d
	vmulss xmm2, xmm2, dword ptr [rip + rewind_int_2401e4]
	vmovd eax, xmm2
	vmovss xmm2, dword ptr [rip + int_23fd98]
	mov qword ptr [rbp - 480], rax
	vdivss xmm1, xmm2, xmm1
	vmovss xmm2, dword ptr [rbp - 192]
	vaddss xmm2, xmm2, dword ptr [rip + int_24070c]
	vbroadcastss xmm1, xmm1
	vfmadd213ps xmm1, xmm0, xmmword ptr [rbp - 160]
	vmovlps qword ptr [rbp - 528], xmm1
	vmovss dword ptr [rbp - 520], xmm2
	and dword ptr [rbp - 516], 0
	push 7
	pop rdx
	vzeroupper
	call call_native_no_result_buffer
.La3aab:
	inc dword ptr [rbp - 80]
	lea r12, [rbp - 256]
.La3ab5:
	inc r14
	add r15, 24
	jmp .La380e
.La3ac1:
	cmp dword ptr [rbp - 80], 0
	jne .La3ace
	xor edi, edi
	call set_rewind_screen_tint
.La3ace:
	mov eax, dword ptr [rbp - 168]
	lea rcx, [rbp - 896]
	mov dword ptr [rip + rewind_int_2f5b28], eax
	mov eax, dword ptr [rbp - 80]
	mov dword ptr [rip + rewind_int_2f5b24], eax
	mov eax, dword ptr [rbp - 64]
	mov dword ptr [rip + rewind_int_2f5b20], eax
	mov rax, qword ptr [rbp - 88]
	mov rdx, qword ptr [rbp - 368]
	vmovss xmm0, dword ptr [rax + 2476]
	mov edi, dword ptr [rax + 2468]
	mov esi, dword ptr [rax + 2472]
	call update_rewind_camera
.La3b17:
	mov rax, qword ptr [rbp - 296]
	cmp byte ptr [rax + 52], 1
	jne .La56d8
	mov eax, dword ptr [rip + int_2f6028]
	mov r14d, dword ptr [rip + rewind_int_2cb7f0]
	mov ebx, dword ptr [rip + int_2cb7f4]
	mov r15d, dword ptr [GAME_EAB6FE8]
	cmp eax, 2
	mov dword ptr [rbp - 328], eax
	setb al
	test r14d, r14d
	setg cl
	test ebx, ebx
	setg dl
	and dl, cl
	cmp r15d, 2
	setb cl
	and cl, al
	and cl, dl
	cmp cl, 1
	jne .La56d8
	mov rcx, qword ptr [rbp - 88]
	mov eax, dword ptr [rcx + 2468]
	cmp eax, dword ptr [rcx + 2456]
	je .La56d8
	call get_free_draw_slots
	cmp eax, 4
	jl .La56d8
	cmp r14d, 12
	push 12
	pop r12
	cmovb r12d, r14d
	cmp ebx, 100
	push 100
	pop r14
	vmovss xmm0, dword ptr [rip + int_23fd10]
	lea rdi, [rbp - 5808]
	mov esi, r15d
	cmovb r14d, ebx
	call get_camera_view_matrix
	mov rbx, qword ptr [rbp - 88]
	mov rdx, qword ptr [rbp - 216]
	xor ecx, ecx
	vmovss xmm1, dword ptr [rip + projected_point_depth]
	movsxd rax, dword ptr [rbx + 2468]
	imul rax, rax, 80
	vmovss dword ptr [rbp - 424], xmm1
	cmp byte ptr [rdx + rax + 68], 3
	lea rax, [rip + rewind_data_243488]
	setb cl
	and qword ptr [rbp - 544], 0
	vmovss xmm0, dword ptr [rax + 4*rcx]
	mov eax, dword ptr [rip + esp_box_style]
	mov dword ptr [rbp - 672], eax
	mov eax, dword ptr [rip + selection_box_color_index]
	or dword ptr [rip + selection_box_color_index], -1
	mov dword ptr [rbp - 432], eax
	mov rax, qword ptr [rip + box_world_position_xy]
	and qword ptr [rip + box_world_position_xy], 0
	vmovaps xmmword ptr [rbp - 128], xmm0
	mov qword ptr [rbp - 896], rax
	mov eax, dword ptr [rip + box_world_position_z]
	and dword ptr [rip + box_world_position_z], 0
	mov dword ptr [rbp - 888], eax
	call get_free_draw_slots
	lea edx, [r12 + 1]
	mov dword ptr [rip + esp_box_style], eax
	lea r15, [rbp - 224]
	mov qword ptr [rbp - 264], r12
	mov qword ptr [rbp - 464], 0
	vcvtsi2ss xmm0, xmm15, edx
	mov ecx, dword ptr [rbx + 2468]
	mov dword ptr [rbp - 296], ecx
	vmovss dword ptr [rbp - 656], xmm0
	vbroadcastss xmm0, dword ptr [rip + int_2402b4]
	vmovaps xmmword ptr [rbp - 320], xmm0
	vxorps xmm0, xmm0, xmmword ptr [rbp - 128]
	vmovaps xmmword ptr [rbp - 80], xmm0
	vcvtsi2ss xmm0, xmm15, r14d
	vmulss xmm0, xmm0, dword ptr [rip + int_2408e4]
	vmovss dword ptr [rbp - 640], xmm0
.La3cc4:
	mov rcx, qword ptr [rbp - 464]
	cmp ecx, dword ptr [rbp - 264]
	ja .La5696
	cmp eax, 4
	jl .La5696
	movsxd rax, dword ptr [rbp - 296]
	mov rsi, qword ptr [rbp - 88]
	mov rdx, qword ptr [rbp - 216]
	imul r14, rax, 80
	movsxd rax, dword ptr [rsi + 2468]
	imul rax, rax, 80
	mov cl, byte ptr [rdx + r14 + 52]
	cmp cl, byte ptr [rdx + rax + 52]
	jne .La5696
	mov rcx, qword ptr [rbp - 216]
	add r14, rcx
	add rax, rcx
	mov ecx, dword ptr [r14 + 44]
	cmp ecx, dword ptr [rax + 44]
	jne .La5696
	vcvtsi2ss xmm0, xmm15, dword ptr [rbp - 464]
	vmovss xmm1, dword ptr [rip + int_240590]
	vmovss xmm2, dword ptr [rip + rewind_int_240404]
	mov edx, dword ptr [rbp - 328]
	mov ecx, edx
	vdivss xmm0, xmm0, dword ptr [rbp - 656]
	neg ecx
	sbb ecx, ecx
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x79,0xa9,0x0d,0x59,0xc1,0x19,0x00
.else
	.byte 0xc4,0xe2,0x79,0xa9,0x0d,0x9e,0xc4,0x19,0x00
.endif
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x79,0xa9,0x15,0xbc,0xc9,0x19,0x00
.else
	.byte 0xc4,0xe2,0x79,0xa9,0x15,0xfd,0xcc,0x19,0x00
.endif
	vcvttss2si eax, xmm1
	vmovss xmm1, dword ptr [rip + rewind_int_23febc]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x79,0xa9,0x0d,0x6f,0xc5,0x19,0x00
.else
	.byte 0xc4,0xe2,0x79,0xa9,0x0d,0xb4,0xc8,0x19,0x00
.endif
	or cl, al
	mov byte ptr [rbp - 220], cl
	test edx, edx
	je .La3d8d
	vmovaps xmm2, xmm1
.La3d8d:
	vmovss xmm1, dword ptr [rip + int_240934]
	vcvttss2si eax, xmm2
	vmovss xmm2, dword ptr [rip + int_2401d4]
	mov ecx, 251
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x79,0xa9,0x0d,0x89,0xcb,0x19,0x00
.else
	.byte 0xc4,0xe2,0x79,0xa9,0x0d,0xca,0xce,0x19,0x00
.endif
	mov byte ptr [rbp - 219], al
	vcvttss2si eax, xmm1
	vmovss xmm1, dword ptr [rip + int_23fd10]
	cmove eax, ecx
	mov byte ptr [rbp - 218], al
	vsubss xmm0, xmm1, xmm0
	vmulss xmm1, xmm0, dword ptr [rbp - 640]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x69,0x99,0x05,0xf5,0xc7,0x19,0x00
.else
	.byte 0xc4,0xe2,0x69,0x99,0x05,0x3a,0xcb,0x19,0x00
.endif
	vdivss xmm0, xmm0, dword ptr [rip + int_2405e8]
	vcvttss2si eax, xmm1
	mov dword ptr [rbp - 240], eax
	cdq
	vmovss dword ptr [rbp - 176], xmm0
	push 5
	pop rcx
	idiv ecx
	xor r12d, r12d
	lea r13, [rbp - 560]
	mov dword ptr [rbp - 288], eax
.La3e0f:
	cmp r12, 2
	je .La4058
	vmovaps xmm0, xmmword ptr [rbp - 80]
	test r12, r12
	je .La3e28
	vmovaps xmm0, xmmword ptr [rbp - 128]
.La3e28:
.if GAME_VERSION == 1002
	.byte 0xc4,0xe3,0x79,0x0c,0x0d,0x9e,0xde,0x19,0x00,0x0e
.else
	.byte 0xc4,0xe3,0x79,0x0c,0x0d,0xc7,0xe1,0x19,0x00,0x0e
.endif
	vmovaps xmm0, xmmword ptr [r14]
	vmovaps xmmword ptr [rbp - 64], xmm0
	vmovaps xmm0, xmmword ptr [r14 + 16]
	call rotate_vector_by_quaternion
	vaddps xmm0, xmm0, xmmword ptr [rbp - 64]
	lea rdi, [rbp - 5808]
	lea rsi, [rbp - 528]
	mov rdx, r13
	mov rcx, r15
	vmovlps qword ptr [rbp - 528], xmm0
	vextractps dword ptr [rbp - 520], xmm0, 2
	call project_world_to_screen
	vmovss xmm6, dword ptr [rbp - 560]
	vmovss xmm0, dword ptr [rip + int_2402cc]
	vmovss xmm1, dword ptr [rip + int_2403e8]
	vmovss xmm7, dword ptr [rbp - 224]
	vcmpltps xmm0, xmm6, xmm0
	vcmpltps xmm1, xmm1, xmm6
	vandps xmm0, xmm1, xmm0
	vmovss xmm1, dword ptr [rip + int_240674]
	vmovd ecx, xmm0
	vmovss xmm0, dword ptr [rip + int_23ffdc]
	and ecx, eax
	vcmpltps xmm1, xmm1, xmm7
	vcmpltps xmm0, xmm7, xmm0
	vandps xmm0, xmm1, xmm0
	vmovd ebx, xmm0
	and ebx, ecx
	cmp bl, 1
	jne .La4048
	cmp dword ptr [rbp + 4*r12 - 544], 0
	je .La4034
	vmovss xmm0, dword ptr [rbp + 4*r12 - 256]
	vmovss xmm3, dword ptr [rbp + 4*r12 - 624]
	vsubss xmm2, xmm7, xmm0
	vsubss xmm1, xmm6, xmm3
	vmulss xmm4, xmm2, xmm2
	vmovaps xmm5, xmm1
	vfmadd213ss xmm5, xmm1, xmm4
	vsqrtss xmm8, xmm5, xmm5
	vucomiss xmm8, dword ptr [rip + rewind_int_23fe20]
	jbe .La4034
	vmovss xmm5, dword ptr [rip + int_240810]
	vucomiss xmm5, xmm8
	jbe .La4034
	vmulss xmm4, xmm4, dword ptr [rip + rewind_int_240a24]
	vmovss xmm5, dword ptr [rip + int_240138]
	vaddss xmm3, xmm6, xmm3
	vmovaps xmmword ptr [rbp - 192], xmm6
	vmovaps xmmword ptr [rbp - 208], xmm7
	vmovss dword ptr [rbp - 160], xmm8
	vmulss xmm3, xmm3, xmm5
	vfmadd231ss xmm4, xmm1, xmm1
	vmovss dword ptr [rbp - 144], xmm3
	vsqrtss xmm4, xmm4, xmm4
	vaddss xmm0, xmm7, xmm0
	vmulss xmm0, xmm0, xmm5
	vmovss dword ptr [rbp - 112], xmm0
	vxorps xmm0, xmm2, xmmword ptr [rbp - 320]
	vmulss xmm4, xmm4, dword ptr [rbp - 176]
	vdivss xmm4, xmm4, xmm8
	vmovss dword ptr [rbp - 64], xmm4
	call atan2_approx
	vmovaps xmm4, xmm0
	vmovss dword ptr [rbp - 168], xmm0
	vmovss xmm0, dword ptr [rbp - 64]
	vmovss xmm1, dword ptr [rbp - 112]
	vmovss xmm2, dword ptr [rbp - 160]
	mov esi, dword ptr [rbp - 288]
	lea r13, [rbp - 220]
	vmulss xmm3, xmm0, dword ptr [rip + int_24033c]
	vmovss xmm0, dword ptr [rbp - 144]
	mov rdi, r13
	call draw_sprite
	vmovss xmm0, dword ptr [rbp - 160]
	vmovss xmm1, dword ptr [rbp - 112]
	vmovss xmm3, dword ptr [rbp - 64]
	vmovss xmm4, dword ptr [rbp - 168]
	mov esi, dword ptr [rbp - 240]
	mov rdi, r13
	lea r13, [rbp - 560]
	vaddss xmm2, xmm0, dword ptr [rip + rewind_int_2406a4]
	vmovss xmm0, dword ptr [rbp - 144]
	call draw_sprite
	vmovaps xmm7, xmmword ptr [rbp - 208]
	vmovaps xmm6, xmmword ptr [rbp - 192]
.La4034:
	vmovss dword ptr [rbp + 4*r12 - 624], xmm6
	vmovss dword ptr [rbp + 4*r12 - 256], xmm7
.La4048:
	mov dword ptr [rbp + 4*r12 - 544], ebx
	inc r12
	jmp .La3e0f
.La4058:
	mov rax, qword ptr [rbp - 88]
	mov ecx, dword ptr [rbp - 296]
	cmp ecx, dword ptr [rax + 2456]
	je .La5696
	mov rax, qword ptr [rbp - 464]
	mov ecx, 302
	inc eax
	mov qword ptr [rbp - 464], rax
	mov eax, dword ptr [rbp - 296]
	inc eax
	cdq
	idiv ecx
	mov eax, dword ptr [rip + esp_box_style]
	mov dword ptr [rbp - 296], edx
	jmp .La3cc4
.La409f:
	mov r12d, r13d
.La40a2:
	mov rax, qword ptr [rbp - 128]
	mov ecx, 302
	add eax, r12d
	add eax, ecx
	cdq
	idiv ecx
	mov rcx, qword ptr [rbp - 320]
	movsxd rax, edx
	imul rax, rax, 80
	vmovaps xmm0, xmmword ptr [rcx + rax]
	mov r12b, byte ptr [rcx + rax + 52]
	lea r14, [rcx + rax]
	vmovaps xmmword ptr [rbp - 64], xmm0
	vmovaps xmm0, xmmword ptr [rcx + rax + 16]
.La40da:
	vmovaps xmmword ptr [rbp - 80], xmm0
.La40df:
	xor eax, eax
.La40e1:
	cmp rax, 3
	je .La4105
	vxorps xmm0, xmm0, xmm0
	test r12b, r12b
	jne .La40f7
	vmovss xmm0, dword ptr [r14 + 4*rax + 32]
.La40f7:
	vmovss dword ptr [rbp + 4*rax - 5808], xmm0
	inc rax
	jmp .La40e1
.La4105:
	mov eax, dword ptr [r14 + 52]
	mov dword ptr [rbp - 888], eax
	mov rcx, qword ptr [r14 + 44]
	mov qword ptr [rbp - 896], rcx
	cmp al, 2
	jne .La412d
	and qword ptr [rbp - 896], 0
	and dword ptr [rbp - 888], 0
.La412d:
	vmovaps xmm0, xmmword ptr [rbp - 64]
	vmovaps xmm1, xmmword ptr [rbp - 80]
	mov rbx, qword ptr [rbp - 88]
	lea rsi, [rbp - 416]
	lea rdx, [rbp - 896]
	lea rcx, [rbp - 5808]
	mov rdi, rbx
	call apply_rewind_history_entry
	mov rax, qword ptr [rip + rewind_effect_job_data]
	and dword ptr [rax + 2949132], 0
	push 1
	pop rdi
	call advance_aligned_offset
	cmp qword ptr [rip + rewind_history_data], 0
	mov rax, qword ptr [rbx + 8]
	mov qword ptr [rbp - 64], rax
	je .La4262
	mov rdi, qword ptr [rbp - 368]
	lea rsi, [rbp - 5808]
	call get_entity_coords_3d
	mov rbx, qword ptr [rbp - 64]
	mov rdi, rbx
	call unwind_history_to_time
	push 1
	pop rsi
	mov rdi, rbx
	call track_sound_slots_for_rewind
	xor ebx, ebx
	push 45
	pop r12
.La41b4:
	cmp rbx, 347904
	je .La4202
	mov r13, qword ptr [rip + rewind_history_data]
	cmp byte ptr [r13 + rbx + 42], 0
	je .La41e9
	lea r14, [r13 + rbx]
	mov rdi, r14
	call resolve_recorded_vehicle
	test rax, rax
	je .La41e9
	mov rdi, r14
	mov rsi, rax
	call retry_vehicle_damage_restore
.La41e9:
	mov eax, dword ptr [r13 + rbx + 32]
	cmp al, 45
	cmovae eax, r12d
	mov byte ptr [r13 + rbx + 32], al
	add rbx, 10872
	jmp .La41b4
.La4202:
	mov r14, qword ptr [rbp - 64]
	xor esi, esi
	xor edx, edx
	xor ebx, ebx
	mov rdi, r14
	call update_vehicle_damage_rewind
	push 1
	pop rsi
	lea rdx, [rbp - 5808]
	mov rdi, r14
	call replay_vehicle_records
	mov rax, qword ptr [rip + rewind_history_data]
	mov qword ptr [rax + 2044240], r14
.La4234:
	cmp rbx, 8
	je .La4256
	mov rcx, qword ptr [rax + 8*rbx + 1639672]
	cmp rcx, r14
	cmovae rcx, r14
	mov qword ptr [rax + 8*rbx + 1639672], rcx
	inc rbx
	jmp .La4234
.La4256:
	mov rax, qword ptr [rbp - 88]
	mov rax, qword ptr [rax + 8]
	mov qword ptr [rbp - 64], rax
.La4262:
	mov r13, qword ptr [rip + rewind_tracking_block]
	test r13, r13
	je .La4706
	cmp qword ptr [rip + camera_frame_data], 0
	je .La4706
	mov rsi, qword ptr [rbp - 64]
	mov rdi, r13
	call find_history_frame_at_time
	mov dword ptr [rbp - 128], eax
	test eax, eax
	js .La4706
	mov rsi, qword ptr [rbp - 368]
	mov rdx, qword ptr [rbp - 360]
	lea r14, [rbp - 5808]
	mov rdi, r14
	call capture_protected_entities
	mov rax, qword ptr [rbp - 64]
	mov qword ptr [r13 + 2424], rax
	mov eax, dword ptr [rbp - 128]
	mov qword ptr [rbp - 208], rax
	mov eax, dword ptr [r13 + 4*rax + 2016760]
	mov dword ptr [rbp - 160], eax
	push 3
	pop rdi
	lea rsi, [rbp - 256]
	call get_entity_pool_by_type
	mov r14, qword ptr [r14]
	mov edi, GAME_CODE_478880
	mov qword ptr [rbp - 144], rax
	mov rsi, r14
	call get_ped_component
	lea rdi, [r14 + 64]
	mov r12, rax
	call get_entity_position
	vmovlps qword ptr [rbp - 528], xmm0
	vextractps dword ptr [rbp - 520], xmm0, 2
	test r12, r12
	je .La435b
	add r12, 4184
	mov rdi, r12
	call read_pointer_safely
	test rax, rax
	je .La435b
	mov rdi, rax
	mov r12, rax
	call is_valid_pointer
	test eax, eax
	je .La435b
	add r12, 16
	push 71
	pop rsi
	push 1
	pop rdx
	mov ecx, dword ptr [rbp - 160]
	mov rdi, r12
	call clear_entries_newer_than
.La435b:
	mov esi, dword ptr [rbp - 160]
	mov rdi, r14
	call trim_ped_damage_history
	mov eax, dword ptr [rbp - 256]
	mov ebx, 1024
	lea rcx, [r13 + 2021112]
	mov qword ptr [rbp - 80], rcx
	cmp eax, ebx
	cmovb ebx, eax
	xor r12d, r12d
.La4387:
	cmp rbx, r12
	je .La4506
	mov rdi, qword ptr [rbp - 144]
	mov esi, r12d
	push 3
	pop rdx
	call get_typed_pool_entry
	and dword ptr [rbp - 560], 0
	test rax, rax
	je .La4453
	mov rdi, rax
	lea rsi, [rbp - 528]
	lea rdx, [rbp - 624]
	mov r14, rax
	call get_squared_distance_to_entity
	vmovss xmm1, dword ptr [rip + int_240b04]
	vucomiss xmm1, xmm0
	jbe .La4453
	mov rdi, r14
	call get_entity_population_type
	cmp al, 2
	ja .La4453
	mov rdi, r14
	lea rsi, [rbp - 5808]
	call is_ped_recordable
	test eax, eax
	je .La4453
	mov esi, dword ptr [rbp - 160]
	mov rdi, r14
	call trim_ped_damage_history
	mov ecx, dword ptr [r14 + 156]
	mov rax, qword ptr [rbp - 80]
	mov byte ptr [rbp - 192], 1
	mov dword ptr [rbp - 112], ecx
	cmp dword ptr [rax - 64], ecx
	jne .La443a
	mov rax, qword ptr [rbp - 80]
	mov rax, qword ptr [rax]
	test rax, rax
	je .La443a
	cmp rax, qword ptr [r13 + 2424]
	seta byte ptr [rbp - 192]
.La443a:
	mov edi, dword ptr [rbp - 112]
	call is_entity_still_tracked
	test eax, eax
	jne .La4453
	mov rdi, r14
	call get_model_fragment_data
	test rax, rax
	je .La4460
.La4453:
	add qword ptr [rbp - 80], 72
	inc r12
	jmp .La4387
.La4460:
	mov rdi, r14
	lea rsi, [rbp - 896]
	lea rdx, [rbp - 560]
	call get_entity_handle_limited
	test eax, eax
	je .La4453
	mov edi, dword ptr [rbp - 112]
	call find_ped_snapshot_entry
	test rax, rax
	je .La44ac
	cmp byte ptr [rbp - 192], 0
	je .La4453
	mov rdi, r14
	lea rsi, [rbp - 544]
	lea rdx, [rbp - 436]
	call get_ped_vehicle_seat
	test eax, eax
	jne .La4453
	jmp .La44c1
.La44ac:
	cmp byte ptr [rbp - 192], 0
	je .La4453
	mov rdi, r14
	call has_ped_task_207
	test eax, eax
	je .La4453
.La44c1:
	lea r14, [rbp - 896]
	mov edi, NATIVE_CLEAR_PED_TASKS_IMMEDIATELY
	mov rsi, r14
	push 4
	pop rdx
	xor ecx, ecx
	push 1
	pop r8
	xor r9d, r9d
	call call_native_int
	mov rdi, r14
	lea rsi, [rbp - 400]
	call reset_entity_motion
	mov esi, dword ptr [rbp - 112]
	mov rdi, r14
	call restore_ped_pose
	inc dword ptr [rip + rewind_int_2f602c]
	jmp .La4453
.La4506:
	push 1
	pop rsi
	mov rdi, r13
	call restore_rewind_special_states
	mov rsi, qword ptr [rbp - 64]
	lea r12, [r13 + 2960]
	push -12
	pop rbx
.La451f:
	test rbx, rbx
	je .La45ba
	mov ecx, dword ptr [rbp - 128]
	lea rax, [rbp - 220]
	lea edx, [rbx + 28]
	mov rdi, r13
	lea r8, [rbp - 912]
	lea r9, [rbp - 224]
	mov qword ptr [rsp], rax
	call find_history_blend_frames
	test eax, eax
	je .La45aa
	movsxd rax, dword ptr [rbp - 912]
	imul rdi, rax, 928
	cmp byte ptr [r12 + rdi + 27], 5
	jb .La45aa
	add rdi, r12
	lea rsi, [rbp - 5808]
	lea rdx, [rbp - 896]
	call resolve_tracked_entity
	test rax, rax
	je .La45aa
	mov rdi, rax
	mov r14, rax
	call get_entity_population_type
	cmp al, 2
	ja .La45aa
	mov rdi, r14
	lea rsi, [rbp - 896]
	xor edx, edx
	call reset_ped_tasks
	inc dword ptr [rip + rewind_int_2f5b3c]
.La45aa:
	mov rsi, qword ptr [rbp - 64]
	inc rbx
	add r12, 32
	jmp .La451f
.La45ba:
	mov ebx, 2094792
	mov r14d, 131071
.La45c5:
	cmp rbx, 2097352
	je .La4638
	mov edi, dword ptr [r13 + rbx]
	and edi, r14d
	call get_ped_by_pool_index
	mov rcx, qword ptr [r13 + rbx - 16]
	mov rdi, qword ptr [rbp - 64]
	cmp rcx, rdi
	seta dl
	test rax, rax
	setne sil
	and sil, dl
	cmp sil, 1
	jne .La4627
	mov edx, dword ptr [rax + 156]
	cmp edx, dword ptr [r13 + rbx]
	jne .La4627
	mov rdi, rax
	call get_entity_population_type
	cmp al, 2
	jbe .La461e
	mov rax, qword ptr [rbp - 64]
	mov qword ptr [r13 + rbx - 16], rax
	jmp .La4632
.La461e:
	mov rcx, qword ptr [r13 + rbx - 16]
	mov rdi, qword ptr [rbp - 64]
.La4627:
	cmp rcx, rdi
	jbe .La4632
	and dword ptr [r13 + rbx], 0
.La4632:
	add rbx, 40
	jmp .La45c5
.La4638:
	mov rbx, qword ptr [rbp - 64]
	mov eax, 2099136
.La4641:
	cmp rax, 2102208
	je .La4662
	xor ecx, ecx
	cmp qword ptr [r13 + rax - 8], rbx
	ja .La4657
	mov ecx, dword ptr [r13 + rax]
.La4657:
	mov dword ptr [r13 + rax], ecx
	add rax, 48
	jmp .La4641
.La4662:
	mov eax, dword ptr [r13 + 2432]
	mov r14d, dword ptr [rbp - 128]
	mov ecx, 302
	sub eax, r14d
	add eax, ecx
	cdq
	idiv ecx
	mov rcx, qword ptr [rbp - 208]
	mov eax, 50000
	sub dword ptr [r13 + 2436], edx
	mov dword ptr [r13 + 2432], r14d
	add rax, qword ptr [r13 + 8*rcx]
	mov qword ptr [r13 + 2416], rax
	and dword ptr [r13 + 2440], 0
	mov rdi, qword ptr [rbp - 368]
	add rdi, 64
	call get_entity_position
	push 64
	pop rcx
	mov rdi, r13
	mov rsi, rbx
	mov edx, r14d
	call remove_effects_after_time
	call clear_world_effects_for_rewind
	mov eax, dword ptr [GAME_EB99614]
	mov dword ptr [r13 + 2102272], eax
	mov rdi, qword ptr [rbp - 368]
	call get_ped_component_value_1a491f
	mov dword ptr [r13 + 2102276], eax
	push 1
	pop rsi
	mov rdi, r13
	call write_rewind_marker_values
	mov rax, qword ptr [rbp - 88]
	mov rax, qword ptr [rax + 8]
	mov qword ptr [rbp - 64], rax
.La4706:
	mov r10, qword ptr [rip + spawn_particle_data]
	test r10, r10
	je .La520f
	cmp dword ptr [r10 + 196624], 0
	je .La520f
	mov ecx, dword ptr [r10 + 196608]
	mov eax, dword ptr [r10 + 196612]
	mov r9, qword ptr [rbp - 64]
.La4736:
	cmp eax, ecx
	je .La4759
	lea edx, [rcx - 1]
	mov esi, edx
	and esi, 2047
	shl esi, 6
	cmp qword ptr [r10 + rsi], r9
	jbe .La475b
	mov dword ptr [r10 + 196608], edx
	mov ecx, edx
	jmp .La4736
.La4759:
	mov ecx, eax
.La475b:
	mov esi, dword ptr [r10 + 196616]
	xor edi, edi
	sub edi, dword ptr [r10 + 196620]
	lea rdx, [r10 + 131072]
	dec esi
.La4774:
	lea r8d, [rdi + rsi]
	cmp r8d, -1
	je .La47a1
	lea r8d, [rsi + 2048]
	and r8d, 2047
	shl r8d, 5
	cmp qword ptr [rdx + r8], r9
	jbe .La47a1
	mov dword ptr [r10 + 196616], esi
	dec esi
	jmp .La4774
.La47a1:
	add ecx, 2047
	neg eax
	mov edx, 8000000
.La47ae:
	lea esi, [rax + rcx]
	cmp esi, 2047
	je .La47eb
	mov esi, ecx
	and esi, 2047
	shl esi, 6
	mov rdi, qword ptr [r10 + rsi]
	add rdi, rdx
	cmp rdi, r9
	jbe .La47eb
	add rsi, r10
	mov rdi, qword ptr [rsi + 8]
	dec rdi
	cmp rdi, r9
	jb .La47e7
	mov qword ptr [rsi + 8], r9
	mov byte ptr [rsi + 60], 0
.La47e7:
	dec ecx
	jmp .La47ae
.La47eb:
	mov eax, dword ptr [r10 + 435616]
	mov esi, dword ptr [r10 + 435620]
	lea rdx, [r10 + 411040]
	mov qword ptr [rbp - 216], r10
	mov dword ptr [rbp - 160], eax
.La480d:
	mov edi, eax
	cmp esi, eax
	je .La482a
	lea eax, [rdi - 1]
	mov ecx, eax
	and ecx, 511
	imul rcx, rcx, 48
	cmp qword ptr [rdx + rcx], r9
	ja .La480d
	jmp .La482c
.La482a:
	mov edi, esi
.La482c:
	xor eax, eax
	cmp edi, esi
	mov r9d, edi
	mov qword ptr [rbp - 168], rdx
	mov dword ptr [rbp - 240], esi
	mov qword ptr [rbp - 176], rdi
	setne al
	xor r13d, r13d
	xor r8d, r8d
	sub r9d, eax
.La4853:
	cmp r9d, dword ptr [rbp - 160]
	je .La4a26
	mov eax, r9d
	mov r10d, 511
	lea ecx, [r9 - 1]
	and eax, r10d
	and ecx, r10d
	imul rax, rax, 48
	imul rcx, rcx, 48
	lea r14, [rdx + rax]
	mov eax, dword ptr [rdx + rax + 32]
	add rcx, rdx
	cmp r9d, edi
	cmovb rcx, r14
	cmp r9d, esi
	cmove rcx, r14
	mov qword ptr [rbp - 128], rcx
	test eax, eax
	je .La4a1e
	mov ecx, r8d
	mov qword ptr [rbp - 144], r13
	lea rdx, [r14 + 16]
	lea r13, [rbp - 5792]
	xor ebx, ebx
	mov dword ptr [rbp - 192], eax
	mov qword ptr [rbp - 112], r9
	mov dword ptr [rbp - 80], r8d
	sar ecx, 31
	mov qword ptr [rbp - 208], rdx
	andn r12d, ecx, r8d
.La48d4:
	cmp r12, rbx
	je .La48fb
	mov rdi, r13
	lea rsi, [r14 + 16]
	push 16
	pop rdx
	vzeroupper
	call memcmp
	test eax, eax
	je .La48f8
	inc rbx
	add r13, 48
	jmp .La48d4
.La48f8:
	mov r12d, ebx
.La48fb:
	mov r8d, dword ptr [rbp - 80]
	mov r13, qword ptr [rbp - 144]
	cmp r12d, r8d
	setne al
	cmp r8d, 12
	setge cl
	or cl, al
	jne .La493e
	vmovups ymm0, ymmword ptr [r14]
	vmovups ymm1, ymmword ptr [r14 + 16]
	movsxd rax, r8d
	inc r8d
	imul rax, rax, 48
	vmovups ymmword ptr [rbp + rax - 5792], ymm1
	vmovups ymmword ptr [rbp + rax - 5808], ymm0
.La493e:
	mov eax, r13d
	lea rcx, [rbp - 896]
	sar eax, 31
	andn ebx, eax, r13d
	xor eax, eax
.La4952:
	cmp rbx, rax
	je .La496a
	mov edx, dword ptr [rcx]
	cmp edx, dword ptr [r14 + 36]
	je .La4968
	inc rax
	add rcx, 16
	jmp .La4952
.La4968:
	mov ebx, eax
.La496a:
	cmp ebx, 12
	je .La4a06
	mov eax, dword ptr [r14 + 36]
	cmp ebx, r13d
	jne .La49ad
	mov edx, dword ptr [rbp - 192]
	movsxd rcx, r13d
	inc r13d
	shl rcx, 4
	mov dword ptr [rbp + rcx - 896], eax
	mov dword ptr [rbp + rcx - 892], edx
	mov edx, dword ptr [r14 + 44]
	mov dword ptr [rbp + rcx - 888], edx
	and dword ptr [rbp + rcx - 884], 0
.La49ad:
	mov rdi, qword ptr [rbp - 128]
	cmp dword ptr [rdi + 36], eax
	jne .La4a06
	mov r12d, dword ptr [rdi + 40]
	sub r12d, dword ptr [r14 + 40]
	mov dword ptr [rbp - 80], r8d
	jle .La49ec
	mov rsi, qword ptr [rbp - 208]
	add rdi, 16
	push 16
	pop rdx
	vzeroupper
	call memcmp
	test eax, eax
	jne .La49ec
	mov eax, ebx
	shl rax, 4
	add dword ptr [rbp + rax - 884], r12d
.La49ec:
	mov rdx, qword ptr [rbp - 168]
	mov esi, dword ptr [rbp - 240]
	mov rdi, qword ptr [rbp - 176]
	mov r8d, dword ptr [rbp - 80]
	jmp .La4a1a
.La4a06:
	mov rdx, qword ptr [rbp - 168]
	mov esi, dword ptr [rbp - 240]
	mov rdi, qword ptr [rbp - 176]
.La4a1a:
	mov r9, qword ptr [rbp - 112]
.La4a1e:
	inc r9d
	jmp .La4853
.La4a26:
	mov rbx, qword ptr [rbp - 216]
	mov ecx, 336
	xor eax, eax
	mov qword ptr [rbp - 144], r13
	mov r14d, r8d
	mov dword ptr [rbx + 435616], edi
	lea rdi, [rbx + 435624]
	rep stosb byte ptr es:[rdi], al
	lea rdi, [rbp - 400]
	vzeroupper
	call is_game_busy_or_paused
	mov rcx, rbx
	test eax, eax
	jne .La4c66
	mov eax, r14d
	xor r12d, r12d
	sar eax, 31
	andn eax, eax, r14d
	lea r14, [rbp - 5792]
	imul rbx, rax, 28
.La4a80:
	cmp rbx, r12
	je .La4b25
	mov edi, dword ptr [r14 + 16]
	call is_current_weather_flagged
	test eax, eax
	je .La4aa0
.La4a96:
	add r14, 48
	add r12, 28
	jmp .La4a80
.La4aa0:
	lea rdi, [rbp - 400]
	mov rsi, r14
	lea rdx, [rbp - 528]
	call query_position_native_bool
	test eax, eax
	je .La4a96
	mov r13d, dword ptr [r14 + 24]
	cmp dword ptr [rbp - 528], r13d
	je .La4a96
	mov edx, dword ptr [r14 + 20]
	lea rdi, [rbp - 400]
	mov rsi, r14
	mov ecx, r13d
	mov dword ptr [rbp - 80], edx
	call get_indexed_native_point
	test eax, eax
	jne .La4a96
	vmovaps xmm0, xmmword ptr [r14]
	sub r13d, dword ptr [rbp - 528]
	mov rax, qword ptr [rbp - 216]
	mov ecx, dword ptr [rbp - 80]
	vmovups xmmword ptr [rax + r12 + 435624], xmm0
	mov dword ptr [rax + r12 + 435640], ecx
	mov dword ptr [rax + r12 + 435644], r13d
	mov dword ptr [rax + r12 + 435648], 60
	jmp .La4a96
.La4b25:
	mov rcx, qword ptr [rbp - 144]
	mov eax, ecx
	sar eax, 31
	andn eax, eax, ecx
	mov qword ptr [rbp - 160], rax
	xor eax, eax
.La4b3f:
	lea rdi, [rbp - 400]
	cmp rax, qword ptr [rbp - 160]
	je .La4c5f
	mov qword ptr [rbp - 80], rax
	shl rax, 4
	lea rbx, [rbp + rax - 896]
	mov esi, dword ptr [rbx]
	mov qword ptr [rbp - 144], rsi
	call get_native_point_count
	mov r14d, dword ptr [rbx + 4]
	mov dword ptr [rbp - 128], eax
	mov edi, r14d
	call is_current_weather_flagged
	test eax, eax
	je .La4c0d
	mov rdx, qword ptr [rbp - 64]
	mov qword ptr [rbp - 112], rbx
	xor r13d, r13d
	xor ebx, ebx
.La4b95:
	cmp rbx, 117696
	je .La4c07
	mov rax, qword ptr [rip + spawn_particle_data]
	xor ecx, ecx
	cmp dword ptr [rax + rbx + 255516], 0
	je .La4bfb
	cmp byte ptr [rax + rbx + 255524], 0
	je .La4bfb
	cmp byte ptr [rax + rbx + 255525], 0
	je .La4bfb
	cmp dword ptr [rax + rbx + 255504], r14d
	jne .La4bfb
	cmp qword ptr [rax + rbx + 255432], rdx
	jbe .La4bfb
	mov r12d, dword ptr [rax + rbx + 255500]
	mov edi, GAME_E0DBCB0
	call read_game_global_pointer
	xor ecx, ecx
	cmp r12d, dword ptr [rax + 156]
	mov rdx, qword ptr [rbp - 64]
	sete cl
.La4bfb:
	add r13d, ecx
	add rbx, 4904
	jmp .La4b95
.La4c07:
	mov rbx, qword ptr [rbp - 112]
	jmp .La4c11
.La4c0d:
	mov r13d, dword ptr [rbx + 12]
.La4c11:
	mov ecx, dword ptr [rbp - 128]
	mov eax, dword ptr [rbx + 8]
	add r13d, ecx
	cmp r13d, eax
	cmovge r13d, eax
	test ecx, ecx
	js .La4c53
	mov ebx, r13d
	sub ebx, ecx
	jle .La4c53
	mov r8d, r13d
	mov edi, NATIVE_SET_PED_AMMO_BY_TYPE
	lea rsi, [rbp - 400]
	push 5
	pop rdx
	mov rcx, qword ptr [rbp - 144]
	xor r9d, r9d
	call call_native_int
	add dword ptr [rip + rewind_int_2f6034], ebx
.La4c53:
	mov rax, qword ptr [rbp - 80]
	inc rax
	jmp .La4b3f
.La4c5f:
	mov rcx, qword ptr [rip + spawn_particle_data]
.La4c66:
	cmp dword ptr [rcx + 375696], 0
	mov rsi, qword ptr [rbp - 64]
	je .La51df
	xor ebx, ebx
.La4c79:
	cmp rbx, 24
	je .La510f
	mov rax, qword ptr [rip + spawn_particle_data]
	imul rcx, rbx, 4904
	cmp dword ptr [rax + rcx + 255516], 0
	je .La4ce3
	lea r13, [rax + rcx + 255432]
	mov rdi, r13
	call resolve_effect_resource
	mov rdi, r13
	mov r14, rax
	call resolve_effect_entity
	mov rsi, qword ptr [rbp - 64]
	mov r12, qword ptr [r13]
	cmp r12, rsi
	jbe .La4ce8
	test r14, r14
	je .La4cd4
	cmp byte ptr [r13 + 95], 0
	je .La4cd4
	and qword ptr [r14 + 32], -9
.La4cd4:
	and dword ptr [r13 + 84], 0
	and qword ptr [r13 + 56], 0
	mov byte ptr [r13 + 97], 0
.La4ce3:
	inc rbx
	jmp .La4c79
.La4ce8:
	mov rdi, r13
	lea rdx, [rbp - 528]
	lea rcx, [rbp - 896]
	lea r8, [rbp - 624]
	mov qword ptr [rbp - 128], rbx
	mov qword ptr [rbp - 80], r14
	mov qword ptr [rbp - 112], rax
	mov ebx, 200
	mov r14, rsi
	call sample_motion_history
	mov eax, dword ptr [r13 + 84]
	xor edx, edx
	mov rsi, r14
	mov rdi, r13
	dec eax
	div ebx
	imul rax, rdx, 24
	mov r14, qword ptr [rbp - 80]
	mov ebx, dword ptr [r13 + rax + 100]
	call get_effect_elapsed_seconds
	test r14, r14
	je .La4e16
	cmp byte ptr [r13 + 95], 0
	mov r9, qword ptr [rbp - 64]
	je .La5097
	add r12, rbx
	vmovss dword ptr [rbp - 144], xmm0
	mov eax, GAME_CODE_5480960
	cmp r9, r12
	setb bl
	and qword ptr [r14 + 32], -9
	mov edi, dword ptr [r13 + 64]
	call rax
	lea rdi, [rbp - 624]
	mov r14, rax
	call get_vector_length
	test r14, r14
	setne al
	vucomiss xmm0, dword ptr [rip + int_23fd10]
	seta cl
	and cl, al
	and cl, bl
	cmp cl, 1
	jne .La4dbe
	xor eax, eax
.La4d9f:
	cmp rax, 3
	je .La4dbe
	vmovss xmm1, dword ptr [rbp + 4*rax - 624]
	vdivss xmm1, xmm1, xmm0
	vmovss dword ptr [r14 + 4*rax + 32], xmm1
	inc rax
	jmp .La4d9f
.La4dbe:
	vmovss xmm0, dword ptr [rbp - 144]
	mov r9, qword ptr [rbp - 64]
	mov rax, qword ptr [rbp - 80]
	cmp r9, r12
	jae .La5097
	mov rdi, qword ptr [rax + 8]
	lea rbx, [rbp - 5808]
	mov rsi, rbx
	and rdi, -16
	call get_entity_script_handle
	vmovss xmm0, dword ptr [rbp - 624]
	vmovss xmm1, dword ptr [rbp - 620]
	vmovss xmm2, dword ptr [rbp - 616]
	mov rdi, rbx
	push 1
	pop rsi
	call set_entity_velocity
	jmp .La508b
.La4e16:
	mov r9, qword ptr [rbp - 64]
	cmp qword ptr [r13 + 8], r9
	jbe .La5097
	cmp qword ptr [rbp - 112], 0
	vmovss dword ptr [rbp - 144], xmm0
	je .La5086
	mov rbx, qword ptr [rbp - 112]
	lea rdi, [rbp - 624]
	mov qword ptr [rbp - 256], rbx
	call get_vector_length
	mov edi, dword ptr [r13 + 68]
	mov rsi, qword ptr [r13 + 24]
	vmovaps xmmword ptr [rbp - 80], xmm0
	call resolve_ped_handle
	mov rdi, qword ptr [rbx + 56]
	mov r12, rax
	call is_valid_pointer
	test eax, eax
	je .La5086
	cmp dword ptr [r13 + 80], 0
	je .La5086
	vmovaps xmm0, xmmword ptr [rbp - 80]
	vucomiss xmm0, dword ptr [rip + int_240138]
	vmovaps xmm0, xmmword ptr [rip + block_241290]
	vmovaps xmmword ptr [rbp - 160], xmm0
	jbe .La4eda
	vmovss xmm0, dword ptr [rbp - 624]
	vmovaps xmm3, xmmword ptr [rbp - 80]
	vmovsd xmm1, qword ptr [rbp - 620]
	vxorps xmm2, xmm2, xmm2
	vdivss xmm0, xmm0, xmm3
	vbroadcastss xmm3, xmm3
	vdivps xmm1, xmm1, xmm3
	vmovss xmm0, xmm2, xmm0
	vshufps xmm0, xmm0, xmm1, 76
	vshufps xmm0, xmm0, xmm0, 120
	vmovaps xmmword ptr [rbp - 160], xmm0
.La4eda:
	mov r14, qword ptr [rbp - 112]
	lea rbx, [rbp - 5808]
	mov rsi, rbx
	mov rdi, r14
	call get_entity_script_handle
	mov edi, NATIVE_FREEZE_ENTITY_POSITION
	mov rsi, rbx
	push 3
	pop rdx
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	mov rdi, r14
	lea rsi, [rbp - 528]
	lea rdx, [rbp - 896]
	call refresh_entity_physics_pose
	mov edi, GAME_EAB6F10
	mov eax, GAME_CODE_401050
	call rax
	vmovss xmm0, dword ptr [r13 + 44]
	vmovss xmm1, dword ptr [r13 + 48]
	mov esi, dword ptr [r13 + 80]
	mov edx, dword ptr [r13 + 72]
	mov ecx, dword ptr [r13 + 76]
	and dword ptr [rsp], 0
	lea rdi, [rbp - 256]
	mov r8, r12
	xor r9d, r9d
	mov eax, GAME_CODE_23D50E0
	call rax
	mov rax, qword ptr [rbp - 256]
	mov r14d, 0
	test rax, rax
	je .La5020
	mov edi, dword ptr [rax + 156]
	mov eax, GAME_CODE_C68B50
	call rax
	test rax, rax
	je .La4fd5
	mov rcx, qword ptr [rbp - 256]
	mov r14, rax
	mov eax, GAME_CODE_5480960
	mov edi, dword ptr [rcx + 156]
	call rax
	test rax, rax
	je .La4fda
	vxorps xmm0, xmm0, xmm0
	mov rdi, rax
	vmovups xmmword ptr [rsp], xmm0
	vmovaps xmm0, xmmword ptr [rbp - 160]
	vmovss xmm1, dword ptr [rbp - 144]
	vmovaps xmm2, xmmword ptr [rbp - 80]
	push 1
	pop rdx
	mov esi, edx
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	mov eax, GAME_CODE_4453040
	call rax
	jmp .La5020
.La4fd5:
	xor r14d, r14d
	jmp .La5020
.La4fda:
	vmovaps xmm0, xmmword ptr [rbp - 160]
	vmovss xmm1, dword ptr [rbp - 144]
	vmovaps xmm2, xmmword ptr [rbp - 80]
	and dword ptr [rsp + 32], 0
	and qword ptr [rsp + 24], 0
	and dword ptr [rsp + 16], 0
	and qword ptr [rsp + 8], 0
	and dword ptr [rsp], 0
	mov rdi, r14
	xor esi, esi
	push 1
	pop rcx
	mov edx, ecx
	xor r8d, r8d
	xor r9d, r9d
	mov eax, GAME_CODE_4453430
	call rax
.La5020:
	mov edi, GAME_EAB6F10
	mov eax, GAME_CODE_401000
	call rax
	test r14, r14
	je .La5086
	mov edi, NATIVE_SET_ENTITY_COLLISION
	lea rsi, [rbp - 5808]
	push 5
	pop rdx
	push 1
	pop rcx
	mov r8, rcx
	xor r9d, r9d
	call call_native_int
	inc dword ptr [rip + rewind_int_2f6038]
	lea rcx, [rip + effect_entity_slots]
	movsx rax, byte ptr [r13 + 97]
	imul rax, rax, 24
	mov byte ptr [rax + rcx - 4], 0
	mov qword ptr [r13 + 56], r14
	mov rax, qword ptr [r14 + 8]
	and rax, -16
	mov eax, dword ptr [rax + 156]
	mov dword ptr [r13 + 64], eax
	and qword ptr [r13 + 8], 0
	jmp .La508b
.La5086:
	and dword ptr [r13 + 84], 0
.La508b:
	vmovss xmm0, dword ptr [rbp - 144]
	mov r9, qword ptr [rbp - 64]
.La5097:
	and word ptr [r13 + 95], 0
	mov byte ptr [r13 + 97], 0
	vmovss dword ptr [r13 + 40], xmm0
	mov qword ptr [r13 + 32], r9
	mov rbx, qword ptr [rbp - 128]
	lea rsi, [r13 + 100]
	mov r10d, 200
	mov edi, dword ptr [r13 + 84]
	lea ecx, [rdi - 1]
.La50c1:
	mov eax, ecx
	xor edx, edx
	mov r8d, 200
	div r10d
	cmp edi, r10d
	lea edx, [rcx + 1]
	cmovb r8d, edi
	neg r8d
	lea r8d, [rcx + r8 + 2]
	cmp edx, r8d
	jbe .La4ce3
	imul eax, eax, 4294967096
	add eax, ecx
	imul rax, rax, 24
	mov eax, dword ptr [rsi + rax]
	add rax, qword ptr [r13]
	cmp rax, r9
	jbe .La4ce3
	mov dword ptr [r13 + 84], ecx
	dec ecx
	dec edi
	jmp .La50c1
.La510f:
	xor edi, edi
	xor r14d, r14d
	call release_finished_effect_entities
	push 1
	pop rsi
	mov rdi, qword ptr [rbp - 64]
	call refresh_tracked_drawables
	mov r12, qword ptr [rip + spawn_particle_data]
	mov rsi, qword ptr [rbp - 64]
	lea rbx, [r12 + 378264]
	mov dword ptr [r12 + 411032], 64
.La5144:
	cmp r14, 2048
	je .La5172
	cmp qword ptr [rbx], rsi
	jbe .La5169
	mov edi, r14d
	call get_resource_slot_index
	mov rsi, qword ptr [rbp - 64]
	test eax, eax
	je .La5169
	mov dword ptr [rbx + 8], eax
	or qword ptr [rbx], -1
.La5169:
	inc r14
	add rbx, 16
	jmp .La5144
.La5172:
	mov ecx, dword ptr [r12 + 375688]
	lea rax, [r12 + 373128]
	vxorps xmm0, xmm0, xmm0
	dec ecx
.La5188:
	cmp ecx, -1
	je .La51bd
	lea edx, [rcx + 64]
	and edx, 63
	imul rdx, rdx, 40
	cmp qword ptr [rax + rdx], rsi
	jbe .La51bd
	mov edx, ecx
	mov dword ptr [r12 + 375688], ecx
	dec ecx
	and edx, 63
	imul rdx, rdx, 40
	and qword ptr [rax + rdx + 32], 0
	vmovups ymmword ptr [rax + rdx], ymm0
	jmp .La5188
.La51bd:
	xor eax, eax
.La51bf:
	cmp rax, 2048
	je .La51df
	cmp qword ptr [r12 + rax + 376216], rsi
	jbe .La51d9
	mov qword ptr [r12 + rax + 376216], rsi
.La51d9:
	add rax, 16
	jmp .La51bf
.La51df:
	mov eax, dword ptr [GAME_DB00108]
	mov rdi, qword ptr [rbp - 216]
	mov dword ptr [rdi + 196628], eax
	mov eax, dword ptr [GAME_D578298]
	mov dword ptr [rdi + 196632], eax
	mov qword ptr [rdi + 196640], rsi
	vzeroupper
	call begin_particle_frame
.La520f:
	mov rcx, qword ptr [rbp - 88]
	vmovss xmm0, dword ptr [rip + int_240138]
	xor eax, eax
	mov rbx, qword ptr [rbp - 320]
	vucomiss xmm0, dword ptr [rcx + 2476]
	setbe al
	movsxd rax, dword ptr [rcx + 4*rax + 2468]
	imul rax, rax, 80
	mov ecx, dword ptr [rbx + rax + 60]
	lea r14, [rbx + rax]
	lea eax, [rcx - 1]
	cmp eax, 9999
	ja .La52f1
	imul rax, qword ptr [rbp - 288], 80
	cmp ecx, dword ptr [rbx + rax + 60]
	je .La52f1
	cmp dword ptr [rip + is_player_control_blocked], 0
	jne .La52f1
	cmp dword ptr [rip + is_invisibility_enabled], 0
	jne .La52f1
	lea rdi, [rbp - 400]
	add rbx, rax
	call clear_ped_tasks
	mov ecx, dword ptr [rbx + 60]
	cmp eax, ecx
	setne al
	test ecx, ecx
	setle cl
	or cl, al
	jne .La52f1
	mov rdi, qword ptr [rbp - 368]
	call is_ped_safe_to_use
	test eax, eax
	je .La52f1
	mov rdi, qword ptr [rbp - 368]
	push 77
	pop rsi
	call get_entity_component_data
	test rax, rax
	je .La52f1
	vmovaps xmm0, xmmword ptr [rbp - 400]
	lea rsi, [rbp - 5808]
	vmovaps xmmword ptr [rsi], xmm0
	vxorps xmm0, xmm0, xmm0
	mov eax, dword ptr [r14 + 60]
	mov qword ptr [rsi + 16], rax
	vmovups ymmword ptr [rsi + 24], ymm0
	push 7
	pop rdx
	mov edi, NATIVE_SET_ENTITY_HEALTH
	vzeroupper
	call call_native_no_result_buffer
.La52f1:
	call is_wanted_level_held
	test eax, eax
	jne .La5789
	cmp dword ptr [rip + int_2ea878], 0
	jne .La5789
	lea rdi, [rbp - 400]
	call get_entity_recording_id
	mov esi, dword ptr [r14 + 64]
	cmp eax, esi
	je .La5789
	lea rdi, [rbp - 400]
	test esi, esi
	jle .La5784
	call apply_chosen_wanted_level
	jmp .La5789
.La533c:
	lea rbx, [rbp - 400]
	mov rdi, rbx
	call get_vehicle_ped_is_in
	mov rdi, rbx
	mov dword ptr [r14 + 56], eax
	call clear_ped_tasks
	mov rdi, rbx
	mov dword ptr [r14 + 60], eax
	call get_entity_recording_id
	mov dword ptr [r14 + 64], eax
	xor eax, eax
.La5369:
	mov byte ptr [r14 + 68], al
	mov r14, qword ptr [rbp - 368]
	lea rdi, [r14 + 64]
	call get_entity_position
	mov r15, qword ptr [rip + camera_frame_data]
	mov edx, dword ptr [rbp - 64]
	vmovlps qword ptr [rbp - 528], xmm0
	vextractps dword ptr [rbp - 520], xmm0, 2
	test r15, r15
	mov ebx, edx
	sete al
	cmp edx, 302
	setae cl
	or cl, al
	jne .La53ce
	mov rdi, r14
	call is_valid_pointer
	test eax, eax
	je .La53ce
	mov rax, qword ptr [rip + game_world_state]
	cmp byte ptr [rax + 10402], 0
	je .La5716
.La53ce:
	call release_rewind_camera
.La53d3:
	cmp dword ptr [rbp - 64], 302
	mov r14, qword ptr [rip + rewind_vehicle_list]
	setae al
	test r14, r14
	sete cl
	or cl, al
	jne .La54fb
	imul rbx, rbx, 4432
	mov ecx, dword ptr [rbp - 64]
	and dword ptr [r14 + rbx + 12], 0
	and dword ptr [r14 + rbx], 0
	mov eax, dword ptr [r14 + 1347328]
	inc eax
	sub ecx, 1
	mov dword ptr [r14 + 1347328], eax
	mov dword ptr [r14 + rbx + 4], eax
	mov eax, 301
	cmovae eax, ecx
	imul rax, rax, 4432
	mov eax, dword ptr [r14 + rax + 4]
	mov dword ptr [r14 + rbx + 8], eax
	xor eax, eax
	cmp dword ptr [rip + player_state_flags], eax
	jne .La54fb
	lea rdi, [rbp - 400]
	call get_entity_from_handle
	test rax, rax
	je .La54fb
	lea rdi, [rbp - 400]
	add r14, rbx
	call get_entity_from_handle
	lea rdi, [rbp - 384]
	mov r12, rax
	call get_entity_from_handle
	lea r15, [rbp - 5808]
	mov rsi, r12
	mov rdx, rax
	mov rdi, r15
	call capture_protected_entities
	mov rdi, qword ptr [r15 + 24]
	call remember_recent_vehicle
	mov rdi, qword ptr [r15 + 8]
	call remember_recent_vehicle
	push 2
	pop rdi
	push 16
	pop rsi
	vmovss xmm0, dword ptr [rip + int_2407fc]
	lea r12, [rbp - 528]
	mov rcx, r15
	mov r8, r14
	mov rdx, r12
	call collect_entities_to_record
	push 3
	pop rdi
	push 24
	pop rsi
	vmovss xmm0, dword ptr [rip + int_23ff84]
	mov rdx, r12
	mov rcx, r15
	mov r8, r14
	call collect_entities_to_record
	push 4
	pop rdi
	push 8
	pop rsi
	vmovss xmm0, dword ptr [rip + int_23fd74]
	mov rdx, r12
	mov rcx, r15
	mov r8, r14
	call collect_entities_to_record
.La54fb:
	mov rdi, qword ptr [rbp - 88]
	mov eax, dword ptr [rdi + 2460]
	mov dword ptr [rip + rewind_position_value], eax
	call get_rewind_history_length
	mov ecx, 1000
	xor edx, edx
	div ecx
	mov dword ptr [rip + rewind_history_seconds], eax
	movzx eax, byte ptr [rbp - 344]
	mov dword ptr [rip + rewind_entity_flag_byte], eax
.La552c:
	mov rbx, qword ptr [rip + rewind_effect_job_data]
	mov edi, GAME_EBBB860
	call read_game_global_pointer
	cmp dword ptr [rip + rewind_int_2cb744], 0
	mov r14, rax
	setne al
	test r14, r14
	setne cl
	and cl, al
	cmp cl, 1
	jne .La5644
	cmp qword ptr [r14], GAME_A795D20
	jne .La5644
	mov eax, dword ptr [rip + rewind_effect_job_state]
	cmp eax, 2
	jne .La5593
	cmp r14, qword ptr [rbx + 2949120]
	jne .La5589
	lea rax, [rip + rewind_pointer_2cb748]
	cmp qword ptr [r14 + 8], rax
	je .La5593
.La5589:
	mov dword ptr [rip + rewind_effect_job_state], 0
.La5593:
	cmp dword ptr [rip + rewind_effect_job_state], 0
	jne .La55a7
	cmp qword ptr [r14 + 8], 0
	je .La57cc
.La55a7:
	mov eax, dword ptr [rip + rewind_effect_job_state]
	cmp eax, 1
	jne .La565b
	mov eax, dword ptr [r14 + 5448]
	sub eax, dword ptr [rbx + 2949128]
	cmp eax, 3
	jb .La565b
	and dword ptr [rbx + 2949148], 0
	and qword ptr [rbx + 2949140], 0
	mov qword ptr [rbx + 2949156], 2
	mov dword ptr [rip + rewind_effect_job_state], 2
	push 1
	pop rdi
	call advance_aligned_offset
	lea rax, [rip + rewind_pointer_2cb748]
	xchg qword ptr [r14 + 8], rax
	mov eax, dword ptr [rip + rewind_int_2f5d8c]
	lea ecx, [rax + 1]
	mov dword ptr [rip + rewind_int_2f5d8c], ecx
	test eax, eax
	jne .La57f3
	mov esi, dword ptr [GAME_AEE9814]
	movsx edx, word ptr [GAME_EBA7DC2]
	movsx ecx, word ptr [GAME_EBA7DC8]
	lea rdi, [rip + aRewindSoundLis]
	xor eax, eax
	call write_log_line
	jmp .La57f3
.La5644:
	cmp dword ptr [rip + rewind_effect_job_state], 0
	je .La57fb
	call finish_pending_effect_job
	jmp .La57fb
.La565b:
	cmp dword ptr [rip + rewind_effect_job_state], 0
	jne .La57f3
	mov eax, dword ptr [rip + rewind_int_2f5d8c]
	lea ecx, [rax + 1]
	mov dword ptr [rip + rewind_int_2f5d8c], ecx
	test eax, eax
	jne .La57f3
	mov rsi, qword ptr [r14 + 8]
	lea rdi, [rip + aRewindSoundOff]
	xor eax, eax
	call write_log_line
	jmp .La57f3
.La5696:
	vmovss xmm0, dword ptr [rbp - 424]
	mov eax, dword ptr [rbp - 672]
	mov esi, dword ptr [rbp - 432]
	mov rdx, qword ptr [rbp - 896]
	mov ecx, dword ptr [rbp - 888]
	mov dword ptr [rip + esp_box_style], eax
	mov dword ptr [rip + selection_box_color_index], esi
	mov qword ptr [rip + box_world_position_xy], rdx
	mov dword ptr [rip + box_world_position_z], ecx
	vmovss dword ptr [rip + projected_point_depth], xmm0
.La56d8:
	mov rcx, qword ptr [rbp - 88]
	xor edx, edx
	movsxd rax, dword ptr [rcx + 2456]
	mov rax, qword ptr [rcx + 8*rax + 40]
	sub rax, qword ptr [rcx + 32]
	mov ecx, 1000
	div rcx
	mov dword ptr [rip + rewind_elapsed_ms], eax
	mov eax, dword ptr [rip + rewind_history_seconds]
	shl eax, 16
	or eax, dword ptr [rip + rewind_elapsed_ms]
	mov dword ptr [rip + rewind_status_packed], eax
	jmp .La57bb
.La5716:
	mov eax, dword ptr [r15 + 4*rbx]
	vxorps xmm0, xmm0, xmm0
	lea rdi, [rbp - 5808]
	lea ecx, [rax + 1]
	cmp ecx, 1
	adc eax, 1
	mov dword ptr [r15 + 4*rbx], eax
	mov ecx, dword ptr [r14 + 156]
	vmovups ymmword ptr [rdi + 120], ymm0
	vmovups ymmword ptr [rdi + 100], ymm0
	vmovups ymmword ptr [rdi + 68], ymm0
	vmovups ymmword ptr [rdi + 36], ymm0
	mov edx, dword ptr [GAME_EB99614]
	mov dword ptr [rdi], 1
	mov dword ptr [rdi + 4], ecx
	mov dword ptr [rdi + 8], edx
	mov edx, dword ptr [rbp - 64]
	mov dword ptr [rdi + 12], eax
	and dword ptr [rdi + 16], 0
	mov dword ptr [rdi + 20], edx
	mov dword ptr [rdi + 24], edx
	and dword ptr [rdi + 28], 0
	mov dword ptr [rdi + 32], ecx
	vzeroupper
	call publish_camera_override
	jmp .La53d3
.La5784:
	call clear_wanted_level_completely
.La5789:
	mov rbx, qword ptr [rbp - 88]
	mov esi, r15d
	mov rdi, rbx
	call end_rewind
	mov eax, dword ptr [rbx + 2460]
	mov rdi, rbx
	mov dword ptr [rip + rewind_position_value], eax
	call get_rewind_history_length
	mov ecx, 1000
	xor edx, edx
	div ecx
	mov dword ptr [rip + rewind_history_seconds], eax
.La57bb:
	mov eax, dword ptr [rip + menu_frame_counter]
	mov dword ptr [rip + rewind_last_active_frame], eax
	jmp .La08c4
.La57cc:
	mov qword ptr [rbx + 2949120], r14
	mov eax, dword ptr [r14 + 5448]
	mov dword ptr [rbx + 2949128], eax
	mov al, 1
	xchg byte ptr [r14 + 249107], al
	mov dword ptr [rip + rewind_effect_job_state], 1
.La57f3:
	push 1
	pop rdi
	call advance_aligned_offset
.La57fb:
	mov rax, qword ptr [rbp - 88]
	mov rcx, qword ptr [rip + spawn_particle_data]
	mov rax, qword ptr [rax + 8]
	mov qword ptr [rbp - 176], rcx
	mov qword ptr [rbp - 192], rax
	test rcx, rcx
	je .La6bc6
	mov eax, dword ptr [GAME_DB00108]
	mov dword ptr [rbp - 424], eax
	mov eax, dword ptr [GAME_D578298]
	mov dword ptr [rbp - 564], eax
	mov eax, dword ptr [GAME_DB406E0]
	mov ecx, dword ptr [GAME_DB416F0]
	mov rdx, qword ptr [rbp - 176]
	cmp dword ptr [rdx + 196624], 0
	mov dword ptr [rbp - 80], ecx
	jne .La5893
	mov rdx, qword ptr [rbp - 176]
	mov ecx, dword ptr [rbp - 424]
	mov edi, dword ptr [rbp - 564]
	mov rsi, qword ptr [rbp - 192]
	mov dword ptr [rdx + 196624], 1
	mov dword ptr [rdx + 196628], ecx
	mov dword ptr [rdx + 196632], edi
	mov qword ptr [rdx + 196640], rsi
.La5893:
	mov ecx, eax
	mov r12d, dword ptr [rbp - 424]
	sar ecx, 31
	andn eax, ecx, eax
	mov rcx, qword ptr [rbp - 144]
	cmp eax, 100
	cmovl ecx, eax
	mov qword ptr [rbp - 144], rcx
	xor ecx, ecx
.La58ba:
	cmp rcx, qword ptr [rbp - 144]
	je .La5aae
	mov eax, GAME_DB403C0
	mov qword ptr [rbp - 64], rcx
	mov r15, qword ptr [rax + 8*rcx]
	mov rdi, r15
	call is_valid_pointer
	test eax, eax
	je .La5aa2
	xor r13d, r13d
.La58e7:
	mov eax, dword ptr [r15 + 496]
	cmp r13, rax
	jae .La5aa2
	cmp r13, 16
	jae .La5aa2
	mov r14, qword ptr [r15 + 8*r13 + 368]
	mov rdi, r14
	call is_valid_pointer
	mov ecx, r12d
	test eax, eax
	je .La591f
	mov ecx, dword ptr [r14 + 184]
.La591f:
	mov r8, qword ptr [rbp - 176]
	cmp ecx, r12d
	jns .La5a41
	cmp ecx, dword ptr [r8 + 196628]
	js .La5a49
	mov edx, dword ptr [r8 + 196608]
	mov esi, dword ptr [r8 + 196612]
	mov r12, qword ptr [r15 + 72]
	vxorps xmm0, xmm0, xmm0
	mov eax, edx
	lea edi, [rdx + 1]
	add edx, 4294965249
	and eax, 2047
	mov dword ptr [r8 + 196608], edi
	sub edi, esi
	shl eax, 6
	cmp edi, 2049
	mov rdi, r12
	cmovb edx, esi
	lea rbx, [r8 + rax]
	mov dword ptr [r8 + 196612], edx
	mov rdx, qword ptr [r8 + 196640]
	mov esi, dword ptr [r15 + 644]
	and qword ptr [r8 + rax + 40], 0
	and dword ptr [r8 + rax + 52], 0
	test r13, r13
	mov qword ptr [r8 + rax], rdx
	vmovups ymmword ptr [r8 + rax + 8], ymm0
	mov dword ptr [r8 + rax + 48], ecx
	mov dword ptr [r8 + rax + 56], esi
	mov byte ptr [r8 + rax + 60], 0
	sete byte ptr [r8 + rax + 61]
	and word ptr [r8 + rax + 62], 0
	mov ecx, dword ptr [r15 + 8]
	mov dword ptr [r8 + rax + 32], ecx
	mov rcx, qword ptr [r15]
	mov qword ptr [r8 + rax + 24], rcx
	vzeroupper
	call is_valid_pointer
	test eax, eax
	je .La59fe
	mov eax, dword ptr [r12 + 156]
	mov rdi, r12
	mov dword ptr [rbx + 52], eax
	call get_entity_model_hash
	mov qword ptr [rbx + 16], rax
.La59fe:
	inc dword ptr [rip + rewind_int_2f5d90]
	mov r12d, dword ptr [rbp - 424]
.La5a0b:
	mov eax, dword ptr [r14 + 8]
	vxorps xmm1, xmm1, xmm1
	mov dword ptr [rbx + 44], eax
	mov rax, qword ptr [r14]
	mov qword ptr [rbx + 36], rax
	vmovss xmm0, dword ptr [r14 + 144]
	vucomiss xmm0, xmm1
	jbe .La5a36
	test byte ptr [r14 + 181], 1
	je .La5a41
.La5a36:
	mov rax, qword ptr [rbp - 192]
	mov qword ptr [rbx + 8], rax
.La5a41:
	inc r13
	jmp .La58e7
.La5a49:
	mov eax, dword ptr [r8 + 196608]
	mov edx, 2047
	add eax, edx
	xor edx, edx
	sub edx, dword ptr [r8 + 196612]
.La5a60:
	lea esi, [rdx + rax]
	cmp esi, 2047
	je .La5a41
	mov ebx, eax
	mov edi, 8000000
	and ebx, 2047
	shl ebx, 6
	mov rsi, qword ptr [r8 + rbx]
	add rsi, rdi
	cmp rsi, qword ptr [rbp - 192]
	jbe .La5a41
	add rbx, r8
	dec eax
	cmp dword ptr [rbx + 48], ecx
	jne .La5a60
	cmp qword ptr [rbx + 8], 0
	je .La5a0b
	jmp .La5a41
.La5aa2:
	mov rcx, qword ptr [rbp - 64]
	inc rcx
	jmp .La58ba
.La5aae:
	mov rcx, qword ptr [rbp - 176]
	mov edx, dword ptr [rbp - 80]
	mov r13d, GAME_DB406F0
	mov r12d, GAME_DB403C0
	lea rax, [rcx + 131072]
	mov qword ptr [rbp - 288], rax
	mov eax, edx
	sar eax, 31
	andn eax, eax, edx
	mov edx, 256
	cmp eax, edx
	cmovl edx, eax
	xor r15d, r15d
	mov qword ptr [rbp - 240], rdx
	lea rdx, [rcx + 36]
	add rcx, 24
	mov qword ptr [rbp - 144], rdx
	mov qword ptr [rbp - 112], rcx
.La5b03:
	cmp r15, qword ptr [rbp - 240]
	je .La5de7
	mov r14, qword ptr [r12 + 8*r15 + 9040]
	mov rax, qword ptr [r12 + 8*r15 + 13152]
	mov rdi, r14
	mov qword ptr [rbp - 208], rax
	call is_valid_pointer
	test eax, eax
	je .La5b3c
	mov ebx, dword ptr [r14 + 156]
	jmp .La5b3e
.La5b3c:
	xor ebx, ebx
.La5b3e:
	mov rsi, qword ptr [rbp - 176]
	vmovss xmm1, dword ptr [rip + int_240038]
	mov rax, r15
	mov edx, 4000000
	mov qword ptr [rbp - 160], r15
	shl rax, 4
	lea rax, [r12 + rax + 816]
	mov qword ptr [rbp - 128], rax
	mov r12d, dword ptr [rsi + 196608]
	mov r14d, dword ptr [rsi + 196612]
	lea r15d, [r12 + 2047]
	push -1
	pop rax
	mov qword ptr [rbp - 64], rax
.La5b89:
	cmp r12d, r14d
	je .La5cc3
	dec r12d
	mov eax, r12d
	and eax, 2047
	shl eax, 6
	mov rcx, qword ptr [rsi + rax]
	add rcx, rdx
	cmp rcx, qword ptr [rbp - 192]
	jbe .La5cc3
	add rax, rsi
	cmp dword ptr [rax + 52], ebx
	jne .La5cb7
	mov rax, qword ptr [rax + 8]
	test rax, rax
	je .La5bd6
	cmp rax, qword ptr [rbp - 192]
	jne .La5cb7
.La5bd6:
	mov rax, qword ptr [rbp - 112]
	mov ecx, r15d
	vmovss dword ptr [rbp - 80], xmm1
	vxorps xmm0, xmm0, xmm0
	xor edx, edx
	vxorps xmm1, xmm1, xmm1
	and ecx, 2047
	shl ecx, 6
	add rax, rcx
	add rcx, qword ptr [rbp - 144]
.La5bff:
	cmp rdx, 3
	je .La5c37
	vmovss xmm2, dword ptr [rcx + 4*rdx - 12]
	vmovss xmm3, dword ptr [rcx + 4*rdx]
	vsubss xmm3, xmm3, xmm2
	vmovss dword ptr [rbp + 4*rdx - 5808], xmm3
	vfmadd231ss xmm1, xmm3, xmm3
	vmovss xmm4, dword ptr [r13 + 4*rdx]
	inc rdx
	vsubss xmm2, xmm4, xmm2
	vfmadd231ss xmm0, xmm3, xmm2
	jmp .La5bff
.La5c37:
	vdivss xmm0, xmm0, xmm1
	vxorps xmm2, xmm2, xmm2
	xor ecx, ecx
	vcmpltss xmm1, xmm2, xmm1
	vandps xmm0, xmm1, xmm0
	vmovss xmm1, dword ptr [rip + int_23fd10]
	vminss xmm1, xmm1, xmm0
	vcmpltss xmm0, xmm0, xmm2
	vandnps xmm0, xmm0, xmm1
.La5c5f:
	cmp rcx, 3
	je .La5c82
	vmovss xmm1, dword ptr [rbp + 4*rcx - 5808]
	vfmadd213ss xmm1, xmm0, dword ptr [rax + 4*rcx]
	vmovss dword ptr [rbp + 4*rcx - 896], xmm1
	inc rcx
	jmp .La5c5f
.La5c82:
	mov rsi, qword ptr [rbp - 128]
	lea rdi, [rbp - 896]
	call get_distance_squared
	vmovss xmm1, dword ptr [rbp - 80]
	mov rax, qword ptr [rbp - 64]
	mov rsi, qword ptr [rbp - 176]
	mov edx, 4000000
	vucomiss xmm1, xmm0
	vminss xmm1, xmm0, xmm1
	cmova eax, r12d
	mov qword ptr [rbp - 64], rax
.La5cb7:
	add r15d, 2047
	jmp .La5b89
.La5cc3:
	mov ebx, dword ptr [rsi + 196616]
	mov eax, dword ptr [rsi + 196620]
	mov r14, qword ptr [rbp - 208]
	lea ecx, [rbx + 1]
	lea edx, [rbx - 2047]
	mov rdi, r14
	mov dword ptr [rsi + 196616], ecx
	sub ecx, eax
	cmp ecx, 2049
	cmovb edx, eax
	mov rax, qword ptr [rbp - 128]
	mov dword ptr [rsi + 196620], edx
	mov r15d, dword ptr [rsi + 196632]
	vmovsd xmm0, qword ptr [rax]
	vmovss xmm1, dword ptr [rax + 8]
	vmovaps xmmword ptr [rbp - 80], xmm0
	vmovss dword ptr [rbp - 168], xmm1
	call is_valid_pointer
	test eax, eax
	je .La5d3f
	mov al, byte ptr [r14 + 48]
	mov r14b, 3
	mov r12d, GAME_DB403C0
	cmp al, 3
	je .La5d48
	cmp al, 2
	sete r14b
	inc r14b
	jmp .La5d48
.La5d3f:
	mov r14b, 1
	mov r12d, GAME_DB403C0
.La5d48:
	vmovaps xmm0, xmmword ptr [rbp - 80]
	vmovss xmm1, dword ptr [rbp - 168]
	and ebx, 2047
	mov rax, qword ptr [rbp - 192]
	shl ebx, 5
	add rbx, qword ptr [rbp - 288]
	mov qword ptr [rbx], rax
	mov rax, qword ptr [rbp - 176]
	vmovlps qword ptr [rbx + 8], xmm0
	vmovss dword ptr [rbx + 16], xmm1
	mov dword ptr [rbx + 20], r15d
	mov r15, qword ptr [rbp - 64]
	mov dword ptr [rbx + 24], r15d
	mov byte ptr [rbx + 28], r14b
	mov byte ptr [rbx + 29], 0
	and word ptr [rbx + 30], 0
	cmp r15d, -1
	je .La5dd4
	mov rsi, qword ptr [rbp - 128]
	and r15d, 2047
	shl r15d, 6
	lea rdi, [rax + r15 + 36]
	call get_distance_squared
	vmovss xmm1, dword ptr [rip + int_240af0]
	mov rax, qword ptr [rbp - 176]
	vucomiss xmm1, xmm0
	jbe .La5dd4
	add r15, rax
	mov byte ptr [r15 + 60], r14b
.La5dd4:
	mov r15, qword ptr [rbp - 160]
	add r13, 16
	inc r15
	jmp .La5b03
.La5de7:
	mov rax, qword ptr [rbp - 176]
	xor r15d, r15d
	mov rcx, qword ptr [rax + 196640]
	mov eax, dword ptr [rax + 196632]
	mov dword ptr [rbp - 112], eax
	xor eax, eax
	mov qword ptr [rbp - 168], rcx
.La5e0a:
	cmp rax, 32
	je .La5e26
	xor ecx, ecx
.if GAME_VERSION == 1002
	cmp qword ptr [r12 + 8*rax + 17472], 0
.else
	cmp qword ptr [r12 + 8*rax + 17440], 0
.endif
	setne cl
	inc rax
	or r15d, ecx
	jmp .La5e0a
.La5e26:
	test r15d, r15d
	je .La5e39
	call read_game_frame_id
	mov qword ptr [rbp - 160], rax
	jmp .La5e44
.La5e39:
	mov qword ptr [rbp - 160], 0
.La5e44:
	lea r12, [rbp - 5808]
	xor r14d, r14d
	mov ebx, GAME_DB403C0
.La5e53:
	cmp r14, 256
	je .La6065
	test r15d, r15d
	je .La5e6f
.if GAME_VERSION == 1002
	mov r13, qword ptr [rbx + r14 + 17472]
.else
	mov r13, qword ptr [rbx + r14 + 17440]
.endif
	jmp .La5e72
.La5e6f:
	xor r13d, r13d
.La5e72:
	mov rdi, r13
	call is_valid_pointer
	test eax, eax
	je .La6043
	mov eax, dword ptr [r13 + 6760]
	mov rcx, qword ptr [rip + spawn_particle_data]
	cmp qword ptr [rcx + 2*r14 + 375704], r13
	jne .La5ea8
	cmp dword ptr [rcx + 2*r14 + 375712], eax
	je .La605c
.La5ea8:
	cmp byte ptr [r13 + 4401], 0
	je .La605c
	mov qword ptr [rcx + 2*r14 + 375704], r13
	mov dword ptr [rcx + 2*r14 + 375712], eax
	cmp dword ptr [rcx + 375696], 0
	je .La605c
	mov rdi, r13
	mov rsi, r12
	call pack_vehicle_input_state
	movzx r13d, byte ptr [rbp - 5765]
	lea rsi, [rbp - 896]
	mov edi, r13d
	call read_weapon_stats
	cmp r13d, 33
	je .La605c
	test eax, eax
	je .La605c
	lea rdi, [rbp - 896]
	mov rsi, r12
	call get_weapon_damage_value
	mov rbx, qword ptr [rip + spawn_particle_data]
	vmulss xmm1, xmm0, dword ptr [rip + int_24091c]
	mov cl, 2
	mov r12d, dword ptr [rbx + 375688]
	lea eax, [r12 + 1]
	mov dword ptr [rbx + 375688], eax
	vmovsd xmm0, qword ptr [rbp - 5808]
	vmovss dword ptr [rbp - 128], xmm1
	vmovaps xmmword ptr [rbp - 64], xmm0
	vmovss xmm0, dword ptr [rbp - 5800]
	vmovss dword ptr [rbp - 80], xmm0
	vcmpltss xmm0, xmm1, dword ptr [rip + int_23fd1c]
	vmovaps xmmword ptr [rbp - 144], xmm0
	cmp r13d, 53
	je .La5f98
	mov edi, r13d
	call is_plain_bullet_weapon
	vmovss xmm0, dword ptr [rbp - 896]
	vucomiss xmm0, dword ptr [rip + int_23ff6c]
	setae dl
	test byte ptr [rbp - 5764], 2
	sete cl
	and cl, al
	and cl, dl
.La5f98:
	vmovss xmm0, dword ptr [rip + int_23ffcc]
	vbroadcastss xmm1, dword ptr [rip + int_23fd1c]
	vmovaps xmm2, xmmword ptr [rbp - 144]
	and r12d, 63
	vminss xmm0, xmm0, dword ptr [rbp - 128]
	imul rax, r12, 40
	cmp r13b, 64
	setb dl
	lea rax, [rbx + rax + 373128]
	vblendvps xmm0, xmm0, xmm1, xmm2
	push 1
	pop rsi
	shlx rsi, rsi, r13
	movabs rdi, 2558113342183082236
	vmovaps xmm1, xmmword ptr [rbp - 64]
	vmovss xmm2, dword ptr [rbp - 80]
	mov ebx, GAME_DB403C0
	lea r12, [rbp - 5808]
	test rsi, rdi
	setne sil
	and sil, dl
	mov rdx, qword ptr [rbp - 192]
	mov qword ptr [rax], rdx
	mov edx, dword ptr [rbp - 112]
	vmovlps qword ptr [rax + 8], xmm1
	vmovss dword ptr [rax + 16], xmm2
	vmovss dword ptr [rax + 20], xmm0
	and dword ptr [rax + 24], 0
	mov dword ptr [rax + 28], edx
	and dword ptr [rax + 32], 0
	mov byte ptr [rax + 36], cl
	xor ecx, ecx
	mov byte ptr [rax + 37], cl
	mov byte ptr [rax + 38], sil
	mov byte ptr [rax + 39], cl
	inc dword ptr [rip + rewind_int_2f5d94]
	jmp .La605c
.La6043:
	mov rax, qword ptr [rip + spawn_particle_data]
	and qword ptr [rax + 2*r14 + 375704], 0
	and dword ptr [rax + 2*r14 + 375712], 0
.La605c:
	add r14, 8
	jmp .La5e53
.La6065:
	cmp qword ptr [rbp - 160], 0
	je .La607d
	mov rdi, qword ptr [rbp - 160]
	mov eax, GAME_CODE_13E65A0
	call rax
.La607d:
	mov ebx, 376224
	xor r12d, r12d
	lea r14, [rbp - 5808]
	xor r15d, r15d
.La608f:
	cmp r15, 128
	je .La60e2
	mov edi, r15d
	mov rsi, r14
	call get_pool_object_by_index
	mov rcx, qword ptr [rip + spawn_particle_data]
	mov edx, dword ptr [rbp - 5808]
	cmp dword ptr [rcx + rbx], edx
	sete sil
	test rax, rax
	setne dil
	test sil, dil
	jne .La60d9
	test rax, rax
	cmove edx, r12d
	mov dword ptr [rcx + rbx], edx
	mov rdx, qword ptr [rbp - 192]
	mov qword ptr [rcx + rbx - 8], rdx
.La60d9:
	inc r15
	add rbx, 16
	jmp .La608f
.La60e2:
	mov r15, qword ptr [rip + spawn_particle_data]
	mov eax, dword ptr [r15 + 375688]
	lea r13, [r15 + 373128]
	cmp eax, 64
	push 64
	pop rdx
	vmovss xmm0, dword ptr [rip + int_24055c]
	cmovb edx, eax
	add eax, 63
.La610b:
	sub edx, 1
	jb .La631c
	mov ecx, eax
	and ecx, 63
	imul rcx, rcx, 40
	vmovsd xmm1, qword ptr [r13 + rcx + 8]
	vmovsd qword ptr [rbp - 896], xmm1
	vmovss xmm2, dword ptr [r13 + rcx + 16]
	vmovsd qword ptr [rbp - 528], xmm1
	and dword ptr [rbp - 624], 0
	vaddss xmm3, xmm2, dword ptr [rip + int_23ff64]
	vaddss xmm1, xmm2, xmm0
	vmovss dword ptr [rbp - 888], xmm3
	vmovss dword ptr [rbp - 520], xmm1
	cmp dword ptr [r13 + rcx + 32], 0
	je .La616a
	dec eax
	jmp .La610b
.La616a:
	add r13, rcx
	lea rax, [rbp - 624]
	lea rdi, [rbp - 896]
	lea rsi, [rbp - 528]
	lea r8, [rbp - 5808]
	mov edx, 131073
	xor ecx, ecx
	xor r9d, r9d
	mov qword ptr [rsp], rax
	call run_shape_test_ray
	test eax, eax
	je .La61e0
	mov eax, dword ptr [rbp - 624]
	mov rdi, qword ptr [GAME_E8F0558]
	mov dword ptr [rbp - 144], eax
	mov rax, qword ptr [GAME_D43D858]
	mov qword ptr [rbp - 80], rdi
	mov qword ptr [rbp - 112], rax
	call is_valid_pointer
	test eax, eax
	je .La61ed
	mov rax, qword ptr [rbp - 80]
	mov ebx, 4096
	mov eax, dword ptr [rax + 24]
	cmp eax, ebx
	cmovb ebx, eax
	jmp .La61ef
.La61e0:
	mov dword ptr [r13 + 32], 1
	jmp .La6315
.La61ed:
	xor ebx, ebx
.La61ef:
	movzx eax, word ptr [GAME_D43D860]
	xor r15d, r15d
	mov qword ptr [rbp - 160], rax
.La6201:
	mov dword ptr [rbp - 128], 4283060314
	cmp r15, rbx
	je .La62f4
	mov rcx, qword ptr [rbp - 80]
	mov r14d, dword ptr [rcx + 28]
	mov rax, qword ptr [rcx + 32]
	imul r14, r15
	mov qword ptr [rbp - 64], rax
	mov r12, qword ptr [rax + r14 + 24]
	mov rdi, r12
	call is_valid_pointer
	test eax, eax
	je .La6274
	xor eax, eax
	xor ecx, ecx
.La623a:
	movzx edx, byte ptr [r12 + rcx]
	test edx, edx
	je .La626f
	cmp rcx, 64
	jae .La626f
	lea esi, [rdx - 65]
	xor edi, edi
	cmp sil, 26
	setb dil
	add eax, edx
	inc rcx
	shl edi, 5
	add eax, edi
	imul edx, eax, 1025
	mov eax, edx
	shr eax, 6
	xor eax, edx
	jmp .La623a
.La626f:
	lea eax, [rax + 8*rax]
	jmp .La6276
.La6274:
	xor eax, eax
.La6276:
	mov ecx, eax
	inc r15
	shr ecx, 11
	xor ecx, eax
	imul eax, ecx, 32769
	cmp eax, dword ptr [rbp - 144]
	jne .La6201
	mov rdi, qword ptr [rbp - 112]
	call is_valid_pointer
	test eax, eax
	je .La62f4
	mov rax, qword ptr [rbp - 160]
	xor ebx, ebx
	shl eax, 4
	mov qword ptr [rbp - 160], rax
.La62b2:
	cmp qword ptr [rbp - 160], rbx
	je .La62f4
	mov rax, qword ptr [rbp - 112]
	mov rcx, qword ptr [rbp - 64]
	mov eax, dword ptr [rax + rbx]
	cmp eax, dword ptr [rcx + r14 + 60]
	jne .La62e2
	mov rax, qword ptr [rbp - 112]
	mov r15, qword ptr [rax + rbx + 8]
	mov rdi, r15
	call is_valid_pointer
	test eax, eax
	jne .La62e8
.La62e2:
	add rbx, 16
	jmp .La62b2
.La62e8:
	mov eax, 4278190080
	or eax, dword ptr [r15 + 24]
	mov dword ptr [rbp - 128], eax
.La62f4:
	mov eax, dword ptr [rbp - 128]
	mov dword ptr [r13 + 32], eax
	vmovss xmm0, dword ptr [r13 + 16]
	vsubss xmm0, xmm0, dword ptr [rbp - 5800]
	vmovss dword ptr [r13 + 24], xmm0
	mov dword ptr [rip + rewind_int_2f5d98], eax
.La6315:
	mov r15, qword ptr [rip + spawn_particle_data]
.La631c:
	xor r14d, r14d
	cmp dword ptr [r15 + 375696], 0
	mov rbx, qword ptr [rbp - 192]
	lea r12, [r15 + 378272]
	cmove rbx, r14
.La6339:
	cmp r14, 2048
	je .La6366
	mov edi, r14d
	call get_resource_slot_index
	test eax, eax
	je .La6354
	cmp dword ptr [r12], eax
	je .La635d
.La6354:
	mov dword ptr [r12], eax
	mov qword ptr [r12 - 8], rbx
.La635d:
	inc r14
	add r12, 16
	jmp .La6339
.La6366:
	mov eax, dword ptr [r15 + 411032]
	test eax, eax
	je .La63d0
	mov rdi, qword ptr [rbp - 192]
	dec eax
	xor esi, esi
	test al, 7
	mov dword ptr [r15 + 411032], eax
	sete sil
	call refresh_tracked_drawables
	mov r15, qword ptr [rip + spawn_particle_data]
	mov eax, 378264
.La639a:
	cmp rax, 411032
	je .La63d0
	cmp dword ptr [r15 + 411032], 0
	jne .La63d0
	mov rcx, qword ptr [rbp - 192]
	cmp qword ptr [r15 + rax], rcx
	jbe .La63ca
	mov rcx, qword ptr [rbp - 192]
	mov qword ptr [r15 + rax], rcx
	and dword ptr [r15 + rax + 12], 0
.La63ca:
	add rax, 16
	jmp .La639a
.La63d0:
	inc dword ptr [r15 + 375692]
	call get_pool_used_size
	xor edi, edi
	mov dword ptr [rbp - 80], eax
.La63e1:
	cmp edi, dword ptr [rbp - 80]
	je .La689d
	mov dword ptr [rbp - 64], edi
	call get_pool_object_slot
	test rax, rax
	je .La6893
	mov r14, qword ptr [rax + 8]
	mov r13, qword ptr [rip + spawn_particle_data]
	mov r12, rax
	xor ecx, ecx
	xor r15d, r15d
	and r14, -16
	lea rax, [r13 + 255432]
.La6419:
	cmp rcx, 23
	ja .La644e
	test r15, r15
	jne .La644e
	cmp qword ptr [rax + 56], r12
	je .La642f
	xor r15d, r15d
	jmp .La6443
.La642f:
	mov edx, dword ptr [rax + 64]
	cmp edx, dword ptr [r14 + 156]
	mov r15d, 0
	cmove r15, rax
.La6443:
	inc rcx
	add rax, 4904
	jmp .La6419
.La644e:
	mov rbx, qword ptr [r12 + 32]
	test r15, r15
	je .La6497
	mov eax, ebx
	and eax, 65569
	cmp eax, 1
	jne .La6893
	lea rdi, [r14 + 64]
	call get_entity_rotation_quaternion
	mov rdi, r14
	lea rsi, [rbp - 256]
	vmovaps xmmword ptr [rbp - 128], xmm0
	call get_entity_coords_3d
	vmovaps xmm0, xmmword ptr [rbp - 128]
	vmovaps xmmword ptr [rbp - 528], xmm0
	jmp .La6780
.La6497:
	mov rdi, r12
	call is_object_flag_live
	test eax, eax
	je .La6893
	lea rdi, [r14 + 64]
	mov qword ptr [rbp - 160], rbx
	call get_entity_rotation_quaternion
	mov rdi, r14
	lea rsi, [rbp - 256]
	vmovaps xmmword ptr [rbp - 144], xmm0
	mov qword ptr [rbp - 128], r14
	call get_entity_coords_3d
	vmovaps xmm0, xmmword ptr [rbp - 144]
	vmovaps xmmword ptr [rbp - 528], xmm0
	vmovss xmm0, dword ptr [r12 + 700]
	cmp dword ptr [r13 + 375696], 0
	mov rax, qword ptr [r12 + 24]
	mov r14d, dword ptr [r12 + 44]
	mov qword ptr [rbp - 208], rax
	mov eax, r14d
	setne r15b
	and eax, 4063232
	vmovaps xmmword ptr [rbp - 112], xmm0
	cmp eax, 393216
	jne .La653b
	mov edi, r14d
	and edi, 131071
	call get_ped_by_pool_index
	mov r13, qword ptr [rip + spawn_particle_data]
	mov qword ptr [rbp - 144], rax
	jmp .La6546
.La653b:
	mov qword ptr [rbp - 144], 0
.La6546:
	vmovss xmm0, dword ptr [rip + int_240138]
	vmovaps xmm2, xmmword ptr [rbp - 112]
	vxorps xmm1, xmm1, xmm1
	mov r8d, r15d
	mov rdx, qword ptr [rbp - 192]
	lea r15, [r13 + 255432]
	vcmpltps xmm0, xmm2, xmm0
	vcmpleps xmm1, xmm1, xmm2
	vandps xmm0, xmm1, xmm0
	vmovd eax, xmm0
	and r8b, al
	cmovne rdx, qword ptr [rbp - 168]
	add r13, 260336
	xor eax, eax
.La658e:
	mov ecx, dword ptr [r15 + 84]
	cmp rax, 112792
	je .La65e1
	test ecx, ecx
	je .La65f6
	cmp dword ptr [r13 + rax + 84], 0
	lea rcx, [r13 + rax]
	je .La65d6
	cmp qword ptr [r13 + rax + 56], 0
	mov rsi, qword ptr [r15 + 56]
	je .La65c6
	test rsi, rsi
	je .La65d9
	mov rsi, qword ptr [rcx]
	cmp rsi, qword ptr [r15]
	jb .La65d6
	jmp .La65d9
.La65c6:
	test rsi, rsi
	jne .La65d6
	mov rsi, qword ptr [r13 + rax + 8]
	cmp rsi, qword ptr [r15 + 8]
	jae .La65d9
.La65d6:
	mov r15, rcx
.La65d9:
	add rax, 4904
	jmp .La658e
.La65e1:
	test ecx, ecx
	je .La65f6
	cmp qword ptr [r15 + 56], 0
	sete al
	or al, r8b
	je .La6893
.La65f6:
	lea rsi, [rbp - 5808]
	vxorps xmm0, xmm0, xmm0
	mov ecx, 4811
	xor eax, eax
	mov rdi, rsi
	vmovups ymmword ptr [rbp - 844], ymm0
	vmovups ymmword ptr [rbp - 864], ymm0
	vmovups ymmword ptr [rbp - 896], ymm0
	rep stosb byte ptr es:[rdi], al
	mov qword ptr [r15], rdx
	mov byte ptr [rbp - 112], r8b
	lea rdi, [r15 + 93]
	mov ecx, 4811
	vmovups ymm0, ymmword ptr [rbp - 896]
	vmovups ymm1, ymmword ptr [rbp - 864]
	vmovups ymm2, ymmword ptr [rbp - 844]
	vmovups ymmword ptr [r15 + 40], ymm1
	vmovups ymmword ptr [r15 + 8], ymm0
	vmovups ymmword ptr [r15 + 60], ymm2
	mov byte ptr [r15 + 92], r8b
	rep movsb byte ptr es:[rdi], byte ptr [rsi]
	mov qword ptr [r15 + 56], r12
	mov rax, qword ptr [rbp - 128]
	mov rbx, qword ptr [rbp - 144]
	mov r13d, dword ptr [rax + 156]
	mov rdi, rbx
	mov dword ptr [r15 + 64], r13d
	mov dword ptr [r15 + 68], r14d
	vzeroupper
	call is_valid_pointer
	test eax, eax
	je .La66a9
	cmp dword ptr [rbx + 156], r14d
	jne .La66a9
	mov rdi, qword ptr [rbp - 144]
	call get_entity_model_hash
	jmp .La66ab
.La66a9:
	xor eax, eax
.La66ab:
	mov rdi, qword ptr [rbp - 128]
	mov qword ptr [r15 + 24], rax
	call get_entity_model_hash
	mov qword ptr [r15 + 16], rax
	mov rbx, qword ptr [rbp - 208]
	mov r14d, dword ptr [r12 + 364]
	mov rdi, rbx
	mov dword ptr [r15 + 72], r14d
	mov eax, dword ptr [r12 + 360]
	mov dword ptr [r15 + 76], eax
	call is_valid_pointer
	test eax, eax
	je .La66ec
	mov eax, dword ptr [rbx + 28]
	jmp .La66ee
.La66ec:
	xor eax, eax
.La66ee:
	mov dword ptr [r15 + 80], eax
	mov edi, r14d
	vmovss xmm0, dword ptr [r12 + 528]
	vmovss dword ptr [r15 + 44], xmm0
	vmovss xmm0, dword ptr [r12 + 532]
	vmovss dword ptr [r15 + 48], xmm0
	call is_thrown_weapon
	mov byte ptr [r15 + 93], al
	mov edi, r13d
	mov eax, GAME_CODE_5480960
	call rax
	test rax, rax
	setne byte ptr [r15 + 94]
	cmp byte ptr [rbp - 112], 0
	je .La6779
	mov r13, r12
	mov r14, qword ptr [r15]
	add r13, 736
	mov rdi, r13
	call get_vector_length
	vucomiss xmm0, dword ptr [rip + int_23fd10]
	lea rax, [rbp - 256]
	mov rdi, r15
	mov rsi, r14
	lea rcx, [rbp - 528]
	cmovbe r13, rax
	mov rdx, r13
	call record_motion_sample
	inc dword ptr [rip + rewind_int_2f5da0]
.La6779:
	mov rbx, qword ptr [rbp - 160]
.La6780:
	mov rax, qword ptr [rip + spawn_particle_data]
	mov eax, dword ptr [rax + 375692]
	mov dword ptr [r15 + 88], eax
	mov rax, qword ptr [rbp - 192]
	vmovss xmm0, dword ptr [r12 + 692]
	vmovss dword ptr [r15 + 40], xmm0
	mov qword ptr [r15 + 32], rax
	mov eax, dword ptr [r15 + 84]
	test eax, eax
	je .La6876
	dec eax
	xor edx, edx
	mov ecx, 200
	div ecx
	bt ebx, 17
	jb .La6893
	imul rax, rdx, 24
	lea rsi, [rbp - 256]
	lea rbx, [r15 + rax + 100]
	lea r14, [rbx + 4]
	mov rdi, r14
	call get_distance_squared
	vucomiss xmm0, dword ptr [rip + int_240a20]
	jbe .La6893
	mov ecx, dword ptr [rbx]
	add rcx, qword ptr [r15]
	mov rax, qword ptr [rbp - 192]
	sub rax, rcx
	cmp rax, 120001
	jb .La686e
	vpmovsxwd xmm0, qword ptr [rbx + 16]
	vbroadcastss xmm1, dword ptr [rip + int_23ff0c]
	mov rsi, qword ptr [rbp - 168]
	mov rdi, r15
	mov rdx, r14
	lea rcx, [rbp - 624]
	lea r12, [r15 + 100]
	vcvtdq2ps xmm0, xmm0
	vdivps xmm0, xmm0, xmm1
	vmovaps xmmword ptr [rbp - 624], xmm0
	call record_motion_sample
	mov eax, dword ptr [r15 + 84]
	xor edx, edx
	mov ecx, 200
	dec eax
	div ecx
	imul rax, rdx, 24
	mov ecx, dword ptr [r12 + rax]
	add rcx, qword ptr [r15]
	mov rax, qword ptr [rbp - 192]
	sub rax, rcx
.La686e:
	cmp rax, 30000
	jb .La6893
.La6876:
	mov rsi, qword ptr [rbp - 192]
	mov rdi, r15
	lea rdx, [rbp - 256]
	lea rcx, [rbp - 528]
	call record_motion_sample
.La6893:
	mov edi, dword ptr [rbp - 64]
	inc edi
	jmp .La63e1
.La689d:
	mov r13, qword ptr [rip + spawn_particle_data]
	lea r14, [r13 + 255432]
	push 24
	pop r15
	mov esi, 200
.La68b4:
	sub r15, 1
	jb .La6995
	cmp qword ptr [r14 + 56], 0
	je .La6989
	mov eax, dword ptr [r14 + 88]
	cmp eax, dword ptr [r13 + 375692]
	je .La6989
	mov eax, dword ptr [r14 + 84]
	xor edx, edx
	mov ecx, dword ptr [r13 + 375688]
	dec eax
	div esi
	and qword ptr [r14 + 56], 0
	mov rax, qword ptr [rbp - 192]
	mov qword ptr [r14 + 8], rax
	test ecx, ecx
	je .La6989
	dec ecx
	lea rax, [r13 + 373128]
	and ecx, 63
	imul r12, rcx, 40
	mov rcx, qword ptr [rbp - 192]
	add r12, rax
	cmp qword ptr [r12], rcx
	jne .La6989
	imul rbx, rdx, 24
	add r12, 8
	mov rdi, r12
	lea rsi, [r14 + rbx + 104]
	call get_distance_squared
	vmovss xmm1, dword ptr [rip + int_240a00]
	mov esi, 200
	vucomiss xmm1, xmm0
	jbe .La6989
	vpmovsxwd xmm0, qword ptr [r14 + rbx + 116]
	vbroadcastss xmm1, dword ptr [rip + int_23ff0c]
	mov rsi, qword ptr [rbp - 192]
	mov rdi, r14
	mov rdx, r12
	lea rcx, [rbp - 5808]
	vcvtdq2ps xmm0, xmm0
	vdivps xmm0, xmm0, xmm1
	vmovaps xmmword ptr [rbp - 5808], xmm0
	call record_motion_sample
	mov esi, 200
.La6989:
	add r14, 4904
	jmp .La68b4
.La6995:
	xor edi, edi
	call release_finished_effect_entities
	mov eax, dword ptr [rip + rewind_texture_index]
	cmp eax, 511
	jbe .La743a
.La69ad:
	mov rax, qword ptr [rip + spawn_particle_data]
	lea rdi, [rbp - 400]
	vxorps xmm0, xmm0, xmm0
	mov dword ptr [rax + 375696], 1
	vmovaps xmmword ptr [rbp - 896], xmm0
	call is_game_busy_or_paused
	test eax, eax
	je .La8023
.La69de:
	and dword ptr [rbp - 528], 0
	vxorps xmm0, xmm0, xmm0
	xor r12d, r12d
	vmovups ymmword ptr [rbp - 5808], ymm0
	vmovups ymmword ptr [rbp - 5792], ymm0
.La69fc:
	xor ecx, ecx
.La69fe:
	mov rax, qword ptr [rbp - 176]
	mov dword ptr [rip + rewind_int_2f5da4], ecx
	mov dword ptr [rip + rewind_int_2f5da8], r12d
	mov ebx, dword ptr [rax + 435616]
	mov r14d, dword ptr [rax + 435620]
	lea r15, [rax + 411040]
	cmp ebx, r14d
	je .La6a52
	lea eax, [rbx - 1]
	lea rsi, [rbp - 5792]
	and eax, 511
	imul rax, rax, 48
	lea rdi, [r15 + rax + 16]
	push 32
	pop rdx
	vzeroupper
	call memcmp
	test eax, eax
	je .La6aac
.La6a52:
	mov ecx, ebx
	mov rsi, qword ptr [rbp - 176]
	mov rdx, qword ptr [rbp - 192]
	lea eax, [rbx + 1]
	add ebx, 4294966785
	and ecx, 511
	imul rcx, rcx, 48
	mov dword ptr [rsi + 435616], eax
	sub eax, r14d
	cmp eax, 513
	mov qword ptr [r15 + rcx], rdx
	cmovb ebx, r14d
	vmovups ymm0, ymmword ptr [rbp - 5800]
	vmovups ymmword ptr [r15 + rcx + 8], ymm0
	mov rdx, qword ptr [rbp - 5768]
	mov qword ptr [r15 + rcx + 40], rdx
	mov dword ptr [rsi + 435620], ebx
.La6aac:
	mov rdi, qword ptr [rbp - 176]
	xor r12d, r12d
	lea r14, [rbp - 896]
	lea rbx, [rdi + 435624]
.La6ac4:
	cmp r12, 336
	je .La6b6d
	mov eax, dword ptr [rdi + r12 + 435648]
	test eax, eax
	je .La6b0a
	dec eax
	mov dword ptr [rdi + r12 + 435648], eax
	lea rdi, [rbp - 400]
	vzeroupper
	call is_game_busy_or_paused
	mov rdi, qword ptr [rbp - 176]
	test eax, eax
	je .La6b10
.La6b01:
	and dword ptr [rdi + r12 + 435648], 0
.La6b0a:
	add r12, 28
	jmp .La6ac4
.La6b10:
	lea r15, [rbx + r12]
	lea rdi, [rbp - 400]
	mov rdx, r14
	mov rsi, r15
	call query_position_native_bool
	mov rdi, qword ptr [rbp - 176]
	test eax, eax
	je .La6b0a
	mov eax, dword ptr [rdi + r12 + 435644]
	add eax, dword ptr [rbp - 896]
	mov edx, dword ptr [rdi + r12 + 435640]
	lea rdi, [rbp - 400]
	mov rsi, r15
	mov ecx, eax
	sar ecx, 31
	andn ecx, ecx, eax
	call get_indexed_native_point
	mov rdi, qword ptr [rbp - 176]
	test eax, eax
	jne .La6b01
	jmp .La6b0a
.La6b6d:
	lea rsi, [rbp - 416]
	mov rbx, rdi
	vzeroupper
	call update_sky_probe
	mov eax, dword ptr [rbp - 424]
	mov ecx, dword ptr [rbp - 564]
	mov dword ptr [rbx + 196628], eax
	mov rax, qword ptr [rbp - 192]
	mov dword ptr [rbx + 196632], ecx
	mov qword ptr [rbx + 196640], rax
	mov eax, dword ptr [rbx + 196608]
	sub eax, dword ptr [rbx + 196612]
	mov dword ptr [rip + int_2f5b7c], eax
	mov rax, qword ptr [rbp - 88]
	mov rax, qword ptr [rax + 8]
	mov qword ptr [rbp - 192], rax
.La6bc6:
	mov rbx, qword ptr [rip + rewind_history_data]
	call get_time_microseconds
	mov qword ptr [rbp - 176], rax
	mov qword ptr [rbp - 208], rbx
	test rbx, rbx
	je .La870a
	mov rdi, qword ptr [rbp - 368]
	lea rsi, [rbp - 624]
	call get_entity_coords_3d
	mov rdx, qword ptr [rbp - 208]
	mov eax, dword ptr [rdx + 1456312]
	lea ecx, [rax + 1]
	mov dword ptr [rdx + 1456312], ecx
	test al, 7
	je .La8115
.La6c1a:
	push 32
	pop rax
	lea rcx, [rip + rewind_data_2f5c98]
	mov qword ptr [rbp - 240], rax
	push 9
	pop rax
.La6c2e:
	dec rax
	je .La6c59
	mov rdx, qword ptr [rcx + 32]
	or rdx, qword ptr [rcx + 24]
	lea r14, [rcx + 24]
	mov rcx, r14
	je .La6c2e
	lea rsi, [r14 + 16]
	mov rdi, r14
	call restore_vehicle_recipes
	vxorps xmm0, xmm0, xmm0
	vmovups xmmword ptr [r14], xmm0
.La6c59:
	mov rbx, qword ptr [rip + rewind_history_data]
	mov r15d, dword ptr [GAME_D578298]
	mov r14d, dword ptr [GAME_EB99610]
	and dword ptr [rbx + 1495256], 0
	cmp r15d, dword ptr [rbx + 1495248]
	je .La6d2b
	cmp dword ptr [rbx + 1495252], 0
	je .La6d2b
	mov rax, qword ptr [rbp - 192]
	sub rax, qword ptr [rbx + 1495264]
	cmp rax, 100000
	jb .La6d39
	push 1
	pop rdi
	call reserve_ring_bytes
	mov ecx, dword ptr [rbx + 1495252]
	mov edx, eax
	mov dword ptr [rbx + 4*rdx + 397056], ecx
	lea ecx, [rax + 1]
	mov dword ptr [rbx + 1456304], ecx
	mov ecx, dword ptr [rbx + 1456300]
	lea edx, [rcx + 1]
	mov dword ptr [rbx + 1456300], edx
	mov rdx, qword ptr [rbp - 192]
	add ecx, dword ptr [rbx + 1456296]
	and ecx, 2047
	imul rcx, rcx, 24
	mov qword ptr [rbx + rcx + 347904], rdx
	and dword ptr [rbx + rcx + 347912], 0
	mov dword ptr [rbx + rcx + 347916], eax
	mov qword ptr [rbx + rcx + 347920], 2097153
	mov dword ptr [rbx + 1495248], r15d
	mov dword ptr [rbx + 1495252], r14d
	mov qword ptr [rbx + 1495264], rdx
	jmp .La6d39
.La6d2b:
	mov dword ptr [rbx + 1495248], r15d
	mov dword ptr [rbx + 1495252], r14d
.La6d39:
	mov r14, qword ptr [rbp - 192]
	xor esi, esi
	xor ebx, ebx
	mov rdi, r14
	call track_sound_slots_for_rewind
	mov rdi, r14
	xor esi, esi
	call record_or_replay_world_objects
	mov rdi, r14
	xor esi, esi
	xor edx, edx
	call update_vehicle_damage_rewind
	mov r15, qword ptr [rbp - 208]
.La6d69:
	cmp ebx, 32
	je .La6d98
	mov eax, dword ptr [r15 + 1456316]
	test ebx, ebx
	je .La6d88
	imul rcx, rax, 10872
	cmp byte ptr [r15 + rcx + 27], 0
	jne .La6d98
.La6d88:
	inc eax
	inc ebx
	and eax, 31
	mov dword ptr [r15 + 1456316], eax
	jmp .La6d69
.La6d98:
	vbroadcastss xmm0, dword ptr [rip + int_240984]
	xor r13d, r13d
	mov edx, 216
	mov esi, 1648
	mov edi, 152
	mov r8d, 10872
	xor ecx, ecx
	vmovaps xmmword ptr [rbp - 288], xmm0
.La6dc3:
	cmp r13, 32
	je .La722a
	imul rbx, r13, 10872
	cmp dword ptr [r15 + rbx + 16], 0
	je .La6edd
	lea r14, [r15 + rbx]
	mov al, 1
	cmp byte ptr [r14 + 29], 0
	jne .La7173
	mov qword ptr [rbp - 144], rdi
	mov rdi, r14
	mov qword ptr [rbp - 80], rsi
	mov qword ptr [rbp - 64], rdx
	mov dword ptr [rbp - 128], ecx
	call resolve_recorded_vehicle
	cmp dword ptr [r14 + 16], 0
	mov r12, rax
	setne al
	test r12, r12
	je .La6ee4
	cmp byte ptr [r14 + 26], 0
	mov dword ptr [rbp - 160], eax
	jne .La6e58
	cmp byte ptr [r14 + 28], 0
	jne .La6e58
	cmp byte ptr [r14 + 38], 0
	jne .La6e58
	mov eax, dword ptr [r15 + 1456316]
	cmp r13, rax
	je .La6e58
	mov eax, dword ptr [r15 + 1456312]
	add eax, r13d
	test al, 1
	jne .La7155
.La6e58:
	mov rdi, r12
	call can_vehicle_take_damage_state
	test eax, eax
	je .La714e
	mov r15, qword ptr [rip + rewind_history_data]
	mov rdi, r12
	lea rax, [r15 + rbx]
	mov qword ptr [rbp - 112], rax
	call has_deformation_data
	cmp byte ptr [r15 + rbx + 38], 0
	mov ecx, eax
	mov al, 1
	mov dword ptr [rbp - 168], eax
	jne .La6f05
	mov eax, dword ptr [r15 + 1456316]
	cmp r13, rax
	je .La6f05
	mov rax, qword ptr [rbp - 112]
	cmp byte ptr [rax + 28], 0
	je .La6ebc
	mov eax, dword ptr [r15 + 1456312]
	xor edx, edx
	add eax, r13d
	push 3
	pop rsi
	div esi
	test edx, edx
	je .La6f05
.La6ebc:
	mov rax, qword ptr [rbp - 112]
	cmp byte ptr [rax + 26], 0
	je .La6efb
	mov eax, dword ptr [r15 + 1456312]
	add eax, r13d
	test al, 3
	sete al
	mov dword ptr [rbp - 168], eax
	jmp .La6f05
.La6edd:
	xor eax, eax
	jmp .La7173
.La6ee4:
	mov ecx, dword ptr [rbp - 128]
	mov rdx, qword ptr [rbp - 64]
	mov rsi, qword ptr [rbp - 80]
	mov rdi, qword ptr [rbp - 144]
	jmp .La716d
.La6efb:
	mov dword ptr [rbp - 168], 0
.La6f05:
	mov rbx, qword ptr [rbp - 112]
	mov al, 45
	movzx edx, byte ptr [rbx + 27]
	cmp ecx, edx
	jne .La6f1a
	mov al, byte ptr [rbx + 28]
	cmp al, 1
	adc al, -1
.La6f1a:
	lea r14, [r15 + 1457352]
	mov rdi, r12
	mov rsi, rbx
	mov byte ptr [rbx + 28], al
	mov byte ptr [rbx + 27], cl
	mov rdx, r14
	call capture_vehicle_damage_state
	cmp byte ptr [rbp - 168], 0
	mov eax, dword ptr [rbx + 1564]
	mov dword ptr [r15 + 1458700], eax
	je .La6f56
	mov rdi, r12
	mov rsi, r14
	call capture_vehicle_deformation
.La6f56:
	cmp byte ptr [rbx + 38], 0
	lea rsi, [rbx + 216]
	je .La6f79
	mov rdi, rsi
	mov ecx, 10656
	mov rsi, r14
	rep movsb byte ptr es:[rdi], byte ptr [rsi]
	mov byte ptr [rbx + 38], 0
	jmp .La714e
.La6f79:
	vmovss xmm0, dword ptr [r15 + 1458704]
	vmovss xmm1, dword ptr [rbx + 1568]
	vmovss xmm5, dword ptr [rip + int_240858]
	vmovss xmm6, dword ptr [rip + int_2405d4]
	vmovss xmm7, dword ptr [rip + int_23ff7c]
	vmovss xmm8, dword ptr [rip + int_2402d4]
	vmovss xmm9, dword ptr [rip + int_240a00]
	vmovss xmm10, dword ptr [rip + int_23fc90]
	mov rax, qword ptr [rbp - 64]
	xor ecx, ecx
	vxorps xmm4, xmm4, xmm4
	add rax, r15
	vsubss xmm2, xmm0, xmm1
	vandps xmm2, xmm2, xmmword ptr [rbp - 288]
	vcmpltss xmm2, xmm2, dword ptr [rip + int_240138]
	vblendvps xmm0, xmm0, xmm1, xmm2
	vmovss dword ptr [r15 + 1458704], xmm0
.La6feb:
	cmp rcx, 200
	je .La7058
	vmovss xmm0, dword ptr [rax + 4*rcx]
	vucomiss xmm0, xmm4
	jbe .La7053
	vmovss xmm1, dword ptr [r14 + 4*rcx]
	vsubss xmm2, xmm1, xmm0
	vucomiss xmm2, xmm4
	jne .La7011
	jnp .La7053
.La7011:
	vmovaps xmm3, xmm5
	vfmadd213ss xmm3, xmm0, xmm6
	vucomiss xmm3, xmm2
	jbe .La7053
	vucomiss xmm2, xmm7
	jbe .La7053
	vucomiss xmm1, xmm8
	jb .La7033
	vucomiss xmm8, xmm0
	ja .La7053
.La7033:
	vucomiss xmm1, xmm9
	jb .La7040
	vucomiss xmm9, xmm0
	ja .La7053
.La7040:
	vucomiss xmm1, xmm10
	jb .La704d
	vucomiss xmm10, xmm0
	ja .La7053
.La704d:
	vmovss dword ptr [r14 + 4*rcx], xmm0
.La7053:
	inc rcx
	jmp .La6feb
.La7058:
	mov rax, qword ptr [rbp - 80]
	xor ecx, ecx
	add rax, r15
.La7061:
	cmp rcx, 6
	je .La70a0
	movzx edi, byte ptr [rax + rcx]
	movzx edx, byte ptr [r15 + rcx + 1458784]
	mov r9d, edi
	mov r8d, edx
	sub r9d, edx
	sub r8d, edi
	cmp r9d, 3
	cmovge edi, edx
	cmp r8d, 3
	cmovge edi, edx
	test edx, edx
	cmove edi, edx
	mov byte ptr [r15 + rcx + 1458784], dil
	inc rcx
	jmp .La7061
.La70a0:
	mov edx, 1344
	mov rdi, r14
	call memcmp
	mov bl, 1
	test eax, eax
	jne .La70cc
	mov rax, qword ptr [rbp - 112]
	mov eax, dword ptr [rax + 1560]
	xor eax, dword ptr [r15 + 1458696]
	test al, 7
	je .La7189
.La70cc:
	push 1
	pop r8
.La70d0:
	mov rcx, qword ptr [rbp - 192]
	mov edi, r13d
	xor esi, esi
	mov edx, 360
	call store_history_snapshot
	test eax, eax
	je .La70fe
	mov al, 45
	test bl, bl
	jne .La70f7
	mov rax, qword ptr [rbp - 112]
	mov al, byte ptr [rax + 28]
.La70f7:
	mov rcx, qword ptr [rbp - 112]
	mov byte ptr [rcx + 28], al
.La70fe:
	cmp byte ptr [rbp - 168], 0
	je .La714e
	mov rax, qword ptr [rbp - 112]
	add r15, 1458792
	mov rdi, r15
	lea rsi, [rax + 1656]
	call get_max_sample_difference
	cmp eax, 9
	jb .La714e
	mov rcx, qword ptr [rbp - 192]
	mov edi, r13d
	mov esi, 360
	mov edx, 2664
	xor r8d, r8d
	call store_history_snapshot
	test eax, eax
	je .La714e
	mov rax, qword ptr [rbp - 112]
	mov byte ptr [rax + 28], 45
.La714e:
	mov r15, qword ptr [rbp - 208]
.La7155:
	mov ecx, dword ptr [rbp - 128]
	mov rdx, qword ptr [rbp - 64]
	mov rsi, qword ptr [rbp - 80]
	mov rdi, qword ptr [rbp - 144]
	mov eax, dword ptr [rbp - 160]
.La716d:
	mov r8d, 10872
.La7173:
	movzx eax, al
	inc r13
	add rdx, r8
	add rsi, r8
	add rdi, r8
	add ecx, eax
	jmp .La6dc3
.La7189:
	mov ecx, dword ptr [r15 + 1458712]
	xor eax, eax
	push 1
	pop r8
	mov rdx, qword ptr [rbp - 112]
	cmp ecx, dword ptr [rdx + 1576]
	setne cl
	jne .La70d0
	mov rdx, qword ptr [rbp - 112]
	xor r8d, r8d
	mov ebx, 0
	cmp byte ptr [rdx + 28], 0
	jne .La70d0
	mov rdx, qword ptr [rbp - 112]
	xor r8d, r8d
	cmp byte ptr [rdx + 44], 0
	jne .La70d0
	mov al, cl
	mov rcx, qword ptr [rbp - 144]
	xor edx, edx
	add rcx, r15
.La71de:
	mov rdi, qword ptr [rbp - 112]
	xor ebx, ebx
	mov esi, dword ptr [r15 + 1458716]
	cmp esi, dword ptr [rdi + 1580]
	jne .La7222
	cmp rdx, 16
	jae .La7222
	mov esi, dword ptr [r15 + 4*rdx + 1458720]
	mov edi, dword ptr [rcx + 4*rdx + 1432]
	xor edi, esi
	or edi, dword ptr [rcx + 4*rdx]
	andn esi, edi, esi
	mov dword ptr [rcx + 4*rdx], edi
	mov dword ptr [r15 + 4*rdx + 1458720], esi
	inc rdx
	jmp .La71de
.La7222:
	mov r8d, eax
	jmp .La70d0
.La722a:
	mov dword ptr [rbp - 128], ecx
	call get_time_microseconds
	mov rcx, qword ptr [rip + rewind_history_data]
	mov qword ptr [rbp - 168], rax
	mov eax, dword ptr [rcx + 1456312]
	mov qword ptr [rbp - 80], rcx
	and eax, 7
	mov qword ptr [rbp - 112], rax
	cmp dword ptr [rip + rewind_int_2cb750], 0
	je .La81ae
	push 4
	pop rdi
	lea rsi, [rbp - 256]
	call get_entity_pool_by_type
	mov rsi, qword ptr [rbp - 80]
	mov r13d, dword ptr [rbp - 112]
	mov rcx, rax
	add rax, 32
	mov qword ptr [rbp - 240], rax
	mov qword ptr [rbp - 64], rcx
	lea rdx, [rsi + 1639664]
	lea rax, [rsi + 8*r13 + 1639672]
	mov qword ptr [rbp - 144], rdx
	mov qword ptr [rbp - 160], rax
	test rcx, rcx
	je .La83e3
	mov rcx, qword ptr [rbp - 80]
	mov eax, r13d
	shl eax, 6
	lea r14, [rax + rcx + 1508584]
.La72bf:
	cmp r13, 1024
	jae .La801c
	mov r15, qword ptr [r14]
	test r15, r15
	je .La7343
	mov rcx, qword ptr [rbp - 64]
	mov eax, dword ptr [r14 + 8]
	add rcx, 32
	mov rcx, qword ptr [rcx]
	mov eax, dword ptr [rcx + 4*rax]
	cmp eax, dword ptr [r14 + 12]
	jne .La7343
	mov rax, qword ptr [rbp - 144]
	mov rdi, r15
	lea rsi, [rbp - 896]
	inc dword ptr [rax]
	vzeroupper
	call get_entity_coords_3d
	lea rdi, [r15 + 56]
	call read_pointer_safely
	mov r12, rax
	test rax, rax
	je .La7357
	cmp byte ptr [r12 + 334], 1
	setne bl
	test byte ptr [r15 + 176], 16
	je .La7359
	lea rdi, [r12 + 352]
	call read_pointer_safely
	test rax, rax
	setne al
	jmp .La735b
.La7343:
	and qword ptr [r14], 0
.La7347:
	add r13, 8
	add r14, 512
	jmp .La72bf
.La7357:
	mov bl, 1
.La7359:
	xor eax, eax
.La735b:
	test r12, r12
	je .La7347
	mov ecx, ebx
	not cl
	or cl, al
	test cl, 1
	jne .La73b1
	vmovss xmm1, dword ptr [rbp - 892]
	vmovss xmm0, dword ptr [rbp - 896]
	vmovss xmm2, dword ptr [rbp - 888]
	vsubss xmm1, xmm1, dword ptr [r14 + 28]
	vsubss xmm0, xmm0, dword ptr [r14 + 24]
	vsubss xmm2, xmm2, dword ptr [r14 + 32]
	vmulss xmm1, xmm1, xmm1
	vfmadd231ss xmm1, xmm0, xmm0
	vmovss xmm0, dword ptr [rip + int_240a20]
	vfmadd231ss xmm1, xmm2, xmm2
	vucomiss xmm0, xmm1
	ja .La7347
.La73b1:
	mov rdx, qword ptr [rbp - 192]
	mov rdi, r15
	lea r15, [rbp - 5808]
	lea r12, [r14 + 16]
	mov rsi, r15
	call capture_entity_pose
	mov rdi, r12
	mov rsi, r15
	call is_same_pose_source
	test eax, eax
	je .La741a
	test bl, bl
	je .La7403
	vmovups ymm0, ymmword ptr [rbp - 5808]
	vmovups ymm1, ymmword ptr [rbp - 5792]
	vmovups ymmword ptr [r12 + 16], ymm1
	vmovups ymmword ptr [r12], ymm0
	jmp .La7347
.La7403:
	mov rdi, r12
	lea rsi, [rbp - 5808]
	call is_pose_nearly_equal
	test eax, eax
	jne .La7347
.La741a:
	mov rax, qword ptr [rbp - 160]
	mov rcx, qword ptr [rbp - 192]
	mov rdi, r14
	xor edx, edx
	mov rsi, qword ptr [rax]
	call get_entity_history_record
	jmp .La7347
.La743a:
	cmp qword ptr [rip + rewind_paint_texture], 0
	jne .La746c
	lea rdi, [rip + rewind_paint_texture]
	mov esi, 512
	mov edx, 512
	mov dword ptr [rip + rewind_texture_index], 0
	call create_paint_texture
	test eax, eax
	je .La9562
.La746c:
	vmovss xmm2, dword ptr [rip + int_23ffc8]
	vmovss xmm4, dword ptr [rip + int_240980]
	mov rcx, qword ptr [rip + rewind_long_2f5bc8]
	xor eax, eax
	lea r12, [rbp - 5808]
	mov qword ptr [rbp - 936], rcx
	push 3
	pop rbx
.La7496:
	mov qword ptr [rbp - 944], rax
	cmp eax, 2
	je .La69ad
	mov eax, dword ptr [rip + rewind_texture_index]
	cmp eax, 511
	ja .La69ad
	mov edx, dword ptr [rip + rewind_texture_index]
	vmovss xmm5, dword ptr [rip + int_2401d4]
	vxorps xmm1, xmm1, xmm1
	lea eax, [rdx + 1]
	mov rcx, rdx
	mov dword ptr [rip + rewind_texture_index], eax
	mov eax, edx
	and eax, 127
	vcvtsi2ss xmm0, xmm15, eax
	vaddss xmm3, xmm0, dword ptr [rip + int_240138]
	vmovss xmm0, dword ptr [rip + int_23fd10]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x79,0x99,0x1d,0x19,0x8a,0x19,0x00
.else
	.byte 0xc4,0xe2,0x79,0x99,0x1d,0x5e,0x8d,0x19,0x00
.endif
	vfmadd213ss xmm5, xmm3, xmm2
	vucomiss xmm3, xmm1
	vmovaps xmm1, xmm3
	vmovss dword ptr [rbp - 432], xmm3
	seta al
	ja .La7526
	vmovss xmm5, dword ptr [rip + int_2401d4]
	vmovss xmm1, dword ptr [rbp - 432]
	vfmadd213ss xmm5, xmm1, xmm0
.La7526:
	vaddss xmm0, xmm1, xmm0
	vmulss xmm6, xmm5, xmm5
	vmulss xmm7, xmm5, dword ptr [rip + int_24033c]
	mov r13d, dword ptr [rip + rewind_int_2f5bd0]
	mov rdx, rcx
	vmovss dword ptr [rbp - 296], xmm5
	vmovaps xmm5, xmm1
	vmulss xmm3, xmm1, xmm1
	xor ecx, ecx
	mov cl, al
	add ecx, ecx
	mov dword ptr [rbp - 692], ecx
	xor ecx, ecx
	vmovss dword ptr [rbp - 680], xmm0
	vmovss xmm0, dword ptr [rip + int_240848]
	vmovss dword ptr [rbp - 688], xmm6
	vbroadcastss xmm6, dword ptr [rip + int_2402b4]
	vmovss dword ptr [rbp - 672], xmm3
	imul r13d, edx
	add r13, qword ptr [rbp - 936]
	shr edx, 5
	and edx, -4
	mov qword ptr [rbp - 640], rdx
	mov qword ptr [rbp - 928], r13
	vmovss dword ptr [rbp - 684], xmm7
	vmovaps xmm1, xmm0
	vsubss xmm0, xmm0, xmm5
	vcmpltss xmm1, xmm5, xmm1
	vxorps xmm0, xmm0, xmm6
	vblendvps xmm0, xmm6, xmm0, xmm1
	vmovaps xmmword ptr [rbp - 960], xmm0
.La75cd:
	cmp rcx, 512
	je .La800e
	mov eax, ecx
	mov r14d, ecx
	mov qword ptr [rbp - 656], rcx
	and eax, 127
	shr r14d, 7
	or r14d, dword ptr [rbp - 640]
	vcvtsi2ss xmm0, xmm15, eax
	vaddss xmm0, xmm0, dword ptr [rip + int_240138]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x69,0x99,0x05,0xfb,0x91,0x19,0x00
.else
	.byte 0xc4,0xe2,0x69,0x99,0x05,0x3c,0x95,0x19,0x00
.endif
	imul r15d, r14d, 31
	vmovaps xmm1, xmm0
	vfmadd213ss xmm1, xmm0, dword ptr [rbp - 672]
	vsqrtss xmm3, xmm1, xmm1
	vaddss xmm1, xmm3, dword ptr [rip + int_23fd90]
	cmp r14d, 11
	ja .La7865
	vaddss xmm2, xmm1, xmm1
	xor eax, eax
	cmp r14d, 8
	lea rcx, [rip + rewind_data_243fd0]
	lea edi, [r15 + 101]
	mov esi, ebx
	vmovss dword ptr [rbp - 144], xmm3
	setb al
	xor edx, edx
	vmulss xmm1, xmm1, xmm2
	vcmpltss xmm2, xmm4, xmm3
	vandps xmm1, xmm2, xmm1
	vmovaps xmmword ptr [rbp - 112], xmm1
	vmovss xmm1, dword ptr [rcx + 4*rax]
	vmulss xmm0, xmm0, xmm1
	vmulss xmm1, xmm1, dword ptr [rbp - 432]
	vmovss dword ptr [rbp - 80], xmm0
	vaddss xmm0, xmm0, dword ptr [rip + int_2405d4]
	vmovss dword ptr [rbp - 64], xmm1
	call get_fractal_noise
	vmovss dword ptr [rbp - 128], xmm0
	vmovss xmm0, dword ptr [rbp - 64]
	lea edi, [r15 + 102]
	mov esi, ebx
	xor edx, edx
	vaddss xmm1, xmm0, dword ptr [rip + int_2403d0]
	vmovss xmm0, dword ptr [rbp - 80]
	call get_fractal_noise
	vmovss xmm1, dword ptr [rip + int_24022c]
	lea edi, [r15 + 103]
	vaddss xmm2, xmm1, dword ptr [rbp - 128]
	vaddss xmm4, xmm0, xmm1
	cmp r14d, 7
	ja .La7b3d
	vmovss xmm1, dword ptr [rip + int_2405d8]
	vmovss xmm3, dword ptr [rip + int_23ff68]
	vmovss dword ptr [rbp - 160], xmm2
	vmulss xmm0, xmm2, xmm1
	vmulss xmm1, xmm4, xmm1
	vfmadd231ss xmm1, xmm3, dword ptr [rbp - 64]
	vfmadd231ss xmm0, xmm3, dword ptr [rbp - 80]
	push 5
	pop rsi
	push 1
	pop rdx
	vmovss dword ptr [rbp - 208], xmm4
	call get_fractal_noise
	vaddss xmm0, xmm0, dword ptr [rip + int_2408d8]
	vmovss xmm2, dword ptr [rbp - 80]
	vmovss xmm1, dword ptr [rbp - 64]
	add r15d, 104
	mov esi, ebx
	xor edx, edx
	mov edi, r15d
	vmovss dword ptr [rbp - 128], xmm0
	vmovss xmm0, dword ptr [rip + int_23ffdc]
	vfmadd213ss xmm2, xmm0, dword ptr [rbp - 160]
	vfmsub213ss xmm1, xmm0, dword ptr [rbp - 208]
	vmovaps xmm0, xmm2
	call get_fractal_noise
	vaddss xmm2, xmm0, dword ptr [rip + int_24022c]
	vmovss xmm0, dword ptr [rip + int_24092c]
	vmovss xmm1, dword ptr [rbp - 144]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x79,0x99,0x0d,0x8a,0x8e,0x19,0x00
.else
	.byte 0xc4,0xe2,0x79,0x99,0x0d,0xcf,0x91,0x19,0x00
.endif
	vmovss xmm0, dword ptr [rbp - 128]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x69,0xb9,0x0d,0xe4,0x87,0x19,0x00
.else
	.byte 0xc4,0xe2,0x69,0xb9,0x0d,0x29,0x8b,0x19,0x00
.endif
	vmovss dword ptr [rbp - 80], xmm2
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x79,0xb9,0x0d,0x4a,0x88,0x19,0x00
.else
	.byte 0xc4,0xe2,0x79,0xb9,0x0d,0x8f,0x8b,0x19,0x00
.endif
	vmovss xmm0, dword ptr [rip + int_240858]
	vsubss xmm2, xmm1, dword ptr [rbp - 112]
	vmovss xmm1, dword ptr [rip + int_2406a0]
	vmovss dword ptr [rbp - 144], xmm2
	call smoothstep_range
	xor eax, eax
	cmp r14d, 4
	vmovss dword ptr [rbp - 64], xmm0
	lea rcx, [rip + rewind_data_242fb0]
	vmovss xmm0, dword ptr [rip + int_23fc34]
	vmovss xmm1, dword ptr [rbp - 128]
	vmovss xmm2, dword ptr [rbp - 144]
	setb al
	vfmadd213ss xmm1, xmm0, dword ptr [rcx + 4*rax]
	vmovss xmm0, dword ptr [rbp - 80]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x79,0xb9,0x0d,0xce,0x90,0x19,0x00
.else
	.byte 0xc4,0xe2,0x79,0xb9,0x0d,0x0f,0x94,0x19,0x00
.endif
	vmovss xmm0, dword ptr [rip + int_240764]
	vmovss dword ptr [rbp - 128], xmm1
	vmovss xmm1, dword ptr [rip + int_23ffdc]
	call smoothstep_range
	vmovss xmm1, dword ptr [rbp - 128]
	mov rdi, r12
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x79,0xb9,0x0d,0x63,0x91,0x19,0x00
.else
	.byte 0xc4,0xe2,0x79,0xb9,0x0d,0xa4,0x94,0x19,0x00
.endif
	vmovss dword ptr [rbp - 128], xmm1
	vmovaps xmm0, xmm1
	vmovss xmm1, dword ptr [rbp - 64]
	call sample_color_ramp
	vmovss xmm0, dword ptr [rip + int_240138]
	vmovss xmm1, dword ptr [rip + int_23fd10]
	vmovss xmm2, dword ptr [rbp - 128]
	call smoothstep_range
	vmovss xmm1, dword ptr [rip + int_2408dc]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x71,0x99,0x05,0x41,0x84,0x19,0x00
.else
	.byte 0xc4,0xe2,0x71,0x99,0x05,0x8a,0x87,0x19,0x00
.endif
	vmulss xmm1, xmm0, dword ptr [rbp - 64]
	jmp .La7fda
.La7865:
	lea eax, [r15 + 100]
	mov dword ptr [rbp - 112], eax
	cmp r14d, 13
	ja .La7c28
	xor eax, eax
	cmp r14d, 12
	sete al
	xor r12d, r12d
	lea eax, [rax + 4*rax + 6]
	vcvtsi2ss xmm1, xmm15, eax
	vaddss xmm0, xmm0, dword ptr [rip + int_23fd10]
	lea eax, [r15 + 101]
	mov dword ptr [rbp - 168], eax
	lea eax, [r15 + 103]
	mov dword ptr [rbp - 240], eax
	lea eax, [r15 + 104]
	mov dword ptr [rbp - 216], eax
	lea eax, [r15 + 102]
	add r15d, 105
	mov dword ptr [rbp - 464], eax
	mov qword ptr [rbp - 328], r15
	vmovss dword ptr [rbp - 208], xmm1
	vmulss xmm0, xmm0, xmm1
	vmulss xmm1, xmm1, dword ptr [rbp - 680]
	vcvttss2si r13d, xmm0
	vmovss dword ptr [rbp - 288], xmm0
	vxorps xmm0, xmm0, xmm0
	vmovss dword ptr [rbp - 264], xmm0
	dec r13d
	vcvttss2si ebx, xmm1
	vmovss dword ptr [rbp - 320], xmm1
	vxorps xmm1, xmm1, xmm1
	dec ebx
.La7906:
	mov eax, r12d
	xor edx, edx
	push 3
	pop rcx
	div ecx
	cmp r12d, 9
	je .La7dab
	lea eax, [rax + 2*rax]
	mov r15d, r13d
	mov cl, 3
	vmovss dword ptr [rbp - 80], xmm1
	vmovss xmm1, dword ptr [rip + int_240234]
	sub r15d, eax
	movzx eax, r12b
	div cl
	add r15d, r12d
	mov edx, dword ptr [rbp - 112]
	vcvtsi2ss xmm0, xmm15, r15d
	mov edi, r15d
	vaddss xmm0, xmm0, xmm1
	vmovss dword ptr [rbp - 64], xmm0
	movzx r14d, al
	add r14d, ebx
	mov esi, r14d
	call hash_noise_value
	vmovaps xmm1, xmm0
	vmovss xmm0, dword ptr [rip + int_24099c]
	mov edx, dword ptr [rbp - 168]
	mov edi, r15d
	mov esi, r14d
	vfmadd213ss xmm1, xmm0, dword ptr [rbp - 64]
	vcvtsi2ss xmm0, xmm15, r14d
	vaddss xmm0, xmm0, dword ptr [rip + int_240234]
	vmovss dword ptr [rbp - 64], xmm1
	vmovss dword ptr [rbp - 128], xmm0
	call hash_noise_value
	vmovss xmm1, dword ptr [rbp - 128]
	vmovss xmm2, dword ptr [rbp - 208]
	mov edx, dword ptr [rbp - 240]
	mov edi, r15d
	mov esi, r14d
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x71,0x99,0x05,0xe2,0x8f,0x19,0x00
.else
	.byte 0xc4,0xe2,0x71,0x99,0x05,0x23,0x93,0x19,0x00
.endif
	vmovss xmm1, dword ptr [rbp - 64]
	vdivss xmm3, xmm1, xmm2
	vmovss xmm1, dword ptr [rip + int_23ffc8]
	vmovss dword ptr [rbp - 160], xmm0
	vdivss xmm0, xmm0, xmm2
	vaddss xmm3, xmm3, xmm1
	vmovss dword ptr [rbp - 128], xmm3
	vaddss xmm0, xmm0, xmm1
	vmovss dword ptr [rbp - 144], xmm0
	call hash_noise_value
	vmovss xmm1, dword ptr [rbp - 144]
	vmovss xmm2, dword ptr [rbp - 128]
	vmulss xmm1, xmm1, xmm1
	vfmadd231ss xmm1, xmm2, xmm2
	vmovss xmm2, dword ptr [rip + rewind_int_240930]
	vsqrtss xmm1, xmm1, xmm1
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x69,0xa9,0x0d,0x10,0x8f,0x19,0x00
.else
	.byte 0xc4,0xe2,0x69,0xa9,0x0d,0x51,0x92,0x19,0x00
.endif
	vucomiss xmm0, xmm1
	jbe .La7a2c
	vmovss xmm1, dword ptr [rbp - 80]
	jmp .La7b35
.La7a2c:
	mov edx, dword ptr [rbp - 216]
	mov edi, r15d
	mov esi, r14d
	call hash_noise_value
	mov edx, dword ptr [rbp - 464]
	mov edi, r15d
	mov esi, r14d
	vmovss dword ptr [rbp - 128], xmm0
	call hash_noise_value
	vmovss xmm1, dword ptr [rip + int_23ffc8]
	vmovss xmm5, dword ptr [rbp - 128]
	vmovss xmm3, dword ptr [rbp - 288]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x71,0x99,0x2d,0x63,0x87,0x19,0x00
.else
	.byte 0xc4,0xe2,0x71,0x99,0x2d,0xa8,0x8a,0x19,0x00
.endif
	vsubss xmm3, xmm3, dword ptr [rbp - 64]
	vmovss xmm1, dword ptr [rbp - 320]
	vsubss xmm1, xmm1, dword ptr [rbp - 160]
	vmovaps xmm2, xmm5
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x51,0xad,0x15,0x7d,0x82,0x19,0x00
.else
	.byte 0xc4,0xe2,0x51,0xad,0x15,0xc6,0x85,0x19,0x00
.endif
	vsqrtss xmm2, xmm2, xmm2
	vmulss xmm4, xmm2, xmm3
	vfmsub231ss xmm4, xmm5, xmm1
	vmulss xmm1, xmm1, xmm2
	vmulss xmm2, xmm0, dword ptr [rip + int_240980]
	vfmadd231ss xmm1, xmm3, xmm5
	vbroadcastss xmm5, dword ptr [rip + int_240984]
	vmulss xmm2, xmm0, xmm2
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x69,0xa9,0x05,0x9d,0x8c,0x19,0x00
.else
	.byte 0xc4,0xe2,0x69,0xa9,0x05,0xde,0x8f,0x19,0x00
.endif
	vandps xmm2, xmm4, xmm5
	vmulss xmm2, xmm2, dword ptr [rip + int_240054]
	vandps xmm1, xmm1, xmm5
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x69,0xb9,0x0d,0x84,0x84,0x19,0x00
.else
	.byte 0xc4,0xe2,0x69,0xb9,0x0d,0xc9,0x87,0x19,0x00
.endif
	vmaxss xmm2, xmm1, xmm2
	vmulss xmm1, xmm0, dword ptr [rip + int_24099c]
	call smoothstep_range
	vmovss xmm1, dword ptr [rbp - 80]
	vucomiss xmm0, xmm1
	jbe .La7b35
	mov edi, r15d
	mov esi, r14d
	mov rdx, qword ptr [rbp - 328]
	vmovss dword ptr [rbp - 64], xmm0
	call hash_noise_value
	vmovss xmm2, dword ptr [rip + int_2408c0]
	vmovaps xmm1, xmm0
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x69,0xa9,0x0d,0xf4,0x8d,0x19,0x00
.else
	.byte 0xc4,0xe2,0x69,0xa9,0x0d,0x35,0x91,0x19,0x00
.endif
	vmovss dword ptr [rbp - 264], xmm1
	vmovss xmm1, dword ptr [rbp - 64]
.La7b35:
	inc r12d
	jmp .La7906
.La7b3d:
	vmovss xmm1, dword ptr [rip + int_23ff68]
	vmovss xmm5, dword ptr [rip + int_240034]
	vmovss xmm0, dword ptr [rbp - 80]
	vmulss xmm3, xmm2, xmm1
	vmulss xmm4, xmm4, xmm1
	vmovss xmm1, dword ptr [rbp - 64]
	vfmadd213ss xmm0, xmm5, xmm3
	vfmadd213ss xmm1, xmm5, xmm4
	push 5
	pop rsi
	xor edx, edx
	call get_fractal_noise
	vaddss xmm0, xmm0, dword ptr [rip + int_24022c]
	vmovss xmm1, dword ptr [rip + int_2407e0]
	vmulss xmm2, xmm0, dword ptr [rip + int_240840]
	vmovss dword ptr [rbp - 80], xmm0
	vmovss xmm0, dword ptr [rbp - 432]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x79,0xb9,0x15,0x97,0x85,0x19,0x00
.else
	.byte 0xc4,0xe2,0x79,0xb9,0x15,0xdc,0x88,0x19,0x00
.endif
	vmovss xmm0, dword ptr [rip + int_240848]
	call smoothstep_range
	vmovaps xmm1, xmm0
	vmovss xmm0, dword ptr [rip + int_2405fc]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x79,0x99,0x0d,0x35,0x84,0x19,0x00
.else
	.byte 0xc4,0xe2,0x79,0x99,0x0d,0x7a,0x87,0x19,0x00
.endif
	vmovss xmm0, dword ptr [rip + int_2402cc]
	vmovss dword ptr [rbp - 64], xmm1
	vmovss xmm1, dword ptr [rbp - 144]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x79,0x99,0x0d,0xb7,0x8a,0x19,0x00
.else
	.byte 0xc4,0xe2,0x79,0x99,0x0d,0xf8,0x8d,0x19,0x00
.endif
	vmovss xmm0, dword ptr [rbp - 80]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x79,0xb9,0x0d,0x45,0x80,0x19,0x00
.else
	.byte 0xc4,0xe2,0x79,0xb9,0x0d,0x8e,0x83,0x19,0x00
.endif
	vmovaps xmm0, xmmword ptr [rbp - 960]
	vsubss xmm2, xmm1, dword ptr [rbp - 112]
	vmovss xmm1, dword ptr [rip + int_240778]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x79,0xb9,0x15,0x47,0x84,0x19,0x00
.else
	.byte 0xc4,0xe2,0x79,0xb9,0x15,0x8c,0x87,0x19,0x00
.endif
	vxorps xmm0, xmm0, xmm0
	call smoothstep_range
	vmulss xmm1, xmm0, dword ptr [rip + int_23fd1c]
	vmulss xmm0, xmm1, dword ptr [rbp - 64]
	jmp .La7fc2
.La7c28:
	mov qword ptr [rbp - 328], r15
	cmp r14d, 14
	jne .La7de1
	vxorps xmm1, xmm1, xmm1
	vxorps xmm3, xmm3, xmm3
	xor r14d, r14d
	vmovaps xmmword ptr [rbp - 80], xmm1
	vmovss xmm1, dword ptr [rip + int_2401d4]
	vucomiss xmm0, xmm3
	seta al
	vmovaps xmm3, xmm1
	vfmadd213ss xmm3, xmm0, xmm2
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x71,0xa9,0x05,0xa6,0x80,0x19,0x00
.else
	.byte 0xc4,0xe2,0x71,0xa9,0x05,0xef,0x83,0x19,0x00
.endif
	vmovss dword ptr [rbp - 208], xmm3
	ja .La7c7c
	vmovss dword ptr [rbp - 208], xmm0
.La7c7c:
	vmovss xmm4, dword ptr [rip + int_2408bc]
	mov r14b, al
	mov rax, qword ptr [rbp - 328]
	or r14d, dword ptr [rbp - 692]
	xor ebx, ebx
	xor r13d, r13d
	lea r15d, [rax + 101]
	lea r12d, [rax + 102]
.La7ca2:
	vmovss dword ptr [rbp - 128], xmm4
	cmp r13, 7
	je .La7ee1
	mov edx, dword ptr [rbp - 112]
	mov edi, r13d
	mov esi, r14d
	call hash_noise_value
	vmovss xmm1, dword ptr [rip + int_24022c]
	lea rax, [rip + rewind_data_27e690]
	mov edi, r13d
	mov esi, r14d
	mov edx, r15d
	vaddss xmm0, xmm0, xmm1
	vaddss xmm0, xmm0, dword ptr [rbx + rax]
	vmovss dword ptr [rbp - 64], xmm0
	call hash_noise_value
	vaddss xmm0, xmm0, dword ptr [rip + int_24022c]
	lea rax, [rip + rewind_data_27e6ac]
	vmovss xmm1, dword ptr [rbp - 64]
	mov edi, r13d
	mov esi, r14d
	mov edx, r12d
	vaddss xmm0, xmm0, dword ptr [rbx + rax]
	vmovss dword ptr [rbp - 160], xmm0
	vmulss xmm0, xmm0, xmm0
	vfmadd231ss xmm0, xmm1, xmm1
	vsqrtss xmm0, xmm0, xmm0
	vmovss dword ptr [rbp - 144], xmm0
	call hash_noise_value
	vmovss xmm1, dword ptr [rip + int_23fff4]
	vmovss xmm3, dword ptr [rbp - 160]
	vmovss xmm2, dword ptr [rbp - 64]
	vmovss xmm4, dword ptr [rbp - 128]
	inc r13
	add rbx, 4
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x71,0x99,0x05,0x88,0x8a,0x19,0x00
.else
	.byte 0xc4,0xe2,0x71,0x99,0x05,0xc9,0x8d,0x19,0x00
.endif
	vmulss xmm1, xmm3, dword ptr [rbp - 296]
	vfmadd231ss xmm1, xmm2, dword ptr [rbp - 208]
	vmovss xmm2, dword ptr [rbp - 144]
	vdivss xmm1, xmm1, xmm2
	vsubss xmm0, xmm0, xmm1
	vmulss xmm1, xmm3, dword ptr [rip + int_240980]
	vmovaps xmm3, xmmword ptr [rbp - 80]
	vdivss xmm1, xmm1, xmm2
	vcmpltss xmm2, xmm0, xmm4
	vminss xmm4, xmm0, xmm4
	vaddss xmm1, xmm1, dword ptr [rip + int_240360]
	vblendvps xmm3, xmm3, xmm1, xmm2
	vmovaps xmmword ptr [rbp - 80], xmm3
	jmp .La7ca2
.La7dab:
	vmulss xmm0, xmm1, dword ptr [rbp - 264]
	mov r13, qword ptr [rbp - 928]
	lea r12, [rbp - 5808]
	vmovss dword ptr [rbp - 5800], xmm0
	vmovss dword ptr [rbp - 5804], xmm0
	vmovss dword ptr [rbp - 5808], xmm0
	push 3
	pop rbx
	jmp .La7fda
.La7de1:
	vaddss xmm1, xmm3, dword ptr [rip + int_240918]
	vmovss dword ptr [rbp - 144], xmm3
	vmovss xmm3, dword ptr [rip + int_2407dc]
	vmovss xmm2, dword ptr [rip + int_2405d4]
	mov edi, dword ptr [rbp - 112]
	vdivss xmm5, xmm0, xmm1
	vmovss xmm0, dword ptr [rbp - 432]
	vdivss xmm4, xmm0, xmm1
	vmovaps xmm0, xmm3
	vmovaps xmm1, xmm3
	vfmadd213ss xmm0, xmm5, xmm2
	vmovss dword ptr [rbp - 128], xmm5
	vfmadd213ss xmm1, xmm4, xmm2
	vmovss dword ptr [rbp - 80], xmm4
	call get_value_noise
	vmovss dword ptr [rbp - 64], xmm0
	vmovss xmm2, dword ptr [rip + int_2403d0]
	vmovss xmm3, dword ptr [rip + int_24066c]
	vmovss xmm0, dword ptr [rbp - 128]
	vmovss xmm1, dword ptr [rbp - 80]
	mov rdi, qword ptr [rbp - 328]
	add edi, 101
	vfmadd213ss xmm0, xmm3, xmm2
	vfmadd213ss xmm1, xmm3, xmm2
	call get_value_noise
	vmovss xmm2, dword ptr [rbp - 64]
	vmulss xmm1, xmm2, dword ptr [rip + int_23fc30]
	vmulss xmm1, xmm2, xmm1
	vmovss xmm2, dword ptr [rip + int_23ff64]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x69,0xa9,0x05,0xf1,0x8a,0x19,0x00
.else
	.byte 0xc4,0xe2,0x69,0xa9,0x05,0x32,0x8e,0x19,0x00
.endif
	vmovss xmm2, dword ptr [rbp - 144]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x71,0xa9,0x05,0xd8,0x85,0x19,0x00
.else
	.byte 0xc4,0xe2,0x71,0xa9,0x05,0x1d,0x89,0x19,0x00
.endif
	vmulss xmm1, xmm0, dword ptr [rip + int_240038]
	call smoothstep_range
	vmovaps xmm1, xmm0
	vmovss dword ptr [rbp - 64], xmm0
	vmovss xmm0, dword ptr [rip + int_240778]
	mov rdi, r12
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x71,0xa9,0x05,0x52,0x8a,0x19,0x00
.else
	.byte 0xc4,0xe2,0x71,0xa9,0x05,0x93,0x8d,0x19,0x00
.endif
	call sample_color_ramp
	vmovss xmm0, dword ptr [rbp - 64]
	vmulss xmm1, xmm0, dword ptr [rip + int_23ff64]
	jmp .La7fda
.La7ee1:
	vmovss xmm2, dword ptr [rbp - 208]
	vbroadcastss xmm1, dword ptr [rip + int_240af8]
	vmovaps xmm3, xmmword ptr [rbp - 80]
	lea eax, [r14 + 8*r14]
	mov rdi, qword ptr [rbp - 328]
	add edi, 103
	vmovaps xmm0, xmm2
	vfmadd213ss xmm0, xmm2, dword ptr [rbp - 688]
	vsqrtss xmm0, xmm0, xmm0
	vaddss xmm0, xmm0, dword ptr [rip + int_240918]
	vmovss dword ptr [rbp - 64], xmm0
	vmovss xmm0, dword ptr [rip + int_23ff88]
	vcmpltss xmm0, xmm0, xmm4
	vblendvps xmm0, xmm3, xmm1, xmm0
	vmovss xmm1, dword ptr [rbp - 684]
	vmovaps xmmword ptr [rbp - 80], xmm0
	vcvtsi2ss xmm0, xmm15, eax
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x69,0xb9,0x05,0xec,0x83,0x19,0x00
.else
	.byte 0xc4,0xe2,0x69,0xb9,0x05,0x31,0x87,0x19,0x00
.endif
	push 3
	pop rbx
	mov esi, ebx
	xor edx, edx
	call get_fractal_noise
	vaddss xmm1, xmm0, dword ptr [rip + int_24022c]
	vmovaps xmm0, xmmword ptr [rbp - 80]
	vmovss xmm2, dword ptr [rbp - 128]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x79,0x99,0x0d,0x69,0x88,0x19,0x00
.else
	.byte 0xc4,0xe2,0x79,0x99,0x0d,0xaa,0x8b,0x19,0x00
.endif
	vmovss xmm0, dword ptr [rip + int_23fe84]
	vmovss dword ptr [rbp - 80], xmm1
	vmovss xmm1, dword ptr [rip + int_2403e8]
	call smoothstep_range
	vmovss xmm1, dword ptr [rbp - 64]
	vmovss xmm2, dword ptr [rip + int_23fd10]
	mov r13, qword ptr [rbp - 928]
	lea r12, [rbp - 5808]
	vcmpltss xmm1, xmm1, dword ptr [rip + int_240470]
	vandps xmm1, xmm1, xmm2
	vmulss xmm1, xmm0, xmm1
	vmulss xmm0, xmm1, dword ptr [rbp - 80]
.La7fc2:
	vmovss dword ptr [rbp - 5800], xmm0
	vmovss dword ptr [rbp - 5804], xmm0
	vmovss dword ptr [rbp - 5808], xmm0
.La7fda:
	mov rdi, r12
	vmovss dword ptr [rbp - 5796], xmm1
	call pack_float_color
	vmovss xmm2, dword ptr [rip + int_23ffc8]
	vmovss xmm4, dword ptr [rip + int_240980]
	mov rcx, qword ptr [rbp - 656]
	mov dword ptr [r13 + 4*rcx], eax
	inc rcx
	jmp .La75cd
.La800e:
	mov rax, qword ptr [rbp - 944]
	inc eax
	jmp .La7496
.La801c:
	xor eax, eax
	jmp .La83ed
.La8023:
	lea rdi, [rbp - 400]
	call get_vehicle_ped_is_in
	test eax, eax
	je .La69de
	mov edi, eax
	mov r14d, eax
	call find_weapon_index
	and dword ptr [rbp - 528], 0
	vxorps xmm0, xmm0, xmm0
	xor r12d, r12d
	mov ecx, 0
	vmovups ymmword ptr [rbp - 5808], ymm0
	vmovups ymmword ptr [rbp - 5792], ymm0
	cmp eax, 63
	ja .La69fe
	xor r12d, r12d
	mov ecx, r14d
	push 3
	pop rdx
	mov edi, NATIVE_GET_PED_AMMO_TYPE_FROM_WEAPON
	lea rsi, [rbp - 400]
	xor r8d, r8d
	xor r9d, r9d
	vzeroupper
	call call_native_int
	mov r15, rax
	test r15d, r15d
	je .La69fc
	mov edi, r14d
	call is_current_weather_flagged
	test eax, eax
	je .La9571
.La80ac:
	lea rdi, [rbp - 400]
	mov esi, r15d
	call get_native_point_count
	mov r12d, 0
	mov ecx, 0
	cmp eax, 9999
	ja .La69fe
	vmovaps xmm1, xmmword ptr [rbp - 896]
	mov ecx, dword ptr [rbp - 528]
	vxorps xmm0, xmm0, xmm0
	mov r12d, eax
	vmovaps xmmword ptr [rbp - 5808], xmm0
	vmovaps xmmword ptr [rbp - 5792], xmm1
	mov dword ptr [rbp - 5776], r14d
	mov dword ptr [rbp - 5772], r15d
	mov dword ptr [rbp - 5768], ecx
	mov dword ptr [rbp - 5764], eax
	jmp .La69fe
.La8115:
	mov r12, qword ptr [rip + rewind_history_data]
	lea r14, [rbp - 5808]
	vxorps xmm0, xmm0, xmm0
	mov edi, NATIVE_GET_LAST_DRIVEN_VEHICLE
	xor esi, esi
	xor edx, edx
	xor ebx, ebx
	mov rcx, r14
	vmovups ymmword ptr [r14], ymm0
	vzeroupper
	call call_native_with_result
	push 2
	pop rdi
	lea rsi, [rbp - 256]
	call get_entity_pool_by_type
	mov rdi, r14
	mov r15, rax
	call get_entity_from_handle
	mov rdi, qword ptr [rbp - 368]
	lea rsi, [rbp - 896]
	mov qword ptr [rbp - 160], rax
	call get_entity_coords_3d
.La8176:
	cmp rbx, 347904
	je .La81e0
	cmp dword ptr [r12 + rbx + 16], 0
	je .La81a5
	cmp byte ptr [r12 + rbx + 29], 0
	jne .La81a5
	lea r14, [r12 + rbx]
	mov rdi, r14
	call resolve_recorded_vehicle
	test rax, rax
	jne .La81a5
	and dword ptr [r14 + 16], 0
.La81a5:
	add rbx, 10872
	jmp .La8176
.La81ae:
	mov rax, qword ptr [rbp - 80]
	mov qword ptr [rbp - 64], 0
	lea rcx, [rax + 1639664]
	mov qword ptr [rbp - 144], rcx
	mov rcx, qword ptr [rbp - 112]
	lea rax, [rax + 8*rcx + 1639672]
	mov qword ptr [rbp - 160], rax
	jmp .La83eb
.La81e0:
	mov qword ptr [rbp - 112], r12
	test r15, r15
	je .La6c1a
	mov eax, dword ptr [rbp - 256]
	xor r13d, r13d
	mov dword ptr [rbp - 128], 0
	mov qword ptr [rbp - 144], rax
.La8204:
	cmp r13, qword ptr [rbp - 144]
	jae .La6c1a
	cmp dword ptr [rbp - 128], 3
	jg .La6c1a
	mov rdi, r15
	mov esi, r13d
	push 2
	pop rdx
	call get_typed_pool_entry
	test rax, rax
	je .La832c
	mov r14, qword ptr [rbp - 360]
	mov rdi, rax
	lea rsi, [rbp - 896]
	lea rdx, [rbp - 528]
	mov qword ptr [rbp - 64], rax
	call get_squared_distance_to_entity
	vmovss dword ptr [rbp - 80], xmm0
	vaddss xmm0, xmm0, dword ptr [rip + int_24076c]
	mov rax, qword ptr [rbp - 112]
	xor ecx, ecx
	xor edx, edx
	xor r12d, r12d
.La826b:
	cmp rcx, 31
	ja .La82f9
	test rdx, rdx
	jne .La82f9
	mov esi, dword ptr [rax + 16]
	test esi, esi
	je .La82a0
	movzx edx, word ptr [rax + 24]
	cmp r13, rdx
	jne .La82c2
	mov rdi, qword ptr [r15 + 32]
	mov edx, dword ptr [rax + 12]
	cmp edx, dword ptr [rdi + 4*r13]
	mov edx, 0
	cmove rdx, rax
	jmp .La82c4
.La82a0:
	xor edx, edx
.La82a2:
	test r12, r12
	je .La82bd
	cmp dword ptr [r12 + 16], 0
	je .La82eb
	test esi, esi
	je .La82bd
	mov esi, dword ptr [rax + 20]
	cmp esi, dword ptr [r12 + 20]
	jbe .La82eb
.La82bd:
	mov r12, rax
	jmp .La82eb
.La82c2:
	xor edx, edx
.La82c4:
	cmp byte ptr [rax + 26], 0
	jne .La82eb
	cmp byte ptr [rax + 29], 0
	jne .La82eb
	cmp dword ptr [rax + 56], 2
	je .La82eb
	mov edi, dword ptr [rax + 20]
	cmp edi, 14400
	ja .La82a2
	vcvtsi2ss xmm1, xmm15, edi
	vucomiss xmm1, xmm0
	ja .La82a2
.La82eb:
	inc rcx
	add rax, 10872
	jmp .La826b
.La82f9:
	mov rcx, qword ptr [rbp - 64]
	cmp rcx, r14
	sete al
	cmp rcx, qword ptr [rbp - 160]
	sete bl
	or bl, al
	test rdx, rdx
	je .La8334
	vmovss xmm0, dword ptr [rbp - 80]
	or byte ptr [rdx + 26], bl
	vminss xmm0, xmm0, dword ptr [rip + int_2408bc]
	vcvttss2si rax, xmm0
	mov dword ptr [rdx + 20], eax
.La832c:
	inc r13
	jmp .La8204
.La8334:
	vmovss xmm0, dword ptr [rip + int_23fe14]
	vucomiss xmm0, dword ptr [rbp - 80]
	seta al
	test r12, r12
	je .La832c
	or al, bl
	je .La832c
	mov rdi, qword ptr [rbp - 64]
	call can_vehicle_take_damage_state
	test eax, eax
	je .La832c
	mov rdi, qword ptr [rbp - 64]
	call is_entity_owned_by_online
	test eax, eax
	jne .La832c
	mov ecx, 10872
	xor eax, eax
	mov rdi, r12
	rep stosb byte ptr es:[rdi], al
	mov r14, qword ptr [rbp - 64]
	mov rdi, r14
	call get_entity_model_hash
	mov qword ptr [r12], rax
	vmovss xmm0, dword ptr [rbp - 80]
	mov rcx, qword ptr [rbp - 112]
	inc dword ptr [rbp - 128]
	mov eax, dword ptr [r14 + 156]
	vminss xmm0, xmm0, dword ptr [rip + int_2408bc]
	mov dword ptr [r12 + 8], eax
	mov rax, qword ptr [r15 + 32]
	mov eax, dword ptr [rax + 4*r13]
	mov dword ptr [r12 + 12], eax
	vcvttss2si rax, xmm0
	mov word ptr [r12 + 24], r13w
	mov dword ptr [r12 + 20], eax
	mov byte ptr [r12 + 26], bl
	mov eax, dword ptr [rcx + 1456308]
	inc eax
	mov dword ptr [rcx + 1456308], eax
	mov dword ptr [r12 + 16], eax
	mov byte ptr [r12 + 38], 1
	jmp .La832c
.La83e3:
	mov qword ptr [rbp - 64], 0
.La83eb:
	mov al, 1
.La83ed:
	cmp dword ptr [rbp - 112], 7
	mov rcx, qword ptr [rbp - 192]
	mov rdx, qword ptr [rbp - 160]
	mov qword ptr [rdx], rcx
	jne .La8416
	mov rdx, qword ptr [rbp - 144]
	mov ecx, dword ptr [rdx]
	mov dword ptr [rip + rewind_int_2f5fb4], ecx
	and dword ptr [rdx], 0
.La8416:
	test al, al
	je .La8926
.La841e:
	vzeroupper
	call get_time_microseconds
	sub eax, dword ptr [rbp - 168]
	lea r14, [rbp - 5808]
	xor r15d, r15d
	mov dword ptr [rip + rewind_int_2f5dac], eax
	mov qword ptr [rbp - 64], 0
	mov rax, qword ptr [rip + rewind_history_data]
	mov qword ptr [rbp - 144], rax
	add rax, 1498344
	mov qword ptr [rbp - 80], rax
.La845c:
	cmp r15, 128
	je .La868b
	imul rax, r15, 80
	mov rcx, qword ptr [rbp - 80]
	mov rbx, r14
	cmp qword ptr [rcx + rax], 0
	lea r13, [rcx + rax]
	je .La848c
	mov rdi, r13
	call resolve_pose_entity
	mov r14, rax
	jmp .La848f
.La848c:
	xor r14d, r14d
.La848f:
	mov edi, dword ptr [r13 + 16]
	call get_history_state_by_id
	test r14, r14
	je .La8548
	mov r12, rax
	mov rax, qword ptr [rbp - 64]
	mov rdx, qword ptr [rbp - 192]
	mov rdi, r14
	mov rsi, rbx
	mov r14, rbx
	inc eax
	mov qword ptr [rbp - 64], rax
	call capture_entity_pose
	test r12, r12
	je .La8678
	mov rdi, r12
	mov rsi, r14
	call is_pose_nearly_equal
	test eax, eax
	je .La84ee
	mov rdi, r12
	mov rsi, r14
	call is_same_pose_source
	test eax, eax
	jne .La8683
.La84ee:
	cmp word ptr [r13 + 22], 0
	je .La862e
	mov edi, dword ptr [r12 + 28]
	call get_history_state_by_id
	and word ptr [r13 + 22], 0
	vxorps xmm0, xmm0, xmm0
	xor ecx, ecx
	vxorps xmm1, xmm1, xmm1
.La8514:
	test rax, rax
	je .La855c
	cmp rcx, 3
	jae .La855c
	vmovss xmm2, dword ptr [r12 + 4*rcx + 8]
	vmovss xmm4, dword ptr [rbp + 4*rcx - 5800]
	vsubss xmm3, xmm2, dword ptr [rax + 4*rcx + 8]
	inc rcx
	vsubss xmm2, xmm4, xmm2
	vfmadd231ss xmm0, xmm3, xmm3
	vfmadd231ss xmm1, xmm2, xmm2
	jmp .La8514
.La8548:
	cmp qword ptr [r13], 0
	je .La8582
	xor eax, eax
	cmp word ptr [r13 + 20], 0
	setne al
	jmp .La8584
.La855c:
	vucomiss xmm1, dword ptr [rip + int_240918]
	vmovss xmm2, dword ptr [rip + int_2408bc]
	jbe .La85c0
	mov rcx, qword ptr [rbp - 5808]
	sub rcx, qword ptr [r12]
	js .La8597
	vcvtsi2ss xmm2, xmm15, rcx
	jmp .La85ac
.La8582:
	xor eax, eax
.La8584:
	add dword ptr [rip + rewind_int_2f5fb8], eax
	mov r14, rbx
	and qword ptr [r13], 0
	jmp .La8683
.La8597:
	mov rdx, rcx
	and ecx, 1
	shr rdx
	or rcx, rdx
	vcvtsi2ss xmm2, xmm15, rcx
	vaddss xmm2, xmm2, xmm2
.La85ac:
	vdivss xmm0, xmm0, xmm1
	vsqrtss xmm0, xmm0, xmm0
	vaddss xmm0, xmm0, dword ptr [rip + int_23ffc8]
	vmulss xmm2, xmm0, xmm2
.La85c0:
	mov r14, rbx
	test rax, rax
	je .La862e
	mov rcx, qword ptr [r12]
	mov rdx, rcx
	sub rdx, qword ptr [r13 + 24]
	js .La85dc
	vcvtsi2ss xmm1, xmm15, rdx
	jmp .La85f1
.La85dc:
	mov rsi, rdx
	and edx, 1
	shr rsi
	or rdx, rsi
	vcvtsi2ss xmm0, xmm15, rdx
	vaddss xmm1, xmm0, xmm0
.La85f1:
	vxorps xmm0, xmm0, xmm0
	mov r14, rbx
	vmaxss xmm0, xmm2, xmm0
	vucomiss xmm1, xmm0
	jbe .La862e
	vcvttss2si rdx, xmm0
	vsubss xmm0, xmm0, dword ptr [rip + int_240254]
	mov rsi, rdx
	sar rsi, 63
	vcvttss2si rdi, xmm0
	and rdi, rsi
	or rdi, rdx
	sub rcx, rdi
	mov qword ptr [r13 + 24], rcx
	inc rcx
	mov qword ptr [rax], rcx
.La862e:
	mov rax, qword ptr [rbp - 144]
	mov rax, qword ptr [rax + 2044240]
	cmp qword ptr [r12], rax
	jae .La8678
	vmovups ymm0, ymmword ptr [r12]
	vmovups ymm1, ymmword ptr [r12 + 16]
	mov rdi, r13
	lea rsi, [rbp - 896]
	vmovups ymmword ptr [rbp - 896], ymm0
	vmovups ymmword ptr [rbp - 880], ymm1
	mov qword ptr [rbp - 896], rax
	vzeroupper
	call push_history_state
.La8678:
	mov rdi, r13
	mov rsi, r14
	call push_history_state
.La8683:
	inc r15
	jmp .La845c
.La868b:
	mov rax, qword ptr [rbp - 192]
	mov rcx, qword ptr [rbp - 144]
	mov qword ptr [rcx + 2044240], rax
	mov rax, qword ptr [rbp - 64]
	mov dword ptr [rip + rewind_int_2f5fbc], eax
	mov eax, dword ptr [rbp - 128]
	mov dword ptr [rip + rewind_int_2f5db0], eax
	mov rax, qword ptr [rbp - 208]
	mov eax, dword ptr [rax + 1456300]
	mov dword ptr [rip + rewind_int_2f5db4], eax
	call get_time_microseconds
	sub eax, dword ptr [rbp - 176]
	mov dword ptr [rip + rewind_frame_time_us], eax
	mov eax, dword ptr [rip + rewind_frame_time_us]
	cmp eax, dword ptr [rip + rewind_longest_frame_us]
	jbe .La86fb
	mov eax, dword ptr [rip + rewind_frame_time_us]
	cmp eax, 100000
	jae .La86fb
	lea rax, [rip + rewind_frame_time_us]
	jmp .La8702
.La86fb:
	lea rax, [rip + rewind_longest_frame_us]
.La8702:
	mov eax, dword ptr [rax]
	mov dword ptr [rip + rewind_longest_frame_us], eax
.La870a:
	mov rax, qword ptr [rip + rewind_tracking_block]
	mov qword ptr [rbp - 64], rax
	test rax, rax
	je .La57bb
	cmp qword ptr [rip + camera_frame_data], 0
	je .La57bb
	mov rax, qword ptr [rbp - 88]
	mov rsi, qword ptr [rbp - 368]
	mov rdx, qword ptr [rbp - 360]
	lea r14, [rbp - 896]
	mov rdi, r14
	mov rax, qword ptr [rax + 8]
	mov qword ptr [rbp - 128], rax
	call capture_protected_entities
	mov rax, qword ptr [rbp - 64]
	mov r15, -1280
	xor r12d, r12d
	lea r13, [rbp - 5808]
	and dword ptr [rax + 2440], 0
.La8771:
	test r15, r15
	je .La87fd
	mov rax, qword ptr [rbp - 64]
	cmp dword ptr [rax + r15 + 2005320], 0
	je .La87f1
	mov rax, qword ptr [rbp - 64]
	mov rsi, r14
	mov rdx, r13
	lea rbx, [rax + r15 + 2005312]
	mov rdi, rbx
	call resolve_tracked_entity
	cmp dword ptr [rbx + 8], 0
	je .La87f1
	mov rcx, qword ptr [rbp - 64]
	lea rbx, [rcx + r15 + 2005296]
	cmp byte ptr [rbx + 68], 0
	je .La87e1
	test rax, rax
	je .La87d4
	lea edx, [r12 + 1]
	mov rdi, rbx
	mov rsi, rax
	call finish_ped_restore
	test eax, eax
	je .La87f1
.La87d4:
	mov rdi, rbx
	mov esi, r12d
	call clear_tracked_ped_record
	jmp .La87f1
.La87e1:
	mov rdi, rbx
	mov esi, r12d
	mov rdx, r14
	xor ecx, ecx
	call restore_tracked_ped
.La87f1:
	add r15, 80
	inc r12d
	jmp .La8771
.La87fd:
	mov rax, qword ptr [rbp - 64]
	mov eax, dword ptr [rax + 2005320]
	test eax, eax
	je .La884f
	mov rcx, qword ptr [rbp - 64]
	mov rsi, qword ptr [rbp - 896]
	lea rbx, [rcx + 2005296]
	cmp dword ptr [rsi + 156], eax
	jne .La8833
	mov rdi, rbx
	xor edx, edx
	call finish_ped_restore
	test eax, eax
	je .La884f
.La8833:
	vxorps xmm0, xmm0, xmm0
	xor edi, edi
	vmovups ymmword ptr [rbx + 48], ymm0
	vmovups ymmword ptr [rbx + 32], ymm0
	vmovups ymmword ptr [rbx], ymm0
	vzeroupper
	call release_camera_override_slot
.La884f:
	mov eax, dword ptr [GAME_EB99614]
	mov rcx, qword ptr [rbp - 64]
	sub eax, dword ptr [rcx + 2102272]
	cmp eax, 300
	jne .La8a99
	push 3
	pop rdi
	lea rbx, [rbp - 624]
	mov rsi, rbx
	call get_entity_pool_by_type
	lea rcx, [rbp - 896]
	mov qword ptr [rbp - 88], rax
	mov rdi, qword ptr [rcx]
	add rdi, 64
	call get_entity_position
	mov r15d, dword ptr [rbx]
	lea rax, [rbp - 5808]
	xor r13d, r13d
	xor r12d, r12d
	vmovlps qword ptr [rax], xmm0
	vextractps dword ptr [rax + 8], xmm0, 2
.La88af:
	cmp r15d, r13d
	je .La8a92
	mov rdi, qword ptr [rbp - 88]
	mov esi, r13d
	push 3
	pop rdx
	call get_typed_pool_entry
	xor ebx, ebx
	test rax, rax
	je .La891e
	mov rdi, rax
	lea rsi, [rbp - 5808]
	lea rdx, [rbp - 528]
	mov r14, rax
	call get_squared_distance_to_entity
	vmovss xmm1, dword ptr [rip + int_240b04]
	vucomiss xmm1, xmm0
	jbe .La891e
	mov rdi, r14
	call get_entity_population_type
	cmp al, 2
	ja .La891e
	mov rdi, r14
	lea rsi, [rbp - 896]
	call is_ped_recordable
	test eax, eax
	je .La891e
	mov rdi, r14
	call has_ped_task_207
	mov ebx, eax
.La891e:
	add r12d, ebx
	inc r13d
	jmp .La88af
.La8926:
	mov rbx, qword ptr [rbp - 80]
	mov ecx, dword ptr [rbp - 256]
	xor r15d, r15d
	mov eax, dword ptr [rbx + 1639656]
	mov r13d, ecx
	cmp eax, ecx
	cmovb r15d, eax
	shr r13d, 4
	lea rax, [rbp - 544]
	add r13d, r15d
	mov dword ptr [rbx + 1639656], r15d
	mov dword ptr [rax], 64
	lea rax, [rbx + 1508584]
	inc r13d
	mov qword ptr [rbp - 112], rax
	cmp ecx, r13d
	cmovb r13d, ecx
	push 4
	pop r12
.La8976:
	cmp r15d, r13d
	jae .La841e
	mov rdi, qword ptr [rbp - 64]
	mov esi, r15d
	mov edx, r12d
	vzeroupper
	call get_typed_pool_entry
	test rax, rax
	je .La8a53
	mov rdi, rax
	lea rsi, [rbp - 624]
	lea rdx, [rbp - 896]
	mov r14, rax
	call get_squared_distance_to_entity
	vmovss xmm1, dword ptr [rip + int_2409a0]
	vucomiss xmm1, xmm0
	jbe .La8a53
	test byte ptr [r14 + 253], 64
	jne .La8a53
	mov rcx, qword ptr [rbp - 240]
	mov eax, r15d
	lea rdi, [r14 + 56]
	movzx ebx, word ptr [rbx + 2*rax + 1574120]
	mov rcx, qword ptr [rcx]
	mov eax, dword ptr [rcx + 4*rax]
	mov dword ptr [rbp - 144], eax
	call read_pointer_safely
	test rax, rax
	je .La8a4f
	cmp byte ptr [rax + 334], 1
	je .La8a4f
	test rbx, rbx
	je .La8a2c
	mov rax, qword ptr [rbp - 112]
	dec ebx
	shl rbx, 6
	cmp qword ptr [rax + rbx], r14
	jne .La8a2c
	add rbx, qword ptr [rbp - 112]
	mov eax, dword ptr [rbp - 144]
	cmp dword ptr [rbx + 12], eax
	je .La8a4f
.La8a2c:
	cmp dword ptr [rbp - 544], 0
	jle .La8a62
	mov esi, dword ptr [rbp - 144]
	mov rdi, r14
	lea rdx, [rbp - 528]
	call find_or_evict_record_entry
	test rax, rax
	je .La8a62
.La8a4f:
	mov rbx, qword ptr [rbp - 80]
.La8a53:
	inc r15d
	mov dword ptr [rbx + 1639656], r15d
	jmp .La8976
.La8a62:
	mov edx, dword ptr [rbp - 144]
	mov rcx, qword ptr [rbp - 64]
	mov rdi, r14
	mov esi, r15d
	lea r8, [rbp - 624]
	lea r9, [rbp - 544]
	call get_pose_cache_slot
	mov rbx, qword ptr [rbp - 80]
	mov r15d, dword ptr [rbx + 1639656]
	jmp .La8a53
.La8a92:
	mov dword ptr [rip + rewind_int_2f5fc4], r12d
.La8a99:
	mov rdi, qword ptr [rbp - 368]
	call get_ped_component_value_1a491f
	mov rcx, qword ptr [rbp - 64]
	cmp eax, dword ptr [rcx + 2102276]
	jne .La8abd
	mov rax, qword ptr [rbp - 64]
	mov eax, dword ptr [rax + 2102272]
	jmp .La8ad3
.La8abd:
	mov eax, 4294966696
	add eax, dword ptr [GAME_EB99614]
	mov rcx, qword ptr [rbp - 64]
	mov dword ptr [rcx + 2102272], eax
.La8ad3:
	mov ecx, dword ptr [GAME_EB99614]
	sub ecx, eax
	cmp ecx, 599
	ja .La8ae9
	call clear_world_effects_for_rewind
.La8ae9:
	mov rax, qword ptr [rbp - 64]
	cmp dword ptr [rax + 2436], 0
	je .La8b0b
	mov rax, qword ptr [rbp - 64]
	mov rcx, qword ptr [rbp - 128]
	cmp rcx, qword ptr [rax + 2416]
	jb .La57bb
.La8b0b:
	mov rbx, qword ptr [rip + camera_frame_data]
	lea rdi, [rip + int_2c99d0]
	call swap_triple_buffer_slot
	mov eax, eax
	mov ecx, dword ptr [GAME_EB99614]
	mov qword ptr [rbp - 320], 0
	mov dword ptr [rbp - 464], 0
	imul rax, rax, 5700
	lea rax, [rbx + rax + 1063392]
	sub ecx, dword ptr [rax]
	mov r12, rax
	mov rax, qword ptr [rbp - 64]
	mov dword ptr [rbp - 112], ecx
	mov ecx, dword ptr [rax + 2436]
	test ecx, ecx
	je .La8b7b
	mov rax, qword ptr [rbp - 64]
	mov esi, 302
	mov eax, dword ptr [rax + 2432]
	inc eax
	cdq
	idiv esi
	mov dword ptr [rbp - 464], edx
.La8b7b:
	mov edx, dword ptr [rbp - 464]
	mov rdi, qword ptr [rbp - 64]
	mov r8, qword ptr [rbp - 128]
	xor eax, eax
	cmp ecx, 302
	mov esi, 50000
	setl al
	add r12, 4
	xor r14d, r14d
	add eax, ecx
	movsxd rcx, edx
	mov dword ptr [rdi + 2432], edx
	mov dword ptr [rdi + 2436], eax
	xor edx, edx
	lea rbx, [rdi + 2097336]
	mov qword ptr [rdi + 8*rcx], r8
	mov eax, dword ptr [GAME_EB99610]
	mov dword ptr [rdi + 4*rcx + 2016760], eax
	mov eax, dword ptr [GAME_D578298]
	mov dword ptr [rdi + 4*rcx + 2015552], eax
	mov rax, r8
	sub rax, qword ptr [rdi + 2416]
	div rsi
	mov rax, r8
	mov qword ptr [rbp - 208], r12
	mov qword ptr [rbp - 216], rbx
	sub rax, rdx
	add rax, rsi
	mov qword ptr [rdi + 2416], rax
	imul rax, rcx, 928
	lea r15, [rdi + rax + 2448]
	mov qword ptr [rbp - 176], rax
	lea rax, [rdi + 2002896]
	mov qword ptr [rbp - 88], rax
	imul rax, rcx, 5696
	mov qword ptr [rbp - 160], r15
	lea rax, [rdi + rax + 282704]
	mov qword ptr [rbp - 192], rax
	lea rax, [rdi + 2099128]
	mov qword ptr [rbp - 168], rax
.La8c51:
	cmp r14, 28
	je .La9051
	imul rdx, r14, 40
	mov rcx, qword ptr [rbp - 88]
	mov rax, r14
	shl rax, 5
	lea r8, [r15 + rax]
	vmovups ymm0, ymmword ptr [rcx + rdx]
	mov qword ptr [rbp - 80], rdx
	vmovups ymmword ptr [r15 + rax], ymm0
	cmp dword ptr [r15 + rax + 8], 0
	je .La8cc1
	mov rdi, r8
	lea rsi, [rbp - 896]
	lea rdx, [rbp - 624]
	mov r12, r8
	vzeroupper
	call resolve_tracked_entity
	test rax, rax
	je .La8cc8
	mov rdi, rax
	mov r13, rax
	call is_ped_in_distant_fragment_state
	xor ecx, ecx
	cmp r14, 16
	setae cl
	cmp eax, ecx
	sete al
	jmp .La8ccd
.La8cc1:
	xor r13d, r13d
	xor eax, eax
	jmp .La8cd0
.La8cc8:
	xor r13d, r13d
	xor eax, eax
.La8ccd:
	mov r8, r12
.La8cd0:
	cmp r14, 15
	ja .La8d3f
	cmp dword ptr [rbp - 112], 3
	mov rdx, qword ptr [rbp - 192]
	setb cl
	imul rsi, r14, 356
	and al, cl
	lea rdi, [rdx + rsi]
	cmp al, 1
	jne .La8dcc
	mov rax, qword ptr [rbp - 208]
	mov eax, dword ptr [rax + rsi]
	cmp eax, dword ptr [r8 + 8]
	jne .La8dcc
	add rsi, qword ptr [rbp - 208]
	movzx eax, word ptr [rsi + 4]
	and word ptr [rdi + 4], 0
	test ax, ax
	je .La8dd1
	mov ecx, 356
	rep movsb byte ptr es:[rdi], byte ptr [rsi]
	mov rax, qword ptr [rbp - 320]
	inc eax
	mov qword ptr [rbp - 320], rax
	jmp .La8d47
.La8d3f:
	test al, al
	je .La8dd1
.La8d47:
	mov rdi, r8
	mov rsi, r13
	lea rdx, [rbp - 624]
	lea rcx, [rbp - 400]
	mov qword ptr [rbp - 144], r8
	vzeroupper
	call fill_ped_record_info
	cmp r14, 15
	ja .La9016
	vxorps xmm0, xmm0, xmm0
	mov edi, GAME_CODE_417710
	mov rsi, r13
	vmovups ymmword ptr [rbp - 5728], ymm0
	vmovups ymmword ptr [rbp - 5744], ymm0
	vmovups ymmword ptr [rbp - 5776], ymm0
	vmovups ymmword ptr [rbp - 5808], ymm0
	vzeroupper
	call get_ped_component
	test rax, rax
	je .La8ddb
	mov r12, rax
	mov qword ptr [rbp - 240], 0
	add r12, 24
	push 16
	pop r15
	mov dword ptr [rbp - 288], r15d
	jmp .La8df5
.La8dcc:
	and word ptr [rdi + 4], 0
.La8dd1:
	and dword ptr [r8 + 8], 0
	jmp .La9045
.La8ddb:
	mov qword ptr [rbp - 240], 0
	push 16
	pop r15
	mov dword ptr [rbp - 288], r15d
	xor eax, eax
	jmp .La8dfd
.La8df5:
	mov rdi, r12
	call read_pointer_safely
.La8dfd:
	mov rdi, rax
	mov r15, rax
	call is_valid_pointer
	test eax, eax
	je .La8ede
	add dword ptr [rbp - 288], -1
	setb al
	cmp dword ptr [rbp - 240], 4
	setl cl
	and cl, al
	cmp cl, 1
	jne .La8ede
	mov edi, GAME_CODE_417710
	mov rsi, r15
	call get_ped_component
	test rax, rax
	je .La8ede
	cmp byte ptr [r15 + 48], 4
	mov r12, rax
	jne .La8ed5
	mov edi, GAME_CODE_7975A0
	mov rsi, r15
	call get_ped_component
	test rax, rax
	jne .La8ed5
	movsxd rax, dword ptr [rbp - 240]
	mov edi, dword ptr [r12 + 336]
	movzx ecx, word ptr [r12 + 328]
	mov edx, dword ptr [r15 + 156]
	imul rax, rax, 28
	shr edi, 4
	and dil, 103
	lea rsi, [rbp + rax - 5792]
	mov dword ptr [rsi - 16], edx
	mov word ptr [rsi + 8], cx
	mov byte ptr [rsi + 10], dil
	mov byte ptr [rsi + 11], 0
	and qword ptr [rsi], 0
	lea rdi, [r12 + 96]
	mov rax, qword ptr [r12 + 80]
	mov qword ptr [rsi - 12], rax
	mov eax, dword ptr [r12 + 88]
	mov dword ptr [rsi - 4], eax
	call pack_quaternion_int16
	mov rax, qword ptr [rbp - 240]
	inc eax
	mov qword ptr [rbp - 240], rax
.La8ed5:
	add r12, 32
	jmp .La8df5
.La8ede:
	imul r15, r14, 112
	add r15, qword ptr [rbp - 216]
	xor r12d, r12d
.La8eec:
	cmp r12, 112
	je .La8fc5
	mov rax, qword ptr [rbp - 64]
	mov eax, dword ptr [rax + 4*r14 + 2102200]
	cmp eax, dword ptr [r13 + 156]
	jne .La8fc5
	mov edi, dword ptr [rbx + r12]
	test edi, edi
	je .La8fbc
	call get_entity_by_script_index
	test rax, rax
	je .La8fbc
	mov rdi, rax
	call get_ped_motion_object
	test rax, rax
	jne .La8fbc
	mov rsi, qword ptr [rbp - 64]
	lea rax, [rbx + r12]
	mov ecx, dword ptr [rsi + 2102264]
	lea edx, [rcx + 1]
	and ecx, 63
	mov dword ptr [rsi + 2102264], edx
	imul rcx, rcx, 48
	mov rsi, qword ptr [rbp - 168]
	vmovups xmm0, xmmword ptr [rax]
	vmovups xmm1, xmmword ptr [rax + 12]
	mov edx, dword ptr [r13 + 156]
	mov rax, qword ptr [rbp - 128]
	vmovups xmmword ptr [rbp - 516], xmm1
	vmovaps xmmword ptr [rbp - 528], xmm0
	mov qword ptr [rsi + rcx], rax
	mov dword ptr [rsi + rcx + 8], edx
	vmovaps xmm0, xmmword ptr [rbp - 528]
	vmovups xmmword ptr [rsi + rcx + 12], xmm0
	vmovups xmm0, xmmword ptr [rbp - 516]
	vmovups xmmword ptr [rsi + rcx + 24], xmm0
	mov byte ptr [rsi + rcx + 40], 0
	and dword ptr [rsi + rcx + 41], 0
	and dword ptr [rsi + rcx + 44], 0
	inc dword ptr [rip + rewind_int_2f5fc8]
.La8fbc:
	add r12, 28
	jmp .La8eec
.La8fc5:
	vmovups ymm0, ymmword ptr [rbp - 5808]
	vmovups ymm1, ymmword ptr [rbp - 5776]
	vmovups ymm2, ymmword ptr [rbp - 5744]
	vmovups ymm3, ymmword ptr [rbp - 5728]
	mov rcx, qword ptr [rbp - 64]
	vmovups ymmword ptr [r15 + 80], ymm3
	vmovups ymmword ptr [r15 + 64], ymm2
	vmovups ymmword ptr [r15 + 32], ymm1
	vmovups ymmword ptr [r15], ymm0
	mov r15, qword ptr [rbp - 160]
	mov eax, dword ptr [r13 + 156]
	mov dword ptr [rcx + 4*r14 + 2102200], eax
.La9016:
	mov r13, qword ptr [rbp - 80]
	add r13, qword ptr [rbp - 88]
	mov rdi, qword ptr [rbp - 144]
	vzeroupper
	call is_tracked_entity_persistent
	test eax, eax
	je .La903f
	mov rax, qword ptr [r13 + 32]
	test rax, rax
	cmove rax, qword ptr [rbp - 128]
	jmp .La9041
.La903f:
	xor eax, eax
.La9041:
	mov qword ptr [r13 + 32], rax
.La9045:
	inc r14
	add rbx, 112
	jmp .La8c51
.La9051:
	mov r14, qword ptr [rbp - 368]
	mov r12, qword ptr [rbp - 64]
	mov rax, qword ptr [rbp - 176]
	mov rdi, r14
	lea rbx, [r12 + rax + 3344]
	vzeroupper
	call get_entity_model_hash
	vmovss xmm0, dword ptr [r14 + 156]
	mov qword ptr [rbx], rax
	mov rdi, rbx
	lea rdx, [rbp - 400]
	xor ecx, ecx
	xor r15d, r15d
	vmovups xmmword ptr [rbx + 8], xmm0
	and qword ptr [rbx + 24], 0
	mov rsi, qword ptr [rbp - 368]
	call fill_ped_record_info
	mov rax, qword ptr [rbp - 320]
	mov dword ptr [rip + rewind_int_2f5b38], eax
	mov rdi, qword ptr [rbp - 368]
	add rdi, 64
	call get_entity_position
	mov rsi, qword ptr [rbp - 128]
	lea rdx, [rbp - 896]
	mov rdi, r12
	vmovaps xmmword ptr [rbp - 240], xmm0
	call record_ped_states
	mov ecx, dword ptr [rbp - 464]
	xor eax, eax
	mov r8, r12
	test ecx, ecx
	setg al
	neg eax
	or eax, 301
	add eax, ecx
	lea rcx, [r12 + 2021048]
	imul rax, rax, 928
	mov qword ptr [rbp - 320], rcx
	lea rcx, [r12 + 2020024]
	mov qword ptr [rbp - 216], rcx
	mov qword ptr [rbp - 288], rax
.La9124:
	mov r13, r8
	cmp r15, 512
	je .La9501
	mov edi, GAME_C7C2278
	mov qword ptr [rbp - 112], r15
	call read_game_global_pointer
	mov rbx, rax
	test rax, rax
	je .La9153
	mov r14, qword ptr [rbx]
	mov r12, qword ptr [rbx + 32]
	jmp .La9159
.La9153:
	xor r14d, r14d
	xor r12d, r12d
.La9159:
	mov rdi, r14
	call is_valid_pointer
	test eax, eax
	je .La91c1
	mov rdi, r12
	call is_valid_pointer
	test eax, eax
	je .La91c1
	mov eax, dword ptr [rbx + 12]
	cmp qword ptr [rbp - 112], rax
	jae .La91c1
	mov r15, qword ptr [rbp - 112]
	mov eax, dword ptr [r12 + 4*r15]
	andn eax, eax, dword ptr [rbx + 40]
	jne .La91c5
	mov eax, dword ptr [rbx + 8]
	imul rax, r15
	mov r14, qword ptr [r14 + rax + 8]
	and r14, -16
	mov rdi, r14
	call is_valid_pointer
	test eax, eax
	je .La94ef
	cmp byte ptr [r14 + 48], 4
	jne .La94ef
	mov eax, dword ptr [r14 + 156]
	jmp .La94f4
.La91c1:
	mov r15, qword ptr [rbp - 112]
.La91c5:
	xor r14d, r14d
	xor eax, eax
	mov r8, r13
.La91cd:
	cmp eax, dword ptr [r8 + 4*r15 + 2017968]
	je .La94e7
	mov dword ptr [r8 + 4*r15 + 2017968], eax
	test eax, eax
	je .La94e7
	lea rdi, [r14 + 64]
	mov r15, r8
	mov dword ptr [rbp - 208], eax
	call get_entity_position
	vmovaps xmmword ptr [rbp - 192], xmm0
	vsubps xmm0, xmm0, xmmword ptr [rbp - 240]
	vmovaps xmm1, xmm0
	call dot_product_4d
	mov edi, GAME_CODE_7975A0
	mov rsi, r14
	vmovss dword ptr [rbp - 168], xmm0
	call get_ped_component
	test rax, rax
	je .La9243
	add rax, 7944
	mov rdi, rax
	call read_pointer_safely
	mov rbx, rax
	jmp .La9245
.La9243:
	xor ebx, ebx
.La9245:
	mov rdi, rbx
	call is_valid_pointer
	test eax, eax
	je .La9262
	add rbx, 40
	mov rdi, rbx
	call read_pointer_safely
	mov r14, rax
	jmp .La9265
.La9262:
	xor r14d, r14d
.La9265:
	mov rdi, r14
	call is_valid_pointer
	xor r9d, r9d
	mov edx, 0
	test eax, eax
	je .La927d
	mov edx, dword ptr [r14 + 28]
.La927d:
	mov rbx, qword ptr [rbp - 288]
	mov rdi, qword ptr [rbp - 176]
	mov esi, 2093672
	mov r12d, 2093656
	xor r14d, r14d
	mov r8, r15
	mov dword ptr [rbp - 144], edx
.La92a2:
	cmp r14, 91
	ja .La94a3
	test r9d, r9d
	jne .La94a3
	cmp r14, 28
	mov rax, r8
	setae cl
	add rax, r12
	setne r15b
	and r15b, cl
	cmp r15b, 1
	jne .La93ce
	mov rcx, qword ptr [rbp - 128]
	sub rcx, qword ptr [rax]
	xor r9d, r9d
	cmp rcx, 4999999
	ja .La948b
	lea rax, [r8 + rsi]
.La92ee:
	mov r13d, dword ptr [rax]
	xor r9d, r9d
	test r13, r13
	je .La945b
	mov qword ptr [rbp - 88], rdi
	mov edi, r13d
	mov qword ptr [rbp - 80], rsi
	and edi, 131071
	call get_ped_by_pool_index
	test rax, rax
	je .La946a
	mov edx, dword ptr [rbp - 144]
	mov rsi, qword ptr [rbp - 80]
	mov rdi, qword ptr [rbp - 88]
	cmp dword ptr [rax + 156], r13d
	jne .La9476
	test edx, edx
	setne cl
	and r15b, cl
	cmp r15b, 1
	jne .La936b
	mov ecx, r13d
	and ecx, 1023
	imul rcx, rcx, 72
	add rcx, qword ptr [rbp - 320]
	cmp dword ptr [rcx], r13d
	jne .La947c
	cmp dword ptr [rcx + 8], edx
	jne .La947c
.La936b:
	add rax, 64
	mov rdi, rax
	call get_entity_position
	vmovaps xmm1, xmmword ptr [rbp - 192]
	vsubps xmm0, xmm1, xmm0
	vmovaps xmm1, xmm0
	call dot_product_4d
	vmovss xmm1, dword ptr [rip + int_2403d0]
	mov edx, dword ptr [rbp - 144]
	mov r8, qword ptr [rbp - 64]
	mov rsi, qword ptr [rbp - 80]
	mov rdi, qword ptr [rbp - 88]
	mov r9d, 0
	vucomiss xmm1, xmm0
	jbe .La948b
	vmovss xmm1, dword ptr [rbp - 168]
	xor r9d, r9d
	vucomiss xmm1, xmm0
	seta r9b
	jmp .La948b
.La93ce:
	xor r9d, r9d
	test edx, edx
	je .La948b
	mov r13, rsi
	mov qword ptr [rbp - 88], rdi
	add rdi, r8
	mov eax, 2448
	lea rsi, [r8 + rbx]
	mov qword ptr [rbp - 80], r12
	mov r12, r8
	add rdi, rax
	add rsi, rax
	call is_same_record_key
	test eax, eax
	je .La944d
	mov edx, dword ptr [rbp - 144]
	mov rax, rbx
	mov rsi, r13
	mov r8, r12
	cmp dword ptr [r12 + rbx + 2468], edx
	jne .La9461
	mov rdi, qword ptr [rbp - 88]
	mov r12, qword ptr [rbp - 80]
	mov rbx, rax
	mov r9d, 0
	cmp dword ptr [r8 + rdi + 2468], edx
	je .La948b
	mov rax, r14
	shl rax, 5
	add rax, qword ptr [rbp - 160]
	add rax, 8
	jmp .La92ee
.La944d:
	mov edx, dword ptr [rbp - 144]
	mov rsi, r13
	mov r8, r12
	jmp .La9464
.La945b:
	mov r8, qword ptr [rbp - 64]
	jmp .La948b
.La9461:
	mov rbx, rax
.La9464:
	mov r12, qword ptr [rbp - 80]
	jmp .La9484
.La946a:
	mov r8, qword ptr [rbp - 64]
	mov edx, dword ptr [rbp - 144]
	jmp .La9480
.La9476:
	mov r8, qword ptr [rbp - 64]
	jmp .La9488
.La947c:
	mov r8, qword ptr [rbp - 64]
.La9480:
	mov rsi, qword ptr [rbp - 80]
.La9484:
	mov rdi, qword ptr [rbp - 88]
.La9488:
	xor r9d, r9d
.La948b:
	inc r14
	add rsi, 40
	add r12, 40
	add rdi, 32
	add rbx, 32
	jmp .La92a2
.La94a3:
	mov r15, qword ptr [rbp - 112]
	mov esi, dword ptr [rbp - 208]
	test r9d, r9d
	je .La94e7
	mov eax, dword ptr [r8 + 2020016]
	mov rdi, qword ptr [rbp - 128]
	mov rdx, qword ptr [rbp - 216]
	lea ecx, [rax + 1]
	and eax, 63
	shl eax, 4
	mov dword ptr [r8 + 2020016], ecx
	mov qword ptr [rdx + rax], rdi
	mov dword ptr [rdx + rax + 8], esi
	and dword ptr [rdx + rax + 12], 0
	inc dword ptr [rip + rewind_int_2f5fd0]
.La94e7:
	inc r15
	jmp .La9124
.La94ef:
	xor r14d, r14d
	xor eax, eax
.La94f4:
	mov r8, qword ptr [rbp - 64]
	mov r15, qword ptr [rbp - 112]
	jmp .La91cd
.La9501:
	lea rbx, [rbp - 896]
	push 16
	pop r14
	vmovaps xmm0, xmmword ptr [rbp - 240]
	mov r15, qword ptr [rbp - 128]
	mov rdi, r13
	mov rsi, rbx
	xor ecx, ecx
	mov r8d, r14d
	xor r9d, r9d
	mov rdx, r15
	call select_peds_to_record
	push 12
	pop r8
	push 1
	pop r12
	vmovaps xmm0, xmmword ptr [rbp - 240]
	mov rdi, r13
	mov rsi, rbx
	mov rdx, r15
	mov ecx, r14d
	mov r9d, r12d
	call select_peds_to_record
	mov rdi, r13
	mov esi, r12d
	call write_rewind_marker_values
	jmp .La57bb
.La9562:
	mov dword ptr [rip + rewind_texture_index], 4294967295
	jmp .La69ad
.La9571:
	xor r12d, r12d
	push 5
	pop rdx
	lea rcx, [rbp - 896]
	mov edi, NATIVE_GET_PED_WEAPON_GUID_AT_ATTACH_POINT
	lea rsi, [rbp - 400]
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	test al, 1
	je .La69fc
	mov eax, dword ptr [rbp - 892]
	or eax, dword ptr [rbp - 896]
	je .La69fc
	mov eax, dword ptr [rbp - 884]
	or eax, dword ptr [rbp - 888]
	je .La69fc
	lea rsi, [rbp - 896]
	lea rdx, [rbp - 528]
	lea rdi, [rbp - 400]
	call query_position_native_bool
	mov ecx, 0
	test eax, eax
	je .La69fe
	jmp .La80ac
	.size update_time_rewind, . - update_time_rewind
.endif

// Checks whether rewind recording, playback or a recent sound is still active.
.ifndef FROM_C_is_rewind_busy
	.section .text.is_rewind_busy,"ax",@progbits
	.globl is_rewind_busy
	.type is_rewind_busy,@function
is_rewind_busy:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rax, qword ptr [rip + rewind_shared_state]
	push 1
	pop rbx
	test rax, rax
	je .Ladc9b
	cmp dword ptr [rax + 26676], 0
	jne .Ladcad
	cmp dword ptr [rax + 26684], 0
	jne .Ladcad
.Ladc9b:
	call is_camera_system_ready
	test eax, eax
	jne .Ladcad
	call has_pending_rewind_restores
	test eax, eax
	je .Ladcb6
.Ladcad:
	mov eax, ebx
	add rsp, 8
	pop rbx
	pop rbp
	ret
.Ladcb6:
	xor ebx, ebx
	push 20
	pop rax
	lea rcx, [rip + effect_entity_slots]
.Ladcc2:
	cmp rax, 212
	je .Ladcad
	cmp byte ptr [rax + rcx], 0
	je .Ladce8
	mov edx, dword ptr [rip + menu_frame_counter]
	sub edx, dword ptr [rax + rcx - 4]
	xor esi, esi
	cmp edx, 601
	setb sil
	or ebx, esi
.Ladce8:
	add rax, 24
	jmp .Ladcc2
	.size is_rewind_busy, . - is_rewind_busy
.endif

// Packs times and a flag into one status word.
.ifndef FROM_C_pack_rewind_status_code
	.section .text.pack_rewind_status_code,"ax",@progbits
	.globl pack_rewind_status_code
	.type pack_rewind_status_code,@function
pack_rewind_status_code:
	test rdi, rdi
	je .L198ce0
	mov ecx, edx
	mov r8d, 1000
	mov rax, rsi
	xor edx, edx
	add rdi, 999
	div r8
	xor edx, edx
	mov rsi, rax
	mov rax, rdi
	div r8
	shl esi, 16
	xor edx, edx
	test ecx, ecx
	setne dl
	shl edx, 15
	or edx, eax
	or edx, esi
	jmp .L198ce2
.L198ce0:
	xor edx, edx
.L198ce2:
	mov dword ptr [rip + int_2f5ae4], edx
	ret
	.size pack_rewind_status_code, . - pack_rewind_status_code
.endif

// Sets the earlier time scale back once the rewind slow motion ends.
.ifndef FROM_C_restore_time_scale_after_rewind
	.section .text.restore_time_scale_after_rewind,"ax",@progbits
	.globl restore_time_scale_after_rewind
	.type restore_time_scale_after_rewind,@function
restore_time_scale_after_rewind:
	cmp dword ptr [rdi + 26676], 0
	je .L198d59
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	vmovss xmm0, dword ptr [GAME_AFAB484]
	mov rbx, rdi
	vucomiss xmm0, dword ptr [rip + int_240764]
	jne .L198d26
	jp .L198d26
	vmovss xmm0, dword ptr [rbx + 26672]
	call set_rain_level
	vmovss xmm0, dword ptr [GAME_AFAB484]
.L198d26:
	vucomiss xmm0, dword ptr [rip + int_240764]
	jne .L198d46
	jp .L198d46
	vmovss xmm0, dword ptr [rbx + 26672]
	vucomiss xmm0, dword ptr [rip + int_240764]
	jne .L198d53
	jp .L198d53
.L198d46:
	and dword ptr [rbx + 26676], 0
	inc dword ptr [rip + rewind_int_2f5b18]
.L198d53:
	add rsp, 8
	pop rbx
	pop rbp
.L198d59:
	ret
	.size restore_time_scale_after_rewind, . - restore_time_scale_after_rewind
.endif

// Undoes the suspended state of the player entity after a rewind.
.ifndef FROM_C_restore_player_after_rewind
	.section .text.restore_player_after_rewind,"ax",@progbits
	.globl restore_player_after_rewind
	.type restore_player_after_rewind,@function
restore_player_after_rewind:
	cmp dword ptr [rdi + 26684], 0
	je .L198da6
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 24
	mov rbx, rdi
	lea rdi, [rbp - 32]
	call get_player_ped
	test rax, rax
	je .L198da0
	lea rdi, [rbp - 32]
	call get_entity_from_handle
	test rax, rax
	je .L198da0
	add rbx, 26684
	push 1
	pop rsi
	mov rdi, rax
	mov rdx, rbx
	call set_entity_suspended_for_rewind
.L198da0:
	add rsp, 24
	pop rbx
	pop rbp
.L198da6:
	ret
	.size restore_player_after_rewind, . - restore_player_after_rewind
.endif

// Unsure: returns whether a global pointer is set.
.ifndef FROM_C_is_camera_system_ready
	.section .text.is_camera_system_ready,"ax",@progbits
	.globl is_camera_system_ready
	.type is_camera_system_ready,@function
is_camera_system_ready:
	xor eax, eax
	cmp qword ptr [rip + rewind_long_2e0da8], 0
	setne al
	ret
	.size is_camera_system_ready, . - is_camera_system_ready
.endif

// Removes ghost tints, screen tint and camera override when the rewind ends.
.ifndef FROM_C_stop_rewind_visuals
	.section .text.stop_rewind_visuals,"ax",@progbits
	.globl stop_rewind_visuals
	.type stop_rewind_visuals,@function
stop_rewind_visuals:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 24
	mov ebx, edi
	test edi, edi
	je .L198dfd
	cmp dword ptr [rip + rewind_screen_tint], 0
	je .L198dfd
	xor r14d, r14d
	lea r15, [rbp - 48]
.L198dd8:
	cmp r14d, 3
	je .L198dfd
	mov edi, r14d
	mov rsi, r15
	call get_rewind_ghost_entity
	test rax, rax
	je .L198df8
	mov rdi, rax
	xor esi, esi
	call set_ghost_glow
.L198df8:
	inc r14d
	jmp .L198dd8
.L198dfd:
	xor edi, edi
	xor r14d, r14d
	call set_rewind_screen_tint
	mov dword ptr [rip + rewind_int_2f5b20], r14d
	mov dword ptr [rip + rewind_int_2f5b24], r14d
	mov dword ptr [rip + rewind_int_2f5b28], r14d
	test ebx, ebx
	je .L198eab
	call is_camera_system_ready
	test eax, eax
	je .L198eab
	mov rax, qword ptr [rip + camera_frame_data]
	test rax, rax
	je .L198e49
	mov ecx, dword ptr [rax + 1668]
	mov edx, dword ptr [rax + 1664]
	cmp ecx, edx
	jne .L198e5e
.L198e49:
	xor edi, edi
	xor esi, esi
	xor edx, edx
	add rsp, 24
	pop rbx
	pop r14
	pop r15
	pop rbp
	jmp update_rewind_ghosts
.L198e5e:
	cmp dword ptr [rip + is_menu_shutting_down], 0
	je .L198e71
	mov eax, dword ptr [rax + 1672]
	test eax, eax
	je .L198e49
.L198e71:
	xor ebx, ebx
	lea r14, [rbp - 48]
	push 4
	pop r15
.L198e7b:
	cmp ebx, 3
	je .L198eab
	mov edi, ebx
	mov rsi, r14
	call get_rewind_ghost_entity
	test rax, rax
	je .L198ea7
	mov edi, NATIVE_SET_ENTITY_ALPHA
	mov rsi, r14
	mov edx, r15d
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
.L198ea7:
	inc ebx
	jmp .L198e7b
.L198eab:
	add rsp, 24
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size stop_rewind_visuals, . - stop_rewind_visuals
.endif

// Checks whether any saved special state still needs restoring.
.ifndef FROM_C_has_pending_rewind_restores
	.section .text.has_pending_rewind_restores,"ax",@progbits
	.globl has_pending_rewind_restores
	.type has_pending_rewind_restores,@function
has_pending_rewind_restores:
	mov rcx, qword ptr [rip + rewind_tracking_block]
	xor eax, eax
	test rcx, rcx
	je .L198ed9
	cmp dword ptr [rcx + 2005320], 0
	je .L198ed9
	xor eax, eax
	cmp byte ptr [rcx + 2005364], 0
	sete al
.L198ed9:
	lea rdx, [rcx + 2004084]
	xor esi, esi
.L198ee2:
	test rcx, rcx
	je .L198f07
	cmp rsi, 16
	jae .L198f07
	cmp dword ptr [rdx - 44], 0
	je .L198efe
	xor edi, edi
	cmp byte ptr [rdx], 0
	sete dil
	or eax, edi
.L198efe:
	inc rsi
	add rdx, 80
	jmp .L198ee2
.L198f07:
	ret
	.size has_pending_rewind_restores, . - has_pending_rewind_restores
.endif

// Clears the tracking tables and counters of the rewind system.
.ifndef FROM_C_reset_rewind_tracking
	.section .text.reset_rewind_tracking,"ax",@progbits
	.globl reset_rewind_tracking
	.type reset_rewind_tracking,@function
reset_rewind_tracking:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov rbx, qword ptr [rip + rewind_tracking_block]
	test rbx, rbx
	je .L198fce
	mov eax, 2004084
.L198f24:
	cmp rax, 2005364
	je .L198f41
	xor ecx, ecx
	cmp byte ptr [rbx + rax], 3
	setae cl
	lea ecx, [rcx + 2*rcx]
	mov byte ptr [rbx + rax], cl
	add rax, 80
	jmp .L198f24
.L198f41:
	mov byte ptr [rbx + 2005364], 0
	test edi, edi
	je .L198f56
	mov rdi, rbx
	xor esi, esi
	call restore_rewind_special_states
.L198f56:
	lea rdi, [rbx + 2002896]
	mov ecx, 280
	xor eax, eax
	lea rdx, [rbx + 2020024]
	rep stosd dword ptr es:[rdi], eax
	lea rdi, [rbx + 2099128]
	mov ecx, 768
	xor eax, eax
	rep stosd dword ptr es:[rdi], eax
	mov ecx, 19328
	xor eax, eax
	mov rdi, rdx
	rep stosd dword ptr es:[rdi], eax
	cmp qword ptr [rip + camera_frame_data], 0
	je .L198f9d
	mov rdi, rbx
	xor esi, esi
	call write_rewind_marker_values
.L198f9d:
	push 1
	pop r14
.L198fa1:
	cmp r14d, 17
	je .L198fb4
	mov edi, r14d
	call release_camera_override_slot
	inc r14d
	jmp .L198fa1
.L198fb4:
	and qword ptr [rbx + 2436], 0
	and qword ptr [rbx + 2416], 0
	mov dword ptr [rip + rewind_int_2f5b38], 0
.L198fce:
	pop rbx
	pop r14
	pop rbp
	ret
	.size reset_rewind_tracking, . - reset_rewind_tracking
.endif

// Ends a rewind if active and clears all recorded rewind and effect data.
.ifndef FROM_C_reset_rewind_session
	.section .text.reset_rewind_session,"ax",@progbits
	.globl reset_rewind_session
	.type reset_rewind_session,@function
reset_rewind_session:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	mov dword ptr [rip + rewind_last_active_frame], 0
	mov r14d, esi
	mov r12, rdi
	cmp dword ptr [rdi + 26680], 0
	je .L199008
	mov rdi, r12
	mov esi, r14d
	call end_rewind
.L199008:
	cmp dword ptr [r12 + 2460], 0
	jne .L199022
	cmp qword ptr [r12 + 26688], 0
	je .L1992c5
.L199022:
	call finish_pending_effect_job
	mov r15, qword ptr [rip + spawn_particle_data]
	test r15, r15
	je .L199112
	and dword ptr [r15 + 196624], 0
	and dword ptr [r15 + 255412], 0
	vxorps xmm0, xmm0, xmm0
	mov rdi, r15
	vmovups xmmword ptr [r15 + 196608], xmm0
	call begin_particle_frame
	mov ebx, 255432
.L199061:
	cmp rbx, 373128
	je .L199093
	mov rdi, qword ptr [rip + spawn_particle_data]
	cmp byte ptr [rdi + rbx + 95], 0
	je .L19908a
	add rdi, rbx
	call resolve_effect_resource
	test rax, rax
	je .L19908a
	and qword ptr [rax + 32], -9
.L19908a:
	add rbx, 4904
	jmp .L199061
.L199093:
	test r14d, r14d
	je .L1990ea
	push 1
	pop rdi
	call release_finished_effect_entities
	cmp dword ptr [rip + integrity_block_frame], 0
	jne .L1990bb
	cmp dword ptr [rip + is_menu_shutting_down], 0
	jne .L1990bb
	cmp dword ptr [rip + is_rewind_active], 0
	jne .L1990ea
.L1990bb:
	cmp qword ptr [rip + rewind_paint_texture], 0
	je .L1990ea
	mov eax, dword ptr [rip + rewind_texture_index]
	cmp eax, -1
	je .L1990ea
	lea rdi, [rip + rewind_paint_texture]
	call queue_deferred_release
	test eax, eax
	je .L1990ea
	mov dword ptr [rip + rewind_texture_index], 0
.L1990ea:
	mov edi, 255432
	add rdi, qword ptr [rip + spawn_particle_data]
	mov ecx, 155608
	xor eax, eax
	add r15, 411040
	rep stosb byte ptr es:[rdi], al
	mov ecx, 24920
	xor eax, eax
	mov rdi, r15
	rep stosb byte ptr es:[rdi], al
.L199112:
	mov r15, qword ptr [rip + rewind_history_data]
	test r15, r15
	je .L19921d
	xor edi, edi
	mov qword ptr [rbp - 72], r12
	xor ebx, ebx
	call swap_vehicle_damage_handler
	lea r12, [r15 + 72]
	xor r13d, r13d
.L199136:
	cmp r13, 31
	ja .L199195
	cmp ebx, 8
	jge .L199195
	mov eax, dword ptr [r12 - 16]
	test r14d, r14d
	je .L19915f
	cmp eax, 2
	jne .L19915f
	lea rsi, [r12 - 8]
	mov rdi, r12
	call restore_vehicle_recipes
	jmp .L199189
.L19915f:
	cmp eax, 2
	jne .L199189
	vmovups xmm0, xmmword ptr [r12]
	movsxd rax, ebx
	lea rdx, [rip + rewind_data_2f5cb0]
	inc ebx
	imul rax, rax, 24
	vmovups xmmword ptr [rax + rdx], xmm0
	mov rcx, qword ptr [r12 - 8]
	mov qword ptr [rax + rdx + 16], rcx
.L199189:
	inc r13
	add r12, 10872
	jmp .L199136
.L199195:
	test r14d, r14d
	je .L1991fe
	xor r12d, r12d
.L19919d:
	cmp r12, 347904
	je .L1991fe
	cmp byte ptr [r15 + r12 + 39], 0
	je .L1991f5
	lea r13, [r15 + r12]
	mov rdi, r13
	call resolve_recorded_vehicle
	test rax, rax
	je .L1991f5
	mov rdi, rax
	mov rbx, rax
	call can_vehicle_take_damage_state
	test eax, eax
	je .L1991f5
	mov rdi, rbx
	lea rsi, [rbp - 64]
	call get_entity_script_handle
	mov rax, qword ptr [rbp - 56]
	or rax, qword ptr [rbp - 64]
	je .L1991f5
	mov rdi, r13
	mov rsi, rbx
	lea rdx, [rbp - 64]
	xor ecx, ecx
	call restore_vehicle_wheels
.L1991f5:
	add r12, 10872
	jmp .L19919d
.L1991fe:
	and dword ptr [r15 + 1495256], 0
	xor edi, edi
	call restore_world_record_states
	mov ecx, 511064
	xor eax, eax
	mov rdi, r15
	rep stosd dword ptr es:[rdi], eax
	mov r12, qword ptr [rbp - 72]
.L19921d:
	mov edi, r14d
	call reset_rewind_tracking
	and qword ptr [r12 + 26688], 0
	cmp dword ptr [r12 + 2460], 0
	je .L1992c5
	call release_rewind_camera
	mov rax, qword ptr [rip + rewind_vehicle_list]
	test rax, rax
	je .L199293
	xor ecx, ecx
.L199250:
	cmp rcx, 1338464
	je .L19926b
	and dword ptr [rax + rcx + 12], 0
	and dword ptr [rax + rcx], 0
	add rcx, 4432
	jmp .L199250
.L19926b:
	and dword ptr [rax + 1342896], 0
	and dword ptr [rax + 1338464], 0
	and dword ptr [rax + 1347332], 0
	and dword ptr [rax + 1347368], 0
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [rax + 1347376], ymm0
.L199293:
	xor edx, edx
	mov ecx, 2480
	xor eax, eax
	mov rdi, r12
	mov dword ptr [rip + rewind_int_2f5d80], edx
	mov dword ptr [rip + rewind_int_2f5d84], edx
	mov dword ptr [rip + rewind_int_2f5d88], edx
	rep stosb byte ptr es:[rdi], al
	mov dword ptr [rip + rewind_entity_flag_byte], edx
	mov dword ptr [rip + rewind_history_seconds], edx
	mov dword ptr [rip + rewind_position_value], edx
.L1992c5:
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
	.size reset_rewind_session, . - reset_rewind_session
.endif

// Returns the recorded time span, capped at 15 seconds.
.ifndef FROM_C_get_rewind_history_length
	.section .text.get_rewind_history_length,"ax",@progbits
	.globl get_rewind_history_length
	.type get_rewind_history_length,@function
get_rewind_history_length:
	mov esi, dword ptr [rdi + 2460]
	cmp esi, 2
	jge .L1992e5
	xor eax, eax
	ret
.L1992e5:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	movsxd rax, dword ptr [rdi + 2456]
	dec esi
	mov rbx, rdi
	mov r14, qword ptr [rdi + 8*rax + 40]
	call get_history_ring_index
	cdqe
	sub r14, qword ptr [rbx + 8*rax + 40]
	mov eax, 15000000
	cmp r14, rax
	cmovae r14, rax
	mov rax, r14
	pop rbx
	pop r14
	pop rbp
	ret
	.size get_rewind_history_length, . - get_rewind_history_length
.endif

// Stops rewinding, finishes world playback and logs the duration.
.ifndef FROM_C_end_rewind
	.section .text.end_rewind,"ax",@progbits
	.globl end_rewind
	.type end_rewind,@function
end_rewind:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	xor eax, eax
	mov dword ptr [rip + rewind_status_packed], 0
	mov r14d, esi
	mov rbx, rdi
	mov dword ptr [rip + is_rewind_effect_on], eax
	and dword ptr [rdi + 26680], 0
	mov dword ptr [rip + rewind_int_2f5b28], eax
	call release_rewind_camera
	mov edi, r14d
	call stop_rewind_visuals
	test r14d, r14d
	je .L199373
	push 1
	pop rdx
	vxorps xmm0, xmm0, xmm0
	xor edi, edi
	xor esi, esi
	call update_rewind_frame
	mov rdi, rbx
	call restore_player_after_rewind
.L199373:
	mov rdi, rbx
	call restore_time_scale_after_rewind
	mov esi, dword ptr [rip + rewind_elapsed_ms]
	mov edx, dword ptr [rip + rewind_world_duration]
	xor ecx, ecx
	cmp dword ptr [rbx + 26676], 0
	lea rdi, [rip + aRewindEndUMsWo]
	sete cl
	xor eax, eax
	pop rbx
	pop r14
	pop rbp
	jmp write_log_line
	.size end_rewind, . - end_rewind
.endif

// Turns an entity's own simulation off for playback and back on afterwards.
.ifndef FROM_C_set_entity_suspended_for_rewind
	.section .text.set_entity_suspended_for_rewind,"ax",@progbits
	.globl set_entity_suspended_for_rewind
	.type set_entity_suspended_for_rewind,@function
set_entity_suspended_for_rewind:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov r14d, dword ptr [rdi + 156]
	mov r12, rdi
	mov eax, GAME_CODE_411560
	mov rbx, rdx
	mov r15d, esi
	mov edi, r14d
	call rax
	mov rdi, rax
	mov r13, rax
	call is_valid_pointer
	test eax, eax
	je .L1993e3
	test byte ptr [r13 + 16], 32
	jne .L1993e7
.L1993e3:
	xor eax, eax
	jmp .L1993f2
.L1993e7:
	cmp qword ptr [r13 + 2216], 0
	setne al
.L1993f2:
	test r15d, r15d
	je .L199429
	xor ecx, ecx
	cmp dword ptr [rbx], r14d
	jne .L19946b
	test al, al
	je .L199439
	mov rdi, r12
	call get_model_extension
	mov r12, rax
	mov eax, GAME_CODE_401050
	mov edi, GAME_EAB6F10
	call rax
	test r12, r12
	je .L199456
	and byte ptr [r12 + 554], -33
	jmp .L199456
.L199429:
	test al, al
	jne .L199435
	test byte ptr [r12 + 49], 2
	jne .L199439
.L199435:
	mov ecx, dword ptr [rbx]
	jmp .L19946b
.L199439:
	mov eax, GAME_CODE_401050
	mov edi, GAME_EAB6F10
	call rax
	mov eax, GAME_CODE_17EA9F0
	mov rdi, r12
	mov esi, r15d
	xor edx, edx
	xor ecx, ecx
	call rax
.L199456:
	mov eax, GAME_CODE_401000
	mov edi, GAME_EAB6F10
	call rax
	xor ecx, ecx
	test r15d, r15d
	cmove ecx, r14d
.L19946b:
	mov dword ptr [rbx], ecx
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size set_entity_suspended_for_rewind, . - set_entity_suspended_for_rewind
.endif

// Returns one of up to three ghost entries if it is still valid.
.ifndef FROM_C_get_rewind_ghost_entity
	.section .text.get_rewind_ghost_entity,"ax",@progbits
	.globl get_rewind_ghost_entity
	.type get_rewind_ghost_entity,@function
get_rewind_ghost_entity:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	vxorps xmm0, xmm0, xmm0
	xor ebx, ebx
	vmovups xmmword ptr [rsi], xmm0
	cmp edi, dword ptr [rip + data_2e0dcc]
	jae .L199596
	cmp dword ptr [rip + rewind_data_2e0dd0], 0
	jne .L199596
	movsxd rax, edi
	lea r15, [rip + block_2e0d20]
	imul r12, rax, 40
	mov rbx, qword ptr [r12 + r15]
	test rbx, rbx
	je .L199594
	mov edi, GAME_E0DBCB0
	mov r14, rsi
	call read_game_global_pointer
	cmp rbx, rax
	je .L199594
	add r15, r12
	mov rsi, rbx
	mov rdi, r15
	call does_ped_record_match
	test eax, eax
	je .L199594
	lea r12, [r15 + 8]
	mov rdi, r12
	call get_entity_from_handle
	cmp rax, rbx
	jne .L199594
	mov rdi, rbx
	call get_entity_model_hash
	cmp rax, qword ptr [rip + rewind_long_2e0db0]
	jne .L199594
	mov eax, dword ptr [rip + menu_frame_counter]
	cmp eax, dword ptr [r15 + 32]
	je .L199594
	mov rdi, rbx
	call is_ped_safe_to_use
	test eax, eax
	je .L199594
	mov rdi, rbx
	call get_entity_model_extra_data
	test rax, rax
	je .L199583
	test byte ptr [rax + 16], 16
	jne .L199583
	push 3
	pop rdx
	push 1
	pop rcx
	mov edi, NATIVE_SET_BLOCKING_OF_NON_TEMPORARY_EVENTS
	mov rsi, r12
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
.L199583:
	mov rax, qword ptr [r15 + 8]
	mov qword ptr [r14], rax
	mov rax, qword ptr [r15 + 16]
	mov qword ptr [r14 + 8], rax
	jmp .L199596
.L199594:
	xor ebx, ebx
.L199596:
	mov rax, rbx
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size get_rewind_ghost_entity, . - get_rewind_ghost_entity
.endif

// Gives a ghost entity a glow color with a given strength.
.ifndef FROM_C_set_ghost_glow
	.section .text.set_ghost_glow,"ax",@progbits
	.globl set_ghost_glow
	.type set_ghost_glow,@function
set_ghost_glow:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 32
	mov r14d, esi
	mov rbx, rdi
	call find_component_of_type_nine
	test rax, rax
	je .L199667
	and qword ptr [rbp - 32], 0
	vxorps xmm0, xmm0, xmm0
	vmovaps xmmword ptr [rbp - 48], xmm0
	test r14d, r14d
	je .L199652
	jle .L1995eb
	cmp r14d, 105
	jae .L1995f1
	vcvtsi2ss xmm0, xmm15, r14d
	vdivss xmm0, xmm0, dword ptr [rip + int_24048c]
	jmp .L1995f9
.L1995eb:
	vxorps xmm0, xmm0, xmm0
	jmp .L1995f9
.L1995f1:
	vmovss xmm0, dword ptr [rip + int_23fd10]
.L1995f9:
	vmulss xmm1, xmm0, dword ptr [rip + int_23ffdc]
	vmovss dword ptr [rbp - 48], xmm1
	cmp r14d, 182
	jge .L19962f
	vcvtsi2ss xmm1, xmm15, r14d
	vdivss xmm2, xmm1, dword ptr [rip + rewind_int_23ffb8]
	vmovss xmm1, dword ptr [rip + rewind_int_2404c4]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x69,0xa9,0x0d,0x73,0x68,0x0a,0x00
.else
	.byte 0xc4,0xe2,0x69,0xa9,0x0d,0xb8,0x68,0x0a,0x00
.endif
	jmp .L199637
.L19962f:
	vmovss xmm1, dword ptr [rip + int_240af8]
.L199637:
	vmulss xmm1, xmm1, xmm0
	vmovss dword ptr [rbp - 44], xmm1
	vmulss xmm1, xmm1, dword ptr [rip + rewind_int_240120]
	vmovss dword ptr [rbp - 36], xmm1
	vmovss dword ptr [rbp - 32], xmm0
.L199652:
	lea rsi, [rbp - 48]
	push 1
	pop rdx
	mov eax, GAME_CODE_2243A40
	vxorps xmm0, xmm0, xmm0
	mov rdi, rbx
	call rax
.L199667:
	add rsp, 32
	pop rbx
	pop r14
	pop rbp
	ret
	.size set_ghost_glow, . - set_ghost_glow
.endif

// Starts or stops the screen tint used during rewind.
.ifndef FROM_C_set_rewind_screen_tint
	.section .text.set_rewind_screen_tint,"ax",@progbits
	.globl set_rewind_screen_tint
	.type set_rewind_screen_tint,@function
set_rewind_screen_tint:
	mov eax, dword ptr [rip + rewind_screen_tint]
	or eax, edi
	je .L19969c
	push rbp
	mov rbp, rsp
	mov esi, edi
	push 1
	pop rdi
	vmovss xmm0, dword ptr [rip + int_24099c]
	mov edx, 4293937664
	call apply_entity_outline_effect
	mov dword ptr [rip + rewind_screen_tint], eax
	pop rbp
.L19969c:
	ret
	.size set_rewind_screen_tint, . - set_rewind_screen_tint
.endif

// Unsure: creates, moves and removes up to three ghost copies during a rewind.
.ifndef FROM_C_update_rewind_ghosts
	.section .text.update_rewind_ghosts,"ax",@progbits
	.globl update_rewind_ghosts
	.type update_rewind_ghosts,@function
update_rewind_ghosts:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 56
	test edx, edx
	je .L199717
	cmp dword ptr [rip + rewind_data_2e0dd0], 0
	jne .L199717
	cmp qword ptr [rip + rewind_long_2e0da8], 0
	mov r14, rsi
	mov rbx, rdi
	je .L1996d8
	cmp dword ptr [rip + rewind_data_2e0dc8], 0
	je .L19989f
.L1996d8:
	test rbx, rbx
	sete al
	test r14, r14
	sete cl
	or cl, al
	jne .L19970d
	cmp dword ptr [rip + player_state_flags], 0
	jne .L19970d
	call is_game_flag_set
	test eax, eax
	jne .L19970d
	mov edi, GAME_E0DBCB0
	call read_game_global_pointer
	cmp rbx, rax
	je .L1998b1
.L19970d:
	call delete_rewind_ghost_model
	jmp .L19989f
.L199717:
	call delete_rewind_ghost_model
	mov eax, dword ptr [rip + data_2e0dcc]
	test eax, eax
	je .L199831
	vxorps xmm0, xmm0, xmm0
	lea rcx, [rbp - 80]
	lea r14, [rip + block_2e0d20]
	mov dword ptr [rip + rewind_data_2e0dd0], 1
	vmovups ymmword ptr [rcx], ymm0
	xor ecx, ecx
	push 1
	pop r15
	xor ebx, ebx
	xor r12d, r12d
.L199752:
	movsxd rdx, eax
	cmp rbx, rdx
	jge .L199833
	mov r13, qword ptr [r14]
	test r13, r13
	je .L19981f
	cmp dword ptr [r14 + 36], 0
	jne .L19981f
	test ecx, ecx
	jne .L19979c
	lea r12, [rbp - 80]
	mov edi, NATIVE_GET_PARTNER_PED
	xor esi, esi
	xor edx, edx
	mov rcx, r12
	vzeroupper
	call call_native_with_result
	mov rdi, r12
	call get_entity_from_handle
	mov r12, rax
.L19979c:
	cmp r13, r12
	je .L199818
	mov edi, GAME_E0DBCB0
	vzeroupper
	call read_game_global_pointer
	cmp r13, rax
	je .L199818
	mov rdi, r14
	mov rsi, r13
	call does_ped_record_match
	test eax, eax
	je .L199818
	mov rdi, r13
	call is_ped_safe_to_use
	test eax, eax
	je .L19981c
	mov rdi, r13
	call get_entity_model_hash
	cmp rax, qword ptr [rip + rewind_long_2e0db0]
	jne .L199818
	lea rdi, [r14 + 8]
	call get_entity_from_handle
	cmp rax, r13
	jne .L199806
	mov edi, NATIVE_SET_ENTITY_ALPHA
	lea rsi, [r14 + 8]
	push 4
	pop rdx
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
.L199806:
	mov rdi, r13
	call remove_entity_from_world
	mov dword ptr [r14 + 36], 1
	jmp .L19981c
.L199818:
	and qword ptr [r14], 0
.L19981c:
	mov ecx, r15d
.L19981f:
	mov eax, dword ptr [rip + data_2e0dcc]
	inc rbx
	add r14, 40
	jmp .L199752
.L199831:
	xor eax, eax
.L199833:
	lea rbx, [rip + block_2e0d20]
	xor r14d, r14d
.L19983d:
	movsxd rcx, eax
	cmp r14, rcx
	jge .L19986b
	mov rsi, qword ptr [rbx]
	test rsi, rsi
	je .L199862
	mov rdi, rbx
	vzeroupper
	call does_ped_record_match
	test eax, eax
	jne .L19989f
	mov eax, dword ptr [rip + data_2e0dcc]
.L199862:
	inc r14
	add rbx, 40
	jmp .L19983d
.L19986b:
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [rip + rewind_block_2e0db8], ymm0
	vmovups ymmword ptr [rip + rewind_data_2e0da0], ymm0
	vmovups ymmword ptr [rip + rewind_block_2e0d80], ymm0
	vmovups ymmword ptr [rip + rewind_block_2e0d60], ymm0
	vmovups ymmword ptr [rip + rewind_block_2e0d40], ymm0
	vmovups ymmword ptr [rip + block_2e0d20], ymm0
.L19989f:
	add rsp, 56
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
.L1998b1:
	lea rdx, [rbp - 44]
	mov edi, GAME_E0ECE80
	mov rsi, rbx
	call get_pool_handle_of_pointer
	test eax, eax
	je .L19970d
	mov rdi, r14
	call get_entity_from_handle
	cmp rax, rbx
	jne .L19970d
	mov rdi, rbx
	call is_ped_safe_to_use
	test eax, eax
	je .L19970d
	mov rdi, rbx
	call is_human_ped
	test eax, eax
	je .L19970d
	cmp dword ptr [rip + data_2d152c], 0
	jne .L19970d
	cmp dword ptr [rip + outfit_change_busy_state], 0
	jne .L19970d
	cmp dword ptr [rip + model_change_stage], 0
	jne .L19970d
	cmp dword ptr [rip + pending_character_swap_steps], 0
	jne .L19970d
	cmp dword ptr [rip + soft_swap_stage], 0
	jne .L19970d
	cmp dword ptr [rip + soft_swap_reload_stage], 0
	jne .L19970d
	cmp dword ptr [rip + soft_swap_wait_stage], 0
	jne .L19970d
	mov eax, dword ptr [rip + outfit_request_countdown]
	or eax, dword ptr [rip + outfit_apply_stage]
	jne .L19970d
	mov rdi, rbx
	call get_ped_model_flag_five
	test eax, eax
	jne .L19970d
	mov rax, qword ptr [rip + rewind_long_2e0da8]
	test rax, rax
	je .L199b21
	cmp rax, rbx
	jne .L19970d
	mov eax, dword ptr [rbp - 44]
	cmp eax, dword ptr [rip + rewind_data_2e0dbc]
	jne .L19970d
	mov eax, dword ptr [rbx + 156]
	cmp eax, dword ptr [rip + rewind_block_2e0db8]
	jne .L19970d
	mov rdi, rbx
	call get_entity_model_hash
	cmp rax, qword ptr [rip + rewind_long_2e0db0]
	jne .L19970d
	mov eax, dword ptr [rip + menu_frame_counter]
	sub eax, dword ptr [rip + rewind_data_2e0dc4]
	cmp eax, 300
	ja .L19970d
	lea rdi, [rip + rewind_data_2e0d98]
	call is_appearance_asset_ready
	test eax, eax
	je .L19989f
	and qword ptr [rsp], 0
	mov rdx, qword ptr [rip + rewind_long_2e0db0]
	push 1
	pop rsi
	mov edi, NATIVE_HAS_MODEL_LOADED
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_with_arguments
	test al, 1
	je .L19989f
	push 3
	pop rdi
	lea r14, [rbp - 48]
	mov rsi, r14
	call get_entity_pool_by_type
	mov ecx, dword ptr [r14]
	test rax, rax
	sete dl
	cmp ecx, 17
	setb sil
	or sil, dl
	jne .L19970d
	add ecx, -16
	cmp dword ptr [rax + 16], ecx
	jae .L19970d
	call has_free_script_handle_slots
	test eax, eax
	je .L19970d
	mov rdi, qword ptr [rip + rewind_long_2e0db0]
	call find_item_table_index
	test eax, eax
	je .L19970d
	lea r15, [rbp - 80]
	mov rdi, rbx
	mov r14d, eax
	mov rsi, r15
	call get_entity_coords_3d
	lea rcx, [rip + rewind_data_2e0d98]
	mov edi, r14d
	mov rsi, r15
	mov rdx, rbx
	call create_explosion
	test rax, rax
	je .L19970d
	mov r14, rax
	cmp rax, rbx
	je .L19970d
	movsxd rax, dword ptr [rip + data_2e0dcc]
	lea r15, [rip + block_2e0d20]
	mov edi, GAME_E0ECE80
	mov rsi, r14
	imul rbx, rax, 40
	lea rdx, [rbx + r15 + 24]
	call get_pool_handle_of_pointer
	test eax, eax
	je .L199b14
	mov rdi, r14
	call is_ped_safe_to_use
	test eax, eax
	je .L199b14
	mov rdi, r14
	call get_entity_model_hash
	cmp rax, qword ptr [rip + rewind_long_2e0db0]
	jne .L199b14
	add r15, rbx
	mov rdi, r14
	lea rbx, [r15 + 8]
	mov rsi, rbx
	call get_entity_script_handle
	mov rdi, rbx
	call get_entity_from_handle
	cmp rax, r14
	je .L199c2d
.L199b14:
	mov rdi, r14
	call remove_entity_from_world
	jmp .L19970d
.L199b21:
	mov eax, dword ptr [rbp - 44]
	mov qword ptr [rip + rewind_long_2e0da8], rbx
	mov rdi, rbx
	mov dword ptr [rip + rewind_data_2e0dbc], eax
	mov eax, dword ptr [rbx + 156]
	mov dword ptr [rip + rewind_block_2e0db8], eax
	mov eax, dword ptr [rip + menu_frame_counter]
	mov dword ptr [rip + rewind_data_2e0dc4], eax
	call get_entity_model_hash
	mov qword ptr [rip + rewind_long_2e0db0], rax
	test rax, rax
	je .L19970d
	mov edi, NATIVE_REQUEST_OUTFIT_COLLECTION
	xor esi, esi
	xor edx, edx
	call call_native_no_result_buffer
	mov rbx, rax
	cmp bx, -1
	je .L19970d
	mov dword ptr [rip + rewind_data_2e0dc0], ebx
	mov dword ptr [rip + rewind_data_2e0dc8], 1
	mov ecx, ebx
	push 3
	pop rdx
	mov edi, NATIVE_COPY_PED_OUTFIT_TO_COLLECTION
	mov rsi, r14
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	test al, 1
	je .L19970d
	mov r15d, dword ptr [rip + has_outfit_config_changed]
	mov r12d, dword ptr [rip + active_outfit_base_slot]
	mov rdi, r14
	mov esi, ebx
	mov dword ptr [rip + has_outfit_config_changed], 1
	call capture_and_repair_outfit
	mov edi, ebx
	mov dword ptr [rip + has_outfit_config_changed], r15d
	mov dword ptr [rip + active_outfit_base_slot], r12d
	call start_outfit_streaming
	test eax, eax
	je .L19970d
	mov eax, GAME_CODE_401050
	mov edi, GAME_B4F8B50
	call rax
	mov edi, ebx
	call get_appearance_request_record
	test rax, rax
	je .L199c0f
	vmovups xmm0, xmmword ptr [rax]
	vmovups xmmword ptr [rip + rewind_data_2e0d98], xmm0
.L199c0f:
	mov eax, GAME_CODE_401000
	mov edi, GAME_B4F8B50
	call rax
	cmp dword ptr [rip + rewind_data_2e0d98], 0
	je .L19970d
	jmp .L19989f
.L199c2d:
	mov qword ptr [r15], r14
	mov eax, dword ptr [r14 + 156]
	mov dword ptr [r15 + 28], eax
	mov eax, dword ptr [rip + menu_frame_counter]
	mov dword ptr [r15 + 32], eax
	inc dword ptr [rip + data_2e0dcc]
	push 4
	pop r15
	mov edi, NATIVE_SET_ENTITY_ALPHA
	mov rsi, rbx
	mov edx, r15d
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	push 5
	pop rdx
	push 1
	pop r12
	mov edi, NATIVE_SET_ENTITY_COLLISION
	mov rsi, rbx
	xor ecx, ecx
	mov r8, r12
	xor r9d, r9d
	call call_native_int
	push 3
	pop r13
	mov edi, NATIVE_FREEZE_ENTITY_POSITION
	mov rsi, rbx
	mov edx, r13d
	mov rcx, r12
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	mov edi, NATIVE_SET_ENTITY_INVINCIBLE
	mov rsi, rbx
	mov edx, r13d
	mov rcx, r12
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	mov edi, NATIVE_SET_PED_CAN_RAGDOLL
	mov rsi, rbx
	mov edx, r13d
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	push 57
	pop rcx
	mov edi, NATIVE_SET_PED_CONFIG_FLAG
	mov rsi, rbx
	mov edx, r15d
	mov r8, r12
	xor r9d, r9d
	call call_native_int
	mov rdi, r14
	call get_entity_model_extra_data
	test rax, rax
	je .L199d10
	push 3
	pop rdx
	push 1
	pop rcx
	mov edi, NATIVE_SET_BLOCKING_OF_NON_TEMPORARY_EVENTS
	mov rsi, rbx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
.L199d10:
	cmp dword ptr [rip + data_2e0dcc], 3
	je .L19970d
	jmp .L19989f
	.size update_rewind_ghosts, . - update_rewind_ghosts
.endif

// Releases the model or entity held for the ghosts.
.ifndef FROM_C_delete_rewind_ghost_model
	.section .text.delete_rewind_ghost_model,"ax",@progbits
	.globl delete_rewind_ghost_model
	.type delete_rewind_ghost_model,@function
delete_rewind_ghost_model:
	cmp dword ptr [rip + rewind_data_2e0dc8], 0
	je .L199d89
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov eax, GAME_CODE_401050
	mov edi, GAME_B4F8B50
	call rax
	mov edi, dword ptr [rip + rewind_data_2e0dc0]
	call get_appearance_request_record
	mov rbx, rax
	mov eax, GAME_CODE_401000
	mov edi, GAME_B4F8B50
	call rax
	test rbx, rbx
	je .L199d7c
	and qword ptr [rsp], 0
	mov edx, dword ptr [rip + rewind_data_2e0dc0]
	push 1
	pop rsi
	mov edi, NATIVE_RELEASE_OUTFIT_COLLECTION
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_with_arguments
.L199d7c:
	and dword ptr [rip + rewind_data_2e0dc8], 0
	add rsp, 8
	pop rbx
	pop rbp
.L199d89:
	ret
	.size delete_rewind_ghost_model, . - delete_rewind_ghost_model
.endif

// Restores player, vehicle and up to 16 special entries after playback.
.ifndef FROM_C_restore_rewind_special_states
	.section .text.restore_rewind_special_states,"ax",@progbits
	.globl restore_rewind_special_states
	.type restore_rewind_special_states,@function
restore_rewind_special_states:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 72
	mov rbx, rdi
	lea rdi, [rbp - 80]
	mov r14d, esi
	call get_player_ped
	test rax, rax
	je .L199f91
	lea r15, [rbp - 80]
	mov rdi, r15
	call get_entity_from_handle
	lea rsi, [rbp - 64]
	mov rdi, r15
	mov r12, rax
	call get_ped_vehicle
	test rax, rax
	je .L199e79
	lea rdi, [rbp - 64]
	call get_entity_from_handle
	mov rdx, rax
	jmp .L199e7b
.L199e79:
	xor edx, edx
.L199e7b:
	lea r15, [rbp - 112]
	mov rsi, r12
	mov rdi, r15
	call capture_protected_entities
	lea r12, [rbx + 2004016]
	xor r13d, r13d
.L199e94:
	cmp r13, 16
	je .L199ed7
	test r14d, r14d
	je .L199eb5
	lea rdi, [r12 + 16]
	call is_tracked_entity_persistent
	test eax, eax
	jne .L199ec8
	test byte ptr [r12 + 42], 1
	jne .L199ec8
.L199eb5:
	mov rdi, r12
	mov esi, r13d
	mov rdx, r15
	mov ecx, r14d
	call restore_tracked_ped
	jmp .L199ece
.L199ec8:
	mov byte ptr [r12 + 68], 1
.L199ece:
	inc r13
	add r12, 80
	jmp .L199e94
.L199ed7:
	cmp dword ptr [rbx + 2005320], 0
	lea r15, [rbx + 2005296]
	je .L199f7c
	mov rdi, r15
	call get_entity_from_handle
	test rax, rax
	mov r12, rax
	sete al
	test r14d, r14d
	sete cl
	or cl, al
	jne .L199f64
	test byte ptr [rbx + 2005338], 1
	je .L199f69
	mov rdi, r12
	call get_model_fragment_data
	test rax, rax
	jne .L199f69
	cmp dword ptr [rip + is_special_ped_state_active], 0
	jne .L199f69
	lea rsi, [rbx + 2005348]
	mov rdi, r15
	xor edx, edx
	call read_entity_position_velocity
	test eax, eax
	jne .L199f49
	and dword ptr [rbx + 2005356], 0
	and qword ptr [rbx + 2005348], 0
.L199f49:
	push 1
	pop rsi
	mov rdi, r12
	call set_entity_physics_active
	mov al, 1
	mov byte ptr [rbx + 2005364], al
	mov byte ptr [rbx + 2005360], al
	jmp .L199f91
.L199f64:
	test r12, r12
	je .L199f7c
.L199f69:
	cmp byte ptr [rbx + 2005360], 0
	je .L199f7c
	mov rdi, r12
	xor esi, esi
	call set_entity_physics_active
.L199f7c:
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [r15 + 48], ymm0
	vmovups ymmword ptr [r15 + 32], ymm0
	vmovups ymmword ptr [r15], ymm0
.L199f91:
	add rsp, 72
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
	.size restore_rewind_special_states, . - restore_rewind_special_states
.endif

// Copies 16 saved values into a game array, or clears them.
.ifndef FROM_C_write_rewind_marker_values
	.section .text.write_rewind_marker_values,"ax",@progbits
	.globl write_rewind_marker_values
	.type write_rewind_marker_values,@function
write_rewind_marker_values:
	add rdi, 2002904
	xor eax, eax
.L199fac:
	cmp rax, 16
	je .L199fd3
	test esi, esi
	je .L199fba
	mov ecx, dword ptr [rdi]
	jmp .L199fbc
.L199fba:
	xor ecx, ecx
.L199fbc:
	mov rdx, qword ptr [rip + camera_frame_data]
	add rdi, 40
	mov dword ptr [rdx + 4*rax + 1080492], ecx
	inc rax
	jmp .L199fac
.L199fd3:
	ret
	.size write_rewind_marker_values, . - write_rewind_marker_values
.endif

// Stores the player, its partner entity and two native handles to be left alone.
.ifndef FROM_C_capture_protected_entities
	.section .text.capture_protected_entities,"ax",@progbits
	.globl capture_protected_entities
	.type capture_protected_entities,@function
capture_protected_entities:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 72
	lea r12, [rbp - 112]
	mov r14, rdx
	mov r15, rsi
	mov rbx, rdi
	vxorps xmm0, xmm0, xmm0
	lea r13, [rbp - 80]
	mov edi, NATIVE_GET_PARTNER_PED
	xor esi, esi
	xor edx, edx
	mov rcx, r12
	vmovups ymmword ptr [r12], ymm0
	vmovups ymmword ptr [r13], ymm0
	vzeroupper
	call call_native_with_result
	mov edi, NATIVE_GET_LAST_DRIVEN_VEHICLE
	xor esi, esi
	xor edx, edx
	mov rcx, r13
	call call_native_with_result
	mov rdi, r12
	mov qword ptr [rbx], r15
	mov qword ptr [rbx + 8], r14
	call get_entity_from_handle
	mov rdi, r13
	mov qword ptr [rbx + 16], rax
	call get_entity_from_handle
	mov qword ptr [rbx + 24], rax
	mov rax, rbx
	add rsp, 72
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size capture_protected_entities, . - capture_protected_entities
.endif

// Unsure: tests whether a record's population type is 3 or higher.
.ifndef FROM_C_is_tracked_entity_persistent
	.section .text.is_tracked_entity_persistent,"ax",@progbits
	.globl is_tracked_entity_persistent
	.type is_tracked_entity_persistent,@function
is_tracked_entity_persistent:
	xor eax, eax
	cmp byte ptr [rdi + 27], 3
	setae al
	ret
	.size is_tracked_entity_persistent, . - is_tracked_entity_persistent
.endif

// Applies a recorded snapshot to a ped during rewind and releases it at the end.
.ifndef FROM_C_restore_tracked_ped
	.section .text.restore_tracked_ped,"ax",@progbits
	.globl restore_tracked_ped
	.type restore_tracked_ped,@function
restore_tracked_ped:
	cmp dword ptr [rdi + 24], 0
	je .L19a2dc
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 72
	mov r14, rdi
	lea rdi, [rbp - 80]
	mov r15d, ecx
	mov r12, rdx
	mov ebx, esi
	call get_player_ped
	test rax, rax
	je .L19a2c4
	lea r13, [r14 + 16]
	lea rdx, [rbp - 112]
	mov rsi, r12
	mov rdi, r13
	call resolve_tracked_entity
	test rax, rax
	je .L19a2c4
	cmp byte ptr [r14 + 68], 2
	ja .L19a2c4
	mov rdi, r14
	mov rsi, rax
	mov r12, rax
	call release_tracked_ped
	mov rdi, r13
	call is_tracked_entity_persistent
	test eax, eax
	je .L19a153
	mov rdi, r14
	mov rsi, r12
	call revive_tracked_ped
	jmp .L19a2c4
.L19a153:
	mov rdi, r12
	call get_model_fragment_data
	test rax, rax
	jne .L19a2c4
	movzx eax, byte ptr [r14 + 42]
	mov rdi, r14
	xor esi, esi
	mov dword ptr [rbp - 48], eax
	call is_ped_in_queried_state
	mov r13d, eax
	mov rdi, r12
	add r13d, r13d
	call has_ped_task_207
	mov ecx, dword ptr [rbp - 48]
	lea eax, [r13 + 4*rax]
	andn r13d, ecx, eax
	cmp byte ptr [r14 + 66], 0
	mov al, 1
	je .L19a214
.L19a19a:
	mov rdi, r12
	mov dword ptr [rbp - 44], eax
	call get_entity_population_type
	cmp al, 2
	ja .L19a29e
	test r13d, r13d
	je .L19a1cb
	push 4
	pop rdx
	push 1
	pop r8
	mov edi, NATIVE_CLEAR_PED_TASKS_IMMEDIATELY
	mov rsi, r14
	xor ecx, ecx
	xor r9d, r9d
	call call_native_int
.L19a1cb:
	mov r13d, dword ptr [rbp - 48]
	test r13b, 6
	jne .L19a1e1
	lea rsi, [rbp - 80]
	mov rdi, r14
	call reset_entity_motion
.L19a1e1:
	mov ecx, dword ptr [rbp - 44]
	mov eax, r13d
	and eax, 2
	shr eax
	and al, cl
	cmp al, 1
	jne .L19a254
	call has_free_task_slots
	test eax, eax
	je .L19a29e
	lea rdx, [rip + data_27d6f0]
	push 8
	pop rcx
	lea r8, [rbp - 80]
	mov edi, NATIVE_TASK_COMBAT_PED
	jmp .L19a284
.L19a214:
	cmp byte ptr [r14 + 67], 0
	jne .L19a19a
	test r13d, r13d
	jne .L19a19a
	mov edi, dword ptr [r14 + 24]
	call find_ped_snapshot_entry
	test rax, rax
	je .L19a2dd
	lea rsi, [rbp - 84]
	lea rdx, [rbp - 50]
	mov rdi, r12
	call get_ped_vehicle_seat
	test eax, eax
	sete al
	jmp .L19a19a
.L19a254:
	and r13d, 4
	shr r13d, 2
	and r13b, cl
	cmp r13b, 1
	jne .L19a28e
	call has_free_task_slots
	mov ecx, dword ptr [rbp - 44]
	test eax, eax
	je .L19a28e
	lea rdx, [rip + rewind_data_240550]
	push 6
	pop rcx
	lea r8, [rbp - 80]
	mov edi, NATIVE_TASK_FLEE_PED
.L19a284:
	mov rsi, r14
	call call_native_with_format
	jmp .L19a29e
.L19a28e:
	test cl, cl
	je .L19a29e
	mov esi, dword ptr [r14 + 24]
	mov rdi, r14
	call restore_ped_pose
.L19a29e:
	mov rdi, r12
	call has_snapshot_flag_17
	test eax, eax
	jne .L19a2c4
	lea rax, [r14 + 52]
	test r15d, r15d
	lea rsi, [rip + rewind_data_27e488]
	mov rdi, r14
	cmovne rsi, rax
	call set_entity_velocity_vector
.L19a2c4:
	mov rdi, r14
	mov esi, ebx
	call clear_tracked_ped_record
	add rsp, 72
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
.L19a2dc:
	ret
.L19a2dd:
	xor eax, eax
	jmp .L19a19a
	.size restore_tracked_ped, . - restore_tracked_ped
.endif

// Reads position and velocity and rejects implausibly large values.
.ifndef FROM_C_read_entity_position_velocity
	.section .text.read_entity_position_velocity,"ax",@progbits
	.globl read_entity_position_velocity
	.type read_entity_position_velocity,@function
read_entity_position_velocity:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 56
	vmovups xmm0, xmmword ptr [rdi]
	mov r14, rsi
	mov rbx, rdx
	mov rsi, rdi
	vmovaps xmmword ptr [rbp - 48], xmm0
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [rbp - 80], ymm0
	push -1
	pop rdx
	mov edi, NATIVE_GET_ENTITY_VELOCITY
	mov rcx, r14
	vzeroupper
	call call_native_vector_result
	test rbx, rbx
	je .L19a396
	lea rsi, [rbp - 48]
	push 2
	pop rdx
	lea r15, [rbp - 80]
	mov edi, NATIVE_GET_ENTITY_ROTATION_VELOCITY
	mov rcx, r15
	call call_native_with_result
	mov rax, qword ptr [r15]
	mov qword ptr [rbx], rax
	mov eax, dword ptr [r15 + 8]
	mov dword ptr [rbx + 8], eax
.L19a396:
	vbroadcastss xmm0, dword ptr [rip + int_240984]
	vmovss xmm1, dword ptr [rip + int_2407ec]
	vmovss xmm2, dword ptr [rip + int_240554]
	xor ecx, ecx
.L19a3b1:
	cmp rcx, 3
	je .L19a3e0
	vmovss xmm3, dword ptr [r14 + 4*rcx]
	vandps xmm3, xmm3, xmm0
	vucomiss xmm1, xmm3
	jb .L19a3e0
	test rbx, rbx
	je .L19a3db
	vmovss xmm3, dword ptr [rbx + 4*rcx]
	vandps xmm3, xmm3, xmm0
	vucomiss xmm2, xmm3
	jb .L19a3e0
.L19a3db:
	inc rcx
	jmp .L19a3b1
.L19a3e0:
	xor eax, eax
	cmp rcx, 3
	setae al
	add rsp, 56
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size read_entity_position_velocity, . - read_entity_position_velocity
.endif

// Unsure: calls a virtual method on the entity's model object under a lock.
.ifndef FROM_C_set_entity_physics_active
	.section .text.set_entity_physics_active,"ax",@progbits
	.globl set_entity_physics_active
	.type set_entity_physics_active,@function
set_entity_physics_active:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov edi, dword ptr [rdi + 156]
	mov eax, GAME_CODE_897140
	mov ebx, esi
	call rax
	mov rdi, rax
	mov r14, rax
	call is_valid_pointer
	test eax, eax
	je .L19a447
	mov eax, GAME_CODE_401050
	mov edi, GAME_EAB6F10
	call rax
	mov rax, qword ptr [r14]
	mov rdi, r14
	mov esi, ebx
	xor edx, edx
	xor ecx, ecx
	call qword ptr [rax + 480]
	mov eax, GAME_CODE_401000
	mov edi, GAME_EAB6F10
	pop rbx
	pop r14
	pop rbp
	jmp rax
.L19a447:
	pop rbx
	pop r14
	pop rbp
	ret
	.size set_entity_physics_active, . - set_entity_physics_active
.endif

// Finds the live entity of a record and checks it is still the same one.
.ifndef FROM_C_resolve_tracked_entity
	.section .text.resolve_tracked_entity,"ax",@progbits
	.globl resolve_tracked_entity
	.type resolve_tracked_entity,@function
resolve_tracked_entity:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 16
	mov r12, rdi
	and dword ptr [rbp - 40], 0
	mov edi, 131071
	mov rbx, rdx
	mov r15, rsi
	and edi, dword ptr [r12 + 8]
	call get_ped_by_pool_index
	test rax, rax
	je .L19a514
	mov r14, rax
	mov eax, dword ptr [rax + 156]
	cmp eax, dword ptr [r12 + 8]
	jne .L19a514
	lea rdx, [rbp - 36]
	mov edi, GAME_E0ECE80
	mov rsi, r14
	call get_pool_handle_of_pointer
	test eax, eax
	je .L19a514
	mov eax, dword ptr [rbp - 36]
	cmp eax, dword ptr [r12 + 12]
	jne .L19a514
	mov rdi, r14
	call get_entity_model_hash
	cmp rax, qword ptr [r12]
	jne .L19a514
	mov rdi, r14
	mov rsi, r15
	call is_entity_trackable
	test eax, eax
	je .L19a514
	mov rdi, r14
	call get_entity_population_type
	cmp al, 4
	ja .L19a4e8
	mov rdi, r14
	call is_ped_safe_to_use
	test eax, eax
	je .L19a514
.L19a4e8:
	lea rdx, [rbp - 40]
	mov rdi, r14
	mov rsi, rbx
	call get_entity_handle_limited
	test eax, eax
	je .L19a514
	mov rdi, rbx
	call get_entity_from_handle
	cmp rax, r14
	jne .L19a514
	mov rdi, rbx
	call is_held_entity
	test eax, eax
	je .L19a523
.L19a514:
	xor eax, eax
.L19a516:
	add rsp, 16
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
.L19a523:
	mov rdi, rbx
	call is_in_spawned_list
	mov ecx, eax
	xor eax, eax
	test ecx, ecx
	cmove rax, r14
	jmp .L19a516
	.size resolve_tracked_entity, . - resolve_tracked_entity
.endif

// Gives a tracked ped back to the game after playback.
.ifndef FROM_C_release_tracked_ped
	.section .text.release_tracked_ped,"ax",@progbits
	.globl release_tracked_ped
	.type release_tracked_ped,@function
release_tracked_ped:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 64
	mov rbx, rdi
	mov rdi, rsi
	mov r14, rsi
	call get_model_fragment_data
	test rax, rax
	jne .L19a57c
	vmovups ymm0, ymmword ptr [r14 + 64]
	vmovups ymm1, ymmword ptr [r14 + 96]
	lea rsi, [rbp - 80]
	vmovups ymmword ptr [rsi + 32], ymm1
	vmovups ymmword ptr [rsi], ymm0
	push 1
	pop rdx
	mov rdi, r14
	vzeroupper
	call set_entity_matrix_direct
.L19a57c:
	cmp byte ptr [rbx + 64], 0
	je .L19a58c
	mov rdi, r14
	xor esi, esi
	call set_entity_physics_active
.L19a58c:
	lea rdx, [rbx + 48]
	push 1
	pop rsi
	mov rdi, r14
	call set_entity_suspended_for_rewind
	cmp byte ptr [rbx + 65], 0
	je .L19a5b9
	push 3
	pop rdx
	mov edi, NATIVE_SET_BLOCKING_OF_NON_TEMPORARY_EVENTS
	mov rsi, rbx
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
.L19a5b9:
	and word ptr [rbx + 64], 0
	add rsp, 64
	pop rbx
	pop r14
	pop rbp
	ret
	.size release_tracked_ped, . - release_tracked_ped
.endif

// Unsure: brings a ped back to its normal state, syncing when online.
.ifndef FROM_C_revive_tracked_ped
	.section .text.revive_tracked_ped,"ax",@progbits
	.globl revive_tracked_ped
	.type revive_tracked_ped,@function
revive_tracked_ped:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	cmp byte ptr [rdi + 43], 5
	mov r14, rsi
	mov rbx, rdi
	jb .L19a5ef
	mov rdi, r14
	mov rsi, rbx
	xor edx, edx
	call reset_ped_tasks
	inc dword ptr [rip + rewind_int_2f5b3c]
	jmp .L19a609
.L19a5ef:
	call has_free_task_slots
	test eax, eax
	je .L19a609
	mov rdi, r14
	mov rsi, rbx
	xor edx, edx
	pop rbx
	pop r14
	pop rbp
	jmp play_clip_on_ped
.L19a609:
	pop rbx
	pop r14
	pop rbp
	ret
	.size revive_tracked_ped, . - revive_tracked_ped
.endif

// Returns bit 17 of a snapshot's flag word.
.ifndef FROM_C_has_snapshot_flag_17
	.section .text.has_snapshot_flag_17,"ax",@progbits
	.globl has_snapshot_flag_17
	.type has_snapshot_flag_17,@function
has_snapshot_flag_17:
	mov eax, 273
	bextr eax, dword ptr [rdi + 52], eax
	ret
	.size has_snapshot_flag_17, . - has_snapshot_flag_17
.endif

// Releases a record's camera slot, updates counts and zeroes it.
.ifndef FROM_C_clear_tracked_ped_record
	.section .text.clear_tracked_ped_record,"ax",@progbits
	.globl clear_tracked_ped_record
	.type clear_tracked_ped_record,@function
clear_tracked_ped_record:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	lea edi, [rsi + 1]
	call release_camera_override_slot
	dec dword ptr [rip + rewind_int_2f5b58]
	vxorps xmm0, xmm0, xmm0
	inc dword ptr [rip + rewind_int_2f5b5c]
	vmovups ymmword ptr [rbx + 48], ymm0
	vmovups ymmword ptr [rbx + 32], ymm0
	vmovups ymmword ptr [rbx], ymm0
	add rsp, 8
	pop rbx
	pop rbp
	vzeroupper
	ret
	.size clear_tracked_ped_record, . - clear_tracked_ped_record
.endif

// Checks an entity is not the player or otherwise excluded from rewind.
.ifndef FROM_C_is_entity_trackable
	.section .text.is_entity_trackable,"ax",@progbits
	.globl is_entity_trackable
	.type is_entity_trackable,@function
is_entity_trackable:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	xor ebx, ebx
	cmp rdi, qword ptr [rsi]
	je .L19a69b
	mov r14, rdi
	cmp rdi, qword ptr [rsi + 16]
	je .L19a69b
	mov rdi, r14
	call has_entity_component_bit
	test eax, eax
	jne .L19a69b
	mov rdi, r14
	call get_story_character_kind
	test eax, eax
	jne .L19a69b
	mov rdi, r14
	call is_entity_in_attach_list
	test eax, eax
	jne .L19a69b
	mov rdi, r14
	call is_entity_owned_by_online
	mov ebx, eax
	xor ebx, 1
.L19a69b:
	mov eax, ebx
	pop rbx
	pop r14
	pop rbp
	ret
	.size is_entity_trackable, . - is_entity_trackable
.endif

// Writes a transform matrix to an entity under a lock.
.ifndef FROM_C_set_entity_matrix_direct
	.section .text.set_entity_matrix_direct,"ax",@progbits
	.globl set_entity_matrix_direct
	.type set_entity_matrix_direct,@function
set_entity_matrix_direct:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov ebx, edx
	mov r14, rsi
	mov r15, rdi
	call has_vehicle_physics_type
	test eax, eax
	je .L19a73e
	mov rdi, r15
	call get_model_extension
	mov r12, rax
	mov eax, GAME_CODE_401050
	mov edi, GAME_EAB6F10
	call rax
	push 1
	pop rdx
	mov eax, GAME_CODE_57BA70
	mov rdi, r15
	mov rsi, r14
	mov ecx, ebx
	xor r8d, r8d
	call rax
	test r12, r12
	je .L19a72a
	or byte ptr [r12 + 552], 32
.L19a72a:
	mov eax, GAME_CODE_401000
	mov edi, GAME_EAB6F10
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	jmp rax
.L19a73e:
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size set_entity_matrix_direct, . - set_entity_matrix_direct
.endif

// Clears a ped's tasks when it is in a particular state.
.ifndef FROM_C_reset_ped_tasks
	.section .text.reset_ped_tasks,"ax",@progbits
	.globl reset_ped_tasks
	.type reset_ped_tasks,@function
reset_ped_tasks:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 64
	vmovups xmm0, xmmword ptr [rsi]
	mov rbx, rdi
	mov edi, NATIVE_GET_ENTITY_HEALTH
	mov eax, edx
	mov r14d, edx
	vmovaps xmmword ptr [rbp - 80], xmm0
	vxorps xmm0, xmm0, xmm0
	mov qword ptr [rbp - 64], rax
	vmovups ymmword ptr [rbp - 56], ymm0
	vzeroupper
	call call_entity_query_native
	cmp r14d, eax
	je .L19a7af
	mov rdi, rbx
	call is_ped_safe_to_use
	test eax, eax
	je .L19a7af
	push 77
	pop rsi
	mov rdi, rbx
	call get_entity_component_data
	test rax, rax
	je .L19a7af
	lea rsi, [rbp - 80]
	push 7
	pop rdx
	mov edi, NATIVE_SET_ENTITY_HEALTH
	call call_native_no_result_buffer
.L19a7af:
	add rsp, 64
	pop rbx
	pop r14
	pop rbp
	ret
	.size reset_ped_tasks, . - reset_ped_tasks
.endif

// Looks up the recorded entry for a ped handle if it covers the current time.
.ifndef FROM_C_find_ped_snapshot_entry
	.section .text.find_ped_snapshot_entry,"ax",@progbits
	.globl find_ped_snapshot_entry
	.type find_ped_snapshot_entry,@function
find_ped_snapshot_entry:
	mov edx, edi
	xor eax, eax
	mov rcx, qword ptr [rip + rewind_tracking_block]
	and edx, 131071
	cmp edx, 1024
	cmovae edx, eax
	imul rdx, rdx, 72
	cmp dword ptr [rcx + rdx + 2021048], edi
	jne .L19a859
	lea rdx, [rcx + rdx + 2021048]
	cmp byte ptr [rdx + 18], 0
	je .L19a846
	mov rcx, qword ptr [rcx + 2424]
	cmp qword ptr [rdx + 48], rcx
	jbe .L19a849
.L19a846:
	xor eax, eax
	ret
.L19a849:
	mov rsi, qword ptr [rdx + 56]
	xor eax, eax
	dec rsi
	cmp rsi, rcx
	cmovae rax, rdx
.L19a859:
	ret
	.size find_ped_snapshot_entry, . - find_ped_snapshot_entry
.endif

// Unsure: reads the vehicle id and seat from a ped's component.
.ifndef FROM_C_get_ped_vehicle_seat
	.section .text.get_ped_vehicle_seat,"ax",@progbits
	.globl get_ped_vehicle_seat
	.type get_ped_vehicle_seat,@function
get_ped_vehicle_seat:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov r13, rdi
	mov r12, rsi
	mov edi, GAME_48DB00
	mov rbx, rdx
	mov rsi, r13
	call get_ped_component
	xor r14d, r14d
	test rax, rax
	je .L19a8c9
	test byte ptr [rax + 16], 1
	mov r15, rax
	jne .L19a8a5
	push 114
	pop rsi
	mov rdi, r13
	call has_ped_task
	mov ecx, 131071
	test eax, eax
	jne .L19a8a9
	jmp .L19a8c9
.L19a8a5:
.if GAME_VERSION == 1002
	mov ecx, dword ptr [r15 + 40]
.else
	mov ecx, dword ptr [r15 + 48]
.endif
.L19a8a9:
	mov dword ptr [r12], ecx
.if GAME_VERSION == 1002
	movzx eax, word ptr [r15 + 34]
.else
	movzx eax, word ptr [r15 + 42]
.endif
	mov word ptr [rbx], ax
	push 1
	pop r14
	test ax, ax
	jne .L19a8c9
.if GAME_VERSION == 1002
	movzx eax, word ptr [r15 + 374]
.else
	movzx eax, word ptr [r15 + 454]
.endif
	mov word ptr [rbx], ax
.L19a8c9:
	mov eax, r14d
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size get_ped_vehicle_seat, . - get_ped_vehicle_seat
.endif

// Calls natives that clear an entity's state and set a new vector.
.ifndef FROM_C_reset_entity_motion
	.section .text.reset_entity_motion,"ax",@progbits
	.globl reset_entity_motion
	.type reset_entity_motion,@function
reset_entity_motion:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov rbx, rsi
	mov r14, rdi
	push 2
	pop r15
	mov edi, NATIVE_EVENT_FLUSH_PED_RESPONSE_EVENT_TRACKER
	mov rsi, r14
	mov edx, r15d
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	mov edi, NATIVE_EVENT_FLUSH_ALL_EVENT_TRACKERS
	mov rsi, r14
	mov edx, r15d
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	mov rcx, qword ptr [rbx]
	mov r8, qword ptr [rbx + 8]
	push 4
	pop rdx
	mov edi, NATIVE_FORGET_PED_MEMORY_OF_ENTITY
	mov rsi, r14
	xor r9d, r9d
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	jmp call_native_int
	.size reset_entity_motion, . - reset_entity_motion
.endif

// Applies the recorded bones and position of a ped.
.ifndef FROM_C_restore_ped_pose
	.section .text.restore_ped_pose,"ax",@progbits
	.globl restore_ped_pose
	.type restore_ped_pose,@function
restore_ped_pose:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 232
	mov rbx, qword ptr [rip + rewind_tracking_block]
	mov r13, rdi
	mov edi, esi
	mov dword ptr [rbp - 76], esi
	call find_ped_snapshot_entry
	mov r12, rax
	call has_free_task_slots
	test eax, eax
	je .L19acd9
	xor eax, eax
	test r12, r12
	sete al
	add dword ptr [rip + rewind_int_2f5b40], eax
	test r12, r12
	je .L19aca8
	mov edi, GAME_CD0FF20
	call read_game_global_pointer
	mov qword ptr [rbp - 104], r13
	mov qword ptr [rbp - 88], rax
	test rax, rax
	je .L19a9c3
	mov rcx, rax
	mov rax, qword ptr [rax]
	mov rdx, qword ptr [rcx + 32]
	mov ecx, dword ptr [rcx + 40]
	mov qword ptr [rbp - 64], rax
	mov qword ptr [rbp - 72], rdx
	mov dword ptr [rbp - 52], ecx
	jmp .L19a9da
.L19a9c3:
	mov qword ptr [rbp - 72], 0
	mov qword ptr [rbp - 64], 0
	mov dword ptr [rbp - 52], 0
.L19a9da:
	mov eax, dword ptr [r12 + 12]
	movzx r13d, word ptr [r12 + 16]
	mov edi, GAME_E090BF0
	and eax, 131071
	mov qword ptr [rbp - 96], rax
	call read_game_global_pointer
	mov r14, rax
	mov qword ptr [rbp - 48], 0
	test rax, rax
	je .L19aa0e
	mov r15, qword ptr [r14 + 16]
	jmp .L19aa11
.L19aa0e:
	xor r15d, r15d
.L19aa11:
	test r13d, r13d
	je .L19aa43
	mov rdi, r15
	call is_valid_pointer
	test eax, eax
	je .L19aa43
	cmp dword ptr [r14 + 12], r13d
	jbe .L19aa43
	mov eax, r13d
	mov r14, qword ptr [r15 + 8*rax]
	mov rdi, r14
	call is_valid_pointer
	test eax, eax
	je .L19aa43
	mov eax, dword ptr [r14 + 8]
	mov qword ptr [rbp - 48], rax
.L19aa43:
	mov r15, qword ptr [rbp - 96]
	mov r13, qword ptr [rbp - 104]
	cmp r15d, 131071
	je .L19aaaa
	mov r14, qword ptr [rbp - 64]
	mov rdi, r14
	call is_valid_pointer
	test eax, eax
	je .L19aaaa
	mov rdi, qword ptr [rbp - 72]
	call is_valid_pointer
	test eax, eax
	je .L19aaaa
	mov rdx, qword ptr [rbp - 88]
	cmp r15d, dword ptr [rdx + 12]
	jae .L19aaaa
	mov rax, qword ptr [rbp - 72]
	mov ecx, dword ptr [r12 + 12]
	mov eax, dword ptr [rax + 4*r15]
	xor ecx, eax
	cmp ecx, 131071
	ja .L19aaaa
	andn eax, eax, dword ptr [rbp - 52]
	mov r12, qword ptr [rbp - 48]
	jne .L19aaae
	mov eax, dword ptr [rdx + 8]
	imul rax, r15
	add r14, rax
	jmp .L19aab1
.L19aaaa:
	mov r12, qword ptr [rbp - 48]
.L19aaae:
	xor r14d, r14d
.L19aab1:
	vmovups xmm0, xmmword ptr [r13]
	mov qword ptr [rbp - 64], r14
	vmovaps xmmword ptr [rbp - 208], xmm0
	test r14, r14
	je .L19aace
	mov rax, qword ptr [r14 + 16]
	jmp .L19aad0
.L19aace:
	xor eax, eax
.L19aad0:
	vmovaps ymm1, ymmword ptr [rip + rewind_block_244fc0]
	vxorps xmm0, xmm0, xmm0
	mov r15d, r12d
	lea r14, [rip + rewind_data_2f5b44]
	mov qword ptr [rbp - 192], rax
	vmovups ymmword ptr [rbp - 184], ymm0
	mov qword ptr [rbp - 152], 1
	mov qword ptr [rbp - 144], r15
	vmovups ymmword ptr [rbp - 136], ymm1
	test rax, rax
	je .L19ab3b
	lea rsi, [rbp - 192]
	push 2
	pop rdx
	mov edi, NATIVE_DOES_SCENARIO_POINT_EXIST
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	vzeroupper
	call call_native_int
	test al, 1
	jne .L19abc4
.L19ab3b:
	inc dword ptr [r14]
	test r12d, r12d
	je .L19aca8
	vmovups xmm0, xmmword ptr [r13]
	vmovaps ymm1, ymmword ptr [rip + rewind_block_245220]
	lea rsi, [rbp - 272]
	vmovaps xmmword ptr [rsi], xmm0
	mov qword ptr [rsi + 16], r15
	vmovups ymmword ptr [rsi + 24], ymm1
	and qword ptr [rsi + 56], 0
	push 8
	pop rdx
	mov edi, NATIVE_TASK_START_SCENARIO_IN_PLACE_HASH
	vzeroupper
	call call_native_no_result_buffer
	lea r14, [rbp - 80]
	lea r15, [rbp - 56]
	mov rdi, r13
	mov rsi, r14
	mov rdx, r15
	call get_vehicle_model_class_values
	cmp dword ptr [r14], 182
	lea rsi, [rip + rewind_data_2f5b50]
	lea rdx, [rip + rewind_data_2f5b54]
	setne al
	cmp dword ptr [r15], 2
	setae cl
	or cl, al
	cmovne rdx, rsi
	inc dword ptr [rdx]
	test cl, cl
	je .L19ac1d
	jmp .L19aca8
.L19abc4:
	mov rax, qword ptr [rbp - 64]
	test byte ptr [rax + 30], 4
	jne .L19aca2
	lea rsi, [rbp - 208]
	push 13
	pop rdx
	mov edi, NATIVE_TASK_USE_SCENARIO_POINT
	call call_native_no_result_buffer
	lea r14, [rbp - 80]
	lea rdx, [rbp - 56]
	mov rdi, r13
	mov rsi, r14
	call get_vehicle_model_class_values
	cmp dword ptr [r14], 195
	lea r14, [rip + rewind_data_2f5b50]
	jne .L19ab3b
	cmp dword ptr [rbp - 56], 1
	ja .L19ab3b
	inc dword ptr [rip + rewind_int_2f5b4c]
.L19ac1d:
	xor r12d, r12d
	lea r14, [rbp - 208]
	lea r15, [rbp - 272]
.L19ac2e:
	cmp r12, 3072
	je .L19acd9
	mov dword ptr [rbp - 272], 1
	cmp byte ptr [rbx + r12 + 2099168], 0
	je .L19ac9c
	mov eax, dword ptr [rbp - 76]
	cmp dword ptr [rbx + r12 + 2099136], eax
	jne .L19ac9c
	mov edi, dword ptr [rbx + r12 + 2099140]
	call get_entity_by_script_index
	test rax, rax
	je .L19ac9c
	mov rdi, rax
	mov r13, rax
	call get_ped_motion_object
	test rax, rax
	je .L19ac9c
	mov rdi, r13
	mov rsi, r14
	mov rdx, r15
	call get_entity_handle_limited
	test eax, eax
	je .L19ac9c
	mov rdi, r14
	push 4
	pop rsi
	call delete_tracked_entity
.L19ac9c:
	add r12, 48
	jmp .L19ac2e
.L19aca2:
	inc dword ptr [rip + rewind_int_2f5b48]
.L19aca8:
	mov edi, NATIVE_GET_PED_RELATIONSHIP_GROUP_HASH
	mov rsi, r13
	vzeroupper
	call call_entity_query_native
	cmp eax, 2761840924
	je .L19acd9
	lea rdx, [rip + data_25d6d0]
	push 4
	pop rcx
	mov edi, NATIVE_TASK_WANDER_WITH_FLAGS
	mov rsi, r13
	xor r8d, r8d
	call call_native_with_format
.L19acd9:
	add rsp, 232
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size restore_ped_pose, . - restore_ped_pose
.endif

// Publishes an empty camera override and frees its slot.
.ifndef FROM_C_release_rewind_camera
	.section .text.release_rewind_camera,"ax",@progbits
	.globl release_rewind_camera
	.type release_rewind_camera,@function
release_rewind_camera:
	cmp qword ptr [rip + camera_frame_data], 0
	je .L19ae65
	push rbp
	mov rbp, rsp
	sub rsp, 160
	lea rdi, [rbp - 160]
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [rdi + 120], ymm0
	vmovups ymmword ptr [rdi + 96], ymm0
	vmovups ymmword ptr [rdi + 64], ymm0
	vmovups ymmword ptr [rdi + 32], ymm0
	vmovups ymmword ptr [rdi], ymm0
	vzeroupper
	call publish_camera_override
	xor edi, edi
	add rsp, 160
	pop rbp
	jmp release_camera_override_slot
.L19ae65:
	ret
	.size release_rewind_camera, . - release_rewind_camera
.endif

// Unsure: replaces a function pointer in a game object during rewind and restores it.
.ifndef FROM_C_swap_vehicle_damage_handler
	.section .text.swap_vehicle_damage_handler,"ax",@progbits
	.globl swap_vehicle_damage_handler
	.type swap_vehicle_damage_handler,@function
swap_vehicle_damage_handler:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov r14, qword ptr [rip + rewind_history_data]
	mov ebx, edi
	mov edi, GAME_E946048
	call read_pointer_safely
	test rax, rax
	sete cl
	test ebx, ebx
	sete dl
	or dl, cl
	jne .L19e07e
	mov rcx, qword ptr [rax + 134648]
	cmp rcx, GAME_411550
	je .L19e0ad
	mov qword ptr [r14 + 2044248], rcx
	mov ecx, GAME_411550
	jmp .L19e0a6
.L19e07e:
	test ebx, ebx
	setne cl
	test rax, rax
	sete dl
	or dl, cl
	jne .L19e0ad
	mov rcx, qword ptr [r14 + 2044248]
	test rcx, rcx
	je .L19e0ad
	cmp qword ptr [rax + 134648], GAME_411550
	jne .L19e0ad
.L19e0a6:
	mov qword ptr [rax + 134648], rcx
.L19e0ad:
	xor eax, eax
	test ebx, ebx
	setne al
	lea eax, [rax + 2*rax]
	mov dword ptr [r14 + 2044232], eax
	pop rbx
	pop r14
	pop rbp
	ret
	.size swap_vehicle_damage_handler, . - swap_vehicle_damage_handler
.endif

// Removes changed vehicle recipes and adds back the recorded ones.
.ifndef FROM_C_restore_vehicle_recipes
	.section .text.restore_vehicle_recipes,"ax",@progbits
	.globl restore_vehicle_recipes
	.type restore_vehicle_recipes,@function
restore_vehicle_recipes:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov rbx, rsi
	mov r14, rdi
	lea r12, [rip + data_2447f0]
	xor r13d, r13d
	push 3
	pop r15
.L19e0e5:
	mov rdi, r14
	call get_entity_from_handle
	test rax, rax
	je .L19e15e
	cmp r13, 2
	jae .L19e15e
	cmp dword ptr [rbx + 4*r13], 0
	je .L19e155
	mov rdi, r14
	call get_entity_from_handle
	mov esi, dword ptr [r12]
	mov rdi, rax
	call get_vehicle_part_value
	test eax, eax
	je .L19e135
	cmp eax, dword ptr [rbx + 4*r13]
	je .L19e13d
	mov ecx, eax
	mov edi, NATIVE_REMOVE_MOD_ITEM_FROM_VEHICLE
	mov rsi, r14
	mov edx, r15d
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
.L19e135:
	mov eax, dword ptr [rbx + 4*r13]
	test eax, eax
	je .L19e155
.L19e13d:
	mov ecx, eax
	mov edi, NATIVE_ADD_MOD_ITEM_TO_VEHICLE
	mov rsi, r14
	mov edx, r15d
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
.L19e155:
	inc r13
	add r12, 4
	jmp .L19e0e5
.L19e15e:
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size restore_vehicle_recipes, . - restore_vehicle_recipes
.endif

// Finds the recorded vehicle in the pool and checks it is unchanged.
.ifndef FROM_C_resolve_recorded_vehicle
	.section .text.resolve_recorded_vehicle,"ax",@progbits
	.globl resolve_recorded_vehicle
	.type resolve_recorded_vehicle,@function
resolve_recorded_vehicle:
	cmp dword ptr [rdi + 16], 0
	je .L19e1e8
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 16
	mov rbx, rdi
	push 2
	pop rdi
	lea rsi, [rbp - 20]
	call get_entity_pool_by_type
	test rax, rax
	je .L19e1dd
	movzx esi, word ptr [rbx + 24]
	cmp dword ptr [rbp - 20], esi
	jbe .L19e1dd
	mov rcx, qword ptr [rax + 32]
	mov edx, esi
	mov ecx, dword ptr [rcx + 4*rdx]
	cmp ecx, dword ptr [rbx + 12]
	jne .L19e1dd
	push 2
	pop rdx
	mov rdi, rax
	call get_typed_pool_entry
	test rax, rax
	je .L19e1dd
	mov r14, rax
	mov eax, dword ptr [rax + 156]
	cmp eax, dword ptr [rbx + 8]
	jne .L19e1dd
	mov rdi, r14
	call get_entity_model_hash
	mov rcx, rax
	xor eax, eax
	cmp rcx, qword ptr [rbx]
	cmove rax, r14
	jmp .L19e1df
.L19e1dd:
	xor eax, eax
.L19e1df:
	add rsp, 16
	pop rbx
	pop r14
	pop rbp
	ret
.L19e1e8:
	xor eax, eax
	ret
	.size resolve_recorded_vehicle, . - resolve_recorded_vehicle
.endif

// Checks a vehicle has the components needed for damage restore.
.ifndef FROM_C_can_vehicle_take_damage_state
	.section .text.can_vehicle_take_damage_state,"ax",@progbits
	.globl can_vehicle_take_damage_state
	.type can_vehicle_take_damage_state,@function
can_vehicle_take_damage_state:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov rbx, rdi
	call is_entity_vehicle
	xor r14d, r14d
	test eax, eax
	je .L19e237
	push 12
	pop rsi
	mov rdi, rbx
	call get_entity_extension
	test rax, rax
	je .L19e237
	mov rdi, rbx
	xor esi, esi
	call get_entity_extension
	test rax, rax
	je .L19e226
	push 1
	pop r14
	jmp .L19e237
.L19e226:
	mov al, byte ptr [rbx + 250]
	xor r14d, r14d
	add al, -7
	cmp al, 5
	setb r14b
.L19e237:
	mov eax, r14d
	pop rbx
	pop r14
	pop rbp
	ret
	.size can_vehicle_take_damage_state, . - can_vehicle_take_damage_state
.endif

// Sets six wheels back to their recorded health and state.
.ifndef FROM_C_restore_vehicle_wheels
	.section .text.restore_vehicle_wheels,"ax",@progbits
	.globl restore_vehicle_wheels
	.type restore_vehicle_wheels,@function
restore_vehicle_wheels:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	mov al, byte ptr [rdi + 40]
	mov r15, rsi
	xor r13d, r13d
	mov dword ptr [rbp - 48], ecx
	mov qword ptr [rbp - 56], rdx
	mov qword ptr [rbp - 72], rdi
	mov byte ptr [rdi + 40], 0
	mov byte ptr [rbp - 41], al
.L19e26b:
	cmp r13, 6
	je .L19e3d6
	mov rdi, r15
	mov esi, r13d
	call get_vehicle_wheel_data
	mov rcx, qword ptr [rbp - 72]
	mov rbx, rax
	mov r12b, byte ptr [rcx + r13 + 1648]
	movzx r14d, r12b
	test rbx, rbx
	jne .L19e2db
	cmp r12b, -1
	je .L19e2db
	cmp byte ptr [rbp - 41], 0
	je .L19e2db
	vcvtsi2ss xmm0, xmm15, r14d
	vdivss xmm0, xmm0, dword ptr [rip + int_240554]
	mov rsi, qword ptr [rbp - 56]
	mov edi, NATIVE_SET_VEHICLE_DOOR_CONTROL
	vmovd r9d, xmm0
	push 5
	pop rdx
	mov rcx, r13
	xor r8d, r8d
	call call_native_int
	mov rdi, r15
	mov esi, r13d
	call get_vehicle_wheel_data
	mov rbx, rax
.L19e2db:
	mov rdi, rbx
	call get_wheel_health_byte
	test rbx, rbx
	je .L19e3ce
	cmp r12b, -1
	je .L19e3ce
	movzx ecx, al
	mov edx, r14d
	sub edx, ecx
	add edx, 2
	cmp edx, 4
	ja .L19e30f
	test r14d, r14d
	jne .L19e372
	test al, al
	je .L19e372
.L19e30f:
	inc dword ptr [rip + rewind_int_2f5d70]
	cmp dword ptr [rbp - 48], 0
	je .L19e384
	test r14d, r14d
	je .L19e3b3
	vcvtsi2ss xmm0, xmm15, r14d
	vdivss xmm0, xmm0, dword ptr [rip + int_240554]
	mov edi, GAME_EAB6F10
	mov eax, GAME_CODE_401050
	mov dword ptr [rbp - 64], 64
	vmovss dword ptr [rbp - 60], xmm0
	call rax
	vmovss xmm0, dword ptr [rbp - 60]
	mov rdi, rbx
	xor esi, esi
	lea rdx, [rbp - 64]
	xor ecx, ecx
	push 1
	pop r8
	mov eax, GAME_CODE_3A18FF0
	call rax
	mov edi, GAME_EAB6F10
	mov eax, GAME_CODE_401000
	call rax
	jmp .L19e3ce
.L19e372:
	cmp dword ptr [rbp - 48], 0
	jne .L19e3ce
	test byte ptr [rbx + 88], 64
	je .L19e3ce
	inc dword ptr [rip + rewind_int_2f5d70]
.L19e384:
	and byte ptr [rbx + 88], -65
	test r14d, r14d
	je .L19e3b3
	vcvtsi2ss xmm0, xmm15, r14d
	vdivss xmm0, xmm0, dword ptr [rip + int_240554]
	mov rsi, qword ptr [rbp - 56]
	mov edi, NATIVE_SET_VEHICLE_DOOR_CONTROL
	vmovd r9d, xmm0
	push 5
	pop rdx
	mov rcx, r13
	xor r8d, r8d
	jmp .L19e3c9
.L19e3b3:
	mov rsi, qword ptr [rbp - 56]
	mov edi, NATIVE_SET_VEHICLE_DOOR_SHUT
	push 4
	pop rdx
	mov rcx, r13
	push 1
	pop r8
	xor r9d, r9d
.L19e3c9:
	call call_native_int
.L19e3ce:
	inc r13
	jmp .L19e26b
.L19e3d6:
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size restore_vehicle_wheels, . - restore_vehicle_wheels
.endif

// Restores the status bytes of game records and keeps a pruned saved list.
.ifndef FROM_C_restore_world_record_states
	.section .text.restore_world_record_states,"ax",@progbits
	.globl restore_world_record_states
	.type restore_world_record_states,@function
restore_world_record_states:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov r14, qword ptr [rip + rewind_history_data]
	cmp dword ptr [r14 + 1495260], 0
	je .L19e4de
	mov ebx, edi
	call get_world_record_count
	lea rcx, [r14 + 1495272]
	mov eax, eax
	lea rdx, [r14 + 1495280]
	xor esi, esi
.L19e41a:
	cmp rsi, rax
	je .L19e47b
	imul rdi, rsi, 656
	mov r9, rdx
	xor r10d, r10d
	mov r8b, byte ptr [rdi + GAME_D5837B7]
.L19e433:
	mov r11d, r8d
	and r11b, -2
	cmp r11b, 2
	jne .L19e476
	mov r11d, dword ptr [r14 + 1495260]
	cmp r10, r11
	jae .L19e476
	mov r11d, dword ptr [r9 - 8]
	cmp r11d, dword ptr [rdi + GAME_D5837BC]
	jne .L19e46d
	test ebx, ebx
	je .L19e463
	cmp dword ptr [r9 - 4], ebx
	jne .L19e46d
.L19e463:
	mov r8b, byte ptr [r9]
	mov byte ptr [rdi + GAME_D5837B7], r8b
.L19e46d:
	inc r10
	add r9, 12
	jmp .L19e433
.L19e476:
	inc rsi
	jmp .L19e41a
.L19e47b:
	mov edx, dword ptr [r14 + 1495260]
	lea rax, [r14 + 1495276]
	xor edi, edi
	imul rsi, rdx, 12
	xor edx, edx
.L19e491:
	cmp rsi, rdi
	je .L19e4c3
	test ebx, ebx
	je .L19e4bd
	cmp dword ptr [rax + rdi], ebx
	je .L19e4bd
	mov r9d, edx
	lea r8, [rax + rdi - 4]
	inc edx
	imul r9, r9, 12
	mov r10d, dword ptr [r8 + 8]
	mov dword ptr [rcx + r9 + 8], r10d
	mov r8, qword ptr [r8]
	mov qword ptr [rcx + r9], r8
.L19e4bd:
	add rdi, 12
	jmp .L19e491
.L19e4c3:
	mov dword ptr [r14 + 1495260], edx
	mov edi, dword ptr [r14 + 1495256]
	test edi, edi
	je .L19e4de
	pop rbx
	pop r14
	pop rbp
	jmp flag_records_newer_than
.L19e4de:
	pop rbx
	pop r14
	pop rbp
	ret
	.size restore_world_record_states, . - restore_world_record_states
.endif

// Returns the game's record count capped at 2500.
.ifndef FROM_C_get_world_record_count
	.section .text.get_world_record_count,"ax",@progbits
	.globl get_world_record_count
	.type get_world_record_count,@function
get_world_record_count:
	mov ecx, dword ptr [GAME_D5836E4]
	mov eax, 2500
	cmp ecx, eax
	cmovb eax, ecx
	ret
	.size get_world_record_count, . - get_world_record_count
.endif

// Marks game records created after a time for removal unless owned by tracked vehicles.
.ifndef FROM_C_flag_records_newer_than
	.section .text.flag_records_newer_than,"ax",@progbits
	.globl flag_records_newer_than
	.type flag_records_newer_than,@function
flag_records_newer_than:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov ebx, edi
	call get_world_record_count
	mov r15d, eax
	xor r12d, r12d
	push 16
	pop r13
.L19e606:
	cmp r12, r15
	je .L19e67a
	imul r14, r12, 656
	cmp dword ptr [r14 + GAME_D583840], ebx
	js .L19e62f
	add r14, GAME_D5836F0
	mov al, byte ptr [r14 + 199]
	and al, -2
	cmp al, 2
	jne .L19e634
.L19e62f:
	inc r12
	jmp .L19e606
.L19e634:
	mov rdi, r14
	call get_world_record_owner
	mov rcx, r13
	xor edx, edx
.L19e641:
	test eax, eax
	je .L19e62f
	cmp rdx, 31
	ja .L19e62f
	mov rsi, qword ptr [rip + rewind_history_data]
	cmp dword ptr [rsi + rcx], 0
	je .L19e66e
	cmp dword ptr [rsi + rcx - 8], eax
	jne .L19e66e
	or byte ptr [r14 + 604], 1
	xor eax, eax
	inc dword ptr [rip + rewind_int_2f5d74]
.L19e66e:
	inc rdx
	add rcx, 10872
	jmp .L19e641
.L19e67a:
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size flag_records_newer_than, . - flag_records_newer_than
.endif

// Returns the owner id of a game record when its type qualifies.
.ifndef FROM_C_get_world_record_owner
	.section .text.get_world_record_owner,"ax",@progbits
	.globl get_world_record_owner
	.type get_world_record_owner,@function
get_world_record_owner:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov r14, qword ptr [rdi]
	mov r15d, dword ptr [rdi + 252]
	mov rbx, rdi
	mov rdi, r14
	call is_valid_pointer
	mov ecx, eax
	xor eax, eax
	mov edx, 0
	test ecx, ecx
	je .L19e6b9
	mov edx, dword ptr [r14 + 4]
.L19e6b9:
	cmp r15d, 31
	ja .L19e6e6
	mov ecx, 4279238655
	bt ecx, r15d
	jae .L19e6e6
	test byte ptr [rbx + 604], 1
	jne .L19e6e6
	mov ecx, edx
	xor eax, eax
	and ecx, 4063232
	cmp ecx, 262144
	cmove eax, edx
.L19e6e6:
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size get_world_record_owner, . - get_world_record_owner
.endif

// Finds the two history frames around the playback time and the blend factor.
.ifndef FROM_C_find_rewind_playback_frame
	.section .text.find_rewind_playback_frame,"ax",@progbits
	.globl find_rewind_playback_frame
	.type find_rewind_playback_frame,@function
find_rewind_playback_frame:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov esi, dword ptr [rdi + 2460]
	mov r14d, dword ptr [rdi + 2468]
	mov rbx, rdi
	dec esi
	call get_history_ring_index
	mov r8, qword ptr [rbx + 32]
	mov ecx, eax
	mov r9d, 302
.L19e77e:
	movsxd rax, r14d
	mov rdi, r8
	mov rsi, qword ptr [rbx + 8*rax + 40]
	sub rdi, rsi
	jae .L19e7a6
	cmp r14d, ecx
	je .L19e7a6
	add r14d, 301
	mov eax, r14d
	cdq
	idiv r9d
	mov r14d, edx
	jmp .L19e77e
.L19e7a6:
	mov edx, r14d
	cmp r14d, dword ptr [rbx + 2456]
	je .L19e7be
	lea eax, [r14 + 1]
	mov ecx, 302
	cdq
	idiv ecx
.L19e7be:
	vxorps xmm0, xmm0, xmm0
	mov dword ptr [rbx + 2468], r14d
	mov dword ptr [rbx + 2472], edx
	cmp r14d, edx
	je .L19e822
	test rdi, rdi
	js .L19e7e0
	vcvtsi2ss xmm0, xmm15, rdi
	jmp .L19e7f5
.L19e7e0:
	mov rax, rdi
	and edi, 1
	shr rax
	or rdi, rax
	vcvtsi2ss xmm0, xmm15, rdi
	vaddss xmm0, xmm0, xmm0
.L19e7f5:
	movsxd rax, edx
	mov rax, qword ptr [rbx + 8*rax + 40]
	sub rax, rsi
	js .L19e809
	vcvtsi2ss xmm1, xmm15, rax
	jmp .L19e81e
.L19e809:
	mov rcx, rax
	and eax, 1
	shr rcx
	or rax, rcx
	vcvtsi2ss xmm1, xmm15, rax
	vaddss xmm1, xmm1, xmm1
.L19e81e:
	vdivss xmm0, xmm0, xmm1
.L19e822:
	vmovss dword ptr [rbx + 2476], xmm0
	pop rbx
	pop r14
	pop rbp
	ret
	.size find_rewind_playback_frame, . - find_rewind_playback_frame
.endif

// Returns the ring index a number of frames back in 302 slots.
.ifndef FROM_C_get_history_ring_index
	.section .text.get_history_ring_index,"ax",@progbits
	.globl get_history_ring_index
	.type get_history_ring_index,@function
get_history_ring_index:
	mov eax, dword ptr [rdi + 2456]
	mov ecx, 302
	sub eax, esi
	add eax, ecx
	cdq
	idiv ecx
	mov eax, edx
	ret
	.size get_history_ring_index, . - get_history_ring_index
.endif

// Unsure: combines two entity values and returns the larger or -1.
.ifndef FROM_C_get_entity_recording_id
	.section .text.get_entity_recording_id,"ax",@progbits
	.globl get_entity_recording_id
	.type get_entity_recording_id,@function
get_entity_recording_id:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov rbx, rdi
	call is_entity_on_native_check
	mov edi, eax
	mov r14d, eax
	call get_police_incident_id
	mov rdi, rbx
	mov r15d, eax
	call get_wanted_level
	cmp r15d, eax
	not r14d
	cmovle r15d, eax
	or r14d, eax
	push -1
	pop rax
	cmovne eax, r15d
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size get_entity_recording_id, . - get_entity_recording_id
.endif

// Keeps the four most recently used vehicles at the front of a list.
.ifndef FROM_C_remember_recent_vehicle
	.section .text.remember_recent_vehicle,"ax",@progbits
	.globl remember_recent_vehicle
	.type remember_recent_vehicle,@function
remember_recent_vehicle:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	and qword ptr [rbp - 32], 0
	mov r15, qword ptr [rip + rewind_vehicle_list]
	mov rbx, rdi
	call get_recent_vehicle_rank
	cmp eax, 1
	mov r14d, eax
	sete al
	test rbx, rbx
	sete cl
	or cl, al
	jne .L19e904
	lea rsi, [rbp - 28]
	mov rdi, rbx
	call is_live_vehicle_pointer
	test eax, eax
	je .L19e904
	mov eax, dword ptr [rbx + 156]
	sub r14d, 1
	mov dword ptr [rbp - 32], eax
	push 3
	pop rax
	cmovae eax, r14d
	cdqe
.L19e8e1:
	sub rax, 1
	jb .L19e8f9
	mov rcx, qword ptr [r15 + 8*rax + 1347376]
	mov qword ptr [r15 + 8*rax + 1347384], rcx
	jmp .L19e8e1
.L19e8f9:
	mov rax, qword ptr [rbp - 32]
	mov qword ptr [r15 + 1347376], rax
.L19e904:
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size remember_recent_vehicle, . - remember_recent_vehicle
.endif

// Scans a pool and picks the nearest suitable entities to record.
.ifndef FROM_C_collect_entities_to_record
	.section .text.collect_entities_to_record,"ax",@progbits
	.globl collect_entities_to_record
	.type collect_entities_to_record,@function
collect_entities_to_record:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 568
	mov rax, qword ptr [rip + rewind_vehicle_list]
	lea rbx, [rbp - 204]
	mov r15d, esi
	mov qword ptr [rbp - 64], r8
	mov qword ptr [rbp - 200], rcx
	mov qword ptr [rbp - 136], rdx
	vmovss dword ptr [rbp - 72], xmm0
	mov r14d, edi
	mov rsi, rbx
	mov qword ptr [rbp - 112], rax
	call get_entity_pool_by_type
	mov esi, dword ptr [rbx]
	mov qword ptr [rbp - 120], rax
	test esi, esi
	je .L19effa
	mov qword ptr [rbp - 56], r15
	xor r15d, r15d
	mov eax, esi
	mov edx, 0
	mov ecx, 0
	mov dword ptr [rbp - 44], r14d
	cmp r14d, 4
	jne .L19e9a7
	mov rcx, qword ptr [rbp - 112]
	xor edx, edx
	mov eax, dword ptr [rcx + 1347332]
	mov ecx, dword ptr [rcx + 1347368]
	div esi
	mov eax, esi
	shr eax, 3
	lea eax, [rax + rdx + 1]
	cmp eax, esi
	cmovae eax, esi
.L19e9a7:
	vmovss xmm0, dword ptr [rbp - 72]
	mov dword ptr [rbp - 76], eax
	sub eax, edx
	mov qword ptr [rbp - 128], rdx
	sub edx, ecx
	mov r14d, dword ptr [rbp - 44]
	xor ebx, ebx
	mov dword ptr [rbp - 152], esi
	add eax, ecx
	mov qword ptr [rbp - 144], rdx
	mov qword ptr [rbp - 176], rax
	mov rax, qword ptr [rbp - 56]
	lea edx, [rax - 1]
	mov dword ptr [rbp - 156], edx
	mov edx, eax
	vmulss xmm0, xmm0, xmm0
	lea rax, [rdx - 1]
	mov qword ptr [rbp - 192], rdx
	mov qword ptr [rbp - 184], rax
	mov eax, ecx
	mov qword ptr [rbp - 72], rax
	vmovss dword ptr [rbp - 104], xmm0
.L19ea03:
	cmp rbx, qword ptr [rbp - 176]
	je .L19ebd6
	cmp rbx, qword ptr [rbp - 72]
	jae .L19ea40
	mov rax, qword ptr [rbp - 112]
	mov r13d, dword ptr [rax + 4*rbx + 1347336]
	cmp r13d, dword ptr [rbp - 152]
	jae .L19eba1
	cmp r13d, dword ptr [rbp - 128]
	jb .L19ea4b
	cmp r13d, dword ptr [rbp - 76]
	jae .L19ea4b
	jmp .L19eba1
.L19ea40:
	mov rax, qword ptr [rbp - 144]
	lea r13d, [rax + rbx]
.L19ea4b:
	mov rdi, qword ptr [rbp - 120]
	mov esi, r13d
	mov edx, r14d
	call get_typed_pool_entry
	test rax, rax
	je .L19eba1
	mov rsi, qword ptr [rbp - 136]
	mov rdi, rax
	lea rdx, [rbp - 320]
	mov r12, rax
	call get_squared_distance_to_entity
	vmovaps xmm1, xmm0
	cmp r14d, 2
	jne .L19eab1
	vmovss xmm0, dword ptr [rip + int_240730]
	vucomiss xmm0, xmm1
	jbe .L19eab1
	mov rdi, r12
	vmovss dword ptr [rbp - 96], xmm1
	call get_recent_vehicle_rank
	vmovss xmm1, dword ptr [rbp - 96]
	test eax, eax
	je .L19eab1
	add eax, -9
	vcvtsi2ss xmm1, xmm15, eax
.L19eab1:
	vmovss xmm0, dword ptr [rbp - 104]
	vucomiss xmm0, xmm1
	jbe .L19eb9b
	mov rax, qword ptr [rbp - 56]
	cmp r15d, eax
	jne .L19eb02
	vmovss xmm0, dword ptr [rip + int_240038]
	cmp dword ptr [rbp - 44], 4
	sete cl
	vucomiss xmm0, xmm1
	seta dl
	test cl, dl
	jne .L19eb9e
	mov rax, qword ptr [rbp - 192]
	vucomiss xmm1, dword ptr [rbp + 4*rax - 420]
	mov rax, qword ptr [rbp - 56]
	jb .L19eb1a
	jmp .L19eb9e
.L19eb02:
	cmp dword ptr [rbp - 44], 4
	jne .L19eb1a
	vmovss xmm0, dword ptr [rip + int_240038]
	vucomiss xmm0, xmm1
	ja .L19eb9b
.L19eb1a:
	mov rsi, qword ptr [rbp - 200]
	mov rdi, r12
	vmovss dword ptr [rbp - 96], xmm1
	call is_entity_recordable
	test eax, eax
	je .L19eb9b
	xor eax, eax
	cmp r15d, dword ptr [rbp - 56]
	mov esi, dword ptr [rbp - 156]
	mov rdx, qword ptr [rbp - 184]
	vmovss xmm1, dword ptr [rbp - 96]
	movsxd rcx, r15d
	setl al
	add eax, r15d
	cmp r15d, esi
	cmovl esi, r15d
	cmp rdx, rcx
	cmovl rcx, rdx
	mov edx, ecx
	sub edx, esi
	mov rsi, rcx
.L19eb68:
	sub rsi, 1
	jb .L19ebab
	vmovss xmm0, dword ptr [rbp + 4*rsi - 416]
	vucomiss xmm0, xmm1
	jbe .L19eba9
	mov rdi, qword ptr [rbp + 8*rsi - 608]
	vmovss dword ptr [rbp + 4*rcx - 416], xmm0
	mov qword ptr [rbp + 8*rcx - 608], rdi
	mov rcx, rsi
	jmp .L19eb68
.L19eb9b:
	mov eax, r15d
.L19eb9e:
	mov r15d, eax
.L19eba1:
	inc rbx
	jmp .L19ea03
.L19eba9:
	mov edx, ecx
.L19ebab:
	mov rsi, qword ptr [rbp - 120]
	movsxd rcx, edx
	mov dword ptr [rbp + 8*rcx - 608], r13d
	mov rdx, qword ptr [rsi + 32]
	mov esi, r13d
	mov edx, dword ptr [rdx + 4*rsi]
	vmovss dword ptr [rbp + 4*rcx - 416], xmm1
	mov dword ptr [rbp + 8*rcx - 604], edx
	jmp .L19eb9e
.L19ebd6:
	mov r14d, dword ptr [rbp - 44]
	cmp r14d, 4
	jne .L19ebf8
	mov rax, qword ptr [rbp - 112]
	mov ecx, dword ptr [rbp - 76]
	mov dword ptr [rax + 1347332], ecx
	and dword ptr [rax + 1347368], 0
	push 1
	jmp .L19ebfa
.L19ebf8:
	push 2
.L19ebfa:
	pop rax
	vbroadcastss xmm0, dword ptr [rip + int_240984]
	mov rdi, qword ptr [rbp - 64]
	mov edx, r15d
	lea rcx, [rbp - 160]
	mov dword ptr [rcx], eax
	sar edx, 31
	lea rax, [rdi + 16]
	lea rsi, [rdi + 4048]
	lea rcx, [rdi + 3128]
	mov qword ptr [rbp - 104], rax
	andn eax, edx, r15d
	xor r15d, r15d
	mov qword ptr [rbp - 128], rsi
	mov qword ptr [rbp - 144], rcx
	mov qword ptr [rbp - 72], rax
	vmovaps xmmword ptr [rbp - 176], xmm0
	jmp .L19eff0
.L19ec51:
	mov r13d, dword ptr [rbp + 8*r15 - 608]
	cmp r14d, 4
	jne .L19ec7a
	mov rdx, qword ptr [rbp - 112]
	mov eax, dword ptr [rdx + 1347368]
	lea ecx, [rax + 1]
	mov dword ptr [rdx + 1347368], ecx
	mov dword ptr [rdx + 4*rax + 1347336], r13d
.L19ec7a:
	mov rdi, qword ptr [rbp - 120]
	mov esi, r13d
	mov edx, r14d
	call get_typed_pool_entry
	test rax, rax
	je .L19efed
	mov rcx, qword ptr [rbp - 120]
	mov r12, rax
	mov rax, qword ptr [rcx + 32]
	mov ebx, dword ptr [rax + 4*r13]
	cmp ebx, dword ptr [rbp + 8*r15 - 604]
	jne .L19efed
	mov rdi, r12
	lea rsi, [rbp - 224]
	lea rdx, [rbp - 160]
	call can_capture_entity
	test eax, eax
	je .L19efe9
	mov rax, qword ptr [rbp - 64]
	mov rdi, r12
	mov r14d, dword ptr [rax]
	shl r14, 6
	call get_entity_model_hash
	mov rdi, qword ptr [rbp - 104]
	mov ecx, dword ptr [r12 + 156]
	mov dl, byte ptr [r12 + 48]
	vxorps xmm0, xmm0, xmm0
	lea rsi, [rdi + r14 + 16]
	mov qword ptr [rsi - 16], rax
	mov dword ptr [rsi - 8], ebx
	mov dword ptr [rsi - 4], ecx
	lea rcx, [rdi + r14 + 28]
	lea rbx, [rdi + r14 + 40]
	mov rdi, r12
	vmovups ymmword ptr [rbx - 24], ymm0
	vmovups ymmword ptr [rbx - 12], ymm0
	mov word ptr [rbx + 20], r13w
	mov byte ptr [rbx + 22], dl
	mov qword ptr [rbp - 96], rcx
	mov byte ptr [rbx + 23], 0
	vzeroupper
	call get_entity_coords_3d
	cmp byte ptr [rbx + 22], 3
	mov rsi, qword ptr [rbp - 96]
	mov edx, 0
	lea rdi, [rbp - 224]
	cmovne rdx, rbx
	call read_entity_position_velocity
	test eax, eax
	je .L19efe9
	add r14, qword ptr [rbp - 104]
	cmp byte ptr [r14 + 62], 4
	jne .L19ed8e
	mov edi, NATIVE_GET_ENTITY_ROTATION
	lea rsi, [rbp - 224]
	push 2
	pop rdx
	lea rcx, [rbp - 320]
	call call_native_vector_result
	vxorps xmm0, xmm0, xmm0
	vblendps xmm3, xmm0, xmmword ptr [rbp - 320], 7
	jmp .L19edcd
.L19ed8e:
	mov rdi, r12
	add rdi, 64
	call get_entity_rotation_quaternion
	vmovaps xmm1, xmm0
	vmovaps xmmword ptr [rbp - 96], xmm0
	call dot_product_4d
	vucomiss xmm0, dword ptr [rip + int_2400c0]
	vmovaps xmm3, xmmword ptr [rbp - 96]
	jbe .L19efe9
	vmovss xmm1, dword ptr [rip + int_24092c]
	vucomiss xmm1, xmm0
	jbe .L19efe9
.L19edcd:
	xor eax, eax
.L19edcf:
	cmp rax, 4
	je .L19ee1c
	mov ecx, eax
	vmovaps xmmword ptr [rbp - 240], xmm3
	vmovss xmm2, dword ptr [rip + rewind_int_240750]
	and ecx, 3
	vmovss xmm0, dword ptr [rbp + 4*rcx - 240]
	vandps xmm1, xmm0, xmmword ptr [rbp - 176]
	vucomiss xmm2, xmm1
	jb .L19efe9
	vmulss xmm0, xmm0, dword ptr [rip + int_2408ec]
	vcvttss2si ecx, xmm0
	mov word ptr [r14 + 2*rax + 52], cx
	inc rax
	jmp .L19edcf
.L19ee1c:
	cmp byte ptr [r14 + 62], 2
	jne .L19ef26
	mov rdi, r12
	lea rsi, [rbp - 320]
	call copy_ped_task_list
	mov ecx, eax
	mov edx, eax
	mov dword ptr [rbp - 56], eax
	xor r13d, r13d
	sar ecx, 31
	andn eax, ecx, eax
	lea rcx, [rdx + rdx - 2]
	add eax, eax
	mov qword ptr [rbp - 136], rcx
	mov qword ptr [rbp - 152], rax
.L19ee5d:
	cmp qword ptr [rbp - 152], r13
	je .L19ef26
	mov rdi, qword ptr [rbp + 4*r13 - 320]
	mov rbx, qword ptr [rdi + 4488]
	add rdi, 4736
	call sanitize_float
	mov rdi, rbx
	vmovaps xmmword ptr [rbp - 96], xmm0
	call is_valid_pointer
	test eax, eax
	je .L19eea4
	add rbx, 20
	mov rdi, rbx
	call sanitize_float
	jmp .L19eea8
.L19eea4:
	vxorps xmm0, xmm0, xmm0
.L19eea8:
	vbroadcastss xmm1, dword ptr [rip + int_240984]
	vmovaps xmm3, xmmword ptr [rbp - 96]
	vmovss xmm2, dword ptr [rip + rewind_int_240750]
	vandps xmm1, xmm3, xmm1
	vucomiss xmm2, xmm1
	jb .L19ef26
	vbroadcastss xmm1, dword ptr [rip + int_240984]
	vmovss xmm2, dword ptr [rip + rewind_int_23ff54]
	vandps xmm1, xmm0, xmm1
	vucomiss xmm2, xmm1
	jbe .L19ef26
	mov rcx, qword ptr [rbp - 64]
	vmulss xmm1, xmm3, dword ptr [rip + int_2408ec]
	mov ecx, dword ptr [rcx]
	imul rcx, rcx, 60
	add rcx, qword ptr [rbp - 144]
	vcvttss2si eax, xmm1
	mov word ptr [r13 + rcx], ax
	vmovss dword ptr [rcx + 2*r13 - 40], xmm0
	cmp qword ptr [rbp - 136], r13
	jne .L19ef1d
	mov eax, dword ptr [rbp - 56]
	mov byte ptr [r14 + 63], al
.L19ef1d:
	add r13, 2
	jmp .L19ee5d
.L19ef26:
	xor r13d, r13d
.L19ef29:
	cmp byte ptr [r14 + 62], 2
	jne .L19efe3
	cmp r13d, 15
	ja .L19efe3
	mov rax, qword ptr [rbp - 64]
	cmp dword ptr [rax + 12], 32
	jae .L19efe3
	mov rdi, r12
	mov esi, r13d
	call get_vehicle_seat_occupant
	cmp eax, 131071
	je .L19efdb
	mov edi, eax
	call get_ped_by_pool_index
	test rax, rax
	je .L19efdb
	mov edi, GAME_E0DBCB0
	mov rbx, rax
	call read_game_global_pointer
	cmp rbx, rax
	je .L19efdb
	mov edi, GAME_E0ECE80
	mov rsi, rbx
	lea rdx, [rbp - 320]
	call get_pool_handle_of_pointer
	test eax, eax
	je .L19efdb
	mov rdi, rbx
	call is_ped_in_distant_fragment_state
	test eax, eax
	je .L19efdb
	mov rsi, qword ptr [rbp - 64]
	mov rdi, qword ptr [rbp - 128]
	mov eax, dword ptr [rsi + 12]
	lea ecx, [rax + 1]
	imul rax, rax, 12
	mov dword ptr [rsi + 12], ecx
	mov ecx, dword ptr [rbx + 156]
	mov edx, dword ptr [rbp - 320]
	mov sil, byte ptr [rsi]
	mov dword ptr [rdi + rax], ecx
	mov dword ptr [rdi + rax + 4], edx
	mov byte ptr [rdi + rax + 8], sil
	mov byte ptr [rdi + rax + 9], r13b
	and word ptr [rdi + rax + 10], 0
.L19efdb:
	inc r13d
	jmp .L19ef29
.L19efe3:
	mov rax, qword ptr [rbp - 64]
	inc dword ptr [rax]
.L19efe9:
	mov r14d, dword ptr [rbp - 44]
.L19efed:
	inc r15
.L19eff0:
	cmp r15, qword ptr [rbp - 72]
	jne .L19ec51
.L19effa:
	add rsp, 568
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size collect_entities_to_record, . - collect_entities_to_record
.endif

// Returns the 1-4 position of an entity in the recent vehicle list or 0.
.ifndef FROM_C_get_recent_vehicle_rank
	.section .text.get_recent_vehicle_rank,"ax",@progbits
	.globl get_recent_vehicle_rank
	.type get_recent_vehicle_rank,@function
get_recent_vehicle_rank:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 16
	xor ebx, ebx
	test rdi, rdi
	je .L19f064
	lea rsi, [rbp - 20]
	mov r14, rdi
	call is_live_vehicle_pointer
	test eax, eax
	je .L19f064
	mov rax, qword ptr [rip + rewind_vehicle_list]
	mov edx, dword ptr [r14 + 156]
	mov esi, dword ptr [rbp - 20]
	xor ebx, ebx
	xor ecx, ecx
.L19f043:
	cmp rcx, 4
	je .L19f064
	cmp dword ptr [rax + 8*rcx + 1347376], edx
	jne .L19f05b
	cmp dword ptr [rax + 8*rcx + 1347380], esi
	je .L19f060
.L19f05b:
	inc rcx
	jmp .L19f043
.L19f060:
	inc ecx
	mov ebx, ecx
.L19f064:
	mov eax, ebx
	add rsp, 16
	pop rbx
	pop r14
	pop rbp
	ret
	.size get_recent_vehicle_rank, . - get_recent_vehicle_rank
.endif

// Decides whether a ped or vehicle may be recorded for rewind.
.ifndef FROM_C_is_entity_recordable
	.section .text.is_entity_recordable,"ax",@progbits
	.globl is_entity_recordable
	.type is_entity_recordable,@function
is_entity_recordable:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov r15, rsi
	mov r14, rdi
	call get_entity_model_hash
	xor ebx, ebx
	test rax, rax
	je .L19f195
	cmp r14, qword ptr [r15]
	je .L19f195
	cmp r14, qword ptr [r15 + 16]
	je .L19f195
	mov rdi, qword ptr [r14 + 56]
	call is_valid_pointer
	test eax, eax
	je .L19f195
	cmp byte ptr [r14 + 48], 2
	jne .L19f103
	mov rdi, r14
	call get_recent_vehicle_rank
	mov rdi, r14
	test eax, eax
	je .L19f180
	call is_automobile_entity
	test eax, eax
	je .L19f195
	mov rdi, r14
	call can_vehicle_take_damage_state
	test eax, eax
	je .L19f195
	mov rdi, r14
	call get_carried_or_linked_ped
	xor ebx, ebx
	test rax, rax
	sete bl
	jmp .L19f195
.L19f103:
	mov rdi, r14
	call is_entity_type_state_three
	test eax, eax
	jne .L19f195
	mov rdi, r14
	call has_entity_component_bit
	test eax, eax
	jne .L19f195
	cmp byte ptr [r14 + 48], 3
	jne .L19f2a7
	mov rdi, r14
	mov rsi, r15
	call is_ped_recordable
	test eax, eax
	je .L19f195
	mov rdi, r14
	call is_human_ped
	test eax, eax
	je .L19f195
	mov rdi, r14
	xor esi, esi
	xor ebx, ebx
	call get_ped_protection_reason
	test eax, eax
	jne .L19f195
	mov rdi, r14
	call is_ped_in_distant_fragment_state
	test eax, eax
	jne .L19f195
	mov rdi, r14
	call can_control_entity
	test eax, eax
	je .L19f195
	mov edi, dword ptr [r14 + 156]
	call is_entity_still_tracked
	mov ebx, eax
	xor ebx, 1
	jmp .L19f195
.L19f180:
	call can_control_entity
	test eax, eax
	je .L19f195
	mov rdi, r14
	call is_entity_owned_by_online
	test eax, eax
	je .L19f1a6
.L19f195:
	mov eax, ebx
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L19f1a6:
	mov rdi, r14
	call is_automobile_entity
	test eax, eax
	je .L19f195
	mov rdi, r14
	call can_vehicle_take_damage_state
	test eax, eax
	je .L19f195
	mov rdi, r14
	call get_ped_exclusion_reason
	test eax, eax
	jne .L19f195
	mov rdi, r14
	call get_carried_or_linked_ped
	test rax, rax
	jne .L19f195
	xor r12d, r12d
.L19f1da:
	cmp r12d, 16
	je .L19f38f
	mov rdi, r14
	mov esi, r12d
	call get_vehicle_seat_occupant
	cmp eax, 131071
	je .L19f29f
	mov edi, eax
	call get_ped_by_pool_index
	mov rdi, rax
	mov rsi, r15
	mov r13, rax
	call is_ped_recordable
	test eax, eax
	jne .L19f29f
	mov edi, GAME_B4F6398
	call read_game_global_pointer
	xor ebx, ebx
	test r13, r13
	je .L19f195
	test rax, rax
	je .L19f195
	mov ecx, dword ptr [r13 + 156]
	and ecx, 131071
	cmp byte ptr [rax + rcx], 5
	jb .L19f195
	mov rdi, r13
	call is_entity_type_state_three
	test eax, eax
	jne .L19f195
	mov rdi, r13
	call has_entity_component_bit
	test eax, eax
	jne .L19f195
	mov rdi, r13
	call get_story_character_kind
	test eax, eax
	jne .L19f195
	mov rdi, r13
	call is_entity_in_attach_list
	test eax, eax
	jne .L19f195
	cmp r13, qword ptr [r15]
	je .L19f195
	cmp r13, qword ptr [r15 + 16]
	je .L19f195
.L19f29f:
	inc r12d
	jmp .L19f1da
.L19f2a7:
	and dword ptr [rbp - 44], 0
	mov rdi, r14
	call can_control_entity
	xor ebx, ebx
	test eax, eax
	je .L19f195
	mov rax, qword ptr [rip + rewind_history_data]
	test rax, rax
	je .L19f2f9
	mov ecx, dword ptr [r14 + 156]
	xor edx, edx
.L19f2d2:
	cmp rdx, 10240
	je .L19f2f9
	cmp qword ptr [rax + rdx + 1498344], 0
	je .L19f2f3
	cmp dword ptr [rax + rdx + 1498352], ecx
	je .L19f388
.L19f2f3:
	add rdx, 80
	jmp .L19f2d2
.L19f2f9:
	mov rdi, r14
	call is_entity_owned_by_online
	test eax, eax
	jne .L19f195
	mov rdi, r14
	call get_ped_movement_bits
	test al, al
	jne .L19f195
	mov edi, dword ptr [r14 + 156]
	mov eax, GAME_CODE_7DBE80
	call rax
	test rax, rax
	jne .L19f195
	lea r15, [rbp - 44]
	mov rdi, r14
	mov rsi, r15
	call get_ped_task_info_value
	or eax, dword ptr [r15]
	jne .L19f195
	mov rdi, r14
	call find_archetype_by_name
	test rax, rax
	jne .L19f195
	xor r15d, r15d
	call get_pool_used_size
	mov r12d, eax
.L19f364:
	cmp r12d, r15d
	je .L19f397
	mov edi, r15d
	call get_pool_object_slot
	test rax, rax
	je .L19f383
	mov rax, qword ptr [rax + 8]
	and rax, -16
	cmp r14, rax
	je .L19f39a
.L19f383:
	inc r15d
	jmp .L19f364
.L19f388:
	xor ebx, ebx
	jmp .L19f195
.L19f38f:
	push 1
	pop rbx
	jmp .L19f195
.L19f397:
	mov r15d, r12d
.L19f39a:
	xor ebx, ebx
	cmp r15d, r12d
	setae bl
	jmp .L19f195
	.size is_entity_recordable, . - is_entity_recordable
.endif

// Checks a ped is valid, not the player and not excluded.
.ifndef FROM_C_is_ped_recordable
	.section .text.is_ped_recordable,"ax",@progbits
	.globl is_ped_recordable
	.type is_ped_recordable,@function
is_ped_recordable:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	xor ebx, ebx
	test rdi, rdi
	je .L19f42e
	cmp byte ptr [rdi + 48], 3
	mov r14, rdi
	jne .L19f42e
	mov rdi, r14
	mov r15, rsi
	call get_entity_model_hash
	movabs rcx, -292211827658082467
	cmp rax, rcx
	je .L19f42e
	test rax, rax
	je .L19f42e
	movabs rcx, 7715711471892928598
	cmp rax, rcx
	je .L19f42e
	cmp r14, qword ptr [r15]
	je .L19f42e
	cmp r14, qword ptr [r15 + 16]
	je .L19f42e
	push 1
	pop rsi
	mov rdi, r14
	call is_entity_population_type
	test eax, eax
	je .L19f42e
	mov rdi, r14
	call has_entity_component_bit
	test eax, eax
	jne .L19f42e
	mov rdi, r14
	call get_story_character_kind
	test eax, eax
	jne .L19f42e
	mov rdi, r14
	call is_entity_in_attach_list
	mov ebx, eax
	xor ebx, 1
.L19f42e:
	mov eax, ebx
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size is_ped_recordable, . - is_ped_recordable
.endif

// Unsure: checks a flagged ped is far from the player or a native says it is busy.
.ifndef FROM_C_is_ped_in_distant_fragment_state
	.section .text.is_ped_in_distant_fragment_state,"ax",@progbits
	.globl is_ped_in_distant_fragment_state
	.type is_ped_in_distant_fragment_state,@function
is_ped_in_distant_fragment_state:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 56
	mov r14, rdi
	mov dword ptr [rbp - 28], 1
	call get_model_fragment_data
	test rax, rax
	je .L19f4cf
	mov edi, GAME_E0DBCB0
	call read_game_global_pointer
	push 1
	pop rbx
	test rax, rax
	je .L19f4d1
	lea r15, [rbp - 60]
	mov rdi, rax
	mov rsi, r15
	call get_entity_coords_3d
	lea rdx, [rbp - 72]
	mov rdi, r14
	mov rsi, r15
	call get_squared_distance_to_entity
	vmovss xmm1, dword ptr [rip + int_240784]
	vucomiss xmm1, xmm0
	jbe .L19f4d1
	lea rsi, [rbp - 48]
	lea rdx, [rbp - 28]
	mov rdi, r14
	call get_entity_handle_limited
	test eax, eax
	je .L19f4d1
	lea rsi, [rbp - 48]
	push 2
	pop rdx
	mov edi, NATIVE_IS_PED_SITTING_IN_ANY_VEHICLE
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	mov rbx, rax
	and ebx, 1
	jmp .L19f4d1
.L19f4cf:
	xor ebx, ebx
.L19f4d1:
	mov eax, ebx
	add rsp, 56
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size is_ped_in_distant_fragment_state, . - is_ped_in_distant_fragment_state
.endif

// Searches the 16 tracked slots for an entity id.
.ifndef FROM_C_is_entity_still_tracked
	.section .text.is_entity_still_tracked,"ax",@progbits
	.globl is_entity_still_tracked
	.type is_entity_still_tracked,@function
is_entity_still_tracked:
	mov rax, qword ptr [rip + rewind_tracking_block]
	test rax, rax
	lea rsi, [rax + 2002904]
	setne dl
	test edi, edi
	setne cl
	xor r8d, r8d
	and cl, dl
	lea rdx, [rax + 2004040]
.L19f503:
	cmp r8, 16
	setb r9b
	and r9b, cl
	cmp r9b, 1
	jne .L19f532
	cmp dword ptr [rax + 2440], 0
	mov r10, rdx
	cmove r10, rsi
	inc r8
	add rdx, 80
	add rsi, 40
	cmp dword ptr [r10], edi
	jne .L19f503
.L19f532:
	movzx eax, r9b
	ret
	.size is_entity_still_tracked, . - is_entity_still_tracked
.endif

// Checks an entity's handle still resolves and it may be captured.
.ifndef FROM_C_can_capture_entity
	.section .text.can_capture_entity,"ax",@progbits
	.globl can_capture_entity
	.type can_capture_entity,@function
can_capture_entity:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov r15, rsi
	mov r14, rdi
	call get_entity_handle_limited
	xor ebx, ebx
	test eax, eax
	je .L19f5a3
	mov rdi, r15
	call get_entity_from_handle
	cmp rax, r14
	jne .L19f5a3
	mov rdi, r15
	call is_held_entity
	test eax, eax
	jne .L19f577
	mov rdi, r15
	call is_in_spawned_list
	test eax, eax
	je .L19f58a
.L19f577:
	cmp byte ptr [r14 + 48], 2
	jne .L19f5a3
	mov rdi, r14
	call get_recent_vehicle_rank
	test eax, eax
	je .L19f5a3
.L19f58a:
	cmp byte ptr [r14 + 48], 3
	jne .L19f5a0
	mov rdi, r14
	call is_ped_in_distant_fragment_state
	mov ebx, eax
	xor ebx, 1
	jmp .L19f5a3
.L19f5a0:
	push 1
	pop rbx
.L19f5a3:
	mov eax, ebx
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.globl inside_19f5b0
inside_19f5b0:
	movabs rax, 627065228760
	xor ecx, ecx
	lock
	inc dword ptr [rax]
	mov rax, qword ptr [rip + rewind_effect_job_data]
	cmp dword ptr [rip + is_menu_shutting_down], 0
	jne .L19f5d5
	mov ecx, dword ptr [rip + aligned_allocation_offset]
.L19f5d5:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 520
	mov rbx, qword ptr [rax + 2949120]
	mov dword ptr [rbp - 52], ecx
	mov qword ptr [rbp - 48], rax
	mov r13, qword ptr [rbx + 24]
	mov r12, qword ptr [rbx + 249144]
	mov rdi, r13
	call is_valid_pointer
	test eax, eax
	je .L19f6da
	mov r14d, dword ptr [rbx + 20]
	movsx r15d, word ptr [GAME_EBA7DC2]
	movsx ebx, word ptr [GAME_EBA7DC8]
	test r14d, r14d
	jle .L19f6ea
	lea rsi, [rbp - 560]
	push 12
	pop rdx
	mov rdi, r13
	call copy_history_entry_list
	cmp eax, 1
	jle .L19f6ea
	mov ecx, eax
	mov eax, eax
	mov dword ptr [rbp - 64], 0
	mov qword ptr [rbp - 136], rax
	mov eax, 0
	test r15w, r15w
	jle .L19f699
	mov eax, 0
	cmp r14d, r15d
	jle .L19f699
	mov rax, qword ptr [rbp - 136]
	imul edi, r15d, 2080
	mov r15, rcx
	add rdi, r13
	lea rsi, [rbp + 8*rax - 560]
	push 36
	pop rdx
	call copy_history_entry_list
	mov rcx, r15
.L19f699:
	lea r15d, [rax + rcx]
	mov qword ptr [rbp - 128], rcx
	mov qword ptr [rbp - 152], rax
	test bx, bx
	jle .L19f725
	cmp r14d, ebx
	mov r14d, dword ptr [rbp - 52]
	jle .L19f729
	imul eax, ebx, 2080
	add r13, rax
	movsxd rax, r15d
	lea rsi, [rbp + 8*rax - 560]
	push 2
	pop rdx
	mov rdi, r13
	call copy_history_entry_list
	mov dword ptr [rbp - 64], eax
	jmp .L19f729
.L19f6da:
	movzx eax, word ptr [GAME_EBA7DC2]
	movzx eax, word ptr [GAME_EBA7DC8]
.L19f6ea:
	mov rbx, qword ptr [rbp - 48]
	and dword ptr [rbx + 2949160], 0
.L19f6f5:
	mov eax, dword ptr [rbp - 52]
.L19f6f8:
	test al, 7
	jne .L19f704
	mov rdi, rbx
	call release_effect_job_buffer
.L19f704:
	movabs rax, 627065228760
	lock
	dec dword ptr [rax]
	xor eax, eax
	add rsp, 520
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L19f725:
	mov r14d, dword ptr [rbp - 52]
.L19f729:
	mov eax, dword ptr [rbp - 64]
	mov rdi, r12
	add eax, r15d
	mov r15d, eax
	call is_valid_pointer
	test eax, eax
	je .L19f756
	movsxd rax, r15d
	lea rsi, [rbp + 8*rax - 560]
	push 1
	pop rdx
	mov rdi, r12
	call copy_history_entry_list
	jmp .L19f758
.L19f756:
	xor eax, eax
.L19f758:
	mov rbx, qword ptr [rbp - 48]
	cmp r14d, dword ptr [rbx + 2949136]
	jne .L19f781
	mov ecx, dword ptr [rbx + 2949140]
	cmp ecx, 56
	ja .L19f7a4
	cmp ecx, 56
	lea edx, [rcx + 1]
	sete cl
	mov dword ptr [rbx + 2949140], edx
	jmp .L19f791
.L19f781:
	mov dword ptr [rbx + 2949136], r14d
	and dword ptr [rbx + 2949140], 0
	xor ecx, ecx
.L19f791:
	mov esi, r14d
	and esi, 7
	cmp esi, 2
	setae dl
	xor cl, 1
	test dl, cl
	jne .L19f7c8
.L19f7a4:
	cmp dword ptr [rbx + 2949160], 0
	je .L19fa3c
	vmovss xmm1, dword ptr [rip + int_23fd10]
	mov dl, 1
	vxorps xmm0, xmm0, xmm0
	mov dword ptr [rbp - 76], 0
	jmp .L19f825
.L19f7c8:
	add esi, -2
	cmp dword ptr [rbx + 2949160], 0
	sete dl
	je .L19f7df
	vxorps xmm0, xmm0, xmm0
	je .L19f7e9
	jmp .L19f804
.L19f7df:
	vmovss xmm0, dword ptr [rip + int_23fd10]
	jne .L19f804
.L19f7e9:
	mov qword ptr [rbx + 2949160], 1
	mov ecx, dword ptr [rbx + 2949144]
	lea ecx, [rcx + rcx - 2]
	mov dword ptr [rbx + 2949152], ecx
.L19f804:
	test esi, esi
	je .L19f81c
	mov cl, 1
	vxorps xmm1, xmm1, xmm1
	mov r8b, 1
	mov dword ptr [rbx + 2949156], esi
	mov dword ptr [rbp - 76], ecx
	jmp .L19f82e
.L19f81c:
	vxorps xmm1, xmm1, xmm1
	mov cl, 1
	mov dword ptr [rbp - 76], ecx
.L19f825:
	mov esi, dword ptr [rbx + 2949156]
	xor r8d, r8d
.L19f82e:
	mov ecx, dword ptr [rbx + 2949148]
	sub ecx, dword ptr [rbx + 2949144]
	mov r12d, dword ptr [rbx + 2949152]
	mov edi, esi
	add eax, r15d
	xor r14d, r14d
	shl edi, 8
	mov dword ptr [rbp - 108], edi
	lea r9d, [r12 + 2*rcx - 2]
	cmp r9d, edi
	jl .L19f860
	mov r14d, dword ptr [rbx + 2949164]
.L19f860:
	mov ecx, eax
	vsubss xmm1, xmm1, xmm0
	xor r11d, r11d
	sar ecx, 31
	andn r10d, ecx, eax
.L19f871:
	cmp r11, r10
	je .L19f8c1
	mov rdi, qword ptr [rbp + 8*r11 - 560]
	test dl, dl
	je .L19f8b3
	xor eax, eax
.L19f884:
	cmp rax, 256
	je .L19f8bc
	lea rcx, [rax + 1]
	vcvtsi2ss xmm2, xmm15, ecx
	vmulss xmm2, xmm1, xmm2
	vmulss xmm2, xmm2, dword ptr [rip + int_2409c4]
	vaddss xmm2, xmm0, xmm2
	vmulss xmm2, xmm2, dword ptr [rdi + 4*rax]
	vmovss dword ptr [rdi + 4*rax], xmm2
	mov rax, rcx
	jmp .L19f884
.L19f8b3:
	mov ecx, 256
	xor eax, eax
	rep stosd dword ptr es:[rdi], eax
.L19f8bc:
	inc r11
	jmp .L19f871
.L19f8c1:
	shl esi, 9
	mov dword ptr [rbp - 84], r14d
	cmp r9d, esi
	setge al
	and r8b, al
	movzx eax, r8b
	mov dword ptr [rbp - 80], eax
	neg eax
	cmp r14d, eax
	jne .L19f909
.L19f8df:
	cmp byte ptr [rbp - 76], 0
	je .L19fa05
	mov ecx, dword ptr [rbp - 80]
	mov eax, dword ptr [rbp - 108]
	mov rbx, qword ptr [rbp - 48]
	test ecx, ecx
	cmove eax, ecx
	sub dword ptr [rbx + 2949152], eax
	mov dword ptr [rbx + 2949164], ecx
	jmp .L19f6f5
.L19f909:
	mov ecx, dword ptr [rbp - 84]
	mov eax, dword ptr [rbp - 80]
	xor r14d, r14d
	mov qword ptr [rbp - 144], r12
	vcvtsi2ss xmm0, xmm15, ecx
	sub eax, ecx
	mov rcx, qword ptr [rbp - 48]
	mov ebx, dword ptr [rcx + 2949156]
	vmovss dword ptr [rbp - 116], xmm0
	vcvtsi2ss xmm0, xmm15, eax
	vmovss dword ptr [rbp - 112], xmm0
.L19f937:
	cmp r14, 256
	je .L19f8df
	mov rcx, r14
	inc rcx
	mov qword ptr [rbp - 96], rcx
	js .L19f953
	vcvtsi2ss xmm0, xmm15, rcx
	jmp .L19f968
.L19f953:
	mov rax, rcx
	and ecx, 1
	shr rax
	or rcx, rax
	vcvtsi2ss xmm0, xmm15, rcx
	vaddss xmm0, xmm0, xmm0
.L19f968:
	vmulss xmm0, xmm0, dword ptr [rbp - 112]
	mov eax, ebx
	xor r15d, r15d
	imul eax, r14d
	vmulss xmm0, xmm0, dword ptr [rip + int_2409c4]
	sub r12d, eax
	lea r13d, [r12 - 2]
	vaddss xmm0, xmm0, dword ptr [rbp - 116]
	vdivss xmm0, xmm0, dword ptr [rip + int_23ff0c]
	vmovss dword ptr [rbp - 64], xmm0
.L19f998:
	cmp r15, 2
	je .L19f9f5
	mov rdi, qword ptr [rbp - 48]
	mov esi, r12d
	mov edx, r15d
	call read_half_speed_sample
	vmovaps xmm1, xmm0
	cmp ebx, 3
	jl .L19f9d7
	mov rdi, qword ptr [rbp - 48]
	mov esi, r13d
	mov edx, r15d
	vmovss dword ptr [rbp - 104], xmm1
	call read_half_speed_sample
	vaddss xmm0, xmm0, dword ptr [rbp - 104]
	vmulss xmm1, xmm0, dword ptr [rip + int_240138]
.L19f9d7:
	mov rax, qword ptr [rbp + 8*r15 - 560]
	vmovss xmm0, dword ptr [rbp - 64]
	inc r15
	vfmadd213ss xmm1, xmm0, dword ptr [rax + 4*r14]
	vmovss dword ptr [rax + 4*r14], xmm1
	jmp .L19f998
.L19f9f5:
	mov r14, qword ptr [rbp - 96]
	mov r12, qword ptr [rbp - 144]
	jmp .L19f937
.L19fa05:
	mov rbx, qword ptr [rbp - 48]
	sar r12d
	lea eax, [r12 + 1]
	mov esi, eax
	sub esi, dword ptr [rbx + 2949144]
	add esi, dword ptr [rbx + 2949148]
	mov dword ptr [rbx + 2949148], esi
	mov dword ptr [rbx + 2949144], eax
	and dword ptr [rbx + 2949160], 0
	cmp dword ptr [rbp - 84], 0
	je .L19fc0c
.L19fa3c:
	mov eax, dword ptr [GAME_AEE9814]
	cmp eax, 3
	je .L19fa5e
	mov rdx, qword ptr [rbp - 128]
	cmp eax, 4
	je .L19fa5a
	cmp eax, 10
	jne .L19fa67
	push 12
	jmp .L19fa69
.L19fa5a:
	push 8
	jmp .L19fa69
.L19fa5e:
	push 6
	pop rax
	mov rdx, qword ptr [rbp - 128]
	jmp .L19fa6a
.L19fa67:
	push 2
.L19fa69:
	pop rax
.L19fa6a:
	vmovss xmm2, dword ptr [rip + rewind_int_2401b4]
	vbroadcastss xmm3, dword ptr [rip + rewind_int_2401b4]
	cmp eax, edx
	mov rsi, qword ptr [rbp - 560]
	mov rcx, qword ptr [rbp - 552]
	mov r13, qword ptr [rbp - 528]
	cmovb edx, eax
	mov eax, dword ptr [rbx + 2949144]
	xor r12d, r12d
	mov r14, rdx
	mov qword ptr [rbp - 104], rsi
	mov qword ptr [rbp - 96], rcx
	mov qword ptr [rbp - 64], rax
.L19faad:
	cmp r12, 256
	je .L19fbc4
	mov rax, qword ptr [rbp - 104]
	vmovss xmm0, dword ptr [rax + 4*r12]
	mov rax, qword ptr [rbp - 96]
	vmovss dword ptr [rbp - 72], xmm0
	vmovss xmm0, dword ptr [rax + 4*r12]
	vmovss dword ptr [rbp - 68], xmm0
	push 2
	pop rax
	mov rsi, qword ptr [rbp - 64]
.L19fadf:
	cmp rdx, rax
	je .L19fb2b
	cmp eax, 5
	je .L19fb26
	cmp eax, 4
	jne .L19fb06
	vmovsd xmm0, qword ptr [rbp - 72]
	vbroadcastss xmm1, dword ptr [r13 + 4*r12]
	vfmadd213ps xmm1, xmm3, xmm0
	vmovlps qword ptr [rbp - 72], xmm1
	jmp .L19fb26
.L19fb06:
	mov rcx, qword ptr [rbp + 8*rax - 560]
	vmovss xmm0, dword ptr [rcx + 4*r12]
	mov ecx, eax
	and ecx, 1
	vfmadd213ss xmm0, xmm2, dword ptr [rbp + 4*rcx - 72]
	vmovss dword ptr [rbp + 4*rcx - 72], xmm0
.L19fb26:
	inc rax
	jmp .L19fadf
.L19fb2b:
	vmovss xmm0, dword ptr [rbp - 72]
	vmovss xmm4, dword ptr [rbp - 68]
	cmp dword ptr [rbp - 152], 1
	jle .L19fb79
	mov rcx, qword ptr [rbp - 136]
	mov rax, qword ptr [rbp + 8*rcx - 560]
	mov rcx, qword ptr [rbp + 8*rcx - 552]
	vmulss xmm1, xmm2, dword ptr [rax + 4*r12]
	vmovss xmm2, dword ptr [rip + rewind_int_23fcf4]
	vmulss xmm2, xmm2, dword ptr [rcx + 4*r12]
	vaddss xmm3, xmm1, xmm2
	vsubss xmm1, xmm1, xmm2
	vaddss xmm0, xmm0, xmm3
	vaddss xmm4, xmm4, xmm1
.L19fb79:
	lea eax, [rsi + r12]
	xor edx, edx
	mov ecx, 737280
	vmovss dword ptr [rbp - 48], xmm4
	div ecx
	mov r15d, edx
	call convert_float_to_pcm16
	vmovss xmm0, dword ptr [rbp - 48]
	mov word ptr [rbx + 4*r15], ax
	call convert_float_to_pcm16
	vmovss xmm2, dword ptr [rip + rewind_int_2401b4]
	vbroadcastss xmm3, dword ptr [rip + rewind_int_2401b4]
	mov word ptr [rbx + 4*r15 + 2], ax
	inc r12
	mov rdx, r14
	jmp .L19faad
.L19fbc4:
	mov rsi, qword ptr [rbp - 64]
	mov eax, 256
	mov edx, 737280
	lea ecx, [rsi + rax]
	mov dword ptr [rbx + 2949144], ecx
	add eax, dword ptr [rbx + 2949148]
	cmp eax, edx
	cmovae eax, edx
	mov dword ptr [rbx + 2949148], eax
	mov eax, dword ptr [rbp - 52]
	cmp ecx, 1474559
	jbe .L19f6f8
	add esi, 4294230272
	mov dword ptr [rbx + 2949144], esi
	jmp .L19f6f8
.L19fc0c:
	mov edi, 256
	mov r9d, 737280
	cmp esi, edi
	cmovae esi, edi
	xor r8d, r8d
.L19fc1f:
	mov ecx, r12d
	xor edx, edx
	mov rax, rcx
	div r9
	cmp r8d, esi
	je .L19fa3c
	imul rax, rax, 2949120
	lea rcx, [rbx + 4*rcx]
	xor r10d, r10d
	sub rcx, rax
.L19fc44:
	cmp r10, 2
	je .L19fc60
	movsx eax, word ptr [rcx + 2*r10]
	imul eax, r8d
	cdq
	idiv edi
	mov word ptr [rcx + 2*r10], ax
	inc r10
	jmp .L19fc44
.L19fc60:
	inc r8d
	dec r12d
	jmp .L19fc1f
	.globl inside_19fc68
inside_19fc68:
	xor eax, eax
	ret
	.size can_capture_entity, . - can_capture_entity
.endif

// Copies valid pointers from a fixed table into a caller's list.
.ifndef FROM_C_copy_history_entry_list
	.section .text.copy_history_entry_list,"ax",@progbits
	.globl copy_history_entry_list
	.type copy_history_entry_list,@function
copy_history_entry_list:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	movsxd r13, dword ptr [rdi + 2000]
	mov ebx, edx
	mov r15, rdi
	xor r14d, r14d
	mov qword ptr [rbp - 48], rsi
.L19fc8c:
	cmp r14, r13
	setge al
	cmp r13d, ebx
	jg .L19fcc8
	test al, al
	jne .L19fcc8
	xor r12d, r12d
	cmp word ptr [r15 + 2*r14 + 1576], -1
	je .L19fcd1
	mov rdi, qword ptr [r15 + 8*r14 + 1648]
	mov rax, qword ptr [rbp - 48]
	mov qword ptr [rax + 8*r14], rdi
	call is_valid_pointer
	inc r14
	test eax, eax
	jne .L19fc8c
	jmp .L19fcd1
.L19fcc8:
	xor r12d, r12d
	test al, al
	cmovne r12d, r13d
.L19fcd1:
	mov eax, r12d
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size copy_history_entry_list, . - copy_history_entry_list
.endif

// Reads a stereo audio sample at half speed, averaging between frames.
.ifndef FROM_C_read_half_speed_sample
	.section .text.read_half_speed_sample,"ax",@progbits
	.globl read_half_speed_sample
	.type read_half_speed_sample,@function
read_half_speed_sample:
	mov ecx, esi
	mov r8d, edx
	mov r9d, 737280
	sar ecx
	mov r10d, r8d
	mov eax, ecx
	cdq
	idiv r9d
	movsxd rax, edx
	lea rax, [rdi + 4*rax]
	movsx r8d, word ptr [rax + 2*r10]
	test sil, 1
	jne .L19fd11
	vcvtsi2ss xmm0, xmm15, r8d
	ret
.L19fd11:
	inc ecx
	mov eax, ecx
	cdq
	idiv r9d
	movsxd rax, edx
	lea rax, [rdi + 4*rax]
	movsx eax, word ptr [rax + 2*r10]
	add eax, r8d
	vcvtsi2ss xmm0, xmm15, eax
	vmulss xmm0, xmm0, dword ptr [rip + int_240138]
	ret
	.size read_half_speed_sample, . - read_half_speed_sample
.endif

// Unsure: records newly set ids among 512 slots and clears newer ones while rewinding.
.ifndef FROM_C_track_sound_slots_for_rewind
	.section .text.track_sound_slots_for_rewind,"ax",@progbits
	.globl track_sound_slots_for_rewind
	.type track_sound_slots_for_rewind,@function
track_sound_slots_for_rewind:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov r13, qword ptr [rip + rewind_history_data]
	mov r14, rdi
	mov edi, GAME_EB7DFA0
	mov ebx, esi
	call read_pointer_safely
	mov edi, GAME_EB7DFB8
	mov r15, rax
	call read_pointer_safely
	mov r12, rax
	test r15, r15
	setne al
	test r12, r12
	setne cl
	and cl, al
	cmp cl, 1
	jne .L1a072e
	mov rsi, r14
	xor r14d, r14d
	mov edi, 774
	push 1
	pop r8
	mov qword ptr [rbp - 48], rsi
.L1a066a:
	cmp r14, 512
	je .L1a072e
	bextr eax, r14d, edi
	shlx rdx, r8, r14
	and rdx, qword ptr [r15 + 8*rax + 1088]
	mov rcx, qword ptr [r15 + 8*rax + 1152]
	andn rax, rcx, rdx
	je .L1a071f
	movzx eax, word ptr [r15 + 2*r14]
	movzx ecx, word ptr [r13 + 2*r14 + 2039096]
	test ebx, ebx
	je .L1a0709
	cmp cx, ax
	jne .L1a071f
	cmp qword ptr [r13 + 8*r14 + 2040120], rsi
	jbe .L1a071f
	test byte ptr [r12 + 957], 16
	jne .L1a071f
	and word ptr [r13 + 2*r14 + 2039096], 0
	mov edi, GAME_EAB6F10
	mov eax, GAME_CODE_401050
	call rax
	mov rdi, r12
	mov eax, GAME_CODE_2764130
	call rax
	mov edi, GAME_EAB6F10
	mov eax, GAME_CODE_401000
	call rax
	push 1
	pop r8
	mov rsi, qword ptr [rbp - 48]
	inc dword ptr [rip + rewind_int_2f5dc4]
	mov edi, 774
	jmp .L1a071f
.L1a0709:
	cmp cx, ax
	je .L1a071f
	mov word ptr [r13 + 2*r14 + 2039096], ax
	mov qword ptr [r13 + 8*r14 + 2040120], rsi
.L1a071f:
	inc r14
	add r12, 4256
	jmp .L1a066a
.L1a072e:
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size track_sound_slots_for_rewind, . - track_sound_slots_for_rewind
.endif

// Unsure: walks a game list of up to 8192 items to record or undo changes since a time.
.ifndef FROM_C_record_or_replay_world_objects
	.section .text.record_or_replay_world_objects,"ax",@progbits
	.globl record_or_replay_world_objects
	.type record_or_replay_world_objects,@function
record_or_replay_world_objects:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 120
	mov r15, qword ptr [rip + rewind_history_data]
	mov qword ptr [rbp - 136], rdi
	mov edi, GAME_E945BE8
	mov r12d, esi
	call read_pointer_safely
	mov dword ptr [rbp - 48], r12d
	test rax, rax
	je .L1a07b0
	add rax, 392
	mov rdi, rax
	call read_pointer_safely
	test rax, rax
	je .L1a07b0
	mov rdi, rax
	mov rbx, rax
	add rdi, 72
	call read_pointer_safely
	mov qword ptr [rbp - 112], rax
	test rax, rax
	je .L1a07c4
	mov eax, dword ptr [rbx + 68]
	mov ecx, 8192
	cmp eax, ecx
	cmovb ecx, eax
	mov qword ptr [rbp - 88], rcx
	jmp .L1a07cc
.L1a07b0:
	mov qword ptr [rbp - 88], 0
	mov qword ptr [rbp - 112], 0
	xor eax, eax
	jmp .L1a07cf
.L1a07c4:
	mov qword ptr [rbp - 88], 0
.L1a07cc:
	mov eax, dword ptr [rbx + 24]
.L1a07cf:
	mov ecx, dword ptr [r15 + 2044224]
	mov dword ptr [rbp - 64], eax
	lea r14, [r15 + 1508584]
	test ecx, ecx
	cmove ecx, eax
	lea rax, [r15 + 1498356]
	xor r12d, r12d
	mov dword ptr [rbp - 116], ecx
	mov qword ptr [rbp - 160], rax
.L1a07f9:
	cmp r12, qword ptr [rbp - 88]
	je .L1a0b57
	mov rax, qword ptr [rbp - 112]
	lea rdi, [rax + 8*r12]
	vzeroupper
	call read_pointer_safely
	test rax, rax
	je .L1a0b42
	mov r13, rax
	mov eax, dword ptr [rax + 1284]
	sub eax, dword ptr [rbp - 116]
	add eax, 500
	js .L1a0b42
	test byte ptr [r13 + 1304], 1
	jne .L1a0b42
	mov rdi, r13
	add rdi, 256
	call read_pointer_safely
	test rax, rax
	je .L1a0b42
	test byte ptr [rax + 425], 16
	je .L1a0b42
	test byte ptr [rax + 332], 1
	je .L1a0b42
	add rax, 72
	mov rdi, rax
	call read_pointer_safely
	test rax, rax
	je .L1a0b42
	cmp byte ptr [rax + 48], 4
	jne .L1a0b42
	test byte ptr [rax + 253], 64
	mov qword ptr [rbp - 80], rax
	jne .L1a08a3
	xor eax, eax
	jmp .L1a08b0
.L1a08a3:
	mov edi, dword ptr [rax + 156]
	mov eax, GAME_CODE_572590
	call rax
.L1a08b0:
	mov rdi, rax
	mov rbx, rax
	call is_valid_pointer
	mov rsi, qword ptr [rbp - 80]
	test eax, eax
	je .L1a0b42
	mov eax, dword ptr [rbx + 620]
	mov dword ptr [rbp - 44], eax
	test eax, eax
	je .L1a0b42
	mov edi, GAME_EB99520
	lea rdx, [rbp - 120]
	call get_pool_handle_of_pointer
	mov rdi, qword ptr [rbp - 80]
	test eax, eax
	je .L1a0b42
	mov eax, dword ptr [r13 + 1284]
	mov esi, dword ptr [rbp - 120]
	lea rdx, [rbp - 144]
	mov dword ptr [rbp - 72], eax
	mov dword ptr [rbp - 60], esi
	call find_or_evict_record_entry
	mov qword ptr [rbp - 104], rax
	mov qword ptr [rbp - 128], r15
	mov rbx, r15
	xor r15d, r15d
	xor eax, eax
.L1a091e:
	test rax, rax
	jne .L1a095f
	cmp qword ptr [rbp - 104], 0
	jne .L1a095f
	cmp r15, 32
	jae .L1a095f
	cmp dword ptr [rbx + 16], 0
	je .L1a0951
	mov esi, dword ptr [rbx + 8]
	mov edx, dword ptr [rbx + 12]
	mov edi, dword ptr [rbp - 44]
	call matches_handle_generation
	test eax, eax
	mov eax, 0
	cmovne rax, rbx
	jmp .L1a0953
.L1a0951:
	xor eax, eax
.L1a0953:
	inc r15
	add rbx, 10872
	jmp .L1a091e
.L1a095f:
	mov rdx, qword ptr [rbp - 104]
	mov rbx, qword ptr [rbp - 160]
	mov rcx, rax
	mov qword ptr [rbp - 96], rcx
	or rdx, rcx
	setne byte ptr [rbp - 56]
	xor edi, edi
	xor r15d, r15d
.L1a097d:
	cmp r15, 127
	seta al
	or al, byte ptr [rbp - 56]
	jne .L1a09b0
	test edi, edi
	jne .L1a09b0
	cmp qword ptr [rbx - 12], 0
	je .L1a09a5
	mov esi, dword ptr [rbx - 4]
	mov edx, dword ptr [rbx]
	mov edi, dword ptr [rbp - 44]
	call matches_handle_generation
	mov edi, eax
	jmp .L1a09a7
.L1a09a5:
	xor edi, edi
.L1a09a7:
	inc r15
	add rbx, 80
	jmp .L1a097d
.L1a09b0:
	mov eax, dword ptr [rbp - 64]
	sub eax, dword ptr [rbp - 72]
	mov rcx, qword ptr [rbp - 136]
	mov esi, 0
	mov edx, 32768
	imul rax, rax, 1000
	sub rcx, rax
	mov eax, dword ptr [rbp - 44]
	cmovae rsi, rcx
	mov ecx, eax
	and eax, 131071
	and ecx, 4063232
	test edi, edi
	cmovne eax, edx
	cmp byte ptr [rbp - 56], 0
	cmovne eax, edx
	cmp ecx, 524288
	cmovne eax, edx
	cmp eax, 32767
	ja .L1a0ab1
	mov r15, qword ptr [rbp - 128]
	mov eax, eax
	movzx edx, word ptr [r15 + 2*rax + 1574120]
	test rdx, rdx
	je .L1a0ab5
	dec edx
	shl rdx, 6
	mov rax, qword ptr [r14 + rdx]
	test rax, rax
	je .L1a0ab5
	add rdx, r14
	mov qword ptr [rbp - 72], rdi
	mov qword ptr [rbp - 56], rsi
	mov esi, dword ptr [rax + 156]
	mov edi, dword ptr [rbp - 44]
	mov qword ptr [rbp - 152], rdx
	mov edx, dword ptr [rdx + 12]
	call matches_handle_generation
	test eax, eax
	je .L1a0b4a
	cmp dword ptr [rbp - 48], 0
	mov rbx, qword ptr [rbp - 56]
	mov rdi, qword ptr [rbp - 152]
	movabs rsi, 9223372036854775807
	cmove rsi, rbx
	push 1
	pop rdx
	mov rcx, qword ptr [rbp - 136]
	call get_entity_history_record
	mov rdi, qword ptr [rbp - 72]
	mov rsi, rbx
	test rax, rax
	je .L1a0ab5
	mov rdi, qword ptr [rbp - 80]
	mov esi, dword ptr [rbp - 60]
	lea rdx, [rbp - 144]
	call find_or_evict_record_entry
	mov rsi, qword ptr [rbp - 56]
	push 1
	pop rax
	mov edi, eax
	jmp .L1a0ab5
.L1a0ab1:
	mov r15, qword ptr [rbp - 128]
.L1a0ab5:
	cmp qword ptr [rbp - 96], 0
	setne al
	test edi, edi
	setne cl
	cmp qword ptr [rbp - 104], 0
	jne .L1a0b42
	or al, cl
	je .L1a0b42
	cmp dword ptr [rbp - 48], 0
	je .L1a0aee
.L1a0ad3:
	or byte ptr [r13 + 1304], 1
	mov dword ptr [GAME_E945DB0], 1
	inc dword ptr [rip + rewind_int_2f5dc8]
	jmp .L1a0b42
.L1a0aee:
	cmp qword ptr [rbp - 96], 0
	je .L1a0b0e
	mov rax, qword ptr [rbp - 96]
	mov eax, dword ptr [rax + 48]
	test eax, eax
	je .L1a0b0e
	mov ecx, dword ptr [r13 + 1284]
	sub ecx, eax
	cmp ecx, 99
	jle .L1a0ad3
.L1a0b0e:
	mov rdx, qword ptr [rbp - 80]
	mov rax, qword ptr [rbp - 144]
	vxorps xmm0, xmm0, xmm0
	mov ecx, dword ptr [rdx + 156]
	mov qword ptr [rax], rdx
	mov edx, dword ptr [rbp - 60]
	mov dword ptr [rax + 8], ecx
	mov dword ptr [rax + 12], edx
	and qword ptr [rax + 16], 0
	mov qword ptr [rax + 24], rsi
	vmovups ymmword ptr [rax + 32], ymm0
	vmovups ymmword ptr [rax + 48], ymm0
.L1a0b42:
	inc r12
	jmp .L1a07f9
.L1a0b4a:
	mov rsi, qword ptr [rbp - 56]
	mov rdi, qword ptr [rbp - 72]
	jmp .L1a0ab5
.L1a0b57:
	cmp dword ptr [rbp - 48], 0
	mov eax, dword ptr [rbp - 64]
	mov dword ptr [r15 + 2044228], eax
	je .L1a0b6e
	mov eax, dword ptr [r15 + 2044224]
.L1a0b6e:
	mov dword ptr [r15 + 2044224], eax
	add rsp, 120
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
	.size record_or_replay_world_objects, . - record_or_replay_world_objects
.endif

// Records each tracked vehicle's damage and restores it during rewind.
.ifndef FROM_C_update_vehicle_damage_rewind
	.section .text.update_vehicle_damage_rewind,"ax",@progbits
	.globl update_vehicle_damage_rewind
	.type update_vehicle_damage_rewind,@function
update_vehicle_damage_rewind:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 408
	mov r12, qword ptr [rip + rewind_history_data]
	mov dword ptr [rbp - 188], edx
	mov ebx, esi
	mov qword ptr [rbp - 248], rdi
	call get_time_microseconds
	mov qword ptr [rbp - 352], rax
	mov dword ptr [rbp - 44], ebx
	test ebx, ebx
	je .L1a0bd2
	cmp dword ptr [r12 + 2044232], 3
	setne bl
	jmp .L1a0bd4
.L1a0bd2:
	xor ebx, ebx
.L1a0bd4:
	xor r15d, r15d
	cmp dword ptr [GAME_DB474E0], 0
	mov r14, qword ptr [rip + rewind_history_data]
	mov qword ptr [rbp - 232], r12
	je .L1a0bfb
	mov edi, GAME_DB474E8
	call read_pointer_safely
	jmp .L1a0bfd
.L1a0bfb:
	xor eax, eax
.L1a0bfd:
	and dword ptr [r14 + 1456320], 0
	lea r12, [r14 + 1456328]
	xor r13d, r13d
.L1a0c0f:
	test rax, rax
	je .L1a0c6e
	cmp r13d, 127
	ja .L1a0c6e
	cmp r15d, 63
	ja .L1a0c6e
	test byte ptr [rax + 236], 16
	jne .L1a0c61
	lea edx, [r15 + 1]
	mov ecx, r15d
	mov dword ptr [r14 + 1456320], edx
	shl rcx, 4
	mov r15d, edx
	movzx edi, word ptr [rax + 200]
	mov esi, dword ptr [rax + 192]
	mov dword ptr [r12 + rcx], esi
	mov word ptr [r12 + rcx + 4], di
	and word ptr [r12 + rcx + 6], 0
	mov qword ptr [r12 + rcx + 8], rax
.L1a0c61:
	mov rdi, rax
	inc r13d
	call read_pointer_safely
	jmp .L1a0c0f
.L1a0c6e:
	cmp dword ptr [rbp - 44], 0
	je .L1a2740
	push 1
	pop rdi
	mov r14, qword ptr [rbp - 232]
.L1a0c82:
	call swap_vehicle_damage_handler
.L1a0c87:
	mov eax, dword ptr [r14 + 1456324]
	inc eax
	and eax, 31
	mov dword ptr [r14 + 1456324], eax
	test bl, bl
	mov ebx, dword ptr [rbp - 44]
	je .L1a0cb9
	push 42
	pop rax
.L1a0ca4:
	cmp rax, 347946
	je .L1a0cb9
	mov byte ptr [r14 + rax], 1
	add rax, 10872
	jmp .L1a0ca4
.L1a0cb9:
	lea rax, [r14 + 216]
	lea rcx, [r14 + 64]
	xor r13d, r13d
	mov qword ptr [rbp - 200], rax
	lea rax, [r14 + 1124]
	mov qword ptr [rbp - 256], rcx
.L1a0cdc:
	cmp r13, 32
	je .L1a272e
	imul r12, r13, 10872
	mov qword ptr [rbp - 264], rax
	add r12, r14
	test ebx, ebx
	jne .L1a0d1f
	cmp byte ptr [r12 + 29], 0
	jne .L1a0d1f
	cmp byte ptr [r12 + 39], 0
	jne .L1a0d1f
	cmp byte ptr [r12 + 46], 0
	jne .L1a0d1f
	cmp dword ptr [r12 + 56], 0
	je .L1a0f77
.L1a0d1f:
	mov rdi, r12
	call resolve_recorded_vehicle
	mov r15, rax
.L1a0d2a:
	mov al, byte ptr [r12 + 44]
	mov qword ptr [rbp - 88], r12
	mov qword ptr [rbp - 56], r15
	mov qword ptr [rbp - 360], r13
	cmp al, 1
	adc al, -1
	mov byte ptr [r12 + 44], al
	test r15, r15
	je .L1a0d85
	test ebx, ebx
	je .L1a0dbf
	movzx esi, byte ptr [r12 + 45]
	mov rdi, r15
	call stamp_vehicle_damage_time
	mov al, byte ptr [r12 + 45]
	cmp al, 1
	adc al, -1
	mov byte ptr [r12 + 45], al
	mov eax, dword ptr [r14 + 1456324]
	cmp r13, rax
	jne .L1a0de3
	mov rdi, r12
	mov rsi, r15
	call retry_vehicle_damage_restore
	jmp .L1a0de3
.L1a0d85:
	cmp byte ptr [r12 + 29], 0
	lea r13, [r12 + 29]
	jne .L1a0d9e
	cmp byte ptr [r12 + 39], 0
	je .L1a1110
.L1a0d9e:
	xor eax, eax
	mov byte ptr [r12 + 39], al
	mov byte ptr [r12 + 29], al
	and dword ptr [r12 + 16], 0
	mov edi, dword ptr [r12 + 8]
	call restore_world_record_states
	jmp .L1a1110
.L1a0dbf:
	cmp byte ptr [r12 + 29], 0
	je .L1a0de3
	movzx esi, byte ptr [r12 + 45]
	mov rdi, r15
	call stamp_vehicle_damage_time
	mov al, byte ptr [r12 + 45]
	cmp al, 1
	adc al, -1
	mov byte ptr [r12 + 45], al
.L1a0de3:
	cmp byte ptr [r12 + 29], 0
	je .L1a10b9
	call get_time_microseconds
	sub rax, qword ptr [rbp - 352]
	cmp rax, 899
	ja .L1a10b9
	mov rcx, qword ptr [rip + rewind_history_data]
	mov eax, dword ptr [rcx + 2044228]
	mov dword ptr [r12 + 48], eax
	cmp byte ptr [r12 + 31], 0
	je .L1a0e36
	mov al, byte ptr [r12 + 30]
	test al, al
	je .L1a0e36
	dec al
	mov byte ptr [r12 + 30], al
	jmp .L1a10b6
.L1a0e36:
	cmp dword ptr [rbp - 188], 0
	mov qword ptr [rbp - 96], rcx
	je .L1a0e62
	cmp byte ptr [r12 + 41], 0
	je .L1a0e62
	mov rsi, qword ptr [rbp - 248]
	mov rdi, r12
	call has_recent_history_entry
	test eax, eax
	jne .L1a10b6
.L1a0e62:
	mov bl, byte ptr [r12 + 32]
	mov eax, ebx
	sub al, 1
	mov byte ptr [r12 + 32], al
	jae .L1a0e82
	mov rdi, r15
	call can_vehicle_take_damage_state
	test eax, eax
	je .L1a0f6c
.L1a0e82:
	mov rdi, r15
	call can_vehicle_take_damage_state
	test eax, eax
	je .L1a10b6
	mov rdi, r15
	lea rsi, [rbp - 176]
	call get_entity_script_handle
	mov rax, qword ptr [rbp - 168]
	or rax, qword ptr [rbp - 176]
	je .L1a10a0
	test byte ptr [r12 + 1560], 1
	jne .L1a10a0
	mov rcx, qword ptr [rbp - 96]
	lea rax, [r12 + 216]
	mov rdi, r15
	mov rsi, r12
	mov qword ptr [rbp - 344], rax
	lea r14, [rcx + 1457352]
	mov rdx, r14
	call capture_vehicle_damage_state
	mov rdi, r15
	mov rsi, r14
	mov qword ptr [rbp - 80], r14
	call capture_vehicle_deformation
	cmp dword ptr [r12 + 56], 0
	je .L1a1048
.L1a0f07:
	test bl, bl
	je .L1a1091
	mov al, byte ptr [r12 + 31]
	mov ebx, dword ptr [rbp - 44]
	test al, al
	je .L1a1009
	mov rcx, qword ptr [rbp - 96]
	xor edx, edx
	mov ecx, dword ptr [rcx + 1458696]
	and ecx, 3
.L1a0f2e:
	cmp rdx, 200
	je .L1a0f7f
	cmp rdx, 7
	ja .L1a0f4e
	mov rsi, qword ptr [rbp - 80]
	cmp dword ptr [rsi + 4*rdx + 800], 0
	push 1
	pop rsi
	jne .L1a0f65
.L1a0f4e:
	mov rsi, qword ptr [rbp - 80]
	vmovss xmm0, dword ptr [rsi + 4*rdx]
	xor esi, esi
	vucomiss xmm0, dword ptr [rip + int_2403c8]
	seta sil
.L1a0f65:
	or ecx, esi
	inc rdx
	jmp .L1a0f2e
.L1a0f6c:
	inc dword ptr [rip + rewind_int_2f5f84]
	jmp .L1a10a0
.L1a0f77:
	xor r15d, r15d
	jmp .L1a0d2a
.L1a0f7f:
	test ecx, ecx
	jne .L1a0f94
	mov rdi, r15
	call has_deformation_data
	test eax, eax
	je .L1a0fa1
	mov al, byte ptr [r12 + 31]
.L1a0f94:
	dec al
	mov byte ptr [r12 + 31], al
	jne .L1a10b9
.L1a0fa1:
	mov rdi, r15
	push 22
	pop rsi
	call get_entity_extension
	mov edi, dword ptr [r12 + 8]
	mov r14, rax
	call restore_world_record_states
	mov rdi, r14
	mov byte ptr [r12 + 31], 0
	call is_valid_pointer
	test eax, eax
	je .L1a1003
	vmovss xmm0, dword ptr [r12 + 52]
	vsubss xmm1, xmm0, dword ptr [r14 + 164]
	vucomiss xmm1, dword ptr [rip + int_240858]
	jbe .L1a1003
	vmovd ecx, xmm0
	mov edi, NATIVE_SET_VEHICLE_DIRT_LEVEL
	lea rsi, [rbp - 176]
	push 3
	pop rdx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
.L1a1003:
	and dword ptr [r12 + 52], 0
.L1a1009:
	cmp dword ptr [rbp - 188], 0
	mov dword ptr [rbp - 152], 0
	je .L1a1348
	mov rax, qword ptr [rbp - 96]
	test byte ptr [rax + 1458696], 1
	jne .L1a1348
	mov rsi, qword ptr [rbp - 248]
	mov rdi, r12
	call has_recent_history_entry
	mov dword ptr [rbp - 124], eax
	jmp .L1a134f
.L1a1048:
	mov rsi, qword ptr [rbp - 80]
	mov rdi, r15
	call has_broken_listed_parts
	test eax, eax
	je .L1a0f07
	mov rdi, r15
	lea rsi, [r12 + 216]
	call has_broken_listed_parts
	test eax, eax
	jne .L1a0f07
	mov dword ptr [r12 + 56], 1
	mov eax, dword ptr [GAME_EB99614]
	add eax, 10
	mov dword ptr [r12 + 60], eax
	jmp .L1a0f07
.L1a1091:
	mov rdx, qword ptr [rbp - 80]
	mov rdi, r12
	mov rsi, r15
.L1a109b:
	call abandon_damage_restore
.L1a10a0:
	xor eax, eax
	mov byte ptr [r12 + 31], al
	mov byte ptr [r12 + 29], al
	mov edi, dword ptr [r12 + 8]
	call restore_world_record_states
.L1a10b6:
	mov ebx, dword ptr [rbp - 44]
.L1a10b9:
	cmp byte ptr [r12 + 39], 0
	lea r13, [r12 + 29]
	je .L1a1110
	mov rdi, r15
	call can_vehicle_take_damage_state
	test eax, eax
	je .L1a1110
	mov rdi, r15
	lea rsi, [rbp - 336]
	call get_entity_script_handle
	mov rax, qword ptr [rbp - 328]
	or rax, qword ptr [rbp - 336]
	je .L1a1110
	test byte ptr [r12 + 1560], 1
	jne .L1a1110
	mov rdi, r12
	mov rsi, r15
	lea rdx, [rbp - 336]
	mov ecx, ebx
	call restore_vehicle_wheels
.L1a1110:
	mov cl, byte ptr [r12 + 39]
	test cl, cl
	setne al
	test ebx, ebx
	jne .L1a112a
	test cl, cl
	je .L1a112a
	cmp byte ptr [r13], 0
	setne al
.L1a112a:
	mov byte ptr [r12 + 39], al
	test r15, r15
	je .L1a1200
	cmp dword ptr [rbp - 44], 0
	jne .L1a1151
	cmp byte ptr [r13], 0
	jne .L1a1151
	cmp byte ptr [r12 + 46], 0
	je .L1a11f1
.L1a1151:
	mov rbx, qword ptr [rbp - 56]
	mov rdi, rbx
	push 102
	pop rsi
	call get_entity_component_data
	mov r14, rax
	mov rdi, rbx
	push 77
	pop rsi
	call get_entity_component_data
	lea rdi, [rbp - 448]
	mov rsi, rbx
	mov r15, rax
	call read_item_component_info
	mov rdi, qword ptr [rbp - 448]
	test rdi, rdi
	je .L1a119d
	add rdi, 352
	call read_pointer_safely
	mov r12, rax
	jmp .L1a11a0
.L1a119d:
	xor r12d, r12d
.L1a11a0:
	push 1
	pop rdi
	test r15, r15
	je .L1a11b6
	mov eax, dword ptr [GAME_EB99614]
	mov dword ptr [r15 + 616], eax
.L1a11b6:
	call lock_fragment_manager
	test r12, r12
	je .L1a11e6
	add r12, 280
	mov rdi, r12
	call read_pointer_safely
	test r14, r14
	je .L1a11e6
	test rax, rax
	je .L1a11e6
	mov eax, dword ptr [rax + 252]
	mov dword ptr [r14 + 1420], eax
.L1a11e6:
	xor edi, edi
	call lock_fragment_manager
	mov r12, qword ptr [rbp - 88]
.L1a11f1:
	cmp dword ptr [r12 + 56], 0
	je .L1a1200
	cmp byte ptr [r13], 0
	je .L1a124a
.L1a1200:
	mov ebx, dword ptr [rbp - 44]
	mov al, 15
	test ebx, ebx
	jne .L1a1212
	mov al, byte ptr [r12 + 46]
	cmp al, 1
	adc al, -1
.L1a1212:
	mov ecx, 10872
	mov r13, qword ptr [rbp - 360]
	mov byte ptr [r12 + 46], al
	mov rax, qword ptr [rbp - 264]
	mov r14, qword ptr [rbp - 232]
	add qword ptr [rbp - 200], rcx
	add qword ptr [rbp - 256], rcx
	inc r13
	add rax, rcx
	jmp .L1a0cdc
.L1a124a:
	mov ebx, dword ptr [GAME_EB99614]
	cmp ebx, dword ptr [r12 + 60]
	js .L1a1200
	mov r15, qword ptr [rip + rewind_history_data]
	cmp ebx, dword ptr [r15 + 2044216]
	js .L1a1200
	mov rdi, qword ptr [rbp - 56]
	call can_vehicle_take_damage_state
	test eax, eax
	je .L1a1200
	mov eax, dword ptr [r12 + 56]
	cmp eax, 2
	je .L1a131a
	cmp eax, 1
	jne .L1a1297
	cmp dword ptr [r12 + 20], 6400
	ja .L1a1200
.L1a1297:
	mov rdi, qword ptr [rbp - 56]
	lea r14, [r12 + 72]
	mov rsi, r14
	call get_entity_script_handle
	and dword ptr [r12 + 56], 0
	lea r12d, [rbx + 30]
	xor r13d, r13d
.L1a12b5:
	cmp r13, 8
	je .L1a1335
	mov rcx, qword ptr [rbp - 88]
	mov rax, qword ptr [rcx + 80]
	or rax, qword ptr [rcx + 72]
	je .L1a1335
	lea rax, [rip + data_2447f0]
	mov rdi, qword ptr [rbp - 56]
	mov esi, dword ptr [r13 + rax]
	call get_vehicle_part_value
	mov rcx, qword ptr [rbp - 256]
	mov dword ptr [rcx + r13], eax
	test eax, eax
	je .L1a1314
	mov ecx, eax
	mov edi, NATIVE_REMOVE_MOD_ITEM_FROM_VEHICLE
	mov rsi, r14
	push 3
	pop rdx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	mov rax, qword ptr [rbp - 88]
	mov dword ptr [rax + 56], 2
	mov dword ptr [rax + 60], r12d
.L1a1314:
	add r13, 4
	jmp .L1a12b5
.L1a131a:
	lea rdi, [r12 + 72]
	lea rsi, [r12 + 64]
	call restore_vehicle_recipes
	and dword ptr [r12 + 56], 0
	inc dword ptr [rip + rewind_int_2f5fb0]
.L1a1335:
	mov r12, qword ptr [rbp - 88]
	add ebx, 10
	mov dword ptr [r15 + 2044216], ebx
	jmp .L1a1200
.L1a1348:
	mov dword ptr [rbp - 124], 0
.L1a134f:
	cmp byte ptr [r12 + 33], 2
	ja .L1a1426
	mov rdi, r15
	call get_component_item_list
	mov rcx, qword ptr [rbp - 96]
	mov r14, rax
	test byte ptr [rcx + 1458696], 1
	push 1
	pop rax
	jne .L1a140c
	cmp byte ptr [r12 + 44], 0
	mov r15d, edx
	jne .L1a139a
	lea rdi, [r12 + 216]
	call has_any_recorded_damage
	test eax, eax
	je .L1a1e84
.L1a139a:
	mov rax, qword ptr [rbp - 80]
	mov ebx, r15d
	xor r15d, r15d
.L1a13a4:
	cmp r15, rbx
	je .L1a1401
	lea rcx, [r12 + 216]
	vmovss xmm1, dword ptr [rax + 4*r15]
	vmovss xmm2, dword ptr [rcx + 4*r15]
	vaddss xmm0, xmm2, dword ptr [rip + int_2403c8]
	vucomiss xmm1, xmm0
	jbe .L1a13fc
	mov edi, r15d
	vmovss dword ptr [rbp - 72], xmm1
	vmovss dword ptr [rbp - 112], xmm2
	shl edi, 5
	add rdi, r14
	call get_item_definition_hash
	vmovss xmm0, dword ptr [rbp - 72]
	vmovss xmm1, dword ptr [rbp - 112]
	mov edi, eax
	call does_health_need_restore
	test eax, eax
	mov rax, qword ptr [rbp - 80]
	jne .L1a1404
.L1a13fc:
	inc r15
	jmp .L1a13a4
.L1a1401:
	mov r15, rbx
.L1a1404:
	xor eax, eax
	cmp r15, rbx
	setb al
.L1a140c:
	test eax, eax
	mov dword ptr [rbp - 152], eax
	mov r15, qword ptr [rbp - 56]
	sete al
	or al, byte ptr [rbp - 124]
	test al, 1
	je .L1a1737
.L1a1426:
	mov rcx, qword ptr [rbp - 80]
	mov rdi, r12
	mov rsi, r15
	lea rdx, [r12 + 216]
	xor r8d, r8d
	call reattach_vehicle_parts
	cmp byte ptr [r12 + 37], 40
	jae .L1a168a
	lea rdi, [rbp - 320]
	mov rsi, r15
	call read_item_component_info
	mov rdi, r15
	call get_component_item_list
	mov rdi, r15
	mov qword ptr [rbp - 112], rax
	mov dword ptr [rbp - 184], edx
	call is_vehicle_component_bit_set
	mov dword ptr [rbp - 224], eax
	mov dword ptr [rbp - 60], 0
	push 1
	pop r8
	mov dword ptr [rbp - 120], 0
.L1a148d:
	cmp r8d, dword ptr [rbp - 296]
	jge .L1a1694
	mov rdx, qword ptr [rbp - 96]
	mov r13d, r8d
	shr r13d, 5
	lea eax, [4*r13]
	mov ecx, dword ptr [r12 + rax + 1016]
	andn eax, ecx, dword ptr [rdx + rax + 1458152]
	bt eax, r8d
	jae .L1a1509
	lea r14, [rbp - 320]
	mov esi, r8d
	mov ebx, r8d
	mov rdi, r14
	call is_item_entry_empty
	test eax, eax
	je .L1a1501
	mov rdi, qword ptr [rbp - 320]
	mov esi, ebx
	call break_vehicle_part_locked
	inc dword ptr [rbp - 120]
	mov rsi, qword ptr [rbp - 56]
	mov rdi, r14
	mov byte ptr [r12 + 40], 1
	call read_item_component_info
.L1a1501:
	mov r8d, ebx
	jmp .L1a167e
.L1a1509:
	mov rsi, qword ptr [rbp - 80]
	lea rdi, [r12 + 216]
	mov edx, r8d
	mov r15d, r8d
	call has_new_vehicle_damage
	test eax, eax
	je .L1a1569
	push 1
	pop rax
	mov rcx, qword ptr [rbp - 320]
	shlx eax, eax, r15d
	mov dword ptr [rbp - 144], eax
	mov qword ptr [rbp - 72], rcx
	push 83
	pop r14
.L1a1541:
	mov ebx, r15d
	cmp r14d, 95
	je .L1a1571
	mov rdi, qword ptr [rbp - 56]
	mov rsi, qword ptr [rbp - 72]
	mov edx, r14d
	mov eax, GAME_CODE_1E39BF0
	call rax
	cwde
	cmp ebx, eax
	je .L1a15b2
	mov r15d, ebx
	inc r14d
	jmp .L1a1541
.L1a1569:
	mov r8d, r15d
	jmp .L1a167e
.L1a1571:
	mov r14, qword ptr [rip + rewind_history_data]
	mov rdi, qword ptr [rbp - 56]
	push 102
	pop rsi
	call get_entity_component_data
	mov qword ptr [rbp - 72], rax
	test rax, rax
	je .L1a15d1
	lea rdi, [rax + 296]
	mov r15, rax
	call read_pointer_safely
	lea rdi, [r15 + 312]
	mov qword ptr [rbp - 104], rax
	call read_pointer_safely
	mov r15, qword ptr [rbp - 104]
	jmp .L1a15d6
.L1a15b2:
	mov edi, GAME_EAB6F10
	mov eax, GAME_CODE_401050
	call rax
	mov rdi, qword ptr [rbp - 56]
	mov esi, r14d
	mov eax, GAME_CODE_84B8F70
	call rax
	jmp .L1a1660
.L1a15d1:
	xor r15d, r15d
	xor eax, eax
.L1a15d6:
	mov r9d, dword ptr [rbp - 144]
	lea rcx, [r14 + 1456336]
	xor edx, edx
	mov r8d, ebx
.L1a15e9:
	mov esi, dword ptr [r14 + 1456320]
	cmp rdx, rsi
	jae .L1a1620
	mov rdi, qword ptr [rbp - 56]
	mov esi, dword ptr [rcx - 8]
	cmp esi, dword ptr [rdi + 156]
	jne .L1a1617
	movsx esi, word ptr [rcx - 4]
	cmp r8d, esi
	jne .L1a1617
	mov rsi, qword ptr [rcx]
	or byte ptr [rsi + 236], 16
.L1a1617:
	inc rdx
	add rcx, 16
	jmp .L1a15e9
.L1a1620:
	test rax, rax
	je .L1a162e
	mov ecx, r9d
	not ecx
	and dword ptr [rax + 4*r13], ecx
.L1a162e:
	test r15, r15
	je .L1a166f
	mov eax, dword ptr [r15 + 4*r13]
	test eax, r9d
	je .L1a166f
	andn eax, r9d, eax
	mov edi, GAME_EAB6F10
	mov dword ptr [r15 + 4*r13], eax
	mov eax, GAME_CODE_401050
	call rax
	mov rax, qword ptr [rbp - 72]
	mov rdi, qword ptr [rax + 8]
	mov eax, GAME_CODE_548D840
	call rax
.L1a1660:
	mov edi, GAME_EAB6F10
	mov eax, GAME_CODE_401000
	call rax
	mov r8d, ebx
.L1a166f:
	inc dword ptr [rbp - 120]
	mov byte ptr [r12 + 36], 0
	push 1
	pop rbx
	mov dword ptr [rbp - 60], ebx
.L1a167e:
	mov r15, qword ptr [rbp - 56]
	inc r8d
	jmp .L1a148d
.L1a168a:
	mov al, byte ptr [r12 + 30]
	jmp .L1a1b2a
.L1a1694:
	xor r14d, r14d
	xor ebx, ebx
.L1a1699:
	cmp r14d, 4
	je .L1a1711
	mov rax, qword ptr [rbp - 96]
	mov r15d, dword ptr [r12 + 1576]
	andn r12d, r15d, dword ptr [rax + 1458712]
	mov eax, 255
	shlx r13d, eax, ebx
	test r12d, r13d
	je .L1a1701
	mov rdi, qword ptr [rbp - 56]
	mov esi, r14d
	lea rdx, [rbp - 448]
	lea rcx, [rbp - 192]
	call get_vehicle_part_model
	test rax, rax
	je .L1a1701
	shrx ecx, r12d, ebx
	and r15d, r13d
	mov rdi, rax
	tzcnt ecx, ecx
	cmp r15d, 1
	sbb esi, esi
	or esi, ecx
	call break_vehicle_part_locked
	inc dword ptr [rbp - 120]
.L1a1701:
	mov r12, qword ptr [rbp - 88]
	mov r15, qword ptr [rbp - 56]
	inc r14d
	add ebx, 8
	jmp .L1a1699
.L1a1711:
	mov ebx, dword ptr [rbp - 184]
	test ebx, ebx
	je .L1a1727
	cmp byte ptr [r12 + 30], 0
	je .L1a195f
.L1a1727:
	mov qword ptr [rbp - 160], 0
	jmp .L1a197f
.L1a1737:
	mov rdx, qword ptr [rbp - 80]
	mov rdi, r12
	mov rsi, r15
	push 1
	pop rcx
	call log_damage_restore_result
	mov rdi, r15
	call is_vehicle_component_bit_set
	mov rbx, r12
	mov r12, qword ptr [rip + rewind_history_data]
	mov dword ptr [rbp - 112], eax
	mov rdi, r15
	vmovups ymm1, ymmword ptr [r12 + 1458752]
	vmovups ymm0, ymmword ptr [r12 + 1458720]
	vmovups ymmword ptr [rbx + 88], ymm0
	vmovups ymmword ptr [rbx + 120], ymm1
	push 22
	pop rsi
	vzeroupper
	call get_entity_extension
	vmovss xmm1, dword ptr [rbx + 52]
	vxorps xmm0, xmm0, xmm0
	vucomiss xmm1, xmm0
	ja .L1a17bb
	mov rdi, rax
	mov r15, rax
	vmovss dword ptr [rbp - 80], xmm1
	call is_valid_pointer
	vmovss xmm1, dword ptr [rbp - 80]
	test eax, eax
	je .L1a17bb
	vmovss xmm1, dword ptr [r15 + 164]
.L1a17bb:
	mov rax, qword ptr [rbp - 88]
	vmovss dword ptr [rax + 52], xmm1
	mov ebx, dword ptr [rax + 8]
	call get_world_record_count
	mov r14d, eax
	xor r13d, r13d
.L1a17d2:
	cmp r13, r14
	je .L1a1893
	imul r15, r13, 656
	add r15, GAME_D5836F0
	mov rdi, r15
	call get_world_record_owner
	cmp eax, ebx
	jne .L1a188b
	mov al, byte ptr [r15 + 199]
	and al, -2
	cmp al, 2
	je .L1a188b
	mov eax, dword ptr [r12 + 1495260]
	lea rdx, [r12 + 1495272]
	xor ecx, ecx
.L1a181c:
	cmp rax, rcx
	je .L1a1835
	mov esi, dword ptr [rdx]
	cmp esi, dword ptr [r15 + 204]
	je .L1a183c
	inc rcx
	add rdx, 12
	jmp .L1a181c
.L1a1835:
	mov rcx, rax
	mov edx, eax
	jmp .L1a183e
.L1a183c:
	mov edx, ecx
.L1a183e:
	cmp edx, 256
	je .L1a188b
	cmp edx, eax
	jne .L1a1883
	imul rsi, rax, 12
	mov edx, dword ptr [r15 + 204]
	imul rcx, rcx, 12
	lea rdi, [r12 + 1495272]
	inc eax
	mov dword ptr [rdi + rsi], edx
	mov dword ptr [rdi + rcx + 4], ebx
	mov cl, byte ptr [r15 + 199]
	mov dword ptr [r12 + 1495260], eax
	mov byte ptr [rdi + rsi + 8], cl
	inc dword ptr [rip + rewind_int_2f5f90]
.L1a1883:
	mov byte ptr [r15 + 199], 2
.L1a188b:
	inc r13
	jmp .L1a17d2
.L1a1893:
	lea r14, [rbp - 176]
	mov rdi, r14
	call sync_player_vehicle_scale_state
	cmp dword ptr [rbp - 112], 0
	je .L1a18c0
	mov edi, NATIVE_SET_ENTITY_INVINCIBLE
	mov rsi, r14
	push 3
	pop rdx
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
.L1a18c0:
	mov edi, NATIVE_IS_ENTITY_ON_FIRE
	mov rsi, r14
	push 2
	pop rdx
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	mov ebx, dword ptr [rbp - 44]
	mov r12, qword ptr [rbp - 88]
	mov r15, qword ptr [rbp - 56]
	test al, 1
	je .L1a1900
	mov edi, NATIVE_STOP_ENTITY_FIRE
	mov rsi, r14
	push 4
	pop rdx
	xor ecx, ecx
	push 1
	pop r8
	xor r9d, r9d
	call call_native_int
.L1a1900:
	mov edi, NATIVE_SET_VEHICLE_FIXED
	mov rsi, r14
	push 2
	pop rdx
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	cmp dword ptr [rbp - 112], 0
	je .L1a1937
	mov edi, NATIVE_SET_ENTITY_INVINCIBLE
	mov rsi, r14
	push 3
	pop rdx
	push 1
	pop rcx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
.L1a1937:
	mov al, byte ptr [r12 + 33]
	mov byte ptr [r12 + 44], 60
	mov word ptr [r12 + 30], 3074
	inc al
	movzx eax, al
	mov dword ptr [r12 + 33], eax
	inc dword ptr [rip + rewind_int_2f5f8c]
	jmp .L1a10b9
.L1a195f:
	mov rdi, r15
	lea rsi, [rbp - 448]
	call copy_ped_task_list
	mov ecx, eax
	sar ecx, 31
	andn eax, ecx, eax
	mov qword ptr [rbp - 160], rax
.L1a197f:
	mov r13d, ebx
	xor eax, eax
.L1a1984:
	cmp rax, qword ptr [rbp - 160]
	je .L1a1afe
	mov qword ptr [rbp - 104], rax
	mov rax, qword ptr [rbp + 8*rax - 448]
	xor ebx, ebx
	xor ecx, ecx
	mov qword ptr [rbp - 144], rax
.L1a19a8:
	cmp ecx, 2
	je .L1a1a5e
	mov rax, qword ptr [rbp - 144]
	test ecx, ecx
	mov dword ptr [rbp - 72], ecx
	lea rdi, [rax + 4880]
	lea rax, [rax + 4840]
	cmove rdi, rax
	call read_pointer_safely
	xor r14d, r14d
	test rax, rax
	je .L1a19ec
	mov rdi, rax
	call read_pointer_safely
	test rax, rax
	je .L1a19ec
	mov r14d, dword ptr [rax]
.L1a19ec:
	xor r12d, r12d
	xor r15d, r15d
.L1a19f2:
	test r14d, r14d
	je .L1a1a4c
	cmp r15, r13
	jae .L1a1a4c
	mov edi, r12d
	and edi, -32
	add rdi, qword ptr [rbp - 112]
	call read_uint_safely
	cmp eax, r14d
	jne .L1a1a43
	mov rax, qword ptr [rbp - 80]
	vmovss xmm2, dword ptr [rip + int_23fd10]
	vmovss xmm0, dword ptr [rax + 4*r15]
	mov rax, qword ptr [rbp - 200]
	vmovss xmm1, dword ptr [rax + 4*r15]
	xor eax, eax
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x69,0x99,0x0d,0xb2,0xf0,0x09,0x00
.else
	.byte 0xc4,0xe2,0x69,0x99,0x0d,0xf3,0xf0,0x09,0x00
.endif
	vucomiss xmm0, xmm1
	seta al
	or ebx, eax
.L1a1a43:
	inc r15
	add r12, 32
	jmp .L1a19f2
.L1a1a4c:
	mov ecx, dword ptr [rbp - 72]
	mov r12, qword ptr [rbp - 88]
	mov r15, qword ptr [rbp - 56]
	inc ecx
	jmp .L1a19a8
.L1a1a5e:
	test ebx, ebx
	je .L1a1a89
	cmp dword ptr [rbp - 224], 0
	je .L1a1a89
	mov edi, NATIVE_SET_ENTITY_INVINCIBLE
	lea rsi, [rbp - 176]
	push 3
	pop rdx
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	jmp .L1a1a8d
.L1a1a89:
	test ebx, ebx
	je .L1a1af2
.L1a1a8d:
	mov rdi, r15
	push 1
	pop rbx
	mov esi, ebx
	call stamp_vehicle_damage_time
	mov edi, GAME_EAB6F10
	mov eax, GAME_CODE_401050
	mov byte ptr [r12 + 45], 2
	call rax
	mov rdi, qword ptr [rbp - 144]
	mov eax, GAME_CODE_85172D0
	call rax
	mov edi, GAME_EAB6F10
	mov eax, GAME_CODE_401000
	call rax
	inc dword ptr [rbp - 120]
	cmp dword ptr [rbp - 224], 0
	je .L1a1aef
	mov edi, NATIVE_SET_ENTITY_INVINCIBLE
	lea rsi, [rbp - 176]
	push 3
	pop rdx
	push 1
	pop rcx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
.L1a1aef:
	mov dword ptr [rbp - 60], ebx
.L1a1af2:
	mov rax, qword ptr [rbp - 104]
	inc rax
	jmp .L1a1984
.L1a1afe:
	cmp dword ptr [rbp - 60], 0
	mov al, 2
	jne .L1a1b0b
	mov al, byte ptr [r12 + 30]
.L1a1b0b:
	mov ecx, dword ptr [rbp - 120]
	mov byte ptr [r12 + 30], al
	add dword ptr [rip + rewind_int_2f5f9c], ecx
	mov ebx, dword ptr [rbp - 44]
	test ecx, ecx
	je .L1a1b2a
	inc byte ptr [r12 + 37]
	jmp .L1a10b9
.L1a1b2a:
	test al, al
	je .L1a1b3e
	lea ecx, [rax - 1]
	mov byte ptr [r12 + 30], cl
	movzx ecx, al
	jmp .L1a2153
.L1a1b3e:
	xor ecx, ecx
	cmp byte ptr [r12 + 35], 7
	mov rax, qword ptr [rbp - 96]
	ja .L1a2157
	lea rdi, [rbp - 448]
	mov rsi, r15
	call read_item_component_info
	mov dword ptr [rbp - 112], 0
	push 120
	pop rbx
	push 1
	pop r14
.L1a1b6d:
	movsxd rax, dword ptr [rbp - 424]
	cmp r14, rax
	jge .L1a1c37
	cmp dword ptr [rbp - 112], 7
	jg .L1a1c37
	mov rcx, qword ptr [rbp - 96]
	mov eax, r14d
	shr eax, 5
	shl eax, 2
	mov ecx, dword ptr [rcx + rax + 1458152]
	push 1
	pop rdx
	shlx edx, edx, r14d
	and edx, dword ptr [r12 + rax + 1016]
	andn eax, ecx, edx
	je .L1a1c2b
	lea rdi, [rbp - 448]
	mov esi, r14d
	call is_item_entry_empty
	test eax, eax
	jne .L1a1c2b
	mov rax, qword ptr [rbp - 440]
	lea r15, [rbp - 176]
	mov edi, NATIVE_GET_ENTITY_BONE_INDEX_BY_NAME
	mov rsi, r15
	mov ecx, dword ptr [rax + rbx]
	push 3
	pop rdx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	test eax, eax
	jle .L1a1c18
	and eax, 2147483647
	mov edi, NATIVE_BREAK_ENTITY_FRAGMENT_AT_BONE
	mov rsi, r15
	push 4
	pop rdx
	mov rcx, rax
	push 1
	pop r8
	xor r9d, r9d
	call call_native_int
	inc dword ptr [rbp - 112]
	inc dword ptr [rip + rewind_int_2f5fa0]
.L1a1c18:
	mov r15, qword ptr [rbp - 56]
	lea rdi, [rbp - 448]
	mov rsi, r15
	call read_item_component_info
.L1a1c2b:
	inc r14
	add rbx, 112
	jmp .L1a1b6d
.L1a1c37:
	cmp byte ptr [r12 + 36], 1
	ja .L1a1e7b
	mov rbx, qword ptr [rip + rewind_history_data]
	lea rdi, [rbp - 448]
	mov rsi, r15
	call read_item_component_info
	mov rax, qword ptr [rbp - 448]
	mov r14d, dword ptr [rbp - 424]
	lea rcx, [rbx + 1492816]
	xor r13d, r13d
	mov qword ptr [rbp - 120], rbx
	mov qword ptr [rbp - 144], rcx
	mov qword ptr [rbp - 72], rax
	push 1
	pop r15
	mov dword ptr [rbp - 104], 0
.L1a1c8b:
	cmp r15d, r14d
	jge .L1a1dcf
	cmp r13d, 40
	jae .L1a1dcf
	mov ebx, r15d
	shr ebx, 5
	mov eax, dword ptr [r12 + 4*rbx + 1080]
	or eax, dword ptr [r12 + 4*rbx + 1048]
	bt eax, r15d
	jae .L1a1dc7
	mov rsi, qword ptr [rbp - 96]
	lea eax, [4*rbx]
	mov ecx, dword ptr [rsi + rax + 1458152]
	or ecx, dword ptr [r12 + rax + 1016]
	or ecx, dword ptr [rsi + rax + 1458184]
	push 1
	pop rdx
	or ecx, dword ptr [rsi + rax + 1458216]
	shlx r12d, edx, r15d
	test ecx, r12d
	jne .L1a1dc3
	mov rdi, qword ptr [rbp - 72]
	mov esi, r15d
	mov eax, GAME_CODE_17E6500
	vzeroupper
	call rax
	cmp rax, -1
	je .L1a1dac
	mov rcx, qword ptr [rbp - 264]
	mov esi, r13d
	xor edx, edx
.L1a1d1e:
	cmp rdx, 16
	je .L1a1d41
	cmp dword ptr [rcx - 12], r15d
	jne .L1a1d38
	mov rdi, qword ptr [rbp - 88]
	test dword ptr [rdi + 4*rbx + 1080], r12d
	je .L1a1d41
.L1a1d38:
	inc rdx
	add rcx, 28
	jmp .L1a1d1e
.L1a1d41:
	vmovaps xmm0, xmmword ptr [rip + block_241060]
	imul rdi, rsi, 48
	mov r8, qword ptr [rbp - 144]
	lea rsi, [r8 + rdi]
	vmovaps xmmword ptr [rbp - 320], xmm0
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [r8 + rdi], ymm0
	vmovups ymmword ptr [r8 + rdi + 16], ymm0
	push 2
	pop rdi
	cmp rdx, 15
	ja .L1a1d8f
	vmovups xmm0, xmmword ptr [rcx]
	vmovaps xmmword ptr [rbp - 320], xmm0
	mov edi, dword ptr [rcx - 4]
	mov edx, dword ptr [rcx - 8]
	mov dword ptr [rsi + 36], edx
.L1a1d8f:
	vmovaps xmm0, xmmword ptr [rbp - 320]
	inc r13d
	vmovups xmmword ptr [rsi], xmm0
	mov word ptr [rsi + 16], r15w
	mov qword ptr [rsi + 24], rax
	mov dword ptr [rsi + 32], edi
	jmp .L1a1dc3
.L1a1dac:
	mov rax, qword ptr [rbp - 56]
	mov esi, r15d
	mov edi, dword ptr [rax + 156]
	mov eax, GAME_CODE_42651B0
	call rax
	inc dword ptr [rbp - 104]
.L1a1dc3:
	mov r12, qword ptr [rbp - 88]
.L1a1dc7:
	inc r15d
	jmp .L1a1c8b
.L1a1dcf:
	mov r15, qword ptr [rbp - 56]
	test r13d, r13d
	je .L1a1e75
	mov rcx, qword ptr [rbp - 120]
	vxorps xmm0, xmm0, xmm0
	mov rdx, qword ptr [rbp - 144]
	mov rdi, r15
	vmovups ymmword ptr [rcx + 1492592], ymm0
	vmovups ymmword ptr [rcx + 1492784], ymm0
	vmovups ymmword ptr [rcx + 1492752], ymm0
	vmovups ymmword ptr [rcx + 1492720], ymm0
	vmovups ymmword ptr [rcx + 1492688], ymm0
	vmovups ymmword ptr [rcx + 1492656], ymm0
	vmovups ymmword ptr [rcx + 1492624], ymm0
	mov qword ptr [rcx + 1492592], 128
	mov dword ptr [rcx + 1492608], 1
	lea rsi, [rcx + 1492592]
	movzx eax, word ptr [r15 + 248]
	mov word ptr [rcx + 1492612], ax
	mov dword ptr [rcx + 1492656], r13d
	mov dword ptr [rcx + 1492660], r13d
	mov qword ptr [rcx + 1492664], rdx
	vzeroupper
	call fix_vehicle_part_locked
	add dword ptr [rip + rewind_int_2f5fa4], r13d
.L1a1e75:
	add r13d, dword ptr [rbp - 104]
	jne .L1a1e9f
.L1a1e7b:
	mov dword ptr [rbp - 60], 0
	jmp .L1a1eac
.L1a1e84:
	mov rdi, qword ptr [rbp - 80]
	call has_any_recorded_damage
	push 1
	pop rcx
	test eax, eax
	mov eax, ecx
	je .L1a139a
	jmp .L1a140c
.L1a1e9f:
	xor eax, eax
	inc byte ptr [r12 + 36]
	setne al
	mov dword ptr [rbp - 60], eax
.L1a1eac:
	mov rdi, r15
	vzeroupper
	call get_component_item_list
	mov qword ptr [rbp - 120], rax
	test edx, edx
	je .L1a20dd
	mov rdi, r15
	mov r14d, edx
	call is_vehicle_component_bit_set
	mov dword ptr [rbp - 184], eax
	mov rax, qword ptr [rbp - 80]
	mov ebx, r14d
	xor r14d, r14d
	xor r13d, r13d
	xor r12d, r12d
	mov dword ptr [rbp - 160], 0
.L1a1eee:
	cmp r13, rbx
	jae .L1a2098
	cmp r12d, 24
	jge .L1a2098
	mov rcx, qword ptr [rbp - 200]
	vmovss xmm0, dword ptr [rip + int_23fd28]
	vmovss xmm2, dword ptr [rax + 4*r13]
	vmovss xmm3, dword ptr [rcx + 4*r13]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x61,0xa9,0x05,0x4b,0xe1,0x09,0x00
.else
	.byte 0xc4,0xe2,0x61,0xa9,0x05,0x90,0xe1,0x09,0x00
.endif
	vsubss xmm1, xmm2, xmm3
	vucomiss xmm1, xmm0
	ja .L1a1f3f
	vsubss xmm1, xmm3, xmm2
	vucomiss xmm1, xmm0
	ja .L1a1f3f
	mov rax, qword ptr [rbp - 80]
	jmp .L1a1f8e
.L1a1f3f:
	mov qword ptr [rbp - 72], r14
	and r14d, -32
	add r14, qword ptr [rbp - 120]
	vmovaps xmmword ptr [rbp - 144], xmm3
	vmovss dword ptr [rbp - 104], xmm2
	mov rdi, r14
	call get_item_definition_hash
	cmp eax, 3212692547
	je .L1a1f82
	vmovss xmm0, dword ptr [rbp - 104]
	vmovaps xmm1, xmmword ptr [rbp - 144]
	mov edi, eax
	mov r15d, eax
	call does_health_need_restore
	test eax, eax
	je .L1a1f9a
.L1a1f82:
	mov r15, qword ptr [rbp - 56]
.L1a1f86:
	mov rax, qword ptr [rbp - 80]
	mov r14, qword ptr [rbp - 72]
.L1a1f8e:
	inc r13
	add r14, 32
	jmp .L1a1eee
.L1a1f9a:
	vmovss xmm2, dword ptr [rip + rewind_int_240a58]
	vmovaps xmm1, xmmword ptr [rbp - 144]
	cmp r15d, 442200780
	je .L1a1fb7
	vmovaps xmm2, xmm1
.L1a1fb7:
	test r12d, r12d
	jne .L1a1ff9
	cmp dword ptr [rbp - 184], 0
	je .L1a1ff9
	mov edi, NATIVE_SET_ENTITY_INVINCIBLE
	lea rsi, [rbp - 176]
	push 3
	pop rdx
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	vmovaps xmmword ptr [rbp - 224], xmm2
	call call_native_int
	vmovaps xmm2, xmmword ptr [rbp - 224]
	vmovaps xmm1, xmmword ptr [rbp - 144]
.L1a1ff9:
	vmovss xmm0, dword ptr [rip + rewind_int_240a58]
	inc r12d
	mov dword ptr [rbp - 224], r12d
	mov r12, qword ptr [rbp - 56]
	mov rdi, r12
	vcmpltss xmm0, xmm0, xmm1
	vblendvps xmm0, xmm1, xmm2, xmm0
	vmovaps xmmword ptr [rbp - 144], xmm0
	push 1
	pop rsi
	call stamp_vehicle_damage_time
	mov rax, qword ptr [rbp - 88]
	mov rdi, r14
	mov byte ptr [rax + 45], 2
	call read_uint_safely
	vmovaps xmm0, xmmword ptr [rbp - 144]
	lea rdi, [rbp - 176]
	mov esi, eax
	call apply_vehicle_impact
	vmovss xmm0, dword ptr [rip + int_23fc90]
	vmovss xmm1, dword ptr [rbp - 104]
	cmp r15d, 3326587104
	mov r15, r12
	mov r12d, dword ptr [rbp - 224]
	sete al
	vucomiss xmm1, xmm0
	setae cl
	and cl, al
	vucomiss xmm0, dword ptr [rbp - 144]
	seta al
	and al, cl
	movzx eax, al
	or dword ptr [rbp - 160], eax
	jmp .L1a1f86
.L1a2098:
	test r12d, r12d
	je .L1a20c3
	cmp dword ptr [rbp - 184], 0
	je .L1a20c3
	mov edi, NATIVE_SET_ENTITY_INVINCIBLE
	lea rsi, [rbp - 176]
	push 3
	pop rdx
	push 1
	pop rcx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
.L1a20c3:
	cmp dword ptr [rbp - 160], 0
	mov ebx, r12d
	je .L1a20d7
	mov rdi, r15
	call reset_vehicle_visual_damage
.L1a20d7:
	mov r12, qword ptr [rbp - 88]
	jmp .L1a213c
.L1a20dd:
	mov al, 1
	xor ecx, ecx
.L1a20e1:
	cmp rcx, 199
	ja .L1a210a
	test al, 1
	je .L1a210a
	mov rax, qword ptr [rbp - 200]
	vxorps xmm1, xmm1, xmm1
	vmovss xmm0, dword ptr [rax + 4*rcx]
	vucomiss xmm0, xmm1
	setbe al
	inc rcx
	jmp .L1a20e1
.L1a210a:
	xor ebx, ebx
	test al, 1
	jne .L1a213c
	mov rdi, r15
	push 1
	pop rbx
	mov esi, ebx
	call stamp_vehicle_damage_time
	vmovss xmm0, dword ptr [rip + int_240710]
	lea rdi, [rbp - 176]
	mov esi, 3646765476
	mov byte ptr [r12 + 45], 2
	call apply_vehicle_impact
.L1a213c:
	mov ecx, dword ptr [rbp - 60]
	add ecx, dword ptr [rbp - 112]
	add ecx, ebx
	setne al
	add byte ptr [r12 + 35], al
	add al, al
	mov byte ptr [r12 + 30], al
.L1a2153:
	mov rax, qword ptr [rbp - 96]
.L1a2157:
	mov eax, dword ptr [rax + 1458696]
	mov dword ptr [rbp - 60], ecx
	test al, 1
	jne .L1a2179
	xor eax, dword ptr [r12 + 1560]
	and eax, 2
	je .L1a2179
	xor byte ptr [r15 + 236], -128
.L1a2179:
	xor r14d, r14d
.L1a217c:
	cmp r14d, 4
	je .L1a21d3
	mov rax, qword ptr [rbp - 96]
	mov ebx, dword ptr [r12 + 1572]
	mov eax, dword ptr [rax + 1458708]
	xor eax, ebx
	bt eax, r14d
	jae .L1a21ce
	mov edi, GAME_EAB6F10
	mov eax, GAME_CODE_401050
	call rax
	xor esi, esi
	bt ebx, r14d
	mov rdi, r15
	mov edx, r14d
	setae sil
	push 1
	pop rcx
	mov eax, GAME_CODE_1E344B0
	call rax
	mov edi, GAME_EAB6F10
	mov eax, GAME_CODE_401000
	call rax
.L1a21ce:
	inc r14d
	jmp .L1a217c
.L1a21d3:
	mov bl, byte ptr [r12 + 34]
	cmp bl, 5
	jae .L1a2566
	mov rax, qword ptr [rbp - 96]
	lea r15, [r12 + 1656]
	mov rsi, r15
	lea rdi, [rax + 1458792]
	call get_max_sample_difference
	cmp eax, 5
	jb .L1a2575
	mov ecx, dword ptr [rbp - 124]
	test bl, bl
	setne al
	xor cl, 1
	or cl, al
	jne .L1a2229
	mov rdi, qword ptr [rbp - 56]
	call has_deformation_data
	mov ecx, dword ptr [rbp - 152]
	or ecx, eax
	mov eax, ecx
	jmp .L1a222f
.L1a2229:
	mov eax, dword ptr [rbp - 152]
.L1a222f:
	mov ebx, dword ptr [rbp - 44]
	test eax, eax
	je .L1a2248
	push 1
	pop rax
	mov r15, qword ptr [rbp - 56]
	mov dword ptr [rbp - 152], eax
	jmp .L1a257c
.L1a2248:
	mov rbx, qword ptr [rip + rewind_history_data]
	push 1
	pop rdi
	call lock_fragment_manager
	mov rdi, qword ptr [rbp - 56]
	lea rsi, [rbp - 320]
	call get_vehicle_deformation_vertices
	mov dword ptr [rbp - 120], eax
	mov eax, dword ptr [rbp - 280]
	mov rcx, qword ptr [rbp - 296]
	mov r13, qword ptr [rbp - 312]
	mov qword ptr [rbp - 184], rbx
	xor r14d, r14d
	mov dword ptr [rbp - 144], 0
	mov dword ptr [rbp - 224], eax
	mov eax, dword ptr [rbp - 268]
	or eax, dword ptr [rbp - 272]
	mov qword ptr [rbp - 152], rcx
	not eax
	mov dword ptr [rbp - 124], eax
	lea rax, [rbx + 1494736]
	mov qword ptr [rbp - 160], rax
	lea rax, [rbx + 1468016]
	xor ebx, ebx
	mov qword ptr [rbp - 112], rax
	xor eax, eax
.L1a22cd:
	cmp dword ptr [rbp - 120], 0
	mov ecx, eax
	mov qword ptr [rbp - 104], rcx
	je .L1a2412
	cmp ebx, dword ptr [rbp - 224]
	jae .L1a2412
	lea rdi, [rbp - 320]
	mov esi, ebx
	lea rdx, [rbp - 192]
	lea rcx, [rbp - 236]
	mov dword ptr [rbp - 72], eax
	call get_deform_part_info
	test eax, eax
	je .L1a2408
	test ebx, ebx
	je .L1a2362
	cmp qword ptr [rbp - 152], 0
	je .L1a2362
	mov r12d, dword ptr [r12 + 1564]
	and r12d, dword ptr [rbp - 124]
	lea rdi, [rbp - 320]
	mov esi, ebx
	call get_deform_part_mask
	mov edx, dword ptr [rbp - 72]
	test r12d, eax
	setne al
	cmp edx, 16
	setb cl
	and cl, al
	cmp cl, 1
	jne .L1a235e
	mov rax, qword ptr [rbp - 104]
	inc edx
	mov dword ptr [rbp - 72], edx
	mov dword ptr [rbp + 4*rax - 448], ebx
.L1a235e:
	mov r12, qword ptr [rbp - 88]
.L1a2362:
	mov eax, dword ptr [rbp - 144]
	mov rcx, qword ptr [rbp - 160]
	lea esi, [4*r14]
	xor edi, edi
	mov dword ptr [rbp - 104], ebx
	mov word ptr [rcx + 2*rax], bx
	lea ecx, [r14 + 2*r14]
	imul edx, dword ptr [rbp - 192], 3
	mov eax, dword ptr [rbp - 236]
.L1a2391:
	cmp edi, eax
	je .L1a23ff
	mov r9, qword ptr [rbp - 112]
	mov r8d, esi
	xor r10d, r10d
	lea r9, [r9 + 4*r8]
	lea r8d, [4*r14]
.L1a23ab:
	cmp r10, 3
	je .L1a23dc
	lea ebx, [rcx + r10]
	lea r11d, [rdx + r10]
	movsx ebx, word ptr [r15 + 2*rbx]
	vcvtsi2ss xmm0, xmm15, ebx
	vdivss xmm0, xmm0, dword ptr [rip + int_2406fc]
	vaddss xmm0, xmm0, dword ptr [r13 + 4*r11]
	vmovss dword ptr [r9 + 4*r10], xmm0
	inc r10
	jmp .L1a23ab
.L1a23dc:
	mov r9, qword ptr [rbp - 112]
	inc edi
	inc r14d
	add rcx, 3
	add rdx, 3
	add esi, 4
	vmovss xmm0, dword ptr [r9 + 4*r8]
	vmovss dword ptr [r9 + 4*r8 + 12], xmm0
	jmp .L1a2391
.L1a23ff:
	inc dword ptr [rbp - 144]
	mov ebx, dword ptr [rbp - 104]
.L1a2408:
	mov eax, dword ptr [rbp - 72]
	inc ebx
	jmp .L1a22cd
.L1a2412:
	xor edi, edi
	call lock_fragment_manager
	cmp dword ptr [rbp - 120], 0
	je .L1a256b
	mov r15, qword ptr [rbp - 56]
	mov rbx, qword ptr [rbp - 104]
	xor r14d, r14d
.L1a242e:
	cmp rbx, r14
	je .L1a2488
	mov rdi, r15
	push 1
	pop rsi
	call get_entity_extension
	mov rdi, rax
	mov r15, rax
	call is_valid_pointer
	test eax, eax
	je .L1a247f
	mov eax, dword ptr [rbp + 4*r14 - 448]
	mov edi, GAME_EAB6F10
	mov dword ptr [rbp - 72], eax
	mov eax, GAME_CODE_401050
	call rax
	mov esi, dword ptr [rbp - 72]
	mov rdi, r15
	xor edx, edx
	mov eax, GAME_CODE_8441F00
	call rax
	mov edi, GAME_EAB6F10
	mov eax, GAME_CODE_401000
	call rax
.L1a247f:
	mov r15, qword ptr [rbp - 56]
	inc r14
	jmp .L1a242e
.L1a2488:
	mov rcx, qword ptr [rbp - 184]
	vxorps xmm0, xmm0, xmm0
	mov edx, dword ptr [rbp - 120]
	mov r8, qword ptr [rbp - 112]
	mov edi, dword ptr [rbp - 144]
	vmovups ymmword ptr [rcx + 1492592], ymm0
	vmovups ymmword ptr [rcx + 1492784], ymm0
	vmovups ymmword ptr [rcx + 1492752], ymm0
	vmovups ymmword ptr [rcx + 1492720], ymm0
	vmovups ymmword ptr [rcx + 1492688], ymm0
	vmovups ymmword ptr [rcx + 1492656], ymm0
	vmovups ymmword ptr [rcx + 1492624], ymm0
	mov qword ptr [rcx + 1492592], 4
	mov dword ptr [rcx + 1492608], 1
	lea rsi, [rcx + 1492592]
	movzx eax, word ptr [r15 + 248]
	mov word ptr [rcx + 1492612], ax
	mov word ptr [rcx + 1492696], 144
	mov dword ptr [rcx + 1492704], edx
	mov dword ptr [rcx + 1492708], edx
	mov rdx, qword ptr [rbp - 160]
	mov qword ptr [rcx + 1492712], r8
	mov dword ptr [rcx + 1492720], edi
	mov dword ptr [rcx + 1492724], edi
	mov rdi, r15
	mov qword ptr [rcx + 1492728], rdx
	vzeroupper
	call fix_vehicle_part_locked
	inc dword ptr [rip + rewind_int_2f5fac]
	push 1
	pop rbx
	mov edi, ebx
	call swap_vehicle_damage_handler
	inc byte ptr [r12 + 34]
	mov dword ptr [rbp - 152], 0
	mov dword ptr [rbp - 60], ebx
.L1a2566:
	mov ebx, dword ptr [rbp - 44]
	jmp .L1a257c
.L1a256b:
	mov dword ptr [rbp - 152], 0
.L1a2575:
	mov ebx, dword ptr [rbp - 44]
	mov r15, qword ptr [rbp - 56]
.L1a257c:
	mov edx, dword ptr [rbp - 60]
	mov ecx, dword ptr [rbp - 152]
	test edx, edx
	sete al
	and al, cl
	mov byte ptr [r12 + 41], al
	add byte ptr [r12 + 32], cl
	or ecx, edx
	jne .L1a10b9
	test byte ptr [r12 + 1560], 4
	jne .L1a25e6
	mov edi, NATIVE_IS_ENTITY_ON_FIRE
	lea rsi, [rbp - 176]
	push 2
	pop rdx
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	test al, 1
	je .L1a25e6
	mov edi, NATIVE_STOP_ENTITY_FIRE
	lea rsi, [rbp - 176]
	push 4
	pop rdx
	xor ecx, ecx
	push 1
	pop r8
	xor r9d, r9d
	call call_native_int
.L1a25e6:
	mov rdi, r15
	call get_component_state_pointer
	test rax, rax
	je .L1a2660
	vmovss xmm0, dword ptr [rax]
	vxorps xmm1, xmm1, xmm1
	vucomiss xmm0, xmm1
	jbe .L1a2660
	mov rax, qword ptr [rbp - 96]
	vmovss xmm2, dword ptr [rip + int_240138]
	vmovss xmm1, dword ptr [r12 + 1568]
	vaddss xmm2, xmm2, dword ptr [rax + 1458704]
	vucomiss xmm1, xmm2
	jbe .L1a2660
	vdivss xmm0, xmm1, xmm0
	vmovss xmm1, dword ptr [rip + int_23fd10]
	vxorps xmm2, xmm2, xmm2
	mov edi, NATIVE_SET_PETROL_LEVEL_FRACTION
	lea rsi, [rbp - 176]
	vminss xmm1, xmm1, xmm0
	vcmpltss xmm0, xmm0, xmm2
	vandnps xmm0, xmm0, xmm1
	vmovd ecx, xmm0
	push 3
	pop rdx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
.L1a2660:
	mov r14, qword ptr [rbp - 96]
	mov eax, dword ptr [r12 + 1560]
	mov ecx, dword ptr [r14 + 1458696]
	xor ecx, eax
	test cl, 8
	je .L1a26b0
	mov ecx, 259
	mov edi, NATIVE_SET_VEHICLE_ENGINE_ON
	lea rsi, [rbp - 176]
	bextr ecx, eax, ecx
	push 5
	pop rdx
	push 1
	pop r8
	xor r9d, r9d
	call call_native_int
	mov eax, dword ptr [r12 + 1560]
	mov ecx, dword ptr [r14 + 1458696]
	xor ecx, eax
.L1a26b0:
	test cl, 16
	je .L1a26d9
	mov ecx, 260
	mov edi, NATIVE_SET_VEHICLE_SPECIAL_LIGHTS
	lea rsi, [rbp - 176]
	bextr ecx, eax, ecx
	push 3
	pop rdx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
.L1a26d9:
	mov r14, qword ptr [rbp - 80]
	mov rbx, qword ptr [rbp - 344]
	mov rdi, r12
	mov rsi, r15
	mov rdx, rbx
	mov rcx, r14
	push 1
	pop r8
	call reattach_vehicle_parts
	mov rdi, r15
	mov rsi, rbx
	mov rdx, r14
	push 1
	pop rcx
	lea r8, [rbp - 448]
	call compare_vehicle_damage_states
	test eax, eax
	je .L1a2723
	mov rdi, r12
	mov rsi, r15
	mov rdx, r14
	jmp .L1a109b
.L1a2723:
	inc dword ptr [rip + rewind_int_2f5f88]
	jmp .L1a10a0
.L1a272e:
	add rsp, 408
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L1a2740:
	mov r14, qword ptr [rbp - 232]
	mov eax, dword ptr [r14 + 2044232]
	test eax, eax
	je .L1a0c87
	dec eax
	mov dword ptr [r14 + 2044232], eax
	jne .L1a0c87
	xor edi, edi
	jmp .L1a0c82
	.size update_vehicle_damage_rewind, . - update_vehicle_damage_rewind
.endif

// Reserves space in the 256 KB history buffer, dropping old entries.
.ifndef FROM_C_reserve_ring_bytes
	.section .text.reserve_ring_bytes,"ax",@progbits
	.globl reserve_ring_bytes
	.type reserve_ring_bytes,@function
reserve_ring_bytes:
	push rbx
	mov rcx, qword ptr [rip + rewind_history_data]
	mov edx, dword ptr [rcx + 1456300]
.L1a277a:
	xor eax, eax
	test edx, edx
	je .L1a27f0
	mov esi, dword ptr [rcx + 1456296]
	cmp edx, 2047
	ja .L1a27cf
	imul r8, rsi, 24
	mov r9d, dword ptr [rcx + 1456304]
	mov r8d, dword ptr [rcx + r8 + 347916]
	lea r10d, [r9 + rdi]
	cmp r9d, r8d
	seta r11b
	cmp r10d, 262145
	setb bl
	test r11b, bl
	jne .L1a27ed
	cmp r9d, r8d
	jbe .L1a27c7
	cmp edi, r8d
	jb .L1a27f0
	jmp .L1a27cf
.L1a27c7:
	mov eax, r9d
	cmp r10d, r8d
	jb .L1a27f0
.L1a27cf:
	inc esi
	dec edx
	and esi, 2047
	mov dword ptr [rcx + 1456296], esi
	mov dword ptr [rcx + 1456300], edx
	inc dword ptr [rip + rewind_int_2f5dc0]
	jmp .L1a277a
.L1a27ed:
	mov eax, r9d
.L1a27f0:
	pop rbx
	ret
	.size reserve_ring_bytes, . - reserve_ring_bytes
.endif

// Finds the cache entry for an entity or picks the oldest to reuse.
.ifndef FROM_C_find_or_evict_record_entry
	.section .text.find_or_evict_record_entry,"ax",@progbits
	.globl find_or_evict_record_entry
	.type find_or_evict_record_entry,@function
find_or_evict_record_entry:
	mov eax, 1498344
	add rax, qword ptr [rip + rewind_history_data]
	xor ecx, ecx
	mov r8, rax
.L1a2803:
	cmp ecx, 10240
	je .L1a284a
	lea r9, [rax + rcx]
	mov r10, qword ptr [r9]
	cmp r10, rdi
	jne .L1a282b
	mov r11d, dword ptr [rax + rcx + 8]
	cmp r11d, dword ptr [rdi + 156]
	jne .L1a282b
	cmp dword ptr [rax + rcx + 12], esi
	je .L1a2850
.L1a282b:
	cmp qword ptr [r8], 0
	je .L1a2844
	test r10, r10
	je .L1a2841
	mov r10, qword ptr [rax + rcx + 24]
	cmp r10, qword ptr [r8 + 24]
	jae .L1a2844
.L1a2841:
	mov r8, r9
.L1a2844:
	add rcx, 80
	jmp .L1a2803
.L1a284a:
	xor eax, eax
	mov qword ptr [rdx], r8
	ret
.L1a2850:
	add rax, rcx
	ret
	.size find_or_evict_record_entry, . - find_or_evict_record_entry
.endif

// Compares a packed handle with an index and generation.
.ifndef FROM_C_matches_handle_generation
	.section .text.matches_handle_generation,"ax",@progbits
	.globl matches_handle_generation
	.type matches_handle_generation,@function
matches_handle_generation:
	xor esi, edi
	xor eax, eax
	test esi, 4194303
	je .L1a2861
	ret
.L1a2861:
	mov eax, 2577
	shr edi, 22
	bextr ecx, edx, eax
	xor eax, eax
	cmp ecx, edi
	sete al
	ret
	.size matches_handle_generation, . - matches_handle_generation
.endif

// Returns the cached history record of an entity, building it if new.
.ifndef FROM_C_get_entity_history_record
	.section .text.get_entity_history_record,"ax",@progbits
	.globl get_entity_history_record
	.type get_entity_history_record,@function
get_entity_history_record:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 200
	vmovups ymm0, ymmword ptr [rdi + 16]
	vmovups ymm1, ymmword ptr [rdi + 32]
	mov r15, rsi
	mov r14d, edx
	mov r13, rdi
	lea rdx, [rbp - 88]
	mov qword ptr [rbp - 80], rcx
	vmovups ymmword ptr [rbp - 128], ymm1
	vmovups ymmword ptr [rbp - 144], ymm0
	mov r12, qword ptr [rdi]
	and qword ptr [rdi], 0
	mov esi, dword ptr [rdi + 12]
	mov rdi, r12
	vzeroupper
	call find_or_evict_record_entry
	mov rbx, rax
	test rax, rax
	jne .L1a2a87
	and dword ptr [rbp - 192], 0
	mov qword ptr [rbp - 56], r13
	mov r13, qword ptr [rbp - 80]
	mov rdi, r12
	mov qword ptr [rbp - 72], r15
	call has_model_flag_set
	xor r15d, r15d
	mov dword ptr [rbp - 44], r14d
	test eax, eax
	je .L1a28fd
	push 1
	jmp .L1a2958
.L1a28fd:
	mov rdi, r12
	call is_entity_owned_by_online
	test eax, eax
	je .L1a290d
	push 2
	jmp .L1a2958
.L1a290d:
	mov rdi, r12
	call get_ped_movement_bits
	cmp al, 1
	ja .L1a2956
	mov rdi, r12
	call is_entity_type_state_three
	push 4
	pop r14
	test eax, eax
	jne .L1a295a
	mov rdi, r12
	call has_entity_component_bit
	mov ebx, 0
	test eax, eax
	jne .L1a295c
	mov edi, dword ptr [r12 + 156]
	mov eax, GAME_CODE_7DBE80
	call rax
	test rax, rax
	je .L1a2a9c
	push 5
	jmp .L1a2958
.L1a2956:
	push 3
.L1a2958:
	pop r14
.L1a295a:
	xor ebx, ebx
.L1a295c:
	mov rax, qword ptr [rbp - 56]
	add rax, 16
	mov qword ptr [rbp - 64], rax
.L1a2968:
	mov rdx, r13
	cmp r15d, ebx
	jae .L1a29a2
	test r14d, r14d
	jne .L1a29a2
	mov edi, r15d
	call get_pool_object_slot
	test rax, rax
	je .L1a299a
	mov rax, qword ptr [rax + 8]
	xor r14d, r14d
	and rax, -16
	cmp r12, rax
	sete r14b
	shl r14d, 3
	jmp .L1a299d
.L1a299a:
	xor r14d, r14d
.L1a299d:
	inc r15d
	jmp .L1a2968
.L1a29a2:
	test r14d, r14d
	je .L1a29bb
	mov eax, r14d
	lea rcx, [rip + rewind_data_2f5dd0]
	xor ebx, ebx
	inc dword ptr [rcx + 4*rax]
	jmp .L1a2a87
.L1a29bb:
	mov rdi, qword ptr [rbp - 64]
	mov rcx, qword ptr [rbp - 56]
	mov r14d, dword ptr [rbp - 44]
	mov rbx, qword ptr [rbp - 88]
	mov eax, dword ptr [r12 + 156]
	mov r15, qword ptr [rbp - 72]
	vmovups ymm0, ymmword ptr [rdi]
	vmovups ymm1, ymmword ptr [rdi + 16]
	mov ecx, dword ptr [rcx + 12]
	mov esi, r14d
	mov rdi, r12
	xor esi, 1
	vmovups ymmword ptr [rbp - 240], ymm0
	vmovups ymmword ptr [rbp - 224], ymm1
	mov qword ptr [rbx], r12
	mov dword ptr [rbx + 8], eax
	mov dword ptr [rbx + 12], ecx
	and dword ptr [rbx + 16], 0
	mov word ptr [rbx + 20], 1
	mov word ptr [rbx + 22], si
	mov qword ptr [rbx + 24], r15
	lea rsi, [rbp - 192]
	vmovups ymm0, ymmword ptr [rbp - 240]
	vmovups ymm1, ymmword ptr [rbp - 224]
	vmovups ymmword ptr [rbx + 32], ymm0
	vmovups ymmword ptr [rbx + 48], ymm1
	vzeroupper
	call capture_entity_pose
	inc r15
	mov qword ptr [rbp - 144], r15
	test r14d, r14d
	je .L1a2a63
	mov rax, qword ptr [rbp - 160]
	mov ecx, dword ptr [rbp - 152]
	mov qword ptr [rbp - 112], rax
	mov dword ptr [rbp - 104], ecx
.L1a2a63:
	lea rsi, [rbp - 144]
	mov rdi, rbx
	call push_history_state
	lea rsi, [rbp - 192]
	mov rdi, rbx
	call push_history_state
	inc dword ptr [rip + rewind_int_2f5df4]
.L1a2a87:
	mov rax, rbx
	add rsp, 200
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L1a2a9c:
	lea rbx, [rbp - 192]
	mov rdi, r12
	mov rsi, rbx
	call get_ped_task_info_value
	or eax, dword ptr [rbx]
	je .L1a2ab9
	push 6
	jmp .L1a2958
.L1a2ab9:
	mov rdi, r12
	call find_archetype_by_name
	test rax, rax
	je .L1a2acd
	push 7
	jmp .L1a2958
.L1a2acd:
	xor r14d, r14d
	call get_pool_used_size
	mov ebx, eax
	jmp .L1a295c
	.size get_entity_history_record, . - get_entity_history_record
.endif

// Stores an entity's position and packed rotation from its drawable.
.ifndef FROM_C_capture_entity_pose
	.section .text.capture_entity_pose,"ax",@progbits
	.globl capture_entity_pose
	.type capture_entity_pose,@function
capture_entity_pose:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 72
	test byte ptr [rdi + 176], 16
	mov r13, qword ptr [rip + rewind_history_data]
	mov rbx, rsi
	mov r14, rdi
	mov qword ptr [rbp - 72], rdx
	je .L1a2b76
	test byte ptr [r14 + 253], 64
	jne .L1a2b76
	lea rdi, [r14 + 56]
	call read_pointer_safely
	test rax, rax
	je .L1a2b76
	lea rdi, [rax + 352]
	mov r15, rax
	call read_pointer_safely
	mov qword ptr [rbp - 64], r15
	test rax, rax
	je .L1a2ce8
	mov rdi, r15
	mov r12, rax
	add rdi, 408
	call read_pointer_safely
	test rax, rax
	je .L1a2ce8
	add r12, 384
	mov qword ptr [rbp - 48], rax
	mov rdi, r12
	call read_pointer_safely
	mov r12, rax
	mov qword ptr [rbp - 56], 0
	jmp .L1a2b8f
.L1a2b76:
	mov al, 1
	mov qword ptr [rbp - 48], 0
	mov qword ptr [rbp - 64], 0
	xor r12d, r12d
	mov qword ptr [rbp - 56], rax
.L1a2b8f:
	lea rdi, [r14 + 64]
	lea r15, [rbx + 8]
	call get_entity_rotation_quaternion
	mov rdi, r14
	mov rsi, r15
	vmovaps xmmword ptr [rbp - 96], xmm0
	call get_entity_coords_3d
	vmovaps xmm0, xmmword ptr [rbp - 96]
	mov rax, qword ptr [rbp - 72]
	vmovaps xmmword ptr [rbp - 112], xmm0
	mov qword ptr [rbx], rax
	and qword ptr [rbx + 32], 0
	cmp byte ptr [rbp - 56], 0
	vshufps xmm0, xmm0, xmm0, 255
	mov eax, 0
	jne .L1a2be0
	mov rax, qword ptr [rbp - 64]
	movzx eax, byte ptr [rax + 424]
	and eax, 1
.L1a2be0:
	mov dword ptr [rbx + 40], eax
	test r12, r12
	je .L1a2c6d
	mov rax, qword ptr [rbp - 48]
	movzx ecx, word ptr [rax + 52]
	xor eax, eax
	test cx, cx
	cmovle ecx, eax
	cmp cx, 64
	push 64
	pop rdx
	cmovl edx, ecx
	movzx ecx, dx
.L1a2c09:
	cmp rcx, rax
	je .L1a2c2c
	xor edx, edx
	cmp word ptr [r12 + 2*rax], -1
	mov esi, eax
	sete dl
	shr esi, 5
	shlx edx, edx, eax
	inc rax
	or dword ptr [rbx + 4*rsi + 32], edx
	jmp .L1a2c09
.L1a2c2c:
	lea rax, [r13 + 1456332]
	xor ecx, ecx
	push 1
	pop rdx
.L1a2c38:
	mov esi, dword ptr [r13 + 1456320]
	cmp rcx, rsi
	jae .L1a2c6d
	mov esi, dword ptr [rax - 4]
	cmp esi, dword ptr [r14 + 156]
	jne .L1a2c64
	movzx esi, word ptr [rax]
	cmp esi, 63
	ja .L1a2c64
	shlx edi, edx, esi
	shr esi, 5
	or dword ptr [rbx + 4*rsi + 32], edi
.L1a2c64:
	inc rcx
	add rax, 16
	jmp .L1a2c38
.L1a2c6d:
	vxorps xmm2, xmm2, xmm2
	vbroadcastss xmm1, dword ptr [rip + int_2402b4]
	vmovss xmm3, dword ptr [rip + int_23ff0c]
	vmovss xmm4, dword ptr [rip + int_23ffc8]
	vbroadcastss xmm5, dword ptr [rip + int_23fc54]
	xor eax, eax
	vcmpltss xmm0, xmm0, xmm2
	vmovss xmm2, dword ptr [rip + int_23fd10]
.L1a2ca2:
	cmp rax, 4
	je .L1a2cd9
	vmovss xmm6, dword ptr [rbp + 4*rax - 112]
	vxorps xmm7, xmm6, xmm1
	vblendvps xmm6, xmm6, xmm7, xmm0
	vminss xmm7, xmm2, xmm6
	vcmpltss xmm6, xmm6, xmm4
	vmulss xmm7, xmm7, xmm3
	vblendvps xmm6, xmm7, xmm5, xmm6
	vcvttss2si ecx, xmm6
	mov word ptr [rbx + 2*rax + 20], cx
	inc rax
	jmp .L1a2ca2
.L1a2cd9:
	add rsp, 72
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L1a2ce8:
	mov qword ptr [rbp - 48], 0
	mov qword ptr [rbp - 56], 0
	xor r12d, r12d
	jmp .L1a2b8f
	.size capture_entity_pose, . - capture_entity_pose
.endif

// Appends a 48 byte state to an 8192 entry ring linked to the record.
.ifndef FROM_C_push_history_state
	.section .text.push_history_state,"ax",@progbits
	.globl push_history_state
	.type push_history_state,@function
push_history_state:
	mov rax, qword ptr [rip + rewind_history_data]
	mov ecx, dword ptr [rax + 2044220]
	inc ecx
	mov dword ptr [rax + 2044220], ecx
	mov edx, ecx
	vmovups ymm0, ymmword ptr [rsi]
	vmovups ymm1, ymmword ptr [rsi + 16]
	and edx, 8191
	imul rdx, rdx, 48
	vmovups ymmword ptr [rax + rdx + 1639752], ymm1
	vmovups ymmword ptr [rax + rdx + 1639736], ymm0
	mov esi, dword ptr [rdi + 16]
	mov dword ptr [rax + rdx + 1639764], esi
	mov dword ptr [rdi + 16], ecx
	vzeroupper
	ret
	.size push_history_state, . - push_history_state
.endif

// Writes the frame counter into a vehicle component.
.ifndef FROM_C_stamp_vehicle_damage_time
	.section .text.stamp_vehicle_damage_time,"ax",@progbits
	.globl stamp_vehicle_damage_time
	.type stamp_vehicle_damage_time,@function
stamp_vehicle_damage_time:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov ebx, esi
	push 77
	pop rsi
	call get_entity_component_data
	test rax, rax
	je .L1a2da2
	mov ecx, dword ptr [GAME_EB99614]
	test ebx, ebx
	lea edx, [rcx - 2]
	cmove edx, ecx
	mov dword ptr [rax + 608], edx
.L1a2da2:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size stamp_vehicle_damage_time, . - stamp_vehicle_damage_time
.endif

// Re-captures a vehicle and tries the damage restore again, up to five times.
.ifndef FROM_C_retry_vehicle_damage_restore
	.section .text.retry_vehicle_damage_restore,"ax",@progbits
	.globl retry_vehicle_damage_restore
	.type retry_vehicle_damage_restore,@function
retry_vehicle_damage_restore:
	cmp byte ptr [rdi + 42], 0
	je .L1a2e9e
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	cmp byte ptr [rdi + 29], 0
	mov rbx, rdi
	jne .L1a2e90
	cmp byte ptr [rbx + 43], 5
	ja .L1a2e90
	test byte ptr [rbx + 1560], 1
	jne .L1a2e90
	mov r12, qword ptr [rip + rewind_history_data]
	mov rdi, rsi
	mov r14, rsi
	call can_vehicle_take_damage_state
	test eax, eax
	je .L1a2e90
	lea r15, [r12 + 1457352]
	mov rdi, r14
	mov rsi, rbx
	lea r13, [rbx + 216]
	mov rdx, r15
	call capture_vehicle_damage_state
	mov eax, dword ptr [rbx + 1564]
	lea rsi, [rbx + 1656]
	mov ecx, 9216
	lea r8, [rbp - 64]
	mov rdx, r15
	mov dword ptr [r12 + 1458700], eax
	add r12, 1458792
	mov rdi, r12
	rep movsb byte ptr es:[rdi], byte ptr [rsi]
	mov rdi, r14
	mov rsi, r13
	xor ecx, ecx
	call compare_vehicle_damage_states
	test eax, eax
	je .L1a2e90
	push 3
	pop rcx
	mov rdi, rbx
	mov rsi, r14
	mov rdx, r15
	call log_damage_restore_result
	inc dword ptr [rip + rewind_int_2f5df8]
	mov al, 60
	inc byte ptr [rbx + 43]
	mov byte ptr [rbx + 29], 1
	mov byte ptr [rbx + 32], al
	mov byte ptr [rbx + 44], al
	xor eax, eax
	mov byte ptr [rbx + 41], al
	and word ptr [rbx + 35], 0
	mov byte ptr [rbx + 37], al
.L1a2e90:
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
.L1a2e9e:
	ret
	.size retry_vehicle_damage_restore, . - retry_vehicle_damage_restore
.endif

// Fills a record with a vehicle's parts, doors, deformation and wheel state.
.ifndef FROM_C_capture_vehicle_damage_state
	.section .text.capture_vehicle_damage_state,"ax",@progbits
	.globl capture_vehicle_damage_state
	.type capture_vehicle_damage_state,@function
capture_vehicle_damage_state:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 184
	mov rax, qword ptr [rip + rewind_history_data]
	mov rbx, rdx
	mov qword ptr [rbp - 96], rsi
	mov r14, rdi
	mov qword ptr [rbp - 88], rax
	call get_component_item_list
	lea rdi, [rbp - 208]
	mov rsi, r14
	mov r12, rax
	mov r15d, edx
	call read_item_component_info
	push 102
	pop rsi
	mov rdi, r14
	call get_entity_component_data
	mov rdi, r14
	mov qword ptr [rbp - 80], rax
	mov qword ptr [rbp - 56], r14
	call get_component_state_pointer
	mov r15d, r15d
	mov qword ptr [rbp - 104], rax
	xor r14d, r14d
	mov ecx, 360
	xor eax, eax
	mov rdi, rbx
	vxorps xmm0, xmm0, xmm0
	mov r13, rbx
	shl r15, 5
	rep stosd dword ptr es:[rdi], eax
	vmovss dword ptr [rbp - 44], xmm0
.L1a2f23:
	cmp r15, r14
	je .L1a2f54
	mov edi, r14d
	and edi, -32
	add rdi, r12
	call get_sane_component_float
	vmovss xmm1, dword ptr [rbp - 44]
	vmovss dword ptr [r13], xmm0
	add r14, 32
	add r13, 4
	vmaxss xmm1, xmm0, xmm1
	vmovss dword ptr [rbp - 44], xmm1
	jmp .L1a2f23
.L1a2f54:
	mov rax, qword ptr [rbp - 192]
	movsxd rdi, dword ptr [rbp - 184]
	mov r13, qword ptr [rbp - 56]
	test rax, rax
	je .L1a2f93
	push 1
	pop rcx
.L1a2f6e:
	cmp rcx, rdi
	jge .L1a2f93
	xor edx, edx
	cmp word ptr [rax + 2*rcx], -1
	mov esi, ecx
	sete dl
	shr esi, 5
	shlx edx, edx, ecx
	inc rcx
	or dword ptr [rbx + 4*rsi + 800], edx
	jmp .L1a2f6e
.L1a2f93:
	push -1
	pop r14
	cmp qword ptr [rbp - 80], 0
	je .L1a301d
	xor r12d, r12d
	xor ecx, ecx
	mov rax, rdi
	mov qword ptr [rbp - 112], rdi
.L1a2faa:
	cmp rcx, rdi
	jge .L1a301d
	mov r13, qword ptr [rbp - 80]
	mov rdx, rax
	shlx r15d, r14d, eax
	mov esi, 296
	mov qword ptr [rbp - 72], rcx
	sub rdx, 32
	not r15d
	mov qword ptr [rbp - 120], rdx
	mov edx, r12d
	cmovge r15d, r14d
	mov rdi, r13
	call read_indexed_component_value
	and eax, r15d
	mov rdi, r13
	mov esi, 312
	mov edx, r12d
	mov dword ptr [rbx + 4*r12 + 832], eax
	call read_indexed_component_value
	mov rcx, qword ptr [rbp - 72]
	and eax, r15d
	mov rdi, qword ptr [rbp - 112]
	mov r13, qword ptr [rbp - 56]
	mov dword ptr [rbx + 4*r12 + 864], eax
	mov rax, qword ptr [rbp - 120]
	inc r12
	add rcx, 32
	jmp .L1a2faa
.L1a301d:
	mov rax, qword ptr [rbp - 88]
	lea rcx, [rbx + 896]
	xor edx, edx
	add rax, 1456328
	push 1
	pop rsi
	push 16
	pop rdi
	push 16
	pop r9
.L1a303a:
	mov r8, qword ptr [rbp - 88]
	mov r8d, dword ptr [r8 + 1456320]
	cmp rdx, r8
	jae .L1a318e
	mov r10, rdx
	shl r10, 4
	movsx r11d, word ptr [rax + r10 + 4]
	mov r8d, dword ptr [rax + r10]
	cmp r8d, dword ptr [r13 + 156]
	lea r15d, [r11 - 256]
	setne r8b
	cmp r15d, 4294967041
	setb r15b
	or r15b, r8b
	jne .L1a3186
	mov r15d, r11d
	shr r15d, 5
	mov r8d, dword ptr [rbx + 4*r15 + 832]
	bt r8d, r11d
	jae .L1a3186
	shlx r8d, esi, r11d
	test dword ptr [rbx + 4*r15 + 864], r8d
	jne .L1a3186
	add r10, rax
	xor r15d, r15d
	xor r13d, r13d
	mov r12d, edi
.L1a30bd:
	cmp r13, 16
	je .L1a30f4
	mov r8, qword ptr [rbp - 96]
	mov r8d, dword ptr [r8 + r15 + 1112]
	cmp r8d, r11d
	jne .L1a30d9
.L1a30d4:
	mov r12d, r13d
	jmp .L1a30eb
.L1a30d9:
	cmp r12d, 16
	jne .L1a30eb
	test r8d, r8d
	jne .L1a30eb
	cmp dword ptr [rcx + r15], 0
	je .L1a30d4
.L1a30eb:
	inc r13
	add r15, 28
	jmp .L1a30bd
.L1a30f4:
	mov r13, qword ptr [rbp - 56]
	cmp r12d, 15
	ja .L1a3186
	mov dword ptr [rbp - 148], r11d
	mov r15d, 513
	mov r8, qword ptr [r10 + 8]
	mov r11d, dword ptr [r8 + 776]
	mov dword ptr [rbp - 144], r11d
	mov r11, r9
	bextr r8d, dword ptr [r8 + 236], r15d
	mov dword ptr [rbp - 140], r8d
	and dword ptr [rbp - 136], 0
.L1a313b:
	and dword ptr [rbp + r11 - 148], 0
	add r11, 4
	cmp r11, 28
	jne .L1a313b
	vmovups xmm0, xmmword ptr [rbp - 148]
	vmovups xmm1, xmmword ptr [rbp - 136]
	mov r8d, r12d
	imul r8, r8, 28
	vmovups xmmword ptr [rcx + r8 + 12], xmm1
	vmovups xmmword ptr [rcx + r8], xmm0
	mov r10, qword ptr [r10 + 8]
	vmovups xmm0, xmmword ptr [r10 + 304]
	vmovups xmmword ptr [rcx + r8 + 12], xmm0
.L1a3186:
	inc rdx
	jmp .L1a303a
.L1a318e:
	push 28
	pop rsi
	mov rdi, r13
	call get_entity_extension
	mov r12, r13
	mov r13, rax
	mov rdi, r12
	call is_ped_aiming_or_armed
	mov dword ptr [rbp - 72], eax
	mov al, byte ptr [r12 + 236]
	mov rdi, r12
	shr al, 7
	movzx r15d, al
	add r15d, r15d
	call get_ped_component_flag
	mov r12d, eax
	mov rdi, r13
	shl r12d, 3
	call is_valid_pointer
	test eax, eax
	je .L1a31e6
	xor eax, eax
	test byte ptr [r13 + 96], 56
	setne al
	shl eax, 4
	jmp .L1a31e8
.L1a31e6:
	xor eax, eax
.L1a31e8:
	mov ecx, dword ptr [rbp - 72]
	mov rdi, qword ptr [rbp - 56]
	or r15d, r12d
	or eax, ecx
	or eax, r15d
	mov dword ptr [rbx + 1344], eax
	test ecx, ecx
	je .L1a3217
	mov eax, 1042
	bextr eax, dword ptr [rdi + 232], eax
	inc eax
	mov dword ptr [rip + rewind_int_2f5dfc], eax
.L1a3217:
	vmovss xmm0, dword ptr [rbp - 44]
	vucomiss xmm0, dword ptr [rip + int_23fc90]
	jb .L1a3258
	lea r12, [rbp - 224]
	mov rsi, r12
	call get_entity_script_handle
	push 2
	pop rdx
	mov edi, NATIVE_IS_ENTITY_ON_FIRE
	mov rsi, r12
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	test al, 1
	je .L1a3258
	or byte ptr [rbx + 1344], 4
.L1a3258:
	mov rax, qword ptr [rbp - 104]
	test rax, rax
	je .L1a3268
	vmovss xmm0, dword ptr [rax + 4]
	jmp .L1a326c
.L1a3268:
	vxorps xmm0, xmm0, xmm0
.L1a326c:
	xor r12d, r12d
	lea r15, [rbp - 176]
	lea r13, [rbp - 60]
	vmovss dword ptr [rbx + 1352], xmm0
.L1a3282:
	cmp r12d, 4
	je .L1a32dc
	mov rdi, qword ptr [rbp - 56]
	mov esi, r12d
	mov rdx, r15
	mov rcx, r13
	call get_vehicle_part_model
	mov eax, dword ptr [rbp - 60]
	mov rcx, qword ptr [rbp - 176]
	mov rdx, rax
.L1a32a7:
	dec rdx
	test eax, eax
	jle .L1a32ce
	mov esi, edx
	xor edi, edi
	cmp word ptr [rcx + 2*rsi], -1
	lea esi, [r14 + rax]
	sete dil
	dec eax
	shlx esi, edi, esi
	or dword ptr [rbx + 1360], esi
	jmp .L1a32a7
.L1a32ce:
	dec eax
	inc r12d
	add r14d, 8
	mov dword ptr [rbp - 60], eax
	jmp .L1a3282
.L1a32dc:
	mov r14, qword ptr [rbp - 56]
	lea r12, [rbp - 176]
	mov rdi, r12
	mov rsi, r14
	call get_vehicle_deformation_layout
	mov eax, dword ptr [r12 + 16]
	xor esi, esi
	mov dword ptr [rbx + 1364], eax
	lea edx, [rax + 31]
	mov rcx, qword ptr [r12]
	shr edx, 5
	push -1
	pop rdi
.L1a330c:
	cmp rdx, rsi
	je .L1a3346
	mov r8d, eax
	mov r9, qword ptr [rbp - 96]
	sub rax, 32
	shlx r8d, edi, r8d
	not r8d
	cmovae r8d, edi
	and r8d, dword ptr [rcx + 4*rsi]
	mov r9d, dword ptr [r9 + 4*rsi + 152]
	andn r8d, r9d, r8d
	mov dword ptr [rbx + 4*rsi + 1368], r8d
	inc rsi
	jmp .L1a330c
.L1a3346:
	xor r15d, r15d
.L1a3349:
	cmp r15d, 4
	je .L1a3377
	mov rdi, r14
	mov esi, r15d
	call get_vehicle_wheel_damage
	xor eax, eax
	vucomiss xmm0, dword ptr [rip + int_2403e8]
	seta al
	shlx eax, eax, r15d
	inc r15d
	or dword ptr [rbx + 1356], eax
	jmp .L1a3349
.L1a3377:
	xor r15d, r15d
.L1a337a:
	cmp r15, 6
	je .L1a33a0
	mov rdi, r14
	mov esi, r15d
	call get_vehicle_wheel_data
	mov rdi, rax
	call get_wheel_health_byte
	mov byte ptr [rbx + r15 + 1432], al
	inc r15
	jmp .L1a337a
.L1a33a0:
	add rsp, 184
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size capture_vehicle_damage_state, . - capture_vehicle_damage_state
.endif

// Returns a code for how the current damage differs from a recorded one.
.ifndef FROM_C_compare_vehicle_damage_states
	.section .text.compare_vehicle_damage_states,"ax",@progbits
	.globl compare_vehicle_damage_states
	.type compare_vehicle_damage_states,@function
compare_vehicle_damage_states:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 136
	mov rbx, r8
	mov dword ptr [rbp - 80], ecx
	mov r14, rdx
	mov r15, rsi
	mov r12, rdi
	call get_component_item_list
	lea rdi, [rbp - 120]
	mov rsi, r12
	mov qword ptr [rbp - 88], rax
	mov r13d, edx
	call read_item_component_info
	mov eax, dword ptr [r15 + 1344]
	andn eax, eax, dword ptr [r14 + 1344]
	vxorps xmm0, xmm0, xmm0
	vmovups xmmword ptr [rbx], xmm0
	test al, 3
	je .L1a3418
	and eax, 1
	push 2
	pop r12
	sub r12d, eax
	jmp .L1a3700
.L1a3418:
	cmp qword ptr [rbp - 104], 0
	mov rsi, r14
	mov dword ptr [rbp - 72], r13d
	mov qword ptr [rbp - 64], r12
	mov qword ptr [rbp - 48], rbx
	mov qword ptr [rbp - 56], r14
	je .L1a348a
	mov r12d, dword ptr [rbp - 96]
	push 1
	pop rbx
	push 112
	pop r13
.L1a343d:
	cmp ebx, r12d
	jge .L1a348a
	mov r14d, ebx
	shr r14d, 5
	lea eax, [4*r14]
	mov ecx, dword ptr [r15 + rax + 800]
	andn eax, ecx, dword ptr [rsi + rax + 800]
	bt eax, ebx
	jb .L1a3506
	mov rdi, r15
	mov edx, ebx
	call has_new_vehicle_damage
	test eax, eax
	jne .L1a3521
	mov rsi, qword ptr [rbp - 56]
	inc ebx
	add r13d, 112
	jmp .L1a343d
.L1a348a:
	mov eax, dword ptr [r15 + 1360]
	andn eax, eax, dword ptr [rsi + 1360]
	je .L1a34ad
	mov rcx, qword ptr [rbp - 48]
	tzcnt eax, eax
	mov dword ptr [rcx], eax
	push 8
	jmp .L1a36fe
.L1a34ad:
	mov eax, dword ptr [rsi + 1364]
	xor r13d, r13d
	push 5
	pop rbx
	push 1
	pop rcx
	mov r9d, dword ptr [rbp - 72]
.L1a34c0:
	cmp eax, r13d
	je .L1a3559
	cmp eax, dword ptr [r15 + 1364]
	jne .L1a3559
	mov edx, r13d
	shlx edi, ecx, r13d
	shr edx, 5
	shl edx, 2
	and edi, dword ptr [rsi + rdx + 1368]
	mov r8d, dword ptr [r15 + rdx + 1368]
	andn edx, r8d, edi
	jne .L1a36b4
	inc r13d
	add ebx, 6
	jmp .L1a34c0
.L1a3506:
	mov rdx, qword ptr [rbp - 48]
	mov ecx, r13d
	mov dword ptr [rdx], ebx
	mov rax, qword ptr [rbp - 112]
	mov eax, dword ptr [rax + rcx + 8]
	mov dword ptr [rdx + 4], eax
	push 3
	jmp .L1a36fe
.L1a3521:
	push 1
	pop rax
	mov rsi, qword ptr [rbp - 48]
	mov edx, r13d
	shlx eax, eax, ebx
	mov dword ptr [rsi], ebx
	mov rcx, qword ptr [rbp - 112]
	mov ecx, dword ptr [rcx + rdx + 8]
	mov rdx, qword ptr [rbp - 56]
	mov dword ptr [rsi + 4], ecx
	and eax, dword ptr [rdx + 4*r14 + 864]
	cmp eax, 1
	push 5
	pop r12
	sbb r12d, 0
	jmp .L1a3700
.L1a3559:
	mov eax, r9d
	xor r12d, r12d
	xor edi, edi
	mov rbx, r15
	mov r13, rsi
	shl rax, 5
	mov qword ptr [rbp - 72], rax
.L1a356f:
	cmp qword ptr [rbp - 72], r12
	je .L1a363d
	vmovss xmm3, dword ptr [rbx]
	vmovss xmm0, dword ptr [r13]
	mov eax, 3212692547
	vaddss xmm1, xmm3, dword ptr [rip + int_2403c8]
	vucomiss xmm0, xmm1
	jbe .L1a35c3
	mov r14d, edi
	mov edi, r12d
	vmovss dword ptr [rbp - 64], xmm0
	vmovss dword ptr [rbp - 76], xmm3
	and edi, -32
	add rdi, qword ptr [rbp - 88]
	call get_item_definition_hash
	vmovss xmm3, dword ptr [rbp - 76]
	vmovss xmm0, dword ptr [rbp - 64]
	mov rsi, qword ptr [rbp - 56]
	mov edi, r14d
.L1a35c3:
	mov ecx, dword ptr [rsi + 1344]
	and ecx, dword ptr [r15 + 1344]
	test cl, 4
	je .L1a35e9
	cmp eax, 3326587104
	sete dl
	cmp eax, 442200780
	sete cl
	or cl, dl
	jmp .L1a35eb
.L1a35e9:
	xor ecx, ecx
.L1a35eb:
	cmp eax, 3212692547
	je .L1a362a
	test cl, cl
	jne .L1a362a
	vmovss xmm1, dword ptr [rip + int_2403e8]
	vsubss xmm2, xmm0, xmm3
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x61,0xa9,0x0d,0xc1,0xc9,0x09,0x00
.else
	.byte 0xc4,0xe2,0x61,0xa9,0x0d,0x06,0xca,0x09,0x00
.endif
	vucomiss xmm2, xmm1
	ja .L1a3687
	mov r14d, edi
	mov edi, eax
	vmovaps xmm1, xmm3
	call does_health_need_restore
	mov rsi, qword ptr [rbp - 56]
	mov edi, r14d
	test eax, eax
	jne .L1a3687
.L1a362a:
	add r13, 4
	add rbx, 4
	inc edi
	add r12, 32
	jmp .L1a356f
.L1a363d:
	xor r12d, r12d
	cmp dword ptr [rbp - 80], 0
	je .L1a3700
	mov eax, 1440
	add rsi, rax
	add r15, rax
	mov rdi, rsi
	mov rsi, r15
	call get_max_sample_difference
	vcvtsi2ss xmm0, xmm15, eax
	vmulss xmm0, xmm0, dword ptr [rip + int_240038]
	vucomiss xmm0, dword ptr [rip + int_23fd18]
	jbe .L1a3700
	mov rax, qword ptr [rbp - 48]
	vmovss dword ptr [rax + 8], xmm0
	push 7
	jmp .L1a36fe
.L1a3687:
	mov r14, qword ptr [rbp - 48]
	and r12d, -32
	mov dword ptr [r14], edi
	mov rdi, qword ptr [rbp - 88]
	add rdi, r12
	call read_uint_safely
	mov dword ptr [r14 + 4], eax
	mov eax, dword ptr [r13]
	mov dword ptr [r14 + 8], eax
	mov eax, dword ptr [rbx]
	mov dword ptr [r14 + 12], eax
	push 6
	jmp .L1a36fe
.L1a36b4:
	mov r15, qword ptr [rbp - 64]
	mov rax, qword ptr [rbp - 48]
	lea r14, [rbp - 168]
	mov rdi, r14
	mov rsi, r15
	mov dword ptr [rax], r13d
	call get_vehicle_deformation_layout
	xor eax, eax
	cmp r13d, dword ptr [r14 + 16]
	jae .L1a36f5
	lea r14, [rbp - 144]
	mov rsi, r15
	mov rdi, r14
	call get_vehicle_deformation_layout
	mov rax, qword ptr [r14 + 8]
	mov ecx, ebx
	movzx eax, byte ptr [rax + rcx]
.L1a36f5:
	mov rcx, qword ptr [rbp - 48]
	mov dword ptr [rcx + 4], eax
	push 9
.L1a36fe:
	pop r12
.L1a3700:
	mov eax, r12d
	add rsp, 136
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size compare_vehicle_damage_states, . - compare_vehicle_damage_states
.endif

// Writes the comparison result into a 16 entry diagnostic ring.
.ifndef FROM_C_log_damage_restore_result
	.section .text.log_damage_restore_result,"ax",@progbits
	.globl log_damage_restore_result
	.type log_damage_restore_result,@function
log_damage_restore_result:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 40
	mov rax, rsi
	mov ebx, ecx
	mov r14, rdi
	lea rsi, [rdi + 216]
	push 1
	pop rcx
	lea r15, [rbp - 64]
	mov rdi, rax
	mov r8, r15
	call compare_vehicle_damage_states
	sub r14, qword ptr [rip + rewind_history_data]
	mov ecx, eax
	mov esi, 10872
	shl ecx, 8
	or ecx, ebx
	mov rax, r14
	cqo
	idiv rsi
	vmovaps xmm0, xmmword ptr [r15]
	shl eax, 16
	or eax, ecx
	lea rcx, [rip + rewind_data_2f5e00]
	mov dword ptr [rbp - 48], eax
	vmovups xmmword ptr [rbp - 44], xmm0
	mov eax, dword ptr [GAME_EB99614]
	mov dword ptr [rbp - 28], eax
	xor eax, eax
.L1a3783:
	cmp rax, 24
	je .L1a37a6
	mov edx, dword ptr [rbp + rax - 48]
	mov esi, dword ptr [rip + rewind_int_2f5f80]
	and esi, 15
	imul rsi, rsi, 24
	add rsi, rax
	add rax, 4
	mov dword ptr [rcx + rsi], edx
	jmp .L1a3783
.L1a37a6:
	inc dword ptr [rip + rewind_int_2f5f80]
	add rsp, 40
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size log_damage_restore_result, . - log_damage_restore_result
.endif

// Checks whether a part is broken now but was not in the record.
.ifndef FROM_C_has_new_vehicle_damage
	.section .text.has_new_vehicle_damage,"ax",@progbits
	.globl has_new_vehicle_damage
	.type has_new_vehicle_damage,@function
has_new_vehicle_damage:
	mov r8d, edx
	xor eax, eax
	shr r8d, 5
	mov ecx, dword ptr [rdi + 4*r8 + 800]
	bt ecx, edx
	jae .L1a39f8
.L1a39f7:
	ret
.L1a39f8:
	mov ecx, 1
	shlx r9d, ecx, edx
	test dword ptr [rsi + 4*r8 + 800], r9d
	jne .L1a39f7
	mov r10d, dword ptr [rsi + 4*r8 + 864]
	mov r11d, dword ptr [rsi + 4*r8 + 832]
	or r11d, r10d
	test r11d, r9d
	je .L1a39f7
	mov eax, dword ptr [rdi + 4*r8 + 864]
	mov r8d, dword ptr [rdi + 4*r8 + 832]
	or r8d, eax
	test r8d, r9d
	je .L1a3aee
	andn r8d, eax, r9d
	mov eax, ecx
	test r8d, r10d
	jne .L1a39f7
	push r15
	push r14
	push rbx
	vbroadcastss xmm0, dword ptr [rip + int_240984]
	vmovss xmm1, dword ptr [rip + int_240864]
	mov eax, 896
	mov r8d, 908
	xor r9d, r9d
	lea rcx, [rdi + rax]
	add rax, rsi
	add rdi, r8
	add rsi, r8
	xor r8d, r8d
.L1a3a80:
	cmp r9d, 256
	je .L1a3af1
	mov r14d, r9d
	mov ebx, r9d
	mov r10, r8
	xor r15d, r15d
	shr r10, 4
	shr ebx, 4
	and r14d, 15
	imul r11, r14, 28
	imul r10, r10, 28
	imul rbx, rbx, 28
	imul r14, r14, 28
	add r10, rdi
	add r11, rsi
	add rbx, rcx
	add r14, rax
.L1a3abc:
	cmp r15, 3
	je .L1a3ae6
	cmp dword ptr [rbx], edx
	jne .L1a3ae6
	cmp dword ptr [r14], edx
	jne .L1a3ae6
	vmovss xmm2, dword ptr [r10 + 4*r15]
	vsubss xmm2, xmm2, dword ptr [r11 + 4*r15]
	inc r15
	vandps xmm2, xmm2, xmm0
	vucomiss xmm2, xmm1
	jbe .L1a3abc
	jmp .L1a3af1
.L1a3ae6:
	inc r9d
	inc r8
	jmp .L1a3a80
.L1a3aee:
	mov eax, ecx
	ret
.L1a3af1:
	xor eax, eax
	cmp r9d, 256
	setb al
	pop rbx
	pop r14
	pop r15
	ret
	.size has_new_vehicle_damage, . - has_new_vehicle_damage
.endif

// Compares a current and recorded value by field type to decide if restoring is needed.
.ifndef FROM_C_does_health_need_restore
	.section .text.does_health_need_restore,"ax",@progbits
	.globl does_health_need_restore
	.type does_health_need_restore,@function
does_health_need_restore:
	xor eax, eax
	test edi, edi
	je .L1a3bd8
	vaddss xmm2, xmm1, dword ptr [rip + int_2403c8]
	vucomiss xmm0, xmm2
	jbe .L1a3bd8
	xor eax, eax
	cmp edi, 2243836350
	je .L1a3bd8
	cmp edi, 2277806379
	je .L1a3b7d
	cmp edi, 2831909681
	je .L1a3bb3
	cmp edi, 3212692547
	je .L1a3bd8
	cmp edi, 3326587104
	je .L1a3bd8
	cmp edi, 1970334199
	je .L1a3bd8
	cmp edi, 3873309071
	je .L1a3bd8
	cmp edi, 442200780
	je .L1a3bd8
	cmp edi, 1754789315
	je .L1a3bb3
	cmp edi, 3712544606
	jne .L1a3bc0
.L1a3b7d:
	vucomiss xmm0, dword ptr [rip + int_2402d4]
	jb .L1a3b97
	vmovss xmm2, dword ptr [rip + int_2402d4]
	mov al, 1
	vucomiss xmm2, xmm1
	ja .L1a3bd8
.L1a3b97:
	vmovss xmm2, dword ptr [rip + int_240a00]
	vcmpltss xmm1, xmm1, xmm2
	vcmpless xmm0, xmm2, xmm0
	vandps xmm0, xmm0, xmm1
	vmovd eax, xmm0
	jmp .L1a3bd8
.L1a3bb3:
	vxorps xmm0, xmm0, xmm0
	vucomiss xmm1, xmm0
	setbe al
	jmp .L1a3bd8
.L1a3bc0:
	vmovss xmm2, dword ptr [rip + int_240aec]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0x71,0xa9,0x15,0x3f,0xc1,0x09,0x00
.else
	.byte 0xc4,0xe2,0x71,0xa9,0x15,0x88,0xc1,0x09,0x00
.endif
	vucomiss xmm0, xmm2
	seta al
.L1a3bd8:
	movzx eax, al
	and eax, 1
	ret
	.size does_health_need_restore, . - does_health_need_restore
.endif

// Returns the largest difference between two arrays of 4608 words.
.ifndef FROM_C_get_max_sample_difference
	.section .text.get_max_sample_difference,"ax",@progbits
	.globl get_max_sample_difference
	.type get_max_sample_difference,@function
get_max_sample_difference:
	xor eax, eax
	xor ecx, ecx
.L1a3be3:
	cmp rcx, 4608
	je .L1a3c10
	movsx edx, word ptr [rdi + 2*rcx]
	movsx r8d, word ptr [rsi + 2*rcx]
	mov r9d, edx
	sub r9d, r8d
	sub r8d, edx
	cmovl r8d, r9d
	movzx edx, r8w
	cmp edx, eax
	cmova eax, edx
	inc rcx
	jmp .L1a3be3
.L1a3c10:
	ret
	.size get_max_sample_difference, . - get_max_sample_difference
.endif

// Checks for a marked history entry of the entity within the last second.
.ifndef FROM_C_has_recent_history_entry
	.section .text.has_recent_history_entry,"ax",@progbits
	.globl has_recent_history_entry
	.type has_recent_history_entry,@function
has_recent_history_entry:
	push rbx
	mov rcx, qword ptr [rip + rewind_history_data]
	mov r10d, 1000000
	mov r9d, 1
	mov edx, dword ptr [rcx + 1456300]
	lea r8, [rcx + 347904]
	dec edx
.L1a3c34:
	xor eax, eax
	cmp edx, -1
	je .L1a3c76
	mov r11d, dword ptr [rcx + 1456296]
	add r11d, edx
	and r11d, 2047
	imul r11, r11, 24
	mov rbx, qword ptr [r8 + r11]
	add rbx, r10
	cmp rbx, rsi
	jb .L1a3c76
	add r11, r8
	mov eax, dword ptr [r11 + 8]
	cmp eax, dword ptr [rdi + 16]
	jne .L1a3c6f
	cmp byte ptr [r11 + 19], 0
	jne .L1a3c73
.L1a3c6f:
	dec edx
	jmp .L1a3c34
.L1a3c73:
	mov eax, r9d
.L1a3c76:
	pop rbx
	ret
	.size has_recent_history_entry, . - has_recent_history_entry
.endif

// Copies the deformation offsets into the record as words.
.ifndef FROM_C_capture_vehicle_deformation
	.section .text.capture_vehicle_deformation,"ax",@progbits
	.globl capture_vehicle_deformation
	.type capture_vehicle_deformation,@function
capture_vehicle_deformation:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 72
	lea rbx, [rsi + 1440]
	mov r14, rdi
	mov ecx, 2304
	xor eax, eax
	mov r15, rsi
	mov rdi, rbx
	rep stosd dword ptr es:[rdi], eax
	and dword ptr [rsi + 1348], 0
	push 1
	pop rdi
	call lock_fragment_manager
	lea r12, [rbp - 112]
	mov rdi, r14
	mov rsi, r12
	call get_vehicle_deformation_vertices
	test eax, eax
	mov rax, qword ptr [r12 + 24]
	setne cl
	test rax, rax
	setne dl
	and dl, cl
	cmp dl, 1
	jne .L1a3e03
	cmp dword ptr [rax + 244], 0
	je .L1a3e03
	lea rcx, [rbp - 112]
	xor r12d, r12d
	mov eax, dword ptr [rcx + 48]
	mov dword ptr [r15 + 1348], eax
	xor r15d, r15d
	mov eax, dword ptr [rcx + 40]
	mov r13, qword ptr [rcx + 8]
	mov r14, qword ptr [rcx + 16]
	mov dword ptr [rbp - 44], eax
.L1a3d0a:
	cmp r15d, dword ptr [rbp - 44]
	je .L1a3e03
	lea rdi, [rbp - 112]
	mov esi, r15d
	lea rdx, [rbp - 52]
	lea rcx, [rbp - 48]
	call get_deform_part_info
	vmovss xmm8, dword ptr [rip + int_24008c]
	vbroadcastss xmm7, dword ptr [rip + int_240138]
	vbroadcastss xmm6, dword ptr [rip + int_24022c]
	vmovss xmm4, dword ptr [rip + int_24008c]
	vmovss xmm3, dword ptr [rip + int_24038c]
	vmovss xmm2, dword ptr [rip + int_2406fc]
	test eax, eax
	mov eax, dword ptr [rbp - 48]
	mov edi, dword ptr [rbp - 52]
	mov ecx, 0
	vxorps xmm5, xmm5, xmm5
	lea esi, [r12 + 2*r12]
	cmove ecx, eax
	lea edx, [rcx + rdi]
	lea r8d, [rcx + 2*rcx]
	lea edi, [rdi + 2*rdi]
	shl edx, 2
	add edi, r8d
.L1a3d82:
	cmp rcx, rax
	jae .L1a3dfb
	mov r8d, edx
	xor r9d, r9d
	lea r8, [r14 + 4*r8]
.L1a3d91:
	cmp r9, 3
	je .L1a3de8
	vmovss xmm0, dword ptr [r8 + 4*r9]
	lea r10d, [rdi + r9]
	vmovaps xmm1, xmm3
	vsubss xmm0, xmm0, dword ptr [r13 + 4*r10]
	vmulss xmm0, xmm0, xmm2
	vucomiss xmm0, xmm3
	ja .L1a3dd6
	vucomiss xmm0, xmm4
	jbe .L1a3dcd
	vcmpltss xmm1, xmm0, xmm5
	vblendvps xmm1, xmm7, xmm6, xmm1
	vaddss xmm1, xmm0, xmm1
	jmp .L1a3dd6
.L1a3dcd:
	vcmpordss xmm0, xmm0, xmm0
	vandps xmm1, xmm8, xmm0
.L1a3dd6:
	vcvttss2si r10d, xmm1
	lea r11d, [rsi + r9]
	inc r9
	mov word ptr [rbx + 2*r11], r10w
	jmp .L1a3d91
.L1a3de8:
	inc rcx
	inc r12d
	add edx, 4
	add rsi, 3
	add rdi, 3
	jmp .L1a3d82
.L1a3dfb:
	inc r15d
	jmp .L1a3d0a
.L1a3e03:
	xor edi, edi
	add rsp, 72
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp lock_fragment_manager
	.size capture_vehicle_deformation, . - capture_vehicle_deformation
.endif

// Checks for broken parts with two particular ids.
.ifndef FROM_C_has_broken_listed_parts
	.section .text.has_broken_listed_parts,"ax",@progbits
	.globl has_broken_listed_parts
	.type has_broken_listed_parts,@function
has_broken_listed_parts:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 32
	lea r14, [rbp - 48]
	mov rbx, rsi
	mov rsi, rdi
	mov rdi, r14
	call read_item_component_info
	mov rax, qword ptr [r14 + 8]
	movsxd rcx, dword ptr [r14 + 24]
	add rax, 120
	push 1
	pop rdx
.L1a3e44:
	cmp rdx, rcx
	jge .L1a3e75
	mov esi, edx
	shr esi, 5
	mov esi, dword ptr [rbx + 4*rsi + 800]
	bt esi, edx
	jae .L1a3e6c
	mov esi, dword ptr [rax]
	cmp esi, 65266962
	je .L1a3e75
	cmp esi, 1450904131
	je .L1a3e75
.L1a3e6c:
	inc rdx
	add rax, 112
	jmp .L1a3e44
.L1a3e75:
	xor eax, eax
	cmp rdx, rcx
	setl al
	add rsp, 32
	pop rbx
	pop r14
	pop rbp
	ret
	.size has_broken_listed_parts, . - has_broken_listed_parts
.endif

// Logs the final result, counts it and marks the record done.
.ifndef FROM_C_abandon_damage_restore
	.section .text.abandon_damage_restore,"ax",@progbits
	.globl abandon_damage_restore
	.type abandon_damage_restore,@function
abandon_damage_restore:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	push 2
	pop rcx
	call log_damage_restore_result
	inc dword ptr [rip + rewind_int_2f5f84]
	mov byte ptr [rbx + 42], 0
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size abandon_damage_restore, . - abandon_damage_restore
.endif

// Clears broken bits of parts that were intact in the record.
.ifndef FROM_C_reattach_vehicle_parts
	.section .text.reattach_vehicle_parts,"ax",@progbits
	.globl reattach_vehicle_parts
	.type reattach_vehicle_parts,@function
reattach_vehicle_parts:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 56
	lea r13, [rbp - 88]
	mov qword ptr [rbp - 64], rdi
	mov dword ptr [rbp - 44], r8d
	mov r14, rcx
	mov r15, rdx
	mov rdi, r13
	call get_vehicle_deformation_layout
	mov rcx, qword ptr [r13]
	mov eax, dword ptr [r13 + 16]
	mov rdx, qword ptr [r13 + 8]
	mov qword ptr [rbp - 56], rcx
	push 5
	pop rsi
	xor edi, edi
	push 1
	pop r8
.L1a3f64:
	cmp rax, rdi
	je .L1a4088
	cmp eax, dword ptr [r14 + 1364]
	jne .L1a4088
	cmp eax, dword ptr [r15 + 1364]
	jne .L1a4088
	mov r10d, edi
	shlx r9d, r8d, edi
	shr r10d, 5
	mov r11d, r10d
	shl r11d, 2
	mov r12d, dword ptr [r15 + r11 + 1368]
	mov ecx, dword ptr [r14 + r11 + 1368]
	lea r11d, [rsi - 5]
	movsx r13d, word ptr [rdx + r11 + 2]
	mov r11d, esi
	and r12d, r9d
	bt ecx, edi
	lea ebx, [r13 - 1]
	jae .L1a402f
	test r12d, r12d
	jne .L1a402f
	mov r12b, byte ptr [rdx + r11]
	cmp r12b, 2
	jb .L1a3ffb
	cmp dword ptr [rbp - 44], 0
	je .L1a407d
	cmp bx, 254
	ja .L1a3ffb
	mov ecx, r13d
	shr ecx, 5
	mov ecx, dword ptr [r14 + 4*rcx + 800]
	bt ecx, r13d
	jb .L1a407d
.L1a3ffb:
	mov rbx, qword ptr [rbp - 56]
	lea ecx, [4*r10]
	not r9d
	lock
	and dword ptr [rbx + rcx], r9d
	mov byte ptr [rdx + r11], 0
	and dword ptr [r14 + rcx + 1368], r9d
	inc dword ptr [rip + rewind_int_2f5f94]
	cmp r12b, 2
	sbb dword ptr [rip + rewind_int_2f5f98], -1
	jmp .L1a407d
.L1a402f:
	test ecx, r9d
	jne .L1a407d
	test r12d, r12d
	je .L1a407d
	mov rcx, qword ptr [rbp - 64]
	test dword ptr [rcx + 4*r10 + 88], r9d
	je .L1a407d
	cmp bx, 254
	ja .L1a405f
	mov ecx, r13d
	shr ecx, 5
	mov ecx, dword ptr [r15 + 4*rcx + 800]
	bt ecx, r13d
	jb .L1a407d
.L1a405f:
	mov rbx, qword ptr [rbp - 56]
	lea ecx, [4*r10]
	lock
	or dword ptr [rbx + rcx], r9d
	or byte ptr [rdx + r11], 1
	or dword ptr [r14 + rcx + 1368], r9d
.L1a407d:
	inc rdi
	add esi, 6
	jmp .L1a3f64
.L1a4088:
	add rsp, 56
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size reattach_vehicle_parts, . - reattach_vehicle_parts
.endif

// Checks whether a damage record contains anything at all.
.ifndef FROM_C_has_any_recorded_damage
	.section .text.has_any_recorded_damage,"ax",@progbits
	.globl has_any_recorded_damage
	.type has_any_recorded_damage,@function
has_any_recorded_damage:
	mov ecx, dword ptr [rdi + 1344]
	and ecx, 3
	push -8
	pop rax
.L1a43a1:
	test rax, rax
	je .L1a43c2
	mov edx, dword ptr [rdi + 4*rax + 832]
	or edx, dword ptr [rdi + 4*rax + 864]
	or edx, dword ptr [rdi + 4*rax + 896]
	inc rax
	or ecx, edx
	jmp .L1a43a1
.L1a43c2:
	vmovss xmm0, dword ptr [rip + int_2403c8]
	xor eax, eax
.L1a43cc:
	test ecx, ecx
	jne .L1a43eb
	cmp rax, 200
	jae .L1a43eb
	vmovss xmm1, dword ptr [rdi + 4*rax]
	xor ecx, ecx
	vucomiss xmm1, xmm0
	seta cl
	inc rax
	jmp .L1a43cc
.L1a43eb:
	xor eax, eax
.L1a43ed:
	test ecx, ecx
	jne .L1a4412
	cmp rax, 4608
	jae .L1a4412
	movzx edx, word ptr [rdi + 2*rax + 1440]
	xor ecx, ecx
	add edx, -5
	cmp dx, -9
	setb cl
	inc rax
	jmp .L1a43ed
.L1a4412:
	xor eax, eax
	test ecx, ecx
	setne al
	ret
	.size has_any_recorded_damage, . - has_any_recorded_damage
.endif

// Unsure: calls a native with a position, type and strength and counts it.
.ifndef FROM_C_apply_vehicle_impact
	.section .text.apply_vehicle_impact,"ax",@progbits
	.globl apply_vehicle_impact
	.type apply_vehicle_impact,@function
apply_vehicle_impact:
	push rbp
	mov rbp, rsp
	sub rsp, 80
	vmovups xmm1, xmmword ptr [rdi]
	lea rax, [rbp - 80]
	mov ecx, esi
	vmovaps xmmword ptr [rax], xmm1
	mov qword ptr [rax + 16], rcx
	vmovd ecx, xmm0
	vpxor xmm0, xmm0, xmm0
	mov qword ptr [rax + 24], rcx
	vmovdqu ymmword ptr [rax + 32], ymm0
	and qword ptr [rax + 64], 0
	push 9
	pop rdx
	mov edi, GAME_4EF2F30
	mov rsi, rax
	vzeroupper
	call call_native_no_result_buffer
	inc dword ptr [rip + rewind_int_2f5fa8]
	add rsp, 80
	pop rbp
	ret
	.size apply_vehicle_impact, . - apply_vehicle_impact
.endif

// Appends a changed block of data to the history ring with its time.
.ifndef FROM_C_store_history_snapshot
	.section .text.store_history_snapshot,"ax",@progbits
	.globl store_history_snapshot
	.type store_history_snapshot,@function
store_history_snapshot:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 72
	movsxd rax, edi
	mov r12, qword ptr [rip + rewind_history_data]
	mov ebx, edx
	mov edx, edx
	mov qword ptr [rbp - 64], rcx
	mov r13d, esi
	xor r10d, r10d
	mov dword ptr [rbp - 48], r8d
	mov dword ptr [rbp - 44], edi
	imul rax, rax, 10872
	neg rdx
	mov qword ptr [rbp - 104], rdx
	lea rcx, [r12 + rax]
	lea r11, [r12 + rax + 216]
	mov qword ptr [rbp - 56], rcx
.L1a455e:
	mov eax, r13d
	xor r8d, r8d
	lea rdi, [rdx + rax]
	lea rcx, [r11 + 4*rax]
	lea rsi, [r12 + 4*rax]
	mov edx, r13d
.L1a4573:
	cmp edx, ebx
	jae .L1a4620
	mov r14d, edx
	mov r13, r8
.L1a4581:
	mov r9, rdi
	add r9, r13
	je .L1a459c
	mov r9d, dword ptr [rcx + 4*r13]
	cmp r9d, dword ptr [rsi + 4*r13 + 1457352]
	je .L1a45a1
	inc r13
	jmp .L1a4581
.L1a459c:
	mov r13d, ebx
	jmp .L1a45a4
.L1a45a1:
	add r13d, eax
.L1a45a4:
	mov r15d, r13d
	sub r15d, edx
	jne .L1a45b3
	inc edx
	inc r8
	jmp .L1a4573
.L1a45b3:
	mov eax, r15d
	mov ecx, r10d
	lea rsi, [r12 + 1445632]
	mov qword ptr [rbp - 96], r10
	mov qword ptr [rbp - 88], r11
	shl eax, 16
	lea rdi, [rsi + 4*rcx + 4]
	lea rsi, [r11 + 4*r14]
	or eax, edx
	lea edx, [4*r15]
	mov qword ptr [rbp - 72], rsi
	mov dword ptr [rdi - 4], eax
	mov qword ptr [rbp - 80], rdx
.if GAME_VERSION == 1002
	.byte 0x67,0xe8,0x47,0xba,0xe5,0xff
.else
	.byte 0x67,0xe8,0x10,0xb6,0xe5,0xff
.endif
	mov rdi, qword ptr [rbp - 72]
	mov rdx, qword ptr [rbp - 80]
	lea rax, [r12 + 1457352]
	lea rsi, [rax + 4*r14]
.if GAME_VERSION == 1002
	.byte 0x67,0xe8,0x2d,0xba,0xe5,0xff
.else
	.byte 0x67,0xe8,0xf6,0xb5,0xe5,0xff
.endif
	mov r10, qword ptr [rbp - 96]
	mov r11, qword ptr [rbp - 88]
	mov rdx, qword ptr [rbp - 104]
	lea r10d, [r10 + r15 + 1]
	jmp .L1a455e
.L1a4620:
	test r10d, r10d
	je .L1a46d6
	mov edi, r10d
	mov r14, r10
	call reserve_ring_bytes
	mov ebx, eax
	mov eax, eax
	lea edx, [4*r14]
	lea rsi, [r12 + 1445632]
	lea rdi, [r12 + 4*rax + 397056]
.if GAME_VERSION == 1002
	.byte 0x67,0xe8,0xe1,0xb9,0xe5,0xff
.else
	.byte 0x67,0xe8,0xaa,0xb5,0xe5,0xff
.endif
	lea eax, [rbx + r14]
	mov rdx, qword ptr [rbp - 64]
	mov dword ptr [r12 + 1456304], eax
	mov eax, dword ptr [r12 + 1456300]
	lea ecx, [rax + 1]
	mov dword ptr [r12 + 1456300], ecx
	mov rcx, qword ptr [rbp - 56]
	add eax, dword ptr [r12 + 1456296]
	mov ecx, dword ptr [rcx + 16]
	and eax, 2047
	imul rax, rax, 24
	mov qword ptr [r12 + rax + 347904], rdx
	mov dword ptr [r12 + rax + 347912], ecx
	mov ecx, dword ptr [rbp - 44]
	mov dword ptr [r12 + rax + 347916], ebx
	mov word ptr [r12 + rax + 347920], r14w
	mov byte ptr [r12 + rax + 347922], cl
	mov ecx, dword ptr [rbp - 48]
	mov byte ptr [r12 + rax + 347923], cl
	and dword ptr [r12 + rax + 347924], 0
	push 1
	pop rax
	jmp .L1a46d8
.L1a46d6:
	xor eax, eax
.L1a46d8:
	add rsp, 72
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size store_history_snapshot, . - store_history_snapshot
.endif

// Compares three id words of two pose records.
.ifndef FROM_C_is_same_pose_source
	.section .text.is_same_pose_source,"ax",@progbits
	.globl is_same_pose_source
	.type is_same_pose_source,@function
is_same_pose_source:
	xor eax, eax
	mov ecx, dword ptr [rdi + 32]
	cmp ecx, dword ptr [rsi + 32]
	jne .L1a4704
	mov ecx, dword ptr [rdi + 36]
	cmp ecx, dword ptr [rsi + 36]
	jne .L1a4704
	mov ecx, dword ptr [rdi + 40]
	xor eax, eax
	cmp ecx, dword ptr [rsi + 40]
	sete al
.L1a4704:
	ret
	.size is_same_pose_source, . - is_same_pose_source
.endif

// Compares position and packed rotation within small tolerances.
.ifndef FROM_C_is_pose_nearly_equal
	.section .text.is_pose_nearly_equal,"ax",@progbits
	.globl is_pose_nearly_equal
	.type is_pose_nearly_equal,@function
is_pose_nearly_equal:
	xor ecx, ecx
	push 1
	pop rdx
	vbroadcastss xmm0, dword ptr [rip + int_240984]
	vmovss xmm1, dword ptr [rip + int_2407f0]
.L1a471b:
	cmp rcx, 8
	je .L1a476c
	movsx r9d, word ptr [rdi + rcx + 20]
	movsx r8d, word ptr [rsi + rcx + 20]
	xor eax, eax
	mov r10d, r9d
	sub r10d, r8d
	cmp r10d, 140
	jg .L1a476e
	sub r8d, r9d
	cmp r8d, 140
	jg .L1a476e
	cmp rcx, 6
	je .L1a4766
	vmovss xmm2, dword ptr [rdi + 2*rcx + 8]
	vsubss xmm2, xmm2, dword ptr [rsi + 2*rcx + 8]
	vandps xmm2, xmm2, xmm0
	vucomiss xmm1, xmm2
	jbe .L1a476e
.L1a4766:
	add rcx, 2
	jmp .L1a471b
.L1a476c:
	mov eax, edx
.L1a476e:
	ret
	.size is_pose_nearly_equal, . - is_pose_nearly_equal
.endif

// Finds or allocates the pose slot of an entity index and fills it.
.ifndef FROM_C_get_pose_cache_slot
	.section .text.get_pose_cache_slot,"ax",@progbits
	.globl get_pose_cache_slot
	.type get_pose_cache_slot,@function
get_pose_cache_slot:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 56
	mov r15, qword ptr [rip + rewind_history_data]
	mov eax, esi
	mov r12, r9
	mov qword ptr [rbp - 72], r8
	mov dword ptr [rbp - 48], edx
	mov qword ptr [rbp - 56], rdi
	mov dword ptr [rbp - 44], esi
	mov qword ptr [rbp - 64], rax
	movzx r14d, word ptr [r15 + 2*rax + 1574120]
	test r14d, r14d
	je .L1a47c1
	mov eax, r14d
	shl eax, 6
	cmp qword ptr [r15 + rax + 1508520], 0
	je .L1a484b
.L1a47c1:
	lea rbx, [r15 + 1508584]
	xor r14d, r14d
.L1a47cb:
	test r14d, r14d
	jne .L1a484b
	mov eax, dword ptr [r12]
	lea edx, [rax - 1]
	mov dword ptr [r12], edx
	test eax, eax
	jle .L1a4894
	mov r13d, dword ptr [r15 + 1639660]
	inc r13d
	and r13d, 1023
	mov eax, r13d
	mov dword ptr [r15 + 1639660], r13d
	shl eax, 6
	mov rdi, qword ptr [rbx + rax]
	test rdi, rdi
	je .L1a4843
	add rax, rbx
	mov rdx, qword ptr [rcx + 32]
	mov esi, dword ptr [rax + 8]
	mov edx, dword ptr [rdx + 4*rsi]
	cmp edx, dword ptr [rax + 12]
	jne .L1a4843
	mov rsi, qword ptr [rbp - 72]
	lea rdx, [rbp - 84]
	mov r14, rcx
	call get_squared_distance_to_entity
	vmovss xmm1, dword ptr [rip + rewind_int_240444]
	mov rcx, r14
	mov r14d, 0
	vucomiss xmm1, xmm0
	ja .L1a47cb
.L1a4843:
	inc r13d
	mov r14d, r13d
	jmp .L1a47cb
.L1a484b:
	mov rdi, qword ptr [rbp - 56]
	mov r8d, dword ptr [rbp - 44]
	mov ecx, dword ptr [rbp - 48]
	mov eax, r14d
	vxorps xmm0, xmm0, xmm0
	xor edx, edx
	shl rax, 6
	lea rsi, [r15 + rax + 1508536]
	mov qword ptr [rsi - 16], rdi
	mov dword ptr [rsi - 8], r8d
	mov dword ptr [rsi - 4], ecx
	vmovups ymmword ptr [rsi], ymm0
	vmovups ymmword ptr [rsi + 16], ymm0
	vzeroupper
	call capture_entity_pose
	mov rax, qword ptr [rbp - 64]
	mov word ptr [r15 + 2*rax + 1574120], r14w
.L1a4894:
	add rsp, 56
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size get_pose_cache_slot, . - get_pose_cache_slot
.endif

// Returns the slot's entity only if it is still the same one.
.ifndef FROM_C_resolve_pose_entity
	.section .text.resolve_pose_entity,"ax",@progbits
	.globl resolve_pose_entity
	.type resolve_pose_entity,@function
resolve_pose_entity:
	mov rsi, qword ptr [rdi]
	test rsi, rsi
	je .L1a48eb
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	lea rdx, [rbp - 12]
	mov edi, GAME_EB99520
	call get_pool_handle_of_pointer
	test eax, eax
	je .L1a48e2
	mov eax, dword ptr [rbp - 12]
	cmp eax, dword ptr [rbx + 12]
	jne .L1a48e2
	mov rcx, qword ptr [rbx]
	xor eax, eax
	mov edx, dword ptr [rcx + 156]
	cmp edx, dword ptr [rbx + 8]
	cmove rax, rcx
	jmp .L1a48e4
.L1a48e2:
	xor eax, eax
.L1a48e4:
	add rsp, 8
	pop rbx
	pop rbp
	ret
.L1a48eb:
	xor eax, eax
	ret
	.size resolve_pose_entity, . - resolve_pose_entity
.endif

// Returns a ring state by id if not yet overwritten.
.ifndef FROM_C_get_history_state_by_id
	.section .text.get_history_state_by_id,"ax",@progbits
	.globl get_history_state_by_id
	.type get_history_state_by_id,@function
get_history_state_by_id:
	test edi, edi
	je .L1a491c
	mov rax, qword ptr [rip + rewind_history_data]
	mov ecx, dword ptr [rax + 2044220]
	sub ecx, edi
	cmp ecx, 8191
	ja .L1a491c
	and edi, 8191
	imul rcx, rdi, 48
	lea rax, [rax + rcx + 1639736]
	ret
.L1a491c:
	xor eax, eax
	ret
	.size get_history_state_by_id, . - get_history_state_by_id
.endif

// Unsure: calls four parameterless world natives.
.ifndef FROM_C_clear_world_effects_for_rewind
	.section .text.clear_world_effects_for_rewind,"ax",@progbits
	.globl clear_world_effects_for_rewind
	.type clear_world_effects_for_rewind,@function
clear_world_effects_for_rewind:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	and qword ptr [rsp], 0
	push 1
	pop rbx
	mov edi, NATIVE_REMOVE_ALL_SHOCKING_EVENTS
	mov esi, ebx
	xor edx, edx
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_with_arguments
	and qword ptr [rsp], 0
	mov edi, NATIVE_SUPPRESS_SHOCKING_EVENTS_NEXT_FRAME
	xor esi, esi
	xor edx, edx
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_with_arguments
	and qword ptr [rsp], 0
	mov edi, NATIVE_SUPPRESS_AGITATION_EVENTS_NEXT_FRAME
	xor esi, esi
	xor edx, edx
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_with_arguments
	and qword ptr [rsp], 0
	push 1
	pop rdx
	mov edi, NATIVE_SET_BLOCKING_OF_NON_TEMPORARY_EVENTS_FOR_AMBIENT_PEDS_THIS_FRAME
	mov esi, ebx
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_with_arguments
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size clear_world_effects_for_rewind, . - clear_world_effects_for_rewind
.endif

// Stores type, ids, wound id and state flags of a ped in its record.
.ifndef FROM_C_fill_ped_record_info
	.section .text.fill_ped_record_info,"ax",@progbits
	.globl fill_ped_record_info
	.type fill_ped_record_info,@function
fill_ped_record_info:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov r14, rsi
	mov rbx, rdi
	mov edi, NATIVE_GET_ENTITY_HEALTH
	mov rsi, rdx
	mov r15, rcx
	mov r12, rdx
	call call_entity_query_native
	mov rdi, r14
	mov r13, rax
	call get_entity_population_type
	mov rdi, r14
	mov byte ptr [rbx + 27], al
	call get_ped_latest_wound_id
	lea edx, [r13 - 1]
	xor ecx, ecx
	mov rdi, r14
	mov dword ptr [rbx + 16], eax
	cmp edx, 65535
	cmovb ecx, r13d
	mov word ptr [rbx + 24], cx
	call get_ped_motion_object
	mov rdi, r14
	mov r13, rax
	call is_ped_in_ragdoll_state
	test r13, r13
	je .L1a4a37
	xor ecx, ecx
	cmp byte ptr [r13 + 48], 4
	sete cl
	lea eax, [rax + 8*rcx]
.L1a4a37:
	mov byte ptr [rbx + 26], al
	and dword ptr [rbx + 20], 0
	mov rdi, rbx
	call is_tracked_entity_persistent
	test eax, eax
	jne .L1a4a7c
	mov rdi, r12
	call get_vehicle_ped_is_in
	mov rdi, r12
	mov rsi, r15
	mov dword ptr [rbx + 20], eax
	call is_ped_in_queried_state
	mov r15d, eax
	mov rdi, r14
	add r15b, r15b
	call has_ped_task_207
	or r15b, byte ptr [rbx + 26]
	shl al, 2
	or r15b, al
	mov byte ptr [rbx + 26], r15b
.L1a4a7c:
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size fill_ped_record_info, . - fill_ped_record_info
.endif

// Writes the current state of the tracked peds into the history.
.ifndef FROM_C_record_ped_states
	.section .text.record_ped_states,"ax",@progbits
	.globl record_ped_states
	.type record_ped_states,@function
record_ped_states:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 120
	mov r15, rdi
	mov qword ptr [rbp - 104], rdx
	vmovaps xmmword ptr [rbp - 96], xmm0
	mov qword ptr [rbp - 56], rsi
	push 3
	pop rdi
	lea rbx, [rbp - 116]
	mov rsi, rbx
	call get_entity_pool_by_type
	vmovaps xmm0, xmmword ptr [rbp - 96]
	mov esi, dword ptr [rbx]
	mov ecx, 1024
	mov qword ptr [rbp - 80], rax
	lea rax, [rbp - 128]
	lea rdx, [r15 + 2021048]
	mov qword ptr [rbp - 112], rdx
	cmp esi, ecx
	cmovb ecx, esi
	xor r14d, r14d
	mov qword ptr [rbp - 96], rcx
	lea rcx, [r15 + 2094776]
	add r15, 2021080
	mov qword ptr [rbp - 64], rcx
	vmovlps qword ptr [rax], xmm0
	vextractps dword ptr [rax + 8], xmm0, 2
.L1a4b03:
	cmp r14, qword ptr [rbp - 96]
	je .L1a4dde
	mov rdi, qword ptr [rbp - 80]
	mov esi, r14d
	push 3
	pop rdx
	call get_typed_pool_entry
	test rax, rax
	je .L1a4dba
	mov rdi, rax
	lea rsi, [rbp - 128]
	lea rdx, [rbp - 140]
	mov rbx, rax
	call get_squared_distance_to_entity
	vmovss xmm1, dword ptr [rip + int_240b04]
	vucomiss xmm1, xmm0
	jbe .L1a4dba
	imul r13, r14, 72
	add r13, qword ptr [rbp - 112]
	mov r12d, dword ptr [rbx + 156]
	mov rdi, rbx
	call get_entity_population_type
	mov ecx, dword ptr [r13]
	cmp al, 2
	ja .L1a4c13
	cmp ecx, r12d
	je .L1a4bba
	mov rsi, qword ptr [rbp - 104]
	mov rdi, rbx
	call is_ped_recordable
	test eax, eax
	je .L1a4dba
	mov rdi, rbx
	call is_human_ped
	test eax, eax
	je .L1a4dba
	mov dword ptr [r13], r12d
	and qword ptr [r13 + 4], 0
	vxorps xmm0, xmm0, xmm0
	mov dword ptr [r13 + 12], 131071
	vmovups ymmword ptr [r13 + 16], ymm0
	vmovups ymmword ptr [r13 + 40], ymm0
.L1a4bba:
	mov rdi, rbx
	add rdi, 64
	vzeroupper
	call get_entity_rotation_quaternion
	xor eax, eax
.L1a4bcb:
	cmp rax, 4
	je .L1a4c74
	mov ecx, eax
	vmovaps xmmword ptr [rbp - 160], xmm0
	and ecx, 3
	cmp rax, 3
	vmovss xmm1, dword ptr [rbp + 4*rcx - 160]
	mov ecx, 0
	cmovne rcx, rax
	vmovss dword ptr [r15 + 4*rax], xmm1
	inc rax
	vmovss xmm1, dword ptr [rbp + 4*rcx - 140]
	vmovss dword ptr [r13 + 4*rcx + 20], xmm1
	jmp .L1a4bcb
.L1a4c13:
	cmp ecx, r12d
	jne .L1a4dba
	cmp byte ptr [r13 + 19], 0
	jne .L1a4dba
	mov esi, r12d
	mov r12, qword ptr [rbp - 64]
	xor eax, eax
	mov dword ptr [rbp - 68], esi
.L1a4c33:
	cmp rax, 2560
	je .L1a4d72
	mov rcx, qword ptr [rbp - 64]
	mov edx, dword ptr [rcx + rax + 16]
	cmp edx, esi
	je .L1a4d6b
	cmp dword ptr [r12 + 16], 0
	je .L1a4c6e
	mov rcx, qword ptr [rbp - 64]
	add rcx, rax
	test edx, edx
	je .L1a4c6b
	mov rdx, qword ptr [rcx]
	cmp rdx, qword ptr [r12]
	jae .L1a4c6e
.L1a4c6b:
	mov r12, rcx
.L1a4c6e:
	add rax, 40
	jmp .L1a4c33
.L1a4c74:
	mov rdi, rbx
	mov byte ptr [r13 + 19], 0
	call get_ped_latest_wound_id
	mov edi, GAME_796CC0
	mov rsi, rbx
	mov dword ptr [r13 + 4], eax
	call get_ped_component
	test rax, rax
	je .L1a4caa
	add rax, 152
	mov rdi, rax
	call read_pointer_safely
	mov r12, rax
	jmp .L1a4cad
.L1a4caa:
	xor r12d, r12d
.L1a4cad:
	mov rdi, r12
	call is_valid_pointer
	test eax, eax
	je .L1a4cc0
	mov eax, dword ptr [r12 + 40]
	jmp .L1a4cc2
.L1a4cc0:
	xor eax, eax
.L1a4cc2:
	mov rdi, rbx
	lea rsi, [rbp - 48]
	lea rdx, [rbp - 42]
	mov dword ptr [r13 + 8], eax
	call get_ped_vehicle_seat
	mov cl, byte ptr [r13 + 18]
	test eax, eax
	je .L1a4d12
	test cl, cl
	je .L1a4d27
	cmp qword ptr [r13 + 56], 0
	mov eax, dword ptr [rbp - 48]
	jne .L1a4d2a
	cmp dword ptr [r13 + 12], eax
	jne .L1a4d2a
	cmp eax, 131071
	jne .L1a4dc6
	movzx ecx, word ptr [r13 + 16]
	mov eax, 131071
	cmp cx, word ptr [rbp - 42]
	jne .L1a4d2a
	jmp .L1a4dca
.L1a4d12:
	test cl, cl
	je .L1a4d49
	cmp qword ptr [r13 + 56], 0
	jne .L1a4d49
	mov rax, qword ptr [rbp - 56]
	mov qword ptr [r13 + 56], rax
	jmp .L1a4d49
.L1a4d27:
	mov eax, dword ptr [rbp - 48]
.L1a4d2a:
	mov byte ptr [r13 + 18], 1
	mov dword ptr [r13 + 12], eax
	mov rcx, qword ptr [rbp - 56]
	movzx eax, word ptr [rbp - 42]
	mov word ptr [r13 + 16], ax
	mov qword ptr [r13 + 48], rcx
	and qword ptr [r13 + 56], 0
.L1a4d49:
	mov rdi, rbx
	call has_ped_task_207
	test eax, eax
	je .L1a4d63
	mov rax, qword ptr [r13 + 64]
	test rax, rax
	cmove rax, qword ptr [rbp - 56]
	jmp .L1a4d65
.L1a4d63:
	xor eax, eax
.L1a4d65:
	mov qword ptr [r13 + 64], rax
	jmp .L1a4dba
.L1a4d6b:
	add rax, qword ptr [rbp - 64]
	mov r12, rax
.L1a4d72:
	mov rdi, rbx
	call get_entity_model_hash
	mov rcx, qword ptr [rbp - 80]
	vmovd xmm1, dword ptr [rbp - 68]
	mov rcx, qword ptr [rcx + 32]
	vmovd xmm0, dword ptr [rcx + 4*r14]
	mov rcx, qword ptr [rbp - 56]
	mov qword ptr [r12], rcx
	mov qword ptr [r12 + 8], rax
	vpunpckldq xmm0, xmm1, xmm0
	vmovq xmm0, xmm0
	vmovdqu xmmword ptr [r12 + 16], xmm0
	and qword ptr [r12 + 32], 0
	mov byte ptr [r13 + 19], 1
	inc dword ptr [rip + rewind_int_2f5fcc]
.L1a4dba:
	inc r14
	add r15, 72
	jmp .L1a4b03
.L1a4dc6:
	movzx ecx, word ptr [rbp - 42]
.L1a4dca:
	test cx, cx
	jne .L1a4dd4
	movzx ecx, word ptr [r13 + 16]
.L1a4dd4:
	mov word ptr [r13 + 16], cx
	jmp .L1a4d49
.L1a4dde:
	add rsp, 120
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size record_ped_states, . - record_ped_states
.endif

// Picks the nearest peds to the player within the slot limit.
.ifndef FROM_C_select_peds_to_record
	.section .text.select_peds_to_record,"ax",@progbits
	.globl select_peds_to_record
	.type select_peds_to_record,@function
select_peds_to_record:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 1464
	mov r14d, r8d
	mov dword ptr [rbp - 84], r9d
	mov qword ptr [rbp - 112], rcx
	mov qword ptr [rbp - 160], rdx
	mov qword ptr [rbp - 120], rsi
	vmovaps xmmword ptr [rbp - 64], xmm0
	mov r15, rdi
	mov dword ptr [rbp - 96], 2
	push 3
	pop r13
	lea rbx, [rbp - 172]
	mov edi, r13d
	mov rsi, rbx
	call get_entity_pool_by_type
	vmovaps xmm0, xmmword ptr [rbp - 64]
	lea edx, [r14 - 1]
	mov qword ptr [rbp - 128], rax
	lea rax, [rbp - 184]
	mov ecx, dword ptr [rbx]
	lea rsi, [r15 + 2002896]
	mov qword ptr [rbp - 72], r14
	xor ebx, ebx
	lea r12, [rbp - 864]
	mov qword ptr [rbp - 152], r15
	mov dword ptr [rbp - 64], 0
	mov dword ptr [rbp - 92], edx
	mov edx, r14d
	mov qword ptr [rbp - 104], rsi
	mov r14, rcx
	mov qword ptr [rbp - 80], rcx
	vmovlps qword ptr [rax], xmm0
	vextractps dword ptr [rax + 8], xmm0, 2
	imul rax, rdx, 40
	dec rdx
	mov qword ptr [rbp - 136], rdx
	lea rdx, [r15 + 2003976]
	mov qword ptr [rbp - 168], rdx
	lea rax, [rbp + rax - 1504]
	mov qword ptr [rbp - 144], rax
.L1a4ebb:
	cmp rbx, r14
	je .L1a5129
	mov rdi, qword ptr [rbp - 128]
	mov esi, ebx
	mov edx, r13d
	vzeroupper
	call get_typed_pool_entry
	test rax, rax
	je .L1a50f4
	mov rdi, rax
	lea rsi, [rbp - 184]
	lea rdx, [rbp - 196]
	mov r15, rax
	call get_squared_distance_to_entity
	vmovss xmm2, dword ptr [rip + int_240608]
	vmovaps xmm1, xmm0
	vucomiss xmm2, xmm1
	jbe .L1a50f4
	mov rdi, r15
	vmovss dword ptr [rbp - 48], xmm1
	call get_entity_model_hash
	mov qword ptr [rbp - 864], rax
	mov rax, qword ptr [rbp - 128]
	mov ecx, dword ptr [rbp - 64]
	mov rdi, r15
	vmovd xmm1, dword ptr [r15 + 156]
	mov rax, qword ptr [rax + 32]
	vmovd xmm0, dword ptr [rax + 4*rbx]
	mov eax, dword ptr [rbp - 92]
	vpunpckldq xmm0, xmm1, xmm0
	vmovq xmm0, xmm0
	vmovdqu xmmword ptr [rbp - 856], xmm0
	and qword ptr [rbp - 840], 0
	cmp ecx, eax
	cmovl eax, ecx
	mov dword ptr [rbp - 88], eax
	call get_entity_population_type
	mov r14, qword ptr [rbp - 168]
	mov byte ptr [rbp - 41], al
	push -28
	pop r13
.L1a4f73:
	test r13, r13
	je .L1a4fd8
	mov rdi, r14
	mov rsi, r12
	call is_same_record_key
	inc r13
	add r14, -40
	test eax, eax
	je .L1a4f73
	neg r13
	mov rcx, qword ptr [rbp - 152]
	vmovss xmm0, dword ptr [rbp - 48]
	mov rdx, qword ptr [rbp - 160]
	mov eax, r13d
	vmulss xmm0, xmm0, dword ptr [rip + int_240570]
	imul rax, rax, 40
	mov rax, qword ptr [rcx + rax + 2002928]
	test rax, rax
	setne cl
	sub rdx, rax
	cmp rdx, 15000001
	setae al
	test cl, al
	jne .L1a4ff3
	mov r14, qword ptr [rbp - 80]
	jmp .L1a5022
.L1a4fd8:
	cmp byte ptr [rbp - 41], 3
	vmovss xmm0, dword ptr [rbp - 48]
	setae al
	vucomiss xmm0, dword ptr [rip + int_240b04]
	seta cl
	or cl, al
	je .L1a4fff
.L1a4ff3:
	mov eax, dword ptr [rbp - 64]
	mov r14, qword ptr [rbp - 80]
	jmp .L1a50ed
.L1a4fff:
	mov rsi, qword ptr [rbp - 120]
	mov rdi, r15
	call is_ped_recordable
	vmovss xmm0, dword ptr [rbp - 48]
	push -1
	pop rcx
	mov r14, qword ptr [rbp - 80]
	mov r13d, ecx
	test eax, eax
	je .L1a50ea
.L1a5022:
	mov eax, dword ptr [rbp - 64]
	cmp eax, dword ptr [rbp - 72]
	jne .L1a5040
	mov rax, qword ptr [rbp - 144]
	vucomiss xmm0, dword ptr [rax - 8]
	mov rax, qword ptr [rbp - 72]
	jae .L1a50ed
.L1a5040:
	mov rsi, qword ptr [rbp - 120]
	mov rdi, r15
	vmovss dword ptr [rbp - 48], xmm0
	call is_entity_trackable
	test eax, eax
	je .L1a50ea
	mov rdi, r15
	call is_human_ped
	test eax, eax
	je .L1a50ea
	cmp byte ptr [rbp - 41], 2
	ja .L1a507b
	mov rdi, r15
	call is_ped_safe_to_use
	test eax, eax
	je .L1a50ea
.L1a507b:
	mov rdi, r15
	call is_ped_in_distant_fragment_state
	cmp eax, dword ptr [rbp - 84]
	jne .L1a50ea
	mov ecx, dword ptr [rbp - 64]
	xor eax, eax
	cmp ecx, dword ptr [rbp - 72]
	vmovss xmm1, dword ptr [rbp - 48]
	movsxd rdx, ecx
	setl al
	add eax, ecx
	mov rcx, qword ptr [rbp - 136]
	cmp rcx, rdx
	cmovl rdx, rcx
	mov ecx, edx
	imul rsi, rdx, 40
	sub ecx, dword ptr [rbp - 88]
	mov rdi, rdx
	lea rsi, [rbp + rsi - 1504]
.L1a50bf:
	sub rdi, 1
	jb .L1a50fe
	vmovss xmm0, dword ptr [rsi - 8]
	vucomiss xmm0, xmm1
	jbe .L1a50fc
	mov rdx, qword ptr [rsi - 8]
	mov qword ptr [rsi + 32], rdx
	mov rdx, rdi
	vmovups ymm0, ymmword ptr [rsi - 40]
	vmovups ymmword ptr [rsi], ymm0
	add rsi, -40
	jmp .L1a50bf
.L1a50ea:
	mov eax, dword ptr [rbp - 64]
.L1a50ed:
	mov dword ptr [rbp - 64], eax
	push 3
	pop r13
.L1a50f4:
	inc rbx
	jmp .L1a4ebb
.L1a50fc:
	mov ecx, edx
.L1a50fe:
	vmovups ymm0, ymmword ptr [rbp - 864]
	movsxd rcx, ecx
	imul rcx, rcx, 40
	vmovups ymmword ptr [rbp + rcx - 1504], ymm0
	vmovss dword ptr [rbp + rcx - 1472], xmm1
	mov dword ptr [rbp + rcx - 1468], r13d
	jmp .L1a50ed
.L1a5129:
	lea rdi, [rbp - 864]
	mov ecx, 160
	xor eax, eax
	xor edx, edx
	rep stosd dword ptr es:[rdi], eax
	mov esi, dword ptr [rbp - 64]
	mov rax, qword ptr [rbp - 72]
	mov r9, qword ptr [rbp - 112]
	mov r10, qword ptr [rbp - 104]
	mov ecx, esi
	add eax, r9d
	sar ecx, 31
	andn r15d, ecx, esi
	imul rcx, r15, 40
.L1a515b:
	cmp rcx, rdx
	je .L1a51b4
	mov esi, dword ptr [rbp + rdx - 1468]
	cmp esi, r9d
	setge dil
	cmp esi, eax
	setl r8b
	and r8b, dil
	cmp r8b, 1
	jne .L1a51ae
	mov esi, esi
	imul rdi, rsi, 40
	sub esi, r9d
	imul rsi, rsi, 40
	mov r8, qword ptr [r10 + rdi + 32]
	mov qword ptr [rbp + rsi - 832], r8
	vmovups ymm0, ymmword ptr [r10 + rdi]
	and dword ptr [rbp + rdx - 1496], 0
	vmovups ymmword ptr [rbp + rsi - 864], ymm0
.L1a51ae:
	add rdx, 40
	jmp .L1a515b
.L1a51b4:
	xor r13d, r13d
	lea r14, [rbp - 96]
	xor r12d, r12d
.L1a51be:
	cmp r12, r15
	je .L1a522d
	imul rbx, r12, 40
	mov edi, dword ptr [rbp + rbx - 1496]
	test edi, edi
	je .L1a5228
	and edi, 131071
	vzeroupper
	call get_ped_by_pool_index
	mov rdi, rax
	lea rsi, [rbp - 224]
	mov rdx, r14
	call get_entity_handle_limited
	test eax, eax
	je .L1a5228
	movsxd rcx, r13d
	lea rdx, [rbp - 856]
	lea rax, [rbp + rbx - 1504]
	lea r13d, [rcx - 1]
	imul rcx, rcx, 40
	add rcx, rdx
.L1a5213:
	inc r13d
	cmp dword ptr [rcx], 0
	lea rcx, [rcx + 40]
	jne .L1a5213
	vmovups ymm0, ymmword ptr [rax]
	vmovups ymmword ptr [rcx - 48], ymm0
.L1a5228:
	inc r12
	jmp .L1a51be
.L1a522d:
	mov eax, dword ptr [rbp - 112]
	imul edx, dword ptr [rbp - 72], 40
	mov rdi, qword ptr [rbp - 104]
	lea rsi, [rbp - 864]
	imul rax, rax, 40
	add rdi, rax
	vzeroupper
.if GAME_VERSION == 1002
	.byte 0x67,0xe8,0xe8,0xad,0xe5,0xff
.else
	.byte 0x67,0xe8,0xb1,0xa9,0xe5,0xff
.endif
	add rsp, 1464
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size select_peds_to_record, . - select_peds_to_record
.endif

// Runs the multi frame steps that hand a rewound ped back to the game.
.ifndef FROM_C_finish_ped_restore
	.section .text.finish_ped_restore,"ax",@progbits
	.globl finish_ped_restore
	.type finish_ped_restore,@function
finish_ped_restore:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	inc byte ptr [rdi + 68]
	mov r14, rsi
	mov rbx, rdi
	mov rax, qword ptr [rip + camera_frame_data]
	test rax, rax
	je .L1a52d2
	movsxd rcx, edx
	vxorps xmm1, xmm1, xmm1
	imul rcx, rcx, 37264
	lea r15, [rax + rcx + 429904]
	vmovss xmm0, dword ptr [r15 + 24]
	vucomiss xmm0, xmm1
	jbe .L1a52d2
	lea rdi, [r15 + 8]
	call try_lock_spinlock
	test eax, eax
	je .L1a52d2
	mov eax, dword ptr [GAME_EB99614]
	mov dword ptr [r15 + 12], eax
	mov dword ptr [r15 + 24], 1065353216
	and qword ptr [r15 + 37256], 0
	mov dword ptr [r15 + 8], 0
.L1a52d2:
	mov cl, byte ptr [rbx + 68]
	cmp cl, 3
	jne .L1a531f
	mov rdi, rbx
	mov rsi, r14
	call release_tracked_ped
	lea rdi, [rbx + 16]
	call is_tracked_entity_persistent
	test eax, eax
	je .L1a52ff
	mov rdi, rbx
	mov rsi, r14
	call revive_tracked_ped
	jmp .L1a531c
.L1a52ff:
	lea rcx, [rip + rewind_data_2cb760]
	push 3
	pop rdx
	mov edi, NATIVE_REQUEST_RAGDOLL_FOR_PED
	mov rsi, rbx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
.L1a531c:
	mov cl, byte ptr [rbx + 68]
.L1a531f:
	xor eax, eax
	cmp cl, 3
	jb .L1a5352
	mov rdi, r14
	call is_ped_in_ragdoll_state
	test eax, eax
	je .L1a5349
	lea rsi, [rbx + 52]
	mov rdi, rbx
	call set_entity_velocity_vector
	inc dword ptr [rip + rewind_int_2f5fc0]
	push 1
	pop rax
	jmp .L1a5352
.L1a5349:
	xor eax, eax
	cmp byte ptr [rbx + 68], 18
	setae al
.L1a5352:
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size finish_ped_restore, . - finish_ped_restore
.endif

// Compares two record keys including generation.
.ifndef FROM_C_is_same_record_key
	.section .text.is_same_record_key,"ax",@progbits
	.globl is_same_record_key
	.type is_same_record_key,@function
is_same_record_key:
	mov ecx, dword ptr [rdi + 8]
	xor eax, eax
	test ecx, ecx
	je .L1a53e2
	cmp ecx, dword ptr [rsi + 8]
	jne .L1a53e2
	mov ecx, dword ptr [rdi + 12]
	cmp ecx, dword ptr [rsi + 12]
	jne .L1a53e2
	mov rcx, qword ptr [rdi]
	xor eax, eax
	cmp rcx, qword ptr [rsi]
	sete al
.L1a53e2:
	ret
	.size is_same_record_key, . - is_same_record_key
.endif

// Records the current world frame or plays back to a time using two alternating buffers.
.ifndef FROM_C_update_rewind_frame
	.section .text.update_rewind_frame,"ax",@progbits
	.globl update_rewind_frame
	.type update_rewind_frame,@function
update_rewind_frame:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 584
	mov rax, qword ptr [rip + rewind_vehicle_list]
	xor r12d, r12d
	mov dword ptr [rip + rewind_int_2f5d80], r12d
	mov dword ptr [rip + rewind_int_2f5d84], r12d
	mov dword ptr [rip + rewind_int_2f5d88], r12d
	test rax, rax
	je .L1a5424
	cmp dword ptr [rip + player_state_flags], 0
	je .L1a5439
.L1a5424:
	mov eax, r12d
	add rsp, 584
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L1a5439:
	mov r13d, dword ptr [rax + 1347372]
	mov rcx, rax
	mov ebx, edx
	mov r14d, esi
	mov r15d, edi
	mov qword ptr [rbp - 208], rcx
	imul rax, r13, 4432
	lea rax, [rcx + rax + 1338464]
	test edx, edx
	je .L1a546a
	cmp dword ptr [rax], 0
	je .L1a5424
.L1a546a:
	lea rdi, [rbp - 400]
	vmovss dword ptr [rbp - 44], xmm0
	mov qword ptr [rbp - 272], rax
	call get_player_ped
	xor r12d, r12d
	test rax, rax
	je .L1a5424
	lea rdi, [rbp - 400]
	call get_entity_from_handle
	test rax, rax
	je .L1a5424
	xor r13, 1
	mov rax, qword ptr [rbp - 208]
	lea r12, [rbp - 400]
	lea rsi, [rbp - 464]
	imul rcx, r13, 4432
	mov rdi, r12
	mov qword ptr [rbp - 264], rcx
	lea r13, [rax + rcx + 1338464]
	call get_ped_vehicle
	mov rdi, r12
	call get_entity_from_handle
	lea rdi, [rbp - 464]
	mov r12, rax
	call get_entity_from_handle
	lea rdi, [rbp - 304]
	mov rsi, r12
	mov rdx, rax
	call capture_protected_entities
	and dword ptr [r13], 0
	mov qword ptr [rbp - 104], r13
	test ebx, ebx
	jne .L1a608c
	vmovss xmm0, dword ptr [rip + int_23fd10]
	vucomiss xmm0, dword ptr [rbp - 44]
	jb .L1a608c
	cmp r15d, 301
	ja .L1a608c
	cmp r14d, 301
	ja .L1a608c
	vmovss xmm1, dword ptr [rbp - 44]
	vxorps xmm0, xmm0, xmm0
	vucomiss xmm1, xmm0
	jb .L1a608c
	vmovss xmm1, dword ptr [rbp - 44]
	mov eax, r15d
	mov rdx, qword ptr [rbp - 208]
	imul rax, rax, 4432
	add rax, rdx
	vucomiss xmm1, xmm0
	jne .L1a556d
	jnp .L1a558a
.L1a556d:
	mov ecx, r14d
	imul r13, rcx, 4432
	mov ecx, dword ptr [rdx + r13 + 8]
	cmp ecx, dword ptr [rax + 4]
	jne .L1a558a
	vmovaps xmm0, xmm1
	add r13, rdx
	jmp .L1a558d
.L1a558a:
	mov r13, rax
.L1a558d:
	vucomiss xmm0, dword ptr [rip + int_23fd10]
	mov rcx, r13
	cmovne rcx, rax
	cmovp rcx, rax
	mov qword ptr [rbp - 56], rcx
	jne .L1a55ac
	jp .L1a55ac
	vxorps xmm0, xmm0, xmm0
.L1a55ac:
	mov rcx, qword ptr [rbp - 56]
	vmovss dword ptr [rbp - 44], xmm0
	vbroadcastss xmm0, dword ptr [rip + int_240984]
	add qword ptr [rbp - 264], rdx
	lea rsi, [r13 + 16]
	lea r14, [rbp - 256]
	xor r15d, r15d
	xor r12d, r12d
	mov qword ptr [rbp - 216], r13
	mov qword ptr [rbp - 352], rsi
	lea rdi, [rcx + 4048]
	lea rax, [rcx + 16]
	mov qword ptr [rbp - 376], rdi
	mov rdi, qword ptr [rbp - 104]
	mov qword ptr [rbp - 232], rax
	vmovaps xmmword ptr [rbp - 416], xmm0
	lea rsi, [rdi + 16]
	lea rax, [rdi + 3088]
	mov qword ptr [rbp - 344], rsi
	lea rsi, [rcx + 78]
	add rcx, 56
	mov qword ptr [rbp - 312], rax
	mov qword ptr [rbp - 368], rsi
	mov qword ptr [rbp - 336], rcx
.L1a5638:
	mov rax, qword ptr [rbp - 56]
	mov eax, dword ptr [rax]
	cmp r15d, eax
	ja .L1a608c
	mov esi, r15d
	mov qword ptr [rbp - 96], rsi
	test r12d, r12d
	je .L1a565c
	push 1
	pop r12
	jmp .L1a59ad
.L1a565c:
	cmp r15d, eax
	je .L1a567a
	mov rdx, qword ptr [rbp - 56]
	mov rcx, rsi
	xor r12d, r12d
	shl rcx, 6
	cmp byte ptr [rdx + rcx + 78], 2
	je .L1a59ad
.L1a567a:
	mov r14, qword ptr [rbp - 368]
	xor r13d, r13d
	mov dword ptr [rbp - 60], r15d
	mov dword ptr [rbp - 128], 2
	push 3
	pop r15
.L1a5693:
	mov eax, eax
	cmp r13, rax
	jae .L1a575e
	test r15d, r15d
	je .L1a575e
	cmp byte ptr [r14], 3
	jne .L1a574c
	mov edi, dword ptr [r14 - 50]
	mov eax, 131071
	and edi, eax
	call get_ped_by_pool_index
	test rax, rax
	je .L1a574c
	mov rbx, rax
	mov eax, dword ptr [rax + 156]
	cmp eax, dword ptr [r14 - 50]
	jne .L1a574c
	mov edi, GAME_E0ECE80
	mov rsi, rbx
	lea rdx, [rbp - 544]
	call get_pool_handle_of_pointer
	test eax, eax
	je .L1a574c
	mov eax, dword ptr [rbp - 544]
	cmp eax, dword ptr [r14 - 54]
	jne .L1a574c
	mov rdi, rbx
	call get_model_fragment_data
	test rax, rax
	je .L1a574c
	mov rdi, rbx
	lea rsi, [rbp - 304]
	call is_ped_recordable
	test eax, eax
	je .L1a574c
	mov rdi, rbx
	lea rbx, [rbp - 192]
	lea rdx, [rbp - 128]
	mov rsi, rbx
	call get_entity_handle_limited
	test eax, eax
	je .L1a574c
	lea rsi, [r14 - 46]
	mov rdi, rbx
	call set_entity_coords_direct
	inc dword ptr [rip + rewind_int_2f5fd8]
	dec r15d
.L1a574c:
	mov rax, qword ptr [rbp - 56]
	inc r13
	add r14, 64
	mov eax, dword ptr [rax]
	jmp .L1a5693
.L1a575e:
	xor r13d, r13d
.L1a5761:
	mov rax, qword ptr [rbp - 56]
	mov eax, dword ptr [rax + 12]
	cmp r13, rax
	jae .L1a598d
	test r15d, r15d
	je .L1a598d
	imul r14, r13, 12
	mov r12, qword ptr [rbp - 376]
	mov eax, 131071
	mov edi, dword ptr [r12 + r14]
	and edi, eax
	call get_ped_by_pool_index
	test rax, rax
	je .L1a57ee
	mov rbx, rax
	add r14, r12
	mov eax, dword ptr [rax + 156]
	cmp eax, dword ptr [r14]
	jne .L1a57ee
	mov edi, GAME_E0ECE80
	mov rsi, rbx
	lea rdx, [rbp - 144]
	call get_pool_handle_of_pointer
	test eax, eax
	je .L1a57ee
	mov eax, dword ptr [rbp - 144]
	cmp eax, dword ptr [r14 + 4]
	jne .L1a57ee
	cmp rbx, qword ptr [rbp - 304]
	je .L1a57ee
	cmp rbx, qword ptr [rbp - 288]
	je .L1a57ee
	mov rdi, rbx
	call get_model_fragment_data
	test rax, rax
	je .L1a57f6
.L1a57ee:
	inc r13
	jmp .L1a5761
.L1a57f6:
	mov rdi, rbx
	lea rsi, [rbp - 304]
	call is_ped_recordable
	test eax, eax
	je .L1a57ee
	mov rdi, rbx
	lea rsi, [rbp - 192]
	lea rdx, [rbp - 128]
	call get_entity_handle_limited
	test eax, eax
	je .L1a57ee
	movzx edi, byte ptr [r14 + 8]
	lea rsi, [rbp - 304]
	lea rdx, [rbp - 176]
	shl edi, 6
	add rdi, qword ptr [rbp - 232]
	call resolve_record_entity
	test rax, rax
	je .L1a57ee
	movzx esi, byte ptr [r14 + 9]
	mov rdi, rax
	call get_vehicle_seat_occupant
	cmp eax, 131071
	jne .L1a57ee
	mov rdx, qword ptr [rip + rewind_tracking_block]
	mov r12d, dword ptr [r14]
	lea rdi, [rbp - 192]
	lea rsi, [rbp - 176]
	test rdx, rdx
	sete al
	test r12d, r12d
	sete cl
	or cl, al
	lea rax, [rbp - 624]
	jne .L1a5973
	add rdx, 2004016
	xor ebx, ebx
	mov dword ptr [rbp - 224], r12d
.L1a589e:
	cmp rbx, 16
	je .L1a5973
	cmp dword ptr [rdx + 24], r12d
	jne .L1a5967
	mov rdi, rax
	mov qword ptr [rbp - 80], rdx
	call get_player_ped
	mov rdx, qword ptr [rbp - 80]
	lea rsi, [rbp - 176]
	lea rdi, [rbp - 192]
	test rax, rax
	lea rax, [rbp - 624]
	je .L1a5967
	mov rdi, rax
	mov r12, rax
	call get_entity_from_handle
	mov rdi, r12
	lea r12, [rbp - 256]
	mov qword ptr [rbp - 160], rax
	mov rsi, r12
	call get_ped_vehicle
	test rax, rax
	je .L1a5916
	mov rdi, r12
	call get_entity_from_handle
	mov rdx, rax
	jmp .L1a5918
.L1a5916:
	xor edx, edx
.L1a5918:
	mov rsi, qword ptr [rbp - 160]
	lea rdi, [rbp - 544]
	call capture_protected_entities
	mov r12, qword ptr [rbp - 80]
	mov esi, ebx
	lea rdx, [rbp - 544]
	xor ecx, ecx
	mov rdi, r12
	mov byte ptr [r12 + 43], 0
	call restore_tracked_ped
	mov rdx, r12
	mov r12d, dword ptr [rbp - 224]
	lea rdi, [rbp - 192]
	lea rsi, [rbp - 176]
	lea rax, [rbp - 624]
.L1a5967:
	inc rbx
	add rdx, 80
	jmp .L1a589e
.L1a5973:
	movzx edx, byte ptr [r14 + 9]
	dec edx
	call warp_body_into_seat
	inc dword ptr [rip + rewind_int_2f5fdc]
	dec r15d
	jmp .L1a57ee
.L1a598d:
	mov rax, qword ptr [rbp - 56]
	mov eax, dword ptr [rax]
	push 1
	pop r12
	mov r13, qword ptr [rbp - 216]
	mov r15d, dword ptr [rbp - 60]
	mov rsi, qword ptr [rbp - 96]
	lea r14, [rbp - 256]
.L1a59ad:
	cmp r15d, eax
	je .L1a5f49
	mov ebx, r15d
	cmp qword ptr [rbp - 56], r13
	je .L1a59dc
	mov rsi, qword ptr [rbp - 96]
	mov rdi, r13
	shl rsi, 6
	add rsi, qword ptr [rbp - 232]
	call find_matching_record
	mov rsi, qword ptr [rbp - 96]
	mov ebx, eax
.L1a59dc:
	test ebx, ebx
	js .L1a5f49
	mov dword ptr [rbp - 60], r15d
	mov r15, rsi
	mov r13, rsi
	mov rdx, r14
	lea rsi, [rbp - 304]
	shl r15, 6
	add r15, qword ptr [rbp - 232]
	mov rdi, r15
	call resolve_record_entity
	test rax, rax
	je .L1a5f37
	mov rsi, rax
	imul rax, r13, 60
	add rax, qword ptr [rbp - 56]
	and dword ptr [rbp - 136], 0
	and qword ptr [rbp - 144], 0
	mov r14d, ebx
	mov rcx, qword ptr [rbp - 344]
	shl r13, 6
	add r13, qword ptr [rbp - 336]
	vmovups ymm0, ymmword ptr [r15]
	vmovups ymm1, ymmword ptr [r15 + 32]
	mov qword ptr [rbp - 328], r14
	shl r14, 6
	add r14, qword ptr [rbp - 352]
	mov qword ptr [rbp - 112], rsi
	mov qword ptr [rbp - 224], rax
	mov rax, qword ptr [rbp - 104]
	mov eax, dword ptr [rax]
	shl rax, 6
	lea rdx, [rcx + rax]
	lea rdi, [rcx + rax + 28]
	lea rbx, [rcx + rax + 40]
	mov qword ptr [rbp - 320], rdx
	lea rdx, [rcx + rax + 16]
	mov qword ptr [rbp - 360], rdi
	vmovups ymmword ptr [rdx + 16], ymm1
	vmovups ymmword ptr [rdx - 16], ymm0
	push -3
	pop rax
.L1a5aa3:
	test rax, rax
	je .L1a5b01
	vmovss xmm0, dword ptr [r14 + 4*rax + 28]
	vmovss xmm1, dword ptr [rbp - 44]
	vsubss xmm0, xmm0, dword ptr [r13 + 4*rax - 12]
	vfmadd213ss xmm0, xmm1, dword ptr [rbx + 4*rax - 12]
	vmovss dword ptr [rbx + 4*rax - 12], xmm0
	vmovss xmm0, dword ptr [r14 + 4*rax + 40]
	vsubss xmm0, xmm0, dword ptr [r13 + 4*rax]
	vfmadd213ss xmm0, xmm1, dword ptr [rbx + 4*rax]
	vmovss dword ptr [rbx + 4*rax], xmm0
	vmovss xmm0, dword ptr [r14 + 4*rax + 52]
	vsubss xmm0, xmm0, dword ptr [r13 + 4*rax + 12]
	vfmadd213ss xmm0, xmm1, dword ptr [rbx + 4*rax + 12]
	vmovss dword ptr [rbx + 4*rax + 12], xmm0
	inc rax
	jmp .L1a5aa3
.L1a5b01:
	vmovsd xmm0, qword ptr [rdx]
	add rsi, 64
	mov dword ptr [rbp - 240], r12d
	mov qword ptr [rbp - 200], rdx
	vinsertps xmm0, xmm0, dword ptr [rdx + 8], 40
	mov rdi, rsi
	mov r13, rsi
	vmovaps xmmword ptr [rbp - 96], xmm0
	vzeroupper
	call get_entity_position
	vmovaps xmm1, xmmword ptr [rbp - 96]
	vsubps xmm0, xmm1, xmm0
	vmovaps xmm1, xmm0
	call dot_product_4d
	mov r12b, byte ptr [r15 + 62]
	xor eax, eax
	lea rcx, [rip + rewind_data_244870]
	cmp r12b, 2
	sete al
	vmovss xmm1, dword ptr [rcx + 4*rax]
	vucomiss xmm1, xmm0
	jbe .L1a5f30
	mov rdi, r15
	vmovss dword ptr [rbp - 236], xmm0
	call unpack_packed_rotation
	mov rdi, r14
	vmovaps xmmword ptr [rbp - 80], xmm0
	call unpack_packed_rotation
	vmovss xmm1, dword ptr [rip + int_2408b8]
	vmovaps xmmword ptr [rbp - 160], xmm0
	vucomiss xmm1, dword ptr [rbp - 236]
	jbe .L1a5bf8
	mov rdi, qword ptr [rbp - 360]
	call get_vector_length
	vmovss xmm1, dword ptr [rip + int_240858]
	vucomiss xmm1, xmm0
	jbe .L1a5bf8
	mov rdi, rbx
	call get_vector_length
	vmovss xmm1, dword ptr [rip + int_240858]
	vucomiss xmm1, xmm0
	jbe .L1a5bf8
	mov rax, qword ptr [rip + rewind_vehicle_list]
	mov rsi, r15
	mov ecx, dword ptr [rax + 1347372]
	imul rcx, rcx, 4432
	lea rdi, [rax + rcx + 1338464]
	call find_matching_record
	mov ebx, eax
	shr ebx, 31
	jmp .L1a5bfa
.L1a5bf8:
	xor ebx, ebx
.L1a5bfa:
	cmp r12b, 4
	jne .L1a5c7b
	xor r14d, r14d
	lea r15, [rbp - 544]
.L1a5c0a:
	cmp r14, 3
	je .L1a5d13
	vmovaps xmm0, xmmword ptr [rbp - 80]
	lea rax, [4*r14]
	and eax, 12
	vmovaps xmmword ptr [rbp - 432], xmm0
	vmovss xmm1, dword ptr [rbp + rax - 432]
	vmovaps xmm0, xmmword ptr [rbp - 160]
	vmovss dword ptr [rbp - 96], xmm1
	vmovaps xmmword ptr [rbp - 448], xmm0
	vmovss xmm0, dword ptr [rbp + rax - 448]
	vsubss xmm0, xmm0, xmm1
	call wrap_angle_delta
	vmovss xmm1, dword ptr [rbp - 96]
	vfmadd132ss xmm0, xmm1, dword ptr [rbp - 44]
	call wrap_angle_delta
	vmovss dword ptr [rbp + 4*r14 - 544], xmm0
	inc r14
	jmp .L1a5c0a
.L1a5c7b:
	vmovaps xmm0, xmmword ptr [rbp - 80]
	vmovaps xmm1, xmmword ptr [rbp - 160]
	vmovss xmm2, dword ptr [rbp - 44]
	call slerp_quaternions
	test bl, bl
	je .L1a5ccc
	mov rdi, r13
	vmovaps xmmword ptr [rbp - 80], xmm0
	call get_entity_rotation_quaternion
	vmovaps xmm1, xmm0
	vmovaps xmm0, xmmword ptr [rbp - 80]
	call dot_product_4d
	vandps xmm0, xmm0, xmmword ptr [rbp - 416]
	vucomiss xmm0, dword ptr [rip + rewind_int_2408b0]
	vmovaps xmm0, xmmword ptr [rbp - 80]
	ja .L1a5f30
.L1a5ccc:
	vmovaps xmmword ptr [rbp - 192], xmm0
	cmp r12b, 3
	jne .L1a5d82
	mov rdi, qword ptr [rbp - 112]
	mov rsi, qword ptr [rbp - 200]
	lea rdx, [rbp - 192]
	call set_entity_pose
	lea rdi, [rbp - 256]
	lea rsi, [rbp - 144]
	call set_entity_velocity_vector
	inc dword ptr [rip + rewind_int_2f5d84]
	jmp .L1a5f2a
.L1a5d13:
	test bl, bl
	jne .L1a5f30
	mov rsi, qword ptr [rbp - 200]
	lea r14, [rbp - 256]
	mov rdi, r14
	call set_entity_coords_direct
	mov edi, NATIVE_SET_ENTITY_ROTATION
	mov rsi, r14
	push 6
	pop rdx
	mov rcx, r15
	push 2
	pop r8
	push 1
	pop r9
	call call_native_with_position
	lea rbx, [rbp - 144]
	mov rdi, r14
	mov rsi, rbx
	call set_entity_velocity_vector
	mov edi, NATIVE_SET_ENTITY_ANGULAR_VELOCITY
	mov rsi, r14
	push 4
	pop rdx
	mov rcx, rbx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_with_position
	inc dword ptr [rip + rewind_int_2f5d80]
	jmp .L1a5f2a
.L1a5d82:
	mov rdi, qword ptr [rbp - 112]
	vmovaps xmmword ptr [rbp - 80], xmm0
	call get_recent_vehicle_rank
	test eax, eax
	jne .L1a5dda
	mov r12, qword ptr [rbp - 296]
	mov rbx, r12
	test r12, r12
	jne .L1a5daa
	mov rbx, qword ptr [rbp - 304]
.L1a5daa:
	add rbx, 64
	mov rdi, rbx
	call get_entity_position
	vmovaps xmmword ptr [rbp - 160], xmm0
	vsubps xmm0, xmm0, xmmword ptr [rbp - 96]
	vmovaps xmm1, xmm0
	call dot_product_4d
	vucomiss xmm0, dword ptr [rip + int_23ffe0]
	jbe .L1a5f51
.L1a5dda:
	mov r12, qword ptr [rbp - 112]
	mov rsi, qword ptr [rbp - 200]
	lea rbx, [rbp - 544]
	lea rdx, [rbp - 192]
	mov rcx, rbx
	mov rdi, r12
	call build_world_matrix
	lea rcx, [rbp - 144]
	mov rdi, r12
	lea rsi, [rbp - 256]
	mov rdx, rbx
	mov r8, rcx
	call apply_vehicle_transform_and_speed
	mov rax, qword ptr [rbp - 104]
	mov ecx, 0
	mov eax, dword ptr [rax]
	imul r12, rax, 60
	mov rax, qword ptr [rbp - 312]
	add rax, r12
	mov qword ptr [rbp - 80], rax
	movzx eax, byte ptr [r15 + 63]
	cmp al, byte ptr [r14 + 63]
	cmovne eax, ecx
	imul r15, qword ptr [rbp - 328], 60
	mov rcx, qword ptr [rbp - 320]
	add r12, qword ptr [rbp - 264]
	xor ebx, ebx
	add r15, qword ptr [rbp - 216]
	mov byte ptr [rcx + 63], al
	movzx eax, al
	lea r13d, [rax + rax]
	mov qword ptr [rbp - 160], rax
.L1a5e73:
	cmp r13, rbx
	je .L1a5f0e
	mov r14, qword ptr [rbp - 224]
	vmovss xmm1, dword ptr [rip + int_23fdb4]
	movsx eax, word ptr [r14 + rbx + 3128]
	vcvtsi2ss xmm0, xmm15, eax
	movsx eax, word ptr [r15 + rbx + 3128]
	vmulss xmm2, xmm0, xmm1
	vcvtsi2ss xmm0, xmm15, eax
	vmovss dword ptr [rbp - 96], xmm2
	vfmsub213ss xmm0, xmm1, xmm2
	call wrap_angle_delta
	vmovss xmm1, dword ptr [rbp - 96]
	vfmadd132ss xmm0, xmm1, dword ptr [rbp - 44]
	call wrap_angle_delta
	vmulss xmm0, xmm0, dword ptr [rip + int_2408ec]
	vcvttss2si eax, xmm0
	mov word ptr [r12 + rbx + 1341592], ax
	vmovss xmm0, dword ptr [r14 + 2*rbx + 3088]
	vmovss xmm1, dword ptr [r15 + 2*rbx + 3088]
	vsubss xmm1, xmm1, xmm0
	vfmadd132ss xmm1, xmm0, dword ptr [rbp - 44]
	vmovss dword ptr [r12 + 2*rbx + 1341552], xmm1
	add rbx, 2
	jmp .L1a5e73
.L1a5f0e:
	mov rdi, qword ptr [rbp - 112]
	mov rsi, qword ptr [rbp - 80]
	xor ecx, ecx
	mov rdx, qword ptr [rbp - 160]
	call apply_recorded_wheel_state
	inc dword ptr [rip + rewind_int_2f5d88]
.L1a5f2a:
	mov rax, qword ptr [rbp - 104]
	inc dword ptr [rax]
.L1a5f30:
	mov r12d, dword ptr [rbp - 240]
.L1a5f37:
	mov r15d, dword ptr [rbp - 60]
	mov r13, qword ptr [rbp - 216]
	lea r14, [rbp - 256]
.L1a5f49:
	inc r15d
	jmp .L1a5638
.L1a5f51:
	movabs rax, -4709684344151353590
	movabs rcx, 4513687690555938570
	mov dword ptr [rbp - 168], 3211998003
	mov dword ptr [rbp - 120], 1064514355
	mov rdi, r12
	mov qword ptr [rbp - 176], rax
	mov qword ptr [rbp - 128], rcx
	test r12, r12
	lea r12, [rbp - 176]
	je .L1a5fa0
	mov rsi, r12
	lea rdx, [rbp - 128]
	call read_bounds_with_height_check
	test eax, eax
	je .L1a5f30
.L1a5fa0:
	mov rdi, rbx
	call get_entity_rotation_quaternion
	vmovaps xmm1, xmm0
	vmovaps xmm0, xmmword ptr [rbp - 160]
	lea rbx, [rbp - 128]
	lea rdi, [rbp - 544]
	mov rsi, r12
	mov rdx, rbx
	call build_oriented_box
	mov rdi, qword ptr [rbp - 112]
	mov rsi, r12
	mov rdx, rbx
	call read_bounds_with_height_check
	test eax, eax
	je .L1a5f30
	vmovaps xmm0, xmmword ptr [rbp - 96]
	vmovaps xmm1, xmmword ptr [rbp - 80]
	lea rax, [rbp - 624]
	mov rsi, r12
	lea rdx, [rbp - 128]
	mov rdi, rax
	mov r12, rax
	call build_oriented_box
	lea rbx, [rbp - 544]
	mov rsi, r12
	mov rdi, rbx
	call sweep_box_against_box
	vmovaps xmm1, xmm0
	vxorps xmm0, xmm0, xmm0
	vucomiss xmm1, xmm0
	jbe .L1a5dda
	mov rdi, r13
	vmovss dword ptr [rbp - 96], xmm1
	call get_entity_position
	mov rdi, r13
	vmovaps xmmword ptr [rbp - 80], xmm0
	call get_entity_rotation_quaternion
	vmovaps xmm1, xmm0
	vmovaps xmm0, xmmword ptr [rbp - 80]
	lea r12, [rbp - 624]
	lea rsi, [rbp - 176]
	lea rdx, [rbp - 128]
	mov rdi, r12
	call build_oriented_box
	mov rdi, rbx
	mov rsi, r12
	call sweep_box_against_box
	vaddss xmm0, xmm0, dword ptr [rip + int_2403e8]
	vmovss xmm1, dword ptr [rbp - 96]
	vucomiss xmm1, xmm0
	jbe .L1a5dda
	jmp .L1a5f30
.L1a608c:
	mov rax, qword ptr [rbp - 272]
	xor r12d, r12d
	lea r13, [rbp - 544]
	lea r14, [rax + 16]
	lea r15, [rax + 3088]
.L1a60a8:
	mov eax, dword ptr [rax]
	cmp r12, rax
	jae .L1a6180
	mov rdi, qword ptr [rbp - 104]
	mov rsi, r14
	call find_matching_record
	test eax, eax
	js .L1a60d7
.L1a60c3:
	mov rax, qword ptr [rbp - 272]
	inc r12
	add r14, 64
	add r15, 60
	jmp .L1a60a8
.L1a60d7:
	mov rdi, r14
	lea rsi, [rbp - 304]
	mov rdx, r13
	call resolve_record_entity
	test rax, rax
	je .L1a60c3
	lea rdi, [rax + 64]
	mov rbx, rax
	call get_entity_position
	vmovsd xmm1, qword ptr [r14 + 16]
	vinsertps xmm1, xmm1, dword ptr [r14 + 24], 40
	vsubps xmm0, xmm0, xmm1
	vmovaps xmm1, xmm0
	call dot_product_4d
	xor eax, eax
	cmp byte ptr [r14 + 62], 2
	lea rcx, [rip + rewind_data_244870]
	sete al
	vmovss xmm1, dword ptr [rcx + 4*rax]
	vucomiss xmm1, xmm0
	jbe .L1a60c3
	lea rsi, [r14 + 28]
	mov rdi, r13
	call set_entity_velocity_vector
	cmp byte ptr [r14 + 62], 3
	je .L1a60c3
	lea rcx, [r14 + 40]
	mov edi, NATIVE_SET_ENTITY_ANGULAR_VELOCITY
	mov rsi, r13
	push 4
	pop rdx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_with_position
	cmp byte ptr [r14 + 62], 2
	jne .L1a60c3
	movzx edx, byte ptr [r14 + 63]
	mov rdi, rbx
	mov rsi, r15
	push 1
	pop rcx
	call apply_recorded_wheel_state
	jmp .L1a60c3
.L1a6180:
	mov rax, qword ptr [rbp - 208]
	mov rcx, qword ptr [rbp - 104]
	xor byte ptr [rax + 1347372], 1
	mov r12d, dword ptr [rcx]
	jmp .L1a5424
	.size update_rewind_frame, . - update_rewind_frame
.endif

// Unsure: applies one history entry to its entity and remembers it as the current one.
.ifndef FROM_C_apply_rewind_history_entry
	.section .text.apply_rewind_history_entry,"ax",@progbits
	.globl apply_rewind_history_entry
	.type apply_rewind_history_entry,@function
apply_rewind_history_entry:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 72
	vmovlps qword ptr [rbp - 72], xmm0
	vextractps dword ptr [rbp - 64], xmm0, 2
	vmovaps xmmword ptr [rbp - 112], xmm1
	mov r15, rdi
	mov r13, rcx
	mov r14, rdx
	mov rbx, rsi
	mov rax, qword ptr [rsi + 48]
	mov r12, qword ptr [rsi + 56]
	add r15, 26684
	mov qword ptr [rbp - 48], rax
	mov al, byte ptr [rdx + 8]
	cmp al, 1
	jne .L1a62a6
	cmp dword ptr [r14], 0
	mov qword ptr [rbp - 80], r13
	je .L1a633a
	mov rax, qword ptr [rbp - 48]
	mov ecx, 131071
	and ecx, dword ptr [rax + 156]
	mov dword ptr [rbp - 52], ecx
	push 2
	pop rdi
	lea rsi, [rbp - 96]
	call get_entity_pool_by_type
	test rax, rax
	je .L1a633a
	mov r13d, dword ptr [r14]
	mov esi, r13d
	and esi, 131071
	push 2
	pop rdx
	mov rdi, rax
	call get_typed_pool_entry
	test rax, rax
	je .L1a633a
	cmp dword ptr [rax + 156], r13d
	jne .L1a633a
	lea rsi, [rbp - 56]
	mov rdi, rax
	mov r13, rax
	call is_live_vehicle_pointer
	test eax, eax
	je .L1a633a
	mov eax, dword ptr [rbp - 56]
	cmp eax, dword ptr [r14 + 4]
	jne .L1a633a
	mov rdi, r13
	call can_vehicle_take_damage_state
	xor ecx, ecx
	test eax, eax
	cmovne rcx, r13
	test rcx, rcx
	sete al
	cmp rcx, r12
	setne dl
	or dl, al
	jne .L1a6305
	movzx esi, byte ptr [r14 + 9]
	mov rdi, r13
	call get_vehicle_seat_occupant
	mov r12b, 1
	cmp eax, dword ptr [rbp - 52]
	jne .L1a630a
	jmp .L1a6343
.L1a62a6:
	test r12, r12
	je .L1a62dd
	lea r12, [rbx + 16]
	lea rsi, [rbp - 72]
	mov rdi, r12
	call set_entity_coords_direct
	inc dword ptr [rip + rewind_int_2f5fe8]
	push 4
	pop rdx
	mov edi, NATIVE_CLEAR_PED_TASKS_IMMEDIATELY
	mov rsi, r12
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	mov al, byte ptr [r14 + 8]
.L1a62dd:
	mov r12, qword ptr [rbp - 48]
	xor esi, esi
	test al, al
	mov rdx, r15
	sete sil
	mov rdi, r12
	call set_entity_suspended_for_rewind
	mov rdi, r12
	call get_model_fragment_data
	test rax, rax
	sete r12b
	jmp .L1a6347
.L1a6305:
	test rcx, rcx
	je .L1a633a
.L1a630a:
	movzx esi, byte ptr [r14 + 9]
	mov rdi, r13
	call get_vehicle_seat_occupant
	cmp eax, 131071
	jne .L1a633a
	lea r12, [rbp - 96]
	mov rdi, r13
	mov rsi, r12
	call get_entity_script_handle
	mov rdi, r12
	call get_entity_from_handle
	cmp rax, r13
	je .L1a63b5
.L1a633a:
	inc dword ptr [rip + rewind_int_2f5fe0]
	xor r12d, r12d
.L1a6343:
	mov r13, qword ptr [rbp - 80]
.L1a6347:
	lea r15, [rbx + 32]
	lea rdi, [rbx + 16]
	mov rsi, r15
	call get_ped_vehicle
	test rax, rax
	je .L1a6366
	mov rdi, r15
	call get_entity_from_handle
	jmp .L1a6368
.L1a6366:
	xor eax, eax
.L1a6368:
	mov qword ptr [rbx + 56], rax
	cmp byte ptr [r14 + 8], 1
	setne al
	and al, r12b
	cmp al, 1
	jne .L1a6398
	mov rdi, qword ptr [rbx + 48]
	lea rsi, [rbp - 72]
	lea rdx, [rbp - 112]
	call set_entity_pose
	lea rdi, [rbx + 16]
	mov rsi, r13
	call set_entity_velocity_vector
.L1a6398:
	mov eax, dword ptr [r14 + 8]
	mov dword ptr [rbx + 72], eax
	mov rax, qword ptr [r14]
	mov qword ptr [rbx + 64], rax
	add rsp, 72
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L1a63b5:
	push 1
	pop rsi
	mov r12, qword ptr [rbp - 48]
	mov rdx, r15
	mov rdi, r12
	call set_entity_suspended_for_rewind
	movzx edx, byte ptr [r14 + 9]
	lea rsi, [rbp - 96]
	lea rdi, [rbx + 16]
	dec edx
	call warp_body_into_seat
	inc dword ptr [rip + rewind_int_2f5fe4]
	mov rdi, r12
	call get_model_fragment_data
	cmp rax, r13
	sete r12b
	jmp .L1a6343
	.size apply_rewind_history_entry, . - apply_rewind_history_entry
.endif

// Walks the history ring backwards and drops entries newer than the given time.
.ifndef FROM_C_unwind_history_to_time
	.section .text.unwind_history_to_time,"ax",@progbits
	.globl unwind_history_to_time
	.type unwind_history_to_time,@function
unwind_history_to_time:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	mov rdx, qword ptr [rip + rewind_history_data]
	xor r8d, r8d
	mov ecx, dword ptr [rdx + 1456300]
	lea rsi, [rdx + 347904]
	lea r13, [rdx + 397056]
	mov qword ptr [rbp - 64], rdx
	mov qword ptr [rbp - 56], rdi
	mov qword ptr [rbp - 72], rsi
.L1a6430:
	test ecx, ecx
	je .L1a6553
	mov eax, dword ptr [rdx + 1456296]
	lea eax, [rcx + rax - 1]
	and eax, 2047
	imul r12, rax, 24
	cmp qword ptr [rsi + r12], rdi
	jbe .L1a6553
	add r12, rsi
	movzx eax, byte ptr [r12 + 18]
	cmp rax, 32
	jne .L1a6473
	mov eax, dword ptr [r12 + 12]
	mov r8d, dword ptr [r13 + 4*rax]
	jmp .L1a653a
.L1a6473:
	and eax, 31
	imul rcx, rax, 10872
	add rcx, rdx
	mov eax, dword ptr [rcx + 16]
	cmp eax, dword ptr [r12 + 8]
	jne .L1a6535
	lea r14, [rcx + 216]
	xor r15d, r15d
	mov dword ptr [rbp - 44], r8d
	mov qword ptr [rbp - 80], rcx
.L1a64a0:
	movzx ecx, word ptr [r12 + 16]
	mov eax, dword ptr [r12 + 12]
	cmp r15d, ecx
	jae .L1a64e7
	mov ecx, eax
	lea rax, [r13 + 4*rax]
	add ecx, r15d
	mov ecx, dword ptr [r13 + 4*rcx]
	mov ebx, ecx
	movzx edx, cx
	mov ecx, r15d
	shr ebx, 16
	lea rdi, [r14 + 4*rdx]
	lea rsi, [rax + 4*rcx + 4]
	lea edx, [4*rbx]
.if GAME_VERSION == 1002
	.byte 0x67,0xe8,0x57,0x9b,0xe5,0xff
.else
	.byte 0x67,0xe8,0x20,0x97,0xe5,0xff
.endif
	lea r15d, [r15 + rbx + 1]
	jmp .L1a64a0
.L1a64e7:
	mov edx, dword ptr [r13 + 4*rax]
	mov esi, 65534
	mov rdi, qword ptr [rbp - 80]
	and edx, esi
	mov rsi, qword ptr [rbp - 72]
	mov byte ptr [rdi + 39], 1
	cmp cx, 3
	ja .L1a650d
	cmp edx, 358
	je .L1a6527
.L1a650d:
	mov byte ptr [rdi + 29], 1
	mov byte ptr [rdi + 43], 0
	mov word ptr [rdi + 41], 256
	and word ptr [rdi + 36], 0
	mov dword ptr [rdi + 32], 90
.L1a6527:
	mov rdx, qword ptr [rbp - 64]
	mov rdi, qword ptr [rbp - 56]
	mov r8d, dword ptr [rbp - 44]
	jmp .L1a653a
.L1a6535:
	mov eax, dword ptr [r12 + 12]
.L1a653a:
	mov ecx, dword ptr [rdx + 1456300]
	dec ecx
	mov dword ptr [rdx + 1456300], ecx
	mov dword ptr [rdx + 1456304], eax
	jmp .L1a6430
.L1a6553:
	test r8d, r8d
	je .L1a6575
	mov dword ptr [rdx + 1495256], r8d
	mov edi, r8d
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp flag_records_newer_than
.L1a6575:
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size unwind_history_to_time, . - unwind_history_to_time
.endif

// Interpolates the 128 tracked records at a time and applies them to their entities.
.ifndef FROM_C_replay_vehicle_records
	.section .text.replay_vehicle_records,"ax",@progbits
	.globl replay_vehicle_records
	.type replay_vehicle_records,@function
replay_vehicle_records:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 216
	mov qword ptr [rbp - 184], rdx
	mov rdx, qword ptr [rip + rewind_history_data]
	mov r15, rdi
	mov dword ptr [rbp - 48], esi
	test esi, esi
	push 32
	pop rax
	push 6
	pop rcx
	cmovne ecx, eax
	lea rsi, [rbp - 44]
	xor ebx, ebx
	mov qword ptr [rbp - 88], rdi
	mov dword ptr [rsi], ecx
	lea rcx, [rbp - 92]
	lea rsi, [rdx + 1498344]
	mov dword ptr [rcx], 64
	lea rcx, [rdx + 2032952]
	add rdx, 1498396
	mov qword ptr [rbp - 200], rsi
	mov qword ptr [rbp - 192], rcx
	mov qword ptr [rbp - 120], rdx
.L1a65f4:
	cmp rbx, 128
	je .L1a6bbb
	imul rax, rbx, 80
	mov rcx, qword ptr [rbp - 200]
	cmp qword ptr [rcx + rax], 0
	lea r12, [rcx + rax]
	je .L1a6624
	mov rdi, r12
	call resolve_pose_entity
	mov r13, rax
	jmp .L1a6627
.L1a6624:
	xor r13d, r13d
.L1a6627:
	mov edi, dword ptr [r12 + 16]
	call get_history_state_by_id
	mov r14, rax
	test r13, r13
	je .L1a6664
	lea rdi, [r13 + 56]
	call read_pointer_safely
	cmp word ptr [r12 + 20], 0
	mov qword ptr [rbp - 56], rax
	je .L1a666f
	mov rdi, r13
	call has_model_flag_set
	test eax, eax
	mov eax, 0
	cmovne r13, rax
	jmp .L1a666f
.L1a6664:
	mov qword ptr [rbp - 56], 0
	xor r13d, r13d
.L1a666f:
	mov qword ptr [rbp - 208], rbx
	imul rbx, rbx, 48
	add rbx, qword ptr [rbp - 192]
.L1a6681:
	test r14, r14
	setne al
	test r13, r13
	je .L1a66c0
	test r14, r14
	je .L1a66c0
	cmp qword ptr [r14], r15
	jbe .L1a66ca
	vmovups ymm0, ymmword ptr [r14]
	vmovups ymm1, ymmword ptr [r14 + 16]
	vmovups ymmword ptr [rbx + 16], ymm1
	vmovups ymmword ptr [rbx], ymm0
	mov edi, dword ptr [r14 + 28]
	mov dword ptr [r12 + 16], edi
	vzeroupper
	call get_history_state_by_id
	mov r14, rax
	jmp .L1a6681
.L1a66c0:
	test r13, r13
	jne .L1a66cc
	jmp .L1a695d
.L1a66ca:
	mov al, 1
.L1a66cc:
	mov rcx, qword ptr [r12 + 24]
	cmp r15, rcx
	jbe .L1a6717
	cmp dword ptr [rbp - 48], 0
	je .L1a67b2
	cmp word ptr [r12 + 20], 0
	setne dl
	and dl, al
	cmp dl, 1
	jne .L1a67b2
	inc rcx
	cmp qword ptr [r14], rcx
	jne .L1a67b6
	lea rsi, [r12 + 32]
	mov rdi, r14
	call is_same_pose_source
	test eax, eax
	jne .L1a6724
	jmp .L1a67b6
.L1a6717:
	cmp word ptr [r12 + 20], 0
	je .L1a68cc
.L1a6724:
	and dword ptr [rbp - 64], 0
	and qword ptr [rbp - 72], 0
	lea rdi, [r13 + 56]
	call read_pointer_safely
	lea r14, [rbp - 256]
	mov rdi, r13
	xor edx, edx
	mov r15, rax
	mov rsi, r14
	call capture_entity_pose
	mov qword ptr [rbp - 80], r15
	test r15, r15
	je .L1a68d0
	lea r15, [r12 + 32]
	mov rdi, r12
	mov rsi, r13
	mov rcx, r14
	lea r8, [rbp - 44]
	mov rdx, r15
	call restore_vehicle_broken_parts
	test eax, eax
	je .L1a6b75
	mov rsi, r15
	mov r14, qword ptr [rbp - 80]
	mov r15, qword ptr [rbp - 88]
	xor eax, eax
.L1a6789:
	cmp rax, 4
	je .L1a684b
	mov rcx, qword ptr [rbp - 120]
	movsx ecx, word ptr [rcx + 2*rax]
	vcvtsi2ss xmm0, xmm15, ecx
	vdivss xmm0, xmm0, dword ptr [rip + int_23ff0c]
	vmovss dword ptr [rbp + 4*rax - 112], xmm0
	inc rax
	jmp .L1a6789
.L1a67b2:
	test al, al
	je .L1a6809
.L1a67b6:
	vmovups ymm0, ymmword ptr [r14]
	vmovups ymm1, ymmword ptr [r14 + 16]
	mov rax, rbx
	lea rcx, [rbp - 176]
	vmovups ymmword ptr [rbp - 160], ymm1
	vmovups ymmword ptr [rbp - 176], ymm0
	cmp qword ptr [rbx], 0
	cmove rax, rcx
	cmp rax, rcx
	je .L1a6971
	mov rdx, qword ptr [rax]
	mov rcx, qword ptr [rbp - 176]
	sub rdx, rcx
	js .L1a6986
	vcvtsi2ss xmm0, xmm15, rdx
	jmp .L1a699b
.L1a6809:
	cmp qword ptr [rbx], 0
	je .L1a6b61
	vmovups ymm0, ymmword ptr [rbx]
	vmovups ymm1, ymmword ptr [rbx + 16]
	vmovss xmm6, dword ptr [rip + int_23fd10]
	mov dword ptr [rbp - 56], 0
	lea rax, [rbp - 176]
	vmovups ymmword ptr [rbp - 160], ymm1
	vmovups ymmword ptr [rbp - 176], ymm0
	vxorps xmm0, xmm0, xmm0
	jmp .L1a69d8
.L1a684b:
	lea rdi, [rbp - 256]
	call is_pose_nearly_equal
	test eax, eax
	je .L1a6865
	cmp byte ptr [r14 + 334], 1
	jne .L1a689e
.L1a6865:
	lea rsi, [r12 + 40]
	mov rdi, r13
	lea rdx, [rbp - 112]
	lea rcx, [rbp - 72]
	lea r8, [rbp - 44]
	call apply_recorded_transform
	cmp byte ptr [r14 + 334], 1
	jne .L1a689e
	mov rdi, r13
	xor esi, esi
	lea rdx, [rbp - 44]
	call repair_vehicle_for_rewind
	test eax, eax
	je .L1a6b61
.L1a689e:
	test byte ptr [r13 + 176], 16
	je .L1a68bd
	mov al, byte ptr [r14 + 424]
	and al, -2
	or al, byte ptr [r12 + 72]
	mov byte ptr [r14 + 424], al
.L1a68bd:
	inc dword ptr [rip + rewind_int_2f5fd4]
	cmp word ptr [r12 + 20], 0
	jne .L1a68d4
.L1a68cc:
	mov al, 1
	jmp .L1a691e
.L1a68d0:
	mov r15, qword ptr [rbp - 88]
.L1a68d4:
	mov ecx, dword ptr [r12 + 12]
	mov r14d, dword ptr [r12 + 8]
	mov eax, 131071
	and r14d, eax
	mov dword ptr [rbp - 80], ecx
	push 4
	pop rdi
	lea rsi, [rbp - 256]
	call get_entity_pool_by_type
	mov edx, dword ptr [rbp - 80]
	mov r8, qword ptr [rbp - 184]
	mov rdi, r13
	mov esi, r14d
	mov rcx, rax
	lea r9, [rbp - 92]
	call get_pose_cache_slot
	cmp word ptr [r12 + 20], 0
	sete al
.L1a691e:
	mov rdi, qword ptr [rbp - 56]
	test al, al
	je .L1a695d
	test rdi, rdi
	je .L1a695d
	test byte ptr [rdi + 425], 16
	je .L1a695d
	add rdi, 352
	call read_pointer_safely
	test rax, rax
	je .L1a695d
	or byte ptr [rax + 1304], 1
	mov dword ptr [GAME_E945DB0], 1
	inc dword ptr [rip + rewind_int_2f5dc8]
.L1a695d:
	and qword ptr [r12], 0
	and dword ptr [r12 + 16], 0
	and qword ptr [rbx], 0
	jmp .L1a6b61
.L1a6971:
	vmovss xmm6, dword ptr [rip + int_23fd10]
	vxorps xmm0, xmm0, xmm0
	mov dword ptr [rbp - 56], 0
	jmp .L1a69d8
.L1a6986:
	mov rsi, rdx
	and edx, 1
	shr rsi
	or rdx, rsi
	vcvtsi2ss xmm0, xmm15, rdx
	vaddss xmm0, xmm0, xmm0
.L1a699b:
	mov rdx, r15
	sub rdx, rcx
	js .L1a69aa
	vcvtsi2ss xmm1, xmm15, rdx
	jmp .L1a69bf
.L1a69aa:
	mov rcx, rdx
	and edx, 1
	shr rcx
	or rdx, rcx
	vcvtsi2ss xmm1, xmm15, rdx
	vaddss xmm1, xmm1, xmm1
.L1a69bf:
	vmovss xmm2, dword ptr [rip + int_2408b8]
	mov cl, 1
	mov dword ptr [rbp - 56], ecx
	vmulss xmm6, xmm0, xmm2
	vmulss xmm0, xmm1, xmm2
	vdivss xmm0, xmm0, xmm6
.L1a69d8:
	and dword ptr [rbp - 64], 0
	and qword ptr [rbp - 72], 0
	vxorps xmm1, xmm1, xmm1
	push 10
	pop rcx
.L1a69e8:
	cmp rcx, 14
	je .L1a6a0c
	movsx edx, word ptr [rbp + 2*rcx - 176]
	movsx esi, word ptr [rax + 2*rcx]
	inc rcx
	vcvtsi2ss xmm2, xmm15, edx
	vcvtsi2ss xmm3, xmm15, esi
	vfmadd231ss xmm1, xmm2, xmm3
	jmp .L1a69e8
.L1a6a0c:
	vxorps xmm2, xmm2, xmm2
	vbroadcastss xmm3, dword ptr [rip + int_23fd10]
	xor ecx, ecx
	vcmpltss xmm1, xmm1, xmm2
	vbroadcastss xmm2, dword ptr [rip + int_23ffc8]
	vblendvps xmm2, xmm3, xmm2, xmm1
	vmovss xmm1, dword ptr [rip + int_2408b8]
.L1a6a37:
	cmp rcx, 4
	je .L1a6a6c
	movsx edx, word ptr [rbp + 2*rcx - 156]
	movsx esi, word ptr [rax + 2*rcx + 20]
	vcvtsi2ss xmm3, xmm15, edx
	vcvtsi2ss xmm4, xmm15, esi
	vfmsub213ss xmm4, xmm2, xmm3
	vfmadd213ss xmm4, xmm0, xmm3
	vmovss dword ptr [rbp + 4*rcx - 112], xmm4
	vfmadd231ss xmm1, xmm4, xmm4
	inc rcx
	jmp .L1a6a37
.L1a6a6c:
	push 2
	pop rcx
.L1a6a6f:
	cmp rcx, 5
	je .L1a6ab1
	vmovss xmm2, dword ptr [rax + 4*rcx]
	vmovss xmm3, dword ptr [rbp + 4*rcx - 176]
	vcmpltss xmm5, xmm6, dword ptr [rip + int_2402c0]
	vsubss xmm2, xmm2, xmm3
	vdivss xmm4, xmm2, xmm6
	vfmadd213ss xmm2, xmm0, xmm3
	vmovss dword ptr [rbp + 4*rcx - 176], xmm2
	vandps xmm4, xmm5, xmm4
	vmovss dword ptr [rbp + 4*rcx - 80], xmm4
	inc rcx
	jmp .L1a6a6f
.L1a6ab1:
	vsqrtss xmm0, xmm1, xmm1
	xor eax, eax
.L1a6ab7:
	cmp rax, 4
	je .L1a6ae6
	vmovss xmm1, dword ptr [rbp + 4*rax - 112]
	vdivss xmm1, xmm1, xmm0
	vmovss dword ptr [rbp + 4*rax - 112], xmm1
	vmulss xmm1, xmm1, dword ptr [rip + int_23ff0c]
	vcvttss2si ecx, xmm1
	mov word ptr [rbp + 2*rax - 156], cx
	inc rax
	jmp .L1a6ab7
.L1a6ae6:
	cmp dword ptr [rbp - 48], 0
	mov rdi, r13
	lea rsi, [rbp - 256]
	mov rdx, r15
	vmovss dword ptr [rbp - 80], xmm6
	sete r14b
	vzeroupper
	call capture_entity_pose
	mov rdi, r12
	mov rsi, r13
	lea rdx, [rbp - 176]
	lea rcx, [rbp - 256]
	lea r8, [rbp - 44]
	call restore_vehicle_broken_parts
	mov eax, dword ptr [rbp - 56]
	xor al, 1
	or al, r14b
	jne .L1a6b56
	vmovss xmm0, dword ptr [rip + int_2402c0]
	vucomiss xmm0, dword ptr [rbp - 80]
	jbe .L1a6b56
	mov rdi, r13
	xor esi, esi
	lea rdx, [rbp - 112]
	lea rcx, [rbp - 72]
	lea r8, [rbp - 44]
	call apply_recorded_transform
	jmp .L1a6b5c
.L1a6b56:
	cmp dword ptr [rbp - 48], 0
	je .L1a6b7b
.L1a6b5c:
	xor eax, eax
.L1a6b5e:
	mov qword ptr [rbx], rax
.L1a6b61:
	mov rbx, qword ptr [rbp - 208]
	add qword ptr [rbp - 120], 80
	inc rbx
	jmp .L1a65f4
.L1a6b75:
	mov r15, qword ptr [rbp - 88]
	jmp .L1a6b61
.L1a6b7b:
	lea rdi, [rbp - 256]
	lea rsi, [rbp - 176]
	call is_pose_nearly_equal
	test eax, eax
	jne .L1a6bb6
	and dword ptr [rbp - 64], 0
	and qword ptr [rbp - 72], 0
	mov rdi, r13
	lea rsi, [rbp - 168]
	lea rdx, [rbp - 112]
	lea rcx, [rbp - 72]
	lea r8, [rbp - 44]
	call apply_recorded_transform
.L1a6bb6:
	mov rax, qword ptr [rbx]
	jmp .L1a6b5e
.L1a6bbb:
	add rsp, 216
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size replay_vehicle_records, . - replay_vehicle_records
.endif

// Re-breaks parts to match the record, or repairs the vehicle when that is not possible.
.ifndef FROM_C_restore_vehicle_broken_parts
	.section .text.restore_vehicle_broken_parts,"ax",@progbits
	.globl restore_vehicle_broken_parts
	.type restore_vehicle_broken_parts,@function
restore_vehicle_broken_parts:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 48
	vmovq xmm1, qword ptr [rdx + 32]
	vmovq xmm0, qword ptr [rcx + 32]
	mov r12, rdi
	lea rdi, [rsi + 56]
	mov r14, r8
	mov r15, rsi
	vpandn xmm0, xmm1, xmm0
	vmovdqa xmmword ptr [rbp - 64], xmm1
	vmovdqa xmmword ptr [rbp - 80], xmm0
	vmovq qword ptr [rbp - 40], xmm0
	call read_pointer_safely
	mov rbx, rax
	movzx eax, word ptr [r12 + 20]
	test ax, ax
	je .L1a6c43
	test rbx, rbx
	je .L1a6c43
	vmovdqa xmm1, xmmword ptr [rbp - 80]
	vpshufd xmm0, xmm1, 85
	vpor xmm0, xmm0, xmm1
	vmovd ecx, xmm0
	test ecx, ecx
	je .L1a6c43
	lea ecx, [rax + 1]
	mov word ptr [r12 + 20], cx
	cmp ax, 20
	jbe .L1a6c53
.L1a6c43:
	push 1
	pop rax
	add rsp, 48
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
.L1a6c53:
	vmovdqa xmm0, xmmword ptr [rbp - 64]
	vmovq rax, xmm0
	test rax, rax
	je .L1a6c8b
	xor r14d, r14d
.L1a6c65:
	cmp r14d, 64
	je .L1a6c43
	mov eax, r14d
	shr eax, 5
	mov eax, dword ptr [rbp + 4*rax - 40]
	bt eax, r14d
	jae .L1a6c86
	mov rdi, rbx
	mov esi, r14d
	call break_vehicle_part_locked
.L1a6c86:
	inc r14d
	jmp .L1a6c65
.L1a6c8b:
	push 1
	pop rsi
	mov rdi, r15
	mov rdx, r14
	add rsp, 48
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	jmp repair_vehicle_for_rewind
	.size restore_vehicle_broken_parts, . - restore_vehicle_broken_parts
.endif

// Sets an entity's transform and velocity from a history record.
.ifndef FROM_C_apply_recorded_transform
	.section .text.apply_recorded_transform,"ax",@progbits
	.globl apply_recorded_transform
	.type apply_recorded_transform,@function
apply_recorded_transform:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 104
	and dword ptr [rbp - 72], 0
	and qword ptr [rbp - 80], 0
	mov r12, r8
	mov r14, rsi
	mov r15, rdi
	mov qword ptr [rbp - 48], rcx
	test rsi, rsi
	je .L1a6d35
	mov rbx, qword ptr [r15]
	mov r13, rdx
	mov rdi, rbx
	call is_valid_pointer
	test eax, eax
	je .L1a6d35
	cmp qword ptr [rbx + 376], GAME_CODE_57A760
	jne .L1a6d35
	lea rbx, [rbp - 144]
	mov rdi, r15
	mov rsi, r14
	mov rdx, r13
	mov rcx, rbx
	call build_world_matrix
	mov eax, GAME_CODE_401050
	mov edi, GAME_EAB6F10
	call rax
	push 1
	pop rcx
	mov eax, GAME_CODE_57A760
	mov rdi, r15
	mov rsi, rbx
	mov edx, ecx
	mov r8d, ecx
	call rax
	mov eax, GAME_CODE_401000
	mov edi, GAME_EAB6F10
	call rax
.L1a6d35:
	lea rsi, [rbp - 64]
	mov rdi, r15
	mov rdx, r12
	call get_entity_handle_limited
	test eax, eax
	je .L1a6da5
	lea rdi, [rbp - 64]
	call get_entity_from_handle
	cmp rax, r15
	jne .L1a6da5
	test r14, r14
	je .L1a6d87
	mov rsi, qword ptr [rbp - 48]
	lea rbx, [rbp - 64]
	mov rdi, rbx
	call set_entity_velocity_vector
	push 4
	pop rdx
	lea rcx, [rbp - 80]
	mov edi, NATIVE_SET_ENTITY_ANGULAR_VELOCITY
	mov rsi, rbx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_with_position
	jmp .L1a6da5
.L1a6d87:
	mov rax, qword ptr [rbp - 48]
	lea rdi, [rbp - 64]
	vmovss xmm0, dword ptr [rax]
	vmovss xmm1, dword ptr [rax + 4]
	vmovss xmm2, dword ptr [rax + 8]
	push 1
	pop rsi
	call set_entity_velocity
.L1a6da5:
	add rsp, 104
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size apply_recorded_transform, . - apply_recorded_transform
.endif

// Resets a vehicle's damage with natives, optionally fully.
.ifndef FROM_C_repair_vehicle_for_rewind
	.section .text.repair_vehicle_for_rewind,"ax",@progbits
	.globl repair_vehicle_for_rewind
	.type repair_vehicle_for_rewind,@function
repair_vehicle_for_rewind:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 88
	mov ebx, esi
	lea rsi, [rbp - 48]
	mov r15, rdi
	call get_entity_handle_limited
	xor r14d, r14d
	test eax, eax
	je .L1a6e75
	lea rdi, [rbp - 48]
	call get_entity_from_handle
	cmp rax, r15
	jne .L1a6e75
	vmovaps xmm0, xmmword ptr [rbp - 48]
	vmovaps ymm1, ymmword ptr [rip + block_244a20]
	vmovaps xmmword ptr [rbp - 112], xmm0
	vmovups ymmword ptr [rbp - 88], ymm1
	test ebx, ebx
	je .L1a6e55
	lea rbx, [rbp - 48]
	push 2
	pop rdx
	mov edi, NATIVE_FIX_OBJECT_FRAGMENT
	mov rsi, rbx
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	vzeroupper
	call call_native_int
	push 3
	pop rdx
	mov edi, NATIVE_GET_ENTITY_MAX_HEALTH
	mov rsi, rbx
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	lea rsi, [rbp - 112]
	mov qword ptr [rsi + 16], rax
	push 7
	pop rdx
	mov edi, NATIVE_SET_ENTITY_HEALTH
	call call_native_no_result_buffer
	jmp .L1a6e71
.L1a6e55:
	lea rsi, [rbp - 48]
	push 3
	pop rdx
	mov edi, NATIVE_SET_ENTITY_DYNAMIC
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	vzeroupper
	call call_native_int
.L1a6e71:
	push 1
	pop r14
.L1a6e75:
	mov eax, r14d
	add rsp, 88
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size repair_vehicle_for_rewind, . - repair_vehicle_for_rewind
.endif

// Returns the index of the list entry with the same entity identity.
.ifndef FROM_C_find_matching_record
	.section .text.find_matching_record,"ax",@progbits
	.globl find_matching_record
	.type find_matching_record,@function
find_matching_record:
	mov ecx, dword ptr [rdi]
	add rdi, 78
	xor edx, edx
	push -1
	pop rax
.L1a6e8e:
	cmp rcx, rdx
	je .L1a6ed0
	movzx r8d, word ptr [rsi + 60]
	cmp r8w, word ptr [rdi - 2]
	jne .L1a6ec5
	mov r8b, byte ptr [rsi + 62]
	cmp r8b, byte ptr [rdi]
	jne .L1a6ec5
	mov r8d, dword ptr [rsi + 12]
	cmp r8d, dword ptr [rdi - 50]
	jne .L1a6ec5
	mov r8d, dword ptr [rsi + 8]
	cmp r8d, dword ptr [rdi - 54]
	jne .L1a6ec5
	mov r8, qword ptr [rsi]
	cmp r8, qword ptr [rdi - 62]
	je .L1a6ece
.L1a6ec5:
	inc rdx
	add rdi, 64
	jmp .L1a6e8e
.L1a6ece:
	mov eax, edx
.L1a6ed0:
	ret
	.size find_matching_record, . - find_matching_record
.endif

// Finds the live entity for a record and checks it may still be replayed.
.ifndef FROM_C_resolve_record_entity
	.section .text.resolve_record_entity,"ax",@progbits
	.globl resolve_record_entity
	.type resolve_record_entity,@function
resolve_record_entity:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 16
	and dword ptr [rbp - 36], 0
	mov r12, rdi
	lea rbx, [rbp - 40]
	mov r15, rsi
	mov r14, rdx
	movzx edi, byte ptr [rdi + 62]
	mov rsi, rbx
	call get_entity_pool_by_type
	movzx esi, word ptr [r12 + 60]
	cmp dword ptr [rbx], esi
	jbe .L1a6f70
	mov rcx, qword ptr [rax + 32]
	mov edx, esi
	mov ecx, dword ptr [rcx + 4*rdx]
	cmp ecx, dword ptr [r12 + 8]
	jne .L1a6f70
	movzx edx, byte ptr [r12 + 62]
	mov rdi, rax
	call get_typed_pool_entry
	test rax, rax
	je .L1a6f70
	mov rbx, rax
	mov eax, dword ptr [rax + 156]
	cmp eax, dword ptr [r12 + 12]
	jne .L1a6f70
	mov rdi, rbx
	call get_entity_model_hash
	cmp rax, qword ptr [r12]
	jne .L1a6f70
	mov rdi, rbx
	mov rsi, r15
	call is_entity_recordable
	test eax, eax
	je .L1a6f70
	lea rdx, [rbp - 36]
	mov rdi, rbx
	mov rsi, r14
	call can_capture_entity
	xor ecx, ecx
	test eax, eax
	cmove rbx, rcx
	jmp .L1a6f72
.L1a6f70:
	xor ebx, ebx
.L1a6f72:
	mov rax, rbx
	add rsp, 16
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size resolve_record_entity, . - resolve_record_entity
.endif

// Writes recorded per wheel values back into the vehicle's wheels.
.ifndef FROM_C_apply_recorded_wheel_state
	.section .text.apply_recorded_wheel_state,"ax",@progbits
	.globl apply_recorded_wheel_state
	.type apply_recorded_wheel_state,@function
apply_recorded_wheel_state:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 104
	mov dword ptr [rbp - 48], ecx
	test edx, edx
	je .L1a702e
	mov r14, rsi
	lea rsi, [rbp - 144]
	mov r15d, edx
	call copy_ped_task_list
	cmp eax, r15d
	jne .L1a702e
	mov r12d, r15d
	xor r13d, r13d
.L1a6fbb:
	cmp r12, r13
	je .L1a702e
	movsx eax, word ptr [r14 + 2*r13 + 40]
	cmp dword ptr [rbp - 48], 0
	vcvtsi2ss xmm0, xmm15, eax
	vmulss xmm0, xmm0, dword ptr [rip + int_23fdb4]
	vmovss dword ptr [rbp - 52], xmm0
	je .L1a6fe5
	vmovss xmm0, dword ptr [r14 + 4*r13]
	jmp .L1a6fe9
.L1a6fe5:
	vxorps xmm0, xmm0, xmm0
.L1a6fe9:
	mov rbx, qword ptr [rbp + 8*r13 - 144]
	vmovss dword ptr [rbp - 44], xmm0
	mov r15, qword ptr [rbx + 4488]
	mov rdi, r15
	call is_valid_pointer
	test eax, eax
	je .L1a701c
	vmovss xmm0, dword ptr [rbp - 44]
	mov eax, dword ptr [r15 + 20]
	mov dword ptr [r15 + 24], eax
	vmovss dword ptr [r15 + 20], xmm0
.L1a701c:
	vmovss xmm0, dword ptr [rbp - 52]
	inc r13
	vmovss dword ptr [rbx + 4736], xmm0
	jmp .L1a6fbb
.L1a702e:
	add rsp, 104
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size apply_recorded_wheel_state, . - apply_recorded_wheel_state
.endif

// Converts four packed words into a float rotation.
.ifndef FROM_C_unpack_packed_rotation
	.section .text.unpack_packed_rotation,"ax",@progbits
	.globl unpack_packed_rotation
	.type unpack_packed_rotation,@function
unpack_packed_rotation:
	vpmovsxwd xmm0, qword ptr [rdi + 52]
	vbroadcastss xmm1, dword ptr [rip + int_23fdb4]
	vcvtdq2ps xmm0, xmm0
	vmulps xmm0, xmm0, xmm1
	ret
	.size unpack_packed_rotation, . - unpack_packed_rotation
.endif

// Writes a position and rotation to an entity.
.ifndef FROM_C_set_entity_pose
	.section .text.set_entity_pose,"ax",@progbits
	.globl set_entity_pose
	.type set_entity_pose,@function
set_entity_pose:
	push 1
	pop rcx
	.byte 0xe9,0x00,0x00,0x00,0x00
	.size set_entity_pose, . - set_entity_pose
.endif

// Builds a matrix from position and rotation and writes it to the entity.
.ifndef FROM_C_set_entity_pose_with_flag
	.section .text.set_entity_pose_with_flag,"ax",@progbits
	.globl set_entity_pose_with_flag
	.type set_entity_pose_with_flag,@function
set_entity_pose_with_flag:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 72
	lea r15, [rbp - 96]
	mov ebx, ecx
	mov r14, rdi
	mov rcx, r15
	call build_world_matrix
	mov rdi, r14
	mov rsi, r15
	mov edx, ebx
	call set_entity_matrix_direct
	add rsp, 72
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size set_entity_pose_with_flag, . - set_entity_pose_with_flag
.endif

// Returns the ring index of the latest frame not after the given time.
.ifndef FROM_C_find_history_frame_at_time
	.section .text.find_history_frame_at_time,"ax",@progbits
	.globl find_history_frame_at_time
	.type find_history_frame_at_time,@function
find_history_frame_at_time:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	cmp dword ptr [rdi + 2436], 0
	je .L1a70de
	mov ebx, dword ptr [rdi + 2432]
	mov r14, rsi
	mov r15, rdi
	mov r12d, 302
.L1a70b9:
	movsxd rax, ebx
	cmp qword ptr [r15 + 8*rax], r14
	jbe .L1a70e1
	mov rdi, r15
	call get_oldest_history_index
	cmp ebx, eax
	je .L1a70e1
	add ebx, 301
	mov eax, ebx
	cdq
	idiv r12d
	mov ebx, edx
	jmp .L1a70b9
.L1a70de:
	push -1
	pop rbx
.L1a70e1:
	mov eax, ebx
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size find_history_frame_at_time, . - find_history_frame_at_time
.endif

// Finds the two recorded frames around a time and the blend factor.
.ifndef FROM_C_find_history_blend_frames
	.section .text.find_history_blend_frames,"ax",@progbits
	.globl find_history_blend_frames
	.type find_history_blend_frames,@function
find_history_blend_frames:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 72
	lea rax, [rdi + 2448]
	mov r13d, ecx
	xor r14d, r14d
	mov qword ptr [rbp - 96], r9
	mov qword ptr [rbp - 88], r8
	mov qword ptr [rbp - 64], rsi
	mov qword ptr [rbp - 56], rdi
	mov dword ptr [rbp - 44], ecx
	mov qword ptr [rbp - 80], rax
	movsxd rax, edx
	shl rax, 5
	lea r15, [rdi + rax + 2448]
	mov qword ptr [rbp - 72], rax
.L1a7134:
	mov ecx, r13d
	imul r12, rcx, 928
	mov qword ptr [rbp - 104], rcx
	mov ebx, dword ptr [r15 + r12 + 8]
	test ebx, ebx
	jne .L1a717a
	mov rdi, qword ptr [rbp - 56]
	call get_oldest_history_index
	cmp r13d, eax
	je .L1a717a
	cmp r14d, 2
	ja .L1a717a
	add r13d, 301
	xor edx, edx
	mov ecx, 302
	inc r14d
	mov eax, r13d
	div ecx
	mov r13d, edx
	jmp .L1a7134
.L1a717a:
	mov rax, qword ptr [rbp - 56]
	mov edx, dword ptr [rbp - 44]
	add r12, r15
	xor esi, esi
	mov edi, 302
	mov ecx, dword ptr [rax + 2432]
	mov r14d, edx
.L1a7194:
	cmp r14d, ecx
	je .L1a71bc
	cmp esi, 3
	ja .L1a71bc
	inc r14d
	xor edx, edx
	inc esi
	mov eax, r14d
	div edi
	mov r14d, edx
	imul rax, r14, 928
	cmp dword ptr [r15 + rax + 8], 0
	je .L1a7194
.L1a71bc:
	xor edx, edx
	mov r15d, r14d
	mov eax, 0
	cmp r14d, dword ptr [rbp - 44]
	je .L1a71e8
	mov rsi, qword ptr [rbp - 80]
	add rsi, qword ptr [rbp - 72]
	imul rax, r15, 928
	mov rdi, r12
	add rsi, rax
	call is_same_record_key
	xor edx, edx
.L1a71e8:
	cmp r13d, dword ptr [rbp - 44]
	sete cl
	test ebx, ebx
	je .L1a7287
	or cl, al
	test cl, 1
	je .L1a7287
	mov rcx, qword ptr [rbp - 88]
	vxorps xmm0, xmm0, xmm0
	test al, al
	mov rax, qword ptr [rbp - 96]
	cmove r14d, r13d
	mov dword ptr [rcx], r13d
	mov dword ptr [rax], r14d
	je .L1a727c
	mov rax, qword ptr [rbp - 56]
	mov rcx, qword ptr [rbp - 104]
	mov rdx, qword ptr [rbp - 64]
	mov rax, qword ptr [rax + 8*rcx]
	sub rdx, rax
	jbe .L1a727c
	js .L1a723a
	vcvtsi2ss xmm0, xmm15, rdx
	jmp .L1a724f
.L1a723a:
	mov rcx, rdx
	and edx, 1
	shr rcx
	or rdx, rcx
	vcvtsi2ss xmm0, xmm15, rdx
	vaddss xmm0, xmm0, xmm0
.L1a724f:
	mov rcx, qword ptr [rbp - 56]
	mov rcx, qword ptr [rcx + 8*r15]
	sub rcx, rax
	js .L1a7263
	vcvtsi2ss xmm1, xmm15, rcx
	jmp .L1a7278
.L1a7263:
	mov rax, rcx
	and ecx, 1
	shr rax
	or rcx, rax
	vcvtsi2ss xmm1, xmm15, rcx
	vaddss xmm1, xmm1, xmm1
.L1a7278:
	vdivss xmm0, xmm0, xmm1
.L1a727c:
	mov rax, qword ptr [rbp + 16]
	vmovss dword ptr [rax], xmm0
	push 1
	pop rdx
.L1a7287:
	mov eax, edx
	add rsp, 72
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size find_history_blend_frames, . - find_history_blend_frames
.endif

// Removes ped wound entries newer than the playback time.
.ifndef FROM_C_remove_wounds_after_time
	.section .text.remove_wounds_after_time,"ax",@progbits
	.globl remove_wounds_after_time
	.type remove_wounds_after_time,@function
remove_wounds_after_time:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov ebx, esi
	call get_vehicle_type_data
	test rax, rax
	je .L1a7311
	mov esi, dword ptr [rax + 5140]
	mov r14, rax
	test esi, esi
	je .L1a7311
	dec esi
	mov rdi, r14
	call get_vehicle_part_definition
	test rax, rax
	je .L1a7311
	cmp dword ptr [rax + 96], ebx
	jbe .L1a7311
	mov eax, GAME_CODE_401050
	mov edi, GAME_EAB6F10
	call rax
	xor r15d, r15d
	mov r12d, GAME_CODE_302FFA0
.L1a72e5:
	mov rdi, r14
	mov esi, r15d
	call get_vehicle_part_definition
	test rax, rax
	je .L1a731a
	cmp dword ptr [rax + 96], ebx
	jbe .L1a730c
	mov rdi, r14
	mov rsi, rax
	call r12
	inc dword ptr [rip + rewind_int_2f5ff8]
	dec r15d
.L1a730c:
	inc r15d
	jmp .L1a72e5
.L1a7311:
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
.L1a731a:
	mov eax, GAME_CODE_401000
	mov edi, GAME_EAB6F10
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	jmp rax
	.size remove_wounds_after_time, . - remove_wounds_after_time
.endif

// Unsure: retries bringing back a ped's recorded state and notes its type flags.
.ifndef FROM_C_recreate_removed_ped_state
	.section .text.recreate_removed_ped_state,"ax",@progbits
	.globl recreate_removed_ped_state
	.type recreate_removed_ped_state,@function
recreate_removed_ped_state:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 120
	xor r15d, r15d
	cmp dword ptr [rdi + 2102268], 0
	je .L1a76b0
	movsxd rbx, esi
	mov r12, rdi
	mov al, byte ptr [rdi + rbx + 2102280]
	cmp al, 7
	ja .L1a76b0
	mov r13, rcx
	mov r14, rdx
	test al, al
	je .L1a737f
	test dword ptr [GAME_EB99614], 7
	jne .L1a76b0
.L1a737f:
	call has_free_task_slots
	test eax, eax
	je .L1a76b0
	dec dword ptr [r12 + 2102268]
	inc byte ptr [r12 + rbx + 2102280]
	mov eax, GAME_CODE_9E7D50
	mov edi, dword ptr [r14 + 156]
	call rax
	mov rdi, r14
	mov qword ptr [rbp - 96], rax
	call get_model_fragment_data
	mov edi, GAME_B4F6398
	mov r15, rax
	call read_game_global_pointer
	vmovups xmm0, xmmword ptr [r13]
	mov qword ptr [rbp - 80], rax
	mov eax, dword ptr [r14 + 156]
	mov qword ptr [rbp - 56], rax
	vmovaps xmmword ptr [rbp - 144], xmm0
	and qword ptr [rbp - 128], 0
	mov qword ptr [rbp - 120], 1
	push 77
	pop rsi
	mov rdi, r14
	call get_entity_component_data
	xor r12d, r12d
	test rax, rax
	je .L1a7411
	add rax, 32
	mov rdi, rax
	call read_pointer_safely
	mov rbx, rax
	jmp .L1a7413
.L1a7411:
	xor ebx, ebx
.L1a7413:
	mov rax, qword ptr [rbp - 56]
	mov rdi, rbx
	mov qword ptr [rbp - 72], r13
	mov qword ptr [rbp - 104], r14
	and eax, 131071
	mov qword ptr [rbp - 56], rax
	call is_valid_pointer
	mov dword ptr [rbp - 48], eax
	test eax, eax
	je .L1a743e
	mov r12d, dword ptr [rbx + 288]
.L1a743e:
	mov qword ptr [rbp - 64], r12
	mov qword ptr [rbp - 88], rbx
	push -1
	pop r12
	mov ebx, 131071
.L1a744f:
	test r15, r15
	lea r13d, [r12 + 1]
	setne al
	cmp r13d, 16
	setb r14b
	and r14b, al
	cmp r14b, 1
	jne .L1a748b
	mov rdi, r15
	mov esi, r13d
	call get_vehicle_seat_occupant
	mov rcx, qword ptr [rbp - 104]
	mov ecx, dword ptr [rcx + 156]
	and ecx, ebx
	cmp eax, ecx
	je .L1a748b
	mov r12d, r13d
	jmp .L1a744f
.L1a748b:
	mov rsi, qword ptr [rbp - 72]
	mov edi, NATIVE_WAS_PED_KNOCKED_OUT
	call call_entity_query_native
	test al, 1
	je .L1a74b1
	lea rsi, [rbp - 144]
	push 2
	pop rdx
	mov edi, NATIVE_REMOVE_KNOCKED_OUT_STATE
	call call_native_no_result_buffer
.L1a74b1:
	mov eax, GAME_CODE_401050
	mov edi, GAME_EAB6F10
	call rax
	mov rax, qword ptr [rbp - 96]
	mov rdx, qword ptr [rbp - 88]
	test rax, rax
	je .L1a74d2
	mov cl, byte ptr [rax + 16]
	mov byte ptr [rbp - 41], cl
	jmp .L1a74d6
.L1a74d2:
	mov byte ptr [rbp - 41], -1
.L1a74d6:
	mov rsi, qword ptr [rbp - 80]
	mov rdi, qword ptr [rbp - 56]
	cmp dword ptr [rbp - 48], 0
	mov r13b, byte ptr [rsi + rdi]
	je .L1a74fb
	mov r8d, dword ptr [rdx + 168]
	mov rcx, qword ptr [rbp - 64]
	mov dword ptr [rdx + 288], ecx
	jmp .L1a74fe
.L1a74fb:
	xor r8d, r8d
.L1a74fe:
	test rax, rax
	je .L1a7507
	mov byte ptr [rax + 16], -1
.L1a7507:
	movzx eax, r13b
	cmp al, 6
	push 5
	pop rcx
	cmovae ecx, eax
	cmp r8d, 5
	mov dword ptr [rbp - 64], r8d
	setb al
	and al, byte ptr [rbp - 48]
	mov byte ptr [rsi + rdi], cl
	cmp al, 1
	jne .L1a7532
	mov dword ptr [rdx + 168], 5
.L1a7532:
	cmp r13b, 5
	lea rsi, [rbp - 144]
	setb bl
	push 2
	pop rdx
	mov edi, NATIVE_RESURRECT_PED
	call call_native_no_result_buffer
	mov rcx, qword ptr [rbp - 80]
	mov rdx, qword ptr [rbp - 56]
	cmp byte ptr [rcx + rdx], 5
	setae al
	and al, bl
	mov rbx, qword ptr [rbp - 88]
	cmp al, 1
	jne .L1a7579
	cmp dword ptr [rbp - 48], 0
	mov byte ptr [rcx + rdx], r13b
	je .L1a7579
	mov eax, dword ptr [rbp - 64]
	mov dword ptr [rbx + 168], eax
.L1a7579:
	mov rax, qword ptr [rbp - 96]
	test rax, rax
	je .L1a758e
	cmp byte ptr [rax + 16], -1
	jne .L1a758e
	mov cl, byte ptr [rbp - 41]
	mov byte ptr [rax + 16], cl
.L1a758e:
	mov eax, GAME_CODE_401000
	mov edi, GAME_EAB6F10
	call rax
	mov r13, qword ptr [rbp - 104]
	mov rdi, r13
	call get_entity_population_type
	cmp al, 3
	jb .L1a75d6
	inc dword ptr [rip + rewind_int_2f5ff0]
	mov rdi, r13
	call get_entity_population_type
	cmp dword ptr [rbp - 48], 0
	movzx eax, al
	je .L1a7673
	mov ebx, dword ptr [rbx + 168]
	and ebx, 15
	shl ebx, 8
	jmp .L1a7678
.L1a75d6:
	mov rdi, r13
	call is_ped_safe_to_use
	test r15, r15
	je .L1a75f2
	test eax, eax
	je .L1a75f2
	mov rdi, qword ptr [rbp - 72]
	call call_entity_task_native
	jmp .L1a7612
.L1a75f2:
	mov rdi, r13
	call is_ped_safe_to_use
	test eax, eax
	je .L1a7612
	lea rsi, [rbp - 144]
	push 4
	pop rdx
	mov edi, NATIVE_CLEAR_PED_TASKS_IMMEDIATELY
	call call_native_no_result_buffer
.L1a7612:
	lea rsi, [rbp - 144]
	push 2
	pop rdx
	mov edi, NATIVE_CLEAR_ENTITY_LAST_DAMAGE_ENTITY
	call call_native_no_result_buffer
	test r14b, r14b
	je .L1a7667
	mov rdi, r13
	call get_model_fragment_data
	test rax, rax
	jne .L1a7667
	mov rdi, r15
	xor esi, esi
	call is_live_vehicle_pointer
	test eax, eax
	je .L1a7667
	lea rbx, [rbp - 160]
	mov rdi, r15
	mov rsi, rbx
	call get_entity_script_handle
	mov rdi, qword ptr [rbp - 72]
	mov rsi, rbx
	mov edx, r12d
	call warp_body_into_seat
.L1a7667:
	inc dword ptr [rip + rewind_int_2f6000]
	push 1
	pop r15
	jmp .L1a76b0
.L1a7673:
	mov ebx, 3840
.L1a7678:
	mov rdi, r13
	or ebx, eax
	call is_ped_safe_to_use
	mov r14d, eax
	mov edi, GAME_CODE_48DB50
	mov rsi, r13
	shl r14d, 12
	or r14d, ebx
	call get_ped_component
	xor ecx, ecx
	test rax, rax
	setne cl
	xor r15d, r15d
	shl ecx, 13
	or ecx, r14d
	mov dword ptr [rip + rewind_int_2f5ffc], ecx
.L1a76b0:
	mov eax, r15d
	add rsp, 120
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size recreate_removed_ped_state, . - recreate_removed_ped_state
.endif

// Turns off a ped's own behaviour before it is replayed.
.ifndef FROM_C_suspend_ped_for_playback
	.section .text.suspend_ped_for_playback,"ax",@progbits
	.globl suspend_ped_for_playback
	.type suspend_ped_for_playback,@function
suspend_ped_for_playback:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov rbx, rdi
	mov rdi, rsi
	mov r14, rsi
	call get_entity_model_extra_data
	test rax, rax
	je .L1a76ff
	test byte ptr [rax + 16], 16
	jne .L1a76ff
	push 3
	pop rdx
	push 1
	pop rcx
	mov edi, NATIVE_SET_BLOCKING_OF_NON_TEMPORARY_EVENTS
	mov rsi, rbx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	mov byte ptr [rbx + 65], 1
.L1a76ff:
	add rbx, 48
	mov rdi, r14
	xor esi, esi
	mov rdx, rbx
	pop rbx
	pop r14
	pop rbp
	jmp set_entity_suspended_for_rewind
	.size suspend_ped_for_playback, . - suspend_ped_for_playback
.endif

// Removes entities and records created after the playback time.
.ifndef FROM_C_remove_effects_after_time
	.section .text.remove_effects_after_time,"ax",@progbits
	.globl remove_effects_after_time
	.type remove_effects_after_time,@function
remove_effects_after_time:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 72
	lea r12, [rbp - 48]
	mov r15, rsi
	mov rbx, rdi
	xor r14d, r14d
	lea r13, [rbp - 80]
	vmovaps xmmword ptr [rbp - 64], xmm0
	mov dword ptr [rbp - 44], edx
	mov dword ptr [r12], ecx
.L1a795d:
	cmp r14, 1024
	je .L1a79c3
	mov edi, dword ptr [rbx + r14 + 2020032]
	test edi, edi
	je .L1a79bd
	cmp qword ptr [rbx + r14 + 2020024], r15
	jbe .L1a79bd
	cmp dword ptr [rbp - 48], 0
	je .L1a79bd
	call get_entity_by_script_index
	test rax, rax
	je .L1a79b4
	mov rdi, rax
	mov rsi, r13
	mov rdx, r12
	call get_entity_handle_limited
	test eax, eax
	je .L1a79b4
	mov edi, NATIVE_REMOVE_PICKUP
	mov rsi, r13
	push 2
	pop rdx
	call call_native_no_result_buffer
	inc dword ptr [rip + rewind_int_2f6010]
.L1a79b4:
	and dword ptr [rbx + r14 + 2020032], 0
.L1a79bd:
	add r14, 16
	jmp .L1a795d
.L1a79c3:
	test dword ptr [GAME_EB99614], 7
	je .L1a79d9
	cmp dword ptr [rbx + 2440], 0
	jne .L1a7a09
.L1a79d9:
	vmovaps xmm0, xmmword ptr [rbp - 64]
	mov eax, dword ptr [rbp - 44]
	lea rdi, [rbp - 104]
	vmovlps qword ptr [rdi], xmm0
	vextractps dword ptr [rdi + 8], xmm0, 2
	mov dword ptr [rdi + 12], 1112014848
	mov eax, dword ptr [rbx + 4*rax + 2015552]
	mov dword ptr [rdi + 16], eax
	push 1
	pop rsi
	call flag_nearby_records_for_removal
.L1a7a09:
	add rsp, 72
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size remove_effects_after_time, . - remove_effects_after_time
.endif

// Returns the ring index of the oldest stored frame.
.ifndef FROM_C_get_oldest_history_index
	.section .text.get_oldest_history_index,"ax",@progbits
	.globl get_oldest_history_index
	.type get_oldest_history_index,@function
get_oldest_history_index:
	mov eax, dword ptr [rdi + 2432]
	sub eax, dword ptr [rdi + 2436]
	mov ecx, 302
	add eax, 303
	cdq
	idiv ecx
	mov eax, edx
	ret
	.size get_oldest_history_index, . - get_oldest_history_index
.endif

// Marks newer game records near saved positions for removal.
.ifndef FROM_C_flag_nearby_records_for_removal
	.section .text.flag_nearby_records_for_removal,"ax",@progbits
	.globl flag_nearby_records_for_removal
	.type flag_nearby_records_for_removal,@function
flag_nearby_records_for_removal:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov eax, dword ptr [GAME_D5836E4]
	mov ecx, 2500
	mov qword ptr [rbp - 64], rdi
	cmp eax, ecx
	cmovb ecx, eax
	mov dword ptr [rbp - 48], ecx
	test esi, esi
	je .L1a7af6
	mov eax, esi
	mov ebx, GAME_D5836F0
	xor r13d, r13d
	sar eax, 31
	andn eax, eax, esi
	mov qword ptr [rbp - 56], rax
.L1a7a7b:
	cmp r13d, dword ptr [rbp - 48]
	je .L1a7af6
	mov al, byte ptr [rbx + 199]
	and al, -2
	cmp al, 2
	je .L1a7aea
	mov al, byte ptr [rbx + 604]
	mov byte ptr [rbp - 41], al
	test al, 1
	jne .L1a7aea
	mov r12, qword ptr [rbp - 56]
	mov r15, qword ptr [rbp - 64]
	lea r14, [rbx + 112]
.L1a7aa6:
	sub r12, 1
	jb .L1a7aea
	mov eax, dword ptr [rbx + 640]
	cmp eax, dword ptr [r15 + 16]
	js .L1a7ad3
	mov rdi, r14
	mov rsi, r15
	call get_distance_squared
	vmovss xmm1, dword ptr [r15 + 12]
	vmulss xmm1, xmm1, xmm1
	vucomiss xmm1, xmm0
	ja .L1a7ad9
.L1a7ad3:
	add r15, 20
	jmp .L1a7aa6
.L1a7ad9:
	mov al, byte ptr [rbp - 41]
	or al, 1
	mov byte ptr [rbx + 604], al
	inc dword ptr [rip + rewind_int_2f6014]
.L1a7aea:
	inc r13d
	add rbx, 656
	jmp .L1a7a7b
.L1a7af6:
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size flag_nearby_records_for_removal, . - flag_nearby_records_for_removal
.endif

// Reads one byte of the history frame at an offset from the current one.
.ifndef FROM_C_get_history_frame_byte
	.section .text.get_history_frame_byte,"ax",@progbits
	.globl get_history_frame_byte
	.type get_history_frame_byte,@function
get_history_frame_byte:
	add esi, dword ptr [rdi + 8]
	mov rcx, qword ptr [rdi]
	mov edi, 302
	lea eax, [rsi + rdi]
	cdq
	idiv edi
	movsxd rax, edx
	imul rax, rax, 80
	movzx eax, byte ptr [rcx + rax + 2548]
	ret
	.size get_history_frame_byte, . - get_history_frame_byte
.endif

// Zeroes array entries whose time is later than a limit.
.ifndef FROM_C_clear_entries_newer_than
	.section .text.clear_entries_newer_than,"ax",@progbits
	.globl clear_entries_newer_than
	.type clear_entries_newer_than,@function
clear_entries_newer_than:
	lea eax, [4*rdx]
	movabs r8, 562945658454016
.L1a8219:
	sub esi, 1
	jb .L1a8239
	cmp dword ptr [rdi], ecx
	jbe .L1a8234
	and dword ptr [rdi], 0
	inc dword ptr [rip + rewind_int_2f6030]
	cmp edx, 3
	jne .L1a8234
	mov qword ptr [rdi + 4], r8
.L1a8234:
	add rdi, rax
	jmp .L1a8219
.L1a8239:
	ret
	.size clear_entries_newer_than, . - clear_entries_newer_than
.endif

// Removes ped blood and damage entries newer than the playback time.
.ifndef FROM_C_trim_ped_damage_history
	.section .text.trim_ped_damage_history,"ax",@progbits
	.globl trim_ped_damage_history
	.type trim_ped_damage_history,@function
trim_ped_damage_history:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov dword ptr [rbp - 44], esi
	mov rsi, rdi
	mov edi, GAME_AC6080
	call get_ped_component
	test rax, rax
	je .L1a828a
	lea rdi, [rax + 1192]
	mov r14, rax
	call read_pointer_safely
	mov edi, GAME_E0ECE68
	mov r15, rax
	call read_game_global_pointer
	test rax, rax
	je .L1a828a
	cmp dword ptr [rax + 696], 2636
	jae .L1a8299
.L1a828a:
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L1a8299:
	lea rdi, [r14 + 16]
	push 1
	pop rdx
	mov ebx, dword ptr [rbp - 44]
	mov esi, 292
	mov ecx, ebx
	call clear_entries_newer_than
	mov rdi, r14
	add rdi, 1232
	push 117
	pop rsi
	push 3
	pop rdx
	mov ecx, ebx
	call clear_entries_newer_than
	xor r12d, r12d
	mov ebx, 604
	mov r13, r15
.L1a82d1:
	mov rdi, r15
	call is_valid_pointer
	test eax, eax
	je .L1a828a
	cmp r12d, 3
	ja .L1a828a
	movzx eax, word ptr [r14 + 1200]
	cmp r12d, eax
	jae .L1a828a
	xor esi, esi
	mov eax, 150
	cmp dword ptr [r13 + 600], eax
	jb .L1a8305
	mov esi, 150
.L1a8305:
	mov rdi, r13
	push 1
	pop rdx
	mov ecx, dword ptr [rbp - 44]
	call clear_entries_newer_than
	inc r12d
	add r13, rbx
	add r15, rbx
	jmp .L1a82d1
	.size trim_ped_damage_history, . - trim_ped_damage_history
.endif
