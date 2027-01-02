// The exact code of modhost/mp3.c, function by function. Assembled, it is byte for byte what the original has.
	.include "modhost/names.inc"
	.intel_syntax noprefix

// Clears the header byte of the MP3 decoder state.
.ifndef FROM_C_reset_mp3_decoder
	.section .text.reset_mp3_decoder,"ax",@progbits
	.globl reset_mp3_decoder
	.type reset_mp3_decoder,@function
reset_mp3_decoder:
	push rbp
	mov rbp, rsp
	mov byte ptr [rdi + 6152], 0
	pop rbp
	ret
	nop dword ptr [rax]
	.size reset_mp3_decoder, . - reset_mp3_decoder
.endif

// minimp3: decodes one MP3 frame into samples.
.ifndef FROM_C_mp3dec_decode_frame
	.section .text.mp3dec_decode_frame,"ax",@progbits
	.globl mp3dec_decode_frame
	.type mp3dec_decode_frame,@function
mp3dec_decode_frame:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 17384
	mov qword ptr [rbp - 168], r8
	mov qword ptr [rbp - 184], rcx
	mov r14d, edx
	mov rbx, rsi
	mov qword ptr [rbp - 64], rdi
	lea rdi, [rbp - 1248]
	mov edx, 78
	xor esi, esi
	call memset
	cmp r14d, 5
	jl .L1fad5
	mov rax, qword ptr [rbp - 64]
	cmp byte ptr [rax + 6152], -1
	jne .L1f4af
	cmp byte ptr [rbx], -1
	je .L1fb0c
.L1f4af:
	mov edx, 6668
	mov rdi, qword ptr [rbp - 64]
	xor esi, esi
	call memset
	lea eax, [r14 - 4]
	mov qword ptr [rbp - 48], r14
	mov ecx, r14d
	mov qword ptr [rbp - 128], rcx
	mov r13d, 12
	xor r12d, r12d
	mov qword ptr [rbp - 80], rbx
	mov r11, rax
	mov r14, rbx
	mov qword ptr [rbp - 56], rax
	jmp .L1f512
.L1f4e7:
	mov rax, qword ptr [rbp - 64]
	mov dword ptr [rax + 6148], 0
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1f500:
	inc r12
	inc r14
	inc r13d
	cmp r12, r11
	je .L1faea
.L1f512:
	cmp byte ptr [r14], -1
	jne .L1f500
	movzx edx, byte ptr [r14 + 1]
	mov r8d, edx
	not r8d
	test r8b, -16
	setne al
	mov ecx, edx
	and ecx, -2
	cmp ecx, 226
	setne cl
	mov edi, edx
	and dil, 6
	je .L1f500
	and al, cl
	jne .L1f500
	movzx esi, byte ptr [r14 + 2]
	mov eax, esi
	not eax
	test al, -16
	je .L1f500
	mov eax, esi
	and eax, 12
	cmp eax, 12
	je .L1f500
	mov eax, edx
	and eax, 14
	cmp eax, 2
	sete cl
	mov eax, 1152
	shr eax, cl
	imul eax, eax, 250
	mov ecx, edx
	shr ecx, 3
	and ecx, 1
	mov r9d, edx
	shr r9d
	and r9d, 3
	dec r9d
	movsxd r9, r9d
	mov r10d, esi
	shr r10d, 4
	lea r11, [rcx + 8*rcx]
	lea r11, [r11 + 4*r11]
	lea r15, [rip + mp3_data_184940]
	add r11, r15
	lea r9, [r9 + 4*r9]
	lea r9, [r9 + 2*r9]
	add r9, r11
	test r8b, 6
	movzx r8d, byte ptr [r10 + r9]
	mov r9d, 96000
	cmove eax, r9d
	mov r9d, esi
	and r9d, 12
	lea r10, [rip + mp3_data_184930]
	mov r9d, dword ptr [r9 + r10]
	xor cl, 1
	shr r9d, cl
	imul eax, r8d
	test dl, 16
	sete cl
	shr r9d, cl
	xor r8d, r8d
	xor edx, edx
	div r9d
	mov ebx, eax
	and ebx, 134217724
	xor ecx, ecx
	cmp dil, 6
	sete dl
	cmovne ebx, eax
	test ebx, ebx
	jne .L1f611
	mov rax, qword ptr [rbp - 64]
	mov ebx, dword ptr [rax + 6148]
.L1f611:
	test sil, 2
	mov cl, dl
	lea eax, [rcx + 2*rcx + 1]
	cmove eax, r8d
	add eax, ebx
	mov qword ptr [rbp - 88], rax
	test ebx, ebx
	mov r11, qword ptr [rbp - 56]
	je .L1f860
.L1f631:
	test r8b, r8b
	jne .L1faaa
	mov rax, qword ptr [rbp - 88]
	add eax, r12d
	cmp eax, dword ptr [rbp - 48]
	jg .L1faaa
	mov dword ptr [rbp - 120], eax
	mov r10, qword ptr [rbp - 128]
	sub r10, r12
	movzx eax, byte ptr [r14 + 1]
	movzx esi, byte ptr [r14 + 2]
	xor ecx, ecx
	xor r15d, r15d
	mov dword ptr [rbp - 136], ebx
	mov qword ptr [rbp - 144], r10
.L1f670:
	mov dword ptr [rbp - 104], ecx
	movzx edi, al
	mov edx, edi
	mov eax, edi
	and eax, 14
	cmp eax, 2
	sete cl
	mov eax, 1152
	shr eax, cl
	not edx
	test dl, 6
	mov ecx, 384
	cmove eax, ecx
	mov ecx, edi
	shr ecx, 3
	and ecx, 1
	mov edx, edi
	shr edx
	and edx, 3
	dec edx
	movsxd rdx, edx
	lea r8, [rcx + 8*rcx]
	lea r8, [r8 + 4*r8]
	lea r9, [rip + mp3_data_184940]
	add r8, r9
	lea rdx, [rdx + 4*rdx]
	lea rdx, [rdx + 2*rdx]
	add rdx, r8
	mov r8d, esi
	shr r8b, 4
	movzx r8d, r8b
	movzx edx, byte ptr [r8 + rdx]
	mov r8d, esi
	shr r8b, 2
	and r8b, 3
	movzx r8d, r8b
	lea r9, [rip + mp3_data_184930]
	mov r8d, dword ptr [r9 + 4*r8]
	xor cl, 1
	shr r8d, cl
	imul edx, eax
	imul eax, edx, 250
	test dil, 16
	sete cl
	shr r8d, cl
	xor edx, edx
	div r8d
	not dil
	mov ecx, eax
	and ecx, 134217724
	xor edx, edx
	test dil, 6
	cmovne ecx, eax
	sete dl
	test ecx, ecx
	cmove ecx, ebx
	test sil, 2
	mov eax, r15d
	lea r15d, [rdx + 2*rdx + 1]
	mov edx, 0
	cmove r15d, edx
	add r15d, eax
	lea eax, [rcx + r15]
	add eax, 4
	cdqe
	cmp r10, rax
	jl .L1faa0
	add r15d, ecx
	movsxd rax, r15d
	lea rbx, [r14 + rax]
	movzx eax, byte ptr [r14 + rax]
	test al, al
	jne .L1f780
	cmp byte ptr [rbx + 1], 0
	jne .L1f780
	cmp byte ptr [rbx + 2], 0
	jne .L1f780
	cmp byte ptr [rbx + 3], 0
	je .L1faa0
	nop
.L1f780:
	mov rdx, qword ptr [rbp - 48]
	sub edx, r15d
	sub edx, r12d
	cmp edx, 128
	jne .L1f7b8
	mov edx, 3
	mov rdi, rbx
	lea rsi, [rip + aTag]
	call memcmp
	mov r10, qword ptr [rbp - 144]
	test eax, eax
	je .L1faa0
	movzx eax, byte ptr [rbx]
.L1f7b8:
	cmp al, -1
	jne .L1fa9a
	movzx eax, byte ptr [rbx + 1]
	mov ecx, eax
	not ecx
	test cl, -16
	setne cl
	mov edx, eax
	and edx, -2
	cmp edx, 226
	setne dl
	test al, 6
	je .L1fa9a
	and cl, dl
	jne .L1fa9a
	movzx esi, byte ptr [rbx + 2]
	mov ecx, esi
	not ecx
	test cl, -16
	je .L1fa9a
	mov ecx, esi
	and ecx, 12
	cmp ecx, 12
	mov r11, qword ptr [rbp - 56]
	je .L1faaa
	movzx ecx, byte ptr [r14 + 1]
	xor cl, al
	cmp cl, 1
	ja .L1faaa
	movzx ecx, byte ptr [r14 + 2]
	mov edx, ecx
	xor dl, sil
	test dl, 12
	jne .L1faaa
	cmp cl, 16
	setb cl
	cmp sil, 16
	setb dl
	xor dl, cl
	jne .L1faaa
	mov ecx, dword ptr [rbp - 104]
	dec ecx
	cmp ecx, -10
	mov ebx, dword ptr [rbp - 136]
	jne .L1f670
	jmp .L1fc6e
.L1f860:
	mov rax, r11
	sub rax, r12
	mov ecx, 4
	mov edx, 8
	mov esi, r13d
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1f880:
	cmp rdx, rax
	jge .L1faaa
	xor ebx, ebx
	cmp byte ptr [r14 + rcx], -1
	jne .L1f920
	movzx edi, byte ptr [r14 + rcx + 1]
	mov r8d, edi
	not r8d
	test r8b, -16
	setne r8b
	mov r9d, edi
	and r9d, -2
	cmp r9d, 226
	setne r9b
	mov r10d, edi
	and r10b, 6
	je .L1f920
	and r8b, r9b
	jne .L1f920
	mov r15, r11
	movzx r11d, byte ptr [r14 + rcx + 2]
	mov r8d, r11d
	not r8d
	test r8b, -16
	je .L1f90e
	mov r8d, r11d
	and r8d, 12
	cmp r8d, 12
	je .L1f90e
	movzx r9d, byte ptr [r14 + 1]
	mov r8d, r9d
	xor r8b, dil
	cmp r8b, 1
	ja .L1f90e
	movzx edi, byte ptr [r14 + 2]
	mov r8d, edi
	xor r8b, r11b
	test r8b, 12
	je .L1f94a
.L1f90e:
	mov r11, r15
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1f920:
	test ebx, ebx
	sete r8b
	cmp rcx, 2302
	ja .L1f631
	inc rcx
	add esi, 2
	add rdx, 2
	test ebx, ebx
	je .L1f880
	jmp .L1f631
.L1f94a:
	cmp dil, 16
	setb r8b
	cmp r11b, 16
	setb bl
	xor bl, r8b
	je .L1f966
.L1f95e:
	mov r11, qword ptr [rbp - 56]
	xor ebx, ebx
	jmp .L1f920
.L1f966:
	mov r8d, r9d
	not r8b
	and r8b, 6
	xor ebx, ebx
	neg r8b
	mov r8d, 0
	sbb r8d, r8d
	or r8d, -4
	test dil, 2
	cmove r8d, ebx
	xor ebx, ebx
	cmp r10b, 6
	sete bl
	test r11b, 2
	lea r10d, [rbx + 2*rbx + 1]
	mov ebx, 0
	cmove r10d, ebx
	lea r11d, [rsi + r10]
	add r11d, r8d
	cmp r11d, dword ptr [rbp - 48]
	jle .L1f9bb
	mov r11, qword ptr [rbp - 56]
	jmp .L1f920
.L1f9bb:
	add r10d, r8d
	add r10d, ecx
	lea r11, [r14 + r10]
	cmp byte ptr [rcx + r11], -1
	mov r11, qword ptr [rbp - 56]
	jne .L1f920
	lea r11, [r14 + r10]
	movzx r11d, byte ptr [rcx + r11 + 1]
	mov ebx, r11d
	not ebx
	test bl, -16
	setne bl
	mov r15d, r11d
	and r15d, -2
	cmp r15d, 226
	setne r15b
	test r11b, 6
	je .L1f95e
	and bl, r15b
	jne .L1f95e
	xor r9b, r11b
	cmp r9b, 1
	mov r11, qword ptr [rbp - 56]
	mov ebx, 0
	ja .L1f920
	add r10, r14
	movzx r9d, byte ptr [rcx + r10 + 2]
	mov r10d, r9d
	and r10d, -16
	cmp r10d, 240
	je .L1f920
	mov r10d, r9d
	and r10d, 12
	cmp r10d, 12
	je .L1f920
	mov r15, r11
	cmp dil, 16
	setb r10b
	cmp r9b, 16
	setb r11b
	xor r11b, r10b
	jne .L1f90e
	xor r9b, dil
	and r9b, 12
	mov r11, r15
	jne .L1f920
	add r8, rcx
	mov rdi, qword ptr [rbp - 64]
	mov dword ptr [rdi + 6148], r8d
	mov ebx, r8d
	mov edi, ecx
	mov qword ptr [rbp - 88], rdi
	jmp .L1f920
.L1fa9a:
	mov r11, qword ptr [rbp - 56]
	jmp .L1faaa
.L1faa0:
	cmp dword ptr [rbp - 104], 0
	mov r11, qword ptr [rbp - 56]
	jne .L1fac8
.L1faaa:
	test r12, r12
	jne .L1f4e7
	mov rax, qword ptr [rbp - 48]
	cmp dword ptr [rbp - 88], eax
	jne .L1f4e7
	mov rax, qword ptr [rbp - 48]
	mov qword ptr [rbp - 88], rax
.L1fac8:
	mov r13, qword ptr [rbp - 88]
	lea ecx, [r12 + r13]
	jmp .L1fc75
.L1fad5:
	mov edx, 6668
	mov rdi, qword ptr [rbp - 64]
	xor esi, esi
	call memset
	mov r12d, r14d
	jmp .L1faee
.L1faea:
	mov r12, qword ptr [rbp - 48]
.L1faee:
	mov rax, qword ptr [rbp - 168]
	mov dword ptr [rax], r12d
.L1faf8:
	xor eax, eax
.L1fafa:
	add rsp, 17384
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L1fb0c:
	movzx edi, byte ptr [rbx + 1]
	mov eax, edi
	not eax
	test al, -16
	setne cl
	mov edx, edi
	and edx, -2
	cmp edx, 226
	setne dl
	mov r8d, edi
	and r8b, 6
	je .L1f4af
	and cl, dl
	jne .L1f4af
	movzx esi, byte ptr [rbx + 2]
	mov ecx, esi
	not ecx
	test cl, -16
	je .L1f4af
	mov ecx, esi
	and ecx, 12
	cmp ecx, 12
	je .L1f4af
	mov rcx, qword ptr [rbp - 64]
	movzx ecx, byte ptr [rcx + 6153]
	xor cl, dil
	cmp cl, 1
	ja .L1f4af
	mov rcx, qword ptr [rbp - 64]
	movzx ecx, byte ptr [rcx + 6154]
	mov edx, ecx
	xor dl, sil
	test dl, 12
	jne .L1f4af
	cmp cl, 16
	setb cl
	cmp sil, 16
	setb dl
	xor dl, cl
	jne .L1f4af
	mov ecx, edi
	and ecx, 14
	cmp ecx, 2
	sete cl
	mov edx, 1152
	shr edx, cl
	test al, 6
	mov eax, 384
	cmovne eax, edx
	mov ecx, edi
	shr ecx, 3
	and ecx, 1
	mov edx, edi
	shr edx
	and edx, 3
	dec edx
	movsxd rdx, edx
	mov r9d, esi
	shr r9d, 4
	lea r10, [rcx + 8*rcx]
	lea r10, [r10 + 4*r10]
	lea r11, [rip + mp3_data_184940]
	add r11, r10
	lea rdx, [rdx + 4*rdx]
	lea rdx, [rdx + 2*rdx]
	add rdx, r11
	movzx edx, byte ptr [r9 + rdx]
	imul edx, eax
	mov eax, esi
	and eax, 12
	lea r9, [rip + mp3_data_184930]
	mov r9d, dword ptr [rax + r9]
	xor cl, 1
	shr r9d, cl
	imul eax, edx, 250
	test dil, 16
	sete cl
	shr r9d, cl
	xor r12d, r12d
	xor edx, edx
	div r9d
	mov ecx, eax
	and ecx, 134217724
	xor edx, edx
	cmp r8b, 6
	sete r8b
	cmovne ecx, eax
	test ecx, ecx
	jne .L1fc4d
	mov rax, qword ptr [rbp - 64]
	mov ecx, dword ptr [rax + 6148]
.L1fc4d:
	test sil, 2
	mov dl, r8b
	lea r13d, [rdx + 2*rdx + 1]
	cmove r13d, r12d
	add r13d, ecx
	cmp r13d, r14d
	jne .L232f8
	mov r13d, r14d
	jmp .L1fc8e
.L1fc6e:
	mov r13, qword ptr [rbp - 88]
	mov ecx, dword ptr [rbp - 120]
.L1fc75:
	test r13d, r13d
	mov rbx, qword ptr [rbp - 80]
	mov rax, qword ptr [rbp - 48]
	je .L1faee
	cmp ecx, eax
	jg .L1faee
.L1fc8e:
	mov rax, qword ptr [rbp - 64]
	lea rdi, [rax + 6152]
	movsxd r14, r12d
	lea r15, [rbx + r14]
	mov edx, 4
	mov qword ptr [rbp - 192], rdi
	mov rsi, r15
	call memcpy_import
	lea eax, [r14 + r13]
	mov r8, qword ptr [rbp - 168]
	mov dword ptr [r8], eax
	mov dword ptr [r8 + 4], r14d
	xor eax, eax
	cmp byte ptr [rbx + r14 + 3], -64
	adc eax, 1
	mov dword ptr [r8 + 8], eax
	movzx eax, byte ptr [rbx + r14 + 2]
	and eax, 12
	lea rcx, [rip + mp3_data_184930]
	mov eax, dword ptr [rax + rcx]
	movzx edx, byte ptr [rbx + r14 + 1]
	test dl, 8
	sete cl
	shr eax, cl
	test dl, 16
	sete cl
	shr eax, cl
	mov dword ptr [r8 + 12], eax
	movzx ecx, byte ptr [rbx + r14 + 1]
	shr ecx
	and ecx, 3
	mov eax, 4
	sub eax, ecx
	mov dword ptr [r8 + 16], eax
	movzx eax, byte ptr [rbx + r14 + 1]
	mov edx, eax
	shr edx, 3
	and edx, 1
	shr eax
	and eax, 3
	dec eax
	movsxd rsi, eax
	movzx edi, byte ptr [rbx + r14 + 2]
	shr edi, 4
	lea rax, [rdx + 8*rdx]
	lea rdx, [rax + 4*rax]
	lea rax, [rip + mp3_data_184940]
	add rdx, rax
	lea rsi, [rsi + 4*rsi]
	lea rsi, [rsi + 2*rsi]
	add rsi, rdx
	movzx edx, byte ptr [rdi + rsi]
	add edx, edx
	mov dword ptr [r8 + 20], edx
	cmp qword ptr [rbp - 184], 0
	je .L1fe43
	mov rdx, r13
	lea r13, [r15 + 4]
	mov qword ptr [rbp - 88], rdx
	lea edx, [8*rdx - 32]
	mov qword ptr [rbp - 48], rdx
	movzx r11d, byte ptr [r15 + 1]
	mov edx, r11d
	not edx
	mov r12d, edx
	shl r12d, 4
	and r12d, 16
	cmp cl, 1
	mov qword ptr [rbp - 56], r13
	mov dword ptr [rbp - 80], r11d
	jne .L1fe6c
	movzx eax, byte ptr [r15 + 3]
	xor edi, edi
	mov byte ptr [rbp - 144], al
	cmp al, -64
	mov ebx, 0
	adc ebx, 1
	movzx eax, byte ptr [r15 + 2]
	shr eax, 2
	and eax, 3
	mov ecx, r11d
	shr ecx, 3
	and ecx, 1
	bt r11d, 4
	adc ecx, 0
	lea edx, [rcx + 2*rcx]
	add edx, eax
	cmp edx, 1
	adc edx, -1
	test r11b, 8
	mov qword ptr [rbp - 240], r15
	jne .L1fe99
	lea r15d, [rbx + r12]
	add r15d, 8
	xor esi, esi
	mov r8d, 0
	cmp r15d, dword ptr [rbp - 48]
	jg .L1fe32
	mov eax, ebx
	or eax, 8
	shr r12d, 3
	movzx edi, byte ptr [r13 + r12]
	mov ecx, ebx
	shl edi, cl
	movzx r8d, byte ptr [r13 + r12 + 1]
	mov cl, 16
	sub cl, al
	shr r8d, cl
	or r8d, edi
.L1fe32:
	mov ecx, ebx
	shr r8d, cl
	mov dword ptr [rbp - 160], r8d
	jmp .L1fef6
.L1fe43:
	movzx eax, byte ptr [r15 + 1]
	mov edx, eax
	not edx
	and eax, 14
	cmp eax, 2
	sete cl
	mov esi, 1152
	shr esi, cl
	test dl, 6
	mov eax, 384
	cmovne eax, esi
	jmp .L1fafa
.L1fe6c:
	mov r9, rbx
	movzx esi, byte ptr [r15 + 3]
	mov ecx, esi
	shr ecx, 6
	cmp ecx, 3
	je .L22895
	cmp ecx, 1
	jne .L22899
	shr esi, 2
	and esi, 12
	add esi, 4
	jmp .L2289e
.L1fe99:
	add ebx, ebx
	mov eax, r12d
	or eax, 9
	cmp eax, dword ptr [rbp - 48]
	jg .L1febe
	mov ecx, r12d
	shr ecx, 3
	movzx esi, byte ptr [r13 + rcx]
	movzx ecx, byte ptr [r13 + rcx + 1]
	shr ecx, 7
	lea edi, [rcx + 2*rsi]
.L1febe:
	lea r15d, [r12 + rbx]
	add r15d, 16
	xor esi, esi
	cmp r15d, dword ptr [rbp - 48]
	mov dword ptr [rbp - 160], edi
	jg .L1fef6
	shr eax, 3
	movzx edi, byte ptr [r13 + rax]
	and edi, 127
	mov ecx, ebx
	shl edi, cl
	movzx esi, byte ptr [r13 + rax + 1]
	mov eax, ebx
	or al, 8
	mov cl, 16
	sub cl, al
	shr esi, cl
	or esi, edi
.L1fef6:
	movsxd rcx, edx
	lea rax, [rcx + 2*rcx]
	shl rax, 3
	mov qword ptr [rbp - 152], rcx
	sub rax, rcx
	lea rcx, [rip + mp3_data_1849a0]
	add rcx, rax
	mov qword ptr [rbp - 128], rcx
	xor eax, eax
	mov ecx, r11d
	and cl, 8
	sete al
	lea eax, [rax + 4*rax]
	add eax, 4
	mov qword ptr [rbp - 136], rax
	shr cl, 2
	add cl, 6
	mov byte ptr [rbp - 176], cl
	xor r9d, r9d
	lea r12, [rbp - 14561]
	mov r10d, esi
	jmp .L1ff7b
	.byte 0x0f,0x1f,0x40,0x00
.L1ff50:
	movzx ecx, r8w
	add r9d, ecx
	mov byte ptr [r12 - 1], al
	mov eax, r10d
	shr eax, 12
	and al, 15
	mov byte ptr [r12], al
	shl r10d, 4
	add r12, 32
	mov esi, r10d
	dec ebx
	je .L205ed
.L1ff7b:
	shl r10d, 4
	cmp byte ptr [rbp - 144], -64
	cmovb r10d, esi
	lea edx, [r15 + 12]
	mov r14d, 0
	cmp edx, dword ptr [rbp - 48]
	jg .L1ffef
	mov edi, r15d
	and edi, 7
	mov esi, 255
	mov ecx, edi
	shr esi, cl
	mov eax, r15d
	sar eax, 3
	movsxd r8, eax
	movzx eax, byte ptr [r13 + r8]
	and eax, esi
	lea esi, [rdi + 4]
	mov ecx, esi
	shl eax, cl
	movzx r14d, byte ptr [r13 + r8 + 1]
	cmp edi, 5
	jb .L1ffdf
	add dil, -4
	mov ecx, edi
	shl r14d, cl
	or eax, r14d
	movzx r14d, byte ptr [r13 + r8 + 2]
	jmp .L1ffe4
.L1ffdf:
	add edi, 12
	mov esi, edi
.L1ffe4:
	mov cl, 16
	sub cl, sil
	shr r14d, cl
	or r14d, eax
.L1ffef:
	mov dword ptr [rbp - 104], r14d
	mov word ptr [r12 - 23], r14w
	lea esi, [r15 + 21]
	cmp esi, dword ptr [rbp - 48]
	jle .L2000c
	mov word ptr [r12 - 21], 0
	jmp .L2004c
.L2000c:
	mov eax, edx
	sar eax, 3
	and dl, 7
	mov edi, 255
	mov ecx, edx
	shr edi, cl
	cdqe
	movzx ecx, byte ptr [r13 + rax]
	and edi, ecx
	lea ecx, [rdx + 1]
	shl edi, cl
	movzx eax, byte ptr [r13 + rax + 1]
	xor dl, 7
	mov ecx, edx
	shr eax, cl
	or eax, edi
	mov word ptr [r12 - 21], ax
	cmp eax, 288
	ja .L22933
.L2004c:
	add r15d, 29
	xor r14d, r14d
	mov eax, 0
	cmp r15d, dword ptr [rbp - 48]
	jg .L200a4
	mov edx, esi
	sar edx, 3
	and esi, 7
	mov eax, 255
	mov ecx, esi
	shr eax, cl
	movsxd r8, edx
	movzx ecx, byte ptr [r13 + r8]
	and eax, ecx
	test esi, esi
	je .L20094
	lea edx, [rsi - 1]
	mov edi, eax
	mov ecx, esi
	shl edi, cl
	and edx, -8
	movzx eax, byte ptr [r13 + r8 + 1]
	sub edx, esi
	jmp .L2009b
.L20094:
	mov edx, 4294967288
	xor edi, edi
.L2009b:
	add dl, 8
	mov ecx, edx
	shr eax, cl
	or eax, edi
.L200a4:
	mov byte ptr [r12 - 17], al
	mov rax, qword ptr [rbp - 136]
	lea edx, [r15 + rax]
	cmp edx, dword ptr [rbp - 48]
	jg .L20108
	mov eax, r15d
	sar eax, 3
	movsxd rdi, eax
	and r15d, 7
	mov rax, qword ptr [rbp - 136]
	lea esi, [r15 + rax]
	mov r14d, 255
	mov ecx, r15d
	shr r14d, cl
	movzx eax, byte ptr [r13 + rdi]
	and r14d, eax
	xor eax, eax
	cmp esi, 9
	jb .L200fd
	mov eax, r14d
	movzx r14d, byte ptr [r13 + rdi + 1]
	add esi, -8
	mov ecx, esi
	shl eax, cl
.L200fd:
	mov cl, 8
	sub cl, sil
	shr r14d, cl
	or r14d, eax
.L20108:
	mov word ptr [r12 - 19], r14w
	mov rax, qword ptr [rbp - 128]
	mov qword ptr [r12 - 31], rax
	mov word ptr [r12 - 14], 22
	lea esi, [rdx + 1]
	cmp edx, dword ptr [rbp - 48]
	jge .L20195
	mov eax, edx
	sar eax, 3
	cdqe
	mov ecx, edx
	and cl, 7
	mov edi, 255
	shr edi, cl
	movzx eax, byte ptr [r13 + rax]
	and edi, eax
	xor cl, 7
	shr edi, cl
	test edi, edi
	je .L20195
	lea edi, [rdx + 3]
	cmp edi, dword ptr [rbp - 48]
	jg .L2292d
	mov eax, esi
	sar eax, 3
	and esi, 7
	mov r8d, 255
	mov ecx, esi
	shr r8d, cl
	movsxd rcx, eax
	movzx eax, byte ptr [r13 + rcx]
	and r8d, eax
	cmp esi, 7
	jne .L202c0
	mov eax, r8d
	add eax, r8d
	movzx r8d, byte ptr [r13 + rcx + 1]
	mov esi, 1
	jmp .L202c5
.L20195:
	mov word ptr [r12 - 16], 0
	lea eax, [rdx + 16]
	xor r8d, r8d
	mov r15d, 0
	cmp eax, dword ptr [rbp - 48]
	jg .L20214
	mov dword ptr [rbp - 120], r9d
	mov r9, rbx
	mov edi, esi
	and edi, 7
	mov r15d, 255
	mov ecx, edi
	shr r15d, cl
	sar esi, 3
	movsxd r11, esi
	movzx ebx, byte ptr [r13 + r11]
	and ebx, r15d
	lea esi, [rdi + 7]
	mov ecx, esi
	shl ebx, cl
	movzx r15d, byte ptr [r13 + r11 + 1]
	cmp edi, 2
	jb .L201f9
	dec dil
	mov ecx, edi
	shl r15d, cl
	or ebx, r15d
	movzx r15d, byte ptr [r13 + r11 + 2]
	jmp .L201fe
.L201f9:
	add edi, 15
	mov esi, edi
.L201fe:
	mov cl, 16
	sub cl, sil
	shr r15d, cl
	or r15d, ebx
	mov r11d, dword ptr [rbp - 80]
	mov rbx, r9
	mov r9d, dword ptr [rbp - 120]
.L20214:
	lea esi, [rdx + 20]
	cmp esi, dword ptr [rbp - 48]
	jg .L20261
	sar eax, 3
	mov ecx, edx
	and ecx, 7
	mov r8d, 255
	shr r8d, cl
	movsxd rdi, eax
	movzx eax, byte ptr [r13 + rdi]
	and r8d, eax
	cmp ecx, 5
	jb .L2024e
	add ecx, -4
	mov eax, r8d
	shl eax, cl
	movzx r8d, byte ptr [r13 + rdi + 1]
	jmp .L20253
.L2024e:
	add ecx, 4
	xor eax, eax
.L20253:
	mov dil, 8
	sub dil, cl
	mov ecx, edi
	shr r8d, cl
	or r8d, eax
.L20261:
	mov byte ptr [r12 - 9], r8b
	add edx, 23
	xor eax, eax
	cmp edx, dword ptr [rbp - 48]
	jg .L202b0
	mov edi, esi
	sar edi, 3
	and esi, 7
	mov eax, 255
	mov ecx, esi
	shr eax, cl
	movsxd r8, edi
	movzx ecx, byte ptr [r13 + r8]
	and eax, ecx
	cmp esi, 6
	jb .L202a2
	add esi, -5
	mov edi, eax
	mov ecx, esi
	shl edi, cl
	movzx eax, byte ptr [r13 + r8 + 1]
	jmp .L202a7
.L202a2:
	add esi, 3
	xor edi, edi
.L202a7:
	mov cl, 8
	sub cl, sil
	shr eax, cl
	or eax, edi
.L202b0:
	mov byte ptr [r12 - 8], al
	mov byte ptr [r12 - 7], -1
	jmp .L20510
.L202c0:
	add esi, 2
	xor eax, eax
.L202c5:
	mov cl, 8
	sub cl, sil
	shr r8d, cl
	or r8d, eax
	mov byte ptr [r12 - 16], r8b
	test r8b, r8b
	je .L22933
	lea eax, [rdx + 4]
	xor esi, esi
	cmp eax, dword ptr [rbp - 48]
	jg .L20319
	mov r15d, r9d
	mov r9, rbx
	mov ebx, edi
	sar ebx, 3
	and dil, 7
	mov esi, 255
	mov ecx, edi
	shr esi, cl
	movsxd rcx, ebx
	mov rbx, r9
	mov r9d, r15d
	movzx ecx, byte ptr [r13 + rcx]
	and esi, ecx
	xor dil, 7
	mov ecx, edi
	shr esi, cl
.L20319:
	mov byte ptr [r12 - 15], sil
	mov word ptr [r12 - 9], 65287
	cmp r8b, 2
	jne .L20377
	mov cl, 30
	lea r8, [rip + mp3_data_184ba0]
	movzx edi, byte ptr [rbp - 176]
	test sil, sil
	jne .L20352
	mov byte ptr [r12 - 9], 8
	mov cl, 39
	xor edi, edi
	lea r8, [rip + mp3_data_184a60]
.L20352:
	and r10d, 3855
	mov rsi, qword ptr [rbp - 152]
	lea rsi, [rsi + 4*rsi]
	lea rsi, [r8 + 8*rsi]
	mov qword ptr [r12 - 31], rsi
	mov byte ptr [r12 - 14], dil
	mov byte ptr [r12 - 13], cl
.L20377:
	lea esi, [rdx + 14]
	xor r13d, r13d
	mov r15d, 0
	cmp esi, dword ptr [rbp - 48]
	jg .L203f1
	mov qword ptr [rbp - 120], rbx
	mov r8d, eax
	and r8d, 7
	mov edi, 255
	mov ecx, r8d
	shr edi, cl
	sar eax, 3
	movsxd rbx, eax
	mov r11, qword ptr [rbp - 56]
	movzx eax, byte ptr [r11 + rbx]
	and eax, edi
	lea edi, [r8 + 2]
	mov ecx, edi
	shl eax, cl
	movzx r15d, byte ptr [r11 + rbx + 1]
	cmp r8d, 7
	jne .L203d7
	add r8b, -6
	mov ecx, r8d
	shl r15d, cl
	or eax, r15d
	movzx r15d, byte ptr [r11 + rbx + 2]
	jmp .L203de
.L203d7:
	add r8d, 10
	mov edi, r8d
.L203de:
	mov cl, 16
	sub cl, dil
	shr r15d, cl
	or r15d, eax
	mov r11d, dword ptr [rbp - 80]
	mov rbx, qword ptr [rbp - 120]
.L203f1:
	lea edi, [rdx + 17]
	cmp edi, dword ptr [rbp - 48]
	jg .L20446
	mov eax, esi
	sar eax, 3
	and esi, 7
	mov r13d, 255
	mov ecx, esi
	shr r13d, cl
	movsxd r8, eax
	mov r11, qword ptr [rbp - 56]
	movzx eax, byte ptr [r11 + r8]
	and r13d, eax
	cmp esi, 6
	jb .L20432
	add esi, -5
	mov eax, r13d
	mov ecx, esi
	shl eax, cl
	movzx r13d, byte ptr [r11 + r8 + 1]
	jmp .L20437
.L20432:
	add esi, 3
	xor eax, eax
.L20437:
	mov cl, 8
	sub cl, sil
	shr r13d, cl
	or r13d, eax
	mov r11d, dword ptr [rbp - 80]
.L20446:
	mov byte ptr [r12 - 6], r13b
	lea esi, [rdx + 20]
	xor r8d, r8d
	mov eax, 0
	cmp esi, dword ptr [rbp - 48]
	jg .L204b0
	mov dword ptr [rbp - 120], r9d
	mov r9, rbx
	mov ebx, edi
	sar ebx, 3
	and edi, 7
	mov eax, 255
	mov ecx, edi
	shr eax, cl
	movsxd r13, ebx
	mov r11, qword ptr [rbp - 56]
	movzx ecx, byte ptr [r11 + r13]
	and eax, ecx
	cmp edi, 6
	jb .L20497
	add edi, -5
	mov ebx, eax
	mov ecx, edi
	shl ebx, cl
	movzx eax, byte ptr [r11 + r13 + 1]
	jmp .L2049c
.L20497:
	add edi, 3
	xor ebx, ebx
.L2049c:
	mov cl, 8
	sub cl, dil
	shr eax, cl
	or eax, ebx
	mov r11d, dword ptr [rbp - 80]
	mov rbx, r9
	mov r9d, dword ptr [rbp - 120]
.L204b0:
	mov byte ptr [r12 - 5], al
	add edx, 23
	cmp edx, dword ptr [rbp - 48]
	mov r13, qword ptr [rbp - 56]
	jg .L20507
	mov eax, esi
	sar eax, 3
	and esi, 7
	mov r8d, 255
	mov ecx, esi
	shr r8d, cl
	movsxd rdi, eax
	movzx eax, byte ptr [r13 + rdi]
	and r8d, eax
	cmp esi, 6
	jb .L204f7
	add esi, -5
	mov eax, r8d
	mov ecx, esi
	shl eax, cl
	movzx r8d, byte ptr [r13 + rdi + 1]
	jmp .L204fc
.L204f7:
	add esi, 3
	xor eax, eax
.L204fc:
	mov cl, 8
	sub cl, sil
	shr r8d, cl
	or r8d, eax
.L20507:
	shl r15d, 5
	mov byte ptr [r12 - 4], r8b
.L20510:
	mov eax, r15d
	shr eax, 10
	mov ecx, r15d
	shr ecx, 5
	and cl, 31
	and r15b, 31
	mov byte ptr [r12 - 12], al
	mov byte ptr [r12 - 11], cl
	mov byte ptr [r12 - 10], r15b
	test r11b, 8
	jne .L2054b
	movzx ecx, r14w
	xor eax, eax
	cmp ecx, 500
	setae al
	mov esi, edx
	jmp .L20578
.L2054b:
	lea esi, [rdx + 1]
	xor eax, eax
	cmp edx, dword ptr [rbp - 48]
	jge .L20578
	mov edi, edx
	sar edi, 3
	and dl, 7
	mov eax, 255
	mov ecx, edx
	shr eax, cl
	movsxd rcx, edi
	movzx ecx, byte ptr [r13 + rcx]
	and eax, ecx
	xor dl, 7
	mov ecx, edx
	shr eax, cl
.L20578:
	mov r8d, dword ptr [rbp - 104]
	mov byte ptr [r12 - 3], al
	xor eax, eax
	mov edx, 0
	cmp esi, dword ptr [rbp - 48]
	jge .L205ae
	mov edi, esi
	sar edi, 3
	mov ecx, esi
	and cl, 7
	mov edx, 255
	shr edx, cl
	movsxd rdi, edi
	movzx edi, byte ptr [r13 + rdi]
	and edx, edi
	xor cl, 7
	shr edx, cl
.L205ae:
	mov byte ptr [r12 - 2], dl
	lea r15d, [rsi + 2]
	cmp dword ptr [rbp - 48], r15d
	jl .L1ff50
	inc esi
	mov edx, esi
	sar edx, 3
	and sil, 7
	mov eax, 255
	mov ecx, esi
	shr eax, cl
	movsxd rcx, edx
	movzx ecx, byte ptr [r13 + rcx]
	and eax, ecx
	xor sil, 7
	mov ecx, esi
	shr eax, cl
	jmp .L1ff50
.L205ed:
	mov rax, qword ptr [rbp - 48]
	sub eax, r15d
	mov qword ptr [rbp - 48], rax
	jl .L22933
	add r9d, r15d
	mov rax, qword ptr [rbp - 88]
	add eax, dword ptr [rbp - 160]
	lea eax, [8*rax - 32]
	cmp r9d, eax
	jg .L22933
	mov r13, qword ptr [rbp - 64]
	mov eax, dword ptr [r13 + 6144]
	mov ecx, eax
	mov edx, dword ptr [rbp - 160]
	sub ecx, edx
	cmovge eax, edx
	xor r12d, r12d
	test ecx, ecx
	cmovle ecx, r12d
	lea rsi, [r13 + rcx + 6156]
	lea rdi, [rbp - 17408]
	mov rcx, qword ptr [rbp - 48]
	lea ebx, [rcx + 7]
	test ecx, ecx
	cmovns ebx, ecx
	sar ebx, 3
	movsxd r14, eax
	mov rdx, r14
	call memcpy_import
	lea rdi, [r14 + rbp]
	add rdi, -17408
	lea eax, [r15 + 7]
	test r15d, r15d
	cmovns eax, r15d
	mov r15, r13
	sar eax, 3
	cdqe
	mov rsi, qword ptr [rbp - 56]
	add rsi, rax
	movsxd rbx, ebx
	mov rdx, rbx
	call memcpy_import
	add ebx, r14d
	lea rax, [rbp - 17408]
	mov qword ptr [rbp - 17424], rax
	mov dword ptr [rbp - 17416], 0
	shl ebx, 3
	mov dword ptr [rbp - 17412], ebx
	mov eax, dword ptr [rbp - 160]
	cmp dword ptr [r13 + 6144], eax
	setge byte ptr [rbp - 105]
	jl .L23276
	lea r12, [rbp - 14464]
	lea rax, [r15 + 2304]
	mov qword ptr [rbp - 232], rax
	xor ebx, ebx
	mov al, 1
	mov r14, qword ptr [rbp - 168]
	jmp .L20765
.L206f2:
	mov r14, qword ptr [rbp - 168]
	mov ecx, dword ptr [r14 + 8]
	mov rdi, qword ptr [rbp - 232]
	lea r12, [rbp - 14464]
	mov rsi, r12
	mov edx, 18
	mov rbx, qword ptr [rbp - 184]
	mov r8, rbx
	lea r9, [rbp - 9696]
	call L3_decode_scalefactors_and_huffman
	movsxd rax, dword ptr [r14 + 8]
	lea rax, [rax + 8*rax]
	shl rax, 7
	add rbx, rax
	mov qword ptr [rbp - 184], rbx
	mov rax, qword ptr [rbp - 240]
	movzx eax, byte ptr [rax + 1]
	and al, 8
	shr al, 3
	mov ebx, 1
	test byte ptr [rbp - 220], al
	mov eax, 0
	je .L23261
.L20765:
	mov dword ptr [rbp - 220], eax
	mov edx, 4608
	mov rdi, r12
	xor esi, esi
	call memset
	mov ecx, dword ptr [r14 + 8]
	imul ebx, ecx
	movsxd rdx, ebx
	shl rdx, 5
	lea rax, [rbp - 14592]
	mov qword ptr [rbp - 248], rdx
	lea rbx, [rax + rdx]
	mov qword ptr [rbp - 208], rcx
	test ecx, ecx
	movdqa xmm9, xmmword ptr [rip + mp3_block_16bdf0]
	movdqa xmm10, xmmword ptr [rip + mp3_block_16c420]
	pxor xmm11, xmm11
	movdqa xmm12, xmmword ptr [rip + block_16c3c0]
	movdqa xmm13, xmmword ptr [rip + mp3_block_16b8f0]
	movaps xmm14, xmmword ptr [rip + block_16c1e0]
	movss xmm15, dword ptr [rip + mp3_int_16c544]
	mov qword ptr [rbp - 72], rbx
	jle .L21a18
	mov r12d, dword ptr [rbp - 17416]
	xor ecx, ecx
	jmp .L20826
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L20800:
	mov dword ptr [rbp - 17416], r12d
	mov rcx, qword ptr [rbp - 216]
	inc rcx
	cmp rcx, qword ptr [rbp - 208]
	mov r15, qword ptr [rbp - 64]
	mov rbx, qword ptr [rbp - 72]
	je .L21a18
.L20826:
	mov rsi, rcx
	shl rsi, 5
	xor edi, edi
	cmp byte ptr [rbx + rsi + 17], 0
	sete dil
	cmp byte ptr [rbx + rsi + 18], 1
	sbb rdi, -1
	movzx r9d, word ptr [rbx + rsi + 8]
	lea rax, [rdi + 8*rdi]
	lea rax, [rax + 2*rax]
	mov rdx, rcx
	lea rcx, [rip + mp3_data_184ce0]
	add rdi, rcx
	add rdi, rax
	mov qword ptr [rbp - 48], rdi
	movzx r13d, byte ptr [rbx + rsi + 29]
	test byte ptr [r15 + 6153], 8
	mov qword ptr [rbp - 200], rsi
	mov qword ptr [rbp - 216], rdx
	jne .L20950
	test rdx, rdx
	setne al
	movzx ecx, byte ptr [r15 + 6155]
	and cl, 16
	shr cl, 4
	and cl, al
	movzx eax, word ptr [rbx + rsi + 12]
	shr eax, cl
	test cl, cl
	mov r10d, 0
	mov ecx, 12
	cmovne r10, rcx
	lea r15, [rip + mp3_data_184d40]
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L208c0:
	mov ecx, eax
	movzx esi, byte ptr [r10 + r15 + 3]
	movzx edi, byte ptr [r10 + r15 + 2]
	mov r14d, edi
	imul r14d, esi
	movzx r8d, byte ptr [r10 + r15 + 1]
	mov ebx, r14d
	imul ebx, r8d
	movzx r11d, byte ptr [r10 + r15]
	mov edx, ebx
	imul edx, r11d
	add r10, 4
	sub eax, edx
	jns .L208c0
	mov eax, ecx
	xor edx, edx
	div esi
	mov esi, edx
	xor edx, edx
	div edi
	mov edi, edx
	mov eax, ecx
	xor edx, edx
	div r14d
	xor edx, edx
	div r8d
	mov r8d, edx
	mov eax, ecx
	xor edx, edx
	div ebx
	xor edx, edx
	div r11d
	mov byte ptr [rbp - 89], sil
	mov byte ptr [rbp - 90], dil
	mov byte ptr [rbp - 91], r8b
	mov byte ptr [rbp - 92], dl
	and r10d, -4
	add qword ptr [rbp - 48], r10
	mov r14d, 4294967280
	lea rbx, [rbp - 1168]
	mov rcx, qword ptr [rbp - 72]
	mov rsi, qword ptr [rbp - 200]
	jmp .L20983
	.byte 0x66,0x90
.L20950:
	movzx r14d, byte ptr [rbx + rsi + 31]
	movzx eax, word ptr [rbx + rsi + 12]
	lea rcx, [rip + mp3_data_16b590]
	movzx eax, byte ptr [rax + rcx]
	mov ecx, eax
	shr cl, 2
	mov byte ptr [rbp - 92], cl
	mov byte ptr [rbp - 91], cl
	and al, 3
	mov byte ptr [rbp - 90], al
	mov byte ptr [rbp - 89], al
	mov rcx, rbx
	lea rbx, [rbp - 1168]
.L20983:
	lea rax, [rcx + rsi]
	mov qword ptr [rbp - 192], rax
	movsxd r12, r12d
	add r12, r9
	mov qword ptr [rbp - 136], r12
	imul rax, qword ptr [rbp - 216], 39
	lea r15, [rax + rbp]
	add r15, -1248
	lea rax, [rcx + rsi + 18]
	mov qword ptr [rbp - 104], rax
	mov qword ptr [rbp - 88], r13
	lea eax, [r13 + 1]
	mov dword ptr [rbp - 56], eax
	xor r12d, r12d
	jmp .L20a2e
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L209d0:
	mov rdi, rbx
	mov rsi, r15
	mov rdx, r13
	call memcpy_import
.L209de:
	movss xmm15, dword ptr [rip + mp3_int_16c544]
	movaps xmm14, xmmword ptr [rip + block_16c1e0]
	movdqa xmm13, xmmword ptr [rip + mp3_block_16b8f0]
	movdqa xmm12, xmmword ptr [rip + block_16c3c0]
	pxor xmm11, xmm11
	movdqa xmm10, xmmword ptr [rip + mp3_block_16c420]
	movdqa xmm9, xmmword ptr [rip + mp3_block_16bdf0]
.L20a18:
	add r15, r13
	add rbx, r13
	inc r12
	add r14d, r14d
	cmp r12, 4
	je .L20b40
.L20a2e:
	mov rax, qword ptr [rbp - 48]
	movzx r13d, byte ptr [rax + r12]
	test r13, r13
	je .L20b40
	test r14b, 8
	jne .L209d0
	movzx eax, byte ptr [rbp + r12 - 92]
	test eax, eax
	je .L20b1c
	mov esi, 4294967295
	mov ecx, eax
	shl esi, cl
	not esi
	test r14d, r14d
	mov ecx, 4294967295
	cmovns esi, ecx
	xor edi, edi
	jmp .L20aa0
	.byte 0x66,0x90
.L20a70:
	mov ecx, edx
.L20a72:
	mov dl, 8
	sub dl, cl
	mov ecx, edx
	shr r8d, cl
	or r8d, r9d
.L20a7e:
	cmp r8d, esi
	mov ecx, r8d
	mov edx, 255
	cmove ecx, edx
	mov byte ptr [r15 + rdi], cl
	mov byte ptr [rbx + rdi], r8b
	inc rdi
	cmp rdi, r13
	je .L20a18
.L20aa0:
	mov ecx, dword ptr [rbp - 17416]
	mov r10, qword ptr [rbp - 17424]
	lea edx, [rcx + rax]
	mov dword ptr [rbp - 17416], edx
	xor r8d, r8d
	cmp edx, dword ptr [rbp - 17412]
	jg .L20a7e
	mov edx, ecx
	sar edx, 3
	movsxd r11, edx
	and ecx, 7
	lea edx, [rcx + rax]
	mov r8d, 255
	shr r8d, cl
	movzx ecx, byte ptr [r10 + r11]
	and r8d, ecx
	xor r9d, r9d
	cmp edx, 9
	jb .L20a70
	add r10, r11
	inc r10
	xor r9d, r9d
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L20b00:
	lea ecx, [rdx - 8]
	shl r8d, cl
	or r9d, r8d
	movzx r8d, byte ptr [r10]
	inc r10
	cmp edx, 16
	mov edx, ecx
	ja .L20b00
	jmp .L20a72
.L20b1c:
	mov rdi, rbx
	xor esi, esi
	mov rdx, r13
	call memset
	mov rdi, r15
	xor esi, esi
	mov rdx, r13
	call memset
	jmp .L209de
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L20b40:
	mov byte ptr [rbx + 2], 0
	mov word ptr [rbx], 0
	mov r15, qword ptr [rbp - 104]
	movzx eax, byte ptr [r15]
	test rax, rax
	mov r9, qword ptr [rbp - 64]
	je .L20bc0
	mov r11, qword ptr [rbp - 72]
	mov rbx, qword ptr [rbp - 200]
	movzx edx, byte ptr [r11 + rbx + 25]
	mov cl, 2
	sub cl, byte ptr [rbp - 88]
	shl edx, cl
	movzx esi, byte ptr [r11 + rbx + 26]
	shl esi, cl
	movzx edi, byte ptr [r15 - 1]
	lea r8, [rbp - 1166]
	add rdi, r8
	movzx r8d, byte ptr [r11 + rbx + 27]
	shl r8d, cl
	xor ecx, ecx
	lea r10, [rip + mp3_data_16b940]
	mov r14d, dword ptr [rbp - 56]
	nop
.L20ba0:
	add byte ptr [rdi + rcx - 2], dl
	add byte ptr [rdi + rcx - 1], sil
	add byte ptr [rdi + rcx], r8b
	add rcx, 3
	cmp rcx, rax
	jb .L20ba0
	jmp .L20c04
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L20bc0:
	mov r11, qword ptr [rbp - 72]
	mov rbx, qword ptr [rbp - 200]
	cmp byte ptr [r11 + rbx + 28], 0
	lea r10, [rip + mp3_data_16b940]
	mov r14d, dword ptr [rbp - 56]
	je .L20c04
	movq xmm0, qword ptr [rbp - 1157]
	paddb xmm0, xmmword ptr [rip + mp3_block_16b2d0]
	movq qword ptr [rbp - 1157], xmm0
	add byte ptr [rbp - 1149], 3
	add byte ptr [rbp - 1148], 2
.L20c04:
	movzx ecx, byte ptr [r11 + rbx + 14]
	movzx esi, byte ptr [r9 + 6155]
	and sil, -32
	xor edx, edx
	cmp sil, 96
	sete dl
	add edx, edx
	sub edx, ecx
	add edx, 258
	movss xmm0, dword ptr [rip + mp3_int_16c750]
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L20c40:
	cmp edx, 120
	mov esi, 120
	cmovl esi, edx
	mov edi, esi
	mov ecx, esi
	shr ecx, 2
	mov r8d, 1073741824
	shr r8d, cl
	and edi, 3
	xorps xmm1, xmm1
	cvtsi2ss xmm1, r8d
	mulss xmm1, dword ptr [r10 + 4*rdi]
	mulss xmm0, xmm1
	sub edx, esi
	jg .L20c40
	movzx ecx, byte ptr [r15 - 1]
	add eax, ecx
	mov r12, qword ptr [rbp - 136]
	je .L20ce7
	mov eax, eax
	xor edx, edx
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L20c90:
	movzx esi, byte ptr [rbp + rdx - 1168]
	mov ecx, r14d
	shl esi, cl
	movaps xmm1, xmm0
.L20ca0:
	cmp esi, 120
	mov edi, 120
	cmovl edi, esi
	mov r8d, edi
	mov ecx, edi
	shr ecx, 2
	mov r9d, 1073741824
	shr r9d, cl
	and r8d, 3
	xorps xmm2, xmm2
	cvtsi2ss xmm2, r9d
	mulss xmm2, dword ptr [r10 + 4*r8]
	mulss xmm1, xmm2
	sub esi, edi
	jg .L20ca0
	movss dword ptr [rbp + 4*rdx - 9856], xmm1
	inc rdx
	cmp rdx, rax
	jne .L20c90
.L20ce7:
	movzx r9d, word ptr [r11 + rbx + 10]
	mov rax, qword ptr [rbp - 192]
	mov rax, qword ptr [rax]
	mov qword ptr [rbp - 128], rax
	mov r13, qword ptr [rbp - 17424]
	movq xmm0, qword ptr [rbp - 17416]
	movdqa xmm1, xmm0
	psrad xmm1, 31
	psrld xmm1, 29
	paddd xmm1, xmm0
	psrad xmm1, 3
	movd eax, xmm1
	movsxd rsi, eax
	lea rdi, [rsi + r13]
	pshufd xmm1, xmm1, 85
	movd edx, xmm1
	xor eax, eax
	mov ecx, 0
	cmp esi, edx
	jge .L20d43
	movzx ecx, byte ptr [rdi]
.L20d43:
	movsxd rbx, edx
	lea r10, [rbx + r13]
	lea rdx, [rdi + 1]
	cmp rdx, r10
	jae .L20d56
	movzx eax, byte ptr [rdx]
.L20d56:
	lea rsi, [rdi + 2]
	xor edx, edx
	mov r15d, 0
	cmp rsi, r10
	jae .L20d6b
	movzx r15d, byte ptr [rsi]
.L20d6b:
	lea rsi, [rdi + 3]
	cmp rsi, r10
	jae .L20d77
	movzx edx, byte ptr [rsi]
.L20d77:
	mov rsi, qword ptr [rbp - 216]
	lea rsi, [rsi + 8*rsi]
	shl rsi, 8
	lea r11, [rsi + rbp]
	add r11, -14464
	shl ecx, 16
	shl eax, 8
	or eax, ecx
	or r15d, eax
	shl r15d, 8
	or r15d, edx
	movd ecx, xmm0
	mov r8d, ecx
	and cl, 7
	shl r15d, cl
	or r8d, -8
	add rdi, 4
	pxor xmm0, xmm0
	mov eax, r9d
	test r9d, r9d
	mov qword ptr [rbp - 256], rbx
	je .L21700
	mov rax, rdi
	sub rax, r13
	movsxd rcx, r8d
	lea rax, [rcx + 8*rax]
	add rax, -24
	cmp rax, r12
	jg .L21703
	lea rax, [rbx + r13]
	dec rax
	mov qword ptr [rbp - 56], rax
	lea rax, [rbp - 9856]
	mov qword ptr [rbp - 80], rax
	xor edx, edx
	mov qword ptr [rbp - 144], r13
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L20e10:
	mov rcx, qword ptr [rbp - 192]
	movzx eax, byte ptr [rdx + rcx + 19]
	mov qword ptr [rbp - 160], rdx
	movzx ecx, byte ptr [rdx + rcx + 22]
	mov qword ptr [rbp - 152], rcx
	lea rcx, [rip + mp3_data_185e70]
	movsx rcx, word ptr [rcx + 2*rax]
	lea rdx, [rip + mp3_data_184d60]
	lea rbx, [rdx + 2*rcx]
	cmp eax, 15
	ja .L21140
	mov ecx, r9d
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L20e60:
	mov rax, qword ptr [rbp - 128]
	movzx esi, byte ptr [rax]
	inc rax
	mov qword ptr [rbp - 128], rax
	shr esi
	cmp ecx, esi
	mov r9d, esi
	mov dword ptr [rbp - 120], ecx
	cmovl r9d, ecx
	mov rax, qword ptr [rbp - 80]
	movss xmm0, dword ptr [rax]
	add rax, 4
	mov qword ptr [rbp - 80], rax
	mov rax, rdi
	jmp .L20eb3
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L20ea0:
	mov rdi, rax
.L20ea3:
	add r11, 8
	mov rax, rdi
	dec r9d
	je .L21113
.L20eb3:
	mov rcx, rax
	sub rcx, r13
	movsxd rdx, r8d
	lea rcx, [rdx + 8*rcx]
	add rcx, -24
	cmp rcx, r12
	jg .L21110
	mov ecx, r15d
	shr ecx, 27
	movsx edi, word ptr [rbx + 2*rcx]
	test edi, edi
	jns .L20f06
	mov edx, 5
.L20ee0:
	mov ecx, edx
	shl r15d, cl
	add r8d, edx
	mov edx, edi
	and edx, 7
	mov ecx, edx
	neg cl
	mov r14d, r15d
	shr r14d, cl
	sar edi, 3
	sub r14d, edi
	movsx edi, word ptr [rbx + 2*r14]
	test edi, edi
	js .L20ee0
.L20f06:
	mov edx, edi
	shr edx, 8
	mov ecx, edx
	shl r15d, cl
	add edx, r8d
	mov r8d, edi
	and r8d, 15
	mov ecx, r15d
	shr ecx, 27
	and ecx, -16
	or ecx, r8d
	xor ecx, 16
	lea r14, [rip + mp3_data_185eb0]
	movss xmm1, dword ptr [r14 + 4*rcx]
	mulss xmm1, xmm0
	movss dword ptr [r11], xmm1
	xor ecx, ecx
	test r8d, r8d
	setne cl
	shl r15d, cl
	add edx, ecx
	shr edi, 4
	and edi, 15
	mov ecx, r15d
	shr ecx, 27
	and ecx, -16
	or ecx, edi
	xor ecx, 16
	movss xmm1, dword ptr [r14 + 4*rcx]
	mulss xmm1, xmm0
	xor ecx, ecx
	test edi, edi
	setne cl
	shl r15d, cl
	movss dword ptr [r11 + 4], xmm1
	mov r8d, edx
	add r8d, ecx
	cmp rax, r10
	jae .L20ea0
	test r8d, r8d
	js .L20ea0
	mov rcx, qword ptr [rbp - 56]
	sub rcx, rax
	cmp r8d, 7
	mov edx, 7
	cmovb edx, r8d
	mov edi, r8d
	sub edi, edx
	add edi, 7
	shr edi, 3
	cmp rcx, rdi
	cmovae rcx, rdi
	cmp rcx, 7
	jae .L20fd0
	mov rdi, rax
	jmp .L210e0
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L20fd0:
	inc rcx
	mov edx, ecx
	and edx, 1073741816
	lea r14d, [8*rdx]
	lea rdi, [rax + rdx]
	movd xmm1, r8d
	sub r8d, r14d
	pshufd xmm2, xmm1, 0
	paddd xmm2, xmm9
	movd xmm3, r15d
	pxor xmm1, xmm1
	xor r14d, r14d
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L21010:
	movdqa xmm5, xmm2
	paddd xmm5, xmm10
	movd xmm6, dword ptr [rax + r14]
	movd xmm4, dword ptr [rax + r14 + 4]
	punpcklbw xmm6, xmm11
	punpcklwd xmm6, xmm11
	punpcklbw xmm4, xmm11
	punpcklwd xmm4, xmm11
	movdqa xmm7, xmm2
	pslld xmm7, 23
	paddd xmm7, xmm12
	cvttps2dq xmm7, xmm7
	pshufd xmm8, xmm6, 245
	pmuludq xmm6, xmm7
	pshufd xmm6, xmm6, 232
	pshufd xmm7, xmm7, 245
	pmuludq xmm7, xmm8
	pshufd xmm7, xmm7, 232
	punpckldq xmm6, xmm7
	por xmm3, xmm6
	pslld xmm5, 23
	paddd xmm5, xmm12
	cvttps2dq xmm5, xmm5
	pshufd xmm6, xmm4, 245
	pmuludq xmm4, xmm5
	pshufd xmm4, xmm4, 232
	pshufd xmm5, xmm5, 245
	pmuludq xmm5, xmm6
	pshufd xmm5, xmm5, 232
	punpckldq xmm4, xmm5
	por xmm1, xmm4
	add r14, 8
	paddd xmm2, xmm13
	cmp rdx, r14
	jne .L21010
	por xmm1, xmm3
	pshufd xmm2, xmm1, 238
	por xmm2, xmm1
	pshufd xmm1, xmm2, 85
	por xmm1, xmm2
	movd r15d, xmm1
	cmp rcx, rdx
	je .L20ea3
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L210e0:
	mov eax, r15d
	mov ecx, r8d
	movzx r15d, byte ptr [rdi]
	shl r15d, cl
	inc rdi
	or r15d, eax
	lea r8d, [rcx - 8]
	cmp ecx, 8
	jb .L20ea3
	cmp rdi, r10
	jb .L210e0
	jmp .L20ea3
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L21110:
	mov rdi, rax
.L21113:
	mov ecx, dword ptr [rbp - 120]
	sub ecx, esi
	jle .L216c7
	mov rdx, qword ptr [rbp - 152]
	lea eax, [rdx - 1]
	test edx, edx
	mov qword ptr [rbp - 152], rax
	jg .L20e60
	jmp .L216c7
	.byte 0x0f,0x1f,0x40,0x00
.L21140:
	lea rcx, [rip + mp3_data_1867a0]
	movzx edx, byte ptr [rax + rcx]
	mov eax, 32
	sub eax, edx
	mov dword ptr [rbp - 48], eax
	lea eax, [rdx + 7]
	mov dword ptr [rbp - 104], eax
	mov ecx, r9d
	.byte 0x66,0x90
.L21160:
	mov rax, qword ptr [rbp - 128]
	movzx esi, byte ptr [rax]
	inc rax
	mov qword ptr [rbp - 128], rax
	shr esi
	cmp ecx, esi
	mov dword ptr [rbp - 176], esi
	mov dword ptr [rbp - 120], ecx
	cmovl esi, ecx
	mov dword ptr [rbp - 88], esi
	mov rax, qword ptr [rbp - 80]
	movss xmm0, dword ptr [rax]
	add rax, 4
	mov qword ptr [rbp - 80], rax
	mov r9, rdi
	jmp .L211bd
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L211a0:
	mov rdi, r9
	mov r12, qword ptr [rbp - 136]
	mov r13, qword ptr [rbp - 144]
.L211b1:
	mov r9, rdi
	dec dword ptr [rbp - 88]
	je .L216a3
.L211bd:
	mov rax, r9
	sub rax, r13
	movsxd rcx, r8d
	lea rax, [rcx + 8*rax]
	add rax, -24
	cmp rax, r12
	jg .L216a0
	mov eax, r15d
	shr eax, 27
	movsx r12d, word ptr [rbx + 2*rax]
	test r12d, r12d
	jns .L21218
	mov edi, 5
	.byte 0x0f,0x1f,0x40,0x00
.L211f0:
	mov ecx, edi
	shl r15d, cl
	add r8d, edi
	mov edi, r12d
	and edi, 7
	mov ecx, edi
	neg cl
	mov eax, r15d
	shr eax, cl
	sar r12d, 3
	sub eax, r12d
	movsx r12d, word ptr [rbx + 2*rax]
	test r12d, r12d
	js .L211f0
.L21218:
	mov ecx, r12d
	shr ecx, 8
	shl r15d, cl
	add ecx, r8d
	mov dil, 1
	mov r8d, ecx
	jmp .L21281
	.byte 0x0f,0x1f,0x40,0x00
.L21230:
	mov eax, r15d
	shr eax, 27
	and eax, -16
	or eax, r13d
	xor eax, 16
	lea rcx, [rip + mp3_data_185eb0]
	movss xmm2, dword ptr [rcx + 4*rax]
	mulss xmm2, xmm0
	mov eax, r8d
.L21252:
	movss dword ptr [r11], xmm2
	xor r8d, r8d
	test r13d, r13d
	setne r8b
	mov ecx, r8d
	shl r15d, cl
	add r8d, eax
	add r11, 4
	shr r12d, 4
	test dil, 1
	mov edi, 0
	je .L214f0
.L21281:
	mov r13d, r12d
	and r13d, 15
	cmp r13d, 15
	jne .L21230
	mov r14d, r15d
	mov ecx, dword ptr [rbp - 48]
	shr r14d, cl
	mov ecx, edx
	shl r15d, cl
	mov eax, r8d
	add eax, edx
	js .L212e0
	cmp r9, r10
	jae .L212e0
	mov rcx, qword ptr [rbp - 56]
	sub rcx, r9
	add r8d, dword ptr [rbp - 104]
	cmp eax, 7
	mov r13d, 7
	cmovb r13d, eax
	sub r8d, r13d
	shr r8d, 3
	cmp rcx, r8
	cmovae rcx, r8
	cmp rcx, 7
	jae .L212e8
	mov r8, r9
	jmp .L213f0
	.byte 0x0f,0x1f,0x40,0x00
.L212e0:
	mov r8, r9
	jmp .L21410
.L212e8:
	inc rcx
	mov r13d, ecx
	and r13d, 1073741816
	lea esi, [8*r13]
	lea r8, [r9 + r13]
	movd xmm1, eax
	sub eax, esi
	pshufd xmm2, xmm1, 0
	paddd xmm2, xmm9
	movd xmm3, r15d
	pxor xmm1, xmm1
	xor r15d, r15d
	nop dword ptr [rax]
.L21320:
	movdqa xmm5, xmm2
	paddd xmm5, xmm10
	movd xmm6, dword ptr [r9 + r15]
	movd xmm4, dword ptr [r9 + r15 + 4]
	punpcklbw xmm6, xmm11
	punpcklwd xmm6, xmm11
	punpcklbw xmm4, xmm11
	punpcklwd xmm4, xmm11
	movdqa xmm7, xmm2
	pslld xmm7, 23
	paddd xmm7, xmm12
	cvttps2dq xmm7, xmm7
	pshufd xmm8, xmm6, 245
	pmuludq xmm6, xmm7
	pshufd xmm6, xmm6, 232
	pshufd xmm7, xmm7, 245
	pmuludq xmm7, xmm8
	pshufd xmm7, xmm7, 232
	punpckldq xmm6, xmm7
	por xmm3, xmm6
	pslld xmm5, 23
	paddd xmm5, xmm12
	cvttps2dq xmm5, xmm5
	pshufd xmm6, xmm4, 245
	pmuludq xmm4, xmm5
	pshufd xmm4, xmm4, 232
	pshufd xmm5, xmm5, 245
	pmuludq xmm5, xmm6
	pshufd xmm5, xmm5, 232
	punpckldq xmm4, xmm5
	por xmm1, xmm4
	add r15, 8
	paddd xmm2, xmm13
	cmp r13, r15
	jne .L21320
	por xmm1, xmm3
	pshufd xmm2, xmm1, 238
	por xmm2, xmm1
	pshufd xmm1, xmm2, 85
	por xmm1, xmm2
	movd r15d, xmm1
	cmp rcx, r13
	je .L21410
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L213f0:
	mov esi, r15d
	mov ecx, eax
	movzx r15d, byte ptr [r8]
	shl r15d, cl
	inc r8
	or r15d, esi
	lea eax, [rcx - 8]
	cmp ecx, 8
	jb .L21410
	cmp r8, r10
	jb .L213f0
	nop
.L21410:
	lea r13d, [r14 + 15]
	cmp r13d, 128
	jg .L21440
	add r14d, 31
	movsxd rcx, r14d
	lea rsi, [rip + mp3_data_185eb0]
	movss xmm1, dword ptr [rsi + 4*rcx]
	jmp .L214c8
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L21440:
	lea esi, [8*r13]
	xor ecx, ecx
	cmp r13d, 1024
	setb cl
	cmovae esi, r13d
	lea r9d, [rsi + rsi]
	and r9d, 64
	mov r14d, esi
	and r14d, 63
	sub r14d, r9d
	xorps xmm2, xmm2
	cvtsi2ss xmm2, r14d
	mov r14d, esi
	and r14d, 2147483584
	add r14d, r9d
	xorps xmm1, xmm1
	cvtsi2ss xmm1, r14d
	divss xmm2, xmm1
	add r9d, esi
	shr r9d, 6
	movaps xmm1, xmm2
	mulss xmm1, xmm15
	addss xmm1, dword ptr [rip + mp3_int_16c704]
	mulss xmm1, xmm2
	addss xmm1, dword ptr [rip + int_16c594]
	lea rsi, [rip + mp3_data_185eb0]
	mulss xmm1, dword ptr [rsi + 4*r9 + 64]
	lea rsi, [rip + mp3_data_16d1e0]
	mulss xmm1, dword ptr [rsi + 4*rcx]
.L214c8:
	mov ecx, r15d
	sar ecx, 31
	or ecx, 1
	xorps xmm2, xmm2
	cvtsi2ss xmm2, ecx
	mulss xmm1, xmm0
	mulss xmm2, xmm1
	mov r9, r8
	jmp .L21252
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L214f0:
	test r8d, r8d
	js .L211a0
	cmp r9, r10
	jae .L211a0
	mov rcx, qword ptr [rbp - 56]
	sub rcx, r9
	cmp r13d, 1
	sbb eax, -1
	cmp r8d, 7
	mov edi, 7
	cmovb edi, r8d
	sub eax, edi
	add eax, 7
	shr eax, 3
	cmp rcx, rax
	cmovae rcx, rax
	cmp rcx, 7
	jae .L21550
	mov rdi, r9
	mov r12, qword ptr [rbp - 136]
	mov r13, qword ptr [rbp - 144]
	jmp .L21670
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L21550:
	inc rcx
	mov eax, ecx
	and eax, 1073741816
	lea r14d, [8*rax]
	lea rdi, [r9 + rax]
	movd xmm1, r8d
	sub r8d, r14d
	pshufd xmm2, xmm1, 0
	paddd xmm2, xmm9
	movd xmm3, r15d
	pxor xmm1, xmm1
	xor r14d, r14d
	mov r12, qword ptr [rbp - 136]
	mov r13, qword ptr [rbp - 144]
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L215a0:
	movdqa xmm5, xmm2
	paddd xmm5, xmm10
	movd xmm6, dword ptr [r9 + r14]
	movd xmm4, dword ptr [r9 + r14 + 4]
	punpcklbw xmm6, xmm11
	punpcklwd xmm6, xmm11
	punpcklbw xmm4, xmm11
	punpcklwd xmm4, xmm11
	movdqa xmm7, xmm2
	pslld xmm7, 23
	paddd xmm7, xmm12
	cvttps2dq xmm7, xmm7
	pshufd xmm8, xmm6, 245
	pmuludq xmm6, xmm7
	pshufd xmm6, xmm6, 232
	pshufd xmm7, xmm7, 245
	pmuludq xmm7, xmm8
	pshufd xmm7, xmm7, 232
	punpckldq xmm6, xmm7
	por xmm3, xmm6
	pslld xmm5, 23
	paddd xmm5, xmm12
	cvttps2dq xmm5, xmm5
	pshufd xmm6, xmm4, 245
	pmuludq xmm4, xmm5
	pshufd xmm4, xmm4, 232
	pshufd xmm5, xmm5, 245
	pmuludq xmm5, xmm6
	pshufd xmm5, xmm5, 232
	punpckldq xmm4, xmm5
	por xmm1, xmm4
	add r14, 8
	paddd xmm2, xmm13
	cmp rax, r14
	jne .L215a0
	por xmm1, xmm3
	pshufd xmm2, xmm1, 238
	por xmm2, xmm1
	pshufd xmm1, xmm2, 85
	por xmm1, xmm2
	movd r15d, xmm1
	cmp rcx, rax
	je .L211b1
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L21670:
	mov eax, r15d
	mov ecx, r8d
	movzx r15d, byte ptr [rdi]
	shl r15d, cl
	inc rdi
	or r15d, eax
	lea r8d, [rcx - 8]
	cmp ecx, 8
	jb .L211b1
	cmp rdi, r10
	jb .L21670
	jmp .L211b1
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L216a0:
	mov rdi, r9
.L216a3:
	mov ecx, dword ptr [rbp - 120]
	sub ecx, dword ptr [rbp - 176]
	jle .L216c7
	mov rsi, qword ptr [rbp - 152]
	lea eax, [rsi - 1]
	test esi, esi
	mov qword ptr [rbp - 152], rax
	jg .L21160
.L216c7:
	mov r9d, ecx
	test ecx, ecx
	jle .L2170e
	mov rdx, qword ptr [rbp - 160]
	inc rdx
	mov rax, rdi
	sub rax, r13
	movsxd rcx, r8d
	lea rax, [rcx + 8*rax]
	add rax, -24
	cmp rax, r12
	jle .L20e10
	jmp .L2170e
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L21700:
	xor r9d, r9d
.L21703:
	lea rax, [rbp - 9856]
	mov qword ptr [rbp - 80], rax
.L2170e:
	mov esi, 1
	sub esi, r9d
	mov rax, qword ptr [rbp - 72]
	mov rcx, qword ptr [rbp - 200]
	cmp byte ptr [rax + rcx + 30], 0
	lea r9, [rip + mp3_data_16c470]
	lea rax, [rip + mp3_data_185e50]
	cmove r9, rax
	mov rax, qword ptr [rbp - 256]
	lea rbx, [rax + r13]
	dec rbx
	jmp .L2175d
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L21750:
	mov rdx, rdi
.L21753:
	add r11, 16
	mov rdi, rdx
	mov r8d, ecx
.L2175d:
	mov eax, r15d
	shr eax, 28
	movzx edx, byte ptr [r9 + rax]
	test dl, 8
	jne .L2178b
	mov eax, edx
	mov r14d, r15d
	shl r14d, 4
	and dl, 3
	neg dl
	mov ecx, edx
	shr r14d, cl
	shr eax, 3
	add r14, rax
	movzx edx, byte ptr [r9 + r14]
.L2178b:
	mov ecx, edx
	and ecx, 7
	shl r15d, cl
	add ecx, r8d
	mov rax, rdi
	sub rax, r13
	movsxd r8, ecx
	lea rax, [r8 + 8*rax]
	add rax, -24
	cmp rax, r12
	mov rax, qword ptr [rbp - 128]
	jg .L20800
	dec esi
	je .L217e0
	cmp edx, 128
	jae .L2180a
.L217c0:
	test dl, 64
	jne .L21825
.L217c5:
	dec esi
	je .L21840
.L217c9:
	test dl, 32
	jne .L2186b
.L217d2:
	test dl, 16
	jne .L21887
	jmp .L2189e
.L217e0:
	movzx esi, byte ptr [rax]
	cmp esi, 2
	jb .L20800
	inc rax
	shr esi
	mov r8, qword ptr [rbp - 80]
	movss xmm0, dword ptr [r8]
	add r8, 4
	mov qword ptr [rbp - 80], r8
	cmp edx, 128
	jb .L217c0
.L2180a:
	movaps xmm1, xmm0
	test r15d, r15d
	jns .L21816
	xorps xmm1, xmm14
.L21816:
	movss dword ptr [r11], xmm1
	add r15d, r15d
	inc ecx
	test dl, 64
	je .L217c5
.L21825:
	movaps xmm1, xmm0
	test r15d, r15d
	jns .L21831
	xorps xmm1, xmm14
.L21831:
	movss dword ptr [r11 + 4], xmm1
	add r15d, r15d
	inc ecx
	dec esi
	jne .L217c9
.L21840:
	movzx esi, byte ptr [rax]
	cmp esi, 2
	jb .L20800
	inc rax
	shr esi
	mov r8, qword ptr [rbp - 80]
	movss xmm0, dword ptr [r8]
	add r8, 4
	mov qword ptr [rbp - 80], r8
	test dl, 32
	je .L217d2
.L2186b:
	movaps xmm1, xmm0
	test r15d, r15d
	jns .L21877
	xorps xmm1, xmm14
.L21877:
	movss dword ptr [r11 + 8], xmm1
	add r15d, r15d
	inc ecx
	test dl, 16
	je .L2189e
.L21887:
	movaps xmm1, xmm0
	test r15d, r15d
	jns .L21893
	xorps xmm1, xmm14
.L21893:
	movss dword ptr [r11 + 12], xmm1
	add r15d, r15d
	inc ecx
.L2189e:
	test ecx, ecx
	mov qword ptr [rbp - 128], rax
	js .L21750
	cmp rdi, r10
	jae .L21750
	mov rax, rbx
	sub rax, rdi
	mov edx, ecx
	shr edx, 3
	cmp rax, rdx
	cmovae rax, rdx
	cmp rax, 7
	jae .L218e0
	mov rdx, rdi
	jmp .L219f0
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L218e0:
	inc rax
	mov r8d, eax
	and r8d, 1073741816
	lea r14d, [8*r8]
	lea rdx, [rdi + r8]
	movd xmm1, ecx
	sub ecx, r14d
	pshufd xmm2, xmm1, 0
	paddd xmm2, xmm9
	movd xmm3, r15d
	pxor xmm1, xmm1
	xor r14d, r14d
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L21920:
	movdqa xmm5, xmm2
	paddd xmm5, xmm10
	movd xmm6, dword ptr [rdi + r14]
	movd xmm4, dword ptr [rdi + r14 + 4]
	punpcklbw xmm6, xmm11
	punpcklwd xmm6, xmm11
	punpcklbw xmm4, xmm11
	punpcklwd xmm4, xmm11
	movdqa xmm7, xmm2
	pslld xmm7, 23
	paddd xmm7, xmm12
	cvttps2dq xmm7, xmm7
	pshufd xmm8, xmm6, 245
	pmuludq xmm6, xmm7
	pshufd xmm6, xmm6, 232
	pshufd xmm7, xmm7, 245
	pmuludq xmm7, xmm8
	pshufd xmm7, xmm7, 232
	punpckldq xmm6, xmm7
	por xmm3, xmm6
	pslld xmm5, 23
	paddd xmm5, xmm12
	cvttps2dq xmm5, xmm5
	pshufd xmm6, xmm4, 245
	pmuludq xmm4, xmm5
	pshufd xmm4, xmm4, 232
	pshufd xmm5, xmm5, 245
	pmuludq xmm5, xmm6
	pshufd xmm5, xmm5, 232
	punpckldq xmm4, xmm5
	por xmm1, xmm4
	add r14, 8
	paddd xmm2, xmm13
	cmp r8, r14
	jne .L21920
	por xmm1, xmm3
	pshufd xmm2, xmm1, 238
	por xmm2, xmm1
	pshufd xmm1, xmm2, 85
	por xmm1, xmm2
	movd r15d, xmm1
	cmp rax, r8
	je .L21753
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L219f0:
	mov edi, r15d
	mov eax, ecx
	movzx r15d, byte ptr [rdx]
	shl r15d, cl
	inc rdx
	or r15d, edi
	lea ecx, [rax - 8]
	cmp eax, 8
	jb .L21753
	cmp rdx, r10
	jb .L219f0
	jmp .L21753
.L21a18:
	movzx edx, byte ptr [r15 + 6155]
	test dl, 16
	jne .L21aa3
	and edx, -32
	cmp edx, 96
	jne .L21ff8
	mov rax, -4
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L21a40:
	movups xmm0, xmmword ptr [rbp + 4*rax - 12144]
	movups xmm1, xmmword ptr [rbp + 4*rax - 14448]
	movups xmm2, xmmword ptr [rbp + 4*rax - 14432]
	movaps xmm3, xmm1
	addps xmm3, xmm0
	movups xmmword ptr [rbp + 4*rax - 14448], xmm3
	subps xmm1, xmm0
	movups xmmword ptr [rbp + 4*rax - 12144], xmm1
	movups xmm0, xmmword ptr [rbp + 4*rax - 12128]
	movaps xmm1, xmm2
	addps xmm1, xmm0
	movups xmmword ptr [rbp + 4*rax - 14432], xmm1
	subps xmm2, xmm0
	movups xmmword ptr [rbp + 4*rax - 12128], xmm2
	add rax, 8
	cmp rax, 569
	jb .L21a40
	jmp .L21ff8
.L21aa3:
	lea rax, [rbp - 14592]
	mov rcx, qword ptr [rbp - 248]
	movzx r8d, byte ptr [rax + rcx + 17]
	movzx eax, byte ptr [rax + rcx + 18]
	xor esi, esi
	test eax, eax
	setne dil
	mov ecx, eax
	mov r9, qword ptr [rbx]
	mov dword ptr [rbp - 1160], 4294967295
	mov qword ptr [rbp - 1168], -1
	add ecx, r8d
	pxor xmm1, xmm1
	je .L21b79
	mov r10d, ecx
	xor r11d, r11d
	lea rbx, [rbp - 12160]
	jmp .L21b0f
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L21b00:
	xor r14d, r14d
.L21b03:
	lea rbx, [rbx + 4*r14]
	inc r11
	cmp r11, r10
	je .L21b79
.L21b0f:
	movzx r14d, byte ptr [r9 + r11]
	test r14, r14
	je .L21b00
	xor r15d, r15d
	.byte 0x0f,0x1f,0x40,0x00
.L21b20:
	movss xmm0, dword ptr [rbx + 4*r15]
	ucomiss xmm0, xmm1
	jne .L21b50
	jp .L21b50
	movss xmm0, dword ptr [rbx + 4*r15 + 4]
	ucomiss xmm0, xmm1
	jne .L21b50
	jp .L21b50
	add r15, 2
	cmp r15, r14
	jb .L21b20
	jmp .L21b73
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L21b50:
	mov r15d, r11d
	mov r12d, 2863311531
	imul r15, r12
	shr r15, 33
	lea r15d, [r15 + 2*r15]
	mov r12d, r11d
	sub r12d, r15d
	mov dword ptr [rbp + 4*r12 - 1168], r11d
.L21b73:
	mov r15, qword ptr [rbp - 64]
	jmp .L21b03
.L21b79:
	test r8b, r8b
	je .L21bb6
	mov r8d, dword ptr [rbp - 1168]
	mov r9d, dword ptr [rbp - 1164]
	cmp r8d, r9d
	cmovg r9d, r8d
	mov r8d, dword ptr [rbp - 1160]
	cmp r9d, r8d
	cmovle r9d, r8d
	mov dword ptr [rbp - 1160], r9d
	mov dword ptr [rbp - 1164], r9d
	mov dword ptr [rbp - 1168], r9d
.L21bb6:
	mov sil, dil
	lea esi, [2*rsi + 1]
	sub ecx, esi
	mov edi, ecx
	sub edi, esi
	cmp dword ptr [rbp - 1168], edi
	jge .L21bdb
	movsxd rdi, edi
	movzx edi, byte ptr [rbp + rdi - 1209]
	jmp .L21bef
.L21bdb:
	movzx edi, byte ptr [r15 + 6153]
	shl dil, 4
	sar dil, 7
	and dil, 3
.L21bef:
	mov rbx, qword ptr [rbp - 72]
	movsxd rcx, ecx
	mov byte ptr [rbp + rcx - 1209], dil
	test al, al
	je .L21c6e
	lea rax, [rcx + 1]
	mov edi, eax
	sub edi, esi
	cmp dword ptr [rbp - 1164], edi
	jge .L21c1f
	movsxd rdi, edi
	movzx edi, byte ptr [rbp + rdi - 1209]
	jmp .L21c33
.L21c1f:
	movzx edi, byte ptr [r15 + 6153]
	shl dil, 4
	sar dil, 7
	and dil, 3
.L21c33:
	mov byte ptr [rbp + rax - 1209], dil
	add rcx, 2
	mov eax, ecx
	sub eax, esi
	cmp dword ptr [rbp - 1160], eax
	jge .L21c57
	cdqe
	movzx eax, byte ptr [rbp + rax - 1209]
	jmp .L21c67
.L21c57:
	movzx eax, byte ptr [r15 + 6153]
	shl al, 4
	sar al, 7
	and al, 3
.L21c67:
	mov byte ptr [rbp + rcx - 1209], al
.L21c6e:
	mov rsi, qword ptr [rbx]
	movzx edi, byte ptr [r15 + 6153]
	test dil, 8
	mov r8d, 7
	mov eax, 64
	cmove r8d, eax
	movzx r11d, byte ptr [rsi]
	test r11b, r11b
	je .L21ff8
	movzx eax, word ptr [rbx + 44]
	and eax, 1
	mov dword ptr [rbp - 48], eax
	xor ecx, ecx
	test dl, 32
	sete cl
	lea rax, [rip + mp3_data_16d1e8]
	movss xmm0, dword ptr [rax + 4*rcx]
	xor r9d, r9d
	lea r10, [rbp - 14464]
	jmp .L21cea
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L21cd0:
	movzx ecx, byte ptr [rsi + r9]
	lea r10, [r10 + 4*rcx]
	inc r9d
	movzx r11d, byte ptr [rsi + r9]
	test r11b, r11b
	je .L21ff8
.L21cea:
	mov ecx, r9d
	mov eax, 2863311531
	imul rcx, rax
	shr rcx, 33
	lea ecx, [rcx + 2*rcx]
	mov ebx, r9d
	sub ebx, ecx
	cmp r9d, dword ptr [rbp + 4*rbx - 1168]
	jle .L21db0
	movzx ebx, byte ptr [rbp + r9 - 1209]
	cmp r8d, ebx
	jbe .L21db0
	test dil, 8
	jne .L21e2e
	lea r14d, [rbx + 1]
	shr r14d
	mov ecx, dword ptr [rbp - 48]
	shl r14d, cl
	movss xmm1, dword ptr [rip + int_16c594]
	lea rax, [rip + mp3_data_16b940]
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L21d50:
	cmp r14d, 120
	mov r15d, 120
	cmovl r15d, r14d
	mov r12d, r15d
	mov ecx, r15d
	shr ecx, 2
	mov r13d, 1073741824
	shr r13d, cl
	and r12d, 3
	xorps xmm2, xmm2
	cvtsi2ss xmm2, r13d
	mulss xmm2, dword ptr [rax + 4*r12]
	mulss xmm1, xmm2
	sub r14d, r15d
	jg .L21d50
	test bl, 1
	jne .L21e42
	movss xmm2, dword ptr [rip + int_16c594]
	jmp .L21e4d
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L21db0:
	test dl, 32
	mov rbx, qword ptr [rbp - 72]
	je .L21cd0
	movzx ecx, r11b
	xor r11d, r11d
	cmp cl, 4
	jb .L21e02
	lea ebx, [rcx - 3]
	xor r11d, r11d
	nop
.L21dd0:
	movups xmm1, xmmword ptr [r10 + 4*r11]
	movups xmm2, xmmword ptr [r10 + 4*r11 + 2304]
	movaps xmm3, xmm1
	addps xmm3, xmm2
	movups xmmword ptr [r10 + 4*r11], xmm3
	subps xmm1, xmm2
	movups xmmword ptr [r10 + 4*r11 + 2304], xmm1
	add r11, 4
	cmp r11, rbx
	jb .L21dd0
	mov rbx, qword ptr [rbp - 72]
.L21e02:
	cmp r11d, ecx
	jge .L21cd0
	mov r15d, r11d
	mov rbx, rcx
	sub rbx, r15
	cmp rbx, 8
	jae .L21f2e
	mov r11, r15
	mov r15, qword ptr [rbp - 64]
	mov rbx, qword ptr [rbp - 72]
	jmp .L21fc0
.L21e2e:
	lea rax, [rip + mp3_data_186100]
	movss xmm2, dword ptr [rax + 8*rbx]
	movss xmm1, dword ptr [rax + 8*rbx + 4]
	jmp .L21e51
.L21e42:
	movaps xmm2, xmm1
	movss xmm1, dword ptr [rip + int_16c594]
.L21e4d:
	mov r15, qword ptr [rbp - 64]
.L21e51:
	mov rbx, qword ptr [rbp - 72]
	mulss xmm2, xmm0
	mulss xmm1, xmm0
	movzx ecx, r11b
	cmp r11b, 8
	jae .L21e6f
	xor r11d, r11d
	jmp .L21f00
.L21e6f:
	mov r11d, ecx
	and r11d, -8
	movaps xmm3, xmm1
	shufps xmm3, xmm1, 0
	movaps xmm4, xmm2
	shufps xmm4, xmm2, 0
	lea ebx, [4*rcx]
	and ebx, -32
	xor r14d, r14d
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L21ea0:
	movups xmm5, xmmword ptr [r10 + r14]
	movups xmm6, xmmword ptr [r10 + r14 + 16]
	movaps xmm7, xmm3
	mulps xmm7, xmm5
	movaps xmm8, xmm3
	mulps xmm8, xmm6
	movups xmmword ptr [r10 + r14 + 2304], xmm7
	movups xmmword ptr [r10 + r14 + 2320], xmm8
	mulps xmm5, xmm4
	mulps xmm6, xmm4
	movups xmmword ptr [r10 + r14], xmm5
	movups xmmword ptr [r10 + r14 + 16], xmm6
	add r14, 32
	cmp rbx, r14
	jne .L21ea0
	cmp r11, rcx
	mov rbx, qword ptr [rbp - 72]
	je .L21cd0
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L21f00:
	movss xmm3, dword ptr [r10 + 4*r11]
	movaps xmm4, xmm1
	mulss xmm4, xmm3
	movss dword ptr [r10 + 4*r11 + 2304], xmm4
	mulss xmm3, xmm2
	movss dword ptr [r10 + 4*r11], xmm3
	inc r11
	cmp rcx, r11
	jne .L21f00
	jmp .L21cd0
.L21f2e:
	mov r14, rbx
	and r14, -8
	lea r11, [r14 + r15]
	lea r15, [r10 + 4*r15]
	add r15, 2320
	xor r12d, r12d
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L21f50:
	movups xmm1, xmmword ptr [r15 + 4*r12 - 2320]
	movups xmm2, xmmword ptr [r15 + 4*r12 - 2304]
	movups xmm3, xmmword ptr [r15 + 4*r12 - 16]
	movups xmm4, xmmword ptr [r15 + 4*r12]
	movaps xmm5, xmm1
	addps xmm5, xmm3
	movaps xmm6, xmm2
	addps xmm6, xmm4
	movups xmmword ptr [r15 + 4*r12 - 2320], xmm5
	movups xmmword ptr [r15 + 4*r12 - 2304], xmm6
	subps xmm1, xmm3
	subps xmm2, xmm4
	movups xmmword ptr [r15 + 4*r12 - 16], xmm1
	movups xmmword ptr [r15 + 4*r12], xmm2
	add r12, 8
	cmp r14, r12
	jne .L21f50
	cmp rbx, r14
	mov r15, qword ptr [rbp - 64]
	mov rbx, qword ptr [rbp - 72]
	je .L21cd0
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L21fc0:
	movss xmm1, dword ptr [r10 + 4*r11]
	movss xmm2, dword ptr [r10 + 4*r11 + 2304]
	movaps xmm3, xmm1
	addss xmm3, xmm2
	movss dword ptr [r10 + 4*r11], xmm3
	subss xmm1, xmm2
	movss dword ptr [r10 + 4*r11 + 2304], xmm1
	inc r11
	cmp rcx, r11
	jne .L21fc0
	jmp .L21cd0
.L21ff8:
	cmp dword ptr [rbp - 208], 0
	jle .L206f2
	xor r12d, r12d
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L22010:
	mov rsi, rbx
	movzx ebx, byte ptr [rbx + 16]
	xor r8d, r8d
	test bl, bl
	setne r8b
	add r8d, r8d
	movzx eax, byte ptr [r15 + 6154]
	shr eax, 2
	and eax, 3
	movzx ecx, byte ptr [r15 + 6153]
	mov edx, ecx
	shr edx, 3
	and edx, 1
	bt ecx, 4
	adc edx, 0
	lea ecx, [rdx + 2*rdx]
	add ecx, eax
	cmp ecx, 2
	sete cl
	shl r8d, cl
	cmp byte ptr [rsi + 18], 0
	mov qword ptr [rbp - 72], rsi
	je .L22190
	lea r13, [r12 + 8*r12]
	mov rax, r13
	shl rax, 8
	lea rcx, [rax + rbp]
	add rcx, -17424
	mov qword ptr [rbp - 48], r8
	lea edx, [8*r8]
	lea edx, [rdx + 8*rdx]
	lea rdi, [rdx + rcx + 2960]
	mov rcx, qword ptr [rsi]
	movzx edx, byte ptr [rsi + 17]
	movzx r8d, byte ptr [rcx + rdx]
	test r8b, r8b
	lea rsi, [rbp - 9696]
	je .L221b0
	add rcx, rdx
	mov rdx, rsi
	mov rsi, rdi
	jmp .L220d6
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L220c0:
	lea rsi, [rsi + 4*r9]
	movzx r8d, byte ptr [rcx + 3]
	add rcx, 3
	test r8b, r8b
	je .L22180
.L220d6:
	movzx r8d, r8b
	cmp r8b, 1
	je .L2213e
	mov r9d, r8d
	and r9d, -2
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L220f0:
	movss xmm0, dword ptr [rsi]
	movss dword ptr [rdx], xmm0
	movss xmm0, dword ptr [rsi + 4*r8]
	movss dword ptr [rdx + 4], xmm0
	movss xmm0, dword ptr [rsi + 8*r8]
	movss dword ptr [rdx + 8], xmm0
	movss xmm0, dword ptr [rsi + 4]
	movss dword ptr [rdx + 12], xmm0
	movss xmm0, dword ptr [rsi + 4*r8 + 4]
	movss dword ptr [rdx + 16], xmm0
	movss xmm0, dword ptr [rsi + 8*r8 + 4]
	movss dword ptr [rdx + 20], xmm0
	add rdx, 24
	add rsi, 8
	add r9d, -2
	jne .L220f0
.L2213e:
	lea r9d, [r8 + r8]
	test r8b, 1
	je .L220c0
	movss xmm0, dword ptr [rsi]
	movss dword ptr [rdx], xmm0
	movss xmm0, dword ptr [rsi + 4*r8]
	movss dword ptr [rdx + 4], xmm0
	movss xmm0, dword ptr [rsi + 4*r9]
	movss dword ptr [rdx + 8], xmm0
	add rdx, 12
	add rsi, 4
	jmp .L220c0
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L22180:
	lea rsi, [rbp - 9696]
	jmp .L221b3
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L22190:
	lea rax, [r12 + 8*r12]
	shl rax, 8
	lea r15, [rax + rbp]
	add r15, -14464
	mov eax, 31
	jmp .L221d6
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L221b0:
	mov rdx, rsi
.L221b3:
	lea r15, [rax + rbp]
	add r15, -14464
	sub rdx, rsi
	call memcpy_import
	test bl, bl
	je .L22330
	mov r8, qword ptr [rbp - 48]
	lea eax, [r8 - 1]
.L221d6:
	movaps xmm6, xmmword ptr [rip + mp3_block_16b6e0]
	movaps xmm7, xmmword ptr [rip + mp3_block_16b780]
	movaps xmm8, xmmword ptr [rip + mp3_block_16bbf0]
	movaps xmm9, xmmword ptr [rip + mp3_block_16b790]
	lea rcx, [r15 + 88]
	inc eax
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L22200:
	movups xmm0, xmmword ptr [rcx - 48]
	movups xmm2, xmmword ptr [rcx - 32]
	movups xmm3, xmmword ptr [rcx - 16]
	movups xmm1, xmmword ptr [rcx]
	shufps xmm2, xmm2, 27
	movaps xmm4, xmm3
	mulps xmm4, xmm6
	movaps xmm5, xmm2
	mulps xmm5, xmm7
	subps xmm4, xmm5
	movups xmmword ptr [rcx - 16], xmm4
	mulps xmm3, xmm7
	mulps xmm2, xmm6
	addps xmm2, xmm3
	shufps xmm2, xmm2, 27
	movups xmmword ptr [rcx - 32], xmm2
	shufps xmm0, xmm0, 27
	movaps xmm2, xmm1
	mulps xmm2, xmm8
	movaps xmm3, xmm0
	mulps xmm3, xmm9
	subps xmm2, xmm3
	movups xmmword ptr [rcx], xmm2
	mulps xmm1, xmm9
	mulps xmm0, xmm8
	addps xmm0, xmm1
	shufps xmm0, xmm0, 27
	movups xmmword ptr [rcx - 48], xmm0
	add rcx, 72
	dec eax
	cmp eax, 1
	ja .L22200
	lea rax, [r12 + 8*r12]
	mov r13, rax
	shl r13, 7
	add r13, qword ptr [rbp - 64]
	mov rcx, qword ptr [rbp - 72]
	movzx r14d, byte ptr [rcx + 15]
	test bl, bl
	je .L22345
	shl rax, 8
	add rax, rbp
	add rax, -17424
	mov qword ptr [rbp - 48], rax
	mov rdi, r15
	mov rsi, r13
	lea rdx, [rip + mp3_data_186140]
	mov ecx, r8d
	mov rbx, r12
	mov r12, r8
	call L3_imdct36
	mov r8, r12
	mov r12, rbx
	lea eax, [8*r8]
	lea eax, [rax + 8*rax]
	mov rcx, qword ptr [rbp - 48]
	lea rbx, [rax + rcx]
	add rbx, 2960
	lea eax, [4*r8]
	lea eax, [rax + 8*rax]
	add r13, rax
	cmp r14b, 2
	je .L2234e
.L222ed:
	xor eax, eax
	cmp r14b, 3
	sete al
	lea rax, [rax + 8*rax]
	lea rcx, [rip + mp3_data_186140]
	lea rdx, [rcx + 8*rax]
	mov ecx, 32
	sub ecx, r8d
	mov rdi, rbx
	mov rsi, r13
	call L3_imdct36
	movaps xmm4, xmmword ptr [rip + block_16c1e0]
	jmp .L227cc
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L22330:
	shl r13, 7
	add r13, qword ptr [rbp - 64]
	mov rax, qword ptr [rbp - 72]
	movzx r14d, byte ptr [rax + 15]
	mov r8, qword ptr [rbp - 48]
.L22345:
	mov rbx, r15
	cmp r14b, 2
	jne .L222ed
.L2234e:
	mov qword ptr [rbp - 48], r12
	mov r14d, 33
	sub r14d, r8d
	lea r12, [rbp - 1168]
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L22370:
	mov edx, 72
	mov rdi, r12
	mov rsi, rbx
	call memcpy_import
	mov edx, 24
	mov rdi, rbx
	mov rsi, r13
	call memcpy_import
	movss xmm2, dword ptr [rbp - 1144]
	movss xmm3, dword ptr [rbp - 1168]
	movss xmm4, dword ptr [rbp - 1156]
	movaps xmm1, xmm2
	movss xmm6, dword ptr [rbp - 1120]
	addss xmm1, xmm4
	movss xmm5, dword ptr [rbp - 1132]
	movaps xmm0, xmm6
	addss xmm0, xmm5
	movss xmm12, dword ptr [rip + mp3_int_16c56c]
	mulss xmm1, xmm12
	movaps xmm7, xmm0
	movaps xmm11, xmmword ptr [rip + block_16c1e0]
	xorps xmm7, xmm11
	movss xmm8, dword ptr [rbp - 1108]
	movss xmm13, dword ptr [rip + int_16c700]
	mulss xmm7, xmm13
	subss xmm6, xmm5
	subss xmm2, xmm4
	mulss xmm6, xmm12
	subss xmm7, xmm3
	movaps xmm5, xmm2
	mulss xmm5, xmm13
	movaps xmm4, xmm8
	unpcklps xmm3, xmm1
	subss xmm4, xmm5
	unpcklps xmm8, xmm4
	subss xmm4, xmm6
	addss xmm1, xmm7
	movaps xmm5, xmm4
	unpcklps xmm0, xmm7
	subps xmm0, xmm3
	movss xmm14, dword ptr [rip + mp3_int_16c724]
	mulss xmm5, xmm14
	unpcklps xmm2, xmm6
	addps xmm2, xmm8
	movaps xmm6, xmm2
	movlhps xmm4, xmm2
	shufps xmm4, xmm2, 226
	movaps xmm7, xmm2
	movaps xmm3, xmm1
	shufps xmm7, xmm2, 85
	mulss xmm3, dword ptr [rip + mp3_int_16c948]
	movsd xmm2, qword ptr [r13 + 24]
	movaps xmm8, xmm2
	mulss xmm7, dword ptr [rip + mp3_int_16ca50]
	shufps xmm8, xmm2, 225
	movaps xmm15, xmmword ptr [rip + mp3_block_16b170]
	mulps xmm6, xmm15
	movlhps xmm1, xmm0
	addss xmm3, xmm7
	shufps xmm1, xmm0, 226
	movaps xmm15, xmmword ptr [rip + mp3_block_16b640]
	mulps xmm1, xmm15
	addps xmm1, xmm6
	movss dword ptr [r13 + 24], xmm3
	movaps xmm6, xmm1
	mulps xmm8, xmmword ptr [rip + mp3_block_16bcf0]
	movss xmm7, dword ptr [r13 + 32]
	movaps xmm10, xmmword ptr [rip + mp3_block_16bc70]
	mulps xmm6, xmm10
	movaps xmm9, xmm0
	shufps xmm9, xmm0, 85
	movss xmm11, dword ptr [rip + mp3_int_16c754]
	mulss xmm9, xmm11
	addps xmm8, xmm6
	addss xmm9, xmm5
	mulps xmm4, xmmword ptr [rip + mp3_block_16c230]
	mulps xmm0, xmm10
	movlps qword ptr [rbx + 40], xmm8
	addps xmm0, xmm4
	movlps qword ptr [r13 + 28], xmm0
	shufps xmm1, xmm9, 1
	movaps xmm15, xmmword ptr [rip + mp3_block_16c340]
	mulps xmm1, xmm15
	shufps xmm2, xmm7, 4
	movaps xmm15, xmmword ptr [rip + mp3_block_16b360]
	mulps xmm2, xmm15
	addps xmm2, xmm1
	movups xmmword ptr [rbx + 24], xmm2
	movss xmm2, dword ptr [rbp - 1140]
	movss xmm1, dword ptr [rbp - 1164]
	movss xmm5, dword ptr [rbp - 1152]
	movaps xmm8, xmm2
	movss xmm6, dword ptr [rbp - 1116]
	movss xmm9, dword ptr [rbp - 1128]
	movaps xmm7, xmm6
	addss xmm8, xmm5
	addss xmm7, xmm9
	mulss xmm8, xmm12
	unpcklps xmm4, xmm7
	xorps xmm7, xmmword ptr [rip + block_16c1e0]
	movss xmm10, dword ptr [rbp - 1104]
	subss xmm6, xmm9
	subss xmm2, xmm5
	mulss xmm7, xmm13
	mulss xmm6, xmm12
	movaps xmm5, xmm2
	mulss xmm5, xmm13
	subss xmm7, xmm1
	movaps xmm9, xmm10
	subss xmm9, xmm5
	unpcklps xmm5, xmm1
	movaps xmm1, xmm7
	subps xmm4, xmm5
	movaps xmm5, xmm9
	subss xmm5, xmm6
	subss xmm1, xmm8
	addss xmm7, xmm8
	shufps xmm4, xmm7, 1
	unpcklps xmm6, xmm2
	shufps xmm4, xmm7, 226
	unpcklps xmm9, xmm10
	addps xmm9, xmm6
	movaps xmm6, xmm9
	mulps xmm6, xmmword ptr [rip + mp3_block_16c4d0]
	movaps xmm2, xmm4
	mulps xmm2, xmmword ptr [rip + mp3_block_16b890]
	mulps xmm9, xmmword ptr [rip + mp3_block_16c4e0]
	addps xmm2, xmm6
	mulps xmm4, xmmword ptr [rip + mp3_block_16c430]
	addps xmm4, xmm9
	movaps xmm6, xmm4
	movlps qword ptr [r13 + 24], xmm2
	movaps xmm7, xmm0
	shufps xmm7, xmm0, 0
	movss xmm7, xmm3
	mulps xmm6, xmmword ptr [rip + mp3_block_16bb60]
	mulps xmm7, xmmword ptr [rip + mp3_block_16c240]
	movaps xmm8, xmm5
	mulss xmm8, xmm14
	addps xmm7, xmm6
	movaps xmm6, xmm1
	mulss xmm6, xmm11
	addss xmm6, xmm8
	shufps xmm7, xmm7, 225
	movss xmm15, dword ptr [rip + mp3_int_16c82c]
	mulss xmm5, xmm15
	mulss xmm1, xmm14
	addss xmm1, xmm5
	movlps qword ptr [rbx + 64], xmm7
	movss dword ptr [r13 + 32], xmm1
	shufps xmm4, xmm6, 4
	unpcklps xmm0, xmm0
	mulps xmm4, xmmword ptr [rip + mp3_block_16c340]
	movss xmm0, xmm3
	movaps xmm12, xmmword ptr [rip + mp3_block_16b360]
	mulps xmm0, xmm12
	addps xmm0, xmm4
	movups xmmword ptr [rbx + 48], xmm0
	movss xmm3, dword ptr [rbp - 1136]
	movss xmm8, dword ptr [rbp - 1160]
	movss xmm5, dword ptr [rbp - 1148]
	movaps xmm4, xmm3
	movss xmm6, dword ptr [rbp - 1112]
	movss xmm10, dword ptr [rbp - 1124]
	movaps xmm7, xmm6
	addss xmm4, xmm5
	addss xmm7, xmm10
	movss xmm11, dword ptr [rip + mp3_int_16c56c]
	mulss xmm4, xmm11
	movaps xmm0, xmm7
	xorps xmm0, xmmword ptr [rip + block_16c1e0]
	movss xmm9, dword ptr [rbp - 1100]
	subss xmm6, xmm10
	subss xmm3, xmm5
	mulss xmm0, xmm13
	movaps xmm10, xmm3
	mulss xmm10, xmm13
	movaps xmm5, xmm9
	subss xmm0, xmm8
	subss xmm5, xmm10
	unpcklps xmm10, xmm0
	subss xmm0, xmm4
	unpcklps xmm4, xmm4
	addps xmm4, xmm10
	subss xmm7, xmm8
	movaps xmm8, xmm2
	shufps xmm4, xmm7, 1
	shufps xmm8, xmm4, 129
	shufps xmm4, xmm7, 226
	mulss xmm6, xmm11
	unpcklps xmm9, xmm5
	subss xmm5, xmm6
	unpcklps xmm3, xmm6
	addps xmm3, xmm9
	movaps xmm6, xmm3
	mulps xmm6, xmmword ptr [rip + mp3_block_16b170]
	mulps xmm4, xmmword ptr [rip + mp3_block_16b640]
	addps xmm4, xmm6
	movaps xmm6, xmm4
	shufps xmm6, xmm3, 20
	mulps xmm6, xmmword ptr [rip + mp3_block_16be90]
	mulps xmm8, xmmword ptr [rip + mp3_block_16ba90]
	addps xmm8, xmm6
	movups xmmword ptr [r13 + 16], xmm8
	movaps xmm3, xmm5
	movaps xmm6, xmm0
	mulss xmm3, xmm14
	mulss xmm6, dword ptr [rip + mp3_int_16c754]
	addss xmm6, xmm3
	mulss xmm5, xmm15
	mulss xmm0, xmm14
	addss xmm0, xmm5
	shufps xmm4, xmm6, 1
	shufps xmm2, xmm1, 4
	movss dword ptr [r13 + 32], xmm0
	mulps xmm4, xmmword ptr [rip + mp3_block_16c340]
	mulps xmm2, xmm12
	addps xmm2, xmm4
	movups xmmword ptr [r13], xmm2
	dec r14d
	add rbx, 72
	add r13, 36
	cmp r14d, 1
	ja .L22370
	movaps xmm4, xmmword ptr [rip + block_16c1e0]
	mov r12, qword ptr [rbp - 48]
.L227cc:
	add r15, 140
	mov eax, 4294967294
	mov rbx, qword ptr [rbp - 72]
	.byte 0x0f,0x1f,0x40,0x00
.L227e0:
	movss xmm0, dword ptr [r15 - 64]
	movss xmm1, dword ptr [r15 - 56]
	movss xmm2, dword ptr [r15 - 48]
	movss xmm3, dword ptr [r15 - 40]
	xorps xmm0, xmm4
	movss dword ptr [r15 - 64], xmm0
	xorps xmm1, xmm4
	movss dword ptr [r15 - 56], xmm1
	xorps xmm2, xmm4
	movss dword ptr [r15 - 48], xmm2
	xorps xmm3, xmm4
	movss dword ptr [r15 - 40], xmm3
	movss xmm0, dword ptr [r15 - 32]
	xorps xmm0, xmm4
	movss dword ptr [r15 - 32], xmm0
	movss xmm0, dword ptr [r15 - 24]
	xorps xmm0, xmm4
	movss dword ptr [r15 - 24], xmm0
	movss xmm0, dword ptr [r15 - 16]
	xorps xmm0, xmm4
	movss dword ptr [r15 - 16], xmm0
	movss xmm0, dword ptr [r15 - 8]
	xorps xmm0, xmm4
	movss dword ptr [r15 - 8], xmm0
	movss xmm0, dword ptr [r15]
	xorps xmm0, xmm4
	movss dword ptr [r15], xmm0
	add eax, 2
	add r15, 144
	cmp eax, 30
	jb .L227e0
	inc r12
	add rbx, 32
	cmp r12, qword ptr [rbp - 208]
	mov r15, qword ptr [rbp - 64]
	jne .L22010
	jmp .L206f2
.L22895:
	xor esi, esi
	jmp .L2289e
.L22899:
	mov esi, 32
.L2289e:
	test dl, 6
	jne .L228b4
	lea r8, [rip + mp3_data_1865ec]
	mov eax, 32
	jmp .L22960
.L228b4:
	test r11b, 8
	jne .L228cb
	lea r8, [rip + mp3_data_1865ef]
	mov eax, 30
	jmp .L22960
.L228cb:
	movzx edi, byte ptr [r15 + 2]
	mov edx, edi
	shr dl, 2
	and dl, 3
	mov r8d, r11d
	shr r8d
	and r8d, 3
	dec r8d
	movsxd r8, r8d
	shr edi, 4
	lea r8, [r8 + 4*r8]
	lea r8, [r8 + 2*r8]
	add rax, r8
	movzx eax, byte ptr [rdi + rax + 45]
	lea edi, [rax + rax]
	cmp ecx, 3
	setne cl
	shr edi, cl
	test eax, eax
	mov eax, 192
	cmovne eax, edi
	cmp eax, 55
	ja .L22942
	xor eax, eax
	cmp dl, 2
	sete al
	lea eax, [4*rax + 8]
	lea r8, [rip + mp3_data_186604]
	jmp .L22960
.L2292d:
	mov byte ptr [r12 - 16], 0
.L22933:
	mov rax, qword ptr [rbp - 192]
	mov byte ptr [rax], 0
	jmp .L1faf8
.L22942:
	xor ecx, ecx
	cmp eax, 96
	setae cl
	cmp dl, 1
	lea ecx, [rcx + 2*rcx + 27]
	mov eax, 27
	cmovne eax, ecx
	lea r8, [rip + mp3_data_1865f8]
.L22960:
	mov byte ptr [rbp - 400], al
	cmp esi, eax
	cmovge esi, eax
	mov byte ptr [rbp - 399], sil
	mov eax, eax
	mov qword ptr [rbp - 88], rax
	lea rax, [r14 + r9]
	add rax, 5
	mov qword ptr [rbp - 104], rax
	xor r9d, r9d
	lea r13, [rip + mp3_data_186590]
	xor r11d, r11d
	xor r10d, r10d
	xor r15d, r15d
	jmp .L229d0
.L22999:
	mov ecx, edi
.L2299b:
	mov al, 8
	sub al, cl
	mov ecx, eax
	shr edx, cl
	or edx, r14d
.L229a6:
	mov eax, edx
	movzx ecx, byte ptr [r13 + rax]
.L229ae:
	test sil, sil
	movzx eax, cl
	cmove eax, r9d
	lea rcx, [r11 + r11]
	mov byte ptr [rbp + rcx - 397], al
	inc r11
	cmp r11, qword ptr [rbp - 88]
	je .L22ae8
.L229d0:
	mov eax, r15d
	cmp r11, rax
	jne .L229f7
	movzx eax, byte ptr [r8 + 2]
	add r15d, eax
	movzx r10d, byte ptr [r8 + 1]
	movzx r13d, byte ptr [r8]
	lea rax, [rip + mp3_data_186590]
	add r13, rax
	add r8, 3
.L229f7:
	lea eax, [r10 + r12]
	xor ebx, ebx
	cmp eax, dword ptr [rbp - 48]
	jg .L22a64
	mov ecx, r12d
	sar ecx, 3
	movsxd rdx, ecx
	and r12d, 7
	lea edi, [r10 + r12]
	mov ebx, 255
	mov ecx, r12d
	shr ebx, cl
	mov rcx, qword ptr [rbp - 56]
	movzx ecx, byte ptr [rcx + rdx]
	and ebx, ecx
	xor r14d, r14d
	cmp edi, 9
	jl .L22a57
	add rdx, qword ptr [rbp - 104]
	xor r14d, r14d
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L22a40:
	lea ecx, [rdi - 8]
	shl ebx, cl
	or r14d, ebx
	movzx ebx, byte ptr [rdx]
	inc rdx
	cmp edi, 16
	mov edi, ecx
	ja .L22a40
	jmp .L22a59
.L22a57:
	mov ecx, edi
.L22a59:
	mov dl, 8
	sub dl, cl
	mov ecx, edx
	shr ebx, cl
	or ebx, r14d
.L22a64:
	mov ecx, ebx
	movzx ecx, byte ptr [r13 + rcx]
	mov byte ptr [rbp + 2*r11 - 398], cl
	cmp r11, rsi
	jae .L22ae0
	lea r12d, [rax + r10]
	xor edx, edx
	cmp r12d, dword ptr [rbp - 48]
	jg .L229a6
	mov ecx, eax
	sar ecx, 3
	movsxd rbx, ecx
	and eax, 7
	lea edi, [rax + r10]
	mov edx, 255
	mov ecx, eax
	shr edx, cl
	mov rax, qword ptr [rbp - 56]
	movzx eax, byte ptr [rax + rbx]
	and edx, eax
	xor r14d, r14d
	cmp edi, 9
	jl .L22999
	add rbx, qword ptr [rbp - 104]
	xor r14d, r14d
	.byte 0x66,0x90
.L22ac0:
	lea ecx, [rdi - 8]
	shl edx, cl
	or r14d, edx
	movzx edx, byte ptr [rbx]
	inc rbx
	cmp edi, 16
	mov edi, ecx
	ja .L22ac0
	jmp .L2299b
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L22ae0:
	mov r12d, eax
	jmp .L229ae
.L22ae8:
	mov r11, qword ptr [rbp - 88]
	lea eax, [r11 + r11]
	mov r10d, dword ptr [rbp - 80]
	and r10b, 6
	xor edx, edx
	mov r15, qword ptr [rbp - 64]
	mov r13, qword ptr [rbp - 56]
	jmp .L22b34
.L22b04:
	mov edi, r8d
	add edi, r8d
	movzx r8d, byte ptr [r13 + rcx + 1]
	mov r12d, 1
.L22b16:
	mov cl, 8
	sub cl, r12b
	shr r8d, cl
	or r8d, edi
.L22b21:
	mov r12d, r9d
.L22b24:
	mov byte ptr [rbp + rdx - 334], r8b
	inc rdx
	cmp rax, rdx
	je .L22b93
.L22b34:
	xor ecx, ecx
	cmp byte ptr [rbp + rdx - 398], 0
	sete cl
	lea r8d, [4*rcx + 2]
	je .L22b24
	cmp r10b, 6
	je .L22b24
	lea r9d, [r12 + 2]
	xor r8d, r8d
	cmp r9d, dword ptr [rbp - 48]
	jg .L22b21
	mov edi, r12d
	sar edi, 3
	and r12d, 7
	mov r8d, 255
	mov ecx, r12d
	shr r8d, cl
	movsxd rcx, edi
	movzx edi, byte ptr [r13 + rcx]
	and r8d, edi
	cmp r12d, 7
	je .L22b04
	add r12d, 2
	xor edi, edi
	jmp .L22b16
.L22b93:
	lea r8, [rbp - 334]
	lea eax, [8*r11]
	lea r9, [rax + 2*rax]
	xor r10d, r10d
	lea r11, [rip + mp3_data_186610]
	jmp .L22bdb
.L22bb2:
	mov qword ptr [rbp + r10 - 1168], 0
	xorps xmm0, xmm0
.L22bc1:
	movss dword ptr [rbp + r10 - 1160], xmm0
	add r10, 12
	inc r8
	cmp r9, r10
	je .L22da5
.L22bdb:
	movzx r14d, byte ptr [r8 - 64]
	test r14d, r14d
	je .L22bb2
	movzx ecx, byte ptr [r8]
	mov r15d, 19
	shr r15d, cl
	lea eax, [r12 + 6]
	xor ebx, ebx
	cmp eax, dword ptr [rbp - 48]
	jg .L22c3f
	mov edx, r12d
	sar edx, 3
	mov ecx, r12d
	and ecx, 7
	mov ebx, 255
	shr ebx, cl
	movsxd rdx, edx
	movzx edi, byte ptr [r13 + rdx]
	and ebx, edi
	cmp ecx, 3
	jb .L22c30
	add ecx, -2
	mov edi, ebx
	shl edi, cl
	movzx ebx, byte ptr [r13 + rdx + 1]
	jmp .L22c35
.L22c30:
	add ecx, 6
	xor edi, edi
.L22c35:
	mov dl, 8
	sub dl, cl
	mov ecx, edx
	shr ebx, cl
	or ebx, edi
.L22c3f:
	lea edx, [r14 + 2*r14]
	add edx, -6
	movzx ecx, bx
	imul ecx, ecx, 43691
	shr ecx, 17
	lea edi, [rcx + 2*rcx]
	sub ebx, edi
	movzx edi, bx
	add edi, edx
	mov ebx, 2097152
	shr ebx, cl
	movsxd rcx, edi
	xorps xmm0, xmm0
	cvtsi2ss xmm0, ebx
	mulss xmm0, dword ptr [r11 + 4*rcx]
	movss dword ptr [rbp + r10 - 1168], xmm0
	test r15b, 2
	jne .L22c88
	mov r12d, eax
	jmp .L22d00
.L22c88:
	add r12d, 12
	xor ebx, ebx
	cmp r12d, dword ptr [rbp - 48]
	jg .L22cd3
	mov edi, eax
	sar edi, 3
	and eax, 7
	mov ebx, 255
	mov ecx, eax
	shr ebx, cl
	movsxd r14, edi
	movzx ecx, byte ptr [r13 + r14]
	and ebx, ecx
	cmp eax, 3
	jb .L22cc6
	add eax, -2
	mov edi, ebx
	mov ecx, eax
	shl edi, cl
	movzx ebx, byte ptr [r13 + r14 + 1]
	jmp .L22ccb
.L22cc6:
	add eax, 6
	xor edi, edi
.L22ccb:
	mov cl, 8
	sub cl, al
	shr ebx, cl
	or ebx, edi
.L22cd3:
	movzx eax, bx
	imul ecx, eax, 43691
	shr ecx, 17
	lea eax, [rcx + 2*rcx]
	sub ebx, eax
	mov eax, 2097152
	shr eax, cl
	movzx ecx, bx
	xorps xmm0, xmm0
	cvtsi2ss xmm0, eax
	add ecx, edx
	movsxd rax, ecx
	mulss xmm0, dword ptr [r11 + 4*rax]
.L22d00:
	movss dword ptr [rbp + r10 - 1164], xmm0
	test r15b, 1
	jne .L22d19
	mov r15, qword ptr [rbp - 64]
	jmp .L22bc1
.L22d19:
	lea eax, [r12 + 6]
	xor ebx, ebx
	cmp eax, dword ptr [rbp - 48]
	mov r15, qword ptr [rbp - 64]
	jg .L22d70
	mov edi, r12d
	sar edi, 3
	and r12d, 7
	mov ebx, 255
	mov ecx, r12d
	shr ebx, cl
	movsxd r14, edi
	movzx ecx, byte ptr [r13 + r14]
	and ebx, ecx
	cmp r12d, 3
	jb .L22d61
	add r12d, -2
	mov edi, ebx
	mov ecx, r12d
	shl edi, cl
	movzx ebx, byte ptr [r13 + r14 + 1]
	jmp .L22d67
.L22d61:
	add r12d, 6
	xor edi, edi
.L22d67:
	mov cl, 8
	sub cl, r12b
	shr ebx, cl
	or ebx, edi
.L22d70:
	movzx ecx, bx
	imul ecx, ecx, 43691
	shr ecx, 17
	lea edi, [rcx + 2*rcx]
	sub ebx, edi
	movzx edi, bx
	mov ebx, 2097152
	shr ebx, cl
	add edx, edi
	xorps xmm0, xmm0
	cvtsi2ss xmm0, ebx
	movsxd rcx, edx
	mulss xmm0, dword ptr [r11 + 4*rcx]
	mov r12d, eax
	jmp .L22bc1
.L22da5:
	mov rdx, qword ptr [rbp - 88]
	cmp esi, edx
	jae .L22dfe
	mov ecx, edx
	sub ecx, esi
	mov rax, rsi
	and ecx, 3
	je .L22dcc
	mov rax, rsi
.L22dbc:
	mov byte ptr [rbp + 2*rax - 397], 0
	inc rax
	dec rcx
	jne .L22dbc
.L22dcc:
	sub rsi, rdx
	cmp rsi, -4
	ja .L22dfe
.L22dd5:
	mov byte ptr [rbp + 2*rax - 397], 0
	mov byte ptr [rbp + 2*rax - 395], 0
	mov byte ptr [rbp + 2*rax - 393], 0
	mov byte ptr [rbp + 2*rax - 391], 0
	add rax, 4
	cmp rdx, rax
	jne .L22dd5
.L22dfe:
	lea r13, [rbp - 14464]
	xor ebx, ebx
	mov edx, 4608
	mov rdi, r13
	xor esi, esi
	call memset
	lea rax, [r15 + 2304]
	mov qword ptr [rbp - 72], rax
	lea rax, [rbp - 1168]
	xor ecx, ecx
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L22e30:
	mov qword ptr [rbp - 152], rax
	mov qword ptr [rbp - 176], rbx
	mov qword ptr [rbp - 160], rcx
	movsxd rax, ecx
	lea rax, [4*rax]
	add rax, r13
	mov qword ptr [rbp - 80], rax
	mov rax, qword ptr [rbp - 168]
	movsxd rcx, dword ptr [rax + 16]
	mov rax, rcx
	mov qword ptr [rbp - 136], rcx
	or rcx, 1
	movzx edx, byte ptr [rbp - 400]
	mov eax, edx
	add eax, eax
	mov qword ptr [rbp - 88], rax
	mov qword ptr [rbp - 120], rcx
	mov r10d, ecx
	lea rdi, [r10 - 1]
	mov r15d, 576
	xor eax, eax
	mov qword ptr [rbp - 128], rdx
	jmp .L22eb8
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L22ea0:
	mov rax, qword ptr [rbp - 144]
	inc rax
	cmp rax, 4
	mov rdx, qword ptr [rbp - 128]
	je .L230e0
.L22eb8:
	test rdx, rdx
	mov qword ptr [rbp - 144], rax
	je .L22ea0
	imul rax, qword ptr [rbp - 120]
	mov rcx, qword ptr [rbp - 80]
	lea r9, [rcx + 4*rax]
	mov esi, r12d
	xor r13d, r13d
	jmp .L22eff
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L22ee0:
	mov r12d, esi
.L22ee3:
	movsxd rax, r15d
	lea r9, [r9 + 4*rax]
	mov r15d, 18
	sub r15d, eax
	inc r13
	mov esi, r12d
	cmp r13, qword ptr [rbp - 88]
	je .L22ea0
.L22eff:
	movzx edx, byte ptr [rbp + r13 - 398]
	test edx, edx
	je .L22ee0
	cmp dl, 16
	ja .L22fd0
	lea ecx, [rdx - 1]
	mov r14d, 4294967295
	shl r14d, cl
	cmp dword ptr [rbp - 136], 0
	js .L22ee0
	inc r14d
	xor r8d, r8d
	jmp .L22f6c
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L22f40:
	mov ecx, r11d
.L22f43:
	mov al, 8
	sub al, cl
	mov ecx, eax
	shr ebx, cl
	or ebx, esi
.L22f4d:
	add ebx, r14d
	xorps xmm0, xmm0
	cvtsi2ss xmm0, ebx
	movss dword ptr [r9 + 4*r8], xmm0
	inc r8
	mov esi, r12d
	cmp r8, r10
	je .L22ee3
.L22f6c:
	lea r12d, [rsi + rdx]
	xor ebx, ebx
	cmp r12d, dword ptr [rbp - 48]
	jg .L22f4d
	mov eax, esi
	sar eax, 3
	cdqe
	and esi, 7
	lea r11d, [rsi + rdx]
	mov ebx, 255
	mov ecx, esi
	shr ebx, cl
	mov rcx, qword ptr [rbp - 56]
	movzx ecx, byte ptr [rcx + rax]
	and ebx, ecx
	xor esi, esi
	cmp r11d, 9
	jb .L22f40
	add rax, qword ptr [rbp - 104]
	xor esi, esi
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L22fb0:
	lea ecx, [r11 - 8]
	shl ebx, cl
	or esi, ebx
	movzx ebx, byte ptr [rax]
	inc rax
	cmp r11d, 16
	mov r11d, ecx
	ja .L22fb0
	jmp .L22f43
	.byte 0x0f,0x1f,0x40,0x00
.L22fd0:
	add dl, -17
	mov r14d, 2
	mov ecx, edx
	shl r14d, cl
	mov ebx, r14d
	shr ebx, 3
	mov r11d, r14d
	sub r11d, ebx
	lea r12d, [r11 + rsi]
	add r12d, 3
	xor eax, eax
	cmp r12d, dword ptr [rbp - 48]
	jg .L23066
	add r11d, 3
	mov eax, esi
	sar eax, 3
	movsxd rdx, eax
	and esi, 7
	add r11d, esi
	mov eax, 255
	mov ecx, esi
	shr eax, cl
	mov rcx, qword ptr [rbp - 56]
	movzx ecx, byte ptr [rcx + rdx]
	and eax, ecx
	xor r8d, r8d
	cmp r11d, 9
	jl .L2305c
	add rdx, qword ptr [rbp - 104]
	add esi, r14d
	sub esi, ebx
	add esi, 11
	xor r8d, r8d
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L23040:
	lea ecx, [rsi - 16]
	shl eax, cl
	or r8d, eax
	movzx eax, byte ptr [rdx]
	inc rdx
	add esi, -8
	cmp esi, 16
	ja .L23040
	add esi, -8
	mov r11d, esi
.L2305c:
	mov cl, 8
	sub cl, r11b
	shr eax, cl
	or eax, r8d
.L23066:
	mov rdx, qword ptr [rbp - 136]
	test edx, edx
	js .L22ee3
	lea ecx, [r14 + 1]
	shr r14d
	xor esi, esi
	cmp edx, 2
	jb .L230c2
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L23090:
	xor edx, edx
	div ecx
	sub edx, r14d
	xorps xmm0, xmm0
	cvtsi2ss xmm0, edx
	movss dword ptr [r9 + 4*rsi], xmm0
	xor edx, edx
	div ecx
	sub edx, r14d
	xorps xmm0, xmm0
	cvtsi2ss xmm0, edx
	movss dword ptr [r9 + 4*rsi + 4], xmm0
	add rsi, 2
	cmp rdi, rsi
	jne .L23090
.L230c2:
	xor edx, edx
	div ecx
	sub edx, r14d
	xorps xmm0, xmm0
	cvtsi2ss xmm0, edx
	movss dword ptr [r9 + 4*rsi], xmm0
	jmp .L22ee3
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L230e0:
	mov rcx, qword ptr [rbp - 160]
	lea ecx, [rcx + 4*r10]
	cmp ecx, 12
	jne .L23226
	movzx eax, byte ptr [rbp - 399]
	mov rcx, rdx
	sub rcx, rax
	shl eax, 3
	lea esi, [rax + 8*rax]
	lea rax, [rbp - 12160]
	lea rdi, [rax + rsi]
	lea r13, [rbp - 14464]
	add rsi, r13
	shl rcx, 3
	lea rdx, [rcx + 8*rcx]
	call memcpy_import
	mov rax, qword ptr [rbp - 128]
	test rax, rax
	mov r15, qword ptr [rbp - 64]
	mov rsi, qword ptr [rbp - 152]
	je .L231d1
	lea eax, [8*rax]
	lea rax, [rax + 2*rax]
	xor ecx, ecx
	mov rdx, r13
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L23160:
	movss xmm0, dword ptr [rsi + rcx]
	movss xmm1, dword ptr [rsi + rcx + 12]
	shufps xmm0, xmm0, 0
	movups xmm2, xmmword ptr [rdx]
	movups xmm3, xmmword ptr [rdx + 16]
	movups xmm4, xmmword ptr [rdx + 32]
	mulps xmm2, xmm0
	movups xmmword ptr [rdx], xmm2
	movups xmm2, xmmword ptr [rdx + 2304]
	shufps xmm1, xmm1, 0
	mulps xmm2, xmm1
	movups xmmword ptr [rdx + 2304], xmm2
	mulps xmm3, xmm0
	movups xmmword ptr [rdx + 16], xmm3
	movups xmm2, xmmword ptr [rdx + 2320]
	mulps xmm2, xmm1
	movups xmmword ptr [rdx + 2320], xmm2
	mulps xmm4, xmm0
	movups xmmword ptr [rdx + 32], xmm4
	movups xmm0, xmmword ptr [rdx + 2336]
	mulps xmm0, xmm1
	movups xmmword ptr [rdx + 2336], xmm0
	add rcx, 24
	add rdx, 72
	cmp eax, ecx
	jne .L23160
.L231d1:
	mov rbx, qword ptr [rbp - 168]
	mov ecx, dword ptr [rbx + 8]
	mov rdi, qword ptr [rbp - 72]
	mov rsi, r13
	mov edx, 12
	mov r14, qword ptr [rbp - 184]
	mov r8, r14
	lea r9, [rbp - 9696]
	call L3_decode_scalefactors_and_huffman
	mov edx, 4608
	mov rdi, r13
	xor esi, esi
	call memset
	xor ecx, ecx
	movsxd rax, dword ptr [rbx + 8]
	lea rax, [rax + 2*rax]
	shl rax, 8
	add r14, rax
	mov qword ptr [rbp - 184], r14
	jmp .L23231
.L23226:
	mov r15, qword ptr [rbp - 64]
	lea r13, [rbp - 14464]
.L23231:
	mov rbx, qword ptr [rbp - 176]
	cmp r12d, dword ptr [rbp - 48]
	mov rax, qword ptr [rbp - 152]
	jg .L22933
	inc rbx
	add rax, 4
	cmp rbx, 3
	jne .L22e30
	mov edi, 1
	jmp .L232c9
.L23261:
	mov r12d, dword ptr [rbp - 17416]
	mov ebx, dword ptr [rbp - 17412]
	add r12d, 7
	shr r12d, 3
.L23276:
	shr ebx, 3
	mov eax, ebx
	sub eax, r12d
	cmp eax, 511
	mov r14d, 511
	cmovl r14d, eax
	test eax, eax
	jle .L232b9
	lea rdi, [r15 + 6156]
	add ebx, 4294966785
	cmp eax, 512
	cmovae r12d, ebx
	lea rsi, [rbp - 17408]
	add rsi, r12
	mov edx, r14d
	call memmove
.L232b9:
	xor edi, edi
	movzx eax, byte ptr [rbp - 105]
	mov dil, al
	mov dword ptr [r15 + 6144], r14d
.L232c9:
	movzx eax, byte ptr [r15 + 6153]
	mov edx, eax
	not edx
	and eax, 14
	cmp eax, 2
	sete cl
	mov esi, 1152
	shr esi, cl
	test dl, 6
	mov eax, 384
	cmovne eax, esi
	imul eax, edi
	jmp .L1fafa
.L232f8:
	lea eax, [r13 + 4]
	cmp eax, r14d
	jg .L1f4af
	movsxd rax, r13d
	cmp byte ptr [rbx + rax], -1
	jne .L1f4af
	movzx ecx, byte ptr [rbx + rax + 1]
	mov edx, ecx
	not edx
	test dl, -16
	setne dl
	mov r8d, ecx
	and r8d, -2
	cmp r8d, 226
	setne r8b
	test cl, 6
	je .L1f4af
	and dl, r8b
	jne .L1f4af
	xor dil, cl
	cmp dil, 1
	ja .L1f4af
	movzx eax, byte ptr [rbx + rax + 2]
	mov ecx, eax
	and ecx, -16
	cmp ecx, 240
	je .L1f4af
	mov ecx, eax
	and ecx, 12
	cmp ecx, 12
	je .L1f4af
	cmp sil, 16
	setb cl
	xor sil, al
	cmp al, 16
	setb al
	test sil, 12
	jne .L1f4af
	xor cl, al
	jne .L1f4af
	test r13d, r13d
	jne .L1fc8e
	jmp .L1f4af
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size mp3dec_decode_frame, . - mp3dec_decode_frame
.endif

// Unsure: minimp3 layer 3 granule decoding with scale factors and Huffman data.
.ifndef FROM_C_L3_decode_scalefactors_and_huffman
	.section .text.L3_decode_scalefactors_and_huffman,"ax",@progbits
	.globl L3_decode_scalefactors_and_huffman
	.type L3_decode_scalefactors_and_huffman,@function
L3_decode_scalefactors_and_huffman:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 792
	mov qword ptr [rbp - 48], r9
	mov r15, r8
	mov r14d, edx
	mov r10, rdi
	test ecx, ecx
	mov qword ptr [rbp - 208], rsi
	jle .L23ec5
	lea eax, [r14 - 3]
	cdqe
	mov r12d, r14d
	mov r13, rcx
	mov ecx, ecx
	xor edx, edx
	movaps xmm11, xmmword ptr [rip + mp3_block_16b2e0]
	movaps xmm4, xmmword ptr [rip + mp3_block_16b0d0]
	movaps xmm7, xmmword ptr [rip + mp3_block_16b7a0]
	movaps xmm9, xmmword ptr [rip + mp3_block_16c450]
	movaps xmm13, xmmword ptr [rip + mp3_block_16c360]
	movaps xmm2, xmmword ptr [rip + mp3_block_16bb70]
	movaps xmm12, xmmword ptr [rip + mp3_block_16b920]
	jmp .L2343c
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L23430:
	inc rdx
	cmp rdx, rcx
	je .L23ecb
.L2343c:
	test r14d, r14d
	jle .L23430
	lea r11, [rdx + 8*rdx]
	shl r11, 8
	add r11, rsi
	xor edi, edi
	jmp .L23699
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L23460:
	movlps qword ptr [r8], xmm6
	movaps xmm0, xmmword ptr [rbp - 576]
	addps xmm0, xmm1
	movlps qword ptr [r8 + 72], xmm0
	movaps xmm0, xmmword ptr [rbp - 688]
	movaps xmm6, xmmword ptr [rbp - 704]
	addps xmm6, xmm0
	movlps qword ptr [r8 + 144], xmm6
	movaps xmm6, xmmword ptr [rbp - 560]
	addps xmm1, xmm6
	movlps qword ptr [r8 + 216], xmm1
	movaps xmm1, xmmword ptr [rbp - 416]
	addps xmm5, xmm1
	movsd xmm8, qword ptr [rbp - 816]
	movsd qword ptr [r8 + 288], xmm8
	addps xmm6, xmm5
	movlps qword ptr [r8 + 360], xmm6
	movaps xmm6, xmmword ptr [rbp - 672]
	addps xmm0, xmm6
	movlps qword ptr [r8 + 432], xmm0
	movaps xmm0, xmmword ptr [rbp - 544]
	addps xmm5, xmm0
	movlps qword ptr [r8 + 504], xmm5
	movaps xmm5, xmmword ptr [rbp - 400]
	addps xmm1, xmm5
	movsd xmm8, qword ptr [rbp - 800]
	movsd qword ptr [r8 + 576], xmm8
	addps xmm0, xmm1
	movlps qword ptr [r8 + 648], xmm0
	movaps xmm0, xmmword ptr [rbp - 656]
	addps xmm6, xmm0
	movlps qword ptr [r8 + 720], xmm6
	movaps xmm6, xmmword ptr [rbp - 528]
	addps xmm1, xmm6
	movlps qword ptr [r8 + 792], xmm1
	movaps xmm1, xmmword ptr [rbp - 384]
	addps xmm5, xmm1
	movsd xmm8, qword ptr [rbp - 784]
	movsd qword ptr [r8 + 864], xmm8
	addps xmm6, xmm5
	movlps qword ptr [r8 + 936], xmm6
	movaps xmm6, xmmword ptr [rbp - 640]
	addps xmm0, xmm6
	movlps qword ptr [r8 + 1008], xmm0
	movaps xmm0, xmmword ptr [rbp - 512]
	addps xmm5, xmm0
	movlps qword ptr [r8 + 1080], xmm5
	movaps xmm5, xmmword ptr [rbp - 368]
	addps xmm1, xmm5
	movsd xmm8, qword ptr [rbp - 768]
	movsd qword ptr [r8 + 1152], xmm8
	addps xmm0, xmm1
	movlps qword ptr [r8 + 1224], xmm0
	movaps xmm0, xmmword ptr [rbp - 624]
	addps xmm6, xmm0
	movlps qword ptr [r8 + 1296], xmm6
	movaps xmm6, xmmword ptr [rbp - 496]
	addps xmm1, xmm6
	movlps qword ptr [r8 + 1368], xmm1
	movaps xmm1, xmmword ptr [rbp - 352]
	addps xmm5, xmm1
	movsd xmm8, qword ptr [rbp - 752]
	movsd qword ptr [r8 + 1440], xmm8
	addps xmm6, xmm5
	movlps qword ptr [r8 + 1512], xmm6
	movaps xmm6, xmmword ptr [rbp - 608]
	addps xmm0, xmm6
	movlps qword ptr [r8 + 1584], xmm0
	movaps xmm0, xmmword ptr [rbp - 480]
	addps xmm5, xmm0
	movlps qword ptr [r8 + 1656], xmm5
	movaps xmm5, xmmword ptr [rbp - 336]
	addps xmm1, xmm5
	movsd xmm8, qword ptr [rbp - 736]
	movsd qword ptr [r8 + 1728], xmm8
	addps xmm0, xmm1
	movlps qword ptr [r8 + 1800], xmm0
	movaps xmm0, xmmword ptr [rbp - 592]
	addps xmm6, xmm0
	movlps qword ptr [r8 + 1872], xmm6
	movaps xmm6, xmmword ptr [rbp - 464]
	addps xmm1, xmm6
	movlps qword ptr [r8 + 1944], xmm1
	movsd xmm1, qword ptr [rbp - 720]
	movsd qword ptr [r8 + 2016], xmm1
	addps xmm6, xmm5
	movlps qword ptr [r8 + 2088], xmm6
	movlps qword ptr [r8 + 2160], xmm0
	movlps qword ptr [r8 + 2232], xmm5
.L2368c:
	add rdi, 4
	cmp rdi, r12
	jae .L23430
.L23699:
	movups xmm1, xmmword ptr [r11 + 4*rdi]
	movups xmm5, xmmword ptr [r11 + 4*rdi + 1080]
	movups xmm6, xmmword ptr [r11 + 4*rdi + 1152]
	movups xmm8, xmmword ptr [r11 + 4*rdi + 2232]
	movaps xmm10, xmm5
	addps xmm10, xmm6
	subps xmm5, xmm6
	movaps xmm6, xmm1
	addps xmm6, xmm8
	mulps xmm5, xmmword ptr [rip + mp3_block_16c440]
	subps xmm1, xmm8
	mulps xmm1, xmmword ptr [rip + mp3_block_16c0a0]
	movaps xmm8, xmm10
	addps xmm8, xmm6
	movaps xmmword ptr [rbp - 832], xmm8
	subps xmm6, xmm10
	movaps xmm0, xmmword ptr [rip + mp3_block_16b580]
	mulps xmm6, xmm0
	movaps xmmword ptr [rbp - 704], xmm6
	movaps xmm6, xmm5
	addps xmm6, xmm1
	movaps xmmword ptr [rbp - 576], xmm6
	subps xmm1, xmm5
	mulps xmm1, xmm0
	movaps xmmword ptr [rbp - 448], xmm1
	movups xmm1, xmmword ptr [r11 + 4*rdi + 72]
	movups xmm5, xmmword ptr [r11 + 4*rdi + 1008]
	movups xmm6, xmmword ptr [r11 + 4*rdi + 1224]
	movups xmm8, xmmword ptr [r11 + 4*rdi + 2160]
	movaps xmm10, xmm5
	addps xmm10, xmm6
	subps xmm5, xmm6
	movaps xmm6, xmm1
	addps xmm6, xmm8
	mulps xmm5, xmmword ptr [rip + mp3_block_16bf70]
	subps xmm1, xmm8
	mulps xmm1, xmmword ptr [rip + mp3_block_16be00]
	movaps xmm8, xmm10
	addps xmm8, xmm6
	movaps xmmword ptr [rbp - 816], xmm8
	subps xmm6, xmm10
	movaps xmm0, xmmword ptr [rip + mp3_block_16b6f0]
	mulps xmm6, xmm0
	movaps xmmword ptr [rbp - 688], xmm6
	movaps xmm6, xmm5
	addps xmm6, xmm1
	movaps xmmword ptr [rbp - 560], xmm6
	subps xmm1, xmm5
	mulps xmm1, xmm0
	movaps xmmword ptr [rbp - 432], xmm1
	movups xmm1, xmmword ptr [r11 + 4*rdi + 144]
	movups xmm5, xmmword ptr [r11 + 4*rdi + 936]
	movups xmm6, xmmword ptr [r11 + 4*rdi + 1296]
	movups xmm8, xmmword ptr [r11 + 4*rdi + 2088]
	movaps xmm10, xmm5
	addps xmm10, xmm6
	subps xmm5, xmm6
	movaps xmm6, xmm1
	addps xmm6, xmm8
	mulps xmm5, xmmword ptr [rip + mp3_block_16baa0]
	subps xmm1, xmm8
	mulps xmm1, xmmword ptr [rip + mp3_block_16b900]
	movaps xmm8, xmm10
	addps xmm8, xmm6
	movaps xmmword ptr [rbp - 800], xmm8
	subps xmm6, xmm10
	movaps xmm0, xmmword ptr [rip + mp3_block_16bc80]
	mulps xmm6, xmm0
	movaps xmmword ptr [rbp - 672], xmm6
	movaps xmm6, xmm5
	addps xmm6, xmm1
	movaps xmmword ptr [rbp - 544], xmm6
	subps xmm1, xmm5
	mulps xmm1, xmm0
	movaps xmmword ptr [rbp - 416], xmm1
	movups xmm1, xmmword ptr [r11 + 4*rdi + 216]
	movups xmm5, xmmword ptr [r11 + 4*rdi + 864]
	movups xmm6, xmmword ptr [r11 + 4*rdi + 1368]
	movups xmm8, xmmword ptr [r11 + 4*rdi + 2016]
	movaps xmm10, xmm5
	addps xmm10, xmm6
	subps xmm5, xmm6
	movaps xmm6, xmm1
	addps xmm6, xmm8
	mulps xmm5, xmmword ptr [rip + mp3_block_16c040]
	subps xmm1, xmm8
	mulps xmm1, xmmword ptr [rip + mp3_block_16bab0]
	movaps xmm8, xmm10
	addps xmm8, xmm6
	movaps xmmword ptr [rbp - 784], xmm8
	subps xmm6, xmm10
	movaps xmm0, xmmword ptr [rip + mp3_block_16c250]
	mulps xmm6, xmm0
	movaps xmmword ptr [rbp - 656], xmm6
	movaps xmm6, xmm5
	addps xmm6, xmm1
	movaps xmmword ptr [rbp - 528], xmm6
	subps xmm1, xmm5
	mulps xmm1, xmm0
	movaps xmmword ptr [rbp - 400], xmm1
	movups xmm1, xmmword ptr [r11 + 4*rdi + 288]
	movups xmm5, xmmword ptr [r11 + 4*rdi + 792]
	movups xmm6, xmmword ptr [r11 + 4*rdi + 1440]
	movups xmm8, xmmword ptr [r11 + 4*rdi + 1944]
	movaps xmm10, xmm5
	addps xmm10, xmm6
	subps xmm5, xmm6
	movaps xmm6, xmm1
	addps xmm6, xmm8
	mulps xmm5, xmmword ptr [rip + mp3_block_16b8a0]
	subps xmm1, xmm8
	mulps xmm1, xmmword ptr [rip + mp3_block_16bc90]
	movaps xmm8, xmm10
	addps xmm8, xmm6
	movaps xmmword ptr [rbp - 768], xmm8
	subps xmm6, xmm10
	movaps xmm0, xmmword ptr [rip + mp3_block_16c2b0]
	mulps xmm6, xmm0
	movaps xmmword ptr [rbp - 640], xmm6
	movaps xmm6, xmm5
	addps xmm6, xmm1
	movaps xmmword ptr [rbp - 512], xmm6
	subps xmm1, xmm5
	mulps xmm1, xmm0
	movaps xmmword ptr [rbp - 384], xmm1
	movups xmm1, xmmword ptr [r11 + 4*rdi + 360]
	movups xmm5, xmmword ptr [r11 + 4*rdi + 720]
	movups xmm6, xmmword ptr [r11 + 4*rdi + 1512]
	movups xmm8, xmmword ptr [r11 + 4*rdi + 1872]
	movaps xmm10, xmm5
	addps xmm10, xmm6
	subps xmm5, xmm6
	movaps xmm6, xmm1
	addps xmm6, xmm8
	mulps xmm5, xmmword ptr [rip + mp3_block_16b1e0]
	subps xmm1, xmm8
	mulps xmm1, xmmword ptr [rip + mp3_block_16b910]
	movaps xmm8, xmm10
	addps xmm8, xmm6
	movaps xmmword ptr [rbp - 752], xmm8
	subps xmm6, xmm10
	movaps xmm0, xmmword ptr [rip + mp3_block_16bca0]
	mulps xmm6, xmm0
	movaps xmmword ptr [rbp - 624], xmm6
	movaps xmm6, xmm5
	addps xmm6, xmm1
	movaps xmmword ptr [rbp - 496], xmm6
	subps xmm1, xmm5
	mulps xmm1, xmm0
	movaps xmmword ptr [rbp - 368], xmm1
	movups xmm1, xmmword ptr [r11 + 4*rdi + 432]
	movups xmm5, xmmword ptr [r11 + 4*rdi + 648]
	movups xmm6, xmmword ptr [r11 + 4*rdi + 1584]
	movups xmm8, xmmword ptr [r11 + 4*rdi + 1800]
	movaps xmm10, xmm5
	addps xmm10, xmm6
	subps xmm5, xmm6
	movaps xmm6, xmm1
	addps xmm6, xmm8
	mulps xmm5, xmmword ptr [rip + mp3_block_16bac0]
	subps xmm1, xmm8
	mulps xmm1, xmmword ptr [rip + mp3_block_16b650]
	movaps xmm8, xmm10
	addps xmm8, xmm6
	movaps xmmword ptr [rbp - 736], xmm8
	subps xmm6, xmm10
	movaps xmm0, xmmword ptr [rip + mp3_block_16b9b0]
	mulps xmm6, xmm0
	movaps xmmword ptr [rbp - 608], xmm6
	movaps xmm6, xmm5
	addps xmm6, xmm1
	movaps xmmword ptr [rbp - 480], xmm6
	subps xmm1, xmm5
	mulps xmm1, xmm0
	movaps xmmword ptr [rbp - 352], xmm1
	movups xmm1, xmmword ptr [r11 + 4*rdi + 504]
	movups xmm5, xmmword ptr [r11 + 4*rdi + 576]
	movups xmm6, xmmword ptr [r11 + 4*rdi + 1656]
	movups xmm8, xmmword ptr [r11 + 4*rdi + 1728]
	movaps xmm10, xmm5
	addps xmm10, xmm6
	subps xmm5, xmm6
	movaps xmm6, xmm1
	addps xmm6, xmm8
	subps xmm1, xmm8
	movaps xmm8, xmm10
	addps xmm8, xmm6
	movaps xmmword ptr [rbp - 720], xmm8
	subps xmm6, xmm10
	mulps xmm5, xmmword ptr [rip + mp3_block_16c350]
	mulps xmm1, xmmword ptr [rip + mp3_block_16bf80]
	movaps xmm0, xmmword ptr [rip + mp3_block_16b660]
	mulps xmm6, xmm0
	movaps xmmword ptr [rbp - 592], xmm6
	movaps xmm6, xmm5
	addps xmm6, xmm1
	movaps xmmword ptr [rbp - 464], xmm6
	subps xmm1, xmm5
	mulps xmm1, xmm0
	movaps xmmword ptr [rbp - 336], xmm1
	lea r8, [r11 + 4*rdi]
	xor r9d, r9d
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L23ae0:
	movaps xmm14, xmmword ptr [rbp + r9 - 832]
	movaps xmm0, xmmword ptr [rbp + r9 - 816]
	movaps xmm5, xmmword ptr [rbp + r9 - 800]
	movaps xmm3, xmm9
	movaps xmm9, xmm7
	movaps xmm7, xmm4
	movaps xmm4, xmm11
	movaps xmm11, xmmword ptr [rbp + r9 - 784]
	movaps xmm8, xmmword ptr [rbp + r9 - 768]
	movaps xmm10, xmmword ptr [rbp + r9 - 752]
	movaps xmm15, xmmword ptr [rbp + r9 - 736]
	movaps xmm1, xmmword ptr [rbp + r9 - 720]
	movaps xmm6, xmm14
	subps xmm6, xmm1
	addps xmm14, xmm1
	movaps xmm1, xmm0
	subps xmm1, xmm15
	addps xmm0, xmm15
	movaps xmm15, xmm5
	subps xmm15, xmm10
	addps xmm5, xmm10
	movaps xmm10, xmm11
	subps xmm10, xmm8
	addps xmm11, xmm8
	movaps xmm8, xmm14
	subps xmm8, xmm11
	addps xmm11, xmm14
	movaps xmm14, xmm0
	subps xmm14, xmm5
	addps xmm5, xmm0
	movaps xmm0, xmm5
	addps xmm0, xmm11
	movaps xmmword ptr [rbp + r9 - 832], xmm0
	subps xmm11, xmm5
	mulps xmm11, xmm2
	movaps xmmword ptr [rbp + r9 - 768], xmm11
	addps xmm10, xmm15
	addps xmm15, xmm1
	mulps xmm15, xmm2
	addps xmm1, xmm6
	movaps xmm0, xmm1
	mulps xmm0, xmm12
	subps xmm10, xmm0
	movaps xmm11, xmm10
	mulps xmm11, xmmword ptr [rip + mp3_block_16b260]
	addps xmm11, xmm1
	movaps xmm1, xmm6
	subps xmm1, xmm15
	addps xmm15, xmm6
	movaps xmm5, xmm15
	addps xmm5, xmm11
	subps xmm15, xmm11
	mulps xmm11, xmm12
	subps xmm10, xmm11
	movaps xmm11, xmm4
	movaps xmm4, xmm7
	movaps xmm7, xmm9
	movaps xmm9, xmm3
	movaps xmm3, xmmword ptr [rip + mp3_block_16bb80]
	addps xmm14, xmm8
	mulps xmm14, xmm2
	mulps xmm5, xmm11
	movaps xmmword ptr [rbp + r9 - 816], xmm5
	movaps xmm0, xmm8
	addps xmm0, xmm14
	mulps xmm0, xmm4
	movaps xmmword ptr [rbp + r9 - 800], xmm0
	movaps xmm0, xmm1
	subps xmm0, xmm10
	mulps xmm0, xmm7
	movaps xmmword ptr [rbp + r9 - 784], xmm0
	addps xmm1, xmm10
	mulps xmm1, xmm9
	movaps xmmword ptr [rbp + r9 - 752], xmm1
	subps xmm8, xmm14
	mulps xmm8, xmm13
	movaps xmmword ptr [rbp + r9 - 736], xmm8
	mulps xmm15, xmm3
	movaps xmmword ptr [rbp + r9 - 720], xmm15
	sub r9, -128
	cmp r9d, 512
	jne .L23ae0
	movaps xmm6, xmmword ptr [rbp - 832]
	movaps xmm5, xmmword ptr [rbp - 432]
	movaps xmm1, xmmword ptr [rbp - 448]
	addps xmm1, xmm5
	cmp rdi, rax
	jg .L23460
	movups xmmword ptr [r8], xmm6
	movaps xmm0, xmmword ptr [rbp - 576]
	addps xmm0, xmm1
	movups xmmword ptr [r8 + 72], xmm0
	movaps xmm0, xmmword ptr [rbp - 688]
	movaps xmm6, xmmword ptr [rbp - 704]
	addps xmm6, xmm0
	movups xmmword ptr [r8 + 144], xmm6
	movaps xmm6, xmmword ptr [rbp - 560]
	addps xmm1, xmm6
	movups xmmword ptr [r8 + 216], xmm1
	movaps xmm1, xmmword ptr [rbp - 816]
	movaps xmm8, xmmword ptr [rbp - 416]
	addps xmm5, xmm8
	movups xmmword ptr [r8 + 288], xmm1
	addps xmm6, xmm5
	movups xmmword ptr [r8 + 360], xmm6
	movaps xmm1, xmmword ptr [rbp - 672]
	addps xmm0, xmm1
	movups xmmword ptr [r8 + 432], xmm0
	movaps xmm0, xmmword ptr [rbp - 544]
	addps xmm5, xmm0
	movups xmmword ptr [r8 + 504], xmm5
	movaps xmm5, xmmword ptr [rbp - 800]
	movaps xmm6, xmmword ptr [rbp - 400]
	addps xmm8, xmm6
	movups xmmword ptr [r8 + 576], xmm5
	addps xmm0, xmm8
	movups xmmword ptr [r8 + 648], xmm0
	movaps xmm0, xmmword ptr [rbp - 656]
	addps xmm1, xmm0
	movups xmmword ptr [r8 + 720], xmm1
	movaps xmm1, xmmword ptr [rbp - 528]
	addps xmm8, xmm1
	movups xmmword ptr [r8 + 792], xmm8
	movaps xmm5, xmmword ptr [rbp - 784]
	movaps xmm8, xmmword ptr [rbp - 384]
	addps xmm6, xmm8
	movups xmmword ptr [r8 + 864], xmm5
	addps xmm1, xmm6
	movups xmmword ptr [r8 + 936], xmm1
	movaps xmm1, xmmword ptr [rbp - 640]
	addps xmm0, xmm1
	movups xmmword ptr [r8 + 1008], xmm0
	movaps xmm0, xmmword ptr [rbp - 512]
	addps xmm6, xmm0
	movups xmmword ptr [r8 + 1080], xmm6
	movaps xmm5, xmmword ptr [rbp - 768]
	movaps xmm6, xmmword ptr [rbp - 368]
	addps xmm8, xmm6
	movups xmmword ptr [r8 + 1152], xmm5
	addps xmm0, xmm8
	movups xmmword ptr [r8 + 1224], xmm0
	movaps xmm0, xmmword ptr [rbp - 624]
	addps xmm1, xmm0
	movups xmmword ptr [r8 + 1296], xmm1
	movaps xmm1, xmmword ptr [rbp - 496]
	addps xmm8, xmm1
	movups xmmword ptr [r8 + 1368], xmm8
	movaps xmm5, xmmword ptr [rbp - 752]
	movaps xmm8, xmmword ptr [rbp - 352]
	addps xmm6, xmm8
	movups xmmword ptr [r8 + 1440], xmm5
	addps xmm1, xmm6
	movups xmmword ptr [r8 + 1512], xmm1
	movaps xmm1, xmmword ptr [rbp - 608]
	addps xmm0, xmm1
	movups xmmword ptr [r8 + 1584], xmm0
	movaps xmm0, xmmword ptr [rbp - 480]
	addps xmm6, xmm0
	movups xmmword ptr [r8 + 1656], xmm6
	movaps xmm5, xmmword ptr [rbp - 736]
	movaps xmm6, xmmword ptr [rbp - 336]
	addps xmm8, xmm6
	movups xmmword ptr [r8 + 1728], xmm5
	addps xmm0, xmm8
	movups xmmword ptr [r8 + 1800], xmm0
	movaps xmm0, xmmword ptr [rbp - 592]
	addps xmm1, xmm0
	movups xmmword ptr [r8 + 1872], xmm1
	movaps xmm1, xmmword ptr [rbp - 464]
	addps xmm8, xmm1
	movups xmmword ptr [r8 + 1944], xmm8
	movaps xmm5, xmmword ptr [rbp - 720]
	movups xmmword ptr [r8 + 2016], xmm5
	addps xmm1, xmm6
	movups xmmword ptr [r8 + 2088], xmm1
	movups xmmword ptr [r8 + 2160], xmm0
	movups xmmword ptr [r8 + 2232], xmm6
	jmp .L2368c
.L23ec5:
	mov r13, rcx
	mov r12d, r14d
.L23ecb:
	mov edx, 3840
	mov rbx, qword ptr [rbp - 48]
	mov rdi, rbx
	mov qword ptr [rbp - 72], r10
	mov rsi, r10
	call memcpy_import
	lea rdi, [rbx + 3840]
	shl r12, 8
	xor esi, esi
	mov rdx, r12
	call memset
	mov qword ptr [rbp - 80], r14
	test r14d, r14d
	mov r9, r13
	jle .L24656
	mov eax, r9d
	shl eax, 5
	lea ecx, [r9 + 8*r9]
	shl ecx, 6
	movsxd rdx, r9d
	lea rsi, [rdx - 1]
	mov qword ptr [rbp - 280], rsi
	add ecx, 4294966720
	movsxd rcx, ecx
	cdqe
	mov esi, dword ptr [rbp - 80]
	mov qword ptr [rbp - 256], rsi
	lea rsi, [rdx + rdx]
	mov qword ptr [rbp - 192], rsi
	mov rdi, rdx
	shl rdi, 7
	sub rdi, rsi
	mov qword ptr [rbp - 264], rax
	lea rax, [4*rax]
	mov qword ptr [rbp - 248], rax
	lea rax, [2*rdx - 2]
	lea r8, [rdi + 2*rdx]
	add r8, -2
	mov r13, rdx
	shl r13, 6
	lea r10, [2*rdx]
	add r10, r13
	lea r11, [r10 + 2*rdx]
	add r11, -2
	sub r13, rsi
	lea rbx, [rax + 2*rdx]
	lea rdx, [2*rdx - 2]
	add rdx, r13
	lea r14, [rcx + 271]
	mov rax, qword ptr [rbp - 48]
	add rax, 4324
	mov qword ptr [rbp - 272], rcx
	add rcx, 307
	mov r12d, 1084
	mov esi, 1228
	mov qword ptr [rbp - 96], rsi
	mov rsi, qword ptr [rbp - 192]
	mov qword ptr [rbp - 88], rsi
	xor esi, esi
	mov qword ptr [rbp - 288], r9
	mov qword ptr [rbp - 200], r15
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L23ff0:
	mov qword ptr [rbp - 168], r13
	mov qword ptr [rbp - 160], r10
	mov qword ptr [rbp - 176], r8
	mov qword ptr [rbp - 136], rdx
	mov qword ptr [rbp - 144], rbx
	mov qword ptr [rbp - 128], r14
	mov qword ptr [rbp - 112], rcx
	mov qword ptr [rbp - 104], r12
	mov qword ptr [rbp - 120], rax
	mov qword ptr [rbp - 152], r11
	mov qword ptr [rbp - 184], rdi
	mov r13, r9
	mov r9, qword ptr [rbp - 208]
	lea rax, [r9 + 4*rsi]
	mov rcx, rsi
	mov r12, qword ptr [rbp - 264]
	imul rcx, r12
	lea rdx, [r15 + 2*rcx]
	mov qword ptr [rbp - 64], rdx
	mov r14, rsi
	shl r14, 8
	mov rcx, qword ptr [rbp - 280]
	lea rbx, [rdx + 2*rcx]
	movss xmm0, dword ptr [r9 + 4*rsi + 1152]
	mov r15, qword ptr [rbp - 48]
	movss dword ptr [r15 + r14 + 4080], xmm0
	mov rcx, qword ptr [rbp - 272]
	movss xmm0, dword ptr [rax + 4*rcx + 1152]
	movss dword ptr [r15 + r14 + 4084], xmm0
	movss xmm0, dword ptr [r9 + 4*rsi]
	movss dword ptr [r15 + r14 + 4088], xmm0
	movss xmm0, dword ptr [rax + 4*rcx]
	movss dword ptr [r15 + r14 + 4092], xmm0
	movss xmm0, dword ptr [r9 + 4*rsi + 1156]
	movss dword ptr [r15 + r14 + 4336], xmm0
	movss xmm0, dword ptr [rax + 4*rcx + 1156]
	movss dword ptr [r15 + r14 + 4340], xmm0
	mov qword ptr [rbp - 296], rsi
	movss xmm0, dword ptr [r9 + 4*rsi + 4]
	movss dword ptr [r15 + r14 + 4344], xmm0
	movss xmm0, dword ptr [rax + 4*rcx + 4]
	movss dword ptr [r15 + r14 + 4348], xmm0
	lea rax, [r15 + r14 + 240]
	mov qword ptr [rbp - 56], rax
	lea rdx, [r15 + r14]
	add rdx, 244
	mov rdi, rbx
	mov esi, r13d
	call mp3d_synth_scale_sample
	lea rdi, [rbx + 2*r12]
	lea rbx, [r15 + r14]
	add rbx, 496
	lea rdx, [r15 + r14]
	add rdx, 500
	mov esi, r13d
	call mp3d_synth_scale_sample
	mov r14, qword ptr [rbp - 64]
	mov rdi, r14
	mov esi, r13d
	mov rdx, qword ptr [rbp - 56]
	call mp3d_synth_scale_sample
	lea rdi, [r14 + 2*r12]
	mov esi, r13d
	mov rdx, rbx
	call mp3d_synth_scale_sample
	movaps xmm15, xmmword ptr [rip + mp3_block_16c460]
	movaps xmm14, xmmword ptr [rip + mp3_block_16bea0]
	mov rax, qword ptr [rbp - 96]
	mov r11, qword ptr [rbp - 112]
	mov rdx, qword ptr [rbp - 120]
	mov rdi, qword ptr [rbp - 104]
	mov r10, qword ptr [rbp - 128]
	mov r9, qword ptr [rbp - 144]
	mov rsi, qword ptr [rbp - 88]
	mov qword ptr [rbp - 56], rsi
	mov r13, qword ptr [rbp - 136]
	mov rsi, qword ptr [rbp - 168]
	mov qword ptr [rbp - 240], rsi
	mov rsi, qword ptr [rbp - 152]
	mov qword ptr [rbp - 232], rsi
	mov rsi, qword ptr [rbp - 160]
	mov qword ptr [rbp - 224], rsi
	mov rsi, qword ptr [rbp - 176]
	mov qword ptr [rbp - 216], rsi
	mov r8, qword ptr [rbp - 184]
	xor esi, esi
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L241f0:
	mov qword ptr [rbp - 64], r8
	mov qword ptr [rbp - 304], rdi
	mov qword ptr [rbp - 312], r10
	mov r8, qword ptr [rbp - 208]
	movss xmm0, dword ptr [r8 + rax - 4]
	movss dword ptr [rdx - 260], xmm0
	movss xmm0, dword ptr [r8 + 4*r11 - 4]
	movss dword ptr [rdx - 256], xmm0
	movss xmm0, dword ptr [r8 + rax]
	movss dword ptr [rdx - 252], xmm0
	movss xmm0, dword ptr [r8 + 4*r11]
	movss dword ptr [rdx - 248], xmm0
	movss xmm0, dword ptr [r8 + rdi]
	movss dword ptr [rdx - 4], xmm0
	movss xmm0, dword ptr [r8 + 4*r10]
	movss dword ptr [rdx], xmm0
	movss xmm0, dword ptr [r8 + rdi - 4]
	movss dword ptr [rdx - 508], xmm0
	movss xmm0, dword ptr [r8 + 4*r10 - 4]
	movss dword ptr [rdx - 504], xmm0
	lea rdi, [rip + mp3_data_1861d0]
	movss xmm2, dword ptr [rsi + rdi]
	movss xmm6, dword ptr [rsi + rdi + 4]
	movss xmm1, dword ptr [rsi + rdi + 8]
	movss xmm0, dword ptr [rsi + rdi + 12]
	shufps xmm2, xmm2, 0
	movups xmm3, xmmword ptr [rdx - 260]
	shufps xmm6, xmm6, 0
	movaps xmm10, xmm3
	movups xmm4, xmmword ptr [rdx - 4100]
	movups xmm5, xmmword ptr [rdx - 3844]
	mulps xmm10, xmm6
	movups xmm7, xmmword ptr [rdx - 3588]
	mulps xmm3, xmm2
	shufps xmm1, xmm1, 0
	mulps xmm2, xmm4
	shufps xmm0, xmm0, 0
	movups xmm8, xmmword ptr [rdx - 516]
	movaps xmm11, xmm8
	mulps xmm6, xmm4
	mulps xmm11, xmm0
	mulps xmm8, xmm1
	movss xmm4, dword ptr [rsi + rdi + 16]
	mulps xmm1, xmm5
	shufps xmm4, xmm4, 0
	movss xmm9, dword ptr [rsi + rdi + 20]
	shufps xmm9, xmm9, 0
	mulps xmm0, xmm5
	movups xmm5, xmmword ptr [rdx - 772]
	movaps xmm12, xmm5
	mulps xmm12, xmm9
	addps xmm2, xmm10
	mulps xmm5, xmm4
	mulps xmm4, xmm7
	mulps xmm9, xmm7
	subps xmm3, xmm6
	movss xmm7, dword ptr [rsi + rdi + 24]
	shufps xmm7, xmm7, 0
	movss xmm6, dword ptr [rsi + rdi + 28]
	addps xmm1, xmm11
	shufps xmm6, xmm6, 0
	movups xmm10, xmmword ptr [rdx - 1028]
	movups xmm11, xmmword ptr [rdx - 3332]
	subps xmm0, xmm8
	movaps xmm13, xmm10
	mulps xmm13, xmm6
	mulps xmm10, xmm7
	addps xmm4, xmm12
	mulps xmm7, xmm11
	mulps xmm6, xmm11
	movss xmm8, dword ptr [rsi + rdi + 32]
	subps xmm5, xmm9
	shufps xmm8, xmm8, 0
	movss xmm11, dword ptr [rsi + rdi + 36]
	shufps xmm11, xmm11, 0
	addps xmm7, xmm13
	movups xmm9, xmmword ptr [rdx - 1284]
	movups xmm12, xmmword ptr [rdx - 3076]
	movaps xmm13, xmm9
	subps xmm6, xmm10
	mulps xmm13, xmm11
	mulps xmm9, xmm8
	mulps xmm8, xmm12
	addps xmm8, xmm13
	mulps xmm11, xmm12
	subps xmm9, xmm11
	movss xmm10, dword ptr [rsi + rdi + 40]
	addps xmm1, xmm2
	shufps xmm10, xmm10, 0
	movss xmm2, dword ptr [rsi + rdi + 44]
	shufps xmm2, xmm2, 0
	addps xmm0, xmm3
	movups xmm3, xmmword ptr [rdx - 1540]
	movups xmm11, xmmword ptr [rdx - 2820]
	movaps xmm12, xmm3
	addps xmm4, xmm1
	mulps xmm12, xmm2
	mulps xmm3, xmm10
	mulps xmm10, xmm11
	addps xmm5, xmm0
	addps xmm10, xmm12
	mulps xmm2, xmm11
	subps xmm2, xmm3
	addps xmm7, xmm4
	movss xmm0, dword ptr [rsi + rdi + 48]
	shufps xmm0, xmm0, 0
	movss xmm3, dword ptr [rsi + rdi + 52]
	addps xmm6, xmm5
	shufps xmm3, xmm3, 0
	movups xmm1, xmmword ptr [rdx - 1796]
	movups xmm4, xmmword ptr [rdx - 2564]
	addps xmm8, xmm7
	movaps xmm5, xmm1
	mulps xmm5, xmm3
	mulps xmm1, xmm0
	addps xmm9, xmm6
	mulps xmm0, xmm4
	addps xmm0, xmm5
	mulps xmm3, xmm4
	addps xmm10, xmm8
	subps xmm1, xmm3
	movss xmm3, dword ptr [rsi + rdi + 56]
	shufps xmm3, xmm3, 0
	addps xmm2, xmm9
	movss xmm4, dword ptr [rsi + rdi + 60]
	shufps xmm4, xmm4, 0
	movups xmm5, xmmword ptr [rdx - 2052]
	addps xmm0, xmm10
	movups xmm6, xmmword ptr [rdx - 2308]
	movaps xmm7, xmm5
	mulps xmm7, xmm4
	addps xmm1, xmm2
	mulps xmm5, xmm3
	mulps xmm3, xmm6
	addps xmm3, xmm7
	addps xmm3, xmm0
	mulps xmm4, xmm6
	subps xmm4, xmm5
	addps xmm4, xmm1
	minps xmm4, xmm14
	maxps xmm4, xmm15
	minps xmm3, xmm14
	maxps xmm3, xmm15
	cvtps2dq xmm0, xmm4
	cvtps2dq xmm1, xmm3
	packssdw xmm0, xmm1
	pextrw r8d, xmm0, 1
	mov rbx, qword ptr [rbp - 200]
	mov word ptr [rbx + r9], r8w
	pextrw r8d, xmm0, 5
	mov word ptr [rbx + r13], r8w
	movd r8d, xmm0
	mov r14, r13
	mov r13, r9
	pextrw r9d, xmm0, 4
	mov r15, qword ptr [rbp - 56]
	mov word ptr [rbx + r15], r8w
	mov rcx, rax
	mov rax, qword ptr [rbp - 240]
	mov word ptr [rbx + rax], r9w
	pextrw r8d, xmm0, 3
	mov r10, qword ptr [rbp - 232]
	mov word ptr [rbx + r10], r8w
	pextrw r8d, xmm0, 7
	pextrw r9d, xmm0, 2
	mov rdi, qword ptr [rbp - 216]
	mov word ptr [rbx + rdi], r8w
	mov r12, qword ptr [rbp - 224]
	mov word ptr [rbx + r12], r9w
	mov r9, r13
	mov r13, r14
	pextrw r8d, xmm0, 6
	mov r14, qword ptr [rbp - 64]
	mov word ptr [rbx + r14], r8w
	mov r8, qword ptr [rbp - 64]
	add rsi, 64
	mov rbx, qword ptr [rbp - 192]
	sub r8, rbx
	sub rdi, rbx
	mov qword ptr [rbp - 216], rdi
	add r12, rbx
	mov qword ptr [rbp - 224], r12
	add r10, rbx
	mov qword ptr [rbp - 232], r10
	sub rax, rbx
	mov qword ptr [rbp - 240], rax
	mov rax, rcx
	mov rdi, qword ptr [rbp - 304]
	mov r10, qword ptr [rbp - 312]
	sub r13, rbx
	add r15, rbx
	mov qword ptr [rbp - 56], r15
	add r10, -18
	add rdi, -72
	add r9, rbx
	add rdx, -16
	add r11, 18
	add rax, 72
	cmp rsi, 960
	jne .L241f0
	mov rsi, qword ptr [rbp - 296]
	add rsi, 2
	mov rdi, qword ptr [rbp - 184]
	mov rax, qword ptr [rbp - 248]
	add rdi, rax
	mov r8, qword ptr [rbp - 176]
	add r8, rax
	mov r10, qword ptr [rbp - 160]
	add r10, rax
	mov r11, qword ptr [rbp - 152]
	add r11, rax
	mov r13, qword ptr [rbp - 168]
	add r13, rax
	mov rdx, qword ptr [rbp - 136]
	add rdx, rax
	add qword ptr [rbp - 88], rax
	mov rbx, qword ptr [rbp - 144]
	add rbx, rax
	mov r14, qword ptr [rbp - 128]
	add r14, 2
	mov r12, qword ptr [rbp - 104]
	add r12, 8
	mov rax, qword ptr [rbp - 120]
	add rax, 512
	mov rcx, qword ptr [rbp - 112]
	add rcx, 2
	add qword ptr [rbp - 96], 8
	cmp rsi, qword ptr [rbp - 256]
	mov r9, qword ptr [rbp - 288]
	mov r15, qword ptr [rbp - 200]
	jb .L23ff0
.L24656:
	mov rcx, qword ptr [rbp - 80]
	shl ecx, 6
	cmp r9d, 1
	jne .L246e7
	mov rax, qword ptr [rbp - 48]
	lea rax, [rax + 4*rcx]
	add rax, 40
	mov rcx, -12
	mov rdx, qword ptr [rbp - 72]
	.byte 0x66,0x90
.L24680:
	movss xmm0, dword ptr [rax + 4*rcx + 8]
	movss dword ptr [rdx + 4*rcx + 48], xmm0
	movss xmm0, dword ptr [rax + 4*rcx + 16]
	movss dword ptr [rdx + 4*rcx + 56], xmm0
	movss xmm0, dword ptr [rax + 4*rcx + 24]
	movss dword ptr [rdx + 4*rcx + 64], xmm0
	movss xmm0, dword ptr [rax + 4*rcx + 32]
	movss dword ptr [rdx + 4*rcx + 72], xmm0
	movss xmm0, dword ptr [rax + 4*rcx + 40]
	movss dword ptr [rdx + 4*rcx + 80], xmm0
	movss xmm0, dword ptr [rax + 4*rcx + 48]
	movss dword ptr [rdx + 4*rcx + 88], xmm0
	add rcx, 12
	cmp rcx, 948
	jb .L24680
	add rsp, 792
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L246e7:
	mov rax, qword ptr [rbp - 48]
	lea rsi, [rax + 4*rcx]
	mov edx, 3840
	mov rdi, qword ptr [rbp - 72]
	add rsp, 792
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp memcpy_import
	.byte 0x66,0x90
	.size L3_decode_scalefactors_and_huffman, . - L3_decode_scalefactors_and_huffman
.endif

// Parses RIFF, tags and Xing or VBRI headers before decoding an MP3 file.
.ifndef FROM_C_mp3dec_iterate_start_info
	.section .text.mp3dec_iterate_start_info,"ax",@progbits
	.globl mp3dec_iterate_start_info
	.type mp3dec_iterate_start_info,@function
mp3dec_iterate_start_info:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 6840
	mov qword ptr [rbp - 80], rdi
	mov qword ptr [rbp - 72], rsi
	test rdi, rdi
	je .L24d1c
	mov r13, rdx
	mov r15, rsi
	mov r14, rdi
	cmp rsi, 12
	jae .L24755
	mov r12, r15
.L24747:
	mov r15, r12
	cmp r12, 10
	jae .L2478a
	jmp .L24871
.L24755:
	lea rsi, [rip + aRiff]
	mov edx, 4
	mov rdi, r14
	call memcmp
	test eax, eax
	jne .L2478a
	lea rdi, [r14 + 8]
	lea rsi, [rip + aWave]
	mov edx, 4
	call memcmp
	test eax, eax
	je .L24a72
.L2478a:
	lea r12, [rip + aId3]
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L247a0:
	mov edx, 3
	mov rdi, r14
	mov rsi, r12
	call memcmp
	test eax, eax
	jne .L24814
	movzx eax, byte ptr [r14 + 6]
	and eax, 127
	shl eax, 21
	movzx ecx, byte ptr [r14 + 7]
	and ecx, 127
	shl ecx, 14
	or ecx, eax
	movzx eax, byte ptr [r14 + 8]
	and eax, 127
	shl eax, 7
	or eax, ecx
	movzx ecx, byte ptr [r14 + 9]
	and ecx, 127
	test byte ptr [r14 + 5], 16
	lea rdx, [rcx + rax]
	lea rax, [rcx + rax + 10]
	cmove rax, rdx
	add rax, 10
	cmp r15, rax
	cmovb rax, r15
	add r14, rax
	sub r15, rax
	cmp r15, 9
	ja .L247a0
	mov qword ptr [rbp - 80], r14
.L2480e:
	mov qword ptr [rbp - 72], r15
	jmp .L24871
.L24814:
	mov qword ptr [rbp - 80], r14
	mov qword ptr [rbp - 72], r15
	cmp r15, 128
	jb .L2484a
	lea rdi, [r14 + r15]
	add rdi, -128
	lea rsi, [rip + aTag]
	mov edx, 3
	call memcmp
	test eax, eax
	jne .L24850
	add r15, -128
	mov qword ptr [rbp - 72], r15
.L2484a:
	cmp r15, 32
	jb .L24871
.L24850:
	lea rdi, [r14 + r15]
	add rdi, -32
	lea rsi, [rip + aApetagex]
	mov edx, 8
	call memcmp
	test eax, eax
	je .L24a46
.L24871:
	xorps xmm0, xmm0
	movaps xmmword ptr [rbp - 112], xmm0
	movaps xmmword ptr [rbp - 128], xmm0
	movaps xmmword ptr [rbp - 144], xmm0
	lea rbx, [rbp - 6860]
	xor r12d, r12d
	mov edx, 6668
	mov rdi, rbx
	xor esi, esi
	call memset
	mov qword ptr [rbp - 96], 0
	lea rax, [rbp - 104]
	mov qword ptr [rsp], rax
	lea rdi, [rbp - 176]
	lea rsi, [rbp - 80]
	lea rdx, [rbp - 96]
	lea r8, [rbp - 144]
	mov rcx, rbx
	xor r9d, r9d
	call decode_next_mp3_block
	movsxd rdi, dword ptr [rbp - 176]
	test rdi, rdi
	je .L24d1f
	mov ecx, dword ptr [rbp - 160]
	mov eax, dword ptr [rbp - 156]
	mov dword ptr [rbp - 128], eax
	mov word ptr [rbp - 124], cx
	mov word ptr [rbp - 122], 16
	mov byte ptr [rbp - 120], 0
	mov edx, dword ptr [rbp - 152]
	mov dword ptr [rbp - 116], edx
	movsxd rbx, dword ptr [rbp - 168]
	movsxd rsi, dword ptr [rbp - 164]
	sub rbx, rsi
	mov rsi, qword ptr [rbp - 96]
	cmp edx, 3
	mov qword ptr [rbp - 88], r13
	mov qword ptr [rbp - 192], rsi
	mov qword ptr [rbp - 56], rdi
	jne .L24a38
	lea r15, [r14 + rsi]
	sub r15, rbx
	xor edx, edx
	cmp ecx, 1
	setne dl
	mov ecx, 17
	mov esi, 32
	cmove rsi, rcx
	cmp eax, 32000
	lea r12, [8*rdx + 9]
	cmovge r12, rsi
	cmp ebx, 40
	jb .L24980
	lea rdi, [r15 + 36]
	lea rsi, [rip + aVbri]
	mov edx, 4
	call memcmp
	test eax, eax
	je .L24b16
.L24980:
	lea rax, [r12 + 12]
	cmp rax, rbx
	ja .L249d5
	mov qword ptr [rbp - 64], rbx
	mov r13, r12
	or r13, 4
	lea rbx, [r15 + r13]
	lea rsi, [rip + aXing]
	mov edx, 4
	mov rdi, rbx
	call memcmp
	test eax, eax
	je .L24b24
	lea rsi, [rip + aInfo]
	mov edx, 4
	mov rdi, rbx
	call memcmp
	test eax, eax
	mov rbx, qword ptr [rbp - 64]
	je .L24b28
.L249d5:
	lea rax, [r12 + 14]
	cmp rax, rbx
	ja .L24a2a
	mov qword ptr [rbp - 64], rbx
	or r12, 6
	lea rbx, [r15 + r12]
	lea rsi, [rip + aXing]
	mov edx, 4
	mov rdi, rbx
	call memcmp
	test eax, eax
	je .L24b21
	lea rsi, [rip + aInfo]
	mov edx, 4
	mov rdi, rbx
	call memcmp
	mov r13, r12
	test eax, eax
	mov rbx, qword ptr [rbp - 64]
	je .L24b28
.L24a2a:
	xor eax, eax
	mov qword ptr [rbp - 48], rax
	xor r8d, r8d
	jmp .L24bcf
.L24a38:
	xor eax, eax
	mov qword ptr [rbp - 48], rax
	xor r8d, r8d
	jmp .L24bd3
.L24a46:
	lea rax, [r14 + r15]
	mov ecx, dword ptr [rax - 20]
	movzx eax, byte ptr [rax - 9]
	shr eax, 2
	and eax, -32
	add rax, rcx
	cmp rax, 32
	jb .L24871
	sub r15, rax
	jae .L2480e
	jmp .L24871
.L24a72:
	cmp r15, 12
	mov eax, 12
	cmovb rax, r15
	sub r15, rax
	cmp r15, 8
	jb .L24d1c
	mov qword ptr [rbp - 88], r13
	add r14, rax
	xor ebx, ebx
	lea r13, [rip + aData]
	.byte 0x0f,0x1f,0x40,0x00
.L24aa0:
	mov r12d, dword ptr [r14 + 4]
	lea rax, [r15 - 8]
	cmp rax, r12
	cmovb r12, rax
	mov edx, 4
	mov rdi, r14
	lea rsi, [rip + aFmt]
	call memcmp
	test eax, eax
	jne .L24ad6
	cmp r12, 2
	jb .L24ad6
	cmp word ptr [r14 + 8], 85
	sete bl
.L24ad6:
	mov edx, 4
	mov rdi, r14
	mov rsi, r13
	call memcmp
	test eax, eax
	je .L24d03
	mov eax, r12d
	and eax, 1
	add rax, r12
	add rax, 8
	cmp r15, rax
	cmovb rax, r15
	add r14, rax
	sub r15, rax
	xor r12d, r12d
	cmp r15, 8
	jae .L24aa0
	jmp .L24d1f
.L24b16:
	mov r8d, 1
	jmp .L24bc9
.L24b21:
	mov r13, r12
.L24b24:
	mov rbx, qword ptr [rbp - 64]
.L24b28:
	movzx ecx, byte ptr [r15 + r13 + 7]
	lea rax, [r13 + 8]
	mov edx, ecx
	mov r8d, 1
	and edx, 1
	je .L24b57
	add r13, 12
	cmp r13, rbx
	ja .L24b57
	mov r8d, dword ptr [r15 + rax]
	bswap r8d
	shl r8, 32
	or r8, 1
.L24b57:
	mov esi, ecx
	and esi, 2
	add esi, esi
	lea edx, [rsi + 4*rdx]
	mov esi, ecx
	shl esi, 29
	sar esi, 31
	and esi, 100
	shr ecx
	and ecx, 4
	add ecx, edx
	add ecx, esi
	lea rdx, [rax + rcx]
	add rdx, 24
	cmp rdx, rbx
	ja .L24bc9
	add rax, rcx
	xor edi, edi
	cmp byte ptr [r15 + rax], 0
	je .L24bc9
	movzx ecx, byte ptr [r15 + rax + 21]
	shl ecx, 4
	movzx edx, byte ptr [r15 + rax + 22]
	mov esi, edx
	shr esi, 4
	or esi, ecx
	and edx, 15
	shl edx, 8
	movzx eax, byte ptr [r15 + rax + 23]
	or eax, edx
	sub eax, 529
	cmovb eax, edi
	shl rax, 32
	add rax, rsi
	add rax, 529
	jmp .L24bcb
.L24bc9:
	xor eax, eax
.L24bcb:
	mov qword ptr [rbp - 48], rax
.L24bcf:
	mov rdi, qword ptr [rbp - 56]
.L24bd3:
	xor eax, eax
	mov qword ptr [rbp - 184], r8
	test r8b, 1
	cmovne rbx, rax
	mov qword ptr [rbp - 64], rbx
	cmove rax, rdi
	lea rbx, [rbp - 6860]
	lea r15, [rbp - 144]
	lea r13, [rbp - 104]
	.byte 0x66,0x90
.L24c00:
	mov r12, rax
	mov qword ptr [rsp], r13
	lea rdi, [rbp - 176]
	lea rsi, [rbp - 80]
	lea rdx, [rbp - 96]
	mov rcx, rbx
	mov r8, r15
	xor r9d, r9d
	call decode_next_mp3_block
	movsxd rcx, dword ptr [rbp - 176]
	lea rax, [r12 + rcx]
	test rcx, rcx
	jne .L24c00
	mov rdi, qword ptr [rbp - 184]
	shr rdi, 32
	imul rdi, qword ptr [rbp - 56]
	mov rax, rdi
	sub rax, r12
	jbe .L24c5b
	mov ecx, 4294967295
	cmp rax, rcx
	cmovb rcx, rax
	mov dword ptr [rbp - 100], ecx
.L24c5b:
	mov rsi, qword ptr [rbp - 192]
	sub rsi, qword ptr [rbp - 64]
	mov r8, qword ptr [rbp - 48]
	mov eax, r8d
	mov rcx, r12
	sub rcx, rax
	mov rdx, qword ptr [rbp - 88]
	jbe .L24c80
	mov dword ptr [rbp - 112], r8d
	mov r12, rcx
.L24c80:
	shr r8, 32
	add rax, r8
	sub rdi, rax
	cmovbe rdi, r12
	mov rax, rdi
	sub rax, r12
	cmovae rdi, r12
	neg rax
	cmp rax, r8
	cmova rdi, r12
	add r14, rsi
	mov qword ptr [rbp - 144], r14
	mov rax, qword ptr [rbp - 72]
	sub rax, rsi
	mov ecx, 4294967295
	cmp rdi, rcx
	cmovb rcx, rdi
	mov qword ptr [rbp - 136], rax
	mov dword ptr [rbp - 108], ecx
	movaps xmm0, xmmword ptr [rbp - 128]
	movups xmmword ptr [rdx + 16], xmm0
	mov rax, qword ptr [rbp - 144]
	mov qword ptr [rdx], rax
	mov rax, qword ptr [rbp - 136]
	mov qword ptr [rdx + 8], rax
	mov eax, dword ptr [rbp - 112]
	mov dword ptr [rdx + 32], eax
	mov eax, dword ptr [rbp - 108]
	mov dword ptr [rdx + 36], eax
	mov rax, qword ptr [rbp - 104]
	mov qword ptr [rdx + 40], rax
	test rdi, rdi
	setne r12b
	jmp .L24d1f
.L24d03:
	add r14, 8
	mov qword ptr [rbp - 80], r14
	mov qword ptr [rbp - 72], r12
	test bl, 1
	mov r13, qword ptr [rbp - 88]
	jne .L24747
.L24d1c:
	xor r12d, r12d
.L24d1f:
	mov eax, r12d
	add rsp, 6840
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size mp3dec_iterate_start_info, . - mp3dec_iterate_start_info
.endif

// Finds the next frame in the buffer, decodes it and reports samples.
.ifndef FROM_C_decode_next_mp3_block
	.section .text.decode_next_mp3_block,"ax",@progbits
	.globl decode_next_mp3_block
	.type decode_next_mp3_block,@function
decode_next_mp3_block:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	mov qword ptr [rbp - 64], r9
	mov qword ptr [rbp - 56], r8
	mov qword ptr [rbp - 80], rcx
	mov r12, rsi
	mov rbx, rdi
	mov qword ptr [rbp - 48], rdx
	mov rsi, qword ptr [rdx]
	mov r15, qword ptr [r12 + 8]
	cmp rsi, r15
	jae .L24ef0
	lea rax, [rbx + 8]
	mov qword ptr [rbp - 72], rax
	xor r14d, r14d
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L24d90:
	sub r15, rsi
	cmp r15, 65536
	mov r13d, 65536
	cmovb r13, r15
	xorps xmm0, xmm0
	movups xmmword ptr [rbx + 16], xmm0
	movups xmmword ptr [rbx], xmm0
	add rsi, qword ptr [r12]
	mov rdi, qword ptr [rbp - 80]
	mov edx, r13d
	mov rcx, qword ptr [rbp - 64]
	mov r8, qword ptr [rbp - 72]
	call mp3dec_decode_frame
	mov ecx, dword ptr [rbx + 20]
	test ecx, ecx
	je .L24e30
	mov edi, dword ptr [rbx + 8]
	test edi, edi
	jle .L24e30
	mov r9, qword ptr [rbp - 48]
	mov r8, qword ptr [r9]
	movsxd rdx, dword ptr [rbx + 12]
	lea rsi, [r8 + rdi]
	mov qword ptr [r9], rsi
	mov r9, qword ptr [rbp - 56]
	mov r9d, dword ptr [r9 + 16]
	test r9d, r9d
	je .L24f25
	cmp ecx, r9d
	jne .L24e0e
	mov r9d, dword ptr [rbx + 24]
	mov r10, qword ptr [rbp - 56]
	cmp r9d, dword ptr [r10 + 28]
	je .L24f25
.L24e0e:
	cmp qword ptr [rbp + 16], 0
	je .L24e73
	mov rax, qword ptr [r12]
	cmp byte ptr [rax + r8], 0
	je .L24e89
.L24e20:
	mov rax, qword ptr [rbp + 16]
	add dword ptr [rax], edi
	jmp .L24e73
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L24e30:
	add r13, -4096
	cmp r15, 65537
	cmovb r13, r15
	mov rax, qword ptr [rbp - 48]
	mov rsi, qword ptr [rax]
	cmp qword ptr [rbp + 16], 0
	je .L24e66
	test r13, r13
	je .L24e66
	mov rax, qword ptr [r12]
	cmp byte ptr [rax + rsi], 0
	je .L24ebd
.L24e5f:
	mov rax, qword ptr [rbp + 16]
	add dword ptr [rax], r13d
.L24e66:
	add rsi, r13
	mov rax, qword ptr [rbp - 48]
	mov qword ptr [rax], rsi
	inc r14d
.L24e73:
	mov r15, qword ptr [r12 + 8]
	cmp rsi, r15
	jae .L24ef0
	cmp r14d, 1
	jle .L24d90
	jmp .L24ef0
.L24e89:
	add rax, r8
	inc rax
	lea rcx, [rdi - 1]
	xor edx, edx
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L24ea0:
	cmp rcx, rdx
	je .L24e73
	lea r8, [rdx + 1]
	cmp byte ptr [rax + rdx], 0
	mov rdx, r8
	je .L24ea0
	cmp r8, rdi
	jb .L24e20
	jmp .L24e73
.L24ebd:
	add rax, rsi
	inc rax
	lea rcx, [r13 - 1]
	xor edx, edx
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L24ed0:
	cmp rcx, rdx
	je .L24e66
	lea rdi, [rdx + 1]
	cmp byte ptr [rax + rdx], 0
	mov rdx, rdi
	je .L24ed0
	cmp rdi, r13
	jb .L24e5f
	jmp .L24e66
.L24ef0:
	mov rax, r15
	sub rax, rsi
	jbe .L24f16
	cmp qword ptr [rbp + 16], 0
	je .L24f0f
	mov rcx, qword ptr [r12]
	cmp byte ptr [rcx + rsi], 0
	je .L24f67
.L24f09:
	mov rcx, qword ptr [rbp + 16]
	add dword ptr [rcx], eax
.L24f0f:
	mov rax, qword ptr [rbp - 48]
	mov qword ptr [rax], r15
.L24f16:
	xorps xmm0, xmm0
	movups xmmword ptr [rbx + 16], xmm0
	movups xmmword ptr [rbx], xmm0
	jmp .L24fc0
.L24f25:
	cmp qword ptr [rbp + 16], 0
	je .L24f45
	test edx, edx
	je .L24f45
	mov rsi, qword ptr [r12]
	cmp byte ptr [rsi + r8], 0
	je .L24fd2
.L24f3f:
	mov rsi, qword ptr [rbp + 16]
	add dword ptr [rsi], edx
.L24f45:
	mov edx, dword ptr [rbx + 24]
	cmp edx, 1
	je .L24fa0
	cmp edx, 3
	jne .L24fa7
	cmp ecx, 32000
	mov edx, 576
	mov ecx, 1152
	cmovl ecx, edx
	jmp .L24fac
.L24f67:
	add rcx, rsi
	inc rcx
	not rsi
	add rsi, r15
	xor edx, edx
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L24f80:
	cmp rsi, rdx
	je .L24f0f
	lea rdi, [rdx + 1]
	cmp byte ptr [rcx + rdx], 0
	mov rdx, rdi
	je .L24f80
	cmp rdi, rax
	jb .L24f09
	jmp .L24f0f
.L24fa0:
	mov ecx, 384
	jmp .L24fac
.L24fa7:
	mov ecx, 1152
.L24fac:
	mov dword ptr [rbx], ecx
	cmp qword ptr [rbp - 64], 0
	setne cl
	test eax, eax
	sete al
	and al, cl
	mov byte ptr [rbx + 4], al
.L24fc0:
	mov rax, rbx
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L24fd2:
	add rsi, r8
	inc rsi
	lea rdi, [rdx - 1]
	xor r8d, r8d
	nop
.L24fe0:
	cmp rdi, r8
	je .L24f45
	lea r9, [r8 + 1]
	cmp byte ptr [rsi + r8], 0
	mov r8, r9
	je .L24fe0
	cmp r9, rdx
	jb .L24f3f
	jmp .L24f45
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size decode_next_mp3_block, . - decode_next_mp3_block
.endif

// Copies decoded samples to the caller, decoding more frames as needed.
.ifndef FROM_C_read_decoded_mp3_samples
	.section .text.read_decoded_mp3_samples,"ax",@progbits
	.globl read_decoded_mp3_samples
	.type read_decoded_mp3_samples,@function
read_decoded_mp3_samples:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 72
	mov rax, qword ptr [rdi]
	mov qword ptr [rbp - 64], rax
	mov rax, qword ptr [rdi + 8]
	mov qword ptr [rbp - 56], rax
	mov eax, dword ptr [rsi + 6684]
	xor r14d, r14d
	cmp eax, dword ptr [rdi + 36]
	jae .L25262
	mov r15, rdx
	mov rbx, rsi
	mov r12, rdi
	lea rax, [rsi + 6672]
	mov qword ptr [rbp - 48], rax
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L25060:
	mov qword ptr [rsp], 0
	lea rdi, [rbp - 96]
	lea rsi, [rbp - 64]
	mov rdx, qword ptr [rbp - 48]
	mov rcx, rbx
	mov r8, r12
	mov r9, r15
	call decode_next_mp3_block
	mov r14d, dword ptr [rbp - 96]
	test r14, r14
	je .L25219
	movzx r13d, word ptr [r12 + 20]
	cmp byte ptr [rbp - 92], 0
	je .L25100
	mov edx, r14d
	imul edx, r13d
	add rdx, rdx
	mov rdi, r15
	xor esi, esi
	call memset
	add dword ptr [rbx + 6688], r14d
.L250b6:
	mov ecx, dword ptr [r12 + 32]
	mov edx, dword ptr [rbx + 6680]
	mov esi, ecx
	sub esi, edx
	cmp esi, r14d
	mov eax, r14d
	cmovb eax, esi
	lea edi, [rax + rdx]
	mov dword ptr [rbx + 6680], edi
	cmp r14d, esi
	ja .L2521e
	mov eax, dword ptr [rbx + 6684]
	cmp eax, dword ptr [r12 + 36]
	jb .L25060
	jmp .L25219
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L25100:
	cmp dword ptr [rbp - 80], r13d
	jbe .L25117
	cmp r14d, 1
	jne .L25190
	xor eax, eax
	jmp .L251ec
.L25117:
	jae .L250b6
	mov rax, r14
	test r14b, 1
	je .L2513a
	lea rax, [r14 - 1]
	movzx ecx, word ptr [r15 + 2*r14 - 2]
	lea edx, [rax + rax]
	mov word ptr [r15 + 2*rdx + 2], cx
	mov word ptr [r15 + 2*rdx], cx
.L2513a:
	cmp r14d, 1
	je .L250b6
	lea rcx, [rax - 2]
	lea edx, [2*rax - 4]
	nop
.L25150:
	lea esi, [rcx + 1]
	movzx esi, word ptr [r15 + 2*rsi]
	lea edi, [rdx + 2]
	lea r8d, [rdx + 3]
	mov word ptr [r15 + 2*r8], si
	mov word ptr [r15 + 2*rdi], si
	mov esi, ecx
	movzx esi, word ptr [r15 + 2*rsi]
	lea edi, [rdx + 1]
	mov word ptr [r15 + 2*rdi], si
	mov edi, edx
	mov word ptr [r15 + 2*rdi], si
	add rcx, -2
	add edx, -4
	add eax, -2
	jne .L25150
	jmp .L250b6
.L25190:
	mov ecx, r14d
	and ecx, -2
	mov edx, 3
	xor eax, eax
	nop dword ptr [rax]
.L251a0:
	lea esi, [rdx - 3]
	movsx esi, word ptr [r15 + 2*rsi]
	lea edi, [rdx - 2]
	movsx edi, word ptr [r15 + 2*rdi]
	add edi, esi
	mov esi, edi
	shr esi, 31
	add esi, edi
	shr esi
	mov word ptr [r15 + 2*rax], si
	lea esi, [rdx - 1]
	movsx esi, word ptr [r15 + 2*rsi]
	mov edi, edx
	movsx edi, word ptr [r15 + 2*rdi]
	add edi, esi
	mov esi, edi
	shr esi, 31
	add esi, edi
	shr esi
	mov word ptr [r15 + 2*rax + 2], si
	add rax, 2
	add edx, 4
	cmp rcx, rax
	jne .L251a0
.L251ec:
	test r14b, 1
	je .L250b6
	lea ecx, [rax + rax]
	movsx edx, word ptr [r15 + 2*rcx]
	movsx ecx, word ptr [r15 + 2*rcx + 2]
	add ecx, edx
	mov edx, ecx
	shr edx, 31
	add edx, ecx
	shr edx
	mov word ptr [r15 + 2*rax], dx
	jmp .L250b6
.L25219:
	xor r14d, r14d
	jmp .L25262
.L2521e:
	mov edi, dword ptr [r12 + 36]
	mov esi, dword ptr [rbx + 6684]
	sub edi, esi
	sub r14d, eax
	cmp r14d, edi
	cmovae r14d, edi
	cmp ecx, edx
	je .L25259
	imul eax, r13d
	lea rsi, [r15 + 2*rax]
	imul r13d, r14d
	add r13, r13
	mov rdi, r15
	mov rdx, r13
	call memmove
	mov esi, dword ptr [rbx + 6684]
.L25259:
	add esi, r14d
	mov dword ptr [rbx + 6684], esi
.L25262:
	mov eax, r14d
	add rsp, 72
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	.size read_decoded_mp3_samples, . - read_decoded_mp3_samples
.endif

// minimp3: 36-point inverse transform of the layer 3 bands.
.ifndef FROM_C_L3_imdct36
	.section .text.L3_imdct36,"ax",@progbits
	.globl L3_imdct36
	.type L3_imdct36,@function
L3_imdct36:
	test ecx, ecx
	jle .L257cf
	push rbp
	mov rbp, rsp
	xor eax, eax
	.byte 0x66,0x90
.L25290:
	movss xmm10, dword ptr [rdi + 2*rax + 4]
	movaps xmmword ptr [rbp - 80], xmm10
	movss xmm0, dword ptr [rdi + 2*rax + 8]
	movaps xmmword ptr [rbp - 96], xmm0
	addss xmm10, xmm0
	movss xmm14, dword ptr [rdi + 2*rax + 16]
	movss xmm0, dword ptr [rdi + 2*rax + 12]
	movaps xmm1, xmm14
	subss xmm1, xmm0
	movaps xmmword ptr [rbp - 128], xmm1
	addss xmm14, xmm0
	movsd xmm1, qword ptr [rdi + 2*rax + 20]
	movaps xmm3, xmm1
	movsd xmm2, qword ptr [rdi + 2*rax + 36]
	movaps xmmword ptr [rbp - 64], xmm2
	movaps xmm15, xmm2
	shufps xmm15, xmm2, 85
	addss xmm15, xmm2
	movss xmm11, dword ptr [rdi + 2*rax + 52]
	movss xmm9, dword ptr [rdi + 2*rax + 56]
	movaps xmm2, xmm11
	addss xmm11, xmm9
	movaps xmm5, xmm10
	addss xmm5, xmm15
	movaps xmm7, xmm10
	subss xmm10, xmm15
	subss xmm15, xmm11
	movlhps xmm7, xmm1
	shufps xmm7, xmm1, 226
	subss xmm10, xmm11
	movaps xmm0, xmm11
	shufps xmm0, xmm1, 212
	shufps xmm0, xmm1, 82
	shufps xmm1, xmm1, 85
	subss xmm3, xmm1
	movaps xmmword ptr [rbp - 16], xmm3
	movsd xmm3, qword ptr [rdi + 2*rax + 44]
	movaps xmmword ptr [rbp - 48], xmm3
	movaps xmm12, xmm3
	shufps xmm12, xmm3, 85
	movaps xmm1, xmm12
	addss xmm1, xmm3
	subss xmm2, xmm9
	movaps xmmword ptr [rbp - 32], xmm2
	movaps xmm2, xmm1
	movaps xmm6, xmmword ptr [rip + block_16c1e0]
	xorps xmm2, xmm6
	movaps xmm3, xmm6
	movss xmm6, dword ptr [rip + int_16c700]
	mulss xmm2, xmm6
	movaps xmm4, xmm6
	movss xmm8, dword ptr [rdi + 2*rax]
	subss xmm2, xmm8
	subss xmm1, xmm8
	movsd xmm9, qword ptr [rdi + 2*rax + 28]
	movaps xmm8, xmm9
	shufps xmm8, xmm9, 85
	subps xmm8, xmm9
	movss xmm11, dword ptr [rdi + 2*rax + 64]
	movss xmm13, dword ptr [rdi + 2*rax + 60]
	movaps xmm6, xmm11
	subss xmm6, xmm13
	shufps xmm11, xmm9, 212
	shufps xmm11, xmm9, 82
	movlhps xmm13, xmm9
	shufps xmm13, xmm9, 226
	addps xmm13, xmm11
	movaps xmm11, xmm13
	shufps xmm11, xmm13, 85
	movaps xmm9, xmm14
	subss xmm14, xmm11
	subss xmm11, xmm13
	subss xmm14, xmm13
	xorps xmm13, xmm3
	shufps xmm9, xmm9, 0
	subps xmm13, xmm9
	movaps xmm9, xmm14
	mulss xmm9, xmm4
	addss xmm14, xmm1
	movaps xmm3, xmm1
	subss xmm3, xmm9
	movaps xmm9, xmmword ptr [rip + mp3_block_16b410]
	mulps xmm13, xmm9
	movaps xmm1, xmm13
	shufps xmm1, xmm13, 85
	movaps xmm9, xmm2
	subss xmm9, xmm13
	addss xmm13, xmm2
	movaps xmm4, xmm13
	subss xmm2, xmm1
	addss xmm9, xmm1
	movss xmm13, dword ptr [rip + mp3_int_16c774]
	mulss xmm11, xmm13
	addss xmm2, xmm11
	subss xmm4, xmm11
	movaps xmmword ptr [rbp - 112], xmm4
	addps xmm0, xmm7
	movss xmm7, dword ptr [rip + mp3_int_16c59c]
	mulss xmm5, xmm7
	mulss xmm15, dword ptr [rip + mp3_int_16c778]
	mulps xmm0, xmmword ptr [rip + mp3_block_16b180]
	movaps xmm7, xmm15
	subss xmm7, xmm0
	subss xmm7, xmm5
	subss xmm5, xmm0
	movaps xmm11, xmm0
	addss xmm0, xmm15
	shufps xmm11, xmm11, 85
	subss xmm5, xmm11
	subss xmm0, xmm11
	movss xmm11, dword ptr [rip + mp3_int_16c56c]
	mulss xmm10, xmm11
	movaps xmm15, xmm4
	subss xmm15, xmm7
	movaps xmm11, xmm3
	addss xmm11, xmm10
	unpcklps xmm15, xmm11
	movaps xmm11, xmm9
	subss xmm11, xmm0
	movaps xmm13, xmm2
	addss xmm13, xmm5
	unpcklps xmm11, xmm13
	movlhps xmm15, xmm11
	subss xmm2, xmm5
	unpcklps xmm14, xmm2
	addss xmm0, xmm9
	subss xmm3, xmm10
	unpcklps xmm0, xmm3
	movss xmm5, dword ptr [rdi + 2*rax + 68]
	movlhps xmm14, xmm0
	movaps xmm0, xmmword ptr [rbp - 16]
	movaps xmm1, xmm0
	movss xmm10, dword ptr [rip + int_16c700]
	mulss xmm1, xmm10
	addss xmm1, xmm5
	subss xmm5, xmm0
	movaps xmm0, xmmword ptr [rbp - 80]
	movaps xmm3, xmmword ptr [rbp - 64]
	movlhps xmm0, xmm3
	shufps xmm0, xmm3, 226
	movaps xmm2, xmmword ptr [rbp - 96]
	shufps xmm2, xmm3, 212
	shufps xmm2, xmm3, 82
	subps xmm0, xmm2
	movaps xmm2, xmm0
	shufps xmm2, xmm0, 85
	movaps xmm9, xmm0
	subss xmm9, xmm2
	movaps xmm3, xmmword ptr [rbp - 32]
	subss xmm2, xmm3
	shufps xmm3, xmm3, 0
	addps xmm3, xmm0
	mulps xmm3, xmmword ptr [rip + mp3_block_16b410]
	mulss xmm9, dword ptr [rip + mp3_int_16c774]
	addss xmm2, xmm0
	movaps xmm4, xmm2
	mulss xmm4, xmm10
	addss xmm2, xmm5
	movaps xmm0, xmm5
	subss xmm0, xmm4
	movaps xmm10, xmm3
	shufps xmm10, xmm3, 85
	movaps xmm5, xmm1
	subss xmm5, xmm3
	addss xmm3, xmm1
	movaps xmm4, xmm1
	subss xmm4, xmm10
	addss xmm4, xmm9
	addss xmm5, xmm10
	subss xmm3, xmm9
	movaps xmm9, xmm6
	addss xmm9, xmm8
	unpcklps xmm12, xmm8
	movaps xmm10, xmm6
	subss xmm6, xmm8
	mulss xmm9, dword ptr [rip + mp3_int_16c59c]
	movaps xmm1, xmmword ptr [rbp - 128]
	addss xmm10, xmm1
	subss xmm6, xmm1
	movaps xmm8, xmmword ptr [rbp - 48]
	movlhps xmm1, xmm8
	shufps xmm1, xmm8, 226
	subps xmm12, xmm1
	mulps xmm12, xmmword ptr [rip + mp3_block_16b930]
	movaps xmm8, xmm12
	shufps xmm8, xmm12, 85
	movaps xmm1, xmm8
	subss xmm1, xmm12
	subss xmm1, xmm9
	subss xmm9, xmm12
	addss xmm8, xmm12
	mulss xmm10, dword ptr [rip + mp3_int_16c91c]
	mulss xmm6, dword ptr [rip + mp3_int_16c56c]
	subss xmm9, xmm10
	subss xmm8, xmm10
	movaps xmm10, xmm4
	addss xmm10, xmm9
	subss xmm4, xmm9
	movaps xmm9, xmm5
	subss xmm9, xmm8
	addss xmm8, xmm5
	movaps xmm11, xmm0
	addss xmm11, xmm6
	subss xmm0, xmm6
	movaps xmm5, xmm3
	subss xmm5, xmm1
	movaps xmm6, xmmword ptr [rip + block_16c1e0]
	xorps xmm11, xmm6
	unpcklps xmm5, xmm11
	xorps xmm10, xmm6
	unpcklps xmm9, xmm10
	movlhps xmm5, xmm9
	xorps xmm4, xmm6
	unpcklps xmm2, xmm4
	xorps xmm0, xmm6
	unpcklps xmm8, xmm0
	movlhps xmm2, xmm8
	movups xmm0, xmmword ptr [rsi + rax]
	movaps xmm4, xmm15
	movaps xmm8, xmmword ptr [rip + mp3_block_16bd30]
	mulps xmm4, xmm8
	movaps xmm6, xmm5
	movaps xmm9, xmmword ptr [rip + mp3_block_16b1f0]
	mulps xmm6, xmm9
	addps xmm6, xmm4
	movups xmm4, xmmword ptr [rdx]
	mulps xmm15, xmm9
	mulps xmm5, xmm8
	subps xmm15, xmm5
	movups xmm5, xmmword ptr [rdx + 36]
	movups xmmword ptr [rsi + rax], xmm15
	movaps xmm8, xmm0
	mulps xmm8, xmm4
	mulps xmm4, xmm6
	mulps xmm6, xmm5
	subps xmm8, xmm6
	movups xmmword ptr [rdi + 2*rax], xmm8
	mulps xmm0, xmm5
	addps xmm0, xmm4
	shufps xmm0, xmm0, 27
	movups xmmword ptr [rdi + 2*rax + 56], xmm0
	movups xmm0, xmmword ptr [rsi + rax + 16]
	movaps xmm4, xmm14
	movaps xmm6, xmmword ptr [rip + mp3_block_16b7b0]
	mulps xmm4, xmm6
	movaps xmm5, xmm2
	movaps xmm8, xmmword ptr [rip + mp3_block_16b9c0]
	mulps xmm5, xmm8
	addps xmm5, xmm4
	movups xmm4, xmmword ptr [rdx + 16]
	mulps xmm14, xmm8
	mulps xmm2, xmm6
	subps xmm14, xmm2
	movups xmm2, xmmword ptr [rdx + 52]
	movups xmmword ptr [rsi + rax + 16], xmm14
	movaps xmm6, xmm0
	mulps xmm6, xmm4
	mulps xmm4, xmm5
	mulps xmm5, xmm2
	subps xmm6, xmm5
	movups xmmword ptr [rdi + 2*rax + 16], xmm6
	mulps xmm0, xmm2
	addps xmm0, xmm4
	shufps xmm0, xmm0, 27
	movups xmmword ptr [rdi + 2*rax + 40], xmm0
	addss xmm1, xmm3
	addss xmm7, dword ptr [rbp - 112]
	movaps xmm0, xmm1
	movss xmm3, dword ptr [rip + mp3_int_16c63c]
	mulss xmm0, xmm3
	movaps xmm2, xmm7
	mulss xmm2, dword ptr [rip + mp3_int_16c77c]
	addss xmm2, xmm0
	mulss xmm1, dword ptr [rip + mp3_int_16c980]
	mulss xmm7, xmm3
	addss xmm7, xmm1
	movss xmm0, dword ptr [rsi + rax + 32]
	movss dword ptr [rsi + rax + 32], xmm7
	movss xmm1, dword ptr [rdx + 68]
	mulss xmm1, xmm2
	movss xmm3, dword ptr [rdx + 32]
	mulss xmm3, xmm0
	subss xmm3, xmm1
	movss dword ptr [rdi + 2*rax + 32], xmm3
	mulss xmm2, dword ptr [rdx + 32]
	mulss xmm0, dword ptr [rdx + 68]
	addss xmm0, xmm2
	movss dword ptr [rdi + 2*rax + 36], xmm0
	add rax, 36
	dec ecx
	jne .L25290
	pop rbp
.L257cf:
	ret
	.size L3_imdct36, . - L3_imdct36
.endif

// Unsure: minimp3 synthesis of one sample with clipping to 16 bits.
.ifndef FROM_C_mp3d_synth_scale_sample
	.section .text.mp3d_synth_scale_sample,"ax",@progbits
	.globl mp3d_synth_scale_sample
	.type mp3d_synth_scale_sample,@function
mp3d_synth_scale_sample:
	push rbp
	mov rbp, rsp
	movss xmm0, dword ptr [rdx + 3584]
	subss xmm0, dword ptr [rdx]
	mulss xmm0, dword ptr [rip + mp3_int_16c8cc]
	movss xmm1, dword ptr [rdx + 256]
	addss xmm1, dword ptr [rdx + 3328]
	mulss xmm1, dword ptr [rip + mp3_int_16c8d0]
	addss xmm1, xmm0
	movss xmm0, dword ptr [rdx + 3072]
	subss xmm0, dword ptr [rdx + 512]
	movss xmm2, dword ptr [rdx + 768]
	mulss xmm0, dword ptr [rip + mp3_int_16ca1c]
	addss xmm0, xmm1
	addss xmm2, dword ptr [rdx + 2816]
	mulss xmm2, dword ptr [rip + mp3_int_16c618]
	addss xmm2, xmm0
	movss xmm0, dword ptr [rdx + 2560]
	subss xmm0, dword ptr [rdx + 1024]
	mulss xmm0, dword ptr [rip + mp3_int_16c6b8]
	addss xmm0, xmm2
	movss xmm1, dword ptr [rdx + 1280]
	addss xmm1, dword ptr [rdx + 2304]
	mulss xmm1, dword ptr [rip + mp3_int_16c9e4]
	addss xmm1, xmm0
	movss xmm2, dword ptr [rdx + 2048]
	subss xmm2, dword ptr [rdx + 1536]
	mulss xmm2, dword ptr [rip + mp3_int_16c5d4]
	addss xmm2, xmm1
	movss xmm0, dword ptr [rdx + 1792]
	mulss xmm0, dword ptr [rip + mp3_int_16c5d8]
	addss xmm0, xmm2
	mov ax, 32767
	ucomiss xmm0, dword ptr [rip + mp3_int_16c5a0]
	mov cx, 32767
	jae .L258dd
	mov cx, 32768
	movss xmm1, dword ptr [rip + mp3_int_16c6bc]
	ucomiss xmm1, xmm0
	jae .L258dd
	addss xmm0, dword ptr [rip + int_16c700]
	cvttss2si r8d, xmm0
	movsx ecx, r8w
	sar ecx, 15
	add ecx, r8d
.L258dd:
	mov word ptr [rdi], cx
	movss xmm0, dword ptr [rdx + 3592]
	mulss xmm0, dword ptr [rip + mp3_int_16c848]
	movss xmm1, dword ptr [rdx + 3080]
	mulss xmm1, dword ptr [rip + mp3_int_16c780]
	addss xmm1, xmm0
	movss xmm0, dword ptr [rdx + 2568]
	mulss xmm0, dword ptr [rip + mp3_int_16c9e8]
	addss xmm0, xmm1
	movss xmm1, dword ptr [rdx + 2056]
	mulss xmm1, dword ptr [rip + mp3_int_16ca20]
	addss xmm1, xmm0
	movss xmm0, dword ptr [rdx + 1544]
	mulss xmm0, dword ptr [rip + mp3_int_16c5fc]
	addss xmm0, xmm1
	movss xmm1, dword ptr [rdx + 1032]
	mulss xmm1, dword ptr [rip + mp3_int_16ca24]
	addss xmm1, xmm0
	movss xmm2, dword ptr [rdx + 520]
	mulss xmm2, dword ptr [rip + mp3_int_16ca28]
	movss xmm0, dword ptr [rdx + 8]
	addss xmm2, xmm1
	mulss xmm0, dword ptr [rip + int_16c660]
	addss xmm0, xmm2
	ucomiss xmm0, dword ptr [rip + mp3_int_16c5a0]
	jae .L259a7
	mov ax, 32768
	movss xmm1, dword ptr [rip + mp3_int_16c6bc]
	ucomiss xmm1, xmm0
	jae .L259a7
	addss xmm0, dword ptr [rip + int_16c700]
	cvttss2si ecx, xmm0
	movsx eax, cx
	sar eax, 15
	add eax, ecx
.L259a7:
	shl esi, 4
	movsxd rcx, esi
	mov word ptr [rdi + 2*rcx], ax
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
	.size mp3d_synth_scale_sample, . - mp3d_synth_scale_sample
.endif

// Decodes MP3 data into blocks and submits them to a voice.
.ifndef FROM_C_stream_mp3_to_voice
	.section .text.stream_mp3_to_voice,"ax",@progbits
	.globl stream_mp3_to_voice
	.type stream_mp3_to_voice,@function
stream_mp3_to_voice:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 104
	mov r13, rdi
	mov rax, qword ptr [rdi + 8]
	mov r15, qword ptr [rdi + 16]
	mov qword ptr [rbp - 56], rax
	movzx eax, word ptr [rax + 124]
	mov dword ptr [rbp - 44], eax
	lea r12, [rbp - 120]
.L89892:
	mov edi, dword ptr [r13 + 4]
	mov rsi, r12
	call pop_finished_mixer_buffer
	test al, al
	jne .L89892
	mov eax, dword ptr [rbp - 44]
	shl eax, 8
	lea rax, [rax + 8*rax]
	mov qword ptr [rbp - 72], rax
	mov rax, qword ptr [rbp - 56]
	lea r12, [rax + 152]
	xor ebx, ebx
	mov qword ptr [rbp - 64], r13
.L898c1:
	cmp byte ptr [r15 + 6712], 0
	jne .L89ab7
	mov edi, dword ptr [r13 + 4]
	lea rsi, [rbp - 144]
	call get_mixer_channel_state
	test al, al
	je .L89ab7
	mov eax, dword ptr [rbp - 144]
	cmp eax, dword ptr [r15 + 6696]
	jae .L89ab7
	mov r14d, dword ptr [r15 + 6700]
	mov eax, dword ptr [r15 + 6708]
	imul r14, qword ptr [rbp - 72]
	add r14, r14
	add r14, qword ptr [r15 + 6720]
	cmp eax, 2
	setb al
	jae .L89a37
	mov cl, byte ptr [r15 + 6712]
	mov r13d, ebx
.L8992d:
	test cl, cl
	jne .L89a4b
	mov eax, dword ptr [r15 + 6704]
	imul eax, dword ptr [rbp - 44]
	lea rdx, [r14 + 2*rax]
	mov rdi, r12
	mov rsi, r15
	call read_decoded_mp3_samples
	test eax, eax
	je .L899a8
.L89953:
	test eax, eax
	sete byte ptr [r15 + 6712]
	sete cl
	movdqa xmm0, xmmword ptr [rip + block_16b7d0]
	pinsrd xmm0, eax, 0
	movq xmm1, qword ptr [r15 + 6704]
	paddd xmm0, xmm1
	movq qword ptr [r15 + 6704], xmm0
	lea ebx, [r13 + 1]
	pextrd eax, xmm0, 1
	cmp eax, 2
	setb al
	jae .L89a37
	cmp r13d, 5
	mov r13d, ebx
	jb .L8992d
	jmp .L89a37
.L899a8:
	mov eax, dword ptr [r15 + 6688]
	test rax, rax
	je .L899eb
	mov rcx, qword ptr [rbp - 56]
	cmp byte ptr [rcx + 200], 0
	jne .L899eb
	mov rsi, qword ptr [rbp - 56]
	mov byte ptr [rsi + 200], 1
	imul rax, rax, 1000
	mov ecx, dword ptr [rsi + 120]
	xor edx, edx
	div rcx
	lea rdi, [rip + aSoundSBrokenMp_0]
	mov edx, eax
	xor eax, eax
	call write_log_line_cc1cc
.L899eb:
	xor eax, eax
	mov rcx, qword ptr [rbp - 64]
	cmp byte ptr [rcx + 49], 0
	je .L89953
	cmp dword ptr [r15 + 6684], 0
	je .L89953
	mov edx, 6696
	mov rdi, r15
	xor esi, esi
	call memset
	mov eax, dword ptr [r15 + 6704]
	imul eax, dword ptr [rbp - 44]
	lea rdx, [r14 + 2*rax]
	mov rdi, r12
	mov rsi, r15
	call read_decoded_mp3_samples
	jmp .L89953
.L89a37:
	test al, al
	mov r13, qword ptr [rbp - 64]
	je .L89a52
	cmp byte ptr [r15 + 6712], 0
	jne .L89a52
	jmp .L89ab7
.L89a4b:
	mov ebx, r13d
	mov r13, qword ptr [rbp - 64]
.L89a52:
	lea rax, [rbp - 112]
	pxor xmm0, xmm0
	movdqu xmmword ptr [rax + 16], xmm0
	movdqu xmmword ptr [rax], xmm0
	mov qword ptr [rax + 32], 0
	mov qword ptr [rbp - 120], r14
	mov eax, dword ptr [r15 + 6704]
	mov dword ptr [rbp - 108], eax
	test eax, eax
	je .L89aa3
	mov edi, dword ptr [r13 + 4]
	lea rsi, [rbp - 120]
	call queue_mixer_buffer
	mov eax, dword ptr [r15 + 6700]
	inc eax
	xor edx, edx
	div dword ptr [r15 + 6696]
	mov dword ptr [r15 + 6700], edx
.L89aa3:
	mov qword ptr [r15 + 6704], 0
	cmp ebx, 6
	jb .L898c1
.L89ab7:
	add rsp, 104
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size stream_mp3_to_voice, . - stream_mp3_to_voice
.endif
