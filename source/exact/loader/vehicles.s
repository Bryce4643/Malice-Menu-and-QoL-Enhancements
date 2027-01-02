// The exact code of loader/vehicles.c, function by function. Assembled, it is byte for byte what the original has.
	.include "loader/names.inc"
	.intel_syntax noprefix

// Saves a vehicle handling text file under a checked name.
.ifndef FROM_C_save_handling_file
	.section .text.save_handling_file,"ax",@progbits
	.globl save_handling_file
	.type save_handling_file,@function
save_handling_file:
	mov eax, 4294967274
	mov dword ptr [rcx], 0
	cmp esi, 33
	jb .L372bc
	add esi, -32
	cmp edx, esi
	ja .L372bc
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 296
	mov r14d, edi
	mov ebx, edx
	mov r12d, esi
	lea rdi, [rip + request_payload_body]
	mov edx, 28
	xor esi, esi
	mov r15, rcx
	call qword ptr [rip + memchr_ptr]
	test rax, rax
	je .L372a6
	lea rdi, [rip + request_payload_body]
	lea rsi, [rip + aAbcdefghijklmn_0]
	call qword ptr [rip + strspn_ptr]
	lea rcx, [rax - 1]
	cmp rcx, 26
	ja .L372a6
	lea r13, [rip + request_payload_buffer]
	cmp byte ptr [rax + r13 + 4], 0
	mov eax, 4294967274
	jne .L372ab
	lea rdx, [rip + aDataLeonidaHan_0]
	lea rcx, [rip + request_payload_body]
	lea r8, [rip + aTxt]
	lea rdi, [rbp - 240]
	mov esi, 96
	xor eax, eax
	call qword ptr [rip + snprintf_ptr]
	cmp eax, 95
	ja .L372a6
	lea rdi, [rip + request_payload_body]
	lea rsi, [rip + aAbcdefghijklmn_0]
	call qword ptr [rip + strspn_ptr]
	lea rcx, [rax - 1]
	cmp rcx, 26
	ja .L372a6
	cmp byte ptr [rax + r13 + 4], 0
	mov eax, 4294967274
	jne .L372ab
	lea rdx, [rip + aDataLeonidaHan_0]
	lea rcx, [rip + request_payload_body]
	lea r8, [rip + aOldTxt]
	lea rdi, [rbp - 336]
	mov esi, 96
	xor eax, eax
	call qword ptr [rip + snprintf_ptr]
	cmp eax, 95
	ja .L372a6
	lea rdi, [rip + request_payload_body]
	lea rsi, [rip + aAbcdefghijklmn_0]
	call qword ptr [rip + strspn_ptr]
	lea rcx, [rax - 1]
	cmp rcx, 26
	ja .L372a6
	cmp byte ptr [rax + r13 + 4], 0
	mov eax, 4294967274
	jne .L372ab
	lea rdx, [rip + aDataLeonidaHan_0]
	lea rcx, [rip + request_payload_body]
	lea r8, [rip + aNew]
	lea rdi, [rbp - 144]
	mov esi, 96
	xor eax, eax
	call qword ptr [rip + snprintf_ptr]
	mov ecx, eax
	mov eax, 4294967274
	cmp ecx, 95
	ja .L372ab
	test r14b, 1
	jne .L372bd
	lea rsi, [rip + file_transfer_buffer]
	lea rdi, [rbp - 144]
	mov edx, ebx
	call write_file_atomically
	test eax, eax
	jne .L372ab
	mov r12, qword ptr [rip + rename_ptr]
	lea r14, [rbp - 240]
	lea rsi, [rbp - 336]
	mov rdi, r14
	call r12
	lea rdi, [rbp - 144]
	mov rsi, r14
	call r12
	test eax, eax
	jne .L3730e
	xor eax, eax
	mov dword ptr [r15], ebx
	jmp .L372ab
.L372a6:
	mov eax, 4294967274
.L372ab:
	add rsp, 296
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
.L372bc:
	ret
.L372bd:
	lea rsi, [rip + aRb]
	lea rdi, [rbp - 240]
	call qword ptr [rip + fopen_ptr]
	test rax, rax
	je .L3730e
	mov edx, r12d
	lea rdi, [rip + file_transfer_buffer]
	mov esi, 1
	mov rcx, rax
	mov rbx, rax
	call qword ptr [rip + fread_ptr]
	mov rcx, qword ptr [rip + __isthreaded_ptr]
	mov dword ptr [r15], eax
	cmp dword ptr [rcx], 0
	je .L3731d
	mov rdi, rbx
	call qword ptr [rip + ferror_ptr]
	mov r14d, eax
	jmp .L37328
.L3730e:
	call qword ptr [rip + __error_ptr]
	mov rcx, rax
	xor eax, eax
	sub eax, dword ptr [rcx]
	jmp .L372ab
.L3731d:
	mov eax, 262
	bextr r14d, dword ptr [rbx + 16], eax
.L37328:
	mov rdi, rbx
	call qword ptr [rip + fclose_ptr]
	mov eax, 4294967291
	test r14d, r14d
	jne .L372ab
	xor ecx, ecx
	cmp dword ptr [r15], r12d
	mov eax, 4294967269
	cmovne eax, ecx
	jmp .L372ab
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
	.size save_handling_file, . - save_handling_file
.endif

// Saves a vehicle handling text file under a checked name.
.ifndef FROM_C_save_handling_file_a3c80
	.section .text.save_handling_file_a3c80,"ax",@progbits
	.globl save_handling_file_a3c80
	.type save_handling_file_a3c80,@function
save_handling_file_a3c80:
	mov eax, 4294967274
	mov dword ptr [rcx], 0
	cmp esi, 33
	jb .La3e7c
	add esi, -32
	cmp edx, esi
	ja .La3e7c
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 296
	mov r14d, edi
	mov ebx, edx
	mov r12d, esi
	lea rdi, [rip + request_payload_body_v1003]
	mov edx, 28
	xor esi, esi
	mov r15, rcx
	call qword ptr [rip + memchr_ptr]
	test rax, rax
	je .La3e66
	lea rdi, [rip + request_payload_body_v1003]
	lea rsi, [rip + aAbcdefghijklmn_0]
	call qword ptr [rip + strspn_ptr]
	lea rcx, [rax - 1]
	cmp rcx, 26
	ja .La3e66
	lea r13, [rip + request_payload_buffer_v1003]
	cmp byte ptr [rax + r13 + 4], 0
	mov eax, 4294967274
	jne .La3e6b
	lea rdx, [rip + aDataLeonidaHan_0]
	lea rcx, [rip + request_payload_body_v1003]
	lea r8, [rip + aTxt]
	lea rdi, [rbp - 240]
	mov esi, 96
	xor eax, eax
	call qword ptr [rip + snprintf_ptr]
	cmp eax, 95
	ja .La3e66
	lea rdi, [rip + request_payload_body_v1003]
	lea rsi, [rip + aAbcdefghijklmn_0]
	call qword ptr [rip + strspn_ptr]
	lea rcx, [rax - 1]
	cmp rcx, 26
	ja .La3e66
	cmp byte ptr [rax + r13 + 4], 0
	mov eax, 4294967274
	jne .La3e6b
	lea rdx, [rip + aDataLeonidaHan_0]
	lea rcx, [rip + request_payload_body_v1003]
	lea r8, [rip + aOldTxt]
	lea rdi, [rbp - 336]
	mov esi, 96
	xor eax, eax
	call qword ptr [rip + snprintf_ptr]
	cmp eax, 95
	ja .La3e66
	lea rdi, [rip + request_payload_body_v1003]
	lea rsi, [rip + aAbcdefghijklmn_0]
	call qword ptr [rip + strspn_ptr]
	lea rcx, [rax - 1]
	cmp rcx, 26
	ja .La3e66
	cmp byte ptr [rax + r13 + 4], 0
	mov eax, 4294967274
	jne .La3e6b
	lea rdx, [rip + aDataLeonidaHan_0]
	lea rcx, [rip + request_payload_body_v1003]
	lea r8, [rip + aNew]
	lea rdi, [rbp - 144]
	mov esi, 96
	xor eax, eax
	call qword ptr [rip + snprintf_ptr]
	mov ecx, eax
	mov eax, 4294967274
	cmp ecx, 95
	ja .La3e6b
	test r14b, 1
	jne .La3e7d
	lea rsi, [rip + file_transfer_buffer_v1003]
	lea rdi, [rbp - 144]
	mov edx, ebx
	call write_file_atomically_93410
	test eax, eax
	jne .La3e6b
	mov r12, qword ptr [rip + rename_ptr]
	lea r14, [rbp - 240]
	lea rsi, [rbp - 336]
	mov rdi, r14
	call r12
	lea rdi, [rbp - 144]
	mov rsi, r14
	call r12
	test eax, eax
	jne .La3ece
	xor eax, eax
	mov dword ptr [r15], ebx
	jmp .La3e6b
.La3e66:
	mov eax, 4294967274
.La3e6b:
	add rsp, 296
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
.La3e7c:
	ret
.La3e7d:
	lea rsi, [rip + aRb]
	lea rdi, [rbp - 240]
	call qword ptr [rip + fopen_ptr]
	test rax, rax
	je .La3ece
	mov edx, r12d
	lea rdi, [rip + file_transfer_buffer_v1003]
	mov esi, 1
	mov rcx, rax
	mov rbx, rax
	call qword ptr [rip + fread_ptr]
	mov rcx, qword ptr [rip + __isthreaded_ptr]
	mov dword ptr [r15], eax
	cmp dword ptr [rcx], 0
	je .La3edd
	mov rdi, rbx
	call qword ptr [rip + ferror_ptr]
	mov r14d, eax
	jmp .La3ee8
.La3ece:
	call qword ptr [rip + __error_ptr]
	mov rcx, rax
	xor eax, eax
	sub eax, dword ptr [rcx]
	jmp .La3e6b
.La3edd:
	mov eax, 262
	bextr r14d, dword ptr [rbx + 16], eax
.La3ee8:
	mov rdi, rbx
	call qword ptr [rip + fclose_ptr]
	mov eax, 4294967291
	test r14d, r14d
	jne .La3e6b
	xor ecx, ecx
	cmp dword ptr [r15], r12d
	mov eax, 4294967269
	cmovne eax, ecx
	jmp .La3e6b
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
	.size save_handling_file_a3c80, . - save_handling_file_a3c80
.endif
