// The exact code of modhost/camera.c, function by function. Assembled, it is byte for byte what the original has.
	.include "modhost/names.inc"
	.intel_syntax noprefix

// Unsure: reads the game's camera data through shared pointers and computes view vectors.
.ifndef FROM_C_read_camera_view_vectors
	.section .text.read_camera_view_vectors,"ax",@progbits
	.globl read_camera_view_vectors
	.type read_camera_view_vectors,@function
read_camera_view_vectors:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 72
	mov rbx, rdi
	movaps xmmword ptr [rbp - 48], xmm3
	movaps xmmword ptr [rbp - 64], xmm2
	movaps xmmword ptr [rbp - 96], xmm1
	movaps xmmword ptr [rbp - 80], xmm0
	call get_game_global_pointers
	cmp qword ptr [rax + 48], 0
	je .L143e
	call get_game_global_pointers
	cmp qword ptr [rax + 56], 0
	je .L143e
	call create_own_game_textures
	test al, al
	je .L143e
	mov eax, dword ptr [rip + camera_int_1fbd30]
	mov dword ptr [rip + camera_int_1fbd34], eax
	cmp byte ptr [rip + camera_byte_1fbd38], 0
	jne .L13df
	call get_game_global_pointers
	mov rax, qword ptr [rax + 48]
	mov ecx, 1
	lock
	xadd dword ptr [rax], ecx
	mov eax, dword ptr [rip + camera_int_1fbd30]
	lea edx, [rax - 4]
	test ecx, ecx
	mov byte ptr [rip + camera_byte_1fbd38], 1
	cmovle edx, eax
	mov dword ptr [rip + camera_int_1fbd3c], edx
.L13df:
	call get_game_global_pointers
	mov rsi, qword ptr [rax + 56]
	lea rdi, [rbp - 32]
	mov edx, 8
	call memcpy_import
	mov rsi, qword ptr [rbp - 32]
	lea rax, [rsi - 65536]
	shr rax, 16
	xor r14d, r14d
	cmp rax, 2147483646
	ja .L142d
	mov eax, esi
	and eax, 7
	jne .L142d
	add rsi, 8
	lea rdi, [rbp - 32]
	mov edx, 8
	call memcpy_import
	mov r14, qword ptr [rbp - 32]
.L142d:
	mov eax, dword ptr [rip + camera_int_1fbd30]
	sub eax, dword ptr [rip + camera_int_1fbd3c]
	cmp eax, 4
	jae .L144b
.L143e:
	xor eax, eax
.L1440:
	add rsp, 72
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
.L144b:
	movabs r15, 140737488289792
	lea rcx, [r14 - 65536]
	xor eax, eax
	cmp rcx, r15
	jae .L1440
	mov ecx, r14d
	and ecx, 7
	jne .L1440
	movaps xmm2, xmmword ptr [rbp - 64]
	unpcklps xmm2, xmmword ptr [rbp - 48]
	movaps xmm0, xmmword ptr [rbp - 80]
	unpcklps xmm0, xmmword ptr [rbp - 96]
	movaps xmm1, xmm0
	movaps xmmword ptr [rbp - 64], xmm2
	addps xmm1, xmm2
	movlhps xmm0, xmm1
	movaps xmm1, xmmword ptr [rip + block_16b1a0]
	movaps xmm2, xmm1
	cmpltps xmm2, xmm0
	movaps xmm3, xmm0
	cmpltps xmm3, xmm1
	movsd xmm3, xmm2
	andps xmm0, xmm3
	andnps xmm3, xmm1
	orps xmm3, xmm0
	movaps xmmword ptr [rbp - 48], xmm3
	lea rsi, [r14 + 40]
	lea rdi, [rbp - 32]
	mov edx, 8
	call memcpy_import
	movaps xmm2, xmmword ptr [rbp - 48]
	movaps xmm0, xmm2
	shufps xmm0, xmm2, 85
	movaps xmm1, xmm2
	shufps xmm1, xmm2, 255
	xor eax, eax
	ucomiss xmm0, xmm1
	jae .L1440
	movaps xmm0, xmm2
	unpckhpd xmm0, xmm2
	ucomiss xmm2, xmm0
	jae .L1440
	mov rcx, qword ptr [rbp - 32]
	lea rdx, [rcx - 65536]
	cmp rdx, r15
	jae .L1440
	and ecx, 7
	jne .L1440
	mov edi, 15
	mov rsi, r14
	call set_own_texture_pointer
	mov edi, 15
	call get_own_texture_handle
	mov qword ptr [rbx], rax
	mov dword ptr [rbx + 8], edx
	movaps xmm1, xmmword ptr [rbp - 48]
	movups xmmword ptr [rbx + 16], xmm1
	movaps xmm0, xmmword ptr [rbp - 96]
	unpcklpd xmm0, xmmword ptr [rbp - 80]
	shufps xmm0, xmm1, 66
	subps xmm1, xmm0
	movaps xmm0, xmmword ptr [rbp - 64]
	movlhps xmm0, xmm0
	divps xmm1, xmm0
	movups xmmword ptr [rbx + 32], xmm1
	mov dword ptr [rbx + 48], 1065353216
	mov al, 1
	jmp .L1440
	.byte 0x0f,0x1f,0x44,0x00,0x00
	.size read_camera_view_vectors, . - read_camera_view_vectors
.endif

// Counts frames and drops the camera data reference after 61 idle frames.
.ifndef FROM_C_advance_camera_read_frame
	.section .text.advance_camera_read_frame,"ax",@progbits
	.globl advance_camera_read_frame
	.type advance_camera_read_frame,@function
advance_camera_read_frame:
	mov eax, dword ptr [rip + camera_int_1fbd30]
	inc eax
	mov dword ptr [rip + camera_int_1fbd30], eax
	cmp byte ptr [rip + camera_byte_1fbd38], 1
	jne .L159a
	sub eax, dword ptr [rip + camera_int_1fbd34]
	cmp eax, 61
	jb .L159a
	push rbp
	mov rbp, rsp
	mov byte ptr [rip + camera_byte_1fbd38], 0
	call get_game_global_pointers
	mov rax, qword ptr [rax + 48]
	lock
	dec dword ptr [rax]
	pop rbp
.L159a:
	ret
	int3
	int3
	int3
	int3
	int3
	.size advance_camera_read_frame, . - advance_camera_read_frame
.endif

// Returns whether the camera part of the game is set up.
.ifndef FROM_C_is_camera_director_ready
	.section .text.is_camera_director_ready,"ax",@progbits
	.globl is_camera_director_ready
	.type is_camera_director_ready,@function
is_camera_director_ready:
	mov rax, qword ptr [rip + long_2a6320]
	test rax, rax
	.byte 0x74,0x13
	.size is_camera_director_ready, . - is_camera_director_ready
.endif

// Tells whether a field of the game is no longer its unset marker.
.ifndef FROM_C_is_camera_value_set
	.section .text.is_camera_value_set,"ax",@progbits
	.globl is_camera_value_set
	.type is_camera_value_set,@function
is_camera_value_set:
	push rbp
	mov rbp, rsp
	cmp dword ptr [rax + 69354584], 4236754068
	setne al
	pop rbp
	ret
	.globl inside_55d0b
inside_55d0b:
	xor eax, eax
	ret
	.size is_camera_value_set, . - is_camera_value_set
.endif

// Tells whether an address range lies inside a small watched game field.
.ifndef FROM_C_is_range_in_camera_field
	.section .text.is_range_in_camera_field,"ax",@progbits
	.globl is_range_in_camera_field
	.type is_range_in_camera_field,@function
is_range_in_camera_field:
	push rbp
	mov rbp, rsp
	mov rcx, qword ptr [rip + long_2a6320]
	xor eax, eax
	test rcx, rcx
	je .L55d42
	cmp rsi, 9
	ja .L55d42
	lea rdx, [rcx + 69354583]
	cmp rdx, rdi
	ja .L55d42
	add rsi, rdi
	add rcx, 69354592
	cmp rsi, rcx
	setbe al
.L55d42:
	pop rbp
	ret
	.size is_range_in_camera_field, . - is_range_in_camera_field
.endif

// Watches the camera component and view and applies or logs changes.
.ifndef FROM_C_update_camera_view_state
	.section .text.update_camera_view_state,"ax",@progbits
	.globl update_camera_view_state
	.type update_camera_view_state,@function
update_camera_view_state:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	cmp byte ptr [rip + camera_byte_2a6328], 0
	je .L55d82
.L55d57:
	lea rdi, [rip + is_memory_readable]
	call walk_entity_pool_entries
	mov rsi, qword ptr [rip + camera_long_2a6330]
	cmp rax, rsi
	jne .L55da7
	test rax, rax
	je .L55e23
	call apply_wanted_camera_view
	jmp .L55e55
.L55d82:
	mov rax, qword ptr [rip + long_2a6320]
	test rax, rax
	je .L55e1c
	cmp dword ptr [rax + 69354584], 4236754068
	setne byte ptr [rip + camera_byte_2a6328]
	jne .L55d57
	jmp .L55e23
.L55da7:
	mov ecx, dword ptr [rip + camera_int_2a6540]
	mov rdi, rcx
	shl rdi, 8
	lea rdx, [rip + camera_data_2a6340]
	mov qword ptr [rdi + rdx], 0
	test rsi, rsi
	je .L55dd1
	xor ecx, 1
	mov dword ptr [rip + camera_int_2a6540], ecx
.L55dd1:
	mov qword ptr [rip + camera_long_2a6330], rax
	test rax, rax
	je .L55e00
	mov esi, ecx
	shl rsi, 8
	mov edi, dword ptr [rax + 152]
	mov dword ptr [rsi + rdx + 152], edi
	mov edi, 106659184
	add rdi, qword ptr [rip + long_2a6320]
	mov qword ptr [rsi + rdx], rdi
.L55e00:
	mov esi, dword ptr [rip + camera_int_2a6550]
	cmp esi, 59
	jg .L55e15
	inc esi
	mov dword ptr [rip + camera_int_2a6550], esi
	jne .L55e2e
.L55e15:
	test rax, rax
	jne .L55e55
	jmp .L55e23
.L55e1c:
	mov byte ptr [rip + camera_byte_2a6328], 0
.L55e23:
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
.L55e2e:
	test rax, rax
	je .L55fb3
	mov ecx, ecx
	shl rcx, 8
	mov edx, dword ptr [rcx + rdx + 152]
	lea rdi, [rip + aCameraComponen]
	mov rsi, rax
	xor eax, eax
	call write_log_line_cc1cc
.L55e55:
	mov r15d, dword ptr [rip + camera_int_2a6540]
	shl r15, 8
	lea r14, [rip + camera_data_2a6340]
	mov ebx, dword ptr [r15 + r14 + 152]
	mov eax, 128
	lea rdi, [r14 + rax]
	add rdi, r15
	mov rsi, qword ptr [rip + camera_long_2a6330]
	add rsi, rax
	mov edx, 128
	call memcpy_import
	mov rax, qword ptr [r15 + r14 + 164]
	mov qword ptr [rip + camera_long_2a6558], rax
	mov edx, dword ptr [r15 + r14 + 152]
	cmp edx, ebx
	je .L55ecf
	mov eax, dword ptr [rip + camera_int_2a6550]
	cmp eax, 59
	jg .L55ecf
	inc eax
	mov dword ptr [rip + camera_int_2a6550], eax
	je .L55ecf
	lea rdi, [rip + aCameraTheGameG]
	mov esi, ebx
	xor eax, eax
	call write_log_line_cc1cc
.L55ecf:
	mov eax, dword ptr [rip + camera_int_1e9b48]
	cmp eax, -1
	je .L55f16
	mov ecx, dword ptr [rip + camera_int_2a6540]
	cmp byte ptr [rip + camera_byte_2a6544], 0
	jne .L55f05
	mov rdx, rcx
	shl rdx, 8
	mov edx, dword ptr [rdx + r14 + 168]
	mov dword ptr [rip + camera_int_1e9b4c], edx
	mov byte ptr [rip + camera_byte_2a6544], 1
.L55f05:
	shl rcx, 8
	mov dword ptr [rcx + r14 + 168], eax
	jmp .L55fa4
.L55f16:
	cmp byte ptr [rip + camera_byte_2a6548], 0
	je .L55fa4
	mov eax, dword ptr [rip + camera_int_2a6540]
	shl rax, 8
	cmp dword ptr [rax + r14 + 152], 0
	je .L55f6d
	call get_mod_tick_count
	sub eax, dword ptr [rip + camera_int_2a654c]
	xor ecx, ecx
	cmp eax, 3001
	jb .L55f52
	mov ecx, dword ptr [rip + camera_int_1e9b4c]
.L55f52:
	mov edx, dword ptr [rip + camera_int_2a6540]
	shl rdx, 8
	mov dword ptr [rdx + r14 + 168], ecx
	cmp eax, 3000
	ja .L55f7b
	jmp .L55fa4
.L55f6d:
	mov ecx, dword ptr [rip + camera_int_1e9b4c]
	mov dword ptr [rax + r14 + 168], ecx
.L55f7b:
	mov eax, 4294967295
	mov dword ptr [rip + camera_int_1e9b48], eax
	mov dword ptr [rip + camera_int_1e9b4c], eax
	xor eax, eax
	mov byte ptr [rip + camera_byte_2a6544], al
	mov byte ptr [rip + camera_byte_2a6548], al
	mov dword ptr [rip + camera_int_2a654c], 0
.L55fa4:
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	.byte 0xe9,0x18,0x00,0x00,0x00
.L55fb3:
	lea rdi, [rip + aCameraTheGameN]
	xor eax, eax
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	jmp write_log_line_cc1cc
	.size update_camera_view_state, . - update_camera_view_state
.endif

// Writes the wanted view into the camera component and logs it.
.ifndef FROM_C_apply_wanted_camera_view
	.section .text.apply_wanted_camera_view,"ax",@progbits
	.globl apply_wanted_camera_view
	.type apply_wanted_camera_view,@function
apply_wanted_camera_view:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov r12b, 1
	lea r14, [rip + aOneFrame]
	lea r13, [rip + camera_long_2a6558]
	xor ebx, ebx
.L55fec:
	lea rax, [rip + camera_data_16d0b8]
	mov esi, dword ptr [rax + 4*rbx]
	mov eax, dword ptr [rip + camera_int_2a6540]
	shl rax, 8
	lea rcx, [rip + camera_data_2a6340]
	add rax, rcx
	mov r15d, dword ptr [rsi + rax]
	mov edx, dword ptr [r13 + 4*rbx]
	cmp r15d, edx
	je .L5605e
	mov rdi, qword ptr [rip + camera_long_2a6330]
	mov ecx, r15d
	call update_pool_entry_state
	test al, al
	je .L5605e
	mov eax, dword ptr [rip + camera_int_2a6550]
	cmp eax, 59
	jg .L56059
	inc eax
	mov dword ptr [rip + camera_int_2a6550], eax
	je .L56059
	mov edx, dword ptr [r13 + 4*rbx]
	lea rdi, [rip + aCameraViewDWan]
	mov esi, r15d
	mov rcx, r14
	xor eax, eax
	call write_log_line_cc1cc
.L56059:
	mov dword ptr [r13 + 4*rbx], r15d
.L5605e:
	mov ebx, 1
	lea r14, [rip + data_15b0c2]
	test r12b, 1
	mov r12d, 0
	jne .L55fec
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size apply_wanted_camera_view, . - apply_wanted_camera_view
.endif

// Continues only when the camera component and game field are set.
.ifndef FROM_C_run_camera_apply_if_ready
	.section .text.run_camera_apply_if_ready,"ax",@progbits
	.globl run_camera_apply_if_ready
	.type run_camera_apply_if_ready,@function
run_camera_apply_if_ready:
	cmp qword ptr [rip + camera_long_2a6330], 0
	.byte 0x74,0x41
	mov rax, qword ptr [rip + long_2a6320]
	test rax, rax
	.byte 0x74,0x35
	cmp dword ptr [rax + 69354584], 4236754068
	.byte 0x74,0x29
	.size run_camera_apply_if_ready, . - run_camera_apply_if_ready
.endif

// Calls the game function with the current camera component record.
.ifndef FROM_C_call_game_camera_update
	.section .text.call_game_camera_update,"ax",@progbits
	.globl call_game_camera_update
	.type call_game_camera_update,@function
call_game_camera_update:
	push rbp
	mov rbp, rsp
	sub rsp, 32
	add rax, 69353696
	mov edx, dword ptr [rip + camera_int_2a6540]
	shl rdx, 8
	lea rcx, [rip + camera_data_2a6340]
	add rcx, rdx
	call rax
	add rsp, 32
	pop rbp
	.globl inside_560d4
inside_560d4:
	ret
	.size call_game_camera_update, . - call_game_camera_update
.endif

// Returns the current view mode, -1 without component and -2 if unavailable.
.ifndef FROM_C_get_camera_view_mode
	.section .text.get_camera_view_mode,"ax",@progbits
	.globl get_camera_view_mode
	.type get_camera_view_mode,@function
get_camera_view_mode:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov ebx, 4294967294
	call is_entity_pool_layout_valid
	test al, al
	je .L56127
	cmp byte ptr [rip + camera_byte_2a6328], 0
	jne .L560fe
	mov byte ptr [rip + camera_byte_2a6328], 1
	call update_camera_view_state
.L560fe:
	cmp qword ptr [rip + camera_long_2a6330], 0
	je .L56122
	mov eax, dword ptr [rip + camera_int_2a6540]
	shl rax, 8
	lea rcx, [rip + camera_data_2a6340]
	mov ebx, dword ptr [rax + rcx + 152]
	jmp .L56127
.L56122:
	mov ebx, 4294967295
.L56127:
	mov eax, ebx
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size get_camera_view_mode, . - get_camera_view_mode
.endif

// Implements cameraViewModeSet, forcing or releasing a camera view.
.ifndef FROM_C_set_camera_view_mode
	.section .text.set_camera_view_mode,"ax",@progbits
	.globl set_camera_view_mode
	.type set_camera_view_mode,@function
set_camera_view_mode:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov ebx, edi
	lea eax, [rbx + 1]
	cmp eax, 3
	ja .L56167
	cmp eax, 2
	je .L56167
	xor r14d, r14d
	call is_entity_pool_layout_valid
	test al, al
	je .L5619f
	cmp ebx, -1
	je .L5617c
	mov byte ptr [rip + camera_byte_2a6328], 1
	mov byte ptr [rip + camera_byte_2a6548], 0
	jmp .L56193
.L56167:
	lea rdi, [rip + aCameraviewmode]
	xor r14d, r14d
	mov esi, ebx
	xor eax, eax
	call write_log_line_cc1cc
	jmp .L5619f
.L5617c:
	mov al, byte ptr [rip + camera_byte_2a6544]
	mov byte ptr [rip + camera_byte_2a6548], al
	call get_mod_tick_count
	mov dword ptr [rip + camera_int_2a654c], eax
.L56193:
	mov dword ptr [rip + camera_int_1e9b48], ebx
	mov r14d, 1
.L5619f:
	mov eax, r14d
	pop rbx
	pop r14
	pop rbp
	ret
	.size set_camera_view_mode, . - set_camera_view_mode
.endif

// Runs the camera watch when no mod turn exists and the game is ready.
.ifndef FROM_C_update_camera_without_mod_turn
	.section .text.update_camera_without_mod_turn,"ax",@progbits
	.globl update_camera_without_mod_turn
	.type update_camera_without_mod_turn,@function
update_camera_without_mod_turn:
	cmp byte ptr [rip + byte_2d5249], 0
	jne update_camera_view_state
	push rbp
	mov rbp, rsp
	call is_game_world_ready
	test al, al
	je .L5b5af
	call start_mod_turn_if_needed
.L5b5af:
	pop rbp
	jmp update_camera_view_state
	.size update_camera_without_mod_turn, . - update_camera_without_mod_turn
.endif
