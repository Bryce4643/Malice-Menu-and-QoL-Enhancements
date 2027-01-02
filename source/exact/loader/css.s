// The exact code of loader/css.c, function by function. Assembled, it is byte for byte what the original has.
	.include "loader/names.inc"
	.intel_syntax noprefix

// Parses a CSS color and drops ones too dark to read.
.ifndef FROM_C_css_parse_color
	.section .text.css_parse_color,"ax",@progbits
	.globl css_parse_color
	.type css_parse_color,@function
css_parse_color:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov rbx, rdi
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L4d460:
	movzx eax, byte ptr [rbx]
	cmp eax, 32
	jne .L4d46d
	inc rbx
	jmp .L4d460
.L4d46d:
	cmp eax, 35
	jne .L4d565
	movsx ecx, byte ptr [rbx + 1]
	lea eax, [rcx - 48]
	cmp eax, 10
	jb .L4d496
	or ecx, 32
	lea eax, [rcx - 97]
	cmp eax, 5
	ja .L4d65f
	add ecx, -87
	mov eax, ecx
.L4d496:
	movsx edx, byte ptr [rbx + 2]
	lea ecx, [rdx - 48]
	cmp ecx, 10
	jb .L4d4b6
	or edx, 32
	lea ecx, [rdx - 97]
	cmp ecx, 5
	ja .L4d65f
	add edx, -87
	mov ecx, edx
.L4d4b6:
	movsx esi, byte ptr [rbx + 3]
	lea edx, [rsi - 48]
	cmp edx, 10
	jb .L4d4d6
	or esi, 32
	lea edx, [rsi - 97]
	cmp edx, 5
	ja .L4d65f
	add esi, -87
	mov edx, esi
.L4d4d6:
	movsx edi, byte ptr [rbx + 4]
	lea esi, [rdi - 48]
	cmp esi, 10
	jb .L4d4f6
	or edi, 32
	lea esi, [rdi - 97]
	cmp esi, 5
	ja .L4d663
	add edi, -87
	mov esi, edi
.L4d4f6:
	movsx edi, byte ptr [rbx + 5]
	lea r8d, [rdi - 48]
	mov r9d, r8d
	cmp r8d, 10
	jb .L4d51e
	or edi, 32
	lea r8d, [rdi - 97]
	cmp r8d, 5
	ja .L4d65f
	add edi, -87
	mov r9d, edi
.L4d51e:
	movsx r8d, byte ptr [rbx + 6]
	mov ebx, r9d
	lea edi, [r8 - 48]
	cmp edi, 10
	jb .L4d547
	or r8d, 32
	lea edi, [r8 - 97]
	cmp edi, 5
	ja .L4d65f
	add r8d, -87
	mov edi, r8d
.L4d547:
	shl eax, 20
	shl ecx, 16
	shl edx, 12
	shl esi, 8
	shl ebx, 4
	or ecx, eax
	or esi, edx
	or ebx, edi
	or esi, ecx
	or ebx, esi
	jmp .L4d67a
.L4d565:
	lea rsi, [rip + aRgb]
	mov edx, 3
	mov rdi, rbx
	call qword ptr [rip + strncasecmp_ptr]
	test eax, eax
	je .L4d5e5
	mov r13, qword ptr [rip + strncasecmp_ptr]
	xor r12d, r12d
	jmp .L4d5a1
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L4d590:
	add r12, 16
	cmp r12, 256
	je .L4d65f
.L4d5a1:
	lea rax, [rip + css_pointer_a36100]
	mov r15, qword ptr [r12 + rax]
	mov rdi, r15
	call qword ptr [rip + strlen_ptr]
	mov rdi, rbx
	mov rsi, r15
	mov rdx, rax
	mov r14, rax
	call r13
	test eax, eax
	jne .L4d590
	movzx edi, byte ptr [rbx + r14]
	call qword ptr [rip + isalpha_ptr]
	test eax, eax
	jne .L4d590
	lea rax, [rip + css_pointer_a36100]
	mov ebx, dword ptr [r12 + rax + 8]
	jmp .L4d657
.L4d5e5:
	mov rdi, rbx
	mov esi, 40
	call qword ptr [rip + strchr_ptr]
	mov ebx, 4294967295
	test rax, rax
	je .L4d657
	inc rax
	lea rsi, [rip + aDDD_0]
	lea rdx, [rbp - 52]
	lea rcx, [rbp - 48]
	lea r8, [rbp - 44]
	mov rdi, rax
	xor eax, eax
	call qword ptr [rip + sscanf_ptr]
	cmp eax, 3
	jne .L4d657
	mov eax, dword ptr [rbp - 44]
	cmp eax, 255
	jg .L4d657
	mov ecx, dword ptr [rbp - 48]
	cmp ecx, 255
	jg .L4d657
	mov edx, dword ptr [rbp - 52]
	cmp edx, 255
	jg .L4d657
	mov esi, ecx
	or esi, edx
	or esi, eax
	js .L4d657
	shl edx, 16
	shl ecx, 8
	or ecx, edx
	or ecx, eax
	mov ebx, ecx
.L4d657:
	cmp ebx, 16777215
	jbe .L4d67a
.L4d65f:
	xor eax, eax
	jmp .L4d6a9
.L4d663:
	imul eax, eax, 1114112
	imul ecx, ecx, 4352
	mov ebx, edx
	shl ebx, 4
	add ebx, edx
	or ecx, eax
	or ebx, ecx
.L4d67a:
	mov eax, ebx
	movzx edx, bl
	movzx ecx, bh
	or ebx, 16777216
	shr eax, 16
	imul edx, edx, 114
	imul ecx, ecx, 587
	imul eax, eax, 299
	add edx, eax
	xor eax, eax
	add edx, ecx
	cmp edx, 191000
	cmovb eax, ebx
.L4d6a9:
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
	int3
	int3
	int3
	int3
	int3
	int3
	.size css_parse_color, . - css_parse_color
.endif

// Parses a CSS color and drops ones too dark to read.
.ifndef FROM_C_css_parse_color_ba000
	.section .text.css_parse_color_ba000,"ax",@progbits
	.globl css_parse_color_ba000
	.type css_parse_color_ba000,@function
css_parse_color_ba000:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov rbx, rdi
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lba020:
	movzx eax, byte ptr [rbx]
	cmp eax, 32
	jne .Lba02d
	inc rbx
	jmp .Lba020
.Lba02d:
	cmp eax, 35
	jne .Lba125
	movsx ecx, byte ptr [rbx + 1]
	lea eax, [rcx - 48]
	cmp eax, 10
	jb .Lba056
	or ecx, 32
	lea eax, [rcx - 97]
	cmp eax, 5
	ja .Lba21f
	add ecx, -87
	mov eax, ecx
.Lba056:
	movsx edx, byte ptr [rbx + 2]
	lea ecx, [rdx - 48]
	cmp ecx, 10
	jb .Lba076
	or edx, 32
	lea ecx, [rdx - 97]
	cmp ecx, 5
	ja .Lba21f
	add edx, -87
	mov ecx, edx
.Lba076:
	movsx esi, byte ptr [rbx + 3]
	lea edx, [rsi - 48]
	cmp edx, 10
	jb .Lba096
	or esi, 32
	lea edx, [rsi - 97]
	cmp edx, 5
	ja .Lba21f
	add esi, -87
	mov edx, esi
.Lba096:
	movsx edi, byte ptr [rbx + 4]
	lea esi, [rdi - 48]
	cmp esi, 10
	jb .Lba0b6
	or edi, 32
	lea esi, [rdi - 97]
	cmp esi, 5
	ja .Lba223
	add edi, -87
	mov esi, edi
.Lba0b6:
	movsx edi, byte ptr [rbx + 5]
	lea r8d, [rdi - 48]
	mov r9d, r8d
	cmp r8d, 10
	jb .Lba0de
	or edi, 32
	lea r8d, [rdi - 97]
	cmp r8d, 5
	ja .Lba21f
	add edi, -87
	mov r9d, edi
.Lba0de:
	movsx r8d, byte ptr [rbx + 6]
	mov ebx, r9d
	lea edi, [r8 - 48]
	cmp edi, 10
	jb .Lba107
	or r8d, 32
	lea edi, [r8 - 97]
	cmp edi, 5
	ja .Lba21f
	add r8d, -87
	mov edi, r8d
.Lba107:
	shl eax, 20
	shl ecx, 16
	shl edx, 12
	shl esi, 8
	shl ebx, 4
	or ecx, eax
	or esi, edx
	or ebx, edi
	or esi, ecx
	or ebx, esi
	jmp .Lba23a
.Lba125:
	lea rsi, [rip + aRgb]
	mov edx, 3
	mov rdi, rbx
	call qword ptr [rip + strncasecmp_ptr]
	test eax, eax
	je .Lba1a5
	mov r13, qword ptr [rip + strncasecmp_ptr]
	xor r12d, r12d
	jmp .Lba161
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.Lba150:
	add r12, 16
	cmp r12, 256
	je .Lba21f
.Lba161:
	lea rax, [rip + css_pointer_a395d0]
	mov r15, qword ptr [r12 + rax]
	mov rdi, r15
	call qword ptr [rip + strlen_ptr]
	mov rdi, rbx
	mov rsi, r15
	mov rdx, rax
	mov r14, rax
	call r13
	test eax, eax
	jne .Lba150
	movzx edi, byte ptr [rbx + r14]
	call qword ptr [rip + isalpha_ptr]
	test eax, eax
	jne .Lba150
	lea rax, [rip + css_pointer_a395d0]
	mov ebx, dword ptr [r12 + rax + 8]
	jmp .Lba217
.Lba1a5:
	mov rdi, rbx
	mov esi, 40
	call qword ptr [rip + strchr_ptr]
	mov ebx, 4294967295
	test rax, rax
	je .Lba217
	inc rax
	lea rsi, [rip + aDDD_0]
	lea rdx, [rbp - 52]
	lea rcx, [rbp - 48]
	lea r8, [rbp - 44]
	mov rdi, rax
	xor eax, eax
	call qword ptr [rip + sscanf_ptr]
	cmp eax, 3
	jne .Lba217
	mov eax, dword ptr [rbp - 44]
	cmp eax, 255
	jg .Lba217
	mov ecx, dword ptr [rbp - 48]
	cmp ecx, 255
	jg .Lba217
	mov edx, dword ptr [rbp - 52]
	cmp edx, 255
	jg .Lba217
	mov esi, ecx
	or esi, edx
	or esi, eax
	js .Lba217
	shl edx, 16
	shl ecx, 8
	or ecx, edx
	or ecx, eax
	mov ebx, ecx
.Lba217:
	cmp ebx, 16777215
	jbe .Lba23a
.Lba21f:
	xor eax, eax
	jmp .Lba269
.Lba223:
	imul eax, eax, 1114112
	imul ecx, ecx, 4352
	mov ebx, edx
	shl ebx, 4
	add ebx, edx
	or ecx, eax
	or ebx, ecx
.Lba23a:
	mov eax, ebx
	movzx edx, bl
	movzx ecx, bh
	or ebx, 16777216
	shr eax, 16
	imul edx, edx, 114
	imul ecx, ecx, 587
	imul eax, eax, 299
	add edx, eax
	xor eax, eax
	add edx, ecx
	cmp edx, 191000
	cmovb eax, ebx
.Lba269:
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
	int3
	int3
	int3
	int3
	int3
	int3
	.size css_parse_color_ba000, . - css_parse_color_ba000
.endif
