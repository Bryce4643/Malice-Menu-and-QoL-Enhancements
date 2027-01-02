// The exact code of loader/mp3.c, function by function. Assembled, it is byte for byte what the original has.
	.include "loader/names.inc"
	.intel_syntax noprefix

// Decodes one MPEG audio frame.
.ifndef FROM_C_drmp3dec_decode_frame
	.section .text.drmp3dec_decode_frame,"ax",@progbits
	.globl drmp3dec_decode_frame
	.type drmp3dec_decode_frame,@function
drmp3dec_decode_frame:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	and rsp, -32
	sub rsp, 1312
	vpxor xmm0, xmm0, xmm0
	mov r14d, edx
	mov qword ptr [rsp + 144], rcx
	mov qword ptr [rsp + 152], r8
	vmovdqu ymmword ptr [rdi + 22894], ymm0
	vmovdqu ymmword ptr [rdi + 22880], ymm0
	vmovdqu ymmword ptr [rdi + 22848], ymm0
	mov dword ptr [r8 + 12], 0
	cmp edx, 5
	jl .L101230
	cmp byte ptr [rdi + 6152], -1
	mov rbx, rsi
	mov qword ptr [rsp + 24], rdi
	jne .L100c02
	cmp byte ptr [rbx], -1
	je .L101261
.L100c02:
	mov edx, 22928
	xor esi, esi
	vzeroupper
	call qword ptr [rip + memset_ptr]
	lea r13d, [r14 - 4]
	mov eax, r14d
	mov r9d, 8
	xor ecx, ecx
	mov qword ptr [rsp + 120], rbx
	mov qword ptr [rsp + 40], r14
	mov qword ptr [rsp + 64], rax
	mov qword ptr [rsp + 48], r13
	jmp .L100c62
.L100c37:
	mov dword ptr [rdi + 6148], 0
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L100c50:
	inc rcx
	inc rbx
	inc r9d
	cmp rcx, r13
	je .L101240
.L100c62:
	cmp byte ptr [rbx], -1
	jne .L100c50
	movzx edx, byte ptr [rbx + 1]
	mov r8d, edx
	mov esi, edx
	not r8d
	test r8b, -16
	setne al
	and esi, -2
	cmp esi, 226
	mov esi, edx
	setne r10b
	and sil, 6
	je .L100c50
	and al, r10b
	jne .L100c50
	movzx r10d, byte ptr [rbx + 2]
	mov eax, r10d
	not eax
	test al, -16
	je .L100c50
	mov eax, r10d
	and eax, 12
	cmp eax, 12
	je .L100c50
	mov eax, edx
	mov r11d, 259
	mov edi, 1152
	and eax, 14
	cmp eax, 2
	sete al
	bextr r11d, edx, r11d
	lea r14, [r11 + 8*r11]
	shrx eax, edi, eax
	lea rdi, [rip + mp3_data_3481270]
	lea r14, [r14 + 4*r14]
	imul eax, eax, 250
	add r14, rdi
	mov edi, 513
	bextr r15d, edx, edi
	mov edi, 96000
	lea r15, [r15 + 4*r15]
	lea r15, [r15 + 2*r15]
	add r15, r14
	mov r14d, r10d
	shr r14d, 4
	test r8b, 6
	movzx r8d, byte ptr [r14 + r15 - 15]
	cmove eax, edi
	mov r14d, r10d
	and r10d, 12
	xor r11b, 1
	lea rdi, [rip + mp3_data_348125c]
	imul eax, r8d
	shrx r8d, dword ptr [r10 + rdi], r11d
	test dl, 16
	sete dl
	shrx r10d, r8d, edx
	xor edx, edx
	xor r8d, r8d
	div r10d
	xor edx, edx
	mov r12d, eax
	and r12d, 134217724
	cmp sil, 6
	sete dl
	cmovne r12d, eax
	test r14b, 2
	lea eax, [rdx + 2*rdx + 1]
	cmove eax, r8d
	add eax, r12d
	mov qword ptr [rsp + 32], rax
	test r12d, r12d
	je .L100fe0
	mov rdi, qword ptr [rsp + 24]
.L100d7b:
	test r8b, r8b
	jne .L1011d0
	mov r11, qword ptr [rsp + 32]
	lea eax, [r11 + rcx]
	cmp eax, dword ptr [rsp + 40]
	jg .L1011dc
	mov dword ptr [rsp + 112], eax
	mov rax, qword ptr [rsp + 64]
	movzx r15d, byte ptr [rbx + 2]
	movzx edx, byte ptr [rbx + 1]
	xor r10d, r10d
	xor r8d, r8d
	sub rax, rcx
	mov byte ptr [rsp + 128], dl
	mov qword ptr [rsp + 56], rax
	mov eax, r15d
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L100dd0:
	movzx r13d, dl
	mov r11d, 513
	lea rdi, [rip + mp3_data_3481270]
	mov esi, r13d
	mov edx, r13d
	and esi, 14
	not edx
	cmp esi, 2
	sete sil
	test dl, 6
	mov edx, 1152
	shrx r14d, edx, esi
	mov edx, 384
	cmove r14d, edx
	mov edx, 259
	bextr r11d, r13d, r11d
	bextr edx, r13d, edx
	lea r11, [r11 + 4*r11]
	lea rsi, [rdx + 8*rdx]
	lea r11, [r11 + 2*r11]
	xor dl, 1
	lea rsi, [rsi + 4*rsi]
	add rsi, rdi
	lea rdi, [rip + mp3_data_348125c]
	add r11, rsi
	movzx esi, al
	mov eax, esi
	shr eax, 4
	movzx eax, byte ptr [rax + r11 - 15]
	mov r11d, esi
	shr r11b, 2
	and r11b, 3
	movzx r11d, r11b
	imul eax, r14d
	shrx edx, dword ptr [rdi + 4*r11], edx
	imul eax, eax, 250
	test r13b, 16
	not r13b
	sete r11b
	shrx r11d, edx, r11d
	xor edx, edx
	div r11d
	xor r11d, r11d
	mov edx, eax
	and edx, 134217724
	test r13b, 6
	cmovne edx, eax
	sete r11b
	mov eax, r10d
	test edx, edx
	lea r10d, [r11 + 2*r11 + 1]
	cmove edx, r12d
	test sil, 2
	mov esi, 0
	cmove r10d, esi
	add r10d, eax
	lea eax, [rdx + r10 + 4]
	cdqe
	cmp qword ptr [rsp + 56], rax
	jl .L1011f9
	add r10d, edx
	movsxd rax, r10d
	movzx edx, byte ptr [rbx + rax]
	test dl, dl
	jne .L100ef0
	cmp byte ptr [rbx + rax + 1], 0
	jne .L100ef0
	cmp byte ptr [rbx + rax + 2], 0
	jne .L100ef0
	cmp byte ptr [rbx + rax + 3], 0
	je .L1011f9
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L100ef0:
	mov rdi, qword ptr [rsp + 40]
	mov r11d, edi
	sub r11d, r10d
	sub r11d, ecx
	cmp r11d, 128
	jne .L100f25
	movzx esi, word ptr [rbx + rax]
	movzx r11d, byte ptr [rbx + rax + 2]
	xor esi, 16724
	xor r11d, 71
	or r11w, si
	je .L1011f9
.L100f25:
	cmp dl, -1
	jne .L1011e3
	movzx edx, byte ptr [rbx + rax + 1]
	mov esi, edx
	mov r11d, edx
	not esi
	test sil, -16
	setne sil
	and r11d, -2
	cmp r11d, 226
	setne r13b
	test dl, 6
	je .L1011e3
	mov rdi, qword ptr [rsp + 24]
	and sil, r13b
	jne .L1011e8
	movzx eax, byte ptr [rbx + rax + 2]
	mov r13, qword ptr [rsp + 48]
	mov esi, eax
	not esi
	test sil, -16
	je .L1011d0
	mov esi, eax
	and esi, 12
	cmp esi, 12
	je .L1011d0
	mov esi, edx
	xor sil, byte ptr [rsp + 128]
	cmp sil, 1
	ja .L1011d0
	cmp r15b, 16
	mov r11d, eax
	setb sil
	xor r11b, r15b
	cmp al, 16
	setb r13b
	test r11b, 12
	jne .L1011e3
	mov rdi, qword ptr [rsp + 24]
	xor sil, r13b
	jne .L1011e8
	dec r8d
	cmp r8d, -10
	jne .L100dd0
	jmp .L1013c2
.L100fe0:
	mov rdi, qword ptr [rsp + 24]
	mov edx, 4
	mov eax, r9d
	nop dword ptr [rax]
.L100ff0:
	cmp r13d, eax
	jle .L1011d0
	xor r12d, r12d
	cmp byte ptr [rbx + rdx], -1
	je .L101030
.L101002:
	test r12d, r12d
	sete r8b
	jne .L100d7b
	add eax, 2
	cmp rdx, 2303
	lea rdx, [rdx + 1]
	jb .L100ff0
	jmp .L100d7b
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L101030:
	movzx esi, byte ptr [rbx + rdx + 1]
	mov r8d, esi
	mov r10d, esi
	mov r14d, esi
	not r8d
	test r8b, -16
	setne r8b
	and r10d, -2
	cmp r10d, 226
	setne r10b
	and r14b, 6
	je .L101002
	and r8b, r10b
	jne .L101002
	movzx r15d, byte ptr [rbx + rdx + 2]
	mov r8d, r15d
	not r8d
	test r8b, -16
	je .L101002
	mov r8d, r15d
	and r8d, 12
	cmp r8d, 12
	je .L101002
	movzx r11d, byte ptr [rbx + 1]
	mov r8d, r11d
	xor r8b, sil
	cmp r8b, 1
	ja .L10110a
	movzx r8d, byte ptr [rbx + 2]
	mov esi, r8d
	xor sil, r15b
	test sil, 12
	jne .L10110a
	cmp r8b, 16
	setb sil
	cmp r15b, 16
	setb r10b
	xor r10b, sil
	jne .L10110a
	mov esi, r11d
	not sil
	and sil, 6
	neg sil
	sbb r10d, r10d
	xor r12d, r12d
	or r10d, -4
	test r8b, 2
	cmove r10d, r12d
	xor esi, esi
	cmp r14b, 6
	sete sil
	test r15b, 2
	lea r14d, [rsi + 2*rsi + 1]
	cmove r14d, r12d
	add r14d, r10d
	lea esi, [rax + r14 + 4]
	cmp esi, dword ptr [rsp + 40]
	jg .L10110a
	add r14d, edx
	lea rsi, [rbx + r14]
	cmp byte ptr [rdx + rsi], -1
	je .L101114
.L10110a:
	mov rdi, qword ptr [rsp + 24]
	jmp .L101002
.L101114:
	lea rsi, [rbx + r14]
	movzx r13d, byte ptr [rdx + rsi + 1]
	mov r15d, r13d
	mov esi, r13d
	not r15d
	test r15b, -16
	setne r15b
	and r13d, -2
	cmp r13d, 226
	setne r13b
	test sil, 6
	je .L1011c1
	and r15b, r13b
	jne .L1011c1
	mov r13, qword ptr [rsp + 48]
	xor r11b, sil
	cmp r11b, 1
	ja .L10110a
	add r14, rbx
	movzx esi, byte ptr [rdx + r14 + 2]
	mov r11d, esi
	and r11d, -16
	cmp r11d, 240
	je .L10110a
	mov r11d, esi
	and r11d, 12
	cmp r11d, 12
	je .L10110a
	cmp r8b, 16
	setb r11b
	cmp sil, 16
	setb r14b
	xor r14b, r11b
	jne .L10110a
	mov rdi, qword ptr [rsp + 24]
	xor sil, r8b
	and sil, 12
	jne .L101002
	add r10, rdx
	mov esi, edx
	mov r12d, r10d
	mov dword ptr [rdi + 6148], r10d
	mov qword ptr [rsp + 32], rsi
	jmp .L101002
.L1011c1:
	mov rdi, qword ptr [rsp + 24]
	mov r13, qword ptr [rsp + 48]
	jmp .L101002
.L1011d0:
	mov r14, qword ptr [rsp + 40]
	mov r11, qword ptr [rsp + 32]
	jmp .L101212
.L1011dc:
	mov r14, qword ptr [rsp + 40]
	jmp .L101212
.L1011e3:
	mov rdi, qword ptr [rsp + 24]
.L1011e8:
	mov r14, qword ptr [rsp + 40]
	mov r11, qword ptr [rsp + 32]
	mov r13, qword ptr [rsp + 48]
	jmp .L101212
.L1011f9:
	mov rdi, qword ptr [rsp + 24]
	mov r14, qword ptr [rsp + 40]
	mov r11, qword ptr [rsp + 32]
	mov r13, qword ptr [rsp + 48]
	test r8d, r8d
	jne .L101227
.L101212:
	test rcx, rcx
	jne .L100c37
	cmp r11d, r14d
	jne .L100c37
	mov r11d, r14d
.L101227:
	lea eax, [r11 + rcx]
	jmp .L1013d0
.L101230:
	mov edx, 22928
	xor esi, esi
	vzeroupper
	call qword ptr [rip + memset_ptr]
.L101240:
	mov ecx, r14d
.L101243:
	mov rax, qword ptr [rsp + 152]
	mov dword ptr [rax], ecx
.L10124d:
	xor eax, eax
.L10124f:
	lea rsp, [rbp - 40]
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
.L101261:
	movzx r8d, byte ptr [rbx + 1]
	mov eax, r8d
	mov edx, r8d
	mov esi, r8d
	not eax
	test al, -16
	setne cl
	and edx, -2
	cmp edx, 226
	setne dl
	and sil, 6
	je .L100c02
	and cl, dl
	jne .L100c02
	movzx r10d, byte ptr [rbx + 2]
	mov ecx, r10d
	not ecx
	test cl, -16
	je .L100c02
	mov ecx, r10d
	and ecx, 12
	cmp ecx, 12
	je .L100c02
	movzx ecx, byte ptr [rdi + 6153]
	xor cl, r8b
	cmp cl, 1
	ja .L100c02
	movzx ecx, byte ptr [rdi + 6154]
	mov edx, ecx
	xor dl, r10b
	test dl, 12
	jne .L100c02
	cmp cl, 16
	setb cl
	cmp r10b, 16
	setb dl
	xor dl, cl
	jne .L100c02
	mov ecx, r8d
	mov edx, 384
	lea r9, [rip + mp3_data_3481270]
	and ecx, 14
	cmp ecx, 2
	sete cl
	test al, 6
	mov eax, 1152
	shrx eax, eax, ecx
	cmovne edx, eax
	mov eax, 259
	bextr ecx, r8d, eax
	lea rax, [rcx + 8*rcx]
	xor cl, 1
	lea rax, [rax + 4*rax]
	add r9, rax
	mov eax, 513
	bextr eax, r8d, eax
	lea rax, [rax + 4*rax]
	lea rax, [rax + 2*rax]
	add rax, r9
	mov r9d, r10d
	shr r9d, 4
	movzx eax, byte ptr [r9 + rax - 15]
	lea r9, [rip + mp3_data_348125c]
	imul eax, edx
	mov edx, r10d
	and edx, 12
	shrx ecx, dword ptr [rdx + r9], ecx
	imul eax, eax, 250
	test r8b, 16
	sete dl
	shrx r9d, ecx, edx
	xor edx, edx
	xor ecx, ecx
	div r9d
	xor r9d, r9d
	mov edx, eax
	and edx, 134217724
	cmp sil, 6
	sete sil
	cmovne edx, eax
	test edx, edx
	jne .L1013a3
	mov edx, dword ptr [rdi + 6148]
.L1013a3:
	mov r9b, sil
	test r10b, 2
	lea eax, [r9 + 2*r9 + 1]
	cmove eax, ecx
	add eax, edx
	cmp eax, r14d
	jne .L104e38
	mov r11d, r14d
	jmp .L1013e7
.L1013c2:
	mov r14, qword ptr [rsp + 40]
	mov r11, qword ptr [rsp + 32]
	mov eax, dword ptr [rsp + 112]
.L1013d0:
	mov rbx, qword ptr [rsp + 120]
	test r11d, r11d
	je .L101243
	cmp eax, r14d
	jg .L101243
.L1013e7:
	movsxd r10, ecx
	mov r9, qword ptr [rsp + 152]
	lea rcx, [rip + mp3_data_348125c]
	mov qword ptr [rsp + 32], 0
	mov eax, dword ptr [rbx + r10]
	mov dword ptr [rdi + 6152], eax
	lea eax, [r10 + r11]
	mov dword ptr [r9], eax
	mov eax, 0
	cmp byte ptr [rbx + r10 + 3], -64
	adc eax, 1
	mov dword ptr [r9 + 4], eax
	movzx eax, byte ptr [rbx + r10 + 2]
	movzx edx, byte ptr [rbx + r10 + 1]
	and eax, 12
	test dl, 8
	sete sil
	test dl, 16
	mov edx, 513
	shrx eax, dword ptr [rax + rcx], esi
	sete cl
	shrx eax, eax, ecx
	mov ecx, 4
	mov dword ptr [r9 + 8], eax
	movzx eax, byte ptr [rbx + r10 + 1]
	bextr eax, eax, edx
	sub ecx, eax
	mov dword ptr [r9 + 12], ecx
	mov ecx, 259
	movzx esi, byte ptr [rbx + r10 + 1]
	bextr ecx, esi, ecx
	bextr edx, esi, edx
	movzx esi, byte ptr [rbx + r10 + 2]
	lea rcx, [rcx + 8*rcx]
	lea rdx, [rdx + 4*rdx]
	lea r8, [rcx + 4*rcx]
	lea rcx, [rip + mp3_data_3481270]
	lea rdx, [rdx + 2*rdx]
	add r8, rcx
	add rdx, r8
	shr esi, 4
	lea r8, [rbx + r10 + 4]
	movzx edx, byte ptr [rsi + rdx - 15]
	lea esi, [8*r11 - 32]
	mov dword ptr [rsp + 40], esi
	add edx, edx
	mov dword ptr [r9 + 16], edx
	mov qword ptr [rsp + 208], r8
	mov dword ptr [rsp + 216], 0
	mov dword ptr [rsp + 220], esi
	movzx r11d, byte ptr [rbx + r10 + 1]
	test r11b, 1
	jne .L1014fd
	mov edx, 16
	mov dword ptr [rsp + 216], 16
	mov qword ptr [rsp + 32], rdx
.L1014fd:
	lea r14, [rbx + r10]
	cmp al, 1
	jne .L101550
	lea rsi, [rdi + 9504]
	lea rdi, [rsp + 208]
	mov rdx, r14
	mov qword ptr [rsp + 352], rsi
	vzeroupper
	call drmp3_L3_read_side_info
	test eax, eax
	js .L10153f
	mov ebx, dword ptr [rsp + 216]
	mov r15d, dword ptr [rsp + 220]
	sub r15d, ebx
	jge .L1015ba
.L10153f:
	mov rax, qword ptr [rsp + 24]
	mov byte ptr [rax + 6152], 0
	jmp .L10124d
.L101550:
	cmp qword ptr [rsp + 144], 0
	je .L101591
	movzx eax, byte ptr [r14 + 3]
	mov edx, eax
	shr edx, 6
	cmp edx, 3
	je .L103e56
	cmp edx, 1
	jne .L103e60
	mov esi, 516
	bextr eax, eax, esi
	lea eax, [4*rax + 4]
	mov dword ptr [rsp + 48], eax
	jmp .L103e68
.L101591:
	mov eax, r11d
	and r11d, 14
	cmp r11d, 2
	not eax
	sete cl
	test al, 6
	mov eax, 1152
	shrx ecx, eax, ecx
	mov eax, 384
	cmovne eax, ecx
	jmp .L10124f
.L1015ba:
	mov r13, qword ptr [rsp + 24]
	mov qword ptr [rsp + 320], r14
	mov dword ptr [rsp + 40], eax
	mov ecx, dword ptr [r13 + 6144]
	lea r12, [r13 + 6688]
	mov rdi, r12
	mov edx, ecx
	sub edx, eax
	mov esi, edx
	cmovge ecx, eax
	shr r15d, 3
	sar esi, 31
	movsxd r14, ecx
	andn edx, esi, edx
	lea rsi, [r13 + rdx + 6156]
	mov rdx, r14
	call qword ptr [rip + memcpy_ptr]
	lea eax, [rbx + 7]
	test ebx, ebx
	lea rdi, [r13 + r14 + 6688]
	mov rdx, r15
	cmovns eax, ebx
	sar eax, 3
	movsxd rsi, eax
	add rsi, qword ptr [rsp + 208]
	call qword ptr [rip + memcpy_ptr]
	add r14d, r15d
	mov qword ptr [r13 + 6672], r12
	mov dword ptr [r13 + 6680], 0
	mov esi, dword ptr [rsp + 40]
	mov rdx, r13
	mov qword ptr [rsp + 224], r12
	shl r14d, 3
	mov dword ptr [r13 + 6684], r14d
	mov ecx, dword ptr [r13 + 6144]
	cmp ecx, esi
	setge byte ptr [rsp + 232]
	xor eax, eax
	cmp qword ptr [rsp + 144], 0
	je .L103ec4
	cmp ecx, esi
	jl .L103ec4
	vpbroadcastd xmm0, dword ptr [rip + mp3_int_aeded0]
	lea rax, [rdx + 22848]
	mov rbx, qword ptr [rsp + 152]
	lea r15, [rdx + 9632]
	xor r14d, r14d
	lea r13, [rip + mp3_data_34827e0]
	mov qword ptr [rsp + 200], rax
	lea rax, [rdx + 14240]
	mov qword ptr [rsp + 96], r15
	mov qword ptr [rsp + 88], rax
	lea rax, [rdx + 11936]
	mov qword ptr [rsp + 184], rax
	lea rax, [rdx + 14400]
	mov qword ptr [rsp + 160], rax
	lea rax, [rdx + 2304]
	mov qword ptr [rsp + 288], rax
	lea rax, [rdx + 22887]
	mov qword ptr [rsp + 240], rax
	mov al, 1
	vmovdqa xmmword ptr [rsp + 256], xmm0
	jmp .L10178b
.L101710:
	mov rbx, qword ptr [rsp + 152]
	mov r15, qword ptr [rsp + 96]
	mov r14, qword ptr [rsp + 144]
	mov rdi, qword ptr [rsp + 288]
	mov r9, qword ptr [rsp + 160]
	mov edx, 18
	mov ecx, dword ptr [rbx + 4]
	mov rsi, r15
	mov r8, r14
	vzeroupper
	call drmp3d_synth_granule
	movsxd rax, dword ptr [rbx + 4]
	lea rax, [rax + 8*rax]
	shl rax, 7
	add r14, rax
	mov rax, qword ptr [rsp + 320]
	mov qword ptr [rsp + 144], r14
	mov r14d, 1
	movzx eax, byte ptr [rax + 1]
	and al, 8
	shr al, 3
	test byte ptr [rsp + 192], al
	mov eax, 0
	je .L103eac
.L10178b:
	mov edx, 4608
	mov rdi, r15
	xor esi, esi
	mov dword ptr [rsp + 192], eax
	call qword ptr [rip + memset_ptr]
	movsxd rax, dword ptr [rbx + 4]
	vmovdqa xmm11, xmmword ptr [rsp + 256]
	vmovdqa ymm12, ymmword ptr [rip + mp3_block_aeb880]
	vmovss xmm13, dword ptr [rip + mp3_int_aeda28]
	vmovss xmm14, dword ptr [rip + mp3_int_aedd34]
	vmovss xmm15, dword ptr [rip + int_aedad8]
	vmovdqa xmm8, xmmword ptr [rip + mp3_block_ab67b0]
	vmovdqa ymm9, ymmword ptr [rip + mp3_block_ae8ae0]
	vmovdqa ymm10, ymmword ptr [rip + mp3_block_aec100]
	vmovdqa xmm7, xmmword ptr [rip + mp3_block_ab6790]
	mov r11, qword ptr [rsp + 24]
	imul r14d, eax
	mov qword ptr [rsp + 168], rax
	movsxd r8, r14d
	shl r8, 5
	add r8, qword ptr [rsp + 352]
	mov qword ptr [rsp + 80], r8
	test rax, rax
	jle .L102f7f
	mov r12d, dword ptr [r11 + 6680]
	xor ebx, ebx
	jmp .L101855
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L101830:
	mov rbx, qword ptr [rsp + 176]
	mov r8, qword ptr [rsp + 80]
	mov dword ptr [r11 + 6680], r12d
	inc rbx
	cmp rbx, qword ptr [rsp + 168]
	je .L102f7f
.L101855:
	mov rax, rbx
	xor ecx, ecx
	lea rdi, [rip + mp3_data_3481610]
	lea r15, [rip + mp3_data_3481670]
	mov qword ptr [rsp + 176], rbx
	shl rax, 5
	cmp byte ptr [r8 + rax + 18], 0
	lea r10, [r8 + rax]
	movzx r9d, word ptr [r8 + rax + 8]
	mov qword ptr [rsp + 112], r10
	setne cl
	xor edx, edx
	cmp byte ptr [r8 + rax + 17], 0
	movzx eax, byte ptr [r8 + rax + 29]
	lea rsi, [rcx + 8*rcx]
	lea rsi, [rsi + 2*rsi]
	mov qword ptr [rsp + 64], rax
	sete dl
	add rcx, rdi
	add rcx, rsi
	lea rsi, [rdx + 8*rdx]
	lea rsi, [rsi + 2*rsi]
	add rsi, rdx
	add rsi, rcx
	test byte ptr [r11 + 6153], 8
	mov qword ptr [rsp + 32], rsi
	jne .L101990
	movzx ecx, byte ptr [r11 + 6155]
	test rbx, rbx
	setne al
	and cl, 16
	shr cl, 4
	and cl, al
	movzx eax, word ptr [r10 + 12]
	mov r10d, 0
	shrx eax, eax, ecx
	mov ecx, 12
	cmovne r10, rcx
.L101900:
	movzx edi, byte ptr [r10 + r15 + 2]
	movzx esi, byte ptr [r10 + r15 + 3]
	movzx r8d, byte ptr [r10 + r15 + 1]
	movzx r11d, byte ptr [r10 + r15]
	mov ecx, eax
	add r10, 4
	mov r14d, edi
	imul r14d, esi
	mov ebx, r14d
	imul ebx, r8d
	mov edx, ebx
	imul edx, r11d
	sub eax, edx
	jns .L101900
	mov eax, ecx
	xor edx, edx
	and r10d, -4
	div esi
	mov esi, edx
	xor edx, edx
	div edi
	mov eax, ecx
	mov edi, edx
	xor edx, edx
	div r14d
	xor edx, edx
	div r8d
	mov eax, ecx
	mov r8d, edx
	xor edx, edx
	div ebx
	xor edx, edx
	div r11d
	add qword ptr [rsp + 32], r10
	mov rbx, qword ptr [rsp + 176]
	mov byte ptr [rsp + 79], sil
	mov esi, 4294967280
	mov r10d, 255
	mov byte ptr [rsp + 78], dil
	mov byte ptr [rsp + 77], r8b
	mov byte ptr [rsp + 76], dl
	jmp .L1019c2
	.byte 0x66,0x90
.L101990:
	movzx eax, word ptr [r10 + 12]
	lea rcx, [rip + mp3_data_ab6970]
	movzx esi, byte ptr [r10 + 31]
	mov r10d, 255
	movzx eax, byte ptr [rax + rcx]
	mov ecx, eax
	and al, 3
	shr cl, 2
	mov byte ptr [rsp + 76], cl
	mov byte ptr [rsp + 77], cl
	mov byte ptr [rsp + 78], al
	mov byte ptr [rsp + 79], al
.L1019c2:
	imul r14, rbx, 39
	mov rax, qword ptr [rsp + 64]
	add r14, qword ptr [rsp + 200]
	movsxd r12, r12d
	xor ecx, ecx
	lea r15, [rsp + 384]
	add r12, r9
	mov qword ptr [rsp + 104], r12
	inc eax
	mov dword ptr [rsp + 56], eax
	jmp .L101a80
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L101a00:
	mov rdi, r15
	mov rsi, r14
	mov rdx, r12
	mov rbx, rcx
	vzeroupper
	call qword ptr [rip + memcpy_ptr]
	vmovdqa xmm7, xmmword ptr [rip + mp3_block_ab6790]
	vmovdqa ymm10, ymmword ptr [rip + mp3_block_aec100]
	vmovdqa ymm9, ymmword ptr [rip + mp3_block_ae8ae0]
	vmovdqa xmm8, xmmword ptr [rip + mp3_block_ab67b0]
	vmovss xmm15, dword ptr [rip + int_aedad8]
	vmovss xmm14, dword ptr [rip + mp3_int_aedd34]
	vmovss xmm13, dword ptr [rip + mp3_int_aeda28]
	vmovdqa ymm12, ymmword ptr [rip + mp3_block_aeb880]
	vmovdqa xmm11, xmmword ptr [rsp + 256]
	mov rcx, rbx
	mov r10d, 255
.L101a67:
	mov esi, dword ptr [rsp + 40]
	add r14, r12
	add r15, r12
	inc rcx
	add esi, esi
	cmp rcx, 4
	je .L101d40
.L101a80:
	mov rax, qword ptr [rsp + 32]
	movzx r12d, byte ptr [rax + rcx]
	test r12, r12
	je .L101d40
	mov dword ptr [rsp + 40], esi
	test sil, 8
	jne .L101a00
	movzx eax, byte ptr [rsp + rcx + 76]
	mov r8, qword ptr [rsp + 24]
	mov qword ptr [rsp + 128], rcx
	test eax, eax
	je .L101cb9
	mov edx, 4294967295
	test esi, esi
	lea ebx, [rax + 7]
	shlx ecx, edx, eax
	mov dword ptr [rsp + 48], ebx
	not ecx
	cmovns ecx, edx
	xor esi, esi
	jmp .L101b14
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L101ae0:
	mov dl, 8
	mov r8, qword ptr [rsp + 24]
	sub dl, dil
	shrx edx, r10d, edx
	mov r10d, 255
	or edx, r11d
.L101af8:
	cmp edx, ecx
	mov edi, edx
	cmove edx, r10d
	mov byte ptr [r14 + rsi], dl
	mov byte ptr [r15 + rsi], dil
	inc rsi
	cmp rsi, r12
	je .L101cb0
.L101b14:
	mov r9d, dword ptr [r8 + 6680]
	mov r13, qword ptr [r8 + 6672]
	xor edx, edx
	lea edi, [r9 + rax]
	mov dword ptr [r8 + 6680], edi
	cmp edi, dword ptr [r8 + 6684]
	jg .L101af8
	mov edx, r9d
	and r9d, 7
	mov r10d, 255
	xor r11d, r11d
	sar edx, 3
	shrx r10d, r10d, r9d
	lea edi, [r9 + rax]
	movsxd rdx, edx
	movzx r8d, byte ptr [r13 + rdx]
	and r10d, r8d
	cmp edi, 9
	jb .L101ae0
	add r9d, ebx
	cmp edi, 16
	mov r11d, 16
	lea r8, [r13 + rdx]
	cmovb r11d, edi
	sub r9d, r11d
	xor r11d, r11d
	cmp r9d, 120
	jb .L101c7d
	shr r9d, 3
	vmovd xmm0, edi
	vmovd xmm1, r10d
	lea rdx, [r13 + rdx + 9]
	xor r10d, r10d
	vpxor xmm3, xmm3, xmm3
	inc r9d
	mov ebx, r9d
	and ebx, -16
	vpbroadcastd ymm0, xmm0
	vpbroadcastd ymm2, xmm1
	vpxor xmm1, xmm1, xmm1
	lea r11d, [8*rbx]
	add r8, rbx
	sub edi, r11d
	vpaddd ymm0, ymm12, ymm0
.L101bd0:
	vpmovzxbd ymm5, qword ptr [rdx + r10 - 8]
	vpbroadcastd ymm4, dword ptr [rip + mp3_int_aee13c]
	vpbroadcastd ymm6, dword ptr [rip + mp3_int_aee0cc]
	vperm2i128 ymm7, ymm2, ymm5, 33
	vpmovzxbd ymm2, qword ptr [rdx + r10]
	vpaddd ymm4, ymm0, ymm4
	vpaddd ymm6, ymm0, ymm6
	add r10, 16
	vpalignr ymm7, ymm5, ymm7, 12
	vpsllvd ymm4, ymm7, ymm4
	vpor ymm1, ymm4, ymm1
	vperm2i128 ymm4, ymm5, ymm2, 33
	vpbroadcastd ymm5, dword ptr [rip + mp3_int_aedc80]
	vpalignr ymm4, ymm2, ymm4, 12
	vpsllvd ymm4, ymm4, ymm6
	vpor ymm3, ymm4, ymm3
	vpaddd ymm0, ymm0, ymm5
	cmp rbx, r10
	jne .L101bd0
	vpor ymm0, ymm3, ymm1
	vmovdqa xmm7, xmmword ptr [rip + mp3_block_ab6790]
	vextracti128 xmm1, ymm0, 1
	vpor xmm0, xmm0, xmm1
	vpshufd xmm1, xmm0, 238
	vpor xmm0, xmm0, xmm1
	vpshufd xmm1, xmm0, 85
	vpor xmm0, xmm0, xmm1
	vextracti128 xmm1, ymm2, 1
	vmovd r11d, xmm0
	vpextrd r10d, xmm1, 3
	cmp ebx, r9d
	mov ebx, dword ptr [rsp + 48]
	je .L101ae0
.L101c7d:
	inc r8
	mov edx, edi
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L101c90:
	lea edi, [rdx - 8]
	shlx r9d, r10d, edi
	movzx r10d, byte ptr [r8]
	inc r8
	or r11d, r9d
	cmp edx, 16
	mov edx, edi
	ja .L101c90
	jmp .L101ae0
	.byte 0x66,0x90
.L101cb0:
	lea r13, [rip + mp3_data_34827e0]
	jmp .L101d26
.L101cb9:
	mov rbx, qword ptr [rip + memset_ptr]
	mov rdi, r15
	xor esi, esi
	mov rdx, r12
	vzeroupper
	call rbx
	mov rdi, r14
	xor esi, esi
	mov rdx, r12
	call rbx
	vmovdqa xmm7, xmmword ptr [rip + mp3_block_ab6790]
	vmovdqa ymm10, ymmword ptr [rip + mp3_block_aec100]
	vmovdqa ymm9, ymmword ptr [rip + mp3_block_ae8ae0]
	vmovdqa xmm8, xmmword ptr [rip + mp3_block_ab67b0]
	vmovss xmm15, dword ptr [rip + int_aedad8]
	vmovss xmm14, dword ptr [rip + mp3_int_aedd34]
	vmovss xmm13, dword ptr [rip + mp3_int_aeda28]
	vmovdqa ymm12, ymmword ptr [rip + mp3_block_aeb880]
	vmovdqa xmm11, xmmword ptr [rsp + 256]
	mov r10d, 255
.L101d26:
	mov rcx, qword ptr [rsp + 128]
	jmp .L101a67
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L101d40:
	mov r9, qword ptr [rsp + 112]
	mov byte ptr [r15 + 2], 0
	mov word ptr [r15], 0
	mov r11, qword ptr [rsp + 24]
	movzx eax, byte ptr [r9 + 18]
	test rax, rax
	je .L101dc0
	mov r8b, 2
	sub r8b, byte ptr [rsp + 64]
	movzx edi, byte ptr [r9 + 26]
	movzx edx, byte ptr [r9 + 25]
	movzx ecx, byte ptr [r9 + 17]
	movzx r9d, byte ptr [r9 + 27]
	lea r15, [rip + mp3_data_ab7500]
	shlx esi, edx, r8d
	shlx edi, edi, r8d
	shlx r8d, r9d, r8d
	lea rdx, [rax - 1]
	movabs r9, -6148914691236517205
	mulx rdx, rdx, r9
	mov r14, qword ptr [rsp + 88]
	cmp al, 10
	jae .L101e10
	xor r10d, r10d
	jmp .L101fd3
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L101dc0:
	cmp byte ptr [r9 + 28], 0
	mov r14, qword ptr [rsp + 88]
	lea r15, [rip + mp3_data_ab7500]
	je .L101ff7
	vmovq xmm0, qword ptr [rsp + 395]
	vpaddb xmm0, xmm0, xmmword ptr [rip + mp3_block_ab6120]
	vmovq qword ptr [rsp + 395], xmm0
	add byte ptr [rsp + 403], 3
	add byte ptr [rsp + 404], 2
	jmp .L101ff7
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L101e10:
	shr rdx
	inc rdx
	cmp al, 46
	jae .L101e22
	xor r9d, r9d
	jmp .L101f56
.L101e22:
	vmovd xmm0, esi
	vmovd xmm1, edi
	vmovdqa ymm11, ymmword ptr [rip + mp3_block_aeae40]
	mov r9, rdx
	movabs r11, 9223372036854775792
	lea r10, [rsp + rcx + 384]
	and r9, r11
	mov r11, r9
	vinserti128 ymm0, ymm0, xmm1, 1
	vpxor xmm1, xmm1, xmm1
	vpshufb ymm0, ymm0, ymm1
	vmovd xmm1, r8d
	vpbroadcastb xmm1, xmm1
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L101e70:
	vmovdqu ymm3, ymmword ptr [r10]
	vmovdqu xmm2, xmmword ptr [r10 + 32]
	vmovdqa ymm6, ymmword ptr [rip + mp3_block_aed4c0]
	vpermq ymm4, ymm3, 78
	vpshufb xmm5, xmm2, xmm7
	vpermq ymm5, ymm5, 96
	vpblendvb ymm4, ymm4, ymm3, ymm9
	vpshufb ymm4, ymm4, ymm10
	vpblendvb ymm4, ymm5, ymm4, ymm6
	vmovdqa ymm6, ymmword ptr [rip + mp3_block_aea5a0]
	vpaddb ymm4, ymm4, ymm0
	vextracti128 xmm5, ymm4, 1
	vpblendvb ymm2, ymm2, ymm3, ymm6
	vextracti128 xmm3, ymm2, 1
	vpshufb xmm3, xmm3, xmmword ptr [rip + mp3_block_ab67a0]
	vpshufb xmm2, xmm2, xmmword ptr [rip + mp3_block_ab5d90]
	vpor xmm2, xmm2, xmm3
	vpalignr xmm3, xmm4, xmm4, 6
	vpalignr xmm4, xmm5, xmm5, 11
	vpaddb xmm2, xmm2, xmm1
	vpalignr xmm6, xmm2, xmm3, 5
	vpalignr xmm3, xmm3, xmm4, 5
	vpalignr xmm2, xmm4, xmm2, 5
	vpalignr xmm3, xmm2, xmm3, 5
	vpalignr xmm4, xmm5, xmm6, 5
	vpalignr xmm2, xmm6, xmm2, 5
	vinserti128 ymm3, ymm4, xmm3, 1
	vpshufb xmm2, xmm2, xmm11
	vmovdqu xmmword ptr [r10 + 32], xmm2
	vpshufb ymm3, ymm3, ymm11
	vmovdqu ymmword ptr [r10], ymm3
	add r10, 48
	add r11, -16
	jne .L101e70
	vmovdqa xmm11, xmmword ptr [rsp + 256]
	mov r11, qword ptr [rsp + 24]
	cmp rdx, r9
	je .L101ff7
	test dl, 12
	je .L102f76
.L101f56:
	vmovd xmm0, edi
	vmovd xmm1, esi
	movabs r10, 9223372036854775792
	lea rbx, [r9 + 2*r9]
	lea r11, [r10 + 12]
	add rbx, rcx
	and r11, rdx
	lea rbx, [rsp + rbx + 384]
	vpunpcklbw xmm0, xmm1, xmm0
	vpshufb xmm0, xmm0, xmmword ptr [rip + mp3_block_ab70b0]
	vmovd xmm1, r8d
	lea r10, [r11 + 2*r11]
	sub r9, r11
	vpbroadcastb xmm1, xmm1
	vpunpcklbw xmm0, xmm0, xmm1
.L101fa0:
	vmovq xmm1, qword ptr [rbx]
	vpshufb xmm2, xmm0, xmm8
	vpinsrd xmm1, xmm1, dword ptr [rbx + 8], 2
	vpaddb xmm1, xmm1, xmm2
	vmovq qword ptr [rbx], xmm1
	vpextrd dword ptr [rbx + 8], xmm1, 2
	add rbx, 12
	add r9, 4
	jne .L101fa0
	cmp rdx, r11
	mov r11, qword ptr [rsp + 24]
	je .L101ff7
.L101fd3:
	lea rdx, [rsp + 386]
	add rcx, rdx
	.byte 0x66,0x90
.L101fe0:
	add byte ptr [rcx + r10 - 2], sil
	add byte ptr [rcx + r10 - 1], dil
	add byte ptr [rcx + r10], r8b
	add r10, 3
	cmp r10, rax
	jb .L101fe0
.L101ff7:
	movzx esi, byte ptr [r11 + 6155]
	mov r10, qword ptr [rsp + 112]
	vmovss xmm0, dword ptr [rip + mp3_int_aedde0]
	xor ecx, ecx
	mov r9d, 1073741824
	and sil, -32
	movzx edx, byte ptr [r10 + 14]
	cmp sil, 96
	sete cl
	add ecx, ecx
	sub ecx, edx
	add ecx, 258
	.byte 0x66,0x90
.L102030:
	cmp ecx, 120
	mov edx, 120
	cmovb edx, ecx
	mov edi, edx
	mov esi, edx
	shr edi, 2
	and esi, 3
	sub ecx, edx
	shrx edi, r9d, edi
	vcvtsi2ss xmm1, xmm7, edi
	vmulss xmm1, xmm1, dword ptr [r15 + 4*rsi]
	vmulss xmm0, xmm0, xmm1
	jg .L102030
	movzx ecx, byte ptr [r10 + 17]
	mov r12, qword ptr [rsp + 104]
	add ecx, eax
	je .L1020cd
	mov eax, ecx
	xor ecx, ecx
	.byte 0x66,0x90
.L102070:
	movzx edx, byte ptr [rsp + rcx + 384]
	mov esi, dword ptr [rsp + 56]
	vmovaps xmm1, xmm0
	shlx edx, edx, esi
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L102090:
	cmp edx, 120
	mov esi, 120
	cmovl esi, edx
	mov r8d, esi
	mov edi, esi
	shr r8d, 2
	and edi, 3
	sub edx, esi
	shrx r8d, r9d, r8d
	vcvtsi2ss xmm2, xmm7, r8d
	vmulss xmm2, xmm2, dword ptr [r15 + 4*rdi]
	vmulss xmm1, xmm1, xmm2
	jg .L102090
	vmovss dword ptr [r14 + 4*rcx], xmm1
	inc rcx
	cmp rcx, rax
	jne .L102070
.L1020cd:
	mov rax, qword ptr [rsp + 176]
	mov rsi, r10
	movzx r8d, word ptr [r10 + 10]
	mov r10d, dword ptr [r11 + 6680]
	mov rdi, qword ptr [r11 + 6672]
	mov rsi, qword ptr [rsi]
	lea rax, [rax + 8*rax]
	lea ecx, [r10 + 7]
	mov edx, r10d
	mov qword ptr [rsp + 248], rdi
	mov dword ptr [rsp + 32], r8d
	shl rax, 8
	add rax, qword ptr [rsp + 96]
	test r10d, r10d
	mov qword ptr [rsp + 48], rsi
	cmovns ecx, r10d
	and dl, 7
	or r10d, -8
	sar ecx, 3
	movsxd rcx, ecx
	movbe esi, dword ptr [rdi + rcx]
	lea r14, [rdi + rcx + 4]
	shlx r15d, esi, edx
	test r8d, r8d
	je .L102b50
	mov rcx, qword ptr [rsp + 88]
	xor esi, esi
	mov qword ptr [rsp + 56], rcx
	jmp .L102163
	.byte 0x66,0x90
.L102150:
	mov rsi, qword ptr [rsp + 120]
	inc rsi
	cmp dword ptr [rsp + 32], 0
	jle .L102b30
.L102163:
	mov rdx, qword ptr [rsp + 112]
	mov qword ptr [rsp + 120], rsi
	movzx ecx, byte ptr [rdx + rsi + 19]
	movzx edx, byte ptr [rdx + rsi + 22]
	lea rsi, [rip + mp3_data_34827a0]
	mov qword ptr [rsp + 128], rdx
	movsx rdx, word ptr [rsi + 2*rcx]
	lea rsi, [rip + mp3_data_3481690]
	lea r11, [rsi + 2*rdx]
	cmp ecx, 15
	ja .L102450
	nop
.L1021a0:
	mov rdi, qword ptr [rsp + 56]
	mov rcx, qword ptr [rsp + 48]
	mov esi, dword ptr [rsp + 32]
	vmovss xmm0, dword ptr [rdi]
	movzx ecx, byte ptr [rcx]
	shr ecx
	cmp esi, ecx
	mov edx, ecx
	cmovb edx, esi
	jmp .L1021d1
.L1021c0:
	lea r14, [r14 + rdi + 1]
.L1021c5:
	add rax, 8
	dec edx
	je .L102410
.L1021d1:
	mov esi, r15d
	shr esi, 27
	movsx esi, word ptr [r11 + 2*rsi]
	test esi, esi
	jns .L102217
	mov edi, 5
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1021f0:
	shlx r15d, r15d, edi
	add r10d, edi
	mov edi, esi
	sar esi, 3
	and edi, 7
	mov r8d, edi
	neg r8b
	shrx r8d, r15d, r8d
	sub r8d, esi
	movsx esi, word ptr [r11 + 2*r8]
	test esi, esi
	js .L1021f0
.L102217:
	mov edi, esi
	mov r9d, esi
	shr edi, 8
	and r9d, 15
	shlx r8d, r15d, edi
	add edi, r10d
	mov r10d, r8d
	shr r10d, 27
	and r10d, -16
	or r10d, r9d
	xor r10d, 16
	vmulss xmm1, xmm0, dword ptr [r13 + 4*r10]
	xor r10d, r10d
	test r9d, r9d
	mov r9d, 1028
	setne r10b
	bextr esi, esi, r9d
	shlx r8d, r8d, r10d
	add edi, r10d
	mov r9d, r8d
	mov r10d, edi
	shr r9d, 27
	and r9d, -16
	or r9d, esi
	xor r9d, 16
	vmovss dword ptr [rax], xmm1
	vmulss xmm1, xmm0, dword ptr [r13 + 4*r9]
	xor r9d, r9d
	test esi, esi
	setne r9b
	shlx r15d, r8d, r9d
	add r10d, r9d
	vmovss dword ptr [rax + 4], xmm1
	js .L1021c5
	mov edi, r10d
	shr edi, 3
	cmp r10d, 248
	jae .L1022c0
	mov rsi, r14
	jmp .L1023d2
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1022c0:
	vmovd xmm2, r10d
	lea r8d, [rdi + 1]
	vmovd xmm1, r15d
	vpxor xmm4, xmm4, xmm4
	vpxor xmm5, xmm5, xmm5
	mov r9d, r8d
	and r9d, 536870880
	vpbroadcastd ymm2, xmm2
	lea ebx, [8*r9]
	lea rsi, [r14 + r9]
	sub r10d, ebx
	xor ebx, ebx
	vpaddd ymm3, ymm12, ymm2
	vpxor xmm2, xmm2, xmm2
	.byte 0x66,0x90
.L102300:
	vpbroadcastd ymm6, dword ptr [rip + mp3_int_aedb40]
	vpmovzxbd ymm10, qword ptr [r14 + rbx + 8]
	vpbroadcastd ymm7, dword ptr [rip + mp3_int_aedc80]
	vpbroadcastd ymm8, dword ptr [rip + mp3_int_aedae8]
	vpmovzxbd ymm9, qword ptr [r14 + rbx]
	vpaddd ymm6, ymm3, ymm6
	vpaddd ymm7, ymm3, ymm7
	vpaddd ymm8, ymm8, ymm3
	vpsllvd ymm6, ymm10, ymm6
	vpor ymm2, ymm6, ymm2
	vpmovzxbd ymm6, qword ptr [r14 + rbx + 16]
	vpsllvd ymm6, ymm6, ymm7
	vpbroadcastd ymm7, dword ptr [rip + mp3_int_aedbc0]
	vpor ymm4, ymm6, ymm4
	vpmovzxbd ymm6, qword ptr [r14 + rbx + 24]
	add rbx, 32
	vpsllvd ymm6, ymm6, ymm8
	vpsllvd ymm8, ymm9, ymm3
	vpaddd ymm3, ymm3, ymm7
	vpor ymm5, ymm6, ymm5
	vpor ymm1, ymm8, ymm1
	cmp r9, rbx
	jne .L102300
	vpor ymm1, ymm2, ymm1
	vmovdqa xmm8, xmmword ptr [rip + mp3_block_ab67b0]
	vmovdqa ymm9, ymmword ptr [rip + mp3_block_ae8ae0]
	vmovdqa ymm10, ymmword ptr [rip + mp3_block_aec100]
	vmovdqa xmm7, xmmword ptr [rip + mp3_block_ab6790]
	vpor ymm1, ymm4, ymm1
	vpor ymm1, ymm5, ymm1
	vextracti128 xmm2, ymm1, 1
	vpor xmm1, xmm1, xmm2
	vpshufd xmm2, xmm1, 238
	vpor xmm1, xmm1, xmm2
	vpshufd xmm2, xmm1, 85
	vpor xmm1, xmm1, xmm2
	vmovd r15d, xmm1
	cmp r9d, r8d
	je .L1021c0
.L1023d2:
	mov r8d, r10d
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1023e0:
	movzx r9d, byte ptr [rsi]
	lea r10d, [r8 - 8]
	inc rsi
	shlx r9d, r9d, r8d
	or r15d, r9d
	cmp r8d, 7
	mov r8d, r10d
	ja .L1023e0
	jmp .L1021c0
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L102410:
	inc qword ptr [rsp + 48]
	add qword ptr [rsp + 56], 4
	sub dword ptr [rsp + 32], ecx
	jle .L102150
	mov rcx, qword ptr [rsp + 128]
	test ecx, ecx
	lea ecx, [rcx - 1]
	mov qword ptr [rsp + 128], rcx
	jg .L1021a0
	jmp .L102150
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L102450:
	lea rdx, [rip + mp3_data_ae9380]
	movzx r12d, byte ptr [rcx + rdx]
	mov ecx, 32
	sub ecx, r12d
	mov dword ptr [rsp + 40], ecx
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L102470:
	mov rdx, qword ptr [rsp + 56]
	mov rcx, qword ptr [rsp + 48]
	vmovss xmm0, dword ptr [rdx]
	movzx r9d, byte ptr [rcx]
	mov ecx, dword ptr [rsp + 32]
	shr r9d
	cmp ecx, r9d
	mov dword ptr [rsp + 64], r9d
	cmovb r9d, ecx
	jmp .L1024b2
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1024a0:
	lea r14, [r14 + rcx + 1]
.L1024a5:
	add rax, 8
	dec r9d
	je .L102af0
.L1024b2:
	mov ecx, r15d
	shr ecx, 27
	movsx ecx, word ptr [r11 + 2*rcx]
	test ecx, ecx
	jns .L1024f5
	mov esi, 5
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1024d0:
	shlx r15d, r15d, esi
	add r10d, esi
	mov esi, ecx
	sar ecx, 3
	and esi, 7
	mov edi, esi
	neg dil
	shrx edi, r15d, edi
	sub edi, ecx
	movsx ecx, word ptr [r11 + 2*rdi]
	test ecx, ecx
	js .L1024d0
.L1024f5:
	mov edi, ecx
	mov esi, ecx
	shr edi, 8
	and esi, 15
	shlx r15d, r15d, edi
	add edi, r10d
	cmp esi, 15
	jne .L102530
	shlx r10d, r15d, r12d
	add edi, r12d
	js .L102690
	mov ebx, edi
	shr ebx, 3
	cmp edi, 248
	jae .L10254d
	mov rsi, r14
	jmp .L102665
	nop
.L102530:
	mov edx, r15d
	mov r10d, r15d
	shr edx, 27
	and edx, -16
	or edx, esi
	xor edx, 16
	vmulss xmm1, xmm0, dword ptr [r13 + 4*rdx]
	jmp .L10272e
.L10254d:
	vmovd xmm2, edi
	lea r13d, [rbx + 1]
	vmovd xmm1, r10d
	xor r10d, r10d
	vpxor xmm4, xmm4, xmm4
	vpxor xmm5, xmm5, xmm5
	mov r8d, r13d
	and r8d, 536870880
	vpbroadcastd ymm2, xmm2
	lea edx, [8*r8]
	lea rsi, [r14 + r8]
	sub edi, edx
	vpaddd ymm3, ymm12, ymm2
	vpxor xmm2, xmm2, xmm2
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L102590:
	vpbroadcastd ymm6, dword ptr [rip + mp3_int_aedb40]
	vpmovzxbd ymm10, qword ptr [r14 + r10 + 8]
	vpbroadcastd ymm7, dword ptr [rip + mp3_int_aedc80]
	vpbroadcastd ymm8, dword ptr [rip + mp3_int_aedae8]
	vpmovzxbd ymm9, qword ptr [r14 + r10]
	vpaddd ymm6, ymm3, ymm6
	vpaddd ymm7, ymm3, ymm7
	vpaddd ymm8, ymm8, ymm3
	vpsllvd ymm6, ymm10, ymm6
	vpor ymm2, ymm6, ymm2
	vpmovzxbd ymm6, qword ptr [r14 + r10 + 16]
	vpsllvd ymm6, ymm6, ymm7
	vpbroadcastd ymm7, dword ptr [rip + mp3_int_aedbc0]
	vpor ymm4, ymm6, ymm4
	vpmovzxbd ymm6, qword ptr [r14 + r10 + 24]
	add r10, 32
	vpsllvd ymm6, ymm6, ymm8
	vpsllvd ymm8, ymm9, ymm3
	vpaddd ymm3, ymm3, ymm7
	vpor ymm5, ymm6, ymm5
	vpor ymm1, ymm8, ymm1
	cmp r8, r10
	jne .L102590
	vpor ymm1, ymm2, ymm1
	vmovdqa xmm8, xmmword ptr [rip + mp3_block_ab67b0]
	vmovdqa ymm9, ymmword ptr [rip + mp3_block_ae8ae0]
	vmovdqa ymm10, ymmword ptr [rip + mp3_block_aec100]
	vmovdqa xmm7, xmmword ptr [rip + mp3_block_ab6790]
	vpor ymm1, ymm4, ymm1
	vpor ymm1, ymm5, ymm1
	vextracti128 xmm2, ymm1, 1
	vpor xmm1, xmm1, xmm2
	vpshufd xmm2, xmm1, 238
	vpor xmm1, xmm1, xmm2
	vpshufd xmm2, xmm1, 85
	vpor xmm1, xmm1, xmm2
	vmovd r10d, xmm1
	cmp r8d, r13d
	lea r13, [rip + mp3_data_34827e0]
	je .L10268b
.L102665:
	mov r8d, edi
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L102670:
	movzx edx, byte ptr [rsi]
	lea edi, [r8 - 8]
	inc rsi
	shlx edx, edx, r8d
	or r10d, edx
	cmp r8d, 7
	mov r8d, edi
	ja .L102670
.L10268b:
	lea r14, [r14 + rbx + 1]
.L102690:
	mov edx, dword ptr [rsp + 40]
	shrx esi, r15d, edx
	add esi, 15
	cmp esi, 128
	jg .L1026b0
	movsxd rdx, esi
	vmovss xmm1, dword ptr [r13 + 4*rdx + 64]
	jmp .L102719
.L1026b0:
	xor r8d, r8d
	cmp esi, 1024
	lea edx, [8*rsi]
	cmovae edx, esi
	setb r8b
	lea ebx, [rdx + rdx]
	mov r15d, edx
	and ebx, 64
	and r15d, 63
	sub r15d, ebx
	vcvtsi2ss xmm1, xmm15, r15d
	mov r15d, edx
	and r15d, 2147483584
	add r15d, ebx
	add ebx, edx
	lea rdx, [rip + mp3_data_aeea50]
	vcvtsi2ss xmm2, xmm15, r15d
	shr ebx, 6
	vdivss xmm1, xmm1, xmm2
	vmovaps xmm2, xmm13
	vfmadd213ss xmm2, xmm1, xmm14
	vfmadd213ss xmm2, xmm1, xmm15
	vmulss xmm1, xmm2, dword ptr [r13 + 4*rbx + 64]
	vmulss xmm1, xmm1, dword ptr [rdx + 4*r8]
.L102719:
	mov edx, r10d
	vmulss xmm1, xmm0, xmm1
	sar edx, 31
	or edx, 1
	vcvtsi2ss xmm2, xmm15, edx
	vmulss xmm1, xmm1, xmm2
.L10272e:
	xor edx, edx
	test esi, esi
	mov esi, 1028
	vmovss dword ptr [rax], xmm1
	setne dl
	bextr esi, ecx, esi
	shlx r10d, r10d, edx
	add edi, edx
	cmp esi, 15
	jne .L102780
	shlx ecx, r10d, r12d
	add edi, r12d
	js .L1028cf
	mov ebx, edi
	shr ebx, 3
	cmp edi, 248
	jae .L10279d
	mov rsi, r14
	jmp .L1028ad
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L102780:
	mov ecx, r10d
	shr ecx, 27
	and ecx, -16
	or ecx, esi
	xor ecx, 16
	vmulss xmm1, xmm0, dword ptr [r13 + 4*rcx]
	mov ecx, r10d
	jmp .L10296e
.L10279d:
	vmovd xmm2, edi
	lea r8d, [rbx + 1]
	vmovd xmm1, ecx
	xor ecx, ecx
	vpxor xmm4, xmm4, xmm4
	vpxor xmm5, xmm5, xmm5
	mov r15d, r8d
	and r15d, 536870880
	vpbroadcastd ymm2, xmm2
	lea edx, [8*r15]
	lea rsi, [r14 + r15]
	sub edi, edx
	vpaddd ymm3, ymm12, ymm2
	vpxor xmm2, xmm2, xmm2
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1027e0:
	vpbroadcastd ymm6, dword ptr [rip + mp3_int_aedb40]
	vpmovzxbd ymm10, qword ptr [r14 + rcx + 8]
	vpbroadcastd ymm7, dword ptr [rip + mp3_int_aedc80]
	vpbroadcastd ymm8, dword ptr [rip + mp3_int_aedae8]
	vpmovzxbd ymm9, qword ptr [r14 + rcx]
	vpaddd ymm6, ymm3, ymm6
	vpaddd ymm7, ymm3, ymm7
	vpaddd ymm8, ymm8, ymm3
	vpsllvd ymm6, ymm10, ymm6
	vpor ymm2, ymm6, ymm2
	vpmovzxbd ymm6, qword ptr [r14 + rcx + 16]
	vpsllvd ymm6, ymm6, ymm7
	vpbroadcastd ymm7, dword ptr [rip + mp3_int_aedbc0]
	vpor ymm4, ymm6, ymm4
	vpmovzxbd ymm6, qword ptr [r14 + rcx + 24]
	add rcx, 32
	vpsllvd ymm6, ymm6, ymm8
	vpsllvd ymm8, ymm9, ymm3
	vpaddd ymm3, ymm3, ymm7
	vpor ymm5, ymm6, ymm5
	vpor ymm1, ymm8, ymm1
	cmp r15, rcx
	jne .L1027e0
	vpor ymm1, ymm2, ymm1
	vmovdqa xmm8, xmmword ptr [rip + mp3_block_ab67b0]
	vmovdqa ymm9, ymmword ptr [rip + mp3_block_ae8ae0]
	vmovdqa ymm10, ymmword ptr [rip + mp3_block_aec100]
	vmovdqa xmm7, xmmword ptr [rip + mp3_block_ab6790]
	vpor ymm1, ymm4, ymm1
	vpor ymm1, ymm5, ymm1
	vextracti128 xmm2, ymm1, 1
	vpor xmm1, xmm1, xmm2
	vpshufd xmm2, xmm1, 238
	vpor xmm1, xmm1, xmm2
	vpshufd xmm2, xmm1, 85
	vpor xmm1, xmm1, xmm2
	vmovd ecx, xmm1
	cmp r15d, r8d
	je .L1028ca
.L1028ad:
	mov r8d, edi
.L1028b0:
	movzx edx, byte ptr [rsi]
	lea edi, [r8 - 8]
	inc rsi
	shlx edx, edx, r8d
	or ecx, edx
	cmp r8d, 7
	mov r8d, edi
	ja .L1028b0
.L1028ca:
	lea r14, [r14 + rbx + 1]
.L1028cf:
	mov edx, dword ptr [rsp + 40]
	shrx esi, r10d, edx
	add esi, 15
	cmp esi, 129
	jge .L1028f0
	movsxd rdx, esi
	vmovss xmm1, dword ptr [r13 + 4*rdx + 64]
	jmp .L10295a
	nop
.L1028f0:
	xor r8d, r8d
	cmp esi, 1024
	lea edx, [8*rsi]
	cmovae edx, esi
	setb r8b
	lea r10d, [rdx + rdx]
	mov ebx, edx
	mov r15d, edx
	and r10d, 64
	and ebx, 63
	and r15d, 2147483584
	sub ebx, r10d
	add r15d, r10d
	add r10d, edx
	lea rdx, [rip + mp3_data_aeea50]
	vcvtsi2ss xmm1, xmm15, ebx
	vcvtsi2ss xmm2, xmm15, r15d
	shr r10d, 6
	vdivss xmm1, xmm1, xmm2
	vmovaps xmm2, xmm13
	vfmadd213ss xmm2, xmm1, xmm14
	vfmadd213ss xmm2, xmm1, xmm15
	vmulss xmm1, xmm2, dword ptr [r13 + 4*r10 + 64]
	vmulss xmm1, xmm1, dword ptr [rdx + 4*r8]
.L10295a:
	mov edx, ecx
	vmulss xmm1, xmm0, xmm1
	sar edx, 31
	or edx, 1
	vcvtsi2ss xmm2, xmm15, edx
	vmulss xmm1, xmm1, xmm2
.L10296e:
	xor edx, edx
	test esi, esi
	mov r10d, edi
	vmovss dword ptr [rax + 4], xmm1
	setne dl
	shlx r15d, ecx, edx
	add r10d, edx
	js .L1024a5
	mov ecx, r10d
	shr ecx, 3
	cmp r10d, 248
	jae .L1029b0
	mov rsi, r14
	jmp .L102ac2
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1029b0:
	vmovd xmm2, r10d
	lea edi, [rcx + 1]
	vmovd xmm1, r15d
	xor ebx, ebx
	vpxor xmm4, xmm4, xmm4
	vpxor xmm5, xmm5, xmm5
	mov r8d, edi
	and r8d, 536870880
	vpbroadcastd ymm2, xmm2
	lea edx, [8*r8]
	lea rsi, [r14 + r8]
	sub r10d, edx
	vpaddd ymm3, ymm12, ymm2
	vpxor xmm2, xmm2, xmm2
	nop dword ptr [rax]
.L1029f0:
	vpbroadcastd ymm6, dword ptr [rip + mp3_int_aedb40]
	vpmovzxbd ymm10, qword ptr [r14 + rbx + 8]
	vpbroadcastd ymm7, dword ptr [rip + mp3_int_aedc80]
	vpbroadcastd ymm8, dword ptr [rip + mp3_int_aedae8]
	vpmovzxbd ymm9, qword ptr [r14 + rbx]
	vpaddd ymm6, ymm3, ymm6
	vpaddd ymm7, ymm3, ymm7
	vpaddd ymm8, ymm8, ymm3
	vpsllvd ymm6, ymm10, ymm6
	vpor ymm2, ymm6, ymm2
	vpmovzxbd ymm6, qword ptr [r14 + rbx + 16]
	vpsllvd ymm6, ymm6, ymm7
	vpbroadcastd ymm7, dword ptr [rip + mp3_int_aedbc0]
	vpor ymm4, ymm6, ymm4
	vpmovzxbd ymm6, qword ptr [r14 + rbx + 24]
	add rbx, 32
	vpsllvd ymm6, ymm6, ymm8
	vpsllvd ymm8, ymm9, ymm3
	vpaddd ymm3, ymm3, ymm7
	vpor ymm5, ymm6, ymm5
	vpor ymm1, ymm8, ymm1
	cmp r8, rbx
	jne .L1029f0
	vpor ymm1, ymm2, ymm1
	vmovdqa xmm8, xmmword ptr [rip + mp3_block_ab67b0]
	vmovdqa ymm9, ymmword ptr [rip + mp3_block_ae8ae0]
	vmovdqa ymm10, ymmword ptr [rip + mp3_block_aec100]
	vmovdqa xmm7, xmmword ptr [rip + mp3_block_ab6790]
	vpor ymm1, ymm4, ymm1
	vpor ymm1, ymm5, ymm1
	vextracti128 xmm2, ymm1, 1
	vpor xmm1, xmm1, xmm2
	vpshufd xmm2, xmm1, 238
	vpor xmm1, xmm1, xmm2
	vpshufd xmm2, xmm1, 85
	vpor xmm1, xmm1, xmm2
	vmovd r15d, xmm1
	cmp r8d, edi
	je .L1024a0
.L102ac2:
	mov edi, r10d
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L102ad0:
	movzx edx, byte ptr [rsi]
	lea r10d, [rdi - 8]
	inc rsi
	shlx edx, edx, edi
	or r15d, edx
	cmp edi, 7
	mov edi, r10d
	ja .L102ad0
	jmp .L1024a0
	nop
.L102af0:
	mov ecx, dword ptr [rsp + 64]
	inc qword ptr [rsp + 48]
	add qword ptr [rsp + 56], 4
	sub dword ptr [rsp + 32], ecx
	jle .L102150
	mov rcx, qword ptr [rsp + 128]
	test ecx, ecx
	lea ecx, [rcx - 1]
	mov qword ptr [rsp + 128], rcx
	jg .L102470
	jmp .L102150
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L102b30:
	mov edx, 1
	sub edx, dword ptr [rsp + 32]
	mov r11, qword ptr [rsp + 24]
	mov r12, qword ptr [rsp + 104]
	jmp .L102b63
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L102b50:
	mov rcx, qword ptr [rsp + 88]
	vxorps xmm0, xmm0, xmm0
	mov edx, 1
	mov qword ptr [rsp + 56], rcx
.L102b63:
	mov rcx, qword ptr [rsp + 112]
	lea r8, [rip + mp3_data_ab9390]
	cmp byte ptr [rcx + 30], 0
	lea rcx, [rip + mp3_data_3482780]
	cmove r8, rcx
	jmp .L102bb9
.L102b80:
	vmovdqa xmm8, xmmword ptr [rip + mp3_block_ab67b0]
	vmovdqa ymm9, ymmword ptr [rip + mp3_block_ae8ae0]
	vmovdqa ymm10, ymmword ptr [rip + mp3_block_aec100]
	vmovdqa xmm7, xmmword ptr [rip + mp3_block_ab6790]
.L102ba0:
	mov r11, qword ptr [rsp + 24]
	and r10d, 2147483655
	lea r14, [r14 + rcx + 1]
	add r10d, -8
.L102bb5:
	add rax, 16
.L102bb9:
	mov ecx, r15d
	shr ecx, 28
	movzx ecx, byte ptr [r8 + rcx]
	test cl, 8
	jne .L102be6
	mov esi, ecx
	and cl, 3
	mov edi, r15d
	shl edi, 4
	neg cl
	shr esi, 3
	shrx ecx, edi, ecx
	add rcx, rsi
	movzx ecx, byte ptr [r8 + rcx]
.L102be6:
	mov rdi, r14
	sub rdi, qword ptr [rsp + 248]
	mov esi, ecx
	and esi, 7
	add r10d, esi
	movsxd r9, r10d
	lea rdi, [r9 + 8*rdi - 24]
	cmp rdi, r12
	jg .L101830
	dec edx
	jne .L102c35
	mov rdx, qword ptr [rsp + 48]
	movzx edx, byte ptr [rdx]
	shr edx
	je .L101830
	mov rdi, qword ptr [rsp + 56]
	inc qword ptr [rsp + 48]
	vmovss xmm0, dword ptr [rdi]
	add rdi, 4
	mov qword ptr [rsp + 56], rdi
.L102c35:
	shlx r15d, r15d, esi
	cmp ecx, 128
	jae .L102c70
	test cl, 64
	jne .L102c9c
.L102c47:
	dec edx
	je .L102cd0
	test cl, 32
	jne .L102d00
.L102c58:
	test cl, 16
	jne .L102d31
.L102c61:
	test r10d, r10d
	jns .L102d61
	jmp .L102bb5
	nop
.L102c70:
	test r15d, r15d
	js .L102c80
	vmovaps xmm1, xmm0
	jmp .L102c8d
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L102c80:
	vbroadcastss xmm1, dword ptr [rip + int_aede0c]
	vxorps xmm1, xmm0, xmm1
.L102c8d:
	add r15d, r15d
	inc r10d
	vmovss dword ptr [rax], xmm1
	test cl, 64
	je .L102c47
.L102c9c:
	test r15d, r15d
	js .L102cb0
	vmovaps xmm1, xmm0
	jmp .L102cbd
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L102cb0:
	vbroadcastss xmm1, dword ptr [rip + int_aede0c]
	vxorps xmm1, xmm0, xmm1
.L102cbd:
	add r15d, r15d
	inc r10d
	vmovss dword ptr [rax + 4], xmm1
	dec edx
	.byte 0x0f,0x85,0x7f,0xff,0xff,0xff
.L102cd0:
	mov rdx, qword ptr [rsp + 48]
	movzx edx, byte ptr [rdx]
	shr edx
	je .L101830
	mov rsi, qword ptr [rsp + 56]
	inc qword ptr [rsp + 48]
	vmovss xmm0, dword ptr [rsi]
	add rsi, 4
	mov qword ptr [rsp + 56], rsi
	test cl, 32
	je .L102c58
.L102d00:
	test r15d, r15d
	js .L102d10
	vmovaps xmm1, xmm0
	jmp .L102d1d
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L102d10:
	vbroadcastss xmm1, dword ptr [rip + int_aede0c]
	vxorps xmm1, xmm0, xmm1
.L102d1d:
	add r15d, r15d
	inc r10d
	vmovss dword ptr [rax + 8], xmm1
	test cl, 16
	je .L102c61
.L102d31:
	test r15d, r15d
	js .L102d40
	vmovaps xmm1, xmm0
	jmp .L102d4d
	.byte 0x0f,0x1f,0x40,0x00
.L102d40:
	vbroadcastss xmm1, dword ptr [rip + int_aede0c]
	vxorps xmm1, xmm0, xmm1
.L102d4d:
	add r15d, r15d
	inc r10d
	vmovss dword ptr [rax + 12], xmm1
	test r10d, r10d
	js .L102bb5
.L102d61:
	mov ecx, r10d
	shr ecx, 3
	cmp r10d, 24
	jae .L102d80
	mov r11d, r10d
	mov rbx, r14
	jmp .L102f40
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L102d80:
	lea edi, [rcx + 1]
	cmp r10d, 248
	jae .L102d97
	xor r9d, r9d
	mov esi, r10d
	jmp .L102ebc
.L102d97:
	vmovd xmm2, r10d
	mov r9d, edi
	vmovd xmm1, r15d
	mov esi, r10d
	vpxor xmm4, xmm4, xmm4
	vpxor xmm5, xmm5, xmm5
	and r9d, 536870880
	lea r11d, [8*r9]
	vpbroadcastd ymm2, xmm2
	sub esi, r11d
	xor r11d, r11d
	vpaddd ymm3, ymm12, ymm2
	vpxor xmm2, xmm2, xmm2
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L102de0:
	vpbroadcastd ymm6, dword ptr [rip + mp3_int_aedb40]
	vpmovzxbd ymm10, qword ptr [r14 + r11 + 8]
	vpbroadcastd ymm7, dword ptr [rip + mp3_int_aedc80]
	vpbroadcastd ymm8, dword ptr [rip + mp3_int_aedae8]
	vpmovzxbd ymm9, qword ptr [r14 + r11]
	vpaddd ymm6, ymm3, ymm6
	vpaddd ymm7, ymm3, ymm7
	vpaddd ymm8, ymm8, ymm3
	vpsllvd ymm6, ymm10, ymm6
	vpor ymm2, ymm6, ymm2
	vpmovzxbd ymm6, qword ptr [r14 + r11 + 16]
	vpsllvd ymm6, ymm6, ymm7
	vpbroadcastd ymm7, dword ptr [rip + mp3_int_aedbc0]
	vpor ymm4, ymm6, ymm4
	vpmovzxbd ymm6, qword ptr [r14 + r11 + 24]
	add r11, 32
	vpsllvd ymm6, ymm6, ymm8
	vpsllvd ymm8, ymm9, ymm3
	vpaddd ymm3, ymm3, ymm7
	vpor ymm5, ymm6, ymm5
	vpor ymm1, ymm8, ymm1
	cmp r9, r11
	jne .L102de0
	vpor ymm1, ymm2, ymm1
	vpor ymm1, ymm4, ymm1
	vpor ymm1, ymm5, ymm1
	vextracti128 xmm2, ymm1, 1
	vpor xmm1, xmm1, xmm2
	vpshufd xmm2, xmm1, 238
	vpor xmm1, xmm1, xmm2
	vpshufd xmm2, xmm1, 85
	vpor xmm1, xmm1, xmm2
	vmovd r15d, xmm1
	cmp r9d, edi
	je .L102b80
	vmovdqa xmm8, xmmword ptr [rip + mp3_block_ab67b0]
	vmovdqa ymm9, ymmword ptr [rip + mp3_block_ae8ae0]
	vmovdqa ymm10, ymmword ptr [rip + mp3_block_aec100]
	vmovdqa xmm7, xmmword ptr [rip + mp3_block_ab6790]
	test dil, 28
	je .L102f60
.L102ebc:
	vmovd xmm2, esi
	mov r12d, edi
	vmovd xmm1, r15d
	mov r11d, r10d
	and r12d, 536870908
	lea ebx, [8*r12]
	vpbroadcastd xmm2, xmm2
	vpaddd xmm2, xmm2, xmmword ptr [rip + mp3_block_ab8390]
	sub r11d, ebx
	lea rbx, [r14 + r12]
	.byte 0x66,0x90
.L102ef0:
	vpmovzxbd xmm3, dword ptr [r14 + r9]
	add r9, 4
	vpsllvd xmm3, xmm3, xmm2
	vpaddd xmm2, xmm11, xmm2
	vpor xmm1, xmm3, xmm1
	cmp r12, r9
	jne .L102ef0
	vpshufd xmm2, xmm1, 238
	vpor xmm1, xmm1, xmm2
	vpshufd xmm2, xmm1, 85
	vpor xmm1, xmm1, xmm2
	vmovd r15d, xmm1
	cmp r12d, edi
	mov r12, qword ptr [rsp + 104]
	je .L102ba0
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L102f40:
	movzx esi, byte ptr [rbx]
	lea edi, [r11 - 8]
	inc rbx
	shlx esi, esi, r11d
	or r15d, esi
	cmp r11d, 7
	mov r11d, edi
	ja .L102f40
	jmp .L102ba0
.L102f60:
	lea esi, [8*r9]
	mov r11d, r10d
	add r9, r14
	sub r11d, esi
	mov rbx, r9
	jmp .L102f40
.L102f76:
	lea r10, [r9 + 2*r9]
	jmp .L101fd3
.L102f7f:
	movzx eax, byte ptr [r11 + 6155]
	mov r15d, 2863311531
	test al, 16
	jne .L102fe7
	mov rcx, qword ptr [rsp + 184]
	and eax, -32
	cmp eax, 96
	jne .L1035e2
	mov rax, -4
	.byte 0x0f,0x1f,0x40,0x00
.L102fb0:
	vmovups xmm0, xmmword ptr [rcx + 4*rax - 2288]
	vmovups xmm1, xmmword ptr [rcx + 4*rax + 16]
	vaddps xmm2, xmm0, xmm1
	vsubps xmm0, xmm0, xmm1
	vmovups xmmword ptr [rcx + 4*rax - 2288], xmm2
	vmovups xmmword ptr [rcx + 4*rax + 16], xmm0
	add rax, 4
	cmp rax, 569
	jb .L102fb0
	jmp .L1035e2
.L102fe7:
	movzx eax, byte ptr [r8 + 18]
	movzx esi, byte ptr [r8 + 17]
	mov rdi, qword ptr [r8]
	xor ecx, ecx
	vpxor xmm1, xmm1, xmm1
	mov dword ptr [rsp + 392], 4294967295
	mov qword ptr [rsp + 384], -1
	test eax, eax
	setne dl
	add eax, esi
	je .L1030a5
	mov r10, qword ptr [rsp + 184]
	mov r8d, eax
	xor r9d, r9d
	jmp .L103058
	.byte 0x66,0x90
.L103030:
	mov rbx, r9
	mov r14d, r9d
	imul rbx, r15
	shr rbx, 33
	lea ebx, [rbx + 2*rbx]
	sub r14d, ebx
	mov dword ptr [rsp + 4*r14 + 384], r9d
.L10304c:
	lea r10, [r10 + 4*r11]
	inc r9
	cmp r9, r8
	je .L1030a5
.L103058:
	movzx r11d, byte ptr [rdi + r9]
	test r11, r11
	je .L1030a0
	xor ebx, ebx
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L103070:
	vmovss xmm0, dword ptr [r10 + 4*rbx]
	vucomiss xmm0, xmm1
	jne .L103030
	jp .L103030
	vmovss xmm0, dword ptr [r10 + 4*rbx + 4]
	vucomiss xmm0, xmm1
	jne .L103030
	jp .L103030
	add rbx, 2
	cmp rbx, r11
	jb .L103070
	jmp .L10304c
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1030a0:
	xor r11d, r11d
	jmp .L10304c
.L1030a5:
	test esi, esi
	je .L1030e0
	mov esi, dword ptr [rsp + 384]
	mov edi, dword ptr [rsp + 388]
	mov r8d, dword ptr [rsp + 392]
	cmp esi, edi
	cmovg edi, esi
	cmp edi, r8d
	cmovle edi, r8d
	mov dword ptr [rsp + 392], edi
	mov dword ptr [rsp + 388], edi
	mov dword ptr [rsp + 384], edi
.L1030e0:
	mov cl, dl
	mov edx, eax
	mov r11, qword ptr [rsp + 24]
	mov r9, qword ptr [rsp + 80]
	lea edi, [rcx + rcx + 1]
	sub edx, edi
	mov ecx, edi
	add edi, edi
	movsxd rdx, edx
	add rdx, qword ptr [rsp + 240]
	sub eax, edi
	xor edi, edi
	mov rsi, rdx
	sub rsi, rcx
	neg rcx
	jmp .L103134
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L103120:
	movzx r8d, byte ptr [rsi + rdi]
.L103125:
	mov byte ptr [rdx + rdi], r8b
	inc rdi
	mov r10, rcx
	add r10, rdi
	je .L103158
.L103134:
	lea r8d, [rax + rdi]
	cmp dword ptr [rsp + 4*rdi + 384], r8d
	jl .L103120
	movzx r8d, byte ptr [r11 + 6153]
	shl r8b, 4
	sar r8b, 7
	and r8b, 3
	jmp .L103125
.L103158:
	mov rax, qword ptr [r9]
	movzx esi, byte ptr [r11 + 6153]
	mov edx, 7
	mov ecx, 64
	movzx r9d, byte ptr [rax]
	test sil, 8
	cmove edx, ecx
	test r9b, r9b
	je .L1035dd
	mov rcx, qword ptr [rsp + 80]
	mov r8, qword ptr [rsp + 96]
	xor edi, edi
	mov qword ptr [rsp + 40], rax
	movzx ecx, word ptr [rcx + 44]
	and ecx, 1
	mov dword ptr [rsp + 48], ecx
	jmp .L1031be
	nop
.L1031a0:
	movzx r9d, byte ptr [rax + rdi]
	inc edi
	mov r11, qword ptr [rsp + 24]
	lea r8, [r8 + 4*r9]
	movzx r9d, byte ptr [rax + rdi]
	test r9b, r9b
	je .L1035dd
.L1031be:
	mov r10d, edi
	mov ebx, edi
	imul r10, r15
	shr r10, 33
	lea r10d, [r10 + 2*r10]
	sub ebx, r10d
	mov r10, r11
	movzx r11d, byte ptr [r11 + 6155]
	cmp edi, dword ptr [rsp + 4*rbx + 384]
	jle .L103290
	movzx ebx, byte ptr [r10 + rdi + 22887]
	cmp edx, ebx
	jbe .L103290
	xor r10d, r10d
	test r11b, 32
	sete r11b
	test sil, 8
	jne .L103310
	mov ecx, dword ptr [rsp + 48]
	lea r14d, [rbx + 1]
	mov eax, esi
	vmovaps xmm1, xmm15
	lea rsi, [rip + mp3_data_ab7500]
	shr r14d
	shlx r14d, r14d, ecx
	mov ecx, 1073741824
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L103240:
	cmp r14d, 120
	mov r15d, 120
	cmovb r15d, r14d
	mov r13d, r15d
	mov r12d, r15d
	shr r13d, 2
	and r12d, 3
	sub r14d, r15d
	shrx r13d, ecx, r13d
	vxorps xmm12, xmm12, xmm12
	vcvtsi2ss xmm0, xmm12, r13d
	vmulss xmm0, xmm0, dword ptr [rsi + 4*r12]
	vmulss xmm1, xmm1, xmm0
	jg .L103240
	test bl, 1
	jne .L103324
	vmovaps xmm0, xmm15
	jmp .L10332c
	.byte 0x0f,0x1f,0x40,0x00
.L103290:
	test r11b, 32
	je .L1031a0
	movzx r9d, r9b
	xor r10d, r10d
	cmp r9b, 4
	jb .L1032e1
	lea r11d, [r9 - 3]
	xor r10d, r10d
	.byte 0x66,0x90
.L1032b0:
	vmovups xmm0, xmmword ptr [r8 + 4*r10]
	vmovups xmm1, xmmword ptr [r8 + 4*r10 + 2304]
	vaddps xmm2, xmm0, xmm1
	vsubps xmm0, xmm0, xmm1
	vmovups xmmword ptr [r8 + 4*r10], xmm2
	vmovups xmmword ptr [r8 + 4*r10 + 2304], xmm0
	add r10, 4
	cmp r10, r11
	jb .L1032b0
.L1032e1:
	cmp r10d, r9d
	jae .L1031a0
	mov ebx, r10d
	mov r10, r9
	sub r10, rbx
	cmp r10, 4
	jae .L1034ab
	mov r14, rbx
	jmp .L1035a0
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L103310:
	lea rcx, [rip + mp3_data_3482a30]
	vmovss xmm0, dword ptr [rcx + 8*rbx]
	vmovss xmm1, dword ptr [rcx + 8*rbx + 4]
	jmp .L103340
.L103324:
	vmovaps xmm0, xmm1
	vmovaps xmm1, xmm15
.L10332c:
	mov esi, eax
	mov rax, qword ptr [rsp + 40]
	lea r13, [rip + mp3_data_34827e0]
	mov r15d, 2863311531
.L103340:
	mov r10b, r11b
	lea rcx, [rip + mp3_data_aeea58]
	vmovss xmm2, dword ptr [rcx + 4*r10]
	movzx r10d, r9b
	vmulss xmm0, xmm2, xmm0
	vmulss xmm1, xmm2, xmm1
	cmp r9b, 4
	jae .L103370
	xor r9d, r9d
	jmp .L103480
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L103370:
	cmp r9b, 32
	jae .L10337e
	xor r9d, r9d
	jmp .L10343a
.L10337e:
	mov r11d, r10d
	mov r9d, r10d
	vbroadcastss ymm2, xmm0
	vbroadcastss ymm3, xmm1
	xor ebx, ebx
	shr r11d, 5
	and r9d, -32
	shl r11d, 7
	.byte 0x0f,0x1f,0x40,0x00
.L1033a0:
	vmovups ymm4, ymmword ptr [r8 + rbx]
	vmovups ymm5, ymmword ptr [r8 + rbx + 32]
	vmovups ymm6, ymmword ptr [r8 + rbx + 64]
	vmovups ymm7, ymmword ptr [r8 + rbx + 96]
	vmulps ymm8, ymm3, ymm4
	vmulps ymm9, ymm3, ymm5
	vmulps ymm10, ymm3, ymm6
	vmulps ymm11, ymm3, ymm7
	vmulps ymm4, ymm2, ymm4
	vmulps ymm5, ymm2, ymm5
	vmulps ymm6, ymm2, ymm6
	vmulps ymm7, ymm2, ymm7
	vmovups ymmword ptr [r8 + rbx + 2304], ymm8
	vmovups ymmword ptr [r8 + rbx + 2336], ymm9
	vmovups ymmword ptr [r8 + rbx + 2368], ymm10
	vmovups ymmword ptr [r8 + rbx + 2400], ymm11
	vmovups ymmword ptr [r8 + rbx], ymm4
	vmovups ymmword ptr [r8 + rbx + 32], ymm5
	vmovups ymmword ptr [r8 + rbx + 64], ymm6
	vmovups ymmword ptr [r8 + rbx + 96], ymm7
	sub rbx, -128
	cmp r11, rbx
	jne .L1033a0
	cmp r9d, r10d
	je .L1031a0
	test r10b, 28
	je .L103480
.L10343a:
	mov r11, r9
	mov r9d, r10d
	vbroadcastss xmm2, xmm0
	vbroadcastss xmm3, xmm1
	and r9d, -4
	.byte 0x66,0x90
.L103450:
	vmovups xmm4, xmmword ptr [r8 + 4*r11]
	vmulps xmm5, xmm3, xmm4
	vmulps xmm4, xmm2, xmm4
	vmovups xmmword ptr [r8 + 4*r11 + 2304], xmm5
	vmovups xmmword ptr [r8 + 4*r11], xmm4
	add r11, 4
	cmp r9, r11
	jne .L103450
	cmp r9d, r10d
	je .L1031a0
.L103480:
	vmovss xmm2, dword ptr [r8 + 4*r9]
	vmulss xmm3, xmm1, xmm2
	vmulss xmm2, xmm0, xmm2
	vmovss dword ptr [r8 + 4*r9 + 2304], xmm3
	vmovss dword ptr [r8 + 4*r9], xmm2
	inc r9
	cmp r10, r9
	jne .L103480
	jmp .L1031a0
.L1034ab:
	cmp r10, 16
	jae .L1034b9
	xor r11d, r11d
	jmp .L103544
.L1034b9:
	mov r11, r10
	lea r14, [r8 + 4*rbx + 2336]
	xor r15d, r15d
	and r11, -16
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L1034d0:
	vmovups ymm0, ymmword ptr [r14 + 4*r15 - 2336]
	vmovups ymm2, ymmword ptr [r14 + 4*r15 - 32]
	vmovups ymm1, ymmword ptr [r14 + 4*r15 - 2304]
	vmovups ymm3, ymmword ptr [r14 + 4*r15]
	vaddps ymm4, ymm0, ymm2
	vaddps ymm5, ymm1, ymm3
	vsubps ymm0, ymm0, ymm2
	vsubps ymm1, ymm1, ymm3
	vmovups ymmword ptr [r14 + 4*r15 - 2336], ymm4
	vmovups ymmword ptr [r14 + 4*r15 - 2304], ymm5
	vmovups ymmword ptr [r14 + 4*r15 - 32], ymm0
	vmovups ymmword ptr [r14 + 4*r15], ymm1
	add r15, 16
	cmp r11, r15
	jne .L1034d0
	mov r15d, 2863311531
	cmp r10, r11
	je .L1031a0
	test r10b, 12
	je .L1035d5
.L103544:
	mov r15, r10
	and r15, -4
	lea r14, [r15 + rbx]
	lea rbx, [r8 + 4*rbx]
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L103560:
	vmovups xmm0, xmmword ptr [rbx + 4*r11]
	vmovups xmm1, xmmword ptr [rbx + 4*r11 + 2304]
	vaddps xmm2, xmm0, xmm1
	vsubps xmm0, xmm0, xmm1
	vmovups xmmword ptr [rbx + 4*r11], xmm2
	vmovups xmmword ptr [rbx + 4*r11 + 2304], xmm0
	add r11, 4
	cmp r15, r11
	jne .L103560
	cmp r10, r15
	mov r15d, 2863311531
	je .L1031a0
.L1035a0:
	vmovss xmm0, dword ptr [r8 + 4*r14]
	vmovss xmm1, dword ptr [r8 + 4*r14 + 2304]
	vaddss xmm2, xmm0, xmm1
	vsubss xmm0, xmm0, xmm1
	vmovss dword ptr [r8 + 4*r14], xmm2
	vmovss dword ptr [r8 + 4*r14 + 2304], xmm0
	inc r14
	cmp r9, r14
	jne .L1035a0
	jmp .L1031a0
.L1035d5:
	add r11, rbx
	mov r14, r11
	jmp .L1035a0
.L1035dd:
	mov r8, qword ptr [rsp + 80]
.L1035e2:
	cmp dword ptr [rsp + 168], 0
	jle .L101710
	xor ebx, ebx
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L103600:
	movzx edi, byte ptr [r8 + 16]
	movzx ecx, byte ptr [r11 + 6154]
	xor eax, eax
	mov edx, 514
	mov esi, 259
	mov qword ptr [rsp + 80], r8
	mov qword ptr [rsp + 120], rbx
	test dil, dil
	setne al
	bextr ecx, ecx, edx
	movzx edx, byte ptr [r11 + 6153]
	add eax, eax
	bextr esi, edx, esi
	bt edx, 4
	adc esi, 0
	lea edx, [rsi + 2*rsi]
	add edx, ecx
	cmp edx, 2
	sete cl
	cmp byte ptr [r8 + 18], 0
	shlx r12d, eax, ecx
	je .L103720
	lea eax, [8*r12]
	mov byte ptr [rsp + 40], dil
	lea r14, [rbx + 8*rbx]
	movzx ecx, byte ptr [r8 + 17]
	lea edi, [rax + 8*rax]
	mov rax, qword ptr [r8]
	mov r15, r14
	shl r15, 8
	add r15, qword ptr [rsp + 96]
	movzx r9d, byte ptr [rax + rcx]
	add rdi, r15
	test r9b, r9b
	je .L103760
	add rax, rcx
	mov rcx, qword ptr [rsp + 160]
	mov rsi, rdi
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1036b0:
	movzx r9d, r9b
	xor r11d, r11d
	mov rdx, rcx
	lea r8, [rsi + 8*r9]
	lea r10, [rsi + 4*r9]
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1036d0:
	vmovss xmm0, dword ptr [rsi + 4*r11]
	add rdx, 12
	vmovss dword ptr [rcx], xmm0
	vmovss xmm0, dword ptr [r10 + 4*r11]
	inc r11
	vmovss dword ptr [rcx + 4], xmm0
	vmovss xmm0, dword ptr [r8]
	add r8, 4
	vmovss dword ptr [rcx + 8], xmm0
	add rcx, 12
	cmp r9d, r11d
	jne .L1036d0
	movzx r9d, byte ptr [rax + 3]
	add rax, 3
	mov rsi, r8
	test r9b, r9b
	jne .L1036b0
	jmp .L103768
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L103720:
	vmovaps xmm5, xmmword ptr [rip + mp3_block_ab6eb0]
	vmovaps xmm6, xmmword ptr [rip + mp3_block_ab70c0]
	vmovaps xmm7, xmmword ptr [rip + mp3_block_ab7d10]
	vmovaps xmm8, xmmword ptr [rip + mp3_block_ab70d0]
	mov rdx, qword ptr [rsp + 96]
	lea r15, [rbx + 8*rbx]
	mov eax, 31
	shl r15, 8
	add r15, rdx
	jmp .L1037be
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L103760:
	mov rdx, qword ptr [rsp + 160]
.L103768:
	mov rsi, qword ptr [rsp + 160]
	sub rdx, rsi
	vzeroupper
	call qword ptr [rip + memcpy_ptr]
	movzx edi, byte ptr [rsp + 40]
	test dil, dil
	je .L103d90
	vmovaps xmm5, xmmword ptr [rip + mp3_block_ab6eb0]
	vmovaps xmm6, xmmword ptr [rip + mp3_block_ab70c0]
	vmovaps xmm7, xmmword ptr [rip + mp3_block_ab7d10]
	vmovaps xmm8, xmmword ptr [rip + mp3_block_ab70d0]
	mov r11, qword ptr [rsp + 24]
	mov rdx, qword ptr [rsp + 96]
	mov r8, qword ptr [rsp + 80]
	lea eax, [r12 - 1]
.L1037be:
	lea rcx, [r15 + 88]
	inc eax
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1037d0:
	vpermilps xmm0, xmmword ptr [rcx - 32], 27
	vmovups xmm1, xmmword ptr [rcx - 16]
	vmovups xmm2, xmmword ptr [rcx]
	dec eax
	vmulps xmm3, xmm1, xmm5
	vmulps xmm4, xmm0, xmm6
	vmulps xmm1, xmm1, xmm6
	vmulps xmm0, xmm0, xmm5
	vaddps xmm0, xmm1, xmm0
	vsubps xmm3, xmm3, xmm4
	vmulps xmm1, xmm2, xmm7
	vmulps xmm2, xmm8, xmm2
	vshufps xmm0, xmm0, xmm0, 27
	vmovups xmmword ptr [rcx - 16], xmm3
	vmovups xmmword ptr [rcx - 32], xmm0
	vpermilps xmm0, xmmword ptr [rcx - 48], 27
	vmulps xmm3, xmm8, xmm0
	vmulps xmm0, xmm0, xmm7
	vaddps xmm0, xmm2, xmm0
	vsubps xmm1, xmm1, xmm3
	vshufps xmm0, xmm0, xmm0, 27
	vmovups xmmword ptr [rcx], xmm1
	vmovups xmmword ptr [rcx - 48], xmm0
	add rcx, 72
	cmp eax, 1
	ja .L1037d0
	lea r13, [rbx + 8*rbx]
	movzx ebx, byte ptr [r8 + 15]
	mov r14, r13
	shl r14, 7
	add r14, r11
	test dil, dil
	je .L1038a0
	shl r13, 8
	mov rdi, r15
	mov rsi, r14
	mov ecx, r12d
	add r13, rdx
	lea rdx, [rip + mp3_data_3482a70]
	vzeroupper
	call drmp3_L3_imdct36
	lea eax, [8*r12]
	mov r8, qword ptr [rsp + 80]
	mov r11, qword ptr [rsp + 24]
	lea edi, [rax + 8*rax]
	lea eax, [4*r12]
	lea eax, [rax + 8*rax]
	add rdi, r13
	add r14, rax
	jmp .L1038a3
	.byte 0x66,0x90
.L1038a0:
	mov rdi, r15
.L1038a3:
	lea r13, [rip + mp3_data_34827e0]
	cmp bl, 2
	jne .L103db2
.L1038b3:
	vmovss xmm13, dword ptr [rip + mp3_int_aeda88]
	vmovss xmm14, dword ptr [rip + int_aedd28]
	mov rbx, qword ptr [rsp + 120]
	mov eax, 33
	xor ecx, ecx
	sub eax, r12d
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1038e0:
	vmovss xmm3, dword ptr [rdi + 2*rcx + 12]
	vmovss xmm7, dword ptr [rdi + 2*rcx + 24]
	vmovss xmm8, dword ptr [rdi + 2*rcx + 36]
	vmovss xmm9, dword ptr [rdi + 2*rcx + 48]
	vmovss xmm10, dword ptr [rdi + 2*rcx + 60]
	vmovss xmm5, dword ptr [rdi + 2*rcx + 32]
	vmovss xmm2, dword ptr [rdi + 2*rcx]
	vmovss xmm0, dword ptr [rdi + 2*rcx + 20]
	vmovss xmm4, dword ptr [rdi + 2*rcx + 16]
	vmovss xmm15, dword ptr [rdi + 2*rcx + 40]
	vmovss xmm6, dword ptr [rdi + 2*rcx + 52]
	vmovss xmm1, dword ptr [rdi + 2*rcx + 4]
	mov rdx, qword ptr [r14 + rcx + 16]
	dec eax
	vaddss xmm11, xmm3, xmm7
	vaddss xmm12, xmm8, xmm9
	vsubss xmm8, xmm9, xmm8
	vsubss xmm3, xmm7, xmm3
	vmulss xmm7, xmm8, dword ptr [rip + mp3_int_aeda88]
	vmovss xmm8, dword ptr [rip + int_aedd28]
	vmovss dword ptr [rsp + 48], xmm5
	vmovss xmm5, dword ptr [rip + mp3_int_aedaec]
	vmovss dword ptr [rsp + 40], xmm0
	vmovss xmm0, dword ptr [rdi + 2*rcx + 28]
	vmulss xmm11, xmm11, xmm13
	vmovaps xmm13, xmm14
	vfnmsub213ss xmm13, xmm12, xmm2
	vsubss xmm2, xmm12, xmm2
	vfnmadd213ss xmm8, xmm3, xmm10
	vaddss xmm3, xmm10, xmm3
	vaddss xmm12, xmm11, xmm13
	vsubss xmm14, xmm13, xmm11
	vaddss xmm10, xmm8, xmm7
	vsubss xmm8, xmm8, xmm7
	vmovss xmm7, dword ptr [rip + mp3_int_aee100]
	vmulss xmm9, xmm10, xmm7
	vfmadd231ss xmm9, xmm12, xmm5
	vmovss xmm5, dword ptr [rip + mp3_int_aee29c]
	vmulss xmm13, xmm10, xmm5
	vmovss xmm5, dword ptr [rip + mp3_int_aedcc4]
	vfmadd231ss xmm13, xmm7, xmm12
	vmulss xmm7, xmm3, xmm5
	vmovss xmm5, dword ptr [rip + mp3_int_aee0d0]
	vmulss xmm12, xmm3, xmm5
	vmovss xmm3, dword ptr [rip + mp3_int_aee1c0]
	vfmadd231ss xmm7, xmm2, xmm5
	vfmadd231ss xmm12, xmm3, xmm2
	vmovss xmm3, dword ptr [rip + mp3_int_aedd90]
	vmovss xmm2, dword ptr [rip + mp3_int_aedde4]
	vmulss xmm10, xmm8, xmm3
	vfmadd231ss xmm10, xmm14, xmm2
	vmovss xmm2, dword ptr [rip + mp3_int_aedf10]
	vmulss xmm11, xmm8, xmm2
	vmovss xmm8, dword ptr [rip + int_aedd28]
	vaddss xmm2, xmm4, xmm0
	vmulss xmm2, xmm2, dword ptr [rip + mp3_int_aeda88]
	vsubss xmm0, xmm0, xmm4
	vfmadd231ss xmm11, xmm3, xmm14
	vaddss xmm3, xmm15, xmm6
	vsubss xmm6, xmm6, xmm15
	vmulss xmm4, xmm6, dword ptr [rip + mp3_int_aeda88]
	vmovss xmm6, dword ptr [rip + int_aedd28]
	vsubss xmm5, xmm3, xmm1
	vfnmsub213ss xmm8, xmm3, xmm1
	vmovss xmm3, dword ptr [rip + mp3_int_aedd90]
	vaddss xmm1, xmm8, xmm2
	vsubss xmm2, xmm8, xmm2
	vmovss xmm8, dword ptr [rdi + 2*rcx + 64]
	vmovss dword ptr [rsp + 32], xmm2
	vmovss xmm2, dword ptr [rdi + 2*rcx + 44]
	vfnmadd213ss xmm6, xmm0, xmm8
	vaddss xmm8, xmm8, xmm0
	vmulss xmm14, xmm8, dword ptr [rip + mp3_int_aedcc4]
	vmovss dword ptr [rsp + 56], xmm2
	vsubss xmm2, xmm6, xmm4
	vaddss xmm0, xmm4, xmm6
	vmovss xmm6, dword ptr [rdi + 2*rcx + 8]
	vmovss xmm4, dword ptr [rip + mp3_int_aedf10]
	vmovss dword ptr [rsp + 64], xmm2
	vmovss xmm2, dword ptr [rip + mp3_int_aee100]
	vmulss xmm15, xmm0, xmm2
	vmulss xmm0, xmm0, dword ptr [rip + mp3_int_aee29c]
	.byte 0xc4,0x62,0x71,0xb9,0x3d,0x32,0xa0,0x9e,0x00
	vfmadd231ss xmm0, xmm2, xmm1
	vmovss xmm1, dword ptr [rip + mp3_int_aee0d0]
	vmovss xmm2, dword ptr [rdi + 2*rcx + 68]
	vfmadd231ss xmm14, xmm5, xmm1
	vmulss xmm1, xmm8, xmm1
	vmovss xmm8, dword ptr [rdi + 2*rcx + 56]
	mov qword ptr [rdi + 2*rcx + 16], rdx
	vmovaps xmmword ptr [rsp + 128], xmm2
	.byte 0xc4,0xe2,0x51,0xb9,0x0d,0xcd,0xa6,0x9e,0x00
	vmovss xmm5, dword ptr [rip + mp3_int_aeda88]
	vmovups xmm2, xmmword ptr [r14 + rcx]
	vmovups xmmword ptr [rdi + 2*rcx], xmm2
	vmovss xmm2, dword ptr [r14 + rcx + 24]
	vmovss dword ptr [r14 + rcx + 24], xmm13
	vmulss xmm13, xmm9, xmm4
	vmulss xmm9, xmm9, xmm3
	vfmadd231ss xmm13, xmm2, xmm3
	vmovss xmm3, dword ptr [rip + mp3_int_aedde4]
	vmovss dword ptr [rdi + 2*rcx + 24], xmm13
	vmovss xmm13, dword ptr [rip + mp3_int_aee1c0]
	vfmadd231ss xmm9, xmm3, xmm2
	vmovss dword ptr [rdi + 2*rcx + 44], xmm9
	vmovss xmm2, dword ptr [r14 + rcx + 28]
	vmovss dword ptr [r14 + rcx + 28], xmm12
	vmovss xmm12, dword ptr [rip + mp3_int_aedf14]
	vmulss xmm9, xmm12, xmm7
	vmulss xmm7, xmm13, xmm7
	vfmadd231ss xmm9, xmm2, xmm13
	vmovaps xmm13, xmm5
	vmovss xmm5, dword ptr [rip + mp3_int_aee0d0]
	vmovss dword ptr [rdi + 2*rcx + 28], xmm9
	.byte 0xc5,0x7b,0x12,0x0d,0x49,0xad,0x9e,0x00
	vfmadd231ss xmm7, xmm5, xmm2
	vmovss dword ptr [rdi + 2*rcx + 40], xmm7
	vbroadcastss xmm7, xmm10
	.byte 0xc5,0x7b,0x12,0x15,0x39,0xad,0x9e,0x00
	vbroadcastss xmm2, dword ptr [r14 + rcx + 32]
	vmulps xmm7, xmm9, xmm7
	vmovss dword ptr [r14 + rcx + 32], xmm11
	vmovss xmm11, dword ptr [rip + mp3_int_aedd90]
	vfmadd231ps xmm7, xmm10, xmm2
	vmovlps qword ptr [rdi + 2*rcx + 32], xmm7
	vmovss xmm7, dword ptr [rsp + 48]
	vmovss xmm2, dword ptr [r14 + rcx + 24]
	vmovss dword ptr [r14 + rcx + 24], xmm0
	vmulss xmm0, xmm15, xmm4
	vfmadd231ss xmm0, xmm2, xmm11
	vmovss dword ptr [rdi + 2*rcx + 48], xmm0
	vmulss xmm0, xmm15, xmm11
	vmovaps xmm15, xmm3
	vfmadd231ss xmm0, xmm3, xmm2
	vmovss xmm2, dword ptr [rip + mp3_int_aee1c0]
	vmovss xmm3, dword ptr [rsp + 64]
	vmovss dword ptr [rdi + 2*rcx + 68], xmm0
	vmovss xmm0, dword ptr [r14 + rcx + 28]
	vmovss dword ptr [r14 + rcx + 28], xmm1
	vmulss xmm1, xmm14, xmm12
	vfmadd231ss xmm1, xmm0, xmm2
	vmovss dword ptr [rdi + 2*rcx + 52], xmm1
	vmulss xmm1, xmm14, xmm2
	vmovss xmm2, dword ptr [rsp + 32]
	vmovss xmm14, dword ptr [rip + int_aedd28]
	vfmadd231ss xmm1, xmm5, xmm0
	vmulss xmm0, xmm11, xmm3
	vmovaps xmm5, xmmword ptr [rsp + 128]
	vmovss dword ptr [rdi + 2*rcx + 64], xmm1
	vfmadd231ss xmm0, xmm2, xmm15
	vbroadcastss xmm1, dword ptr [r14 + rcx + 32]
	vbroadcastss xmm0, xmm0
	vmulps xmm0, xmm9, xmm0
	vmovaps xmm9, xmm4
	vfmadd231ps xmm0, xmm10, xmm1
	vmulss xmm1, xmm3, xmm4
	vmovss xmm3, dword ptr [rsp + 56]
	vmovss xmm4, dword ptr [rsp + 40]
	vfmadd231ss xmm1, xmm11, xmm2
	vaddss xmm2, xmm8, xmm3
	vmovss dword ptr [r14 + rcx + 32], xmm1
	vaddss xmm1, xmm4, xmm7
	vmovlps qword ptr [rdi + 2*rcx + 56], xmm0
	vmovaps xmm0, xmm14
	vsubss xmm3, xmm8, xmm3
	vsubss xmm4, xmm7, xmm4
	vfnmsub213ss xmm0, xmm2, xmm6
	vmulss xmm1, xmm13, xmm1
	vsubss xmm2, xmm2, xmm6
	vmovss xmm6, dword ptr [r14 + rcx + 32]
	vbroadcastss ymm2, xmm2
	vsubss xmm7, xmm0, xmm1
	vaddss xmm0, xmm1, xmm0
	vmulss xmm1, xmm13, xmm3
	vmovaps xmm3, xmm14
	vfnmadd213ss xmm3, xmm4, xmm5
	vinsertps xmm4, xmm4, xmm1, 16
	vbroadcastss ymm0, xmm0
	vsubss xmm1, xmm3, xmm1
	vinsertps xmm3, xmm5, xmm3, 16
	vinsertps xmm5, xmm2, xmm0, 16
	vaddps xmm3, xmm4, xmm3
	vmulps xmm4, xmm3, xmmword ptr [rip + mp3_block_ab5b80]
	.byte 0xc4,0xe2,0x59,0x98,0x2d,0x05,0x2f,0x9b,0x00
	vmulss xmm4, xmm11, xmm1
	vmulss xmm1, xmm9, xmm1
	vfmadd231ss xmm1, xmm11, xmm7
	vfmadd231ss xmm4, xmm7, xmm15
	vmovss dword ptr [r14 + rcx + 32], xmm1
	vshufps xmm1, xmm5, xmm3, 20
	vshufps xmm3, xmm5, xmm4, 1
	vmovddup xmm5, xmm6
	vinsertf128 ymm1, ymm0, xmm1, 1
	vblendps ymm1, ymm3, ymm1, 240
	vmovsd xmm3, qword ptr [r14 + rcx + 24]
	vmulps ymm1, ymm1, ymmword ptr [rip + mp3_block_ae7d40]
	vshufps xmm4, xmm3, xmm3, 20
	vpermpd ymm4, ymm4, 212
	vblendps ymm4, ymm4, ymm5, 15
	vblendps ymm0, ymm4, ymm0, 64
	vblendps ymm0, ymm0, ymm2, 128
	vpermilps ymm0, ymm0, ymmword ptr [rip + mp3_block_ae8de0]
	vblendps ymm0, ymm0, ymm3, 3
	.byte 0xc4,0xe2,0x75,0x98,0x05,0x2e,0x5f,0x9e,0x00
	vmovups ymmword ptr [r14 + rcx], ymm0
	add rcx, 36
	cmp eax, 1
	ja .L1038e0
	jmp .L103deb
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L103d90:
	mov r8, qword ptr [rsp + 80]
	mov r11, qword ptr [rsp + 24]
	shl r14, 7
	mov rdi, r15
	movzx ebx, byte ptr [r8 + 15]
	add r14, r11
	cmp bl, 2
	je .L1038b3
.L103db2:
	xor eax, eax
	cmp bl, 3
	lea rcx, [rip + mp3_data_3482a70]
	mov rsi, r14
	sete al
	lea rax, [rax + 8*rax]
	lea rdx, [rcx + 8*rax]
	mov ecx, 32
	sub ecx, r12d
	vzeroupper
	call drmp3_L3_imdct36
	mov r8, qword ptr [rsp + 80]
	mov r11, qword ptr [rsp + 24]
	mov rbx, qword ptr [rsp + 120]
.L103deb:
	add r15, 140
	mov eax, 4294967294
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L103e00:
	xor byte ptr [r15 - 61], -128
	xor byte ptr [r15 - 53], -128
	xor byte ptr [r15 - 45], -128
	xor byte ptr [r15 - 37], -128
	xor byte ptr [r15 - 29], -128
	xor byte ptr [r15 - 21], -128
	xor byte ptr [r15 - 13], -128
	xor byte ptr [r15 - 5], -128
	xor byte ptr [r15 + 3], -128
	add eax, 2
	add r15, 144
	cmp eax, 30
	jb .L103e00
	inc rbx
	add r8, 32
	cmp rbx, qword ptr [rsp + 168]
	jne .L103600
	jmp .L101710
.L103e56:
	mov dword ptr [rsp + 48], 0
	jmp .L103e68
.L103e60:
	mov dword ptr [rsp + 48], 32
.L103e68:
	mov esi, r11d
	mov qword ptr [rsp + 64], r8
	mov qword ptr [rsp + 128], r11
	not esi
	test sil, 6
	jne .L103e91
	lea rsi, [rip + mp3_data_3482f1c]
	mov ecx, 32
	jmp .L103fad
.L103e91:
	test r11b, 8
	jne .L103f27
	lea rsi, [rip + mp3_data_3482f1f]
	mov ecx, 30
	jmp .L103fad
.L103eac:
	mov rdx, qword ptr [rsp + 24]
	mov eax, dword ptr [rdx + 6680]
	mov r14d, dword ptr [rdx + 6684]
	add eax, 7
	shr eax, 3
.L103ec4:
	shr r14d, 3
	mov ebx, 511
	mov ecx, r14d
	sub ecx, eax
	cmp ecx, 511
	cmovl ebx, ecx
	test ecx, ecx
	jle .L103f0f
	mov rsi, qword ptr [rsp + 224]
	add r14d, 4294966785
	cmp ecx, 512
	lea rdi, [rdx + 6156]
	mov edx, ebx
	cmovae eax, r14d
	add rsi, rax
	call qword ptr [rip + memmove_ptr]
	mov rdx, qword ptr [rsp + 24]
.L103f0f:
	movzx eax, byte ptr [rsp + 232]
	xor esi, esi
	mov dword ptr [rdx + 6144], ebx
	mov sil, al
	jmp .L104dfb
.L103f27:
	mov r9d, 513
	movzx r8d, byte ptr [r14 + 2]
	bextr r9d, r11d, r9d
	lea r9, [r9 + 4*r9]
	lea r9, [r9 + 2*r9]
	mov esi, r8d
	add rcx, r9
	shr r8d, 4
	movzx ecx, byte ptr [r8 + rcx + 30]
	shr sil, 2
	and sil, 3
	cmp edx, 3
	setne dl
	lea r8d, [rcx + rcx]
	test ecx, ecx
	mov ecx, 192
	shrx edx, r8d, edx
	cmovne ecx, edx
	cmp ecx, 55
	ja .L103f8e
	xor ecx, ecx
	cmp sil, 2
	lea rsi, [rip + mp3_data_3482f34]
	sete cl
	lea ecx, [4*rcx + 8]
	jmp .L103fad
.L103f8e:
	xor edx, edx
	cmp ecx, 96
	mov ecx, 27
	setae dl
	cmp sil, 1
	lea rsi, [rip + mp3_data_3482f28]
	lea edx, [rdx + 2*rdx + 27]
	cmovne ecx, edx
.L103fad:
	vmovdqa ymm8, ymmword ptr [rip + mp3_block_aeb880]
	vpbroadcastd ymm9, dword ptr [rip + mp3_int_aee13c]
	vpbroadcastd ymm10, dword ptr [rip + mp3_int_aee0cc]
	vpbroadcastd ymm11, dword ptr [rip + mp3_int_aedc80]
	mov eax, dword ptr [rsp + 48]
	mov edi, ecx
	mov byte ptr [rsp + 1152], cl
	lea r12, [rip + mp3_data_3482ec0]
	mov qword ptr [rsp + 56], rdi
	cmp eax, ecx
	cmovb ecx, eax
	lea rax, [r10 + rbx + 13]
	xor r9d, r9d
	xor r10d, r10d
	xor r11d, r11d
	mov byte ptr [rsp + 1153], cl
	mov qword ptr [rsp + 104], rax
	jmp .L104035
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L104010:
	mov qword ptr [rsp + 32], r13
.L104015:
	mov eax, dword ptr [rsp + 48]
	movzx edx, dl
	test eax, eax
	cmove edx, eax
	mov byte ptr [rsp + 2*r10 + 1155], dl
	inc r10
	cmp r10, rdi
	je .L104377
.L104035:
	mov edx, r11d
	cmp r10, rdx
	jne .L10405b
	movzx edx, byte ptr [rsi + 2]
	movzx r12d, byte ptr [rsi]
	movzx r9d, byte ptr [rsi + 1]
	lea rax, [rip + mp3_data_3482ec0]
	add rsi, 3
	add r11d, edx
	add r12, rax
.L10405b:
	mov rax, qword ptr [rsp + 32]
	lea r13d, [rax + r9]
	cmp r13d, dword ptr [rsp + 40]
	jle .L104080
	xor edx, edx
	jmp .L1041da
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L104080:
	mov rbx, qword ptr [rsp + 64]
	mov edx, eax
	and eax, 7
	mov r8d, 255
	sar edx, 3
	mov edi, eax
	add eax, r9d
	movsxd r15, edx
	shrx r14d, r8d, edi
	xor r8d, r8d
	movzx edx, byte ptr [rbx + r15]
	and r14d, edx
	cmp eax, 9
	jb .L1041c9
	cmp eax, 16
	mov edi, 16
	mov edx, eax
	lea rbx, [rbx + r15]
	cmovb edi, eax
	xor r8d, r8d
	sub edx, edi
	add edx, 7
	cmp edx, 120
	jb .L1041a1
	shr edx, 3
	vmovd xmm0, eax
	vmovd xmm1, r14d
	add r15, qword ptr [rsp + 104]
	vpxor xmm2, xmm2, xmm2
	vpxor xmm3, xmm3, xmm3
	inc edx
	mov edi, edx
	and edi, -16
	vpbroadcastd ymm0, xmm0
	vpbroadcastd ymm1, xmm1
	lea r8d, [8*rdi]
	add rbx, rdi
	sub eax, r8d
	vpaddd ymm0, ymm8, ymm0
	xor r8d, r8d
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L104120:
	vpmovzxbd ymm6, qword ptr [r15 + r8 - 8]
	vpaddd ymm4, ymm9, ymm0
	vpaddd ymm5, ymm10, ymm0
	vpaddd ymm0, ymm11, ymm0
	vperm2i128 ymm7, ymm1, ymm6, 33
	vpmovzxbd ymm1, qword ptr [r15 + r8]
	add r8, 16
	vpalignr ymm7, ymm6, ymm7, 12
	vpsllvd ymm4, ymm7, ymm4
	vpor ymm2, ymm4, ymm2
	vperm2i128 ymm4, ymm6, ymm1, 33
	vpalignr ymm4, ymm1, ymm4, 12
	vpsllvd ymm4, ymm4, ymm5
	vpor ymm3, ymm4, ymm3
	cmp rdi, r8
	jne .L104120
	vpor ymm0, ymm3, ymm2
	vextracti128 xmm1, ymm1, 1
	vextracti128 xmm2, ymm0, 1
	vpextrd r14d, xmm1, 3
	vpor xmm0, xmm0, xmm2
	vpshufd xmm2, xmm0, 238
	vpor xmm0, xmm0, xmm2
	vpshufd xmm2, xmm0, 85
	vpor xmm0, xmm0, xmm2
	vmovd r8d, xmm0
	cmp edi, edx
	je .L1041c9
.L1041a1:
	inc rbx
	mov edx, eax
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1041b0:
	lea eax, [rdx - 8]
	shlx edi, r14d, eax
	movzx r14d, byte ptr [rbx]
	inc rbx
	or r8d, edi
	cmp edx, 16
	mov edx, eax
	ja .L1041b0
.L1041c9:
	mov dl, 8
	mov rdi, qword ptr [rsp + 56]
	sub dl, al
	shrx edx, r14d, edx
	or edx, r8d
.L1041da:
	movzx edx, byte ptr [r12 + rdx]
	mov byte ptr [rsp + 2*r10 + 1154], dl
	cmp r10, rcx
	jae .L104010
	lea eax, [r13 + r9]
	mov qword ptr [rsp + 32], rax
	cmp eax, dword ptr [rsp + 40]
	jle .L104207
	xor edx, edx
	jmp .L10436d
.L104207:
	mov rbx, qword ptr [rsp + 64]
	mov edx, r13d
	and r13d, 7
	mov eax, 255
	xor r8d, r8d
	sar edx, 3
	mov edi, r13d
	add r13d, r9d
	movsxd r15, edx
	shrx r14d, eax, edi
	movzx edx, byte ptr [rbx + r15]
	and r14d, edx
	cmp r13d, 9
	jb .L10435b
	cmp r13d, 16
	mov edx, 16
	mov edi, r13d
	lea rbx, [rbx + r15]
	cmovb edx, r13d
	xor r8d, r8d
	sub edi, edx
	add edi, 7
	cmp edi, 120
	jb .L104331
	shr edi, 3
	vmovd xmm0, r13d
	vmovd xmm1, r14d
	add r15, qword ptr [rsp + 104]
	vpxor xmm2, xmm2, xmm2
	vpxor xmm3, xmm3, xmm3
	inc edi
	mov edx, edi
	and edx, -16
	vpbroadcastd ymm0, xmm0
	vpbroadcastd ymm1, xmm1
	lea r8d, [8*rdx]
	add rbx, rdx
	sub r13d, r8d
	vpaddd ymm0, ymm8, ymm0
	xor r8d, r8d
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1042b0:
	vpmovzxbd ymm6, qword ptr [r15 + r8 - 8]
	vpaddd ymm4, ymm9, ymm0
	vpaddd ymm5, ymm10, ymm0
	vpaddd ymm0, ymm11, ymm0
	vperm2i128 ymm7, ymm1, ymm6, 33
	vpmovzxbd ymm1, qword ptr [r15 + r8]
	add r8, 16
	vpalignr ymm7, ymm6, ymm7, 12
	vpsllvd ymm4, ymm7, ymm4
	vpor ymm2, ymm4, ymm2
	vperm2i128 ymm4, ymm6, ymm1, 33
	vpalignr ymm4, ymm1, ymm4, 12
	vpsllvd ymm4, ymm4, ymm5
	vpor ymm3, ymm4, ymm3
	cmp rdx, r8
	jne .L1042b0
	vpor ymm0, ymm3, ymm2
	vextracti128 xmm1, ymm1, 1
	vextracti128 xmm2, ymm0, 1
	vpextrd r14d, xmm1, 3
	vpor xmm0, xmm0, xmm2
	vpshufd xmm2, xmm0, 238
	vpor xmm0, xmm0, xmm2
	vpshufd xmm2, xmm0, 85
	vpor xmm0, xmm0, xmm2
	vmovd r8d, xmm0
	cmp edx, edi
	je .L10435b
.L104331:
	inc rbx
	mov edx, r13d
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L104340:
	lea r13d, [rdx - 8]
	shlx edi, r14d, r13d
	movzx r14d, byte ptr [rbx]
	inc rbx
	or r8d, edi
	cmp edx, 16
	mov edx, r13d
	ja .L104340
.L10435b:
	mov dl, 8
	mov rdi, qword ptr [rsp + 56]
	sub dl, r13b
	shrx edx, r14d, edx
	or edx, r8d
.L10436d:
	movzx edx, byte ptr [r12 + rdx]
	jmp .L104015
.L104377:
	mov r12, qword ptr [rsp + 128]
	mov r11, qword ptr [rsp + 24]
	mov r15, qword ptr [rsp + 64]
	add edi, edi
	lea rsi, [rsp + 1218]
	xor r8d, r8d
	mov r9d, 255
	and r12b, 6
	jmp .L1043c0
.L1043a2:
	mov rax, qword ptr [rsp + 32]
.L1043a7:
	mov byte ptr [rsp + r8 + 1218], dl
	inc r8
	mov qword ptr [rsp + 32], rax
	cmp rdi, r8
	je .L104448
.L1043c0:
	movzx r10d, byte ptr [rsp + r8 + 1154]
	test r10b, r10b
	sete dl
	shl dl, 2
	or dl, 2
	test r10b, r10b
	je .L1043a2
	mov rax, qword ptr [rsp + 32]
	cmp r12b, 6
	je .L1043a7
	lea r10d, [rax + 2]
	xor edx, edx
	cmp r10d, dword ptr [rsp + 40]
	jle .L1043f7
	mov eax, r10d
	jmp .L1043a7
.L1043f7:
	mov r11d, eax
	and eax, 7
	sar r11d, 3
	movsxd rbx, r11d
	shrx r11d, r9d, eax
	movzx r14d, byte ptr [r15 + rbx]
	and r11d, r14d
	cmp eax, 7
	jne .L104429
	mov edx, r11d
	mov eax, 1
	add edx, r11d
	movzx r11d, byte ptr [r15 + rbx + 1]
	jmp .L10442c
.L104429:
	add eax, 2
.L10442c:
	mov bl, 8
	sub bl, al
	mov eax, r10d
	shrx r11d, r11d, ebx
	or r11d, edx
	mov edx, r11d
	mov r11, qword ptr [rsp + 24]
	jmp .L1043a7
.L104448:
	mov rax, qword ptr [rsp + 56]
	xor edi, edi
	lea r13, [rip + mp3_data_3482f40]
	mov r10d, 2097152
	lea edx, [8*rax]
	lea rdx, [rdx + 2*rdx]
	jmp .L104499
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L104470:
	mov qword ptr [rsp + rdi + 384], 0
	vxorps xmm0, xmm0, xmm0
.L104480:
	vmovss dword ptr [rsp + rdi + 392], xmm0
	add rdi, 12
	inc rsi
	cmp rdx, rdi
	je .L1046ce
.L104499:
	movzx ebx, byte ptr [rsi - 64]
	test ebx, ebx
	je .L104470
	mov rax, qword ptr [rsp + 32]
	xor r12d, r12d
	lea r14d, [rax + 6]
	cmp r14d, dword ptr [rsp + 40]
	jg .L104514
	mov rax, qword ptr [rsp + 32]
	mov r9, qword ptr [rsp + 64]
	mov r8d, eax
	mov r15d, eax
	mov eax, 255
	sar r8d, 3
	and r15d, 7
	movsxd r8, r8d
	shrx r13d, eax, r15d
	movzx r11d, byte ptr [r9 + r8]
	and r13d, r11d
	cmp r15d, 3
	jb .L1044f8
	add r15d, -2
	shlx r12d, r13d, r15d
	movzx r13d, byte ptr [r9 + r8 + 1]
	jmp .L1044fc
.L1044f8:
	add r15d, 6
.L1044fc:
	mov r8b, 8
	sub r8b, r15b
	shrx r8d, r13d, r8d
	lea r13, [rip + mp3_data_3482f40]
	or r8d, r12d
	mov r12d, r8d
.L104514:
	movzx r8d, byte ptr [rsi]
	mov eax, 19
	lea ebx, [rbx + 2*rbx - 6]
	shrx r15d, eax, r8d
	movzx r8d, r12w
	imul r8d, r8d, 43691
	shr r8d, 17
	lea r11d, [r8 + 2*r8]
	shrx r8d, r10d, r8d
	sub r12d, r11d
	vcvtsi2ss xmm0, xmm15, r8d
	movzx r11d, r12w
	add r11d, ebx
	movsxd r11, r11d
	vmulss xmm0, xmm0, dword ptr [r13 + 4*r11]
	vmovss dword ptr [rsp + rdi + 384], xmm0
	test r15b, 2
	jne .L104573
	mov eax, r14d
	mov qword ptr [rsp + 32], rax
	jmp .L104612
.L104573:
	mov rax, qword ptr [rsp + 32]
	xor r12d, r12d
	add eax, 12
	mov qword ptr [rsp + 32], rax
	cmp eax, dword ptr [rsp + 40]
	jg .L1045e1
	mov r9, qword ptr [rsp + 64]
	mov r8d, r14d
	and r14d, 7
	mov eax, 255
	sar r8d, 3
	shrx r13d, eax, r14d
	movsxd r8, r8d
	movzx r11d, byte ptr [r9 + r8]
	and r13d, r11d
	cmp r14d, 3
	jb .L1045c5
	add r14d, -2
	shlx r12d, r13d, r14d
	movzx r13d, byte ptr [r9 + r8 + 1]
	jmp .L1045c9
.L1045c5:
	add r14d, 6
.L1045c9:
	mov r8b, 8
	sub r8b, r14b
	shrx r8d, r13d, r8d
	lea r13, [rip + mp3_data_3482f40]
	or r8d, r12d
	mov r12d, r8d
.L1045e1:
	movzx r8d, r12w
	imul r8d, r8d, 43691
	shr r8d, 17
	lea r11d, [r8 + 2*r8]
	shrx r8d, r10d, r8d
	sub r12d, r11d
	vcvtsi2ss xmm0, xmm15, r8d
	movzx r11d, r12w
	add r11d, ebx
	movsxd r11, r11d
	vmulss xmm0, xmm0, dword ptr [r13 + 4*r11]
.L104612:
	mov r11, qword ptr [rsp + 24]
	vmovss dword ptr [rsp + rdi + 388], xmm0
	test r15b, 1
	je .L104480
	mov rax, qword ptr [rsp + 32]
	xor r15d, r15d
	lea r14d, [rax + 6]
	cmp r14d, dword ptr [rsp + 40]
	jg .L10468b
	mov r9, qword ptr [rsp + 64]
	mov r8d, eax
	and eax, 7
	mov r12d, 255
	sar r8d, 3
	shrx r12d, r12d, eax
	movsxd r8, r8d
	movzx r11d, byte ptr [r9 + r8]
	and r12d, r11d
	cmp eax, 3
	jb .L104677
	add eax, -2
	shlx r15d, r12d, eax
	movzx r12d, byte ptr [r9 + r8 + 1]
	jmp .L10467a
.L104677:
	add eax, 6
.L10467a:
	mov r8b, 8
	sub r8b, al
	shrx r8d, r12d, r8d
	or r8d, r15d
	mov r15d, r8d
.L10468b:
	movzx r8d, r15w
	mov eax, r14d
	imul r8d, r8d, 43691
	mov qword ptr [rsp + 32], rax
	shr r8d, 17
	lea r11d, [r8 + 2*r8]
	shrx r8d, r10d, r8d
	sub r15d, r11d
	vcvtsi2ss xmm0, xmm15, r8d
	movzx r11d, r15w
	add ebx, r11d
	movsxd r11, ebx
	vmulss xmm0, xmm0, dword ptr [r13 + 4*r11]
	mov r11, qword ptr [rsp + 24]
	jmp .L104480
.L1046ce:
	mov rbx, qword ptr [rsp + 56]
	vmovdqa ymmword ptr [rsp + 288], ymm11
	vmovdqa ymmword ptr [rsp + 320], ymm10
	vmovdqa ymmword ptr [rsp + 352], ymm9
	cmp dword ptr [rsp + 48], ebx
	jae .L104710
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L104700:
	mov byte ptr [rsp + 2*rcx + 1155], 0
	inc rcx
	cmp rbx, rcx
	jne .L104700
.L104710:
	lea rdi, [r11 + 9632]
	mov edx, 4608
	xor esi, esi
	mov qword ptr [rsp + 88], rdi
	vzeroupper
	call qword ptr [rip + memset_ptr]
	lea eax, [rbx + rbx]
	mov rdx, qword ptr [rsp + 24]
	mov rcx, rbx
	vmovdqa ymm8, ymmword ptr [rip + mp3_block_aeb880]
	vmovdqa ymm9, ymmword ptr [rsp + 352]
	vmovdqa ymm10, ymmword ptr [rsp + 320]
	vmovdqa ymm11, ymmword ptr [rsp + 288]
	mov r10, qword ptr [rsp + 32]
	mov qword ptr [rsp + 256], rax
	movzx eax, byte ptr [rsp + 1153]
	sub rcx, rax
	shl eax, 3
	lea eax, [rax + 8*rax]
	shl rcx, 3
	lea rsi, [rdx + rax + 11936]
	lea rax, [rdx + rax + 9632]
	mov qword ptr [rsp + 240], rax
	lea rax, [rcx + 8*rcx]
	mov qword ptr [rsp + 184], rsi
	xor ecx, ecx
	mov qword ptr [rsp + 232], rax
	lea rax, [rdx + 2304]
	mov qword ptr [rsp + 224], rax
	lea rax, [rdx + 14400]
	mov qword ptr [rsp + 280], rax
	lea eax, [8*rbx]
	lea rax, [rax + 2*rax]
	mov qword ptr [rsp + 272], rax
	lea rax, [rsp + 384]
	mov qword ptr [rsp + 192], rax
	xor eax, eax
	nop dword ptr [rax]
.L1047f0:
	mov rsi, qword ptr [rsp + 88]
	mov qword ptr [rsp + 160], rax
	cdqe
	mov edx, 576
	mov qword ptr [rsp + 200], rcx
	lea rax, [rsi + 4*rax]
	mov qword ptr [rsp + 96], rax
	mov rax, qword ptr [rsp + 152]
	movsxd rax, dword ptr [rax + 12]
	mov dword ptr [rsp + 80], eax
	or rax, 1
	mov qword ptr [rsp + 168], rax
	mov r14d, eax
	xor eax, eax
	jmp .L104855
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L104840:
	mov rax, qword ptr [rsp + 176]
	inc rax
	cmp rax, 4
	je .L104ca0
.L104855:
	mov qword ptr [rsp + 176], rax
	imul rax, qword ptr [rsp + 168]
	mov rcx, qword ptr [rsp + 96]
	lea r11, [rcx + 4*rax]
	xor eax, eax
	jmp .L1048a5
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L104880:
	mov r10d, edi
.L104883:
	movsxd rax, dword ptr [rsp + 120]
	mov edx, 18
	lea r11, [r11 + 4*rax]
	sub edx, eax
	mov rax, qword ptr [rsp + 112]
	inc rax
	cmp rax, qword ptr [rsp + 256]
	je .L104840
.L1048a5:
	mov qword ptr [rsp + 112], rax
	movzx eax, byte ptr [rsp + rax + 1154]
	mov edi, r10d
	mov dword ptr [rsp + 120], edx
	test eax, eax
	je .L104880
	cmp al, 16
	ja .L104ae0
	cmp dword ptr [rsp + 80], 0
	js .L104880
	lea ecx, [rax - 1]
	mov edx, 4294967295
	xor r13d, r13d
	mov qword ptr [rsp + 128], rdi
	shlx ecx, edx, ecx
	lea edx, [rax + 7]
	inc ecx
	mov dword ptr [rsp + 248], edx
	mov dword ptr [rsp + 48], ecx
	mov ecx, eax
	mov qword ptr [rsp + 56], rcx
	mov ecx, edi
	jmp .L10493b
	nop
.L104900:
	mov cl, 8
	mov rdi, qword ptr [rsp + 128]
	sub cl, bl
	shrx r15d, r15d, ecx
	or r15d, r10d
	mov r10, qword ptr [rsp + 32]
.L104919:
	add r15d, dword ptr [rsp + 48]
	mov ecx, r10d
	mov r14, rsi
	vcvtsi2ss xmm0, xmm15, r15d
	vmovss dword ptr [r11 + 4*r13], xmm0
	inc r13
	cmp r13, rsi
	je .L104883
.L10493b:
	mov r9d, ecx
	mov r8d, 16
	mov r12d, r13d
	mov rsi, r14
	mov edx, 16
	lea r10d, [rcx + rax]
	and r9d, 7
	lea ebx, [rax + r9]
	cmp ebx, 16
	cmovb r8d, ebx
	imul r12d, dword ptr [rsp + 56]
	add r12d, edi
	and r12d, 7
	lea r14d, [r12 + rax]
	cmp r14d, 16
	cmovae r14d, edx
	xor r15d, r15d
	cmp r10d, dword ptr [rsp + 40]
	jg .L104919
	mov rdx, qword ptr [rsp + 64]
	sar ecx, 3
	mov qword ptr [rsp + 32], r10
	mov r15d, 255
	movsxd rcx, ecx
	shrx r15d, r15d, r9d
	movzx r10d, byte ptr [rdx + rcx]
	and r15d, r10d
	xor r10d, r10d
	cmp ebx, 9
	jb .L104900
	mov edi, dword ptr [rsp + 248]
	xor r10d, r10d
	add r12d, edi
	sub r12d, r14d
	lea r14, [rdx + rcx]
	cmp r12d, 120
	jb .L104ab6
	shr r12d, 3
	vmovd xmm0, ebx
	add r9d, edi
	vmovd xmm1, r15d
	add rcx, qword ptr [rsp + 104]
	vpxor xmm2, xmm2, xmm2
	vpxor xmm3, xmm3, xmm3
	inc r12d
	sub r9d, r8d
	mov r8d, r12d
	shr r9d, 3
	and r8d, -16
	vpbroadcastd ymm0, xmm0
	inc r9d
	vpbroadcastd ymm1, xmm1
	lea r10d, [8*r8]
	and r9d, -16
	add r14, r8
	sub ebx, r10d
	vpaddd ymm0, ymm8, ymm0
	xor r10d, r10d
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L104a30:
	vpmovzxbd ymm6, qword ptr [rcx + r10 - 8]
	vpaddd ymm4, ymm9, ymm0
	vpaddd ymm5, ymm10, ymm0
	vpaddd ymm0, ymm11, ymm0
	vperm2i128 ymm7, ymm1, ymm6, 33
	vpmovzxbd ymm1, qword ptr [rcx + r10]
	add r10, 16
	vpalignr ymm7, ymm6, ymm7, 12
	vpsllvd ymm4, ymm7, ymm4
	vpor ymm2, ymm4, ymm2
	vperm2i128 ymm4, ymm6, ymm1, 33
	vpalignr ymm4, ymm1, ymm4, 12
	vpsllvd ymm4, ymm4, ymm5
	vpor ymm3, ymm4, ymm3
	cmp r9, r10
	jne .L104a30
	vpor ymm0, ymm3, ymm2
	vextracti128 xmm1, ymm1, 1
	vextracti128 xmm2, ymm0, 1
	vpextrd r15d, xmm1, 3
	vpor xmm0, xmm0, xmm2
	vpshufd xmm2, xmm0, 238
	vpor xmm0, xmm0, xmm2
	vpshufd xmm2, xmm0, 85
	vpor xmm0, xmm0, xmm2
	vmovd r10d, xmm0
	cmp r8d, r12d
	je .L104900
.L104ab6:
	inc r14
	mov ecx, ebx
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L104ac0:
	lea ebx, [rcx - 8]
	shlx r8d, r15d, ebx
	movzx r15d, byte ptr [r14]
	inc r14
	or r10d, r8d
	cmp ecx, 16
	mov ecx, ebx
	ja .L104ac0
	jmp .L104900
	.byte 0x66,0x90
.L104ae0:
	add al, -17
	mov ecx, 2
	mov r15, rdi
	shlx esi, ecx, eax
	xor eax, eax
	mov r8d, esi
	mov edi, esi
	shr r8d, 3
	sub edi, r8d
	lea r10d, [r15 + rdi + 3]
	cmp r10d, dword ptr [rsp + 40]
	jg .L104c69
	mov rdx, qword ptr [rsp + 64]
	mov eax, r15d
	and r15d, 7
	mov r9d, 255
	add edi, 3
	mov rbx, r10
	xor r10d, r10d
	sar eax, 3
	shrx r9d, r9d, r15d
	add edi, r15d
	movsxd rcx, eax
	movzx eax, byte ptr [rdx + rcx]
	and r9d, eax
	cmp edi, 9
	jl .L104c59
	add r15d, esi
	lea rax, [rdx + rcx]
	xor r10d, r10d
	sub r15d, r8d
	add r15d, -6
	cmp r15d, 120
	jb .L104c32
	shr r15d, 3
	vmovd xmm0, edi
	vmovd xmm1, r9d
	add rcx, qword ptr [rsp + 104]
	vpxor xmm2, xmm2, xmm2
	xor r9d, r9d
	vpxor xmm3, xmm3, xmm3
	inc r15d
	mov r8d, r15d
	mov rdx, r15
	and r8d, -16
	vpbroadcastd ymm0, xmm0
	vpbroadcastd ymm1, xmm1
	lea r10d, [8*r8]
	add rax, r8
	sub edi, r10d
	vpaddd ymm0, ymm8, ymm0
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L104bb0:
	vpmovzxbd ymm6, qword ptr [rcx + r9 - 8]
	vpaddd ymm4, ymm9, ymm0
	vpaddd ymm5, ymm10, ymm0
	vpaddd ymm0, ymm11, ymm0
	vperm2i128 ymm7, ymm1, ymm6, 33
	vpmovzxbd ymm1, qword ptr [rcx + r9]
	add r9, 16
	vpalignr ymm7, ymm6, ymm7, 12
	vpsllvd ymm4, ymm7, ymm4
	vpor ymm2, ymm4, ymm2
	vperm2i128 ymm4, ymm6, ymm1, 33
	vpalignr ymm4, ymm1, ymm4, 12
	vpsllvd ymm4, ymm4, ymm5
	vpor ymm3, ymm4, ymm3
	cmp r8, r9
	jne .L104bb0
	vpor ymm0, ymm3, ymm2
	vextracti128 xmm1, ymm1, 1
	vextracti128 xmm2, ymm0, 1
	vpextrd r9d, xmm1, 3
	vpor xmm0, xmm0, xmm2
	vpshufd xmm2, xmm0, 238
	vpor xmm0, xmm0, xmm2
	vpshufd xmm2, xmm0, 85
	vpor xmm0, xmm0, xmm2
	vmovd r10d, xmm0
	cmp r8d, edx
	je .L104c59
.L104c32:
	inc rax
	mov ecx, edi
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L104c40:
	lea edi, [rcx - 8]
	shlx edx, r9d, edi
	movzx r9d, byte ptr [rax]
	inc rax
	or r10d, edx
	cmp ecx, 16
	mov ecx, edi
	ja .L104c40
.L104c59:
	mov al, 8
	sub al, dil
	shrx eax, r9d, eax
	or eax, r10d
	mov r10, rbx
.L104c69:
	cmp dword ptr [rsp + 80], 0
	js .L104883
	lea ecx, [rsi + 1]
	shr esi
	xor edi, edi
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L104c80:
	xor edx, edx
	div ecx
	sub edx, esi
	vcvtsi2ss xmm0, xmm15, edx
	vmovss dword ptr [r11 + 4*rdi], xmm0
	inc rdi
	cmp r14, rdi
	jne .L104c80
	jmp .L104883
	nop dword ptr [rax]
.L104ca0:
	mov rax, qword ptr [rsp + 160]
	lea eax, [rax + 4*r14]
	cmp eax, 12
	jne .L104dcc
	mov rdi, qword ptr [rsp + 184]
	mov rsi, qword ptr [rsp + 240]
	mov rdx, qword ptr [rsp + 232]
	mov r15, r10
	vzeroupper
	call qword ptr [rip + memcpy_ptr]
	mov rcx, qword ptr [rsp + 88]
	mov rdx, qword ptr [rsp + 272]
	mov rsi, qword ptr [rsp + 192]
	xor eax, eax
.L104cf0:
	vbroadcastss ymm0, dword ptr [rsi + rax]
	vbroadcastss ymm2, dword ptr [rsi + rax + 12]
	add rax, 24
	vmulps ymm1, ymm0, ymmword ptr [rcx]
	vmovups ymmword ptr [rcx], ymm1
	vmulps ymm1, ymm2, ymmword ptr [rcx + 2304]
	vmovups ymmword ptr [rcx + 2304], ymm1
	vmulps xmm0, xmm0, xmmword ptr [rcx + 32]
	vmovups xmmword ptr [rcx + 32], xmm0
	vmulps xmm0, xmm2, xmmword ptr [rcx + 2336]
	vmovups xmmword ptr [rcx + 2336], xmm0
	add rcx, 72
	cmp edx, eax
	jne .L104cf0
	mov rbx, qword ptr [rsp + 152]
	mov r12, qword ptr [rsp + 88]
	mov r14, qword ptr [rsp + 144]
	mov rdi, qword ptr [rsp + 224]
	mov r9, qword ptr [rsp + 280]
	mov edx, 12
	mov ecx, dword ptr [rbx + 4]
	mov rsi, r12
	mov r8, r14
	vzeroupper
	call drmp3d_synth_granule
	mov edx, 4608
	mov rdi, r12
	xor esi, esi
	call qword ptr [rip + memset_ptr]
	vmovdqa ymm8, ymmword ptr [rip + mp3_block_aeb880]
	vmovdqa ymm9, ymmword ptr [rsp + 352]
	vmovdqa ymm10, ymmword ptr [rsp + 320]
	vmovdqa ymm11, ymmword ptr [rsp + 288]
	movsxd rax, dword ptr [rbx + 4]
	mov rdx, qword ptr [rsp + 24]
	mov r10, r15
	lea rax, [rax + 2*rax]
	shl rax, 8
	add r14, rax
	xor eax, eax
	mov qword ptr [rsp + 144], r14
	jmp .L104dd1
.L104dcc:
	mov rdx, qword ptr [rsp + 24]
.L104dd1:
	mov rcx, qword ptr [rsp + 200]
	cmp r10d, dword ptr [rsp + 40]
	jg .L104e2c
	add qword ptr [rsp + 192], 4
	inc rcx
	cmp rcx, 3
	jne .L1047f0
	mov esi, 1
.L104dfb:
	movzx eax, byte ptr [rdx + 6153]
	mov ecx, eax
	and eax, 14
	cmp eax, 2
	not ecx
	sete al
	test cl, 6
	mov ecx, 1152
	shrx ecx, ecx, eax
	mov eax, 384
	cmovne eax, ecx
	imul eax, esi
	jmp .L10124f
.L104e2c:
	mov byte ptr [rdx + 6152], 0
	jmp .L10124d
.L104e38:
	mov r11, rax
	add eax, 4
	cmp eax, r14d
	jg .L100c02
	movsxd rax, r11d
	cmp byte ptr [rbx + rax], -1
	jne .L100c02
	movzx r9d, byte ptr [rbx + rax + 1]
	mov esi, r9d
	mov edx, r9d
	not esi
	test sil, -16
	setne sil
	and r9d, -2
	cmp r9d, 226
	setne r9b
	test dl, 6
	je .L100c02
	and sil, r9b
	jne .L100c02
	xor r8b, dl
	cmp r8b, 1
	ja .L100c02
	movzx eax, byte ptr [rbx + rax + 2]
	mov edx, eax
	and edx, -16
	cmp edx, 240
	je .L100c02
	mov edx, eax
	and edx, 12
	cmp edx, 12
	je .L100c02
	cmp r10b, 16
	setb dl
	xor r10b, al
	cmp al, 16
	setb al
	test r10b, 12
	jne .L100c02
	xor dl, al
	jne .L100c02
	test r11d, r11d
	jne .L1013e7
	jmp .L100c02
	int3
	int3
	int3
	int3
	int3
	.size drmp3dec_decode_frame, . - drmp3dec_decode_frame
.endif

// Reads the side information of a Layer III frame.
.ifndef FROM_C_drmp3_L3_read_side_info
	.section .text.drmp3_L3_read_side_info,"ax",@progbits
	.globl drmp3_L3_read_side_info
	.type drmp3_L3_read_side_info,@function
drmp3_L3_read_side_info:
	push rbp
	push r15
	push r14
	push r13
	push r12
	push rbx
	xor r9d, r9d
	cmp byte ptr [rdx + 3], -64
	movzx eax, byte ptr [rdx + 2]
	mov r13d, 0
	mov ecx, 514
	mov qword ptr [rsp - 48], rdx
	mov r10d, dword ptr [rdi + 8]
	mov r15, qword ptr [rdi]
	adc r13d, 1
	bextr eax, eax, ecx
	movzx ecx, byte ptr [rdx + 1]
	mov edx, 259
	bextr edx, ecx, edx
	bt ecx, 4
	adc edx, 0
	lea r8d, [rdx + 2*rdx]
	add r8d, eax
	cmp r8d, 1
	adc r8d, -1
	test cl, 8
	jne .L104fd6
	lea ecx, [r10 + r13 + 8]
	xor r9d, r9d
	mov eax, 0
	mov dword ptr [rdi + 8], ecx
	mov r12d, dword ptr [rdi + 12]
	cmp ecx, r12d
	jg .L1050a6
	mov eax, r10d
	mov edx, r13d
	and r10d, 7
	mov r11d, 255
	sar eax, 3
	or edx, 8
	shrx r11d, r11d, r10d
	cdqe
	add edx, r10d
	movzx ebx, byte ptr [r15 + rax]
	and r11d, ebx
	xor ebx, ebx
	cmp edx, 9
	jb .L10509c
	lea rax, [rax + r15 + 1]
	add r10d, r13d
	xor ebx, ebx
	.byte 0x0f,0x1f,0x40,0x00
.L104fb0:
	mov edx, r10d
	shlx r10d, r11d, r10d
	movzx r11d, byte ptr [rax]
	inc rax
	or ebx, r10d
	lea r10d, [rdx - 8]
	add edx, 8
	cmp edx, 16
	ja .L104fb0
	neg r10d
	jmp .L10509f
.L104fd6:
	lea r11d, [r10 + 9]
	add r13d, r13d
	mov dword ptr [rdi + 8], r11d
	mov r12d, dword ptr [rdi + 12]
	cmp r11d, r12d
	jg .L105022
	mov eax, r10d
	and r10b, 7
	mov edx, 255
	sar eax, 3
	shrx edx, edx, r10d
	cdqe
	movzx ecx, byte ptr [r15 + rax]
	movzx eax, byte ptr [r15 + rax + 1]
	and edx, ecx
	lea ecx, [r10 + 1]
	xor r10b, 7
	shlx ecx, edx, ecx
	shrx r9d, eax, r10d
	or r9d, ecx
.L105022:
	mov qword ptr [rsp - 32], r9
	lea ecx, [r13 + r11 + 7]
	xor r9d, r9d
	mov dword ptr [rdi + 8], ecx
	cmp ecx, r12d
	jg .L1050b0
	mov eax, r11d
	and r11d, 7
	mov edx, 255
	sar eax, 3
	shrx edx, edx, r11d
	lea r10d, [r13 + r11 - 1]
	cdqe
	movzx r9d, byte ptr [r15 + rax]
	and edx, r9d
	lea r9, [r15 + rax + 1]
	xor eax, eax
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L105070:
	shlx edx, edx, r10d
	mov r11d, r10d
	or eax, edx
	movzx edx, byte ptr [r9]
	lea r10d, [r11 - 8]
	inc r9
	add r11d, 8
	cmp r11d, 16
	ja .L105070
	neg r10b
	shrx r9d, edx, r10d
	or r9d, eax
	jmp .L1050b0
.L10509c:
	xor r10d, r10d
.L10509f:
	shrx eax, r11d, r10d
	or eax, ebx
.L1050a6:
	shrx eax, eax, r13d
	mov qword ptr [rsp - 32], rax
.L1050b0:
	movsxd rax, r8d
	lea r8, [rip + mp3_data_34812d0]
	lea r10, [rip + mp3_data_34814d0]
	xor r11d, r11d
	mov ebx, 255
	mov ebp, r9d
	lea rdx, [rax + 2*rax]
	lea rdx, [r8 + 8*rdx]
	lea r8, [rip + mp3_data_3481390]
	sub rdx, rax
	shl rax, 3
	lea rax, [rax + 4*rax]
	mov qword ptr [rsp - 8], rdx
	add r10, rax
	add r8, rax
	mov qword ptr [rsp - 24], r10
	mov qword ptr [rsp - 16], r8
	jmp .L105148
	nop dword ptr [rax]
.L105100:
	mov eax, r8d
	and r8b, 7
	sar eax, 3
	shrx edx, ebx, r8d
	xor r8b, 7
	cdqe
	movzx eax, byte ptr [r15 + rax]
	and edx, eax
	shrx eax, edx, r8d
.L105121:
	mov byte ptr [rsi + 30], al
	mov eax, ebp
	movzx edx, r14w
	shl ebp, 4
	shr eax, 12
	add r11d, edx
	mov r9d, ebp
	and al, 15
	mov byte ptr [rsi + 31], al
	add rsi, 32
	dec r13d
	je .L1057bb
.L105148:
	mov rax, qword ptr [rsp - 48]
	shl ebp, 4
	mov r14d, 0
	cmp byte ptr [rax + 3], -64
	cmovb ebp, r9d
	lea r9d, [rcx + 12]
	mov dword ptr [rdi + 8], r9d
	cmp r9d, r12d
	jg .L1051cc
	mov eax, ecx
	mov r8d, ecx
	sar eax, 3
	and r8d, 7
	cdqe
	shrx r10d, ebx, r8d
	lea r14d, [r8 + 4]
	add r8d, 20
	xor ebx, ebx
	movzx edx, byte ptr [r15 + rax]
	and r10d, edx
	lea rdx, [r15 + rax + 1]
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1051a0:
	shlx eax, r10d, r14d
	movzx r10d, byte ptr [rdx]
	inc rdx
	add r14d, -8
	add r8d, -8
	or ebx, eax
	cmp r8d, 16
	ja .L1051a0
	neg r14b
	shrx r14d, r10d, r14d
	or r14d, ebx
	mov ebx, 255
.L1051cc:
	lea r8d, [rcx + 21]
	mov word ptr [rsi + 8], r14w
	mov dword ptr [rdi + 8], r8d
	cmp r8d, r12d
	jle .L1051f0
	mov word ptr [rsi + 10], 0
	jmp .L105232
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1051f0:
	mov eax, r9d
	and r9b, 7
	sar eax, 3
	shrx r10d, ebx, r9d
	cdqe
	movzx edx, byte ptr [r15 + rax]
	movzx eax, byte ptr [r15 + rax + 1]
	and r10d, edx
	lea edx, [r9 + 1]
	xor r9b, 7
	shlx edx, r10d, edx
	shrx eax, eax, r9d
	or eax, edx
	mov word ptr [rsi + 10], ax
	cmp eax, 288
	ja .L1057d7
.L105232:
	add ecx, 29
	xor r9d, r9d
	mov dword ptr [rdi + 8], ecx
	cmp ecx, r12d
	jg .L105281
	mov eax, r8d
	and r8d, 7
	sar eax, 3
	movsxd rdx, eax
	shrx eax, ebx, r8d
	movzx r10d, byte ptr [r15 + rdx]
	and eax, r10d
	test r8d, r8d
	je .L105274
	shlx r9d, eax, r8d
	movzx eax, byte ptr [r15 + rdx + 1]
	mov edx, 8
	sub edx, r8d
	jmp .L105276
.L105274:
	xor edx, edx
.L105276:
	shrx eax, eax, edx
	or eax, r9d
	mov r9d, eax
.L105281:
	mov rdx, qword ptr [rsp - 48]
	mov byte ptr [rsi + 14], r9b
	xor eax, eax
	mov qword ptr [rsp - 40], r13
	test byte ptr [rdx + 1], 8
	sete al
	xor r13d, r13d
	lea edx, [rax + 4*rax]
	lea r9d, [rcx + rdx + 4]
	mov dword ptr [rdi + 8], r9d
	cmp r9d, r12d
	jg .L1052ec
	lea edx, [rax + 4*rax + 4]
	mov eax, ecx
	and ecx, 7
	sar eax, 3
	add edx, ecx
	movsxd r8, eax
	shrx eax, ebx, ecx
	movzx r10d, byte ptr [r15 + r8]
	and eax, r10d
	cmp edx, 9
	jb .L1052dd
	add edx, -8
	shlx r13d, eax, edx
	movzx eax, byte ptr [r15 + r8 + 1]
.L1052dd:
	mov cl, 8
	sub cl, dl
	shrx eax, eax, ecx
	or eax, r13d
	mov r13d, eax
.L1052ec:
	mov rax, qword ptr [rsp - 8]
	lea r10d, [r9 + 1]
	mov word ptr [rsi + 12], r13w
	mov qword ptr [rsi], rax
	mov word ptr [rsi + 17], 22
	mov dword ptr [rdi + 8], r10d
	cmp r9d, r12d
	jge .L105380
	mov eax, r9d
	mov ecx, r9d
	sar eax, 3
	and cl, 7
	cdqe
	shrx edx, ebx, ecx
	xor cl, 7
	movzx eax, byte ptr [r15 + rax]
	and edx, eax
	shrx eax, edx, ecx
	test eax, eax
	je .L105380
	lea ecx, [r9 + 3]
	mov dword ptr [rdi + 8], ecx
	cmp ecx, r12d
	jg .L1057d3
	mov eax, r10d
	and r10d, 7
	sar eax, 3
	movsxd rdx, eax
	shrx eax, ebx, r10d
	movzx r8d, byte ptr [r15 + rdx]
	and eax, r8d
	cmp r10d, 7
	jne .L1054af
	mov r8d, eax
	mov r10d, 1
	add r8d, eax
	movzx eax, byte ptr [r15 + rdx + 1]
	jmp .L1054b6
	nop dword ptr [rax]
.L105380:
	lea r8d, [r9 + 16]
	xor ecx, ecx
	mov word ptr [rsi + 15], 0
	mov dword ptr [rdi + 8], r8d
	cmp r8d, r12d
	jg .L1053e8
	mov eax, r10d
	and r10d, 7
	sar eax, 3
	shrx ecx, ebx, r10d
	lea ebx, [r10 + 7]
	add r10d, 23
	cdqe
	movzx edx, byte ptr [r15 + rax]
	lea rax, [r15 + rax + 1]
	and ecx, edx
	xor edx, edx
	.byte 0x0f,0x1f,0x40,0x00
.L1053c0:
	shlx ecx, ecx, ebx
	add ebx, -8
	add r10d, -8
	or edx, ecx
	movzx ecx, byte ptr [rax]
	inc rax
	cmp r10d, 16
	ja .L1053c0
	neg bl
	shrx ecx, ecx, ebx
	mov ebx, 255
	or ecx, edx
.L1053e8:
	lea eax, [r9 + 20]
	xor r10d, r10d
	mov dword ptr [rdi + 8], eax
	cmp eax, r12d
	jg .L10543a
	sar r8d, 3
	and r9d, 7
	movsxd rdx, r8d
	shrx eax, ebx, r9d
	movzx r8d, byte ptr [r15 + rdx]
	and eax, r8d
	cmp r9d, 5
	jb .L105426
	add r9d, -4
	shlx r10d, eax, r9d
	movzx eax, byte ptr [r15 + rdx + 1]
	jmp .L10542a
.L105426:
	add r9d, 4
.L10542a:
	mov dl, 8
	sub dl, r9b
	shrx eax, eax, edx
	or eax, r10d
	mov r10d, eax
.L10543a:
	mov byte ptr [rsi + 22], r10b
	xor r9d, r9d
	mov r8d, dword ptr [rdi + 8]
	mov rax, qword ptr [rdi]
	lea edx, [r8 + 3]
	mov dword ptr [rdi + 8], edx
	cmp edx, dword ptr [rdi + 12]
	jg .L1054a2
	mov edx, r8d
	and r8d, 7
	sar edx, 3
	movsxd r10, edx
	mov edx, 255
	movzx ebx, byte ptr [rax + r10]
	shrx edx, edx, r8d
	and edx, ebx
	cmp r8d, 6
	jb .L105489
	add r8d, -5
	shlx r9d, edx, r8d
	movzx edx, byte ptr [rax + r10 + 1]
	jmp .L10548d
.L105489:
	add r8d, 3
.L10548d:
	mov al, 8
	mov ebx, 255
	sub al, r8b
	shrx eax, edx, eax
	or eax, r9d
	mov r9d, eax
.L1054a2:
	mov byte ptr [rsi + 23], r9b
	mov byte ptr [rsi + 24], -1
	jmp .L1056f4
.L1054af:
	add r10d, 2
	xor r8d, r8d
.L1054b6:
	mov dl, 8
	sub dl, r10b
	shrx edx, eax, edx
	or edx, r8d
	mov byte ptr [rsi + 15], dl
	test dl, dl
	je .L1057d7
	add r9d, 4
	mov dword ptr [rdi + 8], r9d
	cmp r9d, r12d
	jle .L1054f2
	mov byte ptr [rsi + 16], 0
	mov word ptr [rsi + 22], 65287
	cmp dl, 2
	jne .L10555d
	and ebp, 3855
	jmp .L105547
.L1054f2:
	mov eax, ecx
	and cl, 7
	sar eax, 3
	shrx r8d, ebx, ecx
	xor cl, 7
	cdqe
	movzx eax, byte ptr [r15 + rax]
	and r8d, eax
	shrx eax, r8d, ecx
	mov byte ptr [rsi + 16], al
	mov word ptr [rsi + 22], 65287
	cmp dl, 2
	jne .L10555d
	and ebp, 3855
	test eax, eax
	je .L105547
	mov rax, qword ptr [rsp - 24]
	mov cl, 30
	mov qword ptr [rsi], rax
	mov rax, qword ptr [rsp - 48]
	movzx eax, byte ptr [rax + 1]
	and al, 8
	shr al, 3
	add al, al
	add al, 6
	jmp .L105557
.L105547:
	mov rax, qword ptr [rsp - 16]
	mov byte ptr [rsi + 22], 8
	mov cl, 39
	mov qword ptr [rsi], rax
	xor eax, eax
.L105557:
	mov byte ptr [rsi + 17], al
	mov byte ptr [rsi + 18], cl
.L10555d:
	mov r8d, dword ptr [rdi + 8]
	mov r10, qword ptr [rdi]
	xor ecx, ecx
	lea r9d, [r8 + 10]
	mov dword ptr [rdi + 8], r9d
	mov r15d, dword ptr [rdi + 12]
	cmp r9d, r15d
	jg .L1055cb
	mov eax, r8d
	mov ecx, r8d
	sar eax, 3
	and ecx, 7
	cdqe
	shrx r12d, ebx, ecx
	lea ebx, [rcx + 2]
	add ecx, 18
	movzx edx, byte ptr [r10 + rax]
	lea rax, [r10 + rax + 1]
	and r12d, edx
	xor edx, edx
	nop
.L1055a0:
	shlx r12d, r12d, ebx
	add ebx, -8
	add ecx, -8
	or edx, r12d
	movzx r12d, byte ptr [rax]
	inc rax
	cmp ecx, 16
	ja .L1055a0
	neg bl
	shrx ecx, r12d, ebx
	mov ebx, 255
	or ecx, edx
	shl ecx, 5
.L1055cb:
	add r8d, 13
	xor r12d, r12d
	mov dword ptr [rdi + 8], r8d
	cmp r8d, r15d
	jg .L105620
	mov eax, r9d
	and r9d, 7
	sar eax, 3
	movsxd rdx, eax
	shrx eax, ebx, r9d
	movzx r8d, byte ptr [r10 + rdx]
	and eax, r8d
	cmp r9d, 6
	jb .L10560c
	add r9d, -5
	shlx r12d, eax, r9d
	movzx eax, byte ptr [r10 + rdx + 1]
	jmp .L105610
.L10560c:
	add r9d, 3
.L105610:
	mov dl, 8
	sub dl, r9b
	shrx eax, eax, edx
	or eax, r12d
	mov r12d, eax
.L105620:
	mov byte ptr [rsi + 25], r12b
	xor r9d, r9d
	mov r8d, dword ptr [rdi + 8]
	mov rax, qword ptr [rdi]
	lea edx, [r8 + 3]
	mov dword ptr [rdi + 8], edx
	cmp edx, dword ptr [rdi + 12]
	jg .L105688
	mov edx, r8d
	and r8d, 7
	sar edx, 3
	movsxd r10, edx
	mov edx, 255
	movzx ebx, byte ptr [rax + r10]
	shrx edx, edx, r8d
	and edx, ebx
	cmp r8d, 6
	jb .L10566f
	add r8d, -5
	shlx r9d, edx, r8d
	movzx edx, byte ptr [rax + r10 + 1]
	jmp .L105673
.L10566f:
	add r8d, 3
.L105673:
	mov al, 8
	mov ebx, 255
	sub al, r8b
	shrx eax, edx, eax
	or eax, r9d
	mov r9d, eax
.L105688:
	mov byte ptr [rsi + 26], r9b
	xor r9d, r9d
	mov r8d, dword ptr [rdi + 8]
	mov rax, qword ptr [rdi]
	lea edx, [r8 + 3]
	mov dword ptr [rdi + 8], edx
	cmp edx, dword ptr [rdi + 12]
	jg .L1056f0
	mov edx, r8d
	and r8d, 7
	sar edx, 3
	movsxd r10, edx
	mov edx, 255
	movzx ebx, byte ptr [rax + r10]
	shrx edx, edx, r8d
	and edx, ebx
	cmp r8d, 6
	jb .L1056d7
	add r8d, -5
	shlx r9d, edx, r8d
	movzx edx, byte ptr [rax + r10 + 1]
	jmp .L1056db
.L1056d7:
	add r8d, 3
.L1056db:
	mov al, 8
	mov ebx, 255
	sub al, r8b
	shrx eax, edx, eax
	or eax, r9d
	mov r9d, eax
.L1056f0:
	mov byte ptr [rsi + 27], r9b
.L1056f4:
	mov eax, ecx
	shr eax, 10
	mov byte ptr [rsi + 19], al
	mov eax, ecx
	and cl, 31
	shr eax, 5
	and al, 31
	mov byte ptr [rsi + 20], al
	mov byte ptr [rsi + 21], cl
	mov rcx, qword ptr [rsp - 48]
	test byte ptr [rcx + 1], 8
	jne .L105730
	mov ecx, dword ptr [rdi + 8]
	mov r15, qword ptr [rdi]
	mov r12d, dword ptr [rdi + 12]
	xor eax, eax
	cmp r13w, 500
	setae al
	jmp .L105766
	.byte 0x66,0x90
.L105730:
	mov edx, dword ptr [rdi + 8]
	mov r15, qword ptr [rdi]
	xor eax, eax
	lea ecx, [rdx + 1]
	mov dword ptr [rdi + 8], ecx
	mov r12d, dword ptr [rdi + 12]
	cmp edx, r12d
	jge .L105766
	mov eax, edx
	and dl, 7
	sar eax, 3
	shrx r8d, ebx, edx
	xor dl, 7
	cdqe
	movzx eax, byte ptr [r15 + rax]
	and r8d, eax
	shrx eax, r8d, edx
.L105766:
	mov r13, qword ptr [rsp - 40]
	lea r8d, [rcx + 1]
	mov byte ptr [rsi + 28], al
	mov dword ptr [rdi + 8], r8d
	cmp ecx, r12d
	jge .L1057a0
	mov eax, ecx
	mov edx, ecx
	sar eax, 3
	and dl, 7
	cdqe
	shrx r9d, ebx, edx
	xor dl, 7
	movzx eax, byte ptr [r15 + rax]
	and r9d, eax
	shrx eax, r9d, edx
	jmp .L1057a2
	.byte 0x66,0x90
.L1057a0:
	xor eax, eax
.L1057a2:
	add ecx, 2
	mov byte ptr [rsi + 29], al
	mov dword ptr [rdi + 8], ecx
	cmp ecx, r12d
	jle .L105100
	xor eax, eax
	jmp .L105121
.L1057bb:
	mov rdx, qword ptr [rsp - 32]
	add ecx, r11d
	lea eax, [r12 + 8*rdx]
	cmp ecx, eax
	mov eax, 4294967295
	cmovle eax, edx
	jmp .L1057dc
.L1057d3:
	mov byte ptr [rsi + 15], 0
.L1057d7:
	mov eax, 4294967295
.L1057dc:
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
	.size drmp3_L3_read_side_info, . - drmp3_L3_read_side_info
.endif

// Runs the synthesis filter over one granule.
.ifndef FROM_C_drmp3d_synth_granule
	.section .text.drmp3d_synth_granule,"ax",@progbits
	.globl drmp3d_synth_granule
	.type drmp3d_synth_granule,@function
drmp3d_synth_granule:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 792
	mov rbx, rsi
	mov r10, rdi
	mov r14d, edx
	mov qword ptr [rbp - 80], r8
	mov qword ptr [rbp - 56], rcx
	test ecx, ecx
	jle .L1063ca
	vbroadcastss xmm13, dword ptr [rip + mp3_int_aedb44]
	vbroadcastss xmm15, dword ptr [rip + mp3_int_aee0d0]
	vbroadcastss xmm4, dword ptr [rip + mp3_int_aee1c4]
	vbroadcastss xmm7, dword ptr [rip + mp3_int_aee020]
	vbroadcastss xmm9, dword ptr [rip + mp3_int_aeda30]
	vbroadcastss xmm2, dword ptr [rip + mp3_int_aee09c]
	mov ecx, dword ptr [rbp - 56]
	lea eax, [rdx - 3]
	xor r11d, r11d
	jmp .L10586c
	.byte 0x66,0x90
.L105860:
	inc r11
	cmp r11, rcx
	je .L1063ca
.L10586c:
	lea rsi, [r11 + 8*r11]
	xor edi, edi
	shl rsi, 8
	add rsi, rbx
	jmp .L105af6
	.byte 0x66,0x90
.L105880:
	vmovlps qword ptr [r8], xmm11
	vaddps xmm0, xmm8, xmmword ptr [rbp - 576]
	vmovlps qword ptr [r8 + 72], xmm0
	vmovaps xmm0, xmmword ptr [rbp - 688]
	vaddps xmm1, xmm0, xmmword ptr [rbp - 704]
	vmovlps qword ptr [r8 + 144], xmm1
	vmovaps xmm1, xmmword ptr [rbp - 560]
	vaddps xmm3, xmm8, xmm1
	vmovlps qword ptr [r8 + 216], xmm3
	vmovaps xmm3, xmmword ptr [rbp - 416]
	vmovsd xmm6, qword ptr [rbp - 816]
	vaddps xmm5, xmm5, xmm3
	vmovsd qword ptr [r8 + 288], xmm6
	vaddps xmm1, xmm1, xmm5
	vmovlps qword ptr [r8 + 360], xmm1
	vmovaps xmm1, xmmword ptr [rbp - 672]
	vaddps xmm0, xmm0, xmm1
	vmovlps qword ptr [r8 + 432], xmm0
	vmovaps xmm0, xmmword ptr [rbp - 544]
	vaddps xmm5, xmm5, xmm0
	vmovlps qword ptr [r8 + 504], xmm5
	vmovaps xmm5, xmmword ptr [rbp - 400]
	vmovsd xmm6, qword ptr [rbp - 800]
	vaddps xmm3, xmm3, xmm5
	vmovsd qword ptr [r8 + 576], xmm6
	vaddps xmm0, xmm0, xmm3
	vmovlps qword ptr [r8 + 648], xmm0
	vmovaps xmm0, xmmword ptr [rbp - 656]
	vaddps xmm1, xmm1, xmm0
	vmovlps qword ptr [r8 + 720], xmm1
	vmovaps xmm1, xmmword ptr [rbp - 528]
	vaddps xmm3, xmm3, xmm1
	vmovlps qword ptr [r8 + 792], xmm3
	vmovaps xmm3, xmmword ptr [rbp - 384]
	vmovsd xmm6, qword ptr [rbp - 784]
	vaddps xmm5, xmm5, xmm3
	vmovsd qword ptr [r8 + 864], xmm6
	vaddps xmm1, xmm1, xmm5
	vmovlps qword ptr [r8 + 936], xmm1
	vmovaps xmm1, xmmword ptr [rbp - 640]
	vaddps xmm0, xmm0, xmm1
	vmovlps qword ptr [r8 + 1008], xmm0
	vmovaps xmm0, xmmword ptr [rbp - 512]
	vaddps xmm5, xmm5, xmm0
	vmovlps qword ptr [r8 + 1080], xmm5
	vmovaps xmm5, xmmword ptr [rbp - 368]
	vmovsd xmm6, qword ptr [rbp - 768]
	vaddps xmm3, xmm3, xmm5
	vmovsd qword ptr [r8 + 1152], xmm6
	vaddps xmm0, xmm0, xmm3
	vmovlps qword ptr [r8 + 1224], xmm0
	vmovaps xmm0, xmmword ptr [rbp - 624]
	vaddps xmm1, xmm1, xmm0
	vmovlps qword ptr [r8 + 1296], xmm1
	vmovaps xmm1, xmmword ptr [rbp - 496]
	vaddps xmm3, xmm3, xmm1
	vmovlps qword ptr [r8 + 1368], xmm3
	vmovaps xmm3, xmmword ptr [rbp - 352]
	vmovsd xmm6, qword ptr [rbp - 752]
	vaddps xmm5, xmm5, xmm3
	vmovsd qword ptr [r8 + 1440], xmm6
	vaddps xmm1, xmm1, xmm5
	vmovlps qword ptr [r8 + 1512], xmm1
	vmovaps xmm1, xmmword ptr [rbp - 608]
	vaddps xmm0, xmm0, xmm1
	vmovlps qword ptr [r8 + 1584], xmm0
	vmovaps xmm0, xmmword ptr [rbp - 480]
	vaddps xmm5, xmm5, xmm0
	vmovlps qword ptr [r8 + 1656], xmm5
	vmovaps xmm5, xmmword ptr [rbp - 336]
	vmovsd xmm6, qword ptr [rbp - 736]
	vaddps xmm3, xmm3, xmm5
	vmovsd qword ptr [r8 + 1728], xmm6
	vaddps xmm0, xmm0, xmm3
	vmovlps qword ptr [r8 + 1800], xmm0
	vmovaps xmm0, xmmword ptr [rbp - 592]
	vaddps xmm1, xmm1, xmm0
	vmovlps qword ptr [r8 + 1872], xmm1
	vmovaps xmm1, xmmword ptr [rbp - 464]
	vaddps xmm3, xmm3, xmm1
	vaddps xmm1, xmm5, xmm1
	vmovlps qword ptr [r8 + 1944], xmm3
	vmovsd xmm3, qword ptr [rbp - 720]
	vmovsd qword ptr [r8 + 2016], xmm3
	vmovlps qword ptr [r8 + 2088], xmm1
	vmovlps qword ptr [r8 + 2160], xmm0
	vmovlps qword ptr [r8 + 2232], xmm5
.L105ae9:
	add rdi, 4
	cmp rdi, r14
	jae .L105860
.L105af6:
	vmovups xmm8, xmmword ptr [rsi + 4*rdi + 1080]
	vmovups xmm11, xmmword ptr [rsi + 4*rdi + 1152]
	vbroadcastss xmm0, dword ptr [rip + mp3_int_aedd38]
	vmovups xmm5, xmmword ptr [rsi + 4*rdi]
	vmovups xmm14, xmmword ptr [rsi + 4*rdi + 2232]
	vbroadcastss xmm3, dword ptr [rip + mp3_int_aede14]
	vbroadcastss xmm6, dword ptr [rip + mp3_int_aeded4]
	lea r8, [rsi + 4*rdi]
	xor r15d, r15d
	vaddps xmm1, xmm8, xmm11
	vsubps xmm8, xmm8, xmm11
	vaddps xmm11, xmm14, xmm5
	vsubps xmm5, xmm5, xmm14
	vmulps xmm8, xmm8, xmm0
	vbroadcastss xmm0, dword ptr [rip + mp3_int_aedaf0]
	vaddps xmm14, xmm11, xmm1
	vsubps xmm1, xmm11, xmm1
	vmovaps xmmword ptr [rbp - 832], xmm14
	vmulps xmm5, xmm5, xmm0
	vbroadcastss xmm0, dword ptr [rip + mp3_int_aedbfc]
	vmulps xmm1, xmm1, xmm0
	vmovaps xmmword ptr [rbp - 704], xmm1
	vaddps xmm1, xmm8, xmm5
	vmovaps xmmword ptr [rbp - 576], xmm1
	vsubps xmm1, xmm5, xmm8
	vmulps xmm1, xmm1, xmm0
	vbroadcastss xmm0, dword ptr [rip + mp3_int_aeda8c]
	vmovaps xmmword ptr [rbp - 448], xmm1
	vmovups xmm5, xmmword ptr [rsi + 4*rdi + 1008]
	vmovups xmm8, xmmword ptr [rsi + 4*rdi + 1224]
	vmovups xmm1, xmmword ptr [rsi + 4*rdi + 72]
	vmovups xmm11, xmmword ptr [rsi + 4*rdi + 2160]
	vaddps xmm14, xmm8, xmm5
	vsubps xmm5, xmm5, xmm8
	vaddps xmm8, xmm11, xmm1
	vsubps xmm1, xmm1, xmm11
	vmulps xmm5, xmm5, xmm0
	vbroadcastss xmm0, dword ptr [rip + mp3_int_aedd00]
	vaddps xmm11, xmm14, xmm8
	vsubps xmm8, xmm8, xmm14
	vmovaps xmmword ptr [rbp - 816], xmm11
	vmulps xmm1, xmm1, xmm0
	vbroadcastss xmm0, dword ptr [rip + mp3_int_aee2a0]
	vmulps xmm8, xmm8, xmm0
	vmovaps xmmword ptr [rbp - 688], xmm8
	vaddps xmm8, xmm5, xmm1
	vsubps xmm1, xmm1, xmm5
	vmulps xmm1, xmm1, xmm0
	vmovaps xmmword ptr [rbp - 560], xmm8
	vbroadcastss xmm0, dword ptr [rip + mp3_int_aee054]
	vmovaps xmmword ptr [rbp - 432], xmm1
	vmovups xmm5, xmmword ptr [rsi + 4*rdi + 936]
	vmovups xmm8, xmmword ptr [rsi + 4*rdi + 1296]
	vmovups xmm1, xmmword ptr [rsi + 4*rdi + 144]
	vmovups xmm11, xmmword ptr [rsi + 4*rdi + 2088]
	vaddps xmm14, xmm8, xmm5
	vsubps xmm5, xmm5, xmm8
	vaddps xmm8, xmm11, xmm1
	vsubps xmm1, xmm1, xmm11
	vmulps xmm5, xmm5, xmm0
	vbroadcastss xmm0, dword ptr [rip + mp3_int_aedfd0]
	vaddps xmm11, xmm14, xmm8
	vsubps xmm8, xmm8, xmm14
	vmovaps xmmword ptr [rbp - 800], xmm11
	vmulps xmm1, xmm1, xmm0
	vbroadcastss xmm0, dword ptr [rip + mp3_int_aedfd4]
	vmulps xmm8, xmm8, xmm0
	vmovaps xmmword ptr [rbp - 672], xmm8
	vaddps xmm8, xmm5, xmm1
	vsubps xmm1, xmm1, xmm5
	vmulps xmm1, xmm1, xmm0
	vmovaps xmmword ptr [rbp - 544], xmm8
	vbroadcastss xmm0, dword ptr [rip + mp3_int_aee2a4]
	vmovaps xmmword ptr [rbp - 416], xmm1
	vmovups xmm5, xmmword ptr [rsi + 4*rdi + 864]
	vmovups xmm8, xmmword ptr [rsi + 4*rdi + 1368]
	vmovups xmm1, xmmword ptr [rsi + 4*rdi + 216]
	vmovups xmm11, xmmword ptr [rsi + 4*rdi + 2016]
	vaddps xmm14, xmm8, xmm5
	vsubps xmm5, xmm5, xmm8
	vaddps xmm8, xmm11, xmm1
	vsubps xmm1, xmm1, xmm11
	vmulps xmm5, xmm5, xmm0
	vbroadcastss xmm0, dword ptr [rip + mp3_int_aee258]
	vaddps xmm11, xmm14, xmm8
	vsubps xmm8, xmm8, xmm14
	vmovaps xmmword ptr [rbp - 784], xmm11
	vmulps xmm1, xmm1, xmm0
	vbroadcastss xmm0, dword ptr [rip + mp3_int_aedb7c]
	vmulps xmm8, xmm8, xmm0
	vmovaps xmmword ptr [rbp - 656], xmm8
	vaddps xmm8, xmm5, xmm1
	vsubps xmm1, xmm1, xmm5
	vmulps xmm1, xmm1, xmm0
	vmovaps xmmword ptr [rbp - 528], xmm8
	vbroadcastss xmm0, dword ptr [rip + mp3_int_aedd04]
	vmovaps xmmword ptr [rbp - 400], xmm1
	vmovups xmm5, xmmword ptr [rsi + 4*rdi + 792]
	vmovups xmm8, xmmword ptr [rsi + 4*rdi + 1440]
	vmovups xmm1, xmmword ptr [rsi + 4*rdi + 288]
	vmovups xmm11, xmmword ptr [rsi + 4*rdi + 1944]
	vaddps xmm14, xmm8, xmm5
	vsubps xmm5, xmm5, xmm8
	vaddps xmm8, xmm11, xmm1
	vsubps xmm1, xmm1, xmm11
	vmulps xmm5, xmm5, xmm0
	vbroadcastss xmm0, dword ptr [rip + mp3_int_aee058]
	vaddps xmm11, xmm14, xmm8
	vsubps xmm8, xmm8, xmm14
	vmovaps xmmword ptr [rbp - 768], xmm11
	vmulps xmm1, xmm1, xmm0
	vbroadcastss xmm0, dword ptr [rip + mp3_int_aee2a8]
	vmulps xmm8, xmm8, xmm0
	vmovaps xmmword ptr [rbp - 640], xmm8
	vaddps xmm8, xmm5, xmm1
	vsubps xmm1, xmm1, xmm5
	vmulps xmm1, xmm1, xmm0
	vmovaps xmmword ptr [rbp - 512], xmm8
	vbroadcastss xmm0, dword ptr [rip + mp3_int_aee104]
	vmovaps xmmword ptr [rbp - 384], xmm1
	vmovups xmm5, xmmword ptr [rsi + 4*rdi + 720]
	vmovups xmm8, xmmword ptr [rsi + 4*rdi + 1512]
	vmovups xmm1, xmmword ptr [rsi + 4*rdi + 360]
	vmovups xmm11, xmmword ptr [rsi + 4*rdi + 1872]
	vaddps xmm14, xmm8, xmm5
	vsubps xmm5, xmm5, xmm8
	vaddps xmm8, xmm11, xmm1
	vsubps xmm1, xmm1, xmm11
	vmulps xmm5, xmm5, xmm0
	vbroadcastss xmm0, dword ptr [rip + mp3_int_aedc84]
	vaddps xmm11, xmm14, xmm8
	vsubps xmm8, xmm8, xmm14
	vmovaps xmmword ptr [rbp - 752], xmm11
	vmulps xmm1, xmm1, xmm0
	vbroadcastss xmm0, dword ptr [rip + mp3_int_aedc34]
	vmulps xmm8, xmm8, xmm0
	vmovaps xmmword ptr [rbp - 624], xmm8
	vaddps xmm8, xmm5, xmm1
	vsubps xmm1, xmm1, xmm5
	vmulps xmm1, xmm1, xmm0
	vmovaps xmmword ptr [rbp - 496], xmm8
	vbroadcastss xmm0, dword ptr [rip + mp3_int_aedaf4]
	vmovaps xmmword ptr [rbp - 368], xmm1
	vmovups xmm5, xmmword ptr [rsi + 4*rdi + 648]
	vmovups xmm8, xmmword ptr [rsi + 4*rdi + 1584]
	vmovups xmm1, xmmword ptr [rsi + 4*rdi + 432]
	vmovups xmm11, xmmword ptr [rsi + 4*rdi + 1800]
	vaddps xmm14, xmm8, xmm5
	vsubps xmm5, xmm5, xmm8
	vaddps xmm8, xmm11, xmm1
	vsubps xmm1, xmm1, xmm11
	vmulps xmm5, xmm5, xmm0
	vbroadcastss xmm0, dword ptr [rip + mp3_int_aee05c]
	vaddps xmm11, xmm14, xmm8
	vsubps xmm8, xmm8, xmm14
	vmovaps xmmword ptr [rbp - 736], xmm11
	vmulps xmm1, xmm1, xmm0
	vbroadcastss xmm0, dword ptr [rip + mp3_int_aeda2c]
	vmulps xmm8, xmm8, xmm0
	vmovaps xmmword ptr [rbp - 608], xmm8
	vaddps xmm8, xmm5, xmm1
	vsubps xmm1, xmm1, xmm5
	vmulps xmm1, xmm1, xmm0
	vmovaps xmmword ptr [rbp - 480], xmm8
	vbroadcastss xmm0, dword ptr [rip + mp3_int_aee140]
	vmovaps xmmword ptr [rbp - 352], xmm1
	vmovups xmm1, xmmword ptr [rsi + 4*rdi + 504]
	vmovups xmm5, xmmword ptr [rsi + 4*rdi + 576]
	vmovups xmm8, xmmword ptr [rsi + 4*rdi + 1656]
	vmovups xmm11, xmmword ptr [rsi + 4*rdi + 1728]
	vaddps xmm14, xmm8, xmm5
	vsubps xmm5, xmm5, xmm8
	vaddps xmm8, xmm11, xmm1
	vsubps xmm1, xmm1, xmm11
	vmulps xmm5, xmm5, xmm0
	vmulps xmm1, xmm1, xmm3
	vaddps xmm11, xmm14, xmm8
	vsubps xmm8, xmm8, xmm14
	vaddps xmm3, xmm5, xmm1
	vsubps xmm1, xmm1, xmm5
	vmulps xmm8, xmm8, xmm6
	vmovaps xmmword ptr [rbp - 720], xmm11
	vmulps xmm1, xmm1, xmm6
	vmovaps xmmword ptr [rbp - 592], xmm8
	vmovaps xmmword ptr [rbp - 464], xmm3
	vmovaps xmmword ptr [rbp - 336], xmm1
	.byte 0x66,0x90
.L105f90:
	vmovaps xmm12, xmm13
	vmovaps xmm13, xmm2
	vmovaps xmm2, xmm9
	vmovaps xmm9, xmm7
	vmovaps xmm7, xmm4
	vmovaps xmm4, xmm15
	vmovaps xmm1, xmmword ptr [rbp + r15 - 832]
	vmovaps xmm15, xmmword ptr [rbp + r15 - 720]
	vmovaps xmm5, xmmword ptr [rbp + r15 - 816]
	vmovaps xmm8, xmmword ptr [rbp + r15 - 800]
	vmovaps xmm6, xmmword ptr [rbp + r15 - 752]
	vmovaps xmm11, xmmword ptr [rbp + r15 - 784]
	vmovaps xmm14, xmmword ptr [rbp + r15 - 768]
	vmovaps xmm10, xmmword ptr [rbp + r15 - 736]
	vsubps xmm0, xmm1, xmm15
	vaddps xmm1, xmm15, xmm1
	vsubps xmm15, xmm5, xmm10
	vsubps xmm3, xmm8, xmm6
	vaddps xmm6, xmm8, xmm6
	vsubps xmm8, xmm11, xmm14
	vaddps xmm10, xmm10, xmm5
	vaddps xmm11, xmm11, xmm14
	vsubps xmm5, xmm1, xmm11
	vaddps xmm1, xmm11, xmm1
	vsubps xmm11, xmm10, xmm6
	vaddps xmm6, xmm10, xmm6
	vaddps xmm10, xmm6, xmm1
	vsubps xmm1, xmm1, xmm6
	vaddps xmm6, xmm15, xmm0
	vmovaps xmmword ptr [rbp + r15 - 832], xmm10
	vbroadcastss xmm10, dword ptr [rip + mp3_int_aedc00]
	vmulps xmm1, xmm10, xmm1
	vmovaps xmmword ptr [rbp + r15 - 768], xmm1
	vaddps xmm1, xmm8, xmm3
	vaddps xmm3, xmm15, xmm3
	vaddps xmm8, xmm11, xmm5
	vmovaps xmm15, xmm4
	vmovaps xmm4, xmm7
	vmovaps xmm7, xmm9
	vmovaps xmm9, xmm2
	vmovaps xmm2, xmm13
	vmovaps xmm13, xmm12
	vbroadcastss xmm12, dword ptr [rip + mp3_int_aedfd8]
	vmulps xmm3, xmm10, xmm3
	vmulps xmm8, xmm8, xmm10
	vmulps xmm10, xmm13, xmm6
	vsubps xmm1, xmm1, xmm10
	vsubps xmm11, xmm0, xmm3
	vaddps xmm0, xmm0, xmm3
	vmulps xmm10, xmm15, xmm1
	vaddps xmm6, xmm10, xmm6
	vaddps xmm3, xmm0, xmm6
	vmulps xmm10, xmm13, xmm6
	vsubps xmm0, xmm0, xmm6
	vmulps xmm3, xmm3, xmm4
	vsubps xmm1, xmm1, xmm10
	vmovaps xmmword ptr [rbp + r15 - 816], xmm3
	vaddps xmm3, xmm8, xmm5
	vmulps xmm3, xmm3, xmm7
	vmovaps xmmword ptr [rbp + r15 - 800], xmm3
	vsubps xmm3, xmm11, xmm1
	vaddps xmm1, xmm11, xmm1
	vmulps xmm3, xmm9, xmm3
	vmulps xmm1, xmm1, xmm2
	vmovaps xmmword ptr [rbp + r15 - 784], xmm3
	vmovaps xmmword ptr [rbp + r15 - 752], xmm1
	vsubps xmm1, xmm5, xmm8
	vbroadcastss xmm5, dword ptr [rip + mp3_int_aee144]
	vmulps xmm1, xmm12, xmm1
	vmovaps xmmword ptr [rbp + r15 - 736], xmm1
	vmulps xmm0, xmm0, xmm5
	vmovaps xmmword ptr [rbp + r15 - 720], xmm0
	sub r15, -128
	cmp r15d, 512
	jne .L105f90
	vmovaps xmm5, xmmword ptr [rbp - 432]
	vmovaps xmm11, xmmword ptr [rbp - 832]
	vaddps xmm8, xmm5, xmmword ptr [rbp - 448]
	cmp rdi, rax
	ja .L105880
	vmovups xmmword ptr [r8], xmm11
	vaddps xmm0, xmm8, xmmword ptr [rbp - 576]
	vmovups xmmword ptr [r8 + 72], xmm0
	vmovaps xmm0, xmmword ptr [rbp - 688]
	vaddps xmm1, xmm0, xmmword ptr [rbp - 704]
	vmovups xmmword ptr [r8 + 144], xmm1
	vmovaps xmm1, xmmword ptr [rbp - 560]
	vaddps xmm3, xmm8, xmm1
	vmovups xmmword ptr [r8 + 216], xmm3
	vmovaps xmm6, xmmword ptr [rbp - 416]
	vmovaps xmm3, xmmword ptr [rbp - 816]
	vaddps xmm5, xmm5, xmm6
	vmovups xmmword ptr [r8 + 288], xmm3
	vaddps xmm1, xmm1, xmm5
	vmovups xmmword ptr [r8 + 360], xmm1
	vmovaps xmm1, xmmword ptr [rbp - 672]
	vaddps xmm0, xmm0, xmm1
	vmovups xmmword ptr [r8 + 432], xmm0
	vmovaps xmm0, xmmword ptr [rbp - 544]
	vaddps xmm3, xmm5, xmm0
	vmovups xmmword ptr [r8 + 504], xmm3
	vmovaps xmm5, xmmword ptr [rbp - 400]
	vmovaps xmm3, xmmword ptr [rbp - 800]
	vaddps xmm6, xmm6, xmm5
	vmovups xmmword ptr [r8 + 576], xmm3
	vaddps xmm0, xmm0, xmm6
	vmovups xmmword ptr [r8 + 648], xmm0
	vmovaps xmm0, xmmword ptr [rbp - 656]
	vaddps xmm1, xmm1, xmm0
	vmovups xmmword ptr [r8 + 720], xmm1
	vmovaps xmm1, xmmword ptr [rbp - 528]
	vaddps xmm3, xmm6, xmm1
	vmovups xmmword ptr [r8 + 792], xmm3
	vmovaps xmm6, xmmword ptr [rbp - 384]
	vmovaps xmm3, xmmword ptr [rbp - 784]
	vaddps xmm5, xmm5, xmm6
	vmovups xmmword ptr [r8 + 864], xmm3
	vaddps xmm1, xmm1, xmm5
	vmovups xmmword ptr [r8 + 936], xmm1
	vmovaps xmm1, xmmword ptr [rbp - 640]
	vaddps xmm0, xmm0, xmm1
	vmovups xmmword ptr [r8 + 1008], xmm0
	vmovaps xmm0, xmmword ptr [rbp - 512]
	vaddps xmm3, xmm5, xmm0
	vmovups xmmword ptr [r8 + 1080], xmm3
	vmovaps xmm5, xmmword ptr [rbp - 368]
	vmovaps xmm3, xmmword ptr [rbp - 768]
	vaddps xmm6, xmm6, xmm5
	vmovups xmmword ptr [r8 + 1152], xmm3
	vaddps xmm0, xmm0, xmm6
	vmovups xmmword ptr [r8 + 1224], xmm0
	vmovaps xmm0, xmmword ptr [rbp - 624]
	vaddps xmm1, xmm1, xmm0
	vmovups xmmword ptr [r8 + 1296], xmm1
	vmovaps xmm1, xmmword ptr [rbp - 496]
	vaddps xmm3, xmm6, xmm1
	vmovups xmmword ptr [r8 + 1368], xmm3
	vmovaps xmm6, xmmword ptr [rbp - 352]
	vmovaps xmm3, xmmword ptr [rbp - 752]
	vaddps xmm5, xmm5, xmm6
	vmovups xmmword ptr [r8 + 1440], xmm3
	vaddps xmm1, xmm1, xmm5
	vmovups xmmword ptr [r8 + 1512], xmm1
	vmovaps xmm1, xmmword ptr [rbp - 608]
	vaddps xmm0, xmm0, xmm1
	vmovups xmmword ptr [r8 + 1584], xmm0
	vmovaps xmm0, xmmword ptr [rbp - 480]
	vaddps xmm3, xmm5, xmm0
	vmovups xmmword ptr [r8 + 1656], xmm3
	vmovaps xmm5, xmmword ptr [rbp - 336]
	vmovaps xmm3, xmmword ptr [rbp - 736]
	vaddps xmm6, xmm6, xmm5
	vmovups xmmword ptr [r8 + 1728], xmm3
	vaddps xmm0, xmm0, xmm6
	vmovups xmmword ptr [r8 + 1800], xmm0
	vmovaps xmm0, xmmword ptr [rbp - 592]
	vaddps xmm1, xmm1, xmm0
	vmovups xmmword ptr [r8 + 1872], xmm1
	vmovaps xmm1, xmmword ptr [rbp - 464]
	vaddps xmm3, xmm6, xmm1
	vaddps xmm1, xmm5, xmm1
	vmovups xmmword ptr [r8 + 1944], xmm3
	vmovaps xmm3, xmmword ptr [rbp - 720]
	vmovups xmmword ptr [r8 + 2016], xmm3
	vmovups xmmword ptr [r8 + 2088], xmm1
	vmovups xmmword ptr [r8 + 2160], xmm0
	vmovups xmmword ptr [r8 + 2232], xmm5
	jmp .L105ae9
.L1063ca:
	mov qword ptr [rbp - 248], rdx
	mov edx, 3840
	mov rdi, r9
	mov rsi, r10
	mov r15, r9
	mov qword ptr [rbp - 88], r10
	call qword ptr [rip + memcpy_ptr]
	mov rdx, qword ptr [rbp - 56]
	mov r8, r15
	add r15, 4324
	xor r12d, r12d
	mov eax, edx
	lea ecx, [rdx + 8*rdx]
	movsxd rdx, edx
	shl eax, 5
	mov rdi, rdx
	lea rsi, [rdx - 1]
	shl ecx, 6
	mov r9, rdx
	mov qword ptr [rbp - 272], rsi
	cdqe
	lea rsi, [rdx + rdx]
	shl rdi, 7
	add ecx, 4294966720
	shl r9, 6
	mov qword ptr [rbp - 128], rax
	lea rax, [4*rax]
	sub rdi, rsi
	movsxd rcx, ecx
	lea r10, [r9 + 2*rdx]
	sub r9, rsi
	mov qword ptr [rbp - 256], rax
	mov qword ptr [rbp - 120], rdi
	mov qword ptr [rbp - 112], r15
	mov r15d, 1084
	mov qword ptr [rbp - 264], rcx
	lea rax, [rdx + rdx - 2]
	lea rdi, [rdi + 2*rdx - 2]
	lea r11, [r10 + 2*rdx - 2]
	lea r13, [r9 + 2*rdx - 2]
	mov qword ptr [rbp - 104], r15
	mov qword ptr [rbp - 312], rsi
	mov qword ptr [rbp - 96], rsi
	lea rax, [rax + 2*rdx]
	lea rdx, [rcx + 271]
	add rcx, 307
	mov r15d, 1228
	mov rsi, qword ptr [rbp - 80]
	mov qword ptr [rbp - 288], r8
	mov qword ptr [rbp - 280], r14
	mov qword ptr [rbp - 200], rbx
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1064c0:
	mov qword ptr [rbp - 160], r13
	mov qword ptr [rbp - 184], r9
	mov qword ptr [rbp - 168], r11
	mov qword ptr [rbp - 144], rdx
	mov qword ptr [rbp - 176], r10
	mov qword ptr [rbp - 192], rdi
	mov qword ptr [rbp - 136], rcx
	mov qword ptr [rbp - 152], rax
	mov rcx, r12
	vmovss xmm0, dword ptr [rbx + 4*r12 + 1152]
	mov r14, r12
	lea rax, [rbx + 4*r12]
	mov r13, r8
	imul rcx, qword ptr [rbp - 128]
	shl r14, 8
	lea rdx, [r8 + r14 + 244]
	vmovss dword ptr [r8 + r14 + 4080], xmm0
	lea rsi, [rsi + 2*rcx]
	mov qword ptr [rbp - 72], rsi
	mov rcx, qword ptr [rbp - 272]
	lea rdi, [rsi + 2*rcx]
	mov qword ptr [rbp - 48], rdi
	mov rcx, qword ptr [rbp - 264]
	mov qword ptr [rbp - 296], r12
	vmovss xmm0, dword ptr [rax + 4*rcx + 1152]
	vmovss dword ptr [r8 + r14 + 4084], xmm0
	vmovss xmm0, dword ptr [rbx + 4*r12]
	vmovss dword ptr [r8 + r14 + 4088], xmm0
	vmovss xmm0, dword ptr [rax + 4*rcx]
	vmovss dword ptr [r8 + r14 + 4092], xmm0
	vmovss xmm0, dword ptr [rbx + 4*r12 + 1156]
	vmovss dword ptr [r8 + r14 + 4336], xmm0
	vmovss xmm0, dword ptr [rax + 4*rcx + 1156]
	vmovss dword ptr [r8 + r14 + 4340], xmm0
	vmovss xmm0, dword ptr [rbx + 4*r12 + 4]
	vmovss dword ptr [r8 + r14 + 4344], xmm0
	vmovss xmm0, dword ptr [rax + 4*rcx + 4]
	lea rax, [r8 + r14 + 240]
	mov qword ptr [rbp - 64], rax
	mov r12, qword ptr [rbp - 56]
	mov esi, r12d
	vmovss dword ptr [r8 + r14 + 4348], xmm0
	call drmp3d_synth_pair
	mov rbx, qword ptr [rbp - 128]
	mov rax, qword ptr [rbp - 48]
	lea rcx, [r13 + r14 + 496]
	lea rdx, [r13 + r14 + 500]
	mov esi, r12d
	mov qword ptr [rbp - 48], rcx
	lea rdi, [rax + 2*rbx]
	call drmp3d_synth_pair
	mov r14, qword ptr [rbp - 72]
	mov rdx, qword ptr [rbp - 64]
	mov esi, r12d
	mov rdi, r14
	call drmp3d_synth_pair
	mov rdx, qword ptr [rbp - 48]
	lea rdi, [r14 + 2*rbx]
	mov esi, r12d
	call drmp3d_synth_pair
	mov qword ptr [rbp - 304], r15
	vbroadcastss xmm14, dword ptr [rip + int_aee174]
	vbroadcastss xmm13, dword ptr [rip + int_aedbf4]
	mov r8, r15
	xor r15d, r15d
	mov rdi, qword ptr [rbp - 152]
	mov rcx, qword ptr [rbp - 136]
	mov rdx, qword ptr [rbp - 112]
	mov rsi, qword ptr [rbp - 104]
	mov r9, qword ptr [rbp - 144]
	mov qword ptr [rbp - 64], rdi
	mov rdi, qword ptr [rbp - 96]
	mov qword ptr [rbp - 48], rdi
	mov rdi, qword ptr [rbp - 160]
	mov qword ptr [rbp - 240], rdi
	mov rdi, qword ptr [rbp - 184]
	mov qword ptr [rbp - 232], rdi
	mov rdi, qword ptr [rbp - 168]
	mov qword ptr [rbp - 224], rdi
	mov rdi, qword ptr [rbp - 176]
	mov qword ptr [rbp - 216], rdi
	mov rdi, qword ptr [rbp - 192]
	mov qword ptr [rbp - 208], rdi
	mov r10, qword ptr [rbp - 120]
	.byte 0x66,0x90
.L1066c0:
	mov qword ptr [rbp - 320], rsi
	mov qword ptr [rbp - 72], r10
	mov rdi, r8
	mov r10, qword ptr [rbp - 200]
	mov r11, qword ptr [rbp - 64]
	mov r13, qword ptr [rbp - 240]
	mov rbx, qword ptr [rbp - 48]
	mov r12, qword ptr [rbp - 232]
	mov r14, qword ptr [rbp - 224]
	mov rax, qword ptr [rbp - 216]
	vmovss xmm0, dword ptr [r10 + r8 - 4]
	vmovss dword ptr [rdx - 260], xmm0
	vmovss xmm0, dword ptr [r10 + 4*rcx - 4]
	vmovss dword ptr [rdx - 256], xmm0
	vmovss xmm0, dword ptr [r10 + r8]
	mov r8, qword ptr [rbp - 208]
	vmovss dword ptr [rdx - 252], xmm0
	vmovss xmm0, dword ptr [r10 + 4*rcx]
	vmovss dword ptr [rdx - 248], xmm0
	vmovss xmm0, dword ptr [r10 + rsi]
	vmovss dword ptr [rdx - 4], xmm0
	vmovss xmm0, dword ptr [r10 + 4*r9]
	vmovss dword ptr [rdx], xmm0
	vmovss xmm0, dword ptr [r10 + rsi - 4]
	lea rsi, [rip + mp3_data_3482b00]
	vmovss dword ptr [rdx - 508], xmm0
	vmovss xmm0, dword ptr [r10 + 4*r9 - 4]
	mov r10, qword ptr [rbp - 80]
	add r9, -18
	vmovss dword ptr [rdx - 504], xmm0
	vbroadcastss xmm0, dword ptr [r15 + rsi]
	vmovups xmm3, xmmword ptr [rdx - 4100]
	vbroadcastss xmm1, dword ptr [r15 + rsi + 4]
	vmovups xmm2, xmmword ptr [rdx - 260]
	vmovups xmm5, xmmword ptr [rdx - 3844]
	vbroadcastss xmm8, dword ptr [r15 + rsi + 12]
	vmovups xmm6, xmmword ptr [rdx - 3588]
	vmulps xmm4, xmm2, xmm1
	vmulps xmm7, xmm0, xmm3
	vmulps xmm2, xmm2, xmm0
	vmulps xmm1, xmm3, xmm1
	vbroadcastss xmm3, dword ptr [r15 + rsi + 8]
	vaddps xmm0, xmm4, xmm7
	vmovups xmm4, xmmword ptr [rdx - 516]
	vsubps xmm1, xmm2, xmm1
	vmulps xmm2, xmm8, xmm5
	vmulps xmm9, xmm3, xmm5
	vmulps xmm7, xmm8, xmm4
	vmulps xmm3, xmm4, xmm3
	vbroadcastss xmm4, dword ptr [r15 + rsi + 16]
	vmovups xmm8, xmmword ptr [rdx - 772]
	vaddps xmm5, xmm9, xmm7
	vbroadcastss xmm7, dword ptr [r15 + rsi + 20]
	vsubps xmm2, xmm2, xmm3
	vaddps xmm0, xmm0, xmm5
	vaddps xmm1, xmm1, xmm2
	vmulps xmm3, xmm4, xmm6
	vmulps xmm4, xmm8, xmm4
	vmulps xmm9, xmm8, xmm7
	vmulps xmm6, xmm6, xmm7
	vbroadcastss xmm7, dword ptr [r15 + rsi + 24]
	vbroadcastss xmm8, dword ptr [r15 + rsi + 28]
	vaddps xmm3, xmm9, xmm3
	vsubps xmm4, xmm4, xmm6
	vmovups xmm9, xmmword ptr [rdx - 1028]
	vmovups xmm6, xmmword ptr [rdx - 3332]
	vaddps xmm0, xmm0, xmm3
	vaddps xmm1, xmm1, xmm4
	vbroadcastss xmm3, dword ptr [r15 + rsi + 40]
	vmovups xmm4, xmmword ptr [rdx - 2820]
	vmulps xmm11, xmm7, xmm6
	vmulps xmm10, xmm9, xmm8
	vmulps xmm6, xmm8, xmm6
	vmulps xmm7, xmm9, xmm7
	vbroadcastss xmm8, dword ptr [r15 + rsi + 32]
	vmovups xmm9, xmmword ptr [rdx - 1284]
	vaddps xmm10, xmm10, xmm11
	vsubps xmm6, xmm6, xmm7
	vbroadcastss xmm7, dword ptr [r15 + rsi + 36]
	vmovups xmm11, xmmword ptr [rdx - 3076]
	vaddps xmm0, xmm10, xmm0
	vaddps xmm1, xmm1, xmm6
	vbroadcastss xmm6, dword ptr [r15 + rsi + 52]
	vmulps xmm2, xmm9, xmm8
	vmulps xmm5, xmm9, xmm7
	vmulps xmm7, xmm11, xmm7
	vmulps xmm12, xmm8, xmm11
	vmovups xmm8, xmmword ptr [rdx - 1540]
	vmulps xmm11, xmm3, xmm4
	vsubps xmm2, xmm2, xmm7
	vbroadcastss xmm7, dword ptr [r15 + rsi + 44]
	vaddps xmm5, xmm12, xmm5
	vaddps xmm0, xmm0, xmm5
	vmovups xmm5, xmmword ptr [rdx - 1796]
	vaddps xmm1, xmm1, xmm2
	vmulps xmm3, xmm8, xmm3
	vmulps xmm4, xmm4, xmm7
	vmulps xmm9, xmm8, xmm7
	vmovups xmm7, xmmword ptr [rdx - 2564]
	vsubps xmm3, xmm4, xmm3
	vbroadcastss xmm4, dword ptr [r15 + rsi + 48]
	vaddps xmm9, xmm9, xmm11
	vmulps xmm8, xmm5, xmm6
	vaddps xmm0, xmm9, xmm0
	vaddps xmm1, xmm1, xmm3
	vbroadcastss xmm9, dword ptr [r15 + rsi + 56]
	vbroadcastss xmm3, dword ptr [r15 + rsi + 60]
	mov rsi, rcx
	mov rcx, rdi
	mov rdi, qword ptr [rbp - 72]
	add r15, 64
	vmulps xmm2, xmm4, xmm7
	vmulps xmm4, xmm5, xmm4
	vaddps xmm2, xmm8, xmm2
	vmulps xmm8, xmm7, xmm6
	vmovups xmm6, xmmword ptr [rdx - 2052]
	vmovups xmm7, xmmword ptr [rdx - 2308]
	add rdx, -16
	vsubps xmm4, xmm4, xmm8
	vaddps xmm0, xmm0, xmm2
	vaddps xmm1, xmm1, xmm4
	vmulps xmm2, xmm6, xmm3
	vmulps xmm8, xmm9, xmm7
	vmulps xmm3, xmm7, xmm3
	vmulps xmm4, xmm9, xmm6
	vaddps xmm2, xmm8, xmm2
	vsubps xmm3, xmm3, xmm4
	vaddps xmm0, xmm0, xmm2
	vaddps xmm1, xmm1, xmm3
	vminps xmm1, xmm1, xmm13
	vminps xmm0, xmm0, xmm13
	vmaxps xmm1, xmm1, xmm14
	vmaxps xmm0, xmm0, xmm14
	vcvtps2dq xmm1, xmm1
	vcvtps2dq xmm0, xmm0
	vpackssdw xmm0, xmm1, xmm0
	vpextrw word ptr [r10 + r11], xmm0, 1
	vpextrw word ptr [r10 + r13], xmm0, 5
	vpextrw word ptr [r10 + rbx], xmm0, 0
	vpextrw word ptr [r10 + r12], xmm0, 4
	vpextrw word ptr [r10 + r14], xmm0, 3
	vpextrw word ptr [r10 + r8], xmm0, 7
	vpextrw word ptr [r10 + rax], xmm0, 2
	vpextrw word ptr [r10 + rdi], xmm0, 6
	mov rdi, qword ptr [rbp - 312]
	mov r10, qword ptr [rbp - 72]
	sub r8, rdi
	add rax, rdi
	sub r10, rdi
	add r14, rdi
	sub r12, rdi
	sub r13, rdi
	add rbx, rdi
	add r11, rdi
	mov qword ptr [rbp - 208], r8
	mov qword ptr [rbp - 216], rax
	mov r8, rcx
	mov rcx, rsi
	mov rsi, qword ptr [rbp - 320]
	add rcx, 18
	add r8, 72
	mov qword ptr [rbp - 224], r14
	mov qword ptr [rbp - 232], r12
	mov qword ptr [rbp - 240], r13
	mov qword ptr [rbp - 48], rbx
	mov qword ptr [rbp - 64], r11
	add rsi, -72
	cmp r15, 960
	jne .L1066c0
	mov rax, qword ptr [rbp - 256]
	mov r12, qword ptr [rbp - 296]
	add qword ptr [rbp - 120], rax
	add r12, 2
	mov rdi, qword ptr [rbp - 192]
	mov r10, qword ptr [rbp - 176]
	mov r11, qword ptr [rbp - 168]
	mov r9, qword ptr [rbp - 184]
	mov r13, qword ptr [rbp - 160]
	add qword ptr [rbp - 96], rax
	mov rcx, qword ptr [rbp - 152]
	mov rdx, qword ptr [rbp - 144]
	add qword ptr [rbp - 104], 8
	add qword ptr [rbp - 112], 512
	mov r15, qword ptr [rbp - 304]
	mov r14, qword ptr [rbp - 280]
	mov r8, qword ptr [rbp - 288]
	mov rsi, qword ptr [rbp - 80]
	mov rbx, qword ptr [rbp - 200]
	add rdi, rax
	add r10, rax
	add r11, rax
	add r9, rax
	add r13, rax
	add rcx, rax
	add rdx, 2
	mov rax, rcx
	mov rcx, qword ptr [rbp - 136]
	add r15, 8
	add rcx, 2
	cmp r12, r14
	jb .L1064c0
	mov rax, qword ptr [rbp - 248]
	shl eax, 6
	cmp dword ptr [rbp - 56], 1
	lea rsi, [r8 + 4*rax]
	jne .L106b32
	mov rdx, qword ptr [rbp - 88]
	shl r14, 8
	lea rcx, [r8 + r14 + 3836]
	cmp rdx, rcx
	lea rax, [rdx + 3836]
	setb cl
	cmp rsi, rax
	setb al
	test cl, al
	je .L106b52
	xor eax, eax
	jmp .L106bcf
.L106b32:
	mov rdi, qword ptr [rbp - 88]
	mov edx, 3840
	add rsp, 792
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp qword ptr [rip + memcpy_ptr]
.L106b52:
	mov eax, 7
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L106b60:
	vmovss xmm0, dword ptr [rsi + 8*rax - 56]
	vmovss xmm1, dword ptr [rsi + 8*rax - 48]
	vmovss xmm2, dword ptr [rsi + 8*rax - 40]
	vmovss xmm3, dword ptr [rsi + 8*rax - 32]
	vmovss xmm4, dword ptr [rsi + 8*rax - 24]
	vmovss xmm5, dword ptr [rsi + 8*rax - 16]
	vmovss xmm6, dword ptr [rsi + 8*rax - 8]
	vmovss xmm7, dword ptr [rsi + 8*rax]
	vmovss dword ptr [rdx + 8*rax - 56], xmm0
	vmovss dword ptr [rdx + 8*rax - 48], xmm1
	vmovss dword ptr [rdx + 8*rax - 40], xmm2
	vmovss dword ptr [rdx + 8*rax - 32], xmm3
	vmovss dword ptr [rdx + 8*rax - 24], xmm4
	vmovss dword ptr [rdx + 8*rax - 16], xmm5
	vmovss dword ptr [rdx + 8*rax - 8], xmm6
	vmovss dword ptr [rdx + 8*rax], xmm7
	add rax, 8
	cmp rax, 479
	jne .L106b60
	mov eax, 944
.L106bcf:
	add rax, -2
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L106be0:
	vmovss xmm0, dword ptr [rsi + 4*rax + 8]
	vmovss dword ptr [rdx + 4*rax + 8], xmm0
	add rax, 2
	cmp rax, 958
	jb .L106be0
	add rsp, 792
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
	.size drmp3d_synth_granule, . - drmp3d_synth_granule
.endif

// Sets up an MP3 decoder and reads the first frame and tags.
.ifndef FROM_C_drmp3_init_internal
	.section .text.drmp3_init_internal,"ax",@progbits
	.globl drmp3_init_internal
	.type drmp3_init_internal,@function
drmp3_init_internal:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 1160
	test rsi, rsi
	je .L1078b1
	mov r12, rsi
	mov rsi, qword ptr [rbp + 24]
	mov rax, qword ptr [rbp + 16]
	mov r15, r9
	mov r13, rdx
	mov rbx, rdi
	mov byte ptr [rdi + 6152], 0
	mov qword ptr [rdi + 22936], r12
	mov qword ptr [rdi + 22944], rdx
	mov qword ptr [rdi + 22952], r8
	mov qword ptr [rdi + 22960], r9
	mov qword ptr [rdi + 22968], rax
	test rsi, rsi
	je .L106ccd
	vmovdqu ymm0, ymmword ptr [rsi]
	xor eax, eax
	cmp qword ptr [rsi + 24], 0
	mov rdx, qword ptr [rsi + 8]
	vmovdqu ymmword ptr [rbx + 22976], ymm0
	je .L10789c
	vextracti128 xmm0, ymm0, 1
	vmovq rsi, xmm0
	or rdx, rsi
	je .L10789c
	lea rax, [rbx + 23000]
	lea rsi, [rbx + 22992]
	lea rdx, [rbx + 22984]
	mov qword ptr [rbp - 152], rax
	mov qword ptr [rbp - 144], rsi
	mov qword ptr [rbp - 160], rdx
	jmp .L106d2c
.L106ccd:
	lea rdx, [rip + malloc_thunk]
	mov qword ptr [rbx + 22976], 0
	lea rsi, [rbx + 22992]
	lea rax, [rbx + 22984]
	mov qword ptr [rbx + 22984], rdx
	lea rdx, [rip + realloc_thunk]
	mov qword ptr [rbp - 144], rsi
	lea rsi, [rbx + 23000]
	mov qword ptr [rbp - 160], rax
	mov qword ptr [rbx + 22992], rdx
	lea rdx, [rip + free_thunk]
	mov qword ptr [rbp - 152], rsi
	mov qword ptr [rbx + 23000], rdx
.L106d2c:
	test r13, r13
	mov qword ptr [rbx + 32248], 0
	mov qword ptr [rbx + 32256], -1
	mov qword ptr [rbx + 32264], 0
	mov qword ptr [rbx + 32284], 0
	mov qword ptr [rbx + 32296], -1
	mov qword ptr [rbp - 112], r8
	mov qword ptr [rbp - 48], r12
	sete al
	test rcx, rcx
	sete dl
	or dl, al
	jne .L1072e2
	mov rdi, r15
	xor esi, esi
	mov edx, 2
	mov r14, rcx
	vzeroupper
	call r13
	test eax, eax
	je .L1072e2
	lea rsi, [rbp - 104]
	mov rdi, r15
	call r14
	test eax, eax
	je .L106db5
	mov r14, qword ptr [rbp - 104]
	mov qword ptr [rbp - 88], r13
	xor r13d, r13d
	jmp .L106df0
.L106db5:
	mov rdi, r15
	xor esi, esi
	xor edx, edx
	call r13
	test eax, eax
	jne .L1072e2
	jmp .L1077ef
.L106dcc:
	mov rdi, r13
	call qword ptr [rip + free_ptr]
.L106dd5:
	mov eax, dword ptr [rbp - 80]
	mov r13d, eax
.L106ddb:
	mov r12, qword ptr [rbp - 48]
	nop
.L106de0:
	mov rax, qword ptr [rbp - 104]
.L106de4:
	cmp rax, r14
	mov r14, rax
	je .L1072b0
.L106df0:
	cmp r14, 129
	jl .L106ee0
	cmp r13d, 2147483776
	jl .L106ee0
	lea r12d, [r13 - 128]
	mov rdi, r15
	mov edx, 2
	mov esi, r12d
	call qword ptr [rbp - 88]
	test eax, eax
	je .L106ec6
	mov edx, 3
	mov rdi, r15
	lea rsi, [rbp - 132]
	call qword ptr [rbp - 48]
	cmp rax, 3
	jne .L106ec6
	cmp byte ptr [rbp - 132], 84
	jne .L106ec6
	cmp byte ptr [rbp - 131], 65
	jne .L106ec6
	cmp byte ptr [rbp - 130], 71
	jne .L106ec6
	add qword ptr [rbp - 104], -128
	cmp qword ptr [rbp - 112], 0
	je .L106ec3
	mov edx, 125
	mov rdi, r15
	lea rsi, [rbp - 1197]
	mov word ptr [rbp - 1200], 16724
	mov byte ptr [rbp - 1198], 71
	call qword ptr [rbp - 48]
	cmp rax, 125
	jne .L106ec3
	mov rax, qword ptr [rbx + 22952]
	test rax, rax
	je .L106ec3
	lea rcx, [rbp - 1200]
	mov qword ptr [rbp - 72], 0
	lea rsi, [rbp - 72]
	mov qword ptr [rbp - 64], rcx
	mov qword ptr [rbp - 56], 128
	mov rdi, qword ptr [rbx + 22968]
	call rax
.L106ec3:
	mov r13d, r12d
.L106ec6:
	mov rax, qword ptr [rbp - 104]
	mov r12, qword ptr [rbp - 48]
	cmp rax, 33
	jge .L106eed
	jmp .L10706d
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L106ee0:
	mov rax, r14
	cmp rax, 33
	jl .L10706d
.L106eed:
	cmp r13d, 2147483680
	jl .L10706d
	lea esi, [r13 - 32]
	mov rdi, r15
	mov edx, 2
	call qword ptr [rbp - 88]
	test eax, eax
	je .L107069
	mov edx, 32
	mov rdi, r15
	lea rsi, [rbp - 1200]
	call r12
	cmp rax, 32
	jne .L107069
	movabs rax, 6360568394642968641
	cmp qword ptr [rbp - 1200], rax
	jne .L107069
	mov eax, dword ptr [rbp - 1188]
	cmp byte ptr [rbp - 1177], 0
	lea r12, [rax + 32]
	cmovns r12, rax
	cmp dword ptr [rbp - 1192], 2000
	cmovb r12, rax
	cmp rax, 32
	jb .L107065
	mov rax, qword ptr [rbp - 104]
	sub rax, r12
	jle .L107065
	movsxd rcx, r13d
	sub rcx, -2147483648
	cmp r12, rcx
	ja .L107065
	sub r13d, r12d
	cmp qword ptr [rbp - 112], 0
	mov qword ptr [rbp - 104], rax
	je .L107065
	mov rdi, r15
	mov esi, r13d
	mov edx, 2
	call qword ptr [rbp - 88]
	test eax, eax
	je .L107065
	mov rcx, qword ptr [rbp + 24]
	test rcx, rcx
	je .L106fd5
	mov rax, qword ptr [rcx + 8]
	test rax, rax
	je .L106fe0
	mov rsi, qword ptr [rcx]
	mov rdi, r12
	call rax
	jmp .L106ff3
.L106fd5:
	mov rdi, r12
	call qword ptr [rip + malloc_ptr]
	jmp .L106ff3
.L106fe0:
	mov rax, qword ptr [rcx + 16]
	test rax, rax
	je .L107065
	mov rdx, qword ptr [rcx]
	xor edi, edi
	mov rsi, r12
	call rax
.L106ff3:
	test rax, rax
	je .L107065
	mov rdi, r15
	mov rsi, rax
	mov rdx, r12
	mov qword ptr [rbp - 80], rax
	call qword ptr [rbp - 48]
	cmp rax, r12
	jne .L10703a
	mov rax, qword ptr [rbx + 22952]
	test rax, rax
	je .L10703a
	mov rcx, qword ptr [rbp - 80]
	mov qword ptr [rbp - 72], 2
	lea rsi, [rbp - 72]
	mov qword ptr [rbp - 64], rcx
	mov qword ptr [rbp - 56], r12
	mov rdi, qword ptr [rbx + 22968]
	call rax
.L10703a:
	mov rcx, qword ptr [rbp + 24]
	test rcx, rcx
	je .L10705b
	mov rax, qword ptr [rcx + 24]
	mov r12, qword ptr [rbp - 48]
	test rax, rax
	je .L107069
	mov rsi, qword ptr [rcx]
	mov rdi, qword ptr [rbp - 80]
	call rax
	jmp .L107069
.L10705b:
	mov rdi, qword ptr [rbp - 80]
	call qword ptr [rip + free_ptr]
.L107065:
	mov r12, qword ptr [rbp - 48]
.L107069:
	mov rax, qword ptr [rbp - 104]
.L10706d:
	cmp rax, 16
	jl .L106de4
	cmp r13d, 2147483663
	jl .L106de4
	lea esi, [r13 - 15]
	mov rdi, r15
	mov edx, 2
	call qword ptr [rbp - 88]
	test eax, eax
	je .L106de0
	mov edx, 15
	mov rdi, r15
	lea rsi, [rbp - 72]
	call r12
	cmp rax, 15
	jne .L106de0
	mov rax, qword ptr [rbp - 66]
	movabs rcx, 3472929811114121548
	xor rax, rcx
	movzx ecx, byte ptr [rbp - 58]
	xor rcx, 48
	or rcx, rax
	jne .L106de0
	movzx eax, byte ptr [rbp - 72]
	lea ecx, [rax - 58]
	cmp cl, -10
	jb .L106de0
	movzx ecx, byte ptr [rbp - 71]
	lea edx, [rcx - 58]
	cmp dl, -10
	jb .L106de0
	movzx edx, byte ptr [rbp - 70]
	lea esi, [rdx - 58]
	cmp sil, -10
	jb .L106de0
	movzx esi, byte ptr [rbp - 69]
	lea edi, [rsi - 58]
	cmp dil, -10
	jb .L106de0
	movzx edi, byte ptr [rbp - 68]
	lea r8d, [rdi - 58]
	cmp r8b, -10
	jb .L106de0
	movzx r8d, byte ptr [rbp - 67]
	lea r9d, [r8 - 58]
	cmp r9b, -10
	jb .L106de0
	lea eax, [rax + 4*rax]
	lea eax, [rcx + 2*rax]
	lea eax, [rax + 4*rax]
	lea eax, [rdx + 2*rax]
	lea eax, [rax + 4*rax]
	lea eax, [rsi + 2*rax]
	lea eax, [rax + 4*rax]
	lea eax, [rdi + 2*rax]
	lea eax, [rax + 4*rax]
	lea ecx, [r8 + 2*rax - 5333328]
	cmp ecx, 11
	jb .L106de0
	lea eax, [r8 + 2*rax - 5333313]
	mov r12d, eax
	cmp qword ptr [rbp - 104], r12
	jle .L106ddb
	movsxd rcx, r13d
	sub rcx, -2147483648
	cmp rcx, r12
	jb .L106ddb
	mov esi, r13d
	mov rdi, r15
	mov edx, 2
	sub esi, eax
	mov dword ptr [rbp - 80], esi
	call qword ptr [rbp - 88]
	test eax, eax
	je .L106ddb
	mov edx, 11
	mov rdi, r15
	lea rsi, [rbp - 132]
	call qword ptr [rbp - 48]
	cmp rax, 11
	jne .L106ddb
	mov rax, qword ptr [rbp - 132]
	mov rsi, qword ptr [rbp - 129]
	movabs rcx, 4990642885537978700
	movabs rdx, 5641118371049325385
	xor rax, rcx
	xor rsi, rdx
	or rsi, rax
	jne .L106ddb
	sub qword ptr [rbp - 104], r12
	cmp qword ptr [rbp - 112], 0
	je .L106dd5
	mov rsi, qword ptr [rbp + 24]
	mov rdi, r12
	call drmp3__malloc_from_callbacks
	test rax, rax
	je .L106dd5
	mov ecx, dword ptr [rbp - 125]
	mov r13, rax
	lea rdx, [r12 - 11]
	mov rdi, r15
	mov rsi, r13
	add rsi, 11
	mov dword ptr [r13 + 7], ecx
	mov rax, qword ptr [rbp - 132]
	mov qword ptr [r13], rax
	call qword ptr [rbp - 48]
	lea rcx, [r12 - 11]
	cmp rax, rcx
	jne .L107283
	mov rax, qword ptr [rbx + 22952]
	test rax, rax
	je .L107283
	mov qword ptr [rbp - 1200], 5
	mov qword ptr [rbp - 1192], r13
	mov qword ptr [rbp - 1184], r12
	lea rsi, [rbp - 1200]
	mov rdi, qword ptr [rbx + 22968]
	call rax
.L107283:
	cmp qword ptr [rbp + 24], 0
	je .L106dcc
	mov rax, qword ptr [rbp + 24]
	mov rax, qword ptr [rax + 24]
	test rax, rax
	je .L106dd5
	mov rcx, qword ptr [rbp + 24]
	mov rdi, r13
	mov rsi, qword ptr [rcx]
	call rax
	jmp .L106dd5
.L1072b0:
	mov r13, qword ptr [rbp - 88]
	mov rdi, r15
	xor esi, esi
	xor edx, edx
	call r13
	test eax, eax
	je .L1077ef
	mov rax, qword ptr [rbp - 104]
	mov qword ptr [rbx + 32256], rax
	cmp qword ptr [rbx + 32352], 0
	je .L1072e2
	mov qword ptr [rbx + 32360], rax
.L1072e2:
	lea rsi, [rbp - 72]
	mov edx, 10
	mov rdi, r15
	vzeroupper
	call r12
	cmp rax, 10
	jne .L1077ef
	cmp byte ptr [rbp - 72], 73
	jne .L10737e
	cmp byte ptr [rbp - 71], 68
	jne .L10737e
	cmp byte ptr [rbp - 70], 51
	jne .L10737e
	movzx eax, byte ptr [rbp - 66]
	movzx ecx, byte ptr [rbp - 65]
	mov rsi, r13
	and eax, 127
	and ecx, 127
	shl eax, 21
	shl ecx, 14
	or ecx, eax
	movzx eax, byte ptr [rbp - 64]
	and eax, 127
	shl eax, 7
	or eax, ecx
	movzx ecx, byte ptr [rbp - 63]
	and ecx, 127
	test byte ptr [rbp - 67], 16
	lea edx, [rax + rcx]
	lea r13d, [rcx + rax + 10]
	cmove r13d, edx
	cmp qword ptr [rbp - 112], 0
	je .L1073c0
	mov rcx, qword ptr [rbp + 24]
	lea r14d, [r13 + 10]
	test rcx, rcx
	je .L1073e6
	mov rax, qword ptr [rcx + 8]
	test rax, rax
	je .L1073f1
	mov rsi, qword ptr [rcx]
	mov rdi, r14
	call rax
	jmp .L107408
.L10737e:
	test r13, r13
	je .L10739a
	mov rdi, r15
	xor esi, esi
	xor edx, edx
	call r13
	test eax, eax
	jne .L10756a
	jmp .L1077ef
.L10739a:
	mov rax, qword ptr [rbp - 160]
	mov rax, qword ptr [rax]
	test rax, rax
	je .L1074a0
	mov rsi, qword ptr [rbx + 22976]
	mov edi, 65536
	call rax
	jmp .L1074c3
.L1073c0:
	test rsi, rsi
	je .L1074ff
	mov rax, rsi
	mov rdi, r15
	mov esi, r13d
	mov edx, 1
	call rax
	test eax, eax
	jne .L10754d
	jmp .L1077ef
.L1073e6:
	mov rdi, r14
	call qword ptr [rip + malloc_ptr]
	jmp .L107408
.L1073f1:
	mov rax, qword ptr [rcx + 16]
	test rax, rax
	je .L10754d
	mov rdx, qword ptr [rcx]
	xor edi, edi
	mov rsi, r14
	call rax
.L107408:
	mov r12, rax
	test rax, rax
	je .L10754d
	movzx eax, word ptr [rbp - 64]
	mov qword ptr [rbp - 88], r14
	mov r14d, r13d
	lea rsi, [r12 + 10]
	mov rdi, r15
	mov rdx, r14
	mov word ptr [r12 + 8], ax
	mov rax, qword ptr [rbp - 72]
	mov qword ptr [r12], rax
	call qword ptr [rbp - 48]
	cmp rax, r14
	jne .L107479
	mov rax, qword ptr [rbx + 22952]
	test rax, rax
	je .L107479
	mov rcx, qword ptr [rbp - 88]
	mov qword ptr [rbp - 1200], 1
	mov qword ptr [rbp - 1192], r12
	lea rsi, [rbp - 1200]
	mov qword ptr [rbp - 1184], rcx
	mov rdi, qword ptr [rbx + 22968]
	call rax
.L107479:
	mov rcx, qword ptr [rbp + 24]
	test rcx, rcx
	je .L10753f
	mov rax, qword ptr [rcx + 24]
	test rax, rax
	je .L10754d
	mov rsi, qword ptr [rcx]
	mov rdi, r12
	call rax
	jmp .L10754d
.L1074a0:
	mov rax, qword ptr [rbp - 144]
	mov rax, qword ptr [rax]
	test rax, rax
	je .L1077e4
	mov rdx, qword ptr [rbx + 22976]
	mov esi, 65536
	xor edi, edi
	call rax
.L1074c3:
	mov qword ptr [rbx + 32336], rax
	test rax, rax
	je .L1077ef
	mov qword ptr [rbx + 32320], 65536
	movzx ecx, word ptr [rbp - 64]
	mov word ptr [rax + 8], cx
	mov rcx, qword ptr [rbp - 72]
	mov qword ptr [rax], rcx
	mov eax, 10
	mov qword ptr [rbx + 32312], 10
	jmp .L107563
.L1074ff:
	lea r14, [rbp - 1200]
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L107510:
	test r13d, r13d
	je .L10754a
	cmp r13d, 1024
	mov r12d, 1024
	mov rdi, r15
	mov rsi, r14
	cmovb r12d, r13d
	mov rdx, r12
	call qword ptr [rbp - 48]
	sub r13d, r12d
	cmp rax, r12
	je .L107510
	jmp .L1077ef
.L10753f:
	mov rdi, r12
	call qword ptr [rip + free_ptr]
	jmp .L10754d
.L10754a:
	xor r13d, r13d
.L10754d:
	mov rcx, qword ptr [rbx + 32264]
	mov eax, r13d
	lea rax, [rax + rcx + 10]
	mov qword ptr [rbx + 32264], rax
.L107563:
	mov qword ptr [rbx + 32248], rax
.L10756a:
	lea rsi, [rbx + 23024]
	lea rdx, [rbp - 132]
	lea rcx, [rbp - 168]
	mov rdi, rbx
	call drmp3_decode_next_frame_ex
	test eax, eax
	je .L107623
	mov r14, qword ptr [rbp - 168]
	test r14, r14
	je .L1078d3
	movsxd r13, dword ptr [rbp - 132]
	test r13, r13
	jle .L1078f5
	lea r12, [r14 + 4]
	lea ecx, [8*r13 - 32]
	mov r15d, eax
	mov qword ptr [rbp - 104], r12
	mov dword ptr [rbp - 96], 0
	mov dword ptr [rbp - 92], ecx
	test byte ptr [r14 + 1], 1
	jne .L1075da
	mov dword ptr [rbp - 96], 16
.L1075da:
	lea rdi, [rbp - 104]
	lea rsi, [rbp - 1200]
	mov rdx, r14
	call drmp3_L3_read_side_info
	test eax, eax
	js .L107889
	mov eax, dword ptr [rbp - 96]
	lea ecx, [rax + 7]
	test eax, eax
	cmovns ecx, eax
	mov rax, qword ptr [rbx + 32352]
	sar ecx, 3
	movsxd rcx, ecx
	test rax, rax
	je .L107656
	mov rdx, qword ptr [rbx + 32360]
	test rdx, rdx
	je .L107656
	add rax, rdx
	jmp .L107664
.L107623:
	mov rdi, qword ptr [rbx + 32336]
	xor eax, eax
	test rdi, rdi
	je .L10789c
	mov rcx, qword ptr [rbp - 152]
	mov rcx, qword ptr [rcx]
	test rcx, rcx
	je .L10789c
	mov rsi, qword ptr [rbx + 22976]
	call rcx
	jmp .L1077ef
.L107656:
	mov rax, qword ptr [rbx + 32336]
	add rax, qword ptr [rbx + 32320]
.L107664:
	sub rax, r14
	lea rdx, [rcx + 12]
	cmp rax, r13
	cmovae rax, r13
	cmp rax, rdx
	jb .L107889
	add r12, rcx
	movzx edx, byte ptr [r12]
	cmp edx, 73
	je .L1076a8
	cmp edx, 88
	jne .L1076c6
	cmp byte ptr [r12 + 1], 105
	jne .L1076c6
	cmp byte ptr [r12 + 2], 110
	jne .L1076c6
	cmp byte ptr [r12 + 3], 103
	sete dl
	jmp .L1076c8
.L1076a8:
	cmp byte ptr [r12 + 1], 110
	jne .L1076c6
	cmp byte ptr [r12 + 2], 102
	jne .L1076c6
	cmp byte ptr [r12 + 3], 111
	sete sil
	xor edx, edx
	jmp .L1076ca
.L1076c6:
	xor edx, edx
.L1076c8:
	xor esi, esi
.L1076ca:
	mov edi, edx
	or dil, sil
	test dil, 1
	je .L107889
	movzx r9d, byte ptr [r12 + 7]
	test r9b, 1
	jne .L1076f2
	lea r8, [r12 + 8]
	mov r13d, 4294967295
	jmp .L10770b
.L1076f2:
	lea rdi, [rcx + 16]
	cmp rax, rdi
	jb .L107889
	movbe r13d, dword ptr [r12 + 8]
	lea r8, [r12 + 12]
.L10770b:
	mov edi, r15d
	test r9b, 2
	je .L10772b
	mov r10, r8
	sub r10, r14
	add r10, 4
	cmp rax, r10
	jb .L107873
	add r8, 4
.L10772b:
	test r9b, 4
	je .L107748
	mov r10, r8
	sub r10, r14
	add r10, 100
	cmp rax, r10
	jb .L107873
	add r8, 100
.L107748:
	test r9b, 8
	je .L107765
	mov r9, r8
	sub r9, r14
	add r9, 4
	cmp rax, r9
	jb .L107873
	add r8, 4
.L107765:
	mov r9, r8
	sub r9, r14
	lea r10, [r9 + 1]
	cmp rax, r10
	jb .L107873
	cmp byte ptr [r8], 0
	je .L1077d4
	add r9, 36
	cmp rax, r9
	jb .L107873
	movzx r10d, byte ptr [r8 + 22]
	movzx r9d, byte ptr [r8 + 21]
	movzx r8d, byte ptr [r8 + 23]
	mov r11d, r10d
	and r10d, 15
	shl r9d, 4
	shl r10d, 8
	shr r11d, 4
	or r8d, r10d
	xor r10d, r10d
	lea r9d, [r9 + r11 + 529]
	sub r8d, 529
	mov dword ptr [rbx + 32284], r9d
	cmovb r8d, r10d
	mov dword ptr [rbx + 32288], r8d
.L1077d4:
	test dl, dl
	je .L1077f6
	mov dword ptr [rbx + 32304], 1
	jmp .L107805
.L1077e4:
	mov qword ptr [rbx + 32336], 0
.L1077ef:
	xor eax, eax
	jmp .L10789c
.L1077f6:
	test sil, sil
	je .L107805
	mov dword ptr [rbx + 32308], 1
.L107805:
	cmp qword ptr [rbp - 112], 0
	je .L10784d
	mov r8, qword ptr [rbx + 22952]
	test r8, r8
	je .L10784d
	sub rax, rcx
	movzx edi, dl
	mov esi, 4
	mov qword ptr [rbp - 72], 0
	sub esi, edi
	add rax, -4
	mov dword ptr [rbp - 72], esi
	mov qword ptr [rbp - 64], r12
	mov qword ptr [rbp - 56], rax
	lea rsi, [rbp - 72]
	mov rdi, qword ptr [rbx + 22968]
	call r8
	mov edi, r15d
.L10784d:
	mov dword ptr [rbx + 23020], 0
	mov rax, qword ptr [rbx + 32248]
	sub rax, qword ptr [rbx + 32312]
	mov qword ptr [rbx + 32264], rax
	mov byte ptr [rbx + 6152], 0
.L107873:
	cmp r13d, -1
	je .L107889
	mov eax, r13d
	mov ecx, edi
	imul rcx, rax
	mov qword ptr [rbx + 32296], rcx
.L107889:
	mov rax, qword ptr [rbx + 23008]
	mov qword ptr [rbx + 22928], rax
	mov eax, 1
.L10789c:
	add rsp, 1160
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
.L1078b1:
	lea rdi, [rip + aDrmp3InitInter]
	lea rsi, [rip + aToolsAirplayRx]
	lea rcx, [rip + aOnreadVoid0]
	mov edx, 2986
	.byte 0x67,0xe8,0x1f,0xbc,0xf6,0xff
	ud2
.L1078d3:
	lea rdi, [rip + aDrmp3InitInter]
	lea rsi, [rip + aToolsAirplayRx]
	lea rcx, [rip + aPfirstframedat]
	mov edx, 3286
	.byte 0x67,0xe8,0xfd,0xbb,0xf6,0xff
	ud2
.L1078f5:
	lea rdi, [rip + aDrmp3InitInter]
	lea rsi, [rip + aToolsAirplayRx]
	lea rcx, [rip + aFirstframeinfo]
	mov edx, 3296
	.byte 0x67,0xe8,0xdb,0xbb,0xf6,0xff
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
	.size drmp3_init_internal, . - drmp3_init_internal
.endif

// File read callback.
.ifndef FROM_C_drmp3__on_read_stdio
	.section .text.drmp3__on_read_stdio,"ax",@progbits
	.globl drmp3__on_read_stdio
	.type drmp3__on_read_stdio,@function
drmp3__on_read_stdio:
	mov rax, rsi
	mov rcx, rdi
	mov esi, 1
	mov rdi, rax
	jmp qword ptr [rip + fread_ptr]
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
	.size drmp3__on_read_stdio, . - drmp3__on_read_stdio
.endif

// File seek callback.
.ifndef FROM_C_drmp3__on_seek_stdio
	.section .text.drmp3__on_seek_stdio,"ax",@progbits
	.globl drmp3__on_seek_stdio
	.type drmp3__on_seek_stdio,@function
drmp3__on_seek_stdio:
	push rbp
	mov rbp, rsp
	xor eax, eax
	cmp edx, 2
	movsxd rsi, esi
	sete al
	add eax, eax
	cmp edx, 1
	cmovne edx, eax
	call qword ptr [rip + fseek_ptr]
	xor ecx, ecx
	test eax, eax
	sete cl
	mov eax, ecx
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
	.size drmp3__on_seek_stdio, . - drmp3__on_seek_stdio
.endif

// File position callback.
.ifndef FROM_C_drmp3__on_tell_stdio
	.section .text.drmp3__on_tell_stdio,"ax",@progbits
	.globl drmp3__on_tell_stdio
	.type drmp3__on_tell_stdio,@function
drmp3__on_tell_stdio:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	test rdi, rdi
	je .L107998
	mov rbx, rsi
	test rsi, rsi
	je .L1079ba
	call qword ptr [rip + ftell_ptr]
	mov qword ptr [rbx], rax
	mov eax, 1
	add rsp, 8
	pop rbx
	pop rbp
	ret
.L107998:
	lea rdi, [rip + aDrmp3OnTellStd]
	lea rsi, [rip + aToolsAirplayRx]
	lea rcx, [rip + aPfilestdioVoid]
	mov edx, 4171
	.byte 0x67,0xe8,0x38,0xbb,0xf6,0xff
	ud2
.L1079ba:
	lea rdi, [rip + aDrmp3OnTellStd]
	lea rsi, [rip + aToolsAirplayRx]
	lea rcx, [rip + aPcursorVoid0]
	mov edx, 4172
	.byte 0x67,0xe8,0x16,0xbb,0xf6,0xff
	ud2
	int3
	int3
	int3
	int3
	.size drmp3__on_tell_stdio, . - drmp3__on_tell_stdio
.endif

// Delivers decoded frames, decoding more as needed.
.ifndef FROM_C_drmp3_read_pcm_frames_raw
	.section .text.drmp3_read_pcm_frames_raw,"ax",@progbits
	.globl drmp3_read_pcm_frames_raw
	.type drmp3_read_pcm_frames_raw,@function
drmp3_read_pcm_frames_raw:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	cmp qword ptr [rdi + 22936], 0
	je .L107b8f
	mov r14, rdx
	mov r15, rsi
	mov r12, rdi
	xor ebx, ebx
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L107a10:
	test r15, r15
	je .L107b5b
	mov rax, qword ptr [r12 + 32240]
	mov edx, dword ptr [r12 + 32284]
	mov ecx, dword ptr [r12 + 23020]
	sub rdx, rax
	jbe .L107a5a
	cmp rdx, rcx
	cmovae rdx, rcx
	add rax, rdx
	sub ecx, edx
	mov qword ptr [r12 + 32240], rax
	add dword ptr [r12 + 23016], edx
	mov dword ptr [r12 + 23020], ecx
.L107a5a:
	mov rdx, qword ptr [r12 + 32296]
	mov r13d, ecx
	cmp r15, r13
	cmovb r13, r15
	cmp rdx, -1
	je .L107a8f
	mov esi, dword ptr [r12 + 32288]
	sub rdx, rsi
	jbe .L107a8f
	sub rdx, rax
	jbe .L107b5b
	cmp rdx, r13
	cmovb r13, rdx
.L107a8f:
	mov edx, dword ptr [r12 + 23016]
	test r14, r14
	je .L107aef
	mov ecx, dword ptr [r12 + 23008]
	mov eax, dword ptr [r12 + 22928]
	mov rsi, rbx
	imul rsi, rax
	imul rcx, rdx
	lea rdx, [r12 + 23024]
	lea rdi, [r14 + 2*rsi]
	lea rsi, [rdx + 2*rcx]
	mov edx, r13d
	add rdx, rdx
	imul rdx, rax
	call qword ptr [rip + memcpy_ptr]
	mov rax, qword ptr [r12 + 32240]
	mov edx, dword ptr [r12 + 23016]
	mov ecx, dword ptr [r12 + 23020]
.L107aef:
	mov esi, ecx
	add rax, r13
	add edx, r13d
	add rbx, r13
	sub esi, r13d
	sub r15, r13
	mov qword ptr [r12 + 32240], rax
	mov dword ptr [r12 + 23016], edx
	mov dword ptr [r12 + 23020], esi
	je .L107b5b
	mov rdx, qword ptr [r12 + 32296]
	cmp rdx, -1
	je .L107b3a
	mov esi, dword ptr [r12 + 32288]
	sub rdx, rsi
	jbe .L107b3a
	cmp rax, rdx
	jae .L107b5b
.L107b3a:
	cmp ecx, r13d
	jne .L107b6d
	mov rdi, r12
	lea rsi, [r12 + 23024]
	xor edx, edx
	xor ecx, ecx
	call drmp3_decode_next_frame_ex
	test eax, eax
	jne .L107a10
.L107b5b:
	mov rax, rbx
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L107b6d:
	lea rdi, [rip + aDrmp3ReadPcmFr]
	lea rsi, [rip + aToolsAirplayRx]
	lea rcx, [rip + aPmp3Pcmframesr]
	mov edx, 4392
	.byte 0x67,0xe8,0x63,0xb9,0xf6,0xff
	ud2
.L107b8f:
	lea rdi, [rip + aDrmp3ReadPcmFr]
	lea rsi, [rip + aToolsAirplayRx]
	lea rcx, [rip + aPmp3OnreadVoid]
	mov edx, 4330
	.byte 0x67,0xe8,0x41,0xb9,0xf6,0xff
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
	.size drmp3_read_pcm_frames_raw, . - drmp3_read_pcm_frames_raw
.endif

// Seeks the MP3 to a sample position.
.ifndef FROM_C_drmp3_seek_to_pcm_frame
	.section .text.drmp3_seek_to_pcm_frame,"ax",@progbits
	.globl drmp3_seek_to_pcm_frame
	.type drmp3_seek_to_pcm_frame,@function
drmp3_seek_to_pcm_frame:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	xor eax, eax
	test rdi, rdi
	je .L107f3f
	mov rcx, qword ptr [rdi + 22944]
	mov rbx, rdi
	test rcx, rcx
	je .L107f3f
	test rsi, rsi
	je .L107cb2
	mov rax, qword ptr [rbx + 32272]
	test rax, rax
	je .L107c47
	mov edx, dword ptr [rbx + 32280]
	test rdx, rdx
	je .L107c47
	mov r8d, dword ptr [rbx + 32284]
	mov rdi, -1
	add r8, rsi
	cmovae rdi, r8
	cmp rdi, qword ptr [rax + 8]
	jae .L107cc8
	lea rdx, [rbx + 32264]
	xor r13d, r13d
	xor r12d, r12d
	mov dword ptr [rbp - 44], 0
	jmp .L107d1c
.L107c47:
	mov rax, qword ptr [rbx + 32240]
	mov edx, dword ptr [rbx + 32284]
	xor ecx, ecx
	sub rax, rdx
	cmovae rcx, rax
	mov eax, 1
	cmp rsi, rcx
	je .L107f3f
	jae .L107c89
	mov rdi, rbx
	mov r14, rsi
	call drmp3_seek_to_start_of_stream
	mov ecx, eax
	xor eax, eax
	test ecx, ecx
	je .L107f3f
	xor ecx, ecx
	mov rsi, r14
.L107c89:
	sub rsi, rcx
	cmp qword ptr [rbx + 22936], 0
	je .L107f35
	mov rdi, rbx
	xor edx, edx
	mov rbx, rsi
	call drmp3_read_pcm_frames_raw
	mov rsi, rbx
	mov rcx, rax
	jmp .L107f37
.L107cb2:
	mov rdi, rbx
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp drmp3_seek_to_start_of_stream
.L107cc8:
	lea r8, [rdx - 1]
	lea r10, [rax + 32]
	mov r9d, 1
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L107ce0:
	lea r11, [rdx + r9]
	cmp r11, 2
	je .L107cfc
	dec r9
	cmp qword ptr [r10], rdi
	lea r10, [r10 + 24]
	jbe .L107ce0
	neg r9
	mov r8, r9
.L107cfc:
	mov edx, r8d
	lea rdi, [rdx + 2*rdx]
	movzx r8d, word ptr [rax + 8*rdi + 16]
	mov r12, qword ptr [rax + 8*rdi + 8]
	movzx r13d, word ptr [rax + 8*rdi + 18]
	lea rdx, [rax + 8*rdi]
	mov dword ptr [rbp - 44], r8d
.L107d1c:
	mov r14, qword ptr [rdx]
	mov qword ptr [rbp - 72], rsi
	cmp r14, 2147483647
	ja .L107d55
	mov rdi, qword ptr [rbx + 22960]
	mov esi, r14d
	xor edx, edx
	xor r15d, r15d
	call rcx
	test eax, eax
	je .L107f26
	mov qword ptr [rbp - 64], r13
	mov qword ptr [rbx + 32248], r14
	jmp .L107e02
.L107d55:
	mov rdi, qword ptr [rbx + 22960]
	mov esi, 2147483647
	xor edx, edx
	xor r15d, r15d
	call rcx
	test eax, eax
	je .L107f26
	mov rax, r14
	mov r14d, 2147483648
	mov qword ptr [rbx + 32248], 2147483647
	lea r15, [rax - 2147483647]
	mov qword ptr [rbp - 56], rax
	cmp r15, r14
	jb .L107dd6
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L107da0:
	mov rdi, qword ptr [rbx + 22960]
	mov esi, 2147483647
	mov edx, 1
	call qword ptr [rbx + 22944]
	test eax, eax
	je .L107f2c
	add qword ptr [rbx + 32248], 2147483647
	add r15, -2147483647
	cmp r15, r14
	jae .L107da0
.L107dd6:
	mov rdi, qword ptr [rbx + 22960]
	mov esi, r15d
	mov edx, 1
	call qword ptr [rbx + 22944]
	test eax, eax
	je .L107f2c
	mov qword ptr [rbp - 64], r13
	add qword ptr [rbx + 32248], r15
	mov r14, qword ptr [rbp - 56]
.L107e02:
	cmp dword ptr [rbp - 44], 0
	mov qword ptr [rbx + 23016], 0
	mov qword ptr [rbx + 32240], 0
	mov qword ptr [rbx + 32312], 0
	mov dword ptr [rbx + 32344], 0
	mov byte ptr [rbx + 6152], 0
	je .L107eac
	mov qword ptr [rbp - 56], r14
	mov qword ptr [rbp - 80], r12
	lea r15, [rbx + 23024]
	xor r14d, r14d
	mov r12d, 1
	xor r13d, r13d
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L107e60:
	mov rdi, rbx
	mov rsi, r15
	xor edx, edx
	xor ecx, ecx
	call drmp3_decode_next_frame_ex
	test eax, eax
	je .L107e8d
	mov eax, dword ptr [rbx + 32292]
	inc r13d
	test eax, eax
	lea r14d, [r14 + rax + 1]
	cmovne r13d, r12d
	cmp r14d, dword ptr [rbp - 44]
	jb .L107e60
.L107e8d:
	mov qword ptr [rbx + 23016], 0
	mov r12, qword ptr [rbp - 80]
	cmp r14d, dword ptr [rbp - 44]
	mov r14, qword ptr [rbp - 56]
	jne .L107ef8
	cmp r13d, 1
	ja .L107eb5
.L107eac:
	cmp r14, qword ptr [rbx + 32264]
	jne .L107ef8
.L107eb5:
	sub r12, qword ptr [rbp - 64]
	xor eax, eax
	mov qword ptr [rbx + 32240], r12
	mov ecx, dword ptr [rbx + 32284]
	sub r12, rcx
	mov rcx, qword ptr [rbp - 72]
	cmovb r12, rax
	sub rcx, r12
	cmp qword ptr [rbx + 22936], 0
	je .L107ef3
	mov rdi, rbx
	mov rsi, rcx
	xor edx, edx
	mov rbx, rcx
	call drmp3_read_pcm_frames_raw
	mov rcx, rbx
.L107ef3:
	cmp rax, rcx
	jmp .L107f22
.L107ef8:
	mov rdi, rbx
	call drmp3_seek_to_start_of_stream
	test eax, eax
	je .L107f2c
	cmp qword ptr [rbx + 22936], 0
	je .L107f2c
	mov rdi, rbx
	mov rbx, qword ptr [rbp - 72]
	xor edx, edx
	mov rsi, rbx
	call drmp3_read_pcm_frames_raw
	cmp rax, rbx
.L107f22:
	sete r15b
.L107f26:
	movzx eax, r15b
	jmp .L107f3f
.L107f2c:
	xor r15d, r15d
	movzx eax, r15b
	jmp .L107f3f
.L107f35:
	xor ecx, ecx
.L107f37:
	xor eax, eax
	cmp rcx, rsi
	sete al
.L107f3f:
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	int3
	int3
	.size drmp3_seek_to_pcm_frame, . - drmp3_seek_to_pcm_frame
.endif

// Returns the MP3 to its first audio byte.
.ifndef FROM_C_drmp3_seek_to_start_of_stream
	.section .text.drmp3_seek_to_start_of_stream,"ax",@progbits
	.globl drmp3_seek_to_start_of_stream
	.type drmp3_seek_to_start_of_stream,@function
drmp3_seek_to_start_of_stream:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov rax, qword ptr [rdi + 22944]
	test rax, rax
	je .L108068
	mov r14, qword ptr [rdi + 32264]
	mov rbx, rdi
	cmp r14, 2147483647
	ja .L107fa3
	mov rdi, qword ptr [rbx + 22960]
	mov esi, r14d
	xor edx, edx
	xor r15d, r15d
	call rax
	test eax, eax
	je .L10805c
	mov qword ptr [rbx + 32248], r14
	jmp .L108024
.L107fa3:
	mov rdi, qword ptr [rbx + 22960]
	mov esi, 2147483647
	xor edx, edx
	xor r15d, r15d
	call rax
	test eax, eax
	je .L10805c
	mov r12d, 2147483648
	mov qword ptr [rbx + 32248], 2147483647
	nop
.L107fd0:
	add r14, -2147483647
	cmp r14, r12
	jb .L108004
	mov rdi, qword ptr [rbx + 22960]
	mov esi, 2147483647
	mov edx, 1
	call qword ptr [rbx + 22944]
	test eax, eax
	je .L10805c
	add qword ptr [rbx + 32248], 2147483647
	jmp .L107fd0
.L108004:
	mov rdi, qword ptr [rbx + 22960]
	mov esi, r14d
	mov edx, 1
	call qword ptr [rbx + 22944]
	test eax, eax
	je .L10805c
	add qword ptr [rbx + 32248], r14
.L108024:
	mov r15d, 1
	mov qword ptr [rbx + 23016], 0
	mov qword ptr [rbx + 32240], 0
	mov qword ptr [rbx + 32312], 0
	mov dword ptr [rbx + 32344], 0
	mov byte ptr [rbx + 6152], 0
.L10805c:
	mov eax, r15d
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
.L108068:
	lea rdi, [rip + aDrmp3SeekToSta]
	lea rsi, [rip + aToolsAirplayRx]
	lea rcx, [rip + aPmp3OnseekVoid]
	mov edx, 4493
	.byte 0x67,0xe8,0x68,0xb4,0xf6,0xff
	ud2
	int3
	int3
	int3
	int3
	int3
	int3
	.size drmp3_seek_to_start_of_stream, . - drmp3_seek_to_start_of_stream
.endif

// Refills the input buffer and decodes the next frame.
.ifndef FROM_C_drmp3_decode_next_frame_ex
	.section .text.drmp3_decode_next_frame_ex,"ax",@progbits
	.globl drmp3_decode_next_frame_ex
	.type drmp3_decode_next_frame_ex,@function
drmp3_decode_next_frame_ex:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 56
	mov dword ptr [rdi + 32292], 0
	mov r8, rsi
	mov rax, rdx
	mov rbx, rdi
	mov rsi, qword ptr [rdi + 32352]
	test rsi, rsi
	je .L108194
	mov rdx, qword ptr [rbx + 32360]
	test rdx, rdx
	je .L108194
	xor r15d, r15d
	cmp dword ptr [rbx + 32344], 0
	jne .L108656
	mov r13, rax
	mov rax, qword ptr [rbx + 32368]
	mov r9, r8
	mov r12, rcx
	lea r8, [rbp - 68]
	mov rdi, rbx
	mov rcx, r9
	mov r15, r9
	add rsi, rax
	sub edx, eax
	call drmp3dec_decode_frame
	test eax, eax
	je .L1085d6
.L108113:
	movzx eax, byte ptr [rbx + 6153]
	mov edx, 1152
	mov r15d, 384
	mov dword ptr [rbx + 23016], 0
	mov ecx, eax
	and eax, 14
	cmp eax, 2
	not ecx
	sete al
	test cl, 6
	shrx eax, edx, eax
	cmovne r15d, eax
	mov dword ptr [rbx + 23020], r15d
	mov rax, qword ptr [rbp - 64]
	mov qword ptr [rbx + 23008], rax
	test r13, r13
	je .L108171
	mov eax, dword ptr [rbp - 52]
	mov dword ptr [r13 + 16], eax
	vmovups xmm0, xmmword ptr [rbp - 68]
	vmovups xmmword ptr [r13], xmm0
.L108171:
	mov rax, qword ptr [rbx + 32368]
	test r12, r12
	je .L108641
	mov rcx, qword ptr [rbx + 32352]
	add rcx, rax
	mov qword ptr [r12], rcx
	jmp .L108641
.L108194:
	cmp qword ptr [rbx + 22936], 0
	mov qword ptr [rbp - 48], r8
	je .L1086d3
	xor r15d, r15d
	cmp dword ptr [rbx + 32344], 0
	jne .L108656
	mov r14, qword ptr [rbx + 32312]
	mov r12, qword ptr [rip + memmove_ptr]
	mov r15, qword ptr [rbp - 48]
	mov qword ptr [rbp - 88], rax
	mov qword ptr [rbp - 96], rcx
.L1081d0:
	cmp r14, 16383
	ja .L108351
	mov rdi, qword ptr [rbx + 32336]
	test rdi, rdi
	je .L108202
	mov rsi, qword ptr [rbx + 32328]
	mov rdx, r14
	add rsi, rdi
	call r12
	mov r13, qword ptr [rbx + 32336]
	jmp .L108205
.L108202:
	xor r13d, r13d
.L108205:
	mov qword ptr [rbx + 32328], 0
	mov r14, qword ptr [rbx + 32320]
	cmp r14, 65535
	ja .L1082d3
	mov rax, qword ptr [rbx + 22992]
	test rax, rax
	je .L10824b
	mov rdx, qword ptr [rbx + 22976]
	mov esi, 65536
	mov rdi, r13
	call rax
	test rax, rax
	jne .L1082b8
	jmp .L108668
.L10824b:
	mov rax, qword ptr [rbx + 22984]
	xor r15d, r15d
	test rax, rax
	je .L108656
	cmp qword ptr [rbx + 23000], 0
	je .L108656
	mov rsi, qword ptr [rbx + 22976]
	mov edi, 65536
	call rax
	test rax, rax
	je .L108656
	test r13, r13
	je .L1082ad
	mov rdx, r14
	mov rdi, rax
	mov rsi, r13
	mov r14, rax
	call qword ptr [rip + memcpy_ptr]
	mov rsi, qword ptr [rbx + 22976]
	mov rdi, r13
	call qword ptr [rbx + 23000]
	mov rax, r14
.L1082ad:
	mov r15, qword ptr [rbp - 48]
	mov r12, qword ptr [rip + memmove_ptr]
.L1082b8:
	mov r14d, 65536
	mov r13, rax
	mov qword ptr [rbx + 32336], rax
	mov qword ptr [rbx + 32320], 65536
.L1082d3:
	mov rax, qword ptr [rbx + 22936]
	test rax, rax
	je .L1086b1
	mov rcx, qword ptr [rbx + 32312]
	mov rsi, qword ptr [rbx + 32256]
	mov rdx, r14
	sub rdx, rcx
	cmp rsi, -1
	je .L108315
	sub rsi, qword ptr [rbx + 32248]
	cmp rdx, rsi
	cmovae rdx, rsi
	test rdx, rdx
	jne .L10831a
	mov r14, rcx
	jmp .L10833c
.L108315:
	cmp r14, rcx
	je .L108345
.L10831a:
	mov rdi, qword ptr [rbx + 22960]
	add r13, rcx
	mov rsi, r13
	call rax
	add qword ptr [rbx + 32248], rax
	mov r14, qword ptr [rbx + 32312]
	test rax, rax
	jne .L108347
.L10833c:
	test r14, r14
	je .L10853f
.L108345:
	xor eax, eax
.L108347:
	add r14, rax
	mov qword ptr [rbx + 32312], r14
.L108351:
	cmp r14, 2147483647
	ja .L10853f
	mov rsi, qword ptr [rbx + 32336]
	test rsi, rsi
	je .L10868f
	cmp qword ptr [rbx + 32320], 0
	je .L10866d
	add rsi, qword ptr [rbx + 32328]
	mov rdi, rbx
	mov edx, r14d
	mov rcx, r15
	lea r8, [rbp - 68]
	call drmp3dec_decode_frame
	movsxd rcx, dword ptr [rbp - 68]
	mov rsi, qword ptr [rbx + 32328]
	add rsi, rcx
	mov qword ptr [rbx + 32328], rsi
	mov r14, qword ptr [rbx + 32312]
	sub r14, rcx
	mov qword ptr [rbx + 32312], r14
	test eax, eax
	jne .L108551
	test ecx, ecx
	je .L1083e0
	cmp dword ptr [rbp - 56], 0
	je .L1081d0
	inc dword ptr [rbx + 32292]
	jmp .L1081d0
	.byte 0x0f,0x1f,0x40,0x00
.L1083e0:
	mov rdi, qword ptr [rbx + 32336]
	mov rdx, r14
	add rsi, rdi
	call r12
	mov qword ptr [rbx + 32328], 0
	mov rax, qword ptr [rbx + 32312]
	mov r13, qword ptr [rbx + 32320]
	mov rsi, qword ptr [rbx + 32336]
	cmp r13, rax
	jne .L108444
	mov rax, qword ptr [rbx + 22992]
	lea r14, [r13 + 65536]
	test rax, rax
	je .L10844c
	mov rdx, qword ptr [rbx + 22976]
	mov rdi, rsi
	mov rsi, r14
	call rax
	mov r12, rax
	test rax, rax
	jne .L1084b5
	jmp .L108668
.L108444:
	mov r14, r13
	jmp .L1084d4
.L10844c:
	mov rax, qword ptr [rbx + 22984]
	xor r15d, r15d
	test rax, rax
	je .L108656
	cmp qword ptr [rbx + 23000], 0
	je .L108656
	mov qword ptr [rbp - 80], rsi
	mov rsi, qword ptr [rbx + 22976]
	mov rdi, r14
	call rax
	test rax, rax
	je .L108656
	mov r15, qword ptr [rbp - 80]
	mov r12, rax
	test r15, r15
	je .L1084b1
	mov rdi, r12
	mov rsi, r15
	mov rdx, r13
	call qword ptr [rip + memcpy_ptr]
	mov rsi, qword ptr [rbx + 22976]
	mov rdi, r15
	call qword ptr [rbx + 23000]
.L1084b1:
	mov r15, qword ptr [rbp - 48]
.L1084b5:
	mov qword ptr [rbx + 32336], r12
	mov qword ptr [rbx + 32320], r14
	mov rsi, r12
	mov r12, qword ptr [rip + memmove_ptr]
	mov rax, qword ptr [rbx + 32312]
.L1084d4:
	mov rcx, qword ptr [rbx + 22936]
	test rcx, rcx
	je .L1086b1
	mov rdi, qword ptr [rbx + 32256]
	mov rdx, r14
	sub rdx, rax
	cmp rdi, -1
	je .L10850c
	sub rdi, qword ptr [rbx + 32248]
	cmp rdx, rdi
	cmovae rdx, rdi
	test rdx, rdx
	jne .L108511
	jmp .L10853f
.L10850c:
	cmp r14, rax
	je .L10853f
.L108511:
	mov rdi, qword ptr [rbx + 22960]
	add rsi, rax
	call rcx
	add qword ptr [rbx + 32248], rax
	test rax, rax
	je .L10853f
	mov r14, rax
	add r14, qword ptr [rbx + 32312]
	mov qword ptr [rbx + 32312], r14
	jmp .L1081d0
.L10853f:
	mov dword ptr [rbx + 32344], 1
	xor r15d, r15d
	jmp .L108656
.L108551:
	movzx eax, byte ptr [rbx + 6153]
	mov esi, 1152
	mov r15d, 384
	mov dword ptr [rbx + 23016], 0
	mov edx, eax
	and eax, 14
	cmp eax, 2
	not edx
	sete al
	test dl, 6
	mov rdx, qword ptr [rbp - 88]
	shrx eax, esi, eax
	cmovne r15d, eax
	mov dword ptr [rbx + 23020], r15d
	mov rax, qword ptr [rbp - 64]
	mov qword ptr [rbx + 23008], rax
	test rdx, rdx
	je .L1085b0
	mov eax, dword ptr [rbp - 52]
	mov dword ptr [rdx + 16], eax
	vmovups xmm0, xmmword ptr [rbp - 68]
	vmovups xmmword ptr [rdx], xmm0
.L1085b0:
	mov rdx, qword ptr [rbp - 96]
	test rdx, rdx
	je .L108656
	mov rax, qword ptr [rbx + 32336]
	add rax, qword ptr [rbx + 32328]
	sub rax, rcx
	mov qword ptr [rdx], rax
	jmp .L108656
.L1085d6:
	lea r14, [rbp - 68]
	jmp .L108620
	.byte 0x0f,0x1f,0x40,0x00
.L1085e0:
	mov rcx, qword ptr [rbx + 32368]
	mov rdi, rbx
	mov r8, r14
	add rcx, rax
	mov qword ptr [rbx + 32368], rcx
	add qword ptr [rbx + 32248], rax
	mov rsi, qword ptr [rbx + 32352]
	mov edx, dword ptr [rbx + 32360]
	add rsi, rcx
	sub edx, ecx
	mov rcx, r15
	call drmp3dec_decode_frame
	test eax, eax
	jne .L108113
.L108620:
	movsxd rax, dword ptr [rbp - 68]
	test rax, rax
	jle .L108637
	cmp dword ptr [rbp - 56], 0
	je .L1085e0
	inc dword ptr [rbx + 32292]
	jmp .L1085e0
.L108637:
	mov rax, qword ptr [rbx + 32368]
	xor r15d, r15d
.L108641:
	movsxd rcx, dword ptr [rbp - 68]
	add rax, rcx
	mov qword ptr [rbx + 32368], rax
	add qword ptr [rbx + 32248], rcx
.L108656:
	mov eax, r15d
	add rsp, 56
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L108668:
	xor r15d, r15d
	jmp .L108656
.L10866d:
	lea rdi, [rip + aDrmp3DecodeNex]
	lea rsi, [rip + aToolsAirplayRx]
	lea rcx, [rip + aPmp3Datacapaci]
	mov edx, 2819
	.byte 0x67,0xe8,0x63,0xae,0xf6,0xff
	ud2
.L10868f:
	lea rdi, [rip + aDrmp3DecodeNex]
	lea rsi, [rip + aToolsAirplayRx]
	lea rcx, [rip + aPmp3PdataVoid0]
	mov edx, 2818
	.byte 0x67,0xe8,0x41,0xae,0xf6,0xff
	ud2
.L1086b1:
	lea rdi, [rip + aDrmp3OnReadCla]
	lea rsi, [rip + aToolsAirplayRx]
	lea rcx, [rip + aPmp3OnreadVoid]
	mov edx, 2684
	.byte 0x67,0xe8,0x1f,0xae,0xf6,0xff
	ud2
.L1086d3:
	lea rdi, [rip + aDrmp3DecodeNex]
	lea rsi, [rip + aToolsAirplayRx]
	lea rcx, [rip + aPmp3OnreadVoid]
	mov edx, 2767
	.byte 0x67,0xe8,0xfd,0xad,0xf6,0xff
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
	.size drmp3_decode_next_frame_ex, . - drmp3_decode_next_frame_ex
.endif

// Returns the total number of samples of an MP3.
.ifndef FROM_C_drmp3_get_pcm_frame_count
	.section .text.drmp3_get_pcm_frame_count,"ax",@progbits
	.globl drmp3_get_pcm_frame_count
	.type drmp3_get_pcm_frame_count,@function
drmp3_get_pcm_frame_count:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	test rdi, rdi
	je .L1087b5
	mov rbx, qword ptr [rdi + 32296]
	mov r14, rdi
	cmp rbx, -1
	je .L108749
	mov eax, dword ptr [r14 + 32284]
	mov ecx, dword ptr [r14 + 32288]
	xor edx, edx
	cmp rbx, rax
	cmovb rax, rdx
	sub rbx, rax
	cmp rbx, rcx
	cmovb rcx, rdx
	sub rbx, rcx
	jmp .L1087b7
.L108749:
	cmp qword ptr [r14 + 22944], 0
	je .L1087b5
	mov rax, qword ptr [r14 + 32240]
	mov ecx, dword ptr [r14 + 32284]
	xor r15d, r15d
	mov rdi, r14
	sub rax, rcx
	cmovae r15, rax
	call drmp3_seek_to_start_of_stream
	test eax, eax
	je .L1087b5
	xor ecx, ecx
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L108780:
	mov rbx, rcx
	mov rdi, r14
	xor esi, esi
	xor edx, edx
	xor ecx, ecx
	call drmp3_decode_next_frame_ex
	mov ecx, eax
	add rcx, rbx
	test eax, eax
	jne .L108780
	mov rdi, r14
	call drmp3_seek_to_start_of_stream
	test eax, eax
	je .L1087b5
	mov rdi, r14
	mov rsi, r15
	call drmp3_seek_to_pcm_frame
	test eax, eax
	jne .L1087b7
.L1087b5:
	xor ebx, ebx
.L1087b7:
	mov rax, rbx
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
	int3
	int3
	int3
	.size drmp3_get_pcm_frame_count, . - drmp3_get_pcm_frame_count
.endif

// Builds a table of seek points.
.ifndef FROM_C_drmp3_calculate_seek_points
	.section .text.drmp3_calculate_seek_points,"ax",@progbits
	.globl drmp3_calculate_seek_points
	.type drmp3_calculate_seek_points,@function
drmp3_calculate_seek_points:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 472
	test rdi, rdi
	mov r15, rdx
	sete al
	test rsi, rsi
	sete cl
	or cl, al
	test rdx, rdx
	sete dl
	xor eax, eax
	or dl, cl
	jne .L108aeb
	mov r14d, dword ptr [rsi]
	test r14, r14
	je .L108aeb
	mov rcx, qword ptr [rdi + 32240]
	mov edx, dword ptr [rdi + 32284]
	xor eax, eax
	mov r12d, 0
	mov rbx, rdi
	sub rcx, rdx
	cmovae r12, rcx
	cmp qword ptr [rdi + 22944], 0
	je .L108aeb
	mov rdi, rbx
	mov qword ptr [rbp - 64], rsi
	call drmp3_seek_to_start_of_stream
	mov ecx, eax
	xor eax, eax
	test ecx, ecx
	je .L108aeb
	mov r13, -2
	xor ecx, ecx
	mov qword ptr [rbp - 56], r12
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L108870:
	mov r12, rcx
	mov rdi, rbx
	xor esi, esi
	xor edx, edx
	xor ecx, ecx
	call drmp3_decode_next_frame_ex
	mov ecx, eax
	inc r13
	add rcx, r12
	test eax, eax
	jne .L108870
	mov rdi, rbx
	call drmp3_seek_to_start_of_stream
	mov ecx, eax
	xor eax, eax
	test ecx, ecx
	je .L108aeb
	mov rsi, qword ptr [rbp - 56]
	mov rdi, rbx
	call drmp3_seek_to_pcm_frame
	test eax, eax
	je .L108ae9
	lea rax, [r13 + 1]
	cmp rax, 16
	ja .L1088f0
	mov rax, qword ptr [rbx + 32264]
	mov rcx, qword ptr [rbp - 64]
	mov r13d, 1
	mov qword ptr [r15], rax
	mov qword ptr [r15 + 8], 0
	mov dword ptr [r15 + 16], 0
.L1088e3:
	mov dword ptr [rcx], r13d
	mov eax, 1
	jmp .L108aeb
.L1088f0:
	cmp r13, r14
	mov rax, r12
	cmovae r13d, r14d
	shr rax, 32
	lea ecx, [r13 + 1]
	je .L10890e
	mov rax, r12
	xor edx, edx
	div rcx
	jmp .L108915
.L10890e:
	mov eax, r12d
	xor edx, edx
	div ecx
.L108915:
	mov rdi, rbx
	mov qword ptr [rbp - 72], rax
	call drmp3_seek_to_start_of_stream
	test eax, eax
	je .L108ae9
	mov qword ptr [rbp - 104], r15
	test r13d, r13d
	je .L108abe
	mov eax, r13d
	vxorps xmm0, xmm0, xmm0
	xor r14d, r14d
	xor r12d, r12d
	xor r15d, r15d
	mov qword ptr [rbp - 80], 0
	mov qword ptr [rbp - 96], rax
	xor eax, eax
	vmovss dword ptr [rbp - 44], xmm0
	jmp .L1089c3
.L10895b:
	test r12d, r12d
	je .L108b41
.L108964:
	mov r8, qword ptr [rbp - 80]
	mov rax, qword ptr [rbp - 512]
	mov rsi, qword ptr [rbp - 104]
	mov rdi, qword ptr [rbp - 88]
	lea rcx, [r8 + 2*r8]
	inc r8
	mov qword ptr [rsi + 8*rcx], rax
	lea eax, [r12 - 1]
	mov qword ptr [rsi + 8*rcx + 8], rdi
	mov qword ptr [rbp - 80], r8
	lea rax, [rax + 2*rax]
	mov edx, dword ptr [rbp + 8*rax - 496]
	sub edx, dword ptr [rbp - 496]
	mov word ptr [rsi + 8*rcx + 16], dx
	mov edx, edi
	mov eax, dword ptr [rbp + 8*rax - 504]
	sub edx, eax
	mov rax, rdi
	mov word ptr [rsi + 8*rcx + 18], dx
	cmp r8, qword ptr [rbp - 96]
	je .L108abe
.L1089c3:
	add rax, qword ptr [rbp - 72]
	mov qword ptr [rbp - 88], rax
	test r12d, r12d
	je .L1089e0
	cmp rax, r15
	jb .L108964
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1089e0:
	cmp r12d, 17
	jne .L108a05
	mov edx, 384
	lea rdi, [rbp - 512]
	lea rsi, [rbp - 488]
	call qword ptr [rip + memmove_ptr]
	mov r12d, 16
.L108a05:
	mov rax, qword ptr [rbx + 32248]
	sub rax, qword ptr [rbx + 32312]
	jb .L108afd
	mov ecx, r12d
	mov rdi, rbx
	xor esi, esi
	xor edx, edx
	lea rcx, [rcx + 2*rcx]
	mov qword ptr [rbp + 8*rcx - 512], rax
	mov qword ptr [rbp + 8*rcx - 504], r15
	mov qword ptr [rbp + 8*rcx - 496], r14
	xor ecx, ecx
	call drmp3_decode_next_frame_ex
	test eax, eax
	je .L10895b
	mov edx, dword ptr [rbx + 23012]
	mov ecx, dword ptr [rbx + 22932]
	vcvtsi2ss xmm0, xmm15, rdx
	vcvtsi2ss xmm1, xmm15, rcx
	vdivss xmm0, xmm0, xmm1
	vxorps xmm1, xmm1, xmm1
	vucomiss xmm0, xmm1
	jbe .L108b1f
	vcvtsi2ss xmm1, xmm15, eax
	mov ecx, dword ptr [rbx + 32292]
	inc ecx
	vdivss xmm0, xmm1, xmm0
	add r14, rcx
	vaddss xmm0, xmm0, dword ptr [rbp - 44]
	vcvttss2si rax, xmm0
	mov eax, eax
	vcvtsi2ss xmm1, xmm15, rax
	add r15, rax
	inc r12d
	vsubss xmm0, xmm0, xmm1
	vmovss dword ptr [rbp - 44], xmm0
	je .L1089e0
	cmp qword ptr [rbp - 88], r15
	jae .L1089e0
	jmp .L108964
.L108abe:
	mov rdi, rbx
	call drmp3_seek_to_start_of_stream
	test eax, eax
	je .L108ae9
	mov rsi, qword ptr [rbp - 56]
	mov rdi, rbx
	call drmp3_seek_to_pcm_frame
	mov rcx, qword ptr [rbp - 64]
	test eax, eax
	mov eax, 0
	jne .L1088e3
	jmp .L108aeb
.L108ae9:
	xor eax, eax
.L108aeb:
	add rsp, 472
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L108afd:
	lea rdi, [rip + aDrmp3Calculate]
	lea rsi, [rip + aToolsAirplayRx]
	lea rcx, [rip + aPmp3Streamcurs]
	mov edx, 4891
	.byte 0x67,0xe8,0xd3,0xa9,0xf6,0xff
	ud2
.L108b1f:
	lea rdi, [rip + aDrmp3Accumulat]
	lea rsi, [rip + aToolsAirplayRx]
	lea rcx, [rip + aSrcratio0]
	mov edx, 4802
	.byte 0x67,0xe8,0xb1,0xa9,0xf6,0xff
	ud2
.L108b41:
	lea rdi, [rip + aDrmp3Calculate]
	lea rsi, [rip + aToolsAirplayRx]
	lea rcx, [rip + aMp3frameinfoco]
	mov edx, 4907
	.byte 0x67,0xe8,0x8f,0xa9,0xf6,0xff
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
	.size drmp3_calculate_seek_points, . - drmp3_calculate_seek_points
.endif

// Allocates with the caller's callbacks or malloc.
.ifndef FROM_C_drmp3__malloc_from_callbacks
	.section .text.drmp3__malloc_from_callbacks,"ax",@progbits
	.globl drmp3__malloc_from_callbacks
	.type drmp3__malloc_from_callbacks,@function
drmp3__malloc_from_callbacks:
	test rsi, rsi
	je .L108b83
	mov rax, qword ptr [rsi + 8]
	test rax, rax
	je .L108b89
	mov rsi, qword ptr [rsi]
	jmp rax
.L108b83:
	jmp qword ptr [rip + malloc_ptr]
.L108b89:
	mov rax, qword ptr [rsi + 16]
	test rax, rax
	je .L108b9c
	mov rdx, qword ptr [rsi]
	mov rsi, rdi
	xor edi, edi
	jmp rax
.L108b9c:
	xor eax, eax
	ret
	int3
	.size drmp3__malloc_from_callbacks, . - drmp3__malloc_from_callbacks
.endif

// Performs the 36 point inverse transform of Layer III.
.ifndef FROM_C_drmp3_L3_imdct36
	.section .text.drmp3_L3_imdct36,"ax",@progbits
	.globl drmp3_L3_imdct36
	.type drmp3_L3_imdct36,@function
drmp3_L3_imdct36:
	mov eax, ecx
	xor ecx, ecx
	shl rax, 2
	lea rax, [rax + 8*rax]
	.byte 0x0f,0x1f,0x40,0x00
.L11a6d0:
	vmovss xmm0, dword ptr [rdi + 2*rcx + 4]
	vmovss xmm1, dword ptr [rdi + 2*rcx + 8]
	vmovss xmm5, dword ptr [rdi + 2*rcx + 40]
	vmovss xmm6, dword ptr [rdi + 2*rcx + 56]
	vmovss xmm4, dword ptr [rip + int_aedd28]
	vmovss xmm12, dword ptr [rdi + 2*rcx + 60]
	vsubss xmm14, xmm0, xmm1
	vaddss xmm7, xmm0, xmm1
	vmovss xmm0, dword ptr [rdi + 2*rcx + 16]
	vmovss xmm1, dword ptr [rdi + 2*rcx + 12]
	vmovaps xmm15, xmm4
	vsubss xmm2, xmm0, xmm1
	vaddss xmm3, xmm0, xmm1
	vmovss xmm0, dword ptr [rdi + 2*rcx + 20]
	vmovss dword ptr [rsp - 4], xmm2
	vmovss xmm2, dword ptr [rdi + 2*rcx + 24]
	vsubss xmm1, xmm0, xmm2
	vaddss xmm0, xmm0, xmm2
	vmovss xmm2, dword ptr [rdi + 2*rcx + 28]
	vmovss dword ptr [rsp - 20], xmm0
	vmovss xmm0, dword ptr [rdi + 2*rcx + 32]
	vmovss dword ptr [rsp - 12], xmm1
	vsubss xmm1, xmm0, xmm2
	vmovss dword ptr [rsp - 16], xmm1
	vaddss xmm1, xmm0, xmm2
	vmovss xmm2, dword ptr [rdi + 2*rcx + 36]
	vsubss xmm8, xmm2, xmm5
	vaddss xmm11, xmm2, xmm5
	vmovss xmm2, dword ptr [rdi + 2*rcx + 48]
	vmovss xmm5, dword ptr [rdi + 2*rcx + 44]
	vsubss xmm0, xmm2, xmm5
	vaddss xmm2, xmm2, xmm5
	vmovss xmm5, dword ptr [rdi + 2*rcx + 52]
	vmovss dword ptr [rsp - 8], xmm0
	vmovaps xmm0, xmm4
	vbroadcastss xmm4, dword ptr [rip + int_aede0c]
	vsubss xmm10, xmm5, xmm6
	vaddss xmm13, xmm5, xmm6
	vmovss xmm5, dword ptr [rdi + 2*rcx + 64]
	vsubss xmm6, xmm5, xmm12
	vaddss xmm5, xmm12, xmm5
	vmovss xmm12, dword ptr [rdi + 2*rcx]
	vxorps xmm9, xmm5, xmm4
	vsubss xmm9, xmm9, xmm3
	vfnmsub213ss xmm0, xmm2, xmm12
	vsubss xmm2, xmm2, xmm12
	vxorps xmm12, xmm1, xmm4
	vsubss xmm4, xmm5, xmm1
	vsubss xmm12, xmm12, xmm3
	vsubss xmm3, xmm3, xmm5
	vmovss xmm5, dword ptr [rip + mp3_int_aede18]
	vsubss xmm3, xmm3, xmm1
	vmovaps xmm1, xmm15
	vfnmadd213ss xmm1, xmm3, xmm2
	vaddss xmm15, xmm2, xmm3
	vmovss xmm2, dword ptr [rip + mp3_int_aee024]
	vmovss xmm3, dword ptr [rip + mp3_int_aeda88]
	vmulss xmm9, xmm9, xmm5
	vmulss xmm2, xmm12, xmm2
	vmulss xmm12, xmm3, dword ptr [rsp - 20]
	vsubss xmm5, xmm0, xmm2
	vaddss xmm2, xmm0, xmm2
	vaddss xmm5, xmm9, xmm5
	vsubss xmm9, xmm0, xmm9
	vmovss xmm0, dword ptr [rip + mp3_int_aede1c]
	vmulss xmm4, xmm4, xmm0
	vaddss xmm0, xmm9, xmm4
	vsubss xmm2, xmm2, xmm4
	vaddss xmm4, xmm11, xmm7
	vsubss xmm9, xmm11, xmm13
	vsubss xmm11, xmm7, xmm11
	vaddss xmm7, xmm13, xmm7
	vsubss xmm11, xmm11, xmm13
	vmovss xmm13, dword ptr [rip + mp3_int_aedaf8]
	vmulss xmm4, xmm13, xmm4
	vmovss xmm13, dword ptr [rip + mp3_int_aede20]
	vmulss xmm9, xmm9, xmm13
	vsubss xmm13, xmm9, xmm12
	vaddss xmm9, xmm12, xmm9
	vsubss xmm13, xmm13, xmm4
	vsubss xmm4, xmm4, xmm12
	vmovss xmm12, dword ptr [rip + mp3_int_aee0d4]
	vmulss xmm7, xmm12, xmm7
	vsubss xmm4, xmm4, xmm7
	vsubss xmm7, xmm9, xmm7
	vmulss xmm9, xmm11, xmm3
	vsubss xmm11, xmm2, xmm13
	vaddss xmm2, xmm13, xmm2
	vmovss xmm13, dword ptr [rsp - 4]
	vaddss xmm12, xmm9, xmm1
	vaddss xmm3, xmm5, xmm7
	vsubss xmm1, xmm1, xmm9
	vsubss xmm9, xmm8, xmm14
	vmulss xmm9, xmm9, dword ptr [rip + mp3_int_aede1c]
	vinsertps xmm11, xmm11, xmm12, 16
	vsubss xmm12, xmm5, xmm7
	vinsertps xmm11, xmm11, xmm12, 32
	vaddss xmm12, xmm0, xmm4
	vsubss xmm0, xmm0, xmm4
	vinsertps xmm0, xmm15, xmm0, 16
	vinsertps xmm11, xmm11, xmm12, 48
	vmovss xmm12, dword ptr [rip + int_aedd28]
	vinsertps xmm0, xmm0, xmm3, 32
	vmovss xmm3, dword ptr [rdi + 2*rcx + 68]
	vinsertps xmm0, xmm0, xmm1, 48
	vmovss xmm1, dword ptr [rsp - 12]
	vmovaps xmm4, xmm12
	vfmadd213ss xmm4, xmm1, xmm3
	vsubss xmm1, xmm3, xmm1
	vaddss xmm3, xmm10, xmm8
	vmulss xmm5, xmm3, dword ptr [rip + mp3_int_aee024]
	vaddss xmm3, xmm10, xmm14
	vmulss xmm7, xmm3, dword ptr [rip + mp3_int_aede18]
	vsubss xmm3, xmm14, xmm10
	vmovss xmm14, dword ptr [rip + mp3_int_aeda88]
	vaddss xmm8, xmm8, xmm3
	vmovaps xmm3, xmm12
	vmovss xmm12, dword ptr [rsp - 16]
	vfnmadd213ss xmm3, xmm8, xmm1
	vaddss xmm1, xmm8, xmm1
	vsubss xmm8, xmm4, xmm5
	vsubss xmm10, xmm12, xmm13
	vmulss xmm10, xmm10, dword ptr [rip + mp3_int_aede20]
	vaddss xmm8, xmm8, xmm7
	vsubss xmm7, xmm4, xmm7
	vaddss xmm4, xmm4, xmm5
	vmulss xmm5, xmm14, dword ptr [rsp - 8]
	vaddss xmm7, xmm9, xmm7
	vsubss xmm4, xmm4, xmm9
	vaddss xmm9, xmm12, xmm6
	vmulss xmm9, xmm9, dword ptr [rip + mp3_int_aedaf8]
	vsubss xmm12, xmm6, xmm12
	vaddss xmm6, xmm13, xmm6
	vmulss xmm6, xmm6, dword ptr [rip + mp3_int_aee0d4]
	vsubss xmm12, xmm12, xmm13
	vsubss xmm13, xmm10, xmm5
	vsubss xmm13, xmm13, xmm9
	vsubss xmm9, xmm9, xmm5
	vaddss xmm5, xmm10, xmm5
	vmulss xmm10, xmm12, xmm14
	vbroadcastss xmm14, dword ptr [rip + int_aede0c]
	vsubss xmm9, xmm9, xmm6
	vsubss xmm5, xmm5, xmm6
	vsubss xmm12, xmm4, xmm13
	vaddss xmm15, xmm13, xmm4
	vaddss xmm6, xmm9, xmm7
	vsubss xmm7, xmm7, xmm9
	vsubss xmm9, xmm8, xmm5
	vaddss xmm5, xmm8, xmm5
	vaddss xmm8, xmm10, xmm3
	vsubss xmm10, xmm3, xmm10
	vxorps xmm4, xmm8, xmm14
	vxorps xmm6, xmm14, xmm6
	vunpcklps xmm4, xmm12, xmm4
	vmovups xmm12, xmmword ptr [rdx + 36]
	vinsertps xmm4, xmm4, xmm9, 32
	vmovaps xmm9, xmmword ptr [rip + mp3_block_ab5db0]
	vinsertps xmm4, xmm4, xmm6, 48
	vxorps xmm6, xmm14, xmm7
	vunpcklps xmm1, xmm1, xmm6
	vmovups xmm6, xmmword ptr [rdx]
	vinsertps xmm1, xmm1, xmm5, 32
	vxorps xmm5, xmm10, xmm14
	vmovaps xmm10, xmmword ptr [rip + mp3_block_ab8250]
	vinsertps xmm1, xmm1, xmm5, 48
	vmovups xmm5, xmmword ptr [rsi + rcx]
	vmulps xmm8, xmm9, xmm4
	vmulps xmm9, xmm11, xmm9
	vmulps xmm7, xmm11, xmm10
	vmulps xmm4, xmm10, xmm4
	vmovaps xmm11, xmmword ptr [rip + mp3_block_ab70f0]
	vsubps xmm4, xmm9, xmm4
	vaddps xmm7, xmm8, xmm7
	vmovups xmmword ptr [rsi + rcx], xmm4
	vmulps xmm4, xmm5, xmm6
	vmulps xmm9, xmm12, xmm7
	vsubps xmm4, xmm4, xmm9
	vmovaps xmm9, xmmword ptr [rip + mp3_block_ab76c0]
	vmovups xmmword ptr [rdi + 2*rcx], xmm4
	vmulps xmm4, xmm12, xmm5
	vmulps xmm5, xmm6, xmm7
	vmulps xmm6, xmm11, xmm0
	vaddps xmm4, xmm4, xmm5
	vmulps xmm7, xmm9, xmm1
	vmulps xmm0, xmm9, xmm0
	vmulps xmm1, xmm11, xmm1
	vshufps xmm4, xmm4, xmm4, 27
	vmovups xmmword ptr [rdi + 2*rcx + 56], xmm4
	vmovups xmm4, xmmword ptr [rsi + rcx + 16]
	vmovups xmm5, xmmword ptr [rdx + 16]
	vmovups xmm10, xmmword ptr [rdx + 52]
	vsubps xmm0, xmm0, xmm1
	vaddps xmm6, xmm7, xmm6
	vmovups xmmword ptr [rsi + rcx + 16], xmm0
	vmulps xmm0, xmm4, xmm5
	vmulps xmm1, xmm10, xmm6
	vsubps xmm0, xmm0, xmm1
	vmulps xmm1, xmm5, xmm6
	vmovups xmmword ptr [rdi + 2*rcx + 16], xmm0
	vmulps xmm0, xmm10, xmm4
	vmovss xmm4, dword ptr [rip + mp3_int_aedc04]
	vaddps xmm0, xmm0, xmm1
	vmulss xmm1, xmm15, dword ptr [rip + mp3_int_aee148]
	vshufps xmm0, xmm0, xmm0, 27
	vmovups xmmword ptr [rdi + 2*rcx + 40], xmm0
	vmulss xmm0, xmm15, xmm4
	.byte 0xc4,0xe2,0x69,0xb9,0x05,0x32,0x33,0x9d,0x00
	vfmadd231ss xmm1, xmm4, xmm2
	vmovss xmm2, dword ptr [rsi + rcx + 32]
	vmovss dword ptr [rsi + rcx + 32], xmm1
	vmulss xmm1, xmm0, dword ptr [rdx + 68]
	vfmsub231ss xmm1, xmm2, dword ptr [rdx + 32]
	vmovss dword ptr [rdi + 2*rcx + 32], xmm1
	vmulss xmm0, xmm0, dword ptr [rdx + 32]
	vfmadd231ss xmm0, xmm2, dword ptr [rdx + 68]
	vmovss dword ptr [rdi + 2*rcx + 36], xmm0
	add rcx, 36
	cmp eax, ecx
	jne .L11a6d0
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
	.size drmp3_L3_imdct36, . - drmp3_L3_imdct36
.endif

// Computes two output samples of the synthesis filter.
.ifndef FROM_C_drmp3d_synth_pair
	.section .text.drmp3d_synth_pair,"ax",@progbits
	.globl drmp3d_synth_pair
	.type drmp3d_synth_pair,@function
drmp3d_synth_pair:
	vmovss xmm0, dword ptr [rdx + 3584]
	vmovss xmm1, dword ptr [rdx + 256]
	vmovss xmm2, dword ptr [rdx + 768]
	mov ax, 32767
	mov cx, 32767
	vsubss xmm0, xmm0, dword ptr [rdx]
	vaddss xmm1, xmm1, dword ptr [rdx + 3328]
	vmulss xmm0, xmm0, dword ptr [rip + mp3_int_aee064]
	.byte 0xc4,0xe2,0x79,0x99,0x0d,0xeb,0x34,0x9d,0x00
	vmovss xmm0, dword ptr [rdx + 3072]
	vsubss xmm0, xmm0, dword ptr [rdx + 512]
	.byte 0xc4,0xe2,0x71,0x99,0x05,0xc6,0x36,0x9d,0x00
	vaddss xmm1, xmm2, dword ptr [rdx + 2816]
	.byte 0xc4,0xe2,0x79,0x99,0x0d,0x1d,0x30,0x9d,0x00
	vmovss xmm0, dword ptr [rdx + 2560]
	vsubss xmm0, xmm0, dword ptr [rdx + 1024]
	.byte 0xc4,0xe2,0x71,0x99,0x05,0x08,0x31,0x9d,0x00
	vmovss xmm1, dword ptr [rdx + 1280]
	vaddss xmm1, xmm1, dword ptr [rdx + 2304]
	.byte 0xc4,0xe2,0x79,0x99,0x0d,0x47,0x36,0x9d,0x00
	vmovss xmm0, dword ptr [rdx + 2048]
	vsubss xmm2, xmm0, dword ptr [rdx + 1536]
	vmovss xmm0, dword ptr [rdx + 1792]
	.byte 0xc4,0xe2,0x71,0x99,0x15,0x4e,0x2f,0x9d,0x00
	.byte 0xc4,0xe2,0x69,0x99,0x05,0x49,0x2f,0x9d,0x00
	vucomiss xmm0, dword ptr [rip + mp3_int_aedafc]
	jae .L11ac35
	vmovss xmm1, dword ptr [rip + mp3_int_aedccc]
	mov cx, 32768
	vucomiss xmm1, xmm0
	jae .L11ac35
	vaddss xmm0, xmm0, dword ptr [rip + int_aedd28]
	vcvttss2si r8d, xmm0
	movsx ecx, r8w
	sar ecx, 15
	add ecx, r8d
.L11ac35:
	mov word ptr [rdi], cx
	vmovss xmm0, dword ptr [rdx + 3592]
	vmovss xmm1, dword ptr [rdx + 3080]
	vmovss xmm2, dword ptr [rdx + 8]
	vmulss xmm0, xmm0, dword ptr [rip + mp3_int_aedf6c]
	.byte 0xc4,0xe2,0x79,0x99,0x0d,0xca,0x31,0x9d,0x00
	vmovss xmm0, dword ptr [rdx + 2568]
	.byte 0xc4,0xe2,0x71,0x99,0x05,0xb5,0x35,0x9d,0x00
	vmovss xmm1, dword ptr [rdx + 2056]
	.byte 0xc4,0xe2,0x79,0x99,0x0d,0xe0,0x35,0x9d,0x00
	vmovss xmm0, dword ptr [rdx + 1544]
	.byte 0xc4,0xe2,0x71,0x99,0x05,0xef,0x2e,0x9d,0x00
	vmovss xmm1, dword ptr [rdx + 1032]
	.byte 0xc4,0xe2,0x79,0x99,0x0d,0xc2,0x35,0x9d,0x00
	vmovss xmm0, dword ptr [rdx + 520]
	.byte 0xc4,0xe2,0x71,0x99,0x05,0xb5,0x35,0x9d,0x00
	.byte 0xc4,0xe2,0x69,0xb9,0x05,0x7c,0x2f,0x9d,0x00
	vucomiss xmm0, dword ptr [rip + mp3_int_aedafc]
	jae .L11acec
	vmovss xmm1, dword ptr [rip + mp3_int_aedccc]
	mov ax, 32768
	vucomiss xmm1, xmm0
	jae .L11acec
	vaddss xmm0, xmm0, dword ptr [rip + int_aedd28]
	vcvttss2si ecx, xmm0
	movsx eax, cx
	sar eax, 15
	add eax, ecx
.L11acec:
	shl esi, 4
	movsxd rcx, esi
	mov word ptr [rdi + 2*rcx], ax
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
	.size drmp3d_synth_pair, . - drmp3d_synth_pair
.endif

// Clears an MPEG audio frame structure.
.ifndef FROM_C_mad_frame_init
	.section .text.mad_frame_init,"ax",@progbits
	.globl mad_frame_init
	.type mad_frame_init,@function
mad_frame_init:
	lea rax, [rip + mp3_data_3498970]
	vxorps xmm0, xmm0, xmm0
	mov qword ptr [rdi + 32], 0
	mov edx, 9220
	xor esi, esi
	vmovups ymmword ptr [rdi], ymm0
	vmovups xmm0, xmmword ptr [rax]
	vmovups xmmword ptr [rdi + 40], xmm0
	mov qword ptr [rdi + 9280], 0
	add rdi, 56
	vzeroupper
	jmp qword ptr [rip + memset_ptr]
	int3
	.size mad_frame_init, . - mad_frame_init
.endif

// Frees the frame's overlap buffer.
.ifndef FROM_C_mad_frame_finish
	.section .text.mad_frame_finish,"ax",@progbits
	.globl mad_frame_finish
	.type mad_frame_finish,@function
mad_frame_finish:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	mov rdi, qword ptr [rdi + 9280]
	test rdi, rdi
	je .L131906
	call qword ptr [rip + free_ptr]
	mov qword ptr [rbx + 9280], 0
.L131906:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	int3
	int3
	int3
	.size mad_frame_finish, . - mad_frame_finish
.endif

// Finds the next sync word and reads the frame header.
.ifndef FROM_C_mad_header_decode
	.section .text.mad_header_decode,"ax",@progbits
	.globl mad_header_decode
	.type mad_header_decode,@function
mad_header_decode:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 232
	mov rbx, rsi
	mov rsi, qword ptr [rsi + 48]
	test rsi, rsi
	je .L131966
	mov r12, qword ptr [rbx + 8]
	mov rax, qword ptr [rbx + 16]
	mov ecx, dword ptr [rbx + 24]
	mov r14, rdi
	test rax, rax
	je .L131972
	test ecx, ecx
	jne .L13194b
	mov rsi, qword ptr [rbx + 40]
.L13194b:
	mov rdx, r12
	mov rcx, rax
	sub rdx, rsi
	sub rcx, rdx
	jbe .L131979
	mov qword ptr [rbx + 16], rcx
.L13195d:
	mov qword ptr [rbx + 48], r12
	jmp .L131d7b
.L131966:
	mov dword ptr [rbx + 112], 2
	jmp .L131d96
.L131972:
	test ecx, ecx
	sete al
	jmp .L13198d
.L131979:
	add rsi, rax
	xor eax, eax
	mov qword ptr [rbx + 16], 0
	mov dword ptr [rbx + 24], 1
.L13198d:
	lea r13, [r14 + 40]
	lea r15, [rbx + 56]
	mov qword ptr [rbp - 80], r12
	mov qword ptr [rbp - 72], r13
	jmp .L1319a9
	nop
.L1319a0:
	inc rsi
	mov al, 1
	mov qword ptr [rbx + 48], rsi
.L1319a9:
	test al, 1
	je .L1319e0
	mov rdi, r15
	.byte 0x67,0xe8,0x6a,0x07,0x00,0x00
	mov rdi, rbx
	.byte 0x67,0xe8,0xe1,0x8a,0x00,0x00
	cmp eax, -1
	je .L131db4
	mov rdi, r15
	.byte 0x67,0xe8,0x7f,0x07,0x00,0x00
	mov rsi, rax
	jmp .L131a03
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1319e0:
	mov rax, r12
	sub rax, rsi
	cmp rax, 7
	jle .L131d77
	cmp byte ptr [rsi], -1
	jne .L131d84
	cmp byte ptr [rsi + 1], -33
	jbe .L131d84
.L131a03:
	mov rdi, r15
	lea rax, [rsi + 1]
	mov dword ptr [rbx + 112], 0
	mov qword ptr [rbx + 40], rsi
	mov qword ptr [rbx + 48], rax
	.byte 0x67,0xe8,0x01,0x07,0x00,0x00
	mov rdi, r14
	mov rsi, rbx
	call decode_header
	cmp eax, -1
	je .L131d96
	mov eax, dword ptr [r14]
	cmp eax, 1
	je .L131a60
	cmp eax, 3
	jne .L131a70
	test dword ptr [r14 + 32], 4096
	mov edx, 576
	mov eax, 1152
	cmove rdx, rax
	jmp .L131a75
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L131a60:
	mov edx, 384
	jmp .L131a75
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L131a70:
	mov edx, 1152
.L131a75:
	mov ecx, dword ptr [r14 + 24]
	mov rdi, r13
	xor esi, esi
	.byte 0x67,0xe8,0x5c,0xad,0x00,0x00
	mov rax, qword ptr [r14 + 16]
	test rax, rax
	je .L131ad0
	mov edx, dword ptr [r14]
	mov ecx, dword ptr [r14 + 32]
	mov esi, 263
	bextr edi, ecx, esi
	cmp edx, 3
	je .L131d02
.L131aa7:
	mov esi, 144
	cmp edx, 1
	jne .L131d16
	mov esi, dword ptr [r14 + 24]
	shl rax, 2
	xor edx, edx
	lea rax, [rax + 2*rax]
	div rsi
	add edi, eax
	shl edi, 2
	jmp .L131d25
.L131ad0:
	mov rax, qword ptr [rbx + 32]
	test rax, rax
	je .L131afd
	cmp dword ptr [rbx + 24], 0
	mov edx, dword ptr [r14]
	je .L131b02
	cmp rax, 640001
	jb .L131cdc
	mov ecx, 3
	cmp edx, 3
	je .L131b04
	jmp .L131cdc
.L131afd:
	mov ecx, dword ptr [r14]
	jmp .L131b04
.L131b02:
	mov ecx, edx
.L131b04:
	vmovups xmm0, xmmword ptr [r15]
	mov r12d, 72
	mov eax, 144
	mov rdi, rbx
	vmovaps xmmword ptr [rbp - 64], xmm0
	mov r13d, dword ptr [r14 + 32]
	test r13d, 4096
	cmove r12, rax
	cmp ecx, 3
	cmovne r12, rax
	.byte 0x67,0xe8,0x68,0x89,0x00,0x00
	test eax, eax
	jne .L131dca
	mov eax, 263
	bextr eax, r13d, eax
	xor r13d, r13d
	mov ecx, eax
	shl eax, 2
	xor ecx, 1
	mov dword ptr [rbp - 48], eax
	mov dword ptr [rbp - 44], ecx
	jmp .L131baf
.L131b5d:
	sub eax, dword ptr [rbp - 48]
	add eax, 4
	imul rax, rcx
	movabs rcx, -5853766786057164379
	mov rdx, rax
	mulx r13, r13, rcx
	shr r13, 15
	cmp r13, 8
	jae .L131c7e
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L131b90:
	mov rdi, r15
	mov esi, 8
	.byte 0x67,0xe8,0xc2,0x05,0x00,0x00
	mov rdi, rbx
	.byte 0x67,0xe8,0xf9,0x88,0x00,0x00
	test eax, eax
	jne .L131ca0
.L131baf:
	vmovups ymm0, ymmword ptr [rbx]
	vmovups ymm1, ymmword ptr [rbx + 32]
	vmovups ymm2, ymmword ptr [rbx + 64]
	vmovups ymm3, ymmword ptr [rbx + 88]
	lea rdi, [rbp - 144]
	lea rsi, [rbp - 272]
	vmovups ymmword ptr [rbp - 208], ymm2
	vmovups ymmword ptr [rbp - 272], ymm0
	vmovups ymmword ptr [rbp - 240], ymm1
	vmovups ymmword ptr [rbp - 184], ymm3
	vmovups ymm0, ymmword ptr [r14]
	vmovups ymm1, ymmword ptr [r14 + 24]
	vmovups ymmword ptr [rbp - 144], ymm0
	vmovups ymmword ptr [rbp - 120], ymm1
	vzeroupper
	call decode_header
	test eax, eax
	jne .L131b90
	mov eax, dword ptr [rbp - 144]
	cmp eax, dword ptr [r14]
	jne .L131b90
	mov eax, dword ptr [rbp - 120]
	cmp eax, dword ptr [r14 + 24]
	jne .L131b90
	mov rdi, r15
	.byte 0x67,0xe8,0x13,0x05,0x00,0x00
	sub eax, dword ptr [rbx + 40]
	cmp dword ptr [r14], 1
	mov ecx, dword ptr [r14 + 24]
	je .L131b5d
	add eax, dword ptr [rbp - 44]
	xor edx, edx
	imul rax, rcx
	movabs rcx, 2361183241434822607
	div r12
	shr rax, 3
	mov rdx, rax
	mulx r13, r13, rcx
	shr r13, 4
	cmp r13, 8
	jb .L131b90
.L131c7e:
	vmovaps xmm0, xmmword ptr [rbp - 64]
	vmovups xmmword ptr [r15], xmm0
	mov edx, dword ptr [r14]
	cmp r13, 641
	jae .L131cc0
	jmp .L131cc9
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L131ca0:
	vmovaps xmm0, xmmword ptr [rbp - 64]
	vmovups xmmword ptr [r15], xmm0
	cmp r13, 8
	jb .L131d8f
	mov edx, dword ptr [r14]
	cmp r13, 641
	jb .L131cc9
.L131cc0:
	cmp edx, 3
	je .L131d8f
.L131cc9:
	imul rax, r13, 1000
	mov r12, qword ptr [rbp - 80]
	mov r13, qword ptr [rbp - 72]
	mov qword ptr [rbx + 32], rax
.L131cdc:
	mov qword ptr [r14 + 16], rax
	mov esi, 1024
	mov ecx, dword ptr [r14 + 32]
	or ecx, esi
	mov dword ptr [r14 + 32], ecx
	mov esi, 263
	bextr edi, ecx, esi
	cmp edx, 3
	jne .L131aa7
.L131d02:
	test ecx, 4096
	mov esi, 72
	mov edx, 144
	cmove rsi, rdx
.L131d16:
	imul rax, rsi
	mov esi, dword ptr [r14 + 24]
	xor edx, edx
	div rsi
	add edi, eax
.L131d25:
	mov rsi, qword ptr [rbx + 40]
	mov rdx, r12
	lea eax, [rdi + 8]
	sub rdx, rsi
	cmp rdx, rax
	jl .L131d77
	mov eax, edi
	add rax, rsi
	mov qword ptr [rbx + 48], rax
	cmp dword ptr [rbx + 24], 0
	jne .L131d6c
	mov rdx, r12
	sub rdx, rax
	cmp rdx, 2
	jl .L131d65
	cmp byte ptr [rax], -1
	jne .L1319a0
	cmp byte ptr [rax + 1], -33
	jbe .L1319a0
.L131d65:
	mov dword ptr [rbx + 24], 1
.L131d6c:
	or ecx, 8
	xor eax, eax
	mov dword ptr [r14 + 32], ecx
	jmp .L131da2
.L131d77:
	mov qword ptr [rbx + 48], rsi
.L131d7b:
	mov dword ptr [rbx + 112], 1
	jmp .L131d96
.L131d84:
	mov qword ptr [rbx + 40], rsi
	inc rsi
	mov qword ptr [rbx + 48], rsi
.L131d8f:
	mov dword ptr [rbx + 112], 257
.L131d96:
	mov dword ptr [rbx + 24], 0
	mov eax, 4294967295
.L131da2:
	add rsp, 232
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L131db4:
	mov rax, r12
	sub rax, qword ptr [rbx + 48]
	cmp rax, 8
	jl .L131d7b
	add r12, -8
	jmp .L13195d
.L131dca:
	vmovaps xmm0, xmmword ptr [rbp - 64]
	vmovups xmmword ptr [r15], xmm0
	mov dword ptr [rbx + 112], 257
	jmp .L131d96
	int3
	int3
	int3
	.size mad_header_decode, . - mad_header_decode
.endif

// Parses the fields of an MPEG audio header.
.ifndef FROM_C_decode_header
	.section .text.decode_header,"ax",@progbits
	.globl decode_header
	.type decode_header,@function
decode_header:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 16
	mov qword ptr [rdi + 32], 0
	mov r14, rsi
	lea r12, [rbp - 48]
	mov rbx, rdi
	mov rsi, qword ptr [rsi + 8]
	mov rdi, r12
	.byte 0x67,0xe8,0x12,0x03,0x00,0x00
	lea r15, [r14 + 56]
	mov rsi, r12
	mov rdi, r15
	.byte 0x67,0xe8,0x12,0x03,0x00,0x00
	cmp eax, 31
	ja .L131e35
.L131e23:
	mov dword ptr [r14 + 112], 1
	mov eax, 4294967295
	jmp .L132060
.L131e35:
	mov rdi, r15
	mov esi, 11
	.byte 0x67,0xe8,0x1d,0x03,0x00,0x00
	mov rdi, r15
	mov esi, 1
	.byte 0x67,0xe8,0x4f,0x03,0x00,0x00
	test rax, rax
	jne .L131e5a
	or byte ptr [rbx + 33], 64
.L131e5a:
	mov rdi, r15
	mov esi, 1
	.byte 0x67,0xe8,0x38,0x03,0x00,0x00
	mov ecx, dword ptr [rbx + 32]
	test rax, rax
	je .L131e8a
	test ecx, 16384
	je .L131e93
	mov dword ptr [r14 + 112], 257
	mov eax, 4294967295
	jmp .L132060
.L131e8a:
	or ecx, 4096
	mov dword ptr [rbx + 32], ecx
.L131e93:
	mov rdi, r15
	mov esi, 2
	.byte 0x67,0xe8,0xff,0x02,0x00,0x00
	mov ecx, 4
	sub ecx, eax
	mov dword ptr [rbx], ecx
	test eax, eax
	je .L131f09
	mov rdi, r15
	mov esi, 1
	.byte 0x67,0xe8,0xe4,0x02,0x00,0x00
	test rax, rax
	jne .L131ee1
	or byte ptr [rbx + 32], 16
	mov edx, 16
	mov ecx, 65535
	mov rdi, qword ptr [r14 + 56]
	mov rsi, qword ptr [r14 + 64]
	.byte 0x67,0xe8,0x63,0x03,0x00,0x00
	mov word ptr [rbx + 28], ax
.L131ee1:
	mov rdi, r15
	mov esi, 4
	.byte 0x67,0xe8,0xb1,0x02,0x00,0x00
	mov eax, eax
	cmp rax, 15
	jne .L131f1b
	mov dword ptr [r14 + 112], 259
	mov eax, 4294967295
	jmp .L132060
.L131f09:
	mov dword ptr [r14 + 112], 258
	mov eax, 4294967295
	jmp .L132060
.L131f1b:
	mov ecx, dword ptr [rbx]
	mov rdi, r15
	mov esi, 2
	lea edx, [rcx - 1]
	shr ecx
	add ecx, 3
	test dword ptr [rbx + 32], 4096
	cmove ecx, edx
	lea rdx, [rip + mp3_data_34862c0]
	imul rcx, rcx, 120
	add rdx, rcx
	mov rax, qword ptr [rdx + 8*rax]
	mov qword ptr [rbx + 16], rax
	.byte 0x67,0xe8,0x4d,0x02,0x00,0x00
	mov eax, eax
	cmp rax, 3
	jne .L131f6d
	mov dword ptr [r14 + 112], 260
	mov eax, 4294967295
	jmp .L132060
.L131f6d:
	lea rcx, [rip + mp3_data_3486518]
	mov eax, dword ptr [rcx + 4*rax]
	mov dword ptr [rbx + 24], eax
	mov ecx, dword ptr [rbx + 32]
	test ecx, 4096
	je .L131f9a
	mov edx, eax
	shr edx
	mov dword ptr [rbx + 24], edx
	test ecx, 16384
	je .L131f9a
	shr eax, 2
	mov dword ptr [rbx + 24], eax
.L131f9a:
	mov rdi, r15
	mov esi, 1
	.byte 0x67,0xe8,0xf8,0x01,0x00,0x00
	test rax, rax
	je .L131fb1
	or byte ptr [rbx + 32], -128
.L131fb1:
	mov rdi, r15
	mov esi, 1
	.byte 0x67,0xe8,0xe1,0x01,0x00,0x00
	test rax, rax
	je .L131fc8
	or byte ptr [rbx + 37], 1
.L131fc8:
	lea r12, [rip + mad_bit_read]
	mov rdi, r15
	mov esi, 2
	call r12
	mov ecx, 3
	mov rdi, r15
	mov esi, 2
	sub ecx, eax
	mov dword ptr [rbx + 4], ecx
	call r12
	mov rdi, r15
	mov esi, 1
	mov dword ptr [rbx + 8], eax
	call r12
	test rax, rax
	je .L132006
	or byte ptr [rbx + 32], 32
.L132006:
	mov rdi, r15
	mov esi, 1
	.byte 0x67,0xe8,0x8c,0x01,0x00,0x00
	test rax, rax
	je .L13201d
	or byte ptr [rbx + 32], 64
.L13201d:
	mov rdi, r15
	mov esi, 2
	.byte 0x67,0xe8,0x75,0x01,0x00,0x00
	mov dword ptr [rbx + 12], eax
	xor eax, eax
	test byte ptr [rbx + 32], 16
	je .L132060
	lea rsi, [rbp - 48]
	mov rdi, r15
	.byte 0x67,0xe8,0xed,0x00,0x00,0x00
	cmp eax, 15
	jbe .L131e23
	mov rdi, r15
	mov esi, 16
	.byte 0x67,0xe8,0x46,0x01,0x00,0x00
	mov word ptr [rbx + 30], ax
	xor eax, eax
.L132060:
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
	.size decode_header, . - decode_header
.endif

// Decodes one frame with the decoder of its layer.
.ifndef FROM_C_mad_frame_decode
	.section .text.mad_frame_decode,"ax",@progbits
	.globl mad_frame_decode
	.type mad_frame_decode,@function
mad_frame_decode:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 16
	mov eax, dword ptr [rsi + 108]
	mov rbx, rsi
	mov r14, rdi
	mov dword ptr [rdi + 56], eax
	mov eax, dword ptr [rdi + 32]
	test al, 8
	jne .L1320a2
	mov rdi, r14
	mov rsi, rbx
	call mad_header_decode
	cmp eax, -1
	je .L13210a
	mov eax, dword ptr [r14 + 32]
.L1320a2:
	and eax, -9
	lea rcx, [rip + funcs_1320BB]
	mov rdi, rbx
	mov rsi, r14
	mov dword ptr [r14 + 32], eax
	mov eax, dword ptr [r14]
	dec eax
	call qword ptr [rcx + 8*rax]
	cmp eax, -1
	je .L1320fc
	xor eax, eax
	cmp dword ptr [r14], 3
	je .L132116
	mov rsi, qword ptr [rbx + 48]
	lea r14, [rbp - 32]
	mov rdi, r14
	.byte 0x67,0xe8,0x44,0x00,0x00,0x00
	vmovups xmm0, xmmword ptr [rbx + 56]
	lea rdi, [rbx + 56]
	mov rsi, r14
	vmovups xmmword ptr [rbx + 72], xmm0
	.byte 0x67,0xe8,0x3d,0x00,0x00,0x00
	mov ecx, eax
	xor eax, eax
	mov dword ptr [rbx + 88], ecx
	jmp .L132116
.L1320fc:
	cmp byte ptr [rbx + 113], 0
	jne .L13210a
	mov rax, qword ptr [rbx + 40]
	mov qword ptr [rbx + 48], rax
.L13210a:
	mov dword ptr [rbx + 88], 0
	mov eax, 4294967295
.L132116:
	add rsp, 16
	pop rbx
	pop r14
	pop rbp
	ret
	int3
	.size mad_frame_decode, . - mad_frame_decode
.endif

// Starts a bit pointer at a byte.
.ifndef FROM_C_mad_bit_init
	.section .text.mad_bit_init,"ax",@progbits
	.globl mad_bit_init
	.type mad_bit_init,@function
mad_bit_init:
	mov qword ptr [rdi], rsi
	mov dword ptr [rdi + 8], 524288
	ret
	int3
	int3
	int3
	int3
	int3
	.size mad_bit_init, . - mad_bit_init
.endif

// Returns the bits between two bit pointers.
.ifndef FROM_C_mad_bit_length
	.section .text.mad_bit_length,"ax",@progbits
	.globl mad_bit_length
	.type mad_bit_length,@function
mad_bit_length:
	mov ecx, dword ptr [rdi]
	movzx eax, word ptr [rdi + 10]
	movzx edx, word ptr [rsi + 10]
	not ecx
	add ecx, dword ptr [rsi]
	sub eax, edx
	lea eax, [rax + 8*rcx + 8]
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
	.size mad_bit_length, . - mad_bit_length
.endif

// Returns the next unprocessed byte.
.ifndef FROM_C_mad_bit_nextbyte
	.section .text.mad_bit_nextbyte,"ax",@progbits
	.globl mad_bit_nextbyte
	.type mad_bit_nextbyte,@function
mad_bit_nextbyte:
	xor eax, eax
	cmp word ptr [rdi + 10], 8
	setne al
	add rax, qword ptr [rdi]
	ret
	int3
	int3
	.size mad_bit_nextbyte, . - mad_bit_nextbyte
.endif

// Advances a bit pointer.
.ifndef FROM_C_mad_bit_skip
	.section .text.mad_bit_skip,"ax",@progbits
	.globl mad_bit_skip
	.type mad_bit_skip,@function
mad_bit_skip:
	mov eax, esi
	and esi, 7
	shr eax, 3
	add rax, qword ptr [rdi]
	mov qword ptr [rdi], rax
	movzx ecx, word ptr [rdi + 10]
	sub ecx, esi
	mov word ptr [rdi + 10], cx
	cmp cx, 9
	jae .L132185
	cmp cx, 7
	jbe .L132198
.L132184:
	ret
.L132185:
	inc rax
	add ecx, 8
	mov qword ptr [rdi], rax
	mov word ptr [rdi + 10], cx
	cmp cx, 7
	ja .L132184
.L132198:
	movzx eax, byte ptr [rax]
	mov word ptr [rdi + 8], ax
	ret
	.size mad_bit_skip, . - mad_bit_skip
.endif

// Reads bits.
.ifndef FROM_C_mad_bit_read
	.section .text.mad_bit_read,"ax",@progbits
	.globl mad_bit_read
	.type mad_bit_read,@function
mad_bit_read:
	test esi, esi
	je .L1321d0
	movzx ecx, word ptr [rdi + 10]
	cmp ecx, 8
	jne .L1321b7
	mov rax, qword ptr [rdi]
	movzx eax, byte ptr [rax]
	mov word ptr [rdi + 8], ax
.L1321b7:
	movzx eax, word ptr [rdi + 8]
	mov edx, ecx
	bzhi eax, eax, ecx
	sub edx, esi
	jbe .L1321d3
	shrx eax, eax, edx
	mov word ptr [rdi + 10], dx
	ret
.L1321d0:
	xor eax, eax
	ret
.L1321d3:
	sub esi, ecx
	mov rcx, qword ptr [rdi]
	mov eax, eax
	inc rcx
	mov qword ptr [rdi], rcx
	mov word ptr [rdi + 10], 8
	cmp esi, 8
	jb .L132235
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L1321f0:
	lea rdx, [rcx + 1]
	shl rax, 8
	add esi, -8
	mov qword ptr [rdi], rdx
	movzx ecx, byte ptr [rcx]
	or rax, rcx
	mov rcx, rdx
	cmp esi, 7
	ja .L1321f0
	test esi, esi
	je .L13223c
.L132210:
	movzx ecx, byte ptr [rdx]
	shlx rdx, rax, rsi
	mov al, 8
	sub al, sil
	shrx eax, ecx, eax
	mov word ptr [rdi + 8], cx
	or rax, rdx
	mov edx, 8
	sub edx, esi
	mov word ptr [rdi + 10], dx
	ret
.L132235:
	mov rdx, rcx
	test esi, esi
	jne .L132210
.L13223c:
	ret
	int3
	int3
	int3
	.size mad_bit_read, . - mad_bit_read
.endif

// Updates a CRC-16 over bits.
.ifndef FROM_C_mad_bit_crc
	.section .text.mad_bit_crc,"ax",@progbits
	.globl mad_bit_crc
	.type mad_bit_crc,@function
mad_bit_crc:
	push rbx
	mov eax, ecx
	mov ecx, esi
	shr ecx, 16
	cmp edx, 32
	jb .L13238d
	lea r8, [rip + mp3_data_3486530]
	jmp .L1322f7
	nop dword ptr [rax]
.L132260:
	movzx esi, byte ptr [rdi]
	shlx rcx, r9, r10
	mov r9b, 8
	sub r9b, r10b
	shrx r9d, esi, r9d
	or r9, rcx
	mov ecx, 8
	sub ecx, r10d
.L13227e:
	mov r11d, r9d
	mov r10d, eax
	shr eax, 8
	mov ebx, r9d
	add edx, -32
	shr r11d, 24
	shl r10d, 8
	xor r11d, eax
	movzx eax, r11b
	mov r11d, r9d
	movzx eax, word ptr [r8 + 2*rax]
	shr r11d, 16
	xor eax, r10d
	mov r10d, eax
	shr eax, 8
	xor r11d, eax
	shl r10d, 8
	movzx eax, r11b
	movzx eax, word ptr [r8 + 2*rax]
	xor eax, r10d
	xor ebx, eax
	shl eax, 8
	movzx ebx, bh
	movzx r10d, word ptr [r8 + 2*rbx]
	xor r10d, eax
	mov r11d, r10d
	shr r10d, 8
	xor r10d, r9d
	shl r11d, 8
	movzx eax, r10b
	movzx eax, word ptr [r8 + 2*rax]
	xor eax, r11d
	cmp edx, 31
	jbe .L13238d
.L1322f7:
	cmp cx, 8
	jne .L132310
	movzx r9d, byte ptr [rdi]
	inc rdi
	mov r10d, 24
	mov esi, r9d
	jmp .L132360
	nop
.L132310:
	movzx r9d, si
	movzx r11d, cx
	bzhi r9d, r9d, ecx
	cmp cx, 33
	jb .L132340
	lea ecx, [r11 - 32]
	shrx r9d, r9d, r11d
	jmp .L13227e
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L132340:
	mov r10d, 32
	mov r9d, r9d
	inc rdi
	sub r10d, r11d
	cmp cx, 24
	ja .L13237b
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L132360:
	mov rcx, r9
	movzx r9d, byte ptr [rdi]
	inc rdi
	add r10d, -8
	shl rcx, 8
	or r9, rcx
	cmp r10d, 7
	ja .L132360
.L13237b:
	test r10d, r10d
	jne .L132260
	mov cx, 8
	jmp .L13227e
.L13238d:
	mov r8d, edx
	shr r8d, 3
	cmp r8d, 1
	je .L1324cf
	cmp r8d, 2
	je .L132442
	cmp r8d, 3
	jne .L1325a8
	mov r8d, eax
	shr eax, 8
	shl r8d, 8
	cmp cx, 8
	jne .L1323d1
	movzx esi, byte ptr [rdi]
	inc rdi
	mov cx, 8
	mov r9, rsi
	jmp .L132429
.L1323d1:
	movzx r9d, si
	movzx r10d, cx
	bzhi r9d, r9d, ecx
	cmp cx, 9
	jb .L1323f2
	add r10d, -8
	shrx r9d, r9d, r10d
	mov ecx, r10d
	jmp .L132429
.L1323f2:
	mov r11d, r9d
	test cx, cx
	je .L132415
	inc rdi
	mov r9d, 8
	movzx esi, byte ptr [rdi]
	sub r9d, r10d
	shlx r11, r11, r9
	shrx r9d, esi, r10d
	jmp .L132426
.L132415:
	movzx r9d, byte ptr [rdi + 1]
	shl r11d, 8
	add rdi, 2
	mov cx, 8
.L132426:
	or r9, r11
.L132429:
	xor r9d, eax
	lea r10, [rip + mp3_data_3486530]
	movzx eax, r9b
	movzx eax, word ptr [r10 + 2*rax]
	xor r8d, eax
	mov eax, r8d
.L132442:
	mov r8d, eax
	shl eax, 8
	shr r8d, 8
	cmp cx, 8
	jne .L132461
	movzx esi, byte ptr [rdi]
	inc rdi
	mov cx, 8
	mov r9, rsi
	jmp .L1324b9
.L132461:
	movzx r9d, si
	movzx r10d, cx
	bzhi r9d, r9d, ecx
	cmp cx, 9
	jb .L132482
	add r10d, -8
	shrx r9d, r9d, r10d
	mov ecx, r10d
	jmp .L1324b9
.L132482:
	mov r11d, r9d
	test cx, cx
	je .L1324a5
	inc rdi
	mov r9d, 8
	movzx esi, byte ptr [rdi]
	sub r9d, r10d
	shlx r11, r11, r9
	shrx r9d, esi, r10d
	jmp .L1324b6
.L1324a5:
	movzx r9d, byte ptr [rdi + 1]
	shl r11d, 8
	add rdi, 2
	mov cx, 8
.L1324b6:
	or r9, r11
.L1324b9:
	xor r9d, r8d
	lea r10, [rip + mp3_data_3486530]
	movzx r8d, r9b
	movzx r8d, word ptr [r10 + 2*r8]
	xor eax, r8d
.L1324cf:
	mov r8d, eax
	shl eax, 8
	shr r8d, 8
	cmp cx, 8
	jne .L1324ee
	movzx esi, byte ptr [rdi]
	inc rdi
	mov cx, 8
	mov r9, rsi
	jmp .L132546
.L1324ee:
	movzx r9d, si
	movzx r10d, cx
	bzhi r9d, r9d, ecx
	cmp cx, 9
	jb .L13250f
	add r10d, -8
	shrx r9d, r9d, r10d
	mov ecx, r10d
	jmp .L132546
.L13250f:
	mov r11d, r9d
	test cx, cx
	je .L132532
	inc rdi
	mov r9d, 8
	movzx esi, byte ptr [rdi]
	sub r9d, r10d
	shlx r11, r11, r9
	shrx r9d, esi, r10d
	jmp .L132543
.L132532:
	movzx r9d, byte ptr [rdi + 1]
	shl r11d, 8
	add rdi, 2
	mov cx, 8
.L132543:
	or r9, r11
.L132546:
	xor r9d, r8d
	lea r10, [rip + mp3_data_3486530]
	and edx, 7
	movzx r8d, r9b
	movzx r8d, word ptr [r10 + 2*r8]
	xor eax, r8d
	jmp .L1325a8
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L132570:
	movzx r8d, byte ptr [rdi]
	mov r9d, 8
	mov esi, r8d
.L13257d:
	dec r9d
	shrx r8d, r8d, r9d
	mov ecx, r9d
.L132588:
	mov r9d, eax
	add eax, eax
	dec edx
	shr r9d, 15
	mov r10d, eax
	xor r8d, r9d
	xor r10d, 32773
	test r8b, 1
	cmovne eax, r10d
.L1325a8:
	test edx, edx
	je .L1325f7
	cmp cx, 8
	je .L132570
	movzx r8d, si
	movzx r9d, cx
	bzhi r8d, r8d, ecx
	cmp cx, 2
	jae .L13257d
	inc rdi
	mov r8d, r8d
	xor r9d, 1
	je .L1325f1
	movzx esi, byte ptr [rdi]
	shlx rcx, r8, r9
	mov r8b, 8
	sub r8b, r9b
	shrx r8d, esi, r8d
	or r8, rcx
	mov ecx, 8
	sub ecx, r9d
	jmp .L132588
.L1325f1:
	mov cx, 8
	jmp .L132588
.L1325f7:
	pop rbx
	ret
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size mad_bit_crc, . - mad_bit_crc
.endif

// Decodes a Layer I frame.
.ifndef FROM_C_mad_layer_I
	.section .text.mad_layer_I,"ax",@progbits
	.globl mad_layer_I
	.type mad_layer_I,@function
mad_layer_I:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 264
	mov r15, rsi
	mov rsi, qword ptr [rdi + 8]
	lea rbx, [rip + mad_bit_init]
	mov r14, rdi
	lea rdi, [rbp - 176]
	call rbx
	mov rsi, qword ptr [r14 + 48]
	lea rdi, [rbp - 144]
	call rbx
	mov eax, dword ptr [r15 + 4]
	mov ecx, dword ptr [r15 + 32]
	mov edx, 1
	mov r12d, 32
	cmp eax, 1
	sbb edx, -1
	mov dword ptr [rbp - 64], edx
	cmp eax, 2
	jne .L132672
	or ecx, 256
	mov dword ptr [r15 + 32], ecx
	mov edx, dword ptr [r15 + 8]
	lea r12d, [4*rdx + 4]
.L132672:
	test cl, 16
	jne .L1327d3
.L13267b:
	mov r13d, r12d
	mov qword ptr [rbp - 104], r15
	mov dword ptr [rbp - 76], r12d
	mov qword ptr [rbp - 48], r14
	mov qword ptr [rbp - 72], r13
	test r12d, r12d
	je .L13273a
	lea r15, [r14 + 56]
	mov r14d, dword ptr [rbp - 64]
	lea r13, [rip + mad_bit_length]
	lea rbx, [rbp - 240]
	xor eax, eax
	lea r12, [rbp - 144]
	mov qword ptr [rbp - 88], r14
.L1326ba:
	mov qword ptr [rbp - 96], rax
	mov qword ptr [rbp - 56], rbx
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1326d0:
	mov rdi, r15
	mov rsi, r12
	call r13
	cmp eax, 3
	jbe .L132ab4
	mov rdi, r15
	mov esi, 4
	.byte 0x67,0xe8,0xb0,0xfa,0xff,0xff
	cmp eax, 15
	je .L132809
	mov ecx, eax
	inc cl
	test eax, eax
	movzx ecx, cl
	cmove ecx, eax
	mov byte ptr [rbx], cl
	add rbx, 32
	dec r14
	jne .L1326d0
	mov rax, qword ptr [rbp - 96]
	mov rbx, qword ptr [rbp - 56]
	mov r14, qword ptr [rbp - 88]
	inc rax
	inc rbx
	cmp rax, qword ptr [rbp - 72]
	jne .L1326ba
	cmp dword ptr [rbp - 76], 31
	mov r14, qword ptr [rbp - 48]
	mov r13, qword ptr [rbp - 72]
	ja .L132add
.L13273a:
	lea r15, [r14 + 56]
	lea rbx, [rip + mad_bit_length]
	lea r14, [rip + mad_bit_read]
	lea r12, [rbp - 144]
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L132760:
	mov rdi, r15
	mov rsi, r12
	call rbx
	cmp eax, 3
	jbe .L132ab4
	mov rdi, r15
	mov esi, 4
	call r14
	cmp eax, 15
	je .L132809
	mov ecx, eax
	inc cl
	test eax, eax
	movzx ecx, cl
	cmove ecx, eax
	mov byte ptr [rbp + r13 - 208], cl
	mov byte ptr [rbp + r13 - 240], cl
	inc r13
	cmp r13d, 32
	jne .L132760
	mov r14, qword ptr [rbp - 48]
	mov al, 1
	mov dword ptr [rbp - 96], eax
.L1327b3:
	mov edx, dword ptr [rbp - 64]
	lea r15, [r14 + 56]
	lea r14, [rbp - 240]
	lea rbx, [rbp - 304]
	xor eax, eax
	mov qword ptr [rbp - 56], rdx
	jmp .L132860
.L1327d3:
	test eax, eax
	lea rdi, [r14 + 56]
	lea rsi, [rbp - 176]
	setne bl
	.byte 0x67,0xe8,0x47,0xf9,0xff,0xff
	shlx ecx, r12d, ebx
	sub ecx, r12d
	lea edx, [4*rcx + 128]
	cmp eax, edx
	jae .L132819
.L1327fc:
	mov dword ptr [r14 + 112], 513
	jmp .L132ac6
.L132809:
	mov rax, qword ptr [rbp - 48]
	mov dword ptr [rax + 112], 529
	jmp .L132ac6
.L132819:
	movzx ecx, word ptr [r15 + 28]
	mov rdi, qword ptr [r14 + 56]
	mov rsi, qword ptr [r14 + 64]
	.byte 0x67,0xe8,0x14,0xfa,0xff,0xff
	mov word ptr [r15 + 28], ax
	cmp ax, word ptr [r15 + 30]
	je .L13267b
	test byte ptr [r15 + 56], 1
	jne .L13267b
	jmp .L1327fc
.L132849:
	mov rax, qword ptr [rbp - 64]
	mov rdx, qword ptr [rbp - 56]
	inc r14
	inc rbx
	inc rax
	cmp rax, 32
	je .L1328ad
.L132860:
	mov r13, rdx
	xor r12d, r12d
	mov qword ptr [rbp - 64], rax
	jmp .L132879
	.byte 0x0f,0x1f,0x40,0x00
.L132870:
	add r12, 32
	dec r13
	je .L132849
.L132879:
	cmp byte ptr [r14 + r12], 0
	je .L132870
	mov rdi, r15
	lea rsi, [rbp - 144]
	.byte 0x67,0xe8,0xa0,0xf8,0xff,0xff
	cmp eax, 5
	jbe .L132ab4
	mov rdi, r15
	mov esi, 6
	.byte 0x67,0xe8,0xf9,0xf8,0xff,0xff
	mov byte ptr [rbx + r12], al
	jmp .L132870
.L1328ad:
	mov r13, qword ptr [rbp - 72]
	mov rcx, qword ptr [rbp - 104]
	lea rax, [rbp + r13 - 304]
	mov qword ptr [rbp - 152], rax
	lea rax, [rcx + 4*r13 + 60]
	add rcx, 60
	mov qword ptr [rbp - 120], rax
	xor eax, eax
	mov qword ptr [rbp - 112], rax
.L1328d7:
	cmp dword ptr [rbp - 76], 0
	mov qword ptr [rbp - 104], rcx
	je .L1329bb
	lea rax, [rbp - 304]
	mov r14, rcx
	mov qword ptr [rbp - 88], rax
	lea rax, [rbp - 240]
	mov qword ptr [rbp - 64], rax
	xor eax, eax
	mov qword ptr [rbp - 128], rax
.L132904:
	mov rbx, rdx
	mov qword ptr [rbp - 160], r14
	xor r13d, r13d
	jmp .L132938
.L132913:
	mov r12, qword ptr [rbp - 48]
	xor eax, eax
	mov dword ptr [r14], eax
	cmp dword ptr [r12 + 112], 0
	jne .L132ac6
.L132928:
	add r13, 32
	add r14, 4608
	dec rbx
	je .L132989
.L132938:
	mov rax, qword ptr [rbp - 64]
	movzx esi, byte ptr [rax + r13]
	test esi, esi
	je .L132913
	mov r12, qword ptr [rbp - 48]
	mov rdi, r15
	mov rdx, r12
	call I_sample
	movsxd rcx, eax
	mov rax, qword ptr [rbp - 88]
	lea rdx, [rip + mp3_data_b009d0]
	movzx eax, byte ptr [rax + r13]
	movsxd rax, dword ptr [rdx + 4*rax]
	imul rax, rcx
	add rax, 134217728
	shr rax, 28
	mov dword ptr [r14], eax
	cmp dword ptr [r12 + 112], 0
	je .L132928
	jmp .L132ac6
.L132989:
	mov rcx, qword ptr [rbp - 128]
	mov r14, qword ptr [rbp - 160]
	inc qword ptr [rbp - 64]
	inc qword ptr [rbp - 88]
	mov r13, qword ptr [rbp - 72]
	mov rdx, qword ptr [rbp - 56]
	inc rcx
	add r14, 4
	mov rax, rcx
	mov qword ptr [rbp - 128], rcx
	cmp rcx, r13
	jne .L132904
.L1329bb:
	cmp byte ptr [rbp - 96], 0
	mov r14, qword ptr [rbp - 120]
	mov rbx, qword ptr [rbp - 152]
	jne .L132a10
.L1329cc:
	mov rsi, qword ptr [rbp - 112]
	mov rcx, qword ptr [rbp - 104]
	sub qword ptr [rbp - 120], -128
	mov r13, qword ptr [rbp - 72]
	xor eax, eax
	inc rsi
	sub rcx, -128
	mov rdx, rsi
	mov rdx, qword ptr [rbp - 56]
	mov qword ptr [rbp - 112], rsi
	cmp rsi, 12
	jne .L1328d7
	jmp .L132acb
.L132a00:
	inc r13
	inc rbx
	add r14, 4
	cmp r13d, 32
	je .L1329cc
.L132a10:
	movzx r12d, byte ptr [rbp + r13 - 240]
	mov rax, qword ptr [rbp - 56]
	mov rcx, r14
	test r12d, r12d
	je .L132a9d
	mov rdi, r15
	lea rsi, [rbp - 144]
	.byte 0x67,0xe8,0xfb,0xf6,0xff,0xff
	cmp eax, r12d
	jb .L132ab4
	mov esi, r12d
	mov r12, qword ptr [rbp - 48]
	mov rdi, r15
	mov rdx, r12
	call I_sample
	cmp dword ptr [r12 + 112], 0
	jne .L132ac6
	mov rcx, qword ptr [rbp - 56]
	cdqe
	mov rdx, r14
	mov rsi, rbx
	lea r8, [rip + mp3_data_b009d0]
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L132a70:
	movzx edi, byte ptr [rsi]
	add rsi, 32
	movsxd rdi, dword ptr [r8 + 4*rdi]
	imul rdi, rax
	add rdi, 134217728
	shr rdi, 28
	mov dword ptr [rdx], edi
	add rdx, 4608
	dec rcx
	jne .L132a70
	jmp .L132a00
.L132a9d:
	mov dword ptr [rcx], 0
	add rcx, 4608
	dec rax
	jne .L132a9d
	jmp .L132a00
.L132ab4:
	mov rax, qword ptr [rbp - 48]
	mov dword ptr [rax + 112], 257
	mov dword ptr [rax + 24], 0
.L132ac6:
	mov eax, 4294967295
.L132acb:
	add rsp, 264
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L132add:
	mov dword ptr [rbp - 96], 0
	jmp .L1327b3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size mad_layer_I, . - mad_layer_I
.endif

// Reads and requantizes one Layer I sample.
.ifndef FROM_C_I_sample
	.section .text.I_sample,"ax",@progbits
	.globl I_sample
	.type I_sample,@function
I_sample:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 16
	mov ebx, esi
	mov rsi, qword ptr [rdx + 48]
	lea r12, [rbp - 48]
	mov r15, rdi
	mov r14, rdx
	mov rdi, r12
	.byte 0x67,0xe8,0x08,0xf6,0xff,0xff
	mov rdi, r15
	mov rsi, r12
	.byte 0x67,0xe8,0x0c,0xf6,0xff,0xff
	cmp eax, ebx
	jae .L132b3c
	mov dword ptr [r14 + 112], 257
	mov dword ptr [r14 + 24], 0
	xor eax, eax
	jmp .L132b91
.L132b3c:
	mov rdi, r15
	mov esi, ebx
	.byte 0x67,0xe8,0x59,0xf6,0xff,0xff
	lea ecx, [rbx - 1]
	mov edx, 1
	mov esi, 268435456
	btc eax, ecx
	shlx edx, edx, ecx
	shrx ecx, esi, ecx
	and edx, eax
	neg edx
	or edx, eax
	mov al, 29
	sub al, bl
	add ebx, -2
	shlx eax, edx, eax
	add ecx, eax
	lea rax, [rip + mp3_data_3486810]
	movsxd rax, dword ptr [rax + 4*rbx]
	movsxd rcx, ecx
	imul rax, rcx
	add rax, 134217728
	shr rax, 28
.L132b91:
	add rsp, 16
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	int3
	int3
	.size I_sample, . - I_sample
.endif

// Decodes a Layer II frame.
.ifndef FROM_C_mad_layer_II
	.section .text.mad_layer_II,"ax",@progbits
	.globl mad_layer_II
	.type mad_layer_II,@function
mad_layer_II:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 536
	mov r14, rsi
	mov rsi, qword ptr [rdi + 48]
	mov rbx, rdi
	lea rdi, [rbp - 184]
	.byte 0x67,0xe8,0x55,0xf5,0xff,0xff
	mov ecx, dword ptr [r14 + 4]
	mov eax, dword ptr [r14 + 32]
	mov edx, 2
	cmp ecx, 1
	sbb edx, 0
	mov dword ptr [rbp - 96], edx
	mov edx, 4
	test eax, 4096
	jne .L132c4c
	test eax, 1024
	jne .L132c3f
	mov rdx, qword ptr [r14 + 16]
	test ecx, ecx
	je .L132c01
	shr rdx
	jmp .L132c16
.L132c01:
	cmp rdx, 192001
	jb .L132c16
	mov dword ptr [rbx + 112], 546
	jmp .L132e5a
.L132c16:
	cmp rdx, 48000
	ja .L132c32
	xor edx, edx
	cmp dword ptr [r14 + 24], 32000
	sete dl
	or rdx, 2
	jmp .L132c4c
.L132c32:
	cmp rdx, 80001
	jae .L132c3f
	xor edx, edx
	jmp .L132c4c
.L132c3f:
	xor edx, edx
	cmp dword ptr [r14 + 24], 48000
	setne dl
.L132c4c:
	lea rdx, [rdx + 8*rdx]
	lea rsi, [rip + mp3_data_3486850]
	mov edi, dword ptr [rsi + 4*rdx]
	mov qword ptr [rbp - 56], rdi
	mov edi, 32
	cmp ecx, 2
	jne .L132c7c
	or eax, 256
	mov dword ptr [r14 + 32], eax
	mov eax, dword ptr [r14 + 8]
	lea edi, [4*rax + 4]
.L132c7c:
	vmovups xmm0, xmmword ptr [rbx + 56]
	lea rax, [rsi + 4*rdx + 4]
	lea rcx, [rbx + 56]
	mov qword ptr [rbp - 144], r14
	mov dword ptr [rbp - 84], edi
	mov qword ptr [rbp - 72], rbx
	mov qword ptr [rbp - 152], rax
	mov rax, qword ptr [rbp - 56]
	mov qword ptr [rbp - 80], rcx
	cmp edi, eax
	cmovb eax, edi
	mov dword ptr [rbp - 100], eax
	vmovaps xmmword ptr [rbp - 208], xmm0
	test eax, eax
	je .L132d49
	mov r14d, dword ptr [rbp - 96]
	lea rbx, [rip + mad_bit_length]
	mov r12, qword ptr [rbp - 80]
	xor eax, eax
	lea r15, [rbp - 320]
	lea rdx, [rip + mp3_data_aeb520]
	mov qword ptr [rbp - 112], r14
.L132ce2:
	mov rcx, qword ptr [rbp - 152]
	mov dword ptr [rbp - 48], eax
	mov eax, eax
	mov qword ptr [rbp - 64], r15
	movzx eax, byte ptr [rcx + rax]
	movzx r13d, word ptr [rdx + 4*rax]
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L132d00:
	mov rdi, r12
	lea rsi, [rbp - 184]
	call rbx
	cmp eax, r13d
	jb .L132e48
	mov rdi, r12
	mov esi, r13d
	.byte 0x67,0xe8,0x7f,0xf4,0xff,0xff
	mov byte ptr [r15], al
	add r15, 32
	dec r14
	jne .L132d00
	mov eax, dword ptr [rbp - 48]
	mov r15, qword ptr [rbp - 64]
	mov r14, qword ptr [rbp - 112]
	lea rdx, [rip + mp3_data_aeb520]
	inc eax
	inc r15
	cmp eax, dword ptr [rbp - 100]
	jne .L132ce2
.L132d49:
	mov r14, qword ptr [rbp - 80]
	mov eax, dword ptr [rbp - 84]
	cmp eax, dword ptr [rbp - 56]
	jae .L132dbb
	mov ebx, dword ptr [rbp - 84]
	lea r15, [rip + mad_bit_length]
	lea r12, [rbp - 184]
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L132d70:
	mov rax, qword ptr [rbp - 152]
	lea rcx, [rip + mp3_data_aeb520]
	mov rdi, r14
	mov rsi, r12
	movzx eax, byte ptr [rax + rbx]
	movzx r13d, word ptr [rcx + 4*rax]
	call r15
	cmp eax, r13d
	jb .L132e48
	mov rdi, r14
	mov esi, r13d
	.byte 0x67,0xe8,0xfb,0xf3,0xff,0xff
	mov byte ptr [rbp + rbx - 288], al
	mov byte ptr [rbp + rbx - 320], al
	inc rbx
	cmp dword ptr [rbp - 56], ebx
	jne .L132d70
.L132dbb:
	cmp qword ptr [rbp - 56], 0
	je .L132e71
	mov r12d, dword ptr [rbp - 96]
	mov r14, qword ptr [rbp - 80]
	lea r15, [rbp - 320]
	lea r13, [rbp - 384]
	xor eax, eax
	mov qword ptr [rbp - 64], r12
	jmp .L132e07
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L132df0:
	mov rax, qword ptr [rbp - 48]
	mov r12, qword ptr [rbp - 64]
	inc r15
	inc r13
	inc rax
	cmp rax, qword ptr [rbp - 56]
	je .L132e71
.L132e07:
	xor ebx, ebx
	mov qword ptr [rbp - 48], rax
	jmp .L132e2c
	nop
.L132e10:
	mov rdi, r14
	mov esi, 2
	.byte 0x67,0xe8,0x82,0xf3,0xff,0xff
	mov byte ptr [r13 + rbx], al
.L132e23:
	add rbx, 32
	dec r12
	je .L132df0
.L132e2c:
	cmp byte ptr [r15 + rbx], 0
	je .L132e23
	mov rdi, r14
	lea rsi, [rbp - 184]
	.byte 0x67,0xe8,0xed,0xf2,0xff,0xff
	cmp eax, 1
	ja .L132e10
.L132e48:
	mov rax, qword ptr [rbp - 72]
	mov dword ptr [rax + 112], 257
	mov dword ptr [rax + 24], 0
.L132e5a:
	mov eax, 4294967295
.L132e5f:
	add rsp, 536
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L132e71:
	mov rbx, qword ptr [rbp - 144]
	test byte ptr [rbx + 32], 16
	je .L132ec6
	mov rsi, qword ptr [rbp - 80]
	lea rdi, [rbp - 208]
	.byte 0x67,0xe8,0xa1,0xf2,0xff,0xff
	movzx ecx, word ptr [rbx + 28]
	mov rdi, qword ptr [rbp - 208]
	mov rsi, qword ptr [rbp - 200]
	mov edx, eax
	.byte 0x67,0xe8,0x97,0xf3,0xff,0xff
	mov word ptr [rbx + 28], ax
	cmp ax, word ptr [rbx + 30]
	je .L132ec6
	test byte ptr [rbx + 56], 1
	jne .L132ec6
	mov rax, qword ptr [rbp - 72]
	mov dword ptr [rax + 112], 513
	jmp .L132e5a
.L132ec6:
	cmp qword ptr [rbp - 56], 0
	je .L133031
	mov r12d, dword ptr [rbp - 96]
	lea rax, [rbp - 320]
	lea r15, [rbp - 576]
	mov qword ptr [rbp - 48], rax
	lea rax, [rbp - 384]
	mov qword ptr [rbp - 64], rax
	xor eax, eax
	mov qword ptr [rbp - 136], r12
.L132efb:
	xor ebx, ebx
	mov qword ptr [rbp - 160], rax
	mov qword ptr [rbp - 112], r15
	jmp .L132f28
	mov byte ptr [r15 + 1], al
	mov ecx, 2
.L132f13:
	mov byte ptr [r15 + rcx], al
.L132f17:
	add r15, 96
	add rbx, 32
	dec r12
	je .L132ff9
.L132f28:
	mov rax, qword ptr [rbp - 48]
	cmp byte ptr [rax + rbx], 0
	je .L132f17
	mov r14, qword ptr [rbp - 80]
	lea rsi, [rbp - 184]
	mov rdi, r14
	.byte 0x67,0xe8,0xea,0xf1,0xff,0xff
	cmp eax, 5
	jbe .L132e48
	mov rdi, r14
	mov esi, 6
	.byte 0x67,0xe8,0x43,0xf2,0xff,0xff
	mov rcx, qword ptr [rbp - 64]
	mov byte ptr [r15], al
	movzx r13d, byte ptr [rcx + rbx]
	cmp r13, 3
	ja .L132fdd
	lea rdx, [rip + jpt_132F7D]
	movsxd rcx, dword ptr [rdx + 4*r13]
	add rcx, rdx
	jmp rcx
	mov r14, qword ptr [rbp - 80]
	lea rsi, [rbp - 184]
	mov rdi, r14
	.byte 0x67,0xe8,0x9d,0xf1,0xff,0xff
	cmp eax, 5
	jbe .L132e48
	mov rdi, r14
	mov esi, 6
	.byte 0x67,0xe8,0xf6,0xf1,0xff,0xff
	mov byte ptr [r15 + 1], al
	mov r14, qword ptr [rbp - 80]
	lea rsi, [rbp - 184]
	mov rdi, r14
	.byte 0x67,0xe8,0x6e,0xf1,0xff,0xff
	cmp eax, 5
	jbe .L132e48
	mov rdi, r14
	mov esi, 6
	.byte 0x67,0xe8,0xc7,0xf1,0xff,0xff
	mov byte ptr [r15 + 2], al
.L132fdd:
	test r13b, 1
	je .L132f17
	dec r13d
	mov ecx, 1
	movzx eax, byte ptr [r15 + r13]
	jmp .L132f13
.L132ff9:
	mov rax, qword ptr [rbp - 160]
	mov r15, qword ptr [rbp - 112]
	inc qword ptr [rbp - 48]
	inc qword ptr [rbp - 64]
	mov r12, qword ptr [rbp - 136]
	inc rax
	add r15, 3
	cmp rax, qword ptr [rbp - 56]
	jne .L132efb
	mov rax, qword ptr [rbp - 56]
	mov rbx, qword ptr [rbp - 144]
	jmp .L133033
.L133031:
	xor eax, eax
.L133033:
	mov ecx, dword ptr [rbp - 84]
	mov rdx, qword ptr [rbp - 56]
	mov esi, dword ptr [rbp - 100]
	lea r12, [rbx + 4*rax + 316]
	cmp rcx, rax
	cmovae rcx, rax
	lea edi, [rcx + rdx]
	mov qword ptr [rbp - 224], rcx
	mov ecx, 31
	sub ecx, edx
	mov edx, esi
	sub edi, esi
	lea r15, [4*rcx + 4]
	mov ecx, dword ptr [rbp - 96]
	mov qword ptr [rbp - 256], rdx
	mov dword ptr [rbp - 164], edi
	mov qword ptr [rbp - 232], r15
	mov qword ptr [rbp - 64], rcx
	lea rcx, [rbx + 60]
	mov qword ptr [rbp - 136], rcx
	lea rcx, [rdx + 2*rdx]
	lea rcx, [rbp + rcx - 576]
	mov qword ptr [rbp - 216], rcx
	lea rcx, [rbx + 4*rdx + 316]
	mov qword ptr [rbp - 192], rcx
	xor ecx, ecx
.L1330b3:
	mov qword ptr [rbp - 240], rcx
	shr rcx, 2
	mov qword ptr [rbp - 248], r12
	mov qword ptr [rbp - 48], rcx
	test esi, esi
	je .L133249
	mov rax, qword ptr [rbp - 48]
	mov r13, qword ptr [rbp - 136]
	lea r15, [rbp - 320]
	lea r12, [rbp + rax - 576]
	xor eax, eax
	mov qword ptr [rbp - 96], rax
	jmp .L13312b
.L1330f3:
	mov rcx, qword ptr [rbp - 96]
	mov r13, qword ptr [rbp - 160]
	mov r15, qword ptr [rbp - 144]
	mov r12, qword ptr [rbp - 112]
	inc rcx
	add r13, 4
	inc r15
	add r12, 3
	mov rax, rcx
	mov qword ptr [rbp - 96], rcx
	cmp rcx, qword ptr [rbp - 256]
	je .L133249
.L13312b:
	mov rbx, qword ptr [rbp - 64]
	mov qword ptr [rbp - 112], r12
	mov qword ptr [rbp - 144], r15
	mov qword ptr [rbp - 160], r13
	jmp .L133184
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L133150:
	mov dword ptr [r13], 0
	mov dword ptr [r13 + 128], 0
	xor eax, eax
.L133165:
	mov dword ptr [r13 + 256], eax
	add r13, 4608
	add r15, 32
	add r12, 96
	dec rbx
	je .L1330f3
.L133184:
	movzx eax, byte ptr [r15]
	test rax, rax
	je .L133150
	mov rcx, qword ptr [rbp - 152]
	mov rdx, qword ptr [rbp - 96]
	mov r14, qword ptr [rbp - 72]
	mov rdi, qword ptr [rbp - 80]
	movzx ecx, byte ptr [rcx + rdx]
	lea rdx, [rip + mp3_data_aeb520]
	movzx ecx, word ptr [rdx + 4*rcx + 2]
	mov edx, 4294967295
	add eax, edx
	lea rdx, [rip + mp3_data_3486910]
	lea rcx, [rcx + 4*rcx]
	lea rcx, [rcx + 2*rcx]
	add rcx, rdx
	lea rdx, [rbp - 124]
	movzx eax, byte ptr [rax + rcx]
	lea rcx, [rip + mp3_data_3486740]
	lea rax, [rax + 2*rax]
	lea rsi, [rcx + 4*rax]
	mov rcx, r14
	call II_samples
	cmp dword ptr [r14 + 112], 0
	jne .L132e5a
	movzx eax, byte ptr [r12]
	lea rcx, [rip + mp3_data_b009d0]
	movsxd rcx, dword ptr [rcx + 4*rax]
	movsxd rax, dword ptr [rbp - 124]
	imul rax, rcx
	add rax, 134217728
	shr rax, 28
	mov dword ptr [r13], eax
	movsxd rax, dword ptr [rbp - 120]
	imul rax, rcx
	add rax, 134217728
	shr rax, 28
	mov dword ptr [r13 + 128], eax
	movsxd rax, dword ptr [rbp - 116]
	imul rax, rcx
	add rax, 134217728
	shr rax, 28
	jmp .L133165
.L133249:
	mov r14d, dword ptr [rbp - 164]
	mov r15, qword ptr [rbp - 64]
	mov eax, dword ptr [rbp - 84]
	cmp eax, dword ptr [rbp - 56]
	jae .L1333b8
	mov rax, qword ptr [rbp - 48]
	add rax, qword ptr [rbp - 216]
	mov r12, qword ptr [rbp - 192]
	mov r13, qword ptr [rbp - 224]
	mov qword ptr [rbp - 48], rax
	jmp .L133295
	nop
.L133280:
	add qword ptr [rbp - 48], 3
	inc r13
	add r12, 4
	cmp r14d, r13d
	je .L1333b8
.L133295:
	movzx eax, byte ptr [rbp + r13 - 320]
	mov rcx, r15
	mov rdx, r12
	test rax, rax
	je .L133390
	mov rcx, qword ptr [rbp - 152]
	lea rdx, [rip + mp3_data_aeb520]
	mov rbx, qword ptr [rbp - 72]
	mov rdi, qword ptr [rbp - 80]
	movzx ecx, byte ptr [rcx + r13]
	movzx ecx, word ptr [rdx + 4*rcx + 2]
	mov edx, 4294967295
	add eax, edx
	lea rdx, [rip + mp3_data_3486910]
	lea rcx, [rcx + 4*rcx]
	lea rcx, [rcx + 2*rcx]
	add rcx, rdx
	lea rdx, [rbp - 124]
	movzx eax, byte ptr [rax + rcx]
	lea rcx, [rip + mp3_data_3486740]
	lea rax, [rax + 2*rax]
	lea rsi, [rcx + 4*rax]
	mov rcx, rbx
	call II_samples
	cmp dword ptr [rbx + 112], 0
	jne .L132e5a
	movsxd rax, dword ptr [rbp - 124]
	movsxd rcx, dword ptr [rbp - 120]
	movsxd rdx, dword ptr [rbp - 116]
	mov r8, qword ptr [rbp - 48]
	mov rsi, r15
	mov rdi, r12
	lea rbx, [rip + mp3_data_b009d0]
	.byte 0x0f,0x1f,0x40,0x00
.L133330:
	movzx r9d, byte ptr [r8]
	add r8, 96
	movsxd r9, dword ptr [rbx + 4*r9]
	mov r10, r9
	mov r11, r9
	imul r9, rdx
	imul r10, rax
	imul r11, rcx
	add r9, 134217728
	add r10, 134217728
	add r11, 134217728
	shr r9, 28
	shr r10, 28
	shr r11, 28
	mov dword ptr [rdi - 256], r10d
	mov dword ptr [rdi - 128], r11d
	mov dword ptr [rdi], r9d
	add rdi, 4608
	dec rsi
	jne .L133330
	jmp .L133280
	.byte 0x66,0x90
.L133390:
	mov dword ptr [rdx - 256], 0
	mov dword ptr [rdx - 128], 0
	mov dword ptr [rdx], 0
	add rdx, 4608
	dec rcx
	jne .L133390
	jmp .L133280
.L1333b8:
	cmp dword ptr [rbp - 56], 31
	mov r15, qword ptr [rbp - 232]
	mov r12, qword ptr [rbp - 248]
	mov r14, qword ptr [rip + memset_ptr]
	ja .L133412
	mov rbx, qword ptr [rbp - 64]
	mov r13, r12
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L1333e0:
	lea rdi, [r13 - 256]
	xor esi, esi
	mov rdx, r15
	call r14
	lea rdi, [r13 - 128]
	xor esi, esi
	mov rdx, r15
	call r14
	mov rdi, r13
	xor esi, esi
	mov rdx, r15
	call r14
	add r13, 4608
	dec rbx
	jne .L1333e0
.L133412:
	mov rcx, qword ptr [rbp - 240]
	add qword ptr [rbp - 136], 384
	add qword ptr [rbp - 192], 384
	mov esi, dword ptr [rbp - 100]
	add r12, 384
	xor eax, eax
	inc rcx
	cmp rcx, 12
	jne .L1330b3
	jmp .L132e5f
	int3
	int3
	int3
	.size mad_layer_II, . - mad_layer_II
.endif

// Reads and requantizes a group of three Layer II samples.
.ifndef FROM_C_II_samples
	.section .text.II_samples,"ax",@progbits
	.globl II_samples
	.type II_samples,@function
II_samples:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	mov r14, rsi
	mov rsi, qword ptr [rcx + 48]
	mov rbx, rdi
	lea rdi, [rbp - 64]
	mov r12, rcx
	mov r13, rdx
	.byte 0x67,0xe8,0xa5,0xec,0xff,0xff
	movzx r15d, byte ptr [r14 + 2]
	test r15d, r15d
	je .L133575
	lea rsi, [rbp - 64]
	mov rdi, rbx
	.byte 0x67,0xe8,0x9a,0xec,0xff,0xff
	movzx esi, byte ptr [r14 + 3]
	cmp eax, esi
	jb .L1335d3
	mov rdi, rbx
	mov qword ptr [rbp - 48], r13
	.byte 0x67,0xe8,0xf0,0xec,0xff,0xff
	movzx ecx, word ptr [r14]
	xor edx, edx
	div ecx
	mov r13d, edx
	xor edx, edx
	div ecx
	mov r10d, edx
	xor edx, edx
	div ecx
.L1334c6:
	lea ecx, [r15 - 1]
	mov eax, 1
	mov sil, 29
	movsxd r8, dword ptr [r14 + 8]
	mov r9, qword ptr [rbp - 48]
	btc r13d, ecx
	shlx eax, eax, ecx
	sub sil, r15b
	btc r10d, ecx
	btc edx, ecx
	mov edi, r13d
	and edi, eax
	neg edi
	or edi, r13d
	shlx edi, edi, esi
	movsxd rdi, edi
	add rdi, r8
	movsxd r8, dword ptr [r14 + 4]
	imul r8, rdi
	mov edi, r10d
	and edi, eax
	and eax, edx
	neg edi
	neg eax
	or edi, r10d
	or eax, edx
	add r8, 134217728
	shlx edi, edi, esi
	shlx eax, eax, esi
	shr r8, 28
	movsxd rdi, edi
	cdqe
	mov dword ptr [r9], r8d
	movsxd r8, dword ptr [r14 + 8]
	add rdi, r8
	movsxd r8, dword ptr [r14 + 4]
	imul r8, rdi
	add r8, 134217728
	shr r8, 28
	mov dword ptr [r9 + 4], r8d
	movsxd rcx, dword ptr [r14 + 8]
	add rax, rcx
	movsxd rcx, dword ptr [r14 + 4]
	imul rcx, rax
	add rcx, 134217728
	shr rcx, 28
	mov dword ptr [r9 + 8], ecx
	jmp .L1335e5
.L133575:
	movzx r15d, byte ptr [r14 + 3]
	lea rsi, [rbp - 64]
	mov rdi, rbx
	mov qword ptr [rbp - 48], r13
	.byte 0x67,0xe8,0xa5,0xeb,0xff,0xff
	cmp eax, r15d
	jb .L1335d3
	mov rdi, rbx
	mov esi, r15d
	.byte 0x67,0xe8,0x04,0xec,0xff,0xff
	lea rsi, [rbp - 64]
	mov rdi, rbx
	mov r13, rax
	.byte 0x67,0xe8,0x84,0xeb,0xff,0xff
	cmp eax, r15d
	jb .L1335d3
	mov rdi, rbx
	mov esi, r15d
	.byte 0x67,0xe8,0xe3,0xeb,0xff,0xff
	lea rsi, [rbp - 64]
	mov rdi, rbx
	mov qword ptr [rbp - 72], rax
	.byte 0x67,0xe8,0x62,0xeb,0xff,0xff
	cmp eax, r15d
	jae .L1335f4
.L1335d3:
	mov dword ptr [r12 + 112], 257
	mov dword ptr [r12 + 24], 0
.L1335e5:
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L1335f4:
	mov rdi, rbx
	mov esi, r15d
	.byte 0x67,0xe8,0xa0,0xeb,0xff,0xff
	mov r10, qword ptr [rbp - 72]
	mov rdx, rax
	jmp .L1334c6
	int3
	int3
	int3
	int3
	.size II_samples, . - II_samples
.endif

// Decodes a Layer III frame.
.ifndef FROM_C_mad_layer_III
	.section .text.mad_layer_III,"ax",@progbits
	.globl mad_layer_III
	.type mad_layer_III,@function
mad_layer_III:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	and rsp, -32
	sub rsp, 7808
	mov r12, rsi
	mov rsi, qword ptr [rdi + 8]
	mov r15, rdi
	lea rdi, [rsp + 568]
	.byte 0x67,0xe8,0xe0,0xea,0xff,0xff
	cmp qword ptr [r15 + 96], 0
	jne .L13365f
	mov edi, 2567
	call qword ptr [rip + malloc_ptr]
	mov qword ptr [r15 + 96], rax
	test rax, rax
	je .L13375e
.L13365f:
	cmp qword ptr [r12 + 9280], 0
	jne .L13368b
	mov edi, 1152
	mov esi, 4
	call qword ptr [rip + calloc_ptr]
	mov qword ptr [r12 + 9280], rax
	test rax, rax
	je .L13375e
.L13368b:
	mov eax, dword ptr [r12 + 4]
	xor ebx, ebx
	mov ecx, 32
	mov r13, qword ptr [r15 + 48]
	mov qword ptr [rsp + 120], r12
	test eax, eax
	mov dword ptr [rsp + 304], eax
	mov eax, 17
	setne bl
	cmove ecx, eax
	test dword ptr [r12 + 32], 4096
	mov r12, r15
	lea r15, [r15 + 56]
	lea r14d, [8*rbx + 9]
	mov rdi, r15
	cmove r14d, ecx
	.byte 0x67,0xe8,0x77,0xea,0xff,0xff
	sub r13, rax
	cmp r13, r14
	jge .L1336fd
	mov dword ptr [r12 + 112], 561
	mov dword ptr [r12 + 104], 0
	mov eax, 4294967295
	jmp .L1390a1
.L1336fd:
	mov qword ptr [rsp + 144], r12
	mov r12, qword ptr [rsp + 120]
	inc ebx
	mov al, 1
	mov dword ptr [rsp + 56], 0
	mov rcx, rbx
	mov dword ptr [rsp + 112], eax
	test byte ptr [r12 + 32], 16
	je .L133793
	mov r13, qword ptr [rsp + 144]
	mov rbx, rcx
	movzx ecx, word ptr [r12 + 28]
	shl r14d, 3
	mov edx, r14d
	mov rdi, qword ptr [r13 + 56]
	mov rsi, qword ptr [r13 + 64]
	.byte 0x67,0xe8,0xf5,0xea,0xff,0xff
	mov word ptr [r12 + 28], ax
	cmp ax, word ptr [r12 + 30]
	jne .L133770
	mov rcx, rbx
	jmp .L133793
.L13375e:
	mov dword ptr [r15 + 112], 49
	mov eax, 4294967295
	jmp .L1390a1
.L133770:
	test byte ptr [r12 + 56], 1
	mov rcx, rbx
	jne .L133793
	mov dword ptr [r13 + 112], 513
	mov dword ptr [rsp + 56], 4294967295
	mov dword ptr [rsp + 112], 0
.L133793:
	xor eax, eax
	cmp dword ptr [rsp + 304], 0
	mov r12d, dword ptr [r12 + 32]
	lea rbx, [rip + mad_bit_read]
	mov rdi, r15
	mov r13, rcx
	sete al
	xor esi, esi
	test r12d, 4096
	lea r14d, [rax + rax + 3]
	sete sil
	cmovne r14d, ecx
	or esi, 8
	call rbx
	mov rdi, r15
	mov esi, r14d
	mov dword ptr [rsp + 588], eax
	mov dword ptr [rsp + 168], r14d
	call rbx
	mov r13d, r13d
	mov dword ptr [rsp + 592], eax
	mov dword ptr [rsp + 16], r12d
	mov qword ptr [rsp + 320], r13
	test r12d, 4096
	jne .L133844
	mov r14, rbx
	xor ebx, ebx
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L133810:
	mov rdi, r15
	mov esi, 4
	call r14
	mov byte ptr [rsp + rbx + 596], al
	inc rbx
	cmp r13, rbx
	jne .L133810
	mov eax, 2
	mov dword ptr [rsp + 224], 4
	mov dword ptr [rsp + 24], 3
	jmp .L13385c
.L133844:
	mov eax, 1
	mov dword ptr [rsp + 224], 9
	mov dword ptr [rsp + 24], 2
.L13385c:
	mov qword ptr [rsp + 40], rax
	xor eax, eax
	lea r12, [rsp + 615]
	xor r14d, r14d
	mov qword ptr [rsp + 304], rax
	xor eax, eax
	jmp .L13389f
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L133880:
	mov rax, qword ptr [rsp + 48]
	mov r12, qword ptr [rsp + 152]
	inc rax
	add r12, 116
	cmp rax, qword ptr [rsp + 40]
	je .L133ab0
.L13389f:
	xor r13d, r13d
	mov qword ptr [rsp + 48], rax
	mov qword ptr [rsp + 152], r12
	jmp .L133947
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1338c0:
	mov rdi, r15
	mov esi, 5
	mov byte ptr [r12 - 8], 0
	call rbx
	mov rdi, r15
	mov esi, 5
	mov byte ptr [r12 - 7], al
	call rbx
	mov rdi, r15
	mov esi, 5
	mov byte ptr [r12 - 6], al
	call rbx
	mov rdi, r15
	mov esi, 4
	mov byte ptr [r12 - 5], al
	call rbx
	mov rdi, r15
	mov esi, 3
	mov byte ptr [r12 - 1], al
	call rbx
	mov byte ptr [r12], al
.L133910:
	mov rax, qword ptr [rsp + 304]
	add eax, dword ptr [rsp + 64]
	mov esi, dword ptr [rsp + 24]
	mov rdi, r15
	mov qword ptr [rsp + 304], rax
	call rbx
	or byte ptr [r12 - 9], al
	inc r13
	add r12, 58
	cmp qword ptr [rsp + 320], r13
	je .L133880
.L133947:
	mov rdi, r15
	mov esi, 12
	mov ebx, r14d
	.byte 0x67,0xe8,0x48,0xe8,0xff,0xff
	mov rdi, r15
	mov esi, 9
	mov word ptr [r12 - 17], ax
	.byte 0x67,0xe8,0x34,0xe8,0xff,0xff
	mov rdi, r15
	mov esi, 8
	mov word ptr [r12 - 15], ax
	.byte 0x67,0xe8,0x20,0xe8,0xff,0xff
	mov esi, dword ptr [rsp + 224]
	mov rdi, r15
	mov word ptr [r12 - 13], ax
	.byte 0x67,0xe8,0x0a,0xe8,0xff,0xff
	mov word ptr [r12 - 11], ax
	test r14d, r14d
	mov ecx, 562
	mov rdi, r15
	mov esi, 1
	movzx edx, word ptr [r12 - 15]
	cmove r14d, ecx
	movzx eax, word ptr [r12 - 17]
	mov byte ptr [r12 - 9], 0
	cmp edx, 289
	mov dword ptr [rsp + 64], eax
	cmovb r14d, ebx
	lea rbx, [rip + mad_bit_read]
	call rbx
	test rax, rax
	je .L1338c0
	mov rdi, r15
	mov esi, 2
	call rbx
	movzx ecx, al
	mov byte ptr [r12 - 8], al
	mov edx, ecx
	or edx, r14d
	mov edx, 563
	cmove r14d, edx
	test dword ptr [rsp + 16], 4096
	jne .L133a2c
	cmp ecx, 2
	jne .L133a2c
	test r14d, r14d
	mov eax, r14d
	mov ecx, 564
	cmove eax, ecx
	cmp byte ptr [rsp + r13 + 596], 0
	cmovne r14d, eax
.L133a2c:
	mov rdi, r15
	mov esi, 1
	mov word ptr [r12 - 1], 9223
	call rbx
	test rax, rax
	je .L133a50
	or byte ptr [r12 - 9], 8
	jmp .L133a60
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L133a50:
	cmp byte ptr [r12 - 8], 2
	jne .L133a60
	mov byte ptr [r12 - 1], 8
	.byte 0x66,0x90
.L133a60:
	mov rdi, r15
	mov esi, 5
	call rbx
	mov rdi, r15
	mov esi, 5
	mov byte ptr [r12 - 7], al
	call rbx
	mov rdi, r15
	mov esi, 3
	mov byte ptr [r12 - 6], al
	call rbx
	mov rdi, r15
	mov esi, 3
	mov byte ptr [r12 - 4], al
	call rbx
	mov rdi, r15
	mov esi, 3
	mov byte ptr [r12 - 3], al
	call rbx
	mov byte ptr [r12 - 2], al
	jmp .L133910
.L133ab0:
	mov ecx, dword ptr [rsp + 112]
	mov r12, qword ptr [rsp + 144]
	test r14d, r14d
	sete al
	xor cl, 1
	or cl, al
	jne .L133ad6
	mov dword ptr [r12 + 112], r14d
	mov dword ptr [rsp + 56], 4294967295
.L133ad6:
	vmovd xmm1, dword ptr [rsp + 168]
	mov r13, qword ptr [rsp + 120]
	lea rbx, [rsp + 3168]
	mov rdi, rbx
	vmovq xmm0, qword ptr [r13 + 32]
	vpinsrd xmm1, xmm1, dword ptr [rsp + 592], 1
	vpor xmm0, xmm0, xmm1
	vmovq qword ptr [r13 + 32], xmm0
	mov rsi, qword ptr [r12 + 48]
	.byte 0x67,0xe8,0x0b,0xe6,0xff,0xff
	lea rsi, [rsp + 568]
	mov rdi, rbx
	.byte 0x67,0xe8,0x0a,0xe6,0xff,0xff
	mov r14d, 0
	cmp eax, 57
	jb .L133b9c
	lea rdi, [rsp + 3168]
	mov esi, 32
	.byte 0x67,0xe8,0x5c,0xe6,0xff,0xff
	mov ecx, eax
	mov r14d, 0
	and ecx, 4293263360
	cmp ecx, 4293001216
	jne .L133b9c
	test eax, 65536
	jne .L133b7a
	lea rdi, [rsp + 3168]
	mov esi, 16
	mov rbx, rax
	.byte 0x67,0xe8,0xe9,0xe5,0xff,0xff
	mov rax, rbx
.L133b7a:
	and eax, 524288
	mov esi, 9
	lea rdi, [rsp + 3168]
	cmp rax, 1
	sbb esi, 0
	.byte 0x67,0xe8,0x07,0xe6,0xff,0xff
	mov r14, rax
.L133b9c:
	mov ebx, dword ptr [r12 + 48]
	mov rdi, r15
	.byte 0x67,0xe8,0xa6,0xe5,0xff,0xff
	mov edx, dword ptr [rsp + 588]
	sub ebx, eax
	mov eax, 0
	lea ecx, [rdx + rbx]
	cmp r14d, ecx
	cmovbe eax, r14d
	sub ecx, eax
	mov dword ptr [rsp + 188], eax
	lea eax, [rcx - 2560]
	cmp eax, 4294964727
	ja .L133bf7
	mov dword ptr [r12 + 112], 257
	mov rsi, r12
	mov dword ptr [r12 + 24], 0
	mov eax, 4294967295
	jmp .L1390a1
.L133bf7:
	mov r12, rbx
	test rdx, rdx
	je .L133c26
	mov rbx, qword ptr [rsp + 144]
	mov esi, dword ptr [rbx + 104]
	cmp edx, esi
	jbe .L133c48
	cmp dword ptr [rsp + 56], 0
	mov eax, 4294967295
	je .L138ff1
	mov rdx, r12
	jmp .L133cf2
.L133c26:
	vmovdqu xmm0, xmmword ptr [r15]
	mov rax, qword ptr [rsp + 144]
	mov r14d, ecx
	vmovdqa xmmword ptr [rsp + 80], xmm0
	mov dword ptr [rax + 104], 0
	jmp .L133ce0
.L133c48:
	mov rdi, qword ptr [rbx + 96]
	mov qword ptr [rsp + 288], rcx
	add rsi, rdi
	sub rsi, rdx
	call qword ptr [rip + memmove_ptr]
	mov eax, dword ptr [rsp + 588]
	lea rdi, [rsp + 80]
	mov dword ptr [rbx + 104], eax
	mov rsi, qword ptr [rbx + 96]
	.byte 0x67,0xe8,0xa7,0xe4,0xff,0xff
	mov rcx, qword ptr [rsp + 288]
	xor r14d, r14d
	cmp ecx, dword ptr [rsp + 588]
	jbe .L133ce0
	mov rax, qword ptr [rsp + 144]
	mov rcx, qword ptr [rsp + 144]
	mov rdi, r15
	mov ebx, dword ptr [rax + 104]
	add rbx, qword ptr [rcx + 96]
	.byte 0x67,0xe8,0xa3,0xe4,0xff,0xff
	mov r14, qword ptr [rsp + 288]
	sub r14d, dword ptr [rsp + 588]
	mov rdi, rbx
	mov rsi, rax
	mov rdx, r14
	call qword ptr [rip + memcpy_ptr]
	mov rax, qword ptr [rsp + 144]
	mov rcx, qword ptr [rsp + 288]
	add dword ptr [rax + 104], r14d
.L133ce0:
	mov rdx, r12
	mov eax, 4294967295
	sub edx, r14d
	cmp dword ptr [rsp + 56], 0
	je .L133d61
.L133cf2:
	mov r15d, dword ptr [rsp + 188]
	mov r12, qword ptr [rsp + 144]
	mov r14d, r15d
	sub r14d, edx
	jbe .L13907f
.L133d0e:
	mov rsi, rcx
	mov ecx, dword ptr [rsp + 588]
	mov ebx, eax
	sub ecx, esi
	jbe .L138fb5
	mov esi, dword ptr [r12 + 104]
	lea eax, [rcx + rdx]
	cmp eax, r15d
	cmovbe r14d, ecx
	cmp r14d, esi
	jae .L138fc3
	mov rdi, qword ptr [r12 + 96]
	mov r15, rdx
	mov edx, r14d
	add rsi, rdi
	sub rsi, rdx
	vzeroupper
	call qword ptr [rip + memmove_ptr]
	mov rdx, r15
	mov dword ptr [r12 + 104], r14d
	jmp .L138fc6
.L133d61:
	lea esi, [8*rcx]
	mov qword ptr [rsp + 288], rcx
	mov ecx, dword ptr [r13 + 32]
	mov eax, 270
	vbroadcastsd ymm0, qword ptr [rip + mp3_long_aeea60]
	mov qword ptr [rsp + 536], rdx
	mov edx, 1031
	mov r10, -144
	lea r9, [r13 + 2244]
	mov r12, r13
	mov dword ptr [rsp + 332], esi
	mov qword ptr [rsp + 160], rsi
	mov qword ptr [rsp + 496], r9
	bextr eax, ecx, eax
	mov dword ptr [rsp + 328], ecx
	shlx ecx, dword ptr [r13 + 24], eax
	lea eax, [rax + 2*rax - 8]
	vmovaps ymmword ptr [rsp + 3136], ymm0
	vpbroadcastq ymm0, qword ptr [rip + mp3_long_aee468]
	bextr edx, ecx, edx
	bt ecx, 15
	lea rcx, [rip + mp3_pointer_a3a6f0]
	adc eax, edx
	xor r8d, r8d
	lea rax, [rax + 2*rax]
	lea rdx, [rcx + 8*rax + 16]
	lea rdi, [rcx + 8*rax + 8]
	mov rax, qword ptr [rcx + 8*rax]
	lea rcx, [rsp + 3168]
	mov qword ptr [rsp + 552], rdx
	mov qword ptr [rsp + 544], rdi
	sub r10, rcx
	lea rdx, [rsp + 616]
	lea rdi, [rsp + 680]
	mov qword ptr [rsp + 504], r10
	vmovdqa ymmword ptr [rsp + 352], ymm0
	mov qword ptr [rsp + 560], rax
	lea rax, [r13 + 1212]
	mov qword ptr [rsp + 488], rax
	mov al, 1
	mov dword ptr [rsp + 204], eax
	lea rax, [rsp + 588]
	mov rsi, rax
.L133e6d:
	imul rax, r8, 116
	mov qword ptr [rsp + 512], r8
	imul r8, r8, -116
	mov qword ptr [rsp + 152], rcx
	sub r8, rsi
	lea rbx, [rsp + rax + 598]
	add rdx, rax
	add rax, rdi
	xor edi, edi
	add r8, -10
	mov qword ptr [rsp + 56], rbx
	mov qword ptr [rsp + 520], r8
.L133ea9:
	imul r13, rdi, 58
	mov rcx, qword ptr [rsp + 560]
	mov qword ptr [rsp + 344], rax
	movzx eax, byte ptr [rbx + r13 + 9]
	mov r15, rcx
	mov qword ptr [rsp + 8*rdi + 464], rcx
	cmp al, 2
	jne .L133ef4
	test byte ptr [rbx + r13 + 8], 8
	mov rcx, qword ptr [rsp + 552]
	cmove rcx, qword ptr [rsp + 544]
	mov r15, qword ptr [rcx]
	mov qword ptr [rsp + 8*rdi + 464], r15
.L133ef4:
	test byte ptr [r12 + 33], 16
	lea rcx, [rbx + r13]
	mov qword ptr [rsp + 224], rdx
	mov qword ptr [rsp + 312], rdi
	mov qword ptr [rsp + 16], r15
	mov qword ptr [rsp + 72], r13
	mov qword ptr [rsp + 32], rcx
	jne .L13400c
	xor r12d, r12d
	test byte ptr [rsp + 204], 1
	jne .L133f39
	movzx r12d, byte ptr [rsp + rdi + 596]
.L133f39:
	vmovdqa xmm0, xmmword ptr [rsp + 80]
	movzx ecx, word ptr [rbx + r13 + 6]
	lea rdx, [rip + mp3_data_ae9d20]
	movzx r14d, byte ptr [rdx + 2*rcx]
	movzx ecx, byte ptr [rdx + 2*rcx + 1]
	vmovdqa xmmword ptr [rsp + 832], xmm0
	mov qword ptr [rsp + 64], rcx
	cmp al, 2
	jne .L13404f
	movzx eax, byte ptr [rbx + r13 + 8]
	mov ecx, 0
	and al, 8
	cmp al, 1
	mov rax, qword ptr [rsp + 160]
	adc ecx, 16
	xor r13d, r13d
	mov edx, ecx
	mov rsi, rcx
	lea r15, [rcx + 1]
	mov qword ptr [rsp + 40], rcx
	not edx
	or rsi, 2
	imul edx, r14d
	lea ebx, [rax + r14]
	mov qword ptr [rsp + 48], rsi
	add edx, eax
	mov dword ptr [rsp + 24], edx
.L133fb0:
	sub ebx, r14d
	mov r9d, 564
	cmp ebx, r14d
	jb .L1341eb
	lea rdi, [rsp + 80]
	mov esi, r14d
	lea r12, [r13 + 1]
	vzeroupper
	.byte 0x67,0xe8,0xc9,0xe1,0xff,0xff
	mov rcx, qword ptr [rsp + 224]
	mov byte ptr [rcx + r13], al
	mov r13, r12
	cmp r15d, r12d
	jne .L133fb0
	mov r13, qword ptr [rsp + 64]
	mov eax, dword ptr [rsp + 24]
	sub eax, r13d
	jae .L1348a8
.L133ffd:
	mov r15, qword ptr [rsp + 16]
	mov r13, qword ptr [rsp + 72]
	jmp .L134b1a
.L13400c:
	vmovdqa xmm0, xmmword ptr [rsp + 80]
	mov ecx, dword ptr [r12 + 8]
	test rdi, rdi
	lea r11, [rsp + 772]
	cmove r11, rdi
	vmovdqa xmmword ptr [rsp + 832], xmm0
	cmp al, 2
	jne .L13413c
	movzx eax, byte ptr [rbx + r13 + 8]
	mov edx, 2
	and al, 8
	cmp al, 1
	sbb rdx, 0
	jmp .L13413e
.L13404f:
	test r12b, 8
	jne .L134252
	mov rax, qword ptr [rsp + 160]
	mov r9d, 564
	mov ebx, eax
	sub ebx, r14d
	jb .L1341f5
	lea r15, [rip + mad_bit_read]
	lea rdi, [rsp + 80]
	mov esi, r14d
	vzeroupper
	call r15
	mov r15, qword ptr [rsp + 56]
	sub ebx, r14d
	mov byte ptr [r15 + r13 + 18], al
	jb .L134b15
	lea rdi, [rsp + 80]
	mov esi, r14d
	.byte 0x67,0xe8,0xf8,0xe0,0xff,0xff
	sub ebx, r14d
	mov byte ptr [r15 + r13 + 19], al
	jb .L134b15
	lea rdi, [rsp + 80]
	mov esi, r14d
	.byte 0x67,0xe8,0xdc,0xe0,0xff,0xff
	sub ebx, r14d
	mov byte ptr [r15 + r13 + 20], al
	jb .L134b15
	lea rdi, [rsp + 80]
	mov esi, r14d
	.byte 0x67,0xe8,0xc0,0xe0,0xff,0xff
	sub ebx, r14d
	mov byte ptr [r15 + r13 + 21], al
	jb .L134b15
	lea rdi, [rsp + 80]
	mov esi, r14d
	.byte 0x67,0xe8,0xa4,0xe0,0xff,0xff
	mov byte ptr [r15 + r13 + 22], al
	cmp ebx, r14d
	jb .L134b15
	mov rcx, qword ptr [rsp + 160]
	lea eax, [r14 + r14]
	lea rdi, [rsp + 80]
	mov esi, r14d
	lea eax, [rax + 2*rax]
	mov ebx, ecx
	sub ebx, eax
	.byte 0x67,0xe8,0x75,0xe0,0xff,0xff
	mov edx, ebx
	mov rbx, qword ptr [rsp + 56]
	mov r15, qword ptr [rsp + 16]
	jmp .L13427f
.L13413c:
	xor edx, edx
.L13413e:
	movzx esi, word ptr [rbx + r13 + 6]
	test rdi, rdi
	je .L13419c
	and ecx, 1
	je .L13419c
	mov r8d, esi
	shr r8d
	cmp esi, 359
	ja .L1342a6
	movzx eax, r8b
	imul r13d, esi, 58255
	imul ecx, eax, 57
	shr r13d, 22
	shr ecx, 11
	shl ecx, 2
	lea ecx, [rcx + 8*rcx]
	sub al, cl
	movzx eax, al
	imul ebx, eax, 43
	shr ebx, 8
	lea ecx, [rbx + rbx]
	lea ecx, [rcx + 2*rcx]
	sub al, cl
	movzx r8d, al
	mov eax, 3
	jmp .L1345ba
.L13419c:
	cmp esi, 399
	ja .L1341ff
	mov eax, esi
	imul r13d, esi, 52429
	shr eax, 4
	movzx eax, al
	imul ecx, eax, 205
	shr r13d, 22
	shr ecx, 10
	lea ecx, [rcx + 4*rcx]
	sub al, cl
	mov ecx, 514
	movzx r15d, al
	bextr eax, esi, ecx
	lea rcx, [rip + mp3_data_3486cd0]
	and esi, 3
	mov qword ptr [rsp + 64], rax
	lea rdx, [rcx + 4*rdx]
	jmp .L13440b
.L1341eb:
	mov r15, qword ptr [rsp + 16]
	mov r13, qword ptr [rsp + 72]
.L1341f5:
	mov rcx, qword ptr [rsp + 32]
	jmp .L134b25
.L1341ff:
	cmp esi, 499
	ja .L1343cb
	lea r13d, [rsi - 400]
	mov eax, 3435973837
	and esi, 3
	lea rcx, [rip + mp3_data_3486cd0]
	mov r15d, r13d
	imul r13, rax
	mov qword ptr [rsp + 64], rsi
	lea rdx, [rcx + 4*rdx + 12]
	xor esi, esi
	shr r15d, 2
	imul rax, r15, 858993460
	shr r13, 36
	shr rax, 32
	lea eax, [rax + 4*rax]
	sub r15d, eax
	jmp .L13440b
.L134252:
	lea rcx, [rsp + 598]
	mov eax, dword ptr [rcx + r13 + 18]
	mov dword ptr [rbx + r13 + 18], eax
	movzx eax, byte ptr [rcx + r13 + 22]
	mov byte ptr [rbx + r13 + 22], al
	movzx eax, byte ptr [rcx + r13 + 23]
	mov rcx, qword ptr [rsp + 160]
	mov edx, ecx
.L13427f:
	mov byte ptr [rbx + r13 + 23], al
	test r12b, 4
	jne .L1342db
	mov r15d, edx
	mov r9d, 564
	sub r15d, r14d
	jae .L1349cf
	mov r15, qword ptr [rsp + 16]
	jmp .L1341f5
.L1342a6:
	cmp esi, 487
	ja .L134591
	lea eax, [r8 - 180]
	mov ecx, 516
	mov esi, 514
	and r8d, 3
	bextr r13d, eax, ecx
	bextr ebx, eax, esi
	mov eax, 4
	jmp .L1345ba
.L1342db:
	lea rcx, [rsp + 598]
	mov eax, dword ptr [rcx + r13 + 24]
	mov dword ptr [rbx + r13 + 24], eax
	movzx eax, byte ptr [rcx + r13 + 28]
	mov byte ptr [rbx + r13 + 28], al
	test r12b, 2
	jne .L134a81
.L134302:
	mov rax, qword ptr [rsp + 64]
	mov r14d, edx
	mov r9d, 564
	sub r14d, eax
	jb .L1341f5
	lea rbx, [rip + mad_bit_read]
	mov r15, rax
	lea rdi, [rsp + 80]
	mov dword ptr [rsp + 24], edx
	mov esi, r15d
	vzeroupper
	call rbx
	mov rbx, qword ptr [rsp + 56]
	mov rcx, r15
	sub r14d, ecx
	mov byte ptr [rbx + r13 + 29], al
	jb .L134b15
	lea rdi, [rsp + 80]
	mov esi, r15d
	.byte 0x67,0xe8,0x48,0xde,0xff,0xff
	mov rcx, r15
	mov byte ptr [rbx + r13 + 30], al
	sub r14d, ecx
	jb .L134b15
	lea rdi, [rsp + 80]
	mov esi, r15d
	.byte 0x67,0xe8,0x29,0xde,0xff,0xff
	mov rcx, r15
	mov byte ptr [rbx + r13 + 31], al
	sub r14d, ecx
	jb .L134b15
	lea rdi, [rsp + 80]
	mov esi, r15d
	.byte 0x67,0xe8,0x0a,0xde,0xff,0xff
	mov byte ptr [rbx + r13 + 32], al
	cmp r14d, r15d
	jb .L134b15
	mov r14d, dword ptr [rsp + 24]
	lea eax, [r15 + 4*r15]
	lea rdi, [rsp + 80]
	mov esi, r15d
	sub r14d, eax
	.byte 0x67,0xe8,0xe2,0xdd,0xff,0xff
	mov r15, qword ptr [rsp + 16]
	mov edx, r14d
	jmp .L134a99
.L1343cb:
	add esi, 4294966796
	mov eax, 2863311531
	mov rcx, qword ptr [rsp + 72]
	mov r13, rsi
	mov r15d, esi
	xor esi, esi
	imul r13, rax
	or byte ptr [rbx + rcx + 8], 4
	shr r13, 33
	lea eax, [r13 + 2*r13]
	sub r15d, eax
	lea rax, [rip + mp3_data_3486cd0]
	lea rdx, [rax + 4*rdx + 24]
	xor eax, eax
	mov qword ptr [rsp + 64], rax
.L13440b:
	mov rax, qword ptr [rsp + 160]
	movzx r8d, byte ptr [rdx]
	mov qword ptr [rsp + 24], rsi
	mov qword ptr [rsp + 48], rdx
	mov ecx, eax
	test r8d, r8d
	je .L1344a5
	mov rcx, qword ptr [rsp + 160]
	mov eax, r13d
	xor r12d, r12d
	mov qword ptr [rsp + 112], r15
	imul eax, r8d
	mov edx, ecx
	lea r14d, [r13 + rcx]
	sub edx, eax
	mov qword ptr [rsp + 40], rdx
	nop dword ptr [rax]
.L134450:
	sub r14d, r13d
	cmp r14d, r13d
	jb .L134881
	lea rdi, [rsp + 80]
	mov esi, r13d
	lea rbx, [r12 + 1]
	mov r15, r8
	vzeroupper
	.byte 0x67,0xe8,0x2b,0xdd,0xff,0xff
	mov rcx, qword ptr [rsp + 224]
	mov r8, r15
	mov byte ptr [rcx + r12], al
	mov r12, rbx
	cmp r15, rbx
	mov rbx, qword ptr [rsp + 56]
	jne .L134450
	mov rsi, qword ptr [rsp + 24]
	mov rcx, qword ptr [rsp + 40]
	mov rdx, qword ptr [rsp + 48]
	mov r15, qword ptr [rsp + 112]
.L1344a5:
	movzx r13d, byte ptr [rdx + 1]
	test r13d, r13d
	je .L134514
	mov eax, r15d
	mov r12d, r8d
	lea r14d, [r15 + rcx]
	imul eax, r13d
	add r13d, r8d
	sub ecx, eax
	mov qword ptr [rsp + 40], rcx
.L1344c7:
	sub r14d, r15d
	cmp r14d, r15d
	jb .L134881
	lea rdi, [rsp + 80]
	mov esi, r15d
	lea rbx, [r12 + 1]
	vzeroupper
	.byte 0x67,0xe8,0xb7,0xdc,0xff,0xff
	mov rcx, qword ptr [rsp + 224]
	mov byte ptr [rcx + r12], al
	mov r12, rbx
	cmp r13, rbx
	mov rbx, qword ptr [rsp + 56]
	jne .L1344c7
	mov rsi, qword ptr [rsp + 24]
	mov rcx, qword ptr [rsp + 40]
	mov rdx, qword ptr [rsp + 48]
	mov r8d, r13d
.L134514:
	movzx r15d, byte ptr [rdx + 2]
	test r15d, r15d
	je .L13490b
	mov rdx, qword ptr [rsp + 64]
	mov r13, rcx
	mov r12d, r8d
	mov eax, edx
	lea r14d, [rdx + rcx]
	imul eax, r15d
	add r15d, r8d
	sub r13d, eax
.L13453d:
	sub r14d, edx
	cmp r14d, edx
	jb .L134881
	lea rdi, [rsp + 80]
	mov rsi, qword ptr [rsp + 64]
	lea rbx, [r12 + 1]
	vzeroupper
	.byte 0x67,0xe8,0x3f,0xdc,0xff,0xff
	mov rcx, qword ptr [rsp + 224]
	mov rdx, qword ptr [rsp + 64]
	mov byte ptr [rcx + r12], al
	mov r12, rbx
	cmp r15, rbx
	mov rbx, qword ptr [rsp + 56]
	jne .L13453d
	mov rsi, qword ptr [rsp + 24]
	mov rdx, qword ptr [rsp + 48]
	mov r8d, r15d
	jmp .L13490e
.L134591:
	add r8d, 4294967052
	mov eax, 2863311531
	mov r13, r8
	mov ebx, r8d
	xor r8d, r8d
	imul r13, rax
	shr r13, 33
	lea eax, [r13 + 2*r13]
	sub ebx, eax
	mov eax, 5
.L1345ba:
	lea rax, [rax + 2*rax]
	lea rcx, [rip + mp3_data_3486cd0]
	mov r12, qword ptr [rsp + 160]
	mov qword ptr [rsp + 24], r12
	mov qword ptr [rsp + 64], r11
	mov qword ptr [rsp + 40], r8
	lea rax, [rcx + 4*rax]
	movzx esi, byte ptr [rax + 4*rdx]
	test esi, esi
	je .L13469e
	mov rcx, qword ptr [rsp + 160]
	mov edi, r13d
	mov qword ptr [rsp + 192], rax
	mov eax, 4294967295
	mov qword ptr [rsp + 112], rdx
	xor r15d, r15d
	mov qword ptr [rsp + 168], rbx
	imul edi, esi
	shlx eax, eax, r13d
	mov dword ptr [rsp + 48], eax
	mov edx, ecx
	lea r14d, [r13 + rcx]
	sub edx, edi
	mov qword ptr [rsp + 24], rdx
	.byte 0x66,0x90
.L134630:
	sub r14d, r13d
	cmp r14d, r13d
	jb .L13487c
	mov r12, rsi
	lea rdi, [rsp + 80]
	mov esi, r13d
	lea rbx, [r15 + 1]
	vzeroupper
	.byte 0x67,0xe8,0x4c,0xdb,0xff,0xff
	mov edx, dword ptr [rsp + 48]
	mov rcx, qword ptr [rsp + 224]
	mov r11, qword ptr [rsp + 64]
	mov rsi, r12
	xor edx, eax
	mov byte ptr [rcx + r15], al
	cmp edx, -1
	sete byte ptr [r11 + r15 + 18]
	mov r15, rbx
	cmp r12, rbx
	jne .L134630
	mov r15, qword ptr [rsp + 16]
	mov rdx, qword ptr [rsp + 112]
	mov r8, qword ptr [rsp + 40]
	mov rbx, qword ptr [rsp + 168]
	mov rax, qword ptr [rsp + 192]
.L13469e:
	lea rax, [rax + 4*rdx]
	movzx r12d, byte ptr [rax + 1]
	mov qword ptr [rsp + 112], rax
	test r12d, r12d
	je .L134739
	mov edx, ebx
	mov rcx, qword ptr [rsp + 24]
	mov eax, 4294967295
	mov r14d, esi
	imul edx, r12d
	shlx eax, eax, ebx
	add r12d, esi
	mov dword ptr [rsp + 48], eax
	lea r13d, [rbx + rcx]
	sub ecx, edx
	mov qword ptr [rsp + 24], rcx
.L1346df:
	sub r13d, ebx
	cmp r13d, ebx
	jb .L1348e4
	lea rdi, [rsp + 80]
	mov esi, ebx
	lea r15, [r14 + 1]
	vzeroupper
	.byte 0x67,0xe8,0xa1,0xda,0xff,0xff
	mov edx, dword ptr [rsp + 48]
	mov rcx, qword ptr [rsp + 224]
	mov r11, qword ptr [rsp + 64]
	xor edx, eax
	mov byte ptr [rcx + r14], al
	cmp edx, -1
	sete byte ptr [r11 + r14 + 18]
	mov r14, r15
	cmp r12, r15
	mov r15, qword ptr [rsp + 16]
	jne .L1346df
	mov r8, qword ptr [rsp + 40]
	mov rax, qword ptr [rsp + 112]
	mov esi, r12d
.L134739:
	movzx ebx, byte ptr [rax + 2]
	mov r13, qword ptr [rsp + 72]
	test ebx, ebx
	je .L1347c5
	mov eax, 4294967295
	add ebx, esi
	mov r14d, esi
	shlx r15d, eax, r8d
	mov rax, qword ptr [rsp + 24]
	add eax, r8d
	mov qword ptr [rsp + 24], rax
.L134762:
	mov rax, qword ptr [rsp + 24]
	sub eax, r8d
	cmp eax, r8d
	jb .L1349a8
	lea rdi, [rsp + 80]
	mov esi, r8d
	mov qword ptr [rsp + 24], rax
	lea r13, [r14 + 1]
	vzeroupper
	.byte 0x67,0xe8,0x13,0xda,0xff,0xff
	mov rcx, qword ptr [rsp + 224]
	mov r11, qword ptr [rsp + 64]
	mov edx, r15d
	mov r8, qword ptr [rsp + 40]
	xor edx, eax
	cmp edx, -1
	mov byte ptr [rcx + r14], al
	sete byte ptr [r11 + r14 + 18]
	mov r14, r13
	cmp rbx, r13
	mov r13, qword ptr [rsp + 72]
	jne .L134762
	mov rax, qword ptr [rsp + 112]
	mov esi, ebx
.L1347c5:
	movzx ebx, byte ptr [rax + 3]
	test ebx, ebx
	je .L134816
	lea r15, [rip + mad_bit_read]
	mov r13, qword ptr [rsp + 224]
	add ebx, esi
	mov r14d, esi
	lea r12, [rsp + 80]
.L1347e6:
	mov rdi, r12
	xor esi, esi
	vzeroupper
	call r15
	mov r11, qword ptr [rsp + 64]
	mov byte ptr [r13 + r14], al
	test eax, eax
	lea rax, [r14 + 1]
	sete byte ptr [r11 + r14 + 18]
	mov r14, rax
	cmp rbx, rax
	jne .L1347e6
	mov r13, qword ptr [rsp + 72]
	mov esi, ebx
.L134816:
	mov rbx, qword ptr [rsp + 56]
	mov r10, qword ptr [rsp + 224]
	mov rdx, qword ptr [rsp + 312]
	mov r15, qword ptr [rsp + 16]
	cmp esi, 39
	jae .L134f1a
	mov ecx, esi
	mov eax, 39
	sub rax, rcx
	cmp rax, 16
	jb .L134e52
	imul rdx, rdx, -58
	add rdx, qword ptr [rsp + 520]
	add rdx, r11
	cmp rdx, 128
	jb .L134e4a
	cmp rax, 128
	jae .L134e5a
	xor edx, edx
	jmp .L134ec0
.L13487c:
	mov rbx, qword ptr [rsp + 56]
.L134881:
	mov eax, dword ptr [rsp + 108]
.L134885:
	mov r9d, 564
	mov r15, qword ptr [rsp + 16]
	mov r13, qword ptr [rsp + 72]
	mov rcx, qword ptr [rsp + 32]
	test r9d, r9d
	je .L134f41
	jmp .L139022
.L1348a8:
	lea rbx, [rip + mad_bit_read]
	lea rdi, [rsp + 80]
	mov esi, r13d
	mov r14d, eax
	call rbx
	mov edx, r14d
	mov rcx, qword ptr [rsp + 32]
	mov r14, r13
	sub edx, r13d
	mov r13, qword ptr [rsp + 72]
	mov byte ptr [r15 + rcx + 18], al
	jae .L134b3c
	mov r15, qword ptr [rsp + 16]
	jmp .L134b1f
.L1348e4:
	mov rbx, qword ptr [rsp + 56]
	mov eax, dword ptr [rsp + 108]
	mov r13, qword ptr [rsp + 72]
	mov rcx, qword ptr [rsp + 32]
	mov r9d, 564
	test r9d, r9d
	je .L134f41
	jmp .L139022
.L13490b:
	mov r13, rcx
.L13490e:
	movzx r14d, byte ptr [rdx + 3]
	mov eax, dword ptr [rsp + 108]
	test r14d, r14d
	je .L13496c
	add r14d, r8d
	mov r15d, r8d
	add r13d, esi
.L134925:
	mov rcx, r13
	sub ecx, esi
	cmp ecx, esi
	jb .L134885
	lea rdi, [rsp + 80]
	mov r13, rcx
	lea rbx, [r15 + 1]
	vzeroupper
	.byte 0x67,0xe8,0x59,0xd8,0xff,0xff
	mov rcx, qword ptr [rsp + 224]
	mov rsi, qword ptr [rsp + 24]
	mov byte ptr [rcx + r15], al
	mov eax, dword ptr [rsp + 108]
	mov r15, rbx
	cmp r14, rbx
	mov rbx, qword ptr [rsp + 56]
	jne .L134925
	mov r8d, r14d
.L13496c:
	mov r15, qword ptr [rsp + 16]
	mov r13, qword ptr [rsp + 72]
	cmp r8d, 39
	jae .L134f1a
	mov rcx, qword ptr [rsp + 32]
	mov edx, 38
	mov eax, r8d
	xor esi, esi
	sub edx, r8d
	inc rdx
	lea rdi, [rcx + rax + 18]
	vzeroupper
	call qword ptr [rip + memset_ptr]
	jmp .L134f1a
.L1349a8:
	mov rbx, qword ptr [rsp + 56]
	mov eax, dword ptr [rsp + 108]
	mov r15, qword ptr [rsp + 16]
	mov rcx, qword ptr [rsp + 32]
	mov r9d, 564
	test r9d, r9d
	je .L134f41
	jmp .L139022
.L1349cf:
	lea rbx, [rip + mad_bit_read]
	lea rdi, [rsp + 80]
	mov esi, r14d
	mov dword ptr [rsp + 24], edx
	vzeroupper
	call rbx
	mov rbx, qword ptr [rsp + 56]
	sub r15d, r14d
	mov byte ptr [rbx + r13 + 24], al
	jb .L134b15
	lea rdi, [rsp + 80]
	mov esi, r14d
	.byte 0x67,0xe8,0x98,0xd7,0xff,0xff
	sub r15d, r14d
	mov byte ptr [rbx + r13 + 25], al
	jb .L134b15
	lea rdi, [rsp + 80]
	mov esi, r14d
	.byte 0x67,0xe8,0x7c,0xd7,0xff,0xff
	sub r15d, r14d
	mov byte ptr [rbx + r13 + 26], al
	jb .L134b15
	lea rdi, [rsp + 80]
	mov esi, r14d
	.byte 0x67,0xe8,0x60,0xd7,0xff,0xff
	mov byte ptr [rbx + r13 + 27], al
	cmp r15d, r14d
	jb .L134b15
	mov ebx, dword ptr [rsp + 24]
	lea eax, [r14 + 4*r14]
	lea rdi, [rsp + 80]
	mov esi, r14d
	sub ebx, eax
	.byte 0x67,0xe8,0x3a,0xd7,0xff,0xff
	mov edx, ebx
	mov rbx, qword ptr [rsp + 56]
	mov r15, qword ptr [rsp + 16]
	mov byte ptr [rbx + r13 + 28], al
	test r12b, 2
	je .L134302
.L134a81:
	lea rcx, [rsp + 598]
	mov eax, dword ptr [rcx + r13 + 29]
	mov dword ptr [rbx + r13 + 29], eax
	movzx eax, byte ptr [rcx + r13 + 33]
.L134a99:
	mov byte ptr [rbx + r13 + 33], al
	test r12b, 1
	jne .L134e05
	mov r12, qword ptr [rsp + 64]
	mov r9d, 564
	sub edx, r12d
	jb .L1341f5
	lea rbx, [rip + mad_bit_read]
	lea r14, [rsp + 80]
	mov esi, r12d
	mov r15d, edx
	mov rdi, r14
	vzeroupper
	call rbx
	mov ecx, r15d
	mov r15, qword ptr [rsp + 56]
	sub ecx, r12d
	mov byte ptr [r15 + r13 + 34], al
	jb .L134b15
	mov rdi, r14
	mov esi, r12d
	mov r14d, ecx
	call rbx
	sub r14d, r12d
	mov byte ptr [r15 + r13 + 35], al
	jb .L134b15
	lea rdi, [rsp + 80]
	mov esi, r12d
	call rbx
	sub r14d, r12d
	mov byte ptr [r15 + r13 + 36], al
	jae .L13632f
.L134b15:
	mov r15, qword ptr [rsp + 16]
.L134b1a:
	mov rcx, qword ptr [rsp + 32]
.L134b1f:
	mov r9d, 564
.L134b25:
	mov rbx, qword ptr [rsp + 56]
	mov eax, dword ptr [rsp + 108]
	test r9d, r9d
	je .L134f41
	jmp .L139022
.L134b3c:
	lea rdi, [rsp + 80]
	mov esi, r14d
	mov r15d, edx
	call rbx
	mov edx, r15d
	mov rcx, qword ptr [rsp + 32]
	mov rsi, qword ptr [rsp + 48]
	mov r15, qword ptr [rsp + 16]
	sub edx, r14d
	mov byte ptr [rsi + rcx + 18], al
	jb .L134b1f
	lea rdi, [rsp + 80]
	mov esi, r14d
	mov dword ptr [rsp + 24], edx
	call rbx
	mov r8d, dword ptr [rsp + 24]
	mov rcx, qword ptr [rsp + 32]
	mov rdx, qword ptr [rsp + 40]
	sub r8d, r14d
	mov byte ptr [rdx + rcx + 21], al
	jb .L134b1f
	lea rdi, [rsp + 80]
	mov esi, r14d
	mov dword ptr [rsp + 24], r8d
	call rbx
	mov r8d, dword ptr [rsp + 24]
	mov rcx, qword ptr [rsp + 32]
	mov rdx, qword ptr [rsp + 40]
	sub r8d, r14d
	mov byte ptr [rdx + rcx + 22], al
	jb .L134b1f
	lea rdi, [rsp + 80]
	mov esi, r14d
	mov dword ptr [rsp + 24], r8d
	call rbx
	mov r8d, dword ptr [rsp + 24]
	mov rcx, qword ptr [rsp + 32]
	mov rdx, qword ptr [rsp + 40]
	sub r8d, r14d
	mov byte ptr [rdx + rcx + 23], al
	jb .L134b1f
	lea rdi, [rsp + 80]
	mov esi, r14d
	mov dword ptr [rsp + 24], r8d
	call rbx
	sub dword ptr [rsp + 24], r14d
	mov rcx, qword ptr [rsp + 32]
	mov rdx, qword ptr [rsp + 40]
	mov byte ptr [rdx + rcx + 24], al
	jb .L134b1f
	lea rdi, [rsp + 80]
	mov esi, r14d
	call rbx
	sub dword ptr [rsp + 24], r14d
	mov rcx, qword ptr [rsp + 40]
	mov rdx, qword ptr [rsp + 32]
	mov byte ptr [rcx + rdx + 25], al
	jb .L134b1a
	lea rdi, [rsp + 80]
	mov esi, r14d
	call rbx
	mov r15d, dword ptr [rsp + 24]
	mov rcx, qword ptr [rsp + 32]
	mov rdx, qword ptr [rsp + 40]
	sub r15d, r14d
	mov byte ptr [rdx + rcx + 26], al
	jb .L133ffd
	mov rbx, qword ptr [rsp + 64]
	lea rdi, [rsp + 80]
	mov esi, ebx
	.byte 0x67,0xe8,0x3d,0xd5,0xff,0xff
	mov rcx, qword ptr [rsp + 32]
	mov rdx, qword ptr [rsp + 40]
	sub r15d, ebx
	mov byte ptr [rdx + rcx + 27], al
	jb .L133ffd
	mov rbx, qword ptr [rsp + 64]
	lea rdi, [rsp + 80]
	mov esi, ebx
	.byte 0x67,0xe8,0x14,0xd5,0xff,0xff
	mov rcx, qword ptr [rsp + 32]
	mov rdx, qword ptr [rsp + 40]
	sub r15d, ebx
	mov byte ptr [rdx + rcx + 28], al
	jb .L133ffd
	mov rbx, qword ptr [rsp + 64]
	lea rdi, [rsp + 80]
	mov esi, ebx
	.byte 0x67,0xe8,0xeb,0xd4,0xff,0xff
	mov rcx, qword ptr [rsp + 32]
	mov rdx, qword ptr [rsp + 40]
	sub r15d, ebx
	mov byte ptr [rdx + rcx + 29], al
	jb .L133ffd
	mov rbx, qword ptr [rsp + 64]
	lea rdi, [rsp + 80]
	mov esi, ebx
	.byte 0x67,0xe8,0xc2,0xd4,0xff,0xff
	mov rcx, qword ptr [rsp + 32]
	mov rdx, qword ptr [rsp + 40]
	sub r15d, ebx
	mov byte ptr [rdx + rcx + 30], al
	jb .L133ffd
	mov rbx, qword ptr [rsp + 64]
	lea rdi, [rsp + 80]
	mov esi, ebx
	.byte 0x67,0xe8,0x99,0xd4,0xff,0xff
	mov rcx, qword ptr [rsp + 32]
	mov rdx, qword ptr [rsp + 40]
	sub r15d, ebx
	mov byte ptr [rdx + rcx + 31], al
	jb .L133ffd
	mov rbx, qword ptr [rsp + 64]
	lea rdi, [rsp + 80]
	mov esi, ebx
	.byte 0x67,0xe8,0x70,0xd4,0xff,0xff
	mov rcx, qword ptr [rsp + 32]
	mov rdx, qword ptr [rsp + 40]
	sub r15d, ebx
	mov byte ptr [rdx + rcx + 32], al
	jb .L133ffd
	mov rbx, qword ptr [rsp + 64]
	lea rdi, [rsp + 80]
	mov esi, ebx
	.byte 0x67,0xe8,0x47,0xd4,0xff,0xff
	mov rcx, qword ptr [rsp + 32]
	mov rdx, qword ptr [rsp + 40]
	sub r15d, ebx
	mov byte ptr [rdx + rcx + 33], al
	jb .L133ffd
	mov rbx, qword ptr [rsp + 64]
	lea rdi, [rsp + 80]
	mov esi, ebx
	.byte 0x67,0xe8,0x1e,0xd4,0xff,0xff
	mov rcx, qword ptr [rsp + 32]
	mov rdx, qword ptr [rsp + 40]
	sub r15d, ebx
	mov byte ptr [rdx + rcx + 34], al
	jb .L133ffd
	mov r14, qword ptr [rsp + 64]
	lea rbx, [rip + mad_bit_read]
	lea rdi, [rsp + 80]
	mov esi, r14d
	call rbx
	mov rcx, qword ptr [rsp + 32]
	mov rdx, qword ptr [rsp + 40]
	mov r13, qword ptr [rsp + 72]
	mov r9d, 564
	mov byte ptr [rdx + rcx + 35], al
	cmp r15d, r14d
	mov r15, qword ptr [rsp + 16]
	jb .L134b25
	mov esi, r14d
	lea rdi, [rsp + 80]
	mov r14, rcx
	call rbx
	mov rcx, qword ptr [rsp + 40]
	mov byte ptr [rcx + r14 + 36], al
	mov rcx, qword ptr [rsp + 224]
	mov word ptr [rcx + r12 + 18], 0
	mov byte ptr [rcx + r12 + 20], 0
	jmp .L134e28
.L134e05:
	lea rcx, [rsp + 598]
	mov eax, dword ptr [rcx + r13 + 34]
	mov dword ptr [rbx + r13 + 34], eax
	movzx eax, byte ptr [rcx + r13 + 38]
.L134e1d:
	mov byte ptr [rbx + r13 + 38], al
	mov byte ptr [rbx + r13 + 39], 0
.L134e28:
	lea rdi, [rsp + 832]
	lea rsi, [rsp + 80]
	vzeroupper
	.byte 0x67,0xe8,0xf2,0xd2,0xff,0xff
	xor r9d, r9d
	mov dword ptr [rsp + 108], eax
	jmp .L1341f5
.L134e4a:
	mov rsi, rcx
	jmp .L134f06
.L134e52:
	mov rsi, rcx
	jmp .L134f06
.L134e5a:
	mov rdi, qword ptr [rsp + 344]
	mov rdx, rax
	lea rsi, [r11 + rcx + 114]
	xor r8d, r8d
	vpxor xmm0, xmm0, xmm0
	and rdx, -128
	add rdi, rcx
.L134e78:
	vmovdqu ymmword ptr [rdi + r8 - 64], ymm0
	vmovdqu ymmword ptr [rdi + r8 - 32], ymm0
	vmovdqu ymmword ptr [rdi + r8], ymm0
	vmovdqu ymmword ptr [rdi + r8 + 32], ymm0
	vmovdqu ymmword ptr [rsi + r8 - 96], ymm0
	vmovdqu ymmword ptr [rsi + r8 - 64], ymm0
	vmovdqu ymmword ptr [rsi + r8 - 32], ymm0
	vmovdqu ymmword ptr [rsi + r8], ymm0
	sub r8, -128
	cmp rdx, r8
	jne .L134e78
	cmp rax, rdx
	je .L134f1a
	test al, 112
	je .L134f00
.L134ec0:
	mov rdi, rax
	xor r9d, r9d
	vpxor xmm0, xmm0, xmm0
	and rdi, -16
	mov r8, rdi
	lea rsi, [rdi + rcx]
	sub r8, rdx
	add rdx, rcx
	lea rcx, [r10 + rdx]
	lea rdx, [r11 + rdx + 18]
.L134ee4:
	vmovdqu xmmword ptr [rcx + r9], xmm0
	vmovdqu xmmword ptr [rdx + r9], xmm0
	add r9, 16
	cmp r8, r9
	jne .L134ee4
	cmp rax, rdi
	jne .L134f06
	jmp .L134f1a
.L134f00:
	or rdx, rcx
	mov rsi, rdx
.L134f06:
	mov byte ptr [r10 + rsi], 0
	mov byte ptr [r11 + rsi + 18], 0
	inc rsi
	cmp rsi, 39
	jne .L134f06
.L134f1a:
	lea rdi, [rsp + 832]
	lea rsi, [rsp + 80]
	vzeroupper
	.byte 0x67,0xe8,0x00,0xd2,0xff,0xff
	mov rcx, qword ptr [rsp + 32]
	xor r9d, r9d
	test r9d, r9d
	jne .L139022
.L134f41:
	movzx esi, word ptr [rcx]
	mov r9d, 566
	sub esi, eax
	jb .L139022
	mov dword ptr [rsp + 108], eax
	mov rax, qword ptr [rsp + 160]
	sub eax, dword ptr [rsp + 108]
	sub eax, esi
	mov qword ptr [rsp + 160], rax
	jb .L139022
	movzx r8d, byte ptr [rbx + r13 + 8]
	movzx eax, word ptr [rbx + r13 + 4]
	lea rdx, [rbx + r13 + 9]
	mov dword ptr [rsp + 48], esi
	movzx ecx, r8b
	add eax, 4294967086
	and ecx, 2
	cmp ecx, 1
	mov ecx, 2
	sbb ecx, 0
	cmp byte ptr [rdx], 2
	jne .L135010
	mov r13, qword ptr [rsp + 72]
	mov r14, qword ptr [rsp + 32]
	xor esi, esi
	mov edx, 0
	lea rdi, [rsp + 80]
	lea r11, [rip + mp3_data_3486d20]
	test r8b, 8
	je .L1351e3
	xor edx, edx
	xor esi, esi
	test r8b, 4
	jne .L1351a9
	mov r14, qword ptr [rsp + 32]
	nop dword ptr [rax]
.L134fe0:
	mov r10d, edx
	mov r9d, eax
	inc edx
	movzx r8d, byte ptr [r10 + r14 + 18]
	shlx r8d, r8d, ecx
	sub r9d, r8d
	mov dword ptr [rsp + 4*r10 + 832], r9d
	movzx r8d, byte ptr [r15 + r10]
	add esi, r8d
	cmp esi, 36
	jb .L134fe0
	jmp .L1351e3
.L135010:
	vpmovzxbd ymm0, qword ptr [rbx + r13 + 18]
	movzx edx, byte ptr [rbx + r13 + 26]
	vmovd xmm1, ecx
	mov esi, eax
	lea rdi, [rsp + 80]
	mov r10, r13
	shlx edx, edx, ecx
	sub esi, edx
	movzx edx, byte ptr [rbx + r13 + 27]
	vpslld ymm2, ymm0, xmm1
	vmovd xmm0, eax
	shlx edx, edx, ecx
	vpbroadcastd ymm3, xmm0
	vpsubd ymm2, ymm3, ymm2
	vmovdqu ymmword ptr [rsp + 832], ymm2
	mov dword ptr [rsp + 864], esi
	mov esi, eax
	sub esi, edx
	movzx edx, byte ptr [rbx + r13 + 28]
	mov dword ptr [rsp + 868], esi
	mov esi, eax
	shlx edx, edx, ecx
	sub esi, edx
	movzx edx, byte ptr [rbx + r13 + 29]
	mov dword ptr [rsp + 872], esi
	test r8b, 4
	jne .L1350e5
	shlx edx, edx, ecx
	mov esi, eax
	vpmovzxbd xmm2, dword ptr [rbx + r10 + 33]
	movzx r9d, byte ptr [rbx + r10 + 38]
	sub esi, edx
	movzx edx, byte ptr [rbx + r10 + 30]
	mov dword ptr [rsp + 876], esi
	mov esi, eax
	shlx edx, edx, ecx
	sub esi, edx
	movzx edx, byte ptr [rbx + r10 + 31]
	mov dword ptr [rsp + 880], esi
	shlx esi, edx, ecx
	mov edx, eax
	sub edx, esi
	movzx esi, byte ptr [rbx + r10 + 32]
	shlx r8d, esi, ecx
	mov esi, eax
	sub esi, r8d
	movzx r8d, byte ptr [rbx + r10 + 37]
	jmp .L13514c
.L1350e5:
	not edx
	vpmovzxbd xmm2, dword ptr [rbx + r10 + 33]
	movzx esi, byte ptr [rbx + r10 + 32]
	movzx r8d, byte ptr [rbx + r10 + 37]
	movzx r9d, byte ptr [rbx + r10 + 38]
	shlx edx, edx, ecx
	vpaddd xmm2, xmm2, xmmword ptr [rip + mp3_block_ab6ed0]
	add edx, eax
	mov dword ptr [rsp + 876], edx
	movzx edx, byte ptr [rbx + r10 + 30]
	not esi
	add r8d, 3
	add r9d, 2
	shlx esi, esi, ecx
	add esi, eax
	not edx
	shlx edx, edx, ecx
	add edx, eax
	mov dword ptr [rsp + 880], edx
	movzx edx, byte ptr [rbx + r10 + 31]
	not edx
	shlx edx, edx, ecx
	add edx, eax
.L13514c:
	mov dword ptr [rsp + 884], edx
	mov dword ptr [rsp + 888], esi
	vpslld xmm1, xmm2, xmm1
	vpbroadcastd xmm0, xmm0
	shlx edx, r8d, ecx
	mov esi, eax
	sub esi, edx
	vpsubd xmm0, xmm0, xmm1
	shlx edx, r9d, ecx
	vmovdqu xmmword ptr [rsp + 892], xmm0
	mov dword ptr [rsp + 908], esi
	mov esi, eax
	sub esi, edx
	mov dword ptr [rsp + 912], esi
	movzx esi, byte ptr [rbx + r10 + 39]
	shlx ecx, esi, ecx
	sub eax, ecx
	mov dword ptr [rsp + 916], eax
	jmp .L135286
.L1351a9:
	mov r14, qword ptr [rsp + 32]
	.byte 0x66,0x90
.L1351b0:
	mov r10d, edx
	mov r12d, eax
	inc edx
	movzx r8d, byte ptr [r10 + r14 + 18]
	movzx r9d, byte ptr [r10 + r11]
	add r9d, r8d
	shlx r8d, r9d, ecx
	sub r12d, r8d
	mov dword ptr [rsp + 4*r10 + 832], r12d
	movzx r8d, byte ptr [r15 + r10]
	add esi, r8d
	cmp esi, 36
	jb .L1351b0
.L1351e3:
	movzx r12d, byte ptr [rbx + r13 + 15]
	movzx r8d, byte ptr [rbx + r13 + 14]
	movzx r9d, byte ptr [rbx + r13 + 13]
	mov r13, r15
	shl r9d, 3
	shl r8d, 3
	shl r12d, 3
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L135210:
	mov r10d, edx
	mov ebx, eax
	mov r15d, eax
	movzx r11d, byte ptr [r10 + r14 + 18]
	shlx r11d, r11d, ecx
	add r11d, r9d
	sub ebx, r11d
	lea r11d, [rdx + 1]
	mov dword ptr [rsp + 4*r10 + 832], ebx
	movzx ebx, byte ptr [r11 + r14 + 18]
	shlx ebx, ebx, ecx
	add ebx, r8d
	sub r15d, ebx
	mov dword ptr [rsp + 4*r11 + 832], r15d
	lea r11d, [rdx + 2]
	mov r15d, eax
	add edx, 3
	movzx ebx, byte ptr [r11 + r14 + 18]
	shlx ebx, ebx, ecx
	add ebx, r12d
	sub r15d, ebx
	mov dword ptr [rsp + 4*r11 + 832], r15d
	movzx r10d, byte ptr [r13 + r10]
	lea r10d, [r10 + 2*r10]
	add esi, r10d
	cmp esi, 576
	jb .L135210
.L135286:
	vmovdqa xmm0, xmmword ptr [rsp + 80]
	mov ebx, dword ptr [rsp + 48]
	mov esi, ebx
	vmovdqa xmmword ptr [rsp + 272], xmm0
	vzeroupper
	.byte 0x67,0xe8,0xbc,0xce,0xff,0xff
	movzx eax, word ptr [rsp + 282]
	mov r15d, 31
	lea rdi, [rsp + 272]
	sub r15d, eax
	and r15d, -8
	add r15d, eax
	cmp r15d, ebx
	cmovge r15d, ebx
	mov esi, r15d
	.byte 0x67,0xe8,0xcc,0xce,0xff,0xff
	mov rsi, qword ptr [rsp + 56]
	mov rcx, qword ptr [rsp + 72]
	lea rdi, [rip + mp3_pointer_a3a7e0]
	movzx ecx, byte ptr [rsi + rcx + 10]
	mov edx, ecx
	shl edx, 4
	mov r13, qword ptr [rdi + rdx]
	test r13, r13
	je .L13901c
	mov rdx, qword ptr [rsp + 312]
	mov rdi, qword ptr [rsp + 16]
	mov r11d, ebx
	xor r10d, r10d
	sub r11d, r15d
	lea rdx, [rdx + 8*rdx]
	shl rdx, 8
	lea r8, [rsp + rdx + 3168]
	movzx edx, byte ptr [rdi]
	inc rdi
	mov qword ptr [rsp + 112], r8
	mov qword ptr [rsp + 16], rdi
	lea rdx, [r8 + 4*rdx]
	mov qword ptr [rsp + 64], rdx
	mov edx, dword ptr [rsp + 832]
	mov qword ptr [rsp + 24], rdx
	test ebx, ebx
	jle .L135d2a
	mov rdi, qword ptr [rsp + 72]
	mov r12d, 769
	mov ebx, 1
	movzx edx, word ptr [rsi + rdi + 2]
	test dx, dx
	je .L135d1e
	lea r14, [rip + mp3_pointer_a3a7e0]
	shl ecx, 4
	movzx r8d, dx
	movzx edx, byte ptr [rsi + rdi + 16]
	xor r10d, r10d
	movzx r9d, word ptr [r14 + rcx + 8]
	movzx ecx, word ptr [r14 + rcx + 10]
	inc edx
	mov dword ptr [rsp + 296], edx
	lea rdx, [rsp + 836]
	mov qword ptr [rsp + 176], rdx
	mov qword ptr [rsp + 136], r9
	mov dword ptr [rsp + 216], ecx
	lea rcx, [rsi + rdi + 17]
	mov r9, qword ptr [rsp + 112]
	mov qword ptr [rsp + 528], rcx
	xor ecx, ecx
	mov qword ptr [rsp + 40], rcx
	xor ecx, ecx
	mov qword ptr [rsp + 336], rcx
	xor ecx, ecx
	mov qword ptr [rsp + 48], rcx
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1353f0:
	cmp r9, qword ptr [rsp + 64]
	je .L135608
	mov dword ptr [rsp + 168], r8d
	mov qword ptr [rsp + 192], r9
	cmp r15d, 20
	jg .L135468
.L135411:
	mov r14d, 31
	lea rdi, [rsp + 272]
	mov r12, r11
	mov rbx, r10
	sub r14d, r15d
	and r14d, -8
	cmp r11d, r14d
	cmovb r14d, r11d
	shlx rax, rax, r14
	mov esi, r14d
	mov qword ptr [rsp + 128], rax
	.byte 0x67,0xe8,0x57,0xcd,0xff,0xff
	or rax, qword ptr [rsp + 128]
	mov r11, r12
	mov r10, rbx
	mov r12d, 769
	mov ebx, 1
	add r15d, r14d
	sub r11d, r14d
.L135468:
	lea ecx, [r15 - 21]
	mov esi, dword ptr [rsp + 216]
	mov edx, 0
	mov r8, qword ptr [rsp + 136]
	neg ecx
	cmp r15d, 21
	cmovge ecx, edx
	mov edx, 21
	cmovle r15d, edx
	shlx rax, rax, rcx
	mov edx, r15d
	sub edx, esi
	shrx rdx, rax, rdx
	bzhi edx, edx, esi
	test byte ptr [r13 + 2*rdx], 1
	lea r14, [r13 + 2*rdx]
	jne .L1354ee
	mov edx, esi
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1354c0:
	movzx esi, word ptr [r14]
	sub r15d, edx
	mov edi, r15d
	bextr edx, esi, r12d
	shr esi, 4
	sub edi, edx
	shrx rdi, rax, rdi
	bzhi edi, edi, edx
	add rdi, rsi
	test byte ptr [r13 + 2*rdi], 1
	lea r14, [r13 + 2*rdi]
	je .L1354c0
.L1354ee:
	add r10d, ecx
	movzx ecx, word ptr [r14]
	mov r9d, 568
	bextr edx, ecx, r12d
	sub r15d, edx
	cmp r15d, r10d
	jl .L139022
	mov edx, 1028
	bextr edx, ecx, edx
	test r8d, r8d
	je .L135627
	movzx esi, dx
	test si, si
	je .L135ab0
	cmp esi, 15
	jne .L135654
	lea ecx, [r8 + 2]
	cmp r15d, ecx
	jae .L1355a4
	cmp r11d, 16
	mov ebx, 16
	lea rdi, [rsp + 272]
	mov qword ptr [rsp + 128], r11
	mov r12, r10
	cmovl ebx, r11d
	shlx rax, rax, rbx
	mov esi, ebx
	mov qword ptr [rsp + 208], rax
	.byte 0x67,0xe8,0x2e,0xcc,0xff,0xff
	mov r11, qword ptr [rsp + 128]
	or rax, qword ptr [rsp + 208]
	mov r8, qword ptr [rsp + 136]
	mov r10, r12
	mov r9d, 568
	mov r12d, 769
	add r15d, ebx
	sub r11d, ebx
	mov ebx, 1
.L1355a4:
	mov ecx, r15d
	sub ecx, r10d
	cmp ecx, r8d
	jb .L139022
	mov rsi, qword ptr [rsp + 24]
	sub r15d, r8d
	shrx rcx, rax, r15
	bzhi ecx, ecx, r8d
	lea edx, [rsi + 3]
	test esi, esi
	cmovns edx, esi
	lea rsi, [rip + mp3_data_3486d60]
	mov edi, dword ptr [rsi + 8*rcx + 120]
	mov r8d, edx
	sar r8d, 2
	mov esi, edi
	shr edi, 27
	and esi, 134217727
	add edi, r8d
	js .L1357f2
	cmp edi, 5
	shlx ecx, esi, edi
	mov edi, 2147483647
	cmovae ecx, edi
	jmp .L135814
.L135608:
	mov rcx, qword ptr [rsp + 16]
	mov edx, dword ptr [rsp + 296]
	movzx ecx, byte ptr [rcx]
	dec edx
	je .L135675
	mov dword ptr [rsp + 296], edx
	jmp .L1356db
.L135627:
	xor ecx, ecx
	test dx, dx
	je .L13566e
	mov rsi, qword ptr [rsp + 40]
	bt esi, edx
	jae .L135739
	movzx edx, dx
	mov edi, dword ptr [rsp + 4*rdx + 400]
	cmp r15d, r10d
	jg .L1358e4
	jmp .L139022
.L135654:
	mov rcx, qword ptr [rsp + 40]
	bt ecx, edx
	jae .L13579b
	mov ecx, dword ptr [rsp + 4*rdx + 400]
	jmp .L135a92
.L13566e:
	xor edx, edx
	jmp .L1358f9
.L135675:
	mov rsi, qword ptr [rsp + 336]
	xor edx, edx
	test esi, esi
	jne .L135690
	mov rdx, qword ptr [rsp + 528]
	movzx edx, byte ptr [rdx]
	inc edx
.L135690:
	mov dword ptr [rsp + 296], edx
	mov rdx, qword ptr [rsp + 32]
	inc esi
	mov qword ptr [rsp + 336], rsi
	movzx edx, byte ptr [rsi + rdx + 10]
	lea rsi, [rip + mp3_pointer_a3a7e0]
	shl edx, 4
	mov r13, qword ptr [rsi + rdx]
	test r13, r13
	je .L13901c
	movzx edi, word ptr [rsi + rdx + 8]
	movzx edx, word ptr [rsi + rdx + 10]
	mov qword ptr [rsp + 136], rdi
	mov dword ptr [rsp + 216], edx
.L1356db:
	mov rsi, qword ptr [rsp + 176]
	lea rcx, [r9 + 4*rcx]
	inc qword ptr [rsp + 16]
	mov rdi, qword ptr [rsp + 40]
	mov edx, 0
	mov qword ptr [rsp + 64], rcx
	mov ecx, dword ptr [rsi]
	cmp dword ptr [rsp + 24], ecx
	mov qword ptr [rsp + 24], rcx
	cmovne edi, edx
	add rsi, 4
	mov qword ptr [rsp + 40], rdi
	mov qword ptr [rsp + 176], rsi
	mov dword ptr [rsp + 168], r8d
	mov qword ptr [rsp + 192], r9
	cmp r15d, 20
	jle .L135411
	jmp .L135468
.L135739:
	mov rsi, qword ptr [rsp + 24]
	lea r9, [rip + mp3_data_3486d60]
	mov qword ptr [rsp + 208], r10
	mov qword ptr [rsp + 128], r11
	lea r8d, [rsi + 3]
	test esi, esi
	cmovns r8d, esi
	movzx esi, dx
	mov r10d, dword ptr [r9 + 8*rsi]
	mov edi, r8d
	sar edi, 2
	mov r9d, r10d
	shr r10d, 27
	and r9d, 134217727
	add r10d, edi
	js .L13585a
	cmp r10d, 5
	shlx edi, r9d, r10d
	mov r10d, 2147483647
	cmovae edi, r10d
	jmp .L13587d
.L13579b:
	mov rcx, qword ptr [rsp + 24]
	movzx esi, dx
	lea r8, [rip + mp3_data_3486d60]
	mov qword ptr [rsp + 208], r10
	mov r9d, dword ptr [r8 + 8*rsi]
	lea edi, [rcx + 3]
	test ecx, ecx
	cmovns edi, ecx
	mov r8d, r9d
	shr r9d, 27
	mov ecx, edi
	and r8d, 134217727
	sar ecx, 2
	add r9d, ecx
	js .L135a13
	cmp r9d, 5
	shlx ecx, r8d, r9d
	mov r9d, 2147483647
	cmovae ecx, r9d
	jmp .L135a36
.L1357f2:
	mov r8d, edi
	xor ecx, ecx
	neg r8d
	cmp r8d, 31
	ja .L135814
	not dil
	mov ecx, 1
	shlx rcx, rcx, rdi
	add esi, ecx
	sarx ecx, esi, r8d
.L135814:
	and edx, -4
	mov rsi, qword ptr [rsp + 24]
	sub esi, edx
	je .L13584d
	movsxd rdx, ecx
	add esi, 3
	lea rcx, [rip + mp3_data_3486d40]
	mov r8, qword ptr [rsp + 136]
	movsxd rcx, dword ptr [rcx + 4*rsi]
	imul rcx, rdx
	add rcx, 134217728
	shr rcx, 28
	jmp .L135a92
.L13584d:
	mov r8, qword ptr [rsp + 136]
	jmp .L135a92
.L13585a:
	mov r11d, r10d
	xor edi, edi
	neg r11d
	cmp r11d, 31
	ja .L13587d
	not r10b
	mov edi, 1
	shlx rdi, rdi, r10
	add r9d, edi
	sarx edi, r9d, r11d
.L13587d:
	and r8d, -4
	mov r9, qword ptr [rsp + 24]
	sub r9d, r8d
	je .L1358ac
	movsxd r8, edi
	add r9d, 3
	lea rdi, [rip + mp3_data_3486d40]
	movsxd rdi, dword ptr [rdi + 4*r9]
	imul rdi, r8
	add rdi, 134217728
	shr rdi, 28
.L1358ac:
	mov r8, qword ptr [rsp + 40]
	mov r11, qword ptr [rsp + 128]
	mov r10, qword ptr [rsp + 208]
	shlx edx, ebx, edx
	mov r9d, 568
	mov dword ptr [rsp + 4*rsi + 400], edi
	or r8d, edx
	mov qword ptr [rsp + 40], r8
	cmp r15d, r10d
	jle .L139022
.L1358e4:
	dec r15d
	shlx edx, ebx, r15d
	movsxd rsi, edx
	mov edx, edi
	neg edx
	test rax, rsi
	cmove edx, edi
.L1358f9:
	mov rsi, qword ptr [rsp + 112]
	mov rdi, qword ptr [rsp + 48]
	mov dword ptr [rsi + rdi], edx
	movzx edx, byte ptr [r14 + 1]
	and edx, 15
	je .L135cdc
	mov rcx, qword ptr [rsp + 40]
	bt ecx, edx
	jae .L135933
	mov esi, dword ptr [rsp + 4*rdx + 400]
	cmp r15d, r10d
	jg .L1359f9
	jmp .L139022
.L135933:
	mov rcx, qword ptr [rsp + 24]
	lea r8, [rip + mp3_data_3486d60]
	mov r14, r10
	lea edi, [rcx + 3]
	test ecx, ecx
	cmovns edi, ecx
	movzx ecx, dx
	mov r9d, dword ptr [r8 + 8*rcx]
	mov esi, edi
	sar esi, 2
	mov r8d, r9d
	shr r9d, 27
	and r8d, 134217727
	add r9d, esi
	js .L13597e
	cmp r9d, 5
	shlx esi, r8d, r9d
	mov r9d, 2147483647
	cmovae esi, r9d
	jmp .L1359a1
.L13597e:
	mov r10d, r9d
	xor esi, esi
	neg r10d
	cmp r10d, 31
	ja .L1359a1
	not r9b
	mov esi, 1
	shlx rsi, rsi, r9
	add r8d, esi
	sarx esi, r8d, r10d
.L1359a1:
	and edi, -4
	mov r8, qword ptr [rsp + 24]
	mov r10, r14
	sub r8d, edi
	je .L1359d2
	movsxd rdi, esi
	add r8d, 3
	lea rsi, [rip + mp3_data_3486d40]
	movsxd rsi, dword ptr [rsi + 4*r8]
	imul rsi, rdi
	add rsi, 134217728
	shr rsi, 28
.L1359d2:
	mov rdi, qword ptr [rsp + 40]
	shlx edx, ebx, edx
	mov r9d, 568
	mov dword ptr [rsp + 4*rcx + 400], esi
	or edi, edx
	mov qword ptr [rsp + 40], rdi
	cmp r15d, r10d
	jle .L139022
.L1359f9:
	dec r15d
	shlx ecx, ebx, r15d
	movsxd rdx, ecx
	mov ecx, esi
	neg ecx
	test rax, rdx
	cmove ecx, esi
	jmp .L135cdc
.L135a13:
	mov r10d, r9d
	xor ecx, ecx
	neg r10d
	cmp r10d, 31
	ja .L135a36
	not r9b
	mov ecx, 1
	shlx rcx, rcx, r9
	add r8d, ecx
	sarx ecx, r8d, r10d
.L135a36:
	mov r10, qword ptr [rsp + 208]
	and edi, -4
	mov r8, qword ptr [rsp + 24]
	sub r8d, edi
	je .L135a6c
	movsxd rdi, ecx
	add r8d, 3
	lea rcx, [rip + mp3_data_3486d40]
	movsxd rcx, dword ptr [rcx + 4*r8]
	imul rcx, rdi
	add rcx, 134217728
	shr rcx, 28
.L135a6c:
	mov rdi, qword ptr [rsp + 40]
	mov r8, qword ptr [rsp + 136]
	shlx edx, ebx, edx
	mov r9d, 568
	mov dword ptr [rsp + 4*rsi + 400], ecx
	or edi, edx
	mov qword ptr [rsp + 40], rdi
.L135a92:
	cmp r15d, r10d
	jle .L139022
	dec r15d
	mov esi, ecx
	shlx edx, ebx, r15d
	neg esi
	movsxd rdx, edx
	test rax, rdx
	cmove esi, ecx
.L135ab0:
	mov rcx, qword ptr [rsp + 112]
	mov rdx, qword ptr [rsp + 48]
	mov dword ptr [rcx + rdx], esi
	movzx ecx, byte ptr [r14 + 1]
	and ecx, 15
	je .L135cdc
	cmp ecx, 15
	jne .L135b98
	cmp r15d, r8d
	ja .L135b38
	cmp r11d, 16
	mov r14d, 16
	lea rdi, [rsp + 272]
	mov r12, r11
	mov rbx, r10
	cmovl r14d, r11d
	shlx rax, rax, r14
	mov esi, r14d
	mov qword ptr [rsp + 128], rax
	.byte 0x67,0xe8,0x95,0xc6,0xff,0xff
	or rax, qword ptr [rsp + 128]
	mov r8, qword ptr [rsp + 136]
	mov r11, r12
	mov r10, rbx
	mov r9d, 568
	mov r12d, 769
	mov ebx, 1
	add r15d, r14d
	sub r11d, r14d
.L135b38:
	mov ecx, r15d
	sub ecx, r10d
	cmp ecx, r8d
	jb .L139022
	mov rsi, qword ptr [rsp + 24]
	sub r15d, r8d
	shrx rcx, rax, r15
	bzhi edx, ecx, r8d
	lea ecx, [rsi + 3]
	test esi, esi
	cmovns ecx, esi
	lea rsi, [rip + mp3_data_3486d60]
	mov edi, dword ptr [rsi + 8*rdx + 120]
	mov r8d, ecx
	sar r8d, 2
	mov esi, edi
	shr edi, 27
	and esi, 134217727
	add edi, r8d
	js .L135bf8
	cmp edi, 5
	shlx edx, esi, edi
	mov edi, 2147483647
	cmovae edx, edi
	jmp .L135c1a
.L135b98:
	mov rdx, qword ptr [rsp + 40]
	bt edx, ecx
	jae .L135bae
	mov edx, dword ptr [rsp + 4*rcx + 400]
	jmp .L135cbe
.L135bae:
	mov rdx, qword ptr [rsp + 24]
	mov esi, ecx
	lea r8, [rip + mp3_data_3486d60]
	mov r14, r10
	mov r9d, dword ptr [r8 + 8*rsi]
	lea edi, [rdx + 3]
	test edx, edx
	cmovns edi, edx
	mov r8d, r9d
	shr r9d, 27
	mov edx, edi
	and r8d, 134217727
	sar edx, 2
	add r9d, edx
	js .L135c4c
	cmp r9d, 5
	shlx edx, r8d, r9d
	mov r9d, 2147483647
	cmovae edx, r9d
	jmp .L135c6f
.L135bf8:
	mov r8d, edi
	xor edx, edx
	neg r8d
	cmp r8d, 31
	ja .L135c1a
	not dil
	mov edx, 1
	shlx rdx, rdx, rdi
	add esi, edx
	sarx edx, esi, r8d
.L135c1a:
	and ecx, -4
	mov rsi, qword ptr [rsp + 24]
	sub esi, ecx
	je .L135cbe
	movsxd rcx, edx
	add esi, 3
	lea rdx, [rip + mp3_data_3486d40]
	movsxd rdx, dword ptr [rdx + 4*rsi]
	imul rdx, rcx
	add rdx, 134217728
	shr rdx, 28
	jmp .L135cbe
.L135c4c:
	mov r10d, r9d
	xor edx, edx
	neg r10d
	cmp r10d, 31
	ja .L135c6f
	not r9b
	mov edx, 1
	shlx rdx, rdx, r9
	add r8d, edx
	sarx edx, r8d, r10d
.L135c6f:
	and edi, -4
	mov r8, qword ptr [rsp + 24]
	mov r10, r14
	sub r8d, edi
	je .L135ca0
	movsxd rdi, edx
	add r8d, 3
	lea rdx, [rip + mp3_data_3486d40]
	movsxd rdx, dword ptr [rdx + 4*r8]
	imul rdx, rdi
	add rdx, 134217728
	shr rdx, 28
.L135ca0:
	mov rdi, qword ptr [rsp + 40]
	shlx ecx, ebx, ecx
	mov r9d, 568
	mov dword ptr [rsp + 4*rsi + 400], edx
	or edi, ecx
	mov qword ptr [rsp + 40], rdi
.L135cbe:
	cmp r15d, r10d
	jle .L139022
	dec r15d
	shlx ecx, ebx, r15d
	movsxd rsi, ecx
	mov ecx, edx
	neg ecx
	test rax, rsi
	cmove ecx, edx
.L135cdc:
	mov rdx, qword ptr [rsp + 192]
	mov r8d, dword ptr [rsp + 168]
	mov dword ptr [rdx + 4], ecx
	mov rdx, qword ptr [rsp + 48]
	dec r8d
	lea rsi, [rdx + 8]
	test r8d, r8d
	je .L135d47
	mov rcx, qword ptr [rsp + 112]
	mov qword ptr [rsp + 48], rsi
	lea r9, [rcx + rdx + 8]
	lea edx, [r15 + r11]
	cmp edx, r10d
	jg .L1353f0
	jmp .L135d47
.L135d1e:
	lea rcx, [rsp + 836]
	xor esi, esi
	jmp .L135d3f
.L135d2a:
	lea rcx, [rsp + 836]
	xor esi, esi
	mov r12d, 769
	mov ebx, 1
.L135d3f:
	mov qword ptr [rsp + 176], rcx
.L135d47:
	mov r8, rsi
	mov rsi, qword ptr [rsp + 24]
	lea ecx, [rsi + 3]
	test esi, esi
	cmovns ecx, esi
	mov edx, ecx
	sar edx, 2
	cmp esi, -12
	jg .L135d9e
	mov r13, qword ptr [rsp + 176]
	mov esi, 4294967294
	xor edi, edi
	sub esi, edx
	mov qword ptr [rsp + 48], rdi
	cmp esi, 31
	ja .L135dc3
	mov dil, -3
	sub dil, dl
	mov edx, 1
	shlx rdx, rdx, rdi
	add edx, 67108864
	sarx edx, edx, esi
	mov qword ptr [rsp + 48], rdx
	jmp .L135dc3
.L135d9e:
	mov r13, qword ptr [rsp + 176]
	add edx, 2
	mov esi, 67108864
	mov edi, 2147483647
	cmp edx, 5
	shlx esi, esi, edx
	cmovae esi, edi
	mov qword ptr [rsp + 48], rsi
.L135dc3:
	and ecx, -4
	mov rdx, qword ptr [rsp + 24]
	sub edx, ecx
	je .L135df6
	add edx, 3
	lea rsi, [rip + mp3_data_3486d40]
	movsxd rcx, dword ptr [rsp + 48]
	movsxd rdx, dword ptr [rsi + 4*rdx]
	imul rdx, rcx
	add rdx, 134217728
	shr rdx, 28
	mov qword ptr [rsp + 48], rdx
.L135df6:
	lea ecx, [r15 + r11]
	cmp ecx, r10d
	jle .L136281
	cmp r8, 2288
	ja .L136281
	mov rcx, qword ptr [rsp + 56]
	mov rdx, qword ptr [rsp + 72]
	lea rcx, [rcx + rdx + 8]
	lea rdx, [rip + mp3_pointer_a3a7d0]
	movzx ecx, byte ptr [rcx]
	and ecx, 1
	mov rcx, qword ptr [rdx + 8*rcx]
	mov qword ptr [rsp + 168], rcx
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L135e40:
	mov qword ptr [rsp + 40], r8
	cmp r15d, 9
	jg .L135ea2
	cmp r11d, 16
	mov r14d, 16
	lea rdi, [rsp + 272]
	mov rbx, r13
	mov r12, r11
	mov r13, r10
	cmovl r14d, r11d
	shlx rax, rax, r14
	mov esi, r14d
	mov qword ptr [rsp + 192], rax
	.byte 0x67,0xe8,0x20,0xc3,0xff,0xff
	or rax, qword ptr [rsp + 192]
	mov r11, r12
	mov r10, r13
	mov r13, rbx
	mov r12d, 769
	mov ebx, 1
	add r15d, r14d
	sub r11d, r14d
.L135ea2:
	lea esi, [r15 - 10]
	mov ecx, 0
	mov edi, r15d
	mov edx, 10
	mov r8, qword ptr [rsp + 168]
	neg esi
	cmp r15d, 10
	cmovge esi, ecx
	cmovle edi, edx
	shlx rax, rax, rsi
	lea r15d, [rdi - 4]
	shrx rdx, rax, r15
	and edx, 15
	lea rcx, [r8 + 2*rdx]
	movzx edx, byte ptr [r8 + 2*rdx]
	test dl, 1
	jne .L135f10
	movzx edx, word ptr [rcx]
	mov edi, r15d
	bextr ecx, edx, r12d
	shr edx, 4
	sub edi, ecx
	shrx rdi, rax, rdi
	bzhi ecx, edi, ecx
	lea rdi, [r8 + 2*rcx]
	lea rcx, [rdi + 2*rdx]
	movzx edx, byte ptr [rdi + 2*rdx]
	jmp .L135f13
	.byte 0x66,0x90
.L135f10:
	mov r15d, edi
.L135f13:
	add r10d, esi
	mov esi, r15d
	mov edi, edx
	mov r8d, edx
	mov r9d, edx
	shr dil
	shr r8b, 5
	mov r14, r10
	sub esi, r10d
	movzx r10d, dl
	shr r9b, 7
	and dil, 7
	and r8b, 1
	bt r10d, 4
	adc r9b, dil
	bt r10d, 6
	adc r9b, r8b
	movzx r8d, r9b
	cmp esi, r8d
	jl .L136292
	mov rsi, qword ptr [rsp + 152]
	mov r9, qword ptr [rsp + 40]
	add rsi, r9
	cmp rsi, qword ptr [rsp + 64]
	je .L135f7a
	mov r10, r14
	jmp .L13607a
.L135f7a:
	mov r8d, dword ptr [r13]
	cmp dword ptr [rsp + 24], r8d
	je .L13604f
	lea r9d, [r8 + 3]
	test r8d, r8d
	mov qword ptr [rsp + 128], r11
	cmovns r9d, r8d
	mov r10d, r9d
	sar r10d, 2
	cmp r8d, -12
	jg .L135fec
	mov r11d, 4294967294
	xor ebx, ebx
	mov qword ptr [rsp + 48], rbx
	sub r11d, r10d
	mov ebx, 1
	cmp r11d, 31
	ja .L13600e
	mov bl, -3
	sub bl, r10b
	mov r10d, 1
	shlx r10, r10, rbx
	mov ebx, 1
	add r10d, 67108864
	sarx r10d, r10d, r11d
	mov qword ptr [rsp + 48], r10
	jmp .L13600e
.L135fec:
	add r10d, 2
	mov r11d, 67108864
	cmp r10d, 5
	shlx r11d, r11d, r10d
	mov r10d, 2147483647
	cmovae r11d, r10d
	mov qword ptr [rsp + 48], r11
.L13600e:
	and r9d, -4
	mov r10d, r8d
	sub r10d, r9d
	je .L136042
	add r10d, 3
	lea r11, [rip + mp3_data_3486d40]
	movsxd r9, dword ptr [rsp + 48]
	movsxd r10, dword ptr [r11 + 4*r10]
	imul r10, r9
	add r10, 134217728
	shr r10, 28
	mov qword ptr [rsp + 48], r10
.L136042:
	mov r11, qword ptr [rsp + 128]
	mov qword ptr [rsp + 24], r8
.L13604f:
	mov r9, qword ptr [rsp + 16]
	mov r10, qword ptr [rsp + 64]
	add r13, 4
	movzx r8d, byte ptr [r9]
	inc r9
	mov qword ptr [rsp + 16], r9
	lea r9, [r10 + 4*r8]
	mov r10, r14
	mov qword ptr [rsp + 64], r9
	mov r9, qword ptr [rsp + 40]
.L13607a:
	movzx edi, dil
	sub r15d, edi
	xor edi, edi
	test dl, 16
	jne .L1360c0
	xor edx, edx
	mov dword ptr [rsi], edx
	test byte ptr [rcx], 32
	je .L1360e1
.L136091:
	mov rsi, qword ptr [rsp + 48]
	dec r15d
	mov ebx, 1
	shlx edx, ebx, r15d
	movsxd rdx, edx
	mov edi, esi
	neg edi
	test rax, rdx
	cmove edi, esi
	jmp .L1360e6
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1360c0:
	dec r15d
	shlx edx, ebx, r15d
	mov rbx, qword ptr [rsp + 48]
	movsxd r8, edx
	mov edx, ebx
	neg edx
	test rax, r8
	cmove edx, ebx
	mov dword ptr [rsi], edx
	test byte ptr [rcx], 32
	jne .L136091
.L1360e1:
	mov ebx, 1
.L1360e6:
	mov rdx, qword ptr [rsp + 152]
	mov dword ptr [rdx + r9 + 4], edi
	lea rdx, [rdx + r9 + 8]
	cmp rdx, qword ptr [rsp + 64]
	je .L13613b
	xor esi, esi
	test byte ptr [rcx], 64
	jne .L13622b
.L13610a:
	xor edi, edi
	mov dword ptr [rdx], edi
	cmp byte ptr [rcx], 0
	jns .L136250
.L136117:
	mov rdx, qword ptr [rsp + 48]
	dec r15d
	mov ebx, 1
	shlx ecx, ebx, r15d
	movsxd rcx, ecx
	mov esi, edx
	neg esi
	test rax, rcx
	cmove esi, edx
	jmp .L136255
.L13613b:
	mov esi, dword ptr [r13]
	cmp dword ptr [rsp + 24], esi
	je .L1361fe
	lea edi, [rsi + 3]
	test esi, esi
	cmovns edi, esi
	mov r8d, edi
	sar r8d, 2
	cmp esi, -12
	jg .L13619f
	mov r9d, 4294967294
	xor ebx, ebx
	mov qword ptr [rsp + 48], rbx
	sub r9d, r8d
	mov ebx, 1
	cmp r9d, 31
	ja .L1361c1
	mov r10b, -3
	sub r10b, r8b
	mov r8d, 1
	shlx r8, r8, r10
	mov r10, r14
	add r8d, 67108864
	sarx r8d, r8d, r9d
	mov qword ptr [rsp + 48], r8
	jmp .L1361c1
.L13619f:
	add r8d, 2
	mov r9d, 67108864
	mov r14d, 2147483647
	cmp r8d, 5
	shlx r9d, r9d, r8d
	cmovae r9d, r14d
	mov qword ptr [rsp + 48], r9
.L1361c1:
	and edi, -4
	mov r8d, esi
	sub r8d, edi
	je .L1361f4
	add r8d, 3
	lea r9, [rip + mp3_data_3486d40]
	movsxd rdi, dword ptr [rsp + 48]
	movsxd r8, dword ptr [r9 + 4*r8]
	imul r8, rdi
	add r8, 134217728
	shr r8, 28
	mov qword ptr [rsp + 48], r8
.L1361f4:
	mov r9, qword ptr [rsp + 40]
	mov qword ptr [rsp + 24], rsi
.L1361fe:
	mov rdi, qword ptr [rsp + 16]
	mov r8, qword ptr [rsp + 64]
	add r13, 4
	movzx esi, byte ptr [rdi]
	inc rdi
	mov qword ptr [rsp + 16], rdi
	lea rdi, [r8 + 4*rsi]
	mov qword ptr [rsp + 64], rdi
	xor esi, esi
	test byte ptr [rcx], 64
	je .L13610a
.L13622b:
	dec r15d
	shlx edi, ebx, r15d
	mov rbx, qword ptr [rsp + 48]
	movsxd r8, edi
	mov edi, ebx
	neg edi
	test rax, r8
	cmove edi, ebx
	mov dword ptr [rdx], edi
	cmp byte ptr [rcx], 0
	js .L136117
.L136250:
	mov ebx, 1
.L136255:
	mov rcx, qword ptr [rsp + 152]
	lea edx, [r15 + r11]
	mov dword ptr [rcx + r9 + 12], esi
	lea rcx, [r9 + 16]
	cmp edx, r10d
	jle .L136284
	mov r8, rcx
	cmp r9, 2273
	jb .L135e40
	jmp .L136284
.L136281:
	mov rcx, r8
.L136284:
	mov rdx, rcx
	cmp rcx, 2303
	ja .L1362c5
	jmp .L136297
.L136292:
	mov rdx, qword ptr [rsp + 40]
.L136297:
	mov rdi, qword ptr [rsp + 112]
	mov eax, 2296
	add rdi, rdx
	sub rax, rdx
	mov edx, 0
	cmovae rdx, rax
	xor esi, esi
	add edx, 7
	and edx, 8184
	add rdx, 8
	call qword ptr [rip + memset_ptr]
.L1362c5:
	vmovdqa ymm11, ymmword ptr [rsp + 352]
	vmovdqa ymm7, ymmword ptr [rip + mp3_block_aea8c0]
	vmovdqa ymm8, ymmword ptr [rip + mp3_block_aebc40]
	vmovdqa ymm6, ymmword ptr [rip + mp3_block_aed1c0]
	mov rdi, qword ptr [rsp + 312]
	mov rdx, qword ptr [rsp + 224]
	mov rax, qword ptr [rsp + 344]
	add qword ptr [rsp + 152], 2304
	mov rbx, qword ptr [rsp + 56]
	mov r12, qword ptr [rsp + 120]
	inc rdi
	add rdx, 58
	add rax, 58
	cmp rdi, qword ptr [rsp + 320]
	jne .L133ea9
	jmp .L136377
.L13632f:
	lea rbx, [rip + mad_bit_read]
	lea rdi, [rsp + 80]
	mov esi, r12d
	call rbx
	mov rcx, qword ptr [rsp + 56]
	mov r15, qword ptr [rsp + 16]
	mov r9d, 564
	mov byte ptr [rcx + r13 + 37], al
	mov rcx, qword ptr [rsp + 32]
	cmp r14d, r12d
	jb .L134b25
	lea rdi, [rsp + 80]
	mov esi, r12d
	call rbx
	mov rbx, qword ptr [rsp + 56]
	jmp .L134e1d
.L136377:
	cmp dword ptr [r12 + 4], 2
	jne .L136415
	mov ecx, dword ptr [r12 + 8]
	test ecx, ecx
	je .L136415
	movzx esi, byte ptr [rbx + 9]
	cmp sil, byte ptr [rbx + 67]
	jne .L1390b0
	movzx edi, byte ptr [rbx + 66]
	movzx eax, byte ptr [rbx + 8]
	xor al, dil
	test al, 8
	jne .L1390b0
	vmovd xmm0, ecx
	mov rax, qword ptr [rsp + 464]
	vpbroadcastw ymm0, xmm0
	vmovdqu ymmword ptr [rsp + 832], ymm0
	vmovdqu ymmword ptr [rsp + 864], ymm0
	vmovq qword ptr [rsp + 896], xmm0
	mov word ptr [rsp + 904], cx
	mov word ptr [rsp + 906], cx
	mov word ptr [rsp + 908], cx
	test cl, 1
	jne .L138584
.L1363fe:
	vmovdqa ymm0, ymmword ptr [rsp + 3136]
	test cl, 2
	jne .L13862b
.L136410:
	mov rbx, qword ptr [rsp + 56]
.L136415:
	mov rcx, qword ptr [rsp + 512]
	lea rdx, [rsp + 3168]
	mov qword ptr [rsp + 216], rdx
	mov qword ptr [rsp + 64], rdx
	lea rax, [rcx + rcx]
	shl rcx, 8
	lea rax, [rax + 8*rax]
	lea r13, [rcx + 8*rcx]
	mov rcx, qword ptr [rsp + 504]
	mov qword ptr [rsp + 296], rax
	mov rax, qword ptr [rsp + 496]
	mov qword ptr [rsp + 72], rcx
	lea rcx, [rsp + 3312]
	add rax, r13
	add r13, qword ptr [rsp + 488]
	mov qword ptr [rsp + 176], rcx
	lea rcx, [rsp + 3484]
	mov qword ptr [rsp + 24], rax
	mov eax, 68
	mov qword ptr [rsp + 128], rcx
	xor ecx, ecx
	mov qword ptr [rsp + 192], rax
	xor eax, eax
	mov qword ptr [rsp + 136], rax
	jmp .L13651e
.L1364aa:
	mov rcx, qword ptr [rsp + 48]
	add qword ptr [rsp + 64], 2304
	add qword ptr [rsp + 128], 2304
	add qword ptr [rsp + 176], 2304
	add qword ptr [rsp + 216], 2304
	add qword ptr [rsp + 72], -2304
	add qword ptr [rsp + 24], 4608
	add qword ptr [rsp + 136], 2304
	add qword ptr [rsp + 192], 2304
	add r13, 4608
	inc rcx
	cmp rcx, qword ptr [rsp + 320]
	je .L138541
.L13651e:
	mov rax, rcx
	mov qword ptr [rsp + 48], rcx
	shl rax, 8
	lea rdx, [rax + 8*rax]
	imul rax, rcx, 58
	mov qword ptr [rsp + 112], rdx
	lea rdx, [rsp + rdx + 3168]
	mov qword ptr [rsp + 40], rdx
	movzx edx, byte ptr [rbx + rax + 9]
	mov qword ptr [rsp + 152], rax
	mov eax, 576
	mov byte ptr [rsp + 16], dl
	cmp dl, 2
	jne .L1366db
	mov rax, qword ptr [rsp + 8*rcx + 464]
	mov rcx, qword ptr [rsp + 56]
	mov rdx, qword ptr [rsp + 152]
	movzx ebx, byte ptr [rcx + rdx + 8]
	xor ecx, ecx
	test bl, 8
	jne .L136588
	xor edi, edi
	jmp .L1365a2
.L136588:
	xor edx, edx
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L136590:
	movzx esi, byte ptr [rax]
	inc rax
	add edx, esi
	cmp edx, 36
	jb .L136590
	mov edi, 2
.L1365a2:
	mov dword ptr [rsp + 400], edi
	mov dword ptr [rsp + 404], edi
	mov dword ptr [rsp + 280], 0
	mov qword ptr [rsp + 272], 0
	mov dword ptr [rsp + 408], edi
	mov edx, edi
	add edi, edi
	movzx esi, byte ptr [rax]
	inc rax
	lea rdi, [rdi + 8*rdi]
	jmp .L1365f2
	.byte 0x66,0x90
.L1365e0:
	dec esi
	inc rdi
	cmp rdi, 576
	je .L136678
.L1365f2:
	test esi, esi
	jne .L136616
	inc ecx
	mov r9d, 2863311531
	movzx esi, byte ptr [rax]
	inc rax
	mov r8, rcx
	imul r8, r9
	shr r8, 33
	lea r8d, [r8 + 2*r8]
	sub ecx, r8d
.L136616:
	mov r8, qword ptr [rsp + 64]
	mov r10d, dword ptr [r8 + 4*rdi]
	mov r8d, ecx
	mov r9d, dword ptr [rsp + 4*r8 + 400]
	mov r11d, dword ptr [rsp + 4*r8 + 272]
	lea r15, [r8 + 2*r8]
	lea r12, [r9 + 8*r9]
	lea r14d, [r11 + 1]
	lea r12, [rsp + 8*r12 + 832]
	mov dword ptr [rsp + 4*r8 + 272], r14d
	lea r15, [r12 + 8*r15]
	mov dword ptr [r15 + 4*r11], r10d
	cmp r14d, 6
	jne .L1365e0
	inc r9d
	mov dword ptr [rsp + 4*r8 + 272], 0
	mov dword ptr [rsp + 4*r8 + 400], r9d
	jmp .L1365e0
.L136678:
	mov rcx, qword ptr [rsp + 40]
	lea eax, [8*rdx]
	lea eax, [rax + 8*rax]
	lea rdi, [rcx + rax]
	lea rcx, [rdx + 8*rdx]
	mov edx, 2304
	lea rsi, [rsp + 8*rcx + 832]
	sub edx, eax
	vzeroupper
	call qword ptr [rip + memcpy_ptr]
	vmovdqa ymm11, ymmword ptr [rsp + 352]
	vmovdqa ymm7, ymmword ptr [rip + mp3_block_aea8c0]
	vmovdqa ymm8, ymmword ptr [rip + mp3_block_aebc40]
	vmovdqa ymm6, ymmword ptr [rip + mp3_block_aed1c0]
	mov rcx, qword ptr [rsp + 48]
	mov eax, 36
	test bl, 8
	je .L137442
.L1366db:
	mov rdx, qword ptr [rsp + 112]
	mov rsi, qword ptr [rsp + 40]
	lea rcx, [rsp + 3312]
	mov rdi, -144
	movabs r11, -2049638230412172401
	add rdx, rcx
	lea rcx, [rsi + 4*rax]
	sub rdi, rsi
	add rsi, 72
	cmp rdx, rcx
	cmovbe rdx, rcx
	xor r9d, r9d
	add rdx, rdi
	setne r9b
	sub rdx, r9
	mulx rdx, rdx, r11
	shr rdx, 6
	lea rdi, [r9 + rdx + 1]
	cmp rdi, 4
	jae .L136762
	vmovdqa ymm13, ymmword ptr [rip + mp3_block_aea2e0]
	vmovdqa ymm10, ymmword ptr [rip + mp3_block_ae84e0]
	vmovdqa ymm9, ymmword ptr [rip + mp3_block_aed820]
	vmovdqa ymm12, ymmword ptr [rip + mp3_block_aebe60]
	mov r9, qword ptr [rsp + 56]
	vpxor xmm5, xmm5, xmm5
	jmp .L137260
.L136762:
	shl rax, 2
	add rax, qword ptr [rsp + 216]
	mov rbx, qword ptr [rsp + 176]
	mov rdx, r9
	mov r8, rdi
	inc r9
	vpxor xmm12, xmm12, xmm12
	and r8, -4
	neg rdx
	lea r10, [r8 + 8*r8]
	lea rsi, [rsi + 8*r10]
	cmp rbx, rax
	cmova rax, rbx
	add rax, qword ptr [rsp + 72]
	add rax, rdx
	mov rdx, rax
	mulx rax, rax, r11
	mov rdx, qword ptr [rsp + 128]
	shr rax, 6
	add rax, r9
	mov r9, qword ptr [rsp + 56]
	and rax, -4
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1367d0:
	vmovd xmm0, dword ptr [rdx - 248]
	vmovd xmm1, dword ptr [rdx - 244]
	vpbroadcastq ymm4, qword ptr [rip + mp3_long_aee370]
	vpbroadcastq ymm8, qword ptr [rip + mp3_long_aee3e0]
	vpbroadcastq ymm13, qword ptr [rip + mp3_long_aee7f8]
	vpinsrd xmm0, xmm0, dword ptr [rdx - 176], 1
	vpinsrd xmm1, xmm1, dword ptr [rdx - 172], 1
	vpinsrd xmm0, xmm0, dword ptr [rdx - 104], 2
	vpinsrd xmm1, xmm1, dword ptr [rdx - 100], 2
	vpinsrd xmm0, xmm0, dword ptr [rdx - 32], 3
	vpinsrd xmm3, xmm1, dword ptr [rdx - 28], 3
	vpmovsxdq ymm1, xmm0
	vpmuldq ymm0, ymm1, ymm4
	vpaddq ymm0, ymm11, ymm0
	vpsrlq ymm0, ymm0, 28
	vextracti128 xmm2, ymm0, 1
	vshufps xmm2, xmm0, xmm2, 136
	vpsubd xmm0, xmm12, xmm3
	vpmovzxdq ymm3, xmm3
	vpmovsxdq ymm5, xmm0
	vpbroadcastq ymm0, qword ptr [rip + mp3_long_aee6e8]
	vpmuldq ymm3, ymm3, ymm4
	vpsrlq ymm7, ymm5, 32
	vpmuludq ymm7, ymm8, ymm7
	vpaddq ymm3, ymm11, ymm3
	vpmuludq ymm6, ymm5, ymm0
	vpmuludq ymm5, ymm8, ymm5
	vpsrlq ymm3, ymm3, 28
	vextracti128 xmm4, ymm3, 1
	vshufps xmm3, xmm3, xmm4, 136
	vpmuludq ymm4, ymm1, ymm0
	vpaddq ymm6, ymm6, ymm7
	vpaddq ymm5, ymm11, ymm5
	vpsllq ymm6, ymm6, 32
	vpaddq ymm5, ymm5, ymm6
	vpsrlq ymm5, ymm5, 28
	vextracti128 xmm6, ymm5, 1
	vshufps xmm5, xmm5, xmm6, 136
	vpaddd xmm2, xmm5, xmm2
	vpsrlq ymm5, ymm1, 32
	vpmuludq ymm1, ymm8, ymm1
	vpmuludq ymm5, ymm8, ymm5
	vpaddq ymm1, ymm11, ymm1
	vpaddq ymm4, ymm4, ymm5
	vpbroadcastq ymm5, qword ptr [rip + mp3_long_aee9e0]
	vpsllq ymm4, ymm4, 32
	vpaddq ymm1, ymm1, ymm4
	vpsrlq ymm1, ymm1, 28
	vextracti128 xmm4, ymm1, 1
	vshufps xmm1, xmm1, xmm4, 136
	vmovd xmm4, dword ptr [rdx - 240]
	vpaddd xmm1, xmm3, xmm1
	vmovd xmm3, dword ptr [rdx - 252]
	vpinsrd xmm4, xmm4, dword ptr [rdx - 168], 1
	vpinsrd xmm3, xmm3, dword ptr [rdx - 180], 1
	vpinsrd xmm4, xmm4, dword ptr [rdx - 96], 2
	vpinsrd xmm3, xmm3, dword ptr [rdx - 108], 2
	vpinsrd xmm4, xmm4, dword ptr [rdx - 24], 3
	vpinsrd xmm3, xmm3, dword ptr [rdx - 36], 3
	vpmovsxdq ymm3, xmm3
	vpmuldq ymm6, ymm3, ymm5
	vpaddq ymm6, ymm11, ymm6
	vpsrlq ymm6, ymm6, 28
	vextracti128 xmm7, ymm6, 1
	vshufps xmm7, xmm6, xmm7, 136
	vpsubd xmm6, xmm12, xmm4
	vpmovsxdq ymm8, xmm6
	vpbroadcastq ymm6, qword ptr [rip + mp3_long_aee470]
	vpsrlq ymm10, ymm8, 32
	vpmuludq ymm9, ymm8, ymm0
	vpmuludq ymm10, ymm10, ymm6
	vpmuludq ymm8, ymm8, ymm6
	vpaddq ymm9, ymm9, ymm10
	vpaddq ymm8, ymm8, ymm11
	vpsllq ymm9, ymm9, 32
	vpaddq ymm8, ymm8, ymm9
	vpsrlq ymm8, ymm8, 28
	vextracti128 xmm9, ymm8, 1
	vshufps xmm8, xmm8, xmm9, 136
	vpaddd xmm7, xmm8, xmm7
	vpunpckldq xmm8, xmm7, xmm2
	vmovq qword ptr [rdx - 252], xmm8
	vpshufd xmm8, xmm7, 85
	vpblendd xmm8, xmm8, xmm2, 2
	vmovq qword ptr [rdx - 180], xmm8
	vpunpckhdq xmm8, xmm7, xmm2
	vpshufd xmm2, xmm2, 238
	vpshufd xmm7, xmm7, 255
	vpblendd xmm2, xmm7, xmm2, 2
	vmovq qword ptr [rdx - 108], xmm8
	vpbroadcastq ymm8, qword ptr [rip + mp3_long_aee7b0]
	vmovq qword ptr [rdx - 36], xmm2
	vpmovzxdq ymm2, xmm4
	vpmuldq ymm2, ymm2, ymm5
	vpsrlq ymm5, ymm3, 32
	vpmuludq ymm5, ymm5, ymm6
	vpaddq ymm2, ymm11, ymm2
	vpsrlq ymm2, ymm2, 28
	vextracti128 xmm4, ymm2, 1
	vshufps xmm2, xmm2, xmm4, 136
	vpmuludq ymm4, ymm3, ymm0
	vpmuludq ymm3, ymm3, ymm6
	vpaddq ymm4, ymm4, ymm5
	vpaddq ymm3, ymm11, ymm3
	vpsllq ymm4, ymm4, 32
	vpaddq ymm3, ymm3, ymm4
	vpsrlq ymm3, ymm3, 28
	vextracti128 xmm4, ymm3, 1
	vshufps xmm3, xmm3, xmm4, 136
	vpbroadcastq ymm4, qword ptr [rip + mp3_long_aeee00]
	vpaddd xmm2, xmm2, xmm3
	vpunpckldq xmm3, xmm1, xmm2
	vmovq qword ptr [rdx - 244], xmm3
	vpshufd xmm3, xmm1, 85
	vpblendd xmm3, xmm3, xmm2, 2
	vmovq qword ptr [rdx - 172], xmm3
	vpunpckhdq xmm3, xmm1, xmm2
	vpshufd xmm2, xmm2, 238
	vpshufd xmm1, xmm1, 255
	vpblendd xmm1, xmm1, xmm2, 2
	vmovq qword ptr [rdx - 100], xmm3
	vmovq qword ptr [rdx - 28], xmm1
	vmovd xmm1, dword ptr [rdx - 256]
	vmovd xmm2, dword ptr [rdx - 236]
	vpinsrd xmm1, xmm1, dword ptr [rdx - 184], 1
	vpinsrd xmm2, xmm2, dword ptr [rdx - 164], 1
	vpinsrd xmm1, xmm1, dword ptr [rdx - 112], 2
	vpinsrd xmm2, xmm2, dword ptr [rdx - 92], 2
	vpinsrd xmm1, xmm1, dword ptr [rdx - 40], 3
	vpinsrd xmm3, xmm2, dword ptr [rdx - 20], 3
	vpmovsxdq ymm1, xmm1
	vpsubd xmm6, xmm12, xmm3
	vpmovzxdq ymm3, xmm3
	vpmovsxdq ymm6, xmm6
	vpmuldq ymm2, ymm1, ymm4
	vpmuldq ymm3, ymm3, ymm4
	vpsrlq ymm7, ymm6, 32
	vpmuludq ymm7, ymm8, ymm7
	vpaddq ymm2, ymm11, ymm2
	vpaddq ymm3, ymm11, ymm3
	vpsrlq ymm2, ymm2, 28
	vpsrlq ymm3, ymm3, 28
	vextracti128 xmm5, ymm2, 1
	vextracti128 xmm4, ymm3, 1
	vshufps xmm2, xmm2, xmm5, 136
	vpmuludq ymm5, ymm6, ymm0
	vpmuludq ymm6, ymm8, ymm6
	vshufps xmm3, xmm3, xmm4, 136
	vpmuludq ymm4, ymm1, ymm0
	vpaddq ymm5, ymm5, ymm7
	vpaddq ymm6, ymm11, ymm6
	vpsllq ymm5, ymm5, 32
	vpaddq ymm5, ymm6, ymm5
	vpsrlq ymm5, ymm5, 28
	vextracti128 xmm6, ymm5, 1
	vshufps xmm5, xmm5, xmm6, 136
	vpaddd xmm2, xmm5, xmm2
	vpsrlq ymm5, ymm1, 32
	vpmuludq ymm1, ymm8, ymm1
	vpmuludq ymm5, ymm8, ymm5
	vpaddq ymm1, ymm11, ymm1
	vpaddq ymm4, ymm4, ymm5
	vpbroadcastq ymm5, qword ptr [rip + mp3_long_aeee70]
	vpsllq ymm4, ymm4, 32
	vpaddq ymm1, ymm1, ymm4
	vpsrlq ymm1, ymm1, 28
	vextracti128 xmm4, ymm1, 1
	vshufps xmm1, xmm1, xmm4, 136
	vmovd xmm4, dword ptr [rdx - 232]
	vpaddd xmm1, xmm3, xmm1
	vmovd xmm3, dword ptr [rdx - 260]
	vpinsrd xmm4, xmm4, dword ptr [rdx - 160], 1
	vpinsrd xmm3, xmm3, dword ptr [rdx - 188], 1
	vpinsrd xmm4, xmm4, dword ptr [rdx - 88], 2
	vpinsrd xmm3, xmm3, dword ptr [rdx - 116], 2
	vpinsrd xmm4, xmm4, dword ptr [rdx - 16], 3
	vpinsrd xmm3, xmm3, dword ptr [rdx - 44], 3
	vpmovsxdq ymm3, xmm3
	vpmuldq ymm6, ymm3, ymm5
	vpaddq ymm6, ymm11, ymm6
	vpsrlq ymm6, ymm6, 28
	vextracti128 xmm7, ymm6, 1
	vshufps xmm7, xmm6, xmm7, 136
	vpsubd xmm6, xmm12, xmm4
	vpmovsxdq ymm8, xmm6
	vpbroadcastq ymm6, qword ptr [rip + mp3_long_aeefb8]
	vpsrlq ymm10, ymm8, 32
	vpmuludq ymm9, ymm8, ymm0
	vpmuludq ymm10, ymm10, ymm6
	vpmuludq ymm8, ymm8, ymm6
	vpaddq ymm9, ymm9, ymm10
	vpaddq ymm8, ymm8, ymm11
	vpsllq ymm9, ymm9, 32
	vpaddq ymm8, ymm8, ymm9
	vpsrlq ymm8, ymm8, 28
	vextracti128 xmm9, ymm8, 1
	vshufps xmm8, xmm8, xmm9, 136
	vpaddd xmm7, xmm8, xmm7
	vpunpckldq xmm8, xmm7, xmm2
	vmovq qword ptr [rdx - 260], xmm8
	vpshufd xmm8, xmm7, 85
	vpblendd xmm8, xmm8, xmm2, 2
	vmovq qword ptr [rdx - 188], xmm8
	vpunpckhdq xmm8, xmm7, xmm2
	vpshufd xmm2, xmm2, 238
	vpshufd xmm7, xmm7, 255
	vpblendd xmm2, xmm7, xmm2, 2
	vmovq qword ptr [rdx - 116], xmm8
	vpbroadcastq ymm8, qword ptr [rip + mp3_long_aeeb50]
	vmovq qword ptr [rdx - 44], xmm2
	vpmovzxdq ymm2, xmm4
	vpmuldq ymm2, ymm2, ymm5
	vpsrlq ymm5, ymm3, 32
	vpmuludq ymm5, ymm5, ymm6
	vpaddq ymm2, ymm11, ymm2
	vpsrlq ymm2, ymm2, 28
	vextracti128 xmm4, ymm2, 1
	vshufps xmm2, xmm2, xmm4, 136
	vpmuludq ymm4, ymm3, ymm0
	vpmuludq ymm3, ymm3, ymm6
	vpaddq ymm4, ymm4, ymm5
	vpaddq ymm3, ymm11, ymm3
	vpsllq ymm4, ymm4, 32
	vpaddq ymm3, ymm3, ymm4
	vpsrlq ymm3, ymm3, 28
	vextracti128 xmm4, ymm3, 1
	vshufps xmm3, xmm3, xmm4, 136
	vpbroadcastq ymm4, qword ptr [rip + mp3_long_aeebe0]
	vpaddd xmm2, xmm2, xmm3
	vpunpckldq xmm3, xmm1, xmm2
	vmovq qword ptr [rdx - 236], xmm3
	vpshufd xmm3, xmm1, 85
	vpblendd xmm3, xmm3, xmm2, 2
	vmovq qword ptr [rdx - 164], xmm3
	vpunpckhdq xmm3, xmm1, xmm2
	vpshufd xmm2, xmm2, 238
	vpshufd xmm1, xmm1, 255
	vpblendd xmm1, xmm1, xmm2, 2
	vmovq qword ptr [rdx - 92], xmm3
	vmovq qword ptr [rdx - 20], xmm1
	vmovd xmm1, dword ptr [rdx - 264]
	vmovd xmm2, dword ptr [rdx - 228]
	vpinsrd xmm1, xmm1, dword ptr [rdx - 192], 1
	vpinsrd xmm2, xmm2, dword ptr [rdx - 156], 1
	vpinsrd xmm1, xmm1, dword ptr [rdx - 120], 2
	vpinsrd xmm2, xmm2, dword ptr [rdx - 84], 2
	vpinsrd xmm1, xmm1, dword ptr [rdx - 48], 3
	vpinsrd xmm3, xmm2, dword ptr [rdx - 12], 3
	vpmovsxdq ymm1, xmm1
	vpsubd xmm6, xmm12, xmm3
	vpmovzxdq ymm3, xmm3
	vpmovsxdq ymm6, xmm6
	vpmuldq ymm2, ymm1, ymm4
	vpmuldq ymm3, ymm3, ymm4
	vpsrlq ymm7, ymm6, 32
	vpmuludq ymm7, ymm8, ymm7
	vpaddq ymm2, ymm11, ymm2
	vpaddq ymm3, ymm11, ymm3
	vpsrlq ymm2, ymm2, 28
	vpsrlq ymm3, ymm3, 28
	vextracti128 xmm5, ymm2, 1
	vextracti128 xmm4, ymm3, 1
	vshufps xmm2, xmm2, xmm5, 136
	vpmuludq ymm5, ymm6, ymm0
	vpmuludq ymm6, ymm8, ymm6
	vshufps xmm3, xmm3, xmm4, 136
	vpmuludq ymm4, ymm1, ymm0
	vpaddq ymm5, ymm5, ymm7
	vpaddq ymm6, ymm11, ymm6
	vpsllq ymm5, ymm5, 32
	vpaddq ymm5, ymm6, ymm5
	vpsrlq ymm5, ymm5, 28
	vextracti128 xmm6, ymm5, 1
	vshufps xmm5, xmm5, xmm6, 136
	vpaddd xmm2, xmm5, xmm2
	vpsrlq ymm5, ymm1, 32
	vpmuludq ymm1, ymm8, ymm1
	vpmuludq ymm5, ymm8, ymm5
	vpaddq ymm1, ymm11, ymm1
	vpaddq ymm4, ymm4, ymm5
	vpbroadcastq ymm5, qword ptr [rip + mp3_long_aee8d8]
	vpsllq ymm4, ymm4, 32
	vpaddq ymm1, ymm1, ymm4
	vpsrlq ymm1, ymm1, 28
	vextracti128 xmm4, ymm1, 1
	vshufps xmm1, xmm1, xmm4, 136
	vmovd xmm4, dword ptr [rdx - 224]
	vpaddd xmm1, xmm3, xmm1
	vmovd xmm3, dword ptr [rdx - 268]
	vpinsrd xmm4, xmm4, dword ptr [rdx - 152], 1
	vpinsrd xmm3, xmm3, dword ptr [rdx - 196], 1
	vpinsrd xmm4, xmm4, dword ptr [rdx - 80], 2
	vpinsrd xmm3, xmm3, dword ptr [rdx - 124], 2
	vpinsrd xmm4, xmm4, dword ptr [rdx - 8], 3
	vpinsrd xmm3, xmm3, dword ptr [rdx - 52], 3
	vpmovsxdq ymm3, xmm3
	vpmuldq ymm6, ymm3, ymm5
	vpaddq ymm6, ymm11, ymm6
	vpsrlq ymm6, ymm6, 28
	vextracti128 xmm7, ymm6, 1
	vshufps xmm7, xmm6, xmm7, 136
	vpsubd xmm6, xmm12, xmm4
	vpmovsxdq ymm8, xmm6
	vpbroadcastq ymm6, qword ptr [rip + mp3_long_aee7b8]
	vpsrlq ymm10, ymm8, 32
	vpmuludq ymm9, ymm8, ymm0
	vpmuludq ymm10, ymm10, ymm6
	vpmuludq ymm8, ymm8, ymm6
	vpaddq ymm9, ymm9, ymm10
	vpaddq ymm8, ymm8, ymm11
	vpsllq ymm9, ymm9, 32
	vpaddq ymm8, ymm8, ymm9
	vpsrlq ymm8, ymm8, 28
	vextracti128 xmm9, ymm8, 1
	vshufps xmm8, xmm8, xmm9, 136
	vpaddd xmm7, xmm8, xmm7
	vpunpckldq xmm8, xmm7, xmm2
	vmovq qword ptr [rdx - 268], xmm8
	vpshufd xmm8, xmm7, 85
	vpblendd xmm8, xmm8, xmm2, 2
	vmovq qword ptr [rdx - 196], xmm8
	vpunpckhdq xmm8, xmm7, xmm2
	vpshufd xmm2, xmm2, 238
	vpshufd xmm7, xmm7, 255
	vpblendd xmm2, xmm7, xmm2, 2
	vmovq qword ptr [rdx - 124], xmm8
	vpbroadcastq ymm8, qword ptr [rip + mp3_long_aeec90]
	vmovq qword ptr [rdx - 52], xmm2
	vpmovzxdq ymm2, xmm4
	vpmuldq ymm2, ymm2, ymm5
	vpsrlq ymm5, ymm3, 32
	vpmuludq ymm5, ymm5, ymm6
	vpaddq ymm2, ymm11, ymm2
	vpsrlq ymm2, ymm2, 28
	vextracti128 xmm4, ymm2, 1
	vshufps xmm2, xmm2, xmm4, 136
	vpmuludq ymm4, ymm3, ymm0
	vpmuludq ymm3, ymm3, ymm6
	vpaddq ymm4, ymm4, ymm5
	vpaddq ymm3, ymm11, ymm3
	vpsllq ymm4, ymm4, 32
	vpaddq ymm3, ymm3, ymm4
	vpsrlq ymm3, ymm3, 28
	vextracti128 xmm4, ymm3, 1
	vshufps xmm3, xmm3, xmm4, 136
	vpbroadcastq ymm4, qword ptr [rip + mp3_long_aeebe8]
	vpaddd xmm2, xmm2, xmm3
	vpunpckldq xmm3, xmm1, xmm2
	vmovq qword ptr [rdx - 228], xmm3
	vpshufd xmm3, xmm1, 85
	vpblendd xmm3, xmm3, xmm2, 2
	vmovq qword ptr [rdx - 156], xmm3
	vpunpckhdq xmm3, xmm1, xmm2
	vpshufd xmm2, xmm2, 238
	vpshufd xmm1, xmm1, 255
	vpblendd xmm1, xmm1, xmm2, 2
	vmovq qword ptr [rdx - 84], xmm3
	vmovq qword ptr [rdx - 12], xmm1
	vmovd xmm1, dword ptr [rdx - 272]
	vmovd xmm2, dword ptr [rdx - 220]
	vpinsrd xmm1, xmm1, dword ptr [rdx - 200], 1
	vpinsrd xmm2, xmm2, dword ptr [rdx - 148], 1
	vpinsrd xmm1, xmm1, dword ptr [rdx - 128], 2
	vpinsrd xmm2, xmm2, dword ptr [rdx - 76], 2
	vpinsrd xmm1, xmm1, dword ptr [rdx - 56], 3
	vpinsrd xmm3, xmm2, dword ptr [rdx - 4], 3
	vpmovsxdq ymm1, xmm1
	vpsubd xmm6, xmm12, xmm3
	vpmovzxdq ymm3, xmm3
	vpmovsxdq ymm6, xmm6
	vpmuldq ymm2, ymm1, ymm4
	vpmuldq ymm3, ymm3, ymm4
	vpsrlq ymm7, ymm6, 32
	vpmuludq ymm7, ymm8, ymm7
	vpaddq ymm2, ymm11, ymm2
	vpaddq ymm3, ymm11, ymm3
	vpsrlq ymm2, ymm2, 28
	vpsrlq ymm3, ymm3, 28
	vextracti128 xmm5, ymm2, 1
	vextracti128 xmm4, ymm3, 1
	vshufps xmm2, xmm2, xmm5, 136
	vpmuludq ymm5, ymm6, ymm0
	vpmuludq ymm6, ymm8, ymm6
	vshufps xmm3, xmm3, xmm4, 136
	vpmuludq ymm4, ymm1, ymm0
	vpaddq ymm5, ymm5, ymm7
	vpaddq ymm6, ymm11, ymm6
	vpsllq ymm5, ymm5, 32
	vpaddq ymm5, ymm6, ymm5
	vpsrlq ymm5, ymm5, 28
	vextracti128 xmm6, ymm5, 1
	vshufps xmm5, xmm5, xmm6, 136
	vpaddd xmm2, xmm5, xmm2
	vpsrlq ymm5, ymm1, 32
	vpmuludq ymm1, ymm8, ymm1
	vpmuludq ymm5, ymm8, ymm5
	vpaddq ymm1, ymm11, ymm1
	vpaddq ymm4, ymm4, ymm5
	vpbroadcastq ymm5, qword ptr [rip + mp3_long_aee750]
	vpsllq ymm4, ymm4, 32
	vpaddq ymm1, ymm1, ymm4
	vpsrlq ymm1, ymm1, 28
	vextracti128 xmm4, ymm1, 1
	vshufps xmm1, xmm1, xmm4, 136
	vmovd xmm4, dword ptr [rdx - 216]
	vpaddd xmm1, xmm3, xmm1
	vmovd xmm3, dword ptr [rdx - 276]
	vpinsrd xmm4, xmm4, dword ptr [rdx - 144], 1
	vpinsrd xmm3, xmm3, dword ptr [rdx - 204], 1
	vpinsrd xmm4, xmm4, dword ptr [rdx - 72], 2
	vpinsrd xmm3, xmm3, dword ptr [rdx - 132], 2
	vpinsrd xmm4, xmm4, dword ptr [rdx], 3
	vpinsrd xmm3, xmm3, dword ptr [rdx - 60], 3
	vpsubd xmm14, xmm12, xmm4
	vpmovsxdq ymm8, xmm14
	vpmovsxdq ymm3, xmm3
	vpsrlq ymm10, ymm8, 32
	vpmuludq ymm9, ymm8, ymm0
	vpmuludq ymm8, ymm8, ymm13
	vpmuldq ymm6, ymm3, ymm5
	vpmuludq ymm0, ymm3, ymm0
	vpmuludq ymm10, ymm10, ymm13
	vpaddq ymm8, ymm8, ymm11
	vpaddq ymm6, ymm11, ymm6
	vpaddq ymm9, ymm9, ymm10
	vpsrlq ymm6, ymm6, 28
	vpsllq ymm9, ymm9, 32
	vextracti128 xmm7, ymm6, 1
	vpaddq ymm8, ymm8, ymm9
	vshufps xmm7, xmm6, xmm7, 136
	vpsrlq ymm8, ymm8, 28
	vextracti128 xmm9, ymm8, 1
	vshufps xmm8, xmm8, xmm9, 136
	vpaddd xmm7, xmm8, xmm7
	vpunpckldq xmm8, xmm7, xmm2
	vpunpckhdq xmm9, xmm7, xmm2
	vmovq qword ptr [rdx - 276], xmm8
	vpshufd xmm8, xmm7, 85
	vpshufd xmm7, xmm7, 255
	vpblendd xmm8, xmm8, xmm2, 2
	vpshufd xmm2, xmm2, 238
	vpblendd xmm2, xmm7, xmm2, 2
	vmovq qword ptr [rdx - 204], xmm8
	vmovq qword ptr [rdx - 132], xmm9
	vmovq qword ptr [rdx - 60], xmm2
	vpmovzxdq ymm2, xmm4
	vpmuldq ymm2, ymm2, ymm5
	vpaddq ymm2, ymm11, ymm2
	vpsrlq ymm2, ymm2, 28
	vextracti128 xmm4, ymm2, 1
	vshufps xmm2, xmm2, xmm4, 136
	vpsrlq ymm4, ymm3, 32
	vpmuludq ymm3, ymm13, ymm3
	vpmuludq ymm4, ymm13, ymm4
	vpaddq ymm3, ymm11, ymm3
	vpaddq ymm0, ymm0, ymm4
	vpsllq ymm0, ymm0, 32
	vpaddq ymm0, ymm3, ymm0
	vpsrlq ymm0, ymm0, 28
	vextracti128 xmm3, ymm0, 1
	vshufps xmm0, xmm0, xmm3, 136
	vpaddd xmm0, xmm2, xmm0
	vpunpckldq xmm2, xmm1, xmm0
	vpunpckhdq xmm3, xmm1, xmm0
	vmovq qword ptr [rdx - 220], xmm2
	vpshufd xmm2, xmm1, 85
	vpshufd xmm1, xmm1, 255
	vpblendd xmm2, xmm2, xmm0, 2
	vpshufd xmm0, xmm0, 238
	vpblendd xmm0, xmm1, xmm0, 2
	vmovq qword ptr [rdx - 148], xmm2
	vmovq qword ptr [rdx - 76], xmm3
	vmovq qword ptr [rdx - 4], xmm0
	add rdx, 288
	add rax, -4
	jne .L1367d0
	vmovdqa ymm6, ymmword ptr [rip + mp3_block_aed1c0]
	vmovdqa ymm13, ymmword ptr [rip + mp3_block_aea2e0]
	vmovdqa ymm10, ymmword ptr [rip + mp3_block_ae84e0]
	vmovdqa ymm7, ymmword ptr [rip + mp3_block_aea8c0]
	vmovdqa ymm8, ymmword ptr [rip + mp3_block_aebc40]
	vmovdqa ymm9, ymmword ptr [rip + mp3_block_aed820]
	vmovdqa ymm12, ymmword ptr [rip + mp3_block_aebe60]
	vpxor xmm5, xmm5, xmm5
	cmp rdi, r8
	je .L13742f
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L137260:
	vpmovsxdq ymm1, xmmword ptr [rsi - 32]
	vpmovsxdq ymm14, xmmword ptr [rsi - 16]
	vmovdqa ymm15, ymm7
	vpmuldq ymm2, ymm14, ymm7
	vpmuldq ymm3, ymm1, ymm8
	vpaddq ymm3, ymm11, ymm3
	vpaddq ymm2, ymm11, ymm2
	vperm2i128 ymm4, ymm3, ymm2, 49
	vinserti128 ymm2, ymm3, xmm2, 1
	vpsubd ymm3, ymm5, ymmword ptr [rsi]
	vpsrlq ymm2, ymm2, 28
	vpmovsxdq ymm5, xmm3
	vpsrlq ymm4, ymm4, 28
	vshufps ymm0, ymm2, ymm4, 136
	vextracti128 xmm2, ymm3, 1
	vmovdqa ymm4, ymm6
	vpmovsxdq ymm3, xmm2
	vpbroadcastq ymm2, qword ptr [rip + mp3_long_aee6e8]
	vmovaps ymmword ptr [rsp + 224], ymm0
	vmovdqa ymm0, ymm9
	vpsrlq ymm7, ymm3, 32
	vpmuludq ymm7, ymm9, ymm7
	vmovdqa ymm9, ymm10
	vmovdqa ymm10, ymm13
	vmovdqa ymm13, ymm11
	vmovdqa ymm11, ymm8
	vpsrlq ymm8, ymm5, 32
	vpmuludq ymm8, ymm8, ymm12
	vpmuludq ymm6, ymm3, ymm2
	vpmuludq ymm3, ymm3, ymm0
	vpaddq ymm6, ymm6, ymm7
	vpmuludq ymm7, ymm5, ymm2
	vpmuludq ymm5, ymm12, ymm5
	vpsllq ymm6, ymm6, 32
	vpaddq ymm7, ymm8, ymm7
	vmovdqa ymm8, ymm11
	vmovdqa ymm11, ymm13
	vmovdqa ymm13, ymm10
	vmovdqa ymm10, ymm9
	vmovdqa ymm9, ymm0
	vpaddq ymm3, ymm11, ymm3
	vpsllq ymm7, ymm7, 32
	vpaddq ymm5, ymm11, ymm5
	vpmuludq ymm0, ymm14, ymm13
	vpaddq ymm5, ymm5, ymm7
	vpaddq ymm3, ymm3, ymm6
	vmovdqa ymm7, ymm15
	vperm2i128 ymm6, ymm5, ymm3, 49
	vinserti128 ymm3, ymm5, xmm3, 1
	vpsrlq ymm3, ymm3, 28
	vpaddq ymm0, ymm11, ymm0
	vpsrlq ymm5, ymm6, 28
	vmovdqa ymm6, ymm4
	vshufps ymm3, ymm5, ymm3, 34
	vpermpd ymm3, ymm3, 78
	vpaddd ymm3, ymm3, ymmword ptr [rsp + 224]
	vmovdqu ymmword ptr [rsi - 32], ymm3
	vpmovzxdq ymm3, xmmword ptr [rsi]
	vpmovzxdq ymm4, xmmword ptr [rsi + 16]
	vpmuldq ymm3, ymm3, ymmword ptr [rip + mp3_block_aea8e0]
	vpmuldq ymm4, ymm4, ymm6
	vpaddq ymm3, ymm11, ymm3
	vpaddq ymm4, ymm11, ymm4
	vperm2i128 ymm5, ymm3, ymm4, 49
	vinserti128 ymm3, ymm3, xmm4, 1
	vpmuludq ymm4, ymm14, ymm2
	vpmuludq ymm2, ymm1, ymm2
	vpsrlq ymm3, ymm3, 28
	vpsrlq ymm5, ymm5, 28
	vshufps ymm3, ymm3, ymm5, 136
	vpsrlq ymm5, ymm14, 32
	vpmuludq ymm5, ymm13, ymm5
	vpaddq ymm4, ymm4, ymm5
	vpsrlq ymm5, ymm1, 32
	vpmuludq ymm1, ymm10, ymm1
	vpmuludq ymm5, ymm10, ymm5
	vpaddq ymm1, ymm11, ymm1
	vpaddq ymm2, ymm2, ymm5
	vpxor xmm5, xmm5, xmm5
	vpsllq ymm2, ymm2, 32
	vpaddq ymm1, ymm1, ymm2
	vpsllq ymm2, ymm4, 32
	vpaddq ymm0, ymm0, ymm2
	vperm2i128 ymm2, ymm1, ymm0, 49
	vinserti128 ymm0, ymm1, xmm0, 1
	vpsrlq ymm0, ymm0, 28
	vpsrlq ymm1, ymm2, 28
	vshufps ymm0, ymm1, ymm0, 34
	vpermpd ymm0, ymm0, 78
	vpaddd ymm0, ymm0, ymm3
	vmovdqu ymmword ptr [rsi], ymm0
	add rsi, 72
	cmp rsi, rcx
	jb .L137260
.L13742f:
	mov rax, qword ptr [rsp + 152]
	mov rcx, qword ptr [rsp + 48]
	movzx ebx, byte ptr [r9 + rax + 8]
.L137442:
	mov rax, qword ptr [rsp + 296]
	lea r12, [rcx + 8*rcx]
	mov qword ptr [rsp + 224], r12
	shl r12, 9
	add r12, qword ptr [rsp + 120]
	shl rax, 7
	cmp byte ptr [rsp + 16], 2
	mov qword ptr [rsp + 168], rax
	lea r15, [rax + r12 + 60]
	jne .L1376eb
	mov eax, ebx
	and al, 8
	jne .L1376eb
	mov rdi, qword ptr [rsp + 40]
	lea rbx, [rsp + 832]
	mov rsi, rbx
	vzeroupper
	call III_imdct_s
	mov rax, qword ptr [rsp + 120]
	mov rcx, qword ptr [rsp + 112]
	mov rsi, rbx
	mov r14, qword ptr [rax + 9280]
	lea rdi, [rsp + rcx + 3240]
	mov eax, dword ptr [r14 + rcx]
	add eax, dword ptr [rsp + 832]
	mov dword ptr [r15], eax
	mov eax, dword ptr [rsp + 904]
	mov dword ptr [r14 + rcx], eax
	mov eax, dword ptr [r14 + rcx + 4]
	add eax, dword ptr [rsp + 836]
	mov dword ptr [r15 + 128], eax
	mov eax, dword ptr [rsp + 908]
	mov dword ptr [r14 + rcx + 4], eax
	mov eax, dword ptr [r14 + rcx + 8]
	add eax, dword ptr [rsp + 840]
	mov dword ptr [r15 + 256], eax
	mov eax, dword ptr [rsp + 912]
	mov dword ptr [r14 + rcx + 8], eax
	mov eax, dword ptr [r14 + rcx + 12]
	add eax, dword ptr [rsp + 844]
	mov dword ptr [r15 + 384], eax
	mov eax, dword ptr [rsp + 916]
	mov dword ptr [r14 + rcx + 12], eax
	mov eax, dword ptr [r14 + rcx + 16]
	add eax, dword ptr [rsp + 848]
	mov dword ptr [r15 + 512], eax
	mov eax, dword ptr [rsp + 920]
	mov dword ptr [r14 + rcx + 16], eax
	mov eax, dword ptr [r14 + rcx + 20]
	add eax, dword ptr [rsp + 852]
	mov dword ptr [r15 + 640], eax
	mov eax, dword ptr [rsp + 924]
	mov dword ptr [r14 + rcx + 20], eax
	mov eax, dword ptr [r14 + rcx + 24]
	add eax, dword ptr [rsp + 856]
	mov dword ptr [r15 + 768], eax
	mov eax, dword ptr [rsp + 928]
	mov dword ptr [r14 + rcx + 24], eax
	mov eax, dword ptr [r14 + rcx + 28]
	add eax, dword ptr [rsp + 860]
	mov dword ptr [r15 + 896], eax
	mov eax, dword ptr [rsp + 932]
	mov dword ptr [r14 + rcx + 28], eax
	mov eax, dword ptr [r14 + rcx + 32]
	add eax, dword ptr [rsp + 864]
	mov dword ptr [r15 + 1024], eax
	mov eax, dword ptr [rsp + 936]
	mov dword ptr [r14 + rcx + 32], eax
	mov eax, dword ptr [r14 + rcx + 36]
	add eax, dword ptr [rsp + 868]
	mov dword ptr [r15 + 1152], eax
	mov eax, dword ptr [rsp + 940]
	mov dword ptr [r14 + rcx + 36], eax
	mov eax, dword ptr [r14 + rcx + 40]
	add eax, dword ptr [rsp + 872]
	mov dword ptr [r15 + 1280], eax
	mov eax, dword ptr [rsp + 944]
	mov dword ptr [r14 + rcx + 40], eax
	mov eax, dword ptr [r14 + rcx + 44]
	add eax, dword ptr [rsp + 876]
	mov dword ptr [r15 + 1408], eax
	mov eax, dword ptr [rsp + 948]
	mov dword ptr [r14 + rcx + 44], eax
	mov eax, dword ptr [r14 + rcx + 48]
	add eax, dword ptr [rsp + 880]
	mov dword ptr [r15 + 1536], eax
	mov eax, dword ptr [rsp + 952]
	mov dword ptr [r14 + rcx + 48], eax
	mov eax, dword ptr [r14 + rcx + 52]
	add eax, dword ptr [rsp + 884]
	mov dword ptr [r15 + 1664], eax
	mov eax, dword ptr [rsp + 956]
	mov dword ptr [r14 + rcx + 52], eax
	mov eax, dword ptr [r14 + rcx + 56]
	add eax, dword ptr [rsp + 888]
	mov dword ptr [r15 + 1792], eax
	mov eax, dword ptr [rsp + 960]
	mov dword ptr [r14 + rcx + 56], eax
	mov eax, dword ptr [r14 + rcx + 60]
	add eax, dword ptr [rsp + 892]
	mov dword ptr [r15 + 1920], eax
	mov eax, dword ptr [rsp + 964]
	mov dword ptr [r14 + rcx + 60], eax
	mov eax, dword ptr [r14 + rcx + 64]
	add eax, dword ptr [rsp + 896]
	mov dword ptr [r15 + 2048], eax
	mov eax, dword ptr [rsp + 968]
	mov dword ptr [r14 + rcx + 64], eax
	mov eax, dword ptr [r14 + rcx + 68]
	add eax, dword ptr [rsp + 900]
	mov dword ptr [r15 + 2176], eax
	mov eax, dword ptr [rsp + 972]
	mov dword ptr [r14 + rcx + 68], eax
	call III_imdct_s
	jmp .L137965
.L1376eb:
	movzx eax, byte ptr [rsp + 16]
	test bl, 8
	mov ecx, 0
	mov rdi, qword ptr [rsp + 40]
	lea rsi, [rsp + 832]
	cmovne eax, ecx
	mov rcx, qword ptr [rsp + 120]
	movzx edx, al
	mov ebx, edx
	mov r14, qword ptr [rcx + 9280]
	vzeroupper
	call III_imdct_l
	mov rcx, qword ptr [rsp + 112]
	lea rsi, [rsp + 832]
	mov edx, ebx
	mov eax, dword ptr [r14 + rcx]
	add eax, dword ptr [rsp + 832]
	lea rdi, [rsp + rcx + 3240]
	mov dword ptr [r15], eax
	mov eax, dword ptr [rsp + 904]
	mov dword ptr [r14 + rcx], eax
	mov eax, dword ptr [r14 + rcx + 4]
	add eax, dword ptr [rsp + 836]
	mov dword ptr [r15 + 128], eax
	mov eax, dword ptr [rsp + 908]
	mov dword ptr [r14 + rcx + 4], eax
	mov eax, dword ptr [r14 + rcx + 8]
	add eax, dword ptr [rsp + 840]
	mov dword ptr [r15 + 256], eax
	mov eax, dword ptr [rsp + 912]
	mov dword ptr [r14 + rcx + 8], eax
	mov eax, dword ptr [r14 + rcx + 12]
	add eax, dword ptr [rsp + 844]
	mov dword ptr [r15 + 384], eax
	mov eax, dword ptr [rsp + 916]
	mov dword ptr [r14 + rcx + 12], eax
	mov eax, dword ptr [r14 + rcx + 16]
	add eax, dword ptr [rsp + 848]
	mov dword ptr [r15 + 512], eax
	mov eax, dword ptr [rsp + 920]
	mov dword ptr [r14 + rcx + 16], eax
	mov eax, dword ptr [r14 + rcx + 20]
	add eax, dword ptr [rsp + 852]
	mov dword ptr [r15 + 640], eax
	mov eax, dword ptr [rsp + 924]
	mov dword ptr [r14 + rcx + 20], eax
	mov eax, dword ptr [r14 + rcx + 24]
	add eax, dword ptr [rsp + 856]
	mov dword ptr [r15 + 768], eax
	mov eax, dword ptr [rsp + 928]
	mov dword ptr [r14 + rcx + 24], eax
	mov eax, dword ptr [r14 + rcx + 28]
	add eax, dword ptr [rsp + 860]
	mov dword ptr [r15 + 896], eax
	mov eax, dword ptr [rsp + 932]
	mov dword ptr [r14 + rcx + 28], eax
	mov eax, dword ptr [r14 + rcx + 32]
	add eax, dword ptr [rsp + 864]
	mov dword ptr [r15 + 1024], eax
	mov eax, dword ptr [rsp + 936]
	mov dword ptr [r14 + rcx + 32], eax
	mov eax, dword ptr [r14 + rcx + 36]
	add eax, dword ptr [rsp + 868]
	mov dword ptr [r15 + 1152], eax
	mov eax, dword ptr [rsp + 940]
	mov dword ptr [r14 + rcx + 36], eax
	mov eax, dword ptr [r14 + rcx + 40]
	add eax, dword ptr [rsp + 872]
	mov dword ptr [r15 + 1280], eax
	mov eax, dword ptr [rsp + 944]
	mov dword ptr [r14 + rcx + 40], eax
	mov eax, dword ptr [r14 + rcx + 44]
	add eax, dword ptr [rsp + 876]
	mov dword ptr [r15 + 1408], eax
	mov eax, dword ptr [rsp + 948]
	mov dword ptr [r14 + rcx + 44], eax
	mov eax, dword ptr [r14 + rcx + 48]
	add eax, dword ptr [rsp + 880]
	mov dword ptr [r15 + 1536], eax
	mov eax, dword ptr [rsp + 952]
	mov dword ptr [r14 + rcx + 48], eax
	mov eax, dword ptr [r14 + rcx + 52]
	add eax, dword ptr [rsp + 884]
	mov dword ptr [r15 + 1664], eax
	mov eax, dword ptr [rsp + 956]
	mov dword ptr [r14 + rcx + 52], eax
	mov eax, dword ptr [r14 + rcx + 56]
	add eax, dword ptr [rsp + 888]
	mov dword ptr [r15 + 1792], eax
	mov eax, dword ptr [rsp + 960]
	mov dword ptr [r14 + rcx + 56], eax
	mov eax, dword ptr [r14 + rcx + 60]
	add eax, dword ptr [rsp + 892]
	mov dword ptr [r15 + 1920], eax
	mov eax, dword ptr [rsp + 964]
	mov dword ptr [r14 + rcx + 60], eax
	mov eax, dword ptr [r14 + rcx + 64]
	add eax, dword ptr [rsp + 896]
	mov dword ptr [r15 + 2048], eax
	mov eax, dword ptr [rsp + 968]
	mov dword ptr [r14 + rcx + 64], eax
	mov eax, dword ptr [r14 + rcx + 68]
	add eax, dword ptr [rsp + 900]
	mov dword ptr [r15 + 2176], eax
	mov eax, dword ptr [rsp + 972]
	mov dword ptr [r14 + rcx + 68], eax
	call III_imdct_l
.L137965:
	mov rdx, qword ptr [rsp + 224]
	mov rcx, qword ptr [rsp + 168]
	vmovdqa ymm11, ymmword ptr [rsp + 352]
	vmovdqa ymm7, ymmword ptr [rip + mp3_block_aea8c0]
	vmovdqa ymm8, ymmword ptr [rip + mp3_block_aebc40]
	vmovdqa ymm6, ymmword ptr [rip + mp3_block_aed1c0]
	mov rbx, qword ptr [rsp + 56]
	lea rsi, [rsp + 588]
	shl rdx, 8
	mov eax, dword ptr [r14 + rdx + 72]
	add eax, dword ptr [rsp + 832]
	mov dword ptr [rcx + r12 + 64], eax
	mov r12, qword ptr [rsp + 120]
	mov eax, dword ptr [rsp + 904]
	mov dword ptr [r14 + rdx + 72], eax
	mov eax, dword ptr [r14 + rdx + 76]
	add eax, dword ptr [rsp + 836]
	mov dword ptr [r15 + 132], eax
	mov eax, dword ptr [rsp + 908]
	mov dword ptr [r14 + rdx + 76], eax
	mov eax, dword ptr [r14 + rdx + 80]
	add eax, dword ptr [rsp + 840]
	mov dword ptr [r15 + 260], eax
	mov eax, dword ptr [rsp + 912]
	mov dword ptr [r14 + rdx + 80], eax
	mov eax, dword ptr [r14 + rdx + 84]
	add eax, dword ptr [rsp + 844]
	mov dword ptr [r15 + 388], eax
	mov eax, dword ptr [rsp + 916]
	mov dword ptr [r14 + rdx + 84], eax
	mov eax, dword ptr [r14 + rdx + 88]
	add eax, dword ptr [rsp + 848]
	mov dword ptr [r15 + 516], eax
	mov eax, dword ptr [rsp + 920]
	mov dword ptr [r14 + rdx + 88], eax
	mov eax, dword ptr [r14 + rdx + 92]
	add eax, dword ptr [rsp + 852]
	mov dword ptr [r15 + 644], eax
	mov eax, dword ptr [rsp + 924]
	mov dword ptr [r14 + rdx + 92], eax
	mov eax, dword ptr [r14 + rdx + 96]
	add eax, dword ptr [rsp + 856]
	mov dword ptr [r15 + 772], eax
	mov eax, dword ptr [rsp + 928]
	mov dword ptr [r14 + rdx + 96], eax
	mov eax, dword ptr [r14 + rdx + 100]
	add eax, dword ptr [rsp + 860]
	mov dword ptr [r15 + 900], eax
	mov eax, dword ptr [rsp + 932]
	mov dword ptr [r14 + rdx + 100], eax
	mov eax, dword ptr [r14 + rdx + 104]
	add eax, dword ptr [rsp + 864]
	mov dword ptr [r15 + 1028], eax
	mov eax, dword ptr [rsp + 936]
	mov dword ptr [r14 + rdx + 104], eax
	mov eax, dword ptr [r14 + rdx + 108]
	add eax, dword ptr [rsp + 868]
	mov dword ptr [r15 + 1156], eax
	mov eax, dword ptr [rsp + 940]
	mov dword ptr [r14 + rdx + 108], eax
	mov eax, dword ptr [r14 + rdx + 112]
	add eax, dword ptr [rsp + 872]
	mov dword ptr [r15 + 1284], eax
	mov eax, dword ptr [rsp + 944]
	mov dword ptr [r14 + rdx + 112], eax
	mov eax, dword ptr [r14 + rdx + 116]
	add eax, dword ptr [rsp + 876]
	mov dword ptr [r15 + 1412], eax
	mov eax, dword ptr [rsp + 948]
	mov dword ptr [r14 + rdx + 116], eax
	mov eax, dword ptr [r14 + rdx + 120]
	add eax, dword ptr [rsp + 880]
	mov dword ptr [r15 + 1540], eax
	mov eax, dword ptr [rsp + 952]
	mov dword ptr [r14 + rdx + 120], eax
	mov eax, dword ptr [r14 + rdx + 124]
	add eax, dword ptr [rsp + 884]
	mov dword ptr [r15 + 1668], eax
	mov eax, dword ptr [rsp + 956]
	mov dword ptr [r14 + rdx + 124], eax
	mov eax, dword ptr [r14 + rdx + 128]
	add eax, dword ptr [rsp + 888]
	mov dword ptr [r15 + 1796], eax
	mov eax, dword ptr [rsp + 960]
	mov dword ptr [r14 + rdx + 128], eax
	mov eax, dword ptr [r14 + rdx + 132]
	add eax, dword ptr [rsp + 892]
	mov dword ptr [r15 + 1924], eax
	mov eax, dword ptr [rsp + 964]
	mov dword ptr [r14 + rdx + 132], eax
	mov eax, dword ptr [r14 + rdx + 136]
	add eax, dword ptr [rsp + 896]
	mov dword ptr [r15 + 2052], eax
	mov eax, dword ptr [rsp + 968]
	mov dword ptr [r14 + rdx + 136], eax
	mov rax, qword ptr [rsp + 152]
	mov ecx, dword ptr [r14 + rdx + 140]
	add ecx, dword ptr [rsp + 900]
	lea rax, [rbx + rax + 9]
	mov dword ptr [r15 + 2180], ecx
	mov ecx, dword ptr [rsp + 972]
	mov dword ptr [r14 + rdx + 140], ecx
	neg dword ptr [r15 + 132]
	neg dword ptr [r15 + 388]
	neg dword ptr [r15 + 644]
	neg dword ptr [r15 + 900]
	neg dword ptr [r15 + 1156]
	neg dword ptr [r15 + 1412]
	neg dword ptr [r15 + 1668]
	neg dword ptr [r15 + 1924]
	neg dword ptr [r15 + 2180]
	mov edx, 576
	mov ecx, 577
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L137c50:
	cmp rdx, 37
	jb .L137c6a
	mov rdi, qword ptr [rsp + 64]
	dec ecx
	cmp dword ptr [rdi + 4*rdx - 4], 0
	lea rdx, [rdx - 1]
	je .L137c50
	jmp .L137c6f
.L137c6a:
	mov ecx, 36
.L137c6f:
	mov edx, 576
	mov edi, 32
	sub edx, ecx
	imul rcx, rdx, 954437177
	shr rcx, 34
	sub edi, ecx
	cmp byte ptr [rsp + 16], 2
	mov r14d, edi
	jne .L138012
	lea rdx, [rsp + 616]
	cmp edi, 3
	jb .L13837b
	mov r12, qword ptr [rsp + 136]
	lea rax, [r14 - 2]
	xor r15d, r15d
	mov dword ptr [rsp + 40], edi
	mov qword ptr [rsp + 224], rax
	jmp .L137ce5
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L137cd0:
	inc r15
	add r12, 72
	cmp qword ptr [rsp + 224], r15
	je .L138335
.L137ce5:
	lea rax, [rsp + 3312]
	lea rsi, [rsp + 832]
	lea ebx, [r15 + 2]
	lea rdi, [rax + r12]
	vzeroupper
	call III_imdct_s
	mov rax, qword ptr [rsp + 120]
	mov rdx, qword ptr [rsp + 24]
	mov rax, qword ptr [rax + 9280]
	mov ecx, dword ptr [rax + r12 + 144]
	add ecx, dword ptr [rsp + 832]
	mov dword ptr [rdx + 4*r15 - 2176], ecx
	mov ecx, dword ptr [rsp + 904]
	mov dword ptr [rax + r12 + 144], ecx
	mov ecx, dword ptr [rax + r12 + 148]
	add ecx, dword ptr [rsp + 836]
	mov dword ptr [rdx + 4*r15 - 2048], ecx
	mov ecx, dword ptr [rsp + 908]
	mov dword ptr [rax + r12 + 148], ecx
	mov ecx, dword ptr [rax + r12 + 152]
	add ecx, dword ptr [rsp + 840]
	mov dword ptr [rdx + 4*r15 - 1920], ecx
	mov ecx, dword ptr [rsp + 912]
	mov dword ptr [rax + r12 + 152], ecx
	mov ecx, dword ptr [rax + r12 + 156]
	add ecx, dword ptr [rsp + 844]
	mov dword ptr [rdx + 4*r15 - 1792], ecx
	mov ecx, dword ptr [rsp + 916]
	mov dword ptr [rax + r12 + 156], ecx
	mov ecx, dword ptr [rax + r12 + 160]
	add ecx, dword ptr [rsp + 848]
	mov dword ptr [rdx + 4*r15 - 1664], ecx
	mov ecx, dword ptr [rsp + 920]
	mov dword ptr [rax + r12 + 160], ecx
	mov ecx, dword ptr [rax + r12 + 164]
	add ecx, dword ptr [rsp + 852]
	mov dword ptr [rdx + 4*r15 - 1536], ecx
	mov ecx, dword ptr [rsp + 924]
	mov dword ptr [rax + r12 + 164], ecx
	mov ecx, dword ptr [rax + r12 + 168]
	add ecx, dword ptr [rsp + 856]
	mov dword ptr [rdx + 4*r15 - 1408], ecx
	mov ecx, dword ptr [rsp + 928]
	mov dword ptr [rax + r12 + 168], ecx
	mov ecx, dword ptr [rax + r12 + 172]
	add ecx, dword ptr [rsp + 860]
	mov dword ptr [rdx + 4*r15 - 1280], ecx
	mov ecx, dword ptr [rsp + 932]
	mov dword ptr [rax + r12 + 172], ecx
	mov ecx, dword ptr [rax + r12 + 176]
	add ecx, dword ptr [rsp + 864]
	mov dword ptr [rdx + 4*r15 - 1152], ecx
	mov ecx, dword ptr [rsp + 936]
	mov dword ptr [rax + r12 + 176], ecx
	mov ecx, dword ptr [rax + r12 + 180]
	add ecx, dword ptr [rsp + 868]
	mov dword ptr [rdx + 4*r15 - 1024], ecx
	mov ecx, dword ptr [rsp + 940]
	mov dword ptr [rax + r12 + 180], ecx
	mov ecx, dword ptr [rax + r12 + 184]
	add ecx, dword ptr [rsp + 872]
	mov dword ptr [rdx + 4*r15 - 896], ecx
	mov ecx, dword ptr [rsp + 944]
	mov dword ptr [rax + r12 + 184], ecx
	mov ecx, dword ptr [rax + r12 + 188]
	add ecx, dword ptr [rsp + 876]
	mov dword ptr [rdx + 4*r15 - 768], ecx
	mov ecx, dword ptr [rsp + 948]
	mov dword ptr [rax + r12 + 188], ecx
	mov ecx, dword ptr [rax + r12 + 192]
	add ecx, dword ptr [rsp + 880]
	mov dword ptr [rdx + 4*r15 - 640], ecx
	mov ecx, dword ptr [rsp + 952]
	mov dword ptr [rax + r12 + 192], ecx
	mov ecx, dword ptr [rax + r12 + 196]
	add ecx, dword ptr [rsp + 884]
	mov dword ptr [rdx + 4*r15 - 512], ecx
	mov ecx, dword ptr [rsp + 956]
	mov dword ptr [rax + r12 + 196], ecx
	mov ecx, dword ptr [rax + r12 + 200]
	add ecx, dword ptr [rsp + 888]
	mov dword ptr [rdx + 4*r15 - 384], ecx
	mov ecx, dword ptr [rsp + 960]
	mov dword ptr [rax + r12 + 200], ecx
	mov ecx, dword ptr [rax + r12 + 204]
	add ecx, dword ptr [rsp + 892]
	mov dword ptr [rdx + 4*r15 - 256], ecx
	mov ecx, dword ptr [rsp + 964]
	mov dword ptr [rax + r12 + 204], ecx
	mov ecx, dword ptr [rax + r12 + 208]
	add ecx, dword ptr [rsp + 896]
	mov dword ptr [rdx + 4*r15 - 128], ecx
	mov ecx, dword ptr [rsp + 968]
	mov dword ptr [rax + r12 + 208], ecx
	mov ecx, dword ptr [rax + r12 + 212]
	add ecx, dword ptr [rsp + 900]
	mov dword ptr [rdx + 4*r15], ecx
	mov ecx, dword ptr [rsp + 972]
	mov dword ptr [rax + r12 + 212], ecx
	test bl, 1
	je .L137cd0
	mov rax, qword ptr [rsp + 24]
	neg dword ptr [rax + 4*r15 - 2048]
	neg dword ptr [rax + 4*r15 - 1792]
	neg dword ptr [rax + 4*r15 - 1536]
	neg dword ptr [rax + 4*r15 - 1280]
	neg dword ptr [rax + 4*r15 - 1024]
	neg dword ptr [rax + 4*r15 - 768]
	neg dword ptr [rax + 4*r15 - 512]
	neg dword ptr [rax + 4*r15 - 256]
	neg dword ptr [rax + 4*r15]
	jmp .L137cd0
.L138012:
	lea rdx, [rsp + 616]
	cmp edi, 3
	jb .L13837b
	movzx eax, byte ptr [rax]
	mov r12, qword ptr [r12 + 9280]
	add r12, qword ptr [rsp + 136]
	mov ebx, 144
	xor r15d, r15d
	mov dword ptr [rsp + 40], edi
	mov dword ptr [rsp + 16], eax
	lea rax, [8*r14]
	lea rax, [rax + 8*rax]
	mov qword ptr [rsp + 152], rax
	jmp .L138075
	.byte 0x0f,0x1f,0x40,0x00
.L138060:
	add rbx, 72
	inc r15
	cmp qword ptr [rsp + 152], rbx
	je .L138335
.L138075:
	mov rcx, qword ptr [rsp + 64]
	mov edx, dword ptr [rsp + 16]
	lea eax, [r15 + 2]
	lea rsi, [rsp + 832]
	mov dword ptr [rsp + 224], eax
	lea rdi, [rcx + rbx]
	vzeroupper
	call III_imdct_l
	mov eax, dword ptr [r12 + rbx]
	add eax, dword ptr [rsp + 832]
	mov rcx, qword ptr [rsp + 24]
	mov dword ptr [rcx + 4*r15 - 2176], eax
	mov eax, dword ptr [rsp + 904]
	mov dword ptr [r12 + rbx], eax
	mov eax, dword ptr [r12 + rbx + 4]
	add eax, dword ptr [rsp + 836]
	mov dword ptr [rcx + 4*r15 - 2048], eax
	mov eax, dword ptr [rsp + 908]
	mov dword ptr [r12 + rbx + 4], eax
	mov eax, dword ptr [r12 + rbx + 8]
	add eax, dword ptr [rsp + 840]
	mov dword ptr [rcx + 4*r15 - 1920], eax
	mov eax, dword ptr [rsp + 912]
	mov dword ptr [r12 + rbx + 8], eax
	mov eax, dword ptr [r12 + rbx + 12]
	add eax, dword ptr [rsp + 844]
	mov dword ptr [rcx + 4*r15 - 1792], eax
	mov eax, dword ptr [rsp + 916]
	mov dword ptr [r12 + rbx + 12], eax
	mov eax, dword ptr [r12 + rbx + 16]
	add eax, dword ptr [rsp + 848]
	mov dword ptr [rcx + 4*r15 - 1664], eax
	mov eax, dword ptr [rsp + 920]
	mov dword ptr [r12 + rbx + 16], eax
	mov eax, dword ptr [r12 + rbx + 20]
	add eax, dword ptr [rsp + 852]
	mov dword ptr [rcx + 4*r15 - 1536], eax
	mov eax, dword ptr [rsp + 924]
	mov dword ptr [r12 + rbx + 20], eax
	mov eax, dword ptr [r12 + rbx + 24]
	add eax, dword ptr [rsp + 856]
	mov dword ptr [rcx + 4*r15 - 1408], eax
	mov eax, dword ptr [rsp + 928]
	mov dword ptr [r12 + rbx + 24], eax
	mov eax, dword ptr [r12 + rbx + 28]
	add eax, dword ptr [rsp + 860]
	mov dword ptr [rcx + 4*r15 - 1280], eax
	mov eax, dword ptr [rsp + 932]
	mov dword ptr [r12 + rbx + 28], eax
	mov eax, dword ptr [r12 + rbx + 32]
	add eax, dword ptr [rsp + 864]
	mov dword ptr [rcx + 4*r15 - 1152], eax
	mov eax, dword ptr [rsp + 936]
	mov dword ptr [r12 + rbx + 32], eax
	mov eax, dword ptr [r12 + rbx + 36]
	add eax, dword ptr [rsp + 868]
	mov dword ptr [rcx + 4*r15 - 1024], eax
	mov eax, dword ptr [rsp + 940]
	mov dword ptr [r12 + rbx + 36], eax
	mov eax, dword ptr [r12 + rbx + 40]
	add eax, dword ptr [rsp + 872]
	mov dword ptr [rcx + 4*r15 - 896], eax
	mov eax, dword ptr [rsp + 944]
	mov dword ptr [r12 + rbx + 40], eax
	mov eax, dword ptr [r12 + rbx + 44]
	add eax, dword ptr [rsp + 876]
	mov dword ptr [rcx + 4*r15 - 768], eax
	mov eax, dword ptr [rsp + 948]
	mov dword ptr [r12 + rbx + 44], eax
	mov eax, dword ptr [r12 + rbx + 48]
	add eax, dword ptr [rsp + 880]
	mov dword ptr [rcx + 4*r15 - 640], eax
	mov eax, dword ptr [rsp + 952]
	mov dword ptr [r12 + rbx + 48], eax
	mov eax, dword ptr [r12 + rbx + 52]
	add eax, dword ptr [rsp + 884]
	mov dword ptr [rcx + 4*r15 - 512], eax
	mov eax, dword ptr [rsp + 956]
	mov dword ptr [r12 + rbx + 52], eax
	mov eax, dword ptr [r12 + rbx + 56]
	add eax, dword ptr [rsp + 888]
	mov dword ptr [rcx + 4*r15 - 384], eax
	mov eax, dword ptr [rsp + 960]
	mov dword ptr [r12 + rbx + 56], eax
	mov eax, dword ptr [r12 + rbx + 60]
	add eax, dword ptr [rsp + 892]
	mov dword ptr [rcx + 4*r15 - 256], eax
	mov eax, dword ptr [rsp + 964]
	mov dword ptr [r12 + rbx + 60], eax
	mov eax, dword ptr [r12 + rbx + 64]
	add eax, dword ptr [rsp + 896]
	mov dword ptr [rcx + 4*r15 - 128], eax
	mov eax, dword ptr [rsp + 968]
	mov dword ptr [r12 + rbx + 64], eax
	mov eax, dword ptr [r12 + rbx + 68]
	add eax, dword ptr [rsp + 900]
	test byte ptr [rsp + 224], 1
	mov dword ptr [rcx + 4*r15], eax
	mov eax, dword ptr [rsp + 972]
	mov dword ptr [r12 + rbx + 68], eax
	je .L138060
	mov rax, qword ptr [rsp + 24]
	neg dword ptr [rax + 4*r15 - 2048]
	neg dword ptr [rax + 4*r15 - 1792]
	neg dword ptr [rax + 4*r15 - 1536]
	neg dword ptr [rax + 4*r15 - 1280]
	neg dword ptr [rax + 4*r15 - 1024]
	neg dword ptr [rax + 4*r15 - 768]
	neg dword ptr [rax + 4*r15 - 512]
	neg dword ptr [rax + 4*r15 - 256]
	neg dword ptr [rax + 4*r15]
	jmp .L138060
.L138335:
	vmovdqa ymm11, ymmword ptr [rsp + 352]
	vmovdqa ymm7, ymmword ptr [rip + mp3_block_aea8c0]
	vmovdqa ymm8, ymmword ptr [rip + mp3_block_aebc40]
	vmovdqa ymm6, ymmword ptr [rip + mp3_block_aed1c0]
	cmp dword ptr [rsp + 40], 31
	mov r12, qword ptr [rsp + 120]
	mov rbx, qword ptr [rsp + 56]
	lea rdx, [rsp + 616]
	lea rsi, [rsp + 588]
	ja .L1364aa
.L13837b:
	mov rcx, qword ptr [rsp + 192]
	lea rax, [r14 + 8*r14]
	lea rax, [rcx + 8*rax]
	add rax, qword ptr [r12 + 9280]
	jmp .L1383b1
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1383a0:
	inc r14
	add rax, 72
	cmp r14d, 32
	je .L1364aa
.L1383b1:
	mov ecx, dword ptr [rax - 68]
	mov dword ptr [r13 + 4*r14 - 1152], ecx
	mov dword ptr [rax - 68], 0
	mov ecx, dword ptr [rax - 64]
	mov dword ptr [r13 + 4*r14 - 1024], ecx
	mov dword ptr [rax - 64], 0
	mov ecx, dword ptr [rax - 60]
	mov dword ptr [r13 + 4*r14 - 896], ecx
	mov dword ptr [rax - 60], 0
	mov ecx, dword ptr [rax - 56]
	mov dword ptr [r13 + 4*r14 - 768], ecx
	mov dword ptr [rax - 56], 0
	mov ecx, dword ptr [rax - 52]
	mov dword ptr [r13 + 4*r14 - 640], ecx
	mov dword ptr [rax - 52], 0
	mov ecx, dword ptr [rax - 48]
	mov dword ptr [r13 + 4*r14 - 512], ecx
	mov dword ptr [rax - 48], 0
	mov ecx, dword ptr [rax - 44]
	mov dword ptr [r13 + 4*r14 - 384], ecx
	mov dword ptr [rax - 44], 0
	mov ecx, dword ptr [rax - 40]
	mov dword ptr [r13 + 4*r14 - 256], ecx
	mov dword ptr [rax - 40], 0
	mov ecx, dword ptr [rax - 36]
	mov dword ptr [r13 + 4*r14 - 128], ecx
	mov dword ptr [rax - 36], 0
	mov ecx, dword ptr [rax - 32]
	mov dword ptr [r13 + 4*r14], ecx
	mov dword ptr [rax - 32], 0
	mov ecx, dword ptr [rax - 28]
	mov dword ptr [r13 + 4*r14 + 128], ecx
	mov dword ptr [rax - 28], 0
	mov ecx, dword ptr [rax - 24]
	mov dword ptr [r13 + 4*r14 + 256], ecx
	mov dword ptr [rax - 24], 0
	mov ecx, dword ptr [rax - 20]
	mov dword ptr [r13 + 4*r14 + 384], ecx
	mov dword ptr [rax - 20], 0
	mov ecx, dword ptr [rax - 16]
	mov dword ptr [r13 + 4*r14 + 512], ecx
	mov dword ptr [rax - 16], 0
	mov ecx, dword ptr [rax - 12]
	mov dword ptr [r13 + 4*r14 + 640], ecx
	mov dword ptr [rax - 12], 0
	mov ecx, dword ptr [rax - 8]
	mov dword ptr [r13 + 4*r14 + 768], ecx
	mov dword ptr [rax - 8], 0
	mov ecx, dword ptr [rax - 4]
	mov dword ptr [r13 + 4*r14 + 896], ecx
	mov dword ptr [rax - 4], 0
	mov ecx, dword ptr [rax]
	mov dword ptr [r13 + 4*r14 + 1024], ecx
	mov dword ptr [rax], 0
	test r14b, 1
	je .L1383a0
	neg dword ptr [r13 + 4*r14 - 1024]
	neg dword ptr [r13 + 4*r14 - 768]
	neg dword ptr [r13 + 4*r14 - 512]
	neg dword ptr [r13 + 4*r14 - 256]
	neg dword ptr [r13 + 4*r14]
	neg dword ptr [r13 + 4*r14 + 256]
	neg dword ptr [r13 + 4*r14 + 512]
	neg dword ptr [r13 + 4*r14 + 768]
	neg dword ptr [r13 + 4*r14 + 1024]
	jmp .L1383a0
.L138541:
	test dword ptr [rsp + 328], 4096
	mov r8d, 1
	lea rdi, [rsp + 680]
	sete cl
	xor eax, eax
	test byte ptr [rsp + 204], cl
	lea rcx, [rsp + 3168]
	mov dword ptr [rsp + 204], 0
	jne .L133e6d
	jmp .L139033
.L138584:
	mov edx, dword ptr [r12 + 32]
	mov r8d, edx
	or r8d, 256
	mov dword ptr [r12 + 32], r8d
	cmp sil, 2
	jne .L1387c8
	xor r9d, r9d
	mov esi, 0
	mov r10d, 0
	lea r11, [rsp + 5472]
	mov r8d, 0
	mov dword ptr [rsp + 408], 0
	mov qword ptr [rsp + 400], 0
	test dil, 8
	je .L13884b
	xor esi, esi
	xor r10d, r10d
	lea r11, [rsp + 5472]
	xor r8d, r8d
	jmp .L138604
.L1385f1:
	xor ebx, ebx
.L1385f3:
	lea r11, [r11 + 4*rbx]
	add r10d, edi
	cmp r10d, 36
	jae .L138840
.L138604:
	mov edi, esi
	inc esi
	movzx edi, byte ptr [rax + rdi]
	test edi, edi
	je .L1385f1
	mov ebx, edi
	xor r14d, r14d
.L138615:
	cmp dword ptr [r11 + 4*r14], 0
	jne .L138626
	inc r14
	cmp rbx, r14
	jne .L138615
	jmp .L1385f3
.L138626:
	mov r8d, esi
	jmp .L1385f3
.L13862b:
	or byte ptr [r12 + 33], 2
	xor ecx, ecx
	xor edx, edx
	jmp .L138647
.L138637:
	inc ecx
	add edx, esi
	cmp edx, 576
	jae .L136410
.L138647:
	mov r8d, ecx
	movzx edi, byte ptr [rax + r8]
	cmp word ptr [rsp + 2*r8 + 832], 2
	movzx esi, dil
	jne .L138637
	test dil, dil
	je .L138637
	mov r8d, edx
	cmp dil, 8
	jae .L138674
	xor edi, edi
	jmp .L13876a
.L138674:
	mov r10d, esi
	mov edi, esi
	lea r9, [rsp + 4*r8 + 3168]
	xor r11d, r11d
	vmovdqa ymm5, ymm0
	shr r10d, 3
	and edi, -8
	shl r10d, 5
.L138693:
	vmovdqu ymm0, ymmword ptr [r9 + r11]
	vmovdqu ymm1, ymmword ptr [r9 + r11 + 2304]
	vpaddd ymm2, ymm1, ymm0
	vpsubd ymm0, ymm0, ymm1
	vpmovzxdq ymm3, xmm2
	vextracti128 xmm2, ymm2, 1
	vpmovzxdq ymm1, xmm0
	vextracti128 xmm0, ymm0, 1
	vpmovzxdq ymm2, xmm2
	vpmovzxdq ymm0, xmm0
	vpmuldq ymm3, ymm3, ymm5
	vpmuldq ymm1, ymm1, ymm5
	vpmuldq ymm2, ymm2, ymm5
	vpmuldq ymm0, ymm0, ymm5
	vpaddq ymm3, ymm11, ymm3
	vpaddq ymm1, ymm11, ymm1
	vpaddq ymm2, ymm11, ymm2
	vpsrlq ymm3, ymm3, 28
	vpaddq ymm0, ymm11, ymm0
	vpsrlq ymm1, ymm1, 28
	vextracti128 xmm4, ymm3, 1
	vpsrlq ymm2, ymm2, 28
	vpsrlq ymm0, ymm0, 28
	vshufps xmm3, xmm3, xmm4, 136
	vextracti128 xmm4, ymm2, 1
	vshufps xmm2, xmm2, xmm4, 136
	vextracti128 xmm4, ymm1, 1
	vmovups xmmword ptr [r9 + r11], xmm3
	vextracti128 xmm3, ymm0, 1
	vshufps xmm1, xmm1, xmm4, 136
	vshufps xmm0, xmm0, xmm3, 136
	vmovups xmmword ptr [r9 + r11 + 16], xmm2
	vmovups xmmword ptr [r9 + r11 + 2320], xmm0
	vmovups xmmword ptr [r9 + r11 + 2304], xmm1
	add r11, 32
	cmp r10, r11
	jne .L138693
	vmovdqa ymm0, ymm5
	cmp rdi, rsi
	je .L138637
.L13876a:
	lea r8, [rsp + 4*r8 + 3168]
.L138772:
	mov r9d, dword ptr [r8 + 4*rdi]
	mov r10d, dword ptr [r8 + 4*rdi + 2304]
	lea r11d, [r10 + r9]
	sub r9d, r10d
	movsxd r11, r11d
	movsxd r9, r9d
	imul r11, r11, 189812531
	imul r9, r9, 189812531
	add r11, 134217728
	add r9, 134217728
	shr r11, 28
	shr r9, 28
	mov dword ptr [r8 + 4*rdi], r11d
	mov dword ptr [r8 + 4*rdi + 2304], r9d
	inc rdi
	cmp rsi, rdi
	jne .L138772
	jmp .L138637
.L1387c8:
	xor esi, esi
	xor edi, edi
	lea r9, [rsp + 5472]
	xor r8d, r8d
	jmp .L1387eb
.L1387d9:
	xor r11d, r11d
.L1387dc:
	lea r9, [r9 + 4*r11]
	add edi, r10d
	cmp edi, 576
	jae .L138815
.L1387eb:
	mov r10d, esi
	inc esi
	movzx r10d, byte ptr [rax + r10]
	test r10d, r10d
	je .L1387d9
	mov r11d, r10d
	xor ebx, ebx
.L1387ff:
	cmp dword ptr [r9 + 4*rbx], 0
	jne .L138810
	inc rbx
	cmp r11, rbx
	jne .L1387ff
	jmp .L1387dc
.L138810:
	mov r8d, esi
	jmp .L1387dc
.L138815:
	mov r11, qword ptr [rsp + 56]
	test r8d, r8d
	je .L138b2a
	mov esi, ecx
	mov edi, r8d
	and esi, 65534
	cmp r8d, 8
	jae .L1388dd
	xor r8d, r8d
	jmp .L1389e0
.L138840:
	xor edi, edi
	cmp r10d, 575
	ja .L1388b4
.L13884b:
	mov ebx, esi
	xor edi, edi
	jmp .L138875
.L138851:
	xor r15d, r15d
.L138854:
	inc r9d
	add r10d, r14d
	mov r14d, 0
	lea r11, [r11 + 4*r15]
	cmp r9d, 3
	cmove r9d, r14d
	cmp r10d, 576
	jae .L1388ae
.L138875:
	mov r14d, ebx
	inc ebx
	movzx r14d, byte ptr [rax + r14]
	test r14d, r14d
	je .L138851
	mov r15d, r14d
	xor r12d, r12d
.L13888a:
	cmp dword ptr [r11 + 4*r12], 0
	jne .L13889b
	inc r12
	cmp r15, r12
	jne .L13888a
	jmp .L1388a7
.L13889b:
	mov edi, r9d
	mov dword ptr [rsp + 4*rdi + 400], ebx
	mov edi, ebx
.L1388a7:
	mov r12, qword ptr [rsp + 120]
	jmp .L138854
.L1388ae:
	test edi, edi
	cmovne r8d, esi
.L1388b4:
	mov r11, qword ptr [rsp + 56]
	test r8d, r8d
	je .L138adf
	mov r9d, ecx
	mov r10d, r8d
	and r9d, 65534
	cmp r8d, 8
	jae .L1388eb
	xor r8d, r8d
	jmp .L138ace
.L1388dd:
	cmp r8d, 64
	jae .L1388fd
	xor r8d, r8d
	jmp .L138986
.L1388eb:
	cmp r8d, 64
	jae .L1389f6
	xor r8d, r8d
	jmp .L138a77
.L1388fd:
	vmovd xmm0, esi
	mov r9d, edi
	mov r8d, edi
	xor r10d, r10d
	shr r9d, 6
	and r8d, -64
	shl r9, 7
	vpbroadcastw ymm0, xmm0
.L13891b:
	vmovdqu ymmword ptr [rsp + r10 + 832], ymm0
	vmovdqu ymmword ptr [rsp + r10 + 864], ymm0
	vmovdqu ymmword ptr [rsp + r10 + 896], ymm0
	vmovdqu ymmword ptr [rsp + r10 + 928], ymm0
	sub r10, -128
	cmp r9, r10
	jne .L13891b
	vmovdqa ymm11, ymmword ptr [rsp + 352]
	vmovdqa ymm7, ymmword ptr [rip + mp3_block_aea8c0]
	vmovdqa ymm8, ymmword ptr [rip + mp3_block_aebc40]
	vmovdqa ymm6, ymmword ptr [rip + mp3_block_aed1c0]
	mov r12, qword ptr [rsp + 120]
	mov r11, qword ptr [rsp + 56]
	cmp r8, rdi
	je .L138b2a
	test dil, 56
	je .L1389e0
.L138986:
	vmovd xmm0, esi
	mov r9, r8
	mov r8d, edi
	and r8d, -8
	vpbroadcastw xmm0, xmm0
.L138999:
	vmovdqa xmmword ptr [rsp + 2*r9 + 832], xmm0
	add r9, 8
	cmp r8, r9
	jne .L138999
	vmovdqa ymm11, ymmword ptr [rsp + 352]
	vmovdqa ymm7, ymmword ptr [rip + mp3_block_aea8c0]
	vmovdqa ymm8, ymmword ptr [rip + mp3_block_aebc40]
	vmovdqa ymm6, ymmword ptr [rip + mp3_block_aed1c0]
	mov r12, qword ptr [rsp + 120]
	mov r11, qword ptr [rsp + 56]
	cmp r8, rdi
	je .L138b2a
.L1389e0:
	mov word ptr [rsp + 2*r8 + 832], si
	inc r8
	cmp rdi, r8
	jne .L1389e0
	jmp .L138b2a
.L1389f6:
	vmovd xmm0, r9d
	mov r11d, r10d
	mov r8d, r10d
	xor ebx, ebx
	shr r11d, 6
	and r8d, -64
	shl r11, 7
	vpbroadcastw ymm0, xmm0
.L138a14:
	vmovdqu ymmword ptr [rsp + rbx + 832], ymm0
	vmovdqu ymmword ptr [rsp + rbx + 864], ymm0
	vmovdqu ymmword ptr [rsp + rbx + 896], ymm0
	vmovdqu ymmword ptr [rsp + rbx + 928], ymm0
	sub rbx, -128
	cmp r11, rbx
	jne .L138a14
	vmovdqa ymm11, ymmword ptr [rsp + 352]
	vmovdqa ymm7, ymmword ptr [rip + mp3_block_aea8c0]
	vmovdqa ymm8, ymmword ptr [rip + mp3_block_aebc40]
	vmovdqa ymm6, ymmword ptr [rip + mp3_block_aed1c0]
	mov r12, qword ptr [rsp + 120]
	mov r11, qword ptr [rsp + 56]
	cmp r8, r10
	je .L138adf
	test r10b, 56
	je .L138ace
.L138a77:
	vmovd xmm0, r9d
	mov r11, r8
	mov r8d, r10d
	and r8d, -8
	vpbroadcastw xmm0, xmm0
.L138a8b:
	vmovdqa xmmword ptr [rsp + 2*r11 + 832], xmm0
	add r11, 8
	cmp r8, r11
	jne .L138a8b
	vmovdqa ymm11, ymmword ptr [rsp + 352]
	vmovdqa ymm7, ymmword ptr [rip + mp3_block_aea8c0]
	vmovdqa ymm8, ymmword ptr [rip + mp3_block_aebc40]
	vmovdqa ymm6, ymmword ptr [rip + mp3_block_aed1c0]
	mov r12, qword ptr [rsp + 120]
	mov r11, qword ptr [rsp + 56]
	cmp r8, r10
	je .L138adf
.L138ace:
	mov word ptr [rsp + 2*r8 + 832], r9w
	inc r8
	cmp r10, r8
	jne .L138ace
.L138adf:
	cmp esi, edi
	jae .L138b2a
	mov r8d, ecx
	mov esi, esi
	mov edi, edi
	xor r9d, r9d
	and r8d, 65534
	jmp .L138b0f
.L138af6:
	inc r9d
	mov r10d, 0
	cmp r9d, 3
	cmove r9d, r10d
	inc rsi
	cmp rdi, rsi
	je .L138b2a
.L138b0f:
	mov r10d, r9d
	mov r10d, dword ptr [rsp + 4*r10 + 400]
	cmp rsi, r10
	jae .L138af6
	mov word ptr [rsp + 2*rsi + 832], r8w
	jmp .L138af6
.L138b2a:
	test edx, 4096
	jne .L138cd7
	xor edx, edx
	xor esi, esi
	jmp .L138b5c
.L138b3c:
	and r8d, 65534
	mov word ptr [rsp + 2*rdx + 832], r8w
.L138b4c:
	inc edx
	add esi, edi
	cmp esi, 576
	jae .L1363fe
.L138b5c:
	mov edx, edx
	movzx edi, byte ptr [rax + rdx]
	movzx r8d, word ptr [rsp + 2*rdx + 832]
	test r8b, 1
	je .L138b4c
	mov r9, qword ptr [rsp + 56]
	movzx r9d, byte ptr [r9 + rdx + 76]
	cmp r9, 6
	ja .L138b3c
	test rdi, rdi
	je .L138b4c
	mov r10d, 6
	lea r11, [rip + mp3_data_3496e60]
	sub r10d, r9d
	movsxd r8, dword ptr [r11 + 4*r9]
	movsxd r9, dword ptr [r11 + 4*r10]
	mov r11d, esi
	cmp dil, 8
	jae .L138bb0
	xor r10d, r10d
	jmp .L138c91
.L138bb0:
	vmovq xmm0, r8
	vmovq xmm1, r9
	mov r14d, edi
	mov r10d, edi
	vmovdqa ymm9, ymm6
	lea rbx, [rsp + 4*r11 + 3168]
	xor r15d, r15d
	shr r14d, 3
	and r10d, -8
	shl r14d, 5
	vpbroadcastq ymm0, xmm0
	vpbroadcastq ymm1, xmm1
.L138be5:
	vpmovsxdq ymm2, xmmword ptr [rbx + r15 + 16]
	vpmovsxdq ymm3, xmmword ptr [rbx + r15]
	vpmuldq ymm5, ymm0, ymm2
	vpmuldq ymm4, ymm0, ymm3
	vpmuldq ymm2, ymm1, ymm2
	vpmuldq ymm3, ymm1, ymm3
	vpaddq ymm5, ymm11, ymm5
	vpaddq ymm4, ymm11, ymm4
	vpaddq ymm3, ymm11, ymm3
	vpaddq ymm2, ymm11, ymm2
	vpsrlq ymm5, ymm5, 28
	vpsrlq ymm4, ymm4, 28
	vpsrlq ymm2, ymm2, 28
	vpsrlq ymm3, ymm3, 28
	vextracti128 xmm6, ymm5, 1
	vshufps xmm5, xmm5, xmm6, 136
	vextracti128 xmm6, ymm4, 1
	vshufps xmm4, xmm4, xmm6, 136
	vextracti128 xmm6, ymm3, 1
	vmovups xmmword ptr [rbx + r15 + 16], xmm5
	vextracti128 xmm5, ymm2, 1
	vshufps xmm3, xmm3, xmm6, 136
	vshufps xmm2, xmm2, xmm5, 136
	vmovups xmmword ptr [rbx + r15], xmm4
	vmovups xmmword ptr [rbx + r15 + 2320], xmm2
	vmovups xmmword ptr [rbx + r15 + 2304], xmm3
	add r15, 32
	cmp r14, r15
	jne .L138be5
	vmovdqa ymm6, ymm9
	cmp r10, rdi
	je .L138b4c
.L138c91:
	lea r11, [rsp + 4*r11 + 3168]
.L138c99:
	movsxd rbx, dword ptr [r11 + 4*r10]
	mov r14, rbx
	imul rbx, r9
	imul r14, r8
	add rbx, 134217728
	add r14, 134217728
	shr rbx, 28
	shr r14, 28
	mov dword ptr [r11 + 4*r10], r14d
	mov dword ptr [r11 + 4*r10 + 2304], ebx
	inc r10
	cmp rdi, r10
	jne .L138c99
	jmp .L138b4c
.L138cd7:
	movzx edx, word ptr [r11 + 64]
	lea rsi, [rip + mp3_data_3496de0]
	xor edi, edi
	and edx, 1
	imul rdx, rdx, 60
	add rdx, rsi
	xor esi, esi
	jmp .L138d14
.L138cf3:
	and r9d, 65534
	mov word ptr [rsp + 2*rsi + 832], r9w
.L138d03:
	inc esi
	add edi, r8d
	cmp edi, 576
	jae .L1363fe
.L138d14:
	mov esi, esi
	movzx r8d, byte ptr [rax + rsi]
	movzx r9d, word ptr [rsp + 2*rsi + 832]
	test r9b, 1
	je .L138d03
	mov r10, qword ptr [rsp + 56]
	cmp byte ptr [r10 + rsi + 192], 0
	jne .L138cf3
	test r8, r8
	je .L138d03
	mov r9, qword ptr [rsp + 56]
	movzx r11d, byte ptr [r9 + rsi + 76]
	mov r9d, edi
	test r11d, r11d
	je .L138d77
	mov r10d, r11d
	dec r10d
	shr r10d
	movsxd r10, dword ptr [rdx + 4*r10]
	test r11b, 1
	jne .L138d85
	cmp r8b, 8
	jae .L138e2d
	xor r11d, r11d
	jmp .L138eb9
.L138d77:
	cmp r8b, 32
	jae .L138d97
	xor r10d, r10d
	jmp .L138e0c
.L138d85:
	cmp r8b, 8
	jae .L138ee9
	xor r11d, r11d
	jmp .L138f7e
.L138d97:
	mov ebx, r8d
	mov r10d, r8d
	lea r11, [rsp + 5472]
	xor r14d, r14d
	shr ebx, 5
	and r10d, -32
	lea r11, [r11 + 4*r9 + 96]
	shl ebx, 7
.L138db7:
	vmovdqu ymm0, ymmword ptr [r11 + r14 - 2400]
	vmovdqu ymm1, ymmword ptr [r11 + r14 - 2368]
	vmovdqu ymm2, ymmword ptr [r11 + r14 - 2336]
	vmovdqu ymm3, ymmword ptr [r11 + r14 - 2304]
	vmovdqu ymmword ptr [r11 + r14 - 96], ymm0
	vmovdqu ymmword ptr [r11 + r14 - 64], ymm1
	vmovdqu ymmword ptr [r11 + r14 - 32], ymm2
	vmovdqu ymmword ptr [r11 + r14], ymm3
	sub r14, -128
	cmp rbx, r14
	jne .L138db7
	cmp r10, r8
	je .L138d03
.L138e0c:
	lea r9, [rsp + 4*r9 + 3168]
.L138e14:
	mov r11d, dword ptr [r9 + 4*r10]
	mov dword ptr [r9 + 4*r10 + 2304], r11d
	inc r10
	cmp r8, r10
	jne .L138e14
	jmp .L138d03
.L138e2d:
	vmovq xmm0, r10
	mov r14d, r8d
	mov r11d, r8d
	lea rbx, [rsp + 4*r9 + 3168]
	xor r15d, r15d
	shr r14d, 3
	and r11d, -8
	shl r14d, 5
	vpbroadcastq ymm0, xmm0
.L138e54:
	vpmovsxdq ymm1, xmmword ptr [rbx + r15]
	vpmovsxdq ymm2, xmmword ptr [rbx + r15 + 16]
	vpmuldq ymm2, ymm0, ymm2
	vpmuldq ymm1, ymm0, ymm1
	vpaddq ymm1, ymm11, ymm1
	vpaddq ymm2, ymm11, ymm2
	vpsrlq ymm2, ymm2, 28
	vpsrlq ymm1, ymm1, 28
	vextracti128 xmm3, ymm1, 1
	vextracti128 xmm4, ymm2, 1
	vshufps xmm1, xmm1, xmm3, 136
	vshufps xmm2, xmm2, xmm4, 136
	vmovups xmmword ptr [rbx + r15 + 2320], xmm2
	vmovups xmmword ptr [rbx + r15 + 2304], xmm1
	add r15, 32
	cmp r14, r15
	jne .L138e54
	cmp r11, r8
	je .L138d03
.L138eb9:
	lea r9, [rsp + 4*r9 + 3168]
.L138ec1:
	movsxd rbx, dword ptr [r9 + 4*r11]
	imul rbx, r10
	add rbx, 134217728
	shr rbx, 28
	mov dword ptr [r9 + 4*r11 + 2304], ebx
	inc r11
	cmp r8, r11
	jne .L138ec1
	jmp .L138d03
.L138ee9:
	vmovq xmm0, r10
	mov r14d, r8d
	mov r11d, r8d
	lea rbx, [rsp + 4*r9 + 3168]
	xor r15d, r15d
	shr r14d, 3
	and r11d, -8
	shl r14d, 5
	vpbroadcastq ymm0, xmm0
.L138f10:
	vpmovzxdq ymm1, xmmword ptr [rbx + r15 + 16]
	vpmovzxdq ymm2, xmmword ptr [rbx + r15]
	vmovdqu ymm3, ymmword ptr [rbx + r15]
	vpmuldq ymm2, ymm0, ymm2
	vpmuldq ymm1, ymm0, ymm1
	vpaddq ymm1, ymm11, ymm1
	vpaddq ymm2, ymm11, ymm2
	vpsrlq ymm2, ymm2, 28
	vpsrlq ymm1, ymm1, 28
	vextracti128 xmm4, ymm1, 1
	vextracti128 xmm5, ymm2, 1
	vshufps xmm1, xmm1, xmm4, 136
	vshufps xmm2, xmm2, xmm5, 136
	vmovups xmmword ptr [rbx + r15], xmm2
	vmovups xmmword ptr [rbx + r15 + 16], xmm1
	vmovdqu ymmword ptr [rbx + r15 + 2304], ymm3
	add r15, 32
	cmp r14, r15
	jne .L138f10
	cmp r11, r8
	je .L138d03
.L138f7e:
	lea r9, [rsp + 4*r9 + 3168]
.L138f86:
	movsxd rbx, dword ptr [r9 + 4*r11]
	mov r14, rbx
	imul r14, r10
	add r14, 134217728
	shr r14, 28
	mov dword ptr [r9 + 4*r11], r14d
	mov dword ptr [r9 + 4*r11 + 2304], ebx
	inc r11
	cmp r8, r11
	jne .L138f86
	jmp .L138d03
.L138fb5:
	xor r14d, r14d
	mov dword ptr [r12 + 104], 0
	jmp .L138fc6
.L138fc3:
	mov r14d, esi
.L138fc6:
	mov edi, r14d
	add rdi, qword ptr [r12 + 96]
	mov rsi, qword ptr [r12 + 48]
	mov r14, rdx
	mov edx, r14d
	sub rsi, rdx
	vzeroupper
	call qword ptr [rip + memcpy_ptr]
	add dword ptr [r12 + 104], r14d
	mov eax, ebx
	jmp .L1390a1
.L138ff1:
	mov rsi, qword ptr [rsp + 144]
	mov r15d, dword ptr [rsp + 188]
	mov rdx, r12
	mov dword ptr [rsi + 112], 565
	mov r12, rsi
	mov r14d, r15d
	sub r14d, edx
	ja .L133d0e
	jmp .L13907f
.L13901c:
	mov r9d, 567
.L139022:
	mov rax, qword ptr [rsp + 144]
	mov dword ptr [rax + 112], r9d
	mov eax, 4294967295
.L139033:
	vmovdqa xmm0, xmmword ptr [rsp + 80]
	mov ecx, dword ptr [rsp + 332]
	sub ecx, dword ptr [rsp + 304]
	mov r12, qword ptr [rsp + 144]
	mov r15d, dword ptr [rsp + 188]
	mov rdx, qword ptr [rsp + 536]
	vmovdqu xmmword ptr [r12 + 72], xmm0
	mov dword ptr [r12 + 88], ecx
	mov rcx, qword ptr [rsp + 288]
	mov r14d, r15d
	sub r14d, edx
	ja .L133d0e
.L13907f:
	mov rsi, qword ptr [r12 + 48]
	mov rdi, qword ptr [r12 + 96]
	mov edx, r15d
	mov ebx, eax
	sub rsi, rdx
	vzeroupper
	call qword ptr [rip + memcpy_ptr]
	mov eax, ebx
	mov dword ptr [r12 + 104], r15d
.L1390a1:
	lea rsp, [rbp - 40]
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L1390b0:
	mov r9d, 569
	jmp .L139022
	int3
	int3
	int3
	int3
	int3
	.size mad_layer_III, . - mad_layer_III
.endif

// Long block inverse transform of Layer III.
.ifndef FROM_C_III_imdct_l
	.section .text.III_imdct_l,"ax",@progbits
	.globl III_imdct_l
	.type III_imdct_l,@function
III_imdct_l:
	push rbp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 104
	movsxd rax, dword ptr [rdi + 8]
	mov qword ptr [rsp + 96], rsi
	mov dword ptr [rsp - 68], edx
	vpxor xmm4, xmm4, xmm4
	imul rax, rax, 524144928
	add rax, 134217728
	shr rax, 28
	mov r8, rax
	mov qword ptr [rsp - 16], rax
	movsxd rax, dword ptr [rdi + 12]
	imul rax, rax, 512022889
	add rax, 134217728
	mov rcx, rax
	movsxd rax, dword ptr [rdi + 20]
	shr rcx, 28
	mov r9, rcx
	mov qword ptr [rsp], rcx
	imul rax, rax, 476210315
	add rax, 134217728
	shr rax, 28
	mov rsi, rax
	mov qword ptr [rsp + 40], rax
	movsxd rax, dword ptr [rdi + 24]
	imul rax, rax, 452792335
	add rax, 134217728
	shr rax, 28
	mov rdx, rax
	mov qword ptr [rsp + 24], rax
	movsxd rax, dword ptr [rdi + 44]
	imul rax, rax, 288460531
	add rax, 134217728
	shr rax, 28
	mov r11, rax
	mov qword ptr [rsp + 32], rax
	movsxd rax, dword ptr [rdi + 48]
	imul rax, rax, 247899399
	add rax, 134217728
	mov rcx, rax
	movsxd rax, dword ptr [rdi + 56]
	shr rcx, 28
	mov r10, rcx
	mov qword ptr [rsp + 48], rcx
	imul rax, rax, 161440197
	add rax, 134217728
	shr rax, 28
	mov rbx, rax
	mov qword ptr [rsp + 8], rax
	movsxd rax, dword ptr [rdi + 60]
	lea r13d, [rbx + r9]
	imul rax, rax, 116200133
	add rax, 134217728
	shr rax, 28
	lea ecx, [rax + r8]
	mov qword ptr [rsp - 8], rax
	lea eax, [r10 + rsi]
	lea r10d, [r11 + rdx]
	movabs r8, 1152921504141903128
	lea r14d, [rcx + r10]
	sub r10d, ecx
	movsxd rcx, dword ptr [rdi + 4]
	lea ebx, [r13 + rax]
	sub r13d, eax
	mov r9d, r13d
	imul rax, rcx, 532277907
	movsxd rcx, dword ptr [rdi + 28]
	add rax, 134217728
	shr rax, 28
	mov rdx, rax
	mov qword ptr [rsp + 80], rax
	imul rax, rcx, 425928331
	movsxd rcx, dword ptr [rdi + 40]
	imul rsi, rcx, 326826304
	movsxd rcx, dword ptr [rdi + 64]
	add rax, 134217728
	shr rax, 28
	mov qword ptr [rsp - 96], rax
	imul rcx, rcx, 70075716
	add rsi, 134217728
	shr rsi, 28
	mov qword ptr [rsp - 128], rsi
	add rcx, 134217728
	shr rcx, 28
	mov qword ptr [rsp - 104], rcx
	lea ebp, [rcx + rdx]
	lea ecx, [rsi + rax]
	lea edx, [rbp + rcx]
	sub ebp, ecx
	movsxd rcx, dword ptr [rdi]
	imul r12, rcx, 536359930
	movsxd rcx, dword ptr [rdi + 32]
	imul r15, rcx, 395822756
	movsxd rcx, dword ptr [rdi + 36]
	add r12, 134217728
	shr r12, 28
	imul rax, rcx, 362704731
	movsxd rcx, dword ptr [rdi + 68]
	add r15, 134217728
	shr r15, 28
	imul r11, rcx, 23417980
	add rax, 134217728
	shr rax, 28
	lea esi, [rax + r15]
	mov qword ptr [rsp - 24], rax
	sub r15d, dword ptr [rsp - 24]
	add r11, 134217728
	shr r11, 28
	lea ecx, [r11 + r12]
	sub r12d, r11d
	lea eax, [rcx + rsi]
	sub esi, ecx
	mov ecx, ebx
	sub ecx, r14d
	sub r9d, esi
	mov dword ptr [rsp - 120], ecx
	lea ecx, [r14 + rbx]
	sub ebx, eax
	sub r14d, eax
	add ecx, eax
	mov eax, r13d
	movsxd rbx, ebx
	sub eax, r10d
	mov qword ptr [rsp - 88], rcx
	add eax, esi
	add esi, r10d
	add r10d, r13d
	mov dword ptr [rsp - 76], eax
	movsxd rax, dword ptr [rdi + 16]
	movsxd rsi, esi
	imul rcx, rax, 496004047
	movsxd rax, dword ptr [rdi + 52]
	imul rax, rax, 205451603
	add rcx, 134217728
	shr rcx, 28
	mov qword ptr [rsp - 64], rcx
	add rax, 134217728
	shr rax, 28
	add ecx, eax
	mov qword ptr [rsp + 56], rax
	movsxd rax, r14d
	lea edi, [rdx + rcx]
	add ecx, ecx
	imul rax, rax, 504493634
	sub ecx, edx
	lea rdx, [r8 + 371717192]
	imul rbx, rdx
	mov qword ptr [rsp + 16], rdx
	mov edx, ecx
	add rax, 134217728
	shr rax, 28
	add rbx, 134217728
	lea r14d, [rcx + rax]
	shr rbx, 28
	add eax, ebx
	sub edx, eax
	movsxd rax, r9d
	movsxd r9, ebp
	mov rbp, r8
	mov dword ptr [rsp - 108], edx
	lea rdx, [r8 - 63770789]
	imul r9, r8
	imul rax, rdx
	mov qword ptr [rsp - 48], rdx
	lea rdx, [r8 + 281323182]
	imul rsi, rdx
	mov qword ptr [rsp - 40], rdx
	add r9, 134217728
	add rax, 134217728
	shr r9, 28
	add rsi, 134217728
	shr rax, 28
	mov edx, r9d
	shr rsi, 28
	lea r8d, [r9 + rax]
	add eax, esi
	sub edx, eax
	mov rax, qword ptr [rsp - 88]
	mov dword ptr [rsp - 112], edx
	lea edx, [rax + rdi]
	add edi, edi
	sub eax, edi
	mov dword ptr [rsp - 72], edx
	lea rdx, [rbp + 119849878]
	mov qword ptr [rsp - 88], rax
	movsxd rax, r10d
	mov qword ptr [rsp - 56], rdx
	imul rax, rdx
	lea rdx, [rbp + 53676869]
	mov qword ptr [rsp - 32], rdx
	add rax, 134217728
	shr rax, 28
	add r9d, eax
	sub eax, r8d
	mov r8, qword ptr [rsp + 40]
	sub r8d, dword ptr [rsp + 48]
	mov qword ptr [rsp + 64], rax
	movsxd rax, dword ptr [rsp - 120]
	add r9d, esi
	mov rsi, qword ptr [rsp]
	sub esi, dword ptr [rsp + 8]
	mov qword ptr [rsp + 88], r9
	imul rax, rdx
	mov rdx, qword ptr [rsp + 24]
	sub edx, dword ptr [rsp + 32]
	add rax, 134217728
	shr rax, 28
	movsxd rdx, edx
	add ecx, eax
	sub eax, r14d
	imul r10, rdx, 226891452
	mov qword ptr [rsp + 72], rax
	movsxd rax, r12d
	mov qword ptr [rsp - 120], rcx
	mov rcx, qword ptr [rsp - 16]
	sub ecx, dword ptr [rsp - 8]
	imul r9, rax, 534827956
	movsxd rax, esi
	imul rdi, rax, 439778905
	movsxd rax, r8d
	imul rax, rax, 307936504
	add r10, 134217728
	shr r10, 28
	add r9, 134217728
	add rdi, 134217728
	shr r9, 28
	add rax, 134217728
	shr rdi, 28
	shr rax, 28
	lea r8d, [rdi + rax]
	sub edi, eax
	movsxd rax, ecx
	mov rcx, qword ptr [rsp - 120]
	imul rax, rax, 486570288
	mov r11d, edi
	mov edx, edi
	add ecx, ebx
	add rax, 134217728
	mov qword ptr [rsp - 120], rcx
	mov rcx, qword ptr [rsp - 96]
	sub ecx, dword ptr [rsp - 128]
	shr rax, 28
	lea r13d, [rax + r10]
	sub r10d, eax
	movsxd rax, r15d
	movabs r15, 1152921504141903128
	imul rax, rax, 46791383
	sub r11d, r10d
	add rax, 134217728
	shr rax, 28
	lea ebp, [r9 + rax]
	sub eax, r9d
	add r11d, eax
	sub edx, eax
	add eax, r10d
	add r10d, edi
	mov rdi, qword ptr [rsp + 80]
	sub edi, dword ptr [rsp - 104]
	movsxd r14, eax
	movsxd r9, r10d
	movsxd rsi, edx
	mov rdx, qword ptr [rsp - 64]
	movsxd r10, dword ptr [rsp - 76]
	sub edx, dword ptr [rsp + 56]
	movsxd r11, r11d
	imul rsi, qword ptr [rsp - 48]
	imul r9, qword ptr [rsp - 56]
	imul r14, qword ptr [rsp - 40]
	imul r11, r15
	movsxd rax, edi
	imul r10, r15
	imul rdi, rax, 518577479
	movsxd rax, ecx
	add r11, 134217728
	imul rbx, rax, 138952417
	shr r11, 28
	add rsi, 134217728
	add r9, 134217728
	add r14, 134217728
	add r10, 134217728
	add rdi, 134217728
	shr rsi, 28
	shr r9, 28
	shr r14, 28
	shr r10, 28
	add rbx, 134217728
	shr rdi, 28
	shr rbx, 28
	lea eax, [rdi + rbx]
	sub edi, ebx
	movsxd rbx, edi
	lea edi, [r13 + r8]
	imul rbx, r15
	mov r15d, r8d
	sub r8d, ebp
	add edi, ebp
	movsxd r12, r8d
	sub r15d, r13d
	movsxd r8, edx
	sub r13d, ebp
	imul r12, qword ptr [rsp + 16]
	movsxd rbp, r15d
	imul r15, r8, 379625062
	imul rbp, qword ptr [rsp - 32]
	add rbx, 134217728
	shr rbx, 28
	add r15, 134217728
	lea r8d, [rbx + r9]
	shr r15, 28
	add r8d, r14d
	lea ecx, [rax + r15]
	add r15d, r15d
	sub r15d, eax
	movsxd rax, r13d
	lea r13d, [rdi + rcx]
	add r12, 134217728
	mov qword ptr [rsp - 128], rcx
	imul rdx, rax, 504493634
	lea eax, [r13 + rbx]
	add rbp, 134217728
	shr r12, 28
	add eax, esi
	shr rbp, 28
	add esi, r14d
	sub r9d, eax
	lea ecx, [r15 + rbp]
	add ecx, r12d
	mov r14d, r9d
	add rdx, 134217728
	mov dword ptr [rsp - 96], ecx
	shr r14d, 31
	shr rdx, 28
	add r14d, r9d
	lea eax, [r15 + rdx]
	add r12d, edx
	sar r14d
	add eax, r9d
	sub ebp, eax
	mov rax, qword ptr [rsp - 128]
	sub r11d, ebp
	add r12d, r11d
	mov edx, r11d
	sub r15d, r12d
	mov r12d, r13d
	shr edx, 31
	add esi, r15d
	shr r12d, 31
	add edx, r11d
	sub ebx, esi
	mov esi, dword ptr [rsp - 108]
	add r12d, r13d
	sar edx
	lea eax, [rbx + 2*rax]
	sar r12d
	sub edi, eax
	mov eax, dword ptr [rsp - 72]
	mov r11d, edi
	sub r8d, edi
	mov r9d, esi
	shr r11d, 31
	shr r9d, 31
	add r11d, edi
	mov edi, r8d
	mov ecx, eax
	add r9d, esi
	mov esi, r15d
	shr edi, 31
	sar r11d
	shr ecx, 31
	shr esi, 31
	add edi, r8d
	sar r9d
	add ecx, eax
	mov rax, qword ptr [rsp + 64]
	add esi, r15d
	sar edi
	mov dword ptr [rsp - 128], ecx
	mov rcx, qword ptr [rsp + 72]
	mov dword ptr [rsp - 108], esi
	mov esi, dword ptr [rsp - 112]
	mov r13d, eax
	shr r13d, 31
	add r13d, eax
	mov eax, ecx
	shr eax, 31
	sar r13d
	add eax, ecx
	mov ecx, ebp
	shr ecx, 31
	sar eax
	add ecx, ebp
	mov ebp, ebx
	mov dword ptr [rsp - 104], ecx
	mov ecx, r10d
	shr ebp, 31
	shr ecx, 31
	add ebp, ebx
	add ecx, r10d
	mov r10d, esi
	sar ebp
	shr r10d, 31
	sar ecx
	add r10d, esi
	mov rsi, qword ptr [rsp - 88]
	mov dword ptr [rsp - 112], r10d
	mov r10d, dword ptr [rsp - 96]
	mov ebx, esi
	shr ebx, 31
	sub r10d, r8d
	add ebx, esi
	mov rsi, qword ptr [rsp + 88]
	sar ebx
	mov r15d, esi
	shr r15d, 31
	add r15d, esi
	mov rsi, qword ptr [rsp - 120]
	sar r15d
	mov r8d, esi
	shr r8d, 31
	add r8d, esi
	mov esi, r10d
	shr r10d, 31
	add r10d, esi
	mov esi, dword ptr [rsp - 128]
	sar r8d
	mov dword ptr [rsp - 120], r10d
	mov r10d, dword ptr [rsp - 104]
	sar esi
	sub r12d, esi
	sar r10d
	mov dword ptr [rsp - 128], esi
	sub r13d, r12d
	mov esi, r12d
	sub r14d, r13d
	sub eax, r14d
	vmovd xmm0, eax
	sub r10d, eax
	mov eax, dword ptr [rsp - 128]
	mov r12d, r10d
	mov r10d, dword ptr [rsp - 112]
	sub ecx, r12d
	vpinsrd xmm0, xmm0, r14d, 1
	mov r14d, dword ptr [rsp - 108]
	sub edx, ecx
	sub r9d, edx
	vpinsrd xmm0, xmm0, r13d, 2
	neg eax
	sar r10d
	vpinsrd xmm2, xmm0, esi, 3
	vmovd xmm0, r9d
	mov esi, dword ptr [rsp - 120]
	sar r14d
	sub r14d, r9d
	vpinsrd xmm0, xmm0, edx, 1
	mov rdx, qword ptr [rsp + 96]
	mov r9d, dword ptr [rsp - 68]
	sub r10d, r14d
	vpinsrd xmm3, xmm0, ecx, 2
	sar esi
	sub ebp, r10d
	vpinsrd xmm3, xmm3, r12d, 3
	sub ebx, ebp
	vinserti128 ymm2, ymm3, xmm2, 1
	vpxor xmm3, xmm3, xmm3
	sub r11d, ebx
	mov dword ptr [rdx], r14d
	mov dword ptr [rdx + 4], r10d
	mov dword ptr [rdx + 8], ebp
	mov dword ptr [rdx + 12], ebx
	sub r15d, r11d
	vpsubd ymm2, ymm3, ymm2
	mov dword ptr [rdx + 16], r11d
	sub edi, r15d
	vpshufd ymm3, ymm2, 27
	mov dword ptr [rdx + 20], r15d
	sub r8d, edi
	vpermq ymm3, ymm3, 78
	mov dword ptr [rdx + 24], edi
	vmovd xmm0, r8d
	sub esi, r8d
	mov dword ptr [rdx + 28], r8d
	mov ecx, esi
	mov dword ptr [rdx + 32], esi
	neg ecx
	vpinsrd xmm0, xmm0, edi, 1
	mov dword ptr [rdx + 36], ecx
	vpinsrd xmm0, xmm0, r15d, 2
	vpinsrd xmm0, xmm0, r11d, 3
	vpsubd xmm1, xmm4, xmm0
	vmovd xmm0, ebx
	vmovdqu xmmword ptr [rdx + 40], xmm1
	vpinsrd xmm0, xmm0, ebp, 1
	vpinsrd xmm0, xmm0, r10d, 2
	vpinsrd xmm0, xmm0, r14d, 3
	vpsubd xmm0, xmm4, xmm0
	vmovdqu xmmword ptr [rdx + 56], xmm0
	vmovdqu ymmword ptr [rdx + 72], ymm2
	mov dword ptr [rdx + 104], eax
	mov dword ptr [rdx + 108], eax
	vmovdqu ymmword ptr [rdx + 112], ymm3
	test r9d, r9d
	je .L139c40
	cmp r9d, 1
	je .L139a9f
	cmp r9d, 3
	jne .L139e3d
	vpxor xmm0, xmm0, xmm0
	vpmovzxdq xmm1, xmm1
	vpmuldq xmm1, xmm1, xmmword ptr [rip + mp3_block_ab88f0]
	mov qword ptr [rdx + 16], 0
	vmovdqu xmmword ptr [rdx], xmm0
	vmovd xmm0, edi
	vpinsrd xmm0, xmm0, r8d, 1
	vpinsrd xmm0, xmm0, esi, 2
	vpinsrd xmm0, xmm0, ecx, 3
	vpmovzxdq ymm0, xmm0
	vpmuldq ymm3, ymm0, ymmword ptr [rip + mp3_block_aea080]
	vpbroadcastq ymm0, qword ptr [rip + mp3_long_aee468]
	vpaddq xmm1, xmm1, xmm0
	vpsrlq xmm1, xmm1, 28
	vpshufd xmm1, xmm1, 232
	vpaddq ymm3, ymm3, ymm0
	vpsrlq ymm3, ymm3, 28
	vextracti128 xmm4, ymm3, 1
	vshufps xmm3, xmm3, xmm4, 136
	vmovups xmmword ptr [rdx + 24], xmm3
	vpmovzxdq ymm3, xmm2
	vextracti128 xmm2, ymm2, 1
	vpmuldq ymm3, ymm3, ymmword ptr [rip + mp3_block_ae7d60]
	vmovq qword ptr [rdx + 40], xmm1
	vpmovsxdq ymm2, xmm2
	vpmuldq ymm1, ymm2, ymmword ptr [rip + mp3_block_aecea0]
	vpaddq ymm3, ymm3, ymm0
	vpaddq ymm1, ymm1, ymm0
	vpsrlq ymm3, ymm3, 28
	vextracti128 xmm4, ymm3, 1
	vpsrlq ymm1, ymm1, 28
	vshufps xmm3, xmm3, xmm4, 136
	vextracti128 xmm4, ymm1, 1
	vshufps xmm1, xmm1, xmm4, 136
	vmovups xmmword ptr [rdx + 72], xmm3
	vmovd xmm3, eax
	vmovups xmmword ptr [rdx + 88], xmm1
	vmovq xmm1, qword ptr [rdx + 120]
	vpinsrd xmm3, xmm3, dword ptr [rdx + 116], 1
	movsxd rax, dword ptr [rdx + 128]
	movsxd rcx, dword ptr [rdx + 132]
	vmovq xmm4, rcx
	vpbroadcastq ymm4, xmm4
	vpunpcklqdq xmm1, xmm3, xmm1
	vmovq xmm3, rax
	vpmovsxdq ymm1, xmm1
	vpbroadcastq ymm3, xmm3
	vperm2i128 ymm3, ymm1, ymm3, 49
	vpblendd ymm1, ymm1, ymm2, 240
	vpermq ymm1, ymm1, 112
	vpmuldq ymm1, ymm1, ymmword ptr [rip + mp3_block_aec580]
	vpblendd ymm3, ymm3, ymm4, 192
	vpmuldq ymm2, ymm3, ymmword ptr [rip + mp3_block_aea300]
	vpaddq ymm2, ymm2, ymm0
	vpaddq ymm0, ymm1, ymm0
	vpsrlq ymm1, ymm2, 28
	vpsrlq ymm0, ymm0, 28
	vextracti128 xmm2, ymm1, 1
	vextracti128 xmm3, ymm0, 1
	vshufps xmm1, xmm1, xmm2, 136
	vshufps xmm0, xmm0, xmm3, 136
	vmovups xmmword ptr [rdx + 104], xmm0
	vmovups xmmword ptr [rdx + 120], xmm1
	movsxd rax, dword ptr [rdx + 136]
	imul rax, rax, 35037858
	add rax, 134217728
	shr rax, 28
	mov dword ptr [rdx + 136], eax
	movsxd rax, dword ptr [rdx + 140]
	imul rax, rax, 11708990
	add rax, 134217728
	shr rax, 28
	mov dword ptr [rdx + 140], eax
	jmp .L139e3d
.L139a9f:
	vmovd xmm2, r14d
	vmovd xmm3, r11d
	vpermq ymm1, ymm1, 208
	lea rax, [rdx + 120]
	vpinsrd xmm2, xmm2, r10d, 1
	vpinsrd xmm3, xmm3, r15d, 1
	vpinsrd xmm2, xmm2, ebp, 2
	vpinsrd xmm3, xmm3, edi, 2
	vpinsrd xmm2, xmm2, ebx, 3
	vpinsrd xmm3, xmm3, r8d, 3
	vpmovzxdq ymm2, xmm2
	vpmuldq ymm4, ymm2, ymmword ptr [rip + mp3_block_ae7f20]
	vpmovzxdq ymm3, xmm3
	vpmuldq ymm3, ymm3, ymmword ptr [rip + mp3_block_ae9cc0]
	vpbroadcastq ymm2, qword ptr [rip + mp3_long_aee468]
	vpaddq ymm4, ymm4, ymm2
	vpaddq ymm3, ymm3, ymm2
	vpsrlq ymm4, ymm4, 28
	vpsrlq ymm3, ymm3, 28
	vextracti128 xmm5, ymm4, 1
	vshufps xmm4, xmm4, xmm5, 136
	vextracti128 xmm5, ymm3, 1
	vshufps xmm3, xmm3, xmm5, 136
	vmovups xmmword ptr [rdx], xmm4
	vpbroadcastq ymm4, xmm0
	vmovups xmmword ptr [rdx + 16], xmm3
	vmovd xmm3, esi
	vpinsrd xmm3, xmm3, ecx, 1
	vpextrd ecx, xmm0, 2
	vpblendd xmm3, xmm1, xmm3, 3
	vpunpcklqdq ymm1, ymm1, ymm4
	vextracti128 xmm1, ymm1, 1
	vpmovzxdq ymm3, xmm3
	vpmuldq ymm3, ymm3, ymmword ptr [rip + mp3_block_aecec0]
	movsxd rcx, ecx
	vpmovzxdq ymm1, xmm1
	vpmuldq ymm1, ymm1, ymmword ptr [rip + mp3_block_aeab40]
	imul rcx, rcx, 266138953
	add rcx, 134217728
	shr rcx, 28
	vpaddq ymm3, ymm3, ymm2
	vpaddq ymm1, ymm1, ymm2
	vpsrlq ymm3, ymm3, 28
	vpsrlq ymm1, ymm1, 28
	vextracti128 xmm4, ymm3, 1
	vextracti128 xmm5, ymm1, 1
	vshufps xmm3, xmm3, xmm4, 136
	vshufps xmm1, xmm1, xmm5, 136
	vmovups xmmword ptr [rdx + 32], xmm3
	vmovups xmmword ptr [rdx + 48], xmm1
	mov dword ptr [rdx + 64], ecx
	movsxd rcx, dword ptr [rdx + 68]
	imul rcx, rcx, 268179965
	add rcx, 134217728
	shr rcx, 28
	mov dword ptr [rdx + 68], ecx
	vpmovzxdq ymm0, xmmword ptr [rdx + 96]
	vpmuldq ymm0, ymm0, ymmword ptr [rip + mp3_block_ae8b20]
	vpaddq ymm0, ymm0, ymm2
	vpsrlq ymm0, ymm0, 28
	vextracti128 xmm1, ymm0, 1
	vshufps xmm0, xmm0, xmm1, 136
	vmovups xmmword ptr [rdx + 96], xmm0
	vxorps xmm0, xmm0, xmm0
	movsxd rcx, dword ptr [rdx + 112]
	imul rcx, rcx, 102725802
	add rcx, 134217728
	shr rcx, 28
	mov dword ptr [rdx + 112], ecx
	movsxd rcx, dword ptr [rdx + 116]
	imul rcx, rcx, 35037858
	add rcx, 134217728
	shr rcx, 28
	mov dword ptr [rdx + 116], ecx
	vmovups xmmword ptr [rax], xmm0
	mov qword ptr [rax + 16], 0
	jmp .L139e3d
.L139c40:
	vmovd xmm2, r14d
	vmovd xmm3, r11d
	vpermq ymm1, ymm1, 208
	vpinsrd xmm2, xmm2, r10d, 1
	vpinsrd xmm3, xmm3, r15d, 1
	vpinsrd xmm2, xmm2, ebp, 2
	vpinsrd xmm3, xmm3, edi, 2
	vpinsrd xmm2, xmm2, ebx, 3
	vpinsrd xmm3, xmm3, r8d, 3
	vpmovzxdq ymm2, xmm2
	vpmuldq ymm4, ymm2, ymmword ptr [rip + mp3_block_ae7f20]
	vpmovzxdq ymm3, xmm3
	vpmuldq ymm3, ymm3, ymmword ptr [rip + mp3_block_ae9cc0]
	vpbroadcastq ymm2, qword ptr [rip + mp3_long_aee468]
	vpaddq ymm4, ymm4, ymm2
	vpaddq ymm3, ymm3, ymm2
	vpsrlq ymm4, ymm4, 28
	vpsrlq ymm3, ymm3, 28
	vextracti128 xmm5, ymm4, 1
	vshufps xmm4, xmm4, xmm5, 136
	vextracti128 xmm5, ymm3, 1
	vshufps xmm3, xmm3, xmm5, 136
	vpbroadcastq ymm5, xmm0
	vmovups xmmword ptr [rdx], xmm4
	vpshufd xmm0, xmm0, 238
	vmovups xmmword ptr [rdx + 16], xmm3
	vmovd xmm3, esi
	vpinsrd xmm3, xmm3, ecx, 1
	vpblendd xmm3, xmm1, xmm3, 3
	vpunpcklqdq ymm1, ymm1, ymm5
	vpmovzxdq ymm3, xmm3
	vextracti128 xmm1, ymm1, 1
	vpmuldq ymm3, ymm3, ymmword ptr [rip + mp3_block_aecec0]
	vpmovzxdq ymm1, xmm1
	vpmuldq ymm1, ymm1, ymmword ptr [rip + mp3_block_aeab40]
	vpaddq ymm3, ymm3, ymm2
	vpaddq ymm1, ymm1, ymm2
	vpsrlq ymm3, ymm3, 28
	vextracti128 xmm4, ymm3, 1
	vpsrlq ymm1, ymm1, 28
	vshufps xmm3, xmm3, xmm4, 136
	vextracti128 xmm4, ymm1, 1
	vshufps xmm1, xmm1, xmm4, 136
	vmovups xmmword ptr [rdx + 32], xmm3
	vmovups xmmword ptr [rdx + 48], xmm1
	vmovdqu xmm1, xmmword ptr [rdx + 68]
	vpshufd xmm3, xmm1, 144
	vpshufd xmm1, xmm1, 255
	vpblendd xmm0, xmm3, xmm0, 1
	vpbroadcastd ymm3, dword ptr [rdx + 84]
	vinserti128 ymm1, ymm0, xmm1, 1
	vpmovzxdq ymm0, xmm0
	vpmuldq ymm0, ymm0, ymmword ptr [rip + mp3_block_ae8b40]
	vpunpckldq ymm1, ymm1, ymm3
	vpbroadcastq ymm3, qword ptr [rdx + 88]
	vpaddq ymm0, ymm0, ymm2
	vpsrlq ymm0, ymm0, 28
	vpunpcklqdq ymm1, ymm1, ymm3
	vextracti128 xmm1, ymm1, 1
	vpmovzxdq ymm1, xmm1
	vpmuldq ymm1, ymm1, ymmword ptr [rip + mp3_block_aea320]
	vpaddq ymm1, ymm1, ymm2
	vpsrlq ymm1, ymm1, 28
	vextracti128 xmm3, ymm1, 1
	vshufps xmm1, xmm1, xmm3, 136
	vextracti128 xmm3, ymm0, 1
	vshufps xmm0, xmm0, xmm3, 136
	vmovups xmmword ptr [rdx + 80], xmm1
	vmovups xmmword ptr [rdx + 64], xmm0
	vpmovsxdq ymm0, xmmword ptr [rdx + 112]
	vpmovsxdq ymm1, xmmword ptr [rdx + 96]
	vpmuldq ymm1, ymm1, ymmword ptr [rip + mp3_block_aecbc0]
	vpmuldq ymm0, ymm0, ymmword ptr [rip + mp3_block_aecbe0]
	vpaddq ymm0, ymm0, ymm2
	vpaddq ymm1, ymm1, ymm2
	vpsrlq ymm1, ymm1, 28
	vpsrlq ymm0, ymm0, 28
	vextracti128 xmm3, ymm0, 1
	vextracti128 xmm4, ymm1, 1
	vshufps xmm0, xmm0, xmm3, 136
	vshufps xmm1, xmm1, xmm4, 136
	vmovups xmmword ptr [rdx + 96], xmm1
	vmovups xmmword ptr [rdx + 112], xmm0
	vpmovzxdq ymm0, xmmword ptr [rdx + 128]
	vpmuldq ymm0, ymm0, ymmword ptr [rip + mp3_block_ae9ce0]
	vpaddq ymm0, ymm0, ymm2
	vpsrlq ymm0, ymm0, 28
	vextracti128 xmm1, ymm0, 1
	vshufps xmm0, xmm0, xmm1, 136
	vmovups xmmword ptr [rdx + 128], xmm0
.L139e3d:
	add rsp, 104
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
	int3
	.size III_imdct_l, . - III_imdct_l
.endif

// Short block inverse transform of Layer III.
.ifndef FROM_C_III_imdct_s
	.section .text.III_imdct_s,"ax",@progbits
	.globl III_imdct_s
	.type III_imdct_s,@function
III_imdct_s:
	push rbp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 72
	vmovdqa ymm1, ymmword ptr [rip + mp3_block_aeb540]
	vmovdqa ymm2, ymmword ptr [rip + mp3_block_ae8b60]
	vpbroadcastq ymm0, qword ptr [rip + mp3_long_aee468]
	vmovdqa ymm3, ymmword ptr [rip + mp3_block_aea5e0]
	vmovdqa ymm4, ymmword ptr [rip + mp3_block_aea600]
	vmovdqa ymm5, ymmword ptr [rip + mp3_block_aeb560]
	vmovdqa ymm6, ymmword ptr [rip + mp3_block_aecee0]
	movabs rax, 1152921504358844952
	mov ecx, 16
	vpxor xmm7, xmm7, xmm7
	mov qword ptr [rsp - 128], rsi
	lea rdx, [rax + 35037858]
	mov qword ptr [rsp - 88], rdx
	lea rdx, [rax + 145276222]
	mov r8, qword ptr [rsp - 88]
	mov qword ptr [rsp - 96], rdx
	lea rdx, [rax + 84588872]
	mov qword ptr [rsp - 104], rdx
	lea rdx, [rax - 18136929]
	add rax, 212964166
	mov qword ptr [rsp - 112], rdx
	mov qword ptr [rsp - 120], rax
	nop
.L139ef0:
	vpmovsxdq xmm8, qword ptr [rdi + rcx - 12]
	movsxd r11, dword ptr [rdi + rcx - 16]
	mov r9, qword ptr [rsp - 96]
	movabs rdx, 1152921504358844952
	vpmovsxdq xmm9, qword ptr [rdi + rcx]
	movsxd rbx, dword ptr [rdi + rcx - 4]
	imul rax, r11, 35037858
	imul r12, r11, 102725802
	mov r13, r11
	imul rbp, rbx, 35037858
	imul rsi, r11, 163413152
	mov r14, r11
	imul r11, qword ptr [rsp - 112]
	imul r13, rdx
	imul r14, r8
	vmovq r15, xmm8
	add rax, 134217728
	add r12, 134217728
	add rbp, 134217728
	add rsi, 134217728
	vpermq ymm13, ymm8, 21
	shr rax, 28
	shr r12, 28
	shr rbp, 28
	shr rsi, 28
	add r14, 134217728
	add r13, 134217728
	mov r10, r15
	imul r15, r9
	vpsrlq ymm14, ymm13, 32
	vpmuludq ymm15, ymm13, ymm2
	vpmuludq ymm13, ymm13, ymm1
	shr r14, 28
	shr r13, 28
	imul r10, rdx
	vpmuludq ymm14, ymm14, ymm1
	add r11, 134217728
	shr r11, 28
	add r15, 134217728
	vpaddq ymm13, ymm13, ymm0
	shr r15, 28
	add r10, 134217728
	vpaddq ymm14, ymm15, ymm14
	add eax, r15d
	shr r10, 28
	vpsllq ymm14, ymm14, 32
	add r13d, r15d
	vmovd xmm10, eax
	add r12d, r10d
	add esi, r10d
	vpaddq ymm13, ymm13, ymm14
	imul rax, rbx, 248002024
	add r11d, r10d
	vpsrlq ymm13, ymm13, 28
	vextracti128 xmm14, ymm13, 1
	vpinsrd xmm10, xmm10, r12d, 1
	vmovq r12, xmm9
	vshufps xmm13, xmm13, xmm14, 136
	vpinsrd xmm10, xmm10, esi, 2
	add rax, 134217728
	imul rdx, r12, 248002024
	imul r12, r9
	mov r9, qword ptr [rsp - 104]
	vpinsrd xmm10, xmm10, r14d, 3
	shr rax, 28
	vpaddd xmm10, xmm10, xmm13
	add rdx, 134217728
	add r12, 134217728
	shr rdx, 28
	shr r12, 28
	vmovd xmm11, edx
	vpinsrd xmm11, xmm11, r12d, 1
	vpinsrd xmm11, xmm11, ebp, 3
	vpextrq rbp, xmm9, 1
	vpermq ymm9, ymm9, 21
	mov rsi, rbp
	imul rsi, r9
	add rsi, 134217728
	shr rsi, 28
	vmovd xmm12, esi
	vpextrq rsi, xmm8, 1
	vpinsrq xmm8, xmm8, rbx, 0
	imul rbx, r9
	vpermq ymm8, ymm8, 64
	imul r14, rsi, 102725802
	imul rsi, r8
	vpsrlq ymm13, ymm8, 32
	vpmuludq ymm14, ymm8, ymm4
	vpmuludq ymm8, ymm8, ymm3
	vpmuludq ymm13, ymm13, ymm3
	add rbx, 134217728
	shr rbx, 28
	add r14, 134217728
	add rsi, 134217728
	vpaddq ymm8, ymm8, ymm0
	shr r14, 28
	shr rsi, 28
	vpaddq ymm13, ymm14, ymm13
	add r14d, eax
	imul rax, rbp, 102725802
	imul rbp, qword ptr [rsp - 120]
	add ebx, esi
	vpsllq ymm13, ymm13, 32
	add r14d, r13d
	add ebx, r11d
	vpaddq ymm8, ymm8, ymm13
	vpsrlq ymm8, ymm8, 28
	vextracti128 xmm13, ymm8, 1
	add rax, 134217728
	vshufps xmm8, xmm8, xmm13, 136
	vpmuludq ymm13, ymm9, ymm6
	shr rax, 28
	vpaddd xmm8, xmm10, xmm8
	vpshufd xmm10, xmm11, 212
	vpsrlq ymm11, ymm9, 32
	vpmuludq ymm9, ymm9, ymm5
	add eax, edx
	vpmuludq ymm11, ymm11, ymm5
	add eax, r14d
	add rbp, 134217728
	shr rbp, 28
	vpaddq ymm9, ymm9, ymm0
	add ebp, r12d
	vpaddq ymm11, ymm13, ymm11
	add ebp, ebx
	vpsllq ymm11, ymm11, 32
	vpaddq ymm9, ymm9, ymm11
	vpsrlq ymm9, ymm9, 28
	vextracti128 xmm11, ymm9, 1
	vshufps xmm9, xmm9, xmm11, 136
	vpaddd xmm9, xmm10, xmm9
	vpaddd xmm8, xmm8, xmm9
	vpslldq xmm9, xmm12, 12
	vpaddd xmm9, xmm9, xmm8
	vpshufd xmm10, xmm8, 230
	vpextrd dword ptr [rsp + 2*rcx - 68], xmm9, 3
	vmovq qword ptr [rsp + 2*rcx - 112], xmm10
	vpsubd xmm10, xmm7, xmm8
	mov dword ptr [rsp + 2*rcx - 84], eax
	mov dword ptr [rsp + 2*rcx - 72], eax
	vmovd dword ptr [rsp + 2*rcx - 104], xmm8
	vpblendd xmm9, xmm10, xmm9, 8
	vmovdqu xmmword ptr [rsp + 2*rcx - 100], xmm9
	mov dword ptr [rsp + 2*rcx - 80], ebp
	mov dword ptr [rsp + 2*rcx - 76], ebp
	add rcx, 24
	cmp ecx, 88
	jne .L139ef0
	mov rcx, qword ptr [rsp - 128]
	vpxor xmm7, xmm7, xmm7
	vmovdqu xmm3, xmmword ptr [rsp - 8]
	vmovdqa xmm1, xmmword ptr [rsp + 16]
	vmovdqa ymm2, ymmword ptr [rip + mp3_block_aea080]
	vmovdqu xmmword ptr [rcx], xmm7
	vpmovzxdq ymm4, xmmword ptr [rsp - 80]
	vpmuldq ymm4, ymm4, ymm2
	vpaddq ymm4, ymm4, ymm0
	vpsrlq ymm4, ymm4, 28
	vextracti128 xmm5, ymm4, 1
	vshufps xmm4, xmm4, xmm5, 136
	vmovdqa ymm5, ymmword ptr [rip + mp3_block_ae8b20]
	vmovups xmmword ptr [rcx + 24], xmm4
	vpmovzxdq ymm4, xmmword ptr [rsp + 40]
	vpmuldq ymm4, ymm4, ymm5
	vpaddq ymm4, ymm4, ymm0
	vpsrlq ymm4, ymm4, 28
	vextracti128 xmm6, ymm4, 1
	vshufps xmm8, xmm4, xmm6, 136
	vpmovzxdq ymm6, xmmword ptr [rsp - 56]
	vpmovzxdq ymm4, xmmword ptr [rsp - 32]
	vmovups xmmword ptr [rcx + 96], xmm8
	vmovdqu xmmword ptr [rcx + 120], xmm7
	mov dword ptr [rcx + 16], 0
	movsxd rax, dword ptr [rsp - 64]
	imul rax, rax, 248002024
	vpmuldq ymm5, ymm6, ymm5
	vpmuldq ymm2, ymm4, ymm2
	add rax, 134217728
	shr rax, 28
	mov dword ptr [rcx + 40], eax
	vpaddq ymm5, ymm5, ymm0
	vpaddq ymm2, ymm2, ymm0
	movsxd rax, dword ptr [rsp + 56]
	imul rax, rax, 102725802
	add rax, 134217728
	shr rax, 28
	mov dword ptr [rcx + 112], eax
	mov dword ptr [rcx + 136], 0
	mov dword ptr [rcx + 20], 0
	movsxd rax, dword ptr [rsp - 60]
	imul rax, rax, 266138953
	add rax, 134217728
	shr rax, 28
	mov dword ptr [rcx + 44], eax
	vmovdqu xmm7, xmmword ptr [rsp - 40]
	vpunpcklqdq xmm3, xmm7, xmm3
	vpmovzxdq ymm3, xmm3
	vpmuldq ymm3, ymm3, ymmword ptr [rip + mp3_block_aea900]
	vpaddq ymm3, ymm3, ymm0
	vperm2i128 ymm6, ymm5, ymm3, 49
	vinserti128 ymm3, ymm5, xmm3, 1
	vpsrlq ymm3, ymm3, 28
	vpsrlq ymm6, ymm6, 28
	vshufps ymm3, ymm3, ymm6, 136
	vmovdqa xmm6, xmmword ptr [rsp - 16]
	vpunpcklqdq xmm1, xmm6, xmm1
	vpmovzxdq ymm1, xmm1
	vpmuldq ymm1, ymm1, ymmword ptr [rip + mp3_block_aed840]
	vpaddq ymm1, ymm1, ymm0
	vperm2i128 ymm4, ymm2, ymm1, 49
	vinserti128 ymm1, ymm2, xmm1, 1
	vpsrlq ymm1, ymm1, 28
	vpsrlq ymm4, ymm4, 28
	vshufps ymm1, ymm1, ymm4, 136
	vpaddd ymm1, ymm1, ymm3
	vmovdqu ymmword ptr [rcx + 48], ymm1
	vpmovzxdq ymm1, xmmword ptr [rsp]
	vpmuldq ymm1, ymm1, ymmword ptr [rip + mp3_block_ae7f40]
	vpaddq ymm1, ymm1, ymm0
	vpsrlq ymm1, ymm1, 28
	vextracti128 xmm2, ymm1, 1
	vshufps xmm1, xmm1, xmm2, 136
	vpmovzxdq ymm2, xmmword ptr [rsp + 24]
	vpmuldq ymm2, ymm2, ymmword ptr [rip + mp3_block_ae9d00]
	vpaddq ymm0, ymm2, ymm0
	vpsrlq ymm0, ymm0, 28
	vextracti128 xmm2, ymm0, 1
	vshufps xmm0, xmm0, xmm2, 136
	vpaddd xmm0, xmm0, xmm1
	vmovdqu xmmword ptr [rcx + 80], xmm0
	movsxd rax, dword ptr [rsp + 60]
	imul rax, rax, 35037858
	add rax, 134217728
	shr rax, 28
	mov dword ptr [rcx + 116], eax
	mov dword ptr [rcx + 140], 0
	add rsp, 72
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
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size III_imdct_s, . - III_imdct_s
.endif

// Clears an MPEG audio stream structure.
.ifndef FROM_C_mad_stream_init
	.section .text.mad_stream_init,"ax",@progbits
	.globl mad_stream_init
	.type mad_stream_init,@function
mad_stream_init:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	lea r14, [rip + mad_bit_init]
	mov rbx, rdi
	vxorps xmm0, xmm0, xmm0
	add rdi, 56
	xor esi, esi
	vmovups xmmword ptr [rbx + 12], xmm0
	vmovups xmmword ptr [rbx], xmm0
	vmovups xmmword ptr [rbx + 32], xmm0
	mov qword ptr [rbx + 48], 0
	call r14
	lea rdi, [rbx + 72]
	xor esi, esi
	call r14
	vxorps xmm0, xmm0, xmm0
	mov dword ptr [rbx + 88], 0
	mov dword ptr [rbx + 112], 0
	vmovups xmmword ptr [rbx + 96], xmm0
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
	.size mad_stream_init, . - mad_stream_init
.endif

// Frees the stream's main data buffer.
.ifndef FROM_C_mad_stream_finish
	.section .text.mad_stream_finish,"ax",@progbits
	.globl mad_stream_finish
	.type mad_stream_finish,@function
mad_stream_finish:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	mov rdi, qword ptr [rdi + 96]
	test rdi, rdi
	je .L13a460
	call qword ptr [rip + free_ptr]
	mov qword ptr [rbx + 96], 0
.L13a460:
	add rsp, 8
	pop rbx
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
	.size mad_stream_finish, . - mad_stream_finish
.endif

// Gives the stream a new input buffer.
.ifndef FROM_C_mad_stream_buffer
	.section .text.mad_stream_buffer,"ax",@progbits
	.globl mad_stream_buffer
	.type mad_stream_buffer,@function
mad_stream_buffer:
	add rdx, rsi
	mov qword ptr [rdi], rsi
	mov qword ptr [rdi + 8], rdx
	mov qword ptr [rdi + 40], rsi
	mov qword ptr [rdi + 48], rsi
	mov dword ptr [rdi + 24], 1
	add rdi, 56
	jmp mad_bit_init
	nop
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
	.size mad_stream_buffer, . - mad_stream_buffer
.endif

// Finds the next sync word in the input.
.ifndef FROM_C_mad_stream_sync
	.section .text.mad_stream_sync,"ax",@progbits
	.globl mad_stream_sync
	.type mad_stream_sync,@function
mad_stream_sync:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	lea rbx, [rdi + 56]
	mov r14, rdi
	mov rdi, rbx
	.byte 0x67,0xe8,0x99,0x7c,0xff,0xff
	mov rdx, qword ptr [r14 + 8]
	lea rcx, [rdx - 1]
	cmp rax, rcx
	jb .L13a4d8
	jmp .L13a4e8
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L13a4d0:
	inc rax
	cmp rax, rcx
	je .L13a4e5
.L13a4d8:
	cmp byte ptr [rax], -1
	jne .L13a4d0
	cmp byte ptr [rax + 1], -33
	jbe .L13a4d0
	jmp .L13a4e8
.L13a4e5:
	mov rax, rcx
.L13a4e8:
	sub rdx, rax
	mov ecx, 4294967295
	cmp rdx, 8
	jl .L13a504
	mov rdi, rbx
	mov rsi, rax
	.byte 0x67,0xe8,0x1e,0x7c,0xff,0xff
	xor ecx, ecx
.L13a504:
	mov eax, ecx
	pop rbx
	pop r14
	pop rbp
	ret
	int3
	int3
	int3
	int3
	int3
	.size mad_stream_sync, . - mad_stream_sync
.endif

// Returns the text of a decoder error code.
.ifndef FROM_C_mad_stream_errorstr
	.section .text.mad_stream_errorstr,"ax",@progbits
	.globl mad_stream_errorstr
	.type mad_stream_errorstr,@function
mad_stream_errorstr:
	mov eax, dword ptr [rdi + 112]
	cmp eax, 512
	jle .L13a540
	add eax, 4294966783
	cmp eax, 56
	ja .L13a5ff
	lea rcx, [rip + jpt_13A536]
	movsxd rax, dword ptr [rcx + 4*rax]
	add rax, rcx
	jmp rax
	lea rax, [rip + aCrcCheckFailed]
	ret
.L13a540:
	cmp eax, 48
	jle .L13a568
	lea ecx, [rax - 257]
	cmp ecx, 4
	ja .L13a592
	lea rax, [rip + jpt_13A55E]
	movsxd rcx, dword ptr [rax + 4*rcx]
	add rcx, rax
	jmp rcx
	lea rax, [rip + aLostSynchroniz]
	ret
.L13a568:
	test eax, eax
	je .L13a58a
	cmp eax, 1
	je .L13a582
	cmp eax, 2
	jne .L13a5ff
	lea rax, [rip + aInvalidNullBuf]
	ret
.L13a582:
	lea rax, [rip + aInputBufferToo]
	ret
.L13a58a:
	lea rax, [rip + aNoError]
	ret
.L13a592:
	cmp eax, 49
	jne .L13a5ff
	lea rax, [rip + aNotEnoughMemor]
	ret
	lea rax, [rip + aBadHuffmanTabl]
	ret
	lea rax, [rip + aBadAudioDataLe]
	ret
	lea rax, [rip + aHuffmanDataOve]
	ret
	lea rax, [rip + aBadMainDataBeg]
	ret
	lea rax, [rip + aBadBitrateMode]
	ret
	lea rax, [rip + aBadScalefactor]
	ret
	lea rax, [rip + aBadScalefactor_0]
	ret
	lea rax, [rip + aForbiddenBitAl]
	ret
	lea rax, [rip + aBadFrameLength]
	ret
	lea rax, [rip + aBadBigValuesCo]
	ret
	lea rax, [rip + aReservedBlockT]
	ret
	lea rax, [rip + aIncompatibleBl]
	ret
.L13a5ff:
	xor eax, eax
	ret
	lea rax, [rip + aReservedEmphas]
	ret
	lea rax, [rip + aForbiddenBitra]
	ret
	lea rax, [rip + aReservedSample]
	ret
	lea rax, [rip + aReservedHeader]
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
	.size mad_stream_errorstr, . - mad_stream_errorstr
.endif

// Initialises the synthesis state.
.ifndef FROM_C_mad_synth_init
	.section .text.mad_synth_init,"ax",@progbits
	.globl mad_synth_init
	.type mad_synth_init,@function
mad_synth_init:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	.byte 0x67,0xe8,0x21,0x00,0x00,0x00
	mov dword ptr [rbx + 4104], 0
	mov qword ptr [rbx + 4096], 0
	add rsp, 8
	pop rbx
	pop rbp
	ret
	int3
	int3
	int3
	int3
	int3
	.size mad_synth_init, . - mad_synth_init
.endif

// Zeroes the synthesis filter banks.
.ifndef FROM_C_mad_synth_mute
	.section .text.mad_synth_mute,"ax",@progbits
	.globl mad_synth_mute
	.type mad_synth_mute,@function
mad_synth_mute:
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [rdi + 480], ymm0
	vmovups ymmword ptr [rdi + 448], ymm0
	vmovups ymmword ptr [rdi + 416], ymm0
	vmovups ymmword ptr [rdi + 384], ymm0
	vmovups ymmword ptr [rdi + 352], ymm0
	vmovups ymmword ptr [rdi + 320], ymm0
	vmovups ymmword ptr [rdi + 288], ymm0
	vmovups ymmword ptr [rdi + 256], ymm0
	vmovups ymmword ptr [rdi + 224], ymm0
	vmovups ymmword ptr [rdi + 192], ymm0
	vmovups ymmword ptr [rdi + 160], ymm0
	vmovups ymmword ptr [rdi + 128], ymm0
	vmovups ymmword ptr [rdi + 96], ymm0
	vmovups ymmword ptr [rdi + 64], ymm0
	vmovups ymmword ptr [rdi + 32], ymm0
	vmovups ymmword ptr [rdi], ymm0
	vmovups ymmword ptr [rdi + 1536], ymm0
	vmovups ymmword ptr [rdi + 1024], ymm0
	vmovups ymmword ptr [rdi + 512], ymm0
	vmovups ymmword ptr [rdi + 1568], ymm0
	vmovups ymmword ptr [rdi + 1056], ymm0
	vmovups ymmword ptr [rdi + 544], ymm0
	vmovups ymmword ptr [rdi + 1600], ymm0
	vmovups ymmword ptr [rdi + 1088], ymm0
	vmovups ymmword ptr [rdi + 576], ymm0
	vmovups ymmword ptr [rdi + 1632], ymm0
	vmovups ymmword ptr [rdi + 1120], ymm0
	vmovups ymmword ptr [rdi + 608], ymm0
	vmovups ymmword ptr [rdi + 1664], ymm0
	vmovups ymmword ptr [rdi + 1152], ymm0
	vmovups ymmword ptr [rdi + 640], ymm0
	vmovups ymmword ptr [rdi + 1696], ymm0
	vmovups ymmword ptr [rdi + 1184], ymm0
	vmovups ymmword ptr [rdi + 672], ymm0
	vmovups ymmword ptr [rdi + 1728], ymm0
	vmovups ymmword ptr [rdi + 1216], ymm0
	vmovups ymmword ptr [rdi + 704], ymm0
	vmovups ymmword ptr [rdi + 1760], ymm0
	vmovups ymmword ptr [rdi + 1248], ymm0
	vmovups ymmword ptr [rdi + 736], ymm0
	vmovups ymmword ptr [rdi + 1792], ymm0
	vmovups ymmword ptr [rdi + 1280], ymm0
	vmovups ymmword ptr [rdi + 768], ymm0
	vmovups ymmword ptr [rdi + 1824], ymm0
	vmovups ymmword ptr [rdi + 1312], ymm0
	vmovups ymmword ptr [rdi + 800], ymm0
	vmovups ymmword ptr [rdi + 1856], ymm0
	vmovups ymmword ptr [rdi + 1344], ymm0
	vmovups ymmword ptr [rdi + 832], ymm0
	vmovups ymmword ptr [rdi + 1888], ymm0
	vmovups ymmword ptr [rdi + 1376], ymm0
	vmovups ymmword ptr [rdi + 864], ymm0
	vmovups ymmword ptr [rdi + 1920], ymm0
	vmovups ymmword ptr [rdi + 1408], ymm0
	vmovups ymmword ptr [rdi + 896], ymm0
	vmovups ymmword ptr [rdi + 1952], ymm0
	vmovups ymmword ptr [rdi + 1440], ymm0
	vmovups ymmword ptr [rdi + 928], ymm0
	vmovups ymmword ptr [rdi + 1984], ymm0
	vmovups ymmword ptr [rdi + 1472], ymm0
	vmovups ymmword ptr [rdi + 960], ymm0
	vmovups ymmword ptr [rdi + 2016], ymm0
	vmovups ymmword ptr [rdi + 1504], ymm0
	vmovups ymmword ptr [rdi + 992], ymm0
	vmovups ymmword ptr [rdi + 2528], ymm0
	vmovups ymmword ptr [rdi + 2496], ymm0
	vmovups ymmword ptr [rdi + 2464], ymm0
	vmovups ymmword ptr [rdi + 2432], ymm0
	vmovups ymmword ptr [rdi + 2400], ymm0
	vmovups ymmword ptr [rdi + 2368], ymm0
	vmovups ymmword ptr [rdi + 2336], ymm0
	vmovups ymmword ptr [rdi + 2304], ymm0
	vmovups ymmword ptr [rdi + 2272], ymm0
	vmovups ymmword ptr [rdi + 2240], ymm0
	vmovups ymmword ptr [rdi + 2208], ymm0
	vmovups ymmword ptr [rdi + 2176], ymm0
	vmovups ymmword ptr [rdi + 2144], ymm0
	vmovups ymmword ptr [rdi + 2112], ymm0
	vmovups ymmword ptr [rdi + 2080], ymm0
	vmovups ymmword ptr [rdi + 2048], ymm0
	vmovups ymmword ptr [rdi + 3584], ymm0
	vmovups ymmword ptr [rdi + 3072], ymm0
	vmovups ymmword ptr [rdi + 2560], ymm0
	vmovups ymmword ptr [rdi + 3616], ymm0
	vmovups ymmword ptr [rdi + 3104], ymm0
	vmovups ymmword ptr [rdi + 2592], ymm0
	vmovups ymmword ptr [rdi + 3648], ymm0
	vmovups ymmword ptr [rdi + 3136], ymm0
	vmovups ymmword ptr [rdi + 2624], ymm0
	vmovups ymmword ptr [rdi + 3680], ymm0
	vmovups ymmword ptr [rdi + 3168], ymm0
	vmovups ymmword ptr [rdi + 2656], ymm0
	vmovups ymmword ptr [rdi + 3712], ymm0
	vmovups ymmword ptr [rdi + 3200], ymm0
	vmovups ymmword ptr [rdi + 2688], ymm0
	vmovups ymmword ptr [rdi + 3744], ymm0
	vmovups ymmword ptr [rdi + 3232], ymm0
	vmovups ymmword ptr [rdi + 2720], ymm0
	vmovups ymmword ptr [rdi + 3776], ymm0
	vmovups ymmword ptr [rdi + 3264], ymm0
	vmovups ymmword ptr [rdi + 2752], ymm0
	vmovups ymmword ptr [rdi + 3808], ymm0
	vmovups ymmword ptr [rdi + 3296], ymm0
	vmovups ymmword ptr [rdi + 2784], ymm0
	vmovups ymmword ptr [rdi + 3840], ymm0
	vmovups ymmword ptr [rdi + 3328], ymm0
	vmovups ymmword ptr [rdi + 2816], ymm0
	vmovups ymmword ptr [rdi + 3872], ymm0
	vmovups ymmword ptr [rdi + 3360], ymm0
	vmovups ymmword ptr [rdi + 2848], ymm0
	vmovups ymmword ptr [rdi + 3904], ymm0
	vmovups ymmword ptr [rdi + 3392], ymm0
	vmovups ymmword ptr [rdi + 2880], ymm0
	vmovups ymmword ptr [rdi + 3936], ymm0
	vmovups ymmword ptr [rdi + 3424], ymm0
	vmovups ymmword ptr [rdi + 2912], ymm0
	vmovups ymmword ptr [rdi + 3968], ymm0
	vmovups ymmword ptr [rdi + 3456], ymm0
	vmovups ymmword ptr [rdi + 2944], ymm0
	vmovups ymmword ptr [rdi + 4000], ymm0
	vmovups ymmword ptr [rdi + 3488], ymm0
	vmovups ymmword ptr [rdi + 2976], ymm0
	vmovups ymmword ptr [rdi + 4032], ymm0
	vmovups ymmword ptr [rdi + 3520], ymm0
	vmovups ymmword ptr [rdi + 3008], ymm0
	vmovups ymmword ptr [rdi + 4064], ymm0
	vmovups ymmword ptr [rdi + 3552], ymm0
	vmovups ymmword ptr [rdi + 3040], ymm0
	vzeroupper
	ret
	int3
	int3
	int3
	int3
	int3
	.size mad_synth_mute, . - mad_synth_mute
.endif

// Turns a decoded frame's subbands into samples.
.ifndef FROM_C_mad_synth_frame
	.section .text.mad_synth_frame,"ax",@progbits
	.globl mad_synth_frame
	.type mad_synth_frame,@function
mad_synth_frame:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	cmp dword ptr [rsi + 4], 1
	mov eax, dword ptr [rsi]
	mov edx, 2
	mov rbx, rdi
	sbb edx, 0
	cmp eax, 1
	je .L13aa97
	cmp eax, 3
	jne .L13aa9f
	test byte ptr [rsi + 33], 16
	mov eax, 36
	mov r14d, 18
	cmove r14d, eax
	jmp .L13aaa5
.L13aa97:
	mov r14d, 12
	jmp .L13aaa5
.L13aa9f:
	mov r14d, 36
.L13aaa5:
	mov eax, dword ptr [rsi + 24]
	mov ecx, r14d
	shl ecx, 5
	mov dword ptr [rbx + 4100], eax
	mov word ptr [rbx + 4104], dx
	mov word ptr [rbx + 4106], cx
	test byte ptr [rsi + 56], 2
	jne .L13aad1
	lea rax, [rip + synth_full]
	jmp .L13aaee
.L13aad1:
	shr eax
	mov dword ptr [rbx + 4100], eax
	movzx eax, r14w
	shl eax, 4
	mov word ptr [rbx + 4106], ax
	lea rax, [rip + synth_half]
.L13aaee:
	mov rdi, rbx
	mov ecx, r14d
	call rax
	add r14d, dword ptr [rbx + 4096]
	and r14d, 15
	mov dword ptr [rbx + 4096], r14d
	pop rbx
	pop r14
	pop rbp
	ret
	int3
	int3
	int3
	.size mad_synth_frame, . - mad_synth_frame
.endif

// Full rate subband synthesis.
.ifndef FROM_C_synth_full
	.section .text.synth_full,"ax",@progbits
	.globl synth_full
	.type synth_full,@function
synth_full:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	and rsp, -32
	sub rsp, 192
	mov qword ptr [rsp + 56], rsi
	mov qword ptr [rsp + 16], rdi
	test edx, edx
	je .L13b1e5
	test ecx, ecx
	je .L13b1e5
	vpbroadcastq ymm6, qword ptr [rip + mp3_long_aee3e8]
	mov eax, edx
	lea r15, [rip + mp3_data_34980f0]
	mov qword ptr [rsp + 48], rax
	mov eax, ecx
	xor ecx, ecx
	mov qword ptr [rsp + 72], rax
	mov rax, qword ptr [rsp + 16]
	lea rdi, [rax + 1024]
	mov qword ptr [rsp + 24], rax
	vmovdqa ymmword ptr [rsp + 128], ymm6
	.byte 0x0f,0x1f,0x40,0x00
.L13ab80:
	mov rax, qword ptr [rsp + 16]
	mov rdx, rcx
	mov qword ptr [rsp + 64], rcx
	lea rcx, [rcx + 8*rcx]
	mov qword ptr [rsp + 40], rdi
	shl rcx, 9
	shl rdx, 11
	lea r12, [rax + rcx + 4108]
	add rcx, qword ptr [rsp + 56]
	mov r13d, dword ptr [rax + 4096]
	add rdx, rax
	xor eax, eax
	mov qword ptr [rsp + 32], rdx
	mov qword ptr [rsp + 80], rcx
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L13abd0:
	mov rcx, qword ptr [rsp + 80]
	mov qword ptr [rsp + 112], rax
	shl rax, 7
	mov ebx, r13d
	and ebx, 1
	mov r14d, ebx
	shl r14d, 9
	lea rdi, [rax + rcx + 60]
	mov eax, r13d
	shr eax
	mov rsi, rax
	mov qword ptr [rsp + 88], rax
	mov rax, qword ptr [rsp + 32]
	lea rdx, [rax + r14]
	lea rcx, [r14 + rax + 1024]
	vzeroupper
	call dct32
	lea eax, [r13 + 15]
	mov r10, qword ptr [rsp + 32]
	xor ebx, 1
	vmovdqa ymm6, ymmword ptr [rsp + 128]
	mov edx, r13d
	mov qword ptr [rsp + 120], r13
	and eax, 14
	mov ecx, ebx
	and edx, -2
	mov qword ptr [rsp + 104], rbx
	vmovd xmm2, dword ptr [r15 + 4*rax + 36]
	shl ecx, 9
	movsxd rsi, dword ptr [r15 + 4*rdx]
	movsxd r9, dword ptr [r15 + 4*rdx + 16]
	mov qword ptr [rsp + 96], rax
	vpmovsxdq ymm0, xmmword ptr [r10 + rcx + 16]
	vpmovsxdq ymm1, xmmword ptr [r10 + rcx]
	movsxd rdi, dword ptr [r10 + r14]
	movsxd r8, dword ptr [r10 + r14 + 20]
	add rcx, qword ptr [rsp + 40]
	vpinsrd xmm2, xmm2, dword ptr [r15 + 4*rax + 28], 1
	imul rsi, rdi
	vpinsrd xmm2, xmm2, dword ptr [r15 + 4*rax + 20], 2
	add rsi, 32768
	shr rsi, 16
	vpinsrd xmm2, xmm2, dword ptr [r15 + 4*rax + 12], 3
	vpmovzxdq ymm2, xmm2
	vpmuldq ymm0, ymm2, ymm0
	vmovd xmm2, dword ptr [r15 + 4*rax + 4]
	vpinsrd xmm2, xmm2, dword ptr [r15 + 4*rax + 60], 1
	vpaddq ymm0, ymm0, ymm6
	vpsrlq ymm0, ymm0, 16
	vpinsrd xmm2, xmm2, dword ptr [r15 + 4*rax + 52], 2
	vpinsrd xmm2, xmm2, dword ptr [r15 + 4*rax + 44], 3
	vpmovzxdq ymm2, xmm2
	vpmuldq ymm1, ymm2, ymm1
	vextracti128 xmm2, ymm0, 1
	vshufps xmm0, xmm0, xmm2, 136
	vpaddq ymm1, ymm1, ymm6
	vpsrlq ymm1, ymm1, 16
	vextracti128 xmm2, ymm1, 1
	vshufps xmm1, xmm1, xmm2, 136
	vpaddd xmm0, xmm1, xmm0
	vpshufd xmm1, xmm0, 238
	vpaddd xmm0, xmm0, xmm1
	vpshufd xmm1, xmm0, 85
	vpaddd xmm0, xmm0, xmm1
	vmovd xmm1, dword ptr [r15 + 4*rdx + 56]
	vmovd edi, xmm0
	vpmovzxdq ymm0, xmmword ptr [r10 + r14 + 4]
	sub esi, edi
	movsxd rdi, dword ptr [r15 + 4*rdx + 24]
	vpinsrd xmm1, xmm1, dword ptr [r15 + 4*rdx + 48], 1
	imul rdi, r8
	movsxd r8, dword ptr [r10 + r14 + 24]
	vpinsrd xmm1, xmm1, dword ptr [r15 + 4*rdx + 40], 2
	imul r9, r8
	movsxd r8, dword ptr [r10 + r14 + 28]
	add rdi, 32768
	add r14, qword ptr [rsp + 24]
	vpinsrd xmm1, xmm1, dword ptr [r15 + 4*rdx + 32], 3
	movsxd rdx, dword ptr [r15 + 4*rdx + 8]
	shr rdi, 16
	add r9, 32768
	imul rdx, r8
	shr r9, 16
	vpmovzxdq ymm1, xmm1
	add rdx, 32768
	shr rdx, 16
	add edx, r9d
	lea r9, [rip + mp3_data_3498170]
	add edx, edi
	lea rdi, [r15 + 4*rax + 188]
	vpmuldq ymm0, ymm1, ymm0
	vpaddq ymm0, ymm0, ymm6
	vpsrlq ymm0, ymm0, 16
	vextracti128 xmm1, ymm0, 1
	vshufps xmm0, xmm0, xmm1, 136
	vpshufd xmm1, xmm1, 136
	vpaddd xmm0, xmm0, xmm1
	vpshufd xmm1, xmm0, 85
	vpaddd xmm0, xmm0, xmm1
	vmovd r8d, xmm0
	add edx, r8d
	mov r8, r9
	add edx, esi
	lea rsi, [4*rax]
	mov rax, qword ptr [rsp + 88]
	sub r8, rsi
	mov dword ptr [r12], edx
	lea rdx, [r12 + 124]
	add r12, 68
	add r8, 112
	lea rsi, [8*rax]
	lea r10, [r15 + 8*rax + 184]
	sub r9, rsi
	xor esi, esi
	add r9, 116
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L13ae10:
	vmovd xmm2, dword ptr [rdi + 4*rsi - 24]
	vmovd xmm3, dword ptr [rdi + 4*rsi - 56]
	vpmovsxdq ymm0, xmmword ptr [rcx + rsi + 16]
	vpmovsxdq ymm1, xmmword ptr [rcx + rsi]
	movsxd rbx, dword ptr [r14 + rsi + 60]
	movsxd r11, dword ptr [r10 + 4*rsi - 48]
	movsxd r13, dword ptr [r10 + 4*rsi - 8]
	movsxd r15, dword ptr [r10 + 4*rsi]
	movsxd rax, dword ptr [r14 + rsi + 32]
	vpinsrd xmm2, xmm2, dword ptr [rdi + 4*rsi - 32], 1
	vpinsrd xmm3, xmm3, dword ptr [rdi + 4*rsi], 1
	imul r11, rbx
	vpinsrd xmm2, xmm2, dword ptr [rdi + 4*rsi - 40], 2
	vpinsrd xmm3, xmm3, dword ptr [rdi + 4*rsi - 8], 2
	add r11, 32768
	shr r11, 16
	vpinsrd xmm2, xmm2, dword ptr [rdi + 4*rsi - 48], 3
	vpinsrd xmm3, xmm3, dword ptr [rdi + 4*rsi - 16], 3
	vpmovzxdq ymm2, xmm2
	vpmovzxdq ymm3, xmm3
	vpmuldq ymm0, ymm2, ymm0
	vpmuldq ymm1, ymm3, ymm1
	vpaddq ymm0, ymm0, ymm6
	vpaddq ymm1, ymm1, ymm6
	vpsrlq ymm0, ymm0, 16
	vpsrlq ymm1, ymm1, 16
	vextracti128 xmm2, ymm0, 1
	vshufps xmm0, xmm0, xmm2, 136
	vextracti128 xmm2, ymm1, 1
	vshufps xmm1, xmm1, xmm2, 136
	vpaddd xmm0, xmm1, xmm0
	vpshufd xmm1, xmm0, 238
	vpaddd xmm0, xmm0, xmm1
	vpshufd xmm1, xmm0, 85
	vpaddd xmm0, xmm0, xmm1
	vmovd xmm1, dword ptr [r10 + 4*rsi - 16]
	vmovd ebx, xmm0
	vpmovzxdq ymm0, xmmword ptr [r14 + rsi + 44]
	sub r11d, ebx
	movsxd rbx, dword ptr [r14 + rsi + 40]
	vpinsrd xmm1, xmm1, dword ptr [r10 + 4*rsi - 24], 1
	imul r13, rbx
	movsxd rbx, dword ptr [r14 + rsi + 36]
	vpinsrd xmm1, xmm1, dword ptr [r10 + 4*rsi - 32], 2
	imul r15, rbx
	movsxd rbx, dword ptr [r10 + 4*rsi - 56]
	add r13, 32768
	vpinsrd xmm1, xmm1, dword ptr [r10 + 4*rsi - 40], 3
	shr r13, 16
	imul rbx, rax
	add r15, 32768
	shr r15, 16
	add rbx, 32768
	vpmovzxdq ymm1, xmm1
	shr rbx, 16
	add ebx, r15d
	add ebx, r13d
	vpmuldq ymm0, ymm1, ymm0
	vpaddq ymm0, ymm0, ymm6
	vpsrlq ymm0, ymm0, 16
	vextracti128 xmm1, ymm0, 1
	vshufps xmm0, xmm0, xmm1, 136
	vpshufd xmm1, xmm1, 136
	vpaddd xmm0, xmm0, xmm1
	vpshufd xmm1, xmm0, 85
	vpaddd xmm0, xmm0, xmm1
	vmovd eax, xmm0
	add ebx, eax
	add ebx, r11d
	mov dword ptr [r12 - 64], ebx
	add r12, 4
	vmovd xmm4, dword ptr [r8 + 4*rsi - 56]
	vpmovzxdq ymm0, xmmword ptr [rcx + rsi]
	vpmovzxdq ymm2, xmmword ptr [rcx + rsi + 16]
	vmovd xmm5, dword ptr [r9 + 4*rsi - 56]
	vpmovzxdq ymm1, xmmword ptr [r14 + rsi + 32]
	vpmovzxdq ymm3, xmmword ptr [r14 + rsi + 48]
	vpinsrd xmm4, xmm4, dword ptr [r8 + 4*rsi - 48], 1
	vpinsrd xmm5, xmm5, dword ptr [r9 + 4*rsi - 48], 1
	vpinsrd xmm4, xmm4, dword ptr [r8 + 4*rsi - 40], 2
	vpinsrd xmm5, xmm5, dword ptr [r9 + 4*rsi - 40], 2
	vpinsrd xmm4, xmm4, dword ptr [r8 + 4*rsi - 32], 3
	vpinsrd xmm5, xmm5, dword ptr [r9 + 4*rsi - 32], 3
	vpmovzxdq ymm4, xmm4
	vpmovzxdq ymm5, xmm5
	vpmuldq ymm0, ymm4, ymm0
	vmovd xmm4, dword ptr [r8 + 4*rsi - 24]
	vpmuldq ymm1, ymm5, ymm1
	vpinsrd xmm4, xmm4, dword ptr [r8 + 4*rsi - 16], 1
	vpaddq ymm0, ymm0, ymm6
	vpaddq ymm1, ymm1, ymm6
	vpsrlq ymm0, ymm0, 16
	vpsrlq ymm1, ymm1, 16
	vpinsrd xmm4, xmm4, dword ptr [r8 + 4*rsi - 8], 2
	vpinsrd xmm4, xmm4, dword ptr [r8 + 4*rsi], 3
	vpmovzxdq ymm4, xmm4
	vpmuldq ymm2, ymm4, ymm2
	vmovd xmm4, dword ptr [r9 + 4*rsi - 24]
	vpinsrd xmm4, xmm4, dword ptr [r9 + 4*rsi - 16], 1
	vpaddq ymm2, ymm2, ymm6
	vpsrlq ymm2, ymm2, 16
	vpinsrd xmm4, xmm4, dword ptr [r9 + 4*rsi - 8], 2
	vpinsrd xmm4, xmm4, dword ptr [r9 + 4*rsi], 3
	add rsi, 32
	vpmovzxdq ymm4, xmm4
	vpmuldq ymm3, ymm4, ymm3
	vextracti128 xmm4, ymm0, 1
	vshufps xmm0, xmm0, xmm4, 136
	vextracti128 xmm4, ymm1, 1
	vshufps xmm1, xmm1, xmm4, 136
	vpaddd xmm0, xmm1, xmm0
	vextracti128 xmm1, ymm2, 1
	vpaddq ymm3, ymm3, ymm6
	vshufps xmm1, xmm2, xmm1, 136
	vpsrlq ymm3, ymm3, 16
	vextracti128 xmm2, ymm3, 1
	vshufps xmm2, xmm3, xmm2, 136
	vpaddd xmm1, xmm2, xmm1
	vpaddd xmm0, xmm0, xmm1
	vpshufd xmm1, xmm0, 238
	vpaddd xmm0, xmm0, xmm1
	vpshufd xmm1, xmm0, 85
	vpaddd xmm0, xmm0, xmm1
	vmovd dword ptr [rdx], xmm0
	add rdx, -4
	cmp esi, 480
	jne .L13ae10
	mov rax, qword ptr [rsp + 96]
	lea r15, [rip + mp3_data_34980f0]
	mov rcx, qword ptr [rsp + 104]
	mov rdi, qword ptr [rsp + 40]
	mov r13, qword ptr [rsp + 120]
	lea rax, [r15 + 4*rax]
	shl ecx, 9
	inc r13d
	vmovd xmm2, dword ptr [rax + 4*rsi + 164]
	add rcx, rdi
	and r13d, 15
	vpmovsxdq ymm0, xmmword ptr [rsi + rcx + 16]
	vpmovsxdq ymm1, xmmword ptr [rsi + rcx]
	vpinsrd xmm2, xmm2, dword ptr [rax + 4*rsi + 156], 1
	vpinsrd xmm2, xmm2, dword ptr [rax + 4*rsi + 148], 2
	vpinsrd xmm2, xmm2, dword ptr [rax + 4*rsi + 140], 3
	vpmovzxdq ymm2, xmm2
	vpmuldq ymm0, ymm2, ymm0
	vmovd xmm2, dword ptr [rax + 4*rsi + 132]
	vpinsrd xmm2, xmm2, dword ptr [rax + 4*rsi + 188], 1
	vpaddq ymm0, ymm0, ymm6
	vpsrlq ymm0, ymm0, 16
	vpinsrd xmm2, xmm2, dword ptr [rax + 4*rsi + 180], 2
	vpinsrd xmm2, xmm2, dword ptr [rax + 4*rsi + 172], 3
	vpmovzxdq ymm2, xmm2
	vpmuldq ymm1, ymm2, ymm1
	vextracti128 xmm2, ymm0, 1
	vshufps xmm0, xmm0, xmm2, 136
	vpaddq ymm1, ymm1, ymm6
	vpsrlq ymm1, ymm1, 16
	vextracti128 xmm2, ymm1, 1
	vshufps xmm1, xmm1, xmm2, 136
	vpaddd xmm0, xmm1, xmm0
	vpshufd xmm1, xmm0, 238
	vpaddd xmm0, xmm0, xmm1
	vpshufd xmm1, xmm0, 85
	vpaddd xmm0, xmm0, xmm1
	vmovd eax, xmm0
	neg eax
	mov dword ptr [r12 - 64], eax
	mov rax, qword ptr [rsp + 112]
	inc rax
	cmp rax, qword ptr [rsp + 72]
	jne .L13abd0
	mov rcx, qword ptr [rsp + 64]
	add qword ptr [rsp + 24], 2048
	add rdi, 2048
	inc rcx
	cmp rcx, qword ptr [rsp + 48]
	jne .L13ab80
.L13b1e5:
	lea rsp, [rbp - 40]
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
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size synth_full, . - synth_full
.endif

// Half rate subband synthesis.
.ifndef FROM_C_synth_half
	.section .text.synth_half,"ax",@progbits
	.globl synth_half
	.type synth_half,@function
synth_half:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	and rsp, -32
	sub rsp, 192
	mov qword ptr [rsp + 56], rsi
	mov qword ptr [rsp + 24], rdi
	test edx, edx
	je .L13b907
	test ecx, ecx
	je .L13b907
	vpbroadcastq ymm5, qword ptr [rip + mp3_long_aee3e8]
	mov eax, edx
	lea r12, [rip + mp3_data_34980f0]
	mov qword ptr [rsp + 48], rax
	mov eax, ecx
	xor ecx, ecx
	mov qword ptr [rsp + 72], rax
	mov rax, qword ptr [rsp + 24]
	lea rdi, [rax + 1024]
	mov qword ptr [rsp + 32], rax
	vmovdqa ymmword ptr [rsp + 128], ymm5
	jmp .L13b293
	.byte 0x66,0x90
.L13b270:
	mov rcx, qword ptr [rsp + 64]
	add qword ptr [rsp + 32], 2048
	add rdi, 2048
	inc rcx
	cmp rcx, qword ptr [rsp + 48]
	je .L13b907
.L13b293:
	mov rax, qword ptr [rsp + 24]
	mov rdx, rcx
	mov qword ptr [rsp + 64], rcx
	lea rcx, [rcx + 8*rcx]
	mov qword ptr [rsp + 40], rdi
	shl rdx, 11
	shl rcx, 9
	add rdx, rax
	mov r15d, dword ptr [rax + 4096]
	mov qword ptr [rsp + 88], rdx
	lea rdx, [rax + rcx + 4108]
	add rcx, qword ptr [rsp + 56]
	xor eax, eax
	mov qword ptr [rsp + 80], rcx
	jmp .L13b3e1
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L13b2e0:
	mov rax, qword ptr [rsp + 96]
	lea r12, [rip + mp3_data_34980f0]
	mov rcx, qword ptr [rsp + 104]
	mov rdi, qword ptr [rsp + 40]
	mov r15, qword ptr [rsp + 120]
	lea rax, [r12 + 4*rax]
	shl ecx, 9
	inc r15d
	vmovd xmm2, dword ptr [rax + 4*rsi + 164]
	vmovd xmm3, dword ptr [rax + 4*rsi + 132]
	add rcx, rdi
	and r15d, 15
	vpmovsxdq ymm0, xmmword ptr [rsi + rcx + 16]
	vpmovsxdq ymm1, xmmword ptr [rsi + rcx]
	vpinsrd xmm2, xmm2, dword ptr [rax + 4*rsi + 156], 1
	vpinsrd xmm3, xmm3, dword ptr [rax + 4*rsi + 188], 1
	vpinsrd xmm2, xmm2, dword ptr [rax + 4*rsi + 148], 2
	vpinsrd xmm3, xmm3, dword ptr [rax + 4*rsi + 180], 2
	vpinsrd xmm2, xmm2, dword ptr [rax + 4*rsi + 140], 3
	vpinsrd xmm3, xmm3, dword ptr [rax + 4*rsi + 172], 3
	vpmovzxdq ymm2, xmm2
	vpmovzxdq ymm3, xmm3
	vpmuldq ymm0, ymm2, ymm0
	vpmuldq ymm1, ymm3, ymm1
	vpaddq ymm0, ymm0, ymm5
	vpaddq ymm1, ymm1, ymm5
	vpsrlq ymm1, ymm1, 16
	vpsrlq ymm0, ymm0, 16
	vextracti128 xmm2, ymm0, 1
	vextracti128 xmm3, ymm1, 1
	vshufps xmm0, xmm0, xmm2, 136
	vshufps xmm1, xmm1, xmm3, 136
	vpaddd xmm0, xmm1, xmm0
	vpshufd xmm1, xmm0, 238
	vpaddd xmm0, xmm0, xmm1
	vpshufd xmm1, xmm0, 85
	vpaddd xmm0, xmm0, xmm1
	vmovd eax, xmm0
	neg eax
	mov dword ptr [rbx], eax
	mov rax, qword ptr [rsp + 112]
	add rbx, 32
	mov rdx, rbx
	inc rax
	cmp rax, qword ptr [rsp + 72]
	je .L13b270
.L13b3e1:
	mov rcx, qword ptr [rsp + 80]
	mov r13, qword ptr [rsp + 88]
	mov rbx, r15
	and r15d, 1
	mov qword ptr [rsp + 112], rax
	shl rax, 7
	mov qword ptr [rsp + 16], rdx
	mov r14d, r15d
	shl r14d, 9
	lea rdi, [rax + rcx + 60]
	mov eax, ebx
	lea rdx, [r13 + r14]
	lea rcx, [r14 + r13 + 1024]
	shr eax
	mov rsi, rax
	mov qword ptr [rsp + 8], rax
	vzeroupper
	call dct32
	lea eax, [rbx + 15]
	xor r15d, 1
	vmovdqa ymm5, ymmword ptr [rsp + 128]
	mov edx, ebx
	movsxd rdi, dword ptr [r13 + r14]
	movsxd r8, dword ptr [r13 + r14 + 20]
	mov rcx, qword ptr [rsp + 8]
	mov qword ptr [rsp + 120], rbx
	mov r11d, 1
	and eax, 14
	mov qword ptr [rsp + 104], r15
	shl r15d, 9
	and edx, -2
	vmovd xmm2, dword ptr [r12 + 4*rax + 36]
	vpmovsxdq ymm0, xmmword ptr [r13 + r15 + 16]
	vpmovsxdq ymm1, xmmword ptr [r13 + r15]
	movsxd rsi, dword ptr [r12 + 4*rdx]
	movsxd r9, dword ptr [r12 + 4*rdx + 16]
	movsxd r10, dword ptr [r12 + 4*rdx + 8]
	add r15, qword ptr [rsp + 40]
	mov qword ptr [rsp + 96], rax
	vpinsrd xmm2, xmm2, dword ptr [r12 + 4*rax + 28], 1
	imul rsi, rdi
	mov qword ptr [rsp + 8], r15
	vpinsrd xmm2, xmm2, dword ptr [r12 + 4*rax + 20], 2
	add rsi, 32768
	shr rsi, 16
	vpinsrd xmm2, xmm2, dword ptr [r12 + 4*rax + 12], 3
	vpmovzxdq ymm2, xmm2
	vpmuldq ymm0, ymm2, ymm0
	vmovd xmm2, dword ptr [r12 + 4*rax + 4]
	vpinsrd xmm2, xmm2, dword ptr [r12 + 4*rax + 60], 1
	vpaddq ymm0, ymm0, ymm5
	vpsrlq ymm0, ymm0, 16
	vpinsrd xmm2, xmm2, dword ptr [r12 + 4*rax + 52], 2
	vpinsrd xmm2, xmm2, dword ptr [r12 + 4*rax + 44], 3
	vpmovzxdq ymm2, xmm2
	vpmuldq ymm1, ymm2, ymm1
	vextracti128 xmm2, ymm0, 1
	vshufps xmm0, xmm0, xmm2, 136
	vpaddq ymm1, ymm1, ymm5
	vpsrlq ymm1, ymm1, 16
	vextracti128 xmm2, ymm1, 1
	vshufps xmm1, xmm1, xmm2, 136
	vpaddd xmm0, xmm1, xmm0
	vpshufd xmm1, xmm0, 238
	vpaddd xmm0, xmm0, xmm1
	vpshufd xmm1, xmm0, 85
	vpaddd xmm0, xmm0, xmm1
	vmovd xmm1, dword ptr [r12 + 4*rdx + 56]
	vmovd edi, xmm0
	vpmovzxdq ymm0, xmmword ptr [r13 + r14 + 4]
	sub esi, edi
	movsxd rdi, dword ptr [r12 + 4*rdx + 24]
	vpinsrd xmm1, xmm1, dword ptr [r12 + 4*rdx + 48], 1
	imul rdi, r8
	movsxd r8, dword ptr [r13 + r14 + 24]
	vpinsrd xmm1, xmm1, dword ptr [r12 + 4*rdx + 40], 2
	imul r9, r8
	movsxd r8, dword ptr [r13 + r14 + 28]
	add rdi, 32768
	mov r13, qword ptr [rsp + 16]
	add r14, qword ptr [rsp + 32]
	vpinsrd xmm1, xmm1, dword ptr [r12 + 4*rdx + 32], 3
	shr rdi, 16
	imul r10, r8
	add r9, 32768
	lea rbx, [r13 + 4]
	shr r9, 16
	add r10, 32768
	vpmovzxdq ymm1, xmm1
	shr r10, 16
	add r10d, r9d
	lea r9, [8*rcx]
	add r10d, edi
	lea rdi, [r12 + 4*rax + 188]
	vpmuldq ymm0, ymm1, ymm0
	vpaddq ymm0, ymm0, ymm5
	vpsrlq ymm0, ymm0, 16
	vextracti128 xmm1, ymm0, 1
	vshufps xmm0, xmm0, xmm1, 136
	vpshufd xmm1, xmm1, 136
	vpaddd xmm0, xmm0, xmm1
	vpshufd xmm1, xmm0, 85
	vpaddd xmm0, xmm0, xmm1
	vmovd edx, xmm0
	add r10d, edx
	lea rdx, [rip + mp3_data_3498170]
	mov r8, rdx
	add r10d, esi
	lea rsi, [4*rax]
	sub r8, r9
	mov r9, rdx
	mov dword ptr [r13], r10d
	add r13, 60
	lea r10, [r12 + 8*rcx + 184]
	sub r9, rsi
	add r8, 116
	xor esi, esi
	add r9, 112
	jmp .L13b643
	nop
.L13b630:
	inc r11d
	add rsi, 32
	cmp esi, 480
	je .L13b2e0
.L13b643:
	test r11b, 1
	jne .L13b630
	vmovd xmm2, dword ptr [rdi + 4*rsi - 24]
	mov rcx, qword ptr [rsp + 8]
	mov qword ptr [rsp + 16], rbx
	movsxd rbx, dword ptr [r14 + rsi + 60]
	movsxd r15, dword ptr [r10 + 4*rsi - 48]
	mov rdx, r13
	movsxd r13, dword ptr [r14 + rsi + 40]
	movsxd rax, dword ptr [r10 + 4*rsi]
	movsxd r12, dword ptr [r14 + rsi + 32]
	vpinsrd xmm2, xmm2, dword ptr [rdi + 4*rsi - 32], 1
	vpmovsxdq ymm0, xmmword ptr [rcx + rsi + 16]
	vpmovsxdq ymm1, xmmword ptr [rcx + rsi]
	imul r15, rbx
	movsxd rbx, dword ptr [r10 + 4*rsi - 8]
	vpinsrd xmm2, xmm2, dword ptr [rdi + 4*rsi - 40], 2
	imul rbx, r13
	movsxd r13, dword ptr [r14 + rsi + 36]
	add r15, 32768
	shr r15, 16
	vpinsrd xmm2, xmm2, dword ptr [rdi + 4*rsi - 48], 3
	imul rax, r13
	movsxd r13, dword ptr [r10 + 4*rsi - 56]
	add rbx, 32768
	shr rbx, 16
	imul r13, r12
	add rax, 32768
	shr rax, 16
	vpmovzxdq ymm2, xmm2
	add r13, 32768
	shr r13, 16
	add r13d, eax
	add r13d, ebx
	mov rbx, qword ptr [rsp + 16]
	vpmuldq ymm0, ymm2, ymm0
	vmovd xmm2, dword ptr [rdi + 4*rsi - 56]
	vpinsrd xmm2, xmm2, dword ptr [rdi + 4*rsi], 1
	vpaddq ymm0, ymm0, ymm5
	vpsrlq ymm0, ymm0, 16
	vpinsrd xmm2, xmm2, dword ptr [rdi + 4*rsi - 8], 2
	vpinsrd xmm2, xmm2, dword ptr [rdi + 4*rsi - 16], 3
	vpmovzxdq ymm2, xmm2
	vpmuldq ymm1, ymm2, ymm1
	vextracti128 xmm2, ymm0, 1
	vshufps xmm0, xmm0, xmm2, 136
	vpaddq ymm1, ymm1, ymm5
	vpsrlq ymm1, ymm1, 16
	vextracti128 xmm2, ymm1, 1
	vshufps xmm1, xmm1, xmm2, 136
	vpaddd xmm0, xmm1, xmm0
	vpshufd xmm1, xmm0, 238
	vpaddd xmm0, xmm0, xmm1
	vpshufd xmm1, xmm0, 85
	vpaddd xmm0, xmm0, xmm1
	vmovd xmm1, dword ptr [r10 + 4*rsi - 16]
	vmovd r12d, xmm0
	vpmovzxdq ymm0, xmmword ptr [r14 + rsi + 44]
	sub r15d, r12d
	vpinsrd xmm1, xmm1, dword ptr [r10 + 4*rsi - 24], 1
	vpinsrd xmm1, xmm1, dword ptr [r10 + 4*rsi - 32], 2
	vpinsrd xmm1, xmm1, dword ptr [r10 + 4*rsi - 40], 3
	vpmovzxdq ymm1, xmm1
	vpmuldq ymm0, ymm1, ymm0
	vpaddq ymm0, ymm0, ymm5
	vpsrlq ymm0, ymm0, 16
	vextracti128 xmm1, ymm0, 1
	vshufps xmm0, xmm0, xmm1, 136
	vpshufd xmm1, xmm1, 136
	vpaddd xmm0, xmm0, xmm1
	vpshufd xmm1, xmm0, 85
	vpaddd xmm0, xmm0, xmm1
	vmovd eax, xmm0
	add r13d, eax
	add r13d, r15d
	mov dword ptr [rbx], r13d
	mov r13, rdx
	add rbx, 4
	vmovd xmm4, dword ptr [r8 + 4*rsi - 56]
	vpmovzxdq ymm0, xmmword ptr [r14 + rsi + 32]
	vpmovzxdq ymm1, xmmword ptr [rcx + rsi]
	vpmovzxdq ymm2, xmmword ptr [r14 + rsi + 48]
	vpmovzxdq ymm3, xmmword ptr [rcx + rsi + 16]
	add r13, -4
	vpinsrd xmm4, xmm4, dword ptr [r8 + 4*rsi - 48], 1
	vpinsrd xmm4, xmm4, dword ptr [r8 + 4*rsi - 40], 2
	vpinsrd xmm4, xmm4, dword ptr [r8 + 4*rsi - 32], 3
	vpmovzxdq ymm4, xmm4
	vpmuldq ymm0, ymm4, ymm0
	vmovd xmm4, dword ptr [r9 + 4*rsi - 56]
	vpinsrd xmm4, xmm4, dword ptr [r9 + 4*rsi - 48], 1
	vpaddq ymm0, ymm0, ymm5
	vpsrlq ymm0, ymm0, 16
	vpinsrd xmm4, xmm4, dword ptr [r9 + 4*rsi - 40], 2
	vpinsrd xmm4, xmm4, dword ptr [r9 + 4*rsi - 32], 3
	vpmovzxdq ymm4, xmm4
	vpmuldq ymm1, ymm4, ymm1
	vmovd xmm4, dword ptr [r8 + 4*rsi - 24]
	vpinsrd xmm4, xmm4, dword ptr [r8 + 4*rsi - 16], 1
	vpaddq ymm1, ymm1, ymm5
	vpsrlq ymm1, ymm1, 16
	vpinsrd xmm4, xmm4, dword ptr [r8 + 4*rsi - 8], 2
	vpinsrd xmm4, xmm4, dword ptr [r8 + 4*rsi], 3
	vpmovzxdq ymm4, xmm4
	vpmuldq ymm2, ymm4, ymm2
	vmovd xmm4, dword ptr [r9 + 4*rsi - 24]
	vpinsrd xmm4, xmm4, dword ptr [r9 + 4*rsi - 16], 1
	vpaddq ymm2, ymm2, ymm5
	vpsrlq ymm2, ymm2, 16
	vpinsrd xmm4, xmm4, dword ptr [r9 + 4*rsi - 8], 2
	vpinsrd xmm4, xmm4, dword ptr [r9 + 4*rsi], 3
	vpmovzxdq ymm4, xmm4
	vpmuldq ymm3, ymm4, ymm3
	vextracti128 xmm4, ymm0, 1
	vshufps xmm0, xmm0, xmm4, 136
	vextracti128 xmm4, ymm1, 1
	vshufps xmm1, xmm1, xmm4, 136
	vpaddd xmm0, xmm1, xmm0
	vextracti128 xmm1, ymm2, 1
	vpaddq ymm3, ymm3, ymm5
	vshufps xmm1, xmm2, xmm1, 136
	vpsrlq ymm3, ymm3, 16
	vextracti128 xmm2, ymm3, 1
	vshufps xmm2, xmm3, xmm2, 136
	vpaddd xmm1, xmm2, xmm1
	vpaddd xmm0, xmm0, xmm1
	vpshufd xmm1, xmm0, 238
	vpaddd xmm0, xmm0, xmm1
	vpshufd xmm1, xmm0, 85
	vpaddd xmm0, xmm0, xmm1
	vmovd dword ptr [rdx], xmm0
	jmp .L13b630
.L13b907:
	lea rsp, [rbp - 40]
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
	int3
	int3
	int3
	int3
	int3
	.size synth_half, . - synth_half
.endif

// 32 point cosine transform of the synthesis filter.
.ifndef FROM_C_dct32
	.section .text.dct32,"ax",@progbits
	.globl dct32
	.type dct32,@function
dct32:
	push rbp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 272
	mov qword ptr [rsp - 40], rcx
	mov eax, dword ptr [rdi + 124]
	mov ecx, dword ptr [rdi]
	mov qword ptr [rsp + 96], rdx
	mov edx, dword ptr [rdi + 64]
	mov dword ptr [rsp + 88], esi
	lea r8d, [rax + rcx]
	sub ecx, eax
	movsxd rax, ecx
	mov ecx, dword ptr [rdi + 60]
	imul rax, rax, 268112114
	add rax, 134217728
	shr rax, 28
	mov rsi, rax
	lea eax, [rdx + rcx]
	sub ecx, edx
	movsxd rcx, ecx
	imul rcx, rcx, 13171504
	add rcx, 134217728
	shr rcx, 28
	lea edx, [rcx + rsi]
	sub esi, ecx
	lea ecx, [rax + r8]
	sub r8d, eax
	mov eax, dword ptr [rdi + 32]
	mov qword ptr [rsp - 48], rdx
	mov qword ptr [rsp - 56], rcx
	mov ecx, dword ptr [rdi + 28]
	mov edx, dword ptr [rdi + 96]
	mov qword ptr [rsp - 32], rsi
	mov qword ptr [rsp], r8
	lea r9d, [rdx + rcx]
	sub ecx, edx
	movsxd rcx, ecx
	imul rcx, rcx, 198897553
	add rcx, 134217728
	shr rcx, 28
	mov rsi, rcx
	mov ecx, dword ptr [rdi + 92]
	lea edx, [rcx + rax]
	sub eax, ecx
	cdqe
	lea r11d, [rdx + r9]
	sub r9d, edx
	mov edx, dword ptr [rdi + 48]
	imul rax, rax, 180270234
	mov qword ptr [rsp - 8], r9
	add rax, 134217728
	shr rax, 28
	lea ecx, [rax + rsi]
	sub esi, eax
	mov eax, dword ptr [rdi + 112]
	mov qword ptr [rsp - 120], rcx
	mov ecx, dword ptr [rdi + 12]
	mov qword ptr [rsp + 80], rsi
	mov esi, dword ptr [rdi + 76]
	lea r8d, [rax + rcx]
	sub ecx, eax
	lea eax, [rsi + rdx]
	sub edx, esi
	movsxd rcx, ecx
	imul rsi, rcx, 252743810
	movsxd rcx, edx
	imul rcx, rcx, 90433181
	add rsi, 134217728
	add rcx, 134217728
	shr rsi, 28
	shr rcx, 28
	lea edx, [rcx + rsi]
	sub esi, ecx
	mov ecx, dword ptr [rdi + 16]
	mov qword ptr [rsp - 80], rdx
	mov edx, dword ptr [rdi + 108]
	mov qword ptr [rsp + 72], rsi
	lea esi, [rdx + rcx]
	sub ecx, edx
	movsxd rcx, ecx
	imul r9, rcx, 242662778
	lea ecx, [rax + r8]
	sub r8d, eax
	mov eax, dword ptr [rdi + 44]
	mov qword ptr [rsp - 64], rcx
	mov ecx, dword ptr [rdi + 80]
	mov qword ptr [rsp - 16], r8
	add r9, 134217728
	lea edx, [rcx + rax]
	sub eax, ecx
	shr r9, 28
	cdqe
	imul rax, rax, 114770946
	add rax, 134217728
	shr rax, 28
	lea ecx, [rax + r9]
	sub r9d, eax
	lea eax, [rdx + rsi]
	sub esi, edx
	mov edx, dword ptr [rdi + 56]
	mov qword ptr [rsp - 128], rcx
	mov qword ptr [rsp - 112], rax
	mov ecx, dword ptr [rdi + 4]
	mov eax, dword ptr [rdi + 120]
	mov qword ptr [rsp - 24], rsi
	mov esi, dword ptr [rdi + 68]
	mov qword ptr [rsp + 64], r9
	lea r12d, [rax + rcx]
	sub ecx, eax
	lea eax, [rsi + rdx]
	sub edx, esi
	movsxd rcx, ecx
	imul r15, rcx, 265530048
	movsxd rcx, edx
	imul rcx, rcx, 39387662
	add r15, 134217728
	add rcx, 134217728
	shr r15, 28
	shr rcx, 28
	lea edx, [rcx + r15]
	sub r15d, ecx
	mov ecx, dword ptr [rdi + 24]
	mov qword ptr [rsp - 88], rdx
	mov edx, dword ptr [rdi + 100]
	lea r8d, [rdx + rcx]
	sub ecx, edx
	movsxd rcx, ecx
	imul r9, rcx, 215609380
	lea ecx, [rax + r12]
	sub r12d, eax
	mov eax, dword ptr [rdi + 36]
	mov qword ptr [rsp - 72], rcx
	mov ecx, dword ptr [rdi + 88]
	add r9, 134217728
	lea esi, [rcx + rax]
	sub eax, ecx
	shr r9, 28
	mov ecx, dword ptr [rdi + 8]
	cdqe
	lea r13d, [rsi + r8]
	sub r8d, esi
	mov esi, dword ptr [rdi + 52]
	imul rax, rax, 159906814
	mov qword ptr [rsp - 104], r8
	mov r8d, dword ptr [rdi + 72]
	add rax, 134217728
	lea edx, [r8 + rsi]
	sub esi, r8d
	shr rax, 28
	lea ebp, [rax + r9]
	sub r9d, eax
	mov eax, dword ptr [rdi + 116]
	lea r14d, [rax + rcx]
	sub ecx, eax
	movsxd rcx, ecx
	lea ebx, [rdx + r14]
	sub r14d, edx
	mov edx, dword ptr [rdi + 84]
	imul r8, rcx, 260390782
	movsxd rcx, esi
	mov esi, dword ptr [rdi + 20]
	imul rcx, rcx, 65224495
	add r8, 134217728
	add rcx, 134217728
	shr r8, 28
	shr rcx, 28
	lea eax, [rcx + r8]
	sub r8d, ecx
	mov qword ptr [rsp - 96], rax
	mov eax, dword ptr [rdi + 104]
	lea r10d, [rax + rsi]
	sub esi, eax
	movsxd rax, esi
	imul rsi, rax, 230244771
	mov eax, dword ptr [rdi + 40]
	lea ecx, [rdx + rax]
	sub eax, edx
	add rsi, 134217728
	cdqe
	shr rsi, 28
	imul rax, rax, 138003405
	add rax, 134217728
	shr rax, 28
	lea edi, [rax + rsi]
	sub esi, eax
	lea eax, [rcx + r10]
	sub r10d, ecx
	mov rcx, qword ptr [rsp - 56]
	movsxd rsi, esi
	imul rsi, rsi, 126539598
	lea edx, [r11 + rcx]
	sub ecx, r11d
	mov r11, qword ptr [rsp - 112]
	mov qword ptr [rsp - 56], rcx
	mov rcx, qword ptr [rsp - 64]
	mov qword ptr [rsp + 24], rdx
	add rsi, 134217728
	shr rsi, 28
	lea edx, [r11 + rcx]
	sub ecx, r11d
	mov qword ptr [rsp - 64], rcx
	mov rcx, qword ptr [rsp - 72]
	mov qword ptr [rsp + 16], rdx
	lea edx, [r13 + rcx]
	sub ecx, r13d
	mov qword ptr [rsp + 8], rdx
	mov qword ptr [rsp - 72], rcx
	lea ecx, [rax + rbx]
	sub ebx, eax
	mov rax, qword ptr [rsp - 48]
	mov rdx, qword ptr [rsp - 120]
	mov qword ptr [rsp + 112], rcx
	mov qword ptr [rsp + 40], rbx
	mov rbx, qword ptr [rsp - 40]
	lea ecx, [rdx + rax]
	sub eax, edx
	mov rdx, qword ptr [rsp - 128]
	mov qword ptr [rsp - 48], rax
	mov rax, qword ptr [rsp - 80]
	mov qword ptr [rsp - 112], rcx
	lea ecx, [rdx + rax]
	sub eax, edx
	mov qword ptr [rsp - 80], rax
	mov rax, qword ptr [rsp - 88]
	mov qword ptr [rsp - 120], rcx
	lea ecx, [rbp + rax]
	sub eax, ebp
	mov qword ptr [rsp - 128], rcx
	mov rcx, qword ptr [rsp - 96]
	mov qword ptr [rsp - 88], rax
	lea eax, [rdi + rcx]
	sub ecx, edi
	mov qword ptr [rsp + 104], rax
	movsxd rax, dword ptr [rsp]
	mov qword ptr [rsp - 96], rcx
	imul rax, rax, 267142866
	add rax, 134217728
	shr rax, 28
	mov rdx, rax
	movsxd rax, dword ptr [rsp - 8]
	imul rax, rax, 26311276
	add rax, 134217728
	shr rax, 28
	lea ecx, [rax + rdx]
	sub edx, eax
	movsxd rax, dword ptr [rsp - 16]
	mov qword ptr [rsp + 56], rdx
	mov qword ptr [rsp], rcx
	imul rax, rax, 207503414
	add rax, 134217728
	shr rax, 28
	mov rdx, rax
	movsxd rax, dword ptr [rsp - 24]
	imul rax, rax, 170293651
	add rax, 134217728
	shr rax, 28
	lea ecx, [rax + rdx]
	sub edx, eax
	movsxd rax, r12d
	imul rax, rax, 256876715
	mov qword ptr [rsp + 48], rdx
	mov qword ptr [rsp - 8], rcx
	add rax, 134217728
	shr rax, 28
	mov rdx, rax
	movsxd rax, dword ptr [rsp - 104]
	imul rax, rax, 77922700
	add rax, 134217728
	shr rax, 28
	lea ecx, [rax + rdx]
	sub edx, eax
	movsxd rax, r14d
	imul rbp, rax, 236738937
	movsxd rax, r10d
	mov qword ptr [rsp - 16], rcx
	mov qword ptr [rsp - 104], rdx
	imul rax, rax, 126539598
	add rbp, 134217728
	add rax, 134217728
	shr rbp, 28
	shr rax, 28
	lea ecx, [rax + rbp]
	sub ebp, eax
	movsxd rax, dword ptr [rsp - 32]
	mov qword ptr [rsp - 24], rcx
	imul r13, rax, 267142866
	movsxd rax, dword ptr [rsp + 80]
	imul rax, rax, 26311276
	add r13, 134217728
	shr r13, 28
	add rax, 134217728
	shr rax, 28
	lea edi, [rax + r13]
	sub r13d, eax
	movsxd rax, dword ptr [rsp + 72]
	mov qword ptr [rsp - 32], rdi
	mov rdi, qword ptr [rsp + 16]
	imul r12, rax, 207503414
	movsxd rax, dword ptr [rsp + 64]
	imul rax, rax, 170293651
	add r12, 134217728
	shr r12, 28
	add rax, 134217728
	shr rax, 28
	lea edx, [rax + r12]
	sub r12d, eax
	movsxd rax, r15d
	mov r15d, dword ptr [rsp + 88]
	imul r14, rax, 256876715
	movsxd rax, r9d
	mov r9, qword ptr [rsp + 104]
	mov qword ptr [rsp + 120], rdx
	imul rax, rax, 77922700
	add r14, 134217728
	add rax, 134217728
	shr r14, 28
	shr rax, 28
	lea ecx, [rax + r14]
	sub r14d, eax
	movsxd rax, r8d
	mov r8, qword ptr [rsp + 112]
	imul r10, rax, 236738937
	mov qword ptr [rsp + 128], rcx
	add r10, 134217728
	shr r10, 28
	lea eax, [rsi + r10]
	sub r10d, esi
	mov rsi, qword ptr [rsp + 24]
	mov qword ptr [rsp + 136], rax
	add edi, esi
	mov rsi, qword ptr [rsp + 8]
	add esi, r8d
	lea r8d, [rsi + rdi]
	sub edi, esi
	mov rsi, qword ptr [rsp - 32]
	movsxd rdi, edi
	mov dword ptr [rbx + 4*r15 + 480], r8d
	mov r8, qword ptr [rsp + 96]
	imul rdi, rdi, 189812531
	add rdi, 134217728
	shr rdi, 28
	mov dword ptr [r8 + 4*r15], edi
	mov rdi, qword ptr [rsp - 112]
	mov r8, qword ptr [rsp - 120]
	add edi, r8d
	mov r8, qword ptr [rsp - 128]
	mov qword ptr [rsp + 80], rdi
	lea r8d, [r9 + r8]
	lea r9d, [rdx + rsi]
	mov rsi, qword ptr [rsp - 24]
	mov qword ptr [rsp + 88], r8
	add r8d, edi
	lea edi, [rax + rcx]
	mov qword ptr [rsp + 64], r9
	lea eax, [rdi + r9]
	mov dword ptr [rbx + 4*r15 + 448], r8d
	mov qword ptr [rsp + 72], rdi
	mov r9, qword ptr [rsp - 8]
	lea r11d, [rax + rax]
	mov qword ptr [rsp + 32], rax
	sub r11d, r8d
	movsxd r8, dword ptr [rsp - 48]
	imul rdi, r8, 263277544
	movsxd r8, dword ptr [rsp - 80]
	imul rcx, r8, 52369160
	movsxd r8, dword ptr [rsp - 88]
	add rdi, 134217728
	shr rdi, 28
	mov qword ptr [rsp + 144], rdi
	imul rdx, r8, 223195925
	movsxd r8, dword ptr [rsp - 96]
	add rcx, 134217728
	shr rcx, 28
	mov qword ptr [rsp + 152], rcx
	imul rax, r8, 149134749
	mov r8, qword ptr [rsp]
	add rdx, 134217728
	shr rdx, 28
	mov qword ptr [rsp + 160], rdx
	add r8d, r9d
	mov r9, qword ptr [rsp - 16]
	add rax, 134217728
	shr rax, 28
	mov qword ptr [rsp + 256], r8
	mov qword ptr [rsp + 168], rax
	add r9d, esi
	lea esi, [rcx + rdi]
	lea ecx, [rax + rdx]
	movsxd rdx, dword ptr [rsp + 56]
	lea eax, [rcx + rsi]
	mov qword ptr [rsp + 224], rcx
	mov qword ptr [rsp + 216], rsi
	mov qword ptr [rsp + 264], r9
	add r9d, r8d
	lea r8d, [rax + rax]
	mov qword ptr [rsp + 192], rax
	mov dword ptr [rbx + 4*r15 + 416], r9d
	mov dword ptr [rbx + 4*r15 + 384], r11d
	sub r8d, r11d
	imul rdx, rdx, 263277544
	add rdx, 134217728
	shr rdx, 28
	mov rdi, rdx
	mov qword ptr [rsp + 176], rdx
	movsxd rdx, dword ptr [rsp + 48]
	imul rcx, rdx, 52369160
	movsxd rdx, dword ptr [rsp - 104]
	imul rsi, rdx, 223195925
	movsxd rdx, ebp
	add rcx, 134217728
	imul rdx, rdx, 149134749
	shr rcx, 28
	mov qword ptr [rsp + 184], rcx
	add rsi, 134217728
	add rdx, 134217728
	shr rsi, 28
	shr rdx, 28
	mov qword ptr [rsp + 200], rsi
	mov rax, rdx
	mov qword ptr [rsp + 208], rdx
	lea edx, [rcx + rdi]
	movsxd rcx, r13d
	imul rcx, rcx, 263277544
	add esi, eax
	mov qword ptr [rsp + 240], rdx
	movsxd rax, r10d
	mov r10, qword ptr [rsp - 40]
	add edx, esi
	mov qword ptr [rsp + 248], rsi
	lea r11d, [rdx + rdx]
	mov qword ptr [rsp + 232], rdx
	sub r11d, r9d
	add rcx, 134217728
	shr rcx, 28
	mov rbx, rcx
	mov qword ptr [rsp + 48], rcx
	movsxd rcx, r12d
	imul rdx, rcx, 52369160
	movsxd rcx, r14d
	imul rcx, rcx, 223195925
	add rdx, 134217728
	add rcx, 134217728
	shr rdx, 28
	shr rcx, 28
	mov r9, rdx
	mov qword ptr [rsp + 56], rdx
	mov rdx, rcx
	mov qword ptr [rsp - 104], rcx
	imul rcx, rax, 149134749
	lea eax, [r9 + rbx]
	mov rbx, r15
	mov qword ptr [rsp - 80], rax
	add rcx, 134217728
	shr rcx, 28
	mov qword ptr [rsp - 96], rcx
	add ecx, edx
	add eax, ecx
	mov qword ptr [rsp - 48], rcx
	lea r13d, [rax + rax]
	mov qword ptr [rsp - 88], rax
	movsxd rax, dword ptr [rsp - 56]
	sub r13d, dword ptr [rsp + 32]
	imul rsi, rax, 263277544
	movsxd rax, dword ptr [rsp - 64]
	lea ebp, [r13 + r13]
	sub ebp, r8d
	imul r9, rax, 52369160
	movsxd rax, dword ptr [rsp - 72]
	add rsi, 134217728
	shr rsi, 28
	imul rdx, rax, 223195925
	movsxd rax, dword ptr [rsp + 40]
	add r9, 134217728
	shr r9, 28
	lea r12d, [r9 + rsi]
	sub esi, r9d
	imul rdi, rax, 149134749
	add rdx, 134217728
	shr rdx, 28
	add rdi, 134217728
	shr rdi, 28
	lea eax, [rdi + rdx]
	sub edx, edi
	mov qword ptr [rsp + 40], rax
	add eax, r12d
	mov dword ptr [r10 + 4*r15 + 352], eax
	mov dword ptr [r10 + 4*r15 + 320], r8d
	mov r8, qword ptr [rsp + 8]
	sub r8d, dword ptr [rsp + 112]
	mov dword ptr [rsp + 32], eax
	mov rax, qword ptr [rsp + 24]
	sub eax, dword ptr [rsp + 16]
	mov dword ptr [r10 + 4*r15 + 288], r11d
	mov dword ptr [r10 + 4*r15 + 256], ebp
	sub r12d, dword ptr [rsp + 40]
	cdqe
	movsxd r8, r8d
	movsxd r9, r12d
	imul rax, rax, 248002024
	imul r8, r8, 102725802
	imul r9, r9, 189812531
	add rax, 134217728
	add r8, 134217728
	add r9, 134217728
	shr rax, 28
	shr r8, 28
	shr r9, 27
	lea r14d, [r8 + rax]
	sub eax, r8d
	mov r8, qword ptr [rsp + 96]
	and r9d, -2
	cdqe
	mov dword ptr [r10 + 4*r15 + 224], r14d
	mov r10, qword ptr [rsp - 128]
	sub r10d, dword ptr [rsp + 104]
	imul rax, rax, 189812531
	add rax, 134217728
	shr rax, 27
	and eax, -2
	sub eax, r14d
	mov dword ptr [r8 + 4*r15 + 256], eax
	mov rax, qword ptr [rsp - 112]
	sub eax, dword ptr [rsp - 120]
	mov r15, qword ptr [rsp + 128]
	sub r15d, dword ptr [rsp + 136]
	cdqe
	imul rax, rax, 248002024
	add rax, 134217728
	shr rax, 28
	mov r8, rax
	mov qword ptr [rsp - 72], rax
	movsxd rax, r10d
	imul rax, rax, 102725802
	add rax, 134217728
	shr rax, 28
	lea r10d, [rax + r8]
	mov r8, qword ptr [rsp]
	sub r8d, dword ptr [rsp - 8]
	mov qword ptr [rsp - 64], rax
	lea ecx, [r10 + r10]
	mov qword ptr [rsp - 56], r10
	mov r10, qword ptr [rsp - 16]
	sub r10d, dword ptr [rsp - 24]
	sub ecx, ebp
	movsxd r8, r8d
	movsxd r14, r10d
	imul r8, r8, 248002024
	mov r10, qword ptr [rsp - 32]
	sub r10d, dword ptr [rsp + 120]
	imul r14, r14, 102725802
	add r8, 134217728
	add r14, 134217728
	shr r8, 28
	shr r14, 28
	lea eax, [r14 + r8]
	sub r8d, r14d
	mov r14, qword ptr [rsp + 64]
	sub r14d, dword ptr [rsp + 72]
	lea ebp, [rax + rax]
	mov qword ptr [rsp - 128], rax
	movsxd rax, r10d
	movsxd r8, r8d
	sub ebp, r11d
	movsxd r11, r15d
	imul rax, rax, 248002024
	imul r8, r8, 189812531
	imul r11, r11, 102725802
	movsxd r14, r14d
	add rax, 134217728
	add r8, 134217728
	imul r14, r14, 189812531
	add r11, 134217728
	shr rax, 28
	shr r8, 27
	shr r11, 28
	mov qword ptr [rsp + 16], rax
	and r8d, 2147483646
	sub r8d, dword ptr [rsp - 128]
	mov qword ptr [rsp - 112], r11
	add r11d, eax
	lea eax, [r11 + r11]
	mov qword ptr [rsp + 24], r11
	mov r11, qword ptr [rsp + 96]
	add r14, 134217728
	sub eax, r13d
	mov r13, qword ptr [rsp - 40]
	shr r14, 27
	lea r10d, [rax + rax]
	mov qword ptr [rsp - 120], rax
	movsxd rax, esi
	and r14d, 2147483646
	sub r10d, ecx
	imul rax, rax, 248002024
	add r8d, r8d
	mov dword ptr [r13 + 4*rbx + 192], ecx
	movsxd rcx, edx
	mov dword ptr [r13 + 4*rbx + 160], ebp
	mov dword ptr [r13 + 4*rbx + 128], r10d
	imul rdx, rcx, 102725802
	add rax, 134217728
	shr rax, 28
	add rdx, 134217728
	shr rdx, 28
	lea ecx, [rdx + rax]
	sub eax, edx
	mov rdx, qword ptr [rsp + 216]
	sub edx, dword ptr [rsp + 224]
	cdqe
	lea edi, [rcx + rcx]
	sub edi, dword ptr [rsp + 32]
	imul rax, rax, 189812531
	movsxd rdx, edx
	add rax, 134217728
	sub r9d, edi
	mov dword ptr [r13 + 4*rbx + 96], edi
	imul rsi, rdx, 189812531
	mov rdx, qword ptr [rsp + 200]
	sub edx, dword ptr [rsp + 208]
	mov r13, qword ptr [rsp + 256]
	sub r13d, dword ptr [rsp + 264]
	shr rax, 27
	mov dword ptr [r11 + 4*rbx + 128], r9d
	and eax, 2147483646
	sub eax, ecx
	mov rcx, qword ptr [rsp + 160]
	sub ecx, dword ptr [rsp + 168]
	add eax, eax
	add rsi, 134217728
	sub eax, r9d
	shr rsi, 27
	movsxd rdx, edx
	movsxd r13, r13d
	mov dword ptr [r11 + 4*rbx + 384], eax
	mov rax, qword ptr [rsp + 144]
	sub eax, dword ptr [rsp + 152]
	and esi, 2147483646
	imul r13, r13, 189812531
	movsxd rcx, ecx
	imul rdi, rcx, 102725802
	add r13, 134217728
	cdqe
	shr r13, 27
	imul rax, rax, 248002024
	and r13d, -2
	add rdi, 134217728
	shr rdi, 28
	add rax, 134217728
	shr rax, 28
	lea ecx, [rdi + rax]
	sub eax, edi
	mov qword ptr [rsp + 8], rcx
	add ecx, ecx
	sub ecx, dword ptr [rsp + 192]
	cdqe
	imul rax, rax, 189812531
	lea r15d, [rcx + rcx]
	sub esi, ecx
	mov rcx, qword ptr [rsp + 176]
	sub ecx, dword ptr [rsp + 184]
	add rax, 134217728
	sub r15d, r10d
	imul r10, rdx, 102725802
	shr rax, 27
	and eax, 1073741822
	sub eax, dword ptr [rsp + 8]
	movsxd rcx, ecx
	add r10, 134217728
	imul rcx, rcx, 248002024
	shr r10, 28
	shl eax, 2
	add rcx, 134217728
	shr rcx, 28
	lea edx, [r10 + rcx]
	sub ecx, r10d
	lea r12d, [rdx + rdx]
	sub r12d, dword ptr [rsp + 232]
	movsxd rcx, ecx
	imul rcx, rcx, 189812531
	lea r9d, [r12 + r12]
	add rcx, 134217728
	sub r9d, ebp
	mov rbp, qword ptr [rsp - 40]
	shr rcx, 27
	sub r13d, r9d
	and ecx, 1073741822
	sub ecx, edx
	shl ecx, 2
	mov dword ptr [rbp + 4*rbx + 64], r15d
	mov dword ptr [rbp + 4*rbx + 32], r9d
	mov r9, qword ptr [rsp + 240]
	sub r9d, dword ptr [rsp + 248]
	mov dword ptr [r11 + 4*rbx + 64], r13d
	movsxd r9, r9d
	imul r9, r9, 189812531
	add r9, 134217728
	shr r9, 27
	and r9d, 2147483646
	sub r9d, r12d
	lea ebp, [r9 + r9]
	sub ebp, r13d
	sub r8d, ebp
	mov dword ptr [r11 + 4*rbx + 192], ebp
	lea edx, [r8 + 2*r9]
	mov dword ptr [r11 + 4*rbx + 320], r8d
	sub ecx, edx
	mov rdx, qword ptr [rsp - 104]
	sub edx, dword ptr [rsp - 96]
	mov dword ptr [r11 + 4*rbx + 448], ecx
	mov rcx, qword ptr [rsp + 48]
	sub ecx, dword ptr [rsp + 56]
	movsxd rdx, edx
	movsxd rcx, ecx
	imul r8, rdx, 102725802
	imul rcx, rcx, 248002024
	add r8, 134217728
	add rcx, 134217728
	shr r8, 28
	shr rcx, 28
	lea edx, [r8 + rcx]
	sub ecx, r8d
	lea r9d, [rdx + rdx]
	sub r9d, dword ptr [rsp - 88]
	movsxd rcx, ecx
	imul rcx, rcx, 189812531
	lea r10d, [r9 + r9]
	sub r10d, dword ptr [rsp - 120]
	add rcx, 134217728
	shr rcx, 27
	and ecx, 536870910
	sub ecx, edx
	shl ecx, 3
	sub r14d, r10d
	add r10d, r10d
	sub r10d, r15d
	mov r15, qword ptr [rsp - 40]
	add r14d, r14d
	mov dword ptr [r15 + 4*rbx], r10d
	mov r15, qword ptr [rsp + 80]
	sub r15d, dword ptr [rsp + 88]
	movsxd r15, r15d
	imul r15, r15, 189812531
	add r15, 134217728
	shr r15, 27
	and r15d, -2
	sub r15d, r10d
	mov r10, qword ptr [rsp - 80]
	sub r10d, dword ptr [rsp - 48]
	mov dword ptr [r11 + 4*rbx + 32], r15d
	movsxd r10, r10d
	imul r10, r10, 189812531
	add r10, 134217728
	shr r10, 27
	and r10d, 1073741822
	sub r10d, r9d
	mov r9d, r14d
	lea ebp, [4*r10]
	sub r9d, r15d
	sub ebp, r14d
	lea r14d, [rsi + rsi]
	mov dword ptr [r11 + 4*rbx + 96], r9d
	sub r14d, r9d
	mov r9, qword ptr [rsp + 16]
	sub r9d, dword ptr [rsp - 112]
	mov dword ptr [r11 + 4*rbx + 160], r14d
	movsxd r9, r9d
	imul r9, r9, 189812531
	add r9, 134217728
	shr r9, 27
	and r9d, 1073741822
	sub r9d, dword ptr [rsp + 24]
	shl r9d, 2
	sub r9d, ebp
	sub ebp, r14d
	mov r14, qword ptr [rsp - 72]
	sub r14d, dword ptr [rsp - 64]
	mov r15d, r9d
	mov dword ptr [r11 + 4*rbx + 224], ebp
	movsxd r14, r14d
	imul r14, r14, 189812531
	add r14, 134217728
	shr r14, 27
	and r14d, 2147483646
	sub r14d, dword ptr [rsp - 56]
	add r14d, r14d
	sub r14d, ebp
	sub r15d, r14d
	mov dword ptr [r11 + 4*rbx + 288], r14d
	lea edi, [r15 + 2*rsi]
	mov dword ptr [r11 + 4*rbx + 352], r15d
	sub eax, edi
	mov dword ptr [r11 + 4*rbx + 416], eax
	add eax, r9d
	lea eax, [rax + 4*r10]
	sub ecx, eax
	mov dword ptr [r11 + 4*rbx + 480], ecx
	add rsp, 272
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
	.size dct32, . - dct32
.endif

// Adds a fraction of a second to a timer.
.ifndef FROM_C_mad_timer_add
	.section .text.mad_timer_add,"ax",@progbits
	.globl mad_timer_add
	.type mad_timer_add,@function
mad_timer_add:
	mov r8, rdx
	lea rax, [rcx - 1]
	mov qword ptr [rdi], rsi
	cmp rax, rdx
	jae .L13c800
	mov rax, r8
	xor edx, edx
	div rcx
	mov r8, rdx
	add rsi, rax
	mov qword ptr [rdi], rsi
.L13c800:
	cmp rcx, 22049
	jg .L13c85d
	cmp rcx, 11024
	jg .L13c8b4
	cmp rcx, 2
	jb .L13c9e7
	cmp rcx, 1000
	je .L13c9f0
	mov rax, r8
	mov rdx, rcx
	cmp rcx, 8000
	jne .L13c940
	imul r8, r8, 44100
	mov qword ptr [rdi + 8], r8
	cmp r8, 352800000
	jb .L13c930
	jmp .L13caaa
.L13c85d:
	cmp rcx, 44099
	jg .L13c8f6
	cmp rcx, 22050
	je .L13ca44
	cmp rcx, 24000
	je .L13ca78
	mov rax, r8
	mov rdx, rcx
	cmp rcx, 32000
	jne .L13c940
	imul r8, r8, 11025
	mov qword ptr [rdi + 8], r8
	cmp r8, 352800000
	jb .L13c930
	jmp .L13caaa
.L13c8b4:
	cmp rcx, 11025
	je .L13ca0d
	cmp rcx, 12000
	je .L13ca2a
	mov rax, r8
	mov rdx, rcx
	cmp rcx, 16000
	jne .L13c940
	imul r8, r8, 22050
	mov qword ptr [rdi + 8], r8
	cmp r8, 352800000
	jb .L13c930
	jmp .L13caaa
.L13c8f6:
	cmp rcx, 44100
	je .L13ca5e
	cmp rcx, 48000
	je .L13ca92
	mov rax, r8
	mov rdx, rcx
	cmp rcx, 352800000
	jne .L13c940
	mov qword ptr [rdi + 8], r8
	cmp r8, 352800000
	jae .L13caaa
.L13c930:
	ret
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L13c940:
	mov r9, rdx
	xor edx, edx
	div r9
	mov rax, r9
	test rdx, rdx
	jne .L13c940
	mov rax, r8
	xor edx, edx
	mov r11d, 352800000
	div r9
	xor edx, edx
	mov r8, rax
	mov rax, rcx
	div r9
	mov r10, rax
	cmp r9, rcx
	ja .L13c990
	mov eax, 352800000
	mov rdx, r10
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L13c980:
	mov r11, rdx
	xor edx, edx
	div r11
	mov rax, r11
	test rdx, rdx
	jne .L13c980
.L13c990:
	mov eax, 352800000
	xor edx, edx
	div r11
	xor edx, edx
	mov r9, rax
	mov rax, r10
	div r11
	mov rcx, rax
	cmp rax, r9
	jae .L13cad9
	mov eax, r9d
	xor edx, edx
	div ecx
	mov r9d, eax
	imul r9, r8
	imul r8, rdx
	xor edx, edx
	mov rax, r8
	div rcx
	mov r8, rax
	add r8, r9
	mov qword ptr [rdi + 8], r8
	cmp r8, 352800000
	jb .L13c930
	jmp .L13caaa
.L13c9e7:
	mov qword ptr [rdi + 8], 0
	ret
.L13c9f0:
	imul r8, r8, 352800
	mov qword ptr [rdi + 8], r8
	cmp r8, 352800000
	jb .L13c930
	jmp .L13caaa
.L13ca0d:
	imul r8, r8, 32000
	mov qword ptr [rdi + 8], r8
	cmp r8, 352800000
	jb .L13c930
	jmp .L13caaa
.L13ca2a:
	imul r8, r8, 29400
	mov qword ptr [rdi + 8], r8
	cmp r8, 352800000
	jb .L13c930
	jmp .L13caaa
.L13ca44:
	imul r8, r8, 16000
	mov qword ptr [rdi + 8], r8
	cmp r8, 352800000
	jb .L13c930
	jmp .L13caaa
.L13ca5e:
	imul r8, r8, 8000
	mov qword ptr [rdi + 8], r8
	cmp r8, 352800000
	jb .L13c930
	jmp .L13caaa
.L13ca78:
	imul r8, r8, 14700
	mov qword ptr [rdi + 8], r8
	cmp r8, 352800000
	jb .L13c930
	jmp .L13caaa
.L13ca92:
	imul r8, r8, 7350
	mov qword ptr [rdi + 8], r8
	cmp r8, 352800000
	jb .L13c930
.L13caaa:
	mov rdx, r8
	movabs rax, 13706641945744095
	shr rdx, 8
	mulx rax, rax, rax
	shr rax, 10
	add rsi, rax
	imul rax, rax, 352800000
	mov qword ptr [rdi], rsi
	sub r8, rax
	mov qword ptr [rdi + 8], r8
	ret
.L13cad9:
	cmp rcx, r8
	jae .L13cb12
	mov rax, r8
	xor edx, edx
	div rcx
	mov r10, rax
	imul r10, r9
	imul r9, rdx
	xor edx, edx
	mov rax, r9
	div rcx
	mov r8, rax
	add r8, r10
	mov qword ptr [rdi + 8], r8
	cmp r8, 352800000
	jb .L13c930
	jmp .L13caaa
.L13cb12:
	imul r9, r8
	xor edx, edx
	mov rax, r9
	div rcx
	mov r8, rax
	mov qword ptr [rdi + 8], r8
	cmp r8, 352800000
	jb .L13c930
	jmp .L13caaa
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size mad_timer_add, . - mad_timer_add
.endif
