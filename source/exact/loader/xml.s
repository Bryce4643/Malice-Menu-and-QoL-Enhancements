// The exact code of loader/xml.c, function by function. Assembled, it is byte for byte what the original has.
	.include "loader/names.inc"
	.intel_syntax noprefix

// Cleans a UTF-8 name into a short fixed size field.
.ifndef FROM_C_sanitize_display_name
	.section .text.sanitize_display_name,"ax",@progbits
	.globl sanitize_display_name
	.type sanitize_display_name,@function
sanitize_display_name:
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [rdi], ymm0
	movzx ecx, byte ptr [rsi]
	test cl, cl
	je .L39b06
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	xor r15d, r15d
	mov r13d, 32
	xor eax, eax
	jmp .L39966
	.byte 0x66,0x90
.L39950:
	mov byte ptr [rdi + rax], r8b
.L39954:
	movzx ecx, byte ptr [rsi + rbx]
	add rsi, rbx
	mov rax, r12
	test cl, cl
	je .L39af8
.L39966:
	movzx edx, cl
	test dl, dl
	js .L399a0
	cmp rax, 31
	jae .L39af8
	lea r12, [rax + 1]
	mov ebx, 1
.L39980:
	mov r8b, 32
	cmp edx, 127
	je .L39950
	cmp cl, 33
	cmovb edx, r13d
	mov r8d, edx
	jmp .L39950
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L399a0:
	lea r9d, [rcx + 62]
	mov r8d, 1
	cmp r9b, 30
	jb .L399d5
	mov r9d, ecx
	mov r8d, 2
	and r9b, -16
	cmp r9b, -32
	je .L399d5
	lea r8d, [rcx + 16]
	cmp r8b, 5
	mov r8d, 4
	sbb r8d, 0
.L399d5:
	mov r9d, 63
	shrx r9d, r9d, r8d
	and r9d, edx
	cmp r8d, 4
	jne .L39a10
	mov r11b, 1
	xor r8d, r8d
.L399ef:
	test r11b, r11b
	je .L39a63
	mov ebx, r8d
.L399f7:
	lea r12, [rax + 1]
	cmp r12, 31
	ja .L39af8
	inc ebx
	mov byte ptr [rdi + rax], 63
	jmp .L39954
.L39a10:
	mov r10d, 1
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L39a20:
	mov r11d, r10d
	movzx ebx, byte ptr [rsi + r11]
	test ebx, ebx
	je .L39af8
	mov r11d, ebx
	mov r14d, r9d
	and ebx, 63
	shl r14d, 6
	and r11d, -64
	or ebx, r14d
	cmp r11d, 128
	setne r11b
	cmovne r8d, r15d
	cmove r9d, ebx
	jne .L399ef
	inc r10d
	cmp r10d, r8d
	jbe .L39a20
	jmp .L399ef
.L39a63:
	cmp r8d, 3
	je .L39a9c
	cmp r8d, 2
	jne .L39ab5
	cmp r9d, 2048
	mov ebx, 2
	setb r10b
	and r9d, 4294965248
	cmp r9d, 55296
	sete r9b
	or r9b, r10b
	jne .L399f7
	jmp .L39ab5
.L39a9c:
	add r9d, 4293853184
	mov ebx, 3
	cmp r9d, 4293918720
	jb .L399f7
.L39ab5:
	mov ebx, r8d
	lea r12, [rax + rbx + 1]
	cmp r12, 32
	jae .L39af8
	inc rbx
	test r8d, r8d
	je .L39980
	add rax, rdi
	mov r13, rdi
	mov rdx, rbx
	mov r14, rsi
	mov rdi, rax
	vzeroupper
	call qword ptr [rip + memcpy_ptr]
	mov rdi, r13
	mov rsi, r14
	mov r13d, 32
	jmp .L39954
.L39af8:
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
.L39b06:
	vzeroupper
	ret
	int3
	int3
	int3
	int3
	int3
	int3
	.size sanitize_display_name, . - sanitize_display_name
.endif

// Copies an XML attribute value while decoding entities.
.ifndef FROM_C_xml_decode_entities
	.section .text.xml_decode_entities,"ax",@progbits
	.globl xml_decode_entities
	.type xml_decode_entities,@function
xml_decode_entities:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 56
	mov rbx, rdx
	test rsi, rsi
	je .L3ab23
	lea rax, [rdi + rsi]
	lea r10, [rbp - 47]
	xor r12d, r12d
	mov r13d, 32
	xor r15d, r15d
	mov qword ptr [rbp - 56], rdi
	mov qword ptr [rbp - 72], rsi
	mov qword ptr [rbp - 80], rax
	nop dword ptr [rax]
.L3a840:
	movzx edx, byte ptr [rdi + r15]
	mov ecx, 1
	mov byte ptr [rbp - 47], 0
	cmp dl, 38
	jne .L3a999
	mov rdx, r15
	lea r11, [rdi + r15]
	not rdx
	add rdx, rsi
	cmp rdx, 4
	jae .L3a880
	cmp rdx, 3
	je .L3a88e
	jmp .L3a930
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L3a880:
	cmp dword ptr [r11 + 1], 997223777
	je .L3a97f
.L3a88e:
	movzx r9d, word ptr [r11 + 1]
	movzx r8d, byte ptr [r11 + 3]
	mov eax, 3
	mov r14d, 4
	xor r9d, 29804
	xor r8d, 59
	or r8w, r9w
	je .L3a976
	movzx r9d, word ptr [r11 + 1]
	movzx r8d, byte ptr [r11 + 3]
	xor r9d, 29799
	xor r8d, 59
	or r8w, r9w
	lea r8, [rip + aGt_0]
	je .L3a991
	cmp rdx, 5
	jb .L3a930
	movzx r8d, byte ptr [r11 + 5]
	mov edx, dword ptr [r11 + 1]
	mov eax, 1953461617
	mov r14d, 6
	xor edx, eax
	xor r8d, 59
	mov eax, 5
	or r8d, edx
	je .L3aa86
	movzx r9d, byte ptr [r11 + 5]
	mov edx, dword ptr [r11 + 1]
	mov r8d, 1936683105
	xor edx, r8d
	xor r9d, 59
	lea r8, [rip + aApos]
	or r9d, edx
	je .L3a991
	.byte 0x66,0x90
.L3a930:
	lea rax, [r15 + 1]
	mov dl, 38
	cmp rax, rsi
	jae .L3a999
	cmp byte ptr [rdi + rax], 35
	jne .L3a999
	lea rax, [r15 + 2]
	mov qword ptr [rbp - 64], r11
	cmp rax, rsi
	jae .L3aa06
	movzx eax, byte ptr [rdi + rax]
	xor ecx, ecx
	mov edx, 10
	and al, -33
	cmp al, 88
	mov eax, 16
	sete cl
	cmove edx, eax
	lea r14, [r11 + rcx + 2]
	jmp .L3aa0f
.L3a976:
	lea r8, [rip + aLt_0]
	jmp .L3a991
.L3a97f:
	mov eax, 4
	mov r14d, 5
	lea r8, [rip + aAmp_0]
.L3a991:
	movzx edx, byte ptr [r8 + rax]
	mov rcx, r14
.L3a999:
	test dl, dl
	setne al
	cmp r12, 255
	setb r8b
	and r8b, al
	cmp r8b, 1
	jne .L3a9e8
	mov rax, r10
	mov r8, r12
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L3a9c0:
	movzx edx, dl
	lea r12, [r8 + 1]
	cmp dl, 33
	cmovb edx, r13d
	mov byte ptr [rbx + r8], dl
	movzx edx, byte ptr [rax]
	test dl, dl
	je .L3a9e8
	inc rax
	cmp r8, 254
	mov r8, r12
	jb .L3a9c0
.L3a9e8:
	add r15, rcx
	cmp r15, rsi
	jae .L3ab26
	cmp r12, 255
	jl .L3a840
	jmp .L3ab26
.L3aa06:
	lea r14, [r11 + 2]
	mov edx, 10
.L3aa0f:
	mov rdi, r14
	lea rsi, [rbp - 88]
	call qword ptr [rip + strtoul_ptr]
	mov r9, qword ptr [rbp - 88]
	mov dl, 38
	cmp r9, r14
	seta cl
	cmp r9, qword ptr [rbp - 80]
	setb dil
	and dil, cl
	mov ecx, 1
	cmp dil, 1
	jne .L3aa75
	cmp byte ptr [r9], 59
	mov rsi, qword ptr [rbp - 72]
	lea r10, [rbp - 47]
	jne .L3aa92
	lea rdi, [rax - 1]
	cmp rdi, 1114110
	mov rdi, qword ptr [rbp - 56]
	ja .L3a999
	cmp rax, 127
	ja .L3aa9b
	mov r8, qword ptr [rbp - 64]
	mov edx, eax
	mov rax, r10
	jmp .L3ab12
.L3aa75:
	mov rdi, qword ptr [rbp - 56]
	mov rsi, qword ptr [rbp - 72]
	lea r10, [rbp - 47]
	jmp .L3a999
.L3aa86:
	lea r8, [rip + aQuot_0]
	jmp .L3a991
.L3aa92:
	mov rdi, qword ptr [rbp - 56]
	jmp .L3a999
.L3aa9b:
	mov r8, qword ptr [rbp - 64]
	mov edx, eax
	cmp rax, 2047
	ja .L3aabc
	and al, 63
	shr edx, 6
	or al, -128
	or dl, -64
	mov byte ptr [rbp - 47], al
	lea rax, [rbp - 46]
	jmp .L3ab12
.L3aabc:
	cmp rax, 65535
	ja .L3aae5
	mov ecx, eax
	and al, 63
	shr edx, 12
	shr ecx, 6
	or al, -128
	or dl, -32
	and cl, 63
	or cl, -128
	mov byte ptr [rbp - 47], cl
	mov byte ptr [rbp - 46], al
	lea rax, [rbp - 45]
	jmp .L3ab12
.L3aae5:
	mov ecx, eax
	shr edx, 18
	shr ecx, 12
	or dl, -16
	and cl, 63
	or cl, -128
	mov byte ptr [rbp - 47], cl
	mov ecx, eax
	and al, 63
	shr ecx, 6
	or al, -128
	and cl, 63
	or cl, -128
	mov byte ptr [rbp - 46], cl
	mov byte ptr [rbp - 45], al
	lea rax, [rbp - 44]
.L3ab12:
	sub r9, r8
	mov byte ptr [rax], 0
	inc r9
	mov rcx, r9
	jmp .L3a999
.L3ab23:
	xor r12d, r12d
.L3ab26:
	mov byte ptr [rbx + r12], 0
	add rsp, 56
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
	.size xml_decode_entities, . - xml_decode_entities
.endif

// Appends text with XML special characters escaped.
.ifndef FROM_C_xml_escape_text
	.section .text.xml_escape_text,"ax",@progbits
	.globl xml_escape_text
	.type xml_escape_text,@function
xml_escape_text:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov r15, qword ptr [rip + stpcpy_ptr]
	mov rbx, rsi
	mov rax, rdi
	lea r14, [rip + jpt_3AC77]
	lea r12, [rip + aLt]
	lea r13, [rip + aGt]
	jmp .L3ac62
	mov rdi, rax
	lea rsi, [rip + aQuot]
.L3ac5c:
	call r15
	inc rbx
.L3ac62:
	movzx ecx, byte ptr [rbx]
	movzx ecx, cl
	lea edx, [rcx - 34]
	cmp edx, 28
	ja .L3ac95
	movsxd rdx, dword ptr [r14 + 4*rdx]
	add rdx, r14
	jmp rdx
	mov rdi, rax
	lea rsi, [rip + aAmp]
	jmp .L3ac5c
	mov rdi, rax
	mov rsi, r12
	jmp .L3ac5c
	mov rdi, rax
	mov rsi, r13
	jmp .L3ac5c
.L3ac95:
	test ecx, ecx
	je .L3acae
	cmp cl, 33
	mov edx, 32
	cmovb ecx, edx
	inc rbx
	mov byte ptr [rax], cl
	inc rax
	jmp .L3ac62
.L3acae:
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
	.size xml_escape_text, . - xml_escape_text
.endif

// Reads the next attribute or the end of a tag.
.ifndef FROM_C_xml_next_attribute
	.section .text.xml_next_attribute,"ax",@progbits
	.globl xml_next_attribute
	.type xml_next_attribute,@function
xml_next_attribute:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	mov r12, qword ptr [rdx]
	mov eax, 4294967295
	cmp r12, rsi
	jae .L4070a
	mov r14, rsi
	mov rsi, qword ptr [rbp + 16]
	mov rbx, rdi
	mov r10d, 1
	movabs r11, 4294977025
	.byte 0x0f,0x1f,0x40,0x00
.L40590:
	movzx edi, byte ptr [rbx + r12]
	test rdi, rdi
	je .L405b7
	cmp dil, 63
	ja .L405b7
	shlx r15, r10, rdi
	and r15, r11
	je .L405b7
	inc r12
	cmp r14, r12
	jne .L40590
	jmp .L4070a
.L405b7:
	mov r10, r14
	sub r10, r12
	cmp r10, 2
	jb .L405d0
	cmp word ptr [rbx + r12], 15919
	je .L406e9
.L405d0:
	cmp edi, 62
	jne .L405e8
	inc r12
	xor eax, eax
	mov qword ptr [rdx], r12
	mov dword ptr [rsi], 0
	jmp .L4070a
.L405e8:
	mov qword ptr [rcx], r12
	mov rcx, r14
	mov r13, r12
	sub rcx, r12
	jbe .L40659
	mov r13, r12
	mov qword ptr [rbp - 72], rcx
	mov qword ptr [rbp - 48], r8
	mov qword ptr [rbp - 64], r9
	mov qword ptr [rbp - 56], rdx
	jmp .L4061c
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L40610:
	inc r13
	cmp r13, r14
	jae .L406fa
.L4061c:
	movzx r15d, byte ptr [rbx + r13]
	mov edi, r15d
	call qword ptr [rip + isalnum_ptr]
	test eax, eax
	jne .L40610
	add r15d, -45
	cmp r15d, 50
	ja .L40648
	movabs rax, 1125899906850817
	bt rax, r15
	jb .L40610
.L40648:
	mov rdx, qword ptr [rbp - 56]
	mov r9, qword ptr [rbp - 64]
	mov r8, qword ptr [rbp - 48]
	mov eax, 4294967295
.L40659:
	mov rcx, r13
	sub rcx, r12
	mov qword ptr [r8], rcx
	cmp r13, r14
	jae .L4070a
	mov rcx, r14
	lea r15, [r13 + 1]
	neg rcx
	jmp .L4068e
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L40680:
	lea rsi, [rcx + r15 + 1]
	inc r15
	cmp rsi, 1
	je .L4070a
.L4068e:
	movzx esi, byte ptr [rbx + r15 - 1]
	cmp esi, 32
	je .L40680
	cmp esi, 9
	je .L40680
	cmp r13, r12
	je .L4070a
	cmp sil, 61
	setne cl
	cmp r15, r14
	setae sil
	or sil, cl
	jne .L4070a
	add r15, 2
	lea rsi, [rip + jpt_406D6]
.L406c1:
	movzx ecx, byte ptr [rbx + r15 - 2]
	lea edi, [rcx - 9]
	cmp edi, 30
	ja .L4070a
	movsxd rdi, dword ptr [rsi + 4*rdi]
	add rdi, rsi
	jmp rdi
	lea rcx, [r15 + 1]
	dec r15
	cmp r15, r14
	mov r15, rcx
	jb .L406c1
	jmp .L4070a
.L406e9:
	add r12, 2
	xor eax, eax
	mov qword ptr [rdx], r12
	mov dword ptr [rsi], 1
	jmp .L4070a
.L406fa:
	mov rax, qword ptr [rbp - 48]
	mov rcx, qword ptr [rbp - 72]
	mov qword ptr [rax], rcx
	mov eax, 4294967295
.L4070a:
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	lea rsi, [r15 - 1]
	cmp rsi, r14
	jae .L4070a
	mov r12d, 2
.L40728:
	lea rsi, [rbx + r12]
	cmp byte ptr [r15 + rsi - 3], cl
	je .L40742
	lea rsi, [r15 + r12 - 2]
	inc r12
	cmp rsi, r14
	jb .L40728
	jmp .L4070a
.L40742:
	lea rdi, [rbx + r15 - 1]
	mov rbx, rdx
	lea rsi, [r12 - 2]
	mov rdx, r9
	call xml_decode_entities
	lea rax, [r15 + r12 - 2]
	mov qword ptr [rbx], rax
	mov eax, 1
	jmp .L4070a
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
	.size xml_next_attribute, . - xml_next_attribute
.endif

// Parses a decimal or hex number with an upper limit.
.ifndef FROM_C_xml_parse_unsigned
	.section .text.xml_parse_unsigned,"ax",@progbits
	.globl xml_parse_unsigned
	.type xml_parse_unsigned,@function
xml_parse_unsigned:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 16
	dec rdi
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L40790:
	movzx eax, byte ptr [rdi + 1]
	inc rdi
	cmp al, 32
	je .L40790
	add al, -48
	xor ebx, ebx
	cmp al, 9
	ja .L40819
	mov r12, rdx
	mov r15, rsi
	mov r14, rdi
	call qword ptr [rip + __error_ptr]
	mov dword ptr [rax], 0
	mov rdi, r14
	mov edx, 10
	cmp byte ptr [r14], 48
	jne .L407d6
	movzx eax, byte ptr [rdi + 1]
	mov ecx, 16
	and al, -33
	cmp al, 88
	cmove edx, ecx
.L407d6:
	lea rsi, [rbp - 40]
	call qword ptr [rip + strtoull_ptr]
	mov r14, rax
	mov rax, qword ptr [rbp - 40]
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L407f0:
	movzx ecx, byte ptr [rax]
	cmp ecx, 32
	jne .L407fd
	inc rax
	jmp .L407f0
.L407fd:
	test ecx, ecx
	jne .L40819
	call qword ptr [rip + __error_ptr]
	cmp dword ptr [rax], 0
	jne .L40819
	cmp r14, r12
	ja .L40819
	mov ebx, 1
	mov qword ptr [r15], r14
.L40819:
	mov eax, ebx
	add rsp, 16
	pop rbx
	pop r12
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
	.size xml_parse_unsigned, . - xml_parse_unsigned
.endif

// Copies a name into 24 bytes, replacing odd characters.
.ifndef FROM_C_copy_safe_short_name
	.section .text.copy_safe_short_name,"ax",@progbits
	.globl copy_safe_short_name
	.type copy_safe_short_name,@function
copy_safe_short_name:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov r15, qword ptr [rip + isalnum_ptr]
	mov r14, rsi
	mov rbx, rdi
	xor r13d, r13d
	jmp .L4085d
.L40850:
	mov byte ptr [rbx + r13], r12b
	inc r13
	cmp r13, 23
	je .L40891
.L4085d:
	movsx r12d, byte ptr [r14 + r13]
	test r12d, r12d
	je .L40897
	movzx edi, r12b
	call r15
	test eax, eax
	jne .L40850
	mov edx, 4
	lea rdi, [rip + text_a83891]
	mov esi, r12d
	call qword ptr [rip + memchr_ptr]
	test rax, rax
	jne .L40850
	mov r12b, 95
	jmp .L40850
.L40891:
	mov r13d, 23
.L40897:
	mov ecx, 24
	mov eax, r13d
	xor esi, esi
	add rbx, rax
	sub ecx, r13d
	movsxd rdx, ecx
	mov rdi, rbx
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp qword ptr [rip + memset_ptr]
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
	.size copy_safe_short_name, . - copy_safe_short_name
.endif

// Reads true or false text and sets or clears a flag bit.
.ifndef FROM_C_xml_parse_flag
	.section .text.xml_parse_flag,"ax",@progbits
	.globl xml_parse_flag
	.type xml_parse_flag,@function
xml_parse_flag:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov r14, rsi
	lea rsi, [rip + aTrue]
	mov r15d, ecx
	mov ebx, edx
	mov r12, rdi
	.byte 0x67,0xe8,0x0a,0x31,0x03,0x00
	test eax, eax
	je .L4090c
	cmp byte ptr [r12], 49
	jne .L40910
	cmp byte ptr [r12 + 1], 0
	sete al
	jmp .L40912
.L4090c:
	mov al, 1
	jmp .L40912
.L40910:
	xor eax, eax
.L40912:
	lea rsi, [rip + aFalse]
	mov rdi, r12
	movzx r13d, al
	.byte 0x67,0xe8,0xda,0x30,0x03,0x00
	test eax, eax
	je .L4094a
	xor eax, eax
	cmp byte ptr [r12], 48
	mov ecx, 0
	jne .L40941
	cmp byte ptr [r12 + 1], 0
	sete cl
.L40941:
	test r13d, r13d
	jne .L4094a
	test cl, cl
	je .L40961
.L4094a:
	cmp r15d, r13d
	jne .L40956
	not bl
	and bl, byte ptr [r14]
	jmp .L40959
.L40956:
	or bl, byte ptr [r14]
.L40959:
	mov eax, 1
	mov byte ptr [r14], bl
.L40961:
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size xml_parse_flag, . - xml_parse_flag
.endif

// Parses a finite floating point number.
.ifndef FROM_C_xml_parse_float
	.section .text.xml_parse_float,"ax",@progbits
	.globl xml_parse_float
	.type xml_parse_float,@function
xml_parse_float:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 24
	xor ebx, ebx
	cmp byte ptr [rdi], 0
	je .L40a2b
	mov r15, rsi
	mov esi, 120
	mov r14, rdi
	call qword ptr [rip + strchr_ptr]
	test rax, rax
	jne .L40a2b
	mov rdi, r14
	mov esi, 88
	call qword ptr [rip + strchr_ptr]
	test rax, rax
	jne .L40a2b
	call qword ptr [rip + __error_ptr]
	lea rsi, [rbp - 32]
	mov rdi, r14
	mov dword ptr [rax], 0
	call qword ptr [rip + strtof_ptr]
	mov rax, qword ptr [rbp - 32]
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L409e0:
	movzx ecx, byte ptr [rax]
	cmp ecx, 32
	jne .L409ed
	inc rax
	jmp .L409e0
.L409ed:
	test ecx, ecx
	jne .L40a2b
	vmovaps xmmword ptr [rbp - 48], xmm0
	call qword ptr [rip + __error_ptr]
	cmp dword ptr [rax], 0
	jne .L40a2b
	vbroadcastss xmm0, dword ptr [rip + int_aee1b8]
	vmovaps xmm2, xmmword ptr [rbp - 48]
	vmovss xmm1, dword ptr [rip + xml_int_aede58]
	vandps xmm0, xmm2, xmm0
	vucomiss xmm1, xmm0
	jb .L40a2b
	mov ebx, 1
	vmovss dword ptr [r15], xmm2
.L40a2b:
	mov eax, ebx
	add rsp, 24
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
	.size xml_parse_float, . - xml_parse_float
.endif

// Returns a model hash from a number or by hashing the name.
.ifndef FROM_C_parse_model_hash
	.section .text.parse_model_hash,"ax",@progbits
	.globl parse_model_hash
	.type parse_model_hash,@function
parse_model_hash:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov rbx, rdi
	lea r14, [rdi - 1]
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L40a60:
	movzx eax, byte ptr [r14 + 1]
	inc r14
	cmp al, 32
	je .L40a60
	add al, -48
	cmp al, 9
	ja .L40adb
	call qword ptr [rip + __error_ptr]
	mov dword ptr [rax], 0
	mov edx, 10
	cmp byte ptr [r14], 48
	jne .L40a9a
	movzx eax, byte ptr [r14 + 1]
	mov ecx, 16
	and al, -33
	cmp al, 88
	cmove edx, ecx
.L40a9a:
	lea rsi, [rbp - 32]
	mov rdi, r14
	call qword ptr [rip + strtoull_ptr]
	mov rcx, qword ptr [rbp - 32]
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L40ab0:
	movzx edx, byte ptr [rcx]
	cmp edx, 32
	jne .L40abd
	inc rcx
	jmp .L40ab0
.L40abd:
	test edx, edx
	jne .L40adb
	mov r14, rax
	call qword ptr [rip + __error_ptr]
	cmp dword ptr [rax], 0
	jne .L40adb
	mov rcx, r14
	mov rax, r14
	shr rcx, 32
	je .L40b2d
.L40adb:
	movzx eax, byte ptr [rbx]
	test al, al
	je .L40b2b
	mov r14, qword ptr [rip + tolower_ptr]
	inc rbx
	xor r15d, r15d
	nop
.L40af0:
	movzx edi, al
	call r14
	movzx eax, al
	add eax, r15d
	mov ecx, eax
	shl ecx, 10
	add ecx, eax
	movzx eax, byte ptr [rbx]
	inc rbx
	mov r15d, ecx
	shr r15d, 6
	xor r15d, ecx
	test al, al
	jne .L40af0
	lea eax, [r15 + 8*r15]
	mov ecx, eax
	shr ecx, 11
	xor ecx, eax
	mov eax, ecx
	shl eax, 15
	add eax, ecx
	jmp .L40b2d
.L40b2b:
	xor eax, eax
.L40b2d:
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
	.size parse_model_hash, . - parse_model_hash
.endif

// Writes the XML declaration and root tag with escaped name and author.
.ifndef FROM_C_write_xml_record_header
	.section .text.write_xml_record_header,"ax",@progbits
	.globl write_xml_record_header
	.type write_xml_record_header,@function
write_xml_record_header:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	movzx eax, byte ptr [rip + spooner_file_kind]
	lea rsi, [rip + data_a35e90]
	lea r14, [rip + xml_output_buffer]
	mov rdi, r14
	lea rax, [rax + 4*rax]
	mov r8, qword ptr [rsi + 8*rax + 8]
	mov rdx, qword ptr [rsi + 8*rax + 24]
	mov rcx, qword ptr [rsi + 8*rax]
	lea rsi, [rip + aXmlVersion10En_1]
	xor eax, eax
	mov qword ptr [rbp - 48], r8
	call qword ptr [rip + sprintf_ptr]
	movsxd rdi, eax
	lea rsi, [rip + aName_1]
	add rdi, r14
	call qword ptr [rip + stpcpy_ptr]
	mov rbx, qword ptr [rip + stpcpy_ptr]
	lea r14, [rip + dest]
	lea r15, [rip + jpt_40EF8]
	lea r12, [rip + aLt]
	lea r13, [rip + aGt]
	jmp .L40ee2
	mov rdi, rax
	lea rsi, [rip + aQuot]
.L40edd:
	call rbx
	inc r14
.L40ee2:
	movzx ecx, byte ptr [r14]
	movzx ecx, cl
	lea edx, [rcx - 34]
	cmp edx, 28
	ja .L40f16
	movsxd rdx, dword ptr [r15 + 4*rdx]
	add rdx, r15
	jmp rdx
	mov rdi, rax
	lea rsi, [rip + aAmp]
	jmp .L40edd
	mov rdi, rax
	mov rsi, r12
	jmp .L40edd
	mov rdi, rax
	mov rsi, r13
	jmp .L40edd
.L40f16:
	test ecx, ecx
	je .L40f2f
	cmp cl, 33
	mov edx, 32
	cmovb ecx, edx
	inc r14
	mov byte ptr [rax], cl
	inc rax
	jmp .L40ee2
.L40f2f:
	lea rsi, [rip + aAuthor]
	mov rdi, rax
	call qword ptr [rip + stpcpy_ptr]
	lea r14, [rip + buf]
	lea r15, [rip + jpt_40F82]
	lea r12, [rip + aLt]
	lea r13, [rip + aGt]
	jmp .L40f6c
	mov rdi, rax
	lea rsi, [rip + aQuot]
.L40f67:
	call rbx
	inc r14
.L40f6c:
	movzx ecx, byte ptr [r14]
	movzx ecx, cl
	lea edx, [rcx - 34]
	cmp edx, 28
	ja .L40fa0
	movsxd rdx, dword ptr [r15 + 4*rdx]
	add rdx, r15
	jmp rdx
	mov rdi, rax
	lea rsi, [rip + aAmp]
	jmp .L40f67
	mov rdi, rax
	mov rsi, r12
	jmp .L40f67
	mov rdi, rax
	mov rsi, r13
	jmp .L40f67
.L40fa0:
	test ecx, ecx
	je .L40fb9
	cmp cl, 33
	mov edx, 32
	cmovb ecx, edx
	inc r14
	mov byte ptr [rax], cl
	inc rax
	jmp .L40f6c
.L40fb9:
	lea rsi, [rip + text_a9ed2a]
	mov rdi, rax
	call qword ptr [rip + stpcpy_ptr]
	cmp byte ptr [rip + spooner_file_kind], 3
	mov r14, rax
	je .L4104c
	mov rdx, qword ptr [rip + spooner_owner_id]
	lea rsi, [rip + aModel0x016llx]
	mov rdi, r14
	xor eax, eax
	call qword ptr [rip + sprintf_ptr]
	cdqe
	add r14, rax
	movzx eax, byte ptr [rip + spooner_file_kind]
	cmp al, 1
	jne .L41026
	mov edx, dword ptr [rip + spooner_header_block]
	test edx, edx
	je .L4104c
	lea rsi, [rip + aBase0x08x]
	mov rdi, r14
	xor eax, eax
	call qword ptr [rip + sprintf_ptr]
	cdqe
	add r14, rax
	movzx eax, byte ptr [rip + spooner_file_kind]
.L41026:
	cmp al, 2
	jne .L4104c
	movzx edx, byte ptr [rip + spooner_save_flag]
	test edx, edx
	je .L4104c
	lea rsi, [rip + aNeonU]
	mov rdi, r14
	xor eax, eax
	call qword ptr [rip + sprintf_ptr]
	cdqe
	add r14, rax
.L4104c:
	lea rsi, [rip + xml_text_aa3326]
	mov rdi, r14
	call qword ptr [rip + stpcpy_ptr]
	cmp word ptr [rip + spooner_entry_count], 0
	mov r14, rax
	je .L41125
	mov r15, qword ptr [rip + sprintf_ptr]
	lea rbx, [rip + spooner_entry_ids]
	lea r13, [rip + aModelHash0x016]
	xor r12d, r12d
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L41090:
	movzx ecx, byte ptr [rip + spooner_file_kind]
	lea rax, [8*r12]
	cmp ecx, 2
	je .L410d0
	cmp ecx, 1
	jne .L410f0
	mov edx, dword ptr [rax + rbx]
	mov ecx, dword ptr [rbx + 8*r12 + 4]
	mov rdi, r14
	lea rsi, [rip + aItemHash0x08xV]
	xor eax, eax
	call r15
	jmp .L410ff
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L410d0:
	mov edx, dword ptr [rax + rbx]
	mov rdi, r14
	lea rsi, [rip + aPartHash0x08x]
	xor eax, eax
	call r15
	jmp .L410ff
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L410f0:
	mov rdx, qword ptr [rax + rbx]
	mov rdi, r14
	mov rsi, r13
	xor eax, eax
	call r15
.L410ff:
	movzx ecx, word ptr [rip + spooner_entry_count]
	cdqe
	add r14, rax
	lea rax, [r12 + 1]
	cmp rax, rcx
	jae .L41125
	cmp r12, 255
	mov r12, rax
	jb .L41090
.L41125:
	mov rdx, qword ptr [rbp - 48]
	lea rsi, [rip + aS_2]
	mov rdi, r14
	xor eax, eax
	call qword ptr [rip + sprintf_ptr]
	add eax, r14d
	lea rcx, [rip + xml_output_buffer]
	sub eax, ecx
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
	.size write_xml_record_header, . - write_xml_record_header
.endif

// Finds the place of the name value in a file's root element.
.ifndef FROM_C_find_xml_name_attribute
	.section .text.find_xml_name_attribute,"ax",@progbits
	.globl find_xml_name_attribute
	.type find_xml_name_attribute,@function
find_xml_name_attribute:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 344
	mov eax, esi
	mov rbx, rcx
	lea rcx, [rip + data_a35e90]
	mov r15, rdi
	mov r14, rdx
	lea rax, [rax + 4*rax]
	mov rdi, qword ptr [rcx + 8*rax + 8]
	mov qword ptr [rbp - 104], rdi
	call qword ptr [rip + strlen_ptr]
	mov dword ptr [rbp - 44], 0
	test r15, r15
	je .L42138
	mov qword ptr [rbp - 64], r14
	mov r14, rax
	mov r13, rax
	xor r12d, r12d
	lea r11, [rip + xml_read_buffer]
	mov qword ptr [rbp - 72], rbx
	mov qword ptr [rbp - 96], r15
	inc r14
	jmp .L41ffc
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L41ff0:
	inc r12
	cmp r12, r15
	jae .L42138
.L41ffc:
	mov rax, r15
	sub rax, r12
	cmp rax, 4
	jae .L42010
	cmp rax, 2
	jae .L4201e
	jmp .L42027
.L42010:
	cmp dword ptr [r12 + r11], 757932348
	je .L420da
.L4201e:
	cmp word ptr [r12 + r11], 16188
	je .L42090
.L42027:
	cmp byte ptr [r12 + r11], 60
	jne .L41ff0
	cmp rax, r14
	jbe .L41ff0
	mov rsi, qword ptr [rbp - 104]
	lea rbx, [r11 + r12]
	mov rdx, r13
	mov r15, r11
	inc rbx
	mov rdi, rbx
	call qword ptr [rip + memcmp_ptr]
	mov r11, r15
	mov r15, qword ptr [rbp - 96]
	test eax, eax
	jne .L41ff0
	movzx eax, byte ptr [rbx + r13]
	test rax, rax
	je .L41ff0
	cmp al, 63
	ja .L41ff0
	mov ecx, 1
	movabs rdx, 4611826760210720257
	shlx rax, rcx, rax
	and rax, rdx
	je .L41ff0
	jmp .L4214c
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L42090:
	lea rcx, [r12 + 2]
	xor eax, eax
	cmp rcx, r15
	jae .L4213a
	mov rcx, -4
	lea rdx, [r15 - 2]
	lea rsi, [r12 + r11 + 2]
	sub rcx, r12
	sub rdx, r12
	jmp .L420cb
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L420c0:
	dec rcx
	inc rsi
	dec rdx
	je .L4213a
.L420cb:
	cmp rdx, 2
	jb .L420c0
	cmp word ptr [rsi], 15935
	jne .L420c0
	jmp .L42129
.L420da:
	lea rcx, [r12 + 4]
	xor eax, eax
	cmp rcx, r15
	jae .L4213a
	mov rcx, -7
	lea rdx, [r15 - 4]
	lea rsi, [r12 + r11 + 4]
	sub rcx, r12
	sub rdx, r12
	jmp .L4210b
	.byte 0x66,0x90
.L42100:
	dec rcx
	inc rsi
	dec rdx
	je .L4213a
.L4210b:
	cmp rdx, 3
	jb .L42100
	movzx edi, word ptr [rsi]
	movzx r8d, byte ptr [rsi + 2]
	xor edi, 11565
	xor r8d, 62
	or r8w, di
	jne .L42100
.L42129:
	neg rcx
	mov r12, rcx
	cmp r12, r15
	jb .L41ffc
.L42138:
	xor eax, eax
.L4213a:
	add rsp, 344
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L4214c:
	add r14, r12
	lea rbx, [rbp - 44]
	lea rdx, [rbp - 56]
	lea rcx, [rbp - 88]
	lea r8, [rbp - 80]
	lea r9, [rbp - 368]
	mov rsi, r15
	mov qword ptr [rbp - 56], r14
	lea r14, [rip + xml_read_buffer]
	mov qword ptr [rsp], rbx
	mov rdi, r14
	call xml_next_attribute
	test eax, eax
	jle .L42253
	lea r13, [rbp - 80]
	lea r12, [rbp - 368]
	jmp .L421ba
.L42195:
	mov rdi, r14
	mov rsi, r15
	lea rdx, [rbp - 56]
	lea rcx, [rbp - 88]
	mov r8, r13
	mov r9, r12
	mov qword ptr [rsp], rbx
	call xml_next_attribute
	test eax, eax
	jle .L42253
.L421ba:
	cmp qword ptr [rbp - 80], 4
	jne .L42195
	mov rcx, qword ptr [rbp - 88]
	cmp dword ptr [rcx + r14], 1701667182
	jne .L42195
	lea rdx, [rcx + 4]
	xor eax, eax
	cmp rdx, r15
	jae .L4213a
	mov edx, 4
	add rcx, 5
	sub rdx, r15
	jmp .L421fe
.L421ec:
	lea rsi, [rdx + rcx + 1]
	inc rcx
	cmp rsi, 5
	je .L4213a
.L421fe:
	movzx esi, byte ptr [rcx + r14 - 1]
	cmp esi, 32
	je .L421ec
	cmp esi, 9
	je .L421ec
	cmp sil, 61
	setne dl
	cmp rcx, r15
	setae sil
	or sil, dl
	jne .L4213a
	lea rdx, [rip + jpt_42244]
.L4222c:
	movzx esi, byte ptr [rcx + r14]
	lea edi, [rsi - 9]
	cmp edi, 30
	ja .L4213a
	movsxd rdi, dword ptr [rdx + 4*rdi]
	add rdi, rdx
	jmp rdi
	inc rcx
	cmp rcx, r15
	jb .L4222c
	jmp .L4213a
.L42253:
	or eax, dword ptr [rbp - 44]
	mov rcx, qword ptr [rbp - 72]
	mov rdx, qword ptr [rbp - 64]
	jne .L42138
	mov rax, qword ptr [rbp - 56]
	dec rax
	mov qword ptr [rcx], rax
	mov qword ptr [rdx], rax
	mov eax, 2
	jmp .L4213a
	mov rdx, qword ptr [rbp - 56]
	test rdx, rdx
	je .L4213a
	cmp byte ptr [rdx + r14 - 1], sil
	jne .L4213a
	mov rax, qword ptr [rbp - 64]
	mov qword ptr [rax], rcx
	mov rax, qword ptr [rbp - 72]
	mov qword ptr [rax], rdx
	mov eax, 1
	jmp .L4213a
	int3
	int3
	int3
	int3
	int3
	.size find_xml_name_attribute, . - find_xml_name_attribute
.endif

// Cleans a UTF-8 name into a short fixed size field.
.ifndef FROM_C_sanitize_display_name_a64e0
	.section .text.sanitize_display_name_a64e0,"ax",@progbits
	.globl sanitize_display_name_a64e0
	.type sanitize_display_name_a64e0,@function
sanitize_display_name_a64e0:
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [rdi], ymm0
	movzx ecx, byte ptr [rsi]
	test cl, cl
	je .La66c6
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	xor r15d, r15d
	mov r13d, 32
	xor eax, eax
	jmp .La6526
	.byte 0x66,0x90
.La6510:
	mov byte ptr [rdi + rax], r8b
.La6514:
	movzx ecx, byte ptr [rsi + rbx]
	add rsi, rbx
	mov rax, r12
	test cl, cl
	je .La66b8
.La6526:
	movzx edx, cl
	test dl, dl
	js .La6560
	cmp rax, 31
	jae .La66b8
	lea r12, [rax + 1]
	mov ebx, 1
.La6540:
	mov r8b, 32
	cmp edx, 127
	je .La6510
	cmp cl, 33
	cmovb edx, r13d
	mov r8d, edx
	jmp .La6510
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.La6560:
	lea r9d, [rcx + 62]
	mov r8d, 1
	cmp r9b, 30
	jb .La6595
	mov r9d, ecx
	mov r8d, 2
	and r9b, -16
	cmp r9b, -32
	je .La6595
	lea r8d, [rcx + 16]
	cmp r8b, 5
	mov r8d, 4
	sbb r8d, 0
.La6595:
	mov r9d, 63
	shrx r9d, r9d, r8d
	and r9d, edx
	cmp r8d, 4
	jne .La65d0
	mov r11b, 1
	xor r8d, r8d
.La65af:
	test r11b, r11b
	je .La6623
	mov ebx, r8d
.La65b7:
	lea r12, [rax + 1]
	cmp r12, 31
	ja .La66b8
	inc ebx
	mov byte ptr [rdi + rax], 63
	jmp .La6514
.La65d0:
	mov r10d, 1
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.La65e0:
	mov r11d, r10d
	movzx ebx, byte ptr [rsi + r11]
	test ebx, ebx
	je .La66b8
	mov r11d, ebx
	mov r14d, r9d
	and ebx, 63
	shl r14d, 6
	and r11d, -64
	or ebx, r14d
	cmp r11d, 128
	setne r11b
	cmovne r8d, r15d
	cmove r9d, ebx
	jne .La65af
	inc r10d
	cmp r10d, r8d
	jbe .La65e0
	jmp .La65af
.La6623:
	cmp r8d, 3
	je .La665c
	cmp r8d, 2
	jne .La6675
	cmp r9d, 2048
	mov ebx, 2
	setb r10b
	and r9d, 4294965248
	cmp r9d, 55296
	sete r9b
	or r9b, r10b
	jne .La65b7
	jmp .La6675
.La665c:
	add r9d, 4293853184
	mov ebx, 3
	cmp r9d, 4293918720
	jb .La65b7
.La6675:
	mov ebx, r8d
	lea r12, [rax + rbx + 1]
	cmp r12, 32
	jae .La66b8
	inc rbx
	test r8d, r8d
	je .La6540
	add rax, rdi
	mov r13, rdi
	mov rdx, rbx
	mov r14, rsi
	mov rdi, rax
	vzeroupper
	call qword ptr [rip + memcpy_ptr]
	mov rdi, r13
	mov rsi, r14
	mov r13d, 32
	jmp .La6514
.La66b8:
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
.La66c6:
	vzeroupper
	ret
	int3
	int3
	int3
	int3
	int3
	int3
	.size sanitize_display_name_a64e0, . - sanitize_display_name_a64e0
.endif

// Copies an XML attribute value while decoding entities.
.ifndef FROM_C_xml_decode_entities_a73c0
	.section .text.xml_decode_entities_a73c0,"ax",@progbits
	.globl xml_decode_entities_a73c0
	.type xml_decode_entities_a73c0,@function
xml_decode_entities_a73c0:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 56
	mov rbx, rdx
	test rsi, rsi
	je .La76e3
	lea rax, [rdi + rsi]
	lea r10, [rbp - 47]
	xor r12d, r12d
	mov r13d, 32
	xor r15d, r15d
	mov qword ptr [rbp - 56], rdi
	mov qword ptr [rbp - 72], rsi
	mov qword ptr [rbp - 80], rax
	nop dword ptr [rax]
.La7400:
	movzx edx, byte ptr [rdi + r15]
	mov ecx, 1
	mov byte ptr [rbp - 47], 0
	cmp dl, 38
	jne .La7559
	mov rdx, r15
	lea r11, [rdi + r15]
	not rdx
	add rdx, rsi
	cmp rdx, 4
	jae .La7440
	cmp rdx, 3
	je .La744e
	jmp .La74f0
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.La7440:
	cmp dword ptr [r11 + 1], 997223777
	je .La753f
.La744e:
	movzx r9d, word ptr [r11 + 1]
	movzx r8d, byte ptr [r11 + 3]
	mov eax, 3
	mov r14d, 4
	xor r9d, 29804
	xor r8d, 59
	or r8w, r9w
	je .La7536
	movzx r9d, word ptr [r11 + 1]
	movzx r8d, byte ptr [r11 + 3]
	xor r9d, 29799
	xor r8d, 59
	or r8w, r9w
	lea r8, [rip + aGt_0]
	je .La7551
	cmp rdx, 5
	jb .La74f0
	movzx r8d, byte ptr [r11 + 5]
	mov edx, dword ptr [r11 + 1]
	mov eax, 1953461617
	mov r14d, 6
	xor edx, eax
	xor r8d, 59
	mov eax, 5
	or r8d, edx
	je .La7646
	movzx r9d, byte ptr [r11 + 5]
	mov edx, dword ptr [r11 + 1]
	mov r8d, 1936683105
	xor edx, r8d
	xor r9d, 59
	lea r8, [rip + aApos]
	or r9d, edx
	je .La7551
	.byte 0x66,0x90
.La74f0:
	lea rax, [r15 + 1]
	mov dl, 38
	cmp rax, rsi
	jae .La7559
	cmp byte ptr [rdi + rax], 35
	jne .La7559
	lea rax, [r15 + 2]
	mov qword ptr [rbp - 64], r11
	cmp rax, rsi
	jae .La75c6
	movzx eax, byte ptr [rdi + rax]
	xor ecx, ecx
	mov edx, 10
	and al, -33
	cmp al, 88
	mov eax, 16
	sete cl
	cmove edx, eax
	lea r14, [r11 + rcx + 2]
	jmp .La75cf
.La7536:
	lea r8, [rip + aLt_0]
	jmp .La7551
.La753f:
	mov eax, 4
	mov r14d, 5
	lea r8, [rip + aAmp_0]
.La7551:
	movzx edx, byte ptr [r8 + rax]
	mov rcx, r14
.La7559:
	test dl, dl
	setne al
	cmp r12, 255
	setb r8b
	and r8b, al
	cmp r8b, 1
	jne .La75a8
	mov rax, r10
	mov r8, r12
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.La7580:
	movzx edx, dl
	lea r12, [r8 + 1]
	cmp dl, 33
	cmovb edx, r13d
	mov byte ptr [rbx + r8], dl
	movzx edx, byte ptr [rax]
	test dl, dl
	je .La75a8
	inc rax
	cmp r8, 254
	mov r8, r12
	jb .La7580
.La75a8:
	add r15, rcx
	cmp r15, rsi
	jae .La76e6
	cmp r12, 255
	jl .La7400
	jmp .La76e6
.La75c6:
	lea r14, [r11 + 2]
	mov edx, 10
.La75cf:
	mov rdi, r14
	lea rsi, [rbp - 88]
	call qword ptr [rip + strtoul_ptr]
	mov r9, qword ptr [rbp - 88]
	mov dl, 38
	cmp r9, r14
	seta cl
	cmp r9, qword ptr [rbp - 80]
	setb dil
	and dil, cl
	mov ecx, 1
	cmp dil, 1
	jne .La7635
	cmp byte ptr [r9], 59
	mov rsi, qword ptr [rbp - 72]
	lea r10, [rbp - 47]
	jne .La7652
	lea rdi, [rax - 1]
	cmp rdi, 1114110
	mov rdi, qword ptr [rbp - 56]
	ja .La7559
	cmp rax, 127
	ja .La765b
	mov r8, qword ptr [rbp - 64]
	mov edx, eax
	mov rax, r10
	jmp .La76d2
.La7635:
	mov rdi, qword ptr [rbp - 56]
	mov rsi, qword ptr [rbp - 72]
	lea r10, [rbp - 47]
	jmp .La7559
.La7646:
	lea r8, [rip + aQuot_0]
	jmp .La7551
.La7652:
	mov rdi, qword ptr [rbp - 56]
	jmp .La7559
.La765b:
	mov r8, qword ptr [rbp - 64]
	mov edx, eax
	cmp rax, 2047
	ja .La767c
	and al, 63
	shr edx, 6
	or al, -128
	or dl, -64
	mov byte ptr [rbp - 47], al
	lea rax, [rbp - 46]
	jmp .La76d2
.La767c:
	cmp rax, 65535
	ja .La76a5
	mov ecx, eax
	and al, 63
	shr edx, 12
	shr ecx, 6
	or al, -128
	or dl, -32
	and cl, 63
	or cl, -128
	mov byte ptr [rbp - 47], cl
	mov byte ptr [rbp - 46], al
	lea rax, [rbp - 45]
	jmp .La76d2
.La76a5:
	mov ecx, eax
	shr edx, 18
	shr ecx, 12
	or dl, -16
	and cl, 63
	or cl, -128
	mov byte ptr [rbp - 47], cl
	mov ecx, eax
	and al, 63
	shr ecx, 6
	or al, -128
	and cl, 63
	or cl, -128
	mov byte ptr [rbp - 46], cl
	mov byte ptr [rbp - 45], al
	lea rax, [rbp - 44]
.La76d2:
	sub r9, r8
	mov byte ptr [rax], 0
	inc r9
	mov rcx, r9
	jmp .La7559
.La76e3:
	xor r12d, r12d
.La76e6:
	mov byte ptr [rbx + r12], 0
	add rsp, 56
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
	.size xml_decode_entities_a73c0, . - xml_decode_entities_a73c0
.endif

// Appends text with XML special characters escaped.
.ifndef FROM_C_xml_escape_text_a77e0
	.section .text.xml_escape_text_a77e0,"ax",@progbits
	.globl xml_escape_text_a77e0
	.type xml_escape_text_a77e0,@function
xml_escape_text_a77e0:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov r15, qword ptr [rip + stpcpy_ptr]
	mov rbx, rsi
	mov rax, rdi
	lea r14, [rip + jpt_A7837]
	lea r12, [rip + aLt]
	lea r13, [rip + aGt]
	jmp .La7822
	mov rdi, rax
	lea rsi, [rip + aQuot]
.La781c:
	call r15
	inc rbx
.La7822:
	movzx ecx, byte ptr [rbx]
	movzx ecx, cl
	lea edx, [rcx - 34]
	cmp edx, 28
	ja .La7855
	movsxd rdx, dword ptr [r14 + 4*rdx]
	add rdx, r14
	jmp rdx
	mov rdi, rax
	lea rsi, [rip + aAmp]
	jmp .La781c
	mov rdi, rax
	mov rsi, r12
	jmp .La781c
	mov rdi, rax
	mov rsi, r13
	jmp .La781c
.La7855:
	test ecx, ecx
	je .La786e
	cmp cl, 33
	mov edx, 32
	cmovb ecx, edx
	inc rbx
	mov byte ptr [rax], cl
	inc rax
	jmp .La7822
.La786e:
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
	.size xml_escape_text_a77e0, . - xml_escape_text_a77e0
.endif

// Reads the next attribute or the end of a tag.
.ifndef FROM_C_xml_next_attribute_ad110
	.section .text.xml_next_attribute_ad110,"ax",@progbits
	.globl xml_next_attribute_ad110
	.type xml_next_attribute_ad110,@function
xml_next_attribute_ad110:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	mov r12, qword ptr [rdx]
	mov eax, 4294967295
	cmp r12, rsi
	jae .Lad2ca
	mov r14, rsi
	mov rsi, qword ptr [rbp + 16]
	mov rbx, rdi
	mov r10d, 1
	movabs r11, 4294977025
	.byte 0x0f,0x1f,0x40,0x00
.Lad150:
	movzx edi, byte ptr [rbx + r12]
	test rdi, rdi
	je .Lad177
	cmp dil, 63
	ja .Lad177
	shlx r15, r10, rdi
	and r15, r11
	je .Lad177
	inc r12
	cmp r14, r12
	jne .Lad150
	jmp .Lad2ca
.Lad177:
	mov r10, r14
	sub r10, r12
	cmp r10, 2
	jb .Lad190
	cmp word ptr [rbx + r12], 15919
	je .Lad2a9
.Lad190:
	cmp edi, 62
	jne .Lad1a8
	inc r12
	xor eax, eax
	mov qword ptr [rdx], r12
	mov dword ptr [rsi], 0
	jmp .Lad2ca
.Lad1a8:
	mov qword ptr [rcx], r12
	mov rcx, r14
	mov r13, r12
	sub rcx, r12
	jbe .Lad219
	mov r13, r12
	mov qword ptr [rbp - 72], rcx
	mov qword ptr [rbp - 48], r8
	mov qword ptr [rbp - 64], r9
	mov qword ptr [rbp - 56], rdx
	jmp .Lad1dc
	.byte 0x0f,0x1f,0x44,0x00,0x00
.Lad1d0:
	inc r13
	cmp r13, r14
	jae .Lad2ba
.Lad1dc:
	movzx r15d, byte ptr [rbx + r13]
	mov edi, r15d
	call qword ptr [rip + isalnum_ptr]
	test eax, eax
	jne .Lad1d0
	add r15d, -45
	cmp r15d, 50
	ja .Lad208
	movabs rax, 1125899906850817
	bt rax, r15
	jb .Lad1d0
.Lad208:
	mov rdx, qword ptr [rbp - 56]
	mov r9, qword ptr [rbp - 64]
	mov r8, qword ptr [rbp - 48]
	mov eax, 4294967295
.Lad219:
	mov rcx, r13
	sub rcx, r12
	mov qword ptr [r8], rcx
	cmp r13, r14
	jae .Lad2ca
	mov rcx, r14
	lea r15, [r13 + 1]
	neg rcx
	jmp .Lad24e
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lad240:
	lea rsi, [rcx + r15 + 1]
	inc r15
	cmp rsi, 1
	je .Lad2ca
.Lad24e:
	movzx esi, byte ptr [rbx + r15 - 1]
	cmp esi, 32
	je .Lad240
	cmp esi, 9
	je .Lad240
	cmp r13, r12
	je .Lad2ca
	cmp sil, 61
	setne cl
	cmp r15, r14
	setae sil
	or sil, cl
	jne .Lad2ca
	add r15, 2
	lea rsi, [rip + jpt_AD296]
.Lad281:
	movzx ecx, byte ptr [rbx + r15 - 2]
	lea edi, [rcx - 9]
	cmp edi, 30
	ja .Lad2ca
	movsxd rdi, dword ptr [rsi + 4*rdi]
	add rdi, rsi
	jmp rdi
	lea rcx, [r15 + 1]
	dec r15
	cmp r15, r14
	mov r15, rcx
	jb .Lad281
	jmp .Lad2ca
.Lad2a9:
	add r12, 2
	xor eax, eax
	mov qword ptr [rdx], r12
	mov dword ptr [rsi], 1
	jmp .Lad2ca
.Lad2ba:
	mov rax, qword ptr [rbp - 48]
	mov rcx, qword ptr [rbp - 72]
	mov qword ptr [rax], rcx
	mov eax, 4294967295
.Lad2ca:
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	lea rsi, [r15 - 1]
	cmp rsi, r14
	jae .Lad2ca
	mov r12d, 2
.Lad2e8:
	lea rsi, [rbx + r12]
	cmp byte ptr [r15 + rsi - 3], cl
	je .Lad302
	lea rsi, [r15 + r12 - 2]
	inc r12
	cmp rsi, r14
	jb .Lad2e8
	jmp .Lad2ca
.Lad302:
	lea rdi, [rbx + r15 - 1]
	mov rbx, rdx
	lea rsi, [r12 - 2]
	mov rdx, r9
	call xml_decode_entities_a73c0
	lea rax, [r15 + r12 - 2]
	mov qword ptr [rbx], rax
	mov eax, 1
	jmp .Lad2ca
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
	.size xml_next_attribute_ad110, . - xml_next_attribute_ad110
.endif

// Parses a decimal or hex number with an upper limit.
.ifndef FROM_C_xml_parse_unsigned_ad330
	.section .text.xml_parse_unsigned_ad330,"ax",@progbits
	.globl xml_parse_unsigned_ad330
	.type xml_parse_unsigned_ad330,@function
xml_parse_unsigned_ad330:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 16
	dec rdi
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lad350:
	movzx eax, byte ptr [rdi + 1]
	inc rdi
	cmp al, 32
	je .Lad350
	add al, -48
	xor ebx, ebx
	cmp al, 9
	ja .Lad3d9
	mov r12, rdx
	mov r15, rsi
	mov r14, rdi
	call qword ptr [rip + __error_ptr]
	mov dword ptr [rax], 0
	mov rdi, r14
	mov edx, 10
	cmp byte ptr [r14], 48
	jne .Lad396
	movzx eax, byte ptr [rdi + 1]
	mov ecx, 16
	and al, -33
	cmp al, 88
	cmove edx, ecx
.Lad396:
	lea rsi, [rbp - 40]
	call qword ptr [rip + strtoull_ptr]
	mov r14, rax
	mov rax, qword ptr [rbp - 40]
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lad3b0:
	movzx ecx, byte ptr [rax]
	cmp ecx, 32
	jne .Lad3bd
	inc rax
	jmp .Lad3b0
.Lad3bd:
	test ecx, ecx
	jne .Lad3d9
	call qword ptr [rip + __error_ptr]
	cmp dword ptr [rax], 0
	jne .Lad3d9
	cmp r14, r12
	ja .Lad3d9
	mov ebx, 1
	mov qword ptr [r15], r14
.Lad3d9:
	mov eax, ebx
	add rsp, 16
	pop rbx
	pop r12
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
	.size xml_parse_unsigned_ad330, . - xml_parse_unsigned_ad330
.endif

// Copies a name into 24 bytes, replacing odd characters.
.ifndef FROM_C_copy_safe_short_name_ad3f0
	.section .text.copy_safe_short_name_ad3f0,"ax",@progbits
	.globl copy_safe_short_name_ad3f0
	.type copy_safe_short_name_ad3f0,@function
copy_safe_short_name_ad3f0:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov r15, qword ptr [rip + isalnum_ptr]
	mov r14, rsi
	mov rbx, rdi
	xor r13d, r13d
	jmp .Lad41d
.Lad410:
	mov byte ptr [rbx + r13], r12b
	inc r13
	cmp r13, 23
	je .Lad451
.Lad41d:
	movsx r12d, byte ptr [r14 + r13]
	test r12d, r12d
	je .Lad457
	movzx edi, r12b
	call r15
	test eax, eax
	jne .Lad410
	mov edx, 4
	lea rdi, [rip + text_a83891]
	mov esi, r12d
	call qword ptr [rip + memchr_ptr]
	test rax, rax
	jne .Lad410
	mov r12b, 95
	jmp .Lad410
.Lad451:
	mov r13d, 23
.Lad457:
	mov ecx, 24
	mov eax, r13d
	xor esi, esi
	add rbx, rax
	sub ecx, r13d
	movsxd rdx, ecx
	mov rdi, rbx
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp qword ptr [rip + memset_ptr]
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
	.size copy_safe_short_name_ad3f0, . - copy_safe_short_name_ad3f0
.endif

// Reads true or false text and sets or clears a flag bit.
.ifndef FROM_C_xml_parse_flag_ad490
	.section .text.xml_parse_flag_ad490,"ax",@progbits
	.globl xml_parse_flag_ad490
	.type xml_parse_flag_ad490,@function
xml_parse_flag_ad490:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov r14, rsi
	lea rsi, [rip + aTrue]
	mov r15d, ecx
	mov ebx, edx
	mov r12, rdi
	.byte 0x67,0xe8,0x4a,0x65,0xfc,0xff
	test eax, eax
	je .Lad4cc
	cmp byte ptr [r12], 49
	jne .Lad4d0
	cmp byte ptr [r12 + 1], 0
	sete al
	jmp .Lad4d2
.Lad4cc:
	mov al, 1
	jmp .Lad4d2
.Lad4d0:
	xor eax, eax
.Lad4d2:
	lea rsi, [rip + aFalse]
	mov rdi, r12
	movzx r13d, al
	.byte 0x67,0xe8,0x1a,0x65,0xfc,0xff
	test eax, eax
	je .Lad50a
	xor eax, eax
	cmp byte ptr [r12], 48
	mov ecx, 0
	jne .Lad501
	cmp byte ptr [r12 + 1], 0
	sete cl
.Lad501:
	test r13d, r13d
	jne .Lad50a
	test cl, cl
	je .Lad521
.Lad50a:
	cmp r15d, r13d
	jne .Lad516
	not bl
	and bl, byte ptr [r14]
	jmp .Lad519
.Lad516:
	or bl, byte ptr [r14]
.Lad519:
	mov eax, 1
	mov byte ptr [r14], bl
.Lad521:
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size xml_parse_flag_ad490, . - xml_parse_flag_ad490
.endif

// Parses a finite floating point number.
.ifndef FROM_C_xml_parse_float_ad530
	.section .text.xml_parse_float_ad530,"ax",@progbits
	.globl xml_parse_float_ad530
	.type xml_parse_float_ad530,@function
xml_parse_float_ad530:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 24
	xor ebx, ebx
	cmp byte ptr [rdi], 0
	je .Lad5eb
	mov r15, rsi
	mov esi, 120
	mov r14, rdi
	call qword ptr [rip + strchr_ptr]
	test rax, rax
	jne .Lad5eb
	mov rdi, r14
	mov esi, 88
	call qword ptr [rip + strchr_ptr]
	test rax, rax
	jne .Lad5eb
	call qword ptr [rip + __error_ptr]
	lea rsi, [rbp - 32]
	mov rdi, r14
	mov dword ptr [rax], 0
	call qword ptr [rip + strtof_ptr]
	mov rax, qword ptr [rbp - 32]
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lad5a0:
	movzx ecx, byte ptr [rax]
	cmp ecx, 32
	jne .Lad5ad
	inc rax
	jmp .Lad5a0
.Lad5ad:
	test ecx, ecx
	jne .Lad5eb
	vmovaps xmmword ptr [rbp - 48], xmm0
	call qword ptr [rip + __error_ptr]
	cmp dword ptr [rax], 0
	jne .Lad5eb
	vbroadcastss xmm0, dword ptr [rip + int_aee1b8]
	vmovaps xmm2, xmmword ptr [rbp - 48]
	vmovss xmm1, dword ptr [rip + xml_int_aede58]
	vandps xmm0, xmm2, xmm0
	vucomiss xmm1, xmm0
	jb .Lad5eb
	mov ebx, 1
	vmovss dword ptr [r15], xmm2
.Lad5eb:
	mov eax, ebx
	add rsp, 24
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
	.size xml_parse_float_ad530, . - xml_parse_float_ad530
.endif

// Returns a model hash from a number or by hashing the name.
.ifndef FROM_C_parse_model_hash_ad600
	.section .text.parse_model_hash_ad600,"ax",@progbits
	.globl parse_model_hash_ad600
	.type parse_model_hash_ad600,@function
parse_model_hash_ad600:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov rbx, rdi
	lea r14, [rdi - 1]
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lad620:
	movzx eax, byte ptr [r14 + 1]
	inc r14
	cmp al, 32
	je .Lad620
	add al, -48
	cmp al, 9
	ja .Lad69b
	call qword ptr [rip + __error_ptr]
	mov dword ptr [rax], 0
	mov edx, 10
	cmp byte ptr [r14], 48
	jne .Lad65a
	movzx eax, byte ptr [r14 + 1]
	mov ecx, 16
	and al, -33
	cmp al, 88
	cmove edx, ecx
.Lad65a:
	lea rsi, [rbp - 32]
	mov rdi, r14
	call qword ptr [rip + strtoull_ptr]
	mov rcx, qword ptr [rbp - 32]
	.byte 0x0f,0x1f,0x44,0x00,0x00
.Lad670:
	movzx edx, byte ptr [rcx]
	cmp edx, 32
	jne .Lad67d
	inc rcx
	jmp .Lad670
.Lad67d:
	test edx, edx
	jne .Lad69b
	mov r14, rax
	call qword ptr [rip + __error_ptr]
	cmp dword ptr [rax], 0
	jne .Lad69b
	mov rcx, r14
	mov rax, r14
	shr rcx, 32
	je .Lad6ed
.Lad69b:
	movzx eax, byte ptr [rbx]
	test al, al
	je .Lad6eb
	mov r14, qword ptr [rip + tolower_ptr]
	inc rbx
	xor r15d, r15d
	nop
.Lad6b0:
	movzx edi, al
	call r14
	movzx eax, al
	add eax, r15d
	mov ecx, eax
	shl ecx, 10
	add ecx, eax
	movzx eax, byte ptr [rbx]
	inc rbx
	mov r15d, ecx
	shr r15d, 6
	xor r15d, ecx
	test al, al
	jne .Lad6b0
	lea eax, [r15 + 8*r15]
	mov ecx, eax
	shr ecx, 11
	xor ecx, eax
	mov eax, ecx
	shl eax, 15
	add eax, ecx
	jmp .Lad6ed
.Lad6eb:
	xor eax, eax
.Lad6ed:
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
	.size parse_model_hash_ad600, . - parse_model_hash_ad600
.endif

// Builds the XML text of an outfit or item record with name, author and entries.
.ifndef FROM_C_build_simple_record_xml
	.section .text.build_simple_record_xml,"ax",@progbits
	.globl build_simple_record_xml
	.type build_simple_record_xml,@function
build_simple_record_xml:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	movzx eax, byte ptr [rip + spooner_file_kind_v1003]
	lea rsi, [rip + data_a39360]
	lea r14, [rip + xml_output_buffer_v1003]
	mov rdi, r14
	lea rax, [rax + 4*rax]
	mov r8, qword ptr [rsi + 8*rax + 8]
	mov rdx, qword ptr [rsi + 8*rax + 24]
	mov rcx, qword ptr [rsi + 8*rax]
	lea rsi, [rip + aXmlVersion10En_1]
	xor eax, eax
	mov qword ptr [rbp - 48], r8
	call qword ptr [rip + sprintf_ptr]
	movsxd rdi, eax
	lea rsi, [rip + aName_1]
	add rdi, r14
	call qword ptr [rip + stpcpy_ptr]
	mov rbx, qword ptr [rip + stpcpy_ptr]
	lea r14, [rip + block_463cf10]
	lea r15, [rip + jpt_ADAB8]
	lea r12, [rip + aLt]
	lea r13, [rip + aGt]
	jmp .Ladaa2
	mov rdi, rax
	lea rsi, [rip + aQuot]
.Lada9d:
	call rbx
	inc r14
.Ladaa2:
	movzx ecx, byte ptr [r14]
	movzx ecx, cl
	lea edx, [rcx - 34]
	cmp edx, 28
	ja .Ladad6
	movsxd rdx, dword ptr [r15 + 4*rdx]
	add rdx, r15
	jmp rdx
	mov rdi, rax
	lea rsi, [rip + aAmp]
	jmp .Lada9d
	mov rdi, rax
	mov rsi, r12
	jmp .Lada9d
	mov rdi, rax
	mov rsi, r13
	jmp .Lada9d
.Ladad6:
	test ecx, ecx
	je .Ladaef
	cmp cl, 33
	mov edx, 32
	cmovb ecx, edx
	inc r14
	mov byte ptr [rax], cl
	inc rax
	jmp .Ladaa2
.Ladaef:
	lea rsi, [rip + aAuthor]
	mov rdi, rax
	call qword ptr [rip + stpcpy_ptr]
	lea r14, [rip + block_463cf30]
	lea r15, [rip + jpt_ADB42]
	lea r12, [rip + aLt]
	lea r13, [rip + aGt]
	jmp .Ladb2c
	mov rdi, rax
	lea rsi, [rip + aQuot]
.Ladb27:
	call rbx
	inc r14
.Ladb2c:
	movzx ecx, byte ptr [r14]
	movzx ecx, cl
	lea edx, [rcx - 34]
	cmp edx, 28
	ja .Ladb60
	movsxd rdx, dword ptr [r15 + 4*rdx]
	add rdx, r15
	jmp rdx
	mov rdi, rax
	lea rsi, [rip + aAmp]
	jmp .Ladb27
	mov rdi, rax
	mov rsi, r12
	jmp .Ladb27
	mov rdi, rax
	mov rsi, r13
	jmp .Ladb27
.Ladb60:
	test ecx, ecx
	je .Ladb79
	cmp cl, 33
	mov edx, 32
	cmovb ecx, edx
	inc r14
	mov byte ptr [rax], cl
	inc rax
	jmp .Ladb2c
.Ladb79:
	lea rsi, [rip + text_a9ed2a]
	mov rdi, rax
	call qword ptr [rip + stpcpy_ptr]
	cmp byte ptr [rip + spooner_file_kind_v1003], 3
	mov r14, rax
	je .Ladc0c
	mov rdx, qword ptr [rip + spooner_owner_id_v1003]
	lea rsi, [rip + aModel0x016llx]
	mov rdi, r14
	xor eax, eax
	call qword ptr [rip + sprintf_ptr]
	cdqe
	add r14, rax
	movzx eax, byte ptr [rip + spooner_file_kind_v1003]
	cmp al, 1
	jne .Ladbe6
	mov edx, dword ptr [rip + spooner_header_block_v1003]
	test edx, edx
	je .Ladc0c
	lea rsi, [rip + aBase0x08x]
	mov rdi, r14
	xor eax, eax
	call qword ptr [rip + sprintf_ptr]
	cdqe
	add r14, rax
	movzx eax, byte ptr [rip + spooner_file_kind_v1003]
.Ladbe6:
	cmp al, 2
	jne .Ladc0c
	movzx edx, byte ptr [rip + spooner_save_flag_v1003]
	test edx, edx
	je .Ladc0c
	lea rsi, [rip + aNeonU]
	mov rdi, r14
	xor eax, eax
	call qword ptr [rip + sprintf_ptr]
	cdqe
	add r14, rax
.Ladc0c:
	lea rsi, [rip + xml_text_aa3326]
	mov rdi, r14
	call qword ptr [rip + stpcpy_ptr]
	cmp word ptr [rip + spooner_entry_count_v1003], 0
	mov r14, rax
	je .Ladce5
	mov r15, qword ptr [rip + sprintf_ptr]
	lea rbx, [rip + spooner_entry_ids_v1003]
	lea r13, [rip + aModelHash0x016]
	xor r12d, r12d
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Ladc50:
	movzx ecx, byte ptr [rip + spooner_file_kind_v1003]
	lea rax, [8*r12]
	cmp ecx, 2
	je .Ladc90
	cmp ecx, 1
	jne .Ladcb0
	mov edx, dword ptr [rax + rbx]
	mov ecx, dword ptr [rbx + 8*r12 + 4]
	mov rdi, r14
	lea rsi, [rip + aItemHash0x08xV]
	xor eax, eax
	call r15
	jmp .Ladcbf
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Ladc90:
	mov edx, dword ptr [rax + rbx]
	mov rdi, r14
	lea rsi, [rip + aPartHash0x08x]
	xor eax, eax
	call r15
	jmp .Ladcbf
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Ladcb0:
	mov rdx, qword ptr [rax + rbx]
	mov rdi, r14
	mov rsi, r13
	xor eax, eax
	call r15
.Ladcbf:
	movzx ecx, word ptr [rip + spooner_entry_count_v1003]
	cdqe
	add r14, rax
	lea rax, [r12 + 1]
	cmp rax, rcx
	jae .Ladce5
	cmp r12, 255
	mov r12, rax
	jb .Ladc50
.Ladce5:
	mov rdx, qword ptr [rbp - 48]
	lea rsi, [rip + aS_2]
	mov rdi, r14
	xor eax, eax
	call qword ptr [rip + sprintf_ptr]
	add eax, r14d
	lea rcx, [rip + xml_output_buffer_v1003]
	sub eax, ecx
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
	.size build_simple_record_xml, . - build_simple_record_xml
.endif

// Finds the place of the name value in a file's root element.
.ifndef FROM_C_find_xml_name_attribute_aeb40
	.section .text.find_xml_name_attribute_aeb40,"ax",@progbits
	.globl find_xml_name_attribute_aeb40
	.type find_xml_name_attribute_aeb40,@function
find_xml_name_attribute_aeb40:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 344
	mov eax, esi
	mov rbx, rcx
	lea rcx, [rip + data_a39360]
	mov r15, rdi
	mov r14, rdx
	lea rax, [rax + 4*rax]
	mov rdi, qword ptr [rcx + 8*rax + 8]
	mov qword ptr [rbp - 104], rdi
	call qword ptr [rip + strlen_ptr]
	mov dword ptr [rbp - 44], 0
	test r15, r15
	je .Laecf8
	mov qword ptr [rbp - 64], r14
	mov r14, rax
	mov r13, rax
	xor r12d, r12d
	lea r11, [rip + xml_read_buffer_v1003]
	mov qword ptr [rbp - 72], rbx
	mov qword ptr [rbp - 96], r15
	inc r14
	jmp .Laebbc
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.Laebb0:
	inc r12
	cmp r12, r15
	jae .Laecf8
.Laebbc:
	mov rax, r15
	sub rax, r12
	cmp rax, 4
	jae .Laebd0
	cmp rax, 2
	jae .Laebde
	jmp .Laebe7
.Laebd0:
	cmp dword ptr [r12 + r11], 757932348
	je .Laec9a
.Laebde:
	cmp word ptr [r12 + r11], 16188
	je .Laec50
.Laebe7:
	cmp byte ptr [r12 + r11], 60
	jne .Laebb0
	cmp rax, r14
	jbe .Laebb0
	mov rsi, qword ptr [rbp - 104]
	lea rbx, [r11 + r12]
	mov rdx, r13
	mov r15, r11
	inc rbx
	mov rdi, rbx
	call qword ptr [rip + memcmp_ptr]
	mov r11, r15
	mov r15, qword ptr [rbp - 96]
	test eax, eax
	jne .Laebb0
	movzx eax, byte ptr [rbx + r13]
	test rax, rax
	je .Laebb0
	cmp al, 63
	ja .Laebb0
	mov ecx, 1
	movabs rdx, 4611826760210720257
	shlx rax, rcx, rax
	and rax, rdx
	je .Laebb0
	jmp .Laed0c
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Laec50:
	lea rcx, [r12 + 2]
	xor eax, eax
	cmp rcx, r15
	jae .Laecfa
	mov rcx, -4
	lea rdx, [r15 - 2]
	lea rsi, [r12 + r11 + 2]
	sub rcx, r12
	sub rdx, r12
	jmp .Laec8b
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Laec80:
	dec rcx
	inc rsi
	dec rdx
	je .Laecfa
.Laec8b:
	cmp rdx, 2
	jb .Laec80
	cmp word ptr [rsi], 15935
	jne .Laec80
	jmp .Laece9
.Laec9a:
	lea rcx, [r12 + 4]
	xor eax, eax
	cmp rcx, r15
	jae .Laecfa
	mov rcx, -7
	lea rdx, [r15 - 4]
	lea rsi, [r12 + r11 + 4]
	sub rcx, r12
	sub rdx, r12
	jmp .Laeccb
	.byte 0x66,0x90
.Laecc0:
	dec rcx
	inc rsi
	dec rdx
	je .Laecfa
.Laeccb:
	cmp rdx, 3
	jb .Laecc0
	movzx edi, word ptr [rsi]
	movzx r8d, byte ptr [rsi + 2]
	xor edi, 11565
	xor r8d, 62
	or r8w, di
	jne .Laecc0
.Laece9:
	neg rcx
	mov r12, rcx
	cmp r12, r15
	jb .Laebbc
.Laecf8:
	xor eax, eax
.Laecfa:
	add rsp, 344
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.Laed0c:
	add r14, r12
	lea rbx, [rbp - 44]
	lea rdx, [rbp - 56]
	lea rcx, [rbp - 88]
	lea r8, [rbp - 80]
	lea r9, [rbp - 368]
	mov rsi, r15
	mov qword ptr [rbp - 56], r14
	lea r14, [rip + xml_read_buffer_v1003]
	mov qword ptr [rsp], rbx
	mov rdi, r14
	call xml_next_attribute_ad110
	test eax, eax
	jle .Laee13
	lea r13, [rbp - 80]
	lea r12, [rbp - 368]
	jmp .Laed7a
.Laed55:
	mov rdi, r14
	mov rsi, r15
	lea rdx, [rbp - 56]
	lea rcx, [rbp - 88]
	mov r8, r13
	mov r9, r12
	mov qword ptr [rsp], rbx
	call xml_next_attribute_ad110
	test eax, eax
	jle .Laee13
.Laed7a:
	cmp qword ptr [rbp - 80], 4
	jne .Laed55
	mov rcx, qword ptr [rbp - 88]
	cmp dword ptr [rcx + r14], 1701667182
	jne .Laed55
	lea rdx, [rcx + 4]
	xor eax, eax
	cmp rdx, r15
	jae .Laecfa
	mov edx, 4
	add rcx, 5
	sub rdx, r15
	jmp .Laedbe
.Laedac:
	lea rsi, [rdx + rcx + 1]
	inc rcx
	cmp rsi, 5
	je .Laecfa
.Laedbe:
	movzx esi, byte ptr [rcx + r14 - 1]
	cmp esi, 32
	je .Laedac
	cmp esi, 9
	je .Laedac
	cmp sil, 61
	setne dl
	cmp rcx, r15
	setae sil
	or sil, dl
	jne .Laecfa
	lea rdx, [rip + jpt_AEE04]
.Laedec:
	movzx esi, byte ptr [rcx + r14]
	lea edi, [rsi - 9]
	cmp edi, 30
	ja .Laecfa
	movsxd rdi, dword ptr [rdx + 4*rdi]
	add rdi, rdx
	jmp rdi
	inc rcx
	cmp rcx, r15
	jb .Laedec
	jmp .Laecfa
.Laee13:
	or eax, dword ptr [rbp - 44]
	mov rcx, qword ptr [rbp - 72]
	mov rdx, qword ptr [rbp - 64]
	jne .Laecf8
	mov rax, qword ptr [rbp - 56]
	dec rax
	mov qword ptr [rcx], rax
	mov qword ptr [rdx], rax
	mov eax, 2
	jmp .Laecfa
	mov rdx, qword ptr [rbp - 56]
	test rdx, rdx
	je .Laecfa
	cmp byte ptr [rdx + r14 - 1], sil
	jne .Laecfa
	mov rax, qword ptr [rbp - 64]
	mov qword ptr [rax], rcx
	mov rax, qword ptr [rbp - 72]
	mov qword ptr [rax], rdx
	mov eax, 1
	jmp .Laecfa
	int3
	int3
	int3
	int3
	int3
	.size find_xml_name_attribute_aeb40, . - find_xml_name_attribute_aeb40
.endif
