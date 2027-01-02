// The exact code of loader/qr_code.c, function by function. Assembled, it is byte for byte what the original has.
	.include "loader/names.inc"
	.intel_syntax noprefix

// Turns a text into a QR code by choosing numeric, alphanumeric or byte mode.
.ifndef FROM_C_qrcodegen_encodeText
	.section .text.qrcodegen_encodeText,"ax",@progbits
	.globl qrcodegen_encodeText
	.type qrcodegen_encodeText,@function
qrcodegen_encodeText:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 72
	mov qword ptr [rbp - 56], r9
	mov r14d, r8d
	mov ebx, ecx
	mov r13, rdx
	mov r12, rsi
	mov r15, rdi
	call qword ptr [rip + strlen_ptr]
	test rax, rax
	je .L75d1
	mov r8, qword ptr [rbp - 56]
	mov rsi, r15
	mov dword ptr [rbp - 60], ebx
	.byte 0x0f,0x1f,0x40,0x00
.L7500:
	movzx edi, byte ptr [r15]
	inc r15
	lea edx, [rdi - 58]
	cmp dl, -11
	ja .L7500
	lea r15d, [4*r8 + 17]
	mov rbx, r13
	imul r15d, r15d
	add r15d, 7
	shr r15d, 3
	inc r15d
	test dil, dil
	je .L75fe
	mov qword ptr [rbp - 72], rax
	movzx eax, byte ptr [rsi]
	mov qword ptr [rbp - 80], r12
	mov r12, rsi
	mov dword ptr [rbp - 44], r14d
	mov qword ptr [rbp - 88], rbx
	test al, al
	je .L7582
	mov r13, qword ptr [rip + memchr_ptr]
	lea r14, [r12 + 1]
	lea rbx, [rip + a0123456789abcd_0]
	nop
.L7560:
	movsx esi, al
	mov edx, 46
	mov rdi, rbx
	call r13
	test rax, rax
	je .L7645
	movzx eax, byte ptr [r14]
	inc r14
	test al, al
	jne .L7560
.L7582:
	mov rcx, qword ptr [rbp - 72]
	mov rbx, qword ptr [rbp - 88]
	mov r14, qword ptr [rbp - 80]
	mov r13d, dword ptr [rbp - 44]
	cmp rcx, 5957
	ja .L7777
	lea rax, [rcx + 4*rcx]
	lea rax, [rcx + 2*rax + 1]
	shr rax
	add rax, 7
	shr rax, 3
	cmp rax, r15
	ja .L7777
	lea rdi, [rbp - 112]
	mov rsi, r12
	mov rdx, r14
	.byte 0x67,0xe8,0x24,0x2d,0x00,0x00
	jmp .L7745
.L75d1:
	sub rsp, 8
	movzx eax, byte ptr [rbp + 24]
	mov r9d, dword ptr [rbp + 16]
	mov r8, qword ptr [rbp - 56]
	xor edi, edi
	xor esi, esi
	mov edx, ebx
	mov ecx, r14d
	push r13
	push r12
	push rax
	.byte 0x67,0xe8,0x9b,0x01,0x00,0x00
	add rsp, 104
	jmp .L7780
.L75fe:
	cmp rax, 9830
	ja .L7777
	lea eax, [rax + 4*rax]
	mov ecx, 2863311531
	lea eax, [rax + rax + 2]
	imul rcx, rax
	shr rcx, 33
	add ecx, 7
	shr ecx, 3
	cmp ecx, r15d
	ja .L7777
	lea rdi, [rbp - 112]
	mov rdx, r12
	mov r13d, r14d
	mov r14, r12
	.byte 0x67,0xe8,0x20,0x29,0x00,0x00
	jmp .L7745
.L7645:
	mov rsi, qword ptr [rbp - 72]
	mov rbx, qword ptr [rbp - 88]
	mov r14, qword ptr [rbp - 80]
	mov r13d, dword ptr [rbp - 44]
	cmp rsi, r15
	ja .L7777
	cmp rsi, 8
	mov rcx, r14
	setb al
	sub rcx, r12
	cmp rcx, 128
	setb cl
	or cl, al
	je .L7680
	xor eax, eax
	jmp .L7713
.L7680:
	cmp rsi, 128
	jae .L768d
	xor eax, eax
	jmp .L76ea
.L768d:
	mov rax, rsi
	xor ecx, ecx
	and rax, -128
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L76a0:
	vmovups ymm0, ymmword ptr [r12 + rcx]
	vmovups ymm1, ymmword ptr [r12 + rcx + 32]
	vmovups ymm2, ymmword ptr [r12 + rcx + 64]
	vmovups ymm3, ymmword ptr [r12 + rcx + 96]
	vmovups ymmword ptr [r14 + rcx], ymm0
	vmovups ymmword ptr [r14 + rcx + 32], ymm1
	vmovups ymmword ptr [r14 + rcx + 64], ymm2
	vmovups ymmword ptr [r14 + rcx + 96], ymm3
	sub rcx, -128
	cmp rax, rcx
	jne .L76a0
	cmp rsi, rax
	je .L7724
	test sil, 120
	je .L7713
.L76ea:
	mov rcx, rax
	mov rax, rsi
	and rax, -8
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L7700:
	mov rdx, qword ptr [r12 + rcx]
	mov qword ptr [r14 + rcx], rdx
	add rcx, 8
	cmp rax, rcx
	jne .L7700
	jmp .L771f
.L7713:
	movzx ecx, byte ptr [r12 + rax]
	mov byte ptr [r14 + rax], cl
	inc rax
.L771f:
	cmp rsi, rax
	jne .L7713
.L7724:
	mov dword ptr [rbp - 112], 4
	cmp rsi, 4096
	jae .L7777
	lea eax, [8*rsi]
	mov dword ptr [rbp - 96], eax
	mov dword ptr [rbp - 108], esi
	mov qword ptr [rbp - 104], r14
.L7745:
	sub rsp, 8
	movzx eax, byte ptr [rbp + 24]
	mov edx, dword ptr [rbp - 60]
	mov r9d, dword ptr [rbp + 16]
	mov r8, qword ptr [rbp - 56]
	lea rdi, [rbp - 112]
	mov esi, 1
	mov ecx, r13d
	push rbx
	push r14
	push rax
	vzeroupper
	.byte 0x67,0xe8,0x1f,0x00,0x00,0x00
	add rsp, 32
	jmp .L777c
.L7777:
	xor eax, eax
	mov byte ptr [rbx], 0
.L777c:
	add rsp, 72
.L7780:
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
	.size qrcodegen_encodeText, . - qrcodegen_encodeText
.endif

// Builds the QR code grid from data segments with error correction and masking.
.ifndef FROM_C_qrcodegen_encodeSegmentsAdvanced
	.section .text.qrcodegen_encodeSegmentsAdvanced,"ax",@progbits
	.globl qrcodegen_encodeSegmentsAdvanced
	.type qrcodegen_encodeSegmentsAdvanced,@function
qrcodegen_encodeSegmentsAdvanced:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	and rsp, -32
	sub rsp, 352
	test rdi, rdi
	mov r11d, ecx
	mov dword ptr [rsp + 28], edx
	mov qword ptr [rsp], rdi
	setne al
	test rsi, rsi
	sete cl
	or cl, al
	je .L9dea
	test r11d, r11d
	jle .L9d7e
	mov r12d, r8d
	cmp r11d, r8d
	jg .L9d7e
	cmp r12d, 41
	jge .L9d7e
	cmp dword ptr [rsp + 28], 3
	ja .L9e0c
	lea eax, [r9 + 1]
	cmp eax, 8
	ja .L9e0c
	lea eax, [4*r11]
	lea ecx, [8*r11 + 11]
	mov r15, rsi
	lea r14, [rip + qr_code_data_b00994]
	lea rbx, [rip + jpt_78C4]
	mov qword ptr [rsp + 120], r9
	add al, 10
	mov dword ptr [rsp + 256], ecx
	mov dword ptr [rsp + 96], eax
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L7840:
	mov esi, dword ptr [rsp + 28]
	mov edi, r11d
	mov qword ptr [rsp + 8], r11
	call getNumDataCodewords
	mov r11, qword ptr [rsp + 8]
	mov r13d, 0
	test r15, r15
	je .L791a
	lea ecx, [r11 + 7]
	mov rdx, qword ptr [rsp]
	mov rsi, r15
	xor r13d, r13d
	movzx ecx, cl
	imul ecx, ecx, 241
	shr ecx, 12
	nop
.L7880:
	mov r8d, dword ptr [rdx + 4]
	cmp r8, 32768
	jae .L9cb2
	mov edi, dword ptr [rdx + 16]
	cmp edi, 32768
	jae .L9cd4
	cmp r11d, 41
	jae .L9c90
	mov r9d, dword ptr [rdx]
	dec r9d
	cmp r9d, 7
	ja .L9d18
	movsxd r10, dword ptr [rbx + 4*r9]
	mov r9, r14
	add r10, rbx
	jmp r10
	lea r9, [rip + qr_code_data_b009a0]
	jmp .L78e0
	lea r9, [rip + qr_code_data_b009b8]
	jmp .L78e0
	lea r9, [rip + qr_code_data_b009ac]
.L78e0:
	mov r9d, dword ptr [r9 + 4*rcx]
	cmp r9d, 17
	jb .L78f2
	jmp .L9cf6
	xor r9d, r9d
.L78f2:
	shrx r8, r8, r9
	test r8, r8
	jne .L7922
	add edi, r9d
	lea r13, [rdi + r13 + 4]
	cmp r13, 32768
	jae .L7922
	add rdx, 24
	dec rsi
	jne .L7880
.L791a:
	shl eax, 3
	cmp r13d, eax
	jle .L794f
.L7922:
	cmp r11d, r12d
	je .L7941
	mov eax, dword ptr [rsp + 96]
	add dword ptr [rsp + 256], 8
	inc r11d
	add al, 4
	mov dword ptr [rsp + 96], eax
	jmp .L7840
.L7941:
	mov rax, qword ptr [rbp + 32]
	mov byte ptr [rax], 0
	xor eax, eax
	jmp .L9c18
.L794f:
	cmp byte ptr [rbp + 16], 0
	je .L79b8
	mov edi, r11d
	mov esi, 1
	mov ebx, 1
	call getNumDataCodewords
	shl eax, 3
	mov esi, 2
	mov rdi, qword ptr [rsp + 8]
	mov r14d, 2
	cmp r13d, eax
	cmovg ebx, dword ptr [rsp + 28]
	call getNumDataCodewords
	shl eax, 3
	mov esi, 3
	mov rdi, qword ptr [rsp + 8]
	cmp r13d, eax
	cmovg r14d, ebx
	mov ebx, 3
	call getNumDataCodewords
	mov r11, qword ptr [rsp + 8]
	shl eax, 3
	cmp r13d, eax
	cmovg ebx, r14d
	mov dword ptr [rsp + 28], ebx
.L79b8:
	lea edx, [4*r11 + 17]
	mov rdi, qword ptr [rbp + 32]
	xor esi, esi
	xor r12d, r12d
	imul edx, edx
	add edx, 7
	shr edx, 3
	inc edx
	call qword ptr [rip + memset_ptr]
	test r15, r15
	je .L7c22
	mov rax, qword ptr [rsp + 8]
	xor r12d, r12d
	mov edx, 257
	lea rsi, [rip + qr_code_data_b00994]
	lea rdi, [rip + jpt_7B16]
	xor r11d, r11d
	add eax, 7
	movzx eax, al
	imul eax, eax, 241
	shr eax, 12
	jmp .L7a2f
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L7a20:
	inc r11
	mov r15, rcx
	cmp r11, rcx
	je .L7c22
.L7a2f:
	mov r8, qword ptr [rsp]
	lea rbx, [r11 + 2*r11]
	mov r14d, dword ptr [r8 + 8*rbx]
	cmp r14d, 15
	ja .L9d3a
	mov r8d, r12d
	mov rcx, r15
	mov r15d, r14d
	mov r10, qword ptr [rbp + 32]
	lea r9d, [r12 + 1]
	not r8b
	shr r15d, 3
	and r8b, 7
	shlx r8d, r15d, r8d
	mov r15d, r12d
	sar r15d, 3
	movsxd r15, r15d
	or byte ptr [r10 + r15], r8b
	mov r8d, 258
	bextr r15d, r14d, r8d
	mov r8d, r9d
	sar r9d, 3
	not r8b
	movsxd r9, r9d
	and r8b, 7
	shlx r8d, r15d, r8d
	or byte ptr [r10 + r9], r8b
	lea r8d, [r12 + 2]
	bextr r9d, r14d, edx
	and r14d, 1
	mov r15d, r8d
	sar r8d, 3
	not r15b
	movsxd r8, r8d
	and r15b, 7
	shlx r9d, r9d, r15d
	or byte ptr [r10 + r8], r9b
	lea r8d, [r12 + 3]
	mov r9d, r8d
	sar r8d, 3
	not r9b
	movsxd r8, r8d
	and r9b, 7
	shlx r9d, r14d, r9d
	or byte ptr [r10 + r8], r9b
	cmp dword ptr [rsp + 8], 41
	jae .L9c90
	mov r8, qword ptr [rsp]
	lea rbx, [r8 + 8*rbx]
	mov r15d, dword ptr [rbx]
	dec r15d
	cmp r15d, 7
	ja .L9d18
	movsxd r8, dword ptr [rdi + 4*r15]
	mov r14d, dword ptr [rbx + 4]
	add r12d, 4
	mov r15, rsi
	add r8, rdi
	jmp r8
	lea r15, [rip + qr_code_data_b009a0]
	jmp .L7b32
	lea r15, [rip + qr_code_data_b009b8]
	jmp .L7b32
	lea r15, [rip + qr_code_data_b009ac]
.L7b32:
	mov r15d, dword ptr [r15 + 4*rax]
	cmp r15d, 16
	ja .L9d3a
	shrx r8, r14, r15
	test r8, r8
	jne .L9d3a
	test r15d, r15d
	je .L7bb0
	inc r15d
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L7b60:
	lea r8d, [r15 - 2]
	mov r9d, r12d
	dec r15d
	not r9b
	shrx r8d, r14d, r8d
	and r8d, 1
	and r9b, 7
	shlx r8d, r8d, r9d
	mov r9d, r12d
	inc r12d
	sar r9d, 3
	movsxd r9, r9d
	or byte ptr [r10 + r9], r8b
	cmp r15d, 1
	ja .L7b60
	jmp .L7bb0
	test r14, r14
	jne .L9d3a
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L7bb0:
	cmp dword ptr [rbx + 16], 0
	jle .L7a20
	mov r10, qword ptr [rbp + 32]
	xor r14d, r14d
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L7bd0:
	mov r9, qword ptr [rbx + 8]
	mov r15d, r14d
	lea r8d, [r12 + r14]
	shr r15d, 3
	movzx r9d, byte ptr [r9 + r15]
	mov r15d, r14d
	inc r14d
	not r15b
	and r15b, 7
	shrx r9d, r9d, r15d
	mov r15d, r8d
	sar r8d, 3
	not r15b
	and r9d, 1
	movsxd r8, r8d
	and r15b, 7
	shlx r9d, r9d, r15d
	or byte ptr [r10 + r8], r9b
	cmp r14d, dword ptr [rbx + 16]
	jl .L7bd0
	add r12d, r14d
	jmp .L7a20
.L7c22:
	cmp r12d, r13d
	jne .L9e50
	mov esi, dword ptr [rsp + 28]
	mov rdi, qword ptr [rsp + 8]
	call getNumDataCodewords
	shl eax, 3
	mov ecx, eax
	sub ecx, r13d
	jl .L9e72
	je .L7c57
	cmp ecx, 4
	mov edx, 4
	cmovl edx, ecx
	add r13d, edx
.L7c57:
	mov ecx, r13d
	mov rdi, qword ptr [rsp + 8]
	neg ecx
	and ecx, 7
	add ecx, r13d
	test cl, 7
	jne .L9e94
	mov r10, qword ptr [rbp + 32]
	cmp ecx, eax
	jge .L7ce6
	mov edx, 236
	nop dword ptr [rax]
.L7c80:
	mov esi, ecx
	mov r8d, edx
	mov r9d, edx
	mov r14d, edx
	mov r11d, edx
	mov ebx, edx
	mov r15d, edx
	add ecx, 8
	sar esi, 3
	and r8b, 64
	and r9b, 32
	and r14b, 16
	and r11b, -128
	and bl, 8
	and r15b, 4
	movsxd rsi, esi
	or r9b, r8b
	or r14b, r9b
	or r11b, byte ptr [r10 + rsi]
	or bl, r14b
	mov r14d, edx
	or r15b, bl
	mov ebx, edx
	and r14b, 2
	xor edx, 253
	or r14b, r15b
	and bl, 1
	or bl, r14b
	or bl, r11b
	mov byte ptr [r10 + rsi], bl
	cmp ecx, eax
	jl .L7c80
.L7ce6:
	cmp edi, 41
	jae .L9eb6
	mov edx, edi
	shl edx, 4
	sub edx, -128
	imul edx, edi
	lea r14d, [rdx + 64]
	mov qword ptr [rsp + 16], r14
	cmp edi, 2
	jb .L7d3b
	lea eax, [rdi + 8*rdi]
	mov ecx, edi
	lea eax, [rdi + 4*rax]
	shr eax, 8
	sub cl, al
	shr cl
	add cl, al
	shr cl, 2
	add cl, 2
	movzx eax, cl
	imul ecx, eax, -25
	add ecx, 10
	imul ecx, eax
	cmp edi, 7
	lea eax, [rdx + rcx + 83]
	lea r14d, [rdx + rcx + 119]
	cmovae r14d, eax
.L7d3b:
	lea eax, [r14 - 208]
	cmp eax, 29441
	jae .L9e2e
	mov esi, dword ptr [rsp + 28]
	mov qword ptr [rsp + 232], rdx
	lea rdx, [rip + qr_code_data_b008f0]
	mov r8d, edi
	shr r14d, 3
	mov qword ptr [rsp + 176], r8
	mov eax, esi
	lea rcx, [rax + 4*rax]
	lea rax, [rax + 8*rcx]
	lea rcx, [rip + qr_code_data_b00840]
	add rcx, rax
	add rdx, rax
	movsx ebx, byte ptr [r8 + rcx]
	movsx r15d, byte ptr [r8 + rdx]
	call getNumDataCodewords
	mov dword ptr [rsp + 88], eax
	mov eax, r14d
	lea ecx, [r15 - 1]
	cwd
	idiv bx
	mov dword ptr [rsp + 80], ecx
	cmp ecx, 30
	jae .L9ed8
	movzx ecx, dx
	mov dword ptr [rsp + 108], ebx
	cwde
	lea rdi, [rsp + 32]
	xor esi, esi
	sub ebx, ecx
	sub eax, r15d
	mov dword ptr [rsp + 152], ebx
	mov ebx, r15d
	mov dword ptr [rsp + 156], eax
	mov rdx, rbx
	call qword ptr [rip + memset_ptr]
	mov rax, rbx
	mov dl, 1
	xor ecx, ecx
	mov byte ptr [rsp + rbx + 31], 1
	mov qword ptr [rsp], rbx
	mov qword ptr [rsp + 160], r15
	neg rax
	jmp .L7e23
	nop dword ptr [rax]
.L7e00:
	mov ecx, dword ptr [rsp + 72]
	mov r15, qword ptr [rsp + 160]
	add dl, dl
	and r12b, 29
	xor r12b, dl
	mov edx, r12d
	inc ecx
	cmp ecx, r15d
	je .L7f51
.L7e23:
	movzx r12d, dl
	mov edi, 1
	mov dword ptr [rsp + 72], ecx
	mov r8d, r12d
	mov r9d, r12d
	mov r10d, r12d
	mov r11d, r12d
	mov esi, r12d
	mov ebx, r12d
	sar r12b, 7
	and r8d, 2
	and r9d, 4
	and r10d, 8
	and r11d, 16
	and esi, 32
	and ebx, 64
	jmp .L7e6e
	.byte 0x66,0x90
.L7e60:
	lea rcx, [rax + rdi + 1]
	inc rdi
	cmp rcx, 1
	je .L7e00
.L7e6e:
	movzx r14d, byte ptr [rsp + rdi + 31]
	mov r13d, r12d
	and r13b, r14b
	mov r15d, r14d
	lea ecx, [r13 + r13]
	sar r13b, 7
	and r13b, 29
	test ebx, ebx
	cmove r15d, ebx
	xor r15b, cl
	mov ecx, r14d
	xor r13b, r15b
	sar r15b, 7
	add r13b, r13b
	and r15b, 29
	test esi, esi
	cmove ecx, esi
	xor cl, r13b
	mov r13d, r14d
	xor r15b, cl
	sar cl, 7
	add r15b, r15b
	and cl, 29
	test r11d, r11d
	cmove r13d, r11d
	xor r13b, r15b
	mov r15d, r14d
	xor cl, r13b
	sar r13b, 7
	add cl, cl
	and r13b, 29
	test r10d, r10d
	cmove r15d, r10d
	xor r15b, cl
	mov ecx, r14d
	xor r13b, r15b
	sar r15b, 7
	add r13b, r13b
	and r15b, 29
	test r9d, r9d
	cmove ecx, r9d
	xor cl, r13b
	mov r13d, r14d
	xor r15b, cl
	sar cl, 7
	add r15b, r15b
	and cl, 29
	test r8d, r8d
	cmove r13d, r8d
	xor r13b, r15b
	mov r15d, 0
	xor cl, r13b
	sar r13b, 7
	add cl, cl
	and r13b, 29
	test dl, 1
	cmove r14d, r15d
	xor r14b, cl
	xor r14b, r13b
	mov byte ptr [rsp + rdi + 31], r14b
	cmp rdi, qword ptr [rsp]
	jae .L7e60
	xor r14b, byte ptr [rsp + rdi + 32]
	mov byte ptr [rsp + rdi + 31], r14b
	jmp .L7e60
.L7f51:
	mov r14d, dword ptr [rsp + 108]
	mov r12d, dword ptr [rsp + 152]
	mov rdx, qword ptr [rsp]
	test r14b, r14b
	jle .L867a
	mov eax, dword ptr [rsp + 80]
	mov rsi, qword ptr [rbp + 24]
	mov rcx, qword ptr [rbp + 32]
	mov r11d, edx
	movsx r10, r14w
	movsxd r8, dword ptr [rsp + 88]
	mov r9d, dword ptr [rsp + 156]
	and r11d, 24
	mov qword ptr [rsp + 184], r10
	mov qword ptr [rsp + 136], r11
	mov qword ptr [rsp + 144], rax
	mov rax, rsi
	lea r13, [rcx + r8 + 1]
	lea rbx, [rcx + r8]
	mov qword ptr [rsp + 88], rcx
	mov qword ptr [rsp + 240], r9
	sub rax, rcx
	cmp r15b, 8
	mov qword ptr [rsp + 208], r13
	mov qword ptr [rsp + 248], rax
	setb al
	cmp r14b, 1
	setne dil
	or dil, al
	mov eax, edx
	and eax, 2147483520
	mov byte ptr [rsp + 71], dil
	lea rdi, [rsi + r8 + 96]
	mov qword ptr [rsp + 168], rax
	imul rax, r10
	mov qword ptr [rsp + 224], rax
	lea rax, [rsi + r8]
	mov rsi, r8
	xor r8d, r8d
.L8014:
	mov r14d, r12d
	xor r12d, r12d
	mov qword ptr [rsp + 192], rdi
	mov qword ptr [rsp + 112], rsi
	mov rdi, rbx
	mov qword ptr [rsp + 200], rax
	mov qword ptr [rsp + 128], r8
	cmp r8d, r14d
	setge r12b
	xor esi, esi
	vzeroupper
	call qword ptr [rip + memset_ptr]
	add r12d, dword ptr [rsp + 156]
	mov rsi, qword ptr [rbp + 24]
	mov rdi, qword ptr [rsp + 88]
	mov dword ptr [rsp + 288], r12d
	mov r12d, r14d
	mov r14d, dword ptr [rsp + 108]
	jle .L83c5
	mov r8d, dword ptr [rsp + 288]
	xor eax, eax
	mov qword ptr [rsp + 80], r8
	jmp .L80bb
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L8090:
	mov rax, qword ptr [rsp + 72]
	mov r8, qword ptr [rsp + 80]
	mov r15, qword ptr [rsp + 160]
	mov r13, qword ptr [rsp + 208]
	mov rdi, qword ptr [rsp + 88]
	inc rax
	cmp rax, r8
	je .L8370
.L80bb:
	mov r14, qword ptr [rsp + 144]
	movzx r12d, byte ptr [rbx]
	xor r12b, byte ptr [rdi + rax]
	mov rdi, rbx
	mov rsi, r13
	mov qword ptr [rsp + 72], rax
	mov rdx, r14
	call qword ptr [rip + memmove_ptr]
	mov byte ptr [rbx + r14], 0
	cmp r15b, 8
	jae .L8100
	mov r13, qword ptr [rsp]
	xor eax, eax
	jmp .L826c
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L8100:
	vmovdqa xmm10, xmmword ptr [rip + qr_code_block_ab9140]
	cmp r15b, 31
	ja .L8550
	mov r13, qword ptr [rsp]
	mov rcx, qword ptr [rsp + 136]
	xor eax, eax
	jmp .L81d7
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L8130:
	vpaddb xmm9, xmm2, xmm2
	vpcmpgtb xmm2, xmm1, xmm2
	vpxor xmm3, xmm9, xmm3
	vpand xmm2, xmm10, xmm2
	vpxor xmm2, xmm3, xmm2
	vpcmpgtb xmm3, xmm1, xmm3
	vpaddb xmm2, xmm2, xmm2
	vpand xmm3, xmm10, xmm3
	vpxor xmm2, xmm2, xmm4
	vmovq xmm4, qword ptr [rbx + rax]
	vpxor xmm3, xmm2, xmm3
	vpcmpgtb xmm2, xmm1, xmm2
	vpaddb xmm3, xmm3, xmm3
	vpand xmm2, xmm10, xmm2
	vpxor xmm3, xmm3, xmm5
	vpxor xmm2, xmm3, xmm2
	vpcmpgtb xmm3, xmm1, xmm3
	vpaddb xmm2, xmm2, xmm2
	vpand xmm3, xmm10, xmm3
	vpxor xmm2, xmm2, xmm6
	vpxor xmm3, xmm2, xmm3
	vpcmpgtb xmm2, xmm1, xmm2
	vpaddb xmm3, xmm3, xmm3
	vpand xmm2, xmm10, xmm2
	vpxor xmm0, xmm4, xmm0
	vpxor xmm3, xmm3, xmm7
	vpxor xmm2, xmm3, xmm2
	vpcmpgtb xmm3, xmm1, xmm3
	vpaddb xmm2, xmm2, xmm2
	vpand xmm3, xmm10, xmm3
	vpxor xmm2, xmm8, xmm2
	vpxor xmm3, xmm2, xmm3
	vpcmpgtb xmm1, xmm1, xmm2
	vpaddb xmm3, xmm3, xmm3
	vpand xmm1, xmm10, xmm1
	vpxor xmm0, xmm0, xmm3
	vpxor xmm0, xmm0, xmm1
	vmovq qword ptr [rbx + rax], xmm0
	add rax, 8
	cmp rcx, rax
	je .L8260
.L81d7:
	vmovq xmm0, qword ptr [rsp + rax + 32]
	vpxor xmm1, xmm1, xmm1
	vmovdqa xmm2, xmm0
	test r12b, r12b
	js .L81ee
	vpxor xmm2, xmm2, xmm2
.L81ee:
	vpxor xmm3, xmm3, xmm3
	test r12b, 64
	je .L81fc
	vmovdqa xmm3, xmm0
.L81fc:
	vpxor xmm4, xmm4, xmm4
	test r12b, 32
	je .L820a
	vmovdqa xmm4, xmm0
.L820a:
	vpxor xmm5, xmm5, xmm5
	test r12b, 16
	je .L8218
	vmovdqa xmm5, xmm0
.L8218:
	vpxor xmm6, xmm6, xmm6
	test r12b, 8
	je .L8226
	vmovdqa xmm6, xmm0
.L8226:
	vpxor xmm7, xmm7, xmm7
	test r12b, 4
	je .L8234
	vmovdqa xmm7, xmm0
.L8234:
	vpxor xmm8, xmm8, xmm8
	test r12b, 2
	je .L8243
	vmovdqa xmm8, xmm0
.L8243:
	test r12b, 1
	jne .L8130
	vpxor xmm0, xmm0, xmm0
	jmp .L8130
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L8260:
	mov rax, rcx
	cmp ecx, r13d
	je .L8090
.L826c:
	movzx ecx, r12b
.L8270:
	movzx edi, byte ptr [rsp + rax + 32]
	mov r14d, r12d
	mov r11d, ecx
	mov edx, ecx
	mov esi, ecx
	mov r8d, ecx
	mov r9d, ecx
	mov r10d, ecx
	sar r14b, 7
	and r11d, 64
	and edx, 2
	and esi, 4
	and r8d, 8
	and r9d, 16
	and r10d, 32
	and r14b, dil
	lea r15d, [r14 + r14]
	sar r14b, 7
	and r14b, 29
	test r11d, r11d
	cmovne r11d, edi
	xor r11b, r15b
	xor r14b, r11b
	sar r11b, 7
	add r14b, r14b
	and r11b, 29
	test r10d, r10d
	cmovne r10d, edi
	xor r10b, r14b
	xor r11b, r10b
	sar r10b, 7
	add r11b, r11b
	and r10b, 29
	test r9d, r9d
	cmovne r9d, edi
	xor r9b, r11b
	xor r10b, r9b
	sar r9b, 7
	add r10b, r10b
	and r9b, 29
	test r8d, r8d
	cmovne r8d, edi
	xor r8b, r10b
	xor r9b, r8b
	sar r8b, 7
	add r9b, r9b
	and r8b, 29
	test esi, esi
	cmovne esi, edi
	xor sil, r9b
	xor r8b, sil
	sar sil, 7
	add r8b, r8b
	and sil, 29
	test edx, edx
	cmovne edx, edi
	xor dl, r8b
	xor r8d, r8d
	xor sil, dl
	sar dl, 7
	add sil, sil
	and dl, 29
	test r12b, 1
	cmove edi, r8d
	xor dil, byte ptr [rbx + rax]
	xor dil, sil
	xor dil, dl
	mov byte ptr [rbx + rax], dil
	inc rax
	cmp r13, rax
	jne .L8270
	jmp .L8090
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L8370:
	mov rsi, qword ptr [rbp + 24]
	mov r14d, dword ptr [rsp + 108]
	mov r12d, dword ptr [rsp + 152]
	mov r9, qword ptr [rsp + 240]
	xor eax, eax
	mov rcx, qword ptr [rsp + 128]
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L83a0:
	cmp r9, rax
	mov edx, 0
	movzx r10d, byte ptr [rdi + rax]
	cmove edx, r12d
	inc rax
	sub ecx, edx
	movsxd rcx, ecx
	mov byte ptr [rsi + rcx], r10b
	add ecx, r14d
	cmp r8, rax
	jne .L83a0
.L83c5:
	mov rax, qword ptr [rsp + 248]
	mov r8, qword ptr [rsp + 128]
	add rax, r8
	cmp rax, 128
	setb al
	or al, byte ptr [rsp + 71]
	je .L8410
	mov rax, qword ptr [rsp + 112]
	mov rdx, qword ptr [rsp]
	mov r10, qword ptr [rsp + 184]
	mov rdi, qword ptr [rsp + 192]
	xor ecx, ecx
	jmp .L84e9
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L8410:
	mov rdx, qword ptr [rsp]
	mov r11, qword ptr [rsp + 136]
	mov rdi, qword ptr [rsp + 192]
	test r15b, r15b
	js .L8435
	mov r10, qword ptr [rsp + 184]
	xor ecx, ecx
	jmp .L84a1
.L8435:
	mov r10, qword ptr [rsp + 184]
	mov rcx, qword ptr [rsp + 168]
	xor eax, eax
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L8450:
	vmovdqu ymm0, ymmword ptr [r13 + rax - 1]
	vmovdqu ymm1, ymmword ptr [r13 + rax + 31]
	vmovdqu ymm2, ymmword ptr [r13 + rax + 63]
	vmovdqu ymm3, ymmword ptr [r13 + rax + 95]
	vmovdqu ymmword ptr [rdi + rax - 96], ymm0
	vmovdqu ymmword ptr [rdi + rax - 64], ymm1
	vmovdqu ymmword ptr [rdi + rax - 32], ymm2
	vmovdqu ymmword ptr [rdi + rax], ymm3
	sub rax, -128
	cmp rcx, rax
	jne .L8450
	cmp ecx, edx
	je .L8502
	mov rcx, qword ptr [rsp + 168]
	test dl, 120
	je .L8536
.L84a1:
	mov rax, qword ptr [rsp + 112]
	mov r8, qword ptr [rsp + 200]
	add rax, r11
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L84c0:
	mov rdi, qword ptr [rbx + rcx]
	mov qword ptr [r8 + rcx], rdi
	add rcx, 8
	cmp r11, rcx
	jne .L84c0
	mov rdi, qword ptr [rsp + 192]
	mov r8, qword ptr [rsp + 128]
	mov rcx, r11
	cmp r11d, edx
	je .L8502
.L84e9:
	add rax, rsi
	.byte 0x0f,0x1f,0x40,0x00
.L84f0:
	movzx esi, byte ptr [rbx + rcx]
	inc rcx
	mov byte ptr [rax], sil
	add rax, r10
	cmp rdx, rcx
	jne .L84f0
.L8502:
	movsxd rax, dword ptr [rsp + 288]
	mov rsi, qword ptr [rsp + 112]
	inc r8
	inc rdi
	add qword ptr [rsp + 88], rax
	mov rax, qword ptr [rsp + 200]
	inc rsi
	inc rax
	cmp r8d, r14d
	jne .L8014
	jmp .L867a
.L8536:
	mov rax, qword ptr [rsp + 224]
	mov rcx, qword ptr [rsp + 112]
	add rax, rcx
	mov rcx, qword ptr [rsp + 168]
	jmp .L84e9
.L8550:
	vmovdqa ymm0, ymmword ptr [rip + qr_code_block_ae9600]
	xor eax, eax
	jmp .L85fa
	nop
.L8560:
	vpaddb ymm10, ymm3, ymm3
	vpcmpgtb ymm3, ymm2, ymm3
	vpxor ymm1, ymm1, ymmword ptr [rbx + rax]
	vpxor ymm4, ymm10, ymm4
	vpand ymm3, ymm3, ymm0
	vpxor ymm3, ymm4, ymm3
	vpcmpgtb ymm4, ymm2, ymm4
	vpaddb ymm3, ymm3, ymm3
	vpand ymm4, ymm4, ymm0
	vpxor ymm3, ymm3, ymm5
	vpxor ymm4, ymm3, ymm4
	vpcmpgtb ymm3, ymm2, ymm3
	vpaddb ymm4, ymm4, ymm4
	vpand ymm3, ymm3, ymm0
	vpxor ymm4, ymm4, ymm6
	vpxor ymm3, ymm4, ymm3
	vpcmpgtb ymm4, ymm2, ymm4
	vpaddb ymm3, ymm3, ymm3
	vpand ymm4, ymm4, ymm0
	vpxor ymm3, ymm3, ymm7
	vpxor ymm4, ymm3, ymm4
	vpcmpgtb ymm3, ymm2, ymm3
	vpaddb ymm4, ymm4, ymm4
	vpand ymm3, ymm3, ymm0
	vpxor ymm4, ymm8, ymm4
	vpxor ymm3, ymm4, ymm3
	vpcmpgtb ymm4, ymm2, ymm4
	vpaddb ymm3, ymm3, ymm3
	vpand ymm4, ymm4, ymm0
	vpxor ymm3, ymm9, ymm3
	vpxor ymm4, ymm3, ymm4
	vpcmpgtb ymm2, ymm2, ymm3
	vpaddb ymm4, ymm4, ymm4
	vpand ymm2, ymm2, ymm0
	vpxor ymm1, ymm1, ymm4
	vpxor ymm1, ymm1, ymm2
	vmovdqu ymmword ptr [rbx + rax], ymm1
	add rax, 32
.L85fa:
	vmovdqu ymm1, ymmword ptr [rsp + rax + 32]
	vpxor xmm2, xmm2, xmm2
	vmovdqa ymm3, ymm1
	test r12b, r12b
	js .L8611
	vpxor xmm3, xmm3, xmm3
.L8611:
	vpxor xmm4, xmm4, xmm4
	test r12b, 64
	je .L861f
	vmovdqa ymm4, ymm1
.L861f:
	vpxor xmm5, xmm5, xmm5
	test r12b, 32
	je .L862d
	vmovdqa ymm5, ymm1
.L862d:
	vpxor xmm6, xmm6, xmm6
	test r12b, 16
	je .L863b
	vmovdqa ymm6, ymm1
.L863b:
	vpxor xmm7, xmm7, xmm7
	test r12b, 8
	je .L8649
	vmovdqa ymm7, ymm1
.L8649:
	vpxor xmm8, xmm8, xmm8
	test r12b, 4
	je .L8658
	vmovdqa ymm8, ymm1
.L8658:
	vpxor xmm9, xmm9, xmm9
	test r12b, 2
	je .L8667
	vmovdqa ymm9, ymm1
.L8667:
	test r12b, 1
	jne .L8560
	vpxor xmm1, xmm1, xmm1
	jmp .L8560
.L867a:
	mov rbx, qword ptr [rsp + 8]
	mov r13, qword ptr [rbp + 32]
	mov edi, ebx
	mov rsi, r13
	vzeroupper
	call initializeFunctionModules
	cmp ebx, 2
	jb .L86d3
	lea eax, [rbx + 8*rbx]
	mov ecx, ebx
	mov rdx, qword ptr [rsp + 232]
	lea eax, [rbx + 4*rax]
	shr eax, 8
	sub cl, al
	shr cl
	add cl, al
	shr cl, 2
	add cl, 2
	movzx eax, cl
	imul ecx, eax, -25
	add ecx, 10
	imul ecx, eax
	cmp ebx, 7
	lea eax, [rdx + rcx + 83]
	lea ecx, [rdx + rcx + 119]
	cmovae ecx, eax
	mov qword ptr [rsp + 16], rcx
.L86d3:
	mov rax, qword ptr [rsp + 16]
	add eax, 4294967088
	cmp eax, 29441
	jae .L9e2e
	movzx ecx, byte ptr [r13]
	lea eax, [rcx - 21]
	cmp al, -99
	jae .L9d5c
	mov rax, qword ptr [rsp + 16]
	mov qword ptr [rsp], rcx
	movzx ecx, cl
	lea edx, [rcx - 1]
	mov r9d, edx
	mov dword ptr [rsp + 72], edx
	and eax, 32760
	mov qword ptr [rsp + 16], rax
	xor eax, eax
	jmp .L872a
	.byte 0x0f,0x1f,0x40,0x00
.L8720:
	sub r9d, 2
	jle .L8882
.L872a:
	cmp r9d, 6
	mov edx, 5
	cmove r9d, edx
	cmp r9d, ecx
	jae .L9c4c
	mov r14d, dword ptr [rsp + 72]
	lea r10d, [r9 + 1]
	lea r11d, [r9 - 1]
	xor ebx, ebx
	jmp .L876c
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L8760:
	mov r13, qword ptr [rbp + 32]
.L8764:
	inc ebx
	add r14d, -1
	jae .L8720
.L876c:
	test r10b, 2
	mov r12d, ebx
	cmove r12d, r14d
	cmp r12d, ecx
	jae .L9c4c
	imul r12d, ecx
	lea edx, [r12 + r9]
	mov r15d, edx
	mov edi, edx
	shr r15d, 3
	and edi, 7
	movzx r13d, byte ptr [r13 + r15 + 1]
	bt r13d, edi
	jb .L8800
	cmp eax, dword ptr [rsp + 16]
	jge .L8800
	and dl, 7
	mov esi, 1
	mov edi, eax
	shlx edx, esi, edx
	mov rsi, qword ptr [rbp + 24]
	sar edi, 3
	movsxd rdi, edi
	mov r8d, edx
	not r8b
	and r8b, r13b
	or r13b, dl
	movzx edi, byte ptr [rsi + rdi]
	mov esi, eax
	movzx edx, r13b
	not sil
	movzx esi, sil
	and esi, 7
	bt edi, esi
	movzx esi, r8b
	cmovb esi, edx
	mov rdx, qword ptr [rbp + 32]
	inc eax
	mov byte ptr [rdx + r15 + 1], sil
	jmp .L8804
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L8800:
	mov rdx, qword ptr [rbp + 32]
.L8804:
	add r12d, r11d
	mov r15d, r12d
	shr r15d, 3
	movzx r13d, byte ptr [rdx + r15 + 1]
	mov edx, r12d
	and edx, 7
	bt r13d, edx
	jb .L8760
	cmp eax, dword ptr [rsp + 16]
	jge .L8760
	mov rdi, qword ptr [rbp + 24]
	mov esi, eax
	and r12b, 7
	mov edx, 1
	sar esi, 3
	shlx edx, edx, r12d
	movsxd rsi, esi
	mov r8d, edx
	not r8b
	movzx esi, byte ptr [rdi + rsi]
	mov edi, eax
	and r8b, r13b
	or r13b, dl
	not dil
	movzx edx, r13b
	mov r13, qword ptr [rbp + 32]
	movzx edi, dil
	and edi, 7
	bt esi, edi
	movzx esi, r8b
	cmovb esi, edx
	inc eax
	mov byte ptr [r13 + r15 + 1], sil
	jmp .L8764
.L8882:
	cmp eax, dword ptr [rsp + 16]
	jne .L9efa
	lea r8d, [8*rcx]
	lea edx, [rcx + rcx]
	lea eax, [rcx - 7]
	mov r9d, 7
	mov r10d, 1
	sub r8d, ecx
	lea edi, [rdx + 2*rdx]
	add r8d, 6
.L88b0:
	mov r11d, r8d
	mov esi, r8d
	add r8d, edx
	and r11b, 7
	shr esi, 3
	shlx r11d, r10d, r11d
	not r11b
	and byte ptr [r13 + rsi + 1], r11b
	lea esi, [rdi + r9]
	add r9d, 2
	mov r11d, esi
	and sil, 7
	shlx esi, r10d, esi
	shr r11d, 3
	not sil
	and byte ptr [r13 + r11 + 1], sil
	cmp r9d, eax
	jl .L88b0
	lea esi, [rcx - 8]
	mov r9d, ecx
	lea edx, [rcx - 4]
	mov r10d, 4294967292
	mov r11d, 4294967289
	mov ebx, 1
	mov r8d, esi
	neg r9d
	mov qword ptr [rsp + 16], rdx
	mov dword ptr [rsp + 72], esi
	imul r8d, ecx
	jmp .L894a
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L8930:
	mov r13, qword ptr [rbp + 32]
	inc r10d
	add r11d, ecx
	add r8d, ecx
	add r9d, ecx
	cmp r10d, 5
	je .L8a7a
.L894a:
	cmp byte ptr [rsp], 8
	mov r14d, r10d
	lea r12d, [r10 + 3]
	setae sil
	neg r14d
	cmovs r14d, r10d
	cmp r12d, ecx
	setb dil
	cmp r14d, 5
	setb r15b
	and r15b, dil
	test r15b, sil
	je .L8997
	mov esi, r12d
	imul esi, ecx
	add esi, dword ptr [rsp + 72]
	mov edi, esi
	and sil, 7
	shlx esi, ebx, esi
	shr edi, 3
	not sil
	and byte ptr [r13 + rdi + 1], sil
.L8997:
	mov rdx, qword ptr [rsp + 16]
	xor edi, edi
	lea r13d, [r10 + rdx]
	jmp .L89bb
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L89b0:
	inc edi
	cmp edi, 8
	je .L8930
.L89bb:
	lea esi, [rdi - 3]
	mov r15d, esi
	neg r15d
	cmovs r15d, esi
	cmp r14d, r15d
	cmova r15d, r14d
	cmp r15d, 4
	je .L89db
	cmp r15d, 2
	jne .L89b0
.L89db:
	cmp r12d, ecx
	setae sil
	cmp edi, ecx
	setae r15b
	or r15b, sil
	jne .L8a0d
	lea esi, [r9 + rdi]
	mov rdx, qword ptr [rbp + 32]
	mov r15d, esi
	and sil, 7
	shlx esi, ebx, esi
	shr r15d, 3
	not sil
	and byte ptr [rdx + r15 + 1], sil
.L8a0d:
	mov r15d, eax
	add r15d, edi
	js .L8a3f
	cmp r12d, ecx
	jae .L8a3f
	cmp r15d, ecx
	jae .L8a3f
	lea esi, [r11 + rdi]
	mov rdx, qword ptr [rbp + 32]
	mov r15d, esi
	and sil, 7
	shlx esi, ebx, esi
	shr r15d, 3
	not sil
	and byte ptr [rdx + r15 + 1], sil
.L8a3f:
	cmp edi, ecx
	setae sil
	cmp r13d, ecx
	setae r15b
	or r15b, sil
	jne .L89b0
	lea esi, [r8 + rdi]
	mov rdx, qword ptr [rbp + 32]
	mov r15d, esi
	and sil, 7
	shlx esi, ebx, esi
	shr r15d, 3
	not sil
	and byte ptr [rdx + r15 + 1], sil
	jmp .L89b0
.L8a7a:
	cmp dword ptr [rsp + 8], 1
	je .L8f01
	imul rax, qword ptr [rsp + 176], 613566757
	mov r11, qword ptr [rsp + 8]
	mov esi, r11d
	shr rax, 32
	sub esi, eax
	shr esi
	add esi, eax
	mov eax, esi
	and esi, -4
	shr eax, 2
	add esi, 4
	lea edx, [rax + 1]
	lea edi, [rax + 2]
	lea r8, [rax + 2]
	mov qword ptr [rsp + 72], rdx
	lea edx, [rax + 2*rax]
	mov eax, dword ptr [rsp + 256]
	add eax, edx
	xor edx, edx
	div esi
	mov edx, dword ptr [rsp + 96]
	add al, al
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L8ae0:
	mov byte ptr [rsp + r8 + 31], dl
	dec r8
	sub dl, al
	cmp r8, 1
	ja .L8ae0
	mov eax, edi
	xor r9d, r9d
	mov r8d, 1
	mov byte ptr [rsp + 32], 6
	mov qword ptr [rsp + 96], rax
	imul rax, qword ptr [rsp + 176], 613566757
	shr rax, 32
	sub r11d, eax
	shr r11d
	add r11d, eax
	shr r11d, 2
	lea r10, [r11 + 2]
	inc r11
	mov qword ptr [rsp + 16], r10
	jmp .L8b3e
.L8b30:
	inc r9
	cmp r9, qword ptr [rsp + 96]
	je .L8cec
.L8b3e:
	mov rdi, r9
	xor rdi, qword ptr [rsp + 72]
	xor ebx, ebx
	jmp .L8b58
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L8b50:
	inc rbx
	cmp r10, rbx
	je .L8b30
.L8b58:
	mov eax, ebx
	or eax, r9d
	je .L8b50
	mov rsi, r11
	mov rax, rdi
	xor rsi, rbx
	or rax, rbx
	sete al
	or rsi, r9
	je .L8b50
	test al, al
	jne .L8b50
	movzx eax, byte ptr [rsp + rbx + 32]
	movzx r14d, al
	lea r15d, [r14 - 1]
	cmp r15d, ecx
	jae .L9c6e
	movzx r12d, byte ptr [rsp + r9 + 32]
	test r12d, r12d
	je .L9c6e
	lea r13d, [r12 - 1]
	cmp r13d, ecx
	jae .L9c6e
	imul r15d, ecx
	mov rdx, qword ptr [rbp + 32]
	mov r10, rdi
	lea esi, [r15 + r13]
	mov edi, esi
	and sil, 7
	shlx esi, r8d, esi
	shr edi, 3
	not sil
	and byte ptr [rdx + rdi + 1], sil
	cmp r12b, byte ptr [rsp]
	jae .L9c6e
	lea esi, [r15 + r12]
	mov edi, esi
	and sil, 7
	shlx esi, r8d, esi
	shr edi, 3
	not sil
	and byte ptr [rdx + rdi + 1], sil
	lea edi, [r12 + 1]
	cmp edi, ecx
	jae .L9c6e
	add r15d, edi
	mov esi, r15d
	and r15b, 7
	shlx r15d, r8d, r15d
	shr esi, 3
	not r15b
	and byte ptr [rdx + rsi + 1], r15b
	cmp al, byte ptr [rsp]
	jae .L9c6e
	mov eax, r14d
	mov r8d, 1
	inc r14d
	imul eax, ecx
	lea esi, [rax + r13]
	mov r15d, esi
	and sil, 7
	shlx esi, r8d, esi
	shr r15d, 3
	not sil
	and byte ptr [rdx + r15 + 1], sil
	lea esi, [rax + r12]
	add eax, edi
	mov r15d, esi
	and sil, 7
	shr r15d, 3
	shlx esi, r8d, esi
	or byte ptr [rdx + r15 + 1], sil
	mov esi, eax
	and al, 7
	shlx eax, r8d, eax
	shr esi, 3
	not al
	and byte ptr [rdx + rsi + 1], al
	cmp r14d, ecx
	jae .L9c6e
	imul r14d, ecx
	mov edx, 1
	add r13d, r14d
	add r12d, r14d
	add r14d, edi
	mov rdi, r10
	mov r10, qword ptr [rsp + 16]
	mov eax, r13d
	and r13b, 7
	shlx esi, edx, r13d
	mov r13, qword ptr [rbp + 32]
	shr eax, 3
	not sil
	and byte ptr [r13 + rax + 1], sil
	mov eax, r12d
	and r12b, 7
	shlx esi, edx, r12d
	shr eax, 3
	not sil
	and byte ptr [r13 + rax + 1], sil
	mov eax, r14d
	and r14b, 7
	shlx esi, edx, r14d
	shr eax, 3
	not sil
	and byte ptr [r13 + rax + 1], sil
	jmp .L8b50
.L8cec:
	cmp dword ptr [rsp + 8], 7
	jb .L8f01
	mov rdx, qword ptr [rsp + 8]
	mov eax, edx
	shr edx, 5
	imul edx, edx, 7973
	shl eax, 7
	xor edx, eax
	lea eax, [rdx + rdx]
	shr edx, 11
	imul edx, edx, 7973
	xor edx, eax
	lea eax, [rdx + rdx]
	shr edx, 11
	imul edx, edx, 7973
	xor edx, eax
	lea eax, [rdx + rdx]
	shr edx, 11
	imul edx, edx, 7973
	xor edx, eax
	lea eax, [rdx + rdx]
	shr edx, 11
	imul edx, edx, 7973
	xor edx, eax
	lea esi, [rdx + rdx]
	shr edx, 11
	imul eax, edx, 7973
	xor eax, esi
	mov rsi, qword ptr [rsp + 176]
	shl rsi, 12
	or rax, rsi
	cmp rax, 262144
	jae .L9f3e
	cmp byte ptr [rsp], 11
	jb .L9c6e
	lea edx, [rcx - 11]
	lea edi, [rcx - 10]
	lea r8d, [rcx - 9]
	xor r9d, r9d
	mov r10d, 1
	mov esi, edx
	imul edi, ecx
	imul r8d, ecx
	imul esi, ecx
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L8da0:
	mov r11d, edx
	mov ebx, edx
	shr r11d, 3
	and bl, 7
	movzx r14d, byte ptr [r13 + r11 + 1]
	shlx ebx, r10d, ebx
	mov r15d, ebx
	not r15b
	and r15b, r14b
	or r14b, bl
	test al, 1
	movzx ebx, r14b
	movzx r14d, r15b
	cmovne r14d, ebx
	mov byte ptr [r13 + r11 + 1], r14b
	lea r11d, [rsi + r9]
	mov ebx, r11d
	and r11b, 7
	shr ebx, 3
	shlx r11d, r10d, r11d
	movzx r14d, byte ptr [r13 + rbx + 1]
	mov r15d, r11d
	not r15b
	and r15b, r14b
	or r14b, r11b
	test al, 1
	movzx r11d, r15b
	movzx r14d, r14b
	cmove r14d, r11d
	lea r11d, [rdx + 1]
	mov byte ptr [r13 + rbx + 1], r14b
	mov ebx, r11d
	and r11b, 7
	shr ebx, 3
	shlx r11d, r10d, r11d
	movzx r14d, byte ptr [r13 + rbx + 1]
	mov r15d, r11d
	not r15b
	and r15b, r14b
	or r14b, r11b
	test al, 2
	movzx r11d, r15b
	movzx r14d, r14b
	cmove r14d, r11d
	lea r11d, [rdi + r9]
	mov byte ptr [r13 + rbx + 1], r14b
	mov ebx, r11d
	and r11b, 7
	shr ebx, 3
	shlx r11d, r10d, r11d
	movzx r14d, byte ptr [r13 + rbx + 1]
	mov r15d, r11d
	not r15b
	and r15b, r14b
	or r14b, r11b
	test al, 2
	movzx r11d, r15b
	movzx r14d, r14b
	cmove r14d, r11d
	lea r11d, [rdx + 2]
	mov byte ptr [r13 + rbx + 1], r14b
	mov ebx, r11d
	and r11b, 7
	shr ebx, 3
	shlx r11d, r10d, r11d
	movzx r14d, byte ptr [r13 + rbx + 1]
	mov r15d, r11d
	not r15b
	and r15b, r14b
	or r14b, r11b
	test al, 4
	movzx r11d, r15b
	movzx r14d, r14b
	cmove r14d, r11d
	lea r11d, [r8 + r9]
	mov byte ptr [r13 + rbx + 1], r14b
	mov ebx, r11d
	and r11b, 7
	shr ebx, 3
	shlx r11d, r10d, r11d
	movzx r14d, byte ptr [r13 + rbx + 1]
	mov r15d, r11d
	not r15b
	and r15b, r14b
	or r14b, r11b
	test al, 4
	movzx r11d, r15b
	movzx r14d, r14b
	cmove r14d, r11d
	shr rax, 3
	inc r9d
	add edx, ecx
	mov byte ptr [r13 + rbx + 1], r14b
	cmp r9d, 6
	jne .L8da0
.L8f01:
	mov rbx, qword ptr [rbp + 24]
	mov rdi, qword ptr [rsp + 8]
	mov rsi, rbx
	call initializeFunctionModules
	cmp dword ptr [rsp + 120], -1
	jne .L9bec
	vpbroadcastd ymm0, dword ptr [rip + qr_code_int_aedad4]
	vpbroadcastd ymm1, dword ptr [rip + int_aedf08]
	mov eax, 4294967295
	lea r15, [rsp + 36]
	movabs r14, 9223372036854775807
	xor r12d, r12d
	mov qword ptr [rsp + 120], rax
	vmovdqa ymmword ptr [rsp + 288], ymm0
	vmovdqa ymmword ptr [rsp + 256], ymm1
	nop dword ptr [rax]
.L8f60:
	mov rdi, rbx
	mov rsi, r13
	mov edx, r12d
	mov qword ptr [rsp + 128], r14
	vzeroupper
	call applyMask
	mov edi, dword ptr [rsp + 28]
	mov esi, r12d
	mov rdx, r13
	mov qword ptr [rsp + 112], r12
	call drawFormatBits
	movzx ebx, byte ptr [r13]
	lea eax, [rbx - 21]
	cmp al, -99
	jae .L9d5c
	vmovdqa ymm14, ymmword ptr [rip + block_ae9080]
	vmovdqa ymm15, ymmword ptr [rsp + 288]
	vmovdqa ymm10, ymmword ptr [rsp + 256]
	lea eax, [rbx + 2*rbx]
	xor ecx, ecx
	xor r12d, r12d
	xor edi, edi
	vpxor xmm1, xmm1, xmm1
	mov r14d, 1
	mov qword ptr [rsp], rbx
	jmp .L8fff
.L8fd1:
	xor esi, esi
	cmp r11d, r8d
	setge sil
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L8fe0:
	movzx ecx, cl
	inc edi
	add rcx, rsi
	lea rcx, [rcx + 4*rcx]
	lea r12, [r12 + 8*rcx]
	mov rcx, qword ptr [rsp + 16]
	add ecx, ebx
	cmp edi, ebx
	je .L9270
.L8fff:
	mov r10d, ebx
	mov r9d, ecx
	xor r11d, r11d
	xor ebx, ebx
	xor r8d, r8d
	vmovdqu xmmword ptr [rsp + 44], xmm1
	vmovdqa xmmword ptr [rsp + 32], xmm1
	mov qword ptr [rsp + 16], rcx
	jmp .L9058
.L9020:
	xor esi, esi
	cmp r8d, r11d
	setge sil
.L9029:
	mov r14d, 1
.L902f:
	movzx ecx, cl
	add rcx, rsi
	lea rcx, [rcx + 4*rcx]
	lea rdx, [rdx + 8*rcx]
.L903d:
	test r12d, r12d
	mov r11d, 1
	mov r12, rdx
	setne bl
.L904c:
	inc r9d
	dec r10d
	je .L9180
.L9058:
	mov ecx, r9d
	mov esi, r9d
	mov rdx, r12
	shr ecx, 3
	and sil, 7
	movzx ecx, byte ptr [r13 + rcx + 1]
	shlx r12d, r14d, esi
	and r12d, ecx
	setne cl
	xor cl, bl
	test cl, 1
	je .L9140
	vmovdqa xmm0, xmmword ptr [rsp + 32]
	test r8d, r8d
	mov r8d, 0
	mov rcx, qword ptr [rsp + 48]
	cmove r8d, dword ptr [rsp]
	mov qword ptr [r15 + 16], rcx
	add r8d, r11d
	vmovdqu xmmword ptr [r15], xmm0
	mov dword ptr [rsp + 32], r8d
	test bl, 1
	jne .L903d
	mov r11d, dword ptr [rsp + 36]
	cmp r11d, eax
	jg .L9c27
	xor esi, esi
	mov ecx, 0
	test r11d, r11d
	jle .L902f
	cmp dword ptr [rsp + 40], r11d
	jne .L902f
	lea ebx, [r11 + 2*r11]
	xor esi, esi
	mov ecx, 0
	cmp dword ptr [rsp + 44], ebx
	jne .L902f
	cmp dword ptr [rsp + 48], r11d
	jne .L902f
	cmp dword ptr [rsp + 52], r11d
	jne .L902f
	mov r14d, dword ptr [rsp + 56]
	lea esi, [4*r11]
	cmp r8d, esi
	setge bl
	cmp r14d, r11d
	setge cl
	and cl, bl
	cmp r14d, esi
	jge .L9020
	xor esi, esi
	jmp .L9029
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L9140:
	lea ecx, [r11 + 1]
	cmp ecx, 5
	je .L9161
	xor esi, esi
	cmp r11d, 5
	mov r12, rdx
	mov r11d, ecx
	setge sil
	add r12, rsi
	jmp .L904c
.L9161:
	mov r12, rdx
	mov r11d, 5
	add r12, 3
	jmp .L904c
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L9180:
	cmp bl, 1
	jne .L91c0
	vmovdqa xmm0, xmmword ptr [rsp + 32]
	mov rbx, qword ptr [rsp]
	mov rcx, qword ptr [rsp + 48]
	test r8d, r8d
	mov r8d, 0
	cmove r8d, ebx
	mov qword ptr [r15 + 16], rcx
	add r8d, r11d
	xor r11d, r11d
	vmovdqu xmmword ptr [r15], xmm0
	mov dword ptr [rsp + 32], r8d
	jmp .L91c4
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L91c0:
	mov rbx, qword ptr [rsp]
.L91c4:
	vmovdqa xmm0, xmmword ptr [rsp + 32]
	mov rcx, qword ptr [rsp + 48]
	test r8d, r8d
	mov r9d, 0
	cmove r9d, ebx
	mov qword ptr [r15 + 16], rcx
	vmovdqu xmmword ptr [r15], xmm0
	mov r8d, dword ptr [rsp + 36]
	cmp r8d, eax
	jg .L9c27
	xor esi, esi
	mov ecx, 0
	test r8d, r8d
	jle .L8fe0
	cmp dword ptr [rsp + 40], r8d
	jne .L8fe0
	lea r10d, [r8 + 2*r8]
	xor esi, esi
	mov ecx, 0
	cmp dword ptr [rsp + 44], r10d
	jne .L8fe0
	cmp dword ptr [rsp + 48], r8d
	jne .L8fe0
	cmp dword ptr [rsp + 52], r8d
	jne .L8fe0
	mov r10d, dword ptr [rsp + 56]
	add r11d, ebx
	lea esi, [4*r8]
	add r11d, r9d
	cmp r11d, esi
	setge r9b
	cmp r10d, r8d
	setge cl
	and cl, r9b
	cmp r10d, esi
	jge .L8fd1
	xor esi, esi
	jmp .L8fe0
	nop dword ptr [rax]
.L9270:
	xor edx, edx
	jmp .L9298
.L9274:
	xor esi, esi
	cmp r10d, edi
	setge sil
	nop dword ptr [rax]
.L9280:
	movzx ecx, cl
	inc edx
	add rcx, rsi
	lea rcx, [rcx + 4*rcx]
	lea r12, [r12 + 8*rcx]
	cmp edx, ebx
	je .L94e0
.L9298:
	mov r9d, ebx
	mov r8d, edx
	xor r10d, r10d
	xor ebx, ebx
	xor edi, edi
	vmovdqu xmmword ptr [rsp + 44], xmm1
	vmovdqa xmmword ptr [rsp + 32], xmm1
	jmp .L92e9
.L92b3:
	xor esi, esi
	cmp edi, r10d
	setge sil
.L92bc:
	mov r14d, 1
.L92c2:
	movzx ecx, cl
	add rcx, rsi
	lea rcx, [rcx + 4*rcx]
	lea r12, [r12 + 8*rcx]
.L92d0:
	test r11d, r11d
	mov r10d, 1
	setne bl
.L92dc:
	add r8d, dword ptr [rsp]
	dec r9d
	je .L93f0
.L92e9:
	mov ecx, r8d
	mov esi, r8d
	shr ecx, 3
	and sil, 7
	movzx ecx, byte ptr [r13 + rcx + 1]
	shlx r11d, r14d, esi
	and r11d, ecx
	setne cl
	xor cl, bl
	test cl, 1
	je .L93c0
	vmovdqa xmm0, xmmword ptr [rsp + 32]
	test edi, edi
	mov edi, 0
	mov rcx, qword ptr [rsp + 48]
	cmove edi, dword ptr [rsp]
	mov qword ptr [r15 + 16], rcx
	add edi, r10d
	vmovdqu xmmword ptr [r15], xmm0
	mov dword ptr [rsp + 32], edi
	test bl, 1
	jne .L92d0
	mov r10d, dword ptr [rsp + 36]
	cmp r10d, eax
	jg .L9c27
	xor esi, esi
	mov ecx, 0
	test r10d, r10d
	jle .L92c2
	cmp dword ptr [rsp + 40], r10d
	jne .L92c2
	lea ebx, [r10 + 2*r10]
	xor esi, esi
	mov ecx, 0
	cmp dword ptr [rsp + 44], ebx
	jne .L92c2
	cmp dword ptr [rsp + 48], r10d
	jne .L92c2
	cmp dword ptr [rsp + 52], r10d
	jne .L92c2
	mov r14d, dword ptr [rsp + 56]
	lea esi, [4*r10]
	cmp edi, esi
	setge bl
	cmp r14d, r10d
	setge cl
	and cl, bl
	cmp r14d, esi
	jge .L92b3
	xor esi, esi
	jmp .L92bc
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L93c0:
	lea ecx, [r10 + 1]
	cmp ecx, 5
	je .L93de
	xor esi, esi
	cmp r10d, 5
	mov r10d, ecx
	setge sil
	add r12, rsi
	jmp .L92dc
.L93de:
	add r12, 3
	mov r10d, 5
	jmp .L92dc
	nop dword ptr [rax]
.L93f0:
	cmp bl, 1
	jne .L9430
	vmovdqa xmm0, xmmword ptr [rsp + 32]
	mov rbx, qword ptr [rsp]
	mov rcx, qword ptr [rsp + 48]
	test edi, edi
	mov edi, 0
	cmove edi, ebx
	mov qword ptr [r15 + 16], rcx
	add edi, r10d
	xor r10d, r10d
	vmovdqu xmmword ptr [r15], xmm0
	mov dword ptr [rsp + 32], edi
	jmp .L9434
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L9430:
	mov rbx, qword ptr [rsp]
.L9434:
	vmovdqa xmm0, xmmword ptr [rsp + 32]
	mov rcx, qword ptr [rsp + 48]
	test edi, edi
	mov r8d, 0
	cmove r8d, ebx
	mov qword ptr [r15 + 16], rcx
	vmovdqu xmmword ptr [r15], xmm0
	mov edi, dword ptr [rsp + 36]
	cmp edi, eax
	jg .L9c27
	xor esi, esi
	mov ecx, 0
	test edi, edi
	jle .L9280
	cmp dword ptr [rsp + 40], edi
	jne .L9280
	lea r9d, [rdi + 2*rdi]
	xor esi, esi
	mov ecx, 0
	cmp dword ptr [rsp + 44], r9d
	jne .L9280
	cmp dword ptr [rsp + 48], edi
	jne .L9280
	cmp dword ptr [rsp + 52], edi
	jne .L9280
	mov r9d, dword ptr [rsp + 56]
	add r10d, ebx
	lea esi, [4*rdi]
	add r10d, r8d
	cmp r10d, esi
	setge r8b
	cmp r9d, edi
	setge cl
	and cl, r8b
	cmp r9d, esi
	jge .L9274
	xor esi, esi
	jmp .L9280
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L94e0:
	cmp bl, 2
	jae .L9a80
.L94e9:
	mov r14d, ebx
	mov eax, ebx
	xor edi, edi
	xor r8d, r8d
	xor r9d, r9d
	mov qword ptr [rsp + 136], r12
	and r14d, -32
	and eax, -8
	mov dword ptr [rsp + 160], eax
	mov dword ptr [rsp + 88], r14d
	jmp .L953d
.L9513:
	mov r12, qword ptr [rsp + 136]
	mov edi, dword ptr [rsp + 80]
	mov r8d, dword ptr [rsp + 144]
	lea r15, [rsp + 36]
	.byte 0x0f,0x1f,0x40,0x00
.L9530:
	inc edi
	add r8d, ebx
	cmp edi, ebx
	je .L9a40
.L953d:
	cmp bl, 8
	jae .L9550
	xor ecx, ecx
	jmp .L99fa
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L9550:
	mov ecx, edi
	xor eax, eax
	mov dword ptr [rsp + 80], edi
	mov dword ptr [rsp + 144], r8d
	imul ecx, ebx
	vmovd xmm0, ecx
	cmp bl, 32
	jb .L98fa
	vmovdqa xmmword ptr [rsp + 208], xmm0
	vpbroadcastd ymm3, xmm0
	vmovdqa ymm0, ymmword ptr [rip + qr_code_block_ae9620]
	vmovd xmm1, r9d
	vpxor xmm2, xmm2, xmm2
	xor edx, edx
	vpxor xmm4, xmm4, xmm4
	vpxor xmm5, xmm5, xmm5
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L95a0:
	vmovd xmm6, edx
	add edx, 32
	vpbroadcastd ymm6, xmm6
	vpaddd ymm6, ymm3, ymm6
	vpaddd ymm8, ymm6, ymmword ptr [rip + block_ae7e60]
	vpaddd ymm7, ymm6, ymmword ptr [rip + qr_code_block_aec060]
	vpaddd ymm9, ymm14, ymm6
	vpaddd ymm6, ymm6, ymm0
	vpsrld ymm12, ymm9, 3
	vpsrld ymm10, ymm6, 3
	vpand ymm9, ymm9, ymm15
	vpand ymm6, ymm15, ymm6
	vmovd r14d, xmm12
	vpextrd r9d, xmm12, 1
	vpextrd r11d, xmm12, 2
	vpextrd ebx, xmm12, 3
	vextracti128 xmm12, ymm12, 1
	vmovd r13d, xmm12
	vpextrd edi, xmm12, 1
	vpextrd r15d, xmm12, 2
	vpextrd r12d, xmm12, 3
	vpsrld ymm13, ymm8, 3
	vpsrld ymm11, ymm7, 3
	vpand ymm8, ymm8, ymm15
	vpand ymm7, ymm15, ymm7
	vpextrd eax, xmm13, 2
	vextracti128 xmm12, ymm13, 1
	vmovd esi, xmm13
	vpextrd r8d, xmm13, 1
	vmovd r10d, xmm11
	vmovd ecx, xmm12
	mov qword ptr [rsp + 16], rax
	vpextrd eax, xmm13, 3
	mov qword ptr [rsp + 8], rax
	mov rax, qword ptr [rbp + 32]
	movzx eax, byte ptr [rax + r14 + 1]
	vpextrd r14d, xmm12, 1
	vmovd xmm13, eax
	mov rax, qword ptr [rbp + 32]
	vpinsrb xmm13, xmm13, byte ptr [rax + r9 + 1], 1
	vpextrd r9d, xmm12, 2
	vpinsrb xmm13, xmm13, byte ptr [rax + r11 + 1], 2
	vpextrd r11d, xmm12, 3
	vpinsrb xmm12, xmm13, byte ptr [rax + rbx + 1], 3
	mov rbx, qword ptr [rbp + 32]
	vextracti128 xmm13, ymm11, 1
	vpinsrb xmm12, xmm12, byte ptr [rax + r13 + 1], 4
	vpextrd r13d, xmm11, 1
	vpinsrb xmm12, xmm12, byte ptr [rax + rdi + 1], 5
	mov rdi, qword ptr [rbp + 32]
	vpextrd eax, xmm11, 2
	vpinsrb xmm12, xmm12, byte ptr [rdi + r15 + 1], 6
	mov r15, qword ptr [rbp + 32]
	vpextrd edi, xmm11, 3
	mov qword ptr [rsp + 96], rdi
	vmovd edi, xmm13
	movzx esi, byte ptr [r15 + rsi + 1]
	vpinsrb xmm11, xmm12, byte ptr [rbx + r12 + 1], 7
	mov rbx, qword ptr [rsp + 16]
	mov r12, qword ptr [rbp + 32]
	mov qword ptr [rsp + 72], rdi
	vpextrd edi, xmm13, 3
	vmovd xmm12, esi
	vpinsrb xmm12, xmm12, byte ptr [r15 + r8 + 1], 1
	vpextrd esi, xmm13, 1
	vpextrd r8d, xmm13, 2
	vpinsrb xmm12, xmm12, byte ptr [r15 + rbx + 1], 2
	mov r15, qword ptr [rsp + 8]
	vmovd ebx, xmm10
	vpinsrb xmm12, xmm12, byte ptr [r12 + r15 + 1], 3
	mov r12, qword ptr [rbp + 32]
	mov r15, qword ptr [rbp + 32]
	vpinsrb xmm12, xmm12, byte ptr [r12 + rcx + 1], 4
	vpextrd ecx, xmm10, 1
	mov qword ptr [rsp + 16], rcx
	vpextrd ecx, xmm10, 2
	vpinsrb xmm12, xmm12, byte ptr [r15 + r14 + 1], 5
	mov r15, qword ptr [rbp + 32]
	vpinsrb xmm12, xmm12, byte ptr [r15 + r9 + 1], 6
	vpextrd r9d, xmm10, 3
	vextracti128 xmm10, ymm10, 1
	vmovd r14d, xmm10
	vpextrd r12d, xmm10, 2
	vpinsrb xmm12, xmm12, byte ptr [r15 + r11 + 1], 7
	mov r15, qword ptr [rbp + 32]
	mov r11, qword ptr [rbp + 32]
	movzx r10d, byte ptr [r15 + r10 + 1]
	vpextrd r15d, xmm10, 1
	vmovd xmm13, r10d
	vpinsrb xmm13, xmm13, byte ptr [r11 + r13 + 1], 1
	vpextrd r13d, xmm10, 3
	vpmovzxbd ymm10, xmm11
	mov r10, qword ptr [rsp + 96]
	vpinsrb xmm13, xmm13, byte ptr [r11 + rax + 1], 2
	vpsrlvd ymm9, ymm10, ymm9
	vpmovzxbd ymm10, xmm12
	mov rax, qword ptr [rbp + 32]
	vpsrlvd ymm8, ymm10, ymm8
	vpinsrb xmm10, xmm13, byte ptr [rax + r10 + 1], 3
	mov r10, qword ptr [rsp + 72]
	vpinsrb xmm10, xmm10, byte ptr [rax + r10 + 1], 4
	vpinsrb xmm10, xmm10, byte ptr [rax + rsi + 1], 5
	mov rsi, qword ptr [rsp + 16]
	vpinsrb xmm10, xmm10, byte ptr [rax + r8 + 1], 6
	vpinsrb xmm10, xmm10, byte ptr [rax + rdi + 1], 7
	movzx eax, byte ptr [rax + rbx + 1]
	mov rdi, qword ptr [rbp + 32]
	vpmovzxbd ymm10, xmm10
	vpsrlvd ymm7, ymm10, ymm7
	vmovd xmm10, eax
	vpinsrb xmm10, xmm10, byte ptr [rdi + rsi + 1], 1
	vpinsrb xmm10, xmm10, byte ptr [rdi + rcx + 1], 2
	vpinsrb xmm10, xmm10, byte ptr [rdi + r9 + 1], 3
	vpinsrb xmm10, xmm10, byte ptr [rdi + r14 + 1], 4
	mov r14d, dword ptr [rsp + 88]
	vpinsrb xmm10, xmm10, byte ptr [rdi + r15 + 1], 5
	vpinsrb xmm10, xmm10, byte ptr [rdi + r12 + 1], 6
	vpinsrb xmm10, xmm10, byte ptr [rdi + r13 + 1], 7
	mov r13, qword ptr [rbp + 32]
	vpmovzxbd ymm10, xmm10
	vpsrlvd ymm6, ymm10, ymm6
	vmovdqa ymm10, ymmword ptr [rsp + 256]
	vpand ymm9, ymm9, ymm10
	vpand ymm8, ymm8, ymm10
	vpand ymm7, ymm10, ymm7
	vpand ymm6, ymm10, ymm6
	vpaddd ymm1, ymm9, ymm1
	vpaddd ymm2, ymm8, ymm2
	vpaddd ymm4, ymm7, ymm4
	vpaddd ymm5, ymm6, ymm5
	cmp r14d, edx
	jne .L95a0
	vpaddd ymm1, ymm2, ymm1
	mov rbx, qword ptr [rsp]
	vpaddd ymm1, ymm4, ymm1
	vpaddd ymm1, ymm5, ymm1
	vextracti128 xmm2, ymm1, 1
	vpaddd xmm1, xmm1, xmm2
	vpshufd xmm2, xmm1, 238
	vpaddd xmm1, xmm1, xmm2
	vpshufd xmm2, xmm1, 85
	vpaddd xmm1, xmm1, xmm2
	vmovd r9d, xmm1
	cmp r14d, ebx
	je .L9513
	vmovdqa xmm0, xmmword ptr [rsp + 208]
	mov r12, qword ptr [rsp + 136]
	mov edi, dword ptr [rsp + 80]
	mov r8d, dword ptr [rsp + 144]
	mov eax, r14d
	mov ecx, r14d
	lea r15, [rsp + 36]
	test bl, 24
	je .L99fa
.L98fa:
	vmovd xmm1, r9d
	vpbroadcastd ymm0, xmm0
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L9910:
	vmovd xmm2, eax
	add eax, 8
	vpbroadcastd ymm2, xmm2
	vpaddd ymm2, ymm0, ymm2
	vpaddd ymm2, ymm14, ymm2
	vpsrld ymm3, ymm2, 3
	vpand ymm2, ymm15, ymm2
	vmovd ecx, xmm3
	vpextrd edx, xmm3, 1
	vpextrd esi, xmm3, 2
	vpextrd edi, xmm3, 3
	vextracti128 xmm3, ymm3, 1
	vmovd r8d, xmm3
	vpextrd r9d, xmm3, 1
	vpextrd r10d, xmm3, 2
	vpextrd r11d, xmm3, 3
	movzx ecx, byte ptr [r13 + rcx + 1]
	vmovd xmm3, ecx
	vpinsrb xmm3, xmm3, byte ptr [r13 + rdx + 1], 1
	mov edx, dword ptr [rsp + 160]
	vpinsrb xmm3, xmm3, byte ptr [r13 + rsi + 1], 2
	vpinsrb xmm3, xmm3, byte ptr [r13 + rdi + 1], 3
	vpinsrb xmm3, xmm3, byte ptr [r13 + r8 + 1], 4
	vpinsrb xmm3, xmm3, byte ptr [r13 + r9 + 1], 5
	vpinsrb xmm3, xmm3, byte ptr [r13 + r10 + 1], 6
	vpinsrb xmm3, xmm3, byte ptr [r13 + r11 + 1], 7
	vpmovzxbd ymm3, xmm3
	vpsrlvd ymm2, ymm3, ymm2
	vpand ymm2, ymm10, ymm2
	vpaddd ymm1, ymm2, ymm1
	cmp edx, eax
	jne .L9910
	vextracti128 xmm0, ymm1, 1
	mov edi, dword ptr [rsp + 80]
	mov r8d, dword ptr [rsp + 144]
	mov ecx, edx
	vpaddd xmm0, xmm1, xmm0
	vpshufd xmm1, xmm0, 238
	vpaddd xmm0, xmm0, xmm1
	vpshufd xmm1, xmm0, 85
	vpaddd xmm0, xmm0, xmm1
	vmovd r9d, xmm0
	cmp edx, ebx
	je .L9530
.L99fa:
	mov eax, ebx
	sub eax, ecx
	add ecx, r8d
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L9a10:
	mov edx, ecx
	mov esi, ecx
	shr edx, 3
	and esi, 7
	movzx edx, byte ptr [r13 + rdx + 1]
	bt edx, esi
	adc r9d, 0
	inc ecx
	dec eax
	jne .L9a10
	jmp .L9530
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L9a40:
	imul ebx, ebx
	movsxd rax, r9d
	shl rax, 2
	lea rax, [rax + 4*rax]
	mov ecx, ebx
	mov rdx, rax
	add ecx, ecx
	lea rcx, [rcx + 4*rcx]
	sub rdx, rcx
	sub rcx, rax
	cmovl rcx, rdx
	lea rax, [rbx + rcx - 1]
	mov rcx, rax
	shr rcx, 32
	je .L9b80
	xor edx, edx
	div rbx
	jmp .L9b84
	nop
.L9a80:
	lea eax, [rbx - 1]
	xor edi, edi
	mov r8d, 1
	mov r9d, ebx
	mov ecx, eax
	sar ecx, 31
	andn edx, ecx, eax
	jmp .L9ab2
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L9aa0:
	mov rbx, qword ptr [rsp]
.L9aa4:
	add r9d, ebx
	add r8d, ebx
	cmp edi, edx
	je .L94e9
.L9ab2:
	inc edi
	cmp bl, 1
	jbe .L9aa4
	mov r10d, r8d
	mov r11d, eax
	mov ebx, r9d
	jmp .L9ae5
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L9ad0:
	lea r15, [rsp + 36]
	mov r14d, 1
	inc ebx
	inc r10d
	dec r11d
	je .L9aa0
.L9ae5:
	lea ecx, [r10 - 1]
	mov r15d, r10d
	mov esi, ecx
	and cl, 7
	shr esi, 3
	shlx ecx, r14d, ecx
	mov r14d, r10d
	movzx esi, byte ptr [r13 + rsi + 1]
	and ecx, esi
	setne sil
	shr r14d, 3
	and r15d, 7
	movzx r14d, byte ptr [r13 + r14 + 1]
	bt r14d, r15d
	setb r14b
	xor r14b, sil
	jne .L9ad0
	test ecx, ecx
	mov r14d, ebx
	mov r15d, ebx
	setne sil
	shr r14d, 3
	and r15d, 7
	movzx r14d, byte ptr [r13 + r14 + 1]
	bt r14d, r15d
	setb r14b
	xor r14b, sil
	jne .L9ad0
	lea esi, [rbx + 1]
	test ecx, ecx
	mov r14d, esi
	setne cl
	and esi, 7
	shr r14d, 3
	movzx r14d, byte ptr [r13 + r14 + 1]
	bt r14d, esi
	setb sil
	xor sil, cl
	lea rcx, [r12 + 3]
	test sil, sil
	cmove r12, rcx
	jmp .L9ad0
	.byte 0x66,0x90
.L9b80:
	xor edx, edx
	div ebx
.L9b84:
	mov rdx, qword ptr [rsp + 120]
	mov rdi, qword ptr [rbp + 24]
	lea rcx, [rax - 1]
	cmp rcx, 10
	jae .L9dc5
	mov r14, qword ptr [rsp + 128]
	lea eax, [rax + 4*rax]
	lea eax, [rax + rax - 10]
	add rax, r12
	cmp rax, 2568889
	jae .L9da0
	mov r12, qword ptr [rsp + 112]
	cmp rax, r14
	mov rsi, r13
	mov rbx, rdi
	cmovb r14, rax
	cmovb edx, r12d
	mov qword ptr [rsp + 120], rdx
	mov edx, r12d
	vzeroupper
	call applyMask
	inc r12d
	cmp r12d, 8
	jne .L8f60
.L9bec:
	mov rbx, qword ptr [rsp + 120]
	cmp ebx, 8
	jae .L9f1c
	mov rdi, qword ptr [rbp + 24]
	mov rsi, r13
	mov edx, ebx
	call applyMask
	mov edi, dword ptr [rsp + 28]
	mov esi, ebx
	mov rdx, r13
	call drawFormatBits
	mov al, 1
.L9c18:
	lea rsp, [rbp - 40]
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L9c27:
	lea rdi, [rip + aFinderpenaltyc]
	lea rsi, [rip + aVendorQrcodege]
	lea rcx, [rip + aNQrsize3]
	mov edx, 720
	vzeroupper
	.byte 0x67,0xe8,0xa6,0x98,0x06,0x00
	ud2
.L9c4c:
	lea rdi, [rip + aGetmodulebound]
	lea rsi, [rip + aVendorQrcodege]
	lea rcx, [rip + a21QrsizeQrsize]
	mov edx, 774
	.byte 0x67,0xe8,0x84,0x98,0x06,0x00
	ud2
.L9c6e:
	lea rdi, [rip + aSetmodulebound]
	lea rsi, [rip + aVendorQrcodege]
	lea rcx, [rip + a21QrsizeQrsize]
	mov edx, 783
	.byte 0x67,0xe8,0x62,0x98,0x06,0x00
	ud2
.L9c90:
	lea rdi, [rip + aNumcharcountbi]
	lea rsi, [rip + aVendorQrcodege]
	lea rcx, [rip + aQrcodegenVersi]
	mov edx, 1014
	.byte 0x67,0xe8,0x40,0x98,0x06,0x00
	ud2
.L9cb2:
	lea rdi, [rip + aGettotalbits]
	lea rsi, [rip + aVendorQrcodege]
	lea rcx, [rip + a0NumcharsNumch]
	mov edx, 996
	.byte 0x67,0xe8,0x1e,0x98,0x06,0x00
	ud2
.L9cd4:
	lea rdi, [rip + aGettotalbits]
	lea rsi, [rip + aVendorQrcodege]
	lea rcx, [rip + a0BitlengthBitl]
	mov edx, 997
	.byte 0x67,0xe8,0xfc,0x97,0x06,0x00
	ud2
.L9cf6:
	lea rdi, [rip + aGettotalbits]
	lea rsi, [rip + aVendorQrcodege]
	lea rcx, [rip + a0CcbitsCcbits1]
	mov edx, 999
	.byte 0x67,0xe8,0xda,0x97,0x06,0x00
	ud2
.L9d18:
	lea rdi, [rip + aNumcharcountbi]
	lea rsi, [rip + aVendorQrcodege]
	lea rcx, [rip + aFalse]
	mov edx, 1022
	.byte 0x67,0xe8,0xb8,0x97,0x06,0x00
	ud2
.L9d3a:
	lea rdi, [rip + aAppendbitstobu]
	lea rsi, [rip + aVendorQrcodege]
	lea rcx, [rip + a0NumbitsNumbit]
	mov edx, 189
	.byte 0x67,0xe8,0x96,0x97,0x06,0x00
	ud2
.L9d5c:
	lea rdi, [rip + aQrcodegenGetsi]
	lea rsi, [rip + aVendorQrcodege]
	lea rcx, [rip + aQrcodegenVersi_0]
	mov edx, 758
	.byte 0x67,0xe8,0x74,0x97,0x06,0x00
	ud2
.L9d7e:
	lea rdi, [rip + aQrcodegenEncod]
	lea rsi, [rip + aVendorQrcodege]
	lea rcx, [rip + aQrcodegenVersi_1]
	mov edx, 210
	.byte 0x67,0xe8,0x52,0x97,0x06,0x00
	ud2
.L9da0:
	lea rdi, [rip + aGetpenaltyscor]
	lea rsi, [rip + aVendorQrcodege]
	lea rcx, [rip + a0ResultResult2]
	mov edx, 711
	vzeroupper
	.byte 0x67,0xe8,0x2d,0x97,0x06,0x00
	ud2
.L9dc5:
	lea rdi, [rip + aGetpenaltyscor]
	lea rsi, [rip + aVendorQrcodege]
	lea rcx, [rip + a0KK9]
	mov edx, 709
	vzeroupper
	.byte 0x67,0xe8,0x08,0x97,0x06,0x00
	ud2
.L9dea:
	lea rdi, [rip + aQrcodegenEncod]
	lea rsi, [rip + aVendorQrcodege]
	lea rcx, [rip + aSegsNullLen0]
	mov edx, 209
	.byte 0x67,0xe8,0xe6,0x96,0x06,0x00
	ud2
.L9e0c:
	lea rdi, [rip + aQrcodegenEncod]
	lea rsi, [rip + aVendorQrcodege]
	lea rcx, [rip + a0IntEclIntEcl3]
	mov edx, 211
	.byte 0x67,0xe8,0xc4,0x96,0x06,0x00
	ud2
.L9e2e:
	lea rdi, [rip + aGetnumrawdatam]
	lea rsi, [rip + aVendorQrcodege]
	lea rcx, [rip + a208ResultResul]
	mov edx, 351
	.byte 0x67,0xe8,0xa2,0x96,0x06,0x00
	ud2
.L9e50:
	lea rdi, [rip + aQrcodegenEncod]
	lea rsi, [rip + aVendorQrcodege]
	lea rcx, [rip + aBitlenDataused]
	mov edx, 245
	.byte 0x67,0xe8,0x80,0x96,0x06,0x00
	ud2
.L9e72:
	lea rdi, [rip + aQrcodegenEncod]
	lea rsi, [rip + aVendorQrcodege]
	lea rcx, [rip + aBitlenDatacapa]
	mov edx, 249
	.byte 0x67,0xe8,0x5e,0x96,0x06,0x00
	ud2
.L9e94:
	lea rdi, [rip + aQrcodegenEncod]
	lea rsi, [rip + aVendorQrcodege]
	lea rcx, [rip + aBitlen80]
	mov edx, 255
	.byte 0x67,0xe8,0x3c,0x96,0x06,0x00
	ud2
.L9eb6:
	lea rdi, [rip + aAddeccandinter]
	lea rsi, [rip + aVendorQrcodege]
	lea rcx, [rip + a0IntEclIntEcl4]
	mov edx, 299
	.byte 0x67,0xe8,0x1a,0x96,0x06,0x00
	ud2
.L9ed8:
	lea rdi, [rip + aReedsolomoncom]
	lea rsi, [rip + aVendorQrcodege]
	lea rcx, [rip + a1DegreeDegreeQ]
	mov edx, 362
	.byte 0x67,0xe8,0xf8,0x95,0x06,0x00
	ud2
.L9efa:
	lea rdi, [rip + aDrawcodewords]
	lea rsi, [rip + aVendorQrcodege]
	lea rcx, [rip + aIDatalen8]
	mov edx, 601
	.byte 0x67,0xe8,0xd6,0x95,0x06,0x00
	ud2
.L9f1c:
	lea rdi, [rip + aQrcodegenEncod]
	lea rsi, [rip + aVendorQrcodege]
	lea rcx, [rip + a0IntMaskIntMas]
	mov edx, 283
	.byte 0x67,0xe8,0xb4,0x95,0x06,0x00
	ud2
.L9f3e:
	lea rdi, [rip + aDrawlightfunct]
	lea rsi, [rip + aVendorQrcodege]
	lea rcx, [rip + aBits180]
	mov edx, 501
	.byte 0x67,0xe8,0x92,0x95,0x06,0x00
	ud2
	.size qrcodegen_encodeSegmentsAdvanced, . - qrcodegen_encodeSegmentsAdvanced
.endif

// Packs a string of digits into a numeric QR data segment.
.ifndef FROM_C_qrcodegen_makeNumeric
	.section .text.qrcodegen_makeNumeric,"ax",@progbits
	.globl qrcodegen_makeNumeric
	.type qrcodegen_makeNumeric,@function
qrcodegen_makeNumeric:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	test rsi, rsi
	je .La2c4
	mov r13, rdi
	mov rdi, rsi
	mov r14, rdx
	mov r15, rsi
	call qword ptr [rip + strlen_ptr]
	mov dword ptr [r13], 1
	cmp rax, 32767
	ja .La2a2
	cmp rax, 9831
	jae .La2a2
	lea ecx, [rax + 4*rax]
	mov r12d, 2863311531
	mov dword ptr [r13 + 4], eax
	lea ecx, [rcx + rcx + 2]
	imul r12, rcx
	shr r12, 33
	test rax, rax
	je .L9fdd
	lea edx, [r12 + 7]
	mov rdi, r14
	xor esi, esi
	shr edx, 3
	call qword ptr [rip + memset_ptr]
.L9fdd:
	movzx ebx, byte ptr [r15]
	test bl, bl
	je .La204
	mov qword ptr [rbp - 56], r12
	mov qword ptr [rbp - 48], r13
	inc r15
	xor r12d, r12d
	mov r8d, 261
	mov r9d, 260
	mov r10d, 259
	mov r11d, 258
	mov r13d, 257
	xor ecx, ecx
	xor eax, eax
	jmp .La02f
	.byte 0x0f,0x1f,0x44,0x00,0x00
.La020:
	movzx ebx, byte ptr [r15]
	inc r15
	test bl, bl
	je .La1a8
.La02f:
	add bl, -48
	cmp bl, 10
	jae .La250
	lea ecx, [rcx + 4*rcx]
	movzx ebx, bl
	inc r12d
	lea ecx, [rbx + 2*rcx]
	cmp r12d, 3
	jne .La020
	cmp ecx, 1023
	ja .La279
	mov r12d, eax
	mov esi, ecx
	mov edi, eax
	mov edx, 264
	and ebx, 1
	not r12b
	sar edi, 3
	shr esi, 9
	bextr edx, ecx, edx
	and r12b, 7
	movsxd rdi, edi
	shlx esi, esi, r12d
	or byte ptr [r14 + rdi], sil
	lea esi, [rax + 1]
	mov edi, esi
	sar esi, 3
	not dil
	movsxd rsi, esi
	and dil, 7
	shlx edx, edx, edi
	mov edi, 263
	or byte ptr [r14 + rsi], dl
	lea edx, [rax + 2]
	bextr edi, ecx, edi
	mov esi, edx
	sar edx, 3
	not sil
	movsxd rdx, edx
	and sil, 7
	shlx esi, edi, esi
	mov edi, 262
	or byte ptr [r14 + rdx], sil
	lea edx, [rax + 3]
	bextr edi, ecx, edi
	mov esi, edx
	sar edx, 3
	not sil
	movsxd rdx, edx
	and sil, 7
	shlx esi, edi, esi
	bextr edi, ecx, r8d
	or byte ptr [r14 + rdx], sil
	lea edx, [rax + 4]
	mov esi, edx
	sar edx, 3
	not sil
	movsxd rdx, edx
	and sil, 7
	shlx esi, edi, esi
	bextr edi, ecx, r9d
	or byte ptr [r14 + rdx], sil
	lea edx, [rax + 5]
	mov esi, edx
	sar edx, 3
	not sil
	movsxd rdx, edx
	and sil, 7
	shlx esi, edi, esi
	bextr edi, ecx, r10d
	or byte ptr [r14 + rdx], sil
	lea edx, [rax + 6]
	mov esi, edx
	sar edx, 3
	not sil
	movsxd rdx, edx
	and sil, 7
	shlx esi, edi, esi
	bextr edi, ecx, r11d
	bextr ecx, ecx, r13d
	or byte ptr [r14 + rdx], sil
	lea edx, [rax + 7]
	shlx ecx, ecx, r12d
	xor r12d, r12d
	mov esi, edx
	sar edx, 3
	not sil
	movsxd rdx, edx
	and sil, 7
	shlx esi, edi, esi
	or byte ptr [r14 + rdx], sil
	lea edx, [rax + 8]
	sar edx, 3
	movsxd rdx, edx
	or byte ptr [r14 + rdx], cl
	lea ecx, [rax + 9]
	add eax, 10
	mov edx, ecx
	sar ecx, 3
	not dl
	movsxd rcx, ecx
	and dl, 7
	shlx edx, ebx, edx
	or byte ptr [r14 + rcx], dl
	xor ecx, ecx
	jmp .La020
.La1a8:
	mov r13, qword ptr [rbp - 48]
	mov dword ptr [r13 + 16], eax
	test r12d, r12d
	jle .La225
	lea edx, [r12 + 2*r12]
	mov esi, ecx
	lea edi, [rdx + 1]
	shrx rsi, rsi, rdi
	test rsi, rsi
	jne .La280
	mov r12, qword ptr [rbp - 56]
.La1d0:
	mov edi, eax
	mov r8d, eax
	shrx esi, ecx, edx
	inc eax
	not dil
	and esi, 1
	sar r8d, 3
	and dil, 7
	shlx esi, esi, edi
	movsxd rdi, r8d
	or byte ptr [r14 + rdi], sil
	lea esi, [rdx - 1]
	inc edx
	cmp edx, 1
	mov edx, esi
	ja .La1d0
	jmp .La206
.La204:
	xor eax, eax
.La206:
	mov dword ptr [r13 + 16], eax
	cmp eax, r12d
	jne .La22e
.La20f:
	mov qword ptr [r13 + 8], r14
	mov rax, r13
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.La225:
	mov r12, qword ptr [rbp - 56]
	cmp eax, r12d
	je .La20f
.La22e:
	lea rdi, [rip + aQrcodegenMaken]
	lea rsi, [rip + aVendorQrcodege]
	lea rcx, [rip + aResultBitlengt]
	mov edx, 920
	.byte 0x67,0xe8,0xa2,0x92,0x06,0x00
	ud2
.La250:
	mov rcx, qword ptr [rbp - 48]
	lea rdi, [rip + aQrcodegenMaken]
	lea rsi, [rip + aVendorQrcodege]
	mov edx, 909
	mov dword ptr [rcx + 16], eax
	lea rcx, [rip + a0CC9]
	.byte 0x67,0xe8,0x79,0x92,0x06,0x00
	ud2
.La279:
	mov rcx, qword ptr [rbp - 48]
	mov dword ptr [rcx + 16], eax
.La280:
	lea rdi, [rip + aAppendbitstobu]
	lea rsi, [rip + aVendorQrcodege]
	lea rcx, [rip + a0NumbitsNumbit]
	mov edx, 189
	.byte 0x67,0xe8,0x50,0x92,0x06,0x00
	ud2
.La2a2:
	lea rdi, [rip + aQrcodegenMaken]
	lea rsi, [rip + aVendorQrcodege]
	lea rcx, [rip + aBitlenLengthOv]
	mov edx, 899
	.byte 0x67,0xe8,0x2e,0x92,0x06,0x00
	ud2
.La2c4:
	lea rdi, [rip + aQrcodegenMaken]
	lea rsi, [rip + aVendorQrcodege]
	lea rcx, [rip + aDigitsNull]
	mov edx, 894
	.byte 0x67,0xe8,0x0c,0x92,0x06,0x00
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
	.size qrcodegen_makeNumeric, . - qrcodegen_makeNumeric
.endif

// Packs text into an alphanumeric QR data segment.
.ifndef FROM_C_qrcodegen_makeAlphanumeric
	.section .text.qrcodegen_makeAlphanumeric,"ax",@progbits
	.globl qrcodegen_makeAlphanumeric
	.type qrcodegen_makeAlphanumeric,@function
qrcodegen_makeAlphanumeric:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov qword ptr [rbp - 56], rdx
	test rsi, rsi
	je .La704
	mov rbx, rdi
	mov rdi, rsi
	mov r15, rsi
	call qword ptr [rip + strlen_ptr]
	mov dword ptr [rbx], 2
	cmp rax, 32767
	ja .La6e2
	cmp rax, 5958
	jae .La6e2
	lea rcx, [rax + 4*rax]
	mov dword ptr [rbx + 4], eax
	lea r12, [rax + 2*rcx + 1]
	shr r12
	je .La361
	mov rdi, qword ptr [rbp - 56]
	lea rdx, [r12 + 7]
	xor esi, esi
	shr rdx, 3
	call qword ptr [rip + memset_ptr]
.La361:
	movzx ecx, byte ptr [r15]
	test cl, cl
	je .La585
	mov qword ptr [rbp - 48], rbx
	inc r15
	xor eax, eax
	lea r14, [rip + a0123456789abcd_0]
	xor ebx, ebx
	xor r13d, r13d
	mov qword ptr [rbp - 64], r12
	jmp .La39f
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.La390:
	movzx ecx, byte ptr [r15]
	inc r15
	test cl, cl
	je .La56a
.La39f:
	movsx esi, cl
	mov edx, 46
	mov rdi, r14
	mov r12d, eax
	call qword ptr [rip + memchr_ptr]
	test rax, rax
	je .La68e
	lea ecx, [rbx + 8*rbx]
	sub eax, r14d
	mov ebx, eax
	lea ecx, [rcx + 4*rcx]
	mov eax, 1
	add ebx, ecx
	cmp r12d, 1
	jne .La390
	cmp ebx, 2047
	ja .La6b8
	mov eax, r13d
	mov rdi, qword ptr [rbp - 56]
	mov ecx, ebx
	mov edx, r13d
	not al
	sar edx, 3
	shr ecx, 10
	and al, 7
	movsxd rdx, edx
	shlx ecx, ecx, eax
	or byte ptr [rdi + rdx], cl
	lea ecx, [r13 + 1]
	mov edx, 265
	mov esi, ecx
	sar ecx, 3
	bextr edx, ebx, edx
	not sil
	movsxd rcx, ecx
	and sil, 7
	shlx edx, edx, esi
	or byte ptr [rdi + rcx], dl
	lea ecx, [r13 + 2]
	mov edx, 264
	mov esi, ecx
	sar ecx, 3
	bextr edx, ebx, edx
	not sil
	movsxd rcx, ecx
	and sil, 7
	shlx edx, edx, esi
	or byte ptr [rdi + rcx], dl
	lea ecx, [r13 + 3]
	mov edx, 263
	mov esi, ecx
	sar ecx, 3
	bextr edx, ebx, edx
	not sil
	movsxd rcx, ecx
	and sil, 7
	shlx edx, edx, esi
	or byte ptr [rdi + rcx], dl
	lea ecx, [r13 + 4]
	mov edx, 262
	mov esi, ecx
	sar ecx, 3
	bextr edx, ebx, edx
	not sil
	movsxd rcx, ecx
	and sil, 7
	shlx edx, edx, esi
	or byte ptr [rdi + rcx], dl
	lea ecx, [r13 + 5]
	mov edx, 261
	mov esi, ecx
	sar ecx, 3
	bextr edx, ebx, edx
	not sil
	movsxd rcx, ecx
	and sil, 7
	shlx edx, edx, esi
	or byte ptr [rdi + rcx], dl
	lea ecx, [r13 + 6]
	mov edx, 260
	mov esi, ecx
	sar ecx, 3
	bextr edx, ebx, edx
	not sil
	movsxd rcx, ecx
	and sil, 7
	shlx edx, edx, esi
	or byte ptr [rdi + rcx], dl
	lea ecx, [r13 + 7]
	mov edx, 259
	mov esi, ecx
	sar ecx, 3
	bextr edx, ebx, edx
	not sil
	movsxd rcx, ecx
	and sil, 7
	shlx edx, edx, esi
	or byte ptr [rdi + rcx], dl
	lea ecx, [r13 + 8]
	mov edx, 258
	sar ecx, 3
	bextr edx, ebx, edx
	shlx eax, edx, eax
	movsxd rcx, ecx
	or byte ptr [rdi + rcx], al
	lea eax, [r13 + 9]
	mov ecx, 257
	mov edx, eax
	sar eax, 3
	bextr ecx, ebx, ecx
	and ebx, 1
	not dl
	cdqe
	and dl, 7
	shlx ecx, ecx, edx
	or byte ptr [rdi + rax], cl
	lea eax, [r13 + 10]
	add r13d, 11
	mov ecx, eax
	sar eax, 3
	not cl
	cdqe
	and cl, 7
	shlx ecx, ebx, ecx
	xor ebx, ebx
	or byte ptr [rdi + rax], cl
	xor eax, eax
	jmp .La390
.La56a:
	mov rax, qword ptr [rbp - 48]
	mov dword ptr [rax + 16], r13d
	cmp r12d, 1
	jne .La58d
	mov rbx, qword ptr [rbp - 48]
	mov r12, qword ptr [rbp - 64]
	jmp .La66b
.La585:
	xor r13d, r13d
	jmp .La667
.La58d:
	mov r12, qword ptr [rbp - 64]
	cmp ebx, 63
	ja .La6c0
	mov ecx, r13d
	mov eax, ebx
	mov rsi, qword ptr [rbp - 56]
	not cl
	shr eax, 5
	and cl, 7
	shlx eax, eax, ecx
	mov ecx, r13d
	sar ecx, 3
	movsxd rcx, ecx
	or byte ptr [rsi + rcx], al
	lea eax, [r13 + 1]
	mov ecx, 260
	mov edx, eax
	sar eax, 3
	bextr ecx, ebx, ecx
	not dl
	cdqe
	and dl, 7
	shlx ecx, ecx, edx
	or byte ptr [rsi + rax], cl
	lea eax, [r13 + 2]
	mov ecx, 259
	mov edx, eax
	sar eax, 3
	bextr ecx, ebx, ecx
	not dl
	cdqe
	and dl, 7
	shlx ecx, ecx, edx
	or byte ptr [rsi + rax], cl
	lea eax, [r13 + 3]
	mov ecx, 258
	mov edx, eax
	sar eax, 3
	bextr ecx, ebx, ecx
	not dl
	cdqe
	and dl, 7
	shlx ecx, ecx, edx
	or byte ptr [rsi + rax], cl
	lea eax, [r13 + 4]
	mov ecx, 257
	mov edx, eax
	sar eax, 3
	bextr ecx, ebx, ecx
	and ebx, 1
	not dl
	cdqe
	and dl, 7
	shlx ecx, ecx, edx
	or byte ptr [rsi + rax], cl
	lea eax, [r13 + 5]
	add r13d, 6
	mov ecx, eax
	sar eax, 3
	not cl
	cdqe
	and cl, 7
	shlx ecx, ebx, ecx
	mov rbx, qword ptr [rbp - 48]
	or byte ptr [rsi + rax], cl
.La667:
	mov dword ptr [rbx + 16], r13d
.La66b:
	cmp r13d, r12d
	jne .La726
	mov rax, qword ptr [rbp - 56]
	mov qword ptr [rbx + 8], rax
	mov rax, rbx
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.La68e:
	mov rax, qword ptr [rbp - 48]
	lea rdi, [rip + aQrcodegenMakea]
	lea rsi, [rip + aVendorQrcodege]
	lea rcx, [rip + aTempNull]
	mov edx, 943
	mov dword ptr [rax + 16], r13d
	.byte 0x67,0xe8,0x3a,0x8e,0x06,0x00
	ud2
.La6b8:
	mov rax, qword ptr [rbp - 48]
	mov dword ptr [rax + 16], r13d
.La6c0:
	lea rdi, [rip + aAppendbitstobu]
	lea rsi, [rip + aVendorQrcodege]
	lea rcx, [rip + a0NumbitsNumbit]
	mov edx, 189
	.byte 0x67,0xe8,0x10,0x8e,0x06,0x00
	ud2
.La6e2:
	lea rdi, [rip + aQrcodegenMakea]
	lea rsi, [rip + aVendorQrcodege]
	lea rcx, [rip + aBitlenLengthOv]
	mov edx, 933
	.byte 0x67,0xe8,0xee,0x8d,0x06,0x00
	ud2
.La704:
	lea rdi, [rip + aQrcodegenMakea]
	lea rsi, [rip + aVendorQrcodege]
	lea rcx, [rip + aTextNull]
	mov edx, 928
	.byte 0x67,0xe8,0xcc,0x8d,0x06,0x00
	ud2
.La726:
	lea rdi, [rip + aQrcodegenMakea]
	lea rsi, [rip + aVendorQrcodege]
	lea rcx, [rip + aResultBitlengt]
	mov edx, 954
	.byte 0x67,0xe8,0xaa,0x8d,0x06,0x00
	ud2
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size qrcodegen_makeAlphanumeric, . - qrcodegen_makeAlphanumeric
.endif

// Returns how many data codewords a QR version and error level can hold.
.ifndef FROM_C_getNumDataCodewords
	.section .text.getNumDataCodewords,"ax",@progbits
	.globl getNumDataCodewords
	.type getNumDataCodewords,@function
getNumDataCodewords:
	push rbp
	mov rbp, rsp
	test esi, esi
	js .La7eb
	cmp edi, 41
	jae .La80d
	mov eax, edi
	shl eax, 4
	sub eax, -128
	imul eax, edi
	cmp edi, 2
	jb .La7a8
	lea ecx, [rdi + 8*rdi]
	mov edx, edi
	lea ecx, [rdi + 4*rcx]
	shr ecx, 8
	sub dl, cl
	shr dl
	add dl, cl
	shr dl, 2
	add dl, 2
	movzx ecx, dl
	imul edx, ecx, -25
	add edx, 10
	imul edx, ecx
	cmp edi, 7
	lea ecx, [rax + rdx + 83]
	lea eax, [rax + rdx + 119]
	cmovae eax, ecx
	jmp .La7ab
.La7a8:
	add eax, 64
.La7ab:
	lea ecx, [rax - 208]
	cmp ecx, 29441
	jae .La82f
	mov ecx, esi
	mov esi, edi
	lea rdi, [rip + qr_code_data_b00840]
	shr eax, 3
	lea rdx, [rcx + 4*rcx]
	lea rcx, [rcx + 8*rdx]
	lea rdx, [rip + qr_code_data_b008f0]
	add rdx, rcx
	add rdi, rcx
	movsx edx, byte ptr [rsi + rdx]
	movsx ecx, byte ptr [rsi + rdi]
	imul ecx, edx
	sub eax, ecx
	pop rbp
	ret
.La7eb:
	lea rdi, [rip + aGetnumdatacode]
	lea rsi, [rip + aVendorQrcodege]
	lea rcx, [rip + a0EE4]
	mov edx, 332
	.byte 0x67,0xe8,0xe5,0x8c,0x06,0x00
	ud2
.La80d:
	lea rdi, [rip + aGetnumrawdatam]
	lea rsi, [rip + aVendorQrcodege]
	lea rcx, [rip + aQrcodegenVersi_2]
	mov edx, 343
	.byte 0x67,0xe8,0xc3,0x8c,0x06,0x00
	ud2
.La82f:
	lea rdi, [rip + aGetnumrawdatam]
	lea rsi, [rip + aVendorQrcodege]
	lea rcx, [rip + a208ResultResul]
	mov edx, 351
	.byte 0x67,0xe8,0xa1,0x8c,0x06,0x00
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
	int3
	.size getNumDataCodewords, . - getNumDataCodewords
.endif

// Clears a QR grid and marks the function pattern areas of a version.
.ifndef FROM_C_initializeFunctionModules
	.section .text.initializeFunctionModules,"ax",@progbits
	.globl initializeFunctionModules
	.type initializeFunctionModules,@function
initializeFunctionModules:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 72
	mov r12d, edi
	mov rbx, rsi
	mov rdi, rsi
	xor esi, esi
	xor r15d, r15d
	lea r14d, [4*r12 + 17]
	mov edx, r14d
	imul edx, edx
	add edx, 7
	shr edx, 3
	inc edx
	call qword ptr [rip + memset_ptr]
	lea eax, [r14 - 21]
	mov byte ptr [rbx], r14b
	cmp al, -100
	ja .Lb4be
	lea eax, [4*r12]
	movzx ecx, r14b
	mov edx, 1
	mov qword ptr [rbp - 48], rax
	mov eax, 6
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.La8d0:
	cmp ecx, r15d
	je .Lb4be
	cmp ecx, 6
	jbe .Lb4be
	mov edi, eax
	mov esi, eax
	inc r15d
	add eax, ecx
	and dil, 7
	shr esi, 3
	shlx edi, edx, edi
	or byte ptr [rbx + rsi + 1], dil
	cmp r14d, r15d
	jne .La8d0
	lea r10d, [rcx + rcx]
	xor edx, edx
	mov esi, 1
	lea eax, [r10 + 2*r10]
.La910:
	cmp ecx, edx
	je .Lb4be
	lea edi, [rax + rdx]
	inc edx
	mov r8d, edi
	and dil, 7
	shr r8d, 3
	shlx edi, esi, edi
	or byte ptr [rbx + r8 + 1], dil
	cmp r14d, edx
	jne .La910
	xor eax, eax
	mov edx, 1
	xor edi, edi
	mov qword ptr [rbp - 80], r12
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.La950:
	cmp ecx, edi
	je .Lb4be
	mov esi, eax
	mov r8d, eax
	inc edi
	and sil, 7
	shr r8d, 3
	shlx esi, edx, esi
	or byte ptr [rbx + r8 + 1], sil
	lea r8d, [rax + 1]
	mov r9d, r8d
	and r8b, 7
	shr r9d, 3
	shlx r8d, edx, r8d
	or byte ptr [rbx + r9 + 1], r8b
	lea r8d, [rax + 2]
	mov r9d, r8d
	and r8b, 7
	shr r9d, 3
	shlx r8d, edx, r8d
	or byte ptr [rbx + r9 + 1], r8b
	lea r8d, [rax + 3]
	mov r9d, r8d
	and r8b, 7
	shr r9d, 3
	shlx r8d, edx, r8d
	or byte ptr [rbx + r9 + 1], r8b
	lea r8d, [rax + 4]
	mov r9d, r8d
	and r8b, 7
	shr r9d, 3
	shlx r8d, edx, r8d
	or byte ptr [rbx + r9 + 1], r8b
	lea r8d, [rax + 5]
	mov r9d, r8d
	and r8b, 7
	shr r9d, 3
	shlx r8d, edx, r8d
	or byte ptr [rbx + r9 + 1], r8b
	lea r8d, [rax + 6]
	mov r9d, r8d
	and r8b, 7
	shr r9d, 3
	shlx r8d, edx, r8d
	or byte ptr [rbx + r9 + 1], r8b
	lea r8d, [rax + 7]
	mov r9d, r8d
	and r8b, 7
	shr r9d, 3
	shlx r8d, edx, r8d
	or byte ptr [rbx + r9 + 1], r8b
	lea r8d, [rax + 8]
	add eax, ecx
	shr r8d, 3
	or byte ptr [rbx + r8 + 1], sil
	cmp edi, 9
	jne .La950
	mov rdx, qword ptr [rbp - 48]
	mov qword ptr [rbp - 104], r10
	xor r13d, r13d
	mov edi, 1
	lea r12d, [rdx + 16]
	lea esi, [rdx + 11]
	lea eax, [rdx + 9]
	lea r8d, [rdx + 10]
	lea r9d, [rdx + 12]
	lea r10d, [rdx + 13]
	lea r11d, [rdx + 14]
	lea r15d, [rdx + 15]
	mov r14d, r12d
	mov dword ptr [rbp - 64], esi
	.byte 0x0f,0x1f,0x40,0x00
.Laa70:
	cmp r13d, ecx
	jae .Lb4be
	cmp dword ptr [rbp - 48], -9
	jl .Lb4be
	cmp eax, ecx
	jae .Lb4be
	lea esi, [r14 - 7]
	mov edx, esi
	and sil, 7
	shr edx, 3
	shlx esi, edi, esi
	or byte ptr [rbx + rdx + 1], sil
	cmp r8d, ecx
	jae .Lb4be
	lea edx, [r14 - 6]
	mov esi, edx
	and dl, 7
	shr esi, 3
	shlx edx, edi, edx
	or byte ptr [rbx + rsi + 1], dl
	cmp dword ptr [rbp - 64], ecx
	jae .Lb4be
	lea edx, [r14 - 5]
	mov esi, edx
	and dl, 7
	shr esi, 3
	shlx edx, edi, edx
	or byte ptr [rbx + rsi + 1], dl
	cmp r9d, ecx
	jae .Lb4be
	lea edx, [r14 - 4]
	mov esi, edx
	and dl, 7
	shr esi, 3
	shlx edx, edi, edx
	or byte ptr [rbx + rsi + 1], dl
	cmp r10d, ecx
	jae .Lb4be
	lea edx, [r14 - 3]
	mov esi, edx
	and dl, 7
	shr esi, 3
	shlx edx, edi, edx
	or byte ptr [rbx + rsi + 1], dl
	cmp r11d, ecx
	jae .Lb4be
	lea edx, [r14 - 2]
	mov esi, edx
	and dl, 7
	shr esi, 3
	shlx edx, edi, edx
	or byte ptr [rbx + rsi + 1], dl
	cmp r15d, ecx
	jae .Lb4be
	lea edx, [r14 - 1]
	mov esi, edx
	and dl, 7
	shr esi, 3
	shlx edx, edi, edx
	or byte ptr [rbx + rsi + 1], dl
	cmp r12d, ecx
	jae .Lb4be
	mov esi, r14d
	mov edx, r14d
	inc r13d
	add r14d, ecx
	and sil, 7
	shr edx, 3
	shlx esi, edi, esi
	or byte ptr [rbx + rdx + 1], sil
	cmp r13d, 9
	jne .Laa70
	mov edx, eax
	mov r13, qword ptr [rbp - 80]
	xor edi, edi
	mov r9d, 1
	imul edx, ecx
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Laba0:
	lea esi, [rax + rdi]
	cmp esi, ecx
	jae .Lb4be
	mov esi, edx
	mov r10d, edx
	inc edi
	and sil, 7
	shr r10d, 3
	shlx esi, r9d, esi
	or byte ptr [rbx + r10 + 1], sil
	lea r10d, [rdx + 1]
	mov r11d, r10d
	and r10b, 7
	shr r11d, 3
	shlx r10d, r9d, r10d
	or byte ptr [rbx + r11 + 1], r10b
	lea r10d, [rdx + 2]
	mov r11d, r10d
	and r10b, 7
	shr r11d, 3
	shlx r10d, r9d, r10d
	or byte ptr [rbx + r11 + 1], r10b
	lea r10d, [rdx + 3]
	mov r11d, r10d
	and r10b, 7
	shr r11d, 3
	shlx r10d, r9d, r10d
	or byte ptr [rbx + r11 + 1], r10b
	lea r10d, [rdx + 4]
	mov r11d, r10d
	and r10b, 7
	shr r11d, 3
	shlx r10d, r9d, r10d
	or byte ptr [rbx + r11 + 1], r10b
	lea r10d, [rdx + 5]
	mov r11d, r10d
	and r10b, 7
	shr r11d, 3
	shlx r10d, r9d, r10d
	or byte ptr [rbx + r11 + 1], r10b
	lea r10d, [rdx + 6]
	mov r11d, r10d
	and r10b, 7
	shr r11d, 3
	shlx r10d, r9d, r10d
	or byte ptr [rbx + r11 + 1], r10b
	lea r10d, [rdx + 7]
	mov r11d, r10d
	and r10b, 7
	shr r11d, 3
	shlx r10d, r9d, r10d
	or byte ptr [rbx + r11 + 1], r10b
	lea r10d, [rdx + 8]
	add edx, ecx
	shr r10d, 3
	or byte ptr [rbx + r10 + 1], sil
	cmp edi, 8
	jne .Laba0
	xor r9d, r9d
	cmp r13d, 1
	je .Laf09
	mov r11d, r13d
	mov r9d, r13d
	xor edx, edx
	imul rax, r11, 613566757
	shr rax, 32
	sub r9d, eax
	shr r9d
	add r9d, eax
	shr r9d, 2
	lea eax, [r9 + 2*r9]
	lea esi, [4*r9 + 4]
	lea r10d, [r9 + 1]
	lea eax, [rax + 8*r13 + 11]
	div esi
	cmp r13d, 105
	jae .Lacdd
.Lacd5:
	mov r14, r10
	jmp .Laedc
.Lacdd:
	lea edi, [rax + rax]
	neg edi
	cmp r13d, 889
	jae .Lacf5
	xor edx, edx
	mov esi, r8d
	jmp .Lae23
.Lacf5:
	vmovd xmm0, edi
	mov r14d, edi
	imul r15, r11, 613566757
	vmovdqa ymm5, ymmword ptr [rip + qr_code_block_aeab00]
	vmovd xmm3, r8d
	mov edx, r10d
	mov r12d, r13d
	mov esi, edi
	shl r14b, 5
	and edx, 1073741696
	vmovd xmm2, r14d
	imul esi, edx
	mov r14d, r10d
	vpbroadcastb ymm1, xmm0
	vpmaddubsw ymm4, ymm1, ymmword ptr [rip + qr_code_block_ae81e0]
	vpbroadcastb ymm3, xmm3
	and r14d, -128
	shr r15, 32
	neg r14
	vpsllw ymm0, ymm1, 5
	vpmullw ymm1, ymm1, ymmword ptr [rip + block_aed120]
	vpand ymm0, ymm0, ymmword ptr [rip + qr_code_block_ae7e80]
	sub r12d, r15d
	vpaddb xmm2, xmm2, xmm2
	add esi, r8d
	shr r12d
	vpbroadcastb ymm2, xmm2
	add r12d, r15d
	lea r15, [rbp - 55]
	shr r12d, 2
	vpand ymm1, ymm1, ymmword ptr [rip + block_aed460]
	lea r15, [r12 + r15 - 30]
	xor r12d, r12d
	vpsllw ymm4, ymm4, 8
	vpor ymm1, ymm1, ymm4
	vpaddb ymm1, ymm3, ymm1
	vpaddb ymm3, ymm2, ymm0
	vpaddb ymm4, ymm3, ymm0
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Ladb0:
	vpaddb ymm6, ymm1, ymm0
	vpaddb ymm7, ymm1, ymm2
	vpaddb ymm8, ymm1, ymm3
	vpshufb ymm9, ymm1, ymm5
	vpaddb ymm1, ymm1, ymm4
	vpshufb ymm6, ymm6, ymm5
	vpshufb ymm7, ymm7, ymm5
	vpshufb ymm8, ymm8, ymm5
	vpermq ymm9, ymm9, 78
	vpermq ymm6, ymm6, 78
	vpermq ymm7, ymm7, 78
	vpermq ymm8, ymm8, 78
	vmovdqu ymmword ptr [r15 + r12], ymm9
	vmovdqu ymmword ptr [r15 + r12 - 32], ymm6
	vmovdqu ymmword ptr [r15 + r12 - 64], ymm7
	vmovdqu ymmword ptr [r15 + r12 - 96], ymm8
	add r12, -128
	cmp r14, r12
	jne .Ladb0
	cmp edx, r10d
	je .Laf01
	test r10b, 112
	je .Lb4e3
.Lae23:
	vmovd xmm1, edi
	mov r15d, r10d
	vmovd xmm0, esi
	mov esi, r10d
	mov r14d, r10d
	neg rdx
	and r15d, 1073741808
	and esi, -16
	and r14d, 15
	mov r12d, r15d
	neg rsi
	vpbroadcastb xmm1, xmm1
	imul r12d, edi
	imul rdi, r11, 613566757
	vpbroadcastb xmm0, xmm0
	mov r11d, r13d
	vpmovzxbw ymm2, xmm1
	vpmullw ymm2, ymm2, ymmword ptr [rip + block_aead60]
	vpsllw xmm1, xmm1, 4
	vpand xmm1, xmm1, xmmword ptr [rip + qr_code_block_ab7cb0]
	add r8d, r12d
	shr rdi, 32
	vpand ymm2, ymm2, ymmword ptr [rip + block_aed460]
	sub r11d, edi
	shr r11d
	add r11d, edi
	lea rdi, [rbp - 55]
	shr r11d, 2
	lea rdi, [r11 + rdi - 14]
	vextracti128 xmm3, ymm2, 1
	vpackuswb xmm2, xmm2, xmm3
	vpaddb xmm0, xmm0, xmm2
	vmovdqa xmm2, xmmword ptr [rip + block_ab8d60]
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Laec0:
	vpshufb xmm3, xmm0, xmm2
	vpaddb xmm0, xmm0, xmm1
	vmovdqu xmmword ptr [rdi + rdx], xmm3
	add rdx, -16
	cmp rsi, rdx
	jne .Laec0
	cmp r15d, r10d
	je .Laf01
.Laedc:
	inc r14
	add al, al
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Laef0:
	mov byte ptr [rbp + r14 - 56], r8b
	dec r14
	sub r8b, al
	cmp r14, 1
	ja .Laef0
.Laf01:
	add r9d, 2
	mov byte ptr [rbp - 55], 6
.Laf09:
	mov eax, r9d
	sub eax, 1
	mov qword ptr [rbp - 88], rax
	jae .Lb335
.Laf19:
	cmp dword ptr [rbp - 80], 6
	jbe .Lb323
	mov r8, qword ptr [rbp - 48]
	sub r8d, -6
	jl .Lb4be
	cmp r8d, ecx
	jae .Lb4be
	mov rax, qword ptr [rbp - 48]
	mov edi, r8d
	mov esi, 1
	and dil, 6
	shlx edi, esi, edi
	lea edx, [rax + 7]
	mov eax, r8d
	shr eax, 3
	or byte ptr [rbx + rax + 1], dil
	cmp edx, ecx
	jae .Lb4be
	mov r9d, edx
	mov edi, edx
	mov rax, qword ptr [rbp - 48]
	and r9b, 7
	shr edi, 3
	shlx esi, esi, r9d
	or byte ptr [rbx + rdi + 1], sil
	add eax, 8
	cmp eax, ecx
	jae .Lb4be
	mov r10, qword ptr [rbp - 48]
	mov esi, eax
	mov r9d, 1
	shr esi, 3
	mov edi, r10d
	and dil, 4
	shlx edi, r9d, edi
	or byte ptr [rbx + rsi + 1], dil
	cmp r10d, -6
	jl .Lb4be
	cmp r8d, ecx
	jae .Lb4be
	lea esi, [r8 + rcx]
	mov edi, esi
	and sil, 7
	shr edi, 3
	shlx esi, r9d, esi
	or byte ptr [rbx + rdi + 1], sil
	lea esi, [rdx + rcx]
	mov edi, esi
	and sil, 4
	shr edi, 3
	shlx esi, r9d, esi
	or byte ptr [rbx + rdi + 1], sil
	lea esi, [rax + rcx]
	mov edi, esi
	and sil, 5
	shr edi, 3
	shlx esi, r9d, esi
	or byte ptr [rbx + rdi + 1], sil
	cmp dword ptr [rbp - 48], -6
	jl .Lb4be
	cmp r8d, ecx
	jae .Lb4be
	mov r10, qword ptr [rbp - 104]
	lea esi, [r8 + r10]
	mov edi, esi
	and sil, 4
	shr edi, 3
	shlx esi, r9d, esi
	or byte ptr [rbx + rdi + 1], sil
	lea esi, [rdx + r10]
	add r10d, eax
	mov edi, esi
	and sil, 5
	shr edi, 3
	shlx esi, r9d, esi
	or byte ptr [rbx + rdi + 1], sil
	mov esi, r10d
	and r10b, 6
	shr esi, 3
	shlx edi, r9d, r10d
	or byte ptr [rbx + rsi + 1], dil
	cmp dword ptr [rbp - 48], -6
	jl .Lb4be
	cmp r8d, ecx
	jae .Lb4be
	lea esi, [rcx + 2*rcx]
	mov r10d, 1
	lea edi, [r8 + rsi]
	mov r9d, edi
	and dil, 5
	shr r9d, 3
	shlx edi, r10d, edi
	or byte ptr [rbx + r9 + 1], dil
	lea edi, [rdx + rsi]
	add esi, eax
	mov r9d, edi
	and dil, 6
	shr r9d, 3
	shlx edi, r10d, edi
	or byte ptr [rbx + r9 + 1], dil
	mov edi, esi
	and sil, 7
	shr edi, 3
	shlx esi, r10d, esi
	or byte ptr [rbx + rdi + 1], sil
	cmp dword ptr [rbp - 48], -6
	jl .Lb4be
	cmp r8d, ecx
	jae .Lb4be
	lea esi, [4*rcx]
	lea edi, [r8 + rsi]
	mov r9d, edi
	and dil, 6
	shr r9d, 3
	shlx edi, r10d, edi
	or byte ptr [rbx + r9 + 1], dil
	lea edi, [rdx + rsi]
	add esi, eax
	mov r9d, edi
	and dil, 7
	shr r9d, 3
	shlx edi, r10d, edi
	or byte ptr [rbx + r9 + 1], dil
	mov edi, esi
	and sil, 4
	shr edi, 3
	shlx esi, r10d, esi
	or byte ptr [rbx + rdi + 1], sil
	cmp dword ptr [rbp - 48], -6
	jl .Lb4be
	cmp r8d, ecx
	jae .Lb4be
	lea edi, [rcx + 4*rcx]
	mov esi, 1
	mov r11d, 2
	lea r9d, [r8 + rdi]
	imul r8d, ecx
	mov r10d, r9d
	and r9b, 7
	shr r10d, 3
	shlx r9d, esi, r9d
	or byte ptr [rbx + r10 + 1], r9b
	lea r9d, [rdx + rdi]
	add edi, eax
	mov r10d, r9d
	and r9b, 4
	shr r10d, 3
	shlx r9d, esi, r9d
	or byte ptr [rbx + r10 + 1], r9b
	mov r9d, edi
	and dil, 5
	shr r9d, 3
	shlx edi, esi, edi
	or byte ptr [rbx + r9 + 1], dil
	mov edi, r8d
	mov r9d, r8d
	and r9b, 6
	shr edi, 3
	shlx r10d, esi, r9d
	or r10b, byte ptr [rbx + rdi + 1]
	shlx r9d, r11d, r9d
	or r9b, r10b
	mov byte ptr [rbx + rdi + 1], r9b
	lea edi, [r8 + 2]
	mov r9d, edi
	and dil, 4
	shr r9d, 3
	shlx edi, esi, edi
	or byte ptr [rbx + r9 + 1], dil
	lea edi, [r8 + 3]
	mov r9d, edi
	and dil, 5
	shr r9d, 3
	shlx edi, esi, edi
	or byte ptr [rbx + r9 + 1], dil
	lea edi, [r8 + 4]
	add r8d, 5
	mov r9d, edi
	and dil, 6
	shr r9d, 3
	shlx edi, esi, edi
	or byte ptr [rbx + r9 + 1], dil
	mov edi, r8d
	and r8b, 7
	shr edi, 3
	shlx r8d, esi, r8d
	or byte ptr [rbx + rdi + 1], r8b
	cmp edx, ecx
	jae .Lb4be
	imul edx, ecx
	mov r8d, edx
	mov edi, edx
	and r8b, 7
	shr edi, 3
	shlx r8d, esi, r8d
	or byte ptr [rbx + rdi + 1], r8b
	lea edi, [rdx + 1]
	mov r8d, edi
	and dil, 4
	shr r8d, 3
	shlx edi, esi, edi
	or byte ptr [rbx + r8 + 1], dil
	lea edi, [rdx + 2]
	mov r8d, edi
	and dil, 5
	shr r8d, 3
	shlx edi, esi, edi
	or byte ptr [rbx + r8 + 1], dil
	lea edi, [rdx + 3]
	mov r8d, edi
	and dil, 6
	shr r8d, 3
	shlx edi, esi, edi
	or byte ptr [rbx + r8 + 1], dil
	lea edi, [rdx + 4]
	add edx, 5
	mov r8d, edi
	and dil, 7
	shr r8d, 3
	shlx edi, esi, edi
	or byte ptr [rbx + r8 + 1], dil
	mov edi, edx
	and dl, 4
	shr edi, 3
	shlx edx, esi, edx
	or byte ptr [rbx + rdi + 1], dl
	cmp eax, ecx
	jae .Lb4be
	imul eax, ecx
	mov ecx, 1
	mov r8d, 2
	mov r9d, 4
	mov edx, eax
	mov esi, eax
	and sil, 4
	shr edx, 3
	shlx edi, ecx, esi
	or dil, byte ptr [rbx + rdx + 1]
	shlx r8d, r8d, esi
	shlx r9d, r9d, esi
	or r9b, r8b
	mov r8d, 8
	shlx esi, r8d, esi
	or sil, r9b
	or sil, dil
	mov byte ptr [rbx + rdx + 1], sil
	lea edx, [rax + 4]
	add eax, 5
	mov esi, edx
	and dl, 4
	shr esi, 3
	shlx edx, ecx, edx
	or byte ptr [rbx + rsi + 1], dl
	mov edx, eax
	and al, 5
	shr edx, 3
	shlx eax, ecx, eax
	or byte ptr [rbx + rdx + 1], al
.Lb323:
	add rsp, 72
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
.Lb335:
	mov eax, r9d
	xor edx, edx
	mov r9d, 1
	mov qword ptr [rbp - 96], rax
	jmp .Lb35d
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lb350:
	inc rdx
	cmp rdx, qword ptr [rbp - 96]
	je .Laf19
.Lb35d:
	mov rax, rdx
	xor rax, qword ptr [rbp - 88]
	mov qword ptr [rbp - 72], rdx
	mov qword ptr [rbp - 112], rax
	xor eax, eax
	jmp .Lb381
.Lb370:
	mov rax, qword ptr [rbp - 64]
	mov rdx, qword ptr [rbp - 72]
	inc rax
	cmp rax, qword ptr [rbp - 96]
	je .Lb350
.Lb381:
	mov qword ptr [rbp - 64], rax
	or eax, edx
	je .Lb370
	mov rsi, qword ptr [rbp - 64]
	mov rax, qword ptr [rbp - 112]
	mov rdx, rsi
	xor rdx, qword ptr [rbp - 88]
	or rax, rsi
	sete al
	or rdx, qword ptr [rbp - 72]
	je .Lb370
	test al, al
	jne .Lb370
	mov rax, qword ptr [rbp - 72]
	movzx edi, byte ptr [rbp + rax - 55]
	mov rax, qword ptr [rbp - 64]
	movzx r12d, byte ptr [rbp + rax - 55]
	movzx r14d, dil
	lea r15d, [r14 - 2]
	lea r13d, [r14 - 1]
	lea esi, [r14 + 1]
	lea eax, [r14 + 2]
	lea edx, [r12 - 2]
	imul edx, ecx
	lea r10d, [r14 + rdx + 2]
	mov edx, 4294967294
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lb3f0:
	lea r8d, [r12 + rdx]
	cmp r8d, ecx
	jae .Lb4be
	cmp dil, 2
	jb .Lb4be
	mov r11, rcx
	cmp r15d, r11d
	jae .Lb4be
	lea r8d, [r10 - 4]
	mov rcx, rbx
	mov ebx, r8d
	and r8b, 7
	shr ebx, 3
	shlx r8d, r9d, r8d
	or byte ptr [rcx + rbx + 1], r8b
	cmp r13d, r11d
	jae .Lb4be
	lea r8d, [r10 - 3]
	mov ebx, r8d
	and r8b, 7
	shr ebx, 3
	shlx r8d, r9d, r8d
	or byte ptr [rcx + rbx + 1], r8b
	cmp r11d, r14d
	jbe .Lb4be
	lea r8d, [r10 - 2]
	mov ebx, r8d
	and r8b, 7
	shr ebx, 3
	shlx r8d, r9d, r8d
	or byte ptr [rcx + rbx + 1], r8b
	cmp esi, r11d
	jae .Lb4be
	lea r8d, [r10 - 1]
	mov ebx, r8d
	and r8b, 7
	shr ebx, 3
	shlx r8d, r9d, r8d
	or byte ptr [rcx + rbx + 1], r8b
	cmp eax, r11d
	jae .Lb4be
	mov ebx, r10d
	mov r8d, r10d
	inc edx
	add r10d, r11d
	and bl, 7
	shr r8d, 3
	shlx ebx, r9d, ebx
	or byte ptr [rcx + r8 + 1], bl
	mov rbx, rcx
	mov rcx, r11
	cmp edx, 3
	jne .Lb3f0
	jmp .Lb370
.Lb4be:
	lea rdi, [rip + aSetmodulebound]
	lea rsi, [rip + aVendorQrcodege]
	lea rcx, [rip + a21QrsizeQrsize]
	mov edx, 783
	vzeroupper
	.byte 0x67,0xe8,0x0f,0x80,0x06,0x00
	ud2
.Lb4e3:
	imul edi, edx
	and r10d, 127
	add r8d, edi
	jmp .Lacd5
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
	.size initializeFunctionModules, . - initializeFunctionModules
.endif

// Inverts the data modules of a QR grid with one of the eight mask patterns.
.ifndef FROM_C_applyMask
	.section .text.applyMask,"ax",@progbits
	.globl applyMask
	.type applyMask,@function
applyMask:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 56
	test edx, edx
	js .Lb74e
	test rsi, rsi
	je .Lb770
	movzx eax, byte ptr [rsi]
	lea ecx, [rax - 21]
	cmp cl, -99
	jae .Lb792
	mov edx, edx
	xor ecx, ecx
	mov r11d, 1
	xor ebx, ebx
	mov qword ptr [rbp - 56], 0
	mov qword ptr [rbp - 88], rax
	mov qword ptr [rbp - 80], rdx
	jmp .Lb56a
	nop
.Lb550:
	mov rdx, qword ptr [rbp - 56]
	inc ecx
	add ebx, 2
	inc r11d
	add edx, eax
	mov qword ptr [rbp - 56], rdx
	cmp ecx, eax
	je .Lb71d
.Lb56a:
	mov edx, ecx
	xor r13d, r13d
	xor r15d, r15d
	xor r8d, r8d
	mov r9d, ecx
	mov dword ptr [rbp - 68], r11d
	mov dword ptr [rbp - 64], ebx
	shr edx
	mov dword ptr [rbp - 60], edx
	mov edx, ecx
	xor dl, 1
	mov byte ptr [rbp - 41], dl
	xor edx, edx
	jmp .Lb627
	movzx r10d, dl
	imul r10d, r10d, 171
	shr r10d, 9
	add r10d, dword ptr [rbp - 60]
.Lb5a6:
	xor r10b, 1
.Lb5aa:
	mov rax, qword ptr [rbp - 56]
	mov rbx, rsi
	lea r11d, [rax + rdx]
	mov r12d, r11d
	mov r14d, r11d
	and r11d, 7
	shr r12d, 3
	and r14b, 7
	movzx eax, byte ptr [rsi + r12 + 1]
	mov esi, 1
	shlx r14d, esi, r14d
	bt eax, r11d
	mov r11d, dword ptr [rbp - 68]
	setb sil
	xor sil, r10b
	mov r10d, r14d
	or r14b, al
	not r10b
	and r10b, al
	test sil, 1
	movzx eax, r14b
	mov rsi, rbx
	movzx r10d, r10b
	cmovne r10d, eax
	mov rax, qword ptr [rbp - 88]
	mov byte ptr [rbx + r12 + 1], r10b
	mov ebx, dword ptr [rbp - 64]
.Lb611:
	inc edx
	inc r9d
	add r8d, ecx
	add r15d, ebx
	add r13d, r11d
	cmp eax, edx
	je .Lb550
.Lb627:
	movzx r10d, byte ptr [rdi]
	lea r12d, [r10 - 21]
	cmp r12b, -100
	ja .Lb72c
	cmp edx, r10d
	jae .Lb72c
	cmp ecx, r10d
	jae .Lb72c
	imul r10d, ecx
	add r10d, edx
	mov r12d, r10d
	and r10d, 7
	shr r12d, 3
	movzx r12d, byte ptr [rdi + r12 + 1]
	bt r12d, r10d
	jb .Lb611
	mov r10d, r8d
	mov eax, 2863311531
	imul r10, rax
	mov rax, qword ptr [rbp - 80]
	shr r10, 33
	lea r12d, [r10 + 2*r10]
	lea r10, [rip + jpt_B696]
	movsxd r14, dword ptr [r10 + 4*rax]
	movzx eax, byte ptr [rbp - 41]
	add r14, r10
	mov r10d, eax
	jmp r14
	lea r10d, [rcx + rdx]
	jmp .Lb5a6
	movzx r10d, dl
	imul r10d, r10d, 171
	shr r10d, 9
	lea r10d, [r10 + 2*r10]
	neg r10d
	add r10b, dl
	sete r10b
	jmp .Lb5aa
	movzx r10d, r9w
	lea r14d, [rcx + rdx]
	imul r10d, r10d, 43691
	shr r10d, 17
	lea r10d, [r10 + 2*r10]
	neg r10d
	add r14w, r10w
	sete r10b
	jmp .Lb5aa
	mov r10d, r13d
	sub r10d, r12d
	add r10d, ecx
	jmp .Lb5a6
	mov r10d, r8d
	mov r14d, r8d
	sub r10d, r12d
	and r14d, 1
	or r14d, r10d
	sete r10b
	jmp .Lb5aa
	mov r10d, r15d
	sub r10d, r12d
	jmp .Lb5a6
.Lb71d:
	add rsp, 56
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.Lb72c:
	lea rdi, [rip + aGetmodulebound]
	lea rsi, [rip + aVendorQrcodege]
	lea rcx, [rip + a21QrsizeQrsize]
	mov edx, 774
	.byte 0x67,0xe8,0xa4,0x7d,0x06,0x00
	ud2
.Lb74e:
	lea rdi, [rip + aApplymask]
	lea rsi, [rip + aVendorQrcodege]
	lea rcx, [rip + a0IntMaskIntMas]
	mov edx, 611
	.byte 0x67,0xe8,0x82,0x7d,0x06,0x00
	ud2
.Lb770:
	lea rdi, [rip + aQrcodegenGetsi]
	lea rsi, [rip + aVendorQrcodege]
	lea rcx, [rip + aQrcodeNull]
	mov edx, 755
	.byte 0x67,0xe8,0x60,0x7d,0x06,0x00
	ud2
.Lb792:
	lea rdi, [rip + aQrcodegenGetsi]
	lea rsi, [rip + aVendorQrcodege]
	lea rcx, [rip + aQrcodegenVersi_0]
	mov edx, 758
	.byte 0x67,0xe8,0x3e,0x7d,0x06,0x00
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
	.size applyMask, . - applyMask
.endif

// Draws the error level and mask format bits into a QR grid.
.ifndef FROM_C_drawFormatBits
	.section .text.drawFormatBits,"ax",@progbits
	.globl drawFormatBits
	.type drawFormatBits,@function
drawFormatBits:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 104
	test esi, esi
	js .Lbedd
	movsxd rax, edi
	lea rcx, [rip + qr_code_data_ab6380]
	mov r14, rdx
	mov r12d, dword ptr [rcx + 4*rax]
	shl r12d, 3
	or r12d, esi
	mov ecx, r12d
	lea eax, [r12 + r12]
	shl r12d, 10
	sar ecx, 9
	imul ecx, ecx, 1335
	xor ecx, eax
	lea eax, [rcx + rcx]
	sar ecx, 9
	imul ecx, ecx, 1335
	xor ecx, eax
	lea eax, [rcx + rcx]
	sar ecx, 9
	imul ecx, ecx, 1335
	xor ecx, eax
	lea eax, [rcx + rcx]
	sar ecx, 9
	imul ecx, ecx, 1335
	xor ecx, eax
	lea eax, [rcx + rcx]
	sar ecx, 9
	imul ecx, ecx, 1335
	xor ecx, eax
	lea eax, [rcx + rcx]
	sar ecx, 9
	imul ecx, ecx, 1335
	xor ecx, eax
	lea eax, [rcx + rcx]
	sar ecx, 9
	imul ecx, ecx, 1335
	xor ecx, eax
	lea eax, [rcx + rcx]
	sar ecx, 9
	imul ecx, ecx, 1335
	xor ecx, eax
	lea eax, [rcx + rcx]
	sar ecx, 9
	imul ecx, ecx, 1335
	xor ecx, eax
	lea r10d, [rcx + rcx]
	sar ecx, 9
	imul edx, ecx, 1335
	xor r10d, edx
	or r12d, r10d
	cmp r12d, 32767
	ja .Lbeff
	movzx ebx, byte ptr [r14]
	lea ecx, [rbx - 21]
	cmp cl, -99
	jae .Lbf21
	lea eax, [rbx + 2*rbx]
	lea r9d, [8*rbx]
	movzx ecx, byte ptr [r14 + 2]
	and edx, 1
	lea r13d, [rbx + 8]
	mov sil, 1
	mov r11b, -2
	lea r8d, [rbx + 2*rbx + 8]
	mov dword ptr [rbp - 68], r10d
	vmovdqa ymm1, ymmword ptr [rip + qr_code_block_aed700]
	and al, 7
	sub r9d, ebx
	shr r13d, 3
	mov qword ptr [rbp - 64], rdx
	shr r8d, 3
	mov dword ptr [rbp - 72], eax
	lea eax, [4*rbx]
	and al, 4
	mov dword ptr [rbp - 76], eax
	lea eax, [rbx + 4*rbx + 8]
	and cl, -2
	shr eax, 3
	add ecx, edx
	lea edx, [4*rbx + 8]
	mov qword ptr [rbp - 104], rax
	lea eax, [rbx + 4*rbx]
	mov byte ptr [r14 + 2], cl
	mov ecx, ebx
	shr edx, 3
	and al, 7
	movzx edi, byte ptr [r14 + r13 + 1]
	and cl, 7
	mov dword ptr [rbp - 80], eax
	lea eax, [r9 + 8]
	shl sil, cl
	mov ecx, ebx
	and r9b, 7
	shr eax, 3
	rol r11b, cl
	lea ecx, [rbx + rbx + 8]
	mov qword ptr [rbp - 112], rax
	mov eax, r10d
	shr r10d
	shr ecx, 3
	shr al, 7
	and r11b, dil
	or sil, dil
	lea edi, [rbx + rbx]
	and r10b, -128
	mov byte ptr [rbp - 41], al
	lea eax, [rbx - 1]
	and dil, 6
	movzx r11d, r11b
	movzx esi, sil
	mov r15d, eax
	mov qword ptr [rbp - 136], rax
	and al, 7
	shr r15d, 3
	mov dword ptr [rbp - 88], eax
	lea eax, [rbx - 2]
	add r15, rbx
	mov qword ptr [rbp - 128], rax
	mov qword ptr [rbp - 120], r15
	mov r15d, eax
	and al, 7
	mov dword ptr [rbp - 84], eax
	mov eax, r12d
	shr r15d, 3
	xor eax, 21522
	add r15, rbx
	test al, 2
	mov qword ptr [rbp - 56], r15
	mov r15d, dword ptr [rbp - 68]
	cmove esi, r11d
	mov byte ptr [r14 + r13 + 1], sil
	mov esi, 1
	mov r13d, 1
	movzx r11d, byte ptr [r14 + rcx + 1]
	shlx esi, esi, edi
	mov edi, esi
	vmovd xmm0, r15d
	not dil
	and dil, r11b
	or r11b, sil
	test r15b, 4
	vpinsrd xmm0, xmm0, r12d, 1
	movzx esi, dil
	movzx edi, r11b
	vpermd ymm0, ymm1, ymm0
	vpxor ymm0, ymm0, ymmword ptr [rip + qr_code_block_ae9f60]
	vpxor xmm1, xmm1, xmm1
	cmove edi, esi
	vpand ymm0, ymm0, ymmword ptr [rip + qr_code_block_aebb80]
	mov byte ptr [r14 + rcx + 1], dil
	mov ecx, dword ptr [rbp - 72]
	movzx edi, byte ptr [r14 + r8 + 1]
	shlx ecx, r13d, ecx
	mov esi, ecx
	not sil
	and sil, dil
	or dil, cl
	test r15b, 8
	vpcmpeqd ymm0, ymm0, ymm1
	movzx ecx, sil
	movzx esi, dil
	vmovmskps r11d, ymm0
	cmove esi, ecx
	mov ecx, dword ptr [rbp - 76]
	mov byte ptr [r14 + r8 + 1], sil
	movzx edi, byte ptr [r14 + rdx + 1]
	shlx ecx, r13d, ecx
	mov esi, ecx
	not sil
	and sil, dil
	or dil, cl
	test al, 16
	movzx ecx, sil
	movzx esi, dil
	cmove esi, ecx
	mov ecx, dword ptr [rbp - 80]
	mov byte ptr [r14 + rdx + 1], sil
	mov rdx, qword ptr [rbp - 104]
	shlx ecx, r13d, ecx
	movzx edi, byte ptr [r14 + rdx + 1]
	mov esi, ecx
	not sil
	and sil, dil
	or dil, cl
	test r15b, 32
	movzx ecx, sil
	movzx esi, dil
	cmove esi, ecx
	shlx ecx, r13d, r9d
	mov byte ptr [r14 + rdx + 1], sil
	mov rdx, qword ptr [rbp - 112]
	mov esi, ecx
	not sil
	movzx edi, byte ptr [r14 + rdx + 1]
	and sil, dil
	or dil, cl
	test r15b, 64
	movzx ecx, sil
	movzx esi, dil
	cmove esi, ecx
	mov byte ptr [r14 + rdx + 1], sil
	mov edx, eax
	movzx esi, byte ptr [r14 + rbx + 2]
	movzx ecx, byte ptr [r14 + rbx + 1]
	mov dword ptr [rbp - 92], edx
	and sil, -2
	add sil, byte ptr [rbp - 41]
	and cl, 64
	or cl, r10b
	test r11b, 8
	sete dil
	test r11b, 16
	mov byte ptr [r14 + rbx + 2], sil
	sete sil
	test r11b, 32
	sete r8b
	test r11b, 64
	sete r9b
	test r11b, -128
	sete r10b
	shl r9b, 4
	shl r8b, 3
	shl sil, 2
	add dil, dil
	shl r10b, 5
	or r10b, cl
	or r9b, r10b
	mov r10d, r15d
	or r8b, r9b
	cmp eax, 16384
	mov eax, 1
	setae cl
	or sil, r8b
	mov r8, qword ptr [rbp - 120]
	or sil, dil
	or sil, cl
	mov ecx, dword ptr [rbp - 88]
	mov byte ptr [r14 + rbx + 1], sil
	movzx edi, byte ptr [r14 + r8 + 1]
	shlx ecx, eax, ecx
	mov esi, ecx
	not sil
	and sil, dil
	or dil, cl
	cmp dword ptr [rbp - 64], 0
	mov ecx, dword ptr [rbp - 84]
	movzx esi, sil
	movzx edi, dil
	shlx ecx, eax, ecx
	cmove edi, esi
	mov esi, ecx
	mov byte ptr [r14 + r8 + 1], dil
	mov r8, qword ptr [rbp - 56]
	not sil
	movzx edi, byte ptr [r14 + r8 + 1]
	and sil, dil
	or dil, cl
	test dl, 2
	movzx ecx, sil
	movzx edi, dil
	cmove edi, ecx
	lea ecx, [rbx - 3]
	mov esi, ecx
	mov byte ptr [r14 + r8 + 1], dil
	mov qword ptr [rbp - 64], rcx
	and cl, 7
	shr esi, 3
	shlx ecx, eax, ecx
	add rsi, rbx
	mov edi, ecx
	movzx r8d, byte ptr [r14 + rsi + 1]
	not dil
	and dil, r8b
	or r8b, cl
	test r15b, 4
	movzx ecx, dil
	movzx edi, r8b
	lea r8d, [rbx - 4]
	cmove edi, ecx
	mov ecx, r8d
	mov qword ptr [rbp - 56], r8
	shr ecx, 3
	mov byte ptr [r14 + rsi + 1], dil
	mov esi, r8d
	add rcx, rbx
	and sil, 7
	movzx r8d, byte ptr [r14 + rcx + 1]
	shlx esi, eax, esi
	mov edi, esi
	not dil
	and dil, r8b
	or r8b, sil
	test r15b, 8
	lea r15d, [rbx - 5]
	movzx esi, dil
	movzx edi, r8b
	cmove edi, esi
	mov esi, r15d
	mov byte ptr [r14 + rcx + 1], dil
	mov ecx, r15d
	and sil, 7
	shr ecx, 3
	shlx esi, eax, esi
	add rcx, rbx
	mov edi, esi
	movzx r8d, byte ptr [r14 + rcx + 1]
	not dil
	and dil, r8b
	or r8b, sil
	test dl, 16
	mov dl, 1
	movzx esi, dil
	movzx edi, r8b
	lea r8d, [rbx - 6]
	cmove edi, esi
	mov esi, r8d
	mov byte ptr [r14 + rcx + 1], dil
	mov ecx, r8d
	and sil, 7
	shr ecx, 3
	shlx esi, eax, esi
	add rcx, rbx
	mov edi, esi
	movzx r9d, byte ptr [r14 + rcx + 1]
	not dil
	and dil, r9b
	or r9b, sil
	test r10b, 32
	lea r10d, [rbx - 8]
	movzx esi, r9b
	movzx edi, dil
	mov r9d, r10d
	cmove esi, edi
	shr r9d, 3
	mov byte ptr [r14 + rcx + 1], sil
	lea esi, [rbx - 7]
	add r9, rbx
	mov edi, esi
	mov ecx, esi
	shr edi, 3
	and cl, 7
	add rdi, rbx
	shlx ecx, eax, ecx
	mov al, -2
	movzx r13d, byte ptr [r14 + rdi + 1]
	mov r12d, ecx
	not r12b
	and r12b, r13b
	or r13b, cl
	mov ecx, ebx
	and cl, 7
	shl dl, cl
	mov ecx, ebx
	rol al, cl
	movzx ecx, r12b
	test r11b, 4
	movzx r12d, r13b
	cmovne r12d, ecx
	mov byte ptr [r14 + rdi + 1], r12b
	mov edi, 1
	movzx ecx, byte ptr [r14 + r9 + 1]
	and al, cl
	or dl, cl
	test r11b, 2
	movzx eax, al
	movzx ecx, dl
	cmovne ecx, eax
	imul esi, ebx
	mov byte ptr [r14 + r9 + 1], cl
	lea eax, [rsi + 8]
	and sil, 7
	shr eax, 3
	shlx ecx, edi, esi
	movzx esi, byte ptr [r14 + rax + 1]
	mov edx, ecx
	not dl
	and dl, sil
	or sil, cl
	test r11b, 1
	movzx ecx, dl
	movzx edx, sil
	cmovne edx, ecx
	imul r8d, ebx
	mov byte ptr [r14 + rax + 1], dl
	lea eax, [r8 + 8]
	and r8b, 7
	shr eax, 3
	shlx ecx, edi, r8d
	movzx esi, byte ptr [r14 + rax + 1]
	mov edx, ecx
	not dl
	and dl, sil
	or sil, cl
	test r11b, -128
	movzx ecx, dl
	movzx edx, sil
	cmovne edx, ecx
	imul r15d, ebx
	mov byte ptr [r14 + rax + 1], dl
	lea eax, [r15 + 8]
	and r15b, 7
	shr eax, 3
	shlx ecx, edi, r15d
	movzx edx, byte ptr [r14 + rax + 1]
	mov esi, ecx
	not sil
	and sil, dl
	or dl, cl
	test r11b, 64
	movzx ecx, sil
	movzx edx, dl
	cmovne edx, ecx
	mov rcx, qword ptr [rbp - 56]
	mov byte ptr [r14 + rax + 1], dl
	imul ecx, ebx
	lea eax, [rcx + 8]
	and cl, 7
	shr eax, 3
	shlx ecx, edi, ecx
	movzx edx, byte ptr [r14 + rax + 1]
	mov esi, ecx
	not sil
	and sil, dl
	or dl, cl
	test r11b, 32
	movzx ecx, sil
	movzx edx, dl
	cmovne edx, ecx
	mov rcx, qword ptr [rbp - 64]
	mov byte ptr [r14 + rax + 1], dl
	imul ecx, ebx
	lea eax, [rcx + 8]
	and cl, 7
	shr eax, 3
	shlx ecx, edi, ecx
	movzx edx, byte ptr [r14 + rax + 1]
	mov esi, ecx
	not sil
	and sil, dl
	or dl, cl
	test r11b, 16
	movzx ecx, sil
	movzx edx, dl
	cmovne edx, ecx
	mov rcx, qword ptr [rbp - 128]
	mov byte ptr [r14 + rax + 1], dl
	imul ecx, ebx
	lea eax, [rcx + 8]
	and cl, 7
	shr eax, 3
	shlx ecx, edi, ecx
	movzx edx, byte ptr [r14 + rax + 1]
	mov esi, ecx
	not sil
	and sil, dl
	or dl, cl
	test r11b, 8
	movzx ecx, sil
	movzx edx, dl
	cmovne edx, ecx
	mov rcx, qword ptr [rbp - 136]
	mov byte ptr [r14 + rax + 1], dl
	imul ecx, ebx
	lea eax, [rcx + 8]
	and cl, 7
	shr eax, 3
	shlx ecx, edi, ecx
	movzx edx, byte ptr [r14 + rax + 1]
	mov esi, ecx
	not sil
	and sil, dl
	or dl, cl
	cmp dword ptr [rbp - 92], 16384
	movzx ecx, dl
	movzx edx, sil
	cmovae edx, ecx
	imul r10d, ebx
	mov byte ptr [r14 + rax + 1], dl
	lea eax, [r10 + 8]
	and r10b, 7
	shlx ecx, edi, r10d
	shr eax, 3
	or byte ptr [r14 + rax + 1], cl
	add rsp, 104
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
.Lbedd:
	lea rdi, [rip + aDrawformatbits]
	lea rsi, [rip + aVendorQrcodege]
	lea rcx, [rip + a0IntMaskIntMas]
	mov edx, 521
	.byte 0x67,0xe8,0xf3,0x75,0x06,0x00
	ud2
.Lbeff:
	lea rdi, [rip + aDrawformatbits]
	lea rsi, [rip + aVendorQrcodege]
	lea rcx, [rip + aBits150]
	mov edx, 528
	.byte 0x67,0xe8,0xd1,0x75,0x06,0x00
	ud2
.Lbf21:
	lea rdi, [rip + aSetmodulebound]
	lea rsi, [rip + aVendorQrcodege]
	lea rcx, [rip + a21QrsizeQrsize]
	mov edx, 783
	.byte 0x67,0xe8,0xaf,0x75,0x06,0x00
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
	.size drawFormatBits, . - drawFormatBits
.endif

// Turns a text into a QR code by choosing numeric, alphanumeric or byte mode.
.ifndef FROM_C_qrcodegen_encodeText_74060
	.section .text.qrcodegen_encodeText_74060,"ax",@progbits
	.globl qrcodegen_encodeText_74060
	.type qrcodegen_encodeText_74060,@function
qrcodegen_encodeText_74060:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 72
	mov qword ptr [rbp - 56], r9
	mov r14d, r8d
	mov ebx, ecx
	mov r13, rdx
	mov r12, rsi
	mov r15, rdi
	call qword ptr [rip + strlen_ptr]
	test rax, rax
	je .L74171
	mov r8, qword ptr [rbp - 56]
	mov rsi, r15
	mov dword ptr [rbp - 60], ebx
	.byte 0x0f,0x1f,0x40,0x00
.L740a0:
	movzx edi, byte ptr [r15]
	inc r15
	lea edx, [rdi - 58]
	cmp dl, -11
	ja .L740a0
	lea r15d, [4*r8 + 17]
	mov rbx, r13
	imul r15d, r15d
	add r15d, 7
	shr r15d, 3
	inc r15d
	test dil, dil
	je .L7419e
	mov qword ptr [rbp - 72], rax
	movzx eax, byte ptr [rsi]
	mov qword ptr [rbp - 80], r12
	mov r12, rsi
	mov dword ptr [rbp - 44], r14d
	mov qword ptr [rbp - 88], rbx
	test al, al
	je .L74122
	mov r13, qword ptr [rip + memchr_ptr]
	lea r14, [r12 + 1]
	lea rbx, [rip + a0123456789abcd_0]
	nop
.L74100:
	movsx esi, al
	mov edx, 46
	mov rdi, rbx
	call r13
	test rax, rax
	je .L741e5
	movzx eax, byte ptr [r14]
	inc r14
	test al, al
	jne .L74100
.L74122:
	mov rcx, qword ptr [rbp - 72]
	mov rbx, qword ptr [rbp - 88]
	mov r14, qword ptr [rbp - 80]
	mov r13d, dword ptr [rbp - 44]
	cmp rcx, 5957
	ja .L74317
	lea rax, [rcx + 4*rcx]
	lea rax, [rcx + 2*rax + 1]
	shr rax
	add rax, 7
	shr rax, 3
	cmp rax, r15
	ja .L74317
	lea rdi, [rbp - 112]
	mov rsi, r12
	mov rdx, r14
	.byte 0x67,0xe8,0x24,0x2d,0x00,0x00
	jmp .L742e5
.L74171:
	sub rsp, 8
	movzx eax, byte ptr [rbp + 24]
	mov r9d, dword ptr [rbp + 16]
	mov r8, qword ptr [rbp - 56]
	xor edi, edi
	xor esi, esi
	mov edx, ebx
	mov ecx, r14d
	push r13
	push r12
	push rax
	.byte 0x67,0xe8,0x9b,0x01,0x00,0x00
	add rsp, 104
	jmp .L74320
.L7419e:
	cmp rax, 9830
	ja .L74317
	lea eax, [rax + 4*rax]
	mov ecx, 2863311531
	lea eax, [rax + rax + 2]
	imul rcx, rax
	shr rcx, 33
	add ecx, 7
	shr ecx, 3
	cmp ecx, r15d
	ja .L74317
	lea rdi, [rbp - 112]
	mov rdx, r12
	mov r13d, r14d
	mov r14, r12
	.byte 0x67,0xe8,0x20,0x29,0x00,0x00
	jmp .L742e5
.L741e5:
	mov rsi, qword ptr [rbp - 72]
	mov rbx, qword ptr [rbp - 88]
	mov r14, qword ptr [rbp - 80]
	mov r13d, dword ptr [rbp - 44]
	cmp rsi, r15
	ja .L74317
	cmp rsi, 8
	mov rcx, r14
	setb al
	sub rcx, r12
	cmp rcx, 128
	setb cl
	or cl, al
	je .L74220
	xor eax, eax
	jmp .L742b3
.L74220:
	cmp rsi, 128
	jae .L7422d
	xor eax, eax
	jmp .L7428a
.L7422d:
	mov rax, rsi
	xor ecx, ecx
	and rax, -128
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L74240:
	vmovups ymm0, ymmword ptr [r12 + rcx]
	vmovups ymm1, ymmword ptr [r12 + rcx + 32]
	vmovups ymm2, ymmword ptr [r12 + rcx + 64]
	vmovups ymm3, ymmword ptr [r12 + rcx + 96]
	vmovups ymmword ptr [r14 + rcx], ymm0
	vmovups ymmword ptr [r14 + rcx + 32], ymm1
	vmovups ymmword ptr [r14 + rcx + 64], ymm2
	vmovups ymmword ptr [r14 + rcx + 96], ymm3
	sub rcx, -128
	cmp rax, rcx
	jne .L74240
	cmp rsi, rax
	je .L742c4
	test sil, 120
	je .L742b3
.L7428a:
	mov rcx, rax
	mov rax, rsi
	and rax, -8
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L742a0:
	mov rdx, qword ptr [r12 + rcx]
	mov qword ptr [r14 + rcx], rdx
	add rcx, 8
	cmp rax, rcx
	jne .L742a0
	jmp .L742bf
.L742b3:
	movzx ecx, byte ptr [r12 + rax]
	mov byte ptr [r14 + rax], cl
	inc rax
.L742bf:
	cmp rsi, rax
	jne .L742b3
.L742c4:
	mov dword ptr [rbp - 112], 4
	cmp rsi, 4096
	jae .L74317
	lea eax, [8*rsi]
	mov dword ptr [rbp - 96], eax
	mov dword ptr [rbp - 108], esi
	mov qword ptr [rbp - 104], r14
.L742e5:
	sub rsp, 8
	movzx eax, byte ptr [rbp + 24]
	mov edx, dword ptr [rbp - 60]
	mov r9d, dword ptr [rbp + 16]
	mov r8, qword ptr [rbp - 56]
	lea rdi, [rbp - 112]
	mov esi, 1
	mov ecx, r13d
	push rbx
	push r14
	push rax
	vzeroupper
	.byte 0x67,0xe8,0x1f,0x00,0x00,0x00
	add rsp, 32
	jmp .L7431c
.L74317:
	xor eax, eax
	mov byte ptr [rbx], 0
.L7431c:
	add rsp, 72
.L74320:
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
	.size qrcodegen_encodeText_74060, . - qrcodegen_encodeText_74060
.endif

// Builds the QR code grid from data segments with error correction and masking.
.ifndef FROM_C_qrcodegen_encodeSegmentsAdvanced_74330
	.section .text.qrcodegen_encodeSegmentsAdvanced_74330,"ax",@progbits
	.globl qrcodegen_encodeSegmentsAdvanced_74330
	.type qrcodegen_encodeSegmentsAdvanced_74330,@function
qrcodegen_encodeSegmentsAdvanced_74330:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	and rsp, -32
	sub rsp, 352
	test rdi, rdi
	mov r11d, ecx
	mov dword ptr [rsp + 28], edx
	mov qword ptr [rsp], rdi
	setne al
	test rsi, rsi
	sete cl
	or cl, al
	je .L7698a
	test r11d, r11d
	jle .L7691e
	mov r12d, r8d
	cmp r11d, r8d
	jg .L7691e
	cmp r12d, 41
	jge .L7691e
	cmp dword ptr [rsp + 28], 3
	ja .L769ac
	lea eax, [r9 + 1]
	cmp eax, 8
	ja .L769ac
	lea eax, [4*r11]
	lea ecx, [8*r11 + 11]
	mov r15, rsi
	lea r14, [rip + qr_code_data_b46794]
	lea rbx, [rip + jpt_74464]
	mov qword ptr [rsp + 120], r9
	add al, 10
	mov dword ptr [rsp + 256], ecx
	mov dword ptr [rsp + 96], eax
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L743e0:
	mov esi, dword ptr [rsp + 28]
	mov edi, r11d
	mov qword ptr [rsp + 8], r11
	call getNumDataCodewords_772f0
	mov r11, qword ptr [rsp + 8]
	mov r13d, 0
	test r15, r15
	je .L744ba
	lea ecx, [r11 + 7]
	mov rdx, qword ptr [rsp]
	mov rsi, r15
	xor r13d, r13d
	movzx ecx, cl
	imul ecx, ecx, 241
	shr ecx, 12
	nop
.L74420:
	mov r8d, dword ptr [rdx + 4]
	cmp r8, 32768
	jae .L76852
	mov edi, dword ptr [rdx + 16]
	cmp edi, 32768
	jae .L76874
	cmp r11d, 41
	jae .L76830
	mov r9d, dword ptr [rdx]
	dec r9d
	cmp r9d, 7
	ja .L768b8
	movsxd r10, dword ptr [rbx + 4*r9]
	mov r9, r14
	add r10, rbx
	jmp r10
	lea r9, [rip + qr_code_data_b467a0]
	jmp .L74480
	lea r9, [rip + qr_code_data_b467b8]
	jmp .L74480
	lea r9, [rip + qr_code_data_b467ac]
.L74480:
	mov r9d, dword ptr [r9 + 4*rcx]
	cmp r9d, 17
	jb .L74492
	jmp .L76896
	xor r9d, r9d
.L74492:
	shrx r8, r8, r9
	test r8, r8
	jne .L744c2
	add edi, r9d
	lea r13, [rdi + r13 + 4]
	cmp r13, 32768
	jae .L744c2
	add rdx, 24
	dec rsi
	jne .L74420
.L744ba:
	shl eax, 3
	cmp r13d, eax
	jle .L744ef
.L744c2:
	cmp r11d, r12d
	je .L744e1
	mov eax, dword ptr [rsp + 96]
	add dword ptr [rsp + 256], 8
	inc r11d
	add al, 4
	mov dword ptr [rsp + 96], eax
	jmp .L743e0
.L744e1:
	mov rax, qword ptr [rbp + 32]
	mov byte ptr [rax], 0
	xor eax, eax
	jmp .L767b8
.L744ef:
	cmp byte ptr [rbp + 16], 0
	je .L74558
	mov edi, r11d
	mov esi, 1
	mov ebx, 1
	call getNumDataCodewords_772f0
	shl eax, 3
	mov esi, 2
	mov rdi, qword ptr [rsp + 8]
	mov r14d, 2
	cmp r13d, eax
	cmovg ebx, dword ptr [rsp + 28]
	call getNumDataCodewords_772f0
	shl eax, 3
	mov esi, 3
	mov rdi, qword ptr [rsp + 8]
	cmp r13d, eax
	cmovg r14d, ebx
	mov ebx, 3
	call getNumDataCodewords_772f0
	mov r11, qword ptr [rsp + 8]
	shl eax, 3
	cmp r13d, eax
	cmovg ebx, r14d
	mov dword ptr [rsp + 28], ebx
.L74558:
	lea edx, [4*r11 + 17]
	mov rdi, qword ptr [rbp + 32]
	xor esi, esi
	xor r12d, r12d
	imul edx, edx
	add edx, 7
	shr edx, 3
	inc edx
	call qword ptr [rip + memset_ptr]
	test r15, r15
	je .L747c2
	mov rax, qword ptr [rsp + 8]
	xor r12d, r12d
	mov edx, 257
	lea rsi, [rip + qr_code_data_b46794]
	lea rdi, [rip + jpt_746B6]
	xor r11d, r11d
	add eax, 7
	movzx eax, al
	imul eax, eax, 241
	shr eax, 12
	jmp .L745cf
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L745c0:
	inc r11
	mov r15, rcx
	cmp r11, rcx
	je .L747c2
.L745cf:
	mov r8, qword ptr [rsp]
	lea rbx, [r11 + 2*r11]
	mov r14d, dword ptr [r8 + 8*rbx]
	cmp r14d, 15
	ja .L768da
	mov r8d, r12d
	mov rcx, r15
	mov r15d, r14d
	mov r10, qword ptr [rbp + 32]
	lea r9d, [r12 + 1]
	not r8b
	shr r15d, 3
	and r8b, 7
	shlx r8d, r15d, r8d
	mov r15d, r12d
	sar r15d, 3
	movsxd r15, r15d
	or byte ptr [r10 + r15], r8b
	mov r8d, 258
	bextr r15d, r14d, r8d
	mov r8d, r9d
	sar r9d, 3
	not r8b
	movsxd r9, r9d
	and r8b, 7
	shlx r8d, r15d, r8d
	or byte ptr [r10 + r9], r8b
	lea r8d, [r12 + 2]
	bextr r9d, r14d, edx
	and r14d, 1
	mov r15d, r8d
	sar r8d, 3
	not r15b
	movsxd r8, r8d
	and r15b, 7
	shlx r9d, r9d, r15d
	or byte ptr [r10 + r8], r9b
	lea r8d, [r12 + 3]
	mov r9d, r8d
	sar r8d, 3
	not r9b
	movsxd r8, r8d
	and r9b, 7
	shlx r9d, r14d, r9d
	or byte ptr [r10 + r8], r9b
	cmp dword ptr [rsp + 8], 41
	jae .L76830
	mov r8, qword ptr [rsp]
	lea rbx, [r8 + 8*rbx]
	mov r15d, dword ptr [rbx]
	dec r15d
	cmp r15d, 7
	ja .L768b8
	movsxd r8, dword ptr [rdi + 4*r15]
	mov r14d, dword ptr [rbx + 4]
	add r12d, 4
	mov r15, rsi
	add r8, rdi
	jmp r8
	lea r15, [rip + qr_code_data_b467a0]
	jmp .L746d2
	lea r15, [rip + qr_code_data_b467b8]
	jmp .L746d2
	lea r15, [rip + qr_code_data_b467ac]
.L746d2:
	mov r15d, dword ptr [r15 + 4*rax]
	cmp r15d, 16
	ja .L768da
	shrx r8, r14, r15
	test r8, r8
	jne .L768da
	test r15d, r15d
	je .L74750
	inc r15d
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L74700:
	lea r8d, [r15 - 2]
	mov r9d, r12d
	dec r15d
	not r9b
	shrx r8d, r14d, r8d
	and r8d, 1
	and r9b, 7
	shlx r8d, r8d, r9d
	mov r9d, r12d
	inc r12d
	sar r9d, 3
	movsxd r9, r9d
	or byte ptr [r10 + r9], r8b
	cmp r15d, 1
	ja .L74700
	jmp .L74750
	test r14, r14
	jne .L768da
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L74750:
	cmp dword ptr [rbx + 16], 0
	jle .L745c0
	mov r10, qword ptr [rbp + 32]
	xor r14d, r14d
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L74770:
	mov r9, qword ptr [rbx + 8]
	mov r15d, r14d
	lea r8d, [r12 + r14]
	shr r15d, 3
	movzx r9d, byte ptr [r9 + r15]
	mov r15d, r14d
	inc r14d
	not r15b
	and r15b, 7
	shrx r9d, r9d, r15d
	mov r15d, r8d
	sar r8d, 3
	not r15b
	and r9d, 1
	movsxd r8, r8d
	and r15b, 7
	shlx r9d, r9d, r15d
	or byte ptr [r10 + r8], r9b
	cmp r14d, dword ptr [rbx + 16]
	jl .L74770
	add r12d, r14d
	jmp .L745c0
.L747c2:
	cmp r12d, r13d
	jne .L769f0
	mov esi, dword ptr [rsp + 28]
	mov rdi, qword ptr [rsp + 8]
	call getNumDataCodewords_772f0
	shl eax, 3
	mov ecx, eax
	sub ecx, r13d
	jl .L76a12
	je .L747f7
	cmp ecx, 4
	mov edx, 4
	cmovl edx, ecx
	add r13d, edx
.L747f7:
	mov ecx, r13d
	mov rdi, qword ptr [rsp + 8]
	neg ecx
	and ecx, 7
	add ecx, r13d
	test cl, 7
	jne .L76a34
	mov r10, qword ptr [rbp + 32]
	cmp ecx, eax
	jge .L74886
	mov edx, 236
	nop dword ptr [rax]
.L74820:
	mov esi, ecx
	mov r8d, edx
	mov r9d, edx
	mov r14d, edx
	mov r11d, edx
	mov ebx, edx
	mov r15d, edx
	add ecx, 8
	sar esi, 3
	and r8b, 64
	and r9b, 32
	and r14b, 16
	and r11b, -128
	and bl, 8
	and r15b, 4
	movsxd rsi, esi
	or r9b, r8b
	or r14b, r9b
	or r11b, byte ptr [r10 + rsi]
	or bl, r14b
	mov r14d, edx
	or r15b, bl
	mov ebx, edx
	and r14b, 2
	xor edx, 253
	or r14b, r15b
	and bl, 1
	or bl, r14b
	or bl, r11b
	mov byte ptr [r10 + rsi], bl
	cmp ecx, eax
	jl .L74820
.L74886:
	cmp edi, 41
	jae .L76a56
	mov edx, edi
	shl edx, 4
	sub edx, -128
	imul edx, edi
	lea r14d, [rdx + 64]
	mov qword ptr [rsp + 16], r14
	cmp edi, 2
	jb .L748db
	lea eax, [rdi + 8*rdi]
	mov ecx, edi
	lea eax, [rdi + 4*rax]
	shr eax, 8
	sub cl, al
	shr cl
	add cl, al
	shr cl, 2
	add cl, 2
	movzx eax, cl
	imul ecx, eax, -25
	add ecx, 10
	imul ecx, eax
	cmp edi, 7
	lea eax, [rdx + rcx + 83]
	lea r14d, [rdx + rcx + 119]
	cmovae r14d, eax
.L748db:
	lea eax, [r14 - 208]
	cmp eax, 29441
	jae .L769ce
	mov esi, dword ptr [rsp + 28]
	mov qword ptr [rsp + 232], rdx
	lea rdx, [rip + qr_code_data_b466f0]
	mov r8d, edi
	shr r14d, 3
	mov qword ptr [rsp + 176], r8
	mov eax, esi
	lea rcx, [rax + 4*rax]
	lea rax, [rax + 8*rcx]
	lea rcx, [rip + qr_code_data_b46640]
	add rcx, rax
	add rdx, rax
	movsx ebx, byte ptr [r8 + rcx]
	movsx r15d, byte ptr [r8 + rdx]
	call getNumDataCodewords_772f0
	mov dword ptr [rsp + 88], eax
	mov eax, r14d
	lea ecx, [r15 - 1]
	cwd
	idiv bx
	mov dword ptr [rsp + 80], ecx
	cmp ecx, 30
	jae .L76a78
	movzx ecx, dx
	mov dword ptr [rsp + 108], ebx
	cwde
	lea rdi, [rsp + 32]
	xor esi, esi
	sub ebx, ecx
	sub eax, r15d
	mov dword ptr [rsp + 152], ebx
	mov ebx, r15d
	mov dword ptr [rsp + 156], eax
	mov rdx, rbx
	call qword ptr [rip + memset_ptr]
	mov rax, rbx
	mov dl, 1
	xor ecx, ecx
	mov byte ptr [rsp + rbx + 31], 1
	mov qword ptr [rsp], rbx
	mov qword ptr [rsp + 160], r15
	neg rax
	jmp .L749c3
	nop dword ptr [rax]
.L749a0:
	mov ecx, dword ptr [rsp + 72]
	mov r15, qword ptr [rsp + 160]
	add dl, dl
	and r12b, 29
	xor r12b, dl
	mov edx, r12d
	inc ecx
	cmp ecx, r15d
	je .L74af1
.L749c3:
	movzx r12d, dl
	mov edi, 1
	mov dword ptr [rsp + 72], ecx
	mov r8d, r12d
	mov r9d, r12d
	mov r10d, r12d
	mov r11d, r12d
	mov esi, r12d
	mov ebx, r12d
	sar r12b, 7
	and r8d, 2
	and r9d, 4
	and r10d, 8
	and r11d, 16
	and esi, 32
	and ebx, 64
	jmp .L74a0e
	.byte 0x66,0x90
.L74a00:
	lea rcx, [rax + rdi + 1]
	inc rdi
	cmp rcx, 1
	je .L749a0
.L74a0e:
	movzx r14d, byte ptr [rsp + rdi + 31]
	mov r13d, r12d
	and r13b, r14b
	mov r15d, r14d
	lea ecx, [r13 + r13]
	sar r13b, 7
	and r13b, 29
	test ebx, ebx
	cmove r15d, ebx
	xor r15b, cl
	mov ecx, r14d
	xor r13b, r15b
	sar r15b, 7
	add r13b, r13b
	and r15b, 29
	test esi, esi
	cmove ecx, esi
	xor cl, r13b
	mov r13d, r14d
	xor r15b, cl
	sar cl, 7
	add r15b, r15b
	and cl, 29
	test r11d, r11d
	cmove r13d, r11d
	xor r13b, r15b
	mov r15d, r14d
	xor cl, r13b
	sar r13b, 7
	add cl, cl
	and r13b, 29
	test r10d, r10d
	cmove r15d, r10d
	xor r15b, cl
	mov ecx, r14d
	xor r13b, r15b
	sar r15b, 7
	add r13b, r13b
	and r15b, 29
	test r9d, r9d
	cmove ecx, r9d
	xor cl, r13b
	mov r13d, r14d
	xor r15b, cl
	sar cl, 7
	add r15b, r15b
	and cl, 29
	test r8d, r8d
	cmove r13d, r8d
	xor r13b, r15b
	mov r15d, 0
	xor cl, r13b
	sar r13b, 7
	add cl, cl
	and r13b, 29
	test dl, 1
	cmove r14d, r15d
	xor r14b, cl
	xor r14b, r13b
	mov byte ptr [rsp + rdi + 31], r14b
	cmp rdi, qword ptr [rsp]
	jae .L74a00
	xor r14b, byte ptr [rsp + rdi + 32]
	mov byte ptr [rsp + rdi + 31], r14b
	jmp .L74a00
.L74af1:
	mov r14d, dword ptr [rsp + 108]
	mov r12d, dword ptr [rsp + 152]
	mov rdx, qword ptr [rsp]
	test r14b, r14b
	jle .L7521a
	mov eax, dword ptr [rsp + 80]
	mov rsi, qword ptr [rbp + 24]
	mov rcx, qword ptr [rbp + 32]
	mov r11d, edx
	movsx r10, r14w
	movsxd r8, dword ptr [rsp + 88]
	mov r9d, dword ptr [rsp + 156]
	and r11d, 24
	mov qword ptr [rsp + 184], r10
	mov qword ptr [rsp + 136], r11
	mov qword ptr [rsp + 144], rax
	mov rax, rsi
	lea r13, [rcx + r8 + 1]
	lea rbx, [rcx + r8]
	mov qword ptr [rsp + 88], rcx
	mov qword ptr [rsp + 240], r9
	sub rax, rcx
	cmp r15b, 8
	mov qword ptr [rsp + 208], r13
	mov qword ptr [rsp + 248], rax
	setb al
	cmp r14b, 1
	setne dil
	or dil, al
	mov eax, edx
	and eax, 2147483520
	mov byte ptr [rsp + 71], dil
	lea rdi, [rsi + r8 + 96]
	mov qword ptr [rsp + 168], rax
	imul rax, r10
	mov qword ptr [rsp + 224], rax
	lea rax, [rsi + r8]
	mov rsi, r8
	xor r8d, r8d
.L74bb4:
	mov r14d, r12d
	xor r12d, r12d
	mov qword ptr [rsp + 192], rdi
	mov qword ptr [rsp + 112], rsi
	mov rdi, rbx
	mov qword ptr [rsp + 200], rax
	mov qword ptr [rsp + 128], r8
	cmp r8d, r14d
	setge r12b
	xor esi, esi
	vzeroupper
	call qword ptr [rip + memset_ptr]
	add r12d, dword ptr [rsp + 156]
	mov rsi, qword ptr [rbp + 24]
	mov rdi, qword ptr [rsp + 88]
	mov dword ptr [rsp + 288], r12d
	mov r12d, r14d
	mov r14d, dword ptr [rsp + 108]
	jle .L74f65
	mov r8d, dword ptr [rsp + 288]
	xor eax, eax
	mov qword ptr [rsp + 80], r8
	jmp .L74c5b
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L74c30:
	mov rax, qword ptr [rsp + 72]
	mov r8, qword ptr [rsp + 80]
	mov r15, qword ptr [rsp + 160]
	mov r13, qword ptr [rsp + 208]
	mov rdi, qword ptr [rsp + 88]
	inc rax
	cmp rax, r8
	je .L74f10
.L74c5b:
	mov r14, qword ptr [rsp + 144]
	movzx r12d, byte ptr [rbx]
	xor r12b, byte ptr [rdi + rax]
	mov rdi, rbx
	mov rsi, r13
	mov qword ptr [rsp + 72], rax
	mov rdx, r14
	call qword ptr [rip + memmove_ptr]
	mov byte ptr [rbx + r14], 0
	cmp r15b, 8
	jae .L74ca0
	mov r13, qword ptr [rsp]
	xor eax, eax
	jmp .L74e0c
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L74ca0:
	vmovdqa xmm10, xmmword ptr [rip + qr_code_block_ab9140]
	cmp r15b, 31
	ja .L750f0
	mov r13, qword ptr [rsp]
	mov rcx, qword ptr [rsp + 136]
	xor eax, eax
	jmp .L74d77
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L74cd0:
	vpaddb xmm9, xmm2, xmm2
	vpcmpgtb xmm2, xmm1, xmm2
	vpxor xmm3, xmm9, xmm3
	vpand xmm2, xmm10, xmm2
	vpxor xmm2, xmm3, xmm2
	vpcmpgtb xmm3, xmm1, xmm3
	vpaddb xmm2, xmm2, xmm2
	vpand xmm3, xmm10, xmm3
	vpxor xmm2, xmm2, xmm4
	vmovq xmm4, qword ptr [rbx + rax]
	vpxor xmm3, xmm2, xmm3
	vpcmpgtb xmm2, xmm1, xmm2
	vpaddb xmm3, xmm3, xmm3
	vpand xmm2, xmm10, xmm2
	vpxor xmm3, xmm3, xmm5
	vpxor xmm2, xmm3, xmm2
	vpcmpgtb xmm3, xmm1, xmm3
	vpaddb xmm2, xmm2, xmm2
	vpand xmm3, xmm10, xmm3
	vpxor xmm2, xmm2, xmm6
	vpxor xmm3, xmm2, xmm3
	vpcmpgtb xmm2, xmm1, xmm2
	vpaddb xmm3, xmm3, xmm3
	vpand xmm2, xmm10, xmm2
	vpxor xmm0, xmm4, xmm0
	vpxor xmm3, xmm3, xmm7
	vpxor xmm2, xmm3, xmm2
	vpcmpgtb xmm3, xmm1, xmm3
	vpaddb xmm2, xmm2, xmm2
	vpand xmm3, xmm10, xmm3
	vpxor xmm2, xmm8, xmm2
	vpxor xmm3, xmm2, xmm3
	vpcmpgtb xmm1, xmm1, xmm2
	vpaddb xmm3, xmm3, xmm3
	vpand xmm1, xmm10, xmm1
	vpxor xmm0, xmm0, xmm3
	vpxor xmm0, xmm0, xmm1
	vmovq qword ptr [rbx + rax], xmm0
	add rax, 8
	cmp rcx, rax
	je .L74e00
.L74d77:
	vmovq xmm0, qword ptr [rsp + rax + 32]
	vpxor xmm1, xmm1, xmm1
	vmovdqa xmm2, xmm0
	test r12b, r12b
	js .L74d8e
	vpxor xmm2, xmm2, xmm2
.L74d8e:
	vpxor xmm3, xmm3, xmm3
	test r12b, 64
	je .L74d9c
	vmovdqa xmm3, xmm0
.L74d9c:
	vpxor xmm4, xmm4, xmm4
	test r12b, 32
	je .L74daa
	vmovdqa xmm4, xmm0
.L74daa:
	vpxor xmm5, xmm5, xmm5
	test r12b, 16
	je .L74db8
	vmovdqa xmm5, xmm0
.L74db8:
	vpxor xmm6, xmm6, xmm6
	test r12b, 8
	je .L74dc6
	vmovdqa xmm6, xmm0
.L74dc6:
	vpxor xmm7, xmm7, xmm7
	test r12b, 4
	je .L74dd4
	vmovdqa xmm7, xmm0
.L74dd4:
	vpxor xmm8, xmm8, xmm8
	test r12b, 2
	je .L74de3
	vmovdqa xmm8, xmm0
.L74de3:
	test r12b, 1
	jne .L74cd0
	vpxor xmm0, xmm0, xmm0
	jmp .L74cd0
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L74e00:
	mov rax, rcx
	cmp ecx, r13d
	je .L74c30
.L74e0c:
	movzx ecx, r12b
.L74e10:
	movzx edi, byte ptr [rsp + rax + 32]
	mov r14d, r12d
	mov r11d, ecx
	mov edx, ecx
	mov esi, ecx
	mov r8d, ecx
	mov r9d, ecx
	mov r10d, ecx
	sar r14b, 7
	and r11d, 64
	and edx, 2
	and esi, 4
	and r8d, 8
	and r9d, 16
	and r10d, 32
	and r14b, dil
	lea r15d, [r14 + r14]
	sar r14b, 7
	and r14b, 29
	test r11d, r11d
	cmovne r11d, edi
	xor r11b, r15b
	xor r14b, r11b
	sar r11b, 7
	add r14b, r14b
	and r11b, 29
	test r10d, r10d
	cmovne r10d, edi
	xor r10b, r14b
	xor r11b, r10b
	sar r10b, 7
	add r11b, r11b
	and r10b, 29
	test r9d, r9d
	cmovne r9d, edi
	xor r9b, r11b
	xor r10b, r9b
	sar r9b, 7
	add r10b, r10b
	and r9b, 29
	test r8d, r8d
	cmovne r8d, edi
	xor r8b, r10b
	xor r9b, r8b
	sar r8b, 7
	add r9b, r9b
	and r8b, 29
	test esi, esi
	cmovne esi, edi
	xor sil, r9b
	xor r8b, sil
	sar sil, 7
	add r8b, r8b
	and sil, 29
	test edx, edx
	cmovne edx, edi
	xor dl, r8b
	xor r8d, r8d
	xor sil, dl
	sar dl, 7
	add sil, sil
	and dl, 29
	test r12b, 1
	cmove edi, r8d
	xor dil, byte ptr [rbx + rax]
	xor dil, sil
	xor dil, dl
	mov byte ptr [rbx + rax], dil
	inc rax
	cmp r13, rax
	jne .L74e10
	jmp .L74c30
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L74f10:
	mov rsi, qword ptr [rbp + 24]
	mov r14d, dword ptr [rsp + 108]
	mov r12d, dword ptr [rsp + 152]
	mov r9, qword ptr [rsp + 240]
	xor eax, eax
	mov rcx, qword ptr [rsp + 128]
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L74f40:
	cmp r9, rax
	mov edx, 0
	movzx r10d, byte ptr [rdi + rax]
	cmove edx, r12d
	inc rax
	sub ecx, edx
	movsxd rcx, ecx
	mov byte ptr [rsi + rcx], r10b
	add ecx, r14d
	cmp r8, rax
	jne .L74f40
.L74f65:
	mov rax, qword ptr [rsp + 248]
	mov r8, qword ptr [rsp + 128]
	add rax, r8
	cmp rax, 128
	setb al
	or al, byte ptr [rsp + 71]
	je .L74fb0
	mov rax, qword ptr [rsp + 112]
	mov rdx, qword ptr [rsp]
	mov r10, qword ptr [rsp + 184]
	mov rdi, qword ptr [rsp + 192]
	xor ecx, ecx
	jmp .L75089
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L74fb0:
	mov rdx, qword ptr [rsp]
	mov r11, qword ptr [rsp + 136]
	mov rdi, qword ptr [rsp + 192]
	test r15b, r15b
	js .L74fd5
	mov r10, qword ptr [rsp + 184]
	xor ecx, ecx
	jmp .L75041
.L74fd5:
	mov r10, qword ptr [rsp + 184]
	mov rcx, qword ptr [rsp + 168]
	xor eax, eax
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L74ff0:
	vmovdqu ymm0, ymmword ptr [r13 + rax - 1]
	vmovdqu ymm1, ymmword ptr [r13 + rax + 31]
	vmovdqu ymm2, ymmword ptr [r13 + rax + 63]
	vmovdqu ymm3, ymmword ptr [r13 + rax + 95]
	vmovdqu ymmword ptr [rdi + rax - 96], ymm0
	vmovdqu ymmword ptr [rdi + rax - 64], ymm1
	vmovdqu ymmword ptr [rdi + rax - 32], ymm2
	vmovdqu ymmword ptr [rdi + rax], ymm3
	sub rax, -128
	cmp rcx, rax
	jne .L74ff0
	cmp ecx, edx
	je .L750a2
	mov rcx, qword ptr [rsp + 168]
	test dl, 120
	je .L750d6
.L75041:
	mov rax, qword ptr [rsp + 112]
	mov r8, qword ptr [rsp + 200]
	add rax, r11
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L75060:
	mov rdi, qword ptr [rbx + rcx]
	mov qword ptr [r8 + rcx], rdi
	add rcx, 8
	cmp r11, rcx
	jne .L75060
	mov rdi, qword ptr [rsp + 192]
	mov r8, qword ptr [rsp + 128]
	mov rcx, r11
	cmp r11d, edx
	je .L750a2
.L75089:
	add rax, rsi
	.byte 0x0f,0x1f,0x40,0x00
.L75090:
	movzx esi, byte ptr [rbx + rcx]
	inc rcx
	mov byte ptr [rax], sil
	add rax, r10
	cmp rdx, rcx
	jne .L75090
.L750a2:
	movsxd rax, dword ptr [rsp + 288]
	mov rsi, qword ptr [rsp + 112]
	inc r8
	inc rdi
	add qword ptr [rsp + 88], rax
	mov rax, qword ptr [rsp + 200]
	inc rsi
	inc rax
	cmp r8d, r14d
	jne .L74bb4
	jmp .L7521a
.L750d6:
	mov rax, qword ptr [rsp + 224]
	mov rcx, qword ptr [rsp + 112]
	add rax, rcx
	mov rcx, qword ptr [rsp + 168]
	jmp .L75089
.L750f0:
	vmovdqa ymm0, ymmword ptr [rip + qr_code_block_ae9600]
	xor eax, eax
	jmp .L7519a
	nop
.L75100:
	vpaddb ymm10, ymm3, ymm3
	vpcmpgtb ymm3, ymm2, ymm3
	vpxor ymm1, ymm1, ymmword ptr [rbx + rax]
	vpxor ymm4, ymm10, ymm4
	vpand ymm3, ymm3, ymm0
	vpxor ymm3, ymm4, ymm3
	vpcmpgtb ymm4, ymm2, ymm4
	vpaddb ymm3, ymm3, ymm3
	vpand ymm4, ymm4, ymm0
	vpxor ymm3, ymm3, ymm5
	vpxor ymm4, ymm3, ymm4
	vpcmpgtb ymm3, ymm2, ymm3
	vpaddb ymm4, ymm4, ymm4
	vpand ymm3, ymm3, ymm0
	vpxor ymm4, ymm4, ymm6
	vpxor ymm3, ymm4, ymm3
	vpcmpgtb ymm4, ymm2, ymm4
	vpaddb ymm3, ymm3, ymm3
	vpand ymm4, ymm4, ymm0
	vpxor ymm3, ymm3, ymm7
	vpxor ymm4, ymm3, ymm4
	vpcmpgtb ymm3, ymm2, ymm3
	vpaddb ymm4, ymm4, ymm4
	vpand ymm3, ymm3, ymm0
	vpxor ymm4, ymm8, ymm4
	vpxor ymm3, ymm4, ymm3
	vpcmpgtb ymm4, ymm2, ymm4
	vpaddb ymm3, ymm3, ymm3
	vpand ymm4, ymm4, ymm0
	vpxor ymm3, ymm9, ymm3
	vpxor ymm4, ymm3, ymm4
	vpcmpgtb ymm2, ymm2, ymm3
	vpaddb ymm4, ymm4, ymm4
	vpand ymm2, ymm2, ymm0
	vpxor ymm1, ymm1, ymm4
	vpxor ymm1, ymm1, ymm2
	vmovdqu ymmword ptr [rbx + rax], ymm1
	add rax, 32
.L7519a:
	vmovdqu ymm1, ymmword ptr [rsp + rax + 32]
	vpxor xmm2, xmm2, xmm2
	vmovdqa ymm3, ymm1
	test r12b, r12b
	js .L751b1
	vpxor xmm3, xmm3, xmm3
.L751b1:
	vpxor xmm4, xmm4, xmm4
	test r12b, 64
	je .L751bf
	vmovdqa ymm4, ymm1
.L751bf:
	vpxor xmm5, xmm5, xmm5
	test r12b, 32
	je .L751cd
	vmovdqa ymm5, ymm1
.L751cd:
	vpxor xmm6, xmm6, xmm6
	test r12b, 16
	je .L751db
	vmovdqa ymm6, ymm1
.L751db:
	vpxor xmm7, xmm7, xmm7
	test r12b, 8
	je .L751e9
	vmovdqa ymm7, ymm1
.L751e9:
	vpxor xmm8, xmm8, xmm8
	test r12b, 4
	je .L751f8
	vmovdqa ymm8, ymm1
.L751f8:
	vpxor xmm9, xmm9, xmm9
	test r12b, 2
	je .L75207
	vmovdqa ymm9, ymm1
.L75207:
	test r12b, 1
	jne .L75100
	vpxor xmm1, xmm1, xmm1
	jmp .L75100
.L7521a:
	mov rbx, qword ptr [rsp + 8]
	mov r13, qword ptr [rbp + 32]
	mov edi, ebx
	mov rsi, r13
	vzeroupper
	call initializeFunctionModules_77400
	cmp ebx, 2
	jb .L75273
	lea eax, [rbx + 8*rbx]
	mov ecx, ebx
	mov rdx, qword ptr [rsp + 232]
	lea eax, [rbx + 4*rax]
	shr eax, 8
	sub cl, al
	shr cl
	add cl, al
	shr cl, 2
	add cl, 2
	movzx eax, cl
	imul ecx, eax, -25
	add ecx, 10
	imul ecx, eax
	cmp ebx, 7
	lea eax, [rdx + rcx + 83]
	lea ecx, [rdx + rcx + 119]
	cmovae ecx, eax
	mov qword ptr [rsp + 16], rcx
.L75273:
	mov rax, qword ptr [rsp + 16]
	add eax, 4294967088
	cmp eax, 29441
	jae .L769ce
	movzx ecx, byte ptr [r13]
	lea eax, [rcx - 21]
	cmp al, -99
	jae .L768fc
	mov rax, qword ptr [rsp + 16]
	mov qword ptr [rsp], rcx
	movzx ecx, cl
	lea edx, [rcx - 1]
	mov r9d, edx
	mov dword ptr [rsp + 72], edx
	and eax, 32760
	mov qword ptr [rsp + 16], rax
	xor eax, eax
	jmp .L752ca
	.byte 0x0f,0x1f,0x40,0x00
.L752c0:
	sub r9d, 2
	jle .L75422
.L752ca:
	cmp r9d, 6
	mov edx, 5
	cmove r9d, edx
	cmp r9d, ecx
	jae .L767ec
	mov r14d, dword ptr [rsp + 72]
	lea r10d, [r9 + 1]
	lea r11d, [r9 - 1]
	xor ebx, ebx
	jmp .L7530c
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L75300:
	mov r13, qword ptr [rbp + 32]
.L75304:
	inc ebx
	add r14d, -1
	jae .L752c0
.L7530c:
	test r10b, 2
	mov r12d, ebx
	cmove r12d, r14d
	cmp r12d, ecx
	jae .L767ec
	imul r12d, ecx
	lea edx, [r12 + r9]
	mov r15d, edx
	mov edi, edx
	shr r15d, 3
	and edi, 7
	movzx r13d, byte ptr [r13 + r15 + 1]
	bt r13d, edi
	jb .L753a0
	cmp eax, dword ptr [rsp + 16]
	jge .L753a0
	and dl, 7
	mov esi, 1
	mov edi, eax
	shlx edx, esi, edx
	mov rsi, qword ptr [rbp + 24]
	sar edi, 3
	movsxd rdi, edi
	mov r8d, edx
	not r8b
	and r8b, r13b
	or r13b, dl
	movzx edi, byte ptr [rsi + rdi]
	mov esi, eax
	movzx edx, r13b
	not sil
	movzx esi, sil
	and esi, 7
	bt edi, esi
	movzx esi, r8b
	cmovb esi, edx
	mov rdx, qword ptr [rbp + 32]
	inc eax
	mov byte ptr [rdx + r15 + 1], sil
	jmp .L753a4
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L753a0:
	mov rdx, qword ptr [rbp + 32]
.L753a4:
	add r12d, r11d
	mov r15d, r12d
	shr r15d, 3
	movzx r13d, byte ptr [rdx + r15 + 1]
	mov edx, r12d
	and edx, 7
	bt r13d, edx
	jb .L75300
	cmp eax, dword ptr [rsp + 16]
	jge .L75300
	mov rdi, qword ptr [rbp + 24]
	mov esi, eax
	and r12b, 7
	mov edx, 1
	sar esi, 3
	shlx edx, edx, r12d
	movsxd rsi, esi
	mov r8d, edx
	not r8b
	movzx esi, byte ptr [rdi + rsi]
	mov edi, eax
	and r8b, r13b
	or r13b, dl
	not dil
	movzx edx, r13b
	mov r13, qword ptr [rbp + 32]
	movzx edi, dil
	and edi, 7
	bt esi, edi
	movzx esi, r8b
	cmovb esi, edx
	inc eax
	mov byte ptr [r13 + r15 + 1], sil
	jmp .L75304
.L75422:
	cmp eax, dword ptr [rsp + 16]
	jne .L76a9a
	lea r8d, [8*rcx]
	lea edx, [rcx + rcx]
	lea eax, [rcx - 7]
	mov r9d, 7
	mov r10d, 1
	sub r8d, ecx
	lea edi, [rdx + 2*rdx]
	add r8d, 6
.L75450:
	mov r11d, r8d
	mov esi, r8d
	add r8d, edx
	and r11b, 7
	shr esi, 3
	shlx r11d, r10d, r11d
	not r11b
	and byte ptr [r13 + rsi + 1], r11b
	lea esi, [rdi + r9]
	add r9d, 2
	mov r11d, esi
	and sil, 7
	shlx esi, r10d, esi
	shr r11d, 3
	not sil
	and byte ptr [r13 + r11 + 1], sil
	cmp r9d, eax
	jl .L75450
	lea esi, [rcx - 8]
	mov r9d, ecx
	lea edx, [rcx - 4]
	mov r10d, 4294967292
	mov r11d, 4294967289
	mov ebx, 1
	mov r8d, esi
	neg r9d
	mov qword ptr [rsp + 16], rdx
	mov dword ptr [rsp + 72], esi
	imul r8d, ecx
	jmp .L754ea
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L754d0:
	mov r13, qword ptr [rbp + 32]
	inc r10d
	add r11d, ecx
	add r8d, ecx
	add r9d, ecx
	cmp r10d, 5
	je .L7561a
.L754ea:
	cmp byte ptr [rsp], 8
	mov r14d, r10d
	lea r12d, [r10 + 3]
	setae sil
	neg r14d
	cmovs r14d, r10d
	cmp r12d, ecx
	setb dil
	cmp r14d, 5
	setb r15b
	and r15b, dil
	test r15b, sil
	je .L75537
	mov esi, r12d
	imul esi, ecx
	add esi, dword ptr [rsp + 72]
	mov edi, esi
	and sil, 7
	shlx esi, ebx, esi
	shr edi, 3
	not sil
	and byte ptr [r13 + rdi + 1], sil
.L75537:
	mov rdx, qword ptr [rsp + 16]
	xor edi, edi
	lea r13d, [r10 + rdx]
	jmp .L7555b
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L75550:
	inc edi
	cmp edi, 8
	je .L754d0
.L7555b:
	lea esi, [rdi - 3]
	mov r15d, esi
	neg r15d
	cmovs r15d, esi
	cmp r14d, r15d
	cmova r15d, r14d
	cmp r15d, 4
	je .L7557b
	cmp r15d, 2
	jne .L75550
.L7557b:
	cmp r12d, ecx
	setae sil
	cmp edi, ecx
	setae r15b
	or r15b, sil
	jne .L755ad
	lea esi, [r9 + rdi]
	mov rdx, qword ptr [rbp + 32]
	mov r15d, esi
	and sil, 7
	shlx esi, ebx, esi
	shr r15d, 3
	not sil
	and byte ptr [rdx + r15 + 1], sil
.L755ad:
	mov r15d, eax
	add r15d, edi
	js .L755df
	cmp r12d, ecx
	jae .L755df
	cmp r15d, ecx
	jae .L755df
	lea esi, [r11 + rdi]
	mov rdx, qword ptr [rbp + 32]
	mov r15d, esi
	and sil, 7
	shlx esi, ebx, esi
	shr r15d, 3
	not sil
	and byte ptr [rdx + r15 + 1], sil
.L755df:
	cmp edi, ecx
	setae sil
	cmp r13d, ecx
	setae r15b
	or r15b, sil
	jne .L75550
	lea esi, [r8 + rdi]
	mov rdx, qword ptr [rbp + 32]
	mov r15d, esi
	and sil, 7
	shlx esi, ebx, esi
	shr r15d, 3
	not sil
	and byte ptr [rdx + r15 + 1], sil
	jmp .L75550
.L7561a:
	cmp dword ptr [rsp + 8], 1
	je .L75aa1
	imul rax, qword ptr [rsp + 176], 613566757
	mov r11, qword ptr [rsp + 8]
	mov esi, r11d
	shr rax, 32
	sub esi, eax
	shr esi
	add esi, eax
	mov eax, esi
	and esi, -4
	shr eax, 2
	add esi, 4
	lea edx, [rax + 1]
	lea edi, [rax + 2]
	lea r8, [rax + 2]
	mov qword ptr [rsp + 72], rdx
	lea edx, [rax + 2*rax]
	mov eax, dword ptr [rsp + 256]
	add eax, edx
	xor edx, edx
	div esi
	mov edx, dword ptr [rsp + 96]
	add al, al
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L75680:
	mov byte ptr [rsp + r8 + 31], dl
	dec r8
	sub dl, al
	cmp r8, 1
	ja .L75680
	mov eax, edi
	xor r9d, r9d
	mov r8d, 1
	mov byte ptr [rsp + 32], 6
	mov qword ptr [rsp + 96], rax
	imul rax, qword ptr [rsp + 176], 613566757
	shr rax, 32
	sub r11d, eax
	shr r11d
	add r11d, eax
	shr r11d, 2
	lea r10, [r11 + 2]
	inc r11
	mov qword ptr [rsp + 16], r10
	jmp .L756de
.L756d0:
	inc r9
	cmp r9, qword ptr [rsp + 96]
	je .L7588c
.L756de:
	mov rdi, r9
	xor rdi, qword ptr [rsp + 72]
	xor ebx, ebx
	jmp .L756f8
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L756f0:
	inc rbx
	cmp r10, rbx
	je .L756d0
.L756f8:
	mov eax, ebx
	or eax, r9d
	je .L756f0
	mov rsi, r11
	mov rax, rdi
	xor rsi, rbx
	or rax, rbx
	sete al
	or rsi, r9
	je .L756f0
	test al, al
	jne .L756f0
	movzx eax, byte ptr [rsp + rbx + 32]
	movzx r14d, al
	lea r15d, [r14 - 1]
	cmp r15d, ecx
	jae .L7680e
	movzx r12d, byte ptr [rsp + r9 + 32]
	test r12d, r12d
	je .L7680e
	lea r13d, [r12 - 1]
	cmp r13d, ecx
	jae .L7680e
	imul r15d, ecx
	mov rdx, qword ptr [rbp + 32]
	mov r10, rdi
	lea esi, [r15 + r13]
	mov edi, esi
	and sil, 7
	shlx esi, r8d, esi
	shr edi, 3
	not sil
	and byte ptr [rdx + rdi + 1], sil
	cmp r12b, byte ptr [rsp]
	jae .L7680e
	lea esi, [r15 + r12]
	mov edi, esi
	and sil, 7
	shlx esi, r8d, esi
	shr edi, 3
	not sil
	and byte ptr [rdx + rdi + 1], sil
	lea edi, [r12 + 1]
	cmp edi, ecx
	jae .L7680e
	add r15d, edi
	mov esi, r15d
	and r15b, 7
	shlx r15d, r8d, r15d
	shr esi, 3
	not r15b
	and byte ptr [rdx + rsi + 1], r15b
	cmp al, byte ptr [rsp]
	jae .L7680e
	mov eax, r14d
	mov r8d, 1
	inc r14d
	imul eax, ecx
	lea esi, [rax + r13]
	mov r15d, esi
	and sil, 7
	shlx esi, r8d, esi
	shr r15d, 3
	not sil
	and byte ptr [rdx + r15 + 1], sil
	lea esi, [rax + r12]
	add eax, edi
	mov r15d, esi
	and sil, 7
	shr r15d, 3
	shlx esi, r8d, esi
	or byte ptr [rdx + r15 + 1], sil
	mov esi, eax
	and al, 7
	shlx eax, r8d, eax
	shr esi, 3
	not al
	and byte ptr [rdx + rsi + 1], al
	cmp r14d, ecx
	jae .L7680e
	imul r14d, ecx
	mov edx, 1
	add r13d, r14d
	add r12d, r14d
	add r14d, edi
	mov rdi, r10
	mov r10, qword ptr [rsp + 16]
	mov eax, r13d
	and r13b, 7
	shlx esi, edx, r13d
	mov r13, qword ptr [rbp + 32]
	shr eax, 3
	not sil
	and byte ptr [r13 + rax + 1], sil
	mov eax, r12d
	and r12b, 7
	shlx esi, edx, r12d
	shr eax, 3
	not sil
	and byte ptr [r13 + rax + 1], sil
	mov eax, r14d
	and r14b, 7
	shlx esi, edx, r14d
	shr eax, 3
	not sil
	and byte ptr [r13 + rax + 1], sil
	jmp .L756f0
.L7588c:
	cmp dword ptr [rsp + 8], 7
	jb .L75aa1
	mov rdx, qword ptr [rsp + 8]
	mov eax, edx
	shr edx, 5
	imul edx, edx, 7973
	shl eax, 7
	xor edx, eax
	lea eax, [rdx + rdx]
	shr edx, 11
	imul edx, edx, 7973
	xor edx, eax
	lea eax, [rdx + rdx]
	shr edx, 11
	imul edx, edx, 7973
	xor edx, eax
	lea eax, [rdx + rdx]
	shr edx, 11
	imul edx, edx, 7973
	xor edx, eax
	lea eax, [rdx + rdx]
	shr edx, 11
	imul edx, edx, 7973
	xor edx, eax
	lea esi, [rdx + rdx]
	shr edx, 11
	imul eax, edx, 7973
	xor eax, esi
	mov rsi, qword ptr [rsp + 176]
	shl rsi, 12
	or rax, rsi
	cmp rax, 262144
	jae .L76ade
	cmp byte ptr [rsp], 11
	jb .L7680e
	lea edx, [rcx - 11]
	lea edi, [rcx - 10]
	lea r8d, [rcx - 9]
	xor r9d, r9d
	mov r10d, 1
	mov esi, edx
	imul edi, ecx
	imul r8d, ecx
	imul esi, ecx
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L75940:
	mov r11d, edx
	mov ebx, edx
	shr r11d, 3
	and bl, 7
	movzx r14d, byte ptr [r13 + r11 + 1]
	shlx ebx, r10d, ebx
	mov r15d, ebx
	not r15b
	and r15b, r14b
	or r14b, bl
	test al, 1
	movzx ebx, r14b
	movzx r14d, r15b
	cmovne r14d, ebx
	mov byte ptr [r13 + r11 + 1], r14b
	lea r11d, [rsi + r9]
	mov ebx, r11d
	and r11b, 7
	shr ebx, 3
	shlx r11d, r10d, r11d
	movzx r14d, byte ptr [r13 + rbx + 1]
	mov r15d, r11d
	not r15b
	and r15b, r14b
	or r14b, r11b
	test al, 1
	movzx r11d, r15b
	movzx r14d, r14b
	cmove r14d, r11d
	lea r11d, [rdx + 1]
	mov byte ptr [r13 + rbx + 1], r14b
	mov ebx, r11d
	and r11b, 7
	shr ebx, 3
	shlx r11d, r10d, r11d
	movzx r14d, byte ptr [r13 + rbx + 1]
	mov r15d, r11d
	not r15b
	and r15b, r14b
	or r14b, r11b
	test al, 2
	movzx r11d, r15b
	movzx r14d, r14b
	cmove r14d, r11d
	lea r11d, [rdi + r9]
	mov byte ptr [r13 + rbx + 1], r14b
	mov ebx, r11d
	and r11b, 7
	shr ebx, 3
	shlx r11d, r10d, r11d
	movzx r14d, byte ptr [r13 + rbx + 1]
	mov r15d, r11d
	not r15b
	and r15b, r14b
	or r14b, r11b
	test al, 2
	movzx r11d, r15b
	movzx r14d, r14b
	cmove r14d, r11d
	lea r11d, [rdx + 2]
	mov byte ptr [r13 + rbx + 1], r14b
	mov ebx, r11d
	and r11b, 7
	shr ebx, 3
	shlx r11d, r10d, r11d
	movzx r14d, byte ptr [r13 + rbx + 1]
	mov r15d, r11d
	not r15b
	and r15b, r14b
	or r14b, r11b
	test al, 4
	movzx r11d, r15b
	movzx r14d, r14b
	cmove r14d, r11d
	lea r11d, [r8 + r9]
	mov byte ptr [r13 + rbx + 1], r14b
	mov ebx, r11d
	and r11b, 7
	shr ebx, 3
	shlx r11d, r10d, r11d
	movzx r14d, byte ptr [r13 + rbx + 1]
	mov r15d, r11d
	not r15b
	and r15b, r14b
	or r14b, r11b
	test al, 4
	movzx r11d, r15b
	movzx r14d, r14b
	cmove r14d, r11d
	shr rax, 3
	inc r9d
	add edx, ecx
	mov byte ptr [r13 + rbx + 1], r14b
	cmp r9d, 6
	jne .L75940
.L75aa1:
	mov rbx, qword ptr [rbp + 24]
	mov rdi, qword ptr [rsp + 8]
	mov rsi, rbx
	call initializeFunctionModules_77400
	cmp dword ptr [rsp + 120], -1
	jne .L7678c
	vpbroadcastd ymm0, dword ptr [rip + qr_code_int_aedad4]
	vpbroadcastd ymm1, dword ptr [rip + int_aedf08]
	mov eax, 4294967295
	lea r15, [rsp + 36]
	movabs r14, 9223372036854775807
	xor r12d, r12d
	mov qword ptr [rsp + 120], rax
	vmovdqa ymmword ptr [rsp + 288], ymm0
	vmovdqa ymmword ptr [rsp + 256], ymm1
	nop dword ptr [rax]
.L75b00:
	mov rdi, rbx
	mov rsi, r13
	mov edx, r12d
	mov qword ptr [rsp + 128], r14
	vzeroupper
	call applyMask_780a0
	mov edi, dword ptr [rsp + 28]
	mov esi, r12d
	mov rdx, r13
	mov qword ptr [rsp + 112], r12
	call drawFormatBits_78360
	movzx ebx, byte ptr [r13]
	lea eax, [rbx - 21]
	cmp al, -99
	jae .L768fc
	vmovdqa ymm14, ymmword ptr [rip + block_ae9080]
	vmovdqa ymm15, ymmword ptr [rsp + 288]
	vmovdqa ymm10, ymmword ptr [rsp + 256]
	lea eax, [rbx + 2*rbx]
	xor ecx, ecx
	xor r12d, r12d
	xor edi, edi
	vpxor xmm1, xmm1, xmm1
	mov r14d, 1
	mov qword ptr [rsp], rbx
	jmp .L75b9f
.L75b71:
	xor esi, esi
	cmp r11d, r8d
	setge sil
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L75b80:
	movzx ecx, cl
	inc edi
	add rcx, rsi
	lea rcx, [rcx + 4*rcx]
	lea r12, [r12 + 8*rcx]
	mov rcx, qword ptr [rsp + 16]
	add ecx, ebx
	cmp edi, ebx
	je .L75e10
.L75b9f:
	mov r10d, ebx
	mov r9d, ecx
	xor r11d, r11d
	xor ebx, ebx
	xor r8d, r8d
	vmovdqu xmmword ptr [rsp + 44], xmm1
	vmovdqa xmmword ptr [rsp + 32], xmm1
	mov qword ptr [rsp + 16], rcx
	jmp .L75bf8
.L75bc0:
	xor esi, esi
	cmp r8d, r11d
	setge sil
.L75bc9:
	mov r14d, 1
.L75bcf:
	movzx ecx, cl
	add rcx, rsi
	lea rcx, [rcx + 4*rcx]
	lea rdx, [rdx + 8*rcx]
.L75bdd:
	test r12d, r12d
	mov r11d, 1
	mov r12, rdx
	setne bl
.L75bec:
	inc r9d
	dec r10d
	je .L75d20
.L75bf8:
	mov ecx, r9d
	mov esi, r9d
	mov rdx, r12
	shr ecx, 3
	and sil, 7
	movzx ecx, byte ptr [r13 + rcx + 1]
	shlx r12d, r14d, esi
	and r12d, ecx
	setne cl
	xor cl, bl
	test cl, 1
	je .L75ce0
	vmovdqa xmm0, xmmword ptr [rsp + 32]
	test r8d, r8d
	mov r8d, 0
	mov rcx, qword ptr [rsp + 48]
	cmove r8d, dword ptr [rsp]
	mov qword ptr [r15 + 16], rcx
	add r8d, r11d
	vmovdqu xmmword ptr [r15], xmm0
	mov dword ptr [rsp + 32], r8d
	test bl, 1
	jne .L75bdd
	mov r11d, dword ptr [rsp + 36]
	cmp r11d, eax
	jg .L767c7
	xor esi, esi
	mov ecx, 0
	test r11d, r11d
	jle .L75bcf
	cmp dword ptr [rsp + 40], r11d
	jne .L75bcf
	lea ebx, [r11 + 2*r11]
	xor esi, esi
	mov ecx, 0
	cmp dword ptr [rsp + 44], ebx
	jne .L75bcf
	cmp dword ptr [rsp + 48], r11d
	jne .L75bcf
	cmp dword ptr [rsp + 52], r11d
	jne .L75bcf
	mov r14d, dword ptr [rsp + 56]
	lea esi, [4*r11]
	cmp r8d, esi
	setge bl
	cmp r14d, r11d
	setge cl
	and cl, bl
	cmp r14d, esi
	jge .L75bc0
	xor esi, esi
	jmp .L75bc9
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L75ce0:
	lea ecx, [r11 + 1]
	cmp ecx, 5
	je .L75d01
	xor esi, esi
	cmp r11d, 5
	mov r12, rdx
	mov r11d, ecx
	setge sil
	add r12, rsi
	jmp .L75bec
.L75d01:
	mov r12, rdx
	mov r11d, 5
	add r12, 3
	jmp .L75bec
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L75d20:
	cmp bl, 1
	jne .L75d60
	vmovdqa xmm0, xmmword ptr [rsp + 32]
	mov rbx, qword ptr [rsp]
	mov rcx, qword ptr [rsp + 48]
	test r8d, r8d
	mov r8d, 0
	cmove r8d, ebx
	mov qword ptr [r15 + 16], rcx
	add r8d, r11d
	xor r11d, r11d
	vmovdqu xmmword ptr [r15], xmm0
	mov dword ptr [rsp + 32], r8d
	jmp .L75d64
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L75d60:
	mov rbx, qword ptr [rsp]
.L75d64:
	vmovdqa xmm0, xmmword ptr [rsp + 32]
	mov rcx, qword ptr [rsp + 48]
	test r8d, r8d
	mov r9d, 0
	cmove r9d, ebx
	mov qword ptr [r15 + 16], rcx
	vmovdqu xmmword ptr [r15], xmm0
	mov r8d, dword ptr [rsp + 36]
	cmp r8d, eax
	jg .L767c7
	xor esi, esi
	mov ecx, 0
	test r8d, r8d
	jle .L75b80
	cmp dword ptr [rsp + 40], r8d
	jne .L75b80
	lea r10d, [r8 + 2*r8]
	xor esi, esi
	mov ecx, 0
	cmp dword ptr [rsp + 44], r10d
	jne .L75b80
	cmp dword ptr [rsp + 48], r8d
	jne .L75b80
	cmp dword ptr [rsp + 52], r8d
	jne .L75b80
	mov r10d, dword ptr [rsp + 56]
	add r11d, ebx
	lea esi, [4*r8]
	add r11d, r9d
	cmp r11d, esi
	setge r9b
	cmp r10d, r8d
	setge cl
	and cl, r9b
	cmp r10d, esi
	jge .L75b71
	xor esi, esi
	jmp .L75b80
	nop dword ptr [rax]
.L75e10:
	xor edx, edx
	jmp .L75e38
.L75e14:
	xor esi, esi
	cmp r10d, edi
	setge sil
	nop dword ptr [rax]
.L75e20:
	movzx ecx, cl
	inc edx
	add rcx, rsi
	lea rcx, [rcx + 4*rcx]
	lea r12, [r12 + 8*rcx]
	cmp edx, ebx
	je .L76080
.L75e38:
	mov r9d, ebx
	mov r8d, edx
	xor r10d, r10d
	xor ebx, ebx
	xor edi, edi
	vmovdqu xmmword ptr [rsp + 44], xmm1
	vmovdqa xmmword ptr [rsp + 32], xmm1
	jmp .L75e89
.L75e53:
	xor esi, esi
	cmp edi, r10d
	setge sil
.L75e5c:
	mov r14d, 1
.L75e62:
	movzx ecx, cl
	add rcx, rsi
	lea rcx, [rcx + 4*rcx]
	lea r12, [r12 + 8*rcx]
.L75e70:
	test r11d, r11d
	mov r10d, 1
	setne bl
.L75e7c:
	add r8d, dword ptr [rsp]
	dec r9d
	je .L75f90
.L75e89:
	mov ecx, r8d
	mov esi, r8d
	shr ecx, 3
	and sil, 7
	movzx ecx, byte ptr [r13 + rcx + 1]
	shlx r11d, r14d, esi
	and r11d, ecx
	setne cl
	xor cl, bl
	test cl, 1
	je .L75f60
	vmovdqa xmm0, xmmword ptr [rsp + 32]
	test edi, edi
	mov edi, 0
	mov rcx, qword ptr [rsp + 48]
	cmove edi, dword ptr [rsp]
	mov qword ptr [r15 + 16], rcx
	add edi, r10d
	vmovdqu xmmword ptr [r15], xmm0
	mov dword ptr [rsp + 32], edi
	test bl, 1
	jne .L75e70
	mov r10d, dword ptr [rsp + 36]
	cmp r10d, eax
	jg .L767c7
	xor esi, esi
	mov ecx, 0
	test r10d, r10d
	jle .L75e62
	cmp dword ptr [rsp + 40], r10d
	jne .L75e62
	lea ebx, [r10 + 2*r10]
	xor esi, esi
	mov ecx, 0
	cmp dword ptr [rsp + 44], ebx
	jne .L75e62
	cmp dword ptr [rsp + 48], r10d
	jne .L75e62
	cmp dword ptr [rsp + 52], r10d
	jne .L75e62
	mov r14d, dword ptr [rsp + 56]
	lea esi, [4*r10]
	cmp edi, esi
	setge bl
	cmp r14d, r10d
	setge cl
	and cl, bl
	cmp r14d, esi
	jge .L75e53
	xor esi, esi
	jmp .L75e5c
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L75f60:
	lea ecx, [r10 + 1]
	cmp ecx, 5
	je .L75f7e
	xor esi, esi
	cmp r10d, 5
	mov r10d, ecx
	setge sil
	add r12, rsi
	jmp .L75e7c
.L75f7e:
	add r12, 3
	mov r10d, 5
	jmp .L75e7c
	nop dword ptr [rax]
.L75f90:
	cmp bl, 1
	jne .L75fd0
	vmovdqa xmm0, xmmword ptr [rsp + 32]
	mov rbx, qword ptr [rsp]
	mov rcx, qword ptr [rsp + 48]
	test edi, edi
	mov edi, 0
	cmove edi, ebx
	mov qword ptr [r15 + 16], rcx
	add edi, r10d
	xor r10d, r10d
	vmovdqu xmmword ptr [r15], xmm0
	mov dword ptr [rsp + 32], edi
	jmp .L75fd4
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L75fd0:
	mov rbx, qword ptr [rsp]
.L75fd4:
	vmovdqa xmm0, xmmword ptr [rsp + 32]
	mov rcx, qword ptr [rsp + 48]
	test edi, edi
	mov r8d, 0
	cmove r8d, ebx
	mov qword ptr [r15 + 16], rcx
	vmovdqu xmmword ptr [r15], xmm0
	mov edi, dword ptr [rsp + 36]
	cmp edi, eax
	jg .L767c7
	xor esi, esi
	mov ecx, 0
	test edi, edi
	jle .L75e20
	cmp dword ptr [rsp + 40], edi
	jne .L75e20
	lea r9d, [rdi + 2*rdi]
	xor esi, esi
	mov ecx, 0
	cmp dword ptr [rsp + 44], r9d
	jne .L75e20
	cmp dword ptr [rsp + 48], edi
	jne .L75e20
	cmp dword ptr [rsp + 52], edi
	jne .L75e20
	mov r9d, dword ptr [rsp + 56]
	add r10d, ebx
	lea esi, [4*rdi]
	add r10d, r8d
	cmp r10d, esi
	setge r8b
	cmp r9d, edi
	setge cl
	and cl, r8b
	cmp r9d, esi
	jge .L75e14
	xor esi, esi
	jmp .L75e20
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L76080:
	cmp bl, 2
	jae .L76620
.L76089:
	mov r14d, ebx
	mov eax, ebx
	xor edi, edi
	xor r8d, r8d
	xor r9d, r9d
	mov qword ptr [rsp + 136], r12
	and r14d, -32
	and eax, -8
	mov dword ptr [rsp + 160], eax
	mov dword ptr [rsp + 88], r14d
	jmp .L760dd
.L760b3:
	mov r12, qword ptr [rsp + 136]
	mov edi, dword ptr [rsp + 80]
	mov r8d, dword ptr [rsp + 144]
	lea r15, [rsp + 36]
	.byte 0x0f,0x1f,0x40,0x00
.L760d0:
	inc edi
	add r8d, ebx
	cmp edi, ebx
	je .L765e0
.L760dd:
	cmp bl, 8
	jae .L760f0
	xor ecx, ecx
	jmp .L7659a
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L760f0:
	mov ecx, edi
	xor eax, eax
	mov dword ptr [rsp + 80], edi
	mov dword ptr [rsp + 144], r8d
	imul ecx, ebx
	vmovd xmm0, ecx
	cmp bl, 32
	jb .L7649a
	vmovdqa xmmword ptr [rsp + 208], xmm0
	vpbroadcastd ymm3, xmm0
	vmovdqa ymm0, ymmword ptr [rip + qr_code_block_ae9620]
	vmovd xmm1, r9d
	vpxor xmm2, xmm2, xmm2
	xor edx, edx
	vpxor xmm4, xmm4, xmm4
	vpxor xmm5, xmm5, xmm5
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L76140:
	vmovd xmm6, edx
	add edx, 32
	vpbroadcastd ymm6, xmm6
	vpaddd ymm6, ymm3, ymm6
	vpaddd ymm8, ymm6, ymmword ptr [rip + block_ae7e60]
	vpaddd ymm7, ymm6, ymmword ptr [rip + qr_code_block_aec060]
	vpaddd ymm9, ymm14, ymm6
	vpaddd ymm6, ymm6, ymm0
	vpsrld ymm12, ymm9, 3
	vpsrld ymm10, ymm6, 3
	vpand ymm9, ymm9, ymm15
	vpand ymm6, ymm15, ymm6
	vmovd r14d, xmm12
	vpextrd r9d, xmm12, 1
	vpextrd r11d, xmm12, 2
	vpextrd ebx, xmm12, 3
	vextracti128 xmm12, ymm12, 1
	vmovd r13d, xmm12
	vpextrd edi, xmm12, 1
	vpextrd r15d, xmm12, 2
	vpextrd r12d, xmm12, 3
	vpsrld ymm13, ymm8, 3
	vpsrld ymm11, ymm7, 3
	vpand ymm8, ymm8, ymm15
	vpand ymm7, ymm15, ymm7
	vpextrd eax, xmm13, 2
	vextracti128 xmm12, ymm13, 1
	vmovd esi, xmm13
	vpextrd r8d, xmm13, 1
	vmovd r10d, xmm11
	vmovd ecx, xmm12
	mov qword ptr [rsp + 16], rax
	vpextrd eax, xmm13, 3
	mov qword ptr [rsp + 8], rax
	mov rax, qword ptr [rbp + 32]
	movzx eax, byte ptr [rax + r14 + 1]
	vpextrd r14d, xmm12, 1
	vmovd xmm13, eax
	mov rax, qword ptr [rbp + 32]
	vpinsrb xmm13, xmm13, byte ptr [rax + r9 + 1], 1
	vpextrd r9d, xmm12, 2
	vpinsrb xmm13, xmm13, byte ptr [rax + r11 + 1], 2
	vpextrd r11d, xmm12, 3
	vpinsrb xmm12, xmm13, byte ptr [rax + rbx + 1], 3
	mov rbx, qword ptr [rbp + 32]
	vextracti128 xmm13, ymm11, 1
	vpinsrb xmm12, xmm12, byte ptr [rax + r13 + 1], 4
	vpextrd r13d, xmm11, 1
	vpinsrb xmm12, xmm12, byte ptr [rax + rdi + 1], 5
	mov rdi, qword ptr [rbp + 32]
	vpextrd eax, xmm11, 2
	vpinsrb xmm12, xmm12, byte ptr [rdi + r15 + 1], 6
	mov r15, qword ptr [rbp + 32]
	vpextrd edi, xmm11, 3
	mov qword ptr [rsp + 96], rdi
	vmovd edi, xmm13
	movzx esi, byte ptr [r15 + rsi + 1]
	vpinsrb xmm11, xmm12, byte ptr [rbx + r12 + 1], 7
	mov rbx, qword ptr [rsp + 16]
	mov r12, qword ptr [rbp + 32]
	mov qword ptr [rsp + 72], rdi
	vpextrd edi, xmm13, 3
	vmovd xmm12, esi
	vpinsrb xmm12, xmm12, byte ptr [r15 + r8 + 1], 1
	vpextrd esi, xmm13, 1
	vpextrd r8d, xmm13, 2
	vpinsrb xmm12, xmm12, byte ptr [r15 + rbx + 1], 2
	mov r15, qword ptr [rsp + 8]
	vmovd ebx, xmm10
	vpinsrb xmm12, xmm12, byte ptr [r12 + r15 + 1], 3
	mov r12, qword ptr [rbp + 32]
	mov r15, qword ptr [rbp + 32]
	vpinsrb xmm12, xmm12, byte ptr [r12 + rcx + 1], 4
	vpextrd ecx, xmm10, 1
	mov qword ptr [rsp + 16], rcx
	vpextrd ecx, xmm10, 2
	vpinsrb xmm12, xmm12, byte ptr [r15 + r14 + 1], 5
	mov r15, qword ptr [rbp + 32]
	vpinsrb xmm12, xmm12, byte ptr [r15 + r9 + 1], 6
	vpextrd r9d, xmm10, 3
	vextracti128 xmm10, ymm10, 1
	vmovd r14d, xmm10
	vpextrd r12d, xmm10, 2
	vpinsrb xmm12, xmm12, byte ptr [r15 + r11 + 1], 7
	mov r15, qword ptr [rbp + 32]
	mov r11, qword ptr [rbp + 32]
	movzx r10d, byte ptr [r15 + r10 + 1]
	vpextrd r15d, xmm10, 1
	vmovd xmm13, r10d
	vpinsrb xmm13, xmm13, byte ptr [r11 + r13 + 1], 1
	vpextrd r13d, xmm10, 3
	vpmovzxbd ymm10, xmm11
	mov r10, qword ptr [rsp + 96]
	vpinsrb xmm13, xmm13, byte ptr [r11 + rax + 1], 2
	vpsrlvd ymm9, ymm10, ymm9
	vpmovzxbd ymm10, xmm12
	mov rax, qword ptr [rbp + 32]
	vpsrlvd ymm8, ymm10, ymm8
	vpinsrb xmm10, xmm13, byte ptr [rax + r10 + 1], 3
	mov r10, qword ptr [rsp + 72]
	vpinsrb xmm10, xmm10, byte ptr [rax + r10 + 1], 4
	vpinsrb xmm10, xmm10, byte ptr [rax + rsi + 1], 5
	mov rsi, qword ptr [rsp + 16]
	vpinsrb xmm10, xmm10, byte ptr [rax + r8 + 1], 6
	vpinsrb xmm10, xmm10, byte ptr [rax + rdi + 1], 7
	movzx eax, byte ptr [rax + rbx + 1]
	mov rdi, qword ptr [rbp + 32]
	vpmovzxbd ymm10, xmm10
	vpsrlvd ymm7, ymm10, ymm7
	vmovd xmm10, eax
	vpinsrb xmm10, xmm10, byte ptr [rdi + rsi + 1], 1
	vpinsrb xmm10, xmm10, byte ptr [rdi + rcx + 1], 2
	vpinsrb xmm10, xmm10, byte ptr [rdi + r9 + 1], 3
	vpinsrb xmm10, xmm10, byte ptr [rdi + r14 + 1], 4
	mov r14d, dword ptr [rsp + 88]
	vpinsrb xmm10, xmm10, byte ptr [rdi + r15 + 1], 5
	vpinsrb xmm10, xmm10, byte ptr [rdi + r12 + 1], 6
	vpinsrb xmm10, xmm10, byte ptr [rdi + r13 + 1], 7
	mov r13, qword ptr [rbp + 32]
	vpmovzxbd ymm10, xmm10
	vpsrlvd ymm6, ymm10, ymm6
	vmovdqa ymm10, ymmword ptr [rsp + 256]
	vpand ymm9, ymm9, ymm10
	vpand ymm8, ymm8, ymm10
	vpand ymm7, ymm10, ymm7
	vpand ymm6, ymm10, ymm6
	vpaddd ymm1, ymm9, ymm1
	vpaddd ymm2, ymm8, ymm2
	vpaddd ymm4, ymm7, ymm4
	vpaddd ymm5, ymm6, ymm5
	cmp r14d, edx
	jne .L76140
	vpaddd ymm1, ymm2, ymm1
	mov rbx, qword ptr [rsp]
	vpaddd ymm1, ymm4, ymm1
	vpaddd ymm1, ymm5, ymm1
	vextracti128 xmm2, ymm1, 1
	vpaddd xmm1, xmm1, xmm2
	vpshufd xmm2, xmm1, 238
	vpaddd xmm1, xmm1, xmm2
	vpshufd xmm2, xmm1, 85
	vpaddd xmm1, xmm1, xmm2
	vmovd r9d, xmm1
	cmp r14d, ebx
	je .L760b3
	vmovdqa xmm0, xmmword ptr [rsp + 208]
	mov r12, qword ptr [rsp + 136]
	mov edi, dword ptr [rsp + 80]
	mov r8d, dword ptr [rsp + 144]
	mov eax, r14d
	mov ecx, r14d
	lea r15, [rsp + 36]
	test bl, 24
	je .L7659a
.L7649a:
	vmovd xmm1, r9d
	vpbroadcastd ymm0, xmm0
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L764b0:
	vmovd xmm2, eax
	add eax, 8
	vpbroadcastd ymm2, xmm2
	vpaddd ymm2, ymm0, ymm2
	vpaddd ymm2, ymm14, ymm2
	vpsrld ymm3, ymm2, 3
	vpand ymm2, ymm15, ymm2
	vmovd ecx, xmm3
	vpextrd edx, xmm3, 1
	vpextrd esi, xmm3, 2
	vpextrd edi, xmm3, 3
	vextracti128 xmm3, ymm3, 1
	vmovd r8d, xmm3
	vpextrd r9d, xmm3, 1
	vpextrd r10d, xmm3, 2
	vpextrd r11d, xmm3, 3
	movzx ecx, byte ptr [r13 + rcx + 1]
	vmovd xmm3, ecx
	vpinsrb xmm3, xmm3, byte ptr [r13 + rdx + 1], 1
	mov edx, dword ptr [rsp + 160]
	vpinsrb xmm3, xmm3, byte ptr [r13 + rsi + 1], 2
	vpinsrb xmm3, xmm3, byte ptr [r13 + rdi + 1], 3
	vpinsrb xmm3, xmm3, byte ptr [r13 + r8 + 1], 4
	vpinsrb xmm3, xmm3, byte ptr [r13 + r9 + 1], 5
	vpinsrb xmm3, xmm3, byte ptr [r13 + r10 + 1], 6
	vpinsrb xmm3, xmm3, byte ptr [r13 + r11 + 1], 7
	vpmovzxbd ymm3, xmm3
	vpsrlvd ymm2, ymm3, ymm2
	vpand ymm2, ymm10, ymm2
	vpaddd ymm1, ymm2, ymm1
	cmp edx, eax
	jne .L764b0
	vextracti128 xmm0, ymm1, 1
	mov edi, dword ptr [rsp + 80]
	mov r8d, dword ptr [rsp + 144]
	mov ecx, edx
	vpaddd xmm0, xmm1, xmm0
	vpshufd xmm1, xmm0, 238
	vpaddd xmm0, xmm0, xmm1
	vpshufd xmm1, xmm0, 85
	vpaddd xmm0, xmm0, xmm1
	vmovd r9d, xmm0
	cmp edx, ebx
	je .L760d0
.L7659a:
	mov eax, ebx
	sub eax, ecx
	add ecx, r8d
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L765b0:
	mov edx, ecx
	mov esi, ecx
	shr edx, 3
	and esi, 7
	movzx edx, byte ptr [r13 + rdx + 1]
	bt edx, esi
	adc r9d, 0
	inc ecx
	dec eax
	jne .L765b0
	jmp .L760d0
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L765e0:
	imul ebx, ebx
	movsxd rax, r9d
	shl rax, 2
	lea rax, [rax + 4*rax]
	mov ecx, ebx
	mov rdx, rax
	add ecx, ecx
	lea rcx, [rcx + 4*rcx]
	sub rdx, rcx
	sub rcx, rax
	cmovl rcx, rdx
	lea rax, [rbx + rcx - 1]
	mov rcx, rax
	shr rcx, 32
	je .L76720
	xor edx, edx
	div rbx
	jmp .L76724
	nop
.L76620:
	lea eax, [rbx - 1]
	xor edi, edi
	mov r8d, 1
	mov r9d, ebx
	mov ecx, eax
	sar ecx, 31
	andn edx, ecx, eax
	jmp .L76652
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L76640:
	mov rbx, qword ptr [rsp]
.L76644:
	add r9d, ebx
	add r8d, ebx
	cmp edi, edx
	je .L76089
.L76652:
	inc edi
	cmp bl, 1
	jbe .L76644
	mov r10d, r8d
	mov r11d, eax
	mov ebx, r9d
	jmp .L76685
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L76670:
	lea r15, [rsp + 36]
	mov r14d, 1
	inc ebx
	inc r10d
	dec r11d
	je .L76640
.L76685:
	lea ecx, [r10 - 1]
	mov r15d, r10d
	mov esi, ecx
	and cl, 7
	shr esi, 3
	shlx ecx, r14d, ecx
	mov r14d, r10d
	movzx esi, byte ptr [r13 + rsi + 1]
	and ecx, esi
	setne sil
	shr r14d, 3
	and r15d, 7
	movzx r14d, byte ptr [r13 + r14 + 1]
	bt r14d, r15d
	setb r14b
	xor r14b, sil
	jne .L76670
	test ecx, ecx
	mov r14d, ebx
	mov r15d, ebx
	setne sil
	shr r14d, 3
	and r15d, 7
	movzx r14d, byte ptr [r13 + r14 + 1]
	bt r14d, r15d
	setb r14b
	xor r14b, sil
	jne .L76670
	lea esi, [rbx + 1]
	test ecx, ecx
	mov r14d, esi
	setne cl
	and esi, 7
	shr r14d, 3
	movzx r14d, byte ptr [r13 + r14 + 1]
	bt r14d, esi
	setb sil
	xor sil, cl
	lea rcx, [r12 + 3]
	test sil, sil
	cmove r12, rcx
	jmp .L76670
	.byte 0x66,0x90
.L76720:
	xor edx, edx
	div ebx
.L76724:
	mov rdx, qword ptr [rsp + 120]
	mov rdi, qword ptr [rbp + 24]
	lea rcx, [rax - 1]
	cmp rcx, 10
	jae .L76965
	mov r14, qword ptr [rsp + 128]
	lea eax, [rax + 4*rax]
	lea eax, [rax + rax - 10]
	add rax, r12
	cmp rax, 2568889
	jae .L76940
	mov r12, qword ptr [rsp + 112]
	cmp rax, r14
	mov rsi, r13
	mov rbx, rdi
	cmovb r14, rax
	cmovb edx, r12d
	mov qword ptr [rsp + 120], rdx
	mov edx, r12d
	vzeroupper
	call applyMask_780a0
	inc r12d
	cmp r12d, 8
	jne .L75b00
.L7678c:
	mov rbx, qword ptr [rsp + 120]
	cmp ebx, 8
	jae .L76abc
	mov rdi, qword ptr [rbp + 24]
	mov rsi, r13
	mov edx, ebx
	call applyMask_780a0
	mov edi, dword ptr [rsp + 28]
	mov esi, ebx
	mov rdx, r13
	call drawFormatBits_78360
	mov al, 1
.L767b8:
	lea rsp, [rbp - 40]
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L767c7:
	lea rdi, [rip + aFinderpenaltyc]
	lea rsi, [rip + aVendorQrcodege]
	lea rcx, [rip + aNQrsize3]
	mov edx, 720
	vzeroupper
	.byte 0x67,0xe8,0x06,0xcd,0xff,0xff
	ud2
.L767ec:
	lea rdi, [rip + aGetmodulebound]
	lea rsi, [rip + aVendorQrcodege]
	lea rcx, [rip + a21QrsizeQrsize]
	mov edx, 774
	.byte 0x67,0xe8,0xe4,0xcc,0xff,0xff
	ud2
.L7680e:
	lea rdi, [rip + aSetmodulebound]
	lea rsi, [rip + aVendorQrcodege]
	lea rcx, [rip + a21QrsizeQrsize]
	mov edx, 783
	.byte 0x67,0xe8,0xc2,0xcc,0xff,0xff
	ud2
.L76830:
	lea rdi, [rip + aNumcharcountbi]
	lea rsi, [rip + aVendorQrcodege]
	lea rcx, [rip + aQrcodegenVersi]
	mov edx, 1014
	.byte 0x67,0xe8,0xa0,0xcc,0xff,0xff
	ud2
.L76852:
	lea rdi, [rip + aGettotalbits]
	lea rsi, [rip + aVendorQrcodege]
	lea rcx, [rip + a0NumcharsNumch]
	mov edx, 996
	.byte 0x67,0xe8,0x7e,0xcc,0xff,0xff
	ud2
.L76874:
	lea rdi, [rip + aGettotalbits]
	lea rsi, [rip + aVendorQrcodege]
	lea rcx, [rip + a0BitlengthBitl]
	mov edx, 997
	.byte 0x67,0xe8,0x5c,0xcc,0xff,0xff
	ud2
.L76896:
	lea rdi, [rip + aGettotalbits]
	lea rsi, [rip + aVendorQrcodege]
	lea rcx, [rip + a0CcbitsCcbits1]
	mov edx, 999
	.byte 0x67,0xe8,0x3a,0xcc,0xff,0xff
	ud2
.L768b8:
	lea rdi, [rip + aNumcharcountbi]
	lea rsi, [rip + aVendorQrcodege]
	lea rcx, [rip + aFalse]
	mov edx, 1022
	.byte 0x67,0xe8,0x18,0xcc,0xff,0xff
	ud2
.L768da:
	lea rdi, [rip + aAppendbitstobu]
	lea rsi, [rip + aVendorQrcodege]
	lea rcx, [rip + a0NumbitsNumbit]
	mov edx, 189
	.byte 0x67,0xe8,0xf6,0xcb,0xff,0xff
	ud2
.L768fc:
	lea rdi, [rip + aQrcodegenGetsi]
	lea rsi, [rip + aVendorQrcodege]
	lea rcx, [rip + aQrcodegenVersi_0]
	mov edx, 758
	.byte 0x67,0xe8,0xd4,0xcb,0xff,0xff
	ud2
.L7691e:
	lea rdi, [rip + aQrcodegenEncod]
	lea rsi, [rip + aVendorQrcodege]
	lea rcx, [rip + aQrcodegenVersi_1]
	mov edx, 210
	.byte 0x67,0xe8,0xb2,0xcb,0xff,0xff
	ud2
.L76940:
	lea rdi, [rip + aGetpenaltyscor]
	lea rsi, [rip + aVendorQrcodege]
	lea rcx, [rip + a0ResultResult2]
	mov edx, 711
	vzeroupper
	.byte 0x67,0xe8,0x8d,0xcb,0xff,0xff
	ud2
.L76965:
	lea rdi, [rip + aGetpenaltyscor]
	lea rsi, [rip + aVendorQrcodege]
	lea rcx, [rip + a0KK9]
	mov edx, 709
	vzeroupper
	.byte 0x67,0xe8,0x68,0xcb,0xff,0xff
	ud2
.L7698a:
	lea rdi, [rip + aQrcodegenEncod]
	lea rsi, [rip + aVendorQrcodege]
	lea rcx, [rip + aSegsNullLen0]
	mov edx, 209
	.byte 0x67,0xe8,0x46,0xcb,0xff,0xff
	ud2
.L769ac:
	lea rdi, [rip + aQrcodegenEncod]
	lea rsi, [rip + aVendorQrcodege]
	lea rcx, [rip + a0IntEclIntEcl3]
	mov edx, 211
	.byte 0x67,0xe8,0x24,0xcb,0xff,0xff
	ud2
.L769ce:
	lea rdi, [rip + aGetnumrawdatam]
	lea rsi, [rip + aVendorQrcodege]
	lea rcx, [rip + a208ResultResul]
	mov edx, 351
	.byte 0x67,0xe8,0x02,0xcb,0xff,0xff
	ud2
.L769f0:
	lea rdi, [rip + aQrcodegenEncod]
	lea rsi, [rip + aVendorQrcodege]
	lea rcx, [rip + aBitlenDataused]
	mov edx, 245
	.byte 0x67,0xe8,0xe0,0xca,0xff,0xff
	ud2
.L76a12:
	lea rdi, [rip + aQrcodegenEncod]
	lea rsi, [rip + aVendorQrcodege]
	lea rcx, [rip + aBitlenDatacapa]
	mov edx, 249
	.byte 0x67,0xe8,0xbe,0xca,0xff,0xff
	ud2
.L76a34:
	lea rdi, [rip + aQrcodegenEncod]
	lea rsi, [rip + aVendorQrcodege]
	lea rcx, [rip + aBitlen80]
	mov edx, 255
	.byte 0x67,0xe8,0x9c,0xca,0xff,0xff
	ud2
.L76a56:
	lea rdi, [rip + aAddeccandinter]
	lea rsi, [rip + aVendorQrcodege]
	lea rcx, [rip + a0IntEclIntEcl4]
	mov edx, 299
	.byte 0x67,0xe8,0x7a,0xca,0xff,0xff
	ud2
.L76a78:
	lea rdi, [rip + aReedsolomoncom]
	lea rsi, [rip + aVendorQrcodege]
	lea rcx, [rip + a1DegreeDegreeQ]
	mov edx, 362
	.byte 0x67,0xe8,0x58,0xca,0xff,0xff
	ud2
.L76a9a:
	lea rdi, [rip + aDrawcodewords]
	lea rsi, [rip + aVendorQrcodege]
	lea rcx, [rip + aIDatalen8]
	mov edx, 601
	.byte 0x67,0xe8,0x36,0xca,0xff,0xff
	ud2
.L76abc:
	lea rdi, [rip + aQrcodegenEncod]
	lea rsi, [rip + aVendorQrcodege]
	lea rcx, [rip + a0IntMaskIntMas]
	mov edx, 283
	.byte 0x67,0xe8,0x14,0xca,0xff,0xff
	ud2
.L76ade:
	lea rdi, [rip + aDrawlightfunct]
	lea rsi, [rip + aVendorQrcodege]
	lea rcx, [rip + aBits180]
	mov edx, 501
	.byte 0x67,0xe8,0xf2,0xc9,0xff,0xff
	ud2
	.size qrcodegen_encodeSegmentsAdvanced_74330, . - qrcodegen_encodeSegmentsAdvanced_74330
.endif

// Packs a string of digits into a numeric QR data segment.
.ifndef FROM_C_qrcodegen_makeNumeric_76b00
	.section .text.qrcodegen_makeNumeric_76b00,"ax",@progbits
	.globl qrcodegen_makeNumeric_76b00
	.type qrcodegen_makeNumeric_76b00,@function
qrcodegen_makeNumeric_76b00:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	test rsi, rsi
	je .L76e64
	mov r13, rdi
	mov rdi, rsi
	mov r14, rdx
	mov r15, rsi
	call qword ptr [rip + strlen_ptr]
	mov dword ptr [r13], 1
	cmp rax, 32767
	ja .L76e42
	cmp rax, 9831
	jae .L76e42
	lea ecx, [rax + 4*rax]
	mov r12d, 2863311531
	mov dword ptr [r13 + 4], eax
	lea ecx, [rcx + rcx + 2]
	imul r12, rcx
	shr r12, 33
	test rax, rax
	je .L76b7d
	lea edx, [r12 + 7]
	mov rdi, r14
	xor esi, esi
	shr edx, 3
	call qword ptr [rip + memset_ptr]
.L76b7d:
	movzx ebx, byte ptr [r15]
	test bl, bl
	je .L76da4
	mov qword ptr [rbp - 56], r12
	mov qword ptr [rbp - 48], r13
	inc r15
	xor r12d, r12d
	mov r8d, 261
	mov r9d, 260
	mov r10d, 259
	mov r11d, 258
	mov r13d, 257
	xor ecx, ecx
	xor eax, eax
	jmp .L76bcf
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L76bc0:
	movzx ebx, byte ptr [r15]
	inc r15
	test bl, bl
	je .L76d48
.L76bcf:
	add bl, -48
	cmp bl, 10
	jae .L76df0
	lea ecx, [rcx + 4*rcx]
	movzx ebx, bl
	inc r12d
	lea ecx, [rbx + 2*rcx]
	cmp r12d, 3
	jne .L76bc0
	cmp ecx, 1023
	ja .L76e19
	mov r12d, eax
	mov esi, ecx
	mov edi, eax
	mov edx, 264
	and ebx, 1
	not r12b
	sar edi, 3
	shr esi, 9
	bextr edx, ecx, edx
	and r12b, 7
	movsxd rdi, edi
	shlx esi, esi, r12d
	or byte ptr [r14 + rdi], sil
	lea esi, [rax + 1]
	mov edi, esi
	sar esi, 3
	not dil
	movsxd rsi, esi
	and dil, 7
	shlx edx, edx, edi
	mov edi, 263
	or byte ptr [r14 + rsi], dl
	lea edx, [rax + 2]
	bextr edi, ecx, edi
	mov esi, edx
	sar edx, 3
	not sil
	movsxd rdx, edx
	and sil, 7
	shlx esi, edi, esi
	mov edi, 262
	or byte ptr [r14 + rdx], sil
	lea edx, [rax + 3]
	bextr edi, ecx, edi
	mov esi, edx
	sar edx, 3
	not sil
	movsxd rdx, edx
	and sil, 7
	shlx esi, edi, esi
	bextr edi, ecx, r8d
	or byte ptr [r14 + rdx], sil
	lea edx, [rax + 4]
	mov esi, edx
	sar edx, 3
	not sil
	movsxd rdx, edx
	and sil, 7
	shlx esi, edi, esi
	bextr edi, ecx, r9d
	or byte ptr [r14 + rdx], sil
	lea edx, [rax + 5]
	mov esi, edx
	sar edx, 3
	not sil
	movsxd rdx, edx
	and sil, 7
	shlx esi, edi, esi
	bextr edi, ecx, r10d
	or byte ptr [r14 + rdx], sil
	lea edx, [rax + 6]
	mov esi, edx
	sar edx, 3
	not sil
	movsxd rdx, edx
	and sil, 7
	shlx esi, edi, esi
	bextr edi, ecx, r11d
	bextr ecx, ecx, r13d
	or byte ptr [r14 + rdx], sil
	lea edx, [rax + 7]
	shlx ecx, ecx, r12d
	xor r12d, r12d
	mov esi, edx
	sar edx, 3
	not sil
	movsxd rdx, edx
	and sil, 7
	shlx esi, edi, esi
	or byte ptr [r14 + rdx], sil
	lea edx, [rax + 8]
	sar edx, 3
	movsxd rdx, edx
	or byte ptr [r14 + rdx], cl
	lea ecx, [rax + 9]
	add eax, 10
	mov edx, ecx
	sar ecx, 3
	not dl
	movsxd rcx, ecx
	and dl, 7
	shlx edx, ebx, edx
	or byte ptr [r14 + rcx], dl
	xor ecx, ecx
	jmp .L76bc0
.L76d48:
	mov r13, qword ptr [rbp - 48]
	mov dword ptr [r13 + 16], eax
	test r12d, r12d
	jle .L76dc5
	lea edx, [r12 + 2*r12]
	mov esi, ecx
	lea edi, [rdx + 1]
	shrx rsi, rsi, rdi
	test rsi, rsi
	jne .L76e20
	mov r12, qword ptr [rbp - 56]
.L76d70:
	mov edi, eax
	mov r8d, eax
	shrx esi, ecx, edx
	inc eax
	not dil
	and esi, 1
	sar r8d, 3
	and dil, 7
	shlx esi, esi, edi
	movsxd rdi, r8d
	or byte ptr [r14 + rdi], sil
	lea esi, [rdx - 1]
	inc edx
	cmp edx, 1
	mov edx, esi
	ja .L76d70
	jmp .L76da6
.L76da4:
	xor eax, eax
.L76da6:
	mov dword ptr [r13 + 16], eax
	cmp eax, r12d
	jne .L76dce
.L76daf:
	mov qword ptr [r13 + 8], r14
	mov rax, r13
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L76dc5:
	mov r12, qword ptr [rbp - 56]
	cmp eax, r12d
	je .L76daf
.L76dce:
	lea rdi, [rip + aQrcodegenMaken]
	lea rsi, [rip + aVendorQrcodege]
	lea rcx, [rip + aResultBitlengt]
	mov edx, 920
	.byte 0x67,0xe8,0x02,0xc7,0xff,0xff
	ud2
.L76df0:
	mov rcx, qword ptr [rbp - 48]
	lea rdi, [rip + aQrcodegenMaken]
	lea rsi, [rip + aVendorQrcodege]
	mov edx, 909
	mov dword ptr [rcx + 16], eax
	lea rcx, [rip + a0CC9]
	.byte 0x67,0xe8,0xd9,0xc6,0xff,0xff
	ud2
.L76e19:
	mov rcx, qword ptr [rbp - 48]
	mov dword ptr [rcx + 16], eax
.L76e20:
	lea rdi, [rip + aAppendbitstobu]
	lea rsi, [rip + aVendorQrcodege]
	lea rcx, [rip + a0NumbitsNumbit]
	mov edx, 189
	.byte 0x67,0xe8,0xb0,0xc6,0xff,0xff
	ud2
.L76e42:
	lea rdi, [rip + aQrcodegenMaken]
	lea rsi, [rip + aVendorQrcodege]
	lea rcx, [rip + aBitlenLengthOv]
	mov edx, 899
	.byte 0x67,0xe8,0x8e,0xc6,0xff,0xff
	ud2
.L76e64:
	lea rdi, [rip + aQrcodegenMaken]
	lea rsi, [rip + aVendorQrcodege]
	lea rcx, [rip + aDigitsNull]
	mov edx, 894
	.byte 0x67,0xe8,0x6c,0xc6,0xff,0xff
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
	.size qrcodegen_makeNumeric_76b00, . - qrcodegen_makeNumeric_76b00
.endif

// Packs text into an alphanumeric QR data segment.
.ifndef FROM_C_qrcodegen_makeAlphanumeric_76e90
	.section .text.qrcodegen_makeAlphanumeric_76e90,"ax",@progbits
	.globl qrcodegen_makeAlphanumeric_76e90
	.type qrcodegen_makeAlphanumeric_76e90,@function
qrcodegen_makeAlphanumeric_76e90:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov qword ptr [rbp - 56], rdx
	test rsi, rsi
	je .L772a4
	mov rbx, rdi
	mov rdi, rsi
	mov r15, rsi
	call qword ptr [rip + strlen_ptr]
	mov dword ptr [rbx], 2
	cmp rax, 32767
	ja .L77282
	cmp rax, 5958
	jae .L77282
	lea rcx, [rax + 4*rax]
	mov dword ptr [rbx + 4], eax
	lea r12, [rax + 2*rcx + 1]
	shr r12
	je .L76f01
	mov rdi, qword ptr [rbp - 56]
	lea rdx, [r12 + 7]
	xor esi, esi
	shr rdx, 3
	call qword ptr [rip + memset_ptr]
.L76f01:
	movzx ecx, byte ptr [r15]
	test cl, cl
	je .L77125
	mov qword ptr [rbp - 48], rbx
	inc r15
	xor eax, eax
	lea r14, [rip + a0123456789abcd_0]
	xor ebx, ebx
	xor r13d, r13d
	mov qword ptr [rbp - 64], r12
	jmp .L76f3f
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L76f30:
	movzx ecx, byte ptr [r15]
	inc r15
	test cl, cl
	je .L7710a
.L76f3f:
	movsx esi, cl
	mov edx, 46
	mov rdi, r14
	mov r12d, eax
	call qword ptr [rip + memchr_ptr]
	test rax, rax
	je .L7722e
	lea ecx, [rbx + 8*rbx]
	sub eax, r14d
	mov ebx, eax
	lea ecx, [rcx + 4*rcx]
	mov eax, 1
	add ebx, ecx
	cmp r12d, 1
	jne .L76f30
	cmp ebx, 2047
	ja .L77258
	mov eax, r13d
	mov rdi, qword ptr [rbp - 56]
	mov ecx, ebx
	mov edx, r13d
	not al
	sar edx, 3
	shr ecx, 10
	and al, 7
	movsxd rdx, edx
	shlx ecx, ecx, eax
	or byte ptr [rdi + rdx], cl
	lea ecx, [r13 + 1]
	mov edx, 265
	mov esi, ecx
	sar ecx, 3
	bextr edx, ebx, edx
	not sil
	movsxd rcx, ecx
	and sil, 7
	shlx edx, edx, esi
	or byte ptr [rdi + rcx], dl
	lea ecx, [r13 + 2]
	mov edx, 264
	mov esi, ecx
	sar ecx, 3
	bextr edx, ebx, edx
	not sil
	movsxd rcx, ecx
	and sil, 7
	shlx edx, edx, esi
	or byte ptr [rdi + rcx], dl
	lea ecx, [r13 + 3]
	mov edx, 263
	mov esi, ecx
	sar ecx, 3
	bextr edx, ebx, edx
	not sil
	movsxd rcx, ecx
	and sil, 7
	shlx edx, edx, esi
	or byte ptr [rdi + rcx], dl
	lea ecx, [r13 + 4]
	mov edx, 262
	mov esi, ecx
	sar ecx, 3
	bextr edx, ebx, edx
	not sil
	movsxd rcx, ecx
	and sil, 7
	shlx edx, edx, esi
	or byte ptr [rdi + rcx], dl
	lea ecx, [r13 + 5]
	mov edx, 261
	mov esi, ecx
	sar ecx, 3
	bextr edx, ebx, edx
	not sil
	movsxd rcx, ecx
	and sil, 7
	shlx edx, edx, esi
	or byte ptr [rdi + rcx], dl
	lea ecx, [r13 + 6]
	mov edx, 260
	mov esi, ecx
	sar ecx, 3
	bextr edx, ebx, edx
	not sil
	movsxd rcx, ecx
	and sil, 7
	shlx edx, edx, esi
	or byte ptr [rdi + rcx], dl
	lea ecx, [r13 + 7]
	mov edx, 259
	mov esi, ecx
	sar ecx, 3
	bextr edx, ebx, edx
	not sil
	movsxd rcx, ecx
	and sil, 7
	shlx edx, edx, esi
	or byte ptr [rdi + rcx], dl
	lea ecx, [r13 + 8]
	mov edx, 258
	sar ecx, 3
	bextr edx, ebx, edx
	shlx eax, edx, eax
	movsxd rcx, ecx
	or byte ptr [rdi + rcx], al
	lea eax, [r13 + 9]
	mov ecx, 257
	mov edx, eax
	sar eax, 3
	bextr ecx, ebx, ecx
	and ebx, 1
	not dl
	cdqe
	and dl, 7
	shlx ecx, ecx, edx
	or byte ptr [rdi + rax], cl
	lea eax, [r13 + 10]
	add r13d, 11
	mov ecx, eax
	sar eax, 3
	not cl
	cdqe
	and cl, 7
	shlx ecx, ebx, ecx
	xor ebx, ebx
	or byte ptr [rdi + rax], cl
	xor eax, eax
	jmp .L76f30
.L7710a:
	mov rax, qword ptr [rbp - 48]
	mov dword ptr [rax + 16], r13d
	cmp r12d, 1
	jne .L7712d
	mov rbx, qword ptr [rbp - 48]
	mov r12, qword ptr [rbp - 64]
	jmp .L7720b
.L77125:
	xor r13d, r13d
	jmp .L77207
.L7712d:
	mov r12, qword ptr [rbp - 64]
	cmp ebx, 63
	ja .L77260
	mov ecx, r13d
	mov eax, ebx
	mov rsi, qword ptr [rbp - 56]
	not cl
	shr eax, 5
	and cl, 7
	shlx eax, eax, ecx
	mov ecx, r13d
	sar ecx, 3
	movsxd rcx, ecx
	or byte ptr [rsi + rcx], al
	lea eax, [r13 + 1]
	mov ecx, 260
	mov edx, eax
	sar eax, 3
	bextr ecx, ebx, ecx
	not dl
	cdqe
	and dl, 7
	shlx ecx, ecx, edx
	or byte ptr [rsi + rax], cl
	lea eax, [r13 + 2]
	mov ecx, 259
	mov edx, eax
	sar eax, 3
	bextr ecx, ebx, ecx
	not dl
	cdqe
	and dl, 7
	shlx ecx, ecx, edx
	or byte ptr [rsi + rax], cl
	lea eax, [r13 + 3]
	mov ecx, 258
	mov edx, eax
	sar eax, 3
	bextr ecx, ebx, ecx
	not dl
	cdqe
	and dl, 7
	shlx ecx, ecx, edx
	or byte ptr [rsi + rax], cl
	lea eax, [r13 + 4]
	mov ecx, 257
	mov edx, eax
	sar eax, 3
	bextr ecx, ebx, ecx
	and ebx, 1
	not dl
	cdqe
	and dl, 7
	shlx ecx, ecx, edx
	or byte ptr [rsi + rax], cl
	lea eax, [r13 + 5]
	add r13d, 6
	mov ecx, eax
	sar eax, 3
	not cl
	cdqe
	and cl, 7
	shlx ecx, ebx, ecx
	mov rbx, qword ptr [rbp - 48]
	or byte ptr [rsi + rax], cl
.L77207:
	mov dword ptr [rbx + 16], r13d
.L7720b:
	cmp r13d, r12d
	jne .L772c6
	mov rax, qword ptr [rbp - 56]
	mov qword ptr [rbx + 8], rax
	mov rax, rbx
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L7722e:
	mov rax, qword ptr [rbp - 48]
	lea rdi, [rip + aQrcodegenMakea]
	lea rsi, [rip + aVendorQrcodege]
	lea rcx, [rip + aTempNull]
	mov edx, 943
	mov dword ptr [rax + 16], r13d
	.byte 0x67,0xe8,0x9a,0xc2,0xff,0xff
	ud2
.L77258:
	mov rax, qword ptr [rbp - 48]
	mov dword ptr [rax + 16], r13d
.L77260:
	lea rdi, [rip + aAppendbitstobu]
	lea rsi, [rip + aVendorQrcodege]
	lea rcx, [rip + a0NumbitsNumbit]
	mov edx, 189
	.byte 0x67,0xe8,0x70,0xc2,0xff,0xff
	ud2
.L77282:
	lea rdi, [rip + aQrcodegenMakea]
	lea rsi, [rip + aVendorQrcodege]
	lea rcx, [rip + aBitlenLengthOv]
	mov edx, 933
	.byte 0x67,0xe8,0x4e,0xc2,0xff,0xff
	ud2
.L772a4:
	lea rdi, [rip + aQrcodegenMakea]
	lea rsi, [rip + aVendorQrcodege]
	lea rcx, [rip + aTextNull]
	mov edx, 928
	.byte 0x67,0xe8,0x2c,0xc2,0xff,0xff
	ud2
.L772c6:
	lea rdi, [rip + aQrcodegenMakea]
	lea rsi, [rip + aVendorQrcodege]
	lea rcx, [rip + aResultBitlengt]
	mov edx, 954
	.byte 0x67,0xe8,0x0a,0xc2,0xff,0xff
	ud2
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size qrcodegen_makeAlphanumeric_76e90, . - qrcodegen_makeAlphanumeric_76e90
.endif

// Returns how many data codewords a QR version and error level can hold.
.ifndef FROM_C_getNumDataCodewords_772f0
	.section .text.getNumDataCodewords_772f0,"ax",@progbits
	.globl getNumDataCodewords_772f0
	.type getNumDataCodewords_772f0,@function
getNumDataCodewords_772f0:
	push rbp
	mov rbp, rsp
	test esi, esi
	js .L7738b
	cmp edi, 41
	jae .L773ad
	mov eax, edi
	shl eax, 4
	sub eax, -128
	imul eax, edi
	cmp edi, 2
	jb .L77348
	lea ecx, [rdi + 8*rdi]
	mov edx, edi
	lea ecx, [rdi + 4*rcx]
	shr ecx, 8
	sub dl, cl
	shr dl
	add dl, cl
	shr dl, 2
	add dl, 2
	movzx ecx, dl
	imul edx, ecx, -25
	add edx, 10
	imul edx, ecx
	cmp edi, 7
	lea ecx, [rax + rdx + 83]
	lea eax, [rax + rdx + 119]
	cmovae eax, ecx
	jmp .L7734b
.L77348:
	add eax, 64
.L7734b:
	lea ecx, [rax - 208]
	cmp ecx, 29441
	jae .L773cf
	mov ecx, esi
	mov esi, edi
	lea rdi, [rip + qr_code_data_b46640]
	shr eax, 3
	lea rdx, [rcx + 4*rcx]
	lea rcx, [rcx + 8*rdx]
	lea rdx, [rip + qr_code_data_b466f0]
	add rdx, rcx
	add rdi, rcx
	movsx edx, byte ptr [rsi + rdx]
	movsx ecx, byte ptr [rsi + rdi]
	imul ecx, edx
	sub eax, ecx
	pop rbp
	ret
.L7738b:
	lea rdi, [rip + aGetnumdatacode]
	lea rsi, [rip + aVendorQrcodege]
	lea rcx, [rip + a0EE4]
	mov edx, 332
	.byte 0x67,0xe8,0x45,0xc1,0xff,0xff
	ud2
.L773ad:
	lea rdi, [rip + aGetnumrawdatam]
	lea rsi, [rip + aVendorQrcodege]
	lea rcx, [rip + aQrcodegenVersi_2]
	mov edx, 343
	.byte 0x67,0xe8,0x23,0xc1,0xff,0xff
	ud2
.L773cf:
	lea rdi, [rip + aGetnumrawdatam]
	lea rsi, [rip + aVendorQrcodege]
	lea rcx, [rip + a208ResultResul]
	mov edx, 351
	.byte 0x67,0xe8,0x01,0xc1,0xff,0xff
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
	int3
	.size getNumDataCodewords_772f0, . - getNumDataCodewords_772f0
.endif

// Clears a QR grid and marks the function pattern areas of a version.
.ifndef FROM_C_initializeFunctionModules_77400
	.section .text.initializeFunctionModules_77400,"ax",@progbits
	.globl initializeFunctionModules_77400
	.type initializeFunctionModules_77400,@function
initializeFunctionModules_77400:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 72
	mov r12d, edi
	mov rbx, rsi
	mov rdi, rsi
	xor esi, esi
	xor r15d, r15d
	lea r14d, [4*r12 + 17]
	mov edx, r14d
	imul edx, edx
	add edx, 7
	shr edx, 3
	inc edx
	call qword ptr [rip + memset_ptr]
	lea eax, [r14 - 21]
	mov byte ptr [rbx], r14b
	cmp al, -100
	ja .L7805e
	lea eax, [4*r12]
	movzx ecx, r14b
	mov edx, 1
	mov qword ptr [rbp - 48], rax
	mov eax, 6
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L77470:
	cmp ecx, r15d
	je .L7805e
	cmp ecx, 6
	jbe .L7805e
	mov edi, eax
	mov esi, eax
	inc r15d
	add eax, ecx
	and dil, 7
	shr esi, 3
	shlx edi, edx, edi
	or byte ptr [rbx + rsi + 1], dil
	cmp r14d, r15d
	jne .L77470
	lea r10d, [rcx + rcx]
	xor edx, edx
	mov esi, 1
	lea eax, [r10 + 2*r10]
.L774b0:
	cmp ecx, edx
	je .L7805e
	lea edi, [rax + rdx]
	inc edx
	mov r8d, edi
	and dil, 7
	shr r8d, 3
	shlx edi, esi, edi
	or byte ptr [rbx + r8 + 1], dil
	cmp r14d, edx
	jne .L774b0
	xor eax, eax
	mov edx, 1
	xor edi, edi
	mov qword ptr [rbp - 80], r12
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L774f0:
	cmp ecx, edi
	je .L7805e
	mov esi, eax
	mov r8d, eax
	inc edi
	and sil, 7
	shr r8d, 3
	shlx esi, edx, esi
	or byte ptr [rbx + r8 + 1], sil
	lea r8d, [rax + 1]
	mov r9d, r8d
	and r8b, 7
	shr r9d, 3
	shlx r8d, edx, r8d
	or byte ptr [rbx + r9 + 1], r8b
	lea r8d, [rax + 2]
	mov r9d, r8d
	and r8b, 7
	shr r9d, 3
	shlx r8d, edx, r8d
	or byte ptr [rbx + r9 + 1], r8b
	lea r8d, [rax + 3]
	mov r9d, r8d
	and r8b, 7
	shr r9d, 3
	shlx r8d, edx, r8d
	or byte ptr [rbx + r9 + 1], r8b
	lea r8d, [rax + 4]
	mov r9d, r8d
	and r8b, 7
	shr r9d, 3
	shlx r8d, edx, r8d
	or byte ptr [rbx + r9 + 1], r8b
	lea r8d, [rax + 5]
	mov r9d, r8d
	and r8b, 7
	shr r9d, 3
	shlx r8d, edx, r8d
	or byte ptr [rbx + r9 + 1], r8b
	lea r8d, [rax + 6]
	mov r9d, r8d
	and r8b, 7
	shr r9d, 3
	shlx r8d, edx, r8d
	or byte ptr [rbx + r9 + 1], r8b
	lea r8d, [rax + 7]
	mov r9d, r8d
	and r8b, 7
	shr r9d, 3
	shlx r8d, edx, r8d
	or byte ptr [rbx + r9 + 1], r8b
	lea r8d, [rax + 8]
	add eax, ecx
	shr r8d, 3
	or byte ptr [rbx + r8 + 1], sil
	cmp edi, 9
	jne .L774f0
	mov rdx, qword ptr [rbp - 48]
	mov qword ptr [rbp - 104], r10
	xor r13d, r13d
	mov edi, 1
	lea r12d, [rdx + 16]
	lea esi, [rdx + 11]
	lea eax, [rdx + 9]
	lea r8d, [rdx + 10]
	lea r9d, [rdx + 12]
	lea r10d, [rdx + 13]
	lea r11d, [rdx + 14]
	lea r15d, [rdx + 15]
	mov r14d, r12d
	mov dword ptr [rbp - 64], esi
	.byte 0x0f,0x1f,0x40,0x00
.L77610:
	cmp r13d, ecx
	jae .L7805e
	cmp dword ptr [rbp - 48], -9
	jl .L7805e
	cmp eax, ecx
	jae .L7805e
	lea esi, [r14 - 7]
	mov edx, esi
	and sil, 7
	shr edx, 3
	shlx esi, edi, esi
	or byte ptr [rbx + rdx + 1], sil
	cmp r8d, ecx
	jae .L7805e
	lea edx, [r14 - 6]
	mov esi, edx
	and dl, 7
	shr esi, 3
	shlx edx, edi, edx
	or byte ptr [rbx + rsi + 1], dl
	cmp dword ptr [rbp - 64], ecx
	jae .L7805e
	lea edx, [r14 - 5]
	mov esi, edx
	and dl, 7
	shr esi, 3
	shlx edx, edi, edx
	or byte ptr [rbx + rsi + 1], dl
	cmp r9d, ecx
	jae .L7805e
	lea edx, [r14 - 4]
	mov esi, edx
	and dl, 7
	shr esi, 3
	shlx edx, edi, edx
	or byte ptr [rbx + rsi + 1], dl
	cmp r10d, ecx
	jae .L7805e
	lea edx, [r14 - 3]
	mov esi, edx
	and dl, 7
	shr esi, 3
	shlx edx, edi, edx
	or byte ptr [rbx + rsi + 1], dl
	cmp r11d, ecx
	jae .L7805e
	lea edx, [r14 - 2]
	mov esi, edx
	and dl, 7
	shr esi, 3
	shlx edx, edi, edx
	or byte ptr [rbx + rsi + 1], dl
	cmp r15d, ecx
	jae .L7805e
	lea edx, [r14 - 1]
	mov esi, edx
	and dl, 7
	shr esi, 3
	shlx edx, edi, edx
	or byte ptr [rbx + rsi + 1], dl
	cmp r12d, ecx
	jae .L7805e
	mov esi, r14d
	mov edx, r14d
	inc r13d
	add r14d, ecx
	and sil, 7
	shr edx, 3
	shlx esi, edi, esi
	or byte ptr [rbx + rdx + 1], sil
	cmp r13d, 9
	jne .L77610
	mov edx, eax
	mov r13, qword ptr [rbp - 80]
	xor edi, edi
	mov r9d, 1
	imul edx, ecx
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L77740:
	lea esi, [rax + rdi]
	cmp esi, ecx
	jae .L7805e
	mov esi, edx
	mov r10d, edx
	inc edi
	and sil, 7
	shr r10d, 3
	shlx esi, r9d, esi
	or byte ptr [rbx + r10 + 1], sil
	lea r10d, [rdx + 1]
	mov r11d, r10d
	and r10b, 7
	shr r11d, 3
	shlx r10d, r9d, r10d
	or byte ptr [rbx + r11 + 1], r10b
	lea r10d, [rdx + 2]
	mov r11d, r10d
	and r10b, 7
	shr r11d, 3
	shlx r10d, r9d, r10d
	or byte ptr [rbx + r11 + 1], r10b
	lea r10d, [rdx + 3]
	mov r11d, r10d
	and r10b, 7
	shr r11d, 3
	shlx r10d, r9d, r10d
	or byte ptr [rbx + r11 + 1], r10b
	lea r10d, [rdx + 4]
	mov r11d, r10d
	and r10b, 7
	shr r11d, 3
	shlx r10d, r9d, r10d
	or byte ptr [rbx + r11 + 1], r10b
	lea r10d, [rdx + 5]
	mov r11d, r10d
	and r10b, 7
	shr r11d, 3
	shlx r10d, r9d, r10d
	or byte ptr [rbx + r11 + 1], r10b
	lea r10d, [rdx + 6]
	mov r11d, r10d
	and r10b, 7
	shr r11d, 3
	shlx r10d, r9d, r10d
	or byte ptr [rbx + r11 + 1], r10b
	lea r10d, [rdx + 7]
	mov r11d, r10d
	and r10b, 7
	shr r11d, 3
	shlx r10d, r9d, r10d
	or byte ptr [rbx + r11 + 1], r10b
	lea r10d, [rdx + 8]
	add edx, ecx
	shr r10d, 3
	or byte ptr [rbx + r10 + 1], sil
	cmp edi, 8
	jne .L77740
	xor r9d, r9d
	cmp r13d, 1
	je .L77aa9
	mov r11d, r13d
	mov r9d, r13d
	xor edx, edx
	imul rax, r11, 613566757
	shr rax, 32
	sub r9d, eax
	shr r9d
	add r9d, eax
	shr r9d, 2
	lea eax, [r9 + 2*r9]
	lea esi, [4*r9 + 4]
	lea r10d, [r9 + 1]
	lea eax, [rax + 8*r13 + 11]
	div esi
	cmp r13d, 105
	jae .L7787d
.L77875:
	mov r14, r10
	jmp .L77a7c
.L7787d:
	lea edi, [rax + rax]
	neg edi
	cmp r13d, 889
	jae .L77895
	xor edx, edx
	mov esi, r8d
	jmp .L779c3
.L77895:
	vmovd xmm0, edi
	mov r14d, edi
	imul r15, r11, 613566757
	vmovdqa ymm5, ymmword ptr [rip + qr_code_block_aeab00]
	vmovd xmm3, r8d
	mov edx, r10d
	mov r12d, r13d
	mov esi, edi
	shl r14b, 5
	and edx, 1073741696
	vmovd xmm2, r14d
	imul esi, edx
	mov r14d, r10d
	vpbroadcastb ymm1, xmm0
	vpmaddubsw ymm4, ymm1, ymmword ptr [rip + qr_code_block_ae81e0]
	vpbroadcastb ymm3, xmm3
	and r14d, -128
	shr r15, 32
	neg r14
	vpsllw ymm0, ymm1, 5
	vpmullw ymm1, ymm1, ymmword ptr [rip + block_aed120]
	vpand ymm0, ymm0, ymmword ptr [rip + qr_code_block_ae7e80]
	sub r12d, r15d
	vpaddb xmm2, xmm2, xmm2
	add esi, r8d
	shr r12d
	vpbroadcastb ymm2, xmm2
	add r12d, r15d
	lea r15, [rbp - 55]
	shr r12d, 2
	vpand ymm1, ymm1, ymmword ptr [rip + block_aed460]
	lea r15, [r12 + r15 - 30]
	xor r12d, r12d
	vpsllw ymm4, ymm4, 8
	vpor ymm1, ymm1, ymm4
	vpaddb ymm1, ymm3, ymm1
	vpaddb ymm3, ymm2, ymm0
	vpaddb ymm4, ymm3, ymm0
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L77950:
	vpaddb ymm6, ymm1, ymm0
	vpaddb ymm7, ymm1, ymm2
	vpaddb ymm8, ymm1, ymm3
	vpshufb ymm9, ymm1, ymm5
	vpaddb ymm1, ymm1, ymm4
	vpshufb ymm6, ymm6, ymm5
	vpshufb ymm7, ymm7, ymm5
	vpshufb ymm8, ymm8, ymm5
	vpermq ymm9, ymm9, 78
	vpermq ymm6, ymm6, 78
	vpermq ymm7, ymm7, 78
	vpermq ymm8, ymm8, 78
	vmovdqu ymmword ptr [r15 + r12], ymm9
	vmovdqu ymmword ptr [r15 + r12 - 32], ymm6
	vmovdqu ymmword ptr [r15 + r12 - 64], ymm7
	vmovdqu ymmword ptr [r15 + r12 - 96], ymm8
	add r12, -128
	cmp r14, r12
	jne .L77950
	cmp edx, r10d
	je .L77aa1
	test r10b, 112
	je .L78083
.L779c3:
	vmovd xmm1, edi
	mov r15d, r10d
	vmovd xmm0, esi
	mov esi, r10d
	mov r14d, r10d
	neg rdx
	and r15d, 1073741808
	and esi, -16
	and r14d, 15
	mov r12d, r15d
	neg rsi
	vpbroadcastb xmm1, xmm1
	imul r12d, edi
	imul rdi, r11, 613566757
	vpbroadcastb xmm0, xmm0
	mov r11d, r13d
	vpmovzxbw ymm2, xmm1
	vpmullw ymm2, ymm2, ymmword ptr [rip + block_aead60]
	vpsllw xmm1, xmm1, 4
	vpand xmm1, xmm1, xmmword ptr [rip + qr_code_block_ab7cb0]
	add r8d, r12d
	shr rdi, 32
	vpand ymm2, ymm2, ymmword ptr [rip + block_aed460]
	sub r11d, edi
	shr r11d
	add r11d, edi
	lea rdi, [rbp - 55]
	shr r11d, 2
	lea rdi, [r11 + rdi - 14]
	vextracti128 xmm3, ymm2, 1
	vpackuswb xmm2, xmm2, xmm3
	vpaddb xmm0, xmm0, xmm2
	vmovdqa xmm2, xmmword ptr [rip + block_ab8d60]
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L77a60:
	vpshufb xmm3, xmm0, xmm2
	vpaddb xmm0, xmm0, xmm1
	vmovdqu xmmword ptr [rdi + rdx], xmm3
	add rdx, -16
	cmp rsi, rdx
	jne .L77a60
	cmp r15d, r10d
	je .L77aa1
.L77a7c:
	inc r14
	add al, al
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L77a90:
	mov byte ptr [rbp + r14 - 56], r8b
	dec r14
	sub r8b, al
	cmp r14, 1
	ja .L77a90
.L77aa1:
	add r9d, 2
	mov byte ptr [rbp - 55], 6
.L77aa9:
	mov eax, r9d
	sub eax, 1
	mov qword ptr [rbp - 88], rax
	jae .L77ed5
.L77ab9:
	cmp dword ptr [rbp - 80], 6
	jbe .L77ec3
	mov r8, qword ptr [rbp - 48]
	sub r8d, -6
	jl .L7805e
	cmp r8d, ecx
	jae .L7805e
	mov rax, qword ptr [rbp - 48]
	mov edi, r8d
	mov esi, 1
	and dil, 6
	shlx edi, esi, edi
	lea edx, [rax + 7]
	mov eax, r8d
	shr eax, 3
	or byte ptr [rbx + rax + 1], dil
	cmp edx, ecx
	jae .L7805e
	mov r9d, edx
	mov edi, edx
	mov rax, qword ptr [rbp - 48]
	and r9b, 7
	shr edi, 3
	shlx esi, esi, r9d
	or byte ptr [rbx + rdi + 1], sil
	add eax, 8
	cmp eax, ecx
	jae .L7805e
	mov r10, qword ptr [rbp - 48]
	mov esi, eax
	mov r9d, 1
	shr esi, 3
	mov edi, r10d
	and dil, 4
	shlx edi, r9d, edi
	or byte ptr [rbx + rsi + 1], dil
	cmp r10d, -6
	jl .L7805e
	cmp r8d, ecx
	jae .L7805e
	lea esi, [r8 + rcx]
	mov edi, esi
	and sil, 7
	shr edi, 3
	shlx esi, r9d, esi
	or byte ptr [rbx + rdi + 1], sil
	lea esi, [rdx + rcx]
	mov edi, esi
	and sil, 4
	shr edi, 3
	shlx esi, r9d, esi
	or byte ptr [rbx + rdi + 1], sil
	lea esi, [rax + rcx]
	mov edi, esi
	and sil, 5
	shr edi, 3
	shlx esi, r9d, esi
	or byte ptr [rbx + rdi + 1], sil
	cmp dword ptr [rbp - 48], -6
	jl .L7805e
	cmp r8d, ecx
	jae .L7805e
	mov r10, qword ptr [rbp - 104]
	lea esi, [r8 + r10]
	mov edi, esi
	and sil, 4
	shr edi, 3
	shlx esi, r9d, esi
	or byte ptr [rbx + rdi + 1], sil
	lea esi, [rdx + r10]
	add r10d, eax
	mov edi, esi
	and sil, 5
	shr edi, 3
	shlx esi, r9d, esi
	or byte ptr [rbx + rdi + 1], sil
	mov esi, r10d
	and r10b, 6
	shr esi, 3
	shlx edi, r9d, r10d
	or byte ptr [rbx + rsi + 1], dil
	cmp dword ptr [rbp - 48], -6
	jl .L7805e
	cmp r8d, ecx
	jae .L7805e
	lea esi, [rcx + 2*rcx]
	mov r10d, 1
	lea edi, [r8 + rsi]
	mov r9d, edi
	and dil, 5
	shr r9d, 3
	shlx edi, r10d, edi
	or byte ptr [rbx + r9 + 1], dil
	lea edi, [rdx + rsi]
	add esi, eax
	mov r9d, edi
	and dil, 6
	shr r9d, 3
	shlx edi, r10d, edi
	or byte ptr [rbx + r9 + 1], dil
	mov edi, esi
	and sil, 7
	shr edi, 3
	shlx esi, r10d, esi
	or byte ptr [rbx + rdi + 1], sil
	cmp dword ptr [rbp - 48], -6
	jl .L7805e
	cmp r8d, ecx
	jae .L7805e
	lea esi, [4*rcx]
	lea edi, [r8 + rsi]
	mov r9d, edi
	and dil, 6
	shr r9d, 3
	shlx edi, r10d, edi
	or byte ptr [rbx + r9 + 1], dil
	lea edi, [rdx + rsi]
	add esi, eax
	mov r9d, edi
	and dil, 7
	shr r9d, 3
	shlx edi, r10d, edi
	or byte ptr [rbx + r9 + 1], dil
	mov edi, esi
	and sil, 4
	shr edi, 3
	shlx esi, r10d, esi
	or byte ptr [rbx + rdi + 1], sil
	cmp dword ptr [rbp - 48], -6
	jl .L7805e
	cmp r8d, ecx
	jae .L7805e
	lea edi, [rcx + 4*rcx]
	mov esi, 1
	mov r11d, 2
	lea r9d, [r8 + rdi]
	imul r8d, ecx
	mov r10d, r9d
	and r9b, 7
	shr r10d, 3
	shlx r9d, esi, r9d
	or byte ptr [rbx + r10 + 1], r9b
	lea r9d, [rdx + rdi]
	add edi, eax
	mov r10d, r9d
	and r9b, 4
	shr r10d, 3
	shlx r9d, esi, r9d
	or byte ptr [rbx + r10 + 1], r9b
	mov r9d, edi
	and dil, 5
	shr r9d, 3
	shlx edi, esi, edi
	or byte ptr [rbx + r9 + 1], dil
	mov edi, r8d
	mov r9d, r8d
	and r9b, 6
	shr edi, 3
	shlx r10d, esi, r9d
	or r10b, byte ptr [rbx + rdi + 1]
	shlx r9d, r11d, r9d
	or r9b, r10b
	mov byte ptr [rbx + rdi + 1], r9b
	lea edi, [r8 + 2]
	mov r9d, edi
	and dil, 4
	shr r9d, 3
	shlx edi, esi, edi
	or byte ptr [rbx + r9 + 1], dil
	lea edi, [r8 + 3]
	mov r9d, edi
	and dil, 5
	shr r9d, 3
	shlx edi, esi, edi
	or byte ptr [rbx + r9 + 1], dil
	lea edi, [r8 + 4]
	add r8d, 5
	mov r9d, edi
	and dil, 6
	shr r9d, 3
	shlx edi, esi, edi
	or byte ptr [rbx + r9 + 1], dil
	mov edi, r8d
	and r8b, 7
	shr edi, 3
	shlx r8d, esi, r8d
	or byte ptr [rbx + rdi + 1], r8b
	cmp edx, ecx
	jae .L7805e
	imul edx, ecx
	mov r8d, edx
	mov edi, edx
	and r8b, 7
	shr edi, 3
	shlx r8d, esi, r8d
	or byte ptr [rbx + rdi + 1], r8b
	lea edi, [rdx + 1]
	mov r8d, edi
	and dil, 4
	shr r8d, 3
	shlx edi, esi, edi
	or byte ptr [rbx + r8 + 1], dil
	lea edi, [rdx + 2]
	mov r8d, edi
	and dil, 5
	shr r8d, 3
	shlx edi, esi, edi
	or byte ptr [rbx + r8 + 1], dil
	lea edi, [rdx + 3]
	mov r8d, edi
	and dil, 6
	shr r8d, 3
	shlx edi, esi, edi
	or byte ptr [rbx + r8 + 1], dil
	lea edi, [rdx + 4]
	add edx, 5
	mov r8d, edi
	and dil, 7
	shr r8d, 3
	shlx edi, esi, edi
	or byte ptr [rbx + r8 + 1], dil
	mov edi, edx
	and dl, 4
	shr edi, 3
	shlx edx, esi, edx
	or byte ptr [rbx + rdi + 1], dl
	cmp eax, ecx
	jae .L7805e
	imul eax, ecx
	mov ecx, 1
	mov r8d, 2
	mov r9d, 4
	mov edx, eax
	mov esi, eax
	and sil, 4
	shr edx, 3
	shlx edi, ecx, esi
	or dil, byte ptr [rbx + rdx + 1]
	shlx r8d, r8d, esi
	shlx r9d, r9d, esi
	or r9b, r8b
	mov r8d, 8
	shlx esi, r8d, esi
	or sil, r9b
	or sil, dil
	mov byte ptr [rbx + rdx + 1], sil
	lea edx, [rax + 4]
	add eax, 5
	mov esi, edx
	and dl, 4
	shr esi, 3
	shlx edx, ecx, edx
	or byte ptr [rbx + rsi + 1], dl
	mov edx, eax
	and al, 5
	shr edx, 3
	shlx eax, ecx, eax
	or byte ptr [rbx + rdx + 1], al
.L77ec3:
	add rsp, 72
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
.L77ed5:
	mov eax, r9d
	xor edx, edx
	mov r9d, 1
	mov qword ptr [rbp - 96], rax
	jmp .L77efd
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L77ef0:
	inc rdx
	cmp rdx, qword ptr [rbp - 96]
	je .L77ab9
.L77efd:
	mov rax, rdx
	xor rax, qword ptr [rbp - 88]
	mov qword ptr [rbp - 72], rdx
	mov qword ptr [rbp - 112], rax
	xor eax, eax
	jmp .L77f21
.L77f10:
	mov rax, qword ptr [rbp - 64]
	mov rdx, qword ptr [rbp - 72]
	inc rax
	cmp rax, qword ptr [rbp - 96]
	je .L77ef0
.L77f21:
	mov qword ptr [rbp - 64], rax
	or eax, edx
	je .L77f10
	mov rsi, qword ptr [rbp - 64]
	mov rax, qword ptr [rbp - 112]
	mov rdx, rsi
	xor rdx, qword ptr [rbp - 88]
	or rax, rsi
	sete al
	or rdx, qword ptr [rbp - 72]
	je .L77f10
	test al, al
	jne .L77f10
	mov rax, qword ptr [rbp - 72]
	movzx edi, byte ptr [rbp + rax - 55]
	mov rax, qword ptr [rbp - 64]
	movzx r12d, byte ptr [rbp + rax - 55]
	movzx r14d, dil
	lea r15d, [r14 - 2]
	lea r13d, [r14 - 1]
	lea esi, [r14 + 1]
	lea eax, [r14 + 2]
	lea edx, [r12 - 2]
	imul edx, ecx
	lea r10d, [r14 + rdx + 2]
	mov edx, 4294967294
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L77f90:
	lea r8d, [r12 + rdx]
	cmp r8d, ecx
	jae .L7805e
	cmp dil, 2
	jb .L7805e
	mov r11, rcx
	cmp r15d, r11d
	jae .L7805e
	lea r8d, [r10 - 4]
	mov rcx, rbx
	mov ebx, r8d
	and r8b, 7
	shr ebx, 3
	shlx r8d, r9d, r8d
	or byte ptr [rcx + rbx + 1], r8b
	cmp r13d, r11d
	jae .L7805e
	lea r8d, [r10 - 3]
	mov ebx, r8d
	and r8b, 7
	shr ebx, 3
	shlx r8d, r9d, r8d
	or byte ptr [rcx + rbx + 1], r8b
	cmp r11d, r14d
	jbe .L7805e
	lea r8d, [r10 - 2]
	mov ebx, r8d
	and r8b, 7
	shr ebx, 3
	shlx r8d, r9d, r8d
	or byte ptr [rcx + rbx + 1], r8b
	cmp esi, r11d
	jae .L7805e
	lea r8d, [r10 - 1]
	mov ebx, r8d
	and r8b, 7
	shr ebx, 3
	shlx r8d, r9d, r8d
	or byte ptr [rcx + rbx + 1], r8b
	cmp eax, r11d
	jae .L7805e
	mov ebx, r10d
	mov r8d, r10d
	inc edx
	add r10d, r11d
	and bl, 7
	shr r8d, 3
	shlx ebx, r9d, ebx
	or byte ptr [rcx + r8 + 1], bl
	mov rbx, rcx
	mov rcx, r11
	cmp edx, 3
	jne .L77f90
	jmp .L77f10
.L7805e:
	lea rdi, [rip + aSetmodulebound]
	lea rsi, [rip + aVendorQrcodege]
	lea rcx, [rip + a21QrsizeQrsize]
	mov edx, 783
	vzeroupper
	.byte 0x67,0xe8,0x6f,0xb4,0xff,0xff
	ud2
.L78083:
	imul edi, edx
	and r10d, 127
	add r8d, edi
	jmp .L77875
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
	.size initializeFunctionModules_77400, . - initializeFunctionModules_77400
.endif

// Inverts the data modules of a QR grid with one of the eight mask patterns.
.ifndef FROM_C_applyMask_780a0
	.section .text.applyMask_780a0,"ax",@progbits
	.globl applyMask_780a0
	.type applyMask_780a0,@function
applyMask_780a0:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 56
	test edx, edx
	js .L782ee
	test rsi, rsi
	je .L78310
	movzx eax, byte ptr [rsi]
	lea ecx, [rax - 21]
	cmp cl, -99
	jae .L78332
	mov edx, edx
	xor ecx, ecx
	mov r11d, 1
	xor ebx, ebx
	mov qword ptr [rbp - 56], 0
	mov qword ptr [rbp - 88], rax
	mov qword ptr [rbp - 80], rdx
	jmp .L7810a
	nop
.L780f0:
	mov rdx, qword ptr [rbp - 56]
	inc ecx
	add ebx, 2
	inc r11d
	add edx, eax
	mov qword ptr [rbp - 56], rdx
	cmp ecx, eax
	je .L782bd
.L7810a:
	mov edx, ecx
	xor r13d, r13d
	xor r15d, r15d
	xor r8d, r8d
	mov r9d, ecx
	mov dword ptr [rbp - 68], r11d
	mov dword ptr [rbp - 64], ebx
	shr edx
	mov dword ptr [rbp - 60], edx
	mov edx, ecx
	xor dl, 1
	mov byte ptr [rbp - 41], dl
	xor edx, edx
	jmp .L781c7
	movzx r10d, dl
	imul r10d, r10d, 171
	shr r10d, 9
	add r10d, dword ptr [rbp - 60]
.L78146:
	xor r10b, 1
.L7814a:
	mov rax, qword ptr [rbp - 56]
	mov rbx, rsi
	lea r11d, [rax + rdx]
	mov r12d, r11d
	mov r14d, r11d
	and r11d, 7
	shr r12d, 3
	and r14b, 7
	movzx eax, byte ptr [rsi + r12 + 1]
	mov esi, 1
	shlx r14d, esi, r14d
	bt eax, r11d
	mov r11d, dword ptr [rbp - 68]
	setb sil
	xor sil, r10b
	mov r10d, r14d
	or r14b, al
	not r10b
	and r10b, al
	test sil, 1
	movzx eax, r14b
	mov rsi, rbx
	movzx r10d, r10b
	cmovne r10d, eax
	mov rax, qword ptr [rbp - 88]
	mov byte ptr [rbx + r12 + 1], r10b
	mov ebx, dword ptr [rbp - 64]
.L781b1:
	inc edx
	inc r9d
	add r8d, ecx
	add r15d, ebx
	add r13d, r11d
	cmp eax, edx
	je .L780f0
.L781c7:
	movzx r10d, byte ptr [rdi]
	lea r12d, [r10 - 21]
	cmp r12b, -100
	ja .L782cc
	cmp edx, r10d
	jae .L782cc
	cmp ecx, r10d
	jae .L782cc
	imul r10d, ecx
	add r10d, edx
	mov r12d, r10d
	and r10d, 7
	shr r12d, 3
	movzx r12d, byte ptr [rdi + r12 + 1]
	bt r12d, r10d
	jb .L781b1
	mov r10d, r8d
	mov eax, 2863311531
	imul r10, rax
	mov rax, qword ptr [rbp - 80]
	shr r10, 33
	lea r12d, [r10 + 2*r10]
	lea r10, [rip + jpt_78236]
	movsxd r14, dword ptr [r10 + 4*rax]
	movzx eax, byte ptr [rbp - 41]
	add r14, r10
	mov r10d, eax
	jmp r14
	lea r10d, [rcx + rdx]
	jmp .L78146
	movzx r10d, dl
	imul r10d, r10d, 171
	shr r10d, 9
	lea r10d, [r10 + 2*r10]
	neg r10d
	add r10b, dl
	sete r10b
	jmp .L7814a
	movzx r10d, r9w
	lea r14d, [rcx + rdx]
	imul r10d, r10d, 43691
	shr r10d, 17
	lea r10d, [r10 + 2*r10]
	neg r10d
	add r14w, r10w
	sete r10b
	jmp .L7814a
	mov r10d, r13d
	sub r10d, r12d
	add r10d, ecx
	jmp .L78146
	mov r10d, r8d
	mov r14d, r8d
	sub r10d, r12d
	and r14d, 1
	or r14d, r10d
	sete r10b
	jmp .L7814a
	mov r10d, r15d
	sub r10d, r12d
	jmp .L78146
.L782bd:
	add rsp, 56
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L782cc:
	lea rdi, [rip + aGetmodulebound]
	lea rsi, [rip + aVendorQrcodege]
	lea rcx, [rip + a21QrsizeQrsize]
	mov edx, 774
	.byte 0x67,0xe8,0x04,0xb2,0xff,0xff
	ud2
.L782ee:
	lea rdi, [rip + aApplymask]
	lea rsi, [rip + aVendorQrcodege]
	lea rcx, [rip + a0IntMaskIntMas]
	mov edx, 611
	.byte 0x67,0xe8,0xe2,0xb1,0xff,0xff
	ud2
.L78310:
	lea rdi, [rip + aQrcodegenGetsi]
	lea rsi, [rip + aVendorQrcodege]
	lea rcx, [rip + aQrcodeNull]
	mov edx, 755
	.byte 0x67,0xe8,0xc0,0xb1,0xff,0xff
	ud2
.L78332:
	lea rdi, [rip + aQrcodegenGetsi]
	lea rsi, [rip + aVendorQrcodege]
	lea rcx, [rip + aQrcodegenVersi_0]
	mov edx, 758
	.byte 0x67,0xe8,0x9e,0xb1,0xff,0xff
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
	.size applyMask_780a0, . - applyMask_780a0
.endif

// Draws the error level and mask format bits into a QR grid.
.ifndef FROM_C_drawFormatBits_78360
	.section .text.drawFormatBits_78360,"ax",@progbits
	.globl drawFormatBits_78360
	.type drawFormatBits_78360,@function
drawFormatBits_78360:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 104
	test esi, esi
	js .L78a7d
	movsxd rax, edi
	lea rcx, [rip + qr_code_data_ab6380]
	mov r14, rdx
	mov r12d, dword ptr [rcx + 4*rax]
	shl r12d, 3
	or r12d, esi
	mov ecx, r12d
	lea eax, [r12 + r12]
	shl r12d, 10
	sar ecx, 9
	imul ecx, ecx, 1335
	xor ecx, eax
	lea eax, [rcx + rcx]
	sar ecx, 9
	imul ecx, ecx, 1335
	xor ecx, eax
	lea eax, [rcx + rcx]
	sar ecx, 9
	imul ecx, ecx, 1335
	xor ecx, eax
	lea eax, [rcx + rcx]
	sar ecx, 9
	imul ecx, ecx, 1335
	xor ecx, eax
	lea eax, [rcx + rcx]
	sar ecx, 9
	imul ecx, ecx, 1335
	xor ecx, eax
	lea eax, [rcx + rcx]
	sar ecx, 9
	imul ecx, ecx, 1335
	xor ecx, eax
	lea eax, [rcx + rcx]
	sar ecx, 9
	imul ecx, ecx, 1335
	xor ecx, eax
	lea eax, [rcx + rcx]
	sar ecx, 9
	imul ecx, ecx, 1335
	xor ecx, eax
	lea eax, [rcx + rcx]
	sar ecx, 9
	imul ecx, ecx, 1335
	xor ecx, eax
	lea r10d, [rcx + rcx]
	sar ecx, 9
	imul edx, ecx, 1335
	xor r10d, edx
	or r12d, r10d
	cmp r12d, 32767
	ja .L78a9f
	movzx ebx, byte ptr [r14]
	lea ecx, [rbx - 21]
	cmp cl, -99
	jae .L78ac1
	lea eax, [rbx + 2*rbx]
	lea r9d, [8*rbx]
	movzx ecx, byte ptr [r14 + 2]
	and edx, 1
	lea r13d, [rbx + 8]
	mov sil, 1
	mov r11b, -2
	lea r8d, [rbx + 2*rbx + 8]
	mov dword ptr [rbp - 68], r10d
	vmovdqa ymm1, ymmword ptr [rip + qr_code_block_aed700]
	and al, 7
	sub r9d, ebx
	shr r13d, 3
	mov qword ptr [rbp - 64], rdx
	shr r8d, 3
	mov dword ptr [rbp - 72], eax
	lea eax, [4*rbx]
	and al, 4
	mov dword ptr [rbp - 76], eax
	lea eax, [rbx + 4*rbx + 8]
	and cl, -2
	shr eax, 3
	add ecx, edx
	lea edx, [4*rbx + 8]
	mov qword ptr [rbp - 104], rax
	lea eax, [rbx + 4*rbx]
	mov byte ptr [r14 + 2], cl
	mov ecx, ebx
	shr edx, 3
	and al, 7
	movzx edi, byte ptr [r14 + r13 + 1]
	and cl, 7
	mov dword ptr [rbp - 80], eax
	lea eax, [r9 + 8]
	shl sil, cl
	mov ecx, ebx
	and r9b, 7
	shr eax, 3
	rol r11b, cl
	lea ecx, [rbx + rbx + 8]
	mov qword ptr [rbp - 112], rax
	mov eax, r10d
	shr r10d
	shr ecx, 3
	shr al, 7
	and r11b, dil
	or sil, dil
	lea edi, [rbx + rbx]
	and r10b, -128
	mov byte ptr [rbp - 41], al
	lea eax, [rbx - 1]
	and dil, 6
	movzx r11d, r11b
	movzx esi, sil
	mov r15d, eax
	mov qword ptr [rbp - 136], rax
	and al, 7
	shr r15d, 3
	mov dword ptr [rbp - 88], eax
	lea eax, [rbx - 2]
	add r15, rbx
	mov qword ptr [rbp - 128], rax
	mov qword ptr [rbp - 120], r15
	mov r15d, eax
	and al, 7
	mov dword ptr [rbp - 84], eax
	mov eax, r12d
	shr r15d, 3
	xor eax, 21522
	add r15, rbx
	test al, 2
	mov qword ptr [rbp - 56], r15
	mov r15d, dword ptr [rbp - 68]
	cmove esi, r11d
	mov byte ptr [r14 + r13 + 1], sil
	mov esi, 1
	mov r13d, 1
	movzx r11d, byte ptr [r14 + rcx + 1]
	shlx esi, esi, edi
	mov edi, esi
	vmovd xmm0, r15d
	not dil
	and dil, r11b
	or r11b, sil
	test r15b, 4
	vpinsrd xmm0, xmm0, r12d, 1
	movzx esi, dil
	movzx edi, r11b
	vpermd ymm0, ymm1, ymm0
	vpxor ymm0, ymm0, ymmword ptr [rip + qr_code_block_ae9f60]
	vpxor xmm1, xmm1, xmm1
	cmove edi, esi
	vpand ymm0, ymm0, ymmword ptr [rip + qr_code_block_aebb80]
	mov byte ptr [r14 + rcx + 1], dil
	mov ecx, dword ptr [rbp - 72]
	movzx edi, byte ptr [r14 + r8 + 1]
	shlx ecx, r13d, ecx
	mov esi, ecx
	not sil
	and sil, dil
	or dil, cl
	test r15b, 8
	vpcmpeqd ymm0, ymm0, ymm1
	movzx ecx, sil
	movzx esi, dil
	vmovmskps r11d, ymm0
	cmove esi, ecx
	mov ecx, dword ptr [rbp - 76]
	mov byte ptr [r14 + r8 + 1], sil
	movzx edi, byte ptr [r14 + rdx + 1]
	shlx ecx, r13d, ecx
	mov esi, ecx
	not sil
	and sil, dil
	or dil, cl
	test al, 16
	movzx ecx, sil
	movzx esi, dil
	cmove esi, ecx
	mov ecx, dword ptr [rbp - 80]
	mov byte ptr [r14 + rdx + 1], sil
	mov rdx, qword ptr [rbp - 104]
	shlx ecx, r13d, ecx
	movzx edi, byte ptr [r14 + rdx + 1]
	mov esi, ecx
	not sil
	and sil, dil
	or dil, cl
	test r15b, 32
	movzx ecx, sil
	movzx esi, dil
	cmove esi, ecx
	shlx ecx, r13d, r9d
	mov byte ptr [r14 + rdx + 1], sil
	mov rdx, qword ptr [rbp - 112]
	mov esi, ecx
	not sil
	movzx edi, byte ptr [r14 + rdx + 1]
	and sil, dil
	or dil, cl
	test r15b, 64
	movzx ecx, sil
	movzx esi, dil
	cmove esi, ecx
	mov byte ptr [r14 + rdx + 1], sil
	mov edx, eax
	movzx esi, byte ptr [r14 + rbx + 2]
	movzx ecx, byte ptr [r14 + rbx + 1]
	mov dword ptr [rbp - 92], edx
	and sil, -2
	add sil, byte ptr [rbp - 41]
	and cl, 64
	or cl, r10b
	test r11b, 8
	sete dil
	test r11b, 16
	mov byte ptr [r14 + rbx + 2], sil
	sete sil
	test r11b, 32
	sete r8b
	test r11b, 64
	sete r9b
	test r11b, -128
	sete r10b
	shl r9b, 4
	shl r8b, 3
	shl sil, 2
	add dil, dil
	shl r10b, 5
	or r10b, cl
	or r9b, r10b
	mov r10d, r15d
	or r8b, r9b
	cmp eax, 16384
	mov eax, 1
	setae cl
	or sil, r8b
	mov r8, qword ptr [rbp - 120]
	or sil, dil
	or sil, cl
	mov ecx, dword ptr [rbp - 88]
	mov byte ptr [r14 + rbx + 1], sil
	movzx edi, byte ptr [r14 + r8 + 1]
	shlx ecx, eax, ecx
	mov esi, ecx
	not sil
	and sil, dil
	or dil, cl
	cmp dword ptr [rbp - 64], 0
	mov ecx, dword ptr [rbp - 84]
	movzx esi, sil
	movzx edi, dil
	shlx ecx, eax, ecx
	cmove edi, esi
	mov esi, ecx
	mov byte ptr [r14 + r8 + 1], dil
	mov r8, qword ptr [rbp - 56]
	not sil
	movzx edi, byte ptr [r14 + r8 + 1]
	and sil, dil
	or dil, cl
	test dl, 2
	movzx ecx, sil
	movzx edi, dil
	cmove edi, ecx
	lea ecx, [rbx - 3]
	mov esi, ecx
	mov byte ptr [r14 + r8 + 1], dil
	mov qword ptr [rbp - 64], rcx
	and cl, 7
	shr esi, 3
	shlx ecx, eax, ecx
	add rsi, rbx
	mov edi, ecx
	movzx r8d, byte ptr [r14 + rsi + 1]
	not dil
	and dil, r8b
	or r8b, cl
	test r15b, 4
	movzx ecx, dil
	movzx edi, r8b
	lea r8d, [rbx - 4]
	cmove edi, ecx
	mov ecx, r8d
	mov qword ptr [rbp - 56], r8
	shr ecx, 3
	mov byte ptr [r14 + rsi + 1], dil
	mov esi, r8d
	add rcx, rbx
	and sil, 7
	movzx r8d, byte ptr [r14 + rcx + 1]
	shlx esi, eax, esi
	mov edi, esi
	not dil
	and dil, r8b
	or r8b, sil
	test r15b, 8
	lea r15d, [rbx - 5]
	movzx esi, dil
	movzx edi, r8b
	cmove edi, esi
	mov esi, r15d
	mov byte ptr [r14 + rcx + 1], dil
	mov ecx, r15d
	and sil, 7
	shr ecx, 3
	shlx esi, eax, esi
	add rcx, rbx
	mov edi, esi
	movzx r8d, byte ptr [r14 + rcx + 1]
	not dil
	and dil, r8b
	or r8b, sil
	test dl, 16
	mov dl, 1
	movzx esi, dil
	movzx edi, r8b
	lea r8d, [rbx - 6]
	cmove edi, esi
	mov esi, r8d
	mov byte ptr [r14 + rcx + 1], dil
	mov ecx, r8d
	and sil, 7
	shr ecx, 3
	shlx esi, eax, esi
	add rcx, rbx
	mov edi, esi
	movzx r9d, byte ptr [r14 + rcx + 1]
	not dil
	and dil, r9b
	or r9b, sil
	test r10b, 32
	lea r10d, [rbx - 8]
	movzx esi, r9b
	movzx edi, dil
	mov r9d, r10d
	cmove esi, edi
	shr r9d, 3
	mov byte ptr [r14 + rcx + 1], sil
	lea esi, [rbx - 7]
	add r9, rbx
	mov edi, esi
	mov ecx, esi
	shr edi, 3
	and cl, 7
	add rdi, rbx
	shlx ecx, eax, ecx
	mov al, -2
	movzx r13d, byte ptr [r14 + rdi + 1]
	mov r12d, ecx
	not r12b
	and r12b, r13b
	or r13b, cl
	mov ecx, ebx
	and cl, 7
	shl dl, cl
	mov ecx, ebx
	rol al, cl
	movzx ecx, r12b
	test r11b, 4
	movzx r12d, r13b
	cmovne r12d, ecx
	mov byte ptr [r14 + rdi + 1], r12b
	mov edi, 1
	movzx ecx, byte ptr [r14 + r9 + 1]
	and al, cl
	or dl, cl
	test r11b, 2
	movzx eax, al
	movzx ecx, dl
	cmovne ecx, eax
	imul esi, ebx
	mov byte ptr [r14 + r9 + 1], cl
	lea eax, [rsi + 8]
	and sil, 7
	shr eax, 3
	shlx ecx, edi, esi
	movzx esi, byte ptr [r14 + rax + 1]
	mov edx, ecx
	not dl
	and dl, sil
	or sil, cl
	test r11b, 1
	movzx ecx, dl
	movzx edx, sil
	cmovne edx, ecx
	imul r8d, ebx
	mov byte ptr [r14 + rax + 1], dl
	lea eax, [r8 + 8]
	and r8b, 7
	shr eax, 3
	shlx ecx, edi, r8d
	movzx esi, byte ptr [r14 + rax + 1]
	mov edx, ecx
	not dl
	and dl, sil
	or sil, cl
	test r11b, -128
	movzx ecx, dl
	movzx edx, sil
	cmovne edx, ecx
	imul r15d, ebx
	mov byte ptr [r14 + rax + 1], dl
	lea eax, [r15 + 8]
	and r15b, 7
	shr eax, 3
	shlx ecx, edi, r15d
	movzx edx, byte ptr [r14 + rax + 1]
	mov esi, ecx
	not sil
	and sil, dl
	or dl, cl
	test r11b, 64
	movzx ecx, sil
	movzx edx, dl
	cmovne edx, ecx
	mov rcx, qword ptr [rbp - 56]
	mov byte ptr [r14 + rax + 1], dl
	imul ecx, ebx
	lea eax, [rcx + 8]
	and cl, 7
	shr eax, 3
	shlx ecx, edi, ecx
	movzx edx, byte ptr [r14 + rax + 1]
	mov esi, ecx
	not sil
	and sil, dl
	or dl, cl
	test r11b, 32
	movzx ecx, sil
	movzx edx, dl
	cmovne edx, ecx
	mov rcx, qword ptr [rbp - 64]
	mov byte ptr [r14 + rax + 1], dl
	imul ecx, ebx
	lea eax, [rcx + 8]
	and cl, 7
	shr eax, 3
	shlx ecx, edi, ecx
	movzx edx, byte ptr [r14 + rax + 1]
	mov esi, ecx
	not sil
	and sil, dl
	or dl, cl
	test r11b, 16
	movzx ecx, sil
	movzx edx, dl
	cmovne edx, ecx
	mov rcx, qword ptr [rbp - 128]
	mov byte ptr [r14 + rax + 1], dl
	imul ecx, ebx
	lea eax, [rcx + 8]
	and cl, 7
	shr eax, 3
	shlx ecx, edi, ecx
	movzx edx, byte ptr [r14 + rax + 1]
	mov esi, ecx
	not sil
	and sil, dl
	or dl, cl
	test r11b, 8
	movzx ecx, sil
	movzx edx, dl
	cmovne edx, ecx
	mov rcx, qword ptr [rbp - 136]
	mov byte ptr [r14 + rax + 1], dl
	imul ecx, ebx
	lea eax, [rcx + 8]
	and cl, 7
	shr eax, 3
	shlx ecx, edi, ecx
	movzx edx, byte ptr [r14 + rax + 1]
	mov esi, ecx
	not sil
	and sil, dl
	or dl, cl
	cmp dword ptr [rbp - 92], 16384
	movzx ecx, dl
	movzx edx, sil
	cmovae edx, ecx
	imul r10d, ebx
	mov byte ptr [r14 + rax + 1], dl
	lea eax, [r10 + 8]
	and r10b, 7
	shlx ecx, edi, r10d
	shr eax, 3
	or byte ptr [r14 + rax + 1], cl
	add rsp, 104
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
.L78a7d:
	lea rdi, [rip + aDrawformatbits]
	lea rsi, [rip + aVendorQrcodege]
	lea rcx, [rip + a0IntMaskIntMas]
	mov edx, 521
	.byte 0x67,0xe8,0x53,0xaa,0xff,0xff
	ud2
.L78a9f:
	lea rdi, [rip + aDrawformatbits]
	lea rsi, [rip + aVendorQrcodege]
	lea rcx, [rip + aBits150]
	mov edx, 528
	.byte 0x67,0xe8,0x31,0xaa,0xff,0xff
	ud2
.L78ac1:
	lea rdi, [rip + aSetmodulebound]
	lea rsi, [rip + aVendorQrcodege]
	lea rcx, [rip + a21QrsizeQrsize]
	mov edx, 783
	.byte 0x67,0xe8,0x0f,0xaa,0xff,0xff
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
	.size drawFormatBits_78360, . - drawFormatBits_78360
.endif
