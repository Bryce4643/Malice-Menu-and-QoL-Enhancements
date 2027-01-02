// The exact code of goodloader/stb_image.c, function by function. Assembled, it is byte for byte what the original has.
	.include "goodloader/names.inc"
	.intel_syntax noprefix

.ifndef FROM_C_stbi__decode_jpeg_header
	.section .text.stbi__decode_jpeg_header,"ax",@progbits
	.globl stbi__decode_jpeg_header
	.type stbi__decode_jpeg_header,@function
stbi__decode_jpeg_header:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	movabs rax, -4294967296
	mov ebx, esi
	mov r14, rdi
	mov qword ptr [rdi + 18504], rax
	mov byte ptr [rdi + 18472], -1
	call stbi__get_marker
	cmp al, -40
	jne .L4fdbb
	mov eax, 1
	cmp ebx, 1
	je .L4fdbd
	mov rdi, r14
	call stbi__get_marker
.L4fd52:
	cmp al, -62
	sete cl
	je .L4fdc8
	movzx esi, al
	mov eax, esi
	and eax, -2
	cmp eax, 192
	je .L4fdc8
	mov rdi, r14
	call stbi__process_marker
	test eax, eax
	jne .L4fd97
	jmp .L4fdbb
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L4fd80:
	cmp dword ptr [r15 + 48], 0
	je .L4fdbb
.L4fd87:
	mov rax, qword ptr [r15 + 192]
	cmp rax, qword ptr [r15 + 200]
	jae .L4fdbb
.L4fd97:
	mov rdi, r14
	call stbi__get_marker
	cmp al, -1
	jne .L4fd52
	mov r15, qword ptr [r14]
	cmp qword ptr [r15 + 16], 0
	je .L4fd87
	mov rdi, qword ptr [r15 + 40]
	call qword ptr [r15 + 32]
	test eax, eax
	jne .L4fd80
	jmp .L4fd97
.L4fdbb:
	xor eax, eax
.L4fdbd:
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
.L4fdc8:
	movzx eax, cl
	mov rdi, r14
	mov esi, ebx
	mov dword ptr [r14 + 18480], eax
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	jmp stbi__process_frame_header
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
	.size stbi__decode_jpeg_header, . - stbi__decode_jpeg_header
.endif

.ifndef FROM_C_stbi__get_marker
	.section .text.stbi__get_marker,"ax",@progbits
	.globl stbi__get_marker
	.type stbi__get_marker,@function
stbi__get_marker:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	movzx eax, byte ptr [rdi + 18472]
	mov rbx, rdi
	cmp al, -1
	je .L4fe14
	mov byte ptr [rbx + 18472], -1
	jmp .L4fea5
.L4fe14:
	mov r15, qword ptr [rbx]
	mov rax, qword ptr [r15 + 192]
	cmp rax, qword ptr [r15 + 200]
	jae .L4fe37
	lea rcx, [rax + 1]
	mov qword ptr [r15 + 192], rcx
	movzx ecx, byte ptr [rax]
	jmp .L4fe9e
.L4fe37:
	cmp dword ptr [r15 + 48], 0
	je .L4fe75
	mov rdi, qword ptr [r15 + 40]
	mov edx, dword ptr [r15 + 52]
	lea r14, [r15 + 56]
	mov rsi, r14
	call qword ptr [r15 + 16]
	mov ecx, dword ptr [r15 + 192]
	sub ecx, dword ptr [r15 + 208]
	add dword ptr [r15 + 184], ecx
	test eax, eax
	je .L4fe79
	movzx ecx, byte ptr [r14]
	cdqe
	add rax, r14
	jmp .L4fe8c
.L4fe75:
	mov al, -1
	jmp .L4fea5
.L4fe79:
	mov dword ptr [r15 + 48], 0
	lea rax, [r15 + 57]
	mov byte ptr [r15 + 56], 0
	xor ecx, ecx
.L4fe8c:
	lea rdx, [r15 + 57]
	mov qword ptr [r15 + 200], rax
	mov qword ptr [r15 + 192], rdx
.L4fe9e:
	mov al, -1
	cmp cl, -1
	je .L4fec2
.L4fea5:
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
.L4feb0:
	lea rcx, [rax + 1]
	mov qword ptr [r15 + 192], rcx
	movzx eax, byte ptr [rax]
	cmp al, -1
	jne .L4fea5
.L4fec2:
	mov r15, qword ptr [rbx]
	mov rax, qword ptr [r15 + 192]
	cmp rax, qword ptr [r15 + 200]
	jb .L4feb0
	cmp dword ptr [r15 + 48], 0
	je .L4ff42
	mov rdi, qword ptr [r15 + 40]
	mov edx, dword ptr [r15 + 52]
	lea r14, [r15 + 56]
	mov rsi, r14
	call qword ptr [r15 + 16]
	mov ecx, dword ptr [r15 + 192]
	sub ecx, dword ptr [r15 + 208]
	add dword ptr [r15 + 184], ecx
	test eax, eax
	je .L4ff14
	movsxd rcx, eax
	movzx eax, byte ptr [r14]
	add rcx, r14
	jmp .L4ff27
.L4ff14:
	mov dword ptr [r15 + 48], 0
	lea rcx, [r15 + 57]
	mov byte ptr [r15 + 56], 0
	xor eax, eax
.L4ff27:
	lea rdx, [r15 + 57]
	mov qword ptr [r15 + 200], rcx
	mov qword ptr [r15 + 192], rdx
	cmp al, -1
	je .L4fec2
	jmp .L4fea5
.L4ff42:
	xor eax, eax
	jmp .L4fea5
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size stbi__get_marker, . - stbi__get_marker
.endif

.ifndef FROM_C_stbi__process_marker
	.section .text.stbi__process_marker,"ax",@progbits
	.globl stbi__process_marker
	.type stbi__process_marker,@function
stbi__process_marker:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 120
	mov r12, rdi
	mov qword ptr [rbp - 64], rdi
	cmp esi, 220
	jg .L50179
	cmp esi, 196
	je .L501e0
	cmp esi, 219
	jne .L501b0
	mov rdi, qword ptr [r12]
	call stbi__get16be
	lea r15d, [rax - 2]
	cmp eax, 3
	jae .L4ffcc
.L4ff9e:
	test r15d, r15d
	jmp .L505a6
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L4ffb0:
	mov r15, qword ptr [rbp - 48]
	xor r13b, 1
	movzx eax, r13b
	shl eax, 6
	lea r15d, [rax + r15 - 129]
	test r15d, r15d
	jle .L4ff9e
.L4ffcc:
	mov rbx, qword ptr [r12]
	mov rax, qword ptr [rbx + 192]
	cmp rax, qword ptr [rbx + 200]
	jae .L4fff0
	lea rcx, [rax + 1]
	mov qword ptr [rbx + 192], rcx
	movzx eax, byte ptr [rax]
	jmp .L50053
.L4fff0:
	cmp dword ptr [rbx + 48], 0
	je .L50029
	mov rdi, qword ptr [rbx + 40]
	mov edx, dword ptr [rbx + 52]
	lea r14, [rbx + 56]
	mov rsi, r14
	call qword ptr [rbx + 16]
	mov ecx, dword ptr [rbx + 192]
	sub ecx, dword ptr [rbx + 208]
	add dword ptr [rbx + 184], ecx
	test eax, eax
	je .L50030
	movsxd rcx, eax
	movzx eax, byte ptr [r14]
	add rcx, r14
	jmp .L50041
.L50029:
	xor r13d, r13d
	xor eax, eax
	jmp .L5007f
.L50030:
	mov dword ptr [rbx + 48], 0
	lea rcx, [rbx + 57]
	mov byte ptr [rbx + 56], 0
	xor eax, eax
.L50041:
	lea rdx, [rbx + 57]
	mov qword ptr [rbx + 200], rcx
	mov qword ptr [rbx + 192], rdx
.L50053:
	movzx eax, al
	cmp al, 16
	mov ecx, eax
	setae r13b
	and ecx, -16
	cmp ecx, 16
	setne cl
	xor r14d, r14d
	test r13b, cl
	jne .L505aa
	and eax, 15
	cmp eax, 3
	ja .L505aa
.L5007f:
	mov qword ptr [rbp - 48], r15
	mov r15d, eax
	xor ebx, ebx
	lea r14, [rip + data_dcce0]
	shl r15d, 7
	add r15, r12
	jmp .L500c0
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L500a0:
	call stbi__get16be
.L500a5:
	movzx ecx, byte ptr [rbx + r14]
	inc rbx
	mov word ptr [r15 + 2*rcx + 13448], ax
	cmp rbx, 64
	je .L4ffb0
.L500c0:
	mov rdi, qword ptr [r12]
	test r13b, r13b
	jne .L500a0
	mov rax, qword ptr [rdi + 192]
	cmp rax, qword ptr [rdi + 200]
	jae .L500f0
	lea rcx, [rax + 1]
	mov qword ptr [rdi + 192], rcx
	movzx eax, byte ptr [rax]
	jmp .L50171
	.byte 0x0f,0x1f,0x40,0x00
.L500f0:
	cmp dword ptr [rdi + 48], 0
	je .L50137
	mov rax, qword ptr [rdi + 40]
	mov edx, dword ptr [rdi + 52]
	lea r14, [rdi + 56]
	mov r12, rdi
	mov rsi, r14
	mov rdi, rax
	call qword ptr [r12 + 16]
	mov edx, dword ptr [r12 + 192]
	sub edx, dword ptr [r12 + 208]
	add dword ptr [r12 + 184], edx
	test eax, eax
	je .L5013b
	movsxd rdx, eax
	movzx eax, byte ptr [r14]
	add rdx, r14
	jmp .L50151
.L50137:
	xor eax, eax
	jmp .L50171
.L5013b:
	mov dword ptr [r12 + 48], 0
	lea rdx, [r12 + 57]
	mov byte ptr [r12 + 56], 0
	xor eax, eax
.L50151:
	lea rcx, [r12 + 57]
	mov qword ptr [r12 + 200], rdx
	lea r14, [rip + data_dcce0]
	mov qword ptr [r12 + 192], rcx
	mov r12, qword ptr [rbp - 64]
.L50171:
	movzx eax, al
	jmp .L500a5
.L50179:
	cmp esi, 255
	je .L501d8
	cmp esi, 221
	jne .L501b0
	mov rdi, qword ptr [r12]
	call stbi__get16be
	cmp eax, 4
	jne .L501d8
	mov rdi, qword ptr [r12]
	call stbi__get16be
	mov dword ptr [r12 + 18536], eax
	mov r14b, 1
	jmp .L505aa
.L501b0:
	cmp esi, 254
	je .L501c4
	mov eax, esi
	and eax, -16
	cmp eax, 224
	jne .L501d8
.L501c4:
	mov rdi, qword ptr [r12]
	mov ebx, esi
	call stbi__get16be
	cmp eax, 2
	jae .L505bd
.L501d8:
	xor r14d, r14d
	jmp .L505aa
.L501e0:
	mov rdi, qword ptr [r12]
	call stbi__get16be
	lea ecx, [rax - 2]
	cmp eax, 3
	jb .L505a4
	lea rax, [r12 + 6728]
	lea rdx, [r12 + 8]
	mov qword ptr [rbp - 80], rax
	mov qword ptr [rbp - 88], rdx
	jmp .L50221
	.byte 0x0f,0x1f,0x40,0x00
.L50210:
	mov ecx, dword ptr [rbp - 68]
	add ecx, -17
	sub ecx, r14d
	test ecx, ecx
	jle .L505a4
.L50221:
	mov rbx, qword ptr [r12]
	mov dword ptr [rbp - 68], ecx
	mov rax, qword ptr [rbx + 192]
	cmp rax, qword ptr [rbx + 200]
	jae .L50250
	lea rcx, [rax + 1]
	mov qword ptr [rbx + 192], rcx
	movzx ecx, byte ptr [rax]
	jmp .L502af
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L50250:
	cmp dword ptr [rbx + 48], 0
	je .L50288
	mov rdi, qword ptr [rbx + 40]
	mov edx, dword ptr [rbx + 52]
	lea r15, [rbx + 56]
	mov rsi, r15
	call qword ptr [rbx + 16]
	mov ecx, dword ptr [rbx + 192]
	sub ecx, dword ptr [rbx + 208]
	add dword ptr [rbx + 184], ecx
	test eax, eax
	je .L5028c
	movzx ecx, byte ptr [r15]
	cdqe
	add rax, r15
	jmp .L5029d
.L50288:
	xor ecx, ecx
	jmp .L502af
.L5028c:
	mov dword ptr [rbx + 48], 0
	lea rax, [rbx + 57]
	mov byte ptr [rbx + 56], 0
	xor ecx, ecx
.L5029d:
	lea rdx, [rbx + 57]
	mov qword ptr [rbx + 200], rax
	mov qword ptr [rbx + 192], rdx
.L502af:
	mov dword ptr [rbp - 52], ecx
	cmp cl, 31
	ja .L501d8
	mov eax, dword ptr [rbp - 52]
	mov r13d, eax
	and r13b, 15
	cmp r13b, 3
	ja .L501d8
	xor ebx, ebx
	xor r14d, r14d
	jmp .L5030d
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L502e0:
	lea rcx, [rax + 1]
	mov qword ptr [r12 + 192], rcx
	movzx eax, byte ptr [rax]
.L502ef:
	mov r12, qword ptr [rbp - 64]
	movzx eax, al
	mov dword ptr [rbp + 4*rbx - 160], eax
	add r14d, eax
	inc rbx
	cmp rbx, 16
	je .L503a0
.L5030d:
	mov r12, qword ptr [r12]
	mov rax, qword ptr [r12 + 192]
	cmp rax, qword ptr [r12 + 200]
	jb .L502e0
	cmp dword ptr [r12 + 48], 0
	je .L5036a
	mov rdi, qword ptr [r12 + 40]
	mov edx, dword ptr [r12 + 52]
	lea r15, [r12 + 56]
	mov rsi, r15
	call qword ptr [r12 + 16]
	mov ecx, dword ptr [r12 + 192]
	sub ecx, dword ptr [r12 + 208]
	add dword ptr [r12 + 184], ecx
	test eax, eax
	je .L5036e
	movsxd rcx, eax
	movzx eax, byte ptr [r15]
	add rcx, r15
	jmp .L50384
.L5036a:
	xor eax, eax
	jmp .L502ef
.L5036e:
	mov dword ptr [r12 + 48], 0
	lea rcx, [r12 + 57]
	mov byte ptr [r12 + 56], 0
	xor eax, eax
.L50384:
	lea rdx, [r12 + 57]
	mov qword ptr [r12 + 200], rcx
	mov qword ptr [r12 + 192], rdx
	jmp .L502ef
	.byte 0x66,0x90
.L503a0:
	cmp r14d, 256
	ja .L501d8
	cmp byte ptr [rbp - 52], 15
	movzx r15d, r13b
	mov qword ptr [rbp - 96], r15
	ja .L503f0
	imul rbx, r15, 1680
	mov rax, qword ptr [rbp - 88]
	lea rsi, [rbp - 160]
	lea rdi, [rax + rbx]
	call stbi__build_huffman
	test eax, eax
	je .L501d8
	lea r13, [r12 + rbx + 1032]
	test r14d, r14d
	jne .L50424
	jmp .L504d0
.L503f0:
	imul rbx, r15, 1680
	mov rax, qword ptr [rbp - 80]
	lea rsi, [rbp - 160]
	lea rdi, [rax + rbx]
	call stbi__build_huffman
	test eax, eax
	je .L501d8
	lea r13, [r12 + rbx + 7752]
	test r14d, r14d
	je .L504d0
.L50424:
	mov esi, r14d
	xor r12d, r12d
	mov qword ptr [rbp - 48], rsi
	jmp .L5044f
.L50430:
	lea rcx, [rax + 1]
	mov qword ptr [rbx + 192], rcx
	movzx eax, byte ptr [rax]
.L5043e:
	mov byte ptr [r13 + r12], al
	inc r12
	cmp rsi, r12
	je .L504d0
.L5044f:
	mov rax, qword ptr [rbp - 64]
	mov rbx, qword ptr [rax]
	mov rax, qword ptr [rbx + 192]
	cmp rax, qword ptr [rbx + 200]
	jb .L50430
	cmp dword ptr [rbx + 48], 0
	je .L5049f
	mov rdi, qword ptr [rbx + 40]
	mov edx, dword ptr [rbx + 52]
	lea r15, [rbx + 56]
	mov rsi, r15
	call qword ptr [rbx + 16]
	mov ecx, dword ptr [rbx + 192]
	sub ecx, dword ptr [rbx + 208]
	add dword ptr [rbx + 184], ecx
	test eax, eax
	je .L504a3
	movsxd rcx, eax
	movzx eax, byte ptr [r15]
	add rcx, r15
	jmp .L504b4
.L5049f:
	xor eax, eax
	jmp .L5043e
.L504a3:
	mov dword ptr [rbx + 48], 0
	lea rcx, [rbx + 57]
	mov byte ptr [rbx + 56], 0
	xor eax, eax
.L504b4:
	mov rsi, qword ptr [rbp - 48]
	mov qword ptr [rbx + 200], rcx
	lea rcx, [rbx + 57]
	mov qword ptr [rbx + 192], rcx
	jmp .L5043e
	nop
.L504d0:
	cmp byte ptr [rbp - 52], 16
	mov r12, qword ptr [rbp - 64]
	mov r11d, 0
	mov ebx, 4294967295
	jb .L50210
	mov rcx, qword ptr [rbp - 96]
	xor edx, edx
	mov eax, ecx
	imul rcx, rcx, 1680
	add rcx, qword ptr [rbp - 80]
	shl eax, 10
	lea rax, [r12 + rax + 13960]
	jmp .L50520
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L50510:
	inc rdx
	cmp rdx, 512
	je .L50210
.L50520:
	movzx edi, byte ptr [rcx + rdx]
	mov word ptr [rax + 2*rdx], 0
	cmp rdi, 255
	je .L50510
	movzx esi, byte ptr [rdi + rcx + 1024]
	mov r8d, esi
	and r8d, 15
	je .L50510
	movzx r9d, byte ptr [rdi + rcx + 1280]
	lea edi, [r8 + r9]
	cmp edi, 9
	ja .L50510
	mov r10b, 9
	shlx r9d, edx, r9d
	sub r10b, r8b
	shlx r8d, ebx, r8d
	and r9d, 511
	or r8d, 1
	cmp r9d, 256
	shrx r10d, r9d, r10d
	cmovae r8d, r11d
	add r8d, r10d
	movsx r9d, r8b
	cmp r9d, r8d
	jne .L50510
	and esi, -16
	shl r8d, 8
	or r8d, esi
	or r8d, edi
	mov word ptr [rax + 2*rdx], r8w
	jmp .L50510
.L505a4:
	test ecx, ecx
.L505a6:
	sete r14b
.L505aa:
	movzx eax, r14b
	add rsp, 120
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L505bd:
	mov ecx, ebx
	cmp ebx, 224
	jne .L506aa
	cmp eax, 7
	jb .L506aa
	mov ebx, 1
	xor edx, edx
	lea r13, [rip + stbi__process_marker_tag]
	xor r14d, r14d
	mov qword ptr [rbp - 48], rax
	jmp .L50617
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L505f0:
	lea rcx, [rax + 1]
	mov qword ptr [r12 + 192], rcx
	movzx eax, byte ptr [rax]
.L505ff:
	cmp al, byte ptr [r14 + r13]
	mov r12, qword ptr [rbp - 64]
	cmovne ebx, edx
	inc r14
	cmp r14, 5
	je .L50794
.L50617:
	mov r12, qword ptr [r12]
	mov rax, qword ptr [r12 + 192]
	cmp rax, qword ptr [r12 + 200]
	jb .L505f0
	cmp dword ptr [r12 + 48], 0
	je .L50674
	mov rdi, qword ptr [r12 + 40]
	mov edx, dword ptr [r12 + 52]
	lea r15, [r12 + 56]
	mov rsi, r15
	call qword ptr [r12 + 16]
	mov ecx, dword ptr [r12 + 192]
	sub ecx, dword ptr [r12 + 208]
	add dword ptr [r12 + 184], ecx
	test eax, eax
	je .L50678
	movsxd rcx, eax
	movzx eax, byte ptr [r15]
	add rcx, r15
	jmp .L5068e
.L50674:
	xor eax, eax
	jmp .L505ff
.L50678:
	mov dword ptr [r12 + 48], 0
	lea rcx, [r12 + 57]
	mov byte ptr [r12 + 56], 0
	xor eax, eax
.L5068e:
	xor edx, edx
	lea rsi, [r12 + 57]
	mov qword ptr [r12 + 200], rcx
	mov qword ptr [r12 + 192], rsi
	jmp .L505ff
.L506aa:
	lea r9d, [rax - 2]
	cmp ecx, 238
	jne .L507f3
	cmp eax, 14
	jb .L507f3
	mov ebx, 1
	xor edx, edx
	lea r13, [rip + stbi__process_marker_tag_423]
	xor r14d, r14d
	mov qword ptr [rbp - 48], rax
	jmp .L50701
.L506da:
	lea rcx, [rax + 1]
	mov qword ptr [r12 + 192], rcx
	movzx eax, byte ptr [rax]
.L506e9:
	cmp al, byte ptr [r14 + r13]
	mov r12, qword ptr [rbp - 64]
	cmovne ebx, edx
	inc r14
	cmp r14, 6
	je .L507ad
.L50701:
	mov r12, qword ptr [r12]
	mov rax, qword ptr [r12 + 192]
	cmp rax, qword ptr [r12 + 200]
	jb .L506da
	cmp dword ptr [r12 + 48], 0
	je .L5075e
	mov rdi, qword ptr [r12 + 40]
	mov edx, dword ptr [r12 + 52]
	lea r15, [r12 + 56]
	mov rsi, r15
	call qword ptr [r12 + 16]
	mov ecx, dword ptr [r12 + 192]
	sub ecx, dword ptr [r12 + 208]
	add dword ptr [r12 + 184], ecx
	test eax, eax
	je .L50762
	movsxd rcx, eax
	movzx eax, byte ptr [r15]
	add rcx, r15
	jmp .L50778
.L5075e:
	xor eax, eax
	jmp .L506e9
.L50762:
	mov dword ptr [r12 + 48], 0
	lea rcx, [r12 + 57]
	mov byte ptr [r12 + 56], 0
	xor eax, eax
.L50778:
	xor edx, edx
	lea rsi, [r12 + 57]
	mov qword ptr [r12 + 200], rcx
	mov qword ptr [r12 + 192], rsi
	jmp .L506e9
.L50794:
	mov rax, qword ptr [rbp - 48]
	add eax, -7
	test ebx, ebx
	je .L507f0
	mov dword ptr [r12 + 18504], 1
	jmp .L507f0
.L507ad:
	test ebx, ebx
	je .L507e9
	mov rdi, qword ptr [r12]
	call stbi__get8
	mov rdi, qword ptr [r12]
	call stbi__get16be
	mov rdi, qword ptr [r12]
	call stbi__get16be
	mov rdi, qword ptr [r12]
	call stbi__get8
	movzx eax, al
	mov dword ptr [r12 + 18508], eax
	mov rax, qword ptr [rbp - 48]
	add eax, -14
	jmp .L507f0
.L507e9:
	mov rax, qword ptr [rbp - 48]
	add eax, -8
.L507f0:
	mov r9d, eax
.L507f3:
	mov r14b, 1
	test r9d, r9d
	je .L505aa
	mov rcx, qword ptr [r12]
	js .L5083b
	cmp qword ptr [rcx + 16], 0
	je .L5084e
	mov rdi, qword ptr [rcx + 200]
	mov rdx, qword ptr [rcx + 192]
	mov esi, r9d
	mov r8d, edi
	sub r8d, edx
	sub esi, r8d
	jle .L50855
	mov qword ptr [rcx + 192], rdi
	mov rdi, qword ptr [rcx + 40]
	call qword ptr [rcx + 24]
	jmp .L505aa
.L5083b:
	mov rax, qword ptr [rcx + 200]
	mov qword ptr [rcx + 192], rax
	jmp .L505aa
.L5084e:
	mov rdx, qword ptr [rcx + 192]
.L50855:
	mov eax, r9d
	add rax, rdx
	mov qword ptr [rcx + 192], rax
	jmp .L505aa
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size stbi__process_marker, . - stbi__process_marker
.endif

.ifndef FROM_C_stbi__process_frame_header
	.section .text.stbi__process_frame_header,"ax",@progbits
	.globl stbi__process_frame_header
	.type stbi__process_frame_header,@function
stbi__process_frame_header:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 56
	mov r14, qword ptr [rdi]
	mov rbx, rdi
	mov r12d, esi
	mov rdi, r14
	call stbi__get16be
	xor r13d, r13d
	cmp eax, 11
	jb .L50cb4
	mov r15d, eax
	mov rax, qword ptr [r14 + 192]
	cmp rax, qword ptr [r14 + 200]
	jae .L508cc
	lea rcx, [rax + 1]
	mov qword ptr [r14 + 192], rcx
	movzx eax, byte ptr [rax]
	cmp al, 8
	je .L5094b
	jmp .L50cb4
.L508cc:
	cmp dword ptr [r14 + 48], 0
	je .L50cb4
	mov rdi, qword ptr [r14 + 40]
	mov edx, dword ptr [r14 + 52]
	mov qword ptr [rbp - 48], rbx
	mov ebx, r12d
	lea r12, [r14 + 56]
	mov rsi, r12
	call qword ptr [r14 + 16]
	mov ecx, dword ptr [r14 + 192]
	sub ecx, dword ptr [r14 + 208]
	add dword ptr [r14 + 184], ecx
	test eax, eax
	je .L50917
	movsxd rcx, eax
	movzx eax, byte ptr [r12]
	add rcx, r12
	jmp .L5092a
.L50917:
	mov dword ptr [r14 + 48], 0
	lea rcx, [r14 + 57]
	mov byte ptr [r14 + 56], 0
	xor eax, eax
.L5092a:
	mov r12d, ebx
	mov rbx, qword ptr [rbp - 48]
	mov qword ptr [r14 + 200], rcx
	lea rcx, [r14 + 57]
	mov qword ptr [r14 + 192], rcx
	cmp al, 8
	jne .L50cb4
.L5094b:
	mov rdi, r14
	call stbi__get16be
	mov dword ptr [r14 + 4], eax
	test eax, eax
	je .L50cb4
	mov rdi, r14
	call stbi__get16be
	mov dword ptr [r14], eax
	test eax, eax
	je .L50cb4
	cmp dword ptr [r14 + 4], 4096
	ja .L50cb4
	cmp eax, 4096
	ja .L50cb4
	mov rdx, qword ptr [r14 + 192]
	mov rax, qword ptr [r14 + 200]
	mov dword ptr [rbp - 64], r12d
	cmp rdx, rax
	jae .L509b2
	lea rcx, [rdx + 1]
	mov qword ptr [r14 + 192], rcx
	movzx edx, byte ptr [rdx]
	jmp .L50a1a
.L509b2:
	cmp dword ptr [r14 + 48], 0
	je .L50cb4
	mov rdi, qword ptr [r14 + 40]
	mov edx, dword ptr [r14 + 52]
	lea r12, [r14 + 56]
	mov rsi, r12
	call qword ptr [r14 + 16]
	mov ecx, dword ptr [r14 + 192]
	sub ecx, dword ptr [r14 + 208]
	add dword ptr [r14 + 184], ecx
	test eax, eax
	je .L509f5
	movzx edx, byte ptr [r12]
	cdqe
	add rax, r12
	jmp .L50a08
.L509f5:
	mov dword ptr [r14 + 48], 0
	lea rax, [r14 + 57]
	mov byte ptr [r14 + 56], 0
	xor edx, edx
.L50a08:
	lea rcx, [r14 + 57]
	mov qword ptr [r14 + 200], rax
	mov qword ptr [r14 + 192], rcx
.L50a1a:
	cmp dl, 4
	ja .L50cb4
	movzx edx, dl
	mov esi, 26
	bt esi, edx
	jae .L50cb4
	mov edi, edx
	lea rsi, [rbx + 18128]
	mov dword ptr [r14 + 8], edx
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L50a50:
	mov qword ptr [rsi], 0
	mov qword ptr [rsi + 24], 0
	add rsi, 96
	dec rdi
	jne .L50a50
	lea esi, [rdx + 2*rdx + 8]
	cmp r15d, esi
	jne .L50cb4
	mov dword ptr [rbx + 18512], 0
	test edx, edx
	je .L50ca6
	lea rsi, [r14 + 56]
	lea rdi, [r14 + 57]
	lea r15, [rbx + 18092]
	xor r12d, r12d
	mov qword ptr [rbp - 48], rdi
	mov qword ptr [rbp - 56], rsi
.L50aa1:
	cmp rcx, rax
	jae .L50ab9
	lea r8, [rcx + 1]
	mov qword ptr [r14 + 192], r8
	movzx edi, byte ptr [rcx]
	mov rcx, r8
	jmp .L50b2a
.L50ab9:
	cmp dword ptr [r14 + 48], 0
	je .L50afb
	mov rdi, qword ptr [r14 + 40]
	mov edx, dword ptr [r14 + 52]
	mov r13, rsi
	call qword ptr [r14 + 16]
	mov ecx, dword ptr [r14 + 192]
	sub ecx, dword ptr [r14 + 208]
	add dword ptr [r14 + 184], ecx
	test eax, eax
	je .L50aff
	movzx edi, byte ptr [r13]
	mov rcx, qword ptr [rbp - 48]
	cdqe
	mov rsi, r13
	add rax, r13
	jmp .L50b18
.L50afb:
	xor edi, edi
	jmp .L50b2a
.L50aff:
	mov rcx, qword ptr [rbp - 48]
	mov dword ptr [r14 + 48], 0
	mov byte ptr [r14 + 56], 0
	xor edi, edi
	mov rsi, r13
	mov rax, rcx
.L50b18:
	mov qword ptr [r14 + 200], rax
	mov qword ptr [r14 + 192], rcx
	mov edx, dword ptr [r14 + 8]
.L50b2a:
	movzx r8d, dil
	mov dword ptr [r15 - 12], r8d
	cmp edx, 3
	jne .L50b4a
	lea rdx, [rip + data_dcd2f]
	cmp dil, byte ptr [r12 + rdx]
	jne .L50b4a
	inc dword ptr [rbx + 18512]
.L50b4a:
	cmp rcx, rax
	jae .L50b62
	lea rdi, [rcx + 1]
	mov qword ptr [r14 + 192], rdi
	movzx edx, byte ptr [rcx]
	mov rcx, rdi
	jmp .L50bcf
.L50b62:
	cmp dword ptr [r14 + 48], 0
	je .L50d1c
	mov rdi, qword ptr [r14 + 40]
	mov edx, dword ptr [r14 + 52]
	mov r13, rsi
	call qword ptr [r14 + 16]
	mov ecx, dword ptr [r14 + 192]
	sub ecx, dword ptr [r14 + 208]
	add dword ptr [r14 + 184], ecx
	test eax, eax
	je .L50ba8
	movzx edx, byte ptr [r13]
	mov rcx, qword ptr [rbp - 48]
	cdqe
	mov rsi, r13
	add rax, r13
	jmp .L50bc1
.L50ba8:
	mov rcx, qword ptr [rbp - 48]
	mov dword ptr [r14 + 48], 0
	mov byte ptr [r14 + 56], 0
	xor edx, edx
	mov rsi, r13
	mov rax, rcx
.L50bc1:
	mov qword ptr [r14 + 200], rax
	mov qword ptr [r14 + 192], rcx
.L50bcf:
	movzx edx, dl
	xor r13d, r13d
	mov edi, edx
	shr edi, 4
	mov dword ptr [r15 - 8], edi
	lea edi, [rdx - 80]
	cmp dil, -64
	jb .L50cb4
	and edx, 15
	mov dword ptr [r15 - 4], edx
	add edx, -5
	cmp edx, -4
	jb .L50cb4
	cmp rcx, rax
	jae .L50c16
	lea rdi, [rcx + 1]
	mov qword ptr [r14 + 192], rdi
	movzx edx, byte ptr [rcx]
	mov rcx, rdi
	jmp .L50c85
.L50c16:
	cmp dword ptr [r14 + 48], 0
	je .L50c54
	mov rdi, qword ptr [r14 + 40]
	mov edx, dword ptr [r14 + 52]
	call qword ptr [r14 + 16]
	mov ecx, dword ptr [r14 + 192]
	sub ecx, dword ptr [r14 + 208]
	add dword ptr [r14 + 184], ecx
	test eax, eax
	je .L50c5d
	mov rsi, qword ptr [rbp - 56]
	mov rcx, qword ptr [rbp - 48]
	cdqe
	movzx edx, byte ptr [rsi]
	add rax, rsi
	jmp .L50c77
.L50c54:
	mov dword ptr [r15], 0
	jmp .L50c90
.L50c5d:
	mov rcx, qword ptr [rbp - 48]
	mov rsi, qword ptr [rbp - 56]
	mov dword ptr [r14 + 48], 0
	mov byte ptr [r14 + 56], 0
	xor edx, edx
	mov rax, rcx
.L50c77:
	mov qword ptr [r14 + 200], rax
	mov qword ptr [r14 + 192], rcx
.L50c85:
	movzx edx, dl
	mov dword ptr [r15], edx
	cmp dl, 3
	ja .L50cb4
.L50c90:
	movsxd rdx, dword ptr [r14 + 8]
	inc r12
	add r15, 96
	cmp r12, rdx
	jl .L50aa1
	jmp .L50ca8
.L50ca6:
	xor edx, edx
.L50ca8:
	cmp dword ptr [rbp - 64], 0
	mov r13d, 1
	je .L50cc9
.L50cb4:
	mov eax, r13d
	add rsp, 56
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
.L50cc9:
	mov r12d, dword ptr [r14 + 4]
	mov edi, dword ptr [r14]
	xor ecx, ecx
	xor r13d, r13d
	mov r15, rdx
	mov esi, r12d
	mov qword ptr [rbp - 48], rdi
	call stbi__mad3sizes_valid
	test eax, eax
	je .L50cb4
	mov r8, r15
	mov r9d, 1
	mov r10d, 1
	test r8d, r8d
	jle .L5114a
	mov eax, r8d
	cmp r8d, 32
	jae .L50d29
	mov r9d, 1
	xor ecx, ecx
	mov r10d, 1
	jmp .L510d7
.L50d1c:
	mov dword ptr [r15 - 8], 0
	xor r13d, r13d
	jmp .L50cb4
.L50d29:
	vpbroadcastd ymm4, dword ptr [rip + int_da804]
	mov esi, 6661
	mov ecx, eax
	lea rdx, [rbx + 21064]
	xor edi, edi
	bextr esi, eax, esi
	and ecx, 2147483616
	shl rsi, 10
	lea rsi, [rsi + 2*rsi]
	vmovdqa ymm5, ymm4
	vmovdqa ymm6, ymm4
	vmovdqa ymm7, ymm4
	vmovdqa ymm0, ymm4
	vmovdqa ymm1, ymm4
	vmovdqa ymm2, ymm4
	vmovdqa ymm3, ymm4
.L50d71:
	vmovd xmm8, dword ptr [rdx + rdi - 2596]
	vmovd xmm9, dword ptr [rdx + rdi - 2980]
	vpinsrd xmm8, xmm8, dword ptr [rdx + rdi - 2500], 1
	vpinsrd xmm9, xmm9, dword ptr [rdx + rdi - 2884], 1
	vpinsrd xmm8, xmm8, dword ptr [rdx + rdi - 2404], 2
	vpinsrd xmm9, xmm9, dword ptr [rdx + rdi - 2788], 2
	vpinsrd xmm8, xmm8, dword ptr [rdx + rdi - 2308], 3
	vpinsrd xmm9, xmm9, dword ptr [rdx + rdi - 2692], 3
	vinserti128 ymm8, ymm9, xmm8, 1
	vmovd xmm9, dword ptr [rdx + rdi - 2212]
	vpmaxsd ymm0, ymm8, ymm0
	vmovd xmm8, dword ptr [rdx + rdi - 1828]
	vpinsrd xmm9, xmm9, dword ptr [rdx + rdi - 2116], 1
	vpinsrd xmm8, xmm8, dword ptr [rdx + rdi - 1732], 1
	vpinsrd xmm9, xmm9, dword ptr [rdx + rdi - 2020], 2
	vpinsrd xmm8, xmm8, dword ptr [rdx + rdi - 1636], 2
	vpinsrd xmm9, xmm9, dword ptr [rdx + rdi - 1924], 3
	vpinsrd xmm8, xmm8, dword ptr [rdx + rdi - 1540], 3
	vinserti128 ymm8, ymm9, xmm8, 1
	vmovd xmm9, dword ptr [rdx + rdi - 1444]
	vpmaxsd ymm1, ymm8, ymm1
	vmovd xmm8, dword ptr [rdx + rdi - 1060]
	vpinsrd xmm9, xmm9, dword ptr [rdx + rdi - 1348], 1
	vpinsrd xmm8, xmm8, dword ptr [rdx + rdi - 964], 1
	vpinsrd xmm9, xmm9, dword ptr [rdx + rdi - 1252], 2
	vpinsrd xmm8, xmm8, dword ptr [rdx + rdi - 868], 2
	vpinsrd xmm9, xmm9, dword ptr [rdx + rdi - 1156], 3
	vpinsrd xmm8, xmm8, dword ptr [rdx + rdi - 772], 3
	vinserti128 ymm8, ymm9, xmm8, 1
	vmovd xmm9, dword ptr [rdx + rdi - 676]
	vpmaxsd ymm2, ymm8, ymm2
	vmovd xmm8, dword ptr [rdx + rdi - 292]
	vpinsrd xmm9, xmm9, dword ptr [rdx + rdi - 580], 1
	vpinsrd xmm8, xmm8, dword ptr [rdx + rdi - 196], 1
	vpinsrd xmm9, xmm9, dword ptr [rdx + rdi - 484], 2
	vpinsrd xmm8, xmm8, dword ptr [rdx + rdi - 100], 2
	vpinsrd xmm9, xmm9, dword ptr [rdx + rdi - 388], 3
	vpinsrd xmm8, xmm8, dword ptr [rdx + rdi - 4], 3
	vinserti128 ymm8, ymm9, xmm8, 1
	vmovd xmm9, dword ptr [rdx + rdi - 2976]
	vpmaxsd ymm3, ymm8, ymm3
	vmovd xmm8, dword ptr [rdx + rdi - 2592]
	vpinsrd xmm9, xmm9, dword ptr [rdx + rdi - 2880], 1
	vpinsrd xmm8, xmm8, dword ptr [rdx + rdi - 2496], 1
	vpinsrd xmm9, xmm9, dword ptr [rdx + rdi - 2784], 2
	vpinsrd xmm8, xmm8, dword ptr [rdx + rdi - 2400], 2
	vpinsrd xmm9, xmm9, dword ptr [rdx + rdi - 2688], 3
	vpinsrd xmm8, xmm8, dword ptr [rdx + rdi - 2304], 3
	vinserti128 ymm8, ymm9, xmm8, 1
	vmovd xmm9, dword ptr [rdx + rdi - 2208]
	vpmaxsd ymm4, ymm8, ymm4
	vmovd xmm8, dword ptr [rdx + rdi - 1824]
	vpinsrd xmm9, xmm9, dword ptr [rdx + rdi - 2112], 1
	vpinsrd xmm8, xmm8, dword ptr [rdx + rdi - 1728], 1
	vpinsrd xmm9, xmm9, dword ptr [rdx + rdi - 2016], 2
	vpinsrd xmm8, xmm8, dword ptr [rdx + rdi - 1632], 2
	vpinsrd xmm9, xmm9, dword ptr [rdx + rdi - 1920], 3
	vpinsrd xmm8, xmm8, dword ptr [rdx + rdi - 1536], 3
	vinserti128 ymm8, ymm9, xmm8, 1
	vmovd xmm9, dword ptr [rdx + rdi - 1440]
	vpmaxsd ymm5, ymm8, ymm5
	vmovd xmm8, dword ptr [rdx + rdi - 1056]
	vpinsrd xmm9, xmm9, dword ptr [rdx + rdi - 1344], 1
	vpinsrd xmm8, xmm8, dword ptr [rdx + rdi - 960], 1
	vpinsrd xmm9, xmm9, dword ptr [rdx + rdi - 1248], 2
	vpinsrd xmm8, xmm8, dword ptr [rdx + rdi - 864], 2
	vpinsrd xmm9, xmm9, dword ptr [rdx + rdi - 1152], 3
	vpinsrd xmm8, xmm8, dword ptr [rdx + rdi - 768], 3
	vinserti128 ymm8, ymm9, xmm8, 1
	vmovd xmm9, dword ptr [rdx + rdi - 672]
	vpmaxsd ymm6, ymm8, ymm6
	vmovd xmm8, dword ptr [rdx + rdi - 288]
	vpinsrd xmm9, xmm9, dword ptr [rdx + rdi - 576], 1
	vpinsrd xmm8, xmm8, dword ptr [rdx + rdi - 192], 1
	vpinsrd xmm9, xmm9, dword ptr [rdx + rdi - 480], 2
	vpinsrd xmm8, xmm8, dword ptr [rdx + rdi - 96], 2
	vpinsrd xmm9, xmm9, dword ptr [rdx + rdi - 384], 3
	vpinsrd xmm8, xmm8, dword ptr [rdx + rdi], 3
	add rdi, 3072
	vinserti128 ymm8, ymm9, xmm8, 1
	vpmaxsd ymm7, ymm8, ymm7
	cmp rsi, rdi
	jne .L50d71
	vpmaxsd ymm4, ymm4, ymm5
	vpmaxsd ymm5, ymm6, ymm7
	vpmaxsd ymm0, ymm0, ymm1
	vpmaxsd ymm1, ymm2, ymm3
	vpmaxsd ymm4, ymm4, ymm5
	vpmaxsd ymm0, ymm0, ymm1
	vextracti128 xmm5, ymm4, 1
	vextracti128 xmm1, ymm0, 1
	vpmaxsd xmm4, xmm4, xmm5
	vpmaxsd xmm0, xmm0, xmm1
	vpshufd xmm5, xmm4, 238
	vpshufd xmm1, xmm0, 238
	vpmaxsd xmm4, xmm4, xmm5
	vpmaxsd xmm0, xmm0, xmm1
	vpshufd xmm5, xmm4, 85
	vpshufd xmm1, xmm0, 85
	vpmaxsd xmm4, xmm4, xmm5
	vpmaxsd xmm0, xmm0, xmm1
	vmovd r9d, xmm4
	vmovd r10d, xmm0
	cmp rcx, rax
	je .L51109
.L510d7:
	lea rdx, [rcx + 2*rcx]
	mov rsi, rax
	shl rdx, 5
	sub rsi, rcx
	lea rdx, [rdx + rbx + 18088]
.L510ed:
	mov ecx, dword ptr [rdx - 4]
	mov edi, dword ptr [rdx]
	cmp ecx, r10d
	cmovg r10d, ecx
	cmp edi, r9d
	cmovg r9d, edi
	add rdx, 96
	dec rsi
	jne .L510ed
.L51109:
	test r8d, r8d
	jle .L5114a
	shl rax, 5
	xor r13d, r13d
	xor esi, esi
	lea rcx, [rax + 2*rax]
.L5111b:
	mov eax, r10d
	cdq
	idiv dword ptr [rbx + rsi + 18084]
	test edx, edx
	jne .L50cb4
	mov eax, r9d
	cdq
	idiv dword ptr [rbx + rsi + 18088]
	test edx, edx
	jne .L50cb4
	add rsi, 96
	cmp rcx, rsi
	jne .L5111b
.L5114a:
	mov rax, qword ptr [rbp - 48]
	lea esi, [8*r10]
	xor edx, edx
	lea edi, [8*r9]
	lea eax, [rax + 8*r10 - 1]
	div esi
	xor edx, edx
	mov ecx, eax
	lea eax, [r12 + 8*r9 - 1]
	div edi
	mov dword ptr [rbx + 18056], r10d
	mov dword ptr [rbx + 18060], r9d
	mov dword ptr [rbx + 18072], esi
	mov dword ptr [rbx + 18076], edi
	mov dword ptr [rbx + 18064], ecx
	mov dword ptr [rbx + 18068], eax
	test r8d, r8d
	jle .L51305
	lea eax, [r10 - 1]
	lea edx, [r9 - 1]
	lea r12, [rbx + 18172]
	xor ecx, ecx
	mov qword ptr [rbp - 96], r9
	mov qword ptr [rbp - 88], r10
	mov dword ptr [rbp - 72], eax
	mov dword ptr [rbp - 68], edx
	jmp .L51207
.L511c2:
	imul r13d, r15d
	add rax, 15
	xor esi, esi
	and rax, -16
	mov rdi, rax
	mov qword ptr [r12 - 12], rax
	movsxd rdx, r13d
	add rdx, rdx
	call qword ptr [rip + memset_ptr]
	mov r8d, dword ptr [r14 + 8]
.L511e8:
	mov rcx, qword ptr [rbp - 48]
	mov r9, qword ptr [rbp - 96]
	mov r10, qword ptr [rbp - 88]
	movsxd rax, r8d
	add r12, 96
	inc rcx
	cmp rcx, rax
	jge .L51305
.L51207:
	mov r13d, dword ptr [r12 - 88]
	mov eax, dword ptr [r14]
	xor edx, edx
	mov qword ptr [rbp - 48], rcx
	mov qword ptr [rbp - 64], r8
	mov r15d, dword ptr [r12 - 84]
	imul eax, r13d
	add eax, dword ptr [rbp - 72]
	div r10d
	xor edx, edx
	mov dword ptr [r12 - 64], eax
	mov eax, dword ptr [r14 + 4]
	imul eax, r15d
	add eax, dword ptr [rbp - 68]
	div r9d
	mov edx, 15
	mov dword ptr [r12 - 60], eax
	imul r13d, dword ptr [rbx + 18064]
	lea edi, [8*r13]
	mov dword ptr [r12 - 56], edi
	mov dword ptr [rbp - 56], edi
	imul r15d, dword ptr [rbx + 18068]
	lea esi, [8*r15]
	mov dword ptr [r12 - 52], esi
	mov dword ptr [rbp - 76], esi
	vzeroupper
	call stbi__malloc_mad2
	vpxor xmm0, xmm0, xmm0
	mov qword ptr [r12 - 12], 0
	vmovdqu xmmword ptr [r12 - 28], xmm0
	mov qword ptr [r12 - 36], rax
	test rax, rax
	je .L512ef
	add rax, 15
	mov r8, qword ptr [rbp - 64]
	and rax, -16
	mov qword ptr [r12 - 44], rax
	cmp dword ptr [rbx + 18480], 0
	je .L511e8
	mov dword ptr [r12 - 4], r13d
	mov dword ptr [r12], r15d
	mov r15d, dword ptr [rbp - 56]
	mov r13d, dword ptr [rbp - 76]
	mov edx, 2
	mov ecx, 15
	mov edi, r15d
	mov esi, r13d
	call stbi__malloc_mad3
	mov qword ptr [r12 - 28], rax
	test rax, rax
	jne .L511c2
.L512ef:
	mov rsi, qword ptr [rbp - 48]
	mov rdi, rbx
	inc esi
	call stbi__free_jpeg_components
	xor r13d, r13d
	jmp .L50cb4
.L51305:
	mov r13d, 1
	jmp .L50cb4
	.size stbi__process_frame_header, . - stbi__process_frame_header
.endif

.ifndef FROM_C_stbi__get8
	.section .text.stbi__get8,"ax",@progbits
	.globl stbi__get8
	.type stbi__get8,@function
stbi__get8:
	mov rax, qword ptr [rdi + 192]
	cmp rax, qword ptr [rdi + 200]
	jae .L5132f
	lea rcx, [rax + 1]
	mov qword ptr [rdi + 192], rcx
	movzx eax, byte ptr [rax]
	ret
.L5132f:
	cmp dword ptr [rdi + 48], 0
	je .L5137b
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov rax, qword ptr [rdi + 40]
	mov edx, dword ptr [rdi + 52]
	lea rbx, [rdi + 56]
	mov r14, rdi
	mov rsi, rbx
	mov rdi, rax
	call qword ptr [r14 + 16]
	mov edx, dword ptr [r14 + 192]
	sub edx, dword ptr [r14 + 208]
	mov rcx, r14
	add dword ptr [r14 + 184], edx
	test eax, eax
	je .L5137e
	movsxd rdx, eax
	movzx eax, byte ptr [rbx]
	add rdx, rbx
	jmp .L5138f
.L5137b:
	xor eax, eax
	ret
.L5137e:
	mov dword ptr [rcx + 48], 0
	lea rdx, [rcx + 57]
	mov byte ptr [rcx + 56], 0
	xor eax, eax
.L5138f:
	lea rsi, [rcx + 57]
	mov qword ptr [rcx + 200], rdx
	mov qword ptr [rcx + 192], rsi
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
	.size stbi__get8, . - stbi__get8
.endif

.ifndef FROM_C_stbi__get16be
	.section .text.stbi__get16be,"ax",@progbits
	.globl stbi__get16be
	.type stbi__get16be,@function
stbi__get16be:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov rcx, qword ptr [rdi + 192]
	mov rax, qword ptr [rdi + 200]
	mov rbx, rdi
	cmp rcx, rax
	jae .L513ec
	lea rdx, [rcx + 1]
	mov qword ptr [rbx + 192], rdx
	movzx r15d, byte ptr [rcx]
	mov rcx, rdx
	cmp rcx, rax
	jae .L5142c
	jmp .L51492
.L513ec:
	cmp dword ptr [rbx + 48], 0
	je .L51424
	mov rdi, qword ptr [rbx + 40]
	mov edx, dword ptr [rbx + 52]
	lea r14, [rbx + 56]
	mov rsi, r14
	call qword ptr [rbx + 16]
	mov ecx, dword ptr [rbx + 192]
	sub ecx, dword ptr [rbx + 208]
	add dword ptr [rbx + 184], ecx
	test eax, eax
	je .L51469
	movzx r15d, byte ptr [r14]
	cdqe
	add rax, r14
	jmp .L5147b
.L51424:
	xor r15d, r15d
	cmp rcx, rax
	jb .L51492
.L5142c:
	cmp dword ptr [rbx + 48], 0
	je .L51465
	mov rdi, qword ptr [rbx + 40]
	mov edx, dword ptr [rbx + 52]
	lea r14, [rbx + 56]
	mov rsi, r14
	call qword ptr [rbx + 16]
	mov ecx, dword ptr [rbx + 192]
	sub ecx, dword ptr [rbx + 208]
	add dword ptr [rbx + 184], ecx
	test eax, eax
	je .L514a2
	movsxd rcx, eax
	movzx eax, byte ptr [r14]
	add rcx, r14
	jmp .L514b3
.L51465:
	xor eax, eax
	jmp .L514c5
.L51469:
	mov dword ptr [rbx + 48], 0
	lea rax, [rbx + 57]
	mov byte ptr [rbx + 56], 0
	xor r15d, r15d
.L5147b:
	lea rcx, [rbx + 57]
	mov qword ptr [rbx + 200], rax
	mov qword ptr [rbx + 192], rcx
	cmp rcx, rax
	jae .L5142c
.L51492:
	lea rax, [rcx + 1]
	mov qword ptr [rbx + 192], rax
	movzx eax, byte ptr [rcx]
	jmp .L514c5
.L514a2:
	mov dword ptr [rbx + 48], 0
	lea rcx, [rbx + 57]
	mov byte ptr [rbx + 56], 0
	xor eax, eax
.L514b3:
	lea rdx, [rbx + 57]
	mov qword ptr [rbx + 200], rcx
	mov qword ptr [rbx + 192], rdx
.L514c5:
	movzx ecx, r15b
	movzx eax, al
	shl ecx, 8
	or eax, ecx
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
	.size stbi__get16be, . - stbi__get16be
.endif

.ifndef FROM_C_stbi__build_huffman
	.section .text.stbi__build_huffman,"ax",@progbits
	.globl stbi__build_huffman
	.type stbi__build_huffman,@function
stbi__build_huffman:
	push rbp
	push rbx
	lea rcx, [rdi + 1280]
	xor edx, edx
	lea rax, [rip + aBadSizeList]
	xor r8d, r8d
	jmp .L5150c
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L51500:
	add r8d, ebx
.L51503:
	inc rdx
	cmp rdx, 16
	je .L51559
.L5150c:
	cmp dword ptr [rsi + 4*rdx], 0
	jle .L51503
	movsxd r11, r8d
	mov r10d, 256
	lea r9d, [rdx + 1]
	cmp r11d, 257
	mov ebx, r11d
	cmovge r10d, r11d
	add r11, rcx
	neg r10d
	add r10, rbx
	xor ebx, ebx
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L51540:
	mov ebp, r10d
	mov byte ptr [r11 + rbx], r9b
	add ebp, ebx
	je .L51607
	inc rbx
	cmp ebx, dword ptr [rsi + 4*rdx]
	jl .L51540
	jmp .L51500
.L51559:
	movsxd rax, r8d
	lea rdx, [rdi + 512]
	lea rsi, [rdi + 1281]
	xor r9d, r9d
	mov r8d, 1
	xor ecx, ecx
	mov byte ptr [rdi + rax + 1280], 0
	lea rax, [rip + aBadCodeLengths]
	jmp .L515af
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L51590:
	mov r10b, 16
	sub r10b, r8b
	shlx r10d, r9d, r10d
	add r9d, r9d
	mov dword ptr [rdi + 4*r8 + 1540], r10d
	inc r8
	cmp r8, 17
	je .L51616
.L515af:
	mov r10d, ecx
	sub r10d, r9d
	mov dword ptr [rdi + 4*r8 + 1612], r10d
	movsxd r10, ecx
	movzx r11d, byte ptr [rdi + r10 + 1280]
	cmp r8, r11
	jne .L51590
	lea r11, [rdx + 2*r10]
	add r10, rsi
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L515e0:
	mov word ptr [r11], r9w
	inc r9d
	add r11, 2
	inc ecx
	movzx ebx, byte ptr [r10]
	inc r10
	cmp r8, rbx
	je .L515e0
	lea r10d, [r9 - 1]
	shrx r10d, r10d, r8d
	test r10d, r10d
	je .L51590
.L51607:
	mov qword ptr [rip + stbi__g_failure_reason], rax
	xor eax, eax
.L51610:
	pop rbx
	pop rbp
	vzeroupper
	ret
.L51616:
	vpcmpeqd ymm0, ymm0, ymm0
	mov eax, 1
	mov dword ptr [rdi + 1608], 4294967295
	vmovdqu ymmword ptr [rdi], ymm0
	vmovdqu ymmword ptr [rdi + 32], ymm0
	vmovdqu ymmword ptr [rdi + 64], ymm0
	vmovdqu ymmword ptr [rdi + 96], ymm0
	vmovdqu ymmword ptr [rdi + 128], ymm0
	vmovdqu ymmword ptr [rdi + 160], ymm0
	vmovdqu ymmword ptr [rdi + 192], ymm0
	vmovdqu ymmword ptr [rdi + 224], ymm0
	vmovdqu ymmword ptr [rdi + 256], ymm0
	vmovdqu ymmword ptr [rdi + 288], ymm0
	vmovdqu ymmword ptr [rdi + 320], ymm0
	vmovdqu ymmword ptr [rdi + 352], ymm0
	vmovdqu ymmword ptr [rdi + 384], ymm0
	vmovdqu ymmword ptr [rdi + 416], ymm0
	vmovdqu ymmword ptr [rdi + 448], ymm0
	vmovdqu ymmword ptr [rdi + 480], ymm0
	test ecx, ecx
	jle .L51610
	mov ecx, ecx
	xor edx, edx
	jmp .L516bc
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L516b0:
	inc rdx
	cmp rdx, rcx
	je .L51610
.L516bc:
	movzx r8d, byte ptr [rdi + rdx + 1280]
	cmp r8, 9
	ja .L516b0
	movzx r9d, word ptr [rdi + 2*rdx + 512]
	mov esi, 9
	sub rsi, r8
	shlx r8, r9, rsi
	xor r9d, r9d
	add r8, rdi
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L516f0:
	mov byte ptr [r8 + r9], dl
	inc r9
	shrx r10d, r9d, esi
	test r10d, r10d
	je .L516f0
	jmp .L516b0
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
	.size stbi__build_huffman, . - stbi__build_huffman
.endif

.ifndef FROM_C_stbi__mad3sizes_valid
	.section .text.stbi__mad3sizes_valid,"ax",@progbits
	.globl stbi__mad3sizes_valid
	.type stbi__mad3sizes_valid,@function
stbi__mad3sizes_valid:
	mov eax, esi
	xor r9d, r9d
	or eax, edi
	js .L51769
	mov r8d, edx
	test esi, esi
	je .L51730
	mov eax, 2147483647
	xor edx, edx
	xor r9d, r9d
	div esi
	cmp eax, edi
	jl .L51769
.L51730:
	imul esi, edi
	mov r9d, 0
	mov eax, esi
	or eax, r8d
	js .L51769
	test r8d, r8d
	je .L51756
	mov eax, 2147483647
	xor edx, edx
	xor r9d, r9d
	div r8d
	cmp eax, esi
	jl .L51769
.L51756:
	imul esi, r8d
	xor ecx, 2147483647
	xor r9d, r9d
	cmp ecx, esi
	setge r9b
.L51769:
	mov eax, r9d
	ret
	int3
	int3
	int3
	.size stbi__mad3sizes_valid, . - stbi__mad3sizes_valid
.endif

.ifndef FROM_C_stbi__malloc_mad2
	.section .text.stbi__malloc_mad2,"ax",@progbits
	.globl stbi__malloc_mad2
	.type stbi__malloc_mad2,@function
stbi__malloc_mad2:
	mov eax, esi
	or eax, edi
	js .L51797
	mov ecx, edx
	test esi, esi
	je .L51789
	mov eax, 2147483647
	xor edx, edx
	div esi
	cmp eax, edi
	jl .L51797
.L51789:
	imul esi, edi
	mov eax, ecx
	xor eax, 2147483647
	cmp eax, esi
	jge .L5179a
.L51797:
	xor eax, eax
	ret
.L5179a:
	add esi, ecx
	movsxd rdi, esi
	jmp qword ptr [rip + malloc_ptr]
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
	.size stbi__malloc_mad2, . - stbi__malloc_mad2
.endif

.ifndef FROM_C_stbi__free_jpeg_components
	.section .text.stbi__free_jpeg_components,"ax",@progbits
	.globl stbi__free_jpeg_components
	.type stbi__free_jpeg_components,@function
stbi__free_jpeg_components:
	test esi, esi
	jle .L5184f
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov r12, qword ptr [rip + free_ptr]
	mov eax, esi
	mov rbx, rdi
	xor r15d, r15d
	shl rax, 5
	add rbx, 18160
	lea r14, [rax + 2*rax]
	jmp .L517f9
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L517f0:
	add r15, 96
	cmp r14, r15
	je .L51847
.L517f9:
	mov rdi, qword ptr [rbx + r15 - 24]
	test rdi, rdi
	je .L51811
	call r12
	vxorps xmm0, xmm0, xmm0
	vmovups xmmword ptr [rbx + r15 - 32], xmm0
.L51811:
	mov rdi, qword ptr [rbx + r15 - 16]
	test rdi, rdi
	je .L5182f
	call r12
	mov qword ptr [rbx + r15 - 16], 0
	mov qword ptr [rbx + r15], 0
.L5182f:
	mov rdi, qword ptr [rbx + r15 - 8]
	test rdi, rdi
	je .L517f0
	call r12
	mov qword ptr [rbx + r15 - 8], 0
	jmp .L517f0
.L51847:
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
.L5184f:
	ret
	.size stbi__free_jpeg_components, . - stbi__free_jpeg_components
.endif

.ifndef FROM_C_stbi__malloc_mad3
	.section .text.stbi__malloc_mad3,"ax",@progbits
	.globl stbi__malloc_mad3
	.type stbi__malloc_mad3,@function
stbi__malloc_mad3:
	mov eax, esi
	or eax, edi
	js .L51896
	mov r8d, edx
	test esi, esi
	je .L5186a
	mov eax, 2147483647
	xor edx, edx
	div esi
	cmp eax, edi
	jl .L51896
.L5186a:
	imul esi, edi
	mov eax, esi
	or eax, r8d
	js .L51896
	test r8d, r8d
	je .L51887
	mov eax, 2147483647
	xor edx, edx
	div r8d
	cmp eax, esi
	jl .L51896
.L51887:
	imul esi, r8d
	mov eax, ecx
	xor eax, 2147483647
	cmp eax, esi
	jge .L51899
.L51896:
	xor eax, eax
	ret
.L51899:
	add esi, ecx
	movsxd rdi, esi
	jmp qword ptr [rip + malloc_ptr]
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
	.size stbi__malloc_mad3, . - stbi__malloc_mad3
.endif

.ifndef FROM_C_stbi__parse_png_file
	.section .text.stbi__parse_png_file,"ax",@progbits
	.globl stbi__parse_png_file
	.type stbi__parse_png_file,@function
stbi__parse_png_file:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 7832
	mov byte ptr [rbp - 126], 0
	mov word ptr [rbp - 128], 0
	lea rax, [rdi + 8]
	vpxor xmm0, xmm0, xmm0
	mov dword ptr [rbp - 156], edx
	mov r13d, esi
	mov qword ptr [rbp - 72], rdi
	xor ebx, ebx
	lea r15, [rip + data_cfa90]
	mov r14, qword ptr [rdi]
	mov qword ptr [rbp - 112], rax
	mov dword ptr [rdi + 36], 0
	vmovdqu xmmword ptr [rdi + 8], xmm0
	mov qword ptr [rdi + 24], 0
	lea rax, [r14 + 56]
	lea rcx, [r14 + 57]
	mov qword ptr [rbp - 80], rax
	mov qword ptr [rbp - 64], rcx
	mov rcx, qword ptr [r14 + 192]
	mov rax, qword ptr [r14 + 200]
	mov r12, qword ptr [rbp - 80]
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L51930:
	cmp rcx, rax
	jae .L51950
	lea rsi, [rcx + 1]
	mov qword ptr [r14 + 192], rsi
	movzx edx, byte ptr [rcx]
	mov rcx, rsi
	jmp .L519b7
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L51950:
	cmp dword ptr [r14 + 48], 0
	je .L5198f
	mov rdi, qword ptr [r14 + 40]
	mov edx, dword ptr [r14 + 52]
	mov rsi, r12
	call qword ptr [r14 + 16]
	mov ecx, dword ptr [r14 + 192]
	sub ecx, dword ptr [r14 + 208]
	add dword ptr [r14 + 184], ecx
	test eax, eax
	je .L51993
	movzx edx, byte ptr [r12]
	mov rcx, qword ptr [rbp - 64]
	cdqe
	add rax, r12
	jmp .L519a9
.L5198f:
	xor edx, edx
	jmp .L519b7
.L51993:
	mov rcx, qword ptr [rbp - 64]
	mov dword ptr [r14 + 48], 0
	mov byte ptr [r14 + 56], 0
	xor edx, edx
	mov rax, rcx
.L519a9:
	mov qword ptr [r14 + 200], rax
	mov qword ptr [r14 + 192], rcx
.L519b7:
	cmp dl, byte ptr [rbx + r15]
	jne .L53a49
	inc rbx
	cmp rbx, 8
	jne .L51930
	mov edi, 1
	mov dword ptr [rbp - 88], r13d
	cmp r13d, 1
	je .L53a4b
	xor eax, eax
	mov dword ptr [rbp - 56], 1
	mov dword ptr [rbp - 152], 0
	mov dword ptr [rbp - 44], 0
	mov qword ptr [rbp - 176], rax
	xor eax, eax
	mov qword ptr [rbp - 144], rax
	xor eax, eax
	mov qword ptr [rbp - 104], rax
	xor eax, eax
	mov qword ptr [rbp - 96], rax
	xor eax, eax
	mov qword ptr [rbp - 168], rax
	jmp .L51a40
.L51a22:
	mov dword ptr [rbp - 56], 0
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L51a30:
	mov rdi, r14
	call stbi__get16be
	mov rdi, r14
	call stbi__get16be
.L51a40:
	mov rdi, r14
	call stbi__get16be
	mov ebx, eax
	mov rdi, r14
	shl ebx, 16
	call stbi__get16be
	mov r13d, eax
	mov eax, ebx
	mov rdi, r14
	or eax, r13d
	mov qword ptr [rbp - 120], rax
	call stbi__get16be
	mov r12d, eax
	mov rdi, r14
	mov r15d, eax
	shl r12d, 16
	call stbi__get16be
	or eax, r12d
	cmp eax, 1229472849
	jle .L51bd0
	cmp eax, 1229472850
	je .L51cb9
	mov ecx, dword ptr [rbp - 56]
	cmp eax, 1347179589
	je .L51d57
	cmp eax, 1951551059
	jne .L51fe0
	mov eax, dword ptr [rbp - 44]
	xor edi, edi
	test ecx, ecx
	jne .L53a4b
	mov rcx, qword ptr [rbp - 112]
	cmp qword ptr [rcx], 0
	jne .L53a4b
	test al, al
	je .L5212b
	cmp dword ptr [rbp - 88], 2
	mov rcx, qword ptr [rbp - 120]
	je .L524c9
	mov rax, qword ptr [rbp - 104]
	test eax, eax
	je .L53a4b
	cmp eax, ecx
	jb .L53a4b
	mov al, 4
	mov dword ptr [rbp - 44], eax
	test ecx, ecx
	je .L51a22
	mov rcx, qword ptr [r14 + 192]
	mov rax, qword ptr [r14 + 200]
	mov r15, qword ptr [rbp - 80]
	add r13d, ebx
	xor ebx, ebx
	mov dword ptr [rbp - 56], 0
	shl r13, 2
	jmp .L51b5a
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L51b30:
	lea rsi, [rcx + 1]
	mov qword ptr [r14 + 192], rsi
	movzx edx, byte ptr [rcx]
	mov rcx, rsi
.L51b41:
	mov esi, ebx
	add rbx, 4
	and esi, -4
	mov byte ptr [rbp + rsi - 1277], dl
	cmp r13, rbx
	je .L51a30
.L51b5a:
	cmp rcx, rax
	jb .L51b30
	cmp dword ptr [r14 + 48], 0
	je .L51b9d
	mov rdi, qword ptr [r14 + 40]
	mov edx, dword ptr [r14 + 52]
	mov rsi, r15
	call qword ptr [r14 + 16]
	mov ecx, dword ptr [r14 + 192]
	sub ecx, dword ptr [r14 + 208]
	add dword ptr [r14 + 184], ecx
	test eax, eax
	je .L51ba1
	movzx edx, byte ptr [r15]
	mov rcx, qword ptr [rbp - 64]
	cdqe
	add rax, r15
	jmp .L51bb7
.L51b9d:
	xor edx, edx
	jmp .L51b41
.L51ba1:
	mov rcx, qword ptr [rbp - 64]
	mov dword ptr [r14 + 48], 0
	mov byte ptr [r14 + 56], 0
	xor edx, edx
	mov rax, rcx
.L51bb7:
	mov qword ptr [r14 + 200], rax
	mov qword ptr [r14 + 192], rcx
	jmp .L51b41
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L51bd0:
	cmp eax, 1130840649
	je .L51f8d
	mov r8, qword ptr [rip + memcpy_ptr]
	cmp eax, 1229209940
	jne .L51fd2
	xor edi, edi
	cmp dword ptr [rbp - 56], 0
	jne .L53a4b
	mov eax, dword ptr [rbp - 44]
	test al, al
	je .L51c0a
	cmp dword ptr [rbp - 104], 0
	je .L53a4b
.L51c0a:
	cmp dword ptr [rbp - 88], 2
	je .L524b0
	mov r15, qword ptr [rbp - 120]
	cmp r15d, 1073741824
	ja .L53a4b
	mov rcx, qword ptr [rbp - 96]
	mov eax, r15d
	xor eax, 2147483647
	cmp eax, ecx
	jl .L53a4b
	mov edx, dword ptr [rbp - 152]
	lea r12d, [r15 + rcx]
	cmp r12d, edx
	jbe .L5209c
	cmp r15d, 4097
	mov ebx, 4096
	cmovae ebx, r15d
	test edx, edx
	cmovne ebx, edx
	cmp r12d, ebx
	jbe .L51c83
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L51c70:
	cmp ebx, 1073741823
	ja .L53a49
	add ebx, ebx
	cmp r12d, ebx
	ja .L51c70
.L51c83:
	mov rax, qword ptr [rbp - 112]
	mov esi, ebx
	mov rdi, qword ptr [rax]
	call qword ptr [rip + realloc_ptr]
	mov edi, 0
	test rax, rax
	je .L53a4b
	mov rcx, qword ptr [rbp - 112]
	mov r8, qword ptr [rip + memcpy_ptr]
	mov edx, ebx
	mov qword ptr [rcx], rax
	mov rcx, qword ptr [rbp - 96]
	jmp .L520a3
.L51cb9:
	xor edi, edi
	cmp dword ptr [rbp - 56], 0
	mov r12, qword ptr [rbp - 80]
	je .L53a4b
	cmp dword ptr [rbp - 120], 13
	jne .L53a4b
	mov rdi, r14
	call stbi__get16be
	mov ebx, eax
	mov rdi, r14
	shl ebx, 16
	call stbi__get16be
	or eax, ebx
	mov rdi, r14
	mov dword ptr [r14], eax
	call stbi__get16be
	mov ebx, eax
	mov rdi, r14
	shl ebx, 16
	call stbi__get16be
	or eax, ebx
	mov dword ptr [r14 + 4], eax
	cmp eax, 4096
	ja .L53a49
	cmp dword ptr [r14], 4096
	mov edi, 0
	ja .L53a4b
	mov rax, qword ptr [r14 + 192]
	mov rcx, qword ptr [r14 + 200]
	cmp rax, rcx
	jae .L5204d
	lea rdx, [rax + 1]
	mov r15, qword ptr [rbp - 72]
	mov r13, qword ptr [rbp - 64]
	mov qword ptr [r14 + 192], rdx
	movzx eax, byte ptr [rax]
	jmp .L52219
.L51d57:
	xor edi, edi
	test ecx, ecx
	jne .L53a4b
	mov rcx, qword ptr [rbp - 120]
	cmp ecx, 768
	ja .L53a4b
	movzx eax, r13w
	imul eax, eax, 43691
	shr eax, 17
	mov qword ptr [rbp - 104], rax
	lea eax, [rax + 2*rax]
	cmp eax, ecx
	jne .L53a4b
	cmp r13w, 3
	jb .L51a22
	mov rbx, qword ptr [rbp - 104]
	mov rcx, qword ptr [r14 + 192]
	mov rax, qword ptr [r14 + 200]
	mov r12, qword ptr [rbp - 80]
	mov r13, qword ptr [rbp - 64]
	mov dword ptr [rbp - 56], 0
	cmp ebx, 1
	adc ebx, 0
	xor r15d, r15d
	jmp .L51dfe
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L51dd0:
	lea rsi, [rcx + 1]
	mov qword ptr [r14 + 192], rsi
	movzx edx, byte ptr [rcx]
	mov rcx, rsi
.L51de1:
	mov byte ptr [rbp + 4*r15 - 1278], dl
	mov byte ptr [rbp + 4*r15 - 1277], -1
	inc r15
	cmp rbx, r15
	je .L51a30
.L51dfe:
	cmp rcx, rax
	jae .L51e20
	lea rsi, [rcx + 1]
	mov qword ptr [r14 + 192], rsi
	movzx edx, byte ptr [rcx]
	mov rcx, rsi
	jmp .L51e82
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L51e20:
	cmp dword ptr [r14 + 48], 0
	je .L51e5b
	mov rdi, qword ptr [r14 + 40]
	mov edx, dword ptr [r14 + 52]
	mov rsi, r12
	call qword ptr [r14 + 16]
	mov ecx, dword ptr [r14 + 192]
	sub ecx, dword ptr [r14 + 208]
	add dword ptr [r14 + 184], ecx
	test eax, eax
	je .L51e5f
	movzx edx, byte ptr [r12]
	cdqe
	add rax, r12
	jmp .L51e71
.L51e5b:
	xor edx, edx
	jmp .L51e82
.L51e5f:
	mov dword ptr [r14 + 48], 0
	mov byte ptr [r14 + 56], 0
	xor edx, edx
	mov rax, r13
.L51e71:
	mov rcx, r13
	mov qword ptr [r14 + 200], rax
	mov qword ptr [r14 + 192], r13
.L51e82:
	mov byte ptr [rbp + 4*r15 - 1280], dl
	cmp rcx, rax
	jae .L51eb0
	lea rsi, [rcx + 1]
	mov qword ptr [r14 + 192], rsi
	movzx edx, byte ptr [rcx]
	mov rcx, rsi
	jmp .L51f12
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L51eb0:
	cmp dword ptr [r14 + 48], 0
	je .L51eeb
	mov rdi, qword ptr [r14 + 40]
	mov edx, dword ptr [r14 + 52]
	mov rsi, r12
	call qword ptr [r14 + 16]
	mov ecx, dword ptr [r14 + 192]
	sub ecx, dword ptr [r14 + 208]
	add dword ptr [r14 + 184], ecx
	test eax, eax
	je .L51eef
	movzx edx, byte ptr [r12]
	cdqe
	add rax, r12
	jmp .L51f01
.L51eeb:
	xor edx, edx
	jmp .L51f12
.L51eef:
	mov dword ptr [r14 + 48], 0
	mov byte ptr [r14 + 56], 0
	xor edx, edx
	mov rax, r13
.L51f01:
	mov rcx, r13
	mov qword ptr [r14 + 200], rax
	mov qword ptr [r14 + 192], r13
.L51f12:
	mov byte ptr [rbp + 4*r15 - 1279], dl
	cmp rcx, rax
	jb .L51dd0
	cmp dword ptr [r14 + 48], 0
	je .L51f5e
	mov rdi, qword ptr [r14 + 40]
	mov edx, dword ptr [r14 + 52]
	mov rsi, r12
	call qword ptr [r14 + 16]
	mov ecx, dword ptr [r14 + 192]
	sub ecx, dword ptr [r14 + 208]
	add dword ptr [r14 + 184], ecx
	test eax, eax
	je .L51f65
	movzx edx, byte ptr [r12]
	cdqe
	add rax, r12
	jmp .L51f77
.L51f5e:
	xor edx, edx
	jmp .L51de1
.L51f65:
	mov dword ptr [r14 + 48], 0
	mov byte ptr [r14 + 56], 0
	xor edx, edx
	mov rax, r13
.L51f77:
	mov rcx, r13
	mov qword ptr [r14 + 200], rax
	mov qword ptr [r14 + 192], r13
	jmp .L51de1
.L51f8d:
	mov rax, qword ptr [rbp - 72]
	mov rdi, qword ptr [rbp - 120]
	mov dword ptr [rax + 36], 1
	test edi, edi
	je .L51a30
	js .L521e1
	cmp qword ptr [r14 + 16], 0
	je .L5230e
	mov rcx, qword ptr [r14 + 200]
	mov rax, qword ptr [r14 + 192]
	mov esi, edi
	mov edx, ecx
	sub edx, eax
	sub esi, edx
	jg .L52039
	jmp .L52315
.L51fd2:
	mov ecx, dword ptr [rbp - 56]
	cmp eax, 1229278788
	je .L52496
.L51fe0:
	xor edi, edi
	test ecx, ecx
	jne .L53a4b
	mov r8, qword ptr [rbp - 120]
	and r15d, 8192
	je .L53a4b
	test r8d, r8d
	je .L51a22
	js .L521da
	cmp qword ptr [r14 + 16], 0
	mov dword ptr [rbp - 56], 0
	je .L52319
	mov rcx, qword ptr [r14 + 200]
	mov rax, qword ptr [r14 + 192]
	mov esi, r8d
	mov edx, ecx
	sub edx, eax
	sub esi, edx
	jle .L52320
.L52039:
	mov qword ptr [r14 + 192], rcx
	mov rdi, qword ptr [r14 + 40]
	call qword ptr [r14 + 24]
	jmp .L51a30
.L5204d:
	cmp dword ptr [r14 + 48], 0
	mov r15, qword ptr [rbp - 72]
	mov r13, qword ptr [rbp - 64]
	je .L524db
	mov rdi, qword ptr [r14 + 40]
	mov edx, dword ptr [r14 + 52]
	mov rsi, r12
	call qword ptr [r14 + 16]
	mov ecx, dword ptr [r14 + 192]
	sub ecx, dword ptr [r14 + 208]
	add dword ptr [r14 + 184], ecx
	test eax, eax
	je .L521f4
	movsxd rcx, eax
	movzx eax, byte ptr [r12]
	add rcx, r12
	jmp .L52206
.L5209c:
	mov rax, qword ptr [rbp - 112]
	mov rax, qword ptr [rax]
.L520a3:
	mov dword ptr [rbp - 152], edx
	test r15d, r15d
	je .L521c7
	mov ecx, ecx
	mov rsi, qword ptr [r14 + 192]
	add rax, rcx
	mov rcx, qword ptr [r14 + 200]
	sub rcx, rsi
	cmp qword ptr [r14 + 16], 0
	je .L521ab
	mov ebx, r15d
	sub ebx, ecx
	jle .L521ab
	movsxd r15, ecx
	mov rdi, rax
	mov r13, rax
	mov rdx, r15
	call r8
	mov rdi, qword ptr [r14 + 40]
	add r13, r15
	mov edx, ebx
	mov rsi, r13
	call qword ptr [r14 + 16]
	mov rcx, qword ptr [r14 + 200]
	mov edi, 0
	mov dword ptr [rbp - 56], 0
	mov qword ptr [r14 + 192], rcx
	mov ecx, r12d
	mov qword ptr [rbp - 96], rcx
	cmp eax, ebx
	je .L51a30
	jmp .L53a4b
.L5212b:
	mov eax, dword ptr [r14 + 8]
	mov rdx, qword ptr [rbp - 120]
	test al, 1
	je .L53a4b
	lea ecx, [rax + rax]
	cmp ecx, edx
	jne .L53a4b
	cmp dword ptr [rbp - 88], 2
	je .L524e8
	mov r15, qword ptr [rbp - 72]
	cmp dword ptr [r15 + 32], 16
	jne .L522b2
	mov cl, 1
	mov qword ptr [rbp - 168], rcx
	test eax, eax
	jle .L522fb
	xor ebx, ebx
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L52180:
	mov rdi, r14
	call stbi__get16be
	mov word ptr [rbp + 2*rbx - 222], ax
	cmp rbx, 1
	ja .L522fb
	movsxd rax, dword ptr [r14 + 8]
	inc rbx
	cmp rbx, rax
	jl .L52180
	jmp .L522fb
.L521ab:
	mov ebx, r15d
	cmp rcx, rbx
	jl .L53a49
	mov rdi, rax
	mov rdx, rbx
	call r8
	add qword ptr [r14 + 192], rbx
.L521c7:
	mov eax, r12d
	mov dword ptr [rbp - 56], 0
	mov qword ptr [rbp - 96], rax
	jmp .L51a30
.L521da:
	mov dword ptr [rbp - 56], 0
.L521e1:
	mov rax, qword ptr [r14 + 200]
	mov qword ptr [r14 + 192], rax
	jmp .L51a30
.L521f4:
	mov dword ptr [r14 + 48], 0
	mov byte ptr [r14 + 56], 0
	xor eax, eax
	mov rcx, r13
.L52206:
	mov rdx, r13
	xor edi, edi
	mov qword ptr [r14 + 200], rcx
	mov qword ptr [r14 + 192], r13
.L52219:
	movzx eax, al
	mov dword ptr [r15 + 32], eax
	cmp al, 16
	ja .L53a4b
	mov esi, 65814
	bt esi, eax
	jae .L53a4b
	cmp rdx, rcx
	jae .L52257
	lea rax, [rdx + 1]
	mov qword ptr [r14 + 192], rax
	movzx ebx, byte ptr [rdx]
	cmp bl, 6
	jbe .L5235d
	jmp .L53a4b
.L52257:
	cmp dword ptr [r14 + 48], 0
	je .L52299
	mov rdi, qword ptr [r14 + 40]
	mov edx, dword ptr [r14 + 52]
	mov rsi, r12
	call qword ptr [r14 + 16]
	mov ecx, dword ptr [r14 + 192]
	sub ecx, dword ptr [r14 + 208]
	add dword ptr [r14 + 184], ecx
	test eax, eax
	je .L52332
	movzx ebx, byte ptr [r12]
	cdqe
	add rax, r12
	jmp .L52344
.L52299:
	xor ecx, ecx
	xor ebx, ebx
	mov qword ptr [rbp - 144], rcx
	cmp eax, 7
	jle .L523a5
	jmp .L523b5
.L522b2:
	mov cl, 1
	mov qword ptr [rbp - 168], rcx
	test eax, eax
	jle .L522fb
	xor ebx, ebx
	lea r12, [rip + data_dcd32]
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L522d0:
	mov rdi, r14
	call stbi__get16be
	mov ecx, eax
	movsxd rax, dword ptr [r15 + 32]
	movzx eax, byte ptr [rax + r12]
	mul cl
	mov byte ptr [rbp + rbx - 128], al
	cmp rbx, 1
	ja .L522fb
	movsxd rax, dword ptr [r14 + 8]
	inc rbx
	cmp rbx, rax
	jl .L522d0
.L522fb:
	mov dword ptr [rbp - 56], 0
	mov dword ptr [rbp - 44], 0
	jmp .L51a30
.L5230e:
	mov rax, qword ptr [r14 + 192]
.L52315:
	mov ecx, edi
	jmp .L52323
.L52319:
	mov rax, qword ptr [r14 + 192]
.L52320:
	mov ecx, r8d
.L52323:
	add rcx, rax
	mov qword ptr [r14 + 192], rcx
	jmp .L51a30
.L52332:
	mov dword ptr [r14 + 48], 0
	mov byte ptr [r14 + 56], 0
	xor ebx, ebx
	mov rax, r13
.L52344:
	xor edi, edi
	mov qword ptr [r14 + 200], rax
	mov qword ptr [r14 + 192], r13
	cmp bl, 6
	ja .L53a4b
.L5235d:
	cmp bl, 3
	jne .L52389
	mov eax, dword ptr [r15 + 32]
	cmp eax, 16
	je .L53a4b
	mov ecx, 3
	mov bl, 3
	mov qword ptr [rbp - 144], rcx
	mov cl, 3
	mov dword ptr [rbp - 44], ecx
	cmp eax, 7
	jle .L523a5
	jmp .L523b5
.L52389:
	test bl, 1
	jne .L53a4b
	movzx eax, bl
	mov qword ptr [rbp - 144], rax
	mov eax, dword ptr [r15 + 32]
	cmp eax, 7
	jg .L523b5
.L523a5:
	cmp bl, 3
	je .L523b5
	movzx eax, bl
	test eax, eax
	jne .L53a49
.L523b5:
	mov rdi, r14
	call stbi__get8
	test al, al
	jne .L53a49
	mov rdi, r14
	call stbi__get8
	test al, al
	jne .L53a49
	mov rdi, r14
	call stbi__get8
	cmp al, 1
	ja .L53a49
	mov esi, dword ptr [r14]
	mov edi, 0
	test esi, esi
	je .L53a4b
	mov ecx, dword ptr [r14 + 4]
	test ecx, ecx
	je .L53a4b
	cmp byte ptr [rbp - 44], 0
	movzx eax, al
	mov qword ptr [rbp - 176], rax
	je .L5244f
	mov eax, 1073741824
	xor edx, edx
	mov dword ptr [r14 + 8], 1
	xor edi, edi
	div esi
	shr eax, 2
	cmp eax, ecx
	jb .L53a4b
	mov edx, 1024
	lea rdi, [rbp - 1280]
	xor esi, esi
	mov dword ptr [rbp - 56], 0
	call qword ptr [rip + memset_ptr]
	jmp .L51a30
.L5244f:
	mov rax, qword ptr [rbp - 144]
	and eax, 2
	xor edx, edx
	cmp bl, 4
	mov dword ptr [rbp - 56], 0
	setae dl
	lea edi, [rdx + rax + 1]
	mov eax, 1073741824
	xor edx, edx
	mov dword ptr [r14 + 8], edi
	div esi
	xor edx, edx
	div edi
	mov edi, 0
	mov dword ptr [rbp - 44], 0
	cmp eax, ecx
	jae .L51a30
	jmp .L53a4b
.L52496:
	xor edi, edi
	test ecx, ecx
	jne .L53a4b
	cmp dword ptr [rbp - 88], 0
	je .L524f8
	mov edi, 1
	jmp .L53a4b
.L524b0:
	mov edi, 1
	test al, al
	je .L53a4b
	movzx eax, al
	mov dword ptr [r14 + 8], eax
	jmp .L53a4b
.L524c9:
	mov dword ptr [r14 + 8], 4
	mov edi, 1
	jmp .L53a4b
.L524db:
	mov dword ptr [r15 + 32], 0
	jmp .L53a4b
.L524e8:
	inc eax
	mov edi, 1
	mov dword ptr [r14 + 8], eax
	jmp .L53a4b
.L524f8:
	mov rax, qword ptr [rbp - 112]
	mov r12, qword ptr [rax]
	test r12, r12
	je .L53a4b
	mov rcx, qword ptr [rbp - 72]
	mov edx, dword ptr [r14 + 8]
	mov eax, dword ptr [rcx + 32]
	imul eax, dword ptr [r14]
	mov r15d, dword ptr [rcx + 36]
	mov ecx, dword ptr [r14 + 4]
	imul edx, ecx
	add eax, 7
	shr eax, 3
	imul edx, eax
	add edx, ecx
	movsxd rbx, edx
	mov rdi, rbx
	call qword ptr [rip + malloc_ptr]
	test rax, rax
	je .L53557
	mov rcx, qword ptr [rbp - 96]
	mov r10, rax
	mov qword ptr [rbp - 5384], r12
	add rbx, r10
	movsxd rax, ecx
	add rax, r12
	mov qword ptr [rbp - 5376], rax
	mov qword ptr [rbp - 5344], r10
	mov qword ptr [rbp - 5352], r10
	mov qword ptr [rbp - 5336], rbx
	mov dword ptr [rbp - 5328], 1
	test r15d, r15d
	je .L5348d
.L52588:
	lea rax, [rip + aZlibCorrupt]
	mov qword ptr [rbp - 5368], 0
	mov dword ptr [rbp - 5360], 0
	lea rbx, [rbp - 5324]
	xor r9d, r9d
	lea r15, [rbp - 5384]
	xor r12d, r12d
	mov qword ptr [rbp - 88], rax
	test r12d, r12d
	jg .L52630
.L525c1:
	mov rcx, qword ptr [rbp - 5384]
	mov rax, qword ptr [rbp - 5376]
	jmp .L52608
.L525d1:
	lea rsi, [rcx + 1]
	mov qword ptr [rbp - 5384], rsi
	movzx edx, byte ptr [rcx]
	mov rcx, rsi
.L525e2:
	movzx edx, dl
	lea esi, [r12 + 8]
	shlx edx, edx, r12d
	or r9d, edx
	mov dword ptr [rbp - 5360], r9d
	mov dword ptr [rbp - 5368], esi
	cmp r12d, 17
	mov r12d, esi
	jge .L52623
.L52608:
	shrx edx, r9d, r12d
	test edx, edx
	jne .L5261a
	cmp rcx, rax
	jb .L525d1
	xor edx, edx
	jmp .L525e2
.L5261a:
	mov qword ptr [rbp - 5384], rax
	jmp .L52630
.L52623:
	mov eax, r9d
	mov qword ptr [rbp - 112], r9
	dec esi
	shr eax
	jmp .L526af
.L52630:
	mov eax, r9d
	lea esi, [r12 - 1]
	mov qword ptr [rbp - 112], r9
	shr eax
	mov dword ptr [rbp - 5360], eax
	mov dword ptr [rbp - 5368], esi
	cmp r12d, 2
	jg .L526af
	mov rdx, qword ptr [rbp - 5384]
	mov rcx, qword ptr [rbp - 5376]
	jmp .L52692
.L52660:
	lea r8, [rdx + 1]
	mov qword ptr [rbp - 5384], r8
	movzx edi, byte ptr [rdx]
	mov rdx, r8
.L52671:
	movzx edi, dil
	shlx edi, edi, esi
	or eax, edi
	lea edi, [rsi + 8]
	mov dword ptr [rbp - 5360], eax
	mov dword ptr [rbp - 5368], edi
	cmp esi, 17
	mov esi, edi
	jge .L526ad
.L52692:
	shrx edi, eax, esi
	test edi, edi
	jne .L526a4
	cmp rdx, rcx
	jb .L52660
	xor edi, edi
	jmp .L52671
.L526a4:
	mov qword ptr [rbp - 5384], rcx
	jmp .L526af
.L526ad:
	mov esi, edi
.L526af:
	mov r9d, eax
	lea edx, [rsi - 2]
	shr r9d, 2
	and eax, 3
	mov dword ptr [rbp - 5360], r9d
	mov dword ptr [rbp - 5368], edx
	je .L52793
	cmp eax, 1
	je .L5274b
	cmp eax, 3
	je .L5354a
	mov rcx, qword ptr [rbp - 5384]
	mov rax, qword ptr [rbp - 5376]
	cmp esi, 6
	jg .L52c2c
	lea r11, [rip + data_dce80]
	jmp .L52735
.L526fd:
	lea rdi, [rcx + 1]
	mov qword ptr [rbp - 5384], rdi
	movzx esi, byte ptr [rcx]
	mov rcx, rdi
.L5270e:
	movzx esi, sil
	shlx esi, esi, edx
	or r9d, esi
	lea esi, [rdx + 8]
	mov dword ptr [rbp - 5360], r9d
	mov dword ptr [rbp - 5368], esi
	cmp edx, 17
	mov edx, esi
	jge .L52c43
.L52735:
	shrx esi, r9d, edx
	test esi, esi
	jne .L52c37
	cmp rcx, rax
	jb .L526fd
	xor esi, esi
	jmp .L5270e
.L5274b:
	mov rdi, rbx
	lea rsi, [rip + data_dcd40]
	mov edx, 288
	call stbi__zbuild_huffman
	test eax, eax
	je .L5354a
	lea rdi, [rbp - 3304]
	lea rsi, [rip + data_dce60]
	mov edx, 32
	call stbi__zbuild_huffman
	test eax, eax
	je .L5354a
.L52787:
	mov r10, qword ptr [rbp - 5352]
	jmp .L52849
.L52793:
	mov eax, edx
	and eax, 7
	je .L5328b
	cmp edx, eax
	jge .L53273
	mov rsi, qword ptr [rbp - 5384]
	mov rcx, qword ptr [rbp - 5376]
	jmp .L527ee
.L527b6:
	lea r8, [rsi + 1]
	mov qword ptr [rbp - 5384], r8
	movzx edi, byte ptr [rsi]
	mov rsi, r8
.L527c7:
	movzx edi, dil
	shlx edi, edi, edx
	or r9d, edi
	lea edi, [rdx + 8]
	mov dword ptr [rbp - 5360], r9d
	mov dword ptr [rbp - 5368], edi
	cmp edx, 17
	mov edx, edi
	jge .L53275
.L527ee:
	shrx edi, r9d, edx
	test edi, edi
	jne .L5326c
	cmp rsi, rcx
	jb .L527b6
	xor edi, edi
	jmp .L527c7
.L52804:
	mov ebx, eax
	mov r12, r10
	mov rsi, rbx
	call qword ptr [rip + realloc_ptr]
	test rax, rax
	je .L534a9
	mov r10, r12
	add rbx, rax
	mov qword ptr [rbp - 5344], rax
	mov r10d, r10d
	add r10, rax
	mov qword ptr [rbp - 5352], r10
	mov qword ptr [rbp - 5336], rbx
	lea rbx, [rbp - 5324]
.L52843:
	mov byte ptr [r10], r13b
	inc r10
.L52849:
	mov rdi, r15
	mov rsi, rbx
	mov qword ptr [rbp - 64], r10
	vzeroupper
	call stbi__zhuffman_decode
	mov r13d, eax
	cmp eax, 255
	jg .L528c4
	test r13d, r13d
	js .L53514
	mov rax, qword ptr [rbp - 5336]
	mov r10, qword ptr [rbp - 64]
	cmp r10, rax
	jb .L52843
	cmp dword ptr [rbp - 5328], 0
	je .L5356a
	mov rdi, qword ptr [rbp - 5344]
	sub r10, rdi
	cmp r10d, -1
	je .L534a9
	sub eax, edi
	cmp eax, 1
	adc eax, 0
	cmp eax, r10d
	ja .L52804
.L528b0:
	test eax, eax
	js .L534a9
	add eax, eax
	cmp eax, r10d
	jbe .L528b0
	jmp .L52804
.L528c4:
	cmp r13d, 256
	je .L5343a
	cmp r13d, 285
	ja .L53514
	add r13d, 4294967039
	lea rax, [rip + data_dcea0]
	mov r10d, dword ptr [rax + 4*r13]
	lea rax, [r13 - 28]
	cmp rax, -20
	jb .L5299b
	lea rax, [rip + data_dcf20]
	mov edx, dword ptr [rbp - 5368]
	mov ecx, dword ptr [rbp - 5360]
	mov eax, dword ptr [rax + 4*r13]
	cmp edx, eax
	jge .L5297b
	mov rdi, qword ptr [rbp - 5384]
	mov rsi, qword ptr [rbp - 5376]
	jmp .L52960
.L52929:
	lea r9, [rdi + 1]
	mov qword ptr [rbp - 5384], r9
	movzx r8d, byte ptr [rdi]
	mov rdi, r9
.L5293b:
	movzx r8d, r8b
	shlx r8d, r8d, edx
	or ecx, r8d
	lea r8d, [rdx + 8]
	mov dword ptr [rbp - 5360], ecx
	mov dword ptr [rbp - 5368], r8d
	cmp edx, 17
	mov edx, r8d
	jge .L5297e
.L52960:
	shrx r8d, ecx, edx
	test r8d, r8d
	jne .L52974
	cmp rdi, rsi
	jb .L52929
	xor r8d, r8d
	jmp .L5293b
.L52974:
	mov qword ptr [rbp - 5384], rsi
.L5297b:
	mov r8d, edx
.L5297e:
	bzhi edx, ecx, eax
	shrx ecx, ecx, eax
	sub r8d, eax
	add r10d, edx
	mov dword ptr [rbp - 5360], ecx
	mov dword ptr [rbp - 5368], r8d
.L5299b:
	mov rdi, r15
	lea rsi, [rbp - 3304]
	mov qword ptr [rbp - 80], r10
	call stbi__zhuffman_decode
	cmp eax, 29
	ja .L53514
	mov ecx, eax
	lea rdx, [rip + data_dcfa0]
	mov r10, qword ptr [rbp - 64]
	mov r13d, dword ptr [rdx + 4*rcx]
	cmp eax, 4
	jae .L529d6
	mov r11, qword ptr [rbp - 80]
	jmp .L52a76
.L529d6:
	lea rax, [rip + data_dd020]
	mov edx, dword ptr [rbp - 5368]
	mov r11, qword ptr [rbp - 80]
	mov eax, dword ptr [rax + 4*rcx]
	mov ecx, dword ptr [rbp - 5360]
	cmp edx, eax
	jge .L52a56
	mov rdi, qword ptr [rbp - 5384]
	mov rsi, qword ptr [rbp - 5376]
	jmp .L52a3b
.L52a04:
	lea r9, [rdi + 1]
	mov qword ptr [rbp - 5384], r9
	movzx r8d, byte ptr [rdi]
	mov rdi, r9
.L52a16:
	movzx r8d, r8b
	shlx r8d, r8d, edx
	or ecx, r8d
	lea r8d, [rdx + 8]
	mov dword ptr [rbp - 5360], ecx
	mov dword ptr [rbp - 5368], r8d
	cmp edx, 17
	mov edx, r8d
	jge .L52a59
.L52a3b:
	shrx r8d, ecx, edx
	test r8d, r8d
	jne .L52a4f
	cmp rdi, rsi
	jb .L52a04
	xor r8d, r8d
	jmp .L52a16
.L52a4f:
	mov qword ptr [rbp - 5384], rsi
.L52a56:
	mov r8d, edx
.L52a59:
	bzhi edx, ecx, eax
	shrx ecx, ecx, eax
	sub r8d, eax
	add r13d, edx
	mov dword ptr [rbp - 5360], ecx
	mov dword ptr [rbp - 5368], r8d
.L52a76:
	mov rdi, qword ptr [rbp - 5344]
	mov r15, r10
	movsxd r12, r13d
	sub r15, rdi
	cmp r15, r12
	jl .L5357a
	mov rax, qword ptr [rbp - 5336]
	movsxd rcx, r11d
	mov rdx, rax
	sub rdx, r10
	cmp rdx, rcx
	jge .L52b14
	cmp dword ptr [rbp - 5328], 0
	je .L5356a
	mov ecx, r15d
	add ecx, r11d
	jb .L534a9
	sub eax, edi
	cmp eax, 1
	adc eax, 0
	cmp ecx, eax
	jbe .L52ad7
.L52ac9:
	test eax, eax
	js .L534a9
	add eax, eax
	cmp ecx, eax
	ja .L52ac9
.L52ad7:
	mov ebx, eax
	mov rsi, rbx
	call qword ptr [rip + realloc_ptr]
	test rax, rax
	je .L534a9
	mov r11, qword ptr [rbp - 80]
	mov r10d, r15d
	add rbx, rax
	mov qword ptr [rbp - 5344], rax
	add r10, rax
	mov qword ptr [rbp - 5352], r10
	mov qword ptr [rbp - 5336], rbx
	lea rbx, [rbp - 5324]
.L52b14:
	mov rax, r10
	sub rax, r12
	cmp r13d, 1
	jne .L52b55
	lea r15, [rbp - 5384]
	test r11d, r11d
	je .L52849
	movzx esi, byte ptr [rax]
	mov edx, r11d
	mov rdi, r10
	mov r12, r10
	mov r13, r11
	call qword ptr [rip + memset_ptr]
	dec r13d
	mov r10, r12
	lea r10, [r12 + r13 + 1]
	jmp .L52849
.L52b55:
	lea r15, [rbp - 5384]
	test r11d, r11d
	je .L52849
	cmp r11d, 128
	jb .L52bff
	cmp r13d, 128
	jb .L52bff
	mov r11, qword ptr [rbp - 80]
	neg r12
	xor r8d, r8d
	lea rdi, [r10 + r12 + 96]
	mov edx, r11d
	mov esi, edx
	and esi, -128
	lea rcx, [r10 + rsi]
	add rax, rsi
	sub r11d, esi
	add r10, 96
.L52ba4:
	vmovdqu ymm0, ymmword ptr [rdi + r8 - 96]
	vmovdqu ymm1, ymmword ptr [rdi + r8 - 64]
	vmovdqu ymm2, ymmword ptr [rdi + r8 - 32]
	vmovdqu ymm3, ymmword ptr [rdi + r8]
	vmovdqu ymmword ptr [r10 + r8 - 96], ymm0
	vmovdqu ymmword ptr [r10 + r8 - 64], ymm1
	vmovdqu ymmword ptr [r10 + r8 - 32], ymm2
	vmovdqu ymmword ptr [r10 + r8], ymm3
	sub r8, -128
	cmp rsi, r8
	jne .L52ba4
	mov r10, rcx
	lea rbx, [rbp - 5324]
	lea r15, [rbp - 5384]
	cmp rsi, rdx
	je .L52849
	jmp .L52c0d
.L52bff:
	mov r11, qword ptr [rbp - 80]
	mov rcx, r10
	lea rbx, [rbp - 5324]
.L52c0d:
	mov edx, r11d
	xor esi, esi
.L52c12:
	movzx edi, byte ptr [rax + rsi]
	mov byte ptr [rcx + rsi], dil
	inc rsi
	cmp edx, esi
	jne .L52c12
	add rcx, rsi
	mov r10, rcx
	jmp .L52849
.L52c2c:
	mov esi, edx
	lea r11, [rip + data_dce80]
	jmp .L52c43
.L52c37:
	mov qword ptr [rbp - 5384], rax
	mov rcx, rax
	mov esi, edx
.L52c43:
	mov ebx, r9d
	lea edx, [rsi - 5]
	shr ebx, 5
	mov dword ptr [rbp - 5360], ebx
	mov dword ptr [rbp - 5368], edx
	cmp esi, 9
	jle .L52c91
	jmp .L52cad
.L52c5f:
	lea rdi, [rcx + 1]
	mov qword ptr [rbp - 5384], rdi
	movzx esi, byte ptr [rcx]
	mov rcx, rdi
.L52c70:
	movzx esi, sil
	lea edi, [rdx + 8]
	shlx esi, esi, edx
	or ebx, esi
	mov dword ptr [rbp - 5360], ebx
	mov dword ptr [rbp - 5368], edi
	cmp edx, 17
	mov edx, edi
	jge .L52caf
.L52c91:
	shrx esi, ebx, edx
	test esi, esi
	jne .L52ca3
	cmp rcx, rax
	jb .L52c5f
	xor esi, esi
	jmp .L52c70
.L52ca3:
	mov qword ptr [rbp - 5384], rax
	mov rcx, rax
.L52cad:
	mov edi, edx
.L52caf:
	mov edx, ebx
	lea esi, [rdi - 5]
	shr edx, 5
	mov dword ptr [rbp - 5360], edx
	mov dword ptr [rbp - 5368], esi
	cmp edi, 8
	jle .L52cfc
	jmp .L52d18
.L52cca:
	lea r8, [rcx + 1]
	mov qword ptr [rbp - 5384], r8
	movzx edi, byte ptr [rcx]
	mov rcx, r8
.L52cdb:
	movzx edi, dil
	shlx edi, edi, esi
	or edx, edi
	lea edi, [rsi + 8]
	mov dword ptr [rbp - 5360], edx
	mov dword ptr [rbp - 5368], edi
	cmp esi, 17
	mov esi, edi
	jge .L52d1a
.L52cfc:
	shrx edi, edx, esi
	test edi, edi
	jne .L52d0e
	cmp rcx, rax
	jb .L52cca
	xor edi, edi
	jmp .L52cdb
.L52d0e:
	mov qword ptr [rbp - 5384], rax
	mov rcx, rax
.L52d18:
	mov edi, esi
.L52d1a:
	mov esi, edx
	and r9d, 31
	and ebx, 31
	shr edx, 4
	vpxor xmm0, xmm0, xmm0
	add edi, -4
	xor r8d, r8d
	and esi, 15
	add r9d, 257
	inc ebx
	mov dword ptr [rbp - 5360], edx
	vmovdqa xmmword ptr [rbp - 256], xmm0
	mov dword ptr [rbp - 5368], edi
	mov dword ptr [rbp - 241], 0
	add esi, 4
	mov qword ptr [rbp - 104], r9
	jmp .L52da6
.L52d63:
	mov qword ptr [rbp - 5384], rax
	mov rcx, rax
.L52d6d:
	mov r10d, edi
.L52d70:
	movzx edi, byte ptr [r8 + r11]
	mov r9d, edx
	and dl, 7
	add r10d, -3
	inc r8
	shr r9d, 3
	mov dword ptr [rbp - 5360], r9d
	mov dword ptr [rbp - 5368], r10d
	mov byte ptr [rbp + rdi - 256], dl
	mov edi, r10d
	mov edx, r9d
	cmp r8, rsi
	je .L52dff
.L52da6:
	cmp edi, 2
	jg .L52d6d
	mov r9, rcx
	jmp .L52de7
.L52db0:
	lea rcx, [r9 + 1]
	mov qword ptr [rbp - 5384], rcx
	movzx r10d, byte ptr [r9]
	mov r9, rcx
.L52dc2:
	movzx r10d, r10b
	shlx r10d, r10d, edi
	or edx, r10d
	lea r10d, [rdi + 8]
	mov dword ptr [rbp - 5360], edx
	mov dword ptr [rbp - 5368], r10d
	cmp edi, 17
	mov edi, r10d
	jge .L52d70
.L52de7:
	shrx r10d, edx, edi
	test r10d, r10d
	jne .L52d63
	cmp r9, rax
	jb .L52db0
	xor r10d, r10d
	jmp .L52dc2
.L52dff:
	lea rdi, [rbp - 7860]
	lea rsi, [rbp - 256]
	mov edx, 19
	mov qword ptr [rbp - 96], rbx
	call stbi__zbuild_huffman
	test eax, eax
	je .L5354a
	mov rax, qword ptr [rbp - 96]
	mov rcx, qword ptr [rbp - 104]
	mov r15d, dword ptr [rbp - 5368]
	mov rbx, qword ptr [rbp - 5384]
	mov r13, qword ptr [rbp - 5376]
	xor r11d, r11d
	lea r9d, [rax + rcx]
	mov eax, dword ptr [rbp - 5364]
	mov dword ptr [rbp - 56], eax
	mov eax, dword ptr [rbp - 5360]
	jmp .L52e6b
.L52e58:
	inc r11d
	mov byte ptr [rbp + rcx - 5840], dl
	cmp r11d, r9d
	jge .L53211
.L52e6b:
	cmp r15d, 15
	jg .L52ef5
	cmp rbx, r13
	jae .L52ec5
	mov rcx, rbx
	jmp .L52eb3
.L52e7f:
	lea rbx, [rcx + 1]
	mov qword ptr [rbp - 5384], rbx
	movzx edx, byte ptr [rcx]
	mov rcx, rbx
.L52e90:
	movzx edx, dl
	shlx edx, edx, r15d
	or eax, edx
	lea edx, [r15 + 8]
	mov dword ptr [rbp - 5360], eax
	mov dword ptr [rbp - 5368], edx
	cmp r15d, 17
	mov r15d, edx
	jge .L52ef2
.L52eb3:
	shrx edx, eax, r15d
	test edx, edx
	jne .L52ee6
	cmp rcx, r13
	jb .L52e7f
	xor edx, edx
	jmp .L52e90
.L52ec5:
	cmp dword ptr [rbp - 56], 0
	jne .L5354a
	mov dword ptr [rbp - 5364], 1
	add r15d, 16
	mov dword ptr [rbp - 56], 1
	jmp .L52ef5
.L52ee6:
	mov qword ptr [rbp - 5384], r13
	mov rbx, r13
	jmp .L52ef5
.L52ef2:
	mov r15d, edx
.L52ef5:
	mov ecx, eax
	and ecx, 511
	movzx edx, word ptr [rbp + 2*rcx - 7860]
	test edx, edx
	je .L52f21
	mov ecx, edx
	and edx, 511
	shr ecx, 9
	shrx eax, eax, ecx
	sub r15d, ecx
	jmp .L52fdb
.L52f21:
	mov ecx, eax
	rol cx, 8
	mov edx, ecx
	shr ecx, 4
	and edx, 3855
	and ecx, 3855
	shl edx, 4
	or ecx, edx
	mov edx, ecx
	shr ecx, 2
	and edx, 13107
	and ecx, 13107
	lea ecx, [rcx + 4*rdx]
	mov edx, ecx
	shr ecx
	and edx, 21845
	and ecx, 21845
	lea esi, [rcx + 2*rdx]
	xor ecx, ecx
.L52f66:
	mov rdx, rcx
	inc rcx
	cmp dword ptr [rbp + 4*rdx - 6764], esi
	jle .L52f66
	lea rdx, [rcx + 9]
	cmp edx, 15
	ja .L5354a
	mov dil, 7
	sub dil, cl
	shrx edi, esi, edi
	movzx esi, word ptr [rbp + 2*rcx - 6818]
	sub rdi, rsi
	movzx esi, word ptr [rbp + 2*rcx - 6718]
	add rsi, rdi
	cmp esi, 287
	jg .L5354a
	movzx edi, byte ptr [rbp + rsi - 6704]
	mov r8d, ecx
	sub r8d, edi
	cmp r8d, -9
	jne .L5354a
	shrx eax, eax, edx
	movzx edx, word ptr [rbp + 2*rsi - 6416]
	sub r15d, ecx
	add r15d, -9
.L52fdb:
	mov dword ptr [rbp - 5360], eax
	mov dword ptr [rbp - 5368], r15d
	cmp edx, 18
	ja .L5354a
	movsxd rcx, r11d
	cmp edx, 15
	jbe .L52e58
	cmp edx, 17
	je .L53069
	cmp edx, 16
	jne .L530c7
	cmp r15d, 1
	jg .L5312b
	mov rdx, rbx
	jmp .L53053
.L5301a:
	lea rbx, [rdx + 1]
	mov qword ptr [rbp - 5384], rbx
	movzx esi, byte ptr [rdx]
	mov rdx, rbx
.L5302b:
	movzx esi, sil
	shlx esi, esi, r15d
	or eax, esi
	lea esi, [r15 + 8]
	mov dword ptr [rbp - 5360], eax
	mov dword ptr [rbp - 5368], esi
	cmp r15d, 17
	mov r15d, esi
	jge .L5312e
.L53053:
	shrx esi, eax, r15d
	test esi, esi
	jne .L53121
	cmp rdx, r13
	jb .L5301a
	xor esi, esi
	jmp .L5302b
.L53069:
	cmp r15d, 2
	jg .L53174
	mov rdx, rbx
	jmp .L530b1
.L53078:
	lea rbx, [rdx + 1]
	mov qword ptr [rbp - 5384], rbx
	movzx esi, byte ptr [rdx]
	mov rdx, rbx
.L53089:
	movzx esi, sil
	lea edi, [r15 + 8]
	shlx esi, esi, r15d
	or eax, esi
	mov dword ptr [rbp - 5360], eax
	mov dword ptr [rbp - 5368], edi
	cmp r15d, 17
	mov r15d, edi
	jge .L53177
.L530b1:
	shrx esi, eax, r15d
	test esi, esi
	jne .L5316a
	cmp rdx, r13
	jb .L53078
	xor esi, esi
	jmp .L53089
.L530c7:
	cmp r15d, 6
	jg .L531a0
	mov rdx, rbx
	jmp .L5310f
.L530d6:
	lea rbx, [rdx + 1]
	mov qword ptr [rbp - 5384], rbx
	movzx esi, byte ptr [rdx]
	mov rdx, rbx
.L530e7:
	movzx esi, sil
	lea edi, [r15 + 8]
	shlx esi, esi, r15d
	or eax, esi
	mov dword ptr [rbp - 5360], eax
	mov dword ptr [rbp - 5368], edi
	cmp r15d, 17
	mov r15d, edi
	jge .L531a3
.L5310f:
	shrx esi, eax, r15d
	test esi, esi
	jne .L53196
	cmp rdx, r13
	jb .L530d6
	xor esi, esi
	jmp .L530e7
.L53121:
	mov qword ptr [rbp - 5384], r13
	mov rbx, r13
.L5312b:
	mov esi, r15d
.L5312e:
	mov r15d, esi
	mov edx, eax
	shr edx, 2
	add r15d, -2
	mov dword ptr [rbp - 5360], edx
	mov dword ptr [rbp - 64], edx
	mov dword ptr [rbp - 5368], r15d
	test r11d, r11d
	je .L5354a
	lea rdx, [rbp - 5840]
	and eax, 3
	movzx esi, byte ptr [rcx + rdx - 1]
	add eax, 3
	mov r12d, eax
	jmp .L531c8
.L5316a:
	mov qword ptr [rbp - 5384], r13
	mov rbx, r13
.L53174:
	mov edi, r15d
.L53177:
	mov r12d, eax
	shr eax, 3
	add edi, -3
	and r12d, 7
	mov dword ptr [rbp - 5360], eax
	mov dword ptr [rbp - 5368], edi
	add r12d, 3
	jmp .L531c0
.L53196:
	mov qword ptr [rbp - 5384], r13
	mov rbx, r13
.L531a0:
	mov edi, r15d
.L531a3:
	mov r12d, eax
	shr eax, 7
	add edi, -7
	and r12d, 127
	mov dword ptr [rbp - 5360], eax
	mov dword ptr [rbp - 5368], edi
	add r12d, 11
.L531c0:
	xor esi, esi
	mov r15d, edi
	mov dword ptr [rbp - 64], eax
.L531c8:
	mov eax, r9d
	sub eax, r11d
	cmp eax, r12d
	jl .L5354a
	lea rdi, [rbp + rcx - 5840]
	mov edx, r12d
	movzx esi, sil
	mov qword ptr [rbp - 120], rbx
	mov ebx, r9d
	mov dword ptr [rbp - 80], r11d
	call qword ptr [rip + memset_ptr]
	mov r11d, dword ptr [rbp - 80]
	mov r9d, ebx
	mov rbx, qword ptr [rbp - 120]
	mov eax, dword ptr [rbp - 64]
	add r11d, r12d
	cmp r11d, r9d
	jl .L52e6b
.L53211:
	jne .L5354a
	lea rdi, [rbp - 5324]
	lea rsi, [rbp - 5840]
	mov rdx, qword ptr [rbp - 104]
	call stbi__zbuild_huffman
	test eax, eax
	je .L5354a
	mov eax, dword ptr [rbp - 104]
	lea rdi, [rbp - 3304]
	mov rdx, qword ptr [rbp - 96]
	lea rsi, [rbp + rax - 5840]
	call stbi__zbuild_huffman
	lea rbx, [rbp - 5324]
	lea r15, [rbp - 5384]
	test eax, eax
	jne .L52787
	jmp .L5354a
.L5326c:
	mov qword ptr [rbp - 5384], rcx
.L53273:
	mov edi, edx
.L53275:
	sub edi, eax
	shrx r9d, r9d, eax
	mov edx, edi
	mov dword ptr [rbp - 5360], r9d
	mov dword ptr [rbp - 5368], edi
.L5328b:
	test edx, edx
	jle .L533f0
	lea ecx, [rdx - 1]
	xor esi, esi
	mov eax, ecx
	shr eax, 3
	inc eax
.L5329f:
	mov byte ptr [rbp + rsi - 7860], r9b
	inc rsi
	shr r9d, 8
	cmp rax, rsi
	jne .L5329f
	and ecx, -8
	mov esi, edx
	mov dword ptr [rbp - 5360], r9d
	sub esi, ecx
	lea r12d, [rsi - 8]
	mov dword ptr [rbp - 5368], r12d
	cmp esi, 8
	jne .L5352f
	cmp edx, 24
	jbe .L533fb
.L532de:
	movzx eax, word ptr [rbp - 7860]
	movzx ecx, word ptr [rbp - 7858]
	xor ecx, eax
	cmp ecx, 65535
	jne .L5352f
	mov rsi, qword ptr [rbp - 5384]
	mov r13d, eax
	lea r15, [rsi + r13]
	cmp r15, qword ptr [rbp - 5376]
	ja .L5358a
	mov rcx, qword ptr [rbp - 5336]
	lea rdx, [r10 + r13]
	cmp rdx, rcx
	jbe .L533a0
	cmp dword ptr [rbp - 5328], 0
	mov qword ptr [rbp - 80], rsi
	mov qword ptr [rbp - 64], r15
	je .L536cd
	mov rdi, qword ptr [rbp - 5344]
	sub r10, rdi
	add eax, r10d
	jb .L53524
	sub ecx, edi
	mov r15, r10
	cmp ecx, 1
	adc ecx, 0
	cmp eax, ecx
	jbe .L5336a
.L5335c:
	test ecx, ecx
	js .L53524
	add ecx, ecx
	cmp eax, ecx
	ja .L5335c
.L5336a:
	mov ebx, ecx
	mov rsi, rbx
	call qword ptr [rip + realloc_ptr]
	test rax, rax
	je .L53524
	mov r10, r15
	mov r15, qword ptr [rbp - 64]
	mov rsi, qword ptr [rbp - 80]
	add rbx, rax
	mov qword ptr [rbp - 5344], rax
	mov r10d, r10d
	mov qword ptr [rbp - 5336], rbx
	add r10, rax
.L533a0:
	mov rdi, r10
	mov rdx, r13
	mov rbx, r10
	call qword ptr [rip + memcpy_ptr]
	mov r10, rbx
	mov qword ptr [rbp - 5384], r15
	lea rbx, [rbp - 5324]
	lea r15, [rbp - 5384]
	add r10, r13
	mov qword ptr [rbp - 5352], r10
.L533d1:
	test byte ptr [rbp - 112], 1
	jne .L53593
	mov r9d, dword ptr [rbp - 5360]
	test r12d, r12d
	jg .L52630
	jmp .L525c1
.L533f0:
	js .L5352f
	xor r12d, r12d
	xor eax, eax
.L533fb:
	mov rdx, qword ptr [rbp - 5384]
	mov rcx, qword ptr [rbp - 5376]
	jmp .L53431
.L5340b:
	lea rdi, [rdx + 1]
	mov qword ptr [rbp - 5384], rdi
	movzx esi, byte ptr [rdx]
	mov rdx, rdi
.L5341c:
	mov byte ptr [rbp + rax - 7860], sil
	inc rax
	cmp rax, 4
	je .L532de
.L53431:
	cmp rdx, rcx
	jb .L5340b
	xor esi, esi
	jmp .L5341c
.L5343a:
	mov rax, qword ptr [rbp - 64]
	mov qword ptr [rbp - 5352], rax
	cmp dword ptr [rbp - 5364], 0
	mov r12d, dword ptr [rbp - 5368]
	je .L53476
	mov r10, qword ptr [rbp - 64]
	lea rbx, [rbp - 5324]
	lea r15, [rbp - 5384]
	cmp r12d, 16
	jge .L533d1
	jmp .L53936
.L53476:
	mov r10, qword ptr [rbp - 64]
	lea rbx, [rbp - 5324]
	lea r15, [rbp - 5384]
	jmp .L533d1
.L5348d:
	xor edx, edx
	test ecx, ecx
	jle .L534bc
	lea rsi, [r12 + 1]
	mov qword ptr [rbp - 5384], rsi
	movzx ecx, byte ptr [r12]
	mov r12, rsi
	jmp .L534be
.L534a9:
	lea rax, [rip + aOutofmem]
	mov qword ptr [rip + stbi__g_failure_reason], rax
	jmp .L5354a
.L534bc:
	xor ecx, ecx
.L534be:
	cmp r12, rax
	jae .L534d7
	lea rsi, [r12 + 1]
	mov qword ptr [rbp - 5384], rsi
	movzx edx, byte ptr [r12]
	mov r12, rsi
.L534d7:
	lea rsi, [rip + aBadZlibHeader]
	cmp r12, rax
	jae .L53543
	mov eax, ecx
	shl eax, 8
	or eax, edx
	imul eax, eax, 31711
	movzx eax, ax
	cmp eax, 2114
	ja .L53543
	test dl, 32
	jne .L5353c
	and ecx, 15
	cmp ecx, 8
	je .L52588
	lea rsi, [rip + aBadCompression]
	jmp .L53543
.L53514:
	lea rax, [rip + aBadHuffmanCode]
	mov qword ptr [rip + stbi__g_failure_reason], rax
	jmp .L5354a
.L53524:
	lea rax, [rip + aOutofmem]
.L5352b:
	mov qword ptr [rbp - 88], rax
.L5352f:
	mov rax, qword ptr [rbp - 88]
	mov qword ptr [rip + stbi__g_failure_reason], rax
	jmp .L5354a
.L5353c:
	lea rsi, [rip + aNoPresetDict]
.L53543:
	mov qword ptr [rip + stbi__g_failure_reason], rsi
.L5354a:
	mov rdi, qword ptr [rbp - 5344]
	call qword ptr [rip + free_ptr]
.L53557:
	mov rax, qword ptr [rbp - 72]
	xor edi, edi
	mov qword ptr [rax + 16], 0
	jmp .L53a4b
.L5356a:
	lea rax, [rip + aOutputBufferLi]
	mov qword ptr [rip + stbi__g_failure_reason], rax
	jmp .L5354a
.L5357a:
	lea rax, [rip + aBadDist]
	mov qword ptr [rip + stbi__g_failure_reason], rax
	jmp .L5354a
.L5358a:
	lea rax, [rip + aReadPastBuffer]
	jmp .L5352b
.L53593:
	mov rax, qword ptr [rbp - 5344]
	mov rcx, qword ptr [rbp - 72]
	mov qword ptr [rbp - 64], r10
	mov qword ptr [rcx + 16], rax
	test rax, rax
	je .L53a49
	mov rbx, qword ptr [rbp - 72]
	mov rcx, qword ptr [rbp - 64]
	mov rdi, qword ptr [rbx + 8]
	sub ecx, eax
	mov qword ptr [rbp - 64], rcx
	call qword ptr [rip + free_ptr]
	mov qword ptr [rbx + 8], 0
	cmp byte ptr [rbp - 168], 0
	mov edx, dword ptr [rbp - 156]
	mov eax, dword ptr [r14 + 8]
	lea ecx, [rax + 1]
	cmovne eax, ecx
	cmp edx, 3
	mov esi, ecx
	cmove esi, eax
	cmp byte ptr [rbp - 44], 0
	cmovne esi, eax
	cmp ecx, edx
	cmovne esi, eax
	mov dword ptr [r14 + 12], esi
	mov dword ptr [rbp - 136], esi
	mov rcx, qword ptr [rbx + 16]
	mov rax, qword ptr [rbx]
	mov qword ptr [rbp - 192], rcx
	mov ecx, dword ptr [rbx + 32]
	mov r8d, dword ptr [rax]
	mov r9d, dword ptr [rax + 4]
	cmp ecx, 16
	mov qword ptr [rbp - 216], rcx
	sete cl
	cmp dword ptr [rbp - 176], 0
	je .L538db
	mov eax, r9d
	or eax, r8d
	js .L53a49
	test r9d, r9d
	je .L5365c
	mov eax, 2147483647
	xor edx, edx
	xor edi, edi
	div r9d
	cmp eax, r8d
	jl .L53a4b
.L5365c:
	shlx ecx, dword ptr [rbp - 136], ecx
	imul r9d, r8d
	mov eax, r9d
	or eax, ecx
	mov dword ptr [rbp - 124], ecx
	js .L53a49
	cmp dword ptr [rbp - 124], 0
	je .L53692
	mov eax, 2147483647
	xor edx, edx
	xor edi, edi
	div dword ptr [rbp - 124]
	cmp eax, r9d
	jl .L53a4b
.L53692:
	imul r9d, dword ptr [rbp - 124]
	movsxd rdi, r9d
	call qword ptr [rip + malloc_ptr]
	mov qword ptr [rbp - 184], rax
	test rax, rax
	je .L53a49
	movsxd rax, dword ptr [rbp - 124]
	mov qword ptr [rbp - 152], rax
	xor eax, eax
	mov r15, qword ptr [rbp - 152]
	mov qword ptr [rbp - 200], rax
	jmp .L5372d
.L536cd:
	lea rax, [rip + aOutputBufferLi]
	jmp .L5352b
.L536d9:
	mov ebx, dword ptr [rbp - 204]
	mov rax, qword ptr [rbp - 72]
	add ebx, 7
	mov rdi, qword ptr [rax + 24]
	sar ebx, 3
	inc ebx
	imul ebx, dword ptr [rbp - 132]
	call qword ptr [rip + free_ptr]
	mov eax, ebx
	add qword ptr [rbp - 192], rax
	mov rax, qword ptr [rbp - 64]
	sub eax, ebx
	mov qword ptr [rbp - 64], rax
.L5370f:
	mov rcx, qword ptr [rbp - 200]
	inc rcx
	mov rax, rcx
	mov qword ptr [rbp - 200], rcx
	cmp rcx, 7
	je .L53965
.L5372d:
	mov rax, qword ptr [rbp - 72]
	mov rcx, qword ptr [rbp - 200]
	lea r8, [rip + data_dd0a0]
	xor edx, edx
	lea r10, [rip + data_dd0c0]
	mov rdi, qword ptr [rax]
	movsxd rax, dword ptr [r8 + 4*rcx]
	mov esi, eax
	mov rbx, rax
	lea rax, [rip + data_dd0e0]
	not esi
	add esi, dword ptr [rdi]
	movsxd r8, dword ptr [rax + 4*rcx]
	add esi, r8d
	mov eax, esi
	div r8d
	mov edx, dword ptr [r10 + 4*rcx]
	mov dword ptr [rbp - 88], edx
	mov dword ptr [rbp - 96], eax
	lea rax, [rip + data_dd100]
	mov r9d, dword ptr [rax + 4*rcx]
	mov ecx, edx
	xor edx, edx
	not ecx
	add ecx, dword ptr [rdi + 4]
	mov dword ptr [rbp - 104], r9d
	add ecx, r9d
	mov eax, ecx
	div r9d
	mov qword ptr [rbp - 56], r8
	mov dword ptr [rbp - 132], eax
	cmp r8d, esi
	ja .L5370f
	cmp dword ptr [rbp - 104], ecx
	ja .L5370f
	mov r8d, dword ptr [rbp - 96]
	mov rax, qword ptr [rbp - 216]
	mov rsi, qword ptr [rbp - 192]
	mov r9d, dword ptr [rbp - 132]
	mov rdx, qword ptr [rbp - 64]
	mov ecx, r8d
	imul ecx, eax
	imul ecx, dword ptr [rdi + 8]
	mov rdi, qword ptr [rbp - 72]
	mov dword ptr [rbp - 204], ecx
	mov ecx, dword ptr [rbp - 136]
	push qword ptr [rbp - 144]
	push rax
	call stbi__create_png_image_raw
	add rsp, 16
	test eax, eax
	je .L53a3c
	cmp dword ptr [rbp - 132], 0
	jle .L536d9
	movsxd rax, dword ptr [rbp - 96]
	mov edx, dword ptr [rbp - 88]
	mov esi, dword ptr [rbp - 104]
	mov rcx, qword ptr [rbp - 152]
	mov qword ptr [rbp - 80], rax
	mov eax, dword ptr [rbp - 132]
	imul rbx, rcx
	add rbx, qword ptr [rbp - 184]
	mov qword ptr [rbp - 176], rax
	mov eax, dword ptr [rbp - 124]
	mov qword ptr [rbp - 232], rbx
	imul edx, eax
	imul esi, eax
	mov rax, qword ptr [rbp - 56]
	mov dword ptr [rbp - 88], edx
	mov dword ptr [rbp - 104], esi
	imul rax, rcx
	mov qword ptr [rbp - 56], rax
	xor eax, eax
	mov qword ptr [rbp - 112], rax
	jmp .L53885
.L53864:
	mov eax, dword ptr [rbp - 104]
	mov rcx, qword ptr [rbp - 112]
	add dword ptr [rbp - 88], eax
	inc rcx
	mov rax, rcx
	mov qword ptr [rbp - 112], rcx
	cmp rcx, qword ptr [rbp - 176]
	jae .L536d9
.L53885:
	cmp dword ptr [rbp - 96], 0
	jle .L53864
	mov rcx, qword ptr [rbp - 72]
	mov r12, qword ptr [rbp - 112]
	imul r12, qword ptr [rbp - 80]
	xor r13d, r13d
	mov rax, qword ptr [rcx]
	mov rcx, qword ptr [rcx + 24]
	mov ebx, dword ptr [rax]
	imul ebx, dword ptr [rbp - 88]
	mov qword ptr [rbp - 120], rcx
	add rbx, qword ptr [rbp - 232]
.L538b3:
	lea rsi, [r13 + r12]
	mov rdi, rbx
	mov rdx, r15
	imul rsi, r15
	add rsi, qword ptr [rbp - 120]
	call qword ptr [rip + memcpy_ptr]
	add rbx, qword ptr [rbp - 56]
	inc r13
	cmp r13, qword ptr [rbp - 80]
	jl .L538b3
	jmp .L53864
.L538db:
	mov rdi, qword ptr [rbp - 72]
	mov rsi, qword ptr [rbp - 192]
	mov ecx, dword ptr [rbp - 136]
	mov rdx, qword ptr [rbp - 64]
	push qword ptr [rbp - 144]
	push qword ptr [rbp - 216]
	call stbi__create_png_image_raw
	add rsp, 16
	test eax, eax
	je .L53a49
	cmp byte ptr [rbp - 168], 0
	je .L5397d
.L53916:
	mov rax, qword ptr [rbp - 72]
	mov edx, dword ptr [r14 + 12]
	cmp dword ptr [rax + 32], 16
	jne .L53949
	mov rdi, qword ptr [rbp - 72]
	lea rsi, [rbp - 222]
	call stbi__compute_transparency16
	jmp .L53956
.L53936:
	lea rax, [rip + aUnexpectedEnd]
	mov qword ptr [rip + stbi__g_failure_reason], rax
	jmp .L5354a
.L53949:
	mov rdi, qword ptr [rbp - 72]
	lea rsi, [rbp - 128]
	call stbi__compute_transparency
.L53956:
	cmp byte ptr [rbp - 44], 0
	jne .L53987
	inc dword ptr [r14 + 8]
	jmp .L53ab4
.L53965:
	mov rax, qword ptr [rbp - 72]
	mov rcx, qword ptr [rbp - 184]
	mov qword ptr [rax + 24], rcx
	cmp byte ptr [rbp - 168], 0
	jne .L53916
.L5397d:
	cmp byte ptr [rbp - 44], 0
	je .L53ab4
.L53987:
	mov eax, dword ptr [rbp - 156]
	movzx r12d, byte ptr [rbp - 44]
	mov rcx, qword ptr [rbp - 72]
	mov edi, 0
	cmp eax, 3
	mov dword ptr [r14 + 8], r12d
	cmovge r12d, eax
	mov dword ptr [r14 + 12], r12d
	mov rax, qword ptr [rcx]
	mov ebx, dword ptr [rax + 4]
	imul ebx, dword ptr [rax]
	mov eax, ebx
	or eax, r12d
	js .L53a4b
	mov eax, 2147483647
	xor edx, edx
	div r12d
	cmp eax, ebx
	jl .L53a49
	mov rax, qword ptr [rbp - 72]
	mov ecx, ebx
	imul ecx, r12d
	mov r15, qword ptr [rax + 24]
	movsxd rdi, ecx
	call qword ptr [rip + malloc_ptr]
	mov edi, 0
	test rax, rax
	je .L53a4b
	mov r13, rax
	cmp r12d, 3
	jne .L53a5f
	test ebx, ebx
	je .L53aa0
	mov eax, ebx
	xor ecx, ecx
	mov rdx, r13
.L53a05:
	movzx esi, byte ptr [r15 + rcx]
	inc rcx
	movzx edi, byte ptr [rbp + 4*rsi - 1280]
	movzx r8d, byte ptr [rbp + 4*rsi - 1279]
	movzx esi, byte ptr [rbp + 4*rsi - 1278]
	mov byte ptr [rdx], dil
	mov byte ptr [rdx + 1], r8b
	mov byte ptr [rdx + 2], sil
	add rdx, 3
	cmp rax, rcx
	jne .L53a05
	jmp .L53aa0
.L53a3c:
	mov rdi, qword ptr [rbp - 184]
	call qword ptr [rip + free_ptr]
.L53a49:
	xor edi, edi
.L53a4b:
	mov eax, edi
	add rsp, 7832
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L53a5f:
	test ebx, ebx
	je .L53aa0
	mov eax, ebx
	cmp ebx, 16
	jb .L53a7d
	lea rcx, [r15 + rax]
	cmp r13, rcx
	jae .L53ae4
	lea rcx, [r13 + 4*rax]
	cmp r15, rcx
	jae .L53ae4
.L53a7d:
	xor ecx, ecx
	mov rdx, r13
.L53a82:
	sub rax, rcx
	add rcx, r15
	xor esi, esi
.L53a8a:
	movzx edi, byte ptr [rcx + rsi]
	mov edi, dword ptr [rbp + 4*rdi - 1280]
	mov dword ptr [rdx + 4*rsi], edi
	inc rsi
	cmp rax, rsi
	jne .L53a8a
.L53aa0:
	mov rdi, r15
	vzeroupper
	call qword ptr [rip + free_ptr]
	mov rax, qword ptr [rbp - 72]
	mov qword ptr [rax + 24], r13
.L53ab4:
	mov rbx, qword ptr [rbp - 72]
	mov rdi, qword ptr [rbx + 16]
	call qword ptr [rip + free_ptr]
	mov rdi, r14
	mov qword ptr [rbx + 16], 0
	call stbi__get16be
	mov rdi, r14
	call stbi__get16be
	mov edi, 1
	jmp .L53a4b
.L53ae4:
	cmp ebx, 32
	jae .L53e77
	xor ecx, ecx
.L53aef:
	mov rsi, rcx
	mov ecx, eax
	and ecx, -16
	lea rdx, [r13 + 4*rcx]
.L53afc:
	movzx edi, byte ptr [r15 + rsi]
	movzx r8d, byte ptr [rbp + 4*rdi - 1279]
	movzx r9d, byte ptr [rbp + 4*rdi - 1278]
	vmovd xmm2, dword ptr [rbp + 4*rdi - 1280]
	movzx edi, byte ptr [rbp + 4*rdi - 1277]
	vmovd xmm3, edi
	movzx edi, byte ptr [r15 + rsi + 1]
	vmovd xmm0, r8d
	vmovd xmm1, r9d
	vpinsrb xmm2, xmm2, byte ptr [rbp + 4*rdi - 1280], 1
	vpinsrb xmm0, xmm0, byte ptr [rbp + 4*rdi - 1279], 1
	vpinsrb xmm1, xmm1, byte ptr [rbp + 4*rdi - 1278], 1
	vpinsrb xmm3, xmm3, byte ptr [rbp + 4*rdi - 1277], 1
	movzx edi, byte ptr [r15 + rsi + 2]
	vpinsrb xmm2, xmm2, byte ptr [rbp + 4*rdi - 1280], 2
	vpinsrb xmm0, xmm0, byte ptr [rbp + 4*rdi - 1279], 2
	vpinsrb xmm1, xmm1, byte ptr [rbp + 4*rdi - 1278], 2
	vpinsrb xmm3, xmm3, byte ptr [rbp + 4*rdi - 1277], 2
	movzx edi, byte ptr [r15 + rsi + 3]
	vpinsrb xmm2, xmm2, byte ptr [rbp + 4*rdi - 1280], 3
	vpinsrb xmm0, xmm0, byte ptr [rbp + 4*rdi - 1279], 3
	vpinsrb xmm1, xmm1, byte ptr [rbp + 4*rdi - 1278], 3
	vpinsrb xmm3, xmm3, byte ptr [rbp + 4*rdi - 1277], 3
	movzx edi, byte ptr [r15 + rsi + 4]
	vpinsrb xmm2, xmm2, byte ptr [rbp + 4*rdi - 1280], 4
	vpinsrb xmm0, xmm0, byte ptr [rbp + 4*rdi - 1279], 4
	vpinsrb xmm1, xmm1, byte ptr [rbp + 4*rdi - 1278], 4
	vpinsrb xmm3, xmm3, byte ptr [rbp + 4*rdi - 1277], 4
	movzx edi, byte ptr [r15 + rsi + 5]
	vpinsrb xmm2, xmm2, byte ptr [rbp + 4*rdi - 1280], 5
	vpinsrb xmm0, xmm0, byte ptr [rbp + 4*rdi - 1279], 5
	vpinsrb xmm1, xmm1, byte ptr [rbp + 4*rdi - 1278], 5
	vpinsrb xmm3, xmm3, byte ptr [rbp + 4*rdi - 1277], 5
	movzx edi, byte ptr [r15 + rsi + 6]
	vpinsrb xmm2, xmm2, byte ptr [rbp + 4*rdi - 1280], 6
	vpinsrb xmm0, xmm0, byte ptr [rbp + 4*rdi - 1279], 6
	vpinsrb xmm1, xmm1, byte ptr [rbp + 4*rdi - 1278], 6
	vpinsrb xmm3, xmm3, byte ptr [rbp + 4*rdi - 1277], 6
	movzx edi, byte ptr [r15 + rsi + 7]
	vpinsrb xmm2, xmm2, byte ptr [rbp + 4*rdi - 1280], 7
	vpinsrb xmm0, xmm0, byte ptr [rbp + 4*rdi - 1279], 7
	vpinsrb xmm1, xmm1, byte ptr [rbp + 4*rdi - 1278], 7
	vpinsrb xmm3, xmm3, byte ptr [rbp + 4*rdi - 1277], 7
	movzx edi, byte ptr [r15 + rsi + 8]
	vpinsrb xmm2, xmm2, byte ptr [rbp + 4*rdi - 1280], 8
	vpinsrb xmm0, xmm0, byte ptr [rbp + 4*rdi - 1279], 8
	vpinsrb xmm1, xmm1, byte ptr [rbp + 4*rdi - 1278], 8
	vpinsrb xmm3, xmm3, byte ptr [rbp + 4*rdi - 1277], 8
	movzx edi, byte ptr [r15 + rsi + 9]
	vpinsrb xmm2, xmm2, byte ptr [rbp + 4*rdi - 1280], 9
	vpinsrb xmm0, xmm0, byte ptr [rbp + 4*rdi - 1279], 9
	vpinsrb xmm1, xmm1, byte ptr [rbp + 4*rdi - 1278], 9
	vpinsrb xmm3, xmm3, byte ptr [rbp + 4*rdi - 1277], 9
	movzx edi, byte ptr [r15 + rsi + 10]
	vpinsrb xmm2, xmm2, byte ptr [rbp + 4*rdi - 1280], 10
	vpinsrb xmm0, xmm0, byte ptr [rbp + 4*rdi - 1279], 10
	vpinsrb xmm1, xmm1, byte ptr [rbp + 4*rdi - 1278], 10
	vpinsrb xmm3, xmm3, byte ptr [rbp + 4*rdi - 1277], 10
	movzx edi, byte ptr [r15 + rsi + 11]
	vpinsrb xmm2, xmm2, byte ptr [rbp + 4*rdi - 1280], 11
	vpinsrb xmm0, xmm0, byte ptr [rbp + 4*rdi - 1279], 11
	vpinsrb xmm1, xmm1, byte ptr [rbp + 4*rdi - 1278], 11
	vpinsrb xmm3, xmm3, byte ptr [rbp + 4*rdi - 1277], 11
	movzx edi, byte ptr [r15 + rsi + 12]
	vpinsrb xmm2, xmm2, byte ptr [rbp + 4*rdi - 1280], 12
	vpinsrb xmm0, xmm0, byte ptr [rbp + 4*rdi - 1279], 12
	vpinsrb xmm1, xmm1, byte ptr [rbp + 4*rdi - 1278], 12
	vpinsrb xmm3, xmm3, byte ptr [rbp + 4*rdi - 1277], 12
	movzx edi, byte ptr [r15 + rsi + 13]
	vpinsrb xmm2, xmm2, byte ptr [rbp + 4*rdi - 1280], 13
	vpinsrb xmm0, xmm0, byte ptr [rbp + 4*rdi - 1279], 13
	vpinsrb xmm1, xmm1, byte ptr [rbp + 4*rdi - 1278], 13
	vpinsrb xmm3, xmm3, byte ptr [rbp + 4*rdi - 1277], 13
	movzx edi, byte ptr [r15 + rsi + 14]
	vpinsrb xmm2, xmm2, byte ptr [rbp + 4*rdi - 1280], 14
	vpinsrb xmm0, xmm0, byte ptr [rbp + 4*rdi - 1279], 14
	vpinsrb xmm1, xmm1, byte ptr [rbp + 4*rdi - 1278], 14
	vpinsrb xmm3, xmm3, byte ptr [rbp + 4*rdi - 1277], 14
	movzx edi, byte ptr [r15 + rsi + 15]
	vpinsrb xmm2, xmm2, byte ptr [rbp + 4*rdi - 1280], 15
	vpinsrb xmm0, xmm0, byte ptr [rbp + 4*rdi - 1279], 15
	vpinsrb xmm1, xmm1, byte ptr [rbp + 4*rdi - 1278], 15
	vpinsrb xmm3, xmm3, byte ptr [rbp + 4*rdi - 1277], 15
	vpunpcklbw xmm4, xmm2, xmm0
	vpunpckhbw xmm0, xmm2, xmm0
	vpunpcklbw xmm2, xmm1, xmm3
	vpunpckhbw xmm1, xmm1, xmm3
	vpunpcklwd xmm3, xmm4, xmm2
	vpunpcklwd xmm5, xmm0, xmm1
	vpunpckhwd xmm2, xmm4, xmm2
	vpunpckhwd xmm0, xmm0, xmm1
	vmovdqu xmmword ptr [r13 + 4*rsi + 48], xmm0
	vmovdqu xmmword ptr [r13 + 4*rsi + 32], xmm5
	vmovdqu xmmword ptr [r13 + 4*rsi + 16], xmm2
	vmovdqu xmmword ptr [r13 + 4*rsi], xmm3
	add rsi, 16
	cmp rcx, rsi
	jne .L53afc
	cmp rcx, rax
	jne .L53a82
	jmp .L53aa0
.L53e77:
	mov ecx, eax
	xor edx, edx
	and ecx, -32
.L53e7e:
	movzx edi, byte ptr [r15 + rdx + 16]
	movzx esi, byte ptr [r15 + rdx]
	movzx r8d, byte ptr [rbp + 4*rdi - 1279]
	vmovd xmm4, dword ptr [rbp + 4*rdi - 1280]
	vmovd xmm2, r8d
	movzx r8d, byte ptr [rbp + 4*rsi - 1279]
	vmovd xmm0, r8d
	movzx r8d, byte ptr [rbp + 4*rdi - 1278]
	movzx edi, byte ptr [rbp + 4*rdi - 1277]
	vmovd xmm5, edi
	movzx edi, byte ptr [r15 + rdx + 17]
	vmovd xmm3, r8d
	movzx r8d, byte ptr [rbp + 4*rsi - 1278]
	vpinsrb xmm4, xmm4, byte ptr [rbp + 4*rdi - 1280], 1
	vpinsrb xmm2, xmm2, byte ptr [rbp + 4*rdi - 1279], 1
	vpinsrb xmm3, xmm3, byte ptr [rbp + 4*rdi - 1278], 1
	vpinsrb xmm5, xmm5, byte ptr [rbp + 4*rdi - 1277], 1
	movzx edi, byte ptr [r15 + rdx + 18]
	vmovd xmm1, r8d
	vpinsrb xmm4, xmm4, byte ptr [rbp + 4*rdi - 1280], 2
	vpinsrb xmm2, xmm2, byte ptr [rbp + 4*rdi - 1279], 2
	vpinsrb xmm3, xmm3, byte ptr [rbp + 4*rdi - 1278], 2
	vpinsrb xmm5, xmm5, byte ptr [rbp + 4*rdi - 1277], 2
	movzx edi, byte ptr [r15 + rdx + 19]
	vpinsrb xmm4, xmm4, byte ptr [rbp + 4*rdi - 1280], 3
	vpinsrb xmm2, xmm2, byte ptr [rbp + 4*rdi - 1279], 3
	vpinsrb xmm3, xmm3, byte ptr [rbp + 4*rdi - 1278], 3
	vpinsrb xmm5, xmm5, byte ptr [rbp + 4*rdi - 1277], 3
	movzx edi, byte ptr [r15 + rdx + 20]
	vpinsrb xmm4, xmm4, byte ptr [rbp + 4*rdi - 1280], 4
	vpinsrb xmm2, xmm2, byte ptr [rbp + 4*rdi - 1279], 4
	vpinsrb xmm3, xmm3, byte ptr [rbp + 4*rdi - 1278], 4
	vpinsrb xmm5, xmm5, byte ptr [rbp + 4*rdi - 1277], 4
	movzx edi, byte ptr [r15 + rdx + 21]
	vpinsrb xmm4, xmm4, byte ptr [rbp + 4*rdi - 1280], 5
	vpinsrb xmm2, xmm2, byte ptr [rbp + 4*rdi - 1279], 5
	vpinsrb xmm3, xmm3, byte ptr [rbp + 4*rdi - 1278], 5
	vpinsrb xmm5, xmm5, byte ptr [rbp + 4*rdi - 1277], 5
	movzx edi, byte ptr [r15 + rdx + 22]
	vpinsrb xmm4, xmm4, byte ptr [rbp + 4*rdi - 1280], 6
	vpinsrb xmm2, xmm2, byte ptr [rbp + 4*rdi - 1279], 6
	vpinsrb xmm3, xmm3, byte ptr [rbp + 4*rdi - 1278], 6
	vpinsrb xmm5, xmm5, byte ptr [rbp + 4*rdi - 1277], 6
	movzx edi, byte ptr [r15 + rdx + 23]
	vpinsrb xmm4, xmm4, byte ptr [rbp + 4*rdi - 1280], 7
	vpinsrb xmm2, xmm2, byte ptr [rbp + 4*rdi - 1279], 7
	vpinsrb xmm3, xmm3, byte ptr [rbp + 4*rdi - 1278], 7
	vpinsrb xmm5, xmm5, byte ptr [rbp + 4*rdi - 1277], 7
	movzx edi, byte ptr [r15 + rdx + 24]
	vpinsrb xmm4, xmm4, byte ptr [rbp + 4*rdi - 1280], 8
	vpinsrb xmm2, xmm2, byte ptr [rbp + 4*rdi - 1279], 8
	vpinsrb xmm3, xmm3, byte ptr [rbp + 4*rdi - 1278], 8
	vpinsrb xmm5, xmm5, byte ptr [rbp + 4*rdi - 1277], 8
	movzx edi, byte ptr [r15 + rdx + 25]
	vpinsrb xmm4, xmm4, byte ptr [rbp + 4*rdi - 1280], 9
	vpinsrb xmm2, xmm2, byte ptr [rbp + 4*rdi - 1279], 9
	vpinsrb xmm3, xmm3, byte ptr [rbp + 4*rdi - 1278], 9
	vpinsrb xmm5, xmm5, byte ptr [rbp + 4*rdi - 1277], 9
	movzx edi, byte ptr [r15 + rdx + 26]
	vpinsrb xmm4, xmm4, byte ptr [rbp + 4*rdi - 1280], 10
	vpinsrb xmm2, xmm2, byte ptr [rbp + 4*rdi - 1279], 10
	vpinsrb xmm3, xmm3, byte ptr [rbp + 4*rdi - 1278], 10
	vpinsrb xmm5, xmm5, byte ptr [rbp + 4*rdi - 1277], 10
	movzx edi, byte ptr [r15 + rdx + 27]
	vpinsrb xmm4, xmm4, byte ptr [rbp + 4*rdi - 1280], 11
	vpinsrb xmm2, xmm2, byte ptr [rbp + 4*rdi - 1279], 11
	vpinsrb xmm3, xmm3, byte ptr [rbp + 4*rdi - 1278], 11
	vpinsrb xmm5, xmm5, byte ptr [rbp + 4*rdi - 1277], 11
	movzx edi, byte ptr [r15 + rdx + 28]
	vpinsrb xmm4, xmm4, byte ptr [rbp + 4*rdi - 1280], 12
	vpinsrb xmm2, xmm2, byte ptr [rbp + 4*rdi - 1279], 12
	vpinsrb xmm3, xmm3, byte ptr [rbp + 4*rdi - 1278], 12
	vpinsrb xmm5, xmm5, byte ptr [rbp + 4*rdi - 1277], 12
	movzx edi, byte ptr [r15 + rdx + 29]
	vpinsrb xmm4, xmm4, byte ptr [rbp + 4*rdi - 1280], 13
	vpinsrb xmm2, xmm2, byte ptr [rbp + 4*rdi - 1279], 13
	vpinsrb xmm3, xmm3, byte ptr [rbp + 4*rdi - 1278], 13
	vpinsrb xmm5, xmm5, byte ptr [rbp + 4*rdi - 1277], 13
	movzx edi, byte ptr [r15 + rdx + 30]
	vpinsrb xmm4, xmm4, byte ptr [rbp + 4*rdi - 1280], 14
	vpinsrb xmm2, xmm2, byte ptr [rbp + 4*rdi - 1279], 14
	vpinsrb xmm6, xmm3, byte ptr [rbp + 4*rdi - 1278], 14
	vpinsrb xmm7, xmm5, byte ptr [rbp + 4*rdi - 1277], 14
	movzx edi, byte ptr [r15 + rdx + 31]
	vpinsrb xmm5, xmm6, byte ptr [rbp + 4*rdi - 1278], 15
	vmovd xmm6, dword ptr [rbp + 4*rsi - 1280]
	movzx esi, byte ptr [rbp + 4*rsi - 1277]
	vpinsrb xmm3, xmm4, byte ptr [rbp + 4*rdi - 1280], 15
	vpinsrb xmm4, xmm2, byte ptr [rbp + 4*rdi - 1279], 15
	vpinsrb xmm2, xmm7, byte ptr [rbp + 4*rdi - 1277], 15
	vmovd xmm7, esi
	movzx esi, byte ptr [r15 + rdx + 1]
	vpinsrb xmm6, xmm6, byte ptr [rbp + 4*rsi - 1280], 1
	vpinsrb xmm0, xmm0, byte ptr [rbp + 4*rsi - 1279], 1
	vpinsrb xmm1, xmm1, byte ptr [rbp + 4*rsi - 1278], 1
	vpinsrb xmm7, xmm7, byte ptr [rbp + 4*rsi - 1277], 1
	movzx esi, byte ptr [r15 + rdx + 2]
	vpinsrb xmm6, xmm6, byte ptr [rbp + 4*rsi - 1280], 2
	vpinsrb xmm0, xmm0, byte ptr [rbp + 4*rsi - 1279], 2
	vpinsrb xmm1, xmm1, byte ptr [rbp + 4*rsi - 1278], 2
	vpinsrb xmm7, xmm7, byte ptr [rbp + 4*rsi - 1277], 2
	movzx esi, byte ptr [r15 + rdx + 3]
	vpinsrb xmm6, xmm6, byte ptr [rbp + 4*rsi - 1280], 3
	vpinsrb xmm0, xmm0, byte ptr [rbp + 4*rsi - 1279], 3
	vpinsrb xmm1, xmm1, byte ptr [rbp + 4*rsi - 1278], 3
	vpinsrb xmm7, xmm7, byte ptr [rbp + 4*rsi - 1277], 3
	movzx esi, byte ptr [r15 + rdx + 4]
	vpinsrb xmm6, xmm6, byte ptr [rbp + 4*rsi - 1280], 4
	vpinsrb xmm0, xmm0, byte ptr [rbp + 4*rsi - 1279], 4
	vpinsrb xmm1, xmm1, byte ptr [rbp + 4*rsi - 1278], 4
	vpinsrb xmm7, xmm7, byte ptr [rbp + 4*rsi - 1277], 4
	movzx esi, byte ptr [r15 + rdx + 5]
	vpinsrb xmm6, xmm6, byte ptr [rbp + 4*rsi - 1280], 5
	vpinsrb xmm0, xmm0, byte ptr [rbp + 4*rsi - 1279], 5
	vpinsrb xmm1, xmm1, byte ptr [rbp + 4*rsi - 1278], 5
	vpinsrb xmm7, xmm7, byte ptr [rbp + 4*rsi - 1277], 5
	movzx esi, byte ptr [r15 + rdx + 6]
	vpinsrb xmm6, xmm6, byte ptr [rbp + 4*rsi - 1280], 6
	vpinsrb xmm0, xmm0, byte ptr [rbp + 4*rsi - 1279], 6
	vpinsrb xmm1, xmm1, byte ptr [rbp + 4*rsi - 1278], 6
	vpinsrb xmm7, xmm7, byte ptr [rbp + 4*rsi - 1277], 6
	movzx esi, byte ptr [r15 + rdx + 7]
	vpinsrb xmm6, xmm6, byte ptr [rbp + 4*rsi - 1280], 7
	vpinsrb xmm0, xmm0, byte ptr [rbp + 4*rsi - 1279], 7
	vpinsrb xmm1, xmm1, byte ptr [rbp + 4*rsi - 1278], 7
	vpinsrb xmm7, xmm7, byte ptr [rbp + 4*rsi - 1277], 7
	movzx esi, byte ptr [r15 + rdx + 8]
	vpinsrb xmm6, xmm6, byte ptr [rbp + 4*rsi - 1280], 8
	vpinsrb xmm0, xmm0, byte ptr [rbp + 4*rsi - 1279], 8
	vpinsrb xmm1, xmm1, byte ptr [rbp + 4*rsi - 1278], 8
	vpinsrb xmm7, xmm7, byte ptr [rbp + 4*rsi - 1277], 8
	movzx esi, byte ptr [r15 + rdx + 9]
	vpinsrb xmm6, xmm6, byte ptr [rbp + 4*rsi - 1280], 9
	vpinsrb xmm0, xmm0, byte ptr [rbp + 4*rsi - 1279], 9
	vpinsrb xmm1, xmm1, byte ptr [rbp + 4*rsi - 1278], 9
	vpinsrb xmm7, xmm7, byte ptr [rbp + 4*rsi - 1277], 9
	movzx esi, byte ptr [r15 + rdx + 10]
	vpinsrb xmm6, xmm6, byte ptr [rbp + 4*rsi - 1280], 10
	vpinsrb xmm0, xmm0, byte ptr [rbp + 4*rsi - 1279], 10
	vpinsrb xmm1, xmm1, byte ptr [rbp + 4*rsi - 1278], 10
	vpinsrb xmm7, xmm7, byte ptr [rbp + 4*rsi - 1277], 10
	movzx esi, byte ptr [r15 + rdx + 11]
	vpinsrb xmm6, xmm6, byte ptr [rbp + 4*rsi - 1280], 11
	vpinsrb xmm0, xmm0, byte ptr [rbp + 4*rsi - 1279], 11
	vpinsrb xmm1, xmm1, byte ptr [rbp + 4*rsi - 1278], 11
	vpinsrb xmm7, xmm7, byte ptr [rbp + 4*rsi - 1277], 11
	movzx esi, byte ptr [r15 + rdx + 12]
	vpinsrb xmm6, xmm6, byte ptr [rbp + 4*rsi - 1280], 12
	vpinsrb xmm0, xmm0, byte ptr [rbp + 4*rsi - 1279], 12
	vpinsrb xmm1, xmm1, byte ptr [rbp + 4*rsi - 1278], 12
	vpinsrb xmm7, xmm7, byte ptr [rbp + 4*rsi - 1277], 12
	movzx esi, byte ptr [r15 + rdx + 13]
	vpinsrb xmm6, xmm6, byte ptr [rbp + 4*rsi - 1280], 13
	vpinsrb xmm0, xmm0, byte ptr [rbp + 4*rsi - 1279], 13
	vpinsrb xmm1, xmm1, byte ptr [rbp + 4*rsi - 1278], 13
	vpinsrb xmm7, xmm7, byte ptr [rbp + 4*rsi - 1277], 13
	movzx esi, byte ptr [r15 + rdx + 14]
	vpinsrb xmm6, xmm6, byte ptr [rbp + 4*rsi - 1280], 14
	vpinsrb xmm0, xmm0, byte ptr [rbp + 4*rsi - 1279], 14
	vpinsrb xmm1, xmm1, byte ptr [rbp + 4*rsi - 1278], 14
	vpinsrb xmm7, xmm7, byte ptr [rbp + 4*rsi - 1277], 14
	movzx esi, byte ptr [r15 + rdx + 15]
	vpinsrb xmm0, xmm0, byte ptr [rbp + 4*rsi - 1279], 15
	vpinsrb xmm1, xmm1, byte ptr [rbp + 4*rsi - 1278], 15
	vpinsrb xmm6, xmm6, byte ptr [rbp + 4*rsi - 1280], 15
	vpinsrb xmm7, xmm7, byte ptr [rbp + 4*rsi - 1277], 15
	vinserti128 ymm3, ymm6, xmm3, 1
	vinserti128 ymm0, ymm0, xmm4, 1
	vinserti128 ymm1, ymm1, xmm5, 1
	vinserti128 ymm2, ymm7, xmm2, 1
	vpunpcklbw ymm4, ymm3, ymm0
	vpunpckhbw ymm0, ymm3, ymm0
	vpunpcklbw ymm3, ymm1, ymm2
	vpunpckhbw ymm1, ymm1, ymm2
	vpunpcklwd ymm2, ymm4, ymm3
	vpunpcklwd ymm6, ymm0, ymm1
	vpunpckhwd ymm0, ymm0, ymm1
	vpunpckhwd ymm3, ymm4, ymm3
	vinserti128 ymm1, ymm2, xmm3, 1
	vinserti128 ymm5, ymm6, xmm0, 1
	vperm2i128 ymm2, ymm2, ymm3, 49
	vperm2i128 ymm0, ymm6, ymm0, 49
	vmovdqu ymmword ptr [r13 + 4*rdx + 32], ymm5
	vmovdqu ymmword ptr [r13 + 4*rdx], ymm1
	vmovdqu ymmword ptr [r13 + 4*rdx + 96], ymm0
	vmovdqu ymmword ptr [r13 + 4*rdx + 64], ymm2
	add rdx, 32
	cmp rcx, rdx
	jne .L53e7e
	cmp rcx, rax
	je .L53aa0
	test al, 16
	jne .L53aef
	lea rdx, [r13 + 4*rcx]
	jmp .L53a82
	int3
	int3
	int3
	int3
	int3
	.size stbi__parse_png_file, . - stbi__parse_png_file
.endif

.ifndef FROM_C_stbi__compute_transparency16
	.section .text.stbi__compute_transparency16,"ax",@progbits
	.globl stbi__compute_transparency16
	.type stbi__compute_transparency16,@function
stbi__compute_transparency16:
	mov r8, qword ptr [rdi]
	mov rax, qword ptr [rdi + 24]
	mov ecx, dword ptr [r8 + 4]
	imul ecx, dword ptr [r8]
	cmp edx, 2
	jne .L545af
	test ecx, ecx
	je .L547be
	xor edx, edx
	cmp ecx, 9
	jb .L54798
	lea rdi, [rsi + 2]
	cmp rax, rdi
	jae .L545a1
	lea edi, [rcx - 1]
	lea rdi, [rax + 4*rdi + 4]
	cmp rdi, rsi
	ja .L54798
.L545a1:
	mov edx, ecx
	cmp ecx, 17
	jae .L545f3
	xor edi, edi
	jmp .L546ff
.L545af:
	test ecx, ecx
	je .L547be
	mov ecx, ecx
	xor edx, edx
	jmp .L545cb
	nop dword ptr [rax]
.L545c0:
	inc rdx
	cmp ecx, edx
	je .L547be
.L545cb:
	movzx edi, word ptr [rax + 8*rdx]
	cmp di, word ptr [rsi]
	jne .L545c0
	movzx edi, word ptr [rax + 8*rdx + 2]
	cmp di, word ptr [rsi + 2]
	jne .L545c0
	movzx edi, word ptr [rax + 8*rdx + 4]
	cmp di, word ptr [rsi + 4]
	jne .L545c0
	mov word ptr [rax + 8*rdx + 6], 0
	jmp .L545c0
.L545f3:
	vpbroadcastw ymm0, word ptr [rsi]
	vmovdqa ymm1, ymmword ptr [rip + block_dbf60]
	vmovdqa ymm2, ymmword ptr [rip + block_dc140]
	mov edi, edx
	mov r8d, 16
	vpcmpeqd ymm3, ymm3, ymm3
	and edi, 15
	cmovne r8, rdi
	mov rdi, rdx
	xor r9d, r9d
	sub rdi, r8
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L54630:
	vmovdqu ymm4, ymmword ptr [rax + 4*r9]
	vmovdqu ymm5, ymmword ptr [rax + 4*r9 + 32]
	vpshufb ymm4, ymm4, ymm2
	vpshufb ymm5, ymm5, ymm1
	vpblendd ymm4, ymm4, ymm5, 204
	vpermq ymm4, ymm4, 216
	vpcmpeqw ymm4, ymm4, ymm0
	vpxor ymm4, ymm4, ymm3
	vpextrw word ptr [rax + 4*r9 + 2], xmm4, 0
	vpextrw word ptr [rax + 4*r9 + 6], xmm4, 1
	vpextrw word ptr [rax + 4*r9 + 10], xmm4, 2
	vpextrw word ptr [rax + 4*r9 + 14], xmm4, 3
	vpextrw word ptr [rax + 4*r9 + 18], xmm4, 4
	vpextrw word ptr [rax + 4*r9 + 22], xmm4, 5
	vpextrw word ptr [rax + 4*r9 + 26], xmm4, 6
	vpextrw word ptr [rax + 4*r9 + 30], xmm4, 7
	vextracti128 xmm4, ymm4, 1
	vpextrw word ptr [rax + 4*r9 + 34], xmm4, 0
	vpextrw word ptr [rax + 4*r9 + 38], xmm4, 1
	vpextrw word ptr [rax + 4*r9 + 42], xmm4, 2
	vpextrw word ptr [rax + 4*r9 + 46], xmm4, 3
	vpextrw word ptr [rax + 4*r9 + 50], xmm4, 4
	vpextrw word ptr [rax + 4*r9 + 54], xmm4, 5
	vpextrw word ptr [rax + 4*r9 + 58], xmm4, 6
	vpextrw word ptr [rax + 4*r9 + 62], xmm4, 7
	add r9, 16
	cmp rdi, r9
	jne .L54630
	cmp r8d, 9
	jae .L546ff
	lea rax, [rax + 4*rdi]
	mov edx, edi
	jmp .L54798
.L546ff:
	vpbroadcastw xmm0, word ptr [rsi]
	mov r8d, edx
	mov r9d, 8
	vpxor xmm1, xmm1, xmm1
	vpcmpeqd xmm2, xmm2, xmm2
	and r8d, 7
	cmovne r9, r8
	sub rdx, r9
	lea r8, [rax + 4*rdx]
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L54730:
	vpblendw xmm3, xmm1, xmmword ptr [rax + 4*rdi + 16], 85
	vpblendw xmm4, xmm1, xmmword ptr [rax + 4*rdi], 85
	vpackusdw xmm3, xmm4, xmm3
	vpcmpeqw xmm3, xmm3, xmm0
	vpxor xmm3, xmm3, xmm2
	vpextrw word ptr [rax + 4*rdi + 2], xmm3, 0
	vpextrw word ptr [rax + 4*rdi + 6], xmm3, 1
	vpextrw word ptr [rax + 4*rdi + 10], xmm3, 2
	vpextrw word ptr [rax + 4*rdi + 14], xmm3, 3
	vpextrw word ptr [rax + 4*rdi + 18], xmm3, 4
	vpextrw word ptr [rax + 4*rdi + 22], xmm3, 5
	vpextrw word ptr [rax + 4*rdi + 26], xmm3, 6
	vpextrw word ptr [rax + 4*rdi + 30], xmm3, 7
	add rdi, 8
	cmp rdx, rdi
	jne .L54730
	mov rax, r8
.L54798:
	sub ecx, edx
	xor edx, edx
	.byte 0x0f,0x1f,0x40,0x00
.L547a0:
	movzx edi, word ptr [rax + 4*rdx]
	xor r8d, r8d
	cmp di, word ptr [rsi]
	setne r8b
	neg r8d
	mov word ptr [rax + 4*rdx + 2], r8w
	inc rdx
	cmp ecx, edx
	jne .L547a0
.L547be:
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
	.size stbi__compute_transparency16, . - stbi__compute_transparency16
.endif

.ifndef FROM_C_stbi__compute_transparency
	.section .text.stbi__compute_transparency,"ax",@progbits
	.globl stbi__compute_transparency
	.type stbi__compute_transparency,@function
stbi__compute_transparency:
	mov r8, qword ptr [rdi]
	mov rax, qword ptr [rdi + 24]
	mov ecx, dword ptr [r8 + 4]
	imul ecx, dword ptr [r8]
	cmp edx, 2
	jne .L5481f
	test ecx, ecx
	je .L54aea
	xor edx, edx
	cmp ecx, 17
	jb .L54ac7
	lea rdi, [rsi + 1]
	cmp rax, rdi
	jae .L54811
	lea edi, [rcx - 1]
	lea rdi, [rax + 2*rdi + 2]
	cmp rdi, rsi
	ja .L54ac7
.L54811:
	mov edx, ecx
	cmp ecx, 33
	jae .L54861
	xor edi, edi
	jmp .L549ef
.L5481f:
	test ecx, ecx
	je .L54aea
	mov ecx, ecx
	xor edx, edx
	jmp .L5483b
	nop dword ptr [rax]
.L54830:
	inc rdx
	cmp ecx, edx
	je .L54aea
.L5483b:
	movzx edi, byte ptr [rax + 4*rdx]
	cmp dil, byte ptr [rsi]
	jne .L54830
	movzx edi, byte ptr [rax + 4*rdx + 1]
	cmp dil, byte ptr [rsi + 1]
	jne .L54830
	movzx edi, byte ptr [rax + 4*rdx + 2]
	cmp dil, byte ptr [rsi + 2]
	jne .L54830
	mov byte ptr [rax + 4*rdx + 3], 0
	jmp .L54830
.L54861:
	vpbroadcastb ymm0, byte ptr [rsi]
	vpbroadcastq ymm1, qword ptr [rip + long_cf9f8]
	vpbroadcastq ymm2, qword ptr [rip + long_cf9f8]
	mov edi, edx
	mov r8d, 32
	vpcmpeqd ymm3, ymm3, ymm3
	and edi, 31
	cmovne r8, rdi
	mov rdi, rdx
	xor r9d, r9d
	sub rdi, r8
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L548a0:
	vmovdqu ymm4, ymmword ptr [rax + 2*r9]
	vmovdqu ymm5, ymmword ptr [rax + 2*r9 + 32]
	vpshufb ymm4, ymm4, ymm2
	vpshufb ymm5, ymm5, ymm1
	vpblendd ymm4, ymm4, ymm5, 204
	vpermq ymm4, ymm4, 216
	vpcmpeqb ymm4, ymm4, ymm0
	vpxor ymm4, ymm4, ymm3
	vpextrb byte ptr [rax + 2*r9 + 1], xmm4, 0
	vpextrb byte ptr [rax + 2*r9 + 3], xmm4, 1
	vpextrb byte ptr [rax + 2*r9 + 5], xmm4, 2
	vpextrb byte ptr [rax + 2*r9 + 7], xmm4, 3
	vpextrb byte ptr [rax + 2*r9 + 9], xmm4, 4
	vpextrb byte ptr [rax + 2*r9 + 11], xmm4, 5
	vpextrb byte ptr [rax + 2*r9 + 13], xmm4, 6
	vpextrb byte ptr [rax + 2*r9 + 15], xmm4, 7
	vpextrb byte ptr [rax + 2*r9 + 17], xmm4, 8
	vpextrb byte ptr [rax + 2*r9 + 19], xmm4, 9
	vpextrb byte ptr [rax + 2*r9 + 21], xmm4, 10
	vpextrb byte ptr [rax + 2*r9 + 23], xmm4, 11
	vpextrb byte ptr [rax + 2*r9 + 25], xmm4, 12
	vpextrb byte ptr [rax + 2*r9 + 27], xmm4, 13
	vpextrb byte ptr [rax + 2*r9 + 29], xmm4, 14
	vpextrb byte ptr [rax + 2*r9 + 31], xmm4, 15
	vextracti128 xmm4, ymm4, 1
	vpextrb byte ptr [rax + 2*r9 + 33], xmm4, 0
	vpextrb byte ptr [rax + 2*r9 + 35], xmm4, 1
	vpextrb byte ptr [rax + 2*r9 + 37], xmm4, 2
	vpextrb byte ptr [rax + 2*r9 + 39], xmm4, 3
	vpextrb byte ptr [rax + 2*r9 + 41], xmm4, 4
	vpextrb byte ptr [rax + 2*r9 + 43], xmm4, 5
	vpextrb byte ptr [rax + 2*r9 + 45], xmm4, 6
	vpextrb byte ptr [rax + 2*r9 + 47], xmm4, 7
	vpextrb byte ptr [rax + 2*r9 + 49], xmm4, 8
	vpextrb byte ptr [rax + 2*r9 + 51], xmm4, 9
	vpextrb byte ptr [rax + 2*r9 + 53], xmm4, 10
	vpextrb byte ptr [rax + 2*r9 + 55], xmm4, 11
	vpextrb byte ptr [rax + 2*r9 + 57], xmm4, 12
	vpextrb byte ptr [rax + 2*r9 + 59], xmm4, 13
	vpextrb byte ptr [rax + 2*r9 + 61], xmm4, 14
	vpextrb byte ptr [rax + 2*r9 + 63], xmm4, 15
	add r9, 32
	cmp rdi, r9
	jne .L548a0
	cmp r8d, 17
	jae .L549ef
	lea rax, [rax + 2*rdi]
	mov edx, edi
	jmp .L54ac7
.L549ef:
	vpbroadcastb xmm0, byte ptr [rsi]
	vpbroadcastw xmm1, word ptr [rip + short_dc306]
	mov r8d, edx
	mov r9d, 16
	vpcmpeqd xmm2, xmm2, xmm2
	and r8d, 15
	cmovne r9, r8
	sub rdx, r9
	lea r8, [rax + 2*rdx]
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L54a20:
	vpand xmm3, xmm1, xmmword ptr [rax + 2*rdi + 16]
	vpand xmm4, xmm1, xmmword ptr [rax + 2*rdi]
	vpackuswb xmm3, xmm4, xmm3
	vpcmpeqb xmm3, xmm3, xmm0
	vpxor xmm3, xmm3, xmm2
	vpextrb byte ptr [rax + 2*rdi + 1], xmm3, 0
	vpextrb byte ptr [rax + 2*rdi + 3], xmm3, 1
	vpextrb byte ptr [rax + 2*rdi + 5], xmm3, 2
	vpextrb byte ptr [rax + 2*rdi + 7], xmm3, 3
	vpextrb byte ptr [rax + 2*rdi + 9], xmm3, 4
	vpextrb byte ptr [rax + 2*rdi + 11], xmm3, 5
	vpextrb byte ptr [rax + 2*rdi + 13], xmm3, 6
	vpextrb byte ptr [rax + 2*rdi + 15], xmm3, 7
	vpextrb byte ptr [rax + 2*rdi + 17], xmm3, 8
	vpextrb byte ptr [rax + 2*rdi + 19], xmm3, 9
	vpextrb byte ptr [rax + 2*rdi + 21], xmm3, 10
	vpextrb byte ptr [rax + 2*rdi + 23], xmm3, 11
	vpextrb byte ptr [rax + 2*rdi + 25], xmm3, 12
	vpextrb byte ptr [rax + 2*rdi + 27], xmm3, 13
	vpextrb byte ptr [rax + 2*rdi + 29], xmm3, 14
	vpextrb byte ptr [rax + 2*rdi + 31], xmm3, 15
	add rdi, 16
	cmp rdx, rdi
	jne .L54a20
	mov rax, r8
.L54ac7:
	sub ecx, edx
	xor edx, edx
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L54ad0:
	movzx edi, byte ptr [rax + 2*rdx]
	cmp dil, byte ptr [rsi]
	setne dil
	neg dil
	mov byte ptr [rax + 2*rdx + 1], dil
	inc rdx
	cmp ecx, edx
	jne .L54ad0
.L54aea:
	vzeroupper
	ret
	int3
	int3
	.size stbi__compute_transparency, . - stbi__compute_transparency
.endif

.ifndef FROM_C_stbi__zbuild_huffman
	.section .text.stbi__zbuild_huffman,"ax",@progbits
	.globl stbi__zbuild_huffman
	.type stbi__zbuild_huffman,@function
stbi__zbuild_huffman:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 136
	vxorps xmm0, xmm0, xmm0
	mov r15d, edx
	mov rbx, rsi
	mov edx, 1024
	xor esi, esi
	mov r14, rdi
	mov dword ptr [rbp - 32], 0
	vmovups ymmword ptr [rbp - 64], ymm0
	vmovups ymmword ptr [rbp - 96], ymm0
	vzeroupper
	call qword ptr [rip + memset_ptr]
	test r15d, r15d
	jle .L54b6c
	mov eax, r15d
	xor ecx, ecx
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L54b40:
	movzx edx, byte ptr [rbx + rcx]
	inc rcx
	inc dword ptr [rbp + 4*rdx - 96]
	cmp rax, rcx
	jne .L54b40
	cmp dword ptr [rbp - 92], 2
	lea rax, [rip + aBadSizes]
	jg .L54c33
	cmp dword ptr [rbp - 88], 4
	jle .L54b7e
	jmp .L54c33
.L54b6c:
	cmp dword ptr [rbp - 88], 4
	jle .L54b7e
	lea rax, [rip + aBadSizes]
	jmp .L54c33
.L54b7e:
	vmovdqu ymm0, ymmword ptr [rbp - 84]
	lea rax, [rip + aBadSizes]
	vpcmpgtd ymm0, ymm0, ymmword ptr [rip + block_dc180]
	vtestps ymm0, ymm0
	jne .L54c33
	vmovdqu xmm0, xmmword ptr [rbp - 52]
	vpcmpgtd xmm0, xmm0, xmmword ptr [rip + block_cfde0]
	vmovmskps ecx, xmm0
	test cl, cl
	.byte 0x0f,0x85,0x7d,0x00,0x00,0x00
	cmp dword ptr [rbp - 36], 32768
	jg .L54c33
	xor ecx, ecx
	mov edx, 15
	mov esi, 1
	lea rax, [rip + aBadCodelengths]
	xor edi, edi
	xor r8d, r8d
	jmp .L54bfe
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L54be0:
	shlx r10d, r8d, edx
	add r8d, r8d
	add edi, r9d
	dec edx
	mov dword ptr [r14 + 4*rcx + 1060], r10d
	inc rcx
	cmp rcx, 15
	je .L54c4d
.L54bfe:
	mov dword ptr [rbp + 4*rcx - 156], r8d
	mov word ptr [r14 + 2*rcx + 1026], r8w
	mov word ptr [r14 + 2*rcx + 1126], di
	mov r9d, dword ptr [rbp + 4*rcx - 92]
	add r8d, r9d
	test r9d, r9d
	je .L54be0
	lea r10d, [rcx + 1]
	shlx r10d, esi, r10d
	cmp r8d, r10d
	jle .L54be0
.L54c33:
	mov qword ptr [rip + stbi__g_failure_reason], rax
	xor eax, eax
.L54c3c:
	add rsp, 136
	pop rbx
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
.L54c4d:
	mov eax, 1
	mov dword ptr [r14 + 1120], 65536
	test r15d, r15d
	jle .L54c3c
	mov ecx, r15d
	xor edx, edx
	mov esi, 1
	jmp .L54c83
	.byte 0x66,0x90
.L54c70:
	inc r8d
	mov dword ptr [rbp + 4*rdi - 160], r8d
.L54c7b:
	inc rdx
	cmp rdx, rcx
	je .L54c3c
.L54c83:
	movzx edi, byte ptr [rbx + rdx]
	test edi, edi
	je .L54c7b
	mov r8d, dword ptr [rbp + 4*rdi - 160]
	movzx r9d, word ptr [r14 + 2*rdi + 1024]
	mov r10d, r8d
	sub r10d, r9d
	movzx r9d, word ptr [r14 + 2*rdi + 1124]
	movsxd r10, r10d
	add r10, r9
	mov byte ptr [r14 + r10 + 1156], dil
	mov word ptr [r14 + 2*r10 + 1444], dx
	cmp dil, 9
	ja .L54c70
	mov r9d, r8d
	rol r9w, 8
	mov r10d, r9d
	shr r9d, 4
	and r10d, 3855
	and r9d, 3855
	shl r10d, 4
	or r9d, r10d
	mov r10d, r9d
	shr r9d, 2
	and r10d, 13107
	and r9d, 13107
	lea r9d, [r9 + 4*r10]
	mov r10d, r9d
	shr r9d
	and r10d, 21845
	and r9d, 21845
	lea r9d, [r9 + 2*r10]
	mov r10b, 16
	sub r10b, dil
	shrx r10d, r9d, r10d
	cmp r10d, 511
	ja .L54c70
	mov r11d, edi
	mov r9d, edx
	mov r10d, r10d
	shl r11d, 9
	or r9d, r11d
	shlx r11, rsi, rdi
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L54d50:
	mov word ptr [r14 + 2*r10], r9w
	add r10, r11
	cmp r10, 512
	jb .L54d50
	jmp .L54c70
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
	.size stbi__zbuild_huffman, . - stbi__zbuild_huffman
.endif

.ifndef FROM_C_stbi__zhuffman_decode
	.section .text.stbi__zhuffman_decode,"ax",@progbits
	.globl stbi__zhuffman_decode
	.type stbi__zhuffman_decode,@function
stbi__zhuffman_decode:
	push rbx
	mov edx, dword ptr [rdi + 16]
	cmp edx, 15
	jg .L54ded
	mov r8, qword ptr [rdi]
	mov rax, qword ptr [rdi + 8]
	cmp r8, rax
	jae .L54dcc
	mov r9d, dword ptr [rdi + 24]
	jmp .L54dba
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L54d90:
	lea r10, [r8 + 1]
	mov qword ptr [rdi], r10
	movzx ecx, byte ptr [r8]
	mov r8, r10
.L54d9e:
	movzx ecx, cl
	shlx ecx, ecx, edx
	or r9d, ecx
	lea ecx, [rdx + 8]
	mov dword ptr [rdi + 24], r9d
	mov dword ptr [rdi + 16], ecx
	cmp edx, 17
	mov edx, ecx
	jge .L54def
.L54dba:
	shrx ecx, r9d, edx
	test ecx, ecx
	jne .L54dea
	cmp r8, rax
	jb .L54d90
	xor ecx, ecx
	jmp .L54d9e
.L54dcc:
	cmp dword ptr [rdi + 20], 0
	mov eax, 4294967295
	jne .L54eeb
	add edx, 16
	mov dword ptr [rdi + 20], 1
	mov dword ptr [rdi + 16], edx
	jmp .L54ded
.L54dea:
	mov qword ptr [rdi], rax
.L54ded:
	mov ecx, edx
.L54def:
	mov edx, dword ptr [rdi + 24]
	mov eax, edx
	and eax, 511
	movzx eax, word ptr [rsi + 2*rax]
	test eax, eax
	je .L54e1a
	mov esi, eax
	and eax, 511
	shr esi, 9
	shrx edx, edx, esi
	sub ecx, esi
	mov dword ptr [rdi + 24], edx
	mov dword ptr [rdi + 16], ecx
	pop rbx
	ret
.L54e1a:
	mov eax, edx
	rol ax, 8
	mov r8d, eax
	shr eax, 4
	and r8d, 3855
	and eax, 3855
	shl r8d, 4
	or eax, r8d
	mov r8d, eax
	shr eax, 2
	and r8d, 13107
	and eax, 13107
	lea eax, [rax + 4*r8]
	mov r8d, eax
	shr eax
	and r8d, 21845
	and eax, 21845
	lea r10d, [rax + 2*r8]
	xor r8d, r8d
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L54e70:
	mov rax, r8
	inc r8
	cmp dword ptr [rsi + 4*rax + 1096], r10d
	jle .L54e70
	lea r9, [r8 + 9]
	mov eax, 4294967295
	cmp r9d, 15
	ja .L54eeb
	mov r11b, 7
	sub r11b, r8b
	shrx r11d, r10d, r11d
	movzx r10d, word ptr [rsi + 2*r8 + 1042]
	sub r11, r10
	movzx r10d, word ptr [rsi + 2*r8 + 1142]
	add r10, r11
	cmp r10d, 287
	jg .L54eeb
	movzx r11d, byte ptr [rsi + r10 + 1156]
	mov ebx, r8d
	sub ebx, r11d
	cmp ebx, -9
	jne .L54eeb
	sub ecx, r8d
	shrx eax, edx, r9d
	add ecx, -9
	mov dword ptr [rdi + 24], eax
	mov dword ptr [rdi + 16], ecx
	movzx eax, word ptr [rsi + 2*r10 + 1444]
	pop rbx
	ret
.L54eeb:
	pop rbx
	ret
	int3
	int3
	int3
	.size stbi__zhuffman_decode, . - stbi__zhuffman_decode
.endif

.ifndef FROM_C_stbi__create_png_image_raw
	.section .text.stbi__create_png_image_raw,"ax",@progbits
	.globl stbi__create_png_image_raw
	.type stbi__create_png_image_raw,@function
stbi__create_png_image_raw:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 728
	cmp dword ptr [rbp + 16], 16
	mov eax, r9d
	sete r13b
	or eax, r8d
	js .L54f5c
	mov rax, qword ptr [rdi]
	mov ebx, r8d
	mov r15d, edx
	mov r14, rsi
	mov r10d, dword ptr [rax + 8]
	test r9d, r9d
	je .L54f37
	mov eax, 2147483647
	xor edx, edx
	div r9d
	cmp eax, ebx
	jl .L54f5c
.L54f37:
	mov r8d, r9d
	shlx esi, ecx, r13d
	imul r8d, ebx
	mov eax, esi
	or eax, r8d
	js .L54f5c
	test esi, esi
	je .L54f78
	mov eax, 2147483647
	xor edx, edx
	div esi
	cmp eax, r8d
	jge .L54f78
.L54f5c:
	mov qword ptr [rdi + 24], 0
.L54f64:
	xor eax, eax
.L54f66:
	add rsp, 728
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L54f78:
	imul esi, r8d
	mov qword ptr [rbp - 456], rdi
	mov dword ptr [rbp - 128], r10d
	mov r12d, r9d
	mov dword ptr [rbp - 124], ecx
	movsxd rax, esi
	mov rdi, rax
	call qword ptr [rip + malloc_ptr]
	mov rcx, rax
	mov rax, qword ptr [rbp - 456]
	mov qword ptr [rax + 24], rcx
	xor eax, eax
	test rcx, rcx
	je .L54f66
	mov r9d, dword ptr [rbp - 128]
	mov ecx, r9d
	or ecx, ebx
	js .L54f66
	mov edi, dword ptr [rbp - 124]
	mov r8d, dword ptr [rbp + 16]
	mov esi, r12d
	test ebx, ebx
	je .L54fd9
	mov eax, 2147483647
	xor edx, edx
	div ebx
	mov ecx, eax
	xor eax, eax
	cmp ecx, r9d
	jl .L54f66
.L54fd9:
	imul r9d, ebx
	mov eax, r9d
	or eax, r8d
	mov eax, 0
	js .L54f66
	mov r10d, 0
	test r8d, r8d
	je .L55025
	mov eax, 2147483647
	xor edx, edx
	div r8d
	cmp eax, r9d
	jl .L54f64
	mov r10d, r9d
	mov eax, 0
	imul r10d, r8d
	cmp r10d, 2147483640
	jg .L54f66
.L55025:
	mov r8d, ebx
	add r10d, 7
	imul r8d, edi
	shr r10d, 3
	test esi, esi
	js .L54f64
	je .L55054
	mov eax, 2147483647
	xor edx, edx
	div esi
	mov ecx, eax
	xor eax, eax
	cmp ecx, r10d
	jb .L54f66
.L55054:
	mov eax, r10d
	mov ecx, r10d
	imul eax, esi
	xor ecx, 2147483647
	cmp ecx, eax
	jl .L54f64
	lea eax, [r10 + 1]
	imul eax, esi
	cmp eax, r15d
	ja .L54f64
	lea edi, [r10 + r10]
	mov qword ptr [rbp - 304], r9
	mov qword ptr [rbp - 232], r10
	mov r15d, r8d
	call qword ptr [rip + malloc_ptr]
	mov rsi, qword ptr [rbp - 232]
	mov r11, qword ptr [rbp - 304]
	mov edx, dword ptr [rbp - 128]
	mov ecx, dword ptr [rbp + 16]
	mov r8, rax
	mov eax, 0
	mov qword ptr [rbp - 152], r8
	test r8, r8
	je .L54f66
	test r12d, r12d
	je .L578fc
	shlx eax, r15d, r13d
	cmp ecx, 8
	mov r8d, ebx
	lea r10d, [rbx - 1]
	mov dword ptr [rbp - 48], r12d
	vmovd xmm0, ebx
	vmovdqa xmm11, xmmword ptr [rip + block_cff10]
	vmovdqa xmm5, xmmword ptr [rip + block_cfcc0]
	vpbroadcastq xmm3, qword ptr [rip + long_cfaa8]
	vpbroadcastq xmm9, qword ptr [rip + long_cfa38]
	vpbroadcastq xmm7, qword ptr [rip + long_cfa80]
	vpbroadcastq xmm6, qword ptr [rip + long_cfb38]
	vmovdqa xmm8, xmmword ptr [rip + block_cfd80]
	vmovdqa ymm13, ymmword ptr [rip + block_dbec0]
	vmovdqa ymm14, ymmword ptr [rip + block_dbea0]
	vpbroadcastb xmm15, byte ptr [rip + byte_dc308]
	vpbroadcastb ymm4, byte ptr [rip + byte_dc308]
	vpcmpeqd xmm10, xmm10, xmm10
	mov byte ptr [rbp - 58], 1
	mov qword ptr [rbp - 288], rbx
	mov dword ptr [rbp - 188], eax
	shlx eax, edx, r13d
	mov edx, 1
	cmovl r8d, esi
	lea r12, [4*r10]
	vmovd xmm1, r10d
	lea esi, [rbx + rbx - 2]
	mov qword ptr [rbp - 80], r10
	cmovge edx, eax
	lea eax, [4*rbx - 4]
	mov qword ptr [rbp - 616], r12
	mov qword ptr [rbp - 424], rsi
	imul r8d, edx
	movsxd r9, edx
	mov qword ptr [rbp - 272], rax
	sub rax, r12
	vpbroadcastd xmm0, xmm0
	mov qword ptr [rbp - 168], rdx
	mov qword ptr [rbp - 608], rax
	vpslld xmm0, xmm0, 2
	vpaddd xmm0, xmm0, xmmword ptr [rip + block_cfc40]
	vpslld xmm1, xmm1, 2
	mov qword ptr [rbp - 88], r9
	vpbroadcastd xmm1, xmm1
	movsxd r15, r8d
	mov qword ptr [rbp - 120], r8
	mov r13, r15
	mov qword ptr [rbp - 752], r15
	sub r13, r9
	cmp r13, 16
	mov qword ptr [rbp - 72], r13
	setb al
	cmp r9d, 128
	setb cl
	or cl, al
	mov rax, r13
	vpminud xmm2, xmm1, xmm0
	and rax, -128
	mov byte ptr [rbp - 57], cl
	vpxor xmm1, xmm1, xmm2
	vpbroadcastq xmm2, qword ptr [rip + long_cfa88]
	mov qword ptr [rbp - 184], rax
	mov rax, r13
	and rax, -16
	mov qword ptr [rbp - 136], rax
	mov eax, edx
	and edx, 2147483632
	and eax, 2147483520
	mov qword ptr [rbp - 416], rdx
	mov rdx, r12
	mov qword ptr [rbp - 432], rax
	mov rax, r13
	mov eax, r8d
	and r8d, 2147483632
	and r13, -32
	and eax, 2147483520
	mov qword ptr [rbp - 696], r8
	mov qword ptr [rbp - 176], r13
	mov qword ptr [rbp - 392], rax
	mov eax, ebx
	mov r8d, eax
	mov edi, eax
	mov qword ptr [rbp - 200], rax
	mov eax, r11d
	mov ecx, eax
	mov r13d, eax
	and r8d, -8
	and edi, -16
	mov qword ptr [rbp - 440], rax
	and ecx, -64
	and r13d, -8
	cmp r10d, 1073741824
	mov qword ptr [rbp - 248], rdi
	mov qword ptr [rbp - 344], r8
	setae al
	neg r12
	vptest xmm1, xmm1
	mov qword ptr [rbp - 216], rcx
	lea rcx, [r10 + 1]
	vpbroadcastq xmm1, qword ptr [rip + long_cfab8]
	mov qword ptr [rbp - 584], r13
	mov qword ptr [rbp - 264], r12
	mov r12d, ecx
	mov qword ptr [rbp - 160], rcx
	setne dl
	and r12d, -16
	or dl, al
	mov eax, ecx
	mov qword ptr [rbp - 376], r12
	mov byte ptr [rbp - 98], dl
	and eax, -32
	mov rdx, r10
	sub rdx, rax
	mov qword ptr [rbp - 256], rax
	mov rax, r10
	sub rax, r12
	mov qword ptr [rbp - 488], rdx
	mov qword ptr [rbp - 368], rax
	lea eax, [rbx + rbx - 1]
	cmp esi, eax
	seta al
	cmp esi, esi
	seta dl
	neg r12
	or dl, al
	mov eax, dword ptr [rbp - 48]
	mov qword ptr [rbp - 360], r12
	mov byte ptr [rbp - 97], dl
	mov qword ptr [rbp - 768], rax
	lea eax, [r11 - 1]
	lea r11, [r10 + r10]
	lea rdx, [rax + rax + 2]
	neg r11
	mov qword ptr [rbp - 656], rdx
	mov rdx, qword ptr [rbp - 152]
	mov qword ptr [rbp - 400], r11
	mov r11, qword ptr [rbp - 136]
	lea rax, [rdx + 2*rax + 2]
	mov qword ptr [rbp - 688], rax
	mov rax, rcx
	and ecx, -128
	mov rax, r10
	sub rax, rcx
	mov qword ptr [rbp - 336], rcx
	neg rcx
	mov qword ptr [rbp - 504], rax
	mov rax, r11
	mov qword ptr [rbp - 560], rcx
	vpextrd ecx, xmm0, 3
	vmovdqa xmm0, xmmword ptr [rip + block_cfe70]
	add r11, r9
	neg rax
	mov qword ptr [rbp - 208], r11
	lea r11, [8*r8]
	mov qword ptr [rbp - 408], rax
	mov rax, rdx
	mov qword ptr [rbp - 680], rcx
	mov qword ptr [rbp - 552], r11
	lea r11, [r14 + r9 + 1]
	sub rax, r9
	mov qword ptr [rbp - 224], rax
	lea rax, [r10 + 2*r10]
	lea r12, [rdx + rax + 3]
	mov qword ptr [rbp - 600], r12
	lea r12, [rdx + 2*rax + 6]
	mov qword ptr [rbp - 632], r12
	lea r12, [rdx + rax - 93]
	lea rax, [rdx + rax - 45]
	mov qword ptr [rbp - 528], rax
	movsxd rax, dword ptr [rbp + 16]
	mov qword ptr [rbp - 496], r12
	xor r12d, r12d
	mov qword ptr [rbp - 720], rax
	lea rax, [rsi + 1]
	mov rsi, qword ptr [rbp - 232]
	mov qword ptr [rbp - 672], rax
	lea rax, [rcx + 1]
	mov qword ptr [rbp - 664], rax
	lea rax, [rcx + 2]
	mov qword ptr [rbp - 648], rax
	mov rax, rcx
	lea rax, [rcx + 3]
	mov rcx, qword ptr [rbp - 184]
	mov qword ptr [rbp - 640], rax
	lea rax, [rdx + 2*r10 + 2]
	mov qword ptr [rbp - 624], rax
	lea rax, [8*r10]
	mov qword ptr [rbp - 592], rax
	lea rax, [rcx + r9]
	mov rcx, qword ptr [rbp - 176]
	mov qword ptr [rbp - 384], rax
	lea rax, [rcx + r9]
	lea rcx, [rdi + rdi]
	lea rdi, [4*rdi]
	mov qword ptr [rbp - 464], rdi
	lea rdi, [r13 + r13]
	mov qword ptr [rbp - 352], rax
	lea rax, [r8 + r8]
	mov qword ptr [rbp - 472], rcx
	lea rcx, [4*r8]
	lea r8, [r15 + 1]
	lea r13, [r14 + 1]
	mov qword ptr [rbp - 576], rdi
	lea rdi, [rdx + r9]
	mov qword ptr [rbp - 520], rax
	lea rax, [rax + 2*rax]
	mov qword ptr [rbp - 760], r8
	lea r8, [rdx + 2]
	mov qword ptr [rbp - 512], rcx
	lea rcx, [rdx + 96]
	mov qword ptr [rbp - 296], rdi
	lea rdi, [r10 + rdx - 31]
	mov qword ptr [rbp - 544], rax
	mov rax, qword ptr [rbp - 216]
	mov qword ptr [rbp - 704], r8
	lea r8, [r10 + rdx - 15]
	mov qword ptr [rbp - 144], rcx
	lea rcx, [r9 + r14 + 97]
	lea r9d, [rbx + rbx - 194]
	xor edx, edx
	mov qword ptr [rbp - 536], rdi
	lea rdi, [4*r10 + 4]
	mov qword ptr [rbp - 568], r8
	lea r8, [r10 + 2*r10 + 2]
	mov dword ptr [rbp - 324], r9d
	mov qword ptr [rbp - 744], rdi
	mov rdi, qword ptr [rbp - 272]
	mov qword ptr [rbp - 712], r8
	add rax, rax
	mov qword ptr [rbp - 480], rax
	lea r10, [rdi + 1]
	lea rax, [rdi + 3]
	mov qword ptr [rbp - 728], rax
	mov qword ptr [rbp - 736], r10
	jmp .L55681
.L555a3:
	mov rsi, qword ptr [rbp - 48]
	vzeroupper
	call qword ptr [rip + memcpy_ptr]
	vpbroadcastb ymm4, byte ptr [rip + byte_dc308]
	vmovdqa xmm0, xmmword ptr [rip + block_cfe70]
	vpbroadcastq xmm6, qword ptr [rip + long_cfb38]
	vpbroadcastq xmm7, qword ptr [rip + long_cfa80]
	vpbroadcastq xmm1, qword ptr [rip + long_cfab8]
	vpbroadcastq xmm9, qword ptr [rip + long_cfa38]
	vpbroadcastb xmm15, byte ptr [rip + byte_dc308]
	vpbroadcastq xmm2, qword ptr [rip + long_cfa88]
	vmovdqa ymm14, ymmword ptr [rip + block_dbea0]
	vpbroadcastq xmm3, qword ptr [rip + long_cfaa8]
	vmovdqa ymm13, ymmword ptr [rip + block_dbec0]
	vmovdqa xmm5, xmmword ptr [rip + block_cfcc0]
	vmovdqa xmm8, xmmword ptr [rip + block_cfd80]
	vmovdqa xmm11, xmmword ptr [rip + block_cff10]
	mov r11, qword ptr [rbp - 96]
	vpcmpeqd xmm10, xmm10, xmm10
.L55631:
	mov rdx, qword ptr [rbp - 320]
	mov rax, qword ptr [rbp - 760]
	mov rcx, qword ptr [rbp - 312]
	mov r14, qword ptr [rbp - 240]
	mov r15, qword ptr [rbp - 752]
	add r12d, dword ptr [rbp - 188]
	inc byte ptr [rbp - 58]
	mov rsi, qword ptr [rbp - 232]
	add r14, r15
	inc rdx
	add rcx, rax
	add r11, rax
	add r13, rax
	cmp rdx, qword ptr [rbp - 768]
	je .L578fc
.L55681:
	movzx r10d, byte ptr [r14]
	cmp r10, 4
	ja .L57916
	mov qword ptr [rbp - 96], r11
	mov qword ptr [rbp - 312], rcx
	test rdx, rdx
	jne .L556ab
	lea rax, [rip + data_dd11c]
	movzx r10d, byte ptr [r10 + rax]
.L556ab:
	mov rax, qword ptr [rbp - 152]
	mov qword ptr [rbp - 320], rdx
	and edx, 1
	lea rcx, [r14 + 1]
	neg edx
	mov qword ptr [rbp - 240], rcx
	and edx, esi
	mov qword ptr [rbp - 56], rdx
	add rax, rdx
	mov rdx, qword ptr [rbp - 456]
	mov qword ptr [rbp - 48], rax
	mov rax, qword ptr [rdx + 24]
	mov qword ptr [rbp - 112], rax
	cmp r10b, 5
	ja .L5653f
	movzx esi, byte ptr [rbp - 58]
	mov rcx, qword ptr [rbp - 232]
	mov r8, qword ptr [rbp - 320]
	not r8d
	mov rdx, qword ptr [rbp - 144]
	movzx r10d, r10b
	mov rax, qword ptr [rbp - 152]
	and r8d, 1
	and esi, 1
	imul r8d, ecx
	imul esi, ecx
	lea rcx, [rip + jpt_55745]
	movsxd r10, dword ptr [rcx + 4*r10]
	lea r9, [rdx + rsi]
	mov rdx, qword ptr [rbp - 296]
	lea r11, [rax + rsi]
	add r10, rcx
	lea rdi, [rdx + rsi]
	jmp r10
	mov rdi, qword ptr [rbp - 48]
	mov rsi, qword ptr [rbp - 240]
	mov rdx, r15
	vzeroupper
	call qword ptr [rip + memcpy_ptr]
	vpbroadcastb ymm4, byte ptr [rip + byte_dc308]
	vmovdqa xmm0, xmmword ptr [rip + block_cfe70]
	vpbroadcastq xmm6, qword ptr [rip + long_cfb38]
	vpbroadcastq xmm7, qword ptr [rip + long_cfa80]
	vpbroadcastq xmm1, qword ptr [rip + long_cfab8]
	vpbroadcastq xmm9, qword ptr [rip + long_cfa38]
	vpbroadcastb xmm15, byte ptr [rip + byte_dc308]
	vpbroadcastq xmm2, qword ptr [rip + long_cfa88]
	vmovdqa ymm14, ymmword ptr [rip + block_dbea0]
	vpbroadcastq xmm3, qword ptr [rip + long_cfaa8]
	vmovdqa ymm13, ymmword ptr [rip + block_dbec0]
	vmovdqa xmm5, xmmword ptr [rip + block_cfcc0]
	vmovdqa xmm8, xmmword ptr [rip + block_cfd80]
	vmovdqa xmm11, xmmword ptr [rip + block_cff10]
	vpcmpeqd xmm10, xmm10, xmm10
	jmp .L5653f
	mov rcx, qword ptr [rbp - 168]
	mov rdx, qword ptr [rbp - 432]
	mov rax, qword ptr [rbp - 48]
	mov qword ptr [rbp - 280], rsi
	test ecx, ecx
	jle .L55bb8
	cmp ecx, 16
	jb .L55a79
	mov rax, qword ptr [rbp - 56]
	mov rsi, r11
	mov r10d, 0
	mov r11, rsi
	sub rax, r8
	cmp rax, 128
	mov rax, qword ptr [rbp - 48]
	jb .L55ba2
	cmp ecx, 128
	jae .L55a81
	xor r9d, r9d
	jmp .L55b6f
	cmp dword ptr [rbp - 120], 0
	jle .L5653f
	cmp dword ptr [rbp - 120], 16
	mov rdx, r11
	jb .L55e23
	mov rdi, qword ptr [rbp - 56]
	mov esi, 0
	sub rdi, r8
	mov r8, rdx
	cmp rdi, 128
	jb .L55f5f
	cmp dword ptr [rbp - 120], 128
	jae .L55e2d
	xor edi, edi
	mov r8, rdx
	jmp .L55f24
	mov rcx, qword ptr [rbp - 168]
	mov rdx, qword ptr [rbp - 432]
	mov rax, qword ptr [rbp - 48]
	mov r14, rsi
	test ecx, ecx
	jle .L560ee
	cmp ecx, 16
	jb .L55f7f
	mov rax, qword ptr [rbp - 56]
	mov rsi, r11
	mov r10d, 0
	mov r11, rsi
	sub rax, r8
	cmp rax, 128
	mov rax, qword ptr [rbp - 48]
	jb .L560d5
	cmp ecx, 128
	jae .L55f87
	xor r9d, r9d
	jmp .L56099
	mov rdi, qword ptr [rbp - 48]
	mov rsi, qword ptr [rbp - 240]
	mov rdx, qword ptr [rbp - 88]
	vzeroupper
	call qword ptr [rip + memcpy_ptr]
	vpbroadcastb ymm4, byte ptr [rip + byte_dc308]
	vmovdqa xmm0, xmmword ptr [rip + block_cfe70]
	vpbroadcastq xmm6, qword ptr [rip + long_cfb38]
	vpbroadcastq xmm7, qword ptr [rip + long_cfa80]
	vpbroadcastq xmm1, qword ptr [rip + long_cfab8]
	vpbroadcastq xmm9, qword ptr [rip + long_cfa38]
	vpbroadcastb xmm15, byte ptr [rip + byte_dc308]
	vpbroadcastq xmm2, qword ptr [rip + long_cfa88]
	vmovdqa ymm14, ymmword ptr [rip + block_dbea0]
	vpbroadcastq xmm3, qword ptr [rip + long_cfaa8]
	vmovdqa ymm13, ymmword ptr [rip + block_dbec0]
	vmovdqa xmm5, xmmword ptr [rip + block_cfcc0]
	vmovdqa xmm8, xmmword ptr [rip + block_cfd80]
	vmovdqa xmm11, xmmword ptr [rip + block_cff10]
	mov rax, qword ptr [rbp - 120]
	vpcmpeqd xmm10, xmm10, xmm10
	cmp dword ptr [rbp - 168], eax
	jge .L5653f
	cmp byte ptr [rbp - 57], 0
	mov rsi, qword ptr [rbp - 88]
	jne .L56368
	cmp qword ptr [rbp - 72], 128
	jae .L5620e
	xor eax, eax
	jmp .L5630b
	mov rdi, qword ptr [rbp - 48]
	mov rsi, qword ptr [rbp - 240]
	mov rdx, qword ptr [rbp - 88]
	vzeroupper
	call qword ptr [rip + memcpy_ptr]
	vpbroadcastb ymm4, byte ptr [rip + byte_dc308]
	vmovdqa xmm0, xmmword ptr [rip + block_cfe70]
	vpbroadcastq xmm6, qword ptr [rip + long_cfb38]
	vpbroadcastq xmm7, qword ptr [rip + long_cfa80]
	vpbroadcastq xmm1, qword ptr [rip + long_cfab8]
	vpbroadcastq xmm9, qword ptr [rip + long_cfa38]
	vpbroadcastb xmm15, byte ptr [rip + byte_dc308]
	vpbroadcastq xmm2, qword ptr [rip + long_cfa88]
	vmovdqa ymm14, ymmword ptr [rip + block_dbea0]
	vpbroadcastq xmm3, qword ptr [rip + long_cfaa8]
	vmovdqa ymm13, ymmword ptr [rip + block_dbec0]
	vmovdqa xmm5, xmmword ptr [rip + block_cfcc0]
	vmovdqa xmm8, xmmword ptr [rip + block_cfd80]
	vmovdqa xmm11, xmmword ptr [rip + block_cff10]
	mov rax, qword ptr [rbp - 120]
	vpcmpeqd xmm10, xmm10, xmm10
	cmp dword ptr [rbp - 168], eax
	jge .L5653f
	cmp byte ptr [rbp - 57], 0
	mov rsi, qword ptr [rbp - 88]
	jne .L56517
	cmp qword ptr [rbp - 72], 128
	jae .L56394
	xor eax, eax
	jmp .L564b5
.L55a79:
	xor r10d, r10d
	jmp .L55ba2
.L55a81:
	mov r10, qword ptr [rbp - 144]
	mov rax, qword ptr [rbp - 56]
	vmovdqa xmm5, xmm6
	vmovdqa xmm10, xmm7
	vmovdqa ymm6, ymm13
	vmovdqa ymm13, ymm14
	vmovdqa xmm14, xmm8
	vmovdqa xmm7, xmm9
	vmovdqa xmm12, xmm11
	vmovdqa xmm8, xmm1
	vmovdqa xmm9, xmm2
	vmovdqa xmm11, xmm3
	xor r11d, r11d
	add r10, rax
.L55abd:
	vmovdqu ymm0, ymmword ptr [r9 + r11 - 96]
	vmovdqu ymm1, ymmword ptr [r9 + r11 - 64]
	vmovdqu ymm2, ymmword ptr [r9 + r11 - 32]
	vmovdqu ymm3, ymmword ptr [r9 + r11]
	vpaddb ymm0, ymm0, ymmword ptr [r14 + r11 + 1]
	vpaddb ymm1, ymm1, ymmword ptr [r14 + r11 + 33]
	vpaddb ymm2, ymm2, ymmword ptr [r14 + r11 + 65]
	vpaddb ymm3, ymm3, ymmword ptr [r14 + r11 + 97]
	vmovdqu ymmword ptr [r10 + r11 - 96], ymm0
	vmovdqu ymmword ptr [r10 + r11 - 64], ymm1
	vmovdqu ymmword ptr [r10 + r11 - 32], ymm2
	vmovdqu ymmword ptr [r10 + r11], ymm3
	sub r11, -128
	cmp rdx, r11
	jne .L55abd
	vmovdqa xmm1, xmm8
	vmovdqa xmm8, xmm14
	vmovdqa ymm14, ymm13
	vmovdqa ymm13, ymm6
	vmovdqa xmm6, xmm5
	vmovdqa xmm5, xmmword ptr [rip + block_cfcc0]
	vmovdqa xmm0, xmmword ptr [rip + block_cfe70]
	mov rax, qword ptr [rbp - 48]
	vmovdqa xmm3, xmm11
	vmovdqa xmm2, xmm9
	vmovdqa xmm9, xmm7
	vmovdqa xmm7, xmm10
	vmovdqa xmm11, xmm12
	vpcmpeqd xmm10, xmm10, xmm10
	mov r11, rsi
	cmp rdx, rcx
	je .L55bb8
	mov r9, rdx
	mov r10, rdx
	test cl, 112
	je .L55ba2
.L55b6f:
	mov rdx, qword ptr [rbp - 416]
	vmovdqa xmm12, xmm0
.L55b7a:
	vmovdqu xmm0, xmmword ptr [r11 + r9]
	vpaddb xmm0, xmm0, xmmword ptr [r14 + r9 + 1]
	vmovdqu xmmword ptr [rax + r9], xmm0
	add r9, 16
	cmp rdx, r9
	jne .L55b7a
	mov r10, rdx
	vmovdqa xmm0, xmm12
	cmp rdx, rcx
	je .L55bb8
.L55ba2:
	movzx r9d, byte ptr [r11 + r10]
	add r9b, byte ptr [r14 + r10 + 1]
	mov byte ptr [rax + r10], r9b
	inc r10
	cmp rcx, r10
	jne .L55ba2
.L55bb8:
	mov rbx, qword ptr [rbp - 280]
	cmp ecx, dword ptr [rbp - 120]
	jge .L5653f
	cmp qword ptr [rbp - 72], 16
	mov r9, qword ptr [rbp - 88]
	mov rsi, r11
	mov qword ptr [rbp - 448], r12
	jae .L55c63
.L55be1:
	mov rcx, qword ptr [rbp - 224]
	mov rax, qword ptr [rbp - 56]
	mov r10, qword ptr [rbp - 48]
	mov r8, r15
	mov r11, r13
	add rbx, rcx
	lea rdi, [rcx + rax]
.L55bfd:
	mov rax, r13
	movzx r13d, byte ptr [rbx + r9]
	movzx r14d, byte ptr [rdi + r9]
	movzx r12d, byte ptr [rsi + r9]
	lea ecx, [r13 + 2*r13]
	sub ecx, r12d
	sub ecx, r14d
	cmp r14d, r12d
	mov edx, r12d
	cmovg r12d, r14d
	cmovl edx, r14d
	cmp r12d, ecx
	cmovle r13d, edx
	cmp ecx, edx
	cmovle r13d, r12d
	add r13b, byte ptr [r11 + r9]
	mov r12, qword ptr [rbp - 448]
	inc rdi
	inc rbx
	inc r11
	inc rsi
	dec r8
	mov byte ptr [r10 + r9], r13b
	mov r13, rax
	inc r10
	cmp r9, r8
	jne .L55bfd
	jmp .L5653f
.L55c63:
	cmp dword ptr [rbp - 168], 32
	mov r9, qword ptr [rbp - 88]
	jb .L55be1
	mov r10, qword ptr [rbp - 56]
	mov r9, qword ptr [rbp - 88]
	sub r10, r8
	cmp r10, 32
	jb .L55be1
	mov r9, qword ptr [rbp - 88]
	mov rax, qword ptr [rbp - 56]
	lea r10, [r9 + rax]
	sub r10, r8
	cmp r10, 32
	jb .L55be1
	cmp qword ptr [rbp - 72], 32
	mov rdx, rsi
	jae .L56c16
	xor r8d, r8d
	mov rsi, rdx
.L55cb6:
	mov rcx, qword ptr [rbp - 296]
	mov rax, qword ptr [rbp - 56]
	mov r10, qword ptr [rbp - 96]
	mov r11, qword ptr [rbp - 136]
	mov r12, qword ptr [rbp - 48]
	vmovdqa xmm12, xmm9
	lea r9, [rcx + rax]
.L55cd9:
	vpmovzxbd ymm5, qword ptr [rsi + r8 + 8]
	vpbroadcastd ymm6, dword ptr [rip + int_da7d8]
	vpmovzxbd ymm4, qword ptr [rsi + r8]
	vpmovzxbd ymm1, qword ptr [r12 + r8 + 8]
	vpmovzxbd ymm3, qword ptr [rdi + r8 + 8]
	vpmovzxbd ymm0, qword ptr [r12 + r8]
	vpmovzxbd ymm2, qword ptr [rdi + r8]
	add r12, 16
	add rsi, 16
	add r11, -16
	add rdi, 16
	vpmaddwd ymm7, ymm5, ymm6
	vpmaddwd ymm6, ymm4, ymm6
	vpaddd ymm8, ymm3, ymm1
	vpminsd ymm9, ymm0, ymm2
	vpsubd ymm7, ymm7, ymm8
	vpaddd ymm8, ymm2, ymm0
	vpmaxsd ymm0, ymm0, ymm2
	vpsubd ymm6, ymm6, ymm8
	vpminsd ymm8, ymm1, ymm3
	vpmaxsd ymm1, ymm1, ymm3
	vpcmpgtd ymm3, ymm0, ymm6
	vpcmpgtd ymm2, ymm1, ymm7
	vpcmpgtd ymm6, ymm6, ymm9
	vblendvps ymm3, ymm9, ymm4, ymm3
	vblendvps ymm2, ymm8, ymm5, ymm2
	vpcmpgtd ymm5, ymm7, ymm8
	vblendvps ymm1, ymm1, ymm2, ymm5
	vblendvps ymm0, ymm0, ymm3, ymm6
	vpackusdw ymm0, ymm0, ymm1
	vextracti128 xmm1, ymm0, 1
	vpackuswb xmm0, xmm0, xmm1
	vpshufd xmm0, xmm0, 216
	vpaddb xmm0, xmm0, xmmword ptr [r10 + r8]
	add r10, 16
	vmovdqu xmmword ptr [r9 + r8], xmm0
	add r9, 16
	cmp r8, r11
	jne .L55cd9
	vpbroadcastq xmm1, qword ptr [rip + long_cfab8]
	vpbroadcastq xmm7, qword ptr [rip + long_cfa80]
	vpbroadcastq xmm6, qword ptr [rip + long_cfb38]
	vmovdqa xmm0, xmmword ptr [rip + block_cfe70]
	vpbroadcastb ymm4, byte ptr [rip + byte_dc308]
	vmovdqa xmm5, xmmword ptr [rip + block_cfcc0]
	vpbroadcastq xmm3, qword ptr [rip + long_cfaa8]
	vpbroadcastq xmm2, qword ptr [rip + long_cfa88]
	vmovdqa xmm8, xmmword ptr [rip + block_cfd80]
	mov r9, qword ptr [rbp - 208]
	mov rcx, qword ptr [rbp - 136]
	mov r12, qword ptr [rbp - 448]
	mov rbx, qword ptr [rbp - 280]
	vmovdqa xmm9, xmm12
	mov rsi, rdx
	cmp qword ptr [rbp - 72], rcx
	jne .L55be1
	jmp .L5653f
.L55e23:
	xor esi, esi
	mov r8, rdx
	jmp .L55f5f
.L55e2d:
	mov rcx, qword ptr [rbp - 144]
	mov rax, qword ptr [rbp - 56]
	vmovdqa xmm5, xmm6
	vmovdqa xmm10, xmm7
	vmovdqa ymm6, ymm13
	vmovdqa ymm13, ymm14
	vmovdqa xmm14, xmm8
	vmovdqa xmm7, xmm9
	vmovdqa xmm12, xmm11
	vmovdqa xmm8, xmm1
	vmovdqa xmm9, xmm2
	vmovdqa xmm11, xmm3
	xor edi, edi
	lea rsi, [rcx + rax]
	mov rcx, qword ptr [rbp - 392]
.L55e70:
	vmovdqu ymm0, ymmword ptr [r9 + rdi - 96]
	vmovdqu ymm1, ymmword ptr [r9 + rdi - 64]
	vmovdqu ymm2, ymmword ptr [r9 + rdi - 32]
	vmovdqu ymm3, ymmword ptr [r9 + rdi]
	vpaddb ymm0, ymm0, ymmword ptr [r13 + rdi]
	vpaddb ymm1, ymm1, ymmword ptr [r13 + rdi + 32]
	vpaddb ymm2, ymm2, ymmword ptr [r13 + rdi + 64]
	vpaddb ymm3, ymm3, ymmword ptr [r13 + rdi + 96]
	vmovdqu ymmword ptr [rsi + rdi - 96], ymm0
	vmovdqu ymmword ptr [rsi + rdi - 64], ymm1
	vmovdqu ymmword ptr [rsi + rdi - 32], ymm2
	vmovdqu ymmword ptr [rsi + rdi], ymm3
	sub rdi, -128
	cmp rcx, rdi
	jne .L55e70
	vmovdqa xmm1, xmm8
	vmovdqa xmm8, xmm14
	vmovdqa ymm14, ymm13
	vmovdqa ymm13, ymm6
	vmovdqa xmm6, xmm5
	vmovdqa xmm5, xmmword ptr [rip + block_cfcc0]
	vmovdqa xmm0, xmmword ptr [rip + block_cfe70]
	vmovdqa xmm3, xmm11
	vmovdqa xmm2, xmm9
	vmovdqa xmm9, xmm7
	vmovdqa xmm7, xmm10
	vmovdqa xmm11, xmm12
	vpcmpeqd xmm10, xmm10, xmm10
	cmp rcx, qword ptr [rbp - 120]
	je .L5653f
	mov rsi, qword ptr [rbp - 392]
	test byte ptr [rbp - 120], 112
	mov r8, rdx
	mov rdi, rsi
	je .L55f5f
.L55f24:
	mov rcx, qword ptr [rbp - 696]
	mov rax, qword ptr [rbp - 48]
	vmovdqa xmm12, xmm0
.L55f33:
	vmovdqu xmm0, xmmword ptr [r8 + rdi]
	vpaddb xmm0, xmm0, xmmword ptr [r13 + rdi]
	vmovdqu xmmword ptr [rax + rdi], xmm0
	add rdi, 16
	cmp rcx, rdi
	jne .L55f33
	mov rsi, rcx
	vmovdqa xmm0, xmm12
	cmp rcx, qword ptr [rbp - 120]
	je .L5653f
.L55f5f:
	movzx edi, byte ptr [r8 + rsi]
	add dil, byte ptr [r13 + rsi]
	mov rax, qword ptr [rbp - 48]
	mov byte ptr [rax + rsi], dil
	inc rsi
	cmp qword ptr [rbp - 120], rsi
	jne .L55f5f
	jmp .L5653f
.L55f7f:
	xor r10d, r10d
	jmp .L560d5
.L55f87:
	mov r10, qword ptr [rbp - 144]
	mov rax, qword ptr [rbp - 56]
	vmovdqa xmm5, xmm6
	vmovdqa xmm10, xmm7
	vmovdqa ymm6, ymm13
	vmovdqa ymm13, ymm14
	vmovdqa xmm14, xmm8
	vmovdqa xmm7, xmm9
	vmovdqa xmm12, xmm11
	vmovdqa xmm8, xmm1
	vmovdqa xmm9, xmm2
	vmovdqa xmm11, xmm3
	xor r11d, r11d
	add r10, rax
.L55fc3:
	vmovdqu ymm0, ymmword ptr [r9 + r11 - 96]
	vmovdqu ymm1, ymmword ptr [r9 + r11 - 64]
	vmovdqu ymm2, ymmword ptr [r9 + r11 - 32]
	vmovdqu ymm3, ymmword ptr [r9 + r11]
	vpsrlw ymm0, ymm0, 1
	vpsrlw ymm1, ymm1, 1
	vpsrlw ymm2, ymm2, 1
	vpsrlw ymm3, ymm3, 1
	vpand ymm0, ymm0, ymm4
	vpand ymm1, ymm1, ymm4
	vpand ymm2, ymm2, ymm4
	vpand ymm3, ymm3, ymm4
	vpaddb ymm0, ymm0, ymmword ptr [r13 + r11]
	vpaddb ymm1, ymm1, ymmword ptr [r13 + r11 + 32]
	vpaddb ymm2, ymm2, ymmword ptr [r13 + r11 + 64]
	vpaddb ymm3, ymm3, ymmword ptr [r13 + r11 + 96]
	vmovdqu ymmword ptr [r10 + r11 - 96], ymm0
	vmovdqu ymmword ptr [r10 + r11 - 64], ymm1
	vmovdqu ymmword ptr [r10 + r11 - 32], ymm2
	vmovdqu ymmword ptr [r10 + r11], ymm3
	sub r11, -128
	cmp rdx, r11
	jne .L55fc3
	vmovdqa xmm1, xmm8
	vmovdqa xmm8, xmm14
	vmovdqa ymm14, ymm13
	vmovdqa ymm13, ymm6
	vmovdqa xmm6, xmm5
	vmovdqa xmm5, xmmword ptr [rip + block_cfcc0]
	vmovdqa xmm0, xmmword ptr [rip + block_cfe70]
	mov rax, qword ptr [rbp - 48]
	vmovdqa xmm3, xmm11
	vmovdqa xmm2, xmm9
	vmovdqa xmm9, xmm7
	vmovdqa xmm7, xmm10
	vmovdqa xmm11, xmm12
	vpcmpeqd xmm10, xmm10, xmm10
	mov r11, rsi
	cmp rdx, rcx
	je .L560ee
	mov r9, rdx
	mov r10, rdx
	test cl, 112
	je .L560d5
.L56099:
	mov rdx, qword ptr [rbp - 416]
	vmovdqa xmm12, xmm0
.L560a4:
	vmovdqu xmm0, xmmword ptr [r11 + r9]
	vpsrlw xmm0, xmm0, 1
	vpand xmm0, xmm15, xmm0
	vpaddb xmm0, xmm0, xmmword ptr [r13 + r9]
	vmovdqu xmmword ptr [rax + r9], xmm0
	add r9, 16
	cmp rdx, r9
	jne .L560a4
	mov r10, rdx
	vmovdqa xmm0, xmm12
	cmp rdx, rcx
	je .L560ee
.L560d5:
	movzx r9d, byte ptr [r11 + r10]
	shr r9b
	add r9b, byte ptr [r13 + r10]
	mov byte ptr [rax + r10], r9b
	inc r10
	cmp rcx, r10
	jne .L560d5
.L560ee:
	cmp ecx, dword ptr [rbp - 120]
	jge .L5653f
	cmp qword ptr [rbp - 72], 16
	mov r9, qword ptr [rbp - 88]
	jae .L5613b
.L56102:
	mov rcx, qword ptr [rbp - 224]
	mov rax, qword ptr [rbp - 56]
	lea rsi, [rcx + rax]
.L56111:
	movzx edi, byte ptr [r11 + r9]
	movzx r8d, byte ptr [rsi + r9]
	mov rax, qword ptr [rbp - 48]
	add r8d, edi
	shr r8d
	add r8b, byte ptr [r13 + r9]
	mov byte ptr [rax + r9], r8b
	inc r9
	cmp r15, r9
	jne .L56111
	jmp .L5653f
.L5613b:
	mov r10, qword ptr [rbp - 56]
	mov r9, qword ptr [rbp - 88]
	sub r10, r8
	cmp r10, 32
	jb .L56102
	cmp dword ptr [rbp - 168], 32
	mov r9, qword ptr [rbp - 88]
	jb .L56102
	cmp qword ptr [rbp - 72], 32
	mov rsi, r11
	jae .L56df7
	xor edi, edi
.L56169:
	mov rcx, qword ptr [rbp - 296]
	mov rax, qword ptr [rbp - 56]
	mov r9, qword ptr [rbp - 96]
	mov r10, qword ptr [rbp - 136]
	mov r11, qword ptr [rbp - 48]
	vmovdqa xmm12, xmm6
	vmovdqa xmm6, xmm7
	vmovdqa xmm7, xmm1
	add r14, rcx
	lea r8, [rcx + rax]
.L56196:
	vpmovzxbw ymm0, xmmword ptr [r14 + rdi]
	vpmovzxbw ymm1, xmmword ptr [r11 + rdi]
	add r11, 16
	add r10, -16
	add r14, 16
	vpaddw ymm0, ymm1, ymm0
	vpsrlw ymm0, ymm0, 1
	vextracti128 xmm1, ymm0, 1
	vpackuswb xmm0, xmm0, xmm1
	vpaddb xmm0, xmm0, xmmword ptr [r9 + rdi]
	add r9, 16
	vmovdqu xmmword ptr [r8 + rdi], xmm0
	add r8, 16
	cmp rdi, r10
	jne .L56196
	vmovdqa xmm0, xmmword ptr [rip + block_cfe70]
	mov r9, qword ptr [rbp - 208]
	mov rcx, qword ptr [rbp - 136]
	vmovdqa xmm1, xmm7
	vmovdqa xmm7, xmm6
	vmovdqa xmm6, xmm12
	mov r11, rsi
	cmp qword ptr [rbp - 72], rcx
	jne .L56102
	jmp .L5653f
.L5620e:
	mov rax, qword ptr [rbp - 144]
	mov rcx, qword ptr [rbp - 56]
	mov rdx, qword ptr [rbp - 312]
	vmovdqa xmm5, xmm6
	vmovdqa xmm10, xmm7
	vmovdqa ymm6, ymm13
	vmovdqa ymm13, ymm14
	vmovdqa xmm14, xmm8
	vmovdqa xmm7, xmm9
	vmovdqa xmm12, xmm11
	vmovdqa xmm8, xmm1
	vmovdqa xmm9, xmm2
	vmovdqa xmm11, xmm3
	xor edi, edi
	add rax, rcx
	mov rcx, qword ptr [rbp - 88]
	lea rsi, [rax + rcx]
	mov rcx, qword ptr [rbp - 184]
.L5625f:
	vmovdqu ymm0, ymmword ptr [rax + rdi - 96]
	vmovdqu ymm1, ymmword ptr [rax + rdi - 64]
	vmovdqu ymm2, ymmword ptr [rax + rdi - 32]
	vmovdqu ymm3, ymmword ptr [rax + rdi]
	vpaddb ymm0, ymm0, ymmword ptr [rdx + rdi - 96]
	vpaddb ymm1, ymm1, ymmword ptr [rdx + rdi - 64]
	vpaddb ymm2, ymm2, ymmword ptr [rdx + rdi - 32]
	vpaddb ymm3, ymm3, ymmword ptr [rdx + rdi]
	vmovdqu ymmword ptr [rsi + rdi - 96], ymm0
	vmovdqu ymmword ptr [rsi + rdi - 64], ymm1
	vmovdqu ymmword ptr [rsi + rdi - 32], ymm2
	vmovdqu ymmword ptr [rsi + rdi], ymm3
	sub rdi, -128
	cmp rcx, rdi
	jne .L5625f
	vmovdqa xmm1, xmm8
	vmovdqa xmm8, xmm14
	vmovdqa ymm14, ymm13
	vmovdqa ymm13, ymm6
	vmovdqa xmm6, xmm5
	vmovdqa xmm5, xmmword ptr [rip + block_cfcc0]
	vmovdqa xmm0, xmmword ptr [rip + block_cfe70]
	vmovdqa xmm3, xmm11
	vmovdqa xmm2, xmm9
	vmovdqa xmm9, xmm7
	vmovdqa xmm7, xmm10
	vmovdqa xmm11, xmm12
	vpcmpeqd xmm10, xmm10, xmm10
	cmp qword ptr [rbp - 72], rcx
	je .L5653f
	test byte ptr [rbp - 72], 112
	mov rax, qword ptr [rbp - 184]
	mov rsi, qword ptr [rbp - 384]
	je .L56368
.L5630b:
	mov rcx, qword ptr [rbp - 56]
	mov rdx, qword ptr [rbp - 408]
	vmovdqa xmm12, xmm0
	lea rsi, [rax + rcx]
	lea rdi, [rdx + rax]
	add rsi, qword ptr [rbp - 152]
	add rax, qword ptr [rbp - 96]
	mov rcx, qword ptr [rbp - 88]
.L56331:
	vmovdqu xmm0, xmmword ptr [rsi]
	vpaddb xmm0, xmm0, xmmword ptr [rax]
	add rax, 16
	vmovdqu xmmword ptr [rsi + rcx], xmm0
	add rsi, 16
	add rdi, 16
	jne .L56331
	mov rsi, qword ptr [rbp - 208]
	mov rax, qword ptr [rbp - 136]
	vmovdqa xmm0, xmm12
	cmp qword ptr [rbp - 72], rax
	je .L5653f
.L56368:
	mov rax, qword ptr [rbp - 224]
	mov rcx, qword ptr [rbp - 56]
	add rax, rcx
.L56376:
	movzx edi, byte ptr [rax + rsi]
	add dil, byte ptr [r13 + rsi]
	mov rcx, qword ptr [rbp - 48]
	mov byte ptr [rcx + rsi], dil
	inc rsi
	cmp r15, rsi
	jne .L56376
	jmp .L5653f
.L56394:
	mov rax, qword ptr [rbp - 144]
	mov rcx, qword ptr [rbp - 56]
	mov rdx, qword ptr [rbp - 312]
	vmovdqa xmm5, xmm6
	vmovdqa xmm10, xmm7
	vmovdqa ymm6, ymm13
	vmovdqa ymm13, ymm14
	vmovdqa xmm14, xmm8
	vmovdqa xmm7, xmm9
	vmovdqa xmm12, xmm11
	vmovdqa xmm8, xmm1
	vmovdqa xmm9, xmm2
	vmovdqa xmm11, xmm3
	xor edi, edi
	add rax, rcx
	mov rcx, qword ptr [rbp - 88]
	lea rsi, [rax + rcx]
	mov rcx, qword ptr [rbp - 184]
.L563e5:
	vmovdqu ymm0, ymmword ptr [rax + rdi - 96]
	vmovdqu ymm1, ymmword ptr [rax + rdi - 64]
	vmovdqu ymm2, ymmword ptr [rax + rdi - 32]
	vmovdqu ymm3, ymmword ptr [rax + rdi]
	vpsrlw ymm0, ymm0, 1
	vpsrlw ymm1, ymm1, 1
	vpsrlw ymm2, ymm2, 1
	vpsrlw ymm3, ymm3, 1
	vpand ymm0, ymm0, ymm4
	vpand ymm1, ymm1, ymm4
	vpand ymm2, ymm2, ymm4
	vpand ymm3, ymm3, ymm4
	vpaddb ymm0, ymm0, ymmword ptr [rdx + rdi - 96]
	vpaddb ymm1, ymm1, ymmword ptr [rdx + rdi - 64]
	vpaddb ymm2, ymm2, ymmword ptr [rdx + rdi - 32]
	vpaddb ymm3, ymm3, ymmword ptr [rdx + rdi]
	vmovdqu ymmword ptr [rsi + rdi - 96], ymm0
	vmovdqu ymmword ptr [rsi + rdi - 64], ymm1
	vmovdqu ymmword ptr [rsi + rdi - 32], ymm2
	vmovdqu ymmword ptr [rsi + rdi], ymm3
	sub rdi, -128
	cmp rcx, rdi
	jne .L563e5
	vmovdqa xmm1, xmm8
	vmovdqa xmm8, xmm14
	vmovdqa ymm14, ymm13
	vmovdqa ymm13, ymm6
	vmovdqa xmm6, xmm5
	vmovdqa xmm5, xmmword ptr [rip + block_cfcc0]
	vmovdqa xmm0, xmmword ptr [rip + block_cfe70]
	vmovdqa xmm3, xmm11
	vmovdqa xmm2, xmm9
	vmovdqa xmm9, xmm7
	vmovdqa xmm7, xmm10
	vmovdqa xmm11, xmm12
	vpcmpeqd xmm10, xmm10, xmm10
	cmp qword ptr [rbp - 72], rcx
	je .L5653f
	test byte ptr [rbp - 72], 112
	mov rax, qword ptr [rbp - 184]
	mov rsi, qword ptr [rbp - 384]
	je .L56517
.L564b5:
	mov rcx, qword ptr [rbp - 56]
	mov rdx, qword ptr [rbp - 408]
	vmovdqa xmm12, xmm0
	lea rsi, [rax + rcx]
	lea rdi, [rdx + rax]
	add rsi, qword ptr [rbp - 152]
	add rax, qword ptr [rbp - 96]
	mov rcx, qword ptr [rbp - 88]
.L564db:
	vmovdqu xmm0, xmmword ptr [rsi]
	vpsrlw xmm0, xmm0, 1
	vpand xmm0, xmm15, xmm0
	vpaddb xmm0, xmm0, xmmword ptr [rax]
	add rax, 16
	vmovdqu xmmword ptr [rsi + rcx], xmm0
	add rsi, 16
	add rdi, 16
	jne .L564db
	mov rsi, qword ptr [rbp - 208]
	mov rax, qword ptr [rbp - 136]
	vmovdqa xmm0, xmm12
	cmp qword ptr [rbp - 72], rax
	je .L5653f
.L56517:
	mov rax, qword ptr [rbp - 224]
	mov rcx, qword ptr [rbp - 56]
	add rax, rcx
.L56525:
	movzx ecx, byte ptr [rax + rsi]
	mov rdx, qword ptr [rbp - 48]
	shr cl
	add cl, byte ptr [r14 + rsi + 1]
	mov byte ptr [rdx + rsi], cl
	inc rsi
	cmp r15, rsi
	jne .L56525
.L5653f:
	mov eax, dword ptr [rbp - 188]
	imul eax, dword ptr [rbp - 320]
	mov rcx, qword ptr [rbp - 112]
	mov r12d, r12d
	lea rdi, [rcx + rax]
	mov ecx, dword ptr [rbp + 16]
	cmp ecx, 7
	jg .L565f2
	cmp dword ptr [rbp + 24], 0
	mov edx, dword ptr [rbp - 128]
	mov rax, qword ptr [rbp - 304]
	mov r14, qword ptr [rbp - 440]
	mov sil, 1
	jne .L56590
	mov rsi, qword ptr [rbp - 720]
	lea r8, [rip + data_dcd32]
	movzx esi, byte ptr [rsi + r8]
.L56590:
	cmp ecx, 4
	je .L566e1
	mov r11, qword ptr [rbp - 96]
	cmp ecx, 2
	jne .L5672d
	test eax, eax
	je .L5676f
	mov rax, qword ptr [rbp - 112]
	xor r9d, r9d
	xor r10d, r10d
	lea r8, [rax + r12]
	jmp .L565db
.L565be:
	mov eax, r10d
	shl r10b, 2
	shr al, 6
	mul sil
	mov byte ptr [r8 + r9], al
	inc r9
	cmp r14d, r9d
	je .L5676f
.L565db:
	test r9b, 3
	jne .L565be
	mov rax, qword ptr [rbp - 48]
	movzx r10d, byte ptr [rax]
	inc rax
	mov qword ptr [rbp - 48], rax
	jmp .L565be
.L565f2:
	mov esi, dword ptr [rbp - 128]
	mov r8, qword ptr [rbp - 304]
	mov rdx, qword ptr [rbp - 440]
	mov rbx, qword ptr [rbp - 288]
	cmp ecx, 8
	jne .L56668
	cmp esi, dword ptr [rbp - 124]
	je .L555a3
	mov r11, qword ptr [rbp - 96]
	cmp esi, 1
	jne .L5682a
	cmp dword ptr [rbp - 80], 0
	mov r8, qword ptr [rbp - 112]
	js .L55631
	mov rcx, qword ptr [rbp - 80]
	mov rsi, rcx
	cmp ecx, 15
	jae .L56987
.L56643:
	lea eax, [rsi + rsi]
.L56646:
	lea ecx, [rax + 1]
	mov edx, eax
	add eax, -2
	mov byte ptr [rdi + rcx], -1
	mov rcx, qword ptr [rbp - 48]
	movzx ecx, byte ptr [rcx + rsi]
	add rsi, -1
	mov byte ptr [rdi + rdx], cl
	jb .L56646
	jmp .L55631
.L56668:
	mov r11, qword ptr [rbp - 96]
	cmp ecx, 16
	jne .L55631
	cmp esi, dword ptr [rbp - 124]
	jne .L56895
	test r8d, r8d
	je .L55631
	xor esi, esi
	cmp r8d, 8
	jb .L566c1
	mov rcx, qword ptr [rbp - 688]
	mov r9, qword ptr [rbp - 56]
	mov r14, qword ptr [rbp - 112]
	add rcx, r9
	cmp rdi, rcx
	jae .L56c01
	mov rcx, qword ptr [rbp - 656]
	add rcx, r14
	add rax, rcx
	cmp qword ptr [rbp - 48], rax
	jae .L56c01
.L566c1:
	mov rax, qword ptr [rbp - 48]
.L566c5:
	sub r8d, esi
	xor esi, esi
.L566ca:
	movzx ecx, word ptr [rax + 2*rsi]
	movbe word ptr [rdi + 2*rsi], cx
	inc rsi
	cmp r8d, esi
	jne .L566ca
	jmp .L55631
.L566e1:
	mov r11, qword ptr [rbp - 96]
	test eax, eax
	je .L5676f
	mov rax, qword ptr [rbp - 112]
	xor r9d, r9d
	xor r10d, r10d
	lea r8, [rax + r12]
	jmp .L56716
.L566fd:
	mov eax, r10d
	shl r10b, 4
	shr al, 4
	mul sil
	mov byte ptr [r8 + r9], al
	inc r9
	cmp r14d, r9d
	je .L5676f
.L56716:
	test r9b, 1
	jne .L566fd
	mov rax, qword ptr [rbp - 48]
	movzx r10d, byte ptr [rax]
	inc rax
	mov qword ptr [rbp - 48], rax
	jmp .L566fd
.L5672d:
	test eax, eax
	je .L5676f
	mov rax, qword ptr [rbp - 112]
	xor r8d, r8d
	xor r9d, r9d
	add rax, r12
	jmp .L56758
.L56740:
	mov ecx, r9d
	add r9b, r9b
	sar cl, 7
	and cl, sil
	mov byte ptr [rax + r8], cl
	inc r8
	cmp r14d, r8d
	je .L5676f
.L56758:
	test r8b, 7
	jne .L56740
	mov rcx, qword ptr [rbp - 48]
	movzx r9d, byte ptr [rcx]
	inc rcx
	mov qword ptr [rbp - 48], rcx
	jmp .L56740
.L5676f:
	mov r9, qword ptr [rbp - 744]
	mov r10, qword ptr [rbp - 736]
	mov r14, qword ptr [rbp - 728]
	cmp edx, dword ptr [rbp - 124]
	je .L55631
	cmp edx, 1
	jne .L567cd
	cmp dword ptr [rbp - 80], 0
	mov r8, qword ptr [rbp - 112]
	js .L55631
	mov rsi, qword ptr [rbp - 80]
	add r8, r12
	mov rax, qword ptr [rbp - 424]
.L567ae:
	lea ecx, [rax + 1]
	mov edx, eax
	add eax, -2
	mov byte ptr [rdi + rcx], -1
	movzx ecx, byte ptr [r8 + rsi]
	add rsi, -1
	mov byte ptr [rdi + rdx], cl
	jb .L567ae
	jmp .L55631
.L567cd:
	cmp dword ptr [rbp - 80], 0
	mov r15, qword ptr [rbp - 112]
	js .L55631
	add r15, qword ptr [rbp - 712]
	xor eax, eax
	add r15, r12
.L567e7:
	lea esi, [r14 + rax]
	lea rcx, [r10 + rax]
	add rax, -4
	mov byte ptr [rdi + rsi], -1
	lea r8d, [rcx + 1]
	lea edx, [rcx - 1]
	mov ecx, ecx
	movzx esi, byte ptr [r15]
	mov byte ptr [rdi + r8], sil
	movzx esi, byte ptr [r15 - 1]
	mov byte ptr [rdi + rcx], sil
	movzx ecx, byte ptr [r15 - 2]
	add r15, -3
	mov byte ptr [rdi + rdx], cl
	mov rdx, r9
	add rdx, rax
	jne .L567e7
	jmp .L55631
.L5682a:
	cmp dword ptr [rbp - 80], 0
	mov r8, qword ptr [rbp - 112]
	js .L55631
	mov rcx, qword ptr [rbp - 80]
	mov rsi, rcx
	cmp ecx, 15
	jae .L569e3
.L56848:
	lea r8, [rsi + 2*rsi]
	add r8, qword ptr [rbp - 56]
	lea rax, [rsi + 1]
	shl esi, 2
	add r8, qword ptr [rbp - 704]
.L5685e:
	lea ecx, [rsi + 3]
	lea edx, [rsi + 2]
	mov byte ptr [rdi + rcx], -1
	movzx ecx, byte ptr [r8]
	mov byte ptr [rdi + rdx], cl
	lea edx, [rsi + 1]
	movzx ecx, byte ptr [r8 - 1]
	mov byte ptr [rdi + rdx], cl
	mov edx, esi
	add esi, -4
	movzx ecx, byte ptr [r8 - 2]
	add r8, -3
	dec rax
	mov byte ptr [rdi + rdx], cl
	jne .L5685e
	jmp .L55631
.L56895:
	cmp esi, 1
	jne .L56904
	test ebx, ebx
	je .L55631
	xor esi, esi
	cmp ebx, 8
	jb .L568da
	mov rcx, qword ptr [rbp - 56]
	add rcx, qword ptr [rbp - 624]
	mov r14, qword ptr [rbp - 112]
	cmp rdi, rcx
	jae .L56ec8
	mov rcx, qword ptr [rbp - 616]
	add rcx, r14
	lea rax, [rax + rcx + 4]
	cmp qword ptr [rbp - 48], rax
	jae .L56ec8
.L568da:
	mov rax, qword ptr [rbp - 48]
.L568de:
	mov r8d, ebx
	sub r8d, esi
	xor esi, esi
.L568e6:
	movzx ecx, word ptr [rax + 2*rsi]
	movbe word ptr [rdi + 4*rsi], cx
	mov word ptr [rdi + 4*rsi + 2], 65535
	inc rsi
	cmp r8d, esi
	jne .L568e6
	jmp .L55631
.L56904:
	test ebx, ebx
	je .L55631
	xor esi, esi
	cmp ebx, 8
	jb .L56944
	mov rcx, qword ptr [rbp - 56]
	add rcx, qword ptr [rbp - 632]
	mov r8, qword ptr [rbp - 112]
	cmp rdi, rcx
	jae .L56fd1
	mov rcx, qword ptr [rbp - 592]
	add rcx, r8
	lea rax, [rax + rcx + 8]
	cmp qword ptr [rbp - 48], rax
	jae .L56fd1
.L56944:
	mov rax, qword ptr [rbp - 48]
.L56948:
	mov r8d, ebx
	sub r8d, esi
	xor esi, esi
.L56950:
	movzx ecx, word ptr [rax]
	movbe word ptr [rdi + 8*rsi], cx
	movzx ecx, word ptr [rax + 2]
	movbe word ptr [rdi + 8*rsi + 2], cx
	movzx ecx, word ptr [rax + 4]
	add rax, 6
	movbe word ptr [rdi + 8*rsi + 4], cx
	mov word ptr [rdi + 8*rsi + 6], 65535
	inc rsi
	cmp r8d, esi
	jne .L56950
	jmp .L55631
.L56987:
	mov rcx, qword ptr [rbp - 672]
	mov rdx, qword ptr [rbp - 400]
	mov rsi, qword ptr [rbp - 80]
	add rcx, r8
	add rcx, rax
	add rdx, rcx
	cmp rdx, rcx
	seta cl
	or cl, byte ptr [rbp - 97]
	jne .L56643
	add r8, qword ptr [rbp - 424]
	mov rsi, qword ptr [rbp - 80]
	add r8, rax
	mov rax, qword ptr [rbp - 400]
	add rax, r8
	cmp rax, r8
	ja .L56643
	cmp dword ptr [rbp - 80], 127
	jae .L57353
	xor eax, eax
	jmp .L574ca
.L569e3:
	mov rcx, qword ptr [rbp - 664]
	mov rsi, qword ptr [rbp - 264]
	add rcx, r8
	add rcx, rax
	lea rdx, [rcx + rsi]
	cmp rdx, rcx
	mov rdx, qword ptr [rbp - 680]
	seta cl
	add rdx, r8
	add rdx, rax
	add rsi, rdx
	cmp rsi, rdx
	mov rsi, qword ptr [rbp - 80]
	seta dl
	or dl, cl
	or dl, byte ptr [rbp - 98]
	jne .L56848
	mov rcx, qword ptr [rbp - 648]
	mov rdx, qword ptr [rbp - 264]
	mov rsi, qword ptr [rbp - 80]
	add rcx, r8
	add rcx, rax
	add rdx, rcx
	cmp rdx, rcx
	ja .L56848
	mov rcx, qword ptr [rbp - 640]
	mov rdx, qword ptr [rbp - 264]
	mov rsi, qword ptr [rbp - 80]
	add rcx, r8
	add rcx, rax
	add rdx, rcx
	cmp rdx, rcx
	ja .L56848
	mov rcx, qword ptr [rbp - 272]
	add rcx, r8
	lea rcx, [rax + rcx + 4]
	cmp qword ptr [rbp - 48], rcx
	jae .L56aa8
	add r8, qword ptr [rbp - 608]
	mov rcx, qword ptr [rbp - 600]
	mov rdx, qword ptr [rbp - 56]
	mov rsi, qword ptr [rbp - 80]
	add rcx, rdx
	add r8, rax
	cmp r8, rcx
	jb .L56848
.L56aa8:
	cmp dword ptr [rbp - 80], 31
	mov r9, r13
	jae .L5755b
	xor r8d, r8d
.L56ab8:
	mov rdx, qword ptr [rbp - 56]
	lea rsi, [r8 + 2*r8]
	mov rcx, qword ptr [rbp - 360]
	mov rax, qword ptr [rbp - 80]
	sub eax, r8d
	shl eax, 2
	sub rdx, rsi
	add rdx, qword ptr [rbp - 528]
	add rcx, r8
.L56ade:
	vmovdqu xmm0, xmmword ptr [rdx]
	vmovdqu xmm1, xmmword ptr [rdx + 16]
	vmovdqu xmm2, xmmword ptr [rdx + 32]
	mov esi, eax
	add eax, -64
	add rdx, -48
	add rcx, 16
	vpshufb xmm0, xmm0, xmm11
	vpshufb xmm2, xmm2, xmm11
	vpshufb xmm1, xmm1, xmm11
	vpalignr xmm3, xmm0, xmm2, 11
	vpalignr xmm0, xmm1, xmm0, 11
	vpalignr xmm1, xmm2, xmm1, 11
	vpalignr xmm2, xmm1, xmm3, 11
	vpalignr xmm3, xmm3, xmm0, 11
	vpblendvb xmm1, xmm1, xmm0, xmm5
	vpalignr xmm3, xmm3, xmm3, 10
	vpunpcklbw xmm7, xmm2, xmm10
	vpunpckhbw xmm2, xmm2, xmm10
	vpunpcklbw xmm0, xmm3, xmm0
	vpunpckhbw xmm1, xmm3, xmm1
	vpunpcklwd xmm4, xmm0, xmm7
	vpunpcklwd xmm6, xmm1, xmm2
	vpunpckhwd xmm0, xmm0, xmm7
	vpunpckhwd xmm1, xmm1, xmm2
	vmovdqu xmmword ptr [rdi + rsi - 12], xmm1
	vmovdqu xmmword ptr [rdi + rsi - 28], xmm6
	vmovdqu xmmword ptr [rdi + rsi - 44], xmm0
	vmovdqu xmmword ptr [rdi + rsi - 60], xmm4
	jne .L56ade
	vpbroadcastq xmm3, qword ptr [rip + long_cfaa8]
	vpbroadcastq xmm2, qword ptr [rip + long_cfa88]
	vpbroadcastq xmm9, qword ptr [rip + long_cfa38]
	vpbroadcastq xmm1, qword ptr [rip + long_cfab8]
	vpbroadcastq xmm7, qword ptr [rip + long_cfa80]
	vpbroadcastq xmm6, qword ptr [rip + long_cfb38]
	vmovdqa xmm0, xmmword ptr [rip + block_cfe70]
	vmovdqa xmm8, xmmword ptr [rip + block_cfd80]
	vmovdqa ymm13, ymmword ptr [rip + block_dbec0]
	vmovdqa ymm14, ymmword ptr [rip + block_dbea0]
	vpbroadcastb xmm15, byte ptr [rip + byte_dc308]
	vpbroadcastb ymm4, byte ptr [rip + byte_dc308]
	mov rsi, qword ptr [rbp - 368]
	mov rax, qword ptr [rbp - 376]
	mov r11, qword ptr [rbp - 96]
	mov r13, r9
	cmp qword ptr [rbp - 160], rax
	je .L55631
	jmp .L56848
.L56c01:
	cmp r8d, 64
	jae .L57177
	vmovdqa xmm12, xmm0
	xor esi, esi
	jmp .L572f9
.L56c16:
	mov rax, qword ptr [rbp - 176]
	mov r8, qword ptr [rbp - 96]
	mov r11, qword ptr [rbp - 48]
	mov rcx, qword ptr [rbp - 88]
	vmovdqa xmm12, xmm2
	mov r10, rdx
	mov r9, rax
.L56c33:
	vpmovzxbd ymm7, qword ptr [r10 + 8]
	vpbroadcastd ymm2, dword ptr [rip + int_da7d8]
	vpmovzxbd ymm5, qword ptr [r11 + 8]
	vpmovzxbd ymm6, qword ptr [r10 + rcx + 8]
	vpmovzxbd ymm4, qword ptr [r11]
	vpmovzxbd ymm1, qword ptr [r11 + 24]
	vpmovzxbd ymm3, qword ptr [r10 + rcx + 24]
	vpmovzxbd ymm0, qword ptr [r11 + 16]
	vpmaddwd ymm8, ymm7, ymm2
	vpaddd ymm9, ymm6, ymm5
	vpsubd ymm8, ymm8, ymm9
	vpminsd ymm9, ymm5, ymm6
	vpmaxsd ymm5, ymm5, ymm6
	vpcmpgtd ymm6, ymm5, ymm8
	vpcmpgtd ymm8, ymm8, ymm9
	vblendvps ymm6, ymm9, ymm7, ymm6
	vpmovzxbd ymm9, qword ptr [r10]
	vpmovzxbd ymm7, qword ptr [r10 + rcx]
	vblendvps ymm5, ymm5, ymm6, ymm8
	vpmaddwd ymm6, ymm9, ymm2
	vpaddd ymm8, ymm7, ymm4
	vpsubd ymm6, ymm6, ymm8
	vpminsd ymm8, ymm4, ymm7
	vpmaxsd ymm4, ymm4, ymm7
	vpcmpgtd ymm7, ymm4, ymm6
	vpcmpgtd ymm6, ymm6, ymm8
	vblendvps ymm7, ymm8, ymm9, ymm7
	vpmovzxbd ymm9, qword ptr [r10 + 24]
	vblendvps ymm4, ymm4, ymm7, ymm6
	vpaddd ymm7, ymm3, ymm1
	vpmaddwd ymm6, ymm9, ymm2
	vpsubd ymm6, ymm6, ymm7
	vpminsd ymm7, ymm1, ymm3
	vpmaxsd ymm1, ymm1, ymm3
	vpcmpgtd ymm3, ymm1, ymm6
	vpcmpgtd ymm6, ymm6, ymm7
	vblendvps ymm3, ymm7, ymm9, ymm3
	vpmovzxbd ymm7, qword ptr [r10 + rcx + 16]
	vblendvps ymm1, ymm1, ymm3, ymm6
	vpmovzxbd ymm3, qword ptr [r10 + 16]
	add r10, 32
	vpaddd ymm6, ymm7, ymm0
	vpminsd ymm8, ymm0, ymm7
	vpmaxsd ymm0, ymm0, ymm7
	vpmaddwd ymm2, ymm3, ymm2
	vpsubd ymm2, ymm2, ymm6
	vpcmpgtd ymm7, ymm0, ymm2
	vpcmpgtd ymm2, ymm2, ymm8
	vblendvps ymm3, ymm8, ymm3, ymm7
	vblendvps ymm0, ymm0, ymm3, ymm2
	vpackusdw ymm2, ymm4, ymm5
	vpackusdw ymm0, ymm0, ymm1
	vpermq ymm1, ymm2, 216
	vpermq ymm0, ymm0, 216
	vpackuswb ymm0, ymm1, ymm0
	vpermq ymm0, ymm0, 216
	vpaddb ymm0, ymm0, ymmword ptr [r8]
	add r8, 32
	vmovdqu ymmword ptr [r11 + rcx], ymm0
	add r11, 32
	add r9, -32
	jne .L56c33
	vpbroadcastq xmm1, qword ptr [rip + long_cfab8]
	vpbroadcastq xmm7, qword ptr [rip + long_cfa80]
	vpbroadcastq xmm6, qword ptr [rip + long_cfb38]
	vmovdqa xmm0, xmmword ptr [rip + block_cfe70]
	vpbroadcastb ymm4, byte ptr [rip + byte_dc308]
	vmovdqa xmm5, xmmword ptr [rip + block_cfcc0]
	vpbroadcastq xmm3, qword ptr [rip + long_cfaa8]
	vpbroadcastq xmm9, qword ptr [rip + long_cfa38]
	vmovdqa xmm8, xmmword ptr [rip + block_cfd80]
	mov rbx, qword ptr [rbp - 280]
	vmovdqa xmm2, xmm12
	cmp qword ptr [rbp - 72], rax
	je .L5653f
	test byte ptr [rbp - 72], 16
	mov r8, qword ptr [rbp - 176]
	mov r9, qword ptr [rbp - 352]
	mov rsi, rdx
	je .L55be1
	jmp .L55cb6
.L56df7:
	mov rcx, qword ptr [rbp - 88]
	mov rax, qword ptr [rbp - 48]
	mov rdx, qword ptr [rbp - 96]
	vmovdqa xmm5, xmm6
	vmovdqa xmm6, xmm7
	vmovdqa xmm12, xmm8
	vmovdqa xmm7, xmm9
	vmovdqa xmm8, xmm1
	vmovdqa xmm9, xmm2
	xor r9d, r9d
	lea r8, [rax + rcx]
	mov rcx, qword ptr [rbp - 176]
.L56e2a:
	vpmovzxbw ymm0, xmmword ptr [rdi + r9 + 16]
	vpmovzxbw ymm2, xmmword ptr [rax + r9 + 16]
	vpmovzxbw ymm1, xmmword ptr [rdi + r9]
	vpaddw ymm0, ymm2, ymm0
	vpmovzxbw ymm2, xmmword ptr [rax + r9]
	vpsrlw ymm0, ymm0, 1
	vpaddw ymm1, ymm2, ymm1
	vpsrlw ymm1, ymm1, 1
	vpackuswb ymm0, ymm1, ymm0
	vpermq ymm0, ymm0, 216
	vpaddb ymm0, ymm0, ymmword ptr [rdx + r9]
	vmovdqu ymmword ptr [r8 + r9], ymm0
	add r9, 32
	cmp rcx, r9
	jne .L56e2a
	vmovdqa xmm2, xmm9
	vmovdqa xmm9, xmm7
	vmovdqa xmm7, xmm6
	vmovdqa xmm6, xmm5
	vmovdqa xmm5, xmmword ptr [rip + block_cfcc0]
	vmovdqa xmm0, xmmword ptr [rip + block_cfe70]
	vmovdqa xmm1, xmm8
	vmovdqa xmm8, xmm12
	cmp qword ptr [rbp - 72], rcx
	je .L5653f
	test byte ptr [rbp - 72], 16
	mov rdi, qword ptr [rbp - 176]
	mov r9, qword ptr [rbp - 352]
	mov r11, rsi
	je .L56102
	jmp .L56169
.L56ec8:
	mov r9, r13
	cmp ebx, 16
	jae .L57704
	xor ecx, ecx
.L56ed6:
	vmovdqa xmm2, xmmword ptr [rip + block_cfc80]
	mov r10, qword ptr [rbp - 112]
	add rdi, qword ptr [rbp - 512]
	mov rax, qword ptr [rbp - 520]
	mov rsi, qword ptr [rbp - 48]
	mov r8, qword ptr [rbp - 344]
	mov r14, r12
	vpcmpeqd xmm10, xmm10, xmm10
	add rax, rsi
	add r10, r12
.L56f09:
	vmovdqu xmm0, xmmword ptr [rsi + 2*rcx]
	vpshufb xmm0, xmm0, xmm2
	vpunpcklwd xmm1, xmm0, xmm10
	vpunpckhwd xmm0, xmm0, xmm10
	vmovdqu xmmword ptr [r10 + 4*rcx + 16], xmm0
	vmovdqu xmmword ptr [r10 + 4*rcx], xmm1
	add rcx, 8
	cmp r8, rcx
	jne .L56f09
	vmovdqa xmm11, xmmword ptr [rip + block_cff10]
	vmovdqa xmm5, xmmword ptr [rip + block_cfcc0]
	vpbroadcastq xmm3, qword ptr [rip + long_cfaa8]
	vpbroadcastq xmm2, qword ptr [rip + long_cfa88]
	vpbroadcastq xmm9, qword ptr [rip + long_cfa38]
	vpbroadcastq xmm1, qword ptr [rip + long_cfab8]
	vpbroadcastq xmm7, qword ptr [rip + long_cfa80]
	vpbroadcastq xmm6, qword ptr [rip + long_cfb38]
	vmovdqa xmm0, xmmword ptr [rip + block_cfe70]
	vmovdqa xmm8, xmmword ptr [rip + block_cfd80]
	vmovdqa ymm13, ymmword ptr [rip + block_dbec0]
	vmovdqa ymm14, ymmword ptr [rip + block_dbea0]
	vpbroadcastb xmm15, byte ptr [rip + byte_dc308]
	vpbroadcastb ymm4, byte ptr [rip + byte_dc308]
	mov r11, qword ptr [rbp - 96]
	mov rbx, qword ptr [rbp - 288]
	mov esi, r8d
	mov r13, r9
	mov r12, r14
	cmp r8, qword ptr [rbp - 200]
	je .L55631
	jmp .L568de
.L56fd1:
	add rdi, qword ptr [rbp - 552]
	mov rax, qword ptr [rbp - 544]
	mov rdx, qword ptr [rbp - 48]
	mov rcx, qword ptr [rbp - 344]
	vmovdqa xmm15, xmm8
	vmovdqa xmm7, xmm9
	add r8, r12
	xor esi, esi
	vmovdqa xmm12, xmm0
	vmovdqa xmm11, xmm3
	vmovdqa xmm9, xmm2
	vmovdqa xmm8, xmm1
	add rax, rdx
.L5700b:
	vmovdqu ymm0, ymmword ptr [rdx]
	vmovdqu xmm1, xmmword ptr [rdx + 32]
	vmovdqa xmm10, xmm6
	vpblendw ymm2, ymm0, ymm1, 36
	vpblendw ymm0, ymm0, ymm1, 73
	vpblendw xmm1, xmm1, xmmword ptr [rdx], 109
	vextracti128 xmm3, ymm2, 1
	vpshufb xmm5, xmm2, xmm9
	vpshufb xmm2, xmm2, xmm8
	vpshufb xmm6, xmm0, xmm6
	vpshufb xmm4, xmm3, xmm11
	vpshufb xmm3, xmm3, xmm7
	vpor xmm2, xmm2, xmm3
	vextracti128 xmm3, ymm0, 1
	vpor xmm4, xmm5, xmm4
	vpshufb xmm5, xmm3, xmmword ptr [rip + block_cfe60]
	vpshufb xmm3, xmm3, xmmword ptr [rip + block_cfd50]
	vpshufb xmm0, xmm0, xmmword ptr [rip + block_cfb60]
	vpmovzxbw xmm2, xmm2
	vpshufb xmm1, xmm1, xmm12
	vpor xmm0, xmm0, xmm3
	vmovdqu xmm3, xmmword ptr [rdx + 16]
	vpor xmm5, xmm6, xmm5
	vpxor xmm6, xmm6, xmm6
	add rdx, 48
	vpmovzxbw xmm0, xmm0
	vinserti128 ymm0, ymm2, xmm0, 1
	vpunpcklbw xmm2, xmm6, xmm4
	vpshufb xmm3, xmm3, xmm15
	vpor xmm1, xmm1, xmm3
	vpunpcklbw xmm3, xmm6, xmm5
	vmovdqa xmm6, xmm10
	vinserti128 ymm1, ymm1, xmmword ptr [rip + block_cfb70], 1
	vinserti128 ymm2, ymm2, xmm3, 1
	vpor ymm0, ymm2, ymm0
	vpermq ymm2, ymm0, 136
	vpermq ymm0, ymm0, 221
	vpshufb ymm2, ymm2, ymm13
	vpshufb ymm0, ymm0, ymm13
	vpermq ymm3, ymm1, 136
	vpermq ymm1, ymm1, 221
	vpshufb ymm3, ymm3, ymm14
	vpshufb ymm1, ymm1, ymm14
	vpblendd ymm2, ymm2, ymm3, 170
	vpblendd ymm0, ymm0, ymm1, 170
	vmovdqu ymmword ptr [r8 + 8*rsi + 32], ymm0
	vmovdqu ymmword ptr [r8 + 8*rsi], ymm2
	add rsi, 8
	cmp rcx, rsi
	jne .L5700b
	vmovdqa xmm0, xmm15
	vmovdqa xmm3, xmm11
	vmovdqa xmm2, xmm9
	vmovdqa xmm9, xmm7
	vpbroadcastb xmm15, byte ptr [rip + byte_dc308]
	vpbroadcastb ymm4, byte ptr [rip + byte_dc308]
	vmovdqa xmm5, xmmword ptr [rip + block_cfcc0]
	vmovdqa xmm11, xmmword ptr [rip + block_cff10]
	vpbroadcastq xmm7, qword ptr [rip + long_cfa80]
	vmovdqa xmm1, xmm8
	mov esi, ecx
	vpcmpeqd xmm10, xmm10, xmm10
	vmovdqa xmm8, xmm0
	vmovdqa xmm0, xmm12
	cmp rcx, qword ptr [rbp - 200]
	je .L55631
	jmp .L56948
.L57177:
	vpbroadcastq xmm8, qword ptr [rip + long_cfae8]
	add r9, qword ptr [rbp - 144]
	mov rcx, qword ptr [rbp - 216]
	vmovdqa xmm9, xmm2
	vmovdqa xmm11, xmm3
	lea rax, [r14 + r12 + 96]
	xor esi, esi
.L5719d:
	vmovdqu xmm0, xmmword ptr [r9 + 2*rsi - 96]
	vmovdqu xmm1, xmmword ptr [r9 + 2*rsi - 80]
	vmovdqu xmm2, xmmword ptr [r9 + 2*rsi - 64]
	vmovdqu xmm3, xmmword ptr [r9 + 2*rsi - 32]
	vmovdqu xmm4, xmmword ptr [r9 + 2*rsi]
	vmovdqu ymm5, ymmword ptr [r9 + 2*rsi - 64]
	vmovdqu ymm6, ymmword ptr [r9 + 2*rsi - 32]
	vmovdqu ymm7, ymmword ptr [r9 + 2*rsi]
	vpshufb xmm1, xmm1, xmm8
	vpshufb xmm0, xmm0, xmm8
	vpshufb xmm2, xmm2, xmm8
	vpshufb xmm3, xmm3, xmm8
	vpshufb xmm4, xmm4, xmm8
	vpsllw ymm5, ymm5, 8
	vpsllw ymm6, ymm6, 8
	vpsllw ymm7, ymm7, 8
	vpunpcklqdq xmm0, xmm0, xmm1
	vmovdqu xmm1, xmmword ptr [r9 + 2*rsi - 48]
	vpmovzxbw ymm0, xmm0
	vpshufb xmm1, xmm1, xmm8
	vpunpcklqdq xmm1, xmm2, xmm1
	vmovdqu xmm2, xmmword ptr [r9 + 2*rsi - 16]
	vpmovzxbw ymm1, xmm1
	vpor ymm1, ymm5, ymm1
	vpshufb xmm2, xmm2, xmm8
	vpunpcklqdq xmm2, xmm3, xmm2
	vmovdqu xmm3, xmmword ptr [r9 + 2*rsi + 16]
	vpmovzxbw ymm2, xmm2
	vpor ymm2, ymm6, ymm2
	vpshufb xmm3, xmm3, xmm8
	vpunpcklqdq xmm3, xmm4, xmm3
	vmovdqu ymm4, ymmword ptr [r9 + 2*rsi - 96]
	vpmovzxbw ymm3, xmm3
	vpor ymm3, ymm7, ymm3
	vpsllw ymm4, ymm4, 8
	vpor ymm0, ymm4, ymm0
	vmovdqu ymmword ptr [rax + 2*rsi - 96], ymm0
	vmovdqu ymmword ptr [rax + 2*rsi - 64], ymm1
	vmovdqu ymmword ptr [rax + 2*rsi - 32], ymm2
	vmovdqu ymmword ptr [rax + 2*rsi], ymm3
	add rsi, 64
	cmp rcx, rsi
	jne .L5719d
	vmovdqa xmm3, xmm11
	vmovdqa xmm2, xmm9
	vpbroadcastq xmm7, qword ptr [rip + long_cfa80]
	vpbroadcastq xmm6, qword ptr [rip + long_cfb38]
	vmovdqa xmm0, xmmword ptr [rip + block_cfe70]
	vpbroadcastb ymm4, byte ptr [rip + byte_dc308]
	vmovdqa xmm5, xmmword ptr [rip + block_cfcc0]
	vmovdqa xmm11, xmmword ptr [rip + block_cff10]
	vpbroadcastq xmm9, qword ptr [rip + long_cfa38]
	vpbroadcastq xmm1, qword ptr [rip + long_cfab8]
	vmovdqa xmm8, xmmword ptr [rip + block_cfd80]
	mov r14, qword ptr [rbp - 112]
	cmp rcx, rdx
	je .L55631
	mov rsi, qword ptr [rbp - 216]
	vmovdqa xmm12, xmm0
	test dl, 56
	je .L578cd
.L572f9:
	vmovdqa xmm1, xmmword ptr [rip + block_cfc80]
	mov rax, qword ptr [rbp - 576]
	mov r9, qword ptr [rbp - 48]
	mov rcx, qword ptr [rbp - 584]
	add r14, r12
	add rdi, rax
	add rax, r9
.L5731c:
	vmovdqu xmm0, xmmword ptr [r9 + 2*rsi]
	vpshufb xmm0, xmm0, xmm1
	vmovdqu xmmword ptr [r14 + 2*rsi], xmm0
	add rsi, 8
	cmp rcx, rsi
	jne .L5731c
	vpbroadcastq xmm1, qword ptr [rip + long_cfab8]
	mov esi, ecx
	vmovdqa xmm0, xmm12
	cmp rcx, rdx
	je .L55631
	jmp .L566c5
.L57353:
	mov edx, dword ptr [rbp - 324]
	mov rax, qword ptr [rbp - 536]
	mov rcx, qword ptr [rbp - 56]
	mov r11, qword ptr [rbp - 560]
	vmovdqa xmm6, xmm7
	vmovdqa xmm12, xmm8
	vmovdqa xmm7, xmm9
	vmovdqa xmm8, xmm1
	vmovdqa xmm9, xmm2
	vmovdqa xmm11, xmm3
	xor esi, esi
	vpcmpeqd ymm5, ymm5, ymm5
	add rax, rcx
	mov r8d, edx
.L57390:
	vmovdqu ymm3, ymmword ptr [rax + rsi]
	vmovdqu ymm2, ymmword ptr [rax + rsi - 32]
	vmovdqu ymm1, ymmword ptr [rax + rsi - 64]
	vmovdqu ymm0, ymmword ptr [rax + rsi - 96]
	lea ecx, [r8 + 192]
	lea edx, [r8 + 128]
	lea r9d, [r8 + 64]
	mov r10d, r8d
	add r8d, 4294967040
	add rsi, -128
	vpermq ymm4, ymm3, 212
	vpermq ymm3, ymm3, 246
	vpunpcklbw ymm3, ymm3, ymm5
	vpunpcklbw ymm4, ymm4, ymm5
	vmovdqu ymmword ptr [rdi + rcx - 30], ymm3
	vpermq ymm3, ymm2, 212
	vpermq ymm2, ymm2, 246
	vmovdqu ymmword ptr [rdi + rcx - 62], ymm4
	vpunpcklbw ymm2, ymm2, ymm5
	vpunpcklbw ymm3, ymm3, ymm5
	vmovdqu ymmword ptr [rdi + rdx - 30], ymm2
	vpermq ymm2, ymm1, 212
	vpermq ymm1, ymm1, 246
	vmovdqu ymmword ptr [rdi + rdx - 62], ymm3
	vpunpcklbw ymm1, ymm1, ymm5
	vpunpcklbw ymm2, ymm2, ymm5
	vmovdqu ymmword ptr [rdi + r9 - 30], ymm1
	vpermq ymm1, ymm0, 212
	vpermq ymm0, ymm0, 246
	vmovdqu ymmword ptr [rdi + r9 - 62], ymm2
	vpunpcklbw ymm1, ymm1, ymm5
	vpunpcklbw ymm0, ymm0, ymm5
	vmovdqu ymmword ptr [rdi + r10 - 30], ymm0
	vmovdqu ymmword ptr [rdi + r10 - 62], ymm1
	cmp r11, rsi
	jne .L57390
	vmovdqa xmm3, xmm11
	vmovdqa xmm2, xmm9
	vmovdqa xmm9, xmm7
	vmovdqa xmm7, xmm6
	vpbroadcastb ymm4, byte ptr [rip + byte_dc308]
	vmovdqa xmm5, xmmword ptr [rip + block_cfcc0]
	vmovdqa xmm11, xmmword ptr [rip + block_cff10]
	vpbroadcastq xmm6, qword ptr [rip + long_cfb38]
	vmovdqa xmm0, xmmword ptr [rip + block_cfe70]
	mov rax, qword ptr [rbp - 336]
	mov r11, qword ptr [rbp - 96]
	vmovdqa xmm1, xmm8
	vmovdqa xmm8, xmm12
	cmp qword ptr [rbp - 160], rax
	je .L55631
	test byte ptr [rbp - 160], 112
	mov rax, qword ptr [rbp - 336]
	mov rsi, qword ptr [rbp - 504]
	je .L56643
.L574ca:
	mov rcx, qword ptr [rbp - 80]
	mov r8, qword ptr [rbp - 56]
	add r8, qword ptr [rbp - 568]
	mov rdx, qword ptr [rbp - 360]
	vmovdqa xmm12, xmm5
	vmovdqa xmm5, xmm6
	vmovdqa xmm6, xmm7
	vmovdqa xmm7, xmm1
	mov esi, ecx
	sub esi, eax
	neg rax
	add esi, esi
.L574f9:
	vmovdqu xmm0, xmmword ptr [r8 + rax]
	mov ecx, esi
	add esi, -32
	add rax, -16
	vpunpcklbw xmm1, xmm0, xmm10
	vpunpckhbw xmm0, xmm0, xmm10
	vmovdqu xmmword ptr [rdi + rcx - 14], xmm0
	vmovdqu xmmword ptr [rdi + rcx - 30], xmm1
	cmp rdx, rax
	jne .L574f9
	vmovdqa xmm0, xmmword ptr [rip + block_cfe70]
	mov rsi, qword ptr [rbp - 368]
	mov rax, qword ptr [rbp - 376]
	vmovdqa xmm1, xmm7
	vmovdqa xmm7, xmm6
	vmovdqa xmm6, xmm5
	vmovdqa xmm5, xmm12
	cmp qword ptr [rbp - 160], rax
	je .L55631
	jmp .L56643
.L5755b:
	mov rax, qword ptr [rbp - 496]
	mov rcx, qword ptr [rbp - 56]
	.byte 0xc4,0xe2,0x7d,0x5a,0x3d,0xa1,0x89,0x07,0x00
	.byte 0xc4,0x62,0x7d,0x5a,0x05,0x48,0x87,0x07,0x00
	vpcmpeqd ymm6, ymm6, ymm6
	mov rdx, qword ptr [rbp - 272]
	add rax, rcx
	mov rcx, qword ptr [rbp - 256]
.L5758d:
	vmovdqu xmm0, xmmword ptr [rax]
	vmovdqu xmm1, xmmword ptr [rax + 16]
	vmovdqu xmm2, xmmword ptr [rax + 32]
	mov esi, edx
	add edx, -128
	vinserti128 ymm0, ymm0, xmmword ptr [rax + 48], 1
	vinserti128 ymm1, ymm1, xmmword ptr [rax + 64], 1
	vinserti128 ymm2, ymm2, xmmword ptr [rax + 80], 1
	add rax, -96
	add rcx, -32
	vpshufb ymm0, ymm0, ymm7
	vpshufb ymm2, ymm2, ymm7
	vpshufb ymm1, ymm1, ymm7
	vpalignr ymm3, ymm0, ymm2, 11
	vpalignr ymm0, ymm1, ymm0, 11
	vpalignr ymm1, ymm2, ymm1, 11
	vpalignr ymm2, ymm1, ymm3, 11
	vpalignr ymm3, ymm3, ymm0, 11
	vpblendvb ymm1, ymm1, ymm0, ymm8
	vpalignr ymm3, ymm3, ymm3, 10
	vpunpcklbw ymm4, ymm2, ymm6
	vpunpckhbw ymm2, ymm2, ymm6
	vpunpckhbw ymm1, ymm3, ymm1
	vpunpcklbw ymm0, ymm3, ymm0
	vpunpcklwd ymm3, ymm0, ymm4
	vpunpcklwd ymm9, ymm1, ymm2
	vpunpckhwd ymm1, ymm1, ymm2
	vpunpckhwd ymm0, ymm0, ymm4
	vinserti128 ymm2, ymm3, xmm0, 1
	vinserti128 ymm5, ymm9, xmm1, 1
	vperm2i128 ymm0, ymm3, ymm0, 49
	vperm2i128 ymm1, ymm9, ymm1, 49
	vmovdqu ymmword ptr [rdi + rsi - 92], ymm5
	vmovdqu ymmword ptr [rdi + rsi - 124], ymm2
	vmovdqu ymmword ptr [rdi + rsi - 28], ymm1
	vmovdqu ymmword ptr [rdi + rsi - 60], ymm0
	jne .L5758d
	vmovdqa xmm11, xmmword ptr [rip + block_cff10]
	vmovdqa xmm5, xmmword ptr [rip + block_cfcc0]
	vpbroadcastq xmm3, qword ptr [rip + long_cfaa8]
	vpbroadcastq xmm2, qword ptr [rip + long_cfa88]
	vpbroadcastq xmm9, qword ptr [rip + long_cfa38]
	vpbroadcastq xmm1, qword ptr [rip + long_cfab8]
	vpbroadcastq xmm7, qword ptr [rip + long_cfa80]
	vpbroadcastq xmm6, qword ptr [rip + long_cfb38]
	vmovdqa xmm0, xmmword ptr [rip + block_cfe70]
	vmovdqa xmm8, xmmword ptr [rip + block_cfd80]
	vmovdqa ymm13, ymmword ptr [rip + block_dbec0]
	vmovdqa ymm14, ymmword ptr [rip + block_dbea0]
	vpbroadcastb xmm15, byte ptr [rip + byte_dc308]
	vpbroadcastb ymm4, byte ptr [rip + byte_dc308]
	mov rax, qword ptr [rbp - 256]
	mov r11, qword ptr [rbp - 96]
	vpcmpeqd xmm10, xmm10, xmm10
	mov r13, r9
	cmp qword ptr [rbp - 160], rax
	je .L55631
	test byte ptr [rbp - 160], 16
	mov r8, qword ptr [rbp - 256]
	mov rsi, qword ptr [rbp - 488]
	je .L56848
	jmp .L56ab8
.L57704:
	vpbroadcastq xmm3, qword ptr [rip + long_cfae8]
	mov rsi, qword ptr [rbp - 248]
	mov r10, qword ptr [rbp - 48]
	mov r8, r12
	lea rax, [r14 + r12]
	xor ecx, ecx
	vpcmpeqd ymm2, ymm2, ymm2
.L57725:
	vmovdqu xmm0, xmmword ptr [r10 + 2*rcx]
	vmovdqu xmm1, xmmword ptr [r10 + 2*rcx + 16]
	vpshufb xmm1, xmm1, xmm3
	vpshufb xmm0, xmm0, xmm3
	vpunpcklqdq xmm0, xmm0, xmm1
	vmovdqu ymm1, ymmword ptr [r10 + 2*rcx]
	vpmovzxbw ymm0, xmm0
	vpsllw ymm1, ymm1, 8
	vpor ymm0, ymm1, ymm0
	vpermq ymm1, ymm0, 212
	vpermq ymm0, ymm0, 246
	vpunpcklwd ymm1, ymm1, ymm2
	vpunpcklwd ymm0, ymm0, ymm2
	vmovdqu ymmword ptr [rax + 4*rcx + 32], ymm0
	vmovdqu ymmword ptr [rax + 4*rcx], ymm1
	add rcx, 16
	cmp rsi, rcx
	jne .L57725
	vmovdqa xmm11, xmmword ptr [rip + block_cff10]
	vmovdqa xmm5, xmmword ptr [rip + block_cfcc0]
	vpbroadcastq xmm3, qword ptr [rip + long_cfaa8]
	vpbroadcastq xmm2, qword ptr [rip + long_cfa88]
	vpbroadcastq xmm9, qword ptr [rip + long_cfa38]
	vpbroadcastq xmm1, qword ptr [rip + long_cfab8]
	vpbroadcastq xmm7, qword ptr [rip + long_cfa80]
	vpbroadcastq xmm6, qword ptr [rip + long_cfb38]
	vmovdqa xmm0, xmmword ptr [rip + block_cfe70]
	vmovdqa xmm8, xmmword ptr [rip + block_cfd80]
	vmovdqa ymm13, ymmword ptr [rip + block_dbec0]
	vmovdqa ymm14, ymmword ptr [rip + block_dbea0]
	vpbroadcastb xmm15, byte ptr [rip + byte_dc308]
	vpbroadcastb ymm4, byte ptr [rip + byte_dc308]
	mov r11, qword ptr [rbp - 96]
	vpcmpeqd xmm10, xmm10, xmm10
	mov r13, r9
	mov r12, r8
	cmp rsi, qword ptr [rbp - 200]
	je .L55631
	test byte ptr [rbp - 200], 8
	mov rcx, qword ptr [rbp - 248]
	jne .L56ed6
	vmovdqa xmm11, xmmword ptr [rip + block_cff10]
	vmovdqa xmm5, xmmword ptr [rip + block_cfcc0]
	vpbroadcastq xmm3, qword ptr [rip + long_cfaa8]
	vpbroadcastq xmm2, qword ptr [rip + long_cfa88]
	vpbroadcastq xmm9, qword ptr [rip + long_cfa38]
	vpbroadcastq xmm1, qword ptr [rip + long_cfab8]
	vpbroadcastq xmm7, qword ptr [rip + long_cfa80]
	vpbroadcastq xmm6, qword ptr [rip + long_cfb38]
	vmovdqa xmm0, xmmword ptr [rip + block_cfe70]
	vmovdqa xmm8, xmmword ptr [rip + block_cfd80]
	vmovdqa ymm13, ymmword ptr [rip + block_dbec0]
	vmovdqa ymm14, ymmword ptr [rip + block_dbea0]
	vpbroadcastb xmm15, byte ptr [rip + byte_dc308]
	vpbroadcastb ymm4, byte ptr [rip + byte_dc308]
	mov rcx, qword ptr [rbp - 48]
	add rcx, qword ptr [rbp - 472]
	mov rax, qword ptr [rbp - 248]
	add rdi, qword ptr [rbp - 464]
	mov r11, qword ptr [rbp - 96]
	mov rbx, qword ptr [rbp - 288]
	mov r13, r9
	mov esi, eax
	mov rax, rcx
	jmp .L568de
.L578cd:
	mov rax, qword ptr [rbp - 480]
	mov rcx, qword ptr [rbp - 48]
	vpbroadcastq xmm1, qword ptr [rip + long_cfab8]
	vmovdqa xmm0, xmm12
	add rcx, rax
	add rdi, rax
	mov rax, qword ptr [rbp - 216]
	mov esi, eax
	mov rax, rcx
	jmp .L566c5
.L578fc:
	mov rdi, qword ptr [rbp - 152]
	vzeroupper
	call qword ptr [rip + free_ptr]
	mov eax, 1
	jmp .L54f66
.L57916:
	mov rdi, qword ptr [rbp - 152]
	vzeroupper
	call qword ptr [rip + free_ptr]
	jmp .L54f64
	int3
	int3
	int3
	int3
	int3
	.size stbi__create_png_image_raw, . - stbi__create_png_image_raw
.endif

.ifndef FROM_C_stbi__idct_simd
	.section .text.stbi__idct_simd,"ax",@progbits
	.globl stbi__idct_simd
	.type stbi__idct_simd,@function
stbi__idct_simd:
	sub rsp, 88
	vmovdqa xmm5, xmmword ptr [rdx + 32]
	vmovdqa xmm7, xmmword ptr [rdx + 96]
	vmovdqa xmm3, xmmword ptr [rdx]
	vmovdqa xmm6, xmmword ptr [rdx + 64]
	vmovdqa xmm1, xmmword ptr [rdx + 48]
	vmovdqa xmm4, xmmword ptr [rdx + 112]
	vmovdqa xmm0, xmmword ptr [rdx + 16]
	vmovdqa xmm2, xmmword ptr [rdx + 80]
	vpbroadcastd xmm9, dword ptr [rip + int_da7bc]
	movsxd rax, esi
	vpunpcklwd xmm8, xmm5, xmm7
	vpunpckhwd xmm5, xmm5, xmm7
	vpbroadcastd xmm7, dword ptr [rip + int_da808]
	vpaddw xmm11, xmm6, xmm3
	vpsubw xmm3, xmm3, xmm6
	vpunpcklwd xmm6, xmm4, xmm1
	vmovdqa xmmword ptr [rsp + 64], xmm9
	vmovdqa xmmword ptr [rsp - 96], xmm8
	vmovdqa xmmword ptr [rsp - 80], xmm5
	vmovdqa xmmword ptr [rsp - 64], xmm3
	vpunpckhwd xmm3, xmm4, xmm1
	vpunpcklwd xmm8, xmm2, xmm0
	vpaddw xmm1, xmm2, xmm1
	vpmaddwd xmm10, xmm8, xmm9
	vpmaddwd xmm5, xmm6, xmm7
	vmovdqa xmm13, xmm7
	vmovdqa xmmword ptr [rsp + 48], xmm7
	vpunpckhwd xmm7, xmm2, xmm0
	vpbroadcastd xmm2, dword ptr [rip + int_da7ec]
	vpaddw xmm0, xmm4, xmm0
	vpunpcklwd xmm12, xmm0, xmm1
	vpunpckhwd xmm0, xmm0, xmm1
	vpmaddwd xmm1, xmm12, xmm2
	vmovdqa xmmword ptr [rsp - 48], xmm2
	vpmaddwd xmm2, xmm0, xmm2
	vpaddd xmm4, xmm10, xmm1
	vpaddd xmm10, xmm1, xmm5
	vpmaddwd xmm1, xmm9, xmm7
	vpbroadcastd xmm5, dword ptr [rip + int_da784]
	vmovdqa xmmword ptr [rsp - 128], xmm4
	vpaddd xmm14, xmm2, xmm1
	vpmaddwd xmm1, xmm13, xmm3
	vpbroadcastd xmm13, dword ptr [rip + int_da7b8]
	vpaddd xmm9, xmm2, xmm1
	vpbroadcastd xmm2, dword ptr [rip + int_da834]
	vmovdqa xmmword ptr [rsp + 16], xmm5
	vpmaddwd xmm1, xmm13, xmm6
	vpmaddwd xmm6, xmm8, xmm5
	vpmaddwd xmm3, xmm13, xmm3
	vmovdqa xmmword ptr [rsp], xmm13
	vpxor xmm13, xmm13, xmm13
	vpmaddwd xmm8, xmm12, xmm2
	vpmaddwd xmm0, xmm0, xmm2
	vmovdqa xmmword ptr [rsp + 32], xmm2
	vpaddd xmm1, xmm8, xmm1
	vpaddd xmm4, xmm8, xmm6
	vpmaddwd xmm6, xmm7, xmm5
	vpbroadcastd xmm8, dword ptr [rip + int_da7f4]
	vmovdqa xmm5, xmmword ptr [rsp - 96]
	vpaddd xmm15, xmm0, xmm3
	vmovdqa xmmword ptr [rsp - 112], xmm1
	vpaddd xmm3, xmm0, xmm6
	vpunpcklwd xmm0, xmm13, xmm11
	vpsrad xmm7, xmm0, 4
	vpmaddwd xmm1, xmm8, xmm5
	vpsubd xmm0, xmm7, xmm1
	vmovdqa xmmword ptr [rsp - 16], xmm0
	vpbroadcastd xmm0, dword ptr [rip + int_da7a8]
	vpaddd xmm7, xmm7, xmm0
	vpaddd xmm2, xmm1, xmm7
	vpunpckhwd xmm7, xmm13, xmm11
	vpsrad xmm11, xmm7, 4
	vmovdqa xmm7, xmmword ptr [rsp - 80]
	vpmaddwd xmm1, xmm8, xmm7
	vpsubd xmm6, xmm11, xmm1
	vpaddd xmm11, xmm11, xmm0
	vpaddd xmm1, xmm11, xmm1
	vpaddd xmm11, xmm4, xmm2
	vpsubd xmm2, xmm2, xmm4
	vmovdqa xmmword ptr [rsp - 32], xmm6
	vpaddd xmm4, xmm3, xmm1
	vpsubd xmm3, xmm1, xmm3
	vpsrad xmm1, xmm11, 10
	vpbroadcastd xmm11, dword ptr [rip + int_da7cc]
	vpsrad xmm2, xmm2, 10
	vpsrad xmm4, xmm4, 10
	vpsrad xmm3, xmm3, 10
	vpackssdw xmm6, xmm1, xmm4
	vmovdqa xmm1, xmmword ptr [rsp - 64]
	vpackssdw xmm12, xmm2, xmm3
	vpmaddwd xmm2, xmm11, xmm5
	vmovdqa xmm5, xmmword ptr [rsp - 128]
	vpunpcklwd xmm4, xmm13, xmm1
	vpsrad xmm4, xmm4, 4
	vpsubd xmm3, xmm4, xmm2
	vpaddd xmm4, xmm4, xmm0
	vpaddd xmm2, xmm2, xmm4
	vpmaddwd xmm4, xmm11, xmm7
	vpunpckhwd xmm7, xmm13, xmm1
	vpaddd xmm3, xmm3, xmm0
	vpsrad xmm7, xmm7, 4
	vpsubd xmm1, xmm7, xmm4
	vpaddd xmm7, xmm7, xmm0
	vpaddd xmm4, xmm4, xmm7
	vpaddd xmm7, xmm10, xmm2
	vpsubd xmm10, xmm2, xmm10
	vpaddd xmm1, xmm1, xmm0
	vpaddd xmm2, xmm9, xmm4
	vpsubd xmm4, xmm4, xmm9
	vpsrad xmm7, xmm7, 10
	vpaddd xmm9, xmm14, xmm1
	vpsubd xmm1, xmm1, xmm14
	vpsrad xmm2, xmm2, 10
	vpsrad xmm4, xmm4, 10
	vpsrad xmm1, xmm1, 10
	vpsrad xmm9, xmm9, 10
	vpackssdw xmm2, xmm7, xmm2
	vpsrad xmm7, xmm10, 10
	vpackssdw xmm4, xmm7, xmm4
	vpaddd xmm7, xmm5, xmm3
	vpsubd xmm3, xmm3, xmm5
	vmovdqa xmm5, xmmword ptr [rsp - 112]
	vpsrad xmm3, xmm3, 10
	vpsrad xmm7, xmm7, 10
	vpackssdw xmm1, xmm3, xmm1
	vpaddd xmm3, xmm0, xmmword ptr [rsp - 16]
	vpaddd xmm0, xmm0, xmmword ptr [rsp - 32]
	vpackssdw xmm7, xmm7, xmm9
	vpaddd xmm9, xmm5, xmm3
	vpsubd xmm3, xmm3, xmm5
	vpaddd xmm10, xmm15, xmm0
	vpsubd xmm0, xmm0, xmm15
	vpunpcklwd xmm5, xmm2, xmm1
	vpunpckhwd xmm1, xmm2, xmm1
	vpunpcklwd xmm2, xmm7, xmm4
	vpunpckhwd xmm4, xmm7, xmm4
	vpsrad xmm9, xmm9, 10
	vpsrad xmm10, xmm10, 10
	vpsrad xmm3, xmm3, 10
	vpsrad xmm0, xmm0, 10
	vpackssdw xmm0, xmm3, xmm0
	vpackssdw xmm9, xmm9, xmm10
	vpunpcklwd xmm3, xmm6, xmm0
	vpunpckhwd xmm0, xmm6, xmm0
	vpunpckhwd xmm6, xmm9, xmm12
	vpunpcklwd xmm7, xmm9, xmm12
	vpunpcklwd xmm9, xmm3, xmm2
	vpunpckhwd xmm2, xmm3, xmm2
	vpunpcklwd xmm3, xmm5, xmm7
	vpunpckhwd xmm5, xmm5, xmm7
	vpunpcklwd xmm7, xmm0, xmm4
	vpunpcklwd xmm10, xmm1, xmm6
	vpunpckhwd xmm4, xmm0, xmm4
	vpunpckhwd xmm6, xmm1, xmm6
	vpunpcklwd xmm0, xmm9, xmm3
	vpunpckhwd xmm3, xmm9, xmm3
	vpunpcklwd xmm9, xmm2, xmm5
	vpunpckhwd xmm1, xmm2, xmm5
	vpunpcklwd xmm2, xmm4, xmm6
	vpunpckhwd xmm15, xmm4, xmm6
	vpunpcklwd xmm5, xmm7, xmm10
	vpunpckhwd xmm14, xmm7, xmm10
	vpunpcklwd xmm4, xmm9, xmm2
	vpunpckhwd xmm6, xmm9, xmm2
	vpmaddwd xmm2, xmm11, xmm4
	vpmaddwd xmm9, xmm8, xmm6
	vmovdqa xmmword ptr [rsp - 80], xmm2
	vpmaddwd xmm2, xmm11, xmm6
	vpaddw xmm6, xmm0, xmm5
	vpsubw xmm0, xmm0, xmm5
	vpunpckhwd xmm5, xmm15, xmm1
	vpmaddwd xmm11, xmm8, xmm4
	vpunpckhwd xmm8, xmm14, xmm3
	vpunpckhwd xmm12, xmm13, xmm0
	vpsrad xmm12, xmm12, 4
	vmovdqa xmmword ptr [rsp - 64], xmm2
	vpunpcklwd xmm2, xmm13, xmm6
	vmovdqa xmmword ptr [rsp - 128], xmm2
	vpunpckhwd xmm2, xmm13, xmm6
	vmovdqa xmmword ptr [rsp - 112], xmm2
	vpunpcklwd xmm2, xmm13, xmm0
	vpunpcklwd xmm0, xmm15, xmm1
	vpaddw xmm1, xmm14, xmm1
	vmovdqa xmmword ptr [rsp - 96], xmm2
	vmovdqa xmm2, xmmword ptr [rsp]
	vpmaddwd xmm10, xmm0, xmm2
	vpmaddwd xmm13, xmm5, xmm2
	vmovdqa xmm2, xmmword ptr [rsp + 48]
	vpmaddwd xmm6, xmm0, xmm2
	vpmaddwd xmm7, xmm5, xmm2
	vmovdqa xmm2, xmmword ptr [rsp + 64]
	vmovdqa xmm0, xmmword ptr [rsp + 16]
	vpunpcklwd xmm5, xmm14, xmm3
	vpaddw xmm3, xmm15, xmm3
	vpmaddwd xmm4, xmm5, xmm2
	vpmaddwd xmm5, xmm5, xmm0
	vpmaddwd xmm2, xmm8, xmm2
	vpmaddwd xmm0, xmm8, xmm0
	vpunpcklwd xmm8, xmm3, xmm1
	vpunpckhwd xmm1, xmm3, xmm1
	vmovdqa xmm3, xmmword ptr [rsp + 32]
	vpmaddwd xmm14, xmm8, xmm3
	vpmaddwd xmm15, xmm1, xmm3
	vmovdqa xmm3, xmmword ptr [rsp - 48]
	vpmaddwd xmm8, xmm8, xmm3
	vpmaddwd xmm1, xmm1, xmm3
	vpaddd xmm3, xmm8, xmm4
	vpaddd xmm6, xmm8, xmm6
	vpaddd xmm8, xmm1, xmm2
	vpaddd xmm2, xmm1, xmm7
	vpaddd xmm7, xmm14, xmm5
	vpaddd xmm5, xmm15, xmm0
	vmovdqa xmm0, xmmword ptr [rsp - 128]
	vpaddd xmm1, xmm14, xmm10
	vpbroadcastd xmm10, dword ptr [rip + int_da788]
	vmovdqa xmmword ptr [rsp - 48], xmm1
	vpaddd xmm1, xmm15, xmm13
	vpsrad xmm13, xmm0, 4
	vmovdqa xmm0, xmmword ptr [rsp - 112]
	vpsubd xmm4, xmm13, xmm11
	vpaddd xmm13, xmm13, xmm10
	vpaddd xmm13, xmm11, xmm13
	vpaddd xmm4, xmm10, xmm4
	vpsrad xmm14, xmm0, 4
	vmovdqa xmm0, xmmword ptr [rsp - 96]
	vpsubd xmm11, xmm14, xmm9
	vpaddd xmm14, xmm14, xmm10
	vpaddd xmm9, xmm9, xmm14
	vpaddd xmm14, xmm13, xmm7
	vpsubd xmm7, xmm13, xmm7
	vpaddd xmm13, xmm9, xmm5
	vpsubd xmm5, xmm9, xmm5
	vpsrad xmm9, xmm14, 17
	vpsrad xmm7, xmm7, 17
	vpsrad xmm13, xmm13, 17
	vpsrad xmm5, xmm5, 17
	vpackssdw xmm9, xmm9, xmm13
	vpackssdw xmm5, xmm7, xmm5
	vpsrad xmm13, xmm0, 4
	vmovdqa xmm0, xmmword ptr [rsp - 80]
	vpsubd xmm7, xmm13, xmm0
	vpaddd xmm13, xmm13, xmm10
	vpaddd xmm13, xmm13, xmm0
	vmovdqa xmm0, xmmword ptr [rsp - 64]
	vpaddd xmm15, xmm13, xmm6
	vpsubd xmm6, xmm13, xmm6
	vpsrad xmm6, xmm6, 17
	vpsubd xmm14, xmm12, xmm0
	vpaddd xmm12, xmm12, xmm10
	vpaddd xmm12, xmm12, xmm0
	vmovdqa xmm0, xmmword ptr [rsp - 48]
	vpaddd xmm13, xmm12, xmm2
	vpsubd xmm12, xmm12, xmm2
	vpsrad xmm2, xmm15, 17
	vpsrad xmm13, xmm13, 17
	vpackssdw xmm2, xmm2, xmm13
	vpackuswb xmm2, xmm9, xmm2
	vpsrad xmm9, xmm12, 17
	vpackssdw xmm6, xmm6, xmm9
	vpackuswb xmm5, xmm6, xmm5
	vpaddd xmm6, xmm10, xmm7
	vpaddd xmm7, xmm14, xmm10
	vpaddd xmm9, xmm3, xmm6
	vpsubd xmm3, xmm6, xmm3
	vpaddd xmm6, xmm8, xmm7
	vpsubd xmm7, xmm7, xmm8
	vpsrad xmm3, xmm3, 17
	vpsrad xmm7, xmm7, 17
	vpsrad xmm8, xmm9, 17
	vpsrad xmm6, xmm6, 17
	vpackssdw xmm3, xmm3, xmm7
	vpaddd xmm7, xmm11, xmm10
	vpackssdw xmm6, xmm8, xmm6
	vpaddd xmm8, xmm0, xmm4
	vpsubd xmm0, xmm4, xmm0
	vpaddd xmm4, xmm1, xmm7
	vpsubd xmm1, xmm7, xmm1
	vpsrad xmm7, xmm8, 17
	vpsrad xmm0, xmm0, 17
	vpsrad xmm4, xmm4, 17
	vpsrad xmm1, xmm1, 17
	vpackssdw xmm4, xmm7, xmm4
	vpackssdw xmm0, xmm0, xmm1
	vpackuswb xmm0, xmm0, xmm3
	vpackuswb xmm4, xmm6, xmm4
	vpunpcklbw xmm1, xmm2, xmm0
	vpunpckhbw xmm0, xmm2, xmm0
	vpunpcklbw xmm2, xmm4, xmm5
	vpunpckhbw xmm3, xmm4, xmm5
	vpunpcklbw xmm4, xmm1, xmm2
	vpunpckhbw xmm1, xmm1, xmm2
	vpunpcklbw xmm2, xmm0, xmm3
	vpunpckhbw xmm0, xmm0, xmm3
	vpunpcklbw xmm3, xmm4, xmm2
	vpunpckhbw xmm2, xmm4, xmm2
	vmovq qword ptr [rdi], xmm3
	vpextrq qword ptr [rdi + rax], xmm3, 1
	add rdi, rax
	vpunpcklbw xmm3, xmm1, xmm0
	vpunpckhbw xmm0, xmm1, xmm0
	vmovq qword ptr [rax + rdi], xmm2
	add rdi, rax
	vpextrq qword ptr [rax + rdi], xmm2, 1
	add rdi, rax
	vmovq qword ptr [rax + rdi], xmm3
	add rdi, rax
	vpextrq qword ptr [rax + rdi], xmm3, 1
	add rdi, rax
	vmovq qword ptr [rax + rdi], xmm0
	add rdi, rax
	vpextrq qword ptr [rax + rdi], xmm0, 1
	add rsp, 88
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
	.size stbi__idct_simd, . - stbi__idct_simd
.endif

.ifndef FROM_C_stbi__YCbCr_to_RGB_simd
	.section .text.stbi__YCbCr_to_RGB_simd,"ax",@progbits
	.globl stbi__YCbCr_to_RGB_simd
	.type stbi__YCbCr_to_RGB_simd,@function
stbi__YCbCr_to_RGB_simd:
	push rbp
	push r15
	push r14
	push r12
	push rbx
	xor r10d, r10d
	cmp r9d, 4
	jne .L57ffa
	cmp r8d, 8
	jl .L57ffa
	vpbroadcastb xmm0, byte ptr [rip + byte_dc30a]
	vpbroadcastw xmm2, word ptr [rip + short_dc30c]
	vpbroadcastw xmm3, word ptr [rip + short_dc30e]
	vpbroadcastw xmm4, word ptr [rip + short_dc310]
	vpbroadcastw xmm5, word ptr [rip + short_dc312]
	vpbroadcastw xmm6, word ptr [rip + short_dc314]
	mov eax, r8d
	xor r10d, r10d
	vpxor xmm1, xmm1, xmm1
	nop
.L57f60:
	vmovq xmm9, qword ptr [rdx + r10]
	vmovq xmm8, qword ptr [rcx + r10]
	vmovq xmm7, qword ptr [rsi + r10]
	mov r11, r10
	add r10, 8
	add r11, 15
	vpxor xmm9, xmm9, xmm0
	vpxor xmm8, xmm8, xmm0
	vpunpcklbw xmm7, xmm0, xmm7
	vpunpcklbw xmm9, xmm1, xmm9
	vpunpcklbw xmm8, xmm1, xmm8
	vpsrlw xmm7, xmm7, 4
	vpmulhw xmm11, xmm9, xmm3
	vpmulhw xmm10, xmm8, xmm2
	vpmulhw xmm9, xmm9, xmm4
	vpmulhw xmm8, xmm8, xmm5
	vpaddw xmm11, xmm11, xmm7
	vpaddw xmm10, xmm10, xmm7
	vpaddw xmm7, xmm9, xmm7
	vpaddw xmm8, xmm11, xmm8
	vpsraw xmm9, xmm10, 4
	vpsraw xmm7, xmm7, 4
	vpsraw xmm8, xmm8, 4
	vpackuswb xmm7, xmm9, xmm7
	vpackuswb xmm8, xmm8, xmm6
	vpunpcklbw xmm9, xmm7, xmm8
	vpunpckhbw xmm7, xmm7, xmm8
	vpunpcklwd xmm8, xmm9, xmm7
	vpunpckhwd xmm7, xmm9, xmm7
	vmovdqu xmmword ptr [rdi], xmm8
	vmovdqu xmmword ptr [rdi + 16], xmm7
	add rdi, 32
	cmp r11, rax
	jb .L57f60
.L57ffa:
	cmp r10d, r8d
	jge .L580df
	movsxd rax, r9d
	mov r9d, r10d
	mov r8d, r8d
	add rdi, 3
	mov r10d, 255
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L58020:
	movzx ebx, byte ptr [rcx + r9]
	movzx ebp, byte ptr [rdx + r9]
	movzx r11d, byte ptr [rsi + r9]
	add ebx, -128
	add ebp, -128
	shl r11d, 20
	imul r14d, ebx, 1470208
	imul ebx, ebx, 4294218496
	imul r15d, ebp, 4294606336
	lea ebx, [rbx + r11 + 524288]
	and r15d, 4294901760
	lea r14d, [r14 + r11 + 524288]
	add r15d, ebx
	imul ebx, ebp, 1858048
	mov ebp, r15d
	sar ebp, 20
	lea r11d, [rbx + r11 + 524288]
	mov ebx, r14d
	sar r14d, 31
	sar ebx, 20
	mov r12d, r11d
	andn ebx, r14d, ebx
	sar r12d, 20
	cmp ebx, 255
	cmovge ebx, r10d
	sar r15d, 31
	andn ebp, r15d, ebp
	mov byte ptr [rdi - 3], bl
	cmp ebp, 255
	cmovge ebp, r10d
	sar r11d, 31
	andn r11d, r11d, r12d
	mov byte ptr [rdi - 2], bpl
	cmp r11d, 255
	cmovge r11d, r10d
	inc r9
	mov byte ptr [rdi - 1], r11b
	mov byte ptr [rdi], -1
	add rdi, rax
	cmp r8, r9
	jne .L58020
.L580df:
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
	.size stbi__YCbCr_to_RGB_simd, . - stbi__YCbCr_to_RGB_simd
.endif

.ifndef FROM_C_stbi__resample_row_hv_2_simd
	.section .text.stbi__resample_row_hv_2_simd,"ax",@progbits
	.globl stbi__resample_row_hv_2_simd
	.type stbi__resample_row_hv_2_simd,@function
stbi__resample_row_hv_2_simd:
	mov rax, rdi
	movzx r8d, byte ptr [rsi]
	movzx edi, byte ptr [rdx]
	cmp ecx, 1
	jne .L58116
	movzx ecx, r8w
	movzx edx, di
	lea ecx, [rcx + 2*rcx]
	lea ecx, [rdx + rcx + 2]
	shr ecx, 2
	mov byte ptr [rax + 1], cl
	mov byte ptr [rax], cl
	ret
.L58116:
	movzx r8d, r8w
	movzx r10d, di
	lea edi, [rcx - 1]
	lea r8d, [r8 + 2*r8]
	add r10d, r8d
	and edi, -8
	jle .L581fa
	vpbroadcastw xmm0, word ptr [rip + short_dc316]
	mov edi, edi
	xor r11d, r11d
	mov r8d, r10d
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L58150:
	vpmovzxbw xmm1, qword ptr [rdx + r11]
	vpmovzxbw xmm2, qword ptr [rsi + r11]
	movzx r9d, byte ptr [rdx + r11 + 8]
	vpsubw xmm1, xmm1, xmm2
	vpsllw xmm2, xmm2, 2
	vpaddw xmm1, xmm2, xmm1
	vpslldq xmm2, xmm1, 2
	vpsrldq xmm3, xmm1, 2
	vpsllw xmm4, xmm1, 2
	vpinsrw xmm2, xmm2, r8d, 0
	movzx r8d, byte ptr [rsi + r11 + 8]
	vpaddw xmm4, xmm4, xmm0
	vpsubw xmm2, xmm2, xmm1
	vpaddw xmm2, xmm2, xmm4
	lea r8d, [r8 + 2*r8]
	add r9d, r8d
	vpinsrw xmm3, xmm3, r9d, 7
	vpsubw xmm1, xmm3, xmm1
	vpaddw xmm1, xmm1, xmm4
	vpunpcklwd xmm3, xmm2, xmm1
	vpunpckhwd xmm1, xmm2, xmm1
	vpsrlw xmm2, xmm3, 4
	vpsrlw xmm1, xmm1, 4
	vpackuswb xmm1, xmm2, xmm1
	vmovdqu xmmword ptr [rax + 2*r11], xmm1
	movzx r9d, byte ptr [rsi + r11 + 7]
	movzx r8d, byte ptr [rdx + r11 + 7]
	add r11, 8
	lea r9d, [r9 + 2*r9]
	add r8d, r9d
	cmp r11, rdi
	jb .L58150
	movzx edi, byte ptr [rsi + r11]
	movzx r9d, byte ptr [rdx + r11]
	lea r10d, [rdi + 2*rdi]
	add r10d, r9d
	jmp .L58200
.L581fa:
	xor r11d, r11d
	mov r8d, r10d
.L58200:
	push rbp
	push r15
	push r14
	push r13
	push r12
	push rbx
	lea edi, [r10 + 2*r10]
	mov r14d, r11d
	lea edi, [r8 + rdi + 8]
	mov r8d, r11d
	shr edi, 4
	or r8d, 1
	mov byte ptr [rax + 2*r14], dil
	cmp r8d, ecx
	jge .L5829b
	mov r9, r14
	mov r8d, ecx
	lea rdi, [r14 + 1]
	not r9
	add r9, r8
	cmp r9, 32
	jae .L582b9
.L5823f:
	lea r9, [rdi + rdi]
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L58250:
	movzx r11d, byte ptr [rsi + rdi]
	movzx ebx, byte ptr [rdx + rdi]
	mov r14d, r9d
	inc rdi
	add r9, 2
	and r14d, -2
	lea r11d, [r11 + 2*r11]
	add ebx, r11d
	lea r11d, [r10 + 2*r10]
	lea r11d, [r11 + rbx + 8]
	shr r11d, 4
	mov byte ptr [rax + r14 - 1], r11b
	lea r11d, [rbx + 2*rbx]
	lea r10d, [r10 + r11 + 8]
	shr r10d, 4
	mov byte ptr [rax + r14], r10b
	mov r10d, ebx
	cmp r8, rdi
	jne .L58250
	jmp .L5829e
.L5829b:
	mov ebx, r10d
.L5829e:
	add ebx, 2
	movsxd rcx, ecx
	shr ebx, 2
	mov byte ptr [rax + 2*rcx - 1], bl
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
.L582b9:
	mov rbx, r8
	lea r15d, [r11 + r11 + 2]
	sub rbx, r14
	lea r12, [rax + r15]
	lea r13, [r12 + 2*rbx - 4]
	cmp r13, r12
	jb .L5823f
	lea r15, [rax + r15 - 1]
	lea r12, [r12 + 2*rbx - 5]
	cmp r12, r15
	jb .L5823f
	mov ebp, 2147483646
	add rbx, -2
	sub ebp, r11d
	mov r15d, ebx
	and r15d, 2147483647
	and ebp, 2147483647
	cmp ebp, r15d
	jb .L5823f
	cmp rbx, 2147483647
	ja .L5823f
	lea r12d, [r11 + 1]
	lea r11d, [r11 + r11 + 2]
	lea rbx, [rsi + rdi]
	lea r15, [rsi + r8]
	lea rbp, [rdx + r8]
	and r12d, 2147483647
	lea r13, [rax + r11 - 1]
	add r12, r8
	add r12, r12
	sub r12, r14
	sub r12, r14
	lea r11, [r12 + rax - 3]
	lea r12, [rdx + rdi]
	cmp rbx, r11
	setb bl
	cmp r13, r15
	setb r15b
	cmp r12, r11
	setb r11b
	cmp r13, rbp
	setb bpl
	test bl, r15b
	jne .L5823f
	and r11b, bpl
	jne .L5823f
	vmovd xmm0, r10d
	vpbroadcastd ymm1, dword ptr [rip + int_da824]
	vpbroadcastd ymm2, dword ptr [rip + int_da798]
	mov r11, r9
	lea r10, [rsi + r14 + 1]
	lea rbx, [rdx + r14 + 1]
	lea r14, [r14 + r14 + 2]
	xor r15d, r15d
	and r11, -32
	add rdi, r11
	vpbroadcastd ymm3, xmm0
	vpbroadcastd ymm0, dword ptr [rip + int_da7d8]
	nop
.L583c0:
	vpmovzxbd ymm6, qword ptr [r10 + r15]
	vpmovzxbd ymm7, qword ptr [r10 + r15 + 8]
	vpmovzxbd ymm4, qword ptr [r10 + r15 + 24]
	vpmovzxbd ymm8, qword ptr [rbx + r15]
	vpmovzxbd ymm9, qword ptr [rbx + r15 + 8]
	vpmovzxbd ymm5, qword ptr [r10 + r15 + 16]
	vpmovzxbd ymm11, qword ptr [rbx + r15 + 16]
	mov r12d, r14d
	add r14, 64
	and r12d, -2
	vpmaddwd ymm6, ymm6, ymm0
	vpmaddwd ymm7, ymm7, ymm0
	vpmaddwd ymm10, ymm4, ymm0
	vpmaddwd ymm5, ymm5, ymm0
	vpaddd ymm4, ymm8, ymm6
	vpaddd ymm6, ymm9, ymm7
	vpmovzxbd ymm7, qword ptr [rbx + r15 + 24]
	vpaddd ymm8, ymm11, ymm5
	add r15, 32
	vperm2i128 ymm5, ymm3, ymm4, 33
	vperm2i128 ymm9, ymm6, ymm8, 33
	vpaddd ymm3, ymm10, ymm7
	vperm2i128 ymm7, ymm4, ymm6, 33
	vperm2i128 ymm10, ymm8, ymm3, 33
	vpalignr ymm5, ymm4, ymm5, 12
	vpalignr ymm9, ymm8, ymm9, 12
	vpaddd ymm14, ymm5, ymm4
	vpaddd ymm13, ymm5, ymm5
	vpaddd ymm11, ymm9, ymm9
	vpmaddwd ymm4, ymm4, ymm0
	vpaddd ymm13, ymm14, ymm13
	vpaddd ymm13, ymm13, ymm1
	vpsrld ymm13, ymm13, 4
	vpaddd ymm4, ymm4, ymm1
	vpand ymm13, ymm13, ymm2
	vpaddd ymm4, ymm5, ymm4
	vpalignr ymm7, ymm6, ymm7, 12
	vpsrld ymm4, ymm4, 4
	vpaddd ymm14, ymm7, ymm6
	vpaddd ymm12, ymm7, ymm7
	vpalignr ymm10, ymm3, ymm10, 12
	vpmaddwd ymm6, ymm6, ymm0
	vpand ymm4, ymm4, ymm2
	vpaddd ymm12, ymm14, ymm12
	vpaddd ymm14, ymm9, ymm8
	vpaddd ymm15, ymm10, ymm10
	vpmaddwd ymm8, ymm8, ymm0
	vpaddd ymm11, ymm14, ymm11
	vpaddd ymm14, ymm10, ymm3
	vpaddd ymm12, ymm12, ymm1
	vpaddd ymm14, ymm14, ymm15
	vpmaddwd ymm15, ymm3, ymm0
	vpaddd ymm11, ymm11, ymm1
	vpsrld ymm12, ymm12, 4
	vpaddd ymm14, ymm14, ymm1
	vpsrld ymm11, ymm11, 4
	vpaddd ymm6, ymm6, ymm1
	vpand ymm12, ymm12, ymm2
	vpaddd ymm8, ymm8, ymm1
	vpsrld ymm14, ymm14, 4
	vpaddd ymm6, ymm7, ymm6
	vpand ymm11, ymm11, ymm2
	vpackusdw ymm5, ymm13, ymm12
	vpaddd ymm8, ymm9, ymm8
	vpand ymm9, ymm14, ymm2
	vpsrld ymm6, ymm6, 4
	vpermq ymm5, ymm5, 216
	vpaddd ymm15, ymm15, ymm1
	vpsrld ymm7, ymm8, 4
	vpackusdw ymm8, ymm11, ymm9
	vpand ymm6, ymm6, ymm2
	vpaddd ymm10, ymm10, ymm15
	vpand ymm7, ymm7, ymm2
	vpackusdw ymm4, ymm4, ymm6
	vpermq ymm8, ymm8, 216
	vpsrld ymm9, ymm10, 4
	vpermq ymm4, ymm4, 216
	vpand ymm9, ymm9, ymm2
	vpackuswb ymm5, ymm5, ymm8
	vpackusdw ymm7, ymm7, ymm9
	vpermq ymm7, ymm7, 216
	vpackuswb ymm4, ymm4, ymm7
	vpunpcklbw ymm6, ymm5, ymm4
	vpunpckhbw ymm4, ymm5, ymm4
	vmovdqu ymmword ptr [rax + r12 + 31], ymm4
	vmovdqu ymmword ptr [rax + r12 - 1], ymm6
	cmp r11, r15
	jne .L583c0
	vextracti128 xmm0, ymm3, 1
	vpextrd r10d, xmm0, 3
	mov ebx, r10d
	cmp r9, r11
	jne .L5823f
	jmp .L5829e
	int3
	int3
	int3
	.size stbi__resample_row_hv_2_simd, . - stbi__resample_row_hv_2_simd
.endif

.ifndef FROM_C_stbi__resample_row_v_2
	.section .text.stbi__resample_row_v_2,"ax",@progbits
	.globl stbi__resample_row_v_2
	.type stbi__resample_row_v_2,@function
stbi__resample_row_v_2:
	mov rax, rdi
	test ecx, ecx
	jle .L585e1
	mov edi, ecx
	cmp ecx, 16
	jae .L585e5
	xor r8d, r8d
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L585c0:
	movzx ecx, byte ptr [rsi + r8]
	movzx r9d, byte ptr [rdx + r8]
	lea ecx, [rcx + 2*rcx]
	lea ecx, [r9 + rcx + 2]
	shr ecx, 2
	mov byte ptr [rax + r8], cl
	inc r8
	cmp rdi, r8
	jne .L585c0
.L585e1:
	vzeroupper
	ret
.L585e5:
	mov r9, rax
	xor r8d, r8d
	sub r9, rsi
	cmp r9, 32
	jb .L585c0
	mov r9, rax
	sub r9, rdx
	cmp r9, 32
	jb .L585c0
	cmp ecx, 32
	jae .L5867b
	xor r8d, r8d
.L58608:
	vpbroadcastw ymm0, word ptr [rip + short_dc31a]
	vpbroadcastw ymm1, word ptr [rip + short_dc318]
	mov rcx, r8
	mov r8d, edi
	and r8d, 2147483632
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L58630:
	vpmovzxbw ymm2, xmmword ptr [rsi + rcx]
	vpmovzxbw ymm4, xmmword ptr [rdx + rcx]
	vpaddw ymm3, ymm2, ymm2
	vpaddw ymm2, ymm4, ymm2
	vpaddw ymm2, ymm2, ymm3
	vpaddw ymm2, ymm2, ymm0
	vpsrlw ymm2, ymm2, 2
	vpand ymm2, ymm2, ymm1
	vextracti128 xmm3, ymm2, 1
	vpackuswb xmm2, xmm2, xmm3
	vmovdqu xmmword ptr [rax + rcx], xmm2
	add rcx, 16
	cmp r8, rcx
	jne .L58630
	cmp r8, rdi
	jne .L585c0
	jmp .L585e1
.L5867b:
	vpbroadcastw ymm0, word ptr [rip + short_dc31a]
	vpbroadcastw ymm1, word ptr [rip + short_dc318]
	mov r8d, edi
	xor ecx, ecx
	and r8d, 2147483616
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L586a0:
	vpmovzxbw ymm2, xmmword ptr [rsi + rcx]
	vpmovzxbw ymm3, xmmword ptr [rsi + rcx + 16]
	vpmovzxbw ymm5, xmmword ptr [rdx + rcx + 16]
	vpmovzxbw ymm6, xmmword ptr [rdx + rcx]
	vpaddw ymm4, ymm3, ymm3
	vpaddw ymm3, ymm5, ymm3
	vpaddw ymm7, ymm2, ymm2
	vpaddw ymm2, ymm6, ymm2
	vpaddw ymm2, ymm2, ymm7
	vpaddw ymm3, ymm3, ymm4
	vpaddw ymm3, ymm3, ymm0
	vpaddw ymm2, ymm2, ymm0
	vpsrlw ymm2, ymm2, 2
	vpsrlw ymm3, ymm3, 2
	vpand ymm3, ymm3, ymm1
	vpand ymm2, ymm2, ymm1
	vpackuswb ymm2, ymm2, ymm3
	vpermq ymm2, ymm2, 216
	vmovdqu ymmword ptr [rax + rcx], ymm2
	add rcx, 32
	cmp r8, rcx
	jne .L586a0
	cmp r8, rdi
	je .L585e1
	test dil, 16
	je .L585c0
	jmp .L58608
	int3
	int3
	int3
	int3
	.size stbi__resample_row_v_2, . - stbi__resample_row_v_2
.endif

.ifndef FROM_C_stbi__resample_row_h_2
	.section .text.stbi__resample_row_h_2,"ax",@progbits
	.globl stbi__resample_row_h_2
	.type stbi__resample_row_h_2,@function
stbi__resample_row_h_2:
	movzx edx, byte ptr [rsi]
	mov rax, rdi
	cmp ecx, 1
	jne .L58731
	mov byte ptr [rax + 1], dl
	mov byte ptr [rax], dl
	ret
.L58731:
	movzx edx, dl
	mov byte ptr [rax], dl
	movzx edx, dx
	movzx edi, byte ptr [rsi + 1]
	lea edx, [rdx + 2*rdx]
	lea edx, [rdi + rdx + 2]
	mov edi, 2
	shr edx, 2
	mov byte ptr [rax + 1], dl
	lea edx, [rcx - 1]
	cmp ecx, 3
	jl .L58a3f
	mov edi, edx
	mov r10d, 1
	lea r8, [rdi - 1]
	cmp r8, 16
	jb .L58a00
	mov r11d, ecx
	lea r9, [rax + 2]
	add r11, rsi
	cmp r9, r11
	jae .L5878d
	lea r9, [rax + 2*rdi]
	cmp r9, rsi
	ja .L58a00
.L5878d:
	cmp r8, 32
	jae .L58886
	xor r9d, r9d
.L5879a:
	vpbroadcastd ymm0, dword ptr [rip + int_da7d8]
	vpbroadcastd ymm1, dword ptr [rip + int_da7d0]
	vpbroadcastd ymm2, dword ptr [rip + int_da798]
	mov r11, r8
	and r11, -16
	lea r10, [r11 + 1]
.L587c0:
	vpmovzxbd ymm3, qword ptr [rsi + r9 + 1]
	vpmovzxbd ymm4, qword ptr [rsi + r9 + 9]
	vpmovzxbd ymm5, qword ptr [rsi + r9]
	vpmovzxbd ymm6, qword ptr [rsi + r9 + 8]
	vpmovzxbd ymm8, qword ptr [rsi + r9 + 2]
	vpmovzxbd ymm7, qword ptr [rsi + r9 + 10]
	vpmaddwd ymm4, ymm4, ymm0
	vpmaddwd ymm3, ymm3, ymm0
	vpaddd ymm3, ymm3, ymm1
	vpaddd ymm4, ymm4, ymm1
	vpaddd ymm6, ymm4, ymm6
	vpaddd ymm5, ymm3, ymm5
	vpaddd ymm4, ymm4, ymm7
	vpaddd ymm3, ymm8, ymm3
	vpsrld ymm5, ymm5, 2
	vpsrld ymm6, ymm6, 2
	vpsrld ymm3, ymm3, 2
	vpsrld ymm4, ymm4, 2
	vpand ymm6, ymm6, ymm2
	vpand ymm5, ymm5, ymm2
	vpand ymm4, ymm4, ymm2
	vpand ymm3, ymm3, ymm2
	vpackusdw ymm5, ymm5, ymm6
	vpackusdw ymm3, ymm3, ymm4
	vextracti128 xmm6, ymm5, 1
	vextracti128 xmm4, ymm3, 1
	vpackuswb xmm5, xmm5, xmm6
	vpackuswb xmm3, xmm3, xmm4
	vpshufd xmm5, xmm5, 216
	vpshufd xmm3, xmm3, 216
	vpunpcklbw xmm4, xmm5, xmm3
	vpunpckhbw xmm3, xmm5, xmm3
	vmovdqu xmmword ptr [rax + 2*r9 + 18], xmm3
	vmovdqu xmmword ptr [rax + 2*r9 + 2], xmm4
	add r9, 16
	cmp r11, r9
	jne .L587c0
	cmp r8, r11
	jne .L58a00
	jmp .L58a3c
.L58886:
	vpbroadcastd ymm0, dword ptr [rip + int_da7d8]
	vpbroadcastd ymm1, dword ptr [rip + int_da7d0]
	vpbroadcastd ymm2, dword ptr [rip + int_da798]
	mov r9, r8
	xor r10d, r10d
	and r9, -32
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L588b0:
	vpmovzxbd ymm5, qword ptr [rsi + r10 + 17]
	vpmovzxbd ymm6, qword ptr [rsi + r10 + 25]
	vpmovzxbd ymm9, qword ptr [rsi + r10 + 16]
	vpmovzxbd ymm10, qword ptr [rsi + r10 + 24]
	vpmovzxbd ymm3, qword ptr [rsi + r10 + 1]
	vpmovzxbd ymm4, qword ptr [rsi + r10 + 9]
	vpmovzxbd ymm7, qword ptr [rsi + r10]
	vpmovzxbd ymm8, qword ptr [rsi + r10 + 8]
	vpmovzxbd ymm13, qword ptr [rsi + r10 + 2]
	vpmovzxbd ymm11, qword ptr [rsi + r10 + 18]
	vpmovzxbd ymm12, qword ptr [rsi + r10 + 26]
	vpmaddwd ymm6, ymm6, ymm0
	vpmaddwd ymm5, ymm5, ymm0
	vpmaddwd ymm4, ymm4, ymm0
	vpmaddwd ymm3, ymm3, ymm0
	vpaddd ymm5, ymm5, ymm1
	vpaddd ymm6, ymm6, ymm1
	vpaddd ymm3, ymm3, ymm1
	vpaddd ymm4, ymm4, ymm1
	vpaddd ymm10, ymm10, ymm6
	vpaddd ymm9, ymm9, ymm5
	vpaddd ymm7, ymm3, ymm7
	vpaddd ymm8, ymm8, ymm4
	vpaddd ymm6, ymm12, ymm6
	vpaddd ymm5, ymm11, ymm5
	vpaddd ymm3, ymm13, ymm3
	vpsrld ymm9, ymm9, 2
	vpsrld ymm10, ymm10, 2
	vpsrld ymm7, ymm7, 2
	vpsrld ymm8, ymm8, 2
	vpsrld ymm3, ymm3, 2
	vpsrld ymm5, ymm5, 2
	vpsrld ymm6, ymm6, 2
	vpand ymm10, ymm10, ymm2
	vpand ymm9, ymm9, ymm2
	vpand ymm8, ymm8, ymm2
	vpand ymm7, ymm7, ymm2
	vpand ymm6, ymm6, ymm2
	vpand ymm5, ymm5, ymm2
	vpand ymm3, ymm3, ymm2
	vpackusdw ymm9, ymm9, ymm10
	vpmovzxbd ymm10, qword ptr [rsi + r10 + 10]
	vpackusdw ymm7, ymm7, ymm8
	vpackusdw ymm5, ymm5, ymm6
	vpermq ymm9, ymm9, 216
	vpermq ymm7, ymm7, 216
	vpermq ymm5, ymm5, 216
	vpackuswb ymm7, ymm7, ymm9
	vpaddd ymm4, ymm10, ymm4
	vpsrld ymm4, ymm4, 2
	vpand ymm4, ymm4, ymm2
	vpackusdw ymm3, ymm3, ymm4
	vpermq ymm3, ymm3, 216
	vpackuswb ymm3, ymm3, ymm5
	vpunpcklbw ymm4, ymm7, ymm3
	vpunpckhbw ymm3, ymm7, ymm3
	vmovdqu ymmword ptr [rax + 2*r10 + 34], ymm3
	vmovdqu ymmword ptr [rax + 2*r10 + 2], ymm4
	add r10, 32
	cmp r9, r10
	jne .L588b0
	cmp r8, r9
	je .L58a3c
	test r8b, 16
	jne .L5879a
	or r9, 1
	mov r10, r9
	.byte 0x0f,0x1f,0x40,0x00
.L58a00:
	movzx r8d, byte ptr [rsi + r10]
	movzx r9d, byte ptr [rsi + r10 - 1]
	lea r8d, [r8 + 2*r8]
	lea r9d, [r9 + r8 + 2]
	shr r9d, 2
	mov byte ptr [rax + 2*r10], r9b
	movzx r9d, byte ptr [rsi + r10 + 1]
	lea r8d, [r9 + r8 + 2]
	lea r9, [r10 + 1]
	shr r8d, 2
	mov byte ptr [rax + 2*r10 + 1], r8b
	mov r10, r9
	cmp rdi, r9
	jne .L58a00
.L58a3c:
	lea edi, [rdx + rdx]
.L58a3f:
	movsxd rcx, ecx
	movsxd rdx, edx
	mov edi, edi
	movzx ecx, byte ptr [rsi + rcx - 2]
	movzx r8d, byte ptr [rsi + rdx]
	lea ecx, [rcx + 2*rcx]
	lea ecx, [r8 + rcx + 2]
	shr ecx, 2
	mov byte ptr [rax + rdi], cl
	movzx ecx, byte ptr [rsi + rdx]
	mov byte ptr [rax + rdi + 1], cl
	vzeroupper
	ret
	int3
	int3
	int3
	int3
	int3
	.size stbi__resample_row_h_2, . - stbi__resample_row_h_2
.endif

.ifndef FROM_C_stbi__resample_row_generic
	.section .text.stbi__resample_row_generic,"ax",@progbits
	.globl stbi__resample_row_generic
	.type stbi__resample_row_generic,@function
stbi__resample_row_generic:
	mov rax, rdi
	test ecx, ecx
	jle .L58b79
	push rbp
	push r15
	push r14
	push r12
	push rbx
	mov edx, r8d
	mov ecx, ecx
	lea r10, [rax + 96]
	xor r11d, r11d
	xor ebx, ebx
	mov edi, edx
	mov r9d, edx
	and edi, 2147483520
	and r9d, 2147483632
	jmp .L58abf
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L58ab0:
	inc rbx
	add r11d, r8d
	cmp rbx, rcx
	je .L58b71
.L58abf:
	test r8d, r8d
	jle .L58ab0
	movzx ebp, byte ptr [rsi + rbx]
	mov r15d, r11d
	lea r14, [rax + r15]
	cmp r8d, 16
	jae .L58ae0
	xor r15d, r15d
	jmp .L58b60
	nop dword ptr [rax]
.L58ae0:
	cmp r8d, 128
	jae .L58aee
	xor r12d, r12d
	jmp .L58b34
.L58aee:
	vmovd xmm0, ebp
	add r15, r10
	xor r12d, r12d
	vpbroadcastb ymm0, xmm0
	nop dword ptr [rax]
.L58b00:
	vmovdqu ymmword ptr [r15 + r12 - 96], ymm0
	vmovdqu ymmword ptr [r15 + r12 - 64], ymm0
	vmovdqu ymmword ptr [r15 + r12 - 32], ymm0
	vmovdqu ymmword ptr [r15 + r12], ymm0
	sub r12, -128
	cmp rdi, r12
	jne .L58b00
	cmp rdi, rdx
	je .L58ab0
	mov r12, rdi
	mov r15, rdi
	test dl, 112
	je .L58b60
.L58b34:
	vmovd xmm0, ebp
	vpbroadcastb xmm0, xmm0
	nop dword ptr [rax]
.L58b40:
	vmovdqu xmmword ptr [r14 + r12], xmm0
	add r12, 16
	cmp r9, r12
	jne .L58b40
	mov r15, r9
	cmp r9, rdx
	je .L58ab0
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L58b60:
	mov byte ptr [r14 + r15], bpl
	inc r15
	cmp rdx, r15
	jne .L58b60
	jmp .L58ab0
.L58b71:
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
.L58b79:
	vzeroupper
	ret
	int3
	int3
	int3
	.size stbi__resample_row_generic, . - stbi__resample_row_generic
.endif

.ifndef FROM_C_stbi__jpeg_decode_block
	.section .text.stbi__jpeg_decode_block,"ax",@progbits
	.globl stbi__jpeg_decode_block
	.type stbi__jpeg_decode_block,@function
stbi__jpeg_decode_block:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	cmp dword ptr [rdi + 18468], 15
	mov r13d, r9d
	mov r12, r8
	mov r15, rcx
	mov r14, rdx
	mov rbx, rdi
	mov qword ptr [rbp - 48], rsi
	jg .L58bc6
	mov rdi, rbx
	call stbi__grow_buffer_unsafe
	cmp dword ptr [rbx + 18468], 15
	jg .L58bc6
	mov rdi, rbx
	call stbi__grow_buffer_unsafe
.L58bc6:
	mov ecx, dword ptr [rbx + 18464]
	mov eax, ecx
	shr eax, 23
	movzx eax, byte ptr [r14 + rax]
	cmp rax, 255
	je .L58d0c
	movzx esi, byte ptr [r14 + rax + 1280]
	mov edx, dword ptr [rbx + 18468]
	sub edx, esi
	jl .L58d44
	shlx ecx, ecx, esi
	mov dword ptr [rbx + 18464], ecx
	mov dword ptr [rbx + 18468], edx
.L58c0a:
	movzx r14d, byte ptr [r14 + rax + 1024]
	lea r9, [rip + aBadHuffmanCode]
	cmp r14d, 15
	ja .L58d4b
	mov rax, qword ptr [rbp - 48]
	vxorps xmm0, xmm0, xmm0
	mov qword ptr [rbp - 56], r12
	xor r12d, r12d
	vmovups ymmword ptr [rax + 96], ymm0
	vmovups ymmword ptr [rax + 64], ymm0
	vmovups ymmword ptr [rax + 32], ymm0
	vmovups ymmword ptr [rax], ymm0
	test r14d, r14d
	je .L58cb6
	mov eax, dword ptr [rbx + 18468]
	cmp eax, r14d
	jge .L58c6e
	mov rdi, rbx
	vzeroupper
	call stbi__grow_buffer_unsafe
	mov eax, dword ptr [rbx + 18468]
	lea r9, [rip + aBadHuffmanCode]
.L58c6e:
	sub eax, r14d
	jl .L58cb6
	mov esi, dword ptr [rbx + 18464]
	mov ecx, r14d
	lea rdi, [rip + data_dd130]
	xor r12d, r12d
	mov edx, esi
	rol edx, cl
	mov ecx, r14d
	mov edi, dword ptr [rdi + 4*rcx]
	andn r8d, edi, edx
	and edx, edi
	mov dword ptr [rbx + 18464], r8d
	mov dword ptr [rbx + 18468], eax
	test esi, esi
	js .L58cb3
	lea rax, [rip + data_dd180]
	mov r12d, dword ptr [rax + 4*rcx]
.L58cb3:
	add r12d, edx
.L58cb6:
	movsxd rax, r13d
	lea rax, [rax + 2*rax]
	shl rax, 5
	mov ecx, dword ptr [rbx + rax + 18104]
	mov edx, ecx
	xor edx, r12d
	js .L58db9
	mov edx, 2147483648
	xor esi, esi
	sub edx, r12d
	cmp edx, ecx
	mov edx, r12d
	setg sil
	xor edx, 2147483647
	xor edi, edi
	cmp edx, ecx
	setl dil
	test ecx, r12d
	cmovs edi, esi
	test dil, dil
	je .L58db9
	lea r9, [rip + aBadDelta]
	jmp .L58d4b
.L58d0c:
	mov eax, ecx
	xor edx, edx
	shr eax, 16
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L58d20:
	mov rsi, rdx
	inc rdx
	cmp eax, dword ptr [r14 + 4*rsi + 1580]
	jae .L58d20
	mov eax, dword ptr [rbx + 18468]
	cmp edx, 8
	jne .L58d66
.L58d3b:
	add eax, -16
	mov dword ptr [rbx + 18468], eax
.L58d44:
	lea r9, [rip + aBadHuffmanCode]
.L58d4b:
	xor eax, eax
	mov qword ptr [rip + stbi__g_failure_reason], r9
.L58d54:
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
.L58d66:
	lea rsi, [rdx + 9]
	lea r9, [rip + aBadHuffmanCode]
	cmp eax, esi
	jl .L58d4b
	mov dil, 23
	lea r8, [rip + data_dd130]
	sub dil, dl
	shrx edi, ecx, edi
	and edi, dword ptr [r8 + 4*rdx + 36]
	add edi, dword ptr [r14 + 4*rdx + 1648]
	cmp edi, 255
	ja .L58d4b
	sub eax, edx
	shlx ecx, ecx, esi
	add eax, -9
	mov dword ptr [rbx + 18468], eax
	mov eax, edi
	mov dword ptr [rbx + 18464], ecx
	jmp .L58c0a
.L58db9:
	add ecx, r12d
	lea rax, [rbx + rax + 18104]
	mov r14, qword ptr [rbp + 16]
	mov r12, qword ptr [rbp - 56]
	mov dword ptr [rax], ecx
	movzx esi, word ptr [r14]
	test si, si
	je .L58e09
	test ecx, ecx
	js .L58df7
	mov ax, 32767
	xor edx, edx
	div si
	movzx eax, ax
	cmp ecx, eax
	jbe .L58e09
.L58deb:
	lea r9, [rip + aCanTMergeDcAnd]
	jmp .L58d4b
.L58df7:
	mov ax, 32768
	xor edx, edx
	div si
	movzx eax, ax
	neg eax
	cmp ecx, eax
	jl .L58deb
.L58e09:
	mov rax, qword ptr [rbp - 48]
	imul esi, ecx
	mov r13d, 1
	mov word ptr [rax], si
	mov eax, dword ptr [rbx + 18468]
	jmp .L58e4b
.L58e21:
	and edx, eax
	mov eax, esi
	add edx, ecx
.L58e27:
	mov r14, qword ptr [rbp + 16]
	mov rcx, qword ptr [rbp - 48]
	inc r13d
	imul dx, word ptr [r14 + 2*r12]
	mov word ptr [rcx + 2*r12], dx
	mov r12, qword ptr [rbp - 56]
.L58e41:
	cmp r13d, 64
	jge .L59076
.L58e4b:
	cmp eax, 15
	jg .L58e62
	mov rdi, rbx
	vzeroupper
	call stbi__grow_buffer_unsafe
	lea r9, [rip + aBadHuffmanCode]
.L58e62:
	mov ecx, dword ptr [rbx + 18464]
	mov eax, ecx
	shr eax, 23
	movzx esi, word ptr [r12 + 2*rax]
	test esi, esi
	je .L58ee0
	mov eax, dword ptr [rbx + 18468]
	mov edx, esi
	and edx, 15
	sub eax, edx
	jl .L58d4b
	mov r8d, 1028
	movsx edi, si
	shlx ecx, ecx, edx
	mov rdx, qword ptr [rbp - 48]
	bextr esi, esi, r8d
	movsxd r8, r13d
	mov dword ptr [rbx + 18464], ecx
	mov dword ptr [rbx + 18468], eax
	lea rcx, [rip + data_dcce0]
	shr edi, 8
	add r8, rsi
	movzx ecx, byte ptr [rcx + r8]
	lea r13d, [r8 + 1]
	imul di, word ptr [r14 + 2*rcx]
	mov word ptr [rdx + 2*rcx], di
	jmp .L58e41
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L58ee0:
	cmp dword ptr [rbx + 18468], 15
	jg .L58f06
	mov rdi, rbx
	vzeroupper
	call stbi__grow_buffer_unsafe
	mov ecx, dword ptr [rbx + 18464]
	lea r9, [rip + aBadHuffmanCode]
	mov eax, ecx
	shr eax, 23
.L58f06:
	movzx edx, byte ptr [r15 + rax]
	cmp rdx, 255
	je .L58f41
	movzx esi, byte ptr [r15 + rdx + 1280]
	mov eax, dword ptr [rbx + 18468]
	sub eax, esi
	jl .L58d4b
	shlx ecx, ecx, esi
	mov dword ptr [rbx + 18464], ecx
	mov dword ptr [rbx + 18468], eax
	jmp .L58fc9
.L58f41:
	mov eax, ecx
	xor edx, edx
	shr eax, 16
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L58f50:
	mov rsi, rdx
	inc rdx
	cmp eax, dword ptr [r15 + 4*rsi + 1580]
	jae .L58f50
	mov eax, dword ptr [rbx + 18468]
	cmp edx, 8
	je .L58d3b
	lea rsi, [rdx + 9]
	cmp eax, esi
	jl .L58d4b
	mov dil, 23
	lea r8, [rip + data_dd130]
	sub dil, dl
	shrx edi, ecx, edi
	and edi, dword ptr [r8 + 4*rdx + 36]
	add edi, dword ptr [r15 + 4*rdx + 1648]
	cmp edi, 255
	ja .L58d4b
	mov r8d, eax
	sub eax, edx
	shlx ecx, ecx, esi
	sub r8d, edx
	add eax, -9
	mov edx, edi
	add r8d, -9
	mov dword ptr [rbx + 18468], r8d
	mov dword ptr [rbx + 18464], ecx
.L58fc9:
	movzx ecx, byte ptr [r15 + rdx + 1024]
	mov r14d, ecx
	and r14d, 15
	je .L59061
	shr ecx, 4
	movsxd r13, r13d
	lea rdx, [rip + data_dcce0]
	add r13, rcx
	movzx r12d, byte ptr [rdx + r13]
	cmp eax, r14d
	jge .L59011
	mov rdi, rbx
	vzeroupper
	call stbi__grow_buffer_unsafe
	mov eax, dword ptr [rbx + 18468]
	lea r9, [rip + aBadHuffmanCode]
.L59011:
	mov esi, eax
	xor edx, edx
	sub esi, r14d
	jl .L58e27
	mov edi, dword ptr [rbx + 18464]
	lea rax, [rip + data_dd130]
	mov ecx, r14d
	mov eax, dword ptr [rax + 4*r14]
	mov edx, edi
	rol edx, cl
	andn ecx, eax, edx
	mov dword ptr [rbx + 18464], ecx
	xor ecx, ecx
	mov dword ptr [rbx + 18468], esi
	test edi, edi
	js .L58e21
	lea rcx, [rip + data_dd180]
	mov ecx, dword ptr [rcx + 4*r14]
	jmp .L58e21
.L59061:
	cmp ecx, 240
	jne .L59076
	mov r14, qword ptr [rbp + 16]
	add r13d, 16
	jmp .L58e41
.L59076:
	mov eax, 1
	jmp .L58d54
	.size stbi__jpeg_decode_block, . - stbi__jpeg_decode_block
.endif

.ifndef FROM_C_stbi__grow_buffer_unsafe
	.section .text.stbi__grow_buffer_unsafe,"ax",@progbits
	.globl stbi__grow_buffer_unsafe
	.type stbi__grow_buffer_unsafe,@function
stbi__grow_buffer_unsafe:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov rbx, rdi
	jmp .L590bc
	nop
.L59090:
	xor eax, eax
.L59092:
	mov ecx, dword ptr [rbx + 18468]
	mov dl, 24
	movzx eax, al
	sub dl, cl
	shlx eax, eax, edx
	or dword ptr [rbx + 18464], eax
	lea eax, [rcx + 8]
	mov dword ptr [rbx + 18468], eax
	cmp ecx, 17
	jge .L5923d
.L590bc:
	cmp dword ptr [rbx + 18476], 0
	jne .L59090
	mov r15, qword ptr [rbx]
	mov rax, qword ptr [r15 + 192]
	cmp rax, qword ptr [r15 + 200]
	jae .L590ec
	lea rcx, [rax + 1]
	mov qword ptr [r15 + 192], rcx
	movzx eax, byte ptr [rax]
	cmp al, -1
	jne .L59092
	jmp .L59158
.L590ec:
	cmp dword ptr [r15 + 48], 0
	je .L59090
	mov rdi, qword ptr [r15 + 40]
	mov edx, dword ptr [r15 + 52]
	lea r14, [r15 + 56]
	mov rsi, r14
	call qword ptr [r15 + 16]
	mov ecx, dword ptr [r15 + 192]
	sub ecx, dword ptr [r15 + 208]
	add dword ptr [r15 + 184], ecx
	test eax, eax
	je .L5912b
	movsxd rcx, eax
	movzx eax, byte ptr [r14]
	add rcx, r14
	jmp .L5913e
.L5912b:
	mov dword ptr [r15 + 48], 0
	lea rcx, [r15 + 57]
	mov byte ptr [r15 + 56], 0
	xor eax, eax
.L5913e:
	lea rdx, [r15 + 57]
	mov qword ptr [r15 + 200], rcx
	mov qword ptr [r15 + 192], rdx
	cmp al, -1
	jne .L59092
.L59158:
	mov r15, qword ptr [rbx]
	mov rax, qword ptr [r15 + 192]
	cmp rax, qword ptr [r15 + 200]
	jae .L59180
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L59170:
	lea rcx, [rax + 1]
	mov qword ptr [r15 + 192], rcx
	movzx eax, byte ptr [rax]
	jmp .L591f5
.L59180:
	cmp dword ptr [r15 + 48], 0
	jne .L59190
	xor eax, eax
	jmp .L591f5
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L59190:
	mov rdi, qword ptr [r15 + 40]
	mov edx, dword ptr [r15 + 52]
	lea r14, [r15 + 56]
	mov rsi, r14
	call qword ptr [r15 + 16]
	mov ecx, dword ptr [r15 + 192]
	sub ecx, dword ptr [r15 + 208]
	add dword ptr [r15 + 184], ecx
	test eax, eax
	je .L591d0
	movsxd rcx, eax
	movzx eax, byte ptr [r14]
	add rcx, r14
	jmp .L591e3
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L591d0:
	mov dword ptr [r15 + 48], 0
	lea rcx, [r15 + 57]
	mov byte ptr [r15 + 56], 0
	xor eax, eax
.L591e3:
	lea rdx, [r15 + 57]
	mov qword ptr [r15 + 200], rcx
	mov qword ptr [r15 + 192], rdx
.L591f5:
	cmp al, -1
	jne .L5921f
	mov r15, qword ptr [rbx]
	mov rax, qword ptr [r15 + 192]
	cmp rax, qword ptr [r15 + 200]
	jb .L59170
	xor eax, eax
	cmp dword ptr [r15 + 48], 0
	jne .L59190
	jmp .L591f5
.L5921f:
	movzx ecx, al
	test ecx, ecx
	jne .L5922d
	mov al, -1
	jmp .L59092
.L5922d:
	mov byte ptr [rbx + 18472], al
	mov dword ptr [rbx + 18476], 1
.L5923d:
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
	.size stbi__grow_buffer_unsafe, . - stbi__grow_buffer_unsafe
.endif

.ifndef FROM_C_stbi__jpeg_decode_block_prog_dc
	.section .text.stbi__jpeg_decode_block_prog_dc,"ax",@progbits
	.globl stbi__jpeg_decode_block_prog_dc
	.type stbi__jpeg_decode_block_prog_dc,@function
stbi__jpeg_decode_block_prog_dc:
	xor eax, eax
	cmp dword ptr [rdi + 18488], 0
	je .L5925c
	ret
.L5925c:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	cmp dword ptr [rdi + 18468], 15
	jg .L59292
	mov rbx, rdi
	mov r14, rsi
	mov r12d, ecx
	mov r15, rdx
	call stbi__grow_buffer_unsafe
	xor eax, eax
	mov rdx, r15
	mov ecx, r12d
	mov rdi, rbx
	mov rsi, r14
.L59292:
	cmp dword ptr [rdi + 18492], 0
	mov r8d, dword ptr [rdi + 18468]
	je .L59302
	test r8d, r8d
	jg .L592c8
	mov rbx, rdi
	mov r14, rsi
	call stbi__grow_buffer_unsafe
	mov r8d, dword ptr [rbx + 18468]
	mov rdi, rbx
	mov rsi, r14
	test r8d, r8d
	jle .L59545
.L592c8:
	mov ecx, dword ptr [rdi + 18464]
	dec r8d
	lea eax, [rcx + rcx]
	mov dword ptr [rdi + 18464], eax
	mov eax, 1
	mov dword ptr [rdi + 18468], r8d
	test ecx, ecx
	jns .L5954a
	movzx ecx, byte ptr [rdi + 18496]
	shlx ecx, eax, ecx
	add word ptr [rsi], cx
	jmp .L5954a
.L59302:
	cmp r8d, 15
	jg .L59327
	mov rbx, rdi
	mov r14, rsi
	mov r12d, ecx
	mov r15, rdx
	call stbi__grow_buffer_unsafe
	xor eax, eax
	mov rdx, r15
	mov ecx, r12d
	mov rdi, rbx
	mov rsi, r14
.L59327:
	mov r9d, dword ptr [rdi + 18464]
	mov r8d, r9d
	shr r8d, 23
	movzx r10d, byte ptr [rdx + r8]
	cmp r10, 255
	je .L5948e
	movzx r11d, byte ptr [rdx + r10 + 1280]
	mov r8d, dword ptr [rdi + 18468]
	sub r8d, r11d
	jl .L5954a
	shlx eax, r9d, r11d
	mov dword ptr [rdi + 18464], eax
	mov dword ptr [rdi + 18468], r8d
.L59372:
	movzx ebx, byte ptr [rdx + r10 + 1024]
	mov eax, 0
	cmp ebx, 15
	ja .L5954a
	xor r15d, r15d
	test ebx, ebx
	je .L59403
	cmp r8d, ebx
	jge .L593b3
	mov r14, rdi
	mov r12, rsi
	mov r13d, ecx
	call stbi__grow_buffer_unsafe
	mov r8d, dword ptr [r14 + 18468]
	mov ecx, r13d
	mov rdi, r14
	mov rsi, r12
.L593b3:
	sub r8d, ebx
	jl .L59403
	mov r9d, dword ptr [rdi + 18464]
	mov eax, ecx
	mov ecx, ebx
	lea r10, [rip + data_dd130]
	xor r15d, r15d
	mov edx, r9d
	rol edx, cl
	mov ecx, ebx
	mov r10d, dword ptr [r10 + 4*rcx]
	andn r11d, r10d, edx
	and edx, r10d
	mov dword ptr [rdi + 18464], r11d
	mov dword ptr [rdi + 18468], r8d
	test r9d, r9d
	js .L593fe
	lea r8, [rip + data_dd180]
	mov r15d, dword ptr [r8 + 4*rcx]
.L593fe:
	add r15d, edx
	mov ecx, eax
.L59403:
	movsxd rax, ecx
	lea rdx, [rax + 2*rax]
	shl rdx, 5
	mov ecx, dword ptr [rdi + rdx + 18104]
	mov eax, ecx
	xor eax, r15d
	js .L59450
	mov eax, 2147483648
	xor r8d, r8d
	sub eax, r15d
	cmp eax, ecx
	mov eax, r15d
	setg r8b
	xor eax, 2147483647
	xor r9d, r9d
	cmp eax, ecx
	setl r9b
	test ecx, r15d
	cmovs r9d, r8d
	xor eax, eax
	test r9b, r9b
	jne .L5954a
.L59450:
	lea rax, [rdi + rdx + 18104]
	add ecx, r15d
	mov dword ptr [rax], ecx
	mov eax, 1
	mov edx, dword ptr [rdi + 18496]
	shlx eax, eax, edx
	xor eax, ecx
	js .L5951e
	mov eax, 32767
	shrx edi, eax, edx
	xor eax, eax
	cmp edi, ecx
	jge .L5953d
	jmp .L5954a
.L5948e:
	mov eax, r9d
	xor r10d, r10d
	shr eax, 16
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L594a0:
	mov r8, r10
	inc r10
	cmp eax, dword ptr [rdx + 4*r8 + 1580]
	jae .L594a0
	mov r8d, dword ptr [rdi + 18468]
	cmp r10d, 8
	jne .L594cc
	add r8d, -16
	xor eax, eax
	mov dword ptr [rdi + 18468], r8d
	jmp .L5954a
.L594cc:
	lea r11, [r10 + 9]
	xor eax, eax
	cmp r8d, r11d
	jl .L5954a
	mov bl, 23
	lea r14, [rip + data_dd130]
	sub bl, r10b
	shrx ebx, r9d, ebx
	and ebx, dword ptr [r14 + 4*r10 + 36]
	add ebx, dword ptr [rdx + 4*r10 + 1648]
	cmp ebx, 255
	ja .L5954a
	sub r8d, r10d
	shlx eax, r9d, r11d
	mov r10d, ebx
	add r8d, -9
	mov dword ptr [rdi + 18468], r8d
	mov dword ptr [rdi + 18464], eax
	jmp .L59372
.L5951e:
	cmp edx, 31
	jne .L5952b
	xor eax, eax
	test ecx, ecx
	jg .L5954a
	jmp .L5953d
.L5952b:
	mov eax, 32768
	shrx edi, eax, edx
	xor eax, eax
	neg edi
	cmp ecx, edi
	jl .L5954a
.L5953d:
	shlx eax, ecx, edx
	mov word ptr [rsi], ax
.L59545:
	mov eax, 1
.L5954a:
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
	.size stbi__jpeg_decode_block_prog_dc, . - stbi__jpeg_decode_block_prog_dc
.endif

.ifndef FROM_C__ZL13stbi__do_zlibP10stbi__zbufPciii
	.section .text._ZL13stbi__do_zlibP10stbi__zbufPciii,"ax",@progbits
	.globl _ZL13stbi__do_zlibP10stbi__zbufPciii
	.type _ZL13stbi__do_zlibP10stbi__zbufPciii,@function
_ZL13stbi__do_zlibP10stbi__zbufPciii:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 2568
	movsxd rax, edx
	mov r15, rsi
	mov rbx, rdi
	mov qword ptr [rdi + 40], rsi
	mov qword ptr [rdi + 32], rsi
	add rax, rsi
	mov qword ptr [rdi + 48], rax
	mov dword ptr [rdi + 56], 0
	test ecx, ecx
	je .L7ef7e
	mov rsi, qword ptr [rbx]
	mov rdx, qword ptr [rbx + 8]
	xor ecx, ecx
	cmp rsi, rdx
	jae .L7ef29
	lea rdi, [rsi + 1]
	mov qword ptr [rbx], rdi
	movzx eax, byte ptr [rsi]
	mov rsi, rdi
	cmp rsi, rdx
	jb .L7ef30
	jmp .L7ef3d
.L7ef29:
	xor eax, eax
	cmp rsi, rdx
	jae .L7ef3d
.L7ef30:
	lea rdi, [rsi + 1]
	mov qword ptr [rbx], rdi
	movzx ecx, byte ptr [rsi]
	mov rsi, rdi
.L7ef3d:
	lea r14, [rip + aBadZlibHeader]
	cmp rsi, rdx
	jae .L7ffdb
	mov edx, eax
	shl edx, 8
	or edx, ecx
	imul edx, edx, 31711
	movzx edx, dx
	cmp edx, 2114
	ja .L7ffdb
	test cl, 32
	jne .L7ffcb
	and eax, 15
	cmp eax, 8
	jne .L7ffd4
.L7ef7e:
	lea rax, [rbx + 2080]
	mov qword ptr [rbx + 16], 0
	mov dword ptr [rbx + 24], 0
	lea r12, [rbx + 60]
	xor r13d, r13d
	lea r10, [rip + data_663fd0]
	mov qword ptr [rbp - 80], rax
	xor eax, eax
	test eax, eax
	jg .L7feee
	jmp .L7fec6
.L7efb5:
	cmp ecx, 6
	jle .L7efea
	jmp .L7f72b
	nop
.L7efc0:
	lea rdx, [rcx + 1]
	mov qword ptr [rbx], rdx
	movzx ecx, byte ptr [rcx]
.L7efca:
	movzx ecx, cl
	shlx ecx, ecx, edi
	or r14d, ecx
	lea ecx, [rdi + 8]
	mov dword ptr [rbx + 24], r14d
	mov dword ptr [rbx + 16], ecx
	cmp edi, 17
	mov edi, ecx
	jge .L7f72d
.L7efea:
	shrx ecx, r14d, edi
	test ecx, ecx
	jne .L7f724
	mov rcx, qword ptr [rbx]
	cmp rcx, qword ptr [rbx + 8]
	jb .L7efc0
	xor ecx, ecx
	jmp .L7efca
.L7f004:
	mov rdi, r12
	lea rsi, [rip + data_663e90]
	mov edx, 288
	vzeroupper
	call _ZL20stbi__zbuild_huffmanP14stbi__zhuffmanPKhi
	test eax, eax
	je .L7ffeb
	mov rdi, qword ptr [rbp - 80]
	lea rsi, [rip + data_663fb0]
	mov edx, 32
	call _ZL20stbi__zbuild_huffmanP14stbi__zhuffmanPKhi
	test eax, eax
	je .L7ffeb
.L7f040:
	mov r15, qword ptr [rbx + 32]
	lea r10, [rip + data_663fd0]
	jmp .L7f056
	nop dword ptr [rax]
.L7f050:
	mov byte ptr [r15], r12b
	inc r15
.L7f056:
	mov eax, dword ptr [rbx + 16]
	cmp eax, 15
	jg .L7f0d0
	mov rsi, qword ptr [rbx]
	mov rdx, qword ptr [rbx + 8]
	cmp rsi, rdx
	jae .L7f0b0
	mov edi, dword ptr [rbx + 24]
	jmp .L7f097
	nop
.L7f070:
	lea r8, [rsi + 1]
	mov qword ptr [rbx], r8
	movzx ecx, byte ptr [rsi]
	mov rsi, r8
.L7f07d:
	movzx ecx, cl
	shlx ecx, ecx, eax
	or edi, ecx
	lea ecx, [rax + 8]
	mov dword ptr [rbx + 24], edi
	mov dword ptr [rbx + 16], ecx
	cmp eax, 17
	mov eax, ecx
	jge .L7f0d2
.L7f097:
	shrx ecx, edi, eax
	test ecx, ecx
	jne .L7f0c9
	cmp rsi, rdx
	jb .L7f070
	xor ecx, ecx
	jmp .L7f07d
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L7f0b0:
	cmp dword ptr [rbx + 20], 0
	jne .L7ffaf
	add eax, 16
	mov dword ptr [rbx + 20], 1
	mov dword ptr [rbx + 16], eax
	jmp .L7f0d0
.L7f0c9:
	mov qword ptr [rbx], rdx
	.byte 0x0f,0x1f,0x40,0x00
.L7f0d0:
	mov ecx, eax
.L7f0d2:
	mov eax, dword ptr [rbx + 24]
	mov edx, eax
	and edx, 511
	movzx r12d, word ptr [rbx + 2*rdx + 60]
	test r12d, r12d
	je .L7f1a0
	mov edx, r12d
	and r12d, 511
	shr edx, 9
	shrx eax, eax, edx
	sub ecx, edx
	mov dword ptr [rbx + 24], eax
	mov dword ptr [rbx + 16], ecx
	cmp r12d, 255
	ja .L7f278
.L7f113:
	mov rax, qword ptr [rbx + 48]
	cmp r15, rax
	jb .L7f050
	mov qword ptr [rbx + 32], r15
	cmp dword ptr [rbx + 56], 0
	je .L80002
	mov rdi, qword ptr [rbx + 40]
	sub r15, rdi
	cmp r15d, -1
	je .L7ffa6
	sub eax, edi
	cmp eax, 1
	adc eax, 0
	cmp eax, r15d
	ja .L7f15f
	.byte 0x0f,0x1f,0x40,0x00
.L7f150:
	test eax, eax
	js .L7ffa6
	add eax, eax
	cmp eax, r15d
	jbe .L7f150
.L7f15f:
	mov r14d, eax
	mov rsi, r14
	vzeroupper
	call qword ptr [rip + realloc_ptr]
	test rax, rax
	je .L7ffa6
	mov r15d, r15d
	add r14, rax
	lea r10, [rip + data_663fd0]
	mov qword ptr [rbx + 40], rax
	add r15, rax
	mov qword ptr [rbx + 32], r15
	mov qword ptr [rbx + 48], r14
	jmp .L7f050
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L7f1a0:
	mov edx, eax
	rol dx, 8
	mov esi, edx
	shr edx, 4
	and esi, 3855
	and edx, 3855
	shl esi, 4
	or edx, esi
	mov esi, edx
	shr edx, 2
	and esi, 13107
	and edx, 13107
	lea edx, [rdx + 4*rsi]
	mov esi, edx
	shr edx
	and esi, 21845
	and edx, 21845
	lea edi, [rdx + 2*rsi]
	xor edx, edx
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L7f1f0:
	mov rsi, rdx
	inc rdx
	cmp dword ptr [rbx + 4*rsi + 1156], edi
	jle .L7f1f0
	lea rsi, [rdx + 9]
	cmp esi, 15
	ja .L7ffaf
	mov r8b, 7
	sub r8b, dl
	shrx r8d, edi, r8d
	movzx edi, word ptr [rbx + 2*rdx + 1102]
	sub r8, rdi
	movzx edi, word ptr [rbx + 2*rdx + 1202]
	add rdi, r8
	cmp edi, 287
	jg .L7ffaf
	movzx r8d, byte ptr [rbx + rdi + 1216]
	mov r9d, edx
	sub r9d, r8d
	cmp r9d, -9
	jne .L7ffaf
	sub ecx, edx
	shrx eax, eax, esi
	add ecx, -9
	mov dword ptr [rbx + 24], eax
	mov dword ptr [rbx + 16], ecx
	movzx r12d, word ptr [rbx + 2*rdi + 1504]
	cmp r12d, 255
	jbe .L7f113
.L7f278:
	cmp r12d, 256
	je .L7fe7b
	cmp r12d, 285
	ja .L7ffaf
	add r12d, 4294967039
	lea rdx, [rip + data_663ff0]
	mov r14d, dword ptr [rdx + 4*r12]
	lea rdx, [r12 - 28]
	cmp rdx, -20
	jb .L7f31b
	lea rdx, [rip + data_664070]
	mov edx, dword ptr [rdx + 4*r12]
	cmp ecx, edx
	jl .L7f2e5
	jmp .L7f302
.L7f2c0:
	lea rdi, [rsi + 1]
	mov qword ptr [rbx], rdi
	movzx esi, byte ptr [rsi]
.L7f2ca:
	movzx esi, sil
	shlx esi, esi, ecx
	or eax, esi
	lea esi, [rcx + 8]
	mov dword ptr [rbx + 24], eax
	mov dword ptr [rbx + 16], esi
	cmp ecx, 17
	mov ecx, esi
	jge .L7f304
.L7f2e5:
	shrx esi, eax, ecx
	test esi, esi
	jne .L7f2fb
	mov rsi, qword ptr [rbx]
	cmp rsi, qword ptr [rbx + 8]
	jb .L7f2c0
	xor esi, esi
	jmp .L7f2ca
.L7f2fb:
	mov rsi, qword ptr [rbx + 8]
	mov qword ptr [rbx], rsi
.L7f302:
	mov esi, ecx
.L7f304:
	bzhi ecx, eax, edx
	sub esi, edx
	shrx eax, eax, edx
	add r14d, ecx
	mov ecx, esi
	mov dword ptr [rbx + 24], eax
	mov dword ptr [rbx + 16], esi
.L7f31b:
	cmp ecx, 15
	jg .L7f390
	mov rdi, qword ptr [rbx]
	mov rsi, qword ptr [rbx + 8]
	cmp rdi, rsi
	jb .L7f377
	cmp dword ptr [rbx + 20], 0
	jne .L7ffaf
	add ecx, 16
	mov dword ptr [rbx + 20], 1
	mov dword ptr [rbx + 16], ecx
	jmp .L7f390
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L7f350:
	lea r8, [rdi + 1]
	mov qword ptr [rbx], r8
	movzx edx, byte ptr [rdi]
	mov rdi, r8
.L7f35d:
	movzx edx, dl
	shlx edx, edx, ecx
	or eax, edx
	lea edx, [rcx + 8]
	mov dword ptr [rbx + 24], eax
	mov dword ptr [rbx + 16], edx
	cmp ecx, 17
	mov ecx, edx
	jge .L7f392
.L7f377:
	shrx edx, eax, ecx
	test edx, edx
	jne .L7f389
	cmp rdi, rsi
	jb .L7f350
	xor edx, edx
	jmp .L7f35d
.L7f389:
	mov qword ptr [rbx], rsi
	.byte 0x0f,0x1f,0x40,0x00
.L7f390:
	mov edx, ecx
.L7f392:
	mov rsi, qword ptr [rbp - 80]
	mov ecx, eax
	and ecx, 511
	movzx ecx, word ptr [rsi + 2*rcx]
	test ecx, ecx
	je .L7f3cc
	mov esi, ecx
	and ecx, 511
	shr esi, 9
	shrx eax, eax, esi
	sub edx, esi
	mov dword ptr [rbx + 24], eax
	mov dword ptr [rbx + 16], edx
	cmp ecx, 29
	jbe .L7f4a3
	jmp .L7ffaf
.L7f3cc:
	mov ecx, eax
	rol cx, 8
	mov esi, ecx
	shr ecx, 4
	and esi, 3855
	and ecx, 3855
	shl esi, 4
	or ecx, esi
	mov esi, ecx
	shr ecx, 2
	and esi, 13107
	and ecx, 13107
	lea ecx, [rcx + 4*rsi]
	mov esi, ecx
	shr ecx
	and esi, 21845
	and ecx, 21845
	lea edi, [rcx + 2*rsi]
	xor ecx, ecx
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L7f420:
	mov rsi, rcx
	inc rcx
	cmp dword ptr [rbx + 4*rsi + 3176], edi
	jle .L7f420
	lea rsi, [rcx + 9]
	cmp esi, 15
	ja .L7ffaf
	mov r8b, 7
	sub r8b, cl
	shrx r8d, edi, r8d
	movzx edi, word ptr [rbx + 2*rcx + 3122]
	sub r8, rdi
	movzx edi, word ptr [rbx + 2*rcx + 3222]
	add rdi, r8
	cmp edi, 287
	jg .L7ffaf
	movzx r8d, byte ptr [rbx + rdi + 3236]
	mov r9d, ecx
	sub r9d, r8d
	cmp r9d, -9
	jne .L7ffaf
	sub edx, ecx
	shrx eax, eax, esi
	add edx, -9
	mov dword ptr [rbx + 24], eax
	mov dword ptr [rbx + 16], edx
	movzx ecx, word ptr [rbx + 2*rdi + 3524]
	cmp ecx, 29
	ja .L7ffaf
.L7f4a3:
	mov esi, ecx
	lea rdi, [rip + data_6640f0]
	mov r8d, dword ptr [rdi + 4*rsi]
	cmp ecx, 4
	jb .L7f529
	lea rcx, [rip + data_664170]
	mov ecx, dword ptr [rcx + 4*rsi]
	cmp edx, ecx
	jl .L7f4f5
	jmp .L7f512
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L7f4d0:
	lea rdi, [rsi + 1]
	mov qword ptr [rbx], rdi
	movzx esi, byte ptr [rsi]
.L7f4da:
	movzx esi, sil
	shlx esi, esi, edx
	or eax, esi
	lea esi, [rdx + 8]
	mov dword ptr [rbx + 24], eax
	mov dword ptr [rbx + 16], esi
	cmp edx, 17
	mov edx, esi
	jge .L7f514
.L7f4f5:
	shrx esi, eax, edx
	test esi, esi
	jne .L7f50b
	mov rsi, qword ptr [rbx]
	cmp rsi, qword ptr [rbx + 8]
	jb .L7f4d0
	xor esi, esi
	jmp .L7f4da
.L7f50b:
	mov rsi, qword ptr [rbx + 8]
	mov qword ptr [rbx], rsi
.L7f512:
	mov esi, edx
.L7f514:
	bzhi edx, eax, ecx
	shrx eax, eax, ecx
	sub esi, ecx
	add r8d, edx
	mov dword ptr [rbx + 24], eax
	mov dword ptr [rbx + 16], esi
.L7f529:
	mov rdi, qword ptr [rbx + 40]
	mov r13, r15
	movsxd r12, r8d
	sub r13, rdi
	cmp r13, r12
	jl .L80014
	mov rax, qword ptr [rbx + 48]
	movsxd rcx, r14d
	mov rdx, rax
	sub rdx, r15
	cmp rdx, rcx
	.byte 0x0f,0x8d,0x7d,0x00,0x00,0x00
	mov qword ptr [rbx + 32], r15
	cmp dword ptr [rbx + 56], 0
	je .L80002
	mov ecx, r13d
	add ecx, r14d
	jb .L7ffa6
	sub eax, edi
	cmp eax, 1
	adc eax, 0
	cmp ecx, eax
	jbe .L7f58e
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L7f580:
	test eax, eax
	js .L7ffa6
	add eax, eax
	cmp ecx, eax
	ja .L7f580
.L7f58e:
	mov qword ptr [rbp - 72], r14
	mov r14d, eax
	mov dword ptr [rbp - 64], r8d
	mov rsi, r14
	vzeroupper
	call qword ptr [rip + realloc_ptr]
	test rax, rax
	je .L7ffa6
	mov r15d, r13d
	add r14, rax
	mov qword ptr [rbx + 40], rax
	mov r8d, dword ptr [rbp - 64]
	lea r10, [rip + data_663fd0]
	add r15, rax
	mov qword ptr [rbx + 32], r15
	mov qword ptr [rbx + 48], r14
	mov r14, qword ptr [rbp - 72]
	mov r13, qword ptr [rbp - 48]
	mov rax, r15
	sub rax, r12
	cmp r8d, 1
	jne .L7f611
	test r14d, r14d
	je .L7f056
	movzx esi, byte ptr [rax]
	mov edx, r14d
	mov rdi, r15
	vzeroupper
	call qword ptr [rip + memset_ptr]
	dec r14d
	lea r10, [rip + data_663fd0]
	lea r15, [r15 + r14 + 1]
	jmp .L7f056
.L7f611:
	test r14d, r14d
	je .L7f056
	cmp r14d, 128
	jb .L7f69d
	cmp r8d, 128
	jb .L7f69d
	mov edx, r14d
	neg r12
	xor r8d, r8d
	mov esi, edx
	lea rdi, [r15 + r12 + 96]
	and esi, -128
	lea rcx, [r15 + rsi]
	add rax, rsi
	sub r14d, esi
	add r15, 96
	nop dword ptr [rax]
.L7f650:
	vmovups ymm0, ymmword ptr [rdi + r8 - 96]
	vmovups ymm1, ymmword ptr [rdi + r8 - 64]
	vmovups ymm2, ymmword ptr [rdi + r8 - 32]
	vmovups ymm3, ymmword ptr [rdi + r8]
	vmovups ymmword ptr [r15 + r8 - 96], ymm0
	vmovups ymmword ptr [r15 + r8 - 64], ymm1
	vmovups ymmword ptr [r15 + r8 - 32], ymm2
	vmovups ymmword ptr [r15 + r8], ymm3
	sub r8, -128
	cmp rsi, r8
	jne .L7f650
	mov r15, rcx
	cmp rsi, rdx
	je .L7f056
	jmp .L7f6a0
.L7f69d:
	mov rcx, r15
.L7f6a0:
	mov edx, r14d
	xor esi, esi
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L7f6b0:
	movzx edi, byte ptr [rax + rsi]
	mov byte ptr [rcx + rsi], dil
	inc rsi
	cmp edx, esi
	jne .L7f6b0
	add rcx, rsi
	mov r15, rcx
	jmp .L7f056
.L7f6ca:
	mov ecx, edi
	and ecx, 7
	je .L7fcee
	cmp edi, ecx
	jl .L7f70a
	jmp .L7fcdc
	.byte 0x66,0x90
.L7f6e0:
	lea rsi, [rdx + 1]
	mov qword ptr [rbx], rsi
	movzx edx, byte ptr [rdx]
.L7f6ea:
	movzx edx, dl
	shlx edx, edx, edi
	or r14d, edx
	lea edx, [rdi + 8]
	mov dword ptr [rbx + 24], r14d
	mov dword ptr [rbx + 16], edx
	cmp edi, 17
	mov edi, edx
	jge .L7fcde
.L7f70a:
	shrx edx, r14d, edi
	test edx, edx
	jne .L7fcd5
	mov rdx, qword ptr [rbx]
	cmp rdx, qword ptr [rbx + 8]
	jb .L7f6e0
	xor edx, edx
	jmp .L7f6ea
.L7f724:
	mov rcx, qword ptr [rbx + 8]
	mov qword ptr [rbx], rcx
.L7f72b:
	mov ecx, edi
.L7f72d:
	mov r13d, r14d
	lea eax, [rcx - 5]
	shr r13d, 5
	mov dword ptr [rbx + 24], r13d
	mov dword ptr [rbx + 16], eax
	cmp ecx, 9
	jle .L7f776
	mov edx, eax
	jmp .L7f795
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L7f750:
	lea rdx, [rcx + 1]
	mov qword ptr [rbx], rdx
	movzx ecx, byte ptr [rcx]
.L7f75a:
	movzx ecx, cl
	lea edx, [rax + 8]
	shlx ecx, ecx, eax
	or r13d, ecx
	mov dword ptr [rbx + 24], r13d
	mov dword ptr [rbx + 16], edx
	cmp eax, 17
	mov eax, edx
	jge .L7f795
.L7f776:
	shrx ecx, r13d, eax
	test ecx, ecx
	jne .L7f78c
	mov rcx, qword ptr [rbx]
	cmp rcx, qword ptr [rbx + 8]
	jb .L7f750
	xor ecx, ecx
	jmp .L7f75a
.L7f78c:
	mov rcx, qword ptr [rbx + 8]
	mov edx, eax
	mov qword ptr [rbx], rcx
.L7f795:
	mov eax, r13d
	lea ecx, [rdx - 5]
	shr eax, 5
	mov dword ptr [rbx + 24], eax
	mov dword ptr [rbx + 16], ecx
	cmp edx, 8
	jle .L7f7d4
	jmp .L7f7f1
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L7f7b0:
	lea rsi, [rdx + 1]
	mov qword ptr [rbx], rsi
	movzx edx, byte ptr [rdx]
.L7f7ba:
	movzx edx, dl
	shlx edx, edx, ecx
	or eax, edx
	lea edx, [rcx + 8]
	mov dword ptr [rbx + 24], eax
	mov dword ptr [rbx + 16], edx
	cmp ecx, 17
	mov ecx, edx
	jge .L7f7f3
.L7f7d4:
	shrx edx, eax, ecx
	test edx, edx
	jne .L7f7ea
	mov rdx, qword ptr [rbx]
	cmp rdx, qword ptr [rbx + 8]
	jb .L7f7b0
	xor edx, edx
	jmp .L7f7ba
.L7f7ea:
	mov rdx, qword ptr [rbx + 8]
	mov qword ptr [rbx], rdx
.L7f7f1:
	mov edx, ecx
.L7f7f3:
	mov ecx, eax
	and r14d, 31
	and r13d, 31
	shr eax, 4
	add edx, -4
	vxorps xmm0, xmm0, xmm0
	xor esi, esi
	and ecx, 15
	add r14d, 257
	inc r13d
	mov dword ptr [rbx + 24], eax
	mov dword ptr [rbx + 16], edx
	vmovaps xmmword ptr [rbp - 112], xmm0
	mov dword ptr [rbp - 97], 0
	add ecx, 4
	jmp .L7f862
	nop dword ptr [rax]
.L7f830:
	mov rdi, qword ptr [rbx + 8]
	mov qword ptr [rbx], rdi
.L7f837:
	mov edi, edx
.L7f839:
	mov r8d, eax
	add edi, -3
	and al, 7
	shr r8d, 3
	mov dword ptr [rbx + 24], r8d
	mov dword ptr [rbx + 16], edi
	movzx edx, byte ptr [rsi + r10]
	inc rsi
	mov byte ptr [rbp + rdx - 112], al
	mov edx, edi
	mov eax, r8d
	cmp rsi, rcx
	je .L7f8ab
.L7f862:
	cmp edx, 2
	jle .L7f895
	jmp .L7f837
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L7f870:
	lea r8, [rdi + 1]
	mov qword ptr [rbx], r8
	movzx edi, byte ptr [rdi]
.L7f87a:
	movzx edi, dil
	shlx edi, edi, edx
	or eax, edi
	lea edi, [rdx + 8]
	mov dword ptr [rbx + 24], eax
	mov dword ptr [rbx + 16], edi
	cmp edx, 17
	mov edx, edi
	jge .L7f839
.L7f895:
	shrx edi, eax, edx
	test edi, edi
	jne .L7f830
	mov rdi, qword ptr [rbx]
	cmp rdi, qword ptr [rbx + 8]
	jb .L7f870
	xor edi, edi
	jmp .L7f87a
.L7f8ab:
	lea rdi, [rbp - 2596]
	lea rsi, [rbp - 112]
	mov edx, 19
	vzeroupper
	call _ZL20stbi__zbuild_huffmanP14stbi__zhuffmanPKhi
	test eax, eax
	je .L7ffeb
	mov r12d, dword ptr [rbx + 16]
	lea r10d, [r13 + r14]
	xor r11d, r11d
	mov qword ptr [rbp - 72], r14
	mov qword ptr [rbp - 64], r13
	jmp .L7f906
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L7f8f0:
	movsxd rax, r11d
	inc r11d
	mov byte ptr [rbp + rax - 576], dl
	cmp r11d, r10d
	jge .L7fc8c
.L7f906:
	cmp r12d, 15
	jg .L7f980
	mov rdx, qword ptr [rbx]
	mov rax, qword ptr [rbx + 8]
	cmp rdx, rax
	jae .L7f960
	mov esi, dword ptr [rbx + 24]
	jmp .L7f94b
	nop dword ptr [rax]
.L7f920:
	lea rdi, [rdx + 1]
	mov qword ptr [rbx], rdi
	movzx ecx, byte ptr [rdx]
	mov rdx, rdi
.L7f92d:
	movzx ecx, cl
	shlx ecx, ecx, r12d
	or esi, ecx
	lea ecx, [r12 + 8]
	mov dword ptr [rbx + 24], esi
	mov dword ptr [rbx + 16], ecx
	cmp r12d, 17
	mov r12d, ecx
	jge .L7f983
.L7f94b:
	shrx ecx, esi, r12d
	test ecx, ecx
	jne .L7f97b
	cmp rdx, rax
	jb .L7f920
	xor ecx, ecx
	jmp .L7f92d
	nop dword ptr [rax]
.L7f960:
	cmp dword ptr [rbx + 20], 0
	jne .L7ff8d
	add r12d, 16
	mov dword ptr [rbx + 20], 1
	mov dword ptr [rbx + 16], r12d
	jmp .L7f980
.L7f97b:
	mov qword ptr [rbx], rax
	.byte 0x66,0x90
.L7f980:
	mov ecx, r12d
.L7f983:
	mov eax, dword ptr [rbx + 24]
	mov edx, eax
	and edx, 511
	movzx edx, word ptr [rbp + 2*rdx - 2596]
	test edx, edx
	je .L7f9c0
	mov esi, edx
	and edx, 511
	shr esi, 9
	shrx eax, eax, esi
	sub ecx, esi
	mov dword ptr [rbx + 24], eax
	mov dword ptr [rbx + 16], ecx
	jmp .L7fa8a
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L7f9c0:
	mov edx, eax
	rol dx, 8
	mov esi, edx
	shr edx, 4
	and esi, 3855
	and edx, 3855
	shl esi, 4
	or edx, esi
	mov esi, edx
	shr edx, 2
	and esi, 13107
	and edx, 13107
	lea edx, [rdx + 4*rsi]
	mov esi, edx
	shr edx
	and esi, 21845
	and edx, 21845
	lea edi, [rdx + 2*rsi]
	xor edx, edx
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L7fa10:
	mov rsi, rdx
	inc rdx
	cmp dword ptr [rbp + 4*rsi - 1500], edi
	jle .L7fa10
	lea rsi, [rdx + 9]
	cmp esi, 15
	ja .L7ff8d
	mov r8b, 7
	sub r8b, dl
	shrx r8d, edi, r8d
	movzx edi, word ptr [rbp + 2*rdx - 1554]
	sub r8, rdi
	movzx edi, word ptr [rbp + 2*rdx - 1454]
	add rdi, r8
	cmp edi, 287
	jg .L7ff8d
	movzx r8d, byte ptr [rbp + rdi - 1440]
	mov r9d, edx
	sub r9d, r8d
	cmp r9d, -9
	jne .L7ff8d
	sub ecx, edx
	shrx eax, eax, esi
	add ecx, -9
	mov dword ptr [rbx + 24], eax
	mov dword ptr [rbx + 16], ecx
	movzx edx, word ptr [rbp + 2*rdi - 1152]
.L7fa8a:
	mov r12d, ecx
	cmp edx, 18
	ja .L7ff8d
	cmp edx, 15
	jbe .L7f8f0
	movsxd rcx, r11d
	cmp edx, 17
	je .L7fb06
	cmp edx, 16
	jne .L7fb66
	cmp r12d, 1
	jle .L7faec
	jmp .L7fbc9
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L7fac0:
	lea rsi, [rdx + 1]
	mov qword ptr [rbx], rsi
	movzx edx, byte ptr [rdx]
.L7faca:
	movzx edx, dl
	shlx edx, edx, r12d
	or eax, edx
	lea edx, [r12 + 8]
	mov dword ptr [rbx + 24], eax
	mov dword ptr [rbx + 16], edx
	cmp r12d, 17
	mov r12d, edx
	jge .L7fbcc
.L7faec:
	shrx edx, eax, r12d
	test edx, edx
	jne .L7fbc2
	mov rdx, qword ptr [rbx]
	cmp rdx, qword ptr [rbx + 8]
	jb .L7fac0
	xor edx, edx
	jmp .L7faca
.L7fb06:
	cmp r12d, 2
	jle .L7fb4c
	jmp .L7fc06
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L7fb20:
	lea rsi, [rdx + 1]
	mov qword ptr [rbx], rsi
	movzx edx, byte ptr [rdx]
.L7fb2a:
	movzx edx, dl
	shlx edx, edx, r12d
	or eax, edx
	lea edx, [r12 + 8]
	mov dword ptr [rbx + 24], eax
	mov dword ptr [rbx + 16], edx
	cmp r12d, 17
	mov r12d, edx
	jge .L7fc09
.L7fb4c:
	shrx edx, eax, r12d
	test edx, edx
	jne .L7fbff
	mov rdx, qword ptr [rbx]
	cmp rdx, qword ptr [rbx + 8]
	jb .L7fb20
	xor edx, edx
	jmp .L7fb2a
.L7fb66:
	cmp r12d, 6
	jle .L7fbac
	jmp .L7fc29
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L7fb80:
	lea rsi, [rdx + 1]
	mov qword ptr [rbx], rsi
	movzx edx, byte ptr [rdx]
.L7fb8a:
	movzx edx, dl
	shlx edx, edx, r12d
	or eax, edx
	lea edx, [r12 + 8]
	mov dword ptr [rbx + 24], eax
	mov dword ptr [rbx + 16], edx
	cmp r12d, 17
	mov r12d, edx
	jge .L7fc2c
.L7fbac:
	shrx edx, eax, r12d
	test edx, edx
	jne .L7fc22
	mov rdx, qword ptr [rbx]
	cmp rdx, qword ptr [rbx + 8]
	jb .L7fb80
	xor edx, edx
	jmp .L7fb8a
.L7fbc2:
	mov rdx, qword ptr [rbx + 8]
	mov qword ptr [rbx], rdx
.L7fbc9:
	mov edx, r12d
.L7fbcc:
	mov r12d, edx
	mov esi, eax
	shr esi, 2
	add r12d, -2
	mov dword ptr [rbx + 24], esi
	mov dword ptr [rbx + 16], r12d
	test r11d, r11d
	je .L7ff8d
	lea rdx, [rbp - 576]
	and eax, 3
	movzx esi, byte ptr [rcx + rdx - 1]
	add eax, 3
	mov r15d, eax
	jmp .L7fc48
.L7fbff:
	mov rdx, qword ptr [rbx + 8]
	mov qword ptr [rbx], rdx
.L7fc06:
	mov edx, r12d
.L7fc09:
	mov r15d, eax
	shr eax, 3
	add edx, -3
	and r15d, 7
	mov dword ptr [rbx + 24], eax
	mov dword ptr [rbx + 16], edx
	add r15d, 3
	jmp .L7fc43
.L7fc22:
	mov rdx, qword ptr [rbx + 8]
	mov qword ptr [rbx], rdx
.L7fc29:
	mov edx, r12d
.L7fc2c:
	mov r15d, eax
	shr eax, 7
	add edx, -7
	and r15d, 127
	mov dword ptr [rbx + 24], eax
	mov dword ptr [rbx + 16], edx
	add r15d, 11
.L7fc43:
	xor esi, esi
	mov r12d, edx
.L7fc48:
	mov eax, r10d
	sub eax, r11d
	cmp eax, r15d
	jl .L7ff8d
	lea rdi, [rbp + rcx - 576]
	mov edx, r15d
	movzx esi, sil
	mov r13d, r10d
	mov r14d, r11d
	call qword ptr [rip + memset_ptr]
	mov r11d, r14d
	mov r10d, r13d
	mov r13, qword ptr [rbp - 64]
	mov r14, qword ptr [rbp - 72]
	add r11d, r15d
	cmp r11d, r10d
	jl .L7f906
.L7fc8c:
	jne .L7ff8d
	mov rdi, qword ptr [rbp - 56]
	lea rsi, [rbp - 576]
	mov edx, r14d
	call _ZL20stbi__zbuild_huffmanP14stbi__zhuffmanPKhi
	test eax, eax
	je .L7ffeb
	mov rdi, qword ptr [rbp - 80]
	mov eax, r14d
	mov edx, r13d
	lea rsi, [rbp + rax - 576]
	call _ZL20stbi__zbuild_huffmanP14stbi__zhuffmanPKhi
	mov r13, qword ptr [rbp - 48]
	test eax, eax
	jne .L7f040
	jmp .L7ffeb
.L7fcd5:
	mov rdx, qword ptr [rbx + 8]
	mov qword ptr [rbx], rdx
.L7fcdc:
	mov edx, edi
.L7fcde:
	sub edx, ecx
	shrx r14d, r14d, ecx
	mov edi, edx
	mov dword ptr [rbx + 24], r14d
	mov dword ptr [rbx + 16], edx
.L7fcee:
	test edi, edi
	jle .L7fe3e
	lea edx, [rdi - 1]
	xor esi, esi
	mov ecx, edx
	and edx, -8
	shr ecx, 3
	inc ecx
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L7fd10:
	mov byte ptr [rbp + rsi - 2596], r14b
	inc rsi
	shr r14d, 8
	cmp rcx, rsi
	jne .L7fd10
	mov esi, edi
	mov dword ptr [rbx + 24], r14d
	sub esi, edx
	lea edx, [rsi - 8]
	mov dword ptr [rbx + 16], edx
	cmp esi, 8
	jne .L8000b
	cmp edi, 24
	jbe .L7fe46
.L7fd44:
	movzx eax, word ptr [rbp - 2596]
	movzx ecx, word ptr [rbp - 2594]
	xor ecx, eax
	cmp ecx, 65535
	jne .L8000b
	mov rsi, qword ptr [rbx]
	mov r14d, eax
	lea rcx, [rsi + r14]
	cmp rcx, qword ptr [rbx + 8]
	ja .L8001d
	mov rcx, qword ptr [rbx + 48]
	lea rdx, [r15 + r14]
	cmp rdx, rcx
	jbe .L7fdfc
	cmp dword ptr [rbx + 56], 0
	je .L80002
	mov rdi, qword ptr [rbx + 40]
	sub r15, rdi
	add eax, r15d
	jb .L7ffa6
	sub ecx, edi
	cmp ecx, 1
	adc ecx, 0
	cmp eax, ecx
	jbe .L7fdbe
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L7fdb0:
	test ecx, ecx
	js .L7ffa6
	add ecx, ecx
	cmp eax, ecx
	ja .L7fdb0
.L7fdbe:
	mov qword ptr [rbp - 48], r13
	mov r13, r12
	mov r12d, ecx
	mov rsi, r12
	vzeroupper
	call qword ptr [rip + realloc_ptr]
	test rax, rax
	je .L7ffa6
	mov r15d, r15d
	add r12, rax
	mov qword ptr [rbx + 40], rax
	add r15, rax
	mov qword ptr [rbx + 32], r15
	mov qword ptr [rbx + 48], r12
	mov r12, r13
	mov r13, qword ptr [rbp - 48]
	mov rsi, qword ptr [rbx]
.L7fdfc:
	mov rdi, r15
	mov rdx, r14
	vzeroupper
	call qword ptr [rip + memcpy_ptr]
	add qword ptr [rbx], r14
	lea r10, [rip + data_663fd0]
	add r14, qword ptr [rbx + 32]
	mov r15, r14
	mov qword ptr [rbx + 32], r14
.L7fe20:
	test r13b, 1
	jne .L80026
	mov eax, dword ptr [rbx + 16]
	mov r13d, dword ptr [rbx + 24]
	test eax, eax
	jg .L7feee
	jmp .L7fec6
.L7fe3e:
	js .L8000b
	xor ecx, ecx
.L7fe46:
	mov rdx, qword ptr [rbx]
	mov rax, qword ptr [rbx + 8]
	jmp .L7fe72
	nop
.L7fe50:
	lea rdi, [rdx + 1]
	mov qword ptr [rbx], rdi
	movzx esi, byte ptr [rdx]
	mov rdx, rdi
.L7fe5d:
	mov byte ptr [rbp + rcx - 2596], sil
	inc rcx
	cmp rcx, 4
	je .L7fd44
.L7fe72:
	cmp rdx, rax
	jb .L7fe50
	xor esi, esi
	jmp .L7fe5d
.L7fe7b:
	mov qword ptr [rbx + 32], r15
	cmp dword ptr [rbx + 20], 0
	je .L7fe93
	mov r12, qword ptr [rbp - 56]
	cmp ecx, 16
	jge .L7fe20
	jmp .L8002d
.L7fe93:
	mov r12, qword ptr [rbp - 56]
	jmp .L7fe20
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L7fea0:
	lea rdx, [rcx + 1]
	mov qword ptr [rbx], rdx
	movzx ecx, byte ptr [rcx]
.L7feaa:
	movzx ecx, cl
	shlx ecx, ecx, eax
	or r13d, ecx
	lea ecx, [rax + 8]
	mov dword ptr [rbx + 24], r13d
	mov dword ptr [rbx + 16], ecx
	cmp eax, 17
	mov eax, ecx
	jge .L7fee5
.L7fec6:
	shrx ecx, r13d, eax
	test ecx, ecx
	jne .L7fedc
	mov rcx, qword ptr [rbx]
	cmp rcx, qword ptr [rbx + 8]
	jb .L7fea0
	xor ecx, ecx
	jmp .L7feaa
.L7fedc:
	mov rcx, qword ptr [rbx + 8]
	mov qword ptr [rbx], rcx
	jmp .L7feee
.L7fee5:
	mov edx, r13d
	dec ecx
	shr edx
	jmp .L7ff55
.L7feee:
	mov edx, r13d
	lea ecx, [rax - 1]
	shr edx
	mov dword ptr [rbx + 24], edx
	mov dword ptr [rbx + 16], ecx
	cmp eax, 2
	jle .L7ff34
	jmp .L7ff55
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L7ff10:
	lea rsi, [rax + 1]
	mov qword ptr [rbx], rsi
	movzx eax, byte ptr [rax]
.L7ff1a:
	movzx eax, al
	shlx eax, eax, ecx
	or edx, eax
	lea eax, [rcx + 8]
	mov dword ptr [rbx + 24], edx
	mov dword ptr [rbx + 16], eax
	cmp ecx, 17
	mov ecx, eax
	jge .L7ff53
.L7ff34:
	shrx eax, edx, ecx
	test eax, eax
	jne .L7ff4a
	mov rax, qword ptr [rbx]
	cmp rax, qword ptr [rbx + 8]
	jb .L7ff10
	xor eax, eax
	jmp .L7ff1a
.L7ff4a:
	mov rax, qword ptr [rbx + 8]
	mov qword ptr [rbx], rax
	jmp .L7ff55
.L7ff53:
	mov ecx, eax
.L7ff55:
	mov r14d, edx
	lea edi, [rcx - 2]
	xor eax, eax
	shr r14d, 2
	and edx, 3
	mov dword ptr [rbx + 24], r14d
	mov dword ptr [rbx + 16], edi
	je .L7f6ca
	mov qword ptr [rbp - 56], r12
	mov qword ptr [rbp - 48], r13
	cmp edx, 1
	je .L7f004
	cmp edx, 3
	jne .L7efb5
	jmp .L7ffed
.L7ff8d:
	lea rdi, [rip + data_671cc8]
	.byte 0x67,0xe8,0x36,0x03,0x00,0x00
	lea rcx, [rip + aBadCodelengths]
	mov qword ptr [rax], rcx
	jmp .L7ffeb
.L7ffa6:
	lea rbx, [rip + aOutofmem]
	jmp .L7ffb6
.L7ffaf:
	lea rbx, [rip + aBadHuffmanCode]
.L7ffb6:
	lea rdi, [rip + data_671cc8]
	vzeroupper
	.byte 0x67,0xe8,0x0a,0x03,0x00,0x00
	mov qword ptr [rax], rbx
	jmp .L7ffeb
.L7ffcb:
	lea r14, [rip + aNoPresetDict]
	jmp .L7ffdb
.L7ffd4:
	lea r14, [rip + aBadCompression]
.L7ffdb:
	lea rdi, [rip + data_671cc8]
	.byte 0x67,0xe8,0xe8,0x02,0x00,0x00
	mov qword ptr [rax], r14
.L7ffeb:
	xor eax, eax
.L7ffed:
	add rsp, 2568
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
.L80002:
	lea rbx, [rip + aOutputBufferLi]
	jmp .L7ffb6
.L8000b:
	lea rbx, [rip + aZlibCorrupt]
	jmp .L7ffb6
.L80014:
	lea rbx, [rip + aBadDist]
	jmp .L7ffb6
.L8001d:
	lea rbx, [rip + aReadPastBuffer]
	jmp .L7ffb6
.L80026:
	mov eax, 1
	jmp .L7ffed
.L8002d:
	lea rbx, [rip + aUnexpectedEnd]
	jmp .L7ffb6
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
	.size _ZL13stbi__do_zlibP10stbi__zbufPciii, . - _ZL13stbi__do_zlibP10stbi__zbufPciii
.endif

.ifndef FROM_C__ZL20stbi__zbuild_huffmanP14stbi__zhuffmanPKhi
	.section .text._ZL20stbi__zbuild_huffmanP14stbi__zhuffmanPKhi,"ax",@progbits
	.globl _ZL20stbi__zbuild_huffmanP14stbi__zhuffmanPKhi
	.type _ZL20stbi__zbuild_huffmanP14stbi__zhuffmanPKhi,@function
_ZL20stbi__zbuild_huffmanP14stbi__zhuffmanPKhi:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 144
	vxorps xmm0, xmm0, xmm0
	mov r15d, edx
	mov rbx, rsi
	mov edx, 1024
	xor esi, esi
	mov r14, rdi
	mov dword ptr [rbp - 48], 0
	vmovups ymmword ptr [rbp - 80], ymm0
	vmovups ymmword ptr [rbp - 112], ymm0
	vzeroupper
	call qword ptr [rip + memset_ptr]
	test r15d, r15d
	jle .L800bc
	mov eax, r15d
	xor ecx, ecx
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L80090:
	movzx edx, byte ptr [rbx + rcx]
	inc rcx
	inc dword ptr [rbp + 4*rdx - 112]
	cmp rax, rcx
	jne .L80090
	cmp dword ptr [rbp - 108], 2
	lea r12, [rip + aBadSizes]
	jg .L80181
	cmp dword ptr [rbp - 104], 4
	jle .L800ce
	jmp .L80181
.L800bc:
	cmp dword ptr [rbp - 104], 4
	jle .L800ce
	lea r12, [rip + aBadSizes]
	jmp .L80181
.L800ce:
	vmovdqu ymm0, ymmword ptr [rbp - 100]
	lea r12, [rip + aBadSizes]
	vpcmpgtd ymm0, ymm0, ymmword ptr [rip + block_dc180]
	vtestps ymm0, ymm0
	jne .L80181
	vmovdqu xmm0, xmmword ptr [rbp - 68]
	vpcmpgtd xmm0, xmm0, xmmword ptr [rip + block_cfde0]
	vmovmskps eax, xmm0
	test al, al
	jne .L80181
	cmp dword ptr [rbp - 52], 32768
	jg .L80181
	xor eax, eax
	mov ecx, 15
	mov edx, 1
	lea r12, [rip + aBadCodelengths]
	xor esi, esi
	xor edi, edi
	jmp .L8014d
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L80130:
	shlx r9d, edi, ecx
	add edi, edi
	add esi, r8d
	dec ecx
	mov dword ptr [r14 + 4*rax + 1060], r9d
	inc rax
	cmp rax, 15
	je .L801a9
.L8014d:
	mov dword ptr [rbp + 4*rax - 172], edi
	mov word ptr [r14 + 2*rax + 1026], di
	mov word ptr [r14 + 2*rax + 1126], si
	mov r8d, dword ptr [rbp + 4*rax - 108]
	add edi, r8d
	test r8d, r8d
	je .L80130
	lea r9d, [rax + 1]
	shlx r9d, edx, r9d
	cmp edi, r9d
	jle .L80130
.L80181:
	lea rdi, [rip + data_671cc8]
	vzeroupper
	.byte 0x67,0xe8,0x3f,0x01,0x00,0x00
	mov qword ptr [rax], r12
	xor eax, eax
.L80196:
	add rsp, 144
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
.L801a9:
	mov eax, 1
	mov dword ptr [r14 + 1120], 65536
	test r15d, r15d
	jle .L80196
	mov ecx, r15d
	xor edx, edx
	mov esi, 1
	jmp .L801e3
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L801d0:
	inc r8d
	mov dword ptr [rbp + 4*rdi - 176], r8d
.L801db:
	inc rdx
	cmp rdx, rcx
	je .L80196
.L801e3:
	movzx edi, byte ptr [rbx + rdx]
	test edi, edi
	je .L801db
	mov r8d, dword ptr [rbp + 4*rdi - 176]
	movzx r9d, word ptr [r14 + 2*rdi + 1024]
	mov r10d, r8d
	sub r10d, r9d
	movzx r9d, word ptr [r14 + 2*rdi + 1124]
	movsxd r10, r10d
	add r10, r9
	mov byte ptr [r14 + r10 + 1156], dil
	mov word ptr [r14 + 2*r10 + 1444], dx
	cmp dil, 9
	ja .L801d0
	mov r9d, r8d
	rol r9w, 8
	mov r10d, r9d
	shr r9d, 4
	and r10d, 3855
	and r9d, 3855
	shl r10d, 4
	or r9d, r10d
	mov r10d, r9d
	shr r9d, 2
	and r10d, 13107
	and r9d, 13107
	lea r9d, [r9 + 4*r10]
	mov r10d, r9d
	shr r9d
	and r10d, 21845
	and r9d, 21845
	lea r9d, [r9 + 2*r10]
	mov r10b, 16
	sub r10b, dil
	shrx r10d, r9d, r10d
	cmp r10d, 511
	ja .L801d0
	mov r11d, edi
	mov r9d, edx
	mov r10d, r10d
	shl r11d, 9
	or r9d, r11d
	shlx r11, rsi, rdi
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L802b0:
	mov word ptr [r14 + 2*r10], r9w
	add r10, r11
	cmp r10, 512
	jb .L802b0
	jmp .L801d0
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
	.size _ZL20stbi__zbuild_huffmanP14stbi__zhuffmanPKhi, . - _ZL20stbi__zbuild_huffmanP14stbi__zhuffmanPKhi
.endif
