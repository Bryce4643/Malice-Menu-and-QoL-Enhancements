// The exact code of menu/natives.c, function by function. Assembled, it is byte for byte what the original has.
	.include "menu/names.inc"
	.intel_syntax noprefix

// Calls one fixed native with a single argument.
.ifndef FROM_C_call_single_argument_native
	.section .text.call_single_argument_native,"ax",@progbits
	.globl call_single_argument_native
	.type call_single_argument_native,@function
call_single_argument_native:
	push rbp
	mov rbp, rsp
	sub rsp, 48
	lea rsi, [rbp - 8]
	vxorps xmm0, xmm0, xmm0
	lea rcx, [rbp - 48]
	mov qword ptr [rsi], rdi
	vmovups ymmword ptr [rcx], ymm0
	push 1
	pop rdx
	mov edi, NATIVE_REQUEST_STREAMED_TXD
	vzeroupper
	call invoke_native
	add rsp, 48
	pop rbp
	ret
	.size call_single_argument_native, . - call_single_argument_native
.endif

// Calls one native for each hash of a list except six exempt ones.
.ifndef FROM_C_call_native_for_hash_list
	.section .text.call_native_for_hash_list,"ax",@progbits
	.globl call_native_for_hash_list
	.type call_native_for_hash_list,@function
call_native_for_hash_list:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 56
	mov rbx, rdi
	mov r13d, esi
	xor r14d, r14d
	mov r15d, 2273251367
	lea r12, [rbp - 96]
.Ldfdad:
	cmp r13, r14
	je .Ldfe0c
	mov eax, dword ptr [rbx + 4*r14]
	cmp rax, r15
	je .Ldfe07
	cmp eax, 2365579425
	je .Ldfe07
	cmp eax, 146634124
	je .Ldfe07
	cmp eax, 936236303
	je .Ldfe07
	cmp eax, 1233779779
	je .Ldfe07
	cmp eax, 2014399155
	je .Ldfe07
	and qword ptr [rbp - 64], 0
	vxorps xmm0, xmm0, xmm0
	mov qword ptr [rbp - 56], rax
	mov edi, NATIVE_SET_INPUT_EXCLUSIVE
	lea rsi, [rbp - 64]
	vmovups ymmword ptr [rbp - 96], ymm0
	push 2
	pop rdx
	mov rcx, r12
	vzeroupper
	call invoke_native
.Ldfe07:
	inc r14
	jmp .Ldfdad
.Ldfe0c:
	add rsp, 56
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size call_native_for_hash_list, . - call_native_for_hash_list
.endif

// Builds the native call context and calls the game's script function.
.ifndef FROM_C_invoke_native
	.section .text.invoke_native,"ax",@progbits
	.globl invoke_native
	.type invoke_native,@function
invoke_native:
	push rbp
	mov rbp, rsp
	sub rsp, 144
	mov rax, rdi
	lea rdi, [rbp - 144]
	test rsi, rsi
	vxorps xmm0, xmm0, xmm0
	cmove rsi, rdi
	vmovups ymmword ptr [rdi + 32], ymm0
	vmovups ymmword ptr [rdi], ymm0
	mov qword ptr [rbp - 72], rsi
	mov qword ptr [rbp - 64], rcx
	mov dword ptr [rbp - 56], edx
	vmovups ymmword ptr [rbp - 52], ymm0
	vmovups ymmword ptr [rbp - 32], ymm0
	test rax, rax
	je .Ldfe6e
	mov qword ptr [rip + native_being_invoked], rax
	inc qword ptr [rip + natives_long_2d39d8]
	jmp .Ldfe79
.Ldfe6e:
	mov qword ptr [rip + native_being_invoked], 0
.Ldfe79:
	xor rax, qword ptr [rip + native_pointer_key]
	lea rdi, [rbp - 72]
	add rax, 4194304
	vzeroupper
	call rax
	mov qword ptr [rip + native_being_invoked], 0
	add rsp, 144
	pop rbp
	ret
	.size invoke_native, . - invoke_native
.endif

// Calls a native and returns its first result.
.ifndef FROM_C_call_native_no_result_buffer
	.section .text.call_native_no_result_buffer,"ax",@progbits
	.globl call_native_no_result_buffer
	.type call_native_no_result_buffer,@function
call_native_no_result_buffer:
	xor ecx, ecx
	.byte 0xe9,0x00,0x00,0x00,0x00
	.size call_native_no_result_buffer, . - call_native_no_result_buffer
.endif

// Calls a native with a result buffer and returns the first value.
.ifndef FROM_C_call_native_with_result
	.section .text.call_native_with_result,"ax",@progbits
	.globl call_native_with_result
	.type call_native_with_result,@function
call_native_with_result:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 40
	mov rbx, rcx
	lea rax, [rbp - 48]
	test rcx, rcx
	vxorps xmm0, xmm0, xmm0
	cmove rbx, rax
	vmovups ymmword ptr [rax], ymm0
	mov rcx, rbx
	vzeroupper
	call call_native_guarded
	mov rax, qword ptr [rbx]
	add rsp, 40
	pop rbx
	pop rbp
	ret
	.size call_native_with_result, . - call_native_with_result
.endif

// Calls a native after screening vehicle preset calls that must be blocked.
.ifndef FROM_C_call_native_guarded
	.section .text.call_native_guarded,"ax",@progbits
	.globl call_native_guarded
	.type call_native_guarded,@function
call_native_guarded:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov rbx, rcx
	mov r14d, edx
	mov r15, rsi
	mov r12, rdi
	cmp rdi, NATIVE_ADD_MOD_ITEM_TO_VEHICLE
	je .Le05b9
	cmp r12, NATIVE_APPLY_VEHICLE_PRESET_BY_HASH
	je .Le05b9
	cmp r12, NATIVE_REMOVE_MOD_ITEM_FROM_VEHICLE
	jne .Le05d1
.Le05b9:
	mov rdi, r12
	mov rsi, r15
	call block_tow_bar_change
	test eax, eax
	je .Le05d1
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
.Le05d1:
	mov rdi, r12
	mov rsi, r15
	mov edx, r14d
	mov rcx, rbx
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	jmp invoke_native
	.size call_native_guarded, . - call_native_guarded
.endif

// Calls a native with copied arguments and returns its integer result.
.ifndef FROM_C_call_native_int
	.section .text.call_native_int,"ax",@progbits
	.globl call_native_int
	.type call_native_int,@function
call_native_int:
	push rbp
	mov rbp, rsp
	sub rsp, 48
	vmovups xmm0, xmmword ptr [rsi]
	lea rsi, [rbp - 48]
	vmovaps xmmword ptr [rsi], xmm0
	mov qword ptr [rsi + 16], rcx
	mov qword ptr [rsi + 24], r8
	mov qword ptr [rsi + 32], r9
	call call_native_no_result_buffer
	add rsp, 48
	pop rbp
	ret
	.size call_native_int, . - call_native_int
.endif

// Calls a native and stores its three-part vector result.
.ifndef FROM_C_call_native_vector_result
	.section .text.call_native_vector_result,"ax",@progbits
	.globl call_native_vector_result
	.type call_native_vector_result,@function
call_native_vector_result:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 64
	vmovups xmm0, xmmword ptr [rsi]
	lea rsi, [rbp - 48]
	lea r14, [rbp - 80]
	mov rbx, rcx
	vmovaps xmmword ptr [rsi], xmm0
	vxorps xmm0, xmm0, xmm0
	mov qword ptr [rsi + 16], rdx
	vmovups ymmword ptr [r14], ymm0
	push 3
	pop rdx
	mov rcx, r14
	vzeroupper
	call call_native_with_result
	vmovss xmm0, dword ptr [r14 + 8]
	vmovsd xmm1, qword ptr [r14]
	vmovsd qword ptr [rbx], xmm1
	vmovss dword ptr [rbx + 8], xmm0
	add rsp, 64
	pop rbx
	pop r14
	pop rbp
	ret
	.size call_native_vector_result, . - call_native_vector_result
.endif

// Packs up to five arguments and calls a native.
.ifndef FROM_C_call_native_with_arguments
	.section .text.call_native_with_arguments,"ax",@progbits
	.globl call_native_with_arguments
	.type call_native_with_arguments,@function
call_native_with_arguments:
	push rbp
	mov rbp, rsp
	sub rsp, 48
	mov r10, qword ptr [rbp + 16]
	mov eax, esi
	lea rsi, [rbp - 48]
	mov qword ptr [rsi], rdx
	mov edx, eax
	mov qword ptr [rsi + 8], rcx
	mov qword ptr [rsi + 16], r8
	mov qword ptr [rsi + 24], r9
	mov qword ptr [rsi + 32], r10
	call call_native_no_result_buffer
	add rsp, 48
	pop rbp
	ret
	.size call_native_with_arguments, . - call_native_with_arguments
.endif

// Calls a native with a position and two extra flags.
.ifndef FROM_C_call_native_with_position
	.section .text.call_native_with_position,"ax",@progbits
	.globl call_native_with_position
	.type call_native_with_position,@function
call_native_with_position:
	push rbp
	mov rbp, rsp
	sub rsp, 64
	vmovups xmm0, xmmword ptr [rsi]
	lea rsi, [rbp - 64]
	vmovaps xmmword ptr [rsi], xmm0
	vxorps xmm0, xmm0, xmm0
	mov qword ptr [rsi + 32], r8
	mov qword ptr [rsi + 40], r9
	vmovaps xmmword ptr [rsi + 48], xmm0
	vmovss xmm0, dword ptr [rcx + 8]
	vmovsd xmm1, qword ptr [rcx]
	vmovsd qword ptr [rsi + 16], xmm1
	vmovss dword ptr [rsi + 24], xmm0
	and dword ptr [rsi + 28], 0
	call call_native_no_result_buffer
	add rsp, 64
	pop rbp
	ret
	.size call_native_with_position, . - call_native_with_position
.endif

// Releases a loaded resource now or queues it for its own script.
.ifndef FROM_C_release_script_resource
	.section .text.release_script_resource,"ax",@progbits
	.globl release_script_resource
	.type release_script_resource,@function
release_script_resource:
	cmp qword ptr [rdi], 0
	je .Le9a17
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 16
	mov r14, qword ptr [rdi + 8]
	mov eax, GAME_CODE_2CD14D0
	mov rbx, rdi
	call rax
	cmp r14, rax
	jne .Le99de
	mov rdx, qword ptr [rbx]
	and qword ptr [rsp], 0
	push 1
	pop rsi
	mov edi, NATIVE_SET_MODEL_AS_NO_LONGER_NEEDED
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_with_arguments
	jmp .Le9a07
.Le99de:
	mov eax, dword ptr [rip + requested_resource_count]
	cmp rax, 11
	ja .Le9a07
	lea ecx, [rax + 1]
	shl rax, 4
	mov dword ptr [rip + requested_resource_count], ecx
	lea rcx, [rip + requested_resource_list]
	vmovups xmm0, xmmword ptr [rbx]
	vmovups xmmword ptr [rax + rcx], xmm0
.Le9a07:
	vxorps xmm0, xmm0, xmm0
	vmovups xmmword ptr [rbx], xmm0
	add rsp, 16
	pop rbx
	pop r14
	pop rbp
.Le9a17:
	ret
	.size release_script_resource, . - release_script_resource
.endif

// Unsure: calls one native with two numbers and a float and returns yes or no.
.ifndef FROM_C_call_three_argument_check_native
	.section .text.call_three_argument_check_native,"ax",@progbits
	.globl call_three_argument_check_native
	.type call_three_argument_check_native,@function
call_three_argument_check_native:
	push rbp
	mov rbp, rsp
	sub rsp, 32
	mov ecx, edi
	lea rax, [rbp - 32]
	mov qword ptr [rax], rcx
	mov ecx, esi
	mov qword ptr [rax + 8], rcx
	vmovd ecx, xmm0
	mov qword ptr [rax + 16], rcx
	push 3
	pop rdx
	mov edi, NATIVE_SET_CONTROL_VALUE_NEXT_FRAME
	mov rsi, rax
	call call_native_no_result_buffer
	and eax, 1
	add rsp, 32
	pop rbp
	ret
	.size call_three_argument_check_native, . - call_three_argument_check_native
.endif

// Calls a native with one argument and returns its boolean result.
.ifndef FROM_C_call_native_one_argument
	.section .text.call_native_one_argument,"ax",@progbits
	.globl call_native_one_argument
	.type call_native_one_argument,@function
call_native_one_argument:
	push rbp
	mov rbp, rsp
	sub rsp, 16
	and qword ptr [rsp], 0
	mov rdx, rsi
	push 2
	pop rsi
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_with_arguments
	and eax, 1
	add rsp, 16
	pop rbp
	ret
	.size call_native_one_argument, . - call_native_one_argument
.endif

// Unsure: calls a parameterless script function and returns its result.
.ifndef FROM_C_get_game_timer_value
	.section .text.get_game_timer_value,"ax",@progbits
	.globl get_game_timer_value
	.type get_game_timer_value,@function
get_game_timer_value:
	push rbp
	mov rbp, rsp
	sub rsp, 32
	vxorps xmm0, xmm0, xmm0
	lea rcx, [rbp - 32]
	mov edi, NATIVE_CLEAR_FOCUS
	xor esi, esi
	xor edx, edx
	vmovups ymmword ptr [rcx], ymm0
	vzeroupper
	call call_native_guarded
	add rsp, 32
	pop rbp
	ret
	.size get_game_timer_value, . - get_game_timer_value
.endif

// Calls a script function on an entity handle with one argument and returns its yes or no.
.ifndef FROM_C_is_entity_query_true
	.section .text.is_entity_query_true,"ax",@progbits
	.globl is_entity_query_true
	.type is_entity_query_true,@function
is_entity_query_true:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 88
	vmovups xmm0, xmmword ptr [rdi]
	lea rax, [rbp - 96]
	mov ecx, esi
	lea rbx, [rbp - 48]
	vmovaps xmmword ptr [rax], xmm0
	vxorps xmm0, xmm0, xmm0
	mov qword ptr [rax + 16], rcx
	vmovups xmmword ptr [rax + 24], xmm0
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [rbx], ymm0
	push 5
	pop rdx
	mov edi, NATIVE_HAS_PED_GOT_WEAPON
	mov rsi, rax
	mov rcx, rbx
	vzeroupper
	call call_native_guarded
	mov eax, dword ptr [rbx]
	and eax, 1
	add rsp, 88
	pop rbx
	pop rbp
	ret
	.size is_entity_query_true, . - is_entity_query_true
.endif

// Unsure: calls a script test on an entity handle.
.ifndef FROM_C_is_entity_visible_native
	.section .text.is_entity_visible_native,"ax",@progbits
	.globl is_entity_visible_native
	.type is_entity_visible_native,@function
is_entity_visible_native:
	push rbp
	mov rbp, rsp
	sub rsp, 16
	mov rdx, qword ptr [rdi]
	mov rcx, qword ptr [rdi + 8]
	and qword ptr [rsp], 0
	push 2
	pop rsi
	mov edi, NATIVE_IS_ENTITY_ON_SCREEN
	xor r8d, r8d
	xor r9d, r9d
	call call_native_with_arguments
	and eax, 1
	add rsp, 16
	pop rbp
	ret
	.size is_entity_visible_native, . - is_entity_visible_native
.endif

// Unsure: calls a seven argument script function on an entity.
.ifndef FROM_C_call_entity_task_native
	.section .text.call_entity_task_native,"ax",@progbits
	.globl call_entity_task_native
	.type call_entity_task_native,@function
call_entity_task_native:
	push rbp
	mov rbp, rsp
	sub rsp, 96
	vmovups xmm0, xmmword ptr [rdi]
	vmovaps ymm1, ymmword ptr [rip + block_244a20]
	lea rsi, [rbp - 96]
	vmovaps xmmword ptr [rsi], xmm0
	vmovups ymmword ptr [rsi + 16], ymm1
	and qword ptr [rsi + 48], 0
	push 7
	pop rdx
	lea rcx, [rbp - 32]
	mov edi, NATIVE_CLEAR_PED_TASKS_ADVANCED
	vzeroupper
	call call_native_guarded
	add rsp, 96
	pop rbp
	ret
	.size call_entity_task_native, . - call_entity_task_native
.endif

// Asks the game whether a hash is available.
.ifndef FROM_C_is_model_loaded
	.section .text.is_model_loaded,"ax",@progbits
	.globl is_model_loaded
	.type is_model_loaded,@function
is_model_loaded:
	push rbp
	mov rbp, rsp
	mov eax, GAME_CODE_2CD14D0
	call rax
	xor ecx, ecx
	test rax, rax
	setne cl
	mov eax, ecx
	pop rbp
	ret
	.size is_model_loaded, . - is_model_loaded
.endif

// Unsure: calls a script test on an entity handle.
.ifndef FROM_C_is_entity_on_native_check
	.section .text.is_entity_on_native_check,"ax",@progbits
	.globl is_entity_on_native_check
	.type is_entity_on_native_check,@function
is_entity_on_native_check:
	push rbp
	mov rbp, rsp
	sub rsp, 32
	vmovups xmm0, xmmword ptr [rdi]
	lea rsi, [rbp - 32]
	vmovaps xmmword ptr [rsi], xmm0
	and qword ptr [rsi + 16], 0
	mov qword ptr [rsi + 24], 1
	push 4
	pop rdx
	mov edi, NATIVE_GET_WANTED_INCIDENT_FOR_PED
	call call_native_no_result_buffer
	add rsp, 32
	pop rbp
	ret
	.size is_entity_on_native_check, . - is_entity_on_native_check
.endif

// Calls a script function that takes a pointer to an entity handle.
.ifndef FROM_C_call_entity_cleanup_native
	.section .text.call_entity_cleanup_native,"ax",@progbits
	.globl call_entity_cleanup_native
	.type call_entity_cleanup_native,@function
call_entity_cleanup_native:
	push rbp
	mov rbp, rsp
	sub rsp, 64
	vmovups xmm0, xmmword ptr [rdi]
	lea rax, [rbp - 32]
	lea rsi, [rbp - 8]
	lea rcx, [rbp - 64]
	mov qword ptr [rsi], rax
	vmovaps xmmword ptr [rax], xmm0
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [rcx], ymm0
	push 1
	pop rdx
	mov edi, NATIVE_SET_VEHICLE_AS_NO_LONGER_NEEDED
	vzeroupper
	call call_native_guarded
	add rsp, 64
	pop rbp
	ret
	.size call_entity_cleanup_native, . - call_entity_cleanup_native
.endif

// Unsure: calls a script test on an entity handle.
.ifndef FROM_C_does_entity_need_control
	.section .text.does_entity_need_control,"ax",@progbits
	.globl does_entity_need_control
	.type does_entity_need_control,@function
does_entity_need_control:
	push rbp
	mov rbp, rsp
	sub rsp, 64
	vmovups xmm0, xmmword ptr [rdi]
	lea rsi, [rbp - 64]
	vmovaps xmmword ptr [rsi], xmm0
	push 1
	pop rax
	mov qword ptr [rsi + 16], rax
	mov qword ptr [rsi + 24], rax
	push 4
	pop rdx
	lea rcx, [rbp - 32]
	mov edi, NATIVE_SET_ENTITY_AS_MISSION_ENTITY
	call call_native_guarded
	add rsp, 64
	pop rbp
	ret
	.size does_entity_need_control, . - does_entity_need_control
.endif

// Calls a native with up to five arguments and returns its result.
.ifndef FROM_C_call_native_with_arguments_11a49b
	.section .text.call_native_with_arguments_11a49b,"ax",@progbits
	.globl call_native_with_arguments_11a49b
	.type call_native_with_arguments_11a49b,@function
call_native_with_arguments_11a49b:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 88
	mov eax, dword ptr [rbp + 16]
	lea r10, [rbp - 96]
	lea rbx, [rbp - 48]
	vxorps xmm0, xmm0, xmm0
	mov qword ptr [r10], rsi
	mov qword ptr [r10 + 8], rdx
	mov qword ptr [r10 + 16], rcx
	mov rsi, r10
	mov rcx, rbx
	mov qword ptr [r10 + 24], r8
	mov qword ptr [r10 + 32], r9
	vmovups ymmword ptr [rbx], ymm0
	mov edx, eax
	vzeroupper
	call call_native_guarded
	mov rax, qword ptr [rbx]
	add rsp, 88
	pop rbx
	pop rbp
	ret
	.size call_native_with_arguments_11a49b, . - call_native_with_arguments_11a49b
.endif

// Calls SET_PED_CONFIG_FLAG.
.ifndef FROM_C_set_ped_config_flag
	.section .text.set_ped_config_flag,"ax",@progbits
	.globl set_ped_config_flag
	.type set_ped_config_flag,@function
set_ped_config_flag:
	push rbp
	mov rbp, rsp
	sub rsp, 32
	vmovups xmm0, xmmword ptr [rdi]
	lea rax, [rbp - 32]
	mov ecx, esi
	vmovaps xmmword ptr [rax], xmm0
	mov qword ptr [rax + 16], rcx
	mov ecx, edx
	mov qword ptr [rax + 24], rcx
	push 4
	pop rdx
	mov edi, NATIVE_SET_PED_CONFIG_FLAG
	mov rsi, rax
	call call_native_no_result_buffer
	add rsp, 32
	pop rbp
	ret
	.size set_ped_config_flag, . - set_ped_config_flag
.endif

// Unsure: calls a script function with an entity handle.
.ifndef FROM_C_call_vehicle_query_native
	.section .text.call_vehicle_query_native,"ax",@progbits
	.globl call_vehicle_query_native
	.type call_vehicle_query_native,@function
call_vehicle_query_native:
	push rbp
	mov rbp, rsp
	sub rsp, 16
	vmovss xmm0, dword ptr [rdi + 8]
	vmovsd xmm1, qword ptr [rdi]
	lea rsi, [rbp - 16]
	vmovsd qword ptr [rsi], xmm1
	vmovss dword ptr [rsi + 8], xmm0
	and dword ptr [rsi + 12], 0
	push 2
	pop rdx
	mov edi, NATIVE_REQUEST_COLLISION_AT_COORD
	call call_native_no_result_buffer
	add rsp, 16
	pop rbp
	ret
	.size call_vehicle_query_native, . - call_vehicle_query_native
.endif

// Calls a native with one float argument.
.ifndef FROM_C_call_native_float_argument
	.section .text.call_native_float_argument,"ax",@progbits
	.globl call_native_float_argument
	.type call_native_float_argument,@function
call_native_float_argument:
	push rbp
	mov rbp, rsp
	sub rsp, 16
	and qword ptr [rsp], 0
	vmovd edx, xmm0
	push 1
	pop rsi
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_with_arguments
	add rsp, 16
	pop rbp
	ret
	.size call_native_float_argument, . - call_native_float_argument
.endif

// Calls a script function on an entity and returns its yes or no.
.ifndef FROM_C_call_entity_boolean_native
	.section .text.call_entity_boolean_native,"ax",@progbits
	.globl call_entity_boolean_native
	.type call_entity_boolean_native,@function
call_entity_boolean_native:
	push rbp
	mov rbp, rsp
	sub rsp, 32
	vmovups xmm0, xmmword ptr [rsi]
	lea rsi, [rbp - 32]
	vmovaps xmmword ptr [rsi], xmm0
	and qword ptr [rsi + 16], 0
	call call_native_no_result_buffer
	and eax, 1
	add rsp, 32
	pop rbp
	ret
	.size call_entity_boolean_native, . - call_entity_boolean_native
.endif

// Unsure: calls a task script function on a ped.
.ifndef FROM_C_clear_ped_tasks
	.section .text.clear_ped_tasks,"ax",@progbits
	.globl clear_ped_tasks
	.type clear_ped_tasks,@function
clear_ped_tasks:
	push rbp
	mov rbp, rsp
	sub rsp, 16
	vmovups xmm0, xmmword ptr [rdi]
	lea rsi, [rbp - 16]
	vmovaps xmmword ptr [rsi], xmm0
	push 2
	pop rdx
	mov edi, NATIVE_GET_ENTITY_HEALTH
	call call_native_no_result_buffer
	add rsp, 16
	pop rbp
	ret
	.size clear_ped_tasks, . - clear_ped_tasks
.endif

// Calls a sixteen argument movement task with two points.
.ifndef FROM_C_task_ped_go_to_point
	.section .text.task_ped_go_to_point,"ax",@progbits
	.globl task_ped_go_to_point
	.type task_ped_go_to_point,@function
task_ped_go_to_point:
	push rbp
	mov rbp, rsp
	sub rsp, 128
	mov rax, rsi
	mov edx, edx
	lea rsi, [rbp - 128]
	mov qword ptr [rsi + 32], rdx
	push 1
	pop rdx
	mov ecx, ecx
	mov qword ptr [rsi + 40], rdx
	vxorps xmm0, xmm0, xmm0
	mov qword ptr [rsi + 48], rcx
	mov rcx, qword ptr [r8]
	mov qword ptr [rsi + 56], rcx
	mov r8, qword ptr [r8 + 8]
	mov qword ptr [rsi + 64], r8
	mov qword ptr [rsi + 72], rdx
	mov edx, 3212836864
	mov qword ptr [rsi + 80], rdx
	and qword ptr [rsi + 88], 0
	mov qword ptr [rsi + 96], rcx
	mov qword ptr [rsi + 104], r8
	vmovaps xmmword ptr [rsi + 112], xmm0
	vmovss xmm0, dword ptr [rdi + 8]
	vmovsd xmm2, qword ptr [rdi]
	vmovss xmm1, dword ptr [rax + 8]
	vmovsd qword ptr [rsi], xmm2
	vmovss dword ptr [rsi + 8], xmm0
	and dword ptr [rsi + 12], 0
	vmovsd xmm0, qword ptr [rax]
	vmovsd qword ptr [rsi + 16], xmm0
	vmovss dword ptr [rsi + 24], xmm1
	and dword ptr [rsi + 28], 0
	push 16
	pop rdx
	mov edi, NATIVE_SHOOT_SINGLE_BULLET_BETWEEN_COORDS_IGNORE_ENTITY
	call call_native_no_result_buffer
	add rsp, 128
	pop rbp
	ret
	.size task_ped_go_to_point, . - task_ped_go_to_point
.endif

// Unsure: calls a script query on an entity handle.
.ifndef FROM_C_get_ped_model_native
	.section .text.get_ped_model_native,"ax",@progbits
	.globl get_ped_model_native
	.type get_ped_model_native,@function
get_ped_model_native:
	push rbp
	mov rbp, rsp
	sub rsp, 16
	vmovups xmm0, xmmword ptr [rdi]
	lea rsi, [rbp - 16]
	vmovaps xmmword ptr [rsi], xmm0
	push 2
	pop rdx
	mov edi, NATIVE_GET_PED_RELATIONSHIP_GROUP_HASH
	call call_native_no_result_buffer
	add rsp, 16
	pop rbp
	ret
	.size get_ped_model_native, . - get_ped_model_native
.endif

// Thunk to the ped vehicle query.
.ifndef FROM_C_thunk_get_vehicle_ped_is_in
	.section .text.thunk_get_vehicle_ped_is_in,"ax",@progbits
	.globl thunk_get_vehicle_ped_is_in
	.type thunk_get_vehicle_ped_is_in,@function
thunk_get_vehicle_ped_is_in:
	jmp get_vehicle_ped_is_in
	.size thunk_get_vehicle_ped_is_in, . - thunk_get_vehicle_ped_is_in
.endif

// Unsure: reads a vector of an entity through a script function.
.ifndef FROM_C_read_entity_rotation_native
	.section .text.read_entity_rotation_native,"ax",@progbits
	.globl read_entity_rotation_native
	.type read_entity_rotation_native,@function
read_entity_rotation_native:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 48
	vmovups xmm0, xmmword ptr [rdi]
	mov rbx, rsi
	lea rsi, [rbp - 32]
	lea r14, [rbp - 64]
	vmovaps xmmword ptr [rsi], xmm0
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [r14], ymm0
	push 2
	pop rdx
	mov edi, NATIVE_GET_CURRENT_TARGET_FOR_PED
	mov rcx, r14
	vzeroupper
	call call_native_with_result
	vmovaps xmm0, xmmword ptr [r14]
	vmovups xmmword ptr [rbx], xmm0
	add rsp, 48
	pop rbx
	pop r14
	pop rbp
	ret
	.size read_entity_rotation_native, . - read_entity_rotation_native
.endif

// Calls a script function on an entity and returns its yes or no.
.ifndef FROM_C_call_ped_boolean_native
	.section .text.call_ped_boolean_native,"ax",@progbits
	.globl call_ped_boolean_native
	.type call_ped_boolean_native,@function
call_ped_boolean_native:
	push rbp
	mov rbp, rsp
	sub rsp, 16
	vmovups xmm0, xmmword ptr [rsi]
	lea rsi, [rbp - 16]
	vmovaps xmmword ptr [rsi], xmm0
	push 2
	pop rdx
	call call_native_no_result_buffer
	and eax, 1
	add rsp, 16
	pop rbp
	ret
	.size call_ped_boolean_native, . - call_ped_boolean_native
.endif

// Unsure: queries an entity linked to a ped and a value of it.
.ifndef FROM_C_get_ped_target_entity
	.section .text.get_ped_target_entity,"ax",@progbits
	.globl get_ped_target_entity
	.type get_ped_target_entity,@function
get_ped_target_entity:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 104
	vxorps xmm0, xmm0, xmm0
	lea rax, [rbp - 32]
	mov rbx, rsi
	lea rsi, [rbp - 112]
	vmovaps xmmword ptr [rax], xmm0
	vmovq xmm1, qword ptr [rdi + 8]
	vmovdqu xmm0, xmmword ptr [rdi]
	vpinsrq xmm1, xmm1, rax, 1
	vmovq qword ptr [rsi], xmm0
	vmovdqa xmmword ptr [rbp - 64], xmm0
	mov qword ptr [rbp - 48], rax
	vmovdqu ymmword ptr [rsi + 8], ymm1
	push 5
	pop rdx
	mov edi, NATIVE_GET_PED_WEAPON_GUID_AT_ATTACH_POINT
	vzeroupper
	call call_native_no_result_buffer
	mov rcx, rax
	xor eax, eax
	test cl, 1
	je .L12c862
	vpbroadcastq xmm0, qword ptr [rbp - 24]
	vpor xmm0, xmm0, xmmword ptr [rbp - 32]
	vpshufd xmm1, xmm0, 85
	vpor xmm0, xmm0, xmm1
	vmovd ecx, xmm0
	test ecx, ecx
	je .L12c862
	lea rsi, [rbp - 64]
	push 3
	pop rdx
	mov edi, NATIVE_GET_AMMO_COUNT_FOR_PED_WEAPON_GUID
	call call_native_no_result_buffer
	mov dword ptr [rbx], eax
	push 1
	pop rax
.L12c862:
	add rsp, 104
	pop rbx
	pop rbp
	ret
	.size get_ped_target_entity, . - get_ped_target_entity
.endif

// Returns the handle written by a ped query native, as used for its vehicle.
.ifndef FROM_C_get_vehicle_ped_is_in
	.section .text.get_vehicle_ped_is_in,"ax",@progbits
	.globl get_vehicle_ped_is_in
	.type get_vehicle_ped_is_in,@function
get_vehicle_ped_is_in:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 88
	lea rbx, [rbp - 12]
	lea rsi, [rbp - 96]
	lea rcx, [rbp - 48]
	and dword ptr [rbx], 0
	vmovups xmm0, xmmword ptr [rdi]
	vmovaps xmmword ptr [rsi], xmm0
	vxorps xmm0, xmm0, xmm0
	mov qword ptr [rsi + 16], rbx
	vmovups xmmword ptr [rsi + 24], xmm0
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [rcx], ymm0
	push 5
	pop rdx
	mov edi, NATIVE_GET_CURRENT_PED_WEAPON
	vzeroupper
	call call_native_guarded
	mov eax, dword ptr [rbx]
	add rsp, 88
	pop rbx
	pop rbp
	ret
	.size get_vehicle_ped_is_in, . - get_vehicle_ped_is_in
.endif

// Unsure: calls a script test on an entity handle.
.ifndef FROM_C_is_entity_still_present
	.section .text.is_entity_still_present,"ax",@progbits
	.globl is_entity_still_present
	.type is_entity_still_present,@function
is_entity_still_present:
	push rbp
	mov rbp, rsp
	sub rsp, 16
	vmovups xmm0, xmmword ptr [rdi]
	lea rsi, [rbp - 16]
	vmovaps xmmword ptr [rsi], xmm0
	push 2
	pop rdx
	mov edi, NATIVE_IS_ENTITY_ON_SCREEN
	call call_native_no_result_buffer
	and eax, 1
	add rsp, 16
	pop rbp
	ret
	.size is_entity_still_present, . - is_entity_still_present
.endif

// Places an entity at coordinates.
.ifndef FROM_C_set_entity_coords_direct
	.section .text.set_entity_coords_direct,"ax",@progbits
	.globl set_entity_coords_direct
	.type set_entity_coords_direct,@function
set_entity_coords_direct:
	push rbp
	mov rbp, rsp
	sub rsp, 64
	vmovups xmm0, xmmword ptr [rdi]
	lea rax, [rbp - 64]
	vmovaps xmmword ptr [rax], xmm0
	vmovss xmm0, dword ptr [rip + int_2404fc]
	vmovups ymmword ptr [rax + 32], ymm0
	vmovss xmm0, dword ptr [rsi + 8]
	vmovsd xmm1, qword ptr [rsi]
	vmovsd qword ptr [rax + 16], xmm1
	vmovss dword ptr [rax + 24], xmm0
	and dword ptr [rax + 28], 0
	push 8
	pop rdx
	mov edi, NATIVE_SET_ENTITY_COORDS_NO_OFFSET
	mov rsi, rax
	vzeroupper
	call call_native_no_result_buffer
	add rsp, 64
	pop rbp
	ret
	.size set_entity_coords_direct, . - set_entity_coords_direct
.endif

// Calls SET_ENTITY_HEADING.
.ifndef FROM_C_set_entity_heading
	.section .text.set_entity_heading,"ax",@progbits
	.globl set_entity_heading
	.type set_entity_heading,@function
set_entity_heading:
	mov rsi, rdi
	vmovd ecx, xmm0
	push 3
	pop rdx
	mov edi, NATIVE_SET_ENTITY_HEADING
	xor r8d, r8d
	xor r9d, r9d
	jmp call_native_int
	.size set_entity_heading, . - set_entity_heading
.endif

// Calls SET_ENTITY_VELOCITY.
.ifndef FROM_C_set_entity_velocity_vector
	.section .text.set_entity_velocity_vector,"ax",@progbits
	.globl set_entity_velocity_vector
	.type set_entity_velocity_vector,@function
set_entity_velocity_vector:
	mov rcx, rsi
	mov rsi, rdi
	push 4
	pop rdx
	mov edi, NATIVE_SET_ENTITY_VELOCITY
	xor r8d, r8d
	xor r9d, r9d
	jmp call_native_with_position
	.size set_entity_velocity_vector, . - set_entity_velocity_vector
.endif

// Calls a script test on a model hash.
.ifndef FROM_C_has_model_loaded
	.section .text.has_model_loaded,"ax",@progbits
	.globl has_model_loaded
	.type has_model_loaded,@function
has_model_loaded:
	mov rsi, rdi
	mov edi, NATIVE_HAS_MODEL_LOADED
	jmp call_native_one_argument
	.size has_model_loaded, . - has_model_loaded
.endif

// Calls REQUEST_MODEL.
.ifndef FROM_C_request_model
	.section .text.request_model,"ax",@progbits
	.globl request_model
	.type request_model,@function
request_model:
	push rbp
	mov rbp, rsp
	sub rsp, 16
	and qword ptr [rsp], 0
	mov rdx, rdi
	push 2
	pop rsi
	mov edi, NATIVE_REQUEST_MODEL
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_with_arguments
	add rsp, 16
	pop rbp
	ret
	.size request_model, . - request_model
.endif

// Unsure: calls a script query on a ped.
.ifndef FROM_C_is_ped_shooting_native
	.section .text.is_ped_shooting_native,"ax",@progbits
	.globl is_ped_shooting_native
	.type is_ped_shooting_native,@function
is_ped_shooting_native:
	push rbp
	mov rbp, rsp
	sub rsp, 16
	vmovups xmm0, xmmword ptr [rdi]
	lea rsi, [rbp - 16]
	vmovaps xmmword ptr [rsi], xmm0
	push 2
	pop rdx
	mov edi, NATIVE_GET_PED_MODE
	call call_native_no_result_buffer
	add rsp, 16
	pop rbp
	ret
	.size is_ped_shooting_native, . - is_ped_shooting_native
.endif

// Unsure: calls a native with a position and returns its single integer result.
.ifndef FROM_C_query_native_at_position
	.section .text.query_native_at_position,"ax",@progbits
	.globl query_native_at_position
	.type query_native_at_position,@function
query_native_at_position:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 72
	vmovups xmm0, xmmword ptr [rdi]
	lea rsi, [rbp - 80]
	lea rbx, [rbp - 48]
	vmovaps xmmword ptr [rsi], xmm0
	vxorps xmm0, xmm0, xmm0
	vmovaps xmmword ptr [rsi + 16], xmm0
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [rbx], ymm0
	push 2
	pop rdx
	mov edi, NATIVE_GET_PED_KNOCKED_OFF_HAT
	mov rcx, rbx
	vzeroupper
	call call_native_guarded
	mov rax, qword ptr [rbx]
	add rsp, 72
	pop rbx
	pop rbp
	ret
	.size query_native_at_position, . - query_native_at_position
.endif

// Calls a native that returns a 3D vector and stores it.
.ifndef FROM_C_call_vector_native
	.section .text.call_vector_native,"ax",@progbits
	.globl call_vector_native
	.type call_vector_native,@function
call_vector_native:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 64
	vmovups xmm0, xmmword ptr [rsi]
	lea rsi, [rbp - 48]
	lea r14, [rbp - 80]
	mov rbx, rdx
	vmovaps xmmword ptr [rsi], xmm0
	and qword ptr [rsi + 16], 0
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [r14], ymm0
	push 3
	pop rdx
	mov rcx, r14
	vzeroupper
	call call_native_with_result
	mov rax, qword ptr [r14]
	mov qword ptr [rbx], rax
	mov eax, dword ptr [r14 + 8]
	mov dword ptr [rbx + 8], eax
	add rsp, 64
	pop rbx
	pop r14
	pop rbp
	ret
	.size call_vector_native, . - call_vector_native
.endif

// Calls a native with just an entity handle.
.ifndef FROM_C_call_entity_bool_native
	.section .text.call_entity_bool_native,"ax",@progbits
	.globl call_entity_bool_native
	.type call_entity_bool_native,@function
call_entity_bool_native:
	push 2
	pop rdx
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	jmp call_native_int
	.size call_entity_bool_native, . - call_entity_bool_native
.endif

// Fills an array argument and calls a native with it.
.ifndef FROM_C_call_native_with_list
	.section .text.call_native_with_list,"ax",@progbits
	.globl call_native_with_list
	.type call_native_with_list,@function
call_native_with_list:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov r15d, ecx
	mov rbx, rsi
	mov r14, rdi
	lea rdi, [rip + natives_data_2eb4c0]
	mov rsi, rdx
	mov dword ptr [rip + natives_int_2eb4a0], ecx
	mov dword ptr [rip + natives_int_2eb4a8], 4
	lea eax, [4*r15]
	mov rdx, rax
.if GAME_VERSION == 1002
	.byte 0x67,0xe8,0x6f,0xb1,0xeb,0xff
.else
	.byte 0x67,0xe8,0xe6,0xad,0xeb,0xff
.endif
	test r15d, r15d
	je .L144ef2
	lea rcx, [rip + natives_data_2eb498]
	push 3
	pop rdx
	mov rdi, r14
	mov rsi, rbx
	xor r8d, r8d
	xor r9d, r9d
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	jmp call_native_int
.L144ef2:
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size call_native_with_list, . - call_native_with_list
.endif

// Calls a native with an entity and one value.
.ifndef FROM_C_call_entity_value_native
	.section .text.call_entity_value_native,"ax",@progbits
	.globl call_entity_value_native
	.type call_entity_value_native,@function
call_entity_value_native:
	push rbp
	mov rbp, rsp
	sub rsp, 32
	vmovups xmm0, xmmword ptr [rsi]
	lea rsi, [rbp - 32]
	mov eax, edx
	vmovaps xmmword ptr [rsi], xmm0
	mov qword ptr [rsi + 16], rax
	push 3
	pop rdx
	call call_native_no_result_buffer
	add rsp, 32
	pop rbp
	ret
	.size call_entity_value_native, . - call_entity_value_native
.endif

// Calls a one-argument native that returns a float.
.ifndef FROM_C_read_float_native
	.section .text.read_float_native,"ax",@progbits
	.globl read_float_native
	.type read_float_native,@function
read_float_native:
	push rbp
	mov rbp, rsp
	sub rsp, 16
	and qword ptr [rsp], 0
	mov edx, esi
	push 1
	pop rsi
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_with_arguments
	vmovd xmm0, eax
	add rsp, 16
	pop rbp
	ret
	.size read_float_native, . - read_float_native
.endif

// Builds native arguments from a format string and calls it.
.ifndef FROM_C_call_native_with_format
	.section .text.call_native_with_format,"ax",@progbits
	.globl call_native_with_format
	.type call_native_with_format,@function
call_native_with_format:
	push rbp
	mov rbp, rsp
	sub rsp, 144
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [rbp - 32], ymm0
	vmovups ymmword ptr [rbp - 64], ymm0
	vmovups ymmword ptr [rbp - 96], ymm0
	vmovups xmm0, xmmword ptr [rsi]
	vmovaps xmmword ptr [rbp - 112], xmm0
	push 2
	pop rax
	push -1
	pop rsi
.L153251:
	cmp eax, ecx
	jge .L153299
	movzx r10d, byte ptr [rdx]
	movsxd r9, eax
	mov r11, rsi
	cmp r10d, 77
	je .L15328d
	cmp r10d, 87
	je .L153282
	cmp r10d, 80
	jne .L15328a
	vmovups xmm0, xmmword ptr [r8]
	add eax, 2
	vmovups xmmword ptr [rbp + 8*r9 - 112], xmm0
	jmp .L153294
.L153282:
	mov r11d, 3296329728
	jmp .L15328d
.L15328a:
	mov r11, r10
.L15328d:
	inc eax
	mov qword ptr [rbp + 8*r9 - 112], r11
.L153294:
	inc rdx
	jmp .L153251
.L153299:
	lea rax, [rbp - 144]
	mov edx, ecx
	lea rsi, [rbp - 112]
	mov rcx, rax
	vzeroupper
	call call_native_with_result
	add rsp, 144
	pop rbp
	ret
	.size call_native_with_format, . - call_native_with_format
.endif

// Calls a native with two vectors and a flag.
.ifndef FROM_C_call_two_point_native
	.section .text.call_two_point_native,"ax",@progbits
	.globl call_two_point_native
	.type call_two_point_native,@function
call_two_point_native:
	push rbp
	mov rbp, rsp
	sub rsp, 80
	vmovups xmm1, xmmword ptr [rsi]
	vmovups xmm0, xmmword ptr [rdi]
	lea rsi, [rbp - 80]
	movsxd rax, edx
	vmovaps xmmword ptr [rsi + 16], xmm1
	vmovaps xmmword ptr [rsi], xmm0
	mov qword ptr [rsi + 32], rax
	push 5
	pop rdx
	lea rcx, [rbp - 32]
	mov edi, NATIVE_SET_PED_INTO_VEHICLE
	call call_native_with_result
	add rsp, 80
	pop rbp
	ret
	.size call_two_point_native, . - call_two_point_native
.endif

// Calls a float native and returns the absolute value.
.ifndef FROM_C_get_native_abs_float
	.section .text.get_native_abs_float,"ax",@progbits
	.globl get_native_abs_float
	.type get_native_abs_float,@function
get_native_abs_float:
	push rbp
	mov rbp, rsp
	sub rsp, 16
	and qword ptr [rsp], 0
	mov rdx, rsi
	push 1
	pop rsi
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_with_arguments
	and eax, 2147483647
	vmovd xmm0, eax
	add rsp, 16
	pop rbp
	ret
	.size get_native_abs_float, . - get_native_abs_float
.endif

// Releases a stored handle and zeroes it.
.ifndef FROM_C_release_effect_handle
	.section .text.release_effect_handle,"ax",@progbits
	.globl release_effect_handle
	.type release_effect_handle,@function
release_effect_handle:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	mov edi, dword ptr [rdi]
	test edi, edi
	je .L160abc
	call does_blip_exist
	test eax, eax
	je .L160ab2
	mov rdi, rbx
	add rsp, 8
	pop rbx
	pop rbp
	jmp remove_blip_if_possible
.L160ab2:
	mov edi, dword ptr [rbx]
	call refresh_blip_on_map
	and dword ptr [rbx], 0
.L160abc:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size release_effect_handle, . - release_effect_handle
.endif

// Unsure: returns the existing effect handle or starts a new one with its settings.
.ifndef FROM_C_ensure_looped_effect
	.section .text.ensure_looped_effect,"ax",@progbits
	.globl ensure_looped_effect
	.type ensure_looped_effect,@function
ensure_looped_effect:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 72
	mov r14d, dword ptr [rdi]
	mov r13, r8
	mov r15, rdi
	mov dword ptr [rbp - 44], esi
	test r14d, r14d
	je .L160b60
	mov edi, r14d
	mov r12d, edx
	mov rbx, rcx
	call get_blip_entry
	mov rcx, rbx
	test rax, rax
	je .L160b60
	mov rbx, rax
	test r12d, r12d
	je .L160c1d
	mov edi, r14d
	mov rsi, rcx
	call set_blip_position
	jmp .L160c1d
.L160b60:
	and dword ptr [r15], 0
	mov eax, dword ptr [r13]
	test eax, eax
	jle .L160c1b
	mov esi, dword ptr [rip + looped_effect_retry_at]
	test esi, esi
	je .L160b88
	mov edx, dword ptr [rip + menu_frame_counter]
	cmp edx, esi
	js .L160c1b
.L160b88:
	mov r14d, dword ptr [rbp - 44]
	dec eax
	mov edi, 2731323842
	mov rsi, rcx
	mov dword ptr [r13], eax
	mov eax, 2889493035
	test r14d, r14d
	cmove edi, eax
	call add_blip_at_position
	test eax, eax
	je .L160c0c
	mov edi, eax
	mov r12d, eax
	call get_blip_entry
	test rax, rax
	je .L160c04
	and dword ptr [rip + looped_effect_retry_at], 0
	mov rbx, rax
	mov dword ptr [r15], r12d
	test r14d, r14d
	je .L160c1d
	mov eax, r12d
	lea rsi, [rbp - 80]
	vxorps xmm0, xmm0, xmm0
	lea rcx, [rbp - 112]
	mov qword ptr [rsi], rax
	mov qword ptr [rsi + 8], 2031478856
	and qword ptr [rsi + 16], 0
	vmovups ymmword ptr [rcx], ymm0
	push 3
	pop rdx
	mov edi, NATIVE_SET_BLIP_SPRITE
	vzeroupper
	call call_native_guarded
	jmp .L160c1d
.L160c04:
	mov edi, r12d
	call remove_blip
.L160c0c:
	mov eax, dword ptr [rip + menu_frame_counter]
	add eax, 30
	mov dword ptr [rip + looped_effect_retry_at], eax
.L160c1b:
	xor ebx, ebx
.L160c1d:
	mov rax, rbx
	add rsp, 72
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size ensure_looped_effect, . - ensure_looped_effect
.endif

// Calls the freeze native on an entity.
.ifndef FROM_C_set_entity_frozen_1642ec
	.section .text.set_entity_frozen_1642ec,"ax",@progbits
	.globl set_entity_frozen_1642ec
	.type set_entity_frozen_1642ec,@function
set_entity_frozen_1642ec:
	push rbp
	mov rbp, rsp
	sub rsp, 64
	vmovups xmm0, xmmword ptr [rdi]
	lea rax, [rbp - 64]
	mov ecx, esi
	vmovaps xmmword ptr [rax], xmm0
	mov qword ptr [rax + 16], rcx
	and qword ptr [rax + 24], 0
	vxorps xmm0, xmm0, xmm0
	lea rcx, [rbp - 32]
	vmovups ymmword ptr [rcx], ymm0
	push 4
	pop rdx
	mov edi, NATIVE_SET_ENTITY_COMPLETELY_DISABLE_COLLISION
	mov rsi, rax
	vzeroupper
	call call_native_guarded
	add rsp, 64
	pop rbp
	ret
	.size set_entity_frozen_1642ec, . - set_entity_frozen_1642ec
.endif

// Unsure: calls native f800dcff50a3ec2b with one value.
.ifndef FROM_C_call_one_argument_native
	.section .text.call_one_argument_native,"ax",@progbits
	.globl call_one_argument_native
	.type call_one_argument_native,@function
call_one_argument_native:
	push rbp
	mov rbp, rsp
	sub rsp, 48
	mov eax, edi
	lea rsi, [rbp - 8]
	vxorps xmm0, xmm0, xmm0
	lea rcx, [rbp - 48]
	mov qword ptr [rsi], rax
	vmovups ymmword ptr [rcx], ymm0
	push 1
	pop rdx
	mov edi, NATIVE_SET_VIEW_MODE_FIRST_PERSON
	vzeroupper
	call call_native_guarded
	add rsp, 48
	pop rbp
	ret
	.size call_one_argument_native, . - call_one_argument_native
.endif

// Invokes a given native with two arguments.
.ifndef FROM_C_call_native_with_two_values
	.section .text.call_native_with_two_values,"ax",@progbits
	.globl call_native_with_two_values
	.type call_native_with_two_values,@function
call_native_with_two_values:
	push rbp
	mov rbp, rsp
	sub rsp, 48
	mov eax, esi
	lea rsi, [rbp - 16]
	vxorps xmm0, xmm0, xmm0
	lea rcx, [rbp - 48]
	mov qword ptr [rsi], rax
	mov qword ptr [rsi + 8], rdx
	vmovups ymmword ptr [rcx], ymm0
	push 2
	pop rdx
	vzeroupper
	call call_native_guarded
	add rsp, 48
	pop rbp
	ret
	.size call_native_with_two_values, . - call_native_with_two_values
.endif

// Returns a native's yes or no, or -1 when the first check fails.
.ifndef FROM_C_get_native_tristate
	.section .text.get_native_tristate,"ax",@progbits
	.globl get_native_tristate
	.type get_native_tristate,@function
get_native_tristate:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	and qword ptr [rsp], 0
	mov ebx, edi
	push 1
	pop rsi
	mov edi, NATIVE_IS_PLAYER_CONTROL_ON
	mov rdx, rbx
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_with_arguments
	test al, 1
	jne .L1648d3
	push -1
	pop rax
	jmp .L1648f3
.L1648d3:
	and qword ptr [rsp], 0
	push 1
	pop rsi
	mov edi, NATIVE_GET_HAS_INTERACTION_BEEN_COMPLETED
	mov rdx, rbx
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_with_arguments
	and eax, 1
.L1648f3:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size get_native_tristate, . - get_native_tristate
.endif

// Unsure: creates an object through a 12 argument native at an entity and returns its handle.
.ifndef FROM_C_create_effect_on_entity
	.section .text.create_effect_on_entity,"ax",@progbits
	.globl create_effect_on_entity
	.type create_effect_on_entity,@function
create_effect_on_entity:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 104
	vmovdqu xmm0, xmmword ptr [rdi]
	mov r14, rdx
	vptest xmm0, xmm0
	je .L16499c
	xor ebx, ebx
	mov eax, 0
	test esi, esi
	je .L164944
	mov r15, rdi
	mov ecx, esi
	push 3
	pop rdx
	mov edi, NATIVE_GET_ENTITY_BONE_INDEX_BY_NAME
	mov rsi, r15
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	vmovdqu xmm0, xmmword ptr [r15]
.L164944:
	vmovaps ymm2, ymmword ptr [rip + natives_block_245060]
	mov ecx, 2944161191
	lea rsi, [rbp - 128]
	mov dword ptr [r14], eax
	vxorps xmm1, xmm1, xmm1
	mov qword ptr [rsi], rcx
	mov ecx, eax
	vmovups xmmword ptr [rsi + 8], xmm1
	vmovdqu xmmword ptr [rsi + 24], xmm0
	sar ecx, 31
	andn eax, ecx, eax
	vmovups ymmword ptr [rsi + 40], ymm2
	mov qword ptr [rsi + 72], rax
	vmovaps xmmword ptr [rsi + 80], xmm1
	push 12
	pop rdx
	mov edi, NATIVE_REGISTER_INTERACTION_GROUP
	vzeroupper
	call call_native_no_result_buffer
	lea ecx, [rax + 1]
	cmp ecx, 2
	cmovae ebx, eax
	jmp .L1649a2
.L16499c:
	and dword ptr [r14], 0
	xor ebx, ebx
.L1649a2:
	mov eax, ebx
	add rsp, 104
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size create_effect_on_entity, . - create_effect_on_entity
.endif

// Unsure: creates a handle by native, configures it, releases it and returns it.
.ifndef FROM_C_create_and_release_object
	.section .text.create_and_release_object,"ax",@progbits
	.globl create_and_release_object
	.type create_and_release_object,@function
create_and_release_object:
.if GAME_VERSION == 1002
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 16
	and qword ptr [rsp], 0
	mov r15, rcx
	mov r14d, edx
	xor r12d, r12d
	mov edx, edi
	mov ecx, esi
	push 2
	pop rsi
	mov edi, 113893760
	xor r8d, r8d
	xor r9d, r9d
	call call_native_with_arguments
	mov rbx, rax
	inc eax
	cmp eax, 2
	jb .L164a57
	mov eax, GAME_CODE_401050
	mov edi, GAME_EAB6F10
	call rax
	mov eax, 63406272
	mov edi, ebx
	mov rsi, r15
	call rax
	mov eax, GAME_CODE_401000
	mov edi, GAME_EAB6F10
	call rax
	mov r15d, ebx
	test r14d, r14d
	je .L164a37
	and qword ptr [rsp], 0
	mov ecx, r14d
	push 2
	pop rsi
	mov edi, 113894288
	mov rdx, r15
	xor r8d, r8d
	xor r9d, r9d
	call call_native_with_arguments
.L164a37:
	and qword ptr [rsp], 0
	push 1
	pop rsi
	mov edi, 113918496
	mov rdx, r15
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_with_arguments
	mov r12d, ebx
.L164a57:
	mov eax, r12d
	add rsp, 16
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
.else
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	and qword ptr [rsp], 0
	mov r15, rcx
	mov r14d, edx
	xor r12d, r12d
	mov edx, edi
	mov ecx, esi
	push 2
	pop rsi
	mov edi, 112958128
	xor r8d, r8d
	xor r9d, r9d
	call call_native_with_arguments
	mov rbx, rax
	inc eax
	cmp eax, 2
	jb .Lv3_164e4b
	mov eax, GAME_CODE_401050
	mov edi, GAME_EAB6F10
	call rax
	mov eax, 23075584
	mov edi, ebx
	call rax
	test rax, rax
	je .Lv3_164df9
	mov r12, rax
	mov rax, qword ptr [rax]
	mov esi, 3586897896
	mov rdi, r12
	call qword ptr [rax + 16]
	test al, al
	je .Lv3_164df9
	push 24
	pop rdi
	mov eax, 26633920
	call rax
	test rax, rax
	je .Lv3_164df9
	mov r13, rax
	push -1
	pop rdx
.Lv3_164dbd:
	inc edx
	cmp byte ptr [r15 + rdx], 0
	jne .Lv3_164dbd
	mov rdi, r13
	mov eax, 8699120
	mov rsi, r15
	mov qword ptr [r13], 173177872
	add rdi, 8
	call rax
	mov edi, 229913296
	call read_game_global_pointer
	mov ecx, 62092464
	mov rdi, rax
	mov rsi, r12
	mov rdx, r13
	call rcx
.Lv3_164df9:
	mov eax, GAME_CODE_401000
	mov edi, GAME_EAB6F10
	call rax
	mov r15d, ebx
	test r14d, r14d
	je .Lv3_164e2b
	and qword ptr [rsp], 0
	mov ecx, r14d
	push 2
	pop rsi
	mov edi, 112958592
	mov rdx, r15
	xor r8d, r8d
	xor r9d, r9d
	call call_native_with_arguments
.Lv3_164e2b:
	and qword ptr [rsp], 0
	push 1
	pop rsi
	mov edi, 112979856
	mov rdx, r15
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_with_arguments
	mov r12d, ebx
.Lv3_164e4b:
	mov eax, r12d
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.endif
	.size create_and_release_object, . - create_and_release_object
.endif

// Returns a native float only when between 0 and 1500.
.ifndef FROM_C_get_clamped_native_float
	.section .text.get_clamped_native_float,"ax",@progbits
	.globl get_clamped_native_float
	.type get_clamped_native_float,@function
get_clamped_native_float:
	push rbp
	mov rbp, rsp
	sub rsp, 16
	mov edx, dword ptr [rdi]
	mov ecx, dword ptr [rdi + 4]
	and qword ptr [rsp], 0
	push 2
	pop rsi
	mov edi, NATIVE_GET_APPROX_FLOOR_FOR_POINT
	xor r8d, r8d
	xor r9d, r9d
	call call_native_with_arguments
	vmovd xmm0, eax
	vcmpltss xmm1, xmm0, dword ptr [rip + int_24023c]
	vxorps xmm2, xmm2, xmm2
	vandps xmm1, xmm1, xmm0
	vcmpltss xmm0, xmm2, xmm0
	vandps xmm0, xmm0, xmm1
	add rsp, 16
	pop rbp
	ret
	.size get_clamped_native_float, . - get_clamped_native_float
.endif

// Checks that a positive particle effect handle still exists.
.ifndef FROM_C_does_particle_exist
	.section .text.does_particle_exist,"ax",@progbits
	.globl does_particle_exist
	.type does_particle_exist,@function
does_particle_exist:
	test edi, edi
	jle .L167302
	mov esi, edi
	mov edi, NATIVE_DOES_PARTICLE_FX_LOOPED_EXIST
	jmp call_native_one_argument
.L167302:
	xor eax, eax
	ret
	.size does_particle_exist, . - does_particle_exist
.endif

// Sets one float on a particle effect handle.
.ifndef FROM_C_set_particle_value
	.section .text.set_particle_value,"ax",@progbits
	.globl set_particle_value
	.type set_particle_value,@function
set_particle_value:
	push rbp
	mov rbp, rsp
	sub rsp, 48
	vmovd ecx, xmm0
	movsxd rax, edi
	vpxor xmm0, xmm0, xmm0
	mov qword ptr [rbp - 16], rax
	vmovdqu ymmword ptr [rbp - 48], ymm0
	mov qword ptr [rbp - 8], rcx
	test eax, eax
	jle .L167341
	lea rsi, [rbp - 16]
	push 2
	pop rdx
	lea rcx, [rbp - 48]
	mov edi, NATIVE_SET_PARTICLE_FX_LOOPED_SCALE
	vzeroupper
	call call_native_guarded
.L167341:
	add rsp, 48
	pop rbp
	vzeroupper
	ret
	.size set_particle_value, . - set_particle_value
.endif

// Calls a native with a handle and the value 1.
.ifndef FROM_C_set_particle_flag
	.section .text.set_particle_flag,"ax",@progbits
	.globl set_particle_flag
	.type set_particle_flag,@function
set_particle_flag:
	push rbp
	mov rbp, rsp
	sub rsp, 48
	mov eax, edi
	lea rsi, [rbp - 16]
	vxorps xmm0, xmm0, xmm0
	lea rcx, [rbp - 48]
	mov qword ptr [rsi], rax
	mov qword ptr [rsi + 8], 1
	vmovups ymmword ptr [rcx], ymm0
	push 2
	pop rdx
	mov edi, NATIVE_REMOVE_PARTICLE_FX
	vzeroupper
	call call_native_guarded
	add rsp, 48
	pop rbp
	ret
	.size set_particle_flag, . - set_particle_flag
.endif

// Checks an effect asset is loaded and requests or keeps it.
.ifndef FROM_C_request_particle_asset
	.section .text.request_particle_asset,"ax",@progbits
	.globl request_particle_asset
	.type request_particle_asset,@function
request_particle_asset:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov ebx, edi
	mov edi, NATIVE_HAS_NAMED_PTFX_ASSET_LOADED
	mov rsi, rbx
	call call_native_one_argument
	mov r14d, eax
	test eax, eax
	mov eax, NATIVE_REQUEST_NAMED_PTFX_ASSET
	mov edi, NATIVE_USE_PARTICLE_FX_ASSET
	mov rsi, rbx
	cmove rdi, rax
	call call_native_one_argument
	mov eax, r14d
	pop rbx
	pop r14
	pop rbp
	ret
	.size request_particle_asset, . - request_particle_asset
.endif

// Returns an entity's speed vector.
.ifndef FROM_C_get_entity_local_speed
	.section .text.get_entity_local_speed,"ax",@progbits
	.globl get_entity_local_speed
	.type get_entity_local_speed,@function
get_entity_local_speed:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 64
	vmovups xmm0, xmmword ptr [rdi]
	lea rax, [rbp - 48]
	lea r14, [rbp - 80]
	mov rbx, rsi
	vmovaps xmmword ptr [rax], xmm0
	and qword ptr [rax + 16], 0
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [r14], ymm0
	push 3
	pop rdx
	mov edi, NATIVE_GET_ENTITY_SPEED_VECTOR
	mov rsi, rax
	mov rcx, r14
	vzeroupper
	call call_native_guarded
	mov eax, dword ptr [r14 + 8]
	mov dword ptr [rbx + 8], eax
	mov rax, qword ptr [r14]
	mov qword ptr [rbx], rax
	add rsp, 64
	pop rbx
	pop r14
	pop rbp
	ret
	.size get_entity_local_speed, . - get_entity_local_speed
.endif

// Disables collision handling and attaches one entity to another at an offset.
.ifndef FROM_C_attach_entity_to_entity
	.section .text.attach_entity_to_entity,"ax",@progbits
	.globl attach_entity_to_entity
	.type attach_entity_to_entity,@function
attach_entity_to_entity:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 144
	vmovups xmm0, xmmword ptr [rdi]
	vmovups xmm1, xmmword ptr [rsi]
	mov rax, rdi
	movsxd rdx, edx
	vmovaps xmmword ptr [rbp - 112], xmm1
	vmovaps xmmword ptr [rbp - 128], xmm0
	mov qword ptr [rbp - 96], rdx
	push 40
	pop rdx
.L16adcd:
	and qword ptr [rbp + rdx - 128], 0
	add rdx, 8
	cmp rdx, 112
	jne .L16adcd
	vxorps xmm0, xmm0, xmm0
	lea rbx, [rbp - 160]
	lea r14, [rbp - 128]
	vmovups ymmword ptr [rbx], ymm0
	vmovss xmm0, dword ptr [rcx + 8]
	vmovsd xmm1, qword ptr [rcx]
	vmovsd qword ptr [r14 + 40], xmm1
	vmovss dword ptr [r14 + 48], xmm0
	and dword ptr [r14 + 52], 0
	vmovss xmm0, dword ptr [rcx + 20]
	vmovsd xmm1, qword ptr [rcx + 12]
	vmovsd qword ptr [r14 + 56], xmm1
	vmovss dword ptr [r14 + 64], xmm0
	and dword ptr [r14 + 68], 0
	push 1
	pop r8
	mov qword ptr [r14 + 72], r8
	mov qword ptr [r14 + 96], r8
	mov qword ptr [r14 + 104], 2
	push 5
	pop rdx
	mov edi, NATIVE_SET_ENTITY_COLLISION
	mov rsi, rax
	xor ecx, ecx
	xor r9d, r9d
	vzeroupper
	call call_native_int
	push 14
	pop rdx
	mov edi, NATIVE_ATTACH_ENTITY_TO_ENTITY
	mov rsi, r14
	mov rcx, rbx
	call call_native_guarded
	add rsp, 144
	pop rbx
	pop r14
	pop rbp
	ret
	.size attach_entity_to_entity, . - attach_entity_to_entity
.endif

// Unsure: calls two natives linking an entity with a fixed hash.
.ifndef FROM_C_apply_hashed_setting_to_entity
	.section .text.apply_hashed_setting_to_entity,"ax",@progbits
	.globl apply_hashed_setting_to_entity
	.type apply_hashed_setting_to_entity,@function
apply_hashed_setting_to_entity:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 72
	vmovups xmm0, xmmword ptr [rsi]
	mov rbx, rsi
	lea rsi, [rbp - 80]
	vmovaps xmmword ptr [rsi], xmm0
	movsxd rax, dword ptr [rip + natives_int_2c90c0]
	mov qword ptr [rsi + 16], rax
	mov eax, edx
	mov qword ptr [rsi + 24], rax
	vmovups xmm0, xmmword ptr [rdi]
	vmovaps xmmword ptr [rsi + 32], xmm0
	mov qword ptr [rsi + 48], 1
	mov qword ptr [rsi + 56], 1285486694
	push 8
	pop rdx
	mov edi, NATIVE_APPLY_DAMAGE_TO_PED
	call call_native_no_result_buffer
	push 2
	pop rdx
	mov edi, NATIVE_GET_ENTITY_HEALTH
	mov rsi, rbx
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_int
	add rsp, 72
	pop rbx
	pop rbp
	ret
	.size apply_hashed_setting_to_entity, . - apply_hashed_setting_to_entity
.endif

// Starts a particle effect at a position.
.ifndef FROM_C_play_effect_at_position
	.section .text.play_effect_at_position,"ax",@progbits
	.globl play_effect_at_position
	.type play_effect_at_position,@function
play_effect_at_position:
	vmovaps xmm3, xmm2
	vmovaps xmm2, xmm1
	vxorps xmm1, xmm1, xmm1
	.byte 0xe9,0x00,0x00,0x00,0x00
	.size play_effect_at_position, . - play_effect_at_position
.endif

// Loads the effect asset and starts the effect at a position.
.ifndef FROM_C_start_effect_when_loaded
	.section .text.start_effect_when_loaded,"ax",@progbits
	.globl start_effect_when_loaded
	.type start_effect_when_loaded,@function
start_effect_when_loaded:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 112
	and qword ptr [rbp - 48], 0
	vmovss dword ptr [rbp - 28], xmm2
	vmovss dword ptr [rbp - 24], xmm1
	vmovss dword ptr [rbp - 20], xmm0
	vxorps xmm0, xmm0, xmm0
	mov eax, esi
	mov r14d, edi
	mov edi, NATIVE_HAS_NAMED_PTFX_ASSET_LOADED
	mov rbx, rdx
	vmovups ymmword ptr [rbp - 80], ymm0
	mov qword ptr [rbp - 128], rax
	vmovd eax, xmm3
	mov rsi, r14
	mov qword ptr [rbp - 88], rax
	vzeroupper
	call call_native_one_argument
	test eax, eax
	je .L16b38d
	mov edi, NATIVE_USE_PARTICLE_FX_ASSET
	mov rsi, r14
	call call_native_one_argument
	vmovsd xmm1, qword ptr [rbx]
	lea rsi, [rbp - 128]
	vmovss xmm0, dword ptr [rbx + 8]
	vmovss xmm2, dword ptr [rbp - 24]
	vmovsd qword ptr [rsi + 8], xmm1
	vmovss xmm1, dword ptr [rbp - 20]
	vmovss dword ptr [rsi + 16], xmm0
	and dword ptr [rsi + 20], 0
	vmovss dword ptr [rsi + 24], xmm1
	vmovss xmm1, dword ptr [rbp - 28]
	vmovss dword ptr [rsi + 28], xmm2
	vmovss dword ptr [rsi + 32], xmm1
	and dword ptr [rsi + 36], 0
	push 11
	pop rdx
	mov edi, NATIVE_TRIGGER_PARTICLE_FX_NON_LOOPED_AT_COORD
	call call_native_no_result_buffer
	jmp .L16b399
.L16b38d:
	test dword ptr [rip + menu_frame_counter], 15
	je .L16b3a2
.L16b399:
	add rsp, 112
	pop rbx
	pop r14
	pop rbp
	ret
.L16b3a2:
	mov edi, NATIVE_REQUEST_NAMED_PTFX_ASSET
	mov rsi, r14
	add rsp, 112
	pop rbx
	pop r14
	pop rbp
	jmp call_native_one_argument
	.size start_effect_when_loaded, . - start_effect_when_loaded
.endif

// Calls a native with a position and returns two result values.
.ifndef FROM_C_get_native_screen_point
	.section .text.get_native_screen_point,"ax",@progbits
	.globl get_native_screen_point
	.type get_native_screen_point,@function
get_native_screen_point:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 40
	vmovups ymm3, ymmword ptr [rip + natives_block_225380]
	lea rsi, [rbp - 48]
	and qword ptr [rip + native_screen_point], 0
	mov rbx, rdi
	vmovups ymmword ptr [rsi], ymm3
	vmovss dword ptr [rsi], xmm0
	vmovss dword ptr [rsi + 4], xmm1
	vmovss dword ptr [rsi + 8], xmm2
	and dword ptr [rsi + 12], 0
	push 4
	pop rdx
	mov edi, NATIVE_GET_STREET_NAME_AT_COORD
	vzeroupper
	call call_native_no_result_buffer
	mov eax, dword ptr [rip + native_screen_point]
	mov dword ptr [rbx], eax
	mov eax, dword ptr [rip + natives_data_2f47dc]
	mov dword ptr [rbx + 4], eax
	add rsp, 40
	pop rbx
	pop rbp
	ret
	.size get_native_screen_point, . - get_native_screen_point
.endif

// Calls a native with an entity and two values.
.ifndef FROM_C_call_ped_flag_native
	.section .text.call_ped_flag_native,"ax",@progbits
	.globl call_ped_flag_native
	.type call_ped_flag_native,@function
call_ped_flag_native:
	push rbp
	mov rbp, rsp
	sub rsp, 32
	vmovups xmm0, xmmword ptr [rdi]
	lea rax, [rbp - 32]
	mov ecx, esi
	vmovaps xmmword ptr [rax], xmm0
	mov qword ptr [rax + 16], rcx
	mov ecx, edx
	mov qword ptr [rax + 24], rcx
	push 4
	pop rdx
	mov edi, NATIVE_SET_PED_MODE_TYPE
	mov rsi, rax
	call call_native_no_result_buffer
	add rsp, 32
	pop rbp
	ret
	.size call_ped_flag_native, . - call_ped_flag_native
.endif

// Calls a native with an entity and a hash.
.ifndef FROM_C_call_ped_hash_native
	.section .text.call_ped_hash_native,"ax",@progbits
	.globl call_ped_hash_native
	.type call_ped_hash_native,@function
call_ped_hash_native:
	push rbp
	mov rbp, rsp
	sub rsp, 48
	vmovups xmm0, xmmword ptr [rdi]
	lea rax, [rbp - 48]
	mov ecx, esi
	vmovaps xmmword ptr [rax], xmm0
	vxorps xmm0, xmm0, xmm0
	mov qword ptr [rax + 16], rcx
	vmovups xmmword ptr [rax + 24], xmm0
	and qword ptr [rax + 40], 0
	push 6
	pop rdx
	mov edi, NATIVE_FORCE_PED_MOTION_STATE
	mov rsi, rax
	call call_native_no_result_buffer
	add rsp, 48
	pop rbp
	ret
	.size call_ped_hash_native, . - call_ped_hash_native
.endif

// Unsure: asks a native for the index of a bone id on the entity.
.ifndef FROM_C_get_entity_bone_index
	.section .text.get_entity_bone_index,"ax",@progbits
	.globl get_entity_bone_index
	.type get_entity_bone_index,@function
get_entity_bone_index:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 56
	vmovups xmm0, xmmword ptr [rdi]
	lea rax, [rbp - 32]
	mov ecx, esi
	lea rbx, [rbp - 64]
	vmovaps xmmword ptr [rax], xmm0
	vxorps xmm0, xmm0, xmm0
	mov qword ptr [rax + 16], rcx
	vmovups ymmword ptr [rbx], ymm0
	push 3
	pop rdx
	mov edi, NATIVE_GET_ENTITY_BONE_INDEX_BY_NAME
	mov rsi, rax
	mov rcx, rbx
	vzeroupper
	call call_native_guarded
	mov eax, dword ptr [rbx]
	add rsp, 56
	pop rbx
	pop rbp
	ret
	.size get_entity_bone_index, . - get_entity_bone_index
.endif

// Unsure: calls one of two natives with a hash from a table and returns the float result.
.ifndef FROM_C_read_stat_value_native
	.section .text.read_stat_value_native,"ax",@progbits
	.globl read_stat_value_native
	.type read_stat_value_native,@function
read_stat_value_native:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 56
	mov eax, edi
	lea rcx, [rip + natives_data_243368]
	xor edx, edx
	test esi, esi
	lea rbx, [rbp - 64]
	mov edi, NATIVE_SET_PERSCHAR_DIRT_INTENSITY
	mov ecx, dword ptr [rcx + 4*rax]
	lea rax, [rbp - 32]
	setne dl
	mov rsi, rax
	mov qword ptr [rax], rcx
	vmovd ecx, xmm0
	vpxor xmm0, xmm0, xmm0
	vmovdqu ymmword ptr [rbx], ymm0
	mov qword ptr [rax + 8], rcx
	mov ecx, NATIVE_GET_PLAYER_PERSCHAR_DIRT_INTENSITY
	cmove rdi, rcx
	inc edx
	mov rcx, rbx
	vzeroupper
	call call_native_guarded
	vmovss xmm0, dword ptr [rbx]
	add rsp, 56
	pop rbx
	pop rbp
	ret
	.size read_stat_value_native, . - read_stat_value_native
.endif

// Calls a route native and copies back the returned position.
.ifndef FROM_C_call_route_native
	.section .text.call_route_native,"ax",@progbits
	.globl call_route_native
	.type call_route_native,@function
call_route_native:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 56
	lea rax, [rbp - 12]
	mov rbx, rcx
	vxorps xmm0, xmm0, xmm0
	lea rcx, [rbp - 32]
	mov dword ptr [rax], edx
	movsxd rdx, esi
	lea rsi, [rbp - 64]
	vmovaps xmmword ptr [rcx], xmm0
	mov qword ptr [rsi], rdx
	mov qword ptr [rsi + 8], rax
	xor eax, eax
	test rbx, rbx
	mov qword ptr [rsi + 16], rcx
	setne al
	lea edx, [rax + rax + 1]
	call call_native_no_result_buffer
	test rbx, rbx
	je .L1975b7
	mov ecx, dword ptr [rbp - 24]
	mov dword ptr [rbx + 8], ecx
	mov rcx, qword ptr [rbp - 32]
	mov qword ptr [rbx], rcx
.L1975b7:
	add rsp, 56
	pop rbx
	pop rbp
	ret
	.size call_route_native, . - call_route_native
.endif

// Calls a one argument native for an entity.
.ifndef FROM_C_call_entity_query_native
	.section .text.call_entity_query_native,"ax",@progbits
	.globl call_entity_query_native
	.type call_entity_query_native,@function
call_entity_query_native:
	push 2
	pop rdx
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	jmp call_native_int
	.size call_entity_query_native, . - call_entity_query_native
.endif

// Unsure: calls a native with a position and returns its bit.
.ifndef FROM_C_query_position_native_bool
	.section .text.query_position_native_bool,"ax",@progbits
	.globl query_position_native_bool
	.type query_position_native_bool,@function
query_position_native_bool:
	push rbp
	mov rbp, rsp
	sub rsp, 16
	vmovups xmm0, xmmword ptr [rsi]
	lea r8, [rbp - 16]
	mov rcx, rdx
	mov rax, rdi
	vmovaps xmmword ptr [r8], xmm0
	push 4
	pop rdx
	mov edi, NATIVE_GET_AMMO_IN_CLIP_BY_INVENTORY_UID
	mov rsi, rax
	xor r9d, r9d
	call call_native_int
	and eax, 1
	add rsp, 16
	pop rbp
	ret
	.size query_position_native_bool, . - query_position_native_bool
.endif

// Unsure: fetches the point at an index if it is below the count.
.ifndef FROM_C_get_indexed_native_point
	.section .text.get_indexed_native_point,"ax",@progbits
	.globl get_indexed_native_point
	.type get_indexed_native_point,@function
get_indexed_native_point:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 24
	vmovups xmm0, xmmword ptr [rsi]
	xor r14d, r14d
	vmovaps xmmword ptr [rbp - 48], xmm0
	test ecx, ecx
	js .L1a04e0
	mov esi, edx
	mov r15d, ecx
	mov rbx, rdi
	call get_native_point_count
	cmp eax, r15d
	jl .L1a04e0
	mov r8d, r15d
	push 4
	pop rdx
	lea rcx, [rbp - 48]
	mov edi, NATIVE_SET_AMMO_IN_CLIP
	mov rsi, rbx
	xor r9d, r9d
	call call_native_int
	mov r14, rax
	and r14d, 1
.L1a04e0:
	mov eax, r14d
	add rsp, 24
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size get_indexed_native_point, . - get_indexed_native_point
.endif

// Unsure: returns a count from a native for an object and id.
.ifndef FROM_C_get_native_point_count
	.section .text.get_native_point_count,"ax",@progbits
	.globl get_native_point_count
	.type get_native_point_count,@function
get_native_point_count:
	mov rax, rdi
	mov ecx, esi
	push 3
	pop rdx
	mov edi, NATIVE_GET_PED_AMMO_BY_TYPE
	mov rsi, rax
	xor r8d, r8d
	xor r9d, r9d
	jmp call_native_int
	.size get_native_point_count, . - get_native_point_count
.endif

// Calls a native with a position and one float.
.ifndef FROM_C_call_point_value_native
	.section .text.call_point_value_native,"ax",@progbits
	.globl call_point_value_native
	.type call_point_value_native,@function
call_point_value_native:
	push rbp
	mov rbp, rsp
	sub rsp, 32
	vmovd ecx, xmm0
	lea rax, [rbp - 32]
	mov qword ptr [rax + 16], rcx
	vmovss xmm0, dword ptr [rsi + 8]
	vmovsd xmm1, qword ptr [rsi]
	vmovsd qword ptr [rax], xmm1
	vmovss dword ptr [rax + 8], xmm0
	and dword ptr [rax + 12], 0
	push 3
	pop rdx
	mov rsi, rax
	call call_native_no_result_buffer
	add rsp, 32
	pop rbp
	ret
	.size call_point_value_native, . - call_point_value_native
.endif

// Returns the smaller result of two natives.
.ifndef FROM_C_get_min_of_native_counts
	.section .text.get_min_of_native_counts,"ax",@progbits
	.globl get_min_of_native_counts
	.type get_min_of_native_counts,@function
get_min_of_native_counts:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov rbx, rdi
	mov edi, NATIVE_GET_VEHICLE_BODY_HEALTH
	mov rsi, rbx
	call read_health_as_byte
	mov edi, NATIVE_GET_VEHICLE_ENGINE_HEALTH
	mov rsi, rbx
	mov r14d, eax
	call read_health_as_byte
	movzx ecx, r14b
	movzx eax, al
	cmp cl, al
	cmovb eax, ecx
	movzx eax, al
	pop rbx
	pop r14
	pop rbp
	ret
	.size get_min_of_native_counts, . - get_min_of_native_counts
.endif

// Returns the frame time, falling back to one thirtieth when implausible.
.ifndef FROM_C_get_frame_time_seconds
	.section .text.get_frame_time_seconds,"ax",@progbits
	.globl get_frame_time_seconds
	.type get_frame_time_seconds,@function
get_frame_time_seconds:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 40
	lea rbx, [rbp - 48]
	vxorps xmm0, xmm0, xmm0
	mov edi, NATIVE_GET_FRAME_TIME
	xor esi, esi
	xor edx, edx
	mov rcx, rbx
	vmovups ymmword ptr [rbx], ymm0
	vzeroupper
	call call_native_guarded
	vmovss xmm0, dword ptr [rbx]
	vmovss xmm2, dword ptr [rip + int_240460]
	vxorps xmm3, xmm3, xmm3
	vcmpless xmm1, xmm0, dword ptr [rip + int_240764]
	vblendvps xmm1, xmm2, xmm0, xmm1
	vcmpltss xmm0, xmm3, xmm0
	vblendvps xmm0, xmm2, xmm1, xmm0
	add rsp, 40
	pop rbx
	pop rbp
	ret
	.size get_frame_time_seconds, . - get_frame_time_seconds
.endif

// Unsure: resolves a handle and calls one native for it.
.ifndef FROM_C_apply_native_to_entity
	.section .text.apply_native_to_entity,"ax",@progbits
	.globl apply_native_to_entity
	.type apply_native_to_entity,@function
apply_native_to_entity:
	push rbp
	mov rbp, rsp
	sub rsp, 64
	vmovups xmm0, xmmword ptr [rdi]
	vmovaps xmmword ptr [rbp - 32], xmm0
	vxorps xmm0, xmm0, xmm0
	mov qword ptr [rbp - 16], 1
	vmovups ymmword ptr [rbp - 64], ymm0
	vzeroupper
	call get_entity_from_handle
	test rax, rax
	je .L1be73d
	lea rsi, [rbp - 32]
	push 3
	pop rdx
	lea rcx, [rbp - 64]
	mov edi, NATIVE_SET_VEHICLE_GRAVITY
	call call_native_guarded
.L1be73d:
	add rsp, 64
	pop rbp
	ret
	.size apply_native_to_entity, . - apply_native_to_entity
.endif
