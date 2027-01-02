// The exact code of loader/library_loader.c, function by function. Assembled, it is byte for byte what the original has.
	.include "loader/names.inc"
	.intel_syntax noprefix

// Looks for a library file in the system, homebrew and library path folders.
.ifndef FROM_C_find_library_file
	.section .text.find_library_file,"ax",@progbits
	.globl find_library_file
	.type find_library_file,@function
find_library_file:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 1544
	mov qword ptr [rbp - 48], 255
	mov r15d, 4294967295
	test rdi, rdi
	je .L3eb0
	mov rbx, rsi
	test rsi, rsi
	je .L3eb0
	mov r14, rdi
	cmp byte ptr [rdi], 0
	je .L3eb0
	mov byte ptr [rbx], 0
	cmp byte ptr [r14], 47
	jne .L3b93
	lea rdx, [rbp - 304]
	mov edi, 188
	mov rsi, r14
	xor eax, eax
	.byte 0x67,0xe8,0x1d,0xc8,0xff,0xff
	mov r15, rax
	test r15d, r15d
	jne .L3eb0
	mov rdi, rbx
	mov rsi, r14
	call qword ptr [rip + linker_strcpy]
	xor r15d, r15d
	jmp .L3eb0
.L3b93:
	lea rsi, [rip + aSystemPrivLibS]
	xor r15d, r15d
	mov rdi, rbx
	mov rdx, r14
	xor eax, eax
	call qword ptr [rip + linker_sprintf]
	lea rdx, [rbp - 304]
	mov edi, 188
	mov rsi, rbx
	xor eax, eax
	.byte 0x67,0xe8,0xce,0xc7,0xff,0xff
	test rax, rax
	je .L3eb0
	lea rsi, [rip + aSystemCommonLi]
	xor r15d, r15d
	mov rdi, rbx
	mov rdx, r14
	xor eax, eax
	call qword ptr [rip + linker_sprintf]
	lea rdx, [rbp - 304]
	mov edi, 188
	mov rsi, rbx
	xor eax, eax
	.byte 0x67,0xe8,0x96,0xc7,0xff,0xff
	test rax, rax
	je .L3eb0
	lea rsi, [rip + aSystemExPrivEx]
	xor r15d, r15d
	mov rdi, rbx
	mov rdx, r14
	xor eax, eax
	call qword ptr [rip + linker_sprintf]
	lea rdx, [rbp - 304]
	mov edi, 188
	mov rsi, rbx
	xor eax, eax
	.byte 0x67,0xe8,0x5e,0xc7,0xff,0xff
	test rax, rax
	je .L3eb0
	lea rsi, [rip + aSystemExCommon]
	xor r15d, r15d
	mov rdi, rbx
	mov rdx, r14
	xor eax, eax
	call qword ptr [rip + linker_sprintf]
	lea rdx, [rbp - 304]
	mov edi, 188
	mov rsi, rbx
	xor eax, eax
	.byte 0x67,0xe8,0x26,0xc7,0xff,0xff
	test rax, rax
	je .L3eb0
	xor r15d, r15d
	lea rdx, [rbp - 560]
	lea rcx, [rbp - 48]
	mov edi, 602
	xor esi, esi
	xor eax, eax
	.byte 0x67,0xe8,0x00,0xc7,0xff,0xff
	test rax, rax
	je .L3dbf
.L3c99:
	lea rdi, [rip + aLdLibraryPath]
	call qword ptr [rip + linker_getenv]
	test rax, rax
	je .L3d1c
	mov r12, rax
	movzx eax, byte ptr [rax]
	test al, al
	je .L3d1c
	inc r12
	xor r15d, r15d
	lea r13, [rip + do_syscall]
	jmp .L3d04
.L3cc4:
	mov word ptr [rbx + r15 + 1], 47
	mov rdi, rbx
	mov rsi, r14
	call qword ptr [rip + linker_strcat]
	xor r15d, r15d
	mov edi, 188
	mov rsi, rbx
	lea rdx, [rbp - 304]
	xor eax, eax
	call r13
	test rax, rax
	je .L3eb0
.L3cf8:
	movzx eax, byte ptr [r12]
	inc r12
	test al, al
	je .L3d1c
.L3d04:
	mov byte ptr [rbx + r15], al
	cmp byte ptr [rbx + r15 + 1], 58
	je .L3cc4
	cmp byte ptr [r12], 0
	je .L3cc4
	inc r15
	jmp .L3cf8
.L3d1c:
	lea rsi, [rip + aUserHomebrewLi]
	xor r15d, r15d
	mov rdi, rbx
	mov rdx, r14
	xor eax, eax
	call qword ptr [rip + linker_sprintf]
	lea rdx, [rbp - 304]
	mov edi, 188
	mov rsi, rbx
	xor eax, eax
	.byte 0x67,0xe8,0x45,0xc6,0xff,0xff
	test rax, rax
	je .L3eb0
	xor r15d, r15d
	lea rsi, [rbp - 1584]
	mov edi, 326
	mov edx, 1024
	xor eax, eax
	.byte 0x67,0xe8,0x20,0xc6,0xff,0xff
	test rax, rax
	jne .L3db1
	lea rsi, [rip + aSS]
	lea rdx, [rbp - 1584]
	mov rdi, rbx
	mov rcx, r14
	xor eax, eax
	call qword ptr [rip + linker_sprintf]
	lea rdx, [rbp - 304]
	mov edi, 188
	mov rsi, rbx
	xor eax, eax
	.byte 0x67,0xe8,0xe8,0xc5,0xff,0xff
	test rax, rax
	je .L3eb0
.L3db1:
	mov byte ptr [rbx], 0
	mov r15d, 4294967295
	jmp .L3eb0
.L3dbf:
	lea rsi, [rip + aSPrivLibS]
	lea rdx, [rbp - 560]
	mov rdi, rbx
	mov rcx, r14
	xor eax, eax
	call qword ptr [rip + linker_sprintf]
	lea rdx, [rbp - 304]
	mov edi, 188
	mov rsi, rbx
	xor eax, eax
	.byte 0x67,0xe8,0x9e,0xc5,0xff,0xff
	test rax, rax
	je .L3eb0
	lea rsi, [rip + aSCommonLibS]
	xor r15d, r15d
	lea rdx, [rbp - 560]
	mov rdi, rbx
	mov rcx, r14
	xor eax, eax
	call qword ptr [rip + linker_sprintf]
	lea rdx, [rbp - 304]
	mov edi, 188
	mov rsi, rbx
	xor eax, eax
	.byte 0x67,0xe8,0x5f,0xc5,0xff,0xff
	test rax, rax
	je .L3eb0
	lea rsi, [rip + aSPrivExLibS]
	xor r15d, r15d
	lea rdx, [rbp - 560]
	mov rdi, rbx
	mov rcx, r14
	xor eax, eax
	call qword ptr [rip + linker_sprintf]
	lea rdx, [rbp - 304]
	mov edi, 188
	mov rsi, rbx
	xor eax, eax
	.byte 0x67,0xe8,0x24,0xc5,0xff,0xff
	test rax, rax
	je .L3eb0
	lea rsi, [rip + aSCommonExLibS]
	xor r15d, r15d
	lea rdx, [rbp - 560]
	mov rdi, rbx
	mov rcx, r14
	xor eax, eax
	call qword ptr [rip + linker_sprintf]
	lea rdx, [rbp - 304]
	mov edi, 188
	mov rsi, rbx
	xor eax, eax
	.byte 0x67,0xe8,0xe9,0xc4,0xff,0xff
	test rax, rax
	jne .L3c99
.L3eb0:
	mov eax, r15d
	add rsp, 1544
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
	int3
	.size find_library_file, . - find_library_file
.endif

// Loads a needed library, reusing a loaded one, as an ELF file or a system sprx.
.ifndef FROM_C_load_dynamic_library
	.section .text.load_dynamic_library,"ax",@progbits
	.globl load_dynamic_library
	.type load_dynamic_library,@function
load_dynamic_library:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 1032
	mov r14, rsi
	mov rbx, rdi
	mov rax, rdi
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L3ef0:
	test rax, rax
	je .L3f06
	mov r15, rax
	mov rax, qword ptr [rax + 1104]
	test rax, rax
	jne .L3ef0
	jmp .L3f09
.L3f06:
	xor r15d, r15d
.L3f09:
	lea rsi, [rbp - 1056]
	mov rdi, r14
	call find_library_file
	test eax, eax
	je .L3f2c
	lea rdi, [rbp - 1056]
	mov rsi, r14
	call qword ptr [rip + linker_strcpy]
.L3f2c:
	lea rsi, [rbp - 1056]
	mov rdi, r15
	call find_loaded_library
	test rax, rax
	je .L3ff1
	mov r15, rax
	mov edi, 1
	mov esi, 1136
	call qword ptr [rip + linker_calloc]
	mov r14, rax
	mov qword ptr [rax + 1104], rbx
	mov qword ptr [rax + 1128], r15
	lea rax, [rip + open_shared_library_once]
	mov qword ptr [r14], rax
	lea rax, [rip + inside_4100]
	mov qword ptr [r14 + 8], rax
	lea rax, [rip + inside_4110]
	mov qword ptr [r14 + 16], rax
	lea rax, [rip + inside_4130]
	mov qword ptr [r14 + 24], rax
	lea rax, [rip + inside_4150]
	mov qword ptr [r14 + 32], rax
	lea rax, [rip + close_proxy_library]
	mov qword ptr [r14 + 40], rax
	lea rax, [rip + free_proxy_library]
	mov qword ptr [r14 + 48], rax
	mov dword ptr [r14 + 1096], 0
	mov rax, qword ptr [r15 + 1080]
	mov qword ptr [r14 + 1080], rax
	mov rax, qword ptr [r15 + 1088]
	mov qword ptr [r14 + 1088], rax
	lea rdi, [r14 + 56]
	add r15, 56
	mov rsi, r15
	call qword ptr [rip + linker_strcpy]
	mov rax, r14
	jmp .L4038
.L3ff1:
	lea rdi, [rip + aSprx]
	call qword ptr [rip + linker_strlen]
	mov r15, rax
	mov rdi, r14
	call qword ptr [rip + linker_strlen]
	cmp rax, r15
	jb .L402c
	add rax, r14
	sub rax, r15
	lea rsi, [rip + aSprx]
	mov rdi, rax
	mov rdx, r15
	call qword ptr [rip + linker_strncmp]
	test eax, eax
	je .L4046
.L402c:
	mov rdi, rbx
	mov rsi, r14
	.byte 0x67,0xe8,0xf8,0x05,0x00,0x00
.L4038:
	add rsp, 1032
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
.L4046:
	mov rdi, rbx
	mov rsi, r14
	.byte 0x67,0xe8,0xfe,0x14,0x00,0x00
	jmp .L4038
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
	.size load_dynamic_library, . - load_dynamic_library
.endif

// Searches the library tree for one with a given path.
.ifndef FROM_C_find_loaded_library
	.section .text.find_loaded_library,"ax",@progbits
	.globl find_loaded_library
	.type find_loaded_library,@function
find_loaded_library:
.L4060:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	test rdi, rdi
	je .L40bb
	mov r14, rsi
	mov rbx, rdi
	add rdi, 56
	call qword ptr [rip + linker_strcmp]
	test eax, eax
	je .L40c2
	mov r15, qword ptr [rbx + 1112]
	xor ebx, ebx
	test r15, r15
	je .L40c2
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L40a0:
	mov rdi, qword ptr [r15]
	mov rsi, r14
	call .L4060
	test rax, rax
	jne .L40bf
	mov r15, qword ptr [r15 + 8]
	test r15, r15
	jne .L40a0
	jmp .L40c2
.L40bb:
	xor ebx, ebx
	jmp .L40c2
.L40bf:
	mov rbx, rax
.L40c2:
	mov rax, rbx
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size find_loaded_library, . - find_loaded_library
.endif

// Runs a proxy library's open method only on the first reference.
.ifndef FROM_C_open_shared_library_once
	.section .text.open_shared_library_once,"ax",@progbits
	.globl open_shared_library_once
	.type open_shared_library_once,@function
open_shared_library_once:
	mov rdi, qword ptr [rdi + 1128]
	test rdi, rdi
	je .L40f2
	mov ecx, dword ptr [rdi + 1096]
	lea eax, [rcx + 1]
	mov dword ptr [rdi + 1096], eax
	xor eax, eax
	test ecx, ecx
	je .L40f8
	ret
.L40f2:
	mov eax, 4294967295
	ret
.L40f8:
	jmp qword ptr [rdi]
	int3
	int3
	int3
	int3
	int3
	int3
	.globl inside_4100
inside_4100:
	xor eax, eax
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
	.globl inside_4110
inside_4110:
	mov rdi, qword ptr [rdi + 1128]
	test rdi, rdi
	sete al
	test rsi, rsi
	sete cl
	or cl, al
	jne .L412d
	mov rax, qword ptr [rdi + 16]
	jmp rax
.L412d:
	xor eax, eax
	ret
	.globl inside_4130
inside_4130:
	mov rdi, qword ptr [rdi + 1128]
	test rdi, rdi
	sete al
	test rsi, rsi
	sete cl
	or cl, al
	jne .L414d
	mov rax, qword ptr [rdi + 24]
	jmp rax
.L414d:
	xor eax, eax
	ret
	.globl inside_4150
inside_4150:
	xor eax, eax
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
	.size open_shared_library_once, . - open_shared_library_once
.endif

// Closes the real library behind a proxy entry.
.ifndef FROM_C_close_proxy_library
	.section .text.close_proxy_library,"ax",@progbits
	.globl close_proxy_library
	.type close_proxy_library,@function
close_proxy_library:
	mov rdi, qword ptr [rdi + 1128]
	jmp close_library_reference
	int3
	int3
	int3
	int3
	.size close_proxy_library, . - close_proxy_library
.endif

// Thunk that frees a proxy library entry.
.ifndef FROM_C_free_proxy_library
	.section .text.free_proxy_library,"ax",@progbits
	.globl free_proxy_library
	.type free_proxy_library,@function
free_proxy_library:
	jmp qword ptr [rip + linker_free]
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
	.size free_proxy_library, . - free_proxy_library
.endif

// Raises a library's reference count and opens it on the first use.
.ifndef FROM_C_open_library_reference
	.section .text.open_library_reference,"ax",@progbits
	.globl open_library_reference
	.type open_library_reference,@function
open_library_reference:
	test rdi, rdi
	je .L419b
	mov ecx, dword ptr [rdi + 1096]
	lea eax, [rcx + 1]
	mov dword ptr [rdi + 1096], eax
	xor eax, eax
	test ecx, ecx
	je .L41a1
	ret
.L419b:
	mov eax, 4294967295
	ret
.L41a1:
	jmp qword ptr [rdi]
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
	.size open_library_reference, . - open_library_reference
.endif

// Appends a dependency to a library's child list.
.ifndef FROM_C_add_library_child
	.section .text.add_library_child,"ax",@progbits
	.globl add_library_child
	.type add_library_child,@function
add_library_child:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	test rdi, rdi
	sete al
	test rsi, rsi
	sete cl
	mov r15d, 4294967295
	or cl, al
	jne .L421d
	mov r14, rsi
	mov rbx, rdi
	mov edi, 1
	mov esi, 24
	call qword ptr [rip + linker_calloc]
	test rax, rax
	je .L421d
	mov qword ptr [rax], r14
	cmp qword ptr [rbx + 1112], 0
	jne .L41ff
	mov qword ptr [rbx + 1112], rax
.L41ff:
	mov rcx, qword ptr [rbx + 1120]
	test rcx, rcx
	je .L4213
	mov qword ptr [rax + 16], rcx
	mov qword ptr [rcx + 8], rax
.L4213:
	mov qword ptr [rbx + 1120], rax
	xor r15d, r15d
.L421d:
	mov eax, r15d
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
	.size add_library_child, . - add_library_child
.endif

// Calls the init method of all dependencies and then of the library itself.
.ifndef FROM_C_run_library_init
	.section .text.run_library_init,"ax",@progbits
	.globl run_library_init
	.type run_library_init,@function
run_library_init:
.L4230:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	test rdi, rdi
	je .L4288
	mov rbx, rcx
	mov r14, rdx
	mov r15d, esi
	mov r12, rdi
	mov r13, qword ptr [rdi + 1120]
	test r13, r13
	je .L428f
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L4260:
	mov rdi, qword ptr [r13]
	mov esi, r15d
	mov rdx, r14
	mov rcx, rbx
	call .L4230
	test eax, eax
	sete cl
	jne .L4282
	mov r13, qword ptr [r13 + 16]
	test r13, r13
	jne .L4260
.L4282:
	test cl, cl
	jne .L4295
	jmp .L42b6
.L4288:
	mov eax, 4294967295
	jmp .L42b6
.L428f:
	mov cl, 1
	test cl, cl
	je .L42b6
.L4295:
	mov rdi, r12
	mov rax, qword ptr [r12 + 8]
	mov esi, r15d
	mov rdx, r14
	mov rcx, rbx
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp rax
.L42b6:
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
	int3
	.size run_library_init, . - run_library_init
.endif

// Finds the library in a dependency tree that defines a symbol.
.ifndef FROM_C_find_symbol_provider
	.section .text.find_symbol_provider,"ax",@progbits
	.globl find_symbol_provider
	.type find_symbol_provider,@function
find_symbol_provider:
.L42d0:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	test rdi, rdi
	sete al
	test rsi, rsi
	sete cl
	or cl, al
	jne .L432b
	mov r14, rsi
	mov rbx, rdi
	call qword ptr [rdi + 16]
	test rax, rax
	jne .L432d
	mov r15, qword ptr [rbx + 1112]
	xor ebx, ebx
	test r15, r15
	je .L432d
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L4310:
	mov rdi, qword ptr [r15]
	mov rsi, r14
	call .L42d0
	test rax, rax
	jne .L433b
	mov r15, qword ptr [r15 + 8]
	test r15, r15
	jne .L4310
	jmp .L432d
.L432b:
	xor ebx, ebx
.L432d:
	mov rax, rbx
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
.L433b:
	mov rbx, rax
	jmp .L432d
	.size find_symbol_provider, . - find_symbol_provider
.endif

// Returns the address of a symbol from a library.
.ifndef FROM_C_get_library_symbol
	.section .text.get_library_symbol,"ax",@progbits
	.globl get_library_symbol
	.type get_library_symbol,@function
get_library_symbol:
	test rdi, rdi
	sete al
	test rsi, rsi
	sete cl
	or cl, al
	jne .L4356
	mov rax, qword ptr [rdi + 16]
	jmp rax
.L4356:
	xor eax, eax
	ret
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size get_library_symbol, . - get_library_symbol
.endif

// Calls the finish method of a library and then of its dependencies.
.ifndef FROM_C_run_library_fini
	.section .text.run_library_fini,"ax",@progbits
	.globl run_library_fini
	.type run_library_fini,@function
run_library_fini:
.L4360:
	test rdi, rdi
	je .L437c
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	call qword ptr [rdi + 32]
	test eax, eax
	je .L4382
.L4375:
	add rsp, 8
	pop rbx
	pop rbp
	ret
.L437c:
	mov eax, 4294967295
	ret
.L4382:
	mov rbx, qword ptr [rbx + 1112]
	xor eax, eax
	test rbx, rbx
	je .L4375
.L4390:
	mov rdi, qword ptr [rbx]
	call .L4360
	test eax, eax
	jne .L4375
	mov rbx, qword ptr [rbx + 8]
	test rbx, rbx
	jne .L4390
	xor eax, eax
	jmp .L4375
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size run_library_fini, . - run_library_fini
.endif

// Lowers the reference count and at zero closes children and unlinks the library.
.ifndef FROM_C_close_library_reference
	.section .text.close_library_reference,"ax",@progbits
	.globl close_library_reference
	.type close_library_reference,@function
close_library_reference:
.L43b0:
	test rdi, rdi
	je .L43ce
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov rbx, rdi
	dec dword ptr [rdi + 1096]
	jle .L43d4
.L43ca:
	xor eax, eax
	jmp .L4433
.L43ce:
	mov eax, 4294967295
	ret
.L43d4:
	mov r15, qword ptr [rbx + 1120]
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L43e0:
	mov r14, r15
	test r15, r15
	je .L43f8
	mov rdi, qword ptr [r14]
	mov r15, qword ptr [r14 + 16]
	call .L43b0
	test eax, eax
	je .L43e0
.L43f8:
	test r14, r14
	jne .L4433
	mov rdi, rbx
	call qword ptr [rbx + 40]
	test eax, eax
	jne .L4433
	mov rax, qword ptr [rbx + 1104]
	test rax, rax
	je .L43ca
	mov rdi, qword ptr [rax + 1112]
	test rdi, rdi
	je .L442e
	nop
.L4420:
	cmp qword ptr [rdi], rbx
	je .L443e
	mov rdi, qword ptr [rdi + 8]
	test rdi, rdi
	jne .L4420
.L442e:
	mov eax, 4294967295
.L4433:
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
.L443e:
	mov rdx, qword ptr [rdi + 8]
	mov rcx, qword ptr [rdi + 16]
	test rcx, rcx
	je .L4451
	mov qword ptr [rcx + 8], rdx
	jmp .L4458
.L4451:
	mov qword ptr [rax + 1112], rdx
.L4458:
	mov rdx, qword ptr [rdi + 8]
	test rdx, rdx
	je .L4467
	mov qword ptr [rdx + 16], rcx
	jmp .L446e
.L4467:
	mov qword ptr [rax + 1120], rcx
.L446e:
	call qword ptr [rip + linker_free]
	jmp .L43ca
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size close_library_reference, . - close_library_reference
.endif

// Calls a library's destroy method if the library exists.
.ifndef FROM_C_destroy_library
	.section .text.destroy_library,"ax",@progbits
	.globl destroy_library
	.type destroy_library,@function
destroy_library:
	test rdi, rdi
	je .L4488
	jmp qword ptr [rdi + 48]
.L4488:
	ret
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size destroy_library, . - destroy_library
.endif

// Allocates a library object for an ELF shared file and sets its methods.
.ifndef FROM_C_create_elf_library
	.section .text.create_elf_library,"ax",@progbits
	.globl create_elf_library
	.type create_elf_library,@function
create_elf_library:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov rbx, rsi
	mov r14, rdi
	mov edi, 1
	mov esi, 1232
	call qword ptr [rip + elf_loader_calloc]
	mov r15, rax
	mov qword ptr [rax + 1104], r14
	lea rax, [rip + open_elf_library]
	mov qword ptr [r15], rax
	lea rax, [rip + inside_5020]
	mov qword ptr [r15 + 8], rax
	lea rax, [rip + find_elf_symbol]
	mov qword ptr [r15 + 16], rax
	lea rax, [rip + inside_5160]
	mov qword ptr [r15 + 24], rax
	lea rax, [rip + inside_5210]
	mov qword ptr [r15 + 32], rax
	lea rax, [rip + close_elf_library]
	mov qword ptr [r15 + 40], rax
	lea rax, [rip + destroy_elf_library]
	mov qword ptr [r15 + 48], rax
	mov dword ptr [r15 + 1096], 0
	lea rdi, [r15 + 56]
	mov rsi, rbx
	call qword ptr [rip + elf_loader_strcpy]
	mov rax, r15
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
	.size create_elf_library, . - create_elf_library
.endif

// Reads an ELF shared object, maps it, relocates it and sets memory protection.
.ifndef FROM_C_open_elf_library
	.section .text.open_elf_library,"ax",@progbits
	.globl open_elf_library
	.type open_elf_library,@function
open_elf_library:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 1096
	mov r14, rdi
	lea r15, [rdi + 56]
	lea rsi, [rbp - 1120]
	mov rdi, r15
	.byte 0x67,0xe8,0x15,0xf4,0xff,0xff
	test eax, eax
	jne .L4bc5
	lea rsi, [rbp - 1120]
	mov edi, 5
	xor edx, edx
	xor eax, eax
	.byte 0x67,0xe8,0x77,0xbc,0xff,0xff
	mov r12, rax
	test r12d, r12d
	mov qword ptr [rbp - 64], r15
	js .L47e4
	mov edi, 478
	mov esi, r12d
	xor edx, edx
	mov ecx, 2
	xor eax, eax
	.byte 0x67,0xe8,0x50,0xbc,0xff,0xff
	test rax, rax
	js .L47c2
	mov rbx, rax
	mov edi, 478
	mov esi, r12d
	xor edx, edx
	xor ecx, ecx
	xor eax, eax
	.byte 0x67,0xe8,0x34,0xbc,0xff,0xff
	test rax, rax
	js .L47c2
	mov rdi, rbx
	call qword ptr [rip + elf_loader_malloc]
	test rax, rax
	je .L4f62
	mov r15, rax
	mov edi, 3
	mov esi, r12d
	mov rdx, rax
	mov rcx, rbx
	xor eax, eax
	.byte 0x67,0xe8,0x04,0xbc,0xff,0xff
	cmp rax, rbx
	jne .L4f6e
	mov edi, 6
	mov esi, r12d
	xor eax, eax
	.byte 0x67,0xe8,0xeb,0xbb,0xff,0xff
	test rax, rax
	jns .L47f4
	lea rdi, [rip + aClose_1]
	.byte 0x67,0xe8,0x39,0xbf,0xff,0xff
	mov rdi, r15
	call qword ptr [rip + elf_loader_free]
	jmp .L47f1
.L47c2:
	lea rdi, [rip + aLseek_0]
.L47c9:
	.byte 0x67,0xe8,0x21,0xbf,0xff,0xff
.L47cf:
	xor r15d, r15d
	mov edi, 6
	mov esi, r12d
	xor eax, eax
	.byte 0x67,0xe8,0xae,0xbb,0xff,0xff
	jmp .L47f4
.L47e4:
	lea rdi, [rip + aOpen_1]
	.byte 0x67,0xe8,0xff,0xbe,0xff,0xff
.L47f1:
	xor r15d, r15d
.L47f4:
	mov qword ptr [r14 + 1128], r15
	mov eax, 4294967295
	test r15, r15
	je .L4bc5
	mov qword ptr [r14 + 1136], r15
	mov rax, qword ptr [r15 + 32]
	lea rcx, [r15 + rax]
	mov qword ptr [r14 + 1144], rcx
	mov rcx, qword ptr [r15 + 40]
	add rcx, r15
	mov qword ptr [r14 + 1152], rcx
	movzx ecx, word ptr [r15 + 56]
	test rcx, rcx
	je .L488c
	imul rcx, rcx, 56
	lea rsi, [rax + r15 + 40]
	mov rax, -1
	xor edx, edx
	xor edi, edi
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L4850:
	mov r8, rdx
	mov rdx, qword ptr [rsi + rdi - 24]
	cmp rdx, rax
	cmovb rax, rdx
	add rdx, qword ptr [rsi + rdi]
	cmp r8, rdx
	cmova rdx, r8
	add rdi, 56
	cmp rcx, rdi
	jne .L4850
	and rax, -16384
	add rdx, 16383
	and rdx, -16384
	sub rdx, rax
	jmp .L4891
.L488c:
	mov edx, 16384
.L4891:
	mov qword ptr [r14 + 1088], rdx
	cmp word ptr [r15 + 16], 3
	jne .L4bad
	mov qword ptr [rsp], 0
	mov edi, 477
	xor esi, esi
	mov ecx, 3
	mov r8d, 4098
	mov r9d, 4294967295
	xor eax, eax
	.byte 0x67,0xe8,0xc4,0xba,0xff,0xff
	mov qword ptr [r14 + 1080], rax
	cmp rax, -1
	je .L4bc0
	mov rax, qword ptr [r14 + 1136]
	cmp word ptr [rax + 56], 0
	mov ecx, 0
	je .L4bd7
	xor r12d, r12d
	lea r15, [rip + jpt_4993]
	.byte 0x66,0x90
.L4900:
	mov rdx, qword ptr [r14 + 1144]
	imul rax, r12, 56
	lea rcx, [rdx + rax]
	mov eax, dword ptr [rdx + rax]
	cmp eax, 2
	je .L4960
	cmp eax, 1
	jne .L4b50
	cmp qword ptr [rcx + 40], 0
	je .L4b50
	mov rdx, qword ptr [rcx + 32]
	test rdx, rdx
	je .L4b50
	mov rdi, qword ptr [r14 + 1080]
	mov rsi, qword ptr [r14 + 1128]
	add rdi, qword ptr [rcx + 16]
	add rsi, qword ptr [rcx + 8]
	call qword ptr [rip + elf_loader_memcpy]
	jmp .L4b50
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L4960:
	mov rax, qword ptr [r14 + 1128]
	mov rcx, qword ptr [rcx + 8]
	lea rdi, [rax + rcx + 8]
	xor esi, esi
	jmp .L4982
	mov r8, qword ptr [rdi]
	mov qword ptr [r14 + 1224], r8
.L497e:
	add rdi, 16
.L4982:
	mov r8, qword ptr [rdi - 8]
	cmp r8, 28
	ja .L49a6
	movsxd r8, dword ptr [r15 + 4*r8]
	add r8, r15
	jmp r8
	mov r8, qword ptr [rdi]
	mov qword ptr [r14 + 1192], r8
	add rdi, 16
	jmp .L4982
.L49a6:
	cmp r8, 1879047925
	jne .L497e
	mov rsi, qword ptr [rdx + 8]
	add rsi, rax
	add rsi, qword ptr [rdi]
	add rdi, 16
	jmp .L4982
	mov r8, qword ptr [r14 + 1080]
	add r8, qword ptr [rdi]
	mov qword ptr [r14 + 1200], r8
	add rdi, 16
	jmp .L4982
	mov r8, qword ptr [rdi]
	mov qword ptr [r14 + 1208], r8
	add rdi, 16
	jmp .L4982
	mov r8, qword ptr [rdx + 8]
	add r8, rax
	add r8, qword ptr [rdi]
	mov qword ptr [r14 + 1184], r8
	add rdi, 16
	jmp .L4982
	mov r8, qword ptr [r14 + 1080]
	add r8, qword ptr [rdi]
	mov qword ptr [r14 + 1216], r8
	add rdi, 16
	jmp .L4982
	mov r8, qword ptr [rdx + 8]
	add r8, rax
	add r8, qword ptr [rdi]
	mov qword ptr [r14 + 1168], r8
	add rdi, 16
	jmp .L4982
	mov r8, qword ptr [rdx + 8]
	add r8, rax
	add r8, qword ptr [rdi]
	mov qword ptr [r14 + 1160], r8
	add rdi, 16
	jmp .L4982
	.byte 0x0f,0x1f,0x44,0x00,0x00
	test rsi, rsi
	.byte 0x0f,0x84,0x7c,0x00,0x00,0x00
	mov edx, dword ptr [rsi]
	test rdx, rdx
	je .L4ac9
	mov edi, dword ptr [rsi + 4]
	mov r8d, dword ptr [rsi + 8]
	lea r8, [rsi + 8*r8]
	lea r9, [r8 + 4*rdx + 16]
	neg edi
	xor esi, esi
	xor r10d, r10d
	jmp .L4a88
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L4a80:
	inc r10
	cmp r10, rdx
	je .L4abd
.L4a88:
	mov r11d, dword ptr [r8 + 4*r10 + 16]
	test r11d, r11d
	je .L4a80
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L4aa0:
	lea ebx, [rdi + r11]
	inc r11d
	test byte ptr [r9 + 4*rbx], 1
	je .L4aa0
	dec r11d
	cmp r11d, esi
	cmovbe r11d, esi
	mov esi, r11d
	jmp .L4a80
.L4abd:
	inc esi
	shl rsi, 3
	lea rdx, [rsi + 2*rsi]
	jmp .L4ace
.L4ac9:
	mov edx, 24
.L4ace:
	mov qword ptr [r14 + 1176], rdx
	mov rdx, qword ptr [rax + rcx]
	test rdx, rdx
	je .L4b50
	mov qword ptr [rbp - 48], r12
	lea r12, [rax + rcx + 16]
	jmp .L4afd
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L4af0:
	mov rdx, qword ptr [r12]
	add r12, 16
	test rdx, rdx
	je .L4b71
.L4afd:
	cmp rdx, 1
	jne .L4af0
	mov r13, qword ptr [r14 + 1160]
	add r13, qword ptr [r12 - 8]
	mov rdi, r14
	mov rsi, r13
	.byte 0x67,0xe8,0xb5,0xf3,0xff,0xff
	mov ecx, 4294967295
	test rax, rax
	je .L4b79
	mov rbx, rax
	mov rdi, rax
	.byte 0x67,0xe8,0x4f,0xf6,0xff,0xff
	test eax, eax
	jne .L4b81
	mov rdi, r14
	mov rsi, rbx
	.byte 0x67,0xe8,0x6f,0xf6,0xff,0xff
	test eax, eax
	je .L4af0
	jmp .L4ba0
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L4b50:
	xor ecx, ecx
.L4b52:
	mov al, 1
.L4b54:
	test al, al
	je .L4bd7
	inc r12
	mov rax, qword ptr [r14 + 1136]
	movzx eax, word ptr [rax + 56]
	cmp r12, rax
	jb .L4900
	jmp .L4bd7
.L4b71:
	xor ecx, ecx
	mov r12, qword ptr [rbp - 48]
	jmp .L4b52
.L4b79:
	xor eax, eax
	mov r12, qword ptr [rbp - 48]
	jmp .L4b54
.L4b81:
	lea rdi, [rip + aSUnableToLoadS]
	lea rsi, [r14 + 56]
	mov rdx, r13
	xor eax, eax
	.byte 0x67,0xe8,0xb9,0xb8,0xff,0xff
	mov rdi, rbx
	.byte 0x67,0xe8,0xe0,0xf8,0xff,0xff
.L4ba0:
	xor eax, eax
	mov r12, qword ptr [rbp - 48]
	mov ecx, 4294967295
	jmp .L4b54
.L4bad:
	lea rdi, [rip + aSNotASharedObj]
	mov rsi, qword ptr [rbp - 64]
.L4bb8:
	xor eax, eax
	.byte 0x67,0xe8,0x90,0xb8,0xff,0xff
.L4bc0:
	mov eax, 4294967295
.L4bc5:
	add rsp, 1096
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L4bd7:
	test ecx, ecx
	jne .L4e1f
	mov rax, qword ptr [r14 + 1136]
	cmp word ptr [rax + 60], 0
	je .L4e1f
	lea r13, [rip + jpt_4C71]
	xor edx, edx
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L4c00:
	mov rax, qword ptr [r14 + 1152]
	mov qword ptr [rbp - 72], rdx
	shl rdx, 6
	mov qword ptr [rbp - 48], rdx
	cmp dword ptr [rax + rdx + 4], 4
	mov ecx, 0
	jne .L4e00
	add rax, qword ptr [rbp - 48]
	cmp qword ptr [rax + 32], 24
	mov ecx, 0
	jb .L4e00
	mov r15, qword ptr [r14 + 1128]
	add r15, qword ptr [rax + 24]
	xor ebx, ebx
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L4c50:
	lea rcx, [rbx + 2*rbx]
	mov rax, qword ptr [r15 + 8*rcx + 8]
	lea edx, [rax - 1]
	cmp edx, 7
	ja .L5004
	lea r12, [r15 + 8*rcx]
	movsxd rcx, dword ptr [r13 + 4*rdx]
	add rcx, r13
	jmp rcx
	mov rdi, r14
	mov rsi, r12
	call relocate_imported_symbol
	mov ecx, eax
	jmp .L4dc7
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	mov rcx, qword ptr [r14 + 1168]
	shr rax, 32
	lea rax, [rax + 2*rax]
	lea rdx, [rcx + 8*rax]
	mov qword ptr [rbp - 88], rdx
	mov rsi, qword ptr [r14 + 1080]
	mov r13, qword ptr [r14 + 1160]
	mov eax, dword ptr [rcx + 8*rax]
	mov rcx, qword ptr [r12]
	mov qword ptr [rbp - 56], 0
	mov rdx, r14
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L4cd0:
	mov rdi, rdx
	mov rdx, qword ptr [rdx + 1104]
	test rdx, rdx
	jne .L4cd0
	add r13, rax
	add rsi, rcx
	mov qword ptr [rbp - 80], rsi
	mov rsi, r13
	.byte 0x67,0xe8,0xde,0xf5,0xff,0xff
	test rax, rax
	je .L4d0c
	mov rdi, rax
	mov rsi, r13
	.byte 0x67,0xe8,0x3d,0xf6,0xff,0xff
	mov qword ptr [rbp - 56], rax
	test rax, rax
	jne .L4d32
.L4d0c:
	mov rdi, r14
	mov rsi, r13
	.byte 0x67,0xe8,0xb8,0xf5,0xff,0xff
	test rax, rax
	je .L4d8a
	mov rdi, rax
	mov rsi, r13
	.byte 0x67,0xe8,0x17,0xf6,0xff,0xff
	mov qword ptr [rbp - 56], rax
	test rax, rax
	je .L4d8a
.L4d32:
	add rax, qword ptr [r12 + 16]
	mov qword ptr [rbp - 56], rax
	mov edx, 8
	mov rdi, qword ptr [rbp - 80]
	lea rsi, [rbp - 56]
	call qword ptr [rip + elf_loader_memcpy]
	xor ecx, ecx
	jmp .L4dc0
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	mov rax, qword ptr [r14 + 1080]
	mov rdi, qword ptr [r12]
	add rdi, rax
	add rax, qword ptr [r12 + 16]
	mov qword ptr [rbp - 56], rax
	mov edx, 8
	lea rsi, [rbp - 56]
	call qword ptr [rip + elf_loader_memcpy]
	xor ecx, ecx
	jmp .L4dc7
.L4d8a:
	mov rax, qword ptr [rbp - 88]
	movzx eax, byte ptr [rax + 4]
	and al, -16
	xor ecx, ecx
	cmp al, 32
	je .L4dc0
	lea rdi, [rip + aSUnableToResol]
	lea rsi, [r14 + 56]
	mov rdx, r13
	xor eax, eax
	.byte 0x67,0xe8,0xa0,0xb6,0xff,0xff
	mov ecx, 4294967295
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L4dc0:
	lea r13, [rip + jpt_4C71]
.L4dc7:
	inc rbx
	mov rax, qword ptr [r14 + 1152]
	movabs rdx, -6148914691236517205
	mov rsi, qword ptr [rbp - 48]
	mulx rax, rax, qword ptr [rax + rsi + 32]
	shr rax, 4
	cmp rax, rbx
	jbe .L4e00
	test ecx, ecx
	je .L4c50
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L4e00:
	mov rdx, qword ptr [rbp - 72]
	inc rdx
	mov rax, qword ptr [r14 + 1136]
	movzx eax, word ptr [rax + 60]
	cmp rdx, rax
	jae .L4e1f
	test ecx, ecx
	je .L4c00
.L4e1f:
	mov qword ptr [rbp - 48], rcx
	cmp qword ptr [r14 + 1192], 24
	jae .L4f89
.L4e31:
	mov rax, qword ptr [r14 + 1136]
	mov rcx, qword ptr [rbp - 48]
	test ecx, ecx
	sete r13b
	cmp word ptr [rax + 56], 0
	mov eax, 4294967295
	je .L4f41
	test ecx, ecx
	jne .L4f41
	mov ebx, 1
	lea r15, [rip + aMprotect_0]
	xor r12d, r12d
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L4e70:
	mov rcx, qword ptr [r14 + 1144]
	mov r13b, 1
	cmp dword ptr [rcx + r12], 1
	jne .L4f20
	mov rdx, qword ptr [rcx + r12 + 40]
	test rdx, rdx
	je .L4f20
	mov rsi, qword ptr [r14 + 1080]
	add rsi, qword ptr [rcx + r12 + 16]
	add rdx, 16383
	and rdx, -16384
	movzx eax, byte ptr [rcx + r12 + 4]
	rol al, 4
	mov ecx, eax
	and cl, 51
	shl cl, 2
	shr al, 2
	and al, 51
	or al, cl
	mov ecx, eax
	and cl, 85
	add cl, cl
	shr al
	and al, 85
	or al, cl
	mov ecx, eax
	shr cl, 5
	movzx ecx, cl
	test al, -128
	jne .L4eed
	mov edi, 74
	xor eax, eax
	.byte 0x67,0xe8,0xa5,0xb4,0xff,0xff
	jmp .L4ef8
.L4eed:
	mov edi, 4294967295
	.byte 0x67,0xe8,0x88,0xeb,0xff,0xff
.L4ef8:
	test eax, eax
	mov eax, 4294967295
	je .L4f20
	mov rdi, r15
	.byte 0x67,0xe8,0xe6,0xb7,0xff,0xff
	mov eax, 4294967295
	xor r13d, r13d
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L4f20:
	test r13b, r13b
	je .L4f41
	mov rcx, qword ptr [r14 + 1136]
	movzx ecx, word ptr [rcx + 56]
	add r12, 56
	cmp rbx, rcx
	lea rbx, [rbx + 1]
	jb .L4e70
.L4f41:
	test r13b, r13b
	mov rdi, qword ptr [rbp - 64]
	je .L4bc5
	lea rsi, [rbp - 1120]
	call qword ptr [rip + elf_loader_strcpy]
	xor eax, eax
	jmp .L4bc5
.L4f62:
	lea rdi, [rip + aMalloc_0]
	jmp .L47c9
.L4f6e:
	lea rdi, [rip + aRead_1]
	.byte 0x67,0xe8,0x75,0xb7,0xff,0xff
	mov rdi, r15
	call qword ptr [rip + elf_loader_free]
	jmp .L47cf
.L4f89:
	movabs rbx, -6148914691236517205
	lea r12, [rip + klog_printf]
	xor r13d, r13d
	xor r15d, r15d
	jmp .L4fdf
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L4fb0:
	lea rdi, [rip + aUnsupportedPlt]
	mov rsi, rax
	xor eax, eax
	call r12
.L4fbf:
	inc r15
	mov rdx, rbx
	mulx rax, rax, qword ptr [r14 + 1192]
	shr rax, 4
	add r13, 24
	cmp rax, r15
	jbe .L4e31
.L4fdf:
	mov rsi, qword ptr [r14 + 1184]
	mov rax, qword ptr [rsi + r13 + 8]
	cmp eax, 7
	jne .L4fb0
	add rsi, r13
	mov rdi, r14
	call relocate_imported_symbol
	test eax, eax
	je .L4fbf
	jmp .L4bc0
.L5004:
	mov rax, qword ptr [rbp - 72]
	lea rax, [rax + 2*rax]
	mov rsi, qword ptr [r15 + 8*rax + 8]
	lea rdi, [rip + aUnsupportedRel]
	jmp .L4bb8
	int3
	int3
	int3
	.globl inside_5020
inside_5020:
	cmp qword ptr [rdi + 1208], 8
	jb .L5087
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov rbx, rcx
	mov r14, rdx
	mov r15d, esi
	mov r12, rdi
	xor r13d, r13d
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L5050:
	mov rax, qword ptr [r12 + 1200]
	mov edi, r15d
	mov rsi, r14
	mov rdx, rbx
	call qword ptr [rax + 8*r13]
	inc r13
	mov rax, qword ptr [r12 + 1208]
	shr rax, 3
	cmp r13, rax
	jb .L5050
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
.L5087:
	xor eax, eax
	ret
	int3
	int3
	int3
	int3
	int3
	int3
	.size open_elf_library, . - open_elf_library
.endif

// Looks a name up in a loaded ELF library's symbol table.
.ifndef FROM_C_find_elf_symbol
	.section .text.find_elf_symbol,"ax",@progbits
	.globl find_elf_symbol
	.type find_elf_symbol,@function
find_elf_symbol:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	cmp qword ptr [rdi + 1168], 0
	je .L50c9
	mov r14, rdi
	cmp qword ptr [rdi + 1160], 0
	je .L50c9
	cmp qword ptr [r14 + 1080], 0
	je .L50c9
	cmp qword ptr [r14 + 1176], 24
	jae .L50dd
.L50c9:
	xor ebx, ebx
.L50cb:
	mov rax, rbx
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L50dd:
	mov r15, rsi
	xor ebx, ebx
	xor r13d, r13d
	xor r12d, r12d
	jmp .L5113
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L50f0:
	inc r12
	movabs rdx, -6148914691236517205
	mulx rax, rax, qword ptr [r14 + 1176]
	shr rax, 4
	add r13, 24
	cmp r12, rax
	jae .L50cb
.L5113:
	mov rax, qword ptr [r14 + 1168]
	cmp qword ptr [rax + r13 + 16], 0
	je .L50f0
	mov esi, dword ptr [rax + r13]
	add rsi, qword ptr [r14 + 1160]
	mov rdi, r15
	call qword ptr [rip + elf_loader_strcmp]
	test eax, eax
	jne .L50f0
	mov rbx, qword ptr [r14 + 1080]
	mov rax, qword ptr [r14 + 1168]
	add rbx, qword ptr [rax + r13 + 8]
	jmp .L50cb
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
	.globl inside_5160
inside_5160:
	mov rcx, qword ptr [rdi + 1168]
	test rcx, rcx
	je .L51ba
	mov r8, qword ptr [rdi + 1160]
	test r8, r8
	je .L51ba
	mov r9, qword ptr [rdi + 1080]
	test r9, r9
	sete al
	cmp rsi, r9
	setb dl
	or dl, al
	jne .L51ba
	mov rax, qword ptr [rdi + 1088]
	add rax, r9
	cmp rsi, rax
	ja .L51ba
	mov rdx, qword ptr [rdi + 1176]
	movabs rax, -6148914691236517205
	mulx rdi, rdi, rax
	cmp rdx, 24
	jae .L51bd
.L51ba:
	xor eax, eax
.L51bc:
	ret
.L51bd:
	shr rdi, 4
	add rcx, 16
	xor eax, eax
	jmp .L51d9
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L51d0:
	add rcx, 24
	dec rdi
	je .L51bc
.L51d9:
	mov rdx, qword ptr [rcx]
	test rdx, rdx
	je .L51d0
	mov r10, qword ptr [rcx - 8]
	add r10, r9
	cmp rsi, r10
	setb r11b
	add r10, rdx
	cmp rsi, r10
	seta dl
	or dl, r11b
	jne .L51d0
	mov eax, dword ptr [rcx - 16]
	add r8, rax
	mov rax, r8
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
	.globl inside_5210
inside_5210:
	cmp qword ptr [rdi + 1224], 8
	jb .L5252
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov rbx, rdi
	xor r14d, r14d
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L5230:
	mov rax, qword ptr [rbx + 1216]
	call qword ptr [rax + 8*r14]
	inc r14
	mov rax, qword ptr [rbx + 1224]
	shr rax, 3
	cmp r14, rax
	jb .L5230
	pop rbx
	pop r14
	pop rbp
.L5252:
	xor eax, eax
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
	.size find_elf_symbol, . - find_elf_symbol
.endif

// Unmaps an ELF library and clears its tables.
.ifndef FROM_C_close_elf_library
	.section .text.close_elf_library,"ax",@progbits
	.globl close_elf_library
	.type close_elf_library,@function
close_elf_library:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	mov rdi, qword ptr [rdi + 1128]
	test rdi, rdi
	je .L527b
	call qword ptr [rip + elf_loader_free]
.L527b:
	mov rsi, qword ptr [rbx + 1080]
	test rsi, rsi
	je .L529b
	mov rdx, qword ptr [rbx + 1088]
	mov edi, 73
	xor eax, eax
	.byte 0x67,0xe8,0xf5,0xb0,0xff,0xff
.L529b:
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [rbx + 1128], ymm0
	vxorps xmm0, xmm0, xmm0
	vmovups xmmword ptr [rbx + 1160], xmm0
	mov qword ptr [rbx + 1176], 0
	vmovups xmmword ptr [rbx + 1080], xmm0
	xor eax, eax
	add rsp, 8
	pop rbx
	pop rbp
	vzeroupper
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
	.size close_elf_library, . - close_elf_library
.endif

// Unmaps an ELF library and frees its object.
.ifndef FROM_C_destroy_elf_library
	.section .text.destroy_elf_library,"ax",@progbits
	.globl destroy_elf_library
	.type destroy_elf_library,@function
destroy_elf_library:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	mov rdi, qword ptr [rdi + 1128]
	test rdi, rdi
	je .L52fb
	call qword ptr [rip + elf_loader_free]
.L52fb:
	mov rsi, qword ptr [rbx + 1080]
	test rsi, rsi
	je .L531b
	mov rdx, qword ptr [rbx + 1088]
	mov edi, 73
	xor eax, eax
	.byte 0x67,0xe8,0x75,0xb0,0xff,0xff
.L531b:
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [rbx + 1128], ymm0
	vxorps xmm0, xmm0, xmm0
	vmovups xmmword ptr [rbx + 1160], xmm0
	mov qword ptr [rbx + 1176], 0
	vmovups xmmword ptr [rbx + 1080], xmm0
	mov rdi, rbx
	add rsp, 8
	pop rbx
	pop rbp
	vzeroupper
	jmp qword ptr [rip + elf_loader_free]
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size destroy_elf_library, . - destroy_elf_library
.endif

// Resolves the C functions needed by the ELF library loader.
.ifndef FROM_C_resolve_elf_loader_functions
	.section .text.resolve_elf_loader_functions,"ax",@progbits
	.globl resolve_elf_loader_functions
	.type resolve_elf_loader_functions,@function
resolve_elf_loader_functions:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	lea rdx, [rip + aStrcmp_0]
	mov ebx, 4294967295
	mov edi, 4294967295
	mov esi, 2
	.byte 0x67,0xe8,0x4e,0xd8,0xff,0xff
	mov qword ptr [rip + elf_loader_strcmp], rax
	test rax, rax
	je .L5446
	lea rdx, [rip + aStrcpy_0]
	mov edi, 4294967295
	mov esi, 2
	.byte 0x67,0xe8,0x27,0xd8,0xff,0xff
	mov qword ptr [rip + elf_loader_strcpy], rax
	test rax, rax
	je .L5446
	lea rdx, [rip + aMalloc_0]
	mov edi, 4294967295
	mov esi, 2
	.byte 0x67,0xe8,0x00,0xd8,0xff,0xff
	mov qword ptr [rip + elf_loader_malloc], rax
	test rax, rax
	je .L5446
	lea rdx, [rip + aCalloc_0]
	mov edi, 4294967295
	mov esi, 2
	.byte 0x67,0xe8,0xdd,0xd7,0xff,0xff
	mov qword ptr [rip + elf_loader_calloc], rax
	test rax, rax
	je .L5446
	lea rdx, [rip + aMemcpy_0]
	mov edi, 4294967295
	mov esi, 2
	.byte 0x67,0xe8,0xba,0xd7,0xff,0xff
	mov qword ptr [rip + elf_loader_memcpy], rax
	test rax, rax
	je .L5446
	lea rdx, [rip + aFree_0]
	mov edi, 4294967295
	mov esi, 2
	.byte 0x67,0xe8,0x97,0xd7,0xff,0xff
	mov qword ptr [rip + elf_loader_free], rax
	cmp rax, 1
	sbb ebx, ebx
.L5446:
	mov eax, ebx
	add rsp, 8
	pop rbx
	pop rbp
	ret
	int3
	.size resolve_elf_loader_functions, . - resolve_elf_loader_functions
.endif

// Finds an imported symbol in the dependencies and writes its address into place.
.ifndef FROM_C_relocate_imported_symbol
	.section .text.relocate_imported_symbol,"ax",@progbits
	.globl relocate_imported_symbol
	.type relocate_imported_symbol,@function
relocate_imported_symbol:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 16
	mov rbx, rdi
	mov rax, qword ptr [rdi + 1168]
	mov ecx, dword ptr [rsi + 12]
	lea rcx, [rcx + 2*rcx]
	lea r12, [rax + 8*rcx]
	mov r15, qword ptr [rdi + 1080]
	mov r14, qword ptr [rdi + 1160]
	mov eax, dword ptr [rax + 8*rcx]
	mov rcx, qword ptr [rsi]
	mov qword ptr [rbp - 40], 0
	mov rdx, rdi
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L54a0:
	mov rdi, rdx
	mov rdx, qword ptr [rdx + 1104]
	test rdx, rdx
	jne .L54a0
	add r14, rax
	add r15, rcx
	mov rsi, r14
	.byte 0x67,0xe8,0x12,0xee,0xff,0xff
	test rax, rax
	je .L54d8
	mov rdi, rax
	mov rsi, r14
	.byte 0x67,0xe8,0x71,0xee,0xff,0xff
	mov qword ptr [rbp - 40], rax
	test rax, rax
	jne .L54fe
.L54d8:
	mov rdi, rbx
	mov rsi, r14
	.byte 0x67,0xe8,0xec,0xed,0xff,0xff
	test rax, rax
	je .L5514
	mov rdi, rax
	mov rsi, r14
	.byte 0x67,0xe8,0x4b,0xee,0xff,0xff
	mov qword ptr [rbp - 40], rax
	test rax, rax
	je .L5514
.L54fe:
	lea rsi, [rbp - 40]
	mov edx, 8
	mov rdi, r15
	call qword ptr [rip + elf_loader_memcpy]
	xor eax, eax
	jmp .L5542
.L5514:
	movzx ecx, byte ptr [r12 + 4]
	and cl, -16
	xor eax, eax
	cmp cl, 32
	je .L5542
	add rbx, 56
	lea rdi, [rip + aSUnableToResol]
	mov rsi, rbx
	mov rdx, r14
	xor eax, eax
	.byte 0x67,0xe8,0x13,0xaf,0xff,0xff
	mov eax, 4294967295
.L5542:
	add rsp, 16
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	int3
	.size relocate_imported_symbol, . - relocate_imported_symbol
.endif

// Allocates a library object for a system sprx and sets its methods.
.ifndef FROM_C_create_sprx_library
	.section .text.create_sprx_library,"ax",@progbits
	.globl create_sprx_library
	.type create_sprx_library,@function
create_sprx_library:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov rbx, rsi
	mov r14, rdi
	mov edi, 1
	mov esi, 1168
	call qword ptr [rip + sprx_loader_calloc]
	mov r15, rax
	mov qword ptr [rax + 1104], r14
	lea rax, [rip + open_sprx_library]
	mov qword ptr [r15], rax
	lea rax, [rip + inside_5890]
	mov qword ptr [r15 + 8], rax
	lea rax, [rip + inside_58a0]
	mov qword ptr [r15 + 16], rax
	lea rax, [rip + inside_59b0]
	mov qword ptr [r15 + 24], rax
	lea rax, [rip + inside_5a60]
	mov qword ptr [r15 + 32], rax
	lea rax, [rip + close_sprx_library]
	mov qword ptr [r15 + 40], rax
	lea rax, [rip + destroy_sprx_library]
	mov qword ptr [r15 + 48], rax
	mov dword ptr [r15 + 1096], 0
	lea rdi, [r15 + 56]
	mov rsi, rbx
	call qword ptr [rip + sprx_loader_strcpy]
	mov rax, r15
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
	.size create_sprx_library, . - create_sprx_library
.endif

// Loads a system module with sysmodule or kernel calls and reads its symbol tables.
.ifndef FROM_C_open_sprx_library
	.section .text.open_sprx_library,"ax",@progbits
	.globl open_sprx_library
	.type open_sprx_library,@function
open_sprx_library:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 1704
	mov rbx, rdi
	mov dword ptr [rbp - 44], 0
	lea r15, [rdi + 56]
	lea rsi, [rip + aLibkernelSprx]
	mov rdi, r15
	call qword ptr [rip + sprx_loader_strcmp]
	test eax, eax
	je .L56f7
	lea rsi, [rip + aLibkernelWebSp_0]
	mov rdi, r15
	call qword ptr [rip + sprx_loader_strcmp]
	test eax, eax
	je .L56f7
	lea rsi, [rip + aLibkernelSysSp_0]
	mov rdi, r15
	call qword ptr [rip + sprx_loader_strcmp]
	test eax, eax
	je .L56f7
	mov r14d, 4294967295
	lea rdx, [rbp - 44]
	mov edi, 4294967295
	mov rsi, r15
	.byte 0x67,0xe8,0xde,0xdb,0xff,0xff
	xor r12d, r12d
	test eax, eax
	jns .L5724
	lea rsi, [rbp - 1744]
	mov rdi, r15
	.byte 0x67,0xe8,0x83,0xe4,0xff,0xff
	test eax, eax
	jne .L583d
	mov r12d, 8
	lea r13, [rip + library_loader_pointer_a33330]
	jmp .L56c1
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L56b0:
	add r12, 16
	cmp r12, 2200
	je .L5861
.L56c1:
	mov rsi, qword ptr [r12 + r13 - 8]
	mov rdi, r15
	call qword ptr [rip + sprx_loader_strcmp]
	test eax, eax
	jne .L56b0
	mov edi, dword ptr [r12 + r13]
	call qword ptr [rip + sce_load_system_module]
	test eax, eax
	je .L56b0
	lea rdi, [rip + aScesysmodulelo]
	mov esi, eax
	xor eax, eax
	.byte 0x67,0xe8,0x5e,0xad,0xff,0xff
	jmp .L583d
.L56f7:
	lea rdx, [rip + aScekerneldlsym]
	mov edi, 4294967295
	mov esi, 1
	.byte 0x67,0xe8,0xc2,0xd4,0xff,0xff
	mov rcx, rax
	xor eax, eax
	test rcx, rcx
	sete al
	shl eax, 13
	inc eax
	xor r12d, r12d
.L5721:
	mov dword ptr [rbp - 44], eax
.L5724:
	mov esi, dword ptr [rbp - 44]
	mov r14d, 4294967295
	lea rdx, [rbp - 720]
	mov edi, 4294967295
	.byte 0x67,0xe8,0x41,0xda,0xff,0xff
	test eax, eax
	js .L5830
	mov rdi, qword ptr [rbp - 712]
	mov edx, 1024
	mov rsi, r15
	.byte 0x67,0xe8,0x94,0xd6,0xff,0xff
	test eax, eax
	js .L5830
	mov rdi, qword ptr [rbp - 392]
	lea rsi, [rbp - 336]
	mov edx, 288
	.byte 0x67,0xe8,0x73,0xd6,0xff,0xff
	test eax, eax
	js .L5830
	mov rdi, qword ptr [rbp - 272]
	call qword ptr [rip + sprx_loader_malloc]
	mov qword ptr [rbx + 1136], rax
	test rax, rax
	je .L5852
	mov rdi, qword ptr [rbp - 280]
	mov rdx, qword ptr [rbp - 272]
	mov rsi, rax
	.byte 0x67,0xe8,0x37,0xd6,0xff,0xff
	test eax, eax
	js .L5830
	mov rdi, qword ptr [rbp - 288]
	call qword ptr [rip + sprx_loader_malloc]
	mov qword ptr [rbx + 1144], rax
	test rax, rax
	je .L5852
	mov rdi, qword ptr [rbp - 296]
	mov rdx, qword ptr [rbp - 288]
	mov rsi, rax
	.byte 0x67,0xe8,0x03,0xd6,0xff,0xff
	test eax, eax
	js .L5830
	mov eax, dword ptr [rbp - 44]
	mov dword ptr [rbx + 1128], eax
	mov dword ptr [rbx + 1160], r12d
	mov rax, qword ptr [rbp - 672]
	mov qword ptr [rbx + 1080], rax
	mov rax, qword ptr [rbp - 664]
	mov qword ptr [rbx + 1088], rax
	mov rax, qword ptr [rbp - 288]
	mov qword ptr [rbx + 1152], rax
	xor r14d, r14d
	jmp .L583d
.L5830:
	lea rdi, [rip + aUnknownKernelI]
	.byte 0x67,0xe8,0xf3,0xad,0xff,0xff
.L583d:
	mov eax, r14d
	add rsp, 1704
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L5852:
	lea rdi, [rip + aMalloc_0]
	.byte 0x67,0xe8,0x91,0xae,0xff,0xff
	jmp .L583d
.L5861:
	lea rdi, [rbp - 1744]
	xor esi, esi
	xor edx, edx
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call qword ptr [rip + sce_load_start_module]
	mov r12d, 1
	jmp .L5721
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
	.globl inside_5890
inside_5890:
	xor eax, eax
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
	.globl inside_58a0
inside_58a0:
	cmp qword ptr [rdi + 1144], 0
	je .L58fd
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov rbx, rdi
	cmp qword ptr [rdi + 1136], 0
	je .L58ec
	cmp qword ptr [rbx + 1080], 0
	je .L58ec
	mov r14, rsi
	lea rsi, [rbp - 52]
	mov rdi, r14
	.byte 0x67,0xe8,0xae,0xaf,0xff,0xff
	cmp qword ptr [rbx + 1152], 24
	jae .L5900
.L58ec:
	xor eax, eax
.L58ee:
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L58fd:
	xor eax, eax
	ret
.L5900:
	movabs r15, -6148914691236517205
	xor r13d, r13d
	xor r12d, r12d
	jmp .L593c
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L5920:
	inc r12
	mov rdx, r15
	mulx rax, rax, qword ptr [rbx + 1152]
	shr rax, 4
	add r13, 24
	cmp r12, rax
	jae .L58ec
.L593c:
	mov rax, qword ptr [rbx + 1144]
	cmp qword ptr [rax + r13 + 16], 0
	je .L5920
	mov esi, dword ptr [rax + r13]
	add rsi, qword ptr [rbx + 1136]
	mov edx, 11
	lea rdi, [rbp - 52]
	call qword ptr [rip + library_loader_long_3687ba0]
	test eax, eax
	je .L598d
	mov rax, qword ptr [rbx + 1144]
	mov esi, dword ptr [rax + r13]
	add rsi, qword ptr [rbx + 1136]
	mov edx, 11
	mov rdi, r14
	call qword ptr [rip + library_loader_long_3687ba0]
	test eax, eax
	jne .L5920
.L598d:
	mov rax, qword ptr [rbx + 1080]
	mov rcx, qword ptr [rbx + 1144]
	add rax, qword ptr [rcx + r13 + 8]
	jmp .L58ee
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
	.globl inside_59b0
inside_59b0:
	mov rcx, qword ptr [rdi + 1144]
	test rcx, rcx
	je .L5a0a
	mov r8, qword ptr [rdi + 1136]
	test r8, r8
	je .L5a0a
	mov r9, qword ptr [rdi + 1080]
	test r9, r9
	sete al
	cmp rsi, r9
	setb dl
	or dl, al
	jne .L5a0a
	mov rax, qword ptr [rdi + 1088]
	add rax, r9
	cmp rsi, rax
	ja .L5a0a
	mov rdx, qword ptr [rdi + 1152]
	movabs rax, -6148914691236517205
	mulx rdi, rdi, rax
	cmp rdx, 24
	jae .L5a0d
.L5a0a:
	xor eax, eax
.L5a0c:
	ret
.L5a0d:
	shr rdi, 4
	add rcx, 16
	xor eax, eax
	jmp .L5a29
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L5a20:
	add rcx, 24
	dec rdi
	je .L5a0c
.L5a29:
	mov rdx, qword ptr [rcx]
	test rdx, rdx
	je .L5a20
	mov r10, qword ptr [rcx - 8]
	add r10, r9
	cmp rsi, r10
	setb r11b
	add r10, rdx
	cmp rsi, r10
	seta dl
	or dl, r11b
	jne .L5a20
	mov eax, dword ptr [rcx - 16]
	add r8, rax
	mov rax, r8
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
	.globl inside_5a60
inside_5a60:
	xor eax, eax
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
	.size open_sprx_library, . - open_sprx_library
.endif

// Stops the system module and frees its copied tables.
.ifndef FROM_C_close_sprx_library
	.section .text.close_sprx_library,"ax",@progbits
	.globl close_sprx_library
	.type close_sprx_library,@function
close_sprx_library:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	cmp dword ptr [rdi + 1160], 0
	je .L5a9e
	mov edi, dword ptr [rbx + 1128]
	xor esi, esi
	xor edx, edx
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call qword ptr [rip + sce_stop_unload_module]
	test eax, eax
	jne .L5af7
.L5a9e:
	mov rdi, qword ptr [rbx + 1136]
	test rdi, rdi
	je .L5ab0
	call qword ptr [rip + sprx_loader_free]
.L5ab0:
	mov rdi, qword ptr [rbx + 1144]
	test rdi, rdi
	je .L5ac2
	call qword ptr [rip + sprx_loader_free]
.L5ac2:
	mov dword ptr [rbx + 1128], 4294967295
	vxorps xmm0, xmm0, xmm0
	vmovups xmmword ptr [rbx + 1136], xmm0
	mov qword ptr [rbx + 1152], 0
	vmovups xmmword ptr [rbx + 1080], xmm0
	mov dword ptr [rbx + 1160], 0
	xor eax, eax
.L5af7:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	int3
	int3
	.size close_sprx_library, . - close_sprx_library
.endif

// Stops the system module, frees its tables and the object.
.ifndef FROM_C_destroy_sprx_library
	.section .text.destroy_sprx_library,"ax",@progbits
	.globl destroy_sprx_library
	.type destroy_sprx_library,@function
destroy_sprx_library:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	cmp dword ptr [rdi + 1160], 0
	je .L5b38
	mov edi, dword ptr [rbx + 1128]
	xor esi, esi
	xor edx, edx
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call qword ptr [rip + sce_stop_unload_module]
	test eax, eax
	je .L5b38
	mov dword ptr [rbx + 1160], 0
.L5b38:
	mov rdi, qword ptr [rbx + 1136]
	test rdi, rdi
	je .L5b4a
	call qword ptr [rip + sprx_loader_free]
.L5b4a:
	mov rdi, qword ptr [rbx + 1144]
	test rdi, rdi
	je .L5b5c
	call qword ptr [rip + sprx_loader_free]
.L5b5c:
	mov dword ptr [rbx + 1128], 4294967295
	vxorps xmm0, xmm0, xmm0
	vmovups xmmword ptr [rbx + 1136], xmm0
	mov qword ptr [rbx + 1152], 0
	vmovups xmmword ptr [rbx + 1080], xmm0
	mov dword ptr [rbx + 1160], 0
	mov rdi, rbx
	add rsp, 8
	pop rbx
	pop rbp
	jmp qword ptr [rip + sprx_loader_free]
	int3
	int3
	.size destroy_sprx_library, . - destroy_sprx_library
.endif

// Resolves module load, string, memory and sysmodule functions for sprx loading.
.ifndef FROM_C_resolve_sprx_loader_functions
	.section .text.resolve_sprx_loader_functions,"ax",@progbits
	.globl resolve_sprx_loader_functions
	.type resolve_sprx_loader_functions,@function
resolve_sprx_loader_functions:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	lea rdx, [rip + aScekerneldlsym]
	lea r15, [rip + resolve_symbol_by_name]
	mov ebx, 4294967295
	mov edi, 4294967295
	mov esi, 1
	call r15
	xor r14d, r14d
	test rax, rax
	sete r14b
	shl r14d, 13
	inc r14d
	lea rdx, [rip + aScekernelloads]
	mov edi, 4294967295
	mov esi, r14d
	call r15
	mov qword ptr [rip + sce_load_start_module], rax
	test rax, rax
	je .L5d60
	lea rdx, [rip + aScekernelstopu]
	mov edi, 4294967295
	mov esi, r14d
	.byte 0x67,0xe8,0xbe,0xcf,0xff,0xff
	mov qword ptr [rip + sce_stop_unload_module], rax
	test rax, rax
	je .L5d60
	lea rdx, [rip + aStrcpy_0]
	mov edi, 4294967295
	mov esi, 2
	.byte 0x67,0xe8,0x97,0xcf,0xff,0xff
	mov qword ptr [rip + sprx_loader_strcpy], rax
	test rax, rax
	je .L5d60
	lea rdx, [rip + aStrcmp_0]
	mov edi, 4294967295
	mov esi, 2
	.byte 0x67,0xe8,0x70,0xcf,0xff,0xff
	mov qword ptr [rip + sprx_loader_strcmp], rax
	test rax, rax
	je .L5d60
	lea rdx, [rip + aStrncmp_0]
	mov edi, 4294967295
	mov esi, 2
	.byte 0x67,0xe8,0x49,0xcf,0xff,0xff
	mov qword ptr [rip + library_loader_long_3687ba0], rax
	test rax, rax
	je .L5d60
	lea rdx, [rip + aCalloc_0]
	mov edi, 4294967295
	mov esi, 2
	.byte 0x67,0xe8,0x22,0xcf,0xff,0xff
	mov qword ptr [rip + sprx_loader_calloc], rax
	test rax, rax
	je .L5d60
	lea rdx, [rip + aMalloc_0]
	mov edi, 4294967295
	mov esi, 2
	.byte 0x67,0xe8,0xfb,0xce,0xff,0xff
	mov qword ptr [rip + sprx_loader_malloc], rax
	test rax, rax
	je .L5d60
	lea rdx, [rip + aFree_0]
	mov edi, 4294967295
	mov esi, 2
	.byte 0x67,0xe8,0xd8,0xce,0xff,0xff
	mov qword ptr [rip + sprx_loader_free], rax
	test rax, rax
	je .L5d60
	lea rsi, [rip + aLibscesysmodul]
	lea rdx, [rbp - 28]
	mov edi, 4294967295
	.byte 0x67,0xe8,0x36,0xd5,0xff,0xff
	test eax, eax
	je .L5d3e
	lea rdi, [rip + aSystemCommonLi_0]
	xor esi, esi
	xor edx, edx
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call qword ptr [rip + sce_load_start_module]
	mov dword ptr [rbp - 28], eax
	test eax, eax
	je .L5d60
.L5d3e:
	mov esi, dword ptr [rbp - 28]
	lea rdx, [rip + aScesysmodulelo_0]
	mov edi, 4294967295
	.byte 0x67,0xe8,0x7d,0xce,0xff,0xff
	mov qword ptr [rip + sce_load_system_module], rax
	cmp rax, 1
	sbb ebx, ebx
.L5d60:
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
	.size resolve_sprx_loader_functions, . - resolve_sprx_loader_functions
.endif

// Creates the library object that stands for the payload itself.
.ifndef FROM_C_create_main_library
	.section .text.create_main_library,"ax",@progbits
	.globl create_main_library
	.type create_main_library,@function
create_main_library:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov r14, rdi
	mov edi, 1
	mov esi, 1152
	call qword ptr [rip + main_library_calloc]
	mov rbx, rax
	lea r13, [rip + do_syscall]
	mov edi, 20
	xor eax, eax
	call r13
	mov r15, rax
	lea rax, [rip + open_main_library]
	mov qword ptr [rbx], rax
	lea rax, [rip + run_payload_constructors]
	mov qword ptr [rbx + 8], rax
	lea rax, [rip + inside_6400]
	mov qword ptr [rbx + 16], rax
	lea rax, [rip + inside_64c0]
	mov qword ptr [rbx + 24], rax
	lea rax, [rip + close_main_library]
	mov qword ptr [rbx + 32], rax
	lea rax, [rip + inside_65c0]
	mov qword ptr [rbx + 40], rax
	lea rax, [rip + destroy_main_library]
	mov qword ptr [rbx + 48], rax
	mov dword ptr [rbx + 1096], 0
	lea rax, [rip + inside_0]
	mov qword ptr [rbx + 1080], rax
	lea rcx, [rip + data_56c4fc0]
	sub rcx, rax
	mov qword ptr [rbx + 1088], rcx
	lea r12, [rbx + 56]
	mov rdi, r12
	mov rsi, r14
	call qword ptr [rip + main_library_strcpy]
	mov edi, 616
	mov esi, r15d
	mov rdx, r12
	mov ecx, 1024
	xor eax, eax
	call r13
	mov rax, rbx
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
	int3
	int3
	.size create_main_library, . - create_main_library
.endif

// Loads the payload's needed libraries and applies its own relocations.
.ifndef FROM_C_open_main_library
	.section .text.open_main_library,"ax",@progbits
	.globl open_main_library
	.type open_main_library,@function
open_main_library:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	mov r13, rdi
	lea r8, [rip + library_loader_record_34f8000]
	lea rcx, [r8 + 8]
	xor edx, edx
	lea rdi, [rip + jpt_5EAD]
	xor eax, eax
	xor r12d, r12d
	xor r15d, r15d
	xor r11d, r11d
	jmp .L5e9c
	mov r12, qword ptr [rcx]
.L5e98:
	add rcx, 16
.L5e9c:
	mov rsi, qword ptr [rcx - 8]
	cmp rsi, 23
	ja .L5ec6
	movsxd rsi, dword ptr [rdi + 4*rsi]
	add rsi, rdi
	jmp rsi
	mov rsi, qword ptr [r13 + 1080]
	add rsi, qword ptr [rcx]
	mov qword ptr [r13 + 1136], rsi
	add rcx, 16
	jmp .L5e9c
.L5ec6:
	cmp rsi, 1879047925
	jne .L5e98
	mov rax, qword ptr [r13 + 1080]
	add rax, qword ptr [rcx]
	add rcx, 16
	jmp .L5e9c
	mov rdx, qword ptr [rcx]
	add rcx, 16
	jmp .L5e9c
	mov rsi, qword ptr [r13 + 1080]
	add rsi, qword ptr [rcx]
	mov qword ptr [r13 + 1128], rsi
	add rcx, 16
	jmp .L5e9c
	mov r15, qword ptr [r13 + 1080]
	add r15, qword ptr [rcx]
	add rcx, 16
	jmp .L5e9c
	mov r11, qword ptr [r13 + 1080]
	add r11, qword ptr [rcx]
	add rcx, 16
	jmp .L5e9c
	test rax, rax
	mov qword ptr [rbp - 64], r13
	je .L5fbd
	mov ecx, dword ptr [rax]
	test rcx, rcx
	je .L5fb1
	mov r14, r8
	mov r13d, dword ptr [rax + 4]
	mov esi, dword ptr [rax + 8]
	lea rsi, [rax + 8*rsi]
	lea rdi, [rsi + 4*rcx + 16]
	neg r13d
	xor eax, eax
	xor r8d, r8d
	jmp .L5f68
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L5f60:
	inc r8
	cmp r8, rcx
	je .L5f9e
.L5f68:
	mov r9d, dword ptr [rsi + 4*r8 + 16]
	test r9d, r9d
	je .L5f60
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L5f80:
	lea r10d, [r13 + r9]
	inc r9d
	test byte ptr [rdi + 4*r10], 1
	je .L5f80
	dec r9d
	cmp r9d, eax
	cmovbe r9d, eax
	mov eax, r9d
	jmp .L5f60
.L5f9e:
	inc eax
	shl rax, 3
	lea rax, [rax + 2*rax]
	mov r8, r14
	mov r13, qword ptr [rbp - 64]
	jmp .L5fb6
.L5fb1:
	mov eax, 24
.L5fb6:
	mov qword ptr [r13 + 1144], rax
.L5fbd:
	mov qword ptr [rbp - 80], r11
	add r8, 8
	mov qword ptr [rbp - 56], r12
	jmp .L5fd9
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L5fd0:
	test rax, rax
	je .L604a
.L5fd5:
	add r8, 16
.L5fd9:
	mov rax, qword ptr [r8 - 8]
	cmp rax, 1
	jne .L5fd0
	mov rbx, r15
	mov r14, rdx
	mov r12, qword ptr [r13 + 1136]
	mov r15, r8
	add r12, qword ptr [r8]
	mov rdi, r13
	mov rsi, r12
	.byte 0x67,0xe8,0xce,0xde,0xff,0xff
	test rax, rax
	je .L614f
	mov r13, rax
	mov rdi, rax
	.byte 0x67,0xe8,0x69,0xe1,0xff,0xff
	test eax, eax
	js .L6168
	mov rdi, qword ptr [rbp - 64]
	mov rsi, r13
	mov r13, rdi
	.byte 0x67,0xe8,0x81,0xe1,0xff,0xff
	test eax, eax
	mov r12, qword ptr [rbp - 56]
	mov rdx, r14
	mov r8, r15
	mov r15, rbx
	je .L5fd5
	mov eax, 4294967295
	jmp .L618c
.L604a:
	movabs rax, -6148914691236517205
	mulx r14, r14, rax
	cmp rdx, 24
	mov rax, qword ptr [rbp - 80]
	jae .L619b
.L6067:
	mov rdx, r12
	movabs rcx, -6148914691236517205
	mulx r14, r14, rcx
	cmp r12, 24
	jb .L618a
	shr r14, 4
	add rax, 8
	jmp .L60b2
	nop dword ptr [rax]
.L6090:
	mov r15, rax
	lea rdi, [rip + aUnsupportedPlt_0]
	xor eax, eax
	.byte 0x67,0xe8,0xae,0xa3,0xff,0xff
.L60a2:
	mov rax, r15
	add rax, 24
	dec r14
	je .L618a
.L60b2:
	mov rsi, qword ptr [rax]
	cmp esi, 7
	jne .L6090
	mov rcx, qword ptr [r13 + 1128]
	shr rsi, 32
	lea rdx, [rsi + 2*rsi]
	mov qword ptr [rbp - 56], rcx
	mov rbx, rdx
	mov r12d, dword ptr [rcx + 8*rdx]
	add r12, qword ptr [r13 + 1136]
	mov rdi, r13
	mov r13, qword ptr [r13 + 1080]
	mov r15, rax
	add r13, qword ptr [rax - 8]
	mov qword ptr [rbp - 48], 0
	mov rsi, r12
	.byte 0x67,0xe8,0xd3,0xe1,0xff,0xff
	test rax, rax
	je .L6130
	mov rdi, rax
	mov rsi, r12
	.byte 0x67,0xe8,0x32,0xe2,0xff,0xff
	mov qword ptr [rbp - 48], rax
	test rax, rax
	je .L6130
	mov edx, 8
	mov rdi, r13
	lea rsi, [rbp - 48]
	call qword ptr [rip + main_library_memcpy]
	jmp .L6146
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L6130:
	mov rax, qword ptr [rbp - 56]
	lea rax, [rax + 8*rbx]
	movzx eax, byte ptr [rax + 4]
	and al, -16
	cmp al, 32
	jne .L6376
.L6146:
	mov r13, qword ptr [rbp - 64]
	jmp .L60a2
.L614f:
	lea rdi, [rip + aUnableToLoadS]
.L6156:
	mov rsi, r12
.L6159:
	xor eax, eax
	.byte 0x67,0xe8,0xef,0xa2,0xff,0xff
	mov eax, 4294967295
	jmp .L618c
.L6168:
	lea rdi, [rip + aUnableToLoadS_0]
	mov rsi, r12
	xor eax, eax
	.byte 0x67,0xe8,0xd6,0xa2,0xff,0xff
	mov rdi, r13
	.byte 0x67,0xe8,0xfd,0xe2,0xff,0xff
	mov eax, 4294967295
	jmp .L618c
.L618a:
	xor eax, eax
.L618c:
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L619b:
	shr r14, 4
	jmp .L61d4
.L61a1:
	add rax, qword ptr [r15 + 16]
	mov qword ptr [rbp - 48], rax
.L61a9:
	mov edx, 8
	mov rdi, r13
	lea rsi, [rbp - 48]
	call qword ptr [rip + main_library_memcpy]
.L61bb:
	mov r12, qword ptr [rbp - 56]
	mov r13, qword ptr [rbp - 64]
.L61c3:
	add r15, 24
	dec r14
	mov rax, qword ptr [rbp - 80]
	je .L6067
.L61d4:
	mov rsi, qword ptr [r15 + 8]
	lea eax, [rsi - 1]
	cmp eax, 7
	ja .L6382
	lea rcx, [rip + jpt_61F2]
	movsxd rax, dword ptr [rcx + 4*rax]
	add rax, rcx
	jmp rax
	mov rbx, qword ptr [r13 + 1128]
	shr rsi, 32
	lea rax, [rsi + 2*rsi]
	mov qword ptr [rbp - 72], rax
	mov r12d, dword ptr [rbx + 8*rax]
	add r12, qword ptr [r13 + 1136]
	mov rdi, r13
	mov r13, qword ptr [r13 + 1080]
	add r13, qword ptr [r15]
	mov qword ptr [rbp - 48], 0
	mov rsi, r12
	.byte 0x67,0xe8,0xa0,0xe0,0xff,0xff
	test rax, rax
	je .L6360
	mov rdi, rax
	mov rsi, r12
	.byte 0x67,0xe8,0xfb,0xe0,0xff,0xff
	mov qword ptr [rbp - 48], rax
	test rax, rax
	jne .L61a1
	jmp .L6360
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	mov rax, qword ptr [r13 + 1128]
	shr rsi, 32
	lea rcx, [rsi + 2*rsi]
	mov qword ptr [rbp - 72], rax
	mov rbx, rcx
	mov r12d, dword ptr [rax + 8*rcx]
	add r12, qword ptr [r13 + 1136]
	mov rdi, r13
	mov r13, qword ptr [r13 + 1080]
	add r13, qword ptr [r15]
	mov qword ptr [rbp - 48], 0
	mov rsi, r12
	.byte 0x67,0xe8,0x31,0xe0,0xff,0xff
	test rax, rax
	je .L62bd
	mov rdi, rax
	mov rsi, r12
	.byte 0x67,0xe8,0x90,0xe0,0xff,0xff
	mov qword ptr [rbp - 48], rax
	test rax, rax
	jne .L61a9
.L62bd:
	mov rax, qword ptr [rbp - 72]
	lea rax, [rax + 8*rbx]
	jmp .L6368
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
	mov rax, qword ptr [r13 + 1080]
	mov rdi, qword ptr [r15]
	add rdi, rax
	add rax, qword ptr [r15 + 16]
	mov qword ptr [rbp - 48], rax
	mov edx, 8
	lea rsi, [rbp - 48]
	call qword ptr [rip + main_library_memcpy]
	jmp .L61c3
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
	mov rbx, qword ptr [r13 + 1128]
	shr rsi, 32
	lea rax, [rsi + 2*rsi]
	mov qword ptr [rbp - 72], rax
	mov r12d, dword ptr [rbx + 8*rax]
	add r12, qword ptr [r13 + 1136]
	mov rdi, r13
	mov r13, qword ptr [r13 + 1080]
	add r13, qword ptr [r15]
	mov qword ptr [rbp - 48], 0
	mov rsi, r12
	.byte 0x67,0xe8,0x94,0xdf,0xff,0xff
	test rax, rax
	je .L6360
	mov rdi, rax
	mov rsi, r12
	.byte 0x67,0xe8,0xf3,0xdf,0xff,0xff
	mov qword ptr [rbp - 48], rax
	test rax, rax
	jne .L61a9
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L6360:
	mov rax, qword ptr [rbp - 72]
	lea rax, [rbx + 8*rax]
.L6368:
	movzx eax, byte ptr [rax + 4]
	and al, -16
	cmp al, 32
	je .L61bb
.L6376:
	lea rdi, [rip + aUnableToResolv_0]
	jmp .L6156
.L6382:
	lea rdi, [rip + aUnsupportedRel]
	jmp .L6159
	int3
	int3
	.size open_main_library, . - open_main_library
.endif

// Calls every constructor of the payload with the program arguments.
.ifndef FROM_C_run_payload_constructors
	.section .text.run_payload_constructors,"ax",@progbits
	.globl run_payload_constructors
	.type run_payload_constructors,@function
run_payload_constructors:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	lea r12, [rip + library_loader_data_34f4fe0]
	sub r12, qword ptr [rip + library_loader_pointer_a72728]
	je .L63ec
	mov rbx, rcx
	mov r14, rdx
	mov r15d, esi
	sar r12, 3
	cmp r12, 1
	adc r12, 0
	xor r13d, r13d
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L63d0:
	mov edi, r15d
	mov rsi, r14
	mov rdx, rbx
	lea rax, [rip + library_loader_pointer_34f4c38]
	call qword ptr [rax + 8*r13]
	inc r13
	cmp r12, r13
	jne .L63d0
.L63ec:
	xor eax, eax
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
	.globl inside_6400
inside_6400:
	cmp qword ptr [rdi + 1128], 0
	je .L6440
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov r14, rdi
	cmp qword ptr [rdi + 1136], 0
	je .L642f
	cmp qword ptr [r14 + 1144], 24
	jae .L6443
.L642f:
	xor eax, eax
.L6431:
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L6440:
	xor eax, eax
	ret
.L6443:
	mov r15, rsi
	movabs r12, -6148914691236517205
	xor r13d, r13d
	xor ebx, ebx
	jmp .L647c
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L6460:
	inc rbx
	mov rdx, r12
	mulx rax, rax, qword ptr [r14 + 1144]
	shr rax, 4
	add r13, 24
	cmp rbx, rax
	jae .L642f
.L647c:
	mov rax, qword ptr [r14 + 1128]
	cmp qword ptr [rax + r13 + 16], 0
	je .L6460
	mov esi, dword ptr [rax + r13]
	add rsi, qword ptr [r14 + 1136]
	mov rdi, r15
	call qword ptr [rip + library_loader_long_3687b90]
	test eax, eax
	jne .L6460
	mov rax, qword ptr [r14 + 1080]
	mov rcx, qword ptr [r14 + 1128]
	add rax, qword ptr [rcx + r13 + 8]
	jmp .L6431
	int3
	int3
	int3
	int3
	int3
	.globl inside_64c0
inside_64c0:
	mov rcx, qword ptr [rdi + 1128]
	test rcx, rcx
	je .L650f
	mov r8, qword ptr [rdi + 1136]
	test r8, r8
	je .L650f
	mov r9, qword ptr [rdi + 1080]
	cmp rsi, r9
	jb .L650f
	mov rax, qword ptr [rdi + 1088]
	add rax, r9
	cmp rsi, rax
	ja .L650f
	mov rdx, qword ptr [rdi + 1144]
	movabs rax, -6148914691236517205
	mulx rdi, rdi, rax
	cmp rdx, 24
	jae .L6512
.L650f:
	xor eax, eax
.L6511:
	ret
.L6512:
	shr rdi, 4
	add rcx, 16
	xor eax, eax
	jmp .L6529
	.byte 0x66,0x90
.L6520:
	add rcx, 24
	dec rdi
	je .L6511
.L6529:
	mov rdx, qword ptr [rcx]
	test rdx, rdx
	je .L6520
	mov r10, qword ptr [rcx - 8]
	add r10, r9
	cmp rsi, r10
	setb r11b
	add r10, rdx
	cmp rsi, r10
	seta dl
	or dl, r11b
	jne .L6520
	mov eax, dword ptr [rcx - 16]
	add r8, rax
	mov rax, r8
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
	.size run_payload_constructors, . - run_payload_constructors
.endif

// Returns success without doing anything.
.ifndef FROM_C_close_main_library
	.section .text.close_main_library,"ax",@progbits
	.globl close_main_library
	.type close_main_library,@function
close_main_library:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	lea rbx, [rip + library_loader_data_34f4fe0]
	mov rax, rbx
	sub rax, qword ptr [rip + library_loader_pointer_a72730]
	je .L65ad
	sar rax, 3
	xor r14d, r14d
	cmp rax, 1
	mov r15d, 0
	sbb r15, rax
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L65a0:
	call qword ptr [rbx + 8*r14 - 8]
	dec r14
	cmp r15, r14
	jne .L65a0
.L65ad:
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
	int3
	int3
	int3
	.globl inside_65c0
inside_65c0:
	xor eax, eax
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
	.size close_main_library, . - close_main_library
.endif

// Thunk that frees the main library object.
.ifndef FROM_C_destroy_main_library
	.section .text.destroy_main_library,"ax",@progbits
	.globl destroy_main_library
	.type destroy_main_library,@function
destroy_main_library:
	jmp qword ptr [rip + main_library_free]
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
	.size destroy_main_library, . - destroy_main_library
.endif

// Resolves the C functions used by the main library object.
.ifndef FROM_C_resolve_main_library_functions
	.section .text.resolve_main_library_functions,"ax",@progbits
	.globl resolve_main_library_functions
	.type resolve_main_library_functions,@function
resolve_main_library_functions:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	lea rdx, [rip + aCalloc_0]
	mov ebx, 4294967295
	mov edi, 4294967295
	mov esi, 2
	.byte 0x67,0xe8,0xce,0xc5,0xff,0xff
	mov qword ptr [rip + main_library_calloc], rax
	test rax, rax
	je .L669f
	lea rdx, [rip + aMemcpy_0]
	mov edi, 4294967295
	mov esi, 2
	.byte 0x67,0xe8,0xa7,0xc5,0xff,0xff
	mov qword ptr [rip + main_library_memcpy], rax
	test rax, rax
	je .L669f
	lea rdx, [rip + aFree_0]
	mov edi, 4294967295
	mov esi, 2
	.byte 0x67,0xe8,0x84,0xc5,0xff,0xff
	mov qword ptr [rip + main_library_free], rax
	test rax, rax
	je .L669f
	lea rdx, [rip + aStrcpy_0]
	mov edi, 4294967295
	mov esi, 2
	.byte 0x67,0xe8,0x61,0xc5,0xff,0xff
	mov qword ptr [rip + main_library_strcpy], rax
	test rax, rax
	je .L669f
	lea rdx, [rip + aStrcmp_0]
	mov edi, 4294967295
	mov esi, 2
	.byte 0x67,0xe8,0x3e,0xc5,0xff,0xff
	mov qword ptr [rip + library_loader_long_3687b90], rax
	cmp rax, 1
	sbb ebx, ebx
.L669f:
	mov eax, ebx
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
	.globl inside_66b0
inside_66b0:
	test sil, 3
	je .L671c
	test esi, 512
	jne .L6710
	test esi, 8192
	jne .L6710
	mov rax, qword ptr [rip + default_library_handle]
	test rdi, rdi
	je .L6728
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov r14d, esi
	mov rsi, rdi
	mov rdi, rax
	.byte 0x67,0xe8,0xe8,0xd7,0xff,0xff
	test rax, rax
	je .L6729
	mov rbx, rax
	mov rdi, rax
	.byte 0x67,0xe8,0x87,0xda,0xff,0xff
	mov dword ptr [rip + dlerror_code], eax
	test eax, eax
	je .L6737
	mov rdi, rbx
	.byte 0x67,0xe8,0x74,0xdd,0xff,0xff
	xor eax, eax
	jmp .L6782
.L6710:
	mov dword ptr [rip + dlerror_code], 78
	jmp .L6726
.L671c:
	mov dword ptr [rip + dlerror_code], 22
.L6726:
	xor eax, eax
.L6728:
	ret
.L6729:
	mov dword ptr [rip + dlerror_code], 12
	xor eax, eax
	jmp .L6782
.L6737:
	test r14d, 256
	je .L6750
	mov rdi, qword ptr [rip + default_library_handle]
	mov rsi, rbx
	.byte 0x67,0xe8,0x60,0xda,0xff,0xff
.L6750:
	call qword ptr [rip + program_getargc]
	mov r14d, eax
	call qword ptr [rip + program_getargv]
	mov rcx, qword ptr [rip + program_environ]
	mov rdi, rbx
	mov esi, r14d
	mov rdx, rax
	.byte 0x67,0xe8,0xbb,0xda,0xff,0xff
	mov rax, rbx
	mov dword ptr [rip + dlerror_code], 0
.L6782:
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
	.size resolve_main_library_functions, . - resolve_main_library_functions
.endif

// dlsym replacement that finds a symbol by handle and records an error code.
.ifndef FROM_C_lookup_symbol_dlsym
	.section .text.lookup_symbol_dlsym,"ax",@progbits
	.globl lookup_symbol_dlsym
	.type lookup_symbol_dlsym,@function
lookup_symbol_dlsym:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov r14d, 78
	lea rax, [rdi + 1]
	cmp rax, 2
	jb .L67df
	cmp rdi, -3
	je .L67df
	cmp rdi, -2
	jne .L67ba
	mov rdi, qword ptr [rip + default_library_handle]
.L67ba:
	mov rbx, rsi
	.byte 0x67,0xe8,0x0d,0xdb,0xff,0xff
	mov r14d, 22
	test rax, rax
	je .L67df
	mov rdi, rax
	mov rsi, rbx
	.byte 0x67,0xe8,0x66,0xdb,0xff,0xff
	test rax, rax
	jne .L67e8
.L67df:
	mov dword ptr [rip + dlerror_code], r14d
	xor eax, eax
.L67e8:
	pop rbx
	pop r14
	pop rbp
	ret
	int3
	int3
	int3
	.globl inside_67f0
inside_67f0:
	test rdi, rdi
	je .L6832
	cmp qword ptr [rip + default_library_handle], rdi
	je .L6832
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	.byte 0x67,0xe8,0x53,0xdb,0xff,0xff
	mov rdi, rbx
	.byte 0x67,0xe8,0x9a,0xdb,0xff,0xff
	mov dword ptr [rip + dlerror_code], eax
	mov rdi, rbx
	.byte 0x67,0xe8,0x5b,0xdc,0xff,0xff
	mov eax, dword ptr [rip + dlerror_code]
	add rsp, 8
	pop rbx
	pop rbp
	ret
.L6832:
	mov dword ptr [rip + dlerror_code], 4294967295
	mov eax, 4294967295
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
	.globl inside_6850
inside_6850:
	mov edi, dword ptr [rip + dlerror_code]
	test edi, edi
	je .L6865
	mov rax, qword ptr [rip + libc_internal_strerror]
	xor esi, esi
	jmp rax
.L6865:
	xor eax, eax
	ret
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size lookup_symbol_dlsym, . - lookup_symbol_dlsym
.endif

// Keeps the main library object for default symbol lookups.
.ifndef FROM_C_set_default_library_handle
	.section .text.set_default_library_handle,"ax",@progbits
	.globl set_default_library_handle
	.type set_default_library_handle,@function
set_default_library_handle:
	mov qword ptr [rip + default_library_handle], rdi
	ret
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size set_default_library_handle, . - set_default_library_handle
.endif

// Resolves calloc, free, strerror, argument and environment functions.
.ifndef FROM_C_resolve_argument_functions
	.section .text.resolve_argument_functions,"ax",@progbits
	.globl resolve_argument_functions
	.type resolve_argument_functions,@function
resolve_argument_functions:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	lea rdx, [rip + aCalloc_0]
	mov ebx, 4294967295
	mov edi, 4294967295
	mov esi, 2
	.byte 0x67,0xe8,0x2e,0xc3,0xff,0xff
	mov qword ptr [rip + library_loader_long_3687b48], rax
	test rax, rax
	je .L69d8
	lea rdx, [rip + aFree_0]
	mov edi, 4294967295
	mov esi, 2
	.byte 0x67,0xe8,0x07,0xc3,0xff,0xff
	mov qword ptr [rip + library_loader_long_3687b70], rax
	test rax, rax
	je .L69d8
	lea rdx, [rip + aStrerror_1]
	mov edi, 4294967295
	mov esi, 2
	.byte 0x67,0xe8,0xe0,0xc2,0xff,0xff
	mov qword ptr [rip + libc_internal_strerror], rax
	test rax, rax
	je .L69d8
	lea rdx, [rip + aGetargc]
	mov edi, 4294967295
	mov esi, 1
	.byte 0x67,0xe8,0xb9,0xc2,0xff,0xff
	mov qword ptr [rip + program_getargc], rax
	test rax, rax
	jne .L694a
	lea rdx, [rip + aGetargc]
	mov edi, 4294967295
	mov esi, 8193
	.byte 0x67,0xe8,0x96,0xc2,0xff,0xff
	mov qword ptr [rip + program_getargc], rax
	test rax, rax
	je .L69d8
.L694a:
	lea rdx, [rip + aGetargv]
	mov edi, 4294967295
	mov esi, 1
	.byte 0x67,0xe8,0x6f,0xc2,0xff,0xff
	mov qword ptr [rip + program_getargv], rax
	test rax, rax
	jne .L6990
	lea rdx, [rip + aGetargv]
	mov edi, 4294967295
	mov esi, 8193
	.byte 0x67,0xe8,0x4c,0xc2,0xff,0xff
	mov qword ptr [rip + program_getargv], rax
	test rax, rax
	je .L69d8
.L6990:
	lea rdx, [rip + aEnviron]
	mov edi, 4294967295
	mov esi, 1
	.byte 0x67,0xe8,0x29,0xc2,0xff,0xff
	mov qword ptr [rip + program_environ], rax
	test rax, rax
	jne .L69d6
	lea rdx, [rip + aEnviron]
	mov edi, 4294967295
	mov esi, 8193
	.byte 0x67,0xe8,0x06,0xc2,0xff,0xff
	mov qword ptr [rip + program_environ], rax
	test rax, rax
	je .L69d8
.L69d6:
	xor ebx, ebx
.L69d8:
	mov eax, ebx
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
	int3
	int3
	int3
	int3
	.size resolve_argument_functions, . - resolve_argument_functions
.endif

// Opens a shared library through the payload's own loader.
.ifndef FROM_C_dlopen
	.section .text.dlopen,"ax",@progbits
	.globl dlopen
	.type dlopen,@function
dlopen:
	cmp qword ptr [rip + library_loader_pointer_a72738], 0
	je .L73990
	jmp inside_66b0
	nop
.L73990:
	xor eax, eax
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
	.size dlopen, . - dlopen
.endif

// Looks up a symbol through the payload's own loader.
.ifndef FROM_C_dlsym
	.section .text.dlsym,"ax",@progbits
	.globl dlsym
	.type dlsym,@function
dlsym:
	cmp qword ptr [rip + library_loader_pointer_a72740], 0
	je .L739b0
	jmp lookup_symbol_dlsym
	nop
.L739b0:
	xor eax, eax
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
	.size dlsym, . - dlsym
.endif

// Closes a library opened by the payload's loader.
.ifndef FROM_C_dlclose
	.section .text.dlclose,"ax",@progbits
	.globl dlclose
	.type dlclose,@function
dlclose:
	cmp qword ptr [rip + library_loader_pointer_a72748], 0
	je .L739d0
	jmp inside_67f0
	nop
.L739d0:
	mov eax, 4294967295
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
	.size dlclose, . - dlclose
.endif

// Returns the text of the last loader error.
.ifndef FROM_C_sys_dlerror
	.section .text.sys_dlerror,"ax",@progbits
	.globl sys_dlerror
	.type sys_dlerror,@function
sys_dlerror:
	cmp qword ptr [rip + library_loader_pointer_a72750], 0
	je .L739f0
	jmp inside_6850
	nop
.L739f0:
	xor eax, eax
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
	.size sys_dlerror, . - sys_dlerror
.endif
