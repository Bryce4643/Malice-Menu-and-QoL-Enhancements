// The exact code of modhost/sdl.c, function by function. Assembled, it is byte for byte what the original has.
	.include "modhost/names.inc"
	.intel_syntax noprefix

// Returns the table of SDL functions.
.ifndef FROM_C_get_sdl_export_table
	.section .text.get_sdl_export_table,"ax",@progbits
	.globl get_sdl_export_table
	.type get_sdl_export_table,@function
get_sdl_export_table:
	push rbp
	mov rbp, rsp
	lea rax, [rip + sdl_pointer_1ea198]
	pop rbp
	ret
	lea rax, [rip + get_static_sdl_state_array]
	jmp inside_434d7
	lea rax, [rip + SDL_GetError]
	jmp inside_434d7
	.size get_sdl_export_table, . - get_sdl_export_table
.endif

// Resets the SDL error text to empty.
.ifndef FROM_C_SDL_ClearError
	.section .text.SDL_ClearError,"ax",@progbits
	.globl SDL_ClearError
	.type SDL_ClearError,@function
SDL_ClearError:
	push rbp
	mov rbp, rsp
	lea rax, [rip + data_15b0c2]
	mov qword ptr [rip + sdl_pointer_1ea6a0], rax
	mov al, 1
	pop rbp
	ret
	lea rax, [rip + malloc_a8935]
	jmp inside_434d7
	lea rax, [rip + realloc]
	jmp inside_434d7
	lea rax, [rip + free_a8957]
	jmp inside_434d7
	lea rax, [rip + SDL_WasInit]
	jmp inside_434d7
	.size SDL_ClearError, . - SDL_ClearError
.endif

// Accepts the supported subsystems and sets an error for others.
.ifndef FROM_C_SDL_Init
	.section .text.SDL_Init,"ax",@progbits
	.globl SDL_Init
	.type SDL_Init,@function
SDL_Init:
	push rbp
	mov rbp, rsp
	test ecx, 4294942207
	je .L62cc0
	lea rax, [rip + aThatOperationI]
	mov qword ptr [rip + sdl_pointer_1ea6a0], rax
.L62cc0:
	test ecx, 4294942207
	sete al
	pop rbp
	ret
	int3
	lea rax, [rip + ignore_sdl_call]
	jmp inside_434d7
	.size SDL_Init, . - SDL_Init
.endif

// Always reports a gamepad.
.ifndef FROM_C_SDL_HasGamepad
	.section .text.SDL_HasGamepad,"ax",@progbits
	.globl SDL_HasGamepad
	.type SDL_HasGamepad,@function
SDL_HasGamepad:
	push rbp
	mov rbp, rsp
	mov al, 1
	pop rbp
	ret
	lea rax, [rip + SDL_GetGamepads]
	jmp inside_434d7
	.size SDL_HasGamepad, . - SDL_HasGamepad
.endif

// True for gamepad id 1.
.ifndef FROM_C_SDL_IsGamepad
	.section .text.SDL_IsGamepad,"ax",@progbits
	.globl SDL_IsGamepad
	.type SDL_IsGamepad,@function
SDL_IsGamepad:
	push rbp
	mov rbp, rsp
	cmp ecx, 1
	sete al
	pop rbp
	ret
	lea rax, [rip + SDL_GetGamepadNameForID]
	jmp inside_434d7
	lea rax, [rip + SDL_GetGamepadPlayerIndexForID]
	jmp inside_434d7
	.size SDL_IsGamepad, . - SDL_IsGamepad
.endif

// Returns Sony's vendor number for id 1.
.ifndef FROM_C_SDL_GetGamepadVendorForID
	.section .text.SDL_GetGamepadVendorForID,"ax",@progbits
	.globl SDL_GetGamepadVendorForID
	.type SDL_GetGamepadVendorForID,@function
SDL_GetGamepadVendorForID:
	push rbp
	mov rbp, rsp
	mov ax, 1356
	cmp ecx, 1
	je .L62d2d
	lea rax, [rip + aJoystickNotFou]
	mov qword ptr [rip + sdl_pointer_1ea6a0], rax
	xor eax, eax
.L62d2d:
	pop rbp
	ret
	int3
	.size SDL_GetGamepadVendorForID, . - SDL_GetGamepadVendorForID
.endif

// Returns the DualSense product number for id 1.
.ifndef FROM_C_SDL_GetGamepadProductForID
	.section .text.SDL_GetGamepadProductForID,"ax",@progbits
	.globl SDL_GetGamepadProductForID
	.type SDL_GetGamepadProductForID,@function
SDL_GetGamepadProductForID:
	push rbp
	mov rbp, rsp
	mov ax, 3302
	cmp ecx, 1
	je .L62d4d
	lea rax, [rip + aJoystickNotFou]
	mov qword ptr [rip + sdl_pointer_1ea6a0], rax
	xor eax, eax
.L62d4d:
	pop rbp
	ret
	int3
	lea rax, [rip + SDL_GetGamepadTypeForID]
	jmp inside_434d7
	lea rax, [rip + check_joystick_id_exists]
	jmp inside_434d7
	lea rax, [rip + SDL_OpenGamepad]
	jmp inside_434d7
	lea rax, [rip + SDL_GetGamepadFromPlayerIndex]
	jmp inside_434d7
	lea rax, [rip + SDL_GetGamepadJoystick]
	jmp inside_434d7
	lea rax, [rip + SDL_JoystickConnected]
	jmp inside_434d7
	lea rax, [rip + SDL_GetGamepadName]
	jmp inside_434d7
	lea rax, [rip + SDL_GetGamepadPlayerIndex]
	jmp inside_434d7
	.size SDL_GetGamepadProductForID, . - SDL_GetGamepadProductForID
.endif

// Returns Sony's vendor number for the one gamepad.
.ifndef FROM_C_SDL_GetGamepadVendor
	.section .text.SDL_GetGamepadVendor,"ax",@progbits
	.globl SDL_GetGamepadVendor
	.type SDL_GetGamepadVendor,@function
SDL_GetGamepadVendor:
	push rbp
	mov rbp, rsp
	lea rax, [rip + sdl_data_319c34]
	cmp rcx, rax
	je .L62dd2
	lea rax, [rip + aParameterGamep]
	mov qword ptr [rip + sdl_pointer_1ea6a0], rax
	xor eax, eax
	jmp .L62dd6
.L62dd2:
	mov ax, 1356
.L62dd6:
	pop rbp
	ret
	.size SDL_GetGamepadVendor, . - SDL_GetGamepadVendor
.endif

// Returns the DualSense product number for the one gamepad.
.ifndef FROM_C_SDL_GetGamepadProduct
	.section .text.SDL_GetGamepadProduct,"ax",@progbits
	.globl SDL_GetGamepadProduct
	.type SDL_GetGamepadProduct,@function
SDL_GetGamepadProduct:
	push rbp
	mov rbp, rsp
	lea rax, [rip + sdl_data_319c34]
	cmp rcx, rax
	je .L62dfa
	lea rax, [rip + aParameterGamep]
	mov qword ptr [rip + sdl_pointer_1ea6a0], rax
	xor eax, eax
	jmp .L62dfe
.L62dfa:
	mov ax, 3302
.L62dfe:
	pop rbp
	ret
	lea rax, [rip + SDL_GetGamepadID]
	jmp inside_434d7
	lea rax, [rip + SDL_GetGamepadType]
	jmp inside_434d7
	lea rax, [rip + check_gamepad_handle_call]
	jmp inside_434d7
	.size SDL_GetGamepadProduct, . - SDL_GetGamepadProduct
.endif

// True for the one gamepad handle.
.ifndef FROM_C_SDL_GamepadConnected
	.section .text.SDL_GamepadConnected,"ax",@progbits
	.globl SDL_GamepadConnected
	.type SDL_GamepadConnected,@function
SDL_GamepadConnected:
	push rbp
	mov rbp, rsp
	lea rax, [rip + sdl_data_319c34]
	cmp rcx, rax
	je .L62e42
	lea rdx, [rip + aParameterGamep]
	mov qword ptr [rip + sdl_pointer_1ea6a0], rdx
.L62e42:
	cmp rcx, rax
	sete al
	pop rbp
	ret
	.size SDL_GamepadConnected, . - SDL_GamepadConnected
.endif

// Tells whether the gamepad has the given button.
.ifndef FROM_C_SDL_GamepadHasButton
	.section .text.SDL_GamepadHasButton,"ax",@progbits
	.globl SDL_GamepadHasButton
	.type SDL_GamepadHasButton,@function
SDL_GamepadHasButton:
	push rbp
	mov rbp, rsp
	lea rax, [rip + sdl_data_319c34]
	cmp rcx, rax
	je .L62e6c
	lea rax, [rip + aParameterGamep]
	mov qword ptr [rip + sdl_pointer_1ea6a0], rax
	xor eax, eax
	jmp .L62e79
.L62e6c:
	mov al, 1
	cmp edx, 15
	jb .L62e79
	cmp edx, 20
	sete al
.L62e79:
	pop rbp
	ret
	int3
	lea rax, [rip + sdl_data_319c34]
	cmp rcx, rax
	.byte 0x74,0x11
	lea rax, [rip + aParameterGamep]
	mov qword ptr [rip + sdl_pointer_1ea6a0], rax
	xor eax, eax
	ret
	.size SDL_GamepadHasButton, . - SDL_GamepadHasButton
.endif

// Reads the pad and tells whether a button is pressed.
.ifndef FROM_C_SDL_GetGamepadButton
	.section .text.SDL_GetGamepadButton,"ax",@progbits
	.globl SDL_GetGamepadButton
	.type SDL_GetGamepadButton,@function
SDL_GetGamepadButton:
	push rbp
	mov rbp, rsp
	push r14
	push rsi
	push rdi
	push rbx
	sub rsp, 176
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
	cmp edx, 20
	ja .L62f1f
	lea r14, [rbp - 208]
	mov dword ptr [r14 + 8], 0
	mov qword ptr [r14], 0
	mov rdi, r14
	call export_fill_info_record
	mov eax, ebx
	lea rcx, [rip + sdl_data_19e430]
	movzx eax, word ptr [rcx + 2*rax]
	test dword ptr [r14], eax
	setne al
	jmp .L62f21
.L62f1f:
	xor eax, eax
.L62f21:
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
	add rsp, 176
	pop rbx
	pop rdi
	pop rsi
	pop r14
	pop rbp
	ret
	int3
	.size SDL_GetGamepadButton, . - SDL_GetGamepadButton
.endif

// True for axes 0 to 5.
.ifndef FROM_C_SDL_GamepadHasAxis
	.section .text.SDL_GamepadHasAxis,"ax",@progbits
	.globl SDL_GamepadHasAxis
	.type SDL_GamepadHasAxis,@function
SDL_GamepadHasAxis:
	push rbp
	mov rbp, rsp
	lea rax, [rip + sdl_data_319c34]
	cmp rcx, rax
	je .L62f8a
	lea r8, [rip + aParameterGamep]
	mov qword ptr [rip + sdl_pointer_1ea6a0], r8
.L62f8a:
	cmp rcx, rax
	sete cl
	cmp edx, 6
	setb al
	and al, cl
	pop rbp
	ret
	.size SDL_GamepadHasAxis, . - SDL_GamepadHasAxis
.endif

// Returns the value of a gamepad axis.
.ifndef FROM_C_SDL_GetGamepadAxis
	.section .text.SDL_GetGamepadAxis,"ax",@progbits
	.globl SDL_GetGamepadAxis
	.type SDL_GetGamepadAxis,@function
SDL_GetGamepadAxis:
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
	mov rdi, rcx
	mov esi, edx
	call read_gamepad_axis_value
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
	lea rax, [rip + SDL_GetNumJoystickAxes]
	jmp inside_434d7
	lea rax, [rip + SDL_GetNumJoystickButtons]
	jmp inside_434d7
	lea rax, [rip + SDL_GetNumJoystickHats]
	jmp inside_434d7
	.size SDL_GetGamepadAxis, . - SDL_GetGamepadAxis
.endif

// Returns an axis value, stretching the triggers to the joystick range.
.ifndef FROM_C_SDL_GetJoystickAxis
	.section .text.SDL_GetJoystickAxis,"ax",@progbits
	.globl SDL_GetJoystickAxis
	.type SDL_GetJoystickAxis,@function
SDL_GetJoystickAxis:
	push rbp
	mov rbp, rsp
	push r14
	push rsi
	push rdi
	push rbx
	sub rsp, 160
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
	mov r14, rcx
	mov rdi, rcx
	mov esi, edx
	call read_gamepad_axis_value
	cmp ebx, 4
	jl .L630e3
	lea rcx, [rip + sdl_data_319c34]
	cmp r14, rcx
	je .L630ce
	lea rcx, [rip + aParameterGamep]
	mov qword ptr [rip + sdl_pointer_1ea6a0], rcx
	jmp .L630e3
.L630ce:
	cmp ebx, 5
	ja .L630e3
	cmp ax, 1
	lea eax, [rax + rax]
	sbb ax, 0
	add eax, 4294934529
.L630e3:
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
	add rsp, 160
	pop rbx
	pop rdi
	pop rsi
	pop r14
	pop rbp
	ret
	int3
	lea rax, [rip + sdl_data_319c34]
	cmp rcx, rax
	.byte 0x74,0x11
	lea rax, [rip + aParameterGamep]
	mov qword ptr [rip + sdl_pointer_1ea6a0], rax
	xor eax, eax
	ret
	.size SDL_GetJoystickAxis, . - SDL_GetJoystickAxis
.endif

// Reads the pad and tells whether a joystick button is pressed.
.ifndef FROM_C_SDL_GetJoystickButton
	.section .text.SDL_GetJoystickButton,"ax",@progbits
	.globl SDL_GetJoystickButton
	.type SDL_GetJoystickButton,@function
SDL_GetJoystickButton:
	push rbp
	mov rbp, rsp
	push r14
	push rsi
	push rdi
	push rbx
	sub rsp, 176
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
	cmp edx, 11
	ja .L631d7
	mov eax, 20
	cmove ebx, eax
	lea r14, [rbp - 208]
	mov dword ptr [r14 + 8], 0
	mov qword ptr [r14], 0
	mov rdi, r14
	call export_fill_info_record
	lea rax, [rip + sdl_data_19e430]
	movzx eax, word ptr [rax + 2*rbx]
	test dword ptr [r14], eax
	setne al
	jmp .L631d9
.L631d7:
	xor eax, eax
.L631d9:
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
	add rsp, 176
	pop rbx
	pop rdi
	pop rsi
	pop r14
	pop rbp
	ret
	int3
	lea rax, [rip + sdl_data_319c34]
	cmp rcx, rax
	je .L63240
	lea rax, [rip + aParameterGamep]
	mov qword ptr [rip + sdl_pointer_1ea6a0], rax
	jmp .L63244
.L63240:
	test edx, edx
	.byte 0x74,0x18
.L63244:
	xor eax, eax
	.size SDL_GetJoystickButton, . - SDL_GetJoystickButton
.endif

// Rearranges the direction bits into SDL hat bits.
.ifndef FROM_C_combine_hat_direction_bits
	.section .text.combine_hat_direction_bits,"ax",@progbits
	.globl combine_hat_direction_bits
	.type combine_hat_direction_bits,@function
combine_hat_direction_bits:
	mov ecx, eax
	and ecx, 1
	mov edx, eax
	shr edx, 2
	and edx, 2
	or edx, ecx
	and eax, 6
	lea eax, [rdx + 2*rax]
	ret
	.size combine_hat_direction_bits, . - combine_hat_direction_bits
.endif

// Reads the pad and returns the direction pad as a hat value.
.ifndef FROM_C_SDL_GetJoystickHat
	.section .text.SDL_GetJoystickHat,"ax",@progbits
	.globl SDL_GetJoystickHat
	.type SDL_GetJoystickHat,@function
SDL_GetJoystickHat:
	push rbp
	mov rbp, rsp
	push rsi
	push rdi
	push rbx
	sub rsp, 184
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
	lea rbx, [rbp - 208]
	mov dword ptr [rbx + 8], 0
	mov qword ptr [rbx], 0
	mov rdi, rbx
	call export_fill_info_record
	movzx eax, word ptr [rbx]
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
	add rsp, 184
	pop rbx
	pop rdi
	pop rsi
	pop rbp
	jmp combine_hat_direction_bits
	lea rax, [rip + report_unsupported_sdl_operation]
	jmp inside_434d7
	.size SDL_GetJoystickHat, . - SDL_GetJoystickHat
.endif

// Unsure: returns the address of a fixed SDL data block.
.ifndef FROM_C_get_static_sdl_state_array
	.section .text.get_static_sdl_state_array,"ax",@progbits
	.globl get_static_sdl_state_array
	.type get_static_sdl_state_array,@function
get_static_sdl_state_array:
	push rbp
	mov rbp, rsp
	mov eax, 3002000
	pop rbp
	ret
	.size get_static_sdl_state_array, . - get_static_sdl_state_array
.endif

// Returns the current error text.
.ifndef FROM_C_SDL_GetError
	.section .text.SDL_GetError,"ax",@progbits
	.globl SDL_GetError
	.type SDL_GetError,@function
SDL_GetError:
	push rbp
	mov rbp, rsp
	mov rax, qword ptr [rip + sdl_pointer_1ea6a0]
	pop rbp
	ret
	.size SDL_GetError, . - SDL_GetError
.endif

// Returns which of the supported subsystems are started.
.ifndef FROM_C_SDL_WasInit
	.section .text.SDL_WasInit,"ax",@progbits
	.globl SDL_WasInit
	.type SDL_WasInit,@function
SDL_WasInit:
	push rbp
	mov rbp, rsp
	mov ecx, 25088
	mov eax, edi
	and eax, ecx
	test edi, edi
	cmove eax, ecx
	pop rbp
	ret
	.size SDL_WasInit, . - SDL_WasInit
.endif

// Does nothing.
.ifndef FROM_C_ignore_sdl_call
	.section .text.ignore_sdl_call,"ax",@progbits
	.globl ignore_sdl_call
	.type ignore_sdl_call,@function
ignore_sdl_call:
	push rbp
	mov rbp, rsp
	pop rbp
	ret
	.size ignore_sdl_call, . - ignore_sdl_call
.endif

// Returns a list holding gamepad id 1.
.ifndef FROM_C_SDL_GetGamepads
	.section .text.SDL_GetGamepads,"ax",@progbits
	.globl SDL_GetGamepads
	.type SDL_GetGamepads,@function
SDL_GetGamepads:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	mov edi, 8
	call malloc_a8935
	test rbx, rbx
	je .L63372
	xor ecx, ecx
	test rax, rax
	setne cl
	mov dword ptr [rbx], ecx
.L63372:
	test rax, rax
	je .L6337e
	mov qword ptr [rax], 1
.L6337e:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size SDL_GetGamepads, . - SDL_GetGamepads
.endif

// Returns the DualSense name for id 1.
.ifndef FROM_C_SDL_GetGamepadNameForID
	.section .text.SDL_GetGamepadNameForID,"ax",@progbits
	.globl SDL_GetGamepadNameForID
	.type SDL_GetGamepadNameForID,@function
SDL_GetGamepadNameForID:
	push rbp
	mov rbp, rsp
	cmp edi, 1
	jne .L63397
	lea rax, [rip + aDualsenseWirel]
	jmp .L633a7
.L63397:
	lea rax, [rip + aJoystickNotFou]
	mov qword ptr [rip + sdl_pointer_1ea6a0], rax
	xor eax, eax
.L633a7:
	pop rbp
	ret
	.size SDL_GetGamepadNameForID, . - SDL_GetGamepadNameForID
.endif

// Returns player 0 for id 1, else -1.
.ifndef FROM_C_SDL_GetGamepadPlayerIndexForID
	.section .text.SDL_GetGamepadPlayerIndexForID,"ax",@progbits
	.globl SDL_GetGamepadPlayerIndexForID
	.type SDL_GetGamepadPlayerIndexForID,@function
SDL_GetGamepadPlayerIndexForID:
	push rbp
	mov rbp, rsp
	cmp edi, 1
	je .L633c0
	lea rax, [rip + aJoystickNotFou]
	mov qword ptr [rip + sdl_pointer_1ea6a0], rax
.L633c0:
	xor eax, eax
	cmp edi, 1
	setne al
	neg eax
	pop rbp
	ret
	.size SDL_GetGamepadPlayerIndexForID, . - SDL_GetGamepadPlayerIndexForID
.endif

// Returns the PS5 gamepad type for id 1.
.ifndef FROM_C_SDL_GetGamepadTypeForID
	.section .text.SDL_GetGamepadTypeForID,"ax",@progbits
	.globl SDL_GetGamepadTypeForID
	.type SDL_GetGamepadTypeForID,@function
SDL_GetGamepadTypeForID:
	push rbp
	mov rbp, rsp
	mov eax, 6
	cmp edi, 1
	je .L633ea
	lea rax, [rip + aJoystickNotFou]
	mov qword ptr [rip + sdl_pointer_1ea6a0], rax
	xor eax, eax
.L633ea:
	pop rbp
	ret
	.size SDL_GetGamepadTypeForID, . - SDL_GetGamepadTypeForID
.endif

// True for id 1, else sets an error.
.ifndef FROM_C_check_joystick_id_exists
	.section .text.check_joystick_id_exists,"ax",@progbits
	.globl check_joystick_id_exists
	.type check_joystick_id_exists,@function
check_joystick_id_exists:
	push rbp
	mov rbp, rsp
	cmp edi, 1
	je .L63403
	lea rax, [rip + aJoystickNotFou]
	mov qword ptr [rip + sdl_pointer_1ea6a0], rax
.L63403:
	xor eax, eax
	cmp edi, 1
	sete al
	pop rbp
	ret
	.size check_joystick_id_exists, . - check_joystick_id_exists
.endif

// Returns the gamepad handle for id 1.
.ifndef FROM_C_SDL_OpenGamepad
	.section .text.SDL_OpenGamepad,"ax",@progbits
	.globl SDL_OpenGamepad
	.type SDL_OpenGamepad,@function
SDL_OpenGamepad:
	push rbp
	mov rbp, rsp
	cmp edi, 1
	jne .L6341f
	lea rax, [rip + sdl_data_319c34]
	jmp .L6342f
.L6341f:
	lea rax, [rip + aJoystickNotFou]
	mov qword ptr [rip + sdl_pointer_1ea6a0], rax
	xor eax, eax
.L6342f:
	pop rbp
	ret
	.size SDL_OpenGamepad, . - SDL_OpenGamepad
.endif

// Returns the gamepad handle for player 0.
.ifndef FROM_C_SDL_GetGamepadFromPlayerIndex
	.section .text.SDL_GetGamepadFromPlayerIndex,"ax",@progbits
	.globl SDL_GetGamepadFromPlayerIndex
	.type SDL_GetGamepadFromPlayerIndex,@function
SDL_GetGamepadFromPlayerIndex:
	push rbp
	mov rbp, rsp
	test edi, edi
	je .L6344b
	lea rax, [rip + aJoystickNotFou]
	mov qword ptr [rip + sdl_pointer_1ea6a0], rax
	xor eax, eax
	jmp .L63452
.L6344b:
	lea rax, [rip + sdl_data_319c34]
.L63452:
	pop rbp
	ret
	.size SDL_GetGamepadFromPlayerIndex, . - SDL_GetGamepadFromPlayerIndex
.endif

// Returns the same handle for the valid gamepad.
.ifndef FROM_C_SDL_GetGamepadJoystick
	.section .text.SDL_GetGamepadJoystick,"ax",@progbits
	.globl SDL_GetGamepadJoystick
	.type SDL_GetGamepadJoystick,@function
SDL_GetGamepadJoystick:
	push rbp
	mov rbp, rsp
	lea rax, [rip + sdl_data_319c34]
	cmp rdi, rax
	je .L63474
	lea rax, [rip + aParameterGamep]
	mov qword ptr [rip + sdl_pointer_1ea6a0], rax
	xor eax, eax
.L63474:
	pop rbp
	ret
	.size SDL_GetGamepadJoystick, . - SDL_GetGamepadJoystick
.endif

// True for the valid gamepad handle.
.ifndef FROM_C_SDL_JoystickConnected
	.section .text.SDL_JoystickConnected,"ax",@progbits
	.globl SDL_JoystickConnected
	.type SDL_JoystickConnected,@function
SDL_JoystickConnected:
	push rbp
	mov rbp, rsp
	lea rcx, [rip + sdl_data_319c34]
	cmp rdi, rcx
	je .L63494
	lea rax, [rip + aParameterGamep]
	mov qword ptr [rip + sdl_pointer_1ea6a0], rax
.L63494:
	xor eax, eax
	cmp rdi, rcx
	sete al
	pop rbp
	ret
	.size SDL_JoystickConnected, . - SDL_JoystickConnected
.endif

// Returns the DualSense name for the valid handle.
.ifndef FROM_C_SDL_GetGamepadName
	.section .text.SDL_GetGamepadName,"ax",@progbits
	.globl SDL_GetGamepadName
	.type SDL_GetGamepadName,@function
SDL_GetGamepadName:
	push rbp
	mov rbp, rsp
	lea rax, [rip + sdl_data_319c34]
	cmp rdi, rax
	je .L634c0
	lea rax, [rip + aParameterGamep]
	mov qword ptr [rip + sdl_pointer_1ea6a0], rax
	xor eax, eax
	jmp .L634c7
.L634c0:
	lea rax, [rip + aDualsenseWirel]
.L634c7:
	pop rbp
	ret
	.size SDL_GetGamepadName, . - SDL_GetGamepadName
.endif

// Returns player 0 for the valid handle, else -1.
.ifndef FROM_C_SDL_GetGamepadPlayerIndex
	.section .text.SDL_GetGamepadPlayerIndex,"ax",@progbits
	.globl SDL_GetGamepadPlayerIndex
	.type SDL_GetGamepadPlayerIndex,@function
SDL_GetGamepadPlayerIndex:
	push rbp
	mov rbp, rsp
	lea rcx, [rip + sdl_data_319c34]
	cmp rdi, rcx
	je .L634e7
	lea rax, [rip + aParameterGamep]
	mov qword ptr [rip + sdl_pointer_1ea6a0], rax
.L634e7:
	xor eax, eax
	cmp rdi, rcx
	setne al
	neg eax
	pop rbp
	ret
	.size SDL_GetGamepadPlayerIndex, . - SDL_GetGamepadPlayerIndex
.endif

// Returns id 1 for the valid handle.
.ifndef FROM_C_SDL_GetGamepadID
	.section .text.SDL_GetGamepadID,"ax",@progbits
	.globl SDL_GetGamepadID
	.type SDL_GetGamepadID,@function
SDL_GetGamepadID:
	push rbp
	mov rbp, rsp
	lea rax, [rip + sdl_data_319c34]
	cmp rdi, rax
	je .L63518
	lea rax, [rip + aParameterGamep]
	mov qword ptr [rip + sdl_pointer_1ea6a0], rax
	mov eax, 4294967295
	jmp .L6351d
.L63518:
	mov eax, 1
.L6351d:
	pop rbp
	ret
	.size SDL_GetGamepadID, . - SDL_GetGamepadID
.endif

// Returns the PS5 type for the valid handle.
.ifndef FROM_C_SDL_GetGamepadType
	.section .text.SDL_GetGamepadType,"ax",@progbits
	.globl SDL_GetGamepadType
	.type SDL_GetGamepadType,@function
SDL_GetGamepadType:
	push rbp
	mov rbp, rsp
	lea rax, [rip + sdl_data_319c34]
	cmp rdi, rax
	je .L63541
	lea rax, [rip + aParameterGamep]
	mov qword ptr [rip + sdl_pointer_1ea6a0], rax
	xor eax, eax
	jmp .L63546
.L63541:
	mov eax, 6
.L63546:
	pop rbp
	ret
	.size SDL_GetGamepadType, . - SDL_GetGamepadType
.endif

// Returns true for the valid handle, else sets an error.
.ifndef FROM_C_check_gamepad_handle_call
	.section .text.check_gamepad_handle_call,"ax",@progbits
	.globl check_gamepad_handle_call
	.type check_gamepad_handle_call,@function
check_gamepad_handle_call:
	push rbp
	mov rbp, rsp
	lea rcx, [rip + sdl_data_319c34]
	cmp rdi, rcx
	je .L63566
	lea rax, [rip + aParameterGamep]
	mov qword ptr [rip + sdl_pointer_1ea6a0], rax
.L63566:
	xor eax, eax
	cmp rdi, rcx
	sete al
	pop rbp
	ret
	.size check_gamepad_handle_call, . - check_gamepad_handle_call
.endif

// Reads the pad and returns a stick or trigger value.
.ifndef FROM_C_read_gamepad_axis_value
	.section .text.read_gamepad_axis_value,"ax",@progbits
	.globl read_gamepad_axis_value
	.type read_gamepad_axis_value,@function
read_gamepad_axis_value:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 16
	lea rax, [rip + sdl_data_319c34]
	cmp rdi, rax
	je .L63597
	lea rax, [rip + aParameterGamep]
	mov qword ptr [rip + sdl_pointer_1ea6a0], rax
	jmp .L6359e
.L63597:
	mov ebx, esi
	cmp esi, 5
	jbe .L635ab
.L6359e:
	xor ebx, ebx
.L635a0:
	mov eax, ebx
	add rsp, 16
	pop rbx
	pop r14
	pop rbp
	ret
.L635ab:
	lea r14, [rbp - 32]
	mov dword ptr [r14 + 8], 0
	mov qword ptr [r14], 0
	mov rdi, r14
	call export_fill_info_record
	mov rax, qword ptr [r14]
	mov ecx, dword ptr [r14 + 8]
	mov qword ptr [r14], rax
	mov dword ptr [r14 + 8], ecx
	cmp ebx, 4
	jb .L635fc
	setne cl
	shl cl, 3
	or cl, 16
	shr rax, cl
	movzx eax, al
	mov ecx, eax
	shl ecx, 15
	sub ecx, eax
	imul rbx, rcx, 16843010
	shr rbx, 32
	jmp .L635a0
.L635fc:
	mov eax, ebx
	and ebx, 1
	neg ebx
	xor bx, word ptr [rbp + 2*rax - 28]
	jmp .L635a0
	.size read_gamepad_axis_value, . - read_gamepad_axis_value
.endif

// Returns 6 for the valid handle.
.ifndef FROM_C_SDL_GetNumJoystickAxes
	.section .text.SDL_GetNumJoystickAxes,"ax",@progbits
	.globl SDL_GetNumJoystickAxes
	.type SDL_GetNumJoystickAxes,@function
SDL_GetNumJoystickAxes:
	push rbp
	mov rbp, rsp
	lea rax, [rip + sdl_data_319c34]
	cmp rdi, rax
	je .L6362f
	lea rax, [rip + aParameterGamep]
	mov qword ptr [rip + sdl_pointer_1ea6a0], rax
	mov eax, 4294967295
	jmp .L63634
.L6362f:
	mov eax, 6
.L63634:
	pop rbp
	ret
	.size SDL_GetNumJoystickAxes, . - SDL_GetNumJoystickAxes
.endif

// Returns 12 for the valid handle.
.ifndef FROM_C_SDL_GetNumJoystickButtons
	.section .text.SDL_GetNumJoystickButtons,"ax",@progbits
	.globl SDL_GetNumJoystickButtons
	.type SDL_GetNumJoystickButtons,@function
SDL_GetNumJoystickButtons:
	push rbp
	mov rbp, rsp
	lea rax, [rip + sdl_data_319c34]
	cmp rdi, rax
	je .L6365b
	lea rax, [rip + aParameterGamep]
	mov qword ptr [rip + sdl_pointer_1ea6a0], rax
	mov eax, 4294967295
	jmp .L63660
.L6365b:
	mov eax, 12
.L63660:
	pop rbp
	ret
	.size SDL_GetNumJoystickButtons, . - SDL_GetNumJoystickButtons
.endif

// Returns 1 for the valid handle.
.ifndef FROM_C_SDL_GetNumJoystickHats
	.section .text.SDL_GetNumJoystickHats,"ax",@progbits
	.globl SDL_GetNumJoystickHats
	.type SDL_GetNumJoystickHats,@function
SDL_GetNumJoystickHats:
	push rbp
	mov rbp, rsp
	lea rax, [rip + sdl_data_319c34]
	cmp rdi, rax
	je .L63687
	lea rax, [rip + aParameterGamep]
	mov qword ptr [rip + sdl_pointer_1ea6a0], rax
	mov eax, 4294967295
	jmp .L6368c
.L63687:
	mov eax, 1
.L6368c:
	pop rbp
	ret
	.size SDL_GetNumJoystickHats, . - SDL_GetNumJoystickHats
.endif

// Sets the not supported error and returns zero.
.ifndef FROM_C_report_unsupported_sdl_operation
	.section .text.report_unsupported_sdl_operation,"ax",@progbits
	.globl report_unsupported_sdl_operation
	.type report_unsupported_sdl_operation,@function
report_unsupported_sdl_operation:
	push rbp
	mov rbp, rsp
	lea rax, [rip + aThatOperationI]
	mov qword ptr [rip + sdl_pointer_1ea6a0], rax
	xor eax, eax
	pop rbp
	ret
	.size report_unsupported_sdl_operation, . - report_unsupported_sdl_operation
.endif
