// The exact code of loader/luau_plugins.c, function by function. Assembled, it is byte for byte what the original has.
	.include "loader/names.inc"
	.intel_syntax noprefix

// Unsure: returns the address of a static plugin data block.
.ifndef FROM_C_get_plugin_marker_table
	.section .text.get_plugin_marker_table,"ax",@progbits
	.globl get_plugin_marker_table
	.type get_plugin_marker_table,@function
get_plugin_marker_table:
	lea rax, [rip + luau_plugins_data_52f93b8]
	ret
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size get_plugin_marker_table, . - get_plugin_marker_table
.endif

// Returns a new nonzero handle not used by any of the 48 marker entries.
.ifndef FROM_C_next_free_marker_id
	.section .text.next_free_marker_id,"ax",@progbits
	.globl next_free_marker_id
	.type next_free_marker_id,@function
next_free_marker_id:
	mov eax, dword ptr [rip + luau_plugins_int_52fb9c8]
	lea rcx, [rip + plugin_runtime_table]
	jmp .Le00d9
	nop
.Le00d0:
	cmp rdx, 9600
	je .Le0128
.Le00d9:
	lea edx, [rax + 1]
	cmp edx, 1
	adc eax, 1
	xor edx, edx
	jmp .Le0100
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Le00f0:
	add rdx, 200
	cmp rdx, 9600
	je .Le0128
.Le0100:
	cmp qword ptr [rdx + rcx + 803280], 0
	je .Le00f0
	cmp dword ptr [rdx + rcx + 803096], eax
	je .Le00d0
	cmp dword ptr [rdx + rcx + 803100], eax
	je .Le00d0
	cmp dword ptr [rdx + rcx + 803192], eax
	jne .Le00f0
	jmp .Le00d0
.Le0128:
	mov dword ptr [rip + luau_plugins_int_52fb9c8], eax
	ret
	int3
	.size next_free_marker_id, . - next_free_marker_id
.endif

// Returns a new request number unless some plugin still has one pending.
.ifndef FROM_C_next_plugin_request_id
	.section .text.next_plugin_request_id,"ax",@progbits
	.globl next_plugin_request_id
	.type next_plugin_request_id,@function
next_plugin_request_id:
	mov ecx, dword ptr [rip + loaded_plugin_count]
	test rcx, rcx
	je .Le0169
	xor eax, eax
	lea rdx, [rip + plugin_runtime_table]
	xor esi, esi
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Le0150:
	mov rdi, qword ptr [rdx + 8*rsi + 802048]
	cmp dword ptr [rdi + 476], 0
	jne .Le017e
	inc rsi
	cmp rcx, rsi
	jne .Le0150
.Le0169:
	mov eax, dword ptr [rip + plugin_request_serial]
	lea ecx, [rax + 1]
	cmp ecx, 1
	adc eax, 1
	mov dword ptr [rip + plugin_request_serial], eax
.Le017e:
	ret
	int3
	.size next_plugin_request_id, . - next_plugin_request_id
.endif

// Tells whether any plugin holds the given effect slot.
.ifndef FROM_C_is_effect_slot_held
	.section .text.is_effect_slot_held,"ax",@progbits
	.globl is_effect_slot_held
	.type is_effect_slot_held,@function
is_effect_slot_held:
	mov eax, 1
	cmp edi, 6
	ja .Le01cd
	mov ecx, dword ptr [rip + loaded_plugin_count]
	test rcx, rcx
	je .Le01cb
	mov edx, edi
	xor esi, esi
	lea rdi, [rip + plugin_runtime_table]
	shl rdx, 4
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Le01b0:
	mov r8, qword ptr [rdi + 8*rsi + 802048]
	cmp dword ptr [r8 + rdx + 24748], 0
	jne .Le01cd
	inc rsi
	cmp rcx, rsi
	jne .Le01b0
.Le01cb:
	xor eax, eax
.Le01cd:
	ret
	int3
	int3
	.size is_effect_slot_held, . - is_effect_slot_held
.endif

// Keeps a plugin's last message and logs it at a limited rate.
.ifndef FROM_C_log_plugin_message
	.section .text.log_plugin_message,"ax",@progbits
	.globl log_plugin_message
	.type log_plugin_message,@function
log_plugin_message:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 184
	cmp dword ptr [rdi + 512], 0
	mov rcx, rsi
	mov rbx, rdi
	jne .Le0257
	mov rax, qword ptr [rbx + 416]
	cmp rax, qword ptr [rbx + 424]
	jb .Le0305
.Le0257:
	lea r14, [rbx + 64]
	lea rdx, [rip + aS]
	mov esi, 80
	xor eax, eax
	mov rdi, r14
	call qword ptr [rip + snprintf_ptr]
	movzx eax, byte ptr [rbx + 64]
	test al, al
	je .Le02bb
	mov r13, qword ptr [rip + memchr_ptr]
	lea r12, [rbx + 65]
	lea r15, [rip + luau_plugins_text_a966ea]
	jmp .Le02a2
	.byte 0x66,0x90
.Le0290:
	mov byte ptr [r12 - 1], 32
.Le0296:
	movzx eax, byte ptr [r12]
	inc r12
	test al, al
	je .Le02bb
.Le02a2:
	cmp al, 32
	jb .Le0290
	movsx esi, al
	mov edx, 5
	mov rdi, r15
	call r13
	test rax, rax
	jne .Le0290
	jmp .Le0296
.Le02bb:
	mov rax, qword ptr [rbx + 416]
	cmp rax, qword ptr [rbx + 424]
	jb .Le0305
	add rax, 250
	lea r15, [rbp - 224]
	lea rdx, [rip + aLua4uSS]
	mov esi, 180
	mov rcx, rbx
	mov r8, r14
	mov qword ptr [rbx + 424], rax
	mov rdi, r15
	xor eax, eax
	call qword ptr [rip + snprintf_ptr]
	mov rdi, r15
	call qword ptr [rip + plugin_log_function]
.Le0305:
	add rsp, 184
	pop rbx
	pop r12
	pop r13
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
	.size log_plugin_message, . - log_plugin_message
.endif

// Stores a cleaned plugin message for on screen display at a limited rate.
.ifndef FROM_C_show_plugin_toast
	.section .text.show_plugin_toast,"ax",@progbits
	.globl show_plugin_toast
	.type show_plugin_toast,@function
show_plugin_toast:
	mov rax, qword ptr [rdi + 416]
	cmp rax, qword ptr [rip + luau_plugins_long_52fb9b8]
	jb .Le03d3
	cmp byte ptr [rip + has_plugin_toast_been_muted], 0
	jne .Le03d3
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	add rax, 500
	mov rcx, rsi
	lea rdx, [rip + aS]
	mov esi, 96
	mov qword ptr [rip + luau_plugins_long_52fb9b8], rax
	mov qword ptr [rip + plugin_toast_owner], rdi
	lea rdi, [rip + has_plugin_toast_been_muted]
	xor eax, eax
	call qword ptr [rip + snprintf_ptr]
	movzx eax, byte ptr [rip + has_plugin_toast_been_muted]
	test al, al
	je .Le03c9
	mov r15, qword ptr [rip + memchr_ptr]
	lea r14, [rip + luau_plugins_data_52fb951]
	lea rbx, [rip + luau_plugins_text_a966ea]
	jmp .Le03b0
	nop
.Le03a0:
	mov byte ptr [r14 - 1], 32
.Le03a5:
	movzx eax, byte ptr [r14]
	inc r14
	test al, al
	je .Le03c9
.Le03b0:
	cmp al, 32
	jb .Le03a0
	movsx esi, al
	mov edx, 5
	mov rdi, rbx
	call r15
	test rax, rax
	jne .Le03a0
	jmp .Le03a5
.Le03c9:
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
.Le03d3:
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
	.size show_plugin_toast, . - show_plugin_toast
.endif

// Starts the plugin thread once and hands it the latest game state.
.ifndef FROM_C_publish_snapshot_to_plugins
	.section .text.publish_snapshot_to_plugins,"ax",@progbits
	.globl publish_snapshot_to_plugins
	.type publish_snapshot_to_plugins,@function
publish_snapshot_to_plugins:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 16
	cmp dword ptr [rip + is_plugin_thread_started], 0
	je .Le0447
.Le03f8:
	mov ecx, dword ptr [rip + plugin_output_state]
	mov eax, 4294967280
	test ecx, ecx
	jne .Le04bb
	vmovups ymm0, ymmword ptr [rdi]
	vmovups ymm1, ymmword ptr [rdi + 32]
	lea rdi, [rip + luau_plugins_data_52fba28]
	mov edx, 680
	vmovups ymmword ptr [rip + published_snapshot_values], ymm1
	vmovups ymmword ptr [rip + published_snapshot_header], ymm0
	vzeroupper
	call qword ptr [rip + memcpy_ptr]
	xor eax, eax
	mov dword ptr [rip + plugin_output_state], 1
	jmp .Le04bb
.Le0447:
	mov r15, rdi
	lea rdi, [rbp - 40]
	mov rbx, rdx
	mov r12, rsi
	call qword ptr [rip + pthread_attr_init_ptr]
	test eax, eax
	jne .Le04b9
	lea rdi, [rbp - 40]
	mov esi, 4194304
	mov qword ptr [rip + plugin_log_function], rbx
	call qword ptr [rip + pthread_attr_setstacksize_ptr]
	test eax, eax
	je .Le0488
	lea rdi, [rbp - 40]
	mov ebx, eax
	call qword ptr [rip + pthread_attr_destroy_ptr]
	mov eax, ebx
	jmp .Le04b9
.Le0488:
	lea rbx, [rbp - 40]
	lea rdi, [rip + plugin_thread]
	lea rdx, [rip + luau_plugin_thread]
	xor ecx, ecx
	mov rsi, rbx
	call qword ptr [rip + pthread_create_ptr]
	mov rdi, rbx
	mov r14d, eax
	call qword ptr [rip + pthread_attr_destroy_ptr]
	test r14d, r14d
	je .Le04c8
	mov eax, r14d
.Le04b9:
	neg eax
.Le04bb:
	add rsp, 16
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
.Le04c8:
	mov rsi, r12
	mov rdi, r15
	mov dword ptr [rip + is_plugin_thread_started], 1
	jmp .Le03f8
	int3
	int3
	int3
	.size publish_snapshot_to_plugins, . - publish_snapshot_to_plugins
.endif

// Thread that scans the plugin folder, runs the scripts and builds their output.
.ifndef FROM_C_luau_plugin_thread
	.section .text.luau_plugin_thread,"ax",@progbits
	.globl luau_plugin_thread
	.type luau_plugin_thread,@function
luau_plugin_thread:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 2552
	mov eax, dword ptr [rip + is_plugin_thread_stopping]
	test eax, eax
	je .Le0548
.Le04fe:
	cmp dword ptr [rip + loaded_plugin_count], 0
	je .Le052d
	xor ebx, ebx
	lea r14, [rip + plugin_runtime_table]
.Le0510:
	mov rdi, qword ptr [r14 + 8*rbx + 802048]
	xor esi, esi
	call stop_plugin_script
	mov eax, dword ptr [rip + loaded_plugin_count]
	inc rbx
	cmp rbx, rax
	jb .Le0510
.Le052d:
	mov byte ptr [rip + has_plugin_toast_been_muted], 0
	xor eax, eax
	add rsp, 2552
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.Le0548:
	vpbroadcastd xmm0, dword ptr [rip + int_aedf08]
	mov r13, qword ptr [rip + strlen_ptr]
	mov r12, qword ptr [rip + __error_ptr]
	lea r15, [rip + plugin_runtime_table]
	lea rbx, [rbp - 2592]
	mov qword ptr [rbp - 216], 0
	mov qword ptr [rbp - 104], 0
	vmovdqa xmmword ptr [rbp - 96], xmm0
	jmp .Le05ac
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Le0590:
	mov edi, 40000
.Le0595:
	vzeroupper
	call qword ptr [rip + usleep_ptr]
	mov eax, dword ptr [rip + is_plugin_thread_stopping]
	test eax, eax
	jne .Le04fe
.Le05ac:
	mov r14d, dword ptr [rip + plugin_output_state]
	cmp r14d, 1
	jne .Le1385
	vmovdqu ymm0, ymmword ptr [rip + published_snapshot_values]
	vmovdqu ymm1, ymmword ptr [rip + published_snapshot_header]
	mov edx, 680
	lea rdi, [rip + plugin_snapshot_data]
	lea rsi, [rip + luau_plugins_data_52fba28]
	vmovdqu ymmword ptr [rip + plugin_snapshot_values], ymm0
	vmovdqu ymmword ptr [rip + plugin_snapshot_header], ymm1
	vzeroupper
	call qword ptr [rip + memcpy_ptr]
	mov ecx, dword ptr [rip + luau_plugins_data_52fb9f4]
	lea eax, [rcx - 1]
	cmp eax, 6
	ja .Le0a05
	lea rdx, [rip + jpt_E0619]
	movsxd rax, dword ptr [rdx + 4*rax]
	add rax, rdx
	jmp rax
	mov dword ptr [rbp - 48], r14d
	mov r14, qword ptr [rip + mkdir_ptr]
	lea rdi, [rip + aDataLeonidaPlu]
	mov esi, 511
	call r14
	lea r15, [rip + aDataLeonidaPlu_0]
	mov esi, 511
	mov rdi, r15
	call r14
	mov rdi, r15
	call qword ptr [rip + opendir_ptr]
	test rax, rax
	je .Le0a93
	mov r14, rax
	call r12
	mov rdi, r14
	mov dword ptr [rax], 0
	call qword ptr [rip + readdir_ptr]
	test rax, rax
	je .Le1081
	mov r15, rax
	mov qword ptr [rbp - 56], 0
	mov dword ptr [rbp - 64], 0
	mov qword ptr [rbp - 72], r14
	jmp .Le06b5
	nop
.Le0690:
	inc dword ptr [rbp - 64]
.Le0693:
	call r12
	mov r14, qword ptr [rbp - 72]
	mov dword ptr [rax], 0
	mov rdi, r14
	call qword ptr [rip + readdir_ptr]
	mov r15, rax
	test rax, rax
	je .Le1090
.Le06b5:
	lea r14, [r15 + 8]
	mov esi, 46
	mov rdi, r14
	call qword ptr [rip + strrchr_ptr]
	cmp byte ptr [r15 + 8], 46
	je .Le0693
	mov rdi, r14
	mov r15, rax
	call r13
	cmp rax, 63
	ja .Le0690
	mov rdi, r14
	lea rsi, [rip + luau_plugins_text_aab7ee]
	call qword ptr [rip + strpbrk_ptr]
	test rax, rax
	jne .Le0690
	lea r12, [rbp - 208]
	mov esi, 93
	lea rdx, [rip + aDataLeonidaPlu_1]
	mov rcx, r14
	xor eax, eax
	mov rdi, r12
	call qword ptr [rip + snprintf_ptr]
	mov rdi, r12
	lea rsi, [rbp - 480]
	call qword ptr [rip + lstat_ptr]
	test eax, eax
	je .Le0733
.Le0727:
	mov r12, qword ptr [rip + __error_ptr]
	jmp .Le0693
.Le0733:
	movzx r12d, word ptr [rbp - 472]
	lea rdi, [rbp - 544]
	mov eax, r12d
	and eax, 61440
	cmp ax, 16384
	jne .Le07c5
	mov r15, qword ptr [rip + snprintf_ptr]
	mov esi, 64
	lea rdx, [rip + aSInitLuau]
	mov rcx, r14
	xor eax, eax
	mov r12, rdi
	call r15
	cmp eax, 64
	jge .Le0840
	lea r14, [rbp - 208]
	mov esi, 93
	lea rdx, [rip + aDataLeonidaPlu_1]
	mov rcx, r12
	xor eax, eax
	mov rdi, r14
	call r15
	mov rdi, r14
	lea rsi, [rbp - 480]
	call qword ptr [rip + lstat_ptr]
	mov r12, qword ptr [rip + __error_ptr]
	test eax, eax
	jne .Le0693
	movzx r12d, word ptr [rbp - 472]
	lea r14, [rbp - 544]
	jmp .Le07fd
.Le07c5:
	lea rax, [rip + strcasecmp]
	test r15, r15
	je .Le0727
	mov rdi, r15
	lea rsi, [rip + aLua]
	call rax
	test eax, eax
	je .Le07fd
	mov rdi, r15
	lea rsi, [rip + aLuau]
	.byte 0x67,0xe8,0x0b,0x32,0xf9,0xff
	test eax, eax
	jne .Le0727
.Le07fd:
	cmp r12w, 36864
	jge .Le0840
	mov rax, qword ptr [rbp - 56]
	cmp eax, 32
	jne .Le084f
	inc dword ptr [rbp - 64]
	mov rdi, r14
	lea rsi, [rbp - 608]
	call qword ptr [rip + strcmp_ptr]
	mov r12, qword ptr [rip + __error_ptr]
	mov edx, 32
	mov ecx, 31
	mov qword ptr [rbp - 56], rdx
	test eax, eax
	jns .Le0693
	jmp .Le0866
.Le0840:
	inc dword ptr [rbp - 64]
	mov r12, qword ptr [rip + __error_ptr]
	jmp .Le0693
.Le084f:
	mov r12, qword ptr [rip + __error_ptr]
	test eax, eax
	je .Le08e7
	mov ecx, eax
	inc eax
	mov qword ptr [rbp - 56], rax
.Le0866:
	mov r12d, ecx
	mov rax, r12
	shl rax, 6
	lea r13, [rbp + rax - 2592]
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Le0880:
	lea ebx, [r12 - 1]
	mov rdi, r14
	mov rax, rbx
	shl rax, 6
	lea r15, [rbp + rax - 2592]
	mov rsi, r15
	vzeroupper
	call qword ptr [rip + strcmp_ptr]
	test eax, eax
	jns .Le08cd
	vmovdqu ymm0, ymmword ptr [r15]
	vmovdqu ymm1, ymmword ptr [r15 + 32]
	dec r12
	vmovdqu ymmword ptr [r13 + 32], ymm1
	vmovdqu ymmword ptr [r13], ymm0
	add r13, -64
	test rbx, rbx
	jne .Le0880
	xor r12d, r12d
.Le08cd:
	mov eax, r12d
	mov r13, qword ptr [rip + strlen_ptr]
	mov r12, qword ptr [rip + __error_ptr]
	lea rbx, [rbp - 2592]
	jmp .Le08f2
.Le08e7:
	mov eax, 1
	mov qword ptr [rbp - 56], rax
	xor eax, eax
.Le08f2:
	shl rax, 6
	mov rsi, r14
	lea rdi, [rbp + rax - 2592]
	vzeroupper
	call qword ptr [rip + strcpy_ptr]
	jmp .Le0693
	cmp dword ptr [rip + loaded_plugin_count], 0
	je .Le093d
	xor ebx, ebx
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.Le0920:
	mov rdi, qword ptr [r15 + 8*rbx + 802048]
	xor esi, esi
	call stop_plugin_script
	mov eax, dword ptr [rip + loaded_plugin_count]
	inc rbx
	cmp rbx, rax
	jb .Le0920
.Le093d:
	mov byte ptr [rip + has_plugin_toast_been_muted], 0
	xor r15d, r15d
	lea rbx, [rbp - 2592]
	jmp .Le1320
	xor r15d, r15d
	cmp dword ptr [rip + luau_plugins_data_52fba20], 0
	je .Le1320
	mov eax, dword ptr [rip + loaded_plugin_count]
	test rax, rax
	je .Le1320
	mov ecx, dword ptr [rip + plugin_snapshot_data]
	xor edx, edx
	lea r8, [rip + plugin_runtime_table]
	and ecx, 127
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Le0990:
	mov rsi, qword ptr [r8 + 8*rdx + 802048]
	inc rdx
	mov edi, dword ptr [rsi + 148]
	and edi, ecx
	mov dword ptr [rsi + 512], edi
	cmp rax, rdx
	jne .Le0990
	jmp .Le1320
	mov eax, dword ptr [rip + loaded_plugin_count]
	xor r15d, r15d
	test eax, eax
	je .Le1320
	xor ebx, ebx
	jmp .Le09de
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Le09d0:
	inc rbx
	mov ecx, eax
	cmp rbx, rcx
	jae .Le0a87
.Le09de:
	lea rcx, [rip + plugin_runtime_table]
	mov rdi, qword ptr [rcx + 8*rbx + 802048]
	cmp dword ptr [rdi + 520], 0
	je .Le09d0
	xor esi, esi
	call stop_plugin_script
	mov eax, dword ptr [rip + loaded_plugin_count]
	jmp .Le09d0
.Le0a05:
	mov edx, dword ptr [rip + luau_plugins_data_52fba00]
	mov eax, dword ptr [rip + loaded_plugin_count]
	mov r15d, 4294967261
	cmp edx, eax
	jae .Le1320
	lea rsi, [rip + plugin_runtime_table]
	mov r11, qword ptr [rsi + 8*rdx + 802048]
	cmp ecx, 8
	jne .Le0aa5
	vmovdqa xmm8, xmmword ptr [rbp - 96]
	cmp dword ptr [rip + luau_plugins_data_52fba20], 0
	je .Le1320
	cmp dword ptr [r11 + 144], 4
	jne .Le1320
	mov ecx, dword ptr [r11 + 392]
	test ecx, ecx
	je .Le1320
	cmp ecx, dword ptr [rip + luau_plugins_data_52fba04]
	jne .Le1320
	cmp eax, 4
	jae .Le2369
	xor ecx, ecx
	xor edx, edx
	lea r10, [rip + plugin_runtime_table]
	jmp .Le2640
.Le0a87:
	lea rbx, [rbp - 2592]
	jmp .Le1320
.Le0a93:
	call r12
	xor r15d, r15d
	sub r15d, dword ptr [rax]
	mov r14d, dword ptr [rbp - 48]
	jmp .Le1320
.Le0aa5:
	vmovdqa xmm8, xmmword ptr [rbp - 96]
	mov edx, dword ptr [rip + luau_plugins_data_52fba04]
	cmp edx, dword ptr [rip + plugin_load_generation]
	jne .Le1320
	cmp ecx, 9
	jne .Le22b1
	mov rdi, r11
	xor esi, esi
	mov dword ptr [rbp - 48], r14d
	mov r14, r11
	call stop_plugin_script
	mov rdi, r14
	call r13
	vmovaps ymm0, ymmword ptr [rip + block_ae98e0]
	mov rdi, rbx
	mov rsi, r14
	mov rdx, rax
	mov qword ptr [rbp - 2592], 0
	mov dword ptr [rbp - 2488], 0
	mov qword ptr [rbp - 224], r14
	vmovups ymmword ptr [rbp - 2584], ymm0
	vzeroupper
	call sha256_update
	mov rdi, rbx
	lea rsi, [rbp - 208]
	call sha256_final
	movzx eax, byte ptr [rbp - 192]
	lea rcx, [rip + a0123456789abcd]
	movzx r12d, byte ptr [rbp - 191]
	movzx r15d, byte ptr [rbp - 190]
	movzx r14d, byte ptr [rbp - 189]
	movzx ebx, byte ptr [rbp - 188]
	movzx r11d, byte ptr [rbp - 187]
	movzx r10d, byte ptr [rbp - 186]
	movzx r9d, byte ptr [rbp - 185]
	movzx r8d, byte ptr [rbp - 184]
	movzx edi, byte ptr [rbp - 183]
	movzx esi, byte ptr [rbp - 182]
	movzx edx, byte ptr [rbp - 181]
	movzx r13d, byte ptr [rbp - 204]
	mov qword ptr [rbp - 72], rax
	shr eax, 4
	mov qword ptr [rbp - 64], r12
	mov qword ptr [rbp - 56], r15
	mov qword ptr [rbp - 360], r14
	mov qword ptr [rbp - 352], rbx
	mov qword ptr [rbp - 344], r11
	mov qword ptr [rbp - 336], r10
	mov qword ptr [rbp - 328], r9
	mov qword ptr [rbp - 320], r8
	mov qword ptr [rbp - 312], rdi
	mov qword ptr [rbp - 304], rsi
	mov qword ptr [rbp - 296], rdx
	movzx eax, byte ptr [rax + rcx]
	vmovd xmm0, eax
	mov eax, r12d
	movzx r12d, byte ptr [rbp - 203]
	shr eax, 4
	vpinsrb xmm0, xmm0, byte ptr [rax + rcx], 1
	mov eax, r15d
	movzx r15d, byte ptr [rbp - 202]
	shr eax, 4
	vpinsrb xmm0, xmm0, byte ptr [rax + rcx], 2
	mov eax, r14d
	movzx r14d, byte ptr [rbp - 201]
	shr eax, 4
	vpinsrb xmm0, xmm0, byte ptr [rax + rcx], 3
	mov eax, ebx
	movzx ebx, byte ptr [rbp - 200]
	shr eax, 4
	vpinsrb xmm0, xmm0, byte ptr [rax + rcx], 4
	mov eax, r11d
	movzx r11d, byte ptr [rbp - 199]
	shr eax, 4
	vpinsrb xmm0, xmm0, byte ptr [rax + rcx], 5
	mov eax, r10d
	movzx r10d, byte ptr [rbp - 198]
	shr eax, 4
	vpinsrb xmm0, xmm0, byte ptr [rax + rcx], 6
	mov eax, r9d
	movzx r9d, byte ptr [rbp - 197]
	shr eax, 4
	vpinsrb xmm0, xmm0, byte ptr [rax + rcx], 7
	mov eax, r8d
	movzx r8d, byte ptr [rbp - 196]
	shr eax, 4
	vpinsrb xmm0, xmm0, byte ptr [rax + rcx], 8
	mov eax, edi
	movzx edi, byte ptr [rbp - 195]
	shr eax, 4
	vpinsrb xmm0, xmm0, byte ptr [rax + rcx], 9
	mov eax, esi
	movzx esi, byte ptr [rbp - 194]
	shr eax, 4
	vpinsrb xmm0, xmm0, byte ptr [rax + rcx], 10
	mov eax, edx
	movzx edx, byte ptr [rbp - 193]
	shr eax, 4
	vpinsrb xmm0, xmm0, byte ptr [rax + rcx], 11
	movzx eax, byte ptr [rbp - 180]
	mov qword ptr [rbp - 288], rax
	shr eax, 4
	vpinsrb xmm0, xmm0, byte ptr [rax + rcx], 12
	movzx eax, byte ptr [rbp - 179]
	mov qword ptr [rbp - 280], rax
	shr eax, 4
	vpinsrb xmm0, xmm0, byte ptr [rax + rcx], 13
	movzx eax, byte ptr [rbp - 178]
	mov qword ptr [rbp - 272], rax
	shr eax, 4
	vpinsrb xmm0, xmm0, byte ptr [rax + rcx], 14
	movzx eax, byte ptr [rbp - 177]
	mov qword ptr [rbp - 264], rax
	shr eax, 4
	vpinsrb xmm0, xmm0, byte ptr [rax + rcx], 15
	movzx eax, byte ptr [rbp - 208]
	mov qword ptr [rbp - 256], rax
	shr eax, 4
	movzx eax, byte ptr [rax + rcx]
	vmovd xmm1, eax
	movzx eax, byte ptr [rbp - 207]
	mov qword ptr [rbp - 248], rax
	shr eax, 4
	vpinsrb xmm1, xmm1, byte ptr [rax + rcx], 1
	movzx eax, byte ptr [rbp - 206]
	mov qword ptr [rbp - 240], rax
	shr eax, 4
	vpinsrb xmm1, xmm1, byte ptr [rax + rcx], 2
	movzx eax, byte ptr [rbp - 205]
	mov qword ptr [rbp - 232], rax
	shr eax, 4
	vpinsrb xmm1, xmm1, byte ptr [rax + rcx], 3
	mov eax, r13d
	and r13d, 15
	shr eax, 4
	vpinsrb xmm1, xmm1, byte ptr [rax + rcx], 4
	mov eax, r12d
	and r12d, 15
	shr eax, 4
	vpinsrb xmm1, xmm1, byte ptr [rax + rcx], 5
	mov eax, r15d
	and r15d, 15
	shr eax, 4
	vpinsrb xmm1, xmm1, byte ptr [rax + rcx], 6
	mov eax, r14d
	and r14d, 15
	shr eax, 4
	vpinsrb xmm1, xmm1, byte ptr [rax + rcx], 7
	mov eax, ebx
	and ebx, 15
	shr eax, 4
	vpinsrb xmm1, xmm1, byte ptr [rax + rcx], 8
	mov eax, r11d
	and r11d, 15
	shr eax, 4
	vpinsrb xmm1, xmm1, byte ptr [rax + rcx], 9
	mov eax, r10d
	and r10d, 15
	shr eax, 4
	vpinsrb xmm1, xmm1, byte ptr [rax + rcx], 10
	mov eax, r9d
	and r9d, 15
	shr eax, 4
	vpinsrb xmm1, xmm1, byte ptr [rax + rcx], 11
	mov eax, r8d
	and r8d, 15
	shr eax, 4
	vpinsrb xmm1, xmm1, byte ptr [rax + rcx], 12
	mov eax, edi
	and edi, 15
	shr eax, 4
	vpinsrb xmm1, xmm1, byte ptr [rax + rcx], 13
	mov eax, esi
	and esi, 15
	shr eax, 4
	vpinsrb xmm1, xmm1, byte ptr [rax + rcx], 14
	mov eax, edx
	and edx, 15
	shr eax, 4
	vpinsrb xmm1, xmm1, byte ptr [rax + rcx], 15
	mov rax, qword ptr [rbp - 72]
	and eax, 15
	movzx eax, byte ptr [rax + rcx]
	vinserti128 ymm0, ymm1, xmm0, 1
	vmovd xmm2, eax
	mov rax, qword ptr [rbp - 64]
	and eax, 15
	vpinsrb xmm2, xmm2, byte ptr [rax + rcx], 1
	mov rax, qword ptr [rbp - 56]
	and eax, 15
	vpinsrb xmm2, xmm2, byte ptr [rax + rcx], 2
	mov rax, qword ptr [rbp - 360]
	and eax, 15
	vpinsrb xmm2, xmm2, byte ptr [rax + rcx], 3
	mov rax, qword ptr [rbp - 352]
	and eax, 15
	vpinsrb xmm2, xmm2, byte ptr [rax + rcx], 4
	mov rax, qword ptr [rbp - 344]
	and eax, 15
	vpinsrb xmm2, xmm2, byte ptr [rax + rcx], 5
	mov rax, qword ptr [rbp - 336]
	and eax, 15
	vpinsrb xmm2, xmm2, byte ptr [rax + rcx], 6
	mov rax, qword ptr [rbp - 328]
	and eax, 15
	vpinsrb xmm2, xmm2, byte ptr [rax + rcx], 7
	mov rax, qword ptr [rbp - 320]
	and eax, 15
	vpinsrb xmm2, xmm2, byte ptr [rax + rcx], 8
	mov rax, qword ptr [rbp - 312]
	and eax, 15
	vpinsrb xmm2, xmm2, byte ptr [rax + rcx], 9
	mov rax, qword ptr [rbp - 304]
	and eax, 15
	vpinsrb xmm2, xmm2, byte ptr [rax + rcx], 10
	mov rax, qword ptr [rbp - 296]
	and eax, 15
	vpinsrb xmm2, xmm2, byte ptr [rax + rcx], 11
	mov rax, qword ptr [rbp - 288]
	and eax, 15
	vpinsrb xmm2, xmm2, byte ptr [rax + rcx], 12
	mov rax, qword ptr [rbp - 280]
	and eax, 15
	vpinsrb xmm2, xmm2, byte ptr [rax + rcx], 13
	mov rax, qword ptr [rbp - 272]
	and eax, 15
	vpinsrb xmm2, xmm2, byte ptr [rax + rcx], 14
	mov rax, qword ptr [rbp - 264]
	and eax, 15
	vpinsrb xmm2, xmm2, byte ptr [rax + rcx], 15
	mov rax, qword ptr [rbp - 256]
	and eax, 15
	movzx eax, byte ptr [rax + rcx]
	vmovd xmm3, eax
	mov rax, qword ptr [rbp - 248]
	and eax, 15
	vpinsrb xmm3, xmm3, byte ptr [rax + rcx], 1
	mov rax, qword ptr [rbp - 240]
	and eax, 15
	vpinsrb xmm3, xmm3, byte ptr [rax + rcx], 2
	mov rax, qword ptr [rbp - 232]
	and eax, 15
	vpinsrb xmm3, xmm3, byte ptr [rax + rcx], 3
	lea rax, [rbp - 416]
	vpinsrb xmm3, xmm3, byte ptr [r13 + rcx], 4
	vpinsrb xmm3, xmm3, byte ptr [r12 + rcx], 5
	vpinsrb xmm3, xmm3, byte ptr [r15 + rcx], 6
	vpinsrb xmm3, xmm3, byte ptr [r14 + rcx], 7
	vpinsrb xmm3, xmm3, byte ptr [rbx + rcx], 8
	vpinsrb xmm3, xmm3, byte ptr [r11 + rcx], 9
	vpinsrb xmm3, xmm3, byte ptr [r10 + rcx], 10
	vpinsrb xmm3, xmm3, byte ptr [r9 + rcx], 11
	vpinsrb xmm3, xmm3, byte ptr [r8 + rcx], 12
	vpinsrb xmm3, xmm3, byte ptr [rdi + rcx], 13
	vpinsrb xmm3, xmm3, byte ptr [rsi + rcx], 14
	vpinsrb xmm3, xmm3, byte ptr [rdx + rcx], 15
	vinserti128 ymm1, ymm3, xmm2, 1
	vpunpckhbw ymm2, ymm0, ymm1
	vpunpcklbw ymm0, ymm0, ymm1
	vperm2i128 ymm1, ymm0, ymm2, 32
	vperm2i128 ymm0, ymm0, ymm2, 49
	vmovdqu ymmword ptr [rbp - 448], ymm0
	vmovdqu ymmword ptr [rbp - 480], ymm1
	mov dword ptr [rax + 3], 7827308
	mov dword ptr [rax], 1819042094
	vzeroupper
	call open_plugin_config_dir
	test eax, eax
	js .Le2345
	mov edi, eax
	lea rsi, [rbp - 480]
	xor edx, edx
	mov r14d, eax
	.byte 0x67,0xe8,0x1a,0x29,0xf9,0xff
	test eax, eax
	jle .Le23bc
	mov r12, qword ptr [rip + __error_ptr]
	mov r15d, eax
	call r12
	mov r13, qword ptr [rip + strlen_ptr]
	mov dword ptr [rax], r15d
	lea rbx, [rbp - 2592]
	jmp .Le23d3
.Le1081:
	mov dword ptr [rbp - 64], 0
	mov qword ptr [rbp - 56], 0
.Le1090:
	call r12
	mov r15d, dword ptr [rax]
	mov rdi, r14
	call qword ptr [rip + closedir_ptr]
	test r15d, r15d
	je .Le10b0
	mov r14d, dword ptr [rbp - 48]
	neg r15d
	jmp .Le1320
.Le10b0:
	mov r13d, dword ptr [rbp - 56]
	mov r14d, dword ptr [rbp - 48]
	vpxor xmm0, xmm0, xmm0
	xor r12d, r12d
	lea r15, [rip + plugin_runtime_table]
	vmovdqu ymmword ptr [rip + luau_plugins_block_52f9080], ymm0
	vmovdqu ymmword ptr [rip + luau_plugins_block_52f9060], ymm0
	vmovdqu ymmword ptr [rip + luau_plugins_block_52f9040], ymm0
	vmovdqu ymmword ptr [rip + luau_plugins_block_52f9020], ymm0
	vmovdqu ymmword ptr [rip + luau_plugins_block_52f9000], ymm0
	vmovdqu ymmword ptr [rip + luau_plugins_block_52f8fe0], ymm0
	vmovdqu ymmword ptr [rip + luau_plugins_block_52f8fc0], ymm0
	vmovdqu ymmword ptr [rip + luau_plugins_block_52f8fa0], ymm0
	jmp .Le1145
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Le1110:
	mov rdi, rbx
	xor esi, esi
	vzeroupper
	call stop_plugin_script
	mov edx, 25064
	mov rdi, rbx
	xor esi, esi
	call qword ptr [rip + memset_ptr]
	lea r15, [rip + plugin_runtime_table]
.Le1134:
	mov r14d, dword ptr [rbp - 48]
.Le1138:
	inc r12
	cmp r12, 32
	je .Le11ea
.Le1145:
	imul rbx, r12, 25064
	cmp byte ptr [rbx + r15], 0
	je .Le1138
	add rbx, r15
	cmp dword ptr [rbp - 56], 0
	je .Le11a0
	lea r14, [rbp - 2592]
	xor r15d, r15d
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Le1170:
	mov rdi, r14
	mov rsi, rbx
	vzeroupper
	call qword ptr [rip + strcmp_ptr]
	test eax, eax
	je .Le11dc
	inc r15
	add r14, 64
	cmp r13, r15
	jne .Le1170
	xor r14d, r14d
	mov r15, r13
	cmp dword ptr [rbx + 144], 4
	je .Le11af
	jmp .Le11bc
.Le11a0:
	xor r15d, r15d
	xor r14d, r14d
	cmp dword ptr [rbx + 144], 4
	jne .Le11bc
.Le11af:
	mov rdi, rbx
	xor esi, esi
	vzeroupper
	call stop_plugin_script
.Le11bc:
	test r14b, r14b
	je .Le1110
	lea rax, [rip + plugin_runtime_table]
	mov qword ptr [rax + 8*r15 + 802048], rbx
	mov r15, rax
	jmp .Le1134
.Le11dc:
	mov r14b, 1
	cmp dword ptr [rbx + 144], 4
	je .Le11af
	jmp .Le11bc
.Le11ea:
	cmp dword ptr [rbp - 56], 0
	mov r12, qword ptr [rip + __error_ptr]
	je .Le12e7
	xor ebx, ebx
	xor r14d, r14d
	jmp .Le121c
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Le1210:
	inc rbx
	cmp rbx, r13
	je .Le12a1
.Le121c:
	cmp qword ptr [r15 + 8*rbx + 802048], 0
	jne .Le1210
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Le1230:
	mov eax, r14d
	inc r14d
	imul rdi, rax, 25064
	cmp byte ptr [rdi + r15], 0
	jne .Le1230
	mov rax, rbx
	add rdi, r15
	shl rax, 6
	mov qword ptr [r15 + 8*rbx + 802048], rdi
	lea rsi, [rbp + rax - 2592]
	vzeroupper
	call qword ptr [rip + strcpy_ptr]
	mov rax, qword ptr [r15 + 8*rbx + 802048]
	lea rcx, [rip + plugin_snapshot_header]
	dec r14d
	lea rsi, [rip + plugin_snapshot_data]
	lea rdx, [rip + running_plugin_script]
	mov qword ptr [rax + 432], rcx
	mov qword ptr [rax + 440], rsi
	mov qword ptr [rax + 448], rdx
	jmp .Le1210
.Le12a1:
	vzeroupper
	call open_plugin_config_dir
	mov ebx, eax
	xor r14d, r14d
	.byte 0x66,0x90
.Le12b0:
	mov rsi, qword ptr [r15 + 8*r14 + 802048]
	mov edi, ebx
	xor edx, edx
	call check_plugin_file_hash
	mov rcx, qword ptr [r15 + 8*r14 + 802048]
	inc r14
	mov dword ptr [rcx + 400], eax
	cmp r13, r14
	jne .Le12b0
	mov r14d, dword ptr [rbp - 48]
	test ebx, ebx
	js .Le12e7
	mov edi, ebx
	call qword ptr [rip + close_ptr]
.Le12e7:
	inc dword ptr [rip + plugin_load_generation]
	mov rax, qword ptr [rbp - 56]
	mov ecx, dword ptr [rbp - 64]
	mov r13, qword ptr [rip + strlen_ptr]
	xor r15d, r15d
	lea rbx, [rbp - 2592]
	mov dword ptr [rip + loaded_plugin_count], eax
	mov dword ptr [rip + luau_plugins_int_52f90a8], ecx
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Le1320:
	cmp dword ptr [rip + luau_plugins_data_52f90e8], 0
	mov dword ptr [rip + luau_plugins_int_52fbfb8], r15d
	je .Le1360
	cmp dword ptr [rip + luau_plugins_int_52f913c], 0
	je .Le1360
	cmp dword ptr [rip + luau_plugins_int_52f90f4], 0
	je .Le1360
	cmp dword ptr [rip + luau_plugins_int_52f9134], 0
	js .Le1360
	mov rax, qword ptr [rip + running_plugin_script]
	jmp .Le136d
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Le1360:
	xor eax, eax
	mov qword ptr [rip + running_plugin_script], 0
.Le136d:
	lea r15, [rip + plugin_runtime_table]
	mov qword ptr [rip + luau_plugins_long_52f93a0], rax
	mov dword ptr [rip + luau_plugins_int_52f93b0], 0
.Le1385:
	mov edi, 4
	mov rsi, rbx
	vzeroupper
	call qword ptr [rip + clock_gettime_ptr]
	movabs rax, 4835703278458516699
	imul rcx, qword ptr [rbp - 2592], 1000
	imul qword ptr [rbp - 2584]
	mov rax, rdx
	sar rdx, 18
	shr rax, 63
	add rdx, rax
	add rdx, rcx
	cmp r14d, 1
	je .Le13e0
	cmp rdx, qword ptr [rbp - 216]
	jae .Le13e0
	vmovdqa xmm8, xmmword ptr [rbp - 96]
	jmp .Le2009
	.byte 0x0f,0x1f,0x40,0x00
.Le13e0:
	vmovdqa xmm8, xmmword ptr [rbp - 96]
	cmp dword ptr [rip + loaded_plugin_count], 0
	mov qword ptr [rbp - 48], rdx
	je .Le14e6
	mov r12, r13
	mov r13d, r14d
	xor ebx, ebx
	jmp .Le1439
.Le1400:
	mov dword ptr [r14 + 456], 1
	add r14, 528
	mov edx, 24220
	xor esi, esi
	mov rdi, r14
	call qword ptr [rip + memset_ptr]
.Le1422:
	vmovdqa xmm8, xmmword ptr [rbp - 96]
.Le1427:
	mov eax, dword ptr [rip + loaded_plugin_count]
	inc rbx
	cmp rbx, rax
	jae .Le14d0
.Le1439:
	mov r14, qword ptr [r15 + 8*rbx + 802048]
	cmp dword ptr [r14 + 144], 1
	jne .Le1427
	cmp dword ptr [rip + luau_plugins_int_52f9140], 0
	je .Le1472
	cmp dword ptr [rip + luau_plugins_data_52f90e8], 0
	jne .Le1472
	mov eax, dword ptr [r14 + 24860]
	mov ecx, 4127
	and eax, ecx
	cmp eax, 4096
	je .Le1400
.Le1472:
	mov rax, qword ptr [rbp - 48]
	mov qword ptr [r14 + 416], rax
	cmp dword ptr [r14 + 516], 0
	je .Le1492
	mov rdi, r14
	.byte 0x67,0xe8,0x20,0xb7,0x84,0x00
	jmp .Le149b
.Le1492:
	mov rdi, r14
	.byte 0x67,0xe8,0xa5,0x4f,0x00,0x00
.Le149b:
	vmovdqa xmm8, xmmword ptr [rbp - 96]
	mov dword ptr [r14 + 512], 0
	test eax, eax
	je .Le1427
	setg al
	mov rdi, r14
	movzx esi, al
	xor esi, 3
	call stop_plugin_script
	jmp .Le1422
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.Le14d0:
	mov r14d, r13d
	mov r13, r12
	mov r12, qword ptr [rip + __error_ptr]
	lea rbx, [rbp - 2592]
	jmp .Le14e8
.Le14e6:
	xor eax, eax
.Le14e8:
	mov rcx, qword ptr [rbp - 48]
	add rcx, 16
	mov qword ptr [rbp - 216], rcx
	cmp r14d, 1
	jne .Le1540
	mov ecx, dword ptr [rip + plugin_load_generation]
	mov edx, dword ptr [rip + luau_plugins_int_52f90a8]
	mov dword ptr [rip + luau_plugins_int_52fbfa8], ecx
	mov dword ptr [rip + luau_plugins_int_52fbfac], eax
	mov dword ptr [rip + luau_plugins_int_52fbfb4], edx
	test eax, eax
	je .Le1549
	mov ebx, eax
	cmp eax, 4
	jae .Le15dd
	xor eax, eax
	xor ecx, ecx
	jmp .Le1820
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Le1540:
	mov rdx, qword ptr [rbp - 48]
	jmp .Le2009
.Le1549:
	mov rbx, qword ptr [rip + memset_ptr]
	mov edx, 24228
	lea rdi, [rip + plugin_draw_block]
	xor esi, esi
	mov dword ptr [rip + plugin_output_value], 0
	mov dword ptr [rip + plugin_pass_state], 0
	call rbx
	lea rdi, [rip + luau_plugins_byte_52fbfbc]
	lea rsi, [rip + has_plugin_toast_been_muted]
	call qword ptr [rip + strcpy_ptr]
	vpxor xmm0, xmm0, xmm0
	mov edx, 520
	lea rdi, [rip + luau_plugins_data_52fbcd8]
	xor esi, esi
	mov byte ptr [rip + has_plugin_toast_been_muted], 0
	mov dword ptr [rbp - 448], 0
	mov dword ptr [rip + plugin_output_block], 827675468
	vmovdqu ymmword ptr [rbp - 480], ymm0
	vzeroupper
	call rbx
	vmovdqa xmm8, xmmword ptr [rbp - 96]
	xor ecx, ecx
	xor ebx, ebx
	xor r15d, r15d
	xor r13d, r13d
	lea rdi, [rip + plugin_thread]
	jmp .Le1df4
.Le15dd:
	cmp eax, 16
	jae .Le15eb
	xor eax, eax
	xor ecx, ecx
	jmp .Le178b
.Le15eb:
	mov ecx, ebx
	mov eax, ebx
	vpxor xmm0, xmm0, xmm0
	xor edx, edx
	vpxor xmm1, xmm1, xmm1
	vpxor xmm2, xmm2, xmm2
	vpxor xmm3, xmm3, xmm3
	shr ecx, 4
	and eax, -16
	shl rcx, 7
	.byte 0x0f,0x1f,0x44,0x00,0x00
.Le1610:
	mov rsi, qword ptr [rdx + r15 + 802048]
	mov rdi, qword ptr [rdx + r15 + 802056]
	mov r8, qword ptr [rdx + r15 + 802064]
	vmovd xmm4, dword ptr [rsi + 144]
	vpinsrd xmm4, xmm4, dword ptr [rdi + 144], 1
	mov rdi, qword ptr [rdx + r15 + 802072]
	vpinsrd xmm4, xmm4, dword ptr [r8 + 144], 2
	mov r8, qword ptr [rdx + r15 + 802080]
	vpinsrd xmm4, xmm4, dword ptr [rdi + 144], 3
	vmovd xmm5, dword ptr [r8 + 144]
	mov rdi, qword ptr [rdx + r15 + 802088]
	mov r8, qword ptr [rdx + r15 + 802096]
	vpinsrd xmm5, xmm5, dword ptr [rdi + 144], 1
	mov rdi, qword ptr [rdx + r15 + 802104]
	vpinsrd xmm5, xmm5, dword ptr [r8 + 144], 2
	mov r8, qword ptr [rdx + r15 + 802112]
	vpcmpeqd xmm4, xmm8, xmm4
	vpsubd xmm0, xmm0, xmm4
	vpinsrd xmm5, xmm5, dword ptr [rdi + 144], 3
	vmovd xmm6, dword ptr [r8 + 144]
	mov rdi, qword ptr [rdx + r15 + 802120]
	mov r8, qword ptr [rdx + r15 + 802128]
	vpinsrd xmm6, xmm6, dword ptr [rdi + 144], 1
	mov rdi, qword ptr [rdx + r15 + 802136]
	vpinsrd xmm6, xmm6, dword ptr [r8 + 144], 2
	mov r8, qword ptr [rdx + r15 + 802144]
	vpcmpeqd xmm4, xmm8, xmm5
	vpsubd xmm1, xmm1, xmm4
	vpinsrd xmm6, xmm6, dword ptr [rdi + 144], 3
	vmovd xmm7, dword ptr [r8 + 144]
	mov rdi, qword ptr [rdx + r15 + 802152]
	mov r8, qword ptr [rdx + r15 + 802160]
	vpinsrd xmm7, xmm7, dword ptr [rdi + 144], 1
	mov rdi, qword ptr [rdx + r15 + 802168]
	sub rdx, -128
	vpinsrd xmm7, xmm7, dword ptr [r8 + 144], 2
	vpcmpeqd xmm4, xmm8, xmm6
	vpsubd xmm2, xmm2, xmm4
	vpinsrd xmm7, xmm7, dword ptr [rdi + 144], 3
	vpcmpeqd xmm4, xmm8, xmm7
	vpsubd xmm3, xmm3, xmm4
	cmp rcx, rdx
	jne .Le1610
	vpaddd xmm0, xmm1, xmm0
	vpaddd xmm1, xmm3, xmm2
	vpaddd xmm0, xmm1, xmm0
	vpshufd xmm1, xmm0, 238
	vpaddd xmm0, xmm0, xmm1
	vpshufd xmm1, xmm0, 85
	vpaddd xmm0, xmm0, xmm1
	vmovd ecx, xmm0
	cmp eax, ebx
	je .Le183f
	test bl, 12
	je .Le1820
.Le178b:
	vmovd xmm0, ecx
	mov rdx, rax
	mov eax, ebx
	and eax, -4
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Le17a0:
	mov rcx, qword ptr [r15 + 8*rdx + 802048]
	mov rsi, qword ptr [r15 + 8*rdx + 802056]
	mov rdi, qword ptr [r15 + 8*rdx + 802064]
	mov r8, qword ptr [r15 + 8*rdx + 802072]
	add rdx, 4
	vmovd xmm1, dword ptr [rcx + 144]
	vpinsrd xmm1, xmm1, dword ptr [rsi + 144], 1
	vpinsrd xmm1, xmm1, dword ptr [rdi + 144], 2
	vpinsrd xmm1, xmm1, dword ptr [r8 + 144], 3
	vpcmpeqd xmm1, xmm8, xmm1
	vpsubd xmm0, xmm0, xmm1
	cmp rax, rdx
	jne .Le17a0
	vpshufd xmm1, xmm0, 238
	vpaddd xmm0, xmm0, xmm1
	vpshufd xmm1, xmm0, 85
	vpaddd xmm0, xmm0, xmm1
	vmovd ecx, xmm0
	cmp eax, ebx
	je .Le183f
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Le1820:
	mov rdx, qword ptr [r15 + 8*rax + 802048]
	xor esi, esi
	cmp dword ptr [rdx + 144], 1
	sete sil
	inc rax
	add ecx, esi
	cmp rbx, rax
	jne .Le1820
.Le183f:
	mov edx, 24228
	lea rdi, [rip + plugin_draw_block]
	xor esi, esi
	mov dword ptr [rip + plugin_output_value], ecx
	mov dword ptr [rip + plugin_pass_state], 0
	call qword ptr [rip + memset_ptr]
	lea rdi, [rip + luau_plugins_byte_52fbfbc]
	lea rsi, [rip + has_plugin_toast_been_muted]
	call qword ptr [rip + strcpy_ptr]
	vpxor xmm0, xmm0, xmm0
	mov byte ptr [rip + has_plugin_toast_been_muted], 0
	mov dword ptr [rbp - 448], 0
	xor eax, eax
	vmovdqu ymmword ptr [rbp - 480], ymm0
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Le18a0:
	mov rcx, qword ptr [r15 + 8*rax + 802048]
	cmp dword ptr [rcx + 476], 0
	jne .Le18bb
	inc rax
	cmp rbx, rax
	jne .Le18a0
	jmp .Le18d7
.Le18bb:
	mov eax, dword ptr [rcx + 508]
	mov dword ptr [rbp - 448], eax
	vmovdqu ymm0, ymmword ptr [rcx + 476]
	vmovdqu ymmword ptr [rbp - 480], ymm0
.Le18d7:
	mov edx, 524
	lea rdi, [rip + luau_plugins_int_52fbcd4]
	xor esi, esi
	mov dword ptr [rip + plugin_output_block], 827675468
	xor r13d, r13d
	vzeroupper
	call qword ptr [rip + memset_ptr]
	xor r12d, r12d
	xor r15d, r15d
	xor ebx, ebx
	xor ecx, ecx
	lea rdi, [rip + plugin_thread]
	.byte 0xe9,0x7f,0x00,0x00,0x00
.Le1911:
	cmp qword ptr [rip + running_plugin_script], r14
	je .Le1b53
.Le191e:
	xor eax, eax
.Le1920:
	movzx ecx, byte ptr [rip + luau_plugins_int_52f93b0]
	mov byte ptr [rip + luau_plugins_byte_52fbdd8], al
	mov byte ptr [rip + luau_plugins_byte_52fbdd9], cl
.Le1933:
	mov dword ptr [r14 + 25056], 0
	.byte 0x66,0x90
.Le1940:
	mov ecx, dword ptr [r14 + 468]
	mov eax, dword ptr [r14 + 464]
	lea edx, [r13 - 1]
	lea esi, [rcx - 1]
	or r15d, eax
	cmp esi, edx
	cmovb r13d, ecx
	and eax, -25
	add ebx, dword ptr [r14 + 472]
	mov rcx, qword ptr [rbp - 72]
	inc r12
	mov dword ptr [r14 + 464], eax
	mov dword ptr [r14 + 472], 0
	mov eax, dword ptr [rip + loaded_plugin_count]
	cmp r12, rax
	jae .Le1dda
	lea rax, [rip + plugin_runtime_table]
	mov edx, 360
	mov r14, qword ptr [rax + 8*r12 + 802048]
	imul rax, r12, 360
	add rcx, qword ptr [r14 + 25040]
	lea rdi, [rax + rdi + 1612]
	mov rsi, r14
	mov qword ptr [rbp - 72], rcx
	call qword ptr [rip + memcpy_ptr]
	mov eax, dword ptr [r14 + 392]
	lea rdi, [rip + plugin_thread]
	mov dword ptr [rdi + 4*r12 + 1040], eax
	mov eax, dword ptr [r14 + 396]
	mov dword ptr [rdi + 4*r12 + 1168], eax
	cmp dword ptr [r14 + 400], 0
	je .Le1a06
	mov eax, 1
	shlx eax, eax, r12d
	or dword ptr [rip + luau_plugins_int_52fbddc], eax
.Le1a06:
	vmovdqa xmm0, xmmword ptr [rip + luau_plugins_block_ab8b80]
	vpaddq xmm0, xmm0, xmmword ptr [r14 + 25040]
	vpsrlq xmm0, xmm0, 10
	vpshufb xmm0, xmm0, xmmword ptr [rip + luau_plugins_block_ab6390]
	vmovd dword ptr [rdi + 8*r12 + 776], xmm0
	mov eax, dword ptr [r14 + 524]
	test eax, eax
	je .Le1940
	cmp dword ptr [r14 + 144], 1
	jne .Le1940
	inc dword ptr [rip + plugin_draw_block]
	cmp eax, 2
	jne .Le1a7d
	inc dword ptr [rip + luau_plugins_int_52fed20]
	test byte ptr [r14 + 24861], 32
	je .Le1a6e
	inc word ptr [rip + plugin_pass_state]
.Le1a6e:
	movzx eax, word ptr [r14 + 460]
	or word ptr [rip + luau_plugins_data_5305d02], ax
.Le1a7d:
	cmp dword ptr [rip + luau_plugins_data_52fba20], 0
	je .Le1cc0
	mov eax, dword ptr [r14 + 528]
	mov ecx, 72
	mov byte ptr [rdi + 8*r12 + 780], al
	mov edx, dword ptr [rip + plugin_draw_item_count]
	sub ecx, edx
	cmp eax, ecx
	ja .Le1ad6
	mov ecx, 4
	sub ecx, dword ptr [rip + plugin_draw_usage]
	cmp dword ptr [r14 + 8308], ecx
	ja .Le1ad6
	mov ecx, 4096
	sub ecx, dword ptr [rip + luau_plugins_data_5300b8c]
	cmp dword ptr [r14 + 8312], ecx
	jbe .Le1b70
.Le1ad6:
	mov byte ptr [rdi + 8*r12 + 781], 1
	cmp qword ptr [rip + running_plugin_script], r14
	jne .Le1b34
	mov esi, 128
	lea rdi, [rbp - 2592]
	lea rdx, [rip + aLua4uSHudFullF]
	mov rcx, r14
	xor eax, eax
	mov qword ptr [rip + running_plugin_script], 0
	call qword ptr [rip + snprintf_ptr]
	lea rdi, [rbp - 2592]
	call qword ptr [rip + plugin_log_function]
	lea rdi, [rip + plugin_thread]
	cmp byte ptr [rdi + 8*r12 + 781], 0
	je .Le1cc9
.Le1b34:
	movzx eax, word ptr [r14 + 25060]
	cmp ax, -1
	je .Le1b4c
	inc eax
	mov word ptr [r14 + 25060], ax
.Le1b4c:
	xor eax, eax
	jmp .Le1ccb
.Le1b53:
	cmp dword ptr [r14 + 528], 0
	je .Le191e
	cmp dword ptr [rip + luau_plugins_int_52f93a8], 0
	setne al
	jmp .Le1920
.Le1b70:
	imul rcx, rdx, 108
	mov qword ptr [rbp - 104], rdx
	imul rdx, rax, 108
	lea rsi, [r14 + 532]
	lea rdi, [rcx + rdi + 13144]
	mov qword ptr [rbp - 64], rcx
	call qword ptr [rip + memcpy_ptr]
	cmp dword ptr [r14 + 8308], 0
	je .Le1ca8
	mov eax, dword ptr [r14 + 528]
	mov r9d, dword ptr [rip + plugin_draw_usage]
	test eax, eax
	je .Le1c03
	mov rcx, qword ptr [rbp - 64]
	lea r8, [rip + plugin_thread]
	xor edx, edx
	lea rcx, [rcx + r8 + 13172]
	jmp .Le1bde
	.byte 0x0f,0x1f,0x40,0x00
.Le1bd0:
	inc rdx
	mov esi, eax
	add rcx, 108
	cmp rdx, rsi
	jae .Le1bf0
.Le1bde:
	cmp dword ptr [rcx - 28], 5
	jne .Le1bd0
	add dword ptr [rcx], r9d
	mov eax, dword ptr [r14 + 528]
	jmp .Le1bd0
.Le1bf0:
	cmp dword ptr [r14 + 8308], 0
	mov r10d, dword ptr [rip + luau_plugins_data_5300b8c]
	jne .Le1c11
	jmp .Le1c5c
.Le1c03:
	mov r10d, dword ptr [rip + luau_plugins_data_5300b8c]
	lea r8, [rip + plugin_thread]
.Le1c11:
	lea rax, [r14 + 8316]
	xor ecx, ecx
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.Le1c20:
	mov esi, dword ptr [rax + 8]
	lea edx, [r9 + rcx]
	inc rcx
	lea rdx, [rdx + 2*rdx]
	mov dword ptr [r8 + 4*rdx + 20936], esi
	add esi, r10d
	mov rdi, qword ptr [rax]
	add rax, 12
	mov qword ptr [r8 + 4*rdx + 20928], rdi
	mov dword ptr [r8 + 4*rdx + 20936], esi
	mov edx, dword ptr [r14 + 8308]
	cmp rcx, rdx
	jb .Le1c20
.Le1c5c:
	mov edx, dword ptr [r14 + 8312]
	mov eax, r10d
	lea rsi, [r14 + 8364]
	mov dword ptr [rbp - 64], r10d
	mov qword ptr [rbp - 56], r9
	lea rdi, [r8 + 4*rax + 20976]
	shl rdx, 2
	call qword ptr [rip + memcpy_ptr]
	vmovd xmm1, dword ptr [rbp - 56]
	vmovq xmm0, qword ptr [r14 + 8308]
	vpinsrd xmm1, xmm1, dword ptr [rbp - 64], 1
	vpaddd xmm0, xmm0, xmm1
	vmovq qword ptr [rip + plugin_draw_usage], xmm0
.Le1ca8:
	mov rax, qword ptr [rbp - 104]
	add eax, dword ptr [r14 + 528]
	lea rdi, [rip + plugin_thread]
	mov dword ptr [rip + plugin_draw_item_count], eax
.Le1cc0:
	mov byte ptr [rdi + 8*r12 + 781], 0
.Le1cc9:
	mov al, 1
.Le1ccb:
	movzx ecx, word ptr [r14 + 25060]
	cmp qword ptr [rip + luau_plugins_long_52f93a0], r14
	mov word ptr [rdi + 8*r12 + 782], cx
	sete dl
	mov ecx, dword ptr [rip + luau_plugins_data_52fba20]
	test ecx, ecx
	setne sil
	and sil, dl
	cmp sil, 1
	jne .Le1d04
	test al, al
	je .Le1d1a
	jmp .Le1911
.Le1d04:
	test ecx, ecx
	je .Le1d12
	test al, al
	jne .Le1933
	jmp .Le1d1a
.Le1d12:
	test al, al
	jne .Le1940
.Le1d1a:
	cmp dword ptr [r14 + 25056], 0
	jne .Le1940
	mov r8d, dword ptr [rip + plugin_draw_item_count]
	mov r9d, dword ptr [r14 + 528]
	mov eax, 72
	sub eax, r8d
	cmp r9d, eax
	jbe .Le1d6d
	sub rsp, 8
	mov esi, 180
	lea rdi, [rbp - 2592]
	lea rdx, [rip + aLua4uSHudFullU]
	mov rcx, r14
	xor eax, eax
	push 72
	call qword ptr [rip + snprintf_ptr]
	add rsp, 16
	jmp .Le1db6
.Le1d6d:
	mov r8d, dword ptr [rip + plugin_draw_usage]
	mov r10d, dword ptr [rip + luau_plugins_data_5300b8c]
	mov r9d, dword ptr [r14 + 8308]
	mov r11d, dword ptr [r14 + 8312]
	mov esi, 180
	lea rdi, [rbp - 2592]
	lea rdx, [rip + aLua4uSHudFullT]
	mov rcx, r14
	xor eax, eax
	push 4096
	push r11
	push r10
	push 4
	call qword ptr [rip + snprintf_ptr]
	add rsp, 32
.Le1db6:
	lea rdi, [rbp - 2592]
	call qword ptr [rip + plugin_log_function]
	lea rdi, [rip + plugin_thread]
	mov dword ptr [r14 + 25056], 1
	jmp .Le1940
.Le1dda:
	vmovdqa xmm8, xmmword ptr [rbp - 96]
	mov r12, qword ptr [rip + __error_ptr]
	cmp ebx, 86400
	mov eax, 86400
	cmovge ebx, eax
.Le1df4:
	vmovups ymm0, ymmword ptr [rbp - 480]
	lea rax, [rcx + 1023]
	mov qword ptr [rbp - 72], rcx
	xor r14d, r14d
	lea rcx, [rip + luau_plugins_data_52f9478]
	shr rax, 10
	mov dword ptr [rip + luau_plugins_int_52fbcd4], eax
	mov eax, dword ptr [rbp - 448]
	mov dword ptr [rip + luau_plugins_int_52fbf78], r15d
	mov dword ptr [rip + luau_plugins_int_52fbf7c], r13d
	mov dword ptr [rip + luau_plugins_int_52fbf80], ebx
	xor ebx, ebx
	xor r13d, r13d
	lea r15, [rip + plugin_runtime_table]
	mov dword ptr [rip + luau_plugins_int_52fbfa4], eax
	xor eax, eax
	vmovups ymmword ptr [rip + luau_plugins_block_52fbf84], ymm0
	jmp .Le1e73
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Le1e60:
	add rcx, 200
	add rax, 92
	cmp rax, 4416
	je .Le1ed0
.Le1e73:
	vmovdqu ymm0, ymmword ptr [rcx - 192]
	vmovdqu ymm2, ymmword ptr [rcx - 132]
	vmovdqu ymm1, ymmword ptr [rcx - 160]
	cmp qword ptr [rcx - 8], 0
	vmovdqu ymmword ptr [rax + rdi + 37420], ymm2
	vmovdqu ymmword ptr [rax + rdi + 37392], ymm1
	vmovdqu ymmword ptr [rax + rdi + 37360], ymm0
	je .Le1e60
	inc r13d
	cmp dword ptr [rcx], 1
	sbb ebx, -1
	cmp dword ptr [rcx - 180], 1
	sbb r14d, -1
	jmp .Le1e60
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Le1ed0:
	mov eax, dword ptr [rip + plugin_selected_script]
	cmp eax, r13d
	jne .Le1ef0
	cmp dword ptr [rip + luau_plugins_int_52fb93c], ebx
	jne .Le1ef0
	cmp dword ptr [rip + luau_plugins_int_52fb940], r14d
	je .Le1f76
.Le1ef0:
	test r13d, r13d
	je .Le1f06
	test eax, eax
	je .Le1f06
	mov rax, qword ptr [rbp - 48]
	cmp rax, qword ptr [rip + luau_plugins_long_52fb948]
	jb .Le1f76
.Le1f06:
	sub rsp, 8
	lea r12, [rbp - 2592]
	mov esi, 112
	lea rdx, [rip + aLua4uMapUUTrac]
	mov ecx, r13d
	mov r8d, 48
	mov r9d, r14d
	xor eax, eax
	mov rdi, r12
	push rbx
	vzeroupper
	call qword ptr [rip + snprintf_ptr]
	add rsp, 16
	mov rdi, r12
	mov r12, qword ptr [rip + __error_ptr]
	call qword ptr [rip + plugin_log_function]
	vmovdqa xmm8, xmmword ptr [rbp - 96]
	mov rax, qword ptr [rbp - 48]
	mov dword ptr [rip + plugin_selected_script], r13d
	mov dword ptr [rip + luau_plugins_int_52fb940], r14d
	mov dword ptr [rip + luau_plugins_int_52fb93c], ebx
	add rax, 250
	mov qword ptr [rip + luau_plugins_long_52fb948], rax
.Le1f76:
	mov eax, dword ptr [rip + luau_plugins_data_52fb9f4]
	lea rbx, [rbp - 2592]
	cmp eax, 9
	ja .Le1fd9
	mov ecx, 860
	bt ecx, eax
	jae .Le1fd9
	mov ecx, dword ptr [rip + plugin_output_value]
	mov r10d, dword ptr [rip + plugin_draw_item_count]
	mov r9, qword ptr [rbp - 72]
	mov esi, 128
	mov rdi, rbx
	lea rdx, [rip + aLua4uActiveUUV]
	mov r8d, 16
	xor eax, eax
	push 72
	push r10
	vzeroupper
	call qword ptr [rip + snprintf_ptr]
	add rsp, 16
	mov rdi, rbx
	call qword ptr [rip + plugin_log_function]
	vmovdqa xmm8, xmmword ptr [rbp - 96]
.Le1fd9:
	mov rdx, qword ptr [rbp - 48]
	cmp byte ptr [rip + luau_plugins_byte_52fbdd8], 0
	mov r13, qword ptr [rip + strlen_ptr]
	mov ecx, 0
	lea rax, [rdx + 250]
	cmovne rcx, rax
	mov qword ptr [rbp - 104], rcx
	mov dword ptr [rip + plugin_output_state], 2
.Le2009:
	mov edi, 2000
	cmp rdx, qword ptr [rbp - 104]
	jb .Le0595
	mov eax, dword ptr [rip + loaded_plugin_count]
	test rax, rax
	je .Le0590
	cmp eax, 4
	jae .Le2035
	xor ecx, ecx
	xor edx, edx
	jmp .Le2280
.Le2035:
	cmp eax, 16
	jae .Le2043
	xor ecx, ecx
	xor edx, edx
	jmp .Le21ea
.Le2043:
	mov edx, eax
	mov ecx, eax
	vpxor xmm0, xmm0, xmm0
	xor esi, esi
	vpxor xmm1, xmm1, xmm1
	vpxor xmm2, xmm2, xmm2
	vpxor xmm3, xmm3, xmm3
	shr edx, 4
	and ecx, -16
	shl rdx, 7
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Le2070:
	mov rdi, qword ptr [rsi + r15 + 802048]
	mov r8, qword ptr [rsi + r15 + 802056]
	mov r9, qword ptr [rsi + r15 + 802064]
	vmovd xmm4, dword ptr [rdi + 144]
	vpinsrd xmm4, xmm4, dword ptr [r8 + 144], 1
	mov r8, qword ptr [rsi + r15 + 802072]
	vpinsrd xmm4, xmm4, dword ptr [r9 + 144], 2
	mov r9, qword ptr [rsi + r15 + 802080]
	vpinsrd xmm4, xmm4, dword ptr [r8 + 144], 3
	vmovd xmm5, dword ptr [r9 + 144]
	mov r8, qword ptr [rsi + r15 + 802088]
	mov r9, qword ptr [rsi + r15 + 802096]
	vpinsrd xmm5, xmm5, dword ptr [r8 + 144], 1
	mov r8, qword ptr [rsi + r15 + 802104]
	vpinsrd xmm5, xmm5, dword ptr [r9 + 144], 2
	mov r9, qword ptr [rsi + r15 + 802112]
	vpcmpeqd xmm4, xmm8, xmm4
	vpsubd xmm0, xmm0, xmm4
	vpinsrd xmm5, xmm5, dword ptr [r8 + 144], 3
	vmovd xmm6, dword ptr [r9 + 144]
	mov r8, qword ptr [rsi + r15 + 802120]
	mov r9, qword ptr [rsi + r15 + 802128]
	vpinsrd xmm6, xmm6, dword ptr [r8 + 144], 1
	mov r8, qword ptr [rsi + r15 + 802136]
	vpinsrd xmm6, xmm6, dword ptr [r9 + 144], 2
	mov r9, qword ptr [rsi + r15 + 802144]
	vpcmpeqd xmm4, xmm8, xmm5
	vpsubd xmm1, xmm1, xmm4
	vpinsrd xmm6, xmm6, dword ptr [r8 + 144], 3
	vmovd xmm7, dword ptr [r9 + 144]
	mov r8, qword ptr [rsi + r15 + 802152]
	mov r9, qword ptr [rsi + r15 + 802160]
	vpinsrd xmm7, xmm7, dword ptr [r8 + 144], 1
	mov r8, qword ptr [rsi + r15 + 802168]
	sub rsi, -128
	vpinsrd xmm7, xmm7, dword ptr [r9 + 144], 2
	vpcmpeqd xmm4, xmm8, xmm6
	vpsubd xmm2, xmm2, xmm4
	vpinsrd xmm7, xmm7, dword ptr [r8 + 144], 3
	vpcmpeqd xmm4, xmm8, xmm7
	vpsubd xmm3, xmm3, xmm4
	cmp rdx, rsi
	jne .Le2070
	vpaddd xmm0, xmm1, xmm0
	vpaddd xmm1, xmm3, xmm2
	vpaddd xmm0, xmm1, xmm0
	vpshufd xmm1, xmm0, 238
	vpaddd xmm0, xmm0, xmm1
	vpshufd xmm1, xmm0, 85
	vpaddd xmm0, xmm0, xmm1
	vmovd edx, xmm0
	cmp ecx, eax
	je .Le229f
	test al, 12
	je .Le2280
.Le21ea:
	vmovd xmm0, edx
	mov rsi, rcx
	mov ecx, eax
	and ecx, -4
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Le2200:
	mov rdx, qword ptr [r15 + 8*rsi + 802048]
	mov rdi, qword ptr [r15 + 8*rsi + 802056]
	mov r8, qword ptr [r15 + 8*rsi + 802064]
	mov r9, qword ptr [r15 + 8*rsi + 802072]
	add rsi, 4
	vmovd xmm1, dword ptr [rdx + 144]
	vpinsrd xmm1, xmm1, dword ptr [rdi + 144], 1
	vpinsrd xmm1, xmm1, dword ptr [r8 + 144], 2
	vpinsrd xmm1, xmm1, dword ptr [r9 + 144], 3
	vpcmpeqd xmm1, xmm8, xmm1
	vpsubd xmm0, xmm0, xmm1
	cmp rcx, rsi
	jne .Le2200
	vpshufd xmm1, xmm0, 238
	vpaddd xmm0, xmm0, xmm1
	vpshufd xmm1, xmm0, 85
	vpaddd xmm0, xmm0, xmm1
	vmovd edx, xmm0
	cmp ecx, eax
	je .Le229f
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Le2280:
	mov rsi, qword ptr [r15 + 8*rcx + 802048]
	xor edi, edi
	cmp dword ptr [rsi + 144], 1
	sete dil
	inc rcx
	add edx, edi
	cmp rax, rcx
	jne .Le2280
.Le229f:
	mov edi, 16000
	test edx, edx
	jne .Le0595
	jmp .Le0590
.Le22b1:
	lea edx, [rcx - 16]
	cmp edx, 9
	ja .Le231a
	cmp dword ptr [r11 + 144], 1
	mov r15d, 4294967274
	jne .Le1320
	mov eax, 1
	shlx eax, eax, edx
	test dword ptr [r11 + 148], eax
	je .Le1320
	cmp dword ptr [rip + luau_plugins_data_52fba20], 0
	mov r15d, 4294967261
	je .Le1320
	cmp dword ptr [r11 + 476], 0
	mov r15d, 4294967280
	jne .Le1320
	mov dword ptr [r11 + 512], eax
	xor r15d, r15d
	jmp .Le1320
.Le231a:
	cmp ecx, 2
	je .Le2382
	cmp ecx, 4
	je .Le2382
	mov r15d, 4294967274
	cmp ecx, 3
	jne .Le1320
	mov rdi, r11
	xor esi, esi
	xor r15d, r15d
	call stop_plugin_script
	jmp .Le1320
.Le2345:
	mov r13, qword ptr [rip + strlen_ptr]
	mov r12, qword ptr [rip + __error_ptr]
	mov r14d, dword ptr [rbp - 48]
	mov r15d, 4294967291
	lea rbx, [rbp - 2592]
	jmp .Le1320
.Le2369:
	lea r10, [rip + plugin_runtime_table]
	cmp eax, 16
	jae .Le2410
	xor ecx, ecx
	xor edx, edx
	jmp .Le25aa
.Le2382:
	mov edx, dword ptr [r11 + 144]
	cmp ecx, 2
	jne .Le239a
	xor r15d, r15d
	cmp edx, 1
	je .Le1320
.Le239a:
	cmp edx, 1
	je .Le28d9
	cmp eax, 4
	jae .Le2683
	xor ecx, ecx
	xor edx, edx
	lea r10, [rip + plugin_runtime_table]
	jmp .Le28ab
.Le23bc:
	mov r13, qword ptr [rip + strlen_ptr]
	mov r12, qword ptr [rip + __error_ptr]
	lea rbx, [rbp - 2592]
	je .Le23e1
.Le23d3:
	call r12
	cmp dword ptr [rax], 2
	mov r15d, 4294967291
	jne .Le23fe
.Le23e1:
	mov rax, qword ptr [rbp - 224]
	mov edi, r14d
	mov dword ptr [rax + 400], 0
	call qword ptr [rip + fsync_ptr]
	xor r15d, r15d
.Le23fe:
	mov edi, r14d
	call qword ptr [rip + close_ptr]
	mov r14d, dword ptr [rbp - 48]
	jmp .Le1320
.Le2410:
	mov edx, eax
	mov ecx, eax
	vpxor xmm0, xmm0, xmm0
	xor esi, esi
	vpxor xmm1, xmm1, xmm1
	vpxor xmm2, xmm2, xmm2
	vpxor xmm3, xmm3, xmm3
	shr edx, 4
	and ecx, -16
	shl rdx, 7
.Le2430:
	mov rdi, qword ptr [rsi + r10 + 802048]
	mov r8, qword ptr [rsi + r10 + 802056]
	mov r9, qword ptr [rsi + r10 + 802064]
	vmovd xmm4, dword ptr [rdi + 144]
	vpinsrd xmm4, xmm4, dword ptr [r8 + 144], 1
	mov r8, qword ptr [rsi + r10 + 802072]
	vpinsrd xmm4, xmm4, dword ptr [r9 + 144], 2
	mov r9, qword ptr [rsi + r10 + 802080]
	vpinsrd xmm4, xmm4, dword ptr [r8 + 144], 3
	vmovd xmm5, dword ptr [r9 + 144]
	mov r8, qword ptr [rsi + r10 + 802088]
	mov r9, qword ptr [rsi + r10 + 802096]
	vpinsrd xmm5, xmm5, dword ptr [r8 + 144], 1
	mov r8, qword ptr [rsi + r10 + 802104]
	vpinsrd xmm5, xmm5, dword ptr [r9 + 144], 2
	mov r9, qword ptr [rsi + r10 + 802112]
	vpcmpeqd xmm4, xmm8, xmm4
	vpsubd xmm0, xmm0, xmm4
	vpinsrd xmm5, xmm5, dword ptr [r8 + 144], 3
	vmovd xmm6, dword ptr [r9 + 144]
	mov r8, qword ptr [rsi + r10 + 802120]
	mov r9, qword ptr [rsi + r10 + 802128]
	vpinsrd xmm6, xmm6, dword ptr [r8 + 144], 1
	mov r8, qword ptr [rsi + r10 + 802136]
	vpinsrd xmm6, xmm6, dword ptr [r9 + 144], 2
	mov r9, qword ptr [rsi + r10 + 802144]
	vpcmpeqd xmm4, xmm8, xmm5
	vpsubd xmm1, xmm1, xmm4
	vpinsrd xmm6, xmm6, dword ptr [r8 + 144], 3
	vmovd xmm7, dword ptr [r9 + 144]
	mov r8, qword ptr [rsi + r10 + 802152]
	mov r9, qword ptr [rsi + r10 + 802160]
	vpinsrd xmm7, xmm7, dword ptr [r8 + 144], 1
	mov r8, qword ptr [rsi + r10 + 802168]
	sub rsi, -128
	vpinsrd xmm7, xmm7, dword ptr [r9 + 144], 2
	vpcmpeqd xmm4, xmm8, xmm6
	vpsubd xmm2, xmm2, xmm4
	vpinsrd xmm7, xmm7, dword ptr [r8 + 144], 3
	vpcmpeqd xmm4, xmm8, xmm7
	vpsubd xmm3, xmm3, xmm4
	cmp rdx, rsi
	jne .Le2430
	vpaddd xmm0, xmm1, xmm0
	vpaddd xmm1, xmm3, xmm2
	vpaddd xmm0, xmm1, xmm0
	vpshufd xmm1, xmm0, 238
	vpaddd xmm0, xmm0, xmm1
	vpshufd xmm1, xmm0, 85
	vpaddd xmm0, xmm0, xmm1
	vmovd edx, xmm0
	cmp ecx, eax
	je .Le265f
	test al, 12
	je .Le2640
.Le25aa:
	vmovd xmm0, edx
	mov rsi, rcx
	mov ecx, eax
	and ecx, -4
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Le25c0:
	mov rdx, qword ptr [r10 + 8*rsi + 802048]
	mov rdi, qword ptr [r10 + 8*rsi + 802056]
	mov r8, qword ptr [r10 + 8*rsi + 802064]
	mov r9, qword ptr [r10 + 8*rsi + 802072]
	add rsi, 4
	vmovd xmm1, dword ptr [rdx + 144]
	vpinsrd xmm1, xmm1, dword ptr [rdi + 144], 1
	vpinsrd xmm1, xmm1, dword ptr [r8 + 144], 2
	vpinsrd xmm1, xmm1, dword ptr [r9 + 144], 3
	vpcmpeqd xmm1, xmm8, xmm1
	vpsubd xmm0, xmm0, xmm1
	cmp rcx, rsi
	jne .Le25c0
	vpshufd xmm1, xmm0, 238
	vpaddd xmm0, xmm0, xmm1
	vpshufd xmm1, xmm0, 85
	vpaddd xmm0, xmm0, xmm1
	vmovd edx, xmm0
	cmp ecx, eax
	je .Le265f
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Le2640:
	mov rsi, qword ptr [r10 + 8*rcx + 802048]
	xor edi, edi
	cmp dword ptr [rsi + 144], 1
	sete dil
	inc rcx
	add edx, edi
	cmp rax, rcx
	jne .Le2640
.Le265f:
	mov r15d, 4294967280
	cmp edx, 15
	ja .Le1320
	mov rdi, r11
	mov esi, 1
	call load_plugin_script
	xor r15d, r15d
	jmp .Le1320
.Le2683:
	lea r10, [rip + plugin_runtime_table]
	cmp eax, 16
	jae .Le2698
	xor ecx, ecx
	xor edx, edx
	jmp .Le282e
.Le2698:
	mov edx, eax
	mov ecx, eax
	vpxor xmm0, xmm0, xmm0
	xor esi, esi
	vpxor xmm1, xmm1, xmm1
	vpxor xmm2, xmm2, xmm2
	vpxor xmm3, xmm3, xmm3
	shr edx, 4
	and ecx, -16
	shl rdx, 7
.Le26b8:
	mov rdi, qword ptr [rsi + r10 + 802048]
	mov r8, qword ptr [rsi + r10 + 802056]
	mov r9, qword ptr [rsi + r10 + 802064]
	vmovd xmm4, dword ptr [rdi + 144]
	vpinsrd xmm4, xmm4, dword ptr [r8 + 144], 1
	mov r8, qword ptr [rsi + r10 + 802072]
	vpinsrd xmm4, xmm4, dword ptr [r9 + 144], 2
	mov r9, qword ptr [rsi + r10 + 802080]
	vpinsrd xmm4, xmm4, dword ptr [r8 + 144], 3
	vmovd xmm5, dword ptr [r9 + 144]
	mov r8, qword ptr [rsi + r10 + 802088]
	mov r9, qword ptr [rsi + r10 + 802096]
	vpinsrd xmm5, xmm5, dword ptr [r8 + 144], 1
	mov r8, qword ptr [rsi + r10 + 802104]
	vpinsrd xmm5, xmm5, dword ptr [r9 + 144], 2
	mov r9, qword ptr [rsi + r10 + 802112]
	vpcmpeqd xmm4, xmm8, xmm4
	vpsubd xmm0, xmm0, xmm4
	vpinsrd xmm5, xmm5, dword ptr [r8 + 144], 3
	vmovd xmm6, dword ptr [r9 + 144]
	mov r8, qword ptr [rsi + r10 + 802120]
	mov r9, qword ptr [rsi + r10 + 802128]
	vpinsrd xmm6, xmm6, dword ptr [r8 + 144], 1
	mov r8, qword ptr [rsi + r10 + 802136]
	vpinsrd xmm6, xmm6, dword ptr [r9 + 144], 2
	mov r9, qword ptr [rsi + r10 + 802144]
	vpcmpeqd xmm4, xmm8, xmm5
	vpsubd xmm1, xmm1, xmm4
	vpinsrd xmm6, xmm6, dword ptr [r8 + 144], 3
	vmovd xmm7, dword ptr [r9 + 144]
	mov r8, qword ptr [rsi + r10 + 802152]
	mov r9, qword ptr [rsi + r10 + 802160]
	vpinsrd xmm7, xmm7, dword ptr [r8 + 144], 1
	mov r8, qword ptr [rsi + r10 + 802168]
	sub rsi, -128
	vpinsrd xmm7, xmm7, dword ptr [r9 + 144], 2
	vpcmpeqd xmm4, xmm8, xmm6
	vpsubd xmm2, xmm2, xmm4
	vpinsrd xmm7, xmm7, dword ptr [r8 + 144], 3
	vpcmpeqd xmm4, xmm8, xmm7
	vpsubd xmm3, xmm3, xmm4
	cmp rdx, rsi
	jne .Le26b8
	vpaddd xmm0, xmm1, xmm0
	vpaddd xmm1, xmm3, xmm2
	vpaddd xmm0, xmm1, xmm0
	vpshufd xmm1, xmm0, 238
	vpaddd xmm0, xmm0, xmm1
	vpshufd xmm1, xmm0, 85
	vpaddd xmm0, xmm0, xmm1
	vmovd edx, xmm0
	cmp ecx, eax
	je .Le28ca
	test al, 12
	je .Le28ab
.Le282e:
	vmovd xmm0, edx
	mov rsi, rcx
	mov ecx, eax
	and ecx, -4
.Le283a:
	mov rdx, qword ptr [r10 + 8*rsi + 802048]
	mov rdi, qword ptr [r10 + 8*rsi + 802056]
	mov r8, qword ptr [r10 + 8*rsi + 802064]
	mov r9, qword ptr [r10 + 8*rsi + 802072]
	add rsi, 4
	vmovd xmm1, dword ptr [rdx + 144]
	vpinsrd xmm1, xmm1, dword ptr [rdi + 144], 1
	vpinsrd xmm1, xmm1, dword ptr [r8 + 144], 2
	vpinsrd xmm1, xmm1, dword ptr [r9 + 144], 3
	vpcmpeqd xmm1, xmm8, xmm1
	vpsubd xmm0, xmm0, xmm1
	cmp rcx, rsi
	jne .Le283a
	vpshufd xmm1, xmm0, 238
	vpaddd xmm0, xmm0, xmm1
	vpshufd xmm1, xmm0, 85
	vpaddd xmm0, xmm0, xmm1
	vmovd edx, xmm0
	cmp ecx, eax
	je .Le28ca
.Le28ab:
	mov rsi, qword ptr [r10 + 8*rcx + 802048]
	xor edi, edi
	cmp dword ptr [rsi + 144], 1
	sete dil
	inc rcx
	add edx, edi
	cmp rax, rcx
	jne .Le28ab
.Le28ca:
	mov r15d, 4294967280
	cmp edx, 15
	ja .Le1320
.Le28d9:
	mov rdi, r11
	xor esi, esi
	xor r15d, r15d
	call load_plugin_script
	jmp .Le1320
	int3
	int3
	int3
	int3
	int3
	.size luau_plugin_thread, . - luau_plugin_thread
.endif

// Copies the finished plugin output block if one is ready.
.ifndef FROM_C_take_plugin_output
	.section .text.take_plugin_output,"ax",@progbits
	.globl take_plugin_output
	.type take_plugin_output,@function
take_plugin_output:
	mov ecx, dword ptr [rip + plugin_output_state]
	xor eax, eax
	cmp ecx, 2
	jne .Le2923
	push rbp
	mov rbp, rsp
	lea rsi, [rip + plugin_output_block]
	mov edx, 41012
	call qword ptr [rip + memcpy_ptr]
	mov eax, 1
	mov dword ptr [rip + plugin_output_state], 0
	pop rbp
.Le2923:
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
	.size take_plugin_output, . - take_plugin_output
.endif

// Stops the plugin thread and clears its state.
.ifndef FROM_C_stop_plugin_thread
	.section .text.stop_plugin_thread,"ax",@progbits
	.globl stop_plugin_thread
	.type stop_plugin_thread,@function
stop_plugin_thread:
	cmp dword ptr [rip + is_plugin_thread_started], 0
	je .Le298b
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov dword ptr [rip + is_plugin_thread_stopping], 1
	xor esi, esi
	lea rbx, [rip + plugin_thread]
	mov rdi, qword ptr [rip + plugin_thread]
	call qword ptr [rip + pthread_join_ptr]
	mov r14, qword ptr [rip + memset_ptr]
	lea rdi, [rip + plugin_runtime_table]
	mov edx, 812840
	xor esi, esi
	call r14
	mov edx, 41784
	mov rdi, rbx
	xor esi, esi
	mov rax, r14
	pop rbx
	pop r14
	pop rbp
	jmp rax
.Le298b:
	ret
	int3
	int3
	int3
	int3
	.size stop_plugin_thread, . - stop_plugin_thread
.endif

// Stops one script, releases what it holds and logs the reason.
.ifndef FROM_C_stop_plugin_script
	.section .text.stop_plugin_script,"ax",@progbits
	.globl stop_plugin_script
	.type stop_plugin_script,@function
stop_plugin_script:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 184
	cmp qword ptr [rdi + 408], 0
	mov r14d, esi
	mov rbx, rdi
	je .Le2a2e
	cmp dword ptr [rbx + 516], 0
	mov r15, qword ptr [rbx + 25040]
	je .Le29cf
	mov rdi, rbx
	.byte 0x67,0xe8,0x33,0xa3,0x84,0x00
	jmp .Le29d8
.Le29cf:
	mov rdi, rbx
	.byte 0x67,0xe8,0xd8,0x3c,0x00,0x00
.Le29d8:
	cmp dword ptr [rbx + 516], 0
	lea r12, [rbp - 224]
	lea rax, [rip + aLuau_0]
	lea r8, [rip + luau_plugins_data_aa974a]
	lea rdx, [rip + aLua4uSSStopped]
	mov esi, 180
	mov rcx, rbx
	mov r9, r15
	mov rdi, r12
	cmove r8, rax
	xor eax, eax
	push qword ptr [rbx + 25040]
	push qword ptr [rbx + 25048]
	call qword ptr [rip + snprintf_ptr]
	add rsp, 16
	mov rdi, r12
	call qword ptr [rip + plugin_log_function]
.Le2a2e:
	cmp qword ptr [rip + running_plugin_script], rbx
	jne .Le2a42
	mov qword ptr [rip + running_plugin_script], 0
.Le2a42:
	xor eax, eax
	lea rcx, [rip + plugin_runtime_table]
	vxorps xmm0, xmm0, xmm0
	mov dword ptr [rbx + 456], 0
	mov word ptr [rbx + 460], 0
	jmp .Le2a7e
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Le2a70:
	add rax, 200
	cmp rax, 9600
	je .Le2ac0
.Le2a7e:
	cmp qword ptr [rax + rcx + 803280], rbx
	jne .Le2a70
	lea rdx, [rax + rcx + 803096]
	vmovups ymmword ptr [rdx + 160], ymm0
	vmovups ymmword ptr [rdx + 128], ymm0
	vmovups ymmword ptr [rdx + 96], ymm0
	vmovups ymmword ptr [rdx + 64], ymm0
	vmovups ymmword ptr [rdx + 32], ymm0
	vmovups ymmword ptr [rdx], ymm0
	mov qword ptr [rdx + 192], 0
	jmp .Le2a70
.Le2ac0:
	mov rdi, qword ptr [rbx + 25016]
	mov r15, qword ptr [rip + free_ptr]
	vzeroupper
	call r15
	mov rdi, qword ptr [rbx + 25008]
	call r15
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [rbx + 25000], ymm0
	vmovups ymmword ptr [rbx + 24968], ymm0
	vmovups ymmword ptr [rbx + 24936], ymm0
	vmovups ymmword ptr [rbx + 24904], ymm0
	vmovups ymmword ptr [rbx + 24872], ymm0
	mov dword ptr [rbx + 25056], 0
	mov qword ptr [rbx + 25040], 0
	cmp r14d, 3
	je .Le2b30
	mov qword ptr [rbx + 25048], 0
.Le2b30:
	lea rdi, [rbx + 528]
	mov edx, 24340
	xor esi, esi
	mov word ptr [rbx + 25060], 0
	mov qword ptr [rbx + 392], 0
	mov dword ptr [rbx + 144], r14d
	mov qword ptr [rbx + 520], 0
	mov dword ptr [rbx + 512], 0
	vmovups ymmword ptr [rbx + 308], ymm0
	vmovups ymmword ptr [rbx + 148], ymm0
	vmovups ymmword ptr [rbx + 180], ymm0
	vmovups ymmword ptr [rbx + 212], ymm0
	vmovups ymmword ptr [rbx + 244], ymm0
	vmovups ymmword ptr [rbx + 276], ymm0
	vmovups ymmword ptr [rbx + 328], ymm0
	vzeroupper
	call qword ptr [rip + memset_ptr]
	mov eax, r14d
	lea rcx, [rip + jpt_E2BD4]
	vxorps xmm0, xmm0, xmm0
	movsxd rax, dword ptr [rcx + 4*rax]
	vmovups ymmword ptr [rbx + 464], ymm0
	vmovups ymmword ptr [rbx + 480], ymm0
	add rax, rcx
	jmp rax
	mov byte ptr [rbx + 64], 0
	cmp qword ptr [rip + plugin_toast_owner], rbx
	jne .Le2bea
.Le2be3:
	mov byte ptr [rip + has_plugin_toast_been_muted], 0
.Le2bea:
	add rsp, 184
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
	movzx eax, byte ptr [rbx + 64]
	lea r14, [rbx + 64]
	test al, al
	jne .Le2c28
	movabs rax, 34184295084289312
	mov qword ptr [r14 + 6], rax
	movabs rax, 7863397576860792143
	mov qword ptr [r14], rax
	mov al, 79
.Le2c28:
	mov r13, qword ptr [rip + memchr_ptr]
	lea r12, [rbx + 65]
	lea r15, [rip + luau_plugins_text_a966ea]
	jmp .Le2c52
	.byte 0x0f,0x1f,0x40,0x00
.Le2c40:
	mov byte ptr [r12 - 1], 32
.Le2c46:
	movzx eax, byte ptr [r12]
	inc r12
	test al, al
	je .Le2c6e
.Le2c52:
	cmp al, 32
	jb .Le2c40
	movsx esi, al
	mov edx, 5
	mov rdi, r15
	vzeroupper
	call r13
	test rax, rax
	jne .Le2c40
	jmp .Le2c46
.Le2c6e:
	lea r15, [rbp - 224]
	lea rdx, [rip + aLua4uSS]
	mov esi, 180
	mov rcx, rbx
	mov r8, r14
	xor eax, eax
	mov rdi, r15
	vzeroupper
	call qword ptr [rip + snprintf_ptr]
	mov rdi, r15
	call qword ptr [rip + plugin_log_function]
	cmp qword ptr [rip + plugin_toast_owner], rbx
	jne .Le2bea
	jmp .Le2be3
	.size stop_plugin_script, . - stop_plugin_script
.endif

// Reads a plugin's source and manifest, applies permissions and starts it.
.ifndef FROM_C_load_plugin_script
	.section .text.load_plugin_script,"ax",@progbits
	.globl load_plugin_script
	.type load_plugin_script,@function
load_plugin_script:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 568
	mov ebx, esi
	xor esi, esi
	mov r13, rdi
	call stop_plugin_script
	vpxor xmm0, xmm0, xmm0
	lea rsi, [rbp - 176]
	mov edi, 4
	vmovdqa xmmword ptr [rbp - 176], xmm0
	call qword ptr [rip + clock_gettime_ptr]
	movabs rax, 2361183241434822607
	imul rcx, qword ptr [rbp - 176], 1000000
	mov rdi, qword ptr [rip + plugin_load_serial]
	mov esi, 47
	imul qword ptr [rbp - 168]
	mov rax, rdx
	sar rdx, 7
	shr rax, 63
	add rdx, rax
	add rdx, rcx
	lea rcx, [rdi + 1]
	cmp rdx, rdi
	mov rdi, r13
	cmova rcx, rdx
	mov qword ptr [rip + plugin_load_serial], rcx
	mov qword ptr [r13 + 25032], rcx
	call qword ptr [rip + strchr_ptr]
	mov qword ptr [rbp - 64], r13
	mov dword ptr [rbp - 136], ebx
	test rax, rax
	je .Le2dd6
	sub eax, r13d
	lea r14, [rbp - 608]
	lea rdx, [rip + aDataLeonidaPlu_2]
	mov esi, 93
	mov r8, r13
	mov ecx, eax
	mov rdi, r14
	xor eax, eax
	call qword ptr [rip + snprintf_ptr]
	mov rdi, r14
	mov esi, 131328
	xor eax, eax
	call qword ptr [rip + open_ptr]
	test eax, eax
	js .Le2e63
	mov r15d, eax
	mov edi, eax
	lea rsi, [rip + aInitLuau]
	mov edx, 260
	xor eax, eax
	.byte 0x67,0xe8,0x91,0x0b,0xf9,0xff
	mov r13d, eax
	call qword ptr [rip + __error_ptr]
	xor r12d, r12d
	sub r12d, dword ptr [rax]
	mov edi, r15d
	call qword ptr [rip + close_ptr]
	test r13d, r13d
	jns .Le2e15
	xor ebx, ebx
	xor r15d, r15d
	jmp .Le3265
.Le2dd6:
	lea r14, [rbp - 608]
	lea rdx, [rip + aDataLeonidaPlu_1]
	mov esi, 93
	mov rcx, r13
	xor eax, eax
	xor r15d, r15d
	mov rdi, r14
	call qword ptr [rip + snprintf_ptr]
	mov rdi, r14
	mov esi, 260
	xor eax, eax
	call qword ptr [rip + open_ptr]
	test eax, eax
	js .Le3001
	mov r13d, eax
.Le2e15:
	lea rsi, [rbp - 464]
	mov edi, r13d
	call qword ptr [rip + fstat_ptr]
	xor r15d, r15d
	mov r12d, 4294967274
	test eax, eax
	jne .Le2e5c
	cmp word ptr [rbp - 456], 36863
	jg .Le2e5c
	mov rbx, qword ptr [rbp - 392]
	cmp rbx, 1048576
	jle .Le3014
	mov r12d, 4294967269
	jmp .Le322d
.Le2e5c:
	xor ebx, ebx
	jmp .Le325c
.Le2e63:
	call qword ptr [rip + __error_ptr]
	xor r12d, r12d
	sub r12d, dword ptr [rax]
	xor ebx, ebx
	xor r15d, r15d
	test r12d, r12d
	jne .Le3272
.Le2e7d:
	lea rsi, [rbp - 464]
	mov edi, 4
	call qword ptr [rip + clock_gettime_ptr]
	movabs rax, 4835703278458516699
	imul rcx, qword ptr [rbp - 464], 1000
	imul qword ptr [rbp - 456]
	mov rax, rdx
	sar rdx, 18
	shr rax, 63
	add rdx, rax
	add rdx, rcx
	mov qword ptr [r13 + 416], rdx
	mov qword ptr [r13 + 424], 0
	cmp rbx, 3
	jb .Le2ef1
	movzx eax, word ptr [r15]
	movzx ecx, byte ptr [r15 + 2]
	xor eax, 48111
	xor ecx, 191
	or cx, ax
	je .Le3077
.Le2ef1:
	mov r13, r15
.Le2ef4:
	lea rsi, [rip + aLeonidasdkStor]
	mov edx, 23
	mov rdi, r13
	call qword ptr [rip + strncmp_ptr]
	mov r14d, 2
	test eax, eax
	je .Le2f4a
	lea rsi, [rip + aLeonidasdkCanv]
	mov edx, 24
	mov rdi, r13
	call qword ptr [rip + strncmp_ptr]
	test eax, eax
	je .Le2f4a
	lea rsi, [rip + aLeonidasdkHudV]
	mov edx, 21
	mov rdi, r13
	call qword ptr [rip + strncmp_ptr]
	xor r14d, r14d
	test eax, eax
	sete r14b
.Le2f4a:
	cmp dword ptr [rip + plugin_snapshot_header], 1161909580
	lea r12, [rip + aPermissionChec]
	jne .Le2fce
	vmovaps ymm0, ymmword ptr [rip + block_ae98e0]
	mov dword ptr [rbp - 116], r14d
	lea r14, [rbp - 464]
	lea rsi, [rip + aAbc]
	mov edx, 3
	mov qword ptr [rbp - 464], 0
	mov dword ptr [rbp - 360], 0
	mov rdi, r14
	vmovups ymmword ptr [rbp - 456], ymm0
	vzeroupper
	call sha256_update
	lea rsi, [rbp - 608]
	mov rdi, r14
	call sha256_final
	vmovdqu ymm0, ymmword ptr [rbp - 608]
	vpxor ymm0, ymm0, ymmword ptr [rip + luau_plugins_block_aea880]
	vptest ymm0, ymm0
	je .Le3084
.Le2fce:
	mov rdi, r15
	vzeroupper
	call qword ptr [rip + free_ptr]
	mov rbx, qword ptr [rbp - 64]
	lea rdx, [rip + aS]
	mov esi, 80
	mov rcx, r12
	xor eax, eax
	lea rdi, [rbx + 64]
	call qword ptr [rip + snprintf_ptr]
	mov rdi, rbx
	jmp .Le32a8
.Le3001:
	call qword ptr [rip + __error_ptr]
	xor r12d, r12d
	sub r12d, dword ptr [rax]
	xor ebx, ebx
	jmp .Le3265
.Le3014:
	lea rdi, [rbx + 1]
	call qword ptr [rip + malloc_ptr]
	test rax, rax
	je .Le3227
	mov qword ptr [rbp - 48], rbx
	mov rbx, rax
	xor r15d, r15d
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Le3040:
	mov rdx, qword ptr [rbp - 48]
	sub rdx, r15
	jbe .Le3234
	lea r14, [rbx + r15]
	mov edi, r13d
	mov rsi, r14
	call qword ptr [rip + read_ptr]
	add r15, rax
	test rax, rax
	jg .Le3040
	mov byte ptr [r14], 0
	mov r12d, 4294967291
	mov r15, rbx
	jmp .Le3258
.Le3077:
	lea r13, [r15 + 3]
	add rbx, -3
	jmp .Le2ef4
.Le3084:
	mov eax, dword ptr [rbp - 116]
	test eax, eax
	je .Le32c4
	mov qword ptr [rbp - 112], r13
	cmp eax, 2
	jne .Le32ef
	lea rsi, [rip + aLocalConfigReg]
	mov rdi, r13
	vzeroupper
	call qword ptr [rip + strstr_ptr]
	lea r12, [rip + aInvalidSdkPerm]
	test rax, rax
	je .Le2fce
	lea r14, [rax + 1]
	lea rsi, [rip + aLocalConfigReg]
	mov r13, rax
	mov rdi, r14
	call qword ptr [rip + strstr_ptr]
	test rax, rax
	jne .Le2fce
	mov rdi, r14
	mov esi, 10
	call qword ptr [rip + strchr_ptr]
	mov r14, rax
	test rax, rax
	jne .Le3104
	mov rdi, r13
	call qword ptr [rip + strlen_ptr]
	mov r14, r13
	add r14, rax
.Le3104:
	lea rsi, [rip + aGrants]
	mov rdi, r13
	call qword ptr [rip + strstr_ptr]
	test rax, rax
	je .Le2fce
	lea rsi, [rip + aManifest]
	mov rdi, rax
	mov qword ptr [rbp - 48], r14
	mov qword ptr [rbp - 56], rax
	call qword ptr [rip + strstr_ptr]
	test rax, rax
	je .Le2fce
	lea rsi, [rip + aPermissions]
	mov rdi, rax
	mov r14, rax
	call qword ptr [rip + strstr_ptr]
	test rax, rax
	setne dl
	cmp rax, qword ptr [rbp - 48]
	setb cl
	and cl, dl
	cmp cl, 1
	jne .Le2fce
	mov qword ptr [rbp - 104], rax
	mov rax, qword ptr [rbp - 56]
	lea rdx, [rbp - 144]
	mov rsi, r14
	lea rdi, [rax + 12]
	call is_flat_json_object
	test eax, eax
	je .Le2fce
	mov rdi, qword ptr [rbp - 104]
	mov rsi, qword ptr [rbp - 48]
	lea rdx, [rbp - 464]
	add rdi, 16
	call is_flat_json_object
	test eax, eax
	je .Le2fce
	mov r14d, dword ptr [rbp - 464]
	mov eax, dword ptr [rbp - 144]
	cmp r14d, eax
	setne cl
	and eax, 65600
	cmp eax, 65536
	sete al
	or al, cl
	jne .Le2fce
	test r14d, 786432
	setne al
	test r14b, 32
	sete cl
	test al, cl
	jne .Le2fce
	lea rsi, [rip + aWorldAdvance]
	mov rdi, r13
	call qword ptr [rip + strstr_ptr]
	mov ecx, r14d
	or ecx, 131072
	cmp rax, qword ptr [rbp - 56]
	cmovae ecx, r14d
	test rax, rax
	mov al, 1
	cmove ecx, r14d
	test r14b, 16
	mov dword ptr [rbp - 104], eax
	cmove ecx, r14d
	jmp .Le32fb
.Le3227:
	mov r12d, 4294967284
.Le322d:
	xor r15d, r15d
	xor ebx, ebx
	jmp .Le325c
.Le3234:
	mov rdi, rbx
	xor esi, esi
	mov rdx, r15
	mov byte ptr [rbx + r15], 0
	mov r15, rbx
	call qword ptr [rip + memchr_ptr]
	test rax, rax
	jne .Le3258
	cmp byte ptr [r15], 27
	je .Le3258
	xor r12d, r12d
.Le3258:
	mov rbx, qword ptr [rbp - 48]
.Le325c:
	mov edi, r13d
	call qword ptr [rip + close_ptr]
.Le3265:
	mov r13, qword ptr [rbp - 64]
	test r12d, r12d
	je .Le2e7d
.Le3272:
	neg r12d
	lea r14, [r13 + 64]
	mov edi, r12d
	call qword ptr [rip + strerror_ptr]
	mov rcx, rax
	lea rdx, [rip + aCannotReadSour]
	mov esi, 80
	mov rdi, r14
	xor eax, eax
	call qword ptr [rip + snprintf_ptr]
	mov rdi, r15
	call qword ptr [rip + free_ptr]
.Le32a5:
	mov rdi, r13
.Le32a8:
	mov esi, 3
	call stop_plugin_script
.Le32b2:
	add rsp, 568
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.Le32c4:
	lea rsi, [rip + aLeonidasdk]
	mov edx, 14
	mov rdi, r13
	vzeroupper
	call qword ptr [rip + strncmp_ptr]
	test eax, eax
	je .Le3437
	mov ecx, 1048576
	mov qword ptr [rbp - 112], r13
	jmp .Le32f4
.Le32ef:
	mov ecx, 32
.Le32f4:
	mov dword ptr [rbp - 104], 0
.Le32fb:
	vmovdqa ymm0, ymmword ptr [rip + block_ae98e0]
	mov r13, rbx
	mov r14d, ecx
	lea r12, [rbp - 608]
	lea rsi, [rip + aLua4uV14]
	mov edx, 10
	mov qword ptr [rbp - 608], 0
	mov dword ptr [rbp - 504], 0
	mov qword ptr [rbp - 56], r15
	mov dword ptr [rbp - 140], ecx
	sub r13, r15
	add r13, qword ptr [rbp - 112]
	or r14d, 2097152
	mov rdi, r12
	mov dword ptr [rbp - 148], r14d
	vmovdqu ymmword ptr [rbp - 600], ymm0
	vzeroupper
	call sha256_update
	mov r15, qword ptr [rbp - 64]
	mov rdi, r15
	call qword ptr [rip + strlen_ptr]
	lea rdx, [rax + 1]
	mov rdi, r12
	mov rsi, r15
	mov qword ptr [rbp - 128], rax
	call sha256_update
	lea rsi, [rbp - 148]
	mov edx, 4
	mov rdi, r12
	call sha256_update
	mov rsi, qword ptr [rbp - 56]
	mov rdi, r12
	mov rdx, r13
	call sha256_update
	lea rsi, [rbp - 496]
	mov rdi, r12
	call sha256_final
	cmp dword ptr [rbp - 136], 0
	je .Le33e6
	vmovdqu ymm0, ymmword ptr [r15 + 360]
	vpxor ymm0, ymm0, ymmword ptr [rbp - 496]
	vptest ymm0, ymm0
	je .Le3443
	mov r15, qword ptr [rbp - 56]
	lea r12, [rip + aScriptChangedS]
	jmp .Le2fce
.Le33e6:
	mov r13d, r14d
	call open_plugin_config_dir
	lea rdx, [rbp - 496]
	mov edi, eax
	mov rsi, r15
	mov r14d, eax
	call check_plugin_file_hash
	mov r12d, eax
	test r14d, r14d
	js .Le3413
	mov edi, r14d
	call qword ptr [rip + close_ptr]
.Le3413:
	mov rsi, qword ptr [rbp - 112]
	test r12d, r12d
	je .Le3980
	mov r14, qword ptr [rbp - 56]
	mov r15, qword ptr [rbp - 64]
	mov eax, 1
	mov ecx, 400
	jmp .Le39c6
.Le3437:
	lea r12, [rip + aUnknownSdkForm]
	jmp .Le2fce
.Le3443:
	vmovaps ymm0, ymmword ptr [rip + block_ae98e0]
	mov rdx, qword ptr [rbp - 128]
	lea r14, [rbp - 464]
	mov rsi, r15
	mov qword ptr [rbp - 464], 0
	mov dword ptr [rbp - 360], 0
	mov qword ptr [rbp - 48], rbx
	mov rdi, r14
	vmovups ymmword ptr [rbp - 456], ymm0
	vzeroupper
	call sha256_update
	lea rsi, [rbp - 96]
	mov rdi, r14
	call sha256_final
	movzx r15d, byte ptr [rbp - 80]
	lea r13, [rip + a0123456789abcd]
	movzx r14d, byte ptr [rbp - 79]
	movzx ebx, byte ptr [rbp - 78]
	movzx r11d, byte ptr [rbp - 77]
	movzx r10d, byte ptr [rbp - 76]
	movzx r9d, byte ptr [rbp - 75]
	movzx r8d, byte ptr [rbp - 74]
	movzx edi, byte ptr [rbp - 73]
	movzx esi, byte ptr [rbp - 72]
	movzx edx, byte ptr [rbp - 71]
	movzx ecx, byte ptr [rbp - 70]
	movzx r12d, byte ptr [rbp - 91]
	mov eax, r15d
	mov qword ptr [rbp - 136], r14
	mov qword ptr [rbp - 320], r11
	mov qword ptr [rbp - 312], r10
	mov qword ptr [rbp - 304], r9
	mov qword ptr [rbp - 296], r8
	mov qword ptr [rbp - 288], rdi
	mov qword ptr [rbp - 280], rsi
	mov qword ptr [rbp - 272], rdx
	mov qword ptr [rbp - 264], rcx
	mov qword ptr [rbp - 128], rbx
	and r15d, 15
	shr eax, 4
	movzx eax, byte ptr [rax + r13]
	vmovd xmm0, eax
	mov eax, r14d
	movzx r14d, byte ptr [rbp - 90]
	shr eax, 4
	vpinsrb xmm0, xmm0, byte ptr [rax + r13], 1
	mov eax, ebx
	shr eax, 4
	vpinsrb xmm0, xmm0, byte ptr [rax + r13], 2
	mov eax, r11d
	movzx r11d, byte ptr [rbp - 89]
	shr eax, 4
	vpinsrb xmm0, xmm0, byte ptr [rax + r13], 3
	mov eax, r10d
	movzx r10d, byte ptr [rbp - 88]
	shr eax, 4
	vpinsrb xmm0, xmm0, byte ptr [rax + r13], 4
	mov eax, r9d
	movzx r9d, byte ptr [rbp - 87]
	shr eax, 4
	vpinsrb xmm0, xmm0, byte ptr [rax + r13], 5
	mov eax, r8d
	movzx r8d, byte ptr [rbp - 86]
	shr eax, 4
	vpinsrb xmm0, xmm0, byte ptr [rax + r13], 6
	mov eax, edi
	movzx edi, byte ptr [rbp - 85]
	shr eax, 4
	vpinsrb xmm0, xmm0, byte ptr [rax + r13], 7
	mov eax, esi
	movzx esi, byte ptr [rbp - 84]
	shr eax, 4
	vpinsrb xmm0, xmm0, byte ptr [rax + r13], 8
	mov eax, edx
	movzx edx, byte ptr [rbp - 83]
	shr eax, 4
	vpinsrb xmm0, xmm0, byte ptr [rax + r13], 9
	mov eax, ecx
	movzx ecx, byte ptr [rbp - 82]
	shr eax, 4
	vpinsrb xmm0, xmm0, byte ptr [rax + r13], 10
	movzx eax, byte ptr [rbp - 69]
	mov qword ptr [rbp - 256], rax
	shr eax, 4
	vpinsrb xmm0, xmm0, byte ptr [rax + r13], 11
	movzx eax, byte ptr [rbp - 68]
	mov qword ptr [rbp - 248], rax
	shr eax, 4
	vpinsrb xmm0, xmm0, byte ptr [rax + r13], 12
	movzx eax, byte ptr [rbp - 67]
	mov qword ptr [rbp - 240], rax
	shr eax, 4
	vpinsrb xmm0, xmm0, byte ptr [rax + r13], 13
	movzx eax, byte ptr [rbp - 66]
	mov qword ptr [rbp - 232], rax
	shr eax, 4
	vpinsrb xmm0, xmm0, byte ptr [rax + r13], 14
	movzx eax, byte ptr [rbp - 65]
	mov qword ptr [rbp - 224], rax
	shr eax, 4
	vpinsrb xmm0, xmm0, byte ptr [rax + r13], 15
	movzx eax, byte ptr [rbp - 96]
	mov qword ptr [rbp - 216], rax
	shr eax, 4
	movzx eax, byte ptr [rax + r13]
	vmovd xmm1, eax
	movzx eax, byte ptr [rbp - 95]
	mov qword ptr [rbp - 208], rax
	shr eax, 4
	vpinsrb xmm1, xmm1, byte ptr [rax + r13], 1
	movzx eax, byte ptr [rbp - 94]
	mov qword ptr [rbp - 200], rax
	shr eax, 4
	vpinsrb xmm1, xmm1, byte ptr [rax + r13], 2
	movzx eax, byte ptr [rbp - 93]
	mov qword ptr [rbp - 192], rax
	shr eax, 4
	vpinsrb xmm1, xmm1, byte ptr [rax + r13], 3
	movzx eax, byte ptr [rbp - 92]
	mov qword ptr [rbp - 184], rax
	shr eax, 4
	vpinsrb xmm1, xmm1, byte ptr [rax + r13], 4
	mov eax, r12d
	and r12d, 15
	shr eax, 4
	vpinsrb xmm1, xmm1, byte ptr [rax + r13], 5
	mov eax, r14d
	and r14d, 15
	shr eax, 4
	vpinsrb xmm1, xmm1, byte ptr [rax + r13], 6
	mov eax, r11d
	and r11d, 15
	shr eax, 4
	vpinsrb xmm1, xmm1, byte ptr [rax + r13], 7
	mov eax, r10d
	and r10d, 15
	shr eax, 4
	vpinsrb xmm1, xmm1, byte ptr [rax + r13], 8
	mov eax, r9d
	and r9d, 15
	shr eax, 4
	vpinsrb xmm1, xmm1, byte ptr [rax + r13], 9
	mov eax, r8d
	and r8d, 15
	shr eax, 4
	vpinsrb xmm1, xmm1, byte ptr [rax + r13], 10
	mov eax, edi
	and edi, 15
	shr eax, 4
	vpinsrb xmm1, xmm1, byte ptr [rax + r13], 11
	mov eax, esi
	and esi, 15
	shr eax, 4
	vpinsrb xmm1, xmm1, byte ptr [rax + r13], 12
	mov eax, edx
	and edx, 15
	shr eax, 4
	vpinsrb xmm1, xmm1, byte ptr [rax + r13], 13
	mov eax, ecx
	and ecx, 15
	shr eax, 4
	vpinsrb xmm1, xmm1, byte ptr [rax + r13], 14
	movzx eax, byte ptr [rbp - 81]
	mov ebx, eax
	and eax, 15
	shr ebx, 4
	vpinsrb xmm1, xmm1, byte ptr [rbx + r13], 15
	movzx ebx, byte ptr [r15 + r13]
	mov r15, qword ptr [rbp - 136]
	and r15d, 15
	vmovd xmm2, ebx
	mov rbx, qword ptr [rbp - 256]
	vpinsrb xmm2, xmm2, byte ptr [r15 + r13], 1
	mov r15, qword ptr [rbp - 128]
	and ebx, 15
	vinserti128 ymm0, ymm1, xmm0, 1
	and r15d, 15
	vpinsrb xmm2, xmm2, byte ptr [r15 + r13], 2
	mov r15, qword ptr [rbp - 320]
	and r15d, 15
	vpinsrb xmm2, xmm2, byte ptr [r15 + r13], 3
	mov r15, qword ptr [rbp - 312]
	and r15d, 15
	vpinsrb xmm2, xmm2, byte ptr [r15 + r13], 4
	mov r15, qword ptr [rbp - 304]
	and r15d, 15
	vpinsrb xmm2, xmm2, byte ptr [r15 + r13], 5
	mov r15, qword ptr [rbp - 296]
	and r15d, 15
	vpinsrb xmm2, xmm2, byte ptr [r15 + r13], 6
	mov r15, qword ptr [rbp - 288]
	and r15d, 15
	vpinsrb xmm2, xmm2, byte ptr [r15 + r13], 7
	mov r15, qword ptr [rbp - 280]
	and r15d, 15
	vpinsrb xmm2, xmm2, byte ptr [r15 + r13], 8
	mov r15, qword ptr [rbp - 272]
	and r15d, 15
	vpinsrb xmm2, xmm2, byte ptr [r15 + r13], 9
	mov r15, qword ptr [rbp - 264]
	and r15d, 15
	vpinsrb xmm2, xmm2, byte ptr [r15 + r13], 10
	vpinsrb xmm2, xmm2, byte ptr [rbx + r13], 11
	mov rbx, qword ptr [rbp - 248]
	and ebx, 15
	vpinsrb xmm2, xmm2, byte ptr [rbx + r13], 12
	mov rbx, qword ptr [rbp - 240]
	and ebx, 15
	vpinsrb xmm2, xmm2, byte ptr [rbx + r13], 13
	mov rbx, qword ptr [rbp - 232]
	and ebx, 15
	vpinsrb xmm2, xmm2, byte ptr [rbx + r13], 14
	mov rbx, qword ptr [rbp - 224]
	and ebx, 15
	vpinsrb xmm2, xmm2, byte ptr [rbx + r13], 15
	mov rbx, qword ptr [rbp - 216]
	and ebx, 15
	movzx ebx, byte ptr [rbx + r13]
	vmovd xmm3, ebx
	mov rbx, qword ptr [rbp - 208]
	and ebx, 15
	vpinsrb xmm3, xmm3, byte ptr [rbx + r13], 1
	mov rbx, qword ptr [rbp - 200]
	and ebx, 15
	vpinsrb xmm3, xmm3, byte ptr [rbx + r13], 2
	mov rbx, qword ptr [rbp - 192]
	and ebx, 15
	vpinsrb xmm3, xmm3, byte ptr [rbx + r13], 3
	mov rbx, qword ptr [rbp - 184]
	and ebx, 15
	vpinsrb xmm3, xmm3, byte ptr [rbx + r13], 4
	vpinsrb xmm3, xmm3, byte ptr [r12 + r13], 5
	vpinsrb xmm3, xmm3, byte ptr [r14 + r13], 6
	vpinsrb xmm3, xmm3, byte ptr [r11 + r13], 7
	vpinsrb xmm3, xmm3, byte ptr [r10 + r13], 8
	vpinsrb xmm3, xmm3, byte ptr [r9 + r13], 9
	vpinsrb xmm3, xmm3, byte ptr [r8 + r13], 10
	vpinsrb xmm3, xmm3, byte ptr [rdi + r13], 11
	lea rdi, [rbp - 464]
	vpinsrb xmm3, xmm3, byte ptr [rsi + r13], 12
	xor esi, esi
	vpinsrb xmm3, xmm3, byte ptr [rdx + r13], 13
	lea rdx, [rbp - 496]
	vpinsrb xmm3, xmm3, byte ptr [rcx + r13], 14
	mov ecx, 32
	vpinsrb xmm3, xmm3, byte ptr [rax + r13], 15
	vinserti128 ymm1, ymm3, xmm2, 1
	vpunpckhbw ymm2, ymm0, ymm1
	vpunpcklbw ymm0, ymm0, ymm1
	vperm2i128 ymm1, ymm0, ymm2, 32
	vperm2i128 ymm0, ymm0, ymm2, 49
	vmovdqu ymmword ptr [rbp - 432], ymm0
	vmovdqu ymmword ptr [rbp - 464], ymm1
	mov dword ptr [rbp - 400], 1819042094
	mov dword ptr [rbp - 397], 7827308
	vzeroupper
	call write_plugin_file_atomically
	test eax, eax
	je .Le3a5a
	mov r15, qword ptr [rbp - 56]
	lea r12, [rip + aCannotSavePerm]
	jmp .Le2fce
.Le3980:
	vmovdqu ymm0, ymmword ptr [rbp - 496]
	mov eax, dword ptr [rip + plugin_script_id]
	mov r15, qword ptr [rbp - 64]
	mov r14, qword ptr [rbp - 56]
	lea ecx, [rax + 1]
	cmp ecx, 1
	mov ecx, 144
	adc eax, 1
	mov dword ptr [rip + plugin_script_id], eax
	vmovdqu ymmword ptr [r15 + 360], ymm0
	mov dword ptr [r15 + 392], eax
	mov dword ptr [r15 + 396], r13d
	mov eax, 4
.Le39c6:
	mov edx, dword ptr [rbp - 104]
	mov r13, rsi
.Le39cc:
	mov dword ptr [r15 + rcx], eax
	mov eax, dword ptr [r15 + 144]
	cmp eax, 4
	sete cl
	xor dl, 1
	or dl, cl
	jne .Le39f8
	mov eax, dword ptr [rbp - 140]
	and eax, 262143
	mov dword ptr [r15 + 24860], eax
	jmp .Le3a0e
.Le39f8:
	cmp eax, 4
	jne .Le3a0e
	mov rdi, r14
	vzeroupper
	call qword ptr [rip + free_ptr]
	jmp .Le32b2
.Le3a0e:
	mov eax, dword ptr [rbp - 116]
	mov dword ptr [r15 + 524], eax
	cmp eax, 2
	jne .Le3c17
	test byte ptr [r15 + 24861], 12
	mov r12, r15
	je .Le3c1e
	lea rsi, [rip + aLeonidasdkCanv_0]
	mov edx, 39
	mov rdi, r13
	vzeroupper
	call qword ptr [rip + strncmp_ptr]
	test eax, eax
	je .Le3a7c
	lea r15, [rip + aMissingSetting]
	jmp .Le3b89
.Le3a5a:
	mov r15, qword ptr [rbp - 64]
	mov r14, qword ptr [rbp - 56]
	mov rbx, qword ptr [rbp - 48]
	mov r13, qword ptr [rbp - 112]
	mov edx, dword ptr [rbp - 104]
	mov eax, 1
	mov ecx, 400
	jmp .Le39cc
.Le3a7c:
	lea r15, [r13 + 39]
	mov esi, 10
	mov rdi, r15
	call qword ptr [rip + strchr_ptr]
	lea r10, [rip + aInvalidSetting]
	test rax, rax
	je .Le3b86
	mov qword ptr [rbp - 112], r13
	mov r13, rax
	sub r13, r15
	je .Le3b86
	setbe cl
	cmp r13, 129
	setae dl
	or dl, cl
	jne .Le3b86
	xor ecx, ecx
	mov rdx, r15
	xor edi, edi
	jmp .Le3af6
.Le3acc:
	movzx r8d, byte ptr [rdx - 1]
	xor edi, edi
	cmp r8b, 45
	setne r8b
	je .Le3b86
	mov dil, r8b
	add ecx, edi
.Le3ae6:
	cmp sil, 46
	setne dil
	inc rdx
	cmp rdx, rax
	je .Le3b33
.Le3af6:
	movzx esi, byte ptr [rdx]
	not dil
	lea r8d, [rsi - 97]
	cmp r8b, 26
	setae r9b
	test dil, r9b
	jne .Le3b86
	cmp sil, 46
	je .Le3acc
	cmp r8b, 26
	jb .Le3ae6
	lea edi, [rsi - 48]
	cmp dil, 10
	setb dil
	cmp sil, 45
	sete r8b
	or r8b, dil
	jne .Le3ae6
	jmp .Le3b86
.Le3b33:
	cmp sil, 46
	je .Le3b86
	mov qword ptr [rbp - 48], rbx
	cmp ecx, 2
	jl .Le3b86
	cmp byte ptr [rax - 1], 45
	mov rsi, r15
	mov r15, r10
	je .Le3b89
	lea rdi, [rbp - 464]
	mov rdx, r13
	call qword ptr [rip + memcpy_ptr]
	mov r14d, dword ptr [rip + loaded_plugin_count]
	mov byte ptr [rbp + r13 - 464], 0
	test r14, r14
	je .Le3bda
	xor r13d, r13d
	lea rbx, [rip + plugin_runtime_table]
	lea r15, [rip + aSettingsIdenti]
	jmp .Le3bb0
.Le3b86:
	mov r15, r10
.Le3b89:
	mov rdi, r14
	call qword ptr [rip + free_ptr]
	lea rdi, [r12 + 64]
	mov rsi, r15
	call qword ptr [rip + strcpy_ptr]
	mov rdi, r12
	jmp .Le32a8
.Le3ba8:
	inc r13
	cmp r14, r13
	je .Le3bda
.Le3bb0:
	mov rdi, qword ptr [rbx + 8*r13 + 802048]
	cmp rdi, r12
	je .Le3ba8
	add rdi, 24872
	lea rsi, [rbp - 464]
	call qword ptr [rip + strcmp_ptr]
	test eax, eax
	jne .Le3ba8
	mov r14, r12
	jmp .Le3bfc
.Le3bda:
	lea rdi, [r12 + 24872]
	lea rsi, [rbp - 464]
	mov r14, r12
	call open_plugin_store
	test eax, eax
	je .Le3c05
	lea r15, [rip + aSettingsIoErro]
.Le3bfc:
	mov r12, r14
	mov r14, qword ptr [rbp - 56]
	jmp .Le3b89
.Le3c05:
	mov eax, dword ptr [r14 + 524]
	mov rbx, qword ptr [rbp - 48]
	mov r13, qword ptr [rbp - 112]
	mov r15, r14
.Le3c17:
	mov r12, r15
	test eax, eax
	je .Le3c2f
.Le3c1e:
	xor r14d, r14d
	mov dword ptr [r12 + 520], 1
	jmp .Le3c32
.Le3c2f:
	mov r14b, 1
.Le3c32:
	mov rdi, r12
	mov esi, 46
	vzeroupper
	call qword ptr [rip + strrchr_ptr]
	lea rsi, [rip + aLua]
	mov rdi, rax
	.byte 0x67,0xe8,0xad,0xfd,0xf8,0xff
	test eax, eax
	je .Le3c9b
.Le3c57:
	mov dword ptr [r12 + 516], 0
.Le3c63:
	mov rdi, r12
	mov rsi, r13
	mov rdx, rbx
	.byte 0x67,0xe8,0x4e,0x1d,0x00,0x00
	mov r15d, eax
.Le3c75:
	mov rdi, qword ptr [rbp - 56]
	call qword ptr [rip + free_ptr]
	mov r13, r12
	test r15d, r15d
	jne .Le32a5
	mov dword ptr [r13 + 144], 1
	jmp .Le32b2
.Le3c9b:
	test r14b, r14b
	je .Le3ccc
	lea rsi, [rip + aVise]
	mov rdi, r13
	call qword ptr [rip + strstr_ptr]
	xor ecx, ecx
	test rax, rax
	sete cl
	mov dword ptr [r12 + 516], ecx
	jne .Le3c63
	lea r14, [r12 + 516]
	jmp .Le3ce0
.Le3ccc:
	lea r14, [r12 + 516]
	mov dword ptr [r12 + 516], 1
.Le3ce0:
	mov rdi, r12
	mov rsi, r13
	mov rdx, rbx
	.byte 0x67,0xe8,0x11,0x86,0x84,0x00
	mov r15d, eax
	cmp eax, 1
	jne .Le3d02
	cmp dword ptr [r12 + 524], 0
	je .Le3d11
.Le3d02:
	cmp dword ptr [r14], 0
	jne .Le3c75
	jmp .Le3c63
.Le3d11:
	mov rdi, r12
	.byte 0x67,0xe8,0xe6,0x8f,0x84,0x00
	mov byte ptr [r12 + 64], 0
	jmp .Le3c57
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
	.size load_plugin_script, . - load_plugin_script
.endif

// Opens or creates the config/lua4u folder under /data/leonida.
.ifndef FROM_C_open_plugin_config_dir
	.section .text.open_plugin_config_dir,"ax",@progbits
	.globl open_plugin_config_dir
	.type open_plugin_config_dir,@function
open_plugin_config_dir:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	lea rdi, [rip + path]
	mov esi, 131328
	xor eax, eax
	call qword ptr [rip + open_ptr]
	mov ebx, eax
	test eax, eax
	js .Le3e5c
	lea rsi, [rip + luau_plugins_data_a7f4e3]
	mov edi, ebx
	mov edx, 131328
	xor eax, eax
	call qword ptr [rip + _openat_ptr]
	mov r14d, eax
	test eax, eax
	jns .Le3dcc
	call qword ptr [rip + __error_ptr]
	cmp dword ptr [rax], 2
	jne .Le3dcc
	lea rsi, [rip + luau_plugins_data_a7f4e3]
	mov edi, ebx
	mov edx, 448
	.byte 0x67,0xe8,0x9c,0xfb,0xf8,0xff
	test eax, eax
	jle .Le3da6
	mov r15d, eax
	call qword ptr [rip + __error_ptr]
	mov dword ptr [rax], r15d
	jmp .Le3da8
.Le3da6:
	je .Le3db3
.Le3da8:
	call qword ptr [rip + __error_ptr]
	cmp dword ptr [rax], 17
	jne .Le3dcc
.Le3db3:
	lea rsi, [rip + luau_plugins_data_a7f4e3]
	mov edi, ebx
	mov edx, 131328
	xor eax, eax
	call qword ptr [rip + _openat_ptr]
	mov r14d, eax
.Le3dcc:
	mov edi, ebx
	call qword ptr [rip + close_ptr]
	test r14d, r14d
	js .Le3e28
	lea rsi, [rip + aLua4u]
	mov edi, r14d
	mov edx, 131328
	xor eax, eax
	call qword ptr [rip + _openat_ptr]
	mov ebx, eax
	test eax, eax
	jns .Le3e53
	call qword ptr [rip + __error_ptr]
	cmp dword ptr [rax], 2
	jne .Le3e53
	lea rsi, [rip + aLua4u]
	mov edi, r14d
	mov edx, 448
	.byte 0x67,0xe8,0x1a,0xfb,0xf8,0xff
	test eax, eax
	jle .Le3e2d
	mov r15d, eax
	call qword ptr [rip + __error_ptr]
	mov dword ptr [rax], r15d
	jmp .Le3e2f
.Le3e28:
	mov ebx, r14d
	jmp .Le3e5c
.Le3e2d:
	je .Le3e3a
.Le3e2f:
	call qword ptr [rip + __error_ptr]
	cmp dword ptr [rax], 17
	jne .Le3e53
.Le3e3a:
	lea rsi, [rip + aLua4u]
	mov edi, r14d
	mov edx, 131328
	xor eax, eax
	call qword ptr [rip + _openat_ptr]
	mov ebx, eax
.Le3e53:
	mov edi, r14d
	call qword ptr [rip + close_ptr]
.Le3e5c:
	mov eax, ebx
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
	.size open_plugin_config_dir, . - open_plugin_config_dir
.endif

// Frees and clears a plugin's saved data structure.
.ifndef FROM_C_free_plugin_store
	.section .text.free_plugin_store,"ax",@progbits
	.globl free_plugin_store
	.type free_plugin_store,@function
free_plugin_store:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov rbx, rdi
	mov rdi, qword ptr [rdi + 144]
	mov r14, qword ptr [rip + free_ptr]
	call r14
	mov rdi, qword ptr [rbx + 136]
	call r14
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [rbx + 128], ymm0
	vmovups ymmword ptr [rbx + 96], ymm0
	vmovups ymmword ptr [rbx + 64], ymm0
	vmovups ymmword ptr [rbx + 32], ymm0
	vmovups ymmword ptr [rbx], ymm0
	pop rbx
	pop r14
	pop rbp
	vzeroupper
	ret
	int3
	int3
	int3
	int3
	.size free_plugin_store, . - free_plugin_store
.endif

// Writes a temporary file, syncs it and renames it over the target.
.ifndef FROM_C_write_plugin_file_atomically
	.section .text.write_plugin_file_atomically,"ax",@progbits
	.globl write_plugin_file_atomically
	.type write_plugin_file_atomically,@function
write_plugin_file_atomically:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 200
	mov r12, rcx
	mov r14, rdx
	mov rbx, rsi
	mov qword ptr [rbp - 56], rdi
	call open_plugin_config_dir
	mov dword ptr [rbp - 44], eax
	test eax, eax
	js .Le4baa
	mov r13, qword ptr [rip + _openat_ptr]
	mov qword ptr [rbp - 72], r14
	mov qword ptr [rbp - 64], rbx
	mov r14d, 15
	lea rbx, [rbp - 240]
	nop dword ptr [rax]
.Le4b40:
	mov r8d, dword ptr [rip + luau_plugins_int_5305d14]
	mov rcx, qword ptr [rbp - 56]
	mov esi, 160
	mov rdi, rbx
	lea rdx, [rip + aSUTmp]
	xor eax, eax
	inc r8d
	mov dword ptr [rip + luau_plugins_int_5305d14], r8d
	call qword ptr [rip + snprintf_ptr]
	mov edi, dword ptr [rbp - 44]
	mov rsi, rbx
	mov edx, 2817
	mov ecx, 384
	xor eax, eax
	call r13
	test eax, eax
	jns .Le4bb5
	call qword ptr [rip + __error_ptr]
	sub r14d, 1
	mov r15d, 4294967295
	setb cl
	cmp dword ptr [rax], 17
	jne .Le4c2e
	test cl, cl
	je .Le4b40
	jmp .Le4c2e
.Le4baa:
	mov r15d, 4294967295
	jmp .Le4c37
.Le4bb5:
	mov r14, qword ptr [rip + write_ptr]
	mov r13, qword ptr [rbp - 72]
	mov r15d, eax
	xor ebx, ebx
	jmp .Le4be0
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Le4bd0:
	call qword ptr [rip + __error_ptr]
	cmp dword ptr [rax], 4
	jne .Le4c0d
	cmp rbx, r12
	jae .Le4c00
.Le4be0:
	mov rdx, r12
	lea rsi, [r13 + rbx]
	mov edi, r15d
	sub rdx, rbx
	call r14
	test rax, rax
	js .Le4bd0
	je .Le4c0d
	add rbx, rax
	cmp rbx, r12
	jb .Le4be0
.Le4c00:
	mov edi, r15d
	call qword ptr [rip + fsync_ptr]
	test eax, eax
	je .Le4c4c
.Le4c0d:
	mov edi, r15d
	call qword ptr [rip + close_ptr]
.Le4c16:
	mov edi, dword ptr [rbp - 44]
	lea rsi, [rbp - 240]
	xor edx, edx
	.byte 0x67,0xe8,0x48,0xed,0xf8,0xff
	mov r15d, 4294967295
.Le4c2e:
	mov edi, dword ptr [rbp - 44]
	call qword ptr [rip + close_ptr]
.Le4c37:
	mov eax, r15d
	add rsp, 200
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.Le4c4c:
	mov edi, r15d
	call qword ptr [rip + close_ptr]
	test eax, eax
	jne .Le4c16
	cmp qword ptr [rbp - 64], 0
	je .Le4c79
	mov edi, dword ptr [rbp - 44]
	mov rsi, qword ptr [rbp - 56]
	mov rdx, qword ptr [rbp - 64]
	mov ecx, 1
	call verify_plugin_store_file
	test eax, eax
	jne .Le4c16
.Le4c79:
	mov edi, dword ptr [rbp - 44]
	mov rcx, qword ptr [rbp - 56]
	lea rsi, [rbp - 240]
	mov edx, edi
	.byte 0x67,0xe8,0xc1,0xec,0xf8,0xff
	test eax, eax
	jne .Le4c16
	mov edi, dword ptr [rbp - 44]
	call qword ptr [rip + fsync_ptr]
	xor r15d, r15d
	jmp .Le4c2e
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
	.size write_plugin_file_atomically, . - write_plugin_file_atomically
.endif

// Checks a saved file's kind, size and content before it is replaced or used.
.ifndef FROM_C_verify_plugin_store_file
	.section .text.verify_plugin_store_file,"ax",@progbits
	.globl verify_plugin_store_file
	.type verify_plugin_store_file,@function
verify_plugin_store_file:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 4344
	mov r15d, ecx
	mov rbx, rdx
	lea rdx, [rbp - 168]
	mov ecx, 512
	mov r14, rsi
	mov r12d, edi
	.byte 0x67,0xe8,0x1e,0xec,0xf8,0xff
	test eax, eax
	jle .Le4cf4
	mov r13d, eax
	call qword ptr [rip + __error_ptr]
	mov dword ptr [rax], r13d
	jmp .Le4cf6
.Le4cf4:
	je .Le4d28
.Le4cf6:
	call qword ptr [rip + __error_ptr]
	cmp dword ptr [rax], 2
	mov r13d, 4294967295
	jne .Le4d13
	xor eax, eax
	cmp rax, qword ptr [rbx + 144]
	sbb r13d, r13d
.Le4d13:
	mov eax, r13d
	add rsp, 4344
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.Le4d28:
	cmp word ptr [rbp - 160], 36864
	mov rdx, qword ptr [rbp - 96]
	mov r13d, 4294967295
	setge al
	cmp word ptr [rbp - 158], 1
	setne cl
	or cl, al
	lea rax, [rdx - 2172078]
	cmp rax, -2172033
	setb al
	or al, cl
	jne .Le4d13
	test r15d, r15d
	je .Le4d78
	mov rax, qword ptr [rbx + 144]
	test rax, rax
	je .Le4d13
	mov eax, dword ptr [rax + 4]
	cmp rdx, rax
	jne .Le4d13
.Le4d78:
	mov qword ptr [rbp - 48], rdx
	mov edi, r12d
	mov rsi, r14
	mov edx, 260
	xor eax, eax
	call qword ptr [rip + _openat_ptr]
	test eax, eax
	js .Le4d13
	lea rsi, [rbp - 288]
	mov edi, eax
	mov r14d, eax
	call qword ptr [rip + fstat_ptr]
	mov r12d, 4294967295
	test eax, eax
	je .Le4dc5
.Le4daf:
	mov edi, r14d
	call qword ptr [rip + close_ptr]
	neg eax
	sbb r13d, r13d
	or r13d, r12d
	jmp .Le4d13
.Le4dc5:
	cmp word ptr [rbp - 280], 36863
	jg .Le4daf
	cmp word ptr [rbp - 278], 1
	jne .Le4daf
	mov eax, dword ptr [rbp - 288]
	cmp eax, dword ptr [rbp - 168]
	jne .Le4daf
	mov eax, dword ptr [rbp - 284]
	cmp eax, dword ptr [rbp - 164]
	jne .Le4daf
	mov rax, qword ptr [rbp - 216]
	cmp rax, qword ptr [rbp - 96]
	jne .Le4daf
	test r15d, r15d
	jne .Le4e1e
	mov rdi, qword ptr [rbp - 48]
	call qword ptr [rip + malloc_ptr]
	mov qword ptr [rbx + 144], rax
	test rax, rax
	je .Le4daf
.Le4e1e:
	mov rax, qword ptr [rbp - 48]
	xor r13d, r13d
	jmp .Le4e3b
.Le4e27:
	call qword ptr [rip + __error_ptr]
	cmp dword ptr [rax], 4
	jne .Le4ea2
.Le4e32:
	mov rax, qword ptr [rbp - 48]
	cmp r13, rax
	jae .Le4ead
.Le4e3b:
	sub rax, r13
	mov edx, 4096
	lea rsi, [rbp - 4384]
	cmp rax, 4096
	cmovb rdx, rax
	test r15d, r15d
	cmove rdx, rax
	jne .Le4e67
	mov rsi, qword ptr [rbx + 144]
	add rsi, r13
.Le4e67:
	mov edi, r14d
	call qword ptr [rip + read_ptr]
	test rax, rax
	js .Le4e27
	je .Le4ea2
	mov r12, rax
	test r15d, r15d
	je .Le4e9d
	mov rsi, qword ptr [rbx + 144]
	lea rdi, [rbp - 4384]
	mov rdx, r12
	add rsi, r13
	call qword ptr [rip + memcmp_ptr]
	test eax, eax
	jne .Le4ea2
.Le4e9d:
	add r13, r12
	jmp .Le4e32
.Le4ea2:
	mov r12d, 4294967295
	jmp .Le4daf
.Le4ead:
	test r15d, r15d
	lea rsi, [rbp - 4384]
	mov edx, 1
	mov edi, r14d
	setne r15b
	call qword ptr [rip + read_ptr]
	xor r12d, r12d
	test rax, rax
	setne al
	or r15b, al
	je .Le4ee2
	mov r12b, al
	neg r12d
	jmp .Le4daf
.Le4ee2:
	mov rsi, qword ptr [rbp - 48]
	mov rdi, rbx
	call parse_plugin_store
	mov r12d, eax
	jmp .Le4daf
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
	.size verify_plugin_store_file, . - verify_plugin_store_file
.endif

// Validates the header and checksum of a saved plugin store and reads its entries.
.ifndef FROM_C_parse_plugin_store
	.section .text.parse_plugin_store,"ax",@progbits
	.globl parse_plugin_store
	.type parse_plugin_store,@function
parse_plugin_store:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 72
	mov r15, qword ptr [rdi + 144]
	mov rbx, rsi
	mov r14, rdi
	call qword ptr [rip + strlen_ptr]
	mov r12, rax
	lea rcx, [rax + 45]
	mov eax, 4294967295
	cmp rbx, rcx
	jb .Le50e9
	cmp dword ptr [r15], 827536460
	jne .Le50e9
	mov ecx, dword ptr [r15 + 4]
	cmp rbx, rcx
	jne .Le50e9
	movzx ecx, byte ptr [r15 + 12]
	cmp r12, rcx
	jne .Le50e9
	lea rdi, [r15 + 13]
	mov rsi, r14
	mov rdx, r12
	call qword ptr [rip + memcmp_ptr]
	mov ecx, eax
	mov eax, 4294967295
	test ecx, ecx
	jne .Le50e9
	lea rsi, [rbx - 32]
	lea rdx, [rbp - 112]
	mov rdi, r15
	call sha256_hash
	vmovdqu ymm0, ymmword ptr [rbx + r15 - 32]
	mov eax, 4294967295
	vpxor ymm0, ymm0, ymmword ptr [rbp - 112]
	vptest ymm0, ymm0
	jne .Le50e9
	mov edi, dword ptr [r15 + 8]
	mov dword ptr [r14 + 132], edi
	cmp rdi, 1024
	ja .Le50e9
	lea rdx, [rbx + r15 - 32]
	test rdi, rdi
	je .Le50c0
	mov esi, 96
	mov qword ptr [rbp - 48], rdx
	vzeroupper
	call qword ptr [rip + calloc_ptr]
	mov qword ptr [r14 + 136], rax
	test rax, rax
	je .Le50e4
	mov rdx, qword ptr [rbp - 48]
	lea r15, [r15 + r12 + 13]
	mov r12d, 88
	xor r9d, r9d
	mov eax, 4294967295
.Le500b:
	mov rcx, rdx
	sub rcx, r15
	cmp rcx, 9
	jl .Le50e9
	mov rdi, qword ptr [r14 + 136]
	mov r13d, dword ptr [r15 + 1]
	movzx esi, byte ptr [r15]
	mov qword ptr [rbp - 80], r12
	mov qword ptr [rdi + r12 - 8], r13
	mov ecx, dword ptr [r15 + 5]
	add r15, 9
	mov qword ptr [rdi + r12], rcx
	mov r12, rdx
	sub r12, r15
	sub r12, rsi
	jb .Le50e9
	mov qword ptr [rbp - 64], rdi
	mov rdi, r15
	mov qword ptr [rbp - 72], r9
	mov qword ptr [rbp - 56], rsi
	call is_valid_store_key
	test eax, eax
	je .Le50e4
	cmp r12, r13
	mov r13, qword ptr [rbp - 72]
	jb .Le50e4
	mov r12, qword ptr [rbp - 80]
	mov rax, qword ptr [rbp - 64]
	mov rdx, qword ptr [rbp - 56]
	mov rsi, r15
	lea rdi, [rax + r12 - 88]
	call qword ptr [rip + memcpy_ptr]
	add r15, qword ptr [rbp - 56]
	mov rax, qword ptr [rbp - 64]
	mov rdx, qword ptr [rbp - 48]
	inc r13
	mov r9, r13
	mov qword ptr [rax + r12 - 16], r15
	add r15, qword ptr [rax + r12 - 8]
	mov eax, dword ptr [r14 + 132]
	add r12, 96
	cmp r13, rax
	mov eax, 4294967295
	jb .Le500b
	jmp .Le50c5
.Le50c0:
	lea r15, [r15 + r12 + 13]
.Le50c5:
	cmp r15, rdx
	jne .Le50e9
	mov rdi, r14
	vzeroupper
	call get_plugin_store_size
	mov rcx, rax
	xor eax, eax
	cmp rcx, rbx
	setne al
	neg eax
	jmp .Le50e9
.Le50e4:
	mov eax, 4294967295
.Le50e9:
	add rsp, 72
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
	int3
	int3
	int3
	int3
	int3
	.size parse_plugin_store, . - parse_plugin_store
.endif

// Checks a key of at most 64 letters, digits and allowed marks.
.ifndef FROM_C_is_valid_store_key
	.section .text.is_valid_store_key,"ax",@progbits
	.globl is_valid_store_key
	.type is_valid_store_key,@function
is_valid_store_key:
	lea rcx, [rsi - 65]
	xor eax, eax
	cmp rcx, -64
	jb .Le515d
	xor ecx, ecx
	movabs rdx, 1125899906842627
	jmp .Le5128
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.Le5120:
	inc rcx
	cmp rsi, rcx
	je .Le515e
.Le5128:
	movzx eax, byte ptr [rdi + rcx]
	lea r8d, [rax - 58]
	cmp r8b, -11
	ja .Le5120
	mov r8d, eax
	and r8b, -33
	add r8b, -91
	cmp r8b, -27
	ja .Le5120
	movzx r8d, al
	xor eax, eax
	add r8d, -45
	cmp r8d, 50
	ja .Le515d
	bt rdx, r8
	jb .Le5120
.Le515d:
	ret
.Le515e:
	mov eax, 1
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
	.size is_valid_store_key, . - is_valid_store_key
.endif

// Computes the file size the store's entries need, or zero if too large.
.ifndef FROM_C_get_plugin_store_size
	.section .text.get_plugin_store_size,"ax",@progbits
	.globl get_plugin_store_size
	.type get_plugin_store_size,@function
get_plugin_store_size:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	mov r15d, dword ptr [rdi + 132]
	cmp r15d, 1024
	jbe .Le51a5
.Le5191:
	xor ebx, ebx
.Le5193:
	mov rax, rbx
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.Le51a5:
	mov r14, rdi
	call qword ptr [rip + strlen_ptr]
	mov rbx, rax
	add rbx, 45
	test r15d, r15d
	je .Le5193
	mov r12, qword ptr [r14 + 136]
	mov r13d, 2
	xor esi, esi
	xor ecx, ecx
	mov dword ptr [rbp - 44], r15d
	mov qword ptr [rbp - 56], r12
.Le51d3:
	mov eax, esi
	mov qword ptr [rbp - 72], rcx
	mov qword ptr [rbp - 64], rsi
	lea r15, [rax + 2*rax]
	shl r15, 5
	add r15, qword ptr [rbp - 56]
	mov rdi, r15
	call qword ptr [rip + strlen_ptr]
	mov r14, rax
	add rax, -65
	cmp rax, -64
	jb .Le5191
	xor eax, eax
	movabs rsi, 1125899906842627
	jmp .Le5218
	nop dword ptr [rax]
.Le5210:
	inc rax
	cmp r14, rax
	je .Le5250
.Le5218:
	movzx ecx, byte ptr [r12 + rax]
	lea edx, [rcx - 58]
	cmp dl, -11
	ja .Le5210
	mov edx, ecx
	and dl, -33
	add dl, -91
	cmp dl, -27
	ja .Le5210
	movzx ecx, cl
	add ecx, -45
	cmp ecx, 50
	ja .Le5191
	bt rsi, rcx
	jb .Le5210
	jmp .Le5191
	.byte 0x0f,0x1f,0x40,0x00
.Le5250:
	mov rsi, qword ptr [rbp - 64]
	test esi, esi
	je .Le527c
	lea eax, [rsi - 1]
	mov rsi, r15
	lea rdi, [rax + 2*rax]
	shl rdi, 5
	add rdi, qword ptr [rbp - 56]
	call qword ptr [rip + strcmp_ptr]
	mov rsi, qword ptr [rbp - 64]
	test eax, eax
	jns .Le5191
.Le527c:
	mov rcx, qword ptr [r15 + 80]
	lea rax, [rcx - 131073]
	cmp rax, -131072
	jb .Le5191
	mov rax, qword ptr [r15 + 88]
	lea rdx, [rax - 65537]
	cmp rdx, -65536
	jb .Le5191
	mov rdx, qword ptr [rbp - 72]
	add rbx, r14
	mov r15d, dword ptr [rbp - 44]
	lea rbx, [rcx + rbx + 9]
	add rdx, rcx
	cmp esi, 1
	sbb r13, -1
	mov rcx, rdx
	inc esi
	add r12, 96
	add r13, r14
	lea r13, [rax + r13 + 3]
	cmp esi, r15d
	jne .Le51d3
	xor eax, eax
	cmp r13, 1048577
	cmovae rbx, rax
	cmp rcx, 2097153
	cmovae rbx, rax
	jmp .Le5193
	int3
	int3
	int3
	int3
	.size get_plugin_store_size, . - get_plugin_store_size
.endif

// Validates a plugin name and loads its .bin data store.
.ifndef FROM_C_open_plugin_store
	.section .text.open_plugin_store,"ax",@progbits
	.globl open_plugin_store
	.type open_plugin_store,@function
open_plugin_store:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 176
	movzx ecx, byte ptr [rsi]
	mov eax, 4294967295
	add cl, -97
	cmp cl, 25
	ja .Le5437
	movzx r8d, byte ptr [rsi + 1]
	test r8b, r8b
	je .Le53a6
	xor ecx, ecx
	xor edx, edx
	jmp .Le5350
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Le5340:
	inc ecx
.Le5342:
	movzx r8d, byte ptr [rsi + rdx + 2]
	inc rdx
	test r8b, r8b
	je .Le53ad
.Le5350:
	cmp rdx, 127
	je .Le5437
	lea r9d, [r8 - 97]
	cmp r9b, 26
	jb .Le5342
	movzx r9d, byte ptr [rsi + rdx]
	cmp r9b, 46
	je .Le5437
	cmp r8b, 46
	setne r10b
	cmp r9b, 45
	sete r9b
	or r9b, r10b
	je .Le5340
	cmp r8b, 45
	setne r9b
	add r8b, -48
	cmp r8b, 10
	setae r8b
	test r9b, r8b
	je .Le5342
	jmp .Le5437
.Le53a6:
	mov r12, rdi
	mov bl, 1
	jmp .Le53b6
.Le53ad:
	cmp ecx, 2
	mov r12, rdi
	setb bl
.Le53b6:
	mov rdi, rsi
	mov r15, rsi
	call qword ptr [rip + strlen_ptr]
	test bl, bl
	jne .Le5432
	movzx eax, byte ptr [r15 + rax - 1]
	add al, -45
	cmp al, 2
	jb .Le5432
	vmovaps ymm0, ymmword ptr [rip + block_ae98e0]
	lea rbx, [rbp - 208]
	lea rsi, [rip + aAbc]
	mov edx, 3
	mov qword ptr [rbp - 208], 0
	mov dword ptr [rbp - 104], 0
	mov rdi, rbx
	vmovups ymmword ptr [rbp - 200], ymm0
	vzeroupper
	call sha256_update
	lea rsi, [rbp - 64]
	mov rdi, rbx
	call sha256_final
	vmovdqu ymm0, ymmword ptr [rbp - 64]
	vpxor ymm0, ymm0, ymmword ptr [rip + luau_plugins_block_aea880]
	vptest ymm0, ymm0
	je .Le544a
.Le5432:
	mov eax, 4294967295
.Le5437:
	add rsp, 176
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
.Le544a:
	vzeroupper
	call open_plugin_config_dir
	mov ebx, eax
	test eax, eax
	mov eax, 4294967295
	js .Le5437
	lea r14, [rbp - 208]
	lea rdx, [rip + aSBin]
	mov esi, 136
	mov rcx, r15
	xor eax, eax
	mov rdi, r14
	call qword ptr [rip + snprintf_ptr]
	mov rdi, r12
	mov rsi, r15
	call qword ptr [rip + strcpy_ptr]
	mov edi, ebx
	mov rsi, r14
	mov rdx, r12
	xor ecx, ecx
	mov r15, r12
	call verify_plugin_store_file
	mov edi, ebx
	mov r14d, eax
	call qword ptr [rip + close_ptr]
	test r14d, r14d
	je .Le54f3
	mov rdi, qword ptr [r15 + 144]
	mov rbx, qword ptr [rip + free_ptr]
	call rbx
	mov rdi, qword ptr [r15 + 136]
	call rbx
	vpxor xmm0, xmm0, xmm0
	mov eax, 4294967295
	vmovdqu ymmword ptr [r15 + 128], ymm0
	vmovdqu ymmword ptr [r15 + 96], ymm0
	vmovdqu ymmword ptr [r15 + 64], ymm0
	vmovdqu ymmword ptr [r15 + 32], ymm0
	vmovdqu ymmword ptr [r15], ymm0
	jmp .Le5437
.Le54f3:
	lea rax, [rip + set_plugin_store_value]
	mov qword ptr [r15 + 152], rax
	xor eax, eax
	jmp .Le5437
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size open_plugin_store, . - open_plugin_store
.endif

// Puts a key and value into a plugin's store and saves the .bin file.
.ifndef FROM_C_set_plugin_store_value
	.section .text.set_plugin_store_value,"ax",@progbits
	.globl set_plugin_store_value
	.type set_plugin_store_value,@function
set_plugin_store_value:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 344
	mov r15, rsi
	mov rsi, qword ptr [rdi + 152]
	mov r13, rcx
	mov r12d, 4294967295
	test rsi, rsi
	sete al
	test r15, r15
	sete cl
	or cl, al
	jne .Le59a3
	mov rbx, rdi
	mov rdi, r15
	mov r14, r8
	mov qword ptr [rbp - 56], rsi
	mov qword ptr [rbp - 64], rdx
	call qword ptr [rip + strlen_ptr]
	lea rcx, [rax - 65]
	cmp rcx, -64
	jb .Le59a3
	xor ecx, ecx
	movabs rdx, 1125899906842627
	jmp .Le5588
	.byte 0x66,0x90
.Le5580:
	inc rcx
	cmp rax, rcx
	je .Le55c1
.Le5588:
	movzx esi, byte ptr [r15 + rcx]
	lea edi, [rsi - 58]
	cmp dil, -11
	ja .Le5580
	mov edi, esi
	and dil, -33
	add dil, -91
	cmp dil, -27
	ja .Le5580
	movzx esi, sil
	add esi, -45
	cmp esi, 50
	ja .Le59a3
	bt rdx, rsi
	jb .Le5580
	jmp .Le59a3
.Le55c1:
	mov qword ptr [rbp - 72], r13
	mov r13d, dword ptr [rbx + 132]
	xor r12d, r12d
	mov qword ptr [rbp - 80], r14
	test r13, r13
	je .Le560f
	mov qword ptr [rbp - 48], rbx
	mov r12, qword ptr [rbx + 136]
	mov rbx, qword ptr [rip + strcmp_ptr]
	xor r14d, r14d
	nop dword ptr [rax]
.Le55f0:
	mov rdi, r12
	mov rsi, r15
	call rbx
	test eax, eax
	jns .Le5616
	inc r14
	add r12, 96
	cmp r13, r14
	jne .Le55f0
	xor edx, edx
	mov r14d, r13d
	jmp .Le5627
.Le560f:
	xor r14d, r14d
	xor edx, edx
	jmp .Le562e
.Le5616:
	mov rdi, r12
	mov rsi, r15
	call qword ptr [rip + strcmp_ptr]
	test eax, eax
	sete dl
.Le5627:
	mov rbx, qword ptr [rbp - 48]
	xor r12d, r12d
.Le562e:
	mov rax, qword ptr [rbp - 64]
	mov rcx, qword ptr [rbp - 56]
	test rax, rax
	jne .Le5643
	test dl, dl
	je .Le59a3
.Le5643:
	cmp rax, 1
	movzx eax, dl
	vxorps xmm0, xmm0, xmm0
	mov r12d, 4294967294
	sbb r13d, -1
	vmovups ymmword ptr [rbp - 120], ymm0
	vmovups ymmword ptr [rbp - 144], ymm0
	vmovups ymmword ptr [rbp - 176], ymm0
	vmovups ymmword ptr [rbp - 208], ymm0
	vmovups ymmword ptr [rbp - 240], ymm0
	sub r13d, eax
	mov dword ptr [rbp - 108], r13d
	mov qword ptr [rbp - 88], rcx
	cmp r13d, 1024
	ja .Le59a3
	lea rdi, [rbp - 240]
	mov rsi, rbx
	mov dword ptr [rbp - 56], edx
	vzeroupper
	call qword ptr [rip + strcpy_ptr]
	mov edi, dword ptr [rbp - 108]
	test rdi, rdi
	je .Le579f
	mov esi, 96
	call qword ptr [rip + calloc_ptr]
	mov qword ptr [rbp - 104], rax
	test rax, rax
	je .Le593b
	mov rdx, qword ptr [rbp - 64]
	mov esi, dword ptr [rbp - 56]
	mov eax, r14d
	xor r13d, r13d
	xor r14d, r14d
	mov qword ptr [rbp - 48], rbx
	shl rax, 5
	lea r8, [rax + 2*rax]
	xor eax, eax
	jmp .Le5740
	nop
.Le56f0:
	mov rax, qword ptr [rbp - 48]
	mov ecx, r12d
	inc r12d
	lea rcx, [rcx + 2*rcx]
	shl rcx, 5
	mov rax, qword ptr [rax + 136]
	vmovups ymm0, ymmword ptr [rax + rcx]
	vmovups ymm1, ymmword ptr [rax + rcx + 32]
	vmovups ymm2, ymmword ptr [rax + rcx + 64]
	vmovups ymmword ptr [rdi + r13 + 64], ymm2
	vmovups ymmword ptr [rdi + r13 + 32], ymm1
	vmovups ymmword ptr [rdi + r13], ymm0
.Le572e:
	mov ebx, dword ptr [rbp - 108]
	inc r14
	add r13, 96
	mov eax, r12d
	cmp r14, rbx
	jae .Le5797
.Le5740:
	cmp r8, r13
	mov rdi, qword ptr [rbp - 104]
	sete cl
	and cl, sil
	movzx r12d, cl
	add r12d, eax
	test rdx, rdx
	je .Le56f0
	cmp r8, r13
	jne .Le56f0
	add rdi, r8
	mov rsi, r15
	mov rbx, r8
	vzeroupper
	call qword ptr [rip + strcpy_ptr]
	mov rdx, qword ptr [rbp - 64]
	mov rax, qword ptr [rbp - 104]
	mov rcx, qword ptr [rbp - 72]
	mov rdi, qword ptr [rbp - 80]
	mov esi, dword ptr [rbp - 56]
	mov r8, rbx
	mov qword ptr [rax + rbx + 72], rdx
	mov qword ptr [rax + rbx + 80], rcx
	mov qword ptr [rax + rbx + 88], rdi
	jmp .Le572e
.Le5797:
	mov r12d, 4294967294
	jmp .Le57a5
.Le579f:
	mov qword ptr [rbp - 48], rbx
	xor ebx, ebx
.Le57a5:
	lea rdi, [rbp - 240]
	vzeroupper
	call get_plugin_store_size
	test rax, rax
	je .Le5926
	mov rdi, rax
	mov r14, rax
	call qword ptr [rip + malloc_ptr]
	mov qword ptr [rbp - 96], rax
	test rax, rax
	je .Le5943
	lea r12, [rbp - 240]
	mov r15, rax
	mov rdi, r12
	call qword ptr [rip + strlen_ptr]
	mov r13, rax
	lea rdi, [r15 + 13]
	mov rsi, r12
	mov rdx, rax
	mov dword ptr [r15], 827536460
	mov dword ptr [r15 + 4], r14d
	mov dword ptr [r15 + 8], ebx
	mov qword ptr [rbp - 64], r14
	mov byte ptr [r15 + 12], r13b
	call qword ptr [rip + memcpy_ptr]
	lea r12, [r15 + r13 + 13]
	mov qword ptr [rbp - 56], r15
	test ebx, ebx
	je .Le5884
	mov r13, qword ptr [rbp - 104]
	mov r14, qword ptr [rip + memcpy_ptr]
	mov ebx, ebx
	nop dword ptr [rax]
.Le5830:
	mov rdi, r13
	call qword ptr [rip + strlen_ptr]
	mov r15, rax
	lea rdi, [r12 + 9]
	mov rsi, r13
	mov byte ptr [r12], r15b
	mov rdx, r15
	mov eax, dword ptr [r13 + 80]
	mov dword ptr [r12 + 1], eax
	mov eax, dword ptr [r13 + 88]
	mov dword ptr [r12 + 5], eax
	call r14
	mov rsi, qword ptr [r13 + 72]
	mov rdx, qword ptr [r13 + 80]
	lea r12, [r12 + r15 + 9]
	mov rdi, r12
	call r14
	mov qword ptr [r13 + 72], r12
	add r12, qword ptr [r13 + 80]
	add r13, 96
	dec rbx
	jne .Le5830
.Le5884:
	vmovaps ymm0, ymmword ptr [rip + block_ae98e0]
	mov r14, qword ptr [rbp - 64]
	mov r13, qword ptr [rbp - 56]
	lea r15, [rbp - 384]
	mov qword ptr [rbp - 384], 0
	mov dword ptr [rbp - 280], 0
	mov rdi, r15
	mov rdx, r14
	mov rsi, r13
	add rdx, -32
	vmovups ymmword ptr [rbp - 376], ymm0
	vzeroupper
	call sha256_update
	mov rdi, r15
	mov rsi, r12
	call sha256_final
	mov rbx, qword ptr [rbp - 48]
	lea rdx, [rip + aSBin]
	mov esi, 136
	mov rdi, r15
	xor eax, eax
	mov rcx, rbx
	call qword ptr [rip + snprintf_ptr]
	mov rdi, r15
	mov rsi, rbx
	mov rdx, r13
	mov rcx, r14
	call write_plugin_file_atomically
	test eax, eax
	je .Le5955
	mov rdi, qword ptr [rbp - 96]
	mov rbx, qword ptr [rip + free_ptr]
	call rbx
	mov rdi, qword ptr [rbp - 104]
	call rbx
	mov r12d, 4294967295
	jmp .Le59a3
.Le5926:
	mov rdi, qword ptr [rbp - 96]
	mov rbx, qword ptr [rip + free_ptr]
	call rbx
	mov rdi, qword ptr [rbp - 104]
	call rbx
	jmp .Le59a3
.Le593b:
	mov r12d, 4294967295
	jmp .Le59a3
.Le5943:
	mov rdi, qword ptr [rbp - 104]
	call qword ptr [rip + free_ptr]
	mov r12d, 4294967295
	jmp .Le59a3
.Le5955:
	mov rdi, rbx
	call free_plugin_store
	vmovups ymm0, ymmword ptr [rbp - 112]
	mov r12d, 1
	vmovups ymmword ptr [rbx + 128], ymm0
	vmovups ymm0, ymmword ptr [rbp - 240]
	vmovups ymm1, ymmword ptr [rbp - 208]
	vmovups ymm2, ymmword ptr [rbp - 176]
	vmovups ymm3, ymmword ptr [rbp - 144]
	vmovups ymmword ptr [rbx + 96], ymm3
	vmovups ymmword ptr [rbx + 64], ymm2
	vmovups ymmword ptr [rbx + 32], ymm1
	vmovups ymmword ptr [rbx], ymm0
.Le59a3:
	mov eax, r12d
	add rsp, 344
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
	int3
	int3
	int3
	int3
	int3
	.size set_plugin_store_value, . - set_plugin_store_value
.endif

// Creates a Luau state for a script, compiles it and prepares its first run.
.ifndef FROM_C_create_plugin_vm
	.section .text.create_plugin_vm,"ax",@progbits
	.globl create_plugin_vm
	.type create_plugin_vm,@function
create_plugin_vm:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov r13, rsi
	mov rbx, rdi
	mov edi, 1
	mov esi, 328
	mov r12, rdx
	call qword ptr [rip + calloc_ptr]
	mov r14d, 4294967295
	mov qword ptr [rbx + 408], rax
	test rax, rax
	je .Le5b54
	lea rdi, [rip + limited_luau_allocator]
	mov rsi, rax
	mov r15, rax
	mov qword ptr [rax + 8], rbx
	.byte 0x67,0xe8,0x0c,0x12,0x7c,0x00
	mov qword ptr [r15], rax
	test rax, rax
	je .Le5b54
	mov rdi, rax
	.byte 0x67,0xe8,0x67,0x15,0x7b,0x00
	mov qword ptr [rax], r15
	cmp dword ptr [rbx + 524], 0
	jne .Le5a52
	lea rdi, [r15 + 304]
	.byte 0x67,0xe8,0x9e,0xfe,0x7d,0x00
	mov qword ptr [r15 + 296], rax
	test rax, rax
	je .Le5b54
.Le5a52:
	mov rdx, r15
	mov rdi, r13
	mov rsi, r12
	add rdx, 280
	.byte 0x67,0xe8,0x48,0xfe,0x7d,0x00
	mov qword ptr [r15 + 288], rax
	test rax, rax
	je .Le5b54
	mov rdi, qword ptr [r15]
	lea rsi, [rip + setup_plugin_environment]
	xor edx, edx
	.byte 0x67,0xe8,0x56,0x05,0x7b,0x00
	mov rdi, qword ptr [r15 + 288]
	mov r14d, eax
	call qword ptr [rip + free_ptr]
	mov qword ptr [r15 + 288], 0
	test r14d, r14d
	je .Le5adb
	mov r15, qword ptr [r15]
	mov esi, 4294967295
	mov r14d, 4294967295
	mov rdi, r15
	.byte 0x67,0xe8,0x7f,0xe0,0x7a,0x00
	cmp eax, 5
	jne .Le5b32
	mov rdi, r15
	mov esi, 4294967295
	xor edx, edx
	.byte 0x67,0xe8,0x5a,0xe5,0x7a,0x00
	mov rcx, rax
	jmp .Le5b39
.Le5adb:
	cmp dword ptr [rbx + 524], 0
	je .Le5b0b
	mov rdi, qword ptr [r15]
	lea r14, [rip + library_896450]
	mov esi, 7
	mov edx, 150
	call r14
	mov rdi, qword ptr [r15]
	mov esi, 8
	mov edx, 250
	call r14
.Le5b0b:
	mov rdi, qword ptr [r15]
	.byte 0x67,0xe8,0x7c,0x14,0x7b,0x00
	lea rcx, [rip + check_script_time_limit]
	xor r14d, r14d
	mov qword ptr [rax + 8], rcx
	mov rax, qword ptr [rbx + 416]
	mov qword ptr [r15 + 264], rax
	jmp .Le5b54
.Le5b32:
	lea rcx, [rip + aScriptError]
.Le5b39:
	add rbx, 64
	lea rdx, [rip + aS]
	mov esi, 80
	xor eax, eax
	mov rdi, rbx
	call qword ptr [rip + snprintf_ptr]
.Le5b54:
	mov eax, r14d
	add rsp, 8
	pop rbx
	pop r12
	pop r13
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
	.size create_plugin_vm, . - create_plugin_vm
.endif

// Allocator that counts a script's memory and refuses above 16 MB.
.ifndef FROM_C_limited_luau_allocator
	.section .text.limited_luau_allocator,"ax",@progbits
	.globl limited_luau_allocator
	.type limited_luau_allocator,@function
limited_luau_allocator:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov r14, qword ptr [rdi + 272]
	test rsi, rsi
	mov rbx, rdi
	cmove rdx, rsi
	sub r14, rdx
	test rcx, rcx
	je .Le5bdb
	mov eax, 16777216
	sub rax, r14
	cmp rcx, rax
	ja .Le5c06
	mov rdi, rsi
	mov rsi, rcx
	mov r15, rcx
	call qword ptr [rip + realloc_ptr]
	test rax, rax
	je .Le5c06
	mov rcx, qword ptr [rbx + 8]
	add r14, r15
	mov qword ptr [rbx + 272], r14
	mov qword ptr [rcx + 25040], r14
	cmp qword ptr [rcx + 25048], r14
	jae .Le5c08
	mov qword ptr [rcx + 25048], r14
	jmp .Le5c08
.Le5bdb:
	mov rdi, rsi
	call qword ptr [rip + free_ptr]
	mov qword ptr [rbx + 272], r14
	mov rax, qword ptr [rbx + 8]
	mov qword ptr [rax + 25040], r14
	cmp qword ptr [rax + 25048], r14
	jae .Le5c06
	mov qword ptr [rax + 25048], r14
.Le5c06:
	xor eax, eax
.Le5c08:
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
	.size limited_luau_allocator, . - limited_luau_allocator
.endif

// Interrupt that aborts a script that ran too long.
.ifndef FROM_C_check_script_time_limit
	.section .text.check_script_time_limit,"ax",@progbits
	.globl check_script_time_limit
	.type check_script_time_limit,@function
check_script_time_limit:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 24
	mov r14d, esi
	mov rbx, rdi
	.byte 0x67,0xe8,0x07,0x0c,0x7b,0x00
	test r14d, r14d
	jns .Le6405
	mov r15, qword ptr [rax]
	mov eax, dword ptr [r15 + 240]
	inc eax
	mov dword ptr [r15 + 240], eax
	test al, 127
	jne .Le6405
	.byte 0x67,0xe8,0x25,0x9e,0xff,0xff
	sub rax, qword ptr [r15 + 248]
	cmp rax, 8
	jb .Le6405
	cmp rax, 31
	ja .Le6410
	cmp qword ptr [r15 + 256], -1
	lea r14, [rip + aClockFallback]
	je .Le6420
	lea rsi, [rbp - 40]
	mov edi, 14
	call qword ptr [rip + clock_gettime_ptr]
	test eax, eax
	jne .Le6420
	imul rax, qword ptr [rbp - 40], 1000000000
	add rax, qword ptr [rbp - 32]
	cmp rax, -1
	je .Le6420
	sub rax, qword ptr [r15 + 256]
	jb .Le6420
	cmp rax, 8000000
	jae .Le6419
.Le6405:
	add rsp, 24
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
.Le6410:
	lea r14, [rip + aWall]
	jmp .Le6420
.Le6419:
	lea r14, [rip + aCpu]
.Le6420:
	lea rsi, [rip + aTimeLimitExcee]
	mov rdi, rbx
	mov rdx, r14
	xor eax, eax
	.byte 0x67,0xe8,0xdb,0x0c,0x7b,0x00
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
	.size check_script_time_limit, . - check_script_time_limit
.endif

// Resumes a script's tick handlers that are due, within a time budget.
.ifndef FROM_C_run_plugin_tick
	.section .text.run_plugin_tick,"ax",@progbits
	.globl run_plugin_tick
	.type run_plugin_tick,@function
run_plugin_tick:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	mov rax, qword ptr [rdi + 416]
	mov r12, qword ptr [rdi + 408]
	mov qword ptr [rbp - 48], rdi
	mov rbx, rax
	sub rbx, qword ptr [r12 + 264]
	mov qword ptr [r12 + 264], rax
	.byte 0x67,0xe8,0x54,0x9d,0xff,0xff
	lea rsi, [rbp - 72]
	mov edi, 14
	mov qword ptr [r12 + 248], rax
	call qword ptr [rip + clock_gettime_ptr]
	mov rcx, -1
	test eax, eax
	jne .Le64aa
	imul rcx, qword ptr [rbp - 72], 1000000000
	add rcx, qword ptr [rbp - 64]
.Le64aa:
	mov qword ptr [r12 + 256], rcx
	xor eax, eax
	mov r13d, dword ptr [r12 + 232]
	test r13, r13
	je .Le6699
	mov r15, qword ptr [r12 + 16]
	test r15, r15
	je .Le651b
	mov rax, qword ptr [rbp - 48]
	mov rax, qword ptr [rax + 416]
	cmp rax, qword ptr [r12 + 32]
	jb .Le651b
	mov rdi, r15
	xor esi, esi
	xor edx, edx
	mov dword ptr [r12 + 236], 0
	.byte 0x67,0xe8,0x96,0x36,0x7b,0x00
	cmp eax, 1
	je .Le651b
	test eax, eax
	jne .Le6649
	mov rdi, r15
	xor esi, esi
	.byte 0x67,0xe8,0x8e,0xd1,0x7a,0x00
	mov qword ptr [r12 + 16], 0
.Le651b:
	cmp r13d, 1
	jne .Le6545
.Le6521:
	cmp dword ptr [r12 + 232], 1
	mov eax, 0
	jne .Le6699
	xor eax, eax
	cmp qword ptr [r12 + 16], 0
	sete al
	jmp .Le6699
.Le6545:
	vmovq xmm0, rbx
	.byte 0xc5,0xf9,0x62,0x05,0xfe,0xfd,0x9c,0x00
	lea r14, [r12 + 56]
	mov ebx, 1
	vsubpd xmm0, xmm0, xmmword ptr [rip + block_ab58e0]
	vshufpd xmm1, xmm0, xmm0, 1
	vaddsd xmm0, xmm1, xmm0
	vdivsd xmm0, xmm0, qword ptr [rip + long_aeeea8]
	vmovsd qword ptr [rbp - 56], xmm0
	jmp .Le659c
.Le657c:
	mov rdi, r15
	xor esi, esi
	.byte 0x67,0xe8,0x19,0xd1,0x7a,0x00
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Le6590:
	inc rbx
	add r14, 24
	cmp r13, rbx
	je .Le6521
.Le659c:
	mov r15, qword ptr [r14 - 16]
	test r15, r15
	je .Le6590
	mov rax, qword ptr [rbp - 48]
	mov rax, qword ptr [rax + 416]
	cmp rax, qword ptr [r14]
	jb .Le6590
	mov rdi, r15
	mov dword ptr [r12 + 236], ebx
	.byte 0x67,0xe8,0xba,0xfc,0x7a,0x00
	xor edx, edx
	test eax, eax
	jne .Le65f1
	mov edx, dword ptr [r14 - 8]
	mov rdi, r15
	mov esi, 4294957296
	.byte 0x67,0xe8,0x22,0xed,0x7a,0x00
	vmovsd xmm0, qword ptr [rbp - 56]
	mov rdi, r15
	.byte 0x67,0xe8,0xe4,0xde,0x7a,0x00
	mov edx, 1
.Le65f1:
	mov rdi, r15
	xor esi, esi
	.byte 0x67,0xe8,0x94,0x35,0x7b,0x00
	test eax, eax
	je .Le657c
	cmp eax, 1
	je .Le6590
	cmp eax, 2
	jne .Le6649
	mov rdi, r15
	mov esi, 4294967295
	.byte 0x67,0xe8,0x24,0xd5,0x7a,0x00
	cmp eax, 2
	jne .Le6649
	mov rdi, r15
	mov esi, 4294967295
	.byte 0x67,0xe8,0x31,0xdc,0x7a,0x00
	lea rcx, [rip + data_5305d18]
	cmp rax, rcx
	jne .Le6649
	mov rdi, r15
	.byte 0x67,0xe8,0x1c,0x05,0x7c,0x00
	jmp .Le6590
.Le6649:
	mov rdi, r15
	mov esi, 4294967295
	.byte 0x67,0xe8,0xe9,0xd4,0x7a,0x00
	cmp eax, 5
	jne .Le6671
	mov rdi, r15
	mov esi, 4294967295
	xor edx, edx
	.byte 0x67,0xe8,0xc4,0xd9,0x7a,0x00
	mov rcx, rax
	jmp .Le6678
.Le6671:
	lea rcx, [rip + aScriptError]
.Le6678:
	mov rdi, qword ptr [rbp - 48]
	lea rdx, [rip + aS]
	mov esi, 80
	xor eax, eax
	add rdi, 64
	call qword ptr [rip + snprintf_ptr]
	mov eax, 4294967295
.Le6699:
	add rsp, 40
	pop rbx
	pop r12
	pop r13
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
	.size run_plugin_tick, . - run_plugin_tick
.endif

// Runs a script's stop callback and releases its callback state.
.ifndef FROM_C_run_plugin_stop_callback
	.section .text.run_plugin_stop_callback,"ax",@progbits
	.globl run_plugin_stop_callback
	.type run_plugin_stop_callback,@function
run_plugin_stop_callback:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 16
	mov r14, qword ptr [rdi + 408]
	mov rbx, rdi
	test r14, r14
	je .Le6798
	cmp qword ptr [r14], 0
	je .Le678b
	cmp dword ptr [r14 + 316], 0
	je .Le6782
	cmp dword ptr [rbx + 144], 1
	jne .Le6782
	cmp dword ptr [rbx + 524], 0
	je .Le6710
	mov rdi, qword ptr [r14 + 16]
	test rdi, rdi
	je .Le6782
	.byte 0x67,0xe8,0x75,0xfb,0x7a,0x00
	cmp eax, 1
	jne .Le6782
.Le6710:
	.byte 0x67,0xe8,0xba,0x9a,0xff,0xff
	lea rsi, [rbp - 32]
	mov edi, 14
	mov qword ptr [r14 + 248], rax
	call qword ptr [rip + clock_gettime_ptr]
	mov rcx, -1
	test eax, eax
	jne .Le6743
	imul rcx, qword ptr [rbp - 32], 1000000000
	add rcx, qword ptr [rbp - 24]
.Le6743:
	mov qword ptr [r14 + 256], rcx
	mov esi, 4294957296
	mov rdi, qword ptr [r14]
	mov edx, dword ptr [r14 + 316]
	.byte 0x67,0xe8,0xa1,0xeb,0x7a,0x00
	mov rdi, qword ptr [r14]
	xor esi, esi
	xor edx, edx
	xor ecx, ecx
	.byte 0x67,0xe8,0xc2,0xf6,0x7a,0x00
	test eax, eax
	je .Le6782
	lea rsi, [rip + aErrorInStopCal]
	mov rdi, rbx
	.byte 0x67,0xe8,0x9e,0x9a,0xff,0xff
.Le6782:
	mov rdi, qword ptr [r14]
	.byte 0x67,0xe8,0xf5,0x07,0x7c,0x00
.Le678b:
	mov rdi, qword ptr [r14 + 296]
	call qword ptr [rip + free_ptr]
.Le6798:
	mov rdi, r14
	call qword ptr [rip + free_ptr]
	mov qword ptr [rbx + 408], 0
	add rsp, 16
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
	int3
	int3
	int3
	int3
	.size run_plugin_stop_callback, . - run_plugin_stop_callback
.endif

// Returns the plugin record of the running Luau state.
.ifndef FROM_C_get_current_plugin_vm
	.section .text.get_current_plugin_vm,"ax",@progbits
	.globl get_current_plugin_vm
	.type get_current_plugin_vm,@function
get_current_plugin_vm:
	push rbp
	mov rbp, rsp
	.byte 0x67,0xe8,0xc6,0x07,0x7b,0x00
	mov rax, qword ptr [rax]
	pop rbp
	ret
	int3
	.size get_current_plugin_vm, . - get_current_plugin_vm
.endif
