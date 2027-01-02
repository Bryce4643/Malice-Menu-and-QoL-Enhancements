// The exact code of modhost/windows_user.c, function by function. Assembled, it is byte for byte what the original has.
	.include "modhost/names.inc"
	.intel_syntax noprefix

// Checks the console keyboard functions and rights and registers them.
.ifndef FROM_C_initialize_console_keyboard
	.section .text.initialize_console_keyboard,"ax",@progbits
	.globl initialize_console_keyboard
	.type initialize_console_keyboard,@function
initialize_console_keyboard:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 216
	xorps xmm0, xmm0
	movaps xmmword ptr [rbp - 48], xmm0
	movaps xmmword ptr [rbp - 64], xmm0
	movaps xmmword ptr [rbp - 80], xmm0
	movaps xmmword ptr [rbp - 96], xmm0
	mov qword ptr [rbp - 32], 0
	mov r14, qword ptr [GAME_A7EA7E8]
	mov ebx, 4294967295
	test r14, r14
	je .L12060
	lea rdx, [rbp - 96]
	mov ecx, 72
	mov rdi, r14
	xor esi, esi
	call qword ptr [GAME_A7EA9C0]
	cmp eax, 2147614733
	je .L1206d
	test eax, eax
	jne .L120cc
	mov eax, dword ptr [rbp - 72]
	test al, 4
	jne .L1206d
	xor ebx, ebx
	mov ecx, GAME_A7EA7E8
	jmp .L12230
.L12060:
	xor r14d, r14d
	mov ecx, GAME_A7EA7E8
	jmp .L1222e
.L1206d:
	xorps xmm0, xmm0
	movaps xmmword ptr [rbp - 48], xmm0
	movaps xmmword ptr [rbp - 64], xmm0
	movaps xmmword ptr [rbp - 80], xmm0
	movaps xmmword ptr [rbp - 96], xmm0
	mov qword ptr [rbp - 32], 0
	mov r14, qword ptr [GAME_A7EA7C8]
	test r14, r14
	je .L120d6
	lea rdx, [rbp - 96]
	mov ecx, 72
	mov rdi, r14
	xor esi, esi
	call qword ptr [GAME_A7EA9C0]
	cmp eax, 2147614733
	je .L120e0
	test eax, eax
	jne .L1213f
	mov eax, dword ptr [rbp - 72]
	test al, 4
	jne .L120e0
	xor ebx, ebx
	mov ecx, GAME_A7EA7C8
	jmp .L12230
.L120cc:
	mov ecx, GAME_A7EA7E8
	jmp .L1221f
.L120d6:
	mov ecx, GAME_A7EA7C8
	jmp .L1222b
.L120e0:
	xorps xmm0, xmm0
	movaps xmmword ptr [rbp - 48], xmm0
	movaps xmmword ptr [rbp - 64], xmm0
	movaps xmmword ptr [rbp - 80], xmm0
	movaps xmmword ptr [rbp - 96], xmm0
	mov qword ptr [rbp - 32], 0
	mov r14, qword ptr [GAME_A7EA7D0]
	test r14, r14
	je .L12149
	lea rdx, [rbp - 96]
	mov ecx, 72
	mov rdi, r14
	xor esi, esi
	call qword ptr [GAME_A7EA9C0]
	cmp eax, 2147614733
	je .L12153
	test eax, eax
	jne .L121ae
	mov eax, dword ptr [rbp - 72]
	test al, 4
	jne .L12153
	xor ebx, ebx
	mov ecx, GAME_A7EA7D0
	jmp .L12230
.L1213f:
	mov ecx, GAME_A7EA7C8
	jmp .L1221f
.L12149:
	mov ecx, GAME_A7EA7D0
	jmp .L1222b
.L12153:
	xorps xmm0, xmm0
	movaps xmmword ptr [rbp - 48], xmm0
	movaps xmmword ptr [rbp - 64], xmm0
	movaps xmmword ptr [rbp - 80], xmm0
	movaps xmmword ptr [rbp - 96], xmm0
	mov qword ptr [rbp - 32], 0
	mov r14, qword ptr [GAME_A7EA7D8]
	test r14, r14
	je .L121b5
	lea rdx, [rbp - 96]
	mov ecx, 72
	mov rdi, r14
	xor esi, esi
	call qword ptr [GAME_A7EA9C0]
	cmp eax, 2147614733
	je .L121bc
	test eax, eax
	jne .L1221a
	mov eax, dword ptr [rbp - 72]
	test al, 4
	jne .L121bc
	xor ebx, ebx
	mov ecx, GAME_A7EA7D8
	jmp .L12230
.L121ae:
	mov ecx, GAME_A7EA7D0
	jmp .L1221f
.L121b5:
	mov ecx, GAME_A7EA7D8
	jmp .L1222b
.L121bc:
	xorps xmm0, xmm0
	movaps xmmword ptr [rbp - 48], xmm0
	movaps xmmword ptr [rbp - 64], xmm0
	movaps xmmword ptr [rbp - 80], xmm0
	movaps xmmword ptr [rbp - 96], xmm0
	mov qword ptr [rbp - 32], 0
	mov r14, qword ptr [GAME_A7EA2D8]
	test r14, r14
	je .L12226
	lea rdx, [rbp - 96]
	mov ecx, 72
	mov rdi, r14
	xor esi, esi
	call qword ptr [GAME_A7EA9C0]
	cmp eax, 2147614733
	je .L12278
	mov ebx, eax
	test eax, eax
	jne .L122bc
	mov eax, dword ptr [rbp - 72]
	test al, 4
	jne .L12278
	xor ebx, ebx
	mov ecx, GAME_A7EA2D8
	jmp .L12230
.L1221a:
	mov ecx, GAME_A7EA7D8
.L1221f:
	mov ebx, eax
	mov eax, dword ptr [rbp - 72]
	jmp .L12230
.L12226:
	mov ecx, GAME_A7EA2D8
.L1222b:
	xor r14d, r14d
.L1222e:
	xor eax, eax
.L12230:
	mov dword ptr [rsp], eax
	lea rdx, [rip + aKeyboardSlotLl]
	lea r15, [rbp - 224]
	mov esi, 128
	mov rdi, r15
	mov r8, r14
	mov r9d, ebx
	xor eax, eax
	call measure_text_length_import
	mov rdi, r15
	call write_log_line
	lea rdi, [rip + aKeyboardTheCon]
	call write_log_line
.L1226a:
	add rsp, 216
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
.L12278:
	lea rdi, [rip + aKeyboardTheCon_0]
	call write_log_line
	lea rax, [rip + open_console_keyboard]
	mov qword ptr [rbp - 224], rax
	lea rax, [rip + poll_console_keyboard_state]
	mov qword ptr [rbp - 216], rax
	lea rax, [rip + get_keyboard_text_buffer]
	mov qword ptr [rbp - 208], rax
	lea rdi, [rbp - 224]
	call set_keyboard_functions
	jmp .L1226a
.L122bc:
	mov ecx, GAME_A7EA2D8
	mov eax, dword ptr [rbp - 72]
	jmp .L12230
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
	.size initialize_console_keyboard, . - initialize_console_keyboard
.endif

// Opens the keyboard of the current user and logs the result.
.ifndef FROM_C_open_console_keyboard
	.section .text.open_console_keyboard,"ax",@progbits
	.globl open_console_keyboard
	.type open_console_keyboard,@function
open_console_keyboard:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 176
	mov dword ptr [rbp - 20], 4294967295
	lea rdi, [rbp - 20]
	call qword ptr [GAME_A7EA2D8]
	test eax, eax
	je .L12307
	lea rdi, [rip + aKeyboardNoUser]
	call write_log_line
	xor ebx, ebx
	jmp .L123a2
.L12307:
	mov word ptr [rip + windows_user_short_21a450], 0
	lea rax, [rip + windows_user_short_21a450]
	xorps xmm0, xmm0
	movaps xmmword ptr [rbp - 128], xmm0
	movaps xmmword ptr [rbp - 96], xmm0
	movaps xmmword ptr [rbp - 80], xmm0
	movaps xmmword ptr [rbp - 48], xmm0
	movaps xmmword ptr [rbp - 64], xmm0
	movaps xmmword ptr [rbp - 112], xmm0
	mov ecx, dword ptr [rbp - 20]
	mov dword ptr [rbp - 128], ecx
	mov dword ptr [rbp - 92], 200
	mov qword ptr [rbp - 88], rax
	movsd xmm0, qword ptr [rip + windows_user_long_16b4d0]
	movsd qword ptr [rbp - 80], xmm0
	movabs rax, 4294967297
	mov qword ptr [rbp - 72], rax
	lea rdi, [rbp - 128]
	xor esi, esi
	call qword ptr [GAME_A7EA7E8]
	test eax, eax
	sete bl
	je .L12396
	lea rdx, [rip + aKeyboardDoesNo]
	lea r14, [rbp - 192]
	mov esi, 64
	mov rdi, r14
	mov ecx, eax
	xor eax, eax
	call measure_text_length_import
	mov rdi, r14
	jmp .L1239d
.L12396:
	lea rdi, [rip + aKeyboardOpen]
.L1239d:
	call write_log_line
.L123a2:
	mov eax, ebx
	add rsp, 176
	pop rbx
	pop r14
	pop rbp
	ret
	.size open_console_keyboard, . - open_console_keyboard
.endif

// Asks the keyboard dialog's state and returns closed, running or cancelled.
.ifndef FROM_C_poll_console_keyboard_state
	.section .text.poll_console_keyboard_state,"ax",@progbits
	.globl poll_console_keyboard_state
	.type poll_console_keyboard_state,@function
poll_console_keyboard_state:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 24
	call qword ptr [GAME_A7EA7C8]
	cmp eax, 1
	je .L123fc
	cmp eax, 2
	jne .L12400
	movaps xmm0, xmmword ptr [rip + block_16bbe0]
	movaps xmmword ptr [rbp - 32], xmm0
	lea rdi, [rbp - 32]
	call qword ptr [GAME_A7EA7D0]
	or eax, dword ptr [rbp - 32]
	sete bl
	call qword ptr [GAME_A7EA7D8]
	mov word ptr [rip + windows_user_short_21a5e0], 0
	mov al, 2
	sub al, bl
	jmp .L12402
.L123fc:
	xor eax, eax
	jmp .L12402
.L12400:
	mov al, 2
.L12402:
	add rsp, 24
	pop rbx
	pop rbp
	ret
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
	.size poll_console_keyboard_state, . - poll_console_keyboard_state
.endif

// Returns the buffer that receives the typed text.
.ifndef FROM_C_get_keyboard_text_buffer
	.section .text.get_keyboard_text_buffer,"ax",@progbits
	.globl get_keyboard_text_buffer
	.type get_keyboard_text_buffer,@function
get_keyboard_text_buffer:
	push rbp
	mov rbp, rsp
	lea rax, [rip + windows_user_short_21a450]
	pop rbp
	ret
	int3
	int3
	int3
	.size get_keyboard_text_buffer, . - get_keyboard_text_buffer
.endif

// ANSI CreateWindowEx entry.
.ifndef FROM_C_CreateWindowExA
	.section .text.CreateWindowExA,"ax",@progbits
	.globl CreateWindowExA
	.type CreateWindowExA,@function
CreateWindowExA:
	lea rax, [rip + create_window_ex_ansi]
	jmp call_function_with_windows_args
	lea rax, [rip + unregister_class_ansi]
	jmp inside_434d7
	lea rax, [rip + find_window_ansi]
	jmp inside_434d7
	lea rax, [rip + find_window_ex_ansi]
	jmp inside_434d7
	lea rax, [rip + get_window_prop_ansi]
	jmp inside_434d7
	lea rax, [rip + set_window_prop_ansi]
	jmp inside_434d7
	lea rax, [rip + remove_window_prop_ansi]
	jmp inside_434d7
	lea rax, [rip + load_cursor_ansi]
	jmp inside_434d7
	lea rax, [rip + register_window_message_ansi]
	jmp inside_434d7
	lea rax, [rip + create_directory_ex_ansi]
	jmp inside_434d7
	lea rax, [rip + copy_file_ex_ansi]
	jmp inside_434d7
	lea rax, [rip + get_disk_space_ex_ansi]
	jmp inside_434d7
	lea rax, [rip + get_disk_space_ansi]
	jmp inside_434d7
	lea rax, [rip + get_drive_type_ansi]
	jmp inside_434d7
	lea rax, [rip + get_compressed_size_ansi]
	jmp inside_434d7
	.size CreateWindowExA, . - CreateWindowExA
.endif

// Registers a window class from ANSI names.
.ifndef FROM_C_RegisterClassA
	.section .text.RegisterClassA,"ax",@progbits
	.globl RegisterClassA
	.type RegisterClassA,@function
RegisterClassA:
	push rbp
	mov rbp, rsp
	push r14
	push rsi
	push rdi
	push rbx
	sub rsp, 800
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
	mov rbx, rcx
	cmp byte ptr [rip + windows_user_byte_3bf918], 0
	je .La2be8
.La2b2a:
	mov rsi, qword ptr [rbx + 64]
	lea r14, [rbp - 800]
	mov rdi, r14
	mov edx, 4294967295
	call convert_ansi_argument
	mov rax, qword ptr [rbx + 48]
	lea rcx, [rbp - 272]
	mov qword ptr [rcx + 48], rax
	movups xmm0, xmmword ptr [rbx]
	movups xmm1, xmmword ptr [rbx + 16]
	movups xmm2, xmmword ptr [rbx + 32]
	movaps xmmword ptr [rcx + 32], xmm2
	movaps xmmword ptr [rcx + 16], xmm1
	movaps xmmword ptr [rcx], xmm0
	mov qword ptr [rcx + 56], 0
	mov rax, qword ptr [r14 + 520]
	mov qword ptr [rcx + 64], rax
	call qword ptr [rip + windows_user_long_3bf910]
	mov ebx, eax
	mov rdi, qword ptr [r14 + 520]
	cmp rdi, r14
	je .La2b9c
	cmp rdi, 65536
	jb .La2b9c
	call free
.La2b9c:
	mov eax, ebx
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
	add rsp, 800
	pop rbx
	pop rdi
	pop rsi
	pop r14
	pop rbp
	ret
.La2be8:
	lea rdi, [rip + aRegisterclassw]
	call find_builtin_windows_function
	mov qword ptr [rip + windows_user_long_3bf910], rax
	mov byte ptr [rip + windows_user_byte_3bf918], 1
	jmp .La2b2a
	int3
	.size RegisterClassA, . - RegisterClassA
.endif

// Registers an extended window class from ANSI names.
.ifndef FROM_C_RegisterClassExA
	.section .text.RegisterClassExA,"ax",@progbits
	.globl RegisterClassExA
	.type RegisterClassExA,@function
RegisterClassExA:
	push rbp
	mov rbp, rsp
	push r14
	push rsi
	push rdi
	push rbx
	sub rsp, 800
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
	mov rbx, rcx
	cmp byte ptr [rip + windows_user_byte_3bf928], 0
	je .La2d15
.La2c64:
	mov rsi, qword ptr [rbx + 64]
	lea r14, [rbp - 800]
	mov rdi, r14
	mov edx, 4294967295
	call convert_ansi_argument
	lea rax, [rbp - 272]
	mov ecx, 10
	mov rdi, rax
	mov rsi, rbx
	rep movsq qword ptr es:[rdi], qword ptr [rsi]
	mov qword ptr [rax + 56], 0
	mov rcx, qword ptr [r14 + 520]
	mov qword ptr [rax + 64], rcx
	mov rcx, rax
	call qword ptr [rip + windows_user_long_3bf920]
	mov ebx, eax
	mov rdi, qword ptr [r14 + 520]
	cmp rdi, r14
	je .La2cc9
	cmp rdi, 65536
	jb .La2cc9
	call free
.La2cc9:
	mov eax, ebx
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
	add rsp, 800
	pop rbx
	pop rdi
	pop rsi
	pop r14
	pop rbp
	ret
.La2d15:
	lea rdi, [rip + aRegisterclasse]
	call find_builtin_windows_function
	mov qword ptr [rip + windows_user_long_3bf920], rax
	mov byte ptr [rip + windows_user_byte_3bf928], 1
	jmp .La2c64
	lea rax, [rip + GetDateFormatA]
	jmp inside_434d7
	lea rax, [rip + GetTimeFormatA]
	jmp inside_434d7
	lea rax, [rip + CompareStringA]
	jmp inside_434d7
	lea rax, [rip + LCMapStringA]
	jmp inside_434d7
	lea rax, [rip + GetStringTypeA]
	jmp inside_434d7
	lea rax, [rip + EnumSystemLocalesW]
	jmp inside_434d7
	lea rax, [rip + lstrlenA]
	jmp inside_434d7
	lea rax, [rip + lstrcmpA]
	jmp inside_434d7
	lea rax, [rip + lstrcmpW]
	jmp inside_434d7
	lea rax, [rip + lstrcpyA]
	jmp inside_434d7
	lea rax, [rip + lstrcpyW]
	jmp inside_434d7
	lea rax, [rip + lstrcpynA]
	jmp inside_434d7
	lea rax, [rip + lstrcpynW]
	jmp inside_434d7
	lea rax, [rip + lstrcatA]
	jmp inside_434d7
	lea rax, [rip + lstrcatW]
	jmp inside_434d7
	lea rax, [rip + CharLowerA]
	jmp inside_434d7
	lea rax, [rip + CharUpperA]
	jmp inside_434d7
	lea rax, [rip + CharLowerW]
	jmp inside_434d7
	lea rax, [rip + CharUpperW]
	jmp inside_434d7
	lea rax, [rip + CharLowerBuffA]
	jmp inside_434d7
	lea rax, [rip + CharUpperBuffA]
	jmp inside_434d7
	lea rax, [rip + CharLowerBuffW]
	jmp inside_434d7
	lea rax, [rip + CharUpperBuffW]
	jmp inside_434d7
	.size RegisterClassExA, . - RegisterClassExA
.endif

// Converts class and title and calls CreateWindowExW.
.ifndef FROM_C_create_window_ex_ansi
	.section .text.create_window_ex_ansi,"ax",@progbits
	.globl create_window_ex_ansi
	.type create_window_ex_ansi,@function
create_window_ex_ansi:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 1176
	mov dword ptr [rbp - 48], r9d
	mov dword ptr [rbp - 52], r8d
	mov dword ptr [rbp - 56], ecx
	mov rbx, rdx
	mov r15, rsi
	mov dword ptr [rbp - 44], edi
	cmp byte ptr [rip + windows_user_byte_3bf748], 1
	jne .La4056
	mov r14, qword ptr [rip + windows_user_long_3bf740]
.La3f82:
	lea r13, [rbp - 584]
	mov rdi, r13
	mov rsi, r15
	mov edx, 4294967295
	call convert_ansi_argument
	mov r15, qword ptr [r13 + 520]
	lea r12, [rbp - 1112]
	mov rdi, r12
	mov rsi, rbx
	mov edx, 4294967295
	call convert_ansi_argument
	mov r8, qword ptr [r12 + 520]
	mov rax, qword ptr [rbp + 56]
	mov qword ptr [rsp + 88], rax
	mov rax, qword ptr [rbp + 48]
	mov qword ptr [rsp + 80], rax
	mov rax, qword ptr [rbp + 40]
	mov qword ptr [rsp + 72], rax
	mov rax, qword ptr [rbp + 32]
	mov qword ptr [rsp + 64], rax
	mov eax, dword ptr [rbp + 24]
	mov dword ptr [rsp + 56], eax
	mov eax, dword ptr [rbp + 16]
	mov dword ptr [rsp + 48], eax
	mov eax, dword ptr [rbp - 48]
	mov dword ptr [rsp + 40], eax
	mov eax, dword ptr [rbp - 52]
	mov dword ptr [rsp + 32], eax
	mov ecx, dword ptr [rbp - 44]
	mov rdx, r15
	mov r9d, dword ptr [rbp - 56]
	call r14
	mov rbx, rax
	mov rdi, qword ptr [r12 + 520]
	cmp rdi, r12
	je .La402a
	cmp rdi, 65536
	jb .La402a
	call free
.La402a:
	mov rdi, qword ptr [rbp - 64]
	cmp rdi, r13
	je .La4041
	cmp rdi, 65536
	jb .La4041
	call free
.La4041:
	mov rax, rbx
	add rsp, 1176
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.La4056:
	lea rdi, [rip + aCreatewindowex]
	call find_builtin_windows_function
	mov r14, rax
	mov qword ptr [rip + windows_user_long_3bf740], rax
	mov byte ptr [rip + windows_user_byte_3bf748], 1
	jmp .La3f82
	.size create_window_ex_ansi, . - create_window_ex_ansi
.endif

// Converts the name and calls UnregisterClassW.
.ifndef FROM_C_unregister_class_ansi
	.section .text.unregister_class_ansi,"ax",@progbits
	.globl unregister_class_ansi
	.type unregister_class_ansi,@function
unregister_class_ansi:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 560
	mov rbx, rsi
	mov r14, rdi
	cmp byte ptr [rip + windows_user_byte_3bf758], 1
	jne .La40f4
	mov r15, qword ptr [rip + windows_user_long_3bf750]
.La40a0:
	lea r12, [rbp - 560]
	mov rdi, r12
	mov rsi, r14
	mov edx, 4294967295
	call convert_ansi_argument
	mov rcx, qword ptr [r12 + 520]
	mov rdx, rbx
	call r15
	mov ebx, eax
	mov rdi, qword ptr [r12 + 520]
	cmp rdi, r12
	je .La40e2
	cmp rdi, 65536
	jb .La40e2
	call free
.La40e2:
	mov eax, ebx
	add rsp, 560
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
.La40f4:
	lea rdi, [rip + aUnregisterclas]
	call find_builtin_windows_function
	mov r15, rax
	mov qword ptr [rip + windows_user_long_3bf750], rax
	mov byte ptr [rip + windows_user_byte_3bf758], 1
	jmp .La40a0
	int3
	.size unregister_class_ansi, . - unregister_class_ansi
.endif

// Converts class and title and calls FindWindowW.
.ifndef FROM_C_find_window_ansi
	.section .text.find_window_ansi,"ax",@progbits
	.globl find_window_ansi
	.type find_window_ansi,@function
find_window_ansi:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 1096
	mov r14, rsi
	mov r12, rdi
	cmp byte ptr [rip + windows_user_byte_3bf768], 1
	jne .La41cd
	mov r15, qword ptr [rip + windows_user_long_3bf760]
.La4142:
	lea rbx, [rbp - 568]
	mov rdi, rbx
	mov rsi, r12
	mov edx, 4294967295
	call convert_ansi_argument
	mov r12, qword ptr [rbx + 520]
	lea r13, [rbp - 1096]
	mov rdi, r13
	mov rsi, r14
	mov edx, 4294967295
	call convert_ansi_argument
	mov rdx, qword ptr [r13 + 520]
	mov rcx, r12
	call r15
	mov r14, rax
	mov rdi, qword ptr [r13 + 520]
	cmp rdi, r13
	je .La41a1
	cmp rdi, 65536
	jb .La41a1
	call free
.La41a1:
	mov rdi, qword ptr [rbp - 48]
	cmp rdi, rbx
	je .La41b8
	cmp rdi, 65536
	jb .La41b8
	call free
.La41b8:
	mov rax, r14
	add rsp, 1096
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.La41cd:
	lea rdi, [rip + aFindwindoww]
	call find_builtin_windows_function
	mov r15, rax
	mov qword ptr [rip + windows_user_long_3bf760], rax
	mov byte ptr [rip + windows_user_byte_3bf768], 1
	jmp .La4142
	int3
	.size find_window_ansi, . - find_window_ansi
.endif

// Converts class and title and calls FindWindowExW.
.ifndef FROM_C_find_window_ex_ansi
	.section .text.find_window_ex_ansi,"ax",@progbits
	.globl find_window_ex_ansi
	.type find_window_ex_ansi,@function
find_window_ex_ansi:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 1096
	mov r12, rcx
	mov rbx, rdx
	mov qword ptr [rbp - 48], rsi
	mov r15, rdi
	cmp byte ptr [rip + windows_user_byte_3bf778], 1
	jne .La42be
	mov r13, qword ptr [rip + windows_user_long_3bf770]
.La4225:
	lea r14, [rbp - 576]
	mov rdi, r14
	mov rsi, rbx
	mov edx, 4294967295
	call convert_ansi_argument
	mov rbx, qword ptr [r14 + 520]
	lea r14, [rbp - 1104]
	mov rdi, r14
	mov rsi, r12
	mov edx, 4294967295
	call convert_ansi_argument
	mov r9, qword ptr [r14 + 520]
	mov rcx, r15
	mov rdx, qword ptr [rbp - 48]
	mov r8, rbx
	call r13
	mov rbx, rax
	mov rdi, qword ptr [r14 + 520]
	cmp rdi, r14
	je .La428b
	cmp rdi, 65536
	jb .La428b
	call free
.La428b:
	mov rdi, qword ptr [rbp - 56]
	lea rax, [rbp - 576]
	cmp rdi, rax
	je .La42a9
	cmp rdi, 65536
	jb .La42a9
	call free
.La42a9:
	mov rax, rbx
	add rsp, 1096
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.La42be:
	lea rdi, [rip + aFindwindowexw]
	call find_builtin_windows_function
	mov r13, rax
	mov qword ptr [rip + windows_user_long_3bf770], rax
	mov byte ptr [rip + windows_user_byte_3bf778], 1
	jmp .La4225
	.size find_window_ex_ansi, . - find_window_ex_ansi
.endif

// Converts the name and calls GetPropW.
.ifndef FROM_C_get_window_prop_ansi
	.section .text.get_window_prop_ansi,"ax",@progbits
	.globl get_window_prop_ansi
	.type get_window_prop_ansi,@function
get_window_prop_ansi:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 560
	mov r14, rsi
	mov rbx, rdi
	cmp byte ptr [rip + windows_user_byte_3bf788], 1
	jne .La435e
	mov r15, qword ptr [rip + windows_user_long_3bf780]
.La4308:
	lea r12, [rbp - 560]
	mov rdi, r12
	mov rsi, r14
	mov edx, 4294967295
	call convert_ansi_argument
	mov rdx, qword ptr [r12 + 520]
	mov rcx, rbx
	call r15
	mov rbx, rax
	mov rdi, qword ptr [r12 + 520]
	cmp rdi, r12
	je .La434b
	cmp rdi, 65536
	jb .La434b
	call free
.La434b:
	mov rax, rbx
	add rsp, 560
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
.La435e:
	lea rdi, [rip + aGetpropw]
	call find_builtin_windows_function
	mov r15, rax
	mov qword ptr [rip + windows_user_long_3bf780], rax
	mov byte ptr [rip + windows_user_byte_3bf788], 1
	jmp .La4308
	int3
	.size get_window_prop_ansi, . - get_window_prop_ansi
.endif

// Converts the name and calls SetPropW.
.ifndef FROM_C_set_window_prop_ansi
	.section .text.set_window_prop_ansi,"ax",@progbits
	.globl set_window_prop_ansi
	.type set_window_prop_ansi,@function
set_window_prop_ansi:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 568
	mov rbx, rdx
	mov r15, rsi
	mov r14, rdi
	cmp byte ptr [rip + windows_user_byte_3bf798], 1
	jne .La4402
	mov r12, qword ptr [rip + windows_user_long_3bf790]
.La43ab:
	lea r13, [rbp - 568]
	mov rdi, r13
	mov rsi, r15
	mov edx, 4294967295
	call convert_ansi_argument
	mov rdx, qword ptr [r13 + 520]
	mov rcx, r14
	mov r8, rbx
	call r12
	mov ebx, eax
	mov rdi, qword ptr [r13 + 520]
	cmp rdi, r13
	je .La43ee
	cmp rdi, 65536
	jb .La43ee
	call free
.La43ee:
	mov eax, ebx
	add rsp, 568
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.La4402:
	lea rdi, [rip + aSetpropw]
	call find_builtin_windows_function
	mov r12, rax
	mov qword ptr [rip + windows_user_long_3bf790], rax
	mov byte ptr [rip + windows_user_byte_3bf798], 1
	jmp .La43ab
	int3
	.size set_window_prop_ansi, . - set_window_prop_ansi
.endif

// Converts the name and calls RemovePropW.
.ifndef FROM_C_remove_window_prop_ansi
	.section .text.remove_window_prop_ansi,"ax",@progbits
	.globl remove_window_prop_ansi
	.type remove_window_prop_ansi,@function
remove_window_prop_ansi:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 560
	mov r14, rsi
	mov rbx, rdi
	cmp byte ptr [rip + windows_user_byte_3bf7a8], 1
	jne .La44a0
	mov r15, qword ptr [rip + windows_user_long_3bf7a0]
.La444a:
	lea r12, [rbp - 560]
	mov rdi, r12
	mov rsi, r14
	mov edx, 4294967295
	call convert_ansi_argument
	mov rdx, qword ptr [r12 + 520]
	mov rcx, rbx
	call r15
	mov rbx, rax
	mov rdi, qword ptr [r12 + 520]
	cmp rdi, r12
	je .La448d
	cmp rdi, 65536
	jb .La448d
	call free
.La448d:
	mov rax, rbx
	add rsp, 560
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
.La44a0:
	lea rdi, [rip + aRemovepropw]
	call find_builtin_windows_function
	mov r15, rax
	mov qword ptr [rip + windows_user_long_3bf7a0], rax
	mov byte ptr [rip + windows_user_byte_3bf7a8], 1
	jmp .La444a
	int3
	.size remove_window_prop_ansi, . - remove_window_prop_ansi
.endif

// Converts the name and calls LoadCursorW.
.ifndef FROM_C_load_cursor_ansi
	.section .text.load_cursor_ansi,"ax",@progbits
	.globl load_cursor_ansi
	.type load_cursor_ansi,@function
load_cursor_ansi:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 560
	mov r14, rsi
	mov rbx, rdi
	cmp byte ptr [rip + windows_user_byte_3bf7b8], 1
	jne .La453e
	mov r15, qword ptr [rip + windows_user_long_3bf7b0]
.La44e8:
	lea r12, [rbp - 560]
	mov rdi, r12
	mov rsi, r14
	mov edx, 4294967295
	call convert_ansi_argument
	mov rdx, qword ptr [r12 + 520]
	mov rcx, rbx
	call r15
	mov rbx, rax
	mov rdi, qword ptr [r12 + 520]
	cmp rdi, r12
	je .La452b
	cmp rdi, 65536
	jb .La452b
	call free
.La452b:
	mov rax, rbx
	add rsp, 560
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
.La453e:
	lea rdi, [rip + aLoadcursorw]
	call find_builtin_windows_function
	mov r15, rax
	mov qword ptr [rip + windows_user_long_3bf7b0], rax
	mov byte ptr [rip + windows_user_byte_3bf7b8], 1
	jmp .La44e8
	int3
	.size load_cursor_ansi, . - load_cursor_ansi
.endif

// Converts the name and calls RegisterWindowMessageW.
.ifndef FROM_C_register_window_message_ansi
	.section .text.register_window_message_ansi,"ax",@progbits
	.globl register_window_message_ansi
	.type register_window_message_ansi,@function
register_window_message_ansi:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 568
	mov rbx, rdi
	cmp byte ptr [rip + windows_user_byte_3bf7c8], 1
	jne .La45ce
	mov r14, qword ptr [rip + windows_user_long_3bf7c0]
.La4581:
	lea r15, [rbp - 552]
	mov rdi, r15
	mov rsi, rbx
	mov edx, 4294967295
	call convert_ansi_argument
	mov rcx, qword ptr [r15 + 520]
	call r14
	mov ebx, eax
	mov rdi, qword ptr [r15 + 520]
	cmp rdi, r15
	je .La45be
	cmp rdi, 65536
	jb .La45be
	call free
.La45be:
	mov eax, ebx
	add rsp, 568
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
.La45ce:
	lea rdi, [rip + aRegisterwindow]
	call find_builtin_windows_function
	mov r14, rax
	mov qword ptr [rip + windows_user_long_3bf7c0], rax
	mov byte ptr [rip + windows_user_byte_3bf7c8], 1
	jmp .La4581
	int3
	.size register_window_message_ansi, . - register_window_message_ansi
.endif

// Gets a window class name through GetClassNameW and converts it to narrow text.
.ifndef FROM_C_GetClassNameA
	.section .text.GetClassNameA,"ax",@progbits
	.globl GetClassNameA
	.type GetClassNameA,@function
GetClassNameA:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 568
	mov ebx, edx
	mov r14, rsi
	mov r15, rdi
	cmp byte ptr [rip + windows_user_byte_3bf8c8], 0
	je .La5462
.La541b:
	test ebx, ebx
	jle .La5452
	lea rdx, [rbp - 560]
	mov rcx, r15
	mov r8d, 260
	call qword ptr [rip + windows_user_long_3bf8c0]
	test eax, eax
	je .La5452
	lea rdi, [rbp - 560]
	lea r8, [rbp - 25]
	mov esi, eax
	mov rdx, r14
	mov ecx, ebx
	call narrow_into_limited_buffer
	jmp .La5454
.La5452:
	xor eax, eax
.La5454:
	add rsp, 568
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
.La5462:
	lea rdi, [rip + aGetclassnamew]
	call find_builtin_windows_function
	mov qword ptr [rip + windows_user_long_3bf8c0], rax
	mov byte ptr [rip + windows_user_byte_3bf8c8], 1
	jmp .La541b
	.size GetClassNameA, . - GetClassNameA
.endif

// Returns a cached picture of one of the standard mouse cursors.
.ifndef FROM_C_get_cursor_image
	.section .text.get_cursor_image,"ax",@progbits
	.globl get_cursor_image
	.type get_cursor_image,@function
get_cursor_image:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 104
	mov r14d, edx
	mov rbx, rdi
	xor r15d, r15d
	cmp esi, 8
	cmovb r15d, esi
	lea rax, [r15 + 2*r15]
	lea rcx, [rip + windows_user_data_3d78a0]
	lea r12, [rcx + 8*rax]
	cmp qword ptr [r12 + 16], 0
	je .Lb9101
	lea rax, [rip + windows_user_data_3d7960]
	cmp dword ptr [rax + 4*r15], r14d
	je .Lb9293
.Lb9101:
	lea rax, [r15 + 8*r15]
	shl rax, 10
	lea rdx, [rip + windows_user_data_3c58a0]
	add rdx, rax
	cmp r15, 2
	je .Lb9139
	cmp r15d, 1
	jne .Lb9170
	lea rax, [rip + windows_user_pointer_1f1cd0]
	lea rsi, [rbp - 112]
	mov qword ptr [rsi], rax
	mov dword ptr [rsi + 8], 3
	jmp .Lb924f
.Lb9139:
	lea rax, [rip + windows_user_pointer_1f1d00]
	lea rsi, [rbp - 112]
	mov qword ptr [rsi], rax
	mov dword ptr [rsi + 8], 6
	movaps xmm0, xmmword ptr [rip + windows_user_block_16c2e0]
	movups xmmword ptr [rsi + 12], xmm0
	lea rax, [rip + windows_user_data_1bbd10]
	mov qword ptr [rsi + 32], rax
	mov dword ptr [rsi + 40], 3
	jmp .Lb9269
.Lb9170:
	lea ecx, [r15 - 3]
	cmp ecx, 4
	ja .Lb92b6
	xor eax, eax
	cmp r15, 7
	sete al
	inc eax
	cmp r15d, 7
	mov r9d, ecx
	lea rsi, [rip + windows_user_data_1bbd90]
	lea rcx, [rip + windows_user_data_1bbde0]
	cmove rcx, rsi
	lea rsi, [rip + windows_user_data_3d7980]
	xor edi, edi
	shl r9, 4
	lea r8, [rip + windows_user_data_1bbd40]
	add r8, r9
	movaps xmm0, xmmword ptr [rip + block_16c1e0]
	movabs r9, 4586465858796126218
	mov r10, rsi
.Lb91cc:
	movsd xmm1, qword ptr [r8 + 8*rdi]
	movaps xmm2, xmm1
	shufps xmm2, xmm1, 225
	xor r11d, r11d
.Lb91dc:
	movss xmm3, dword ptr [rcx + 8*r11]
	movss xmm4, dword ptr [rcx + 8*r11 + 4]
	movaps xmm5, xmm4
	xorps xmm5, xmm0
	insertps xmm5, xmm4, 28
	mulps xmm5, xmm2
	movsldup xmm3, xmm3
	mulps xmm3, xmm1
	addps xmm3, xmm5
	movlps qword ptr [r10 + 8*r11], xmm3
	inc r11
	cmp r11, 10
	jne .Lb91dc
	lea r11, [rdi + 4*rdi]
	shl r11, 4
	add r11, rsi
	mov r13, rdi
	shl r13, 4
	mov qword ptr [rbp + r13 - 144], r11
	mov qword ptr [rbp + r13 - 136], r9
	inc rdi
	add r10, 80
	cmp rdi, rax
	jne .Lb91cc
	lea rcx, [rbp - 144]
	lea rsi, [rbp - 112]
	mov qword ptr [rsi], rcx
	mov dword ptr [rsi + 8], eax
.Lb924f:
	movaps xmm0, xmmword ptr [rip + windows_user_block_16bfb0]
.Lb9256:
	movups xmmword ptr [rsi + 12], xmm0
	mov qword ptr [rsi + 32], 0
	mov dword ptr [rsi + 40], 0
.Lb9269:
	mov byte ptr [rsi + 44], 0
.Lb926d:
	lea rdi, [rbp - 64]
	call rasterize_cursor_outline
	mov rax, qword ptr [rbp - 48]
	mov qword ptr [r12 + 16], rax
	movups xmm0, xmmword ptr [rbp - 64]
	movups xmmword ptr [r12], xmm0
	lea rax, [rip + windows_user_data_3d7960]
	mov dword ptr [rax + 4*r15], r14d
.Lb9293:
	mov rax, qword ptr [r12 + 16]
	mov qword ptr [rbx + 16], rax
	movups xmm0, xmmword ptr [r12]
	movups xmmword ptr [rbx], xmm0
	mov rax, rbx
	add rsp, 104
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.Lb92b6:
	cmp r14d, 2
	je .Lb9321
	cmp r14d, 3
	je .Lb9300
	cmp r14d, 4
	jne .Lb9342
	lea rax, [rip + windows_user_pointer_1f1d60]
	lea rsi, [rbp - 112]
	mov qword ptr [rsi], rax
	mov dword ptr [rsi + 8], 1
	movaps xmm0, xmmword ptr [rip + windows_user_block_16b450]
	movups xmmword ptr [rsi + 12], xmm0
	mov qword ptr [rsi + 32], 0
	mov dword ptr [rsi + 40], 0
	mov byte ptr [rsi + 44], 1
	jmp .Lb926d
.Lb9300:
	lea rax, [rip + windows_user_pointer_1f1d80]
	lea rsi, [rbp - 112]
	mov qword ptr [rsi], rax
	mov dword ptr [rsi + 8], 2
	movaps xmm0, xmmword ptr [rip + windows_user_block_16c1b0]
	jmp .Lb9256
.Lb9321:
	lea rax, [rip + windows_user_pointer_1f1d70]
	lea rsi, [rbp - 112]
	mov qword ptr [rsi], rax
	mov dword ptr [rsi + 8], 1
	movaps xmm0, xmmword ptr [rip + windows_user_block_16c270]
	jmp .Lb9256
.Lb9342:
	lea rax, [rip + windows_user_pointer_1f1da0]
	lea rsi, [rbp - 112]
	mov qword ptr [rsi], rax
	mov dword ptr [rsi + 8], 1
	movaps xmm0, xmmword ptr [rip + windows_user_block_16b320]
	jmp .Lb9256
	.size get_cursor_image, . - get_cursor_image
.endif

// Turns a standard cursor id into a shape number.
.ifndef FROM_C_map_cursor_id_to_shape
	.section .text.map_cursor_id_to_shape,"ax",@progbits
	.globl map_cursor_id_to_shape
	.type map_cursor_id_to_shape,@function
map_cursor_id_to_shape:
	push rbp
	mov rbp, rsp
	lea rax, [rdi - 32642]
	cmp rax, 7
	ja .Lb938b
	lea rcx, [rip + jpt_B9382]
	movsxd rax, dword ptr [rcx + 4*rax]
	add rax, rcx
	jmp rax
	mov eax, 3
	jmp .Lb93be
.Lb938b:
	mov eax, 1
	cmp rdi, 32513
	je .Lb93be
	xor eax, eax
	jmp .Lb93be
	mov eax, 5
	jmp .Lb93be
	mov eax, 2
	jmp .Lb93be
	mov eax, 6
	jmp .Lb93be
	mov eax, 4
	jmp .Lb93be
	mov eax, 7
.Lb93be:
	pop rbp
	ret
	.size map_cursor_id_to_shape, . - map_cursor_id_to_shape
.endif

// Draws a cursor picture from outline points.
.ifndef FROM_C_rasterize_cursor_outline
	.section .text.rasterize_cursor_outline,"ax",@progbits
	.globl rasterize_cursor_outline
	.type rasterize_cursor_outline,@function
rasterize_cursor_outline:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 216
	mov qword ptr [rbp - 104], rdx
	mov r15, rsi
	mov r9, rdi
	mov eax, dword ptr [rsi + 8]
	test eax, eax
	jle .Lb9478
	mov rcx, qword ptr [r15]
	movss xmm1, dword ptr [r15 + 24]
	movaps xmm0, xmmword ptr [rip + windows_user_block_16b520]
	movaps xmm5, xmmword ptr [rip + windows_user_block_16ba70]
	xor edx, edx
.Lb9402:
	mov rdi, rdx
	shl rdi, 4
	mov esi, dword ptr [rcx + rdi + 8]
	test esi, esi
	jle .Lb945d
	xorps xmm2, xmm2
	test rdx, rdx
	jne .Lb9423
	movaps xmm3, xmm1
	maxss xmm3, xmm2
	movaps xmm2, xmm3
.Lb9423:
	addss xmm2, dword ptr [rcx + rdi + 12]
	mov rdi, qword ptr [rcx + rdi]
	movsldup xmm2, xmm2
	xor r8d, r8d
	movaps xmm4, xmm5
	movaps xmm3, xmm0
.Lb943a:
	movsd xmm0, qword ptr [rdi + 8*r8]
	movaps xmm5, xmm0
	subps xmm5, xmm2
	minps xmm5, xmm4
	addps xmm0, xmm2
	maxps xmm0, xmm3
	inc r8
	movaps xmm4, xmm5
	movaps xmm3, xmm0
	cmp rsi, r8
	jne .Lb943a
.Lb945d:
	inc rdx
	cmp rdx, rax
	jne .Lb9402
	movaps xmm1, xmm5
	addps xmm1, xmmword ptr [rip + windows_user_block_16be40]
	addps xmm0, xmmword ptr [rip + windows_user_block_16b460]
	jmp .Lb9486
.Lb9478:
	movaps xmm0, xmmword ptr [rip + windows_user_block_16b520]
	movaps xmm1, xmmword ptr [rip + windows_user_block_16ba70]
.Lb9486:
	subps xmm0, xmm1
	cvttss2si esi, xmm0
	movshdup xmm0, xmm0
	cvttss2si eax, xmm0
	mov ecx, 47
	cmp esi, ecx
	mov edx, 47
	mov dword ptr [rbp - 60], esi
	cmovl edx, esi
	inc edx
	cmp eax, ecx
	cmovl ecx, eax
	test eax, eax
	movaps xmmword ptr [rbp - 192], xmm1
	js .Lb98a8
	mov qword ptr [rbp - 136], r9
	movshdup xmm0, xmm1
	movaps xmmword ptr [rbp - 224], xmm0
	inc ecx
	mov dword ptr [rbp - 44], edx
	mov eax, edx
	mov qword ptr [rbp - 152], rax
	xor eax, eax
	mov qword ptr [rbp - 56], rax
	lea r12, [rip + windows_user_data_1bbe30]
	mov qword ptr [rbp - 144], rcx
.Lb94f1:
	cmp dword ptr [rbp - 60], 0
	js .Lb987e
	mov rcx, qword ptr [rbp - 56]
	xorps xmm0, xmm0
	cvtsi2ss xmm0, ecx
	addss xmm0, dword ptr [rbp - 224]
	movss dword ptr [rbp - 64], xmm0
	mov eax, dword ptr [rbp - 44]
	imul eax, ecx
	mov rcx, qword ptr [rbp - 104]
	lea rax, [rcx + 4*rax]
	mov qword ptr [rbp - 160], rax
	xor eax, eax
.Lb952a:
	xorps xmm0, xmm0
	movaps xmmword ptr [rbp - 96], xmm0
	mov qword ptr [rbp - 168], rax
	xorps xmm0, xmm0
	cvtsi2ss xmm0, eax
	addss xmm0, xmm1
	movss dword ptr [rbp - 76], xmm0
	movss xmm0, dword ptr [r15 + 20]
	xorps xmm0, xmmword ptr [rip + block_16c1e0]
	movaps xmmword ptr [rbp - 240], xmm0
	mov ebx, dword ptr [r15 + 40]
	mov rax, qword ptr [r15 + 32]
	mov r13b, byte ptr [r15 + 44]
	add rax, 12
	mov qword ptr [rbp - 176], rax
	xor eax, eax
	xorps xmm2, xmm2
.Lb9578:
	mov dword ptr [rbp - 68], eax
	xorps xmm1, xmm1
	cvtsi2ss xmm1, eax
	addss xmm1, dword ptr [rip + int_16c700]
	mulss xmm1, dword ptr [rip + int_16c6b0]
	addss xmm1, dword ptr [rbp - 64]
	movaps xmm0, xmm1
	addss xmm0, dword ptr [rip + int_16c5e8]
	movss dword ptr [rbp - 72], xmm0
	xor r14d, r14d
	movaps xmmword ptr [rbp - 128], xmm1
.Lb95ae:
	movaps xmmword ptr [rbp - 256], xmm2
	xorps xmm0, xmm0
	cvtsi2ss xmm0, r14d
	addss xmm0, dword ptr [rip + int_16c700]
	mulss xmm0, dword ptr [rip + int_16c6b0]
	addss xmm0, dword ptr [rbp - 76]
	mov rdi, r15
	movaps xmmword ptr [rbp - 208], xmm0
	call measure_distance_to_outline
	xorps xmm7, xmm7
	ucomiss xmm7, xmm0
	jae .Lb964d
	movaps xmm0, xmmword ptr [rbp - 208]
	addss xmm0, dword ptr [rip + int_16c684]
	mov rdi, r15
	movss xmm1, dword ptr [rbp - 72]
	call measure_distance_to_outline
	movss xmm1, dword ptr [rip + int_16c5ec]
	subss xmm1, xmm0
	divss xmm1, dword ptr [rip + int_16c888]
	movss xmm0, dword ptr [rip + int_16c594]
	minss xmm0, xmm1
	cmpltss xmm1, dword ptr [rip + int_16c598]
	andnps xmm1, xmm0
	mulss xmm1, dword ptr [rip + windows_user_int_16c558]
	movaps xmm2, xmmword ptr [rbp - 256]
	addss xmm2, xmm1
	movaps xmm1, xmmword ptr [rbp - 128]
	jmp .Lb97dc
.Lb964d:
	movaps xmm11, xmmword ptr [rbp - 208]
	ucomiss xmm0, dword ptr [rbp - 240]
	seta al
	ja .Lb9738
	test ebx, ebx
	movss xmm8, dword ptr [rip + int_16c594]
	movss xmm9, dword ptr [rip + int_16c9c8]
	movaps xmm1, xmmword ptr [rbp - 128]
	jle .Lb973c
	mov edx, 1
	mov rcx, qword ptr [rbp - 176]
.Lb968f:
	movaps xmm0, xmm11
	insertps xmm0, dword ptr [rcx - 4], 16
	movss xmm3, dword ptr [rcx - 12]
	movss xmm2, dword ptr [rcx - 8]
	movsldup xmm3, xmm3
	subps xmm0, xmm3
	movaps xmm10, xmm1
	insertps xmm10, dword ptr [rcx], 16
	movsldup xmm2, xmm2
	subps xmm10, xmm2
	movshdup xmm2, xmm10
	movaps xmm3, xmm2
	mulps xmm3, xmm10
	movshdup xmm4, xmm0
	movaps xmm5, xmm0
	mulps xmm5, xmm4
	addps xmm5, xmm3
	movshdup xmm3, xmm5
	divss xmm5, xmm3
	xorps xmm6, xmm6
	cmpltss xmm6, xmm3
	andps xmm6, xmm5
	movaps xmm3, xmm8
	minss xmm3, xmm6
	cmpltss xmm6, xmm7
	andnps xmm6, xmm3
	mulss xmm4, xmm6
	subss xmm0, xmm4
	mulss xmm6, xmm2
	subss xmm10, xmm6
	mulss xmm10, xmm10
	mulss xmm0, xmm0
	addss xmm0, xmm10
	ucomiss xmm9, xmm0
	seta al
	ja .Lb973c
	lea rsi, [rdx + 1]
	add rcx, 16
	cmp rdx, rbx
	mov rdx, rsi
	jb .Lb968f
	jmp .Lb973c
.Lb9738:
	movaps xmm1, xmmword ptr [rbp - 128]
.Lb973c:
	lea rcx, [rip + windows_user_data_1bbe3c]
	test r13b, r13b
	je .Lb97a9
	mulss xmm11, dword ptr [rip + windows_user_int_16c8b8]
	addss xmm11, xmm1
	movss xmm0, dword ptr [rip + windows_user_int_16c968]
	ucomiss xmm0, xmm11
	lea rcx, [rip + windows_user_data_1bbe48]
	ja .Lb97a9
	ucomiss xmm11, dword ptr [rip + windows_user_int_16c8bc]
	lea rcx, [rip + windows_user_data_1bbe48]
	jae .Lb97a9
	movss xmm0, dword ptr [rip + windows_user_int_16c554]
	ucomiss xmm0, xmm11
	lea rdx, [rip + windows_user_data_1bbe3c]
	mov rcx, rdx
	lea rsi, [rip + windows_user_data_1bbe54]
	cmova rcx, rsi
	ucomiss xmm11, dword ptr [rip + windows_user_int_16c868]
	cmovb rcx, rdx
.Lb97a9:
	xor edx, edx
.Lb97ab:
	test al, al
	mov rsi, rcx
	cmovne rsi, r12
	movss xmm0, dword ptr [rsi + rdx]
	addss xmm0, dword ptr [rbp + rdx - 96]
	movss dword ptr [rbp + rdx - 96], xmm0
	add rdx, 4
	cmp rdx, 12
	jne .Lb97ab
	movss xmm2, dword ptr [rbp - 84]
	addss xmm2, dword ptr [rip + int_16c898]
.Lb97dc:
	movss dword ptr [rbp - 84], xmm2
	inc r14d
	cmp r14d, 4
	jne .Lb95ae
	mov eax, dword ptr [rbp - 68]
	inc eax
	cmp eax, 4
	jne .Lb9578
	movaps xmm0, xmmword ptr [rbp - 96]
	mulps xmm0, xmmword ptr [rip + block_16bf50]
	addps xmm0, xmmword ptr [rip + block_16c150]
	cvttps2dq xmm1, xmm0
	movdqa xmm2, xmm1
	psrad xmm2, 31
	subps xmm0, xmmword ptr [rip + block_16ba40]
	cvttps2dq xmm0, xmm0
	pand xmm0, xmm2
	por xmm0, xmm1
	pextrd eax, xmm0, 3
	shl eax, 24
	movd ecx, xmm0
	shl ecx, 16
	or ecx, eax
	pextrd eax, xmm0, 1
	shl eax, 8
	pextrd edx, xmm0, 2
	or edx, eax
	or edx, ecx
	mov rax, qword ptr [rbp - 160]
	mov rcx, qword ptr [rbp - 168]
	mov dword ptr [rax + 4*rcx], edx
	mov rax, rcx
	inc rax
	cmp rax, qword ptr [rbp - 152]
	movaps xmm1, xmmword ptr [rbp - 192]
	jne .Lb952a
.Lb987e:
	mov rdx, qword ptr [rbp - 56]
	inc rdx
	mov rcx, qword ptr [rbp - 144]
	mov rax, rdx
	mov qword ptr [rbp - 56], rdx
	cmp rdx, rcx
	jne .Lb94f1
	mov r9, qword ptr [rbp - 136]
	mov edx, dword ptr [rbp - 44]
	jmp .Lb98aa
.Lb98a8:
	inc ecx
.Lb98aa:
	mov dword ptr [r9], edx
	mov dword ptr [r9 + 4], ecx
	movsd xmm0, qword ptr [r15 + 12]
	subps xmm0, xmmword ptr [rbp - 192]
	movlps qword ptr [r9 + 8], xmm0
	mov rax, qword ptr [rbp - 104]
	mov qword ptr [r9 + 16], rax
	mov rax, r9
	add rsp, 216
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size rasterize_cursor_outline, . - rasterize_cursor_outline
.endif

// Sets access denied and returns false.
.ifndef FROM_C_deny_access_window_stub
	.section .text.deny_access_window_stub,"ax",@progbits
	.globl deny_access_window_stub
	.type deny_access_window_stub,@function
deny_access_window_stub:
	push rbp
	mov rbp, rsp
	call get_current_thread_block
	mov dword ptr [rax + 7820], 5
	xor eax, eax
	pop rbp
	ret
	.size deny_access_window_stub, . - deny_access_window_stub
.endif

// Stub that reports success.
.ifndef FROM_C_return_true_user_stub
	.section .text.return_true_user_stub,"ax",@progbits
	.globl return_true_user_stub
	.type return_true_user_stub,@function
return_true_user_stub:
	push rbp
	mov rbp, rsp
	mov eax, 1
	pop rbp
	ret
	.size return_true_user_stub, . - return_true_user_stub
.endif

// Second stub that reports success.
.ifndef FROM_C_return_true_window_stub
	.section .text.return_true_window_stub,"ax",@progbits
	.globl return_true_window_stub
	.type return_true_window_stub,@function
return_true_window_stub:
	push rbp
	mov rbp, rsp
	mov eax, 1
	pop rbp
	ret
	.size return_true_window_stub, . - return_true_window_stub
.endif

// Stub that returns zero.
.ifndef FROM_C_return_zero_user_stub
	.section .text.return_zero_user_stub,"ax",@progbits
	.globl return_zero_user_stub
	.type return_zero_user_stub,@function
return_zero_user_stub:
	push rbp
	mov rbp, rsp
	xor eax, eax
	pop rbp
	ret
	.size return_zero_user_stub, . - return_zero_user_stub
.endif

// Second stub that returns zero.
.ifndef FROM_C_return_zero_window_stub
	.section .text.return_zero_window_stub,"ax",@progbits
	.globl return_zero_window_stub
	.type return_zero_window_stub,@function
return_zero_window_stub:
	push rbp
	mov rbp, rsp
	xor eax, eax
	pop rbp
	ret
	.size return_zero_window_stub, . - return_zero_window_stub
.endif

// Third stub that returns zero.
.ifndef FROM_C_return_zero_input_stub
	.section .text.return_zero_input_stub,"ax",@progbits
	.globl return_zero_input_stub
	.type return_zero_input_stub,@function
return_zero_input_stub:
	push rbp
	mov rbp, rsp
	xor eax, eax
	pop rbp
	ret
	.size return_zero_input_stub, . - return_zero_input_stub
.endif

// Unsure: returns a table of exported functions.
.ifndef FROM_C_get_module_export_table
	.section .text.get_module_export_table,"ax",@progbits
	.globl get_module_export_table
	.type get_module_export_table,@function
get_module_export_table:
	push rbp
	mov rbp, rsp
	lea rax, [rip + windows_user_pointer_1f4460]
	pop rbp
	ret
	int3
	lea rax, [rip + return_zero_com_stub]
	jmp inside_434d7
	lea rax, [rip + fail_create_com_object]
	jmp inside_434d7
	lea rax, [rip + output_debug_string_wide]
	jmp inside_434d7
	lea rax, [rip + get_logical_drives]
	jmp inside_434d7
	lea rax, [rip + get_logical_drive_strings]
	jmp inside_434d7
	lea rax, [rip + get_drive_type]
	jmp inside_434d7
	lea rax, [rip + get_disk_free_space_ex]
	jmp inside_434d7
	lea rax, [rip + get_disk_free_space]
	jmp inside_434d7
	lea rax, [rip + query_dos_device]
	jmp inside_434d7
	lea rax, [rip + build_device_path_of_module]
	jmp inside_434d7
	lea rax, [rip + get_mapped_file_name]
	jmp inside_434d7
	lea rax, [rip + get_module_file_name_ex]
	jmp inside_434d7
	lea rax, [rip + get_module_information]
	jmp inside_434d7
	lea rax, [rip + query_information_thread_native]
	jmp inside_434d7
	lea rax, [rip + fail_with_invalid_handle]
	jmp inside_434d7
	lea rax, [rip + check_process_handle_valid]
	jmp inside_434d7
	lea rax, [rip + fail_not_supported_d33f8]
	jmp inside_434d7
	lea rax, [rip + deny_native_open_call]
	jmp inside_434d7
	lea rax, [rip + global_memory_status_ex]
	jmp inside_434d7
	lea rax, [rip + is_bad_read_pointer]
	jmp inside_434d7
	lea rax, [rip + is_bad_write_pointer]
	jmp inside_434d7
	lea rax, [rip + is_bad_code_pointer]
	jmp inside_434d7
	lea rax, [rip + return_true_memory_stub]
	jmp inside_434d7
	lea rax, [rip + is_equal_guid]
	jmp inside_434d7
	.size get_module_export_table, . - get_module_export_table
.endif

// Tells whether a point lies inside a rectangle.
.ifndef FROM_C_PtInRect
	.section .text.PtInRect,"ax",@progbits
	.globl PtInRect
	.type PtInRect,@function
PtInRect:
	push rbp
	mov rbp, rsp
	xor eax, eax
	cmp dword ptr [rcx], edx
	jg .Ld2a5c
	cmp dword ptr [rcx + 8], edx
	jle .Ld2a5c
	shr rdx, 32
	cmp dword ptr [rcx + 4], edx
	jg .Ld2a5c
	xor eax, eax
	cmp dword ptr [rcx + 12], edx
	setg al
.Ld2a5c:
	pop rbp
	ret
	lea rax, [rip + is_rect_empty]
	jmp inside_434d7
	lea rax, [rip + set_rect]
	jmp inside_434d7
	lea rax, [rip + copy_rect]
	jmp inside_434d7
	lea rax, [rip + offset_rect]
	jmp inside_434d7
	lea rax, [rip + inflate_rect]
	jmp inside_434d7
	lea rax, [rip + intersect_rect]
	jmp inside_434d7
	lea rax, [rip + union_rect]
	jmp inside_434d7
	lea rax, [rip + get_monitor_from_window]
	jmp inside_434d7
	.size PtInRect, . - PtInRect
.endif

// Returns the single fixed monitor handle.
.ifndef FROM_C_MonitorFromPoint
	.section .text.MonitorFromPoint,"ax",@progbits
	.globl MonitorFromPoint
	.type MonitorFromPoint,@function
MonitorFromPoint:
	push rbp
	mov rbp, rsp
	mov eax, 65537
	pop rbp
	ret
	int3
	lea rax, [rip + get_monitor_info]
	jmp inside_434d7
	lea rax, [rip + enum_display_monitors]
	jmp inside_434d7
	lea rax, [rip + get_dpi_awareness_context]
	jmp inside_434d7
	lea rax, [rip + set_dpi_awareness]
	jmp inside_434d7
	lea rax, [rip + get_dpi_awareness]
	jmp inside_434d7
	lea rax, [rip + get_last_input_info]
	jmp inside_434d7
	.size MonitorFromPoint, . - MonitorFromPoint
.endif

// Tells whether a rectangle has no area.
.ifndef FROM_C_is_rect_empty
	.section .text.is_rect_empty,"ax",@progbits
	.globl is_rect_empty
	.type is_rect_empty,@function
is_rect_empty:
	push rbp
	mov rbp, rsp
	mov eax, dword ptr [rdi + 8]
	cmp eax, dword ptr [rdi]
	mov eax, dword ptr [rdi + 12]
	setle cl
	cmp eax, dword ptr [rdi + 4]
	setle al
	or al, cl
	movzx eax, al
	pop rbp
	ret
	.size is_rect_empty, . - is_rect_empty
.endif

// Sets the four sides of a rectangle.
.ifndef FROM_C_set_rect
	.section .text.set_rect,"ax",@progbits
	.globl set_rect
	.type set_rect,@function
set_rect:
	push rbp
	mov rbp, rsp
	mov dword ptr [rdi], esi
	mov dword ptr [rdi + 4], edx
	mov dword ptr [rdi + 8], ecx
	mov dword ptr [rdi + 12], r8d
	mov eax, 1
	pop rbp
	ret
	.size set_rect, . - set_rect
.endif

// Copies a rectangle.
.ifndef FROM_C_copy_rect
	.section .text.copy_rect,"ax",@progbits
	.globl copy_rect
	.type copy_rect,@function
copy_rect:
	push rbp
	mov rbp, rsp
	movups xmm0, xmmword ptr [rsi]
	movups xmmword ptr [rdi], xmm0
	mov eax, 1
	pop rbp
	ret
	.size copy_rect, . - copy_rect
.endif

// Moves a rectangle.
.ifndef FROM_C_offset_rect
	.section .text.offset_rect,"ax",@progbits
	.globl offset_rect
	.type offset_rect,@function
offset_rect:
	push rbp
	mov rbp, rsp
	movdqu xmm0, xmmword ptr [rdi]
	movd xmm1, esi
	pinsrd xmm1, edx, 1
	pshufd xmm1, xmm1, 68
	paddd xmm1, xmm0
	movdqu xmmword ptr [rdi], xmm1
	mov eax, 1
	pop rbp
	ret
	.size offset_rect, . - offset_rect
.endif

// Grows a rectangle on all sides.
.ifndef FROM_C_inflate_rect
	.section .text.inflate_rect,"ax",@progbits
	.globl inflate_rect
	.type inflate_rect,@function
inflate_rect:
	push rbp
	mov rbp, rsp
	movd xmm0, esi
	pinsrd xmm0, edx, 1
	movdqu xmm1, xmmword ptr [rdi]
	pshufd xmm2, xmm0, 68
	paddd xmm2, xmm1
	psubd xmm1, xmm0
	pblendw xmm2, xmm1, 15
	movdqu xmmword ptr [rdi], xmm2
	mov eax, 1
	pop rbp
	ret
	.size inflate_rect, . - inflate_rect
.endif

// Computes the overlap of two rectangles.
.ifndef FROM_C_intersect_rect
	.section .text.intersect_rect,"ax",@progbits
	.globl intersect_rect
	.type intersect_rect,@function
intersect_rect:
	push rbp
	mov rbp, rsp
	movq xmm1, qword ptr [rsi]
	movq xmm0, qword ptr [rdx]
	pmaxsd xmm0, xmm1
	movq xmm2, qword ptr [rsi + 8]
	movq xmm1, qword ptr [rdx + 8]
	pminsd xmm1, xmm2
	movdqa xmm2, xmm1
	pcmpgtd xmm2, xmm0
	pmovsxdq xmm2, xmm2
	movmskpd ecx, xmm2
	xor eax, eax
	cmp ecx, 3
	sete cl
	je .Ld35de
	pxor xmm0, xmm0
	pxor xmm1, xmm1
.Ld35de:
	punpcklqdq xmm0, xmm1
	movdqu xmmword ptr [rdi], xmm0
	mov al, cl
	pop rbp
	ret
	.size intersect_rect, . - intersect_rect
.endif

// Computes the rectangle that covers two rectangles.
.ifndef FROM_C_union_rect
	.section .text.union_rect,"ax",@progbits
	.globl union_rect
	.type union_rect,@function
union_rect:
	push rbp
	mov rbp, rsp
	push rbx
	mov eax, dword ptr [rsi + 8]
	mov r9d, dword ptr [rsi]
	cmp eax, r9d
	jle .Ld364a
	mov r11d, dword ptr [rsi + 4]
	mov ecx, dword ptr [rsi + 12]
	cmp ecx, r11d
	jle .Ld364a
	mov r8d, dword ptr [rdx + 8]
	mov r10d, dword ptr [rdx]
	cmp r8d, r10d
	jle .Ld364d
	mov ebx, dword ptr [rdx + 4]
	mov edx, dword ptr [rdx + 12]
	cmp edx, ebx
	jle .Ld364d
	cmp r9d, r10d
	cmovl r10d, r9d
	cmp r11d, ebx
	cmovl ebx, r11d
	cmp eax, r8d
	cmovg r8d, eax
	cmp ecx, edx
	cmovg edx, ecx
	mov dword ptr [rdi], r10d
	mov dword ptr [rdi + 4], ebx
	mov dword ptr [rdi + 8], r8d
	mov dword ptr [rdi + 12], edx
	mov eax, 1
	jmp .Ld3693
.Ld364a:
	mov rsi, rdx
.Ld364d:
	movups xmm0, xmmword ptr [rsi]
	movups xmmword ptr [rdi], xmm0
	pmovsxdq xmm0, qword ptr [rdi + 8]
	pmovsxdq xmm1, qword ptr [rdi]
	movdqa xmm2, xmmword ptr [rip + windows_user_block_16c3a0]
	pxor xmm1, xmm2
	pxor xmm0, xmm2
	movdqa xmm2, xmm0
	pcmpeqd xmm2, xmm1
	pcmpgtd xmm0, xmm1
	pshufd xmm1, xmm0, 160
	pand xmm1, xmm2
	por xmm1, xmm0
	movmskpd ecx, xmm1
	xor eax, eax
	cmp ecx, 3
	sete al
.Ld3693:
	pop rbx
	pop rbp
	ret
	.size union_rect, . - union_rect
.endif

// Returns the single fixed monitor handle.
.ifndef FROM_C_get_monitor_from_window
	.section .text.get_monitor_from_window,"ax",@progbits
	.globl get_monitor_from_window
	.type get_monitor_from_window,@function
get_monitor_from_window:
	push rbp
	mov rbp, rsp
	mov eax, 65537
	pop rbp
	ret
	.size get_monitor_from_window, . - get_monitor_from_window
.endif

// Fills the size and name of the single display.
.ifndef FROM_C_get_monitor_info
	.section .text.get_monitor_info,"ax",@progbits
	.globl get_monitor_info
	.type get_monitor_info,@function
get_monitor_info:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	cmp rdi, 65537
	jne .Ld36c1
	mov rbx, rsi
	test rsi, rsi
	je .Ld36c1
	cmp dword ptr [rbx], 39
	ja .Ld36d4
.Ld36c1:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 1461
	xor eax, eax
	jmp .Ld3752
.Ld36d4:
	lea r14, [rbp - 32]
	lea r15, [rbp - 28]
	mov rdi, r14
	mov rsi, r15
	call get_screen_size_floats
	cvttss2si eax, dword ptr [r14]
	cvttss2si ecx, dword ptr [r15]
	shl rcx, 32
	or rax, rcx
	mov qword ptr [rbx + 20], 0
	mov qword ptr [rbx + 28], rax
	mov rax, qword ptr [rbx + 20]
	mov qword ptr [rbx + 4], rax
	mov rax, qword ptr [rbx + 28]
	mov qword ptr [rbx + 12], rax
	mov dword ptr [rbx + 36], 1
	mov eax, dword ptr [rbx]
	xor ecx, ecx
	lea rdx, [rip + aDisplay1]
.Ld3726:
	cmp eax, 72
	je .Ld373b
	cmp eax, 104
	jne .Ld3744
	movsx esi, byte ptr [rcx + rdx]
	mov word ptr [rbx + 2*rcx + 40], si
	jmp .Ld3744
.Ld373b:
	mov sil, byte ptr [rcx + rdx]
	mov byte ptr [rbx + rcx + 40], sil
.Ld3744:
	inc rcx
	cmp rcx, 13
	jne .Ld3726
	mov eax, 1
.Ld3752:
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size get_monitor_info, . - get_monitor_info
.endif

// Calls the callback once for the single display.
.ifndef FROM_C_enum_display_monitors
	.section .text.enum_display_monitors,"ax",@progbits
	.globl enum_display_monitors
	.type enum_display_monitors,@function
enum_display_monitors:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 64
	mov r14, rcx
	mov rbx, rdx
	lea r15, [rbp - 56]
	lea r12, [rbp - 36]
	mov rdi, r15
	mov rsi, r12
	call get_screen_size_floats
	cvttss2si eax, dword ptr [r15]
	cvttss2si ecx, dword ptr [r12]
	shl rcx, 32
	or rax, rcx
	mov qword ptr [r15], 0
	mov qword ptr [r15 + 8], rax
	test rbx, rbx
	je .Ld37b9
	lea r8, [rbp - 56]
	mov ecx, 65537
	xor edx, edx
	mov r9, r14
	call rbx
	jmp .Ld37bb
.Ld37b9:
	xor eax, eax
.Ld37bb:
	add rsp, 64
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size enum_display_monitors, . - enum_display_monitors
.endif

// Returns a fixed DPI awareness context.
.ifndef FROM_C_get_dpi_awareness_context
	.section .text.get_dpi_awareness_context,"ax",@progbits
	.globl get_dpi_awareness_context
	.type get_dpi_awareness_context,@function
get_dpi_awareness_context:
	push rbp
	mov rbp, rsp
	mov rax, -4
	pop rbp
	ret
	.size get_dpi_awareness_context, . - get_dpi_awareness_context
.endif

// Stores the given DPI awareness value.
.ifndef FROM_C_set_dpi_awareness
	.section .text.set_dpi_awareness,"ax",@progbits
	.globl set_dpi_awareness
	.type set_dpi_awareness,@function
set_dpi_awareness:
	push rbp
	mov rbp, rsp
	mov dword ptr [rip + windows_user_int_3e1aec], esi
	mov eax, 1
	pop rbp
	ret
	.size set_dpi_awareness, . - set_dpi_awareness
.endif

// Returns the stored DPI awareness value.
.ifndef FROM_C_get_dpi_awareness
	.section .text.get_dpi_awareness,"ax",@progbits
	.globl get_dpi_awareness
	.type get_dpi_awareness,@function
get_dpi_awareness:
	push rbp
	mov rbp, rsp
	test rsi, rsi
	je .Ld37fe
	mov eax, dword ptr [rip + windows_user_int_3e1aec]
	mov dword ptr [rsi], eax
	mov eax, 1
	jmp .Ld3800
.Ld37fe:
	xor eax, eax
.Ld3800:
	pop rbp
	ret
	.size get_dpi_awareness, . - get_dpi_awareness
.endif

// Returns the table of window functions.
.ifndef FROM_C_get_window_export_table
	.section .text.get_window_export_table,"ax",@progbits
	.globl get_window_export_table
	.type get_window_export_table,@function
get_window_export_table:
	push rbp
	mov rbp, rsp
	lea rax, [rip + windows_user_pointer_1f9a30]
	pop rbp
	ret
	.size get_window_export_table, . - get_window_export_table
.endif

// Returns held and newly pressed bits of a button and clears the latter.
.ifndef FROM_C_take_mouse_button_state
	.section .text.take_mouse_button_state,"ax",@progbits
	.globl take_mouse_button_state
	.type take_mouse_button_state,@function
take_mouse_button_state:
	push rbp
	mov rbp, rsp
	xor ecx, ecx
	cmp edi, 1
	setne cl
	inc ecx
	xor edx, edx
	test dword ptr [rip + int_3e4370], ecx
	setne dl
	shl edx, 15
	mov esi, dword ptr [rip + int_3e4374]
	xor eax, eax
	test esi, ecx
	setne al
	or eax, edx
	not ecx
	and ecx, esi
	mov dword ptr [rip + int_3e4374], ecx
	pop rbp
	ret
	.size take_mouse_button_state, . - take_mouse_button_state
.endif

// Unsure: returns a button flag set while windows are drawn.
.ifndef FROM_C_is_pointer_button_held
	.section .text.is_pointer_button_held,"ax",@progbits
	.globl is_pointer_button_held
	.type is_pointer_button_held,@function
is_pointer_button_held:
	push rbp
	mov rbp, rsp
	mov al, byte ptr [rip + byte_3e4378]
	pop rbp
	ret
	.size is_pointer_button_held, . - is_pointer_button_held
.endif

// Tells whether the active mod window is visible.
.ifndef FROM_C_is_active_window_shown
	.section .text.is_active_window_shown,"ax",@progbits
	.globl is_active_window_shown
	.type is_active_window_shown,@function
is_active_window_shown:
	mov rax, qword ptr [rip + pointer_1f9a40]
	lea rcx, [rip + short_3e4380]
	cmp rax, rcx
	je .Lf59e5
	push rbp
	mov rbp, rsp
	cmp byte ptr [rax], 0
	je .Lf59e8
	cmp byte ptr [rax + 1], 0
	setne al
	jmp .Lf59ea
.Lf59e5:
	xor eax, eax
	ret
.Lf59e8:
	xor eax, eax
.Lf59ea:
	pop rbp
	ret
	.size is_active_window_shown, . - is_active_window_shown
.endif

// Checks for a mod window and whether it covers much of the screen.
.ifndef FROM_C_is_large_window_active
	.section .text.is_large_window_active,"ax",@progbits
	.globl is_large_window_active
	.type is_large_window_active,@function
is_large_window_active:
	mov rax, qword ptr [rip + pointer_1f9a40]
	lea rcx, [rip + short_3e4380]
	cmp rax, rcx
	.byte 0x74,0x68
	.size is_large_window_active, . - is_large_window_active
.endif

// True when the window area is at least three quarters of the screen.
.ifndef FROM_C_covers_most_of_screen
	.section .text.covers_most_of_screen,"ax",@progbits
	.globl covers_most_of_screen
	.type covers_most_of_screen,@function
covers_most_of_screen:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	cmp byte ptr [rax], 0
	je .Lf5a5e
	cmp byte ptr [rax + 1], 0
	je .Lf5a5e
	lea rbx, [rbp - 16]
	lea rsi, [rbp - 12]
	mov rdi, rbx
	call get_screen_size_floats
	cvttss2si ecx, dword ptr [rbx]
	xor eax, eax
	test ecx, ecx
	jle .Lf5a60
	cvttss2si edx, dword ptr [rbp - 12]
	test edx, edx
	jle .Lf5a60
	mov rax, qword ptr [rip + pointer_1f9a40]
	movsxd rsi, dword ptr [rax + 28]
	movsxd rax, dword ptr [rax + 32]
	imul rax, rsi
	shl rax, 2
	mov ecx, ecx
	mov edx, edx
	imul rdx, rcx
	lea rcx, [rdx + 2*rdx]
	cmp rax, rcx
	setge al
	jmp .Lf5a60
.Lf5a5e:
	xor eax, eax
.Lf5a60:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.globl inside_f5a67
inside_f5a67:
	xor eax, eax
	ret
	.size covers_most_of_screen, . - covers_most_of_screen
.endif

// Registers a window class.
.ifndef FROM_C_RegisterClassW
	.section .text.RegisterClassW,"ax",@progbits
	.globl RegisterClassW
	.type RegisterClassW,@function
RegisterClassW:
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
	mov rdi, qword ptr [rcx + 64]
	mov rsi, qword ptr [rcx + 8]
	mov rdx, qword ptr [rcx + 40]
	call register_window_class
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
	int3
	.size RegisterClassW, . - RegisterClassW
.endif

// Registers an extended window class.
.ifndef FROM_C_RegisterClassExW
	.section .text.RegisterClassExW,"ax",@progbits
	.globl RegisterClassExW
	.type RegisterClassExW,@function
RegisterClassExW:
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
	mov rdi, qword ptr [rcx + 64]
	mov rsi, qword ptr [rcx + 8]
	mov rdx, qword ptr [rcx + 40]
	call register_window_class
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
	int3
	lea rax, [rip + GetClassInfoW]
	jmp inside_434d7
	lea rax, [rip + handle_default_window_message]
	jmp inside_434d7
	.size RegisterClassExW, . - RegisterClassExW
.endif

// Forwards to window creation.
.ifndef FROM_C_CreateWindowExW
	.section .text.CreateWindowExW,"ax",@progbits
	.globl CreateWindowExW
	.type CreateWindowExW,@function
CreateWindowExW:
	lea rax, [rip + create_mod_window]
	jmp call_function_with_windows_args
	lea rax, [rip + DestroyWindow]
	jmp inside_434d7
	lea rax, [rip + refuse_window_action_access_denied]
	jmp inside_434d7
	lea rax, [rip + refuse_window_action_bad_handle]
	jmp inside_434d7
	lea rax, [rip + return_zero_window_stub_f707e]
	jmp inside_434d7
	lea rax, [rip + IsWindow]
	jmp inside_434d7
	lea rax, [rip + IsWindowVisible]
	jmp inside_434d7
	lea rax, [rip + IsIconic]
	jmp inside_434d7
	lea rax, [rip + ShowWindow]
	jmp inside_434d7
	.size CreateWindowExW, . - CreateWindowExW
.endif

// Forwards to window positioning.
.ifndef FROM_C_SetWindowPos
	.section .text.SetWindowPos,"ax",@progbits
	.globl SetWindowPos
	.type SetWindowPos,@function
SetWindowPos:
	lea rax, [rip + set_window_position]
	jmp call_function_with_windows_args
	lea rax, [rip + GetClientRect]
	jmp inside_434d7
	lea rax, [rip + GetWindowRect]
	jmp inside_434d7
	lea rax, [rip + ClientToScreen]
	jmp inside_434d7
	lea rax, [rip + ScreenToClient]
	jmp inside_434d7
	lea rax, [rip + EnumWindows]
	jmp inside_434d7
	lea rax, [rip + GetClassNameW]
	jmp inside_434d7
	lea rax, [rip + GetWindowThreadProcessId]
	jmp inside_434d7
	lea rax, [rip + GetForegroundWindow]
	jmp inside_434d7
	lea rax, [rip + SetForegroundWindow]
	jmp inside_434d7
	lea rax, [rip + GetWindowLongW]
	jmp inside_434d7
	lea rax, [rip + SetWindowLongPtrW]
	jmp inside_434d7
	lea rax, [rip + GetWindowLongPtrW]
	jmp inside_434d7
	lea rax, [rip + SetWindowLongW]
	jmp inside_434d7
	lea rax, [rip + GetClassLongPtrW]
	jmp inside_434d7
	lea rax, [rip + GetWindowTextW]
	jmp inside_434d7
	lea rax, [rip + GetWindowTextLengthW]
	jmp inside_434d7
	lea rax, [rip + SetWindowTextW]
	jmp inside_434d7
	lea rax, [rip + FindWindowW]
	jmp inside_434d7
	lea rax, [rip + inside_f786c]
	jmp inside_434d7
	lea rax, [rip + GetGUIThreadInfo]
	jmp inside_434d7
	lea rax, [rip + MapWindowPoints]
	jmp inside_434d7
	lea rax, [rip + RegisterWindowMessageW]
	jmp inside_434d7
	lea rax, [rip + IsWindowEnabled]
	jmp inside_434d7
	lea rax, [rip + GetAncestor]
	jmp inside_434d7
	lea rax, [rip + GetMessageTime]
	jmp inside_434d7
	lea rax, [rip + CallWindowProcW]
	jmp inside_434d7
	lea rax, [rip + GetPropW]
	jmp inside_434d7
	lea rax, [rip + SetPropW]
	jmp inside_434d7
	lea rax, [rip + RemovePropW]
	jmp inside_434d7
	.size SetWindowPos, . - SetWindowPos
.endif

// Sets window opacity and updates it on screen.
.ifndef FROM_C_SetLayeredWindowAttributes
	.section .text.SetLayeredWindowAttributes,"ax",@progbits
	.globl SetLayeredWindowAttributes
	.type SetLayeredWindowAttributes,@function
SetLayeredWindowAttributes:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rsi
	push rdi
	push rbx
	sub rsp, 168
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
	mov r15d, r9d
	mov r14d, r8d
	mov rdi, rcx
	call find_window_by_handle
	mov rbx, rax
	test rax, rax
	je .Lf5e1a
	test r15b, 2
	je .Lf5e29
	movzx eax, r14b
	cvtsi2ss xmm0, eax
	divss xmm0, dword ptr [rip + int_16c898]
	movss dword ptr [rbx + 40], xmm0
	mov rdi, rbx
	call update_window_on_screen
	jmp .Lf5e29
.Lf5e1a:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 1400
.Lf5e29:
	xor eax, eax
	test rbx, rbx
	setne al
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
	add rsp, 168
	pop rbx
	pop rdi
	pop rsi
	pop r14
	pop r15
	pop rbp
	ret
	.size SetLayeredWindowAttributes, . - SetLayeredWindowAttributes
.endif

// Forwards to layered window painting.
.ifndef FROM_C_UpdateLayeredWindow
	.section .text.UpdateLayeredWindow,"ax",@progbits
	.globl UpdateLayeredWindow
	.type UpdateLayeredWindow,@function
UpdateLayeredWindow:
	lea rax, [rip + paint_layered_window]
	jmp call_function_with_windows_args
	lea rax, [rip + PostMessageW]
	jmp inside_434d7
	lea rax, [rip + PostThreadMessageW]
	jmp inside_434d7
	lea rax, [rip + PostQuitMessage]
	jmp inside_434d7
	lea rax, [rip + SendMessageW]
	jmp inside_434d7
	lea rax, [rip + take_queued_window_message]
	jmp inside_434d7
	lea rax, [rip + GetMessageW]
	jmp inside_434d7
	lea rax, [rip + translate_window_message]
	jmp inside_434d7
	lea rax, [rip + dispatch_window_message]
	jmp inside_434d7
	lea rax, [rip + wait_for_window_message]
	jmp inside_434d7
	lea rax, [rip + MsgWaitForMultipleObjects]
	jmp inside_434d7
	lea rax, [rip + GetSystemMetrics]
	jmp inside_434d7
	lea rax, [rip + GetCursorPos]
	jmp inside_434d7
	lea rax, [rip + SetCursorPos]
	jmp inside_434d7
	lea rax, [rip + ClipCursor]
	jmp inside_434d7
	lea rax, [rip + GetClipCursor]
	jmp inside_434d7
	lea rax, [rip + LoadCursorW]
	jmp inside_434d7
	lea rax, [rip + SetCursor]
	jmp inside_434d7
	lea rax, [rip + ShowCursor]
	jmp inside_434d7
	lea rax, [rip + SetCapture]
	jmp inside_434d7
	lea rax, [rip + GetCapture]
	jmp inside_434d7
	lea rax, [rip + ReleaseCapture]
	jmp inside_434d7
	lea rax, [rip + GetDpiForSystem]
	jmp inside_434d7
	lea rax, [rip + GetDpiForWindow]
	jmp inside_434d7
	.size UpdateLayeredWindow, . - UpdateLayeredWindow
.endif

// Stores a class name and procedure and returns its atom.
.ifndef FROM_C_register_window_class
	.section .text.register_window_class,"ax",@progbits
	.globl register_window_class
	.type register_window_class,@function
register_window_class:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	cmp rdi, 65536
	jb .Lf5fd2
	mov r15, rdi
	xor eax, eax
.Lf5fbf:
	cmp word ptr [r15 + 2*rax], 0
	lea rax, [rax + 1]
	jne .Lf5fbf
	dec eax
	cmp eax, 63
	jle .Lf5ff2
.Lf5fd2:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 87
.Lf5fe1:
	xor eax, eax
.Lf5fe3:
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.Lf5ff2:
	mov qword ptr [rbp - 48], rsi
	mov qword ptr [rbp - 56], rdx
	xor r12d, r12d
	xor r14d, r14d
.Lf6000:
	lea rax, [rip + windows_user_data_3e4450]
	lea r13, [rax + r14]
	movzx ebx, word ptr [r14 + rax]
	test bx, bx
	je .Lf6028
	mov rdi, r13
	mov rsi, r15
	call equals_wide_ignoring_case
	test al, al
	jne .Lf60ad
.Lf6028:
	test r12, r12
	cmovne r13, r12
	test bx, bx
	cmove r12, r13
	add r14, 144
	cmp r14, 3456
	jne .Lf6000
	test r12, r12
	je .Lf60c1
	xor edx, edx
	movabs rax, 4294967296
	mov rcx, r15
.Lf605a:
	add rdx, rax
	cmp word ptr [rcx], 0
	lea rcx, [rcx + 2]
	jne .Lf605a
	sar rdx, 31
	mov rdi, r12
	mov rsi, r15
	call memcpy_import
	mov rax, qword ptr [rbp - 48]
	mov qword ptr [r12 + 128], rax
	mov rax, qword ptr [rbp - 56]
	mov qword ptr [r12 + 136], rax
	lea rax, [rip + windows_user_data_3e4450]
	sub r12d, eax
	shr r12d, 4
	imul eax, r12d, 4294938169
	add eax, 4294950912
	jmp .Lf5fe3
.Lf60ad:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 1410
	jmp .Lf5fe1
.Lf60c1:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 8
	jmp .Lf5fe1
	.size register_window_class, . - register_window_class
.endif

// Unsure: tells whether a window class is registered.
.ifndef FROM_C_GetClassInfoW
	.section .text.GetClassInfoW,"ax",@progbits
	.globl GetClassInfoW
	.type GetClassInfoW,@function
GetClassInfoW:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov rbx, rdi
	xor r15d, r15d
	lea r12, [rip + windows_user_data_3e4450]
.Lf615b:
	cmp rbx, 65536
	jb .Lf617f
	cmp word ptr [r15 + r12], 0
	je .Lf617f
	lea r14, [r12 + r15]
	mov rdi, r14
	mov rsi, rbx
	call equals_wide_ignoring_case
	test al, al
	jne .Lf61a2
.Lf617f:
	add r15, 144
	cmp r15, 3456
	jne .Lf615b
	call get_current_thread_block
	mov dword ptr [rax + 7820], 1407
	xor eax, eax
	jmp .Lf61b6
.Lf61a2:
	mov edx, 144
	mov rdi, r14
	xor esi, esi
	call memset
	mov eax, 1
.Lf61b6:
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size GetClassInfoW, . - GetClassInfoW
.endif

// Answers default messages and applies the class cursor shape.
.ifndef FROM_C_handle_default_window_message
	.section .text.handle_default_window_message,"ax",@progbits
	.globl handle_default_window_message
	.type handle_default_window_message,@function
handle_default_window_message:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov ebx, esi
	cmp esi, 32
	jne .Lf62cf
	call find_window_by_handle
	test rax, rax
	je .Lf62cf
	mov rax, qword ptr [rax + 8]
	test rax, rax
	je .Lf62cf
	mov rax, qword ptr [rax + 136]
	test rax, rax
	je .Lf62cf
	mov byte ptr [rip + byte_3e6490], 0
	mov dword ptr [rip + int_3e649c], 0
	movq xmm0, rax
	pshufd xmm0, xmm0, 68
	movdqa xmm1, xmmword ptr [rip + block_16bd40]
	movdqa xmm2, xmmword ptr [rip + block_16b670]
	xor eax, eax
	lea rcx, [rip + windows_user_data_3e6491]
	movq xmm3, rcx
	pshufd xmm3, xmm3, 68
	mov ecx, 2
	mov edx, 3
	movdqa xmm4, xmmword ptr [rip + block_16c190]
.Lf624b:
	movdqa xmm5, xmm3
	paddq xmm5, xmm2
	movdqa xmm6, xmm3
	paddq xmm6, xmm1
	pcmpeqq xmm6, xmm0
	pcmpeqq xmm5, xmm0
	packssdw xmm5, xmm6
	movmskps r9d, xmm5
	mov esi, r9d
	and sil, 2
	shr sil
	mov edi, r9d
	and dil, 4
	shr dil, 2
	mov r8d, r9d
	shr r8b, 3
	test r9b, 1
	jne .Lf629e
	test sil, sil
	jne .Lf629e
	test dil, dil
	jne .Lf629e
	test r8b, r8b
	je .Lf62b6
.Lf629e:
	movzx esi, sil
	test dil, dil
	cmovne esi, ecx
	test r8b, r8b
	cmovne esi, edx
	add esi, eax
	mov dword ptr [rip + int_3e649c], esi
.Lf62b6:
	add rax, 4
	paddq xmm2, xmm4
	paddq xmm1, xmm4
	cmp rax, 8
	jne .Lf624b
	mov eax, 1
	jmp .Lf62da
.Lf62cf:
	xor eax, eax
	cmp ebx, 129
	sete al
.Lf62da:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size handle_default_window_message, . - handle_default_window_message
.endif

// Returns the window record of a handle, including the game window.
.ifndef FROM_C_find_window_by_handle
	.section .text.find_window_by_handle,"ax",@progbits
	.globl find_window_by_handle
	.type find_window_by_handle,@function
find_window_by_handle:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	lea rbx, [rip + short_3e4380]
	cmp rdi, rbx
	je .Lf6322
	xor ebx, ebx
	lea rax, [rip + data_3e51d0]
	xor ecx, ecx
.Lf6302:
	lea rdx, [rax + rcx]
	cmp rdx, rdi
	jne .Lf6310
	cmp byte ptr [rdi], 0
	jne .Lf6357
.Lf6310:
	add rcx, 200
	cmp rcx, 4800
	jne .Lf6302
	jmp .Lf635a
.Lf6322:
	mov word ptr [rip + short_3e4380], 257
	lea r14, [rbp - 32]
	lea r15, [rbp - 28]
	mov rdi, r14
	mov rsi, r15
	call get_screen_size_floats
	movss xmm0, dword ptr [r14]
	insertps xmm0, dword ptr [r15], 16
	cvttps2dq xmm0, xmm0
	movlps qword ptr [rip + windows_user_long_3e439c], xmm0
	jmp .Lf635a
.Lf6357:
	mov rbx, rdi
.Lf635a:
	mov rax, rbx
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size find_window_by_handle, . - find_window_by_handle
.endif

// Records the chosen cursor shape and returns the previous one.
.ifndef FROM_C_SetCursor
	.section .text.SetCursor,"ax",@progbits
	.globl SetCursor
	.type SetCursor,@function
SetCursor:
	push rbp
	mov rbp, rsp
	push rbx
	mov cl, byte ptr [rip + byte_3e6490]
	movsxd rax, dword ptr [rip + int_3e649c]
	test rdi, rdi
	sete byte ptr [rip + byte_3e6490]
	mov dword ptr [rip + int_3e649c], 0
	movq xmm0, rdi
	pshufd xmm0, xmm0, 68
	movdqa xmm1, xmmword ptr [rip + block_16bd40]
	movdqa xmm2, xmmword ptr [rip + block_16b670]
	xor esi, esi
	lea rdx, [rip + windows_user_data_3e6491]
	movq xmm3, rdx
	pshufd xmm3, xmm3, 68
	mov edi, 2
	mov r8d, 3
	movdqa xmm4, xmmword ptr [rip + block_16c190]
.Lf63ce:
	movdqa xmm5, xmm3
	paddq xmm5, xmm2
	movdqa xmm6, xmm3
	paddq xmm6, xmm1
	pcmpeqq xmm6, xmm0
	pcmpeqq xmm5, xmm0
	packssdw xmm5, xmm6
	movmskps ebx, xmm5
	mov r9d, ebx
	and r9b, 2
	shr r9b
	mov r10d, ebx
	and r10b, 4
	shr r10b, 2
	mov r11d, ebx
	shr r11b, 3
	test bl, 1
	jne .Lf641f
	test r9b, r9b
	jne .Lf641f
	test r10b, r10b
	jne .Lf641f
	test r11b, r11b
	je .Lf643b
.Lf641f:
	movzx r9d, r9b
	test r10b, r10b
	cmovne r9d, edi
	test r11b, r11b
	cmovne r9d, r8d
	add r9d, esi
	mov dword ptr [rip + int_3e649c], r9d
.Lf643b:
	add rsi, 4
	paddq xmm2, xmm4
	paddq xmm1, xmm4
	cmp rsi, 8
	jne .Lf63ce
	add rdx, rax
	xor eax, eax
	test cl, cl
	cmove rax, rdx
	pop rbx
	pop rbp
	ret
	.size SetCursor, . - SetCursor
.endif

// Creates a window record, logs its size and sends creation messages.
.ifndef FROM_C_create_mod_window
	.section .text.create_mod_window,"ax",@progbits
	.globl create_mod_window
	.type create_mod_window,@function
create_mod_window:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 152
	mov dword ptr [rbp - 44], r9d
	mov dword ptr [rbp - 48], r8d
	mov ebx, ecx
	mov r12, rdx
	mov r15, rsi
	mov r13d, edi
	mov rdi, rsi
	call find_window_class
	mov r14, rax
	cmp byte ptr [rip + windows_user_byte_3e64a4], 0
	jne .Lf64bc
	mov byte ptr [rip + windows_user_byte_3e64a4], 1
	lea rdi, [rip + is_any_window_visible]
	lea rsi, [rip + draw_mod_windows]
	call forward_pair_to_13c10
	lea rdi, [rip + is_active_window_shown]
	call ignore_one_argument
.Lf64bc:
	test r14, r14
	je .Lf6546
	mov dword ptr [rbp - 52], r13d
	mov dword ptr [rbp - 56], ebx
	mov r13d, ebx
	shr r13d, 28
	movd xmm0, dword ptr [rbp + 24]
	pinsrd xmm0, dword ptr [rbp + 16], 1
	pinsrd xmm0, dword ptr [rbp - 44], 2
	pinsrd xmm0, dword ptr [rbp - 48], 3
	and r13b, 1
	movdqa xmm1, xmm0
	pcmpgtd xmm1, xmmword ptr [rip + block_16c1e0]
	pand xmm1, xmm0
	lea rbx, [rip + data_3e51d0]
	xor eax, eax
	mov ecx, 200
.Lf650f:
	cmp byte ptr [rbx], 0
	je .Lf655a
	add rax, rcx
	add rbx, rcx
	cmp rax, 4800
	jne .Lf650f
	lea rdi, [rip + aNoRoomForMoreW]
	xor ebx, ebx
	xor eax, eax
	call write_log_line_cc1cc
	call get_current_thread_block
	mov dword ptr [rax + 7820], 8
	jmp .Lf66f6
.Lf6546:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 1407
	jmp .Lf66f4
.Lf655a:
	movdqa xmmword ptr [rbp - 160], xmm1
	call get_current_thread_block
	mov eax, dword ptr [rax + 7816]
	mov rcx, qword ptr [r14 + 128]
	mov byte ptr [rbx], 1
	mov byte ptr [rbx + 1], r13b
	mov qword ptr [rbx + 8], r14
	mov dword ptr [rbx + 16], eax
	pshufd xmm0, xmmword ptr [rbp - 160], 27
	movdqu xmmword ptr [rbx + 20], xmm0
	movabs rax, 4575657225703391231
	mov qword ptr [rbx + 36], rax
	mov qword ptr [rbx + 48], 0
	mov qword ptr [rbx + 56], rcx
	mov esi, dword ptr [rbp - 56]
	mov dword ptr [rbx + 64], esi
	mov eax, dword ptr [rbp - 52]
	mov dword ptr [rbx + 68], eax
	pxor xmm0, xmm0
	movdqu xmmword ptr [rbx + 72], xmm0
	movdqu xmmword ptr [rbx + 88], xmm0
	movdqu xmmword ptr [rbx + 104], xmm0
	movdqu xmmword ptr [rbx + 120], xmm0
	movdqu xmmword ptr [rbx + 136], xmm0
	movdqu xmmword ptr [rbx + 152], xmm0
	movdqu xmmword ptr [rbx + 168], xmm0
	movdqu xmmword ptr [rbx + 184], xmm0
	cmp r12, 65536
	jb .Lf6622
	movzx ecx, word ptr [r12]
	test cx, cx
	je .Lf6622
	xor edx, edx
.Lf6603:
	mov word ptr [rbx + 2*rdx + 72], cx
	lea rax, [rdx + 1]
	cmp rdx, 61
	ja .Lf6624
	movzx ecx, word ptr [r12 + 2*rdx + 2]
	mov rdx, rax
	test cx, cx
	jne .Lf6603
	jmp .Lf6624
.Lf6622:
	xor eax, eax
.Lf6624:
	mov word ptr [rbx + 2*rax + 72], 0
	mov rax, qword ptr [rbp + 56]
	mov qword ptr [rbp - 136], rax
	mov rax, qword ptr [rbp + 48]
	mov qword ptr [rbp - 128], rax
	mov rax, qword ptr [rbp + 40]
	mov qword ptr [rbp - 120], rax
	mov rax, qword ptr [rbp + 32]
	mov qword ptr [rbp - 112], rax
	mov eax, dword ptr [rbp + 24]
	mov dword ptr [rbp - 104], eax
	mov eax, dword ptr [rbp + 16]
	mov dword ptr [rbp - 100], eax
	mov eax, dword ptr [rbp - 44]
	mov dword ptr [rbp - 96], eax
	mov eax, dword ptr [rbp - 48]
	mov dword ptr [rbp - 92], eax
	mov dword ptr [rbp - 88], esi
	mov qword ptr [rbp - 80], r12
	mov qword ptr [rbp - 72], r15
	mov dword ptr [rbp - 64], 0
	mov rax, qword ptr [r14 + 128]
	test rax, rax
	je .Lf66bc
	lea r9, [rbp - 136]
	mov rcx, rbx
	mov edx, 129
	xor r8d, r8d
	call rax
	test rax, rax
	je .Lf66ec
	lea r9, [rbp - 136]
	mov rcx, rbx
	mov edx, 1
	xor r8d, r8d
	call qword ptr [r14 + 128]
	cmp rax, -1
	je .Lf66ec
.Lf66bc:
	mov eax, dword ptr [rip + windows_user_int_3e64a0]
	cmp eax, 11
	jg .Lf66f6
	inc eax
	mov dword ptr [rip + windows_user_int_3e64a0], eax
	mov esi, dword ptr [rbx + 28]
	mov edx, dword ptr [rbx + 32]
	mov ecx, dword ptr [rbx + 20]
	mov r8d, dword ptr [rbx + 24]
	lea rdi, [rip + aWindowOfDxDAtD]
	xor eax, eax
	call write_log_line_cc1cc
	jmp .Lf66f6
.Lf66ec:
	mov rdi, rbx
	call DestroyWindow
.Lf66f4:
	xor ebx, ebx
.Lf66f6:
	mov rax, rbx
	add rsp, 152
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size create_mod_window, . - create_mod_window
.endif

// Finds a class by name or atom.
.ifndef FROM_C_find_window_class
	.section .text.find_window_class,"ax",@progbits
	.globl find_window_class
	.type find_window_class,@function
find_window_class:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov rbx, rdi
	lea r12, [rdi - 49152]
	lea r13, [rip + windows_user_data_3e4450]
	xor r15d, r15d
	mov r14, r13
.Lf6730:
	cmp word ptr [r15 + r13], 0
	je .Lf6758
	cmp rbx, 65535
	ja .Lf6748
	test r12, r12
	jne .Lf6758
	jmp .Lf677b
.Lf6748:
	lea rdi, [r15 + r13]
	mov rsi, rbx
	call equals_wide_ignoring_case
	test al, al
	jne .Lf6785
.Lf6758:
	lea r14, [r15 + r13]
	add r14, 144
	add r15, 144
	dec r12
	cmp r15, 3456
	jne .Lf6730
	xor r14d, r14d
	jmp .Lf6785
.Lf677b:
	lea r14, [rip + windows_user_data_3e4450]
	add r14, r15
.Lf6785:
	mov rax, r14
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size find_window_class, . - find_window_class
.endif

// Destroys a window and frees its texture and data.
.ifndef FROM_C_DestroyWindow
	.section .text.DestroyWindow,"ax",@progbits
	.globl DestroyWindow
	.type DestroyWindow,@function
DestroyWindow:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 40
	xor r14d, r14d
	lea r15, [rip + short_3e4380]
	cmp rdi, r15
	je .Lf688c
	call find_window_by_handle
	test rax, rax
	je .Lf687d
	mov rbx, rax
	mov edi, dword ptr [rax + 36]
	test edi, edi
	js .Lf67d4
	call forward_to_blur_1126c0
.Lf67d4:
	mov dword ptr [rbx + 36], 4294967295
	mov byte ptr [rbx + 1], 0
	cmp qword ptr [rip + pointer_1f9a40], rbx
	jne .Lf67ef
	mov qword ptr [rip + pointer_1f9a40], r15
.Lf67ef:
	cmp qword ptr [rip + long_3e64d8], rbx
	jne .Lf6803
	mov qword ptr [rip + long_3e64d8], 0
.Lf6803:
	mov rax, qword ptr [rbx + 56]
	test rax, rax
	je .Lf681c
	mov rcx, rbx
	mov edx, 2
	xor r8d, r8d
	xor r9d, r9d
	call rax
.Lf681c:
	xor r14d, r14d
	lea r15, [rip + windows_user_data_3e80f0]
.Lf6826:
	cmp qword ptr [r14 + r15], rbx
	jne .Lf683c
	lea rdi, [r15 + r14]
	mov edx, 144
	xor esi, esi
	call memset
.Lf683c:
	add r14, 144
	cmp r14, 4608
	jne .Lf6826
	xor eax, eax
	lea rcx, [rip + windows_user_data_3e64e0]
.Lf6855:
	cmp byte ptr [rax + rcx], 0
	je .Lf6866
	cmp qword ptr [rax + rcx + 8], rbx
	jne .Lf6866
	mov byte ptr [rax + rcx], 0
.Lf6866:
	add rax, 56
	cmp rax, 7168
	jne .Lf6855
	mov byte ptr [rbx], 0
	mov r14d, 1
	jmp .Lf688c
.Lf687d:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 1400
.Lf688c:
	mov eax, r14d
	add rsp, 40
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size DestroyWindow, . - DestroyWindow
.endif

// Adds a message to the queue, merging repeated mouse moves.
.ifndef FROM_C_queue_window_message
	.section .text.queue_window_message,"ax",@progbits
	.globl queue_window_message
	.type queue_window_message,@function
queue_window_message:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov r15d, edx
	mov r12, rsi
	mov eax, 48
	lea rbx, [rip + windows_user_data_3e64e0]
.Lf6eb4:
	cmp r15d, 512
	jne .Lf6ed9
	cmp byte ptr [rax + rbx - 48], 0
	je .Lf6ed9
	cmp dword ptr [rax + rbx - 32], 512
	jne .Lf6ed9
	cmp qword ptr [rax + rbx - 40], r12
	je .Lf6f5d
.Lf6ed9:
	add rax, 56
	cmp rax, 7216
	jne .Lf6eb4
	mov r13d, edi
	mov qword ptr [rbp - 48], rcx
	mov qword ptr [rbp - 56], r8
	xor r14d, r14d
.Lf6ef3:
	cmp byte ptr [r14 + rbx], 0
	je .Lf6f09
	add r14, 56
	cmp r14, 7168
	jne .Lf6ef3
	jmp .Lf6f7a
.Lf6f09:
	call get_mod_tick_count
	mov ecx, dword ptr [rip + int_3e64d0]
	mov edx, dword ptr [rip + int_3e64d4]
	mov byte ptr [r14 + rbx], 1
	mov dword ptr [r14 + rbx + 4], r13d
	mov qword ptr [r14 + rbx + 8], r12
	mov dword ptr [r14 + rbx + 16], r15d
	xor esi, esi
	mov dword ptr [r14 + rbx + 20], esi
	mov rdi, qword ptr [rbp - 48]
	mov qword ptr [r14 + rbx + 24], rdi
	mov rdi, qword ptr [rbp - 56]
	mov qword ptr [r14 + rbx + 32], rdi
	mov dword ptr [r14 + rbx + 40], eax
	mov dword ptr [r14 + rbx + 44], ecx
	mov dword ptr [r14 + rbx + 48], edx
	mov dword ptr [r14 + rbx + 52], esi
	jmp .Lf6f7a
.Lf6f5d:
	mov qword ptr [rax + rbx - 24], rcx
	mov qword ptr [rax + rbx - 16], r8
	mov ecx, dword ptr [rip + int_3e64d0]
	mov dword ptr [rax + rbx - 4], ecx
	mov ecx, dword ptr [rip + int_3e64d4]
	mov dword ptr [rax + rbx], ecx
.Lf6f7a:
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size queue_window_message, . - queue_window_message
.endif

// Sets access denied and returns failure.
.ifndef FROM_C_refuse_window_action_access_denied
	.section .text.refuse_window_action_access_denied,"ax",@progbits
	.globl refuse_window_action_access_denied
	.type refuse_window_action_access_denied,@function
refuse_window_action_access_denied:
	push rbp
	mov rbp, rsp
	call get_current_thread_block
	mov dword ptr [rax + 7820], 5
	xor eax, eax
	pop rbp
	ret
	.size refuse_window_action_access_denied, . - refuse_window_action_access_denied
.endif

// Sets invalid handle and returns failure.
.ifndef FROM_C_refuse_window_action_bad_handle
	.section .text.refuse_window_action_bad_handle,"ax",@progbits
	.globl refuse_window_action_bad_handle
	.type refuse_window_action_bad_handle,@function
refuse_window_action_bad_handle:
	push rbp
	mov rbp, rsp
	call get_current_thread_block
	mov dword ptr [rax + 7820], 6
	xor eax, eax
	pop rbp
	ret
	.size refuse_window_action_bad_handle, . - refuse_window_action_bad_handle
.endif

// Unsure: returns zero.
.ifndef FROM_C_return_zero_window_stub_f707e
	.section .text.return_zero_window_stub_f707e,"ax",@progbits
	.globl return_zero_window_stub_f707e
	.type return_zero_window_stub_f707e,@function
return_zero_window_stub_f707e:
	push rbp
	mov rbp, rsp
	xor eax, eax
	pop rbp
	ret
	.size return_zero_window_stub_f707e, . - return_zero_window_stub_f707e
.endif

// Tells whether a handle is a window.
.ifndef FROM_C_IsWindow
	.section .text.IsWindow,"ax",@progbits
	.globl IsWindow
	.type IsWindow,@function
IsWindow:
	push rbp
	mov rbp, rsp
	call find_window_by_handle
	xor ecx, ecx
	test rax, rax
	setne cl
	mov eax, ecx
	pop rbp
	ret
	.size IsWindow, . - IsWindow
.endif

// Returns the visible flag of a window.
.ifndef FROM_C_IsWindowVisible
	.section .text.IsWindowVisible,"ax",@progbits
	.globl IsWindowVisible
	.type IsWindowVisible,@function
IsWindowVisible:
	push rbp
	mov rbp, rsp
	call find_window_by_handle
	test rax, rax
	je .Lf70af
	movzx eax, byte ptr [rax + 1]
	jmp .Lf70b1
.Lf70af:
	xor eax, eax
.Lf70b1:
	pop rbp
	ret
	.size IsWindowVisible, . - IsWindowVisible
.endif

// Unsure: returns false.
.ifndef FROM_C_IsIconic
	.section .text.IsIconic,"ax",@progbits
	.globl IsIconic
	.type IsIconic,@function
IsIconic:
	push rbp
	mov rbp, rsp
	xor eax, eax
	pop rbp
	ret
	.size IsIconic, . - IsIconic
.endif

// Shows or hides a window and returns its old state.
.ifndef FROM_C_ShowWindow
	.section .text.ShowWindow,"ax",@progbits
	.globl ShowWindow
	.type ShowWindow,@function
ShowWindow:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov r15d, esi
	call find_window_by_handle
	mov rbx, rax
	test rax, rax
	je .Lf7109
	lea rax, [rip + short_3e4380]
	cmp rbx, rax
	je .Lf7118
	movzx r14d, byte ptr [rbx + 1]
	test r15d, r15d
	setne byte ptr [rbx + 1]
	jne .Lf70ff
	cmp qword ptr [rip + pointer_1f9a40], rbx
	jne .Lf70ff
	mov qword ptr [rip + pointer_1f9a40], rax
.Lf70ff:
	mov rdi, rbx
	call update_window_on_screen
	jmp .Lf7122
.Lf7109:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 1400
.Lf7118:
	xor r14d, r14d
	test rbx, rbx
	setne r14b
.Lf7122:
	mov eax, r14d
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size ShowWindow, . - ShowWindow
.endif

// Changes position, size and visibility of a window.
.ifndef FROM_C_set_window_position
	.section .text.set_window_position,"ax",@progbits
	.globl set_window_position
	.type set_window_position,@function
set_window_position:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov dword ptr [rbp - 44], r9d
	mov r12d, r8d
	mov r13d, ecx
	mov r15d, edx
	mov r14, rsi
	call find_window_by_handle
	mov rbx, rax
	test rax, rax
	je .Lf7264
	lea rax, [rip + short_3e4380]
	cmp rbx, rax
	je .Lf7273
	mov eax, dword ptr [rbp + 16]
	test al, 2
	jne .Lf7207
	mov dword ptr [rbx + 20], r15d
	mov dword ptr [rbx + 24], r13d
.Lf7207:
	test al, 1
	jne .Lf7215
	mov dword ptr [rbx + 28], r12d
	mov ecx, dword ptr [rbp - 44]
	mov dword ptr [rbx + 32], ecx
.Lf7215:
	test al, 64
	je .Lf721d
	mov byte ptr [rbx + 1], 1
.Lf721d:
	test al, al
	jns .Lf7225
	mov byte ptr [rbx + 1], 0
.Lf7225:
	test al, 4
	jne .Lf7244
	inc r14
	cmp r14, 1
	ja .Lf7244
	mov edi, dword ptr [rbx + 36]
	test edi, edi
	js .Lf7244
	mov r14d, eax
	call ignore_blur_argument
	mov eax, r14d
.Lf7244:
	test al, -112
	jne .Lf7255
	cmp byte ptr [rbx + 1], 0
	je .Lf7255
	mov qword ptr [rip + pointer_1f9a40], rbx
.Lf7255:
	mov rdi, rbx
	call update_window_on_screen
	mov eax, 1
	jmp .Lf727b
.Lf7264:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 1400
.Lf7273:
	xor eax, eax
	test rbx, rbx
	setne al
.Lf727b:
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size set_window_position, . - set_window_position
.endif

// Returns the window size.
.ifndef FROM_C_GetClientRect
	.section .text.GetClientRect,"ax",@progbits
	.globl GetClientRect
	.type GetClientRect,@function
GetClientRect:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rsi
	call find_window_by_handle
	test rax, rax
	je .Lf72b7
	mov qword ptr [rbx], 0
	mov ecx, dword ptr [rax + 28]
	mov dword ptr [rbx + 8], ecx
	mov eax, dword ptr [rax + 32]
	mov dword ptr [rbx + 12], eax
	mov eax, 1
	jmp .Lf72c8
.Lf72b7:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 1400
	xor eax, eax
.Lf72c8:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size GetClientRect, . - GetClientRect
.endif

// Returns the screen rectangle of a window.
.ifndef FROM_C_GetWindowRect
	.section .text.GetWindowRect,"ax",@progbits
	.globl GetWindowRect
	.type GetWindowRect,@function
GetWindowRect:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rsi
	call find_window_by_handle
	test rax, rax
	je .Lf7306
	mov ecx, dword ptr [rax + 20]
	mov dword ptr [rbx], ecx
	mov ecx, dword ptr [rax + 24]
	mov dword ptr [rbx + 4], ecx
	mov ecx, dword ptr [rax + 28]
	add ecx, dword ptr [rax + 20]
	mov dword ptr [rbx + 8], ecx
	mov ecx, dword ptr [rax + 32]
	add ecx, dword ptr [rax + 24]
	mov dword ptr [rbx + 12], ecx
	mov eax, 1
	jmp .Lf7317
.Lf7306:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 1400
	xor eax, eax
.Lf7317:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size GetWindowRect, . - GetWindowRect
.endif

// Adds the window position to a point.
.ifndef FROM_C_ClientToScreen
	.section .text.ClientToScreen,"ax",@progbits
	.globl ClientToScreen
	.type ClientToScreen,@function
ClientToScreen:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov r14, rsi
	call find_window_by_handle
	mov rbx, rax
	test rax, rax
	je .Lf7344
	mov eax, dword ptr [rbx + 20]
	add dword ptr [r14], eax
	mov eax, dword ptr [rbx + 24]
	add dword ptr [r14 + 4], eax
	jmp .Lf7353
.Lf7344:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 1400
.Lf7353:
	xor eax, eax
	test rbx, rbx
	setne al
	pop rbx
	pop r14
	pop rbp
	ret
	.size ClientToScreen, . - ClientToScreen
.endif

// Subtracts the window position from a point.
.ifndef FROM_C_ScreenToClient
	.section .text.ScreenToClient,"ax",@progbits
	.globl ScreenToClient
	.type ScreenToClient,@function
ScreenToClient:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov r14, rsi
	call find_window_by_handle
	mov rbx, rax
	test rax, rax
	je .Lf7386
	mov eax, dword ptr [rbx + 20]
	sub dword ptr [r14], eax
	mov eax, dword ptr [rbx + 24]
	sub dword ptr [r14 + 4], eax
	jmp .Lf7395
.Lf7386:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 1400
.Lf7395:
	xor eax, eax
	test rbx, rbx
	setne al
	pop rbx
	pop r14
	pop rbp
	ret
	.size ScreenToClient, . - ScreenToClient
.endif

// Calls a callback for the game window and each mod window.
.ifndef FROM_C_EnumWindows
	.section .text.EnumWindows,"ax",@progbits
	.globl EnumWindows
	.type EnumWindows,@function
EnumWindows:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	mov rbx, rsi
	mov r14, rdi
	lea r15, [rip + short_3e4380]
	mov word ptr [rip + short_3e4380], 257
	lea r12, [rbp - 48]
	lea r13, [rbp - 44]
	mov rdi, r12
	mov rsi, r13
	call get_screen_size_floats
	movss xmm0, dword ptr [r12]
	insertps xmm0, dword ptr [r13], 16
	cvttps2dq xmm0, xmm0
	movlps qword ptr [rip + windows_user_long_3e439c], xmm0
	mov rcx, r15
	mov rdx, rbx
	call r14
	test eax, eax
	je .Lf7436
	xor esi, esi
	lea rdi, [rip + data_3e51d0]
.Lf740b:
	cmp byte ptr [rsi + rdi], 0
	je .Lf741f
	lea rcx, [rdi + rsi]
	mov rdx, rbx
	call r14
	test eax, eax
	je .Lf7436
.Lf741f:
	add rsi, 200
	cmp rsi, 4800
	jne .Lf740b
	mov eax, 1
	jmp .Lf7438
.Lf7436:
	xor eax, eax
.Lf7438:
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size EnumWindows, . - EnumWindows
.endif

// Copies the class name of a window.
.ifndef FROM_C_GetClassNameW
	.section .text.GetClassNameW,"ax",@progbits
	.globl GetClassNameW
	.type GetClassNameW,@function
GetClassNameW:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov r14d, edx
	mov rbx, rsi
	call find_window_by_handle
	test rax, rax
	je .Lf74a7
	mov rax, qword ptr [rax + 8]
	test rax, rax
	lea rcx, [rip + aSgawindow]
	cmovne rcx, rax
	test r14d, r14d
	jle .Lf74b6
	xor eax, eax
	cmp r14d, 1
	je .Lf749d
	dec r14d
	mov edx, r14d
	xor eax, eax
.Lf7485:
	movzx esi, word ptr [rcx + 2*rax]
	test si, si
	je .Lf749d
	mov word ptr [rbx + 2*rax], si
	inc rax
	cmp rdx, rax
	jne .Lf7485
	mov eax, r14d
.Lf749d:
	mov ecx, eax
	mov word ptr [rbx + 2*rcx], 0
	jmp .Lf74b8
.Lf74a7:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 1400
.Lf74b6:
	xor eax, eax
.Lf74b8:
	pop rbx
	pop r14
	pop rbp
	ret
	.size GetClassNameW, . - GetClassNameW
.endif

// Returns the thread and process of a window.
.ifndef FROM_C_GetWindowThreadProcessId
	.section .text.GetWindowThreadProcessId,"ax",@progbits
	.globl GetWindowThreadProcessId
	.type GetWindowThreadProcessId,@function
GetWindowThreadProcessId:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rsi
	call find_window_by_handle
	test rax, rax
	je .Lf74ed
	test rbx, rbx
	je .Lf74db
	mov dword ptr [rbx], 1
.Lf74db:
	lea rcx, [rip + short_3e4380]
	cmp rax, rcx
	je .Lf7500
	add rax, 16
	jmp .Lf750b
.Lf74ed:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 1400
	xor eax, eax
	jmp .Lf750d
.Lf7500:
	call get_main_thread_block
	add rax, 7816
.Lf750b:
	mov eax, dword ptr [rax]
.Lf750d:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size GetWindowThreadProcessId, . - GetWindowThreadProcessId
.endif

// Returns the active mod window or the game window.
.ifndef FROM_C_GetForegroundWindow
	.section .text.GetForegroundWindow,"ax",@progbits
	.globl GetForegroundWindow
	.type GetForegroundWindow,@function
GetForegroundWindow:
	push rbp
	mov rbp, rsp
	mov rdi, qword ptr [rip + pointer_1f9a40]
	call find_window_by_handle
	test rax, rax
	je .Lf7532
	mov rax, qword ptr [rip + pointer_1f9a40]
	jmp .Lf7539
.Lf7532:
	lea rax, [rip + short_3e4380]
.Lf7539:
	pop rbp
	ret
	.size GetForegroundWindow, . - GetForegroundWindow
.endif

// Makes a visible window the active one.
.ifndef FROM_C_SetForegroundWindow
	.section .text.SetForegroundWindow,"ax",@progbits
	.globl SetForegroundWindow
	.type SetForegroundWindow,@function
SetForegroundWindow:
	push rbp
	mov rbp, rsp
	call find_window_by_handle
	test rax, rax
	je .Lf755d
	cmp byte ptr [rax + 1], 0
	je .Lf756c
	mov qword ptr [rip + pointer_1f9a40], rax
	mov eax, 1
	jmp .Lf756e
.Lf755d:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 1400
.Lf756c:
	xor eax, eax
.Lf756e:
	pop rbp
	ret
	.size SetForegroundWindow, . - SetForegroundWindow
.endif

// Reads style and data values of a window.
.ifndef FROM_C_GetWindowLongW
	.section .text.GetWindowLongW,"ax",@progbits
	.globl GetWindowLongW
	.type GetWindowLongW,@function
GetWindowLongW:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov ebx, esi
	call find_window_by_handle
	test rax, rax
	je .Lf759b
	mov rcx, rax
	xor eax, eax
	cmp ebx, -17
	jg .Lf75ae
	cmp ebx, -21
	je .Lf75cf
	cmp ebx, -20
	jne .Lf75f9
	mov eax, dword ptr [rcx + 68]
	jmp .Lf75f9
.Lf759b:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 1400
	xor eax, eax
	jmp .Lf75f9
.Lf75ae:
	cmp ebx, -16
	je .Lf75d5
	cmp ebx, -4
	jne .Lf75f9
	mov rax, qword ptr [rcx + 56]
	test rax, rax
	jne .Lf75f9
	lea rdi, [rip + aDefwindowprocw]
	call find_builtin_windows_function
	jmp .Lf75f9
.Lf75cf:
	mov rax, qword ptr [rcx + 48]
	jmp .Lf75f9
.Lf75d5:
	lea rax, [rip + short_3e4380]
	cmp rcx, rax
	je .Lf75f4
	mov edx, 4026531839
	and edx, dword ptr [rcx + 64]
	movzx eax, byte ptr [rcx + 1]
	shl eax, 28
	or eax, edx
	jmp .Lf75f9
.Lf75f4:
	mov eax, 2415919104
.Lf75f9:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size GetWindowLongW, . - GetWindowLongW
.endif

// Writes a window value and returns the old one.
.ifndef FROM_C_SetWindowLongPtrW
	.section .text.SetWindowLongPtrW,"ax",@progbits
	.globl SetWindowLongPtrW
	.type SetWindowLongPtrW,@function
SetWindowLongPtrW:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov rbx, rdx
	mov r15d, esi
	mov r12, rdi
	call GetWindowLongW
	mov r14, rax
	mov rdi, r12
	call find_window_by_handle
	cmp r15d, -21
	jne .Lf7635
	test rax, rax
	je .Lf7635
	mov qword ptr [rax + 48], rbx
	jmp .Lf7664
.Lf7635:
	cmp r15d, -4
	jne .Lf7646
	test rax, rax
	je .Lf7646
	mov qword ptr [rax + 56], rbx
	jmp .Lf7664
.Lf7646:
	cmp r15d, -16
	jne .Lf7656
	test rax, rax
	je .Lf7656
	mov dword ptr [rax + 64], ebx
	jmp .Lf7664
.Lf7656:
	cmp r15d, -20
	jne .Lf7664
	test rax, rax
	je .Lf7664
	mov dword ptr [rax + 68], ebx
.Lf7664:
	mov rax, r14
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size SetWindowLongPtrW, . - SetWindowLongPtrW
.endif

// Forwards to the window value reader.
.ifndef FROM_C_GetWindowLongPtrW
	.section .text.GetWindowLongPtrW,"ax",@progbits
	.globl GetWindowLongPtrW
	.type GetWindowLongPtrW,@function
GetWindowLongPtrW:
	push rbp
	mov rbp, rsp
	pop rbp
	jmp GetWindowLongW
	.size GetWindowLongPtrW, . - GetWindowLongPtrW
.endif

// Sets a window value but refuses the procedure slot.
.ifndef FROM_C_SetWindowLongW
	.section .text.SetWindowLongW,"ax",@progbits
	.globl SetWindowLongW
	.type SetWindowLongW,@function
SetWindowLongW:
	push rbp
	mov rbp, rsp
	cmp esi, -4
	jne .Lf7696
	call get_current_thread_block
	mov dword ptr [rax + 7820], 87
	xor eax, eax
	jmp .Lf769e
.Lf7696:
	movsxd rdx, edx
	call SetWindowLongPtrW
.Lf769e:
	pop rbp
	ret
	.size SetWindowLongW, . - SetWindowLongW
.endif

// Returns a class value such as procedure or cursor.
.ifndef FROM_C_GetClassLongPtrW
	.section .text.GetClassLongPtrW,"ax",@progbits
	.globl GetClassLongPtrW
	.type GetClassLongPtrW,@function
GetClassLongPtrW:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov ebx, esi
	call find_window_by_handle
	test rax, rax
	je .Lf76ce
	cmp ebx, -24
	je .Lf76e6
	cmp ebx, -12
	jne .Lf76dd
	mov rax, qword ptr [rax + 8]
	test rax, rax
	je .Lf76dd
	mov rax, qword ptr [rax + 136]
	jmp .Lf76df
.Lf76ce:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 1400
.Lf76dd:
	xor eax, eax
.Lf76df:
	add rsp, 8
	pop rbx
	pop rbp
	ret
.Lf76e6:
	mov rax, qword ptr [rax + 8]
	test rax, rax
	je .Lf76fb
	mov rax, qword ptr [rax + 128]
	test rax, rax
	jne .Lf76df
.Lf76fb:
	lea rdi, [rip + aDefwindowprocw]
	call find_builtin_windows_function
	jmp .Lf76df
	.size GetClassLongPtrW, . - GetClassLongPtrW
.endif

// Copies the window title, the game title for the game window.
.ifndef FROM_C_GetWindowTextW
	.section .text.GetWindowTextW,"ax",@progbits
	.globl GetWindowTextW
	.type GetWindowTextW,@function
GetWindowTextW:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov r14d, edx
	mov rbx, rsi
	call find_window_by_handle
	test rax, rax
	je .Lf777a
	mov rcx, rax
	xor eax, eax
	test rbx, rbx
	je .Lf778b
	test r14d, r14d
	jle .Lf778b
	lea rax, [rip + short_3e4380]
	lea rdx, [rcx + 72]
	cmp rcx, rax
	lea rcx, [rip + aGrandTheftAuto]
	cmovne rcx, rdx
	xor eax, eax
	cmp r14d, 2
	jb .Lf7770
	dec r14d
	mov edx, r14d
	xor eax, eax
.Lf7758:
	movzx esi, word ptr [rcx + 2*rax]
	test si, si
	je .Lf7770
	mov word ptr [rbx + 2*rax], si
	inc rax
	cmp rdx, rax
	jne .Lf7758
	mov eax, r14d
.Lf7770:
	mov ecx, eax
	mov word ptr [rbx + 2*rcx], 0
	jmp .Lf778b
.Lf777a:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 1400
	xor eax, eax
.Lf778b:
	pop rbx
	pop r14
	pop rbp
	ret
	.size GetWindowTextW, . - GetWindowTextW
.endif

// Returns the title length.
.ifndef FROM_C_GetWindowTextLengthW
	.section .text.GetWindowTextLengthW,"ax",@progbits
	.globl GetWindowTextLengthW
	.type GetWindowTextLengthW,@function
GetWindowTextLengthW:
	push rbp
	mov rbp, rsp
	call find_window_by_handle
	test rax, rax
	je .Lf77ca
	lea rcx, [rip + short_3e4380]
	lea rdx, [rax + 72]
	cmp rax, rcx
	lea rcx, [rip + aGrandTheftAuto]
	cmovne rcx, rdx
	mov eax, 4294967295
.Lf77bc:
	inc eax
	cmp word ptr [rcx], 0
	lea rcx, [rcx + 2]
	jne .Lf77bc
	jmp .Lf77db
.Lf77ca:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 1400
	xor eax, eax
.Lf77db:
	pop rbp
	ret
	.size GetWindowTextLengthW, . - GetWindowTextLengthW
.endif

// Stores a new title for a mod window.
.ifndef FROM_C_SetWindowTextW
	.section .text.SetWindowTextW,"ax",@progbits
	.globl SetWindowTextW
	.type SetWindowTextW,@function
SetWindowTextW:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov r14, rsi
	call find_window_by_handle
	mov rbx, rax
	test rax, rax
	je .Lf7833
	lea rax, [rip + short_3e4380]
	cmp rbx, rax
	je .Lf784d
	cmp r14, 65536
	jb .Lf7844
	movzx ecx, word ptr [r14]
	test cx, cx
	je .Lf7844
	xor edx, edx
.Lf7814:
	mov word ptr [rbx + 2*rdx + 72], cx
	lea rax, [rdx + 1]
	cmp rdx, 61
	ja .Lf7846
	movzx ecx, word ptr [r14 + 2*rdx + 2]
	mov rdx, rax
	test cx, cx
	jne .Lf7814
	jmp .Lf7846
.Lf7833:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 1400
	jmp .Lf784d
.Lf7844:
	xor eax, eax
.Lf7846:
	mov word ptr [rbx + 2*rax + 72], 0
.Lf784d:
	xor eax, eax
	test rbx, rbx
	setne al
	pop rbx
	pop r14
	pop rbp
	ret
	.size SetWindowTextW, . - SetWindowTextW
.endif

// Finds a window by class and title, including the game window.
.ifndef FROM_C_FindWindowW
	.section .text.FindWindowW,"ax",@progbits
	.globl FindWindowW
	.type FindWindowW,@function
FindWindowW:
	push rbp
	mov rbp, rsp
	mov rcx, rsi
	xor esi, esi
	mov rdx, rdi
	pop rbp
	.byte 0xe9,0x00,0x00,0x00,0x00
	.globl inside_f786c
inside_f786c:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov qword ptr [rbp - 56], rcx
	mov r15, rsi
	test rsi, rsi
	mov qword ptr [rbp - 48], rdx
	je .Lf7998
.Lf7891:
	test r15, r15
	sete al
	lea rcx, [rip + short_3e4380]
	cmp r15, rcx
	sete r13b
	or r13b, al
	test rdx, rdx
	setne al
	cmp rdx, 65536
	setb bl
	and bl, al
	lea r12, [rip + data_3e51d0]
	mov r14d, 4800
.Lf78c7:
	test r13b, 1
	je .Lf7957
	cmp byte ptr [r12], 0
	je .Lf7957
	test bl, bl
	je .Lf78f6
	mov rdi, rdx
	call find_window_class
	mov rdx, qword ptr [rbp - 48]
	test rax, rax
	je .Lf78fb
	cmp qword ptr [r12 + 8], rax
	jne .Lf7957
	jmp .Lf7927
.Lf78f6:
	test rdx, rdx
	je .Lf7927
.Lf78fb:
	cmp rdx, 65536
	jb .Lf7957
	mov rdi, qword ptr [r12 + 8]
	test rdi, rdi
	lea rax, [rip + aSgawindow]
	cmove rdi, rax
	mov rsi, rdx
	call equals_wide_ignoring_case
	mov rdx, qword ptr [rbp - 48]
	test al, al
	je .Lf7957
.Lf7927:
	mov rsi, qword ptr [rbp - 56]
	test rsi, rsi
	je .Lf7986
	lea rdi, [r12 + 72]
	lea rax, [rip + short_3e4380]
	cmp r12, rax
	lea rax, [rip + aGrandTheftAuto]
	cmove rdi, rax
	call equals_wide_ignoring_case
	mov rdx, qword ptr [rbp - 48]
	test al, al
	jne .Lf7986
.Lf7957:
	cmp r12, r15
	sete al
	or r13b, al
	add r12, 200
	add r14, -200
	jne .Lf78c7
	call get_current_thread_block
	mov dword ptr [rax + 7820], 0
	xor r12d, r12d
.Lf7986:
	mov rax, r12
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.Lf7998:
	mov word ptr [rip + short_3e4380], 257
	lea r12, [rbp - 64]
	lea r13, [rbp - 60]
	mov rdi, r12
	mov rsi, r13
	call get_screen_size_floats
	mov rdx, qword ptr [rbp - 48]
	movss xmm0, dword ptr [r12]
	insertps xmm0, dword ptr [r13], 16
	cvttps2dq xmm0, xmm0
	movlps qword ptr [rip + windows_user_long_3e439c], xmm0
	test rdx, rdx
	je .Lf79ff
	cmp rdx, 65536
	jae .Lf79ff
	mov rdi, rdx
	call find_window_class
	mov rdx, qword ptr [rbp - 48]
	test rax, rax
	je .Lf7a04
	cmp qword ptr [rip + windows_user_long_3e4388], rax
	jne .Lf7891
	jmp .Lf7a3a
.Lf79ff:
	test rdx, rdx
	je .Lf7a3a
.Lf7a04:
	cmp rdx, 65536
	jb .Lf7891
	mov rax, qword ptr [rip + windows_user_long_3e4388]
	test rax, rax
	lea rdi, [rip + aSgawindow]
	cmovne rdi, rax
	mov rsi, rdx
	call equals_wide_ignoring_case
	mov rdx, qword ptr [rbp - 48]
	test al, al
	je .Lf7891
.Lf7a3a:
	lea r12, [rip + short_3e4380]
	mov rsi, qword ptr [rbp - 56]
	test rsi, rsi
	je .Lf7986
	lea rdi, [rip + aGrandTheftAuto]
	call equals_wide_ignoring_case
	mov rdx, qword ptr [rbp - 48]
	test al, al
	je .Lf7891
	jmp .Lf7986
	.size FindWindowW, . - FindWindowW
.endif

// Fills the active and focus window.
.ifndef FROM_C_GetGUIThreadInfo
	.section .text.GetGUIThreadInfo,"ax",@progbits
	.globl GetGUIThreadInfo
	.type GetGUIThreadInfo,@function
GetGUIThreadInfo:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	test rsi, rsi
	je .Lf7a98
	mov rbx, rsi
	cmp dword ptr [rsi], 72
	jne .Lf7a98
	mov rdi, qword ptr [rip + pointer_1f9a40]
	call find_window_by_handle
	test rax, rax
	je .Lf7aab
	mov rax, qword ptr [rip + pointer_1f9a40]
	jmp .Lf7ab2
.Lf7a98:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 87
	xor eax, eax
	jmp .Lf7ae4
.Lf7aab:
	lea rax, [rip + short_3e4380]
.Lf7ab2:
	mov rcx, qword ptr [rip + long_3e64d8]
	mov qword ptr [rbx], 72
	mov qword ptr [rbx + 8], rax
	mov qword ptr [rbx + 16], rax
	mov qword ptr [rbx + 24], rcx
	xorps xmm0, xmm0
	movups xmmword ptr [rbx + 32], xmm0
	movups xmmword ptr [rbx + 48], xmm0
	mov qword ptr [rbx + 64], 0
	mov eax, 1
.Lf7ae4:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size GetGUIThreadInfo, . - GetGUIThreadInfo
.endif

// Converts points between two windows.
.ifndef FROM_C_MapWindowPoints
	.section .text.MapWindowPoints,"ax",@progbits
	.globl MapWindowPoints
	.type MapWindowPoints,@function
MapWindowPoints:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov r14d, ecx
	mov rbx, rdx
	mov r12, rsi
	test rdi, rdi
	je .Lf7b11
	call find_window_by_handle
	mov r15, rax
	jmp .Lf7b14
.Lf7b11:
	xor r15d, r15d
.Lf7b14:
	xor r13d, r13d
	test r12, r12
	je .Lf7b29
	mov rdi, r12
	call find_window_by_handle
	mov rcx, rax
	jmp .Lf7b2b
.Lf7b29:
	xor ecx, ecx
.Lf7b2b:
	test r15, r15
	je .Lf7b34
	mov r13d, dword ptr [r15 + 20]
.Lf7b34:
	xor eax, eax
	mov edx, 0
	test rcx, rcx
	je .Lf7b43
	mov edx, dword ptr [rcx + 20]
.Lf7b43:
	test r15, r15
	je .Lf7b4c
	mov eax, dword ptr [r15 + 24]
.Lf7b4c:
	test rcx, rcx
	je .Lf7b56
	mov ecx, dword ptr [rcx + 24]
	jmp .Lf7b58
.Lf7b56:
	xor ecx, ecx
.Lf7b58:
	sub eax, ecx
	sub r13d, edx
	test r14d, r14d
	je .Lf7b91
	mov ecx, r14d
	movd xmm0, r13d
	pinsrd xmm0, eax, 1
	add rcx, rcx
	xor edx, edx
.Lf7b75:
	mov esi, edx
	and esi, -2
	movq xmm1, qword ptr [rbx + 4*rsi]
	paddd xmm1, xmm0
	movq qword ptr [rbx + 4*rsi], xmm1
	add rdx, 2
	cmp rcx, rdx
	jne .Lf7b75
.Lf7b91:
	movzx ecx, r13w
	shl eax, 16
	or eax, ecx
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size MapWindowPoints, . - MapWindowPoints
.endif

// Returns a message number for a name.
.ifndef FROM_C_RegisterWindowMessageW
	.section .text.RegisterWindowMessageW,"ax",@progbits
	.globl RegisterWindowMessageW
	.type RegisterWindowMessageW,@function
RegisterWindowMessageW:
	mov eax, 56773
	test rdi, rdi
	.byte 0x74,0x42
	movzx ecx, word ptr [rdi]
	test cx, cx
	.byte 0x74,0x3a
	.size RegisterWindowMessageW, . - RegisterWindowMessageW
.endif

// Hashes a name without case into the registered message range.
.ifndef FROM_C_hash_message_name
	.section .text.hash_message_name,"ax",@progbits
	.globl hash_message_name
	.type hash_message_name,@function
hash_message_name:
	push rbp
	mov rbp, rsp
	add rdi, 2
	mov eax, 2166136261
.Lf7bc8:
	lea edx, [rcx - 65]
	lea esi, [rcx + 32]
	cmp dx, 26
	cmovae esi, ecx
	movzx ecx, si
	xor ecx, eax
	imul eax, ecx, 16777619
	movzx ecx, word ptr [rdi]
	add rdi, 2
	test cx, cx
	jne .Lf7bc8
	or eax, 49152
	movzx eax, ax
	pop rbp
	.globl inside_f7bf5
inside_f7bf5:
	ret
	.size hash_message_name, . - hash_message_name
.endif

// Unsure: true for any existing window.
.ifndef FROM_C_IsWindowEnabled
	.section .text.IsWindowEnabled,"ax",@progbits
	.globl IsWindowEnabled
	.type IsWindowEnabled,@function
IsWindowEnabled:
	push rbp
	mov rbp, rsp
	call find_window_by_handle
	xor ecx, ecx
	test rax, rax
	setne cl
	mov eax, ecx
	pop rbp
	ret
	.size IsWindowEnabled, . - IsWindowEnabled
.endif

// Returns the window itself if it exists.
.ifndef FROM_C_GetAncestor
	.section .text.GetAncestor,"ax",@progbits
	.globl GetAncestor
	.type GetAncestor,@function
GetAncestor:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	call find_window_by_handle
	test rax, rax
	cmovne rax, rbx
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size GetAncestor, . - GetAncestor
.endif

// Returns the stored time of the last message.
.ifndef FROM_C_GetMessageTime
	.section .text.GetMessageTime,"ax",@progbits
	.globl GetMessageTime
	.type GetMessageTime,@function
GetMessageTime:
	push rbp
	mov rbp, rsp
	mov eax, dword ptr [rip + windows_user_int_3e92f0]
	pop rbp
	ret
	.size GetMessageTime, . - GetMessageTime
.endif

// Calls a window procedure if one is given.
.ifndef FROM_C_CallWindowProcW
	.section .text.CallWindowProcW,"ax",@progbits
	.globl CallWindowProcW
	.type CallWindowProcW,@function
CallWindowProcW:
	test rdi, rdi
	.byte 0x74,0x19
	.size CallWindowProcW, . - CallWindowProcW
.endif

// Calls the given procedure with the message arguments.
.ifndef FROM_C_invoke_window_procedure
	.section .text.invoke_window_procedure,"ax",@progbits
	.globl invoke_window_procedure
	.type invoke_window_procedure,@function
invoke_window_procedure:
	push rbp
	mov rbp, rsp
	sub rsp, 32
	mov r9, r8
	mov r8, rcx
	mov rcx, rsi
	call rdi
	add rsp, 32
	pop rbp
	ret
	.globl inside_f7c51
inside_f7c51:
	xor eax, eax
	ret
	.size invoke_window_procedure, . - invoke_window_procedure
.endif

// Returns a named property of a window.
.ifndef FROM_C_GetPropW
	.section .text.GetPropW,"ax",@progbits
	.globl GetPropW
	.type GetPropW,@function
GetPropW:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov rbx, rsi
	call find_window_by_handle
	mov r14, rax
	test rax, rax
	jne .Lf7c7a
	call get_current_thread_block
	mov dword ptr [rax + 7820], 1400
.Lf7c7a:
	mov rdi, r14
	mov rsi, rbx
	call find_window_property
	test rax, rax
	je .Lf7c93
	mov rax, qword ptr [rax + 136]
	jmp .Lf7c95
.Lf7c93:
	xor eax, eax
.Lf7c95:
	pop rbx
	pop r14
	pop rbp
	ret
	.size GetPropW, . - GetPropW
.endif

// Searches the property list by window and name.
.ifndef FROM_C_find_window_property
	.section .text.find_window_property,"ax",@progbits
	.globl find_window_property
	.type find_window_property,@function
find_window_property:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	xor ebx, ebx
	test rdi, rdi
	je .Lf7cef
	mov r14, rsi
	cmp rsi, 65536
	jb .Lf7cef
	mov r15, rdi
	lea rbx, [rip + windows_user_data_3e80f0]
	mov r12d, 4608
.Lf7cc8:
	cmp qword ptr [rbx], r15
	jne .Lf7cdd
	lea rdi, [rbx + 8]
	mov rsi, r14
	call equals_wide_ignoring_case
	test al, al
	jne .Lf7cef
.Lf7cdd:
	add rbx, 144
	add r12, -144
	jne .Lf7cc8
	xor ebx, ebx
.Lf7cef:
	mov rax, rbx
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size find_window_property, . - find_window_property
.endif

// Stores a named property for a window.
.ifndef FROM_C_SetPropW
	.section .text.SetPropW,"ax",@progbits
	.globl SetPropW
	.type SetPropW,@function
SetPropW:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov rbx, rdx
	mov r14, rsi
	call find_window_by_handle
	test rax, rax
	je .Lf7d80
	cmp r14, 65536
	jb .Lf7d6f
	mov r15, rax
	xor r13d, r13d
	lea r12, [rip + windows_user_data_3e80f0]
.Lf7d2f:
	cmp qword ptr [r13 + r12], r15
	jne .Lf7d4a
	lea rdi, [r12 + r13]
	add rdi, 8
	mov rsi, r14
	call equals_wide_ignoring_case
	test al, al
	jne .Lf7dc8
.Lf7d4a:
	add r13, 144
	cmp r13, 4608
	jne .Lf7d2f
	xor eax, eax
.Lf7d5c:
	cmp word ptr [r14 + 2*rax], 0
	lea rax, [rax + 1]
	jne .Lf7d5c
	dec eax
	cmp eax, 63
	jle .Lf7da0
.Lf7d6f:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 87
	jmp .Lf7d8f
.Lf7d80:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 1400
.Lf7d8f:
	xor eax, eax
.Lf7d91:
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.Lf7da0:
	xor eax, eax
.Lf7da2:
	cmp qword ptr [rax + r12], 0
	je .Lf7dd2
	add rax, 144
	cmp rax, 4608
	jne .Lf7da2
	call get_current_thread_block
	mov dword ptr [rax + 7820], 8
	jmp .Lf7d8f
.Lf7dc8:
	mov qword ptr [r13 + r12 + 136], rbx
	jmp .Lf7e11
.Lf7dd2:
	xor edx, edx
	movabs rcx, 4294967296
	mov rsi, r14
.Lf7de1:
	add rdx, rcx
	cmp word ptr [rsi], 0
	lea rsi, [rsi + 2]
	jne .Lf7de1
	add r12, rax
	add r12, 8
	sar rdx, 31
	mov rdi, r12
	mov rsi, r14
	call memcpy_import
	mov qword ptr [r12 - 8], r15
	mov qword ptr [r12 + 128], rbx
.Lf7e11:
	mov eax, 1
	jmp .Lf7d91
	.size SetPropW, . - SetPropW
.endif

// Returns and removes a named window property.
.ifndef FROM_C_RemovePropW
	.section .text.RemovePropW,"ax",@progbits
	.globl RemovePropW
	.type RemovePropW,@function
RemovePropW:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov rbx, rsi
	call find_window_by_handle
	mov r14, rax
	test rax, rax
	jne .Lf7e41
	call get_current_thread_block
	mov dword ptr [rax + 7820], 1400
.Lf7e41:
	mov rdi, r14
	mov rsi, rbx
	call find_window_property
	test rax, rax
	je .Lf7e69
	mov rbx, qword ptr [rax + 136]
	mov edx, 144
	mov rdi, rax
	xor esi, esi
	call memset
	jmp .Lf7e6b
.Lf7e69:
	xor ebx, ebx
.Lf7e6b:
	mov rax, rbx
	pop rbx
	pop r14
	pop rbp
	ret
	.size RemovePropW, . - RemovePropW
.endif

// Queues a message for a window or this thread.
.ifndef FROM_C_PostMessageW
	.section .text.PostMessageW,"ax",@progbits
	.globl PostMessageW
	.type PostMessageW,@function
PostMessageW:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov r15d, 1
	lea rax, [rip + short_3e4380]
	cmp rdi, rax
	je .Lf8161
	mov r13, rcx
	mov r14, rdx
	mov r12d, esi
	mov rbx, rdi
	test rdi, rdi
	je .Lf812b
	mov r15, r13
	mov rdi, rbx
	call find_window_by_handle
	mov r13, rax
	test rax, rax
	je .Lf8148
	mov edi, dword ptr [r13 + 16]
	mov rsi, rbx
	mov edx, r12d
	mov rcx, r14
	mov r8, r15
	call queue_window_message
	jmp .Lf8157
.Lf812b:
	call get_current_thread_block
	mov edi, dword ptr [rax + 7816]
	xor esi, esi
	mov edx, r12d
	mov rcx, r14
	mov r8, r13
	call queue_window_message
	jmp .Lf8161
.Lf8148:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 1400
.Lf8157:
	xor r15d, r15d
	test r13, r13
	setne r15b
.Lf8161:
	mov eax, r15d
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size PostMessageW, . - PostMessageW
.endif

// Queues a message for a thread.
.ifndef FROM_C_PostThreadMessageW
	.section .text.PostThreadMessageW,"ax",@progbits
	.globl PostThreadMessageW
	.type PostThreadMessageW,@function
PostThreadMessageW:
	push rbp
	mov rbp, rsp
	mov r8, rcx
	mov rcx, rdx
	mov edx, esi
	xor esi, esi
	call queue_window_message
	mov eax, 1
	pop rbp
	ret
	.size PostThreadMessageW, . - PostThreadMessageW
.endif

// Queues a quit message for this thread.
.ifndef FROM_C_PostQuitMessage
	.section .text.PostQuitMessage,"ax",@progbits
	.globl PostQuitMessage
	.type PostQuitMessage,@function
PostQuitMessage:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov ebx, edi
	call get_current_thread_block
	mov edi, dword ptr [rax + 7816]
	movsxd rcx, ebx
	xor esi, esi
	mov edx, 18
	xor r8d, r8d
	add rsp, 8
	pop rbx
	pop rbp
	jmp queue_window_message
	.size PostQuitMessage, . - PostQuitMessage
.endif

// Calls the window procedure directly.
.ifndef FROM_C_SendMessageW
	.section .text.SendMessageW,"ax",@progbits
	.globl SendMessageW
	.type SendMessageW,@function
SendMessageW:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 32
	lea rax, [rip + short_3e4380]
	cmp rdi, rax
	je .Lf8211
	mov rbx, rcx
	mov r14, rdx
	mov r15d, esi
	mov r12, rdi
	call find_window_by_handle
	test rax, rax
	je .Lf8202
	mov rax, qword ptr [rax + 56]
	test rax, rax
	je .Lf8211
	mov rcx, r12
	mov edx, r15d
	mov r8, r14
	mov r9, rbx
	call rax
	jmp .Lf8213
.Lf8202:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 1400
.Lf8211:
	xor eax, eax
.Lf8213:
	add rsp, 32
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size SendMessageW, . - SendMessageW
.endif

// Finds the next matching queued message and may remove it.
.ifndef FROM_C_take_queued_window_message
	.section .text.take_queued_window_message,"ax",@progbits
	.globl take_queued_window_message
	.type take_queued_window_message,@function
take_queued_window_message:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov ebx, r8d
	mov r15d, ecx
	mov r12d, edx
	mov r13, rsi
	mov r14, rdi
	call throttle_busy_polling_thread
	call get_current_thread_block
	mov eax, dword ptr [rax + 7816]
	mov esi, r15d
	or esi, r12d
	xor ecx, ecx
	lea rdx, [rip + windows_user_data_3e64e0]
.Lf825c:
	cmp byte ptr [rcx + rdx], 0
	je .Lf8286
	cmp dword ptr [rcx + rdx + 4], eax
	jne .Lf8286
	test r13, r13
	je .Lf8274
	cmp qword ptr [rcx + rdx + 8], r13
	jne .Lf8286
.Lf8274:
	test esi, esi
	je .Lf82a4
	mov edi, dword ptr [rcx + rdx + 16]
	cmp edi, r12d
	jb .Lf8286
	cmp edi, r15d
	jbe .Lf82a4
.Lf8286:
	add rcx, 56
	cmp rcx, 7168
	jne .Lf825c
	xor eax, eax
.Lf8295:
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.Lf82a4:
	movups xmm0, xmmword ptr [rcx + rdx + 8]
	movups xmm1, xmmword ptr [rcx + rdx + 24]
	movups xmm2, xmmword ptr [rcx + rdx + 40]
	movups xmmword ptr [r14 + 32], xmm2
	movups xmmword ptr [r14 + 16], xmm1
	movups xmmword ptr [r14], xmm0
	mov eax, 1
	test bl, 1
	je .Lf8295
	mov byte ptr [rcx + rdx], 0
	mov ecx, dword ptr [rcx + rdx + 40]
	mov dword ptr [rip + windows_user_int_3e92f0], ecx
	jmp .Lf8295
	.size take_queued_window_message, . - take_queued_window_message
.endif

// Waits for a message and reports whether it is not quit.
.ifndef FROM_C_GetMessageW
	.section .text.GetMessageW,"ax",@progbits
	.globl GetMessageW
	.type GetMessageW,@function
GetMessageW:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov ebx, ecx
	mov r15d, edx
	mov r12, rsi
	mov r14, rdi
.Lf82f1:
	mov rdi, r14
	mov rsi, r12
	mov edx, r15d
	mov ecx, ebx
	mov r8d, 1
	call take_queued_window_message
	test eax, eax
	jne .Lf831d
	xor edi, edi
	call give_mods_frame_turn
	test al, al
	jne .Lf82f1
	mov eax, 4294967295
	jmp .Lf8327
.Lf831d:
	xor eax, eax
	cmp dword ptr [r14 + 8], 18
	setne al
.Lf8327:
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size GetMessageW, . - GetMessageW
.endif

// Stub that does nothing and returns zero, placed before the message dispatch function.
.ifndef FROM_C_translate_window_message
	.section .text.translate_window_message,"ax",@progbits
	.globl translate_window_message
	.type translate_window_message,@function
translate_window_message:
	push rbp
	mov rbp, rsp
	xor eax, eax
	pop rbp
	ret
	.size translate_window_message, . - translate_window_message
.endif

// Delivers a message structure to its window procedure, adding a set-cursor message after mouse moves.
.ifndef FROM_C_dispatch_window_message
	.section .text.dispatch_window_message,"ax",@progbits
	.globl dispatch_window_message
	.type dispatch_window_message,@function
dispatch_window_message:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	mov rdi, qword ptr [rdi]
	test rdi, rdi
	je .Lf837f
	mov esi, dword ptr [rbx + 8]
	cmp esi, 512
	jne .Lf836c
	mov ecx, 33554433
	mov esi, 32
	mov rdx, rdi
	call SendMessageW
	mov rdi, qword ptr [rbx]
	mov esi, dword ptr [rbx + 8]
.Lf836c:
	mov rdx, qword ptr [rbx + 16]
	mov rcx, qword ptr [rbx + 24]
	add rsp, 8
	pop rbx
	pop rbp
	jmp SendMessageW
.Lf837f:
	xor eax, eax
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size dispatch_window_message, . - dispatch_window_message
.endif

// Waits without time limit until a message is queued for the calling thread.
.ifndef FROM_C_wait_for_window_message
	.section .text.wait_for_window_message,"ax",@progbits
	.globl wait_for_window_message
	.type wait_for_window_message,@function
wait_for_window_message:
	push rbp
	mov rbp, rsp
	lea rdi, [rip + has_queued_thread_message]
	xor esi, esi
	mov edx, 4294967295
	call wait_until_condition_true
	movzx eax, al
	pop rbp
	ret
	.size wait_for_window_message, . - wait_for_window_message
.endif

// Tells whether the table of queued messages holds one for the current thread.
.ifndef FROM_C_has_queued_thread_message
	.section .text.has_queued_thread_message,"ax",@progbits
	.globl has_queued_thread_message
	.type has_queued_thread_message,@function
has_queued_thread_message:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov ebx, 4
	lea r14, [rip + windows_user_data_3e64e0]
.Lf83ba:
	cmp byte ptr [rbx + r14 - 4], 0
	je .Lf83d4
	mov r15d, dword ptr [rbx + r14]
	call get_current_thread_block
	cmp r15d, dword ptr [rax + 7816]
	je .Lf83e5
.Lf83d4:
	add rbx, 56
	cmp rbx, 7172
	jne .Lf83ba
	xor eax, eax
	jmp .Lf83e7
.Lf83e5:
	mov al, 1
.Lf83e7:
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size has_queued_thread_message, . - has_queued_thread_message
.endif

// Waits for handles or a queued message, returning 258 on timeout.
.ifndef FROM_C_MsgWaitForMultipleObjects
	.section .text.MsgWaitForMultipleObjects,"ax",@progbits
	.globl MsgWaitForMultipleObjects
	.type MsgWaitForMultipleObjects,@function
MsgWaitForMultipleObjects:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 56
	mov dword ptr [rbp - 44], ecx
	mov r15d, edx
	mov r14, rsi
	mov ebx, edi
	cmp byte ptr [rip + windows_user_byte_3e9300], 0
	je .Lf84e6
.Lf841b:
	test ebx, ebx
	je .Lf84b2
	call get_mod_tick_count
	mov dword ptr [rbp - 48], eax
	lea r13, [rip + windows_user_data_3e64e0]
	mov qword ptr [rbp - 56], r14
.Lf8436:
	mov ecx, ebx
	mov rdx, r14
	mov r8d, r15d
	xor r9d, r9d
	call qword ptr [rip + windows_user_long_3e92f8]
	cmp eax, 258
	jne .Lf84e2
	mov r14d, r15d
	mov r15d, 4
.Lf845b:
	cmp byte ptr [r15 + r13 - 4], 0
	je .Lf8475
	mov r12d, dword ptr [r15 + r13]
	call get_current_thread_block
	cmp r12d, dword ptr [rax + 7816]
	je .Lf84d1
.Lf8475:
	add r15, 56
	cmp r15, 7172
	jne .Lf845b
	mov r15d, dword ptr [rbp - 44]
	cmp r15d, -1
	je .Lf8499
	call get_mod_tick_count
	sub eax, dword ptr [rbp - 48]
	cmp eax, r15d
	jae .Lf84ab
.Lf8499:
	xor edi, edi
	call give_mods_frame_turn
	test al, al
	mov r15d, r14d
	mov r14, qword ptr [rbp - 56]
	jne .Lf8436
.Lf84ab:
	mov ebx, 258
	jmp .Lf84d1
.Lf84b2:
	lea rdi, [rip + has_queued_thread_message]
	xor r15d, r15d
	xor esi, esi
	mov edx, dword ptr [rbp - 44]
	call block_thread_until_ready
	test al, al
	mov ebx, 258
	cmovne ebx, r15d
.Lf84d1:
	mov eax, ebx
	add rsp, 56
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.Lf84e2:
	mov ebx, eax
	jmp .Lf84d1
.Lf84e6:
	lea rdi, [rip + aWaitformultipl]
	call find_builtin_windows_function
	mov qword ptr [rip + windows_user_long_3e92f8], rax
	mov byte ptr [rip + windows_user_byte_3e9300], 1
	jmp .Lf841b
	.size MsgWaitForMultipleObjects, . - MsgWaitForMultipleObjects
.endif

// Returns screen width, height or other metrics by index from the current screen size.
.ifndef FROM_C_GetSystemMetrics
	.section .text.GetSystemMetrics,"ax",@progbits
	.globl GetSystemMetrics
	.type GetSystemMetrics,@function
GetSystemMetrics:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov ebx, edi
	lea r14, [rbp - 32]
	lea r15, [rbp - 28]
	mov rdi, r14
	mov rsi, r15
	call get_screen_size_floats
	movss xmm0, dword ptr [r14]
	movss xmm1, dword ptr [r15]
	cmp ebx, 77
	jg .Lf855c
	cmp ebx, 62
	ja .Lf8587
	mov eax, ebx
	movabs rcx, 2305843009213759489
	bt rcx, rax
	jb .Lf856b
	movabs rcx, 4611686018427518978
	bt rcx, rax
	jb .Lf8571
	jmp .Lf8587
.Lf855c:
	cmp ebx, 80
	je .Lf8580
	cmp ebx, 79
	je .Lf8571
	cmp ebx, 78
	jne .Lf8587
.Lf856b:
	cvttss2si eax, xmm0
	jmp .Lf8575
.Lf8571:
	cvttss2si eax, xmm1
.Lf8575:
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
.Lf8580:
	mov eax, 1
	jmp .Lf8575
.Lf8587:
	xor eax, eax
	jmp .Lf8575
	.size GetSystemMetrics, . - GetSystemMetrics
.endif

// Copies the stored mouse cursor position to the caller.
.ifndef FROM_C_GetCursorPos
	.section .text.GetCursorPos,"ax",@progbits
	.globl GetCursorPos
	.type GetCursorPos,@function
GetCursorPos:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	call throttle_busy_polling_thread
	mov eax, dword ptr [rip + int_3e64d0]
	mov dword ptr [rbx], eax
	mov eax, dword ptr [rip + int_3e64d4]
	mov dword ptr [rbx + 4], eax
	mov eax, 1
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size GetCursorPos, . - GetCursorPos
.endif

// Stores a new cursor position and marks that it was set.
.ifndef FROM_C_SetCursorPos
	.section .text.SetCursorPos,"ax",@progbits
	.globl SetCursorPos
	.type SetCursorPos,@function
SetCursorPos:
	push rbp
	mov rbp, rsp
	mov dword ptr [rip + int_3e64d0], edi
	cvtsi2ss xmm0, edi
	movss dword ptr [rip + long_3e64a8], xmm0
	xorps xmm0, xmm0
	cvtsi2ss xmm0, esi
	mov dword ptr [rip + int_3e64d4], esi
	movss dword ptr [rip + data_3e64ac], xmm0
	mov byte ptr [rip + byte_3e64a6], 1
	mov eax, 1
	pop rbp
	ret
	.size SetCursorPos, . - SetCursorPos
.endif

// Stores or clears the rectangle the cursor is confined to.
.ifndef FROM_C_ClipCursor
	.section .text.ClipCursor,"ax",@progbits
	.globl ClipCursor
	.type ClipCursor,@function
ClipCursor:
	push rbp
	mov rbp, rsp
	test rdi, rdi
	setne byte ptr [rip + byte_3e64b0]
	je .Lf8609
	movups xmm0, xmmword ptr [rdi]
	movaps xmmword ptr [rip + block_3e64c0], xmm0
.Lf8609:
	mov eax, 1
	pop rbp
	ret
	.size ClipCursor, . - ClipCursor
.endif

// Returns the clip rectangle, or the whole screen when none is set.
.ifndef FROM_C_GetClipCursor
	.section .text.GetClipCursor,"ax",@progbits
	.globl GetClipCursor
	.type GetClipCursor,@function
GetClipCursor:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov rbx, rdi
	cmp byte ptr [rip + byte_3e64b0], 0
	jne .Lf865b
	mov qword ptr [rip + block_3e64c0], 0
	lea r14, [rbp - 32]
	lea r15, [rbp - 28]
	mov rdi, r14
	mov rsi, r15
	call get_screen_size_floats
	movss xmm0, dword ptr [r14]
	insertps xmm0, dword ptr [r15], 16
	cvttps2dq xmm0, xmm0
	movlps qword ptr [rip + windows_user_data_3e64c8], xmm0
.Lf865b:
	movaps xmm0, xmmword ptr [rip + block_3e64c0]
	movups xmmword ptr [rbx], xmm0
	mov eax, 1
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size GetClipCursor, . - GetClipCursor
.endif

// Accepts only a built-in cursor id and returns its handle.
.ifndef FROM_C_LoadCursorW
	.section .text.LoadCursorW,"ax",@progbits
	.globl LoadCursorW
	.type LoadCursorW,@function
LoadCursorW:
	xor ecx, ecx
	test rdi, rdi
	.byte 0x75,0x19
	cmp rsi, 65535
	.byte 0x77,0x10
	.size LoadCursorW, . - LoadCursorW
.endif

// Returns a fake cursor handle computed from the cursor id.
.ifndef FROM_C_get_stock_cursor_handle
	.section .text.get_stock_cursor_handle,"ax",@progbits
	.globl get_stock_cursor_handle
	.type get_stock_cursor_handle,@function
get_stock_cursor_handle:
	push rbp
	mov rbp, rsp
	mov rdi, rsi
	call map_cursor_id_to_shape
	movsxd rcx, eax
	pop rbp
	.globl inside_f8695
inside_f8695:
	lea rax, [rip + windows_user_data_3e6491]
	add rax, rcx
	ret
	.size get_stock_cursor_handle, . - get_stock_cursor_handle
.endif

// Raises or lowers the cursor display counter and returns it.
.ifndef FROM_C_ShowCursor
	.section .text.ShowCursor,"ax",@progbits
	.globl ShowCursor
	.type ShowCursor,@function
ShowCursor:
	push rbp
	mov rbp, rsp
	xor eax, eax
	cmp edi, 1
	sbb eax, eax
	or eax, 1
	add eax, dword ptr [rip + int_3e80e0]
	mov dword ptr [rip + int_3e80e0], eax
	pop rbp
	ret
	.size ShowCursor, . - ShowCursor
.endif

// Stores the window that captures the mouse and returns the previous one.
.ifndef FROM_C_SetCapture
	.section .text.SetCapture,"ax",@progbits
	.globl SetCapture
	.type SetCapture,@function
SetCapture:
	push rbp
	mov rbp, rsp
	mov rax, qword ptr [rip + long_3e64d8]
	mov qword ptr [rip + long_3e64d8], rdi
	pop rbp
	ret
	.size SetCapture, . - SetCapture
.endif

// Returns the window that captures the mouse.
.ifndef FROM_C_GetCapture
	.section .text.GetCapture,"ax",@progbits
	.globl GetCapture
	.type GetCapture,@function
GetCapture:
	push rbp
	mov rbp, rsp
	mov rax, qword ptr [rip + long_3e64d8]
	pop rbp
	ret
	.size GetCapture, . - GetCapture
.endif

// Clears the mouse capture window.
.ifndef FROM_C_ReleaseCapture
	.section .text.ReleaseCapture,"ax",@progbits
	.globl ReleaseCapture
	.type ReleaseCapture,@function
ReleaseCapture:
	push rbp
	mov rbp, rsp
	mov qword ptr [rip + long_3e64d8], 0
	mov eax, 1
	pop rbp
	ret
	.size ReleaseCapture, . - ReleaseCapture
.endif

// Returns a fixed screen resolution of 96 dots per inch.
.ifndef FROM_C_GetDpiForSystem
	.section .text.GetDpiForSystem,"ax",@progbits
	.globl GetDpiForSystem
	.type GetDpiForSystem,@function
GetDpiForSystem:
	push rbp
	mov rbp, rsp
	mov eax, 96
	pop rbp
	ret
	.size GetDpiForSystem, . - GetDpiForSystem
.endif

// Returns a fixed window resolution of 96 dots per inch.
.ifndef FROM_C_GetDpiForWindow
	.section .text.GetDpiForWindow,"ax",@progbits
	.globl GetDpiForWindow
	.type GetDpiForWindow,@function
GetDpiForWindow:
	push rbp
	mov rbp, rsp
	mov eax, 96
	pop rbp
	ret
	.size GetDpiForWindow, . - GetDpiForWindow
.endif
