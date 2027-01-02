// The exact code of modhost/scripthook.c, function by function. Assembled, it is byte for byte what the original has.
	.include "modhost/names.inc"
	.intel_syntax noprefix

// Unsure: stores a block of game functions after a stack check.
.ifndef FROM_C_set_scripthook_game_functions
	.section .text.set_scripthook_game_functions,"ax",@progbits
	.globl set_scripthook_game_functions
	.type set_scripthook_game_functions,@function
set_scripthook_game_functions:
	push rbp
	mov rbp, rsp
	mov rsi, rdi
	lea rdi, [rip + int_21d208]
	mov edx, 224
	pop rbp
	jmp memcpy_import
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
	.size set_scripthook_game_functions, . - set_scripthook_game_functions
.endif

// Creates a model at a position with a heading, loading it if needed, and logs it.
.ifndef FROM_C_spawn_model_with_heading
	.section .text.spawn_model_with_heading,"ax",@progbits
	.globl spawn_model_with_heading
	.type spawn_model_with_heading,@function
spawn_model_with_heading:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 48
	mov rbx, rsi
	movss dword ptr [rbp - 36], xmm2
	mov r14, rdi
	movlhps xmm0, xmm1
	movups xmmword ptr [rbp - 80], xmm0
	xorps xmm0, xmm0
	movaps xmmword ptr [rbp - 64], xmm0
	call get_frame_count
	mov r15, rax
	lea rsi, [rbp - 80]
	lea rdx, [rbp - 64]
	mov rdi, r14
	movss xmm0, dword ptr [rbp - 36]
	call create_vehicle_object
	mov ecx, eax
	mov al, 1
	test cl, cl
	jne .L1d382
	mov rdi, r14
	call load_model_before_spawn
	test al, al
	je .L1d380
	lea rsi, [rbp - 80]
	lea rdx, [rbp - 64]
	mov rdi, r14
	movss xmm0, dword ptr [rbp - 36]
	call create_vehicle_object
	jmp .L1d382
.L1d380:
	xor eax, eax
.L1d382:
	movzx r12d, al
	lea rdx, [rbp - 64]
	mov edi, 1
	mov rsi, r14
	mov rcx, rbx
	mov r8d, r12d
	mov r9, r15
	call log_spawn_result
	mov eax, r12d
	add rsp, 48
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size spawn_model_with_heading, . - spawn_model_with_heading
.endif

// Requests an unloaded model by hand and waits for it.
.ifndef FROM_C_load_model_before_spawn
	.section .text.load_model_before_spawn,"ax",@progbits
	.globl load_model_before_spawn
	.type load_model_before_spawn,@function
load_model_before_spawn:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 120
	mov rbx, rdi
	lea rdi, [rbp - 136]
	call get_spawn_diagnostics
	cmp dword ptr [rbp - 100], 6
	jne .L1d503
	movabs r14, 7073517059790620487
	mov rdi, r14
	call begin_native_call_context
	mov rdi, rbx
	call add_native_call_argument
	call run_prepared_native_handler
	test rax, rax
	je .L1d403
	cmp dword ptr [rax], 0
	jne .L1d503
.L1d403:
	movabs rdi, -8173188412727342808
	call begin_native_call_context
	mov rdi, rbx
	call add_native_call_argument
	call run_prepared_native_handler
	test rax, rax
	je .L1d4fb
	cmp dword ptr [rax], 0
	je .L1d4fb
	mov eax, dword ptr [rip + scripthook_int_226030]
	test eax, eax
	jle .L1d473
	lea ecx, [rax - 1]
	cmp rcx, 31
	mov edx, 31
	cmovb rdx, rcx
	lea rcx, [8*rdx + 8]
	xor edx, edx
	lea rsi, [rip + scripthook_data_225f30]
	.byte 0x0f,0x1f,0x40,0x00
.L1d460:
	cmp qword ptr [rdx + rsi], rbx
	je .L1d503
	add rdx, 8
	cmp rcx, rdx
	jne .L1d460
.L1d473:
	lea ecx, [rax + 1]
	mov dword ptr [rip + scripthook_int_226030], ecx
	lea ecx, [rax + 31]
	test eax, eax
	cmovns ecx, eax
	and ecx, -32
	sub eax, ecx
	cdqe
	lea rcx, [rip + scripthook_data_225f30]
	mov qword ptr [rcx + 8*rax], rbx
	movabs rdi, -7081624751372303931
	call begin_native_call_context
	mov rdi, rbx
	call add_native_call_argument
	xor edi, edi
	call add_native_call_argument
	call run_prepared_native_handler
	mov r15d, 90
	nop
.L1d4c0:
	mov rdi, r14
	call begin_native_call_context
	mov rdi, rbx
	call add_native_call_argument
	call run_prepared_native_handler
	test rax, rax
	je .L1d4df
	cmp dword ptr [rax], 0
	jne .L1d510
.L1d4df:
	call yield_script_routine_frame
	test al, al
	je .L1d503
	dec r15d
	jne .L1d4c0
	lea rdi, [rip + aSpawnAskedForB]
	call write_log_line
	jmp .L1d503
.L1d4fb:
	mov rdi, rbx
	call note_missing_part_id
.L1d503:
	xor eax, eax
.L1d505:
	add rsp, 120
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
.L1d510:
	lea rdi, [rip + aSpawnLoadedByH]
	call write_log_line
	mov al, 1
	jmp .L1d505
	.size load_model_before_spawn, . - load_model_before_spawn
.endif

// Creates a second kind of object at a position, retrying after loading the model.
.ifndef FROM_C_spawn_model_without_heading
	.section .text.spawn_model_without_heading,"ax",@progbits
	.globl spawn_model_without_heading
	.type spawn_model_without_heading,@function
spawn_model_without_heading:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 32
	mov rbx, rsi
	mov r14, rdi
	movlhps xmm0, xmm1
	movups xmmword ptr [rbp - 64], xmm0
	xorps xmm0, xmm0
	movaps xmmword ptr [rbp - 48], xmm0
	call get_frame_count
	mov r15, rax
	lea rsi, [rbp - 64]
	lea rdx, [rbp - 48]
	mov rdi, r14
	call create_world_object
	mov ecx, eax
	mov al, 1
	test cl, cl
	jne .L1e8d3
	mov rdi, r14
	call load_model_before_spawn
	test al, al
	je .L1e8d1
	lea rsi, [rbp - 64]
	lea rdx, [rbp - 48]
	mov rdi, r14
	call create_world_object
	jmp .L1e8d3
.L1e8d1:
	xor eax, eax
.L1e8d3:
	movzx r12d, al
	lea rdx, [rbp - 48]
	mov edi, 2
	mov rsi, r14
	mov rcx, rbx
	mov r8d, r12d
	mov r9, r15
	call log_spawn_result
	mov eax, r12d
	add rsp, 32
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size spawn_model_without_heading, . - spawn_model_without_heading
.endif

// Creates a third kind of object at a position with heading and logs the result.
.ifndef FROM_C_spawn_third_model_kind
	.section .text.spawn_third_model_kind,"ax",@progbits
	.globl spawn_third_model_kind
	.type spawn_third_model_kind,@function
spawn_third_model_kind:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 48
	mov rbx, rsi
	movss dword ptr [rbp - 36], xmm2
	mov r14, rdi
	movlhps xmm0, xmm1
	movups xmmword ptr [rbp - 80], xmm0
	xorps xmm0, xmm0
	movaps xmmword ptr [rbp - 64], xmm0
	call get_frame_count
	mov r15, rax
	lea rsi, [rbp - 80]
	lea rdx, [rbp - 64]
	mov rdi, r14
	movss xmm0, dword ptr [rbp - 36]
	call create_ped_in_steps
	mov ecx, eax
	mov al, 1
	test cl, cl
	jne .L1e982
	mov rdi, r14
	call load_model_before_spawn
	test al, al
	je .L1e980
	lea rsi, [rbp - 80]
	lea rdx, [rbp - 64]
	mov rdi, r14
	movss xmm0, dword ptr [rbp - 36]
	call create_ped_directly
	jmp .L1e982
.L1e980:
	xor eax, eax
.L1e982:
	movzx r12d, al
	lea rdx, [rbp - 64]
	mov edi, 3
	mov rsi, r14
	mov rcx, rbx
	mov r8d, r12d
	mov r9, r15
	call log_spawn_result
	mov eax, r12d
	add rsp, 48
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size spawn_third_model_kind, . - spawn_third_model_kind
.endif

// Exported wrapper that draws a shape with four coordinates.
.ifndef FROM_C_export_draw_rectangle
	.section .text.export_draw_rectangle,"ax",@progbits
	.globl export_draw_rectangle
	.type export_draw_rectangle,@function
export_draw_rectangle:
	push rbp
	mov rbp, rsp
	xorps xmm4, xmm4
	pop rbp
	jmp queue_rectangle_draw
	nop dword ptr [rax]
	.size export_draw_rectangle, . - export_draw_rectangle
.endif

// Returns early without a name, else draws the named picture.
.ifndef FROM_C_export_draw_texture_by_name
	.section .text.export_draw_texture_by_name,"ax",@progbits
	.globl export_draw_texture_by_name
	.type export_draw_texture_by_name,@function
export_draw_texture_by_name:
	test rdi, rdi
	je inside_1ea6a
	.size export_draw_texture_by_name, . - export_draw_texture_by_name
.endif

// Finds a picture by name in two ways and draws it at a position and size.
.ifndef FROM_C_draw_named_picture
	.section .text.draw_named_picture,"ax",@progbits
	.globl draw_named_picture
	.type draw_named_picture,@function
draw_named_picture:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 280
	mov ebx, edx
	mov r14d, esi
	mov r15, rdi
	movss dword ptr [rbp - 28], xmm0
	movss dword ptr [rbp - 32], xmm1
	movss dword ptr [rbp - 36], xmm2
	call is_single_utf8_character
	test al, al
	je .L1ea14
	mov rdi, r15
	movss xmm0, dword ptr [rbp - 28]
	movss xmm1, dword ptr [rbp - 32]
	movss xmm2, dword ptr [rbp - 36]
	call record_key_hint_area
	test al, al
	jne .L1ea32
.L1ea14:
	lea rsi, [rbp - 304]
	mov edx, 256
	mov rdi, r15
	xor ecx, ecx
	call rewrite_key_prompts_in_text
	mov r15, rax
	test rax, rax
	je .L1ea3c
.L1ea32:
	mov rdi, r15
	call strlen
	jmp .L1ea3f
.L1ea3c:
	xor r15d, r15d
.L1ea3f:
	mov rdi, r15
	movss xmm0, dword ptr [rbp - 28]
	movss xmm1, dword ptr [rbp - 32]
	movss xmm2, dword ptr [rbp - 36]
	mov esi, r14d
	mov edx, ebx
	xor ecx, ecx
	call queue_text_draw
	add rsp, 280
	pop rbx
	pop r14
	pop r15
	pop rbp
	.globl inside_1ea6a
inside_1ea6a:
	ret
	.byte 0x0f,0x1f,0x44,0x00,0x00
	.size draw_named_picture, . - draw_named_picture
.endif

// Unsure: exported wrapper that forwards to a world routine.
.ifndef FROM_C_export_world_query_wrapper
	.section .text.export_world_query_wrapper,"ax",@progbits
	.globl export_world_query_wrapper
	.type export_world_query_wrapper,@function
export_world_query_wrapper:
	push rbp
	mov rbp, rsp
	pop rbp
	jmp draw_filled_polygon
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
	.size export_world_query_wrapper, . - export_world_query_wrapper
.endif

// Unsure: exported wrapper that forwards six values to another routine.
.ifndef FROM_C_export_screen_query_wrapper
	.section .text.export_screen_query_wrapper,"ax",@progbits
	.globl export_screen_query_wrapper
	.type export_screen_query_wrapper,@function
export_screen_query_wrapper:
	push rbp
	mov rbp, rsp
	pop rbp
	jmp draw_filled_quad
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
	.size export_screen_query_wrapper, . - export_screen_query_wrapper
.endif

// Checks the list and count before requesting textures.
.ifndef FROM_C_export_request_textures
	.section .text.export_request_textures,"ax",@progbits
	.globl export_request_textures
	.type export_request_textures,@function
export_request_textures:
	test rdi, rdi
	.byte 0x74,0x36
	test esi, esi
	.byte 0x7e,0x32
	.size export_request_textures, . - export_request_textures
.endif

// Returns the texture index for a path or -1.
.ifndef FROM_C_export_find_texture
	.section .text.export_find_texture,"ax",@progbits
	.globl export_find_texture
	.type export_find_texture,@function
export_find_texture:
	test rdi, rdi
	je .L1eaf7
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov rbx, rdi
	call find_loadable_texture_file
	mov r14d, eax
	mov rdi, rbx
	call strlen
	mov eax, r14d
	pop rbx
	pop r14
	pop rbp
	ret
.L1eaf7:
	mov eax, 4294967295
	ret
	nop dword ptr [rax]
	.size export_find_texture, . - export_find_texture
.endif

// Unsure: exported wrapper that forwards to a texture routine.
.ifndef FROM_C_export_texture_size_wrapper
	.section .text.export_texture_size_wrapper,"ax",@progbits
	.globl export_texture_size_wrapper
	.type export_texture_size_wrapper,@function
export_texture_size_wrapper:
	push rbp
	mov rbp, rsp
	pop rbp
	jmp queue_full_texture_draw
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
	.size export_texture_size_wrapper, . - export_texture_size_wrapper
.endif

// Blocks mouse, keyboard or controller input according to flag bits.
.ifndef FROM_C_export_block_game_input
	.section .text.export_block_game_input,"ax",@progbits
	.globl export_block_game_input
	.type export_block_game_input,@function
export_block_game_input:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov ebx, edi
	test bl, 1
	je .L1eb22
	call note_mouse_block_time
.L1eb22:
	test bl, 12
	je .L1eb2c
	call note_menu_open_time
.L1eb2c:
	test bl, 2
	jne .L1eb38
	add rsp, 8
	pop rbx
	pop rbp
	ret
.L1eb38:
	call note_keyboard_block_time
	mov edi, 61536
	add rsp, 8
	pop rbx
	pop rbp
	jmp block_keys_for_frames
	nop dword ptr [rax]
	.size export_block_game_input, . - export_block_game_input
.endif

// Exported function that does nothing.
.ifndef FROM_C_export_empty_setter
	.section .text.export_empty_setter,"ax",@progbits
	.globl export_empty_setter
	.type export_empty_setter,@function
export_empty_setter:
	push rbp
	mov rbp, rsp
	pop rbp
	jmp set_key_event_sender
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
	.size export_empty_setter, . - export_empty_setter
.endif

// Exported function with no effect.
.ifndef FROM_C_export_empty_reset
	.section .text.export_empty_reset,"ax",@progbits
	.globl export_empty_reset
	.type export_empty_reset,@function
export_empty_reset:
	push rbp
	mov rbp, rsp
	xor edi, edi
	pop rbp
	jmp set_key_event_sender
	.byte 0x0f,0x1f,0x40,0x00
	.size export_empty_reset, . - export_empty_reset
.endif

// Always returns 0.
.ifndef FROM_C_export_return_zero
	.section .text.export_return_zero,"ax",@progbits
	.globl export_return_zero
	.type export_return_zero,@function
export_return_zero:
	push rbp
	mov rbp, rsp
	xor eax, eax
	pop rbp
	ret
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size export_return_zero, . - export_return_zero
.endif

// Returns the fixed number 9472.
.ifndef FROM_C_export_get_game_version
	.section .text.export_get_game_version,"ax",@progbits
	.globl export_get_game_version
	.type export_get_game_version,@function
export_get_game_version:
	push rbp
	mov rbp, rsp
	mov eax, 9472
	pop rbp
	ret
	.byte 0x0f,0x1f,0x44,0x00,0x00
	.size export_get_game_version, . - export_get_game_version
.endif

// Unsure: fills a given record with fixed data and returns success.
.ifndef FROM_C_export_fill_info_record
	.section .text.export_fill_info_record,"ax",@progbits
	.globl export_fill_info_record
	.type export_fill_info_record,@function
export_fill_info_record:
	test rdi, rdi
	je .L1ed4c
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 24
	mov rbx, rdi
	call read_new_button_presses
	mov word ptr [rbp - 10], 0
	mov qword ptr [rbp - 18], 0
	mov ecx, eax
	shr ecx, 12
	and ecx, 1
	mov edx, eax
	shr edx, 13
	mov esi, edx
	and esi, 2
	or esi, ecx
	and edx, 4
	or edx, esi
	mov ecx, eax
	shr ecx, 10
	and ecx, 8
	or ecx, edx
	mov edx, eax
	shr edx, 7
	and edx, 16
	or edx, ecx
	mov esi, eax
	shr esi, 3
	mov edi, esi
	and edi, 32
	or edi, edx
	mov ecx, esi
	and ecx, 64
	or ecx, edi
	and esi, 128
	mov edx, eax
	shl edx, 6
	mov edi, edx
	and edi, 256
	or edi, esi
	mov esi, edx
	and esi, 512
	or esi, edi
	and edx, 4096
	or edx, esi
	mov esi, eax
	and esi, 32
	shl esi, 8
	or esi, edx
	mov edx, eax
	shl edx, 7
	and edx, 16384
	or edx, esi
	mov esi, eax
	and esi, -16
	shl esi, 11
	or esi, edx
	or esi, ecx
	mov word ptr [rbp - 20], si
	movss xmm1, dword ptr [GAME_E463668]
	mov cx, 32769
	movss xmm0, dword ptr [rip + int_16c684]
	ucomiss xmm0, xmm1
	mov dx, 32769
	ja .L1ec7c
	movss xmm2, dword ptr [rip + int_16c594]
	minss xmm2, xmm1
	mulss xmm2, dword ptr [rip + int_16c638]
	cvttss2si edx, xmm2
.L1ec7c:
	mov word ptr [rbp - 16], dx
	movss xmm1, dword ptr [GAME_E46366C]
	ucomiss xmm1, dword ptr [rip + int_16c594]
	ja .L1ecb1
	xorps xmm1, xmmword ptr [rip + block_16c1e0]
	movss xmm2, dword ptr [rip + int_16c594]
	minss xmm2, xmm1
	mulss xmm2, dword ptr [rip + int_16c638]
	cvttss2si ecx, xmm2
.L1ecb1:
	mov word ptr [rbp - 14], cx
	movss xmm1, dword ptr [GAME_E463670]
	mov cx, 32769
	ucomiss xmm0, xmm1
	mov dx, 32769
	ja .L1ece3
	movss xmm0, dword ptr [rip + int_16c594]
	minss xmm0, xmm1
	mulss xmm0, dword ptr [rip + int_16c638]
	cvttss2si edx, xmm0
.L1ece3:
	mov word ptr [rbp - 12], dx
	movss xmm0, dword ptr [GAME_E463674]
	ucomiss xmm0, dword ptr [rip + int_16c594]
	ja .L1ed18
	xorps xmm0, xmmword ptr [rip + block_16c1e0]
	movss xmm1, dword ptr [rip + int_16c594]
	minss xmm1, xmm0
	mulss xmm1, dword ptr [rip + int_16c638]
	cvttss2si ecx, xmm1
.L1ed18:
	mov word ptr [rbp - 10], cx
	mov ecx, eax
	and cl, 1
	neg cl
	mov byte ptr [rbp - 18], cl
	shl eax, 30
	sar eax, 31
	mov byte ptr [rbp - 17], al
	lea rsi, [rbp - 20]
	mov edx, 12
	mov rdi, rbx
	call memcpy_import
	mov eax, 1
	add rsp, 24
	pop rbx
	pop rbp
	ret
.L1ed4c:
	xor eax, eax
	ret
	int3
	.size export_fill_info_record, . - export_fill_info_record
.endif

// Queues a mod script for starting, up to 32.
.ifndef FROM_C_register_mod_script
	.section .text.register_mod_script,"ax",@progbits
	.globl register_mod_script
	.type register_mod_script,@function
register_mod_script:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov eax, dword ptr [rip + scripthook_int_3602a0]
	sub eax, dword ptr [rip + scripthook_int_3602a4]
	lea rbx, [rip + aNoRoomForAnoth]
	cmp eax, 32
	je .L6b57d
	mov r14, rsi
	lea rdi, [rip + inside_6b58c]
	xor esi, esi
	call forward_two_argument_call
	test al, al
	je .L6b57d
	mov eax, dword ptr [rip + scripthook_int_3602a0]
	lea ecx, [rax + 1]
	mov dword ptr [rip + scripthook_int_3602a0], ecx
	and eax, 31
	lea rcx, [rip + scripthook_data_3602b0]
	mov qword ptr [rcx + 8*rax], r14
	mov rdi, r14
	call flag_module_at_address
	call get_skipped_wait_time
	lea rbx, [rip + aScriptRegister]
	test eax, eax
	je .L6b57d
	call get_skipped_wait_time
	lea rdi, [rip + aStartUMsOfWait]
	mov esi, eax
	xor eax, eax
	call write_log_line_cc1cc
.L6b57d:
	mov rdi, rbx
	xor eax, eax
	pop rbx
	pop r14
	pop rbp
	jmp write_log_line_cc1cc
	.globl inside_6b58b
inside_6b58b:
	ret
	.globl inside_6b58c
inside_6b58c:
	mov eax, dword ptr [rip + scripthook_int_3602a4]
	cmp eax, dword ptr [rip + scripthook_int_3602a0]
	.byte 0x74,0x5a
	.size register_mod_script, . - register_mod_script
.endif

// Takes the next queued script and runs it on a thread block.
.ifndef FROM_C_run_registered_script
	.section .text.run_registered_script,"ax",@progbits
	.globl run_registered_script
	.type run_registered_script,@function
run_registered_script:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 40
	lea ecx, [rax + 1]
	mov dword ptr [rip + scripthook_int_3602a4], ecx
	and eax, 31
	lea rcx, [rip + scripthook_data_3602b0]
	mov rbx, qword ptr [rcx + 8*rax]
	mov rdi, rbx
	call find_current_caller_mod
	lea rdi, [rbp - 12]
	mov esi, eax
	mov edx, 1
	call enter_mod_context
	call get_main_thread_block
	mov rdi, rax
	call switch_thread_block_start
	test al, al
	je .L6b5e5
	call rbx
.L6b5e5:
	lea rdi, [rbp - 12]
	call leave_mod_context
	add rsp, 40
	pop rbx
	pop rbp
	.globl inside_6b5f4
inside_6b5f4:
	ret
	.size run_registered_script, . - run_registered_script
.endif

// Does nothing.
.ifndef FROM_C_ignore_script_call
	.section .text.ignore_script_call,"ax",@progbits
	.globl ignore_script_call
	.type ignore_script_call,@function
ignore_script_call:
	push rbp
	mov rbp, rsp
	pop rbp
	ret
	.size ignore_script_call, . - ignore_script_call
.endif

// Gives up the script's turn for a time.
.ifndef FROM_C_wait_for_script
	.section .text.wait_for_script,"ax",@progbits
	.globl wait_for_script
	.type wait_for_script,@function
wait_for_script:
	push rbp
	mov rbp, rsp
	pop rbp
	jmp give_mods_frame_turn
	.size wait_for_script, . - wait_for_script
.endif

// Returns -1.
.ifndef FROM_C_return_minus_one_stub
	.section .text.return_minus_one_stub,"ax",@progbits
	.globl return_minus_one_stub
	.type return_minus_one_stub,@function
return_minus_one_stub:
	push rbp
	mov rbp, rsp
	mov eax, 4294967295
	pop rbp
	ret
	.size return_minus_one_stub, . - return_minus_one_stub
.endif
