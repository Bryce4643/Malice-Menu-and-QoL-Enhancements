// The exact code of loader/startup.c, function by function. Assembled, it is byte for byte what the original has.
	.include "loader/names.inc"
	.intel_syntax noprefix

// Entry point: clears the zeroed data area, keeps the payload arguments, sets up and runs the program.
.ifndef FROM_C_start_payload
	.section .text.start_payload,"ax",@progbits
	.globl start_payload
	.type start_payload,@function
start_payload:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov r14, rdi
	lea rax, [rip + payload_bss_start]
	cmp rax, qword ptr [rip + munmap_ptr]
	jae .L5c
	xor ecx, ecx
	lea rdx, [rip + data_56c4fc0]
	sub rdx, rax
	nop dword ptr [rax]
.L50:
	mov byte ptr [rax + rcx], 0
	inc rcx
	cmp rdx, rcx
	jne .L50
.L5c:
	mov qword ptr [rip + payload_bss_start], r14
	mov rdi, r14
	.byte 0x67,0xe8,0x44,0x03,0x00,0x00
	test eax, eax
	.byte 0x75,0x77
	mov rdi, r14
	.size start_payload, . - start_payload
.endif

// Initializes syscalls, kernel access, rtld and patches, resolves libc symbols, then runs and exits.
.ifndef FROM_C_init_payload_runtime
	.section .text.init_payload_runtime,"ax",@progbits
	.globl init_payload_runtime
	.type init_payload_runtime,@function
init_payload_runtime:
	.byte 0x67,0xe8,0x37,0x20,0x00,0x00
	test eax, eax
	jne .Le7
	.byte 0x67,0xe8,0x3d,0x07,0x00,0x00
	test eax, eax
	jne .Le7
	lea rdx, [rip + aIsthreaded_0]
	mov ebx, 4294967295
	mov edi, 4294967295
	mov esi, 2
	.byte 0x67,0xe8,0x2d,0x2b,0x00,0x00
	test rax, rax
	je .Lc3
	mov dword ptr [rax], 1
	.byte 0x67,0xe8,0xfc,0x6a,0x00,0x00
	test eax, eax
	je .Lcc
	mov ebx, eax
	lea rdi, [rip + aUnableToInitia]
	jmp .Ldf
.Lc3:
	lea rdi, [rip + aUnableToResolv]
	jmp .Ldf
.Lcc:
	.byte 0x67,0xe8,0xbe,0x43,0x00,0x00
	test eax, eax
	je .L10c
	mov ebx, eax
	lea rdi, [rip + aUnableToInitia_0]
.Ldf:
	.byte 0x67,0xe8,0x4b,0x05,0x00,0x00
	mov eax, ebx
	.globl inside_e7
inside_e7:
.Le7:
	test eax, eax
	je .L112
.Leb:
	mov rdi, r14
	mov ebx, eax
	mov esi, eax
	.byte 0x67,0xe8,0xc8,0x6e,0x00,0x00
	mov rax, qword ptr [r14 + 40]
	test rax, rax
	je .L2d1
	mov dword ptr [rax], ebx
	jmp .L2d1
.L10c:
	xor eax, eax
	test eax, eax
	jne .Leb
.L112:
	mov qword ptr [rbp - 48], r14
	mov qword ptr [rip + startup_long_3687310], rbp
	mov qword ptr [rip + startup_long_3687320], rsp
	lea rax, [rip + inside_13e]
	mov qword ptr [rip + startup_long_3687318], rax
	xor eax, eax
	test eax, eax
	jne .L2d1
	jmp .L14b
	.globl inside_13e
inside_13e:
	mov eax, 1
	test eax, eax
	jne .L2d1
.L14b:
	lea rdx, [rip + aGetargc]
	mov edi, 4294967295
	mov esi, 1
	.byte 0x67,0xe8,0x6e,0x2a,0x00,0x00
	test rax, rax
	jne .L183
	lea rdx, [rip + aGetargc]
	mov edi, 4294967295
	mov esi, 8193
	.byte 0x67,0xe8,0x52,0x2a,0x00,0x00
	test rax, rax
	je .L1ce
.L183:
	mov rbx, rax
	lea rdx, [rip + aGetargv]
	mov edi, 4294967295
	mov esi, 1
	.byte 0x67,0xe8,0x33,0x2a,0x00,0x00
	test rax, rax
	jne .L1be
	lea rdx, [rip + aGetargv]
	mov edi, 4294967295
	mov esi, 8193
	.byte 0x67,0xe8,0x17,0x2a,0x00,0x00
	test rax, rax
	je .L1ce
.L1be:
	mov r15, rax
	call rbx
	mov r14d, eax
	call r15
	mov rbx, rax
	jmp .L1d3
.L1ce:
	xor ebx, ebx
	xor r14d, r14d
.L1d3:
	lea rdx, [rip + aEnviron]
	mov edi, 4294967295
	mov esi, 1
	.byte 0x67,0xe8,0xe6,0x29,0x00,0x00
	mov r12, rax
	test rax, rax
	jne .L20c
	lea rdx, [rip + aEnviron]
	mov edi, 4294967295
	mov esi, 8193
	.byte 0x67,0xe8,0xc7,0x29,0x00,0x00
	mov r12, rax
.L20c:
	lea rdx, [rip + aProgname]
	mov r15d, 4294967295
	mov edi, 4294967295
	mov esi, 1
	.byte 0x67,0xe8,0xa7,0x29,0x00,0x00
	test rax, rax
	jne .L256
	lea rdx, [rip + aProgname]
	mov edi, 4294967295
	mov esi, 8193
	.byte 0x67,0xe8,0x8b,0x29,0x00,0x00
	mov rcx, rax
	test rax, rax
	lea rax, [rip + byte_a816a4]
	cmovne rax, rcx
.L256:
	mov rdi, rax
	.byte 0x67,0xe8,0x11,0x5b,0x00,0x00
	test rax, rax
	je .L2bc
	mov r13, rax
	mov rdi, rax
	.byte 0x67,0xe8,0x00,0x66,0x00,0x00
	mov rdi, r13
	.byte 0x67,0xe8,0x07,0x3f,0x00,0x00
	test eax, eax
	je .L291
	mov r15d, eax
	mov rdi, qword ptr [rip + payload_bss_start]
	mov esi, eax
	.byte 0x67,0xe8,0x31,0x6d,0x00,0x00
	jmp .L2b3
.L291:
	mov rdi, r13
	mov esi, r14d
	mov rdx, rbx
	mov rcx, r12
	.byte 0x67,0xe8,0x8d,0x3f,0x00,0x00
	test eax, eax
	je .L2fe
	mov r15d, eax
	mov rdi, r13
	.byte 0x67,0xe8,0xfd,0x40,0x00,0x00
.L2b3:
	mov rdi, r13
	.byte 0x67,0xe8,0xc4,0x41,0x00,0x00
.L2bc:
	test r15d, r15d
	je .L2d1
.L2c1:
	mov rax, qword ptr [rbp - 48]
	mov rax, qword ptr [rax + 40]
	test rax, rax
	je .L2d1
	mov dword ptr [rax], r15d
.L2d1:
	lea rdx, [rip + aScekerneldlsym]
	mov edi, 4294967295
	mov esi, 8193
	.byte 0x67,0xe8,0xe8,0x28,0x00,0x00
	test rax, rax
	je .L350
	xor eax, eax
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L2fe:
	mov edi, r14d
	mov rsi, rbx
	mov rdx, r12
	.byte 0x67,0xe8,0x63,0x71,0x00,0x00
	mov rcx, qword ptr [rip + payload_bss_start]
	mov rcx, qword ptr [rcx + 40]
	test rcx, rcx
	je .L31f
	mov dword ptr [rcx], eax
.L31f:
	mov rdi, r13
	.byte 0x67,0xe8,0x38,0x40,0x00,0x00
	mov ebx, eax
	mov rdi, r13
	.byte 0x67,0xe8,0x7d,0x40,0x00,0x00
	mov r15d, eax
	mov rdi, r13
	.byte 0x67,0xe8,0x41,0x41,0x00,0x00
	test ebx, ebx
	cmovne r15d, ebx
	test r15d, r15d
	jne .L2c1
	jmp .L2d1
.L350:
	mov rax, qword ptr [rip + payload_bss_start]
	mov rax, qword ptr [rax + 40]
	xor ebx, ebx
	test rax, rax
	je .L364
	mov ebx, dword ptr [rax]
.L364:
	lea rdx, [rip + aExit]
	mov edi, 4294967295
	mov esi, 2
	.byte 0x67,0xe8,0x55,0x28,0x00,0x00
	test rax, rax
	je .L384
	mov edi, ebx
	call rax
.L384:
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
	.size init_payload_runtime, . - init_payload_runtime
.endif

// Resolves sceKernelDlsym and getpid and keeps the address used for raw syscalls.
.ifndef FROM_C_init_syscall_gadget
	.section .text.init_syscall_gadget,"ax",@progbits
	.globl init_syscall_gadget
	.type init_syscall_gadget,@function
init_syscall_gadget:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	mov qword ptr [rbp - 16], 0
	lea rsi, [rip + aScekerneldlsym]
	lea rdx, [rbp - 16]
	mov edi, 1
	call qword ptr [rbx]
	test eax, eax
	je .L3e9
	lea rsi, [rip + aScekerneldlsym]
	lea rdx, [rbp - 16]
	mov edi, 8193
	call qword ptr [rbx]
.L3e9:
	mov rax, qword ptr [rbx]
	cmp qword ptr [rbp - 16], rax
	je .L3fb
	mov qword ptr [rip + syscall_gadget_address], rax
	jmp .L429
.L3fb:
	lea rsi, [rip + aGetpid_0]
	lea rdx, [rip + syscall_gadget_address]
	mov edi, 1
	call rax
	test eax, eax
	je .L429
	lea rsi, [rip + aGetpid_0]
	lea rdx, [rip + syscall_gadget_address]
	mov edi, 8193
	call qword ptr [rbx]
.L429:
	mov rax, qword ptr [rip + syscall_gadget_address]
	test rax, rax
	je .L444
	add rax, 10
	mov qword ptr [rip + syscall_gadget_address], rax
	xor eax, eax
	jmp .L449
.L444:
	mov eax, 4294967295
.L449:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size init_syscall_gadget, . - init_syscall_gadget
.endif

// Resolves the C functions of the loader and sets up all library backends.
.ifndef FROM_C_init_runtime_linker
	.section .text.init_runtime_linker,"ax",@progbits
	.globl init_runtime_linker
	.type init_runtime_linker,@function
init_runtime_linker:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	lea rdx, [rip + aStrcpy_0]
	mov ebx, 4294967295
	mov edi, 4294967295
	mov esi, 2
	.byte 0x67,0xe8,0x1e,0xe7,0xff,0xff
	mov qword ptr [rip + linker_strcpy], rax
	test rax, rax
	je .L460e
	lea rdx, [rip + aStrcat_0]
	mov edi, 4294967295
	mov esi, 2
	.byte 0x67,0xe8,0xf7,0xe6,0xff,0xff
	mov qword ptr [rip + linker_strcat], rax
	test rax, rax
	je .L460e
	lea rdx, [rip + aStrcmp_0]
	mov edi, 4294967295
	mov esi, 2
	.byte 0x67,0xe8,0xd0,0xe6,0xff,0xff
	mov qword ptr [rip + linker_strcmp], rax
	test rax, rax
	je .L460e
	lea rdx, [rip + aStrncmp_0]
	mov edi, 4294967295
	mov esi, 2
	.byte 0x67,0xe8,0xa9,0xe6,0xff,0xff
	mov qword ptr [rip + linker_strncmp], rax
	test rax, rax
	je .L460e
	lea rdx, [rip + aStrlen_0]
	mov edi, 4294967295
	mov esi, 2
	.byte 0x67,0xe8,0x82,0xe6,0xff,0xff
	mov qword ptr [rip + linker_strlen], rax
	test rax, rax
	je .L460e
	lea rdx, [rip + aSprintf_0]
	mov edi, 4294967295
	mov esi, 2
	.byte 0x67,0xe8,0x5b,0xe6,0xff,0xff
	mov qword ptr [rip + linker_sprintf], rax
	test rax, rax
	je .L460e
	lea rdx, [rip + aCalloc_0]
	mov edi, 4294967295
	mov esi, 2
	.byte 0x67,0xe8,0x34,0xe6,0xff,0xff
	mov qword ptr [rip + linker_calloc], rax
	test rax, rax
	je .L460e
	lea rdx, [rip + aFree_0]
	mov edi, 4294967295
	mov esi, 2
	.byte 0x67,0xe8,0x11,0xe6,0xff,0xff
	mov qword ptr [rip + linker_free], rax
	test rax, rax
	je .L460e
	lea rdx, [rip + aGetenv_0]
	mov edi, 4294967295
	mov esi, 2
	.byte 0x67,0xe8,0xee,0xe5,0xff,0xff
	mov qword ptr [rip + linker_getenv], rax
	test rax, rax
	je .L460e
	.byte 0x67,0xe8,0xac,0x15,0x00,0x00
	test eax, eax
	jne .L460c
	.byte 0x67,0xe8,0x62,0x0d,0x00,0x00
	test eax, eax
	jne .L460c
	.byte 0x67,0xe8,0xd8,0x1f,0x00,0x00
	test eax, eax
	je .L4617
.L460c:
	mov ebx, eax
.L460e:
	mov eax, ebx
	add rsp, 8
	pop rbx
	pop rbp
	ret
.L4617:
	add rsp, 8
	pop rbx
	pop rbp
	jmp resolve_argument_functions
	nop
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
	.size init_runtime_linker, . - init_runtime_linker
.endif

// Shows a notification and log line that the firmware is not supported, then exits.
.ifndef FROM_C_report_unsupported_firmware
	.section .text.report_unsupported_firmware,"ax",@progbits
	.globl report_unsupported_firmware
	.type report_unsupported_firmware,@function
report_unsupported_firmware:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	mov dword ptr [rbp - 52], esi
	mov r15, rdi
	mov qword ptr [rbp - 48], 0
	mov qword ptr [rbp - 64], 0
	xor ebx, ebx
	.byte 0x67,0xe8,0x71,0xb0,0xff,0xff
	lea rcx, [rip + aLeonidaCannotS]
	lea r12, [rip + unsupported_firmware_message]
	nop dword ptr [rax]
.L7000:
	movzx edx, byte ptr [rbx + rcx]
	mov byte ptr [rbx + r12 + 45], dl
	inc rbx
	cmp rbx, 43
	jne .L7000
	mov r13d, 43
	mov ecx, 32
	lea rdx, [rip + a0123456789abcd]
	jmp .L7044
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L7030:
	add r13d, 2
	mov esi, esi
	mov byte ptr [rsi + r12 + 45], 46
.L703c:
	add ecx, -4
	cmp ecx, 19
	jbe .L7069
.L7044:
	lea esi, [rcx - 4]
	shrx esi, eax, esi
	and esi, 15
	movzx edi, byte ptr [rsi + rdx]
	lea esi, [r13 + 1]
	mov r8d, r13d
	mov byte ptr [r8 + r12 + 45], dil
	cmp ecx, 28
	je .L7030
	mov r13d, esi
	jmp .L703c
.L7069:
	mov ebx, r13d
	xor r14d, r14d
	lea rax, [rip + aNothingWasChan]
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L7080:
	lea ecx, [rbx + r14]
	movzx edx, byte ptr [r14 + rax]
	mov byte ptr [rcx + r12 + 45], dl
	inc r14
	cmp r14, 60
	jne .L7080
	lea rsi, [rip + aScekernelsendn_0]
	lea rdx, [rbp - 48]
	mov edi, 1
	call qword ptr [r15]
	test eax, eax
	je .L70c1
	lea rsi, [rip + aScekernelsendn_0]
	lea rdx, [rbp - 48]
	mov edi, 8193
	call qword ptr [r15]
.L70c1:
	mov qword ptr [rbp - 72], r15
	mov rax, qword ptr [rbp - 48]
	test rax, rax
	je .L70e0
	lea rsi, [rip + unsupported_firmware_message]
	mov edx, 3120
	xor edi, edi
	xor ecx, ecx
	call rax
.L70e0:
	lea rsi, [rip + path]
	lea r15, [rip + do_syscall]
	mov edi, 136
	mov edx, 511
	xor eax, eax
	call r15
	lea rsi, [rip + aDataLeonidaLog]
	mov edi, 136
	mov edx, 511
	xor eax, eax
	call r15
	lea rsi, [rip + old]
	mov edi, 5
	mov edx, 521
	mov ecx, 438
	xor eax, eax
	call r15
	test rax, rax
	js .L716c
	mov r15, rax
	add rbx, r14
	lea ecx, [r13 + r14 + 1]
	mov eax, ebx
	lea rdx, [rip + startup_data_3687c45]
	mov byte ptr [rax + r12 + 45], 10
	mov edi, 4
	mov rsi, r15
	xor eax, eax
	lea rbx, [rip + do_syscall]
	call rbx
	mov edi, 6
	mov rsi, r15
	xor eax, eax
	call rbx
.L716c:
	lea rax, [rip + kernel_process_list_address]
	cmp qword ptr [rax], 0
	jne .L71aa
	lea rsi, [rip + aExit]
	lea rdx, [rbp - 64]
	mov edi, 2
	mov rax, qword ptr [rbp - 72]
	call qword ptr [rax]
	test eax, eax
	sete cl
	mov rax, qword ptr [rbp - 64]
	test rax, rax
	setne dl
	and dl, cl
	cmp dl, 1
	jne .L71aa
	mov edi, dword ptr [rbp - 52]
	call rax
.L71aa:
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
	.size report_unsupported_firmware, . - report_unsupported_firmware
.endif

// Unmaps the empty pages between two parts of the loaded image.
.ifndef FROM_C_unmap_unused_image_gap
	.section .text.unmap_unused_image_gap,"ax",@progbits
	.globl unmap_unused_image_gap
	.type unmap_unused_image_gap,@function
unmap_unused_image_gap:
	lea rsi, [rip + startup_data_445ed70]
	cmp edi, 2
	jne .L743f
	add rsi, 16383
	mov rdi, rsi
	lea rsi, [rip + startup_data_5235290]
	jmp .L744b
.L743f:
	mov edi, 16383
	add rdi, qword ptr [rip + startup_pointer_a72758]
.L744b:
	and rdi, -16384
	and rsi, -16384
	sub rsi, rdi
	jbe .L7464
	jmp qword ptr [rip + munmap_ptr_0]
.L7464:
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
	.size unmap_unused_image_gap, . - unmap_unused_image_gap
.endif

// Main routine of the loader: locks, logs, checks the game and delivers the menu into it.
.ifndef FROM_C_run_loader
	.section .text.run_loader,"ax",@progbits
	.globl run_loader
	.type run_loader,@function
run_loader:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 1944
	lea r15, [rip + startup_data_355401c]
	cmp dword ptr [r15], 0
	je .Lbf7e
	lea rdi, [rip + aLeonidaloaderE]
	call qword ptr [rip + sceKernelSetProcessName_ptr]
.Lbf7e:
	mov esi, 1
	mov edi, 13
	call qword ptr [rip + signal_ptr]
	lea rdi, [rip + mutex]
	xor esi, esi
	call qword ptr [rip + pthread_mutex_init_ptr]
	lea rdi, [rbp - 1456]
	call read_menu_version_text
	cmp dword ptr [r15], 0
	je .Lc226
	lea rdi, [rip + path]
	mov esi, 511
	call qword ptr [rip + mkdir_ptr]
	lea rdi, [rip + file]
	mov esi, 514
	mov edx, 438
	xor eax, eax
	call qword ptr [rip + open_ptr]
	test eax, eax
	js .Lc014
	mov edi, eax
	mov esi, 6
	call qword ptr [rip + flock_ptr]
	test eax, eax
	je .Lc014
	call qword ptr [rip + __error_ptr]
	cmp dword ptr [rax], 35
	jne .Lc014
	lea rdi, [rip + text_a8dc34]
	call log_line
	mov r12b, 1
	xor ebx, ebx
	jmp .Lc248
.Lc014:
	lea r12, [rbp - 1392]
	xor r14d, r14d
	xor ebx, ebx
	xor r15d, r15d
	mov byte ptr [rip + startup_data_3688870], 0
	jmp .Lc041
	.byte 0x0f,0x1f,0x40,0x00
.Lc030:
	add r14, 8
	cmp r14, 136
	je .Lc12e
.Lc041:
	lea rax, [rip + startup_pointer_a34370]
	mov esi, 511
	mov byte ptr [rbp - 1392], 0
	mov r13, qword ptr [r14 + rax]
	mov rdi, r13
	call qword ptr [rip + mkdir_ptr]
	test eax, eax
	je .Lc070
	call qword ptr [rip + __error_ptr]
	cmp dword ptr [rax], 17
	jne .Lc0c0
.Lc070:
	mov rdi, r13
	lea rsi, [rbp - 1952]
	call qword ptr [rip + stat_ptr]
	test eax, eax
	jne .Lc096
	movzx eax, word ptr [rbp - 1944]
	and eax, 61440
	cmp ax, 16384
	je .Lc0b0
.Lc096:
	mov esi, 700
	mov rdi, r12
	lea rdx, [rip + format]
	mov rcx, r13
	xor eax, eax
	call qword ptr [rip + snprintf_ptr]
.Lc0b0:
	cmp byte ptr [rbp - 1392], 0
	jne .Lc0f0
	jmp .Lc030
	.byte 0x66,0x90
.Lc0c0:
	call qword ptr [rip + __error_ptr]
	mov r8d, dword ptr [rax]
	mov esi, 700
	mov rdi, r12
	lea rdx, [rip + aFoldersMkdirSF]
	mov rcx, r13
	xor eax, eax
	call qword ptr [rip + snprintf_ptr]
	cmp byte ptr [rbp - 1392], 0
	je .Lc030
.Lc0f0:
	inc ebx
	cmp r15, 8191
	ja .Lc030
	mov esi, 8192
	lea rax, [rip + startup_data_3688870]
	lea rdx, [rip + aS_6]
	mov rcx, r12
	lea rdi, [rax + r15]
	sub rsi, r15
	xor eax, eax
	call qword ptr [rip + snprintf_ptr]
	cdqe
	add r15, rax
	jmp .Lc030
.Lc12e:
	mov r13d, 8
	lea r14, [rip + startup_pointer_a34240]
	jmp .Lc154
	nop dword ptr [rax]
.Lc140:
	shr r12d, 31
	add r13, 16
	add ebx, r12d
	cmp r13, 312
	je .Lc1af
.Lc154:
	mov rdi, qword ptr [r13 + r14 - 8]
	mov rsi, qword ptr [r13 + r14]
	lea rdx, [rbp - 1392]
	call move_file_to_folder
	cmp byte ptr [rbp - 1392], 0
	mov r12d, eax
	je .Lc140
	cmp r15, 8191
	ja .Lc140
	mov esi, 8192
	lea rax, [rip + startup_data_3688870]
	lea rdx, [rip + aS_6]
	lea rcx, [rbp - 1392]
	lea rdi, [rax + r15]
	sub rsi, r15
	xor eax, eax
	call qword ptr [rip + snprintf_ptr]
	cdqe
	add r15, rax
	jmp .Lc140
.Lc1af:
	lea r14, [rip + old]
	lea rdx, [rip + aS1]
	lea rdi, [rbp - 1392]
	mov esi, 256
	xor eax, eax
	mov rcx, r14
	call qword ptr [rip + snprintf_ptr]
	lea rsi, [rbp - 1952]
	mov rdi, r14
	call qword ptr [rip + stat_ptr]
	test eax, eax
	jne .Lc239
	cmp qword ptr [rbp - 1880], 1048576
	jle .Lc239
	lea rdi, [rip + old]
	lea rsi, [rbp - 1392]
	call qword ptr [rip + rename_ptr]
	lea rdi, [rip + text_a8dc34]
	mov r14d, eax
	call log_line
	test r14d, r14d
	jne .Lc245
	lea rdi, [rip + aLoaderLogWasOv]
	jmp .Lc240
.Lc226:
	lea rdi, [rip + aGame01002001Me]
	lea rsi, [rbp - 1456]
	jmp .Lc4c6
.Lc239:
	lea rdi, [rip + text_a8dc34]
.Lc240:
	call log_line
.Lc245:
	xor r12d, r12d
.Lc248:
	lea rdi, [rip + aLeonidaloader2]
	lea rsi, [rbp - 1456]
	xor eax, eax
	call log_printf
	lea r14, [rip + startup_data_3688870]
	mov esi, 10
	mov rdi, r14
	call qword ptr [rip + strchr_ptr]
	test rax, rax
	je .Lc2b5
	mov r13, qword ptr [rip + strchr_ptr]
	mov r15, rax
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lc290:
	mov rdi, r14
	mov byte ptr [r15], 0
	call log_line
	mov r14, r15
	mov esi, 10
	inc r14
	mov rdi, r14
	call r13
	mov r15, rax
	test rax, rax
	jne .Lc290
.Lc2b5:
	test ebx, ebx
	je .Lc2c9
	lea rdi, [rip + aWarnFoldersDFo]
	mov esi, ebx
	xor eax, eax
	call log_printf
.Lc2c9:
	vmovdqa ymm0, ymmword ptr [rip + block_ae98e0]
	lea rbx, [rbp - 1392]
	lea rsi, [rip + aAbc]
	mov edx, 3
	mov qword ptr [rbp - 1392], 0
	mov dword ptr [rbp - 1288], 0
	mov rdi, rbx
	vmovdqu ymmword ptr [rbp - 1384], ymm0
	vzeroupper
	call update_sha256
	lea rsi, [rbp - 1952]
	mov rdi, rbx
	call finish_sha256
	vpxor xmm0, xmm0, xmm0
	lea rdi, [rip + aKernVersion]
	lea rdx, [rbp - 1952]
	mov rsi, rbx
	xor ecx, ecx
	xor r8d, r8d
	mov qword ptr [rbp - 1952], 159
	vmovdqu ymmword ptr [rbp - 1264], ymm0
	vmovdqu ymmword ptr [rbp - 1296], ymm0
	vmovdqu ymmword ptr [rbp - 1328], ymm0
	vmovdqu ymmword ptr [rbp - 1360], ymm0
	vmovdqu ymmword ptr [rbp - 1392], ymm0
	vzeroupper
	call qword ptr [rip + sysctlbyname_ptr]
	test eax, eax
	je .Lc380
	mov word ptr [rbp - 1392], 63
	.byte 0x66,0x90
.Lc380:
	movzx eax, byte ptr [rbx]
	test eax, eax
	je .Lc394
	cmp eax, 10
	je .Lc391
	inc rbx
	jmp .Lc380
.Lc391:
	mov byte ptr [rbx], 0
.Lc394:
	.byte 0x67,0xe8,0xc6,0x5c,0xff,0xff
	mov esi, eax
	lea rdi, [rip + aConsoleFirmwar]
	lea rdx, [rbp - 1392]
	xor eax, eax
	call log_printf
	test r12b, r12b
	je .Lc3da
	lea rdi, [rip + aALeonidaLoader]
	xor eax, eax
	call notify_and_log
	lea rdi, [rip + aExitDLogDataLe]
	mov ebx, 17
	mov esi, 17
	jmp .Lfb29
.Lc3da:
	.byte 0x67,0xe8,0x80,0x5c,0xff,0xff
	mov ecx, 2064
	lea rbx, [rbp - 1392]
	lea rdx, [rip + aX02x]
	mov esi, 8
	bextr r8d, eax, ecx
	shr eax, 24
	mov rdi, rbx
	mov ecx, eax
	xor eax, eax
	call qword ptr [rip + snprintf_ptr]
	lea rdi, [rip + aLoader20Starte]
	mov rsi, rbx
	xor eax, eax
	call notify_and_log
	mov edi, 1
	call find_game_process_id
	lea rdi, [rip + name]
	xor esi, esi
	call qword ptr [rip + access_ptr]
	test eax, eax
	je .Lc498
	lea rdi, [rip + aDataLeonidaMod]
	mov esi, 4
	call folder_has_pc_mods
	test eax, eax
	jne .Lc469
	lea rdi, [rip + aDataLeonidaMod_0]
	mov esi, 4
	call folder_has_pc_mods
	test eax, eax
	je .Lddc2
.Lc469:
	mov edi, 7441
	mov esi, 1
	call open_local_port_socket
	mov ebx, eax
	call qword ptr [rip + __error_ptr]
	test ebx, ebx
	js .Lc4a8
	mov edi, ebx
	call qword ptr [rip + close_ptr]
	lea r15, [rip + startup_data_355401c]
	jmp .Ldc11
.Lc498:
	lea rsi, [rip + aSwitchedOffOnT]
.Lc49f:
	lea r15, [rip + startup_data_355401c]
	jmp .Lc4bf
.Lc4a8:
	cmp dword ptr [rax], 48
	lea r15, [rip + startup_data_355401c]
	jne .Ldc11
	lea rsi, [rip + aItIsRunningAlr]
.Lc4bf:
	lea rdi, [rip + aPcModsGoodload]
.Lc4c6:
	xor eax, eax
	call log_printf
.Lc4cd:
	lea rdi, [rip + filename]
	lea rsi, [rip + modes]
	mov dword ptr [r15], 0
	call qword ptr [rip + fopen_ptr]
	mov rbx, rax
	mov dword ptr [rbp - 1392], 0
	test rax, rax
	je .Lc532
	lea rsi, [rip + startup_text_a7d291]
	lea rdx, [rbp - 1392]
	mov rdi, rbx
	xor eax, eax
	call qword ptr [rip + fscanf_ptr]
	cmp eax, 1
	jne .Lc529
	mov eax, 134217727
	and eax, dword ptr [rbp - 1392]
	mov dword ptr [rip + vipatch_config_mask], eax
.Lc529:
	mov rdi, rbx
	call qword ptr [rip + fclose_ptr]
.Lc532:
	mov ecx, dword ptr [rip + vipatch_config_mask]
	test ecx, 33554432
	jne .Lc54c
	or ecx, 33554496
	mov dword ptr [rip + vipatch_config_mask], ecx
.Lc54c:
	test rbx, rbx
	lea rax, [rip + aNotThereDefaul]
	lea rdx, [rip + aRead_1]
	lea rdi, [rip + aViPatchesSS0xX]
	lea rsi, [rip + filename]
	cmove rdx, rax
	xor eax, eax
	xor r14d, r14d
	call log_printf
	call check_vipatch_crash_guard
	.byte 0x67,0xe8,0xdc,0x5a,0xff,0xff
	xor ecx, ecx
	cmp eax, 335544320
	setb cl
	mov dword ptr [rip + is_game_image_low], ecx
	jae .Lc5a6
	call wait_for_ps5debug
	test eax, eax
	je .Lc5a6
.Lc59f:
	mov ebx, eax
	jmp .Lfb30
.Lc5a6:
	cmp dword ptr [r15 + 8], 0
	mov eax, dword ptr [r15 + 4]
	mov r12, qword ptr [rip + usleep_ptr]
	lea rdx, [rip + byte_a816a4]
	lea rcx, [rip + aPpsaNotReadabl]
	mov r13d, 4294967295
	mov qword ptr [rbp - 56], 0
	mov qword ptr [rbp - 88], 0
	mov dword ptr [rbp - 120], 0
	mov qword ptr [rbp - 192], rdx
	mov qword ptr [rbp - 144], rcx
	mov dword ptr [rbp - 44], eax
	cmove rdx, r14
	xor r14d, r14d
	xor r15d, r15d
	mov qword ptr [rbp - 128], rdx
	jmp .Lc61f
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lc610:
	mov edi, 2
	call qword ptr [rip + sleep_ptr]
.Lc61b:
	add r14d, 2
.Lc61f:
	xor edi, edi
	call find_game_process_id
	mov dword ptr [rip + pid], eax
	test eax, eax
	jle .Lc680
	cmp byte ptr [rip + is_ps5debug_retry_needed], 1
	jne .Lc69e
	cmp dword ptr [rip + fd], 0
	jns .Lc69e
	call connect_ps5debug
	test eax, eax
	je .Lc69e
	mov edi, dword ptr [rip + fd]
	call qword ptr [rip + close_ptr]
	lea rbx, [rip + aPs5debugNotRea]
	mov dword ptr [rip + fd], 4294967295
	mov dword ptr [rip + pid], 0
	jmp .Ld447
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lc680:
	mov edi, dword ptr [rip + fd]
	test edi, edi
	js .Lc7d0
	call qword ptr [rip + close_ptr]
	mov dword ptr [rip + fd], 4294967295
.Lc69e:
	mov eax, dword ptr [rip + pid]
	test eax, eax
	jle .Lc7d0
	cmp eax, dword ptr [rip + startup_int_368a898]
	je .Lcd00
	xor ebx, ebx
	mov dword ptr [rip + startup_int_368a898], eax
	cmp eax, dword ptr [rip + previous_game_process_id]
	je .Lc6e7
	call locate_game_image
	test eax, eax
	je .Lc6e7
	mov rdi, qword ptr [rip + game_image_base]
	lea rsi, [rip + read_game_memory_locked]
	.byte 0x67,0xe8,0xdb,0xaa,0xff,0xff
	mov ebx, eax
.Lc6e7:
	cmp ebx, 2
	setne al
	test ebx, ebx
	setns cl
	test al, cl
	jne .Lc70d
	mov eax, dword ptr [rip + pid]
	mov ecx, ebx
	shr ecx, 31
	mov dword ptr [rip + loader_sign_value], ecx
	mov dword ptr [rip + previous_game_process_id], eax
.Lc70d:
	cmp ebx, 2
	setne al
	test ebx, ebx
	setg cl
	test cl, al
	jne .Lcd00
	cmp dword ptr [rbp - 44], 0
	mov eax, dword ptr [rip + vipatch_config_mask]
	je .Lc8e3
	test eax, 67108864
	je .Lcd00
	mov edi, dword ptr [rip + pid]
	vpxor xmm0, xmm0, xmm0
	mov esi, 17
	mov byte ptr [rbp - 576], 0
	mov qword ptr [rbp - 528], 0
	mov dword ptr [rbp - 624], 0
	mov dword ptr [rip + is_120hz_patch_applied], 0
	mov dword ptr [rip + output_120hz_state], 0
	vmovdqa xmmword ptr [rbp - 592], xmm0
	vpxor xmm0, xmm0, xmm0
	vmovdqu ymmword ptr [rbp - 656], ymm0
	vmovdqu ymmword ptr [rbp - 688], ymm0
	vzeroupper
	call qword ptr [rip + kill_ptr]
	test eax, eax
	je .Lc8ff
	call qword ptr [rip + __error_ptr]
	mov esi, dword ptr [rax]
	lea rdi, [rip + a120HzTheGameCo]
	xor eax, eax
	call log_printf
	jmp .Lcd00
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lc7d0:
	mov r15, qword ptr [rbp - 128]
	test eax, eax
	js .Lc7ed
	lea rbx, [rip + text_a796d4]
	test r15, r15
	jne .Ld454
	jmp .Lc880
.Lc7ed:
	mov dword ptr [rip + vipatch_unsafe_mask], 0
	mov dword ptr [rip + vipatch_failed_mask], 0
	mov dword ptr [rip + vipatch_applied_mask], 0
	mov dword ptr [rip + is_120hz_patch_applied], 0
	mov dword ptr [rip + output_120hz_state], 0
	mov byte ptr [rip + is_game_code_locked], 0
	.byte 0x67,0xe8,0x34,0x58,0xff,0xff
	xor ecx, ecx
	cmp eax, 335544320
	mov r13d, 4294967295
	mov dword ptr [rbp - 44], 1
	setb cl
	cmp qword ptr [rip + vipatch_applying_since], 0
	mov dword ptr [rip + is_game_image_low], ecx
	je .Lc861
	call check_third_party_mod_crash
	test eax, eax
	jne .Lc861
	call check_vipatch_crash_guard
.Lc861:
	lea rbx, [rip + aStartGtaVi]
	test r15, r15
	jne .Ld454
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lc880:
	lea rdi, [rip + aWaitingForGtaV]
	xor eax, eax
	call notify_and_log
	cmp rbx, r15
	jne .Ld45d
.Lc897:
	imul eax, r14d, 4008636143
	mov r15d, 1
	mov dword ptr [rbp - 120], 0
	cmp eax, 286331153
	ja .Ld4bd
	mov ecx, dword ptr [rip + pid]
	mov r8d, dword ptr [rip + hud_movie_child_count]
	lea rdi, [rip + aWaitingDsSPidD]
	mov esi, r14d
	mov rdx, rbx
	xor eax, eax
	mov dword ptr [rbp - 120], 0
	call log_printf
	jmp .Ld4bd
.Lc8e3:
	test eax, 67108864
	je .Lcd00
	lea rdi, [rip + a120HzTheGameWa]
	call log_line
	jmp .Lcd00
.Lc8ff:
	cmp byte ptr [rip + is_ps5debug_broken], 0
	je .Lc919
	xor edx, edx
	lea r9, [rip + aPs5debugConnec]
	xor r8d, r8d
	jmp .Lccd2
.Lc919:
	xor ebx, ebx
	mov dword ptr [rbp - 104], 4294967295
	mov qword ptr [rbp - 168], 0
	mov qword ptr [rbp - 320], 0
	mov qword ptr [rbp - 112], 0
	mov qword ptr [rbp - 96], 0
	mov dword ptr [rbp - 72], r13d
	.byte 0x0f,0x1f,0x40,0x00
.Lc950:
	test ebx, ebx
	je .Lc983
	mov edi, dword ptr [rip + pid]
	mov r13, qword ptr [rip + kill_ptr]
	mov esi, 19
	call r13
	mov edi, 5000
	call r12
	mov edi, dword ptr [rip + pid]
	mov esi, 17
	call r13
	mov r13d, dword ptr [rbp - 72]
.Lc983:
	cmp byte ptr [rbp - 592], 0
	mov r12b, 1
	je .Lca20
.Lc993:
	test r12b, r12b
	je .Lca63
	mov edx, dword ptr [rbp - 104]
	mov r12, qword ptr [rip + usleep_ptr]
	test edx, edx
	jns .Lca6d
	mov rax, qword ptr [rbp - 592]
	movabs rcx, 3473744480376672336
	mov edx, 1
	xor rax, rcx
	movzx ecx, word ptr [rbp - 584]
	xor rcx, 48
	or rcx, rax
	je .Lca6d
	mov rax, qword ptr [rbp - 592]
	movabs rcx, 3761967147062087760
	xor rax, rcx
	movzx ecx, word ptr [rbp - 584]
	xor rcx, 55
	or rcx, rax
	je .Lca6d
	lea rdi, [rbp - 592]
	lea rsi, [rbp - 1952]
	call read_game_content_version
	xor edx, edx
	cmp dword ptr [rip + is_game_title_confirmed], 0
	setne dl
	jmp .Lca6d
.Lca20:
	lea rdi, [rbp - 592]
	call read_game_title_id
	test eax, eax
	je .Lcc75
	mov byte ptr [rbp - 592], 0
.Lca3b:
	.byte 0x67,0xe8,0x1f,0x56,0xff,0xff
	cmp eax, 335544320
	setb al
	cmp ebx, 20
	setb cl
	or cl, al
	je .Lcc65
	mov r12, qword ptr [rip + usleep_ptr]
	jmp .Lcc90
.Lca63:
	mov r12, qword ptr [rip + usleep_ptr]
	mov edx, dword ptr [rbp - 104]
.Lca6d:
	test edx, edx
	je .Lccb0
	mov dword ptr [rbp - 104], edx
	call locate_game_image
	test eax, eax
	jle .Lcc90
	xor r12d, r12d
	mov eax, dword ptr [rip + pid]
	cmp eax, dword ptr [rip + previous_game_process_id]
	je .Lcab6
	call locate_game_image
	test eax, eax
	je .Lcab6
	mov rdi, qword ptr [rip + game_image_base]
	lea rsi, [rip + read_game_memory_locked]
	.byte 0x67,0xe8,0x0d,0xa7,0xff,0xff
	mov r12d, eax
.Lcab6:
	cmp r12d, 2
	setne al
	test r12d, r12d
	setns cl
	test al, cl
	jne .Lcadf
	mov eax, dword ptr [rip + pid]
	mov ecx, r12d
	shr ecx, 31
	mov dword ptr [rip + loader_sign_value], ecx
	mov dword ptr [rip + previous_game_process_id], eax
.Lcadf:
	cmp r12d, 2
	setne al
	test r12d, r12d
	mov r12, qword ptr [rip + usleep_ptr]
	setg cl
	test cl, al
	jne .Lccee
	mov eax, dword ptr [rip + pid]
	cmp eax, dword ptr [rip + previous_game_process_id]
	jne .Lcc90
	lea rdi, [rip + mutex]
	call qword ptr [rip + pthread_mutex_lock_ptr]
	mov edi, dword ptr [rip + pid]
	lea rsi, [rip + aLibscevideoout]
	lea rdx, [rbp - 624]
	.byte 0x67,0xe8,0x1c,0x67,0xff,0xff
	mov esi, dword ptr [rbp - 624]
	test eax, eax
	sete al
	test esi, esi
	setne cl
	and cl, al
	cmp cl, 1
	jne .Lcbd2
	mov edi, dword ptr [rip + pid]
	lea r13, [rip + resolve_symbol_by_name]
	lea rdx, [rip + aScevideooutope]
	call r13
	mov edi, dword ptr [rip + pid]
	mov esi, dword ptr [rbp - 624]
	lea rdx, [rip + aScevideooutiso]
	mov qword ptr [rbp - 384], rbx
	mov rbx, rax
	mov qword ptr [rbp - 688], rax
	call r13
	mov edi, dword ptr [rip + pid]
	mov esi, dword ptr [rbp - 624]
	lea rdx, [rip + aScevideooutcon]
	mov qword ptr [rbp - 320], rax
	mov qword ptr [rbp - 680], rax
	call r13
	mov r13d, dword ptr [rbp - 72]
	mov qword ptr [rbp - 112], rbx
	mov qword ptr [rbp - 96], rbx
	mov rbx, qword ptr [rbp - 384]
	mov qword ptr [rbp - 168], rax
	mov qword ptr [rbp - 672], rax
.Lcbd2:
	lea rdi, [rip + mutex]
	call qword ptr [rip + pthread_mutex_unlock_ptr]
	cmp qword ptr [rbp - 96], 0
	je .Lcc87
	mov rsi, qword ptr [rip + game_image_base]
	mov edi, dword ptr [rip + pid]
	mov eax, 176073216
	lea rdx, [rbp - 528]
	mov ecx, 8
	add rsi, rax
	call read_game_memory
	test eax, eax
	jne .Lcc90
	cmp qword ptr [rbp - 168], 0
	je .Lcc5b
	cmp qword ptr [rbp - 320], 0
	je .Lcc5b
	cmp qword ptr [rbp - 112], 0
	je .Lcc5b
	mov rcx, qword ptr [rbp - 528]
	test rcx, rcx
	je .Lcc5b
	cmp rcx, 150370454
	je .Lcc5b
	mov rax, qword ptr [rip + game_image_base]
	lea rdx, [rax + 154564758]
	cmp rcx, rdx
	jne .Ld58d
.Lcc5b:
	mov rax, qword ptr [rbp - 112]
	mov qword ptr [rbp - 96], rax
	jmp .Lcc90
.Lcc65:
	cmp byte ptr [rbp - 592], 0
	setne r12b
	jmp .Lc993
.Lcc75:
	cmp byte ptr [rbp - 592], 0
	jne .Lc993
	jmp .Lca3b
.Lcc87:
	mov qword ptr [rbp - 96], 0
	nop
.Lcc90:
	movzx eax, byte ptr [rip + is_ps5debug_broken]
	lea r8d, [rbx + 1]
	cmp ebx, 1198
	ja .Lccba
	mov ebx, r8d
	test al, 1
	je .Lc950
	jmp .Lccba
.Lccb0:
	movzx eax, byte ptr [rip + is_ps5debug_broken]
	mov r8d, ebx
.Lccba:
	mov rdx, qword ptr [rbp - 112]
	test al, 1
	lea r9, [rip + byte_a816a4]
	lea rax, [rip + aPs5debugConnec]
	cmovne r9, rax
.Lccd2:
	mov rcx, qword ptr [rbp - 528]
	lea rdi, [rip + a120HzNotPutInT]
	lea rsi, [rbp - 592]
	xor eax, eax
	call log_printf
.Lccee:
	mov edi, dword ptr [rip + pid]
	mov esi, 19
	call qword ptr [rip + kill_ptr]
	nop
.Lcd00:
	mov eax, dword ptr [rip + pid]
	cmp eax, r13d
	je .Lcd7a
	xor ebx, ebx
	cmp eax, dword ptr [rip + previous_game_process_id]
	je .Lcd34
	call locate_game_image
	test eax, eax
	je .Lcd34
	mov rdi, qword ptr [rip + game_image_base]
	lea rsi, [rip + read_game_memory_locked]
	.byte 0x67,0xe8,0x8e,0xa4,0xff,0xff
	mov ebx, eax
.Lcd34:
	cmp ebx, 2
	setne al
	test ebx, ebx
	setns cl
	test al, cl
	jne .Lcd5a
	mov eax, dword ptr [rip + pid]
	mov ecx, ebx
	shr ecx, 31
	mov dword ptr [rip + loader_sign_value], ecx
	mov dword ptr [rip + previous_game_process_id], eax
.Lcd5a:
	cmp ebx, 2
	sete al
	test ebx, ebx
	setle cl
	or cl, al
	je .Ldd2e
	cmp dword ptr [rip + pid], r13d
	jne .Lcf93
.Lcd7a:
	lea rbx, [rip + text_a796d4]
	cmp r13d, dword ptr [rip + pid]
	jne .Ld447
.Lcd8e:
	mov rsi, qword ptr [rip + game_image_base]
	mov eax, 188405232
	mov edi, r13d
	lea rdx, [rbp - 1952]
	mov ecx, 4
	mov dword ptr [rbp - 1952], 1
	add rsi, rax
	call read_game_memory
	or eax, dword ptr [rbp - 1952]
	lea rbx, [rip + aLoadingScreen]
	jne .Lceaf
	mov rsi, qword ptr [rip + game_image_base]
	mov edi, dword ptr [rip + pid]
	mov eax, 235781296
	lea rdx, [rbp - 1392]
	mov ecx, 8
	mov qword ptr [rbp - 1392], 0
	add rsi, rax
	call read_game_memory
	mov rsi, qword ptr [rbp - 1392]
	lea rbx, [rip + aNoCharacterLoa]
	test rsi, rsi
	je .Lceaf
	cmp rsi, 1048576
	movabs rcx, -549755813873
	lea rbx, [rip + aNoCharacterLoa]
	setb al
	test rsi, rcx
	setne cl
	or cl, al
	jne .Lceaf
	mov edi, dword ptr [rip + pid]
	lea rdx, [rbp - 1392]
	mov ecx, 8
	mov qword ptr [rbp - 1392], 0
	call read_game_memory
	mov rcx, qword ptr [rip + game_image_base]
	mov rax, qword ptr [rbp - 1392]
	lea rbx, [rip + aCharacterNotRe]
	lea rdx, [rcx + 4194304]
	cmp rax, rdx
	setb dl
	add rcx, 268435456
	cmp rax, rcx
	setae al
	or al, dl
	jne .Lceaf
	call find_hud_movie_object
	test rax, rax
	mov ebx, 0
	lea rcx, [rip + aHudNotOnScreen]
	mov qword ptr [rip + hud_movie_object], rax
	cmove rbx, rcx
.Lceaf:
	call enable_120hz_output
	cmp r13d, dword ptr [rip + pid]
	jne .Ld43e
	cmp dword ptr [rip + vipatch_unsafe_mask], 0
	jne .Ld43e
	mov rsi, qword ptr [rip + game_image_base]
	mov eax, 235781296
	mov edi, r13d
	lea rdx, [rbp - 1392]
	mov ecx, 8
	mov qword ptr [rbp - 1392], 0
	add rsi, rax
	call read_game_memory
	mov rax, qword ptr [rbp - 1392]
	mov dword ptr [rip + vipatch_unsafe_mask], 2147483648
	test rax, rax
	je .Lcf33
	cmp rax, 1048576
	movabs rdx, -549755813873
	setae cl
	test rax, rdx
	sete al
	test cl, al
	jne .Ld41c
.Lcf33:
	mov r12d, r14d
	mov r14d, r15d
	mov r15d, r13d
	mov r13d, dword ptr [rbp - 44]
	mov edi, 2082815
	mov eax, 2047
	test r13d, r13d
	cmove edi, eax
	call apply_saved_vipatches
	test r13d, r13d
	mov r13d, r15d
	mov r15d, r14d
	mov r14d, r12d
	mov r12, qword ptr [rip + usleep_ptr]
	jne .Ld43e
	movzx eax, word ptr [rip + startup_data_3554031]
	lea rdi, [rip + aViPatchesTheGa]
	mov dword ptr [rbp - 44], 0
	test eax, 8128
	jne .Ld439
	jmp .Ld43e
.Lcf93:
	call locate_game_image
	mov r12d, eax
	test eax, eax
	je .Lcfbe
	cmp dword ptr [rip + is_game_image_low], 0
	je .Lcfbe
	test byte ptr [rip + is_ps5debug_retry_needed], 1
	jne .Lcfbe
	call wait_for_ps5debug
	test eax, eax
	jne .Lc59f
.Lcfbe:
	test r12d, r12d
	je .Lcfd7
	xor ebx, ebx
	cmp byte ptr [rip + is_game_code_locked], 0
	jne .Lcfdc
	call check_game_fingerprint
	mov ebx, eax
	jmp .Lcfdc
.Lcfd7:
	mov ebx, 4294967295
.Lcfdc:
	cmp byte ptr [rip + is_ps5debug_broken], 1
	je .Lfb0a
	test ebx, ebx
	mov dword ptr [rbp - 160], r15d
	setne al
	setns cl
	or al, byte ptr [rip + is_ps5debug_retry_needed]
	or al, byte ptr [rip + is_game_code_locked]
	test al, cl
	jne .Ld152
	.byte 0x67,0xe8,0x4e,0x50,0xff,0xff
	cmp eax, 335544320
	mov eax, dword ptr [rip + game_version_match_count]
	setae cl
	cmp eax, 2
	setge dl
	and dl, cl
	cmp dl, 1
	jne .Ld551
	cmp eax, 9
	ja .Ld075
	mov rsi, qword ptr [rip + game_image_base]
	mov edi, dword ptr [rip + pid]
	mov eax, 235781296
	lea rdx, [rbp - 1392]
	mov ecx, 8
	mov qword ptr [rbp - 1392], 0
	add rsi, rax
	call read_game_memory
	cmp qword ptr [rbp - 1392], 0
	je .Ld54b
.Ld075:
	mov rsi, qword ptr [rip + game_image_base]
	mov eax, 170754608
	movabs rdi, -5958328707578349470
	mov edx, 530
	mov ecx, 8
	mov r8d, 139
	mov r9d, 1
	mov ebx, 1
	mov qword ptr [rsp], rdi
	lea rdi, [rip + aTheScriptInter]
	add rsi, rax
	call verify_data_checksum
	mov rsi, qword ptr [rip + game_image_base]
	mov r13, rax
	mov eax, 170709960
	movabs rdi, 7334680132601062071
	mov edx, 650
	mov ecx, 8192
	mov r8d, 4294967295
	mov r9d, 1
	mov qword ptr [rsp], rdi
	lea rdi, [rip + aClassAndFuncti]
	add rsi, rax
	call verify_data_checksum
	mov rsi, qword ptr [rip + game_image_base]
	mov r15, rax
	mov eax, 154583296
	movabs rdi, 8616895166666879510
	mov edx, 62
	mov ecx, 262144
	mov r8d, 4294967295
	xor r9d, r9d
	mov qword ptr [rsp], rdi
	lea rdi, [rip + aConstants]
	or r15, r13
	add rsi, rax
	call verify_data_checksum
	mov ecx, dword ptr [rip + engine_checksum_mismatch]
	or rax, r15
	or rcx, rax
	jne .Ld152
	call check_game_code_lock
	xor ebx, ebx
.Ld152:
	vpxor xmm0, xmm0, xmm0
	lea rdi, [rbp - 1392]
	mov byte ptr [rbp - 1376], 0
	vmovdqa xmmword ptr [rbp - 1392], xmm0
	call read_game_title_id
	test eax, eax
	je .Ld183
	lea rdi, [rip + aWarnTitleIdNot]
	xor eax, eax
	call log_printf
.Ld183:
	cmp byte ptr [rbp - 1392], 0
	lea r15, [rbp - 1952]
	lea rdi, [rbp - 1392]
	lea rax, [rip + aPpsa38500]
	mov rsi, r15
	cmove rdi, rax
	call read_game_content_version
	mov r13, rax
	test rax, rax
	lea rax, [rip + aUnknown]
	lea rdi, [rip + aGameVersionSS]
	cmove r15, rax
	mov rdx, r13
	lea rax, [rip + aNoParamJsonRea]
	cmove rdx, rax
	mov rsi, r15
	xor eax, eax
	call log_printf
	test ebx, ebx
	jne .Le026
	test r13, r13
	je .Ld22a
	mov rax, qword ptr [rbp - 1952]
	mov rsi, qword ptr [rbp - 1949]
	movabs rcx, 3471767545297383728
	movabs rdx, 13845257350426672
	xor rax, rcx
	xor rsi, rdx
	or rsi, rax
	je .Ld22a
	lea rdi, [rip + aWarnParamJsonS]
	lea rsi, [rbp - 1952]
	xor eax, eax
	call log_printf
.Ld22a:
	mov rax, qword ptr [rbp - 1392]
	movabs rcx, 3473744480376672336
	xor rax, rcx
	movzx ecx, word ptr [rbp - 1384]
	xor rcx, 48
	or rcx, rax
	je .Ld287
	mov rax, qword ptr [rbp - 1392]
	movabs rcx, 3761967147062087760
	xor rax, rcx
	movzx ecx, word ptr [rbp - 1384]
	xor rcx, 55
	or rcx, rax
	je .Ld287
	lea rdi, [rip + aWarnTitleIdSKn]
	lea rsi, [rbp - 1392]
	xor eax, eax
	call log_printf
.Ld287:
	test r12d, r12d
	js .Le0b7
	mov edi, dword ptr [rip + pid]
	movabs r12, 627065225216
	lea rdx, [rbp - 688]
	xor ecx, ecx
	mov rsi, r12
	mov dword ptr [rbp - 72], edi
	call find_game_memory_map
	mov ebx, eax
	mov qword ptr [rbp - 56], 0
	lea r13, [rbp - 288]
	test eax, eax
	setg r15b
	je .Ld305
	mov edi, dword ptr [rip + pid]
	mov rsi, r12
	mov rdx, r13
	mov ecx, 8
	mov qword ptr [rbp - 288], 0
	call read_game_memory
	movabs rax, 3624357859683418690
	cmp qword ptr [rbp - 288], rax
	je .Le0db
.Ld305:
	mov esi, dword ptr [rip + pid]
	test ebx, ebx
	lea rcx, [rip + byte_a816a4]
	lea rax, [rip + aCtrlPageLeftFr]
	lea rdi, [rip + aPidDTitleSBuil]
	lea rdx, [rbp - 1392]
	cmovg rcx, rax
	xor eax, eax
	call log_printf
	.byte 0x67,0xe8,0x26,0x4d,0xff,0xff
	mov ecx, 2064
	mov esi, 8
	mov rdi, r13
	lea rdx, [rip + aX02x]
	bextr r8d, eax, ecx
	shr eax, 24
	mov ecx, eax
	xor eax, eax
	call qword ptr [rip + snprintf_ptr]
	mov rax, qword ptr [rbp - 1392]
	movabs rcx, 3473744480376672336
	xor rax, rcx
	movzx ecx, word ptr [rbp - 1384]
	xor rcx, 48
	or rcx, rax
	je .Ld3ca
	mov rax, qword ptr [rbp - 1392]
	movabs rcx, 3761967147062087760
	xor rax, rcx
	movzx ecx, word ptr [rbp - 1384]
	xor rcx, 55
	or rcx, rax
	je .Ld3ca
	cmp byte ptr [rbp - 1392], 0
	lea rsi, [rbp - 1392]
	lea rax, [rip + aPpsaNotReadabl]
	lea rdi, [rip + aGtaVi01002001S]
	cmove rsi, rax
	jmp .Ld3d8
.Ld3ca:
	lea rdi, [rip + aGtaVi01002001S_0]
	lea rsi, [rbp - 1392]
.Ld3d8:
	mov rdx, r13
	xor eax, eax
	call notify_and_log
	mov rax, qword ptr [rbp - 56]
	mov al, r15b
	mov r12, qword ptr [rip + usleep_ptr]
	mov r13d, dword ptr [rbp - 72]
	mov r15d, dword ptr [rbp - 160]
	lea rbx, [rip + text_a796d4]
	mov dword ptr [rbp - 120], 0
	mov qword ptr [rbp - 56], rax
	cmp r13d, dword ptr [rip + pid]
	je .Lcd8e
	jmp .Ld447
.Ld41c:
	mov edi, 64
	call apply_saved_vipatches
	test dword ptr [rip + vipatch_config_mask], 2082751
	lea rdi, [rip + aViPatchesStory]
	je .Ld43e
.Ld439:
	call log_line
.Ld43e:
	test rbx, rbx
	je .Ld52a
.Ld447:
	mov r15, qword ptr [rbp - 128]
	test r15, r15
	je .Lc880
.Ld454:
	cmp rbx, r15
	je .Lc897
.Ld45d:
	mov rax, qword ptr [rbp - 88]
	lea r12d, [rax + 1]
	cmp eax, 4
	jl .Ld480
	lea rdi, [rip + aWaitingS]
	mov dword ptr [rbp - 120], 0
	jmp .Ld49b
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.Ld480:
	cmp dword ptr [rip + pid], 0
	jle .Ld510
	mov dword ptr [rbp - 120], 0
	lea rdi, [rip + aWaitingForStor]
.Ld49b:
	mov rsi, rbx
	xor eax, eax
	call log_printf
.Ld4a5:
	mov eax, r12d
	mov r12, qword ptr [rip + usleep_ptr]
	mov r15d, 1
	mov qword ptr [rbp - 128], rbx
	mov qword ptr [rbp - 88], rax
.Ld4bd:
	cmp byte ptr [rip + is_ps5debug_broken], 1
	je .Lfb0a
	cmp dword ptr [rip + pid], 0
	jns .Lc610
	test byte ptr [rip + data_3554033], 4
	je .Lc610
	mov ebx, 100
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.Ld4f0:
	xor edi, edi
	call find_game_process_id
	test eax, eax
	jns .Lc61b
	mov edi, 20000
	call r12
	dec ebx
	jne .Ld4f0
	jmp .Lc61b
.Ld510:
	lea rdi, [rip + aWaitingForGtaV]
	xor eax, eax
	mov dword ptr [rbp - 120], 0
	call log_printf
	jmp .Ld4a5
.Ld52a:
	mov ecx, dword ptr [rbp - 120]
	xor eax, eax
	inc ecx
	test r15d, r15d
	setne al
	mov dword ptr [rbp - 120], ecx
	lea eax, [rax + 2*rax + 2]
	cmp ecx, eax
	jl .Ld4bd
	jmp .Lde41
.Ld54b:
	mov eax, dword ptr [rip + game_version_match_count]
.Ld551:
	cmp eax, 10
	lea rbx, [rip + aGameIsStarting]
	lea rcx, [rip + aTheGameSCodeCa]
	lea rax, [rip + aTheConsoleDoes]
	cmovge rbx, rcx
	test r12d, r12d
	mov r12, qword ptr [rip + usleep_ptr]
	cmove rbx, rax
	cmp r13d, dword ptr [rip + pid]
	jne .Ld447
	jmp .Lcd8e
.Ld58d:
	lea rdx, [rax + 154582544]
	lea r12, [rip + aOurHook]
	cmp rcx, rdx
	je .Ld5dd
	add rax, 176086048
	lea r12, [rip + aOurHook]
	cmp rcx, rax
	je .Ld5dd
	mov rdi, qword ptr [rbp - 112]
	mov eax, dword ptr [rip + is_game_image_low]
	cmp rcx, rdi
	setne dl
	test eax, eax
	setne sil
	or sil, dl
	je .Ld649
	lea r12, [rip + aAnotherToolSHo]
	cmp rcx, rdi
	je .Ld6dd
.Ld5dd:
	mov edi, 4
	lea rsi, [rbp - 1952]
	mov dword ptr [rip + output_120hz_state], 1
	call qword ptr [rip + clock_gettime_ptr]
	movabs rdx, 4835703278458516699
	imul rax, qword ptr [rbp - 1952], 1000
	lea rdi, [rip + a120HzTheOpenSl]
	mov rsi, r12
	mulx rcx, rcx, qword ptr [rbp - 1944]
	mov rdx, qword ptr [rbp - 528]
	shr rcx, 18
	add rcx, rax
	xor eax, eax
	mov qword ptr [rip + hook_wait_started_at], rcx
	call log_printf
	mov r12, qword ptr [rip + usleep_ptr]
	jmp .Lccee
.Ld649:
	call check_game_fingerprint
	mov eax, dword ptr [rip + game_version_match_count]
	mov r12, qword ptr [rip + usleep_ptr]
	test eax, eax
	setne cl
	cmp eax, 10
	mov eax, dword ptr [rip + is_game_image_low]
	setl dl
	and dl, cl
	test eax, eax
	sete cl
	and cl, dl
	cmp cl, 1
	jne .Ld6c3
.Ld67a:
	mov edi, dword ptr [rip + pid]
	mov r13, qword ptr [rip + kill_ptr]
	mov esi, 19
	call r13
	mov edi, 5000
	call r12
	mov edi, dword ptr [rip + pid]
	mov esi, 17
	call r13
	call check_game_fingerprint
	mov ecx, dword ptr [rip + game_version_match_count]
	mov eax, dword ptr [rip + is_game_image_low]
	test ecx, ecx
	je .Ld6c3
	cmp ecx, 9
	jg .Ld6c3
	test eax, eax
	je .Ld67a
.Ld6c3:
	cmp dword ptr [rip + loader_sign_value], 0
	je .Ld6ed
.Ld6cc:
	lea rdi, [rip + a120HzNobodyKno]
	call log_line
	jmp .Ld838
.Ld6dd:
	cmp dword ptr [rip + loader_sign_value], 0
	mov r12, qword ptr [rip + usleep_ptr]
	jne .Ld6cc
.Ld6ed:
	inc ebx
	test eax, eax
	je .Ld79d
	cmp byte ptr [rip + is_ps5debug_retry_needed], 0
	je .Ld7eb
.Ld704:
	mov rsi, qword ptr [rip + game_image_base]
	mov edi, dword ptr [rip + pid]
	mov eax, 154564752
	lea rdx, [rbp - 288]
	mov ecx, 6
	add rsi, rax
	call read_game_memory
	test eax, eax
	jne .Ld791
	movzx edx, word ptr [rbp - 284]
	mov eax, dword ptr [rbp - 288]
	mov ecx, 829040127
	xor eax, ecx
	xor edx, 328
	or edx, eax
	jne .Ld791
	mov rsi, qword ptr [rip + game_image_base]
	mov edi, dword ptr [rip + pid]
	mov eax, 4198480
	lea rdx, [rbp - 288]
	mov ecx, 16
	add rsi, rax
	call read_game_memory
	test eax, eax
	jne .Ld791
	vmovdqa xmm0, xmmword ptr [rip + startup_block_ab8d70]
	vpxor xmm0, xmm0, xmmword ptr [rbp - 288]
	vptest xmm0, xmm0
	je .Ld8b8
.Ld791:
	lea rdi, [rip + a120HzTheGameSC]
	jmp .Ld82c
.Ld79d:
	cmp dword ptr [rip + game_version_match_count], 10
	lea rsi, [rip + aItsDataIsNot01]
	jl .Ld7db
	call verify_script_engine_checksums
	lea rsi, [rip + aItsDataIsNot01]
	test eax, eax
	je .Ld7db
	call check_game_code_lock
	call mark_vipatches_applying
	lea rdi, [rbp - 688]
	call install_entry_hook
	mov rsi, rax
	test rax, rax
	je .Ld841
.Ld7db:
	lea rdi, [rip + a120HzTheGameSC_0]
	xor eax, eax
	call log_printf
	jmp .Ld831
.Ld7eb:
	call connect_ps5debug
	test eax, eax
	jne .Ld808
	lea rdi, [rbp - 1392]
	call check_debugger_version
	test eax, eax
	je .Ld704
.Ld808:
	mov edi, dword ptr [rip + fd]
	call qword ptr [rip + close_ptr]
	lea rdi, [rip + a120HzNoPs5debu]
	mov dword ptr [rip + fd], 4294967295
	mov byte ptr [rip + is_ps5debug_broken], 0
.Ld82c:
	call log_line
.Ld831:
	mov r12, qword ptr [rip + usleep_ptr]
.Ld838:
	mov r13d, dword ptr [rbp - 72]
	jmp .Lccee
.Ld841:
	mov edi, 4
	lea rsi, [rbp - 1952]
	mov dword ptr [rip + output_120hz_state], 1
	call qword ptr [rip + clock_gettime_ptr]
	movabs rdx, 4835703278458516699
	imul rax, qword ptr [rbp - 1952], 1000
	lea rdi, [rip + a120HzTheGameSC_1]
	mov r8d, ebx
	mulx rcx, rcx, qword ptr [rbp - 1944]
	mov rdx, qword ptr [rip + game_image_base]
	lea rsi, [rdx + 176073216]
	add rdx, 176086048
	shr rcx, 18
	add rcx, rax
	xor eax, eax
	mov qword ptr [rip + hook_wait_started_at], rcx
	mov rcx, qword ptr [rbp - 112]
	call log_printf
	jmp .Ld831
.Ld8b8:
	mov rsi, qword ptr [rip + game_image_base]
	mov edi, dword ptr [rip + pid]
	mov eax, 247230464
	lea rdx, [rbp - 1952]
	mov ecx, 8
	mov qword ptr [rbp - 1952], 0
	add rsi, rax
	call read_game_memory
	cmp qword ptr [rbp - 1952], 0
	jne .Ld934
	mov rsi, qword ptr [rip + game_image_base]
	mov edi, dword ptr [rip + pid]
	mov eax, 247234176
	lea rdx, [rbp - 288]
	mov ecx, 64
	add rsi, rax
	call read_game_memory
	test eax, eax
	jne .Ld934
	vmovdqu ymm0, ymmword ptr [rbp - 288]
	vpor ymm0, ymm0, ymmword ptr [rbp - 256]
	vptest ymm0, ymm0
	je .Ld9b1
.Ld934:
	mov rsi, qword ptr [rip + game_image_base]
	mov edi, dword ptr [rip + pid]
	mov eax, 247230080
	lea rdx, [rbp - 288]
	mov ecx, 64
	add rsi, rax
	mov qword ptr [rip + game_display_settings_address], rsi
	vzeroupper
	call read_game_memory
	test eax, eax
	jne .Ld97f
	vmovdqu ymm0, ymmword ptr [rbp - 288]
	vpor ymm0, ymm0, ymmword ptr [rbp - 256]
	vptest ymm0, ymm0
	je .Ld9b1
.Ld97f:
	mov rdx, qword ptr [rip + game_image_base]
	lea rdi, [rip + a120HzOtherMods]
	xor eax, eax
	lea rsi, [rdx + 247234176]
	add rdx, 247230080
	mov qword ptr [rip + game_display_settings_address], rsi
	vzeroupper
	call log_printf
	jmp .Ld831
.Ld9b1:
	mov rsi, qword ptr [rip + game_image_base]
	mov edi, dword ptr [rip + pid]
	mov eax, 154571520
	lea rdx, [rip + startup_data_36a4a60]
	mov ecx, 11520
	add rsi, rax
	vzeroupper
	call read_game_memory
	test eax, eax
	je .Lda00
.Ld9de:
	mov rax, qword ptr [rip + game_image_base]
	mov ecx, 247234176
	lea rdi, [rip + a120HzNoRoomFor]
	add rax, rcx
	mov qword ptr [rip + game_display_settings_address], rax
	jmp .Ld82c
.Lda00:
	lea rdi, [rip + startup_data_36a4a60]
	mov esi, 11024
	mov edx, 137
	call find_free_code_gap
	test eax, eax
	js .Ld9de
	mov r12d, eax
	call mark_vipatches_applying
	mov r9, qword ptr [rip + game_image_base]
	mov rsi, qword ptr [rip + game_display_settings_address]
	mov eax, r12d
	lea rdi, [rbp - 1952]
	mov edx, 137
	mov dword ptr [rsp], 64
	lea r8, [rax + r9 + 154571520]
	lea rcx, [r9 + 154582544]
	add r9, 247234176
	mov r13, rsi
	sub rsi, r9
	mov qword ptr [rbp - 104], r8
	mov qword ptr [rsp + 8], rsi
	lea rsi, [rip + data_b00b10]
	sete byte ptr [rbp - 96]
	call copy_code_relocated
	cmp r12d, 11024
	sete al
	test byte ptr [rbp - 96], al
	jne .Lda9f
	mov rsi, qword ptr [rbp - 104]
	lea rdi, [rip + a120HzAnotherMo]
	mov rdx, r13
	xor eax, eax
	call log_printf
.Lda9f:
	mov rdi, qword ptr [rbp - 104]
	xor esi, esi
	lea rdx, [rbp - 1952]
	mov ecx, 137
	call patch_game_code
	test eax, eax
	setns cl
	cmp eax, 2
	setne dl
	test cl, dl
	jne .Ldade
	mov rsi, qword ptr [rbp - 104]
	mov edx, eax
	lea rdi, [rip + a120HzCave0xLxN]
	xor eax, eax
	call log_printf
	jmp .Ld831
.Ldade:
	mov edi, dword ptr [rip + pid]
	mov rsi, qword ptr [rip + game_display_settings_address]
	lea rdx, [rbp - 688]
	mov ecx, 64
	call write_game_memory
	test eax, eax
	jne .Ldc05
	mov rsi, qword ptr [rip + game_image_base]
	mov eax, 176073216
	mov edi, dword ptr [rip + pid]
	lea rdx, [rbp - 496]
	mov ecx, 8
	add rsi, rax
	mov rax, qword ptr [rbp - 104]
	mov qword ptr [rbp - 496], rax
	call write_game_memory
	test eax, eax
	jne .Ldc05
	mov rsi, qword ptr [rip + game_image_base]
	mov edi, dword ptr [rip + pid]
	mov eax, 176073216
	lea rdx, [rbp - 496]
	mov ecx, 8
	mov qword ptr [rbp - 496], 0
	add rsi, rax
	call read_game_memory
	mov rax, qword ptr [rbp - 104]
	cmp qword ptr [rbp - 496], rax
	jne .Ldc05
	mov edi, 4
	lea rsi, [rbp - 496]
	mov dword ptr [rip + output_120hz_state], 1
	call qword ptr [rip + clock_gettime_ptr]
	movabs rdx, 4835703278458516699
	imul rax, qword ptr [rbp - 496], 1000
	lea rdi, [rip + a120HzScevideoo]
	mulx rcx, rcx, qword ptr [rbp - 488]
	mov rsi, qword ptr [rip + game_image_base]
	mov r8, qword ptr [rbp - 680]
	mov r9, qword ptr [rbp - 672]
	mov rdx, qword ptr [rbp - 104]
	mov dword ptr [rsp], ebx
	shr rcx, 18
	add rcx, rax
	mov eax, 176073216
	mov qword ptr [rip + hook_wait_started_at], rcx
	mov rcx, qword ptr [rbp - 688]
	add rsi, rax
	xor eax, eax
	call log_printf
	jmp .Ld831
.Ldc05:
	lea rdi, [rip + a120HzTheSlotWr]
	jmp .Ld82c
.Ldc11:
	lea rdi, [rip + aDataLeonidaMod_1]
	call qword ptr [rip + remove_ptr]
	vmovdqu xmm0, xmmword ptr [rip + block_ab7330]
	mov edi, 9021
	xor esi, esi
	vmovdqa xmmword ptr [rbp - 1952], xmm0
	call open_local_port_socket
	mov byte ptr [rbp - 1392], 0
	test eax, eax
	js .Ldd78
	mov r15, qword ptr [rip + setsockopt_ptr]
	lea r14, [rbp - 1952]
	mov edi, eax
	mov esi, 65535
	mov edx, 4102
	mov r8d, 16
	mov ebx, eax
	mov rcx, r14
	call r15
	mov edi, ebx
	mov esi, 65535
	mov edx, 4101
	mov rcx, r14
	mov r8d, 16
	call r15
	lea r14, [rip + startup_data_347fa68]
	cmp r14, qword ptr [rip + startup_pointer_a72858]
	je .Ldcce
	lea r15, [rip + startup_data_2dd06f0]
	mov r12, qword ptr [rip + send_ptr]
	sub r14, r15
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.Ldcb0:
	mov edi, ebx
	mov rsi, r15
	mov rdx, r14
	xor ecx, ecx
	call r12
	test rax, rax
	jle .Lddae
	add r15, rax
	sub r14, rax
	jne .Ldcb0
.Ldcce:
	mov edi, ebx
	mov esi, 1
	call qword ptr [rip + shutdown_ptr]
	lea rsi, [rbp - 1392]
	mov edx, 199
	mov edi, ebx
	xor ecx, ecx
	call qword ptr [rip + recv_ptr]
	test rax, rax
	jle .Ldd1a
	lea rsi, [rip + reject]
	lea rdi, [rbp - 1392]
	mov byte ptr [rbp + rax - 1392], 0
	call qword ptr [rip + strcspn_ptr]
	mov byte ptr [rbp + rax - 1392], 0
.Ldd1a:
	mov edi, ebx
	call qword ptr [rip + close_ptr]
	lea r15, [rip + startup_data_355401c]
	jmp .Le21f
.Ldd2e:
	xor ebx, ebx
	cmp qword ptr [rbp - 128], 0
	mov edi, dword ptr [rip + fd]
	setne bl
	test edi, edi
	js .Ldd52
	call qword ptr [rip + close_ptr]
	mov dword ptr [rip + fd], 4294967295
.Ldd52:
	lea rax, [rip + startup_data_355401c]
	mov ecx, dword ptr [rbp - 44]
	lea rdi, [rip + aThisGameIsNot0]
	mov dword ptr [rax + 4], ecx
	mov dword ptr [rax + 8], ebx
	call log_line
	mov ebx, 64
	jmp .Lfb30
.Ldd78:
	call qword ptr [rip + __error_ptr]
	mov r14d, dword ptr [rax]
	test r14d, r14d
	je .Le21f
.Ldd8a:
	mov edi, r14d
	call qword ptr [rip + strerror_ptr]
	mov rdx, rax
	lea rdi, [rip + aPcModsGoodload_0]
	mov esi, 9021
	xor eax, eax
	call log_printf
	jmp .Lc4cd
.Lddae:
	je .Le201
	call qword ptr [rip + __error_ptr]
	mov r14d, dword ptr [rax]
	jmp .Le207
.Lddc2:
	mov r13, qword ptr [rip + snprintf_ptr]
	lea r12, [rip + aDll_0]
	lea rbx, [rip + aMntUsbDLeonida]
	lea r14, [rbp - 1952]
	xor r15d, r15d
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lddf0:
	mov ecx, r15d
	mov r8, r12
	lea rax, [rip + aAsi]
	mov esi, 96
	mov rdi, r14
	mov rdx, rbx
	shr ecx
	test r15b, 1
	cmove r8, rax
	xor eax, eax
	call r13
	mov rdi, r14
	mov esi, 4
	call folder_has_pc_mods
	test eax, eax
	jne .Lc469
	inc r15d
	cmp r15d, 16
	jne .Lddf0
	lea rsi, [rip + aNoAsiOrDllInDa]
	jmp .Lc49f
.Lde41:
	mov edi, 2
	.byte 0x67,0xe8,0xd4,0x95,0xff,0xff
	mov byte ptr [rip + is_hud_search_logged], 1
	call find_hud_movie_object
	mov rsi, qword ptr [rip + hud_movie_object]
	mov edx, dword ptr [rip + hud_movie_child_count]
	lea rdi, [rip + aInStoryModeHud]
	xor eax, eax
	mov byte ptr [rip + is_hud_search_logged], 0
	call log_printf
	mov edi, dword ptr [rip + pid]
	.byte 0x67,0xe8,0x0a,0x5c,0xff,0xff
	mov rbx, rax
	.byte 0x67,0xe8,0x51,0x51,0xff,0xff
	cmp rbx, rax
	lea rdx, [rip + aNotSandboxed]
	lea rcx, [rip + aSandboxedMenuL]
	lea rdi, [rip + aGameRootDir0xL]
	mov rsi, rbx
	cmove rcx, rdx
	mov rdx, rax
	xor eax, eax
	call log_printf
	movzx eax, byte ptr [rip + is_game_code_locked]
	xor eax, 1
	shl eax, 7
	sub eax, -128
	cmp dword ptr [rip + loader_startup_descriptor], 0
	mov dword ptr [rbp - 172], eax
	js .Le25e
.Ldedb:
	mov rsi, qword ptr [rip + game_image_base]
	mov edi, dword ptr [rip + pid]
	mov r14d, 176072576
	lea rdx, [rbp - 1392]
	mov ecx, 8
	mov qword ptr [rbp - 1392], 0
	add rsi, r14
	call read_game_memory
	cmp byte ptr [rip + is_ps5debug_broken], 0
	mov r13, qword ptr [rbp - 1392]
	je .Le132
.Ldf21:
	mov edi, dword ptr [rip + pid]
	lea rbx, [rbp - 1392]
	vpxor xmm0, xmm0, xmm0
	lea rdx, [rbp - 288]
	mov rsi, r13
	mov byte ptr [rbp - 1360], 0
	mov rcx, rbx
	vmovdqu ymmword ptr [rbp - 1392], ymm0
	vzeroupper
	call find_game_memory_map
	test r13, r13
	je .Le10b
	test byte ptr [rip + is_ps5debug_broken], 1
	jne .Le10b
	mov r14d, eax
	mov rax, qword ptr [rip + game_image_base]
	lea rcx, [rax + 154583040]
	cmp r13, rcx
	setb cl
	add rax, 247234560
	cmp r13, rax
	setae al
	or al, cl
	jne .Ldfd6
	mov edi, dword ptr [rip + pid]
	lea rdx, [rbp - 1952]
	mov rsi, r13
	mov ecx, 9
	call read_game_memory
	test eax, eax
	jne .Ldfd6
	movabs rax, 5933025564067186773
	movzx ecx, byte ptr [rbp - 1944]
	xor rax, qword ptr [rbp - 1952]
	xor rcx, 81
	or rcx, rax
	je .Le72e
.Ldfd6:
	test r14d, r14d
	js .Le371
	je .Le007
	lea rsi, [rip + needle]
	lea rdi, [rbp - 1392]
	call qword ptr [rip + strstr_ptr]
	xor r12d, r12d
	mov r15d, 0
	test rax, rax
	jne .Le377
.Le007:
	lea rdi, [rip + aAnotherModHook]
	mov rsi, r13
	xor eax, eax
	call log_printf
	mov r15d, 1
	mov r12b, 1
	jmp .Le377
.Le026:
	cmp byte ptr [rbp - 1392], 0
	je .Le334
	movabs rcx, 3473744480376672336
	movzx eax, word ptr [rbp - 1384]
	xor rcx, qword ptr [rbp - 1392]
	xor rax, 48
	or rax, rcx
	je .Le326
	movabs rcx, 3761967147062087760
	movzx eax, word ptr [rbp - 1384]
	xor rcx, qword ptr [rbp - 1392]
	xor rax, 55
	or rax, rcx
	je .Le326
	cmp dword ptr [rip + is_game_title_confirmed], 0
	lea rax, [rbp - 1392]
	mov qword ptr [rbp - 144], rax
	jne .Le334
	lea rdi, [rip + aTheRunningGame]
	lea rsi, [rbp - 1392]
	xor eax, eax
	call notify_and_log
	mov ebx, 8
	jmp .Le363
.Le0b7:
	mov esi, 4194304
	add rsi, qword ptr [rip + game_image_base]
	lea rdi, [rip + aTheConsoleLoad]
	xor eax, eax
	call notify_and_log
	mov ebx, 18
	jmp .Le363
.Le0db:
	call read_saved_theme_name
	lea rdi, [rip + aTheMenuIsAlrea]
.Le0e7:
	lea rsi, [rip + loaded_version_or_theme_name]
	xor eax, eax
	call notify_and_log
	lea rdi, [rip + aExitDLogDataLe]
	mov ebx, 15
	mov esi, 15
	jmp .Lfb29
.Le10b:
	lea rdi, [rip + aPadInputSlotHo]
	mov rsi, r13
	xor eax, eax
	call notify_and_log
.Le11c:
	lea rdi, [rip + aExitDLogDataLe]
	mov ebx, 12
	mov esi, 12
	jmp .Lfb29
.Le132:
	xor r15d, r15d
	movabs r12, 5933025564067186773
	lea rbx, [rbp - 1392]
.Le146:
	mov rax, qword ptr [rip + game_image_base]
	lea rcx, [rax + 154583040]
	cmp r13, rcx
	jb .Ldf21
	add rax, 247234560
	cmp r13, rax
	jae .Ldf21
	mov edi, dword ptr [rip + pid]
	mov rsi, r13
	mov rdx, rbx
	mov ecx, 9
	call read_game_memory
	test eax, eax
	jne .Ldf21
	mov rax, qword ptr [rbp - 1392]
	movzx ecx, byte ptr [rbp - 1384]
	xor rax, r12
	xor rcx, 81
	or rcx, rax
	jne .Ldf21
	mov edi, 50000
	call qword ptr [rip + usleep_ptr]
	mov rsi, qword ptr [rip + game_image_base]
	mov edi, dword ptr [rip + pid]
	mov rdx, rbx
	mov ecx, 8
	mov qword ptr [rbp - 1392], 0
	add rsi, r14
	call read_game_memory
	mov r13, qword ptr [rbp - 1392]
	cmp r15d, 98
	ja .Ldf21
	inc r15d
	test byte ptr [rip + is_ps5debug_broken], 1
	je .Le146
	jmp .Ldf21
.Le201:
	mov r14d, 32
.Le207:
	lea r15, [rip + startup_data_355401c]
	mov edi, ebx
	call qword ptr [rip + close_ptr]
	test r14d, r14d
	jne .Ldd8a
.Le21f:
	cmp byte ptr [rbp - 1392], 0
	lea rax, [rip + byte_a816a4]
	lea rdx, [rip + startup_text_aad87b]
	lea esi, [rip + startup_data_347fa68]
	lea rdi, [rip + aPcModsGoodload_1]
	lea rcx, [rbp - 1392]
	cmove rdx, rax
	sub esi, dword ptr [rip + startup_pointer_a72858]
	xor eax, eax
	call log_printf
	jmp .Lc4cd
.Le25e:
	lea rdi, [rip + aDataLeonidaRun]
	mov esi, 514
	mov edx, 438
	xor eax, eax
	call qword ptr [rip + open_ptr]
	mov dword ptr [rip + loader_startup_descriptor], eax
	test eax, eax
	js .Le590
	mov edi, eax
	mov esi, 6
	call qword ptr [rip + flock_ptr]
	test eax, eax
	je .Ldedb
	call qword ptr [rip + __error_ptr]
	xor ebx, ebx
	cmp dword ptr [rax], 35
	jne .Le633
	lea rdi, [rip + aInstallLockGoo]
	xor eax, eax
	call log_printf
	mov edi, 100000
	call qword ptr [rip + usleep_ptr]
	mov edi, dword ptr [rip + loader_startup_descriptor]
	mov esi, 6
	call qword ptr [rip + flock_ptr]
	test eax, eax
	je .Ldedb
	mov r14, qword ptr [rip + flock_ptr]
	mov ebx, 100
.Le2e9:
	call qword ptr [rip + __error_ptr]
	cmp dword ptr [rax], 35
	jne .Le633
	cmp ebx, 20000
	jae .Le633
	mov edi, 100000
	call r12
	mov edi, dword ptr [rip + loader_startup_descriptor]
	mov esi, 6
	add ebx, 100
	call r14
	test eax, eax
	jne .Le2e9
	jmp .Ldedb
.Le326:
	lea rax, [rbp - 1392]
	mov qword ptr [rbp - 144], rax
.Le334:
	mov rdx, qword ptr [rbp - 144]
	test r13, r13
	lea rax, [rip + aThisVersion]
	lea rsi, [rbp - 1952]
	lea rdi, [rip + aGtaViSSIsNotSu]
	cmove rsi, rax
	xor eax, eax
	call notify_and_log
	mov ebx, 9
.Le363:
	lea rdi, [rip + aExitDLogDataLe]
	mov esi, ebx
	jmp .Lfb29
.Le371:
	xor r12d, r12d
	xor r15d, r15d
.Le377:
	test r14d, r14d
	lea rdx, [rip + aMapUnknown]
	lea rdi, [rip + aPadSlot0xLxS]
	mov rsi, r13
	mov qword ptr [rbp - 128], 0
	cmovg rdx, rbx
	xor eax, eax
	call log_printf
	mov esi, 174895088
	add rsi, qword ptr [rip + game_image_base]
	mov edi, dword ptr [rip + pid]
	lea rdx, [rbp - 1392]
	mov ecx, 8
	mov qword ptr [rbp - 1392], 0
	call read_game_memory
	mov rsi, qword ptr [rip + game_image_base]
	mov edi, dword ptr [rip + pid]
	mov rbx, qword ptr [rbp - 1392]
	lea rdx, [rbp - 1392]
	mov ecx, 8
	mov qword ptr [rbp - 1392], 0
	lea r14, [rsi + 28654384]
	add rsi, 176027040
	call read_game_memory
	mov r8d, 151981072
	add r8, qword ptr [rip + game_image_base]
	mov rcx, qword ptr [rbp - 1392]
	lea rdi, [rip + aOnacquireSlot0]
	mov rsi, rbx
	mov rdx, r14
	xor eax, eax
	call log_printf
	mov rsi, qword ptr [rip + game_image_base]
	lea rax, [rsi + 28654384]
	cmp rbx, rax
	jne .Le562
	lea rdi, [rip + aDataLeonidaCon_1]
	lea rsi, [rip + aRb]
	call qword ptr [rip + fopen_ptr]
	test rax, rax
	je .Le4b8
	lea rbx, [rbp - 1392]
	vpxor xmm0, xmm0, xmm0
	mov esi, 1
	mov edx, 15
	mov rcx, rax
	mov r14, rax
	mov rdi, rbx
	vmovdqa xmmword ptr [rbp - 1392], xmm0
	call qword ptr [rip + fread_ptr]
	mov rdi, r14
	call qword ptr [rip + fclose_ptr]
	mov rdi, rbx
	xor esi, esi
	xor edx, edx
	call qword ptr [rip + strtol_ptr]
	lea rdi, [rip + aDbgSkipTxtD1Un]
	mov qword ptr [rbp - 128], rax
	mov esi, eax
	xor eax, eax
	call log_printf
.Le4b8:
	mov esi, 176027040
	add rsi, qword ptr [rip + game_image_base]
	mov edi, dword ptr [rip + pid]
	lea rdx, [rbp - 1392]
	mov ecx, 8
	mov qword ptr [rbp - 1392], 0
	call read_game_memory
	mov rsi, qword ptr [rip + game_image_base]
	lea rax, [rsi + 151981072]
	cmp qword ptr [rbp - 1392], rax
	sete al
	test byte ptr [rbp - 128], 4
	sete r14b
	and r14b, al
	jne .Le523
	add rsi, 176027040
	lea rdi, [rip + aConflictWithAn]
	xor eax, eax
	inc r15d
	call log_printf
.Le523:
	mov edi, 2097152
	call apply_saved_vipatches
	cmp byte ptr [rip + is_game_code_locked], 0
	mov byte ptr [rbp - 120], r14b
	je .Le5b4
	cmp byte ptr [rip + is_ps5debug_broken], 1
	je .Le89f
	lea rax, [rip + byte_a816a4]
	mov qword ptr [rbp - 88], 0
	mov qword ptr [rbp - 192], rax
	jmp .Le8ab
.Le562:
	add rsi, 174895088
	lea rdi, [rip + aConflictWithAn_0]
	mov rdx, rbx
	xor eax, eax
	call notify_and_log
.Le57a:
	lea rdi, [rip + aExitDLogDataLe]
	mov ebx, 11
	mov esi, 11
	jmp .Lfb29
.Le590:
	call qword ptr [rip + __error_ptr]
	mov edi, dword ptr [rax]
	call qword ptr [rip + strerror_ptr]
	mov rsi, rax
	lea rdi, [rip + aInstallLockNoF]
	xor eax, eax
	call log_printf
	jmp .Ldedb
.Le5b4:
	mov esi, 117948923
	add rsi, qword ptr [rip + game_image_base]
	mov edi, dword ptr [rip + pid]
	lea rdx, [rbp - 1952]
	mov ecx, 5
	mov byte ptr [rbp - 1948], 0
	mov dword ptr [rbp - 1952], 0
	call read_game_memory
	mov rsi, qword ptr [rip + game_image_base]
	movsxd rax, dword ptr [rbp - 1951]
	lea rbx, [rsi + rax + 117948928]
	movzx eax, byte ptr [rbp - 1952]
	lea rdx, [rsi + 4198480]
	cmp eax, 232
	sete cl
	cmp rbx, rdx
	sete dl
	test cl, dl
	je .Le64e
	mov rax, rsi
	xor r14d, r14d
	add rax, 117948923
	mov qword ptr [rbp - 88], rax
	jmp .Le7e3
.Le633:
	call qword ptr [rip + __error_ptr]
	cmp dword ptr [rax], 35
	jne .Le6ee
	lea rsi, [rip + aStillTaken]
	jmp .Le6ff
.Le64e:
	cmp eax, 232
	je .Le741
	cmp eax, 233
	jne .Le7ae
	mov edi, dword ptr [rip + pid]
	lea rdx, [rbp - 1392]
	mov rsi, rbx
	mov ecx, 5
	mov byte ptr [rbp - 1388], 0
	mov dword ptr [rbp - 1392], 0
	call read_game_memory
	cmp byte ptr [rbp - 1392], -24
	mov rsi, qword ptr [rip + game_image_base]
	jne .Le7bf
	movsxd rax, dword ptr [rbp - 1391]
	lea rcx, [rsi + 4198480]
	lea rax, [rbx + rax + 5]
	cmp rax, rcx
	jne .Le7bf
	lea rax, [rsi + 154572800]
	lea rdx, [rip + aViPatchNoCloth]
	lea rcx, [rip + aAnotherModSDet]
	mov qword ptr [rbp - 88], rbx
	cmp rbx, rax
	cmove rcx, rdx
	xor r14d, r14d
	mov qword ptr [rbp - 192], rcx
	jmp .Le7e3
.Le6ee:
	call qword ptr [rip + __error_ptr]
	mov edi, dword ptr [rax]
	call qword ptr [rip + strerror_ptr]
	mov rsi, rax
.Le6ff:
	lea rdi, [rip + aInstallLockSAf]
	mov edx, ebx
	xor eax, eax
	call log_printf
	mov edi, dword ptr [rip + loader_startup_descriptor]
	test edi, edi
	js .Le71f
	call qword ptr [rip + close_ptr]
.Le71f:
	mov dword ptr [rip + loader_startup_descriptor], 4294967295
	jmp .Ldedb
.Le72e:
	lea rdi, [rip + aAnotherModLoad]
.Le735:
	xor eax, eax
	call notify_and_log
	jmp .Le11c
.Le741:
	mov edi, dword ptr [rip + pid]
	lea rdx, [rbp - 1392]
	mov rsi, rbx
	mov ecx, 9
	mov byte ptr [rbp - 1384], 0
	mov qword ptr [rbp - 1392], 0
	call read_game_memory
	movabs rax, 6845471434560896855
	movzx ecx, byte ptr [rbp - 1384]
	xor rax, qword ptr [rbp - 1392]
	mov rsi, qword ptr [rip + game_image_base]
	lea r14, [rip + aCallRedirected]
	mov qword ptr [rbp - 88], 0
	xor rcx, 233
	or rcx, rax
	lea rcx, [rip + aOldLeonidaHook]
	jmp .Le7df
.Le7ae:
	lea r14, [rip + aCodeChangedByU]
	mov qword ptr [rbp - 88], 0
	jmp .Le7e3
.Le7bf:
	lea rax, [rsi + 154572800]
	lea rcx, [rip + aViPatchNoCloth]
	lea r14, [rip + aUnknownDetour]
	mov qword ptr [rbp - 88], 0
	cmp rbx, rax
.Le7df:
	cmove r14, rcx
.Le7e3:
	movzx edx, byte ptr [rbp - 1952]
	movzx ecx, byte ptr [rbp - 1951]
	movzx r8d, byte ptr [rbp - 1950]
	movzx r9d, byte ptr [rbp - 1949]
	movzx eax, byte ptr [rbp - 1948]
	add rsi, 117948923
	test r14, r14
	je .Le865
	mov dword ptr [rsp], eax
	lea rdi, [rip + aPpidSite0xLx02]
	xor eax, eax
	mov qword ptr [rsp + 16], r14
	mov qword ptr [rsp + 8], rbx
	call log_printf
	cmp byte ptr [rip + is_ps5debug_broken], 0
	jne .Le89f
	mov esi, 117948923
	add rsi, qword ptr [rip + game_image_base]
	inc r15d
	lea rdi, [rip + aOptionsWillDoN]
	mov rdx, r14
	xor eax, eax
	mov dword ptr [rbp - 44], r15d
	call log_printf
	mov rbx, qword ptr [rbp - 192]
	jmp .Le8d5
.Le865:
	mov r10, qword ptr [rbp - 192]
	lea rdi, [rip + aOriginal]
	mov dword ptr [rsp], eax
	mov qword ptr [rsp + 8], rbx
	cmp byte ptr [r10], 0
	cmovne rdi, r10
	xor eax, eax
	mov qword ptr [rsp + 16], rdi
	lea rdi, [rip + aPpidSite0xLx02]
	call log_printf
	cmp byte ptr [rip + is_ps5debug_broken], 0
	je .Le8ab
.Le89f:
	lea rdi, [rip + aLostTheConnect]
	jmp .Lfb11
.Le8ab:
	mov rbx, qword ptr [rbp - 192]
	cmp byte ptr [rbx], 0
	je .Le8d1
	inc r15d
	lea rdi, [rip + aScriptHookChai]
	mov rsi, rbx
	xor eax, eax
	mov dword ptr [rbp - 44], r15d
	call log_printf
	jmp .Le8d5
.Le8d1:
	mov dword ptr [rbp - 44], r15d
.Le8d5:
	lea rsi, [rip + data_e1bab8]
	mov rax, rsi
	sub rax, qword ptr [rip + pointer_a728a8]
	cmp rax, 64
	jb .Leb9e
	lea r8, [rip + data_b4d1c0]
	cmp dword ptr [r8], 1179403647
	jne .Leb9e
	cmp byte ptr [r8 + 4], 2
	jne .Leb9e
	cmp word ptr [r8 + 54], 56
	jne .Leb9e
	cmp word ptr [r8 + 58], 64
	jne .Leb9e
	movzx ecx, word ptr [r8 + 56]
	mov rdx, qword ptr [r8 + 32]
	test rcx, rcx
	mov qword ptr [rbp - 160], rcx
	mov qword ptr [rbp - 72], rdx
	sete cl
	sub rsi, r8
	cmp rdx, rsi
	seta dl
	or dl, cl
	jne .Leb9e
	imul rcx, qword ptr [rbp - 160], 56
	mov rdx, rax
	sub rdx, qword ptr [rbp - 72]
	mov rdi, qword ptr [r8 + 40]
	mov qword ptr [rbp - 104], rdi
	cmp rcx, rdx
	seta dl
	cmp rdi, rax
	seta dil
	or dil, dl
	jne .Leb9e
	mov rdi, rax
	movzx edx, word ptr [r8 + 60]
	sub rdi, qword ptr [rbp - 104]
	mov qword ptr [rbp - 144], rdx
	shl edx, 6
	cmp rdx, rdi
	ja .Leb9e
	mov rdx, qword ptr [rbp - 72]
	mov qword ptr [rbp - 192], rbx
	xor ebx, ebx
	xor edi, edi
	lea r15, [r8 + rdx]
	lea rdx, [r8 + rdx + 40]
	jmp .Le9c8
.Le9b8:
	cmp r8, rbx
	cmova rbx, r8
.Le9bf:
	add rdi, 56
	cmp rcx, rdi
	je .Lea0b
.Le9c8:
	cmp dword ptr [rdx + rdi - 40], 1
	jne .Le9bf
	mov r10, rax
	sub r10, qword ptr [rdx + rdi - 32]
	mov r9, qword ptr [rdx + rdi - 8]
	mov r8, qword ptr [rdx + rdi]
	setb r11b
	cmp r9, r8
	ja .Leb9e
	test r11b, r11b
	jne .Leb9e
	cmp r9, r10
	ja .Leb9e
	add r8, qword ptr [rdx + rdi - 24]
	jae .Le9b8
	jmp .Leb9e
.Lea0b:
	lea rdi, [rip + data_b4d1c0]
	lea rdx, [rbp - 528]
	call compute_sha256
	mov eax, 3
	mov ecx, 2654435769
	lea rdx, [rip + startup_data_b00cb0]
	lea rdi, [rbp - 688]
.Lea36:
	mov esi, eax
	add rax, 5
	and esi, 15
	mov esi, dword ptr [rdx + 4*rsi]
	xor esi, ecx
	add ecx, 2654435769
	xor esi, 1936287598
	mov dword ptr [rdi], esi
	add rdi, 4
	cmp rax, 83
	jne .Lea36
	lea rdi, [rbp - 624]
	call decode_hidden_32_bytes
	xor esi, esi
	xor edx, edx
	lea rax, [rip + startup_data_aeff80]
	lea rcx, [rbp - 688]
.Lea7a:
	movzx edi, byte ptr [rax + rdx]
	xor dil, byte ptr [rcx + rdx]
	inc rdx
	movzx edi, dil
	or edi, esi
	mov esi, edi
	cmp rdx, 64
	jne .Lea7a
	test edi, edi
	je .Leabd
	lea rdi, [rbp - 688]
	lea rsi, [rbp - 528]
	lea rdx, [rbp - 624]
	.byte 0x67,0xe8,0x3e,0xf7,0x0d,0x00
	cmp eax, 1
	sete al
	mov dword ptr [rbp - 112], eax
	jmp .Leac4
.Leabd:
	mov dword ptr [rbp - 112], 0
.Leac4:
	lea rdi, [rbp - 1952]
	call read_menu_seal_record
	mov ecx, 0
	xor r14d, r14d
	mov qword ptr [rbp - 96], rcx
	test eax, eax
	jne .Leaf8
	lea rdi, [rbp - 1952]
	mov rsi, rbx
	call verify_menu_seal_record
	test eax, eax
	sete al
	mov qword ptr [rbp - 96], rax
.Leaf8:
	xor edx, edx
	lea rax, [rip + startup_data_aeffc0]
	lea rcx, [rbp - 528]
.Leb08:
	movzx esi, byte ptr [rax + rdx]
	xor sil, byte ptr [rcx + rdx]
	inc rdx
	movzx esi, sil
	or r14d, esi
	cmp rdx, 32
	jne .Leb08
	xor eax, eax
	lea rcx, [rip + startup_data_36871c0]
.Leb29:
	movzx edx, byte ptr [rax + rcx]
	mov byte ptr [rbp + rax - 592], dl
	inc rax
	cmp rax, 56
	jne .Leb29
	cmp dword ptr [rbp - 592], 1195463756
	jne .Leb7a
	xor edi, edi
	xor edx, edx
	lea rax, [rbp - 568]
	lea rcx, [rbp - 528]
.Leb5b:
	movzx esi, byte ptr [rax + rdx]
	xor sil, byte ptr [rcx + rdx]
	inc rdx
	movzx esi, sil
	or esi, edi
	mov edi, esi
	cmp rdx, 32
	jne .Leb5b
	or esi, r14d
	mov r14d, esi
.Leb7a:
	mov eax, dword ptr [rbp - 112]
	mov rcx, qword ptr [rbp - 96]
	xor al, 1
	xor cl, 1
	movzx eax, al
	movzx ecx, cl
	lea eax, [rax + 2*rcx]
	xor ecx, ecx
	test r14d, r14d
	setne cl
	lea eax, [rax + 4*rcx]
	test eax, eax
	je .Lebc2
.Leb9e:
	lea rdi, [rip + aLoaderErrorE31]
.Leba5:
	xor eax, eax
	call notify_and_log
.Lebac:
	lea rdi, [rip + aExitDLogDataLe]
	mov ebx, 6
	mov esi, 6
	jmp .Lfb29
.Lebc2:
	xor eax, eax
	mov eax, eax
	movabs rcx, -7046029254386353131
	xor ebx, ebx
	imul rcx, rax
	mov rax, qword ptr [rbp - 160]
	mov qword ptr [rbp - 384], rcx
	jmp .Lebef
.Lebe6:
	add r15, 56
	dec rax
	je .Lec06
.Lebef:
	cmp dword ptr [r15], 1
	jne .Lebe6
	mov rcx, qword ptr [r15 + 40]
	add rcx, qword ptr [r15 + 16]
	cmp rcx, rbx
	cmova rbx, rcx
	jmp .Lebe6
.Lec06:
	add ebx, 16383
	and ebx, 4294950912
	cmp qword ptr [rbp - 144], 0
	je .Led10
	lea rax, [rip + data_b4d1c0]
	add rax, qword ptr [rbp - 104]
	mov ecx, ebx
	xor edx, edx
	jmp .Lec41
.Lec31:
	inc rdx
	cmp rdx, qword ptr [rbp - 144]
	je .Led10
.Lec41:
	mov rdi, rdx
	shl rdi, 6
	mov r8d, dword ptr [rax + rdi + 4]
	mov rsi, qword ptr [rax + rdi + 24]
	mov rdi, qword ptr [rax + rdi + 32]
	cmp r8d, 4
	je .Lecd3
	cmp r8d, 19
	jne .Lec31
	cmp rdi, 8
	jb .Lec31
	add rsi, qword ptr [rip + pointer_a728a8]
	mov r11d, 8
	xor r8d, r8d
	xor r9d, r9d
	jmp .Lec97
.Lec7e:
	add r10, 8
	mov r8, r10
	cmp r10, rcx
	ja .Led32
.Lec8e:
	lea r11, [r9 + 8]
	cmp r11, rdi
	ja .Lec31
.Lec97:
	mov r10, qword ptr [rsi + r9]
	mov r9, r11
	test r10b, 1
	je .Lec7e
	lea r11, [r8 + 8]
	mov r14d, 1
	jmp .Lecbd
.Lecb0:
	inc r14
	add r11, 8
	cmp r14, 64
	je .Lecca
.Lecbd:
	bt r10, r14
	jae .Lecb0
	cmp r11, rcx
	jbe .Lecb0
	jmp .Led32
.Lecca:
	add r8, 504
	jmp .Lec8e
.Lecd3:
	add rdi, rsi
	cmp rsi, rdi
	jae .Lec31
.Lecdf:
	lea r8, [rip + data_b4d1c0]
	cmp dword ptr [r8 + rsi + 8], 8
	jne .Led3e
	lea r8, [rip + data_b4d1c0]
	mov r8, qword ptr [r8 + rsi]
	add r8, 8
	cmp r8, rcx
	ja .Led3e
	add rsi, 24
	cmp rsi, rdi
	jb .Lecdf
	jmp .Lec31
.Led10:
	cmp ebx, 16777217
	jb .Led4a
	lea rdi, [rip + aMenuImage0xXIs]
	mov esi, ebx
	mov edx, 16777216
	xor eax, eax
	call notify_and_log
	jmp .Lebac
.Led32:
	lea rdi, [rip + aMenuImageHasAB]
	jmp .Leba5
.Led3e:
	lea rdi, [rip + aMenuImageHasAn]
	jmp .Leba5
.Led4a:
	lea rdi, [rip + a1jfxlrvzisc]
	call resolve_game_symbol
	lea rdi, [rip + aEjekcanqnq0]
	mov r14, rax
	call resolve_game_symbol
	lea rdi, [rip + aO5uedpnOy]
	mov qword ptr [rbp - 320], rax
	call resolve_game_symbol
	mov qword ptr [rbp - 424], rax
	mov qword ptr [rbp - 416], r14
	test r14, r14
	je .Lf032
	cmp qword ptr [rbp - 320], 0
	setne al
	cmp qword ptr [rbp - 424], 0
	setne cl
	test al, cl
	jne .Ledb5
	lea rdi, [rip + aWarnNoConsoleC]
	call log_line
.Ledb5:
	mov edi, dword ptr [rip + pid]
	lea rdx, [rip + a1g3lf1gg1k8]
	mov esi, 1
	.byte 0x67,0xe8,0x73,0x46,0xff,0xff
	test rax, rax
	jne .Ledea
	mov edi, dword ptr [rip + pid]
	lea rdx, [rip + a1g3lf1gg1k8]
	mov esi, 8193
	.byte 0x67,0xe8,0x56,0x46,0xff,0xff
.Ledea:
	mov edi, dword ptr [rip + pid]
	xor ecx, ecx
	test rax, rax
	lea rdx, [rip + a4wsze92bhli]
	mov esi, 1
	mov qword ptr [rbp - 496], rax
	sete cl
	mov dword ptr [rbp - 168], ecx
	.byte 0x67,0xe8,0x29,0x46,0xff,0xff
	test rax, rax
	jne .Lee34
	mov edi, dword ptr [rip + pid]
	lea rdx, [rip + a4wsze92bhli]
	mov esi, 8193
	.byte 0x67,0xe8,0x0c,0x46,0xff,0xff
.Lee34:
	cmp rax, 1
	mov edi, dword ptr [rip + pid]
	lea rdx, [rip + aUk2tl2dwuns]
	mov esi, 1
	mov qword ptr [rbp - 488], rax
	adc dword ptr [rbp - 168], 0
	.byte 0x67,0xe8,0xe2,0x45,0xff,0xff
	test rax, rax
	jne .Lee7b
	mov edi, dword ptr [rip + pid]
	lea rdx, [rip + aUk2tl2dwuns]
	mov esi, 8193
	.byte 0x67,0xe8,0xc5,0x45,0xff,0xff
.Lee7b:
	cmp rax, 1
	mov edi, dword ptr [rip + pid]
	lea rdx, [rip + a1Lflmrfxxm]
	mov esi, 1
	mov qword ptr [rbp - 480], rax
	adc dword ptr [rbp - 168], 0
	.byte 0x67,0xe8,0x9b,0x45,0xff,0xff
	test rax, rax
	jne .Leec2
	mov edi, dword ptr [rip + pid]
	lea rdx, [rip + a1Lflmrfxxm]
	mov esi, 8193
	.byte 0x67,0xe8,0x7e,0x45,0xff,0xff
.Leec2:
	cmp rax, 1
	mov edi, dword ptr [rip + pid]
	lea rdx, [rip + a52ncyu9Leo]
	mov esi, 1
	mov qword ptr [rbp - 472], rax
	adc dword ptr [rbp - 168], 0
	.byte 0x67,0xe8,0x54,0x45,0xff,0xff
	test rax, rax
	jne .Lef09
	mov edi, dword ptr [rip + pid]
	lea rdx, [rip + a52ncyu9Leo]
	mov esi, 8193
	.byte 0x67,0xe8,0x37,0x45,0xff,0xff
.Lef09:
	cmp rax, 1
	mov edi, dword ptr [rip + pid]
	lea rdx, [rip + aOib76f12fk]
	mov esi, 1
	mov qword ptr [rbp - 464], rax
	adc dword ptr [rbp - 168], 0
	.byte 0x67,0xe8,0x0d,0x45,0xff,0xff
	test rax, rax
	jne .Lef50
	mov edi, dword ptr [rip + pid]
	lea rdx, [rip + aOib76f12fk]
	mov esi, 8193
	.byte 0x67,0xe8,0xf0,0x44,0xff,0xff
.Lef50:
	cmp rax, 1
	mov edi, dword ptr [rip + pid]
	lea rdx, [rip + aCg4srz6tkbu]
	mov esi, 1
	mov qword ptr [rbp - 456], rax
	adc dword ptr [rbp - 168], 0
	.byte 0x67,0xe8,0xc6,0x44,0xff,0xff
	test rax, rax
	jne .Lef97
	mov edi, dword ptr [rip + pid]
	lea rdx, [rip + aCg4srz6tkbu]
	mov esi, 8193
	.byte 0x67,0xe8,0xa9,0x44,0xff,0xff
.Lef97:
	cmp rax, 1
	lea rdi, [rip + mutex]
	mov qword ptr [rbp - 448], rax
	adc dword ptr [rbp - 168], 0
	call qword ptr [rip + pthread_mutex_lock_ptr]
	mov edi, dword ptr [rip + pid]
	lea rsi, [rip + aLibscepadSprx]
	lea rdx, [rbp - 388]
	mov dword ptr [rbp - 388], 0
	.byte 0x67,0xe8,0x76,0x42,0xff,0xff
	mov esi, dword ptr [rbp - 388]
	test eax, eax
	sete al
	test esi, esi
	setne cl
	and cl, al
	cmp cl, 1
	jne .Lf03e
	mov edi, dword ptr [rip + pid]
	lea rdx, [rip + aQ1chnfgycli]
	.byte 0x67,0xe8,0x3c,0x44,0xff,0xff
	lea rdi, [rip + mutex]
	mov r14, rax
	call qword ptr [rip + pthread_mutex_unlock_ptr]
	test r14, r14
	lea rax, [rip + aTapsShorterTha]
	lea rdx, [rip + byte_a816a4]
	mov qword ptr [rbp - 408], r14
	cmove rdx, rax
	jmp .Lf05d
.Lf032:
	lea rdi, [rip + aCouldNotResolv]
	jmp .Lfb11
.Lf03e:
	lea rdi, [rip + mutex]
	call qword ptr [rip + pthread_mutex_unlock_ptr]
	lea rdx, [rip + aTapsShorterTha]
	mov qword ptr [rbp - 408], 0
.Lf05d:
	mov rsi, qword ptr [rbp - 408]
	lea rdi, [rip + aScepadreadInGa]
	xor eax, eax
	call log_printf
	lea rdi, [rip + aKcLeeiyakc]
	call resolve_game_symbol
	lea rdi, [rip + aUqdgjxa5yum]
	mov qword ptr [rbp - 64], rax
	call resolve_game_symbol
	mov qword ptr [rbp - 184], rax
	mov eax, dword ptr [rbp - 168]
	mov r8, qword ptr [rbp - 496]
	mov r9, qword ptr [rbp - 488]
	mov rsi, qword ptr [rbp - 416]
	mov rdx, qword ptr [rbp - 320]
	mov rcx, qword ptr [rbp - 424]
	lea rdi, [rip + aLibkernelInGam]
	mov dword ptr [rsp], eax
	xor eax, eax
	call log_printf
	mov edi, dword ptr [rip + pid]
	movabs r14, 627065225216
	vpxor xmm0, xmm0, xmm0
	lea rcx, [rbp - 1392]
	xor edx, edx
	mov byte ptr [rbp - 1360], 0
	lea rsi, [r14 + 4194304]
	vmovdqu ymmword ptr [rbp - 1392], ymm0
	mov qword ptr [rbp - 432], rsi
	vzeroupper
	call find_game_memory_map
	mov edi, dword ptr [rip + pid]
	lea rdx, [rbp - 288]
	mov rsi, r14
	mov ecx, 8
	mov r15d, eax
	mov qword ptr [rbp - 288], 0
	call read_game_memory
	movabs rax, 3624357859683418690
	cmp qword ptr [rbp - 288], rax
	je .Lf174
	test r15d, r15d
	jle .Lf185
	movabs rax, 5575848217648522572
	mov ecx, dword ptr [rbp - 1384]
	xor rax, qword ptr [rbp - 1392]
	xor rcx, 7695973
	or rcx, rax
	je .Lf185
.Lf174:
	call read_saved_theme_name
	lea rdi, [rip + aTheMenuIsAlrea_0]
	jmp .Le0e7
.Lf185:
	cmp qword ptr [rbp - 64], 0
	lea eax, [rbx + 32768]
	mov dword ptr [rbp - 400], eax
	mov dword ptr [rip + menu_system_memory_size], eax
	setne al
	cmp qword ptr [rbp - 184], 0
	setne cl
	test al, cl
	jne .Lf1dd
	cmp qword ptr [rbp - 64], 0
	lea rax, [rip + aMunmap_0]
	lea rsi, [rip + aScekernelmapna]
	lea rdi, [rip + aSystemMemoryTh]
	mov dword ptr [rip + menu_install_stage], 1
	cmovne rsi, rax
	xor eax, eax
	call log_printf
.Lf1dd:
	lea rdi, [rip + aDataLeonidaCon_2]
	call read_counter_file
	cmp ebx, 2097153
	mov r14d, eax
	setae r15b
	test eax, eax
	je .Lf23f
	cmp ebx, 2097153
	lea rax, [rip + byte_a816a4]
	lea rdx, [rip + aTheOldWay]
	lea rdi, [rip + aSystemMemoryTh_0]
	mov esi, r14d
	cmovae rdx, rax
	xor eax, eax
	xor r15d, r15d
	call log_printf
	cmp ebx, 2097153
	jb .Lf23f
	lea rdi, [rip + aTheGameClosedT]
	xor eax, eax
	call notify_and_log
	mov r15b, 1
.Lf23f:
	test r14d, r14d
	mov eax, dword ptr [rip + menu_install_stage]
	sete cl
	or r15b, byte ptr [rip + is_game_code_locked]
	test eax, eax
	jne .Lf27e
	or cl, r15b
	test cl, 1
	je .Lf27e
	mov edi, dword ptr [rip + menu_system_memory_size]
	call check_free_system_memory
	test eax, eax
	sete cl
	and cl, r15b
	cmp cl, 1
	jne .Lf2a5
	mov eax, dword ptr [rip + menu_install_stage]
	jmp .Lf288
.Lf27e:
	test r15b, 1
	je .Lf330
.Lf288:
	dec eax
	cmp eax, 5
	ja .Lfd87
	mov eax, eax
.Lf295:
	lea rcx, [rip + startup_pointer_a36f80]
	mov rsi, qword ptr [rcx + 8*rax]
	jmp .Lfd8e
.Lf2a5:
	mov rdx, qword ptr [rbp - 56]
	movabs rsi, 627065225216
	test rdx, rdx
	setne cl
	cmove rsi, rdx
	mov qword ptr [rbp - 376], rcx
	mov qword ptr [rbp - 296], rsi
	test eax, eax
	je .Lf356
	mov rax, qword ptr [rbp - 184]
	mov ecx, dword ptr [rip + menu_system_memory_size]
	lea rdi, [rip + aDataLeonidaCon_2]
	mov qword ptr [rip + long_368a8d8], r13
	mov qword ptr [rip + rollback_pending_value], rax
	mov dword ptr [rip + rollback_memory_size], ecx
	call increment_counter_file
	mov rdi, r13
	call prepare_one_shot_call
	test eax, eax
	je .Lf4c5
	mov qword ptr [rbp - 64], 0
	mov qword ptr [rbp - 152], 0
	mov qword ptr [rbp - 80], 0
	jmp .Lf65d
.Lf330:
	mov rcx, qword ptr [rbp - 56]
	movabs rdx, 627065225216
	test rcx, rcx
	setne al
	cmovne rcx, rdx
	mov qword ptr [rbp - 376], rax
	mov qword ptr [rbp - 296], rcx
.Lf356:
	mov ecx, dword ptr [rbp - 400]
	mov edi, dword ptr [rip + pid]
	mov eax, 2097152
	mov esi, 16384
	mov edx, 16384
	cmp ecx, 2097152
	cmovb eax, ecx
	mov dword ptr [rip + menu_system_memory_size], eax
	call allocate_game_memory
	cmp rax, 16384
	movabs rcx, -1099511611393
	mov qword ptr [rbp - 80], rax
	setb dl
	test rax, rcx
	setne cl
	or cl, dl
	jne .Lf3d1
	mov edi, dword ptr [rip + pid]
	mov esi, 32768
	mov edx, 65536
	call allocate_game_memory
	mov qword ptr [rbp - 152], rax
	mov al, 1
	mov qword ptr [rbp - 64], 0
	mov dword ptr [rbp - 56], eax
	jmp .Lf3f7
.Lf3d1:
	mov al, 1
	mov qword ptr [rbp - 64], 0
	mov qword ptr [rbp - 152], 0
	mov dword ptr [rbp - 56], eax
	cmp qword ptr [rbp - 80], 16384
	jb .Lf6e5
.Lf3f7:
	mov rcx, qword ptr [rbp - 80]
	movabs rax, -1099511611393
	mov r14, rcx
	and r14, rax
	setne al
	cmp rcx, 16384
	sete cl
	or r12b, byte ptr [rbp - 376]
	xor r15d, r15d
	or cl, al
	mov al, 1
	or r12b, cl
	test r12b, 1
	jne .Lf6ee
	test byte ptr [rip + is_game_code_locked], 1
	jne .Lf6ee
	mov edi, dword ptr [rip + pid]
	lea r14, [rbp - 1392]
	vpxor xmm0, xmm0, xmm0
	lea rdx, [rbp - 288]
	mov esi, 16384
	mov dword ptr [rbp - 288], 0
	mov byte ptr [rbp - 1360], 0
	mov rcx, r14
	vmovdqu ymmword ptr [rbp - 1392], ymm0
	vzeroupper
	call find_game_memory_map
	mov edx, dword ptr [rbp - 288]
	mov rcx, qword ptr [rbp - 80]
	mov r8, qword ptr [rbp - 152]
	test eax, eax
	lea rsi, [rip + aUnmapped]
	lea rdi, [rip + aLowGapTakenByT]
	cmovg rsi, r14
	xor eax, eax
	xor r14d, r14d
	call log_printf
	mov r15b, 1
	mov al, 1
	mov qword ptr [rbp - 376], 0
	jmp .Lf6ee
.Lf4c5:
	cmp byte ptr [rip + is_game_code_locked], 0
	mov rdi, qword ptr [rbp - 64]
	mov rsi, qword ptr [rbp - 184]
	mov eax, 2415919104
	mov r14d, 16384
	mov ecx, 16384
	cmovne r14, rax
	mov rdx, r14
	call allocate_game_system_memory
	mov qword ptr [rip + menu_control_memory], rax
	mov qword ptr [rbp - 80], rax
	test rax, rax
	je .Lf55d
	mov rdi, qword ptr [rbp - 64]
	mov rsi, qword ptr [rbp - 184]
	add r14, 16384
	mov ecx, 65536
	mov rdx, r14
	call allocate_game_system_memory
	mov qword ptr [rip + menu_code_memory], rax
	mov qword ptr [rbp - 152], rax
	test rax, rax
	je .Lf571
	cmp qword ptr [rbp - 56], 0
	jne .Lf571
	mov rdi, qword ptr [rbp - 64]
	mov rsi, qword ptr [rbp - 184]
	mov ecx, 16384
	movabs rdx, 627065225216
	call allocate_game_system_memory
	jmp .Lf578
.Lf55d:
	mov rax, qword ptr [rbp - 296]
	mov qword ptr [rbp - 152], 0
	jmp .Lf578
.Lf571:
	mov rax, qword ptr [rbp - 296]
.Lf578:
	mov qword ptr [rbp - 312], rax
	movabs rax, 627065225216
	cmp qword ptr [rbp - 312], rax
	jne .Lf5bc
	mov ecx, dword ptr [rip + rollback_memory_size]
	mov rdi, qword ptr [rbp - 64]
	mov rsi, qword ptr [rbp - 184]
	lea rdx, [rax + 4194304]
	call allocate_game_system_memory
	mov qword ptr [rbp - 64], rax
	mov qword ptr [rip + menu_image_address], rax
	jmp .Lf5c4
.Lf5bc:
	mov qword ptr [rbp - 64], 0
.Lf5c4:
	cmp qword ptr [rbp - 64], 0
	jne .Lf64a
	test byte ptr [rip + is_ps5debug_broken], 1
	jne .Lf64a
	mov r14, qword ptr [rbp - 184]
	mov rsi, qword ptr [rbp - 80]
	mov edx, 16384
	mov rdi, r14
	call release_game_system_memory
	mov rsi, qword ptr [rbp - 152]
	mov edx, 65536
	mov rdi, r14
	call release_game_system_memory
	cmp qword ptr [rbp - 56], 0
	jne .Lf61f
	mov rdi, qword ptr [rbp - 184]
	mov rsi, qword ptr [rbp - 312]
	mov edx, 16384
	call release_game_system_memory
.Lf61f:
	mov qword ptr [rip + menu_code_memory], 0
	mov qword ptr [rip + menu_control_memory], 0
	mov qword ptr [rbp - 152], 0
	mov qword ptr [rbp - 80], 0
	jmp .Lf658
.Lf64a:
	mov rax, qword ptr [rbp - 312]
	mov qword ptr [rbp - 296], rax
.Lf658:
	call remove_one_shot_call
.Lf65d:
	xor edi, edi
	call find_game_process_id
	cmp eax, -2
	je .Lf675
	cmp eax, dword ptr [rip + pid]
	jne .Lfae4
.Lf675:
	lea rdi, [rip + aDataLeonidaCon_2]
	call qword ptr [rip + remove_ptr]
	cmp byte ptr [rip + is_ps5debug_broken], 1
	jne .Lf6c5
	call roll_back_game_changes
	xor edi, edi
	call find_game_process_id
	mov r14d, dword ptr [rip + pid]
	mov ebx, eax
	lea rdi, [rip + aTheStepThatFai]
	xor eax, eax
	call log_printf
	cmp ebx, -2
	je .Lfb0a
	cmp ebx, r14d
	jne .Lfae4
	jmp .Lfb0a
.Lf6c5:
	cmp qword ptr [rbp - 64], 0
	je .Lfbca
	mov dword ptr [rbp - 56], 0
	cmp qword ptr [rbp - 80], 16384
	jae .Lf3f7
.Lf6e5:
	mov r14, qword ptr [rbp - 80]
	xor r15d, r15d
	xor eax, eax
.Lf6ee:
	xor edx, edx
	test r14, r14
	mov ecx, 0
	mov rdi, qword ptr [rbp - 152]
	cmove rcx, qword ptr [rbp - 80]
	test al, al
	movabs rax, -1099511611393
	cmove rcx, rdx
	cmp rdi, 16384
	setb sil
	test rdi, rax
	mov qword ptr [rip + menu_control_memory], rcx
	setne al
	or al, sil
	cmove rdx, rdi
	cmp qword ptr [rip + rollback_pending_value], 0
	mov qword ptr [rip + menu_code_memory], rdx
	je .Lf75b
	mov rdx, qword ptr [rbp - 64]
	mov esi, dword ptr [rip + menu_system_memory_size]
	mov qword ptr [rip + menu_image_address], rdx
	mov dword ptr [rip + rollback_memory_size], esi
.Lf75b:
	test rcx, rcx
	sete cl
	or al, r15b
	or al, cl
	test al, 1
	je .Lf7e7
	mov rsi, qword ptr [rbp - 80]
	mov rdx, qword ptr [rbp - 152]
	lea rdi, [rip + aT0xLxExt0xLx]
	xor eax, eax
	call log_printf
	movzx ebx, byte ptr [rip + is_ps5debug_broken]
	call roll_back_game_changes
	xor edi, edi
	call find_game_process_id
	cmp eax, dword ptr [rip + pid]
	setne cl
	cmp eax, -2
	setne r14b
	and r14b, cl
	mov eax, r14d
	or al, bl
	test r15b, r15b
	je .Lfacd
	test al, 1
	je .Lf7c9
	lea rdi, [rip + aTheStepThatFai_0]
	xor eax, eax
	call log_printf
.Lf7c9:
	test r14b, r14b
	jne .Lfae4
	test bl, 1
	jne .Lfb0a
	lea rdi, [rip + aTheGameSLowMem]
	jmp .Lfb4b
.Lf7e7:
	mov edi, dword ptr [rip + pid]
	mov rsi, qword ptr [rbp - 80]
	mov edx, 16384
	mov ecx, 7
	mov dword ptr [rbp - 1392], 0
	call set_game_memory_protection
	test eax, eax
	je .Lf893
.Lf812:
	movzx ebx, byte ptr [rip + is_ps5debug_broken]
	call roll_back_game_changes
	xor edi, edi
	call find_game_process_id
	cmp eax, dword ptr [rip + pid]
	setne cl
	cmp eax, -2
	setne r14b
	and r14b, cl
	mov eax, r14d
	or al, bl
	test al, 1
	je .Lf84f
	lea rdi, [rip + aTheStepThatFai_1]
	xor eax, eax
	call log_printf
.Lf84f:
	lea rax, [rip + aLostTheConnect_0]
	lea rcx, [rip + aCouldNotMakeTh]
	test bl, 1
	mov edx, 14
	lea rdi, [rip + aTheGameWasClos]
	cmovne rcx, rax
	movzx eax, bl
	mov ebx, 1
	and eax, 1
	sub edx, eax
	test r14b, r14b
	cmove rdi, rcx
	cmove ebx, edx
	xor eax, eax
	call notify_and_log
	jmp .Le363
.Lf893:
	mov edi, dword ptr [rip + pid]
	mov rsi, qword ptr [rbp - 80]
	lea rdx, [rbp - 1392]
	xor ecx, ecx
	call find_game_memory_map
	test eax, eax
	jle .Lf8bc
	test byte ptr [rbp - 1392], 4
	je .Lf812
.Lf8bc:
	cmp byte ptr [rbp - 56], 0
	je .Lf94f
	mov r14, qword ptr [rbp - 432]
	mov edi, dword ptr [rip + pid]
	mov edx, dword ptr [rip + menu_system_memory_size]
	mov rsi, r14
	call allocate_game_memory
	mov r12, rax
	mov qword ptr [rbp - 64], r14
	cmp rax, r14
	je .Lf94f
	cmp r12, 16384
	movabs rcx, -1099511611393
	setb al
	test r12, rcx
	setne cl
	or cl, al
	jne .Lf91f
	mov edi, dword ptr [rip + pid]
	mov edx, dword ptr [rip + menu_system_memory_size]
	mov rsi, r12
	call free_game_memory
.Lf91f:
	mov esi, dword ptr [rip + menu_system_memory_size]
	movabs rax, 627065225216
	lea rdi, [rip + aImageSlot0xXAt]
	mov rdx, r12
	mov qword ptr [rbp - 64], 0
	lea rcx, [rax + 4194304]
	xor eax, eax
	call log_printf
.Lf94f:
	mov r14, qword ptr [rbp - 64]
	mov ecx, dword ptr [rip + menu_system_memory_size]
	mov r8, qword ptr [rbp - 80]
	mov r9, qword ptr [rbp - 152]
	lea rdi, [rip + aImage0xLxB0xLx]
	xor edx, edx
	xor eax, eax
	mov rsi, r14
	mov qword ptr [rip + menu_image_address], r14
	mov dword ptr [rip + rollback_memory_size], ecx
	call log_printf
	test r14, r14
	je .Lfaa2
	cmp qword ptr [rbp - 296], 0
	jne .Lf9b8
	mov edi, dword ptr [rip + pid]
	movabs rsi, 627065225216
	mov edx, 16384
	call allocate_game_memory
	mov qword ptr [rbp - 296], rax
.Lf9b8:
	cmp byte ptr [rbp - 376], 0
	mov r14, qword ptr [rbp - 296]
	lea rdx, [rip + aReused]
	lea rax, [rip + byte_a816a4]
	lea rdi, [rip + aCtrl0xLxS]
	mov rsi, r14
	cmove rdx, rax
	xor eax, eax
	call log_printf
	movabs rax, 627065225216
	cmp r14, rax
	jne .Lfb57
	movzx eax, byte ptr [rip + is_game_code_locked]
	test al, al
	je .Lfc25
.Lfa0b:
	mov edi, dword ptr [rip + pid]
	mov edx, ebx
	test al, al
	je .Lfa1d
	mov edx, dword ptr [rip + rollback_memory_size]
.Lfa1d:
	mov rsi, qword ptr [rbp - 64]
	mov ecx, 7
	call set_game_memory_protection
	test eax, eax
	je .Lfcde
	movzx ebx, byte ptr [rip + is_ps5debug_broken]
	call roll_back_game_changes
	xor edi, edi
	call find_game_process_id
	cmp eax, dword ptr [rip + pid]
	setne cl
	cmp eax, -2
	setne r14b
	and r14b, cl
	mov eax, r14d
	or al, bl
	test al, 1
	je .Lfa70
	lea rdi, [rip + aTheStepThatFai_1]
	xor eax, eax
	call log_printf
.Lfa70:
	test r14b, r14b
	jne .Lfae4
	test bl, 1
	jne .Lfb0a
	lea rdi, [rip + aCouldNotMakeTh]
	xor eax, eax
	call notify_and_log
	lea rdi, [rip + aExitDLogDataLe]
	mov ebx, 14
	mov esi, 14
	jmp .Lfb29
.Lfaa2:
	movzx ebx, byte ptr [rip + is_ps5debug_broken]
	call roll_back_game_changes
	xor edi, edi
	call find_game_process_id
	cmp eax, dword ptr [rip + pid]
	setne cl
	cmp eax, -2
	setne r14b
	and r14b, cl
	mov eax, r14d
	or al, bl
.Lfacd:
	test al, 1
	je .Lfadf
	lea rdi, [rip + aTheStepThatFai_2]
	xor eax, eax
	call log_printf
.Lfadf:
	test r14b, r14b
	je .Lfb05
.Lfae4:
	lea rdi, [rip + aTheGameWasClos]
	xor eax, eax
	call notify_and_log
	lea rdi, [rip + aExitDLogDataLe]
	mov ebx, 1
	mov esi, 1
	jmp .Lfb29
.Lfb05:
	test bl, 1
	je .Lfb44
.Lfb0a:
	lea rdi, [rip + aLostTheConnect_0]
.Lfb11:
	xor eax, eax
	call notify_and_log
	lea rdi, [rip + aExitDLogDataLe]
	mov ebx, 13
	mov esi, 13
.Lfb29:
	xor eax, eax
	call log_printf
.Lfb30:
	mov eax, ebx
	add rsp, 1944
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.Lfb44:
	lea rdi, [rip + aOutOfGameMemor]
.Lfb4b:
	xor eax, eax
	call notify_and_log
	jmp .Lfd9c
.Lfb57:
	movzx ebx, byte ptr [rip + is_ps5debug_broken]
	call roll_back_game_changes
	xor edi, edi
	call find_game_process_id
	cmp eax, dword ptr [rip + pid]
	setne cl
	cmp eax, -2
	setne r14b
	and r14b, cl
	mov eax, r14d
	or al, bl
	test al, 1
	je .Lfb94
	lea rdi, [rip + aTheStepThatFai_3]
	xor eax, eax
	call log_printf
.Lfb94:
	test r14b, r14b
	jne .Lfae4
	test bl, 1
	jne .Lfb0a
	lea rdi, [rip + aControlPageDid]
	xor eax, eax
	call notify_and_log
	lea rdi, [rip + aExitDLogDataLe]
	mov ebx, 4
	mov esi, 4
	jmp .Lfb29
.Lfbca:
	cmp dword ptr [rip + menu_install_stage], 4
	sete al
	or r15b, al
	test r15b, 1
	je .Lfcce
	call roll_back_game_changes
	xor edi, edi
	call find_game_process_id
	mov ecx, dword ptr [rip + menu_install_stage]
	dec ecx
	cmp eax, -2
	je .Lfd7b
	cmp eax, dword ptr [rip + pid]
	je .Lfd7b
	cmp ecx, 5
	ja .Lfdb2
	mov eax, ecx
	lea rdx, [rip + startup_pointer_a36f80]
	mov rsi, qword ptr [rdx + 8*rax]
	jmp .Lfdb9
.Lfc25:
	cmp qword ptr [rbp - 80], 2130706432
	ja .Lfc53
	cmp qword ptr [rbp - 88], 0
	je .Lfa0b
	mov rcx, qword ptr [rbp - 80]
	sub rcx, qword ptr [rbp - 88]
	add rcx, 2147483643
	shr rcx, 32
	je .Lfa0b
.Lfc53:
	movzx ebx, byte ptr [rip + is_ps5debug_broken]
	call roll_back_game_changes
	xor edi, edi
	call find_game_process_id
	cmp eax, dword ptr [rip + pid]
	setne cl
	cmp eax, -2
	setne r14b
	and r14b, cl
	mov eax, r14d
	or al, bl
	test al, 1
	je .Lfc94
	mov rsi, qword ptr [rbp - 80]
	lea rdi, [rip + aTheStepThatFai_4]
	xor eax, eax
	call log_printf
.Lfc94:
	test r14b, r14b
	jne .Lfae4
	test bl, 1
	jne .Lfb0a
	mov rsi, qword ptr [rbp - 80]
	lea rdi, [rip + aHookMemoryOutO]
	xor eax, eax
	call notify_and_log
	lea rdi, [rip + aExitDLogDataLe]
	mov ebx, 5
	mov esi, 5
	jmp .Lfb29
.Lfcce:
	mov qword ptr [rip + rollback_pending_value], 0
	jmp .Lf356
.Lfcde:
	mov edi, dword ptr [rip + pid]
	mov rsi, qword ptr [rbp - 64]
	lea rdx, [rbp - 1392]
	xor ecx, ecx
	mov dword ptr [rbp - 1392], 0
	call find_game_memory_map
	test eax, eax
	je .Lfd17
	jle .Lfdcc
	test byte ptr [rbp - 1392], 4
	jne .Lfdcc
.Lfd17:
	movzx ebx, byte ptr [rip + is_ps5debug_broken]
	call roll_back_game_changes
	xor edi, edi
	call find_game_process_id
	cmp eax, dword ptr [rip + pid]
	setne cl
	cmp eax, -2
	setne r14b
	and r14b, cl
	mov eax, r14d
	or al, bl
	test al, 1
	je .Lfd5a
	mov esi, dword ptr [rbp - 1392]
	lea rdi, [rip + aTheStepThatFai_5]
	xor eax, eax
	call log_printf
.Lfd5a:
	test r14b, r14b
	je .Lfe2d
	lea rdi, [rip + aTheGameWasClos]
	xor eax, eax
	call notify_and_log
	mov ebx, 1
	jmp .Le363
.Lfd7b:
	cmp ecx, 5
	ja .Lfd87
	mov eax, ecx
	jmp .Lf295
.Lfd87:
	lea rsi, [rip + aTheConsoleHasN]
.Lfd8e:
	lea rdi, [rip + aS]
	xor eax, eax
	call notify_and_log
.Lfd9c:
	lea rdi, [rip + aExitDLogDataLe]
	mov ebx, 3
	mov esi, 3
	jmp .Lfb29
.Lfdb2:
	lea rsi, [rip + aTheConsoleHasN]
.Lfdb9:
	lea rdi, [rip + aTheStepThatFai_6]
	xor eax, eax
	call log_printf
	jmp .Lfae4
.Lfdcc:
	mov esi, ebx
	mov edi, 1
	mov r12, rsi
	call qword ptr [rip + calloc_ptr]
	mov qword ptr [rbp - 56], rax
	test rax, rax
	je .Lff95
	lea rax, [rip + data_b4d1c0]
	mov rcx, qword ptr [rbp - 72]
	lea r14, [rcx + rax + 32]
	jmp .Lfe08
.Lfdfb:
	add r14, 56
	dec qword ptr [rbp - 160]
	je .Lfe4e
.Lfe08:
	cmp dword ptr [r14 - 32], 1
	jne .Lfdfb
	mov rdi, qword ptr [r14 - 16]
	mov rsi, qword ptr [r14 - 24]
	add rdi, qword ptr [rbp - 56]
	add rsi, qword ptr [rip + pointer_a728a8]
	mov rdx, qword ptr [r14]
	call qword ptr [rip + memcpy_ptr]
	jmp .Lfdfb
.Lfe2d:
	test bl, 1
	je .Lfff0
	lea rdi, [rip + aLostTheConnect_0]
	xor eax, eax
	call notify_and_log
	mov ebx, 13
	jmp .Le363
.Lfe4e:
	cmp word ptr [rbp - 144], 0
	je .Lfee5
	mov rax, qword ptr [rbp - 104]
	add rax, qword ptr [rip + pointer_a728a8]
	xor r14d, r14d
	mov qword ptr [rbp - 104], rax
	jmp .Lfe93
.Lfe70:
	add rdi, qword ptr [rip + pointer_a728a8]
	mov rdx, qword ptr [rbp - 56]
	mov r8, qword ptr [rbp - 64]
	mov rcx, r12
	call apply_packed_relocations
.Lfe87:
	inc r14
	cmp r14, qword ptr [rbp - 144]
	je .Lfee5
.Lfe93:
	mov rdx, qword ptr [rbp - 104]
	mov rcx, r14
	shl rcx, 6
	mov eax, dword ptr [rdx + rcx + 4]
	mov rdi, qword ptr [rdx + rcx + 24]
	mov rsi, qword ptr [rdx + rcx + 32]
	cmp eax, 19
	je .Lfe70
	cmp eax, 4
	jne .Lfe87
	add rsi, rdi
	cmp rdi, rsi
	jae .Lfe87
.Lfebe:
	lea rcx, [rip + data_b4d1c0]
	mov rdx, qword ptr [rbp - 56]
	mov rax, qword ptr [rcx + rdi + 16]
	add rax, qword ptr [rbp - 64]
	mov rcx, qword ptr [rcx + rdi]
	add rdi, 24
	mov qword ptr [rdx + rcx], rax
	cmp rdi, rsi
	jb .Lfebe
	jmp .Lfe87
.Lfee5:
	lea rdi, [rbp - 352]
	lea rsi, [rbp - 1392]
	lea rdx, [rbp - 288]
	lea rcx, [rbp - 1424]
	mov dword ptr [rbp - 352], 0
	call next_readonly_menu_section
	test eax, eax
	je .L1000e
	mov r14d, 1
	lea r15, [rbp - 1424]
	jmp .Lff4b
.Lff27:
	xor r14d, r14d
.Lff2a:
	lea rdi, [rbp - 352]
	lea rsi, [rbp - 1392]
	lea rdx, [rbp - 288]
	mov rcx, r15
	call next_readonly_menu_section
	test eax, eax
	je .Lff84
.Lff4b:
	mov rdi, qword ptr [rbp - 288]
	mov rax, r12
	sub rax, rdi
	jb .Lff27
	mov rdx, qword ptr [rbp - 1424]
	cmp rdx, rax
	ja .Lff27
	mov rsi, qword ptr [rbp - 1392]
	add rdi, qword ptr [rbp - 56]
	add rsi, qword ptr [rip + pointer_a728a8]
	call qword ptr [rip + memcmp_ptr]
	test eax, eax
	jne .Lff27
	jmp .Lff2a
.Lff84:
	test r14d, r14d
	sete al
	mov dword ptr [rbp - 160], eax
	jmp .L10018
.Lff95:
	movzx ebx, byte ptr [rip + is_ps5debug_broken]
	call roll_back_game_changes
	xor edi, edi
	call find_game_process_id
	cmp eax, dword ptr [rip + pid]
	setne cl
	cmp eax, -2
	setne r14b
	and r14b, cl
	mov eax, r14d
	or al, bl
	test al, 1
	je .Lffd2
	lea rdi, [rip + aTheStepThatFai_7]
	xor eax, eax
	call log_printf
.Lffd2:
	test r14b, r14b
	jne .Lfae4
	test bl, 1
	jne .Lfb0a
	lea rdi, [rip + aLoaderOutOfMem]
	jmp .Lfb4b
.Lfff0:
	mov esi, dword ptr [rbp - 1392]
	lea rdi, [rip + aMenuMemoryIsNo]
	xor eax, eax
	call notify_and_log
	mov ebx, 14
	jmp .Le363
.L1000e:
	mov dword ptr [rbp - 160], 0
.L10018:
	lea rdi, [rbp - 1392]
	lea rsi, [rbp - 288]
	lea rdx, [rbp - 352]
	call find_menu_text_section
	mov cl, 1
	mov dword ptr [rbp - 72], ecx
	test eax, eax
	je .L10069
	mov rdi, qword ptr [rbp - 288]
	mov rsi, qword ptr [rbp - 352]
	lea rax, [rsi + rdi]
	cmp rax, r12
	ja .L10069
	add rdi, qword ptr [rbp - 56]
	lea rdx, [rbp - 1424]
	call compute_sha256
	mov dword ptr [rbp - 72], 0
.L10069:
	mov rdx, qword ptr [rip + game_image_base]
	mov rdi, qword ptr [rbp - 56]
	mov rsi, r12
	call rebase_menu_code_offsets
	test eax, eax
	je .L100db
	movzx ebx, byte ptr [rip + is_ps5debug_broken]
	call roll_back_game_changes
	xor edi, edi
	call find_game_process_id
	cmp eax, dword ptr [rip + pid]
	setne cl
	cmp eax, -2
	setne r14b
	and r14b, cl
	mov eax, r14d
	or al, bl
	test al, 1
	je .L100bd
	lea rdi, [rip + aTheStepThatFai_8]
	xor eax, eax
	call log_printf
.L100bd:
	test r14b, r14b
	jne .Lfae4
	test bl, 1
	jne .Lfb0a
	lea rdi, [rip + aTheMenuImageDo]
	jmp .Leba5
.L100db:
	vmovdqa ymm0, ymmword ptr [rip + block_ae98e0]
	cmp byte ptr [rbp - 160], 0
	mov qword ptr [rbp - 1392], 0
	mov dword ptr [rbp - 1288], 0
	mov dword ptr [rbp - 136], 0
	vmovdqu ymmword ptr [rbp - 1384], ymm0
	jne .L10184
	lea rdi, [rbp - 136]
	lea rsi, [rbp - 288]
	lea rdx, [rbp - 352]
	lea rcx, [rbp - 368]
	vzeroupper
	call next_readonly_menu_section
	test eax, eax
	je .L10184
	lea r15, [rbp - 352]
	lea r14, [rbp - 368]
.L10149:
	mov rsi, qword ptr [rbp - 352]
	add rsi, qword ptr [rbp - 56]
	mov rdx, qword ptr [rbp - 368]
	lea rdi, [rbp - 1392]
	call update_sha256
	lea rdi, [rbp - 136]
	lea rsi, [rbp - 288]
	mov rdx, r15
	mov rcx, r14
	call next_readonly_menu_section
	test eax, eax
	jne .L10149
.L10184:
	lea rsi, [rip + data_368a900]
	lea rdi, [rbp - 1392]
	vzeroupper
	call finish_sha256
	mov edi, dword ptr [rip + pid]
	mov rsi, qword ptr [rbp - 64]
	mov rdx, qword ptr [rbp - 56]
	mov ecx, ebx
	call write_game_memory
	test eax, eax
	je .L10218
	mov rdi, qword ptr [rbp - 56]
	call qword ptr [rip + free_ptr]
	movzx ebx, byte ptr [rip + is_ps5debug_broken]
	call roll_back_game_changes
	xor edi, edi
	call find_game_process_id
	cmp eax, dword ptr [rip + pid]
	setne cl
	cmp eax, -2
	setne r14b
	and r14b, cl
	mov eax, r14d
	or al, bl
	test al, 1
	je .L101fa
	lea rdi, [rip + aTheStepThatFai_9]
	xor eax, eax
	call log_printf
.L101fa:
	test r14b, r14b
	jne .Lfae4
	test bl, 1
	jne .Lfb0a
	lea rdi, [rip + aWritingTheMenu]
	jmp .Lfb11
.L10218:
	mov edi, dword ptr [rip + pid]
	mov rsi, qword ptr [rbp - 152]
	lea rdx, [rip + startup_data_aeffe0]
	mov ecx, 65536
	call write_game_memory
	lea rdi, [rbp - 1392]
	mov edx, 544
	xor esi, esi
	call qword ptr [rip + memset_ptr]
	mov rcx, qword ptr [rbp - 384]
	movabs rax, 3624357859683418690
	mov rdx, qword ptr [rbp - 416]
	mov esi, dword ptr [rbp - 72]
	vmovups ymm0, ymmword ptr [rbp - 528]
	mov dword ptr [rip + menu_control_header], 1414743380
	xor rcx, rax
	mov rax, qword ptr [rip + game_image_base]
	mov edi, esi
	mov qword ptr [rbp - 1392], rcx
	xor dil, 1
	lea rcx, [rax + 4194304]
	mov qword ptr [rbp - 1376], rcx
	mov qword ptr [rbp - 1368], rdx
	movzx ecx, byte ptr [rbp - 112]
	movzx edx, byte ptr [rbp - 96]
	lea ecx, [rcx + 2*rdx]
	movzx edx, dil
	lea ecx, [rcx + 4*rdx]
	mov dword ptr [rip + startup_data_368a924], ecx
	vmovups ymmword ptr [rip + data_368a928], ymm0
	test sil, sil
	jne .L102d8
	vmovups ymm0, ymmword ptr [rbp - 1424]
	vmovups ymmword ptr [rip + startup_block_368a958], ymm0
.L102d8:
	vmovups xmm0, xmmword ptr [rbp - 584]
	mov r15, qword ptr [rbp - 64]
	add rax, 28654384
	mov rdx, qword ptr [rip + hud_movie_object]
	mov edi, dword ptr [rip + pid]
	mov byte ptr [rip + byte_368a988], 1
	vmovups xmmword ptr [rip + startup_block_368a948], xmm0
	vmovups ymm0, ymmword ptr [rip + menu_control_header]
	vmovups ymm2, ymmword ptr [rip + startup_data_368a960]
	vmovups ymm1, ymmword ptr [rip + menu_control_header_copy]
	mov rcx, qword ptr [rip + startup_long_368a980]
	mov qword ptr [rbp - 912], rcx
	mov ecx, 8
	vmovups ymmword ptr [rbp - 1008], ymm0
	vmovups ymmword ptr [rbp - 944], ymm2
	vmovups ymmword ptr [rbp - 976], ymm1
	mov qword ptr [rbp - 1360], r15
	mov qword ptr [rbp - 1352], r12
	mov qword ptr [rbp - 1344], r13
	mov qword ptr [rbp - 1336], rax
	mov rax, qword ptr [rbp - 152]
	movabs r12, 627065225216
	mov qword ptr [rbp - 1136], rdx
	lea rdx, [rbp - 288]
	lea rsi, [r12 + 2048]
	mov qword ptr [rbp - 432], rsi
	mov qword ptr [rbp - 288], rax
	vzeroupper
	call write_game_memory
	mov edi, dword ptr [rip + pid]
	lea rdx, [rbp - 1392]
	mov rsi, r12
	mov ecx, 544
	mov dword ptr [rbp - 72], eax
	call write_game_memory
	mov edi, dword ptr [rip + pid]
	lea rsi, [r15 + 2943984]
	lea rdx, [rbp - 288]
	mov ecx, 8
	mov dword ptr [rbp - 104], eax
	mov qword ptr [rbp - 288], r13
	call write_game_memory
	mov edi, dword ptr [rip + pid]
	lea rsi, [r15 + 2943176]
	lea rdx, [rbp - 288]
	mov ecx, 8
	mov dword ptr [rbp - 144], eax
	mov qword ptr [rbp - 288], r12
	call write_game_memory
	mov dword ptr [rbp - 96], eax
	mov rax, qword ptr [rip + game_image_base]
	mov edi, dword ptr [rip + pid]
	mov ecx, 28654384
	lea rsi, [r15 + 2943952]
	lea rdx, [rbp - 288]
	add rax, rcx
	mov ecx, 8
	mov qword ptr [rbp - 288], rax
	call write_game_memory
	mov dword ptr [rbp - 112], eax
	mov rax, qword ptr [rbp - 408]
	mov edi, dword ptr [rip + pid]
	lea rsi, [r15 + 2943992]
	lea rdx, [rbp - 288]
	mov ecx, 8
	mov qword ptr [rbp - 288], rax
	call write_game_memory
	mov r14d, eax
	mov rax, qword ptr [rbp - 320]
	mov edi, dword ptr [rip + pid]
	lea rsi, [r15 + 2944000]
	lea rdx, [rbp - 288]
	mov ecx, 8
	mov qword ptr [rbp - 288], rax
	call write_game_memory
	mov dword ptr [rbp - 384], eax
	mov rax, qword ptr [rbp - 424]
	mov edi, dword ptr [rip + pid]
	lea rsi, [r15 + 2944008]
	lea rdx, [rbp - 288]
	mov ecx, 8
	mov qword ptr [rbp - 288], rax
	call write_game_memory
	mov edi, dword ptr [rip + pid]
	lea rsi, [r15 + 2944016]
	lea rdx, [rbp - 496]
	mov ecx, 56
	mov dword ptr [rbp - 416], eax
	call write_game_memory
	mov edi, dword ptr [rip + pid]
	lea rsi, [r12 + 2096]
	lea rdx, [rbp - 288]
	mov ecx, 8
	mov r15d, eax
	mov qword ptr [rbp - 288], 0
	mov qword ptr [rbp - 400], rsi
	call write_game_memory
	mov edi, dword ptr [rip + pid]
	lea rsi, [r12 + 2100]
	lea rdx, [rbp - 172]
	mov ecx, 4
	mov dword ptr [rbp - 184], eax
	mov qword ptr [rbp - 376], rsi
	call write_game_memory
	mov ecx, dword ptr [rbp - 104]
	mov edx, dword ptr [rbp - 96]
	or r14d, dword ptr [rbp - 112]
	or r15d, dword ptr [rbp - 416]
	or ecx, dword ptr [rbp - 72]
	or edx, dword ptr [rbp - 144]
	or r15d, dword ptr [rbp - 184]
	or r14d, dword ptr [rbp - 384]
	or edx, ecx
	or r14d, edx
	or r15d, eax
	or r15d, r14d
	cmp byte ptr [rip + is_game_code_locked], 1
	jne .L105dd
	mov rcx, qword ptr [rbp - 80]
	mov edi, dword ptr [rip + pid]
	lea rdx, [rbp - 288]
	lea rax, [rcx + 512]
	mov qword ptr [rbp - 288], rcx
	mov ecx, 8
	mov qword ptr [rip + next_hook_entry_address], rax
	movabs rax, 627065225216
	lea rsi, [rax + 2136]
	call write_game_memory
	or r15d, eax
.L105dd:
	mov rcx, qword ptr [rbp - 56]
	movabs rax, 627065225216
	vmovdqu ymm0, ymmword ptr [rbp - 496]
	vmovups ymm1, ymmword ptr [rbp - 472]
	mov rsi, qword ptr [rbp - 408]
	mov rdx, qword ptr [rbp - 320]
	mov edi, 4
	mov qword ptr [rcx + 2943984], r13
	mov qword ptr [rcx + 2943176], rax
	mov eax, 28654384
	add rax, qword ptr [rip + game_image_base]
	mov qword ptr [rcx + 2943952], rax
	mov rax, qword ptr [rbp - 424]
	mov qword ptr [rcx + 2943992], rsi
	lea rsi, [rbp - 288]
	mov qword ptr [rcx + 2944000], rdx
	mov qword ptr [rcx + 2944008], rax
	vmovdqu ymmword ptr [rcx + 2944016], ymm0
	vmovups ymmword ptr [rcx + 2944040], ymm1
	vzeroupper
	call qword ptr [rip + clock_gettime_ptr]
	mov rax, qword ptr [rbp - 288]
	movabs rdx, 4835703278458516699
	mov qword ptr [rbp - 104], rax
	mulx rax, rax, qword ptr [rbp - 280]
	mov qword ptr [rbp - 72], rax
	test r15d, r15d
	jne .L1070a
	test ebx, ebx
	je .L1070a
	xor r14d, r14d
	mov r12d, ebx
.L1069c:
	mov rax, qword ptr [rbp - 64]
	mov edi, dword ptr [rip + pid]
	cmp r12d, 65536
	mov r15d, 65536
	mov r14d, r14d
	lea rdx, [rip + menu_write_verify_buffer]
	cmovb r15d, r12d
	mov ecx, r15d
	lea rsi, [rax + r14]
	call read_game_memory
	test eax, eax
	jne .L10964
	mov rax, qword ptr [rbp - 56]
	mov edx, r15d
	lea rdi, [rip + menu_write_verify_buffer]
	lea rsi, [rax + r14]
	call qword ptr [rip + memcmp_ptr]
	test eax, eax
	jne .L10964
	add r14d, 65536
	add r12d, 4294901760
	cmp r14d, ebx
	jb .L1069c
	jmp .L10713
.L1070a:
	test r15d, r15d
	jne .L10983
.L10713:
	mov edi, dword ptr [rip + pid]
	lea rdx, [rip + menu_write_verify_buffer]
	movabs rsi, 627065225216
	mov ecx, 544
	call read_game_memory
	test eax, eax
	jne .L10977
	lea rdi, [rip + menu_write_verify_buffer]
	lea rsi, [rbp - 1392]
	mov edx, 544
	call qword ptr [rip + memcmp_ptr]
	test eax, eax
	jne .L10977
	mov edi, dword ptr [rip + pid]
	mov rsi, qword ptr [rbp - 432]
	lea rdx, [rbp - 288]
	mov ecx, 8
	mov qword ptr [rbp - 288], 0
	call read_game_memory
	mov rax, qword ptr [rbp - 152]
	cmp qword ptr [rbp - 288], rax
	jne .L10977
	mov r14, qword ptr [rbp - 72]
	mov rdi, qword ptr [rbp - 56]
	shr r14, 18
	call qword ptr [rip + free_ptr]
	lea rsi, [rbp - 288]
	mov edi, 4
	call qword ptr [rip + clock_gettime_ptr]
	movabs rdx, 4835703278458516699
	mov eax, dword ptr [rbp - 288]
	lea rdi, [rip + aImageAndContro]
	mov esi, ebx
	mulx rdx, rdx, qword ptr [rbp - 280]
	sub eax, dword ptr [rbp - 104]
	imul eax, eax, 1000
	shr rdx, 18
	sub edx, r14d
	add edx, eax
	xor eax, eax
	call log_printf
	mov rdi, qword ptr [rbp - 152]
	call set_up_menu_data_boxes
	test eax, eax
	je .L10818
	inc dword ptr [rbp - 44]
	lea rdi, [rip + aWarnHelperBoxN]
	call log_line
.L10818:
	mov edi, dword ptr [rip + pid]
	movabs r14, 627065225216
	lea rbx, [rip + vipatch_config_mask]
	mov ecx, 4
	lea rsi, [r14 + 2112]
	mov rdx, rbx
	call write_game_memory
	mov edi, dword ptr [rip + pid]
	lea rsi, [r14 + 2124]
	mov rdx, rbx
	mov ecx, 4
	call write_game_memory
	cmp byte ptr [rip + is_game_code_locked], 0
	jne .L1086b
	call mark_vipatches_applying
.L1086b:
	mov esi, 176072576
	add rsi, qword ptr [rip + game_image_base]
	mov edi, dword ptr [rip + pid]
	lea rdx, [rbp - 288]
	mov ecx, 8
	mov qword ptr [rbp - 288], 0
	call read_game_memory
	cmp qword ptr [rbp - 288], r13
	jne .L109e8
	cmp qword ptr [rip + rollback_pending_value], 0
	je .L108c7
	lea rdi, [rip + aDataLeonidaCon_2]
	call increment_counter_file
	mov qword ptr [rip + is_game_modified], 1
.L108c7:
	mov rax, qword ptr [rbp - 64]
	mov rdi, qword ptr [rip + game_image_base]
	mov ebx, 176072576
	mov rsi, r13
	add rdi, rbx
	lea rdx, [rax + 718890]
	call write_hook_slot
	test eax, eax
	je .L10a43
	movzx ebx, byte ptr [rip + is_ps5debug_broken]
	call roll_back_game_changes
	xor edi, edi
	call find_game_process_id
	cmp eax, dword ptr [rip + pid]
	setne cl
	cmp eax, -2
	setne r14b
	and r14b, cl
	mov eax, r14d
	or al, bl
	test al, 1
	je .L1092e
	lea rdi, [rip + aTheStepThatFai_10]
	xor eax, eax
	call log_printf
.L1092e:
	test r14b, r14b
	jne .Lfae4
	test bl, 1
	jne .Lfb0a
	lea rdi, [rip + aCouldNotInstal]
.L10947:
	xor eax, eax
	call notify_and_log
	lea rdi, [rip + aExitDLogDataLe]
	mov ebx, 16
	mov esi, 16
	jmp .Lfb29
.L10964:
	lea rdi, [rip + aImageDiffersIn]
	mov esi, r14d
	xor eax, eax
	call log_printf
	jmp .L10983
.L10977:
	lea rdi, [rip + aControlBlockDi]
	call log_line
.L10983:
	mov rdi, qword ptr [rbp - 56]
	call qword ptr [rip + free_ptr]
	movzx ebx, byte ptr [rip + is_ps5debug_broken]
	call roll_back_game_changes
	xor edi, edi
	call find_game_process_id
	cmp eax, dword ptr [rip + pid]
	setne cl
	cmp eax, -2
	setne r14b
	and r14b, cl
	mov eax, r14d
	or al, bl
	test al, 1
	je .L109ca
	lea rdi, [rip + aTheStepThatFai_11]
	xor eax, eax
	call log_printf
.L109ca:
	test r14b, r14b
	jne .Lfae4
	test bl, 1
	jne .Lfb0a
	lea rdi, [rip + aTheMenuDidNotR]
	jmp .Lfb11
.L109e8:
	movzx ebx, byte ptr [rip + is_ps5debug_broken]
	call roll_back_game_changes
	xor edi, edi
	call find_game_process_id
	cmp eax, dword ptr [rip + pid]
	setne cl
	cmp eax, -2
	setne r14b
	and r14b, cl
	mov eax, r14d
	or al, bl
	test al, 1
	je .L10a25
	lea rdi, [rip + aTheStepThatFai_12]
	xor eax, eax
	call log_printf
.L10a25:
	test r14b, r14b
	jne .Lfae4
	test bl, 1
	jne .Lfb0a
	lea rdi, [rip + aAnotherModChan]
	jmp .Le735
.L10a43:
	add rbx, qword ptr [rip + game_image_base]
	lea rdx, [rip + aPadHook]
	mov rsi, r13
	mov rdi, rbx
	call record_hook_entry
	cmp byte ptr [rbp - 120], 0
	je .L10b5f
	mov rax, qword ptr [rbp - 64]
	mov edi, dword ptr [rip + pid]
	lea rdx, [rbp - 288]
	mov ecx, 8
	lea rsi, [rax + 2943944]
	mov eax, 151981072
	add rax, qword ptr [rip + game_image_base]
	mov qword ptr [rbp - 288], rax
	call write_game_memory
	test eax, eax
	jne .L10b4e
	mov esi, 176027040
	add rsi, qword ptr [rip + game_image_base]
	mov edi, dword ptr [rip + pid]
	lea rdx, [rbp - 288]
	mov ecx, 8
	mov qword ptr [rbp - 288], 0
	call read_game_memory
	mov rdi, qword ptr [rip + game_image_base]
	mov rsi, qword ptr [rbp - 288]
	lea rax, [rdi + 151981072]
	cmp rsi, rax
	jne .L10b4e
	mov rax, qword ptr [rbp - 64]
	add rdi, 176027040
	lea rdx, [rax + 713290]
	call write_hook_slot
	test eax, eax
	je .L10ee2
	mov rax, qword ptr [rip + game_image_base]
	mov edi, dword ptr [rip + pid]
	lea rdx, [rbp - 288]
	mov ecx, 8
	lea rsi, [rax + 176027040]
	add rax, 151981072
	mov qword ptr [rbp - 288], rax
	call write_game_memory
	dec dword ptr [rip + installed_hook_count]
	inc dword ptr [rbp - 44]
	lea rdi, [rip + aBlurHookFailed]
	jmp .L10b58
.L10b4e:
	inc dword ptr [rbp - 44]
	lea rdi, [rip + aImagecreatorCh]
.L10b58:
	xor eax, eax
	call log_printf
.L10b5f:
	mov esi, 174895088
	add rsi, qword ptr [rip + game_image_base]
	mov edi, dword ptr [rip + pid]
	lea rdx, [rbp - 288]
	mov ecx, 8
	mov qword ptr [rbp - 288], 0
	mov qword ptr [rbp - 120], rdx
	call read_game_memory
	mov rdi, qword ptr [rip + game_image_base]
	mov rsi, qword ptr [rbp - 288]
	lea rax, [rdi + 28654384]
	cmp rsi, rax
	jne .L10c25
	mov rax, qword ptr [rbp - 64]
	add rdi, 174895088
	lea rdx, [rax + 718362]
	call write_hook_slot
	test eax, eax
	je .L10c9f
	movzx ebx, byte ptr [rip + is_ps5debug_broken]
	call roll_back_game_changes
	xor edi, edi
	call find_game_process_id
	cmp eax, dword ptr [rip + pid]
	setne cl
	cmp eax, -2
	setne r14b
	and r14b, cl
	mov eax, r14d
	or al, bl
	test al, 1
	je .L10c07
	lea rdi, [rip + aTheStepThatFai_13]
	xor eax, eax
	call log_printf
.L10c07:
	test r14b, r14b
	jne .Lfae4
	test bl, 1
	jne .Lfb0a
	lea rdi, [rip + aCouldNotInstal_0]
	jmp .L10947
.L10c25:
	movzx ebx, byte ptr [rip + is_ps5debug_broken]
	call roll_back_game_changes
	xor edi, edi
	call find_game_process_id
	cmp eax, dword ptr [rip + pid]
	setne cl
	cmp eax, -2
	setne r14b
	and r14b, cl
	mov eax, r14d
	or al, bl
	test al, 1
	je .L10c6e
	mov esi, 174895088
	add rsi, qword ptr [rip + game_image_base]
	lea rdi, [rip + aTheStepThatFai_14]
	xor eax, eax
	call log_printf
.L10c6e:
	test r14b, r14b
	jne .Lfae4
	test bl, 1
	jne .Lfb0a
	mov esi, 174895088
	add rsi, qword ptr [rip + game_image_base]
	lea rdi, [rip + aAnotherModChan_0]
	xor eax, eax
	call notify_and_log
	jmp .Le57a
.L10c9f:
	mov rsi, qword ptr [rip + game_image_base]
	lea rdx, [rip + aAcqHook]
	lea rdi, [rsi + 174895088]
	add rsi, 28654384
	call record_hook_entry
	mov rcx, qword ptr [rbp - 80]
	cmp qword ptr [rbp - 88], 0
	lea rax, [rcx + 256]
	lea rcx, [rcx + 16384]
	mov qword ptr [rip + hook_trampoline_address], rax
	mov qword ptr [rip + long_369a9b8], rcx
	je .L10f08
	mov edi, dword ptr [rip + pid]
	mov rsi, qword ptr [rbp - 88]
	lea rdx, [rbp - 136]
	mov ecx, 5
	mov byte ptr [rbp - 132], 0
	mov dword ptr [rbp - 136], 0
	call read_game_memory
	movabs rax, 6845471434560896855
	movsxd r14, dword ptr [rbp - 135]
	mov qword ptr [rbp - 347], 0
	mov byte ptr [rbp - 280], -23
	mov qword ptr [rbp - 352], 0
	mov qword ptr [rbp - 288], rax
	mov rax, qword ptr [rip + game_image_base]
	mov ecx, eax
	sub ecx, dword ptr [rbp - 80]
	add ecx, 4198467
	cmp byte ptr [rbp - 136], -24
	mov dword ptr [rbp - 279], ecx
	jne .L10ed6
	mov rcx, qword ptr [rbp - 88]
	add rax, 4198480
	lea rcx, [rcx + r14 + 5]
	cmp rcx, rax
	jne .L10ed6
	mov edi, dword ptr [rip + pid]
	mov rsi, qword ptr [rbp - 80]
	lea rdx, [rbp - 288]
	mov ecx, 13
	call write_game_memory
	test eax, eax
	jne .L10f11
	mov rax, qword ptr [rbp - 80]
	mov edi, dword ptr [rip + pid]
	lea rdx, [rbp - 368]
	mov ecx, 8
	lea r15, [rax + 64]
	mov rax, qword ptr [rbp - 64]
	mov rsi, r15
	lea rbx, [rax + 28606]
	mov qword ptr [rbp - 368], rbx
	call write_game_memory
	test eax, eax
	jne .L10f11
	mov edi, dword ptr [rip + pid]
	mov rsi, qword ptr [rbp - 80]
	lea rdx, [rbp - 352]
	mov ecx, 13
	call read_game_memory
	test eax, eax
	jne .L10f11
	mov rax, qword ptr [rbp - 352]
	mov rcx, qword ptr [rbp - 347]
	xor rax, qword ptr [rbp - 288]
	xor rcx, qword ptr [rbp - 283]
	or rcx, rax
	jne .L10f11
	mov edi, dword ptr [rip + pid]
	lea rdx, [rbp - 368]
	mov rsi, r15
	mov ecx, 8
	mov qword ptr [rbp - 368], 0
	call read_game_memory
	cmp qword ptr [rbp - 368], rbx
	jne .L10f11
	mov rbx, qword ptr [rbp - 88]
	mov rsi, qword ptr [rbp - 80]
	lea rdi, [rip + aScriptHookTram]
	mov ecx, r14d
	mov byte ptr [rbp - 368], -24
	mov dword ptr [rbp - 96], 0
	lea rax, [rbx + 5]
	mov r8d, esi
	mov rdx, rbx
	sub r8d, eax
	xor eax, eax
	mov dword ptr [rbp - 367], r8d
	call log_printf
	lea rsi, [rbp - 136]
	lea rdx, [rbp - 368]
	mov rdi, rbx
	mov ecx, 5
	call patch_game_code
	test eax, eax
	je .L10f2b
	inc dword ptr [rbp - 44]
	mov rsi, qword ptr [rbp - 88]
	lea rdi, [rip + aActionsDisable]
	xor eax, eax
	call log_printf
	jmp .L10f64
.L10ed6:
	inc dword ptr [rbp - 44]
	lea rdi, [rip + aActionsDisable_0]
	jmp .L10f1b
.L10ee2:
	mov rsi, qword ptr [rip + game_image_base]
	lea rdx, [rip + aImgHook]
	lea rdi, [rsi + 176027040]
	add rsi, 151981072
	call record_hook_entry
	jmp .L10b5f
.L10f08:
	mov dword ptr [rbp - 96], 0
	jmp .L10f64
.L10f11:
	inc dword ptr [rbp - 44]
	lea rdi, [rip + aActionsDisable_1]
.L10f1b:
	xor eax, eax
	mov dword ptr [rbp - 96], 0
	call log_printf
	jmp .L10f64
.L10f2b:
	mov rax, qword ptr [rbp - 192]
	mov rsi, qword ptr [rbp - 88]
	mov rdx, qword ptr [rbp - 80]
	lea rcx, [rip + aChained]
	lea rdi, [rip + aScriptHookAt0x]
	cmp byte ptr [rax], 0
	lea rax, [rip + byte_a816a4]
	cmove rcx, rax
	xor eax, eax
	call log_printf
	mov dword ptr [rbp - 96], 1
.L10f64:
	cmp byte ptr [rip + is_game_code_locked], 1
	jne .L10f9c
	mov rdi, qword ptr [rbp - 80]
	mov rsi, qword ptr [rbp - 64]
	call hook_script_interpreter
	test rax, rax
	je .L11097
	inc dword ptr [rbp - 44]
	mov rsi, rax
	lea rdi, [rip + aOptionsWillDoN_0]
	xor eax, eax
	call log_printf
	jmp .L110aa
.L10f9c:
	cmp dword ptr [rbp - 96], 0
	mov edi, dword ptr [rip + pid]
	sete al
	or al, byte ptr [rbp - 128]
	test al, 1
	jne .L110c9
	movabs rbx, 627065225216
	lea rdx, [rbp - 288]
	mov ecx, 8
	mov qword ptr [rbp - 288], 0
	lea rsi, [rbx + 3648]
	call write_game_memory
	mov edi, dword ptr [rip + pid]
	lea rsi, [rbx + 3656]
	lea rdx, [rbp - 288]
	mov ecx, 8
	mov qword ptr [rbp - 288], 0
	call write_game_memory
	mov esi, 154580992
	add rsi, qword ptr [rip + game_image_base]
	lea rdi, [rip + aWalkUnderwater]
	lea rdx, [rip + startup_data_afffe0]
	mov ecx, 76
	call choose_hook_location
	test rax, rax
	je .L111d7
	mov r14, rax
	mov rax, qword ptr [rip + game_image_base]
	mov byte ptr [rbp - 288], -23
	lea rsi, [rip + startup_data_a9eb21]
	lea rdx, [rbp - 288]
	mov ecx, r14d
	sub ecx, eax
	lea rdi, [rax + 20149584]
	add ecx, 4274817707
	mov dword ptr [rbp - 287], ecx
	mov ecx, 5
	call patch_game_code
	test eax, eax
	setns cl
	cmp eax, 2
	setne dl
	test cl, dl
	jne .L11123
	lea rdi, [rip + aWalkUnderwater_0]
	jmp .L111bb
.L11097:
	lea rdi, [rip + aScriptHookInTh]
	call log_line
	mov dword ptr [rbp - 96], 1
.L110aa:
	mov rdi, qword ptr [rbp - 64]
	call install_data_hooks
	call publish_display_mode
	lea rdi, [rip + aTheGameSCodeIs]
	call log_line
	jmp .L11964
.L110c9:
	movabs rbx, 627065225216
	lea rdx, [rbp - 288]
	mov ecx, 8
	mov qword ptr [rbp - 288], 0
	lea rsi, [rbx + 3672]
	call write_game_memory
	mov edi, dword ptr [rip + pid]
	lea rsi, [rbx + 3680]
	lea rdx, [rbp - 324]
	mov ecx, 4
	mov dword ptr [rbp - 324], 0
	call write_game_memory
	jmp .L11481
.L11123:
	lea rdi, [rip + aWalkUnderwater_1]
	mov rsi, r14
	xor eax, eax
	call log_printf
	mov esi, 154581088
	add rsi, qword ptr [rip + game_image_base]
	lea rdi, [rip + aWalkUnderwater_2]
	lea rdx, [rip + startup_data_b00030]
	mov ecx, 42
	call choose_hook_location
	test rax, rax
	je .L111d7
	mov rcx, qword ptr [rip + game_image_base]
	mov r14, rax
	mov eax, 2415919104
	mov byte ptr [rbp - 288], -23
	lea rsi, [rip + startup_data_a877f8]
	mov edx, r14d
	add edx, eax
	sub edx, ecx
	lea rdi, [rcx + 20177995]
	mov ecx, 5
	add edx, 1858870192
	mov dword ptr [rbp - 287], edx
	lea rdx, [rbp - 288]
	call patch_game_code
	test eax, eax
	setns cl
	cmp eax, 2
	setne dl
	test cl, dl
	jne .L111c6
	lea rdi, [rip + aWalkUnderwater_3]
.L111bb:
	mov esi, eax
	xor eax, eax
	call log_printf
	jmp .L111d7
.L111c6:
	lea rdi, [rip + aWalkUnderwater_4]
	mov rsi, r14
	xor eax, eax
	call log_printf
.L111d7:
	mov edi, dword ptr [rip + pid]
	lea rsi, [rbx + 3672]
	lea rdx, [rbp - 288]
	mov ecx, 8
	mov qword ptr [rbp - 288], 0
	call write_game_memory
	mov edi, dword ptr [rip + pid]
	lea rsi, [rbx + 3680]
	lea rdx, [rbp - 324]
	mov ecx, 4
	mov dword ptr [rbp - 324], 0
	mov qword ptr [rbp - 112], rsi
	call write_game_memory
	xor r12d, r12d
	mov qword ptr [rbp - 88], 0
	mov dword ptr [rbp - 192], 0
	jmp .L1125a
.L11243:
	inc dword ptr [rbp - 192]
.L11249:
	add r12, 64
	cmp r12, 1536
	je .L11415
.L1125a:
	lea rax, [rip + startup_pointer_a33bc0]
	lea rsi, [rip + s2]
	mov rdi, qword ptr [r12 + rax]
	mov r14, qword ptr [r12 + rax + 16]
	mov qword ptr [rbp - 56], rdi
	vzeroupper
	call qword ptr [rip + strcmp_ptr]
	cmp r12, 192
	jne .L112d0
	test eax, eax
	jne .L112d0
	vmovdqu ymm0, ymmword ptr [r14]
	vmovups ymm1, ymmword ptr [r14 + 32]
	vmovups ymm2, ymmword ptr [r14 + 63]
	mov eax, dword ptr [rip + game_image_base]
	mov ecx, 235781296
	lea r14, [rbp - 288]
	add eax, ecx
	vmovups ymmword ptr [rbp - 256], ymm1
	vmovdqu ymmword ptr [rbp - 288], ymm0
	vmovups ymmword ptr [rbp - 225], ymm2
	mov dword ptr [rbp - 278], eax
	jmp .L112d5
.L112d0:
	test r12, r12
	je .L112ea
.L112d5:
	lea rax, [rip + startup_pointer_a33bc0]
	mov rbx, qword ptr [r12 + rax + 8]
	cmp rbx, qword ptr [r12 + rax - 56]
	jne .L112f6
	jmp .L1131f
.L112ea:
	lea rax, [rip + startup_pointer_a33bc0]
	mov rbx, qword ptr [r12 + rax + 8]
.L112f6:
	mov rsi, qword ptr [rip + game_image_base]
	lea rax, [rip + startup_pointer_a33bc0]
	mov rdi, qword ptr [rbp - 56]
	mov rdx, r14
	mov ecx, dword ptr [r12 + rax + 24]
	add rsi, rbx
	vzeroupper
	call choose_hook_location
	mov qword ptr [rbp - 88], rax
.L1131f:
	cmp qword ptr [rbp - 88], 0
	je .L11249
	lea rax, [rip + startup_pointer_a33bc0]
	mov r13, qword ptr [rip + game_image_base]
	xor r14d, r14d
	cmp r12, 640
	lea rdi, [rbp - 352]
	mov rcx, qword ptr [r12 + rax + 32]
	mov rdx, qword ptr [r12 + rax + 40]
	mov rsi, qword ptr [r12 + rax + 48]
	mov eax, dword ptr [r12 + rax + 56]
	setne r14b
	movsxd r15, eax
	mov qword ptr [rbp - 72], rdx
	mov qword ptr [rbp - 144], rcx
	add rcx, r13
	mov rdx, r15
	mov qword ptr [rbp - 104], rcx
	vzeroupper
	call qword ptr [rip + memcpy_ptr]
	add r13d, ebx
	mov rax, qword ptr [rbp - 88]
	mov rdi, qword ptr [rbp - 104]
	mov rsi, qword ptr [rbp - 72]
	lea rdx, [rbp - 352]
	mov ecx, r15d
	sub eax, r13d
	add dword ptr [rbp + r14 - 352], eax
	call patch_game_code
	test eax, eax
	setns cl
	cmp eax, 2
	setne dl
	test cl, dl
	jne .L113e1
	mov rdx, qword ptr [rbp - 144]
	add rdx, qword ptr [rip + game_image_base]
	mov rsi, qword ptr [rbp - 56]
	mov ecx, eax
	lea rdi, [rip + aHookSSite0xLxC]
	xor eax, eax
	call log_printf
	jmp .L11249
.L113e1:
	cmp r12, 64
	jne .L11243
	mov edi, dword ptr [rip + pid]
	mov rsi, qword ptr [rbp - 112]
	lea rdx, [rbp - 436]
	mov ecx, 4
	mov dword ptr [rbp - 436], 2147483648
	call write_game_memory
	jmp .L11243
.L11415:
	mov esi, dword ptr [rbp - 192]
	lea rdi, [rip + aMenuCodeHooksD]
	mov edx, 24
	xor eax, eax
	vzeroupper
	call log_printf
	mov edi, 50508187
	add rdi, qword ptr [rip + game_image_base]
	lea rsi, [rip + startup_data_ab35f4]
	lea rdx, [rip + startup_data_a834da]
	mov ecx, 2
	call patch_game_code
	cmp eax, 3
	jae .L1146c
	mov eax, eax
	lea rcx, [rip + startup_data_b07220]
	movsxd rsi, dword ptr [rcx + 4*rax]
	add rsi, rcx
	jmp .L11473
.L1146c:
	lea rsi, [rip + aWriteFailed]
.L11473:
	lea rdi, [rip + aVehicleGlassAt]
	xor eax, eax
	call log_printf
.L11481:
	test byte ptr [rbp - 128], 2
	jne .L116ac
	mov esi, 242999840
	add rsi, qword ptr [rip + game_image_base]
	mov edi, dword ptr [rip + pid]
	lea rdx, [rbp - 136]
	mov ecx, 4
	mov dword ptr [rbp - 136], 0
	mov dword ptr [rbp - 300], 0
	call read_game_memory
	mov dword ptr [rbp - 56], 1
	test eax, eax
	jne .L114fa
	mov esi, 235433728
	add rsi, qword ptr [rip + game_image_base]
	mov edi, dword ptr [rip + pid]
	lea rdx, [rbp - 300]
	mov ecx, 4
	call read_game_memory
	xor ecx, ecx
	test eax, eax
	setne cl
	mov dword ptr [rbp - 56], ecx
.L114fa:
	xor r13d, r13d
	mov dword ptr [rbp - 104], 0
	mov dword ptr [rbp - 144], 0
	jmp .L11535
.L11510:
	mov dword ptr [rbp + 4*r13 - 368], 4294967295
	mov dword ptr [rbp - 56], 1
.L11523:
	add qword ptr [rbp - 120], 8
	inc r13
	cmp r13, 4
	je .L116bf
.L11535:
	mov r14, r13
	lea rax, [rip + startup_pointer_a341c0]
	mov rsi, qword ptr [rip + game_image_base]
	mov edi, dword ptr [rip + pid]
	vpxor xmm0, xmm0, xmm0
	lea rdx, [rbp + 8*r13 - 288]
	shl r14, 5
	vmovdqu xmmword ptr [rbp - 343], xmm0
	vmovdqa xmmword ptr [rbp - 352], xmm0
	mov rcx, qword ptr [r14 + rax]
	mov qword ptr [rbp - 88], rcx
	add rsi, rcx
	mov ecx, dword ptr [r14 + rax + 8]
	mov dword ptr [rbp - 128], ecx
	call read_game_memory
	test eax, eax
	jne .L11510
	mov edx, dword ptr [rbp - 128]
	lea rax, [rip + startup_pointer_a341c0]
	mov r15d, 1
	lea rbx, [rbp - 352]
	add r14, rax
	cmp edx, 2
	movsxd rcx, edx
	cmovge r15d, edx
	xor r12d, r12d
	mov qword ptr [rbp - 72], rcx
.L115b3:
	mov rax, qword ptr [rbp - 120]
	mov rdi, rbx
	lea rsi, [rip + a02x]
	movzx edx, byte ptr [rax + r12]
	xor eax, eax
	call qword ptr [rip + sprintf_ptr]
	inc r12
	add rbx, 3
	cmp r15, r12
	jne .L115b3
	mov r15, qword ptr [r14 + 16]
	mov rdx, qword ptr [rbp - 72]
	lea rdi, [rbp + 8*r13 - 288]
	mov rsi, r15
	call qword ptr [rip + memcmp_ptr]
	test eax, eax
	je .L11645
	movsxd rbx, dword ptr [r14 + 12]
	mov rsi, qword ptr [r14 + 24]
	lea rdi, [rbp + 8*r13 - 288]
	mov rdx, rbx
	call qword ptr [rip + memcmp_ptr]
	mov edx, 2
	test eax, eax
	jne .L11647
	mov eax, dword ptr [rbp - 128]
	lea rdi, [rbp + 8*r13 - 288]
	add r15, rbx
	add rdi, rbx
	mov rsi, r15
	sub eax, ebx
	movsxd rdx, eax
	call qword ptr [rip + memcmp_ptr]
	cmp eax, 1
	mov edx, 2
	sbb edx, 0
	jmp .L11647
.L11645:
	xor edx, edx
.L11647:
	xor eax, eax
	cmp edx, 2
	lea rcx, [rip + aAnotherModSPat]
	lea rsi, [rip + aOurs]
	mov dword ptr [rbp + 4*r13 - 368], edx
	lea rdi, [rip + a60FpsSite0xLxS]
	sete al
	add dword ptr [rbp - 144], eax
	xor eax, eax
	cmp edx, 1
	cmove rcx, rsi
	sete al
	mov rsi, qword ptr [rbp - 88]
	add rsi, qword ptr [rip + game_image_base]
	add dword ptr [rbp - 104], eax
	test edx, edx
	lea rax, [rip + aOriginal]
	lea rdx, [rbp - 352]
	cmove rcx, rax
	xor eax, eax
	call log_printf
	jmp .L11523
.L116ac:
	lea rdi, [rip + aDbgSkipTheFour]
	xor eax, eax
	call log_printf
	jmp .L11873
.L116bf:
	mov esi, dword ptr [rbp - 136]
	test esi, esi
	je .L116d8
	mov eax, esi
	xor edx, edx
	shr eax
	add eax, 1000000
	div esi
	jmp .L116da
.L116d8:
	xor eax, eax
.L116da:
	mov ecx, dword ptr [rbp - 300]
	mov dword ptr [rbp - 352], eax
	mov edx, eax
	lea rdi, [rip + a60FpsGameTarge]
	xor eax, eax
	call log_printf
	cmp dword ptr [rbp - 144], 0
	jne .L1170f
	mov eax, dword ptr [rbp - 300]
	test eax, eax
	je .L1172c
	cmp dword ptr [rbp - 104], 0
	jne .L1172c
.L1170f:
	or byte ptr [rbp - 172], 4
	inc dword ptr [rbp - 44]
	lea rdi, [rip + a60FpsModeOffAn]
	xor eax, eax
	call log_printf
	jmp .L1183b
.L1172c:
	cmp dword ptr [rbp - 56], 0
	jne .L11823
	mov ecx, 4294966295
	add ecx, dword ptr [rbp - 352]
	cmp ecx, 4294966295
	jbe .L11823
	test eax, eax
	jne .L1177c
	mov esi, 235433728
	add rsi, qword ptr [rip + game_image_base]
	mov edi, dword ptr [rip + pid]
	lea rdx, [rbp - 352]
	mov ecx, 4
	call write_game_memory
	test eax, eax
	jne .L1182c
.L1177c:
	lea r15, [rip + startup_pointer_a341d8]
	lea rbx, [rip + a60FpsSite0xLxS_0]
	xor r12d, r12d
.L1178d:
	cmp dword ptr [rbp + 4*r12 - 368], 0
	mov r13b, 1
	jne .L117e5
	mov r14, qword ptr [r15 - 24]
	mov rdi, qword ptr [rip + game_image_base]
	mov rsi, qword ptr [r15 - 8]
	mov rdx, qword ptr [r15]
	mov ecx, dword ptr [r15 - 12]
	add rdi, r14
	call patch_game_code
	add r14, qword ptr [rip + game_image_base]
	test eax, eax
	lea rdx, [rip + aFailed]
	lea rax, [rip + aWritten]
	mov rdi, rbx
	sete r13b
	cmove rdx, rax
	xor eax, eax
	mov rsi, r14
	call log_printf
.L117e5:
	cmp r12, 2
	ja .L117f7
	inc r12
	add r15, 32
	test r13b, r13b
	jne .L1178d
.L117f7:
	test r13b, r13b
	je .L1182c
	or byte ptr [rbp - 172], 2
	mov esi, dword ptr [rbp - 300]
	test esi, esi
	jne .L11813
	mov esi, dword ptr [rbp - 352]
.L11813:
	lea rdi, [rip + a60FpsModeReady]
	xor eax, eax
	call log_printf
	jmp .L1183b
.L11823:
	lea rdi, [rip + a60FpsModeOffSi]
	jmp .L11836
.L1182c:
	inc dword ptr [rbp - 44]
	lea rdi, [rip + a60FpsModeOffAS]
.L11836:
	call log_line
.L1183b:
	call enable_120hz_output
	cmp dword ptr [rip + is_120hz_patch_applied], 0
	je .L11850
	or byte ptr [rbp - 172], 8
.L11850:
	call publish_display_mode
	mov edi, dword ptr [rip + pid]
	mov rsi, qword ptr [rbp - 376]
	lea rdx, [rbp - 172]
	mov ecx, 4
	call write_game_memory
.L11873:
	call publish_model_swap_state
	mov eax, dword ptr [rip + vipatch_config_mask]
	test eax, 2048
	je .L118f4
	mov edi, 11
	mov esi, 1
	call apply_vipatch
	cmp eax, 1
	ja .L118a0
	or byte ptr [rip + startup_data_368a881], 8
.L118a0:
	cmp eax, 1
	jne .L118ac
	or byte ptr [rip + startup_data_368a87d], 8
.L118ac:
	test eax, eax
	lea rcx, [rip + aApplied]
	lea rsi, [rip + aAlreadyThereAn]
	lea rdx, [rip + aWriteFailed_0]
	lea rdi, [rip + aSS_0]
	cmove rsi, rcx
	cmp eax, 2
	lea rax, [rip + aOtherBytesTher]
	cmove rdx, rax
	cmovb rdx, rsi
	lea rsi, [rip + aWeatherFix]
	xor eax, eax
	call log_printf
	mov eax, dword ptr [rip + vipatch_config_mask]
.L118f4:
	test eax, 4096
	je .L11964
	mov edi, 12
	mov esi, 1
	call apply_vipatch
	cmp eax, 1
	ja .L11916
	or byte ptr [rip + startup_data_368a881], 16
.L11916:
	cmp eax, 1
	jne .L11922
	or byte ptr [rip + startup_data_368a87d], 16
.L11922:
	test eax, eax
	lea rcx, [rip + aApplied]
	lea rsi, [rip + aAlreadyThereAn]
	lea rdx, [rip + aWriteFailed_0]
	lea rdi, [rip + aSS_0]
	cmove rsi, rcx
	cmp eax, 2
	lea rax, [rip + aOtherBytesTher]
	cmove rdx, rax
	cmovb rdx, rsi
	lea rsi, [rip + aWeatherFixClas]
	xor eax, eax
	call log_printf
.L11964:
	mov edi, dword ptr [rip + pid]
	movabs rax, 627065225216
	lea rdx, [rip + vipatch_applied_mask]
	mov ecx, 4
	lea rsi, [rax + 2116]
	call write_game_memory
	xor r14d, r14d
	lea rbx, [rbp - 288]
	mov dword ptr [rbp - 288], 0
.L119a0:
	mov edi, 16000
	call qword ptr [rip + usleep_ptr]
	cmp qword ptr [rip + menu_mailbox_address], 0
	je .L119ba
	call serve_emote_requests
.L119ba:
	mov edi, dword ptr [rip + pid]
	mov rsi, qword ptr [rbp - 400]
	mov rdx, rbx
	mov ecx, 4
	call read_game_memory
	mov eax, dword ptr [rbp - 288]
	cmp r14d, 178
	ja .L119ea
	inc r14d
	test eax, eax
	je .L119a0
.L119ea:
	cmp qword ptr [rip + is_game_modified], 0
	je .L11a10
	test eax, eax
	je .L11a10
	lea rdi, [rip + aDataLeonidaCon_2]
	call qword ptr [rip + remove_ptr]
	mov qword ptr [rip + is_game_modified], 0
.L11a10:
	call service_menu_requests
	mov esi, dword ptr [rbp - 288]
	test esi, esi
	je .L11a32
	cmp esi, 1
	je .L11a4d
	cmp esi, 2
	jne .L11a5b
	lea rdi, [rip + aMenuLogWritten]
	jmp .L11a54
.L11a32:
	cmp dword ptr [rbp - 168], 0
	lea rax, [rip + aMenuLogNoAnswe]
	lea rdi, [rip + aMenuLogNotAvai]
	cmove rdi, rax
	jmp .L11a54
.L11a4d:
	lea rdi, [rip + aMenuLogDataLeo]
.L11a54:
	call log_line
	jmp .L11a69
.L11a5b:
	lea rdi, [rip + aMenuLogOpenFai]
	xor eax, eax
	call log_printf
.L11a69:
	mov esi, dword ptr [rbp - 44]
	lea rdi, [rip + aDWarnings]
	xor eax, eax
	call log_printf
	call read_saved_theme_name
	cmp dword ptr [rbp - 96], 0
	lea rax, [rip + aMenuSLoadedBut]
	lea rdi, [rip + aMenuSLoadedOpe]
	lea rdx, [rip + loaded_version_or_theme_name]
	lea rsi, [rbp - 1456]
	cmove rdi, rax
	xor eax, eax
	call notify_and_log
	mov edi, dword ptr [rip + pid]
	movabs rsi, 627065225216
	lea rdx, [rbp - 288]
	mov ecx, 4
	mov dword ptr [rbp - 288], 1
	add rsi, 2108
	call write_game_memory
	test eax, eax
	je .L11aec
	lea rdi, [rip + aMenuReadyFlagW]
	call log_line
.L11aec:
	mov edi, dword ptr [rip + loader_startup_descriptor]
	test edi, edi
	js .L11afc
	call qword ptr [rip + close_ptr]
.L11afc:
	cmp dword ptr [rip + is_direct_memory_access_enabled], 0
	mov dword ptr [rip + loader_startup_descriptor], 4294967295
	mov byte ptr [rip + is_menu_service_allowed], 1
	jne .L11b20
	cmp qword ptr [rip + menu_mailbox_address], 0
	jne .L11b40
.L11b20:
	mov edi, dword ptr [rip + fd]
	call qword ptr [rip + close_ptr]
	cmp qword ptr [rip + menu_mailbox_address], 0
	mov dword ptr [rip + fd], 4294967295
	je .L11b5b
.L11b40:
	lea rdi, [rip + aHelperRunningU]
	call log_line
	cmp qword ptr [rip + menu_mailbox_address], 0
	je .L11b5b
	call start_airplay_receiver
.L11b5b:
	cmp byte ptr [rbp - 160], 0
	mov rax, qword ptr [rbp - 64]
	mov qword ptr [rip + long_369a9d0], rax
	je .L11b85
	lea rdi, [rip + aNoteC2Off]
	call log_line
	mov qword ptr [rbp - 120], 0
	jmp .L11bc5
.L11b85:
	lea rsi, [rbp - 288]
	mov edi, 4
	call qword ptr [rip + clock_gettime_ptr]
	movabs rdx, 4835703278458516699
	imul rax, qword ptr [rbp - 288], 1000
	mulx rcx, rcx, qword ptr [rbp - 280]
	shr rcx, 18
	lea rax, [rax + rcx + 30000]
	mov qword ptr [rbp - 120], rax
.L11bc5:
	xor edi, edi
	call qword ptr [rip + time_ptr]
	lea r14, [rbp - 288]
	xor ecx, ecx
	mov qword ptr [rbp - 88], rax
	mov dword ptr [rbp - 128], 0
	mov qword ptr [rbp - 56], 0
	mov qword ptr [rbp - 160], 0
	mov qword ptr [rbp - 72], 0
	jmp .L11c0b
.L11bfe:
	mov rcx, r15
	cmp r13d, 59
	jg .L12084
.L11c0b:
	mov edi, 4
	mov rsi, r14
	mov r15, rcx
	call qword ptr [rip + clock_gettime_ptr]
	movabs rdx, 4835703278458516699
	imul rax, qword ptr [rbp - 288], 1000
	mov r12d, 16
	mulx rcx, rcx, qword ptr [rbp - 280]
	shr rcx, 18
	add rcx, rax
	mov rax, qword ptr [rip + menu_mailbox_address]
	cmp rcx, qword ptr [rip + next_service_at]
	jb .L11c8b
	test rax, rax
	je .L11c6b
	cmp dword ptr [rip + is_direct_memory_access_enabled], 0
	mov r12d, 33
	jne .L11c94
.L11c6b:
	cmp dword ptr [rip + menu_blackbox_file], 0
	mov ecx, 150
	mov r12d, 250
	jns .L11c84
	mov ecx, 250
.L11c84:
	test rax, rax
	cmovne r12d, ecx
.L11c8b:
	test rax, rax
	je .L11d5a
.L11c94:
	mov edi, 4
	mov rsi, r14
	mov ebx, r12d
	call qword ptr [rip + clock_gettime_ptr]
	movabs rdx, 4835703278458516699
	imul rax, qword ptr [rbp - 288], 1000
	mulx rdi, rdi, qword ptr [rbp - 280]
	shr rdi, 18
	add rdi, rax
	call service_online_requests
	mov rdi, qword ptr [rip + menu_mailbox_address]
	mov r12d, eax
	cmp ebx, eax
	cmovb r12d, ebx
	test rdi, rdi
	je .L11d5a
	add rdi, -63488
	call service_movie_playback
	cmp r12d, eax
	cmovge r12d, eax
	cmp qword ptr [rip + menu_mailbox_address], 0
	je .L11d5a
	cmp dword ptr [rip + has_fast_mailbox], 0
	je .L11d5a
	mov edi, 4
	mov rsi, r14
	call qword ptr [rip + clock_gettime_ptr]
	movabs rdx, 4835703278458516699
	imul rax, qword ptr [rbp - 288], 1000
	mulx rcx, rcx, qword ptr [rbp - 280]
	shr rcx, 18
	add rcx, rax
	mov rax, qword ptr [rip + fast_mailbox_last_time]
	mov edx, eax
	sub edx, ecx
	cmp rax, rcx
	mov ecx, 1
	cmovbe edx, ecx
	cmp r12d, edx
	cmovge r12d, edx
.L11d5a:
	cmp dword ptr [rip + is_online_enabled], 1
	sbb eax, eax
	or eax, dword ptr [rip + online_server_socket]
	mov dword ptr [rbp - 288], eax
	mov dword ptr [rbp - 284], 1
	js .L11d8e
	mov rdi, r14
	mov esi, 1
	mov edx, r12d
	call qword ptr [rip + poll_ptr]
	jmp .L11d9b
.L11d8e:
	imul edi, r12d, 1000
	call qword ptr [rip + usleep_ptr]
.L11d9b:
	xor edi, edi
	call qword ptr [rip + time_ptr]
	mov r13, rax
	sub r13d, dword ptr [rbp - 88]
	mov edi, 4
	mov rsi, r14
	call qword ptr [rip + clock_gettime_ptr]
	movabs rdx, 4835703278458516699
	imul rax, qword ptr [rbp - 288], 1000
	mulx r12, r12, qword ptr [rbp - 280]
	shr r12, 18
	add r12, rax
	mov rdi, r12
	call is_game_closed
	test eax, eax
	jne .L12054
	cmp r13d, 60
	setl al
	cmp dword ptr [rbp - 128], 0
	setne cl
	or cl, al
	jne .L11e12
	lea rdi, [rip + aGameAlive60SAf]
	call log_line
	mov dword ptr [rbp - 128], 1
.L11e12:
	call clear_vipatch_crash_guard
	mov rax, qword ptr [rip + is_game_modified]
	dec rax
	cmp rax, r12
	jae .L11e78
	mov rdi, qword ptr [rbp - 400]
	lea rax, [r12 + 1000]
	mov rsi, r14
	mov edx, 4
	mov dword ptr [rbp - 288], 0
	mov qword ptr [rip + is_game_modified], rax
	call read_menu_memory
	test eax, eax
	jne .L11e78
	cmp dword ptr [rbp - 288], 0
	je .L11e78
	lea rdi, [rip + aDataLeonidaCon_2]
	call qword ptr [rip + remove_ptr]
	mov qword ptr [rip + is_game_modified], 0
.L11e78:
	cmp qword ptr [rip + menu_mailbox_address], 0
	je .L11bfe
	cmp qword ptr [rbp - 120], 0
	je .L11eb1
	cmp r12, qword ptr [rbp - 120]
	jb .L11eb9
	call handle_menu_control_page
	test eax, eax
	lea rcx, [r12 + 60000]
	mov eax, 0
	cmovne rcx, rax
	mov qword ptr [rbp - 120], rcx
	jmp .L11eb9
.L11eb1:
	mov qword ptr [rbp - 120], 0
.L11eb9:
	mov rdi, r12
	call service_fast_mailbox
	cmp r12, qword ptr [rbp - 72]
	jb .L11ed8
	lea rax, [r12 + 132]
	mov qword ptr [rbp - 72], rax
	call save_menu_blackbox
.L11ed8:
	cmp r12, qword ptr [rbp - 56]
	jae .L11f58
	cmp dword ptr [rip + is_direct_memory_access_enabled], 0
	mov rcx, r15
	sete al
	cmp r12, qword ptr [rip + next_service_at]
	setae dl
	test al, dl
	jne .L11c0b
	mov rcx, r15
	cmp r12, qword ptr [rbp - 160]
	jb .L11c0b
	call serve_emote_requests
	mov r13d, eax
	call serve_data_file_pages
	mov ebx, eax
	xor eax, eax
	cmp r12, qword ptr [rip + next_service_at]
	jae .L11f3d
	mov rdi, qword ptr [rip + menu_mailbox_address]
	mov rax, -63488
	add rdi, rax
	call service_web_browser
.L11f3d:
	or ebx, r13d
	lea rcx, [r12 + 16]
	mov qword ptr [rbp - 160], rcx
	or ebx, eax
	mov rcx, r15
	jne .L11f82
	jmp .L11c0b
.L11f58:
	lea rax, [r12 + 250]
	mov qword ptr [rbp - 56], rax
	lea rax, [r12 + 16]
	mov qword ptr [rbp - 160], rax
	call service_menu_requests
	mov ecx, 0
	test eax, eax
	je .L11c0b
.L11f82:
	mov eax, dword ptr [rip + is_direct_memory_access_enabled]
	test r15, r15
	cmove r15, r12
	sub r12, r15
	cmp r12, 10000
	jb .L12010
	test eax, eax
	lea rsi, [rip + aKernel]
	lea rax, [rip + aPs5debug]
	lea rdi, [rip + aHelperGameMemo]
	cmove rsi, rax
	xor eax, eax
	call log_printf
	call stop_online_services
	.byte 0x67,0xe8,0x58,0xd3,0x0d,0x00
	call stop_web_fetch_thread
	call stop_airplay_receiver
	call stop_movie_playback
	call stop_header_picture_thread
	mov edi, dword ptr [rip + fd]
	mov rcx, r15
	mov qword ptr [rip + menu_mailbox_address], 0
	test edi, edi
	js .L11c0b
	call qword ptr [rip + close_ptr]
	mov dword ptr [rip + fd], 4294967295
	mov rcx, r15
	jmp .L11c0b
.L12010:
	mov rcx, r15
	test eax, eax
	jne .L11c0b
	test byte ptr [rip + is_ps5debug_broken], 1
	mov rcx, r15
	je .L11c0b
	call connect_ps5debug
	mov rcx, r15
	test eax, eax
	je .L11c0b
	lea rdi, [rip + aHelperPs5debug]
	mov esi, r12d
	xor eax, eax
	call log_printf
	mov rcx, r15
	jmp .L11c0b
.L12054:
	cmp r13d, 60
	jl .L12073
	mov eax, r13d
	mov esi, 2290649225
	lea rdi, [rip + aHelperGameClos]
	imul rsi, rax
	shr rsi, 37
	jmp .L1207d
.L12073:
	lea rdi, [rip + aGameGoneDSAfte]
	mov esi, r13d
.L1207d:
	xor eax, eax
	call log_printf
.L12084:
	.byte 0x67,0xe8,0x96,0xd2,0x0d,0x00
	call stop_web_fetch_thread
	.byte 0x67,0xe8,0x9b,0x08,0x0d,0x00
	call stop_airplay_receiver
	call stop_movie_playback
	call stop_header_picture_thread
	call stop_online_services
	mov rdi, qword ptr [rip + stream]
	test rdi, rdi
	je .L120bb
	call qword ptr [rip + fclose_ptr]
.L120bb:
	mov rax, qword ptr [rip + vipatch_applying_since]
	or rax, qword ptr [rip + risky_option_started_at]
	je .L120d0
	call check_third_party_mod_crash
.L120d0:
	call stop_goodloader
	mov esi, dword ptr [rbp - 44]
	lea rdi, [rip + aExit0DWarnings]
	xor ebx, ebx
	jmp .Lfb29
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
	.size run_loader, . - run_loader
.endif

// Main routine of the loader: locks, logs, checks the game and delivers the menu into it.
.ifndef FROM_C_run_loader_78af0
	.section .text.run_loader_78af0,"ax",@progbits
	.globl run_loader_78af0
	.type run_loader_78af0,@function
run_loader_78af0:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 1960
	lea r15, [rip + startup_data_355401c]
	cmp dword ptr [r15], 0
	je .L78b1e
	lea rdi, [rip + aLeonidaloaderE]
	call qword ptr [rip + sceKernelSetProcessName_ptr]
.L78b1e:
	mov esi, 1
	mov edi, 13
	call qword ptr [rip + signal_ptr]
	lea rdi, [rip + game_memory_lock_v1003]
	xor esi, esi
	call qword ptr [rip + pthread_mutex_init_ptr]
	lea rdi, [rbp - 1472]
	call read_menu_version_text_7ecb0
	cmp dword ptr [r15], 0
	je .L78dc6
	lea rdi, [rip + path]
	mov esi, 511
	call qword ptr [rip + mkdir_ptr]
	lea rdi, [rip + file]
	mov esi, 514
	mov edx, 438
	xor eax, eax
	call qword ptr [rip + open_ptr]
	test eax, eax
	js .L78bb4
	mov edi, eax
	mov esi, 6
	call qword ptr [rip + flock_ptr]
	test eax, eax
	je .L78bb4
	call qword ptr [rip + __error_ptr]
	cmp dword ptr [rax], 35
	jne .L78bb4
	lea rdi, [rip + text_a8dc34]
	call log_line_7ede0
	mov r12b, 1
	xor ebx, ebx
	jmp .L78de8
.L78bb4:
	lea r12, [rbp - 1408]
	xor r14d, r14d
	xor ebx, ebx
	xor r15d, r15d
	mov byte ptr [rip + startup_data_445ed90], 0
	jmp .L78be1
	.byte 0x0f,0x1f,0x40,0x00
.L78bd0:
	add r14, 8
	cmp r14, 136
	je .L78cce
.L78be1:
	lea rax, [rip + startup_pointer_a37790]
	mov esi, 511
	mov byte ptr [rbp - 1408], 0
	mov r13, qword ptr [r14 + rax]
	mov rdi, r13
	call qword ptr [rip + mkdir_ptr]
	test eax, eax
	je .L78c10
	call qword ptr [rip + __error_ptr]
	cmp dword ptr [rax], 17
	jne .L78c60
.L78c10:
	mov rdi, r13
	lea rsi, [rbp - 1968]
	call qword ptr [rip + stat_ptr]
	test eax, eax
	jne .L78c36
	movzx eax, word ptr [rbp - 1960]
	and eax, 61440
	cmp ax, 16384
	je .L78c50
.L78c36:
	mov esi, 700
	mov rdi, r12
	lea rdx, [rip + format]
	mov rcx, r13
	xor eax, eax
	call qword ptr [rip + snprintf_ptr]
.L78c50:
	cmp byte ptr [rbp - 1408], 0
	jne .L78c90
	jmp .L78bd0
	.byte 0x66,0x90
.L78c60:
	call qword ptr [rip + __error_ptr]
	mov r8d, dword ptr [rax]
	mov esi, 700
	mov rdi, r12
	lea rdx, [rip + aFoldersMkdirSF]
	mov rcx, r13
	xor eax, eax
	call qword ptr [rip + snprintf_ptr]
	cmp byte ptr [rbp - 1408], 0
	je .L78bd0
.L78c90:
	inc ebx
	cmp r15, 8191
	ja .L78bd0
	mov esi, 8192
	lea rax, [rip + startup_data_445ed90]
	lea rdx, [rip + aS_6]
	mov rcx, r12
	lea rdi, [rax + r15]
	sub rsi, r15
	xor eax, eax
	call qword ptr [rip + snprintf_ptr]
	cdqe
	add r15, rax
	jmp .L78bd0
.L78cce:
	mov r13d, 8
	lea r14, [rip + startup_pointer_a37660]
	jmp .L78cf4
	nop dword ptr [rax]
.L78ce0:
	shr r12d, 31
	add r13, 16
	add ebx, r12d
	cmp r13, 312
	je .L78d4f
.L78cf4:
	mov rdi, qword ptr [r13 + r14 - 8]
	mov rsi, qword ptr [r13 + r14]
	lea rdx, [rbp - 1408]
	call move_file_to_folder_92a00
	cmp byte ptr [rbp - 1408], 0
	mov r12d, eax
	je .L78ce0
	cmp r15, 8191
	ja .L78ce0
	mov esi, 8192
	lea rax, [rip + startup_data_445ed90]
	lea rdx, [rip + aS_6]
	lea rcx, [rbp - 1408]
	lea rdi, [rax + r15]
	sub rsi, r15
	xor eax, eax
	call qword ptr [rip + snprintf_ptr]
	cdqe
	add r15, rax
	jmp .L78ce0
.L78d4f:
	lea r14, [rip + old]
	lea rdx, [rip + aS1]
	lea rdi, [rbp - 1408]
	mov esi, 256
	xor eax, eax
	mov rcx, r14
	call qword ptr [rip + snprintf_ptr]
	lea rsi, [rbp - 1968]
	mov rdi, r14
	call qword ptr [rip + stat_ptr]
	test eax, eax
	jne .L78dd9
	cmp qword ptr [rbp - 1896], 1048576
	jle .L78dd9
	lea rdi, [rip + old]
	lea rsi, [rbp - 1408]
	call qword ptr [rip + rename_ptr]
	lea rdi, [rip + text_a8dc34]
	mov r14d, eax
	call log_line_7ede0
	test r14d, r14d
	jne .L78de5
	lea rdi, [rip + aLoaderLogWasOv]
	jmp .L78de0
.L78dc6:
	lea rdi, [rip + aGame01003001Me]
	lea rsi, [rbp - 1472]
	jmp .L79066
.L78dd9:
	lea rdi, [rip + text_a8dc34]
.L78de0:
	call log_line_7ede0
.L78de5:
	xor r12d, r12d
.L78de8:
	lea rdi, [rip + aLeonidaloader2_0]
	lea rsi, [rbp - 1472]
	xor eax, eax
	call log_printf_7eef0
	lea r14, [rip + startup_data_445ed90]
	mov esi, 10
	mov rdi, r14
	call qword ptr [rip + strchr_ptr]
	test rax, rax
	je .L78e55
	mov r13, qword ptr [rip + strchr_ptr]
	mov r15, rax
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L78e30:
	mov rdi, r14
	mov byte ptr [r15], 0
	call log_line_7ede0
	mov r14, r15
	mov esi, 10
	inc r14
	mov rdi, r14
	call r13
	mov r15, rax
	test rax, rax
	jne .L78e30
.L78e55:
	test ebx, ebx
	je .L78e69
	lea rdi, [rip + aWarnFoldersDFo]
	mov esi, ebx
	xor eax, eax
	call log_printf_7eef0
.L78e69:
	vmovdqa ymm0, ymmword ptr [rip + block_ae98e0]
	lea rbx, [rbp - 1408]
	lea rsi, [rip + aAbc]
	mov edx, 3
	mov qword ptr [rbp - 1408], 0
	mov dword ptr [rbp - 1304], 0
	mov rdi, rbx
	vmovdqu ymmword ptr [rbp - 1400], ymm0
	vzeroupper
	call update_sha256_836a0
	lea rsi, [rbp - 1968]
	mov rdi, rbx
	call finish_sha256_839d0
	vpxor xmm0, xmm0, xmm0
	lea rdi, [rip + aKernVersion]
	lea rdx, [rbp - 1968]
	mov rsi, rbx
	xor ecx, ecx
	xor r8d, r8d
	mov qword ptr [rbp - 1968], 159
	vmovdqu ymmword ptr [rbp - 1280], ymm0
	vmovdqu ymmword ptr [rbp - 1312], ymm0
	vmovdqu ymmword ptr [rbp - 1344], ymm0
	vmovdqu ymmword ptr [rbp - 1376], ymm0
	vmovdqu ymmword ptr [rbp - 1408], ymm0
	vzeroupper
	call qword ptr [rip + sysctlbyname_ptr]
	test eax, eax
	je .L78f20
	mov word ptr [rbp - 1408], 63
	.byte 0x66,0x90
.L78f20:
	movzx eax, byte ptr [rbx]
	test eax, eax
	je .L78f34
	cmp eax, 10
	je .L78f31
	inc rbx
	jmp .L78f20
.L78f31:
	mov byte ptr [rbx], 0
.L78f34:
	.byte 0x67,0xe8,0x26,0x91,0xf8,0xff
	mov esi, eax
	lea rdi, [rip + aConsoleFirmwar]
	lea rdx, [rbp - 1408]
	xor eax, eax
	call log_printf_7eef0
	test r12b, r12b
	je .L78f7a
	lea rdi, [rip + aALeonidaLoader]
	xor eax, eax
	call notify_and_log_7efb0
	lea rdi, [rip + aExitDLogDataLe]
	mov ebx, 17
	mov esi, 17
	jmp .L7c6f2
.L78f7a:
	.byte 0x67,0xe8,0xe0,0x90,0xf8,0xff
	mov ecx, 2064
	lea rbx, [rbp - 1408]
	lea rdx, [rip + aX02x]
	mov esi, 8
	bextr r8d, eax, ecx
	shr eax, 24
	mov rdi, rbx
	mov ecx, eax
	xor eax, eax
	call qword ptr [rip + snprintf_ptr]
	lea rdi, [rip + aLoader20Starte]
	mov rsi, rbx
	xor eax, eax
	call notify_and_log_7efb0
	mov edi, 1
	call find_game_process_id_7f0c0
	lea rdi, [rip + name]
	xor esi, esi
	call qword ptr [rip + access_ptr]
	test eax, eax
	je .L79038
	lea rdi, [rip + aDataLeonidaMod]
	mov esi, 4
	call folder_has_pc_mods_92e00
	test eax, eax
	jne .L79009
	lea rdi, [rip + aDataLeonidaMod_0]
	mov esi, 4
	call folder_has_pc_mods_92e00
	test eax, eax
	je .L7a982
.L79009:
	mov edi, 7441
	mov esi, 1
	call open_local_port_socket_92fb0
	mov ebx, eax
	call qword ptr [rip + __error_ptr]
	test ebx, ebx
	js .L79048
	mov edi, ebx
	call qword ptr [rip + close_ptr]
	lea r15, [rip + startup_data_355401c]
	jmp .L7a7d7
.L79038:
	lea rsi, [rip + aSwitchedOffOnT]
.L7903f:
	lea r15, [rip + startup_data_355401c]
	jmp .L7905f
.L79048:
	cmp dword ptr [rax], 48
	lea r15, [rip + startup_data_355401c]
	jne .L7a7d7
	lea rsi, [rip + aItIsRunningAlr]
.L7905f:
	lea rdi, [rip + aPcModsGoodload]
.L79066:
	xor eax, eax
	call log_printf_7eef0
.L7906d:
	lea rdi, [rip + filename]
	lea rsi, [rip + modes]
	mov dword ptr [r15], 0
	call qword ptr [rip + fopen_ptr]
	mov rbx, rax
	mov dword ptr [rbp - 1408], 0
	test rax, rax
	je .L790d2
	lea rsi, [rip + startup_text_a7d291]
	lea rdx, [rbp - 1408]
	mov rdi, rbx
	xor eax, eax
	call qword ptr [rip + fscanf_ptr]
	cmp eax, 1
	jne .L790c9
	mov eax, 134217727
	and eax, dword ptr [rbp - 1408]
	mov dword ptr [rip + vipatch_config_mask_v1003], eax
.L790c9:
	mov rdi, rbx
	call qword ptr [rip + fclose_ptr]
.L790d2:
	mov ecx, dword ptr [rip + vipatch_config_mask_v1003]
	test ecx, 33554432
	jne .L790ec
	or ecx, 33554496
	mov dword ptr [rip + vipatch_config_mask_v1003], ecx
.L790ec:
	test rbx, rbx
	lea rax, [rip + aNotThereDefaul]
	lea rdx, [rip + aRead_1]
	lea rdi, [rip + aViPatchesSS0xX]
	lea rsi, [rip + filename]
	cmove rdx, rax
	xor eax, eax
	xor r14d, r14d
	call log_printf_7eef0
	call check_vipatch_crash_guard_7f9c0
	.byte 0x67,0xe8,0x3c,0x8f,0xf8,0xff
	xor ecx, ecx
	cmp eax, 335544320
	setb cl
	mov dword ptr [rip + is_game_image_low_v1003], ecx
	jae .L79146
	call wait_for_ps5debug_7f2e0
	test eax, eax
	je .L79146
.L7913f:
	mov ebx, eax
	jmp .L7c6f9
.L79146:
	cmp dword ptr [r15 + 8], 0
	mov eax, dword ptr [r15 + 4]
	mov r12, qword ptr [rip + usleep_ptr]
	lea rdx, [rip + byte_a816a4]
	lea rcx, [rip + aPpsaNotReadabl]
	mov r13d, 4294967295
	mov qword ptr [rbp - 56], 0
	mov qword ptr [rbp - 88], 0
	mov dword ptr [rbp - 112], 0
	mov qword ptr [rbp - 304], rdx
	mov qword ptr [rbp - 144], rcx
	mov dword ptr [rbp - 44], eax
	cmove rdx, r14
	xor r14d, r14d
	xor r15d, r15d
	mov qword ptr [rbp - 120], rdx
	jmp .L791bf
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L791b0:
	mov edi, 2
	call qword ptr [rip + sleep_ptr]
.L791bb:
	add r14d, 2
.L791bf:
	xor edi, edi
	call find_game_process_id_7f0c0
	mov dword ptr [rip + game_process_pid_v1003], eax
	test eax, eax
	jle .L79220
	cmp byte ptr [rip + is_ps5debug_retry_needed_v1003], 1
	jne .L7923e
	cmp dword ptr [rip + ps5debug_socket_v1003], 0
	jns .L7923e
	call connect_ps5debug_7f570
	test eax, eax
	je .L7923e
	mov edi, dword ptr [rip + ps5debug_socket_v1003]
	call qword ptr [rip + close_ptr]
	lea rbx, [rip + aPs5debugNotRea]
	mov dword ptr [rip + ps5debug_socket_v1003], 4294967295
	mov dword ptr [rip + game_process_pid_v1003], 0
	jmp .L7a007
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L79220:
	mov edi, dword ptr [rip + ps5debug_socket_v1003]
	test edi, edi
	js .L79370
	call qword ptr [rip + close_ptr]
	mov dword ptr [rip + ps5debug_socket_v1003], 4294967295
.L7923e:
	mov eax, dword ptr [rip + game_process_pid_v1003]
	test eax, eax
	jle .L79370
	cmp eax, dword ptr [rip + startup_int_4460db8]
	je .L798c0
	xor ebx, ebx
	mov dword ptr [rip + startup_int_4460db8], eax
	cmp eax, dword ptr [rip + previous_game_process_id_v1003]
	je .L79287
	call locate_game_image_7fb50
	test eax, eax
	je .L79287
	mov rdi, qword ptr [rip + game_image_base_v1003]
	lea rsi, [rip + read_game_memory_locked_93590]
	.byte 0x67,0xe8,0x3b,0xdf,0xf8,0xff
	mov ebx, eax
.L79287:
	cmp ebx, 3
	setne al
	test ebx, ebx
	setns cl
	test al, cl
	jne .L792ad
	mov eax, dword ptr [rip + game_process_pid_v1003]
	mov ecx, ebx
	shr ecx, 31
	mov dword ptr [rip + loader_sign_value_v1003], ecx
	mov dword ptr [rip + previous_game_process_id_v1003], eax
.L792ad:
	cmp ebx, 3
	setne al
	test ebx, ebx
	setg cl
	test cl, al
	jne .L798c0
	cmp dword ptr [rbp - 44], 0
	mov eax, dword ptr [rip + vipatch_config_mask_v1003]
	je .L79483
	test eax, 67108864
	je .L798c0
	mov edi, dword ptr [rip + game_process_pid_v1003]
	vpxor xmm0, xmm0, xmm0
	mov esi, 17
	mov byte ptr [rbp - 592], 0
	mov qword ptr [rbp - 544], 0
	mov dword ptr [rbp - 640], 0
	mov dword ptr [rip + is_120hz_patch_applied_v1003], 0
	mov dword ptr [rip + output_120hz_state_v1003], 0
	vmovdqa xmmword ptr [rbp - 608], xmm0
	vpxor xmm0, xmm0, xmm0
	vmovdqu ymmword ptr [rbp - 672], ymm0
	vmovdqu ymmword ptr [rbp - 704], ymm0
	vzeroupper
	call qword ptr [rip + kill_ptr]
	test eax, eax
	je .L7949f
	call qword ptr [rip + __error_ptr]
	mov esi, dword ptr [rax]
	lea rdi, [rip + a120HzTheGameCo]
	xor eax, eax
	call log_printf_7eef0
	jmp .L798c0
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L79370:
	mov r15, qword ptr [rbp - 120]
	test eax, eax
	js .L7938d
	lea rbx, [rip + text_a796d4]
	test r15, r15
	jne .L7a014
	jmp .L79420
.L7938d:
	mov dword ptr [rip + vipatch_unsafe_mask_v1003], 0
	mov dword ptr [rip + vipatch_failed_mask_v1003], 0
	mov dword ptr [rip + vipatch_applied_mask_v1003], 0
	mov dword ptr [rip + is_120hz_patch_applied_v1003], 0
	mov dword ptr [rip + output_120hz_state_v1003], 0
	mov byte ptr [rip + is_game_code_locked_v1003], 0
	.byte 0x67,0xe8,0x94,0x8c,0xf8,0xff
	xor ecx, ecx
	cmp eax, 335544320
	mov r13d, 4294967295
	mov dword ptr [rbp - 44], 1
	setb cl
	cmp qword ptr [rip + vipatch_applying_since_v1003], 0
	mov dword ptr [rip + is_game_image_low_v1003], ecx
	je .L79401
	call check_third_party_mod_crash_7f670
	test eax, eax
	jne .L79401
	call check_vipatch_crash_guard_7f9c0
.L79401:
	lea rbx, [rip + aStartGtaVi]
	test r15, r15
	jne .L7a014
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L79420:
	lea rdi, [rip + aWaitingForGtaV]
	xor eax, eax
	call notify_and_log_7efb0
	cmp rbx, r15
	jne .L7a01d
.L79437:
	imul eax, r14d, 4008636143
	mov r15d, 1
	mov dword ptr [rbp - 112], 0
	cmp eax, 286331153
	ja .L7a07d
	mov ecx, dword ptr [rip + game_process_pid_v1003]
	mov r8d, dword ptr [rip + hud_movie_child_count_v1003]
	lea rdi, [rip + aWaitingDsSPidD]
	mov esi, r14d
	mov rdx, rbx
	xor eax, eax
	mov dword ptr [rbp - 112], 0
	call log_printf_7eef0
	jmp .L7a07d
.L79483:
	test eax, 67108864
	je .L798c0
	lea rdi, [rip + a120HzTheGameWa]
	call log_line_7ede0
	jmp .L798c0
.L7949f:
	cmp byte ptr [rip + is_ps5debug_broken_v1003], 0
	je .L794b9
	xor edx, edx
	lea r9, [rip + aPs5debugConnec]
	xor r8d, r8d
	jmp .L79885
.L794b9:
	xor ebx, ebx
	mov dword ptr [rbp - 104], 4294967295
	mov qword ptr [rbp - 168], 0
	mov qword ptr [rbp - 328], 0
	mov qword ptr [rbp - 136], 0
	mov qword ptr [rbp - 96], 0
	mov dword ptr [rbp - 72], r13d
	nop
.L794f0:
	test ebx, ebx
	je .L79523
	mov edi, dword ptr [rip + game_process_pid_v1003]
	mov r13, qword ptr [rip + kill_ptr]
	mov esi, 19
	call r13
	mov edi, 5000
	call r12
	mov edi, dword ptr [rip + game_process_pid_v1003]
	mov esi, 17
	call r13
	mov r13d, dword ptr [rbp - 72]
.L79523:
	cmp byte ptr [rbp - 608], 0
	mov r12b, 1
	je .L795c0
.L79533:
	test r12b, r12b
	je .L79603
	mov edx, dword ptr [rbp - 104]
	mov r12, qword ptr [rip + usleep_ptr]
	test edx, edx
	jns .L7960d
	mov rax, qword ptr [rbp - 608]
	movabs rcx, 3473744480376672336
	mov edx, 1
	xor rax, rcx
	movzx ecx, word ptr [rbp - 600]
	xor rcx, 48
	or rcx, rax
	je .L7960d
	mov rax, qword ptr [rbp - 608]
	movabs rcx, 3761967147062087760
	xor rax, rcx
	movzx ecx, word ptr [rbp - 600]
	xor rcx, 55
	or rcx, rax
	je .L7960d
	lea rdi, [rbp - 608]
	lea rsi, [rbp - 1968]
	call read_game_content_version_806e0
	xor edx, edx
	cmp dword ptr [rip + is_game_title_confirmed_v1003], 0
	setne dl
	jmp .L7960d
.L795c0:
	lea rdi, [rbp - 608]
	call read_game_title_id_80400
	test eax, eax
	je .L79822
	mov byte ptr [rbp - 608], 0
.L795db:
	.byte 0x67,0xe8,0x7f,0x8a,0xf8,0xff
	cmp eax, 335544320
	setb al
	cmp ebx, 20
	setb cl
	or cl, al
	je .L79812
	mov r12, qword ptr [rip + usleep_ptr]
	jmp .L79840
.L79603:
	mov r12, qword ptr [rip + usleep_ptr]
	mov edx, dword ptr [rbp - 104]
.L7960d:
	test edx, edx
	je .L79860
	mov dword ptr [rbp - 104], edx
	call locate_game_image_7fb50
	test eax, eax
	jle .L79840
	xor r12d, r12d
	mov eax, dword ptr [rip + game_process_pid_v1003]
	cmp eax, dword ptr [rip + previous_game_process_id_v1003]
	je .L79656
	call locate_game_image_7fb50
	test eax, eax
	je .L79656
	mov rdi, qword ptr [rip + game_image_base_v1003]
	lea rsi, [rip + read_game_memory_locked_93590]
	.byte 0x67,0xe8,0x6d,0xdb,0xf8,0xff
	mov r12d, eax
.L79656:
	cmp r12d, 3
	setne al
	test r12d, r12d
	setns cl
	test al, cl
	jne .L7967f
	mov eax, dword ptr [rip + game_process_pid_v1003]
	mov ecx, r12d
	shr ecx, 31
	mov dword ptr [rip + loader_sign_value_v1003], ecx
	mov dword ptr [rip + previous_game_process_id_v1003], eax
.L7967f:
	cmp r12d, 3
	setne al
	test r12d, r12d
	mov r12, qword ptr [rip + usleep_ptr]
	setg cl
	test cl, al
	jne .L798a1
	mov eax, dword ptr [rip + game_process_pid_v1003]
	cmp eax, dword ptr [rip + previous_game_process_id_v1003]
	jne .L79840
	lea rdi, [rip + game_memory_lock_v1003]
	call qword ptr [rip + pthread_mutex_lock_ptr]
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rsi, [rip + aLibscevideoout]
	lea rdx, [rbp - 640]
	.byte 0x67,0xe8,0x7c,0x9b,0xf8,0xff
	mov esi, dword ptr [rbp - 640]
	test eax, eax
	sete al
	test esi, esi
	setne cl
	and cl, al
	cmp cl, 1
	jne .L79775
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea r13, [rip + resolve_symbol_by_name]
	lea rdx, [rip + aScevideooutope]
	call r13
	mov edi, dword ptr [rip + game_process_pid_v1003]
	mov esi, dword ptr [rbp - 640]
	lea rdx, [rip + aScevideooutiso]
	mov qword ptr [rbp - 400], rbx
	mov rbx, rax
	mov qword ptr [rbp - 704], rax
	call r13
	mov edi, dword ptr [rip + game_process_pid_v1003]
	mov esi, dword ptr [rbp - 640]
	lea rdx, [rip + aScevideooutcon]
	mov qword ptr [rbp - 328], rax
	mov qword ptr [rbp - 696], rax
	call r13
	mov r13d, dword ptr [rbp - 72]
	mov qword ptr [rbp - 136], rbx
	mov qword ptr [rbp - 96], rbx
	mov rbx, qword ptr [rbp - 400]
	mov qword ptr [rbp - 168], rax
	mov qword ptr [rbp - 688], rax
.L79775:
	lea rdi, [rip + game_memory_lock_v1003]
	call qword ptr [rip + pthread_mutex_unlock_ptr]
	cmp qword ptr [rbp - 96], 0
	je .L79834
	mov rsi, qword ptr [rip + game_image_base_v1003]
	mov edi, dword ptr [rip + game_process_pid_v1003]
	mov eax, 175401720
	lea rdx, [rbp - 544]
	mov ecx, 8
	add rsi, rax
	call read_game_memory_81670
	test eax, eax
	jne .L79840
	cmp qword ptr [rbp - 168], 0
	je .L79805
	cmp qword ptr [rbp - 328], 0
	je .L79805
	cmp qword ptr [rbp - 136], 0
	je .L79805
	mov rcx, qword ptr [rbp - 544]
	test rcx, rcx
	je .L79805
	cmp rcx, 149715078
	je .L79805
	mov rax, qword ptr [rip + game_image_base_v1003]
	lea rdx, [rax + 153909382]
	cmp rcx, rdx
	jne .L7a14d
.L79805:
	mov rax, qword ptr [rbp - 136]
	mov qword ptr [rbp - 96], rax
	jmp .L79840
.L79812:
	cmp byte ptr [rbp - 608], 0
	setne r12b
	jmp .L79533
.L79822:
	cmp byte ptr [rbp - 608], 0
	jne .L79533
	jmp .L795db
.L79834:
	mov qword ptr [rbp - 96], 0
	.byte 0x0f,0x1f,0x40,0x00
.L79840:
	movzx eax, byte ptr [rip + is_ps5debug_broken_v1003]
	lea r8d, [rbx + 1]
	cmp ebx, 1198
	ja .L7986a
	mov ebx, r8d
	test al, 1
	je .L794f0
	jmp .L7986a
.L79860:
	movzx eax, byte ptr [rip + is_ps5debug_broken_v1003]
	mov r8d, ebx
.L7986a:
	mov rdx, qword ptr [rbp - 136]
	test al, 1
	lea r9, [rip + byte_a816a4]
	lea rax, [rip + aPs5debugConnec]
	cmovne r9, rax
.L79885:
	mov rcx, qword ptr [rbp - 544]
	lea rdi, [rip + a120HzNotPutInT]
	lea rsi, [rbp - 608]
	xor eax, eax
	call log_printf_7eef0
.L798a1:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	mov esi, 19
	call qword ptr [rip + kill_ptr]
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L798c0:
	mov eax, dword ptr [rip + game_process_pid_v1003]
	cmp eax, r13d
	je .L7993a
	xor ebx, ebx
	cmp eax, dword ptr [rip + previous_game_process_id_v1003]
	je .L798f4
	call locate_game_image_7fb50
	test eax, eax
	je .L798f4
	mov rdi, qword ptr [rip + game_image_base_v1003]
	lea rsi, [rip + read_game_memory_locked_93590]
	.byte 0x67,0xe8,0xce,0xd8,0xf8,0xff
	mov ebx, eax
.L798f4:
	cmp ebx, 3
	setne al
	test ebx, ebx
	setns cl
	test al, cl
	jne .L7991a
	mov eax, dword ptr [rip + game_process_pid_v1003]
	mov ecx, ebx
	shr ecx, 31
	mov dword ptr [rip + loader_sign_value_v1003], ecx
	mov dword ptr [rip + previous_game_process_id_v1003], eax
.L7991a:
	cmp ebx, 3
	sete al
	test ebx, ebx
	setle cl
	or cl, al
	je .L7a8ee
	cmp dword ptr [rip + game_process_pid_v1003], r13d
	jne .L79b53
.L7993a:
	lea rbx, [rip + text_a796d4]
	cmp r13d, dword ptr [rip + game_process_pid_v1003]
	jne .L7a007
.L7994e:
	mov rsi, qword ptr [rip + game_image_base_v1003]
	mov eax, 187724160
	mov edi, r13d
	lea rdx, [rbp - 1968]
	mov ecx, 4
	mov dword ptr [rbp - 1968], 1
	add rsi, rax
	call read_game_memory_81670
	or eax, dword ptr [rbp - 1968]
	lea rbx, [rip + aLoadingScreen]
	jne .L79a6f
	mov rsi, qword ptr [rip + game_image_base_v1003]
	mov edi, dword ptr [rip + game_process_pid_v1003]
	mov eax, 234848256
	lea rdx, [rbp - 1408]
	mov ecx, 8
	mov qword ptr [rbp - 1408], 0
	add rsi, rax
	call read_game_memory_81670
	mov rsi, qword ptr [rbp - 1408]
	lea rbx, [rip + aNoCharacterLoa]
	test rsi, rsi
	je .L79a6f
	cmp rsi, 1048576
	movabs rcx, -549755813873
	lea rbx, [rip + aNoCharacterLoa]
	setb al
	test rsi, rcx
	setne cl
	or cl, al
	jne .L79a6f
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rdx, [rbp - 1408]
	mov ecx, 8
	mov qword ptr [rbp - 1408], 0
	call read_game_memory_81670
	mov rcx, qword ptr [rip + game_image_base_v1003]
	mov rax, qword ptr [rbp - 1408]
	lea rbx, [rip + aCharacterNotRe]
	lea rdx, [rcx + 4194304]
	cmp rax, rdx
	setb dl
	add rcx, 268435456
	cmp rax, rcx
	setae al
	or al, dl
	jne .L79a6f
	call find_hud_movie_object_81310
	test rax, rax
	mov ebx, 0
	lea rcx, [rip + aHudNotOnScreen]
	mov qword ptr [rip + hud_movie_object_v1003], rax
	cmove rbx, rcx
.L79a6f:
	call enable_120hz_output_80d60
	cmp r13d, dword ptr [rip + game_process_pid_v1003]
	jne .L79ffe
	cmp dword ptr [rip + vipatch_unsafe_mask_v1003], 0
	jne .L79ffe
	mov rsi, qword ptr [rip + game_image_base_v1003]
	mov eax, 234848256
	mov edi, r13d
	lea rdx, [rbp - 1408]
	mov ecx, 8
	mov qword ptr [rbp - 1408], 0
	add rsi, rax
	call read_game_memory_81670
	mov rax, qword ptr [rbp - 1408]
	mov dword ptr [rip + vipatch_unsafe_mask_v1003], 2147483648
	test rax, rax
	je .L79af3
	cmp rax, 1048576
	movabs rdx, -549755813873
	setae cl
	test rax, rdx
	sete al
	test cl, al
	jne .L79fdc
.L79af3:
	mov r12d, r14d
	mov r14d, r15d
	mov r15d, r13d
	mov r13d, dword ptr [rbp - 44]
	mov edi, 2082815
	mov eax, 2047
	test r13d, r13d
	cmove edi, eax
	call apply_saved_vipatches_81180
	test r13d, r13d
	mov r13d, r15d
	mov r15d, r14d
	mov r14d, r12d
	mov r12, qword ptr [rip + usleep_ptr]
	jne .L79ffe
	movzx eax, word ptr [rip + startup_data_35e73e1]
	lea rdi, [rip + aViPatchesTheGa]
	mov dword ptr [rbp - 44], 0
	test eax, 8128
	jne .L79ff9
	jmp .L79ffe
.L79b53:
	call locate_game_image_7fb50
	mov r12d, eax
	test eax, eax
	je .L79b7e
	cmp dword ptr [rip + is_game_image_low_v1003], 0
	je .L79b7e
	test byte ptr [rip + is_ps5debug_retry_needed_v1003], 1
	jne .L79b7e
	call wait_for_ps5debug_7f2e0
	test eax, eax
	jne .L7913f
.L79b7e:
	test r12d, r12d
	je .L79b97
	xor ebx, ebx
	cmp byte ptr [rip + is_game_code_locked_v1003], 0
	jne .L79b9c
	call check_game_fingerprint_7fcc0
	mov ebx, eax
	jmp .L79b9c
.L79b97:
	mov ebx, 4294967295
.L79b9c:
	cmp byte ptr [rip + is_ps5debug_broken_v1003], 1
	je .L7c6d3
	test ebx, ebx
	mov dword ptr [rbp - 160], r15d
	setne al
	setns cl
	or al, byte ptr [rip + is_ps5debug_retry_needed_v1003]
	or al, byte ptr [rip + is_game_code_locked_v1003]
	test al, cl
	jne .L79d12
	.byte 0x67,0xe8,0x8e,0x84,0xf8,0xff
	cmp eax, 335544320
	mov eax, dword ptr [rip + game_version_match_count_v1003]
	setae cl
	cmp eax, 2
	setge dl
	and dl, cl
	cmp dl, 1
	jne .L7a111
	cmp eax, 9
	ja .L79c35
	mov rsi, qword ptr [rip + game_image_base_v1003]
	mov edi, dword ptr [rip + game_process_pid_v1003]
	mov eax, 234848256
	lea rdx, [rbp - 1408]
	mov ecx, 8
	mov qword ptr [rbp - 1408], 0
	add rsi, rax
	call read_game_memory_81670
	cmp qword ptr [rbp - 1408], 0
	je .L7a10b
.L79c35:
	mov rsi, qword ptr [rip + game_image_base_v1003]
	mov eax, 170082368
	movabs rdi, 6870546130037051882
	mov edx, 530
	mov ecx, 8
	mov r8d, 139
	mov r9d, 1
	mov ebx, 1
	mov qword ptr [rsp], rdi
	lea rdi, [rip + aTheScriptInter]
	add rsi, rax
	call verify_data_checksum_93b30
	mov rsi, qword ptr [rip + game_image_base_v1003]
	mov r13, rax
	mov eax, 170038216
	movabs rdi, 5227066928263207149
	mov edx, 652
	mov ecx, 8192
	mov r8d, 4294967295
	mov r9d, 1
	mov qword ptr [rsp], rdi
	lea rdi, [rip + aClassAndFuncti]
	add rsi, rax
	call verify_data_checksum_93b30
	mov rsi, qword ptr [rip + game_image_base_v1003]
	mov r15, rax
	mov eax, 153927936
	movabs rdi, 5299829227989805020
	mov edx, 62
	mov ecx, 262144
	mov r8d, 4294967295
	xor r9d, r9d
	mov qword ptr [rsp], rdi
	lea rdi, [rip + aConstants]
	or r15, r13
	add rsi, rax
	call verify_data_checksum_93b30
	mov ecx, dword ptr [rip + engine_checksum_mismatch_v1003]
	or rax, r15
	or rcx, rax
	jne .L79d12
	call check_game_code_lock_802f0
	xor ebx, ebx
.L79d12:
	vpxor xmm0, xmm0, xmm0
	lea rdi, [rbp - 1408]
	mov byte ptr [rbp - 1392], 0
	vmovdqa xmmword ptr [rbp - 1408], xmm0
	call read_game_title_id_80400
	test eax, eax
	je .L79d43
	lea rdi, [rip + aWarnTitleIdNot]
	xor eax, eax
	call log_printf_7eef0
.L79d43:
	cmp byte ptr [rbp - 1408], 0
	lea r15, [rbp - 1968]
	lea rdi, [rbp - 1408]
	lea rax, [rip + aPpsa38500]
	mov rsi, r15
	cmove rdi, rax
	call read_game_content_version_806e0
	mov r13, rax
	test rax, rax
	lea rax, [rip + aUnknown]
	lea rdi, [rip + aGameVersionSS]
	cmove r15, rax
	mov rdx, r13
	lea rax, [rip + aNoParamJsonRea]
	cmove rdx, rax
	mov rsi, r15
	xor eax, eax
	call log_printf_7eef0
	test ebx, ebx
	jne .L7abe6
	test r13, r13
	je .L79dea
	mov rax, qword ptr [rbp - 1968]
	mov rsi, qword ptr [rbp - 1965]
	movabs rcx, 3471768644809011504
	movabs rdx, 13845257350492208
	xor rax, rcx
	xor rsi, rdx
	or rsi, rax
	je .L79dea
	lea rdi, [rip + aWarnParamJsonS_0]
	lea rsi, [rbp - 1968]
	xor eax, eax
	call log_printf_7eef0
.L79dea:
	mov rax, qword ptr [rbp - 1408]
	movabs rcx, 3473744480376672336
	xor rax, rcx
	movzx ecx, word ptr [rbp - 1400]
	xor rcx, 48
	or rcx, rax
	je .L79e47
	mov rax, qword ptr [rbp - 1408]
	movabs rcx, 3761967147062087760
	xor rax, rcx
	movzx ecx, word ptr [rbp - 1400]
	xor rcx, 55
	or rcx, rax
	je .L79e47
	lea rdi, [rip + aWarnTitleIdSKn]
	lea rsi, [rbp - 1408]
	xor eax, eax
	call log_printf_7eef0
.L79e47:
	test r12d, r12d
	js .L7ac77
	mov edi, dword ptr [rip + game_process_pid_v1003]
	movabs r12, 627065225216
	lea rdx, [rbp - 704]
	xor ecx, ecx
	mov rsi, r12
	mov dword ptr [rbp - 72], edi
	call find_game_memory_map_80930
	mov ebx, eax
	mov qword ptr [rbp - 56], 0
	lea r13, [rbp - 288]
	test eax, eax
	setg r15b
	je .L79ec5
	mov edi, dword ptr [rip + game_process_pid_v1003]
	mov rsi, r12
	mov rdx, r13
	mov ecx, 8
	mov qword ptr [rbp - 288], 0
	call read_game_memory_81670
	movabs rax, 3624357859683418690
	cmp qword ptr [rbp - 288], rax
	je .L7ac9b
.L79ec5:
	mov esi, dword ptr [rip + game_process_pid_v1003]
	test ebx, ebx
	lea rcx, [rip + byte_a816a4]
	lea rax, [rip + aCtrlPageLeftFr]
	lea rdi, [rip + aPidDTitleSBuil_0]
	lea rdx, [rbp - 1408]
	cmovg rcx, rax
	xor eax, eax
	call log_printf_7eef0
	.byte 0x67,0xe8,0x66,0x81,0xf8,0xff
	mov ecx, 2064
	mov esi, 8
	mov rdi, r13
	lea rdx, [rip + aX02x]
	bextr r8d, eax, ecx
	shr eax, 24
	mov ecx, eax
	xor eax, eax
	call qword ptr [rip + snprintf_ptr]
	mov rax, qword ptr [rbp - 1408]
	movabs rcx, 3473744480376672336
	xor rax, rcx
	movzx ecx, word ptr [rbp - 1400]
	xor rcx, 48
	or rcx, rax
	je .L79f8a
	mov rax, qword ptr [rbp - 1408]
	movabs rcx, 3761967147062087760
	xor rax, rcx
	movzx ecx, word ptr [rbp - 1400]
	xor rcx, 55
	or rcx, rax
	je .L79f8a
	cmp byte ptr [rbp - 1408], 0
	lea rsi, [rbp - 1408]
	lea rax, [rip + aPpsaNotReadabl]
	lea rdi, [rip + aGtaVi01003001S]
	cmove rsi, rax
	jmp .L79f98
.L79f8a:
	lea rdi, [rip + aGtaVi01003001S_0]
	lea rsi, [rbp - 1408]
.L79f98:
	mov rdx, r13
	xor eax, eax
	call notify_and_log_7efb0
	mov rax, qword ptr [rbp - 56]
	mov al, r15b
	mov r12, qword ptr [rip + usleep_ptr]
	mov r13d, dword ptr [rbp - 72]
	mov r15d, dword ptr [rbp - 160]
	lea rbx, [rip + text_a796d4]
	mov dword ptr [rbp - 112], 0
	mov qword ptr [rbp - 56], rax
	cmp r13d, dword ptr [rip + game_process_pid_v1003]
	je .L7994e
	jmp .L7a007
.L79fdc:
	mov edi, 64
	call apply_saved_vipatches_81180
	test dword ptr [rip + vipatch_config_mask_v1003], 2082751
	lea rdi, [rip + aViPatchesStory]
	je .L79ffe
.L79ff9:
	call log_line_7ede0
.L79ffe:
	test rbx, rbx
	je .L7a0ea
.L7a007:
	mov r15, qword ptr [rbp - 120]
	test r15, r15
	je .L79420
.L7a014:
	cmp rbx, r15
	je .L79437
.L7a01d:
	mov rax, qword ptr [rbp - 88]
	lea r12d, [rax + 1]
	cmp eax, 4
	jl .L7a040
	lea rdi, [rip + aWaitingS]
	mov dword ptr [rbp - 112], 0
	jmp .L7a05b
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L7a040:
	cmp dword ptr [rip + game_process_pid_v1003], 0
	jle .L7a0d0
	mov dword ptr [rbp - 112], 0
	lea rdi, [rip + aWaitingForStor]
.L7a05b:
	mov rsi, rbx
	xor eax, eax
	call log_printf_7eef0
.L7a065:
	mov eax, r12d
	mov r12, qword ptr [rip + usleep_ptr]
	mov r15d, 1
	mov qword ptr [rbp - 120], rbx
	mov qword ptr [rbp - 88], rax
.L7a07d:
	cmp byte ptr [rip + is_ps5debug_broken_v1003], 1
	je .L7c6d3
	cmp dword ptr [rip + game_process_pid_v1003], 0
	jns .L791b0
	test byte ptr [rip + data_35e73e3], 4
	je .L791b0
	mov ebx, 100
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L7a0b0:
	xor edi, edi
	call find_game_process_id_7f0c0
	test eax, eax
	jns .L791bb
	mov edi, 20000
	call r12
	dec ebx
	jne .L7a0b0
	jmp .L791bb
.L7a0d0:
	lea rdi, [rip + aWaitingForGtaV]
	xor eax, eax
	mov dword ptr [rbp - 112], 0
	call log_printf_7eef0
	jmp .L7a065
.L7a0ea:
	mov ecx, dword ptr [rbp - 112]
	xor eax, eax
	inc ecx
	test r15d, r15d
	setne al
	mov dword ptr [rbp - 112], ecx
	lea eax, [rax + 2*rax + 2]
	cmp ecx, eax
	jl .L7a07d
	jmp .L7aa01
.L7a10b:
	mov eax, dword ptr [rip + game_version_match_count_v1003]
.L7a111:
	cmp eax, 10
	lea rbx, [rip + aGameIsStarting]
	lea rcx, [rip + aTheGameSCodeCa]
	lea rax, [rip + aTheConsoleDoes]
	cmovge rbx, rcx
	test r12d, r12d
	mov r12, qword ptr [rip + usleep_ptr]
	cmove rbx, rax
	cmp r13d, dword ptr [rip + game_process_pid_v1003]
	jne .L7a007
	jmp .L7994e
.L7a14d:
	lea rdx, [rax + 153927184]
	lea r12, [rip + aOurHook]
	cmp rcx, rdx
	je .L7a1a0
	add rax, 175414304
	lea r12, [rip + aOurHook]
	cmp rcx, rax
	je .L7a1a0
	mov rdi, qword ptr [rbp - 136]
	mov eax, dword ptr [rip + is_game_image_low_v1003]
	cmp rcx, rdi
	setne dl
	test eax, eax
	setne sil
	or sil, dl
	je .L7a20c
	lea r12, [rip + aAnotherToolSHo]
	cmp rcx, rdi
	je .L7a2a0
.L7a1a0:
	mov edi, 4
	lea rsi, [rbp - 1968]
	mov dword ptr [rip + output_120hz_state_v1003], 1
	call qword ptr [rip + clock_gettime_ptr]
	movabs rdx, 4835703278458516699
	imul rax, qword ptr [rbp - 1968], 1000
	lea rdi, [rip + a120HzTheOpenSl]
	mov rsi, r12
	mulx rcx, rcx, qword ptr [rbp - 1960]
	mov rdx, qword ptr [rbp - 544]
	shr rcx, 18
	add rcx, rax
	xor eax, eax
	mov qword ptr [rip + hook_wait_started_at_v1003], rcx
	call log_printf_7eef0
	mov r12, qword ptr [rip + usleep_ptr]
	jmp .L798a1
.L7a20c:
	call check_game_fingerprint_7fcc0
	mov eax, dword ptr [rip + game_version_match_count_v1003]
	mov r12, qword ptr [rip + usleep_ptr]
	test eax, eax
	setne cl
	cmp eax, 10
	mov eax, dword ptr [rip + is_game_image_low_v1003]
	setl dl
	and dl, cl
	test eax, eax
	sete cl
	and cl, dl
	cmp cl, 1
	jne .L7a286
.L7a23d:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	mov r13, qword ptr [rip + kill_ptr]
	mov esi, 19
	call r13
	mov edi, 5000
	call r12
	mov edi, dword ptr [rip + game_process_pid_v1003]
	mov esi, 17
	call r13
	call check_game_fingerprint_7fcc0
	mov ecx, dword ptr [rip + game_version_match_count_v1003]
	mov eax, dword ptr [rip + is_game_image_low_v1003]
	test ecx, ecx
	je .L7a286
	cmp ecx, 9
	jg .L7a286
	test eax, eax
	je .L7a23d
.L7a286:
	cmp dword ptr [rip + loader_sign_value_v1003], 0
	je .L7a2b0
.L7a28f:
	lea rdi, [rip + a120HzNobodyKno]
	call log_line_7ede0
	jmp .L7a3fb
.L7a2a0:
	cmp dword ptr [rip + loader_sign_value_v1003], 0
	mov r12, qword ptr [rip + usleep_ptr]
	jne .L7a28f
.L7a2b0:
	inc ebx
	test eax, eax
	je .L7a360
	cmp byte ptr [rip + is_ps5debug_retry_needed_v1003], 0
	je .L7a3ae
.L7a2c7:
	mov rsi, qword ptr [rip + game_image_base_v1003]
	mov edi, dword ptr [rip + game_process_pid_v1003]
	mov eax, 153909376
	lea rdx, [rbp - 288]
	mov ecx, 6
	add rsi, rax
	call read_game_memory_81670
	test eax, eax
	jne .L7a354
	movzx edx, word ptr [rbp - 284]
	mov eax, dword ptr [rbp - 288]
	mov ecx, 4067567103
	xor eax, ecx
	xor edx, 327
	or edx, eax
	jne .L7a354
	mov rsi, qword ptr [rip + game_image_base_v1003]
	mov edi, dword ptr [rip + game_process_pid_v1003]
	mov eax, 4198464
	lea rdx, [rbp - 288]
	mov ecx, 16
	add rsi, rax
	call read_game_memory_81670
	test eax, eax
	jne .L7a354
	vmovdqa xmm0, xmmword ptr [rip + startup_block_ab8d70]
	vpxor xmm0, xmm0, xmmword ptr [rbp - 288]
	vptest xmm0, xmm0
	je .L7a47e
.L7a354:
	lea rdi, [rip + a120HzTheGameSC_2]
	jmp .L7a3ef
.L7a360:
	cmp dword ptr [rip + game_version_match_count_v1003], 10
	lea rsi, [rip + aItsDataIsNot01_0]
	jl .L7a39e
	call verify_script_engine_checksums_80200
	lea rsi, [rip + aItsDataIsNot01_0]
	test eax, eax
	je .L7a39e
	call check_game_code_lock_802f0
	call mark_vipatches_applying_85a80
	lea rdi, [rbp - 704]
	call install_entry_hook_93610
	mov rsi, rax
	test rax, rax
	je .L7a404
.L7a39e:
	lea rdi, [rip + a120HzTheGameSC_0]
	xor eax, eax
	call log_printf_7eef0
	jmp .L7a3f4
.L7a3ae:
	call connect_ps5debug_7f570
	test eax, eax
	jne .L7a3cb
	lea rdi, [rbp - 1408]
	call check_debugger_version_93110
	test eax, eax
	je .L7a2c7
.L7a3cb:
	mov edi, dword ptr [rip + ps5debug_socket_v1003]
	call qword ptr [rip + close_ptr]
	lea rdi, [rip + a120HzNoPs5debu]
	mov dword ptr [rip + ps5debug_socket_v1003], 4294967295
	mov byte ptr [rip + is_ps5debug_broken_v1003], 0
.L7a3ef:
	call log_line_7ede0
.L7a3f4:
	mov r12, qword ptr [rip + usleep_ptr]
.L7a3fb:
	mov r13d, dword ptr [rbp - 72]
	jmp .L798a1
.L7a404:
	mov edi, 4
	lea rsi, [rbp - 1968]
	mov dword ptr [rip + output_120hz_state_v1003], 1
	call qword ptr [rip + clock_gettime_ptr]
	movabs rdx, 4835703278458516699
	imul rax, qword ptr [rbp - 1968], 1000
	lea rdi, [rip + a120HzTheGameSC_1]
	mov r8d, ebx
	mulx rcx, rcx, qword ptr [rbp - 1960]
	mov rdx, qword ptr [rip + game_image_base_v1003]
	lea rsi, [rdx + 175401720]
	add rdx, 175414304
	shr rcx, 18
	add rcx, rax
	xor eax, eax
	mov qword ptr [rip + hook_wait_started_at_v1003], rcx
	mov rcx, qword ptr [rbp - 136]
	call log_printf_7eef0
	jmp .L7a3f4
.L7a47e:
	mov rsi, qword ptr [rip + game_image_base_v1003]
	mov edi, dword ptr [rip + game_process_pid_v1003]
	mov eax, 246296576
	lea rdx, [rbp - 1968]
	mov ecx, 8
	mov qword ptr [rbp - 1968], 0
	add rsi, rax
	call read_game_memory_81670
	cmp qword ptr [rbp - 1968], 0
	jne .L7a4fa
	mov rsi, qword ptr [rip + game_image_base_v1003]
	mov edi, dword ptr [rip + game_process_pid_v1003]
	mov eax, 246300288
	lea rdx, [rbp - 288]
	mov ecx, 64
	add rsi, rax
	call read_game_memory_81670
	test eax, eax
	jne .L7a4fa
	vmovdqu ymm0, ymmword ptr [rbp - 288]
	vpor ymm0, ymm0, ymmword ptr [rbp - 256]
	vptest ymm0, ymm0
	je .L7a577
.L7a4fa:
	mov rsi, qword ptr [rip + game_image_base_v1003]
	mov edi, dword ptr [rip + game_process_pid_v1003]
	mov eax, 246296192
	lea rdx, [rbp - 288]
	mov ecx, 64
	add rsi, rax
	mov qword ptr [rip + game_display_settings_address_v1003], rsi
	vzeroupper
	call read_game_memory_81670
	test eax, eax
	jne .L7a545
	vmovdqu ymm0, ymmword ptr [rbp - 288]
	vpor ymm0, ymm0, ymmword ptr [rbp - 256]
	vptest ymm0, ymm0
	je .L7a577
.L7a545:
	mov rdx, qword ptr [rip + game_image_base_v1003]
	lea rdi, [rip + a120HzOtherMods]
	xor eax, eax
	lea rsi, [rdx + 246300288]
	add rdx, 246296192
	mov qword ptr [rip + game_display_settings_address_v1003], rsi
	vzeroupper
	call log_printf_7eef0
	jmp .L7a3f4
.L7a577:
	mov rsi, qword ptr [rip + game_image_base_v1003]
	mov edi, dword ptr [rip + game_process_pid_v1003]
	mov eax, 153916160
	lea rdx, [rip + startup_data_447af80]
	mov ecx, 11520
	add rsi, rax
	vzeroupper
	call read_game_memory_81670
	test eax, eax
	je .L7a5c6
.L7a5a4:
	mov rax, qword ptr [rip + game_image_base_v1003]
	mov ecx, 246300288
	lea rdi, [rip + a120HzNoRoomFor]
	add rax, rcx
	mov qword ptr [rip + game_display_settings_address_v1003], rax
	jmp .L7a3ef
.L7a5c6:
	lea rdi, [rip + startup_data_447af80]
	mov esi, 11024
	mov edx, 137
	call find_free_code_gap_93880
	test eax, eax
	js .L7a5a4
	mov r12d, eax
	call mark_vipatches_applying_85a80
	mov r9, qword ptr [rip + game_image_base_v1003]
	mov rsi, qword ptr [rip + game_display_settings_address_v1003]
	mov eax, r12d
	lea rdi, [rbp - 1968]
	mov edx, 137
	mov dword ptr [rsp], 64
	lea r8, [rax + r9 + 153916160]
	lea rcx, [r9 + 153927184]
	add r9, 246300288
	mov r13, rsi
	sub rsi, r9
	mov qword ptr [rbp - 104], r8
	mov qword ptr [rsp + 8], rsi
	lea rsi, [rip + data_b467d0]
	sete byte ptr [rbp - 96]
	call copy_code_relocated_93910
	cmp r12d, 11024
	sete al
	test byte ptr [rbp - 96], al
	jne .L7a665
	mov rsi, qword ptr [rbp - 104]
	lea rdi, [rip + a120HzAnotherMo]
	mov rdx, r13
	xor eax, eax
	call log_printf_7eef0
.L7a665:
	mov rdi, qword ptr [rbp - 104]
	xor esi, esi
	lea rdx, [rbp - 1968]
	mov ecx, 137
	call patch_game_code_85c50
	test eax, eax
	setns cl
	cmp eax, 2
	setne dl
	test cl, dl
	jne .L7a6a4
	mov rsi, qword ptr [rbp - 104]
	mov edx, eax
	lea rdi, [rip + a120HzCave0xLxN]
	xor eax, eax
	call log_printf_7eef0
	jmp .L7a3f4
.L7a6a4:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	mov rsi, qword ptr [rip + game_display_settings_address_v1003]
	lea rdx, [rbp - 704]
	mov ecx, 64
	call write_game_memory_83b50
	test eax, eax
	jne .L7a7cb
	mov rsi, qword ptr [rip + game_image_base_v1003]
	mov eax, 175401720
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rdx, [rbp - 512]
	mov ecx, 8
	add rsi, rax
	mov rax, qword ptr [rbp - 104]
	mov qword ptr [rbp - 512], rax
	call write_game_memory_83b50
	test eax, eax
	jne .L7a7cb
	mov rsi, qword ptr [rip + game_image_base_v1003]
	mov edi, dword ptr [rip + game_process_pid_v1003]
	mov eax, 175401720
	lea rdx, [rbp - 512]
	mov ecx, 8
	mov qword ptr [rbp - 512], 0
	add rsi, rax
	call read_game_memory_81670
	mov rax, qword ptr [rbp - 104]
	cmp qword ptr [rbp - 512], rax
	jne .L7a7cb
	mov edi, 4
	lea rsi, [rbp - 512]
	mov dword ptr [rip + output_120hz_state_v1003], 1
	call qword ptr [rip + clock_gettime_ptr]
	movabs rdx, 4835703278458516699
	imul rax, qword ptr [rbp - 512], 1000
	lea rdi, [rip + a120HzScevideoo]
	mulx rcx, rcx, qword ptr [rbp - 504]
	mov rsi, qword ptr [rip + game_image_base_v1003]
	mov r8, qword ptr [rbp - 696]
	mov r9, qword ptr [rbp - 688]
	mov rdx, qword ptr [rbp - 104]
	mov dword ptr [rsp], ebx
	shr rcx, 18
	add rcx, rax
	mov eax, 175401720
	mov qword ptr [rip + hook_wait_started_at_v1003], rcx
	mov rcx, qword ptr [rbp - 704]
	add rsi, rax
	xor eax, eax
	call log_printf_7eef0
	jmp .L7a3f4
.L7a7cb:
	lea rdi, [rip + a120HzTheSlotWr]
	jmp .L7a3ef
.L7a7d7:
	lea rdi, [rip + aDataLeonidaMod_1]
	call qword ptr [rip + remove_ptr]
	vmovdqu xmm0, xmmword ptr [rip + block_ab7330]
	mov edi, 9021
	xor esi, esi
	vmovdqa xmmword ptr [rbp - 1968], xmm0
	call open_local_port_socket_92fb0
	mov byte ptr [rbp - 1408], 0
	test eax, eax
	js .L7a938
	mov r15, qword ptr [rip + setsockopt_ptr]
	lea r14, [rbp - 1968]
	mov edi, eax
	mov esi, 65535
	mov edx, 4102
	mov r8d, 16
	mov ebx, eax
	mov rcx, r14
	call r15
	mov edi, ebx
	mov esi, 65535
	mov edx, 4101
	mov rcx, r14
	mov r8d, 16
	call r15
	lea r14, [rip + startup_data_347fa68]
	cmp r14, qword ptr [rip + startup_pointer_a72858]
	je .L7a88e
	lea r15, [rip + startup_data_2dd06f0]
	mov r12, qword ptr [rip + send_ptr]
	sub r14, r15
.L7a870:
	mov edi, ebx
	mov rsi, r15
	mov rdx, r14
	xor ecx, ecx
	call r12
	test rax, rax
	jle .L7a96e
	add r15, rax
	sub r14, rax
	jne .L7a870
.L7a88e:
	mov edi, ebx
	mov esi, 1
	call qword ptr [rip + shutdown_ptr]
	lea rsi, [rbp - 1408]
	mov edx, 199
	mov edi, ebx
	xor ecx, ecx
	call qword ptr [rip + recv_ptr]
	test rax, rax
	jle .L7a8da
	lea rsi, [rip + reject]
	lea rdi, [rbp - 1408]
	mov byte ptr [rbp + rax - 1408], 0
	call qword ptr [rip + strcspn_ptr]
	mov byte ptr [rbp + rax - 1408], 0
.L7a8da:
	mov edi, ebx
	call qword ptr [rip + close_ptr]
	lea r15, [rip + startup_data_355401c]
	jmp .L7addf
.L7a8ee:
	xor ebx, ebx
	cmp qword ptr [rbp - 120], 0
	mov edi, dword ptr [rip + ps5debug_socket_v1003]
	setne bl
	test edi, edi
	js .L7a912
	call qword ptr [rip + close_ptr]
	mov dword ptr [rip + ps5debug_socket_v1003], 4294967295
.L7a912:
	lea rax, [rip + startup_data_355401c]
	mov ecx, dword ptr [rbp - 44]
	lea rdi, [rip + aThisGameIsNot0_0]
	mov dword ptr [rax + 4], ecx
	mov dword ptr [rax + 8], ebx
	call log_line_7ede0
	mov ebx, 64
	jmp .L7c6f9
.L7a938:
	call qword ptr [rip + __error_ptr]
	mov r14d, dword ptr [rax]
	test r14d, r14d
	je .L7addf
.L7a94a:
	mov edi, r14d
	call qword ptr [rip + strerror_ptr]
	mov rdx, rax
	lea rdi, [rip + aPcModsGoodload_0]
	mov esi, 9021
	xor eax, eax
	call log_printf_7eef0
	jmp .L7906d
.L7a96e:
	je .L7adc1
	call qword ptr [rip + __error_ptr]
	mov r14d, dword ptr [rax]
	jmp .L7adc7
.L7a982:
	mov r13, qword ptr [rip + snprintf_ptr]
	lea r12, [rip + aDll_0]
	lea rbx, [rip + aMntUsbDLeonida]
	lea r14, [rbp - 1968]
	xor r15d, r15d
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L7a9b0:
	mov ecx, r15d
	mov r8, r12
	lea rax, [rip + aAsi]
	mov esi, 96
	mov rdi, r14
	mov rdx, rbx
	shr ecx
	test r15b, 1
	cmove r8, rax
	xor eax, eax
	call r13
	mov rdi, r14
	mov esi, 4
	call folder_has_pc_mods_92e00
	test eax, eax
	jne .L79009
	inc r15d
	cmp r15d, 16
	jne .L7a9b0
	lea rsi, [rip + aNoAsiOrDllInDa]
	jmp .L7903f
.L7aa01:
	mov edi, 3
	.byte 0x67,0xe8,0x14,0xca,0xf8,0xff
	mov byte ptr [rip + is_hud_search_logged_v1003], 1
	call find_hud_movie_object_81310
	mov rsi, qword ptr [rip + hud_movie_object_v1003]
	mov edx, dword ptr [rip + hud_movie_child_count_v1003]
	lea rdi, [rip + aInStoryModeHud]
	xor eax, eax
	mov byte ptr [rip + is_hud_search_logged_v1003], 0
	call log_printf_7eef0
	mov edi, dword ptr [rip + game_process_pid_v1003]
	.byte 0x67,0xe8,0x4a,0x90,0xf8,0xff
	mov rbx, rax
	.byte 0x67,0xe8,0x91,0x85,0xf8,0xff
	cmp rbx, rax
	lea rdx, [rip + aNotSandboxed]
	lea rcx, [rip + aSandboxedMenuL]
	lea rdi, [rip + aGameRootDir0xL]
	mov rsi, rbx
	cmove rcx, rdx
	mov rdx, rax
	xor eax, eax
	call log_printf_7eef0
	movzx eax, byte ptr [rip + is_game_code_locked_v1003]
	xor eax, 1
	shl eax, 7
	sub eax, -128
	cmp dword ptr [rip + loader_startup_descriptor_v1003], 0
	mov dword ptr [rbp - 172], eax
	js .L7ae1e
.L7aa9b:
	mov rsi, qword ptr [rip + game_image_base_v1003]
	mov edi, dword ptr [rip + game_process_pid_v1003]
	mov r14d, 175401080
	lea rdx, [rbp - 1408]
	mov ecx, 8
	mov qword ptr [rbp - 1408], 0
	add rsi, r14
	call read_game_memory_81670
	cmp byte ptr [rip + is_ps5debug_broken_v1003], 0
	mov r13, qword ptr [rbp - 1408]
	je .L7acf2
.L7aae1:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rbx, [rbp - 1408]
	vpxor xmm0, xmm0, xmm0
	lea rdx, [rbp - 288]
	mov rsi, r13
	mov byte ptr [rbp - 1376], 0
	mov rcx, rbx
	vmovdqu ymmword ptr [rbp - 1408], ymm0
	vzeroupper
	call find_game_memory_map_80930
	test r13, r13
	je .L7accb
	test byte ptr [rip + is_ps5debug_broken_v1003], 1
	jne .L7accb
	mov r14d, eax
	mov rax, qword ptr [rip + game_image_base_v1003]
	lea rcx, [rax + 153927680]
	cmp r13, rcx
	setb cl
	add rax, 246300672
	cmp r13, rax
	setae al
	or al, cl
	jne .L7ab96
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rdx, [rbp - 1968]
	mov rsi, r13
	mov ecx, 9
	call read_game_memory_81670
	test eax, eax
	jne .L7ab96
	movabs rax, 5933025564067186773
	movzx ecx, byte ptr [rbp - 1960]
	xor rax, qword ptr [rbp - 1968]
	xor rcx, 81
	or rcx, rax
	je .L7b2ee
.L7ab96:
	test r14d, r14d
	js .L7af31
	je .L7abc7
	lea rsi, [rip + needle]
	lea rdi, [rbp - 1408]
	call qword ptr [rip + strstr_ptr]
	xor r12d, r12d
	mov r15d, 0
	test rax, rax
	jne .L7af37
.L7abc7:
	lea rdi, [rip + aAnotherModHook]
	mov rsi, r13
	xor eax, eax
	call log_printf_7eef0
	mov r15d, 1
	mov r12b, 1
	jmp .L7af37
.L7abe6:
	cmp byte ptr [rbp - 1408], 0
	je .L7aef4
	movabs rcx, 3473744480376672336
	movzx eax, word ptr [rbp - 1400]
	xor rcx, qword ptr [rbp - 1408]
	xor rax, 48
	or rax, rcx
	je .L7aee6
	movabs rcx, 3761967147062087760
	movzx eax, word ptr [rbp - 1400]
	xor rcx, qword ptr [rbp - 1408]
	xor rax, 55
	or rax, rcx
	je .L7aee6
	cmp dword ptr [rip + is_game_title_confirmed_v1003], 0
	lea rax, [rbp - 1408]
	mov qword ptr [rbp - 144], rax
	jne .L7aef4
	lea rdi, [rip + aTheRunningGame]
	lea rsi, [rbp - 1408]
	xor eax, eax
	call notify_and_log_7efb0
	mov ebx, 8
	jmp .L7af23
.L7ac77:
	mov esi, 4194304
	add rsi, qword ptr [rip + game_image_base_v1003]
	lea rdi, [rip + aTheConsoleLoad]
	xor eax, eax
	call notify_and_log_7efb0
	mov ebx, 18
	jmp .L7af23
.L7ac9b:
	call read_saved_theme_name_80c20
	lea rdi, [rip + aTheMenuIsAlrea]
.L7aca7:
	lea rsi, [rip + loaded_version_or_theme_name_v1003]
	xor eax, eax
	call notify_and_log_7efb0
	lea rdi, [rip + aExitDLogDataLe]
	mov ebx, 15
	mov esi, 15
	jmp .L7c6f2
.L7accb:
	lea rdi, [rip + aPadInputSlotHo]
	mov rsi, r13
	xor eax, eax
	call notify_and_log_7efb0
.L7acdc:
	lea rdi, [rip + aExitDLogDataLe]
	mov ebx, 12
	mov esi, 12
	jmp .L7c6f2
.L7acf2:
	xor r15d, r15d
	movabs r12, 5933025564067186773
	lea rbx, [rbp - 1408]
.L7ad06:
	mov rax, qword ptr [rip + game_image_base_v1003]
	lea rcx, [rax + 153927680]
	cmp r13, rcx
	jb .L7aae1
	add rax, 246300672
	cmp r13, rax
	jae .L7aae1
	mov edi, dword ptr [rip + game_process_pid_v1003]
	mov rsi, r13
	mov rdx, rbx
	mov ecx, 9
	call read_game_memory_81670
	test eax, eax
	jne .L7aae1
	mov rax, qword ptr [rbp - 1408]
	movzx ecx, byte ptr [rbp - 1400]
	xor rax, r12
	xor rcx, 81
	or rcx, rax
	jne .L7aae1
	mov edi, 50000
	call qword ptr [rip + usleep_ptr]
	mov rsi, qword ptr [rip + game_image_base_v1003]
	mov edi, dword ptr [rip + game_process_pid_v1003]
	mov rdx, rbx
	mov ecx, 8
	mov qword ptr [rbp - 1408], 0
	add rsi, r14
	call read_game_memory_81670
	mov r13, qword ptr [rbp - 1408]
	cmp r15d, 98
	ja .L7aae1
	inc r15d
	test byte ptr [rip + is_ps5debug_broken_v1003], 1
	je .L7ad06
	jmp .L7aae1
.L7adc1:
	mov r14d, 32
.L7adc7:
	lea r15, [rip + startup_data_355401c]
	mov edi, ebx
	call qword ptr [rip + close_ptr]
	test r14d, r14d
	jne .L7a94a
.L7addf:
	cmp byte ptr [rbp - 1408], 0
	lea rax, [rip + byte_a816a4]
	lea rdx, [rip + startup_text_aad87b]
	lea esi, [rip + startup_data_347fa68]
	lea rdi, [rip + aPcModsGoodload_1]
	lea rcx, [rbp - 1408]
	cmove rdx, rax
	sub esi, dword ptr [rip + startup_pointer_a72858]
	xor eax, eax
	call log_printf_7eef0
	jmp .L7906d
.L7ae1e:
	lea rdi, [rip + aDataLeonidaRun]
	mov esi, 514
	mov edx, 438
	xor eax, eax
	call qword ptr [rip + open_ptr]
	mov dword ptr [rip + loader_startup_descriptor_v1003], eax
	test eax, eax
	js .L7b150
	mov edi, eax
	mov esi, 6
	call qword ptr [rip + flock_ptr]
	test eax, eax
	je .L7aa9b
	call qword ptr [rip + __error_ptr]
	xor ebx, ebx
	cmp dword ptr [rax], 35
	jne .L7b1f3
	lea rdi, [rip + aInstallLockGoo]
	xor eax, eax
	call log_printf_7eef0
	mov edi, 100000
	call qword ptr [rip + usleep_ptr]
	mov edi, dword ptr [rip + loader_startup_descriptor_v1003]
	mov esi, 6
	call qword ptr [rip + flock_ptr]
	test eax, eax
	je .L7aa9b
	mov r14, qword ptr [rip + flock_ptr]
	mov ebx, 100
.L7aea9:
	call qword ptr [rip + __error_ptr]
	cmp dword ptr [rax], 35
	jne .L7b1f3
	cmp ebx, 20000
	jae .L7b1f3
	mov edi, 100000
	call r12
	mov edi, dword ptr [rip + loader_startup_descriptor_v1003]
	mov esi, 6
	add ebx, 100
	call r14
	test eax, eax
	jne .L7aea9
	jmp .L7aa9b
.L7aee6:
	lea rax, [rbp - 1408]
	mov qword ptr [rbp - 144], rax
.L7aef4:
	mov rdx, qword ptr [rbp - 144]
	test r13, r13
	lea rax, [rip + aThisVersion]
	lea rsi, [rbp - 1968]
	lea rdi, [rip + aGtaViSSIsNotSu]
	cmove rsi, rax
	xor eax, eax
	call notify_and_log_7efb0
	mov ebx, 9
.L7af23:
	lea rdi, [rip + aExitDLogDataLe]
	mov esi, ebx
	jmp .L7c6f2
.L7af31:
	xor r12d, r12d
	xor r15d, r15d
.L7af37:
	test r14d, r14d
	lea rdx, [rip + aMapUnknown]
	lea rdi, [rip + aPadSlot0xLxS]
	mov rsi, r13
	mov qword ptr [rbp - 120], 0
	cmovg rdx, rbx
	xor eax, eax
	call log_printf_7eef0
	mov esi, 174223040
	add rsi, qword ptr [rip + game_image_base_v1003]
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rdx, [rbp - 1408]
	mov ecx, 8
	mov qword ptr [rbp - 1408], 0
	call read_game_memory_81670
	mov rsi, qword ptr [rip + game_image_base_v1003]
	mov edi, dword ptr [rip + game_process_pid_v1003]
	mov rbx, qword ptr [rbp - 1408]
	lea rdx, [rbp - 1408]
	mov ecx, 8
	mov qword ptr [rbp - 1408], 0
	lea r14, [rsi + 30735344]
	add rsi, 175355536
	call read_game_memory_81670
	mov r8d, 151369200
	add r8, qword ptr [rip + game_image_base_v1003]
	mov rcx, qword ptr [rbp - 1408]
	lea rdi, [rip + aOnacquireSlot0]
	mov rsi, rbx
	mov rdx, r14
	xor eax, eax
	call log_printf_7eef0
	mov rsi, qword ptr [rip + game_image_base_v1003]
	lea rax, [rsi + 30735344]
	cmp rbx, rax
	jne .L7b122
	lea rdi, [rip + aDataLeonidaCon_1]
	lea rsi, [rip + aRb]
	call qword ptr [rip + fopen_ptr]
	test rax, rax
	je .L7b078
	lea rbx, [rbp - 1408]
	vpxor xmm0, xmm0, xmm0
	mov esi, 1
	mov edx, 15
	mov rcx, rax
	mov r14, rax
	mov rdi, rbx
	vmovdqa xmmword ptr [rbp - 1408], xmm0
	call qword ptr [rip + fread_ptr]
	mov rdi, r14
	call qword ptr [rip + fclose_ptr]
	mov rdi, rbx
	xor esi, esi
	xor edx, edx
	call qword ptr [rip + strtol_ptr]
	lea rdi, [rip + aDbgSkipTxtD1Un]
	mov qword ptr [rbp - 120], rax
	mov esi, eax
	xor eax, eax
	call log_printf_7eef0
.L7b078:
	mov esi, 175355536
	add rsi, qword ptr [rip + game_image_base_v1003]
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rdx, [rbp - 1408]
	mov ecx, 8
	mov qword ptr [rbp - 1408], 0
	call read_game_memory_81670
	mov rsi, qword ptr [rip + game_image_base_v1003]
	lea rax, [rsi + 151369200]
	cmp qword ptr [rbp - 1408], rax
	sete al
	test byte ptr [rbp - 120], 4
	sete r14b
	and r14b, al
	jne .L7b0e3
	add rsi, 175355536
	lea rdi, [rip + aConflictWithAn]
	xor eax, eax
	inc r15d
	call log_printf_7eef0
.L7b0e3:
	mov edi, 2097152
	call apply_saved_vipatches_81180
	cmp byte ptr [rip + is_game_code_locked_v1003], 0
	mov byte ptr [rbp - 112], r14b
	je .L7b174
	cmp byte ptr [rip + is_ps5debug_broken_v1003], 1
	je .L7b45f
	lea rax, [rip + byte_a816a4]
	mov qword ptr [rbp - 88], 0
	mov qword ptr [rbp - 304], rax
	jmp .L7b46b
.L7b122:
	add rsi, 174223040
	lea rdi, [rip + aConflictWithAn_0]
	mov rdx, rbx
	xor eax, eax
	call notify_and_log_7efb0
.L7b13a:
	lea rdi, [rip + aExitDLogDataLe]
	mov ebx, 11
	mov esi, 11
	jmp .L7c6f2
.L7b150:
	call qword ptr [rip + __error_ptr]
	mov edi, dword ptr [rax]
	call qword ptr [rip + strerror_ptr]
	mov rsi, rax
	lea rdi, [rip + aInstallLockNoF]
	xor eax, eax
	call log_printf_7eef0
	jmp .L7aa9b
.L7b174:
	mov esi, 117018331
	add rsi, qword ptr [rip + game_image_base_v1003]
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rdx, [rbp - 1968]
	mov ecx, 5
	mov byte ptr [rbp - 1964], 0
	mov dword ptr [rbp - 1968], 0
	call read_game_memory_81670
	mov rsi, qword ptr [rip + game_image_base_v1003]
	movsxd rax, dword ptr [rbp - 1967]
	lea rbx, [rsi + rax + 117018336]
	movzx eax, byte ptr [rbp - 1968]
	lea rdx, [rsi + 4198464]
	cmp eax, 232
	sete cl
	cmp rbx, rdx
	sete dl
	test cl, dl
	je .L7b20e
	mov rax, rsi
	xor r14d, r14d
	add rax, 117018331
	mov qword ptr [rbp - 88], rax
	jmp .L7b3a3
.L7b1f3:
	call qword ptr [rip + __error_ptr]
	cmp dword ptr [rax], 35
	jne .L7b2ae
	lea rsi, [rip + aStillTaken]
	jmp .L7b2bf
.L7b20e:
	cmp eax, 232
	je .L7b301
	cmp eax, 233
	jne .L7b36e
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rdx, [rbp - 1408]
	mov rsi, rbx
	mov ecx, 5
	mov byte ptr [rbp - 1404], 0
	mov dword ptr [rbp - 1408], 0
	call read_game_memory_81670
	cmp byte ptr [rbp - 1408], -24
	mov rsi, qword ptr [rip + game_image_base_v1003]
	jne .L7b37f
	movsxd rax, dword ptr [rbp - 1407]
	lea rcx, [rsi + 4198464]
	lea rax, [rbx + rax + 5]
	cmp rax, rcx
	jne .L7b37f
	lea rax, [rsi + 153917440]
	lea rdx, [rip + aViPatchNoCloth]
	lea rcx, [rip + aAnotherModSDet]
	mov qword ptr [rbp - 88], rbx
	cmp rbx, rax
	cmove rcx, rdx
	xor r14d, r14d
	mov qword ptr [rbp - 304], rcx
	jmp .L7b3a3
.L7b2ae:
	call qword ptr [rip + __error_ptr]
	mov edi, dword ptr [rax]
	call qword ptr [rip + strerror_ptr]
	mov rsi, rax
.L7b2bf:
	lea rdi, [rip + aInstallLockSAf]
	mov edx, ebx
	xor eax, eax
	call log_printf_7eef0
	mov edi, dword ptr [rip + loader_startup_descriptor_v1003]
	test edi, edi
	js .L7b2df
	call qword ptr [rip + close_ptr]
.L7b2df:
	mov dword ptr [rip + loader_startup_descriptor_v1003], 4294967295
	jmp .L7aa9b
.L7b2ee:
	lea rdi, [rip + aAnotherModLoad]
.L7b2f5:
	xor eax, eax
	call notify_and_log_7efb0
	jmp .L7acdc
.L7b301:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rdx, [rbp - 1408]
	mov rsi, rbx
	mov ecx, 9
	mov byte ptr [rbp - 1400], 0
	mov qword ptr [rbp - 1408], 0
	call read_game_memory_81670
	movabs rax, 6845471434560896855
	movzx ecx, byte ptr [rbp - 1400]
	xor rax, qword ptr [rbp - 1408]
	mov rsi, qword ptr [rip + game_image_base_v1003]
	lea r14, [rip + aCallRedirected]
	mov qword ptr [rbp - 88], 0
	xor rcx, 233
	or rcx, rax
	lea rcx, [rip + aOldLeonidaHook]
	jmp .L7b39f
.L7b36e:
	lea r14, [rip + aCodeChangedByU]
	mov qword ptr [rbp - 88], 0
	jmp .L7b3a3
.L7b37f:
	lea rax, [rsi + 153917440]
	lea rcx, [rip + aViPatchNoCloth]
	lea r14, [rip + aUnknownDetour]
	mov qword ptr [rbp - 88], 0
	cmp rbx, rax
.L7b39f:
	cmove r14, rcx
.L7b3a3:
	movzx edx, byte ptr [rbp - 1968]
	movzx ecx, byte ptr [rbp - 1967]
	movzx r8d, byte ptr [rbp - 1966]
	movzx r9d, byte ptr [rbp - 1965]
	movzx eax, byte ptr [rbp - 1964]
	add rsi, 117018331
	test r14, r14
	je .L7b425
	mov dword ptr [rsp], eax
	lea rdi, [rip + aPpidSite0xLx02]
	xor eax, eax
	mov qword ptr [rsp + 16], r14
	mov qword ptr [rsp + 8], rbx
	call log_printf_7eef0
	cmp byte ptr [rip + is_ps5debug_broken_v1003], 0
	jne .L7b45f
	mov esi, 117018331
	add rsi, qword ptr [rip + game_image_base_v1003]
	inc r15d
	lea rdi, [rip + aOptionsWillDoN_1]
	mov rdx, r14
	xor eax, eax
	mov dword ptr [rbp - 44], r15d
	call log_printf_7eef0
	mov rbx, qword ptr [rbp - 304]
	jmp .L7b495
.L7b425:
	mov r10, qword ptr [rbp - 304]
	lea rdi, [rip + aOriginal]
	mov dword ptr [rsp], eax
	mov qword ptr [rsp + 8], rbx
	cmp byte ptr [r10], 0
	cmovne rdi, r10
	xor eax, eax
	mov qword ptr [rsp + 16], rdi
	lea rdi, [rip + aPpidSite0xLx02]
	call log_printf_7eef0
	cmp byte ptr [rip + is_ps5debug_broken_v1003], 0
	je .L7b46b
.L7b45f:
	lea rdi, [rip + aLostTheConnect]
	jmp .L7c6da
.L7b46b:
	mov rbx, qword ptr [rbp - 304]
	cmp byte ptr [rbx], 0
	je .L7b491
	inc r15d
	lea rdi, [rip + aScriptHookChai]
	mov rsi, rbx
	xor eax, eax
	mov dword ptr [rbp - 44], r15d
	call log_printf_7eef0
	jmp .L7b495
.L7b491:
	mov dword ptr [rbp - 44], r15d
.L7b495:
	lea rsi, [rip + data_10ea3c8]
	mov rax, rsi
	sub rax, qword ptr [rip + pointer_a72bc0]
	cmp rax, 64
	jb .L7b767
	lea r8, [rip + data_e1bac0]
	cmp dword ptr [r8], 1179403647
	jne .L7b767
	cmp byte ptr [r8 + 4], 2
	jne .L7b767
	cmp word ptr [r8 + 54], 56
	jne .L7b767
	cmp word ptr [r8 + 58], 64
	jne .L7b767
	movzx ecx, word ptr [r8 + 56]
	mov rdx, qword ptr [r8 + 32]
	test rcx, rcx
	mov qword ptr [rbp - 160], rcx
	mov qword ptr [rbp - 72], rdx
	sete cl
	sub rsi, r8
	cmp rdx, rsi
	seta dl
	or dl, cl
	jne .L7b767
	imul rcx, qword ptr [rbp - 160], 56
	mov rdx, rax
	sub rdx, qword ptr [rbp - 72]
	mov rdi, qword ptr [r8 + 40]
	mov qword ptr [rbp - 104], rdi
	cmp rcx, rdx
	seta dl
	cmp rdi, rax
	seta dil
	or dil, dl
	jne .L7b767
	mov rdi, rax
	movzx edx, word ptr [r8 + 60]
	sub rdi, qword ptr [rbp - 104]
	mov qword ptr [rbp - 144], rdx
	shl edx, 6
	cmp rdx, rdi
	ja .L7b767
	mov rdx, qword ptr [rbp - 72]
	mov qword ptr [rbp - 304], rbx
	xor ebx, ebx
	xor edi, edi
	lea r15, [r8 + rdx]
	lea rdx, [r8 + rdx + 40]
	jmp .L7b588
.L7b578:
	cmp r8, rbx
	cmova rbx, r8
.L7b57f:
	add rdi, 56
	cmp rcx, rdi
	je .L7b5cb
.L7b588:
	cmp dword ptr [rdx + rdi - 40], 1
	jne .L7b57f
	mov r10, rax
	sub r10, qword ptr [rdx + rdi - 32]
	mov r9, qword ptr [rdx + rdi - 8]
	mov r8, qword ptr [rdx + rdi]
	setb r11b
	cmp r9, r8
	ja .L7b767
	test r11b, r11b
	jne .L7b767
	cmp r9, r10
	ja .L7b767
	add r8, qword ptr [rdx + rdi - 24]
	jae .L7b578
	jmp .L7b767
.L7b5cb:
	lea rdi, [rip + data_e1bac0]
	lea rdx, [rbp - 544]
	call compute_sha256_81970
	mov eax, 3
	mov ecx, 2654435769
	lea rdx, [rip + startup_data_b46970]
	lea rdi, [rbp - 704]
.L7b5f6:
	mov esi, eax
	add rax, 5
	and esi, 15
	mov esi, dword ptr [rdx + 4*rsi]
	xor esi, ecx
	add ecx, 2654435769
	xor esi, 1936287598
	mov dword ptr [rdi], esi
	add rdi, 4
	cmp rax, 83
	jne .L7b5f6
	lea rdi, [rbp - 640]
	call decode_hidden_32_bytes_819d0
	xor esi, esi
	xor edx, edx
	lea rax, [rip + startup_data_b35d80]
	lea rcx, [rbp - 704]
.L7b63a:
	movzx edi, byte ptr [rax + rdx]
	xor dil, byte ptr [rcx + rdx]
	inc rdx
	movzx edi, dil
	or edi, esi
	mov esi, edi
	cmp rdx, 64
	jne .L7b63a
	test edi, edi
	je .L7b680
	lea rdi, [rbp - 704]
	lea rsi, [rbp - 544]
	lea rdx, [rbp - 640]
	.byte 0x67,0xe8,0x7e,0x2b,0x07,0x00
	cmp eax, 1
	sete al
	mov dword ptr [rbp - 136], eax
	jmp .L7b68a
.L7b680:
	mov dword ptr [rbp - 136], 0
.L7b68a:
	lea rdi, [rbp - 1968]
	call read_menu_seal_record_81a40
	mov ecx, 0
	xor r14d, r14d
	mov qword ptr [rbp - 96], rcx
	test eax, eax
	jne .L7b6be
	lea rdi, [rbp - 1968]
	mov rsi, rbx
	call verify_menu_seal_record_81b80
	test eax, eax
	sete al
	mov qword ptr [rbp - 96], rax
.L7b6be:
	xor edx, edx
	lea rax, [rip + startup_data_b35dc0]
	lea rcx, [rbp - 544]
.L7b6ce:
	movzx esi, byte ptr [rax + rdx]
	xor sil, byte ptr [rcx + rdx]
	inc rdx
	movzx esi, sil
	or r14d, esi
	cmp rdx, 32
	jne .L7b6ce
	xor eax, eax
	lea rcx, [rip + startup_data_36871f8]
.L7b6ef:
	movzx edx, byte ptr [rax + rcx]
	mov byte ptr [rbp + rax - 608], dl
	inc rax
	cmp rax, 56
	jne .L7b6ef
	cmp dword ptr [rbp - 608], 1195463756
	jne .L7b740
	xor edi, edi
	xor edx, edx
	lea rax, [rbp - 584]
	lea rcx, [rbp - 544]
.L7b721:
	movzx esi, byte ptr [rax + rdx]
	xor sil, byte ptr [rcx + rdx]
	inc rdx
	movzx esi, sil
	or esi, edi
	mov edi, esi
	cmp rdx, 32
	jne .L7b721
	or esi, r14d
	mov r14d, esi
.L7b740:
	mov eax, dword ptr [rbp - 136]
	mov rcx, qword ptr [rbp - 96]
	xor al, 1
	xor cl, 1
	movzx eax, al
	movzx ecx, cl
	lea eax, [rax + 2*rcx]
	xor ecx, ecx
	test r14d, r14d
	setne cl
	lea eax, [rax + 4*rcx]
	test eax, eax
	je .L7b78b
.L7b767:
	lea rdi, [rip + aLoaderErrorE31]
.L7b76e:
	xor eax, eax
	call notify_and_log_7efb0
.L7b775:
	lea rdi, [rip + aExitDLogDataLe]
	mov ebx, 6
	mov esi, 6
	jmp .L7c6f2
.L7b78b:
	xor eax, eax
	mov eax, eax
	movabs rcx, -7046029254386353131
	xor ebx, ebx
	imul rcx, rax
	mov rax, qword ptr [rbp - 160]
	mov qword ptr [rbp - 400], rcx
	jmp .L7b7b8
.L7b7af:
	add r15, 56
	dec rax
	je .L7b7cf
.L7b7b8:
	cmp dword ptr [r15], 1
	jne .L7b7af
	mov rcx, qword ptr [r15 + 40]
	add rcx, qword ptr [r15 + 16]
	cmp rcx, rbx
	cmova rbx, rcx
	jmp .L7b7af
.L7b7cf:
	add ebx, 16383
	and ebx, 4294950912
	cmp qword ptr [rbp - 144], 0
	je .L7b8d9
	lea rax, [rip + data_e1bac0]
	add rax, qword ptr [rbp - 104]
	mov ecx, ebx
	xor edx, edx
	jmp .L7b80a
.L7b7fa:
	inc rdx
	cmp rdx, qword ptr [rbp - 144]
	je .L7b8d9
.L7b80a:
	mov rdi, rdx
	shl rdi, 6
	mov r8d, dword ptr [rax + rdi + 4]
	mov rsi, qword ptr [rax + rdi + 24]
	mov rdi, qword ptr [rax + rdi + 32]
	cmp r8d, 4
	je .L7b89c
	cmp r8d, 19
	jne .L7b7fa
	cmp rdi, 8
	jb .L7b7fa
	add rsi, qword ptr [rip + pointer_a72bc0]
	mov r11d, 8
	xor r8d, r8d
	xor r9d, r9d
	jmp .L7b860
.L7b847:
	add r10, 8
	mov r8, r10
	cmp r10, rcx
	ja .L7b8fb
.L7b857:
	lea r11, [r9 + 8]
	cmp r11, rdi
	ja .L7b7fa
.L7b860:
	mov r10, qword ptr [rsi + r9]
	mov r9, r11
	test r10b, 1
	je .L7b847
	lea r11, [r8 + 8]
	mov r14d, 1
	jmp .L7b886
.L7b879:
	inc r14
	add r11, 8
	cmp r14, 64
	je .L7b893
.L7b886:
	bt r10, r14
	jae .L7b879
	cmp r11, rcx
	jbe .L7b879
	jmp .L7b8fb
.L7b893:
	add r8, 504
	jmp .L7b857
.L7b89c:
	add rdi, rsi
	cmp rsi, rdi
	jae .L7b7fa
.L7b8a8:
	lea r8, [rip + data_e1bac0]
	cmp dword ptr [r8 + rsi + 8], 8
	jne .L7b907
	lea r8, [rip + data_e1bac0]
	mov r8, qword ptr [r8 + rsi]
	add r8, 8
	cmp r8, rcx
	ja .L7b907
	add rsi, 24
	cmp rsi, rdi
	jb .L7b8a8
	jmp .L7b7fa
.L7b8d9:
	cmp ebx, 16777217
	jb .L7b913
	lea rdi, [rip + aMenuImage0xXIs]
	mov esi, ebx
	mov edx, 16777216
	xor eax, eax
	call notify_and_log_7efb0
	jmp .L7b775
.L7b8fb:
	lea rdi, [rip + aMenuImageHasAB]
	jmp .L7b76e
.L7b907:
	lea rdi, [rip + aMenuImageHasAn]
	jmp .L7b76e
.L7b913:
	lea rdi, [rip + a1jfxlrvzisc]
	call resolve_game_symbol_81dd0
	lea rdi, [rip + aEjekcanqnq0]
	mov r14, rax
	call resolve_game_symbol_81dd0
	lea rdi, [rip + aO5uedpnOy]
	mov qword ptr [rbp - 328], rax
	call resolve_game_symbol_81dd0
	mov qword ptr [rbp - 440], rax
	mov qword ptr [rbp - 432], r14
	test r14, r14
	je .L7bbfb
	cmp qword ptr [rbp - 328], 0
	setne al
	cmp qword ptr [rbp - 440], 0
	setne cl
	test al, cl
	jne .L7b97e
	lea rdi, [rip + aWarnNoConsoleC]
	call log_line_7ede0
.L7b97e:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rdx, [rip + a1g3lf1gg1k8]
	mov esi, 1
	.byte 0x67,0xe8,0xaa,0x7a,0xf8,0xff
	test rax, rax
	jne .L7b9b3
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rdx, [rip + a1g3lf1gg1k8]
	mov esi, 8193
	.byte 0x67,0xe8,0x8d,0x7a,0xf8,0xff
.L7b9b3:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	xor ecx, ecx
	test rax, rax
	lea rdx, [rip + a4wsze92bhli]
	mov esi, 1
	mov qword ptr [rbp - 512], rax
	sete cl
	mov dword ptr [rbp - 168], ecx
	.byte 0x67,0xe8,0x60,0x7a,0xf8,0xff
	test rax, rax
	jne .L7b9fd
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rdx, [rip + a4wsze92bhli]
	mov esi, 8193
	.byte 0x67,0xe8,0x43,0x7a,0xf8,0xff
.L7b9fd:
	cmp rax, 1
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rdx, [rip + aUk2tl2dwuns]
	mov esi, 1
	mov qword ptr [rbp - 504], rax
	adc dword ptr [rbp - 168], 0
	.byte 0x67,0xe8,0x19,0x7a,0xf8,0xff
	test rax, rax
	jne .L7ba44
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rdx, [rip + aUk2tl2dwuns]
	mov esi, 8193
	.byte 0x67,0xe8,0xfc,0x79,0xf8,0xff
.L7ba44:
	cmp rax, 1
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rdx, [rip + a1Lflmrfxxm]
	mov esi, 1
	mov qword ptr [rbp - 496], rax
	adc dword ptr [rbp - 168], 0
	.byte 0x67,0xe8,0xd2,0x79,0xf8,0xff
	test rax, rax
	jne .L7ba8b
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rdx, [rip + a1Lflmrfxxm]
	mov esi, 8193
	.byte 0x67,0xe8,0xb5,0x79,0xf8,0xff
.L7ba8b:
	cmp rax, 1
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rdx, [rip + a52ncyu9Leo]
	mov esi, 1
	mov qword ptr [rbp - 488], rax
	adc dword ptr [rbp - 168], 0
	.byte 0x67,0xe8,0x8b,0x79,0xf8,0xff
	test rax, rax
	jne .L7bad2
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rdx, [rip + a52ncyu9Leo]
	mov esi, 8193
	.byte 0x67,0xe8,0x6e,0x79,0xf8,0xff
.L7bad2:
	cmp rax, 1
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rdx, [rip + aOib76f12fk]
	mov esi, 1
	mov qword ptr [rbp - 480], rax
	adc dword ptr [rbp - 168], 0
	.byte 0x67,0xe8,0x44,0x79,0xf8,0xff
	test rax, rax
	jne .L7bb19
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rdx, [rip + aOib76f12fk]
	mov esi, 8193
	.byte 0x67,0xe8,0x27,0x79,0xf8,0xff
.L7bb19:
	cmp rax, 1
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rdx, [rip + aCg4srz6tkbu]
	mov esi, 1
	mov qword ptr [rbp - 472], rax
	adc dword ptr [rbp - 168], 0
	.byte 0x67,0xe8,0xfd,0x78,0xf8,0xff
	test rax, rax
	jne .L7bb60
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rdx, [rip + aCg4srz6tkbu]
	mov esi, 8193
	.byte 0x67,0xe8,0xe0,0x78,0xf8,0xff
.L7bb60:
	cmp rax, 1
	lea rdi, [rip + game_memory_lock_v1003]
	mov qword ptr [rbp - 464], rax
	adc dword ptr [rbp - 168], 0
	call qword ptr [rip + pthread_mutex_lock_ptr]
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rsi, [rip + aLibscepadSprx]
	lea rdx, [rbp - 404]
	mov dword ptr [rbp - 404], 0
	.byte 0x67,0xe8,0xad,0x76,0xf8,0xff
	mov esi, dword ptr [rbp - 404]
	test eax, eax
	sete al
	test esi, esi
	setne cl
	and cl, al
	cmp cl, 1
	jne .L7bc07
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rdx, [rip + aQ1chnfgycli]
	.byte 0x67,0xe8,0x73,0x78,0xf8,0xff
	lea rdi, [rip + game_memory_lock_v1003]
	mov r14, rax
	call qword ptr [rip + pthread_mutex_unlock_ptr]
	test r14, r14
	lea rax, [rip + aTapsShorterTha]
	lea rdx, [rip + byte_a816a4]
	mov qword ptr [rbp - 424], r14
	cmove rdx, rax
	jmp .L7bc26
.L7bbfb:
	lea rdi, [rip + aCouldNotResolv]
	jmp .L7c6da
.L7bc07:
	lea rdi, [rip + game_memory_lock_v1003]
	call qword ptr [rip + pthread_mutex_unlock_ptr]
	lea rdx, [rip + aTapsShorterTha]
	mov qword ptr [rbp - 424], 0
.L7bc26:
	mov rsi, qword ptr [rbp - 424]
	lea rdi, [rip + aScepadreadInGa]
	xor eax, eax
	call log_printf_7eef0
	lea rdi, [rip + aKcLeeiyakc]
	call resolve_game_symbol_81dd0
	lea rdi, [rip + aUqdgjxa5yum]
	mov qword ptr [rbp - 64], rax
	call resolve_game_symbol_81dd0
	mov qword ptr [rbp - 184], rax
	mov eax, dword ptr [rbp - 168]
	mov r8, qword ptr [rbp - 512]
	mov r9, qword ptr [rbp - 504]
	mov rsi, qword ptr [rbp - 432]
	mov rdx, qword ptr [rbp - 328]
	mov rcx, qword ptr [rbp - 440]
	lea rdi, [rip + aLibkernelInGam]
	mov dword ptr [rsp], eax
	xor eax, eax
	call log_printf_7eef0
	mov edi, dword ptr [rip + game_process_pid_v1003]
	movabs r14, 627065225216
	vpxor xmm0, xmm0, xmm0
	lea rcx, [rbp - 1408]
	xor edx, edx
	mov byte ptr [rbp - 1376], 0
	lea rsi, [r14 + 4194304]
	vmovdqu ymmword ptr [rbp - 1408], ymm0
	mov qword ptr [rbp - 448], rsi
	vzeroupper
	call find_game_memory_map_80930
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rdx, [rbp - 288]
	mov rsi, r14
	mov ecx, 8
	mov r15d, eax
	mov qword ptr [rbp - 288], 0
	call read_game_memory_81670
	movabs rax, 3624357859683418690
	cmp qword ptr [rbp - 288], rax
	je .L7bd3d
	test r15d, r15d
	jle .L7bd4e
	movabs rax, 5575848217648522572
	mov ecx, dword ptr [rbp - 1400]
	xor rax, qword ptr [rbp - 1408]
	xor rcx, 7695973
	or rcx, rax
	je .L7bd4e
.L7bd3d:
	call read_saved_theme_name_80c20
	lea rdi, [rip + aTheMenuIsAlrea_0]
	jmp .L7aca7
.L7bd4e:
	cmp qword ptr [rbp - 64], 0
	lea eax, [rbx + 32768]
	mov dword ptr [rbp - 416], eax
	mov dword ptr [rip + menu_system_memory_size_v1003], eax
	setne al
	cmp qword ptr [rbp - 184], 0
	setne cl
	test al, cl
	jne .L7bda6
	cmp qword ptr [rbp - 64], 0
	lea rax, [rip + aMunmap_0]
	lea rsi, [rip + aScekernelmapna]
	lea rdi, [rip + aSystemMemoryTh]
	mov dword ptr [rip + menu_install_stage_v1003], 1
	cmovne rsi, rax
	xor eax, eax
	call log_printf_7eef0
.L7bda6:
	lea rdi, [rip + aDataLeonidaCon_2]
	call read_counter_file_81e20
	cmp ebx, 2097153
	mov r14d, eax
	setae r15b
	test eax, eax
	je .L7be08
	cmp ebx, 2097153
	lea rax, [rip + byte_a816a4]
	lea rdx, [rip + aTheOldWay]
	lea rdi, [rip + aSystemMemoryTh_0]
	mov esi, r14d
	cmovae rdx, rax
	xor eax, eax
	xor r15d, r15d
	call log_printf_7eef0
	cmp ebx, 2097153
	jb .L7be08
	lea rdi, [rip + aTheGameClosedT]
	xor eax, eax
	call notify_and_log_7efb0
	mov r15b, 1
.L7be08:
	test r14d, r14d
	mov eax, dword ptr [rip + menu_install_stage_v1003]
	sete cl
	or r15b, byte ptr [rip + is_game_code_locked_v1003]
	test eax, eax
	jne .L7be47
	or cl, r15b
	test cl, 1
	je .L7be47
	mov edi, dword ptr [rip + menu_system_memory_size_v1003]
	call check_free_system_memory_81e90
	test eax, eax
	sete cl
	and cl, r15b
	cmp cl, 1
	jne .L7be6e
	mov eax, dword ptr [rip + menu_install_stage_v1003]
	jmp .L7be51
.L7be47:
	test r15b, 1
	je .L7bef9
.L7be51:
	dec eax
	cmp eax, 5
	ja .L7c950
	mov eax, eax
.L7be5e:
	lea rcx, [rip + startup_pointer_a3a450]
	mov rsi, qword ptr [rcx + 8*rax]
	jmp .L7c957
.L7be6e:
	mov rdx, qword ptr [rbp - 56]
	movabs rsi, 627065225216
	test rdx, rdx
	setne cl
	cmove rsi, rdx
	mov qword ptr [rbp - 392], rcx
	mov qword ptr [rbp - 296], rsi
	test eax, eax
	je .L7bf1f
	mov rax, qword ptr [rbp - 184]
	mov ecx, dword ptr [rip + menu_system_memory_size_v1003]
	lea rdi, [rip + aDataLeonidaCon_2]
	mov qword ptr [rip + long_4460df8], r13
	mov qword ptr [rip + rollback_pending_value_v1003], rax
	mov dword ptr [rip + rollback_memory_size_v1003], ecx
	call increment_counter_file_81f90
	mov rdi, r13
	call prepare_one_shot_call_82040
	test eax, eax
	je .L7c08e
	mov qword ptr [rbp - 64], 0
	mov qword ptr [rbp - 152], 0
	mov qword ptr [rbp - 80], 0
	jmp .L7c226
.L7bef9:
	mov rcx, qword ptr [rbp - 56]
	movabs rdx, 627065225216
	test rcx, rcx
	setne al
	cmovne rcx, rdx
	mov qword ptr [rbp - 392], rax
	mov qword ptr [rbp - 296], rcx
.L7bf1f:
	mov ecx, dword ptr [rbp - 416]
	mov edi, dword ptr [rip + game_process_pid_v1003]
	mov eax, 2097152
	mov esi, 16384
	mov edx, 16384
	cmp ecx, 2097152
	cmovb eax, ecx
	mov dword ptr [rip + menu_system_memory_size_v1003], eax
	call allocate_game_memory_83030
	cmp rax, 16384
	movabs rcx, -1099511611393
	mov qword ptr [rbp - 80], rax
	setb dl
	test rax, rcx
	setne cl
	or cl, dl
	jne .L7bf9a
	mov edi, dword ptr [rip + game_process_pid_v1003]
	mov esi, 32768
	mov edx, 65536
	call allocate_game_memory_83030
	mov qword ptr [rbp - 152], rax
	mov al, 1
	mov qword ptr [rbp - 64], 0
	mov dword ptr [rbp - 56], eax
	jmp .L7bfc0
.L7bf9a:
	mov al, 1
	mov qword ptr [rbp - 64], 0
	mov qword ptr [rbp - 152], 0
	mov dword ptr [rbp - 56], eax
	cmp qword ptr [rbp - 80], 16384
	jb .L7c2ae
.L7bfc0:
	mov rcx, qword ptr [rbp - 80]
	movabs rax, -1099511611393
	mov r14, rcx
	and r14, rax
	setne al
	cmp rcx, 16384
	sete cl
	or r12b, byte ptr [rbp - 392]
	xor r15d, r15d
	or cl, al
	mov al, 1
	or r12b, cl
	test r12b, 1
	jne .L7c2b7
	test byte ptr [rip + is_game_code_locked_v1003], 1
	jne .L7c2b7
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea r14, [rbp - 1408]
	vpxor xmm0, xmm0, xmm0
	lea rdx, [rbp - 288]
	mov esi, 16384
	mov dword ptr [rbp - 288], 0
	mov byte ptr [rbp - 1376], 0
	mov rcx, r14
	vmovdqu ymmword ptr [rbp - 1408], ymm0
	vzeroupper
	call find_game_memory_map_80930
	mov edx, dword ptr [rbp - 288]
	mov rcx, qword ptr [rbp - 80]
	mov r8, qword ptr [rbp - 152]
	test eax, eax
	lea rsi, [rip + aUnmapped]
	lea rdi, [rip + aLowGapTakenByT]
	cmovg rsi, r14
	xor eax, eax
	xor r14d, r14d
	call log_printf_7eef0
	mov r15b, 1
	mov al, 1
	mov qword ptr [rbp - 392], 0
	jmp .L7c2b7
.L7c08e:
	cmp byte ptr [rip + is_game_code_locked_v1003], 0
	mov rdi, qword ptr [rbp - 64]
	mov rsi, qword ptr [rbp - 184]
	mov eax, 2415919104
	mov r14d, 16384
	mov ecx, 16384
	cmovne r14, rax
	mov rdx, r14
	call allocate_game_system_memory_82810
	mov qword ptr [rip + menu_control_memory_v1003], rax
	mov qword ptr [rbp - 80], rax
	test rax, rax
	je .L7c126
	mov rdi, qword ptr [rbp - 64]
	mov rsi, qword ptr [rbp - 184]
	add r14, 16384
	mov ecx, 65536
	mov rdx, r14
	call allocate_game_system_memory_82810
	mov qword ptr [rip + menu_code_memory_v1003], rax
	mov qword ptr [rbp - 152], rax
	test rax, rax
	je .L7c13a
	cmp qword ptr [rbp - 56], 0
	jne .L7c13a
	mov rdi, qword ptr [rbp - 64]
	mov rsi, qword ptr [rbp - 184]
	mov ecx, 16384
	movabs rdx, 627065225216
	call allocate_game_system_memory_82810
	jmp .L7c141
.L7c126:
	mov rax, qword ptr [rbp - 296]
	mov qword ptr [rbp - 152], 0
	jmp .L7c141
.L7c13a:
	mov rax, qword ptr [rbp - 296]
.L7c141:
	mov qword ptr [rbp - 320], rax
	movabs rax, 627065225216
	cmp qword ptr [rbp - 320], rax
	jne .L7c185
	mov ecx, dword ptr [rip + rollback_memory_size_v1003]
	mov rdi, qword ptr [rbp - 64]
	mov rsi, qword ptr [rbp - 184]
	lea rdx, [rax + 4194304]
	call allocate_game_system_memory_82810
	mov qword ptr [rbp - 64], rax
	mov qword ptr [rip + menu_image_address_v1003], rax
	jmp .L7c18d
.L7c185:
	mov qword ptr [rbp - 64], 0
.L7c18d:
	cmp qword ptr [rbp - 64], 0
	jne .L7c213
	test byte ptr [rip + is_ps5debug_broken_v1003], 1
	jne .L7c213
	mov r14, qword ptr [rbp - 184]
	mov rsi, qword ptr [rbp - 80]
	mov edx, 16384
	mov rdi, r14
	call release_game_system_memory_82a60
	mov rsi, qword ptr [rbp - 152]
	mov edx, 65536
	mov rdi, r14
	call release_game_system_memory_82a60
	cmp qword ptr [rbp - 56], 0
	jne .L7c1e8
	mov rdi, qword ptr [rbp - 184]
	mov rsi, qword ptr [rbp - 320]
	mov edx, 16384
	call release_game_system_memory_82a60
.L7c1e8:
	mov qword ptr [rip + menu_code_memory_v1003], 0
	mov qword ptr [rip + menu_control_memory_v1003], 0
	mov qword ptr [rbp - 152], 0
	mov qword ptr [rbp - 80], 0
	jmp .L7c221
.L7c213:
	mov rax, qword ptr [rbp - 320]
	mov qword ptr [rbp - 296], rax
.L7c221:
	call remove_one_shot_call_82ac0
.L7c226:
	xor edi, edi
	call find_game_process_id_7f0c0
	cmp eax, -2
	je .L7c23e
	cmp eax, dword ptr [rip + game_process_pid_v1003]
	jne .L7c6ad
.L7c23e:
	lea rdi, [rip + aDataLeonidaCon_2]
	call qword ptr [rip + remove_ptr]
	cmp byte ptr [rip + is_ps5debug_broken_v1003], 1
	jne .L7c28e
	call roll_back_game_changes_82ce0
	xor edi, edi
	call find_game_process_id_7f0c0
	mov r14d, dword ptr [rip + game_process_pid_v1003]
	mov ebx, eax
	lea rdi, [rip + aTheStepThatFai]
	xor eax, eax
	call log_printf_7eef0
	cmp ebx, -2
	je .L7c6d3
	cmp ebx, r14d
	jne .L7c6ad
	jmp .L7c6d3
.L7c28e:
	cmp qword ptr [rbp - 64], 0
	je .L7c793
	mov dword ptr [rbp - 56], 0
	cmp qword ptr [rbp - 80], 16384
	jae .L7bfc0
.L7c2ae:
	mov r14, qword ptr [rbp - 80]
	xor r15d, r15d
	xor eax, eax
.L7c2b7:
	xor edx, edx
	test r14, r14
	mov ecx, 0
	mov rdi, qword ptr [rbp - 152]
	cmove rcx, qword ptr [rbp - 80]
	test al, al
	movabs rax, -1099511611393
	cmove rcx, rdx
	cmp rdi, 16384
	setb sil
	test rdi, rax
	mov qword ptr [rip + menu_control_memory_v1003], rcx
	setne al
	or al, sil
	cmove rdx, rdi
	cmp qword ptr [rip + rollback_pending_value_v1003], 0
	mov qword ptr [rip + menu_code_memory_v1003], rdx
	je .L7c324
	mov rdx, qword ptr [rbp - 64]
	mov esi, dword ptr [rip + menu_system_memory_size_v1003]
	mov qword ptr [rip + menu_image_address_v1003], rdx
	mov dword ptr [rip + rollback_memory_size_v1003], esi
.L7c324:
	test rcx, rcx
	sete cl
	or al, r15b
	or al, cl
	test al, 1
	je .L7c3b0
	mov rsi, qword ptr [rbp - 80]
	mov rdx, qword ptr [rbp - 152]
	lea rdi, [rip + aT0xLxExt0xLx]
	xor eax, eax
	call log_printf_7eef0
	movzx ebx, byte ptr [rip + is_ps5debug_broken_v1003]
	call roll_back_game_changes_82ce0
	xor edi, edi
	call find_game_process_id_7f0c0
	cmp eax, dword ptr [rip + game_process_pid_v1003]
	setne cl
	cmp eax, -2
	setne r14b
	and r14b, cl
	mov eax, r14d
	or al, bl
	test r15b, r15b
	je .L7c696
	test al, 1
	je .L7c392
	lea rdi, [rip + aTheStepThatFai_0]
	xor eax, eax
	call log_printf_7eef0
.L7c392:
	test r14b, r14b
	jne .L7c6ad
	test bl, 1
	jne .L7c6d3
	lea rdi, [rip + aTheGameSLowMem]
	jmp .L7c714
.L7c3b0:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	mov rsi, qword ptr [rbp - 80]
	mov edx, 16384
	mov ecx, 7
	mov dword ptr [rbp - 1408], 0
	call set_game_memory_protection_83190
	test eax, eax
	je .L7c45c
.L7c3db:
	movzx ebx, byte ptr [rip + is_ps5debug_broken_v1003]
	call roll_back_game_changes_82ce0
	xor edi, edi
	call find_game_process_id_7f0c0
	cmp eax, dword ptr [rip + game_process_pid_v1003]
	setne cl
	cmp eax, -2
	setne r14b
	and r14b, cl
	mov eax, r14d
	or al, bl
	test al, 1
	je .L7c418
	lea rdi, [rip + aTheStepThatFai_1]
	xor eax, eax
	call log_printf_7eef0
.L7c418:
	lea rax, [rip + aLostTheConnect_0]
	lea rcx, [rip + aCouldNotMakeTh]
	test bl, 1
	mov edx, 14
	lea rdi, [rip + aTheGameWasClos]
	cmovne rcx, rax
	movzx eax, bl
	mov ebx, 1
	and eax, 1
	sub edx, eax
	test r14b, r14b
	cmove rdi, rcx
	cmove ebx, edx
	xor eax, eax
	call notify_and_log_7efb0
	jmp .L7af23
.L7c45c:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	mov rsi, qword ptr [rbp - 80]
	lea rdx, [rbp - 1408]
	xor ecx, ecx
	call find_game_memory_map_80930
	test eax, eax
	jle .L7c485
	test byte ptr [rbp - 1408], 4
	je .L7c3db
.L7c485:
	cmp byte ptr [rbp - 56], 0
	je .L7c518
	mov r14, qword ptr [rbp - 448]
	mov edi, dword ptr [rip + game_process_pid_v1003]
	mov edx, dword ptr [rip + menu_system_memory_size_v1003]
	mov rsi, r14
	call allocate_game_memory_83030
	mov r12, rax
	mov qword ptr [rbp - 64], r14
	cmp rax, r14
	je .L7c518
	cmp r12, 16384
	movabs rcx, -1099511611393
	setb al
	test r12, rcx
	setne cl
	or cl, al
	jne .L7c4e8
	mov edi, dword ptr [rip + game_process_pid_v1003]
	mov edx, dword ptr [rip + menu_system_memory_size_v1003]
	mov rsi, r12
	call free_game_memory_83340
.L7c4e8:
	mov esi, dword ptr [rip + menu_system_memory_size_v1003]
	movabs rax, 627065225216
	lea rdi, [rip + aImageSlot0xXAt]
	mov rdx, r12
	mov qword ptr [rbp - 64], 0
	lea rcx, [rax + 4194304]
	xor eax, eax
	call log_printf_7eef0
.L7c518:
	mov r14, qword ptr [rbp - 64]
	mov ecx, dword ptr [rip + menu_system_memory_size_v1003]
	mov r8, qword ptr [rbp - 80]
	mov r9, qword ptr [rbp - 152]
	lea rdi, [rip + aImage0xLxB0xLx]
	xor edx, edx
	xor eax, eax
	mov rsi, r14
	mov qword ptr [rip + menu_image_address_v1003], r14
	mov dword ptr [rip + rollback_memory_size_v1003], ecx
	call log_printf_7eef0
	test r14, r14
	je .L7c66b
	cmp qword ptr [rbp - 296], 0
	jne .L7c581
	mov edi, dword ptr [rip + game_process_pid_v1003]
	movabs rsi, 627065225216
	mov edx, 16384
	call allocate_game_memory_83030
	mov qword ptr [rbp - 296], rax
.L7c581:
	cmp byte ptr [rbp - 392], 0
	mov r14, qword ptr [rbp - 296]
	lea rdx, [rip + aReused]
	lea rax, [rip + byte_a816a4]
	lea rdi, [rip + aCtrl0xLxS]
	mov rsi, r14
	cmove rdx, rax
	xor eax, eax
	call log_printf_7eef0
	movabs rax, 627065225216
	cmp r14, rax
	jne .L7c720
	movzx eax, byte ptr [rip + is_game_code_locked_v1003]
	test al, al
	je .L7c7ee
.L7c5d4:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	mov edx, ebx
	test al, al
	je .L7c5e6
	mov edx, dword ptr [rip + rollback_memory_size_v1003]
.L7c5e6:
	mov rsi, qword ptr [rbp - 64]
	mov ecx, 7
	call set_game_memory_protection_83190
	test eax, eax
	je .L7c8a7
	movzx ebx, byte ptr [rip + is_ps5debug_broken_v1003]
	call roll_back_game_changes_82ce0
	xor edi, edi
	call find_game_process_id_7f0c0
	cmp eax, dword ptr [rip + game_process_pid_v1003]
	setne cl
	cmp eax, -2
	setne r14b
	and r14b, cl
	mov eax, r14d
	or al, bl
	test al, 1
	je .L7c639
	lea rdi, [rip + aTheStepThatFai_1]
	xor eax, eax
	call log_printf_7eef0
.L7c639:
	test r14b, r14b
	jne .L7c6ad
	test bl, 1
	jne .L7c6d3
	lea rdi, [rip + aCouldNotMakeTh]
	xor eax, eax
	call notify_and_log_7efb0
	lea rdi, [rip + aExitDLogDataLe]
	mov ebx, 14
	mov esi, 14
	jmp .L7c6f2
.L7c66b:
	movzx ebx, byte ptr [rip + is_ps5debug_broken_v1003]
	call roll_back_game_changes_82ce0
	xor edi, edi
	call find_game_process_id_7f0c0
	cmp eax, dword ptr [rip + game_process_pid_v1003]
	setne cl
	cmp eax, -2
	setne r14b
	and r14b, cl
	mov eax, r14d
	or al, bl
.L7c696:
	test al, 1
	je .L7c6a8
	lea rdi, [rip + aTheStepThatFai_2]
	xor eax, eax
	call log_printf_7eef0
.L7c6a8:
	test r14b, r14b
	je .L7c6ce
.L7c6ad:
	lea rdi, [rip + aTheGameWasClos]
	xor eax, eax
	call notify_and_log_7efb0
	lea rdi, [rip + aExitDLogDataLe]
	mov ebx, 1
	mov esi, 1
	jmp .L7c6f2
.L7c6ce:
	test bl, 1
	je .L7c70d
.L7c6d3:
	lea rdi, [rip + aLostTheConnect_0]
.L7c6da:
	xor eax, eax
	call notify_and_log_7efb0
	lea rdi, [rip + aExitDLogDataLe]
	mov ebx, 13
	mov esi, 13
.L7c6f2:
	xor eax, eax
	call log_printf_7eef0
.L7c6f9:
	mov eax, ebx
	add rsp, 1960
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L7c70d:
	lea rdi, [rip + aOutOfGameMemor]
.L7c714:
	xor eax, eax
	call notify_and_log_7efb0
	jmp .L7c965
.L7c720:
	movzx ebx, byte ptr [rip + is_ps5debug_broken_v1003]
	call roll_back_game_changes_82ce0
	xor edi, edi
	call find_game_process_id_7f0c0
	cmp eax, dword ptr [rip + game_process_pid_v1003]
	setne cl
	cmp eax, -2
	setne r14b
	and r14b, cl
	mov eax, r14d
	or al, bl
	test al, 1
	je .L7c75d
	lea rdi, [rip + aTheStepThatFai_3]
	xor eax, eax
	call log_printf_7eef0
.L7c75d:
	test r14b, r14b
	jne .L7c6ad
	test bl, 1
	jne .L7c6d3
	lea rdi, [rip + aControlPageDid]
	xor eax, eax
	call notify_and_log_7efb0
	lea rdi, [rip + aExitDLogDataLe]
	mov ebx, 4
	mov esi, 4
	jmp .L7c6f2
.L7c793:
	cmp dword ptr [rip + menu_install_stage_v1003], 4
	sete al
	or r15b, al
	test r15b, 1
	je .L7c897
	call roll_back_game_changes_82ce0
	xor edi, edi
	call find_game_process_id_7f0c0
	mov ecx, dword ptr [rip + menu_install_stage_v1003]
	dec ecx
	cmp eax, -2
	je .L7c944
	cmp eax, dword ptr [rip + game_process_pid_v1003]
	je .L7c944
	cmp ecx, 5
	ja .L7c97b
	mov eax, ecx
	lea rdx, [rip + startup_pointer_a3a450]
	mov rsi, qword ptr [rdx + 8*rax]
	jmp .L7c982
.L7c7ee:
	cmp qword ptr [rbp - 80], 2130706432
	ja .L7c81c
	cmp qword ptr [rbp - 88], 0
	je .L7c5d4
	mov rcx, qword ptr [rbp - 80]
	sub rcx, qword ptr [rbp - 88]
	add rcx, 2147483643
	shr rcx, 32
	je .L7c5d4
.L7c81c:
	movzx ebx, byte ptr [rip + is_ps5debug_broken_v1003]
	call roll_back_game_changes_82ce0
	xor edi, edi
	call find_game_process_id_7f0c0
	cmp eax, dword ptr [rip + game_process_pid_v1003]
	setne cl
	cmp eax, -2
	setne r14b
	and r14b, cl
	mov eax, r14d
	or al, bl
	test al, 1
	je .L7c85d
	mov rsi, qword ptr [rbp - 80]
	lea rdi, [rip + aTheStepThatFai_4]
	xor eax, eax
	call log_printf_7eef0
.L7c85d:
	test r14b, r14b
	jne .L7c6ad
	test bl, 1
	jne .L7c6d3
	mov rsi, qword ptr [rbp - 80]
	lea rdi, [rip + aHookMemoryOutO]
	xor eax, eax
	call notify_and_log_7efb0
	lea rdi, [rip + aExitDLogDataLe]
	mov ebx, 5
	mov esi, 5
	jmp .L7c6f2
.L7c897:
	mov qword ptr [rip + rollback_pending_value_v1003], 0
	jmp .L7bf1f
.L7c8a7:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	mov rsi, qword ptr [rbp - 64]
	lea rdx, [rbp - 1408]
	xor ecx, ecx
	mov dword ptr [rbp - 1408], 0
	call find_game_memory_map_80930
	test eax, eax
	je .L7c8e0
	jle .L7c995
	test byte ptr [rbp - 1408], 4
	jne .L7c995
.L7c8e0:
	movzx ebx, byte ptr [rip + is_ps5debug_broken_v1003]
	call roll_back_game_changes_82ce0
	xor edi, edi
	call find_game_process_id_7f0c0
	cmp eax, dword ptr [rip + game_process_pid_v1003]
	setne cl
	cmp eax, -2
	setne r14b
	and r14b, cl
	mov eax, r14d
	or al, bl
	test al, 1
	je .L7c923
	mov esi, dword ptr [rbp - 1408]
	lea rdi, [rip + aTheStepThatFai_5]
	xor eax, eax
	call log_printf_7eef0
.L7c923:
	test r14b, r14b
	je .L7c9f6
	lea rdi, [rip + aTheGameWasClos]
	xor eax, eax
	call notify_and_log_7efb0
	mov ebx, 1
	jmp .L7af23
.L7c944:
	cmp ecx, 5
	ja .L7c950
	mov eax, ecx
	jmp .L7be5e
.L7c950:
	lea rsi, [rip + aTheConsoleHasN]
.L7c957:
	lea rdi, [rip + aS]
	xor eax, eax
	call notify_and_log_7efb0
.L7c965:
	lea rdi, [rip + aExitDLogDataLe]
	mov ebx, 3
	mov esi, 3
	jmp .L7c6f2
.L7c97b:
	lea rsi, [rip + aTheConsoleHasN]
.L7c982:
	lea rdi, [rip + aTheStepThatFai_6]
	xor eax, eax
	call log_printf_7eef0
	jmp .L7c6ad
.L7c995:
	mov esi, ebx
	mov edi, 1
	mov r12, rsi
	call qword ptr [rip + calloc_ptr]
	mov qword ptr [rbp - 56], rax
	test rax, rax
	je .L7cb5e
	lea rax, [rip + data_e1bac0]
	mov rcx, qword ptr [rbp - 72]
	lea r14, [rcx + rax + 32]
	jmp .L7c9d1
.L7c9c4:
	add r14, 56
	dec qword ptr [rbp - 160]
	je .L7ca17
.L7c9d1:
	cmp dword ptr [r14 - 32], 1
	jne .L7c9c4
	mov rdi, qword ptr [r14 - 16]
	mov rsi, qword ptr [r14 - 24]
	add rdi, qword ptr [rbp - 56]
	add rsi, qword ptr [rip + pointer_a72bc0]
	mov rdx, qword ptr [r14]
	call qword ptr [rip + memcpy_ptr]
	jmp .L7c9c4
.L7c9f6:
	test bl, 1
	je .L7cbb9
	lea rdi, [rip + aLostTheConnect_0]
	xor eax, eax
	call notify_and_log_7efb0
	mov ebx, 13
	jmp .L7af23
.L7ca17:
	cmp word ptr [rbp - 144], 0
	je .L7caae
	mov rax, qword ptr [rbp - 104]
	add rax, qword ptr [rip + pointer_a72bc0]
	xor r14d, r14d
	mov qword ptr [rbp - 104], rax
	jmp .L7ca5c
.L7ca39:
	add rdi, qword ptr [rip + pointer_a72bc0]
	mov rdx, qword ptr [rbp - 56]
	mov r8, qword ptr [rbp - 64]
	mov rcx, r12
	call apply_packed_relocations_81d30
.L7ca50:
	inc r14
	cmp r14, qword ptr [rbp - 144]
	je .L7caae
.L7ca5c:
	mov rdx, qword ptr [rbp - 104]
	mov rcx, r14
	shl rcx, 6
	mov eax, dword ptr [rdx + rcx + 4]
	mov rdi, qword ptr [rdx + rcx + 24]
	mov rsi, qword ptr [rdx + rcx + 32]
	cmp eax, 19
	je .L7ca39
	cmp eax, 4
	jne .L7ca50
	add rsi, rdi
	cmp rdi, rsi
	jae .L7ca50
.L7ca87:
	lea rcx, [rip + data_e1bac0]
	mov rdx, qword ptr [rbp - 56]
	mov rax, qword ptr [rcx + rdi + 16]
	add rax, qword ptr [rbp - 64]
	mov rcx, qword ptr [rcx + rdi]
	add rdi, 24
	mov qword ptr [rdx + rcx], rax
	cmp rdi, rsi
	jb .L7ca87
	jmp .L7ca50
.L7caae:
	lea rdi, [rbp - 368]
	lea rsi, [rbp - 1408]
	lea rdx, [rbp - 288]
	lea rcx, [rbp - 1440]
	mov dword ptr [rbp - 368], 0
	call next_readonly_menu_section_83440
	test eax, eax
	je .L7cbd7
	mov r14d, 1
	lea r15, [rbp - 1440]
	jmp .L7cb14
.L7caf0:
	xor r14d, r14d
.L7caf3:
	lea rdi, [rbp - 368]
	lea rsi, [rbp - 1408]
	lea rdx, [rbp - 288]
	mov rcx, r15
	call next_readonly_menu_section_83440
	test eax, eax
	je .L7cb4d
.L7cb14:
	mov rdi, qword ptr [rbp - 288]
	mov rax, r12
	sub rax, rdi
	jb .L7caf0
	mov rdx, qword ptr [rbp - 1440]
	cmp rdx, rax
	ja .L7caf0
	mov rsi, qword ptr [rbp - 1408]
	add rdi, qword ptr [rbp - 56]
	add rsi, qword ptr [rip + pointer_a72bc0]
	call qword ptr [rip + memcmp_ptr]
	test eax, eax
	jne .L7caf0
	jmp .L7caf3
.L7cb4d:
	test r14d, r14d
	sete al
	mov dword ptr [rbp - 160], eax
	jmp .L7cbe1
.L7cb5e:
	movzx ebx, byte ptr [rip + is_ps5debug_broken_v1003]
	call roll_back_game_changes_82ce0
	xor edi, edi
	call find_game_process_id_7f0c0
	cmp eax, dword ptr [rip + game_process_pid_v1003]
	setne cl
	cmp eax, -2
	setne r14b
	and r14b, cl
	mov eax, r14d
	or al, bl
	test al, 1
	je .L7cb9b
	lea rdi, [rip + aTheStepThatFai_7]
	xor eax, eax
	call log_printf_7eef0
.L7cb9b:
	test r14b, r14b
	jne .L7c6ad
	test bl, 1
	jne .L7c6d3
	lea rdi, [rip + aLoaderOutOfMem]
	jmp .L7c714
.L7cbb9:
	mov esi, dword ptr [rbp - 1408]
	lea rdi, [rip + aMenuMemoryIsNo]
	xor eax, eax
	call notify_and_log_7efb0
	mov ebx, 14
	jmp .L7af23
.L7cbd7:
	mov dword ptr [rbp - 160], 0
.L7cbe1:
	lea rdi, [rbp - 1408]
	lea rsi, [rbp - 288]
	lea rdx, [rbp - 368]
	call find_menu_text_section_83500
	mov cl, 1
	mov dword ptr [rbp - 72], ecx
	test eax, eax
	je .L7cc32
	mov rdi, qword ptr [rbp - 288]
	mov rsi, qword ptr [rbp - 368]
	lea rax, [rsi + rdi]
	cmp rax, r12
	ja .L7cc32
	add rdi, qword ptr [rbp - 56]
	lea rdx, [rbp - 1440]
	call compute_sha256_81970
	mov dword ptr [rbp - 72], 0
.L7cc32:
	mov rdx, qword ptr [rip + game_image_base_v1003]
	mov rdi, qword ptr [rbp - 56]
	mov rsi, r12
	call rebase_menu_code_offsets_83610
	test eax, eax
	je .L7cca4
	movzx ebx, byte ptr [rip + is_ps5debug_broken_v1003]
	call roll_back_game_changes_82ce0
	xor edi, edi
	call find_game_process_id_7f0c0
	cmp eax, dword ptr [rip + game_process_pid_v1003]
	setne cl
	cmp eax, -2
	setne r14b
	and r14b, cl
	mov eax, r14d
	or al, bl
	test al, 1
	je .L7cc86
	lea rdi, [rip + aTheStepThatFai_8]
	xor eax, eax
	call log_printf_7eef0
.L7cc86:
	test r14b, r14b
	jne .L7c6ad
	test bl, 1
	jne .L7c6d3
	lea rdi, [rip + aTheMenuImageDo]
	jmp .L7b76e
.L7cca4:
	vmovdqa ymm0, ymmword ptr [rip + block_ae98e0]
	cmp byte ptr [rbp - 160], 0
	mov qword ptr [rbp - 1408], 0
	mov dword ptr [rbp - 1304], 0
	mov dword ptr [rbp - 128], 0
	vmovdqu ymmword ptr [rbp - 1400], ymm0
	jne .L7cd44
	lea rdi, [rbp - 128]
	lea rsi, [rbp - 288]
	lea rdx, [rbp - 368]
	lea rcx, [rbp - 384]
	vzeroupper
	call next_readonly_menu_section_83440
	test eax, eax
	je .L7cd44
	lea r15, [rbp - 368]
	lea r14, [rbp - 384]
.L7cd0c:
	mov rsi, qword ptr [rbp - 368]
	add rsi, qword ptr [rbp - 56]
	mov rdx, qword ptr [rbp - 384]
	lea rdi, [rbp - 1408]
	call update_sha256_836a0
	lea rdi, [rbp - 128]
	lea rsi, [rbp - 288]
	mov rdx, r15
	mov rcx, r14
	call next_readonly_menu_section_83440
	test eax, eax
	jne .L7cd0c
.L7cd44:
	lea rsi, [rip + data_4460e20]
	lea rdi, [rbp - 1408]
	vzeroupper
	call finish_sha256_839d0
	mov edi, dword ptr [rip + game_process_pid_v1003]
	mov rsi, qword ptr [rbp - 64]
	mov rdx, qword ptr [rbp - 56]
	mov ecx, ebx
	call write_game_memory_83b50
	test eax, eax
	je .L7cdd8
	mov rdi, qword ptr [rbp - 56]
	call qword ptr [rip + free_ptr]
	movzx ebx, byte ptr [rip + is_ps5debug_broken_v1003]
	call roll_back_game_changes_82ce0
	xor edi, edi
	call find_game_process_id_7f0c0
	cmp eax, dword ptr [rip + game_process_pid_v1003]
	setne cl
	cmp eax, -2
	setne r14b
	and r14b, cl
	mov eax, r14d
	or al, bl
	test al, 1
	je .L7cdba
	lea rdi, [rip + aTheStepThatFai_9]
	xor eax, eax
	call log_printf_7eef0
.L7cdba:
	test r14b, r14b
	jne .L7c6ad
	test bl, 1
	jne .L7c6d3
	lea rdi, [rip + aWritingTheMenu]
	jmp .L7c6da
.L7cdd8:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	mov rsi, qword ptr [rbp - 152]
	lea rdx, [rip + startup_data_b35de0]
	mov ecx, 65536
	call write_game_memory_83b50
	lea rdi, [rbp - 1408]
	mov edx, 544
	xor esi, esi
	call qword ptr [rip + memset_ptr]
	mov rcx, qword ptr [rbp - 400]
	movabs rax, 3624357859683418690
	mov rdx, qword ptr [rbp - 432]
	mov esi, dword ptr [rbp - 72]
	vmovups ymm0, ymmword ptr [rbp - 544]
	mov dword ptr [rip + menu_control_header_v1003], 1414743380
	xor rcx, rax
	mov rax, qword ptr [rip + game_image_base_v1003]
	mov edi, esi
	mov qword ptr [rbp - 1408], rcx
	xor dil, 1
	lea rcx, [rax + 4194304]
	mov qword ptr [rbp - 1392], rcx
	mov qword ptr [rbp - 1384], rdx
	movzx ecx, byte ptr [rbp - 136]
	movzx edx, byte ptr [rbp - 96]
	lea ecx, [rcx + 2*rdx]
	movzx edx, dil
	lea ecx, [rcx + 4*rdx]
	mov dword ptr [rip + startup_data_4460e44], ecx
	vmovups ymmword ptr [rip + data_4460e48], ymm0
	test sil, sil
	jne .L7ce9b
	vmovups ymm0, ymmword ptr [rbp - 1440]
	vmovups ymmword ptr [rip + startup_block_4460e78], ymm0
.L7ce9b:
	vmovups xmm0, xmmword ptr [rbp - 600]
	mov r15, qword ptr [rbp - 64]
	add rax, 30735344
	mov rdx, qword ptr [rip + hud_movie_object_v1003]
	mov edi, dword ptr [rip + game_process_pid_v1003]
	mov byte ptr [rip + byte_4460ea8], 1
	vmovups xmmword ptr [rip + startup_block_4460e68], xmm0
	vmovups ymm0, ymmword ptr [rip + menu_control_header_v1003]
	vmovups ymm2, ymmword ptr [rip + startup_data_4460e80]
	vmovups ymm1, ymmword ptr [rip + menu_control_header_copy_v1003]
	mov rcx, qword ptr [rip + startup_long_4460ea0]
	mov qword ptr [rbp - 928], rcx
	mov ecx, 8
	vmovups ymmword ptr [rbp - 1024], ymm0
	vmovups ymmword ptr [rbp - 960], ymm2
	vmovups ymmword ptr [rbp - 992], ymm1
	mov qword ptr [rbp - 1376], r15
	mov qword ptr [rbp - 1368], r12
	mov qword ptr [rbp - 1360], r13
	mov qword ptr [rbp - 1352], rax
	mov rax, qword ptr [rbp - 152]
	movabs r12, 627065225216
	mov qword ptr [rbp - 1152], rdx
	lea rdx, [rbp - 288]
	lea rsi, [r12 + 2048]
	mov qword ptr [rbp - 448], rsi
	mov qword ptr [rbp - 288], rax
	vzeroupper
	call write_game_memory_83b50
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rdx, [rbp - 1408]
	mov rsi, r12
	mov ecx, 544
	mov dword ptr [rbp - 72], eax
	call write_game_memory_83b50
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rsi, [r15 + 2943984]
	lea rdx, [rbp - 288]
	mov ecx, 8
	mov dword ptr [rbp - 104], eax
	mov qword ptr [rbp - 288], r13
	call write_game_memory_83b50
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rsi, [r15 + 2943176]
	lea rdx, [rbp - 288]
	mov ecx, 8
	mov dword ptr [rbp - 144], eax
	mov qword ptr [rbp - 288], r12
	call write_game_memory_83b50
	mov dword ptr [rbp - 96], eax
	mov rax, qword ptr [rip + game_image_base_v1003]
	mov edi, dword ptr [rip + game_process_pid_v1003]
	mov ecx, 30735344
	lea rsi, [r15 + 2943952]
	lea rdx, [rbp - 288]
	add rax, rcx
	mov ecx, 8
	mov qword ptr [rbp - 288], rax
	call write_game_memory_83b50
	mov dword ptr [rbp - 136], eax
	mov rax, qword ptr [rbp - 424]
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rsi, [r15 + 2943992]
	lea rdx, [rbp - 288]
	mov ecx, 8
	mov qword ptr [rbp - 288], rax
	call write_game_memory_83b50
	mov r14d, eax
	mov rax, qword ptr [rbp - 328]
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rsi, [r15 + 2944000]
	lea rdx, [rbp - 288]
	mov ecx, 8
	mov qword ptr [rbp - 288], rax
	call write_game_memory_83b50
	mov dword ptr [rbp - 400], eax
	mov rax, qword ptr [rbp - 440]
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rsi, [r15 + 2944008]
	lea rdx, [rbp - 288]
	mov ecx, 8
	mov qword ptr [rbp - 288], rax
	call write_game_memory_83b50
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rsi, [r15 + 2944016]
	lea rdx, [rbp - 512]
	mov ecx, 56
	mov dword ptr [rbp - 432], eax
	call write_game_memory_83b50
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rsi, [r12 + 2096]
	lea rdx, [rbp - 288]
	mov ecx, 8
	mov r15d, eax
	mov qword ptr [rbp - 288], 0
	mov qword ptr [rbp - 416], rsi
	call write_game_memory_83b50
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rsi, [r12 + 2100]
	lea rdx, [rbp - 172]
	mov ecx, 4
	mov dword ptr [rbp - 184], eax
	mov qword ptr [rbp - 392], rsi
	call write_game_memory_83b50
	mov ecx, dword ptr [rbp - 104]
	mov edx, dword ptr [rbp - 96]
	or r14d, dword ptr [rbp - 136]
	or r15d, dword ptr [rbp - 432]
	or ecx, dword ptr [rbp - 72]
	or edx, dword ptr [rbp - 144]
	or r15d, dword ptr [rbp - 184]
	or r14d, dword ptr [rbp - 400]
	or edx, ecx
	or r14d, edx
	or r15d, eax
	or r15d, r14d
	cmp byte ptr [rip + is_game_code_locked_v1003], 1
	jne .L7d1a6
	mov rcx, qword ptr [rbp - 80]
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rdx, [rbp - 288]
	lea rax, [rcx + 512]
	mov qword ptr [rbp - 288], rcx
	mov ecx, 8
	mov qword ptr [rip + next_hook_entry_address_v1003], rax
	movabs rax, 627065225216
	lea rsi, [rax + 2136]
	call write_game_memory_83b50
	or r15d, eax
.L7d1a6:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rsi, [r12 + 2132]
	lea rdx, [rbp - 456]
	mov ecx, 4
	mov dword ptr [rbp - 456], 3
	call write_game_memory_83b50
	mov r14d, eax
	mov eax, 30735344
	add rax, qword ptr [rip + game_image_base_v1003]
	mov rcx, qword ptr [rbp - 56]
	vmovdqu ymm0, ymmword ptr [rbp - 512]
	vmovups ymm1, ymmword ptr [rbp - 488]
	mov rsi, qword ptr [rbp - 424]
	mov rdx, qword ptr [rbp - 328]
	mov edi, 4
	mov qword ptr [rcx + 2943984], r13
	mov qword ptr [rcx + 2943176], r12
	mov qword ptr [rcx + 2943952], rax
	mov rax, qword ptr [rbp - 440]
	mov qword ptr [rcx + 2943992], rsi
	lea rsi, [rbp - 288]
	mov qword ptr [rcx + 2944000], rdx
	mov qword ptr [rcx + 2944008], rax
	vmovups ymmword ptr [rcx + 2944040], ymm1
	vmovdqu ymmword ptr [rcx + 2944016], ymm0
	vzeroupper
	call qword ptr [rip + clock_gettime_ptr]
	movabs rdx, 4835703278458516699
	or r14d, r15d
	mulx rax, rax, qword ptr [rbp - 280]
	mov rcx, qword ptr [rbp - 288]
	mov qword ptr [rbp - 104], rcx
	mov qword ptr [rbp - 72], rax
	jne .L7d2f5
	test ebx, ebx
	je .L7d2f5
	xor r14d, r14d
	mov r12d, ebx
.L7d287:
	mov rax, qword ptr [rbp - 64]
	mov edi, dword ptr [rip + game_process_pid_v1003]
	cmp r12d, 65536
	mov r15d, 65536
	mov r14d, r14d
	lea rdx, [rip + menu_write_verify_buffer_v1003]
	cmovb r15d, r12d
	mov ecx, r15d
	lea rsi, [rax + r14]
	call read_game_memory_81670
	test eax, eax
	jne .L7d54f
	mov rax, qword ptr [rbp - 56]
	mov edx, r15d
	lea rdi, [rip + menu_write_verify_buffer_v1003]
	lea rsi, [rax + r14]
	call qword ptr [rip + memcmp_ptr]
	test eax, eax
	jne .L7d54f
	add r14d, 65536
	add r12d, 4294901760
	cmp r14d, ebx
	jb .L7d287
	jmp .L7d2fe
.L7d2f5:
	test r14d, r14d
	jne .L7d56e
.L7d2fe:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rdx, [rip + menu_write_verify_buffer_v1003]
	movabs rsi, 627065225216
	mov ecx, 544
	call read_game_memory_81670
	test eax, eax
	jne .L7d562
	lea rdi, [rip + menu_write_verify_buffer_v1003]
	lea rsi, [rbp - 1408]
	mov edx, 544
	call qword ptr [rip + memcmp_ptr]
	test eax, eax
	jne .L7d562
	mov edi, dword ptr [rip + game_process_pid_v1003]
	mov rsi, qword ptr [rbp - 448]
	lea rdx, [rbp - 288]
	mov ecx, 8
	mov qword ptr [rbp - 288], 0
	call read_game_memory_81670
	mov rax, qword ptr [rbp - 152]
	cmp qword ptr [rbp - 288], rax
	jne .L7d562
	mov r14, qword ptr [rbp - 72]
	mov rdi, qword ptr [rbp - 56]
	shr r14, 18
	call qword ptr [rip + free_ptr]
	lea rsi, [rbp - 288]
	mov edi, 4
	call qword ptr [rip + clock_gettime_ptr]
	movabs rdx, 4835703278458516699
	mov eax, dword ptr [rbp - 288]
	lea rdi, [rip + aImageAndContro]
	mov esi, ebx
	mulx rdx, rdx, qword ptr [rbp - 280]
	sub eax, dword ptr [rbp - 104]
	imul eax, eax, 1000
	shr rdx, 18
	sub edx, r14d
	add edx, eax
	xor eax, eax
	call log_printf_7eef0
	mov rdi, qword ptr [rbp - 152]
	call set_up_menu_data_boxes_83f50
	test eax, eax
	je .L7d403
	inc dword ptr [rbp - 44]
	lea rdi, [rip + aWarnHelperBoxN]
	call log_line_7ede0
.L7d403:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	movabs r14, 627065225216
	lea rbx, [rip + vipatch_config_mask_v1003]
	mov ecx, 4
	lea rsi, [r14 + 2112]
	mov rdx, rbx
	call write_game_memory_83b50
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rsi, [r14 + 2124]
	mov rdx, rbx
	mov ecx, 4
	call write_game_memory_83b50
	cmp byte ptr [rip + is_game_code_locked_v1003], 0
	jne .L7d456
	call mark_vipatches_applying_85a80
.L7d456:
	mov esi, 175401080
	add rsi, qword ptr [rip + game_image_base_v1003]
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rdx, [rbp - 288]
	mov ecx, 8
	mov qword ptr [rbp - 288], 0
	call read_game_memory_81670
	cmp qword ptr [rbp - 288], r13
	jne .L7d5d3
	cmp qword ptr [rip + rollback_pending_value_v1003], 0
	je .L7d4b2
	lea rdi, [rip + aDataLeonidaCon_2]
	call increment_counter_file_81f90
	mov qword ptr [rip + is_game_modified_v1003], 1
.L7d4b2:
	mov rax, qword ptr [rbp - 64]
	mov rdi, qword ptr [rip + game_image_base_v1003]
	mov ebx, 175401080
	mov rsi, r13
	add rdi, rbx
	lea rdx, [rax + 719439]
	call write_hook_slot_85af0
	test eax, eax
	je .L7d62e
	movzx ebx, byte ptr [rip + is_ps5debug_broken_v1003]
	call roll_back_game_changes_82ce0
	xor edi, edi
	call find_game_process_id_7f0c0
	cmp eax, dword ptr [rip + game_process_pid_v1003]
	setne cl
	cmp eax, -2
	setne r14b
	and r14b, cl
	mov eax, r14d
	or al, bl
	test al, 1
	je .L7d519
	lea rdi, [rip + aTheStepThatFai_10]
	xor eax, eax
	call log_printf_7eef0
.L7d519:
	test r14b, r14b
	jne .L7c6ad
	test bl, 1
	jne .L7c6d3
	lea rdi, [rip + aCouldNotInstal]
.L7d532:
	xor eax, eax
	call notify_and_log_7efb0
	lea rdi, [rip + aExitDLogDataLe]
	mov ebx, 16
	mov esi, 16
	jmp .L7c6f2
.L7d54f:
	lea rdi, [rip + aImageDiffersIn]
	mov esi, r14d
	xor eax, eax
	call log_printf_7eef0
	jmp .L7d56e
.L7d562:
	lea rdi, [rip + aControlBlockDi]
	call log_line_7ede0
.L7d56e:
	mov rdi, qword ptr [rbp - 56]
	call qword ptr [rip + free_ptr]
	movzx ebx, byte ptr [rip + is_ps5debug_broken_v1003]
	call roll_back_game_changes_82ce0
	xor edi, edi
	call find_game_process_id_7f0c0
	cmp eax, dword ptr [rip + game_process_pid_v1003]
	setne cl
	cmp eax, -2
	setne r14b
	and r14b, cl
	mov eax, r14d
	or al, bl
	test al, 1
	je .L7d5b5
	lea rdi, [rip + aTheStepThatFai_11]
	xor eax, eax
	call log_printf_7eef0
.L7d5b5:
	test r14b, r14b
	jne .L7c6ad
	test bl, 1
	jne .L7c6d3
	lea rdi, [rip + aTheMenuDidNotR]
	jmp .L7c6da
.L7d5d3:
	movzx ebx, byte ptr [rip + is_ps5debug_broken_v1003]
	call roll_back_game_changes_82ce0
	xor edi, edi
	call find_game_process_id_7f0c0
	cmp eax, dword ptr [rip + game_process_pid_v1003]
	setne cl
	cmp eax, -2
	setne r14b
	and r14b, cl
	mov eax, r14d
	or al, bl
	test al, 1
	je .L7d610
	lea rdi, [rip + aTheStepThatFai_12]
	xor eax, eax
	call log_printf_7eef0
.L7d610:
	test r14b, r14b
	jne .L7c6ad
	test bl, 1
	jne .L7c6d3
	lea rdi, [rip + aAnotherModChan]
	jmp .L7b2f5
.L7d62e:
	add rbx, qword ptr [rip + game_image_base_v1003]
	lea rdx, [rip + aPadHook]
	mov rsi, r13
	mov rdi, rbx
	call record_hook_entry_85be0
	cmp byte ptr [rbp - 112], 0
	je .L7d74a
	mov rax, qword ptr [rbp - 64]
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rdx, [rbp - 288]
	mov ecx, 8
	lea rsi, [rax + 2943944]
	mov eax, 151369200
	add rax, qword ptr [rip + game_image_base_v1003]
	mov qword ptr [rbp - 288], rax
	call write_game_memory_83b50
	test eax, eax
	jne .L7d739
	mov esi, 175355536
	add rsi, qword ptr [rip + game_image_base_v1003]
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rdx, [rbp - 288]
	mov ecx, 8
	mov qword ptr [rbp - 288], 0
	call read_game_memory_81670
	mov rdi, qword ptr [rip + game_image_base_v1003]
	mov rsi, qword ptr [rbp - 288]
	lea rax, [rdi + 151369200]
	cmp rsi, rax
	jne .L7d739
	mov rax, qword ptr [rbp - 64]
	add rdi, 175355536
	lea rdx, [rax + 713839]
	call write_hook_slot_85af0
	test eax, eax
	je .L7dabb
	mov rax, qword ptr [rip + game_image_base_v1003]
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rdx, [rbp - 288]
	mov ecx, 8
	lea rsi, [rax + 175355536]
	add rax, 151369200
	mov qword ptr [rbp - 288], rax
	call write_game_memory_83b50
	dec dword ptr [rip + installed_hook_count_v1003]
	inc dword ptr [rbp - 44]
	lea rdi, [rip + aBlurHookFailed]
	jmp .L7d743
.L7d739:
	inc dword ptr [rbp - 44]
	lea rdi, [rip + aImagecreatorCh]
.L7d743:
	xor eax, eax
	call log_printf_7eef0
.L7d74a:
	mov esi, 174223040
	add rsi, qword ptr [rip + game_image_base_v1003]
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rdx, [rbp - 288]
	mov ecx, 8
	mov qword ptr [rbp - 288], 0
	mov qword ptr [rbp - 112], rdx
	call read_game_memory_81670
	mov rdi, qword ptr [rip + game_image_base_v1003]
	mov rsi, qword ptr [rbp - 288]
	lea rax, [rdi + 30735344]
	cmp rsi, rax
	jne .L7d810
	mov rax, qword ptr [rbp - 64]
	add rdi, 174223040
	lea rdx, [rax + 718911]
	call write_hook_slot_85af0
	test eax, eax
	je .L7d88a
	movzx ebx, byte ptr [rip + is_ps5debug_broken_v1003]
	call roll_back_game_changes_82ce0
	xor edi, edi
	call find_game_process_id_7f0c0
	cmp eax, dword ptr [rip + game_process_pid_v1003]
	setne cl
	cmp eax, -2
	setne r14b
	and r14b, cl
	mov eax, r14d
	or al, bl
	test al, 1
	je .L7d7f2
	lea rdi, [rip + aTheStepThatFai_13]
	xor eax, eax
	call log_printf_7eef0
.L7d7f2:
	test r14b, r14b
	jne .L7c6ad
	test bl, 1
	jne .L7c6d3
	lea rdi, [rip + aCouldNotInstal_0]
	jmp .L7d532
.L7d810:
	movzx ebx, byte ptr [rip + is_ps5debug_broken_v1003]
	call roll_back_game_changes_82ce0
	xor edi, edi
	call find_game_process_id_7f0c0
	cmp eax, dword ptr [rip + game_process_pid_v1003]
	setne cl
	cmp eax, -2
	setne r14b
	and r14b, cl
	mov eax, r14d
	or al, bl
	test al, 1
	je .L7d859
	mov esi, 174223040
	add rsi, qword ptr [rip + game_image_base_v1003]
	lea rdi, [rip + aTheStepThatFai_14]
	xor eax, eax
	call log_printf_7eef0
.L7d859:
	test r14b, r14b
	jne .L7c6ad
	test bl, 1
	jne .L7c6d3
	mov esi, 174223040
	add rsi, qword ptr [rip + game_image_base_v1003]
	lea rdi, [rip + aAnotherModChan_0]
	xor eax, eax
	call notify_and_log_7efb0
	jmp .L7b13a
.L7d88a:
	mov rsi, qword ptr [rip + game_image_base_v1003]
	lea rdx, [rip + aAcqHook]
	lea rdi, [rsi + 174223040]
	add rsi, 30735344
	call record_hook_entry_85be0
	mov rcx, qword ptr [rbp - 80]
	cmp qword ptr [rbp - 88], 0
	lea rax, [rcx + 256]
	lea rcx, [rcx + 16384]
	mov qword ptr [rip + hook_trampoline_address_v1003], rax
	mov qword ptr [rip + long_4470ed8], rcx
	je .L7dae1
	mov edi, dword ptr [rip + game_process_pid_v1003]
	mov rsi, qword ptr [rbp - 88]
	lea rdx, [rbp - 128]
	mov ecx, 5
	mov byte ptr [rbp - 124], 0
	mov dword ptr [rbp - 128], 0
	call read_game_memory_81670
	movabs rax, 6845471434560896855
	movsxd r14, dword ptr [rbp - 127]
	mov qword ptr [rbp - 363], 0
	mov byte ptr [rbp - 280], -23
	mov qword ptr [rbp - 368], 0
	mov qword ptr [rbp - 288], rax
	mov rax, qword ptr [rip + game_image_base_v1003]
	mov ecx, eax
	sub ecx, dword ptr [rbp - 80]
	add ecx, 4198451
	cmp byte ptr [rbp - 128], -24
	mov dword ptr [rbp - 279], ecx
	jne .L7daaf
	mov rcx, qword ptr [rbp - 88]
	add rax, 4198464
	lea rcx, [rcx + r14 + 5]
	cmp rcx, rax
	jne .L7daaf
	mov edi, dword ptr [rip + game_process_pid_v1003]
	mov rsi, qword ptr [rbp - 80]
	lea rdx, [rbp - 288]
	mov ecx, 13
	call write_game_memory_83b50
	test eax, eax
	jne .L7daea
	mov rax, qword ptr [rbp - 80]
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rdx, [rbp - 384]
	mov ecx, 8
	lea r15, [rax + 64]
	mov rax, qword ptr [rbp - 64]
	mov rsi, r15
	lea rbx, [rax + 28854]
	mov qword ptr [rbp - 384], rbx
	call write_game_memory_83b50
	test eax, eax
	jne .L7daea
	mov edi, dword ptr [rip + game_process_pid_v1003]
	mov rsi, qword ptr [rbp - 80]
	lea rdx, [rbp - 368]
	mov ecx, 13
	call read_game_memory_81670
	test eax, eax
	jne .L7daea
	mov rax, qword ptr [rbp - 368]
	mov rcx, qword ptr [rbp - 363]
	xor rax, qword ptr [rbp - 288]
	xor rcx, qword ptr [rbp - 283]
	or rcx, rax
	jne .L7daea
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rdx, [rbp - 384]
	mov rsi, r15
	mov ecx, 8
	mov qword ptr [rbp - 384], 0
	call read_game_memory_81670
	cmp qword ptr [rbp - 384], rbx
	jne .L7daea
	mov rbx, qword ptr [rbp - 88]
	mov rsi, qword ptr [rbp - 80]
	lea rdi, [rip + aScriptHookTram]
	mov ecx, r14d
	mov byte ptr [rbp - 384], -24
	mov dword ptr [rbp - 96], 0
	lea rax, [rbx + 5]
	mov r8d, esi
	mov rdx, rbx
	sub r8d, eax
	xor eax, eax
	mov dword ptr [rbp - 383], r8d
	call log_printf_7eef0
	lea rsi, [rbp - 128]
	lea rdx, [rbp - 384]
	mov rdi, rbx
	mov ecx, 5
	call patch_game_code_85c50
	test eax, eax
	je .L7db04
	inc dword ptr [rbp - 44]
	mov rsi, qword ptr [rbp - 88]
	lea rdi, [rip + aActionsDisable]
	xor eax, eax
	call log_printf_7eef0
	jmp .L7db3d
.L7daaf:
	inc dword ptr [rbp - 44]
	lea rdi, [rip + aActionsDisable_0]
	jmp .L7daf4
.L7dabb:
	mov rsi, qword ptr [rip + game_image_base_v1003]
	lea rdx, [rip + aImgHook]
	lea rdi, [rsi + 175355536]
	add rsi, 151369200
	call record_hook_entry_85be0
	jmp .L7d74a
.L7dae1:
	mov dword ptr [rbp - 96], 0
	jmp .L7db3d
.L7daea:
	inc dword ptr [rbp - 44]
	lea rdi, [rip + aActionsDisable_1]
.L7daf4:
	xor eax, eax
	mov dword ptr [rbp - 96], 0
	call log_printf_7eef0
	jmp .L7db3d
.L7db04:
	mov rax, qword ptr [rbp - 304]
	mov rsi, qword ptr [rbp - 88]
	mov rdx, qword ptr [rbp - 80]
	lea rcx, [rip + aChained]
	lea rdi, [rip + aScriptHookAt0x]
	cmp byte ptr [rax], 0
	lea rax, [rip + byte_a816a4]
	cmove rcx, rax
	xor eax, eax
	call log_printf_7eef0
	mov dword ptr [rbp - 96], 1
.L7db3d:
	cmp byte ptr [rip + is_game_code_locked_v1003], 1
	jne .L7db75
	mov rdi, qword ptr [rbp - 80]
	mov rsi, qword ptr [rbp - 64]
	call hook_script_interpreter_860d0
	test rax, rax
	je .L7dc70
	inc dword ptr [rbp - 44]
	mov rsi, rax
	lea rdi, [rip + aOptionsWillDoN_0]
	xor eax, eax
	call log_printf_7eef0
	jmp .L7dc83
.L7db75:
	cmp dword ptr [rbp - 96], 0
	mov edi, dword ptr [rip + game_process_pid_v1003]
	sete al
	or al, byte ptr [rbp - 120]
	test al, 1
	jne .L7dca2
	movabs rbx, 627065225216
	lea rdx, [rbp - 288]
	mov ecx, 8
	mov qword ptr [rbp - 288], 0
	lea rsi, [rbx + 3648]
	call write_game_memory_83b50
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rsi, [rbx + 3656]
	lea rdx, [rbp - 288]
	mov ecx, 8
	mov qword ptr [rbp - 288], 0
	call write_game_memory_83b50
	mov esi, 153925632
	add rsi, qword ptr [rip + game_image_base_v1003]
	lea rdi, [rip + aWalkUnderwater]
	lea rdx, [rip + startup_data_b45de0]
	mov ecx, 76
	call choose_hook_location_86a80
	test rax, rax
	je .L7ddb0
	mov r14, rax
	mov rax, qword ptr [rip + game_image_base_v1003]
	mov byte ptr [rbp - 288], -23
	lea rsi, [rip + startup_data_a9eb21]
	lea rdx, [rbp - 288]
	mov ecx, r14d
	sub ecx, eax
	lea rdi, [rax + 20465696]
	add ecx, 4274501595
	mov dword ptr [rbp - 287], ecx
	mov ecx, 5
	call patch_game_code_85c50
	test eax, eax
	setns cl
	cmp eax, 2
	setne dl
	test cl, dl
	jne .L7dcfc
	lea rdi, [rip + aWalkUnderwater_0]
	jmp .L7dd94
.L7dc70:
	lea rdi, [rip + aScriptHookInTh]
	call log_line_7ede0
	mov dword ptr [rbp - 96], 1
.L7dc83:
	mov rdi, qword ptr [rbp - 64]
	call install_data_hooks_86790
	call publish_display_mode_869e0
	lea rdi, [rip + aTheGameSCodeIs]
	call log_line_7ede0
	jmp .L7e521
.L7dca2:
	movabs rbx, 627065225216
	lea rdx, [rbp - 288]
	mov ecx, 8
	mov qword ptr [rbp - 288], 0
	lea rsi, [rbx + 3672]
	call write_game_memory_83b50
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rsi, [rbx + 3680]
	lea rdx, [rbp - 332]
	mov ecx, 4
	mov dword ptr [rbp - 332], 0
	call write_game_memory_83b50
	jmp .L7e047
.L7dcfc:
	lea rdi, [rip + aWalkUnderwater_1]
	mov rsi, r14
	xor eax, eax
	call log_printf_7eef0
	mov esi, 153925728
	add rsi, qword ptr [rip + game_image_base_v1003]
	lea rdi, [rip + aWalkUnderwater_2]
	lea rdx, [rip + startup_data_b45e30]
	mov ecx, 42
	call choose_hook_location_86a80
	test rax, rax
	je .L7ddb0
	mov rcx, qword ptr [rip + game_image_base_v1003]
	mov r14, rax
	mov eax, 2415919104
	mov byte ptr [rbp - 288], -23
	lea rsi, [rip + startup_data_a877f8]
	mov edx, r14d
	add edx, eax
	sub edx, ecx
	lea rdi, [rcx + 14035723]
	mov ecx, 5
	add edx, 1865012464
	mov dword ptr [rbp - 287], edx
	lea rdx, [rbp - 288]
	call patch_game_code_85c50
	test eax, eax
	setns cl
	cmp eax, 2
	setne dl
	test cl, dl
	jne .L7dd9f
	lea rdi, [rip + aWalkUnderwater_3]
.L7dd94:
	mov esi, eax
	xor eax, eax
	call log_printf_7eef0
	jmp .L7ddb0
.L7dd9f:
	lea rdi, [rip + aWalkUnderwater_4]
	mov rsi, r14
	xor eax, eax
	call log_printf_7eef0
.L7ddb0:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rsi, [rbx + 3672]
	lea rdx, [rbp - 288]
	mov ecx, 8
	mov qword ptr [rbp - 288], 0
	call write_game_memory_83b50
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rsi, [rbx + 3680]
	lea rdx, [rbp - 332]
	mov ecx, 4
	mov dword ptr [rbp - 332], 0
	mov qword ptr [rbp - 304], rsi
	call write_game_memory_83b50
	xor r12d, r12d
	mov qword ptr [rbp - 88], 0
	mov dword ptr [rbp - 144], 0
	jmp .L7de36
.L7de1f:
	inc dword ptr [rbp - 144]
.L7de25:
	add r12, 64
	cmp r12, 1536
	je .L7dfdb
.L7de36:
	lea rax, [rip + startup_pointer_a36fe0]
	lea rsi, [rip + s2]
	mov rdi, qword ptr [r12 + rax]
	mov r14, qword ptr [r12 + rax + 16]
	mov qword ptr [rbp - 56], rdi
	vzeroupper
	call qword ptr [rip + strcmp_ptr]
	cmp r12, 192
	jne .L7deac
	test eax, eax
	jne .L7deac
	vmovdqu ymm0, ymmword ptr [r14]
	vmovups ymm1, ymmword ptr [r14 + 32]
	vmovups ymm2, ymmword ptr [r14 + 63]
	mov eax, dword ptr [rip + game_image_base_v1003]
	mov ecx, 234848256
	lea r14, [rbp - 288]
	add eax, ecx
	vmovups ymmword ptr [rbp - 256], ymm1
	vmovdqu ymmword ptr [rbp - 288], ymm0
	vmovups ymmword ptr [rbp - 225], ymm2
	mov dword ptr [rbp - 278], eax
	jmp .L7deb1
.L7deac:
	test r12, r12
	je .L7dec6
.L7deb1:
	lea rax, [rip + startup_pointer_a36fe0]
	mov rbx, qword ptr [r12 + rax + 8]
	cmp rbx, qword ptr [r12 + rax - 56]
	jne .L7ded2
	jmp .L7defb
.L7dec6:
	lea rax, [rip + startup_pointer_a36fe0]
	mov rbx, qword ptr [r12 + rax + 8]
.L7ded2:
	mov rsi, qword ptr [rip + game_image_base_v1003]
	lea rax, [rip + startup_pointer_a36fe0]
	mov rdi, qword ptr [rbp - 56]
	mov rdx, r14
	mov ecx, dword ptr [r12 + rax + 24]
	add rsi, rbx
	vzeroupper
	call choose_hook_location_86a80
	mov qword ptr [rbp - 88], rax
.L7defb:
	cmp qword ptr [rbp - 88], 0
	je .L7de25
	lea rax, [rip + startup_pointer_a36fe0]
	mov r13, qword ptr [rip + game_image_base_v1003]
	lea rdi, [rbp - 368]
	mov r14, qword ptr [r12 + rax + 32]
	mov rcx, qword ptr [r12 + rax + 40]
	mov rsi, qword ptr [r12 + rax + 48]
	mov eax, dword ptr [r12 + rax + 56]
	lea rdx, [r13 + r14]
	movsxd r15, eax
	mov qword ptr [rbp - 72], rcx
	mov qword ptr [rbp - 104], rdx
	mov rdx, r15
	vzeroupper
	call qword ptr [rip + memcpy_ptr]
	add r13d, ebx
	mov rax, qword ptr [rbp - 88]
	mov rdi, qword ptr [rbp - 104]
	mov rsi, qword ptr [rbp - 72]
	lea rdx, [rbp - 368]
	mov ecx, r15d
	sub eax, r13d
	add dword ptr [rbp - 367], eax
	call patch_game_code_85c50
	test eax, eax
	setns cl
	cmp eax, 2
	setne dl
	test cl, dl
	jne .L7dfa4
	add r14, qword ptr [rip + game_image_base_v1003]
	mov rsi, qword ptr [rbp - 56]
	mov ecx, eax
	lea rdi, [rip + aHookSSite0xLxC]
	xor eax, eax
	mov rdx, r14
	call log_printf_7eef0
	jmp .L7de25
.L7dfa4:
	cmp r12, 64
	jne .L7de1f
	mov edi, dword ptr [rip + game_process_pid_v1003]
	mov rsi, qword ptr [rbp - 304]
	lea rdx, [rbp - 452]
	mov ecx, 4
	mov dword ptr [rbp - 452], 2147483648
	call write_game_memory_83b50
	jmp .L7de1f
.L7dfdb:
	mov esi, dword ptr [rbp - 144]
	lea rdi, [rip + aMenuCodeHooksD]
	mov edx, 24
	xor eax, eax
	vzeroupper
	call log_printf_7eef0
	mov edi, 31205867
	add rdi, qword ptr [rip + game_image_base_v1003]
	lea rsi, [rip + startup_data_ab35f4]
	lea rdx, [rip + startup_data_a834da]
	mov ecx, 2
	call patch_game_code_85c50
	cmp eax, 3
	jae .L7e032
	mov eax, eax
	lea rcx, [rip + startup_data_b4cec0]
	movsxd rsi, dword ptr [rcx + 4*rax]
	add rsi, rcx
	jmp .L7e039
.L7e032:
	lea rsi, [rip + aWriteFailed]
.L7e039:
	lea rdi, [rip + aVehicleGlassAt]
	xor eax, eax
	call log_printf_7eef0
.L7e047:
	test byte ptr [rbp - 120], 2
	jne .L7e26c
	mov esi, 242067616
	add rsi, qword ptr [rip + game_image_base_v1003]
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rdx, [rbp - 128]
	mov ecx, 4
	mov dword ptr [rbp - 128], 0
	mov dword ptr [rbp - 308], 0
	call read_game_memory_81670
	mov dword ptr [rbp - 56], 1
	test eax, eax
	jne .L7e0ba
	mov esi, 234500176
	add rsi, qword ptr [rip + game_image_base_v1003]
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rdx, [rbp - 308]
	mov ecx, 4
	call read_game_memory_81670
	xor ecx, ecx
	test eax, eax
	setne cl
	mov dword ptr [rbp - 56], ecx
.L7e0ba:
	xor r13d, r13d
	mov dword ptr [rbp - 104], 0
	mov dword ptr [rbp - 144], 0
	jmp .L7e0f5
.L7e0d0:
	mov dword ptr [rbp + 4*r13 - 384], 4294967295
	mov dword ptr [rbp - 56], 1
.L7e0e3:
	add qword ptr [rbp - 112], 8
	inc r13
	cmp r13, 4
	je .L7e27f
.L7e0f5:
	mov r14, r13
	lea rax, [rip + startup_pointer_a375e0]
	mov rsi, qword ptr [rip + game_image_base_v1003]
	mov edi, dword ptr [rip + game_process_pid_v1003]
	vpxor xmm0, xmm0, xmm0
	lea rdx, [rbp + 8*r13 - 288]
	shl r14, 5
	vmovdqu xmmword ptr [rbp - 359], xmm0
	vmovdqa xmmword ptr [rbp - 368], xmm0
	mov rcx, qword ptr [r14 + rax]
	mov qword ptr [rbp - 88], rcx
	add rsi, rcx
	mov ecx, dword ptr [r14 + rax + 8]
	mov dword ptr [rbp - 120], ecx
	call read_game_memory_81670
	test eax, eax
	jne .L7e0d0
	mov edx, dword ptr [rbp - 120]
	lea rax, [rip + startup_pointer_a375e0]
	mov r15d, 1
	lea rbx, [rbp - 368]
	add r14, rax
	cmp edx, 2
	movsxd rcx, edx
	cmovge r15d, edx
	xor r12d, r12d
	mov qword ptr [rbp - 72], rcx
.L7e173:
	mov rax, qword ptr [rbp - 112]
	mov rdi, rbx
	lea rsi, [rip + a02x]
	movzx edx, byte ptr [rax + r12]
	xor eax, eax
	call qword ptr [rip + sprintf_ptr]
	inc r12
	add rbx, 3
	cmp r15, r12
	jne .L7e173
	mov r15, qword ptr [r14 + 16]
	mov rdx, qword ptr [rbp - 72]
	lea rdi, [rbp + 8*r13 - 288]
	mov rsi, r15
	call qword ptr [rip + memcmp_ptr]
	test eax, eax
	je .L7e205
	movsxd rbx, dword ptr [r14 + 12]
	mov rsi, qword ptr [r14 + 24]
	lea rdi, [rbp + 8*r13 - 288]
	mov rdx, rbx
	call qword ptr [rip + memcmp_ptr]
	mov edx, 2
	test eax, eax
	jne .L7e207
	mov eax, dword ptr [rbp - 120]
	lea rdi, [rbp + 8*r13 - 288]
	add r15, rbx
	add rdi, rbx
	mov rsi, r15
	sub eax, ebx
	movsxd rdx, eax
	call qword ptr [rip + memcmp_ptr]
	cmp eax, 1
	mov edx, 2
	sbb edx, 0
	jmp .L7e207
.L7e205:
	xor edx, edx
.L7e207:
	xor eax, eax
	cmp edx, 2
	lea rcx, [rip + aAnotherModSPat]
	lea rsi, [rip + aOurs]
	mov dword ptr [rbp + 4*r13 - 384], edx
	lea rdi, [rip + a60FpsSite0xLxS]
	sete al
	add dword ptr [rbp - 144], eax
	xor eax, eax
	cmp edx, 1
	cmove rcx, rsi
	sete al
	mov rsi, qword ptr [rbp - 88]
	add rsi, qword ptr [rip + game_image_base_v1003]
	add dword ptr [rbp - 104], eax
	test edx, edx
	lea rax, [rip + aOriginal]
	lea rdx, [rbp - 368]
	cmove rcx, rax
	xor eax, eax
	call log_printf_7eef0
	jmp .L7e0e3
.L7e26c:
	lea rdi, [rip + aDbgSkipTheFour]
	xor eax, eax
	call log_printf_7eef0
	jmp .L7e430
.L7e27f:
	mov esi, dword ptr [rbp - 128]
	test esi, esi
	je .L7e295
	mov eax, esi
	xor edx, edx
	shr eax
	add eax, 1000000
	div esi
	jmp .L7e297
.L7e295:
	xor eax, eax
.L7e297:
	mov ecx, dword ptr [rbp - 308]
	mov dword ptr [rbp - 368], eax
	mov edx, eax
	lea rdi, [rip + a60FpsGameTarge]
	xor eax, eax
	call log_printf_7eef0
	cmp dword ptr [rbp - 144], 0
	jne .L7e2cc
	mov eax, dword ptr [rbp - 308]
	test eax, eax
	je .L7e2e9
	cmp dword ptr [rbp - 104], 0
	jne .L7e2e9
.L7e2cc:
	or byte ptr [rbp - 172], 4
	inc dword ptr [rbp - 44]
	lea rdi, [rip + a60FpsModeOffAn]
	xor eax, eax
	call log_printf_7eef0
	jmp .L7e3f8
.L7e2e9:
	cmp dword ptr [rbp - 56], 0
	jne .L7e3e0
	mov ecx, 4294966295
	add ecx, dword ptr [rbp - 368]
	cmp ecx, 4294966295
	jbe .L7e3e0
	test eax, eax
	jne .L7e339
	mov esi, 234500176
	add rsi, qword ptr [rip + game_image_base_v1003]
	mov edi, dword ptr [rip + game_process_pid_v1003]
	lea rdx, [rbp - 368]
	mov ecx, 4
	call write_game_memory_83b50
	test eax, eax
	jne .L7e3e9
.L7e339:
	lea r15, [rip + startup_pointer_a375f8]
	lea rbx, [rip + a60FpsSite0xLxS_0]
	xor r12d, r12d
.L7e34a:
	cmp dword ptr [rbp + 4*r12 - 384], 0
	mov r13b, 1
	jne .L7e3a2
	mov r14, qword ptr [r15 - 24]
	mov rdi, qword ptr [rip + game_image_base_v1003]
	mov rsi, qword ptr [r15 - 8]
	mov rdx, qword ptr [r15]
	mov ecx, dword ptr [r15 - 12]
	add rdi, r14
	call patch_game_code_85c50
	add r14, qword ptr [rip + game_image_base_v1003]
	test eax, eax
	lea rdx, [rip + aFailed]
	lea rax, [rip + aWritten]
	mov rdi, rbx
	sete r13b
	cmove rdx, rax
	xor eax, eax
	mov rsi, r14
	call log_printf_7eef0
.L7e3a2:
	cmp r12, 2
	ja .L7e3b4
	inc r12
	add r15, 32
	test r13b, r13b
	jne .L7e34a
.L7e3b4:
	test r13b, r13b
	je .L7e3e9
	or byte ptr [rbp - 172], 2
	mov esi, dword ptr [rbp - 308]
	test esi, esi
	jne .L7e3d0
	mov esi, dword ptr [rbp - 368]
.L7e3d0:
	lea rdi, [rip + a60FpsModeReady]
	xor eax, eax
	call log_printf_7eef0
	jmp .L7e3f8
.L7e3e0:
	lea rdi, [rip + a60FpsModeOffSi]
	jmp .L7e3f3
.L7e3e9:
	inc dword ptr [rbp - 44]
	lea rdi, [rip + a60FpsModeOffAS]
.L7e3f3:
	call log_line_7ede0
.L7e3f8:
	call enable_120hz_output_80d60
	cmp dword ptr [rip + is_120hz_patch_applied_v1003], 0
	je .L7e40d
	or byte ptr [rbp - 172], 8
.L7e40d:
	call publish_display_mode_869e0
	mov edi, dword ptr [rip + game_process_pid_v1003]
	mov rsi, qword ptr [rbp - 392]
	lea rdx, [rbp - 172]
	mov ecx, 4
	call write_game_memory_83b50
.L7e430:
	call publish_model_swap_state_86c00
	mov eax, dword ptr [rip + vipatch_config_mask_v1003]
	test eax, 2048
	je .L7e4b1
	mov edi, 11
	mov esi, 1
	call apply_vipatch_86d50
	cmp eax, 1
	ja .L7e45d
	or byte ptr [rip + startup_data_4460da1], 8
.L7e45d:
	cmp eax, 1
	jne .L7e469
	or byte ptr [rip + startup_data_4460d9d], 8
.L7e469:
	test eax, eax
	lea rcx, [rip + aApplied]
	lea rsi, [rip + aAlreadyThereAn]
	lea rdx, [rip + aWriteFailed_0]
	lea rdi, [rip + aSS_0]
	cmove rsi, rcx
	cmp eax, 2
	lea rax, [rip + aOtherBytesTher]
	cmove rdx, rax
	cmovb rdx, rsi
	lea rsi, [rip + aWeatherFix]
	xor eax, eax
	call log_printf_7eef0
	mov eax, dword ptr [rip + vipatch_config_mask_v1003]
.L7e4b1:
	test eax, 4096
	je .L7e521
	mov edi, 12
	mov esi, 1
	call apply_vipatch_86d50
	cmp eax, 1
	ja .L7e4d3
	or byte ptr [rip + startup_data_4460da1], 16
.L7e4d3:
	cmp eax, 1
	jne .L7e4df
	or byte ptr [rip + startup_data_4460d9d], 16
.L7e4df:
	test eax, eax
	lea rcx, [rip + aApplied]
	lea rsi, [rip + aAlreadyThereAn]
	lea rdx, [rip + aWriteFailed_0]
	lea rdi, [rip + aSS_0]
	cmove rsi, rcx
	cmp eax, 2
	lea rax, [rip + aOtherBytesTher]
	cmove rdx, rax
	cmovb rdx, rsi
	lea rsi, [rip + aWeatherFixClas]
	xor eax, eax
	call log_printf_7eef0
.L7e521:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	movabs rax, 627065225216
	lea rdx, [rip + vipatch_applied_mask_v1003]
	mov ecx, 4
	lea rsi, [rax + 2116]
	call write_game_memory_83b50
	xor r14d, r14d
	lea rbx, [rbp - 288]
	mov dword ptr [rbp - 288], 0
.L7e55d:
	mov edi, 16000
	call qword ptr [rip + usleep_ptr]
	cmp qword ptr [rip + menu_mailbox_address_v1003], 0
	je .L7e577
	call serve_emote_requests_87120
.L7e577:
	mov edi, dword ptr [rip + game_process_pid_v1003]
	mov rsi, qword ptr [rbp - 416]
	mov rdx, rbx
	mov ecx, 4
	call read_game_memory_81670
	mov eax, dword ptr [rbp - 288]
	cmp r14d, 178
	ja .L7e5a7
	inc r14d
	test eax, eax
	je .L7e55d
.L7e5a7:
	cmp qword ptr [rip + is_game_modified_v1003], 0
	je .L7e5cd
	test eax, eax
	je .L7e5cd
	lea rdi, [rip + aDataLeonidaCon_2]
	call qword ptr [rip + remove_ptr]
	mov qword ptr [rip + is_game_modified_v1003], 0
.L7e5cd:
	call service_menu_requests_87760
	mov esi, dword ptr [rbp - 288]
	test esi, esi
	je .L7e5ef
	cmp esi, 1
	je .L7e60a
	cmp esi, 2
	jne .L7e618
	lea rdi, [rip + aMenuLogWritten]
	jmp .L7e611
.L7e5ef:
	cmp dword ptr [rbp - 168], 0
	lea rax, [rip + aMenuLogNoAnswe]
	lea rdi, [rip + aMenuLogNotAvai]
	cmove rdi, rax
	jmp .L7e611
.L7e60a:
	lea rdi, [rip + aMenuLogDataLeo]
.L7e611:
	call log_line_7ede0
	jmp .L7e626
.L7e618:
	lea rdi, [rip + aMenuLogOpenFai]
	xor eax, eax
	call log_printf_7eef0
.L7e626:
	mov esi, dword ptr [rbp - 44]
	lea rdi, [rip + aDWarnings]
	xor eax, eax
	call log_printf_7eef0
	call read_saved_theme_name_80c20
	cmp dword ptr [rbp - 96], 0
	lea rax, [rip + aMenuSLoadedBut]
	lea rdi, [rip + aMenuSLoadedOpe]
	lea rdx, [rip + loaded_version_or_theme_name_v1003]
	lea rsi, [rbp - 1472]
	cmove rdi, rax
	xor eax, eax
	call notify_and_log_7efb0
	mov edi, dword ptr [rip + game_process_pid_v1003]
	movabs rsi, 627065225216
	lea rdx, [rbp - 288]
	mov ecx, 4
	mov dword ptr [rbp - 288], 1
	add rsi, 2108
	call write_game_memory_83b50
	test eax, eax
	je .L7e6a9
	lea rdi, [rip + aMenuReadyFlagW]
	call log_line_7ede0
.L7e6a9:
	mov edi, dword ptr [rip + loader_startup_descriptor_v1003]
	test edi, edi
	js .L7e6b9
	call qword ptr [rip + close_ptr]
.L7e6b9:
	cmp dword ptr [rip + is_direct_memory_access_enabled_v1003], 0
	mov dword ptr [rip + loader_startup_descriptor_v1003], 4294967295
	mov byte ptr [rip + is_menu_service_allowed_v1003], 1
	jne .L7e6dd
	cmp qword ptr [rip + menu_mailbox_address_v1003], 0
	jne .L7e6fd
.L7e6dd:
	mov edi, dword ptr [rip + ps5debug_socket_v1003]
	call qword ptr [rip + close_ptr]
	cmp qword ptr [rip + menu_mailbox_address_v1003], 0
	mov dword ptr [rip + ps5debug_socket_v1003], 4294967295
	je .L7e718
.L7e6fd:
	lea rdi, [rip + aHelperRunningU]
	call log_line_7ede0
	cmp qword ptr [rip + menu_mailbox_address_v1003], 0
	je .L7e718
	call start_airplay_receiver_89b00
.L7e718:
	cmp byte ptr [rbp - 160], 0
	mov rax, qword ptr [rbp - 64]
	mov qword ptr [rip + long_4470ef0], rax
	je .L7e742
	lea rdi, [rip + aNoteC2Off]
	call log_line_7ede0
	mov qword ptr [rbp - 112], 0
	jmp .L7e782
.L7e742:
	lea rsi, [rbp - 288]
	mov edi, 4
	call qword ptr [rip + clock_gettime_ptr]
	movabs rdx, 4835703278458516699
	imul rax, qword ptr [rbp - 288], 1000
	mulx rcx, rcx, qword ptr [rbp - 280]
	shr rcx, 18
	lea rax, [rax + rcx + 30000]
	mov qword ptr [rbp - 112], rax
.L7e782:
	xor edi, edi
	call qword ptr [rip + time_ptr]
	lea r14, [rbp - 288]
	xor ecx, ecx
	mov qword ptr [rbp - 88], rax
	mov dword ptr [rbp - 120], 0
	mov qword ptr [rbp - 56], 0
	mov qword ptr [rbp - 160], 0
	mov qword ptr [rbp - 72], 0
	jmp .L7e7c8
.L7e7bb:
	mov rcx, r15
	cmp r13d, 59
	jg .L7ec41
.L7e7c8:
	mov edi, 4
	mov rsi, r14
	mov r15, rcx
	call qword ptr [rip + clock_gettime_ptr]
	movabs rdx, 4835703278458516699
	imul rax, qword ptr [rbp - 288], 1000
	mov r12d, 16
	mulx rcx, rcx, qword ptr [rbp - 280]
	shr rcx, 18
	add rcx, rax
	mov rax, qword ptr [rip + menu_mailbox_address_v1003]
	cmp rcx, qword ptr [rip + next_service_at_v1003]
	jb .L7e848
	test rax, rax
	je .L7e828
	cmp dword ptr [rip + is_direct_memory_access_enabled_v1003], 0
	mov r12d, 33
	jne .L7e851
.L7e828:
	cmp dword ptr [rip + menu_blackbox_file_v1003], 0
	mov ecx, 150
	mov r12d, 250
	jns .L7e841
	mov ecx, 250
.L7e841:
	test rax, rax
	cmovne r12d, ecx
.L7e848:
	test rax, rax
	je .L7e917
.L7e851:
	mov edi, 4
	mov rsi, r14
	mov ebx, r12d
	call qword ptr [rip + clock_gettime_ptr]
	movabs rdx, 4835703278458516699
	imul rax, qword ptr [rbp - 288], 1000
	mulx rdi, rdi, qword ptr [rbp - 280]
	shr rdi, 18
	add rdi, rax
	call service_online_requests_89b50
	mov rdi, qword ptr [rip + menu_mailbox_address_v1003]
	mov r12d, eax
	cmp ebx, eax
	cmovb r12d, ebx
	test rdi, rdi
	je .L7e917
	add rdi, -63488
	call service_movie_playback_8df00
	cmp r12d, eax
	cmovge r12d, eax
	cmp qword ptr [rip + menu_mailbox_address_v1003], 0
	je .L7e917
	cmp dword ptr [rip + has_fast_mailbox_v1003], 0
	je .L7e917
	mov edi, 4
	mov rsi, r14
	call qword ptr [rip + clock_gettime_ptr]
	movabs rdx, 4835703278458516699
	imul rax, qword ptr [rbp - 288], 1000
	mulx rcx, rcx, qword ptr [rbp - 280]
	shr rcx, 18
	add rcx, rax
	mov rax, qword ptr [rip + fast_mailbox_last_time_v1003]
	mov edx, eax
	sub edx, ecx
	cmp rax, rcx
	mov ecx, 1
	cmovbe edx, ecx
	cmp r12d, edx
	cmovge r12d, edx
.L7e917:
	cmp dword ptr [rip + is_online_enabled_v1003], 1
	sbb eax, eax
	or eax, dword ptr [rip + online_server_socket_v1003]
	mov dword ptr [rbp - 288], eax
	mov dword ptr [rbp - 284], 1
	js .L7e94b
	mov rdi, r14
	mov esi, 1
	mov edx, r12d
	call qword ptr [rip + poll_ptr]
	jmp .L7e958
.L7e94b:
	imul edi, r12d, 1000
	call qword ptr [rip + usleep_ptr]
.L7e958:
	xor edi, edi
	call qword ptr [rip + time_ptr]
	mov r13, rax
	sub r13d, dword ptr [rbp - 88]
	mov edi, 4
	mov rsi, r14
	call qword ptr [rip + clock_gettime_ptr]
	movabs rdx, 4835703278458516699
	imul rax, qword ptr [rbp - 288], 1000
	mulx r12, r12, qword ptr [rbp - 280]
	shr r12, 18
	add r12, rax
	mov rdi, r12
	call is_game_closed_907e0
	test eax, eax
	jne .L7ec11
	cmp r13d, 60
	setl al
	cmp dword ptr [rbp - 120], 0
	setne cl
	or cl, al
	jne .L7e9cf
	lea rdi, [rip + aGameAlive60SAf]
	call log_line_7ede0
	mov dword ptr [rbp - 120], 1
.L7e9cf:
	call clear_vipatch_crash_guard_90840
	mov rax, qword ptr [rip + is_game_modified_v1003]
	dec rax
	cmp rax, r12
	jae .L7ea35
	mov rdi, qword ptr [rbp - 416]
	lea rax, [r12 + 1000]
	mov rsi, r14
	mov edx, 4
	mov dword ptr [rbp - 288], 0
	mov qword ptr [rip + is_game_modified_v1003], rax
	call read_menu_memory_908c0
	test eax, eax
	jne .L7ea35
	cmp dword ptr [rbp - 288], 0
	je .L7ea35
	lea rdi, [rip + aDataLeonidaCon_2]
	call qword ptr [rip + remove_ptr]
	mov qword ptr [rip + is_game_modified_v1003], 0
.L7ea35:
	cmp qword ptr [rip + menu_mailbox_address_v1003], 0
	je .L7e7bb
	cmp qword ptr [rbp - 112], 0
	je .L7ea6e
	cmp r12, qword ptr [rbp - 112]
	jb .L7ea76
	call handle_menu_control_page_908f0
	test eax, eax
	lea rcx, [r12 + 60000]
	mov eax, 0
	cmovne rcx, rax
	mov qword ptr [rbp - 112], rcx
	jmp .L7ea76
.L7ea6e:
	mov qword ptr [rbp - 112], 0
.L7ea76:
	mov rdi, r12
	call service_fast_mailbox_90c30
	cmp r12, qword ptr [rbp - 72]
	jb .L7ea95
	lea rax, [r12 + 132]
	mov qword ptr [rbp - 72], rax
	call save_menu_blackbox_90fa0
.L7ea95:
	cmp r12, qword ptr [rbp - 56]
	jae .L7eb15
	cmp dword ptr [rip + is_direct_memory_access_enabled_v1003], 0
	mov rcx, r15
	sete al
	cmp r12, qword ptr [rip + next_service_at_v1003]
	setae dl
	test al, dl
	jne .L7e7c8
	mov rcx, r15
	cmp r12, qword ptr [rbp - 160]
	jb .L7e7c8
	call serve_emote_requests_87120
	mov r13d, eax
	call serve_data_file_pages_914a0
	mov ebx, eax
	xor eax, eax
	cmp r12, qword ptr [rip + next_service_at_v1003]
	jae .L7eafa
	mov rdi, qword ptr [rip + menu_mailbox_address_v1003]
	mov rax, -63488
	add rdi, rax
	call service_web_browser_918c0
.L7eafa:
	or ebx, r13d
	lea rcx, [r12 + 16]
	mov qword ptr [rbp - 160], rcx
	or ebx, eax
	mov rcx, r15
	jne .L7eb3f
	jmp .L7e7c8
.L7eb15:
	lea rax, [r12 + 250]
	mov qword ptr [rbp - 56], rax
	lea rax, [r12 + 16]
	mov qword ptr [rbp - 160], rax
	call service_menu_requests_87760
	mov ecx, 0
	test eax, eax
	je .L7e7c8
.L7eb3f:
	mov eax, dword ptr [rip + is_direct_memory_access_enabled_v1003]
	test r15, r15
	cmove r15, r12
	sub r12, r15
	cmp r12, 10000
	jb .L7ebcd
	test eax, eax
	lea rsi, [rip + aKernel]
	lea rax, [rip + aPs5debug]
	lea rdi, [rip + aHelperGameMemo]
	cmove rsi, rax
	xor eax, eax
	call log_printf_7eef0
	call stop_online_services_92460
	.byte 0x67,0xe8,0x9b,0x07,0x07,0x00
	call stop_web_fetch_thread_924a0
	call stop_airplay_receiver_92500
	call stop_movie_playback_92580
	call stop_header_picture_thread_92750
	mov edi, dword ptr [rip + ps5debug_socket_v1003]
	mov rcx, r15
	mov qword ptr [rip + menu_mailbox_address_v1003], 0
	test edi, edi
	js .L7e7c8
	call qword ptr [rip + close_ptr]
	mov dword ptr [rip + ps5debug_socket_v1003], 4294967295
	mov rcx, r15
	jmp .L7e7c8
.L7ebcd:
	mov rcx, r15
	test eax, eax
	jne .L7e7c8
	test byte ptr [rip + is_ps5debug_broken_v1003], 1
	mov rcx, r15
	je .L7e7c8
	call connect_ps5debug_7f570
	mov rcx, r15
	test eax, eax
	je .L7e7c8
	lea rdi, [rip + aHelperPs5debug]
	mov esi, r12d
	xor eax, eax
	call log_printf_7eef0
	mov rcx, r15
	jmp .L7e7c8
.L7ec11:
	cmp r13d, 60
	jl .L7ec30
	mov eax, r13d
	mov esi, 2290649225
	lea rdi, [rip + aHelperGameClos]
	imul rsi, rax
	shr rsi, 37
	jmp .L7ec3a
.L7ec30:
	lea rdi, [rip + aGameGoneDSAfte]
	mov esi, r13d
.L7ec3a:
	xor eax, eax
	call log_printf_7eef0
.L7ec41:
	.byte 0x67,0xe8,0xd9,0x06,0x07,0x00
	call stop_web_fetch_thread_924a0
	.byte 0x67,0xe8,0xde,0x3c,0x06,0x00
	call stop_airplay_receiver_92500
	call stop_movie_playback_92580
	call stop_header_picture_thread_92750
	call stop_online_services_92460
	mov rdi, qword ptr [rip + long_447af60]
	test rdi, rdi
	je .L7ec78
	call qword ptr [rip + fclose_ptr]
.L7ec78:
	mov rax, qword ptr [rip + vipatch_applying_since_v1003]
	or rax, qword ptr [rip + risky_option_started_at_v1003]
	je .L7ec8d
	call check_third_party_mod_crash_7f670
.L7ec8d:
	call stop_goodloader_927a0
	mov esi, dword ptr [rbp - 44]
	lea rdi, [rip + aExit0DWarnings]
	xor ebx, ebx
	jmp .L7c6f2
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
	.size run_loader_78af0, . - run_loader_78af0
.endif
