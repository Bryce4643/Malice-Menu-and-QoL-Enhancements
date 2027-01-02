// The exact code of loader/lua_plugins.c, function by function. Assembled, it is byte for byte what the original has.
	.include "loader/names.inc"
	.intel_syntax noprefix

// Checks whether a PC mod closed the game and if so keeps saved settings from going in.
.ifndef FROM_C_check_third_party_mod_crash
	.section .text.check_third_party_mod_crash,"ax",@progbits
	.globl check_third_party_mod_crash
	.type check_third_party_mod_crash,@function
check_third_party_mod_crash:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 232
	mov rax, qword ptr [rip + risky_option_started_at]
	mov rcx, qword ptr [rip + vipatch_applying_since]
	mov r12, qword ptr [rip + malloc_ptr]
	xor r13d, r13d
	mov qword ptr [rbp - 48], rax
	mov qword ptr [rbp - 56], rcx
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L12af0:
	mov edi, 262145
	call r12
	xor edi, edi
	mov r15, rax
	call qword ptr [rip + time_ptr]
	mov r14, rax
	add r14, -30
	mov qword ptr [rbp - 64], r14
	test r15, r15
	je .L12c80
	lea rdi, [rip + aDataLeonidaMod_2]
	lea rsi, [rbp - 216]
	call qword ptr [rip + stat_ptr]
	test eax, eax
	jne .L12c80
	cmp qword ptr [rbp - 176], r14
	jl .L12c80
	lea rdi, [rip + aDataLeonidaMod_2]
	lea rsi, [rip + aRb]
	call qword ptr [rip + fopen_ptr]
	test rax, rax
	je .L12b8e
	mov esi, 1
	mov edx, 262144
	mov rdi, r15
	mov rcx, rax
	mov r12, rax
	call qword ptr [rip + fread_ptr]
	mov rcx, qword ptr [rip + __isthreaded_ptr]
	mov r14, rax
	cmp dword ptr [rcx], 0
	je .L12ba3
	mov rdi, r12
	call qword ptr [rip + ferror_ptr]
	mov ebx, eax
	jmp .L12baf
.L12b8e:
	call qword ptr [rip + __error_ptr]
	xor r14d, r14d
	sub r14d, dword ptr [rax]
	mov r12, qword ptr [rip + malloc_ptr]
	jmp .L12bd7
.L12ba3:
	mov eax, 262
	bextr ebx, dword ptr [r12 + 16], eax
.L12baf:
	mov rdi, r12
	call qword ptr [rip + fclose_ptr]
	mov r12, qword ptr [rip + malloc_ptr]
	cmp r14, 262144
	mov eax, 4294967269
	cmove r14d, eax
	test ebx, ebx
	jne .L12c80
.L12bd7:
	test r14d, r14d
	jle .L12c80
	lea rbx, [rbp - 272]
	mov eax, r14d
	lea rdi, [rbp - 64]
	mov rsi, rbx
	mov byte ptr [r15 + rax], 0
	.byte 0x67,0xe8,0x54,0x09,0x06,0x00
	mov esi, 24
	lea rdi, [rbp - 96]
	lea rdx, [rip + aYMDHM]
	mov rcx, rbx
	call qword ptr [rip + strftime_ptr]
	mov rdi, r15
	lea rsi, [rip + aSuspected]
	call qword ptr [rip + strstr_ptr]
	test rax, rax
	jne .L12cda
	mov rdi, r15
	jmp .L12c43
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L12c40:
	mov rdi, r14
.L12c43:
	lea rsi, [rip + aCrashed]
	call qword ptr [rip + strstr_ptr]
	test rax, rax
	je .L12c80
	cmp byte ptr [rax + 13], 50
	lea r14, [rax + 13]
	jne .L12c40
	mov edx, 16
	mov rdi, r14
	lea rsi, [rbp - 96]
	call qword ptr [rip + strncmp_ptr]
	test eax, eax
	js .L12c40
	jmp .L12cda
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L12c80:
	mov rdi, r15
	call qword ptr [rip + free_ptr]
	xor r14d, r14d
	cmp r13d, 4
	je .L12de2
	mov edi, 7441
	mov esi, 1
	call open_local_port_socket
	mov ebx, eax
	call qword ptr [rip + __error_ptr]
	test ebx, ebx
	jns .L12ccd
	cmp dword ptr [rax], 48
	jne .L12de2
	mov edi, 1
	call qword ptr [rip + sleep_ptr]
	inc r13d
	jmp .L12af0
.L12ccd:
	mov edi, ebx
	call qword ptr [rip + close_ptr]
	jmp .L12de2
.L12cda:
	mov rdi, r15
	call qword ptr [rip + free_ptr]
	cmp qword ptr [rbp - 48], 0
	je .L12cf7
	lea rdi, [rip + aDataLeonidaCon_3]
	call qword ptr [rip + remove_ptr]
.L12cf7:
	cmp qword ptr [rbp - 56], 0
	je .L12db8
	lea rdi, [rip + aDataLeonidaCon_4]
	lea rsi, [rip + modes]
	call qword ptr [rip + fopen_ptr]
	mov dword ptr [rbp - 216], 0
	test rax, rax
	je .L12d6d
	mov rbx, rax
	mov rdi, rax
	lea rsi, [rip + aD_0]
	lea rdx, [rbp - 216]
	xor eax, eax
	call qword ptr [rip + fscanf_ptr]
	cmp eax, 1
	jne .L12d4f
	cmp dword ptr [rbp - 216], 0
	jg .L12d59
.L12d4f:
	mov dword ptr [rbp - 216], 1
.L12d59:
	mov rdi, rbx
	call qword ptr [rip + fclose_ptr]
	mov eax, dword ptr [rbp - 216]
	cmp eax, 1
	jg .L12d7c
.L12d6d:
	lea rdi, [rip + aDataLeonidaCon_4]
	call qword ptr [rip + remove_ptr]
	jmp .L12db8
.L12d7c:
	cmp eax, 99
	mov ecx, 99
	lea rbx, [rbp - 216]
	lea rdx, [rip + aD]
	mov esi, 8
	cmovb ecx, eax
	mov rdi, rbx
	xor eax, eax
	dec ecx
	call qword ptr [rip + snprintf_ptr]
	lea rdi, [rip + aDataLeonidaCon_4]
	mov rsi, rbx
	mov edx, eax
	call write_file_atomically
.L12db8:
	lea rdi, [rip + aPcModsTheGameW]
	xor eax, eax
	call log_printf
	mov r14d, 1
	mov qword ptr [rip + vipatch_applying_since], 0
	mov qword ptr [rip + risky_option_started_at], 0
.L12de2:
	mov eax, r14d
	add rsp, 232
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
	.size check_third_party_mod_crash, . - check_third_party_mod_crash
.endif

// Checks whether a PC mod closed the game and if so keeps saved settings from going in.
.ifndef FROM_C_check_third_party_mod_crash_7f670
	.section .text.check_third_party_mod_crash_7f670,"ax",@progbits
	.globl check_third_party_mod_crash_7f670
	.type check_third_party_mod_crash_7f670,@function
check_third_party_mod_crash_7f670:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 232
	mov rax, qword ptr [rip + risky_option_started_at_v1003]
	mov rcx, qword ptr [rip + vipatch_applying_since_v1003]
	mov r12, qword ptr [rip + malloc_ptr]
	xor r13d, r13d
	mov qword ptr [rbp - 48], rax
	mov qword ptr [rbp - 56], rcx
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L7f6b0:
	mov edi, 262145
	call r12
	xor edi, edi
	mov r15, rax
	call qword ptr [rip + time_ptr]
	mov r14, rax
	add r14, -30
	mov qword ptr [rbp - 64], r14
	test r15, r15
	je .L7f840
	lea rdi, [rip + aDataLeonidaMod_2]
	lea rsi, [rbp - 216]
	call qword ptr [rip + stat_ptr]
	test eax, eax
	jne .L7f840
	cmp qword ptr [rbp - 176], r14
	jl .L7f840
	lea rdi, [rip + aDataLeonidaMod_2]
	lea rsi, [rip + aRb]
	call qword ptr [rip + fopen_ptr]
	test rax, rax
	je .L7f74e
	mov esi, 1
	mov edx, 262144
	mov rdi, r15
	mov rcx, rax
	mov r12, rax
	call qword ptr [rip + fread_ptr]
	mov rcx, qword ptr [rip + __isthreaded_ptr]
	mov r14, rax
	cmp dword ptr [rcx], 0
	je .L7f763
	mov rdi, r12
	call qword ptr [rip + ferror_ptr]
	mov ebx, eax
	jmp .L7f76f
.L7f74e:
	call qword ptr [rip + __error_ptr]
	xor r14d, r14d
	sub r14d, dword ptr [rax]
	mov r12, qword ptr [rip + malloc_ptr]
	jmp .L7f797
.L7f763:
	mov eax, 262
	bextr ebx, dword ptr [r12 + 16], eax
.L7f76f:
	mov rdi, r12
	call qword ptr [rip + fclose_ptr]
	mov r12, qword ptr [rip + malloc_ptr]
	cmp r14, 262144
	mov eax, 4294967269
	cmove r14d, eax
	test ebx, ebx
	jne .L7f840
.L7f797:
	test r14d, r14d
	jle .L7f840
	lea rbx, [rbp - 272]
	mov eax, r14d
	lea rdi, [rbp - 64]
	mov rsi, rbx
	mov byte ptr [r15 + rax], 0
	.byte 0x67,0xe8,0x94,0x3d,0xff,0xff
	mov esi, 24
	lea rdi, [rbp - 96]
	lea rdx, [rip + aYMDHM]
	mov rcx, rbx
	call qword ptr [rip + strftime_ptr]
	mov rdi, r15
	lea rsi, [rip + aSuspected]
	call qword ptr [rip + strstr_ptr]
	test rax, rax
	jne .L7f89a
	mov rdi, r15
	jmp .L7f803
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L7f800:
	mov rdi, r14
.L7f803:
	lea rsi, [rip + aCrashed]
	call qword ptr [rip + strstr_ptr]
	test rax, rax
	je .L7f840
	cmp byte ptr [rax + 13], 50
	lea r14, [rax + 13]
	jne .L7f800
	mov edx, 16
	mov rdi, r14
	lea rsi, [rbp - 96]
	call qword ptr [rip + strncmp_ptr]
	test eax, eax
	js .L7f800
	jmp .L7f89a
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L7f840:
	mov rdi, r15
	call qword ptr [rip + free_ptr]
	xor r14d, r14d
	cmp r13d, 4
	je .L7f9a2
	mov edi, 7441
	mov esi, 1
	call open_local_port_socket_92fb0
	mov ebx, eax
	call qword ptr [rip + __error_ptr]
	test ebx, ebx
	jns .L7f88d
	cmp dword ptr [rax], 48
	jne .L7f9a2
	mov edi, 1
	call qword ptr [rip + sleep_ptr]
	inc r13d
	jmp .L7f6b0
.L7f88d:
	mov edi, ebx
	call qword ptr [rip + close_ptr]
	jmp .L7f9a2
.L7f89a:
	mov rdi, r15
	call qword ptr [rip + free_ptr]
	cmp qword ptr [rbp - 48], 0
	je .L7f8b7
	lea rdi, [rip + aDataLeonidaCon_3]
	call qword ptr [rip + remove_ptr]
.L7f8b7:
	cmp qword ptr [rbp - 56], 0
	je .L7f978
	lea rdi, [rip + aDataLeonidaCon_4]
	lea rsi, [rip + modes]
	call qword ptr [rip + fopen_ptr]
	mov dword ptr [rbp - 216], 0
	test rax, rax
	je .L7f92d
	mov rbx, rax
	mov rdi, rax
	lea rsi, [rip + aD_0]
	lea rdx, [rbp - 216]
	xor eax, eax
	call qword ptr [rip + fscanf_ptr]
	cmp eax, 1
	jne .L7f90f
	cmp dword ptr [rbp - 216], 0
	jg .L7f919
.L7f90f:
	mov dword ptr [rbp - 216], 1
.L7f919:
	mov rdi, rbx
	call qword ptr [rip + fclose_ptr]
	mov eax, dword ptr [rbp - 216]
	cmp eax, 1
	jg .L7f93c
.L7f92d:
	lea rdi, [rip + aDataLeonidaCon_4]
	call qword ptr [rip + remove_ptr]
	jmp .L7f978
.L7f93c:
	cmp eax, 99
	mov ecx, 99
	lea rbx, [rbp - 216]
	lea rdx, [rip + aD]
	mov esi, 8
	cmovb ecx, eax
	mov rdi, rbx
	xor eax, eax
	dec ecx
	call qword ptr [rip + snprintf_ptr]
	lea rdi, [rip + aDataLeonidaCon_4]
	mov rsi, rbx
	mov edx, eax
	call write_file_atomically_93410
.L7f978:
	lea rdi, [rip + aPcModsTheGameW]
	xor eax, eax
	call log_printf_7eef0
	mov r14d, 1
	mov qword ptr [rip + vipatch_applying_since_v1003], 0
	mov qword ptr [rip + risky_option_started_at_v1003], 0
.L7f9a2:
	mov eax, r14d
	add rsp, 232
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
	.size check_third_party_mod_crash_7f670, . - check_third_party_mod_crash_7f670
.endif
