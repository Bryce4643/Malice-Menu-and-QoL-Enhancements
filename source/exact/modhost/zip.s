// The exact code of modhost/zip.c, function by function. Assembled, it is byte for byte what the original has.
	.include "modhost/names.inc"
	.intel_syntax noprefix

// Adds a file with its CRC32 to a zip being built.
.ifndef FROM_C_add_zip_entry
	.section .text.add_zip_entry,"ax",@progbits
	.globl add_zip_entry
	.type add_zip_entry,@function
add_zip_entry:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	mov qword ptr [rbp - 64], rsi
	mov r14, rdi
	test rcx, rcx
	mov qword ptr [rbp - 72], rdx
	je .L881c2
	mov r13d, 4294967295
	mov r12, rcx
	mov rax, rcx
	mov rcx, rdx
.L88190:
	movzx edx, byte ptr [rcx]
	xor r13d, edx
	mov edx, 8
.L8819b:
	mov esi, r13d
	shr esi
	and r13d, 1
	neg r13d
	and r13d, 3988292384
	xor r13d, esi
	dec edx
	jne .L8819b
	inc rcx
	dec rax
	jne .L88190
	not r13d
	jmp .L881c8
.L881c2:
	mov r12, rcx
	xor r13d, r13d
.L881c8:
	lea r15, [r14 + 8]
	mov eax, dword ptr [r14 + 16]
	mov dword ptr [rbp - 48], eax
	mov qword ptr [rbp - 56], r14
	mov rdi, r15
	mov esi, 67324752
	call append_zip_u32
	mov ax, 20
	lea rbx, [rbp - 42]
	mov word ptr [rbx], ax
	mov edx, 2
	mov rdi, r15
	mov rsi, rbx
	call append_to_zip_buffer
	mov ax, 2048
	mov word ptr [rbx], ax
	mov edx, 2
	mov rdi, r15
	mov rsi, rbx
	call append_to_zip_buffer
	xor eax, eax
	mov word ptr [rbx], ax
	mov edx, 2
	mov rdi, r15
	mov rsi, rbx
	call append_to_zip_buffer
	mov esi, dword ptr [r14]
	mov rdi, r15
	call append_zip_u32
	mov rdi, r15
	mov esi, r13d
	call append_zip_u32
	mov rdi, r15
	mov esi, r12d
	call append_zip_u32
	mov rdi, r15
	mov esi, r12d
	call append_zip_u32
	mov r14, qword ptr [rbp - 64]
	mov rdi, r14
	call strlen
	mov word ptr [rbx], ax
	mov edx, 2
	mov rdi, r15
	mov rsi, rbx
	call append_to_zip_buffer
	xor eax, eax
	mov word ptr [rbx], ax
	mov edx, 2
	mov rdi, r15
	mov rsi, rbx
	call append_to_zip_buffer
	mov rdi, r14
	call strlen
	mov rdi, r15
	mov rsi, r14
	mov rdx, rax
	call append_to_zip_buffer
	mov rdi, r15
	mov rsi, qword ptr [rbp - 72]
	mov rdx, r12
	call append_to_zip_buffer
	mov r14, qword ptr [rbp - 56]
	lea r15, [r14 + 40]
	mov rdi, r15
	mov esi, 33639248
	call append_zip_u32
	mov ax, 20
	mov word ptr [rbx], ax
	mov edx, 2
	mov rdi, r15
	mov rsi, rbx
	call append_to_zip_buffer
	mov ax, 20
	mov word ptr [rbx], ax
	mov edx, 2
	mov rdi, r15
	mov rsi, rbx
	call append_to_zip_buffer
	mov ax, 2048
	mov word ptr [rbx], ax
	mov edx, 2
	mov rdi, r15
	mov rsi, rbx
	call append_to_zip_buffer
	xor eax, eax
	mov word ptr [rbx], ax
	mov edx, 2
	mov rdi, r15
	mov rsi, rbx
	call append_to_zip_buffer
	mov esi, dword ptr [r14]
	mov rdi, r15
	call append_zip_u32
	mov rdi, r15
	mov esi, r13d
	call append_zip_u32
	mov rdi, r15
	mov esi, r12d
	call append_zip_u32
	mov rdi, r15
	mov esi, r12d
	call append_zip_u32
	mov r12, qword ptr [rbp - 64]
	mov rdi, r12
	call strlen
	mov word ptr [rbx], ax
	mov edx, 2
	mov rdi, r15
	mov rsi, rbx
	call append_to_zip_buffer
	xor r14d, r14d
	mov word ptr [rbx], r14w
	mov edx, 2
	mov rdi, r15
	mov rsi, rbx
	call append_to_zip_buffer
	mov word ptr [rbx], r14w
	mov edx, 2
	mov rdi, r15
	mov rsi, rbx
	call append_to_zip_buffer
	mov word ptr [rbx], r14w
	xor r14d, r14d
	mov edx, 2
	mov rdi, r15
	mov rsi, rbx
	call append_to_zip_buffer
	mov word ptr [rbx], r14w
	lea rsi, [rbp - 42]
	mov edx, 2
	mov rdi, r15
	call append_to_zip_buffer
	mov rdi, r15
	xor esi, esi
	call append_zip_u32
	mov rdi, r15
	mov esi, dword ptr [rbp - 48]
	call append_zip_u32
	mov rdi, r12
	call strlen
	mov rdi, r15
	mov rsi, r12
	mov rdx, rax
	call append_to_zip_buffer
	mov rax, qword ptr [rbp - 56]
	inc dword ptr [rax + 4]
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size add_zip_entry, . - add_zip_entry
.endif

// Writes the end of central directory and returns the archive buffer.
.ifndef FROM_C_finish_zip_archive
	.section .text.finish_zip_archive,"ax",@progbits
	.globl finish_zip_archive
	.type finish_zip_archive,@function
finish_zip_archive:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov r14, rdi
	lea rbx, [rdi + 8]
	mov r15d, dword ptr [rdi + 16]
	mov r12, qword ptr [rdi + 48]
	mov rsi, qword ptr [rdi + 40]
	mov rdi, rbx
	mov rdx, r12
	call append_to_zip_buffer
	mov rdi, rbx
	mov esi, 101010256
	call append_zip_u32
	xor r13d, r13d
	lea rsi, [rbp - 42]
	mov word ptr [rsi], r13w
	mov edx, 2
	mov rdi, rbx
	call append_to_zip_buffer
	lea rsi, [rbp - 44]
	mov word ptr [rsi], r13w
	mov edx, 2
	mov rdi, rbx
	call append_to_zip_buffer
	movzx eax, word ptr [r14 + 4]
	lea rsi, [rbp - 46]
	mov word ptr [rsi], ax
	mov edx, 2
	mov rdi, rbx
	call append_to_zip_buffer
	movzx eax, word ptr [r14 + 4]
	lea rsi, [rbp - 48]
	mov word ptr [rsi], ax
	mov edx, 2
	mov rdi, rbx
	call append_to_zip_buffer
	mov rdi, rbx
	mov esi, r12d
	call append_zip_u32
	mov rdi, rbx
	mov esi, r15d
	call append_zip_u32
	lea rsi, [rbp - 50]
	mov word ptr [rsi], r13w
	mov edx, 2
	mov rdi, rbx
	call append_to_zip_buffer
	cmp byte ptr [r14 + 64], 0
	cmove rbx, r13
	cmp byte ptr [r14 + 32], 0
	cmove rbx, r13
	mov rax, rbx
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size finish_zip_archive, . - finish_zip_archive
.endif

// Appends bytes to a growing buffer.
.ifndef FROM_C_append_to_zip_buffer
	.section .text.append_to_zip_buffer,"ax",@progbits
	.globl append_to_zip_buffer
	.type append_to_zip_buffer,@function
append_to_zip_buffer:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov rbx, rdx
	mov r15, rsi
	mov r14, rdi
	mov rdi, qword ptr [rdi + 8]
	lea rax, [rdi + rdx]
	cmp rax, qword ptr [r14 + 16]
	jbe .L88562
	lea r13, [2*rax + 256]
	mov rdi, r13
	call malloc
	test rax, rax
	je .L8857e
	mov r12, rax
	mov qword ptr [rbp - 48], r15
	mov r15, qword ptr [r14]
	mov rdx, qword ptr [r14 + 8]
	test rdx, rdx
	je .L88544
	mov rdi, r12
	mov rsi, r15
	call memcpy_import
.L88544:
	mov rdi, r15
	call free
	mov qword ptr [r14], r12
	mov qword ptr [r14 + 16], r13
	test rbx, rbx
	mov r15, qword ptr [rbp - 48]
	je .L88583
	mov rdi, qword ptr [r14 + 8]
	jmp .L8856a
.L88562:
	test rbx, rbx
	je .L88583
	mov r12, qword ptr [r14]
.L8856a:
	add rdi, r12
	mov rsi, r15
	mov rdx, rbx
	call memcpy_import
	add qword ptr [r14 + 8], rbx
	jmp .L88583
.L8857e:
	mov byte ptr [r14 + 24], 0
.L88583:
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size append_to_zip_buffer, . - append_to_zip_buffer
.endif

// Appends a 32 bit number to the buffer.
.ifndef FROM_C_append_zip_u32
	.section .text.append_zip_u32,"ax",@progbits
	.globl append_zip_u32
	.type append_zip_u32,@function
append_zip_u32:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 16
	mov ebx, esi
	mov r14, rdi
	lea rsi, [rbp - 18]
	mov word ptr [rsi], bx
	mov edx, 2
	call append_to_zip_buffer
	mov eax, ebx
	shr eax, 16
	lea rsi, [rbp - 20]
	mov byte ptr [rsi], al
	shr ebx, 24
	mov byte ptr [rsi + 1], bl
	mov edx, 2
	mov rdi, r14
	call append_to_zip_buffer
	add rsp, 16
	pop rbx
	pop r14
	pop rbp
	ret
	.size append_zip_u32, . - append_zip_u32
.endif

// Lists a file and adds logs, INI, text and crash files to the zip.
.ifndef FROM_C_add_file_to_support_bundle
	.section .text.add_file_to_support_bundle,"ax",@progbits
	.globl add_file_to_support_bundle
	.type add_file_to_support_bundle,@function
add_file_to_support_bundle:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 520
	mov r15, rdx
	mov r14, rsi
	mov qword ptr [rbp - 48], rdi
	mov r12, qword ptr [rdi]
	lea rdx, [rip + aSLlu]
	xor ebx, ebx
	lea r13, [rbp - 560]
	mov esi, 512
	mov rdi, r13
	mov rcx, r14
	mov r8, r15
	xor eax, eax
	call measure_text_length_import
	mov edx, 511
	cmp eax, edx
	cmovb edx, eax
	test eax, eax
	cmovs edx, ebx
	mov rdi, r12
	mov rsi, r13
	call append_to_zip_buffer
	lea rsi, [rip + aLog]
	mov rdi, r14
	call has_file_suffix
	mov r13b, 1
	test al, al
	jne .L886a5
	lea rsi, [rip + aIni]
	mov rdi, r14
	call has_file_suffix
	test al, al
	jne .L886a5
	lea rsi, [rip + aTxt]
	mov rdi, r14
	call has_file_suffix
	test al, al
	je .L8871e
	mov rdi, r14
	mov esi, 47
	call strrchr
	lea rdi, [rax + 1]
	test rax, rax
	cmove rdi, r14
	lea rsi, [rip + aCrash]
	call import_thunk_libc_1b8
	test rax, rax
	setne r13b
.L886a5:
	mov qword ptr [rbp - 560], 0
	xor r12d, r12d
	cmp r15, 4194304
	ja .L8872c
	test r13b, r13b
	je .L8872c
	mov rbx, qword ptr [rbp - 48]
	mov rax, qword ptr [rbx + 8]
	cmp qword ptr [rax], 2097151
	ja .L88729
	lea rsi, [rbp - 560]
	mov rdi, r14
	call load_whole_file
	test rax, rax
	je .L88729
	mov r12, rax
	mov rax, qword ptr [rbp - 560]
	mov r15d, 1048576
	cmp rax, r15
	cmovb r15, rax
	mov rdi, qword ptr [rbx + 16]
	mov rdx, r12
	add rdx, rax
	sub rdx, r15
	mov rsi, r14
	mov rcx, r15
	call add_zip_entry
	mov rax, qword ptr [rbx + 8]
	add qword ptr [rax], r15
	jmp .L8872c
.L8871e:
	mov qword ptr [rbp - 560], 0
.L88729:
	xor r12d, r12d
.L8872c:
	mov rdi, r12
	call free
	add rsp, 520
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size add_file_to_support_bundle, . - add_file_to_support_bundle
.endif
