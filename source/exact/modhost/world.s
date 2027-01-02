// The exact code of modhost/world.c, function by function. Assembled, it is byte for byte what the original has.
	.include "modhost/names.inc"
	.intel_syntax noprefix

// Implements worldGetNear, collecting entities near with their distances.
.ifndef FROM_C_get_nearby_world_entities
	.section .text.get_nearby_world_entities,"ax",@progbits
	.globl get_nearby_world_entities
	.type get_nearby_world_entities,@function
get_nearby_world_entities:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rsi
	push rdi
	push rbx
	sub rsp, 280
	movaps xmmword ptr [rbp - 80], xmm15
	movaps xmmword ptr [rbp - 96], xmm14
	movaps xmmword ptr [rbp - 112], xmm13
	movaps xmmword ptr [rbp - 128], xmm12
	movaps xmmword ptr [rbp - 144], xmm11
	movaps xmmword ptr [rbp - 160], xmm10
	movaps xmmword ptr [rbp - 176], xmm9
	movaps xmmword ptr [rbp - 192], xmm8
	movaps xmmword ptr [rbp - 208], xmm7
	movaps xmmword ptr [rbp - 224], xmm6
	mov qword ptr [rbp - 240], r9
	mov r14, rdx
	mov r12, rcx
	mov ebx, dword ptr [rbp + 48]
	cmp byte ptr [rip + world_byte_2a6a58], 1
	jne .L57689
	mov rax, qword ptr [rip + world_long_2a6a50]
.L574f2:
	xor r15d, r15d
	test ebx, ebx
	jle .L57630
	cmp qword ptr [rbp - 240], 0
	je .L57630
	test r14, r14
	je .L57630
	lea rcx, [rip + data_189d80]
	cmp r12, rcx
	jne .L57630
	test rax, rax
	je .L57630
	mov esi, 500
	cmp ebx, esi
	cmovl esi, ebx
	mov dword ptr [rsp + 32], esi
	lea r9, [rip + world_data_2a6a60]
	xor r15d, r15d
	xor ecx, ecx
	mov rdx, r14
	call rax
	cmp eax, esi
	cmovl esi, eax
	test esi, esi
	jle .L57630
	mov eax, esi
	mov qword ptr [rbp - 232], rax
	xor ebx, ebx
	xor r15d, r15d
.L57567:
	mov r12, rbx
	shl r12, 4
	lea rax, [rip + world_data_2a6a60]
	add r12, rax
	mov rdi, r12
	call get_person_object_of_handle
	test rax, rax
	je .L57620
	mov r13, rax
	movaps xmm0, xmmword ptr [r12]
	movaps xmmword ptr [rbp - 288], xmm0
	mov qword ptr [rbp - 272], 0
	movabs rdi, 7810943464322015481
	lea rsi, [rbp - 288]
	mov edx, 3
	call call_game_native
	mov rcx, qword ptr [rax]
	mov qword ptr [rbp - 256], rcx
	mov eax, dword ptr [rax + 8]
	mov dword ptr [rbp - 248], eax
	xorps xmm0, xmm0
	xor eax, eax
.L575d6:
	movss xmm1, dword ptr [rbp + 4*rax - 256]
	subss xmm1, dword ptr [r14 + 4*rax]
	mulss xmm1, xmm1
	addss xmm0, xmm1
	inc rax
	cmp rax, 3
	jne .L575d6
	add r13, 2032
	movsxd rax, r15d
	inc r15d
	shl rax, 4
	mov rcx, qword ptr [rbp - 240]
	mov qword ptr [rcx + rax], r13
	movss dword ptr [rcx + rax + 8], xmm0
	mov dword ptr [rcx + rax + 12], 0
.L57620:
	inc rbx
	cmp rbx, qword ptr [rbp - 232]
	jne .L57567
.L57630:
	mov eax, r15d
	movaps xmm6, xmmword ptr [rbp - 224]
	movaps xmm7, xmmword ptr [rbp - 208]
	movaps xmm8, xmmword ptr [rbp - 192]
	movaps xmm9, xmmword ptr [rbp - 176]
	movaps xmm10, xmmword ptr [rbp - 160]
	movaps xmm11, xmmword ptr [rbp - 144]
	movaps xmm12, xmmword ptr [rbp - 128]
	movaps xmm13, xmmword ptr [rbp - 112]
	movaps xmm14, xmmword ptr [rbp - 96]
	movaps xmm15, xmmword ptr [rbp - 80]
	add rsp, 280
	pop rbx
	pop rdi
	pop rsi
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L57689:
	lea rdi, [rip + aWorldgetnear]
	movss dword ptr [rbp - 232], xmm2
	call find_script_api_function
	movss xmm2, dword ptr [rbp - 232]
	mov qword ptr [rip + world_long_2a6a50], rax
	mov byte ptr [rip + world_byte_2a6a58], 1
	jmp .L574f2
	.size get_nearby_world_entities, . - get_nearby_world_entities
.endif

// Sets weather fields and hooks the native that sets weather so it can be undone.
.ifndef FROM_C_watch_script_weather
	.section .text.watch_script_weather,"ax",@progbits
	.globl watch_script_weather
	.type watch_script_weather,@function
watch_script_weather:
	push rbp
	mov rbp, rsp
	mov qword ptr [rip + long_2d96a8], rdi
	xor eax, eax
	mov byte ptr [rip + world_byte_2d96b0], al
	mov byte ptr [rip + byte_2d96b1], al
	mov dword ptr [rdi + 165640744], 3
	mov rcx, qword ptr [rip + long_2d96a8]
	mov qword ptr [rcx + 165640752], rax
	mov rcx, qword ptr [rip + long_2d96a8]
	mov qword ptr [rcx + 139912000], rax
	mov edi, 160400552
	mov esi, 1
	call add_patched_game_range
	mov edi, 165640744
	mov esi, 16
	call add_patched_game_range
	mov edi, 139912000
	mov esi, 8
	call add_patched_game_range
	pop rbp
	.byte 0xe9,0x00,0x00,0x00,0x00
	.globl inside_5ba4d
inside_5ba4d:
	push rbp
	mov rbp, rsp
	cmp qword ptr [rip + long_2d96a8], 0
	je .L5bac3
	call is_weather_watch_possible
	mov rcx, qword ptr [rip + long_2d96a8]
	mov byte ptr [rcx + 160400552], al
	mov rax, qword ptr [rip + long_2d96a8]
	movzx ecx, word ptr [rax + 65622337]
	xor ecx, 34881
	movzx eax, byte ptr [rax + 65622339]
	xor eax, 216
	or ax, cx
	sete byte ptr [rip + byte_2d96b1]
	jne .L5bac3
	cmp byte ptr [rip + world_byte_2d96b0], 0
	jne .L5bac3
	mov byte ptr [rip + world_byte_2d96b0], 1
	lea rsi, [rip + clear_flag_on_game_object]
	movabs rdi, 141481469685575909
	call add_hook_listener
	test al, al
	je .L5bac5
.L5bac3:
	pop rbp
	ret
.L5bac5:
	lea rdi, [rip + aTheWeatherSetB]
	xor eax, eax
	pop rbp
	jmp write_log_line_cc1cc
	.size watch_script_weather, . - watch_script_weather
.endif

// Applies the police sheet changes unless the given range overlaps the game image end block.
.ifndef FROM_C_apply_police_sheets_if_outside
	.section .text.apply_police_sheets_if_outside,"ax",@progbits
	.globl apply_police_sheets_if_outside
	.type apply_police_sheets_if_outside,@function
apply_police_sheets_if_outside:
	mov rax, qword ptr [rip + long_2d96c0]
	test rax, rax
	.byte 0x74,0x2c
	cmp rax, rsi
	.byte 0x73,0x27
	add rax, 16384
	cmp rax, rdi
	.byte 0x76,0x1c
	.size apply_police_sheets_if_outside, . - apply_police_sheets_if_outside
.endif

// Writes the changed police values into the game's sheets and logs conflicts.
.ifndef FROM_C_apply_police_sheets
	.section .text.apply_police_sheets,"ax",@progbits
	.globl apply_police_sheets
	.type apply_police_sheets,@function
apply_police_sheets:
	push rbp
	mov rbp, rsp
	mov byte ptr [rip + byte_2d9ae0], 1
	call get_mod_tick_count
	mov dword ptr [rip + int_2d9ae4], eax
	pop rbp
	.byte 0xe9,0x01,0x00,0x00,0x00
	.globl inside_5bd3c
inside_5bd3c:
	ret
	.globl inside_5bd3d
inside_5bd3d:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	call get_mod_tick_count
	mov dword ptr [rip + int_2d9ae8], eax
	call get_player_handle
	lea rdi, [rbp - 72]
	mov qword ptr [rdi], rax
	mov qword ptr [rdi + 8], rdx
	call resolve_handle_pair
	mov dword ptr [rbp - 44], eax
	lea rbx, [rip + world_data_2da990]
	xor ecx, ecx
.L5bd7a:
	lea rax, [rip + world_data_2da910]
	mov qword ptr [rbp - 56], rcx
	cmp qword ptr [rax + 8*rcx], 0
	je .L5be22
	imul r14, qword ptr [rbp - 56], 224
	xor r15d, r15d
.L5bd9b:
	mov r12d, dword ptr [rbx + r15]
	mov rax, qword ptr [rip + long_2d96c0]
	add rax, r14
	mov r13d, dword ptr [r15 + rax]
	cmp r12d, r13d
	je .L5be0e
	lea rax, [rip + world_data_2da910]
	mov rcx, qword ptr [rbp - 56]
	mov rsi, qword ptr [rax + 8*rcx]
	mov edi, dword ptr [rbp - 44]
	mov edx, r15d
	mov ecx, r12d
	mov r8d, r13d
	call change_police_sheet_value
	mov ecx, dword ptr [rip + world_int_2db710]
	cmp ecx, 19
	jg .L5be0e
	inc ecx
	mov dword ptr [rip + world_int_2db710], ecx
	lea r8, [rip + data_15b0c2]
	test al, al
	jne .L5bdf7
	lea r8, [rip + aButTheGameHadC]
.L5bdf7:
	lea rdi, [rip + aPoliceSheetXFr]
	mov esi, r15d
	mov edx, r12d
	mov ecx, r13d
	xor eax, eax
	call write_log_line_cc1cc
.L5be0e:
	lea rax, [r15 + 4]
	cmp r15, 212
	mov r15, rax
	jb .L5bd9b
.L5be22:
	mov rcx, qword ptr [rbp - 56]
	inc rcx
	add rbx, 216
	cmp rcx, 16
	jne .L5bd7a
	lea rbx, [rip + world_data_2d9b00]
	mov edi, dword ptr [rbp - 44]
	mov rsi, rbx
	call read_police_sheet
	test al, al
	je .L5be96
	mov esi, dword ptr [rip + world_int_2da900]
	cmp esi, dword ptr [rip + world_int_2db714]
	je .L5beee
	mov dword ptr [rip + world_int_2db714], esi
	test esi, esi
	je .L5beb3
	mov edx, dword ptr [rip + world_int_2d9b80]
	mov ecx, dword ptr [rip + world_int_2d9b84]
	mov r8d, dword ptr [rip + world_int_2d9c40]
	mov r9d, dword ptr [rip + world_int_2d9c44]
	mov r10d, dword ptr [rip + world_int_2d9c50]
	mov r11d, dword ptr [rip + world_int_2d9c54]
	jmp .L5bec5
.L5be96:
	mov dword ptr [rip + world_int_2da900], 0
	cmp dword ptr [rip + world_int_2db714], 0
	je .L5beee
	mov dword ptr [rip + world_int_2db714], 0
.L5beb3:
	xor esi, esi
	xor edx, edx
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	xor r10d, r10d
	xor r11d, r11d
.L5bec5:
	mov eax, dword ptr [rip + world_int_2db718]
	cmp eax, 19
	jg .L5beee
	inc eax
	mov dword ptr [rip + world_int_2db718], eax
	lea rdi, [rip + aPoliceSheetsUT]
	xor eax, eax
	push r11
	push r10
	call write_log_line_cc1cc
	add rsp, 16
.L5beee:
	mov r14, qword ptr [rip + long_2d96c0]
	xor r12d, r12d
	lea r15, [rip + world_data_2da990]
.L5beff:
	lea rax, [rip + world_data_2da910]
	mov rax, qword ptr [rax + 8*r12]
	test rax, rax
	je .L5bf71
	mov ecx, dword ptr [rip + world_int_2da900]
	test rcx, rcx
	je .L5bf36
	mov rsi, rbx
	xor edx, edx
.L5bf1f:
	cmp qword ptr [rsi], rax
	je .L5bf32
	inc rdx
	add rsi, 8
	cmp rcx, rdx
	jne .L5bf1f
	jmp .L5bf36
.L5bf32:
	test edx, edx
	jns .L5bf71
.L5bf36:
	lea rax, [rip + world_data_2da910]
	mov qword ptr [rax + 8*r12], 0
	imul rdi, r12, 216
	add rdi, r15
	mov edx, 216
	xor esi, esi
	call memset
	imul rdi, r12, 224
	add rdi, r14
	mov edx, 216
	xor esi, esi
	call memset
.L5bf71:
	inc r12
	cmp r12, 16
	jne .L5beff
	mov eax, dword ptr [rip + world_int_2da900]
	test eax, eax
	je .L5c057
	xor r12d, r12d
	lea r13, [rip + world_data_2d9b00]
.L5bf92:
	mov rcx, qword ptr [r13 + 8*r12]
	lea rdx, [rip + world_data_2da910]
	xor r15d, r15d
.L5bfa1:
	cmp qword ptr [rdx], rcx
	je .L5bfb5
	inc r15
	add rdx, 8
	cmp r15, 16
	jne .L5bfa1
	jmp .L5bfba
.L5bfb5:
	test r15d, r15d
	jns .L5bfde
.L5bfba:
	lea rdx, [rip + world_data_2da910]
	xor r15d, r15d
.L5bfc4:
	cmp qword ptr [rdx], 0
	je .L5bfd9
	inc r15
	add rdx, 8
	cmp r15, 16
	jne .L5bfc4
	jmp .L5c039
.L5bfd9:
	test r15d, r15d
	js .L5c039
.L5bfde:
	imul rax, r12, 216
	lea rbx, [rax + r13]
	add rbx, 128
	mov eax, r15d
	lea rdx, [rip + world_data_2da910]
	mov qword ptr [rdx + 8*rax], rcx
	imul rdi, rax, 216
	lea rax, [rip + world_data_2da990]
	add rdi, rax
	mov edx, 216
	mov rsi, rbx
	call memcpy_import
	imul edi, r15d, 224
	add rdi, r14
	mov edx, 216
	mov rsi, rbx
	call memcpy_import
	mov eax, dword ptr [rip + world_int_2da900]
.L5c039:
	inc r12
	mov ecx, eax
	cmp r12, rcx
	jb .L5bf92
	test eax, eax
	je .L5c057
	mov eax, dword ptr [rip + int_2d9ae8]
	mov dword ptr [rip + int_2d9ae4], eax
.L5c057:
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size apply_police_sheets, . - apply_police_sheets
.endif

// Spawns an object at a position.
.ifndef FROM_C_spawnObject
	.section .text.spawnObject,"ax",@progbits
	.globl spawnObject
	.type spawnObject,@function
spawnObject:
	push rbp
	mov rbp, rsp
	push rsi
	push rdi
	sub rsp, 160
	movaps xmmword ptr [rbp - 32], xmm15
	movaps xmmword ptr [rbp - 48], xmm14
	movaps xmmword ptr [rbp - 64], xmm13
	movaps xmmword ptr [rbp - 80], xmm12
	movaps xmmword ptr [rbp - 96], xmm11
	movaps xmmword ptr [rbp - 112], xmm10
	movaps xmmword ptr [rbp - 128], xmm9
	movaps xmmword ptr [rbp - 144], xmm8
	movaps xmmword ptr [rbp - 160], xmm7
	movaps xmmword ptr [rbp - 176], xmm6
	mov rsi, r8
	movsd xmm0, qword ptr [rdx]
	movsd xmm1, qword ptr [rdx + 8]
	mov rdi, rcx
	call spawn_model_without_heading
	movaps xmm6, xmmword ptr [rbp - 176]
	movaps xmm7, xmmword ptr [rbp - 160]
	movaps xmm8, xmmword ptr [rbp - 144]
	movaps xmm9, xmmword ptr [rbp - 128]
	movaps xmm10, xmmword ptr [rbp - 112]
	movaps xmm11, xmmword ptr [rbp - 96]
	movaps xmm12, xmmword ptr [rbp - 80]
	movaps xmm13, xmmword ptr [rbp - 64]
	movaps xmm14, xmmword ptr [rbp - 48]
	movaps xmm15, xmmword ptr [rbp - 32]
	add rsp, 160
	pop rdi
	pop rsi
	pop rbp
	ret
	.size spawnObject, . - spawnObject
.endif

// Runs a command on the game's flow graph: start, stop, post or jump.
.ifndef FROM_C_flowRun
	.section .text.flowRun,"ax",@progbits
	.globl flowRun
	.type flowRun,@function
flowRun:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 136
	mov r13d, edx
	mov r15, rsi
	mov r12, rdi
	call is_on_script_thread
	test al, al
	je .L7255a
	xorps xmm0, xmm0
	movaps xmmword ptr [rbp - 64], xmm0
	test r12, r12
	lea rbx, [rip + data_15b0c2]
	cmove r12, rbx
.L723cf:
	movzx r14d, byte ptr [r12]
	cmp r14d, 9
	je .L723e0
	cmp r14d, 32
	jne .L723e5
.L723e0:
	inc r12
	jmp .L723cf
.L723e5:
	xor eax, eax
	movabs rcx, 4294967809
.L723f1:
	cmp r14b, 32
	ja .L72401
	movzx edx, r14b
	bt rcx, rdx
	jb .L72425
.L72401:
	lea rdx, [rax + 1]
	cmp rdx, 15
	ja .L72413
	mov byte ptr [rbp + rax - 64], r14b
	mov rax, rdx
.L72413:
	mov r14b, byte ptr [r12 + 1]
	inc r12
	jmp .L723f1
.L7241d:
	mov r14b, byte ptr [r12 + 1]
	inc r12
.L72425:
	cmp r14b, 32
	je .L7241d
	movzx eax, r14b
	cmp eax, 9
	je .L7241d
	xorps xmm0, xmm0
	movaps xmmword ptr [rbp - 96], xmm0
	mov qword ptr [rbp - 80], 0
	cmp byte ptr [rbp - 64], 0
	je .L72573
	lea rsi, [rip + aCtl]
	lea rdi, [rbp - 64]
	call strstr
	test eax, eax
	je .L72573
	lea rsi, [rip + aActive]
	lea rdi, [rbp - 64]
	call strstr
	test eax, eax
	je .L72584
	lea rsi, [rip + aFinished]
	lea rdi, [rbp - 64]
	call strstr
	test eax, eax
	je .L72584
	lea rsi, [rip + aArm]
	lea rdi, [rbp - 64]
	call strstr
	mov ebx, eax
	test eax, eax
	je .L7272a
.L724af:
	lea rsi, [rip + aStop]
	lea rdi, [rbp - 64]
	call strstr
	test eax, eax
	je .L72696
	lea rsi, [rip + aStart]
	lea rdi, [rbp - 64]
	call strstr
	test eax, eax
	je .L72696
	lea rsi, [rip + aPass]
	lea rdi, [rbp - 64]
	call strstr
	test eax, eax
	je .L728af
	lea rsi, [rip + aPost]
	lea rdi, [rbp - 64]
	call strstr
	test ebx, ebx
	je .L728af
	test eax, eax
	je .L728af
	lea rsi, [rip + aJump]
	lea rdi, [rbp - 64]
	call strstr
	test eax, eax
	je .L728af
	lea rsi, [rip + aFlowNothingDon]
	lea rdi, [rbp - 96]
	call append_text_to_builder
	lea rsi, [rbp - 64]
	mov rdi, rax
	call append_text_to_builder
	lea rsi, [rip + aActiveFinished]
	mov rdi, rax
	jmp .L728c8
.L7255a:
	lea rdi, [rip + aRefusedFlowrun]
	mov rsi, r15
	mov edx, r13d
	call copy_text_to_buffer
	xor ebx, ebx
	jmp .L728fd
.L72573:
	lea rdi, [rbp - 96]
	call append_flow_state_text
	mov r14d, eax
	jmp .L728d7
.L72584:
	mov rdi, r12
	call forward_to_libc_1a8
	mov r14d, eax
	xorps xmm0, xmm0
	lea rdi, [rbp - 160]
	movaps xmmword ptr [rdi], xmm0
	mov qword ptr [rdi + 16], 0
	call append_flow_state_text
	test al, al
	je .L72677
	lea rsi, [rip + aActive]
	lea rdi, [rbp - 64]
	call strstr
	test eax, eax
	jne .L725eb
	mov rsi, qword ptr [rbp - 160]
	test rsi, rsi
	cmove rsi, rbx
	lea rdi, [rbp - 96]
	call append_text_to_builder
	lea rsi, [rip + data_1632a9]
	mov rdi, rax
	call append_text_to_builder
.L725eb:
	lea rsi, [rip + aFinished]
	lea rdi, [rbp - 64]
	call strstr
	mov ebx, eax
	test r14d, r14d
	mov eax, 300
	cmovs r14d, eax
	cmp byte ptr [r12], 0
	cmove r14d, eax
	mov edi, 16384
	call malloc
	test rax, rax
	mov dword ptr [rbp - 112], r13d
	mov qword ptr [rbp - 128], r15
	mov dword ptr [rbp - 108], r14d
	mov qword ptr [rbp - 120], rax
	je .L7275e
	mov r12, rax
	xor edi, edi
	test ebx, ebx
	sete dil
	mov rsi, rax
	mov edx, 4096
	call get_story_node_state
	cmp eax, r14d
	mov ecx, r14d
	cmovl ecx, eax
	mov qword ptr [rbp - 104], rcx
	mov dword ptr [rbp - 72], eax
	test eax, eax
	js .L72776
	mov al, 1
	test ebx, ebx
	je .L72911
	mov dword ptr [rbp - 68], eax
	jmp .L7278e
.L72677:
	mov rsi, qword ptr [rbp - 160]
	test rsi, rsi
	cmove rsi, rbx
	lea rdi, [rbp - 96]
	call append_text_to_builder
	xor r14d, r14d
	jmp .L728a1
.L72696:
	lea rsi, [rip + aStart]
	lea rdi, [rbp - 64]
	call strstr
	xor edi, edi
	test eax, eax
	sete dil
	call jump_story_flow
	test al, al
	je .L728bc
	lea rbx, [rip + aStart]
	lea r14, [rbp - 64]
	mov rdi, r14
	mov rsi, rbx
	call strstr
	test eax, eax
	lea rax, [rip + aStartflow]
	lea rsi, [rip + aStopflow]
	cmove rsi, rax
	lea rdi, [rbp - 96]
	call append_text_to_builder
	lea rsi, [rip + aDoneIsrunning]
	mov rdi, rax
	call append_text_to_builder
	mov r12, r15
	mov r15, rax
	mov rdi, r14
	mov rsi, rbx
	call strstr
	test eax, eax
	lea rax, [rip + aTrue]
	lea rsi, [rip + aFalse]
	cmove rsi, rax
	mov rdi, r15
	mov r15, r12
	jmp .L72751
.L7272a:
	test r14b, r14b
	je .L72746
	lea rsi, [rip + aClear]
	mov rdi, r12
	call strstr
	test eax, eax
	jne .L724af
.L72746:
	lea rsi, [rip + aNoNodeArmed]
	lea rdi, [rbp - 96]
.L72751:
	call append_text_to_builder
	mov r14b, 1
	jmp .L728d0
.L7275e:
	cmp r14d, -1
	mov dword ptr [rbp - 72], 4294967295
	mov eax, 4294967295
	cmovl eax, r14d
	mov qword ptr [rbp - 104], rax
.L72776:
	call get_story_error_text_110610
	lea rdi, [rbp - 96]
	mov rsi, rax
	call append_text_to_builder
	mov dword ptr [rbp - 68], 0
.L7278e:
	cmp dword ptr [rbp - 104], 0
	jle .L7282b
	mov rax, qword ptr [rbp - 104]
	dec eax
	mov r13d, 4095
	cmp rax, r13
	cmovb r13, rax
	shl r13d, 2
	mov r12, -4
	lea r15, [rbp - 172]
	xor ebx, ebx
	xor r14d, r14d
.L727c2:
	cmp r12, -4
	je .L727f2
	movzx eax, bx
	imul eax, eax, 52429
	shr eax, 18
	and eax, -2
	lea eax, [rax + 4*rax]
	add eax, r14d
	test ax, ax
	jne .L727f2
	lea rdi, [rbp - 96]
	lea rsi, [rip + data_1632a9]
	call append_text_to_builder
.L727f2:
	mov rax, qword ptr [rbp - 120]
	mov ecx, dword ptr [rax + r12 + 4]
	mov esi, 12
	mov rdi, r15
	lea rdx, [rip + a08x_0]
	xor eax, eax
	call measure_text_length_import
	lea rdi, [rbp - 96]
	mov rsi, r15
	call append_text_to_builder
	add r12, 4
	dec r14d
	inc ebx
	cmp r13, r12
	jne .L727c2
.L7282b:
	mov ebx, dword ptr [rbp - 108]
	mov r14d, dword ptr [rbp - 72]
	cmp r14d, ebx
	jle .L7287c
	lea rsi, [rip + aListed]
	lea rdi, [rbp - 96]
	call append_text_to_builder
	movsxd rsi, dword ptr [rbp - 104]
	mov rdi, rax
	call append_number_to_builder
	lea rsi, [rip + aOf]
	mov rdi, rax
	call append_text_to_builder
	movsxd rsi, r14d
	mov rdi, rax
	call append_number_to_builder
	lea rsi, [rip + aGiveALargerN]
	mov rdi, rax
	call append_text_to_builder
.L7287c:
	mov rdi, qword ptr [rbp - 120]
	call free
	cmp r14d, ebx
	setle al
	mov r14d, dword ptr [rbp - 68]
	and r14b, al
	mov r13d, dword ptr [rbp - 112]
	mov r15, qword ptr [rbp - 128]
	lea rbx, [rip + data_15b0c2]
.L728a1:
	mov rdi, qword ptr [rbp - 160]
	call free
	jmp .L728d7
.L728af:
	lea rsi, [rip + aRefusedOnPs5It]
	lea rdi, [rbp - 96]
	jmp .L728c8
.L728bc:
	call get_story_error_text_110610
	lea rdi, [rbp - 96]
	mov rsi, rax
.L728c8:
	call append_text_to_builder
	xor r14d, r14d
.L728d0:
	lea rbx, [rip + data_15b0c2]
.L728d7:
	mov rax, qword ptr [rbp - 96]
	test rax, rax
	cmovne rbx, rax
	mov rdi, rbx
	mov rsi, r15
	mov edx, r13d
	call copy_text_to_buffer
	movzx ebx, r14b
	mov rdi, qword ptr [rbp - 96]
	call free
.L728fd:
	mov eax, ebx
	add rsp, 136
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L72911:
	mov dword ptr [rbp - 68], eax
	lea rsi, [rip + aFinishedNodes]
	lea rdi, [rbp - 96]
	call append_text_to_builder
	mov esi, dword ptr [rbp - 72]
	mov rdi, rax
	call append_number_to_builder
	lea rsi, [rip + data_1632a9]
	mov rdi, rax
	call append_text_to_builder
	jmp .L7278e
	.size flowRun, . - flowRun
.endif

// Writes the flow's node counts and running state into a text.
.ifndef FROM_C_append_flow_state_text
	.section .text.append_flow_state_text,"ax",@progbits
	.globl append_flow_state_text
	.type append_flow_state_text,@function
append_flow_state_text:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 16
	mov r14, rdi
	lea rdi, [rbp - 24]
	call read_story_flow_state
	mov ebx, eax
	test al, al
	je .L729e4
	lea rsi, [rip + aActiveNodes]
	mov rdi, r14
	call append_text_to_builder
	movsxd rsi, dword ptr [rbp - 20]
	mov rdi, rax
	call append_number_to_builder
	lea rsi, [rip + aBusy]
	mov rdi, rax
	call append_text_to_builder
	movzx esi, byte ptr [rbp - 22]
	mov rdi, rax
	call append_number_to_builder
	lea rsi, [rip + aIsrunning]
	mov rdi, rax
	call append_text_to_builder
	cmp byte ptr [rbp - 24], 0
	lea rcx, [rip + aFalse]
	lea rsi, [rip + aTrue]
	cmove rsi, rcx
	mov rdi, rax
	call append_text_to_builder
	lea rsi, [rip + aTicking]
	mov rdi, rax
	call append_text_to_builder
	movzx esi, byte ptr [rbp - 23]
	mov rdi, rax
	call append_number_to_builder
	jmp .L729f4
.L729e4:
	call get_story_error_text_110610
	mov rdi, r14
	mov rsi, rax
	call append_text_to_builder
.L729f4:
	mov eax, ebx
	add rsp, 16
	pop rbx
	pop r14
	pop rbp
	ret
	.size append_flow_state_text, . - append_flow_state_text
.endif

// Returns the state of the game's flow.
.ifndef FROM_C_getFlowState
	.section .text.getFlowState,"ax",@progbits
	.globl getFlowState
	.type getFlowState,@function
getFlowState:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	xor ebx, ebx
	test rdi, rdi
	je .L72a64
	mov r14, rdi
	pxor xmm0, xmm0
	movdqu xmmword ptr [rdi], xmm0
	call is_on_script_thread
	test al, al
	je .L72a64
	lea rdi, [rbp - 32]
	call read_story_flow_state
	movzx r15d, al
	lea rdi, [rip + aGetflowstate]
	mov esi, r15d
	call log_flow_error
	test r15b, r15b
	je .L72a64
	movzx eax, byte ptr [rbp - 30]
	mov ecx, dword ptr [rbp - 28]
	pmovzxbd xmm0, dword ptr [rbp - 32]
	movq qword ptr [r14], xmm0
	mov dword ptr [r14 + 8], eax
	mov dword ptr [r14 + 12], ecx
	mov ebx, 1
.L72a64:
	mov eax, ebx
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size getFlowState, . - getFlowState
.endif

// Logs and stores the last flow error.
.ifndef FROM_C_log_flow_error
	.section .text.log_flow_error,"ax",@progbits
	.globl log_flow_error
	.type log_flow_error,@function
log_flow_error:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov ebx, esi
	mov r14, rdi
	test esi, esi
	je .L72a8d
	lea r15, [rip + data_15b0c2]
	jmp .L72a95
.L72a8d:
	call get_story_error_text_110610
	mov r15, rax
.L72a95:
	cmp byte ptr [r15], 0
	je .L72ac2
	mov rsi, qword ptr [rip + world_pointer_1eb6d8]
	mov rdi, r15
	call strcmp
	test eax, eax
	je .L72ac2
	lea rdi, [rip + aSS_2]
	mov rsi, r14
	mov rdx, r15
	xor eax, eax
	call write_log_line_cc1cc
.L72ac2:
	mov qword ptr [rip + world_pointer_1eb6d8], r15
	mov eax, ebx
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size log_flow_error, . - log_flow_error
.endif

// Starts or stops the flow.
.ifndef FROM_C_setFlowRunning
	.section .text.setFlowRunning,"ax",@progbits
	.globl setFlowRunning
	.type setFlowRunning,@function
setFlowRunning:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov r14d, edi
	xor ebx, ebx
	call is_on_script_thread
	test al, al
	je .L72b0a
	xor edi, edi
	test r14d, r14d
	setne dil
	call jump_story_flow
	movzx ebx, al
	lea rdi, [rip + aSetflowrunning]
	mov esi, ebx
	call log_flow_error
.L72b0a:
	mov eax, ebx
	pop rbx
	pop r14
	pop rbp
	ret
	.size setFlowRunning, . - setFlowRunning
.endif

// Lists the active nodes of the flow.
.ifndef FROM_C_getFlowActiveNodes
	.section .text.getFlowActiveNodes,"ax",@progbits
	.globl getFlowActiveNodes
	.type getFlowActiveNodes,@function
getFlowActiveNodes:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov r15d, esi
	mov r12, rdi
	mov ebx, 4294967295
	call is_on_script_thread
	mov r14d, 4294967295
	test al, al
	je .L72b46
	xor edi, edi
	mov rsi, r12
	mov edx, r15d
	call get_story_node_state
	mov r14d, eax
.L72b46:
	mov esi, r14d
	not esi
	shr esi, 31
	lea rdi, [rip + aGetflowactiven]
	call log_flow_error
	test r14d, r14d
	cmovns ebx, r14d
	mov eax, ebx
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size getFlowActiveNodes, . - getFlowActiveNodes
.endif

// True if a gravity value pointer is present.
.ifndef FROM_C_is_gravity_available
	.section .text.is_gravity_available,"ax",@progbits
	.globl is_gravity_available
	.type is_gravity_available,@function
is_gravity_available:
	push rbp
	mov rbp, rsp
	call get_game_setting_addresses
	cmp qword ptr [rax + 48], 0
	setne al
	pop rbp
	ret
	.size is_gravity_available, . - is_gravity_available
.endif

// Sets the game's gravity to a strength within limits.
.ifndef FROM_C_gravitySet
	.section .text.gravitySet,"ax",@progbits
	.globl gravitySet
	.type gravitySet,@function
gravitySet:
	push rbp
	mov rbp, rsp
	push rsi
	push rdi
	sub rsp, 160
	movaps xmmword ptr [rbp - 32], xmm15
	movaps xmmword ptr [rbp - 48], xmm14
	movaps xmmword ptr [rbp - 64], xmm13
	movaps xmmword ptr [rbp - 80], xmm12
	movaps xmmword ptr [rbp - 96], xmm11
	movaps xmmword ptr [rbp - 112], xmm10
	movaps xmmword ptr [rbp - 128], xmm9
	movaps xmmword ptr [rbp - 144], xmm8
	movaps xmmword ptr [rbp - 160], xmm7
	movaps xmmword ptr [rbp - 176], xmm6
	movss xmm0, dword ptr [rip + world_int_16c548]
	ucomiss xmm0, xmm1
	jb .L7757e
	test rcx, rcx
	je .L7757e
	ucomiss xmm1, dword ptr [rip + int_16c87c]
	jb .L7757e
	lea rdi, [rip + aGravityset]
	mov rsi, rcx
	movaps xmm0, xmm1
	call apply_gravity_value
	movzx eax, al
	jmp .L7759e
.L7757e:
	lea rdi, [rip + aGravitysetNeed]
	movsd xmm0, qword ptr [rip + world_long_16d368]
	movsd xmm1, qword ptr [rip + world_long_16d338]
	mov al, 2
	call write_log_line_cc1cc
	xor eax, eax
.L7759e:
	movaps xmm6, xmmword ptr [rbp - 176]
	movaps xmm7, xmmword ptr [rbp - 160]
	movaps xmm8, xmmword ptr [rbp - 144]
	movaps xmm9, xmmword ptr [rbp - 128]
	movaps xmm10, xmmword ptr [rbp - 112]
	movaps xmm11, xmmword ptr [rbp - 96]
	movaps xmm12, xmmword ptr [rbp - 80]
	movaps xmm13, xmmword ptr [rbp - 64]
	movaps xmm14, xmmword ptr [rbp - 48]
	movaps xmm15, xmmword ptr [rbp - 32]
	add rsp, 160
	pop rdi
	pop rsi
	pop rbp
	ret
	lea rax, [rip + reset_gravity_of_owner]
	jmp inside_434d7
	lea rax, [rip + read_game_gravity]
	jmp inside_434d7
	.size gravitySet, . - gravitySet
.endif

// Writes the gravity on the script thread and logs it.
.ifndef FROM_C_apply_gravity_value
	.section .text.apply_gravity_value,"ax",@progbits
	.globl apply_gravity_value
	.type apply_gravity_value,@function
apply_gravity_value:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 32
	movss dword ptr [rbp - 20], xmm0
	mov r14, rsi
	mov rbx, rdi
	call is_on_script_thread
	test al, al
	je .L7768c
	call read_game_gravity
	movaps xmmword ptr [rbp - 48], xmm0
	movss xmm0, dword ptr [rbp - 20]
	call write_game_gravity
	test al, al
	je .L77695
	mov qword ptr [rip + world_long_369860], r14
	movaps xmm0, xmmword ptr [rbp - 48]
	subss xmm0, dword ptr [rbp - 20]
	andps xmm0, xmmword ptr [rip + block_16bde0]
	mov r14b, 1
	ucomiss xmm0, dword ptr [rip + int_16c7c0]
	jb .L776a9
	movss xmm0, dword ptr [rbp - 20]
	ucomiss xmm0, dword ptr [rip + world_int_16c548]
	cvtss2sd xmm0, xmm0
	lea rax, [rip + data_15b0c2]
	lea rsi, [rip + aTheGameSOwn]
	cmovne rsi, rax
	cmovp rsi, rax
	lea rdi, [rip + aGravity1fMS2S]
	mov r14b, 1
	mov al, 1
	call write_log_line_cc1cc
	jmp .L776a9
.L7768c:
	lea rdi, [rip + aSRefusedOffThe]
	jmp .L7769c
.L77695:
	lea rdi, [rip + aSTheGameSGravi]
.L7769c:
	xor r14d, r14d
	mov rsi, rbx
	xor eax, eax
	call write_log_line_cc1cc
.L776a9:
	mov eax, r14d
	add rsp, 32
	pop rbx
	pop r14
	pop rbp
	ret
	.size apply_gravity_value, . - apply_gravity_value
.endif

// Resets gravity if the given owner had changed it.
.ifndef FROM_C_reset_gravity_of_owner
	.section .text.reset_gravity_of_owner,"ax",@progbits
	.globl reset_gravity_of_owner
	.type reset_gravity_of_owner,@function
reset_gravity_of_owner:
	xor eax, eax
	test rdi, rdi
	.byte 0x74,0x27
	cmp qword ptr [rip + world_long_369860], rdi
	.byte 0x75,0x1e
	.size reset_gravity_of_owner, . - reset_gravity_of_owner
.endif

// Puts back the game's own gravity.
.ifndef FROM_C_gravityReset
	.section .text.gravityReset,"ax",@progbits
	.globl gravityReset
	.type gravityReset,@function
gravityReset:
	push rbp
	mov rbp, rsp
	lea rdi, [rip + aGravityreset]
	movss xmm0, dword ptr [rip + world_int_16c548]
	xor esi, esi
	call apply_gravity_value
	movzx eax, al
	pop rbp
	.globl inside_776e3
inside_776e3:
	ret
	.size gravityReset, . - gravityReset
.endif

// Returns the game's marker object for a handle.
.ifndef FROM_C_find_map_marker_object
	.section .text.find_map_marker_object,"ax",@progbits
	.globl find_map_marker_object
	.type find_map_marker_object,@function
find_map_marker_object:
	push rbp
	mov rbp, rsp
	pop rbp
	.byte 0xe9,0x00,0x00,0x00,0x00
	.globl inside_7ce64
inside_7ce64:
	xor eax, eax
	test edi, edi
	je .L7cebd
	push rbp
	mov rbp, rsp
	mov rdx, qword ptr [GAME_EB69488]
	test rdx, rdx
	je .L7cebc
	mov rcx, qword ptr [rdx]
	test rcx, rcx
	je .L7ceba
	cmp dword ptr [rdx + 8], 336
	jne .L7ceba
	mov eax, edi
	shr eax, 8
	cmp eax, dword ptr [rdx + 12]
	jae .L7ceba
	mov eax, eax
	imul rax, rax, 336
	cmp dword ptr [rcx + rax + 320], edi
	jne .L7ceba
	add rcx, rax
	xor eax, eax
	cmp byte ptr [rcx + 330], 0
	cmove rax, rcx
	jmp .L7cebc
.L7ceba:
	xor eax, eax
.L7cebc:
	pop rbp
.L7cebd:
	ret
	cmp dword ptr [rip + world_int_373008], 0
	jle inside_7cf78
	.size find_map_marker_object, . - find_map_marker_object
.endif

// Moves markers attached to entities.
.ifndef FROM_C_follow_entities_with_markers
	.section .text.follow_entities_with_markers,"ax",@progbits
	.globl follow_entities_with_markers
	.type follow_entities_with_markers,@function
follow_entities_with_markers:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	lea rbx, [rip + world_data_373010]
	xor r15d, r15d
	lea r14, [rbp - 80]
	lea r12, [rbp - 64]
.L7ceee:
	movss xmm0, dword ptr [rbx + 28]
	ucomiss xmm0, dword ptr [rip + int_16c598]
	jbe .L7cf04
	mov rdi, rbx
	call write_marker_scale
.L7cf04:
	cmp qword ptr [rbx + 8], 0
	jne .L7cf12
	cmp qword ptr [rbx + 16], 0
	je .L7cf57
.L7cf12:
	lea r13, [rbx + 8]
	mov rdi, r13
	mov rsi, r14
	call get_entity_position
	test al, al
	je .L7cf4f
	mov eax, dword ptr [rbx]
	mov qword ptr [rbp - 64], rax
	movups xmm0, xmmword ptr [rbp - 80]
	lea rax, [rbp - 56]
	movups xmmword ptr [rax], xmm0
	movabs rdi, 2144476697104845578
	mov rsi, r12
	mov edx, 3
	call call_game_native
	jmp .L7cf57
.L7cf4f:
	xorps xmm0, xmm0
	movups xmmword ptr [r13], xmm0
.L7cf57:
	inc r15
	movsxd rax, dword ptr [rip + world_int_373008]
	add rbx, 48
	cmp r15, rax
	jl .L7ceee
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	.globl inside_7cf78
inside_7cf78:
	ret
	int3
	.size follow_entities_with_markers, . - follow_entities_with_markers
.endif

// Adds a map marker at a position.
.ifndef FROM_C_mapMarkerAdd
	.section .text.mapMarkerAdd,"ax",@progbits
	.globl mapMarkerAdd
	.type mapMarkerAdd,@function
mapMarkerAdd:
	push rbp
	mov rbp, rsp
	push rsi
	push rdi
	push rbx
	sub rsp, 200
	movaps xmmword ptr [rbp - 48], xmm15
	movaps xmmword ptr [rbp - 64], xmm14
	movaps xmmword ptr [rbp - 80], xmm13
	movaps xmmword ptr [rbp - 96], xmm12
	movaps xmmword ptr [rbp - 112], xmm11
	movaps xmmword ptr [rbp - 128], xmm10
	movaps xmmword ptr [rbp - 144], xmm9
	movaps xmmword ptr [rbp - 160], xmm8
	movaps xmmword ptr [rbp - 176], xmm7
	movaps xmmword ptr [rbp - 192], xmm6
	mov ebx, edx
	movups xmm0, xmmword ptr [rcx]
	movups xmmword ptr [rbp - 208], xmm0
	call is_on_script_thread
	mov ecx, eax
	xor eax, eax
	test cl, cl
	je .L7cff8
	xorps xmm0, xmm0
	lea rdx, [rbp - 224]
	movaps xmmword ptr [rdx], xmm0
	lea rdi, [rbp - 208]
	mov esi, ebx
	call add_marker_if_room
.L7cff8:
	movaps xmm6, xmmword ptr [rbp - 192]
	movaps xmm7, xmmword ptr [rbp - 176]
	movaps xmm8, xmmword ptr [rbp - 160]
	movaps xmm9, xmmword ptr [rbp - 144]
	movaps xmm10, xmmword ptr [rbp - 128]
	movaps xmm11, xmmword ptr [rbp - 112]
	movaps xmm12, xmmword ptr [rbp - 96]
	movaps xmm13, xmmword ptr [rbp - 80]
	movaps xmm14, xmmword ptr [rbp - 64]
	movaps xmm15, xmmword ptr [rbp - 48]
	add rsp, 200
	pop rbx
	pop rdi
	pop rsi
	pop rbp
	ret
	.size mapMarkerAdd, . - mapMarkerAdd
.endif

// Adds a map marker that follows an entity.
.ifndef FROM_C_mapMarkerAddForEntity
	.section .text.mapMarkerAddForEntity,"ax",@progbits
	.globl mapMarkerAddForEntity
	.type mapMarkerAddForEntity,@function
mapMarkerAddForEntity:
	push rbp
	mov rbp, rsp
	push r14
	push rsi
	push rdi
	push rbx
	sub rsp, 192
	movaps xmmword ptr [rbp - 48], xmm15
	movaps xmmword ptr [rbp - 64], xmm14
	movaps xmmword ptr [rbp - 80], xmm13
	movaps xmmword ptr [rbp - 96], xmm12
	movaps xmmword ptr [rbp - 112], xmm11
	movaps xmmword ptr [rbp - 128], xmm10
	movaps xmmword ptr [rbp - 144], xmm9
	movaps xmmword ptr [rbp - 160], xmm8
	movaps xmmword ptr [rbp - 176], xmm7
	movaps xmmword ptr [rbp - 192], xmm6
	mov ebx, edx
	movups xmm0, xmmword ptr [rcx]
	movaps xmmword ptr [rbp - 208], xmm0
	xor r14d, r14d
	call is_on_script_thread
	test al, al
	je .L7d0d3
	lea rdi, [rbp - 208]
	lea rsi, [rbp - 224]
	call get_entity_position
	test al, al
	je .L7d0d3
	lea rdi, [rbp - 224]
	lea rdx, [rbp - 208]
	mov esi, ebx
	call add_marker_if_room
	mov r14d, eax
.L7d0d3:
	mov eax, r14d
	movaps xmm6, xmmword ptr [rbp - 192]
	movaps xmm7, xmmword ptr [rbp - 176]
	movaps xmm8, xmmword ptr [rbp - 160]
	movaps xmm9, xmmword ptr [rbp - 144]
	movaps xmm10, xmmword ptr [rbp - 128]
	movaps xmm11, xmmword ptr [rbp - 112]
	movaps xmm12, xmmword ptr [rbp - 96]
	movaps xmm13, xmmword ptr [rbp - 80]
	movaps xmm14, xmmword ptr [rbp - 64]
	movaps xmm15, xmmword ptr [rbp - 48]
	add rsp, 192
	pop rbx
	pop rdi
	pop rsi
	pop r14
	pop rbp
	ret
	.size mapMarkerAddForEntity, . - mapMarkerAddForEntity
.endif

// Moves a map marker.
.ifndef FROM_C_mapMarkerMove
	.section .text.mapMarkerMove,"ax",@progbits
	.globl mapMarkerMove
	.type mapMarkerMove,@function
mapMarkerMove:
	push rbp
	mov rbp, rsp
	push rsi
	push rdi
	push rbx
	sub rsp, 232
	movaps xmmword ptr [rbp - 48], xmm15
	movaps xmmword ptr [rbp - 64], xmm14
	movaps xmmword ptr [rbp - 80], xmm13
	movaps xmmword ptr [rbp - 96], xmm12
	movaps xmmword ptr [rbp - 112], xmm11
	movaps xmmword ptr [rbp - 128], xmm10
	movaps xmmword ptr [rbp - 144], xmm9
	movaps xmmword ptr [rbp - 160], xmm8
	movaps xmmword ptr [rbp - 176], xmm7
	movaps xmmword ptr [rbp - 192], xmm6
	mov ebx, ecx
	movsd xmm0, qword ptr [rdx]
	movaps xmmword ptr [rbp - 224], xmm0
	movsd xmm0, qword ptr [rdx + 8]
	movaps xmmword ptr [rbp - 208], xmm0
	mov edi, ecx
	call find_marker_index
	test eax, eax
	js .L7d1e7
	mov eax, eax
	lea rax, [rax + 2*rax]
	shl rax, 4
	lea rcx, [rip + world_data_373010]
	xorps xmm0, xmm0
	movups xmmword ptr [rax + rcx + 8], xmm0
	mov eax, ebx
	lea rsi, [rbp - 256]
	mov qword ptr [rsi], rax
	movaps xmm0, xmmword ptr [rbp - 224]
	unpcklpd xmm0, xmmword ptr [rbp - 208]
	movups xmmword ptr [rsi + 8], xmm0
	movabs rdi, 2144476697104845578
	mov edx, 3
	call call_game_native
	mov rcx, rax
	xor eax, eax
	cmp byte ptr [rcx], 0
	setne al
	jmp .L7d1e9
.L7d1e7:
	xor eax, eax
.L7d1e9:
	movaps xmm6, xmmword ptr [rbp - 192]
	movaps xmm7, xmmword ptr [rbp - 176]
	movaps xmm8, xmmword ptr [rbp - 160]
	movaps xmm9, xmmword ptr [rbp - 144]
	movaps xmm10, xmmword ptr [rbp - 128]
	movaps xmm11, xmmword ptr [rbp - 112]
	movaps xmm12, xmmword ptr [rbp - 96]
	movaps xmm13, xmmword ptr [rbp - 80]
	movaps xmm14, xmmword ptr [rbp - 64]
	movaps xmm15, xmmword ptr [rbp - 48]
	add rsp, 232
	pop rbx
	pop rdi
	pop rsi
	pop rbp
	ret
	int3
	lea rax, [rip + remove_map_marker]
	jmp inside_434d7
	lea rax, [rip + apply_marker_property]
	jmp inside_434d7
	lea rax, [rip + apply_marker_flagged_property]
	jmp inside_434d7
	lea rax, [rip + replace_marker_modifier]
	jmp inside_434d7
	.size mapMarkerMove, . - mapMarkerMove
.endif

// Changes a marker's size.
.ifndef FROM_C_mapMarkerScale
	.section .text.mapMarkerScale,"ax",@progbits
	.globl mapMarkerScale
	.type mapMarkerScale,@function
mapMarkerScale:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rsi
	push rdi
	push rbx
	sub rsp, 184
	movaps xmmword ptr [rbp - 64], xmm15
	movaps xmmword ptr [rbp - 80], xmm14
	movaps xmmword ptr [rbp - 96], xmm13
	movaps xmmword ptr [rbp - 112], xmm12
	movaps xmmword ptr [rbp - 128], xmm11
	movaps xmmword ptr [rbp - 144], xmm10
	movaps xmmword ptr [rbp - 160], xmm9
	movaps xmmword ptr [rbp - 176], xmm8
	movaps xmmword ptr [rbp - 192], xmm7
	movaps xmmword ptr [rbp - 208], xmm6
	xor ebx, ebx
	xorps xmm0, xmm0
	ucomiss xmm1, xmm0
	jbe .L7d334
	movss xmm0, dword ptr [rip + int_16c5b0]
	ucomiss xmm0, xmm1
	jb .L7d334
	movss dword ptr [rbp - 216], xmm1
	mov edi, ecx
	call find_marker_index
	test eax, eax
	js .L7d334
	mov eax, eax
	lea r14, [rax + 2*rax]
	shl r14, 4
	lea r15, [rip + world_data_373010]
	lea rdi, [r15 + r14]
	movss xmm0, dword ptr [r14 + r15 + 28]
	movss dword ptr [rbp - 212], xmm0
	movss xmm0, dword ptr [rbp - 216]
	movss dword ptr [r14 + r15 + 28], xmm0
	call write_marker_scale
	mov ebx, 1
	test al, al
	jne .L7d334
	lea rax, [r14 + r15]
	add rax, 28
	movss xmm0, dword ptr [rbp - 212]
	movss dword ptr [rax], xmm0
	xor ebx, ebx
.L7d334:
	mov eax, ebx
	movaps xmm6, xmmword ptr [rbp - 208]
	movaps xmm7, xmmword ptr [rbp - 192]
	movaps xmm8, xmmword ptr [rbp - 176]
	movaps xmm9, xmmword ptr [rbp - 160]
	movaps xmm10, xmmword ptr [rbp - 144]
	movaps xmm11, xmmword ptr [rbp - 128]
	movaps xmm12, xmmword ptr [rbp - 112]
	movaps xmm13, xmmword ptr [rbp - 96]
	movaps xmm14, xmmword ptr [rbp - 80]
	movaps xmm15, xmmword ptr [rbp - 64]
	add rsp, 184
	pop rbx
	pop rdi
	pop rsi
	pop r14
	pop r15
	pop rbp
	ret
	int3
	lea rax, [rip + read_marker_info]
	jmp inside_434d7
	.size mapMarkerScale, . - mapMarkerScale
.endif

// Stops at 256 markers, else creates one.
.ifndef FROM_C_add_marker_if_room
	.section .text.add_marker_if_room,"ax",@progbits
	.globl add_marker_if_room
	.type add_marker_if_room,@function
add_marker_if_room:
	xor eax, eax
	cmp dword ptr [rip + world_int_373008], 256
	je inside_7d432
	.size add_marker_if_room, . - add_marker_if_room
.endif

// Creates a marker through a native and records it.
.ifndef FROM_C_create_map_marker_entry
	.section .text.create_map_marker_entry,"ax",@progbits
	.globl create_map_marker_entry
	.type create_map_marker_entry,@function
create_map_marker_entry:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 56
	mov rbx, rdx
	test esi, esi
	mov eax, 2244253819
	cmovne eax, esi
	lea rsi, [rbp - 64]
	mov qword ptr [rsi], rax
	movups xmm0, xmmword ptr [rdi]
	movups xmmword ptr [rsi + 8], xmm0
	movabs rdi, 678125985433019052
	mov edx, 3
	call call_game_native
	mov eax, dword ptr [rax]
	test eax, eax
	je .L7d42c
	movups xmm0, xmmword ptr [rbx]
	movups xmmword ptr [rbp - 24], xmm0
	movsxd rcx, dword ptr [rip + world_int_373008]
	lea edx, [rcx + 1]
	mov dword ptr [rip + world_int_373008], edx
	lea rcx, [rcx + 2*rcx]
	shl rcx, 4
	lea rdx, [rip + world_data_373010]
	mov dword ptr [rcx + rdx], eax
	movups xmm0, xmmword ptr [rbp - 28]
	movups xmmword ptr [rcx + rdx + 4], xmm0
	mov esi, dword ptr [rbp - 12]
	mov dword ptr [rcx + rdx + 20], esi
	mov qword ptr [rcx + rdx + 24], 0
	xorps xmm0, xmm0
	movaps xmmword ptr [rcx + rdx + 32], xmm0
.L7d42c:
	add rsp, 56
	pop rbx
	pop rbp
	.globl inside_7d432
inside_7d432:
	ret
	.size create_map_marker_entry, . - create_map_marker_entry
.endif

// Returns the list index of an own marker.
.ifndef FROM_C_find_marker_index
	.section .text.find_marker_index,"ax",@progbits
	.globl find_marker_index
	.type find_marker_index,@function
find_marker_index:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov ebx, 4294967295
	test edi, edi
	je .L7d4ed
	mov r14d, edi
	call is_on_script_thread
	test al, al
	je .L7d4ed
	cmp dword ptr [rip + world_int_373008], 0
	jle .L7d4ed
	lea r12, [rip + world_data_373010]
	xor r15d, r15d
.L7d4c6:
	cmp dword ptr [r12], r14d
	je .L7d4ea
	call is_on_script_thread
	test al, al
	je .L7d4ed
	inc r15
	movsxd rax, dword ptr [rip + world_int_373008]
	add r12, 48
	cmp r15, rax
	jl .L7d4c6
	jmp .L7d4ed
.L7d4ea:
	mov ebx, r15d
.L7d4ed:
	mov eax, ebx
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size find_marker_index, . - find_marker_index
.endif

// Deletes a marker and closes the gap in the list.
.ifndef FROM_C_remove_map_marker
	.section .text.remove_map_marker,"ax",@progbits
	.globl remove_map_marker
	.type remove_map_marker,@function
remove_map_marker:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 32
	mov r14d, edi
	call find_marker_index
	test eax, eax
	js .L7d596
	mov ebx, eax
	mov eax, r14d
	lea r14, [rbp - 24]
	mov qword ptr [r14], rax
	lea rsi, [rbp - 48]
	mov qword ptr [rsi], r14
	mov qword ptr [rsi + 8], 0
	movabs rdi, -5164121664052775387
	mov edx, 1
	call call_game_native
	xor eax, eax
	cmp dword ptr [r14], 0
	jne .L7d598
	movsxd rax, dword ptr [rip + world_int_373008]
	dec rax
	mov dword ptr [rip + world_int_373008], eax
	lea rax, [rax + 2*rax]
	shl rax, 4
	lea rcx, [rip + world_data_373010]
	mov edx, ebx
	lea rdx, [rdx + 2*rdx]
	shl rdx, 4
	movaps xmm0, xmmword ptr [rax + rcx]
	movaps xmm1, xmmword ptr [rax + rcx + 16]
	movaps xmm2, xmmword ptr [rax + rcx + 32]
	movaps xmmword ptr [rdx + rcx + 32], xmm2
	movaps xmmword ptr [rdx + rcx + 16], xmm1
	movaps xmmword ptr [rdx + rcx], xmm0
	mov eax, 1
	jmp .L7d598
.L7d596:
	xor eax, eax
.L7d598:
	add rsp, 32
	pop rbx
	pop r14
	pop rbp
	ret
	.size remove_map_marker, . - remove_map_marker
.endif

// Unsure: calls a two-value marker native on an own marker.
.ifndef FROM_C_apply_marker_property
	.section .text.apply_marker_property,"ax",@progbits
	.globl apply_marker_property
	.type apply_marker_property,@function
apply_marker_property:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 24
	xor r14d, r14d
	test esi, esi
	je .L7d5f5
	mov ebx, esi
	mov r15d, edi
	call find_marker_index
	test eax, eax
	js .L7d5f5
	mov eax, r15d
	lea rsi, [rbp - 48]
	mov qword ptr [rsi], rax
	mov eax, ebx
	mov qword ptr [rsi + 8], rax
	mov qword ptr [rsi + 16], 0
	movabs rdi, -2469322529115085730
	mov edx, 2
	call call_game_native
	mov r14d, 1
.L7d5f5:
	mov eax, r14d
	add rsp, 24
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size apply_marker_property, . - apply_marker_property
.endif

// Unsure: calls a marker native with a flag set.
.ifndef FROM_C_apply_marker_flagged_property
	.section .text.apply_marker_flagged_property,"ax",@progbits
	.globl apply_marker_flagged_property
	.type apply_marker_flagged_property,@function
apply_marker_flagged_property:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 40
	xor r14d, r14d
	test esi, esi
	je .L7d65f
	mov ebx, esi
	mov r15d, edi
	call find_marker_index
	test eax, eax
	js .L7d65f
	mov eax, r15d
	lea rsi, [rbp - 64]
	mov qword ptr [rsi], rax
	mov eax, ebx
	mov qword ptr [rsi + 8], rax
	mov qword ptr [rsi + 16], 1
	mov qword ptr [rsi + 24], 0
	movabs rdi, -571203284798754099
	mov edx, 3
	call call_game_native
	mov r14d, 1
.L7d65f:
	mov eax, r14d
	add rsp, 40
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size apply_marker_flagged_property, . - apply_marker_flagged_property
.endif

// Removes a marker's previous modifier and adds a new one.
.ifndef FROM_C_replace_marker_modifier
	.section .text.replace_marker_modifier,"ax",@progbits
	.globl replace_marker_modifier
	.type replace_marker_modifier,@function
replace_marker_modifier:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 32
	mov ebx, esi
	mov r15d, edi
	call find_marker_index
	xor r14d, r14d
	test eax, eax
	js .L7d721
	mov eax, eax
	lea rax, [rax + 2*rax]
	shl rax, 4
	lea rcx, [rip + world_data_373010]
	lea r12, [rax + rcx]
	add r12, 24
	mov eax, dword ptr [r12]
	mov r15d, r15d
	test rax, rax
	je .L7d6e5
	lea rsi, [rbp - 64]
	mov qword ptr [rsi], r15
	mov qword ptr [rsi + 8], rax
	mov qword ptr [rsi + 16], 0
	movabs rdi, -4429502918963091390
	mov edx, 2
	call call_game_native
	mov dword ptr [r12], 0
.L7d6e5:
	test ebx, ebx
	je .L7d71b
	lea rsi, [rbp - 64]
	mov qword ptr [rsi], r15
	mov eax, ebx
	mov qword ptr [rsi + 8], rax
	mov qword ptr [rsi + 16], 0
	movabs rdi, 4677306867818613173
	mov edx, 2
	call call_game_native
	cmp byte ptr [rax], 0
	je .L7d721
	mov dword ptr [r12], ebx
.L7d71b:
	mov r14d, 1
.L7d721:
	mov eax, r14d
	add rsp, 32
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size replace_marker_modifier, . - replace_marker_modifier
.endif

// Writes the chosen size into the marker object.
.ifndef FROM_C_write_marker_scale
	.section .text.write_marker_scale,"ax",@progbits
	.globl write_marker_scale
	.type write_marker_scale,@function
write_marker_scale:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	mov edi, dword ptr [rdi]
	call inside_7ce64
	test rax, rax
	je .L7d7d4
	mov dl, 1
	xor esi, esi
	movss xmm0, dword ptr [rip + int_16c9f0]
.L7d756:
	movss xmm1, dword ptr [rax + 4*rsi + 232]
	ucomiss xmm1, dword ptr [rbx + 4*rsi + 40]
	jne .L7d76e
	jp .L7d76e
	movss xmm1, dword ptr [rbx + 4*rsi + 32]
.L7d76e:
	movss dword ptr [rbp + 4*rsi - 16], xmm1
	xorps xmm2, xmm2
	cmpltps xmm2, xmm1
	cmpleps xmm1, xmm0
	andps xmm1, xmm2
	movd ecx, xmm1
	test cl, 1
	je .L7d7d6
	mov esi, 1
	test dl, 1
	mov edx, 0
	jne .L7d756
	movss xmm0, dword ptr [rbp - 16]
	movss dword ptr [rbx + 32], xmm0
	mulss xmm0, dword ptr [rbx + 28]
	movss dword ptr [rbx + 40], xmm0
	movss dword ptr [rax + 232], xmm0
	movss xmm0, dword ptr [rbp - 12]
	movss dword ptr [rbx + 36], xmm0
	mulss xmm0, dword ptr [rbx + 28]
	movss dword ptr [rbx + 44], xmm0
	movss dword ptr [rax + 236], xmm0
	jmp .L7d7d6
.L7d7d4:
	xor ecx, ecx
.L7d7d6:
	and cl, 1
	mov eax, ecx
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size write_marker_scale, . - write_marker_scale
.endif

// Returns four values of a marker object.
.ifndef FROM_C_read_marker_info
	.section .text.read_marker_info,"ax",@progbits
	.globl read_marker_info
	.type read_marker_info,@function
read_marker_info:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	xor r14d, r14d
	test rsi, rsi
	je .L7d838
	mov rbx, rsi
	call inside_7ce64
	test rax, rax
	je .L7d838
	mov rdx, qword ptr [rax + 296]
	mov ecx, dword ptr [rax + 136]
	test rdx, rdx
	je .L7d815
	mov edx, dword ptr [rdx + 8]
	jmp .L7d817
.L7d815:
	xor edx, edx
.L7d817:
	mov esi, dword ptr [rax + 272]
	movss xmm0, dword ptr [rax + 232]
	mov dword ptr [rbx], ecx
	mov dword ptr [rbx + 4], edx
	mov dword ptr [rbx + 8], esi
	movss dword ptr [rbx + 12], xmm0
	mov r14d, 1
.L7d838:
	mov eax, r14d
	pop rbx
	pop r14
	pop rbp
	ret
	lea rax, [rip + get_menu_api_table]
	jmp inside_434d7
	lea rax, [rip + create_menu_page]
	jmp inside_434d7
	lea rax, [rip + add_item_to_menu_page]
	jmp inside_434d7
	lea rax, [rip + set_menu_item_value]
	jmp inside_434d7
	lea rax, [rip + select_menu_page_start]
	jmp inside_434d7
	lea rax, [rip + get_menu_change_counter]
	jmp inside_434d7
	lea rax, [rip + list_menu_pages_start]
	jmp inside_434d7
	lea rax, [rip + get_page_title_start]
	jmp inside_434d7
	.size read_marker_info, . - read_marker_info
.endif

// Tests whether the natives needed by a named world function exist.
.ifndef FROM_C_check_world_natives_present
	.section .text.check_world_natives_present,"ax",@progbits
	.globl check_world_natives_present
	.type check_world_natives_present,@function
check_world_natives_present:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	lea rsi, [rip + aRaycast]
	call strcmp
	test eax, eax
	je .L8483b
	lea rsi, [rip + aWorldtoscreen]
	mov rdi, rbx
	call strcmp
	mov ecx, eax
	mov al, 1
	test ecx, ecx
	jne .L84866
	movabs rdi, 3707853621232085072
	jmp .L84858
.L8483b:
	movabs rdi, 6692817961281321255
	call is_native_hash_known
	test eax, eax
	je .L84864
	movabs rdi, -5839193022849920125
.L84858:
	call is_native_hash_known
	test eax, eax
	setne al
	jmp .L84866
.L84864:
	xor eax, eax
.L84866:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	int3
	.size check_world_natives_present, . - check_world_natives_present
.endif

// Script function that casts a ray and returns what it hit.
.ifndef FROM_C_raycast
	.section .text.raycast,"ax",@progbits
	.globl raycast
	.type raycast,@function
raycast:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rsi
	push rdi
	push rbx
	sub rsp, 376
	movaps xmmword ptr [rbp - 80], xmm15
	movaps xmmword ptr [rbp - 96], xmm14
	movaps xmmword ptr [rbp - 112], xmm13
	movaps xmmword ptr [rbp - 128], xmm12
	movaps xmmword ptr [rbp - 144], xmm11
	movaps xmmword ptr [rbp - 160], xmm10
	movaps xmmword ptr [rbp - 176], xmm9
	movaps xmmword ptr [rbp - 192], xmm8
	movaps xmmword ptr [rbp - 208], xmm7
	movaps xmmword ptr [rbp - 224], xmm6
	mov r15d, r8d
	mov rbx, rdx
	mov r14, rcx
	mov r12, qword ptr [rbp + 56]
	movups xmm2, xmmword ptr [r9]
	test r12, r12
	je .L848f0
	xorps xmm0, xmm0
	movups xmmword ptr [r12 + 32], xmm0
	movups xmmword ptr [r12 + 16], xmm0
	movups xmmword ptr [r12], xmm0
.L848f0:
	test r14, r14
	je .L84ad5
	movss xmm1, dword ptr [r14]
	subss xmm1, xmm1
	xorps xmm0, xmm0
	ucomiss xmm1, xmm0
	jne .L84ad5
	jp .L84ad5
	movss xmm1, dword ptr [r14 + 4]
	subss xmm1, xmm1
	ucomiss xmm1, xmm0
	jne .L84ad5
	jp .L84ad5
	test rbx, rbx
	je .L84ad5
	movss xmm1, dword ptr [r14 + 8]
	subss xmm1, xmm1
	ucomiss xmm1, xmm0
	jne .L84ad5
	jp .L84ad5
	movss xmm1, dword ptr [rbx]
	subss xmm1, xmm1
	ucomiss xmm1, xmm0
	jne .L84ad5
	jp .L84ad5
	movss xmm1, dword ptr [rbx + 4]
	subss xmm1, xmm1
	ucomiss xmm1, xmm0
	jne .L84ad5
	jp .L84ad5
	movss xmm1, dword ptr [rbx + 8]
	subss xmm1, xmm1
	ucomiss xmm1, xmm0
	jne .L84ad5
	jp .L84ad5
	movaps xmmword ptr [rbp - 256], xmm2
	call is_on_script_thread
	test al, al
	je .L84b5a
	movabs r13, 6692817961281321255
	mov rdi, r13
	call is_native_hash_known
	test eax, eax
	je .L84b85
	movabs rdi, -5839193022849920125
	call is_native_hash_known
	test eax, eax
	je .L84b85
	mov eax, dword ptr [rbp + 48]
	mov ecx, r15d
	lea rsi, [rbp - 432]
	mov qword ptr [rsi + 32], rcx
	movaps xmm0, xmmword ptr [rbp - 256]
	movups xmmword ptr [rsi + 40], xmm0
	mov eax, eax
	mov qword ptr [rsi + 56], rax
	movups xmm0, xmmword ptr [r14]
	movaps xmmword ptr [rsi], xmm0
	movups xmm0, xmmword ptr [rbx]
	movaps xmmword ptr [rsi + 16], xmm0
	mov rdi, r13
	mov edx, 8
	call call_game_native
	mov eax, dword ptr [rax]
	test rax, rax
	je .L84bb4
	lea rcx, [rbp - 240]
	mov qword ptr [rcx], 0
	xorps xmm0, xmm0
	lea rdx, [rbp - 272]
	movaps xmmword ptr [rdx], xmm0
	movaps xmmword ptr [rdx - 16], xmm0
	movaps xmmword ptr [rdx - 32], xmm0
	lea r8, [rbp - 288]
	lea rsi, [rbp - 368]
	mov qword ptr [rsi], rax
	mov qword ptr [rsi + 8], rcx
	lea rax, [rbp - 304]
	mov qword ptr [rsi + 16], rax
	mov qword ptr [rsi + 24], r8
	mov qword ptr [rsi + 32], rdx
	movups xmmword ptr [rsi + 40], xmm0
	movabs rdi, -5839193022849920125
	mov edx, 6
	call call_game_native
	cmp dword ptr [rax], 2
	jne .L84be3
	movzx eax, byte ptr [rbp - 240]
	xor ebx, ebx
	test rax, rax
	setne bl
	test r12, r12
	je .L84b02
	test rax, rax
	je .L84b02
	movaps xmm0, xmmword ptr [rbp - 304]
	movaps xmm1, xmmword ptr [rbp - 288]
	movaps xmm2, xmmword ptr [rbp - 272]
	movups xmmword ptr [r12 + 32], xmm2
	movups xmmword ptr [r12 + 16], xmm1
	movups xmmword ptr [r12], xmm0
	mov ebx, 1
	jmp .L84b02
.L84ad5:
	mov eax, dword ptr [rip + world_int_384fc4]
	mov ebx, 4294967295
	cmp eax, 9
	jg .L84b02
	inc eax
	mov dword ptr [rip + world_int_384fc4], eax
	lea rdi, [rip + aRaycastS]
	lea rsi, [rip + aAPointThatIsNo]
.L84afb:
	xor eax, eax
	call write_log_line_cc1cc
.L84b02:
	mov eax, ebx
	movaps xmm6, xmmword ptr [rbp - 224]
	movaps xmm7, xmmword ptr [rbp - 208]
	movaps xmm8, xmmword ptr [rbp - 192]
	movaps xmm9, xmmword ptr [rbp - 176]
	movaps xmm10, xmmword ptr [rbp - 160]
	movaps xmm11, xmmword ptr [rbp - 144]
	movaps xmm12, xmmword ptr [rbp - 128]
	movaps xmm13, xmmword ptr [rbp - 112]
	movaps xmm14, xmmword ptr [rbp - 96]
	movaps xmm15, xmmword ptr [rbp - 80]
	add rsp, 376
	pop rbx
	pop rdi
	pop rsi
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L84b5a:
	mov eax, dword ptr [rip + world_int_384fc4]
	mov ebx, 4294967295
	cmp eax, 9
	jg .L84b02
	inc eax
	mov dword ptr [rip + world_int_384fc4], eax
	lea rdi, [rip + aRaycastS]
	lea rsi, [rip + aOutsideOfAScri]
	jmp .L84afb
.L84b85:
	mov eax, dword ptr [rip + world_int_384fc4]
	mov ebx, 4294967295
	cmp eax, 9
	jg .L84b02
	inc eax
	mov dword ptr [rip + world_int_384fc4], eax
	lea rdi, [rip + aRaycastS]
	lea rsi, [rip + aThisGameDoesNo]
	jmp .L84afb
.L84bb4:
	mov eax, dword ptr [rip + world_int_384fc4]
	mov ebx, 4294967295
	cmp eax, 9
	jg .L84b02
	inc eax
	mov dword ptr [rip + world_int_384fc4], eax
	lea rdi, [rip + aRaycastS]
	lea rsi, [rip + aAllRaysOfTheGa]
	jmp .L84afb
.L84be3:
	mov eax, dword ptr [rip + world_int_384fc4]
	mov ebx, 4294967295
	cmp eax, 9
	jg .L84b02
	inc eax
	mov dword ptr [rip + world_int_384fc4], eax
	lea rdi, [rip + aRaycastS]
	lea rsi, [rip + aTheGameGivesNo]
	jmp .L84afb
	lea rax, [rip + project_world_to_screen]
	jmp inside_434d7
	.size raycast, . - raycast
.endif

// Script function that lists world objects near a point.
.ifndef FROM_C_worldGetNear
	.section .text.worldGetNear,"ax",@progbits
	.globl worldGetNear
	.type worldGetNear,@function
worldGetNear:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rsi
	push rdi
	push rbx
	sub rsp, 248
	movaps xmmword ptr [rbp - 80], xmm15
	movaps xmmword ptr [rbp - 96], xmm14
	movaps xmmword ptr [rbp - 112], xmm13
	movaps xmmword ptr [rbp - 128], xmm12
	movaps xmmword ptr [rbp - 144], xmm11
	movaps xmmword ptr [rbp - 160], xmm10
	movaps xmmword ptr [rbp - 176], xmm9
	movaps xmmword ptr [rbp - 192], xmm8
	movaps xmmword ptr [rbp - 208], xmm7
	movaps xmmword ptr [rbp - 224], xmm6
	mov ebx, 4294967295
	cmp ecx, 2
	ja .L84f73
	mov r15, rdx
	test rdx, rdx
	je .L84f73
	movss xmm1, dword ptr [r15]
	subss xmm1, xmm1
	xorps xmm0, xmm0
	ucomiss xmm1, xmm0
	jne .L84f73
	jp .L84f73
	movss xmm1, dword ptr [r15 + 4]
	subss xmm1, xmm1
	ucomiss xmm1, xmm0
	jne .L84f73
	jp .L84f73
	movss xmm1, dword ptr [r15 + 8]
	subss xmm1, xmm1
	ucomiss xmm1, xmm0
	jne .L84f73
	jp .L84f73
	ucomiss xmm0, xmm2
	ja .L84f73
	movaps xmm0, xmm2
	subss xmm0, xmm2
	xorps xmm1, xmm1
	ucomiss xmm0, xmm1
	jne .L84f73
	jp .L84f73
	mov r12d, dword ptr [rbp + 48]
	test r12d, r12d
	js .L84f73
	mov r13d, ecx
	test r9, r9
	jne .L84d1d
	test r12d, r12d
	jne .L84f73
.L84d1d:
	mov qword ptr [rbp - 272], r9
	movss dword ptr [rbp - 248], xmm2
	call is_on_script_thread
	test al, al
	je .L84f73
	mov edi, r13d
	xor esi, esi
	xor edx, edx
	call list_catalogue_keys
	mov r14d, eax
	test eax, eax
	jle .L84f41
	mov edi, r14d
	shl rdi, 4
	call malloc
	mov qword ptr [rbp - 232], rax
	cmp r14d, r12d
	mov eax, r12d
	mov qword ptr [rbp - 240], r14
	cmovl eax, r14d
	lea rdi, [4*rax + 4]
	call malloc
	mov rsi, qword ptr [rbp - 232]
	test rsi, rsi
	je .L84f46
	test rax, rax
	je .L84f46
	mov qword ptr [rbp - 256], rax
	mov edi, r13d
	mov r13, qword ptr [rbp - 240]
	mov edx, r13d
	call list_catalogue_keys
	test eax, eax
	jle .L84f56
	cmp eax, r13d
	cmovl r13d, eax
	mov esi, r12d
	xor r12d, r12d
	xor ebx, ebx
	mov dword ptr [rbp - 244], 0
	mov r14, qword ptr [rbp - 232]
	mov qword ptr [rbp - 240], r13
	mov qword ptr [rbp - 264], rsi
.L84de9:
	mov r13, r12
	shl r13, 4
	mov rdi, qword ptr [r14 + r13]
	mov rsi, qword ptr [r14 + r13 + 8]
	call check_entity_exists
	test al, al
	je .L84f2c
	add r13, r14
	movups xmm0, xmmword ptr [r13]
	movaps xmmword ptr [rbp - 304], xmm0
	lea rax, [rbp - 288]
	xorps xmm0, xmm0
	movaps xmmword ptr [rax], xmm0
	movabs rdi, 7810943464322015481
	lea rsi, [rbp - 304]
	mov edx, 3
	call call_game_native
	movss xmm0, dword ptr [rax]
	movss xmm1, dword ptr [rax + 4]
	movss xmm2, dword ptr [rax + 8]
	subss xmm0, dword ptr [r15]
	subss xmm1, dword ptr [r15 + 4]
	subss xmm2, dword ptr [r15 + 8]
	mulss xmm1, xmm1
	mulss xmm0, xmm0
	addss xmm0, xmm1
	mulss xmm2, xmm2
	addss xmm2, xmm0
	xorps xmm0, xmm0
	sqrtss xmm0, xmm2
	movss xmm1, dword ptr [rbp - 248]
	ucomiss xmm1, xmm0
	jb .L84f1c
	xor eax, eax
	mov ecx, dword ptr [rbp + 48]
	mov r8d, dword ptr [rbp - 244]
	cmp r8d, ecx
	setl dl
	cmovl ecx, r8d
	test ecx, ecx
	mov r10, qword ptr [rbp - 272]
	mov r11, qword ptr [rbp - 256]
	mov rsi, qword ptr [rbp - 264]
	jle .L84ef6
	mov ecx, ecx
	mov r8, rcx
	shl r8, 4
	add r8, r10
.L84ec3:
	movss xmm1, dword ptr [r11 + 4*rcx - 4]
	ucomiss xmm1, xmm0
	jbe .L84ef6
	cmp rcx, rsi
	jge .L84ee3
	movss dword ptr [r11 + 4*rcx], xmm1
	movups xmm1, xmmword ptr [r8 - 16]
	movups xmmword ptr [r8], xmm1
.L84ee3:
	dec rcx
	add r8, -16
	lea r9, [rcx + 1]
	cmp r9, 1
	ja .L84ec3
	xor ecx, ecx
.L84ef6:
	inc ebx
	mov al, dl
	add dword ptr [rbp - 244], eax
	cmp ecx, dword ptr [rbp + 48]
	jge .L84f1c
	movsxd rax, ecx
	movss dword ptr [r11 + 4*rax], xmm0
	shl rax, 4
	movups xmm0, xmmword ptr [r13]
	movups xmmword ptr [r10 + rax], xmm0
.L84f1c:
	mov r13, qword ptr [rbp - 240]
	mov r14, qword ptr [rbp - 232]
	jmp .L84f33
.L84f2c:
	mov r13, qword ptr [rbp - 240]
.L84f33:
	inc r12
	cmp r12, r13
	jne .L84de9
	jmp .L84f5f
.L84f41:
	mov ebx, r14d
	jmp .L84f73
.L84f46:
	mov r14, rax
	mov rdi, rsi
	call free
	mov rdi, r14
	jmp .L84f6e
.L84f56:
	xor ebx, ebx
	mov r14, qword ptr [rbp - 232]
.L84f5f:
	mov rdi, r14
	call free
	mov rdi, qword ptr [rbp - 256]
.L84f6e:
	call free
.L84f73:
	mov eax, ebx
	movaps xmm6, xmmword ptr [rbp - 224]
	movaps xmm7, xmmword ptr [rbp - 208]
	movaps xmm8, xmmword ptr [rbp - 192]
	movaps xmm9, xmmword ptr [rbp - 176]
	movaps xmm10, xmmword ptr [rbp - 160]
	movaps xmm11, xmmword ptr [rbp - 144]
	movaps xmm12, xmmword ptr [rbp - 128]
	movaps xmm13, xmmword ptr [rbp - 112]
	movaps xmm14, xmmword ptr [rbp - 96]
	movaps xmm15, xmmword ptr [rbp - 80]
	add rsp, 248
	pop rbx
	pop rdi
	pop rsi
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size worldGetNear, . - worldGetNear
.endif

// Calls a native that turns a world position into screen coordinates.
.ifndef FROM_C_project_world_to_screen
	.section .text.project_world_to_screen,"ax",@progbits
	.globl project_world_to_screen
	.type project_world_to_screen,@function
project_world_to_screen:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	mov rbx, rdx
	mov r14, rsi
	movabs rax, -4647714812233515008
	mov qword ptr [rbp - 48], rax
	movss xmm3, dword ptr [rip + int_16c684]
	test rdi, rdi
	je .L850a6
	mov r15, rdi
	movss xmm1, dword ptr [rdi]
	subss xmm1, xmm1
	xorps xmm0, xmm0
	ucomiss xmm1, xmm0
	jne .L850a6
	jp .L850a6
	movss xmm1, dword ptr [r15 + 4]
	subss xmm1, xmm1
	ucomiss xmm1, xmm0
	jne .L850a6
	jp .L850a6
	movss xmm0, dword ptr [r15 + 8]
	subss xmm0, xmm0
	xorps xmm1, xmm1
	ucomiss xmm0, xmm1
	jne .L850a6
	jp .L850a6
	call is_on_script_thread
	test al, al
	je .L85113
	movabs r12, 3707853621232085072
	mov rdi, r12
	call is_native_hash_known
	test eax, eax
	je .L85113
	lea rax, [rbp - 48]
	lea rsi, [rbp - 80]
	mov qword ptr [rsi + 16], rax
	lea r13, [rbp - 44]
	mov qword ptr [rsi + 24], r13
	movups xmm0, xmmword ptr [r15]
	movaps xmmword ptr [rsi], xmm0
	mov rdi, r12
	mov edx, 4
	call call_game_native
	cmp byte ptr [rax], 0
	setne al
	movss xmm0, dword ptr [r13 - 4]
	movss xmm3, dword ptr [r13]
	jmp .L850ab
.L850a6:
	xor eax, eax
.L850a8:
	movaps xmm0, xmm3
.L850ab:
	xorps xmm1, xmm1
	ucomiss xmm0, xmm1
	setae cl
	and cl, al
	movss xmm2, dword ptr [rip + int_16c594]
	ucomiss xmm2, xmm0
	setae al
	ucomiss xmm3, xmm1
	setae dl
	and dl, al
	and dl, cl
	ucomiss xmm2, xmm3
	setae al
	and al, dl
	test r14, r14
	je .L850ec
	test al, al
	jne .L850e7
	movss xmm0, dword ptr [rip + int_16c684]
.L850e7:
	movss dword ptr [r14], xmm0
.L850ec:
	test rbx, rbx
	je .L85101
	test al, al
	jne .L850fd
	movss xmm3, dword ptr [rip + int_16c684]
.L850fd:
	movss dword ptr [rbx], xmm3
.L85101:
	movzx eax, al
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L85113:
	xor eax, eax
	movss xmm3, dword ptr [rip + int_16c684]
	jmp .L850a8
	.size project_world_to_screen, . - project_world_to_screen
.endif

// Script function that sets a timecycle modifier.
.ifndef FROM_C_timecycleSet
	.section .text.timecycleSet,"ax",@progbits
	.globl timecycleSet
	.type timecycleSet,@function
timecycleSet:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rsi
	push rdi
	push rbx
	sub rsp, 192
	movaps xmmword ptr [rbp - 64], xmm15
	movaps xmmword ptr [rbp - 80], xmm14
	movaps xmmword ptr [rbp - 96], xmm13
	movaps xmmword ptr [rbp - 112], xmm12
	movaps xmmword ptr [rbp - 128], xmm11
	movaps xmmword ptr [rbp - 144], xmm10
	movaps xmmword ptr [rbp - 160], xmm9
	movaps xmmword ptr [rbp - 176], xmm8
	movaps xmmword ptr [rbp - 192], xmm7
	movaps xmmword ptr [rbp - 208], xmm6
	movss dword ptr [rbp - 212], xmm1
	mov r15d, ecx
	call is_on_script_thread
	movss xmm0, dword ptr [rbp - 212]
	subss xmm0, xmm0
	xor r14d, r14d
	xorps xmm1, xmm1
	ucomiss xmm0, xmm1
	jne .L8d595
	jp .L8d595
	test al, al
	je .L8d595
	movabs rbx, 7790466683775927997
	mov eax, r15d
	lea r14, [rbp - 240]
	mov qword ptr [r14], rax
	xorps xmm0, xmm0
	movups xmmword ptr [r14 + 8], xmm0
	movabs rdi, 828143306120463862
	mov rsi, r14
	mov edx, 2
	call call_game_native
	movd xmm0, dword ptr [rbp - 212]
	movd eax, xmm0
	mov qword ptr [r14], rax
	xor r12d, r12d
	mov qword ptr [r14 + 8], r12
	movabs rdi, 4229936440295338851
	lea r15, [rbp - 240]
	mov r14d, 1
	mov rsi, r15
	mov edx, 1
	call call_game_native
	xor edi, edi
	call give_mods_frame_turn
	mov qword ptr [r15], r12
	lea rsi, [rbp - 240]
	mov rdi, rbx
	xor edx, edx
	call call_game_native
	test byte ptr [rax + 3], -128
	je .L8d595
	lea r14, [rbp - 240]
.L8d558:
	mov r15d, r12d
	cmp r12d, 9
	je .L8d58a
	xor edi, edi
	call give_mods_frame_turn
	mov qword ptr [rbp - 240], 0
	mov rdi, rbx
	mov rsi, r14
	xor edx, edx
	call call_game_native
	lea r12d, [r15 + 1]
	test byte ptr [rax + 3], -128
	jne .L8d558
.L8d58a:
	xor r14d, r14d
	cmp r15d, 9
	setb r14b
.L8d595:
	mov eax, r14d
	movaps xmm6, xmmword ptr [rbp - 208]
	movaps xmm7, xmmword ptr [rbp - 192]
	movaps xmm8, xmmword ptr [rbp - 176]
	movaps xmm9, xmmword ptr [rbp - 160]
	movaps xmm10, xmmword ptr [rbp - 144]
	movaps xmm11, xmmword ptr [rbp - 128]
	movaps xmm12, xmmword ptr [rbp - 112]
	movaps xmm13, xmmword ptr [rbp - 96]
	movaps xmm14, xmmword ptr [rbp - 80]
	movaps xmm15, xmmword ptr [rbp - 64]
	add rsp, 192
	pop rbx
	pop rdi
	pop rsi
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	int3
	lea rax, [rip + reset_world_setting]
	jmp inside_434d7
	lea rax, [rip + get_value_if_output]
	jmp inside_434d7
	movaps xmm0, xmm1
	subss xmm0, xmm1
	xorps xmm2, xmm2
	ucomiss xmm0, xmm2
	jne inside_8d6b2
	jp inside_8d6b2
	.size timecycleSet, . - timecycleSet
.endif

// Sets a timecycle value from a number.
.ifndef FROM_C_set_timecycle_strength
	.section .text.set_timecycle_strength,"ax",@progbits
	.globl set_timecycle_strength
	.type set_timecycle_strength,@function
set_timecycle_strength:
	push rbp
	mov rbp, rsp
	push rsi
	push rdi
	sub rsp, 160
	movaps xmmword ptr [rbp - 32], xmm15
	movaps xmmword ptr [rbp - 48], xmm14
	movaps xmmword ptr [rbp - 64], xmm13
	movaps xmmword ptr [rbp - 80], xmm12
	movaps xmmword ptr [rbp - 96], xmm11
	movaps xmmword ptr [rbp - 112], xmm10
	movaps xmmword ptr [rbp - 128], xmm9
	movaps xmmword ptr [rbp - 144], xmm8
	movaps xmmword ptr [rbp - 160], xmm7
	movaps xmmword ptr [rbp - 176], xmm6
	mov edi, ecx
	movaps xmm0, xmm1
	call set_timecycle_override
	movzx eax, al
	movaps xmm6, xmmword ptr [rbp - 176]
	movaps xmm7, xmmword ptr [rbp - 160]
	movaps xmm8, xmmword ptr [rbp - 144]
	movaps xmm9, xmmword ptr [rbp - 128]
	movaps xmm10, xmmword ptr [rbp - 112]
	movaps xmm11, xmmword ptr [rbp - 96]
	movaps xmm12, xmmword ptr [rbp - 80]
	movaps xmm13, xmmword ptr [rbp - 64]
	movaps xmm14, xmmword ptr [rbp - 48]
	movaps xmm15, xmmword ptr [rbp - 32]
	add rsp, 160
	pop rdi
	pop rsi
	pop rbp
	ret
	.globl inside_8d6b2
inside_8d6b2:
	xor eax, eax
	ret
	int3
	lea rax, [rip + forward_world_action]
	jmp inside_434d7
	.size set_timecycle_strength, . - set_timecycle_strength
.endif

// Unsure: calls two natives, the second with the value 1.0.
.ifndef FROM_C_reset_world_setting
	.section .text.reset_world_setting,"ax",@progbits
	.globl reset_world_setting
	.type reset_world_setting,@function
reset_world_setting:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 16
	call is_on_script_thread
	test al, al
	je .L8dca0
	xor r14d, r14d
	lea rbx, [rbp - 32]
	mov qword ptr [rbx], r14
	movabs rdi, 3011621743342171405
	mov rsi, rbx
	xor edx, edx
	call call_game_native
	mov qword ptr [rbx], 1065353216
	mov qword ptr [rbx + 8], r14
	movabs rdi, 4229936440295338851
	lea rsi, [rbp - 32]
	mov edx, 1
	call call_game_native
.L8dca0:
	add rsp, 16
	pop rbx
	pop r14
	pop rbp
	ret
	.size reset_world_setting, . - reset_world_setting
.endif

// Creates a map object through the script function and holds a reference.
.ifndef FROM_C_create_world_object
	.section .text.create_world_object,"ax",@progbits
	.globl create_world_object
	.type create_world_object,@function
create_world_object:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 88
	mov rbx, rdx
	mov r14, rsi
	mov r15, rdi
	movabs rdi, 6514398037634465479
	mov rsi, rdx
	call begin_object_creation
	test eax, eax
	je .L10ecd6
	mov qword ptr [rbp - 112], r15
	lea rdi, [rbp - 104]
	xorps xmm0, xmm0
	movups xmmword ptr [rbp - 104], xmm0
	mov qword ptr [rbp - 88], 0
	mov qword ptr [rbp - 80], 1
	movups xmmword ptr [rbp - 72], xmm0
	movups xmmword ptr [rbp - 56], xmm0
	mov qword ptr [rbp - 40], 0
	mov eax, eax
	mov qword ptr [rbp - 32], rax
	mov edx, 12
	mov rsi, r14
	call memcpy_import
	movabs rdi, -5343185297329398041
	call begin_native_call_context
	mov rdi, qword ptr [rbp - 112]
	call add_native_call_argument
	mov rdi, qword ptr [rbp - 104]
	call add_native_call_argument
	mov rdi, qword ptr [rbp - 96]
	call add_native_call_argument
	mov rdi, qword ptr [rbp - 88]
	call add_native_call_argument
	mov rdi, qword ptr [rbp - 80]
	call add_native_call_argument
	mov rdi, qword ptr [rbp - 72]
	call add_native_call_argument
	mov rdi, qword ptr [rbp - 64]
	call add_native_call_argument
	mov rdi, qword ptr [rbp - 56]
	call add_native_call_argument
	mov rdi, qword ptr [rbp - 48]
	call add_native_call_argument
	mov rdi, qword ptr [rbp - 40]
	call add_native_call_argument
	mov rdi, qword ptr [rbp - 32]
	call add_native_call_argument
	call run_prepared_native_handler
	mov rdi, qword ptr [rax]
	mov rsi, rbx
	call finish_object_creation
	jmp .L10ecd8
.L10ecd6:
	xor eax, eax
.L10ecd8:
	add rsp, 88
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size create_world_object, . - create_world_object
.endif

// Stores the addresses used for weather, gravity and related values.
.ifndef FROM_C_set_game_setting_addresses
	.section .text.set_game_setting_addresses,"ax",@progbits
	.globl set_game_setting_addresses
	.type set_game_setting_addresses,@function
set_game_setting_addresses:
	push rbp
	mov rbp, rsp
	mov rax, qword ptr [rdi + 64]
	mov qword ptr [rip + world_long_484670], rax
	movups xmm0, xmmword ptr [rdi]
	movups xmm1, xmmword ptr [rdi + 16]
	movups xmm2, xmmword ptr [rdi + 32]
	movups xmm3, xmmword ptr [rdi + 48]
	movups xmmword ptr [rip + world_block_484660], xmm3
	movups xmmword ptr [rip + block_484650], xmm2
	movups xmmword ptr [rip + block_484640], xmm1
	movups xmmword ptr [rip + world_block_484630], xmm0
	pop rbp
	ret
	.byte 0x0f,0x1f,0x40,0x00
	.size set_game_setting_addresses, . - set_game_setting_addresses
.endif

// Returns the block of stored game addresses.
.ifndef FROM_C_get_game_setting_addresses
	.section .text.get_game_setting_addresses,"ax",@progbits
	.globl get_game_setting_addresses
	.type get_game_setting_addresses,@function
get_game_setting_addresses:
	push rbp
	mov rbp, rsp
	lea rax, [rip + world_block_484630]
	pop rbp
	ret
	nop dword ptr [rax]
	.size get_game_setting_addresses, . - get_game_setting_addresses
.endif

// Tells whether the needed weather address is present.
.ifndef FROM_C_is_weather_watch_possible
	.section .text.is_weather_watch_possible,"ax",@progbits
	.globl is_weather_watch_possible
	.type is_weather_watch_possible,@function
is_weather_watch_possible:
	mov rsi, qword ptr [rip + world_data_484648]
	test rsi, rsi
	je .L11a7ff
	push rbp
	mov rbp, rsp
	sub rsp, 16
	lea rdi, [rbp - 1]
	mov edx, 1
	call memcpy_import
	cmp byte ptr [rbp - 1], 0
	setne al
	add rsp, 16
	pop rbp
	ret
.L11a7ff:
	xor eax, eax
	ret
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size is_weather_watch_possible, . - is_weather_watch_possible
.endif

// Reads the gravity value and returns it only if it looks right.
.ifndef FROM_C_read_game_gravity
	.section .text.read_game_gravity,"ax",@progbits
	.globl read_game_gravity
	.type read_game_gravity,@function
read_game_gravity:
	mov rsi, qword ptr [rip + world_block_484660]
	xorps xmm0, xmm0
	test rsi, rsi
	je .L11a910
	cmp qword ptr [rip + world_data_484668], 0
	je .L11a910
	cmp qword ptr [rip + world_long_484670], 0
	je .L11a910
	push rbp
	mov rbp, rsp
	sub rsp, 16
	lea rdi, [rbp - 4]
	mov edx, 4
	call memcpy_import
	movss xmm0, dword ptr [rbp - 4]
	movss dword ptr [rbp - 16], xmm0
	mov rsi, qword ptr [rip + world_data_484668]
	lea rdi, [rbp - 4]
	mov edx, 4
	call memcpy_import
	movss xmm0, dword ptr [rbp - 4]
	movss dword ptr [rbp - 12], xmm0
	mov rsi, qword ptr [rip + world_data_484668]
	add rsi, 4
	lea rdi, [rbp - 4]
	mov edx, 4
	call memcpy_import
	movss xmm0, dword ptr [rbp - 4]
	movss dword ptr [rbp - 8], xmm0
	mov rsi, qword ptr [rip + world_data_484668]
	add rsi, 8
	lea rdi, [rbp - 4]
	mov edx, 4
	call memcpy_import
	movss xmm3, dword ptr [rbp - 16]
	xorps xmm0, xmm0
	ucomiss xmm3, xmm0
	jbe .L11a90b
	movss xmm1, dword ptr [rip + int_16c9f0]
	ucomiss xmm1, xmm3
	jbe .L11a90b
	movss xmm1, dword ptr [rbp - 4]
	addss xmm1, xmm3
	movss xmm4, dword ptr [rbp - 8]
	mulss xmm4, xmm4
	movss xmm2, dword ptr [rbp - 12]
	mulss xmm2, xmm2
	addss xmm2, xmm4
	mulss xmm1, xmm1
	addss xmm1, xmm2
	movss xmm2, dword ptr [rip + int_16c9ac]
	ucomiss xmm2, xmm1
	jbe .L11a90b
	movaps xmm0, xmm3
.L11a90b:
	add rsp, 16
	pop rbp
.L11a910:
	ret
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size read_game_gravity, . - read_game_gravity
.endif

// Writes a new gravity into the game's related values.
.ifndef FROM_C_write_game_gravity
	.section .text.write_game_gravity,"ax",@progbits
	.globl write_game_gravity
	.type write_game_gravity,@function
write_game_gravity:
	push rbp
	mov rbp, rsp
	sub rsp, 16
	movaps xmmword ptr [rbp - 16], xmm0
	call read_game_gravity
	xorps xmm1, xmm1
	ucomiss xmm0, xmm1
	jbe .L11a98e
	mov rax, qword ptr [rip + world_long_484670]
	movaps xmm3, xmmword ptr [rbp - 16]
	movaps xmm2, xmm3
	shufps xmm2, xmm3, 0
	mulps xmm2, xmmword ptr [rip + world_block_16bfd0]
	mulps xmm2, xmm2
	movlps qword ptr [rax], xmm2
	movss xmm2, dword ptr [rip + world_int_16c6fc]
	mulss xmm2, xmm3
	mulss xmm2, xmm2
	movss dword ptr [rax + 8], xmm2
	movaps xmm2, xmmword ptr [rip + block_16c1e0]
	xorps xmm2, xmm3
	mov rax, qword ptr [rip + world_data_484668]
	movss dword ptr [rax + 8], xmm2
	mov rax, qword ptr [rip + world_block_484660]
	movss dword ptr [rax], xmm3
.L11a98e:
	ucomiss xmm0, xmm1
	seta al
	add rsp, 16
	pop rbp
	ret
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
	.size write_game_gravity, . - write_game_gravity
.endif

// Unsure: validates and returns a game state pointer from the address block.
.ifndef FROM_C_find_weather_state_pointer
	.section .text.find_weather_state_pointer,"ax",@progbits
	.globl find_weather_state_pointer
	.type find_weather_state_pointer,@function
find_weather_state_pointer:
	mov rsi, qword ptr [rip + world_block_484630]
	test rsi, rsi
	je .L11aa49
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 16
	lea rdi, [rbp - 24]
	mov edx, 8
	call memcpy_import
	mov rbx, qword ptr [rbp - 24]
	xor eax, eax
	cmp rbx, 65536
	jb .L11aa40
	mov ecx, ebx
	and ecx, 7
	jne .L11aa40
	lea rsi, [rbx + 392]
	lea rdi, [rbp - 24]
	mov edx, 4
	call memcpy_import
	mov r14d, dword ptr [rbp - 24]
	lea rsi, [rbx + 396]
	lea rdi, [rbp - 24]
	mov edx, 4
	call memcpy_import
	mov ecx, dword ptr [rbp - 24]
	xor eax, eax
	test ecx, ecx
	js .L11aa40
	cmp r14d, 100
	jg .L11aa40
	cmp ecx, r14d
	jg .L11aa40
	lea rsi, [rbx + 401]
	lea rdi, [rbp - 24]
	mov edx, 1
	call memcpy_import
	xor eax, eax
	cmp byte ptr [rbp - 24], 2
	cmovb rax, rbx
.L11aa40:
	add rsp, 16
	pop rbx
	pop r14
	pop rbp
	ret
.L11aa49:
	xor eax, eax
	ret
	.byte 0x0f,0x1f,0x40,0x00
	.size find_weather_state_pointer, . - find_weather_state_pointer
.endif

// Unsure: returns the stored address of the script weather handler.
.ifndef FROM_C_get_weather_watch_target
	.section .text.get_weather_watch_target,"ax",@progbits
	.globl get_weather_watch_target
	.type get_weather_watch_target,@function
get_weather_watch_target:
	push rbp
	mov rbp, rsp
	mov rax, qword ptr [rip + world_long_489258]
	pop rbp
	ret
	nop dword ptr [rax]
	.size get_weather_watch_target, . - get_weather_watch_target
.endif

// Reads the entries of a police settings sheet into a buffer.
.ifndef FROM_C_read_police_sheet
	.section .text.read_police_sheet,"ax",@progbits
	.globl read_police_sheet
	.type read_police_sheet,@function
read_police_sheet:
	mov dword ptr [rsi + 3584], 0
	xor eax, eax
	test edi, edi
	je .L120b52
	mov rcx, qword ptr [rip + world_long_489208]
	test rcx, rcx
	je .L120b52
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 56
	mov rbx, rsi
	call rcx
	mov r14, rax
	add rax, -65536
	shr rax, 16
	cmp rax, 2147483646
	ja .L120b42
	mov rdi, qword ptr [rip + world_long_489210]
	call qword ptr [rip + world_long_489218]
	lea rsi, [r14 + 88]
	lea rdi, [rbp - 48]
	mov edx, 4
	call memcpy_import
	mov r15d, dword ptr [rbp - 48]
	add r14, 96
	lea rdi, [rbp - 48]
	mov edx, 8
	mov rsi, r14
	call memcpy_import
	mov qword ptr [rbp - 56], r15
	cmp r15, 64
	jbe .L120b53
.L120b31:
	mov rdi, qword ptr [rip + world_long_489210]
	call qword ptr [rip + world_long_489220]
	mov al, 1
	jmp .L120b44
.L120b42:
	xor eax, eax
.L120b44:
	add rsp, 56
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
.L120b52:
	ret
.L120b53:
	mov rcx, qword ptr [rbp - 48]
	mov rsi, qword ptr [rbp - 56]
	test rsi, rsi
	setne al
	movabs rdx, -140737488355328
	mov qword ptr [rbp - 88], rcx
	add rcx, rdx
	add rdx, 65536
	cmp rcx, rdx
	setb cl
	test rsi, rsi
	je .L120b31
	and al, cl
	jne .L120b31
	shl qword ptr [rbp - 56], 4
	xor r12d, r12d
	movabs rax, -140737488355328
	add rax, 65536
	mov qword ptr [rbp - 80], rax
	jmp .L120bbd
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L120bb0:
	inc r12
	cmp r12, qword ptr [rbp - 56]
	je .L120b31
.L120bbd:
	mov rax, r12
	shr rax, 4
	imul r14, rax, 272
	add r14, qword ptr [rbp - 88]
	mov r15d, r12d
	and r15d, 15
	lea rsi, [r14 + r15]
	mov edx, 1
	lea rdi, [rbp - 48]
	call memcpy_import
	cmp byte ptr [rbp - 48], -128
	je .L120bb0
	shl r15d, 4
	lea rsi, [r15 + r14]
	add rsi, 24
	mov edx, 8
	lea rdi, [rbp - 48]
	call memcpy_import
	mov r15, qword ptr [rbp - 48]
	lea rax, [r15 - 65536]
	movabs rcx, 140737488289792
	cmp rax, rcx
	jae .L120bb0
	mov edx, 4
	lea r14, [rbp - 48]
	mov rdi, r14
	mov rsi, r15
	call memcpy_import
	mov r13d, dword ptr [rbp - 48]
	add r15, 8
	mov edx, 8
	mov rdi, r14
	mov rsi, r15
	call memcpy_import
	mov qword ptr [rbp - 64], r13
	cmp r13, 64
	ja .L120bb0
	mov rsi, qword ptr [rbp - 48]
	mov rdx, qword ptr [rbp - 64]
	test rdx, rdx
	setne al
	movabs rcx, -140737488355328
	mov qword ptr [rbp - 96], rsi
	add rcx, rsi
	cmp rcx, qword ptr [rbp - 80]
	setb cl
	test rdx, rdx
	je .L120bb0
	and al, cl
	jne .L120bb0
	shl qword ptr [rbp - 64], 4
	xor r13d, r13d
	jmp .L120cad
	nop dword ptr [rax]
.L120ca0:
	inc r13
	cmp r13, qword ptr [rbp - 64]
	je .L120bb0
.L120cad:
	mov rax, r13
	shr rax, 4
	imul r14, rax, 272
	add r14, qword ptr [rbp - 96]
	mov r15d, r13d
	and r15d, 15
	lea rsi, [r14 + r15]
	mov edx, 1
	lea rdi, [rbp - 48]
	call memcpy_import
	cmp byte ptr [rbp - 48], -128
	je .L120ca0
	shl r15d, 4
	lea rsi, [r15 + r14]
	add rsi, 24
	mov edx, 8
	lea rdi, [rbp - 48]
	call memcpy_import
	mov r15, qword ptr [rbp - 48]
	lea rax, [r15 - 65536]
	movabs rcx, 140737488289792
	cmp rax, rcx
	jae .L120ca0
	lea rsi, [r15 + 4]
	mov edx, 4
	lea r14, [rbp - 48]
	mov rdi, r14
	call memcpy_import
	mov eax, dword ptr [rbp - 48]
	mov dword ptr [rbp - 68], eax
	add r15, 8
	mov edx, 8
	mov rdi, r14
	mov rsi, r15
	call memcpy_import
	mov r15, qword ptr [rbp - 48]
	lea rax, [r15 - 65536]
	movabs rcx, 140737488289792
	cmp rax, rcx
	jae .L120ca0
	mov eax, dword ptr [rbp - 68]
	cmp eax, 8
	mov r14d, 8
	cmovb r14d, eax
	test eax, eax
	jne .L120d8d
	jmp .L120ca0
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L120d80:
	add r15, 8
	dec r14
	je .L120ca0
.L120d8d:
	mov edx, 8
	lea rdi, [rbp - 48]
	mov rsi, r15
	call memcpy_import
	mov rsi, qword ptr [rbp - 48]
	lea rax, [rsi - 65536]
	movabs rcx, 140737488289792
	cmp rax, rcx
	jae .L120d80
	mov eax, dword ptr [rbx + 3584]
	mov qword ptr [rbx + 8*rax], rsi
	imul rax, rax, 216
	lea rdi, [rbx + rax]
	add rdi, 128
	mov edx, 216
	call memcpy_import
	mov eax, dword ptr [rbx + 3584]
	inc eax
	mov dword ptr [rbx + 3584], eax
	cmp eax, 15
	jbe .L120d80
	jmp .L120b31
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size read_police_sheet, . - read_police_sheet
.endif

// Atomically replaces one value in a police sheet if it is unchanged.
.ifndef FROM_C_change_police_sheet_value
	.section .text.change_police_sheet_value,"ax",@progbits
	.globl change_police_sheet_value
	.type change_police_sheet_value,@function
change_police_sheet_value:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 72
	xor r13d, r13d
	test edi, edi
	je .L120eb3
	mov rax, qword ptr [rip + world_long_489208]
	test rax, rax
	je .L120eb3
	mov r14d, r8d
	mov r15d, ecx
	mov r12, rsi
	mov ebx, edx
	call rax
	lea rcx, [rax - 65536]
	shr rcx, 16
	xor r13d, r13d
	cmp rcx, 2147483646
	ja .L120eb3
	cmp ebx, 215
	ja .L120eb3
	mov ecx, ebx
	and ecx, 3
	jne .L120eb3
	mov dword ptr [rbp - 68], ebx
	mov rdi, qword ptr [rip + world_long_489210]
	mov rbx, rax
	call qword ptr [rip + world_long_489218]
	lea rsi, [rbx + 88]
	lea rdi, [rbp - 48]
	mov edx, 4
	call memcpy_import
	mov r13d, dword ptr [rbp - 48]
	add rbx, 96
	lea rdi, [rbp - 48]
	mov edx, 8
	mov rsi, rbx
	call memcpy_import
	cmp r13, 64
	jbe .L120ec5
.L120ea3:
	xor r13d, r13d
.L120ea6:
	mov rdi, qword ptr [rip + world_long_489210]
	call qword ptr [rip + world_long_489220]
.L120eb3:
	mov eax, r13d
	add rsp, 72
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L120ec5:
	mov rcx, qword ptr [rbp - 48]
	test r13, r13
	setne al
	movabs rdi, -140737488355328
	mov qword ptr [rbp - 104], rcx
	add rcx, rdi
	lea rdx, [rdi + 65536]
	cmp rcx, rdx
	setb cl
	mov rsi, r13
	xor r13d, r13d
	test rsi, rsi
	je .L120ea6
	and al, cl
	jne .L120ea6
	mov rdx, rsi
	mov qword ptr [rbp - 80], r12
	mov dword ptr [rbp - 60], r15d
	mov dword ptr [rbp - 64], r14d
	mov r13, rsi
	shl r13, 4
	xor r14d, r14d
	lea rax, [rdi + 65536]
	mov qword ptr [rbp - 88], rax
	jmp .L120f3c
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L120f30:
	inc r14
	cmp r14, r13
	je .L120ea3
.L120f3c:
	mov rax, r14
	shr rax, 4
	imul rbx, rax, 272
	add rbx, qword ptr [rbp - 104]
	mov r15d, r14d
	and r15d, 15
	lea rsi, [rbx + r15]
	mov edx, 1
	lea rdi, [rbp - 48]
	call memcpy_import
	cmp byte ptr [rbp - 48], -128
	je .L120f30
	shl r15d, 4
	lea rsi, [r15 + rbx]
	add rsi, 24
	mov edx, 8
	lea rdi, [rbp - 48]
	call memcpy_import
	mov rbx, qword ptr [rbp - 48]
	lea rax, [rbx - 65536]
	movabs rcx, 140737488289792
	cmp rax, rcx
	jae .L120f30
	mov edx, 4
	lea r15, [rbp - 48]
	mov rdi, r15
	mov rsi, rbx
	call memcpy_import
	mov r12d, dword ptr [rbp - 48]
	add rbx, 8
	mov edx, 8
	mov rdi, r15
	mov rsi, rbx
	call memcpy_import
	mov qword ptr [rbp - 56], r12
	cmp r12, 64
	ja .L120f30
	mov rsi, qword ptr [rbp - 48]
	mov rdx, qword ptr [rbp - 56]
	test rdx, rdx
	setne al
	movabs rcx, -140737488355328
	mov qword ptr [rbp - 96], rsi
	add rcx, rsi
	cmp rcx, qword ptr [rbp - 88]
	setb cl
	test rdx, rdx
	je .L120f30
	and al, cl
	jne .L120f30
	shl qword ptr [rbp - 56], 4
	xor r12d, r12d
	jmp .L12102d
	.byte 0x0f,0x1f,0x40,0x00
.L121020:
	inc r12
	cmp r12, qword ptr [rbp - 56]
	je .L120f30
.L12102d:
	mov rax, r12
	shr rax, 4
	imul rbx, rax, 272
	add rbx, qword ptr [rbp - 96]
	mov r15d, r12d
	and r15d, 15
	lea rsi, [rbx + r15]
	mov edx, 1
	lea rdi, [rbp - 48]
	call memcpy_import
	cmp byte ptr [rbp - 48], -128
	je .L121020
	shl r15d, 4
	lea rsi, [r15 + rbx]
	add rsi, 24
	mov edx, 8
	lea rdi, [rbp - 48]
	call memcpy_import
	mov rbx, qword ptr [rbp - 48]
	lea rax, [rbx - 65536]
	movabs rcx, 140737488289792
	cmp rax, rcx
	jae .L121020
	lea rsi, [rbx + 4]
	mov edx, 4
	lea r15, [rbp - 48]
	mov rdi, r15
	call memcpy_import
	mov eax, dword ptr [rbp - 48]
	mov dword ptr [rbp - 72], eax
	add rbx, 8
	mov edx, 8
	mov rdi, r15
	mov rsi, rbx
	call memcpy_import
	mov rbx, qword ptr [rbp - 48]
	lea rax, [rbx - 65536]
	movabs rcx, 140737488289792
	cmp rax, rcx
	jae .L121020
	mov eax, dword ptr [rbp - 72]
	cmp eax, 8
	mov r15d, 8
	cmovb r15d, eax
	test eax, eax
	jne .L12110d
	jmp .L121020
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L121100:
	add rbx, 8
	dec r15
	je .L121020
.L12110d:
	mov edx, 8
	lea rdi, [rbp - 48]
	mov rsi, rbx
	call memcpy_import
	mov rax, qword ptr [rbp - 48]
	cmp rax, qword ptr [rbp - 80]
	jne .L121100
	add rax, -65536
	movabs rcx, 140737488289792
	cmp rax, rcx
	jae .L121100
	mov ecx, dword ptr [rbp - 68]
	mov eax, dword ptr [rbp - 60]
	mov edx, dword ptr [rbp - 64]
	mov rsi, qword ptr [rbp - 80]
	lock
	cmpxchg dword ptr [rcx + rsi], edx
	sete r13b
	jmp .L120ea6
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size change_police_sheet_value, . - change_police_sheet_value
.endif

// Stores the addresses for catalogues and time cycle and clears overrides.
.ifndef FROM_C_set_game_table_functions
	.section .text.set_game_table_functions,"ax",@progbits
	.globl set_game_table_functions
	.type set_game_table_functions,@function
set_game_table_functions:
	push rbp
	mov rbp, rsp
	movups xmm0, xmmword ptr [rdi + 64]
	movups xmmword ptr [rip + world_block_4892c0], xmm0
	movups xmm0, xmmword ptr [rdi]
	movups xmm1, xmmword ptr [rdi + 16]
	movups xmm2, xmmword ptr [rdi + 32]
	movups xmm3, xmmword ptr [rdi + 48]
	movups xmmword ptr [rip + world_block_4892b0], xmm3
	movups xmmword ptr [rip + world_block_4892a0], xmm2
	movups xmmword ptr [rip + world_block_489290], xmm1
	movups xmmword ptr [rip + block_489280], xmm0
	mov dword ptr [rip + world_int_4892d0], 0
	pop rbp
	ret
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size set_game_table_functions, . - set_game_table_functions
.endif

// Tells whether a time cycle variable with that hash exists.
.ifndef FROM_C_has_timecycle_variable
	.section .text.has_timecycle_variable,"ax",@progbits
	.globl has_timecycle_variable
	.type has_timecycle_variable,@function
has_timecycle_variable:
	push rbp
	mov rbp, rsp
	call find_timecycle_variable
	test eax, eax
	setns al
	pop rbp
	ret
	.size has_timecycle_variable, . - has_timecycle_variable
.endif

// Searches the game's variable table for a name hash.
.ifndef FROM_C_find_timecycle_variable
	.section .text.find_timecycle_variable,"ax",@progbits
	.globl find_timecycle_variable
	.type find_timecycle_variable,@function
find_timecycle_variable:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov rsi, qword ptr [rip + world_block_4892a0]
	mov ebx, 4294967295
	test rsi, rsi
	je .L1216c4
	cmp qword ptr [rip + world_data_4892a8], 0
	je .L1216c4
	mov r14d, edi
	lea rdi, [rbp - 48]
	mov edx, 8
	call memcpy_import
	test r14d, r14d
	je .L1216c4
	mov r15, qword ptr [rbp - 48]
	lea rax, [r15 - 65536]
	shr rax, 16
	cmp rax, 2147483646
	ja .L1216c4
	xor r13d, r13d
	lea r12, [rbp - 48]
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L121680:
	mov edx, 4
	mov rdi, r12
	mov rsi, r15
	call memcpy_import
	mov eax, dword ptr [rbp - 48]
	cmp r13, rax
	jne .L1216c4
	lea rsi, [r15 + 4]
	mov edx, 4
	mov rdi, r12
	call memcpy_import
	cmp dword ptr [rbp - 48], r14d
	je .L1216c1
	inc r13
	add r15, 24
	cmp r13, 4096
	jne .L121680
	jmp .L1216c4
.L1216c1:
	mov ebx, r13d
.L1216c4:
	mov eax, ebx
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size find_timecycle_variable, . - find_timecycle_variable
.endif

// Returns a value of a found time cycle variable.
.ifndef FROM_C_get_timecycle_variable_default
	.section .text.get_timecycle_variable_default,"ax",@progbits
	.globl get_timecycle_variable_default
	.type get_timecycle_variable_default,@function
get_timecycle_variable_default:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 16
	mov rbx, rsi
	call find_timecycle_variable
	mov r14d, eax
	test eax, eax
	js .L121720
	lea esi, [4*r14]
	add rsi, qword ptr [rip + world_data_4892a8]
	lea rdi, [rbp - 20]
	mov edx, 4
	call memcpy_import
	movss xmm0, dword ptr [rbp - 20]
	movss dword ptr [rbx], xmm0
.L121720:
	test r14d, r14d
	setns al
	add rsp, 16
	pop rbx
	pop r14
	pop rbp
	ret
	nop
	.size get_timecycle_variable_default, . - get_timecycle_variable_default
.endif

// Finds a variable by hash and reads its description.
.ifndef FROM_C_get_timecycle_variable_info
	.section .text.get_timecycle_variable_info,"ax",@progbits
	.globl get_timecycle_variable_info
	.type get_timecycle_variable_info,@function
get_timecycle_variable_info:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rsi
	call find_timecycle_variable
	mov edi, eax
	mov rsi, rbx
	add rsp, 8
	pop rbx
	pop rbp
	.byte 0xe9,0x02,0x00,0x00,0x00
	.byte 0x66,0x90
	.size get_timecycle_variable_info, . - get_timecycle_variable_info
.endif

// Reads the description of the variable at an index.
.ifndef FROM_C_read_timecycle_variable
	.section .text.read_timecycle_variable,"ax",@progbits
	.globl read_timecycle_variable
	.type read_timecycle_variable,@function
read_timecycle_variable:
	xor eax, eax
	test edi, edi
	js .L12186a
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 16
	mov rbx, rsi
	mov rsi, qword ptr [rip + world_block_4892a0]
	test rsi, rsi
	je .L12185e
	cmp qword ptr [rip + world_data_4892a8], 0
	je .L12185e
	mov r14d, edi
	lea rdi, [rbp - 40]
	mov edx, 8
	call memcpy_import
	xor eax, eax
	cmp r14d, 4095
	ja .L12185e
	mov r15, qword ptr [rbp - 40]
	lea rcx, [r15 - 65536]
	shr rcx, 16
	cmp rcx, 2147483646
	ja .L12185e
	lea eax, [8*r14]
	lea eax, [rax + 2*rax]
	add r15, rax
	lea rdi, [rbp - 40]
	mov edx, 4
	mov rsi, r15
	call memcpy_import
	cmp dword ptr [rbp - 40], r14d
	jne .L12185c
	lea rsi, [r15 + 20]
	lea rdi, [rbp - 40]
	mov edx, 4
	call memcpy_import
	mov r12d, dword ptr [rbp - 40]
	add r15, 8
	lea rdi, [rbp - 40]
	mov edx, 4
	mov rsi, r15
	call memcpy_import
	movss xmm0, dword ptr [rbp - 40]
	movss dword ptr [rbp - 44], xmm0
	lea esi, [4*r14]
	add rsi, qword ptr [rip + world_data_4892a8]
	lea rdi, [rbp - 40]
	mov edx, 4
	call memcpy_import
	movss xmm0, dword ptr [rbp - 40]
	mov dword ptr [rbx], r14d
	mov dword ptr [rbx + 4], r12d
	movss xmm1, dword ptr [rbp - 44]
	movss dword ptr [rbx + 8], xmm1
	movss dword ptr [rbx + 12], xmm0
	mov al, 1
	jmp .L12185e
.L12185c:
	xor eax, eax
.L12185e:
	add rsp, 16
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
.L12186a:
	ret
	.byte 0x0f,0x1f,0x44,0x00,0x00
	.size read_timecycle_variable, . - read_timecycle_variable
.endif

// Returns 1.0 for one variable type and otherwise the given value.
.ifndef FROM_C_get_variable_override_scale
	.section .text.get_variable_override_scale,"ax",@progbits
	.globl get_variable_override_scale
	.type get_variable_override_scale,@function
get_variable_override_scale:
	mov ecx, dword ptr [rdi]
	cmp dword ptr [rdi + 4], 3
	je .L12187e
	movdqa xmm1, xmm0
	jmp .L12188b
.L12187e:
	push rbp
	mov rbp, rsp
	movd xmm1, dword ptr [rip + int_16c594]
	pop rbp
.L12188b:
	movd eax, xmm0
	shl rax, 32
	or rax, rcx
	movdqa xmm0, xmm1
	ret
	.byte 0x0f,0x1f,0x44,0x00,0x00
	.size get_variable_override_scale, . - get_variable_override_scale
.endif

// Fills a record with type, defaults and scale for a variable value.
.ifndef FROM_C_init_variable_value_record
	.section .text.init_variable_value_record,"ax",@progbits
	.globl init_variable_value_record
	.type init_variable_value_record,@function
init_variable_value_record:
	push rbp
	mov rbp, rsp
	mov rax, rdi
	mov dword ptr [rdi], 1
	mov dword ptr [rdi + 4], edx
	mov qword ptr [rdi + 8], rsi
	xorps xmm0, xmm0
	movups xmmword ptr [rdi + 16], xmm0
	movups xmmword ptr [rdi + 32], xmm0
	movups xmmword ptr [rdi + 48], xmm0
	mov qword ptr [rdi + 64], 0
	mov qword ptr [rdi + 72], 4
	mov dword ptr [rdi + 80], ecx
	mov dword ptr [rdi + 84], 4294967295
	movss xmm0, dword ptr [rip + int_16c594]
	movlps qword ptr [rdi + 88], xmm0
	pop rbp
	ret
	.byte 0x0f,0x1f,0x44,0x00,0x00
	.size init_variable_value_record, . - init_variable_value_record
.endif

// Calls the stored game function when present.
.ifndef FROM_C_call_timecycle_apply_function
	.section .text.call_timecycle_apply_function,"ax",@progbits
	.globl call_timecycle_apply_function
	.type call_timecycle_apply_function,@function
call_timecycle_apply_function:
	push rbp
	mov rbp, rsp
	mov rax, qword ptr [rip + world_block_4892b0]
	test rax, rax
	je .L121903
	pop rbp
	jmp rax
.L121903:
	pop rbp
	ret
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size call_timecycle_apply_function, . - call_timecycle_apply_function
.endif

// Returns the address and count of the game's modifier list.
.ifndef FROM_C_get_timecycle_modifier_list
	.section .text.get_timecycle_modifier_list,"ax",@progbits
	.globl get_timecycle_modifier_list
	.type get_timecycle_modifier_list,@function
get_timecycle_modifier_list:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 16
	mov rsi, qword ptr [rip + world_block_4892c0]
	xor ebx, ebx
	test rsi, rsi
	je .L121976
	mov r14, rdi
	add rsi, 112
	lea rdi, [rbp - 32]
	mov edx, 8
	call memcpy_import
	mov rax, qword ptr [rbp - 32]
	lea rcx, [rax - 65536]
	shr rcx, 16
	cmp rcx, 2147483646
	ja .L121976
	mov qword ptr [r14], rax
	mov rsi, qword ptr [rip + world_block_4892c0]
	add rsi, 120
	lea rdi, [rbp - 18]
	mov edx, 2
	call memcpy_import
	movzx ebx, word ptr [rbp - 18]
.L121976:
	mov eax, ebx
	add rsp, 16
	pop rbx
	pop r14
	pop rbp
	ret
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size get_timecycle_modifier_list, . - get_timecycle_modifier_list
.endif

// Returns one of two lists of the time cycle by index.
.ifndef FROM_C_get_timecycle_cycle_list
	.section .text.get_timecycle_cycle_list,"ax",@progbits
	.globl get_timecycle_cycle_list
	.type get_timecycle_cycle_list,@function
get_timecycle_cycle_list:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 24
	mov rax, qword ptr [rip + world_block_4892c0]
	xor ebx, ebx
	test rax, rax
	je .L121a0e
	xor dil, 1
	movzx ecx, dil
	shl ecx, 4
	lea r14, [rax + rcx]
	add r14, 5792
	test r14, r14
	je .L121a0e
	mov r15, rsi
	lea rdi, [rbp - 40]
	mov edx, 8
	mov rsi, r14
	call memcpy_import
	mov rax, qword ptr [rbp - 40]
	lea rcx, [rax - 65536]
	shr rcx, 16
	cmp rcx, 2147483646
	ja .L121a0e
	mov qword ptr [r15], rax
	add r14, 8
	lea rdi, [rbp - 26]
	mov edx, 2
	mov rsi, r14
	call memcpy_import
	movzx ebx, word ptr [rbp - 26]
.L121a0e:
	mov eax, ebx
	add rsp, 24
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.byte 0x0f,0x1f,0x44,0x00,0x00
	.size get_timecycle_cycle_list, . - get_timecycle_cycle_list
.endif

// Reads the current time cycle values and active ids into a structure.
.ifndef FROM_C_read_timecycle_state
	.section .text.read_timecycle_state,"ax",@progbits
	.globl read_timecycle_state
	.type read_timecycle_state,@function
read_timecycle_state:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 56
	mov rax, qword ptr [rip + world_data_4892c8]
	mov qword ptr [rbp - 88], rax
	test rax, rax
	je .L121c28
	mov r14, rdi
	mov r12, qword ptr [rip + world_block_4892c0]
	lea rdi, [rbp - 44]
	mov edx, 4
	mov rbx, qword ptr [rbp - 88]
	mov rsi, rbx
	call memcpy_import
	mov eax, dword ptr [rbp - 44]
	mov dword ptr [rbp - 56], eax
	lea rsi, [rbx + 4]
	lea rdi, [rbp - 44]
	mov edx, 4
	call memcpy_import
	movss xmm0, dword ptr [rbp - 44]
	movss dword ptr [rbp - 76], xmm0
	lea rsi, [rbx + 8]
	lea rdi, [rbp - 44]
	mov edx, 4
	call memcpy_import
	mov r13d, dword ptr [rbp - 44]
	lea rsi, [rbx + 12]
	lea rdi, [rbp - 44]
	mov edx, 4
	call memcpy_import
	movss xmm0, dword ptr [rbp - 44]
	movss dword ptr [rbp - 72], xmm0
	lea rsi, [rbx + 16]
	lea rdi, [rbp - 44]
	mov edx, 4
	call memcpy_import
	movss xmm0, dword ptr [rbp - 44]
	movss dword ptr [rbp - 68], xmm0
	lea rsi, [rbx + 20]
	lea rdi, [rbp - 44]
	mov edx, 1
	call memcpy_import
	movzx r15d, byte ptr [rbp - 44]
	lea rsi, [rbx + 776]
	lea rdi, [rbp - 44]
	mov edx, 4
	call memcpy_import
	movss xmm0, dword ptr [rbp - 44]
	movss dword ptr [rbp - 64], xmm0
	lea rsi, [rbx + 796]
	lea rdi, [rbp - 44]
	mov edx, 4
	call memcpy_import
	movss xmm0, dword ptr [rbp - 44]
	movss dword ptr [rbp - 60], xmm0
	mov rsi, qword ptr [rip + world_block_4892c0]
	add rsi, 104
	lea rdi, [rbp - 44]
	mov edx, 4
	call memcpy_import
	mov eax, dword ptr [rbp - 44]
	mov ecx, dword ptr [rbp - 56]
	mov dword ptr [r14], ecx
	movss xmm0, dword ptr [rbp - 76]
	movss dword ptr [r14 + 4], xmm0
	mov dword ptr [r14 + 8], r13d
	movss xmm0, dword ptr [rbp - 72]
	movss dword ptr [r14 + 12], xmm0
	movss xmm0, dword ptr [rbp - 68]
	movss dword ptr [r14 + 16], xmm0
	mov byte ptr [r14 + 20], r15b
	movss xmm0, dword ptr [rbp - 64]
	movss dword ptr [r14 + 24], xmm0
	movss xmm0, dword ptr [rbp - 60]
	movss dword ptr [r14 + 28], xmm0
	xorps xmm0, xmm0
	movups xmmword ptr [r14 + 32], xmm0
	movups xmmword ptr [r14 + 48], xmm0
	mov dword ptr [r14 + 64], eax
	cmp eax, 5
	jb .L121baa
	mov dword ptr [r14 + 64], 0
	jmp .L121c28
.L121baa:
	test eax, eax
	mov qword ptr [rbp - 56], r12
	je .L121c28
	add qword ptr [rbp - 56], 72
	xor r12d, r12d
	xor ebx, ebx
	mov qword ptr [rbp - 96], r14
	mov r15, qword ptr [rbp - 56]
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L121bd0:
	mov r13d, r12d
	and r13d, -8
	lea rsi, [r15 + r13]
	mov edx, 4
	lea r14, [rbp - 44]
	mov rdi, r14
	call memcpy_import
	mov eax, dword ptr [rbp - 44]
	mov rcx, qword ptr [rbp - 96]
	mov dword ptr [rcx + 4*rbx + 32], eax
	lea rsi, [r15 + r13]
	add rsi, 4
	mov edx, 4
	mov rdi, r14
	mov r14, qword ptr [rbp - 96]
	call memcpy_import
	mov eax, dword ptr [rbp - 44]
	mov dword ptr [r14 + 4*rbx + 48], eax
	inc rbx
	movsxd rax, dword ptr [r14 + 64]
	add r12, 8
	cmp rbx, rax
	jl .L121bd0
.L121c28:
	cmp qword ptr [rbp - 88], 0
	setne al
	add rsp, 56
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	nop
	.size read_timecycle_state, . - read_timecycle_state
.endif

// Adds or changes a forced value for a time cycle variable.
.ifndef FROM_C_set_timecycle_override
	.section .text.set_timecycle_override,"ax",@progbits
	.globl set_timecycle_override
	.type set_timecycle_override,@function
set_timecycle_override:
	cmp qword ptr [rip + world_block_4892b0], 0
	je .L121ca9
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 24
	mov ebx, edi
	movss dword ptr [rbp - 12], xmm0
	call find_timecycle_variable
	lea rsi, [rbp - 32]
	mov edi, eax
	call read_timecycle_variable
	test al, al
	je .L121ca5
	movsxd rax, dword ptr [rip + world_int_4892d0]
	mov ecx, eax
	test rax, rax
	movss xmm1, dword ptr [rbp - 12]
	jle .L121cac
	lea rdx, [rip + world_data_4892f4]
	mov rsi, rcx
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L121c90:
	cmp dword ptr [rdx - 20], ebx
	je .L121cd3
	add rdx, 24
	dec rsi
	jne .L121c90
	cmp eax, 256
	jne .L121cac
.L121ca5:
	xor eax, eax
	jmp .L121cd9
.L121ca9:
	xor eax, eax
	ret
.L121cac:
	inc ecx
	mov dword ptr [rip + world_int_4892d0], ecx
	lea rax, [rax + 2*rax]
	lea rcx, [rip + world_data_4892e0]
	mov dword ptr [rcx + 8*rax], ebx
	movups xmm0, xmmword ptr [rbp - 32]
	movups xmmword ptr [rcx + 8*rax + 4], xmm0
	lea rdx, [rcx + 8*rax]
	add rdx, 20
.L121cd3:
	movss dword ptr [rdx], xmm1
	mov al, 1
.L121cd9:
	add rsp, 24
	pop rbx
	pop rbp
	ret
	.size set_timecycle_override, . - set_timecycle_override
.endif

// Removes one forced value, or forwards to the list removal.
.ifndef FROM_C_clear_timecycle_override
	.section .text.clear_timecycle_override,"ax",@progbits
	.globl clear_timecycle_override
	.type clear_timecycle_override,@function
clear_timecycle_override:
	xor eax, eax
	test edi, edi
	je .L121d02
	mov ecx, dword ptr [rip + world_int_4892d0]
	test ecx, ecx
	jle .L121d02
	cmp ecx, 1
	.byte 0x75,0x14
	xor edx, edx
	xor eax, eax
	test cl, 1
	jne inside_121d8f
	.globl inside_121d02
inside_121d02:
.L121d02:
	mov dword ptr [rip + world_int_4892d0], eax
	ret
	.size clear_timecycle_override, . - clear_timecycle_override
.endif

// Compacts the override list without the given hash.
.ifndef FROM_C_remove_timecycle_override_entry
	.section .text.remove_timecycle_override_entry,"ax",@progbits
	.globl remove_timecycle_override_entry
	.type remove_timecycle_override_entry,@function
remove_timecycle_override_entry:
	push rbp
	mov rbp, rsp
	push rbx
	mov esi, ecx
	and esi, 2147483646
	xor edx, edx
	lea r8, [rip + world_data_4892e0]
	mov r9, r8
	xor eax, eax
	jmp .L121d3d
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L121d30:
	add rdx, 2
	add r9, 48
	cmp rsi, rdx
	je .L121d84
.L121d3d:
	cmp dword ptr [r9], edi
	je .L121d5d
	movsxd r10, eax
	inc eax
	lea r10, [r10 + 2*r10]
	mov r11, qword ptr [r9 + 16]
	mov qword ptr [r8 + 8*r10 + 16], r11
	movups xmm0, xmmword ptr [r9]
	movups xmmword ptr [r8 + 8*r10], xmm0
.L121d5d:
	cmp dword ptr [r9 + 24], edi
	je .L121d30
	lea r10, [r9 + 24]
	movsxd r11, eax
	inc eax
	lea r11, [r11 + 2*r11]
	mov rbx, qword ptr [r10 + 16]
	mov qword ptr [r8 + 8*r11 + 16], rbx
	movups xmm0, xmmword ptr [r10]
	movups xmmword ptr [r8 + 8*r11], xmm0
	jmp .L121d30
.L121d84:
	pop rbx
	pop rbp
	test cl, 1
	je inside_121d02
	.globl inside_121d8f
inside_121d8f:
	lea rdx, [rdx + 2*rdx]
	lea rcx, [rip + world_data_4892e0]
	cmp dword ptr [rcx + 8*rdx], edi
	je inside_121d02
	lea rdx, [rcx + 8*rdx]
	movsxd rsi, eax
	inc eax
	lea rsi, [rsi + 2*rsi]
	mov rdi, qword ptr [rdx + 16]
	mov qword ptr [rcx + 8*rsi + 16], rdi
	movups xmm0, xmmword ptr [rdx]
	movups xmmword ptr [rcx + 8*rsi], xmm0
	mov dword ptr [rip + world_int_4892d0], eax
	ret
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size remove_timecycle_override_entry, . - remove_timecycle_override_entry
.endif

// Each frame writes all forced values through the game's function.
.ifndef FROM_C_apply_timecycle_overrides
	.section .text.apply_timecycle_overrides,"ax",@progbits
	.globl apply_timecycle_overrides
	.type apply_timecycle_overrides,@function
apply_timecycle_overrides:
	push rbp
	mov rbp, rsp
	mov eax, dword ptr [rip + world_int_4892d0]
	test rax, rax
	je .L121ec4
	test eax, eax
	jle .L121e43
	mov rcx, rax
	shl rcx, 2
	lea rcx, [rcx + 2*rcx]
	xor edx, edx
	lea rsi, [rip + world_data_4892e0]
	movss xmm0, dword ptr [rip + int_16c594]
	lea rdi, [rip + world_data_48aae0]
	jmp .L121e2e
	.byte 0x0f,0x1f,0x40,0x00
.L121e10:
	mov r8d, dword ptr [rsi + 2*rdx + 4]
	mov dword ptr [rdx + rdi], r8d
	movss dword ptr [rdx + rdi + 4], xmm1
	movss dword ptr [rdx + rdi + 8], xmm2
	add rdx, 12
	cmp rcx, rdx
	je .L121e43
.L121e2e:
	movss xmm1, dword ptr [rsi + 2*rdx + 20]
	cmp dword ptr [rsi + 2*rdx + 8], 3
	movaps xmm2, xmm0
	je .L121e10
	movaps xmm2, xmm1
	jmp .L121e10
.L121e43:
	mov dword ptr [rip + world_int_48b6e0], 1
	mov dword ptr [rip + world_int_48b6e4], eax
	lea rax, [rip + world_data_48aae0]
	mov qword ptr [rip + world_long_48b6e8], rax
	xorps xmm0, xmm0
	movups xmmword ptr [rip + world_block_48b6f0], xmm0
	movups xmmword ptr [rip + world_block_48b700], xmm0
	movups xmmword ptr [rip + world_block_48b710], xmm0
	mov qword ptr [rip + world_long_48b720], 0
	movaps xmm0, xmmword ptr [rip + world_block_16c4b0]
	movups xmmword ptr [rip + world_block_48b728], xmm0
	movss xmm0, dword ptr [rip + int_16c594]
	movlps qword ptr [rip + world_long_48b738], xmm0
	mov rax, qword ptr [rip + world_block_4892b0]
	test rax, rax
	je .L121ec4
	lea rdi, [rip + world_int_48b6e0]
	movss xmm0, dword ptr [rip + int_16c594]
	mov esi, 4294967295
	pop rbp
	jmp rax
.L121ec4:
	pop rbp
	ret
	.size apply_timecycle_overrides, . - apply_timecycle_overrides
.endif
