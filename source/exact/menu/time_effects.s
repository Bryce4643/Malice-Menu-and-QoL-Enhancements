// The exact code of menu/time_effects.c, function by function. Assembled, it is byte for byte what the original has.
	.include "menu/names.inc"
	.intel_syntax noprefix

// Unsure: returns a game value clamped, keeping a saved default.
.ifndef FROM_C_get_clamped_day_length
	.section .text.get_clamped_day_length,"ax",@progbits
	.globl get_clamped_day_length
	.type get_clamped_day_length,@function
get_clamped_day_length:
	mov ecx, dword ptr [GAME_E7BE220]
	mov eax, 33333
	lea edx, [rcx - 100001]
	cmp edx, 4294871295
	jae .L10713c
.L10713b:
	ret
.L10713c:
	cmp ecx, 33332
	ja .L10715b
	mov edx, dword ptr [rip + day_length_setting]
	mov eax, ecx
	cmp edx, ecx
	jbe .L10713b
	mov eax, 33333
	cmp edx, eax
	cmovb eax, edx
	ret
.L10715b:
	mov eax, ecx
	ret
	.size get_clamped_day_length, . - get_clamped_day_length
.endif

// Computes the shared time of day from a start time and rate.
.ifndef FROM_C_get_synced_clock_minutes
	.section .text.get_synced_clock_minutes,"ax",@progbits
	.globl get_synced_clock_minutes
	.type get_synced_clock_minutes,@function
get_synced_clock_minutes:
	mov rax, qword ptr [rip + online_sync_data]
	cmp byte ptr [rax + 32], 0
	je .L130eb1
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	sub rdi, qword ptr [rax + 8]
	movzx ecx, word ptr [rax]
	mov rbx, rsi
	vcvtsi2sd xmm0, xmm15, ecx
	vmovq xmm1, rdi
.if GAME_VERSION == 1002
	.byte 0xc5,0xf1,0x62,0x0d,0xef,0x01,0x11,0x00
.else
	.byte 0xc5,0xf1,0x62,0x0d,0x26,0x04,0x11,0x00
.endif
	vsubpd xmm1, xmm1, xmmword ptr [rip + block_240b70]
	vhaddpd xmm1, xmm1, xmm1
	vdivsd xmm1, xmm1, qword ptr [rip + long_244208]
	vdivsd xmm1, xmm1, qword ptr [rax + 24]
	vaddsd xmm0, xmm1, xmm0
	call wrap_minutes_of_day
	vmovsd qword ptr [rbx], xmm0
	push 1
	pop rax
	add rsp, 8
	pop rbx
	pop rbp
	ret
.L130eb1:
	xor eax, eax
	ret
	.size get_synced_clock_minutes, . - get_synced_clock_minutes
.endif

// Wraps a value into 0 to 1440 minutes.
.ifndef FROM_C_wrap_minutes_of_day
	.section .text.wrap_minutes_of_day,"ax",@progbits
	.globl wrap_minutes_of_day
	.type wrap_minutes_of_day,@function
wrap_minutes_of_day:
	vmovsd xmm1, qword ptr [rip + time_effects_long_244648]
	vdivsd xmm2, xmm0, xmm1
	vcvttsd2si rax, xmm2
	vcvtsi2sd xmm2, xmm15, rax
.if GAME_VERSION == 1002
	.byte 0xc4,0xe2,0xf9,0x99,0x15,0xc5,0x18,0x11,0x00
.else
	.byte 0xc4,0xe2,0xf9,0x99,0x15,0xfc,0x1a,0x11,0x00
.endif
	vaddsd xmm0, xmm2, xmm1
	vxorpd xmm1, xmm1, xmm1
	vcmpltsd xmm1, xmm2, xmm1
	vblendvpd xmm0, xmm2, xmm0, xmm1
	ret
	.size wrap_minutes_of_day, . - wrap_minutes_of_day
.endif

// Sets the in-game hour, minute and second.
.ifndef FROM_C_set_game_clock
	.section .text.set_game_clock,"ax",@progbits
	.globl set_game_clock
	.type set_game_clock,@function
set_game_clock:
	cmp byte ptr [rip + is_game_clock_overridden], 0
	je .L1547c6
	ret
.L1547c6:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 72
	mov ebx, edx
	mov r14d, esi
	mov r15d, edi
	push 1
	pop rdi
	call take_button_press
	test eax, eax
	jne .L154820
	movsxd rax, r15d
	lea rsi, [rbp - 96]
	movsxd rdx, r14d
	movsxd rcx, ebx
	vxorps xmm0, xmm0, xmm0
	mov qword ptr [rsi], rax
	mov qword ptr [rsi + 8], rdx
	mov qword ptr [rsi + 16], rcx
	and qword ptr [rsi + 24], 0
	lea rcx, [rbp - 64]
	vmovups ymmword ptr [rcx], ymm0
	push 4
	pop rdx
	mov edi, NATIVE_SET_CLOCK_TIME
	vzeroupper
	call call_native_guarded
.L154820:
	add rsp, 72
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size set_game_clock, . - set_game_clock
.endif

// Adds seconds to the in-game clock.
.ifndef FROM_C_add_game_clock_time
	.section .text.add_game_clock_time,"ax",@progbits
	.globl add_game_clock_time
	.type add_game_clock_time,@function
add_game_clock_time:
	push rbp
	mov rbp, rsp
	sub rsp, 32
	mov ecx, 3600
	mov eax, edi
	xor edx, edx
	lea rsi, [rbp - 32]
	div ecx
	mov qword ptr [rsi], rax
	push 60
	pop r8
	mov eax, edi
	xor edx, edx
	div r8d
	mov ecx, edx
	xor edx, edx
	div r8d
	mov qword ptr [rsi + 8], rdx
	mov qword ptr [rsi + 16], rcx
	push 3
	pop rdx
	mov edi, NATIVE_ADD_TO_CLOCK_TIME
	call call_native_no_result_buffer
	add rsp, 32
	pop rbp
	ret
	.size add_game_clock_time, . - add_game_clock_time
.endif

// Sets the time scale for the dive and restores it afterwards.
.ifndef FROM_C_set_dive_slow_motion
	.section .text.set_dive_slow_motion,"ax",@progbits
	.globl set_dive_slow_motion
	.type set_dive_slow_motion,@function
set_dive_slow_motion:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	test edi, edi
	je .L1865a6
	mov ebx, edi
	push 8
	pop rdi
	call take_button_press
	xor ecx, ecx
	test eax, eax
	cmove ecx, ebx
	cmp ecx, dword ptr [rip + dive_time_scale_divisor]
	jne .L1865b1
	test ecx, ecx
	je .L186602
	mov eax, dword ptr [rip + menu_frame_counter]
	push 30
	pop rcx
	xor edx, edx
	div ecx
	test edx, edx
	je .L1865b5
	jmp .L186602
.L1865a6:
	cmp dword ptr [rip + dive_time_scale_divisor], 0
	jne .L1865c7
	jmp .L186602
.L1865b1:
	test ecx, ecx
	je .L1865c7
.L1865b5:
	vmovss xmm1, dword ptr [rip + int_23fd10]
	vcvtsi2ss xmm0, xmm15, ebx
	vdivss xmm0, xmm1, xmm0
	jmp .L1865de
.L1865c7:
	mov eax, dword ptr [rip + slow_motion_level]
	lea rcx, [rip + data_240c30]
	xor ebx, ebx
	and eax, 3
	vmovss xmm0, dword ptr [rcx + 4*rax]
.L1865de:
	and qword ptr [rsp], 0
	vmovd edx, xmm0
	push 1
	pop rsi
	mov edi, NATIVE_SET_TIME_SCALE
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call call_native_with_arguments
	mov dword ptr [rip + dive_time_scale_divisor], ebx
.L186602:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size set_dive_slow_motion, . - set_dive_slow_motion
.endif

// Clears the remembered time scale when something else has changed the game's value.
.ifndef FROM_C_forget_forced_time_scale
	.section .text.forget_forced_time_scale,"ax",@progbits
	.globl forget_forced_time_scale
	.type forget_forced_time_scale,@function
forget_forced_time_scale:
	vmovss xmm1, dword ptr [rip + forced_time_scale]
	vxorps xmm0, xmm0, xmm0
	vucomiss xmm1, xmm0
	jne .L198c1f
	jnp .L198ca5
.L198c1f:
	push rbp
	mov rbp, rsp
	vmovss xmm0, dword ptr [GAME_AFAB484]
	vucomiss xmm0, xmm1
	jne .L198c9d
	jp .L198c9d
	mov eax, dword ptr [rip + dive_time_scale_divisor]
	test eax, eax
	je .L198c56
	vmovss xmm2, dword ptr [rip + int_23fd10]
	vcvtsi2ss xmm1, xmm15, eax
	vdivss xmm1, xmm2, xmm1
	vucomiss xmm1, xmm0
	jne .L198c56
	jnp .L198c9d
.L198c56:
	mov eax, dword ptr [rip + data_2eaa6c]
	test eax, eax
	je .L198c77
	mov eax, eax
	vcvtsi2ss xmm1, xmm15, rax
	vmulss xmm1, xmm1, dword ptr [rip + int_2403c8]
	vucomiss xmm1, xmm0
	jne .L198c77
	jnp .L198c9d
.L198c77:
	vmovss xmm0, dword ptr [rip + int_23fd10]
	call set_rain_level
	test eax, eax
	je .L198ca4
	vmovss xmm0, dword ptr [GAME_AFAB484]
	vucomiss xmm0, dword ptr [rip + forced_time_scale]
	jne .L198c9d
	jnp .L198ca4
.L198c9d:
	and dword ptr [rip + forced_time_scale], 0
.L198ca4:
	pop rbp
.L198ca5:
	ret
	.size forget_forced_time_scale, . - forget_forced_time_scale
.endif
