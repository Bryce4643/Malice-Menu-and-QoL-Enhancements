// The exact code of modhost/stb_truetype.c, function by function. Assembled, it is byte for byte what the original has.
	.include "modhost/names.inc"
	.intel_syntax noprefix

// Counts the fonts in a font file or collection.
.ifndef FROM_C_stbtt_GetNumberOfFonts
	.section .text.stbtt_GetNumberOfFonts,"ax",@progbits
	.globl stbtt_GetNumberOfFonts
	.type stbtt_GetNumberOfFonts,@function
stbtt_GetNumberOfFonts:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	call stbtt__isfont
	mov ecx, eax
	mov eax, 1
	test ecx, ecx
	jne .L738d6
	xor eax, eax
	cmp byte ptr [rbx], 116
	jne .L738d6
	cmp byte ptr [rbx + 1], 116
	jne .L738d6
	cmp byte ptr [rbx + 2], 99
	jne .L738d6
	cmp byte ptr [rbx + 3], 102
	jne .L738d6
	mov ecx, dword ptr [rbx + 4]
	bswap ecx
	cmp ecx, 131072
	je .L738d1
	cmp ecx, 65536
	jne .L738d6
.L738d1:
	mov eax, dword ptr [rbx + 8]
	bswap eax
.L738d6:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	int3
	.size stbtt_GetNumberOfFonts, . - stbtt_GetNumberOfFonts
.endif

// Checks the font file signature.
.ifndef FROM_C_stbtt__isfont
	.section .text.stbtt__isfont,"ax",@progbits
	.globl stbtt__isfont
	.type stbtt__isfont,@function
stbtt__isfont:
	push rbp
	mov rbp, rsp
	movzx eax, byte ptr [rdi]
	cmp eax, 78
	jg .L73933
	test eax, eax
	je .L7395e
	cmp eax, 49
	jne .L739a1
	cmp byte ptr [rdi + 1], 0
	jne .L739a1
	jmp .L73964
.L73933:
	cmp eax, 79
	je .L73977
	cmp eax, 116
	jne .L739a1
	movzx eax, byte ptr [rdi + 1]
	cmp eax, 114
	je .L73990
	cmp eax, 121
	jne .L739a1
	cmp byte ptr [rdi + 2], 112
	jne .L739a1
	mov eax, 1
	cmp byte ptr [rdi + 3], 49
	jne .L739a1
	jmp .L739a3
.L7395e:
	cmp byte ptr [rdi + 1], 1
	jne .L739a1
.L73964:
	cmp byte ptr [rdi + 2], 0
	jne .L739a1
	cmp byte ptr [rdi + 3], 0
	jne .L739a1
	mov eax, 1
	jmp .L739a3
.L73977:
	cmp byte ptr [rdi + 1], 84
	jne .L739a1
	cmp byte ptr [rdi + 2], 84
	jne .L739a1
	mov eax, 1
	cmp byte ptr [rdi + 3], 79
	jne .L739a1
	jmp .L739a3
.L73990:
	cmp byte ptr [rdi + 2], 117
	jne .L739a1
	mov eax, 1
	cmp byte ptr [rdi + 3], 101
	je .L739a3
.L739a1:
	xor eax, eax
.L739a3:
	pop rbp
	ret
	.size stbtt__isfont, . - stbtt__isfont
.endif

// Finds a table by its four-letter tag.
.ifndef FROM_C_stbtt__find_table
	.section .text.stbtt__find_table,"ax",@progbits
	.globl stbtt__find_table
	.type stbtt__find_table,@function
stbtt__find_table:
	push rbp
	mov rbp, rsp
	mov eax, esi
	movzx ecx, word ptr [rdi + rax + 4]
	rol cx, 8
	xor eax, eax
	test cx, cx
	je .L73a0c
	movzx r8d, cx
	movsx ecx, byte ptr [rdx]
	mov r8d, r8d
	add esi, 12
.L739c8:
	mov esi, esi
	movzx r9d, byte ptr [rdi + rsi]
	cmp r9d, ecx
	jne .L73a04
	movzx r9d, byte ptr [rdi + rsi + 1]
	movsx r10d, byte ptr [rdx + 1]
	cmp r9d, r10d
	jne .L73a04
	movzx r9d, byte ptr [rdi + rsi + 2]
	movsx r10d, byte ptr [rdx + 2]
	cmp r9d, r10d
	jne .L73a04
	movzx r9d, byte ptr [rdi + rsi + 3]
	movsx r10d, byte ptr [rdx + 3]
	cmp r9d, r10d
	je .L73a0e
.L73a04:
	add esi, 16
	dec r8
	jne .L739c8
.L73a0c:
	pop rbp
	ret
.L73a0e:
	mov eax, dword ptr [rdi + rsi + 8]
	bswap eax
	jmp .L73a0c
	.size stbtt__find_table, . - stbtt__find_table
.endif

// Moves the read position of a buffer.
.ifndef FROM_C_stbtt__buf_seek
	.section .text.stbtt__buf_seek,"ax",@progbits
	.globl stbtt__buf_seek
	.type stbtt__buf_seek,@function
stbtt__buf_seek:
	add esi, dword ptr [rdi + 8]
	.byte 0x78,0x09
	cmp dword ptr [rdi + 12], esi
	.byte 0x7c,0x04
	mov dword ptr [rdi + 8], esi
	ret
	.size stbtt__buf_seek, . - stbtt__buf_seek
.endif

// Raises the assertion of a bad seek.
.ifndef FROM_C_stbtt__buf_seek_assert_fail
	.section .text.stbtt__buf_seek_assert_fail,"ax",@progbits
	.globl stbtt__buf_seek_assert_fail
	.type stbtt__buf_seek_assert_fail,@function
stbtt__buf_seek_assert_fail:
	push rbp
	mov rbp, rsp
	lea rdi, [rip + aStbttBufSeek]
	lea rsi, [rip + aPortPeRefStbSt]
	lea rcx, [rip + aOBSizeO0]
	mov edx, 1169
	call call_abort
	.size stbtt__buf_seek_assert_fail, . - stbtt__buf_seek_assert_fail
.endif

// Reads a CFF index and returns its range.
.ifndef FROM_C_stbtt__cff_get_index
	.section .text.stbtt__cff_get_index,"ax",@progbits
	.globl stbtt__cff_get_index
	.type stbtt__cff_get_index,@function
stbtt__cff_get_index:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov rbx, rdi
	mov r14d, dword ptr [rdi + 8]
	mov eax, dword ptr [rdi + 12]
	xor esi, esi
	mov edx, 2
	mov ecx, r14d
.L73a65:
	cmp ecx, eax
	jge .L73a7a
	mov rdi, qword ptr [rbx]
	movsxd r8, ecx
	inc ecx
	mov dword ptr [rbx + 8], ecx
	mov dil, byte ptr [rdi + r8]
	jmp .L73a7c
.L73a7a:
	xor edi, edi
.L73a7c:
	mov r8d, esi
	shl r8d, 8
	movzx esi, dil
	or esi, r8d
	dec edx
	jne .L73a65
	test esi, esi
	je .L73afd
	cmp ecx, eax
	jge .L73b3a
	mov rax, qword ptr [rbx]
	lea edx, [rcx + 1]
	mov dword ptr [rbx + 8], edx
	movsxd rcx, ecx
	movzx r15d, byte ptr [rax + rcx]
	lea eax, [r15 - 1]
	cmp al, 4
	jae .L73b3a
	imul esi, r15d
	mov rdi, rbx
	call stbtt__buf_seek
	mov ecx, dword ptr [rbx + 8]
	mov eax, dword ptr [rbx + 12]
	xor esi, esi
.L73acb:
	cmp ecx, eax
	jge .L73adf
	mov rdx, qword ptr [rbx]
	movsxd rdi, ecx
	inc ecx
	mov dword ptr [rbx + 8], ecx
	mov dl, byte ptr [rdx + rdi]
	jmp .L73ae1
.L73adf:
	xor edx, edx
.L73ae1:
	mov edi, esi
	shl edi, 8
	movzx esi, dl
	or esi, edi
	dec r15d
	jne .L73acb
	dec esi
	mov rdi, rbx
	call stbtt__buf_seek
	mov ecx, dword ptr [rbx + 8]
.L73afd:
	mov esi, ecx
	sub esi, r14d
	mov eax, esi
	or eax, r14d
	js .L73b2b
	mov edi, dword ptr [rbx + 12]
	xor eax, eax
	cmp edi, r14d
	jl .L73b2d
	mov edx, 0
	cmp edi, ecx
	jl .L73b2f
	mov rax, qword ptr [rbx]
	add rax, r14
	shl rsi, 32
	mov rdx, rsi
	jmp .L73b2f
.L73b2b:
	xor eax, eax
.L73b2d:
	xor edx, edx
.L73b2f:
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
.L73b3a:
	lea rdi, [rip + aStbttCffGetInd]
	lea rsi, [rip + aPortPeRefStbSt]
	lea rcx, [rip + aOffsize1Offsiz]
	mov edx, 1217
	call call_abort
	.size stbtt__cff_get_index, . - stbtt__cff_get_index
.endif

// Returns one entry of a CFF index.
.ifndef FROM_C_stbtt__cff_index_get
	.section .text.stbtt__cff_index_get,"ax",@progbits
	.globl stbtt__cff_index_get
	.type stbtt__cff_index_get,@function
stbtt__cff_index_get:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	test rsi, rsi
	js .L73c74
	shr rsi, 32
	xor r8d, r8d
	mov ecx, 2
	xor eax, eax
.L73b76:
	cmp r8d, esi
	jge .L73b87
	movsxd r9, r8d
	inc r8d
	mov r9b, byte ptr [rdi + r9]
	jmp .L73b8a
.L73b87:
	xor r9d, r9d
.L73b8a:
	mov r10d, eax
	shl r10d, 8
	movzx eax, r9b
	or eax, r10d
	dec ecx
	jne .L73b76
	cmp r8d, esi
	jge .L73bac
	movsxd rcx, r8d
	inc r8d
	mov cl, byte ptr [rdi + rcx]
	jmp .L73bae
.L73bac:
	xor ecx, ecx
.L73bae:
	test edx, edx
	js .L73c93
	cmp eax, edx
	jle .L73c93
	lea r9d, [rcx - 1]
	cmp r9b, 4
	jae .L73cb2
	movzx ecx, cl
	imul edx, ecx
	add edx, r8d
	cmp edx, esi
	ja .L73c74
	xor r8d, r8d
	mov r9d, ecx
.L73be3:
	cmp edx, esi
	jge .L73bf2
	movsxd r10, edx
	inc edx
	mov r10b, byte ptr [rdi + r10]
	jmp .L73bf5
.L73bf2:
	xor r10d, r10d
.L73bf5:
	mov r11d, r8d
	shl r11d, 8
	movzx r8d, r10b
	or r8d, r11d
	dec r9d
	jne .L73be3
	xor r9d, r9d
	mov r10d, ecx
.L73c0e:
	cmp edx, esi
	jge .L73c1d
	movsxd r11, edx
	inc edx
	mov r11b, byte ptr [rdi + r11]
	jmp .L73c20
.L73c1d:
	xor r11d, r11d
.L73c20:
	mov ebx, r9d
	shl ebx, 8
	movzx r9d, r11b
	or r9d, ebx
	dec r10d
	jne .L73c0e
	inc eax
	imul eax, ecx
	lea ecx, [rax + r8]
	add ecx, 2
	sub r9d, r8d
	mov eax, r9d
	or eax, ecx
	js .L73c69
	xor eax, eax
	sub esi, ecx
	jl .L73c6b
	mov edx, 0
	cmp esi, r9d
	jl .L73c6d
	mov eax, ecx
	add rdi, rax
	shl r9, 32
	mov rax, rdi
	mov rdx, r9
	jmp .L73c6d
.L73c69:
	xor eax, eax
.L73c6b:
	xor edx, edx
.L73c6d:
	add rsp, 8
	pop rbx
	pop rbp
	ret
.L73c74:
	lea rdi, [rip + aStbttBufSeek]
	lea rsi, [rip + aPortPeRefStbSt]
	lea rcx, [rip + aOBSizeO0]
	mov edx, 1169
	call call_abort
.L73c93:
	lea rdi, [rip + aStbttCffIndexG]
	lea rsi, [rip + aPortPeRefStbSt]
	lea rcx, [rip + aI0ICount]
	mov edx, 1286
	call call_abort
.L73cb2:
	lea rdi, [rip + aStbttCffIndexG]
	lea rsi, [rip + aPortPeRefStbSt]
	lea rcx, [rip + aOffsize1Offsiz]
	mov edx, 1287
	call call_abort
	.size stbtt__cff_index_get, . - stbtt__cff_index_get
.endif

// Reads the integer operands of a CFF dictionary key.
.ifndef FROM_C_stbtt__dict_get_ints
	.section .text.stbtt__dict_get_ints,"ax",@progbits
	.globl stbtt__dict_get_ints
	.type stbtt__dict_get_ints,@function
stbtt__dict_get_ints:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov eax, dword ptr [rdi + 12]
	test eax, eax
	js .L73e65
	mov r15, rdi
	mov dword ptr [rdi + 8], 0
	je .L73e56
	mov rbx, rcx
	mov r14d, edx
	mov r12d, esi
	xor r13d, r13d
.L73d09:
	cmp r13d, eax
	jge .L73da9
	mov rsi, qword ptr [r15]
	movsxd rdi, r13d
	mov dl, byte ptr [rsi + rdi]
	mov ecx, r13d
.L73d1e:
	cmp dl, 28
	jb .L73db1
	mov rdi, r15
	cmp dl, 30
	jne .L73d8a
	mov esi, 1
	call stbtt__buf_seek
	mov ecx, dword ptr [r15 + 8]
	mov eax, dword ptr [r15 + 12]
	mov edx, eax
	cmp ecx, eax
	cmovg edx, ecx
	jge .L73d97
	movsxd rsi, ecx
	movsxd rdx, edx
	mov rdi, qword ptr [r15]
	dec rdx
.L73d56:
	lea rcx, [rsi + 1]
	lea r8d, [rsi + 1]
	mov dword ptr [r15 + 8], r8d
	movzx r8d, byte ptr [rdi + rsi]
	mov r9d, r8d
	not r9d
	test r9b, 15
	je .L73d97
	and r8d, -16
	cmp r8d, 240
	je .L73d97
	cmp rdx, rsi
	mov rsi, rcx
	jne .L73d56
	jmp .L73d97
.L73d8a:
	call stbtt__cff_int
	mov ecx, dword ptr [r15 + 8]
	mov eax, dword ptr [r15 + 12]
.L73d97:
	cmp ecx, eax
	jge .L73dd7
	mov rsi, qword ptr [r15]
	movsxd rdi, ecx
	mov dl, byte ptr [rsi + rdi]
	jmp .L73d1e
.L73da9:
	mov edx, r13d
	mov ecx, r13d
	jmp .L73dd9
.L73db1:
	movsxd rdx, ecx
	inc rdx
	mov dword ptr [r15 + 8], edx
	movzx edi, byte ptr [rsi + rdi]
	cmp edi, 12
	jne .L73de9
	cmp edx, eax
	jge .L73ddd
	lea edi, [rcx + 2]
	mov dword ptr [r15 + 8], edi
	mov sil, byte ptr [rsi + rdx]
	mov edx, edi
	jmp .L73ddf
.L73dd7:
	mov edx, ecx
.L73dd9:
	xor edi, edi
	jmp .L73de9
.L73ddd:
	xor esi, esi
.L73ddf:
	movzx edi, sil
	or edi, 256
.L73de9:
	cmp edi, r12d
	je .L73dfb
	mov r13d, edx
	cmp edx, eax
	jl .L73d09
	jmp .L73e56
.L73dfb:
	mov edx, ecx
	sub edx, r13d
	mov esi, edx
	or esi, r13d
	js .L73e56
	cmp eax, r13d
	jl .L73e56
	cmp eax, ecx
	jl .L73e56
	mov eax, r13d
	add rax, qword ptr [r15]
	shl rdx, 32
	mov qword ptr [rbp - 56], rax
	mov qword ptr [rbp - 48], rdx
	test r14d, r14d
	jle .L73e56
	cmp ecx, r13d
	je .L73e56
	mov r15d, r14d
	mov r12d, 1
	lea r14, [rbp - 56]
.L73e39:
	mov rdi, r14
	call stbtt__cff_int
	mov dword ptr [rbx + 4*r12 - 4], eax
	cmp r12, r15
	jae .L73e56
	inc r12
	mov eax, dword ptr [rbp - 44]
	cmp dword ptr [rbp - 48], eax
	jl .L73e39
.L73e56:
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L73e65:
	lea rdi, [rip + aStbttBufSeek]
	lea rsi, [rip + aPortPeRefStbSt]
	lea rcx, [rip + aOBSizeO0]
	mov edx, 1169
	call call_abort
	.size stbtt__dict_get_ints, . - stbtt__dict_get_ints
.endif

// Finds the local subroutines of a font dictionary.
.ifndef FROM_C_stbtt__get_subrs
	.section .text.stbtt__get_subrs,"ax",@progbits
	.globl stbtt__get_subrs
	.type stbtt__get_subrs,@function
stbtt__get_subrs:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 72
	mov rbx, rsi
	mov r14, rdi
	mov qword ptr [rbp - 56], rdi
	mov qword ptr [rbp - 48], rsi
	lea rdi, [rbp - 88]
	mov qword ptr [rdi], rdx
	mov qword ptr [rdi + 8], rcx
	mov dword ptr [rbp - 28], 0
	lea r15, [rbp - 40]
	mov qword ptr [r15], 0
	mov esi, 18
	mov edx, 2
	mov rcx, r15
	call stbtt__dict_get_ints
	mov r15d, dword ptr [r15 + 4]
	xor eax, eax
	mov edx, 0
	test r15, r15
	je .L73f58
	mov ecx, dword ptr [rbp - 40]
	test ecx, ecx
	je .L73f58
	shr rbx, 32
	mov eax, ecx
	or eax, r15d
	js .L73f11
	xor eax, eax
	mov esi, ebx
	sub esi, r15d
	jl .L73f13
	mov edx, 0
	cmp esi, ecx
	jl .L73f15
	add r14, r15
	shl rcx, 32
	mov rax, r14
	mov rdx, rcx
	jmp .L73f15
.L73f11:
	xor eax, eax
.L73f13:
	xor edx, edx
.L73f15:
	lea rdi, [rbp - 72]
	mov qword ptr [rdi], rax
	mov qword ptr [rdi + 8], rdx
	lea r14, [rbp - 28]
	mov esi, 19
	mov edx, 1
	mov rcx, r14
	call stbtt__dict_get_ints
	mov eax, dword ptr [r14]
	test eax, eax
	je .L73f54
	add eax, r15d
	js .L73f63
	cmp eax, ebx
	jg .L73f63
	lea rdi, [rbp - 56]
	mov dword ptr [rdi + 8], eax
	call stbtt__cff_get_index
	jmp .L73f58
.L73f54:
	xor eax, eax
	xor edx, edx
.L73f58:
	add rsp, 72
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
.L73f63:
	lea rdi, [rip + aStbttBufSeek]
	lea rsi, [rip + aPortPeRefStbSt]
	lea rcx, [rip + aOBSizeO0]
	mov edx, 1169
	call call_abort
	.size stbtt__get_subrs, . - stbtt__get_subrs
.endif

// Decodes one CFF integer.
.ifndef FROM_C_stbtt__cff_int
	.section .text.stbtt__cff_int,"ax",@progbits
	.globl stbtt__cff_int
	.type stbtt__cff_int,@function
stbtt__cff_int:
	push rbp
	mov rbp, rsp
	movsxd rax, dword ptr [rdi + 8]
	mov edx, dword ptr [rdi + 12]
	cmp eax, edx
	jge .L74081
	mov rcx, qword ptr [rdi]
	lea rsi, [rax + 1]
	mov dword ptr [rdi + 8], esi
	movzx r8d, byte ptr [rcx + rax]
	lea r9d, [r8 - 32]
	cmp r9b, -42
	ja .L73fbd
	add r8d, 4294967157
	mov eax, r8d
	jmp .L7407f
.L73fbd:
	lea r9d, [r8 + 9]
	cmp r9b, 3
	ja .L73feb
	shl r8d, 8
	xor r9d, r9d
	cmp esi, edx
	jge .L73fdd
	add eax, 2
	mov dword ptr [rdi + 8], eax
	movzx r9d, byte ptr [rcx + rsi]
.L73fdd:
	lea eax, [r8 + r9]
	add eax, 4294904172
	jmp .L7407f
.L73feb:
	lea r9d, [r8 + 5]
	cmp r9b, 3
	ja .L74019
	xor r9d, r9d
	cmp esi, edx
	jge .L74008
	lea edx, [rax + 2]
	mov dword ptr [rdi + 8], edx
	movzx r9d, byte ptr [rcx + rax + 1]
.L74008:
	shl r8d, 8
	or r8d, r9d
	mov eax, 64148
	sub eax, r8d
	jmp .L7407f
.L74019:
	cmp r8d, 28
	je .L74053
	cmp r8d, 29
	jne .L74081
	xor eax, eax
	mov r8d, 4
.L7402d:
	cmp esi, edx
	jge .L7403f
	movsxd r9, esi
	inc esi
	mov dword ptr [rdi + 8], esi
	mov r9b, byte ptr [rcx + r9]
	jmp .L74042
.L7403f:
	xor r9d, r9d
.L74042:
	shl eax, 8
	movzx r9d, r9b
	or eax, r9d
	dec r8d
	jne .L7402d
	jmp .L7407f
.L74053:
	xor eax, eax
	mov r8d, 2
.L7405b:
	cmp esi, edx
	jge .L7406d
	movsxd r9, esi
	inc esi
	mov dword ptr [rdi + 8], esi
	mov r9b, byte ptr [rcx + r9]
	jmp .L74070
.L7406d:
	xor r9d, r9d
.L74070:
	shl eax, 8
	movzx r9d, r9b
	or eax, r9d
	dec r8d
	jne .L7405b
.L7407f:
	pop rbp
	ret
.L74081:
	lea rdi, [rip + aStbttCffInt]
	lea rsi, [rip + aPortPeRefStbSt]
	lea rcx, [rip + a0]
	mov edx, 1232
	call call_abort
	.size stbtt__cff_int, . - stbtt__cff_int
.endif

// Turns a glyph outline into a bitmap.
.ifndef FROM_C_rasterize_glyph_bitmap
	.section .text.rasterize_glyph_bitmap,"ax",@progbits
	.globl rasterize_glyph_bitmap
	.type rasterize_glyph_bitmap,@function
rasterize_glyph_bitmap:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 376
	mov qword ptr [rbp - 160], rdx
	movsxd rax, edi
	mov rcx, qword ptr [rip + block_367ab8]
	mov r15, qword ptr [rcx + 8*rax]
	movsxd rdx, dword ptr [rsi + 32]
	movzx eax, word ptr [rsi + 28]
	lea rcx, [rdx + rdx]
	lea rdi, [rax + 2*rdx]
	movzx eax, word ptr [rsi + 30]
	movsxd r13, ecx
	add r13, rax
	mov qword ptr [rbp - 328], r13
	mov qword ptr [rbp - 152], rdi
	imul r13, rdi
	xorps xmm0, xmm0
	movaps xmmword ptr [rbp - 192], xmm0
	mov qword ptr [rbp - 176], 0
	test r13, r13
	mov qword ptr [rbp - 96], rsi
	mov qword ptr [rbp - 144], rdx
	je .L743c6
	lea rbx, [rbp - 192]
	mov rdi, rbx
	mov rsi, r13
	call vector_allocate_u32
	mov r12, qword ptr [rbx + 8]
	lea rdx, [4*r13]
	mov rdi, r12
	xor esi, esi
	call memset
	mov rdx, qword ptr [rbp - 144]
	mov rsi, qword ptr [rbp - 96]
	lea rax, [r12 + 4*r13]
	mov qword ptr [rbx + 8], rax
.L743c6:
	movss xmm1, dword ptr [rsi + 12]
	movss xmm2, dword ptr [r15 + 216]
	movaps xmm0, xmm1
	mulss xmm0, xmm2
	movss dword ptr [rbp - 368], xmm0
	xor ebx, ebx
	mov dword ptr [rbp - 364], ebx
	cmp byte ptr [r15 + 224], 0
	xorps xmm3, xmm3
	je .L74407
	mulss xmm2, dword ptr [rip + stb_truetype_int_16c730]
	mulss xmm1, xmm2
	movaps xmm3, xmm1
.L74407:
	movss dword ptr [rbp - 360], xmm3
	movss dword ptr [rbp - 356], xmm0
	xorps xmm0, xmm0
	cvtsi2ss xmm0, edx
	movsd xmm1, qword ptr [rsi + 16]
	movsldup xmm0, xmm0
	subps xmm0, xmm1
	movlps qword ptr [rbp - 352], xmm0
	lea r12, [r15 + 48]
	cvttss2si esi, dword ptr [rsi + 8]
	mov rdi, r12
	call stbtt_FindGlyphIndex
	xorps xmm0, xmm0
	movups xmmword ptr [rbp - 296], xmm0
	movups xmmword ptr [rbp - 280], xmm0
	movups xmmword ptr [rbp - 264], xmm0
	movups xmmword ptr [rbp - 248], xmm0
	lea rdx, [rbp - 168]
	mov qword ptr [rdx], 0
	mov rdi, r12
	mov esi, eax
	call stbtt_GetGlyphShape
	mov r14d, eax
	mov dword ptr [rbp - 72], ebx
	mov dword ptr [rbp - 68], ebx
	mov edi, 4
	call operator_new
	lea rcx, [rax + 4]
	mov dword ptr [rax], 4294967295
	mov qword ptr [rbp - 320], rax
	mov qword ptr [rbp - 304], rcx
	movss xmm2, dword ptr [r15 + 220]
	mov qword ptr [rbp - 312], rcx
	ucomiss xmm2, dword ptr [rip + int_16c598]
	jbe .L74558
	divss xmm2, dword ptr [r15 + 216]
	movss dword ptr [rbp - 56], xmm2
	lea r12, [rbp - 280]
	mov esi, 1
	mov rdi, r12
	call allocate_u64_array
	lea rcx, [rax + 8*rdx]
	movss xmm0, dword ptr [rbp - 56]
	movss dword ptr [rax], xmm0
	mov dword ptr [rax + 4], 4294967295
	mov rbx, rax
	add rbx, 8
	mov rdx, qword ptr [r12 - 16]
	mov rdi, qword ptr [r12 - 8]
	cmp rdi, rdx
	je .L74529
.L7450d:
	mov rsi, qword ptr [rdi - 8]
	add rdi, -8
	mov qword ptr [rax - 8], rsi
	add rax, -8
	cmp rdi, rdx
	jne .L7450d
	mov rdi, qword ptr [rbp - 296]
.L74529:
	mov qword ptr [rbp - 296], rax
	mov qword ptr [rbp - 288], rbx
	mov qword ptr [rbp - 280], rcx
	test rdi, rdi
	je .L74548
	call operator_delete
.L74548:
	mov qword ptr [rbp - 288], rbx
	movss xmm2, dword ptr [r15 + 220]
.L74558:
	xorps xmm1, xmm1
	xor eax, eax
	xorps xmm0, xmm0
	movss dword ptr [rbp - 64], xmm0
	ucomiss xmm2, xmm1
	seta al
	lea rcx, [rbp - 372]
	mov dword ptr [rcx], eax
	lea rax, [rbp - 72]
	mov qword ptr [rbp - 224], rax
	lea rax, [rbp - 68]
	mov qword ptr [rbp - 216], rax
	lea rax, [rbp - 320]
	mov qword ptr [rbp - 208], rax
	mov qword ptr [rbp - 200], rcx
	movss dword ptr [rbp - 60], xmm0
	mov dword ptr [rbp - 76], r14d
	test r14d, r14d
	jle .L7482b
	mov rax, qword ptr [rbp - 168]
	mov qword ptr [rbp - 136], rax
	mov eax, dword ptr [rbp - 76]
	mov qword ptr [rbp - 336], rax
	movss dword ptr [rbp - 60], xmm0
	xor ebx, ebx
	movss dword ptr [rbp - 64], xmm0
.L745d5:
	lea rax, [rbx + rbx]
	mov qword ptr [rbp - 344], rbx
	shl rbx, 4
	sub rbx, rax
	mov rcx, qword ptr [rbp - 136]
	movsx eax, word ptr [rcx + rbx]
	xorps xmm0, xmm0
	cvtsi2ss xmm0, eax
	movss dword ptr [rbp - 56], xmm0
	movsx eax, word ptr [rcx + rbx + 2]
	xorps xmm0, xmm0
	cvtsi2ss xmm0, eax
	xorps xmm0, xmmword ptr [rip + block_16c1e0]
	movaps xmmword ptr [rbp - 128], xmm0
	movsx r12d, word ptr [rcx + rbx + 4]
	movsx r13d, word ptr [rcx + rbx + 6]
	movsx r14d, word ptr [rcx + rbx + 8]
	movsx r15d, word ptr [rcx + rbx + 10]
	movss xmm0, dword ptr [rbp - 72]
	movss dword ptr [rbp - 44], xmm0
	movss xmm0, dword ptr [rbp - 68]
	movss dword ptr [rbp - 84], xmm0
	movzx eax, byte ptr [rcx + rbx + 12]
	cmp eax, 2
	je .L74685
	cmp eax, 1
	jne .L7469a
	lea rdi, [rbp - 224]
	movss xmm0, dword ptr [rbp - 60]
	movss xmm1, dword ptr [rbp - 64]
	call add_outline_segment
	movss xmm0, dword ptr [rbp - 56]
	movss dword ptr [rbp - 72], xmm0
	movaps xmm1, xmmword ptr [rbp - 128]
	movss dword ptr [rbp - 68], xmm1
	movss dword ptr [rbp - 64], xmm1
	movss dword ptr [rbp - 60], xmm0
	jmp .L7469a
.L74685:
	lea rdi, [rbp - 224]
	movss xmm0, dword ptr [rbp - 56]
	movaps xmm1, xmmword ptr [rbp - 128]
	call add_outline_segment
.L7469a:
	xorps xmm0, xmm0
	cvtsi2ss xmm0, r12d
	movss dword ptr [rbp - 80], xmm0
	xorps xmm1, xmm1
	cvtsi2ss xmm1, r13d
	xorps xmm0, xmm0
	cvtsi2ss xmm0, r14d
	movss dword ptr [rbp - 100], xmm0
	xorps xmm2, xmm2
	cvtsi2ss xmm2, r15d
	movaps xmm0, xmmword ptr [rip + block_16c1e0]
	xorps xmm1, xmm0
	movaps xmmword ptr [rbp - 400], xmm1
	xorps xmm2, xmm0
	movaps xmmword ptr [rbp - 416], xmm2
	mov rax, qword ptr [rbp - 136]
	lea r13, [rax + rbx]
	add r13, 12
	mov r12d, 1
	mov rbx, qword ptr [rbp - 344]
	lea r14, [rbp - 224]
.L74702:
	mov al, byte ptr [r13]
	lea ecx, [rax - 3]
	cmp cl, 2
	jae .L7481b
	xorps xmm1, xmm1
	cvtsi2ss xmm1, r12d
	mulss xmm1, dword ptr [rip + int_16c8d8]
	movss xmm4, dword ptr [rip + int_16c594]
	subss xmm4, xmm1
	movaps xmm3, xmm4
	mulss xmm3, xmm4
	cmp al, 3
	jne .L74787
	addss xmm4, xmm4
	mulss xmm4, xmm1
	movaps xmm0, xmm4
	mulss xmm0, dword ptr [rbp - 80]
	movaps xmm2, xmm3
	mulss xmm2, dword ptr [rbp - 44]
	addss xmm2, xmm0
	mulss xmm1, xmm1
	movaps xmm0, xmm1
	mulss xmm0, dword ptr [rbp - 56]
	addss xmm0, xmm2
	mulss xmm4, dword ptr [rbp - 400]
	mulss xmm3, dword ptr [rbp - 84]
	addss xmm3, xmm4
	mulss xmm1, dword ptr [rbp - 128]
	addss xmm1, xmm3
	mov rdi, r14
	jmp .L74809
.L74787:
	mulss xmm3, xmm4
	movaps xmm5, xmm4
	mulss xmm5, dword ptr [rip + int_16c910]
	mulss xmm4, xmm5
	mulss xmm4, xmm1
	movaps xmm0, xmm4
	mulss xmm0, dword ptr [rbp - 80]
	movaps xmm2, xmm3
	mulss xmm2, dword ptr [rbp - 44]
	addss xmm2, xmm0
	mulss xmm5, xmm1
	mulss xmm5, xmm1
	movaps xmm6, xmm5
	mulss xmm6, dword ptr [rbp - 100]
	addss xmm6, xmm2
	movaps xmm2, xmm1
	mulss xmm2, xmm1
	mulss xmm2, xmm1
	movaps xmm0, xmm2
	mulss xmm0, dword ptr [rbp - 56]
	addss xmm0, xmm6
	mulss xmm4, dword ptr [rbp - 400]
	mulss xmm3, dword ptr [rbp - 84]
	addss xmm3, xmm4
	mulss xmm5, dword ptr [rbp - 416]
	addss xmm5, xmm3
	mulss xmm2, dword ptr [rbp - 128]
	addss xmm2, xmm5
	mov rdi, r14
	movaps xmm1, xmm2
.L74809:
	call add_outline_segment
	inc r12d
	cmp r12d, 9
	jne .L74702
.L7481b:
	inc rbx
	cmp rbx, qword ptr [rbp - 336]
	jne .L745d5
.L7482b:
	cmp dword ptr [rbp - 76], 0
	je .L74847
	lea rdi, [rbp - 224]
	movss xmm0, dword ptr [rbp - 60]
	movss xmm1, dword ptr [rbp - 64]
	call add_outline_segment
.L74847:
	mov rdi, qword ptr [rbp - 168]
	call free
	movaps xmm0, xmmword ptr [rip + block_16bc10]
	lea rdx, [rbp - 224]
	movaps xmmword ptr [rdx], xmm0
	xorps xmm0, xmm0
	movaps xmmword ptr [rdx + 16], xmm0
	lea r12, [rbp - 320]
	lea rsi, [rbp - 368]
	lea r9, [rbp - 192]
	mov rdi, r12
	mov rcx, qword ptr [rbp - 152]
	mov r8, qword ptr [rbp - 328]
	call rasterize_edges_coverage
	mov rdi, qword ptr [r12 + 48]
	test rdi, rdi
	je .L748ac
	mov qword ptr [rbp - 264], rdi
	call operator_delete
.L748ac:
	mov rdi, qword ptr [rbp - 296]
	test rdi, rdi
	je .L748c4
	mov qword ptr [rbp - 288], rdi
	call operator_delete
.L748c4:
	mov rdi, qword ptr [rbp - 320]
	test rdi, rdi
	je .L748dc
	mov qword ptr [rbp - 312], rdi
	call operator_delete
.L748dc:
	mov rcx, qword ptr [rbp - 96]
	mov eax, dword ptr [rcx + 32]
	movzx esi, word ptr [rcx + 30]
	add esi, eax
	mov rdx, rax
	neg eax
	mov qword ptr [rbp - 56], rsi
	mov dword ptr [rbp - 44], eax
	cmp esi, eax
	jle .L74a01
	movzx eax, word ptr [rcx + 28]
	add edx, eax
	mov r14, rdx
	lea eax, [rdx - 1]
	mov dword ptr [rbp - 128], eax
	mov rax, qword ptr [rbp - 56]
	lea r15d, [rax - 1]
	mov r12d, dword ptr [rbp - 44]
.L74918:
	mov eax, dword ptr [rbp - 44]
	mov r13d, eax
	cmp r14d, eax
	jle .L749f3
.L74927:
	mov eax, dword ptr [rcx + 36]
	mov rcx, qword ptr [rbp - 192]
	xor edx, edx
	mov r10, qword ptr [rbp - 144]
	mov r11, qword ptr [rbp - 152]
.L74941:
	mov esi, edx
	and esi, 3
	add esi, r13d
	cmp esi, r14d
	cmovge esi, dword ptr [rbp - 128]
	mov edi, edx
	shr edi, 2
	add edi, r12d
	cmp edi, dword ptr [rbp - 56]
	cmovge edi, r15d
	add edi, r10d
	movsxd rdi, edi
	imul rdi, r11
	add esi, r10d
	movsxd rsi, esi
	lea rdi, [rcx + 4*rdi]
	mov esi, dword ptr [rdi + 4*rsi]
	test eax, eax
	je .L749b1
	mov edi, esi
	shr edi, 16
	mov ebx, 255
	and edi, ebx
	mov r8d, esi
	shr r8d, 8
	and r8d, ebx
	mov r9d, esi
	and r9d, ebx
	cmp edi, r8d
	cmova r8d, edi
	cmp r8d, r9d
	cmovbe r8d, r9d
	shl r8d, 24
	and esi, 16777215
	or esi, r8d
.L749b1:
	mov dword ptr [rbp + 4*rdx - 320], esi
	inc rdx
	cmp rdx, 16
	jne .L74941
	lea rdi, [rbp - 320]
	mov rbx, qword ptr [rbp - 160]
	mov rsi, rbx
	call encode_bc_texture_block
	add r13d, 4
	add rbx, 16
	mov qword ptr [rbp - 160], rbx
	cmp r13d, r14d
	mov rcx, qword ptr [rbp - 96]
	jl .L74927
.L749f3:
	add r12d, 4
	cmp r12d, dword ptr [rbp - 56]
	jl .L74918
.L74a01:
	mov rdi, qword ptr [rbp - 192]
	test rdi, rdi
	je .L74a19
	mov qword ptr [rbp - 184], rdi
	call operator_delete
.L74a19:
	add rsp, 376
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	.globl inside_74a2a
inside_74a2a:
	mov al, 1
	ret
	.size rasterize_glyph_bitmap, . - rasterize_glyph_bitmap
.endif

// Maps a character code to a glyph number.
.ifndef FROM_C_stbtt_FindGlyphIndex
	.section .text.stbtt_FindGlyphIndex,"ax",@progbits
	.globl stbtt_FindGlyphIndex
	.type stbtt_FindGlyphIndex,@function
stbtt_FindGlyphIndex:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov rdx, qword ptr [rdi + 8]
	mov edi, dword ptr [rdi + 64]
	lea rcx, [rdx + rdi]
	movzx r8d, word ptr [rdx + rdi]
	rol r8w, 8
	cmp r8w, 6
	ja .L74a89
	movzx eax, r8w
	lea r9, [rip + jpt_74A62]
	movsxd rax, dword ptr [r9 + 4*rax]
	add rax, r9
	jmp rax
	movzx eax, word ptr [rcx + 2]
	rol ax, 8
	movzx edx, ax
	add edx, -6
	xor eax, eax
	cmp edx, esi
	jle .L74ca9
	movsxd rax, esi
	movzx eax, byte ptr [rcx + rax + 6]
	jmp .L74ca9
.L74a89:
	mov eax, r8d
	and eax, 65534
	cmp ax, 12
	jne .L74cae
	mov eax, dword ptr [rcx + 12]
	bswap eax
	test eax, eax
	jle .L74ae4
	xor edx, edx
.L74aa6:
	mov edi, eax
	sub edi, edx
	sar edi
	add edi, edx
	movsxd r9, edi
	shl r9, 2
	lea r9, [r9 + 2*r9]
	mov r11d, dword ptr [rcx + r9 + 16]
	bswap r11d
	mov r10d, esi
	sub r10d, r11d
	jae .L74acd
	mov eax, edi
	jmp .L74ae0
.L74acd:
	mov edx, dword ptr [rcx + r9 + 20]
	bswap edx
	cmp edx, esi
	jae .L74bd9
	inc edi
	mov edx, edi
.L74ae0:
	cmp edx, eax
	jl .L74aa6
.L74ae4:
	xor eax, eax
	jmp .L74ca9
	xor eax, eax
	cmp esi, 65535
	jg .L74ca9
	movzx r8d, word ptr [rcx + 6]
	rol r8w, 8
	lea eax, [rdi + 14]
	movzx r9d, byte ptr [rdx + rdi + 12]
	movzx r10d, word ptr [rdx + rdi + 10]
	rol r10w, 8
	shl r9d, 8
	movzx r11d, byte ptr [rdx + rdi + 13]
	and r11d, -2
	or r11, r9
	add rax, rdx
	movzx r9d, word ptr [rax + r11]
	rol r9w, 8
	movzx r8d, r8w
	movzx r9d, r9w
	xor ebx, ebx
	cmp r9d, esi
	cmovg r11d, ebx
	add r11d, edi
	add r11d, 12
	test r10w, r10w
	je .L74bf2
	movzx ebx, word ptr [rcx + 8]
	rol bx, 8
.L74b5f:
	movzx ebx, bx
	shr ebx
	mov r14d, r11d
	add r14, rdx
	mov r9d, ebx
	and r9d, -2
	movzx r14d, word ptr [r9 + r14]
	rol r14w, 8
	movzx r14d, r14w
	cmp r14d, esi
	jl .L74b87
	xor r9d, r9d
.L74b87:
	add r9d, r11d
	mov r11d, r9d
	dec r10w
	jne .L74b5f
	jmp .L74bf5
	movzx eax, word ptr [rcx + 6]
	rol ax, 8
	movzx edi, ax
	xor eax, eax
	mov edx, esi
	sub edx, edi
	jb .L74ca9
	movzx r8d, word ptr [rcx + 8]
	rol r8w, 8
	movzx r8d, r8w
	add r8d, edi
	cmp r8d, esi
	jbe .L74ca9
	add edx, edx
	movzx eax, word ptr [rcx + rdx + 10]
	rol ax, 8
	movzx eax, ax
	jmp .L74ca9
.L74bd9:
	xor eax, eax
	cmp r8w, 12
	mov ecx, dword ptr [rcx + r9 + 24]
	bswap ecx
	cmove eax, r10d
	add eax, ecx
	jmp .L74ca9
.L74bf2:
	mov r9d, r11d
.L74bf5:
	sub r9d, edi
	add r9d, 131060
	mov r10d, r8d
	and r10d, -2
	add r10, rcx
	add r10, 14
	and r9d, 131070
	movzx r10d, word ptr [r9 + r10 + 2]
	rol r10w, 8
	movzx ebx, r10w
	xor r10d, r10d
	mov r11d, esi
	sub r11d, ebx
	jl .L74ca5
	movzx eax, word ptr [rax + r9]
	rol ax, 8
	movzx eax, ax
	cmp eax, esi
	jl .L74ca5
	shr r8d
	add rcx, 14
	lea eax, [r8 + r8]
	lea rax, [rax + 2*rax]
	lea r10, [rcx + rax]
	movzx ebx, word ptr [r9 + r10 + 2]
	rol bx, 8
	mov r8d, r8d
	lea rcx, [rcx + 4*r8]
	movzx r10d, word ptr [r9 + rcx + 2]
	rol r10w, 8
	test bx, bx
	je .L74ca2
	movzx ecx, bx
	add rdx, rcx
	add r11d, r11d
	movsxd rcx, r11d
	add rdx, rdi
	add rdx, rax
	add rdx, rcx
	movzx eax, word ptr [r9 + rdx + 16]
	rol ax, 8
	add r10d, eax
	xor ecx, ecx
	test ax, ax
	cmovne ecx, r10d
	mov r10d, ecx
	jmp .L74ca5
.L74ca2:
	add r10d, esi
.L74ca5:
	movzx eax, r10w
.L74ca9:
	pop rbx
	pop r14
	pop rbp
	ret
.L74cae:
	lea rdi, [rip + aStbttFindglyph]
	lea rsi, [rip + aPortPeRefStbSt]
	lea rcx, [rip + a0]
	mov edx, 1631
	call call_abort
	lea rdi, [rip + aStbttFindglyph]
	lea rsi, [rip + aPortPeRefStbSt]
	lea rcx, [rip + a0]
	mov edx, 1544
	call call_abort
	.size stbtt_FindGlyphIndex, . - stbtt_FindGlyphIndex
.endif

// Returns where a glyph's data starts.
.ifndef FROM_C_stbtt__GetGlyfOffset
	.section .text.stbtt__GetGlyfOffset,"ax",@progbits
	.globl stbtt__GetGlyfOffset
	.type stbtt__GetGlyfOffset,@function
stbtt__GetGlyfOffset:
	cmp dword ptr [rdi + 84], 0
	.byte 0x75,0x60
	mov eax, 4294967295
	cmp dword ptr [rdi + 20], esi
	jle .L74d51
	mov r8d, dword ptr [rdi + 68]
	cmp r8d, 1
	jg .L74d51
	movsxd rdx, dword ptr [rdi + 24]
	add rdx, qword ptr [rdi + 8]
	mov ecx, dword ptr [rdi + 32]
	movsxd rsi, esi
	test r8d, r8d
	je .L74d26
	mov eax, dword ptr [rdx + 4*rsi]
	mov edx, dword ptr [rdx + 4*rsi + 4]
	bswap eax
	bswap edx
	jmp .L74d45
.L74d26:
	movzx eax, byte ptr [rdx + 2*rsi]
	movzx edi, byte ptr [rdx + 2*rsi + 1]
	shl eax, 9
	lea eax, [rax + 2*rdi]
	movzx edi, byte ptr [rdx + 2*rsi + 2]
	movzx edx, byte ptr [rdx + 2*rsi + 3]
	shl edi, 9
	lea edx, [rdi + 2*rdx]
.L74d45:
	add ecx, eax
	cmp eax, edx
	mov eax, 4294967295
	cmovne eax, ecx
.L74d51:
	ret
	.size stbtt__GetGlyfOffset, . - stbtt__GetGlyfOffset
.endif

// Raises the assertion for a CFF font.
.ifndef FROM_C_stbtt__GetGlyfOffset_assert_fail
	.section .text.stbtt__GetGlyfOffset_assert_fail,"ax",@progbits
	.globl stbtt__GetGlyfOffset_assert_fail
	.type stbtt__GetGlyfOffset_assert_fail,@function
stbtt__GetGlyfOffset_assert_fail:
	push rbp
	mov rbp, rsp
	lea rdi, [rip + aStbttGetglyfof]
	lea rsi, [rip + aPortPeRefStbSt]
	lea rcx, [rip + aInfoCffSize]
	mov edx, 1653
	call call_abort
	.size stbtt__GetGlyfOffset_assert_fail, . - stbtt__GetGlyfOffset_assert_fail
.endif

// Interprets a CFF glyph program.
.ifndef FROM_C_stbtt__run_charstring
	.section .text.stbtt__run_charstring,"ax",@progbits
	.globl stbtt__run_charstring
	.type stbtt__run_charstring,@function
stbtt__run_charstring:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 552
	mov rbx, rdx
	mov edx, esi
	mov rcx, rdi
	mov r13, qword ptr [rdi + 120]
	mov rax, qword ptr [rdi + 128]
	mov qword ptr [rbp - 392], rax
	mov rdi, qword ptr [rdi + 88]
	mov qword ptr [rbp - 104], rcx
	mov rsi, qword ptr [rcx + 96]
	mov qword ptr [rbp - 184], rdx
	call stbtt__cff_index_get
	mov qword ptr [rbp - 64], rax
	mov qword ptr [rbp - 56], rdx
	mov r10, rdx
	shr r10, 32
	xor eax, eax
	cmp edx, r10d
	jge .L75aa7
	mov rcx, qword ptr [rbp - 184]
	inc ecx
	mov qword ptr [rbp - 424], rcx
	mov rcx, qword ptr [rbp - 104]
	add rcx, 112
	mov qword ptr [rbp - 432], rcx
	mov dword ptr [rbp - 44], 1
	lea r12, [rip + jpt_74E40]
	xor ecx, ecx
	mov qword ptr [rbp - 120], rcx
	xor ecx, ecx
	mov qword ptr [rbp - 112], rcx
	xor r15d, r15d
	mov dword ptr [rbp - 72], 0
.L74e18:
	mov rsi, qword ptr [rbp - 64]
	movsxd rdi, edx
	lea rcx, [rdi + 1]
	mov dword ptr [rbp - 56], ecx
	movzx r14d, byte ptr [rsi + rdi]
	mov edi, r14d
	dec edi
	cmp edi, 30
	ja .L75289
	movsxd rdi, dword ptr [r12 + 4*rdi]
	add rdi, r12
	jmp rdi
	mov eax, r15d
	shr eax, 31
	add eax, r15d
	sar eax
	mov rcx, qword ptr [rbp - 120]
	add ecx, eax
	mov qword ptr [rbp - 120], rcx
	jmp .L754da
	cmp dword ptr [rbp - 44], 0
	je .L754a6
	mov edx, r15d
	shr edx, 31
	add edx, r15d
	sar edx
	mov rsi, qword ptr [rbp - 120]
	add esi, edx
	mov rdx, rsi
	jmp .L754aa
	cmp r15d, 4
	jl .L75aa5
	mov r12d, r15d
	and r12d, 1
	lea eax, [r12 + 3]
	cmp eax, r15d
	jae .L74f0f
	xorps xmm1, xmm1
	test r12d, r12d
	je .L74eaa
	movss xmm1, dword ptr [rbp - 384]
.L74eaa:
	lea eax, [r12 + 3]
	movss xmm7, dword ptr [rbp + 4*r12 - 384]
	movss xmm2, dword ptr [rbp + 4*r12 - 380]
	movss xmm3, dword ptr [rbp + 4*r12 - 376]
	movss xmm6, dword ptr [rbp + 4*rax - 384]
	cmp r14b, 27
	jne .L74eea
	xorps xmm5, xmm5
	mov rdi, rbx
	movaps xmm0, xmm7
	movaps xmm4, xmm6
	jmp .L74ef9
.L74eea:
	xorps xmm4, xmm4
	mov rdi, rbx
	movaps xmm0, xmm1
	movaps xmm1, xmm7
	movaps xmm5, xmm6
.L74ef9:
	call stbtt__csctx_rccurve_to
	add r12, 4
	lea eax, [r12 + 3]
	xorps xmm1, xmm1
	cmp eax, r15d
	jl .L74eaa
.L74f0f:
	xor r15d, r15d
	jmp .L75078
	mov rax, qword ptr [rbp - 112]
	test eax, eax
	jle .L75aa5
	dec eax
	mov qword ptr [rbp - 112], rax
	shl rax, 4
	movups xmm0, xmmword ptr [rbp + rax - 592]
	movaps xmmword ptr [rbp - 64], xmm0
	jmp .L754dd
	xor r14d, r14d
	mov eax, 0
	cmp r15d, 4
	jge .L759e2
	jmp .L75aa7
	xor eax, eax
	cmp r15d, 8
	jl .L75aa7
	mov qword ptr [rbp - 96], r13
	lea r13d, [r15 - 2]
	add r13, -11
	mov r14, -6
.L74f74:
	movss xmm0, dword ptr [rbp + 4*r14 - 360]
	movss xmm1, dword ptr [rbp + 4*r14 - 356]
	movss xmm2, dword ptr [rbp + 4*r14 - 352]
	movss xmm3, dword ptr [rbp + 4*r14 - 348]
	movss xmm4, dword ptr [rbp + 4*r14 - 344]
	movss xmm5, dword ptr [rbp + 4*r14 - 340]
	mov rdi, rbx
	call stbtt__csctx_rccurve_to
	add r14, 6
	cmp r14, r13
	jl .L74f74
	lea eax, [r14 + 7]
	cmp eax, r15d
	mov r13, qword ptr [rbp - 96]
	mov eax, 0
	jge .L75aa7
	movsd xmm0, qword ptr [rbp + 4*r14 - 360]
	movsd xmm1, qword ptr [rbx + 16]
	addps xmm1, xmm0
	cvttss2si edx, xmm1
	movlps qword ptr [rbx + 16], xmm1
	movshdup xmm0, xmm1
	cvttss2si ecx, xmm0
	xor r15d, r15d
	mov rdi, rbx
	mov esi, 2
	xor r8d, r8d
	xor r9d, r9d
	push r15
	push r15
	call stbtt__csctx_v
	add rsp, 16
	jmp .L754dd
	cmp r15d, 2
	jl .L75aa5
	mov r14d, r15d
	mov r12d, 1
.L7502f:
	movsd xmm0, qword ptr [rbp + 4*r12 - 388]
	movsd xmm1, qword ptr [rbx + 16]
	addps xmm1, xmm0
	cvttss2si edx, xmm1
	movlps qword ptr [rbx + 16], xmm1
	movshdup xmm0, xmm1
	cvttss2si ecx, xmm0
	xor r15d, r15d
	mov rdi, rbx
	mov esi, 2
	xor r8d, r8d
	xor r9d, r9d
	push r15
	push r15
	call stbtt__csctx_v
	add rsp, 16
	add r12, 2
	cmp r12, r14
	jb .L7502f
.L75078:
	lea r12, [rip + jpt_74E40]
	jmp .L754dd
	xor eax, eax
	cmp ecx, r10d
	jge .L75aa7
	add edx, 2
	mov dword ptr [rbp - 56], edx
	movzx edx, byte ptr [rsi + rcx]
	add edx, -34
	cmp edx, 3
	ja .L75aa7
	lea rcx, [rip + jpt_750B3]
	movsxd rdx, dword ptr [rcx + 4*rdx]
	add rdx, rcx
	jmp rdx
	cmp r15d, 7
	jl .L75aa7
	movss xmm0, dword ptr [rbp - 384]
	movss xmm2, dword ptr [rbp - 380]
	movss xmm3, dword ptr [rbp - 376]
	movaps xmmword ptr [rbp - 144], xmm3
	movss xmm4, dword ptr [rbp - 372]
	movss xmm1, dword ptr [rbp - 368]
	movss dword ptr [rbp - 176], xmm1
	movss xmm1, dword ptr [rbp - 364]
	movss dword ptr [rbp - 160], xmm1
	movss xmm1, dword ptr [rbp - 360]
	movss dword ptr [rbp - 96], xmm1
	xorps xmm1, xmm1
	xorps xmm5, xmm5
	mov rdi, rbx
	call stbtt__csctx_rccurve_to
	movaps xmm3, xmmword ptr [rbp - 144]
	xorps xmm3, xmmword ptr [rip + block_16c1e0]
	xorps xmm1, xmm1
	xorps xmm5, xmm5
	mov rdi, rbx
	movss xmm0, dword ptr [rbp - 176]
	movss xmm2, dword ptr [rbp - 160]
	movss xmm4, dword ptr [rbp - 96]
	jmp .L75236
	xor r14d, r14d
	mov eax, 0
	cmp r15d, 4
	jge .L75a41
	jmp .L75aa7
	xor eax, eax
	cmp r15d, 8
	jl .L75aa7
	mov qword ptr [rbp - 96], r13
	lea r14d, [r15 - 6]
	mov esi, 2
	xor r12d, r12d
.L75185:
	mov r13, rsi
	movsd xmm0, qword ptr [rbp + 4*rsi - 392]
	movsd xmm1, qword ptr [rbx + 16]
	addps xmm1, xmm0
	cvttss2si edx, xmm1
	movlps qword ptr [rbx + 16], xmm1
	movshdup xmm0, xmm1
	cvttss2si ecx, xmm0
	mov rdi, rbx
	mov esi, 2
	xor r8d, r8d
	xor r9d, r9d
	push r12
	push r12
	call stbtt__csctx_v
	add rsp, 16
	lea rsi, [r13 + 2]
	inc r13
	cmp r13, r14
	jb .L75185
	lea rcx, [rsi + 3]
	cmp ecx, r15d
	lea r12, [rip + jpt_74E40]
	mov r13, qword ptr [rbp - 96]
	mov eax, 0
	jge .L75aa7
	movss xmm0, dword ptr [rbp + 4*rsi - 392]
	movss xmm1, dword ptr [rbp + 4*rsi - 388]
	mov edx, esi
	and edx, -2
	movss xmm2, dword ptr [rbp + 4*rdx - 384]
	lea edx, [rsi + 1]
	movss xmm3, dword ptr [rbp + 4*rdx - 384]
	add esi, 2
	and esi, -2
	movss xmm4, dword ptr [rbp + 4*rsi - 384]
	mov eax, ecx
	movss xmm5, dword ptr [rbp + 4*rax - 384]
	mov rdi, rbx
.L75236:
	call stbtt__csctx_rccurve_to
	jmp .L754da
	test r15d, r15d
	jle .L75aa5
	dec r15d
	movss xmm0, dword ptr [rbp + 4*r15 - 384]
	xorps xmm1, xmm1
	jmp .L75310
	xor eax, eax
	test r15d, r15d
	jg .L75935
	jmp .L75aa7
	xor eax, eax
	test r15d, r15d
	jg .L75988
	jmp .L75aa7
	mov eax, dword ptr [rbp - 72]
	mov dword ptr [rbp - 96], eax
	jmp .L7581b
.L75289:
	xor eax, eax
	cmp r14b, 31
	ja .L7529b
	cmp r14b, 28
	jne .L75aa7
.L7529b:
	cmp r14b, -1
	je .L754f2
	test edx, edx
	js .L75ac8
	cmp r10d, edx
	jl .L75ac8
	mov dword ptr [rbp - 56], edx
	lea rdi, [rbp - 64]
	call stbtt__cff_int
	cwde
	xorps xmm0, xmm0
	cvtsi2ss xmm0, eax
	xor eax, eax
	jmp .L75530
	cmp r15d, 2
	jl .L75aa5
	lea eax, [r15 - 2]
	movss xmm0, dword ptr [rbp + 4*rax - 384]
	dec r15d
	movss xmm1, dword ptr [rbp + 4*r15 - 384]
	jmp .L75310
	test r15d, r15d
	jle .L75aa5
	dec r15d
	movss xmm1, dword ptr [rbp + 4*r15 - 384]
	xorps xmm0, xmm0
.L75310:
	mov rdi, rbx
	call stbtt__csctx_rline_to
	jmp .L754d3
	mov dword ptr [rbp - 96], 1
	cmp dword ptr [rbp - 72], 0
	jne .L7581b
	mov rax, qword ptr [rbp - 104]
	mov eax, dword ptr [rax + 164]
	test eax, eax
	je .L7581b
	js .L75ac8
	mov rcx, qword ptr [rbp - 104]
	mov rcx, qword ptr [rcx + 152]
	movzx esi, byte ptr [rcx]
	test esi, esi
	je .L757ba
	mov r13d, 0
	mov edx, 0
	cmp esi, 3
	jne .L75814
	xor esi, esi
	mov edx, 1
	mov edi, 2
.L7537c:
	cmp edx, eax
	jge .L7538b
	movsxd r8, edx
	inc edx
	mov r8b, byte ptr [rcx + r8]
	jmp .L7538e
.L7538b:
	xor r8d, r8d
.L7538e:
	mov r9d, esi
	shl r9d, 8
	movzx esi, r8b
	or esi, r9d
	dec edi
	jne .L7537c
	xor edi, edi
	mov r8d, 2
.L753a8:
	cmp edx, eax
	jge .L753b7
	movsxd r9, edx
	inc edx
	mov r9b, byte ptr [rcx + r9]
	jmp .L753ba
.L753b7:
	xor r9d, r9d
.L753ba:
	mov r10d, edi
	shl r10d, 8
	movzx edi, r9b
	or edi, r10d
	dec r8d
	jne .L753a8
	test esi, esi
	jle .L7543a
	xor r8d, r8d
.L753d4:
	mov r10d, edi
	xor edi, edi
	cmp edx, eax
	jge .L753e8
	movsxd r9, edx
	inc edx
	mov r9b, byte ptr [rcx + r9]
	jmp .L753eb
.L753e8:
	xor r9d, r9d
.L753eb:
	mov r11d, 2
.L753f1:
	cmp edx, eax
	jge .L75400
	movsxd r12, edx
	inc edx
	mov r12b, byte ptr [rcx + r12]
	jmp .L75403
.L75400:
	xor r12d, r12d
.L75403:
	mov r13d, edi
	shl r13d, 8
	movzx edi, r12b
	or edi, r13d
	dec r11d
	jne .L753f1
	cmp r10d, dword ptr [rbp - 184]
	jg .L7542b
	cmp edi, dword ptr [rbp - 184]
	jg .L757d6
.L7542b:
	inc r8d
	cmp r8d, esi
	lea r12, [rip + jpt_74E40]
	jne .L753d4
.L7543a:
	xor r13d, r13d
	xor edx, edx
	jmp .L75814
	cmp r15d, 6
	jl .L75aa5
	mov r14d, r15d
	mov r15d, 5
.L75457:
	movss xmm0, dword ptr [rbp + 4*r15 - 404]
	movss xmm1, dword ptr [rbp + 4*r15 - 400]
	movss xmm2, dword ptr [rbp + 4*r15 - 396]
	movss xmm3, dword ptr [rbp + 4*r15 - 392]
	movss xmm4, dword ptr [rbp + 4*r15 - 388]
	movss xmm5, dword ptr [rbp + 4*r15 - 384]
	mov rdi, rbx
	call stbtt__csctx_rccurve_to
	add r15, 6
	cmp r15, r14
	jb .L75457
	jmp .L754da
.L754a6:
	mov rdx, qword ptr [rbp - 120]
.L754aa:
	lea esi, [rdx + 7]
	mov rdi, rdx
	mov qword ptr [rbp - 120], rdx
	add edx, 14
	test esi, esi
	cmovns edx, esi
	sar edx, 3
	add edx, ecx
	js .L75ac8
	cmp r10d, edx
	jl .L75ac8
	mov dword ptr [rbp - 56], edx
.L754d3:
	mov dword ptr [rbp - 44], 0
.L754da:
	xor r15d, r15d
.L754dd:
	mov edx, dword ptr [rbp - 56]
	mov r10d, dword ptr [rbp - 52]
	cmp edx, r10d
	jl .L74e18
	jmp .L75aa5
.L754f2:
	xor edx, edx
	mov edi, 4
.L754f9:
	cmp ecx, r10d
	jge .L75509
	movsxd r8, ecx
	inc ecx
	mov r8b, byte ptr [rsi + r8]
	jmp .L7550c
.L75509:
	xor r8d, r8d
.L7550c:
	mov r9d, edx
	shl r9d, 8
	movzx edx, r8b
	or edx, r9d
	dec edi
	jne .L754f9
	mov dword ptr [rbp - 56], ecx
	xorps xmm0, xmm0
	cvtsi2ss xmm0, edx
	mulss xmm0, dword ptr [rip + int_16c570]
.L75530:
	cmp r15d, 47
	jg .L75aa7
	movsxd rax, r15d
	inc r15d
	movss dword ptr [rbp + 4*rax - 384], xmm0
	jmp .L754dd
	cmp r15d, 9
	jl .L75aa7
	movss xmm0, dword ptr [rbp - 384]
	movss xmm6, dword ptr [rbp - 380]
	movaps xmmword ptr [rbp - 416], xmm6
	movss xmm2, dword ptr [rbp - 376]
	movss xmm3, dword ptr [rbp - 372]
	movss dword ptr [rbp - 68], xmm3
	movss xmm4, dword ptr [rbp - 368]
	movss xmm1, dword ptr [rbp - 364]
	movss dword ptr [rbp - 96], xmm1
	movss xmm1, dword ptr [rbp - 360]
	movss dword ptr [rbp - 176], xmm1
	movss xmm1, dword ptr [rbp - 356]
	movss dword ptr [rbp - 144], xmm1
	movss xmm1, dword ptr [rbp - 352]
	movss dword ptr [rbp - 160], xmm1
	xorps xmm5, xmm5
	mov rdi, rbx
	movaps xmm1, xmm6
	call stbtt__csctx_rccurve_to
	movaps xmm5, xmmword ptr [rbp - 416]
	addss xmm5, dword ptr [rbp - 68]
	movss xmm3, dword ptr [rbp - 144]
	addss xmm5, xmm3
	xorps xmm5, xmmword ptr [rip + block_16c1e0]
	xorps xmm1, xmm1
	mov rdi, rbx
	movss xmm0, dword ptr [rbp - 96]
	movss xmm2, dword ptr [rbp - 176]
	movss xmm4, dword ptr [rbp - 160]
	jmp .L75236
	cmp r15d, 11
	jl .L75aa7
	movss xmm1, dword ptr [rbp - 344]
	movsd xmm0, qword ptr [rbp - 384]
	movsd xmm2, qword ptr [rbp - 376]
	movsd xmm4, qword ptr [rbp - 368]
	movsd xmm6, qword ptr [rbp - 360]
	movsd xmm5, qword ptr [rbp - 352]
	movaps xmm3, xmm0
	addps xmm3, xmm2
	addps xmm3, xmm4
	movaps xmmword ptr [rbp - 176], xmm6
	addps xmm3, xmm6
	movaps xmmword ptr [rbp - 96], xmm5
	addps xmm3, xmm5
	movaps xmm5, xmm3
	andps xmm5, xmmword ptr [rip + block_16bde0]
	pshufd xmm6, xmm5, 245
	ucomiss xmm5, xmm6
	movaps xmm7, xmm1
	ja .L75688
	movaps xmm7, xmm3
	xorps xmm7, xmmword ptr [rip + block_16c1e0]
.L75688:
	movaps xmmword ptr [rbp - 144], xmm7
	movshdup xmm3, xmm3
	xorps xmm3, xmmword ptr [rip + block_16c1e0]
	cmpltss xmm6, xmm5
	andps xmm3, xmm6
	andnps xmm6, xmm1
	orps xmm6, xmm3
	movaps xmmword ptr [rbp - 160], xmm6
	movshdup xmm1, xmm0
	movshdup xmm3, xmm2
	movshdup xmm5, xmm4
	mov rdi, rbx
	call stbtt__csctx_rccurve_to
	movaps xmm0, xmmword ptr [rbp - 176]
	movshdup xmm1, xmm0
	movaps xmm2, xmmword ptr [rbp - 96]
	movshdup xmm3, xmm2
	mov rdi, rbx
	movaps xmm4, xmmword ptr [rbp - 144]
	movaps xmm5, xmmword ptr [rbp - 160]
	jmp .L75236
	cmp r15d, 13
	jl .L75aa7
	movss xmm0, dword ptr [rbp - 384]
	movss xmm1, dword ptr [rbp - 380]
	movss xmm2, dword ptr [rbp - 376]
	movss xmm3, dword ptr [rbp - 372]
	movss xmm4, dword ptr [rbp - 368]
	movss xmm5, dword ptr [rbp - 364]
	movss xmm6, dword ptr [rbp - 360]
	movss dword ptr [rbp - 96], xmm6
	movss xmm6, dword ptr [rbp - 356]
	movss dword ptr [rbp - 176], xmm6
	movss xmm6, dword ptr [rbp - 352]
	movss dword ptr [rbp - 160], xmm6
	movss xmm6, dword ptr [rbp - 348]
	movss dword ptr [rbp - 144], xmm6
	movss xmm6, dword ptr [rbp - 344]
	movss dword ptr [rbp - 416], xmm6
	movss xmm6, dword ptr [rbp - 340]
	movss dword ptr [rbp - 68], xmm6
	mov rdi, rbx
	call stbtt__csctx_rccurve_to
	mov rdi, rbx
	movss xmm0, dword ptr [rbp - 96]
	movss xmm1, dword ptr [rbp - 176]
	movss xmm2, dword ptr [rbp - 160]
	movss xmm3, dword ptr [rbp - 144]
	movss xmm4, dword ptr [rbp - 416]
	movss xmm5, dword ptr [rbp - 68]
	jmp .L75236
.L757ba:
	mov rdx, qword ptr [rbp - 424]
	cmp edx, eax
	ja .L75ac8
	cmp edx, eax
	jae .L757d3
	mov r9b, byte ptr [rcx + rdx]
	jmp .L757d6
.L757d3:
	xor r9d, r9d
.L757d6:
	movzx edx, r9b
	mov rax, qword ptr [rbp - 104]
	mov r12, qword ptr [rax + 72]
	mov r13, qword ptr [rax + 80]
	mov rdi, qword ptr [rax + 136]
	mov rsi, qword ptr [rax + 144]
	call stbtt__cff_index_get
	mov rcx, rdx
	mov rdi, r12
	mov rsi, r13
	mov rdx, rax
	call stbtt__get_subrs
	mov r13, rax
	lea r12, [rip + jpt_74E40]
.L75814:
	mov qword ptr [rbp - 392], rdx
.L7581b:
	xor eax, eax
	test r15d, r15d
	mov rcx, qword ptr [rbp - 112]
	jle .L75aa7
	cmp ecx, 9
	jg .L75aa7
	dec r15d
	cvttss2si eax, dword ptr [rbp + 4*r15 - 384]
	mov rdx, qword ptr [rbp - 112]
	movsxd rcx, edx
	shl rcx, 4
	movaps xmm0, xmmword ptr [rbp - 64]
	movups xmmword ptr [rbp + rcx - 592], xmm0
	lea rcx, [rbp - 392]
	mov rdi, r13
	cmp r14b, 10
	je .L75876
	mov rcx, qword ptr [rbp - 104]
	mov rdi, qword ptr [rcx + 104]
	mov rcx, qword ptr [rbp - 432]
.L75876:
	mov r8, qword ptr [rcx]
	test r8, r8
	js .L75ac8
	inc edx
	mov qword ptr [rbp - 112], rdx
	mov rcx, r8
	shr rcx, 32
	xor esi, esi
	mov edx, 2
	xor r9d, r9d
.L75899:
	cmp esi, ecx
	jge .L758a8
	movsxd r10, esi
	inc esi
	mov r10b, byte ptr [rdi + r10]
	jmp .L758ab
.L758a8:
	xor r10d, r10d
.L758ab:
	mov r11d, r9d
	shl r11d, 8
	movzx r9d, r10b
	or r9d, r11d
	dec edx
	jne .L75899
	xor edx, edx
	cmp r9d, 1240
	setge dl
	shl edx, 10
	or edx, 107
	cmp r9d, 33900
	mov ecx, 32768
	cmovge edx, ecx
	add edx, eax
	js .L7590d
	mov eax, 0
	mov ecx, 0
	cmp edx, r9d
	jge .L75911
	movabs rax, 9223372032559808512
	and r8, rax
	mov esi, esi
	or rsi, r8
	call stbtt__cff_index_get
	mov rcx, rdx
	jmp .L75911
.L7590d:
	xor eax, eax
	xor ecx, ecx
.L75911:
	mov qword ptr [rbp - 64], rax
	mov qword ptr [rbp - 56], rcx
	shr rcx, 32
	je .L75aa5
	mov dword ptr [rbp - 56], 0
	mov eax, dword ptr [rbp - 96]
	mov dword ptr [rbp - 72], eax
	jmp .L754dd
.L75935:
	cmp eax, r15d
	jge .L754da
	movsxd rcx, eax
	movsd xmm0, qword ptr [rbx + 16]
	movss xmm1, dword ptr [rbp + 4*rcx - 384]
	addps xmm1, xmm0
	cvttss2si edx, xmm1
	movlps qword ptr [rbx + 16], xmm1
	movshdup xmm0, xmm1
	cvttss2si ecx, xmm0
	mov rdi, rbx
	mov esi, 2
	xor r8d, r8d
	xor r9d, r9d
	xor r10d, r10d
	push r10
	push r10
	mov r14d, eax
	call stbtt__csctx_v
	mov eax, r14d
	add rsp, 16
	inc eax
.L75988:
	cmp eax, r15d
	jge .L754da
	movsxd rcx, eax
	insertps xmm0, dword ptr [rbp + 4*rcx - 384], 29
	movsd xmm1, qword ptr [rbx + 16]
	addps xmm0, xmm1
	cvttss2si edx, xmm0
	movlps qword ptr [rbx + 16], xmm0
	movshdup xmm0, xmm0
	cvttss2si ecx, xmm0
	mov rdi, rbx
	mov esi, 2
	xor r8d, r8d
	xor r9d, r9d
	xor r10d, r10d
	push r10
	push r10
	mov r14d, eax
	call stbtt__csctx_v
	mov eax, r14d
	add rsp, 16
	inc eax
	jmp .L75935
.L759e2:
	lea eax, [r14 + 3]
	cmp eax, r15d
	jge .L754da
	movsxd rcx, r14d
	movss xmm1, dword ptr [rbp + 4*rcx - 384]
	movss xmm2, dword ptr [rbp + 4*rcx - 380]
	movss xmm3, dword ptr [rbp + 4*rcx - 376]
	cdqe
	movss xmm4, dword ptr [rbp + 4*rax - 384]
	mov eax, r15d
	sub eax, r14d
	add r14d, 4
	xorps xmm5, xmm5
	cmp eax, 5
	jne .L75a36
	movsxd rax, r14d
	movss xmm5, dword ptr [rbp + 4*rax - 384]
.L75a36:
	xorps xmm0, xmm0
	mov rdi, rbx
	call stbtt__csctx_rccurve_to
.L75a41:
	lea eax, [r14 + 3]
	cmp eax, r15d
	jge .L754da
	movsxd rcx, r14d
	movss xmm0, dword ptr [rbp + 4*rcx - 384]
	movss xmm2, dword ptr [rbp + 4*rcx - 380]
	movss xmm3, dword ptr [rbp + 4*rcx - 376]
	mov ecx, r15d
	sub ecx, r14d
	add r14d, 4
	xorps xmm4, xmm4
	cmp ecx, 5
	jne .L75a8a
	movsxd rcx, r14d
	movss xmm4, dword ptr [rbp + 4*rcx - 384]
.L75a8a:
	cdqe
	movss xmm5, dword ptr [rbp + 4*rax - 384]
	xorps xmm1, xmm1
	mov rdi, rbx
	call stbtt__csctx_rccurve_to
	jmp .L759e2
.L75aa5:
	xor eax, eax
.L75aa7:
	add rsp, 552
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	mov rdi, rbx
	call stbtt__csctx_close_shape
	mov eax, 1
	jmp .L75aa7
.L75ac8:
	lea rdi, [rip + aStbttBufSeek]
	lea rsi, [rip + aPortPeRefStbSt]
	lea rcx, [rip + aOBSizeO0]
	mov edx, 1169
	call call_abort
	.size stbtt__run_charstring, . - stbtt__run_charstring
.endif

// Adds a relative line to the outline.
.ifndef FROM_C_stbtt__csctx_rline_to
	.section .text.stbtt__csctx_rline_to,"ax",@progbits
	.globl stbtt__csctx_rline_to
	.type stbtt__csctx_rline_to,@function
stbtt__csctx_rline_to:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 40
	movaps xmmword ptr [rbp - 48], xmm1
	movaps xmmword ptr [rbp - 32], xmm0
	mov rbx, rdi
	call stbtt__csctx_close_shape
	movsd xmm0, qword ptr [rbx + 16]
	movaps xmm2, xmmword ptr [rbp - 32]
	insertps xmm2, dword ptr [rbp - 48], 16
	addps xmm2, xmm0
	movshdup xmm0, xmm2
	movddup xmm1, xmm2
	movupd xmmword ptr [rbx + 8], xmm1
	cvttss2si edx, xmm2
	cvttss2si ecx, xmm0
	xor eax, eax
	mov rdi, rbx
	mov esi, 1
	xor r8d, r8d
	xor r9d, r9d
	push rax
	push rax
	call stbtt__csctx_v
	add rsp, 56
	pop rbx
	pop rbp
	ret
	.size stbtt__csctx_rline_to, . - stbtt__csctx_rline_to
.endif

// Adds a relative cubic curve to the outline.
.ifndef FROM_C_stbtt__csctx_rccurve_to
	.section .text.stbtt__csctx_rccurve_to,"ax",@progbits
	.globl stbtt__csctx_rccurve_to
	.type stbtt__csctx_rccurve_to,@function
stbtt__csctx_rccurve_to:
	push rbp
	mov rbp, rsp
	movsd xmm6, qword ptr [rdi + 16]
	insertps xmm0, xmm1, 16
	addps xmm0, xmm6
	insertps xmm2, xmm3, 16
	addps xmm2, xmm0
	insertps xmm4, xmm5, 16
	addps xmm4, xmm2
	cvttss2si edx, xmm4
	movshdup xmm1, xmm4
	cvttss2si ecx, xmm1
	cvttss2si r8d, xmm0
	movshdup xmm0, xmm0
	cvttss2si r9d, xmm0
	cvttss2si eax, xmm2
	movlps qword ptr [rdi + 16], xmm4
	movshdup xmm0, xmm2
	cvttss2si r10d, xmm0
	mov esi, 4
	push r10
	push rax
	call stbtt__csctx_v
	add rsp, 16
	pop rbp
	ret
	.size stbtt__csctx_rccurve_to, . - stbtt__csctx_rccurve_to
.endif

// Closes the current contour if it is open.
.ifndef FROM_C_stbtt__csctx_close_shape
	.section .text.stbtt__csctx_close_shape,"ax",@progbits
	.globl stbtt__csctx_close_shape
	.type stbtt__csctx_close_shape,@function
stbtt__csctx_close_shape:
	movss xmm0, dword ptr [rdi + 8]
	movss xmm1, dword ptr [rdi + 12]
	ucomiss xmm0, dword ptr [rdi + 16]
	.byte 0x75,0x0a
	.byte 0x7a,0x08
	ucomiss xmm1, dword ptr [rdi + 20]
	.byte 0x75,0x02
	.byte 0x7b,0x25
	.size stbtt__csctx_close_shape, . - stbtt__csctx_close_shape
.endif

// Adds the closing line back to the first point.
.ifndef FROM_C_stbtt__csctx_close_shape_line
	.section .text.stbtt__csctx_close_shape_line,"ax",@progbits
	.globl stbtt__csctx_close_shape_line
	.type stbtt__csctx_close_shape_line,@function
stbtt__csctx_close_shape_line:
	push rbp
	mov rbp, rsp
	cvttss2si edx, xmm0
	cvttss2si ecx, xmm1
	xor eax, eax
	mov esi, 2
	xor r8d, r8d
	xor r9d, r9d
	push rax
	push rax
	call stbtt__csctx_v
	add rsp, 16
	pop rbp
	.globl inside_75be7
inside_75be7:
	ret
	.size stbtt__csctx_close_shape_line, . - stbtt__csctx_close_shape_line
.endif

// Records one vertex or tracks bounds.
.ifndef FROM_C_stbtt__csctx_v
	.section .text.stbtt__csctx_v,"ax",@progbits
	.globl stbtt__csctx_v
	.type stbtt__csctx_v,@function
stbtt__csctx_v:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov r15d, r9d
	mov r13d, r8d
	mov r14d, esi
	mov rbx, rdi
	mov r8d, dword ptr [rbp + 24]
	mov r12d, dword ptr [rbp + 16]
	cmp dword ptr [rdi], 0
	je .L75c3f
	mov rdi, rbx
	mov esi, edx
	mov edx, ecx
	call stbtt__track_vertex
	cmp r14b, 4
	jne .L75c78
	mov rdi, rbx
	mov esi, r13d
	mov edx, r15d
	call stbtt__track_vertex
	mov rdi, rbx
	mov esi, r12d
	mov edx, dword ptr [rbp + 24]
	call stbtt__track_vertex
	jmp .L75c78
.L75c3f:
	mov rax, qword ptr [rbx + 40]
	movsxd rsi, dword ptr [rbx + 48]
	lea rdi, [rsi + rsi]
	shl rsi, 4
	sub rsi, rdi
	mov byte ptr [rax + rsi + 12], r14b
	mov word ptr [rax + rsi], dx
	mov word ptr [rax + rsi + 2], cx
	mov word ptr [rax + rsi + 4], r13w
	mov word ptr [rax + rsi + 6], r15w
	mov word ptr [rax + rsi + 8], r12w
	mov word ptr [rax + rsi + 10], r8w
.L75c78:
	inc dword ptr [rbx + 48]
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size stbtt__csctx_v, . - stbtt__csctx_v
.endif

// Widens the bounding box to a point.
.ifndef FROM_C_stbtt__track_vertex
	.section .text.stbtt__track_vertex,"ax",@progbits
	.globl stbtt__track_vertex
	.type stbtt__track_vertex,@function
stbtt__track_vertex:
	push rbp
	mov rbp, rsp
	cmp dword ptr [rdi + 28], esi
	jl .L75c99
	cmp dword ptr [rdi + 4], 0
	jne .L75c9c
.L75c99:
	mov dword ptr [rdi + 28], esi
.L75c9c:
	cmp dword ptr [rdi + 36], edx
	jl .L75ca7
	cmp dword ptr [rdi + 4], 0
	jne .L75caa
.L75ca7:
	mov dword ptr [rdi + 36], edx
.L75caa:
	cmp dword ptr [rdi + 24], esi
	jg .L75cb5
	cmp dword ptr [rdi + 4], 0
	jne .L75cb8
.L75cb5:
	mov dword ptr [rdi + 24], esi
.L75cb8:
	cmp dword ptr [rdi + 32], edx
	jg .L75cc3
	cmp dword ptr [rdi + 4], 0
	jne .L75cc6
.L75cc3:
	mov dword ptr [rdi + 32], edx
.L75cc6:
	mov dword ptr [rdi + 4], 1
	pop rbp
	ret
	.size stbtt__track_vertex, . - stbtt__track_vertex
.endif

// Returns the vertex list of a glyph outline.
.ifndef FROM_C_stbtt_GetGlyphShape
	.section .text.stbtt_GetGlyphShape,"ax",@progbits
	.globl stbtt_GetGlyphShape
	.type stbtt_GetGlyphShape,@function
stbtt_GetGlyphShape:
.L75ccf:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 248
	mov r15, rdx
	mov ebx, esi
	mov r12, rdi
	cmp dword ptr [rdi + 84], 0
	je .L75db1
	xorps xmm0, xmm0
	lea rdx, [rbp - 288]
	movaps xmmword ptr [rdx], xmm0
	movaps xmmword ptr [rdx + 32], xmm0
	movaps xmmword ptr [rdx + 16], xmm0
	xor r13d, r13d
	mov qword ptr [rdx + 48], r13
	mov dword ptr [rdx], 1
	mov qword ptr [rbp - 176], r13
	movaps xmmword ptr [rbp - 192], xmm0
	movaps xmmword ptr [rbp - 208], xmm0
	movaps xmmword ptr [rbp - 224], xmm0
	mov rdi, r12
	mov esi, ebx
	call stbtt__run_charstring
	test eax, eax
	je .L75da5
	movsxd r14, dword ptr [rbp - 240]
	mov rdi, r14
	shl rdi, 4
	sub rdi, r14
	sub rdi, r14
	call malloc
	mov qword ptr [r15], rax
	lea rdx, [rbp - 224]
	mov qword ptr [rdx + 40], rax
	mov rdi, r12
	mov esi, ebx
	call stbtt__run_charstring
	test eax, eax
	je .L75da5
	mov r13d, r14d
	cmp dword ptr [rbp - 176], r14d
	je .L765fe
	lea rdi, [rip + aStbttGetglyphs]
	lea rsi, [rip + aPortPeRefStbSt]
	lea rcx, [rip + aOutputCtxNumVe]
	mov edx, 2336
	call call_abort
.L75da5:
	mov qword ptr [r15], 0
	jmp .L765fe
.L75db1:
	mov r14, qword ptr [r12 + 8]
	mov rdi, r12
	mov esi, ebx
	call stbtt__GetGlyfOffset
	mov qword ptr [r15], 0
	xor r13d, r13d
	test eax, eax
	js .L765fe
	mov eax, eax
	lea rdx, [r14 + rax]
	movzx eax, word ptr [r14 + rax]
	rol ax, 8
	test ax, ax
	mov qword ptr [rbp - 168], r15
	jle .L76278
	movzx eax, ax
	lea r15d, [rax + rax]
	movzx r12d, byte ptr [rdx + r15 + 10]
	movzx ecx, byte ptr [rdx + r15 + 11]
	mov qword ptr [rbp - 80], rcx
	movzx ebx, byte ptr [rdx + r15 + 8]
	shl ebx, 8
	movzx ecx, byte ptr [rdx + r15 + 9]
	mov qword ptr [rbp - 48], rcx
	add ecx, ebx
	mov qword ptr [rbp - 160], rcx
	lea edi, [rcx + 2*rax]
	lea eax, [rdi + rdi]
	shl edi, 4
	sub edi, eax
	add edi, 14
	mov r14, rdx
	call malloc
	test rax, rax
	je .L765fe
	lea rcx, [r14 + r15]
	add rcx, 10
	add r14, 10
	mov qword ptr [rbp - 144], r14
	shl r12d, 8
	add r12, qword ptr [rbp - 80]
	add r12, rcx
	add r12, 2
	movzx ecx, r15w
	lea rdx, [rcx + rcx]
	mov esi, ecx
	shl esi, 4
	sub rsi, rdx
	mov qword ptr [rbp - 80], rax
	lea rdi, [rsi + rax]
	add rdi, 12
	mov rax, qword ptr [rbp - 48]
	lea esi, [rbx + rax]
	mov r14, rbx
	lea r8d, [rbx + rax]
	inc r8d
	shl r8d, 4
	lea r9, [2*rsi + 2]
	sub r8, r9
	xor r9d, r9d
	xor r10d, r10d
	xor r11d, r11d
	mov r13, r15
.L75ead:
	test r11b, r11b
	je .L75eb7
	dec r11b
	jmp .L75ed2
.L75eb7:
	mov r10b, byte ptr [r12]
	test r10b, 8
	jne .L75ec9
	inc r12
	xor r11d, r11d
	jmp .L75ed2
.L75ec9:
	mov r11b, byte ptr [r12 + 1]
	add r12, 2
.L75ed2:
	mov byte ptr [rdi + r9], r10b
	add r9, 14
	cmp r8, r9
	jne .L75ead
	mov edi, ecx
	shl edi, 4
	sub rdi, rdx
	add rdi, qword ptr [rbp - 80]
	mov rbx, r14
	lea r8d, [r14 + rax]
	inc r8d
	shl r8d, 4
	lea r9, [2*rsi + 2]
	sub r8, r9
	xor r9d, r9d
	xor r10d, r10d
.L75f0a:
	movzx r11d, byte ptr [rdi + r9 + 12]
	test r11b, 2
	jne .L75f2f
	test r11b, 16
	jne .L75f48
	movzx r11d, word ptr [r12]
	rol r11w, 8
	add r10d, r11d
	add r12, 2
	jmp .L75f48
.L75f2f:
	movzx r14d, byte ptr [r12]
	inc r12
	mov r15d, r14d
	neg r15d
	test r11b, 16
	cmovne r15d, r14d
	add r10d, r15d
.L75f48:
	mov word ptr [rdi + r9], r10w
	add r9, 14
	cmp r8, r9
	jne .L75f0a
	shl ecx, 4
	sub rcx, rdx
	mov rdi, qword ptr [rbp - 80]
	add rcx, rdi
	add rcx, 12
	lea edx, [rbx + rax]
	inc edx
	shl edx, 4
	lea rsi, [2*rsi + 2]
	sub rdx, rsi
	xor esi, esi
	xor eax, eax
.L75f7e:
	movzx r8d, byte ptr [rcx + rsi]
	test r8b, 4
	jne .L75fa2
	test r8b, 32
	jne .L75fbf
	movzx r8d, word ptr [r12]
	rol r8w, 8
	add eax, r8d
	add r12, 2
	jmp .L75fbf
.L75fa2:
	movzx r9d, byte ptr [r12]
	inc r12
	mov r10d, r9d
	neg r10d
	test r8b, 32
	cmovne r10d, r9d
	add eax, r10d
	mov rdi, qword ptr [rbp - 80]
.L75fbf:
	mov word ptr [rcx + rsi - 10], ax
	add rsi, 14
	cmp rdx, rsi
	jne .L75f7e
	xor esi, esi
	xor r12d, r12d
	xor r11d, r11d
	xor eax, eax
	xor ecx, ecx
	mov qword ptr [rbp - 112], rcx
	xor ecx, ecx
	mov qword ptr [rbp - 128], rcx
	xor r9d, r9d
	xor r8d, r8d
	xor ecx, ecx
	mov qword ptr [rbp - 88], rcx
	xor ecx, ecx
	mov qword ptr [rbp - 56], rcx
	xor ecx, ecx
	xor edx, edx
	mov qword ptr [rbp - 96], r13
.L75ffd:
	mov qword ptr [rbp - 48], r11
	lea r10d, [r12 + r13]
	movsxd r13, r10d
	lea r10, [2*r13]
	shl r13, 4
	sub r13, r10
	mov r14b, byte ptr [rdi + r13 + 12]
	movzx r11d, word ptr [rdi + r13]
	movzx r10d, word ptr [rdi + r13 + 2]
	movsx ebx, r11w
	movsx r15d, r10w
	cmp eax, r12d
	jne .L760b0
	test r12d, r12d
	je .L76054
	mov rdi, qword ptr [rbp - 80]
	push qword ptr [rbp - 88]
	push qword ptr [rbp - 56]
	push qword ptr [rbp - 112]
	push qword ptr [rbp - 128]
	call stbtt__close_shape
	add rsp, 32
	mov esi, eax
.L76054:
	mov r11, qword ptr [rbp - 48]
	movsxd r11, r11d
	xor edx, edx
	test r14b, 1
	jne .L76141
	mov rax, qword ptr [rbp - 144]
	movzx eax, word ptr [rax + 2*r11]
	rol ax, 8
	movzx eax, ax
	cmp r12d, eax
	mov rdi, qword ptr [rbp - 80]
	jge .L7619d
	add r13, rdi
	movsx r8d, word ptr [r13 + 14]
	test byte ptr [r13 + 26], 1
	jne .L761e9
	add r8d, ebx
	sar r8d
	movsx r9d, word ptr [r13 + 16]
	add r9d, r15d
	sar r9d
	jmp .L761f1
.L760b0:
	test r14b, 1
	jne .L7615a
	test edx, edx
	mov r13, qword ptr [rbp - 96]
	je .L761af
	movsxd rdx, esi
	inc esi
	lea rdi, [rdx + rdx]
	shl rdx, 4
	sub rdx, rdi
	mov r14, qword ptr [rbp - 56]
	lea edi, [r14 + rbx]
	shr edi
	mov dword ptr [rbp - 132], r9d
	mov r9d, r8d
	mov r8d, ecx
	mov rcx, r13
	mov r13, qword ptr [rbp - 88]
	lea r10d, [r15 + r13]
	shr r10d
	mov r11, qword ptr [rbp - 80]
	mov byte ptr [r11 + rdx + 12], 3
	mov word ptr [r11 + rdx], di
	mov word ptr [r11 + rdx + 2], r10w
	mov rdi, r11
	mov word ptr [r11 + rdx + 4], r14w
	mov word ptr [r11 + rdx + 6], r13w
	mov r13, rcx
	mov ecx, r8d
	mov r8d, r9d
	mov r9d, dword ptr [rbp - 132]
	mov edx, 1
	mov qword ptr [rbp - 56], rbx
	mov qword ptr [rbp - 88], r15
	jmp .L761e3
.L76141:
	xor ecx, ecx
	mov r8d, ebx
	mov r9d, r15d
	mov rbx, qword ptr [rbp - 128]
	mov r15, qword ptr [rbp - 112]
	mov rdi, qword ptr [rbp - 80]
	jmp .L761f6
.L7615a:
	movsxd r15, esi
	lea rbx, [r15 + r15]
	shl r15, 4
	sub r15, rbx
	mov rdi, qword ptr [rbp - 80]
	lea rbx, [rdi + r15]
	lea r14, [rdi + r15]
	add r14, 12
	test edx, edx
	mov r13, qword ptr [rbp - 96]
	je .L761c2
	mov byte ptr [r14], 3
	mov word ptr [rbx], r11w
	mov word ptr [r14 - 10], r10w
	mov rdx, qword ptr [rbp - 56]
	mov word ptr [rdi + r15 + 4], dx
	mov rdx, qword ptr [rbp - 88]
	jmp .L761d9
.L7619d:
	xor ecx, ecx
	mov r8d, ebx
	mov r9d, r15d
	mov rbx, qword ptr [rbp - 128]
	mov r15, qword ptr [rbp - 112]
	jmp .L761f6
.L761af:
	mov edx, 1
	mov qword ptr [rbp - 56], rbx
	mov qword ptr [rbp - 88], r15
	mov rdi, qword ptr [rbp - 80]
	jmp .L761e3
.L761c2:
	mov byte ptr [r14], 2
	mov word ptr [rbx], r11w
	mov word ptr [r14 - 10], r10w
	mov word ptr [rdi + r15 + 4], 0
	xor edx, edx
.L761d9:
	mov word ptr [rdi + r15 + 6], dx
	inc esi
	xor edx, edx
.L761e3:
	mov r11, qword ptr [rbp - 48]
	jmp .L76242
.L761e9:
	movsx r9d, word ptr [r13 + 16]
	inc r12d
.L761f1:
	mov ecx, 1
.L761f6:
	movsxd rax, esi
	inc esi
	lea r10, [rax + rax]
	shl rax, 4
	sub rax, r10
	mov byte ptr [rdi + rax + 12], 1
	mov word ptr [rdi + rax], r8w
	mov word ptr [rdi + rax + 2], r9w
	mov dword ptr [rdi + rax + 4], 0
	mov rax, qword ptr [rbp - 144]
	movzx eax, word ptr [rax + 2*r11]
	rol ax, 8
	movzx eax, ax
	inc eax
	inc r11d
	mov qword ptr [rbp - 128], rbx
	mov qword ptr [rbp - 112], r15
	mov r13, qword ptr [rbp - 96]
.L76242:
	lea r10d, [r12 + 1]
	cmp r12d, dword ptr [rbp - 160]
	mov r12d, r10d
	jl .L75ffd
	push qword ptr [rbp - 88]
	push qword ptr [rbp - 56]
	push qword ptr [rbp - 112]
	push qword ptr [rbp - 128]
	call stbtt__close_shape
	mov rcx, qword ptr [rbp - 80]
	add rsp, 32
	mov r13d, eax
	jmp .L765f4
.L76278:
	js .L76284
	xor r13d, r13d
	xor ecx, ecx
	jmp .L765f4
.L76284:
	add rdx, 10
	xor r14d, r14d
	xor r15d, r15d
	mov qword ptr [rbp - 56], r12
.L76292:
	mov qword ptr [rbp - 288], 0
	movzx ebx, byte ptr [rdx + 1]
	test bl, 2
	je .L7662d
	mov al, byte ptr [rdx + 4]
	movzx eax, al
	movd xmm0, eax
	test bl, 1
	jne .L762d0
	pinsrb xmm0, byte ptr [rdx + 5], 1
	pmovsxbd xmm0, xmm0
	cvtdq2ps xmm0, xmm0
	mov r9d, 6
	jmp .L762f8
.L762d0:
	pinsrb xmm0, byte ptr [rdx + 6], 1
	movzx eax, byte ptr [rdx + 5]
	movd xmm1, eax
	pinsrb xmm1, byte ptr [rdx + 7], 1
	punpcklbw xmm1, xmm0
	pmovsxwd xmm0, xmm1
	cvtdq2ps xmm0, xmm0
	mov r9d, 8
.L762f8:
	add r9, rdx
	test bl, 8
	movaps xmmword ptr [rbp - 80], xmm0
	jne .L76329
	test bl, 64
	jne .L7635b
	test bl, bl
	js .L763a9
	mov qword ptr [rbp - 48], r9
	movss xmm2, dword ptr [rip + int_16c594]
	movaps xmm1, xmmword ptr [rip + block_16c170]
	jmp .L76430
.L76329:
	movzx eax, word ptr [r9]
	rol ax, 8
	cwde
	xorps xmm0, xmm0
	cvtsi2ss xmm0, eax
	mulss xmm0, dword ptr [rip + stb_truetype_int_16c6f0]
	add r9, 2
	mov qword ptr [rbp - 48], r9
	xorps xmm2, xmm2
	movss xmm2, xmm0
	insertps xmm1, xmm0, 29
	jmp .L76430
.L7635b:
	movzx eax, word ptr [r9]
	rol ax, 8
	cwde
	xorps xmm2, xmm2
	cvtsi2ss xmm2, eax
	movzx eax, word ptr [r9 + 2]
	movss xmm1, dword ptr [rip + stb_truetype_int_16c6f0]
	mulss xmm2, xmm1
	rol ax, 8
	cwde
	xorps xmm0, xmm0
	cvtsi2ss xmm0, eax
	mulss xmm0, xmm1
	insertps xmm1, xmm0, 29
	add r9, 4
	mov qword ptr [rbp - 48], r9
.if GAME_VERSION == 1002
	.byte 0x66,0x0f,0x3a,0x0c,0x15,0x6c,0x5c,0x0f,0x00,0x0e
.else
	.byte 0x66,0x0f,0x3a,0x0c,0x15,0x2c,0x5d,0x0f,0x00,0x0e
.endif
	jmp .L76430
.L763a9:
	movzx eax, byte ptr [r9 + 1]
	movzx ecx, byte ptr [r9 + 2]
	shl ecx, 8
	mov r8, rdx
	movzx edx, byte ptr [r9 + 6]
	shl edx, 8
	movzx esi, byte ptr [r9 + 4]
	movzx edi, byte ptr [r9]
	movd xmm0, edi
	pinsrw xmm0, esi, 1
	psllw xmm0, 8
	movd xmm1, eax
	pinsrb xmm1, byte ptr [r9 + 5], 2
	por xmm1, xmm0
	pmovsxwd xmm0, xmm1
	movd xmm1, ecx
	pinsrw xmm1, edx, 1
	mov rdx, r8
	cvtdq2ps xmm2, xmm0
	movzx eax, byte ptr [r9 + 7]
	movzx ecx, byte ptr [r9 + 3]
	movd xmm0, ecx
	pinsrw xmm0, eax, 1
	por xmm0, xmm1
	pmovsxwd xmm0, xmm0
	cvtdq2ps xmm1, xmm0
	movaps xmm0, xmmword ptr [rip + stb_truetype_block_16bd60]
	mulps xmm2, xmm0
	mulps xmm1, xmm0
	add r9, 8
	mov qword ptr [rbp - 48], r9
.L76430:
	mov al, byte ptr [rdx]
	movzx ecx, word ptr [rdx + 2]
	rol cx, 8
	movzx esi, cx
	movaps xmmword ptr [rbp - 128], xmm1
	movaps xmm0, xmm1
	mulps xmm0, xmm1
	and al, 24
	xor ecx, ecx
	cmp al, 8
	sete cl
	movaps xmmword ptr [rbp - 112], xmm2
	movaps xmm1, xmm2
	mulps xmm1, xmm2
	addps xmm1, xmm0
	sqrtps xmm1, xmm1
	movd xmm0, ecx
	pshufd xmm0, xmm0, 80
	pslld xmm0, 31
	movaps xmm2, xmmword ptr [rip + block_16b8d0]
	blendvps xmm2, xmm1, xmm0
	movaps xmmword ptr [rbp - 160], xmm2
	mov rdi, r12
	lea rdx, [rbp - 288]
	call .L75ccf
	test eax, eax
	jle .L7659d
	mov r13d, eax
	mov dword ptr [rbp - 96], ebx
	movaps xmm0, xmmword ptr [rbp - 80]
	mulps xmm0, xmmword ptr [rbp - 160]
	movddup xmm0, xmm0
	mov rbx, qword ptr [rbp - 288]
	mov r12d, eax
	movaps xmm4, xmmword ptr [rbp - 112]
	movaps xmm1, xmm4
	movaps xmm2, xmmword ptr [rbp - 128]
	shufps xmm1, xmm2, 0
	shufps xmm1, xmm1, 216
	shufps xmm4, xmm2, 85
	shufps xmm4, xmm4, 216
	lea rax, [r12 + r12]
	shl r12, 4
	sub r12, rax
	xor eax, eax
.L764df:
	movzx ecx, word ptr [rbx + rax]
	movd xmm2, ecx
	pinsrw xmm2, word ptr [rbx + rax + 4], 1
	pmovsxwd xmm2, xmm2
	cvtdq2ps xmm2, xmm2
	unpcklps xmm2, xmm2
	movzx ecx, word ptr [rbx + rax + 2]
	movd xmm3, ecx
	pinsrw xmm3, word ptr [rbx + rax + 6], 1
	mulps xmm2, xmm1
	pmovsxwd xmm3, xmm3
	cvtdq2ps xmm3, xmm3
	unpcklps xmm3, xmm3
	mulps xmm3, xmm4
	addps xmm3, xmm2
	addps xmm3, xmm0
	cvttps2dq xmm2, xmm3
	packssdw xmm2, xmm2
	movq qword ptr [rbx + rax], xmm2
	add rax, 14
	cmp r12, rax
	jne .L764df
	add r13d, r15d
	movsxd rdi, r13d
	lea rax, [rdi + rdi]
	shl rdi, 4
	sub rdi, rax
	call malloc
	test rax, rax
	je .L76613
	mov rdi, rax
	test r15d, r15d
	mov qword ptr [rbp - 80], rax
	jle .L765a5
	test r14, r14
	je .L765a5
	mov r15d, r15d
	lea rax, [r15 + r15]
	shl r15, 4
	sub r15, rax
	mov rsi, r14
	mov rdx, r15
	mov qword ptr [rbp - 112], r14
	mov r14, rdi
	call memcpy_import
	mov rdi, r14
	mov r14, qword ptr [rbp - 112]
	add rdi, r15
	mov rsi, rbx
	mov rdx, r12
	call memcpy_import
	jmp .L765c6
.L7659d:
	mov r13d, r15d
	mov rcx, r14
	jmp .L765e7
.L765a5:
	movsxd rax, r15d
	lea rcx, [rax + rax]
	shl rax, 4
	sub rax, rcx
	add rdi, rax
	mov rsi, rbx
	mov rdx, r12
	call memcpy_import
	test r14, r14
	je .L765ce
.L765c6:
	mov rdi, r14
	call free
.L765ce:
	mov rdi, rbx
	call free
	mov rcx, qword ptr [rbp - 80]
	mov r14, rcx
	mov r15d, r13d
	mov r12, qword ptr [rbp - 56]
	mov ebx, dword ptr [rbp - 96]
.L765e7:
	mov rdx, qword ptr [rbp - 48]
	test bl, 32
	jne .L76292
.L765f4:
	mov rax, qword ptr [rbp - 168]
	mov qword ptr [rax], rcx
.L765fe:
	mov eax, r13d
	add rsp, 248
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L76613:
	test r14, r14
	je .L76620
	mov rdi, r14
	call free
.L76620:
	mov rdi, rbx
	call free
	xor r13d, r13d
	jmp .L765fe
.L7662d:
	lea rdi, [rip + aStbttGetglyphs_0]
	lea rsi, [rip + aPortPeRefStbSt]
	lea rcx, [rip + a0]
	mov edx, 1884
	call call_abort
	.size stbtt_GetGlyphShape, . - stbtt_GetGlyphShape
.endif

// Unsure: adds edge data when a new outline point differs from the last.
.ifndef FROM_C_add_outline_segment
	.section .text.add_outline_segment,"ax",@progbits
	.globl add_outline_segment
	.type add_outline_segment,@function
add_outline_segment:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov rbx, rdi
	mov rax, qword ptr [rdi]
	mov rcx, qword ptr [rdi + 8]
	movss xmm2, dword ptr [rax]
	ucomiss xmm2, xmm0
	movss xmm3, dword ptr [rcx]
	jne .L76681
	jp .L76681
	ucomiss xmm3, xmm1
	jne .L76681
	jnp .L76818
.L76681:
	mov r15, qword ptr [rbx + 16]
	mov rax, qword ptr [rbx + 24]
	mov r13d, dword ptr [rax]
	mov r12, qword ptr [r15 + 56]
	mov rax, qword ptr [r15 + 64]
	cmp r12, rax
	jae .L766d1
	movss dword ptr [r12], xmm2
	movss dword ptr [r12 + 4], xmm3
	movss dword ptr [r12 + 8], xmm0
	movss dword ptr [r12 + 12], xmm1
	movabs rax, 4294967296
	mov qword ptr [r12 + 16], rax
	mov dword ptr [r12 + 24], r13d
	add r12, 28
	jmp .L7680d
.L766d1:
	lea r14, [r15 + 48]
	movabs rsi, 658812288346769700
	mov rdx, qword ptr [r14]
	sub r12, rdx
	sar r12, 2
	movabs rdi, 7905747460161236407
	imul r12, rdi
	lea rcx, [r12 + 1]
	cmp rcx, rsi
	ja .L7682f
	sub rax, rdx
	sar rax, 2
	imul rax, rdi
	lea rdx, [rax + rax]
	cmp rdx, rcx
	cmova rcx, rdx
	movabs rdx, 329406144173384850
	cmp rax, rdx
	cmovb rsi, rcx
	test rsi, rsi
	movss dword ptr [rbp - 48], xmm1
	movss dword ptr [rbp - 44], xmm0
	je .L76764
	lea rdi, [r15 + 64]
	movss dword ptr [rbp - 56], xmm2
	movss dword ptr [rbp - 52], xmm3
	call allocate_array_28b
	movss xmm3, dword ptr [rbp - 52]
	movss xmm2, dword ptr [rbp - 56]
	movss xmm0, dword ptr [rbp - 44]
	movss xmm1, dword ptr [rbp - 48]
	jmp .L76768
.L76764:
	xor eax, eax
	xor edx, edx
.L76768:
	lea rcx, [r12 + 8*r12]
	lea rsi, [rcx + 2*rcx]
	add rsi, r12
	lea rcx, [rax + rsi]
	lea rdi, [rdx + 8*rdx]
	lea rdi, [rdi + 2*rdi]
	add rdx, rax
	add rdx, rdi
	lea r12, [rax + rsi]
	add r12, 28
	movss dword ptr [r12 - 28], xmm2
	movss dword ptr [r12 - 24], xmm3
	movss dword ptr [r12 - 20], xmm0
	movss dword ptr [r12 - 16], xmm1
	movabs rax, 4294967296
	mov qword ptr [r12 - 12], rax
	mov dword ptr [r12 - 4], r13d
	mov rax, qword ptr [r15 + 48]
	mov rdi, qword ptr [r15 + 56]
	cmp rdi, rax
	je .L767ed
.L767ca:
	movups xmm3, xmmword ptr [rdi - 28]
	movups xmm2, xmmword ptr [rdi - 16]
	lea rsi, [rdi - 28]
	movups xmmword ptr [rcx - 16], xmm2
	movups xmmword ptr [rcx - 28], xmm3
	add rcx, -28
	mov rdi, rsi
	cmp rsi, rax
	jne .L767ca
	mov rdi, qword ptr [r14]
.L767ed:
	mov qword ptr [r15 + 48], rcx
	mov qword ptr [r15 + 56], r12
	mov qword ptr [r15 + 64], rdx
	test rdi, rdi
	je .L7680d
	call operator_delete
	movss xmm0, dword ptr [rbp - 44]
	movss xmm1, dword ptr [rbp - 48]
.L7680d:
	mov qword ptr [r15 + 56], r12
	mov rax, qword ptr [rbx]
	mov rcx, qword ptr [rbx + 8]
.L76818:
	movss dword ptr [rax], xmm0
	movss dword ptr [rcx], xmm1
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L7682f:
	mov rdi, r14
	call throw_vector_length_error_28b
	.size add_outline_segment, . - add_outline_segment
.endif

// Finishes a contour with the closing vertices.
.ifndef FROM_C_stbtt__close_shape
	.section .text.stbtt__close_shape,"ax",@progbits
	.globl stbtt__close_shape
	.type stbtt__close_shape,@function
stbtt__close_shape:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov eax, esi
	mov r10d, dword ptr [rbp + 40]
	mov r11d, dword ptr [rbp + 32]
	test ecx, ecx
	je .L768b7
	mov ecx, dword ptr [rbp + 24]
	mov ebx, dword ptr [rbp + 16]
	test edx, edx
	je .L7688e
	movsxd rdx, eax
	inc eax
	lea rsi, [rdx + rdx]
	shl rdx, 4
	sub rdx, rsi
	lea esi, [r11 + rbx]
	shr esi
	lea r14d, [r10 + rcx]
	shr r14d
	mov byte ptr [rdi + rdx + 12], 3
	mov word ptr [rdi + rdx], si
	mov word ptr [rdi + rdx + 2], r14w
	mov word ptr [rdi + rdx + 4], r11w
	mov word ptr [rdi + rdx + 6], r10w
.L7688e:
	movsxd rsi, eax
	mov r10, rsi
	shl r10, 4
	sub r10, rsi
	sub r10, rsi
	mov byte ptr [rdi + r10 + 12], 3
	mov word ptr [rdi + r10], r8w
	mov word ptr [rdi + r10 + 2], r9w
	mov word ptr [rdi + r10 + 4], bx
	jmp .L76905
.L768b7:
	movsxd rsi, eax
	mov rcx, rsi
	shl rcx, 4
	sub rcx, rsi
	sub rcx, rsi
	lea rbx, [rdi + rcx]
	lea r14, [rdi + rcx]
	add r14, 12
	test edx, edx
	je .L768ef
	mov byte ptr [r14], 3
	mov word ptr [rbx], r8w
	mov word ptr [r14 - 10], r9w
	mov word ptr [rdi + rcx + 4], r11w
	mov ecx, r10d
	jmp .L76905
.L768ef:
	mov byte ptr [r14], 2
	mov word ptr [rbx], r8w
	mov word ptr [r14 - 10], r9w
	mov word ptr [rdi + rcx + 4], 0
	xor ecx, ecx
.L76905:
	lea rdx, [rsi + rsi]
	shl rsi, 4
	sub rsi, rdx
	mov word ptr [rdi + rsi + 6], cx
	inc eax
	pop rbx
	pop r14
	pop rbp
	ret
	.size stbtt__close_shape, . - stbtt__close_shape
.endif

// Reads a font file's tables and prepares the font information.
.ifndef FROM_C_stbtt_InitFont
	.section .text.stbtt_InitFont,"ax",@progbits
	.globl stbtt_InitFont
	.type stbtt_InitFont,@function
stbtt_InitFont:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 232
	movzx eax, byte ptr [rsi]
	mov r11d, 4294967295
	cmp eax, 78
	jg .L12223b
	test eax, eax
	je .L122271
	cmp eax, 49
	jne .L1222e4
	cmp byte ptr [rsi + 1], 0
	jne .L1222de
	jmp .L122277
.L12223b:
	cmp eax, 79
	je .L122288
	cmp eax, 116
	jne .L1222e4
	movzx eax, byte ptr [rsi + 1]
	cmp eax, 114
	je .L1222cf
	cmp eax, 116
	je .L12229f
	cmp eax, 121
	jne .L1222e4
	cmp byte ptr [rsi + 2], 112
	jne .L1222de
	xor r11d, r11d
	cmp byte ptr [rsi + 3], 49
	jne .L1222de
	jmp .L1222e4
.L122271:
	cmp byte ptr [rsi + 1], 1
	jne .L1222de
.L122277:
	cmp byte ptr [rsi + 2], 0
	jne .L1222de
	cmp byte ptr [rsi + 3], 0
	jne .L1222de
	xor r11d, r11d
	jmp .L1222e4
.L122288:
	cmp byte ptr [rsi + 1], 84
	jne .L1222de
	cmp byte ptr [rsi + 2], 84
	jne .L1222de
	xor r11d, r11d
	cmp byte ptr [rsi + 3], 79
	jne .L1222de
	jmp .L1222e4
.L12229f:
	cmp byte ptr [rsi + 2], 99
	jne .L1222e4
	cmp byte ptr [rsi + 3], 102
	jne .L1222e4
	movbe eax, dword ptr [rsi + 4]
	cmp eax, 131072
	je .L1222be
	cmp eax, 65536
	jne .L1222e4
.L1222be:
	movbe eax, dword ptr [rsi + 8]
	test eax, eax
	jle .L1222e4
	movbe r11d, dword ptr [rsi + 12]
	jmp .L1222e4
.L1222cf:
	cmp byte ptr [rsi + 2], 117
	jne .L1222de
	xor r11d, r11d
	cmp byte ptr [rsi + 3], 101
	je .L1222e4
.L1222de:
	mov r11d, 4294967295
.L1222e4:
	mov eax, r11d
	lea r14d, [r11 + 12]
	xor r10d, r10d
	mov qword ptr [rbp - 240], r11
	mov qword ptr [rbp - 72], rax
	movbe ax, word ptr [rsi + rax + 4]
	movzx r9d, ax
	test r9w, r9w
	je .L1225a4
	mov ecx, r9d
	mov edx, r14d
	mov r8, rcx
	jmp .L122328
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L122320:
	add edx, 16
	dec r8
	je .L12234e
.L122328:
	mov edx, edx
	cmp byte ptr [rsi + rdx], 99
	jne .L122320
	cmp byte ptr [rsi + rdx + 1], 109
	jne .L122320
	cmp byte ptr [rsi + rdx + 2], 97
	jne .L122320
	cmp byte ptr [rsi + rdx + 3], 112
	jne .L122320
	movbe r12d, dword ptr [rsi + rdx + 8]
	jmp .L122351
.L12234e:
	xor r12d, r12d
.L122351:
	mov edx, r14d
	mov r8, rcx
	jmp .L122368
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L122360:
	add edx, 16
	dec r8
	je .L12238e
.L122368:
	mov edx, edx
	cmp byte ptr [rsi + rdx], 108
	jne .L122360
	cmp byte ptr [rsi + rdx + 1], 111
	jne .L122360
	cmp byte ptr [rsi + rdx + 2], 99
	jne .L122360
	cmp byte ptr [rsi + rdx + 3], 97
	jne .L122360
	movbe r13d, dword ptr [rsi + rdx + 8]
	jmp .L122391
.L12238e:
	xor r13d, r13d
.L122391:
	mov edx, r14d
	mov r8, rcx
	jmp .L1223a8
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L1223a0:
	add edx, 16
	dec r8
	je .L1223cd
.L1223a8:
	mov edx, edx
	cmp byte ptr [rsi + rdx], 104
	jne .L1223a0
	cmp byte ptr [rsi + rdx + 1], 101
	jne .L1223a0
	cmp byte ptr [rsi + rdx + 2], 97
	jne .L1223a0
	cmp byte ptr [rsi + rdx + 3], 100
	jne .L1223a0
	movbe ebx, dword ptr [rsi + rdx + 8]
	jmp .L1223cf
.L1223cd:
	xor ebx, ebx
.L1223cf:
	mov edx, r14d
	mov r8, rcx
	jmp .L1223e8
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1223e0:
	add edx, 16
	dec r8
	je .L12240e
.L1223e8:
	mov edx, edx
	cmp byte ptr [rsi + rdx], 103
	jne .L1223e0
	cmp byte ptr [rsi + rdx + 1], 108
	jne .L1223e0
	cmp byte ptr [rsi + rdx + 2], 121
	jne .L1223e0
	cmp byte ptr [rsi + rdx + 3], 102
	jne .L1223e0
	movbe r15d, dword ptr [rsi + rdx + 8]
	jmp .L122411
.L12240e:
	xor r15d, r15d
.L122411:
	mov edx, r14d
	mov r8, rcx
	jmp .L122428
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L122420:
	add edx, 16
	dec r8
	je .L12244e
.L122428:
	mov edx, edx
	cmp byte ptr [rsi + rdx], 104
	jne .L122420
	cmp byte ptr [rsi + rdx + 1], 104
	jne .L122420
	cmp byte ptr [rsi + rdx + 2], 101
	jne .L122420
	cmp byte ptr [rsi + rdx + 3], 97
	jne .L122420
	movbe r10d, dword ptr [rsi + rdx + 8]
	jmp .L122451
.L12244e:
	xor r10d, r10d
.L122451:
	mov edx, r14d
	mov r8, rcx
	jmp .L122468
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L122460:
	add edx, 16
	dec r8
	je .L12248e
.L122468:
	mov edx, edx
	cmp byte ptr [rsi + rdx], 104
	jne .L122460
	cmp byte ptr [rsi + rdx + 1], 109
	jne .L122460
	cmp byte ptr [rsi + rdx + 2], 116
	jne .L122460
	cmp byte ptr [rsi + rdx + 3], 120
	jne .L122460
	movbe r11d, dword ptr [rsi + rdx + 8]
	jmp .L122491
.L12248e:
	xor r11d, r11d
.L122491:
	mov edx, r14d
	mov r8, rcx
	jmp .L1224a8
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L1224a0:
	add edx, 16
	dec r8
	je .L1224d0
.L1224a8:
	mov edx, edx
	cmp byte ptr [rsi + rdx], 118
	jne .L1224a0
	cmp byte ptr [rsi + rdx + 1], 104
	jne .L1224a0
	cmp byte ptr [rsi + rdx + 2], 101
	jne .L1224a0
	cmp byte ptr [rsi + rdx + 3], 97
	jne .L1224a0
	movbe edx, dword ptr [rsi + rdx + 8]
	mov dword ptr [rbp - 64], edx
	jmp .L1224d7
.L1224d0:
	mov dword ptr [rbp - 64], 0
.L1224d7:
	mov edx, r14d
	mov r8, rcx
	jmp .L1224e8
	nop
.L1224e0:
	add edx, 16
	dec r8
	je .L122510
.L1224e8:
	mov edx, edx
	cmp byte ptr [rsi + rdx], 118
	jne .L1224e0
	cmp byte ptr [rsi + rdx + 1], 109
	jne .L1224e0
	cmp byte ptr [rsi + rdx + 2], 116
	jne .L1224e0
	cmp byte ptr [rsi + rdx + 3], 120
	jne .L1224e0
	movbe edx, dword ptr [rsi + rdx + 8]
	mov dword ptr [rbp - 60], edx
	jmp .L122517
.L122510:
	mov dword ptr [rbp - 60], 0
.L122517:
	mov edx, r14d
	mov r8, rcx
	jmp .L122528
	nop
.L122520:
	add edx, 16
	dec r8
	je .L122550
.L122528:
	mov edx, edx
	cmp byte ptr [rsi + rdx], 107
	jne .L122520
	cmp byte ptr [rsi + rdx + 1], 101
	jne .L122520
	cmp byte ptr [rsi + rdx + 2], 114
	jne .L122520
	cmp byte ptr [rsi + rdx + 3], 110
	jne .L122520
	movbe edx, dword ptr [rsi + rdx + 8]
	mov dword ptr [rbp - 56], edx
	jmp .L122557
.L122550:
	mov dword ptr [rbp - 56], 0
.L122557:
	mov r8d, r10d
	mov edx, r14d
	xor r10d, r10d
	jmp .L122578
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L122570:
	add edx, 16
	dec rcx
	je .L12259c
.L122578:
	mov edx, edx
	cmp byte ptr [rsi + rdx], 71
	jne .L122570
	cmp byte ptr [rsi + rdx + 1], 80
	jne .L122570
	cmp byte ptr [rsi + rdx + 2], 79
	jne .L122570
	cmp byte ptr [rsi + rdx + 3], 83
	jne .L122570
	movbe r10d, dword ptr [rsi + rdx + 8]
.L12259c:
	mov edx, r11d
	mov r11d, r13d
	jmp .L1225c9
.L1225a4:
	mov dword ptr [rbp - 56], 0
	mov dword ptr [rbp - 64], 0
	xor r8d, r8d
	xor ebx, ebx
	xor r12d, r12d
	xor r11d, r11d
	xor r15d, r15d
	xor edx, edx
	mov dword ptr [rbp - 60], 0
.L1225c9:
	xor eax, eax
	test r12d, r12d
	je .L122e46
	test ebx, ebx
	je .L122e46
	test r8d, r8d
	je .L122e46
	test edx, edx
	je .L122e46
	mov dword ptr [rbp - 84], edi
	lea rdi, [rip + pointer_1bd4d0]
	test r15d, r15d
	je .L122710
	mov dword ptr [rbp - 52], r10d
	mov r10d, r11d
	mov r11d, 0
	mov ecx, 0
	mov dword ptr [rbp - 72], ebx
	mov ebx, r15d
	xor eax, eax
	mov r13d, 0
	mov r15d, 0
	mov qword ptr [rbp - 232], r11
	mov r11d, 0
	mov qword ptr [rbp - 112], rcx
	mov ecx, 0
	mov qword ptr [rbp - 120], r11
	mov r11d, 0
	mov qword ptr [rbp - 224], rcx
	mov ecx, 0
	mov qword ptr [rbp - 216], r11
	mov r11d, 0
	mov qword ptr [rbp - 208], r11
	mov r11d, 0
	mov qword ptr [rbp - 200], r11
	mov r11d, 0
	mov qword ptr [rbp - 192], r11
	mov r11d, r10d
	test r10d, r10d
	je .L122e46
.L12268c:
	mov qword ptr [rbp - 184], rcx
	mov dword ptr [rbp - 80], 65535
	mov qword ptr [rbp - 256], r13
	test r9d, r9d
	je .L122954
	mov r10, r15
	mov r15d, ebx
	mov ebx, dword ptr [rbp - 72]
	mov ecx, r9d
	jmp .L1226cd
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1226c0:
	add r14d, 16
	dec rcx
	je .L12295d
.L1226cd:
	mov r14d, r14d
	cmp byte ptr [rsi + r14], 109
	jne .L1226c0
	cmp byte ptr [rsi + r14 + 1], 97
	jne .L1226c0
	cmp byte ptr [rsi + r14 + 2], 120
	jne .L1226c0
	cmp byte ptr [rsi + r14 + 3], 112
	jne .L1226c0
	movbe ecx, dword ptr [rsi + r14 + 8]
	test ecx, ecx
	je .L12295d
	movbe cx, word ptr [rsi + rcx + 4]
	movzx ecx, cx
	mov dword ptr [rbp - 80], ecx
	jmp .L12295d
.L122710:
	mov dword ptr [rbp - 156], 2
	mov dword ptr [rbp - 152], 0
	mov dword ptr [rbp - 148], 0
	mov dword ptr [rbp - 144], 0
	test r9d, r9d
	je .L122b92
	mov eax, r9d
	mov ecx, r14d
	jmp .L12275c
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L122750:
	add ecx, 16
	dec rax
	je .L122b92
.L12275c:
	mov ecx, ecx
	cmp byte ptr [rsi + rcx], 67
	jne .L122750
	cmp byte ptr [rsi + rcx + 1], 70
	jne .L122750
	cmp byte ptr [rsi + rcx + 2], 70
	jne .L122750
	cmp byte ptr [rsi + rcx + 3], 32
	jne .L122750
	movbe eax, dword ptr [rsi + rcx + 8]
	test eax, eax
	je .L122b92
	lea rcx, [rsi + rax]
	movabs rdi, 2305843009213693952
	lea r13, [rbp - 136]
	mov qword ptr [rbp - 96], rsi
	mov dword ptr [rbp - 52], r10d
	mov dword ptr [rbp - 76], r11d
	mov dword ptr [rbp - 44], r8d
	mov dword ptr [rbp - 48], edx
	mov qword ptr [rbp - 136], rcx
	mov qword ptr [rbp - 128], rdi
	mov rdi, r13
	mov qword ptr [rbp - 176], rcx
	movzx eax, byte ptr [rsi + rax + 2]
	mov dword ptr [rbp - 128], eax
	call stbtt__cff_get_index_125900
	mov rdi, r13
	call stbtt__cff_get_index_125900
	mov rsi, rdx
	mov rdi, rax
	xor edx, edx
	call stbtt__cff_index_get_125a80
	mov rdi, r13
	mov qword ptr [rbp - 272], rax
	mov qword ptr [rbp - 264], rdx
	call stbtt__cff_get_index_125900
	mov rdi, r13
	call stbtt__cff_get_index_125900
	lea r13, [rbp - 272]
	mov qword ptr [rbp - 232], rdx
	lea rcx, [rbp - 152]
	mov esi, 17
	mov edx, 1
	mov qword ptr [rbp - 184], rax
	mov rdi, r13
	call stbtt__dict_get_ints_125c30
	lea rcx, [rbp - 156]
	mov rdi, r13
	mov esi, 262
	mov edx, 1
	call stbtt__dict_get_ints_125c30
	lea rcx, [rbp - 148]
	mov rdi, r13
	mov esi, 292
	mov edx, 1
	call stbtt__dict_get_ints_125c30
	lea rcx, [rbp - 144]
	mov rdi, r13
	mov esi, 293
	mov edx, 1
	call stbtt__dict_get_ints_125c30
	mov rsi, qword ptr [rbp - 128]
	mov rdi, qword ptr [rbp - 136]
	mov rdx, qword ptr [rbp - 272]
	mov rcx, qword ptr [rbp - 264]
	mov r13, rsi
	call stbtt__get_subrs_125e50
	cmp dword ptr [rbp - 156], 2
	jne .L122b92
	mov esi, dword ptr [rbp - 152]
	test esi, esi
	je .L122b92
	mov ecx, dword ptr [rbp - 148]
	mov rdi, r13
	shr rdi, 32
	test ecx, ecx
	je .L122e5b
	mov r13d, dword ptr [rbp - 144]
	test r13, r13
	je .L122b92
	mov dword ptr [rbp - 112], esi
	mov qword ptr [rbp - 216], rdx
	mov qword ptr [rbp - 120], rax
	test ecx, ecx
	js .L122f80
	cmp ecx, edi
	jg .L122f80
	lea rdi, [rbp - 136]
	mov dword ptr [rbp - 128], ecx
	call stbtt__cff_get_index_125900
	mov edi, dword ptr [rbp - 124]
	mov qword ptr [rbp - 208], rax
	mov qword ptr [rbp - 200], rdx
	mov esi, edi
	sub esi, r13d
	mov ecx, esi
	setl al
	or ecx, r13d
	sets cl
	add r13, qword ptr [rbp - 136]
	shl rsi, 32
	or cl, al
	xor eax, eax
	test cl, cl
	cmovne rsi, rax
	mov qword ptr [rbp - 192], rsi
	mov esi, dword ptr [rbp - 112]
	cmovne r13, rax
	jmp .L122e84
.L122954:
	mov r10, r15
	mov r15d, ebx
	mov ebx, dword ptr [rbp - 72]
.L12295d:
	mov ecx, r12d
	xor r13d, r13d
	movbe cx, word ptr [rsi + rcx + 2]
	test cx, cx
	je .L122b92
	mov r9d, dword ptr [rbp - 52]
	movzx ecx, cx
	mov qword ptr [rbp - 176], rax
	mov dword ptr [rbp - 48], edx
	lea eax, [r12 + 4]
	mov dword ptr [rbp - 44], r8d
	mov edx, ecx
	xor ecx, ecx
	jmp .L1229b2
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1229a0:
	movbe r13d, dword ptr [rsi + rax + 4]
	add r13d, r12d
.L1229aa:
	add eax, 8
	dec rdx
	je .L1229f6
.L1229b2:
	mov eax, eax
	movbe r8w, word ptr [rsi + rax]
	test r8w, r8w
	je .L1229a0
	movzx r8d, r8w
	cmp r8d, 3
	jne .L1229aa
	movbe r8w, word ptr [rsi + rax + 2]
	test r8w, r8w
	je .L1229eb
	movzx r8d, r8w
	cmp r8d, 10
	je .L1229a0
	cmp r8d, 1
	je .L1229a0
	jmp .L1229aa
.L1229eb:
	movbe ecx, dword ptr [rsi + rax + 4]
	add ecx, r12d
	jmp .L1229aa
.L1229f6:
	test r13d, r13d
	jne .L122a06
	mov r13d, ecx
	test ecx, ecx
	je .L122b92
.L122a06:
	movsxd rax, ebx
	vmovss xmm1, dword ptr [rip + int_16c594]
	movabs r14, GAME_FFF0ADE0
	mov rcx, rdi
	mov dword ptr [rbp - 140], r15d
	movbe bx, word ptr [rsi + rax + 50]
	movbe ax, word ptr [rsi + rax + 18]
	cmp byte ptr [rdi + r14], 1
	movzx eax, ax
	vcvtsi2ss xmm0, xmm0, eax
	jne .L122efe
	movabs rax, GAME_FFF0ADD8
	mov r8d, dword ptr [rbp - 44]
	mov edx, dword ptr [rbp - 48]
	mov edi, dword ptr [rbp - 84]
	mov r12, qword ptr [rcx + rax]
.L122a5d:
	vdivss xmm0, xmm1, xmm0
	mov r15, qword ptr [r12 + 8]
	mov rcx, qword ptr [r12 + 16]
	movzx ebx, bx
	cmp r15, rcx
	jae .L122b99
	mov rax, qword ptr [rbp - 240]
	mov ecx, dword ptr [rbp - 80]
	mov dword ptr [r15], edi
	mov qword ptr [r15 + 4], 0
	mov dword ptr [r15 + 12], 0
	mov qword ptr [r15 + 16], rsi
	mov esi, dword ptr [rbp - 72]
	mov dword ptr [r15 + 24], eax
	mov dword ptr [r15 + 28], ecx
	mov ecx, dword ptr [rbp - 140]
	mov dword ptr [r15 + 32], r11d
	mov dword ptr [r15 + 36], esi
	mov esi, dword ptr [rbp - 56]
	mov dword ptr [r15 + 40], ecx
	mov dword ptr [r15 + 44], r8d
	mov dword ptr [r15 + 48], edx
	mov edx, dword ptr [rbp - 64]
	mov ecx, dword ptr [rbp - 60]
	mov dword ptr [r15 + 52], edx
	mov dword ptr [r15 + 56], ecx
	mov rcx, qword ptr [rbp - 176]
	mov dword ptr [r15 + 60], esi
	mov dword ptr [r15 + 64], r9d
	mov dword ptr [r15 + 68], 4294967295
	mov dword ptr [r15 + 72], r13d
	mov dword ptr [r15 + 76], ebx
	mov rdx, qword ptr [rbp - 256]
	mov qword ptr [r15 + 80], rcx
	mov rcx, qword ptr [rbp - 112]
	mov qword ptr [r15 + 88], rdx
	mov rdx, qword ptr [rbp - 224]
	mov qword ptr [r15 + 96], rcx
	mov rcx, qword ptr [rbp - 184]
	mov qword ptr [r15 + 104], rdx
	mov rdx, qword ptr [rbp - 232]
	mov qword ptr [r15 + 112], rcx
	mov rcx, qword ptr [rbp - 120]
	mov qword ptr [r15 + 120], rdx
	mov rdx, qword ptr [rbp - 216]
	mov qword ptr [r15 + 128], rcx
	mov rcx, qword ptr [rbp - 208]
	mov qword ptr [r15 + 136], rdx
	mov rdx, qword ptr [rbp - 200]
	mov qword ptr [r15 + 144], rcx
	mov rcx, qword ptr [rbp - 192]
	mov qword ptr [r15 + 152], rdx
	mov qword ptr [r15 + 160], r10
	mov qword ptr [r15 + 168], rcx
	vmovss dword ptr [r15 + 176], xmm0
	mov dword ptr [r15 + 180], 0
	add r15, 184
	mov rbx, r15
	jmp .L122e3f
.L122b92:
	xor eax, eax
	jmp .L122e46
.L122b99:
	mov r14, qword ptr [r12]
	mov dword ptr [rbp - 248], ebx
	mov rbx, r15
	movabs rdx, -3208129404123400281
	movabs rax, 100254043878856258
	mov qword ptr [rbp - 168], r12
	sub rbx, r14
	sar rbx, 3
	imul rbx, rdx
	lea r12, [rbx + 1]
	cmp r12, rax
	ja .L122f72
	sub rcx, r14
	mov qword ptr [rbp - 104], r10
	sar rcx, 3
	imul rcx, rdx
	lea rdx, [rcx + rcx]
	cmp rdx, r12
	cmova r12, rdx
	movabs rdx, 50127021939428129
	cmp rcx, rdx
	cmovae r12, rax
	test r12, r12
	je .L122c5a
	vmovss dword ptr [rbp - 244], xmm0
	mov dword ptr [rbp - 76], r11d
	mov dword ptr [rbp - 52], r9d
	mov qword ptr [rbp - 96], rsi
	cmp r12, rax
	ja .L122f79
	imul rdi, r12, 184
	call operator_new
	vmovss xmm0, dword ptr [rbp - 244]
	mov rsi, qword ptr [rbp - 96]
	mov edi, dword ptr [rbp - 84]
	mov rcx, qword ptr [rbp - 240]
	mov r9d, dword ptr [rbp - 52]
	mov r11d, dword ptr [rbp - 76]
	mov r8d, dword ptr [rbp - 44]
	mov r10, qword ptr [rbp - 120]
	jmp .L122c67
.L122c5a:
	mov rcx, qword ptr [rbp - 240]
	mov r10, qword ptr [rbp - 120]
	xor eax, eax
.L122c67:
	imul rdx, rbx, 184
	mov dword ptr [rax + rdx], edi
	mov qword ptr [rax + rdx + 4], 0
	mov dword ptr [rax + rdx + 12], 0
	mov qword ptr [rax + rdx + 16], rsi
	mov dword ptr [rax + rdx + 24], ecx
	mov ecx, dword ptr [rbp - 80]
	lea rsi, [rax + rdx]
	lea rbx, [rax + rdx + 184]
	mov dword ptr [rax + rdx + 28], ecx
	mov ecx, dword ptr [rbp - 72]
	mov dword ptr [rax + rdx + 32], r11d
	mov dword ptr [rax + rdx + 36], ecx
	mov ecx, dword ptr [rbp - 140]
	mov dword ptr [rax + rdx + 40], ecx
	mov ecx, dword ptr [rbp - 48]
	mov dword ptr [rax + rdx + 44], r8d
	mov dword ptr [rax + rdx + 48], ecx
	mov ecx, dword ptr [rbp - 64]
	mov dword ptr [rax + rdx + 52], ecx
	mov ecx, dword ptr [rbp - 60]
	mov dword ptr [rax + rdx + 56], ecx
	mov ecx, dword ptr [rbp - 56]
	mov dword ptr [rax + rdx + 60], ecx
	mov ecx, dword ptr [rbp - 248]
	mov dword ptr [rax + rdx + 64], r9d
	mov dword ptr [rax + rdx + 68], 4294967295
	mov dword ptr [rax + rdx + 72], r13d
	mov dword ptr [rax + rdx + 76], ecx
	mov rcx, qword ptr [rbp - 176]
	mov qword ptr [rax + rdx + 80], rcx
	mov rcx, qword ptr [rbp - 256]
	mov qword ptr [rax + rdx + 88], rcx
	mov rcx, qword ptr [rbp - 112]
	mov qword ptr [rax + rdx + 96], rcx
	mov rcx, qword ptr [rbp - 224]
	mov qword ptr [rax + rdx + 104], rcx
	mov rcx, qword ptr [rbp - 184]
	mov qword ptr [rax + rdx + 112], rcx
	mov rcx, qword ptr [rbp - 232]
	mov qword ptr [rax + rdx + 120], rcx
	mov rcx, qword ptr [rbp - 216]
	mov qword ptr [rax + rdx + 128], r10
	mov qword ptr [rax + rdx + 136], rcx
	mov rcx, qword ptr [rbp - 208]
	mov qword ptr [rax + rdx + 144], rcx
	mov rcx, qword ptr [rbp - 200]
	mov qword ptr [rax + rdx + 152], rcx
	mov rcx, qword ptr [rbp - 104]
	mov qword ptr [rax + rdx + 160], rcx
	mov rcx, qword ptr [rbp - 192]
	mov qword ptr [rax + rdx + 168], rcx
	imul rcx, r12, 184
	vmovss dword ptr [rax + rdx + 176], xmm0
	mov dword ptr [rax + rdx + 180], 0
	add rcx, rax
	cmp r15, r14
	je .L122e1a
	mov r12, qword ptr [rbp - 168]
.L122db0:
	vmovups ymm0, ymmword ptr [r15 - 32]
	lea rax, [r15 - 184]
	vmovups ymmword ptr [rsi - 32], ymm0
	vmovups ymm0, ymmword ptr [r15 - 56]
	vmovups ymmword ptr [rsi - 56], ymm0
	vmovups ymm0, ymmword ptr [r15 - 184]
	vmovups ymm1, ymmword ptr [r15 - 152]
	vmovups ymm2, ymmword ptr [r15 - 120]
	vmovups ymm3, ymmword ptr [r15 - 88]
	mov r15, rax
	vmovups ymmword ptr [rsi - 88], ymm3
	vmovups ymmword ptr [rsi - 120], ymm2
	vmovups ymmword ptr [rsi - 152], ymm1
	vmovups ymmword ptr [rsi - 184], ymm0
	add rsi, -184
	cmp rax, r14
	jne .L122db0
	mov r15, qword ptr [r12]
	jmp .L122e21
.L122e1a:
	mov r12, qword ptr [rbp - 168]
.L122e21:
	mov qword ptr [r12], rsi
	mov qword ptr [r12 + 8], rbx
	mov qword ptr [r12 + 16], rcx
	test r15, r15
	je .L122e3f
	mov rdi, r15
	vzeroupper
	call operator_delete
.L122e3f:
	mov al, 1
	mov qword ptr [r12 + 8], rbx
.L122e46:
	add rsp, 232
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
.L122e5b:
	mov qword ptr [rbp - 120], rax
	xor eax, eax
	mov qword ptr [rbp - 216], rdx
	xor r13d, r13d
	mov qword ptr [rbp - 208], rax
	xor eax, eax
	mov qword ptr [rbp - 200], rax
	xor eax, eax
	mov qword ptr [rbp - 192], rax
.L122e84:
	mov qword ptr [rbp - 104], r13
	test esi, esi
	js .L122f80
	cmp edi, esi
	jl .L122f80
	lea rdi, [rbp - 136]
	mov dword ptr [rbp - 128], esi
	call stbtt__cff_get_index_125900
	mov qword ptr [rbp - 112], rax
	mov rax, qword ptr [rbp - 72]
	mov rsi, qword ptr [rbp - 96]
	mov qword ptr [rbp - 224], rdx
	mov dword ptr [rbp - 72], ebx
	mov ebx, r15d
	mov r11d, dword ptr [rbp - 76]
	mov r8d, dword ptr [rbp - 44]
	mov edx, dword ptr [rbp - 48]
	mov rcx, qword ptr [rbp - 184]
	mov r15, qword ptr [rbp - 104]
	movabs r13, 2305843009213693952
	lea rdi, [rip + pointer_1bd4d0]
	movbe ax, word ptr [rsi + rax + 4]
	movzx r9d, ax
	mov rax, qword ptr [rbp - 176]
	jmp .L12268c
.L122efe:
	mov edi, 24
	mov qword ptr [rbp - 96], rsi
	mov r12d, r11d
	mov r15, rcx
	mov qword ptr [rbp - 104], r10
	vmovss dword ptr [rbp - 168], xmm0
	call operator_new
	vxorps xmm0, xmm0, xmm0
	vmovss xmm1, dword ptr [rip + int_16c594]
	mov r10, qword ptr [rbp - 104]
	mov r9d, dword ptr [rbp - 52]
	mov edi, dword ptr [rbp - 84]
	mov rsi, qword ptr [rbp - 96]
	mov r8d, dword ptr [rbp - 44]
	mov edx, dword ptr [rbp - 48]
	mov r11d, r12d
	mov r12, rax
	mov qword ptr [rax + 16], 0
	mov byte ptr [r15 + r14], 1
	vmovups xmmword ptr [rax], xmm0
	vmovss xmm0, dword ptr [rbp - 168]
	movabs rax, GAME_FFF0ADD8
	mov qword ptr [r15 + rax], r12
	jmp .L122a5d
.L122f72:
	call throw_length_error_127580
	ud2
.L122f79:
	call throw_bad_array_new_length
	ud2
.L122f80:
	movabs rdi, GAME_FFF0A693
	lea rax, [rip + pointer_1bd4d0]
	movabs rsi, GAME_FFF09EA5
	movabs rcx, GAME_FFF0A379
	mov edx, 1169
	add rdi, rax
	add rsi, rax
	add rcx, rax
	call call_abort
	ud2
	int3
	int3
	int3
	int3
	int3
	int3
	.size stbtt_InitFont, . - stbtt_InitFont
.endif

// Reads a glyph's outline and produces its vertices.
.ifndef FROM_C_stbtt_GetGlyphShape_124490
	.section .text.stbtt_GetGlyphShape_124490,"ax",@progbits
	.globl stbtt_GetGlyphShape_124490
	.type stbtt_GetGlyphShape_124490,@function
stbtt_GetGlyphShape_124490:
.L124490:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 280
	cmp dword ptr [rdi + 84], 0
	mov rbx, rdx
	mov r12, rdi
	lea r15, [rip + pointer_1bd4d0]
	je .L124580
	vxorps xmm0, xmm0, xmm0
	lea rdx, [rbp - 256]
	mov rdi, r12
	mov r14d, esi
	vmovups ymmword ptr [rbp - 256], ymm0
	vmovups ymmword ptr [rbp - 296], ymm0
	vmovups ymmword ptr [rbp - 232], ymm0
	mov dword ptr [rbp - 256], 1
	vmovups ymmword ptr [rbp - 320], ymm0
	vzeroupper
	call stbtt__run_charstring_1260f0
	test eax, eax
	je .L1245b4
	movsxd rdi, dword ptr [rbp - 208]
	lea rax, [rdi + rdi]
	shl rdi, 4
	sub rdi, rax
	call malloc
	lea rdx, [rbp - 320]
	mov rdi, r12
	mov esi, r14d
	mov qword ptr [rbx], rax
	mov qword ptr [rbp - 280], rax
	call stbtt__run_charstring_1260f0
	test eax, eax
	je .L1245b4
	mov r14d, dword ptr [rbp - 272]
	cmp r14d, dword ptr [rbp - 208]
	je .L1245be
	movabs rdi, GAME_FFF0A519
	movabs rsi, GAME_FFF09EA5
	movabs rcx, GAME_FFF0A2A7
	mov edx, 2336
	add rdi, r15
	add rsi, r15
	add rcx, r15
	call call_abort
	ud2
.L124580:
	cmp dword ptr [r12 + 20], esi
	jle .L1245b4
	mov ecx, dword ptr [r12 + 68]
	cmp ecx, 1
	jg .L1245b4
	mov rax, qword ptr [r12 + 8]
	movsxd rdx, dword ptr [r12 + 24]
	movsxd rsi, esi
	add rdx, rax
	test ecx, ecx
	je .L1245d3
	movbe ecx, dword ptr [rdx + 4*rsi]
	movbe edx, dword ptr [rdx + 4*rsi + 4]
	cmp ecx, edx
	jne .L1245f6
.L1245b4:
	mov qword ptr [rbx], 0
.L1245bb:
	xor r14d, r14d
.L1245be:
	mov eax, r14d
	add rsp, 280
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L1245d3:
	movzx ecx, byte ptr [rdx + 2*rsi]
	movzx edi, byte ptr [rdx + 2*rsi + 1]
	shl ecx, 9
	lea ecx, [rcx + 2*rdi]
	movzx edi, byte ptr [rdx + 2*rsi + 2]
	movzx edx, byte ptr [rdx + 2*rsi + 3]
	shl edi, 9
	lea edx, [rdi + 2*rdx]
	cmp ecx, edx
	je .L1245b4
.L1245f6:
	xor r14d, r14d
	add ecx, dword ptr [r12 + 32]
	mov qword ptr [rbx], 0
	js .L1245be
	mov ecx, ecx
	lea r8, [rax + rcx]
	movbe ax, word ptr [rax + rcx]
	test ax, ax
	jle .L124b94
	movzx eax, ax
	mov r15, r8
	lea r12d, [rax + rax]
	movzx ecx, byte ptr [r8 + r12 + 11]
	movzx edx, byte ptr [r8 + r12 + 9]
	movzx r13d, byte ptr [r8 + r12 + 10]
	mov qword ptr [rbp - 80], rcx
	movzx ecx, byte ptr [r8 + r12 + 8]
	mov qword ptr [rbp - 48], rdx
	shl ecx, 8
	mov qword ptr [rbp - 56], rcx
	add ecx, edx
	lea edi, [rcx + 2*rax]
	mov qword ptr [rbp - 160], rcx
	lea eax, [rdi + rdi]
	shl edi, 4
	sub edi, eax
	add edi, 14
	call malloc
	test rax, rax
	je .L1245be
	shl r13d, 8
	add r13, qword ptr [rbp - 80]
	lea rcx, [r15 + r12 + 10]
	add r15, 10
	mov qword ptr [rbp - 88], rax
	mov r14, qword ptr [rbp - 48]
	mov qword ptr [rbp - 184], rbx
	xor r10d, r10d
	xor r11d, r11d
	mov rbx, r12
	mov qword ptr [rbp - 192], r15
	mov r15, rax
	lea r13, [rcx + r13 + 2]
	movzx ecx, r12w
	mov esi, ecx
	lea rdx, [rcx + rcx]
	shl esi, 4
	sub rsi, rdx
	lea rdi, [rsi + rax + 12]
	mov rax, qword ptr [rbp - 56]
	lea r8d, [rax + r14 + 1]
	lea esi, [rax + r14]
	shl r8d, 4
	lea r9, [rsi + rsi + 2]
	sub r8, r9
	xor r9d, r9d
	jmp .L1246f0
	nop dword ptr [rax]
.L1246e0:
	dec r11b
.L1246e3:
	mov byte ptr [rdi + r9], r10b
	add r9, 14
	cmp r8, r9
	je .L124713
.L1246f0:
	test r11b, r11b
	jne .L1246e0
	movzx r10d, byte ptr [r13]
	test r10b, 8
	jne .L124708
	inc r13
	xor r11d, r11d
	jmp .L1246e3
.L124708:
	movzx r11d, byte ptr [r13 + 1]
	add r13, 2
	jmp .L1246e3
.L124713:
	mov edi, ecx
	lea r8d, [rax + r14 + 1]
	lea r9, [rsi + rsi + 2]
	mov r12, rax
	xor r10d, r10d
	mov qword ptr [rbp - 168], rbx
	shl edi, 4
	shl r8d, 4
	sub rdi, rdx
	add rdi, qword ptr [rbp - 88]
	sub r8, r9
	xor r9d, r9d
	jmp .L124776
.L124742:
	movzx ebx, byte ptr [r13]
	mov rax, r14
	inc r13
	mov r14d, ebx
	neg r14d
	test r11b, 16
	cmovne r14d, ebx
	mov rbx, qword ptr [rbp - 168]
	add r10d, r14d
	mov r14, rax
.L124768:
	mov word ptr [rdi + r9], r10w
	add r9, 14
	cmp r8, r9
	je .L124798
.L124776:
	movzx r11d, byte ptr [rdi + r9 + 12]
	test r11b, 2
	jne .L124742
	test r11b, 16
	jne .L124768
	movbe r11w, word ptr [r13]
	add r13, 2
	add r10d, r11d
	jmp .L124768
.L124798:
	mov rax, qword ptr [rbp - 88]
	shl ecx, 4
	lea rsi, [rsi + rsi + 2]
	xor edi, edi
	sub rcx, rdx
	lea edx, [r12 + r14 + 1]
	shl edx, 4
	sub rdx, rsi
	xor esi, esi
	lea rcx, [rcx + rax + 12]
	jmp .L1247e4
.L1247bd:
	movzx r9d, byte ptr [r13]
	inc r13
	mov r10d, r9d
	neg r10d
	test r8b, 32
	cmovne r10d, r9d
	add edi, r10d
.L1247d6:
	mov word ptr [rcx + rsi - 10], di
	add rsi, 14
	cmp rdx, rsi
	je .L124805
.L1247e4:
	movzx r8d, byte ptr [rcx + rsi]
	test r8b, 4
	jne .L1247bd
	test r8b, 32
	jne .L1247d6
	movbe r8w, word ptr [r13]
	add r13, 2
	add edi, r8d
	jmp .L1247d6
.L124805:
	xor ecx, ecx
	xor eax, eax
	xor r14d, r14d
	xor r8d, r8d
	xor esi, esi
	xor edi, edi
	xor edx, edx
	mov dword ptr [rbp - 144], 0
	mov dword ptr [rbp - 48], 0
	mov qword ptr [rbp - 80], rcx
	xor ecx, ecx
	mov qword ptr [rbp - 56], rax
	xor eax, eax
	mov qword ptr [rbp - 128], rcx
	xor ecx, ecx
	mov qword ptr [rbp - 112], rcx
	jmp .L1248bb
.L12483e:
	mov r9d, r10d
	mov r10, qword ptr [rbp - 80]
	xor edi, edi
	mov eax, r11d
	mov dword ptr [rbp - 48], r11d
	mov r11d, esi
.L124851:
	movsxd rax, r14d
	inc r14d
	mov dword ptr [rbp - 144], r9d
	mov esi, r11d
	mov qword ptr [rbp - 80], r10
	lea rcx, [rax + rax]
	shl rax, 4
	sub rax, rcx
	mov ecx, dword ptr [rbp - 48]
	mov byte ptr [r15 + rax + 12], 1
	mov word ptr [r15 + rax], cx
	mov rcx, qword ptr [rbp - 56]
	mov word ptr [r15 + rax + 2], r9w
	mov dword ptr [r15 + rax + 4], 0
	movbe ax, word ptr [rdx + 2*rcx]
	inc ecx
	mov qword ptr [rbp - 56], rcx
	mov cl, 1
	movzx eax, ax
	inc eax
.L1248a4:
	lea r9d, [r8 + 1]
	mov edx, r12d
	cmp r8d, dword ptr [rbp - 160]
	mov r8d, r9d
	jge .L124b76
.L1248bb:
	lea ecx, [r8 + rbx]
	movsxd rcx, ecx
	lea r9, [rcx + rcx]
	shl rcx, 4
	sub rcx, r9
	movzx r9d, word ptr [r15 + rcx]
	movzx r12d, word ptr [r15 + rcx + 2]
	movzx r13d, byte ptr [r15 + rcx + 12]
	movsx r11d, r9w
	movsx r10d, r12w
	cmp eax, r8d
	jne .L124959
	test r8d, r8d
	je .L124b01
	test edi, edi
	je .L124a10
	test edx, edx
	je .L124a88
	mov rbx, qword ptr [rbp - 112]
	movsxd rax, r14d
	mov rdi, qword ptr [rbp - 128]
	mov r12, rsi
	inc r14d
	lea rdx, [rax + rax]
	shl rax, 4
	sub rax, rdx
	mov byte ptr [r15 + rax + 12], 3
	lea edx, [rsi + rbx]
	mov rsi, qword ptr [rbp - 80]
	shr edx
	mov word ptr [r15 + rax], dx
	lea r9d, [rsi + rdi]
	shr r9d
	mov word ptr [r15 + rax + 2], r9w
	mov word ptr [r15 + rax + 4], bx
	mov rbx, qword ptr [rbp - 168]
	mov word ptr [r15 + rax + 6], di
	jmp .L124a8f
.L124959:
	test r13b, 1
	jne .L1249d4
	mov r12d, 1
	test edx, edx
	je .L1249c5
	mov dword ptr [rbp - 172], edi
	mov rdi, rsi
	mov rsi, rbx
	mov r13, qword ptr [rbp - 128]
	mov rbx, qword ptr [rbp - 112]
	movsxd rcx, r14d
	inc r14d
	lea rdx, [rcx + rcx]
	shl rcx, 4
	sub rcx, rdx
	mov byte ptr [r15 + rcx + 12], 3
	lea edx, [rbx + r11]
	lea r9d, [r13 + r10]
	shr edx
	shr r9d
	mov word ptr [r15 + rcx], dx
	mov word ptr [r15 + rcx + 2], r9w
	mov word ptr [r15 + rcx + 4], bx
	mov rbx, rsi
	mov rsi, rdi
	mov edi, dword ptr [rbp - 172]
	mov word ptr [r15 + rcx + 6], r13w
.L1249c5:
	xor ecx, ecx
	mov qword ptr [rbp - 112], r11
	mov qword ptr [rbp - 128], r10
	jmp .L1248a4
.L1249d4:
	mov r11, qword ptr [rbp - 88]
	movsxd rcx, r14d
	lea r10, [rcx + rcx]
	shl rcx, 4
	sub rcx, r10
	lea r10, [r11 + rcx]
	lea r11, [r11 + rcx + 12]
	test edx, edx
	je .L124a5e
	mov rdx, qword ptr [rbp - 112]
	mov byte ptr [r11], 3
	mov word ptr [r10], r9w
	mov word ptr [r11 - 10], r12w
	mov word ptr [r15 + rcx + 4], dx
	mov rdx, qword ptr [rbp - 128]
	jmp .L124a75
.L124a10:
	movsxd rax, r14d
	mov r12, qword ptr [rbp - 88]
	mov rdi, rsi
	mov r9, rax
	shl r9, 4
	sub r9, rax
	sub r9, rax
	lea rsi, [r12 + r9]
	lea rbx, [r12 + r9 + 12]
	test edx, edx
	je .L124ac6
	mov edx, dword ptr [rbp - 48]
	mov byte ptr [rbx], 3
	mov word ptr [rsi], dx
	mov edx, dword ptr [rbp - 144]
	mov word ptr [rbx - 10], dx
	mov rdx, qword ptr [rbp - 112]
	mov word ptr [r15 + r9 + 4], dx
	mov rdx, qword ptr [rbp - 128]
	jmp .L124ae3
.L124a5e:
	xor edx, edx
	mov byte ptr [r11], 2
	mov word ptr [r10], r9w
	mov word ptr [r11 - 10], r12w
	mov word ptr [r15 + rcx + 4], 0
.L124a75:
	mov word ptr [r15 + rcx + 6], dx
	inc r14d
	xor r12d, r12d
	mov cl, 1
	jmp .L1248a4
.L124a88:
	mov r12, rsi
	mov rsi, qword ptr [rbp - 80]
.L124a8f:
	movsxd rax, r14d
	mov rdi, r12
	mov r9, rax
	shl r9, 4
	sub r9, rax
	sub r9, rax
	mov edx, dword ptr [rbp - 48]
	mov byte ptr [r15 + r9 + 12], 3
	mov word ptr [r15 + r9], dx
	mov edx, dword ptr [rbp - 144]
	mov word ptr [r15 + r9 + 2], dx
	mov word ptr [r15 + r9 + 4], r12w
	mov edx, esi
	jmp .L124aea
.L124ac6:
	mov edx, dword ptr [rbp - 48]
	mov byte ptr [rbx], 2
	mov word ptr [rsi], dx
	mov edx, dword ptr [rbp - 144]
	mov word ptr [rbx - 10], dx
	xor edx, edx
	mov word ptr [r15 + r9 + 4], 0
.L124ae3:
	mov rbx, qword ptr [rbp - 168]
.L124aea:
	lea rsi, [rax + rax]
	shl rax, 4
	inc r14d
	sub rax, rsi
	mov rsi, rdi
	mov word ptr [r15 + rax + 6], dx
.L124b01:
	mov rdx, qword ptr [rbp - 192]
	mov rax, qword ptr [rbp - 56]
	xor r12d, r12d
	cdqe
	mov qword ptr [rbp - 56], rax
	test r13b, 1
	jne .L12483e
	mov rax, qword ptr [rbp - 56]
	movbe ax, word ptr [rdx + 2*rax]
	movzx eax, ax
	cmp r8d, eax
	jge .L12483e
	add rcx, qword ptr [rbp - 88]
	test byte ptr [rcx + 26], 1
	movsx eax, word ptr [rcx + 14]
	mov dword ptr [rbp - 48], eax
	jne .L124b5b
	mov eax, dword ptr [rbp - 48]
	movsx r9d, word ptr [rcx + 16]
	add eax, r11d
	add r9d, r10d
	sar eax
	sar r9d
	jmp .L124b69
.L124b5b:
	mov eax, dword ptr [rbp - 48]
	movzx r9d, word ptr [rcx + 16]
	inc r8d
	movzx eax, ax
.L124b69:
	mov dword ptr [rbp - 48], eax
	mov edi, 1
	jmp .L124851
.L124b76:
	test edi, edi
	je .L124ba8
	test cl, cl
	je .L125255
	mov r9, rsi
	mov edi, dword ptr [rbp - 144]
	mov rsi, qword ptr [rbp - 80]
	jmp .L1252a3
.L124b94:
	mov qword ptr [rbp - 184], rbx
	js .L124bef
	xor r14d, r14d
	xor r15d, r15d
	jmp .L125307
.L124ba8:
	movsxd rax, r14d
	mov r8, qword ptr [rbp - 88]
	mov rdx, rax
	shl rdx, 4
	sub rdx, rax
	sub rdx, rax
	lea rdi, [r8 + rdx + 12]
	add r8, rdx
	test cl, cl
	je .L1252cf
	mov ecx, dword ptr [rbp - 48]
	mov byte ptr [rdi], 2
	xor esi, esi
	mov word ptr [r8], cx
	mov ecx, dword ptr [rbp - 144]
	mov word ptr [rdi - 10], cx
	mov word ptr [r15 + rdx + 4], 0
	jmp .L1252f3
.L124bef:
	vbroadcastss xmm0, dword ptr [rip + stb_truetype_int_16c6f0]
	vpbroadcastd xmm1, dword ptr [rip + int_16c594]
	add r8, 10
	xor r13d, r13d
	xor edx, edx
	vmovaps xmmword ptr [rbp - 112], xmm0
	vmovdqa xmmword ptr [rbp - 128], xmm1
	jmp .L124c2e
.L124c16:
	mov edx, r15d
	mov r14d, r15d
	mov r15, r13
.L124c1f:
	mov eax, dword ptr [rbp - 56]
	mov r8, qword ptr [rbp - 48]
	test al, 32
	je .L125307
.L124c2e:
	mov qword ptr [rbp - 256], 0
	movzx ecx, byte ptr [r8 + 1]
	test cl, 2
	je .L125331
	movzx eax, byte ptr [r8 + 4]
	vmovd xmm0, eax
	test cl, 1
	jne .L124c69
	vpinsrb xmm0, xmm0, byte ptr [r8 + 5], 1
	mov r9d, 6
	vpmovsxbd xmm0, xmm0
	jmp .L124c8f
.L124c69:
	movzx eax, byte ptr [r8 + 5]
	vpinsrb xmm0, xmm0, byte ptr [r8 + 6], 1
	mov r9d, 8
	vmovd xmm1, eax
	vpinsrb xmm1, xmm1, byte ptr [r8 + 7], 1
	vpunpcklbw xmm0, xmm1, xmm0
	vpmovsxwd xmm0, xmm0
.L124c8f:
	vcvtdq2ps xmm0, xmm0
	add r9, r8
	mov r15d, edx
	mov dword ptr [rbp - 56], ecx
	vmovaps xmmword ptr [rbp - 144], xmm0
	test cl, 8
	jne .L124cd4
	test cl, 64
	jne .L124d11
	test cl, cl
	js .L124d62
	vmovss xmm0, dword ptr [rip + int_16c594]
.if GAME_VERSION == 1002
	.byte 0xc5,0xfb,0x12,0x0d,0xe2,0x83,0x04,0x00
.else
	.byte 0xc5,0xfb,0x12,0x0d,0x82,0x84,0x04,0x00
.endif
	mov qword ptr [rbp - 48], r9
	vmovaps xmmword ptr [rbp - 80], xmm0
	jmp .L124de9
.L124cd4:
	movbe ax, word ptr [r9]
	add r9, 2
	mov qword ptr [rbp - 48], r9
	cwde
	vcvtsi2ss xmm0, xmm5, eax
	vmulss xmm0, xmm0, dword ptr [rip + stb_truetype_int_16c6f0]
.if GAME_VERSION == 1002
	.byte 0xc4,0xe3,0x79,0x0c,0x0d,0x17,0x73,0x04,0x00,0x0e
.else
	.byte 0xc4,0xe3,0x79,0x0c,0x0d,0xb7,0x73,0x04,0x00,0x0e
.endif
	vinsertps xmm0, xmm0, xmm0, 29
	vmovaps xmmword ptr [rbp - 80], xmm1
	vmovaps xmmword ptr [rbp - 160], xmm0
	jmp .L124df1
.L124d11:
	movbe ax, word ptr [r9]
	vmovss xmm2, dword ptr [rip + stb_truetype_int_16c6f0]
	cwde
	vcvtsi2ss xmm0, xmm5, eax
	movbe ax, word ptr [r9 + 2]
	add r9, 4
	mov qword ptr [rbp - 48], r9
	vmulss xmm0, xmm0, xmm2
	cwde
	vcvtsi2ss xmm1, xmm5, eax
	vmulss xmm1, xmm1, xmm2
	vinsertps xmm1, xmm0, xmm1, 29
	vmovaps xmmword ptr [rbp - 160], xmm1
.if GAME_VERSION == 1002
	.byte 0xc4,0xe3,0x79,0x0c,0x05,0xb8,0x72,0x04,0x00,0x0e
.else
	.byte 0xc4,0xe3,0x79,0x0c,0x05,0x58,0x73,0x04,0x00,0x0e
.endif
	vmovaps xmmword ptr [rbp - 80], xmm0
	jmp .L124df1
.L124d62:
	movzx eax, byte ptr [r9 + 1]
	movzx edi, byte ptr [r9]
	movzx esi, byte ptr [r9 + 4]
	movzx ecx, byte ptr [r9 + 2]
	movzx edx, byte ptr [r9 + 6]
	vmovaps xmm3, xmmword ptr [rbp - 112]
	vmovd xmm1, eax
	vpinsrb xmm1, xmm1, byte ptr [r9 + 5], 2
	vmovd xmm0, edi
	shl ecx, 8
	shl edx, 8
	movzx eax, byte ptr [r9 + 7]
	vpinsrw xmm0, xmm0, esi, 1
	vpsllw xmm0, xmm0, 8
	vpor xmm0, xmm0, xmm1
	vmovd xmm1, ecx
	vpmovsxwd xmm0, xmm0
	vcvtdq2ps xmm0, xmm0
	vpinsrw xmm1, xmm1, edx, 1
	movzx edx, byte ptr [r9 + 3]
	add r9, 8
	mov qword ptr [rbp - 48], r9
	vmulps xmm0, xmm0, xmm3
	vmovd xmm2, edx
	vmovaps xmmword ptr [rbp - 80], xmm0
	vpinsrw xmm2, xmm2, eax, 1
	vpor xmm1, xmm1, xmm2
	vpmovsxwd xmm1, xmm1
	vcvtdq2ps xmm1, xmm1
	vmulps xmm1, xmm1, xmm3
.L124de9:
	vmovaps xmmword ptr [rbp - 160], xmm1
.L124df1:
	movzx eax, byte ptr [r8]
	movbe cx, word ptr [r8 + 2]
	mov rdi, r12
	lea rdx, [rbp - 256]
	and al, 24
	movzx esi, cx
	cmp al, 8
	sete bl
	call .L124490
	test eax, eax
	jle .L124c16
	vmovaps xmm12, xmmword ptr [rbp - 160]
	vmovaps xmm11, xmmword ptr [rbp - 80]
	vmovaps xmm2, xmmword ptr [rbp - 128]
	vmovd xmm1, ebx
	mov rdi, qword ptr [rbp - 256]
	mov r14d, eax
	mov r8d, eax
	vpbroadcastb xmm1, xmm1
	vpslld xmm1, xmm1, 31
	vmulps xmm0, xmm12, xmm12
	vfmadd231ps xmm0, xmm11, xmm11
	vsqrtps xmm0, xmm0
	vblendvps xmm0, xmm2, xmm0, xmm1
	vmulps xmm0, xmm0, xmmword ptr [rbp - 144]
	cmp eax, 9
	jae .L124e72
	xor eax, eax
	jmp .L1250fa
.L124e72:
	mov ecx, r8d
	mov eax, 8
	vmovshdup xmm1, xmm11
	vmovshdup xmm4, xmm12
	vmovshdup xmm6, xmm0
	vbroadcastss ymm2, xmm11
	vbroadcastss ymm3, xmm0
	vbroadcastss ymm5, xmm12
	and ecx, 7
	vbroadcastsd ymm1, xmm1
	vbroadcastsd ymm4, xmm4
	vbroadcastsd ymm6, xmm6
	cmove rcx, rax
	mov rax, r8
	sub rax, rcx
	lea rcx, [rdi + 104]
	mov rdx, rax
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L124ec0:
	movzx esi, word ptr [rcx - 104]
	vmovd xmm7, esi
	movzx esi, word ptr [rcx - 102]
	vpinsrw xmm7, xmm7, word ptr [rcx - 90], 1
	vmovd xmm8, esi
	vpinsrw xmm8, xmm8, word ptr [rcx - 88], 1
	vpinsrw xmm7, xmm7, word ptr [rcx - 76], 2
	vpinsrw xmm8, xmm8, word ptr [rcx - 74], 2
	vpinsrw xmm7, xmm7, word ptr [rcx - 62], 3
	vpinsrw xmm8, xmm8, word ptr [rcx - 60], 3
	vpinsrw xmm7, xmm7, word ptr [rcx - 48], 4
	vpinsrw xmm8, xmm8, word ptr [rcx - 46], 4
	vpinsrw xmm7, xmm7, word ptr [rcx - 34], 5
	vpinsrw xmm8, xmm8, word ptr [rcx - 32], 5
	vpinsrw xmm7, xmm7, word ptr [rcx - 20], 6
	vpinsrw xmm8, xmm8, word ptr [rcx - 18], 6
	vpinsrw xmm7, xmm7, word ptr [rcx - 6], 7
	vpinsrw xmm8, xmm8, word ptr [rcx - 4], 7
	vpmovsxwd ymm7, xmm7
	vpmovsxwd ymm8, xmm8
	vcvtdq2ps ymm7, ymm7
	vcvtdq2ps ymm8, ymm8
	vmulps ymm9, ymm8, ymm1
	vmulps ymm8, ymm8, ymm4
	vfmadd231ps ymm9, ymm2, ymm7
	vfmadd231ps ymm8, ymm5, ymm7
	vaddps ymm9, ymm9, ymm3
	vaddps ymm7, ymm8, ymm6
	vcvttps2dq ymm9, ymm9
	vcvttps2dq ymm7, ymm7
	vextracti128 xmm10, ymm9, 1
	vextracti128 xmm8, ymm7, 1
	vpextrw word ptr [rcx - 104], xmm9, 0
	vpextrw word ptr [rcx - 90], xmm9, 2
	vpextrw word ptr [rcx - 76], xmm9, 4
	vpextrw word ptr [rcx - 62], xmm9, 6
	vpextrw word ptr [rcx - 48], xmm10, 0
	vpextrw word ptr [rcx - 34], xmm10, 2
	vpextrw word ptr [rcx - 20], xmm10, 4
	vpextrw word ptr [rcx - 6], xmm10, 6
	vpextrw word ptr [rcx - 102], xmm7, 0
	vpextrw word ptr [rcx - 88], xmm7, 2
	vpextrw word ptr [rcx - 74], xmm7, 4
	vpextrw word ptr [rcx - 60], xmm7, 6
	vpextrw word ptr [rcx - 46], xmm8, 0
	vpextrw word ptr [rcx - 32], xmm8, 2
	vpextrw word ptr [rcx - 18], xmm8, 4
	vpextrw word ptr [rcx - 4], xmm8, 6
	movzx r9d, word ptr [rcx - 98]
	movzx esi, word ptr [rcx - 100]
	vmovd xmm8, r9d
	vpinsrw xmm8, xmm8, word ptr [rcx - 84], 1
	vmovd xmm7, esi
	vpinsrw xmm7, xmm7, word ptr [rcx - 86], 1
	vpinsrw xmm8, xmm8, word ptr [rcx - 70], 2
	vpinsrw xmm7, xmm7, word ptr [rcx - 72], 2
	vpinsrw xmm8, xmm8, word ptr [rcx - 56], 3
	vpinsrw xmm7, xmm7, word ptr [rcx - 58], 3
	vpinsrw xmm8, xmm8, word ptr [rcx - 42], 4
	vpinsrw xmm7, xmm7, word ptr [rcx - 44], 4
	vpinsrw xmm8, xmm8, word ptr [rcx - 28], 5
	vpinsrw xmm7, xmm7, word ptr [rcx - 30], 5
	vpinsrw xmm8, xmm8, word ptr [rcx - 14], 6
	vpinsrw xmm7, xmm7, word ptr [rcx - 16], 6
	vpinsrw xmm8, xmm8, word ptr [rcx], 7
	vpinsrw xmm7, xmm7, word ptr [rcx - 2], 7
	vpmovsxwd ymm8, xmm8
	vpmovsxwd ymm7, xmm7
	vcvtdq2ps ymm8, ymm8
	vcvtdq2ps ymm7, ymm7
	vmulps ymm9, ymm8, ymm1
	vmulps ymm8, ymm8, ymm4
	vfmadd231ps ymm9, ymm2, ymm7
	vfmadd231ps ymm8, ymm5, ymm7
	vaddps ymm9, ymm9, ymm3
	vaddps ymm7, ymm8, ymm6
	vcvttps2dq ymm9, ymm9
	vcvttps2dq ymm7, ymm7
	vextracti128 xmm10, ymm9, 1
	vextracti128 xmm8, ymm7, 1
	vpextrw word ptr [rcx - 100], xmm9, 0
	vpextrw word ptr [rcx - 86], xmm9, 2
	vpextrw word ptr [rcx - 72], xmm9, 4
	vpextrw word ptr [rcx - 58], xmm9, 6
	vpextrw word ptr [rcx - 44], xmm10, 0
	vpextrw word ptr [rcx - 30], xmm10, 2
	vpextrw word ptr [rcx - 16], xmm10, 4
	vpextrw word ptr [rcx - 2], xmm10, 6
	vpextrw word ptr [rcx - 98], xmm7, 0
	vpextrw word ptr [rcx - 84], xmm7, 2
	vpextrw word ptr [rcx - 70], xmm7, 4
	vpextrw word ptr [rcx - 56], xmm7, 6
	vpextrw word ptr [rcx - 42], xmm8, 0
	vpextrw word ptr [rcx - 28], xmm8, 2
	vpextrw word ptr [rcx - 14], xmm8, 4
	vpextrw word ptr [rcx], xmm8, 6
	add rcx, 112
	add rdx, -8
	jne .L124ec0
.L1250fa:
	mov rcx, r8
	lea rdx, [rax + rax]
	vshufps xmm1, xmm11, xmm12, 85
	vshufps xmm2, xmm11, xmm12, 0
	mov ebx, r15d
	vmovddup xmm0, xmm0
	mov qword ptr [rbp - 160], r8
	mov qword ptr [rbp - 80], rdi
	sub rcx, rax
	shl rax, 4
	vshufps xmm1, xmm1, xmm1, 216
	vshufps xmm2, xmm2, xmm2, 216
	sub rax, rdx
	add rax, rdi
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L125140:
	movzx esi, word ptr [rax + 2]
	movzx edx, word ptr [rax]
	vmovd xmm4, esi
	vpinsrw xmm4, xmm4, word ptr [rax + 6], 1
	vmovd xmm3, edx
	vpinsrw xmm3, xmm3, word ptr [rax + 4], 1
	vpmovsxwd xmm4, xmm4
	vpmovsxwd xmm3, xmm3
	vcvtdq2ps xmm4, xmm4
	vcvtdq2ps xmm3, xmm3
	vshufps xmm4, xmm4, xmm4, 80
	vshufps xmm3, xmm3, xmm3, 80
	vmulps xmm4, xmm1, xmm4
	vfmadd231ps xmm4, xmm2, xmm3
	vaddps xmm3, xmm0, xmm4
	vcvttps2dq xmm3, xmm3
	vpackssdw xmm3, xmm3, xmm3
	vmovq qword ptr [rax], xmm3
	add rax, 14
	dec rcx
	jne .L125140
	add r14d, ebx
	movsxd rdi, r14d
	lea rax, [rdi + rdi]
	shl rdi, 4
	sub rdi, rax
	vzeroupper
	call malloc
	test rax, rax
	je .L125316
	mov r15, rax
	test ebx, ebx
	jle .L125205
	test r13, r13
	je .L125205
	mov ebx, ebx
	mov rdi, r15
	mov rsi, r13
	lea rax, [rbx + rbx]
	shl rbx, 4
	sub rbx, rax
	mov rdx, rbx
	call memcpy_import
	mov rdx, qword ptr [rbp - 160]
	mov rsi, qword ptr [rbp - 80]
	mov rdi, r15
	add rdi, rbx
	lea rax, [rdx + rdx]
	shl rdx, 4
	sub rdx, rax
	call memcpy_import
	jmp .L125239
.L125205:
	mov rdx, qword ptr [rbp - 160]
	movsxd rax, ebx
	mov rsi, qword ptr [rbp - 80]
	mov rdi, r15
	lea rcx, [rax + rax]
	shl rax, 4
	sub rax, rcx
	add rdi, rax
	lea rax, [rdx + rdx]
	shl rdx, 4
	sub rdx, rax
	call memcpy_import
	test r13, r13
	je .L125241
.L125239:
	mov rdi, r13
	call free
.L125241:
	mov rdi, qword ptr [rbp - 80]
	call free
	mov r13, r15
	mov edx, r14d
	jmp .L124c1f
.L125255:
	mov r8, qword ptr [rbp - 112]
	movsxd rax, r14d
	mov rdi, qword ptr [rbp - 128]
	mov r9, rsi
	inc r14d
	lea rcx, [rax + rax]
	shl rax, 4
	sub rax, rcx
	mov byte ptr [r15 + rax + 12], 3
	lea ecx, [rsi + r8]
	mov rsi, qword ptr [rbp - 80]
	shr ecx
	mov word ptr [r15 + rax], cx
	lea edx, [rsi + rdi]
	shr edx
	mov word ptr [r15 + rax + 2], dx
	mov word ptr [r15 + rax + 4], r8w
	mov word ptr [r15 + rax + 6], di
	mov edi, dword ptr [rbp - 144]
.L1252a3:
	movsxd rax, r14d
	mov rdx, rax
	shl rdx, 4
	sub rdx, rax
	sub rdx, rax
	mov ecx, dword ptr [rbp - 48]
	mov byte ptr [r15 + rdx + 12], 3
	mov word ptr [r15 + rdx], cx
	mov word ptr [r15 + rdx + 2], di
	mov word ptr [r15 + rdx + 4], r9w
	jmp .L1252f3
.L1252cf:
	mov ecx, dword ptr [rbp - 48]
	mov byte ptr [rdi], 3
	mov word ptr [r8], cx
	mov ecx, dword ptr [rbp - 144]
	mov word ptr [rdi - 10], cx
	mov rcx, qword ptr [rbp - 112]
	mov word ptr [r15 + rdx + 4], cx
	mov rcx, qword ptr [rbp - 128]
	mov esi, ecx
.L1252f3:
	lea rcx, [rax + rax]
	shl rax, 4
	inc r14d
	sub rax, rcx
	mov word ptr [r15 + rax + 6], si
.L125307:
	mov rax, qword ptr [rbp - 184]
	mov qword ptr [rax], r15
	jmp .L1245be
.L125316:
	test r13, r13
	je .L125323
	mov rdi, r13
	call free
.L125323:
	mov rdi, qword ptr [rbp - 80]
	call free
	jmp .L1245bb
.L125331:
	movabs rdi, GAME_FFF0A112
	lea rax, [rip + pointer_1bd4d0]
	movabs rsi, GAME_FFF09EA5
	movabs rcx, GAME_FFF0A4C3
	mov edx, 1884
	add rdi, rax
	add rsi, rax
	add rcx, rax
	call call_abort
	ud2
	int3
	int3
	int3
	int3
	int3
	.size stbtt_GetGlyphShape_124490, . - stbtt_GetGlyphShape_124490
.endif

// Reads an index structure from a CFF buffer and returns its range.
.ifndef FROM_C_stbtt__cff_get_index_125900
	.section .text.stbtt__cff_get_index_125900,"ax",@progbits
	.globl stbtt__cff_get_index_125900
	.type stbtt__cff_get_index_125900,@function
stbtt__cff_get_index_125900:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov ecx, dword ptr [rdi + 8]
	mov esi, dword ptr [rdi + 12]
	xor eax, eax
	mov r11d, 0
	mov r8d, ecx
	cmp ecx, esi
	jge .L125941
	mov r9, qword ptr [rdi]
	lea r8d, [rcx + 1]
	movsxd rdx, ecx
	mov dword ptr [rdi + 8], r8d
	movzx r11d, byte ptr [r9 + rdx]
	shl r11d, 8
	cmp r8d, esi
	jl .L125946
.L125937:
	or r11d, eax
	jne .L125960
	jmp .L1259ec
.L125941:
	cmp r8d, esi
	jge .L125937
.L125946:
	mov rax, qword ptr [rdi]
	movsxd rdx, r8d
	inc r8d
	mov dword ptr [rdi + 8], r8d
	movzx eax, byte ptr [rax + rdx]
	or r11d, eax
	je .L1259ec
.L125960:
	lea rax, [rip + pointer_1bd4d0]
	cmp r8d, esi
	jge .L125a23
	mov rdx, qword ptr [rdi]
	lea r9d, [r8 + 1]
	movsxd r8, r8d
	mov dword ptr [rdi + 8], r9d
	movzx r10d, byte ptr [rdx + r8]
	lea r8d, [r10 - 1]
	cmp r8b, 4
	jae .L125a23
	imul r11d, r10d
	add r9d, r11d
	js .L125a48
	cmp esi, r9d
	jl .L125a48
	xor r8d, r8d
	mov dword ptr [rdi + 8], r9d
	jmp .L1259d1
.L1259b0:
	movsxd r11, r9d
	inc r9d
	mov dword ptr [rdi + 8], r9d
	movzx r11d, byte ptr [rdx + r11]
.L1259bf:
	mov ebx, r8d
	movzx r8d, r11b
	shl ebx, 8
	or r8d, ebx
	dec r10d
	je .L1259db
.L1259d1:
	cmp r9d, esi
	jl .L1259b0
	xor r11d, r11d
	jmp .L1259bf
.L1259db:
	add r8d, r9d
	dec r8d
	js .L125a48
	cmp esi, r8d
	jl .L125a48
	mov dword ptr [rdi + 8], r8d
.L1259ec:
	mov r9d, r8d
	sub r9d, ecx
	mov eax, r9d
	or eax, ecx
	js .L125a18
	xor eax, eax
	cmp esi, ecx
	jl .L125a1a
	mov edx, 0
	cmp esi, r8d
	jl .L125a1c
	add rcx, qword ptr [rdi]
	shl r9, 32
	mov rdx, r9
	mov rax, rcx
	jmp .L125a1c
.L125a18:
	xor eax, eax
.L125a1a:
	xor edx, edx
.L125a1c:
	add rsp, 8
	pop rbx
	pop rbp
	ret
.L125a23:
	movabs rdi, GAME_FFF0A055
	movabs rsi, GAME_FFF09EA5
	movabs rcx, GAME_FFF0A6A3
	mov edx, 1217
	jmp .L125a6b
.L125a48:
	movabs rdi, GAME_FFF0A693
	movabs rsi, GAME_FFF09EA5
	movabs rcx, GAME_FFF0A379
	mov edx, 1169
.L125a6b:
	add rdi, rax
	add rsi, rax
	add rcx, rax
	call call_abort
	ud2
	int3
	int3
	int3
	int3
	int3
	.size stbtt__cff_get_index_125900, . - stbtt__cff_get_index_125900
.endif

// Returns one item of a CFF index.
.ifndef FROM_C_stbtt__cff_index_get_125a80
	.section .text.stbtt__cff_index_get_125a80,"ax",@progbits
	.globl stbtt__cff_index_get_125a80
	.type stbtt__cff_index_get_125a80,@function
stbtt__cff_index_get_125a80:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	lea r8, [rip + pointer_1bd4d0]
	test rsi, rsi
	js .L125ba5
	shr rsi, 32
	xor ecx, ecx
	mov r9d, 0
	mov eax, 0
	test esi, esi
	jle .L125ab7
	movzx eax, byte ptr [rdi]
	mov r9d, 1
	shl eax, 8
.L125ab7:
	cmp r9d, esi
	jge .L125ac6
	mov ecx, r9d
	inc r9d
	movzx ecx, byte ptr [rdi + rcx]
.L125ac6:
	or eax, ecx
	cmp r9d, esi
	jge .L125ad9
	mov ecx, r9d
	inc r9d
	movzx ecx, byte ptr [rdi + rcx]
	jmp .L125adb
.L125ad9:
	xor ecx, ecx
.L125adb:
	cmp eax, edx
	jbe .L125bca
	lea r10d, [rcx - 1]
	cmp r10b, 4
	jae .L125bef
	movzx ecx, cl
	imul edx, ecx
	add edx, r9d
	cmp edx, esi
	ja .L125ba5
	xor r8d, r8d
	mov r9d, ecx
	jmp .L125b2d
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L125b10:
	movsxd r10, edx
	inc edx
	movzx r10d, byte ptr [rdi + r10]
.L125b1a:
	mov r11d, r8d
	movzx r8d, r10b
	shl r11d, 8
	or r8d, r11d
	dec r9d
	je .L125b36
.L125b2d:
	cmp edx, esi
	jl .L125b10
	xor r10d, r10d
	jmp .L125b1a
.L125b36:
	xor r9d, r9d
	mov r10d, ecx
	jmp .L125b5c
	.byte 0x66,0x90
.L125b40:
	movsxd r11, edx
	inc edx
	movzx r11d, byte ptr [rdi + r11]
.L125b4a:
	mov ebx, r9d
	movzx r9d, r11b
	shl ebx, 8
	or r9d, ebx
	dec r10d
	je .L125b65
.L125b5c:
	cmp edx, esi
	jl .L125b40
	xor r11d, r11d
	jmp .L125b4a
.L125b65:
	inc eax
	sub r9d, r8d
	imul eax, ecx
	mov edx, r9d
	lea ecx, [rax + r8 + 2]
	or edx, ecx
	js .L125b9a
	xor eax, eax
	sub esi, ecx
	jl .L125b9c
	mov edx, 0
	cmp esi, r9d
	jl .L125b9e
	mov eax, ecx
	shl r9, 32
	add rdi, rax
	mov rdx, r9
	mov rax, rdi
	jmp .L125b9e
.L125b9a:
	xor eax, eax
.L125b9c:
	xor edx, edx
.L125b9e:
	add rsp, 8
	pop rbx
	pop rbp
	ret
.L125ba5:
	movabs rdi, GAME_FFF0A693
	movabs rsi, GAME_FFF09EA5
	movabs rcx, GAME_FFF0A379
	mov edx, 1169
	jmp .L125c12
.L125bca:
	movabs rdi, GAME_FFF0A22C
	movabs rsi, GAME_FFF09EA5
	movabs rcx, GAME_FFF09C78
	mov edx, 1286
	jmp .L125c12
.L125bef:
	movabs rdi, GAME_FFF0A22C
	movabs rsi, GAME_FFF09EA5
	movabs rcx, GAME_FFF0A6A3
	mov edx, 1287
.L125c12:
	add rdi, r8
	add rsi, r8
	add rcx, r8
	call call_abort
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
	int3
	int3
	int3
	int3
	.size stbtt__cff_index_get_125a80, . - stbtt__cff_index_get_125a80
.endif

// Finds a key in a CFF dictionary and reads its integers.
.ifndef FROM_C_stbtt__dict_get_ints_125c30
	.section .text.stbtt__dict_get_ints_125c30,"ax",@progbits
	.globl stbtt__dict_get_ints_125c30
	.type stbtt__dict_get_ints_125c30,@function
stbtt__dict_get_ints_125c30:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov eax, dword ptr [rdi + 12]
	test eax, eax
	js .L125e0c
	mov r15, rdi
	mov dword ptr [rdi + 8], 0
	je .L125dfd
	mov rbx, rcx
	mov r14d, edx
	mov r12d, esi
	xor r13d, r13d
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L125c70:
	cmp r13d, eax
	jge .L125d30
	mov ecx, r13d
	jmp .L125c98
	.byte 0x66,0x90
.L125c80:
	mov rdi, r15
	call stbtt__cff_int_125f70
	mov ecx, dword ptr [r15 + 8]
	mov eax, dword ptr [r15 + 12]
.L125c90:
	cmp ecx, eax
	jge .L125d70
.L125c98:
	mov rdx, qword ptr [r15]
	movsxd rdi, ecx
	movzx esi, byte ptr [rdx + rdi]
	cmp sil, 28
	jb .L125d40
	cmp sil, 30
	jne .L125c80
	cmp ecx, -2
	jle .L125e0c
	lea r8d, [rcx + 1]
	lea r9, [rdi + 1]
	movsxd rsi, eax
	mov dword ptr [r15 + 8], r8d
	cmp r9, rsi
	jne .L125ce0
	mov ecx, r8d
	jmp .L125c90
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L125ce0:
	add rsi, -2
	inc ecx
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L125cf0:
	inc ecx
	mov dword ptr [r15 + 8], ecx
	movzx r8d, byte ptr [rdx + rdi + 1]
	mov r9d, r8d
	not r9d
	test r9b, 15
	je .L125c90
	and r8d, -16
	cmp r8d, 240
	je .L125c90
	lea r8, [rdi + 1]
	cmp rsi, rdi
	mov rdi, r8
	jne .L125cf0
	jmp .L125c90
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L125d30:
	mov esi, r13d
	mov ecx, r13d
	xor edi, edi
	cmp edi, r12d
	jne .L125d79
	jmp .L125d96
	nop
.L125d40:
	lea rsi, [rdi + 1]
	mov dword ptr [r15 + 8], esi
	movzx edi, byte ptr [rdx + rdi]
	cmp edi, 12
	jne .L125d74
	cmp esi, eax
	jge .L125d86
	lea edi, [rcx + 2]
	mov dword ptr [r15 + 8], edi
	movzx edx, byte ptr [rdx + rsi]
	mov esi, edi
	jmp .L125d88
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L125d70:
	mov esi, ecx
	xor edi, edi
.L125d74:
	cmp edi, r12d
	je .L125d96
.L125d79:
	mov r13d, esi
	cmp esi, eax
	jl .L125c70
	jmp .L125dfd
.L125d86:
	xor edx, edx
.L125d88:
	movzx edi, dl
	or edi, 256
	cmp edi, r12d
	jne .L125d79
.L125d96:
	mov edx, ecx
	sub edx, r13d
	mov esi, edx
	or esi, r13d
	js .L125dfd
	cmp eax, r13d
	jl .L125dfd
	cmp eax, ecx
	jl .L125dfd
	mov eax, r13d
	add rax, qword ptr [r15]
	shl rdx, 32
	mov qword ptr [rbp - 56], rax
	mov qword ptr [rbp - 48], rdx
	test r14d, r14d
	jle .L125dfd
	cmp ecx, r13d
	je .L125dfd
	mov r15d, r14d
	mov r12d, 1
	lea r14, [rbp - 56]
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L125de0:
	mov rdi, r14
	call stbtt__cff_int_125f70
	mov dword ptr [rbx + 4*r12 - 4], eax
	cmp r12, r15
	jae .L125dfd
	mov eax, dword ptr [rbp - 44]
	inc r12
	cmp dword ptr [rbp - 48], eax
	jl .L125de0
.L125dfd:
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L125e0c:
	movabs rdi, GAME_FFF0A693
	lea rax, [rip + pointer_1bd4d0]
	movabs rsi, GAME_FFF09EA5
	movabs rcx, GAME_FFF0A379
	mov edx, 1169
	add rdi, rax
	add rsi, rax
	add rcx, rax
	call call_abort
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
	.size stbtt__dict_get_ints_125c30, . - stbtt__dict_get_ints_125c30
.endif

// Locates the local subroutine index of a CFF font dictionary.
.ifndef FROM_C_stbtt__get_subrs_125e50
	.section .text.stbtt__get_subrs_125e50,"ax",@progbits
	.globl stbtt__get_subrs_125e50
	.type stbtt__get_subrs_125e50,@function
stbtt__get_subrs_125e50:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 72
	mov qword ptr [rbp - 88], rdx
	mov qword ptr [rbp - 56], rdi
	mov r14, rdi
	mov qword ptr [rbp - 80], rcx
	mov rbx, rsi
	mov qword ptr [rbp - 48], rsi
	lea rdi, [rbp - 88]
	lea rcx, [rbp - 40]
	mov esi, 18
	mov edx, 2
	mov dword ptr [rbp - 28], 0
	mov qword ptr [rbp - 40], 0
	call stbtt__dict_get_ints_125c30
	mov r15d, dword ptr [rbp - 36]
	xor eax, eax
	mov edx, 0
	test r15, r15
	je .L125f21
	mov ecx, dword ptr [rbp - 40]
	test ecx, ecx
	je .L125f21
	mov eax, ecx
	shr rbx, 32
	or eax, r15d
	js .L125edc
	mov esi, ebx
	xor eax, eax
	sub esi, r15d
	jl .L125ede
	mov edx, 0
	cmp esi, ecx
	jl .L125ee0
	add r14, r15
	shl rcx, 32
	mov rax, r14
	mov rdx, rcx
	jmp .L125ee0
.L125edc:
	xor eax, eax
.L125ede:
	xor edx, edx
.L125ee0:
	mov qword ptr [rbp - 72], rax
	mov qword ptr [rbp - 64], rdx
	lea rdi, [rbp - 72]
	lea rcx, [rbp - 28]
	mov esi, 19
	mov edx, 1
	call stbtt__dict_get_ints_125c30
	mov eax, dword ptr [rbp - 28]
	test eax, eax
	je .L125f1d
	add eax, r15d
	js .L125f2c
	cmp eax, ebx
	jg .L125f2c
	lea rdi, [rbp - 56]
	mov dword ptr [rbp - 48], eax
	call stbtt__cff_get_index_125900
	jmp .L125f21
.L125f1d:
	xor eax, eax
	xor edx, edx
.L125f21:
	add rsp, 72
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
.L125f2c:
	lea rax, [rip + pointer_1bd4d0]
	movabs rdi, GAME_FFF0A693
	movabs rsi, GAME_FFF09EA5
	movabs rcx, GAME_FFF0A379
	mov edx, 1169
	add rdi, rax
	add rsi, rax
	add rcx, rax
	call call_abort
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
	.size stbtt__get_subrs_125e50, . - stbtt__get_subrs_125e50
.endif

// Decodes one variable-length integer from a CFF buffer.
.ifndef FROM_C_stbtt__cff_int_125f70
	.section .text.stbtt__cff_int_125f70,"ax",@progbits
	.globl stbtt__cff_int_125f70
	.type stbtt__cff_int_125f70,@function
stbtt__cff_int_125f70:
	movsxd r8, dword ptr [rdi + 8]
	mov esi, dword ptr [rdi + 12]
	cmp r8d, esi
	jge .L1260b0
	mov rcx, qword ptr [rdi]
	lea rdx, [r8 + 1]
	mov dword ptr [rdi + 8], edx
	movzx r9d, byte ptr [rcx + r8]
	lea eax, [r9 - 32]
	cmp al, -42
	ja .L125fa2
	add r9d, 4294967157
	mov eax, r9d
	ret
.L125fa2:
	lea eax, [r9 + 9]
	cmp al, 3
	ja .L125fc8
	shl r9d, 8
	xor eax, eax
	cmp edx, esi
	jge .L125fbf
	lea eax, [r8 + 2]
	mov dword ptr [rdi + 8], eax
	movzx eax, byte ptr [rcx + rdx]
.L125fbf:
	lea eax, [r9 + rax - 63124]
	ret
.L125fc8:
	lea eax, [r9 + 5]
	cmp al, 3
	ja .L125ff3
	xor eax, eax
	cmp edx, esi
	jge .L125fe3
	lea eax, [r8 + 2]
	mov dword ptr [rdi + 8], eax
	movzx eax, byte ptr [rcx + r8 + 1]
.L125fe3:
	shl r9d, 8
	or r9d, eax
	mov eax, 64148
	sub eax, r9d
	ret
.L125ff3:
	cmp r9d, 29
	je .L12601b
	cmp r9d, 28
	jne .L1260b0
	xor r9d, r9d
	mov eax, 0
	cmp edx, esi
	jl .L126086
	cmp edx, esi
	jl .L12609e
.L126017:
	or eax, r9d
	ret
.L12601b:
	xor r9d, r9d
	mov eax, 0
	cmp edx, esi
	jge .L126039
	add r8d, 2
	mov dword ptr [rdi + 8], r8d
	movzx eax, byte ptr [rcx + rdx]
	mov edx, r8d
	shl eax, 8
.L126039:
	cmp edx, esi
	jge .L12604a
	movsxd r8, edx
	inc edx
	mov dword ptr [rdi + 8], edx
	movzx r9d, byte ptr [rcx + r8]
.L12604a:
	or eax, r9d
	xor r8d, r8d
	cmp edx, esi
	jge .L126067
	movsxd r9, edx
	inc edx
	mov dword ptr [rdi + 8], edx
	movzx r9d, byte ptr [rcx + r9]
	shl r9d, 8
	jmp .L12606a
.L126067:
	xor r9d, r9d
.L12606a:
	shl eax, 16
	or eax, r9d
	cmp edx, esi
	jge .L126082
	lea esi, [rdx + 1]
	movsxd rdx, edx
	mov dword ptr [rdi + 8], esi
	movzx r8d, byte ptr [rcx + rdx]
.L126082:
	or eax, r8d
	ret
.L126086:
	lea edx, [r8 + 2]
	mov dword ptr [rdi + 8], edx
	movzx eax, byte ptr [rcx + r8 + 1]
	shl eax, 8
	cmp edx, esi
	jge .L126017
.L12609e:
	lea esi, [rdx + 1]
	movsxd rdx, edx
	mov dword ptr [rdi + 8], esi
	movzx r9d, byte ptr [rcx + rdx]
	or eax, r9d
	ret
.L1260b0:
	push rbp
	lea rax, [rip + pointer_1bd4d0]
	movabs rdi, GAME_FFF0A618
	movabs rsi, GAME_FFF09EA5
	movabs rcx, GAME_FFF0A4C3
	mov edx, 1232
	mov rbp, rsp
	add rdi, rax
	add rsi, rax
	add rcx, rax
	call call_abort
	ud2
	int3
	int3
	.size stbtt__cff_int_125f70, . - stbtt__cff_int_125f70
.endif

// Interprets a Type 2 charstring into glyph outline operations.
.ifndef FROM_C_stbtt__run_charstring_1260f0
	.section .text.stbtt__run_charstring_1260f0,"ax",@progbits
	.globl stbtt__run_charstring_1260f0
	.type stbtt__run_charstring_1260f0,@function
stbtt__run_charstring_1260f0:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 568
	mov r14d, esi
	mov rsi, qword ptr [rdi + 128]
	mov rax, qword ptr [rdi + 120]
	mov rcx, rdi
	mov rbx, rdx
	mov edx, r14d
	mov qword ptr [rbp - 104], rcx
	mov qword ptr [rbp - 376], rsi
	mov qword ptr [rbp - 72], rax
	mov rdi, qword ptr [rdi + 88]
	mov rsi, qword ptr [rcx + 96]
	call stbtt__cff_index_get_125a80
	mov qword ptr [rbp - 64], rax
	mov rax, rdx
	xor r12d, r12d
	mov qword ptr [rbp - 56], rdx
	shr rax, 32
	cmp edx, eax
	jge .L1271ce
	lea ecx, [r14 + 1]
	vbroadcastss xmm0, dword ptr [rip + int_16c7a0]
	vbroadcastss xmm2, dword ptr [rip + int_16c9d8]
	vbroadcastss xmm1, dword ptr [rip + int_16c7a0]
	lea r12, [rip + jpt_126216]
	xor r13d, r13d
	mov dword ptr [rbp - 44], 1
	mov dword ptr [rbp - 84], 0
	mov qword ptr [rbp - 384], rcx
	mov rcx, qword ptr [rbp - 104]
	add rcx, 112
	mov qword ptr [rbp - 392], rcx
	xor ecx, ecx
	mov qword ptr [rbp - 112], rcx
	xor ecx, ecx
	vmovaps xmmword ptr [rbp - 432], xmm0
	vmovaps xmmword ptr [rbp - 448], xmm2
	vmovaps xmmword ptr [rbp - 416], xmm1
	mov qword ptr [rbp - 96], rcx
	jmp .L1261ee
	mov eax, r13d
	mov rcx, qword ptr [rbp - 112]
	shr eax, 31
	add eax, r13d
	xor r13d, r13d
	sar eax
	add ecx, eax
	mov qword ptr [rbp - 112], rcx
	.byte 0x0f,0x1f,0x40,0x00
.L1261e0:
	mov edx, dword ptr [rbp - 56]
	mov eax, dword ptr [rbp - 52]
	cmp edx, eax
	jge .L1271cb
.L1261ee:
	mov rsi, qword ptr [rbp - 64]
	movsxd rdi, edx
	lea rcx, [rdi + 1]
	mov dword ptr [rbp - 56], ecx
	movzx r15d, byte ptr [rsi + rdi]
	mov edi, r15d
	dec edi
	cmp edi, 30
	ja .L12672c
	movsxd rdi, dword ptr [r12 + 4*rdi]
	add rdi, r12
	jmp rdi
	cmp dword ptr [rbp - 44], 0
	je .L126930
	mov edx, r13d
	mov rsi, qword ptr [rbp - 112]
	shr edx, 31
	add edx, r13d
	sar edx
	add esi, edx
	mov rdx, rsi
	jmp .L126934
	cmp r13d, 4
	jl .L1271cb
	mov r12d, r13d
	and r12d, 1
	lea eax, [r12 + 3]
	cmp eax, r13d
	jae .L126f90
	vxorps xmm1, xmm1, xmm1
	test r12d, r12d
	je .L12626b
	vmovss xmm1, dword ptr [rbp - 368]
.L12626b:
	mov eax, eax
	vmovss xmm7, dword ptr [rbp + 4*r12 - 368]
	vmovss xmm2, dword ptr [rbp + 4*r12 - 364]
	vmovss xmm3, dword ptr [rbp + 4*r12 - 360]
	vmovss xmm6, dword ptr [rbp + 4*rax - 368]
	cmp r15b, 27
	jne .L12696b
	vxorps xmm5, xmm5, xmm5
	mov rdi, rbx
	vmovaps xmm0, xmm7
	vmovaps xmm4, xmm6
	jmp .L12697e
	mov rax, qword ptr [rbp - 96]
	test eax, eax
	jle .L1271cb
	dec eax
	mov qword ptr [rbp - 96], rax
	shl rax, 4
	vmovups xmm0, xmmword ptr [rbp + rax - 608]
	vmovaps xmmword ptr [rbp - 64], xmm0
	jmp .L1261e0
	xor r15d, r15d
	mov r12d, 0
	cmp r13d, 4
	jge .L127104
	jmp .L1271ce
	xor r12d, r12d
	cmp r13d, 8
	jl .L1271ce
	mov qword ptr [rbp - 128], r14
	lea r14d, [r13 - 2]
	mov r15, -6
	add r14, -11
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L126320:
	vmovss xmm0, dword ptr [rbp + 4*r15 - 344]
	vmovss xmm1, dword ptr [rbp + 4*r15 - 340]
	vmovss xmm2, dword ptr [rbp + 4*r15 - 336]
	vmovss xmm3, dword ptr [rbp + 4*r15 - 332]
	vmovss xmm4, dword ptr [rbp + 4*r15 - 328]
	vmovss xmm5, dword ptr [rbp + 4*r15 - 324]
	mov rdi, rbx
	call stbtt__csctx_rccurve_to_127310
	add r15, 6
	cmp r15, r14
	jl .L126320
	mov r14, qword ptr [rbp - 128]
	lea eax, [r15 + 7]
	cmp eax, r13d
	jge .L1271ce
	vmovsd xmm0, qword ptr [rbp + 4*r15 - 344]
	vmovsd xmm1, qword ptr [rbx + 16]
	vaddps xmm0, xmm0, xmm1
	vmovlps qword ptr [rbx + 16], xmm0
	vcvttps2dq xmm0, xmm0
	cmp dword ptr [rbx], 0
	je .L126a46
	vmovd eax, xmm0
	lea r12, [rip + jpt_126216]
	cmp dword ptr [rbx + 28], eax
	jl .L1263b9
	cmp dword ptr [rbx + 4], 0
	jne .L1263bc
.L1263b9:
	mov dword ptr [rbx + 28], eax
.L1263bc:
	vpextrd ecx, xmm0, 1
	cmp dword ptr [rbx + 36], ecx
	jl .L1263cd
	cmp dword ptr [rbx + 4], 0
	jne .L1263d0
.L1263cd:
	mov dword ptr [rbx + 36], ecx
.L1263d0:
	cmp dword ptr [rbx + 24], eax
	jg .L1263db
	cmp dword ptr [rbx + 4], 0
	jne .L1263de
.L1263db:
	mov dword ptr [rbx + 24], eax
.L1263de:
	cmp dword ptr [rbx + 32], ecx
	jg .L1263e9
	cmp dword ptr [rbx + 4], 0
	jne .L1263ec
.L1263e9:
	mov dword ptr [rbx + 32], ecx
.L1263ec:
	mov dword ptr [rbx + 4], 1
	mov eax, dword ptr [rbx + 48]
	jmp .L126a7a
	cmp r13d, 2
	jl .L1271cb
	mov eax, r13d
	mov ecx, 1
	jmp .L126451
	nop
.L126410:
	movsxd rdx, dword ptr [rbx + 48]
	mov rsi, qword ptr [rbx + 40]
	vpshuflw xmm0, xmm0, 232
	mov r8, rdx
	shl r8, 4
	sub r8, rdx
	sub r8, rdx
	mov byte ptr [rsi + r8 + 12], 2
	vmovd dword ptr [rsi + r8], xmm0
	mov qword ptr [rsi + r8 + 4], 0
.L12643f:
	inc edx
	add rcx, 2
	mov dword ptr [rbx + 48], edx
	cmp rcx, rax
	jae .L1268c8
.L126451:
	vmovsd xmm0, qword ptr [rbp + 4*rcx - 372]
	vmovsd xmm1, qword ptr [rbx + 16]
	vaddps xmm0, xmm0, xmm1
	vmovlps qword ptr [rbx + 16], xmm0
	vcvttps2dq xmm0, xmm0
	cmp dword ptr [rbx], 0
	je .L126410
	vmovd edx, xmm0
	cmp dword ptr [rbx + 28], edx
	jl .L126480
	cmp dword ptr [rbx + 4], 0
	jne .L126483
.L126480:
	mov dword ptr [rbx + 28], edx
.L126483:
	vpextrd esi, xmm0, 1
	cmp dword ptr [rbx + 36], esi
	jl .L1264a0
	cmp dword ptr [rbx + 4], 0
	je .L1264a0
	cmp dword ptr [rbx + 24], edx
	jle .L1264a8
	jmp .L1264c0
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L1264a0:
	mov dword ptr [rbx + 36], esi
	cmp dword ptr [rbx + 24], edx
	jg .L1264c0
.L1264a8:
	cmp dword ptr [rbx + 4], 0
	je .L1264c0
	cmp dword ptr [rbx + 32], esi
	jg .L1264ce
	jmp .L1264c8
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1264c0:
	mov dword ptr [rbx + 24], edx
	cmp dword ptr [rbx + 32], esi
	jg .L1264ce
.L1264c8:
	cmp dword ptr [rbx + 4], 0
	jne .L1264d1
.L1264ce:
	mov dword ptr [rbx + 32], esi
.L1264d1:
	mov dword ptr [rbx + 4], 1
	mov edx, dword ptr [rbx + 48]
	jmp .L12643f
	xor r12d, r12d
	cmp ecx, eax
	jge .L1271ce
	add edx, 2
	mov dword ptr [rbp - 56], edx
	movzx eax, byte ptr [rsi + rcx]
	add eax, -34
	cmp eax, 3
	ja .L1271ce
	lea rcx, [rip + jpt_12650F]
	movsxd rax, dword ptr [rcx + 4*rax]
	add rax, rcx
	jmp rax
	cmp r13d, 7
	jl .L1271ce
	vmovss xmm1, dword ptr [rbp - 352]
	vmovss xmm3, dword ptr [rbp - 360]
	vmovss xmm0, dword ptr [rbp - 368]
	vmovss xmm2, dword ptr [rbp - 364]
	vmovss xmm4, dword ptr [rbp - 356]
	vxorps xmm5, xmm5, xmm5
	mov rdi, rbx
	vmovss dword ptr [rbp - 176], xmm1
	vmovss xmm1, dword ptr [rbp - 348]
	vmovaps xmmword ptr [rbp - 144], xmm3
	vmovss dword ptr [rbp - 160], xmm1
	vmovss xmm1, dword ptr [rbp - 344]
	vmovss dword ptr [rbp - 128], xmm1
	vxorps xmm1, xmm1, xmm1
	call stbtt__csctx_rccurve_to_127310
	vmovaps xmm0, xmmword ptr [rbp - 144]
	vmovss xmm2, dword ptr [rbp - 160]
	vmovss xmm4, dword ptr [rbp - 128]
	vxorps xmm1, xmm1, xmm1
	vxorps xmm5, xmm5, xmm5
	mov rdi, rbx
	vxorps xmm3, xmm0, xmmword ptr [rbp - 432]
	vmovss xmm0, dword ptr [rbp - 176]
	jmp .L126926
	xor r15d, r15d
	mov r12d, 0
	cmp r13d, 4
	jge .L127165
	jmp .L1271ce
	xor r12d, r12d
	cmp r13d, 8
	jl .L1271ce
	lea eax, [r13 - 6]
	mov ecx, 2
	jmp .L126637
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1265f0:
	movsxd rdx, dword ptr [rbx + 48]
	mov rsi, qword ptr [rbx + 40]
	vpshuflw xmm0, xmm0, 232
	mov r8, rdx
	shl r8, 4
	sub r8, rdx
	sub r8, rdx
	mov byte ptr [rsi + r8 + 12], 2
	vmovd dword ptr [rsi + r8], xmm0
	mov qword ptr [rsi + r8 + 4], 0
.L12661f:
	inc edx
	mov dword ptr [rbx + 48], edx
	lea rdx, [rcx + 2]
	inc rcx
	cmp rcx, rax
	mov rcx, rdx
	jae .L1268d0
.L126637:
	vmovsd xmm0, qword ptr [rbp + 4*rcx - 376]
	vmovsd xmm1, qword ptr [rbx + 16]
	vaddps xmm0, xmm0, xmm1
	vmovlps qword ptr [rbx + 16], xmm0
	vcvttps2dq xmm0, xmm0
	cmp dword ptr [rbx], 0
	je .L1265f0
	vmovd edx, xmm0
	cmp dword ptr [rbx + 28], edx
	jl .L126666
	cmp dword ptr [rbx + 4], 0
	jne .L126669
.L126666:
	mov dword ptr [rbx + 28], edx
.L126669:
	vpextrd esi, xmm0, 1
	cmp dword ptr [rbx + 36], esi
	jl .L126690
	cmp dword ptr [rbx + 4], 0
	je .L126690
	cmp dword ptr [rbx + 24], edx
	jle .L126698
	jmp .L1266b0
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L126690:
	mov dword ptr [rbx + 36], esi
	cmp dword ptr [rbx + 24], edx
	jg .L1266b0
.L126698:
	cmp dword ptr [rbx + 4], 0
	je .L1266b0
	cmp dword ptr [rbx + 32], esi
	jg .L1266be
	jmp .L1266b8
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1266b0:
	mov dword ptr [rbx + 24], edx
	cmp dword ptr [rbx + 32], esi
	jg .L1266be
.L1266b8:
	cmp dword ptr [rbx + 4], 0
	jne .L1266c1
.L1266be:
	mov dword ptr [rbx + 32], esi
.L1266c1:
	mov dword ptr [rbx + 4], 1
	mov edx, dword ptr [rbx + 48]
	jmp .L12661f
	test r13d, r13d
	jle .L1271cb
	dec r13d
	vxorps xmm1, xmm1, xmm1
	vmovss xmm0, dword ptr [rbp + 4*r13 - 368]
	jmp .L1267af
	xor r12d, r12d
	test r13d, r13d
	jle .L1271ce
	cmp r12d, r13d
	jge .L126f90
	jmp .L126f9f
	xor r12d, r12d
	test r13d, r13d
	jle .L1271ce
	cmp r12d, r13d
	jge .L126f90
	jmp .L12704e
	mov r10d, dword ptr [rbp - 84]
	jmp .L126e64
.L12672c:
	xor r12d, r12d
	cmp r15b, 31
	ja .L12673f
	cmp r15b, 28
	jne .L1271ce
.L12673f:
	cmp r15b, -1
	je .L126a11
	test edx, edx
	js .L1271f3
	cmp eax, edx
	jl .L1271f3
	lea rdi, [rbp - 64]
	mov dword ptr [rbp - 56], edx
	call stbtt__cff_int_125f70
	cwde
	vcvtsi2ss xmm0, xmm9, eax
	cmp r13d, 47
	jle .L126d61
	jmp .L1271ce
	cmp r13d, 2
	jl .L1271cb
	lea eax, [r13 - 2]
	dec r13d
	vmovss xmm0, dword ptr [rbp + 4*rax - 368]
	jmp .L1267a5
	test r13d, r13d
	jle .L1271cb
	dec r13d
	vxorps xmm0, xmm0, xmm0
.L1267a5:
	vmovss xmm1, dword ptr [rbp + 4*r13 - 368]
.L1267af:
	mov rdi, rbx
	call stbtt__csctx_rline_to_127230
	jmp .L12695c
	cmp dword ptr [rbp - 84], 0
	mov r10d, 1
	jne .L126e64
	mov rax, qword ptr [rbp - 104]
	mov eax, dword ptr [rax + 164]
	test eax, eax
	je .L126e64
	js .L1271f3
	mov rcx, qword ptr [rbp - 104]
	mov rcx, qword ptr [rcx + 152]
	movzx esi, byte ptr [rcx]
	test esi, esi
	je .L126d75
	mov edx, 0
	mov qword ptr [rbp - 72], rdx
	mov edx, 0
	cmp esi, 3
	jne .L126e5d
	xor edx, edx
	mov esi, 1
	mov edi, 0
	cmp eax, 1
	je .L12682e
	movzx edi, byte ptr [rcx + 1]
	mov esi, 2
	shl edi, 8
.L12682e:
	cmp esi, eax
	jae .L12683a
	mov edx, esi
	inc esi
	movzx edx, byte ptr [rcx + rdx]
.L12683a:
	xor r9d, r9d
	cmp esi, eax
	jae .L126d95
	mov r8d, esi
	inc esi
	movzx r8d, byte ptr [rcx + r8]
	shl r8d, 8
	jmp .L126d98
	cmp r13d, 6
	jl .L1271cb
	mov r12, r14
	mov r14d, r13d
	mov r15d, 5
	.byte 0x66,0x90
.L126870:
	vmovss xmm0, dword ptr [rbp + 4*r15 - 388]
	vmovss xmm1, dword ptr [rbp + 4*r15 - 384]
	vmovss xmm2, dword ptr [rbp + 4*r15 - 380]
	vmovss xmm3, dword ptr [rbp + 4*r15 - 376]
	vmovss xmm4, dword ptr [rbp + 4*r15 - 372]
	vmovss xmm5, dword ptr [rbp + 4*r15 - 368]
	mov rdi, rbx
	call stbtt__csctx_rccurve_to_127310
	add r15, 6
	cmp r15, r14
	jb .L126870
	xor r13d, r13d
	mov r14, r12
	jmp .L126f93
.L1268c8:
	xor r13d, r13d
	jmp .L1261e0
.L1268d0:
	lea rax, [rdx + 3]
	cmp eax, r13d
	jge .L1271ce
	mov ecx, edx
	vmovss xmm0, dword ptr [rbp + 4*rdx - 376]
	vmovss xmm1, dword ptr [rbp + 4*rdx - 372]
	mov eax, eax
	mov rdi, rbx
	and ecx, -2
	vmovss xmm5, dword ptr [rbp + 4*rax - 368]
	vmovss xmm2, dword ptr [rbp + 4*rcx - 368]
	lea ecx, [rdx + 1]
	add edx, 2
	and edx, -2
	vmovss xmm3, dword ptr [rbp + 4*rcx - 368]
	vmovss xmm4, dword ptr [rbp + 4*rdx - 368]
.L126926:
	call stbtt__csctx_rccurve_to_127310
	jmp .L126f90
.L126930:
	mov rdx, qword ptr [rbp - 112]
.L126934:
	lea esi, [rdx + 7]
	mov rdi, rdx
	mov qword ptr [rbp - 112], rdx
	add edx, 14
	test esi, esi
	cmovns edx, esi
	sar edx, 3
	add edx, ecx
	js .L1271f3
	cmp eax, edx
	jl .L1271f3
	mov dword ptr [rbp - 56], edx
.L12695c:
	mov dword ptr [rbp - 44], 0
	xor r13d, r13d
	jmp .L1261e0
.L12696b:
	vmovaps xmm0, xmm1
	vxorps xmm4, xmm4, xmm4
	mov rdi, rbx
	vmovaps xmm1, xmm7
	vmovaps xmm5, xmm6
.L12697e:
	call stbtt__csctx_rccurve_to_127310
	lea eax, [r12 + 7]
	cmp eax, r13d
	jb .L1269ca
	jmp .L126f90
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1269a0:
	vxorps xmm0, xmm0, xmm0
	vxorps xmm4, xmm4, xmm4
	mov rdi, rbx
	vmovaps xmm1, xmm7
	vmovaps xmm5, xmm6
.L1269b3:
	call stbtt__csctx_rccurve_to_127310
	add r12, 4
	lea eax, [r12 + 7]
	cmp eax, r13d
	jge .L126f90
.L1269ca:
	lea eax, [r12 + 7]
	vmovss xmm7, dword ptr [rbp + 4*r12 - 352]
	vmovss xmm2, dword ptr [rbp + 4*r12 - 348]
	vmovss xmm3, dword ptr [rbp + 4*r12 - 344]
	vmovss xmm6, dword ptr [rbp + 4*rax - 368]
	cmp r15b, 27
	jne .L1269a0
	vxorps xmm1, xmm1, xmm1
	vxorps xmm5, xmm5, xmm5
	mov rdi, rbx
	vmovaps xmm0, xmm7
	vmovaps xmm4, xmm6
	jmp .L1269b3
.L126a11:
	cmp ecx, eax
	jge .L126cf5
	movzx edi, byte ptr [rsi + rcx]
	add edx, 2
	mov ecx, edx
	cmp ecx, eax
	jl .L126cff
.L126a2a:
	xor edx, edx
	cmp ecx, eax
	jl .L126d10
.L126a34:
	xor r8d, r8d
	cmp ecx, eax
	jl .L126d22
.L126a3f:
	xor eax, eax
	jmp .L126d2b
.L126a46:
	movsxd rax, dword ptr [rbx + 48]
	mov rcx, qword ptr [rbx + 40]
	lea r12, [rip + jpt_126216]
	vpshuflw xmm0, xmm0, 232
	mov rsi, rax
	shl rsi, 4
	sub rsi, rax
	sub rsi, rax
	mov byte ptr [rcx + rsi + 12], 2
	vmovd dword ptr [rcx + rsi], xmm0
	mov qword ptr [rcx + rsi + 4], 0
.L126a7a:
	inc eax
	xor r13d, r13d
	mov dword ptr [rbx + 48], eax
	jmp .L1261e0
	cmp r13d, 9
	jl .L1271ce
	vmovss xmm1, dword ptr [rbp - 348]
	vmovss xmm6, dword ptr [rbp - 364]
	vmovss xmm3, dword ptr [rbp - 356]
	vmovss xmm0, dword ptr [rbp - 368]
	vmovss xmm2, dword ptr [rbp - 360]
	vmovss xmm4, dword ptr [rbp - 352]
	vxorps xmm5, xmm5, xmm5
	mov rdi, rbx
	vmovss dword ptr [rbp - 128], xmm1
	vmovss xmm1, dword ptr [rbp - 344]
	vmovss dword ptr [rbp - 80], xmm6
	vmovss dword ptr [rbp - 76], xmm3
	vmovss dword ptr [rbp - 176], xmm1
	vmovss xmm1, dword ptr [rbp - 340]
	vmovss dword ptr [rbp - 144], xmm1
	vmovss xmm1, dword ptr [rbp - 336]
	vmovss dword ptr [rbp - 160], xmm1
	vmovaps xmm1, xmm6
	call stbtt__csctx_rccurve_to_127310
	vmovss xmm0, dword ptr [rbp - 76]
	vmovss xmm3, dword ptr [rbp - 144]
	vmovss xmm2, dword ptr [rbp - 176]
	vmovss xmm4, dword ptr [rbp - 160]
	vxorps xmm1, xmm1, xmm1
	mov rdi, rbx
	vaddss xmm0, xmm0, dword ptr [rbp - 80]
	vaddss xmm0, xmm0, xmm3
	vxorps xmm5, xmm0, xmmword ptr [rbp - 432]
	vmovss xmm0, dword ptr [rbp - 128]
	jmp .L126926
	cmp r13d, 11
	jl .L1271ce
	vmovsd xmm0, qword ptr [rbp - 368]
	vmovsd xmm2, qword ptr [rbp - 360]
	vmovsd xmm4, qword ptr [rbp - 352]
	vmovsd xmm6, qword ptr [rbp - 344]
	vmovsd xmm5, qword ptr [rbp - 336]
	vmovss xmm1, dword ptr [rbp - 328]
	vaddps xmm3, xmm0, xmm2
	vmovaps xmmword ptr [rbp - 128], xmm5
	vmovaps xmmword ptr [rbp - 176], xmm6
	vmovaps xmm7, xmm1
	vaddps xmm3, xmm3, xmm4
	vaddps xmm3, xmm3, xmm6
	vaddps xmm5, xmm3, xmm5
	vandps xmm3, xmm5, xmmword ptr [rbp - 448]
	vshufps xmm6, xmm3, xmm3, 245
	vucomiss xmm3, xmm6
	ja .L126bc5
	vxorps xmm7, xmm5, xmmword ptr [rbp - 416]
.L126bc5:
	vmovshdup xmm5, xmm5
	vxorps xmm5, xmm5, xmmword ptr [rbp - 416]
	vcmpltss xmm3, xmm6, xmm3
	mov rdi, rbx
	vmovaps xmmword ptr [rbp - 144], xmm7
	vblendvps xmm1, xmm1, xmm5, xmm3
	vmovshdup xmm3, xmm2
	vmovshdup xmm5, xmm4
	vmovaps xmmword ptr [rbp - 160], xmm1
	vmovshdup xmm1, xmm0
	call stbtt__csctx_rccurve_to_127310
	vmovaps xmm0, xmmword ptr [rbp - 176]
	vmovaps xmm2, xmmword ptr [rbp - 128]
	vmovaps xmm4, xmmword ptr [rbp - 144]
	vmovaps xmm5, xmmword ptr [rbp - 160]
	mov rdi, rbx
	vmovshdup xmm1, xmm0
	vmovshdup xmm3, xmm2
	jmp .L126926
	cmp r13d, 13
	jl .L1271ce
	vmovss xmm7, dword ptr [rbp - 340]
	vmovss xmm8, dword ptr [rbp - 336]
	vmovss xmm6, dword ptr [rbp - 344]
	vmovss xmm0, dword ptr [rbp - 368]
	vmovss xmm1, dword ptr [rbp - 364]
	vmovss xmm2, dword ptr [rbp - 360]
	vmovss xmm3, dword ptr [rbp - 356]
	vmovss xmm4, dword ptr [rbp - 352]
	vmovss xmm5, dword ptr [rbp - 348]
	mov rdi, rbx
	vmovss dword ptr [rbp - 176], xmm7
	vmovss xmm7, dword ptr [rbp - 332]
	vmovss dword ptr [rbp - 160], xmm8
	vmovss xmm8, dword ptr [rbp - 328]
	vmovss dword ptr [rbp - 128], xmm6
	vmovss dword ptr [rbp - 144], xmm7
	vmovss xmm7, dword ptr [rbp - 324]
	vmovss dword ptr [rbp - 80], xmm8
	vmovss dword ptr [rbp - 76], xmm7
	call stbtt__csctx_rccurve_to_127310
	vmovss xmm0, dword ptr [rbp - 128]
	vmovss xmm1, dword ptr [rbp - 176]
	vmovss xmm2, dword ptr [rbp - 160]
	vmovss xmm3, dword ptr [rbp - 144]
	vmovss xmm4, dword ptr [rbp - 80]
	vmovss xmm5, dword ptr [rbp - 76]
	mov rdi, rbx
	jmp .L126926
.L126cf5:
	xor edi, edi
	cmp ecx, eax
	jge .L126a2a
.L126cff:
	movsxd rdx, ecx
	inc ecx
	movzx edx, byte ptr [rsi + rdx]
	cmp ecx, eax
	jge .L126a34
.L126d10:
	movsxd r8, ecx
	inc ecx
	movzx r8d, byte ptr [rsi + r8]
	cmp ecx, eax
	jge .L126a3f
.L126d22:
	movsxd rax, ecx
	inc ecx
	movzx eax, byte ptr [rsi + rax]
.L126d2b:
	movzx esi, dil
	movzx edx, dl
	movzx edi, r8b
	movzx eax, al
	mov dword ptr [rbp - 56], ecx
	shl esi, 16
	shl edx, 8
	or edx, esi
	or edi, edx
	shl edi, 8
	or eax, edi
	vcvtsi2ss xmm0, xmm9, eax
	vmulss xmm0, xmm0, dword ptr [rip + int_16c570]
	cmp r13d, 47
	jg .L1271ce
.L126d61:
	movsxd rax, r13d
	inc r13d
	vmovss dword ptr [rbp + 4*rax - 368], xmm0
	jmp .L126f93
.L126d75:
	mov rdx, qword ptr [rbp - 384]
	cmp edx, eax
	ja .L1271f3
	cmp edx, eax
	jae .L126e18
	movzx edi, byte ptr [rcx + rdx]
	jmp .L126e1a
.L126d95:
	xor r8d, r8d
.L126d98:
	cmp esi, eax
	jae .L126da6
	mov r9d, esi
	inc esi
	movzx r9d, byte ptr [rcx + r9]
.L126da6:
	or edx, edi
	je .L126e12
	or r9d, r8d
	jmp .L126db9
.L126daf:
	dec edx
	mov r10d, 1
	je .L126e12
.L126db9:
	mov r8d, r9d
	cmp esi, eax
	jge .L126dd9
	movsxd rdi, esi
	inc esi
	movzx edi, byte ptr [rcx + rdi]
	cmp esi, eax
	jl .L126ddf
.L126dcd:
	xor r9d, r9d
	cmp esi, eax
	jl .L126ded
.L126dd4:
	xor r10d, r10d
	jmp .L126df7
.L126dd9:
	xor edi, edi
	cmp esi, eax
	jge .L126dcd
.L126ddf:
	movsxd r9, esi
	inc esi
	movzx r9d, byte ptr [rcx + r9]
	cmp esi, eax
	jge .L126dd4
.L126ded:
	movsxd r10, esi
	inc esi
	movzx r10d, byte ptr [rcx + r10]
.L126df7:
	movzx r11d, r9b
	movzx r9d, r10b
	shl r11d, 8
	or r9d, r11d
	cmp r8d, r14d
	jg .L126daf
	cmp r9d, r14d
	jle .L126daf
	jmp .L126e1a
.L126e12:
	xor eax, eax
	xor edx, edx
	jmp .L126e59
.L126e18:
	xor edi, edi
.L126e1a:
	mov rax, qword ptr [rbp - 104]
	movzx edx, dil
	mov rcx, qword ptr [rax + 80]
	mov rdi, qword ptr [rax + 136]
	mov rsi, qword ptr [rax + 144]
	mov r12, qword ptr [rax + 72]
	mov qword ptr [rbp - 72], rcx
	call stbtt__cff_index_get_125a80
	mov rsi, qword ptr [rbp - 72]
	mov rcx, rdx
	mov rdi, r12
	mov rdx, rax
	call stbtt__get_subrs_125e50
	mov r10d, 1
.L126e59:
	mov qword ptr [rbp - 72], rax
.L126e5d:
	mov qword ptr [rbp - 376], rdx
.L126e64:
	mov rax, qword ptr [rbp - 96]
	xor r12d, r12d
	test r13d, r13d
	jle .L1271ce
	cmp eax, 9
	jg .L1271ce
	dec r13d
	vmovaps xmm0, xmmword ptr [rbp - 64]
	movsxd rcx, dword ptr [rbp - 96]
	mov rdi, qword ptr [rbp - 72]
	vcvttss2si eax, dword ptr [rbp + 4*r13 - 368]
	shl rcx, 4
	vmovups xmmword ptr [rbp + rcx - 608], xmm0
	lea rcx, [rbp - 376]
	cmp r15b, 10
	je .L126ec0
	mov rcx, qword ptr [rbp - 104]
	mov rdi, qword ptr [rcx + 104]
	mov rcx, qword ptr [rbp - 392]
.L126ec0:
	mov r8, qword ptr [rcx]
	lea r12, [rip + jpt_126216]
	test r8, r8
	js .L1271f3
	mov rdx, r8
	xor r9d, r9d
	mov esi, 0
	mov ecx, 0
	shr rdx, 32
	test edx, edx
	je .L126ef6
	movzx ecx, byte ptr [rdi]
	mov esi, 1
	shl ecx, 8
.L126ef6:
	cmp esi, edx
	jae .L126f03
	mov edx, esi
	inc esi
	movzx r9d, byte ptr [rdi + rdx]
.L126f03:
	or r9d, ecx
	xor edx, edx
	mov ecx, 32768
	cmp r9d, 1240
	setae dl
	shl edx, 10
	or edx, 107
	cmp r9d, 33900
	cmovae edx, ecx
	mov ecx, 0
	add edx, eax
	mov eax, 0
	cmp edx, r9d
	jae .L126f58
	movabs rax, 9223372032559808512
	mov esi, esi
	mov r15d, r10d
	and r8, rax
	or rsi, r8
	call stbtt__cff_index_get_125a80
	mov r10d, r15d
	mov rcx, rdx
.L126f58:
	mov qword ptr [rbp - 64], rax
	mov qword ptr [rbp - 56], rcx
	shr rcx, 32
	je .L1271cb
	mov rax, qword ptr [rbp - 96]
	mov dword ptr [rbp - 56], 0
	mov dword ptr [rbp - 84], r10d
	inc eax
	mov qword ptr [rbp - 96], rax
	jmp .L1261e0
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L126f90:
	xor r13d, r13d
.L126f93:
	lea r12, [rip + jpt_126216]
	jmp .L1261e0
.L126f9f:
	movsxd rax, r12d
	vmovsd xmm0, qword ptr [rbx + 16]
	vmovss xmm1, dword ptr [rbp + 4*rax - 368]
	vaddps xmm0, xmm0, xmm1
	vmovlps qword ptr [rbx + 16], xmm0
	vcvttss2si ecx, xmm0
	vmovshdup xmm0, xmm0
	cmp dword ptr [rbx], 0
	vcvttss2si eax, xmm0
	je .L12700e
	cmp dword ptr [rbx + 28], ecx
	jl .L126fd5
	cmp dword ptr [rbx + 4], 0
	jne .L126fd8
.L126fd5:
	mov dword ptr [rbx + 28], ecx
.L126fd8:
	cmp dword ptr [rbx + 36], eax
	jl .L126fe3
	cmp dword ptr [rbx + 4], 0
	jne .L126fe6
.L126fe3:
	mov dword ptr [rbx + 36], eax
.L126fe6:
	cmp dword ptr [rbx + 24], ecx
	jg .L126ff1
	cmp dword ptr [rbx + 4], 0
	jne .L126ff4
.L126ff1:
	mov dword ptr [rbx + 24], ecx
.L126ff4:
	cmp dword ptr [rbx + 32], eax
	jg .L126fff
	cmp dword ptr [rbx + 4], 0
	jne .L127002
.L126fff:
	mov dword ptr [rbx + 32], eax
.L127002:
	mov dword ptr [rbx + 4], 1
	mov edx, dword ptr [rbx + 48]
	jmp .L12703d
.L12700e:
	movsxd rdx, dword ptr [rbx + 48]
	mov rsi, qword ptr [rbx + 40]
	mov r8, rdx
	shl r8, 4
	sub r8, rdx
	sub r8, rdx
	mov byte ptr [rsi + r8 + 12], 2
	mov word ptr [rsi + r8], cx
	mov word ptr [rsi + r8 + 2], ax
	mov qword ptr [rsi + r8 + 4], 0
.L12703d:
	inc edx
	inc r12d
	mov dword ptr [rbx + 48], edx
	cmp r12d, r13d
	jge .L126f90
.L12704e:
	movsxd rax, r12d
	vmovsd xmm0, qword ptr [rbx + 16]
	vinsertps xmm1, xmm0, dword ptr [rbp + 4*rax - 368], 29
	vaddps xmm0, xmm0, xmm1
	vmovlps qword ptr [rbx + 16], xmm0
	vcvttss2si ecx, xmm0
	vmovshdup xmm0, xmm0
	cmp dword ptr [rbx], 0
	vcvttss2si eax, xmm0
	je .L1270bf
	cmp dword ptr [rbx + 28], ecx
	jl .L127086
	cmp dword ptr [rbx + 4], 0
	jne .L127089
.L127086:
	mov dword ptr [rbx + 28], ecx
.L127089:
	cmp dword ptr [rbx + 36], eax
	jl .L127094
	cmp dword ptr [rbx + 4], 0
	jne .L127097
.L127094:
	mov dword ptr [rbx + 36], eax
.L127097:
	cmp dword ptr [rbx + 24], ecx
	jg .L1270a2
	cmp dword ptr [rbx + 4], 0
	jne .L1270a5
.L1270a2:
	mov dword ptr [rbx + 24], ecx
.L1270a5:
	cmp dword ptr [rbx + 32], eax
	jg .L1270b0
	cmp dword ptr [rbx + 4], 0
	jne .L1270b3
.L1270b0:
	mov dword ptr [rbx + 32], eax
.L1270b3:
	mov dword ptr [rbx + 4], 1
	mov edx, dword ptr [rbx + 48]
	jmp .L1270ee
.L1270bf:
	movsxd rdx, dword ptr [rbx + 48]
	mov rsi, qword ptr [rbx + 40]
	mov r8, rdx
	shl r8, 4
	sub r8, rdx
	sub r8, rdx
	mov byte ptr [rsi + r8 + 12], 2
	mov word ptr [rsi + r8], cx
	mov word ptr [rsi + r8 + 2], ax
	mov qword ptr [rsi + r8 + 4], 0
.L1270ee:
	inc edx
	inc r12d
	mov dword ptr [rbx + 48], edx
	cmp r12d, r13d
	jge .L126f90
	jmp .L126f9f
.L127104:
	lea eax, [r15 + 3]
	cmp eax, r13d
	jge .L126f90
	movsxd rcx, r15d
	cdqe
	vxorps xmm5, xmm5, xmm5
	vmovss xmm4, dword ptr [rbp + 4*rax - 368]
	vmovss xmm1, dword ptr [rbp + 4*rcx - 368]
	vmovss xmm2, dword ptr [rbp + 4*rcx - 364]
	vmovss xmm3, dword ptr [rbp + 4*rcx - 360]
	mov eax, r13d
	sub eax, r15d
	add r15d, 4
	cmp eax, 5
	jne .L127159
	movsxd rax, r15d
	vmovss xmm5, dword ptr [rbp + 4*rax - 368]
.L127159:
	vxorps xmm0, xmm0, xmm0
	mov rdi, rbx
	call stbtt__csctx_rccurve_to_127310
.L127165:
	lea eax, [r15 + 3]
	cmp eax, r13d
	jge .L126f90
	movsxd rcx, r15d
	vxorps xmm4, xmm4, xmm4
	vmovss xmm0, dword ptr [rbp + 4*rcx - 368]
	vmovss xmm2, dword ptr [rbp + 4*rcx - 364]
	vmovss xmm3, dword ptr [rbp + 4*rcx - 360]
	mov ecx, r13d
	sub ecx, r15d
	add r15d, 4
	cmp ecx, 5
	jne .L1271af
	movsxd rcx, r15d
	vmovss xmm4, dword ptr [rbp + 4*rcx - 368]
.L1271af:
	cdqe
	vxorps xmm1, xmm1, xmm1
	mov rdi, rbx
	vmovss xmm5, dword ptr [rbp + 4*rax - 368]
	call stbtt__csctx_rccurve_to_127310
	jmp .L127104
.L1271cb:
	xor r12d, r12d
.L1271ce:
	mov eax, r12d
	add rsp, 568
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	mov rdi, rbx
	call stbtt__csctx_close_shape_1274c0
	mov r12d, 1
	jmp .L1271ce
.L1271f3:
	movabs rdi, GAME_FFF0A693
	lea rax, [rip + pointer_1bd4d0]
	movabs rsi, GAME_FFF09EA5
	movabs rcx, GAME_FFF0A379
	mov edx, 1169
	add rdi, rax
	add rsi, rax
	add rcx, rax
	call call_abort
	ud2
	int3
	int3
	int3
	.size stbtt__run_charstring_1260f0, . - stbtt__run_charstring_1260f0
.endif

// Adds a relative line to the outline and updates its bounds.
.ifndef FROM_C_stbtt__csctx_rline_to_127230
	.section .text.stbtt__csctx_rline_to_127230,"ax",@progbits
	.globl stbtt__csctx_rline_to_127230
	.type stbtt__csctx_rline_to_127230,@function
stbtt__csctx_rline_to_127230:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 40
	vmovaps xmmword ptr [rbp - 48], xmm1
	vmovaps xmmword ptr [rbp - 32], xmm0
	mov rbx, rdi
	call stbtt__csctx_close_shape_1274c0
	vmovaps xmm1, xmmword ptr [rbp - 32]
	vmovsd xmm0, qword ptr [rbx + 16]
	vinsertps xmm1, xmm1, dword ptr [rbp - 48], 16
	vaddps xmm0, xmm0, xmm1
	vmovddup xmm2, xmm0
	vmovshdup xmm1, xmm0
	vcvttss2si ecx, xmm0
	vmovups xmmword ptr [rbx + 8], xmm2
	vcvttss2si eax, xmm1
	cmp dword ptr [rbx], 0
	je .L1272d3
	cmp dword ptr [rbx + 28], ecx
	jl .L12728c
	cmp dword ptr [rbx + 4], 0
	je .L12728c
	cmp dword ptr [rbx + 36], eax
	jge .L127294
	jmp .L1272a1
.L12728c:
	mov dword ptr [rbx + 28], ecx
	cmp dword ptr [rbx + 36], eax
	jl .L1272a1
.L127294:
	cmp dword ptr [rbx + 4], 0
	je .L1272a1
	cmp dword ptr [rbx + 24], ecx
	jle .L1272a9
	jmp .L1272b6
.L1272a1:
	mov dword ptr [rbx + 36], eax
	cmp dword ptr [rbx + 24], ecx
	jg .L1272b6
.L1272a9:
	cmp dword ptr [rbx + 4], 0
	je .L1272b6
	cmp dword ptr [rbx + 32], eax
	jle .L1272be
	jmp .L1272c4
.L1272b6:
	mov dword ptr [rbx + 24], ecx
	cmp dword ptr [rbx + 32], eax
	jg .L1272c4
.L1272be:
	cmp dword ptr [rbx + 4], 0
	jne .L1272c7
.L1272c4:
	mov dword ptr [rbx + 32], eax
.L1272c7:
	mov dword ptr [rbx + 4], 1
	mov edx, dword ptr [rbx + 48]
	jmp .L127302
.L1272d3:
	movsxd rdx, dword ptr [rbx + 48]
	mov rsi, qword ptr [rbx + 40]
	mov r8, rdx
	shl r8, 4
	sub r8, rdx
	sub r8, rdx
	mov byte ptr [rsi + r8 + 12], 1
	mov word ptr [rsi + r8], cx
	mov word ptr [rsi + r8 + 2], ax
	mov qword ptr [rsi + r8 + 4], 0
.L127302:
	inc edx
	mov dword ptr [rbx + 48], edx
	add rsp, 40
	pop rbx
	pop rbp
	ret
	int3
	int3
	.size stbtt__csctx_rline_to_127230, . - stbtt__csctx_rline_to_127230
.endif

// Adds a relative cubic curve to the outline and updates bounds.
.ifndef FROM_C_stbtt__csctx_rccurve_to_127310
	.section .text.stbtt__csctx_rccurve_to_127310,"ax",@progbits
	.globl stbtt__csctx_rccurve_to_127310
	.type stbtt__csctx_rccurve_to_127310,@function
stbtt__csctx_rccurve_to_127310:
	push r14
	push rbx
	vaddss xmm0, xmm0, dword ptr [rdi + 16]
	vaddss xmm1, xmm1, dword ptr [rdi + 20]
	vaddss xmm2, xmm0, xmm2
	vaddss xmm3, xmm1, xmm3
	vcvttss2si esi, xmm0
	vcvttss2si edx, xmm1
	vaddss xmm4, xmm2, xmm4
	vaddss xmm5, xmm3, xmm5
	vcvttss2si ecx, xmm2
	vcvttss2si eax, xmm3
	vmovss dword ptr [rdi + 16], xmm4
	vmovss dword ptr [rdi + 20], xmm5
	vcvttss2si ebx, xmm4
	vcvttss2si r10d, xmm5
	cmp dword ptr [rdi], 0
	je .L127406
	mov r8d, dword ptr [rdi + 28]
	cmp r8d, ebx
	jl .L127367
	cmp dword ptr [rdi + 4], 0
	jne .L12736d
.L127367:
	mov r8d, ebx
	mov dword ptr [rdi + 28], ebx
.L12736d:
	mov r9d, dword ptr [rdi + 36]
	cmp r9d, r10d
	jl .L12737c
	cmp dword ptr [rdi + 4], 0
	jne .L127383
.L12737c:
	mov r9d, r10d
	mov dword ptr [rdi + 36], r10d
.L127383:
	mov r11d, dword ptr [rdi + 24]
	cmp r11d, ebx
	jg .L127392
	cmp dword ptr [rdi + 4], 0
	jne .L127398
.L127392:
	mov r11d, ebx
	mov dword ptr [rdi + 24], ebx
.L127398:
	mov ebx, dword ptr [rdi + 32]
	cmp ebx, r10d
	jg .L1273a6
	cmp dword ptr [rdi + 4], 0
	jne .L1273ad
.L1273a6:
	mov ebx, r10d
	mov dword ptr [rdi + 32], r10d
.L1273ad:
	mov dword ptr [rdi + 4], 1
	cmp r8d, esi
	jl .L12744f
	cmp r9d, edx
	jl .L12745e
.L1273c6:
	cmp r11d, esi
	jg .L12746d
.L1273cf:
	cmp ebx, edx
	jg .L12747b
.L1273d7:
	cmp r8d, ecx
	jl .L127489
.L1273e0:
	cmp r9d, eax
	jl .L127495
.L1273e9:
	cmp r11d, ecx
	jg .L1274a1
.L1273f2:
	cmp ebx, eax
	jle .L1273f9
.L1273f6:
	mov dword ptr [rdi + 32], eax
.L1273f9:
	mov dword ptr [rdi + 4], 1
	mov r8d, dword ptr [rdi + 48]
	jmp .L127444
.L127406:
	movsxd r8, dword ptr [rdi + 48]
	mov r9, qword ptr [rdi + 40]
	mov r14, r8
	shl r14, 4
	sub r14, r8
	sub r14, r8
	mov byte ptr [r9 + r14 + 12], 4
	mov word ptr [r9 + r14], bx
	mov word ptr [r9 + r14 + 2], r10w
	mov word ptr [r9 + r14 + 4], si
	mov word ptr [r9 + r14 + 6], dx
	mov word ptr [r9 + r14 + 8], cx
	mov word ptr [r9 + r14 + 10], ax
.L127444:
	inc r8d
	mov dword ptr [rdi + 48], r8d
	pop rbx
	pop r14
	ret
.L12744f:
	mov r8d, esi
	mov dword ptr [rdi + 28], esi
	cmp r9d, edx
	jge .L1273c6
.L12745e:
	mov r9d, edx
	mov dword ptr [rdi + 36], edx
	cmp r11d, esi
	jle .L1273cf
.L12746d:
	mov r11d, esi
	mov dword ptr [rdi + 24], esi
	cmp ebx, edx
	jle .L1273d7
.L12747b:
	mov ebx, edx
	mov dword ptr [rdi + 32], edx
	cmp r8d, ecx
	jge .L1273e0
.L127489:
	mov dword ptr [rdi + 28], ecx
	cmp r9d, eax
	jge .L1273e9
.L127495:
	mov dword ptr [rdi + 36], eax
	cmp r11d, ecx
	jle .L1273f2
.L1274a1:
	mov dword ptr [rdi + 24], ecx
	cmp ebx, eax
	jg .L1273f6
	jmp .L1273f9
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
	.size stbtt__csctx_rccurve_to_127310, . - stbtt__csctx_rccurve_to_127310
.endif

// Closes the current contour with a line back to its start.
.ifndef FROM_C_stbtt__csctx_close_shape_1274c0
	.section .text.stbtt__csctx_close_shape_1274c0,"ax",@progbits
	.globl stbtt__csctx_close_shape_1274c0
	.type stbtt__csctx_close_shape_1274c0,@function
stbtt__csctx_close_shape_1274c0:
	vmovss xmm0, dword ptr [rdi + 8]
	vmovss xmm1, dword ptr [rdi + 12]
	vucomiss xmm0, dword ptr [rdi + 16]
	jne .L1274e0
	jp .L1274e0
	vucomiss xmm1, dword ptr [rdi + 20]
	jne .L1274e0
	jnp .L12757a
.L1274e0:
	cmp dword ptr [rdi], 0
	vcvttss2si ecx, xmm0
	vcvttss2si eax, xmm1
	je .L127546
	cmp dword ptr [rdi + 28], ecx
	jl .L1274ff
	cmp dword ptr [rdi + 4], 0
	je .L1274ff
	cmp dword ptr [rdi + 36], eax
	jge .L127507
	jmp .L127514
.L1274ff:
	mov dword ptr [rdi + 28], ecx
	cmp dword ptr [rdi + 36], eax
	jl .L127514
.L127507:
	cmp dword ptr [rdi + 4], 0
	je .L127514
	cmp dword ptr [rdi + 24], ecx
	jle .L12751c
	jmp .L127529
.L127514:
	mov dword ptr [rdi + 36], eax
	cmp dword ptr [rdi + 24], ecx
	jg .L127529
.L12751c:
	cmp dword ptr [rdi + 4], 0
	je .L127529
	cmp dword ptr [rdi + 32], eax
	jle .L127531
	jmp .L127537
.L127529:
	mov dword ptr [rdi + 24], ecx
	cmp dword ptr [rdi + 32], eax
	jg .L127537
.L127531:
	cmp dword ptr [rdi + 4], 0
	jne .L12753a
.L127537:
	mov dword ptr [rdi + 32], eax
.L12753a:
	mov dword ptr [rdi + 4], 1
	mov edx, dword ptr [rdi + 48]
	jmp .L127575
.L127546:
	movsxd rdx, dword ptr [rdi + 48]
	mov rsi, qword ptr [rdi + 40]
	mov r9, rdx
	shl r9, 4
	sub r9, rdx
	sub r9, rdx
	mov byte ptr [rsi + r9 + 12], 2
	mov word ptr [rsi + r9], cx
	mov word ptr [rsi + r9 + 2], ax
	mov qword ptr [rsi + r9 + 4], 0
.L127575:
	inc edx
	mov dword ptr [rdi + 48], edx
.L12757a:
	ret
	int3
	int3
	int3
	int3
	int3
	.size stbtt__csctx_close_shape_1274c0, . - stbtt__csctx_close_shape_1274c0
.endif
