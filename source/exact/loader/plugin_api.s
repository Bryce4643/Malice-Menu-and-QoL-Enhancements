// The exact code of loader/plugin_api.c, function by function. Assembled, it is byte for byte what the original has.
	.include "loader/names.inc"
	.intel_syntax noprefix

// Removes unsafe Luau globals and registers the menu's script functions.
.ifndef FROM_C_setup_plugin_environment
	.section .text.setup_plugin_environment,"ax",@progbits
	.globl setup_plugin_environment
	.type setup_plugin_environment,@function
setup_plugin_environment:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov rbx, rdi
	.byte 0x67,0xe8,0x59,0x13,0x7b,0x00
	mov r15, qword ptr [rax]
	mov rdi, rbx
	.byte 0x67,0xe8,0x5d,0x82,0x7b,0x00
	lea r14, [rip + library_894420]
	mov rdi, rbx
	call r14
	lea r13, [rip + library_895980]
	lea rdx, [rip + aOs]
	mov rdi, rbx
	mov esi, 4294957294
	call r13
	mov rdi, rbx
	call r14
	lea rdx, [rip + aDebug]
	mov rdi, rbx
	mov esi, 4294957294
	call r13
	mov rdi, rbx
	call r14
	lea rdx, [rip + aCoroutine]
	mov rdi, rbx
	mov esi, 4294957294
	call r13
	mov rdi, rbx
	call r14
	lea rdx, [rip + aPcall]
	mov rdi, rbx
	mov esi, 4294957294
	call r13
	mov rdi, rbx
	call r14
	lea rdx, [rip + aXpcall]
	mov rdi, rbx
	mov esi, 4294957294
	call r13
	mov rdi, rbx
	call r14
	lea rdx, [rip + aGetfenv]
	mov rdi, rbx
	mov esi, 4294957294
	call r13
	mov rdi, rbx
	call r14
	lea rdx, [rip + aSetfenv]
	mov rdi, rbx
	mov esi, 4294957294
	call r13
	mov rdi, rbx
	call r14
	lea rdx, [rip + aNewproxy]
	mov rdi, rbx
	mov esi, 4294957294
	call r13
	mov rsi, qword ptr [r15 + 8]
	mov qword ptr [rbp - 48], r15
	cmp dword ptr [rsi + 524], 0
	je .Le5d46
	lea r14, [rip + aPrint]
	lea rsi, [rip + lua_print]
	mov rdi, rbx
	xor ecx, ecx
	xor r8d, r8d
	mov rdx, r14
	.byte 0x67,0xe8,0xcf,0xed,0x7a,0x00
	jmp .Le602b
.Le5d46:
	mov rdi, rbx
	.byte 0x67,0xe8,0xa1,0xeb,0x7a,0x00
	lea rdx, [rip + aScriptName]
	mov rdi, rbx
	mov esi, 4294957294
	call r13
	lea r12, [rip + library_894b10]
	lea r14, [rip + aRequire]
	lea rsi, [rip + lua_require]
	mov rdi, rbx
	xor ecx, ecx
	xor r8d, r8d
	mov rdx, r14
	call r12
	mov rdi, rbx
	mov esi, 4294957294
	mov rdx, r14
	call r13
	lea r14, [rip + aLog_3]
	lea rsi, [rip + lua_print]
	mov rdi, rbx
	xor ecx, ecx
	xor r8d, r8d
	mov rdx, r14
	call r12
	mov rdi, rbx
	mov esi, 4294957294
	mov rdx, r14
	call r13
	lea r14, [rip + library_894b10]
	lea r12, [rip + aPrint]
	mov rdi, rbx
	lea rsi, [rip + lua_print]
	xor ecx, ecx
	xor r8d, r8d
	mov rdx, r12
	call r14
	mov rdi, rbx
	mov esi, 4294957294
	mov rdx, r12
	call r13
	lea r12, [rip + aToast]
	lea rsi, [rip + lua_toast]
	mov rdi, rbx
	xor ecx, ecx
	xor r8d, r8d
	mov rdx, r12
	call r14
	mov rdi, rbx
	mov esi, 4294957294
	mov rdx, r12
	call r13
	lea r12, [rip + aWait]
	lea rsi, [rip + lua_wait]
	mov rdi, rbx
	xor ecx, ecx
	xor r8d, r8d
	mov rdx, r12
	call r14
	mov rdi, rbx
	mov esi, 4294957294
	mov rdx, r12
	call r13
	lea r15, [rip + aWait_0]
	mov rdi, rbx
	lea rsi, [rip + lua_wait]
	xor ecx, ecx
	xor r8d, r8d
	mov rdx, r15
	call r14
	mov rdi, rbx
	mov esi, 4294957294
	mov rdx, r15
	call r13
	lea r15, [rip + aNow]
	lea rsi, [rip + lua_now]
	mov rdi, rbx
	xor ecx, ecx
	xor r8d, r8d
	mov rdx, r15
	call r14
	mov rdi, rbx
	mov esi, 4294957294
	mov rdx, r15
	call r13
	lea r15, [rip + aPlayerPos]
	lea rsi, [rip + lua_get_player_position]
	mov rdi, rbx
	xor ecx, ecx
	xor r8d, r8d
	mov rdx, r15
	call r14
	mov rdi, rbx
	mov esi, 4294957294
	mov rdx, r15
	call r13
	lea r15, [rip + aPlayerHealth]
	lea rsi, [rip + lua_get_player_ped]
	mov rdi, rbx
	xor ecx, ecx
	xor r8d, r8d
	mov rdx, r15
	call r14
	mov rdi, rbx
	mov esi, 4294957294
	mov rdx, r15
	call r13
	lea r15, [rip + aPlayerSpeed]
	lea rsi, [rip + lua_get_player_heading]
	mov rdi, rbx
	xor ecx, ecx
	xor r8d, r8d
	mov rdx, r15
	call r14
	mov rdi, rbx
	mov esi, 4294957294
	mov rdx, r15
	call r13
	lea r15, [rip + aClockHour]
	lea rsi, [rip + lua_get_player_vehicle]
	mov rdi, rbx
	xor ecx, ecx
	xor r8d, r8d
	mov rdx, r15
	call r14
	mov rdi, rbx
	mov esi, 4294957294
	mov rdx, r15
	call r13
	mov rdi, rbx
	xor esi, esi
	xor edx, edx
	.byte 0x67,0xe8,0xe6,0xf4,0x7a,0x00
	lea r15, [rip + aOnTick]
	lea rsi, [rip + lua_add_tick_handler]
	mov rdi, rbx
	xor ecx, ecx
	xor r8d, r8d
	mov rdx, r15
	call r14
	mov rdx, r15
	mov r15, qword ptr [rbp - 48]
	mov rdi, rbx
	mov esi, 4294967294
	call r13
	mov rdi, rbx
	lea rsi, [rip + lua_wait]
	mov rdx, r12
	xor ecx, ecx
	xor r8d, r8d
	call r14
	mov rdi, rbx
	mov esi, 4294967294
	mov rdx, r12
	call r13
	lea r12, [rip + aLog_3]
	mov rdi, rbx
	lea rsi, [rip + lua_print]
	xor ecx, ecx
	xor r8d, r8d
	mov rdx, r12
	call r14
	mov rdi, rbx
	mov esi, 4294967294
	mov rdx, r12
	call r13
	mov rdi, rbx
	xor esi, esi
	xor edx, edx
	.byte 0x67,0xe8,0x5e,0xf4,0x7a,0x00
	lea r14, [rip + aAvailable]
	lea rsi, [rip + lua_return_false]
	mov rdi, rbx
	xor ecx, ecx
	xor r8d, r8d
	mov rdx, r14
	.byte 0x67,0xe8,0x1f,0xeb,0x7a,0x00
	mov rdi, rbx
	mov esi, 4294967294
	mov rdx, r14
	call r13
	mov rdi, rbx
	mov esi, 4294967295
	mov edx, 1
	.byte 0x67,0xe8,0x1e,0xf5,0x7a,0x00
	lea rdx, [rip + aNative]
	mov rdi, rbx
	mov esi, 4294967294
	call r13
	lea r14, [rip + aVise_0]
.Le602b:
	mov rdi, rbx
	mov esi, 4294957294
	mov rdx, r14
	.byte 0x67,0xe8,0x44,0xf9,0x7a,0x00
	mov rdi, rbx
	.byte 0x67,0xe8,0x2b,0x7f,0x7b,0x00
	mov rdi, rbx
	.byte 0x67,0xe8,0x12,0xd5,0x7a,0x00
	mov rdi, rbx
	mov esi, 4294967295
	mov r14, rax
	.byte 0x67,0xe8,0x21,0x0e,0x7b,0x00
	mov rdi, r14
	.byte 0x67,0xe8,0x78,0x80,0x7b,0x00
	mov rsi, qword ptr [r15 + 8]
	cmp dword ptr [rsi + 524], 0
	je .Le6312
	lea r13, [rip + library_894b10]
	mov r12, r15
	lea r15, [rip + aSdkFrame]
	lea rsi, [rip + lua_get_game_snapshot]
	mov rdi, r14
	xor ecx, ecx
	xor r8d, r8d
	mov rdx, r15
	call r13
	mov rdi, r14
	mov esi, 4294957294
	mov rdx, r15
	.byte 0x67,0xe8,0xd0,0xf8,0x7a,0x00
	lea r15, [rip + aSdkDraw]
	lea rsi, [rip + lua_draw_hud]
	mov rdi, r14
	xor ecx, ecx
	xor r8d, r8d
	mov rdx, r15
	call r13
	mov rdi, r14
	mov esi, 4294957294
	mov rdx, r15
	.byte 0x67,0xe8,0xa3,0xf8,0x7a,0x00
	lea r15, [rip + aSdkOnStop]
	lea rsi, [rip + lua_set_stop_callback]
	mov rdi, r14
	xor ecx, ecx
	xor r8d, r8d
	mov rdx, r15
	call r13
	mov rdi, r14
	mov esi, 4294957294
	mov rdx, r15
	.byte 0x67,0xe8,0x76,0xf8,0x7a,0x00
	mov rax, qword ptr [r12 + 8]
	mov r12, r13
	lea r13, [rip + library_895980]
	cmp dword ptr [rax + 524], 2
	jne .Le62b6
	cmp qword ptr [rax + 25024], 0
	je .Le6184
	lea r15, [rip + aSdkStore]
	lea rsi, [rip + lua_access_plugin_store]
	mov rdi, r14
	xor ecx, ecx
	xor r8d, r8d
	mov rdx, r15
	call r12
	mov rdi, r14
	mov esi, 4294957294
	mov rdx, r15
	call r13
	lea r15, [rip + aSdkStringSize]
	lea rsi, [rip + lua_get_json_string_size]
	mov rdi, r14
	xor ecx, ecx
	xor r8d, r8d
	mov rdx, r15
	call r12
	mov rdi, r14
	mov esi, 4294957294
	mov rdx, r15
	call r13
.Le6184:
	lea r15, [rip + aSdkSubmit]
	lea rsi, [rip + lua_request_game_action]
	mov rdi, r14
	xor ecx, ecx
	xor r8d, r8d
	mov rdx, r15
	call r12
	mov rdi, r14
	mov esi, 4294957294
	mov rdx, r15
	call r13
	lea r15, [rip + aSdkPoll]
	lea rsi, [rip + lua_poll_action]
	mov rdi, r14
	xor ecx, ecx
	xor r8d, r8d
	mov rdx, r15
	call r12
	mov rdi, r14
	mov esi, 4294957294
	mov rdx, r15
	call r13
	lea r15, [rip + aSdkCancel]
	lea rsi, [rip + lua_release_action]
	mov rdi, r14
	xor ecx, ecx
	xor r8d, r8d
	mov rdx, r15
	call r12
	mov rdi, r14
	mov esi, 4294957294
	mov rdx, r15
	call r13
	lea r15, [rip + aSdkRelease]
	lea rsi, [rip + lua_cancel_action]
	mov rdi, r14
	xor ecx, ecx
	xor r8d, r8d
	mov rdx, r15
	call r12
	mov rdi, r14
	mov esi, 4294957294
	mov rdx, r15
	call r13
	mov rax, qword ptr [rbp - 48]
	mov rax, qword ptr [rax + 8]
	mov eax, dword ptr [rax + 24860]
	test eax, 65536
	je .Le627f
	lea r15, [rip + aSdkFocus]
	lea rsi, [rip + lua_control_input_focus]
	mov rdi, r14
	xor ecx, ecx
	xor r8d, r8d
	mov rdx, r15
	.byte 0x67,0xe8,0xb0,0xe8,0x7a,0x00
	mov rdi, r14
	mov esi, 4294957294
	mov rdx, r15
	.byte 0x67,0xe8,0x0f,0xf7,0x7a,0x00
	mov rax, qword ptr [rbp - 48]
	mov rax, qword ptr [rax + 8]
	mov eax, dword ptr [rax + 24860]
.Le627f:
	test eax, 4096
	je .Le62b6
	lea r15, [rip + aSdkMap]
	lea rsi, [rip + lua_manage_map_marker]
	mov rdi, r14
	xor ecx, ecx
	xor r8d, r8d
	mov rdx, r15
	.byte 0x67,0xe8,0x6b,0xe8,0x7a,0x00
	mov rdi, r14
	mov esi, 4294957294
	mov rdx, r15
	.byte 0x67,0xe8,0xca,0xf6,0x7a,0x00
.Le62b6:
	lea r15, [rip + aWait]
	lea rsi, [rip + lua_wait]
	mov rdi, r14
	xor ecx, ecx
	xor r8d, r8d
	mov rdx, r15
	call r12
	mov rdi, r14
	mov esi, 4294957294
	mov rdx, r15
	call r13
	lea r15, [rip + aNow]
	lea rsi, [rip + lua_now]
	mov rdi, r14
	xor ecx, ecx
	xor r8d, r8d
	mov rdx, r15
	call r12
	mov rdi, r14
	mov esi, 4294957294
	mov rdx, r15
	call r13
	mov r15, qword ptr [rbp - 48]
	mov rsi, qword ptr [r15 + 8]
.Le6312:
	mov qword ptr [r15 + 16], r14
	mov dword ptr [r15 + 232], 1
	mov rdi, r14
	xor r8d, r8d
	mov rcx, qword ptr [r15 + 280]
	mov rdx, qword ptr [r15 + 288]
	.byte 0x67,0xe8,0x05,0xa8,0x7d,0x00
	test eax, eax
	jne .Le6350
	xor eax, eax
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.Le6350:
	mov rdi, r14
	mov rsi, rbx
	mov edx, 1
	.byte 0x67,0xe8,0x7f,0xcf,0x7a,0x00
	mov rdi, rbx
	.byte 0x67,0xe8,0x46,0xce,0x7a,0x00
	ud2
	int3
	int3
	int3
	int3
	.size setup_plugin_environment, . - setup_plugin_environment
.endif

// Script print that writes to the plugin log.
.ifndef FROM_C_lua_print
	.section .text.lua_print,"ax",@progbits
	.globl lua_print
	.type lua_print,@function
lua_print:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov rbx, rdi
	.byte 0x67,0xe8,0xb0,0x07,0x7b,0x00
	mov rax, qword ptr [rax]
	mov rdi, rbx
	mov esi, 1
	xor edx, edx
	mov r14, qword ptr [rax + 8]
	.byte 0x67,0xe8,0x59,0x1c,0x7b,0x00
	mov rdi, r14
	mov rsi, rax
	.byte 0x67,0xe8,0x1d,0x9a,0xff,0xff
	xor eax, eax
	pop rbx
	pop r14
	pop rbp
	ret
	int3
	int3
	int3
	int3
	int3
	int3
	.size lua_print, . - lua_print
.endif

// Script require that only serves the @gta6/game and @gta6/ui modules.
.ifndef FROM_C_lua_require
	.section .text.lua_require,"ax",@progbits
	.globl lua_require
	.type lua_require,@function
lua_require:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov rbx, rdi
	.byte 0x67,0xe8,0x66,0x07,0x7b,0x00
	mov r15, qword ptr [rax]
	lea rdx, [rbp - 56]
	mov rdi, rbx
	mov esi, 1
	.byte 0x67,0xe8,0x91,0x0b,0x7b,0x00
	mov rcx, qword ptr [rbp - 56]
	cmp rcx, 10
	je .Le687b
	cmp rcx, 8
	jne .Le6beb
	movabs rcx, 7599031856867338048
	cmp qword ptr [rax], rcx
	jne .Le6beb
	cmp dword ptr [r15 + 312], 0
	jne .Le6bc2
	mov al, 1
	mov dword ptr [rbp - 44], eax
	jmp .Le68b1
.Le687b:
	movabs rcx, 7018630454889965376
	xor rcx, qword ptr [rax]
	movzx eax, word ptr [rax + 8]
	xor rax, 25965
	or rax, rcx
	jne .Le6beb
	mov edx, dword ptr [r15 + 312]
	test edx, edx
	jne .Le6bc9
	mov dword ptr [rbp - 44], 0
.Le68b1:
	mov rdx, qword ptr [r15 + 296]
	mov rcx, qword ptr [r15 + 304]
	lea rsi, [rip + aGta6Game]
	mov rdi, rbx
	xor r8d, r8d
	.byte 0x67,0xe8,0x6e,0xa2,0x7d,0x00
	test eax, eax
	jne .Le6bff
	mov rdi, rbx
	xor esi, esi
	xor edx, edx
	.byte 0x67,0xe8,0x49,0xeb,0x7a,0x00
	lea r12, [rip + library_894b10]
	lea r14, [rip + aRead_1]
	lea rsi, [rip + lua_query_game_value]
	mov rdi, rbx
	xor ecx, ecx
	xor r8d, r8d
	mov rdx, r14
	call r12
	lea r13, [rip + library_895980]
	mov rdi, rbx
	mov esi, 4294967294
	mov rdx, r14
	call r13
	lea r14, [rip + aWrite_0]
	lea rsi, [rip + lua_apply_game_effect]
	mov rdi, rbx
	xor ecx, ecx
	xor r8d, r8d
	mov rdx, r14
	call r12
	mov rdi, rbx
	mov esi, 4294967294
	mov rdx, r14
	call r13
	lea r14, [rip + aBind_0]
	lea rsi, [rip + lua_block_control]
	mov rdi, rbx
	xor ecx, ecx
	xor r8d, r8d
	mov rdx, r14
	call r12
	mov rdi, rbx
	mov esi, 4294967294
	mov rdx, r14
	call r13
	lea r14, [rip + aLog_3]
	lea rsi, [rip + lua_notify]
	mov rdi, rbx
	xor ecx, ecx
	xor r8d, r8d
	mov rdx, r14
	call r12
	mov rdi, rbx
	mov esi, 4294967294
	mov rdx, r14
	call r13
	lea r14, [rip + aRequest]
	lea rsi, [rip + lua_request_world_action]
	mov rdi, rbx
	xor ecx, ecx
	xor r8d, r8d
	mov rdx, r14
	call r12
	mov rdi, rbx
	mov esi, 4294967294
	mov rdx, r14
	call r13
	lea r14, [rip + aResult]
	lea rsi, [rip + lua_get_request_result]
	mov rdi, rbx
	xor ecx, ecx
	xor r8d, r8d
	mov rdx, r14
	call r12
	mov rdi, rbx
	mov esi, 4294967294
	mov rdx, r14
	call r13
	lea r14, [rip + aCancel]
	lea rsi, [rip + lua_raise_script_error]
	mov rdi, rbx
	xor ecx, ecx
	xor r8d, r8d
	mov rdx, r14
	call r12
	mov rdi, rbx
	mov esi, 4294967294
	mov rdx, r14
	call r13
	lea r14, [rip + aWidget]
	lea rsi, [rip + lua_set_menu_action]
	mov rdi, rbx
	xor ecx, ecx
	xor r8d, r8d
	mov rdx, r14
	call r12
	mov rdi, rbx
	mov esi, 4294967294
	mov rdx, r14
	call r13
	lea r14, [rip + aText]
	lea rsi, [rip + lua_set_menu_text]
	mov rdi, rbx
	xor ecx, ecx
	xor r8d, r8d
	mov rdx, r14
	call r12
	mov rdi, rbx
	mov esi, 4294967294
	mov rdx, r14
	call r13
	lea r14, [rip + library_894590]
	mov rdi, rbx
	mov esi, 1
	call r14
	lea rdx, [rip + aDetonate]
	mov rdi, rbx
	mov esi, 4294967294
	call r13
	mov rdi, rbx
	mov esi, 2
	call r14
	lea rdx, [rip + aHeadlight]
	mov rdi, rbx
	mov esi, 4294967294
	call r13
	mov rdi, rbx
	mov esi, 4
	call r14
	lea rdx, [rip + aTap]
	mov rdi, rbx
	mov esi, 4294967294
	call r13
	mov rdi, rbx
	mov esi, 8
	call r14
	lea rdx, [rip + aHold]
	mov rdi, rbx
	mov esi, 4294967294
	call r13
	mov rdi, rbx
	mov esi, 16
	call r14
	lea rdx, [rip + aAbility]
	mov rdi, rbx
	mov esi, 4294967294
	call r13
	mov rdi, rbx
	mov esi, 32
	call r14
	lea rdx, [rip + aSpawn]
	mov rdi, rbx
	mov esi, 4294967294
	call r13
	mov rdi, rbx
	mov esi, 64
	call r14
	lea rdx, [rip + aWaypoint]
	mov rdi, rbx
	mov esi, 4294967294
	call r13
	mov rdi, rbx
	mov esi, 1
	mov edx, 3
	.byte 0x67,0xe8,0xcc,0xf1,0x7a,0x00
	lea r14, [rip + library_896e80]
	mov rdi, rbx
	mov esi, 4294967295
	call r14
	lea r12, [rip + library_8936a0]
	mov rdi, rbx
	mov esi, 4294967294
	mov dword ptr [r15 + 320], eax
	call r12
	mov rdi, rbx
	mov esi, 4294967295
	call r14
	mov rdi, rbx
	mov esi, 4294967294
	mov dword ptr [r15 + 316], eax
	call r12
	mov rdi, rbx
	mov esi, 4294967295
	call r14
	mov dword ptr [r15 + 312], eax
	cmp byte ptr [rbp - 44], 0
	mov rax, qword ptr [r15 + 8]
	mov dword ptr [rax + 520], 1
	je .Le6bd7
.Le6bc2:
	mov edx, dword ptr [r15 + 320]
.Le6bc9:
	mov rdi, rbx
	mov esi, 4294957296
	.byte 0x67,0xe8,0x29,0xe7,0x7a,0x00
.Le6bd7:
	mov eax, 1
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.Le6beb:
	lea rsi, [rip + aOnlyGta6GameAn]
	mov rdi, rbx
	xor eax, eax
	.byte 0x67,0xe8,0x13,0x05,0x7b,0x00
	ud2
.Le6bff:
	mov rdi, rbx
	.byte 0x67,0xe8,0xa8,0xc5,0x7a,0x00
	ud2
	int3
	int3
	int3
	int3
	int3
	int3
	.size lua_require, . - lua_require
.endif

// Script function that shows a message on screen.
.ifndef FROM_C_lua_toast
	.section .text.lua_toast,"ax",@progbits
	.globl lua_toast
	.type lua_toast,@function
lua_toast:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov rbx, rdi
	.byte 0x67,0xe8,0x70,0x03,0x7b,0x00
	mov rax, qword ptr [rax]
	mov rdi, rbx
	mov esi, 1
	xor edx, edx
	mov r14, qword ptr [rax + 8]
	.byte 0x67,0xe8,0x99,0x07,0x7b,0x00
	mov rdi, r14
	mov rsi, rax
	.byte 0x67,0xe8,0xdd,0x96,0xff,0xff
	xor eax, eax
	pop rbx
	pop r14
	pop rbp
	ret
	int3
	int3
	int3
	int3
	int3
	int3
	.size lua_toast, . - lua_toast
.endif

// Suspends a script for the given milliseconds.
.ifndef FROM_C_lua_wait
	.section .text.lua_wait,"ax",@progbits
	.globl lua_wait
	.type lua_wait,@function
lua_wait:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov rbx, rdi
	.byte 0x67,0xe8,0x30,0x03,0x7b,0x00
	mov r14, qword ptr [rax]
	mov rax, qword ptr [r14 + 8]
	cmp dword ptr [rax + 524], 0
	je .Le6c75
	cmp rbx, qword ptr [r14]
	je .Le6cf1
.Le6c75:
	vxorpd xmm0, xmm0, xmm0
	mov rdi, rbx
	mov esi, 1
	.byte 0x67,0xe8,0xd9,0x08,0x7b,0x00
	vxorpd xmm1, xmm1, xmm1
	vucomisd xmm0, xmm1
	jb .Le6ce8
	vmovsd xmm1, qword ptr [rip + plugin_api_long_aeeec0]
	vucomisd xmm1, xmm0
	jb .Le6ce8
	vcvttsd2si rcx, xmm0
	vsubsd xmm0, xmm0, qword ptr [rip + long_aee8b8]
	mov rax, qword ptr [r14 + 8]
	mov rdi, rbx
	mov rdx, rcx
	sar rdx, 63
	vcvttsd2si rsi, xmm0
	and rsi, rdx
	or rsi, rcx
	add rsi, qword ptr [rax + 416]
	mov eax, dword ptr [r14 + 236]
	lea rax, [rax + 2*rax]
	mov qword ptr [r14 + 8*rax + 32], rsi
	xor esi, esi
	pop rbx
	pop r14
	pop rbp
	jmp library_89a170
	nop
.Le6ce8:
	lea rsi, [rip + aWaitExpects086]
	jmp .Le6cf8
.Le6cf1:
	lea rsi, [rip + aWaitNotAllowed]
.Le6cf8:
	mov rdi, rbx
	xor eax, eax
	.byte 0x67,0xe8,0x0d,0x04,0x7b,0x00
	ud2
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size lua_wait, . - lua_wait
.endif

// Returns the script clock in seconds.
.ifndef FROM_C_lua_now
	.section .text.lua_now,"ax",@progbits
	.globl lua_now
	.type lua_now,@function
lua_now:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	.byte 0x67,0xe8,0x71,0x02,0x7b,0x00
	mov rax, qword ptr [rax]
	mov rdi, rbx
	mov rax, qword ptr [rax + 8]
	vmovsd xmm0, qword ptr [rax + 416]
	.byte 0xc5,0xf8,0x14,0x05,0x17,0xf6,0x9c,0x00
	vsubpd xmm0, xmm0, xmmword ptr [rip + block_ab58e0]
	vshufpd xmm1, xmm0, xmm0, 1
	vaddsd xmm0, xmm1, xmm0
	.byte 0x67,0xe8,0x80,0xd7,0x7a,0x00
	mov eax, 1
	add rsp, 8
	pop rbx
	pop rbp
	ret
	int3
	int3
	int3
	int3
	.size lua_now, . - lua_now
.endif

// Returns the player's three coordinates when the snapshot is valid.
.ifndef FROM_C_lua_get_player_position
	.section .text.lua_get_player_position,"ax",@progbits
	.globl lua_get_player_position
	.type lua_get_player_position,@function
lua_get_player_position:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov rbx, rdi
	.byte 0x67,0xe8,0x1d,0x02,0x7b,0x00
	mov rax, qword ptr [rax]
	mov rax, qword ptr [rax + 8]
	mov r14, qword ptr [rax + 432]
	cmp dword ptr [r14 + 56], 0
	je .Le6dc6
	vmovss xmm0, dword ptr [r14 + 32]
	lea r15, [rip + library_8944d0]
	mov rdi, rbx
	vcvtss2sd xmm0, xmm0, xmm0
	call r15
	vmovss xmm0, dword ptr [r14 + 36]
	mov rdi, rbx
	vcvtss2sd xmm0, xmm0, xmm0
	call r15
	vmovss xmm0, dword ptr [r14 + 40]
	mov rdi, rbx
	vcvtss2sd xmm0, xmm0, xmm0
	call r15
	mov eax, 3
	jmp .Le6dc8
.Le6dc6:
	xor eax, eax
.Le6dc8:
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size lua_get_player_position, . - lua_get_player_position
.endif

// Unsure: returns an integer of the player snapshot, probably the ped handle.
.ifndef FROM_C_lua_get_player_ped
	.section .text.lua_get_player_ped,"ax",@progbits
	.globl lua_get_player_ped
	.type lua_get_player_ped,@function
lua_get_player_ped:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	.byte 0x67,0xe8,0xa1,0x01,0x7b,0x00
	mov rax, qword ptr [rax]
	mov rax, qword ptr [rax + 8]
	mov rax, qword ptr [rax + 432]
	cmp dword ptr [rax + 56], 0
	je .Le6e16
	mov esi, dword ptr [rax + 48]
	mov rdi, rbx
	.byte 0x67,0xe8,0x81,0xd7,0x7a,0x00
	mov eax, 1
	jmp .Le6e18
.Le6e16:
	xor eax, eax
.Le6e18:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	int3
	.size lua_get_player_ped, . - lua_get_player_ped
.endif

// Unsure: returns a float of the player snapshot, probably the heading.
.ifndef FROM_C_lua_get_player_heading
	.section .text.lua_get_player_heading,"ax",@progbits
	.globl lua_get_player_heading
	.type lua_get_player_heading,@function
lua_get_player_heading:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	.byte 0x67,0xe8,0x61,0x01,0x7b,0x00
	mov rax, qword ptr [rax]
	mov rax, qword ptr [rax + 8]
	mov rax, qword ptr [rax + 432]
	cmp dword ptr [rax + 56], 0
	je .Le6e5c
	vmovss xmm0, dword ptr [rax + 44]
	mov rdi, rbx
	vcvtss2sd xmm0, xmm0, xmm0
	.byte 0x67,0xe8,0x7b,0xd6,0x7a,0x00
	mov eax, 1
	jmp .Le6e5e
.Le6e5c:
	xor eax, eax
.Le6e5e:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size lua_get_player_heading, . - lua_get_player_heading
.endif

// Unsure: returns a second integer of the player snapshot, probably the vehicle.
.ifndef FROM_C_lua_get_player_vehicle
	.section .text.lua_get_player_vehicle,"ax",@progbits
	.globl lua_get_player_vehicle
	.type lua_get_player_vehicle,@function
lua_get_player_vehicle:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	.byte 0x67,0xe8,0x11,0x01,0x7b,0x00
	mov rax, qword ptr [rax]
	mov rax, qword ptr [rax + 8]
	mov rax, qword ptr [rax + 432]
	cmp dword ptr [rax + 56], 0
	je .Le6ea6
	mov esi, dword ptr [rax + 52]
	mov rdi, rbx
	.byte 0x67,0xe8,0xf1,0xd6,0x7a,0x00
	mov eax, 1
	jmp .Le6ea8
.Le6ea6:
	xor eax, eax
.Le6ea8:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	int3
	.size lua_get_player_vehicle, . - lua_get_player_vehicle
.endif

// Registers a script function to run every tick, at most nine.
.ifndef FROM_C_lua_add_tick_handler
	.section .text.lua_add_tick_handler,"ax",@progbits
	.globl lua_add_tick_handler
	.type lua_add_tick_handler,@function
lua_add_tick_handler:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov rbx, rdi
	.byte 0x67,0xe8,0xcc,0x00,0x7b,0x00
	mov r14, qword ptr [rax]
	mov rdi, rbx
	mov esi, 1
	mov edx, 7
	.byte 0x67,0xe8,0xc6,0x05,0x7b,0x00
	mov eax, dword ptr [r14 + 232]
	cmp rax, 9
	jae .Le6f30
	lea r12, [rip + library_896e80]
	lea ecx, [rax + 1]
	mov rdi, rbx
	mov esi, 1
	lea r15, [rax + 2*rax]
	mov dword ptr [r14 + 232], ecx
	call r12
	mov rdi, rbx
	mov dword ptr [r14 + 8*r15 + 24], eax
	.byte 0x67,0xe8,0x4b,0xc6,0x7a,0x00
	mov rdi, rbx
	mov esi, 4294967295
	mov qword ptr [r14 + 8*r15 + 16], rax
	call r12
	xor eax, eax
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
.Le6f30:
	lea rsi, [rip + aTickHandlerLim]
	mov rdi, rbx
	xor eax, eax
	.byte 0x67,0xe8,0xce,0x01,0x7b,0x00
	ud2
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size lua_add_tick_handler, . - lua_add_tick_handler
.endif

// Script function that always returns false.
.ifndef FROM_C_lua_return_false
	.section .text.lua_return_false,"ax",@progbits
	.globl lua_return_false
	.type lua_return_false,@function
lua_return_false:
	push rbp
	mov rbp, rsp
	xor esi, esi
	.byte 0x67,0xe8,0x54,0xdd,0x7a,0x00
	mov eax, 1
	pop rbp
	ret
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size lua_return_false, . - lua_return_false
.endif

// Builds a table of time, controls, player, vehicle and waypoint state for a script.
.ifndef FROM_C_lua_get_game_snapshot
	.section .text.lua_get_game_snapshot,"ax",@progbits
	.globl lua_get_game_snapshot
	.type lua_get_game_snapshot,@function
lua_get_game_snapshot:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov rbx, rdi
	.byte 0x67,0xe8,0x06,0x00,0x7b,0x00
	mov rax, qword ptr [rax]
	mov rdi, rbx
	mov esi, 1
	mov r13, qword ptr [rax + 8]
	mov r14, qword ptr [r13 + 432]
	mov r15, qword ptr [r13 + 440]
	.byte 0x67,0xe8,0x93,0xcb,0x7a,0x00
	cmp eax, 3
	jne .Le6fda
	mov rdi, rbx
	mov esi, 1
	xor edx, edx
	xor r12d, r12d
	.byte 0x67,0xe8,0x1b,0xce,0x7a,0x00
	mov eax, dword ptr [r14 + 4]
	vcvtsi2sd xmm1, xmm15, rax
	vucomisd xmm0, xmm1
	jne .Le6fda
	jnp .Le796c
.Le6fda:
	mov rdi, rbx
	.byte 0x67,0xe8,0xad,0xc6,0x7a,0x00
	cmp dword ptr [r13 + 524], 2
	mov dword ptr [rbp - 56], eax
	jne .Le7035
	mov rdi, rbx
	.byte 0x67,0xe8,0x97,0xc6,0x7a,0x00
	cmp eax, 2
	jl .Le7035
	mov rdi, rbx
	mov esi, 2
	.byte 0x67,0xe8,0xb4,0xcf,0x7a,0x00
	test eax, eax
	je .Le7035
	mov eax, dword ptr [r13 + 24860]
	test eax, 16512
	je .Le7026
	or byte ptr [r13 + 460], 1
.Le7026:
	test eax, 16384
	je .Le7035
	or byte ptr [r13 + 460], 2
.Le7035:
	lea rdi, [r13 + 528]
	mov edx, 24220
	xor esi, esi
	mov qword ptr [rbp - 48], r15
	call qword ptr [rip + memset_ptr]
	mov rdi, rbx
	xor esi, esi
	xor edx, edx
	.byte 0x67,0xe8,0xd6,0xe3,0x7a,0x00
	mov eax, dword ptr [r14 + 4]
	lea r15, [rip + library_8944d0]
	mov rdi, rbx
	vcvtsi2sd xmm0, xmm15, rax
	call r15
	lea r12, [rip + library_895980]
	lea rdx, [rip + aSequence]
	mov rdi, rbx
	mov esi, 4294967294
	call r12
	vmovsd xmm0, qword ptr [r13 + 25032]
	mov rdi, rbx
	.byte 0xc5,0xf8,0x14,0x05,0xb3,0xf2,0x9c,0x00
	vsubpd xmm0, xmm0, xmmword ptr [rip + block_ab58e0]
	vshufpd xmm1, xmm0, xmm0, 1
	vaddsd xmm0, xmm1, xmm0
	call r15
	lea rdx, [rip + aGeneration]
	mov rdi, rbx
	mov esi, 4294967294
	call r12
	vmovsd xmm0, qword ptr [r13 + 416]
	mov rdi, rbx
	.byte 0xc5,0xf8,0x14,0x05,0x79,0xf2,0x9c,0x00
	vsubpd xmm0, xmm0, xmmword ptr [rip + block_ab58e0]
	vshufpd xmm1, xmm0, xmm0, 1
	vaddsd xmm0, xmm1, xmm0
	call r15
	lea rdx, [rip + aTime_0]
	mov rdi, rbx
	mov esi, 4294967294
	call r12
	cmp dword ptr [rbp - 56], 0
	jne .Le7260
	cmp dword ptr [r13 + 524], 2
	jne .Le7260
	xor esi, esi
	cmp qword ptr [r13 + 448], 0
	lea r15, [rip + library_894cb0]
	mov rdi, rbx
	setne sil
	call r15
	lea r12, [rip + library_895980]
	lea rdx, [rip + aControls]
	mov rdi, rbx
	mov esi, 4294967294
	call r12
	mov rdi, rbx
	mov esi, 1
	call r15
	lea rdx, [rip + aAnalog]
	mov rdi, rbx
	mov esi, 4294967294
	call r12
	mov rdi, rbx
	mov esi, 1
	call r15
	lea rdx, [rip + aPaths]
	mov rdi, rbx
	mov esi, 4294967294
	call r12
	mov rdi, rbx
	mov esi, 1
	call r15
	lea rdx, [rip + aRider]
	mov rdi, rbx
	mov esi, 4294967294
	call r12
	mov rdi, rbx
	mov esi, 1
	call r15
	lea rdx, [rip + aAdvanceclock]
	mov rdi, rbx
	mov esi, 4294967294
	call r12
	mov rdi, rbx
	mov esi, 1
	call r15
	lea rdx, [rip + aTextures]
	mov rdi, rbx
	mov esi, 4294967294
	call r12
	mov rdi, rbx
	mov esi, 1
	call r15
	lea rdx, [rip + aSprites]
	mov rdi, rbx
	mov esi, 4294967294
	call r12
	lea r15, [rip + library_895430]
	mov rdi, rbx
	xor esi, esi
	xor edx, edx
	call r15
	mov rdi, rbx
	xor esi, esi
	xor edx, edx
	call r15
	lea r15, [rip + library_8944d0]
	lea rsi, [rip + aK]
	mov edx, 1
	mov rdi, rbx
	.byte 0x67,0xe8,0xc2,0xd5,0x7a,0x00
	lea rdx, [rip + aMode]
	mov rdi, rbx
	mov esi, 4294967294
	call r12
	mov rdi, rbx
	mov esi, 4294967294
	.byte 0x67,0xe8,0x52,0xe9,0x7a,0x00
	lea rdx, [rip + aWeakhandles]
	mov rdi, rbx
	mov esi, 4294967294
	call r12
.Le7260:
	cmp dword ptr [r14 + 56], 0
	mov r12, qword ptr [rbp - 48]
	je .Le7966
	cmp dword ptr [r13 + 524], 2
	jne .Le7285
	cmp dword ptr [r12 + 76], 0
	je .Le7966
.Le7285:
	mov eax, dword ptr [r12 + 4]
	mov rdi, rbx
	vcvtsi2sd xmm0, xmm15, rax
	call r15
	mov rdi, rbx
	mov qword ptr [rbp - 64], rbx
	mov rbx, r13
	mov r13, r14
	mov r14, r12
	lea r12, [rip + library_895980]
	lea rdx, [rip + aPed]
	mov esi, 4294967294
	call r12
	mov eax, dword ptr [r14 + 64]
	mov r14, r13
	mov r13, rbx
	mov rbx, qword ptr [rbp - 64]
	vcvtsi2sd xmm0, xmm15, rax
	mov rdi, rbx
	call r15
	lea rdx, [rip + aVehicle_0]
	mov rdi, rbx
	mov esi, 4294967294
	call r12
	vmovss xmm0, dword ptr [r14 + 44]
	mov rdi, rbx
	vcvtss2sd xmm0, xmm0, xmm0
	call r15
	lea rdx, [rip + aSpeed]
	mov rdi, rbx
	mov esi, 4294967294
	call r12
	vmovss xmm0, dword ptr [r14 + 32]
	mov rdi, rbx
	vcvtss2sd xmm0, xmm0, xmm0
	call r15
	lea rdx, [rip + plugin_api_text_a9472f]
	mov rdi, rbx
	mov esi, 4294967294
	call r12
	vmovss xmm0, dword ptr [r14 + 36]
	mov rdi, rbx
	vcvtss2sd xmm0, xmm0, xmm0
	call r15
	lea rdx, [rip + aY]
	mov rdi, rbx
	mov esi, 4294967294
	call r12
	vmovss xmm0, dword ptr [r14 + 40]
	mov rdi, rbx
	vcvtss2sd xmm0, xmm0, xmm0
	call r15
	lea rdx, [rip + aZ]
	mov rdi, rbx
	mov esi, 4294967294
	call r12
	mov rax, qword ptr [r13 + 448]
	test rax, rax
	je .Le739f
	mov rax, qword ptr [rax + 8]
	test rax, rax
	setne cl
	cmp rax, r13
	setne al
	test cl, al
	je .Le739f
	vmovsd xmm0, qword ptr [rip + plugin_api_long_aee748]
	mov r12, qword ptr [rbp - 48]
	mov r15b, 1
	jmp .Le73b0
.Le739f:
	mov r12, qword ptr [rbp - 48]
	xor r15d, r15d
	mov eax, dword ptr [r12 + 68]
	vcvtsi2sd xmm0, xmm15, rax
.Le73b0:
	mov rdi, rbx
	.byte 0x67,0xe8,0x17,0xd1,0x7a,0x00
	lea rdx, [rip + aButtons]
	mov rdi, rbx
	mov esi, 4294967294
	.byte 0x67,0xe8,0xb2,0xe5,0x7a,0x00
	cmp dword ptr [r13 + 524], 2
	jne .Le756b
	test byte ptr [r13 + 24860], 64
	sete al
	or al, r15b
	jne .Le756b
	cmp dword ptr [r12 + 68], 0
	js .Le756b
	movzx eax, byte ptr [r12 + 672]
	xor ecx, ecx
	mov rdi, rbx
	test al, al
	setns cl
	lea eax, [rax + rcx - 128]
	vcvtsi2sd xmm0, xmm15, eax
	vdivsd xmm0, xmm0, qword ptr [rip + plugin_api_long_aeebd0]
	lea rax, [rip + library_8944d0]
	call rax
	lea r12, [rip + library_895980]
	lea rdx, [rip + aLx]
	mov rdi, rbx
	mov esi, 4294967294
	call r12
	mov rax, qword ptr [rbp - 48]
	xor ecx, ecx
	lea r12, [rip + library_8944d0]
	mov rdi, rbx
	movzx eax, byte ptr [rax + 673]
	test al, al
	setns cl
	lea eax, [rax + rcx - 128]
	vcvtsi2sd xmm0, xmm15, eax
	vdivsd xmm0, xmm0, qword ptr [rip + plugin_api_long_aeebd0]
	call r12
	lea rdx, [rip + aLy]
	mov rdi, rbx
	mov esi, 4294967294
	.byte 0x67,0xe8,0xfb,0xe4,0x7a,0x00
	mov rax, qword ptr [rbp - 48]
	xor ecx, ecx
	mov rdi, rbx
	movzx eax, byte ptr [rax + 674]
	test al, al
	setns cl
	lea eax, [rax + rcx - 128]
	vcvtsi2sd xmm0, xmm15, eax
	vdivsd xmm0, xmm0, qword ptr [rip + plugin_api_long_aeebd0]
	call r12
	lea rdx, [rip + aRx]
	mov rdi, rbx
	mov esi, 4294967294
	.byte 0x67,0xe8,0xbe,0xe4,0x7a,0x00
	mov rax, qword ptr [rbp - 48]
	xor ecx, ecx
	mov rdi, rbx
	movzx eax, byte ptr [rax + 675]
	test al, al
	setns cl
	lea eax, [rax + rcx - 128]
	vcvtsi2sd xmm0, xmm15, eax
	vdivsd xmm0, xmm0, qword ptr [rip + plugin_api_long_aeebd0]
	call r12
	lea rdx, [rip + aRy]
	mov rdi, rbx
	mov esi, 4294967294
	.byte 0x67,0xe8,0x81,0xe4,0x7a,0x00
	mov rax, qword ptr [rbp - 48]
	mov rdi, rbx
	movzx eax, byte ptr [rax + 676]
	vcvtsi2sd xmm0, xmm15, eax
	vdivsd xmm0, xmm0, qword ptr [rip + long_aeef68]
	call r12
	lea r12, [rip + library_895980]
	lea rdx, [rip + aL2]
	mov rdi, rbx
	mov esi, 4294967294
	call r12
	mov rax, qword ptr [rbp - 48]
	mov rdi, rbx
	movzx eax, byte ptr [rax + 677]
	vcvtsi2sd xmm0, xmm15, eax
	vdivsd xmm0, xmm0, qword ptr [rip + long_aeef68]
	.byte 0x67,0xe8,0x7b,0xcf,0x7a,0x00
	lea rdx, [rip + aR2]
	mov rdi, rbx
	mov esi, 4294967294
	call r12
	mov r12, qword ptr [rbp - 48]
.Le756b:
	test r15b, r15b
	je .Le7593
	mov rdi, rbx
	mov esi, 1
	.byte 0x67,0xe8,0x32,0xd7,0x7a,0x00
	lea rdx, [rip + aFocustaken]
	mov rdi, rbx
	mov esi, 4294967294
	.byte 0x67,0xe8,0xed,0xe3,0x7a,0x00
.Le7593:
	cmp dword ptr [rbp - 56], 0
	lea r15, [rip + library_8944d0]
	je .Le75d8
	cmp dword ptr [r13 + 456], 0
	je .Le75d8
	mov rdi, rbx
	mov esi, 1
	.byte 0x67,0xe8,0xf8,0xd6,0x7a,0x00
	lea rdx, [rip + aInputreset]
	mov rdi, rbx
	mov esi, 4294967294
	.byte 0x67,0xe8,0xb3,0xe3,0x7a,0x00
	mov dword ptr [r13 + 456], 0
.Le75d8:
	cmp dword ptr [r13 + 524], 2
	jne .Le7966
	test byte ptr [r13 + 24861], 32
	je .Le7724
	cmp dword ptr [r14 + 48], 0
	jle .Le7724
	cmp dword ptr [r12 + 64], 0
	jne .Le7724
	mov eax, dword ptr [r12 + 660]
	dec eax
	cmp eax, 39
	ja .Le7724
	vmovss xmm0, dword ptr [r12 + 668]
	vxorpd xmm1, xmm1, xmm1
	vucomiss xmm0, xmm1
	jb .Le7724
	vmovss xmm1, dword ptr [rip + int_aedad8]
	vucomiss xmm1, xmm0
	jb .Le7724
	cmp dword ptr [r12 + 664], 1
	ja .Le7724
	mov rdi, rbx
	xor esi, esi
	mov edx, 4
	.byte 0x67,0xe8,0xc9,0xdd,0x7a,0x00
	mov eax, dword ptr [r12 + 660]
	lea rcx, [rip + plugin_api_data_b4d0fc]
	mov rdi, rbx
	dec eax
	movsxd rsi, dword ptr [rcx + 4*rax]
	add rsi, rcx
	.byte 0x67,0xe8,0x68,0xd2,0x7a,0x00
	lea r12, [rip + library_895980]
	lea rdx, [rip + aClip]
	mov rdi, rbx
	mov esi, 4294967294
	call r12
	mov rax, qword ptr [rbp - 48]
	mov rdi, rbx
	vmovss xmm0, dword ptr [rax + 668]
	vcvtss2sd xmm0, xmm0, xmm0
	call r15
	lea rdx, [rip + aProgress]
	mov rdi, rbx
	mov esi, 4294967294
	call r12
	vmovsd xmm0, qword ptr [rip + long_aee840]
	mov rdi, rbx
	call r15
	lea rdx, [rip + aRate]
	mov rdi, rbx
	mov esi, 4294967294
	call r12
	mov rax, qword ptr [rbp - 48]
	mov rdi, rbx
	mov esi, dword ptr [rax + 664]
	.byte 0x67,0xe8,0xb4,0xd5,0x7a,0x00
	lea rdx, [rip + aLooping]
	mov rdi, rbx
	mov esi, 4294967294
	call r12
	lea rdx, [rip + aAnimation]
	mov rdi, rbx
	mov esi, 4294967294
	call r12
	mov r12, qword ptr [rbp - 48]
.Le7724:
	vcvtsi2sd xmm0, xmm15, dword ptr [r14 + 48]
	mov rdi, rbx
	mov qword ptr [rbp - 56], r14
	call r15
	mov r14, r15
	mov r15, r12
	lea r12, [rip + library_895980]
	lea rdx, [rip + aHealth]
	mov rdi, rbx
	mov esi, 4294967294
	call r12
	vcvtsi2sd xmm0, xmm15, dword ptr [r15 + 8]
	mov rdi, rbx
	call r14
	lea rdx, [rip + aMaxhealth]
	mov rdi, rbx
	mov esi, 4294967294
	call r12
	test byte ptr [r13 + 24860], -128
	je .Le77b7
	vcvtsi2sd xmm0, xmm15, dword ptr [r15 + 12]
	mov rdi, rbx
	call r14
	lea rdx, [rip + aWanted]
	mov rdi, rbx
	mov esi, 4294967294
	call r12
	vcvtsi2sd xmm0, xmm15, dword ptr [r15 + 16]
	mov rdi, rbx
	call r14
	lea rdx, [rip + aMaxwanted]
	mov rdi, rbx
	mov esi, 4294967294
	call r12
.Le77b7:
	mov rax, qword ptr [rbp - 56]
	vcvtsi2sd xmm0, xmm15, dword ptr [rax + 52]
	mov rdi, rbx
	call r14
	lea rdx, [rip + aHour]
	mov rdi, rbx
	mov esi, 4294967294
	call r12
	vcvtsi2sd xmm0, xmm15, dword ptr [r15 + 20]
	mov rdi, rbx
	call r14
	lea rdx, [rip + aMinute]
	mov rdi, rbx
	mov esi, 4294967294
	call r12
	vcvtsi2sd xmm0, xmm15, dword ptr [r15 + 24]
	mov rdi, rbx
	call r14
	lea rdx, [rip + aSecond]
	mov rdi, rbx
	mov esi, 4294967294
	call r12
	xor esi, esi
	cmp dword ptr [r15 + 72], 1
	mov r14, r12
	jne .Le7840
	test byte ptr [r13 + 460], 1
	mov esi, 1
	je .Le7840
	mov rax, qword ptr [rbp - 48]
	xor esi, esi
	cmp byte ptr [rax + 678], 1
	sete sil
.Le7840:
	mov rdi, rbx
	.byte 0x67,0xe8,0x67,0xd4,0x7a,0x00
	lea rdx, [rip + aDriver]
	mov rdi, rbx
	mov esi, 4294967294
	.byte 0x67,0xe8,0x22,0xe1,0x7a,0x00
	movzx eax, word ptr [r13 + 460]
	lea r15, [rip + library_8944d0]
	test al, 1
	jne .Le7877
	mov r12, qword ptr [rbp - 48]
	jmp .Le78dd
.Le7877:
	mov r12, qword ptr [rbp - 48]
	cmp dword ptr [r12 + 64], 0
	je .Le78dd
	mov edx, dword ptr [r12 + 72]
	cmp edx, 1
	ja .Le78dd
	movzx ecx, byte ptr [r12 + 678]
	lea esi, [rcx - 1]
	cmp sil, 15
	ja .Le78dd
	cmp ecx, 1
	sete sil
	cmp edx, 1
	setne dl
	cmp dl, sil
	je .Le78dd
	dec ecx
	mov rdi, rbx
	vcvtsi2sd xmm0, xmm15, ecx
	.byte 0x67,0xe8,0x10,0xcc,0x7a,0x00
	lea rdx, [rip + aSeat]
	mov rdi, rbx
	mov esi, 4294967294
	.byte 0x67,0xe8,0xab,0xe0,0x7a,0x00
	movzx eax, word ptr [r13 + 460]
.Le78dd:
	test al, 2
	je .Le7918
	movzx eax, byte ptr [r12 + 679]
	lea ecx, [rax - 1]
	cmp cl, 1
	ja .Le7918
	xor esi, esi
	cmp al, 2
	mov rdi, rbx
	sete sil
	.byte 0x67,0xe8,0xad,0xd3,0x7a,0x00
	lea rdx, [rip + aRagdoll]
	mov rdi, rbx
	mov esi, 4294967294
	.byte 0x67,0xe8,0x68,0xe0,0x7a,0x00
.Le7918:
	cmp dword ptr [r12 + 52], 0
	je .Le7966
	vmovss xmm0, dword ptr [r12 + 40]
	mov rdi, rbx
	vcvtss2sd xmm0, xmm0, xmm0
	call r15
	lea rdx, [rip + aWaypointx]
	mov rdi, rbx
	mov esi, 4294967294
	call r14
	vmovss xmm0, dword ptr [r12 + 44]
	mov rdi, rbx
	vcvtss2sd xmm0, xmm0, xmm0
	call r15
	lea rdx, [rip + aWaypointy]
	mov rdi, rbx
	mov esi, 4294967294
	call r14
.Le7966:
	mov r12d, 1
.Le796c:
	mov eax, r12d
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	int3
	int3
	.size lua_get_game_snapshot, . - lua_get_game_snapshot
.endif

// Checks and queues one HUD drawing item from a script.
.ifndef FROM_C_lua_draw_hud
	.section .text.lua_draw_hud,"ax",@progbits
	.globl lua_draw_hud
	.type lua_draw_hud,@function
lua_draw_hud:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 280
	mov rbx, rdi
	.byte 0x67,0xe8,0xf3,0xf5,0x7a,0x00
	mov rax, qword ptr [rax]
	mov r15, qword ptr [rax + 8]
	cmp dword ptr [r15 + 524], 2
	jne .Le79bc
	test byte ptr [r15 + 24860], 32
	je .Le842a
.Le79bc:
	mov rax, qword ptr [r15 + 432]
	cmp dword ptr [rax + 56], 0
	je .Le83f0
	cmp dword ptr [r15 + 528], 72
	jae .Le83f0
	mov rdi, rbx
	mov esi, 1
	.byte 0x67,0xe8,0x37,0xfb,0x7a,0x00
	vmovapd xmmword ptr [rbp - 96], xmm0
	vandpd xmm0, xmm0, xmmword ptr [rip + block_ab5910]
	vmovsd xmm1, qword ptr [rip + plugin_api_long_aeea48]
	vucomisd xmm1, xmm0
	jb .Le83bb
	mov rdi, rbx
	mov esi, 2
	.byte 0x67,0xe8,0x0a,0xfb,0x7a,0x00
	vmovapd xmmword ptr [rbp - 128], xmm0
	vandpd xmm0, xmm0, xmmword ptr [rip + block_ab5910]
	vmovsd xmm1, qword ptr [rip + plugin_api_long_aeea48]
	vucomisd xmm1, xmm0
	jb .Le83bb
	mov rdi, rbx
	mov esi, 3
	.byte 0x67,0xe8,0xdd,0xfa,0x7a,0x00
	vmovapd xmmword ptr [rbp - 320], xmm0
	vandpd xmm0, xmm0, xmmword ptr [rip + block_ab5910]
	vmovsd xmm1, qword ptr [rip + plugin_api_long_aeea48]
	vucomisd xmm1, xmm0
	jb .Le83bb
	mov rdi, rbx
	mov esi, 4
	.byte 0x67,0xe8,0xad,0xfa,0x7a,0x00
	vmovapd xmmword ptr [rbp - 80], xmm0
	vandpd xmm0, xmm0, xmmword ptr [rip + block_ab5910]
	vmovsd xmm1, qword ptr [rip + plugin_api_long_aeea48]
	vucomisd xmm1, xmm0
	jb .Le83bb
	mov rdi, rbx
	mov esi, 5
	.byte 0x67,0xe8,0x80,0xfa,0x7a,0x00
	vmovapd xmmword ptr [rbp - 144], xmm0
	vandpd xmm0, xmm0, xmmword ptr [rip + block_ab5910]
	vmovsd xmm1, qword ptr [rip + plugin_api_long_aeea48]
	vucomisd xmm1, xmm0
	jb .Le83bb
	mov rdi, rbx
	mov esi, 6
	.byte 0x67,0xe8,0x50,0xfa,0x7a,0x00
	vmovapd xmmword ptr [rbp - 64], xmm0
	vandpd xmm0, xmm0, xmmword ptr [rip + block_ab5910]
	vmovsd xmm1, qword ptr [rip + plugin_api_long_aeea48]
	vucomisd xmm1, xmm0
	jb .Le83bb
	mov rdi, rbx
	mov esi, 7
	.byte 0x67,0xe8,0x23,0xfa,0x7a,0x00
	vmovapd xmmword ptr [rbp - 304], xmm0
	vandpd xmm0, xmm0, xmmword ptr [rip + block_ab5910]
	vmovsd xmm1, qword ptr [rip + plugin_api_long_aeea48]
	vucomisd xmm1, xmm0
	jb .Le83bb
	mov rdi, rbx
	mov esi, 8
	.byte 0x67,0xe8,0xf3,0xf9,0x7a,0x00
	vmovapd xmmword ptr [rbp - 288], xmm0
	vandpd xmm0, xmm0, xmmword ptr [rip + block_ab5910]
	vmovsd xmm1, qword ptr [rip + plugin_api_long_aeea48]
	vucomisd xmm1, xmm0
	jb .Le83bb
	mov rdi, rbx
	mov esi, 9
	.byte 0x67,0xe8,0xc3,0xf9,0x7a,0x00
	vmovapd xmmword ptr [rbp - 272], xmm0
	vandpd xmm0, xmm0, xmmword ptr [rip + block_ab5910]
	vmovsd xmm1, qword ptr [rip + plugin_api_long_aeea48]
	vucomisd xmm1, xmm0
	jb .Le83bb
	mov rdi, rbx
	mov esi, 10
	.byte 0x67,0xe8,0x93,0xf9,0x7a,0x00
	vandpd xmm1, xmm0, xmmword ptr [rip + block_ab5910]
	vmovsd xmm2, qword ptr [rip + plugin_api_long_aeea48]
	vucomisd xmm2, xmm1
	jb .Le83bb
	vmovapd xmm3, xmmword ptr [rbp - 96]
	vmovapd xmm6, xmmword ptr [rbp - 272]
	vcmpeqsd xmm1, xmm3, qword ptr [rip + plugin_api_long_aee4d0]
	vcmpeqsd xmm2, xmm3, qword ptr [rip + plugin_api_long_aeeb40]
	vucomisd xmm3, qword ptr [rip + long_aee840]
	vorpd xmm1, xmm2, xmm1
	vmovd eax, xmm1
	jne .Le7bda
	jnp .Le7c13
.Le7bda:
	vucomisd xmm3, qword ptr [rip + plugin_api_long_aee518]
	jne .Le7be6
	jnp .Le7c13
.Le7be6:
	vucomisd xmm3, qword ptr [rip + long_aee930]
	mov esi, eax
	setp cl
	setne dl
	xor sil, 1
	or dl, cl
	test dl, sil
	jne .Le840b
	cmp dword ptr [r15 + 524], 2
	jne .Le840b
.Le7c13:
	vxorpd xmm1, xmm1, xmm1
	vcvttsd2si rcx, xmm3
	vmovapd xmm3, xmmword ptr [rbp - 128]
	vmovapd xmm4, xmmword ptr [rbp - 304]
	vmovapd xmm5, xmmword ptr [rbp - 288]
	vmovupd ymmword ptr [rbp - 176], ymm1
	vmovupd ymmword ptr [rbp - 192], ymm1
	vmovupd ymmword ptr [rbp - 224], ymm1
	vmovapd xmm1, xmmword ptr [rbp - 80]
	vunpcklpd xmm2, xmm3, xmmword ptr [rbp - 320]
	vunpcklpd xmm1, xmm1, xmmword ptr [rbp - 144]
	mov dword ptr [rbp - 252], ecx
	vinsertf128 ymm1, ymm2, xmm1, 1
	vxorpd xmm2, xmm2, xmm2
	vucomisd xmm2, xmm4
	vcvtpd2ps xmm1, ymm1
	vmovupd xmmword ptr [rbp - 244], xmm1
	vmovaps xmm1, xmmword ptr [rbp - 64]
	vcvtsd2ss xmm1, xmm1, xmm1
	vmovss dword ptr [rbp - 228], xmm1
	ja .Le83d5
	vucomisd xmm4, qword ptr [rip + long_aeef68]
	ja .Le83d5
	vroundsd xmm2, xmm4, xmm4, 11
	vucomisd xmm4, xmm2
	jne .Le83d5
	jp .Le83d5
	vxorpd xmm2, xmm2, xmm2
	vucomisd xmm2, xmm5
	ja .Le83d5
	vucomisd xmm5, qword ptr [rip + long_aeef68]
	ja .Le83d5
	vroundsd xmm2, xmm5, xmm5, 11
	vucomisd xmm5, xmm2
	jne .Le83d5
	jp .Le83d5
	vxorpd xmm2, xmm2, xmm2
	vucomisd xmm2, xmm6
	ja .Le83d5
	vucomisd xmm6, qword ptr [rip + long_aeef68]
	ja .Le83d5
	vroundsd xmm2, xmm6, xmm6, 11
	vucomisd xmm6, xmm2
	jne .Le83d5
	jp .Le83d5
	vxorpd xmm2, xmm2, xmm2
	vucomisd xmm2, xmm0
	ja .Le83d5
	vucomisd xmm0, qword ptr [rip + long_aeef68]
	ja .Le83d5
	vroundsd xmm2, xmm0, xmm0, 11
	vucomisd xmm0, xmm2
	jne .Le83d5
	jp .Le83d5
	vcvttsd2si rdx, xmm4
	vcvttsd2si rsi, xmm5
	vcvttsd2si r14, xmm0
	mov qword ptr [rbp - 96], r15
	shl edx, 16
	shl esi, 8
	or esi, edx
	vcvttsd2si rdx, xmm6
	or edx, esi
	shl edx, 8
	or r14d, edx
	mov dword ptr [rbp - 248], r14d
	cmp ecx, 5
	jne .Le7f7a
	mov rdi, rbx
	vzeroupper
	.byte 0x67,0xe8,0xfd,0xb8,0x7a,0x00
	cmp eax, 13
	jne .Le83f9
	mov rdi, rbx
	mov esi, 11
	.byte 0x67,0xe8,0x96,0xbd,0x7a,0x00
	cmp eax, 5
	jne .Le83f9
	mov rdi, rbx
	mov esi, 12
	.byte 0x67,0xe8,0x7f,0xbd,0x7a,0x00
	cmp eax, 3
	jne .Le83f9
	mov rdi, rbx
	mov esi, 13
	.byte 0x67,0xe8,0x68,0xbd,0x7a,0x00
	cmp eax, 3
	jne .Le83f9
	vmovapd xmm0, xmmword ptr [rbp - 80]
	vucomisd xmm0, qword ptr [rip + plugin_api_long_aee6d8]
	jbe .Le83f9
	vmovapd xmm0, xmmword ptr [rbp - 144]
	vucomisd xmm0, qword ptr [rip + plugin_api_long_aee6d8]
	jbe .Le83f9
	vmovapd xmm1, xmmword ptr [rbp - 64]
	vxorpd xmm0, xmm0, xmm0
	vucomisd xmm1, xmm0
	jne .Le83f9
	jp .Le83f9
	cmp r14d, 4294967039
	jbe .Le83f9
	lea r14, [rip + library_893de0]
	mov rdi, rbx
	mov esi, 12
	xor edx, edx
	call r14
	mov rdi, rbx
	mov esi, 13
	xor edx, edx
	vmovsd qword ptr [rbp - 64], xmm0
	call r14
	vmovsd xmm2, qword ptr [rbp - 64]
	vucomisd xmm2, qword ptr [rip + long_aee840]
	jb .Le8402
	vmovsd xmm1, qword ptr [rip + plugin_api_long_aeee50]
	vucomisd xmm1, xmm2
	jb .Le8402
	vucomisd xmm0, qword ptr [rip + long_aee840]
	jb .Le8402
	vucomisd xmm1, xmm0
	jb .Le8402
	vroundsd xmm1, xmm2, xmm2, 11
	vucomisd xmm2, xmm1
	jne .Le8402
	jp .Le8402
	vroundsd xmm1, xmm0, xmm0, 11
	vucomisd xmm0, xmm1
	jne .Le8402
	jp .Le8402
	lea rdx, [rbp - 104]
	mov rdi, rbx
	mov esi, 11
	vcvttsd2si r15, xmm2
	vcvttsd2si r14, xmm0
	.byte 0x67,0xe8,0xf5,0xf4,0x7a,0x00
	mov edx, 128
	mov r8, r14
	mov ecx, 128
	lea rsi, [rip + aInvalidHudText]
	sub edx, r15d
	sub ecx, r8d
	mov qword ptr [rbp - 128], rsi
	or ecx, edx
	cmp ecx, 127
	ja .Le83cf
	mov ecx, r8d
	imul ecx, r15d
	cmp ecx, 4096
	ja .Le83cf
	lea edx, [8*rcx]
	cmp qword ptr [rbp - 104], rdx
	jne .Le83cf
	mov rdi, qword ptr [rbp - 96]
	mov qword ptr [rbp - 80], r8
	mov edx, dword ptr [rdi + 8308]
	test rdx, rdx
	je .Le8104
	lea r9d, [4*rcx]
	lea rsi, [rdi + 8316]
	add rdi, 8364
	lea r11, [rip + a0123456789abcd_3]
	cmp r9d, 1
	mov dword ptr [rbp - 64], r9d
	mov r9d, r9d
	mov qword ptr [rbp - 144], rdi
	adc r9d, 0
	xor r10d, r10d
	jmp .Le800c
.Le7f7a:
	test al, 1
	je .Le8099
	xor eax, eax
	cmp ecx, 4
	sete al
	or eax, 2
	vcvtsi2sd xmm0, xmm15, eax
	vucomisd xmm0, xmm3
	ja .Le8414
	vucomisd xmm3, qword ptr [rip + plugin_api_long_aee938]
	ja .Le8414
	vroundsd xmm0, xmm3, xmm3, 11
	vucomisd xmm3, xmm0
	jne .Le8414
	jp .Le8414
	cmp ecx, 4
	jne .Le8210
	vxorpd xmm0, xmm0, xmm0
	vucomiss xmm1, xmm0
	jne .Le8414
	jnp .Le8236
	jmp .Le8414
.Le7fe1:
	mov r13d, r9d
.Le7fe4:
	mov r8, qword ptr [rbp - 80]
	cmp r13d, dword ptr [rbp - 64]
	je .Le8080
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Le8000:
	inc r10
	cmp r10, rdx
	je .Le80f7
.Le800c:
	lea rdi, [r10 + 2*r10]
	cmp dword ptr [rsi + 4*rdi], r15d
	jne .Le8000
	lea rdi, [rsi + 4*rdi]
	cmp dword ptr [rdi + 4], r8d
	jne .Le8000
	test ecx, ecx
	je .Le8077
	mov edi, dword ptr [rdi + 8]
	mov r8, qword ptr [rbp - 144]
	xor r13d, r13d
	lea r14, [r8 + 4*rdi]
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Le8040:
	movzx r8d, byte ptr [r14 + r13]
	movzx r12d, byte ptr [rax + 2*r13]
	mov edi, r8d
	shr edi, 4
	cmp r12b, byte ptr [rdi + r11]
	jne .Le7fe4
	and r8d, 15
	movzx edi, byte ptr [rax + 2*r13 + 1]
	cmp dil, byte ptr [r8 + r11]
	jne .Le7fe4
	inc r13
	cmp r9, r13
	jne .Le8040
	jmp .Le7fe1
.Le8077:
	xor r13d, r13d
	cmp r13d, dword ptr [rbp - 64]
	jne .Le8000
.Le8080:
	mov edx, r10d
	test edx, edx
	jns .Le8205
.Le808b:
	cmp edx, -2
	jne .Le83cf
	jmp .Le841d
.Le8099:
	cmp ecx, 2
	jne .Le8349
	lea rdx, [rbp - 104]
	mov rdi, rbx
	mov esi, 11
	vzeroupper
	.byte 0x67,0xe8,0x19,0xf3,0x7a,0x00
	mov r15, qword ptr [rbp - 104]
	cmp r15, 79
	ja .Le8433
	mov rdi, rax
	xor esi, esi
	mov rdx, r15
	mov r14, rax
	call qword ptr [rip + memchr_ptr]
	test rax, rax
	jne .Le8433
	lea rdi, [rbp - 224]
	mov rsi, r14
	mov rdx, r15
	call qword ptr [rip + memcpy_ptr]
	jmp .Le8349
.Le80f7:
	mov rdi, qword ptr [rbp - 96]
	cmp edx, 3
	ja .Le841d
.Le8104:
	mov esi, dword ptr [rdi + 8312]
	mov edi, 4096
	sub edi, esi
	cmp ecx, edi
	ja .Le841d
	test ecx, ecx
	je .Le81c9
	mov rdi, qword ptr [rbp - 96]
	lea r9d, [4*rcx]
	xor r8d, r8d
	mov r10d, 4294967295
	lea rdi, [rdi + 4*rsi + 8364]
	.byte 0x66,0x90
.Le8140:
	movzx r11d, byte ptr [rax + 2*r8]
	lea r14d, [r11 - 48]
	cmp r14b, 9
	ja .Le8160
	add r11d, -48
	jmp .Le8170
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Le8160:
	lea r14d, [r11 - 97]
	add r11d, -87
	cmp r14b, 6
	cmovae r11d, r10d
.Le8170:
	movzx r13d, byte ptr [rax + 2*r8 + 1]
	lea r14d, [r13 - 48]
	cmp r14b, 9
	ja .Le8190
	add r13d, -48
	jmp .Le81a0
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Le8190:
	lea r14d, [r13 - 97]
	add r13d, -87
	cmp r14b, 6
	cmovae r13d, r10d
.Le81a0:
	test r11d, r11d
	js .Le83c4
	test r13d, r13d
	js .Le83c4
	shl r11d, 4
	or r13d, r11d
	mov byte ptr [rdi + r8], r13b
	inc r8
	cmp r9, r8
	jne .Le8140
.Le81c9:
	mov rdi, qword ptr [rbp - 96]
	mov r8, qword ptr [rbp - 80]
	lea eax, [rdx + 1]
	add ecx, esi
	mov dword ptr [rdi + 8308], eax
	lea rax, [rdx + 2*rdx]
	mov dword ptr [rdi + 4*rax + 8316], r15d
	mov dword ptr [rdi + 4*rax + 8320], r8d
	mov dword ptr [rdi + 4*rax + 8324], esi
	mov dword ptr [rdi + 8312], ecx
	test edx, edx
	js .Le808b
.Le8205:
	mov dword ptr [rbp - 224], edx
	jmp .Le8349
.Le8210:
	vmovsd xmm0, qword ptr [rip + plugin_api_long_aee6d8]
	vucomisd xmm0, qword ptr [rbp - 64]
	jae .Le8414
	vmovapd xmm0, xmmword ptr [rbp - 64]
	vucomisd xmm0, qword ptr [rip + plugin_api_long_aee3d8]
	ja .Le8414
.Le8236:
	mov rdi, rbx
	mov esi, 11
	vzeroupper
	.byte 0x67,0xe8,0xf9,0xb8,0x7a,0x00
	vmovapd xmm0, xmmword ptr [rbp - 128]
	cmp eax, 6
	jne .Le8414
	vcvttsd2si eax, xmm0
	test eax, eax
	jle .Le8349
	lea r15, [rip + library_894fb0]
	lea r13, [rip + library_897520]
	mov eax, eax
	xor r14d, r14d
	mov qword ptr [rbp - 80], rax
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Le8280:
	lea r12, [r14 + 1]
	mov rdi, rbx
	mov esi, 11
	mov edx, r12d
	.byte 0x67,0xe8,0x6b,0xd0,0x7a,0x00
	mov rdi, rbx
	mov esi, 4294967295
	.byte 0x67,0xe8,0x9d,0xb8,0x7a,0x00
	cmp eax, 6
	jne .Le83e7
	mov rdi, rbx
	mov esi, 4294967295
	lea rdx, [rip + plugin_api_text_a9472f]
	call r15
	mov rdi, rbx
	mov esi, 4294967294
	lea rdx, [rip + aY]
	call r15
	mov rdi, rbx
	mov esi, 4294967294
	call r13
	mov rdi, rbx
	mov esi, 4294967295
	vmovapd xmmword ptr [rbp - 64], xmm0
	call r13
	vmovapd xmm4, xmmword ptr [rbp - 64]
	vmovapd xmm3, xmmword ptr [rip + block_ab5910]
	vmovsd xmm2, qword ptr [rip + plugin_api_long_aeea48]
	vandpd xmm1, xmm4, xmm3
	vucomisd xmm2, xmm1
	jb .Le83de
	vandpd xmm1, xmm0, xmm3
	vucomisd xmm2, xmm1
	jb .Le83de
	vunpcklpd xmm0, xmm4, xmm0
	mov rdi, rbx
	mov esi, 4294967292
	vcvtpd2ps xmm0, xmm0
	vmovlpd qword ptr [rbp + 8*r14 - 224], xmm0
	.byte 0x67,0xe8,0x64,0xb3,0x7a,0x00
	mov r14, r12
	cmp qword ptr [rbp - 80], r12
	jne .Le8280
.Le8349:
	mov rdx, qword ptr [rbp - 96]
	mov eax, dword ptr [rdx + 528]
	lea ecx, [rax + 1]
	imul rax, rax, 108
	mov dword ptr [rdx + 528], ecx
	vmovups ymm0, ymmword ptr [rbp - 252]
	vmovups ymm1, ymmword ptr [rbp - 220]
	vmovups ymm2, ymmword ptr [rbp - 188]
	vmovups ymm3, ymmword ptr [rbp - 176]
	vmovups ymmword ptr [rdx + rax + 608], ymm3
	vmovups ymmword ptr [rdx + rax + 596], ymm2
	vmovups ymmword ptr [rdx + rax + 564], ymm1
	vmovups ymmword ptr [rdx + rax + 532], ymm0
	xor eax, eax
	add rsp, 280
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
.Le83bb:
	lea rsi, [rip + aHudValueOutOfR]
	jmp .Le843a
.Le83c4:
	mov edx, r8d
	xor esi, esi
	call qword ptr [rip + memset_ptr]
.Le83cf:
	mov rsi, qword ptr [rbp - 128]
	jmp .Le843a
.Le83d5:
	lea rsi, [rip + aInvalidHudColo]
	jmp .Le843a
.Le83de:
	lea rsi, [rip + aHudPointOutOfR]
	jmp .Le843a
.Le83e7:
	lea rsi, [rip + aMissingHudPoin]
	jmp .Le843a
.Le83f0:
	lea rsi, [rip + aHudFrameUnavai]
	jmp .Le843a
.Le83f9:
	lea rsi, [rip + aInvalidHudImag]
	jmp .Le843a
.Le8402:
	lea rsi, [rip + aInvalidHudText_0]
	jmp .Le843a
.Le840b:
	lea rsi, [rip + aInvalidHudPrim]
	jmp .Le843a
.Le8414:
	lea rsi, [rip + aInvalidHudPath]
	jmp .Le843a
.Le841d:
	lea rax, [rip + aHudTextureBudg]
	mov qword ptr [rbp - 128], rax
	jmp .Le83cf
.Le842a:
	lea rsi, [rip + aDrawingDenied]
	jmp .Le843a
.Le8433:
	lea rsi, [rip + aInvalidHudText_1]
.Le843a:
	mov rdi, rbx
	xor eax, eax
	vzeroupper
	.byte 0x67,0xe8,0xc8,0xec,0x7a,0x00
	ud2
	int3
	int3
	int3
	int3
	int3
	int3
	.size lua_draw_hud, . - lua_draw_hud
.endif

// Registers the one function called when the script stops.
.ifndef FROM_C_lua_set_stop_callback
	.section .text.lua_set_stop_callback,"ax",@progbits
	.globl lua_set_stop_callback
	.type lua_set_stop_callback,@function
lua_set_stop_callback:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov rbx, rdi
	.byte 0x67,0xe8,0x30,0xeb,0x7a,0x00
	mov r14, qword ptr [rax]
	mov rdi, rbx
	mov esi, 1
	mov edx, 7
	.byte 0x67,0xe8,0x2a,0xf0,0x7a,0x00
	mov rdi, rbx
	.byte 0x67,0xe8,0x11,0xb2,0x7a,0x00
	cmp eax, 1
	jne .Le84aa
	cmp dword ptr [r14 + 316], 0
	jne .Le84b3
	mov rdi, rbx
	mov esi, 1
	.byte 0x67,0xe8,0xe4,0xe9,0x7a,0x00
	mov dword ptr [r14 + 316], eax
	xor eax, eax
	pop rbx
	pop r14
	pop rbp
	ret
.Le84aa:
	lea rsi, [rip + aExpectedOneSto]
	jmp .Le84ba
.Le84b3:
	lea rsi, [rip + aStopCallbackAl]
.Le84ba:
	mov rdi, rbx
	xor eax, eax
	.byte 0x67,0xe8,0x4b,0xec,0x7a,0x00
	ud2
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size lua_set_stop_callback, . - lua_set_stop_callback
.endif

// Lists, reads or commits a script's saved values with permission checks.
.ifndef FROM_C_lua_access_plugin_store
	.section .text.lua_access_plugin_store,"ax",@progbits
	.globl lua_access_plugin_store
	.type lua_access_plugin_store,@function
lua_access_plugin_store:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov rbx, rdi
	.byte 0x67,0xe8,0xa6,0xea,0x7a,0x00
	mov rax, qword ptr [rax]
	mov r12, qword ptr [rax + 8]
	cmp qword ptr [r12 + 25024], 0
	je .Le85ac
	cmp dword ptr [r12 + 524], 2
	jne .Le85ac
	mov rdi, rbx
	mov esi, 1
	xor edx, edx
	.byte 0x67,0xe8,0xb1,0xee,0x7a,0x00
	lea rsi, [rip + aCommit]
	mov rdi, rax
	mov r15, rax
	call qword ptr [rip + strcmp_ptr]
	xor ecx, ecx
	test eax, eax
	sete cl
	shl ecx, 10
	add ecx, 1024
	test dword ptr [r12 + 24860], ecx
	je .Le85ac
	lea rsi, [rip + aKeys]
	mov rdi, r15
	mov r13d, eax
	call qword ptr [rip + strcmp_ptr]
	test eax, eax
	je .Le85d9
	lea rdx, [rbp - 56]
	mov rdi, rbx
	mov esi, 2
	.byte 0x67,0xe8,0x5b,0xee,0x7a,0x00
	mov rdx, qword ptr [rbp - 56]
	mov r14, rax
	lea rax, [rdx - 65]
	cmp rax, -64
	jb .Le859a
	mov rdi, r14
	xor esi, esi
	call qword ptr [rip + memchr_ptr]
	test rax, rax
	je .Le8650
.Le859a:
	mov rdi, rbx
	.byte 0x67,0xe8,0x7d,0xbe,0x7a,0x00
	lea rsi, [rip + aInvalidArgumen]
	jmp .Le85bc
.Le85ac:
	mov rdi, rbx
	.byte 0x67,0xe8,0x6b,0xbe,0x7a,0x00
	lea rsi, [rip + aDenied]
.Le85bc:
	mov rdi, rbx
.Le85bf:
	.byte 0x67,0xe8,0x2b,0xc3,0x7a,0x00
	mov eax, 2
.Le85ca:
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.Le85d9:
	mov esi, dword ptr [r12 + 25004]
	mov rdi, rbx
	xor edx, edx
	.byte 0x67,0xe8,0x44,0xce,0x7a,0x00
	cmp dword ptr [r12 + 25004], 0
	mov eax, 1
	je .Le85ca
	lea r13, [rip + library_895ae0]
	xor r14d, r14d
	xor r15d, r15d
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.Le8610:
	mov rsi, qword ptr [r12 + 25008]
	mov rdi, rbx
	add rsi, r15
	.byte 0x67,0xe8,0xcc,0xc2,0x7a,0x00
	inc r14
	mov rdi, rbx
	mov esi, 4294967294
	mov edx, r14d
	call r13
	mov eax, dword ptr [r12 + 25004]
	add r15, 96
	cmp r14, rax
	jb .Le8610
.Le8646:
	mov eax, 1
	jmp .Le85ca
.Le8650:
	test r13d, r13d
	je .Le86b0
	lea rsi, [rip + aGet]
	mov rdi, r15
	call qword ptr [rip + strcmp_ptr]
	test eax, eax
	jne .Le859a
	mov r13d, dword ptr [r12 + 25004]
	xor eax, eax
	test r13, r13
	je .Le85ca
	mov r15, qword ptr [r12 + 25008]
	mov r12, qword ptr [rip + strcmp_ptr]
.Le868f:
	mov rdi, r15
	mov rsi, r14
	call r12
	test eax, eax
	je .Le8750
	add r15, 96
	dec r13
	jne .Le868f
	xor eax, eax
	jmp .Le85ca
.Le86b0:
	mov rdi, rbx
	mov esi, 3
	mov qword ptr [rbp - 48], 0
	.byte 0x67,0xe8,0x7a,0xb4,0x7a,0x00
	test eax, eax
	je .Le8746
	lea rdx, [rbp - 48]
	mov rdi, rbx
	mov esi, 3
	.byte 0x67,0xe8,0xf4,0xec,0x7a,0x00
	mov rdi, rbx
	mov esi, 4
	mov r15, rax
	.byte 0x67,0xe8,0x33,0xee,0x7a,0x00
	vucomisd xmm0, qword ptr [rip + long_aee840]
	jb .Le8731
	vmovsd xmm1, qword ptr [rip + plugin_api_long_aeed08]
	vucomisd xmm1, xmm0
	jb .Le8731
	vroundsd xmm1, xmm0, xmm0, 11
	mov rcx, qword ptr [rbp - 48]
	vucomisd xmm0, xmm1
	setp al
	setne dl
	or dl, al
	lea rax, [rcx - 131073]
	cmp rax, -131072
	setb al
	or al, dl
	cmp al, 1
	jne .Le8766
.Le8731:
	mov rdi, rbx
	.byte 0x67,0xe8,0xe6,0xbc,0x7a,0x00
	lea rsi, [rip + aLimit]
	jmp .Le85bc
.Le8746:
	xor ecx, ecx
	xor r8d, r8d
	xor r15d, r15d
	jmp .Le8785
.Le8750:
	mov rsi, qword ptr [r15 + 72]
	mov rdx, qword ptr [r15 + 80]
	mov rdi, rbx
	.byte 0x67,0xe8,0x8f,0xc0,0x7a,0x00
	jmp .Le8646
.Le8766:
	vcvttsd2si rax, xmm0
	vsubsd xmm0, xmm0, qword ptr [rip + long_aee8b8]
	mov rdx, rax
	sar rdx, 63
	vcvttsd2si r8, xmm0
	and r8, rdx
	or r8, rax
.Le8785:
	lea rdi, [r12 + 24872]
	mov rsi, r14
	mov rdx, r15
	call qword ptr [r12 + 25024]
	test eax, eax
	js .Le87af
	mov rdi, rbx
	mov esi, eax
	.byte 0x67,0xe8,0x06,0xc5,0x7a,0x00
	jmp .Le8646
.Le87af:
	cmp eax, -2
	mov rdi, rbx
	lea rax, [rip + aLimit]
	lea r14, [rip + aIo]
	cmove r14, rax
	.byte 0x67,0xe8,0x53,0xbc,0x7a,0x00
	mov rdi, rbx
	mov rsi, r14
	jmp .Le85bf
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size lua_access_plugin_store, . - lua_access_plugin_store
.endif

// Returns how many bytes a string takes when written as escaped JSON.
.ifndef FROM_C_lua_get_json_string_size
	.section .text.lua_get_json_string_size,"ax",@progbits
	.globl lua_get_json_string_size
	.type lua_get_json_string_size,@function
lua_get_json_string_size:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 16
	lea rdx, [rbp - 24]
	mov esi, 1
	mov r14, rdi
	mov ebx, 1
	.byte 0x67,0xe8,0xce,0xeb,0x7a,0x00
	mov rcx, qword ptr [rbp - 24]
	test rcx, rcx
	je .Le8887
	mov edx, 2
	xor esi, esi
	movabs rdi, 17179883264
	jmp .Le8837
	.byte 0x66,0x90
.Le8820:
	bt rdi, r8
	mov r9d, 2
	jae .Le8844
.Le882c:
	add rdx, r9
	inc rsi
	cmp rcx, rsi
	je .Le8867
.Le8837:
	movzx r8d, byte ptr [rax + rsi]
	cmp r8, 34
	jbe .Le8820
	jmp .Le8849
.Le8844:
	test r8, r8
	je .Le88a3
.Le8849:
	mov r9d, 2
	cmp r8d, 92
	je .Le882c
	xor r9d, r9d
	cmp r8b, 32
	setb r9b
	lea r9, [r9 + 4*r9 + 1]
	jmp .Le882c
.Le8867:
	vmovq xmm0, rdx
	.byte 0xc5,0xf9,0x62,0x05,0xdc,0xda,0x9c,0x00
	vsubpd xmm0, xmm0, xmmword ptr [rip + block_ab58e0]
	vshufpd xmm1, xmm0, xmm0, 1
	vaddsd xmm0, xmm1, xmm0
	jmp .Le888f
.Le8887:
	vmovsd xmm0, qword ptr [rip + plugin_api_long_aee518]
.Le888f:
	mov rdi, r14
	.byte 0x67,0xe8,0x38,0xbc,0x7a,0x00
.Le8898:
	mov eax, ebx
	add rsp, 16
	pop rbx
	pop r14
	pop rbp
	ret
.Le88a3:
	xor ebx, ebx
	jmp .Le8898
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size lua_get_json_string_size, . - lua_get_json_string_size
.endif

// Checks permission and requests a named action such as healing or teleporting.
.ifndef FROM_C_lua_request_game_action
	.section .text.lua_request_game_action,"ax",@progbits
	.globl lua_request_game_action
	.type lua_request_game_action,@function
lua_request_game_action:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 56
	mov rbx, rdi
	.byte 0x67,0xe8,0xc6,0xe6,0x7a,0x00
	mov rax, qword ptr [rax]
	lea rdx, [rbp - 88]
	mov rdi, rbx
	mov esi, 1
	mov r12, qword ptr [rax + 8]
	.byte 0x67,0xe8,0xed,0xea,0x7a,0x00
	mov rdx, qword ptr [rbp - 88]
	lea rcx, [rdx - 11]
	cmp rcx, 14
	ja .Le8ad5
	lea rsi, [rip + jpt_E8903]
	movsxd rcx, dword ptr [rsi + 4*rcx]
	add rcx, rsi
	jmp rcx
	lea rsi, [rip + aPlayerHeal]
	mov rdi, rax
	call qword ptr [rip + memcmp_ptr]
	test eax, eax
	jne .Le8ad5
	mov r14d, 2
	jmp .Le8a18
	lea rsi, [rip + aPlayerSuppress]
	mov rdi, rax
	call qword ptr [rip + memcmp_ptr]
	test eax, eax
	jne .Le8ad5
	mov r14d, 5
	jmp .Le8a18
	lea rsi, [rip + aWorldAdvance_0]
	mov rdi, rax
	call qword ptr [rip + memcmp_ptr]
	test eax, eax
	jne .Le8ad5
	mov r14d, 3
	mov esi, 4
	lea r15, [rip + aConflict]
	jmp .Le8a24
	lea rsi, [rip + aPlayerTeleport]
	mov rdi, rax
	call qword ptr [rip + memcmp_ptr]
	test eax, eax
	jne .Le8ad5
	xor edi, edi
	mov r13b, 1
	mov esi, 1
	lea r15, [rip + aBusy]
	xor r14d, r14d
	cmp dword ptr [r12 + 524], 2
	je .Le8a38
	jmp .Le8b10
	lea rsi, [rip + aVehicleRepair]
	mov rdi, rax
	call qword ptr [rip + memcmp_ptr]
	test eax, eax
	jne .Le8ad5
	mov r14d, 1
	mov dil, 1
	mov esi, 4
	lea r15, [rip + aBusy]
	mov r13b, 1
	cmp dword ptr [r12 + 524], 2
	je .Le8a38
	jmp .Le8b10
	lea rsi, [rip + aWorldSlowmotio]
	mov rdi, rax
	call qword ptr [rip + memcmp_ptr]
	test eax, eax
	jne .Le8ad5
	mov r14d, 6
.Le8a18:
	mov esi, 4
	lea r15, [rip + aBusy]
.Le8a24:
	xor edi, edi
	xor r13d, r13d
	cmp dword ptr [r12 + 524], 2
	jne .Le8b10
.Le8a38:
	mov edx, r14d
	lea rcx, [rip + plugin_api_data_b4d1a0]
	mov eax, dword ptr [r12 + 24860]
	andn eax, eax, dword ptr [rcx + 4*rdx]
	jne .Le8b10
	mov rax, qword ptr [r12 + 432]
	cmp dword ptr [rax + 56], 0
	je .Le8b89
	mov rcx, qword ptr [r12 + 440]
	cmp dword ptr [rcx + 76], 0
	je .Le8b89
	cmp dword ptr [rcx + 4], 0
	je .Le8b89
	cmp dword ptr [rax + 48], 0
	jle .Le8b89
	mov dword ptr [rbp - 56], edi
	mov edi, r14d
	mov dword ptr [rbp - 60], esi
	mov qword ptr [rbp - 48], rcx
	mov qword ptr [rbp - 72], rax
	mov qword ptr [rbp - 80], rdx
	.byte 0x67,0xe8,0xd7,0x76,0xff,0xff
	test eax, eax
	je .Le8b22
	mov rdi, rbx
	.byte 0x67,0xe8,0x6a,0xb9,0x7a,0x00
	mov rdi, rbx
	mov rsi, r15
	jmp .Le8b9c
	lea rsi, [rip + aPlayerInvincib]
	mov rdi, rax
	call qword ptr [rip + memcmp_ptr]
	test eax, eax
	je .Le8aea
.Le8ad5:
	mov rdi, rbx
	.byte 0x67,0xe8,0x42,0xb9,0x7a,0x00
	lea rsi, [rip + aUnsupported]
	jmp .Le8b99
.Le8aea:
	mov esi, 4
	lea r15, [rip + aBusy]
	xor edi, edi
	xor r13d, r13d
	mov r14d, 4
	cmp dword ptr [r12 + 524], 2
	je .Le8a38
.Le8b10:
	mov rdi, rbx
	.byte 0x67,0xe8,0x07,0xb9,0x7a,0x00
	lea rsi, [rip + aDenied]
	jmp .Le8b99
.Le8b22:
	test r13b, r13b
	je .Le8b4f
	mov rax, qword ptr [rbp - 48]
	cmp dword ptr [rax + 64], 0
	je .Le8bb6
	cmp dword ptr [rax + 72], 0
	mov ecx, dword ptr [rbp - 56]
	je .Le8c77
	test cl, cl
	je .Le8bce
	jmp .Le8c07
.Le8b4f:
	add r14d, -2
	lea rax, [rip + jpt_E8B61]
	movsxd rcx, dword ptr [rax + 4*r14]
	add rcx, rax
	jmp rcx
	mov rax, qword ptr [rbp - 48]
	mov eax, dword ptr [rax + 8]
	test eax, eax
	jle .Le8b89
	mov rcx, qword ptr [rbp - 72]
	cmp dword ptr [rcx + 48], eax
	jge .Le8cf6
	or byte ptr [r12 + 464], 8
	jmp .Le8cf6
.Le8b89:
	mov rdi, rbx
	.byte 0x67,0xe8,0x8e,0xb8,0x7a,0x00
	lea rsi, [rip + aNotReady]
.Le8b99:
	mov rdi, rbx
.Le8b9c:
	.byte 0x67,0xe8,0x4e,0xbd,0x7a,0x00
	mov eax, 2
.Le8ba7:
	add rsp, 56
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.Le8bb6:
	cmp byte ptr [rbp - 56], 0
	je .Le8bce
	mov rdi, rbx
	.byte 0x67,0xe8,0x5b,0xb8,0x7a,0x00
	lea rsi, [rip + aStaleHandle]
	jmp .Le8b99
.Le8bce:
	cmp dword ptr [rax + 52], 0
	je .Le8c62
	vmovss xmm1, dword ptr [rax + 40]
	vbroadcastss xmm0, dword ptr [rip + int_aee1b8]
	vandps xmm2, xmm1, xmm0
	vmovss xmm1, dword ptr [rip + int_aee0f8]
	vucomiss xmm1, xmm2
	jbe .Le8c62
	vmovss xmm2, dword ptr [rax + 44]
	vandps xmm0, xmm2, xmm0
	vucomiss xmm1, xmm0
	jbe .Le8c62
.Le8c07:
	.byte 0x67,0xe8,0x23,0x75,0xff,0xff
	test eax, eax
	je .Le8dac
	mov dword ptr [r12 + 476], eax
	mov eax, dword ptr [rbp - 60]
	mov rcx, qword ptr [rbp - 48]
	mov dword ptr [r12 + 480], eax
	mov eax, dword ptr [rcx + 4]
	mov dword ptr [r12 + 484], eax
	mov eax, dword ptr [rcx + 64]
	mov dword ptr [r12 + 488], eax
	mov dword ptr [r12 + 508], 1
	vmovsd xmm0, qword ptr [rcx + 40]
	vmovsd qword ptr [r12 + 492], xmm0
	jmp .Le8cf6
.Le8c62:
	mov rdi, rbx
	.byte 0x67,0xe8,0xb5,0xb7,0x7a,0x00
	lea rsi, [rip + aNotFound]
	jmp .Le8b99
.Le8c77:
	mov rdi, rbx
	.byte 0x67,0xe8,0xa0,0xb7,0x7a,0x00
	lea rsi, [rip + aNotOwned]
	jmp .Le8b99
	mov rdi, rbx
	mov esi, 2
	.byte 0x67,0xe8,0x86,0xe8,0x7a,0x00
	vucomisd xmm0, qword ptr [rip + plugin_api_long_aee670]
	jb .Le8d97
	vmovsd xmm1, qword ptr [rip + long_aee840]
	vucomisd xmm1, xmm0
	jb .Le8d97
	vmovsd xmm1, qword ptr [rip + long_aee9c8]
	xor ecx, ecx
	.byte 0xc4,0xe2,0xf9,0xa9,0x0d,0xf3,0x5c,0xa0,0x00
	vcvttsd2si rax, xmm1
	cmp eax, 100
	cmovb ecx, eax
	mov dword ptr [r12 + 468], ecx
	jmp .Le8cf6
	or byte ptr [r12 + 464], 1
	jmp .Le8cf6
	or byte ptr [r12 + 464], 2
.Le8cf6:
	mov ecx, dword ptr [r12 + 24864]
	mov rsi, qword ptr [rbp - 48]
	mov rdi, qword ptr [rbp - 72]
	mov r8, qword ptr [rbp - 80]
	lea rax, [r12 + 24748]
	lea edx, [rcx + 1]
	cmp edx, 1
	adc ecx, 1
	shl r8d, 4
	mov dword ptr [r12 + 24864], ecx
	mov edx, dword ptr [rsi + 4]
	mov esi, dword ptr [rsi + 64]
	mov edi, dword ptr [rdi + 4]
	mov dword ptr [rax + r8], ecx
	mov dword ptr [rax + r8 + 4], edx
	mov dword ptr [rax + r8 + 8], esi
	mov dword ptr [rax + r8 + 12], edi
	mov rdi, rbx
	mov eax, dword ptr [r12 + 24864]
	vcvtsi2sd xmm0, xmm15, rax
	.byte 0x67,0xe8,0x77,0xb7,0x7a,0x00
	mov eax, 1
	jmp .Le8ba7
	mov rdi, rbx
	mov esi, 2
	.byte 0x67,0xe8,0xaf,0xe7,0x7a,0x00
	vucomisd xmm0, qword ptr [rip + long_aee840]
	jb .Le8d97
	vmovsd xmm1, qword ptr [rip + plugin_api_long_aeef10]
	vucomisd xmm1, xmm0
	jb .Le8d97
	vroundsd xmm1, xmm0, xmm0, 11
	vucomisd xmm0, xmm1
	jne .Le8d97
	jnp .Le8dc1
.Le8d97:
	mov rdi, rbx
	.byte 0x67,0xe8,0x80,0xb6,0x7a,0x00
	lea rsi, [rip + aInvalidArgumen]
	jmp .Le8b99
.Le8dac:
	mov rdi, rbx
	.byte 0x67,0xe8,0x6b,0xb6,0x7a,0x00
	lea rsi, [rip + aBusy]
	jmp .Le8b99
.Le8dc1:
	vmovsd qword ptr [rbp - 56], xmm0
	.byte 0x67,0xe8,0x64,0x73,0xff,0xff
	test eax, eax
	je .Le8e12
	vcvttsd2si rcx, qword ptr [rbp - 56]
	mov dword ptr [r12 + 476], eax
	mov rax, qword ptr [rbp - 48]
	mov dword ptr [r12 + 480], 5
	mov eax, dword ptr [rax + 4]
	mov dword ptr [r12 + 484], eax
	mov dword ptr [r12 + 488], ecx
	mov dword ptr [r12 + 508], 0
	jmp .Le8cf6
.Le8e12:
	mov rdi, rbx
	.byte 0x67,0xe8,0x05,0xb6,0x7a,0x00
	lea rsi, [rip + aConflict]
	jmp .Le8b99
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size lua_request_game_action, . - lua_request_game_action
.endif

// Returns the state or error code of a script's action handle.
.ifndef FROM_C_lua_poll_action
	.section .text.lua_poll_action,"ax",@progbits
	.globl lua_poll_action
	.type lua_poll_action,@function
lua_poll_action:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov r15, rdi
	.byte 0x67,0xe8,0x46,0xe1,0x7a,0x00
	mov rax, qword ptr [rax]
	mov rdi, r15
	mov esi, 1
	mov r12, qword ptr [rax + 8]
	.byte 0x67,0xe8,0xc1,0xe6,0x7a,0x00
	mov eax, dword ptr [r12 + 24748]
	vcvtsi2sd xmm1, xmm15, rax
	test eax, eax
	setne cl
	vucomisd xmm0, xmm1
	setnp dl
	sete al
	xor r9d, r9d
	and al, dl
	and al, cl
	mov cl, 1
	je .Le8e93
	xor edx, edx
	mov sil, 1
	xor r10d, r10d
	jmp .Le8f94
.Le8e93:
	mov edx, dword ptr [r12 + 24764]
	test edx, edx
	je .Le8ebf
	vcvtsi2sd xmm1, xmm15, rdx
	vucomisd xmm0, xmm1
	jne .Le8ebf
	jp .Le8ebf
	xor r9d, r9d
	xor edx, edx
	mov sil, 1
	mov r10d, 1
	jmp .Le8f94
.Le8ebf:
	mov ecx, dword ptr [r12 + 24780]
	test ecx, ecx
	je .Le8eed
	vcvtsi2sd xmm1, xmm15, rcx
	vucomisd xmm0, xmm1
	jne .Le8eed
	jp .Le8eed
	xor r9d, r9d
	mov r10d, 2
	mov dl, 1
	xor ecx, ecx
	mov sil, 1
	jmp .Le8f94
.Le8eed:
	mov ecx, dword ptr [r12 + 24796]
	test ecx, ecx
	je .Le8f18
	vcvtsi2sd xmm1, xmm15, rcx
	vucomisd xmm0, xmm1
	jne .Le8f18
	jp .Le8f18
	xor ecx, ecx
	mov r10d, 3
	mov r9b, 1
	xor edx, edx
	mov sil, 1
	jmp .Le8f94
.Le8f18:
	mov ecx, dword ptr [r12 + 24812]
	test ecx, ecx
	je .Le8f3c
	vcvtsi2sd xmm1, xmm15, rcx
	vucomisd xmm0, xmm1
	jne .Le8f3c
	jp .Le8f3c
	xor r9d, r9d
	mov r10d, 4
	jmp .Le8f8e
.Le8f3c:
	mov ecx, dword ptr [r12 + 24828]
	test ecx, ecx
	je .Le8f60
	vcvtsi2sd xmm1, xmm15, rcx
	vucomisd xmm0, xmm1
	jne .Le8f60
	jp .Le8f60
	xor r9d, r9d
	mov r10d, 5
	jmp .Le8f8e
.Le8f60:
	mov ecx, dword ptr [r12 + 24844]
	test ecx, ecx
	je .Le91b4
	vcvtsi2sd xmm1, xmm15, rcx
	vucomisd xmm0, xmm1
	jne .Le91b4
	jp .Le91b4
	xor r9d, r9d
	mov r10d, 6
.Le8f8e:
	xor ecx, ecx
	xor edx, edx
	xor esi, esi
.Le8f94:
	mov rbx, qword ptr [r12 + 432]
	mov r13d, r10d
	lea rdi, [r12 + 24748]
	lea r11, [rip + aCancelled]
	shl r13d, 4
	add r13, rdi
	cmp dword ptr [rbx + 56], 0
	je .Le9244
	mov r14, qword ptr [r12 + 440]
	cmp dword ptr [r14 + 76], 0
	je .Le9244
	mov edi, dword ptr [r14 + 4]
	cmp edi, dword ptr [r13 + 4]
	jne .Le9244
	mov edi, dword ptr [rbx + 48]
	test edi, edi
	jle .Le9244
	mov qword ptr [rbp - 48], r15
	xor r15d, r15d
	mov r8d, dword ptr [r13 + 12]
	cmp r8d, dword ptr [rbx + 4]
	je .Le9328
	test r9b, r9b
	je .Le905c
	mov eax, dword ptr [r14 + 28]
	cmp eax, dword ptr [r12 + 476]
	jne .Le9328
	mov r15d, dword ptr [r14 + 32]
	lea eax, [r15 + 4]
	cmp eax, 5
	ja .Le91f1
	lea rcx, [rip + jpt_E9036]
	movsxd rax, dword ptr [rcx + 4*rax]
	add rax, rcx
	jmp rax
	mov ecx, r10d
	lea rdx, [rip + jpt_E905A]
	lea r11, [rip + aTimeout_0]
	mov r15, qword ptr [rbp - 48]
	movsxd rcx, dword ptr [rdx + 4*rcx]
	test r11, r11
	setne al
	add rcx, rdx
	jmp rcx
.Le905c:
	test cl, cl
	je .Le918f
	mov ecx, dword ptr [r13 + 8]
	cmp ecx, dword ptr [r14 + 64]
	jne .Le9240
	test ecx, ecx
	je .Le9081
	cmp dword ptr [r14 + 72], 0
	je .Le9240
.Le9081:
	mov ecx, dword ptr [r14 + 28]
	cmp ecx, dword ptr [r12 + 476]
	jne .Le9328
	mov r15d, dword ptr [r14 + 32]
	test r15d, r15d
	je .Le9328
	cmp r15d, 1
	jne .Le9288
	cmp dword ptr [r12 + 480], 1
	mov r15, qword ptr [rbp - 48]
	jne .Le933a
	cmp dword ptr [r14 + 52], 0
	je .Le9244
	vmovss xmm0, dword ptr [r14 + 40]
	vucomiss xmm0, dword ptr [r12 + 492]
	jne .Le9244
	jp .Le9244
	vmovss xmm0, dword ptr [r14 + 44]
	vucomiss xmm0, dword ptr [r12 + 496]
	jne .Le9244
	jp .Le9244
	vmovss xmm0, dword ptr [r14 + 36]
	mov dword ptr [rbp - 52], r10d
	mov dword ptr [rbp - 56], r9d
	vucomiss xmm0, dword ptr [rip + plugin_api_int_aeda24]
	jbe .Le9349
	vmovss xmm1, dword ptr [rip + plugin_api_int_aeda7c]
	mov r15, qword ptr [rbp - 48]
	mov r9d, dword ptr [rbp - 56]
	mov r10d, dword ptr [rbp - 52]
	vucomiss xmm1, xmm0
	jbe .Le9244
	mov dword ptr [r12 + 476], 0
	.byte 0x67,0xe8,0xe4,0x6f,0xff,0xff
	mov dword ptr [r12 + 476], eax
	test eax, eax
	je .Le9342
	mov dword ptr [r12 + 480], 2
	xor r15d, r15d
	vmovss xmm0, dword ptr [r14 + 36]
	vaddss xmm0, xmm0, dword ptr [rip + int_aedad8]
	vmovss dword ptr [r12 + 500], xmm0
	mov eax, dword ptr [rbx + 4]
	mov dword ptr [r13 + 12], eax
	jmp .Le9328
.Le918f:
	test dl, dl
	je .Le91cc
	mov eax, dword ptr [r14 + 8]
	test eax, eax
	setle cl
	cmp edi, eax
	setl al
	xor r15d, r15d
	or al, cl
	jne .Le9328
	xor r11d, r11d
	jmp .Le9240
.Le91b4:
	mov rdi, r15
	.byte 0x67,0xe8,0x63,0xb2,0x7a,0x00
	lea rsi, [rip + aStaleHandle]
	mov rdi, r15
	jmp .Le9306
.Le91cc:
	mov r15, qword ptr [rbp - 48]
	test sil, sil
	je .Le9314
	mov eax, r10d
	lea rcx, [rip + jpt_E905A]
	xor r11d, r11d
	movsxd rdx, dword ptr [rcx + 4*rax]
	xor eax, eax
	add rdx, rcx
	jmp rdx
.Le91f1:
	mov ecx, r10d
	lea rdx, [rip + jpt_E905A]
	lea r11, [rip + aNotReady]
	mov r15, qword ptr [rbp - 48]
	movsxd rcx, dword ptr [rdx + 4*rcx]
	test r11, r11
	setne al
	add rcx, rdx
	jmp rcx
	mov ecx, r10d
	lea rdx, [rip + jpt_E905A]
	lea r11, [rip + aInvalidArgumen]
	mov r15, qword ptr [rbp - 48]
	movsxd rcx, dword ptr [rdx + 4*rcx]
	test r11, r11
	setne al
	add rcx, rdx
	jmp rcx
	lea r11, [rip + aConflict]
.Le9240:
	mov r15, qword ptr [rbp - 48]
.Le9244:
	mov ecx, r10d
	lea rdx, [rip + jpt_E905A]
	test r11, r11
	movsxd rcx, dword ptr [rdx + 4*rcx]
	setne al
	add rcx, rdx
	jmp rcx
	mov dword ptr [r12 + 508], 0
	mov qword ptr [r12 + 476], 0
	test r9b, r9b
	je .Le92e6
	mov dword ptr [r12 + 488], 0
	jmp .Le92e6
.Le9288:
	lea rcx, [rip + aNotFound]
	lea r11, [rip + aNotReady]
	test al, al
	lea rdx, [rip + jpt_E905A]
	mov r15, qword ptr [rbp - 48]
	cmovne r11, rcx
	mov ecx, r10d
	movsxd rcx, dword ptr [rdx + 4*rcx]
	test r11, r11
	setne al
	add rcx, rdx
	jmp rcx
	and byte ptr [r12 + 464], -9
	jmp .Le92e6
	and byte ptr [r12 + 464], -3
	jmp .Le92e6
	mov dword ptr [r12 + 468], 0
	jmp .Le92e6
	and byte ptr [r12 + 464], -2
.Le92e6:
	vxorpd xmm0, xmm0, xmm0
	vmovupd xmmword ptr [r13], xmm0
	test al, al
	je .Le9314
	mov rdi, r15
	mov rbx, r11
	.byte 0x67,0xe8,0x20,0xb1,0x7a,0x00
	mov rdi, r15
	mov rsi, rbx
.Le9306:
	.byte 0x67,0xe8,0xe4,0xb5,0x7a,0x00
	mov r15d, 2
	jmp .Le9328
.Le9314:
	mov rdi, r15
	mov esi, 1
	mov r15d, 1
	.byte 0x67,0xe8,0x88,0xb9,0x7a,0x00
.Le9328:
	mov eax, r15d
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.Le933a:
	xor r11d, r11d
	jmp .Le9244
.Le9342:
	lea r11, [rip + aBusy]
.Le9349:
	mov r15, qword ptr [rbp - 48]
	mov r9d, dword ptr [rbp - 56]
	mov r10d, dword ptr [rbp - 52]
	jmp .Le9244
	int3
	int3
	int3
	int3
	int3
	int3
	.size lua_poll_action, . - lua_poll_action
.endif

// Releases the action or effect that a script handle stands for.
.ifndef FROM_C_lua_release_action
	.section .text.lua_release_action,"ax",@progbits
	.globl lua_release_action
	.type lua_release_action,@function
lua_release_action:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov rbx, rdi
	.byte 0x67,0xe8,0x20,0xdc,0x7a,0x00
	mov rax, qword ptr [rax]
	mov rdi, rbx
	mov esi, 1
	mov r14, qword ptr [rax + 8]
	.byte 0x67,0xe8,0x9b,0xe1,0x7a,0x00
	mov eax, dword ptr [r14 + 24748]
	test eax, eax
	je .Le93a1
	vcvtsi2sd xmm1, xmm15, rax
	vucomisd xmm0, xmm1
	jne .Le93a1
	jp .Le93a1
	xor eax, eax
	jmp .Le93be
.Le93a1:
	mov eax, dword ptr [r14 + 24764]
	test eax, eax
	je .Le9400
	vcvtsi2sd xmm1, xmm15, rax
	mov eax, 1
	vucomisd xmm0, xmm1
	jne .Le9400
	jp .Le9400
.Le93be:
	mov dword ptr [r14 + 508], 0
	mov qword ptr [r14 + 476], 0
.Le93d4:
	mov esi, 1
	add r14, 24748
	shl eax, 4
	vxorpd xmm0, xmm0, xmm0
	vmovupd xmmword ptr [r14 + rax], xmm0
.Le93ed:
	mov rdi, rbx
	.byte 0x67,0xe8,0xba,0xb8,0x7a,0x00
	mov eax, 1
	pop rbx
	pop r14
	pop rbp
	ret
.Le9400:
	mov eax, dword ptr [r14 + 24780]
	test eax, eax
	je .Le9427
	vcvtsi2sd xmm1, xmm15, rax
	vucomisd xmm0, xmm1
	jne .Le9427
	jp .Le9427
	and byte ptr [r14 + 464], -9
	mov eax, 2
	jmp .Le93d4
.Le9427:
	mov eax, dword ptr [r14 + 24796]
	test eax, eax
	je .Le946a
	vcvtsi2sd xmm1, xmm15, rax
	vucomisd xmm0, xmm1
	jne .Le946a
	jp .Le946a
	mov dword ptr [r14 + 508], 0
	mov qword ptr [r14 + 476], 0
	mov dword ptr [r14 + 488], 0
	mov eax, 3
	jmp .Le93d4
.Le946a:
	mov eax, dword ptr [r14 + 24812]
	test eax, eax
	je .Le9494
	vcvtsi2sd xmm1, xmm15, rax
	vucomisd xmm0, xmm1
	jne .Le9494
	jp .Le9494
	and byte ptr [r14 + 464], -2
	mov eax, 4
	jmp .Le93d4
.Le9494:
	mov eax, dword ptr [r14 + 24828]
	test eax, eax
	je .Le94be
	vcvtsi2sd xmm1, xmm15, rax
	vucomisd xmm0, xmm1
	jne .Le94be
	jp .Le94be
	and byte ptr [r14 + 464], -3
	mov eax, 5
	jmp .Le93d4
.Le94be:
	mov eax, dword ptr [r14 + 24844]
	xor esi, esi
	test eax, eax
	je .Le93ed
	vcvtsi2sd xmm1, xmm15, rax
	vucomisd xmm0, xmm1
	jne .Le93ed
	jp .Le93ed
	mov dword ptr [r14 + 468], 0
	mov eax, 6
	jmp .Le93d4
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size lua_release_action, . - lua_release_action
.endif

// Cancels the effect behind a script handle and reports whether it existed.
.ifndef FROM_C_lua_cancel_action
	.section .text.lua_cancel_action,"ax",@progbits
	.globl lua_cancel_action
	.type lua_cancel_action,@function
lua_cancel_action:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov rbx, rdi
	.byte 0x67,0xe8,0x80,0xda,0x7a,0x00
	mov rax, qword ptr [rax]
	mov rdi, rbx
	mov esi, 1
	mov r14, qword ptr [rax + 8]
	.byte 0x67,0xe8,0xfb,0xdf,0x7a,0x00
	mov eax, dword ptr [r14 + 24748]
	xor esi, esi
	test eax, eax
	je .Le9543
	vcvtsi2sd xmm1, xmm15, rax
	vucomisd xmm0, xmm1
	jne .Le9543
	jnp .Le9626
.Le9543:
	mov eax, dword ptr [r14 + 24764]
	test eax, eax
	je .Le955f
	vcvtsi2sd xmm1, xmm15, rax
	vucomisd xmm0, xmm1
	jne .Le955f
	jnp .Le9626
.Le955f:
	mov eax, dword ptr [r14 + 24780]
	test eax, eax
	je .Le957b
	vcvtsi2sd xmm1, xmm15, rax
	vucomisd xmm0, xmm1
	jne .Le957b
	jnp .Le9626
.Le957b:
	mov eax, dword ptr [r14 + 24796]
	test eax, eax
	je .Le9597
	vcvtsi2sd xmm1, xmm15, rax
	vucomisd xmm0, xmm1
	jne .Le9597
	jnp .Le9626
.Le9597:
	mov eax, dword ptr [r14 + 24812]
	test eax, eax
	je .Le95be
	vcvtsi2sd xmm1, xmm15, rax
	vucomisd xmm0, xmm1
	jne .Le95be
	jp .Le95be
	and byte ptr [r14 + 464], -2
	mov eax, 4
	jmp .Le960d
.Le95be:
	mov eax, dword ptr [r14 + 24828]
	test eax, eax
	je .Le95e5
	vcvtsi2sd xmm1, xmm15, rax
	vucomisd xmm0, xmm1
	jne .Le95e5
	jp .Le95e5
	and byte ptr [r14 + 464], -3
	mov eax, 5
	jmp .Le960d
.Le95e5:
	mov eax, dword ptr [r14 + 24844]
	test eax, eax
	je .Le9626
	vcvtsi2sd xmm1, xmm15, rax
	vucomisd xmm0, xmm1
	jne .Le9626
	jp .Le9626
	mov dword ptr [r14 + 468], 0
	mov eax, 6
.Le960d:
	mov esi, 1
	add r14, 24748
	shl eax, 4
	vxorpd xmm0, xmm0, xmm0
	vmovupd xmmword ptr [r14 + rax], xmm0
.Le9626:
	mov rdi, rbx
	.byte 0x67,0xe8,0x81,0xb6,0x7a,0x00
	mov eax, 1
	pop rbx
	pop r14
	pop rbp
	ret
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size lua_cancel_action, . - lua_cancel_action
.endif

// Takes, queries or releases a script's input focus.
.ifndef FROM_C_lua_control_input_focus
	.section .text.lua_control_input_focus,"ax",@progbits
	.globl lua_control_input_focus
	.type lua_control_input_focus,@function
lua_control_input_focus:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov rbx, rdi
	.byte 0x67,0xe8,0x3d,0xd9,0x7a,0x00
	mov rax, qword ptr [rax]
	mov rdi, rbx
	mov esi, 1
	mov r15, qword ptr [rax + 8]
	mov r14, qword ptr [r15 + 448]
	.byte 0x67,0xe8,0x91,0xdf,0x7a,0x00
	cmp dword ptr [r15 + 524], 2
	sete cl
	test r14, r14
	setne dl
	xor esi, esi
	and dl, cl
	cmp dl, 1
	jne .Le975e
	mov ecx, dword ptr [r15 + 24860]
	not ecx
	test ecx, 65600
	jne .Le975e
	cmp eax, 2
	je .Le973a
	cmp eax, 1
	je .Le96d2
	test eax, eax
	jne .Le974b
	cmp qword ptr [r14], r15
	jne .Le975e
	mov qword ptr [r14], 0
.Le96c8:
	mov esi, 1
	jmp .Le975e
.Le96d2:
	cmp qword ptr [r14], 0
	jne .Le975e
	mov rax, qword ptr [r14 + 8]
	test rax, rax
	je .Le96ea
	cmp rax, r15
	jne .Le975e
.Le96ea:
	mov rax, qword ptr [r15 + 432]
	cmp dword ptr [rax + 56], 0
	je .Le975e
	mov rax, qword ptr [r15 + 440]
	cmp dword ptr [rax + 76], 0
	je .Le975e
	cmp dword ptr [rax + 4], 0
	je .Le975e
	cmp dword ptr [rax + 68], 0
	js .Le975e
	mov qword ptr [r14], r15
	lea r15, [rip + library_893fc0]
	mov rdi, rbx
	mov esi, 2
	call r15
	mov rdi, rbx
	mov esi, 3
	mov dword ptr [r14 + 16], eax
	call r15
	mov dword ptr [r14 + 20], eax
	jmp .Le96c8
.Le973a:
	cmp qword ptr [r14], r15
	jne .Le975e
	xor esi, esi
	cmp qword ptr [r14 + 8], r15
	sete sil
	jmp .Le975e
.Le974b:
	lea ecx, [rax - 3]
	cmp ecx, 3
	ja .Le975e
	cmp qword ptr [r14], r15
	jne .Le975e
	cmp qword ptr [r14 + 8], r15
	je .Le9777
.Le975e:
	mov rdi, rbx
	.byte 0x67,0xe8,0x49,0xb5,0x7a,0x00
	mov eax, 1
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
.Le9777:
	cmp dword ptr [r14 + 20], 0
	je .Le975e
	cmp dword ptr [r14 + 24], 0
	jne .Le975e
	mov rcx, qword ptr [r15 + 440]
	mov ecx, dword ptr [rcx + 68]
	test ecx, ecx
	js .Le975e
	mov edx, eax
	lea rdi, [rip + plugin_api_data_ab7cf0]
	test dword ptr [rdi + 4*rdx - 12], ecx
	je .Le975e
	add eax, -2
	mov dword ptr [r14 + 24], eax
	jmp .Le96c8
	int3
	int3
	.size lua_control_input_focus, . - lua_control_input_focus
.endif

// Places, moves, restyles, polls and removes a script's markers.
.ifndef FROM_C_lua_manage_map_marker
	.section .text.lua_manage_map_marker,"ax",@progbits
	.globl lua_manage_map_marker
	.type lua_manage_map_marker,@function
lua_manage_map_marker:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 152
	mov rbx, rdi
	.byte 0x67,0xe8,0xc3,0xd7,0x7a,0x00
	mov rax, qword ptr [rax]
	mov r14, qword ptr [rax + 8]
	cmp dword ptr [r14 + 524], 2
	jne .Le97e8
	test byte ptr [r14 + 24861], 16
	jne .Le97fd
.Le97e8:
	mov rdi, rbx
	.byte 0x67,0xe8,0x2f,0xac,0x7a,0x00
	lea rsi, [rip + aDenied]
	jmp .Le98ab
.Le97fd:
	mov rdi, rbx
	mov esi, 1
	.byte 0x67,0xe8,0x35,0xa3,0x7a,0x00
	cmp eax, 5
	jne .Le989b
	lea rdx, [rbp - 96]
	mov rdi, rbx
	mov esi, 1
	.byte 0x67,0xe8,0x0a,0xa8,0x7a,0x00
	mov rdx, qword ptr [rbp - 96]
	mov r12, rax
	lea rax, [rdx - 1]
	cmp rax, 6
	ja .Le989b
	mov rdi, r12
	xor esi, esi
	call qword ptr [rip + memchr_ptr]
	test rax, rax
	setne al
	test r12, r12
	sete cl
	or cl, al
	jne .Le989b
	mov rdi, rbx
	mov esi, 2
	.byte 0x67,0xe8,0xe0,0xa2,0x7a,0x00
	cmp eax, 3
	jne .Le989b
	mov rdi, rbx
	mov esi, 2
	xor edx, edx
	.byte 0x67,0xe8,0x6b,0xa5,0x7a,0x00
	vxorpd xmm1, xmm1, xmm1
	vucomisd xmm0, xmm1
	jb .Le989b
	vmovsd xmm1, qword ptr [rip + plugin_api_long_aee520]
	vucomisd xmm1, xmm0
	jb .Le989b
	vroundsd xmm1, xmm0, xmm0, 11
	vucomisd xmm0, xmm1
	jne .Le989b
	jnp .Le98cb
.Le989b:
	mov rdi, rbx
	.byte 0x67,0xe8,0x7c,0xab,0x7a,0x00
	lea rsi, [rip + aInvalidArgumen]
.Le98ab:
	mov rdi, rbx
.Le98ae:
	.byte 0x67,0xe8,0x3c,0xb0,0x7a,0x00
	mov eax, 2
.Le98b9:
	add rsp, 152
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.Le98cb:
	mov r15, qword ptr [rip + strcmp_ptr]
	lea rsi, [rip + aPlace]
	mov rdi, r12
	vmovsd qword ptr [rbp - 88], xmm0
	call r15
	test eax, eax
	lea rsi, [rip + aTrack]
	mov rdi, r12
	mov dword ptr [rbp - 72], eax
	sete byte ptr [rbp - 48]
	call r15
	test eax, eax
	lea rsi, [rip + aMove]
	mov rdi, r12
	mov dword ptr [rbp - 56], eax
	sete byte ptr [rbp - 41]
	call r15
	test eax, eax
	lea rsi, [rip + aRestyle]
	mov rdi, r12
	mov dword ptr [rbp - 60], eax
	sete byte ptr [rbp - 51]
	call r15
	test eax, eax
	lea rsi, [rip + aPoll_0]
	mov rdi, r12
	mov dword ptr [rbp - 76], eax
	sete r13b
	call r15
	test eax, eax
	lea rsi, [rip + aAlive]
	mov rdi, r12
	mov dword ptr [rbp - 80], eax
	sete byte ptr [rbp - 50]
	call r15
	test eax, eax
	lea rsi, [rip + aCancel]
	mov rdi, r12
	mov dword ptr [rbp - 68], eax
	sete r15b
	call qword ptr [rip + strcmp_ptr]
	test eax, eax
	lea rsi, [rip + aRelease]
	mov rdi, r12
	mov dword ptr [rbp - 64], eax
	sete byte ptr [rbp - 49]
	call qword ptr [rip + strcmp_ptr]
	test eax, eax
	movzx edx, byte ptr [rbp - 41]
	sete cl
	or r15b, byte ptr [rbp - 50]
	or dl, byte ptr [rbp - 48]
	or r13b, byte ptr [rbp - 51]
	or r15b, byte ptr [rbp - 49]
	or r13b, dl
	mov byte ptr [rbp - 41], dl
	or r15b, r13b
	or r15b, cl
	test r15b, 1
	je .Lea016
	mov ecx, dword ptr [rbp - 56]
	test ecx, ecx
	jne .Le99ce
	mov edx, dword ptr [r14 + 24860]
	not edx
	test edx, 384
	jne .Le97e8
.Le99ce:
	vcvttsd2si r12, qword ptr [rbp - 88]
	mov dword ptr [rbp - 48], eax
	.byte 0x67,0xe8,0xd3,0x66,0xff,0xff
	mov rcx, qword ptr [r14 + 440]
	xor r13d, r13d
	mov edi, 84
	xor edx, edx
	xor esi, esi
	xor r15d, r15d
	jmp .Le9a08
.Le99f5:
	add rax, 200
	add rdi, 12
	cmp rdi, 660
	je .Le9a31
.Le9a08:
	mov r8, qword ptr [rax + 184]
	mov r9, r8
	or r9, r15
	cmove r15, rax
	cmp r8, r14
	jne .Le99f5
	inc edx
	cmp dword ptr [rax], r12d
	lea r8, [rcx + rdi]
	cmove rsi, r8
	cmove r13, rax
	jmp .Le99f5
.Le9a31:
	cmp byte ptr [rbp - 41], 0
	je .Le9a8a
	cmp dword ptr [rbp - 72], 0
	mov edi, dword ptr [rbp - 56]
	sete al
	test r12d, r12d
	setne sil
	and sil, al
	mov eax, edi
	or eax, r12d
	sete al
	or al, sil
	cmp al, 1
	je .Le989b
	test r15, r15
	sete al
	cmp edx, 24
	setae dl
	or dl, al
	cmp dl, 1
	jne .Le9c54
	mov rdi, rbx
	.byte 0x67,0xe8,0xa2,0xa9,0x7a,0x00
	lea rsi, [rip + aLimit]
	jmp .Le98ab
.Le9a8a:
	test r13, r13
	je .Le9b1c
	mov edx, dword ptr [rbp - 48]
	xor r15d, r15d
	cmp dword ptr [rsi], r12d
	jne .Le9aab
	mov eax, dword ptr [rsi + 4]
	cmp eax, dword ptr [r13 + 4]
	jne .Le9aab
	mov r15d, dword ptr [rsi + 8]
.Le9aab:
	test edx, edx
	je .Le9b45
	cmp r15d, -1
	je .Le9ad1
	mov eax, dword ptr [r13 + 192]
	test eax, eax
	jne .Le9b99
	test r15d, r15d
	jns .Le9b99
.Le9ad1:
	cmp dword ptr [rbp - 68], 0
	vxorpd xmm0, xmm0, xmm0
	mov qword ptr [r13 + 192], 0
	vmovupd ymmword ptr [r13 + 160], ymm0
	vmovupd ymmword ptr [r13 + 128], ymm0
	vmovupd ymmword ptr [r13 + 96], ymm0
	vmovupd ymmword ptr [r13 + 64], ymm0
	vmovupd ymmword ptr [r13 + 32], ymm0
	vmovupd ymmword ptr [r13], ymm0
	je .Le9b3e
	cmp dword ptr [rbp - 64], 0
	jne .Le9dd9
	jmp .Le9b3e
.Le9b1c:
	cmp dword ptr [rbp - 48], 0
	sete al
	cmp dword ptr [rbp - 64], 0
	sete cl
	cmp dword ptr [rbp - 68], 0
	sete dl
	or dl, cl
	or dl, al
	cmp dl, 1
	jne .Le9dd9
.Le9b3e:
	mov rdi, rbx
	xor esi, esi
	jmp .Le9b86
.Le9b45:
	vxorpd xmm0, xmm0, xmm0
	mov qword ptr [r13 + 192], 0
	vmovupd ymmword ptr [r13 + 160], ymm0
	vmovupd ymmword ptr [r13 + 128], ymm0
	vmovupd ymmword ptr [r13 + 96], ymm0
	vmovupd ymmword ptr [r13 + 64], ymm0
	vmovupd ymmword ptr [r13 + 32], ymm0
	vmovupd ymmword ptr [r13], ymm0
.Le9b7e:
	mov rdi, rbx
	mov esi, 1
.Le9b86:
	vzeroupper
	.byte 0x67,0xe8,0x21,0xb1,0x7a,0x00
.Le9b8f:
	mov eax, 1
	jmp .Le98b9
.Le9b99:
	cmp dword ptr [rbp - 68], 0
	mov dword ptr [rbp - 48], eax
	je .Le9b7e
	cmp dword ptr [rbp - 64], 0
	je .Le9bcd
	cmp dword ptr [rbp - 80], 0
	je .Le9c23
	cmp dword ptr [rbp - 48], 0
	je .Le9c44
	mov rdi, rbx
	.byte 0x67,0xe8,0x5f,0xa8,0x7a,0x00
	lea rsi, [rip + aBusy]
	jmp .Le98ab
.Le9bcd:
	cmp dword ptr [rbp - 48], 0
	je .Le9f7e
	cmp dword ptr [r13 + 92], 0
	je .Le9f45
	lea rax, [r13 + 92]
	vmovupd ymm0, ymmword ptr [rax]
	vmovupd ymm1, ymmword ptr [rax + 32]
	vmovups ymm2, ymmword ptr [rax + 60]
	vmovups ymmword ptr [r13 + 60], ymm2
	vmovupd ymmword ptr [r13 + 32], ymm1
	vmovupd ymmword ptr [r13], ymm0
	vzeroupper
	.byte 0x67,0xe8,0xb1,0x64,0xff,0xff
	mov dword ptr [r13 + 4], eax
	mov dword ptr [r13 + 192], 0
	jmp .Le9f7e
.Le9c23:
	cmp r15d, 1
	je .Le9f89
	test r15d, r15d
	jne .Le9fc0
	mov rdi, rbx
	.byte 0x67,0xe8,0xe1,0xa7,0x7a,0x00
	jmp .Le9b8f
.Le9c44:
	cmp dword ptr [rbp - 60], 0
	je .Lea005
	mov edi, dword ptr [rbp - 56]
	mov r15, r13
.Le9c54:
	mov rdx, qword ptr [r14 + 432]
	cmp dword ptr [rdx + 56], 0
	je .Le9cc2
	cmp dword ptr [rcx + 76], 0
	je .Le9cc2
	mov eax, dword ptr [rcx + 4]
	test eax, eax
	je .Le9cc2
	cmp dword ptr [rdx + 48], 0
	jle .Le9cc2
	test edi, edi
	jne .Le9c82
	cmp dword ptr [rcx + 64], r12d
	jne .Le9dd9
.Le9c82:
	cmp dword ptr [rbp - 60], 0
	vxorpd xmm0, xmm0, xmm0
	vmovupd ymmword ptr [rbp - 132], ymm0
	vmovupd ymmword ptr [rbp - 160], ymm0
	vmovupd ymmword ptr [rbp - 192], ymm0
	je .Le9cd7
	cmp dword ptr [rbp - 76], 0
	je .Le9cd7
	xor ecx, ecx
	cmp dword ptr [rbp - 56], 0
	mov dword ptr [rbp - 184], eax
	cmove ecx, r12d
	mov dword ptr [rbp - 180], ecx
	jmp .Le9d0c
.Le9cc2:
	mov rdi, rbx
	.byte 0x67,0xe8,0x55,0xa7,0x7a,0x00
	lea rsi, [rip + aNotReady]
	jmp .Le98ab
.Le9cd7:
	vmovupd ymm0, ymmword ptr [r15]
	vmovupd ymm1, ymmword ptr [r15 + 32]
	vmovups ymm2, ymmword ptr [r15 + 60]
	vmovups ymmword ptr [rbp - 132], ymm2
	vmovupd ymmword ptr [rbp - 192], ymm0
	vmovupd ymmword ptr [rbp - 160], ymm1
	cmp dword ptr [rbp - 184], eax
	jne .Le9dd9
.Le9d0c:
	cmp dword ptr [rbp - 72], 0
	je .Le9df1
	cmp dword ptr [rbp - 60], 0
	je .Le9df1
	mov rdi, rbx
	mov esi, 3
	vzeroupper
	.byte 0x67,0xe8,0x0f,0x9e,0x7a,0x00
	cmp eax, 3
	jne .Le989b
	mov rdi, rbx
	mov esi, 3
	xor edx, edx
	.byte 0x67,0xe8,0x96,0xa0,0x7a,0x00
	vxorpd xmm1, xmm1, xmm1
	vucomisd xmm0, xmm1
	jne .Le989b
	jp .Le989b
	mov rdi, rbx
	mov esi, 4
	.byte 0x67,0xe8,0xd4,0x9d,0x7a,0x00
	cmp eax, 3
	jne .Le989b
	mov rdi, rbx
	mov esi, 4
	xor edx, edx
	.byte 0x67,0xe8,0x5b,0xa0,0x7a,0x00
	vxorpd xmm1, xmm1, xmm1
	vucomisd xmm0, xmm1
	jne .Le989b
	jp .Le989b
	mov rdi, rbx
	mov esi, 5
	.byte 0x67,0xe8,0x99,0x9d,0x7a,0x00
	cmp eax, 3
	jne .Le989b
	mov rdi, rbx
	mov esi, 5
	xor edx, edx
	.byte 0x67,0xe8,0x20,0xa0,0x7a,0x00
	vxorpd xmm1, xmm1, xmm1
	vucomisd xmm0, xmm1
	jne .Le989b
	jp .Le989b
	jmp .Le9e7e
.Le9dd9:
	mov rdi, rbx
	vzeroupper
	.byte 0x67,0xe8,0x3b,0xa6,0x7a,0x00
	lea rsi, [rip + aStaleHandle]
	jmp .Le98ab
.Le9df1:
	vmovsd xmm0, qword ptr [rip + plugin_api_long_aee570]
	vmovsd xmm1, qword ptr [rip + long_aeea40]
	lea rdx, [rbp - 168]
	mov rdi, rbx
	mov esi, 3
	vzeroupper
	call read_lua_number_in_range
	test eax, eax
	je .Le989b
	vmovsd xmm0, qword ptr [rip + plugin_api_long_aee570]
	vmovsd xmm1, qword ptr [rip + long_aeea40]
	lea rdx, [rbp - 164]
	mov rdi, rbx
	mov esi, 4
	call read_lua_number_in_range
	test eax, eax
	je .Le989b
	vmovsd xmm0, qword ptr [rip + plugin_api_long_aee528]
	vmovsd xmm1, qword ptr [rip + plugin_api_long_aee8c0]
	lea rdx, [rbp - 160]
	mov rdi, rbx
	mov esi, 5
	call read_lua_number_in_range
	test eax, eax
	je .Le989b
	cmp dword ptr [rbp - 60], 0
	je .Le9e95
.Le9e7e:
	lea rsi, [rbp - 192]
	mov rdi, rbx
	call read_lua_marker_style
	test eax, eax
	je .Le989b
.Le9e95:
	cmp byte ptr [rbp - 41], 0
	je .Le9ee6
	.byte 0x67,0xe8,0x1f,0x62,0xff,0xff
	vxorpd xmm0, xmm0, xmm0
	mov dword ptr [rbp - 192], eax
	vmovupd ymmword ptr [r15 + 128], ymm0
	vmovupd ymmword ptr [r15], ymm0
	vmovupd ymmword ptr [r15 + 32], ymm0
	vmovupd ymmword ptr [r15 + 64], ymm0
	vmovupd ymmword ptr [r15 + 96], ymm0
	vmovupd ymmword ptr [r15 + 152], ymm0
	mov qword ptr [r15 + 184], r14
	mov qword ptr [r15 + 192], 0
.Le9ee6:
	vzeroupper
	.byte 0x67,0xe8,0xd1,0x61,0xff,0xff
	mov dword ptr [rbp - 188], eax
	mov rdi, rbx
	vmovups ymm0, ymmword ptr [rbp - 160]
	vmovupd ymm1, ymmword ptr [rbp - 132]
	vmovups ymmword ptr [r15 + 32], ymm0
	vmovupd ymmword ptr [r15 + 60], ymm1
	vmovupd ymm0, ymmword ptr [rbp - 192]
	vmovupd ymmword ptr [r15], ymm0
	mov dword ptr [r15 + 192], 1
	mov eax, dword ptr [rbp - 192]
	vcvtsi2sd xmm0, xmm15, rax
	vzeroupper
	.byte 0x67,0xe8,0x90,0xa5,0x7a,0x00
	jmp .Le9b8f
.Le9f45:
	vxorpd xmm0, xmm0, xmm0
	mov qword ptr [r13 + 192], 0
	vmovupd ymmword ptr [r13 + 160], ymm0
	vmovupd ymmword ptr [r13 + 128], ymm0
	vmovupd ymmword ptr [r13 + 96], ymm0
	vmovupd ymmword ptr [r13 + 64], ymm0
	vmovupd ymmword ptr [r13 + 32], ymm0
	vmovupd ymmword ptr [r13], ymm0
.Le9f7e:
	mov esi, dword ptr [rbp - 48]
	mov rdi, rbx
	jmp .Le9b86
.Le9f89:
	vmovupd ymm0, ymmword ptr [r13]
	vmovupd ymm1, ymmword ptr [r13 + 32]
	vmovups ymm2, ymmword ptr [r13 + 60]
	vmovups ymmword ptr [r13 + 152], ymm2
	vmovupd ymmword ptr [r13 + 124], ymm1
	vmovupd ymmword ptr [r13 + 92], ymm0
	mov dword ptr [r13 + 192], 0
	jmp .Le9b7e
.Le9fc0:
	cmp dword ptr [r13 + 92], 0
	je .Lea02b
	lea rax, [r13 + 92]
	vmovupd ymm0, ymmword ptr [rax]
	vmovupd ymm1, ymmword ptr [rax + 32]
	vmovups ymm2, ymmword ptr [rax + 60]
	vmovups ymmword ptr [r13 + 60], ymm2
	vmovupd ymmword ptr [r13 + 32], ymm1
	vmovupd ymmword ptr [r13], ymm0
	vzeroupper
	.byte 0x67,0xe8,0xcc,0x60,0xff,0xff
	mov dword ptr [r13 + 4], eax
	mov dword ptr [r13 + 192], 0
	jmp .Lea064
.Lea005:
	cmp dword ptr [r13 + 12], 0
	mov edi, dword ptr [rbp - 56]
	mov r15, r13
	je .Le9c54
.Lea016:
	mov rdi, rbx
	.byte 0x67,0xe8,0x01,0xa4,0x7a,0x00
	lea rsi, [rip + aUnsupported]
	jmp .Le98ab
.Lea02b:
	vxorpd xmm0, xmm0, xmm0
	mov qword ptr [r13 + 192], 0
	vmovupd ymmword ptr [r13 + 160], ymm0
	vmovupd ymmword ptr [r13 + 128], ymm0
	vmovupd ymmword ptr [r13 + 96], ymm0
	vmovupd ymmword ptr [r13 + 64], ymm0
	vmovupd ymmword ptr [r13 + 32], ymm0
	vmovupd ymmword ptr [r13], ymm0
.Lea064:
	cmp r15d, -3
	lea rax, [rip + aLimit]
	lea rcx, [rip + aInternal]
	mov rdi, rbx
	lea r14, [rip + aNotReady]
	cmove rcx, rax
	cmp r15d, -2
	cmovne r14, rcx
	vzeroupper
	.byte 0x67,0xe8,0x8b,0xa3,0x7a,0x00
	mov rdi, rbx
	mov rsi, r14
	jmp .Le98ae
	.size lua_manage_map_marker, . - lua_manage_map_marker
.endif

// Returns one named game value such as health, heading or waypoint.
.ifndef FROM_C_lua_query_game_value
	.section .text.lua_query_game_value,"ax",@progbits
	.globl lua_query_game_value
	.type lua_query_game_value,@function
lua_query_game_value:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov rbx, rdi
	.byte 0x67,0xe8,0xd9,0xce,0x7a,0x00
	mov rax, qword ptr [rax]
	mov rdi, rbx
	mov esi, 1
	xor edx, edx
	mov r15d, 1
	mov r13, qword ptr [rax + 8]
	mov r12, qword ptr [r13 + 440]
	.byte 0x67,0xe8,0xf5,0xd2,0x7a,0x00
	lea rsi, [rip + aValid]
	mov rdi, rax
	mov r14, rax
	call qword ptr [rip + strcmp_ptr]
	test eax, eax
	je .Lea23c
	lea rsi, [rip + aKeys]
	mov rdi, r14
	call qword ptr [rip + strcmp_ptr]
	test eax, eax
	je .Lea258
	lea rsi, [rip + aPed]
	mov rdi, r14
	call qword ptr [rip + strcmp_ptr]
	test eax, eax
	je .Lea261
	lea rsi, [rip + aHeading]
	mov rdi, r14
	call qword ptr [rip + strcmp_ptr]
	test eax, eax
	je .Lea268
	lea rsi, [rip + aVehicle_0]
	mov rdi, r14
	call qword ptr [rip + strcmp_ptr]
	test eax, eax
	je .Lea27e
	lea rsi, [rip + aVehhealth]
	mov rdi, r14
	call qword ptr [rip + strcmp_ptr]
	test eax, eax
	je .Lea29e
	lea rsi, [rip + aVehmax]
	mov rdi, r14
	call qword ptr [rip + strcmp_ptr]
	test eax, eax
	je .Lea2a5
	lea rsi, [rip + aWaypoint]
	mov rdi, r14
	call qword ptr [rip + strcmp_ptr]
	test eax, eax
	je .Lea2ac
	lea rsi, [rip + aMaxhealth]
	mov rdi, r14
	call qword ptr [rip + strcmp_ptr]
	test eax, eax
	je .Lea2e5
	lea rsi, [rip + aWanted]
	mov rdi, r14
	call qword ptr [rip + strcmp_ptr]
	test eax, eax
	je .Lea2ec
	lea rsi, [rip + aMaxwanted]
	mov rdi, r14
	call qword ptr [rip + strcmp_ptr]
	test eax, eax
	je .Lea2f8
	lea rsi, [rip + aTime_0]
	mov rdi, r14
	call qword ptr [rip + strcmp_ptr]
	test eax, eax
	jne .Lea308
	mov rax, qword ptr [r13 + 432]
	vcvtsi2sd xmm0, xmm15, dword ptr [rax + 52]
	vcvtsi2sd xmm1, xmm15, dword ptr [r12 + 20]
	vmulsd xmm1, xmm1, qword ptr [rip + plugin_api_long_aeec20]
	.byte 0xc4,0xe2,0xf9,0xb9,0x0d,0xd6,0x4b,0xa0,0x00
	vcvtsi2sd xmm0, xmm15, dword ptr [r12 + 24]
	vaddsd xmm0, xmm1, xmm0
	vcvtsi2sd xmm1, xmm15, dword ptr [r13 + 472]
	vaddsd xmm0, xmm0, xmm1
	jmp .Lea273
.Lea23c:
	mov rax, qword ptr [r13 + 432]
	xor esi, esi
	mov rdi, rbx
	cmp dword ptr [rax + 56], 0
	setne sil
	.byte 0x67,0xe8,0x5a,0xaa,0x7a,0x00
	jmp .Lea28c
.Lea258:
	mov esi, dword ptr [r13 + 512]
	jmp .Lea283
.Lea261:
	mov esi, dword ptr [r12 + 4]
	jmp .Lea283
.Lea268:
	vmovss xmm0, dword ptr [r12 + 48]
	vcvtss2sd xmm0, xmm0, xmm0
.Lea273:
	mov rdi, rbx
	.byte 0x67,0xe8,0x54,0xa2,0x7a,0x00
	jmp .Lea28c
.Lea27e:
	mov esi, dword ptr [r12 + 64]
.Lea283:
	mov rdi, rbx
	.byte 0x67,0xe8,0xc4,0xa3,0x7a,0x00
.Lea28c:
	mov eax, r15d
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.Lea29e:
	mov esi, dword ptr [r12 + 56]
	jmp .Lea2fd
.Lea2a5:
	mov esi, dword ptr [r12 + 60]
	jmp .Lea2fd
.Lea2ac:
	cmp dword ptr [r12 + 52], 0
	je .Lea2f3
	vmovss xmm0, dword ptr [r12 + 40]
	lea r14, [rip + library_8944d0]
	mov rdi, rbx
	vcvtss2sd xmm0, xmm0, xmm0
	call r14
	vmovss xmm0, dword ptr [r12 + 44]
	mov rdi, rbx
	vcvtss2sd xmm0, xmm0, xmm0
	call r14
	mov r15d, 2
	jmp .Lea28c
.Lea2e5:
	mov esi, dword ptr [r12 + 8]
	jmp .Lea2fd
.Lea2ec:
	mov esi, dword ptr [r12 + 12]
	jmp .Lea2fd
.Lea2f3:
	xor r15d, r15d
	jmp .Lea28c
.Lea2f8:
	mov esi, dword ptr [r12 + 16]
.Lea2fd:
	mov rdi, rbx
	.byte 0x67,0xe8,0x8a,0xa2,0x7a,0x00
	jmp .Lea28c
.Lea308:
	lea rsi, [rip + aUnsupportedGam]
	mov rdi, rbx
	xor eax, eax
	.byte 0x67,0xe8,0xf6,0xcd,0x7a,0x00
	ud2
	int3
	int3
	int3
	int3
	.size lua_query_game_value, . - lua_query_game_value
.endif

// Applies or clears time scale, healing, invincibility or ragdoll effects.
.ifndef FROM_C_lua_apply_game_effect
	.section .text.lua_apply_game_effect,"ax",@progbits
	.globl lua_apply_game_effect
	.type lua_apply_game_effect,@function
lua_apply_game_effect:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov rbx, rdi
	.byte 0x67,0xe8,0x5c,0xcc,0x7a,0x00
	mov rax, qword ptr [rax]
	mov rdi, rbx
	mov esi, 1
	xor edx, edx
	mov r12, qword ptr [rax + 8]
	.byte 0x67,0xe8,0x85,0xd0,0x7a,0x00
	lea rsi, [rip + aScale]
	mov rdi, rax
	mov r14, rax
	call qword ptr [rip + strcmp_ptr]
	test eax, eax
	je .Lea418
	lea rsi, [rip + aAdd]
	mov rdi, r14
	call qword ptr [rip + strcmp_ptr]
	test eax, eax
	je .Lea471
	lea rsi, [rip + aHeal]
	mov rdi, r14
	call qword ptr [rip + strcmp_ptr]
	test eax, eax
	je .Lea4b6
	lea rsi, [rip + aClear]
	mov rdi, r14
	call qword ptr [rip + strcmp_ptr]
	test eax, eax
	je .Lea4c1
	mov rdi, rbx
	mov esi, 2
	.byte 0x67,0xe8,0x04,0xd2,0x7a,0x00
	lea rsi, [rip + aInvincible]
	mov rdi, r14
	mov r15d, eax
	call qword ptr [rip + strcmp_ptr]
	test eax, eax
	je .Lea4cc
	lea rsi, [rip + aRagdoll]
	mov rdi, r14
	call qword ptr [rip + strcmp_ptr]
	test eax, eax
	je .Lea4e0
	lea rsi, [rip + aNever]
	mov rdi, r14
	call qword ptr [rip + strcmp_ptr]
	mov ecx, 4
	test eax, eax
	je .Lea4d1
	lea rsi, [rip + aUnsupportedGam_0]
	jmp .Lea522
.Lea418:
	mov rdi, rbx
	mov esi, 2
	.byte 0x67,0xe8,0xfa,0xd0,0x7a,0x00
	vucomisd xmm0, qword ptr [rip + plugin_api_long_aee670]
	jb .Lea51b
	vmovsd xmm1, qword ptr [rip + long_aee840]
	vucomisd xmm1, xmm0
	jb .Lea51b
	vmovsd xmm1, qword ptr [rip + long_aee9c8]
	xor ecx, ecx
	.byte 0xc4,0xe2,0xf9,0xa9,0x0d,0x67,0x45,0xa0,0x00
	vcvttsd2si rax, xmm1
	cmp eax, 100
	cmovb ecx, eax
	mov dword ptr [r12 + 468], ecx
	jmp .Lea507
.Lea471:
	mov rdi, rbx
	mov esi, 2
	.byte 0x67,0xe8,0xa1,0xd0,0x7a,0x00
	vucomisd xmm0, qword ptr [rip + long_aee840]
	jb .Lea512
	mov eax, dword ptr [r12 + 472]
	mov ecx, 86400
	sub ecx, eax
	vcvtsi2sd xmm1, xmm15, ecx
	vucomisd xmm1, xmm0
	jb .Lea512
	vcvttsd2si ecx, xmm0
	add eax, ecx
	mov dword ptr [r12 + 472], eax
	jmp .Lea507
.Lea4b6:
	or byte ptr [r12 + 464], 8
	jmp .Lea507
.Lea4c1:
	or byte ptr [r12 + 464], 16
	jmp .Lea507
.Lea4cc:
	mov ecx, 1
.Lea4d1:
	test r15d, r15d
	je .Lea4f5
.Lea4d6:
	or ecx, dword ptr [r12 + 464]
	jmp .Lea4ff
.Lea4e0:
	xor eax, eax
	test r15d, r15d
	mov ecx, 2
	sete al
	mov r15d, eax
	test r15d, r15d
	jne .Lea4d6
.Lea4f5:
	andn ecx, ecx, dword ptr [r12 + 464]
.Lea4ff:
	mov dword ptr [r12 + 464], ecx
.Lea507:
	xor eax, eax
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
.Lea512:
	lea rsi, [rip + aInvalidClockCh]
	jmp .Lea522
.Lea51b:
	lea rsi, [rip + aTimeScaleOutsi]
.Lea522:
	mov rdi, rbx
	xor eax, eax
	.byte 0x67,0xe8,0xe3,0xcb,0x7a,0x00
	ud2
	int3
	.size lua_apply_game_effect, . - lua_apply_game_effect
.endif

// Marks one game control as taken over by the script.
.ifndef FROM_C_lua_block_control
	.section .text.lua_block_control,"ax",@progbits
	.globl lua_block_control
	.type lua_block_control,@function
lua_block_control:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov rbx, rdi
	.byte 0x67,0xe8,0x50,0xca,0x7a,0x00
	mov rax, qword ptr [rax]
	mov rdi, rbx
	mov esi, 1
	mov r14, qword ptr [rax + 8]
	.byte 0x67,0xe8,0x4b,0xd1,0x7a,0x00
	lea ecx, [rax - 1]
	cmp ecx, 1022
	ja .Lea577
	popcnt ecx, eax
	cmp ecx, 2
	jae .Lea577
	or dword ptr [r14 + 148], eax
	xor eax, eax
	pop rbx
	pop r14
	pop rbp
	ret
.Lea577:
	lea rsi, [rip + aUnsupportedCon]
	mov rdi, rbx
	xor eax, eax
	.byte 0x67,0xe8,0x87,0xcb,0x7a,0x00
	ud2
	int3
	int3
	int3
	int3
	int3
	.size lua_block_control, . - lua_block_control
.endif

// Shows a script message as toast or logs it.
.ifndef FROM_C_lua_notify
	.section .text.lua_notify,"ax",@progbits
	.globl lua_notify
	.type lua_notify,@function
lua_notify:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov r15, rdi
	.byte 0x67,0xe8,0xed,0xc9,0x7a,0x00
	mov rax, qword ptr [rax]
	mov rdi, r15
	mov esi, 1
	xor edx, edx
	mov rbx, qword ptr [rax + 8]
	.byte 0x67,0xe8,0x16,0xce,0x7a,0x00
	cmp dword ptr [rbx + 512], 0
	mov r14, rax
	jne .Lea5d8
	mov rdi, r15
	mov esi, 2
	.byte 0x67,0xe8,0xec,0x99,0x7a,0x00
	test eax, eax
	je .Lea5e4
.Lea5d8:
	mov rdi, rbx
	mov rsi, r14
	.byte 0x67,0xe8,0x3c,0x5d,0xff,0xff
.Lea5e4:
	mov rdi, rbx
	mov rsi, r14
	.byte 0x67,0xe8,0x30,0x5c,0xff,0xff
	xor eax, eax
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	int3
	int3
	int3
	.size lua_notify, . - lua_notify
.endif

// Queues a ground, teleport, enduro or repair request and returns its number.
.ifndef FROM_C_lua_request_world_action
	.section .text.lua_request_world_action,"ax",@progbits
	.globl lua_request_world_action
	.type lua_request_world_action,@function
lua_request_world_action:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	and rsp, -32
	sub rsp, 128
	mov r14, rdi
	.byte 0x67,0xe8,0x6f,0xc9,0x7a,0x00
	mov rax, qword ptr [rax]
	mov rdi, r14
	mov esi, 1
	xor edx, edx
	xor ebx, ebx
	mov r12, qword ptr [rax + 8]
	mov rax, qword ptr [r12 + 440]
	mov qword ptr [rsp + 24], rax
	.byte 0x67,0xe8,0x89,0xcd,0x7a,0x00
	lea rsi, [rip + aGround]
	mov rdi, rax
	mov r15, rax
	call qword ptr [rip + strcmp_ptr]
	mov r13b, 1
	test eax, eax
	je .Lea6a6
	lea rsi, [rip + aTeleport]
	mov rdi, r15
	call qword ptr [rip + strcmp_ptr]
	test eax, eax
	je .Lea6b2
	lea rsi, [rip + aEnduro]
	mov rdi, r15
	call qword ptr [rip + strcmp_ptr]
	xor ecx, ecx
	test eax, eax
	je .Lea6be
	lea rsi, [rip + aRepair]
	mov rdi, r15
	call qword ptr [rip + strcmp_ptr]
	test eax, eax
	je .Lea6c8
	xor ebx, ebx
	jmp .Lea7be
.Lea6a6:
	mov dword ptr [rsp + 20], 1
	xor ecx, ecx
	jmp .Lea6d5
.Lea6b2:
	mov dword ptr [rsp + 20], 2
	xor ecx, ecx
	jmp .Lea6d5
.Lea6be:
	mov dword ptr [rsp + 20], 3
	jmp .Lea6d2
.Lea6c8:
	mov cl, 1
	mov dword ptr [rsp + 20], 4
.Lea6d2:
	xor r13d, r13d
.Lea6d5:
	mov rax, qword ptr [r12 + 432]
	cmp dword ptr [rax + 56], 0
	je .Lea7be
	mov rax, qword ptr [rsp + 24]
	cmp dword ptr [rax + 4], 0
	je .Lea7be
	test cl, cl
	je .Lea704
	cmp dword ptr [rax + 64], 0
	je .Lea7be
.Lea704:
	lea r15, [rip + library_897560]
	vxorpd xmm0, xmm0, xmm0
	mov rdi, r14
	mov esi, 2
	call r15
	vmovapd xmmword ptr [rsp + 32], xmm0
	vxorpd xmm0, xmm0, xmm0
	mov rdi, r14
	mov esi, 3
	call r15
	vmovapd xmmword ptr [rsp + 80], xmm0
	vxorpd xmm0, xmm0, xmm0
	mov rdi, r14
	mov esi, 4
	call r15
	vmovapd xmmword ptr [rsp + 64], xmm0
	vxorpd xmm0, xmm0, xmm0
	mov rdi, r14
	mov esi, 5
	call r15
	vmovapd xmm2, xmmword ptr [rsp + 64]
	vmovapd xmm5, xmmword ptr [rsp + 80]
	vmovapd xmm3, xmmword ptr [rsp + 32]
	vunpcklpd xmm1, xmm3, xmm5
	vunpcklpd xmm0, xmm2, xmm0
	vinsertf128 ymm4, ymm1, xmm0, 1
	vbroadcastsd ymm0, qword ptr [rip + plugin_api_long_aee848]
	vandpd ymm0, ymm4, ymm0
	vcmpltpd ymm1, ymm0, ymmword ptr [rip + plugin_api_block_aeae00]
	vextractf128 xmm0, ymm0, 1
	vcmplepd xmm0, xmm0, xmmword ptr [rip + plugin_api_block_ab6ea0]
	vextractf128 xmm2, ymm1, 1
	vpackssdw xmm1, xmm1, xmm2
	vpshufhw xmm0, xmm0, 132
	vpblendd xmm0, xmm1, xmm0, 8
	vpcmpeqd xmm1, xmm1, xmm1
	vtestps xmm0, xmm1
	jb .Lea7d2
.Lea7be:
	mov eax, ebx
	lea rsp, [rbp - 40]
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
.Lea7d2:
	mov r15d, dword ptr [rsp + 20]
	test r13b, r13b
	je .Lea809
	mov rax, qword ptr [rsp + 24]
	cmp dword ptr [rax + 52], 0
	je .Lea7be
	vmovss xmm1, dword ptr [rax + 40]
	vcvtsd2ss xmm0, xmm3, xmm3
	vucomiss xmm1, xmm0
	jne .Lea7be
	jp .Lea7be
	vmovss xmm1, dword ptr [rax + 44]
	vcvtsd2ss xmm0, xmm5, xmm5
	vucomiss xmm1, xmm0
	jne .Lea7be
	jp .Lea7be
.Lea809:
	vmovapd ymmword ptr [rsp + 32], ymm4
	vzeroupper
	.byte 0x67,0xe8,0x18,0x59,0xff,0xff
	test eax, eax
	je .Lea7be
	mov rdx, qword ptr [rsp + 24]
	mov dword ptr [r12 + 476], eax
	mov dword ptr [r12 + 480], r15d
	vcvtpd2ps xmm0, ymmword ptr [rsp + 32]
	mov rdi, r14
	mov esi, eax
	mov ecx, dword ptr [rdx + 4]
	mov dword ptr [r12 + 484], ecx
	mov ecx, dword ptr [rdx + 64]
	mov dword ptr [r12 + 488], ecx
	vmovupd xmmword ptr [r12 + 492], xmm0
	.byte 0x67,0xe8,0xee,0x9d,0x7a,0x00
	mov ebx, 1
	jmp .Lea7be
	int3
	int3
	int3
	int3
	.size lua_request_world_action, . - lua_request_world_action
.endif

// Returns the status and value of an earlier world request.
.ifndef FROM_C_lua_get_request_result
	.section .text.lua_get_request_result,"ax",@progbits
	.globl lua_get_request_result
	.type lua_get_request_result,@function
lua_get_request_result:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov rbx, rdi
	.byte 0x67,0xe8,0x0d,0xc7,0x7a,0x00
	mov rax, qword ptr [rax]
	mov rdi, rbx
	mov esi, 1
	mov r15, qword ptr [rax + 8]
	mov r14, qword ptr [r15 + 440]
	.byte 0x67,0xe8,0x01,0xce,0x7a,0x00
	test eax, eax
	je .Lea935
	cmp eax, dword ptr [r15 + 476]
	jne .Lea935
	xor esi, esi
	cmp dword ptr [r14 + 28], eax
	jne .Lea8c0
	mov esi, dword ptr [r14 + 32]
.Lea8c0:
	mov rax, qword ptr [r15 + 432]
	cmp dword ptr [rax + 56], 0
	je .Lea8f9
	mov eax, dword ptr [r15 + 484]
	cmp eax, dword ptr [r14 + 4]
	jne .Lea8f9
	test esi, esi
	jne .Lea8fe
	mov rdi, rbx
	mov esi, 2
	.byte 0x67,0xe8,0xd4,0x96,0x7a,0x00
	mov esi, 4294967295
	test eax, eax
	jne .Lea8fe
	xor esi, esi
	jmp .Lea909
.Lea8f9:
	mov esi, 4294967295
.Lea8fe:
	mov qword ptr [r15 + 476], 0
.Lea909:
	mov rdi, rbx
	.byte 0x67,0xe8,0x7e,0x9c,0x7a,0x00
	vmovss xmm0, dword ptr [r14 + 36]
	mov rdi, rbx
	vcvtss2sd xmm0, xmm0, xmm0
	.byte 0x67,0xe8,0xab,0x9b,0x7a,0x00
	mov eax, 2
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
.Lea935:
	lea rsi, [rip + aRequestExpired]
	mov rdi, rbx
	xor eax, eax
	.byte 0x67,0xe8,0xc9,0xc7,0x7a,0x00
	ud2
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size lua_get_request_result, . - lua_get_request_result
.endif

// Logs and shows a message, then raises a Luau error.
.ifndef FROM_C_lua_raise_script_error
	.section .text.lua_raise_script_error,"ax",@progbits
	.globl lua_raise_script_error
	.type lua_raise_script_error,@function
lua_raise_script_error:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov rbx, rdi
	call get_current_plugin_vm
	mov r14, qword ptr [rax + 8]
	mov rdi, rbx
	mov esi, 1
	xor edx, edx
	.byte 0x67,0xe8,0x5a,0xca,0x7a,0x00
	mov rdi, r14
	mov rsi, rax
	mov r15, rax
	.byte 0x67,0xe8,0x9b,0x58,0xff,0xff
	mov rdi, r14
	mov rsi, r15
	.byte 0x67,0xe8,0x8f,0x59,0xff,0xff
	lea rsi, [rip + data_5305d18]
	mov rdi, rbx
	xor edx, edx
	.byte 0x67,0xe8,0xcd,0xa3,0x7a,0x00
	mov rdi, rbx
	.byte 0x67,0xe8,0x04,0x88,0x7a,0x00
	ud2
	int3
	int3
	.size lua_raise_script_error, . - lua_raise_script_error
.endif

// Defines one of three menu actions of a script and returns whether it is pressed.
.ifndef FROM_C_lua_set_menu_action
	.section .text.lua_set_menu_action,"ax",@progbits
	.globl lua_set_menu_action
	.type lua_set_menu_action,@function
lua_set_menu_action:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov rbx, rdi
	.byte 0x67,0xe8,0xc9,0xc5,0x7a,0x00
	mov rax, qword ptr [rax]
	mov rdi, rbx
	mov esi, 1
	mov r13d, 1
	mov r15, qword ptr [rax + 8]
	.byte 0x67,0xe8,0x1e,0xcc,0x7a,0x00
	mov rdi, rbx
	mov esi, 2
	xor edx, edx
	mov r14d, eax
	.byte 0x67,0xe8,0xdb,0xc9,0x7a,0x00
	cmp r14d, 3
	jae .Leaac1
	mov ecx, 128
	lea rdx, [rip + aS]
	mov esi, 24
	shlx r13d, r13d, r14d
	shlx r12d, ecx, r14d
	mov ecx, r14d
	lea rcx, [rcx + 2*rcx]
	lea rdi, [r15 + 8*rcx + 160]
	mov rcx, rax
	xor eax, eax
	call qword ptr [rip + snprintf_ptr]
	or dword ptr [r15 + 148], r12d
	mov rdi, rbx
	mov esi, 3
	.byte 0x67,0xe8,0xf7,0x90,0x7a,0x00
	cmp eax, 1
	jne .Leaa70
	or dword ptr [r15 + 152], r13d
	mov rdi, rbx
	mov esi, 3
	.byte 0x67,0xe8,0x5d,0x95,0x7a,0x00
	test eax, eax
	je .Leaa7c
	or dword ptr [r15 + 156], r13d
	jmp .Leaa86
.Leaa70:
	not r13d
	and dword ptr [r15 + 152], r13d
	jmp .Leaa86
.Leaa7c:
	not r13d
	and dword ptr [r15 + 156], r13d
.Leaa86:
	mov rax, qword ptr [r15 + 432]
	cmp dword ptr [rax + 56], 0
	je .Leaaa2
	xor esi, esi
	test dword ptr [r15 + 512], r12d
	setne sil
	jmp .Leaaa4
.Leaaa2:
	xor esi, esi
.Leaaa4:
	mov rdi, rbx
	.byte 0x67,0xe8,0x03,0xa2,0x7a,0x00
	mov eax, 1
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.Leaac1:
	lea rsi, [rip + aTooManyMenuAct]
	mov rdi, rbx
	xor eax, eax
	.byte 0x67,0xe8,0x3d,0xc6,0x7a,0x00
	ud2
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size lua_set_menu_action, . - lua_set_menu_action
.endif

// Sets one of two menu text fields of a script.
.ifndef FROM_C_lua_set_menu_text
	.section .text.lua_set_menu_text,"ax",@progbits
	.globl lua_set_menu_text
	.type lua_set_menu_text,@function
lua_set_menu_text:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov rbx, rdi
	.byte 0x67,0xe8,0xa0,0xc4,0x7a,0x00
	mov rax, qword ptr [rax]
	mov rdi, rbx
	mov esi, 1
	mov r14, qword ptr [rax + 8]
	.byte 0x67,0xe8,0xfb,0xca,0x7a,0x00
	cmp eax, 2
	jae .Leab49
	mov eax, eax
	mov rdi, rbx
	mov esi, 2
	xor edx, edx
	shl rax, 6
	lea r14, [r14 + rax + 232]
	.byte 0x67,0xe8,0xa8,0xc8,0x7a,0x00
	mov rcx, rax
	lea rdx, [rip + aS]
	mov esi, 64
	mov rdi, r14
	xor eax, eax
	call qword ptr [rip + snprintf_ptr]
	xor eax, eax
	pop rbx
	pop r14
	pop rbp
	ret
.Leab49:
	lea rsi, [rip + aTooManyMenuTex]
	mov rdi, rbx
	xor eax, eax
	.byte 0x67,0xe8,0xb5,0xc5,0x7a,0x00
	ud2
	int3
	int3
	int3
	.size lua_set_menu_text, . - lua_set_menu_text
.endif

// Reads a number argument if it lies within the limits.
.ifndef FROM_C_read_lua_number_in_range
	.section .text.read_lua_number_in_range,"ax",@progbits
	.globl read_lua_number_in_range
	.type read_lua_number_in_range,@function
read_lua_number_in_range:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 16
	mov rbx, rdx
	vmovsd qword ptr [rbp - 40], xmm1
	vmovsd qword ptr [rbp - 48], xmm0
	mov r15d, esi
	mov r12, rdi
	.byte 0x67,0xe8,0xb8,0x8f,0x7a,0x00
	xor r14d, r14d
	cmp eax, 3
	jne .Leabc1
	mov rdi, r12
	mov esi, r15d
	xor edx, edx
	xor r14d, r14d
	.byte 0x67,0xe8,0x3f,0x92,0x7a,0x00
	vucomisd xmm0, qword ptr [rbp - 48]
	jb .Leabc1
	vmovsd xmm1, qword ptr [rbp - 40]
	vucomisd xmm1, xmm0
	jb .Leabc1
	vcvtsd2ss xmm0, xmm0, xmm0
	mov r14d, 1
	vmovss dword ptr [rbx], xmm0
.Leabc1:
	mov eax, r14d
	add rsp, 16
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size read_lua_number_in_range, . - read_lua_number_in_range
.endif

// Reads a marker's kind, colour and label from the arguments.
.ifndef FROM_C_read_lua_marker_style
	.section .text.read_lua_marker_style,"ax",@progbits
	.globl read_lua_marker_style
	.type read_lua_marker_style,@function
read_lua_marker_style:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	mov r14, rsi
	mov esi, 6
	mov r15, rdi
	.byte 0x67,0xe8,0x3e,0x8f,0x7a,0x00
	xor ebx, ebx
	cmp eax, 5
	jne .Leae28
	lea rdx, [rbp - 48]
	mov rdi, r15
	mov esi, 6
	.byte 0x67,0xe8,0x11,0x94,0x7a,0x00
	mov r13, qword ptr [rbp - 48]
	mov r12, rax
	lea rax, [r13 - 1]
	cmp rax, 8
	ja .Leae28
	mov rdi, r12
	xor esi, esi
	mov rdx, r13
	xor ebx, ebx
	call qword ptr [rip + memchr_ptr]
	test rax, rax
	setne al
	test r12, r12
	sete cl
	or cl, al
	jne .Leae28
	lea rsi, [rip + aPin]
	mov rdi, r12
	call qword ptr [rip + strcmp_ptr]
	test eax, eax
	je .Lead98
	lea rsi, [rip + aCar]
	mov rdi, r12
	call qword ptr [rip + strcmp_ptr]
	test eax, eax
	je .Leada0
	lea rsi, [rip + aCharacter]
	mov rdi, r12
	call qword ptr [rip + strcmp_ptr]
	test eax, eax
	je .Leada8
	lea rsi, [rip + aShop]
	mov rdi, r12
	call qword ptr [rip + strcmp_ptr]
	test eax, eax
	je .Leadb0
	lea rsi, [rip + aFlag]
	mov rdi, r12
	call qword ptr [rip + strcmp_ptr]
	test eax, eax
	je .Leadb8
	lea rsi, [rip + aStar]
	mov rdi, r12
	call qword ptr [rip + strcmp_ptr]
	test eax, eax
	je .Leadc0
	lea rsi, [rip + aCircle]
	mov rdi, r12
	call qword ptr [rip + strcmp_ptr]
	test eax, eax
	je .Leadc8
	cmp r13, 9
	jne .Leae28
	mov eax, 1885957218
	movzx ecx, byte ptr [r12 + 4]
	xor eax, dword ptr [r12]
	xor ecx, 46
	or ecx, eax
	jne .Leae28
	movzx eax, byte ptr [r12 + 5]
	add eax, -48
	cmp eax, 9
	ja .Leae28
	movzx edx, byte ptr [r12 + 6]
	add edx, -48
	cmp edx, 9
	ja .Leae28
	movzx esi, byte ptr [r12 + 7]
	add esi, -48
	cmp esi, 9
	ja .Leae28
	movzx ecx, byte ptr [r12 + 8]
	add ecx, -48
	cmp ecx, 9
	ja .Leae28
	lea eax, [rax + 4*rax]
	lea eax, [rdx + 2*rax]
	lea eax, [rax + 4*rax]
	lea eax, [rsi + 2*rax]
	lea eax, [rax + 4*rax]
	lea edx, [rcx + 2*rax - 1610]
	cmp edx, 4294965687
	jb .Leae28
	lea r12d, [rcx + 2*rax]
	add r12d, 7
	jmp .Leadce
.Lead98:
	mov r12d, 1
	jmp .Leadce
.Leada0:
	mov r12d, 2
	jmp .Leadce
.Leada8:
	mov r12d, 3
	jmp .Leadce
.Leadb0:
	mov r12d, 4
	jmp .Leadce
.Leadb8:
	mov r12d, 5
	jmp .Leadce
.Leadc0:
	mov r12d, 6
	jmp .Leadce
.Leadc8:
	mov r12d, 7
.Leadce:
	mov rdi, r15
	mov esi, 7
	.byte 0x67,0xe8,0x64,0x8d,0x7a,0x00
	cmp eax, 5
	jne .Leae28
	lea rdx, [rbp - 48]
	mov rdi, r15
	mov esi, 7
	mov dword ptr [rbp - 60], r12d
	.byte 0x67,0xe8,0x39,0x92,0x7a,0x00
	mov r13, qword ptr [rbp - 48]
	mov r12, rax
	lea rax, [r13 - 1]
	cmp rax, 47
	ja .Leae28
	mov rdi, r12
	xor esi, esi
	mov rdx, r13
	xor ebx, ebx
	call qword ptr [rip + memchr_ptr]
	test rax, rax
	setne al
	test r12, r12
	sete cl
	or cl, al
	je .Leae39
.Leae28:
	mov eax, ebx
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.Leae39:
	xor ebx, ebx
	xor eax, eax
	nop dword ptr [rax]
.Leae40:
	movzx ecx, byte ptr [r12 + rax]
	lea edx, [rcx - 32]
	cmp dl, 93
	ja .Leae28
	and cl, -3
	cmp cl, 60
	je .Leae28
	inc rax
	cmp r13, rax
	jne .Leae40
	mov rdi, r15
	mov esi, 8
	.byte 0x67,0xe8,0xd5,0x8c,0x7a,0x00
	cmp eax, 3
	jne .Leae28
	mov rdi, r15
	mov esi, 8
	xor edx, edx
	xor ebx, ebx
	.byte 0x67,0xe8,0x5e,0x8f,0x7a,0x00
	vxorpd xmm1, xmm1, xmm1
	vucomisd xmm0, xmm1
	jb .Leae28
	vmovsd xmm1, qword ptr [rip + long_aeef68]
	vucomisd xmm1, xmm0
	jb .Leae28
	vroundsd xmm1, xmm0, xmm0, 11
	vucomisd xmm0, xmm1
	.byte 0x0f,0x85,0x7e,0xff,0xff,0xff
	jp .Leae28
	mov rdi, r15
	mov esi, 9
	vmovsd qword ptr [rbp - 80], xmm0
	.byte 0x67,0xe8,0x7d,0x8c,0x7a,0x00
	cmp eax, 3
	jne .Leae28
	mov rdi, r15
	mov esi, 9
	xor edx, edx
	xor ebx, ebx
	.byte 0x67,0xe8,0x02,0x8f,0x7a,0x00
	vxorpd xmm1, xmm1, xmm1
	vucomisd xmm0, xmm1
	jb .Leae28
	vmovsd xmm1, qword ptr [rip + long_aeef68]
	vucomisd xmm1, xmm0
	jb .Leae28
	vroundsd xmm1, xmm0, xmm0, 11
	vmovsd qword ptr [rbp - 72], xmm0
	vucomisd xmm0, xmm1
	jne .Leae28
	jp .Leae28
	mov rdi, r15
	mov esi, 10
	.byte 0x67,0xe8,0x19,0x8c,0x7a,0x00
	cmp eax, 3
	jne .Leae28
	mov rdi, r15
	mov esi, 10
	xor edx, edx
	xor ebx, ebx
	.byte 0x67,0xe8,0x9e,0x8e,0x7a,0x00
	vxorpd xmm1, xmm1, xmm1
	vmovsd qword ptr [rbp - 56], xmm0
	vucomisd xmm0, xmm1
	jb .Leae28
	vmovsd xmm0, qword ptr [rip + long_aeef68]
	vucomisd xmm0, qword ptr [rbp - 56]
	jb .Leae28
	vmovsd xmm1, qword ptr [rbp - 56]
	vroundsd xmm0, xmm1, xmm1, 11
	vucomisd xmm1, xmm0
	jne .Leae28
	jp .Leae28
	mov rdi, r15
	mov esi, 11
	.byte 0x67,0xe8,0xaf,0x8b,0x7a,0x00
	cmp eax, 3
	jne .Leae28
	mov rdi, r15
	mov esi, 11
	xor edx, edx
	xor ebx, ebx
	.byte 0x67,0xe8,0x34,0x8e,0x7a,0x00
	vucomisd xmm0, qword ptr [rip + long_aee9c0]
	jb .Leae28
	vmovsd xmm1, qword ptr [rip + plugin_api_long_aee518]
	vucomisd xmm1, xmm0
	jb .Leae28
	vcvttsd2si rax, qword ptr [rbp - 80]
	vcvttsd2si rcx, qword ptr [rbp - 72]
	vcvttsd2si rdx, qword ptr [rbp - 56]
	vcvtsd2ss xmm0, xmm0, xmm0
	mov esi, dword ptr [rbp - 60]
	lea rdi, [r14 + 40]
	vmovss dword ptr [r14 + 36], xmm0
	vxorps xmm0, xmm0, xmm0
	mov dword ptr [r14 + 20], esi
	mov rsi, r12
	shl eax, 16
	shl ecx, 8
	or ecx, eax
	or ecx, edx
	mov dword ptr [r14 + 16], ecx
	vmovups ymmword ptr [r14 + 40], ymm0
	vmovups ymmword ptr [r14 + 57], ymm0
	mov rdx, qword ptr [rbp - 48]
	vzeroupper
	call qword ptr [rip + memcpy_ptr]
	mov ebx, 1
	jmp .Leae28
	int3
	int3
	int3
	int3
	int3
	.size read_lua_marker_style, . - read_lua_marker_style
.endif
