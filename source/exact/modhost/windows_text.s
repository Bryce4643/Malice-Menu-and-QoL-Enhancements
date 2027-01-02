// The exact code of modhost/windows_text.c, function by function. Assembled, it is byte for byte what the original has.
	.include "modhost/names.inc"
	.intel_syntax noprefix

// Converts UTF-8 text to UTF-16 with an optional output size limit.
.ifndef FROM_C_convert_utf8_to_utf16
	.section .text.convert_utf8_to_utf16,"ax",@progbits
	.globl convert_utf8_to_utf16
	.type convert_utf8_to_utf16,@function
convert_utf8_to_utf16:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov eax, ecx
	mov edi, ecx
	xor esi, esi
	mov r10d, 31
	xor r11d, r11d
.L40fe5:
	test eax, eax
	js .L40ff2
	cmp r11d, eax
	jge .L41111
.L40ff2:
	movsxd rcx, r11d
	mov bl, byte ptr [rdx + rcx]
	mov ecx, 3
	cmp bl, -17
	ja .L4100c
	mov ecx, 2
	cmp bl, -32
	jb .L41017
.L4100c:
	mov r14d, 63
	shr r14d, cl
	jmp .L41029
.L41017:
	xor ecx, ecx
	cmp bl, -64
	setae cl
	mov r14d, 255
	cmovae r14d, r10d
.L41029:
	movzx ebx, bl
	test eax, eax
	sets r15b
	and ebx, r14d
	inc r11d
	cmp r11d, eax
	setl r14b
	test ecx, ecx
	je .L410e0
	or r15b, r14b
	je .L410e0
	movsxd r11, r11d
.L41053:
	movzx r15d, byte ptr [rdx + r11]
	mov r14d, r15d
	and r14d, -64
	cmp r14d, 128
	jne .L41095
	test eax, eax
	sets r14b
	mov r12d, ebx
	shl r12d, 6
	and r15d, 63
	mov ebx, r15d
	or ebx, r12d
	inc r11
	cmp r11, rdi
	setl r15b
	cmp ecx, 2
	jl .L41095
	dec ecx
	or r14b, r15b
	jne .L41053
.L41095:
	cmp ebx, 65536
	jb .L410e0
	test r8, r8
	je .L41108
	cmp esi, r9d
	jge .L410be
	lea ecx, [rbx + 67043328]
	shr ecx, 10
	add ecx, 4294957056
	movsxd r14, esi
	mov word ptr [r8 + 2*r14], cx
.L410be:
	inc esi
	mov ecx, 1
	cmp esi, r9d
	jge .L410f4
	and ebx, 1023
	or ebx, 56320
	movsxd r14, esi
	mov word ptr [r8 + 2*r14], bx
	jmp .L410f4
.L410e0:
	mov ecx, ebx
	test r8, r8
	je .L410f4
	cmp esi, r9d
	jge .L410f4
	movsxd rbx, esi
	mov word ptr [r8 + 2*rbx], cx
.L410f4:
	inc esi
	test eax, eax
	jns .L40fe5
	test ecx, ecx
	jne .L40fe5
	jmp .L41111
.L41108:
	inc esi
	mov ecx, 1
	jmp .L410f4
.L41111:
	xor eax, eax
	cmp esi, r9d
	cmovle eax, esi
	test r9d, r9d
	cmove eax, esi
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size convert_utf8_to_utf16, . - convert_utf8_to_utf16
.endif

// Unsure: starts the UTF-16 to UTF-8 conversion when the output size is zero.
.ifndef FROM_C_convert_utf16_if_no_length
	.section .text.convert_utf16_if_no_length,"ax",@progbits
	.globl convert_utf16_if_no_length
	.type convert_utf16_if_no_length,@function
convert_utf16_if_no_length:
	xor eax, eax
	mov esi, 0
	test ecx, ecx
	je inside_412b6
	.size convert_utf16_if_no_length, . - convert_utf16_if_no_length
.endif

// Converts UTF-16 text with surrogate pairs to UTF-8.
.ifndef FROM_C_convert_utf16_to_utf8
	.section .text.convert_utf16_to_utf8,"ax",@progbits
	.globl convert_utf16_to_utf8
	.type convert_utf16_to_utf8,@function
convert_utf16_to_utf8:
	push rbp
	mov rbp, rsp
	push rbx
	xor edi, edi
	xor esi, esi
.L41140:
	movsxd r10, edi
	movzx r10d, word ptr [rdx + 2*r10]
	mov r11d, r10d
	and r11d, 64512
	cmp r11d, 55296
	jne .L41180
	lea r11d, [rdi + 1]
	test ecx, ecx
	js .L41168
	cmp r11d, ecx
	jge .L41180
.L41168:
	shl r10d, 10
	movsxd rdi, r11d
	movzx edi, word ptr [rdx + 2*rdi]
	add r10d, edi
	add r10d, 4238353408
	mov edi, r11d
.L41180:
	cmp r10d, 127
	ja .L411a4
	test r8, r8
	je .L41297
	cmp esi, r9d
	jge .L41297
	movsxd r11, esi
	mov byte ptr [r8 + r11], r10b
	jmp .L41297
.L411a4:
	cmp r10d, 2047
	ja .L411d8
	test r8, r8
	je .L4128b
	cmp esi, r9d
	jge .L411cd
	mov r11d, r10d
	shr r11d, 6
	or r11b, -64
	movsxd rbx, esi
	mov byte ptr [r8 + rbx], r11b
.L411cd:
	movsxd rsi, esi
	inc rsi
	jmp .L41275
.L411d8:
	cmp r10d, 65535
	ja .L41223
	test r8, r8
	je .L4128f
	cmp esi, r9d
	jge .L41201
	mov r11d, r10d
	shr r11d, 12
	or r11b, -32
	movsxd rbx, esi
	mov byte ptr [r8 + rbx], r11b
.L41201:
	movsxd rsi, esi
	lea r11, [rsi + 1]
	cmp r11d, r9d
	jge .L4121d
	mov ebx, r10d
	shr ebx, 6
	and bl, 63
	or bl, -128
	mov byte ptr [r8 + r11], bl
.L4121d:
	add rsi, 2
	jmp .L41275
.L41223:
	test r8, r8
	je .L41294
	cmp esi, r9d
	movsxd rsi, esi
	jge .L4123f
	mov r11d, r10d
	shr r11d, 18
	or r11b, -16
	mov byte ptr [r8 + rsi], r11b
.L4123f:
	lea r11, [rsi + 1]
	cmp r11d, r9d
	jge .L41258
	mov ebx, r10d
	shr ebx, 12
	and bl, 63
	or bl, -128
	mov byte ptr [r8 + r11], bl
.L41258:
	lea r11, [rsi + 2]
	cmp r11d, r9d
	jge .L41271
	mov ebx, r10d
	shr ebx, 6
	and bl, 63
	or bl, -128
	mov byte ptr [r8 + r11], bl
.L41271:
	add rsi, 3
.L41275:
	cmp esi, r9d
	jge .L41297
	mov r11d, r10d
	and r11b, 63
	or r11b, -128
	mov byte ptr [r8 + rsi], r11b
	jmp .L41297
.L4128b:
	inc esi
	jmp .L41297
.L4128f:
	add esi, 2
	jmp .L41297
.L41294:
	add esi, 3
.L41297:
	inc esi
	test ecx, ecx
	jns .L412a2
	test r10d, r10d
	je .L412b4
.L412a2:
	inc edi
	test ecx, ecx
	js .L41140
	cmp edi, ecx
	jl .L41140
.L412b4:
	pop rbx
	pop rbp
	.globl inside_412b6
inside_412b6:
	cmp esi, r9d
	cmovle eax, esi
	test r9d, r9d
	cmove eax, esi
	ret
	.size convert_utf16_to_utf8, . - convert_utf16_to_utf8
.endif

// Prepares a wide copy of a string argument, keeping small ids as they are.
.ifndef FROM_C_convert_ansi_argument
	.section .text.convert_ansi_argument,"ax",@progbits
	.globl convert_ansi_argument
	.type convert_ansi_argument,@function
convert_ansi_argument:
	mov qword ptr [rdi + 520], rsi
	cmp rsi, 65536
	jb inside_a2fc1
	.size convert_ansi_argument, . - convert_ansi_argument
.endif

// Converts to UTF-16 in the local buffer or a new one.
.ifndef FROM_C_widen_string_to_buffer
	.section .text.widen_string_to_buffer,"ax",@progbits
	.globl widen_string_to_buffer
	.type widen_string_to_buffer,@function
widen_string_to_buffer:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov r14d, edx
	mov r15, rsi
	mov rbx, rdi
	mov edi, 65001
	xor esi, esi
	mov rdx, r15
	mov ecx, r14d
	xor r8d, r8d
	xor r9d, r9d
	call convert_utf8_to_utf16
	mov r12d, r14d
	not r12d
	shr r12d, 31
	add r12d, eax
	cmp r12d, 260
	jg .La2f76
	mov qword ptr [rbx + 520], rbx
	mov r8, rbx
	jmp .La2f8e
.La2f76:
	lea edi, [r12 + r12]
	call malloc
	mov r8, rax
	mov qword ptr [rbx + 520], rax
	test rax, rax
	je .La2fb9
.La2f8e:
	mov edi, 65001
	xor esi, esi
	mov rdx, r15
	mov ecx, r14d
	mov r9d, r12d
	call convert_utf8_to_utf16
	test r14d, r14d
	js .La2fb9
	mov rax, qword ptr [rbx + 520]
	movsxd rcx, r12d
	mov word ptr [rax + 2*rcx - 2], 0
.La2fb9:
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	.globl inside_a2fc1
inside_a2fc1:
	ret
	.size widen_string_to_buffer, . - widen_string_to_buffer
.endif

// Converts both strings and calls lstrcmpiW.
.ifndef FROM_C_compare_strings_ignore_case_ansi
	.section .text.compare_strings_ignore_case_ansi,"ax",@progbits
	.globl compare_strings_ignore_case_ansi
	.type compare_strings_ignore_case_ansi,@function
compare_strings_ignore_case_ansi:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 1096
	mov r14, rsi
	mov r12, rdi
	cmp byte ptr [rip + windows_text_byte_3bf738], 1
	jne .La3f23
	mov r15, qword ptr [rip + windows_text_long_3bf730]
.La3e98:
	lea rbx, [rbp - 568]
	mov rdi, rbx
	mov rsi, r12
	mov edx, 4294967295
	call convert_ansi_argument
	mov r12, qword ptr [rbx + 520]
	lea r13, [rbp - 1096]
	mov rdi, r13
	mov rsi, r14
	mov edx, 4294967295
	call convert_ansi_argument
	mov rdx, qword ptr [r13 + 520]
	mov rcx, r12
	call r15
	mov r14d, eax
	mov rdi, qword ptr [r13 + 520]
	cmp rdi, r13
	je .La3ef7
	cmp rdi, 65536
	jb .La3ef7
	call free
.La3ef7:
	mov rdi, qword ptr [rbp - 48]
	cmp rdi, rbx
	je .La3f0e
	cmp rdi, 65536
	jb .La3f0e
	call free
.La3f0e:
	mov eax, r14d
	add rsp, 1096
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.La3f23:
	lea rdi, [rip + aLstrcmpiw]
	call find_builtin_windows_function
	mov r15, rax
	mov qword ptr [rip + windows_text_long_3bf730], rax
	mov byte ptr [rip + windows_text_byte_3bf738], 1
	jmp .La3e98
	int3
	.size compare_strings_ignore_case_ansi, . - compare_strings_ignore_case_ansi
.endif

// Converts wide text into a limited buffer and flags truncation.
.ifndef FROM_C_narrow_into_limited_buffer
	.section .text.narrow_into_limited_buffer,"ax",@progbits
	.globl narrow_into_limited_buffer
	.type narrow_into_limited_buffer,@function
narrow_into_limited_buffer:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 56
	mov dword ptr [rbp - 48], ecx
	mov qword ptr [rbp - 56], rdx
	mov qword ptr [rbp - 72], rdi
	mov byte ptr [r8], 1
	test esi, esi
	jle .La4cef
	xor r13d, r13d
	lea r9, [rbp - 64]
	xor r12d, r12d
	mov dword ptr [rbp - 44], esi
.La4c4f:
	movsxd rax, r13d
	mov rcx, qword ptr [rbp - 72]
	lea rdx, [rcx + 2*rax]
	movzx ecx, word ptr [rdx]
	and ecx, 64512
	cmp ecx, 55296
	sete cl
	inc eax
	cmp eax, esi
	setl al
	and al, cl
	movzx r15d, al
	inc r15d
	xorps xmm0, xmm0
	movups xmmword ptr [rsp], xmm0
	mov edi, 65001
	xor esi, esi
	mov ecx, r15d
	mov r14, r8
	mov r8, r9
	mov r9d, 8
	call convert_utf16_if_no_length
	lea ebx, [rax + r12]
	cmp ebx, dword ptr [rbp - 48]
	setb byte ptr [r14]
	jae .La4cd3
	mov edi, r12d
	add rdi, qword ptr [rbp - 56]
	mov edx, eax
	lea r12, [rbp - 64]
	mov rsi, r12
	call memcpy_import
	mov r8, r14
	add r13d, r15d
	mov esi, dword ptr [rbp - 44]
	cmp r13d, esi
	mov r9, r12
	jl .La4ce0
	jmp .La4cf1
.La4cd3:
	mov r8, r14
	mov ebx, r12d
	mov esi, dword ptr [rbp - 44]
	lea r9, [rbp - 64]
.La4ce0:
	cmp byte ptr [r8], 0
	mov r12d, ebx
	jne .La4c4f
	jmp .La4cf1
.La4cef:
	xor ebx, ebx
.La4cf1:
	mov eax, ebx
	mov rcx, qword ptr [rbp - 56]
	mov byte ptr [rcx + rax], 0
	mov eax, ebx
	add rsp, 56
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size narrow_into_limited_buffer, . - narrow_into_limited_buffer
.endif

// Converts a wide result into the caller's buffer and returns its length.
.ifndef FROM_C_copy_wide_result_ansi
	.section .text.copy_wide_result_ansi,"ax",@progbits
	.globl copy_wide_result_ansi
	.type copy_wide_result_ansi,@function
copy_wide_result_ansi:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov r13d, ecx
	mov rbx, rdx
	mov r14d, esi
	mov r12, rdi
	xorps xmm0, xmm0
	movups xmmword ptr [rsp], xmm0
	mov edi, 65001
	xor esi, esi
	mov rdx, r12
	mov ecx, r14d
	xor r8d, r8d
	xor r9d, r9d
	call convert_utf16_if_no_length
	mov r15d, eax
	test rbx, rbx
	je .La4e02
	cmp r15d, r13d
	jae .La4e02
	test r15d, r15d
	je .La4df9
	xorps xmm0, xmm0
	movups xmmword ptr [rsp], xmm0
	mov edi, 65001
	xor esi, esi
	mov rdx, r12
	mov ecx, r14d
	mov r8, rbx
	mov r9d, r15d
	call convert_utf16_if_no_length
.La4df9:
	movsxd rax, r15d
	mov byte ptr [rbx + rax], 0
	jmp .La4e05
.La4e02:
	inc r15d
.La4e05:
	mov eax, r15d
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size copy_wide_result_ansi, . - copy_wide_result_ansi
.endif

// Formats a date through GetDateFormatW and returns narrow text.
.ifndef FROM_C_GetDateFormatA
	.section .text.GetDateFormatA,"ax",@progbits
	.globl GetDateFormatA
	.type GetDateFormatA,@function
GetDateFormatA:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 1128
	mov dword ptr [rbp - 44], r9d
	mov qword ptr [rbp - 56], r8
	mov r14, rcx
	mov qword ptr [rbp - 64], rdx
	mov r12d, esi
	mov r13d, edi
	cmp byte ptr [rip + windows_text_byte_3bf938], 1
	jne .La598a
	mov rbx, qword ptr [rip + windows_text_long_3bf930]
.La58cc:
	lea r15, [rbp - 1120]
	mov rdi, r15
	mov rsi, r14
	mov edx, 4294967295
	call convert_ansi_argument
	mov r9, qword ptr [r15 + 520]
	lea rax, [rbp - 592]
	mov qword ptr [rsp + 32], rax
	mov dword ptr [rsp + 40], 260
	mov ecx, r13d
	mov edx, r12d
	mov r8, qword ptr [rbp - 64]
	call rbx
	mov ebx, eax
	mov rdi, qword ptr [r15 + 520]
	cmp rdi, r15
	je .La5926
	cmp rdi, 65536
	jb .La5926
	call free
.La5926:
	test ebx, ebx
	je .La5976
	xor esi, esi
.La592c:
	cmp word ptr [rbp + 2*rsi - 592], 0
	lea rsi, [rsi + 1]
	jne .La592c
	dec esi
	xor ecx, ecx
	mov ebx, dword ptr [rbp - 44]
	test ebx, ebx
	mov rdx, qword ptr [rbp - 56]
	cmovle rdx, rcx
	cmovg ecx, ebx
	lea rdi, [rbp - 592]
	call copy_wide_result_ansi
	test ebx, ebx
	jle .La5978
	cmp eax, ebx
	jae .La5967
	inc eax
	jmp .La5978
.La5967:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 122
.La5976:
	xor eax, eax
.La5978:
	add rsp, 1128
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.La598a:
	lea rdi, [rip + aGetdateformatw]
	call find_builtin_windows_function
	mov rbx, rax
	mov qword ptr [rip + windows_text_long_3bf930], rax
	mov byte ptr [rip + windows_text_byte_3bf938], 1
	jmp .La58cc
	.size GetDateFormatA, . - GetDateFormatA
.endif

// Formats a time through GetTimeFormatW and returns narrow text.
.ifndef FROM_C_GetTimeFormatA
	.section .text.GetTimeFormatA,"ax",@progbits
	.globl GetTimeFormatA
	.type GetTimeFormatA,@function
GetTimeFormatA:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 1128
	mov dword ptr [rbp - 44], r9d
	mov qword ptr [rbp - 56], r8
	mov r14, rcx
	mov qword ptr [rbp - 64], rdx
	mov r12d, esi
	mov r13d, edi
	cmp byte ptr [rip + windows_text_byte_3bf948], 1
	jne .La5aa7
	mov rbx, qword ptr [rip + windows_text_long_3bf940]
.La59e9:
	lea r15, [rbp - 1120]
	mov rdi, r15
	mov rsi, r14
	mov edx, 4294967295
	call convert_ansi_argument
	mov r9, qword ptr [r15 + 520]
	lea rax, [rbp - 592]
	mov qword ptr [rsp + 32], rax
	mov dword ptr [rsp + 40], 260
	mov ecx, r13d
	mov edx, r12d
	mov r8, qword ptr [rbp - 64]
	call rbx
	mov ebx, eax
	mov rdi, qword ptr [r15 + 520]
	cmp rdi, r15
	je .La5a43
	cmp rdi, 65536
	jb .La5a43
	call free
.La5a43:
	test ebx, ebx
	je .La5a93
	xor esi, esi
.La5a49:
	cmp word ptr [rbp + 2*rsi - 592], 0
	lea rsi, [rsi + 1]
	jne .La5a49
	dec esi
	xor ecx, ecx
	mov ebx, dword ptr [rbp - 44]
	test ebx, ebx
	mov rdx, qword ptr [rbp - 56]
	cmovle rdx, rcx
	cmovg ecx, ebx
	lea rdi, [rbp - 592]
	call copy_wide_result_ansi
	test ebx, ebx
	jle .La5a95
	cmp eax, ebx
	jae .La5a84
	inc eax
	jmp .La5a95
.La5a84:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 122
.La5a93:
	xor eax, eax
.La5a95:
	add rsp, 1128
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.La5aa7:
	lea rdi, [rip + aGettimeformatw]
	call find_builtin_windows_function
	mov rbx, rax
	mov qword ptr [rip + windows_text_long_3bf940], rax
	mov byte ptr [rip + windows_text_byte_3bf948], 1
	jmp .La59e9
	.size GetTimeFormatA, . - GetTimeFormatA
.endif

// Compares two narrow strings by converting them and calling CompareStringW.
.ifndef FROM_C_CompareStringA
	.section .text.CompareStringA,"ax",@progbits
	.globl CompareStringA
	.type CompareStringA,@function
CompareStringA:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 1128
	mov r12d, r9d
	mov r13, r8
	mov r15d, ecx
	mov rbx, rdx
	cmp byte ptr [rip + windows_text_byte_3bf958], 0
	je .La5bd1
.La5af6:
	test rbx, rbx
	je .La5bac
	test r13, r13
	je .La5bac
	mov rax, qword ptr [rip + windows_text_long_3bf950]
	mov qword ptr [rbp - 56], rax
	lea r14, [rbp - 584]
	mov dword ptr [rbp - 44], edi
	mov rdi, r14
	mov dword ptr [rbp - 48], esi
	mov rsi, rbx
	mov edx, r15d
	call convert_ansi_argument
	mov rbx, qword ptr [r14 + 520]
	lea r15, [rbp - 1112]
	mov rdi, r15
	mov rsi, r13
	mov edx, r12d
	call convert_ansi_argument
	mov rax, qword ptr [r15 + 520]
	mov qword ptr [rsp + 32], rax
	mov dword ptr [rsp + 40], 4294967295
	mov ecx, dword ptr [rbp - 44]
	mov edx, dword ptr [rbp - 48]
	mov r8, rbx
	mov r9d, 4294967295
	call qword ptr [rbp - 56]
	mov ebx, eax
	mov rdi, qword ptr [r15 + 520]
	cmp rdi, r15
	je .La5b8c
	cmp rdi, 65536
	jb .La5b8c
	call free
.La5b8c:
	mov rdi, qword ptr [rbp - 64]
	lea rax, [rbp - 584]
	cmp rdi, rax
	je .La5bbd
	cmp rdi, 65536
	jb .La5bbd
	call free
	jmp .La5bbd
.La5bac:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 87
	xor ebx, ebx
.La5bbd:
	mov eax, ebx
	add rsp, 1128
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.La5bd1:
	mov dword ptr [rbp - 44], edi
	lea rdi, [rip + aComparestringw]
	mov r14d, esi
	call find_builtin_windows_function
	mov edi, dword ptr [rbp - 44]
	mov esi, r14d
	mov qword ptr [rip + windows_text_long_3bf950], rax
	mov byte ptr [rip + windows_text_byte_3bf958], 1
	jmp .La5af6
	.size CompareStringA, . - CompareStringA
.endif

// Maps a narrow string through LCMapStringW.
.ifndef FROM_C_LCMapStringA
	.section .text.LCMapStringA,"ax",@progbits
	.globl LCMapStringA
	.type LCMapStringA,@function
LCMapStringA:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 600
	mov ebx, r9d
	mov r12d, ecx
	mov r14, rdx
	mov r13d, esi
	mov r15d, edi
	cmp byte ptr [rip + windows_text_byte_3bf968], 0
	je .La5d8d
.La5c2c:
	test r14, r14
	je .La5ceb
	test r12d, r12d
	je .La5ceb
	mov qword ptr [rbp - 48], r8
	mov edx, r12d
	jns .La5c54
	mov rdi, r14
	call strlen
	mov rdx, rax
	inc edx
.La5c54:
	lea rdi, [rbp - 584]
	mov rsi, r14
	call convert_ansi_argument
	xor eax, eax
	mov qword ptr [rbp - 56], rax
	mov edi, 65001
	xor esi, esi
	mov rdx, r14
	mov ecx, r12d
	xor r8d, r8d
	xor r9d, r9d
	call convert_utf8_to_utf16
	mov r14d, eax
	movsxd rdi, eax
	add rdi, rdi
	call malloc
	mov r12, rax
	test rax, rax
	je .La5cff
	mov r8, qword ptr [rbp - 64]
	mov dword ptr [rsp + 40], r14d
	mov qword ptr [rsp + 32], r12
	mov ecx, r15d
	mov edx, r13d
	mov r9d, r14d
	call qword ptr [rip + windows_text_long_3bf960]
	mov r13d, 0
	test eax, eax
	je .La5d02
	mov r14d, eax
	xorps xmm0, xmm0
	movups xmmword ptr [rsp], xmm0
	mov edi, 65001
	xor esi, esi
	mov rdx, r12
	mov ecx, eax
	xor r8d, r8d
	xor r9d, r9d
	call convert_utf16_if_no_length
	mov r13d, eax
	mov eax, r14d
	mov qword ptr [rbp - 56], rax
	jmp .La5d02
.La5ceb:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 87
	xor r13d, r13d
	jmp .La5d78
.La5cff:
	xor r13d, r13d
.La5d02:
	test ebx, ebx
	je .La5d52
	cmp r13d, ebx
	jg .La5d31
	test r13d, r13d
	je .La5d31
	xorps xmm0, xmm0
	movups xmmword ptr [rsp], xmm0
	mov edi, 65001
	xor esi, esi
	mov rdx, r12
	mov rcx, qword ptr [rbp - 56]
	mov r8, qword ptr [rbp - 48]
	mov r9d, ebx
	call convert_utf16_if_no_length
.La5d31:
	mov rdi, r12
	call free
	cmp r13d, ebx
	jle .La5d5a
	call get_current_thread_block
	mov dword ptr [rax + 7820], 122
	xor r13d, r13d
	jmp .La5d5a
.La5d52:
	mov rdi, r12
	call free
.La5d5a:
	mov rdi, qword ptr [rbp - 64]
	lea rax, [rbp - 584]
	cmp rdi, rax
	je .La5d78
	cmp rdi, 65536
	jb .La5d78
	call free
.La5d78:
	mov eax, r13d
	add rsp, 600
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.La5d8d:
	lea rdi, [rip + aLcmapstringw]
	mov qword ptr [rbp - 48], r8
	call find_builtin_windows_function
	mov r8, qword ptr [rbp - 48]
	mov qword ptr [rip + windows_text_long_3bf960], rax
	mov byte ptr [rip + windows_text_byte_3bf968], 1
	jmp .La5c2c
	.size LCMapStringA, . - LCMapStringA
.endif

// Gets character types of narrow text one byte at a time through GetStringTypeW.
.ifndef FROM_C_GetStringTypeA
	.section .text.GetStringTypeA,"ax",@progbits
	.globl GetStringTypeA
	.type GetStringTypeA,@function
GetStringTypeA:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 48
	mov rbx, r8
	mov r12d, ecx
	mov r14, rdx
	mov r15d, esi
	cmp byte ptr [rip + windows_text_byte_3bf978], 0
	je .La5e78
.La5ddc:
	test r12d, r12d
	jns .La5def
	mov rdi, r14
	call strlen
	mov r12, rax
	inc r12d
.La5def:
	test r12d, r12d
	jle .La5e62
	movzx eax, byte ptr [r14]
	lea rdx, [rbp - 34]
	mov word ptr [rdx], ax
	mov ecx, r15d
	mov r8d, 1
	mov r9, rbx
	call qword ptr [rip + windows_text_long_3bf970]
	test eax, eax
	je .La5e69
	mov edi, r12d
	add rbx, 2
	mov ecx, 1
	lea rsi, [rbp - 34]
.La5e25:
	mov r12, rcx
	cmp rdi, rcx
	je .La5e58
	movzx eax, byte ptr [r14 + r12]
	mov word ptr [rbp - 34], ax
	mov ecx, r15d
	mov rdx, rsi
	mov r8d, 1
	mov r9, rbx
	call qword ptr [rip + windows_text_long_3bf970]
	lea rcx, [r12 + 1]
	add rbx, 2
	test eax, eax
	jne .La5e25
.La5e58:
	xor eax, eax
	cmp r12, rdi
	setae al
	jmp .La5e6b
.La5e62:
	mov eax, 1
	jmp .La5e6b
.La5e69:
	xor eax, eax
.La5e6b:
	add rsp, 48
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
.La5e78:
	lea rdi, [rip + aGetstringtypew]
	call find_builtin_windows_function
	mov qword ptr [rip + windows_text_long_3bf970], rax
	mov byte ptr [rip + windows_text_byte_3bf978], 1
	jmp .La5ddc
	.size GetStringTypeA, . - GetStringTypeA
.endif

// Calls the given callback once with the locale id 00000409.
.ifndef FROM_C_EnumSystemLocalesW
	.section .text.EnumSystemLocalesW,"ax",@progbits
	.globl EnumSystemLocalesW
	.type EnumSystemLocalesW,@function
EnumSystemLocalesW:
	push rbp
	mov rbp, rsp
	sub rsp, 32
	test rdi, rdi
	je .La5eb4
	lea rcx, [rip + a00000409]
	call rdi
	mov eax, 1
	jmp .La5ec5
.La5eb4:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 87
	xor eax, eax
.La5ec5:
	add rsp, 32
	pop rbp
	ret
	.size EnumSystemLocalesW, . - EnumSystemLocalesW
.endif

// Returns the length of a narrow string, zero for a null pointer.
.ifndef FROM_C_lstrlenA
	.section .text.lstrlenA,"ax",@progbits
	.globl lstrlenA
	.type lstrlenA,@function
lstrlenA:
	test rdi, rdi
	.byte 0x74,0x0b
	.size lstrlenA, . - lstrlenA
.endif

// Returns the string length from the shared length routine.
.ifndef FROM_C_measure_narrow_string
	.section .text.measure_narrow_string,"ax",@progbits
	.globl measure_narrow_string
	.type measure_narrow_string,@function
measure_narrow_string:
	push rbp
	mov rbp, rsp
	call strlen
	pop rbp
	ret
	.globl inside_a5edb
inside_a5edb:
	xor eax, eax
	ret
	.size measure_narrow_string, . - measure_narrow_string
.endif

// Compares two narrow strings and handles null pointers.
.ifndef FROM_C_lstrcmpA
	.section .text.lstrcmpA,"ax",@progbits
	.globl lstrcmpA
	.type lstrcmpA,@function
lstrcmpA:
	push rbp
	mov rbp, rsp
	test rdi, rdi
	je .La5ef2
	test rsi, rsi
	je .La5ef2
	pop rbp
	jmp strcmp
.La5ef2:
	xor eax, eax
	test rdi, rdi
	setne al
	cmp rsi, 1
	adc eax, -1
	pop rbp
	ret
	.size lstrcmpA, . - lstrcmpA
.endif

// Compares two wide strings, checking for null pointers first.
.ifndef FROM_C_lstrcmpW
	.section .text.lstrcmpW,"ax",@progbits
	.globl lstrcmpW
	.type lstrcmpW,@function
lstrcmpW:
	test rdi, rdi
	.byte 0x74,0x31
	test rsi, rsi
	.byte 0x74,0x2c
	.size lstrcmpW, . - lstrcmpW
.endif

// Compares two non-null wide strings character by character.
.ifndef FROM_C_compare_wide_string_characters
	.section .text.compare_wide_string_characters,"ax",@progbits
	.globl compare_wide_string_characters
	.type compare_wide_string_characters,@function
compare_wide_string_characters:
	push rbp
	mov rbp, rsp
	movzx eax, word ptr [rdi]
	test ax, ax
	je .La5f49
	add rdi, 2
.La5f1d:
	cmp ax, word ptr [rsi]
	jne .La5f34
	add rsi, 2
	movzx eax, word ptr [rdi]
	add rdi, 2
	test ax, ax
	jne .La5f1d
	xor eax, eax
.La5f34:
	movzx eax, ax
	jmp .La5f4b
	.globl inside_a5f39
inside_a5f39:
	xor eax, eax
	test rdi, rdi
	setne al
	cmp rsi, 1
	adc eax, -1
	ret
.La5f49:
	xor eax, eax
.La5f4b:
	movzx ecx, word ptr [rsi]
	sub eax, ecx
	pop rbp
	ret
	.size compare_wide_string_characters, . - compare_wide_string_characters
.endif

// Copies a narrow string.
.ifndef FROM_C_lstrcpyA
	.section .text.lstrcpyA,"ax",@progbits
	.globl lstrcpyA
	.type lstrcpyA,@function
lstrcpyA:
	push rbp
	mov rbp, rsp
	xor eax, eax
	test rdi, rdi
	je .La5f85
	test rsi, rsi
	je .La5f85
	xor eax, eax
.La5f64:
	mov cl, byte ptr [rsi + rax]
	test cl, cl
	je .La5f7e
	mov byte ptr [rdi + rax], cl
	inc rax
	cmp rax, 2147483646
	jne .La5f64
	mov eax, 2147483646
.La5f7e:
	mov byte ptr [rdi + rax], 0
	mov rax, rdi
.La5f85:
	pop rbp
	ret
	.size lstrcpyA, . - lstrcpyA
.endif

// Copies a narrow string into a buffer of limited size and terminates it.
.ifndef FROM_C_lstrcpynA
	.section .text.lstrcpynA,"ax",@progbits
	.globl lstrcpynA
	.type lstrcpynA,@function
lstrcpynA:
	push rbp
	mov rbp, rsp
	xor eax, eax
	test rdi, rdi
	je .La5fcc
	test rsi, rsi
	je .La5fcc
	test edx, edx
	jle .La5fcc
	cmp edx, 2
	jb .La5fbd
	dec edx
	mov ecx, edx
	xor eax, eax
.La5fa6:
	mov r8b, byte ptr [rsi + rax]
	test r8b, r8b
	je .La5fc1
	mov byte ptr [rdi + rax], r8b
	inc rax
	cmp rcx, rax
	jne .La5fa6
	jmp .La5fc3
.La5fbd:
	xor eax, eax
	jmp .La5fc5
.La5fc1:
	mov edx, eax
.La5fc3:
	mov eax, edx
.La5fc5:
	mov byte ptr [rdi + rax], 0
	mov rax, rdi
.La5fcc:
	pop rbp
	ret
	.size lstrcpynA, . - lstrcpynA
.endif

// Copies a wide string.
.ifndef FROM_C_lstrcpyW
	.section .text.lstrcpyW,"ax",@progbits
	.globl lstrcpyW
	.type lstrcpyW,@function
lstrcpyW:
	push rbp
	mov rbp, rsp
	xor eax, eax
	test rdi, rdi
	je .La6006
	test rsi, rsi
	je .La6006
	xor eax, eax
.La5fe0:
	movzx ecx, word ptr [rsi + 2*rax]
	test cx, cx
	je .La5ffd
	mov word ptr [rdi + 2*rax], cx
	inc rax
	cmp rax, 2147483646
	jne .La5fe0
	mov eax, 2147483646
.La5ffd:
	mov word ptr [rdi + 2*rax], 0
	mov rax, rdi
.La6006:
	pop rbp
	ret
	.size lstrcpyW, . - lstrcpyW
.endif

// Copies a wide string into a buffer of limited size and terminates it.
.ifndef FROM_C_lstrcpynW
	.section .text.lstrcpynW,"ax",@progbits
	.globl lstrcpynW
	.type lstrcpynW,@function
lstrcpynW:
	push rbp
	mov rbp, rsp
	xor eax, eax
	test rdi, rdi
	je .La6052
	test rsi, rsi
	je .La6052
	test edx, edx
	jle .La6052
	cmp edx, 2
	jb .La6041
	dec edx
	mov ecx, edx
	xor eax, eax
.La6027:
	movzx r8d, word ptr [rsi + 2*rax]
	test r8w, r8w
	je .La6045
	mov word ptr [rdi + 2*rax], r8w
	inc rax
	cmp rcx, rax
	jne .La6027
	jmp .La6047
.La6041:
	xor eax, eax
	jmp .La6049
.La6045:
	mov edx, eax
.La6047:
	mov eax, edx
.La6049:
	mov word ptr [rdi + 2*rax], 0
	mov rax, rdi
.La6052:
	pop rbp
	ret
	.size lstrcpynW, . - lstrcpynW
.endif

// Appends a narrow string, checking for null pointers first.
.ifndef FROM_C_lstrcatA
	.section .text.lstrcatA,"ax",@progbits
	.globl lstrcatA
	.type lstrcatA,@function
lstrcatA:
	xor eax, eax
	test rdi, rdi
	.byte 0x74,0x3c
	test rsi, rsi
	.byte 0x74,0x37
	.size lstrcatA, . - lstrcatA
.endif

// Finds the end of a narrow string and copies another one there.
.ifndef FROM_C_append_narrow_string
	.section .text.append_narrow_string,"ax",@progbits
	.globl append_narrow_string
	.type append_narrow_string,@function
append_narrow_string:
	push rbp
	mov rbp, rsp
	mov rax, rdi
.La6067:
	cmp byte ptr [rax], 0
	lea rax, [rax + 1]
	jne .La6067
	xor ecx, ecx
.La6072:
	mov dl, byte ptr [rsi + rcx]
	test dl, dl
	je .La608e
	mov byte ptr [rax + rcx - 1], dl
	inc rcx
	cmp rcx, 2147483646
	jne .La6072
	mov ecx, 2147483646
.La608e:
	mov byte ptr [rcx + rax - 1], 0
	mov rax, rdi
	pop rbp
	.globl inside_a6097
inside_a6097:
	ret
	.size append_narrow_string, . - append_narrow_string
.endif

// Appends a wide string, checking for null pointers first.
.ifndef FROM_C_lstrcatW
	.section .text.lstrcatW,"ax",@progbits
	.globl lstrcatW
	.type lstrcatW,@function
lstrcatW:
	xor eax, eax
	test rdi, rdi
	.byte 0x74,0x47
	test rsi, rsi
	.byte 0x74,0x42
	.size lstrcatW, . - lstrcatW
.endif

// Finds the end of a wide string and copies another one there.
.ifndef FROM_C_append_wide_string
	.section .text.append_wide_string,"ax",@progbits
	.globl append_wide_string
	.type append_wide_string,@function
append_wide_string:
	push rbp
	mov rbp, rsp
	mov rcx, rdi
.La60ab:
	mov rax, rcx
	add rcx, 2
	cmp word ptr [rax], 0
	jne .La60ab
	xor edx, edx
.La60ba:
	movzx r8d, word ptr [rsi + 2*rdx]
	test r8w, r8w
	je .La60dc
	mov word ptr [rcx + 2*rdx - 2], r8w
	inc rdx
	cmp rdx, 2147483646
	jne .La60ba
	mov edx, 2147483646
.La60dc:
	mov word ptr [rax + 2*rdx], 0
	mov rax, rdi
	pop rbp
	.globl inside_a60e6
inside_a60e6:
	ret
	.size append_wide_string, . - append_wide_string
.endif

// Lowers one character, or a whole narrow string in place.
.ifndef FROM_C_CharLowerA
	.section .text.CharLowerA,"ax",@progbits
	.globl CharLowerA
	.type CharLowerA,@function
CharLowerA:
	mov rax, rdi
	cmp rdi, 65536
	.byte 0x72,0x2f
	mov cl, byte ptr [rax]
	test cl, cl
	.byte 0x74,0x28
	.size CharLowerA, . - CharLowerA
.endif

// Lowers each ASCII letter of a narrow string in place.
.ifndef FROM_C_lower_narrow_string_in_place
	.section .text.lower_narrow_string_in_place,"ax",@progbits
	.globl lower_narrow_string_in_place
	.type lower_narrow_string_in_place,@function
lower_narrow_string_in_place:
	push rbp
	mov rbp, rsp
	lea rdx, [rax + 1]
.La6101:
	lea esi, [rcx - 65]
	cmp sil, 26
	setb sil
	shl sil, 5
	add sil, cl
	mov byte ptr [rdx - 1], sil
	mov cl, byte ptr [rdx]
	inc rdx
	test cl, cl
	jne .La6101
	pop rbp
	.globl inside_a6121
inside_a6121:
	ret
	.globl inside_a6122
inside_a6122:
	lea ecx, [rax - 65]
	xor edx, edx
	cmp cl, 26
	setb dl
	shl edx, 5
	add edx, eax
	movzx eax, dl
	ret
	.size lower_narrow_string_in_place, . - lower_narrow_string_in_place
.endif

// Uppers one character, or a whole narrow string in place.
.ifndef FROM_C_CharUpperA
	.section .text.CharUpperA,"ax",@progbits
	.globl CharUpperA
	.type CharUpperA,@function
CharUpperA:
	mov rax, rdi
	cmp rdi, 65536
	.byte 0x72,0x33
	mov dl, byte ptr [rax]
	test dl, dl
	.byte 0x74,0x2c
	.size CharUpperA, . - CharUpperA
.endif

// Uppers each ASCII letter of a narrow string in place.
.ifndef FROM_C_upper_narrow_string_in_place
	.section .text.upper_narrow_string_in_place,"ax",@progbits
	.globl upper_narrow_string_in_place
	.type upper_narrow_string_in_place,@function
upper_narrow_string_in_place:
	push rbp
	mov rbp, rsp
	lea rcx, [rax + 1]
.La6150:
	lea esi, [rdx - 97]
	cmp sil, 26
	setae sil
	shl sil, 5
	add sil, dl
	add sil, -32
	mov byte ptr [rcx - 1], sil
	mov dl, byte ptr [rcx]
	inc rcx
	test dl, dl
	jne .La6150
	pop rbp
	.globl inside_a6174
inside_a6174:
	ret
	.globl inside_a6175
inside_a6175:
	lea ecx, [rax - 97]
	lea edx, [rax + 224]
	cmp cl, 26
	cmovae edx, eax
	movzx eax, dl
	ret
	.size upper_narrow_string_in_place, . - upper_narrow_string_in_place
.endif

// Lowers one wide character, or a whole wide string in place.
.ifndef FROM_C_CharLowerW
	.section .text.CharLowerW,"ax",@progbits
	.globl CharLowerW
	.type CharLowerW,@function
CharLowerW:
	mov rax, rdi
	cmp rdi, 65536
	.byte 0x72,0x45
	movzx ecx, word ptr [rax]
	test cx, cx
	.byte 0x74,0x64
	.size CharLowerW, . - CharLowerW
.endif

// Lowers each letter of a wide string in place.
.ifndef FROM_C_lower_wide_string_in_place
	.section .text.lower_wide_string_in_place,"ax",@progbits
	.globl lower_wide_string_in_place
	.type lower_wide_string_in_place,@function
lower_wide_string_in_place:
	push rbp
	mov rbp, rsp
	lea rdx, [rax + 2]
.La61a4:
	lea esi, [rcx - 65]
	cmp si, 26
	jb .La61c4
	movzx esi, cx
	cmp esi, 215
	je .La61c7
	lea esi, [rcx - 192]
	cmp si, 30
	ja .La61c7
.La61c4:
	add ecx, 32
.La61c7:
	mov word ptr [rdx - 2], cx
	movzx ecx, word ptr [rdx]
	add rdx, 2
	test cx, cx
	jne .La61a4
	pop rbp
	ret
	.globl inside_a61d9
inside_a61d9:
	lea ecx, [rax - 65]
	cmp cx, 26
	jb .La61f9
	movzx ecx, ax
	cmp ecx, 215
	je .La61fd
	lea ecx, [rax - 192]
	cmp cx, 30
	ja .La61fd
.La61f9:
	add rax, 32
.La61fd:
	movzx eax, ax
	.globl inside_a6200
inside_a6200:
	ret
	.size lower_wide_string_in_place, . - lower_wide_string_in_place
.endif

// Uppers one wide character, or a whole wide string in place.
.ifndef FROM_C_CharUpperW
	.section .text.CharUpperW,"ax",@progbits
	.globl CharUpperW
	.type CharUpperW,@function
CharUpperW:
	mov rax, rdi
	cmp rdi, 65536
	.byte 0x72,0x45
	movzx ecx, word ptr [rax]
	test cx, cx
	.byte 0x74,0x66
	.size CharUpperW, . - CharUpperW
.endif

// Uppers each letter of a wide string in place.
.ifndef FROM_C_upper_wide_string_in_place
	.section .text.upper_wide_string_in_place,"ax",@progbits
	.globl upper_wide_string_in_place
	.type upper_wide_string_in_place,@function
upper_wide_string_in_place:
	push rbp
	mov rbp, rsp
	lea rdx, [rax + 2]
.La621d:
	lea esi, [rcx - 97]
	cmp si, 26
	jb .La623d
	movzx esi, cx
	cmp esi, 247
	je .La6240
	lea esi, [rcx - 224]
	cmp si, 30
	ja .La6240
.La623d:
	add ecx, -32
.La6240:
	mov word ptr [rdx - 2], cx
	movzx ecx, word ptr [rdx]
	add rdx, 2
	test cx, cx
	jne .La621d
	pop rbp
	ret
	.globl inside_a6252
inside_a6252:
	lea ecx, [rax - 97]
	cmp cx, 26
	jb .La6272
	movzx ecx, ax
	cmp ecx, 247
	je .La6278
	lea ecx, [rax - 224]
	cmp cx, 30
	ja .La6278
.La6272:
	add rax, 65504
.La6278:
	movzx eax, ax
	.globl inside_a627b
inside_a627b:
	ret
	.size upper_wide_string_in_place, . - upper_wide_string_in_place
.endif

// Lowers a counted narrow buffer in place.
.ifndef FROM_C_CharLowerBuffA
	.section .text.CharLowerBuffA,"ax",@progbits
	.globl CharLowerBuffA
	.type CharLowerBuffA,@function
CharLowerBuffA:
	push rbp
	mov rbp, rsp
	test rdi, rdi
	je .La62af
	test esi, esi
	je .La62af
	mov eax, esi
	xor ecx, ecx
.La628d:
	mov dl, byte ptr [rdi + rcx]
	lea r8d, [rdx - 65]
	cmp r8b, 26
	setb r8b
	shl r8b, 5
	add r8b, dl
	mov byte ptr [rdi + rcx], r8b
	inc rcx
	cmp rcx, rax
	jb .La628d
.La62af:
	xor eax, eax
	test rdi, rdi
	cmovne eax, esi
	pop rbp
	ret
	.size CharLowerBuffA, . - CharLowerBuffA
.endif

// Uppers a counted narrow buffer in place.
.ifndef FROM_C_CharUpperBuffA
	.section .text.CharUpperBuffA,"ax",@progbits
	.globl CharUpperBuffA
	.type CharUpperBuffA,@function
CharUpperBuffA:
	push rbp
	mov rbp, rsp
	test rdi, rdi
	je .La62f0
	test esi, esi
	je .La62f0
	mov eax, esi
	xor ecx, ecx
.La62ca:
	mov dl, byte ptr [rdi + rcx]
	lea r8d, [rdx - 97]
	cmp r8b, 26
	setae r8b
	shl r8b, 5
	add r8b, dl
	add r8b, -32
	mov byte ptr [rdi + rcx], r8b
	inc rcx
	cmp rcx, rax
	jb .La62ca
.La62f0:
	xor eax, eax
	test rdi, rdi
	cmovne eax, esi
	pop rbp
	ret
	.size CharUpperBuffA, . - CharUpperBuffA
.endif

// Lowers a counted wide buffer in place.
.ifndef FROM_C_CharLowerBuffW
	.section .text.CharLowerBuffW,"ax",@progbits
	.globl CharLowerBuffW
	.type CharLowerBuffW,@function
CharLowerBuffW:
	push rbp
	mov rbp, rsp
	test rdi, rdi
	je .La6347
	test esi, esi
	je .La6347
	mov eax, esi
	xor ecx, ecx
.La630b:
	movzx edx, word ptr [rdi + 2*rcx]
	mov r8d, edx
	add r8d, -65
	cmp r8w, 26
	jb .La6338
	movzx r8d, dx
	cmp r8d, 215
	je .La633b
	lea r8d, [rdx - 192]
	cmp r8w, 30
	ja .La633b
.La6338:
	add edx, 32
.La633b:
	mov word ptr [rdi + 2*rcx], dx
	inc rcx
	cmp rcx, rax
	jb .La630b
.La6347:
	xor eax, eax
	test rdi, rdi
	cmovne eax, esi
	pop rbp
	ret
	.size CharLowerBuffW, . - CharLowerBuffW
.endif

// Uppers a counted wide buffer in place.
.ifndef FROM_C_CharUpperBuffW
	.section .text.CharUpperBuffW,"ax",@progbits
	.globl CharUpperBuffW
	.type CharUpperBuffW,@function
CharUpperBuffW:
	push rbp
	mov rbp, rsp
	test rdi, rdi
	je .La639e
	test esi, esi
	je .La639e
	mov eax, esi
	xor ecx, ecx
.La6362:
	movzx edx, word ptr [rdi + 2*rcx]
	mov r8d, edx
	add r8d, -97
	cmp r8w, 26
	jb .La638f
	movzx r8d, dx
	cmp r8d, 247
	je .La6392
	lea r8d, [rdx - 224]
	cmp r8w, 30
	ja .La6392
.La638f:
	add edx, -32
.La6392:
	mov word ptr [rdi + 2*rcx], dx
	inc rcx
	cmp rcx, rax
	jb .La6362
.La639e:
	xor eax, eax
	test rdi, rdi
	cmovne eax, esi
	pop rbp
	ret
	.size CharUpperBuffW, . - CharUpperBuffW
.endif

// Converts UTF-16 text to UTF-8 into a limited buffer and returns the needed length.
.ifndef FROM_C_convert_utf16_to_utf8_a7116
	.section .text.convert_utf16_to_utf8_a7116,"ax",@progbits
	.globl convert_utf16_to_utf8_a7116
	.type convert_utf16_to_utf8_a7116,@function
convert_utf16_to_utf8_a7116:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov r14, rcx
	mov rbx, rdx
	mov qword ptr [rbp - 48], 0
	test rsi, rsi
	je .La71d8
	mov r12, rsi
	mov r13, rdi
	xor r15d, r15d
.La7144:
	mov rdi, r13
	mov rsi, r12
	lea rdx, [rbp - 48]
	call decode_utf16_character
	cmp eax, 127
	ja .La7166
	cmp r15, r14
	jae .La7161
	mov byte ptr [rbx + r15], al
.La7161:
	inc r15
	jmp .La71cc
.La7166:
	cmp eax, 65536
	mov edx, 3
	sbb edx, 0
	cmp eax, 2048
	mov ecx, 1
	cmovb edx, ecx
	cmp r15, r14
	jae .La719e
	mov esi, 32640
	mov ecx, edx
	shr esi, cl
	lea ecx, [rdx + rdx]
	lea ecx, [rcx + 2*rcx]
	mov edi, eax
	shr edi, cl
	or edi, esi
	mov byte ptr [rbx + r15], dil
.La719e:
	inc r15
	lea ecx, [rdx + 2*rdx]
	lea ecx, [2*rcx - 6]
.La71ab:
	cmp r15, r14
	jae .La71c0
	mov esi, eax
	shr esi, cl
	and sil, 63
	or sil, -128
	mov byte ptr [rbx + r15], sil
.La71c0:
	dec edx
	inc r15
	add ecx, -6
	test edx, edx
	jne .La71ab
.La71cc:
	cmp qword ptr [rbp - 48], r12
	jb .La7144
	jmp .La71db
.La71d8:
	xor r15d, r15d
.La71db:
	test r14, r14
	je .La71ef
	lea rax, [r14 - 1]
	cmp r15, r14
	cmovb rax, r15
	mov byte ptr [rbx + rax], 0
.La71ef:
	mov rax, r15
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size convert_utf16_to_utf8_a7116, . - convert_utf16_to_utf8_a7116
.endif

// Converts UTF-8 text to UTF-16 into a limited buffer and returns the needed length.
.ifndef FROM_C_convert_utf8_to_utf16_a81b7
	.section .text.convert_utf8_to_utf16_a81b7,"ax",@progbits
	.globl convert_utf8_to_utf16_a81b7
	.type convert_utf8_to_utf16_a81b7,@function
convert_utf8_to_utf16_a81b7:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov r14, rcx
	mov rbx, rdx
	mov qword ptr [rbp - 48], 0
	test rsi, rsi
	je .La8232
	mov r12, rsi
	mov r13, rdi
	xor r15d, r15d
.La81e1:
	mov rdi, r13
	mov rsi, r12
	lea rdx, [rbp - 48]
	call decode_utf8_character
	cmp eax, 65536
	jb .La821d
	cmp r15, r14
	jae .La8210
	lea ecx, [rax + 67043328]
	shr ecx, 10
	add ecx, 4294957056
	mov word ptr [rbx + 2*r15], cx
.La8210:
	inc r15
	and eax, 1023
	or eax, 56320
.La821d:
	cmp r15, r14
	jae .La8227
	mov word ptr [rbx + 2*r15], ax
.La8227:
	inc r15
	cmp qword ptr [rbp - 48], r12
	jb .La81e1
	jmp .La8235
.La8232:
	xor r15d, r15d
.La8235:
	test r14, r14
	je .La824b
	lea rax, [r14 - 1]
	cmp r15, r14
	cmovb rax, r15
	mov word ptr [rbx + 2*rax], 0
.La824b:
	mov rax, r15
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size convert_utf8_to_utf16_a81b7, . - convert_utf8_to_utf16_a81b7
.endif

// Copies UTF-8 text character by character into a limited buffer and returns the full length.
.ifndef FROM_C_copy_utf8_text_bounded
	.section .text.copy_utf8_text_bounded,"ax",@progbits
	.globl copy_utf8_text_bounded
	.type copy_utf8_text_bounded,@function
copy_utf8_text_bounded:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov r14, rcx
	mov rbx, rdx
	mov qword ptr [rbp - 48], 0
	test rsi, rsi
	je .Laa92e
	mov r12, rsi
	mov r13, rdi
	xor r15d, r15d
.Laa89a:
	mov rdi, r13
	mov rsi, r12
	lea rdx, [rbp - 48]
	call decode_utf8_character
	cmp eax, 127
	ja .Laa8bc
	cmp r15, r14
	jae .Laa8b7
	mov byte ptr [rbx + r15], al
.Laa8b7:
	inc r15
	jmp .Laa922
.Laa8bc:
	cmp eax, 65536
	mov edx, 3
	sbb edx, 0
	cmp eax, 2048
	mov ecx, 1
	cmovb edx, ecx
	cmp r15, r14
	jae .Laa8f4
	mov esi, 32640
	mov ecx, edx
	shr esi, cl
	lea ecx, [rdx + rdx]
	lea ecx, [rcx + 2*rcx]
	mov edi, eax
	shr edi, cl
	or edi, esi
	mov byte ptr [rbx + r15], dil
.Laa8f4:
	inc r15
	lea ecx, [rdx + 2*rdx]
	lea ecx, [2*rcx - 6]
.Laa901:
	cmp r15, r14
	jae .Laa916
	mov esi, eax
	shr esi, cl
	and sil, 63
	or sil, -128
	mov byte ptr [rbx + r15], sil
.Laa916:
	dec edx
	inc r15
	add ecx, -6
	test edx, edx
	jne .Laa901
.Laa922:
	cmp qword ptr [rbp - 48], r12
	jb .Laa89a
	jmp .Laa931
.Laa92e:
	xor r15d, r15d
.Laa931:
	test r14, r14
	je .Laa945
	lea rax, [r14 - 1]
	cmp r15, r14
	cmovb rax, r15
	mov byte ptr [rbx + rax], 0
.Laa945:
	mov rax, r15
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size copy_utf8_text_bounded, . - copy_utf8_text_bounded
.endif

// Decodes one UTF-8 character, keeping partial state between calls.
.ifndef FROM_C_decode_utf8_restartable
	.section .text.decode_utf8_restartable,"ax",@progbits
	.globl decode_utf8_restartable
	.type decode_utf8_restartable,@function
decode_utf8_restartable:
	push rbp
	mov rbp, rsp
	test rdx, rdx
	je .Lad919
	mov r8, rcx
	movzx r9d, word ptr [rcx + 4]
	test r9w, r9w
	je .Lad836
	xor eax, eax
	jmp .Lad88b
.Lad836:
	movzx eax, byte ptr [rsi]
	cmp eax, 194
	jae .Lad84c
.Lad840:
	mov dword ptr [rdi], eax
	mov eax, 1
	jmp .Lad93a
.Lad84c:
	mov cx, 2
	cmp al, -32
	jb .Lad864
	mov cx, 3
	cmp al, -16
	jb .Lad864
	mov cx, 4
	cmp al, -11
	jae .Lad840
.Lad864:
	movzx ecx, cx
	mov r10d, 127
	shr r10d, cl
	and r10d, eax
	mov r9d, ecx
	dec r9d
	mov dword ptr [r8], r10d
	mov word ptr [r8 + 4], r9w
	mov word ptr [r8 + 6], cx
	mov eax, 1
.Lad88b:
	dec r9d
.Lad88e:
	cmp rdx, rax
	je .Lad919
	movzx ecx, byte ptr [rsi + rax]
	mov r10d, ecx
	and r10d, -64
	cmp r10d, 128
	jne .Lad922
	mov r10d, dword ptr [r8]
	mov r11d, r10d
	shl r11d, 6
	and ecx, 63
	or ecx, r11d
	mov dword ptr [r8], ecx
	inc rax
	mov word ptr [r8 + 4], r9w
	add r9w, -1
	jb .Lad88e
	movzx edx, word ptr [r8 + 6]
	cmp dx, 3
	mov esi, 2048
	mov r9d, 65536
	cmove r9d, esi
	cmp dx, 2
	mov edx, 128
	cmovne edx, r9d
	cmp ecx, 1114111
	ja .Lad922
	cmp ecx, edx
	jb .Lad922
	and r10d, 67108832
	mov qword ptr [r8], 0
	cmp r10d, 864
	je .Lad929
	mov dword ptr [rdi], ecx
	jmp .Lad93a
.Lad919:
	mov rax, -2
	jmp .Lad93a
.Lad922:
	mov qword ptr [r8], 0
.Lad929:
	mov edi, 42
	call set_errno_value
	mov rax, -1
.Lad93a:
	pop rbp
	ret
	.size decode_utf8_restartable, . - decode_utf8_restartable
.endif

// Copies a narrow argument into a small or allocated UTF-8 buffer.
.ifndef FROM_C_copy_narrow_argument_to_utf8
	.section .text.copy_narrow_argument_to_utf8,"ax",@progbits
	.globl copy_narrow_argument_to_utf8
	.type copy_narrow_argument_to_utf8,@function
copy_narrow_argument_to_utf8:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov qword ptr [rdi + 600], 0
	test rsi, rsi
	je .Lba09b
	mov rbx, rsi
	mov r14, rdi
	mov rsi, -1
.Lba071:
	cmp byte ptr [rbx + rsi + 1], 0
	lea rsi, [rsi + 1]
	jne .Lba071
	mov ecx, 600
	mov rdi, rbx
	mov rdx, r14
	call copy_utf8_text_bounded
	cmp rax, 599
	ja .Lba0a6
	mov qword ptr [r14 + 600], r14
.Lba09b:
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
.Lba0a6:
	mov r15, rax
	inc r15
	mov rdi, r15
	call malloc_a8935
	mov qword ptr [r14 + 600], rax
	test rax, rax
	je .Lba09b
	cmp rax, r14
	je .Lba09b
	mov rsi, -1
.Lba0cc:
	cmp byte ptr [rbx + rsi + 1], 0
	lea rsi, [rsi + 1]
	jne .Lba0cc
	mov rdi, rbx
	mov rdx, rax
	mov rcx, r15
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	jmp copy_utf8_text_bounded
	.size copy_narrow_argument_to_utf8, . - copy_narrow_argument_to_utf8
.endif

// Converts a wide argument into a small or allocated UTF-8 buffer.
.ifndef FROM_C_copy_wide_argument_to_utf8
	.section .text.copy_wide_argument_to_utf8,"ax",@progbits
	.globl copy_wide_argument_to_utf8
	.type copy_wide_argument_to_utf8,@function
copy_wide_argument_to_utf8:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov qword ptr [rdi + 600], 0
	test rsi, rsi
	je .Lba30a
	mov rbx, rsi
	mov r14, rdi
	mov rsi, -1
.Lba2df:
	cmp word ptr [rbx + 2*rsi + 2], 0
	lea rsi, [rsi + 1]
	jne .Lba2df
	mov ecx, 600
	mov rdi, rbx
	mov rdx, r14
	call convert_utf16_to_utf8_a7116
	cmp rax, 599
	ja .Lba315
	mov qword ptr [r14 + 600], r14
.Lba30a:
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
.Lba315:
	mov r15, rax
	inc r15
	mov rdi, r15
	call malloc_a8935
	mov qword ptr [r14 + 600], rax
	test rax, rax
	je .Lba30a
	cmp rax, r14
	je .Lba30a
	mov rsi, -1
.Lba33b:
	cmp word ptr [rbx + 2*rsi + 2], 0
	lea rsi, [rsi + 1]
	jne .Lba33b
	mov rdi, rbx
	mov rdx, rax
	mov rcx, r15
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	jmp convert_utf16_to_utf8_a7116
	.size copy_wide_argument_to_utf8, . - copy_wide_argument_to_utf8
.endif

// Compares a wide string without case with an upper-case narrow string.
.ifndef FROM_C_equals_upper_ascii_name
	.section .text.equals_upper_ascii_name,"ax",@progbits
	.globl equals_upper_ascii_name
	.type equals_upper_ascii_name,@function
equals_upper_ascii_name:
	push rbp
	mov rbp, rsp
	mov al, byte ptr [rsi]
	test al, al
	je .Lbe103
	inc rsi
.Lbe0dc:
	movzx ecx, word ptr [rdi]
	lea edx, [rcx - 97]
	lea r8d, [rcx - 32]
	cmp dx, 26
	cmovae r8d, ecx
	movsx eax, al
	cmp r8d, eax
	jne .Lbe10f
	add rdi, 2
	mov al, byte ptr [rsi]
	inc rsi
	test al, al
	jne .Lbe0dc
.Lbe103:
	cmp word ptr [rdi], 0
	sete al
	jmp .Lbe111
	.globl inside_be10c
inside_be10c:
	xor eax, eax
	ret
.Lbe10f:
	xor eax, eax
.Lbe111:
	pop rbp
	ret
	.size equals_upper_ascii_name, . - equals_upper_ascii_name
.endif

// Returns the table of exported locale functions.
.ifndef FROM_C_get_locale_export_table
	.section .text.get_locale_export_table,"ax",@progbits
	.globl get_locale_export_table
	.type get_locale_export_table,@function
get_locale_export_table:
	push rbp
	mov rbp, rsp
	lea rax, [rip + windows_text_pointer_1f2930]
	pop rbp
	ret
	int3
	lea rax, [rip + format_number_for_locale]
	jmp inside_434d7
	lea rax, [rip + format_number_thunk]
	jmp inside_434d7
	lea rax, [rip + format_currency_for_locale]
	jmp inside_434d7
	lea rax, [rip + format_currency_thunk]
	jmp inside_434d7
	lea rax, [rip + normalize_string]
	jmp inside_434d7
	lea rax, [rip + is_normalized_string]
	jmp inside_434d7
	lea rax, [rip + fold_string]
	jmp inside_434d7
	lea rax, [rip + copy_wide_string_checked]
	jmp inside_434d7
	lea rax, [rip + copy_wide_string_thunk]
	jmp inside_434d7
	.size get_locale_export_table, . - get_locale_export_table
.endif

// Returns geographic information for the United States only.
.ifndef FROM_C_GetGeoInfoW
	.section .text.GetGeoInfoW,"ax",@progbits
	.globl GetGeoInfoW
	.type GetGeoInfoW,@function
GetGeoInfoW:
	push rbp
	mov rbp, rsp
	push r14
	push rsi
	push rdi
	push rbx
	sub rsp, 160
	movaps xmmword ptr [rbp - 48], xmm15
	movaps xmmword ptr [rbp - 64], xmm14
	movaps xmmword ptr [rbp - 80], xmm13
	movaps xmmword ptr [rbp - 96], xmm12
	movaps xmmword ptr [rbp - 112], xmm11
	movaps xmmword ptr [rbp - 128], xmm10
	movaps xmmword ptr [rbp - 144], xmm9
	movaps xmmword ptr [rbp - 160], xmm8
	movaps xmmword ptr [rbp - 176], xmm7
	movaps xmmword ptr [rbp - 192], xmm6
	cmp ecx, 244
	jne .Lbf549
	mov ebx, r9d
	mov r14, r8
	mov edi, edx
	call get_geo_info_text
	test rax, rax
	je .Lbf549
	mov rdi, rax
	mov rsi, r14
	mov edx, ebx
	call copy_ascii_to_wide_output
	jmp .Lbf55a
.Lbf549:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 87
	xor eax, eax
.Lbf55a:
	movaps xmm6, xmmword ptr [rbp - 192]
	movaps xmm7, xmmword ptr [rbp - 176]
	movaps xmm8, xmmword ptr [rbp - 160]
	movaps xmm9, xmmword ptr [rbp - 144]
	movaps xmm10, xmmword ptr [rbp - 128]
	movaps xmm11, xmmword ptr [rbp - 112]
	movaps xmm12, xmmword ptr [rbp - 96]
	movaps xmm13, xmmword ptr [rbp - 80]
	movaps xmm14, xmmword ptr [rbp - 64]
	movaps xmm15, xmmword ptr [rbp - 48]
	add rsp, 160
	pop rbx
	pop rdi
	pop rsi
	pop r14
	pop rbp
	ret
	lea rax, [rip + get_geo_info_by_name]
	jmp inside_434d7
	lea rax, [rip + get_user_geo_id]
	jmp inside_434d7
	lea rax, [rip + get_user_default_geo_name]
	jmp inside_434d7
	lea rax, [rip + get_user_default_locale_name]
	jmp inside_434d7
	lea rax, [rip + resolve_locale_name]
	jmp inside_434d7
	lea rax, [rip + get_default_locale_id]
	jmp inside_434d7
	lea rax, [rip + accept_english_locale_only]
	jmp inside_434d7
	.size GetGeoInfoW, . - GetGeoInfoW
.endif

// Returns the US English language id.
.ifndef FROM_C_GetSystemDefaultLangID
	.section .text.GetSystemDefaultLangID,"ax",@progbits
	.globl GetSystemDefaultLangID
	.type GetSystemDefaultLangID,@function
GetSystemDefaultLangID:
	push rbp
	mov rbp, rsp
	mov ax, 1033
	pop rbp
	ret
	.size GetSystemDefaultLangID, . - GetSystemDefaultLangID
.endif

// Formats a number string by a number format structure.
.ifndef FROM_C_format_number_for_locale
	.section .text.format_number_for_locale,"ax",@progbits
	.globl format_number_for_locale
	.type format_number_for_locale,@function
format_number_for_locale:
	push rbp
	mov rbp, rsp
	mov rdi, rdx
	mov rsi, rcx
	mov rdx, r8
	mov ecx, r9d
	pop rbp
	.byte 0xe9,0x00,0x00,0x00,0x00
	.globl inside_bf618
inside_bf618:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 1048
	test rdi, rdi
	je .Lbf6a9
	mov ebx, ecx
	test ecx, ecx
	js .Lbf6a9
	test rsi, rsi
	lea r15, [rip + windows_text_data_1f2a70]
	cmovne r15, rsi
	mov dword ptr [rbp - 32], 0
	cmp dword ptr [r15 + 32], 4
	ja .Lbf6a9
	mov r14, rdx
	mov esi, dword ptr [r15]
	mov edx, dword ptr [r15 + 4]
	mov ecx, dword ptr [r15 + 8]
	mov r8, qword ptr [r15 + 16]
	mov r9, qword ptr [r15 + 24]
	lea rax, [rbp - 544]
	lea r10, [rbp - 25]
	push rax
	push r10
	call parse_and_group_number
	add rsp, 16
	test al, al
	je .Lbf6a9
	movsxd rax, dword ptr [rbp - 32]
	mov word ptr [rbp + 2*rax - 544], 0
	mov cl, byte ptr [rbp - 25]
	test cl, cl
	je .Lbf6c8
	mov eax, dword ptr [r15 + 32]
	lea rsi, [rip + windows_text_data_1bc018]
	movsxd rdx, dword ptr [rsi + 4*rax]
	add rdx, rsi
	jmp .Lbf6cf
.Lbf6a9:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 87
	xor eax, eax
.Lbf6ba:
	add rsp, 1048
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
.Lbf6c8:
	lea rdx, [rip + data_1a055e]
.Lbf6cf:
	movzx esi, word ptr [rdx]
	test si, si
	je .Lbf6ff
	add rdx, 2
	xor eax, eax
.Lbf6dd:
	cmp eax, 254
	jg .Lbf6f1
	movsxd rdi, eax
	inc eax
	mov word ptr [rbp + 2*rdi - 1060], si
.Lbf6f1:
	movzx esi, word ptr [rdx]
	add rdx, 2
	test si, si
	jne .Lbf6dd
	jmp .Lbf701
.Lbf6ff:
	xor eax, eax
.Lbf701:
	movzx esi, word ptr [rbp - 544]
	test si, si
	je .Lbf734
	lea rdx, [rbp - 542]
.Lbf714:
	cmp eax, 254
	jg .Lbf728
	movsxd rdi, eax
	inc eax
	mov word ptr [rbp + 2*rdi - 1060], si
.Lbf728:
	movzx esi, word ptr [rdx]
	add rdx, 2
	test si, si
	jne .Lbf714
.Lbf734:
	test cl, cl
	je .Lbf74c
	mov ecx, dword ptr [r15 + 32]
	lea rdx, [rip + windows_text_data_1bc02c]
	movsxd rcx, dword ptr [rdx + 4*rcx]
	add rcx, rdx
	jmp .Lbf753
.Lbf74c:
	lea rcx, [rip + data_1a055e]
.Lbf753:
	movzx edx, word ptr [rcx]
	test dx, dx
	je .Lbf77f
	add rcx, 2
.Lbf75f:
	cmp eax, 254
	jg .Lbf773
	movsxd rsi, eax
	inc eax
	mov word ptr [rbp + 2*rsi - 1060], dx
.Lbf773:
	movzx edx, word ptr [rcx]
	add rcx, 2
	test dx, dx
	jne .Lbf75f
.Lbf77f:
	lea rdi, [rbp - 1060]
	mov dword ptr [rdi + 512], eax
	mov rsi, r14
	mov edx, ebx
	call copy_formatted_result
	jmp .Lbf6ba
	.size format_number_for_locale, . - format_number_for_locale
.endif

// Parses a number string, rounds it and adds digit grouping and separators.
.ifndef FROM_C_parse_and_group_number
	.section .text.parse_and_group_number,"ax",@progbits
	.globl parse_and_group_number
	.type parse_and_group_number,@function
parse_and_group_number:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 184
	mov qword ptr [rbp - 88], r9
	mov rbx, r8
	mov r10d, edx
	xor eax, eax
	cmp word ptr [rdi], 45
	mov r11, qword ptr [rbp + 16]
	sete byte ptr [r11]
	mov r14d, esi
	sete al
	lea r8, [rdi + 2*rax]
	movzx edx, word ptr [r8]
	mov esi, edx
	add esi, -48
	xor eax, eax
	cmp si, 9
	ja .Lbf822
	xor esi, esi
.Lbf7e4:
	cmp esi, 119
	jg .Lbf806
	test esi, esi
	jne .Lbf7f6
	xor r13d, r13d
	cmp dx, 48
	je .Lbf809
.Lbf7f6:
	movsxd r13, esi
	mov byte ptr [rbp + r13 - 223], dl
	inc r13
	jmp .Lbf809
.Lbf806:
	mov r13d, esi
.Lbf809:
	movzx edx, word ptr [r8 + 2]
	add r8, 2
	mov edi, edx
	add edi, -48
	mov esi, r13d
	cmp di, 10
	jb .Lbf7e4
	jmp .Lbf825
.Lbf822:
	xor r13d, r13d
.Lbf825:
	cmp dx, 46
	jne .Lbf862
	movzx edx, word ptr [r8 + 2]
	mov esi, edx
	add esi, -48
	cmp si, 9
	ja .Lbf862
	add r8, 4
	xor eax, eax
.Lbf841:
	cmp eax, 9
	jg .Lbf84f
	movsxd rsi, eax
	inc eax
	mov byte ptr [rbp + rsi - 64], dl
.Lbf84f:
	movzx edx, word ptr [r8]
	mov esi, edx
	add esi, -48
	add r8, 2
	cmp si, 10
	jb .Lbf841
.Lbf862:
	test dx, dx
	sete dl
	cmp r14d, 10
	setb r12b
	and r12b, dl
	cmp r12b, 1
	jne .Lbfb39
	cmp eax, 9
	mov dword ptr [rbp - 44], r14d
	jg .Lbf8bf
	movsxd rdx, eax
	lea rdi, [rdx + rbp]
	add rdi, -64
	mov edx, 9
	sub edx, eax
	inc rdx
	mov esi, 48
	mov r15d, ecx
	mov r14d, r12d
	mov r12d, r10d
	call memset
	mov r11, qword ptr [rbp + 16]
	mov r10d, r12d
	mov r12d, r14d
	mov r14d, dword ptr [rbp - 44]
	mov ecx, r15d
.Lbf8bf:
	mov byte ptr [rbp - 224], 48
	mov r15d, r14d
	cmp byte ptr [rbp + r15 - 64], 53
	setge al
	jl .Lbf908
	test r14d, r14d
	je .Lbf908
	mov edx, 48
	mov rsi, r15
.Lbf8e1:
	mov al, byte ptr [rbp + rsi - 65]
	lea edi, [rax + 1]
	cmp al, 57
	sete al
	movzx edi, dil
	cmove edi, edx
	mov byte ptr [rbp + rsi - 65], dil
	jne .Lbf908
	lea rdi, [rsi - 1]
	cmp rsi, 1
	mov rsi, rdi
	ja .Lbf8e1
.Lbf908:
	mov edx, 1
	test al, al
	je .Lbf95a
	test r13d, r13d
	js .Lbf95a
	mov eax, 48
	mov edx, r13d
.Lbf91e:
	mov edi, edx
	mov r8b, byte ptr [rbp + rdi - 224]
	lea r9d, [r8 + 1]
	add edx, -1
	setb sil
	movzx r9d, r9b
	cmp r8b, 57
	cmove r9d, eax
	mov byte ptr [rbp + rdi - 224], r9b
	jne .Lbf94e
	test sil, sil
	jne .Lbf91e
.Lbf94e:
	xor edx, edx
	cmp byte ptr [rbp - 224], 48
	sete dl
.Lbf95a:
	lea rdi, [rdx + rbp]
	add rdi, -224
	movsxd rax, r13d
	add rax, rbp
	add rax, -224
	sub rax, rdi
	inc rax
	test eax, eax
	sete dl
	test r14d, r14d
	je .Lbf99c
	xor esi, esi
.Lbf983:
	test dl, 1
	je .Lbf992
	cmp byte ptr [rbp + rsi - 64], 48
	sete dl
	jmp .Lbf994
.Lbf992:
	xor edx, edx
.Lbf994:
	inc rsi
	cmp r15, rsi
	jne .Lbf983
.Lbf99c:
	test dl, dl
	je .Lbf9a4
	mov byte ptr [r11], 0
.Lbf9a4:
	mov rsi, qword ptr [rbp + 24]
	test r10d, r10d
	je .Lbf9d8
	test eax, eax
	jne .Lbf9d8
	movsxd rax, dword ptr [rsi + 512]
	cmp rax, 254
	jg .Lbfac4
	lea edx, [rax + 1]
	mov dword ptr [rsi + 512], edx
	mov word ptr [rsi + 2*rax], 48
	jmp .Lbfac4
.Lbf9d8:
	mov edx, ecx
	mov r8d, 3435973837
	imul r8, rdx
	shr r8, 35
	lea edx, [r8 + r8]
	lea edx, [rdx + 4*rdx]
	mov r9d, ecx
	sub r9d, edx
	cmp ecx, 10
	cmovb r8d, ecx
	cmovb r9d, ecx
	test eax, eax
	mov rcx, qword ptr [rbp - 88]
	jle .Lbfac4
	mov r14d, dword ptr [rsi + 512]
	mov r10d, eax
	mov eax, r8d
	mov qword ptr [rbp - 80], rax
	lea rax, [rcx + 2]
	mov qword ptr [rbp - 72], rax
	xor r11d, r11d
.Lbfa28:
	test r8d, r8d
	je .Lbfa99
	test r11, r11
	je .Lbfa99
	mov rax, r10
	sub rax, r11
	cmp r8d, eax
	jne .Lbfa44
	test rcx, rcx
	jne .Lbfa5f
	jmp .Lbfa99
.Lbfa44:
	test r9d, r9d
	je .Lbfa99
	cmp rax, qword ptr [rbp - 80]
	jle .Lbfa99
	sub eax, r8d
	cdq
	idiv r9d
	test rcx, rcx
	je .Lbfa99
	test edx, edx
	jne .Lbfa99
.Lbfa5f:
	movzx edx, word ptr [rcx]
	test dx, dx
	je .Lbfa99
	mov rax, qword ptr [rbp - 72]
	mov r13d, r14d
.Lbfa6e:
	cmp r13d, 254
	jg .Lbfa8d
	lea r14d, [r13 + 1]
	mov dword ptr [rsi + 512], r14d
	movsxd r13, r13d
	mov word ptr [rsi + 2*r13], dx
	mov r13d, r14d
.Lbfa8d:
	movzx edx, word ptr [rax]
	add rax, 2
	test dx, dx
	jne .Lbfa6e
.Lbfa99:
	cmp r14d, 254
	jg .Lbfab8
	movsx eax, byte ptr [rdi + r11]
	movsxd rdx, r14d
	inc r14d
	mov dword ptr [rsi + 512], r14d
	mov word ptr [rsi + 2*rdx], ax
.Lbfab8:
	inc r11
	cmp r11, r10
	jne .Lbfa28
.Lbfac4:
	mov r8d, dword ptr [rbp - 44]
	test r8d, r8d
	je .Lbfb07
	test rbx, rbx
	je .Lbfb07
	movzx eax, word ptr [rbx]
	test ax, ax
	je .Lbfb0c
	mov edx, dword ptr [rsi + 512]
	add rbx, 2
.Lbfae4:
	cmp edx, 254
	jg .Lbfafb
	movsxd rdi, edx
	inc edx
	mov dword ptr [rsi + 512], edx
	mov word ptr [rsi + 2*rdi], ax
.Lbfafb:
	movzx eax, word ptr [rbx]
	add rbx, 2
	test ax, ax
	jne .Lbfae4
.Lbfb07:
	test r8d, r8d
	je .Lbfb39
.Lbfb0c:
	mov edx, dword ptr [rsi + 512]
	xor eax, eax
.Lbfb14:
	cmp edx, 254
	jg .Lbfb31
	movsx edi, byte ptr [rbp + rax - 64]
	movsxd r8, edx
	inc edx
	mov dword ptr [rsi + 512], edx
	mov word ptr [rsi + 2*r8], di
.Lbfb31:
	inc rax
	cmp r15, rax
	jne .Lbfb14
.Lbfb39:
	mov eax, r12d
	add rsp, 184
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size parse_and_group_number, . - parse_and_group_number
.endif

// Terminates a formatted string and copies it to the caller's buffer if it fits.
.ifndef FROM_C_copy_formatted_result
	.section .text.copy_formatted_result,"ax",@progbits
	.globl copy_formatted_result
	.type copy_formatted_result,@function
copy_formatted_result:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 520
	mov r15d, edx
	mov r14, rsi
	mov rbx, rdi
	lea rdi, [rbp - 544]
	mov edx, 512
	mov rsi, rbx
	call memcpy_import
	movsxd rax, dword ptr [rbx + 512]
	mov word ptr [rbp + 2*rax - 544], 0
	lea rbx, [rax + 1]
	test r15d, r15d
	je .Lbfbc7
	test r14, r14
	je .Lbfbb6
	cmp eax, r15d
	jge .Lbfbb6
	mov rdx, rbx
	add rdx, rbx
	lea rsi, [rbp - 544]
	mov rdi, r14
	call memcpy_import
	jmp .Lbfbc7
.Lbfbb6:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 122
	xor ebx, ebx
.Lbfbc7:
	mov eax, ebx
	add rsp, 520
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size copy_formatted_result, . - copy_formatted_result
.endif

// Passes its arguments on to the number formatter.
.ifndef FROM_C_format_number_thunk
	.section .text.format_number_thunk,"ax",@progbits
	.globl format_number_thunk
	.type format_number_thunk,@function
format_number_thunk:
	push rbp
	mov rbp, rsp
	mov rdi, rdx
	mov rsi, rcx
	mov rdx, r8
	mov ecx, r9d
	pop rbp
	jmp inside_bf618
	.size format_number_thunk, . - format_number_thunk
.endif

// Formats a number string as currency with symbol placement.
.ifndef FROM_C_format_currency_for_locale
	.section .text.format_currency_for_locale,"ax",@progbits
	.globl format_currency_for_locale
	.type format_currency_for_locale,@function
format_currency_for_locale:
	push rbp
	mov rbp, rsp
	mov rdi, rdx
	mov rsi, rcx
	mov rdx, r8
	mov ecx, r9d
	pop rbp
	.byte 0xe9,0x00,0x00,0x00,0x00
	.globl inside_bfc03
inside_bfc03:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 1048
	test rdi, rdi
	je .Lbfc93
	mov ebx, ecx
	test ecx, ecx
	js .Lbfc93
	test rsi, rsi
	lea r15, [rip + windows_text_data_1f2a98]
	cmovne r15, rsi
	mov dword ptr [rbp - 32], 0
	cmp dword ptr [r15 + 36], 3
	ja .Lbfc93
	cmp dword ptr [r15 + 32], 15
	ja .Lbfc93
	mov r14, rdx
	mov esi, dword ptr [r15]
	mov edx, dword ptr [r15 + 4]
	mov ecx, dword ptr [r15 + 8]
	mov r8, qword ptr [r15 + 16]
	mov r9, qword ptr [r15 + 24]
	lea rax, [rbp - 544]
	lea r10, [rbp - 25]
	push rax
	push r10
	call parse_and_group_number
	add rsp, 16
	test al, al
	je .Lbfc93
	movsxd rax, dword ptr [rbp - 32]
	mov word ptr [rbp + 2*rax - 544], 0
	cmp byte ptr [rbp - 25], 0
	je .Lbfcb2
	mov eax, dword ptr [r15 + 32]
	lea rcx, [rip + windows_text_pointer_1f2af0]
	jmp .Lbfcbd
.Lbfc93:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 87
	xor eax, eax
.Lbfca4:
	add rsp, 1048
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
.Lbfcb2:
	mov eax, dword ptr [r15 + 36]
	lea rcx, [rip + windows_text_pointer_1f2ad0]
.Lbfcbd:
	lea rax, [rcx + 8*rax]
	mov rax, qword ptr [rax]
	lea rdx, [rbp - 542]
	movzx esi, word ptr [rdx - 2]
	xor ecx, ecx
.Lbfcd1:
	movzx edi, byte ptr [rax]
	cmp edi, 36
	je .Lbfd37
	cmp edi, 110
	je .Lbfd06
	test edi, edi
	je .Lbfd7a
	cmp ecx, 254
	jg .Lbfd72
	movsx edi, dil
	movsxd r8, ecx
	inc ecx
	mov word ptr [rbp + 2*r8 - 1060], di
	jmp .Lbfd72
.Lbfd06:
	test si, si
	je .Lbfd72
	mov rdi, rdx
	mov r8d, esi
.Lbfd11:
	cmp ecx, 254
	jg .Lbfd27
	movsxd r9, ecx
	inc ecx
	mov word ptr [rbp + 2*r9 - 1060], r8w
.Lbfd27:
	movzx r8d, word ptr [rdi]
	add rdi, 2
	test r8w, r8w
	jne .Lbfd11
	jmp .Lbfd72
.Lbfd37:
	mov rdi, qword ptr [r15 + 40]
	test rdi, rdi
	je .Lbfd72
	movzx r8d, word ptr [rdi]
	test r8w, r8w
	je .Lbfd72
	add rdi, 2
.Lbfd4e:
	cmp ecx, 254
	jg .Lbfd64
	movsxd r9, ecx
	inc ecx
	mov word ptr [rbp + 2*r9 - 1060], r8w
.Lbfd64:
	movzx r8d, word ptr [rdi]
	add rdi, 2
	test r8w, r8w
	jne .Lbfd4e
.Lbfd72:
	inc rax
	jmp .Lbfcd1
.Lbfd7a:
	lea rdi, [rbp - 1060]
	mov dword ptr [rdi + 512], ecx
	mov rsi, r14
	mov edx, ebx
	call copy_formatted_result
	jmp .Lbfca4
	.size format_currency_for_locale, . - format_currency_for_locale
.endif

// Passes its arguments on to the currency formatter.
.ifndef FROM_C_format_currency_thunk
	.section .text.format_currency_thunk,"ax",@progbits
	.globl format_currency_thunk
	.type format_currency_thunk,@function
format_currency_thunk:
	push rbp
	mov rbp, rsp
	mov rdi, rdx
	mov rsi, rcx
	mov rdx, r8
	mov ecx, r9d
	pop rbp
	jmp inside_bfc03
	.size format_currency_thunk, . - format_currency_thunk
.endif

// Handles NormalizeString for the four normal forms with limited support.
.ifndef FROM_C_normalize_string
	.section .text.normalize_string,"ax",@progbits
	.globl normalize_string
	.type normalize_string,@function
normalize_string:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	cmp edx, -1
	jl .Lbfe42
	mov r15, rsi
	test rsi, rsi
	je .Lbfe42
	lea eax, [rdi - 1]
	and eax, -6
	jne .Lbfe42
	mov r12d, r8d
	test r8d, r8d
	js .Lbfe42
	mov r14, rcx
	mov ebx, edx
	test edx, edx
	jns .Lbfdef
	xor ebx, ebx
.Lbfde3:
	cmp word ptr [r15 + 2*rbx], 0
	lea rbx, [rbx + 1]
	jne .Lbfde3
.Lbfdef:
	test ebx, ebx
	jle .Lbfe5e
	xor ecx, ecx
	cmp edi, 2
	sete cl
	shl ecx, 6
	add ecx, 127
	cmp edi, 1
	mov eax, 767
	cmovne eax, ecx
	cmp ax, word ptr [r15]
	jb .Lbfe31
	mov ecx, ebx
	mov esi, 1
.Lbfe19:
	mov rdx, rsi
	cmp rcx, rsi
	je .Lbfe2c
	lea rsi, [rdx + 1]
	cmp ax, word ptr [r15 + 2*rdx]
	jae .Lbfe19
.Lbfe2c:
	cmp rdx, rcx
	jae .Lbfe5e
.Lbfe31:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 50
	jmp .Lbfe51
.Lbfe42:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 87
.Lbfe51:
	xor ebx, ebx
.Lbfe53:
	mov eax, ebx
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
.Lbfe5e:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 0
	test r12d, r12d
	je .Lbfe53
	test r14, r14
	je .Lbfe8f
	cmp ebx, r12d
	jg .Lbfe8f
	movsxd rdx, ebx
	add rdx, rdx
	mov rdi, r14
	mov rsi, r15
	call memcpy_import
	jmp .Lbfe53
.Lbfe8f:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 122
	jmp .Lbfe51
	.size normalize_string, . - normalize_string
.endif

// Tells whether a wide string is already normalized, for simple characters only.
.ifndef FROM_C_is_normalized_string
	.section .text.is_normalized_string,"ax",@progbits
	.globl is_normalized_string
	.type is_normalized_string,@function
is_normalized_string:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	xor ebx, ebx
	mov r14d, 87
	cmp edx, -1
	jl .Lbff22
	test rsi, rsi
	je .Lbff22
	lea eax, [rdi - 1]
	and eax, -6
	jne .Lbff22
	test edx, edx
	jns .Lbfed2
	xor edx, edx
.Lbfec7:
	cmp word ptr [rsi + 2*rdx], 0
	lea rdx, [rdx + 1]
	jne .Lbfec7
.Lbfed2:
	mov ebx, 1
	xor r14d, r14d
	test edx, edx
	jle .Lbff22
	xor ecx, ecx
	cmp edi, 2
	sete cl
	shl ecx, 6
	add ecx, 127
	cmp edi, 1
	mov eax, 767
	cmovne eax, ecx
	cmp ax, word ptr [rsi]
	jb .Lbff1a
	mov ecx, edx
	mov edi, 1
.Lbff03:
	mov rdx, rdi
	cmp rcx, rdi
	je .Lbff15
	lea rdi, [rdx + 1]
	cmp ax, word ptr [rsi + 2*rdx]
	jae .Lbff03
.Lbff15:
	cmp rdx, rcx
	jae .Lbff22
.Lbff1a:
	xor ebx, ebx
	mov r14d, 50
.Lbff22:
	call get_current_thread_block
	mov dword ptr [rax + 7820], r14d
	mov eax, ebx
	pop rbx
	pop r14
	pop rbp
	ret
	.size is_normalized_string, . - is_normalized_string
.endif

// Unsure: FoldStringW, maps the characters of a wide string by the given flags.
.ifndef FROM_C_fold_string
	.section .text.fold_string,"ax",@progbits
	.globl fold_string
	.type fold_string,@function
fold_string:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov ebx, 87
	test rsi, rsi
	je .Lbfffb
	mov eax, edx
	test edx, edx
	je .Lbfffb
	test r8d, r8d
	js .Lbfffb
	mov ebx, 1004
	test edi, edi
	je .Lbfffb
	mov edx, edi
	and edx, 4294967151
	jne .Lbfffb
	test eax, eax
	jns .Lbff88
	xor eax, eax
.Lbff7d:
	cmp word ptr [rsi + 2*rax], 0
	lea rax, [rax + 1]
	jne .Lbff7d
.Lbff88:
	test r8d, r8d
	je .Lc0008
	mov ebx, 122
	test rcx, rcx
	je .Lbfffb
	cmp eax, r8d
	jg .Lbfffb
	test eax, eax
	jle .Lc0008
	mov edx, eax
	xor r8d, r8d
.Lbffa5:
	movzx r9d, word ptr [rsi + 2*r8]
	lea r10d, [r9 - 65248]
	cmp r9d, 65375
	cmovae r10d, r9d
	cmp r9d, 65281
	cmovb r10d, r9d
	test dil, 16
	cmove r10d, r9d
	mov r9d, r10d
	and r9d, -2
	lea r11d, [r10 - 128]
	cmp r9d, 178
	cmovne r11d, r10d
	cmp edi, 127
	cmovbe r11d, r10d
	mov word ptr [rcx + 2*r8], r11w
	inc r8
	cmp rdx, r8
	jne .Lbffa5
	jmp .Lc0008
.Lbfffb:
	call get_current_thread_block
	mov dword ptr [rax + 7820], ebx
	xor eax, eax
.Lc0008:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size fold_string, . - fold_string
.endif

// Unsure: copies a wide string to a buffer, checking length and reporting errors.
.ifndef FROM_C_copy_wide_string_checked
	.section .text.copy_wide_string_checked,"ax",@progbits
	.globl copy_wide_string_checked
	.type copy_wide_string_checked,@function
copy_wide_string_checked:
	push rbp
	mov rbp, rsp
	mov rdi, rsi
	mov esi, edx
	mov rdx, rcx
	mov ecx, r8d
	pop rbp
	.byte 0xe9,0x00,0x00,0x00,0x00
	.globl inside_c0024
inside_c0024:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	test rdi, rdi
	je .Lc008d
	mov ebx, esi
	test esi, esi
	je .Lc008d
	test ecx, ecx
	js .Lc008d
	mov rsi, rdi
	test ebx, ebx
	jns .Lc0053
	xor ebx, ebx
.Lc0042:
	cmp word ptr [rsi + 2*rbx], 0
	lea rbx, [rbx + 1]
	jne .Lc0042
	mov eax, ebx
	dec eax
	js .Lc006d
.Lc0053:
	mov eax, ebx
	xor edi, edi
.Lc0057:
	movzx r8d, word ptr [rsi + 2*rdi]
	cmp r8d, 128
	jae .Lc009e
	inc rdi
	cmp rax, rdi
	jne .Lc0057
.Lc006d:
	test ecx, ecx
	je .Lc00c0
	test rdx, rdx
	je .Lc00af
	cmp ebx, ecx
	jg .Lc00af
	movsxd rax, ebx
	add rax, rax
	mov rdi, rdx
	mov rdx, rax
	call memcpy_import
	jmp .Lc00c0
.Lc008d:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 87
	jmp .Lc00be
.Lc009e:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 123
	jmp .Lc00be
.Lc00af:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 122
.Lc00be:
	xor ebx, ebx
.Lc00c0:
	mov eax, ebx
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size copy_wide_string_checked, . - copy_wide_string_checked
.endif

// Unsure: passes its arguments on to the checked wide string copy.
.ifndef FROM_C_copy_wide_string_thunk
	.section .text.copy_wide_string_thunk,"ax",@progbits
	.globl copy_wide_string_thunk
	.type copy_wide_string_thunk,@function
copy_wide_string_thunk:
	push rbp
	mov rbp, rsp
	mov rdi, rsi
	mov esi, edx
	mov rdx, rcx
	mov ecx, r8d
	pop rbp
	jmp inside_c0024
	.size copy_wide_string_thunk, . - copy_wide_string_thunk
.endif

// Looks up the fixed text for a geographic information type.
.ifndef FROM_C_get_geo_info_text
	.section .text.get_geo_info_text,"ax",@progbits
	.globl get_geo_info_text
	.type get_geo_info_text,@function
get_geo_info_text:
	push rbp
	mov rbp, rsp
	dec edi
	cmp edi, 13
	ja .Lc00f8
	mov eax, edi
	lea rcx, [rip + windows_text_pointer_1f2b70]
	mov rax, qword ptr [rcx + 8*rax]
	jmp .Lc00fa
.Lc00f8:
	xor eax, eax
.Lc00fa:
	pop rbp
	ret
	.size get_geo_info_text, . - get_geo_info_text
.endif

// Widens an ASCII string into the caller's buffer, or returns the size needed.
.ifndef FROM_C_copy_ascii_to_wide_output
	.section .text.copy_ascii_to_wide_output,"ax",@progbits
	.globl copy_ascii_to_wide_output
	.type copy_ascii_to_wide_output,@function
copy_ascii_to_wide_output:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 200
	mov cl, byte ptr [rdi]
	test cl, cl
	je .Lc012a
	xor eax, eax
.Lc0110:
	movsx ecx, cl
	mov word ptr [rbp + 2*rax - 208], cx
	mov cl, byte ptr [rdi + rax + 1]
	inc rax
	test cl, cl
	jne .Lc0110
	mov ecx, eax
	jmp .Lc012e
.Lc012a:
	xor ecx, ecx
	xor eax, eax
.Lc012e:
	mov word ptr [rbp + 2*rax - 208], 0
	lea ebx, [rcx + 1]
	test edx, edx
	je .Lc0170
	test rsi, rsi
	je .Lc015f
	cmp ecx, edx
	jge .Lc015f
	lea edx, [rbx + rbx]
	lea rax, [rbp - 208]
	mov rdi, rsi
	mov rsi, rax
	call memcpy_import
	jmp .Lc0170
.Lc015f:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 122
	xor ebx, ebx
.Lc0170:
	mov eax, ebx
	add rsp, 200
	pop rbx
	pop rbp
	ret
	.size copy_ascii_to_wide_output, . - copy_ascii_to_wide_output
.endif

// Returns geographic information when the region name is US.
.ifndef FROM_C_get_geo_info_by_name
	.section .text.get_geo_info_by_name,"ax",@progbits
	.globl get_geo_info_by_name
	.type get_geo_info_by_name,@function
get_geo_info_by_name:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	test rdi, rdi
	je .Lc01a8
	movzx eax, word ptr [rdi]
	and eax, -33
	cmp ax, 85
	jne .Lc01a8
	movzx eax, word ptr [rdi + 2]
	and eax, -33
	cmp ax, 83
	jne .Lc01a8
	cmp word ptr [rdi + 4], 0
	je .Lc01be
.Lc01a8:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 87
	xor eax, eax
	pop rbx
	pop r14
	pop rbp
	ret
.Lc01be:
	mov ebx, ecx
	mov r14, rdx
	mov edi, esi
	call get_geo_info_text
	test rax, rax
	je .Lc01a8
	mov rdi, rax
	mov rsi, r14
	mov edx, ebx
	pop rbx
	pop r14
	pop rbp
	jmp copy_ascii_to_wide_output
	.size get_geo_info_by_name, . - get_geo_info_by_name
.endif

// Returns the geographic id of the United States.
.ifndef FROM_C_get_user_geo_id
	.section .text.get_user_geo_id,"ax",@progbits
	.globl get_user_geo_id
	.type get_user_geo_id,@function
get_user_geo_id:
	push rbp
	mov rbp, rsp
	mov eax, 244
	pop rbp
	ret
	.size get_user_geo_id, . - get_user_geo_id
.endif

// Returns US as the region name.
.ifndef FROM_C_get_user_default_geo_name
	.section .text.get_user_default_geo_name,"ax",@progbits
	.globl get_user_default_geo_name
	.type get_user_default_geo_name,@function
get_user_default_geo_name:
	push rbp
	mov rbp, rsp
	mov edx, esi
	mov rsi, rdi
	lea rdi, [rip + aUs]
	pop rbp
	jmp copy_ascii_to_wide_output
	.size get_user_default_geo_name, . - get_user_default_geo_name
.endif

// Returns en-US as the locale name.
.ifndef FROM_C_get_user_default_locale_name
	.section .text.get_user_default_locale_name,"ax",@progbits
	.globl get_user_default_locale_name
	.type get_user_default_locale_name,@function
get_user_default_locale_name:
	push rbp
	mov rbp, rsp
	mov edx, esi
	mov rsi, rdi
	lea rdi, [rip + aEnUs]
	pop rbp
	jmp copy_ascii_to_wide_output
	.size get_user_default_locale_name, . - get_user_default_locale_name
.endif

// Resolves a locale name to en-US or an empty name.
.ifndef FROM_C_resolve_locale_name
	.section .text.resolve_locale_name,"ax",@progbits
	.globl resolve_locale_name
	.type resolve_locale_name,@function
resolve_locale_name:
	push rbp
	mov rbp, rsp
	lea rcx, [rip + aEnUs]
	test rdi, rdi
	je .Lc0274
	mov rax, rdi
	movzx r8d, word ptr [rdi]
	and r8d, -33
	lea rdi, [rip + data_15b0c2]
	cmp r8w, 69
	jne .Lc0277
	movzx r8d, word ptr [rax + 2]
	and r8d, -33
	cmp r8w, 78
	jne .Lc0277
	movzx eax, word ptr [rax + 4]
	mov rdi, rcx
	test ax, ax
	je .Lc0277
	cmp ax, 45
	lea rax, [rip + aEnUs]
	lea rdi, [rip + data_15b0c2]
	cmove rdi, rax
	jmp .Lc0277
.Lc0274:
	mov rdi, rcx
.Lc0277:
	pop rbp
	jmp copy_ascii_to_wide_output
	.size resolve_locale_name, . - resolve_locale_name
.endif

// Returns the US English locale id.
.ifndef FROM_C_get_default_locale_id
	.section .text.get_default_locale_id,"ax",@progbits
	.globl get_default_locale_id
	.type get_default_locale_id,@function
get_default_locale_id:
	push rbp
	mov rbp, rsp
	mov eax, 1033
	pop rbp
	ret
	.size get_default_locale_id, . - get_default_locale_id
.endif

// Succeeds for US English or default locale ids, else fails.
.ifndef FROM_C_accept_english_locale_only
	.section .text.accept_english_locale_only,"ax",@progbits
	.globl accept_english_locale_only
	.type accept_english_locale_only,@function
accept_english_locale_only:
	cmp edi, 1033
	sete al
	cmp edi, 1024
	sete cl
	or cl, al
	cmp edi, 2048
	sete dl
	or dl, cl
	test edi, edi
	setne cl
	mov eax, 1
	cmp cl, dl
	.byte 0x74,0x16
	.size accept_english_locale_only, . - accept_english_locale_only
.endif

// Sets last error 87 and returns false.
.ifndef FROM_C_fail_with_invalid_parameter
	.section .text.fail_with_invalid_parameter,"ax",@progbits
	.globl fail_with_invalid_parameter
	.type fail_with_invalid_parameter,@function
fail_with_invalid_parameter:
	push rbp
	mov rbp, rsp
	call get_current_thread_block
	mov dword ptr [rax + 7820], 87
	xor eax, eax
	pop rbp
	.globl inside_c02cb
inside_c02cb:
	ret
	.size fail_with_invalid_parameter, . - fail_with_invalid_parameter
.endif

// Tells whether a wide face name contains a narrow word.
.ifndef FROM_C_wide_name_contains
	.section .text.wide_name_contains,"ax",@progbits
	.globl wide_name_contains
	.type wide_name_contains,@function
wide_name_contains:
	test rdi, rdi
	.byte 0x74,0x48
	cmp word ptr [rdi], 0
	.byte 0x74,0x42
	.size wide_name_contains, . - wide_name_contains
.endif

// Case-blind substring search of a narrow word in a wide string.
.ifndef FROM_C_search_word_in_wide_string
	.section .text.search_word_in_wide_string,"ax",@progbits
	.globl search_word_in_wide_string
	.type search_word_in_wide_string,@function
search_word_in_wide_string:
	push rbp
	mov rbp, rsp
	mov cl, byte ptr [rsi]
	test cl, cl
	sete al
.Lc0a3e:
	test cl, cl
	je .Lc0a7a
	xor edx, edx
	mov r8d, ecx
.Lc0a47:
	movzx r9d, word ptr [rdi + 2*rdx]
	or r9d, 32
	movsx r8d, r8b
	cmp r9d, r8d
	jne .Lc0a68
	mov r8b, byte ptr [rsi + rdx + 1]
	inc rdx
	test r8b, r8b
	jne .Lc0a47
	jmp .Lc0a78
.Lc0a68:
	cmp word ptr [rdi + 2], 0
	lea rdi, [rdi + 2]
	jne .Lc0a3e
	jmp .Lc0a7a
	.globl inside_c0a75
inside_c0a75:
	xor eax, eax
	ret
.Lc0a78:
	mov al, 1
.Lc0a7a:
	pop rbp
	ret
	.size search_word_in_wide_string, . - search_word_in_wide_string
.endif

// Tells whether a wide family name contains a narrow word.
.ifndef FROM_C_family_name_contains
	.section .text.family_name_contains,"ax",@progbits
	.globl family_name_contains
	.type family_name_contains,@function
family_name_contains:
	cmp word ptr [rdi], 0
	.byte 0x74,0x47
	.size family_name_contains, . - family_name_contains
.endif

// Case-blind substring search of a narrow word in a wide name.
.ifndef FROM_C_find_word_in_family_name
	.section .text.find_word_in_family_name,"ax",@progbits
	.globl find_word_in_family_name
	.type find_word_in_family_name,@function
find_word_in_family_name:
	push rbp
	mov rbp, rsp
	mov cl, byte ptr [rsi]
	test cl, cl
	sete dl
.Lc845a:
	mov al, 1
	test cl, cl
	je .Lc8494
	xor r8d, r8d
	mov r9d, ecx
.Lc8466:
	movzx r10d, word ptr [rdi + 2*r8]
	or r10d, 32
	movsx r9d, r9b
	cmp r10d, r9d
	jne .Lc8487
	mov r9b, byte ptr [rsi + r8 + 1]
	inc r8
	test r9b, r9b
	jne .Lc8466
	jmp .Lc8494
.Lc8487:
	cmp word ptr [rdi + 2], 0
	lea rdi, [rdi + 2]
	jne .Lc845a
	mov eax, edx
.Lc8494:
	pop rbp
	ret
	.globl inside_c8496
inside_c8496:
	xor eax, eax
	ret
	.size find_word_in_family_name, . - find_word_in_family_name
.endif

// Reads one character from a wide string, joining surrogate pairs.
.ifndef FROM_C_read_next_utf16_code_point
	.section .text.read_next_utf16_code_point,"ax",@progbits
	.globl read_next_utf16_code_point
	.type read_next_utf16_code_point,@function
read_next_utf16_code_point:
	push rbp
	mov rbp, rsp
	mov r8, qword ptr [rdi]
	movsxd rcx, dword ptr [rsi]
	lea r9d, [rcx + 1]
	mov dword ptr [rsi], r9d
	movzx eax, word ptr [r8 + 2*rcx]
	lea edx, [rax - 55296]
	cmp edx, 1023
	ja .Lc911e
	cmp r9d, dword ptr [rdi + 8]
	jge .Lc911e
	movzx edi, word ptr [r8 + 2*rcx + 2]
	mov r8d, edi
	and r8d, 64512
	cmp r8d, 56320
	jne .Lc911e
	shl edx, 10
	add ecx, 2
	mov dword ptr [rsi], ecx
	lea eax, [rdx + rdi]
	add eax, 9216
.Lc911e:
	pop rbp
	ret
	.size read_next_utf16_code_point, . - read_next_utf16_code_point
.endif

// Table entry that forwards WideCharToMultiByte to the common trampoline.
.ifndef FROM_C_WideCharToMultiByte
	.section .text.WideCharToMultiByte,"ax",@progbits
	.globl WideCharToMultiByte
	.type WideCharToMultiByte,@function
WideCharToMultiByte:
	lea rax, [rip + convert_wide_to_multibyte]
	jmp call_function_with_windows_args
	lea rax, [rip + convert_multibyte_to_wide]
	jmp inside_434d7
	.size WideCharToMultiByte, . - WideCharToMultiByte
.endif

// Returns the length of a wide string, zero for null.
.ifndef FROM_C_wide_string_length
	.section .text.wide_string_length,"ax",@progbits
	.globl wide_string_length
	.type wide_string_length,@function
wide_string_length:
	test rdi, rdi
	.byte 0x74,0x17
	.size wide_string_length, . - wide_string_length
.endif

// Counts characters of a wide string.
.ifndef FROM_C_count_wide_characters
	.section .text.count_wide_characters,"ax",@progbits
	.globl count_wide_characters
	.type count_wide_characters,@function
count_wide_characters:
	push rbp
	mov rbp, rsp
	mov eax, 4294967295
.Lcc96b:
	inc eax
	cmp word ptr [rdi], 0
	lea rdi, [rdi + 2]
	jne .Lcc96b
	pop rbp
	ret
	.globl inside_cc979
inside_cc979:
	xor eax, eax
	ret
	.size count_wide_characters, . - count_wide_characters
.endif

// Compares two wide strings, optionally ignoring case, returning 1, 2 or 3.
.ifndef FROM_C_compare_string_ordinal
	.section .text.compare_string_ordinal,"ax",@progbits
	.globl compare_string_ordinal
	.type compare_string_ordinal,@function
compare_string_ordinal:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	test esi, esi
	jns .Lcc9a6
	test rdi, rdi
	je .Lcc9a4
	mov esi, 4294967295
	mov rax, rdi
.Lcc996:
	inc esi
	cmp word ptr [rax], 0
	lea rax, [rax + 2]
	jne .Lcc996
	jmp .Lcc9a6
.Lcc9a4:
	xor esi, esi
.Lcc9a6:
	test ecx, ecx
	jns .Lcc9c7
	test rdx, rdx
	je .Lcc9c5
	mov ecx, 4294967295
	mov rax, rdx
.Lcc9b7:
	inc ecx
	cmp word ptr [rax], 0
	lea rax, [rax + 2]
	jne .Lcc9b7
	jmp .Lcc9c7
.Lcc9c5:
	xor ecx, ecx
.Lcc9c7:
	cmp esi, ecx
	mov r9d, ecx
	cmovl r9d, esi
	test r9d, r9d
	jle .Lcca6d
	movzx r10d, word ptr [rdi]
	lea r11d, [r10 - 97]
	lea eax, [r10 - 32]
	cmp r11w, 26
	cmovae eax, r10d
	movzx ebx, word ptr [rdx]
	lea r14d, [rbx - 97]
	lea r11d, [rbx - 32]
	cmp r14w, 26
	cmovae r11d, ebx
	test r8d, r8d
	cmove eax, r10d
	cmove r11d, ebx
	cmp ax, r11w
	jne .Lcca82
	mov r9d, r9d
	mov r10d, 1
.Lcca1c:
	cmp r9, r10
	je .Lccab2
	movzx ebx, word ptr [rdi + 2*r10]
	lea r11d, [rbx - 97]
	lea eax, [rbx - 32]
	cmp r11w, 26
	cmovae eax, ebx
	movzx r14d, word ptr [rdx + 2*r10]
	lea r15d, [r14 - 97]
	lea r11d, [r14 - 32]
	cmp r15w, 26
	cmovae r11d, r14d
	test r8d, r8d
	cmove eax, ebx
	cmove r11d, r14d
	inc r10
	cmp ax, r11w
	je .Lcca1c
	dec r10
	cmp r10, r9
	setae dl
	jmp .Lcca84
.Lcca6d:
	xor eax, eax
	cmp esi, ecx
	setge al
	lea ecx, [rax + rax + 1]
	mov eax, 2
	cmovne eax, ecx
	jmp .Lccac8
.Lcca82:
	xor edx, edx
.Lcca84:
	xor edi, edi
	cmp ax, r11w
	setae r8b
	xor eax, eax
	cmp esi, ecx
	setge al
	lea ecx, [rax + rax + 1]
	mov eax, 2
	cmovne eax, ecx
	test dl, 1
	jne .Lccac8
	mov dil, r8b
	lea eax, [2*rdi + 1]
	jmp .Lccac8
.Lccab2:
	xor eax, eax
	cmp esi, ecx
	setge al
	lea ecx, [rax + rax + 1]
	mov eax, 2
	cmovne eax, ecx
	cmp r10, r9
.Lccac8:
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size compare_string_ordinal, . - compare_string_ordinal
.endif

// WideCharToMultiByte with parameter and buffer checks.
.ifndef FROM_C_convert_wide_to_multibyte
	.section .text.convert_wide_to_multibyte,"ax",@progbits
	.globl convert_wide_to_multibyte
	.type convert_wide_to_multibyte,@function
convert_wide_to_multibyte:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rax, qword ptr [rbp + 24]
	test rax, rax
	je .Lccae4
	mov dword ptr [rax], 0
.Lccae4:
	mov ebx, 87
	test rdx, rdx
	je .Lccb09
	test ecx, ecx
	je .Lccb09
	push 0
	push qword ptr [rbp + 16]
	call convert_utf16_if_no_length
	add rsp, 16
	test eax, eax
	jne .Lccb16
	mov ebx, 122
.Lccb09:
	call get_current_thread_block
	mov dword ptr [rax + 7820], ebx
	xor eax, eax
.Lccb16:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size convert_wide_to_multibyte, . - convert_wide_to_multibyte
.endif

// MultiByteToWideChar with parameter and buffer checks.
.ifndef FROM_C_convert_multibyte_to_wide
	.section .text.convert_multibyte_to_wide,"ax",@progbits
	.globl convert_multibyte_to_wide
	.type convert_multibyte_to_wide,@function
convert_multibyte_to_wide:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov ebx, 87
	test rdx, rdx
	je .Lccb3f
	test ecx, ecx
	je .Lccb3f
	call convert_utf8_to_utf16
	test eax, eax
	jne .Lccb4c
	mov ebx, 122
.Lccb3f:
	call get_current_thread_block
	mov dword ptr [rax + 7820], ebx
	xor eax, eax
.Lccb4c:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size convert_multibyte_to_wide, . - convert_multibyte_to_wide
.endif

// Returns the table of exported compare, date and time functions.
.ifndef FROM_C_get_time_locale_export_table
	.section .text.get_time_locale_export_table,"ax",@progbits
	.globl get_time_locale_export_table
	.type get_time_locale_export_table,@function
get_time_locale_export_table:
	push rbp
	mov rbp, rsp
	lea rax, [rip + windows_text_pointer_1f36d0]
	pop rbp
	ret
	lea rax, [rip + compare_locale_strings]
	jmp inside_434d7
	.size get_time_locale_export_table, . - get_time_locale_export_table
.endif

// Table entry that forwards CompareStringEx to the common trampoline.
.ifndef FROM_C_CompareStringEx
	.section .text.CompareStringEx,"ax",@progbits
	.globl CompareStringEx
	.type CompareStringEx,@function
CompareStringEx:
	lea rax, [rip + compare_locale_strings_thunk]
	jmp call_function_with_windows_args
	lea rax, [rip + compare_strings_ignore_case]
	jmp inside_434d7
	lea rax, [rip + get_locale_info_wide]
	jmp inside_434d7
	lea rax, [rip + get_locale_info_thunk]
	jmp inside_434d7
	lea rax, [rip + get_locale_info_ansi]
	jmp inside_434d7
	lea rax, [rip + copy_default_locale_name]
	jmp inside_434d7
	lea rax, [rip + convert_lcid_to_locale_name]
	jmp inside_434d7
	lea rax, [rip + convert_locale_name_to_lcid]
	jmp inside_434d7
	lea rax, [rip + is_valid_locale_name]
	jmp inside_434d7
	lea rax, [rip + get_thread_locale_id]
	jmp inside_434d7
	lea rax, [rip + enum_system_locales]
	jmp inside_434d7
	lea rax, [rip + enum_system_locales_ex]
	jmp inside_434d7
	lea rax, [rip + system_time_to_file_time]
	jmp inside_434d7
	lea rax, [rip + get_system_time]
	jmp inside_434d7
	lea rax, [rip + file_time_to_system_time]
	jmp inside_434d7
	lea rax, [rip + convert_utc_to_zone_time]
	jmp inside_434d7
	lea rax, [rip + convert_zone_time_to_utc]
	jmp inside_434d7
	lea rax, [rip + copy_file_time_to_local]
	jmp inside_434d7
	lea rax, [rip + get_time_zone_information]
	jmp inside_434d7
	lea rax, [rip + return_status_259]
	jmp inside_434d7
	lea rax, [rip + refuse_set_time]
	jmp inside_434d7
	lea rax, [rip + file_time_to_dos_date_time]
	jmp inside_434d7
	.size CompareStringEx, . - CompareStringEx
.endif

// Table entry that forwards GetDateFormatEx to the common trampoline.
.ifndef FROM_C_GetDateFormatEx
	.section .text.GetDateFormatEx,"ax",@progbits
	.globl GetDateFormatEx
	.type GetDateFormatEx,@function
GetDateFormatEx:
	lea rax, [rip + get_date_format]
	jmp call_function_with_windows_args
	lea rax, [rip + get_time_format]
	jmp inside_434d7
	.size GetDateFormatEx, . - GetDateFormatEx
.endif

// Compares two wide strings with compare flags, returning 1, 2 or 3.
.ifndef FROM_C_compare_locale_strings
	.section .text.compare_locale_strings,"ax",@progbits
	.globl compare_locale_strings
	.type compare_locale_strings,@function
compare_locale_strings:
	push rbp
	mov rbp, rsp
	mov edi, esi
	mov rsi, rdx
	mov edx, ecx
	mov rcx, r8
	mov r8d, r9d
	pop rbp
	.byte 0xe9,0x00,0x00,0x00,0x00
	.globl inside_ccdab
inside_ccdab:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	test rsi, rsi
	je .Lccea6
	test rcx, rcx
	je .Lccea6
	test edx, edx
	jns .Lccde3
	mov edx, 4294967295
	mov rax, rsi
.Lccdd7:
	inc edx
	cmp word ptr [rax], 0
	lea rax, [rax + 2]
	jne .Lccdd7
.Lccde3:
	test r8d, r8d
	jns .Lccdfe
	mov r8d, 4294967295
	mov rax, rcx
.Lccdf1:
	inc r8d
	cmp word ptr [rax], 0
	lea rax, [rax + 2]
	jne .Lccdf1
.Lccdfe:
	mov dword ptr [rbp - 44], edi
	cmp edx, r8d
	mov eax, r8d
	cmovl eax, edx
	test eax, eax
	jle .Lcceb9
	mov edi, eax
	xor ebx, ebx
	xor r9d, r9d
.Lcce19:
	movzx eax, word ptr [rsi + 2*rbx]
	lea r14d, [rax - 65]
	cmp r14d, 26
	jb .Lcce41
	mov r12d, eax
	cmp eax, 215
	je .Lcce45
	lea r10d, [rax - 192]
	mov r12d, eax
	cmp r10d, 30
	ja .Lcce45
.Lcce41:
	lea r12d, [rax + 32]
.Lcce45:
	movzx r10d, word ptr [rcx + 2*rbx]
	lea r15d, [r10 - 65]
	cmp r15d, 26
	jb .Lcce70
	mov r13d, r10d
	cmp r10d, 215
	je .Lcce74
	lea r11d, [r10 - 192]
	mov r13d, r10d
	cmp r11d, 30
	ja .Lcce74
.Lcce70:
	lea r13d, [r10 + 32]
.Lcce74:
	cmp r12d, r13d
	jne .Lcceea
	xor r11d, r11d
	cmp ax, r10w
	setbe r11b
	test r9d, r9d
	lea r11d, [r11 + r11 + 1]
	cmovne r11d, r9d
	cmp ax, r10w
	cmovne r9d, r11d
	inc rbx
	cmp rdi, rbx
	jne .Lcce19
	jmp .Lccebc
.Lccea6:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 87
	xor eax, eax
	jmp .Lccf33
.Lcceb9:
	xor r9d, r9d
.Lccebc:
	cmp edx, r8d
	jne .Lccedb
	test byte ptr [rbp - 44], 17
	mov eax, 2
	cmove eax, r9d
	mov ecx, 2
	test r9d, r9d
	cmove eax, ecx
	jmp .Lccf33
.Lccedb:
	setge al
	movzx eax, al
	lea eax, [2*rax + 1]
	jmp .Lccf33
.Lcceea:
	cmp r14d, 26
	jb .Lccf02
	cmp eax, 215
	je .Lccf05
	lea ecx, [rax - 192]
	cmp ecx, 30
	ja .Lccf05
.Lccf02:
	add eax, 32
.Lccf05:
	cmp r15d, 26
	jb .Lccf20
	cmp r10d, 215
	je .Lccf24
	lea ecx, [r10 - 192]
	cmp ecx, 30
	ja .Lccf24
.Lccf20:
	add r10d, 32
.Lccf24:
	xor ecx, ecx
	cmp eax, r10d
	setae cl
	lea eax, [2*rcx + 1]
.Lccf33:
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size compare_locale_strings, . - compare_locale_strings
.endif

// Passes its arguments on to the string comparison.
.ifndef FROM_C_compare_locale_strings_thunk
	.section .text.compare_locale_strings_thunk,"ax",@progbits
	.globl compare_locale_strings_thunk
	.type compare_locale_strings_thunk,@function
compare_locale_strings_thunk:
	push rbp
	mov rbp, rsp
	mov edi, esi
	mov rsi, rdx
	mov edx, ecx
	mov rcx, r8
	mov r8d, r9d
	pop rbp
	jmp inside_ccdab
	.size compare_locale_strings_thunk, . - compare_locale_strings_thunk
.endif

// lstrcmpiW: handles null pointers and compares.
.ifndef FROM_C_compare_strings_ignore_case
	.section .text.compare_strings_ignore_case,"ax",@progbits
	.globl compare_strings_ignore_case
	.type compare_strings_ignore_case,@function
compare_strings_ignore_case:
	mov rcx, rsi
	mov rsi, rdi
	test rdi, rdi
	.byte 0x74,0x23
	test rcx, rcx
	.byte 0x74,0x1e
	.size compare_strings_ignore_case, . - compare_strings_ignore_case
.endif

// Compares two strings without case and returns -1, 0 or 1.
.ifndef FROM_C_compare_nonnull_strings_ignore_case
	.section .text.compare_nonnull_strings_ignore_case,"ax",@progbits
	.globl compare_nonnull_strings_ignore_case
	.type compare_nonnull_strings_ignore_case,@function
compare_nonnull_strings_ignore_case:
	push rbp
	mov rbp, rsp
	mov edi, 1
	mov edx, 4294967295
	mov r8d, 4294967295
	call inside_ccdab
	add eax, -2
	pop rbp
	ret
	.globl inside_ccf87
inside_ccf87:
	xor eax, eax
	test rsi, rsi
	setne al
	cmp rcx, 1
	adc eax, -1
	ret
	.size compare_nonnull_strings_ignore_case, . - compare_nonnull_strings_ignore_case
.endif

// Returns locale information as text or number.
.ifndef FROM_C_get_locale_info_wide
	.section .text.get_locale_info_wide,"ax",@progbits
	.globl get_locale_info_wide
	.type get_locale_info_wide,@function
get_locale_info_wide:
	push rbp
	mov rbp, rsp
	mov edi, esi
	mov rsi, rdx
	mov edx, ecx
	pop rbp
	.byte 0xe9,0x00,0x00,0x00,0x00
	.globl inside_ccfa8
inside_ccfa8:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov r14d, edx
	mov rbx, rsi
	mov r15d, edi
	call lookup_locale_info_text
	test rax, rax
	je .Lccfe4
	mov rdi, rax
	bt r15d, 29
	jb .Lccff5
	mov rsi, rbx
	mov edx, r14d
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	jmp copy_ascii_as_wide
.Lccfe4:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 1004
	jmp .Lcd014
.Lccff5:
	mov eax, 2
	test r14d, r14d
	je .Lcd016
	cmp r14d, 1
	jg .Lcd021
	call get_current_thread_block
	mov dword ptr [rax + 7820], 122
.Lcd014:
	xor eax, eax
.Lcd016:
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
.Lcd021:
	cmp r15w, 1
	mov edx, 16
	mov ecx, 10
	cmove ecx, edx
	mov dl, byte ptr [rdi]
	lea r8d, [rdx - 48]
	xor esi, esi
	cmp r8b, 9
	ja .Lcd060
	inc rdi
	xor esi, esi
.Lcd046:
	imul esi, ecx
	add dl, -48
	movzx edx, dl
	add esi, edx
	mov dl, byte ptr [rdi]
	lea r8d, [rdx - 48]
	inc rdi
	cmp r8b, 10
	jb .Lcd046
.Lcd060:
	mov dword ptr [rbx], esi
	jmp .Lcd016
	.size get_locale_info_wide, . - get_locale_info_wide
.endif

// Returns the fixed US English text for a locale information type.
.ifndef FROM_C_lookup_locale_info_text
	.section .text.lookup_locale_info_text,"ax",@progbits
	.globl lookup_locale_info_text
	.type lookup_locale_info_text,@function
lookup_locale_info_text:
	push rbp
	mov rbp, rsp
	movzx eax, di
	cmp eax, 80
	jg .Lcd098
	lea ecx, [rax - 1]
	cmp ecx, 40
	ja .Lcd14a
	lea rax, [rip + jpt_CD08A]
	movsxd rcx, dword ptr [rax + 4*rcx]
	add rcx, rax
	jmp rcx
	lea rax, [rip + text_15d5d4]
	jmp .Lcd1bd
.Lcd098:
	cmp eax, 91
	jg .Lcd0bc
	cmp eax, 81
	je .Lcd107
	cmp eax, 89
	je .Lcd113
	cmp eax, 90
	jne .Lcd158
	lea rax, [rip + aUs]
	jmp .Lcd1bd
.Lcd0bc:
	lea ecx, [rax - 4097]
	cmp ecx, 3
	ja .Lcd137
	lea rax, [rip + jpt_CD0D5]
	movsxd rcx, dword ptr [rax + 4*rcx]
	add rcx, rax
	jmp rcx
	lea rax, [rip + aEnglish]
	jmp .Lcd1bd
	lea rax, [rip + text_15b13b]
	jmp .Lcd1bd
	lea rax, [rip + a30]
	jmp .Lcd1bd
	lea rax, [rip + a2]
	jmp .Lcd1bd
.Lcd107:
	lea rax, [rip + text_165f38]
	jmp .Lcd1bd
.Lcd113:
	lea rax, [rip + aEn_0]
	jmp .Lcd1bd
	lea rax, [rip + aUnitedStates]
	jmp .Lcd1bd
	lea rax, [rip + a65001_0]
	jmp .Lcd1bd
.Lcd137:
	cmp eax, 92
	je .Lcd1ad
	cmp eax, 114
	jne .Lcd158
	lea rax, [rip + aEnglishUnitedS_0]
	jmp .Lcd1bd
.Lcd14a:
	cmp eax, 80
	jne .Lcd158
	lea rax, [rip + data_15b0c2]
	jmp .Lcd1bd
.Lcd158:
	xor eax, eax
	jmp .Lcd1bd
	lea rax, [rip + aDdddMmmmDYyyy]
	jmp .Lcd1bd
	lea rax, [rip + aMDYyyy]
	jmp .Lcd1bd
	lea rax, [rip + a0409]
	jmp .Lcd1bd
	lea rax, [rip + aEnu]
	jmp .Lcd1bd
	lea rax, [rip + aPm]
	jmp .Lcd1bd
	lea rax, [rip + windows_text_text_16142c]
	jmp .Lcd1bd
	lea rax, [rip + aAm]
	jmp .Lcd1bd
	lea rax, [rip + text_15a785]
	jmp .Lcd1bd
	lea rax, [rip + text_15f2bf]
	jmp .Lcd1bd
.Lcd1ad:
	lea rax, [rip + aEnUs]
	jmp .Lcd1bd
	lea rax, [rip + aHMmSsTt]
.Lcd1bd:
	pop rbp
	ret
	.size lookup_locale_info_text, . - lookup_locale_info_text
.endif

// Copies a narrow string to a wide buffer with size check.
.ifndef FROM_C_copy_ascii_as_wide
	.section .text.copy_ascii_as_wide,"ax",@progbits
	.globl copy_ascii_as_wide
	.type copy_ascii_as_wide,@function
copy_ascii_as_wide:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov r15d, edx
	mov rbx, rsi
	mov r14, rdi
	call strlen
	mov rcx, rax
	inc eax
	test r15d, r15d
	je .Lcd212
	cmp ecx, r15d
	jge .Lcd201
	test ecx, ecx
	js .Lcd212
	mov ecx, eax
	xor edx, edx
.Lcd1ee:
	movsx esi, byte ptr [r14 + rdx]
	mov word ptr [rbx + 2*rdx], si
	inc rdx
	cmp rcx, rdx
	jne .Lcd1ee
	jmp .Lcd212
.Lcd201:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 122
	xor eax, eax
.Lcd212:
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	.size copy_ascii_as_wide, . - copy_ascii_as_wide
.endif

// Passes its arguments on to the locale information routine.
.ifndef FROM_C_get_locale_info_thunk
	.section .text.get_locale_info_thunk,"ax",@progbits
	.globl get_locale_info_thunk
	.type get_locale_info_thunk,@function
get_locale_info_thunk:
	push rbp
	mov rbp, rsp
	mov edi, esi
	mov rsi, rdx
	mov edx, ecx
	pop rbp
	jmp inside_ccfa8
	.size get_locale_info_thunk, . - get_locale_info_thunk
.endif

// Returns locale information as narrow text.
.ifndef FROM_C_get_locale_info_ansi
	.section .text.get_locale_info_ansi,"ax",@progbits
	.globl get_locale_info_ansi
	.type get_locale_info_ansi,@function
get_locale_info_ansi:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov r15d, ecx
	mov r14, rdx
	mov edi, esi
	call lookup_locale_info_text
	test rax, rax
	je .Lcd274
	mov r12, rax
	mov rdi, rax
	call strlen
	mov rbx, rax
	test r15d, r15d
	je .Lcd287
	cmp ebx, r15d
	jl .Lcd287
	call get_current_thread_block
	mov dword ptr [rax + 7820], 122
	jmp .Lcd283
.Lcd274:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 1004
.Lcd283:
	xor ebx, ebx
	jmp .Lcd29c
.Lcd287:
	inc ebx
	test r15d, r15d
	je .Lcd29c
	movsxd rdx, ebx
	mov rdi, r14
	mov rsi, r12
	call memcpy_import
.Lcd29c:
	mov eax, ebx
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size get_locale_info_ansi, . - get_locale_info_ansi
.endif

// Copies en-US into the caller's buffer.
.ifndef FROM_C_copy_default_locale_name
	.section .text.copy_default_locale_name,"ax",@progbits
	.globl copy_default_locale_name
	.type copy_default_locale_name,@function
copy_default_locale_name:
	push rbp
	mov rbp, rsp
	mov edx, esi
	mov rsi, rdi
	lea rdi, [rip + aEnUs]
	pop rbp
	jmp copy_ascii_as_wide
	.size copy_default_locale_name, . - copy_default_locale_name
.endif

// Returns en-US for any locale id.
.ifndef FROM_C_convert_lcid_to_locale_name
	.section .text.convert_lcid_to_locale_name,"ax",@progbits
	.globl convert_lcid_to_locale_name
	.type convert_lcid_to_locale_name,@function
convert_lcid_to_locale_name:
	push rbp
	mov rbp, rsp
	lea rdi, [rip + aEnUs]
	pop rbp
	jmp copy_ascii_as_wide
	.size convert_lcid_to_locale_name, . - convert_lcid_to_locale_name
.endif

// Returns 1033 for an English name, else invalid parameter.
.ifndef FROM_C_convert_locale_name_to_lcid
	.section .text.convert_locale_name_to_lcid,"ax",@progbits
	.globl convert_locale_name_to_lcid
	.type convert_locale_name_to_lcid,@function
convert_locale_name_to_lcid:
	push rbp
	mov rbp, rsp
	call is_english_locale_name
	mov ecx, eax
	mov eax, 1033
	test cl, cl
	jne .Lcd2f3
	call get_current_thread_block
	mov dword ptr [rax + 7820], 87
	xor eax, eax
.Lcd2f3:
	pop rbp
	ret
	.size convert_locale_name_to_lcid, . - convert_locale_name_to_lcid
.endif

// Accepts an empty name or en-US.
.ifndef FROM_C_is_english_locale_name
	.section .text.is_english_locale_name,"ax",@progbits
	.globl is_english_locale_name
	.type is_english_locale_name,@function
is_english_locale_name:
	mov al, 1
	test rdi, rdi
	.byte 0x74,0x30
	mov rsi, rdi
	cmp word ptr [rdi], 0
	.byte 0x74,0x27
	.size is_english_locale_name, . - is_english_locale_name
.endif

// Compares a name with en-US ignoring case.
.ifndef FROM_C_compare_with_en_us
	.section .text.compare_with_en_us,"ax",@progbits
	.globl compare_with_en_us
	.type compare_with_en_us,@function
compare_with_en_us:
	push rbp
	mov rbp, rsp
	lea rcx, [rip + aEnUs_0]
	mov edi, 1
	mov edx, 4294967295
	mov r8d, 4294967295
	call inside_ccdab
	cmp eax, 2
	sete al
	pop rbp
	.globl inside_cd32c
inside_cd32c:
	ret
	.size compare_with_en_us, . - compare_with_en_us
.endif

// Tells whether a locale name is accepted.
.ifndef FROM_C_is_valid_locale_name
	.section .text.is_valid_locale_name,"ax",@progbits
	.globl is_valid_locale_name
	.type is_valid_locale_name,@function
is_valid_locale_name:
	push rbp
	mov rbp, rsp
	call is_english_locale_name
	movzx eax, al
	pop rbp
	ret
	.size is_valid_locale_name, . - is_valid_locale_name
.endif

// Returns 1033.
.ifndef FROM_C_get_thread_locale_id
	.section .text.get_thread_locale_id,"ax",@progbits
	.globl get_thread_locale_id
	.type get_thread_locale_id,@function
get_thread_locale_id:
	push rbp
	mov rbp, rsp
	mov eax, 1033
	pop rbp
	ret
	.size get_thread_locale_id, . - get_thread_locale_id
.endif

// Calls the callback once with the US locale id text.
.ifndef FROM_C_enum_system_locales
	.section .text.enum_system_locales,"ax",@progbits
	.globl enum_system_locales
	.type enum_system_locales,@function
enum_system_locales:
	push rbp
	mov rbp, rsp
	sub rsp, 32
	test rdi, rdi
	je .Lcd363
	lea rcx, [rip + a0_1]
	call rdi
	mov eax, 1
	jmp .Lcd374
.Lcd363:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 87
	xor eax, eax
.Lcd374:
	add rsp, 32
	pop rbp
	ret
	.size enum_system_locales, . - enum_system_locales
.endif

// Calls the callback once with en-US.
.ifndef FROM_C_enum_system_locales_ex
	.section .text.enum_system_locales_ex,"ax",@progbits
	.globl enum_system_locales_ex
	.type enum_system_locales_ex,@function
enum_system_locales_ex:
	push rbp
	mov rbp, rsp
	sub rsp, 32
	test rdi, rdi
	je .Lcd39c
	mov r8, rdx
	lea rcx, [rip + aEnUs_0]
	xor edx, edx
	call rdi
	mov eax, 1
	jmp .Lcd3ad
.Lcd39c:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 87
	xor eax, eax
.Lcd3ad:
	add rsp, 32
	pop rbp
	ret
	.size enum_system_locales_ex, . - enum_system_locales_ex
.endif

// Formats a date or time by a picture string.
.ifndef FROM_C_format_date_or_time
	.section .text.format_date_or_time,"ax",@progbits
	.globl format_date_or_time
	.type format_date_or_time,@function
format_date_or_time:
	push rbp
	mov rbp, rsp
	mov rdi, rdx
	test sil, 2
	lea rax, [rip + aMDYyyy]
	lea rdx, [rip + aDdddMmmmDYyyy]
	cmove rdx, rax
	mov rsi, rcx
	mov rcx, r8
	mov r8d, r9d
	pop rbp
	.byte 0xe9,0x00,0x00,0x00,0x00
	.globl inside_cdcae
inside_cdcae:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 344
	mov r13d, r8d
	mov qword ptr [rbp - 112], rcx
	mov r12, rdx
	mov rbx, rsi
	test rdi, rdi
	je .Lcdcdd
	mov r15, qword ptr [rdi]
	mov r14, qword ptr [rdi + 8]
	jmp .Lcdce8
.Lcdcdd:
	call get_local_time_value
	mov r15, rax
	mov r14, rdx
.Lcdce8:
	test rbx, rbx
	je .Lcdd32
	pxor xmm0, xmm0
	movdqu xmmword ptr [rsp], xmm0
	xor r12d, r12d
	lea r8, [rbp - 368]
	mov edi, 65001
	xor esi, esi
	mov rdx, rbx
	mov ecx, 4294967295
	mov r9d, 96
	call convert_utf16_if_no_length
	test eax, eax
	jg .Lcdd41
	call get_current_thread_block
	mov dword ptr [rax + 7820], 1004
	jmp .Lce689
.Lcdd32:
	lea rdi, [rbp - 368]
	mov rsi, r12
	call copy_string_bounded_import
.Lcdd41:
	mov dword ptr [rbp - 60], r13d
	mov al, byte ptr [rbp - 368]
	test al, al
	je .Lce667
	mov edi, r15d
	shr edi, 16
	mov rcx, r15
	shr rcx, 32
	mov rdx, r15
	shr rdx, 48
	mov qword ptr [rbp - 80], rdx
	mov edx, 65535
	mov r8d, r14d
	and r8d, edx
	cmp r8d, 12
	lea rsi, [rip + aAm]
	lea r9, [rip + aPm]
	cmovb r9, rsi
	mov qword ptr [rbp - 104], r9
	mov rsi, r14
	shr rsi, 32
	and esi, edx
	mov qword ptr [rbp - 96], rsi
	mov esi, r14d
	shr esi, 16
	mov dword ptr [rbp - 52], esi
	mov dword ptr [rbp - 56], r8d
	imul esi, r8d, 43691
	shr esi, 17
	and esi, -4
	lea esi, [rsi + 2*rsi]
	sub r14d, esi
	test r14w, r14w
	mov esi, 12
	cmovne esi, r14d
	and esi, edx
	mov dword ptr [rbp - 48], esi
	mov esi, r15d
	and esi, edx
	shr esi, 2
	imul esi, esi, 5243
	shr esi, 17
	imul esi, esi, 100
	mov r8d, r15d
	sub r8d, esi
	and r8d, edx
	mov dword ptr [rbp - 44], r8d
	and r15d, edx
	mov qword ptr [rbp - 88], rdi
	add edi, 11
	imul rsi, rdi, 357913942
	shr rsi, 32
	shl esi, 2
	lea esi, [rsi + 2*rsi]
	sub edi, esi
	shl edi, 2
	mov qword ptr [rbp - 72], rdi
	movzx esi, cx
	imul esi, esi, 9363
	shr esi, 16
	mov ebx, ecx
	sub ebx, esi
	and ebx, edx
	shr ebx
	add ebx, esi
	shr ebx, 2
	lea esi, [8*rbx]
	sub ebx, esi
	add ebx, ecx
	and ebx, edx
	shl ebx, 2
	lea r13, [rbp - 368]
	movdqa xmm15, xmmword ptr [rip + block_16c1e0]
	xor r12d, r12d
.Lcde50:
	cmp al, 39
	jne .Lcde88
.Lcde54:
	inc r13
	movzx eax, byte ptr [r13]
	test eax, eax
	je .Lcdeef
	cmp eax, 39
	je .Lcdeef
	lea rcx, [r12 + 16]
	cmp rcx, 159
	ja .Lcdeef
	mov byte ptr [rbp + r12 - 272], al
	inc r12
	jmp .Lcde54
.Lcde88:
	mov ecx, 16
	xor r14d, r14d
.Lcde90:
	mov rsi, r14
	mov rdx, rcx
	inc r14
	inc rcx
	cmp byte ptr [r13 + rsi + 1], al
	je .Lcde90
	cmp r14d, 2
	mov ecx, 1
	sbb ecx, -1
	movzx esi, al
	cmp esi, 108
	jg .Lcdefe
	cmp esi, 99
	jg .Lcdf38
	cmp esi, 72
	je .Lcdfb2
	cmp esi, 77
	jne .Lce063
	cmp r14d, 3
	jb .Lce608
	mov rax, qword ptr [rbp - 72]
	lea rcx, [rip + windows_text_data_1bc3ec]
	movsxd r8, dword ptr [rax + rcx]
	add r8, rcx
	jmp .Lce010
.Lcdeef:
	xor ecx, ecx
	cmp al, 39
	sete cl
	add r13, rcx
	jmp .Lce63e
.Lcdefe:
	cmp esi, 115
	jg .Lcdf6d
	cmp esi, 109
	je .Lcdfd5
	cmp esi, 115
	jne .Lce063
	lea rdi, [r12 + rbp]
	add rdi, -272
	mov esi, 160
	sub rsi, r12
	lea rdx, [rip + a0D]
	mov r8, qword ptr [rbp - 96]
	jmp .Lce626
.Lcdf38:
	cmp esi, 100
	je .Lcdff8
	cmp esi, 104
	jne .Lce063
	lea rdi, [r12 + rbp]
	add rdi, -272
	mov esi, 160
	sub rsi, r12
	lea rdx, [rip + a0D]
	mov r8d, dword ptr [rbp - 48]
	jmp .Lce626
.Lcdf6d:
	cmp esi, 116
	je .Lce039
	cmp esi, 121
	jne .Lce063
	mov esi, 160
	sub rsi, r12
	lea rdi, [r12 + rbp]
	add rdi, -272
	cmp r14d, 3
	jb .Lce65a
	lea rdx, [rip + a04d]
	mov ecx, r15d
	xor eax, eax
	call measure_text_length_import
	jmp .Lce62d
.Lcdfb2:
	lea rdi, [r12 + rbp]
	add rdi, -272
	mov esi, 160
	sub rsi, r12
	lea rdx, [rip + a0D]
	mov r8d, dword ptr [rbp - 56]
	jmp .Lce626
.Lcdfd5:
	lea rdi, [r12 + rbp]
	add rdi, -272
	mov esi, 160
	sub rsi, r12
	lea rdx, [rip + a0D]
	mov r8d, dword ptr [rbp - 52]
	jmp .Lce626
.Lcdff8:
	cmp r14d, 3
	jb .Lce5e8
	lea rax, [rip + windows_text_data_1bc3d0]
	movsxd r8, dword ptr [rbx + rax]
	add r8, rax
.Lce010:
	lea rdi, [r12 + rbp]
	add rdi, -272
	mov esi, 160
	sub rsi, r12
	cmp r14d, 3
	mov ecx, 99
	cmove ecx, r14d
	lea rdx, [rip + aS_0]
	jmp .Lce057
.Lce039:
	lea rdi, [r12 + rbp]
	add rdi, -272
	mov esi, 160
	sub rsi, r12
	lea rdx, [rip + aS_0]
	mov r8, qword ptr [rbp - 104]
.Lce057:
	xor eax, eax
	call measure_text_length_import
	jmp .Lce62d
.Lce063:
	lea rcx, [r14 - 1]
	movq xmm0, rcx
	pshufd xmm0, xmm0, 68
	lea rcx, [rbp - 257]
	add rcx, r12
	movabs rsi, 8589934576
	and rdx, rsi
	xor esi, esi
	movdqa xmm1, xmmword ptr [rip + block_16b670]
	movdqa xmm2, xmmword ptr [rip + block_16bd40]
	movdqa xmm3, xmmword ptr [rip + windows_text_block_16bfc0]
	movdqa xmm4, xmmword ptr [rip + windows_text_block_16c0f0]
	movdqa xmm5, xmmword ptr [rip + windows_text_block_16bd90]
	movdqa xmm6, xmmword ptr [rip + windows_text_block_16b5f0]
	movdqa xmm7, xmmword ptr [rip + windows_text_block_16bf10]
	movdqa xmm8, xmmword ptr [rip + windows_text_block_16b680]
.Lce0cb:
	movdqa xmm9, xmm0
	pxor xmm9, xmm15
	movdqa xmm10, xmm1
	pxor xmm10, xmm15
	movdqa xmm12, xmm10
	pcmpgtd xmm12, xmm9
	pshufd xmm11, xmm12, 160
	pshuflw xmm13, xmm11, 232
	pcmpeqd xmm10, xmm9
	pshufd xmm10, xmm10, 245
	pshuflw xmm14, xmm10, 232
	pand xmm14, xmm13
	pshufd xmm12, xmm12, 245
	pshuflw xmm13, xmm12, 232
	por xmm13, xmm14
	pcmpeqd xmm14, xmm14
	pxor xmm13, xmm14
	packssdw xmm13, xmm13
	movd edi, xmm13
	test dil, 1
	je .Lce13a
	mov byte ptr [rcx + rsi - 15], al
.Lce13a:
	pand xmm10, xmm11
	por xmm10, xmm12
	packssdw xmm10, xmm10
	pxor xmm10, xmm14
	packssdw xmm10, xmm10
	packsswb xmm10, xmm10
	pextrb edi, xmm10, 1
	test dil, 1
	je .Lce169
	mov byte ptr [rcx + rsi - 14], al
.Lce169:
	movdqa xmm11, xmm2
	pxor xmm11, xmm15
	movdqa xmm12, xmm11
	pcmpgtd xmm12, xmm9
	pshufd xmm10, xmm12, 160
	pcmpeqd xmm11, xmm9
	pshufd xmm11, xmm11, 245
	movdqa xmm13, xmm11
	pand xmm13, xmm10
	pshufd xmm12, xmm12, 245
	por xmm13, xmm12
	packssdw xmm13, xmm13
	pxor xmm13, xmm14
	packssdw xmm13, xmm13
	packsswb xmm13, xmm13
	pextrb edi, xmm13, 2
	test dil, 1
	je .Lce1c8
	mov byte ptr [rcx + rsi - 13], al
.Lce1c8:
	pshufhw xmm10, xmm10, 132
	pshufhw xmm11, xmm11, 132
	pand xmm11, xmm10
	pshufhw xmm10, xmm12, 132
	por xmm10, xmm11
	pxor xmm10, xmm14
	packssdw xmm10, xmm10
	packsswb xmm10, xmm10
	pextrb edi, xmm10, 3
	test dil, 1
	je .Lce204
	mov byte ptr [rcx + rsi - 12], al
.Lce204:
	movdqa xmm10, xmm3
	pxor xmm10, xmm15
	movdqa xmm12, xmm10
	pcmpgtd xmm12, xmm9
	pshufd xmm11, xmm12, 160
	pshuflw xmm13, xmm11, 232
	pcmpeqd xmm10, xmm9
	pshufd xmm10, xmm10, 245
	pshuflw xmm14, xmm10, 232
	pand xmm14, xmm13
	pshufd xmm12, xmm12, 245
	pshuflw xmm13, xmm12, 232
	por xmm13, xmm14
	pcmpeqd xmm14, xmm14
	pxor xmm13, xmm14
	packssdw xmm13, xmm13
	packsswb xmm13, xmm13
	pextrb edi, xmm13, 4
	test dil, 1
	je .Lce270
	mov byte ptr [rcx + rsi - 11], al
.Lce270:
	pand xmm10, xmm11
	por xmm10, xmm12
	packssdw xmm10, xmm10
	pxor xmm10, xmm14
	packssdw xmm10, xmm10
	packsswb xmm10, xmm10
	pextrb edi, xmm10, 5
	test dil, 1
	je .Lce29f
	mov byte ptr [rcx + rsi - 10], al
.Lce29f:
	movdqa xmm11, xmm4
	pxor xmm11, xmm15
	movdqa xmm12, xmm11
	pcmpgtd xmm12, xmm9
	pshufd xmm10, xmm12, 160
	pcmpeqd xmm11, xmm9
	pshufd xmm11, xmm11, 245
	movdqa xmm13, xmm11
	pand xmm13, xmm10
	pshufd xmm12, xmm12, 245
	por xmm13, xmm12
	packssdw xmm13, xmm13
	pxor xmm13, xmm14
	packssdw xmm13, xmm13
	packsswb xmm13, xmm13
	pextrb edi, xmm13, 6
	test dil, 1
	je .Lce2fe
	mov byte ptr [rcx + rsi - 9], al
.Lce2fe:
	pshufhw xmm10, xmm10, 132
	pshufhw xmm11, xmm11, 132
	pand xmm11, xmm10
	pshufhw xmm10, xmm12, 132
	por xmm10, xmm11
	pxor xmm10, xmm14
	packssdw xmm10, xmm10
	packsswb xmm10, xmm10
	pextrb edi, xmm10, 7
	test dil, 1
	je .Lce33a
	mov byte ptr [rcx + rsi - 8], al
.Lce33a:
	movdqa xmm10, xmm5
	pxor xmm10, xmm15
	movdqa xmm12, xmm10
	pcmpgtd xmm12, xmm9
	pshufd xmm11, xmm12, 160
	pshuflw xmm13, xmm11, 232
	pcmpeqd xmm10, xmm9
	pshufd xmm10, xmm10, 245
	pshuflw xmm14, xmm10, 232
	pand xmm14, xmm13
	pshufd xmm12, xmm12, 245
	pshuflw xmm13, xmm12, 232
	por xmm13, xmm14
	pcmpeqd xmm14, xmm14
	pxor xmm13, xmm14
	packssdw xmm13, xmm13
	packsswb xmm13, xmm13
	pextrb edi, xmm13, 8
	test dil, 1
	je .Lce3a6
	mov byte ptr [rcx + rsi - 7], al
.Lce3a6:
	pand xmm10, xmm11
	por xmm10, xmm12
	packssdw xmm10, xmm10
	pxor xmm10, xmm14
	packssdw xmm10, xmm10
	packsswb xmm10, xmm10
	pextrb edi, xmm10, 9
	test dil, 1
	je .Lce3d5
	mov byte ptr [rcx + rsi - 6], al
.Lce3d5:
	movdqa xmm11, xmm6
	pxor xmm11, xmm15
	movdqa xmm12, xmm11
	pcmpgtd xmm12, xmm9
	pshufd xmm10, xmm12, 160
	pcmpeqd xmm11, xmm9
	pshufd xmm11, xmm11, 245
	movdqa xmm13, xmm11
	pand xmm13, xmm10
	pshufd xmm12, xmm12, 245
	por xmm13, xmm12
	packssdw xmm13, xmm13
	pxor xmm13, xmm14
	packssdw xmm13, xmm13
	packsswb xmm13, xmm13
	pextrb edi, xmm13, 10
	test dil, 1
	je .Lce434
	mov byte ptr [rcx + rsi - 5], al
.Lce434:
	pshufhw xmm10, xmm10, 132
	pshufhw xmm11, xmm11, 132
	pand xmm11, xmm10
	pshufhw xmm10, xmm12, 132
	por xmm10, xmm11
	pxor xmm10, xmm14
	packssdw xmm10, xmm10
	packsswb xmm10, xmm10
	pextrb edi, xmm10, 11
	test dil, 1
	je .Lce470
	mov byte ptr [rcx + rsi - 4], al
.Lce470:
	movdqa xmm10, xmm7
	pxor xmm10, xmm15
	movdqa xmm12, xmm10
	pcmpgtd xmm12, xmm9
	pshufd xmm11, xmm12, 160
	pshuflw xmm13, xmm11, 232
	pcmpeqd xmm10, xmm9
	pshufd xmm10, xmm10, 245
	pshuflw xmm14, xmm10, 232
	pand xmm14, xmm13
	pshufd xmm12, xmm12, 245
	pshuflw xmm13, xmm12, 232
	por xmm13, xmm14
	pcmpeqd xmm14, xmm14
	pxor xmm13, xmm14
	packssdw xmm13, xmm13
	packsswb xmm13, xmm13
	pextrb edi, xmm13, 12
	test dil, 1
	je .Lce4dc
	mov byte ptr [rcx + rsi - 3], al
.Lce4dc:
	pand xmm10, xmm11
	por xmm10, xmm12
	packssdw xmm10, xmm10
	pxor xmm10, xmm14
	packssdw xmm10, xmm10
	packsswb xmm10, xmm10
	pextrb edi, xmm10, 13
	test dil, 1
	je .Lce50b
	mov byte ptr [rcx + rsi - 2], al
.Lce50b:
	movdqa xmm11, xmm8
	pxor xmm11, xmm15
	movdqa xmm12, xmm11
	pcmpgtd xmm12, xmm9
	pshufd xmm10, xmm12, 160
	pcmpeqd xmm11, xmm9
	pshufd xmm9, xmm11, 245
	movdqa xmm13, xmm9
	pand xmm13, xmm10
	pshufd xmm11, xmm12, 245
	por xmm13, xmm11
	packssdw xmm12, xmm13
	pxor xmm12, xmm14
	packssdw xmm12, xmm12
	packsswb xmm12, xmm12
	pextrb edi, xmm12, 14
	test dil, 1
	je .Lce56a
	mov byte ptr [rcx + rsi - 1], al
.Lce56a:
	pshufhw xmm10, xmm10, 132
	pshufhw xmm9, xmm9, 132
	pand xmm9, xmm10
	pshufhw xmm10, xmm11, 132
	por xmm10, xmm9
	pxor xmm10, xmm14
	packssdw xmm9, xmm10
	packsswb xmm9, xmm9
	pextrb edi, xmm9, 15
	test dil, 1
	je .Lce5a5
	mov byte ptr [rcx + rsi], al
.Lce5a5:
	add rsi, 16
	movdqa xmm9, xmmword ptr [rip + block_16c0b0]
	paddq xmm1, xmm9
	paddq xmm2, xmm9
	paddq xmm3, xmm9
	paddq xmm4, xmm9
	paddq xmm5, xmm9
	paddq xmm6, xmm9
	paddq xmm7, xmm9
	paddq xmm8, xmm9
	cmp rdx, rsi
	jne .Lce0cb
	mov eax, r14d
	jmp .Lce636
.Lce5e8:
	lea rdi, [r12 + rbp]
	add rdi, -272
	mov esi, 160
	sub rsi, r12
	lea rdx, [rip + a0D]
	mov r8, qword ptr [rbp - 80]
	jmp .Lce626
.Lce608:
	lea rdi, [r12 + rbp]
	add rdi, -272
	mov esi, 160
	sub rsi, r12
	lea rdx, [rip + a0D]
	mov r8, qword ptr [rbp - 88]
.Lce626:
	xor eax, eax
	call measure_text_length_import
.Lce62d:
	movdqa xmm15, xmmword ptr [rip + block_16c1e0]
.Lce636:
	cdqe
	add r12, rax
	add r13, r14
.Lce63e:
	mov al, byte ptr [r13]
	test al, al
	je .Lce66a
	lea rcx, [r12 + 16]
	cmp rcx, 160
	jb .Lcde50
	jmp .Lce66a
.Lce65a:
	lea rdx, [rip + a0D]
	mov r8d, dword ptr [rbp - 44]
	jmp .Lce626
.Lce667:
	xor r12d, r12d
.Lce66a:
	mov byte ptr [rbp + r12 - 272], 0
	lea rdi, [rbp - 272]
	mov rsi, qword ptr [rbp - 112]
	mov edx, dword ptr [rbp - 60]
	call copy_ascii_as_wide
	mov r12d, eax
.Lce689:
	mov eax, r12d
	add rsp, 344
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size format_date_or_time, . - format_date_or_time
.endif

// Forwards to the formatter with the default time picture.
.ifndef FROM_C_get_time_format_ex
	.section .text.get_time_format_ex,"ax",@progbits
	.globl get_time_format_ex
	.type get_time_format_ex,@function
get_time_format_ex:
	push rbp
	mov rbp, rsp
	mov rdi, rdx
	lea rdx, [rip + aHMmSsTt]
	mov rsi, rcx
	mov rcx, r8
	mov r8d, r9d
	pop rbp
	jmp inside_cdcae
	.size get_time_format_ex, . - get_time_format_ex
.endif

// Forwards to the formatter with the default date picture.
.ifndef FROM_C_get_date_format
	.section .text.get_date_format,"ax",@progbits
	.globl get_date_format
	.type get_date_format,@function
get_date_format:
	push rbp
	mov rbp, rsp
	mov rdi, rdx
	test sil, 2
	lea rax, [rip + aMDYyyy]
	lea rdx, [rip + aDdddMmmmDYyyy]
	cmove rdx, rax
	mov rsi, rcx
	mov rcx, r8
	mov r8d, r9d
	pop rbp
	jmp inside_cdcae
	.size get_date_format, . - get_date_format
.endif

// Forwards to the formatter with the default time picture.
.ifndef FROM_C_get_time_format
	.section .text.get_time_format,"ax",@progbits
	.globl get_time_format
	.type get_time_format,@function
get_time_format:
	push rbp
	mov rbp, rsp
	mov rdi, rdx
	lea rdx, [rip + aHMmSsTt]
	mov rsi, rcx
	mov rcx, r8
	mov r8d, r9d
	pop rbp
	jmp inside_cdcae
	.size get_time_format, . - get_time_format
.endif

// Returns the table of exported message formatting functions.
.ifndef FROM_C_get_format_message_export_table
	.section .text.get_format_message_export_table,"ax",@progbits
	.globl get_format_message_export_table
	.type get_format_message_export_table,@function
get_format_message_export_table:
	push rbp
	mov rbp, rsp
	lea rax, [rip + windows_text_pointer_1f39b0]
	pop rbp
	ret
	.size get_format_message_export_table, . - get_format_message_export_table
.endif

// Table entry that forwards FormatMessageA to the common trampoline.
.ifndef FROM_C_FormatMessageA
	.section .text.FormatMessageA,"ax",@progbits
	.globl FormatMessageA
	.type FormatMessageA,@function
FormatMessageA:
	lea rax, [rip + format_message_narrow]
	jmp call_function_with_windows_args
	.size FormatMessageA, . - FormatMessageA
.endif

// Table entry that forwards FormatMessageW to the common trampoline.
.ifndef FROM_C_FormatMessageW
	.section .text.FormatMessageW,"ax",@progbits
	.globl FormatMessageW
	.type FormatMessageW,@function
FormatMessageW:
	lea rax, [rip + format_message_wide]
	jmp call_function_with_windows_args
	.size FormatMessageW, . - FormatMessageW
.endif

// FormatMessageA: finds the message text for a code and fills in the inserts.
.ifndef FROM_C_format_message_narrow
	.section .text.format_message_narrow,"ax",@progbits
	.globl format_message_narrow
	.type format_message_narrow,@function
format_message_narrow:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 296
	test edi, 5120
	je .Lcf22b
	mov rbx, r8
	test r8, r8
	je .Lcf22b
	mov r15d, r9d
	mov r12d, edi
	bt edi, 10
	jb .Lcf277
	mov eax, edx
	and eax, 4294901760
	cmp eax, 2147942400
	movzx eax, dx
	cmovne eax, edx
	mov ecx, 8
	lea rdx, [rip + windows_text_data_1f39e0]
.Lcf216:
	cmp dword ptr [rcx + rdx - 8], eax
	je .Lcf23f
	add rcx, 16
	cmp rcx, 1352
	jne .Lcf216
	jmp .Lcf294
.Lcf22b:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 87
	jmp .Lcf31f
.Lcf23f:
	mov r14, qword ptr [rcx + rdx]
	test r14, r14
	je .Lcf294
	mov rdi, r14
	call strlen
	lea r13, [rbp - 304]
	mov ecx, 190
	mov rdi, r14
	mov rsi, rax
	mov rdx, r13
	call copy_utf8_text_bounded
	mov rsi, r13
	mov word ptr [rbp + rax - 304], 10
.Lcf277:
	mov rdx, qword ptr [rbp + 16]
	test rdx, rdx
	mov qword ptr [rbp - 56], rbx
	mov dword ptr [rbp - 44], r15d
	je .Lcf2a5
	bt r12d, 13
	jb .Lcf2a7
	mov rdx, qword ptr [rdx]
	jmp .Lcf2a7
.Lcf294:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 317
	jmp .Lcf31f
.Lcf2a5:
	xor edx, edx
.Lcf2a7:
	mov r14d, r12d
	shr r14d, 9
	and r14d, 1
	mov eax, 255
	mov r13d, r12d
	and r13d, eax
	xor r8d, r8d
	cmp r13d, eax
	sete r8b
	xorps xmm0, xmm0
	lea r15, [rbp - 96]
	movaps xmmword ptr [r15], xmm0
	mov qword ptr [r15 + 16], 0
	mov rdi, r15
	mov qword ptr [rbp - 72], rsi
	mov qword ptr [rbp - 64], rdx
	mov ecx, r14d
	call expand_message_inserts_narrow
	mov rbx, qword ptr [r15 + 16]
	inc rbx
	bt r12d, 8
	jb .Lcf337
	mov ecx, dword ptr [rbp - 44]
	mov eax, ecx
	cmp rbx, rax
	jbe .Lcf374
	test ecx, ecx
	je .Lcf310
	mov rax, qword ptr [rbp - 56]
	mov byte ptr [rax], 0
.Lcf310:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 122
.Lcf31f:
	xor r12d, r12d
.Lcf322:
	mov eax, r12d
	add rsp, 296
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.Lcf337:
	lea rdi, [rip + aLocalalloc]
	call find_builtin_windows_function
	mov edx, dword ptr [rbp - 44]
	cmp rbx, rdx
	cmova rdx, rbx
	xor r12d, r12d
	xor ecx, ecx
	call rax
	mov rcx, qword ptr [rbp - 56]
	mov qword ptr [rcx], rax
	mov rcx, rax
	test rax, rax
	jne .Lcf378
	call get_current_thread_block
	mov dword ptr [rax + 7820], 8
	jmp .Lcf322
.Lcf374:
	mov rcx, qword ptr [rbp - 56]
.Lcf378:
	xor r8d, r8d
	cmp r13d, 255
	sete r8b
	mov qword ptr [r15], rcx
	mov qword ptr [r15 + 8], rbx
	mov qword ptr [r15 + 16], 0
	mov rdi, r15
	mov rsi, qword ptr [rbp - 72]
	mov rdx, qword ptr [rbp - 64]
	mov rbx, rcx
	mov ecx, r14d
	call expand_message_inserts_narrow
	mov rax, qword ptr [r15 + 16]
	mov byte ptr [rbx + rax], 0
	mov r12d, dword ptr [r15 + 16]
	jmp .Lcf322
	.size format_message_narrow, . - format_message_narrow
.endif

// Copies a narrow message template, replacing escape and insert sequences.
.ifndef FROM_C_expand_message_inserts_narrow
	.section .text.expand_message_inserts_narrow,"ax",@progbits
	.globl expand_message_inserts_narrow
	.type expand_message_inserts_narrow,@function
expand_message_inserts_narrow:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	mov ebx, r8d
	mov r14d, ecx
	mov r15, rdx
	mov r13, rsi
	mov r12, rdi
	lea rdi, [rdx - 8]
	lea rsi, [rbp - 80]
.Lcf3e4:
	mov dl, byte ptr [r13]
	movzx eax, dl
	cmp eax, 12
	jle .Lcf40e
	cmp eax, 37
	je .Lcf43f
	cmp eax, 13
	jne .Lcf4b9
	cmp byte ptr [r13 + 1], 10
	jne .Lcf4b9
	jmp .Lcf4d9
.Lcf40e:
	cmp eax, 10
	jne .Lcf4b1
	mov rcx, qword ptr [r12 + 8]
	mov rax, qword ptr [r12 + 16]
	test bl, bl
	je .Lcf4e1
	cmp rax, rcx
	jae .Lcf4d1
	mov rcx, qword ptr [r12]
	mov byte ptr [rcx + rax], 32
	jmp .Lcf4cc
.Lcf43f:
	test r14b, r14b
	jne .Lcf4b9
	lea rax, [r13 + 1]
	mov cl, byte ptr [r13 + 1]
	movzx r9d, cl
	cmp r9d, 113
	jg .Lcf50f
	test r9d, r9d
	je .Lcf4b9
	cmp r9d, 110
	jne .Lcf54d
	mov rdx, qword ptr [r12 + 8]
	mov rcx, qword ptr [r12 + 16]
	cmp rcx, rdx
	jae .Lcf48a
	mov rdx, qword ptr [r12]
	mov byte ptr [rdx + rcx], 13
	mov rdx, qword ptr [r12 + 8]
	mov rcx, qword ptr [r12 + 16]
.Lcf48a:
	inc rcx
	mov qword ptr [r12 + 16], rcx
	cmp rcx, rdx
	jae .Lcf4a4
	mov rdx, qword ptr [r12]
	mov byte ptr [rdx + rcx], 10
	mov rcx, qword ptr [r12 + 16]
.Lcf4a4:
	inc rcx
	mov qword ptr [r12 + 16], rcx
	jmp .Lcf548
.Lcf4b1:
	test eax, eax
	je .Lcf632
.Lcf4b9:
	mov rax, qword ptr [r12 + 16]
	cmp rax, qword ptr [r12 + 8]
	jae .Lcf4d1
	mov rcx, qword ptr [r12]
	mov byte ptr [rcx + rax], dl
.Lcf4cc:
	mov rax, qword ptr [r12 + 16]
.Lcf4d1:
	inc rax
	mov qword ptr [r12 + 16], rax
.Lcf4d9:
	inc r13
	jmp .Lcf3e4
.Lcf4e1:
	cmp rax, rcx
	jae .Lcf4f8
	mov rcx, qword ptr [r12]
	mov byte ptr [rcx + rax], 13
	mov rcx, qword ptr [r12 + 8]
	mov rax, qword ptr [r12 + 16]
.Lcf4f8:
	inc rax
	mov qword ptr [r12 + 16], rax
	cmp rax, rcx
	jae .Lcf4d1
	mov rcx, qword ptr [r12]
	mov byte ptr [rcx + rax], 10
	jmp .Lcf4cc
.Lcf50f:
	cmp r9d, 114
	je .Lcf51b
	cmp r9d, 116
	jne .Lcf557
.Lcf51b:
	mov rdx, qword ptr [r12 + 16]
	cmp rdx, qword ptr [r12 + 8]
	jae .Lcf540
	cmp cl, 114
	sete cl
	shl cl, 2
	or cl, 9
	mov r9, qword ptr [r12]
	mov byte ptr [r9 + rdx], cl
.Lcf53b:
	mov rdx, qword ptr [r12 + 16]
.Lcf540:
	inc rdx
	mov qword ptr [r12 + 16], rdx
.Lcf548:
	mov r13, rax
	jmp .Lcf4d9
.Lcf54d:
	cmp r9d, 48
	je .Lcf632
.Lcf557:
	lea edx, [rcx - 58]
	cmp dl, -10
	ja .Lcf581
	mov rdx, qword ptr [r12 + 16]
	cmp rdx, qword ptr [r12 + 8]
	jae .Lcf540
	cmp cl, 98
	mov ecx, 32
	cmove r9d, ecx
	mov rcx, qword ptr [r12]
	mov byte ptr [rcx + rdx], r9b
	jmp .Lcf53b
.Lcf581:
	add cl, -48
	movzx edx, cl
	mov cl, byte ptr [r13 + 2]
	add r13, 2
	add cl, -48
	cmp cl, 10
	lea r9, [rdx + 4*rdx]
	movzx ecx, cl
	lea rcx, [rcx + 2*r9]
	cmovb rax, r13
	cmovae rcx, rdx
	movaps xmm0, xmmword ptr [rip + windows_text_block_1868d0]
	movaps xmmword ptr [rbp - 64], xmm0
	movaps xmm0, xmmword ptr [rip + windows_text_block_1868c0]
	movaps xmmword ptr [rbp - 80], xmm0
	cmp byte ptr [rax + 1], 33
	jne .Lcf5f4
	add rax, 2
	mov edx, 1
	mov r13, rax
.Lcf5d0:
	movzx eax, byte ptr [r13]
	test eax, eax
	je .Lcf5f9
	cmp eax, 33
	je .Lcf5f9
	lea r9, [rdx + 1]
	cmp r9, 31
	ja .Lcf5ef
	mov byte ptr [rbp + rdx - 80], al
	mov rdx, r9
.Lcf5ef:
	inc r13
	jmp .Lcf5d0
.Lcf5f4:
	mov r13, rax
	jmp .Lcf607
.Lcf5f9:
	mov byte ptr [rbp + rdx - 80], 0
	cmp byte ptr [r13], 1
	sbb r13, 0
.Lcf607:
	test r15, r15
	je .Lcf4d9
	lea rdx, [rdi + 8*rcx]
	mov ecx, 4
	mov qword ptr [rbp - 48], rdi
	mov rdi, r12
	call format_printf_narrow
	lea rsi, [rbp - 80]
	mov rdi, qword ptr [rbp - 48]
	jmp .Lcf4d9
.Lcf632:
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size expand_message_inserts_narrow, . - expand_message_inserts_narrow
.endif

// FormatMessageW: finds the message text for a code and fills in the inserts.
.ifndef FROM_C_format_message_wide
	.section .text.format_message_wide,"ax",@progbits
	.globl format_message_wide
	.type format_message_wide,@function
format_message_wide:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 488
	test edi, 5120
	je .Lcf6a8
	mov rbx, r8
	test r8, r8
	je .Lcf6a8
	mov r15d, r9d
	mov r12d, edi
	bt edi, 10
	jb .Lcf6f5
	mov eax, edx
	and eax, 4294901760
	cmp eax, 2147942400
	movzx eax, dx
	cmovne eax, edx
	mov ecx, 8
	lea rdx, [rip + windows_text_data_1f39e0]
.Lcf693:
	cmp dword ptr [rcx + rdx - 8], eax
	je .Lcf6bc
	add rcx, 16
	cmp rcx, 1352
	jne .Lcf693
	jmp .Lcf712
.Lcf6a8:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 87
	jmp .Lcf79f
.Lcf6bc:
	mov r14, qword ptr [rcx + rdx]
	test r14, r14
	je .Lcf712
	mov rdi, r14
	call strlen
	lea r13, [rbp - 496]
	mov ecx, 190
	mov rdi, r14
	mov rsi, rax
	mov rdx, r13
	call convert_utf8_to_utf16_a81b7
	mov rsi, r13
	mov dword ptr [rbp + 2*rax - 496], 10
.Lcf6f5:
	mov rdx, qword ptr [rbp + 16]
	test rdx, rdx
	mov qword ptr [rbp - 56], rbx
	mov dword ptr [rbp - 44], r15d
	je .Lcf723
	bt r12d, 13
	jb .Lcf725
	mov rdx, qword ptr [rdx]
	jmp .Lcf725
.Lcf712:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 317
	jmp .Lcf79f
.Lcf723:
	xor edx, edx
.Lcf725:
	mov r14d, r12d
	shr r14d, 9
	and r14d, 1
	mov eax, 255
	mov r13d, r12d
	and r13d, eax
	xor r8d, r8d
	cmp r13d, eax
	sete r8b
	xorps xmm0, xmm0
	lea r15, [rbp - 96]
	movaps xmmword ptr [r15], xmm0
	mov qword ptr [r15 + 16], 0
	mov rdi, r15
	mov qword ptr [rbp - 72], rsi
	mov qword ptr [rbp - 64], rdx
	mov ecx, r14d
	call expand_message_inserts_wide
	mov rbx, qword ptr [r15 + 16]
	inc rbx
	bt r12d, 8
	jb .Lcf7b7
	mov ecx, dword ptr [rbp - 44]
	mov eax, ecx
	cmp rbx, rax
	jbe .Lcf7f7
	test ecx, ecx
	je .Lcf790
	mov rax, qword ptr [rbp - 56]
	mov word ptr [rax], 0
.Lcf790:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 122
.Lcf79f:
	xor r12d, r12d
.Lcf7a2:
	mov eax, r12d
	add rsp, 488
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.Lcf7b7:
	lea rdi, [rip + aLocalalloc]
	call find_builtin_windows_function
	mov edx, dword ptr [rbp - 44]
	cmp rbx, rdx
	cmova rdx, rbx
	add rdx, rdx
	xor r12d, r12d
	xor ecx, ecx
	call rax
	mov rcx, qword ptr [rbp - 56]
	mov qword ptr [rcx], rax
	mov rcx, rax
	test rax, rax
	jne .Lcf7fb
	call get_current_thread_block
	mov dword ptr [rax + 7820], 8
	jmp .Lcf7a2
.Lcf7f7:
	mov rcx, qword ptr [rbp - 56]
.Lcf7fb:
	xor r8d, r8d
	cmp r13d, 255
	sete r8b
	mov qword ptr [r15], rcx
	mov qword ptr [r15 + 8], rbx
	mov qword ptr [r15 + 16], 0
	mov rdi, r15
	mov rsi, qword ptr [rbp - 72]
	mov rdx, qword ptr [rbp - 64]
	mov rbx, rcx
	mov ecx, r14d
	call expand_message_inserts_wide
	mov r12, qword ptr [r15 + 16]
	mov word ptr [rbx + 2*r12], 0
	jmp .Lcf7a2
	.size format_message_wide, . - format_message_wide
.endif

// Copies a wide message template, replacing escape and insert sequences.
.ifndef FROM_C_expand_message_inserts_wide
	.section .text.expand_message_inserts_wide,"ax",@progbits
	.globl expand_message_inserts_wide
	.type expand_message_inserts_wide,@function
expand_message_inserts_wide:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 72
	mov ebx, r8d
	mov r14d, ecx
	mov r15, rdx
	mov r13, rsi
	mov r12, rdi
	lea r8, [rdx - 8]
	xorps xmm0, xmm0
	lea r10, [rbp - 112]
.Lcf869:
	movzx eax, word ptr [r13]
	movzx ecx, ax
	cmp ecx, 12
	jle .Lcf895
	cmp ecx, 37
	je .Lcf8c7
	cmp ecx, 13
	jne .Lcf92a
	cmp word ptr [r13 + 2], 10
	jne .Lcf92a
	jmp .Lcf9b4
.Lcf895:
	cmp ecx, 10
	jne .Lcf922
	mov rcx, qword ptr [r12 + 8]
	mov rax, qword ptr [r12 + 16]
	test bl, bl
	je .Lcf948
	cmp rax, rcx
	jae .Lcf8bf
	mov rcx, qword ptr [r12]
	mov word ptr [rcx + 2*rax], 32
.Lcf8bf:
	inc rax
	jmp .Lcf96f
.Lcf8c7:
	test r14b, r14b
	jne .Lcf92a
	movzx ecx, word ptr [r13 + 2]
	test rcx, rcx
	je .Lcf92a
	lea rax, [r13 + 2]
	cmp ecx, 113
	jle .Lcf976
	cmp ecx, 114
	je .Lcf8f1
	cmp ecx, 116
	jne .Lcf9c6
.Lcf8f1:
	mov rdx, qword ptr [r12 + 16]
	cmp rdx, qword ptr [r12 + 8]
	jae .Lcf915
	xor esi, esi
	cmp ecx, 114
	sete sil
	lea ecx, [4*rsi + 9]
	mov rsi, qword ptr [r12]
	mov word ptr [rsi + 2*rdx], cx
.Lcf915:
	inc rdx
	mov qword ptr [r12 + 16], rdx
	jmp .Lcf9b1
.Lcf922:
	test ecx, ecx
	je .Lcfab3
.Lcf92a:
	mov rcx, qword ptr [r12 + 16]
	cmp rcx, qword ptr [r12 + 8]
	jae .Lcf93e
	mov rdx, qword ptr [r12]
	mov word ptr [rdx + 2*rcx], ax
.Lcf93e:
	inc rcx
	mov qword ptr [r12 + 16], rcx
	jmp .Lcf9b4
.Lcf948:
	cmp rax, rcx
	jae .Lcf957
	mov rdx, qword ptr [r12]
	mov word ptr [rdx + 2*rax], 13
.Lcf957:
	lea rdx, [rax + 1]
	cmp rdx, rcx
	jae .Lcf96b
	mov rcx, qword ptr [r12]
	mov word ptr [rcx + 2*rax + 2], 10
.Lcf96b:
	add rax, 2
.Lcf96f:
	mov qword ptr [r12 + 16], rax
	jmp .Lcf9b4
.Lcf976:
	cmp ecx, 110
	jne .Lcf9bd
	mov rdx, qword ptr [r12 + 8]
	mov rcx, qword ptr [r12 + 16]
	cmp rcx, rdx
	jae .Lcf994
	mov rsi, qword ptr [r12]
	mov word ptr [rsi + 2*rcx], 13
.Lcf994:
	lea rsi, [rcx + 1]
	cmp rsi, rdx
	jae .Lcf9a8
	mov rdx, qword ptr [r12]
	mov word ptr [rdx + 2*rcx + 2], 10
.Lcf9a8:
	add rcx, 2
	mov qword ptr [r12 + 16], rcx
.Lcf9b1:
	mov r13, rax
.Lcf9b4:
	add r13, 2
	jmp .Lcf869
.Lcf9bd:
	cmp ecx, 48
	je .Lcfab3
.Lcf9c6:
	lea edx, [rcx - 58]
	cmp dx, -10
	ja .Lcf9f8
	mov rdx, qword ptr [r12 + 16]
	cmp rdx, qword ptr [r12 + 8]
	jae .Lcf915
	cmp rcx, 98
	mov esi, 32
	cmove ecx, esi
	mov rsi, qword ptr [r12]
	mov word ptr [rsi + 2*rdx], cx
	jmp .Lcf915
.Lcf9f8:
	add ecx, -48
	movzx edx, word ptr [r13 + 4]
	lea esi, [rdx - 48]
	cmp si, 9
	ja .Lcfa1b
	add r13, 4
	lea rax, [rcx + 4*rcx]
	and edx, 15
	lea rcx, [rdx + 2*rax]
	mov rax, r13
.Lcfa1b:
	movaps xmmword ptr [rbp - 112], xmm0
	movaps xmmword ptr [rbp - 64], xmm0
	movaps xmmword ptr [rbp - 80], xmm0
	movaps xmmword ptr [rbp - 96], xmm0
	mov dword ptr [rbp - 112], 7536677
	cmp word ptr [rax + 2], 33
	jne .Lcfa66
	add rax, 4
	mov edx, 1
.Lcfa42:
	movzx esi, word ptr [rax]
	test esi, esi
	je .Lcfa6b
	cmp esi, 33
	je .Lcfa6b
	lea rdi, [rdx + 1]
	cmp rdi, 31
	ja .Lcfa60
	mov word ptr [rbp + 2*rdx - 112], si
	mov rdx, rdi
.Lcfa60:
	add rax, 2
	jmp .Lcfa42
.Lcfa66:
	mov r13, rax
	jmp .Lcfa82
.Lcfa6b:
	mov word ptr [rbp + 2*rdx - 112], 0
	cmp word ptr [rax], 1
	mov edx, 0
	sbb rdx, rdx
	lea r13, [rax + 2*rdx]
.Lcfa82:
	test r15, r15
	je .Lcf9b4
	lea rdx, [r8 + 8*rcx]
	mov ecx, 4
	mov rdi, r12
	mov rsi, r10
	mov qword ptr [rbp - 48], r8
	call format_printf_wide
	lea r10, [rbp - 112]
	xorps xmm0, xmm0
	mov r8, qword ptr [rbp - 48]
	jmp .Lcf9b4
.Lcfab3:
	add rsp, 72
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size expand_message_inserts_wide, . - expand_message_inserts_wide
.endif

// Finds one wide string inside another from the start or end.
.ifndef FROM_C_find_string_ordinal
	.section .text.find_string_ordinal,"ax",@progbits
	.globl find_string_ordinal
	.type find_string_ordinal,@function
find_string_ordinal:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov dword ptr [rbp - 48], r9d
	cmp r8d, -1
	jl .Ldea29
	mov r13d, edx
	cmp edx, -1
	jl .Ldea29
	test rsi, rsi
	je .Ldea29
	mov r14, rcx
	test rcx, rcx
	je .Ldea29
	lea eax, [rdi - 1048576]
	rol eax, 12
	cmp eax, 7
	ja .Ldea4c
	mov ecx, 139
	bt ecx, eax
	jae .Ldea4c
	mov r12d, r8d
	test r13d, r13d
	jns .Lde946
	mov r13d, 4294967295
	mov rax, rsi
.Lde939:
	inc r13d
	cmp word ptr [rax], 0
	lea rax, [rax + 2]
	jne .Lde939
.Lde946:
	mov qword ptr [rbp - 64], rdi
	mov qword ptr [rbp - 56], rsi
	test r12d, r12d
	jns .Lde969
	mov r12d, 4294967295
	mov rax, r14
.Lde95c:
	inc r12d
	cmp word ptr [rax], 0
	lea rax, [rax + 2]
	jne .Lde95c
.Lde969:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 0
	mov eax, r13d
	sub eax, r12d
	mov dword ptr [rbp - 44], eax
	js .Ldea38
	mov rcx, qword ptr [rbp - 64]
	cmp ecx, 1048576
	je .Ldea5d
	cmp ecx, 2097152
	mov r8, qword ptr [rbp - 56]
	jne .Ldeadf
	test r12d, r12d
	jle .Ldea24
	mov ecx, dword ptr [rbp - 44]
	mov eax, r12d
	lea rdx, [r8 + 2*rcx]
	mov rsi, rax
	neg rsi
	mov r8d, 1
	xor edi, edi
.Lde9c4:
	movzx r10d, word ptr [rdx + 2*r8 - 2]
	movzx r9d, word ptr [r14 + 2*r8 - 2]
	cmp dword ptr [rbp - 48], 0
	je .Lde9fc
	lea ecx, [r10 - 97]
	lea r11d, [r10 - 32]
	cmp cx, 26
	cmovae r11d, r10d
	lea ecx, [r9 - 97]
	lea r15d, [r9 - 32]
	cmp cx, 26
	cmovae r15d, r9d
	mov r10d, r11d
	mov r9d, r15d
.Lde9fc:
	cmp r10w, r9w
	jne .Ldea19
	cmp r8, rax
	setae dil
	lea rcx, [rsi + r8]
	inc rcx
	inc r8
	cmp rcx, 1
	jne .Lde9c4
.Ldea19:
	mov eax, 4294967295
	test dil, 1
	je .Ldea3d
.Ldea24:
	mov eax, dword ptr [rbp - 44]
	jmp .Ldea3d
.Ldea29:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 87
.Ldea38:
	mov eax, 4294967295
.Ldea3d:
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.Ldea4c:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 1004
	jmp .Ldea38
.Ldea5d:
	test r12d, r12d
	mov r11, qword ptr [rbp - 56]
	jle .Ldeb8c
	mov eax, r12d
	mov rcx, rax
	neg rcx
	mov edx, 1
	xor esi, esi
.Ldea7a:
	movzx r8d, word ptr [r11 + 2*rdx - 2]
	movzx edi, word ptr [r14 + 2*rdx - 2]
	cmp dword ptr [rbp - 48], 0
	je .Ldeab4
	lea r9d, [r8 - 97]
	lea r10d, [r8 - 32]
	cmp r9w, 26
	cmovae r10d, r8d
	lea r8d, [rdi - 97]
	lea r9d, [rdi - 32]
	cmp r8w, 26
	cmovae r9d, edi
	mov r8d, r10d
	mov edi, r9d
.Ldeab4:
	cmp r8w, di
	jne .Ldead1
	cmp rdx, rax
	setae sil
	lea rdi, [rcx + rdx]
	inc rdi
	inc rdx
	cmp rdi, 1
	jne .Ldea7a
.Ldead1:
	movzx eax, sil
	and eax, 1
	dec eax
	jmp .Ldea3d
.Ldeadf:
	mov edx, r12d
	sub r13d, r12d
	inc r13d
	mov rsi, rdx
	neg rsi
	xor edi, edi
.Ldeaf0:
	mov eax, dword ptr [rbp - 44]
	sub eax, edi
	cmp ecx, 4194304
	cmove eax, edi
	test r12d, r12d
	jle .Ldea3d
	movsxd rcx, eax
	lea r8, [r8 + 2*rcx]
	mov r9d, 1
	xor r10d, r10d
.Ldeb17:
	movzx ecx, word ptr [r8 + 2*r9 - 2]
	movzx r11d, word ptr [r14 + 2*r9 - 2]
	cmp dword ptr [rbp - 48], 0
	je .Ldeb4d
	lea r15d, [rcx - 97]
	lea ebx, [rcx - 32]
	cmp r15w, 26
	cmovae ebx, ecx
	lea ecx, [r11 - 97]
	lea r15d, [r11 - 32]
	cmp cx, 26
	cmovae r15d, r11d
	mov ecx, ebx
	mov r11d, r15d
.Ldeb4d:
	cmp cx, r11w
	jne .Ldeb6a
	cmp r9, rdx
	setae r10b
	lea rcx, [rsi + r9]
	inc rcx
	inc r9
	cmp rcx, 1
	jne .Ldeb17
.Ldeb6a:
	test r10b, 1
	jne .Ldea3d
	inc edi
	cmp edi, r13d
	mov r8, qword ptr [rbp - 56]
	mov rcx, qword ptr [rbp - 64]
	jne .Ldeaf0
	jmp .Ldea38
.Ldeb8c:
	xor eax, eax
	jmp .Ldea3d
	.size find_string_ordinal, . - find_string_ordinal
.endif

// Converts a narrow argument into a local wide buffer, or keeps it empty.
.ifndef FROM_C_convert_argument_to_wide
	.section .text.convert_argument_to_wide,"ax",@progbits
	.globl convert_argument_to_wide
	.type convert_argument_to_wide,@function
convert_argument_to_wide:
	mov qword ptr [rdi + 1040], 0
	test rsi, rsi
	je .Le0e47
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rdx, rsi
	mov rbx, rdi
	mov edi, 65001
	xor esi, esi
	mov ecx, 4294967295
	mov r8, rbx
	mov r9d, 520
	call convert_utf8_to_utf16
	test eax, eax
	jle .Le0e41
	mov qword ptr [rbx + 1040], rbx
.Le0e41:
	add rsp, 8
	pop rbx
	pop rbp
.Le0e47:
	ret
	.size convert_argument_to_wide, . - convert_argument_to_wide
.endif

// Converts text to wide and returns the length or the size needed.
.ifndef FROM_C_copy_text_to_wide_output
	.section .text.copy_text_to_wide_output,"ax",@progbits
	.globl copy_text_to_wide_output
	.type copy_text_to_wide_output,@function
copy_text_to_wide_output:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 1040
	mov r12d, edx
	mov rbx, rsi
	mov rdx, rdi
	xor r14d, r14d
	lea r8, [rbp - 1072]
	mov edi, 65001
	xor esi, esi
	mov ecx, 4294967295
	mov r9d, 520
	call convert_utf8_to_utf16
	mov r15d, eax
	cmp eax, r12d
	ja .Le0f9d
	test rbx, rbx
	je .Le0f9d
	test r15d, r15d
	jle .Le0f9d
	mov edx, r15d
	add rdx, rdx
	lea rsi, [rbp - 1072]
	mov rdi, rbx
	call memcpy_import
	dec r15d
	mov r14d, r15d
	jmp .Le0fa4
.Le0f9d:
	test r15d, r15d
	cmovg r14d, r15d
.Le0fa4:
	mov eax, r14d
	add rsp, 1040
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size copy_text_to_wide_output, . - copy_text_to_wide_output
.endif

// Copies text into a narrow buffer and returns the length or size needed.
.ifndef FROM_C_copy_text_to_narrow_output
	.section .text.copy_text_to_narrow_output,"ax",@progbits
	.globl copy_text_to_narrow_output
	.type copy_text_to_narrow_output,@function
copy_text_to_narrow_output:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 1040
	mov r12d, edx
	mov r14, rsi
	mov rbx, rdi
	lea r8, [rbp - 1072]
	mov edi, 65001
	xor esi, esi
	mov rdx, rbx
	mov ecx, 4294967295
	mov r9d, 520
	call convert_utf8_to_utf16
	mov rdi, rbx
	call strlen
	mov r15, rax
	inc eax
	test r14, r14
	je .Le10df
	cmp eax, r12d
	ja .Le10df
	mov edx, eax
	mov rdi, r14
	mov rsi, rbx
	call memcpy_import
	jmp .Le10e2
.Le10df:
	mov r15d, eax
.Le10e2:
	mov eax, r15d
	add rsp, 1040
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size copy_text_to_narrow_output, . - copy_text_to_narrow_output
.endif

// Unsure: empties a wide output string and returns zero.
.ifndef FROM_C_clear_wide_output_text
	.section .text.clear_wide_output_text,"ax",@progbits
	.globl clear_wide_output_text
	.type clear_wide_output_text,@function
clear_wide_output_text:
	push rbp
	mov rbp, rsp
	test edi, edi
	je .Le17e4
	test rsi, rsi
	je .Le17e4
	mov word ptr [rsi], 0
.Le17e4:
	xor eax, eax
	pop rbp
	ret
	.size clear_wide_output_text, . - clear_wide_output_text
.endif

// Unsure: empties a narrow output string and returns zero.
.ifndef FROM_C_clear_narrow_output_text
	.section .text.clear_narrow_output_text,"ax",@progbits
	.globl clear_narrow_output_text
	.type clear_narrow_output_text,@function
clear_narrow_output_text:
	push rbp
	mov rbp, rsp
	test edi, edi
	je .Le17f8
	test rsi, rsi
	je .Le17f8
	mov byte ptr [rsi], 0
.Le17f8:
	xor eax, eax
	pop rbp
	ret
	.size clear_narrow_output_text, . - clear_narrow_output_text
.endif

// Compares two strings, allowing null pointers.
.ifndef FROM_C_lstrcmp
	.section .text.lstrcmp,"ax",@progbits
	.globl lstrcmp
	.type lstrcmp,@function
lstrcmp:
	test rdi, rdi
	.byte 0x74,0x20
	test rsi, rsi
	.byte 0x74,0x1b
	.size lstrcmp, . - lstrcmp
.endif

// Reduces a string comparison to minus one, zero or one.
.ifndef FROM_C_get_sign_of_text_compare
	.section .text.get_sign_of_text_compare,"ax",@progbits
	.globl get_sign_of_text_compare
	.type get_sign_of_text_compare,@function
get_sign_of_text_compare:
	push rbp
	mov rbp, rsp
	call strstr
	mov ecx, eax
	mov edx, eax
	sar edx, 31
	xor eax, eax
	test ecx, ecx
	setne al
	or eax, edx
	pop rbp
	ret
	.globl inside_e1f3a
inside_e1f3a:
	xor eax, eax
	test rdi, rdi
	setne al
	cmp rsi, 1
	adc eax, -1
	ret
	.size get_sign_of_text_compare, . - get_sign_of_text_compare
.endif

// Unsure: calls the callback for up to three fixed strings.
.ifndef FROM_C_enumerate_three_fixed_names
	.section .text.enumerate_three_fixed_names,"ax",@progbits
	.globl enumerate_three_fixed_names
	.type enumerate_three_fixed_names,@function
enumerate_three_fixed_names:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 40
	test rdi, rdi
	je .Le20f3
	xor esi, esi
	lea rbx, [rip + windows_text_pointer_1f7920]
.Le20d3:
	mov rcx, qword ptr [rsi + rbx]
	call rdi
	mov ecx, eax
	mov eax, 1
	test ecx, ecx
	je .Le2104
	lea rcx, [rsi + 8]
	cmp rsi, 16
	mov rsi, rcx
	jne .Le20d3
	jmp .Le2104
.Le20f3:
	call get_current_thread_block
	mov dword ptr [rax + 7820], 87
	xor eax, eax
.Le2104:
	add rsp, 40
	pop rbx
	pop rbp
	ret
	.size enumerate_three_fixed_names, . - enumerate_three_fixed_names
.endif

// Passes a narrow text query to the wide character type call.
.ifndef FROM_C_GetStringTypeA_e2113
	.section .text.GetStringTypeA_e2113,"ax",@progbits
	.globl GetStringTypeA_e2113
	.type GetStringTypeA_e2113,@function
GetStringTypeA_e2113:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 32
	mov rbx, r8
	mov r14d, ecx
	mov r15, rdx
	mov r12d, esi
	cmp byte ptr [rip + windows_text_byte_3e25b8], 1
	jne .Le2159
	mov rax, qword ptr [rip + windows_text_long_3e25b0]
.Le213e:
	mov ecx, r12d
	mov rdx, r15
	mov r8d, r14d
	mov r9, rbx
	call rax
	add rsp, 32
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
.Le2159:
	lea rdi, [rip + aGetstringtypew]
	call find_builtin_windows_function
	mov qword ptr [rip + windows_text_long_3e25b0], rax
	mov byte ptr [rip + windows_text_byte_3e25b8], 1
	jmp .Le213e
	.size GetStringTypeA_e2113, . - GetStringTypeA_e2113
.endif

// Returns the table of locale functions.
.ifndef FROM_C_get_locale_export_table_f1d49
	.section .text.get_locale_export_table_f1d49,"ax",@progbits
	.globl get_locale_export_table_f1d49
	.type get_locale_export_table_f1d49,@function
get_locale_export_table_f1d49:
	push rbp
	mov rbp, rsp
	lea rax, [rip + windows_text_pointer_1f91c0]
	pop rbp
	ret
	lea rax, [rip + GetACP]
	jmp inside_434d7
	lea rax, [rip + IsValidCodePage]
	jmp inside_434d7
	lea rax, [rip + GetCPInfo]
	jmp inside_434d7
	lea rax, [rip + GetCPInfoExW]
	jmp inside_434d7
	lea rax, [rip + GetCPInfoExA]
	jmp inside_434d7
	lea rax, [rip + GetStringTypeW]
	jmp inside_434d7
	.size get_locale_export_table_f1d49, . - get_locale_export_table_f1d49
.endif

// Forwards to the string mapping routine.
.ifndef FROM_C_LCMapStringEx
	.section .text.LCMapStringEx,"ax",@progbits
	.globl LCMapStringEx
	.type LCMapStringEx,@function
LCMapStringEx:
	lea rax, [rip + map_string_case]
	jmp call_function_with_windows_args
	lea rax, [rip + LCMapStringW]
	jmp inside_434d7
	lea rax, [rip + GetUserDefaultLCID]
	jmp inside_434d7
	lea rax, [rip + IsValidLocale]
	jmp inside_434d7
	.size LCMapStringEx, . - LCMapStringEx
.endif

// Returns code page UTF-8.
.ifndef FROM_C_GetACP
	.section .text.GetACP,"ax",@progbits
	.globl GetACP
	.type GetACP,@function
GetACP:
	push rbp
	mov rbp, rsp
	mov eax, 65001
	pop rbp
	ret
	.size GetACP, . - GetACP
.endif

// Accepts only UTF-8.
.ifndef FROM_C_IsValidCodePage
	.section .text.IsValidCodePage,"ax",@progbits
	.globl IsValidCodePage
	.type IsValidCodePage,@function
IsValidCodePage:
	push rbp
	mov rbp, rsp
	xor eax, eax
	cmp edi, 65001
	sete al
	pop rbp
	ret
	.size IsValidCodePage, . - IsValidCodePage
.endif

// Fills code page information for UTF-8.
.ifndef FROM_C_GetCPInfo
	.section .text.GetCPInfo,"ax",@progbits
	.globl GetCPInfo
	.type GetCPInfo,@function
GetCPInfo:
	cmp edi, 2
	jb .Lf1df7
	cmp edi, 65001
	.byte 0x75,0x1a
.Lf1df7:
	mov dword ptr [rsi], 4
	mov byte ptr [rsi + 4], 63
	xor eax, eax
	mov qword ptr [rsi + 5], rax
	mov qword ptr [rsi + 12], rax
	mov eax, 1
	ret
	.size GetCPInfo, . - GetCPInfo
.endif

// Sets the bad parameter error.
.ifndef FROM_C_report_bad_code_page
	.section .text.report_bad_code_page,"ax",@progbits
	.globl report_bad_code_page
	.type report_bad_code_page,@function
report_bad_code_page:
	push rbp
	mov rbp, rsp
	call get_current_thread_block
	mov dword ptr [rax + 7820], 87
	xor eax, eax
	pop rbp
	ret
	.size report_bad_code_page, . - report_bad_code_page
.endif

// Fills extended UTF-8 code page information with a wide name.
.ifndef FROM_C_GetCPInfoExW
	.section .text.GetCPInfoExW,"ax",@progbits
	.globl GetCPInfoExW
	.type GetCPInfoExW,@function
GetCPInfoExW:
	cmp edi, 2
	jb .Lf1e35
	cmp edi, 65001
	.byte 0x75,0x40
.Lf1e35:
	mov dword ptr [rdx], 4
	mov byte ptr [rdx + 4], 63
	xor eax, eax
	mov qword ptr [rdx + 5], rax
	mov qword ptr [rdx + 10], rax
	mov word ptr [rdx + 18], 65533
	mov dword ptr [rdx + 20], 65001
	lea rcx, [rip + a65001Utf8]
.Lf1e5d:
	movsx esi, byte ptr [rax + rcx]
	mov word ptr [rdx + 2*rax + 24], si
	inc rax
	cmp rax, 14
	jne .Lf1e5d
	mov eax, 1
	ret
	.size GetCPInfoExW, . - GetCPInfoExW
.endif

// Sets the bad parameter error.
.ifndef FROM_C_report_bad_code_page_wide
	.section .text.report_bad_code_page_wide,"ax",@progbits
	.globl report_bad_code_page_wide
	.type report_bad_code_page_wide,@function
report_bad_code_page_wide:
	push rbp
	mov rbp, rsp
	call get_current_thread_block
	mov dword ptr [rax + 7820], 87
	xor eax, eax
	pop rbp
	ret
	.size report_bad_code_page_wide, . - report_bad_code_page_wide
.endif

// Fills extended UTF-8 code page information with a narrow name.
.ifndef FROM_C_GetCPInfoExA
	.section .text.GetCPInfoExA,"ax",@progbits
	.globl GetCPInfoExA
	.type GetCPInfoExA,@function
GetCPInfoExA:
	cmp edi, 2
	jb .Lf1e99
	cmp edi, 65001
	.byte 0x75,0x43
.Lf1e99:
	mov dword ptr [rdx], 4
	mov byte ptr [rdx + 4], 63
	xor eax, eax
	mov qword ptr [rdx + 5], rax
	mov qword ptr [rdx + 10], rax
	mov word ptr [rdx + 18], 65533
	mov dword ptr [rdx + 20], 65001
	movabs rax, 6136189887926252854
	mov qword ptr [rdx + 24], rax
	movabs rax, 11602241149752616
	mov qword ptr [rdx + 30], rax
	mov eax, 1
	ret
	.size GetCPInfoExA, . - GetCPInfoExA
.endif

// Sets the bad parameter error.
.ifndef FROM_C_report_bad_code_page_narrow
	.section .text.report_bad_code_page_narrow,"ax",@progbits
	.globl report_bad_code_page_narrow
	.type report_bad_code_page_narrow,@function
report_bad_code_page_narrow:
	push rbp
	mov rbp, rsp
	call get_current_thread_block
	mov dword ptr [rax + 7820], 87
	xor eax, eax
	pop rbp
	ret
	.size report_bad_code_page_narrow, . - report_bad_code_page_narrow
.endif

// Writes character class flags for each wide character.
.ifndef FROM_C_GetStringTypeW
	.section .text.GetStringTypeW,"ax",@progbits
	.globl GetStringTypeW
	.type GetStringTypeW,@function
GetStringTypeW:
	push rbp
	mov rbp, rsp
	test edx, edx
	jns .Lf1f08
	xor edx, edx
.Lf1efd:
	cmp word ptr [rsi + 2*rdx], 0
	lea rdx, [rdx + 1]
	jne .Lf1efd
.Lf1f08:
	test edx, edx
	jle .Lf203e
	mov eax, edx
	xor edx, edx
.Lf1f14:
	cmp edi, 1
	jne .Lf1f4f
	movzx r8d, word ptr [rsi + 2*rdx]
	lea r10d, [r8 - 65]
	mov r9w, 769
	cmp r10d, 26
	jae .Lf1f64
.Lf1f2d:
	cmp r8w, 127
	ja .Lf1f52
	or r8d, 32
	add r8d, -97
	cmp r8d, 5
	ja .Lf1f52
.Lf1f42:
	movzx r9d, r9w
	or r9d, 128
	jmp .Lf1f52
.Lf1f4f:
	xor r9d, r9d
.Lf1f52:
	mov word ptr [rcx + 2*rdx], r9w
	inc rdx
	cmp rax, rdx
	jne .Lf1f14
	jmp .Lf203e
.Lf1f64:
	cmp r8d, 215
	je .Lf1f7f
	lea r10d, [r8 - 192]
	mov r9w, 769
	cmp r10d, 31
	jb .Lf1f52
.Lf1f7f:
	lea r10d, [r8 - 97]
	mov r9w, 770
	cmp r10d, 26
	jb .Lf1f2d
	lea r9d, [r8 - 223]
	cmp r9d, 33
	setb r10b
	cmp r8d, 247
	setne r9b
	and r9b, r10b
	cmp r8d, 255
	ja .Lf202d
	test r9b, r9b
	jne .Lf202d
	lea r10d, [r8 - 48]
	mov r9w, 516
	cmp r10d, 10
	jb .Lf1f42
	mov r10d, r8d
	and r10d, 65407
	mov r9w, 584
	cmp r10d, 32
	je .Lf1f2d
	cmp r8w, 32
	jb .Lf1fff
	lea r10d, [r8 - 127]
	mov r9w, 528
	cmp r10d, 32
	ja .Lf1f2d
.Lf1fff:
	lea r9d, [r8 - 9]
	xor r10d, r10d
	cmp r9d, 5
	setb r10b
	xor r9d, r9d
	cmp r8d, 9
	sete r9b
	shl r9d, 6
	lea r9d, [r9 + 8*r10]
	add r9d, 544
	jmp .Lf1f2d
.Lf202d:
	movzx r8d, r9b
	lea r9d, [2*r8 + 768]
	jmp .Lf1f52
.Lf203e:
	mov eax, 1
	pop rbp
	ret
	.size GetStringTypeW, . - GetStringTypeW
.endif

// Changes the case of a wide string by mapping flags.
.ifndef FROM_C_map_string_case
	.section .text.map_string_case,"ax",@progbits
	.globl map_string_case
	.type map_string_case,@function
map_string_case:
	push rbp
	mov rbp, rsp
	mov edi, esi
	mov rsi, rdx
	mov edx, ecx
	mov rcx, r8
	mov r8d, r9d
	pop rbp
	.byte 0xe9,0x00,0x00,0x00,0x00
	.globl inside_f205c
inside_f205c:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov ebx, 50
	bt edi, 10
	jb .Lf208f
	mov eax, edx
	test edx, edx
	jns .Lf2080
	xor eax, eax
.Lf2075:
	cmp word ptr [rsi + 2*rax], 0
	lea rax, [rax + 1]
	jne .Lf2075
.Lf2080:
	test r8d, r8d
	je .Lf209c
	mov ebx, 122
	cmp eax, r8d
	jle .Lf20a3
.Lf208f:
	call get_current_thread_block
	mov dword ptr [rax + 7820], ebx
	xor eax, eax
.Lf209c:
	add rsp, 8
	pop rbx
	pop rbp
	ret
.Lf20a3:
	test eax, eax
	jle .Lf209c
	mov edx, eax
	xor r8d, r8d
	mov r9d, edi
	and r9d, 512
.Lf20b6:
	bt edi, 8
	movzx r10d, word ptr [rsi + 2*r8]
	jb .Lf20cf
	bt edi, 9
	jb .Lf2110
	xor r11d, r11d
	jmp .Lf2166
.Lf20cf:
	lea ebx, [r10 - 65]
	mov r11w, 32
	cmp ebx, 26
	jb .Lf2166
	lea r11d, [r10 - 192]
	cmp r11d, 31
	setb r11b
	cmp r10d, 215
	setne bl
	and bl, r11b
	movzx ebx, bl
	mov r11d, ebx
	shl r11d, 5
	test bl, bl
	jne .Lf2166
	test r9d, r9d
	je .Lf2166
.Lf2110:
	lea ebx, [r10 - 97]
	mov r11b, 1
	cmp ebx, 26
	jb .Lf2138
	lea r11d, [r10 - 223]
	cmp r11d, 33
	setb bl
	cmp r10d, 247
	setne r11b
	and r11b, bl
.Lf2138:
	cmp r10d, 223
	setne bl
	and bl, r11b
	cmp r10d, 255
	setne r11b
	and r11b, bl
	not r11b
	movzx r11d, r11b
	and r11d, 1
	shl r11d, 5
	add r11d, -32
.Lf2166:
	movsx r11d, r11w
	add r11d, r10d
	mov word ptr [rcx + 2*r8], r11w
	inc r8
	cmp rdx, r8
	jne .Lf20b6
	jmp .Lf209c
	.size map_string_case, . - map_string_case
.endif

// Small wrapper around the case mapping.
.ifndef FROM_C_LCMapStringW
	.section .text.LCMapStringW,"ax",@progbits
	.globl LCMapStringW
	.type LCMapStringW,@function
LCMapStringW:
	push rbp
	mov rbp, rsp
	mov edi, esi
	mov rsi, rdx
	mov edx, ecx
	mov rcx, r8
	mov r8d, r9d
	pop rbp
	jmp inside_f205c
	.size LCMapStringW, . - LCMapStringW
.endif

// Returns locale 1033.
.ifndef FROM_C_GetUserDefaultLCID
	.section .text.GetUserDefaultLCID,"ax",@progbits
	.globl GetUserDefaultLCID
	.type GetUserDefaultLCID,@function
GetUserDefaultLCID:
	push rbp
	mov rbp, rsp
	mov eax, 1033
	pop rbp
	ret
	.size GetUserDefaultLCID, . - GetUserDefaultLCID
.endif

// Accepts only locale 1033.
.ifndef FROM_C_IsValidLocale
	.section .text.IsValidLocale,"ax",@progbits
	.globl IsValidLocale
	.type IsValidLocale,@function
IsValidLocale:
	push rbp
	mov rbp, rsp
	xor eax, eax
	cmp edi, 1033
	sete al
	pop rbp
	ret
	.size IsValidLocale, . - IsValidLocale
.endif
