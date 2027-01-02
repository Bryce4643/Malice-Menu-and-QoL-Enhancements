// The exact code of loader/json.c, function by function. Assembled, it is byte for byte what the original has.
	.include "loader/names.inc"
	.intel_syntax noprefix

// Reads a quoted JSON string with escapes.
.ifndef FROM_C_json_parse_string
	.section .text.json_parse_string,"ax",@progbits
	.globl json_parse_string
	.type json_parse_string,@function
json_parse_string:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov rax, qword ptr [rip + json_parse_cursor]
	mov r12, qword ptr [rip + json_parse_end]
	mov ebx, 4294967295
	cmp rax, r12
	jae .L38fe0
	cmp byte ptr [rax], 34
	jne .L38fe0
	inc rax
	mov qword ptr [rip + json_parse_cursor], rax
	cmp rax, r12
	jae .L38fe0
	mov r15, rdi
	mov r14, rdi
	jmp .L38df6
	.byte 0x66,0x90
.L38de0:
	mov byte ptr [r14], cl
.L38de3:
	inc r14
.L38de6:
	mov rax, qword ptr [rip + json_parse_cursor]
	cmp rax, r12
	jae .L38fe0
.L38df6:
	movzx ecx, byte ptr [rax]
	lea rdx, [rax + 1]
	mov qword ptr [rip + json_parse_cursor], rdx
	cmp cl, 34
	je .L38fd6
	cmp cl, 32
	jb .L38fe0
	cmp cl, 92
	jne .L38de0
	cmp rdx, r12
	jae .L38fe0
	lea rcx, [rax + 2]
	mov qword ptr [rip + json_parse_cursor], rcx
	movzx esi, byte ptr [rax + 1]
	lea eax, [rsi - 98]
	mov r13d, esi
	ror al
	cmp al, 9
	ja .L38e5a
	movzx eax, al
	mov ecx, 837
	mov r13d, esi
	bt ecx, eax
	jae .L38e5a
	lea rcx, [rip + json_data_b0722c]
	mov r13d, dword ptr [rcx + 4*rax]
.L38e5a:
	mov dword ptr [rbp - 44], r13d
	cmp esi, 117
	jne .L38ea0
	lea rdi, [rbp - 44]
	call json_parse_unicode_escape
	test eax, eax
	jne .L38fe0
	mov r13d, dword ptr [rbp - 44]
	mov eax, r13d
	and eax, 4294966272
	cmp eax, 55296
	je .L38ef6
	cmp eax, 56320
	jne .L38ebb
	jmp .L38fe0
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L38ea0:
	mov edx, 9
	lea rdi, [rip + aBfnrt]
	call qword ptr [rip + memchr_ptr]
	test rax, rax
	je .L38fe0
.L38ebb:
	cmp r13d, 127
	ja .L38ec9
	mov byte ptr [r14], r13b
	jmp .L38de3
.L38ec9:
	cmp r13d, 2047
	ja .L38f63
	shr r13d, 6
	or r13b, -64
	mov byte ptr [r14], r13b
	movzx eax, byte ptr [rbp - 44]
	and al, 63
	or al, -128
	mov byte ptr [r14 + 1], al
	add r14, 2
	jmp .L38de6
.L38ef6:
	mov rax, qword ptr [rip + json_parse_cursor]
	mov rcx, r12
	sub rcx, rax
	cmp rcx, 6
	jl .L38fe0
	cmp byte ptr [rax], 92
	jne .L38fe0
	cmp byte ptr [rax + 1], 117
	jne .L38fe0
	add rax, 2
	lea rdi, [rbp - 48]
	mov qword ptr [rip + json_parse_cursor], rax
	call json_parse_unicode_escape
	test eax, eax
	jne .L38fe0
	mov eax, dword ptr [rbp - 48]
	lea ecx, [rax - 57344]
	cmp ecx, 4294966272
	jb .L38fe0
	shl r13d, 10
	lea r13d, [r13 + rax - 56613888]
	mov dword ptr [rbp - 44], r13d
	jmp .L38f9a
.L38f63:
	cmp r13d, 65535
	ja .L38f9a
	shr r13d, 12
	or r13b, -32
	mov byte ptr [r14], r13b
	mov eax, dword ptr [rbp - 44]
	shr eax, 6
	and al, 63
	or al, -128
	mov byte ptr [r14 + 1], al
	movzx eax, byte ptr [rbp - 44]
	and al, 63
	or al, -128
	mov byte ptr [r14 + 2], al
	add r14, 3
	jmp .L38de6
.L38f9a:
	shr r13d, 18
	or r13b, -16
	mov byte ptr [r14], r13b
	mov eax, dword ptr [rbp - 44]
	shr eax, 12
	and al, 63
	or al, -128
	mov byte ptr [r14 + 1], al
	mov eax, dword ptr [rbp - 44]
	shr eax, 6
	and al, 63
	or al, -128
	mov byte ptr [r14 + 2], al
	movzx eax, byte ptr [rbp - 44]
	and al, 63
	or al, -128
	mov byte ptr [r14 + 3], al
	add r14, 4
	jmp .L38de6
.L38fd6:
	mov byte ptr [r14], 0
	sub r14d, r15d
	mov ebx, r14d
.L38fe0:
	mov eax, ebx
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
	int3
	int3
	int3
	.size json_parse_string, . - json_parse_string
.endif

// Reads the hex digits of a unicode escape.
.ifndef FROM_C_json_parse_unicode_escape
	.section .text.json_parse_unicode_escape,"ax",@progbits
	.globl json_parse_unicode_escape
	.type json_parse_unicode_escape,@function
json_parse_unicode_escape:
	mov dword ptr [rdi], 0
	mov eax, 4294967295
	mov rcx, qword ptr [rip + json_parse_cursor]
	mov rsi, qword ptr [rip + json_parse_end]
	cmp rcx, rsi
	jae .L3913d
	movzx r8d, byte ptr [rcx]
	lea edx, [r8 - 48]
	cmp edx, 10
	jb .L39077
	or r8d, 32
	lea edx, [r8 - 97]
	cmp edx, 5
	ja .L3913d
	add r8d, -87
	mov edx, r8d
.L39077:
	lea r8, [rcx + 1]
	mov dword ptr [rdi], edx
	mov qword ptr [rip + json_parse_cursor], r8
	cmp r8, rsi
	jae .L3913d
	movzx r8d, byte ptr [r8]
	lea r9d, [r8 - 48]
	cmp r9d, 10
	jb .L390b4
	or r8d, 32
	lea r9d, [r8 - 97]
	cmp r9d, 5
	ja .L3913d
	add r8d, -87
	mov r9d, r8d
.L390b4:
	shl edx, 4
	lea r8, [rcx + 2]
	or edx, r9d
	mov dword ptr [rdi], edx
	mov qword ptr [rip + json_parse_cursor], r8
	cmp r8, rsi
	jae .L3913d
	movzx r8d, byte ptr [r8]
	lea r9d, [r8 - 48]
	cmp r9d, 10
	jb .L390ef
	or r8d, 32
	lea r9d, [r8 - 97]
	cmp r9d, 5
	ja .L3913d
	add r8d, -87
	mov r9d, r8d
.L390ef:
	shl edx, 4
	lea r8, [rcx + 3]
	or edx, r9d
	mov dword ptr [rdi], edx
	mov qword ptr [rip + json_parse_cursor], r8
	cmp r8, rsi
	jae .L3913d
	movzx esi, byte ptr [r8]
	lea r8d, [rsi - 48]
	cmp r8d, 10
	jb .L39128
	or esi, 32
	lea r8d, [rsi - 97]
	cmp r8d, 5
	ja .L3913d
	add esi, -87
	mov r8d, esi
.L39128:
	shl edx, 4
	xor eax, eax
	add rcx, 4
	or edx, r8d
	mov dword ptr [rdi], edx
	mov qword ptr [rip + json_parse_cursor], rcx
.L3913d:
	ret
	int3
	int3
	.size json_parse_unicode_escape, . - json_parse_unicode_escape
.endif

// Parses a JSON object and collects its members, reporting line and column on errors.
.ifndef FROM_C_json_index_object
	.section .text.json_index_object,"ax",@progbits
	.globl json_index_object
	.type json_index_object,@function
json_index_object:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 72
	mov r15, r8
	mov r14, rdi
	lea r13, [rdi + rsi]
	mov dword ptr [rcx], 0
	mov qword ptr [rip + json_parse_cursor], rdi
	mov qword ptr [rip + json_parse_end], r13
	cmp rsi, 3
	jb .L428c1
	movzx eax, word ptr [r14]
	movzx edi, byte ptr [r14 + 2]
	xor eax, 48111
	xor edi, 191
	or di, ax
	mov rdi, r14
	je .L428f6
.L428c1:
	cmp rdi, r13
	jae .L42906
.L428c6:
	movabs rax, 4294977024
.L428d0:
	movzx r8d, byte ptr [rdi]
	cmp r8, 32
	ja .L42906
	bt rax, r8
	jae .L42906
	inc rdi
	mov qword ptr [rip + json_parse_cursor], rdi
	cmp rdi, r13
	jne .L428d0
	xor eax, eax
	jmp .L42bd2
.L428f6:
	lea rdi, [r14 + 3]
	mov qword ptr [rip + json_parse_cursor], rdi
	cmp rdi, r13
	jb .L428c6
.L42906:
	xor eax, eax
	cmp rdi, r13
	jae .L42bd2
	lea r8, [rdi + 1]
	mov qword ptr [rip + json_parse_cursor], r8
	cmp byte ptr [rdi], 123
	jne .L42b73
	movabs r12, 4294977024
	mov qword ptr [rbp - 80], rdx
	mov qword ptr [rbp - 48], rsi
	mov qword ptr [rbp - 56], r9
	cmp r8, r13
	jae .L42964
.L42940:
	movzx eax, byte ptr [r8]
	cmp rax, 32
	ja .L42964
	bt r12, rax
	jae .L42964
	inc r8
	mov qword ptr [rip + json_parse_cursor], r8
	cmp r8, r13
	jne .L42940
	mov r8, r13
	jmp .L42973
.L42964:
	cmp r8, r13
	jae .L42973
	cmp byte ptr [r8], 125
	je .L42b1c
.L42973:
	xor edx, edx
	mov rbx, r8
	mov qword ptr [rbp - 64], r15
	mov qword ptr [rbp - 88], rcx
	cmp rbx, r13
	jae .L429ae
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L42990:
	movzx eax, byte ptr [rbx]
	cmp rax, 32
	ja .L429ae
	bt r12, rax
	jae .L429ae
	inc rbx
	mov qword ptr [rip + json_parse_cursor], rbx
	cmp rbx, r13
	jne .L42990
.L429ae:
	mov edi, edx
	mov qword ptr [rbp - 72], rdx
	add rdi, r15
	mov qword ptr [rbp - 104], rdi
	call json_parse_string
	mov rdx, qword ptr [rip + json_parse_cursor]
	test eax, eax
	js .L42b63
	mov r8, rdx
	cmp rdx, r13
	jae .L429ff
	mov r8, rdx
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L429e0:
	movzx ecx, byte ptr [r8]
	cmp rcx, 32
	ja .L429ff
	bt r12, rcx
	jae .L429ff
	inc r8
	mov qword ptr [rip + json_parse_cursor], r8
	cmp r8, r13
	jne .L429e0
.L429ff:
	cmp r8, r13
	jae .L42b6b
	lea r15, [r8 + 1]
	mov qword ptr [rip + json_parse_cursor], r15
	cmp byte ptr [r8], 58
	jne .L42b68
	mov qword ptr [rbp - 112], rax
	mov qword ptr [rbp - 96], rdx
	cmp r15, r13
	jae .L42a4f
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L42a30:
	movzx eax, byte ptr [r15]
	cmp rax, 32
	ja .L42a4f
	bt r12, rax
	jae .L42a4f
	inc r15
	mov qword ptr [rip + json_parse_cursor], r15
	cmp r15, r13
	jne .L42a30
.L42a4f:
	call json_skip_value
	mov r8, qword ptr [rip + json_parse_cursor]
	test eax, eax
	jne .L42b6b
	mov rcx, qword ptr [rbp - 88]
	mov r9, qword ptr [rbp - 112]
	mov eax, dword ptr [rcx]
	cmp rax, 1023
	ja .L42ab0
	mov r11, qword ptr [rbp - 96]
	mov rdi, qword ptr [rbp - 80]
	mov r10, qword ptr [rbp - 104]
	mov esi, r8d
	lea rdx, [rax + 4*rax]
	sub esi, r15d
	sub r11d, ebx
	mov qword ptr [rdi + 8*rdx], r10
	mov qword ptr [rdi + 8*rdx + 8], rbx
	mov qword ptr [rdi + 8*rdx + 16], r15
	mov dword ptr [rdi + 8*rdx + 24], r9d
	mov dword ptr [rdi + 8*rdx + 28], r11d
	mov dword ptr [rdi + 8*rdx + 32], esi
	mov dword ptr [rdi + 8*rdx + 36], eax
	inc dword ptr [rcx]
.L42ab0:
	cmp r8, r13
	jae .L42ae1
	mov r15, qword ptr [rbp - 64]
	mov rdx, qword ptr [rbp - 72]
	nop dword ptr [rax]
.L42ac0:
	movzx eax, byte ptr [r8]
	cmp rax, 32
	ja .L42ae9
	bt r12, rax
	jae .L42ae9
	inc r8
	mov qword ptr [rip + json_parse_cursor], r8
	cmp r8, r13
	jne .L42ac0
	jmp .L42ae9
.L42ae1:
	mov r15, qword ptr [rbp - 64]
	mov rdx, qword ptr [rbp - 72]
.L42ae9:
	cmp r8, r13
	jae .L42b6b
	movzx eax, byte ptr [r8]
	cmp eax, 44
	jne .L42b17
	inc r8
	lea edx, [rdx + r9 + 1]
	mov qword ptr [rip + json_parse_cursor], r8
	mov rbx, r8
	cmp rbx, r13
	jb .L42990
	jmp .L429ae
.L42b17:
	cmp eax, 125
	jne .L42b6b
.L42b1c:
	inc r8
	xor eax, eax
	mov qword ptr [rip + json_parse_cursor], r8
	cmp r8, r13
	jae .L42b54
	nop dword ptr [rax]
.L42b30:
	movzx edx, byte ptr [r8]
	cmp rdx, 32
	ja .L42b54
	bt r12, rdx
	jae .L42b54
	inc r8
	mov qword ptr [rip + json_parse_cursor], r8
	cmp r8, r13
	jne .L42b30
	.byte 0xe9,0x7e,0x00,0x00,0x00
.L42b54:
	mov r9, qword ptr [rbp - 56]
	mov rsi, qword ptr [rbp - 48]
	cmp r8, r13
	jb .L42b73
	jmp .L42bd2
.L42b63:
	mov r8, rdx
	jmp .L42b6b
.L42b68:
	mov r8, r15
.L42b6b:
	mov r9, qword ptr [rbp - 56]
	mov rsi, qword ptr [rbp - 48]
.L42b73:
	mov rdi, qword ptr [rbp + 16]
	mov eax, 4294967210
	mov dword ptr [r9], 1
	mov dword ptr [rdi], 1
	test rsi, rsi
	je .L42bd2
	cmp r14, r8
	jae .L42bd2
	inc r14
	mov edx, 1
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L42ba0:
	cmp byte ptr [r14 - 1], 10
	jne .L42bc0
	inc dword ptr [r9]
	mov edx, 1
	jmp .L42bc2
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L42bc0:
	inc edx
.L42bc2:
	mov dword ptr [rdi], edx
	cmp r14, r8
	jae .L42bd2
	cmp r14, r13
	lea r14, [r14 + 1]
	jb .L42ba0
.L42bd2:
	add rsp, 72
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
	int3
	int3
	int3
	.size json_index_object, . - json_index_object
.endif

// Sort callback ordering members by key and then by position.
.ifndef FROM_C_compare_json_keys
	.section .text.compare_json_keys,"ax",@progbits
	.globl compare_json_keys
	.type compare_json_keys,@function
compare_json_keys:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov r14, rsi
	mov rbx, rdi
	mov rdi, qword ptr [rdi]
	mov rsi, qword ptr [rsi]
	call qword ptr [rip + strcmp_ptr]
	test eax, eax
	jne .L42c21
	mov ecx, dword ptr [r14 + 36]
	mov eax, 4294967295
	cmp dword ptr [rbx + 36], ecx
	ja .L42c21
	setb al
	movzx eax, al
.L42c21:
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
	.size compare_json_keys, . - compare_json_keys
.endif

// Skips over one JSON value of any kind.
.ifndef FROM_C_json_skip_value
	.section .text.json_skip_value,"ax",@progbits
	.globl json_skip_value
	.type json_skip_value,@function
json_skip_value:
.L42c30:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov rax, qword ptr [rip + json_parse_cursor]
	mov r14, qword ptr [rip + json_parse_end]
	mov ebx, 4294967295
	cmp rax, r14
	jae .L42f91
	movzx r15d, byte ptr [rax]
	cmp r15d, 34
	jne .L42c7a
	lea rdi, [rip + json_string_scratch]
	call json_parse_string
	mov ebx, eax
	sar ebx, 31
	jmp .L42f91
.L42c7a:
	mov ecx, r15d
	or ecx, 32
	cmp ecx, 123
	jne .L42e0b
	cmp r15d, 123
	movabs r13, 4294977024
	sete r12b
	inc rax
	shl r12b, 5
	mov qword ptr [rip + json_parse_cursor], rax
	cmp rax, r14
	jae .L42cce
	.byte 0x66,0x90
.L42cb0:
	movzx ecx, byte ptr [rax]
	cmp rcx, 32
	ja .L42cce
	bt r13, rcx
	jae .L42cce
	inc rax
	mov qword ptr [rip + json_parse_cursor], rax
	cmp rax, r14
	jne .L42cb0
.L42cce:
	or r12b, 93
	cmp rax, r14
	jae .L42ce0
	cmp byte ptr [rax], r12b
	je .L42eb1
.L42ce0:
	cmp r15d, 123
	jne .L42d70
	lea rdi, [rip + json_string_scratch]
	call json_parse_string
	test eax, eax
	js .L42f91
	mov rax, qword ptr [rip + json_parse_cursor]
	cmp rax, r14
	jae .L42d2e
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L42d10:
	movzx ecx, byte ptr [rax]
	cmp rcx, 32
	ja .L42d2e
	bt r13, rcx
	jae .L42d2e
	inc rax
	mov qword ptr [rip + json_parse_cursor], rax
	cmp rax, r14
	jne .L42d10
.L42d2e:
	cmp rax, r14
	jae .L42f91
	lea rcx, [rax + 1]
	mov qword ptr [rip + json_parse_cursor], rcx
	cmp byte ptr [rax], 58
	jne .L42f91
	cmp rcx, r14
	jae .L42d70
.L42d50:
	movzx eax, byte ptr [rcx]
	cmp rax, 32
	ja .L42d70
	bt r13, rax
	jae .L42d70
	inc rcx
	mov qword ptr [rip + json_parse_cursor], rcx
	cmp rcx, r14
	jne .L42d50
	.byte 0x66,0x90
.L42d70:
	call .L42c30
	test eax, eax
	jne .L42f91
	mov rax, qword ptr [rip + json_parse_cursor]
	cmp rax, r14
	jae .L42dae
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L42d90:
	movzx ecx, byte ptr [rax]
	cmp rcx, 32
	ja .L42dae
	bt r13, rcx
	jae .L42dae
	inc rax
	mov qword ptr [rip + json_parse_cursor], rax
	cmp rax, r14
	jne .L42d90
.L42dae:
	cmp rax, r14
	jae .L42f91
	movzx ecx, byte ptr [rax]
	cmp cl, 44
	jne .L42ea8
	inc rax
	mov qword ptr [rip + json_parse_cursor], rax
	cmp rax, r14
	jae .L42ce0
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L42de0:
	movzx ecx, byte ptr [rax]
	cmp rcx, 32
	ja .L42ce0
	bt r13, rcx
	jae .L42ce0
	inc rax
	mov qword ptr [rip + json_parse_cursor], rax
	cmp rax, r14
	jne .L42de0
	jmp .L42ce0
.L42e0b:
	mov rdx, r14
	sub rdx, rax
	cmp rdx, 4
	jb .L42e50
	cmp dword ptr [rax], 1702195828
	mov ecx, 4
	je .L42f0d
	cmp rdx, 4
	je .L42e44
	mov edx, 1936482662
	movzx esi, byte ptr [rax + 4]
	xor edx, dword ptr [rax]
	xor esi, 101
	or esi, edx
	je .L42f08
.L42e44:
	cmp dword ptr [rax], 1819047278
	je .L42f0d
.L42e50:
	mov rdi, rax
	cmp r15d, 45
	jne .L42e64
	lea rdi, [rax + 1]
	mov qword ptr [rip + json_parse_cursor], rdi
.L42e64:
	cmp rdi, r14
	jae .L42efc
	mov rsi, r14
	mov rcx, rdi
	sub rsi, rdi
	lea rdx, [rdi + rsi]
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L42e80:
	movzx r8d, byte ptr [rcx]
	lea r9d, [r8 - 48]
	cmp r9b, 9
	ja .L42ec0
	inc rcx
	dec rsi
	mov qword ptr [rip + json_parse_cursor], rcx
	cmp rcx, rdx
	jne .L42e80
	mov rcx, rdx
	jmp .L42f2c
.L42ea8:
	cmp cl, r12b
	jne .L42f91
.L42eb1:
	inc rax
	mov qword ptr [rip + json_parse_cursor], rax
	jmp .L42f8f
.L42ec0:
	cmp rcx, rdi
	je .L42efc
	cmp r8b, 46
	jne .L42f2c
	lea rax, [rcx + 1]
	cmp rax, r14
	jae .L42efc
	mov eax, 1
.L42ed9:
	movzx edi, byte ptr [rcx + rax]
	add dil, -48
	cmp dil, 9
	ja .L42f19
	lea rdi, [rcx + rax + 1]
	inc rax
	cmp rdi, r14
	jb .L42ed9
	mov rax, rsi
	mov rcx, rdx
	jmp .L42f1f
.L42efc:
	mov qword ptr [rip + json_parse_cursor], rax
	jmp .L42f91
.L42f08:
	mov ecx, 5
.L42f0d:
	add rax, rcx
	mov qword ptr [rip + json_parse_cursor], rax
	jmp .L42f8f
.L42f19:
	add rcx, rax
	mov rdx, rcx
.L42f1f:
	mov qword ptr [rip + json_parse_cursor], rdx
	cmp rax, 1
	je .L42f91
.L42f2c:
	cmp rcx, r14
	jae .L42f8f
	movzx eax, byte ptr [rcx]
	and al, -33
	cmp al, 69
	jne .L42f8f
	lea rax, [rcx + 1]
	mov qword ptr [rip + json_parse_cursor], rax
	cmp rax, r14
	jae .L42f65
	movzx edx, byte ptr [rax]
	cmp edx, 45
	je .L42f57
	cmp edx, 43
	jne .L42f65
.L42f57:
	add rcx, 2
	mov rax, rcx
	mov qword ptr [rip + json_parse_cursor], rcx
.L42f65:
	cmp rax, r14
	jae .L42f91
	mov rcx, rax
.L42f6d:
	movzx edx, byte ptr [rcx]
	add dl, -48
	cmp dl, 9
	ja .L42f8a
	inc rcx
	mov qword ptr [rip + json_parse_cursor], rcx
	cmp rcx, r14
	jne .L42f6d
	mov rcx, r14
.L42f8a:
	cmp rcx, rax
	je .L42f91
.L42f8f:
	xor ebx, ebx
.L42f91:
	mov eax, ebx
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
	int3
	int3
	.size json_skip_value, . - json_skip_value
.endif

// Reads a quoted JSON string with escapes.
.ifndef FROM_C_json_parse_string_a5950
	.section .text.json_parse_string_a5950,"ax",@progbits
	.globl json_parse_string_a5950
	.type json_parse_string_a5950,@function
json_parse_string_a5950:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov rax, qword ptr [rip + json_parse_cursor_v1003]
	mov r12, qword ptr [rip + json_parse_end_v1003]
	mov ebx, 4294967295
	cmp rax, r12
	jae .La5ba0
	cmp byte ptr [rax], 34
	jne .La5ba0
	inc rax
	mov qword ptr [rip + json_parse_cursor_v1003], rax
	cmp rax, r12
	jae .La5ba0
	mov r15, rdi
	mov r14, rdi
	jmp .La59b6
	.byte 0x66,0x90
.La59a0:
	mov byte ptr [r14], cl
.La59a3:
	inc r14
.La59a6:
	mov rax, qword ptr [rip + json_parse_cursor_v1003]
	cmp rax, r12
	jae .La5ba0
.La59b6:
	movzx ecx, byte ptr [rax]
	lea rdx, [rax + 1]
	mov qword ptr [rip + json_parse_cursor_v1003], rdx
	cmp cl, 34
	je .La5b96
	cmp cl, 32
	jb .La5ba0
	cmp cl, 92
	jne .La59a0
	cmp rdx, r12
	jae .La5ba0
	lea rcx, [rax + 2]
	mov qword ptr [rip + json_parse_cursor_v1003], rcx
	movzx esi, byte ptr [rax + 1]
	lea eax, [rsi - 98]
	mov r13d, esi
	ror al
	cmp al, 9
	ja .La5a1a
	movzx eax, al
	mov ecx, 837
	mov r13d, esi
	bt ecx, eax
	jae .La5a1a
	lea rcx, [rip + json_data_b4cecc]
	mov r13d, dword ptr [rcx + 4*rax]
.La5a1a:
	mov dword ptr [rbp - 44], r13d
	cmp esi, 117
	jne .La5a60
	lea rdi, [rbp - 44]
	call json_parse_unicode_escape_a5bf0
	test eax, eax
	jne .La5ba0
	mov r13d, dword ptr [rbp - 44]
	mov eax, r13d
	and eax, 4294966272
	cmp eax, 55296
	je .La5ab6
	cmp eax, 56320
	jne .La5a7b
	jmp .La5ba0
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.La5a60:
	mov edx, 9
	lea rdi, [rip + aBfnrt]
	call qword ptr [rip + memchr_ptr]
	test rax, rax
	je .La5ba0
.La5a7b:
	cmp r13d, 127
	ja .La5a89
	mov byte ptr [r14], r13b
	jmp .La59a3
.La5a89:
	cmp r13d, 2047
	ja .La5b23
	shr r13d, 6
	or r13b, -64
	mov byte ptr [r14], r13b
	movzx eax, byte ptr [rbp - 44]
	and al, 63
	or al, -128
	mov byte ptr [r14 + 1], al
	add r14, 2
	jmp .La59a6
.La5ab6:
	mov rax, qword ptr [rip + json_parse_cursor_v1003]
	mov rcx, r12
	sub rcx, rax
	cmp rcx, 6
	jl .La5ba0
	cmp byte ptr [rax], 92
	jne .La5ba0
	cmp byte ptr [rax + 1], 117
	jne .La5ba0
	add rax, 2
	lea rdi, [rbp - 48]
	mov qword ptr [rip + json_parse_cursor_v1003], rax
	call json_parse_unicode_escape_a5bf0
	test eax, eax
	jne .La5ba0
	mov eax, dword ptr [rbp - 48]
	lea ecx, [rax - 57344]
	cmp ecx, 4294966272
	jb .La5ba0
	shl r13d, 10
	lea r13d, [r13 + rax - 56613888]
	mov dword ptr [rbp - 44], r13d
	jmp .La5b5a
.La5b23:
	cmp r13d, 65535
	ja .La5b5a
	shr r13d, 12
	or r13b, -32
	mov byte ptr [r14], r13b
	mov eax, dword ptr [rbp - 44]
	shr eax, 6
	and al, 63
	or al, -128
	mov byte ptr [r14 + 1], al
	movzx eax, byte ptr [rbp - 44]
	and al, 63
	or al, -128
	mov byte ptr [r14 + 2], al
	add r14, 3
	jmp .La59a6
.La5b5a:
	shr r13d, 18
	or r13b, -16
	mov byte ptr [r14], r13b
	mov eax, dword ptr [rbp - 44]
	shr eax, 12
	and al, 63
	or al, -128
	mov byte ptr [r14 + 1], al
	mov eax, dword ptr [rbp - 44]
	shr eax, 6
	and al, 63
	or al, -128
	mov byte ptr [r14 + 2], al
	movzx eax, byte ptr [rbp - 44]
	and al, 63
	or al, -128
	mov byte ptr [r14 + 3], al
	add r14, 4
	jmp .La59a6
.La5b96:
	mov byte ptr [r14], 0
	sub r14d, r15d
	mov ebx, r14d
.La5ba0:
	mov eax, ebx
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
	int3
	int3
	int3
	.size json_parse_string_a5950, . - json_parse_string_a5950
.endif

// Reads the hex digits of a unicode escape.
.ifndef FROM_C_json_parse_unicode_escape_a5bf0
	.section .text.json_parse_unicode_escape_a5bf0,"ax",@progbits
	.globl json_parse_unicode_escape_a5bf0
	.type json_parse_unicode_escape_a5bf0,@function
json_parse_unicode_escape_a5bf0:
	mov dword ptr [rdi], 0
	mov eax, 4294967295
	mov rcx, qword ptr [rip + json_parse_cursor_v1003]
	mov rsi, qword ptr [rip + json_parse_end_v1003]
	cmp rcx, rsi
	jae .La5cfd
	movzx r8d, byte ptr [rcx]
	lea edx, [r8 - 48]
	cmp edx, 10
	jb .La5c37
	or r8d, 32
	lea edx, [r8 - 97]
	cmp edx, 5
	ja .La5cfd
	add r8d, -87
	mov edx, r8d
.La5c37:
	lea r8, [rcx + 1]
	mov dword ptr [rdi], edx
	mov qword ptr [rip + json_parse_cursor_v1003], r8
	cmp r8, rsi
	jae .La5cfd
	movzx r8d, byte ptr [r8]
	lea r9d, [r8 - 48]
	cmp r9d, 10
	jb .La5c74
	or r8d, 32
	lea r9d, [r8 - 97]
	cmp r9d, 5
	ja .La5cfd
	add r8d, -87
	mov r9d, r8d
.La5c74:
	shl edx, 4
	lea r8, [rcx + 2]
	or edx, r9d
	mov dword ptr [rdi], edx
	mov qword ptr [rip + json_parse_cursor_v1003], r8
	cmp r8, rsi
	jae .La5cfd
	movzx r8d, byte ptr [r8]
	lea r9d, [r8 - 48]
	cmp r9d, 10
	jb .La5caf
	or r8d, 32
	lea r9d, [r8 - 97]
	cmp r9d, 5
	ja .La5cfd
	add r8d, -87
	mov r9d, r8d
.La5caf:
	shl edx, 4
	lea r8, [rcx + 3]
	or edx, r9d
	mov dword ptr [rdi], edx
	mov qword ptr [rip + json_parse_cursor_v1003], r8
	cmp r8, rsi
	jae .La5cfd
	movzx esi, byte ptr [r8]
	lea r8d, [rsi - 48]
	cmp r8d, 10
	jb .La5ce8
	or esi, 32
	lea r8d, [rsi - 97]
	cmp r8d, 5
	ja .La5cfd
	add esi, -87
	mov r8d, esi
.La5ce8:
	shl edx, 4
	xor eax, eax
	add rcx, 4
	or edx, r8d
	mov dword ptr [rdi], edx
	mov qword ptr [rip + json_parse_cursor_v1003], rcx
.La5cfd:
	ret
	int3
	int3
	.size json_parse_unicode_escape_a5bf0, . - json_parse_unicode_escape_a5bf0
.endif

// Parses a JSON object and collects its members, reporting line and column on errors.
.ifndef FROM_C_json_index_object_af430
	.section .text.json_index_object_af430,"ax",@progbits
	.globl json_index_object_af430
	.type json_index_object_af430,@function
json_index_object_af430:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 72
	mov r15, r8
	mov r14, rdi
	lea r13, [rdi + rsi]
	mov dword ptr [rcx], 0
	mov qword ptr [rip + json_parse_cursor_v1003], rdi
	mov qword ptr [rip + json_parse_end_v1003], r13
	cmp rsi, 3
	jb .Laf481
	movzx eax, word ptr [r14]
	movzx edi, byte ptr [r14 + 2]
	xor eax, 48111
	xor edi, 191
	or di, ax
	mov rdi, r14
	je .Laf4b6
.Laf481:
	cmp rdi, r13
	jae .Laf4c6
.Laf486:
	movabs rax, 4294977024
.Laf490:
	movzx r8d, byte ptr [rdi]
	cmp r8, 32
	ja .Laf4c6
	bt rax, r8
	jae .Laf4c6
	inc rdi
	mov qword ptr [rip + json_parse_cursor_v1003], rdi
	cmp rdi, r13
	jne .Laf490
	xor eax, eax
	jmp .Laf792
.Laf4b6:
	lea rdi, [r14 + 3]
	mov qword ptr [rip + json_parse_cursor_v1003], rdi
	cmp rdi, r13
	jb .Laf486
.Laf4c6:
	xor eax, eax
	cmp rdi, r13
	jae .Laf792
	lea r8, [rdi + 1]
	mov qword ptr [rip + json_parse_cursor_v1003], r8
	cmp byte ptr [rdi], 123
	jne .Laf733
	movabs r12, 4294977024
	mov qword ptr [rbp - 80], rdx
	mov qword ptr [rbp - 48], rsi
	mov qword ptr [rbp - 56], r9
	cmp r8, r13
	jae .Laf524
.Laf500:
	movzx eax, byte ptr [r8]
	cmp rax, 32
	ja .Laf524
	bt r12, rax
	jae .Laf524
	inc r8
	mov qword ptr [rip + json_parse_cursor_v1003], r8
	cmp r8, r13
	jne .Laf500
	mov r8, r13
	jmp .Laf533
.Laf524:
	cmp r8, r13
	jae .Laf533
	cmp byte ptr [r8], 125
	je .Laf6dc
.Laf533:
	xor edx, edx
	mov rbx, r8
	mov qword ptr [rbp - 64], r15
	mov qword ptr [rbp - 88], rcx
	cmp rbx, r13
	jae .Laf56e
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Laf550:
	movzx eax, byte ptr [rbx]
	cmp rax, 32
	ja .Laf56e
	bt r12, rax
	jae .Laf56e
	inc rbx
	mov qword ptr [rip + json_parse_cursor_v1003], rbx
	cmp rbx, r13
	jne .Laf550
.Laf56e:
	mov edi, edx
	mov qword ptr [rbp - 72], rdx
	add rdi, r15
	mov qword ptr [rbp - 104], rdi
	call json_parse_string_a5950
	mov rdx, qword ptr [rip + json_parse_cursor_v1003]
	test eax, eax
	js .Laf723
	mov r8, rdx
	cmp rdx, r13
	jae .Laf5bf
	mov r8, rdx
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.Laf5a0:
	movzx ecx, byte ptr [r8]
	cmp rcx, 32
	ja .Laf5bf
	bt r12, rcx
	jae .Laf5bf
	inc r8
	mov qword ptr [rip + json_parse_cursor_v1003], r8
	cmp r8, r13
	jne .Laf5a0
.Laf5bf:
	cmp r8, r13
	jae .Laf72b
	lea r15, [r8 + 1]
	mov qword ptr [rip + json_parse_cursor_v1003], r15
	cmp byte ptr [r8], 58
	jne .Laf728
	mov qword ptr [rbp - 112], rax
	mov qword ptr [rbp - 96], rdx
	cmp r15, r13
	jae .Laf60f
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.Laf5f0:
	movzx eax, byte ptr [r15]
	cmp rax, 32
	ja .Laf60f
	bt r12, rax
	jae .Laf60f
	inc r15
	mov qword ptr [rip + json_parse_cursor_v1003], r15
	cmp r15, r13
	jne .Laf5f0
.Laf60f:
	call json_skip_value_af7f0
	mov r8, qword ptr [rip + json_parse_cursor_v1003]
	test eax, eax
	jne .Laf72b
	mov rcx, qword ptr [rbp - 88]
	mov r9, qword ptr [rbp - 112]
	mov eax, dword ptr [rcx]
	cmp rax, 1023
	ja .Laf670
	mov r11, qword ptr [rbp - 96]
	mov rdi, qword ptr [rbp - 80]
	mov r10, qword ptr [rbp - 104]
	mov esi, r8d
	lea rdx, [rax + 4*rax]
	sub esi, r15d
	sub r11d, ebx
	mov qword ptr [rdi + 8*rdx], r10
	mov qword ptr [rdi + 8*rdx + 8], rbx
	mov qword ptr [rdi + 8*rdx + 16], r15
	mov dword ptr [rdi + 8*rdx + 24], r9d
	mov dword ptr [rdi + 8*rdx + 28], r11d
	mov dword ptr [rdi + 8*rdx + 32], esi
	mov dword ptr [rdi + 8*rdx + 36], eax
	inc dword ptr [rcx]
.Laf670:
	cmp r8, r13
	jae .Laf6a1
	mov r15, qword ptr [rbp - 64]
	mov rdx, qword ptr [rbp - 72]
	nop dword ptr [rax]
.Laf680:
	movzx eax, byte ptr [r8]
	cmp rax, 32
	ja .Laf6a9
	bt r12, rax
	jae .Laf6a9
	inc r8
	mov qword ptr [rip + json_parse_cursor_v1003], r8
	cmp r8, r13
	jne .Laf680
	jmp .Laf6a9
.Laf6a1:
	mov r15, qword ptr [rbp - 64]
	mov rdx, qword ptr [rbp - 72]
.Laf6a9:
	cmp r8, r13
	jae .Laf72b
	movzx eax, byte ptr [r8]
	cmp eax, 44
	jne .Laf6d7
	inc r8
	lea edx, [rdx + r9 + 1]
	mov qword ptr [rip + json_parse_cursor_v1003], r8
	mov rbx, r8
	cmp rbx, r13
	jb .Laf550
	jmp .Laf56e
.Laf6d7:
	cmp eax, 125
	jne .Laf72b
.Laf6dc:
	inc r8
	xor eax, eax
	mov qword ptr [rip + json_parse_cursor_v1003], r8
	cmp r8, r13
	jae .Laf714
	nop dword ptr [rax]
.Laf6f0:
	movzx edx, byte ptr [r8]
	cmp rdx, 32
	ja .Laf714
	bt r12, rdx
	jae .Laf714
	inc r8
	mov qword ptr [rip + json_parse_cursor_v1003], r8
	cmp r8, r13
	jne .Laf6f0
	.byte 0xe9,0x7e,0x00,0x00,0x00
.Laf714:
	mov r9, qword ptr [rbp - 56]
	mov rsi, qword ptr [rbp - 48]
	cmp r8, r13
	jb .Laf733
	jmp .Laf792
.Laf723:
	mov r8, rdx
	jmp .Laf72b
.Laf728:
	mov r8, r15
.Laf72b:
	mov r9, qword ptr [rbp - 56]
	mov rsi, qword ptr [rbp - 48]
.Laf733:
	mov rdi, qword ptr [rbp + 16]
	mov eax, 4294967210
	mov dword ptr [r9], 1
	mov dword ptr [rdi], 1
	test rsi, rsi
	je .Laf792
	cmp r14, r8
	jae .Laf792
	inc r14
	mov edx, 1
	.byte 0x0f,0x1f,0x44,0x00,0x00
.Laf760:
	cmp byte ptr [r14 - 1], 10
	jne .Laf780
	inc dword ptr [r9]
	mov edx, 1
	jmp .Laf782
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Laf780:
	inc edx
.Laf782:
	mov dword ptr [rdi], edx
	cmp r14, r8
	jae .Laf792
	cmp r14, r13
	lea r14, [r14 + 1]
	jb .Laf760
.Laf792:
	add rsp, 72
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
	int3
	int3
	int3
	.size json_index_object_af430, . - json_index_object_af430
.endif

// Sort callback ordering members by key and then by position.
.ifndef FROM_C_compare_json_keys_af7b0
	.section .text.compare_json_keys_af7b0,"ax",@progbits
	.globl compare_json_keys_af7b0
	.type compare_json_keys_af7b0,@function
compare_json_keys_af7b0:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov r14, rsi
	mov rbx, rdi
	mov rdi, qword ptr [rdi]
	mov rsi, qword ptr [rsi]
	call qword ptr [rip + strcmp_ptr]
	test eax, eax
	jne .Laf7e1
	mov ecx, dword ptr [r14 + 36]
	mov eax, 4294967295
	cmp dword ptr [rbx + 36], ecx
	ja .Laf7e1
	setb al
	movzx eax, al
.Laf7e1:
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
	.size compare_json_keys_af7b0, . - compare_json_keys_af7b0
.endif

// Skips over one JSON value of any kind.
.ifndef FROM_C_json_skip_value_af7f0
	.section .text.json_skip_value_af7f0,"ax",@progbits
	.globl json_skip_value_af7f0
	.type json_skip_value_af7f0,@function
json_skip_value_af7f0:
.Laf7f0:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov rax, qword ptr [rip + json_parse_cursor_v1003]
	mov r14, qword ptr [rip + json_parse_end_v1003]
	mov ebx, 4294967295
	cmp rax, r14
	jae .Lafb51
	movzx r15d, byte ptr [rax]
	cmp r15d, 34
	jne .Laf83a
	lea rdi, [rip + json_string_scratch_v1003]
	call json_parse_string_a5950
	mov ebx, eax
	sar ebx, 31
	jmp .Lafb51
.Laf83a:
	mov ecx, r15d
	or ecx, 32
	cmp ecx, 123
	jne .Laf9cb
	cmp r15d, 123
	movabs r13, 4294977024
	sete r12b
	inc rax
	shl r12b, 5
	mov qword ptr [rip + json_parse_cursor_v1003], rax
	cmp rax, r14
	jae .Laf88e
	.byte 0x66,0x90
.Laf870:
	movzx ecx, byte ptr [rax]
	cmp rcx, 32
	ja .Laf88e
	bt r13, rcx
	jae .Laf88e
	inc rax
	mov qword ptr [rip + json_parse_cursor_v1003], rax
	cmp rax, r14
	jne .Laf870
.Laf88e:
	or r12b, 93
	cmp rax, r14
	jae .Laf8a0
	cmp byte ptr [rax], r12b
	je .Lafa71
.Laf8a0:
	cmp r15d, 123
	jne .Laf930
	lea rdi, [rip + json_string_scratch_v1003]
	call json_parse_string_a5950
	test eax, eax
	js .Lafb51
	mov rax, qword ptr [rip + json_parse_cursor_v1003]
	cmp rax, r14
	jae .Laf8ee
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.Laf8d0:
	movzx ecx, byte ptr [rax]
	cmp rcx, 32
	ja .Laf8ee
	bt r13, rcx
	jae .Laf8ee
	inc rax
	mov qword ptr [rip + json_parse_cursor_v1003], rax
	cmp rax, r14
	jne .Laf8d0
.Laf8ee:
	cmp rax, r14
	jae .Lafb51
	lea rcx, [rax + 1]
	mov qword ptr [rip + json_parse_cursor_v1003], rcx
	cmp byte ptr [rax], 58
	jne .Lafb51
	cmp rcx, r14
	jae .Laf930
.Laf910:
	movzx eax, byte ptr [rcx]
	cmp rax, 32
	ja .Laf930
	bt r13, rax
	jae .Laf930
	inc rcx
	mov qword ptr [rip + json_parse_cursor_v1003], rcx
	cmp rcx, r14
	jne .Laf910
	.byte 0x66,0x90
.Laf930:
	call .Laf7f0
	test eax, eax
	jne .Lafb51
	mov rax, qword ptr [rip + json_parse_cursor_v1003]
	cmp rax, r14
	jae .Laf96e
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.Laf950:
	movzx ecx, byte ptr [rax]
	cmp rcx, 32
	ja .Laf96e
	bt r13, rcx
	jae .Laf96e
	inc rax
	mov qword ptr [rip + json_parse_cursor_v1003], rax
	cmp rax, r14
	jne .Laf950
.Laf96e:
	cmp rax, r14
	jae .Lafb51
	movzx ecx, byte ptr [rax]
	cmp cl, 44
	jne .Lafa68
	inc rax
	mov qword ptr [rip + json_parse_cursor_v1003], rax
	cmp rax, r14
	jae .Laf8a0
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Laf9a0:
	movzx ecx, byte ptr [rax]
	cmp rcx, 32
	ja .Laf8a0
	bt r13, rcx
	jae .Laf8a0
	inc rax
	mov qword ptr [rip + json_parse_cursor_v1003], rax
	cmp rax, r14
	jne .Laf9a0
	jmp .Laf8a0
.Laf9cb:
	mov rdx, r14
	sub rdx, rax
	cmp rdx, 4
	jb .Lafa10
	cmp dword ptr [rax], 1702195828
	mov ecx, 4
	je .Lafacd
	cmp rdx, 4
	je .Lafa04
	mov edx, 1936482662
	movzx esi, byte ptr [rax + 4]
	xor edx, dword ptr [rax]
	xor esi, 101
	or esi, edx
	je .Lafac8
.Lafa04:
	cmp dword ptr [rax], 1819047278
	je .Lafacd
.Lafa10:
	mov rdi, rax
	cmp r15d, 45
	jne .Lafa24
	lea rdi, [rax + 1]
	mov qword ptr [rip + json_parse_cursor_v1003], rdi
.Lafa24:
	cmp rdi, r14
	jae .Lafabc
	mov rsi, r14
	mov rcx, rdi
	sub rsi, rdi
	lea rdx, [rdi + rsi]
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.Lafa40:
	movzx r8d, byte ptr [rcx]
	lea r9d, [r8 - 48]
	cmp r9b, 9
	ja .Lafa80
	inc rcx
	dec rsi
	mov qword ptr [rip + json_parse_cursor_v1003], rcx
	cmp rcx, rdx
	jne .Lafa40
	mov rcx, rdx
	jmp .Lafaec
.Lafa68:
	cmp cl, r12b
	jne .Lafb51
.Lafa71:
	inc rax
	mov qword ptr [rip + json_parse_cursor_v1003], rax
	jmp .Lafb4f
.Lafa80:
	cmp rcx, rdi
	je .Lafabc
	cmp r8b, 46
	jne .Lafaec
	lea rax, [rcx + 1]
	cmp rax, r14
	jae .Lafabc
	mov eax, 1
.Lafa99:
	movzx edi, byte ptr [rcx + rax]
	add dil, -48
	cmp dil, 9
	ja .Lafad9
	lea rdi, [rcx + rax + 1]
	inc rax
	cmp rdi, r14
	jb .Lafa99
	mov rax, rsi
	mov rcx, rdx
	jmp .Lafadf
.Lafabc:
	mov qword ptr [rip + json_parse_cursor_v1003], rax
	jmp .Lafb51
.Lafac8:
	mov ecx, 5
.Lafacd:
	add rax, rcx
	mov qword ptr [rip + json_parse_cursor_v1003], rax
	jmp .Lafb4f
.Lafad9:
	add rcx, rax
	mov rdx, rcx
.Lafadf:
	mov qword ptr [rip + json_parse_cursor_v1003], rdx
	cmp rax, 1
	je .Lafb51
.Lafaec:
	cmp rcx, r14
	jae .Lafb4f
	movzx eax, byte ptr [rcx]
	and al, -33
	cmp al, 69
	jne .Lafb4f
	lea rax, [rcx + 1]
	mov qword ptr [rip + json_parse_cursor_v1003], rax
	cmp rax, r14
	jae .Lafb25
	movzx edx, byte ptr [rax]
	cmp edx, 45
	je .Lafb17
	cmp edx, 43
	jne .Lafb25
.Lafb17:
	add rcx, 2
	mov rax, rcx
	mov qword ptr [rip + json_parse_cursor_v1003], rcx
.Lafb25:
	cmp rax, r14
	jae .Lafb51
	mov rcx, rax
.Lafb2d:
	movzx edx, byte ptr [rcx]
	add dl, -48
	cmp dl, 9
	ja .Lafb4a
	inc rcx
	mov qword ptr [rip + json_parse_cursor_v1003], rcx
	cmp rcx, r14
	jne .Lafb2d
	mov rcx, r14
.Lafb4a:
	cmp rcx, rax
	je .Lafb51
.Lafb4f:
	xor ebx, ebx
.Lafb51:
	mov eax, ebx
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
	int3
	int3
	.size json_skip_value_af7f0, . - json_skip_value_af7f0
.endif

// Checks that a text is a well formed brace enclosed list of quoted keys and values.
.ifndef FROM_C_is_flat_json_object
	.section .text.is_flat_json_object,"ax",@progbits
	.globl is_flat_json_object
	.type is_flat_json_object,@function
is_flat_json_object:
	xor eax, eax
	mov dword ptr [rdx], 0
	cmp rdi, rsi
	jae .Le4adb
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	cmp byte ptr [rdi], 123
	mov rbx, rdi
	jne .Le4acd
	mov r8, qword ptr [rip + memchr_ptr]
	inc rbx
	xor r14d, r14d
	lea r13, [rip + json_pointer_a3a4b0]
	mov qword ptr [rbp - 64], rdx
	mov qword ptr [rbp - 56], rsi
.Le49ea:
	cmp rbx, rsi
	jae .Le4adc
	movzx ecx, byte ptr [rbx]
	cmp cl, 125
	je .Le4adc
	xor eax, eax
	cmp cl, 34
	jne .Le4acd
	inc rbx
	mov rdx, rsi
	mov esi, 34
	sub rdx, rbx
	mov rdi, rbx
	call r8
	test rax, rax
	je .Le4acb
	mov r15, rax
	mov dword ptr [rbp - 44], r14d
	mov r14d, 8
	mov qword ptr [rbp - 72], rax
	sub r15, rbx
	jmp .Le4a4d
	nop dword ptr [rax]
.Le4a40:
	add r14, 16
	cmp r14, 312
	je .Le4acb
.Le4a4d:
	mov r12, qword ptr [r14 + r13 - 8]
	mov rdi, r12
	call qword ptr [rip + strlen_ptr]
	cmp r15, rax
	jne .Le4a40
	mov rdi, rbx
	mov rsi, r12
	mov rdx, r15
	call qword ptr [rip + memcmp_ptr]
	test eax, eax
	jne .Le4a40
	mov ecx, dword ptr [r14 + r13]
	mov r14d, dword ptr [rbp - 44]
	mov eax, 0
	test r14d, ecx
	jne .Le4acd
	mov rdi, qword ptr [rbp - 72]
	mov rdx, qword ptr [rbp - 64]
	mov rsi, qword ptr [rbp - 56]
	or r14d, ecx
	lea rbx, [rdi + 1]
	mov dword ptr [rdx], r14d
	cmp rbx, rsi
	jae .Le4acd
	movzx ecx, byte ptr [rbx]
	cmp cl, 125
	je .Le4adc
	cmp cl, 44
	jne .Le4acd
	add rdi, 2
	cmp rdi, rsi
	jae .Le4acd
	cmp byte ptr [rdi], 125
	mov r8, qword ptr [rip + memchr_ptr]
	mov rbx, rdi
	jne .Le49ea
	jmp .Le4acd
.Le4acb:
	xor eax, eax
.Le4acd:
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
.Le4adb:
	ret
.Le4adc:
	xor eax, eax
	cmp rbx, rsi
	jae .Le4acd
	xor eax, eax
	cmp byte ptr [rbx], 125
	sete al
	jmp .Le4acd
	int3
	int3
	int3
	.size is_flat_json_object, . - is_flat_json_object
.endif

// Walks an info.json text and picks out wanted string fields.
.ifndef FROM_C_parse_song_info_json
	.section .text.parse_song_info_json,"ax",@progbits
	.globl parse_song_info_json
	.type parse_song_info_json,@function
parse_song_info_json:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 152
	mov qword ptr [rbp - 56], rcx
	test rsi, rsi
	je .Lf36c9
	mov r15, rsi
	mov r14, rdx
	mov rax, rdi
	xor r13d, r13d
	lea r12, [rbp - 48]
	movabs rbx, 4294977024
	add r15, rdi
	jmp .Lf356c
.Lf3560:
	dec r13d
.Lf3563:
	cmp rax, r15
	jae .Lf36c9
.Lf356c:
	movzx ecx, byte ptr [rax]
	inc rax
	mov edx, ecx
	and edx, -33
	cmp edx, 93
	je .Lf3560
	cmp edx, 91
	jne .Lf3590
	inc r13d
	jmp .Lf3563
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lf3590:
	cmp cl, 34
	jne .Lf3563
	mov ecx, 8
	mov rdi, rax
	mov rsi, r15
	mov rdx, r12
	vzeroupper
	call read_json_string
	test rax, rax
	je .Lf36c9
	cmp rax, r15
	jae .Lf3563
	mov rdi, rax
	.byte 0x0f,0x1f,0x40,0x00
.Lf35c0:
	movzx ecx, byte ptr [rdi]
	cmp rcx, 32
	ja .Lf35d9
	bt rbx, rcx
	jae .Lf35d9
	inc rdi
	cmp rdi, r15
	jb .Lf35c0
	jmp .Lf3563
.Lf35d9:
	cmp r13d, 1
	jne .Lf3563
	mov r13d, 1
	cmp cl, 58
	jne .Lf3563
	movzx esi, word ptr [rbp - 44]
	mov ecx, dword ptr [rbp - 48]
	mov edx, 1819568500
	xor ecx, edx
	xor esi, 101
	or esi, ecx
	je .Lf3622
	mov ecx, dword ptr [rbp - 48]
	mov r8d, dword ptr [rbp - 45]
	mov edx, 1769239137
	mov esi, 7631721
	xor ecx, edx
	xor r8d, esi
	or r8d, ecx
	jne .Lf3563
.Lf3622:
	lea rcx, [rdi + 1]
	cmp rcx, r15
	jae .Lf3563
	nop
.Lf3630:
	mov rdx, rcx
	movzx ecx, byte ptr [rcx]
	cmp rcx, 34
	ja .Lf3563
	bt rbx, rcx
	jae .Lf3657
	lea rcx, [rdx + 1]
	mov rdi, rdx
	cmp rcx, r15
	jb .Lf3630
	jmp .Lf3563
.Lf3657:
	cmp rcx, 34
	jne .Lf3563
	add rdi, 2
	mov ecx, 128
	mov rsi, r15
	lea rdx, [rbp - 192]
	call read_json_string
	test rax, rax
	je .Lf36c9
	cmp byte ptr [rbp - 192], 0
	je .Lf3563
	vmovups ymm0, ymmword ptr [rbp - 192]
	vmovups ymm1, ymmword ptr [rbp - 160]
	vmovups ymm2, ymmword ptr [rbp - 128]
	vmovups ymm3, ymmword ptr [rbp - 96]
	cmp byte ptr [rbp - 48], 116
	mov rcx, qword ptr [rbp - 56]
	cmove rcx, r14
	vmovups ymmword ptr [rcx + 96], ymm3
	vmovups ymmword ptr [rcx + 64], ymm2
	vmovups ymmword ptr [rcx + 32], ymm1
	vmovups ymmword ptr [rcx], ymm0
	jmp .Lf3563
.Lf36c9:
	add rsp, 152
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
	.size parse_song_info_json, . - parse_song_info_json
.endif

// Reads a quoted JSON string with escapes into a buffer.
.ifndef FROM_C_read_json_string
	.section .text.read_json_string,"ax",@progbits
	.globl read_json_string
	.type read_json_string,@function
read_json_string:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	xor eax, eax
	cmp rdi, rsi
	jae .Lf3b0e
	mov r14, rdi
	mov rbx, rdx
	mov r12, rsi
	lea r11, [rip + jpt_F3770]
	xor r13d, r13d
	xor edi, edi
	mov qword ptr [rbp - 56], rsi
	jmp .Lf3732
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lf3720:
	mov r15, rdi
.Lf3723:
	mov r13d, esi
	mov rdi, r15
	cmp r14, r12
	jae .Lf3b0e
.Lf3732:
	movzx r15d, byte ptr [r14]
	cmp r15d, 34
	je .Lf3ab6
	lea rsi, [r14 + 1]
	cmp r15d, 92
	jne .Lf37a0
	cmp rsi, r12
	jae .Lf3b0e
	movzx r15d, byte ptr [r14 + 1]
	lea edx, [r15 - 34]
	cmp edx, 83
	ja .Lf3b0e
	movsxd rdx, dword ptr [r11 + 4*rdx]
	lea rsi, [r14 + 2]
	add rdx, r11
	jmp rdx
	mov rdx, r12
	sub rdx, rsi
	cmp rdx, 4
	jl .Lf3b0e
	movsx edx, byte ptr [rsi]
	lea esi, [rdx - 48]
	cmp sil, 9
	ja .Lf38c3
	add edx, -48
	jmp .Lf38d5
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.Lf37a0:
	test r15b, r15b
	js .Lf37bf
.Lf37a5:
	cmp r15d, 32
	setb dl
	cmp r15d, 127
	sete r8b
	or r8b, dl
	je .Lf3820
	mov r15d, 32
.Lf37bf:
	mov edx, 1
	mov byte ptr [rbp - 44], r15b
.Lf37c8:
	mov r14, rsi
	mov esi, 1
	test r13d, r13d
	jne .Lf3720
	lea r15, [rdx + rdi]
	cmp r15, rcx
	jae .Lf3720
	add rdi, rbx
	lea rsi, [rbp - 44]
	mov r12, rbx
	mov r13, rcx
	mov rbx, r11
	call qword ptr [rip + memcpy_ptr]
	mov r11, rbx
	mov rbx, r12
	mov r12, qword ptr [rbp - 56]
	mov rcx, r13
	xor eax, eax
	xor esi, esi
	jmp .Lf3723
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lf3820:
	cmp r15d, 128
	jb .Lf37bf
	cmp r15d, 65536
	mov edx, 4
	mov r9d, 18
	mov r10d, 12
	mov r14d, 6
	sbb rdx, 0
	cmp r15d, 65536
	setae r8b
	cmovb r9d, r10d
	mov r10d, 192
	shl r8b, 4
	or r8b, -32
	cmp r15d, 2048
	movzx r8d, r8b
	cmovb r9d, r14d
	cmovb r8d, r10d
	mov r10d, 2
	shrx r9d, r15d, r9d
	cmovb rdx, r10
	or r9d, r8d
	lea r8d, [rdx + 2*rdx]
	mov byte ptr [rbp - 44], r9b
	mov r9d, 1
	lea r8d, [r8 + r8 - 12]
.Lf38a0:
	shrx r10d, r15d, r8d
	add r8d, -6
	and r10b, 63
	or r10b, -128
	mov byte ptr [rbp + r9 - 44], r10b
	inc r9
	cmp rdx, r9
	jne .Lf38a0
	jmp .Lf37c8
.Lf38c3:
	or edx, 32
	lea esi, [rdx - 97]
	cmp esi, 5
	ja .Lf3b0e
	add edx, -87
.Lf38d5:
	movsx r15d, byte ptr [r14 + 3]
	lea esi, [r15 - 48]
	cmp sil, 10
	jae .Lf38ea
	add r15d, -48
	jmp .Lf38ff
.Lf38ea:
	or r15d, 32
	lea esi, [r15 - 97]
	cmp esi, 6
	jae .Lf3b0e
	add r15d, -87
.Lf38ff:
	movsx esi, byte ptr [r14 + 4]
	lea r8d, [rsi - 48]
	cmp r8b, 10
	jae .Lf3913
	add esi, -48
	jmp .Lf3927
.Lf3913:
	or esi, 32
	lea r8d, [rsi - 97]
	cmp r8d, 6
	jae .Lf3b0e
	add esi, -87
.Lf3927:
	movsx r8d, byte ptr [r14 + 5]
	lea r9d, [r8 - 48]
	cmp r9b, 10
	jae .Lf393c
	add r8d, -48
	jmp .Lf3952
.Lf393c:
	or r8d, 32
	lea r9d, [r8 - 97]
	cmp r9d, 6
	jae .Lf3b0e
	add r8d, -87
.Lf3952:
	shl r15d, 4
	shl edx, 8
	add r15d, esi
	lea rsi, [r14 + 6]
	add r15d, edx
	shl r15d, 4
	add r15d, r8d
	mov edx, r15d
	and edx, 4294966272
	cmp edx, 55296
	jne .Lf39a3
	mov rdx, r12
	sub rdx, rsi
	cmp rdx, 6
	jl .Lf39a3
	cmp byte ptr [rsi], 92
	jne .Lf39a3
	cmp byte ptr [r14 + 7], 117
	jne .Lf39a3
	lea rdx, [r14 + 8]
	mov r8, r12
	sub r8, rdx
	cmp r8, 4
	jge .Lf39c1
.Lf39a3:
	mov edx, r15d
	mov r8d, 63
	and edx, 4294965248
	cmp edx, 55296
	cmove r15d, r8d
	jmp .Lf37a5
.Lf39c1:
	movsx edx, byte ptr [rdx]
	lea r8d, [rdx - 48]
	cmp r8b, 9
	ja .Lf39d3
	add edx, -48
	jmp .Lf39e3
.Lf39d3:
	or edx, 32
	lea r8d, [rdx - 97]
	cmp r8d, 5
	ja .Lf39a3
	add edx, -87
.Lf39e3:
	movsx r8d, byte ptr [r14 + 9]
	lea r9d, [r8 - 48]
	cmp r9b, 10
	jae .Lf39f8
	add r8d, -48
	jmp .Lf3a0a
.Lf39f8:
	or r8d, 32
	lea r9d, [r8 - 97]
	cmp r9d, 6
	jae .Lf39a3
	add r8d, -87
.Lf3a0a:
	movsx r9d, byte ptr [r14 + 10]
	lea r10d, [r9 - 48]
	cmp r10b, 10
	jae .Lf3a1f
	add r9d, -48
	jmp .Lf3a35
.Lf3a1f:
	or r9d, 32
	lea r10d, [r9 - 97]
	cmp r10d, 6
	jae .Lf39a3
	add r9d, -87
.Lf3a35:
	movsx r10d, byte ptr [r14 + 11]
	lea r11d, [r10 - 48]
	cmp r11b, 10
	jae .Lf3a53
	add r10d, -48
	xor eax, eax
	lea r11, [rip + jpt_F3770]
	jmp .Lf3a75
.Lf3a53:
	or r10d, 32
	mov eax, 0
	lea r11d, [r10 - 97]
	cmp r11d, 6
	lea r11, [rip + jpt_F3770]
	jae .Lf39a3
	add r10d, -87
.Lf3a75:
	shl r8d, 4
	shl edx, 8
	add r8d, r9d
	add r8d, edx
	shl r8d, 4
	add r8d, r10d
	mov edx, r8d
	and edx, 4294966272
	cmp edx, 56320
	jne .Lf39a3
	shl r15d, 10
	add r14, 12
	lea r15d, [r15 + r8 - 56613888]
	mov rsi, r14
	jmp .Lf37a5
.Lf3ab6:
	test rdi, rdi
	je .Lf3ad4
	lea rdx, [rdi - 1]
	nop
.Lf3ac0:
	mov rax, rdx
	sub rdx, 1
	jb .Lf3ad8
	movzx ecx, byte ptr [rbx + rax]
	cmp cl, -64
	jl .Lf3ac0
	jmp .Lf3adb
.Lf3ad4:
	xor edi, edi
	jmp .Lf3b04
.Lf3ad8:
	movzx ecx, byte ptr [rbx]
.Lf3adb:
	mov edx, 1
	test cl, cl
	jns .Lf3afa
	mov edx, 4
	cmp cl, -17
	ja .Lf3afa
	cmp cl, -32
	mov edx, 2
	sbb rdx, -1
.Lf3afa:
	add rdx, rax
	cmp rdx, rdi
	cmova rdi, rax
.Lf3b04:
	inc r14
	mov byte ptr [rbx + rdi], 0
	mov rax, r14
.Lf3b0e:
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
	.size read_json_string, . - read_json_string
.endif
