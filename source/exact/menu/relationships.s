// The exact code of menu/relationships.c, function by function. Assembled, it is byte for byte what the original has.
	.include "menu/names.inc"
	.intel_syntax noprefix

// Checks conditions, picks the partner's home and sets a route there with a notice.
.ifndef FROM_C_start_intimacy_route
	.section .text.start_intimacy_route,"ax",@progbits
	.globl start_intimacy_route
	.type start_intimacy_route,@function
start_intimacy_route:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 184
	mov edi, GAME_C71F340
	call read_game_global_pointer
	and dword ptr [rbp - 56], 0
	and qword ptr [rbp - 64], 0
	and dword ptr [rip + int_2ee668], 0
	vxorps xmm0, xmm0, xmm0
	vmovaps xmmword ptr [rbp - 96], xmm0
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [rbp - 160], ymm0
	vxorps xmm0, xmm0, xmm0
	test rax, rax
	je .L160d64
	cmp byte ptr [rax + 400], 0
	je .L160d70
.L160d64:
	xor ebx, ebx
	vxorps xmm1, xmm1, xmm1
	vxorps xmm2, xmm2, xmm2
	jmp .L160d98
.L160d70:
	mov edi, NATIVE_CONDITION_IS_ACTIVE
	mov esi, 23145915
	vzeroupper
	call call_native_one_argument
	test eax, eax
	je .L161045
.L160d8a:
	xor ebx, ebx
	vxorps xmm1, xmm1, xmm1
	vxorps xmm2, xmm2, xmm2
.L160d94:
	vxorps xmm0, xmm0, xmm0
.L160d98:
	vucomiss xmm2, xmm0
	jne .L160de1
	jp .L160de1
	vucomiss xmm1, xmm0
	jne .L160de1
	jp .L160de1
	lea rdi, [rip + aIntimacyNotNow]
	mov rsi, rbx
	xor eax, eax
	vzeroupper
	call write_log_line
	lea rdi, [rip + aIntimacyIsNotP]
	call translate_text
	mov rdi, rax
	add rsp, 184
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp set_game_text_translated
.L160de1:
	vmovss dword ptr [rbp - 44], xmm2
	vmovss dword ptr [rbp - 48], xmm1
	mov qword ptr [rbp - 120], rbx
	and qword ptr [rsp], 0
	mov edi, NATIVE_GET_RELATIONSHIP_STATE
	xor esi, esi
	xor edx, edx
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	xor ebx, ebx
	vzeroupper
	call call_native_with_arguments
	mov qword ptr [rbp - 112], rax
	cmp eax, 1
	jg .L160e20
	push 100
	pop rdi
	call set_relationship_level
.L160e20:
	lea r14, [rip + relationships_data_2419f0]
	xor r12d, r12d
.L160e2a:
	cmp r12, 4
	je .L160e73
	mov r15d, dword ptr [r14]
	mov edi, NATIVE_CONDITION_IS_ACTIVE
	mov rsi, r15
	call call_native_one_argument
	test eax, eax
	je .L160e6a
	mov edi, NATIVE_CONDITION_DEACTIVATE
	mov rsi, r15
	call call_native_one_argument
	mov edi, NATIVE_CONDITION_IS_ACTIVE
	mov rsi, r15
	call call_native_one_argument
	shl eax, 4
	inc eax
	shlx eax, eax, r12d
	or ebx, eax
.L160e6a:
	inc r12
	add r14, 4
	jmp .L160e2a
.L160e73:
	mov edi, NATIVE_STAT_MODE_IS_ACTIVE
	mov esi, 2578888412
	call call_native_one_argument
	mov r14d, eax
	lea rsi, [rbp - 96]
	push 2
	pop rdx
	mov edi, NATIVE_GET_PED_DRUNK_LEVEL
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	lea r13, [rbp - 160]
	mov edi, NATIVE_GET_PARTNER_PED
	xor esi, esi
	xor edx, edx
	mov r12, rax
	mov rcx, r13
	call call_native_with_result
	mov rdi, r13
	call get_entity_from_handle
	test rax, rax
	je .L160f62
	mov qword ptr [rbp - 104], r12
	lea rsi, [rbp - 160]
	push 1
	pop rdx
	lea r13, [rbp - 172]
	mov edi, NATIVE_GET_ENTITY_COORDS
	mov rcx, r13
	call call_native_vector_result
	vmovss xmm0, dword ptr [rip + int_2400c4]
	lea rdi, [rbp - 80]
	mov rsi, r13
	call is_within_flat_distance
	test eax, eax
	je .L160f1c
	vmovss xmm0, dword ptr [rip + int_240a00]
	lea rdi, [rbp - 80]
	lea rsi, [rbp - 64]
	call is_within_flat_distance
	or r14d, eax
.L160f1c:
	lea r13, [rbp - 160]
	push 2
	pop r15
	mov edi, NATIVE_GET_PED_DRUNK_LEVEL
	mov rsi, r13
	mov edx, r15d
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	mov r12, rax
	mov edi, NATIVE_RESET_PED_DRUNKNESS
	mov rsi, r13
	mov edx, r15d
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	shl r12d, 4
	or r12d, dword ptr [rbp - 104]
	call call_native_int
.L160f62:
	mov dword ptr [rip + intimacy_route_choice], 0
	lea rsi, [rbp - 96]
	push 2
	pop rdx
	mov edi, NATIVE_RESET_PED_DRUNKNESS
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	vmovd xmm0, dword ptr [rbp - 44]
	vmovd xmm1, dword ptr [rbp - 48]
	mov r8d, dword ptr [rbp - 56]
	and qword ptr [rsp], 0
	vmovd edx, xmm0
	vmovd ecx, xmm1
	push 4
	pop rsi
	mov edi, NATIVE_SET_NEW_WAYPOINT_AT_COORD
	xor r9d, r9d
	call call_native_with_arguments
	xor eax, eax
	test r14d, r14d
	lea rcx, [rip + aRouteHomeSetFi]
	lea r13, [rip + aRouteSetGoHome]
	movsxd rdx, ebx
	lea rdi, [rip + aIntimacyLevelD]
	mov r8d, r14d
	sete al
	cmove r13, rcx
	movsxd rcx, r12d
	or eax, 2
	mov dword ptr [rip + int_2ee668], eax
	mov eax, 27000
	add eax, dword ptr [rip + menu_frame_counter]
	mov dword ptr [rip + int_2ee670], eax
	mov eax, dword ptr [rip + menu_frame_counter]
	vcvttss2si esi, dword ptr [rbp - 48]
	add eax, 15
	mov dword ptr [rip + int_2ee66c], eax
	vcvttss2si eax, dword ptr [rbp - 44]
	mov dword ptr [rsp + 8], esi
	mov dword ptr [rsp], eax
	xor eax, eax
	mov r9, qword ptr [rbp - 120]
	mov rsi, qword ptr [rbp - 112]
	call write_log_line
	mov rdi, r13
	call translate_text
	mov rdi, rax
	call set_game_text_translated
	add rsp, 184
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L161045:
	lea rdi, [rbp - 96]
	lea rsi, [rbp - 80]
	call get_player_position
	test eax, eax
	je .L160d8a
	vmovss xmm0, dword ptr [rbp - 72]
	vmovsd xmm1, qword ptr [rbp - 80]
	lea rsi, [rbp - 192]
	mov r8d, 2578888412
	add r8, 215962312
	vmovsd qword ptr [rsi], xmm1
	vmovss dword ptr [rsi + 8], xmm0
	and dword ptr [rsi + 12], 0
	push 5
	pop rdx
	push 1
	pop r9
	mov edi, NATIVE_FIND_CLOSEST_LOCATION_OF_TYPE_WITH_FLAG
	mov ecx, 2139095040
	call call_native_int
	mov ebx, 4294967295
	and rbx, rax
	je .L160d8a
	lea rsi, [rbp - 208]
	lea r14, [rbp - 64]
	mov edi, NATIVE_GET_LOCATION_BLIP_COORDS
	xor edx, edx
	mov qword ptr [rsi], rbx
	and qword ptr [rsi + 8], 0
	mov rcx, r14
	call call_native_vector_result
	vmovss xmm2, dword ptr [r14]
	vmovss xmm1, dword ptr [r14 + 4]
	jmp .L160d94
	.size start_intimacy_route, . - start_intimacy_route
.endif

// Sets the relationship value, temporarily widening its limits.
.ifndef FROM_C_set_relationship_level
	.section .text.set_relationship_level,"ax",@progbits
	.globl set_relationship_level
	.type set_relationship_level,@function
set_relationship_level:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 72
	mov r12d, edi
	mov edi, GAME_C71F340
	call read_game_global_pointer
	test rax, rax
	je .L16123b
	mov ebx, dword ptr [rax + 392]
	mov r13d, dword ptr [rax + 396]
	mov r15, rax
	mov al, byte ptr [rax + 401]
	vxorps xmm0, xmm0, xmm0
	lea rdi, [rip + aRelSetCapDLowD]
	xor r14d, r14d
	vmovaps xmmword ptr [rbp - 64], xmm0
	mov byte ptr [rbp - 41], al
	movzx ecx, al
	mov esi, ebx
	mov edx, r13d
	xor eax, eax
	call write_log_line
	cmp r12d, ebx
	mov qword ptr [rbp - 80], rbx
	setg al
	cmp r12d, r13d
	setl bl
	or bl, al
	cmp bl, 1
	jne .L161195
	mov qword ptr [rbp - 72], r13
	lea r13, [rbp - 64]
	mov qword ptr [r13], 100
	push 1
	pop rdx
	lea rcx, [rbp - 112]
	mov edi, NATIVE_SET_RELATIONSHIP_VALUE_UPPER_BOUND
	mov rsi, r13
	call call_native_guarded
	and qword ptr [r13], 0
	mov rsi, r13
	mov r13, qword ptr [rbp - 72]
	mov edi, NATIVE_SET_RELATIONSHIP_VALUE_LOWER_BOUND
	push 1
	pop rdx
	lea rcx, [rbp - 112]
	call call_native_guarded
.L161195:
	mov eax, r12d
	lea rsi, [rbp - 64]
	mov byte ptr [r15 + 401], 0
	mov qword ptr [rsi], rax
	and qword ptr [rsi + 8], 0
	push 2
	pop rdx
	lea rcx, [rbp - 112]
	mov edi, NATIVE_SET_RELATIONSHIP_VALUE
	call call_native_guarded
	cmp r12d, 21
	jl .L1611db
	cmp r12d, 61
	jae .L1611cf
	push 1
	pop r14
	jmp .L1611db
.L1611cf:
	cmp r12d, 86
	push 3
	pop r14
	sbb r14d, 0
.L1611db:
	mov dword ptr [rip + int_2caf98], r14d
	mov eax, dword ptr [rip + menu_frame_counter]
	mov cl, byte ptr [rbp - 41]
	add eax, 10
	mov dword ptr [rip + int_2ee664], eax
	mov byte ptr [r15 + 401], cl
	test bl, bl
	je .L16123b
	mov rax, qword ptr [rbp - 80]
	lea r15, [rbp - 64]
	mov qword ptr [r15], rax
	push 1
	pop r14
	lea r12, [rbp - 112]
	mov edi, NATIVE_SET_RELATIONSHIP_VALUE_UPPER_BOUND
	mov rsi, r15
	mov edx, r14d
	mov rcx, r12
	call call_native_guarded
	mov edi, NATIVE_SET_RELATIONSHIP_VALUE_LOWER_BOUND
	mov rsi, r15
	mov edx, r14d
	mov rcx, r12
	mov qword ptr [r15], r13
	call call_native_guarded
.L16123b:
	add rsp, 72
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size set_relationship_level, . - set_relationship_level
.endif
