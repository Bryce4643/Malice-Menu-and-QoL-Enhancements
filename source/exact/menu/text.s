// The exact code of menu/text.c, function by function. Assembled, it is byte for byte what the original has.
	.include "menu/names.inc"
	.intel_syntax noprefix

// Formats text into a buffer with variable arguments.
.ifndef FROM_C_format_string
	.section .text.format_string,"ax",@progbits
	.globl format_string
	.type format_string,@function
format_string:
	push rbp
	mov rbp, rsp
	sub rsp, 208
	lea r10, [rbp - 208]
	mov qword ptr [r10 + 24], rcx
	mov qword ptr [r10 + 32], r8
	mov qword ptr [r10 + 40], r9
	test al, al
	je .Ldfb13
	vmovaps xmmword ptr [rbp - 160], xmm0
	vmovaps xmmword ptr [rbp - 144], xmm1
	vmovaps xmmword ptr [rbp - 128], xmm2
	vmovaps xmmword ptr [rbp - 112], xmm3
	vmovaps xmmword ptr [rbp - 96], xmm4
	vmovaps xmmword ptr [rbp - 80], xmm5
	vmovaps xmmword ptr [rbp - 64], xmm6
	vmovaps xmmword ptr [rbp - 48], xmm7
.Ldfb13:
	lea rcx, [rbp - 32]
	lea rax, [rbp + 16]
	movabs r8, 206158430232
	mov qword ptr [rcx + 16], r10
	mov qword ptr [rcx + 8], rax
	mov qword ptr [rcx], r8
	call format_string_args
	add rsp, 208
	pop rbp
	ret
	.size format_string, . - format_string
.endif

// Small printf formatter into a bounded buffer.
.ifndef FROM_C_format_string_args
	.section .text.format_string_args,"ax",@progbits
	.globl format_string_args
	.type format_string_args,@function
format_string_args:
	push rbp
	push r15
	push r14
	push r13
	push r12
	push rbx
	mov r8, rdx
	mov r10d, 1212417
	lea r11, [rip + data_25feb6]
	movabs r14, 22
	lea r15, [rip + a0123456789abcd_0]
.Ldfb69:
	mov al, byte ptr [r8]
	test al, al
	je .Ldfd00
	cmp rdi, rsi
	jae .Ldfd00
	lea rdx, [r8 + 1]
	cmp al, 37
	jne .Ldfbc0
	movzx ebp, byte ptr [rdx]
	mov eax, ebp
	add eax, -100
	cmp eax, 20
	ja .Ldfc2b
	bt r10d, eax
	jae .Ldfc2b
	add r8, 2
	cmp bpl, 115
	jne .Ldfbca
	mov edx, dword ptr [rcx]
	cmp rdx, 40
	ja .Ldfbe5
	mov rax, rdx
	add rax, qword ptr [rcx + 16]
	add edx, 8
	mov dword ptr [rcx], edx
	jmp .Ldfbf1
.Ldfbc0:
	mov byte ptr [rdi], al
	inc rdi
	mov r8, rdx
	jmp .Ldfb69
.Ldfbca:
	mov eax, dword ptr [rcx]
	cmp bpl, 120
	jne .Ldfc18
	cmp eax, 40
	ja .Ldfc44
	mov rdx, qword ptr [rcx + 16]
	add rdx, rax
	add eax, 8
	mov dword ptr [rcx], eax
	jmp .Ldfc50
.Ldfbe5:
	mov rax, qword ptr [rcx + 8]
	lea rdx, [rax + 8]
	mov qword ptr [rcx + 8], rdx
.Ldfbf1:
	mov rax, qword ptr [rax]
	test rax, rax
	cmove rax, r11
.Ldfbfb:
	mov dl, byte ptr [rax]
	test dl, dl
	je .Ldfb69
	cmp rdi, rsi
	jae .Ldfb69
	mov byte ptr [rdi], dl
	inc rax
	inc rdi
	jmp .Ldfbfb
.Ldfc18:
	cmp eax, 40
	ja .Ldfc5f
	mov rdx, rax
	add rdx, qword ptr [rcx + 16]
	add eax, 8
	mov dword ptr [rcx], eax
	jmp .Ldfc6b
.Ldfc2b:
	mov byte ptr [rdi], 37
	inc rdi
	xor eax, eax
	cmp bpl, 37
	sete al
	lea r8, [rax + r8 + 1]
	jmp .Ldfb69
.Ldfc44:
	mov rdx, qword ptr [rcx + 8]
	lea rax, [rdx + 8]
	mov qword ptr [rcx + 8], rax
.Ldfc50:
	mov rax, qword ptr [rdx]
	movabs r12, 16
	jmp .Ldfc78
.Ldfc5f:
	mov rdx, qword ptr [rcx + 8]
	lea rax, [rdx + 8]
	mov qword ptr [rcx + 8], rax
.Ldfc6b:
	movsxd rax, dword ptr [rdx]
	movabs r12, 10
.Ldfc78:
	cmp bpl, 100
	mov r13, rax
	mov r9d, eax
	sete dl
	test rax, rax
	sets bl
	neg r13
	and bl, dl
	test bl, bl
	cmove r13, rax
	cmp bpl, 117
	cmovne r9, r13
	mov r13, r14
.Ldfca1:
	mov rax, r9
	xor edx, edx
	div r12
	mov dl, byte ptr [rdx + r15]
	mov byte ptr [rsp + r13 - 23], dl
	dec r13
	cmp r12, r9
	mov r9, rax
	jbe .Ldfca1
	cmp bpl, 120
	jne .Ldfccd
	mov word ptr [rsp + r13 - 24], 30768
	jmp .Ldfcd1
.Ldfccd:
	add r13, 2
.Ldfcd1:
	test bl, bl
	je .Ldfcde
	mov byte ptr [rsp + r13 - 25], 45
	dec r13
.Ldfcde:
	cmp r13, 23
	jg .Ldfb69
	cmp rdi, rsi
	jae .Ldfb69
	mov al, byte ptr [rsp + r13 - 24]
	inc r13
	mov byte ptr [rdi], al
	inc rdi
	jmp .Ldfcde
.Ldfd00:
	mov rax, rdi
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size format_string_args, . - format_string_args
.endif

// Copies a string into a bounded buffer without cutting a character in half.
.ifndef FROM_C_copy_utf8_string
	.section .text.copy_utf8_string,"ax",@progbits
	.globl copy_utf8_string
	.type copy_utf8_string,@function
copy_utf8_string:
	dec rsi
	xor ecx, ecx
.Le113d:
	mov r8b, byte ptr [rdx + rcx]
	lea rax, [rdi + rcx]
	test r8b, r8b
	je .Le1157
	cmp rax, rsi
	jae .Le1157
	mov byte ptr [rax], r8b
	inc rcx
	jmp .Le113d
.Le1157:
	cmp r8b, -65
	jg .Le1179
.Le115d:
	mov rcx, rax
	cmp rax, rdi
	jbe .Le116f
	cmp byte ptr [rcx - 1], -64
	lea rax, [rcx - 1]
	jl .Le115d
.Le116f:
	cmp rdi, rcx
	sbb rcx, 0
	mov rax, rcx
.Le1179:
	mov byte ptr [rax], 0
	ret
	.size copy_utf8_string, . - copy_utf8_string
.endif

// Copies a label of at most 80 characters.
.ifndef FROM_C_copy_label_text
	.section .text.copy_label_text,"ax",@progbits
	.globl copy_label_text
	.type copy_label_text,@function
copy_label_text:
	xor ecx, ecx
.Leaeb5:
	mov al, byte ptr [rsi + rcx]
	test al, al
	je .Leaec9
	cmp ecx, 80
	jae .Leaec9
	mov byte ptr [rdi + rcx], al
	inc rcx
	jmp .Leaeb5
.Leaec9:
	lea rax, [rdi + rcx]
	mov byte ptr [rdi + rcx], 0
	ret
	.size copy_label_text, . - copy_label_text
.endif

// Appends a string and returns the new end.
.ifndef FROM_C_append_string
	.section .text.append_string,"ax",@progbits
	.globl append_string
	.type append_string,@function
append_string:
	mov rax, rdi
.Leaf41:
	mov cl, byte ptr [rsi]
	test cl, cl
	je .Leaf51
	mov byte ptr [rax], cl
	inc rsi
	inc rax
	jmp .Leaf41
.Leaf51:
	mov byte ptr [rax], 0
	ret
	.size append_string, . - append_string
.endif

// Appends a whole number as text.
.ifndef FROM_C_append_number
	.section .text.append_number,"ax",@progbits
	.globl append_number
	.type append_number,@function
append_number:
	xor ecx, ecx
	mov r8d, 10
.Leaf5d:
	mov eax, esi
	lea r9, [rcx + 1]
	add esi, -10
	cdq
	idiv r8d
	add dl, 48
	mov byte ptr [rsp + rcx - 12], dl
	cmp esi, -20
	ja .Leaf81
	mov esi, eax
	cmp rcx, 10
	mov rcx, r9
	jb .Leaf5d
.Leaf81:
	mov rax, r9
.Leaf84:
	sub rax, 1
	jb .Leaf99
	mov cl, byte ptr [rsp + r9 - 13]
	mov r9, rax
	mov byte ptr [rdi], cl
	inc rdi
	jmp .Leaf84
.Leaf99:
	mov rax, rdi
	mov byte ptr [rdi], 0
	ret
	.size append_number, . - append_number
.endif

// Returns a small buffer reserved for the current thread.
.ifndef FROM_C_get_thread_text_buffer
	.section .text.get_thread_text_buffer,"ax",@progbits
	.globl get_thread_text_buffer
	.type get_thread_text_buffer,@function
get_thread_text_buffer:
	lea rdx, [rip + text_data_2df4e0]
	xor edi, edi
	lea rcx, [rip + text_data_2df4fc]
	lea r8, [rip + text_data_2df4a0]
	mov rsi, qword ptr fs:[0]
.Leb018:
	cmp rdi, 56
	je .Leb043
	mov rax, qword ptr [rdi + r8]
	cmp rax, rsi
	je .Leb040
	test rax, rax
	jne .Leb036
	xor eax, eax
	lock
	cmpxchg qword ptr [rdi + r8], rsi
	je .Leb040
.Leb036:
	add rdx, 4
	add rdi, 8
	jmp .Leb018
.Leb040:
	mov rcx, rdx
.Leb043:
	mov rax, rcx
	ret
	.size get_thread_text_buffer, . - get_thread_text_buffer
.endif

// Case-insensitive comparison of two strings over a given length.
.ifndef FROM_C_compare_text_ignoring_case
	.section .text.compare_text_ignoring_case,"ax",@progbits
	.globl compare_text_ignoring_case
	.type compare_text_ignoring_case,@function
compare_text_ignoring_case:
	mov ecx, edx
	xor eax, eax
	xor edx, edx
.Lfc3d9:
	cmp ecx, edx
	je .Lfc424
	movzx r9d, byte ptr [rdi + rdx]
	movsx r8d, r9b
	lea r10d, [r8 - 65]
	add r8d, 32
	cmp r10b, 26
	movzx r10d, byte ptr [rsi + rdx]
	cmovae r8d, r9d
	movsx r9d, r10b
	lea r11d, [r9 - 65]
	add r9d, 32
	cmp r11b, 26
	cmovae r9d, r10d
	test r8d, r8d
	je .Lfc41e
	cmp r8d, r9d
	jne .Lfc41e
	inc rdx
	jmp .Lfc3d9
.Lfc41e:
	sub r8d, r9d
	mov eax, r8d
.Lfc424:
	ret
	.size compare_text_ignoring_case, . - compare_text_ignoring_case
.endif

// Copies UTF-8 text into a bounded buffer, escaping markup characters and filtering odd ones.
.ifndef FROM_C_copy_text_escaping_markup
	.section .text.copy_text_escaping_markup,"ax",@progbits
	.globl copy_text_escaping_markup
	.type copy_text_escaping_markup,@function
copy_text_escaping_markup:
	push rbp
	push r15
	push r14
	push r13
	push r12
	push rbx
	lea eax, [rsi - 1]
	movabs rbp, -1
	movabs r10, 5764607797912141824
	lea rbx, [rip + data_25e3fe]
	xor r12d, r12d
.Lfca4d:
	test rdx, rdx
	je .Lfcbf8
	movzx r15d, byte ptr [rdx]
	movsxd r14, r12d
	cmp r15d, 38
	je .Lfcb04
	cmp r15d, 60
	je .Lfcb58
	cmp r15d, 62
	je .Lfca9b
	cmp r15d, 194
	je .Lfcb0d
	cmp r15d, 226
	je .Lfcaa3
	test r15d, r15d
	je .Lfcbf8
	jmp .Lfcb47
.Lfca9b:
	mov r8, rbx
	jmp .Lfcb5f
.Lfcaa3:
	xor ecx, ecx
	cmp cl, byte ptr [rdx + 1]
	jno .Lfcb47
	mov cl, byte ptr [rdx + 2]
	test cl, cl
	je .Lfcb47
	lea r9d, [rcx + 100]
	mov r13d, 2
	lea r8, [rip + data_265287]
	cmp r9b, 3
	jb .Lfcb5f
	lea r9d, [rcx + 104]
	lea r8, [rip + data_26501c]
	cmp r9b, 3
	jb .Lfcb5f
	lea r9d, [rcx + 109]
	lea r8, [rip + data_25feb6]
	cmp r9b, 2
	jb .Lfcb5f
	lea r8, [rip + data_25fea9]
	cmp cl, -90
	jne .Lfcb47
	jmp .Lfcb5f
.Lfcb04:
	lea r8, [rip + aAmp]
	jmp .Lfcb5f
.Lfcb0d:
	movzx ecx, byte ptr [rdx + 1]
	lea r8d, [rcx - 160]
	cmp r8d, 31
	ja .Lfcb47
	mov r9d, 2147483651
	bt r9d, r8d
	jae .Lfcb47
	cmp cl, -96
	lea r8, [rip + data_265828]
	lea r9, [rip + data_265711]
	mov r13d, 1
	cmove r8, r9
	jmp .Lfcb5f
.Lfcb47:
	cmp r12d, eax
	jge .Lfcbc3
	inc r12d
	mov byte ptr [rdi + r14], r15b
	xor r13d, r13d
	jmp .Lfcbbb
.Lfcb58:
	lea r8, [rip + aLt]
.Lfcb5f:
	xor r11d, r11d
	mov r9, rbp
.Lfcb65:
	cmp byte ptr [r8 + r9 + 1], 0
	mov ecx, r11d
	lea r9, [r9 + 1]
	lea r11d, [rcx + 1]
	jne .Lfcb65
	add r9d, r12d
	cmp r9d, esi
	jge .Lfcbc3
	movsxd r15, r12d
	mov r14d, r12d
	mov ecx, ecx
	xor r12d, r12d
	add r15, rdi
.Lfcb8e:
	cmp rcx, r12
	je .Lfcba0
	mov r9b, byte ptr [r8 + r12]
	mov byte ptr [r15 + r12], r9b
	inc r12
	jmp .Lfcb8e
.Lfcba0:
	movzx ecx, byte ptr [rdx]
	add r14, r12
	cmp rcx, 62
	ja .Lfcbb2
	bt r10, rcx
	jb .Lfcbb8
.Lfcbb2:
	movsxd rcx, r13d
	add rdx, rcx
.Lfcbb8:
	mov r12d, r14d
.Lfcbbb:
	inc rdx
	jmp .Lfca4d
.Lfcbc3:
	test r15b, r15b
	je .Lfcbf8
	mov eax, 1
	mov rcx, r14
.Lfcbd0:
	sub rcx, 1
	jb .Lfcbf8
	cmp byte ptr [rdi + r14 - 1], -65
	jg .Lfcbe5
	inc eax
	mov r14, rcx
	jmp .Lfcbd0
.Lfcbe5:
	mov ecx, r12d
	sub ecx, eax
	movsxd rax, ecx
	cmp byte ptr [rdi + rax], 0
	cmovns eax, r12d
	mov r12d, eax
.Lfcbf8:
	movsxd rax, r12d
	mov byte ptr [rdi + rax], 0
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size copy_text_escaping_markup, . - copy_text_escaping_markup
.endif

// Appends a 0x-prefixed eight digit hex number to a string.
.ifndef FROM_C_append_hex_number
	.section .text.append_hex_number,"ax",@progbits
	.globl append_hex_number
	.type append_hex_number,@function
append_hex_number:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov ebx, esi
	lea rsi, [rip + data_24780c]
	call append_string
	push 28
	pop rcx
	lea rdx, [rip + a0123456789abcd_1]
.Lfcc46:
	test ecx, ecx
	js .Lfcc61
	shrx esi, ebx, ecx
	add ecx, -4
	and esi, 15
	mov sil, byte ptr [rsi + rdx]
	mov byte ptr [rax], sil
	inc rax
	jmp .Lfcc46
.Lfcc61:
	mov byte ptr [rax], 0
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size append_hex_number, . - append_hex_number
.endif

// Appends a (M) or (F) style tag to a name that has none.
.ifndef FROM_C_append_gender_tag
	.section .text.append_gender_tag,"ax",@progbits
	.globl append_gender_tag
	.type append_gender_tag,@function
append_gender_tag:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov r14d, esi
	mov rbx, rdi
	call has_gender_tag
	add rbx, 3
.Lfedbf:
	cmp byte ptr [rbx - 3], 0
	lea rbx, [rbx + 1]
	jne .Lfedbf
	test eax, eax
	setne al
	test r14d, r14d
	sete cl
	or cl, al
	je .Lfedde
	add rbx, -4
	jmp .Lfedee
.Lfedde:
	mov word ptr [rbx - 4], 10272
	mov byte ptr [rbx - 2], r14b
	mov word ptr [rbx - 1], 41
.Lfedee:
	mov rax, rbx
	pop rbx
	pop r14
	pop rbp
	ret
	.size append_gender_tag, . - append_gender_tag
.endif

// Tells whether a name already contains a male or female tag.
.ifndef FROM_C_has_gender_tag
	.section .text.has_gender_tag,"ax",@progbits
	.globl has_gender_tag
	.type has_gender_tag,@function
has_gender_tag:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 16
	mov rbx, rdi
	xor eax, eax
	lea r14, [rbp - 20]
.Lfee93:
	mov cl, byte ptr [rbx]
	test cl, cl
	je .Lfeeb4
	test eax, eax
	jne .Lfeeb4
	xor eax, eax
	cmp cl, 40
	jne .Lfeeaf
	mov rdi, rbx
	mov rsi, r14
	call parse_gender_tag
.Lfeeaf:
	inc rbx
	jmp .Lfee93
.Lfeeb4:
	add rsp, 16
	pop rbx
	pop r14
	pop rbp
	ret
	.size has_gender_tag, . - has_gender_tag
.endif

// Parses a (male) or (female) tag and returns its initial and length.
.ifndef FROM_C_parse_gender_tag
	.section .text.parse_gender_tag,"ax",@progbits
	.globl parse_gender_tag
	.type parse_gender_tag,@function
parse_gender_tag:
	xor eax, eax
	cmp byte ptr [rdi], 40
	jne .Lfef1e
	movsx ecx, byte ptr [rdi + 1]
	mov edx, ecx
	or edx, 32
	movzx r8d, dl
	cmp r8d, 109
	je .Lfeedd
	cmp r8d, 102
	jne .Lfef1e
.Lfeedd:
	cmp dl, 109
	lea rdx, [rip + text_data_258243]
	lea rax, [rip + aFemale]
	cmove rax, rdx
	xor r8d, r8d
.Lfeef5:
	mov r9b, byte ptr [rax + r8 + 1]
	mov rdx, r8
	test r9b, r9b
	je .Lfef1f
	lea r8, [rdx + 1]
	cmp byte ptr [rdi + rdx + 2], r9b
	je .Lfeef5
	xor eax, eax
	cmp r8, 1
	jne .Lfef1e
	mov r8d, ecx
	and r8b, 32
	je .Lfef2f
.Lfef1e:
	ret
.Lfef1f:
	test rdx, rdx
	je .Lfef2a
	lea rax, [rdx + 1]
	jmp .Lfef32
.Lfef2a:
	test cl, 32
	jne .Lfef49
.Lfef2f:
	push 1
	pop rax
.Lfef32:
	movzx edx, byte ptr [rdi + rdx + 2]
	cmp edx, 44
	je .Lfef41
	cmp edx, 41
	jne .Lfef49
.Lfef41:
	and ecx, -33
	mov dword ptr [rsi], eax
	mov eax, ecx
	ret
.Lfef49:
	xor eax, eax
	ret
	.size parse_gender_tag, . - parse_gender_tag
.endif

// Converts UTF-8 text to a bounded UTF-16 string.
.ifndef FROM_C_convert_utf8_to_wide
	.section .text.convert_utf8_to_wide,"ax",@progbits
	.globl convert_utf8_to_wide
	.type convert_utf8_to_wide,@function
convert_utf8_to_wide:
	push rbp
	push r15
	push r14
	push rbx
	mov rax, rdi
	xor ecx, ecx
	mov edx, 127
	mov edi, 1
	mov r8d, 63
	mov r9d, 4294967295
	mov r10d, 2
.L102d53:
	movzx ebp, byte ptr [rsi]
	test ebp, ebp
	je .L102de9
	cmp rcx, 38
	ja .L102de9
	xor ebx, ebx
	mov r11d, edx
	test bpl, bpl
	jns .L102da6
	mov r11d, ebp
	mov r14d, edi
	and r11d, -32
	cmp r11d, 192
	je .L102d9e
	mov r15d, ebp
	mov r14d, r10d
	mov ebx, r9d
	mov r11d, edx
	and r15d, -16
	cmp r15d, 224
	jne .L102da6
.L102d9e:
	shrx r11d, r8d, r14d
	mov ebx, r14d
.L102da6:
	and r11d, ebp
	inc rsi
	mov ebp, ebx
.L102dae:
	test ebp, ebp
	jle .L102dd8
	movzx r14d, byte ptr [rsi]
	mov r15d, r14d
	and r15d, -64
	cmp r15d, 128
	jne .L102de9
	shl r11d, 6
	and r14d, 63
	dec ebp
	inc rsi
	or r11d, r14d
	jmp .L102dae
.L102dd8:
	test ebx, ebx
	js .L102de9
	mov word ptr [rax + 2*rcx], r11w
	inc rcx
	jmp .L102d53
.L102de9:
	mov ecx, ecx
	and word ptr [rax + 2*rcx], 0
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size convert_utf8_to_wide, . - convert_utf8_to_wide
.endif

// Writes an unsigned number as text into a bounded buffer.
.ifndef FROM_C_append_unsigned_number
	.section .text.append_unsigned_number,"ax",@progbits
	.globl append_unsigned_number
	.type append_unsigned_number,@function
append_unsigned_number:
	mov ecx, edx
	xor r8d, r8d
	mov r9d, 10
.L11fcfb:
	mov eax, ecx
	xor edx, edx
	div r9d
	or dl, 48
	mov byte ptr [rsp + r8 - 12], dl
	inc r8
	cmp ecx, 9
	mov ecx, eax
	ja .L11fcfb
	movsxd rcx, r8d
	mov rax, rcx
.L11fd1a:
	add rax, -1
	jae .L11fd33
	cmp rdi, rsi
	jae .L11fd33
	mov cl, byte ptr [rsp + rcx - 13]
	mov byte ptr [rdi], cl
	inc rdi
	mov rcx, rax
	jmp .L11fd1a
.L11fd33:
	mov rax, rdi
	mov byte ptr [rdi], 0
	ret
	.size append_unsigned_number, . - append_unsigned_number
.endif

// Formats a template with up to three %s values into a bounded buffer.
.ifndef FROM_C_format_text_with_strings
	.section .text.format_text_with_strings,"ax",@progbits
	.globl format_text_with_strings
	.type format_text_with_strings,@function
format_text_with_strings:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 24
	mov rbx, rdx
	mov r14, rsi
	xor r15d, r15d
	mov qword ptr [rbp - 48], rcx
	mov qword ptr [rbp - 40], r8
	mov qword ptr [rbp - 32], r9
.L11fd5c:
	mov al, byte ptr [rbx]
	test al, al
	je .L11fda0
	cmp rdi, r14
	jae .L11fda0
	cmp al, 37
	jne .L11fd84
	cmp byte ptr [rbx + 1], 115
	jne .L11fd84
	cmp r15d, 2
	jg .L11fd8b
	movsxd rax, r15d
	inc r15d
	mov rdx, qword ptr [rbp + 8*rax - 48]
	jmp .L11fd8d
.L11fd84:
	mov byte ptr [rdi], al
	inc rdi
	jmp .L11fd9b
.L11fd8b:
	xor edx, edx
.L11fd8d:
	mov rsi, r14
	inc rbx
	call append_text_bounded
	mov rdi, rax
.L11fd9b:
	inc rbx
	jmp .L11fd5c
.L11fda0:
	mov byte ptr [rdi], 0
	add rsp, 24
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size format_text_with_strings, . - format_text_with_strings
.endif

// Appends a string up to an end pointer and terminates it.
.ifndef FROM_C_append_text_bounded
	.section .text.append_text_bounded,"ax",@progbits
	.globl append_text_bounded
	.type append_text_bounded,@function
append_text_bounded:
	mov rax, rdi
.L11fdb1:
	test rdx, rdx
	je .L11fdcb
	mov cl, byte ptr [rdx]
	test cl, cl
	je .L11fdcb
	cmp rax, rsi
	jae .L11fdcb
	mov byte ptr [rax], cl
	inc rdx
	inc rax
	jmp .L11fdb1
.L11fdcb:
	mov byte ptr [rax], 0
	ret
	.size append_text_bounded, . - append_text_bounded
.endif

// Checks whether a 32-bit value occurs in a block of words.
.ifndef FROM_C_is_dword_in_blob
	.section .text.is_dword_in_blob,"ax",@progbits
	.globl is_dword_in_blob
	.type is_dword_in_blob,@function
is_dword_in_blob:
	xor eax, eax
	push 1
	pop rcx
	xor r8d, r8d
.L14c0b3:
	lea r9d, [r8 + 4]
	cmp r9d, esi
	ja .L14c0c8
	cmp dword ptr [rdi + r8], edx
	lea r8, [r8 + 4]
	jne .L14c0b3
	mov eax, ecx
.L14c0c8:
	ret
	.size is_dword_in_blob, . - is_dword_in_blob
.endif

// Copies a string and returns the end pointer.
.ifndef FROM_C_copy_string
	.section .text.copy_string,"ax",@progbits
	.globl copy_string
	.type copy_string,@function
copy_string:
	mov rax, rdi
.L14ca55:
	mov cl, byte ptr [rsi]
	test cl, cl
	je .L14ca65
	mov byte ptr [rax], cl
	inc rsi
	inc rax
	jmp .L14ca55
.L14ca65:
	mov byte ptr [rax], 0
	ret
	.size copy_string, . - copy_string
.endif

// Writes an unsigned number as decimal text.
.ifndef FROM_C_write_number_text
	.section .text.write_number_text,"ax",@progbits
	.globl write_number_text
	.type write_number_text,@function
write_number_text:
	xor ecx, ecx
	mov r8d, 10
.L14ca71:
	mov eax, esi
	xor edx, edx
	lea r9, [rcx + 1]
	div r8d
	or dl, 48
	mov byte ptr [rsp + rcx - 12], dl
	cmp esi, 10
	jb .L14ca93
	mov esi, eax
	cmp rcx, 10
	mov rcx, r9
	jb .L14ca71
.L14ca93:
	mov rax, r9
.L14ca96:
	sub rax, 1
	jb .L14caab
	mov cl, byte ptr [rsp + r9 - 13]
	mov r9, rax
	mov byte ptr [rdi], cl
	inc rdi
	jmp .L14ca96
.L14caab:
	mov rax, rdi
	mov byte ptr [rdi], 0
	ret
	.size write_number_text, . - write_number_text
.endif

// Copies a name of at most 23 characters.
.ifndef FROM_C_copy_name_capped
	.section .text.copy_name_capped,"ax",@progbits
	.globl copy_name_capped
	.type copy_name_capped,@function
copy_name_capped:
	xor eax, eax
.L14cb58:
	mov cl, byte ptr [rsi + rax]
	test cl, cl
	je .L14cb6d
	cmp rax, 22
	ja .L14cb6d
	mov byte ptr [rdi + rax], cl
	inc rax
	jmp .L14cb58
.L14cb6d:
	mov byte ptr [rdi + rax], 0
	ret
	.size copy_name_capped, . - copy_name_capped
.endif

// Unsure: thunk to another menu function.
.ifndef FROM_C_call_string_helper
	.section .text.call_string_helper,"ax",@progbits
	.globl call_string_helper
	.type call_string_helper,@function
call_string_helper:
	jmp set_game_text_translated
	.size call_string_helper, . - call_string_helper
.endif

// Skips N zero-terminated strings.
.ifndef FROM_C_skip_to_nth_string
	.section .text.skip_to_nth_string,"ax",@progbits
	.globl skip_to_nth_string
	.type skip_to_nth_string,@function
skip_to_nth_string:
	mov rax, rdi
.L15029b:
	test esi, esi
	jle .L1502ac
	dec esi
.L1502a1:
	cmp byte ptr [rax], 0
	lea rax, [rax + 1]
	jne .L1502a1
	jmp .L15029b
.L1502ac:
	ret
	.size skip_to_nth_string, . - skip_to_nth_string
.endif

// Appends a string without passing the buffer end.
.ifndef FROM_C_append_string_capped
	.section .text.append_string_capped,"ax",@progbits
	.globl append_string_capped
	.type append_string_capped,@function
append_string_capped:
	mov rax, rdi
	dec rsi
.L152e43:
	mov cl, byte ptr [rdx]
	test cl, cl
	je .L152e58
	cmp rax, rsi
	jae .L152e58
	mov byte ptr [rax], cl
	inc rdx
	inc rax
	jmp .L152e43
.L152e58:
	mov byte ptr [rax], 0
	ret
	.size append_string_capped, . - append_string_capped
.endif

// Writes a number as text, optionally with thousands commas.
.ifndef FROM_C_format_number
	.section .text.format_number,"ax",@progbits
	.globl format_number
	.type format_number,@function
format_number:
	push rbx
	mov r8d, edx
	xor r10d, r10d
	mov r9d, 10
.L153b3a:
	test ecx, ecx
	je .L153b56
	mov eax, r10d
	and eax, 2147483651
	cmp eax, 3
	jne .L153b56
	mov eax, r10d
	inc r10d
	mov byte ptr [rsp + rax - 16], 44
.L153b56:
	mov eax, r8d
	xor edx, edx
	mov r11d, r10d
	div r9d
	lea r10d, [r11 + 1]
	movsxd rbx, r11d
	or dl, 48
	mov byte ptr [rsp + rbx - 16], dl
	cmp r8d, 10
	jb .L153b7e
	mov r8d, eax
	cmp r11d, 13
	jl .L153b3a
.L153b7e:
	movsxd rcx, r10d
	dec rsi
	mov rax, rcx
.L153b87:
	add rax, -1
	jae .L153ba0
	cmp rdi, rsi
	jae .L153ba0
	mov cl, byte ptr [rsp + rcx - 17]
	mov byte ptr [rdi], cl
	inc rdi
	mov rcx, rax
	jmp .L153b87
.L153ba0:
	mov byte ptr [rdi], 0
	mov rax, rdi
	pop rbx
	ret
	.size format_number, . - format_number
.endif

// Writes a dollar amount with commas.
.ifndef FROM_C_format_money
	.section .text.format_money,"ax",@progbits
	.globl format_money
	.type format_money,@function
format_money:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov ebx, edx
	lea rdx, [rip + data_265140]
	mov r14, rsi
	call append_string_capped
	push 1
	pop rcx
	mov rdi, rax
	mov rsi, r14
	mov edx, ebx
	pop rbx
	pop r14
	pop rbp
	jmp format_number
	.size format_money, . - format_money
.endif

// Writes a large number with K or M.
.ifndef FROM_C_format_short_number
	.section .text.format_short_number,"ax",@progbits
	.globl format_short_number
	.type format_short_number,@function
format_short_number:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 16
	vmovss xmm1, dword ptr [rip + int_23fc90]
	mov rbx, rsi
	vucomiss xmm1, xmm0
	jbe .L153ca1
	vcvttss2si rdx, xmm0
	mov rsi, rbx
	xor ecx, ecx
	add rsp, 16
	pop rbx
	pop r14
	pop rbp
	jmp format_number
.L153ca1:
	vmovss xmm1, dword ptr [rip + text_int_240098]
	vmovaps xmm4, xmm0
	vmovss dword ptr [rbp - 20], xmm0
	vbroadcastss xmm2, dword ptr [rip + int_240a00]
	vcmpless xmm3, xmm1, xmm0
	vbroadcastss xmm0, dword ptr [rip + int_240850]
	vblendvps xmm0, xmm2, xmm0, xmm3
	vdivss xmm0, xmm4, xmm0
	vcvttss2si rax, xmm0
	push 10
	pop rcx
	xor edx, edx
	mov rsi, rbx
	div ecx
	xor ecx, ecx
	mov r14d, edx
	mov edx, eax
	call format_number
	lea rdx, [rip + data_25feb0]
	mov rdi, rax
	mov rsi, rbx
	call append_string_capped
	mov rdi, rax
	mov rsi, rbx
	mov edx, r14d
	xor ecx, ecx
	call format_number
	vmovss xmm0, dword ptr [rbp - 20]
	lea rcx, [rip + text_data_25d9a5]
	lea rdx, [rip + text_data_25da1f]
	mov rdi, rax
	mov rsi, rbx
	vucomiss xmm0, dword ptr [rip + text_int_240098]
	cmovae rdx, rcx
	add rsp, 16
	pop rbx
	pop r14
	pop rbp
	jmp append_string_capped
	.size format_short_number, . - format_short_number
.endif

// Writes a distance in metres or kilometres.
.ifndef FROM_C_format_distance
	.section .text.format_distance,"ax",@progbits
	.globl format_distance
	.type format_distance,@function
format_distance:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 16
	vmovss xmm1, dword ptr [rip + int_23fc90]
	mov r14d, edx
	mov rbx, rsi
	vucomiss xmm1, xmm0
	jbe .L1542c1
	mov rsi, rbx
	xor ecx, ecx
	vcvttss2si rdx, xmm0
	call format_number
	test r14d, r14d
	lea rcx, [rip + data_2536a2]
	lea rdx, [rip + aM_0]
	jmp .L154326
.L1542c1:
	vdivss xmm1, xmm0, dword ptr [rip + int_23fc90]
	mov rsi, rbx
	xor ecx, ecx
	vmovss dword ptr [rbp - 20], xmm0
	vcvttss2si rdx, xmm1
	call format_number
	lea rdx, [rip + data_25feb0]
	mov rdi, rax
	mov rsi, rbx
	call append_string_capped
	vmovss xmm0, dword ptr [rbp - 20]
	mov rdi, rax
	vdivss xmm0, xmm0, dword ptr [rip + int_240a00]
	vcvttss2si rax, xmm0
	push 10
	pop rcx
	xor edx, edx
	mov rsi, rbx
	div ecx
	xor ecx, ecx
	call format_number
	test r14d, r14d
	lea rcx, [rip + data_253276]
	lea rdx, [rip + aKm]
.L154326:
	cmove rdx, rcx
	mov rdi, rax
	mov rsi, rbx
	add rsp, 16
	pop rbx
	pop r14
	pop rbp
	jmp append_string_capped
	.size format_distance, . - format_distance
.endif

// Checks whether a string contains another.
.ifndef FROM_C_contains_substring
	.section .text.contains_substring,"ax",@progbits
	.globl contains_substring
	.type contains_substring,@function
contains_substring:
	xor eax, eax
	push 1
	pop rcx
.L158117:
	cmp byte ptr [rdi], 0
	je .L158138
	xor edx, edx
.L15811e:
	mov r8b, byte ptr [rsi + rdx]
	test r8b, r8b
	je .L158136
	cmp byte ptr [rdi + rdx], r8b
	lea rdx, [rdx + 1]
	je .L15811e
	inc rdi
	jmp .L158117
.L158136:
	mov eax, ecx
.L158138:
	ret
	.size contains_substring, . - contains_substring
.endif

// Parses decimal or hex text into a number.
.ifndef FROM_C_parse_integer_text
	.section .text.parse_integer_text,"ax",@progbits
	.globl parse_integer_text
	.type parse_integer_text,@function
parse_integer_text:
	push r14
	push rbx
	mov al, byte ptr [rdi]
	cmp al, 48
	jne .L158189
	mov cl, byte ptr [rdi + 1]
	and cl, -33
	cmp cl, 88
	jne .L158189
	movabs rax, 2
	movabs r9, 16
	xor r8d, r8d
	xor r11d, r11d
	jmp .L1581a2
.L158189:
	xor r8d, r8d
	cmp al, 45
	mov r11b, 1
	movabs r9, 10
	sete r8b
	mov rax, r8
.L1581a2:
	add rdi, rax
	xor ebx, ebx
	xor r10d, r10d
.L1581aa:
	movsx eax, byte ptr [rdi + rbx]
	test eax, eax
	je .L1581f4
	lea ecx, [rax - 48]
	cmp cl, 9
	ja .L1581bf
	add eax, -48
	jmp .L1581d3
.L1581bf:
	or eax, 32
	lea ecx, [rax - 103]
	cmp ecx, -6
	setb cl
	or cl, r11b
	jne .L158220
	add eax, -87
.L1581d3:
	mov r14d, eax
	xor edx, edx
	xor ecx, ecx
	mov rax, r14
	not rax
	div r9
	cmp r10, rax
	ja .L158222
	imul r10, r9
	inc rbx
	add r10, r14
	jmp .L1581aa
.L1581f4:
	mov eax, 2147483648
	cmp r10, rax
	seta al
	xor ecx, ecx
	test ebx, ebx
	je .L158222
	and al, r8b
	jne .L158222
	mov eax, r10d
	mov ecx, 1
	neg eax
	test r8b, r8b
	cmove rax, r10
	mov qword ptr [rsi], rax
	jmp .L158222
.L158220:
	xor ecx, ecx
.L158222:
	mov eax, ecx
	pop rbx
	pop r14
	ret
	.size parse_integer_text, . - parse_integer_text
.endif

// Checks for a letter, digit or non-ASCII byte.
.ifndef FROM_C_is_word_character
	.section .text.is_word_character,"ax",@progbits
	.globl is_word_character
	.type is_word_character,@function
is_word_character:
	test dil, dil
	lea ecx, [rdi - 48]
	sets al
	cmp cl, 10
	setb cl
	or dil, 32
	add dil, -97
	cmp dil, 26
	setb dl
	or cl, al
	or cl, dl
	movzx eax, cl
	ret
	.size is_word_character, . - is_word_character
.endif

// Formats a number with decimals chosen by its magnitude.
.ifndef FROM_C_format_float_by_size
	.section .text.format_float_by_size,"ax",@progbits
	.globl format_float_by_size
	.type format_float_by_size,@function
format_float_by_size:
	xor edx, edx
	vucomiss xmm1, dword ptr [rip + int_23fc90]
	jae .L169562
	vucomiss xmm1, dword ptr [rip + int_240a00]
	jae .L16955b
	vucomiss xmm1, dword ptr [rip + int_23fd18]
	jae .L16955f
	xor edx, edx
	vucomiss xmm1, dword ptr [rip + int_23fd10]
	adc edx, 3
	jmp .L169562
.L16955b:
	push 1
	jmp .L169561
.L16955f:
	push 2
.L169561:
	pop rdx
.L169562:
	vmovss xmm1, dword ptr [rip + int_23fd10]
	vmovss xmm2, dword ptr [rip + int_23fd18]
	mov eax, edx
.L169574:
	sub eax, 1
	jb .L16957f
	vmulss xmm1, xmm1, xmm2
	jmp .L169574
.L16957f:
	vbroadcastss xmm3, dword ptr [rip + int_24022c]
	vbroadcastss xmm4, dword ptr [rip + int_240138]
	vxorps xmm2, xmm2, xmm2
	vcmpltss xmm2, xmm0, xmm2
	vblendvps xmm2, xmm4, xmm3, xmm2
	vfmadd213ss xmm1, xmm0, xmm2
	vcvttss2si esi, xmm1
	.byte 0xe9,0x00,0x00,0x00,0x00
	.size format_float_by_size, . - format_float_by_size
.endif

// Writes a scaled integer as a decimal number.
.ifndef FROM_C_format_fixed_point
	.section .text.format_fixed_point,"ax",@progbits
	.globl format_fixed_point
	.type format_fixed_point,@function
format_fixed_point:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov r15d, edx
	mov eax, esi
	test esi, esi
	jns .L1695c9
	mov byte ptr [rdi], 45
	inc rdi
	neg eax
.L1695c9:
	push 1
	pop rbx
	mov ecx, r15d
.L1695cf:
	sub ecx, 1
	jb .L1695d9
	imul ebx, ebx, 10
	jmp .L1695cf
.L1695d9:
	xor edx, edx
	div ebx
	mov r14d, edx
	mov esi, eax
	call append_number
	mov rcx, rax
	test r15d, r15d
	je .L16961d
	mov byte ptr [rcx], 46
	inc rcx
	push 10
	pop rsi
.L1695f8:
	cmp ebx, 9
	jbe .L16961a
	mov eax, ebx
	xor edx, edx
	div esi
	xor edx, edx
	mov ebx, eax
	mov eax, r14d
	div ebx
	xor edx, edx
	div esi
	or dl, 48
	mov byte ptr [rcx], dl
	inc rcx
	jmp .L1695f8
.L16961a:
	mov byte ptr [rcx], 0
.L16961d:
	mov rax, rcx
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size format_fixed_point, . - format_fixed_point
.endif

// Compares two strings up to 95 characters.
.ifndef FROM_C_are_titles_equal
	.section .text.are_titles_equal,"ax",@progbits
	.globl are_titles_equal
	.type are_titles_equal,@function
are_titles_equal:
	xor ecx, ecx
	push 1
	pop rax
.L17152f:
	cmp rcx, 95
	je .L171550
	mov dl, byte ptr [rdi + rcx]
	mov r8b, byte ptr [rsi + rcx]
	test dl, dl
	je .L171548
	inc rcx
	cmp dl, r8b
	je .L17152f
.L171548:
	xor eax, eax
	cmp dl, r8b
	sete al
.L171550:
	ret
	.size are_titles_equal, . - are_titles_equal
.endif

// Compares two strings up to 63 characters.
.ifndef FROM_C_compare_strings_63
	.section .text.compare_strings_63,"ax",@progbits
	.globl compare_strings_63
	.type compare_strings_63,@function
compare_strings_63:
	xor ecx, ecx
.L171553:
	cmp rcx, 63
	je .L17156a
	mov al, byte ptr [rdi + rcx]
	test al, al
	je .L17156a
	cmp al, byte ptr [rsi + rcx]
	jne .L17156a
	inc rcx
	jmp .L171553
.L17156a:
	movzx eax, byte ptr [rdi + rcx]
	movzx ecx, byte ptr [rsi + rcx]
	sub eax, ecx
	ret
	.size compare_strings_63, . - compare_strings_63
.endif

// Writes a colour as #RRGGBB.
.ifndef FROM_C_format_hex_color
	.section .text.format_hex_color,"ax",@progbits
	.globl format_hex_color
	.type format_hex_color,@function
format_hex_color:
	mov rax, rdi
	push 20
	pop rcx
	push 1
	pop rdx
	lea rdi, [rip + a0123456789abcd_1]
.L171a5e:
	cmp rdx, 7
	je .L171a7d
	shrx r8d, esi, ecx
	add ecx, -4
	and r8d, 15
	mov r8b, byte ptr [r8 + rdi]
	mov byte ptr [rax + rdx], r8b
	inc rdx
	jmp .L171a5e
.L171a7d:
	mov byte ptr [rax], 35
	mov byte ptr [rax + 7], 0
	ret
	.size format_hex_color, . - format_hex_color
.endif

// Copies a string of at most 24 characters.
.ifndef FROM_C_copy_name_24
	.section .text.copy_name_24,"ax",@progbits
	.globl copy_name_24
	.type copy_name_24,@function
copy_name_24:
	xor eax, eax
.L17278a:
	cmp rax, 24
	je .L17279f
	mov cl, byte ptr [rsi + rax]
	test cl, cl
	je .L17279f
	mov byte ptr [rdi + rax], cl
	inc rax
	jmp .L17278a
.L17279f:
	mov byte ptr [rdi + rax], 0
	ret
	.size copy_name_24, . - copy_name_24
.endif

// Writes a 32 bit value as 0x hex text.
.ifndef FROM_C_format_hex_value
	.section .text.format_hex_value,"ax",@progbits
	.globl format_hex_value
	.type format_hex_value,@function
format_hex_value:
	mov word ptr [rdi], 30768
	add rdi, 2
	push 28
	pop rax
	lea rcx, [rip + a0123456789abcd_1]
.L173ae8:
	cmp eax, -4
	je .L173b02
	shrx edx, esi, eax
	add eax, -4
	and edx, 15
	mov dl, byte ptr [rdx + rcx]
	mov byte ptr [rdi], dl
	inc rdi
	jmp .L173ae8
.L173b02:
	mov byte ptr [rdi], 0
	ret
	.size format_hex_value, . - format_hex_value
.endif

// Advances over a number of zero terminated strings.
.ifndef FROM_C_skip_to_nth_string_1beacc
	.section .text.skip_to_nth_string_1beacc,"ax",@progbits
	.globl skip_to_nth_string_1beacc
	.type skip_to_nth_string_1beacc,@function
skip_to_nth_string_1beacc:
	mov rax, rdi
.L1beacf:
	test esi, esi
	jle .L1beae0
	dec esi
.L1bead5:
	cmp byte ptr [rax], 0
	lea rax, [rax + 1]
	jne .L1bead5
	jmp .L1beacf
.L1beae0:
	ret
	.size skip_to_nth_string_1beacc, . - skip_to_nth_string_1beacc
.endif

// Checks a string starts with another.
.ifndef FROM_C_is_text_prefix
	.section .text.is_text_prefix,"ax",@progbits
	.globl is_text_prefix
	.type is_text_prefix,@function
is_text_prefix:
	xor ecx, ecx
	push 1
	pop rax
.L1c87b6:
	mov dl, byte ptr [rsi + rcx]
	test dl, dl
	je .L1c87c8
	cmp byte ptr [rdi + rcx], dl
	lea rcx, [rcx + 1]
	je .L1c87b6
	xor eax, eax
.L1c87c8:
	ret
	.size is_text_prefix, . - is_text_prefix
.endif

// Turns an upper case letter into lower case.
.ifndef FROM_C_to_lower_char
	.section .text.to_lower_char,"ax",@progbits
	.globl to_lower_char
	.type to_lower_char,@function
to_lower_char:
	lea eax, [rdi - 65]
	lea ecx, [rdi + 32]
	cmp al, 26
	movzx eax, cl
	cmovae eax, edi
	ret
	.size to_lower_char, . - to_lower_char
.endif

// Compares two blocks of eight 32 bit values.
.ifndef FROM_C_are_eight_words_equal
	.section .text.are_eight_words_equal,"ax",@progbits
	.globl are_eight_words_equal
	.type are_eight_words_equal,@function
are_eight_words_equal:
	xor eax, eax
.L1ce02f:
	mov rcx, rax
	cmp rax, 8
	je .L1ce044
	lea rax, [rcx + 1]
	mov edx, dword ptr [rdi + 4*rcx]
	cmp edx, dword ptr [rsi + 4*rcx]
	je .L1ce02f
.L1ce044:
	xor eax, eax
	cmp rcx, 8
	setae al
	ret
	.size are_eight_words_equal, . - are_eight_words_equal
.endif

// Compares two texts for equality.
.ifndef FROM_C_are_strings_equal
	.section .text.are_strings_equal,"ax",@progbits
	.globl are_strings_equal
	.type are_strings_equal,@function
are_strings_equal:
	xor eax, eax
.L1f5bcc:
	mov cl, byte ptr [rdi + rax]
	mov dl, byte ptr [rsi + rax]
	test cl, cl
	je .L1f5bdf
	cmp cl, dl
	jne .L1f5bdf
	inc rax
	jmp .L1f5bcc
.L1f5bdf:
	xor eax, eax
	cmp cl, dl
	sete al
	ret
	.size are_strings_equal, . - are_strings_equal
.endif

// Checks whether a text begins with another.
.ifndef FROM_C_starts_with
	.section .text.starts_with,"ax",@progbits
	.globl starts_with
	.type starts_with,@function
starts_with:
	xor ecx, ecx
	push 1
	pop rax
.L1fd1a9:
	mov dl, byte ptr [rsi + rcx]
	test dl, dl
	je .L1fd1bb
	cmp byte ptr [rdi + rcx], dl
	lea rcx, [rcx + 1]
	je .L1fd1a9
	xor eax, eax
.L1fd1bb:
	ret
	.size starts_with, . - starts_with
.endif

// Appends a text to a buffer, leaving out tags between angle brackets.
.ifndef FROM_C_append_plain_text
	.section .text.append_plain_text,"ax",@progbits
	.globl append_plain_text
	.type append_plain_text,@function
append_plain_text:
	mov rax, rdi
	dec rsi
.L1fe16a:
	mov cl, byte ptr [rdx]
	test cl, cl
	je .L1fe19b
	cmp rax, rsi
	jae .L1fe19b
	cmp cl, 60
	jne .L1fe191
.L1fe17a:
	cmp byte ptr [rdx + 1], 0
	mov rcx, rdx
	je .L1fe18c
	cmp byte ptr [rcx], 62
	lea rdx, [rcx + 1]
	jne .L1fe17a
.L1fe18c:
	mov rdx, rcx
	jmp .L1fe196
.L1fe191:
	mov byte ptr [rax], cl
	inc rax
.L1fe196:
	inc rdx
	jmp .L1fe16a
.L1fe19b:
	mov byte ptr [rax], 0
	ret
	.size append_plain_text, . - append_plain_text
.endif

// Returns the length of a text.
.ifndef FROM_C_get_string_length
	.section .text.get_string_length,"ax",@progbits
	.globl get_string_length
	.type get_string_length,@function
get_string_length:
	xor eax, eax
.L1fe252:
	test rdi, rdi
	je .L1fe262
	cmp byte ptr [rdi + rax], 0
	je .L1fe262
	inc rax
	jmp .L1fe252
.L1fe262:
	ret
	.size get_string_length, . - get_string_length
.endif

// Says whether cutting here would split a UTF-8 character or an HTML entity.
.ifndef FROM_C_is_bad_line_cut
	.section .text.is_bad_line_cut,"ax",@progbits
	.globl is_bad_line_cut
	.type is_bad_line_cut,@function
is_bad_line_cut:
	movsxd rax, esi
	push 1
	pop rcx
	cmp byte ptr [rdi + rax], -64
	jl .L1fe556
	lea eax, [rsi - 6]
	mov esi, esi
	mov edx, eax
	sar edx, 31
	andn edx, edx, eax
	xor eax, eax
.L1fe53d:
	cmp edx, esi
	jge .L1fe558
	movzx r8d, byte ptr [rdi + rsi - 1]
	cmp r8d, 59
	je .L1fe558
	dec rsi
	cmp r8d, 38
	jne .L1fe53d
.L1fe556:
	mov eax, ecx
.L1fe558:
	ret
	.size is_bad_line_cut, . - is_bad_line_cut
.endif

// Copies a text and replaces ampersand and angle brackets with entities.
.ifndef FROM_C_escape_html_text
	.section .text.escape_html_text,"ax",@progbits
	.globl escape_html_text
	.type escape_html_text,@function
escape_html_text:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 56
	mov r12, rsi
	lea rsi, [rbp - 96]
	mov r14, rdx
	call format_readable_name
	mov r15, rax
	add r14, -6
	lea r13, [rip + data_25e3fe]
	lea rbx, [rip + aLt]
	mov rax, r12
	mov qword ptr [rbp - 48], r12
.L20488e:
	movzx ecx, byte ptr [r15]
	test ecx, ecx
	je .L2048d5
	cmp rax, r14
	jae .L2048d5
	cmp ecx, 38
	je .L2048ba
	cmp ecx, 62
	je .L2048b2
	cmp ecx, 60
	jne .L2048cb
	mov rdi, rax
	mov rsi, rbx
	jmp .L2048c4
.L2048b2:
	mov rdi, rax
	mov rsi, r13
	jmp .L2048c4
.L2048ba:
	mov rdi, rax
	lea rsi, [rip + aAmp]
.L2048c4:
	call append_string
	jmp .L2048d0
.L2048cb:
	mov byte ptr [rax], cl
	inc rax
.L2048d0:
	inc r15
	jmp .L20488e
.L2048d5:
	mov byte ptr [rax], 0
	mov rax, qword ptr [rbp - 48]
	add rsp, 56
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size escape_html_text, . - escape_html_text
.endif

// Copies a text in upper case, including accented letters, leaving HTML entities.
.ifndef FROM_C_uppercase_utf8_text
	.section .text.uppercase_utf8_text,"ax",@progbits
	.globl uppercase_utf8_text
	.type uppercase_utf8_text,@function
uppercase_utf8_text:
	push rbp
	push r15
	push r14
	push r13
	push r12
	push rbx
	add esi, -3
	xor eax, eax
	mov ecx, 1
	mov r8d, 4294967264
	mov r9d, 4294967216
	xor r10d, r10d
	xor r11d, r11d
.L205230:
	movzx ebx, byte ptr [rdx]
	movsxd r14, r10d
	test ebx, ebx
	je .L20537a
	cmp r10d, esi
	jge .L20537a
	cmp ebx, 59
	lea ebp, [rbx - 97]
	cmove r11d, eax
	cmp ebx, 38
	cmove r11d, ecx
	cmp bpl, 25
	ja .L20526b
	test r11d, r11d
	jne .L20526b
	add ebx, -32
	jmp .L205368
.L20526b:
	mov ebp, ebx
	and ebp, -32
	cmp ebp, 192
	jne .L205368
	movzx ebp, byte ptr [rdx + 1]
	mov r15d, ebp
	and r15d, -64
	cmp r15d, 128
	jne .L205368
	and ebx, 31
	mov r15d, ebx
	mov ebx, ebp
	shl r15d, 6
	and ebx, 63
	or ebx, r15d
	lea r12d, [rbx - 224]
	cmp r12d, 31
	setb r12b
	cmp ebx, 247
	setne r13b
	and r13b, r12b
	lea r12d, [rbx - 1072]
	cmp r12d, 32
	setb r12b
	or r12b, r13b
	mov r12d, r8d
	jne .L205349
	mov r13d, ebx
	mov r12d, r9d
	and r13d, 2032
	cmp r13d, 1104
	je .L205349
	test bpl, 1
	jne .L20531a
	lea ebp, [rbx - 313]
	lea r15d, [rbx - 377]
	cmp ebp, 16
	setb bpl
	cmp r15d, 6
	setb r15b
	or r15b, bpl
	movzx r12d, r15b
	jmp .L205346
.L20531a:
	cmp r15d, 256
	setae bpl
	cmp ebx, 312
	setb r15b
	and r15b, bpl
	lea ebp, [rbx - 330]
	cmp ebp, 46
	setb bpl
	or bpl, r15b
	movzx r12d, bpl
.L205346:
	neg r12d
.L205349:
	add ebx, r12d
	inc rdx
	inc r10d
	mov ebp, ebx
	and ebx, 63
	shr ebp, 6
	or ebx, 128
	or bpl, -64
	mov byte ptr [rdi + r14], bpl
.L205368:
	movsxd r14, r10d
	inc r10d
	inc rdx
	mov byte ptr [rdi + r14], bl
	jmp .L205230
.L20537a:
	mov byte ptr [rdi + r14], 0
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size uppercase_utf8_text, . - uppercase_utf8_text
.endif

// Appends texts and a number to a buffer.
.ifndef FROM_C_join_text_and_number
	.section .text.join_text_and_number,"ax",@progbits
	.globl join_text_and_number
	.type join_text_and_number,@function
join_text_and_number:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov ebx, r8d
	mov r14d, ecx
	mov r15, rsi
	call copy_utf8_string
	lea rdx, [rip + data_265711]
	mov rdi, rax
	mov rsi, r15
	call copy_utf8_string
	mov rdi, rax
	mov esi, r14d
	mov edx, ebx
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	jmp format_fixed_point
	.size join_text_and_number, . - join_text_and_number
.endif

// Appends a text, preceded by spaces if the buffer is not empty.
.ifndef FROM_C_append_with_separator
	.section .text.append_with_separator,"ax",@progbits
	.globl append_with_separator
	.type append_with_separator,@function
append_with_separator:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov rbx, rcx
	mov r14, rdx
	cmp rdi, rsi
	jbe .L20639f
	lea rdx, [rip + data_26570e]
	mov rsi, r14
	call copy_utf8_string
	mov rdi, rax
.L20639f:
	mov rsi, r14
	mov rdx, rbx
	pop rbx
	pop r14
	pop rbp
	jmp copy_utf8_string
	.size append_with_separator, . - append_with_separator
.endif

// Writes a number with thousands separators.
.ifndef FROM_C_format_number_with_commas
	.section .text.format_number_with_commas,"ax",@progbits
	.globl format_number_with_commas
	.type format_number_with_commas,@function
format_number_with_commas:
.L20c6fe:
	cmp esi, 1000
	jb append_number
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov ecx, 1000
	mov eax, esi
	xor edx, edx
	div ecx
	mov ebx, edx
	mov esi, eax
	call .L20c6fe
	lea rsi, [rip + text_data_25fec0]
	mov rdi, rax
	call append_string
	mov rcx, rax
	push 100
	pop rsi
	mov di, 10
	push 10
	pop r8
.L20c741:
	test esi, esi
	je .L20c762
	mov eax, ebx
	xor edx, edx
	div esi
	xor edx, edx
	div di
	mov eax, esi
	or dl, 48
	mov byte ptr [rcx], dl
	cdq
	inc rcx
	idiv r8d
	mov esi, eax
	jmp .L20c741
.L20c762:
	mov byte ptr [rcx], 0
	mov rax, rcx
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size format_number_with_commas, . - format_number_with_commas
.endif

// Upper cases UTF-8 text while leaving tags and entities alone.
.ifndef FROM_C_uppercase_marked_text
	.section .text.uppercase_marked_text,"ax",@progbits
	.globl uppercase_marked_text
	.type uppercase_marked_text,@function
uppercase_marked_text:
	push rbx
	mov rax, rdi
	add rsi, -2
	xor ecx, ecx
	xor r11d, r11d
.L20dea1:
	movzx r8d, byte ptr [rdx]
	test r8d, r8d
	je .L20dfdf
	cmp rdi, rsi
	jae .L20dfdf
	lea r9, [rdx + 1]
	test r11b, r11b
	je .L20decd
	cmp r8b, r11b
	movzx r11d, r11b
	cmove r11d, ecx
	jmp .L20df49
.L20decd:
	cmp r8d, 60
	je .L20ded9
	cmp r8d, 38
	jne .L20dee9
.L20ded9:
	xor edx, edx
	cmp r8d, 60
	sete dl
	lea r11d, [rdx + 2*rdx + 59]
	jmp .L20df49
.L20dee9:
	lea r10d, [r8 - 97]
	cmp r10b, 25
	ja .L20def9
	add r8d, -32
	jmp .L20df46
.L20def9:
	lea r10d, [r8 + 62]
	cmp r10b, 29
	ja .L20df46
	movzx r11d, byte ptr [r9]
	test r11d, r11d
	je .L20df46
	mov r9d, r8d
	mov ebx, r11d
	and r9d, 31
	and ebx, 63
	shl r9d, 6
	lea r10d, [r9 + rbx]
	lea r9d, [r9 + rbx - 224]
	cmp r9d, 31
	setae r9b
	cmp r10d, 247
	sete bl
	or bl, r9b
	jne .L20df57
	add r10d, -32
	jmp .L20dfb1
.L20df46:
	xor r11d, r11d
.L20df49:
	mov byte ptr [rdi], r8b
	inc rdi
	mov rdx, r9
	jmp .L20dea1
.L20df57:
	and r8d, 30
	cmp r8d, 4
	jne .L20df8e
	lea r8d, [r10 - 313]
	cmp r8d, 16
	setb r8b
	cmp r10d, 377
	setae r9b
	or r9b, r8b
	xor r11b, r9b
	movzx r8d, r11b
	and r8d, 1
	sub r10d, r8d
	jmp .L20dfb1
.L20df8e:
	lea r8d, [r10 - 1072]
	cmp r8d, 47
	ja .L20dfb1
	lea r8d, [r10 - 80]
	cmp r10d, 1104
	lea r9d, [r10 - 32]
	cmovae r9d, r8d
	mov r10d, r9d
.L20dfb1:
	mov r8d, r10d
	and r10d, 63
	add rdx, 2
	xor r11d, r11d
	shr r8d, 6
	or r10d, 128
	mov r9, rdx
	or r8b, -64
	mov byte ptr [rdi], r8b
	inc rdi
	mov r8d, r10d
	jmp .L20df49
.L20dfdf:
	mov byte ptr [rdi], 0
	pop rbx
	ret
	.size uppercase_marked_text, . - uppercase_marked_text
.endif

// Appends a text to a buffer with an end limit.
.ifndef FROM_C_append_to_bounded_buffer
	.section .text.append_to_bounded_buffer,"ax",@progbits
	.globl append_to_bounded_buffer
	.type append_to_bounded_buffer,@function
append_to_bounded_buffer:
.L221d40:
	mov al, byte ptr [rsi]
	test al, al
	je .L221d5d
	mov rcx, qword ptr [rdi]
	cmp rcx, qword ptr [rdi + 8]
	jae .L221d5d
	lea rdx, [rcx + 1]
	inc rsi
	mov qword ptr [rdi], rdx
	mov byte ptr [rcx], al
	jmp .L221d40
.L221d5d:
	ret
	.size append_to_bounded_buffer, . - append_to_bounded_buffer
.endif

// Appends text escaping HTML characters and counting visible characters.
.ifndef FROM_C_append_escaped_html
	.section .text.append_escaped_html,"ax",@progbits
	.globl append_escaped_html
	.type append_escaped_html,@function
append_escaped_html:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov rbx, rsi
	mov r14, rdi
	mov r15d, edx
	push 32
	pop r13
	xor r12d, r12d
.L221d7c:
	cmp r15, r12
	je .L221e26
	mov rcx, qword ptr [r14 + 8]
	mov rax, qword ptr [r14]
	add rcx, -8
	cmp rax, rcx
	jae .L221e26
	movzx ecx, byte ptr [rbx + r12]
	mov edx, r13d
	cmp cl, 33
	cmovae edx, ecx
	xor r8d, r8d
	mov edi, edx
	mov esi, edx
	and edi, -8
	and esi, -64
	cmp edi, 240
	sete r8b
	inc r8d
	cmp esi, 128
	mov esi, 0
	cmove r8d, esi
	add dword ptr [r14 + 16], r8d
	cmp rcx, 62
	ja .L221e15
	movabs rsi, 5764607797912141824
	bt rsi, rcx
	jae .L221e15
	lea rsi, [rip + data_25e3fe]
	cmp cl, 62
	je .L221dfd
	lea rsi, [rip + aAmp]
.L221dfd:
	cmp cl, 60
	lea rax, [rip + aLt]
	mov rdi, r14
	cmove rsi, rax
	call append_to_bounded_buffer
	jmp .L221e1e
.L221e15:
	lea rcx, [rax + 1]
	mov qword ptr [r14], rcx
	mov byte ptr [rax], dl
.L221e1e:
	inc r12
	jmp .L221d7c
.L221e26:
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size append_escaped_html, . - append_escaped_html
.endif
