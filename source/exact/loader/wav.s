// The exact code of loader/wav.c, function by function. Assembled, it is byte for byte what the original has.
	.include "loader/names.inc"
	.intel_syntax noprefix

// Reads a WAVE or similar header and sets up the decoder.
.ifndef FROM_C_drwav_init__internal
	.section .text.drwav_init__internal,"ax",@progbits
	.globl drwav_init__internal
	.type drwav_init__internal,@function
drwav_init__internal:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 4488
	mov r12, rdx
	mov rbx, rdi
	xor r14d, r14d
	mov qword ptr [rbp - 240], rsi
	mov qword ptr [rbp - 296], 0
	mov dword ptr [rbp - 152], ecx
	test cl, 1
	jne .L108c53
	cmp qword ptr [rbx + 24], 0
	je .L108c53
	mov rdi, qword ptr [rbx + 32]
	xor esi, esi
	mov edx, 2
	xor r15d, r15d
	call qword ptr [rbx + 16]
	mov r14d, 0
	test eax, eax
	je .L108c40
	mov rdi, qword ptr [rbx + 32]
	lea rsi, [rbp - 296]
	call qword ptr [rbx + 24]
	test eax, eax
	setne al
	cmp qword ptr [rbp - 296], 0
	setns cl
	and cl, al
	movzx r14d, cl
.L108c40:
	mov rdi, qword ptr [rbx + 32]
	xor esi, esi
	xor edx, edx
	call qword ptr [rbx + 16]
	test eax, eax
	je .L109130
.L108c53:
	vpxor xmm0, xmm0, xmm0
	mov qword ptr [rbp - 192], 0
	vmovdqu ymmword ptr [rbp - 224], ymm0
	mov rax, qword ptr [rbx]
	test rax, rax
	je .L10a787
	mov rdi, qword ptr [rbx + 32]
	lea rsi, [rbp - 60]
	mov edx, 4
	vzeroupper
	call rax
	xor r15d, r15d
	cmp rax, 4
	jne .L109130
	movzx eax, byte ptr [rbp - 60]
	cmp eax, 70
	je .L10903b
	cmp eax, 114
	je .L108f5e
	cmp eax, 82
	jne .L109130
	movzx ecx, byte ptr [rbp - 59]
	movzx eax, byte ptr [rbp - 58]
	mov edx, ecx
	mov esi, eax
	xor dl, 73
	xor sil, 70
	or sil, dl
	movzx edx, byte ptr [rbp - 57]
	sete dil
	cmp dl, 70
	sete r8b
	xor esi, esi
	test dil, r8b
	jne .L108d0b
	cmp dl, 88
	mov esi, 1
	sete r8b
	test dil, r8b
	jne .L108d0b
	xor cl, 70
	xor al, 54
	xor dl, 52
	xor r15d, r15d
	mov esi, 3
	or al, cl
	or dl, al
	jne .L109130
.L108d0b:
	lea r15, [rbx + 72]
	mov dword ptr [rbx + 72], esi
	mov r13d, 4
.L108d18:
	mov rax, qword ptr [rbx]
	test rax, rax
	je .L10a787
	mov rdi, qword ptr [rbx + 32]
	lea rsi, [rbp - 4512]
	mov edx, 4
	call rax
	cmp rax, 4
	jne .L10912d
	mov ecx, dword ptr [r15]
	cmp ecx, 2
	jae .L10911b
.L108d4c:
	mov rcx, qword ptr [rbx]
	test rcx, rcx
	je .L10a787
	mov rdi, qword ptr [rbx + 32]
	lea rsi, [rbp - 384]
	mov edx, 4
	add r13, rax
	call rcx
	add r13, rax
	mov qword ptr [rbp - 264], r13
	mov qword ptr [rbp - 48], r13
	cmp rax, 4
	jne .L10912d
	vmovd xmm0, dword ptr [rbp - 384]
	movzx eax, byte ptr [rbp - 381]
	mov qword ptr [rbp - 128], r15
	mov cl, 1
	mov r15d, 0
	vpinsrb xmm0, xmm0, byte ptr [rbp - 382], 2
	vpinsrb xmm0, xmm0, eax, 3
	vmovd eax, xmm0
	cmp eax, 1163280727
	jne .L109130
.L108dbf:
	mov rax, qword ptr [rbp - 128]
	mov dword ptr [rbp - 244], ecx
	mov edx, dword ptr [rax]
	cmp edx, 3
	jne .L109148
	mov rdi, qword ptr [rbx]
	mov rsi, qword ptr [rbx + 32]
	lea rcx, [rbp - 48]
	lea r8, [rbp - 4512]
	mov edx, 3
	mov qword ptr [rbp - 176], r12
	call drwav__read_chunk_header
	test eax, eax
	jne .L10912d
	cmp dword ptr [rbp - 4512], 875983716
	jne .L10912d
	mov rdi, qword ptr [rbx + 32]
	mov r12, qword ptr [rbp - 4496]
	mov r15d, dword ptr [rbp - 4488]
	mov esi, 8
	mov edx, 1
	call qword ptr [rbx + 16]
	test eax, eax
	je .L10912d
	mov rax, qword ptr [rbx]
	test rax, rax
	je .L10a787
	mov rcx, qword ptr [rbp - 48]
	mov rdi, qword ptr [rbx + 32]
	lea rsi, [rbp - 384]
	mov edx, 8
	mov qword ptr [rbp - 144], rcx
	call rax
	cmp rax, 8
	jne .L10912d
	mov r13, rax
	mov rax, qword ptr [rbx]
	test rax, rax
	je .L10a787
	mov rcx, qword ptr [rbp - 384]
	mov rdi, qword ptr [rbx + 32]
	lea rsi, [rbp - 384]
	mov edx, 8
	mov qword ptr [rbp - 168], rcx
	call rax
	mov qword ptr [rbp - 264], rax
	cmp rax, 8
	jne .L10912d
	mov rax, qword ptr [rbp - 384]
	add r12, r15
	add r12, -24
	mov qword ptr [rbp - 80], r12
	mov qword ptr [rbp - 72], rax
	je .L108f1c
	mov r15, qword ptr [rbp - 80]
	mov rax, qword ptr [rbx + 16]
	mov r12, qword ptr [rbx + 32]
	mov rcx, r15
	mov qword ptr [rbp - 56], rax
	shr rcx, 31
	je .L108f06
	mov r15, qword ptr [rbp - 80]
.L108ede:
	mov rdi, r12
	mov esi, 2147483647
	mov edx, 1
	call qword ptr [rbp - 56]
	test eax, eax
	je .L10912d
	add r15, -2147483647
	cmp r15, 2147483647
	ja .L108ede
.L108f06:
	mov rdi, r12
	mov esi, r15d
	mov edx, 1
	call qword ptr [rbp - 56]
	test eax, eax
	je .L10912d
.L108f1c:
	mov rax, qword ptr [rbp - 144]
	mov rcx, qword ptr [rbp - 264]
	mov dword ptr [rbp - 132], r14d
	mov r12, qword ptr [rbp - 176]
	mov r14, qword ptr [rbp - 72]
	lea rax, [rax + r13 + 8]
	add rcx, rax
	add rcx, qword ptr [rbp - 80]
	mov rax, qword ptr [rbp - 128]
	mov qword ptr [rbp - 48], rcx
	mov qword ptr [rbp - 264], rcx
	mov edx, dword ptr [rax]
	jmp .L10915d
.L108f5e:
	cmp byte ptr [rbp - 59], 105
	jne .L109130
	cmp byte ptr [rbp - 58], 102
	jne .L109130
	cmp byte ptr [rbp - 57], 102
	jne .L109130
	mov dword ptr [rbx + 72], 2
	mov qword ptr [rbp - 176], r12
	mov rax, qword ptr [rbx]
	test rax, rax
	je .L10a787
	mov rdi, qword ptr [rbx + 32]
	lea rsi, [rbp - 4512]
	mov edx, 12
	call rax
	cmp rax, 12
	jne .L109130
	vmovq xmm0, qword ptr [rbp - 4512]
	vmovq xmm2, qword ptr [rbp - 4504]
	mov r12, rax
	vpcmpeqb xmm0, xmm0, xmmword ptr [rip + wav_block_ab74e0]
	vpcmpeqb xmm2, xmm2, xmmword ptr [rip + wav_block_ab7d20]
	vpmovzxbw xmm1, xmm0
	vpand xmm0, xmm0, xmm2
	vpshufb xmm0, xmm0, xmmword ptr [rip + wav_block_ab7b40]
	vpunpckhqdq xmm0, xmm0, xmm1
	vpsllw xmm0, xmm0, 15
	vpacksswb xmm0, xmm0, xmm0
	vpmovmskb eax, xmm0
	cmp al, -1
	jne .L109130
	mov eax, dword ptr [rbx + 72]
	cmp rax, 4
	ja .L109130
	lea rdx, [rip + jpt_109029]
	lea rcx, [rbx + 72]
	mov r13d, 16
	movsxd rax, dword ptr [rdx + 4*rax]
	mov qword ptr [rbp - 128], rcx
	add rax, rdx
	jmp rax
	mov r12, qword ptr [rbp - 176]
	lea r15, [rbx + 72]
	jmp .L108d18
.L10903b:
	cmp byte ptr [rbp - 59], 79
	jne .L109130
	cmp byte ptr [rbp - 58], 82
	jne .L109130
	cmp byte ptr [rbp - 57], 77
	jne .L109130
	lea rax, [rbx + 72]
	mov dword ptr [rbx + 72], 4
	mov r13d, 4
	mov qword ptr [rbp - 128], rax
.L10906e:
	mov rax, qword ptr [rbx]
	test rax, rax
	je .L10a787
	mov rdi, qword ptr [rbx + 32]
	lea rsi, [rbp - 4512]
	mov edx, 4
	call rax
	cmp rax, 4
	jne .L10912d
	movbe ecx, dword ptr [rbp - 4512]
	cmp ecx, 18
	jb .L10912d
	mov rcx, qword ptr [rbx]
	test rcx, rcx
	je .L10a787
	mov rdi, qword ptr [rbx + 32]
	lea rsi, [rbp - 384]
	mov edx, 4
	add r13, rax
	call rcx
	add r13, rax
	mov qword ptr [rbp - 264], r13
	mov qword ptr [rbp - 48], r13
	cmp rax, 4
	jne .L10912d
	cmp byte ptr [rbp - 384], 65
	jne .L109130
	movzx eax, byte ptr [rbp - 383]
	movzx ecx, byte ptr [rbp - 382]
	xor al, 73
	xor cl, 70
	or cl, al
	movzx eax, byte ptr [rbp - 381]
	sete cl
	cmp al, 70
	sete dl
	and dl, cl
	cmp dl, 1
	jne .L1093bc
	mov cl, 1
	jmp .L108dbf
.L10911b:
	cmp ecx, 3
	jne .L10912d
	cmp dword ptr [rbp - 4512], -1
	je .L108d4c
.L10912d:
	xor r15d, r15d
.L109130:
	mov eax, r15d
	add rsp, 4488
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
.L109148:
	mov dword ptr [rbp - 132], r14d
	xor r14d, r14d
	mov qword ptr [rbp - 168], 0
.L10915d:
	vpxor xmm0, xmm0, xmm0
	vmovdqu ymmword ptr [rbp - 336], ymm0
	vmovdqu ymmword ptr [rbp - 352], ymm0
	vmovdqu ymmword ptr [rbp - 384], ymm0
	mov rdi, qword ptr [rbx]
	mov rsi, qword ptr [rbx + 32]
	cmp edx, 3
	je .L10918d
	test edx, edx
	jne .L10926d
.L10918d:
	mov eax, dword ptr [rbp - 152]
	and eax, 3
	cmp eax, 2
	jne .L10926d
	mov qword ptr [rbp - 384], rdi
	mov rax, qword ptr [rbx + 16]
	mov qword ptr [rbp - 376], rax
	mov al, 1
	mov qword ptr [rbp - 368], rsi
	mov dword ptr [rbp - 148], eax
	jmp .L109277
	mov r12, qword ptr [rbp - 176]
	jmp .L10906e
	mov rax, qword ptr [rbx]
	test rax, rax
	je .L10a787
	mov rdi, qword ptr [rbx + 32]
	lea rsi, [rbp - 384]
	mov edx, 8
	call rax
	cmp rax, 8
	jne .L10912d
	cmp qword ptr [rbp - 384], 80
	jb .L10912d
	mov rcx, qword ptr [rbx]
	test rcx, rcx
	je .L10a787
	mov rdi, qword ptr [rbx + 32]
	add r12, 4
	lea rsi, [rbp - 4512]
	mov edx, 16
	add r12, rax
	call rcx
	add r12, rax
	mov qword ptr [rbp - 48], r12
	cmp rax, 16
	jne .L10912d
	lea rsi, [rip + wav_data_3483020]
	lea rdi, [rbp - 4512]
	mov qword ptr [rbp - 264], r12
	call drwav__guid_equal
	mov r12, qword ptr [rbp - 176]
	mov cl, 1
	test eax, eax
	jne .L108dbf
	jmp .L109130
.L10926d:
	mov dword ptr [rbp - 148], 0
.L109277:
	lea rcx, [rbp - 48]
	lea r8, [rbp - 4512]
	vzeroupper
	call drwav__read_chunk_header
	test eax, eax
	je .L109355
	mov qword ptr [rbp - 256], 0
	mov qword ptr [rbp - 144], 0
	mov dword ptr [rbp - 180], 0
	mov qword ptr [rbp - 80], 0
.L1092ba:
	xor r15d, r15d
	cmp byte ptr [rbp - 144], 0
	je .L10912d
	cmp byte ptr [rbp - 80], 0
	je .L10912d
	mov eax, 4294583295
	add eax, dword ptr [rbp - 220]
	cmp eax, 4294583296
	jb .L10912d
	movzx eax, word ptr [rbp - 222]
	add eax, 4294967039
	cmp ax, 65280
	jb .L10912d
	movzx eax, word ptr [rbp - 210]
	add eax, -65
	cmp ax, -64
	jb .L10912d
	cmp word ptr [rbp - 212], 0
	je .L10912d
	mov rax, qword ptr [rbp - 128]
	movzx ecx, word ptr [rbp - 224]
	mov eax, dword ptr [rax]
	cmp cx, -2
	jne .L10a226
	cmp eax, 4
	je .L109347
	cmp eax, 1
	jne .L10a21f
.L109347:
	movbe cx, word ptr [rbp - 200]
	jmp .L10a226
.L109355:
	test byte ptr [rbp - 152], 1
	vpbroadcastd xmm0, dword ptr [rip + wav_int_aede68]
	mov qword ptr [rbp - 176], r12
	mov qword ptr [rbp - 144], 0
	mov qword ptr [rbp - 80], 0
	mov qword ptr [rbp - 256], 0
	mov dword ptr [rbp - 180], 0
	sete al
	cmp qword ptr [rbp - 240], 0
	vmovdqa xmmword ptr [rbp - 416], xmm0
	setne cl
	and cl, al
	and al, byte ptr [rbp - 148]
	mov byte ptr [rbp - 114], cl
	xor al, 1
	mov byte ptr [rbp - 113], al
	jmp .L109407
.L1093bc:
	test cl, cl
	je .L109130
	xor ecx, ecx
	mov r15d, 0
	cmp al, 67
	je .L108dbf
	jmp .L109130
.L1093d9:
	mov r14, r13
.L1093dc:
	cmp edx, 6
	jne .L10a3e7
.L1093e5:
	mov rdi, qword ptr [rbx]
	mov rsi, qword ptr [rbx + 32]
	mov edx, dword ptr [rbx + 72]
	lea rcx, [rbp - 48]
	lea r8, [rbp - 4512]
	call drwav__read_chunk_header
	test eax, eax
	jne .L1092ba
.L109407:
	cmp byte ptr [rbp - 114], 0
	mov rax, qword ptr [rbp - 4496]
	mov r13, r14
	mov qword ptr [rbp - 56], rax
	je .L1094ca
	mov rsi, qword ptr [rbx]
	mov rdx, qword ptr [rbx + 16]
	mov rcx, qword ptr [rbx + 32]
	mov r9d, dword ptr [rbx + 72]
	mov rdi, qword ptr [rbp - 176]
	lea rax, [rbp - 224]
	lea r8, [rbp - 4512]
	mov qword ptr [rsp], rax
	call qword ptr [rbp - 240]
	test rax, rax
	je .L1094ca
	mov rcx, qword ptr [rbx + 16]
	mov r15, qword ptr [rbx + 32]
	mov r12, qword ptr [rbp - 48]
	xor edx, edx
	mov eax, 2147483648
	cmp r12, rax
	jb .L1094ba
	mov rdi, r15
	mov esi, 2147483647
	xor edx, edx
	mov r14, rcx
	call rcx
	test eax, eax
	je .L10912d
	add r12, -2147483647
.L109488:
	mov eax, 2147483648
	cmp r12, rax
	jb .L1094b2
	mov rdi, r15
	mov esi, 2147483647
	mov edx, 1
	call r14
	add r12, -2147483647
	test eax, eax
	jne .L109488
	jmp .L10912d
.L1094b2:
	mov edx, 1
	mov rcx, r14
.L1094ba:
	mov rdi, r15
	mov esi, r12d
	call rcx
	test eax, eax
	je .L10912d
.L1094ca:
	mov r15, qword ptr [rbp - 128]
	mov eax, dword ptr [r15]
	cmp rax, 4
	ja .L1099c8
	lea rdx, [rip + jpt_1094E9]
	movsxd rcx, dword ptr [rdx + 4*rax]
	add rcx, rdx
	jmp rcx
	vmovq xmm0, qword ptr [rbp - 4512]
	vmovd ecx, xmm0
	cmp ecx, 544501094
	je .L1096f3
	cmp eax, 2
	je .L109640
	vpcmpeqb xmm1, xmm0, xmmword ptr [rip + wav_block_ab6ec0]
	cmp cl, 100
	vpextrb ecx, xmm0, 1
	vpextrb r8d, xmm0, 3
	sete dl
	cmp cl, 97
	sete sil
	cmp r8b, 97
	sete r8b
	and r8b, dl
	vpextrb edi, xmm1, 2
	and r8b, dil
	test r8b, sil
	jne .L109894
	cmp eax, 3
	ja .L1099c8
	cmp eax, 2
	je .L1099c8
	vpcmpeqb xmm1, xmm0, xmmword ptr [rbp - 416]
	vpsrld xmm0, xmm0, 16
	vpcmpeqb xmm0, xmm0, xmmword ptr [rip + wav_block_ab83a0]
	cmp cl, 97
	sete cl
	vmovd edx, xmm1
	vpmovsxbq xmm0, xmm0
	and dl, cl
	vmovmskpd ecx, xmm0
	and dl, cl
	shr cl
	test dl, cl
	je .L1099c8
	cmp eax, 2
	jae .L109bbe
	cmp qword ptr [rbp - 56], 4
	jb .L10912d
	mov rax, qword ptr [rbx]
	test rax, rax
	je .L10a787
	mov rdi, qword ptr [rbx + 32]
	mov edx, 4
	lea rsi, [rbp - 112]
	call rax
	add qword ptr [rbp - 48], rax
	cmp rax, 4
	jne .L10912d
	mov r14, qword ptr [rbp - 56]
	mov eax, dword ptr [r15]
	add r14, -4
	cmp eax, 4
	je .L1095e8
	cmp eax, 1
	jne .L109e2e
.L1095e8:
	movbe r13d, dword ptr [rbp - 112]
	jmp .L10981c
	vmovq xmm0, qword ptr [rbp - 4512]
	vmovd eax, xmm0
	cmp eax, 1296912195
	jne .L109969
	cmp byte ptr [rbp - 244], 0
	mov rax, qword ptr [rbp - 4496]
	je .L109a95
	mov edx, 1
	mov r15d, 18
	cmp rax, 18
	je .L109aaa
	jmp .L10a0e1
	vmovq xmm0, qword ptr [rbp - 4512]
.L109640:
	vmovd xmm1, dword ptr [rbp - 4508]
	vmovq xmm2, qword ptr [rbp - 4504]
	vmovd ecx, xmm0
	cmp cl, 102
	jne .L1097a6
	vmovd xmm3, dword ptr [rbp - 4508]
	vpunpcklbw xmm4, xmm0, xmm2
	vpshufb xmm4, xmm4, xmmword ptr [rip + wav_block_ab91a0]
	vmovq xmm5, qword ptr [rip + wav_long_ab7350]
	vpsllq xmm3, xmm3, 24
	vpblendvb xmm3, xmm3, xmm4, xmm5
	vpsrlq xmm5, xmm2, 8
	vpcmpeqb xmm3, xmm3, xmmword ptr [rip + wav_block_ab7900]
	vpcmpeqb xmm5, xmm5, xmmword ptr [rip + wav_block_ab95c0]
	vpmovzxbw xmm4, xmm3
	vpand xmm3, xmm3, xmm5
	vpshufb xmm3, xmm3, xmmword ptr [rip + wav_block_ab7b40]
	vpunpckhqdq xmm3, xmm3, xmm4
	vpsllw xmm3, xmm3, 15
	vpacksswb xmm3, xmm3, xmm3
	vpmovmskb ecx, xmm3
	cmp cl, -1
	jne .L1097a6
	vpextrb ecx, xmm2, 5
	cmp cl, -114
	jne .L1097a6
	vpextrb ecx, xmm2, 6
	cmp cl, -37
	jne .L1097a6
	vpextrb ecx, xmm2, 7
	cmp cl, -118
	jne .L1097a6
.L1096f3:
	cmp qword ptr [rbp - 4496], 16
	mov edx, 1
	jb .L1093d9
	mov rdi, qword ptr [rbx + 32]
	mov edx, 16
	lea rsi, [rbp - 288]
	call qword ptr [rbx]
	mov cl, 1
	mov r14, r13
	mov qword ptr [rbp - 144], rcx
	cmp rax, 16
	jne .L10a1f5
	mov r12, qword ptr [rbp - 48]
	lea r13, [r12 + 16]
	mov qword ptr [rbp - 48], r13
	mov eax, dword ptr [r15]
	cmp eax, 4
	je .L10974c
	cmp eax, 1
	jne .L109b15
.L10974c:
	movzx eax, word ptr [rbp - 288]
	movzx ecx, word ptr [rbp - 286]
	movbe word ptr [rbp - 224], ax
	mov eax, dword ptr [rbp - 284]
	movbe word ptr [rbp - 222], cx
	movbe dword ptr [rbp - 220], eax
	mov eax, dword ptr [rbp - 280]
	movbe dword ptr [rbp - 216], eax
	movzx eax, word ptr [rbp - 276]
	movbe word ptr [rbp - 212], ax
	movbe ax, word ptr [rbp - 274]
	jmp .L109b44
.L1097a6:
	vpunpckldq xmm0, xmm0, xmm1
	vpunpcklqdq xmm0, xmm0, xmm2
	vpxor xmm0, xmm0, xmmword ptr [rip + wav_block_ab8230]
	vptest xmm0, xmm0
	je .L109894
	lea rdi, [rbp - 4512]
	lea rsi, [rip + wav_data_3483030]
	call drwav__guid_equal
	test eax, eax
	je .L1099c8
.L1097dc:
	cmp qword ptr [rbp - 56], 8
	jb .L10912d
	mov rax, qword ptr [rbx]
	test rax, rax
	je .L10a787
	mov rdi, qword ptr [rbx + 32]
	mov edx, 8
	lea rsi, [rbp - 112]
	call rax
	add qword ptr [rbp - 48], rax
	mov r14, qword ptr [rbp - 56]
	cmp rax, 8
	jne .L10912d
	mov r13, qword ptr [rbp - 112]
	add r14, -8
.L10981c:
	mov r12d, dword ptr [rbp - 4488]
	add r12, r14
	mov r14, r13
	je .L109887
	mov rax, qword ptr [rbx + 16]
	mov r15, qword ptr [rbx + 32]
	mov rcx, r12
	mov r13, r12
	shr rcx, 31
	mov qword ptr [rbp - 56], rax
	je .L10986e
	mov r12, r13
.L109846:
	mov rdi, r15
	mov esi, 2147483647
	mov edx, 1
	call qword ptr [rbp - 56]
	test eax, eax
	je .L1092ba
	add r12, -2147483647
	cmp r12, 2147483647
	ja .L109846
.L10986e:
	mov rdi, r15
	mov esi, r12d
	mov edx, 1
	call qword ptr [rbp - 56]
	mov r12, r13
	test eax, eax
	je .L1092ba
.L109887:
	add r12, qword ptr [rbp - 48]
	mov qword ptr [rbp - 48], r12
	jmp .L1093e5
.L109894:
	mov rdx, qword ptr [rbp - 168]
	mov r12, qword ptr [rbp - 56]
	cmp eax, 3
	mov ecx, 4294967295
	mov rsi, qword ptr [rbp - 48]
	cmovne rdx, r12
	cmp eax, 2
	mov qword ptr [rbx + 144], rsi
	setb al
	cmp rdx, rcx
	mov qword ptr [rbp - 168], rdx
	movzx edx, byte ptr [rbp - 113]
	sete cl
	and cl, al
	mov al, 1
	movzx ecx, cl
	mov qword ptr [rbp - 80], rax
	or dl, cl
	mov dword ptr [rbp - 180], ecx
	jne .L10a217
	mov eax, dword ptr [rbp - 4488]
	add r12, rax
	je .L10995b
	mov rax, qword ptr [rbx + 16]
	mov r15, qword ptr [rbx + 32]
	mov rcx, r12
	mov r14, r12
	mov qword ptr [rbp - 232], rsi
	shr rcx, 31
	mov qword ptr [rbp - 56], rax
	je .L10993b
	mov r12, r14
.L109913:
	mov rdi, r15
	mov esi, 2147483647
	mov edx, 1
	call qword ptr [rbp - 56]
	test eax, eax
	je .L10a217
	add r12, -2147483647
	cmp r12, 2147483647
	ja .L109913
.L10993b:
	mov rdi, r15
	mov esi, r12d
	mov edx, 1
	call qword ptr [rbp - 56]
	mov rsi, qword ptr [rbp - 232]
	mov r12, r14
	test eax, eax
	je .L10a217
.L10995b:
	mov al, 1
	add r12, rsi
	mov qword ptr [rbp - 80], rax
	jmp .L109a89
.L109969:
	cmp eax, 1145983827
	jne .L1099c8
	mov rax, qword ptr [rbx]
	test rax, rax
	je .L10a787
	mov rdi, qword ptr [rbx + 32]
	mov edx, 8
	lea rsi, [rbp - 112]
	call rax
	mov r15, qword ptr [rbp - 48]
	mov edx, 1
	add r15, rax
	mov qword ptr [rbp - 48], r15
	cmp rax, 8
	jne .L109bb6
	mov rax, qword ptr [rbp - 128]
	mov rdx, qword ptr [rbp - 56]
	mov eax, dword ptr [rax]
	cmp eax, 4
	je .L1099bd
	cmp eax, 1
	jne .L109bcd
.L1099bd:
	movbe r12d, dword ptr [rbp - 112]
	jmp .L109bd1
.L1099c8:
	cmp byte ptr [rbp - 148], 0
	je .L109a1a
	cmp dword ptr [rbp - 132], 0
	je .L1099ee
	mov rax, qword ptr [rbp - 4496]
	cmp rax, qword ptr [rbp - 296]
	ja .L10912d
.L1099ee:
	lea rdi, [rbp - 384]
	lea rsi, [rbp - 4512]
	call drwav__metadata_process_chunk
	mov rsi, qword ptr [rbp - 48]
	mov rdi, qword ptr [rbx + 16]
	mov rdx, qword ptr [rbx + 32]
	call drwav__seek_forward
	test eax, eax
	je .L10a217
.L109a1a:
	mov eax, dword ptr [rbp - 4488]
	mov r12, qword ptr [rbp - 56]
	add r12, rax
	je .L109a85
	mov rax, qword ptr [rbx + 16]
	mov r15, qword ptr [rbx + 32]
	mov rcx, r12
	mov r14, r12
	shr rcx, 31
	mov qword ptr [rbp - 56], rax
	je .L109a6c
	mov r12, r14
.L109a44:
	mov rdi, r15
	mov esi, 2147483647
	mov edx, 1
	call qword ptr [rbp - 56]
	test eax, eax
	je .L10a217
	add r12, -2147483647
	cmp r12, 2147483647
	ja .L109a44
.L109a6c:
	mov rdi, r15
	mov esi, r12d
	mov edx, 1
	call qword ptr [rbp - 56]
	mov r12, r14
	test eax, eax
	je .L10a217
.L109a85:
	add r12, qword ptr [rbp - 48]
.L109a89:
	mov qword ptr [rbp - 48], r12
	mov r14, r13
	jmp .L1093e5
.L109a95:
	mov r15d, 24
	mov edx, 1
	cmp rax, 24
	jb .L10a0e1
.L109aaa:
	mov rax, qword ptr [rbx]
	test rax, rax
	je .L10a787
	mov rdi, qword ptr [rbx + 32]
	lea rsi, [rbp - 112]
	mov rdx, r15
	call rax
	mov rcx, qword ptr [rbp - 48]
	mov edx, 1
	add rcx, rax
	mov qword ptr [rbp - 48], rcx
	cmp rax, r15
	jne .L10a0e1
	mov rax, qword ptr [rbp - 128]
	mov qword ptr [rbp - 392], rcx
	mov eax, dword ptr [rax]
	cmp eax, 4
	je .L109af7
	cmp eax, 1
	jne .L109d1e
.L109af7:
	movbe ax, word ptr [rbp - 112]
	movbe r12w, word ptr [rbp - 106]
	mov word ptr [rbp - 144], ax
	movbe eax, dword ptr [rbp - 110]
	jmp .L109d31
.L109b15:
	mov eax, dword ptr [rbp - 288]
	movzx ecx, word ptr [rbp - 276]
	mov dword ptr [rbp - 224], eax
	mov rax, qword ptr [rbp - 284]
	mov qword ptr [rbp - 220], rax
	movzx eax, word ptr [rbp - 274]
	mov word ptr [rbp - 212], cx
.L109b44:
	cmp qword ptr [rbp - 4496], 17
	mov word ptr [rbp - 210], ax
	lea rax, [rbp - 208]
	vpxor xmm0, xmm0, xmm0
	vmovdqu xmmword ptr [rax], xmm0
	mov qword ptr [rax + 16], 0
	jb .L10a17a
	mov rdi, qword ptr [rbx + 32]
	mov edx, 2
	lea rsi, [rbp - 154]
	call qword ptr [rbx]
	cmp rax, 2
	jne .L10a1f5
	mov rax, qword ptr [rbp - 128]
	add r12, 18
	mov qword ptr [rbp - 48], r12
	mov eax, dword ptr [rax]
	cmp eax, 4
	je .L109ba8
	cmp eax, 1
	jne .L109da5
.L109ba8:
	movbe ax, word ptr [rbp - 154]
	jmp .L109dac
.L109bb6:
	mov r14, r13
	jmp .L109e8e
.L109bbe:
	je .L1097dc
	mov r14, qword ptr [rbp - 56]
	jmp .L10981c
.L109bcd:
	mov r12d, dword ptr [rbp - 112]
.L109bd1:
	mov rax, rdx
	mov ecx, 0
	mov esi, dword ptr [rbp - 132]
	lea r14, [r12 + r15]
	mov qword ptr [rbp - 72], r13
	sub rax, r12
	mov qword ptr [rbx + 144], r14
	cmovae rcx, rax
	test byte ptr [rbp - 152], 1
	mov qword ptr [rbp - 168], rcx
	mov dword ptr [rbp - 132], esi
	je .L109c99
	cmp byte ptr [rbp - 144], 0
	je .L109e85
	mov r15d, 5
	test r12, r12
	je .L109e78
	mov rax, qword ptr [rbx + 16]
	mov rcx, qword ptr [rbx + 32]
	mov qword ptr [rbp - 56], rax
	mov qword ptr [rbp - 80], rcx
	test r12d, 2147483648
	je .L109e65
	mov rdi, qword ptr [rbp - 80]
	mov esi, 2147483647
	mov edx, 1
	call qword ptr [rbp - 56]
	test eax, eax
	je .L109e85
	mov eax, 2147483648
	add rax, 2147483646
	cmp r12, rax
	jle .L109e5e
	mov rdi, qword ptr [rbp - 80]
	mov esi, 2147483647
	mov edx, 1
	call qword ptr [rbp - 56]
	mov r12d, 1
	test eax, eax
	jne .L109e65
	jmp .L109e85
.L109c99:
	mov eax, dword ptr [rbp - 4488]
	add rdx, rax
	add rdx, -8
	je .L109d0d
	mov rax, qword ptr [rbx + 16]
	mov rsi, qword ptr [rbx + 32]
	mov rcx, rdx
	mov r14, rdx
	mov r12, rdx
	shr rcx, 31
	mov qword ptr [rbp - 56], rax
	mov qword ptr [rbp - 80], rsi
	je .L109cf3
	mov r12, r14
.L109cca:
	mov rdi, qword ptr [rbp - 80]
	mov esi, 2147483647
	mov edx, 1
	call qword ptr [rbp - 56]
	test eax, eax
	je .L109e37
	add r12, -2147483647
	cmp r12, 2147483647
	ja .L109cca
.L109cf3:
	mov rdi, qword ptr [rbp - 80]
	mov esi, r12d
	mov edx, 1
	call qword ptr [rbp - 56]
	mov rdx, r14
	test eax, eax
	je .L109e37
.L109d0d:
	add rdx, r15
	mov r15d, 6
	mov r14, rdx
	jmp .L109e78
.L109d1e:
	movzx eax, word ptr [rbp - 112]
	movzx r12d, word ptr [rbp - 106]
	mov word ptr [rbp - 144], ax
	mov eax, dword ptr [rbp - 110]
.L109d31:
	mov qword ptr [rbp - 232], rax
	lea rdi, [rbp - 104]
	call drwav__aiff_extended_to_s64
	mov rcx, rax
	shr rcx, 32
	je .L109d54
	mov edx, 1
	jmp .L10a0e1
.L109d54:
	cmp byte ptr [rbp - 244], 0
	mov cx, 1
	jne .L109fe6
	movzx edx, byte ptr [rbp - 94]
	mov r11, r13
	add edx, -65
	cmp edx, 52
	ja .L10a0f2
	lea rsi, [rip + jpt_109D86]
	movsxd rdx, dword ptr [rsi + 4*rdx]
	add rdx, rsi
	jmp rdx
	cmp byte ptr [rbp - 93], 76
	jne .L10a0f2
	cmp byte ptr [rbp - 92], 65
	jne .L10a0f2
	mov cx, 6
	jmp .L109f98
.L109da5:
	movzx eax, word ptr [rbp - 154]
.L109dac:
	mov word ptr [rbp - 208], ax
	test ax, ax
	je .L109e24
	movzx esi, ax
	movzx eax, word ptr [rbp - 224]
	cmp ax, -2
	sete cl
	cmp esi, 22
	setne dl
	test dl, cl
	jne .L10a1f5
	cmp ax, -2
	jne .L109e3e
	mov rdi, qword ptr [rbx + 32]
	mov edx, esi
	lea rsi, [rbp - 112]
	call qword ptr [rbx]
	movzx ecx, word ptr [rbp - 208]
	cmp rax, rcx
	jne .L10a1f5
	mov rax, qword ptr [rbp - 128]
	mov eax, dword ptr [rax]
	cmp eax, 4
	je .L109e0d
	cmp eax, 1
	jne .L10a10e
.L109e0d:
	movzx eax, word ptr [rbp - 112]
	movbe word ptr [rbp - 206], ax
	movbe eax, dword ptr [rbp - 110]
	jmp .L10a11c
.L109e24:
	mov ecx, 18
	jmp .L10a142
.L109e2e:
	mov r13d, dword ptr [rbp - 112]
	jmp .L10981c
.L109e37:
	mov edx, 5
	jmp .L109e7f
.L109e3e:
	mov rdi, qword ptr [rbx + 32]
	mov edx, 1
	call qword ptr [rbx + 16]
	test eax, eax
	je .L10a1f5
	movzx ecx, word ptr [rbp - 208]
	jmp .L10a137
.L109e5e:
	add r12, -2147483647
.L109e65:
	mov rdi, qword ptr [rbp - 80]
	mov esi, r12d
	mov edx, 1
	call qword ptr [rbp - 56]
	test eax, eax
	je .L109e85
.L109e78:
	mov edx, r15d
	mov qword ptr [rbp - 48], r14
.L109e7f:
	mov r14, qword ptr [rbp - 72]
	jmp .L109e8e
.L109e85:
	mov r14, qword ptr [rbp - 72]
	mov edx, 1
.L109e8e:
	mov al, 1
	mov qword ptr [rbp - 80], rax
	jmp .L1093dc
	cmp byte ptr [rbp - 93], 79
	jne .L10a0f2
	cmp byte ptr [rbp - 92], 78
	jne .L10a0f2
	cmp byte ptr [rbp - 91], 69
	jmp .L109fd8
	movzx esi, byte ptr [rbp - 92]
	movzx edx, byte ptr [rbp - 93]
	movzx edi, byte ptr [rbp - 91]
	mov cx, 3
	mov r8d, esi
	mov r9d, edi
	xor dl, 108
	jmp .L109eea
	movzx esi, byte ptr [rbp - 92]
	movzx edx, byte ptr [rbp - 93]
	movzx edi, byte ptr [rbp - 91]
	mov cx, 3
	mov r8d, esi
	mov r9d, edi
	xor dl, 76
.L109eea:
	xor r8b, 51
	xor r9b, 50
	or r8b, dl
	or r9b, r8b
	jne .L109f02
.L109efa:
	mov r13, r11
	jmp .L109fe6
.L109f02:
	xor sil, 54
	xor dil, 52
	or dl, sil
	or dil, dl
	jmp .L109fd8
	cmp byte ptr [rbp - 93], 97
	jne .L10a0f2
	cmp byte ptr [rbp - 92], 119
	jne .L10a0f2
	cmp byte ptr [rbp - 91], 32
	mov r13, r11
	mov edx, 1
	jne .L10a0e1
	cmp r12w, 8
	jne .L109efa
	mov byte ptr [rbx + 405], 1
	mov r13, r11
	jmp .L109fe6
	cmp byte ptr [rbp - 93], 111
	jne .L10a0f2
	cmp byte ptr [rbp - 92], 119
	jne .L10a0f2
	cmp byte ptr [rbp - 91], 116
	mov r13, r11
	mov edx, 1
	jne .L10a0e1
	mov byte ptr [rbx + 404], 1
	jmp .L109fe6
	cmp byte ptr [rbp - 93], 76
	jne .L10a0f2
	cmp byte ptr [rbp - 92], 65
	jne .L10a0f2
	mov cx, 7
.L109f98:
	cmp byte ptr [rbp - 91], 87
	jmp .L109fd8
	cmp byte ptr [rbp - 93], 108
	jne .L10a0f2
	cmp byte ptr [rbp - 92], 97
	jne .L10a0f2
	cmp byte ptr [rbp - 91], 119
	mov cx, 6
	jmp .L109fd8
	cmp byte ptr [rbp - 93], 108
	jne .L10a0f2
	cmp byte ptr [rbp - 92], 97
	jne .L10a0f2
	cmp byte ptr [rbp - 91], 119
	mov cx, 7
.L109fd8:
	mov r13, r11
	mov edx, 1
	jne .L10a0e1
.L109fe6:
	movzx edx, word ptr [rbp - 144]
	add r12d, 7
	mov word ptr [rbp - 224], cx
	movzx ecx, cx
	mov qword ptr [rbp - 72], r13
	and r12d, 65528
	not ecx
	mov word ptr [rbp - 222], dx
	movzx edx, dx
	mov dword ptr [rbp - 220], eax
	mov word ptr [rbp - 210], r12w
	imul edx, r12d
	shr edx, 3
	mov word ptr [rbp - 212], dx
	movzx edx, dx
	imul edx, eax
	mov dword ptr [rbp - 216], edx
	test cl, 6
	jne .L10a05d
	cmp r12w, 9
	jb .L10a05d
	movzx eax, word ptr [rbp - 144]
	mov word ptr [rbp - 210], 8
	mov word ptr [rbp - 212], ax
.L10a05d:
	cmp byte ptr [rbp - 244], 0
	jne .L10a0ca
	sub qword ptr [rbp - 56], r15
	je .L10a0bb
	mov r12, qword ptr [rbp - 56]
	mov r14, qword ptr [rbx + 16]
	mov r15, qword ptr [rbx + 32]
	mov rax, r12
	shr rax, 31
	je .L10a0a9
	mov r12, qword ptr [rbp - 56]
.L10a085:
	mov rdi, r15
	mov esi, 2147483647
	mov edx, 1
	call r14
	test eax, eax
	je .L10a0fc
	add r12, -2147483647
	cmp r12, 2147483647
	ja .L10a085
.L10a0a9:
	mov rdi, r15
	mov esi, r12d
	mov edx, 1
	call r14
	test eax, eax
	je .L10a0fc
.L10a0bb:
	mov rax, qword ptr [rbp - 392]
	add rax, qword ptr [rbp - 56]
	mov qword ptr [rbp - 48], rax
.L10a0ca:
	mov rax, qword ptr [rbp - 232]
	mov r13, qword ptr [rbp - 72]
	mov edx, 6
.L10a0da:
	mov qword ptr [rbp - 256], rax
.L10a0e1:
	mov al, 1
	mov r14, r13
	mov qword ptr [rbp - 144], rax
	jmp .L1093dc
.L10a0f2:
	mov r13, r11
	mov edx, 1
	jmp .L10a0e1
.L10a0fc:
	mov rax, qword ptr [rbp - 232]
	mov r13, qword ptr [rbp - 72]
	mov edx, 1
	jmp .L10a0da
.L10a10e:
	movzx eax, word ptr [rbp - 112]
	mov word ptr [rbp - 206], ax
	mov eax, dword ptr [rbp - 110]
.L10a11c:
	lea rdx, [rbp - 104]
	mov dword ptr [rbp - 204], eax
	lea rax, [rbp - 208]
	vmovdqu xmm0, xmmword ptr [rdx - 2]
	vmovdqu xmmword ptr [rax + 8], xmm0
.L10a137:
	add r12, rcx
	add rcx, 18
	mov qword ptr [rbp - 48], r12
.L10a142:
	mov r15, qword ptr [rbp - 4496]
	sub r15, rcx
	cmp r15, 2147483647
	ja .L10a1f5
	mov rdi, qword ptr [rbx + 32]
	mov esi, r15d
	mov edx, 1
	call qword ptr [rbx + 16]
	test eax, eax
	je .L10a1f5
	add r12, r15
	mov r13, r12
	mov qword ptr [rbp - 48], r12
.L10a17a:
	mov r15d, dword ptr [rbp - 4488]
	mov edx, 6
	test r15, r15
	je .L1093dc
	mov rax, qword ptr [rbx + 16]
	mov r12, qword ptr [rbx + 32]
	test r15d, r15d
	jns .L10a1cd
	mov qword ptr [rbp - 72], r14
.L10a1a0:
	mov rdi, r12
	mov esi, 2147483647
	mov edx, 1
	mov r14, rax
	call rax
	test eax, eax
	je .L10a209
	add r15, -2147483647
	mov rax, r14
	cmp r15, 2147483647
	ja .L10a1a0
	mov r14, qword ptr [rbp - 72]
.L10a1cd:
	mov rdi, r12
	mov esi, r15d
	mov edx, 1
	call rax
	test eax, eax
	je .L10a1ff
	mov eax, dword ptr [rbp - 4488]
	mov edx, 6
	add r13, rax
	mov qword ptr [rbp - 48], r13
	jmp .L1093dc
.L10a1f5:
	mov edx, 1
	jmp .L1093dc
.L10a1ff:
	mov edx, 5
	jmp .L1093dc
.L10a209:
	mov r14, qword ptr [rbp - 72]
	mov edx, 5
	jmp .L1093dc
.L10a217:
	mov r14, r13
	jmp .L1092ba
.L10a21f:
	movzx ecx, word ptr [rbp - 200]
.L10a226:
	cmp eax, 3
	ja .L10a242
	cmp eax, 2
	je .L10a242
	xor eax, eax
	cmp cx, 17
	cmove rax, r14
	cmp cx, 2
	cmovne r14, rax
.L10a242:
	cmp dword ptr [rbp - 132], 0
	je .L10a27d
	mov rax, qword ptr [rbp - 296]
	sub rax, qword ptr [rbx + 144]
	mov r13, qword ptr [rbp - 168]
	jb .L10912d
	cmp r13, rax
	mov dword ptr [rbp - 128], ecx
	cmovae r13, rax
	cmp dword ptr [rbp - 180], 0
	cmovne r13, rax
	jmp .L10a2bc
.L10a27d:
	test byte ptr [rbp - 152], 1
	mov r13, qword ptr [rbp - 168]
	mov dword ptr [rbp - 128], ecx
	jne .L10a2bc
	cmp dword ptr [rbp - 180], 0
	je .L10a2bc
	xor r13d, r13d
	lea r12, [rbp - 4512]
.L10a2a3:
	mov rdi, qword ptr [rbx + 32]
	mov edx, 4096
	mov rsi, r12
	call qword ptr [rbx]
	add r13, rax
	cmp rax, 4095
	ja .L10a2a3
.L10a2bc:
	cmp dword ptr [rbp - 344], 0
	mov ecx, dword ptr [rbp - 148]
	setne al
	and cl, al
	cmp cl, 1
	jne .L10a362
	mov r12, qword ptr [rbp - 264]
	mov rdi, qword ptr [rbx + 16]
	mov rdx, qword ptr [rbx + 32]
	mov rsi, r12
	call drwav__seek_forward
	test eax, eax
	je .L10912d
	mov qword ptr [rbp - 48], r12
	lea r12, [rbx + 40]
	lea rdi, [rbp - 384]
	mov rsi, r12
	call drwav__metadata_alloc
	test eax, eax
	jne .L10912d
	mov dword ptr [rbp - 360], 1
	lea rcx, [rbp - 48]
	lea r8, [rbp - 4512]
	mov qword ptr [rbp - 176], r12
	mov rdi, qword ptr [rbx]
	mov rsi, qword ptr [rbx + 32]
	mov edx, dword ptr [rbx + 72]
	call drwav__read_chunk_header
	test eax, eax
	je .L10a448
.L10a348:
	mov rax, qword ptr [rbp - 352]
	mov qword ptr [rbx + 184], rax
	mov eax, dword ptr [rbp - 320]
	mov dword ptr [rbx + 192], eax
.L10a362:
	test byte ptr [rbp - 152], 1
	jne .L10a387
	mov rsi, qword ptr [rbx + 144]
	mov rdi, qword ptr [rbx + 16]
	mov rdx, qword ptr [rbx + 32]
	call drwav__seek_forward
	test eax, eax
	je .L10a5c4
.L10a387:
	mov rax, qword ptr [rbp - 192]
	mov edx, dword ptr [rbp - 128]
	mov qword ptr [rbx + 108], rax
	movzx ecx, dx
	vmovdqu ymm0, ymmword ptr [rbp - 224]
	vmovdqu ymmword ptr [rbx + 76], ymm0
	mov eax, dword ptr [rbp - 220]
	mov dword ptr [rbx + 116], eax
	movzx edi, word ptr [rbp - 222]
	mov word ptr [rbx + 120], di
	movzx esi, word ptr [rbp - 210]
	mov word ptr [rbx + 122], si
	mov word ptr [rbx + 124], dx
	cmp dx, 2
	je .L10a53e
	cmp ecx, 17
	je .L10a53e
	test sil, 7
	je .L10a3f5
	movzx eax, word ptr [rbx + 88]
	jmp .L10a3ff
.L10a3e7:
	cmp edx, 5
	jne .L10912d
	jmp .L1092ba
.L10a3f5:
	movzx eax, word ptr [rbx + 78]
	imul eax, esi
	shr eax, 3
.L10a3ff:
	mov r9d, edx
	and edx, 65534
	cmp dx, 6
	jne .L10a423
	test eax, eax
	je .L10a53b
	movzx edx, word ptr [rbx + 78]
	cmp eax, edx
	je .L10a42b
	jmp .L10a53b
.L10a423:
	test eax, eax
	je .L10a53b
.L10a42b:
	mov rdx, r13
	mov r8d, eax
	shr rdx, 32
	je .L10a530
	mov rax, r13
	xor edx, edx
	div r8
	jmp .L10a538
.L10a448:
	lea r12, [rbp - 4512]
	mov qword ptr [rbp - 168], r13
	jmp .L10a4ac
.L10a458:
	mov rdi, qword ptr [rbp - 240]
	mov esi, r12d
	mov edx, 1
	call r13
	test eax, eax
	je .L10a5fe
	mov rax, qword ptr [rbx + 32]
	mov qword ptr [rbp - 240], rax
.L10a47d:
	mov rdi, qword ptr [rbx]
	mov edx, dword ptr [rbx + 72]
	mov rsi, qword ptr [rbp - 240]
	mov r13, qword ptr [rbp - 168]
	lea r12, [rbp - 4512]
	lea rcx, [rbp - 48]
	mov r8, r12
	call drwav__read_chunk_header
	test eax, eax
	jne .L10a348
.L10a4ac:
	lea rdi, [rbp - 384]
	mov rsi, r12
	call drwav__metadata_process_chunk
	mov ecx, dword ptr [rbp - 344]
	cmp qword ptr [rbp - 320], rcx
	je .L10a348
	mov rcx, qword ptr [rbx + 32]
	mov r12, qword ptr [rbp - 4496]
	mov qword ptr [rbp - 240], rcx
	mov ecx, dword ptr [rbp - 4488]
	sub r12, rax
	add r12, rcx
	je .L10a47d
	mov r13, qword ptr [rbx + 16]
	mov rax, r12
	shr rax, 31
	je .L10a458
.L10a4ff:
	mov rdi, qword ptr [rbp - 240]
	mov esi, 2147483647
	mov edx, 1
	call r13
	test eax, eax
	je .L10a5fe
	add r12, -2147483647
	cmp r12, 2147483647
	ja .L10a4ff
	jmp .L10a458
.L10a530:
	mov eax, r13d
	xor edx, edx
	div r8d
.L10a538:
	sub r13, rdx
.L10a53b:
	mov edx, r9d
.L10a53e:
	mov qword ptr [rbx + 152], r13
	mov qword ptr [rbx + 136], r13
	test r14, r14
	jne .L10a564
	mov rax, qword ptr [rbp - 256]
	mov r14, rax
	test rax, rax
	je .L10a5ef
.L10a564:
	mov qword ptr [rbx + 128], r14
	cmp dx, 2
	je .L10a576
	cmp ecx, 17
	jne .L10a57c
.L10a576:
	cmp di, 3
	jae .L10a5c4
.L10a57c:
	test sil, 7
	je .L10a588
	movzx eax, word ptr [rbx + 88]
	jmp .L10a592
.L10a588:
	movzx eax, word ptr [rbx + 78]
	imul eax, esi
	shr eax, 3
.L10a592:
	and edx, 65534
	cmp dx, 6
	jne .L10a5b6
	test eax, eax
	je .L10a5c4
	movzx ecx, word ptr [rbx + 78]
	mov r15d, 1
	cmp eax, ecx
	je .L109130
	jmp .L10a5c4
.L10a5b6:
	mov r15d, 1
	test eax, eax
	jne .L109130
.L10a5c4:
	mov rdi, qword ptr [rbx + 184]
	test rdi, rdi
	je .L10912d
	mov rax, qword ptr [rbx + 64]
	test rax, rax
	je .L10912d
.L10a5e1:
	mov rsi, qword ptr [rbx + 40]
	vzeroupper
	call rax
	jmp .L10912d
.L10a5ef:
	mov r10d, edx
	test sil, 7
	je .L10a62c
	movzx eax, word ptr [rbx + 88]
	jmp .L10a636
.L10a5fe:
	mov rdi, qword ptr [rbp - 352]
	test rdi, rdi
	je .L10912d
	mov rax, qword ptr [rbx + 64]
	test rax, rax
	je .L10912d
	mov rcx, qword ptr [rbp - 176]
	mov rsi, qword ptr [rcx]
	call rax
	jmp .L10912d
.L10a62c:
	movzx eax, word ptr [rbx + 78]
	imul eax, esi
	shr eax, 3
.L10a636:
	mov edx, r10d
	and edx, 65534
	cmp dx, 6
	jne .L10a671
	test eax, eax
	je .L10a68b
	movzx edx, word ptr [rbx + 78]
	cmp eax, edx
	jne .L10a68b
	mov rdx, r13
	mov r8d, eax
	shr rdx, 32
	je .L10a6ff
	mov rax, r13
	xor edx, edx
	div r8
	mov r14, rax
	jmp .L10a70a
.L10a671:
	test eax, eax
	je .L10a68b
	mov r8, r13
	mov r9d, eax
	shr r8, 32
	je .L10a6ad
	mov rax, r13
	xor edx, edx
	div r9
	jmp .L10a6b5
.L10a68b:
	mov rdi, qword ptr [rbx + 184]
	test rdi, rdi
	je .L109130
	mov rax, qword ptr [rbx + 64]
	test rax, rax
	jne .L10a5e1
	jmp .L109130
.L10a6ad:
	mov eax, r13d
	xor edx, edx
	div r9d
.L10a6b5:
	mov qword ptr [rbx + 128], rax
	cmp r10w, 17
	je .L10a6e5
	mov edx, r10d
	cmp ecx, 2
	jne .L10a57c
	movzx ecx, word ptr [rbp - 212]
	test r8, r8
	je .L10a712
	mov rax, r13
	xor edx, edx
	div rcx
	jmp .L10a719
.L10a6e5:
	movzx r9d, word ptr [rbp - 212]
	test r8, r8
	je .L10a74b
	mov rax, r13
	xor edx, edx
	div r9
	mov rcx, rax
	jmp .L10a755
.L10a6ff:
	mov eax, r13d
	xor edx, edx
	div r8d
	mov r14d, eax
.L10a70a:
	mov edx, r10d
	jmp .L10a564
.L10a712:
	mov eax, r13d
	xor edx, edx
	div ecx
.L10a719:
	imul rcx, rax
	cmp rcx, r13
	adc rax, 0
	imul rax, rdi
	add rax, rax
	lea rax, [rax + 2*rax]
	sub r13, rax
	jbe .L10a5c4
	add r13, r13
	mov rax, r13
	shr r13, 32
	je .L10a7ac
	xor edx, edx
	div rdi
	jmp .L10a7b9
.L10a74b:
	mov eax, r13d
	xor edx, edx
	div r9d
	mov ecx, eax
.L10a755:
	imul r9, rcx
	mov rax, rdi
	cmp r9, r13
	adc rcx, 0
	imul rax, rcx
	shl rax, 2
	sub r13, rax
	jbe .L10a5c4
	add r13, r13
	mov rax, r13
	shr r13, 32
	je .L10a7b2
	xor edx, edx
	div rdi
	jmp .L10a7b6
.L10a787:
	lea rdi, [rip + aDrwavOnRead]
	lea rsi, [rip + aToolsAirplayRx_0]
	lea rcx, [rip + aOnreadVoid0]
	mov edx, 2065
	vzeroupper
	.byte 0x67,0xe8,0x46,0x8d,0xf6,0xff
	ud2
.L10a7ac:
	xor edx, edx
	div edi
	jmp .L10a7b9
.L10a7b2:
	xor edx, edx
	div edi
.L10a7b6:
	add rax, rcx
.L10a7b9:
	mov edx, r10d
	mov qword ptr [rbx + 128], rax
	cmp di, 3
	jae .L10a5c4
	jmp .L10a57c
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
	.size drwav_init__internal, . - drwav_init__internal
.endif

// Opens a file and maps errno to a result code.
.ifndef FROM_C_drwav_fopen
	.section .text.drwav_fopen,"ax",@progbits
	.globl drwav_fopen
	.type drwav_fopen,@function
drwav_fopen:
	mov eax, 4294967294
	mov qword ptr [rdi], 0
	test rsi, rsi
	je .L10a83e
	test rdx, rdx
	je .L10a83e
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	mov rdi, rsi
	mov rsi, rdx
	call qword ptr [rip + fopen_ptr]
	mov rcx, rax
	mov qword ptr [rbx], rax
	xor eax, eax
	test rcx, rcx
	jne .L10a838
	call qword ptr [rip + __error_ptr]
	mov ecx, dword ptr [rax]
	mov eax, 4294967295
	dec ecx
	cmp ecx, 88
	ja .L10a838
	mov eax, ecx
	lea rdx, [rip + wav_data_3483e20]
	mov eax, dword ptr [rdx + 4*rax]
.L10a838:
	add rsp, 8
	pop rbx
	pop rbp
.L10a83e:
	ret
	int3
	.size drwav_fopen, . - drwav_fopen
.endif

// File read callback.
.ifndef FROM_C_drwav__on_read_stdio
	.section .text.drwav__on_read_stdio,"ax",@progbits
	.globl drwav__on_read_stdio
	.type drwav__on_read_stdio,@function
drwav__on_read_stdio:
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
	.size drwav__on_read_stdio, . - drwav__on_read_stdio
.endif

// File write callback.
.ifndef FROM_C_drwav__on_write_stdio
	.section .text.drwav__on_write_stdio,"ax",@progbits
	.globl drwav__on_write_stdio
	.type drwav__on_write_stdio,@function
drwav__on_write_stdio:
	mov rax, rsi
	mov rcx, rdi
	mov esi, 1
	mov rdi, rax
	jmp qword ptr [rip + fwrite_ptr]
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
	.size drwav__on_write_stdio, . - drwav__on_write_stdio
.endif

// Reads raw little endian sample frames.
.ifndef FROM_C_drwav_read_pcm_frames_le
	.section .text.drwav_read_pcm_frames_le,"ax",@progbits
	.globl drwav_read_pcm_frames_le
	.type drwav_read_pcm_frames_le,@function
drwav_read_pcm_frames_le:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 4104
	xor r14d, r14d
	test rdi, rdi
	je .L10a9d5
	mov r15, rsi
	test rsi, rsi
	je .L10a9d5
	mov rax, qword ptr [rdi + 152]
	mov rbx, rdi
	cmp r15, rax
	cmovae r15, rax
	test rax, rax
	je .L10a91f
	movzx eax, word ptr [rbx + 122]
	test al, 7
	je .L10a8d0
	movzx ecx, word ptr [rbx + 88]
	jmp .L10a8da
.L10a8d0:
	movzx ecx, word ptr [rbx + 78]
	imul ecx, eax
	shr ecx, 3
.L10a8da:
	movzx eax, word ptr [rbx + 124]
	and eax, -2
	cmp ax, 6
	jne .L10a8ff
	xor r14d, r14d
	test ecx, ecx
	je .L10a9d5
	movzx eax, word ptr [rbx + 78]
	cmp ecx, eax
	je .L10a903
	jmp .L10a9d5
.L10a8ff:
	test ecx, ecx
	je .L10a91f
.L10a903:
	mov dword ptr [rbp - 44], ecx
	test rdx, rdx
	je .L10a927
	mov rdi, qword ptr [rbx + 32]
	mov rsi, rdx
	mov rdx, r15
	call qword ptr [rbx]
	mov r14, rax
	.byte 0xe9,0x7d,0x00,0x00,0x00
.L10a91f:
	xor r14d, r14d
	jmp .L10a9d5
.L10a927:
	xor r12d, r12d
	mov r13d, 2147483647
.L10a930:
	mov r14, r12
	mov r12, r15
	sub r12, r14
	jbe .L10a95c
	mov rdi, qword ptr [rbx + 32]
	cmp r12, 2147483647
	mov edx, 1
	cmovae r12, r13
	mov esi, r12d
	call qword ptr [rbx + 16]
	add r12, r14
	test eax, eax
	jne .L10a930
.L10a95c:
	lea r12, [rbp - 4144]
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L10a970:
	mov r13, r15
	sub r13, r14
	jbe .L10a99c
	mov rdi, qword ptr [rbx + 32]
	cmp r13, 4096
	mov eax, 4096
	mov rsi, r12
	cmovae r13, rax
	mov rdx, r13
	call qword ptr [rbx]
	add r14, rax
	cmp rax, r13
	jae .L10a970
.L10a99c:
	mov rcx, qword ptr [rbx + 152]
	mov rax, qword ptr [rbx + 136]
	sub rcx, r14
	sub rax, rcx
	mov qword ptr [rbx + 152], rcx
	mov ecx, dword ptr [rbp - 44]
	mov rdx, rax
	shr rdx, 32
	je .L10a9ca
	xor edx, edx
	div rcx
	jmp .L10a9ce
.L10a9ca:
	xor edx, edx
	div ecx
.L10a9ce:
	mov qword ptr [rbx + 160], rax
.L10a9d5:
	mov rax, r14
	add rsp, 4104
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
	.size drwav_read_pcm_frames_le, . - drwav_read_pcm_frames_le
.endif

// Reads sample frames and swaps their byte order.
.ifndef FROM_C_drwav_read_pcm_frames_be
	.section .text.drwav_read_pcm_frames_be,"ax",@progbits
	.globl drwav_read_pcm_frames_be
	.type drwav_read_pcm_frames_be,@function
drwav_read_pcm_frames_be:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	xor ecx, ecx
	test rdi, rdi
	je .L10aab0
	test rsi, rsi
	je .L10aab0
	movzx eax, word ptr [rdi + 124]
	xor ecx, ecx
	cmp eax, 2
	je .L10aab0
	cmp eax, 17
	je .L10aab0
	mov rcx, rsi
	mov rsi, qword ptr [rdi + 128]
	sub rsi, qword ptr [rdi + 160]
	cmp rcx, rsi
	cmovb rsi, rcx
	movzx ecx, word ptr [rdi + 122]
	test cl, 7
	je .L10aa4e
	movzx r8d, word ptr [rdi + 88]
	jmp .L10aa5b
.L10aa4e:
	movzx r8d, word ptr [rdi + 78]
	imul r8d, ecx
	shr r8d, 3
.L10aa5b:
	and eax, 65534
	cmp ax, 6
	jne .L10aa78
	xor ecx, ecx
	test r8d, r8d
	je .L10aab0
	movzx eax, word ptr [rdi + 78]
	cmp r8d, eax
	je .L10aa7d
	jmp .L10aab0
.L10aa78:
	test r8d, r8d
	je .L10aaae
.L10aa7d:
	mov r14d, r8d
	imul rsi, r14
	test rsi, rsi
	je .L10aaae
	mov rbx, rdi
	mov r15, rdx
	call drwav_read_pcm_frames_le
	mov rcx, rax
	shr rcx, 32
	je .L10ac20
	xor edx, edx
	div r14
	mov rcx, rax
	jmp .L10ac27
.L10aaae:
	xor ecx, ecx
.L10aab0:
	test rdx, rdx
	je .L10ae68
.L10aab9:
	movzx eax, word ptr [rdi + 122]
	test al, 7
	je .L10aac7
	movzx esi, word ptr [rdi + 88]
	jmp .L10aad1
.L10aac7:
	movzx esi, word ptr [rdi + 78]
	imul esi, eax
	shr esi, 3
.L10aad1:
	movzx eax, word ptr [rdi + 124]
	and eax, -2
	cmp ax, 6
	jne .L10aaf7
	xor eax, eax
	test esi, esi
	je .L10ae5a
	movzx r8d, word ptr [rdi + 78]
	cmp esi, r8d
	je .L10aafb
	jmp .L10ae5a
.L10aaf7:
	test esi, esi
	je .L10ab46
.L10aafb:
	movzx r9d, word ptr [rdi + 120]
	mov rdi, rcx
	mov r8, rdx
	mov eax, esi
	xor edx, edx
	imul rdi, r9
	div r9d
	lea edx, [rax - 1]
	cmp edx, 7
	ja .L10ab4d
	lea rsi, [rip + jpt_10AB27]
	movsxd rdx, dword ptr [rsi + 4*rdx]
	add rdx, rsi
	jmp rdx
	test rdi, rdi
	je .L10ae68
	cmp rdi, 8
	jae .L10ac3b
	xor edx, edx
	mov rax, r8
	jmp .L10ae72
.L10ab46:
	xor eax, eax
	jmp .L10ae5a
.L10ab4d:
	test rdi, rdi
	je .L10ae68
	mov esi, eax
	mov edx, eax
	xor r9d, r9d
	shr esi
	jmp .L10ab7c
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L10ab70:
	inc r9
	cmp r9, rdi
	je .L10ae68
.L10ab7c:
	test rsi, rsi
	je .L10ab70
	mov r10, r9
	xor r11d, r11d
	imul r10, rdx
	add r10, r8
	.byte 0x66,0x90
.L10ab90:
	mov r14d, r11d
	movzx ebx, byte ptr [r10 + r11]
	not r14d
	add r14d, eax
	movzx r15d, byte ptr [r10 + r14]
	mov byte ptr [r10 + r11], r15b
	inc r11
	mov byte ptr [r10 + r14], bl
	cmp r11, rsi
	jb .L10ab90
	jmp .L10ab70
	test rdi, rdi
	je .L10ae68
	add r8, 2
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L10abd0:
	movzx eax, byte ptr [r8 - 2]
	movzx edx, byte ptr [r8]
	mov byte ptr [r8 - 2], dl
	mov byte ptr [r8], al
	add r8, 3
	dec rdi
	jne .L10abd0
	jmp .L10ae68
	test rdi, rdi
	je .L10ae68
	cmp rdi, 8
	jae .L10ac4b
	xor edx, edx
	mov rax, r8
	jmp .L10ae86
	test rdi, rdi
	je .L10ae68
	cmp rdi, 4
	jae .L10ac5f
	xor edx, edx
	mov rax, r8
	jmp .L10ae98
.L10ac20:
	xor edx, edx
	div r14d
	mov ecx, eax
.L10ac27:
	mov rdx, r15
	mov rdi, rbx
	test rdx, rdx
	jne .L10aab9
	jmp .L10ae68
.L10ac3b:
	mov rax, r8
	cmp rdi, 64
	jae .L10ac73
	xor edx, edx
	jmp .L10acee
.L10ac4b:
	mov rax, r8
	cmp rdi, 32
	jae .L10ad1d
	xor edx, edx
	jmp .L10ad8e
.L10ac5f:
	mov rax, r8
	cmp rdi, 16
	jae .L10adbd
	xor edx, edx
	jmp .L10ae26
.L10ac73:
	vmovdqa ymm0, ymmword ptr [rip + wav_block_aea5c0]
	mov rdx, rdi
	xor esi, esi
	and rdx, -64
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L10ac90:
	vmovdqu ymm1, ymmword ptr [rax + 2*rsi]
	vmovdqu ymm2, ymmword ptr [rax + 2*rsi + 32]
	vmovdqu ymm3, ymmword ptr [rax + 2*rsi + 64]
	vmovdqu ymm4, ymmword ptr [rax + 2*rsi + 96]
	vpshufb ymm1, ymm1, ymm0
	vpshufb ymm2, ymm2, ymm0
	vpshufb ymm3, ymm3, ymm0
	vpshufb ymm4, ymm4, ymm0
	vmovdqu ymmword ptr [rax + 2*rsi], ymm1
	vmovdqu ymmword ptr [rax + 2*rsi + 32], ymm2
	vmovdqu ymmword ptr [rax + 2*rsi + 64], ymm3
	vmovdqu ymmword ptr [rax + 2*rsi + 96], ymm4
	add rsi, 64
	cmp rdx, rsi
	jne .L10ac90
	cmp rdi, rdx
	je .L10ae68
	test dil, 56
	je .L10ae72
.L10acee:
	vmovdqa xmm0, xmmword ptr [rip + block_ab6960]
	mov rsi, rdx
	mov rdx, rdi
	and rdx, -8
.L10ad00:
	vmovdqu xmm1, xmmword ptr [rax + 2*rsi]
	vpshufb xmm1, xmm1, xmm0
	vmovdqu xmmword ptr [rax + 2*rsi], xmm1
	add rsi, 8
	cmp rdx, rsi
	jne .L10ad00
	jmp .L10ae6d
.L10ad1d:
	vmovdqa ymm0, ymmword ptr [rip + block_aec8a0]
	mov rdx, rdi
	xor esi, esi
	and rdx, -32
	.byte 0x66,0x90
.L10ad30:
	vmovdqu ymm1, ymmword ptr [rax + 4*rsi]
	vmovdqu ymm2, ymmword ptr [rax + 4*rsi + 32]
	vmovdqu ymm3, ymmword ptr [rax + 4*rsi + 64]
	vmovdqu ymm4, ymmword ptr [rax + 4*rsi + 96]
	vpshufb ymm1, ymm1, ymm0
	vpshufb ymm2, ymm2, ymm0
	vpshufb ymm3, ymm3, ymm0
	vpshufb ymm4, ymm4, ymm0
	vmovdqu ymmword ptr [rax + 4*rsi], ymm1
	vmovdqu ymmword ptr [rax + 4*rsi + 32], ymm2
	vmovdqu ymmword ptr [rax + 4*rsi + 64], ymm3
	vmovdqu ymmword ptr [rax + 4*rsi + 96], ymm4
	add rsi, 32
	cmp rdx, rsi
	jne .L10ad30
	cmp rdi, rdx
	je .L10ae68
	test dil, 24
	je .L10ae86
.L10ad8e:
	vmovdqa ymm0, ymmword ptr [rip + block_aec8a0]
	mov rsi, rdx
	mov rdx, rdi
	and rdx, -8
.L10ada0:
	vmovdqu ymm1, ymmword ptr [rax + 4*rsi]
	vpshufb ymm1, ymm1, ymm0
	vmovdqu ymmword ptr [rax + 4*rsi], ymm1
	add rsi, 8
	cmp rdx, rsi
	jne .L10ada0
	jmp .L10ae81
.L10adbd:
	vmovdqa ymm0, ymmword ptr [rip + wav_block_aed1a0]
	mov rdx, rdi
	xor esi, esi
	and rdx, -16
	.byte 0x66,0x90
.L10add0:
	vmovdqu ymm1, ymmword ptr [rax + 8*rsi]
	vmovdqu ymm2, ymmword ptr [rax + 8*rsi + 32]
	vmovdqu ymm3, ymmword ptr [rax + 8*rsi + 64]
	vmovdqu ymm4, ymmword ptr [rax + 8*rsi + 96]
	vpshufb ymm1, ymm1, ymm0
	vpshufb ymm2, ymm2, ymm0
	vpshufb ymm3, ymm3, ymm0
	vpshufb ymm4, ymm4, ymm0
	vmovdqu ymmword ptr [rax + 8*rsi], ymm1
	vmovdqu ymmword ptr [rax + 8*rsi + 32], ymm2
	vmovdqu ymmword ptr [rax + 8*rsi + 64], ymm3
	vmovdqu ymmword ptr [rax + 8*rsi + 96], ymm4
	add rsi, 16
	cmp rdx, rsi
	jne .L10add0
	cmp rdi, rdx
	je .L10ae68
	test dil, 12
	je .L10ae98
.L10ae26:
	vmovdqa ymm0, ymmword ptr [rip + wav_block_aed1a0]
	mov rsi, rdx
	mov rdx, rdi
	and rdx, -4
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L10ae40:
	vmovdqu ymm1, ymmword ptr [rax + 8*rsi]
	vpshufb ymm1, ymm1, ymm0
	vmovdqu ymmword ptr [rax + 8*rsi], ymm1
	add rsi, 4
	cmp rdx, rsi
	jne .L10ae40
	jmp .L10ae93
.L10ae5a:
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
.L10ae68:
	mov rax, rcx
	jmp .L10ae5a
.L10ae6d:
	cmp rdi, rdx
	je .L10ae68
.L10ae72:
	movzx esi, word ptr [rax + 2*rdx]
	movbe word ptr [rax + 2*rdx], si
	inc rdx
	jmp .L10ae6d
.L10ae81:
	cmp rdi, rdx
	je .L10ae68
.L10ae86:
	mov esi, dword ptr [rax + 4*rdx]
	movbe dword ptr [rax + 4*rdx], esi
	inc rdx
	jmp .L10ae81
.L10ae93:
	cmp rdi, rdx
	je .L10ae68
.L10ae98:
	mov rsi, qword ptr [rax + 8*rdx]
	movbe qword ptr [rax + 8*rdx], rsi
	inc rdx
	jmp .L10ae93
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size drwav_read_pcm_frames_be, . - drwav_read_pcm_frames_be
.endif

// Reads frames according to the container's byte order.
.ifndef FROM_C_drwav_read_pcm_frames
	.section .text.drwav_read_pcm_frames,"ax",@progbits
	.globl drwav_read_pcm_frames
	.type drwav_read_pcm_frames,@function
drwav_read_pcm_frames:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov eax, dword ptr [rdi + 72]
	mov rbx, rdx
	mov r14, rdi
	cmp eax, 1
	je .L10af21
	cmp eax, 4
	jne .L10aed7
	cmp byte ptr [r14 + 404], 0
	je .L10af21
.L10aed7:
	test rsi, rsi
	je .L10af93
	movzx ecx, word ptr [r14 + 124]
	xor eax, eax
	cmp ecx, 2
	je .L10af95
	cmp ecx, 17
	je .L10af95
	mov rax, rsi
	mov rsi, qword ptr [r14 + 128]
	sub rsi, qword ptr [r14 + 160]
	cmp rax, rsi
	cmovb rsi, rax
	movzx eax, word ptr [r14 + 122]
	test al, 7
	je .L10af39
	movzx edx, word ptr [r14 + 88]
	jmp .L10af44
.L10af21:
	mov rdi, r14
	mov rdx, rbx
	call drwav_read_pcm_frames_be
	cmp dword ptr [r14 + 72], 4
	jne .L10afe5
	jmp .L10af9c
.L10af39:
	movzx edx, word ptr [r14 + 78]
	imul edx, eax
	shr edx, 3
.L10af44:
	and ecx, 65534
	cmp cx, 6
	jne .L10af61
	xor eax, eax
	test edx, edx
	je .L10af95
	movzx ecx, word ptr [r14 + 78]
	cmp edx, ecx
	je .L10af65
	jmp .L10af95
.L10af61:
	test edx, edx
	je .L10af93
.L10af65:
	mov r15d, edx
	imul rsi, r15
	test rsi, rsi
	je .L10af93
	mov rdi, r14
	mov rdx, rbx
	call drwav_read_pcm_frames_le
	mov rcx, rax
	shr rcx, 32
	je .L10aff0
	xor edx, edx
	div r15
	cmp dword ptr [r14 + 72], 4
	jne .L10afe5
	jmp .L10af9c
.L10af93:
	xor eax, eax
.L10af95:
	cmp dword ptr [r14 + 72], 4
	jne .L10afe5
.L10af9c:
	cmp word ptr [r14 + 124], 1
	jne .L10afe5
	cmp word ptr [r14 + 122], 8
	jne .L10afe5
	test rbx, rbx
	je .L10afe5
	cmp byte ptr [r14 + 405], 0
	jne .L10afe5
	movzx ecx, word ptr [r14 + 120]
	imul rcx, rax
	test rcx, rcx
	je .L10afe5
	xor ecx, ecx
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L10afd0:
	xor byte ptr [rbx + rcx], -128
	inc rcx
	movzx edx, word ptr [r14 + 120]
	imul rdx, rax
	cmp rcx, rdx
	jb .L10afd0
.L10afe5:
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
.L10aff0:
	xor edx, edx
	div r15d
	cmp dword ptr [r14 + 72], 4
	jne .L10afe5
	jmp .L10af9c
	int3
	int3
	.size drwav_read_pcm_frames, . - drwav_read_pcm_frames
.endif

// Seeks a WAV to a frame.
.ifndef FROM_C_drwav_seek_to_pcm_frame
	.section .text.drwav_seek_to_pcm_frame,"ax",@progbits
	.globl drwav_seek_to_pcm_frame
	.type drwav_seek_to_pcm_frame,@function
drwav_seek_to_pcm_frame:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 4096
	xor eax, eax
	test rdi, rdi
	je .L10b26f
	mov rcx, qword ptr [rdi + 16]
	mov rbx, rdi
	test rcx, rcx
	je .L10b26f
	cmp qword ptr [rbx + 8], 0
	jne .L10b26f
	mov r12, qword ptr [rbx + 128]
	test r12, r12
	je .L10b26a
	cmp rsi, r12
	cmovb r12, rsi
	movzx esi, word ptr [rbx + 124]
	cmp esi, 17
	je .L10b05d
	cmp esi, 2
	jne .L10b0b6
.L10b05d:
	mov rax, qword ptr [rbx + 160]
	cmp r12, rax
	jae .L10b203
	mov rdi, qword ptr [rbx + 32]
	mov esi, dword ptr [rbx + 144]
	xor edx, edx
	call rcx
	mov ecx, eax
	xor eax, eax
	test ecx, ecx
	je .L10b26f
	movzx eax, word ptr [rbx + 124]
	cmp eax, 17
	je .L10b1cc
	cmp eax, 2
	jne .L10b1e8
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [rbx + 284], ymm0
	vmovups ymmword ptr [rbx + 264], ymm0
	jmp .L10b1e8
.L10b0b6:
	movzx ecx, word ptr [rbx + 122]
	test cl, 7
	je .L10b0c5
	movzx edx, word ptr [rbx + 88]
	jmp .L10b0cf
.L10b0c5:
	movzx edx, word ptr [rbx + 78]
	imul edx, ecx
	shr edx, 3
.L10b0cf:
	and esi, 65534
	cmp si, 6
	jne .L10b0f0
	test edx, edx
	je .L10b26f
	movzx ecx, word ptr [rbx + 78]
	cmp edx, ecx
	je .L10b0f8
	jmp .L10b26f
.L10b0f0:
	test edx, edx
	je .L10b26f
.L10b0f8:
	mov rcx, qword ptr [rbx + 136]
	sub rcx, qword ptr [rbx + 152]
	mov r15d, edx
	imul r12, r15
	mov rax, rcx
	shr rax, 32
	je .L10b120
	mov rax, rcx
	xor edx, edx
	div r15
	jmp .L10b127
.L10b120:
	mov eax, ecx
	xor edx, edx
	div r15d
.L10b127:
	mov qword ptr [rbx + 160], rax
	mov rax, r12
	sub rax, rcx
	jbe .L10b13b
	mov r12, rax
	jmp .L10b150
.L10b13b:
	mov rdi, rbx
	call drwav_seek_to_first_pcm_frame
	test eax, eax
	mov eax, 0
	je .L10b26f
.L10b150:
	mov eax, 1
	test r12, r12
	jne .L10b179
	jmp .L10b26f
.L10b15f:
	xor edx, edx
	div r15
.L10b164:
	mov qword ptr [rbx + 160], rax
	sub r12, r14
	mov eax, 1
	je .L10b26f
.L10b179:
	mov rdi, qword ptr [rbx + 32]
	cmp r12, 2147483647
	mov r14d, 2147483647
	mov edx, 1
	cmovb r14, r12
	mov esi, r14d
	call qword ptr [rbx + 16]
	test eax, eax
	je .L10b282
	mov rcx, qword ptr [rbx + 152]
	mov rax, qword ptr [rbx + 136]
	sub rcx, r14
	sub rax, rcx
	mov qword ptr [rbx + 152], rcx
	mov rcx, rax
	shr rcx, 32
	jne .L10b15f
	xor edx, edx
	div r15d
	jmp .L10b164
.L10b1cc:
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [rbx + 372], ymm0
	vmovups ymmword ptr [rbx + 348], ymm0
	vmovups ymmword ptr [rbx + 316], ymm0
.L10b1e8:
	mov qword ptr [rbx + 160], 0
	mov rax, qword ptr [rbx + 136]
	mov qword ptr [rbx + 152], rax
	xor eax, eax
.L10b203:
	sub r12, rax
	mov eax, 1
	jbe .L10b26f
	lea r14, [rbp - 4128]
	jmp .L10b22f
.L10b216:
	mov rdi, rbx
	mov rsi, r15
	mov rdx, r14
	vzeroupper
	call drwav_read_pcm_frames_s16__ima
.L10b227:
	sub r12, rax
	cmp rax, r15
	jne .L10b282
.L10b22f:
	test r12, r12
	je .L10b26a
	mov ax, 2048
	xor edx, edx
	div word ptr [rbx + 120]
	movzx r15d, ax
	movzx eax, word ptr [rbx + 124]
	cmp r12, r15
	cmovb r15, r12
	cmp eax, 17
	je .L10b216
	cmp eax, 2
	jne .L10b286
	mov rdi, rbx
	mov rsi, r15
	mov rdx, r14
	vzeroupper
	call drwav_read_pcm_frames_s16__msadpcm
	jmp .L10b227
.L10b26a:
	mov eax, 1
.L10b26f:
	add rsp, 4096
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
.L10b282:
	xor eax, eax
	jmp .L10b26f
.L10b286:
	lea rdi, [rip + aDrwavSeekToPcm]
	lea rsi, [rip + aToolsAirplayRx_0]
	lea rcx, [rip + a0]
	mov edx, 6204
	vzeroupper
	.byte 0x67,0xe8,0x47,0x82,0xf6,0xff
	ud2
	int3
	int3
	int3
	int3
	int3
	.size drwav_seek_to_pcm_frame, . - drwav_seek_to_pcm_frame
.endif

// Returns a WAV to its first frame and resets ADPCM state.
.ifndef FROM_C_drwav_seek_to_first_pcm_frame
	.section .text.drwav_seek_to_first_pcm_frame,"ax",@progbits
	.globl drwav_seek_to_first_pcm_frame
	.type drwav_seek_to_first_pcm_frame,@function
drwav_seek_to_first_pcm_frame:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	xor r14d, r14d
	cmp qword ptr [rdi + 8], 0
	jne .L10b339
	mov rbx, rdi
	mov rdi, qword ptr [rdi + 32]
	xor edx, edx
	xor r14d, r14d
	mov esi, dword ptr [rbx + 144]
	call qword ptr [rbx + 16]
	test eax, eax
	je .L10b339
	movzx eax, word ptr [rbx + 124]
	cmp eax, 17
	je .L10b2fe
	cmp eax, 2
	jne .L10b31a
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [rbx + 284], ymm0
	vmovups ymmword ptr [rbx + 264], ymm0
	jmp .L10b31a
.L10b2fe:
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [rbx + 372], ymm0
	vmovups ymmword ptr [rbx + 348], ymm0
	vmovups ymmword ptr [rbx + 316], ymm0
.L10b31a:
	mov qword ptr [rbx + 160], 0
	mov r14d, 1
	mov rax, qword ptr [rbx + 136]
	mov qword ptr [rbx + 152], rax
.L10b339:
	mov eax, r14d
	pop rbx
	pop r14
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
	int3
	int3
	.size drwav_seek_to_first_pcm_frame, . - drwav_seek_to_first_pcm_frame
.endif

// Decodes Microsoft ADPCM to 16 bit.
.ifndef FROM_C_drwav_read_pcm_frames_s16__msadpcm
	.section .text.drwav_read_pcm_frames_s16__msadpcm,"ax",@progbits
	.globl drwav_read_pcm_frames_s16__msadpcm
	.type drwav_read_pcm_frames_s16__msadpcm,@function
drwav_read_pcm_frames_s16__msadpcm:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	test rsi, rsi
	je .L10ba3a
	mov rbx, rdi
	mov rax, qword ptr [rdi + 160]
	cmp rax, qword ptr [rdi + 128]
	jae .L10ba1c
	mov ecx, dword ptr [rbx + 296]
	mov r14, rdx
	lea r12, [rbx + 296]
	xor r13d, r13d
.L10b394:
	test ecx, ecx
	jne .L10b4f0
	xor ecx, ecx
	cmp dword ptr [rbx + 264], 0
	jne .L10b4f0
	cmp word ptr [rbx + 120], 1
	mov r15, rsi
	jne .L10b431
	mov rdi, qword ptr [rbx + 32]
	mov edx, 7
	lea rsi, [rbp - 54]
	call qword ptr [rbx]
	cmp rax, 7
	jne .L10ba35
	movzx eax, word ptr [rbx + 88]
	mov rsi, r15
	add eax, -7
	mov dword ptr [rbx + 264], eax
	movzx eax, byte ptr [rbp - 54]
	mov word ptr [rbx + 268], ax
	movsx ecx, word ptr [rbp - 53]
	mov dword ptr [rbx + 272], ecx
	movsx ecx, word ptr [rbp - 51]
	mov dword ptr [rbx + 304], ecx
	movsx edx, word ptr [rbp - 49]
	mov dword ptr [rbx + 300], edx
	mov dword ptr [rbx + 288], edx
	mov dword ptr [rbx + 292], ecx
	mov ecx, 2
	mov dword ptr [rbx + 296], 2
	cmp ax, 7
	jb .L10b4f0
	jmp .L10ba35
.L10b431:
	mov rdi, qword ptr [rbx + 32]
	mov edx, 14
	lea rsi, [rbp - 54]
	call qword ptr [rbx]
	cmp rax, 14
	jne .L10ba35
	movzx eax, word ptr [rbx + 88]
	add eax, -14
	mov dword ptr [rbx + 264], eax
	movzx ecx, byte ptr [rbp - 54]
	mov word ptr [rbx + 268], cx
	movzx eax, byte ptr [rbp - 53]
	mov word ptr [rbx + 270], ax
	vmovd xmm0, dword ptr [rbp - 52]
	vpmovsxwd xmm0, xmm0
	vmovq qword ptr [rbx + 272], xmm0
	movsx edx, word ptr [rbp - 48]
	mov dword ptr [rbx + 304], edx
	movsx esi, word ptr [rbp - 46]
	mov dword ptr [rbx + 312], esi
	movsx edi, word ptr [rbp - 44]
	mov dword ptr [rbx + 300], edi
	movsx r8d, word ptr [rbp - 42]
	mov dword ptr [rbx + 308], r8d
	mov dword ptr [rbx + 280], edi
	mov dword ptr [rbx + 284], r8d
	mov dword ptr [rbx + 288], edx
	mov dword ptr [rbx + 292], esi
	mov dword ptr [rbx + 296], 2
	cmp cx, 7
	jae .L10ba35
	mov ecx, 2
	mov rsi, r15
	cmp al, 6
	ja .L10ba35
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L10b4f0:
	mov eax, ecx
	mov r15, rsi
	mov rdx, rsi
	mov rdi, r13
	sub r15, rax
	add rax, r13
	jmp .L10b531
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L10b510:
	xor r14d, r14d
.L10b513:
	inc r8
	inc rdi
	dec ecx
	dec rdx
	mov qword ptr [rbx + 160], r8
	mov dword ptr [rbx + 296], ecx
	je .L10ba20
.L10b531:
	test ecx, ecx
	je .L10b5a0
	mov r8, qword ptr [rbx + 160]
	cmp r8, qword ptr [rbx + 128]
	jae .L10b6b0
	test r14, r14
	je .L10b510
	movzx r10d, word ptr [rbx + 120]
	test r10w, r10w
	je .L10b590
	xor r9d, r9d
	.byte 0x0f,0x1f,0x40,0x00
.L10b560:
	movzx r10d, r10w
	mov r11, r12
	imul r10d, ecx
	shl r10, 2
	sub r11, r10
	movzx r10d, word ptr [r11 + 4*r9]
	mov word ptr [r14 + 2*r9], r10w
	inc r9
	movzx r10d, word ptr [rbx + 120]
	movzx r11d, r10w
	cmp r9, r11
	jb .L10b560
	jmp .L10b593
	nop
.L10b590:
	xor r11d, r11d
.L10b593:
	lea r14, [r14 + 2*r11]
	jmp .L10b513
	.byte 0x0f,0x1f,0x40,0x00
.L10b5a0:
	cmp dword ptr [rbx + 264], 0
	je .L10b6bb
	mov rdi, qword ptr [rbx + 32]
	mov edx, 1
	lea rsi, [rbp - 54]
	mov r13, rax
	call qword ptr [rbx]
	mov rcx, rax
	mov rax, r13
	cmp rcx, 1
	jne .L10ba26
	dec dword ptr [rbx + 264]
	movzx ecx, byte ptr [rbp - 54]
	movzx r13d, word ptr [rbx + 268]
	mov edi, ecx
	mov esi, ecx
	shr edi, 4
	test cl, cl
	lea edx, [rdi - 16]
	movsx r8d, dl
	mov edx, ecx
	cmovns r8d, edi
	shl edx, 28
	and esi, 15
	sar edx, 31
	and edx, -16
	or edx, esi
	cmp word ptr [rbx + 120], 1
	jne .L10b6c2
	cmp r13w, 6
	ja .L10ba26
	shl r13d, 2
	lea rsi, [rip + wav_data_3483080]
	mov qword ptr [rbp - 72], rcx
	mov ecx, dword ptr [rbx + 304]
	mov r10d, dword ptr [r13 + rsi]
	lea rsi, [rip + wav_data_34830a0]
	mov r9d, dword ptr [r13 + rsi]
	mov esi, dword ptr [rbx + 300]
	movsxd r13, dword ptr [rbx + 272]
	mov dword ptr [rbp - 60], ecx
	mov r11d, r10d
	imul r11d, ecx
	imul esi, r9d
	add esi, r11d
	sar esi, 8
	cmp r13, 268423168
	jl .L10b74c
	movsxd r8, r8d
	movsxd rsi, esi
	imul r8, r13
	add r8, rsi
	mov esi, 4294934528
	cmp r8, -32768
	jl .L10b773
	cmp r8, 32768
	mov esi, 32767
	cmovge r8d, esi
	mov esi, r8d
	jmp .L10b773
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L10b6b0:
	mov r15, rdx
	mov rax, rdi
	jmp .L10ba00
.L10b6bb:
	xor ecx, ecx
	jmp .L10ba00
.L10b6c2:
	cmp r13w, 6
	ja .L10ba26
	shl r13d, 2
	lea rsi, [rip + wav_data_34830a0]
	lea r11, [rip + wav_data_3483080]
	mov r9d, dword ptr [rbx + 304]
	movsxd r10, dword ptr [rbx + 272]
	mov esi, dword ptr [r13 + rsi]
	mov r11d, dword ptr [r13 + r11]
	imul esi, dword ptr [rbx + 300]
	imul r11d, r9d
	add esi, r11d
	sar esi, 8
	cmp r10, 268423168
	jl .L10b7fd
	movsxd r8, r8d
	movsxd rsi, esi
	imul r8, r10
	add r8, rsi
	mov esi, 4294934528
	cmp r8, -32768
	jl .L10b824
	cmp r8, 32768
	mov esi, 32767
	cmovge r8d, esi
	mov esi, r8d
	jmp .L10b824
.L10b74c:
	imul r8d, r13d
	add esi, r8d
	mov r8d, 4294934528
	cmp esi, 4294934529
	cmovl esi, r8d
	mov r8d, 32767
	cmp esi, 32767
	cmovge esi, r8d
.L10b773:
	lea r8, [rip + wav_data_3483040]
	mov ecx, 16
	movsxd r8, dword ptr [r8 + 4*rdi]
	mov edi, 2147483648
	imul r8, r13
	sar r8, 8
	cmp r8, rdi
	mov edi, 2147483647
	cmovl edi, r8d
	cmp r8, 16
	cmovl edi, ecx
	imul r9d, dword ptr [rbp - 60]
	imul r10d, esi
	mov rcx, qword ptr [rbp - 72]
	add r9d, r10d
	sar r9d, 8
	cmp edi, 268423168
	jl .L10b900
	movsxd rdx, edx
	mov r8d, edi
	imul r8, rdx
	movsxd rdx, r9d
	add r8, rdx
	mov edx, 4294934528
	cmp r8, -32768
	jl .L10b926
	cmp r8, 32768
	mov edx, 32767
	cmovge r8d, edx
	mov edx, r8d
	jmp .L10b926
.L10b7fd:
	imul r8d, r10d
	add esi, r8d
	mov r8d, 4294934528
	cmp esi, 4294934529
	cmovl esi, r8d
	mov r8d, 32767
	cmp esi, 32767
	cmovge esi, r8d
.L10b824:
	movzx edi, dil
	lea r8, [rip + wav_data_3483040]
	mov r11d, 2147483647
	movsxd rdi, dword ptr [r8 + 4*rdi]
	mov r8d, 2147483648
	imul rdi, r10
	mov r10d, 16
	sar rdi, 8
	cmp rdi, r8
	cmovl r11d, edi
	cmp rdi, 16
	cmovl r11d, r10d
	mov dword ptr [rbx + 272], r11d
	mov dword ptr [rbx + 300], r9d
	mov dword ptr [rbx + 304], esi
	movzx r10d, word ptr [rbx + 270]
	cmp r10, 6
	ja .L10ba26
	shl r10d, 2
	lea r8, [rip + wav_data_34830a0]
	lea r11, [rip + wav_data_3483080]
	mov edi, dword ptr [rbx + 312]
	mov r9d, dword ptr [r10 + r8]
	mov r10d, dword ptr [r10 + r11]
	imul r9d, dword ptr [rbx + 308]
	movsxd r8, dword ptr [rbx + 276]
	imul r10d, edi
	add r9d, r10d
	sar r9d, 8
	cmp r8, 268423168
	jl .L10b976
	movsxd r10, edx
	movsxd rdx, r9d
	imul r10, r8
	add r10, rdx
	mov edx, 4294934528
	cmp r10, -32768
	jl .L10b9a0
	cmp r10, 32768
	mov edx, 32767
	cmovge r10d, edx
	mov edx, r10d
	jmp .L10b9a0
.L10b900:
	imul edx, edi
	mov r8d, 4294934528
	add edx, r9d
	cmp edx, 4294934529
	cmovl edx, r8d
	mov r8d, 32767
	cmp edx, 32767
	cmovge edx, r8d
.L10b926:
	and ecx, 15
	lea r8, [rip + wav_data_3483040]
	movsxd rdi, edi
	movsxd rcx, dword ptr [r8 + 4*rcx]
	mov r8d, 16
	imul rdi, rcx
	mov ecx, 2147483648
	sar rdi, 8
	cmp rdi, rcx
	mov ecx, 2147483647
	cmovl ecx, edi
	cmp rdi, 16
	cmovl ecx, r8d
	mov dword ptr [rbx + 272], ecx
	mov dword ptr [rbx + 300], esi
	mov dword ptr [rbx + 304], edx
	mov ecx, 2
	jmp .L10b9ee
.L10b976:
	imul edx, r8d
	add r9d, edx
	mov edx, 4294934528
	cmp r9d, 4294934529
	cmovl r9d, edx
	mov edx, 32767
	cmp r9d, 32767
	cmovge r9d, edx
	mov edx, r9d
.L10b9a0:
	and ecx, 15
	lea r9, [rip + wav_data_3483040]
	movsxd rcx, dword ptr [r9 + 4*rcx]
	mov r9d, 2147483647
	imul rcx, r8
	mov r8d, 2147483648
	sar rcx, 8
	cmp rcx, r8
	cmovl r9d, ecx
	cmp rcx, 16
	mov ecx, 16
	cmovl r9d, ecx
	mov ecx, 1
	mov dword ptr [rbx + 276], r9d
	mov dword ptr [rbx + 308], edi
	mov dword ptr [rbx + 312], edx
.L10b9ee:
	mov dword ptr [rbx + 288], esi
	mov dword ptr [rbx + 292], edx
	mov dword ptr [rbx + 296], ecx
.L10ba00:
	mov rsi, r15
	mov r13, rax
	mov rdx, qword ptr [rbx + 160]
	cmp rdx, qword ptr [rbx + 128]
	jb .L10b394
	jmp .L10ba26
.L10ba1c:
	xor eax, eax
	jmp .L10ba26
.L10ba20:
	add rsi, r13
	mov rax, rsi
.L10ba26:
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L10ba35:
	mov rax, r13
	jmp .L10ba26
.L10ba3a:
	lea rdi, [rip + aDrwavReadPcmFr]
	lea rsi, [rip + aToolsAirplayRx_0]
	lea rcx, [rip + aFramestoread0]
	mov edx, 6453
	.byte 0x67,0xe8,0x96,0x7a,0xf6,0xff
	ud2
	int3
	int3
	int3
	int3
	.size drwav_read_pcm_frames_s16__msadpcm, . - drwav_read_pcm_frames_s16__msadpcm
.endif

// Decodes IMA ADPCM to 16 bit.
.ifndef FROM_C_drwav_read_pcm_frames_s16__ima
	.section .text.drwav_read_pcm_frames_s16__ima,"ax",@progbits
	.globl drwav_read_pcm_frames_s16__ima
	.type drwav_read_pcm_frames_s16__ima,@function
drwav_read_pcm_frames_s16__ima:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 56
	test rsi, rsi
	je .L10bf22
	mov rbx, rdi
	mov rax, qword ptr [rdi + 160]
	cmp rax, qword ptr [rdi + 128]
	jae .L10bedc
	mov r14, rdx
	lea r11, [rbx + 400]
	xor r15d, r15d
.L10ba9e:
	mov ecx, dword ptr [r11]
	test ecx, ecx
	jne .L10bba0
	xor ecx, ecx
	cmp dword ptr [rbx + 316], 0
	jne .L10bba0
	cmp word ptr [rbx + 120], 1
	mov r12, r11
	mov qword ptr [rbp - 64], rsi
	jne .L10bb18
	mov rdi, qword ptr [rbx + 32]
	mov edx, 4
	lea rsi, [rbp - 48]
	call qword ptr [rbx]
	cmp rax, 4
	jne .L10bf1d
	movzx eax, word ptr [rbx + 88]
	mov rsi, qword ptr [rbp - 64]
	add eax, -4
	mov dword ptr [rbx + 316], eax
	movzx ecx, byte ptr [rbp - 46]
	cmp ecx, 89
	jae .L10bf05
	movsx eax, word ptr [rbp - 48]
	mov r11, r12
	mov dword ptr [rbx + 320], eax
	mov dword ptr [rbx + 328], ecx
	mov dword ptr [rbx + 396], eax
	jmp .L10bb8e
.L10bb18:
	mov rdi, qword ptr [rbx + 32]
	mov edx, 8
	lea rsi, [rbp - 48]
	call qword ptr [rbx]
	cmp rax, 8
	jne .L10bf1d
	movzx eax, word ptr [rbx + 88]
	mov rsi, qword ptr [rbp - 64]
	add eax, -8
	mov dword ptr [rbx + 316], eax
	movzx ecx, byte ptr [rbp - 46]
	cmp ecx, 88
	ja .L10bf05
	movzx edx, byte ptr [rbp - 42]
	cmp dl, 89
	jae .L10bf05
	movsx edi, word ptr [rbp - 48]
	mov r11, r12
	movzx eax, dl
	mov dword ptr [rbx + 320], edi
	mov dword ptr [rbx + 328], ecx
	movsx ecx, word ptr [rbp - 44]
	mov dword ptr [rbx + 324], ecx
	mov dword ptr [rbx + 332], eax
	mov dword ptr [rbx + 392], edi
	mov dword ptr [rbx + 396], ecx
.L10bb8e:
	mov ecx, 1
	mov dword ptr [rbx + 400], 1
	nop dword ptr [rax]
.L10bba0:
	mov eax, ecx
	mov rdx, rsi
	sub rdx, rax
	add rax, r15
	mov qword ptr [rbp - 72], rdx
	mov qword ptr [rbp - 56], rax
	mov rdx, rsi
	mov rax, r15
	jmp .L10bbe1
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L10bbc0:
	xor r14d, r14d
.L10bbc3:
	inc rdi
	inc rax
	dec ecx
	dec rdx
	mov qword ptr [rbx + 160], rdi
	mov dword ptr [rbx + 400], ecx
	je .L10bee0
.L10bbe1:
	test ecx, ecx
	je .L10bc50
	mov rdi, qword ptr [rbx + 160]
	cmp rdi, qword ptr [rbx + 128]
	jae .L10bec0
	test r14, r14
	je .L10bbc0
	movzx r9d, word ptr [rbx + 120]
	test r9w, r9w
	je .L10bc40
	xor r8d, r8d
	.byte 0x0f,0x1f,0x40,0x00
.L10bc10:
	movzx r9d, r9w
	mov r10, r11
	imul r9d, ecx
	shl r9, 2
	sub r10, r9
	movzx r9d, word ptr [r10 + 4*r8]
	mov word ptr [r14 + 2*r8], r9w
	inc r8
	movzx r9d, word ptr [rbx + 120]
	movzx r10d, r9w
	cmp r8, r10
	jb .L10bc10
	jmp .L10bc43
	nop
.L10bc40:
	xor r10d, r10d
.L10bc43:
	lea r14, [r14 + 2*r10]
	jmp .L10bbc3
	.byte 0x0f,0x1f,0x40,0x00
.L10bc50:
	cmp dword ptr [rbx + 316], 0
	je .L10bea0
	mov dword ptr [rbx + 400], 8
	cmp word ptr [rbx + 120], 0
	je .L10bea0
	xor r15d, r15d
	mov qword ptr [rbp - 88], r11
	mov qword ptr [rbp - 80], r11
	jmp .L10bc91
	nop
.L10bc80:
	add qword ptr [rbp - 80], 4
	inc r15
	cmp r15, rax
	jae .L10beaa
.L10bc91:
	mov rdi, qword ptr [rbx + 32]
	mov edx, 4
	lea rsi, [rbp - 48]
	call qword ptr [rbx]
	cmp rax, 4
	jne .L10bef5
	add dword ptr [rbx + 316], -4
	mov rsi, qword ptr [rbp - 80]
	xor edi, edi
	movzx eax, word ptr [rbx + 120]
	lea ecx, [4*rax]
	lea edx, [8*rax]
	mov qword ptr [rbp - 64], rcx
	jmp .L10bd2b
	nop
.L10bcd0:
	mov dword ptr [rbx + 4*r15 + 320], r10d
	lea rcx, [rip + wav_data_34830c0]
	add r9d, dword ptr [rcx + 4*r8]
	mov r8d, 88
	mov ecx, r9d
	sar ecx, 31
	andn ecx, ecx, r9d
	cmp ecx, 88
	cmovge ecx, r8d
	mov r8, qword ptr [rbp - 64]
	inc rdi
	mov dword ptr [rbx + 4*r15 + 328], ecx
	mov ecx, dword ptr [rbx + 400]
	imul ecx, eax
	shl rcx, 2
	sub r8, rcx
	mov dword ptr [rsi + r8], r10d
	add rsi, rdx
	cmp rdi, 4
	je .L10bc80
.L10bd2b:
	movsxd r9, dword ptr [rbx + 4*r15 + 328]
	movzx r8d, byte ptr [rbp + rdi - 48]
	lea rcx, [rip + wav_data_3483100]
	mov ecx, dword ptr [rcx + 4*r9]
	mov r10d, r8d
	and r10d, 15
	mov r12d, r10d
	mov r11d, r10d
	and r12d, 1
	shl r11d, 29
	mov r13d, ecx
	sar r11d, 31
	neg r12d
	sar r13d, 2
	and r11d, ecx
	and r13d, r12d
	mov r12d, ecx
	sar ecx, 3
	add r13d, ecx
	mov ecx, r10d
	sar r12d
	shl ecx, 30
	sar ecx, 31
	and r12d, ecx
	add r11d, r12d
	add r11d, r13d
	mov r12d, r11d
	neg r12d
	cmp r10b, 8
	cmovb r12d, r11d
	add r12d, dword ptr [rbx + 4*r15 + 320]
	cmp r12d, 4294934529
	jge .L10bdb0
	mov r12d, 4294934528
.L10bdb0:
	cmp r12d, 32767
	jl .L10bdbf
	mov r12d, 32767
.L10bdbf:
	mov ecx, r10d
	mov dword ptr [rbx + 4*r15 + 320], r12d
	lea r10, [rip + wav_data_34830c0]
	mov r13d, r8d
	add r9d, dword ptr [r10 + 4*rcx]
	mov ecx, r9d
	sar ecx, 31
	andn ecx, ecx, r9d
	mov r9d, 88
	cmp ecx, 88
	cmovge ecx, r9d
	mov dword ptr [rbx + 4*r15 + 328], ecx
	mov ecx, dword ptr [rbx + 400]
	imul ecx, eax
	shl rcx, 2
	neg rcx
	mov dword ptr [rsi + rcx], r12d
	lea rcx, [rip + wav_data_3483100]
	movsxd r9, dword ptr [rbx + 4*r15 + 328]
	mov ecx, dword ptr [rcx + 4*r9]
	mov r10d, ecx
	mov r12d, ecx
	sar r10d, 3
	bt r8d, 4
	sbb r11d, r11d
	shl r13d, 25
	sar r12d
	sar r13d, 31
	and r13d, ecx
	sar ecx, 2
	and ecx, r11d
	mov r11d, r8d
	add r13d, r10d
	shl r11d, 26
	add r13d, ecx
	sar r11d, 31
	and r12d, r11d
	add r13d, r12d
	mov r10d, r13d
	neg r10d
	test r8b, r8b
	cmovns r10d, r13d
	add r10d, dword ptr [rbx + 4*r15 + 320]
	cmp r10d, 4294934529
	jge .L10be80
	mov r10d, 4294934528
.L10be80:
	shr r8d, 4
	cmp r10d, 32767
	jl .L10bcd0
	mov r10d, 32767
	jmp .L10bcd0
	.byte 0x0f,0x1f,0x40,0x00
.L10bea0:
	mov rdx, qword ptr [rbp - 72]
	mov rax, qword ptr [rbp - 56]
	jmp .L10bec0
.L10beaa:
	mov rdx, qword ptr [rbp - 72]
	mov rax, qword ptr [rbp - 56]
	lea r11, [rbx + 400]
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L10bec0:
	mov rsi, rdx
	mov r15, rax
	mov rcx, qword ptr [rbx + 160]
	cmp rcx, qword ptr [rbx + 128]
	jb .L10ba9e
	jmp .L10bee6
.L10bedc:
	xor eax, eax
	jmp .L10bee6
.L10bee0:
	add rsi, r15
	mov rax, rsi
.L10bee6:
	add rsp, 56
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L10bef5:
	mov rax, qword ptr [rbp - 88]
	mov dword ptr [rax], 0
	mov rax, qword ptr [rbp - 56]
	jmp .L10bee6
.L10bf05:
	mov rdi, qword ptr [rbx + 32]
	mov esi, eax
	mov edx, 1
	call qword ptr [rbx + 16]
	mov dword ptr [rbx + 316], 0
.L10bf1d:
	mov rax, r15
	jmp .L10bee6
.L10bf22:
	lea rdi, [rip + aDrwavReadPcmFr_0]
	lea rsi, [rip + aToolsAirplayRx_0]
	lea rcx, [rip + aFramestoread0]
	mov edx, 6649
	.byte 0x67,0xe8,0xae,0x75,0xf6,0xff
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
	.size drwav_read_pcm_frames_s16__ima, . - drwav_read_pcm_frames_s16__ima
.endif

// Reads frames of any WAV format as 16 bit.
.ifndef FROM_C_drwav_read_pcm_frames_s16
	.section .text.drwav_read_pcm_frames_s16,"ax",@progbits
	.globl drwav_read_pcm_frames_s16
	.type drwav_read_pcm_frames_s16,@function
drwav_read_pcm_frames_s16:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 4200
	xor r12d, r12d
	test rdi, rdi
	je .L10cbb7
	mov rbx, rsi
	test rsi, rsi
	je .L10cbb7
	movzx eax, word ptr [rdi + 124]
	mov r15, rdx
	test rdx, rdx
	je .L10bfe2
	xor r12d, r12d
	dec eax
	cmp eax, 16
	ja .L10cbb7
	lea rcx, [rip + jpt_10BFA8]
	mov qword ptr [rbp - 48], rdi
	movsxd rax, dword ptr [rcx + 4*rax]
	add rax, rcx
	jmp rax
	lea rdi, [rbp - 4240]
	mov edx, 4096
	xor esi, esi
	call qword ptr [rip + memset_ptr]
	mov rdi, qword ptr [rbp - 48]
	movzx eax, word ptr [rdi + 122]
	cmp eax, 16
	jne .L10c0de
	mov rsi, rbx
	mov rdx, r15
	call drwav_read_pcm_frames
	mov r12, rax
	jmp .L10cbb7
.L10bfe2:
	mov rsi, rbx
	xor edx, edx
	cmp eax, 17
	je .L10c042
	cmp eax, 2
	je .L10c05e
	add rsp, 4200
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp drwav_read_pcm_frames
	lea rdi, [rbp - 4240]
	mov edx, 4096
	xor esi, esi
	call qword ptr [rip + memset_ptr]
	mov rdi, qword ptr [rbp - 48]
	movzx eax, word ptr [rdi + 122]
	test al, 7
	je .L10c0ef
	movzx ecx, word ptr [rdi + 88]
	test ecx, ecx
	jne .L10c101
	jmp .L10cbb4
	mov rsi, rbx
	mov rdx, r15
.L10c042:
	add rsp, 4200
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp drwav_read_pcm_frames_s16__ima
	mov rsi, rbx
	mov rdx, r15
.L10c05e:
	add rsp, 4200
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp drwav_read_pcm_frames_s16__msadpcm
	lea rdi, [rbp - 4240]
	mov edx, 4096
	xor esi, esi
	call qword ptr [rip + memset_ptr]
	mov r11, qword ptr [rbp - 48]
	movzx ecx, word ptr [r11 + 122]
	test cl, 7
	je .L10c5ba
	movzx ecx, word ptr [r11 + 88]
	movzx eax, word ptr [r11 + 78]
	jmp .L10c5c5
	lea rdi, [rbp - 4240]
	mov edx, 4096
	xor esi, esi
	call qword ptr [rip + memset_ptr]
	mov r11, qword ptr [rbp - 48]
	movzx ecx, word ptr [r11 + 122]
	test cl, 7
	je .L10c870
	movzx ecx, word ptr [r11 + 88]
	movzx eax, word ptr [r11 + 78]
	jmp .L10c87b
.L10c0de:
	test al, 7
	je .L10cb20
	movzx ecx, word ptr [rdi + 88]
	jmp .L10cb2a
.L10c0ef:
	movzx ecx, word ptr [rdi + 78]
	imul ecx, eax
	shr ecx, 3
	test ecx, ecx
	je .L10cbb4
.L10c101:
	movzx esi, word ptr [rdi + 120]
	mov eax, ecx
	xor edx, edx
	xor r12d, r12d
	div esi
	mov dword ptr [rbp - 56], eax
	cmp ecx, esi
	jb .L10cbb7
	test edx, edx
	jne .L10cbb7
	mov eax, 4096
	xor edx, edx
	xor r12d, r12d
	div ecx
	mov qword ptr [rbp - 64], rax
	mov eax, dword ptr [rbp - 56]
	mov qword ptr [rbp - 72], rax
	jmp .L10c160
.L10c13a:
	lea rdx, [r14 + r14]
	mov rdi, r15
	xor esi, esi
	vzeroupper
	call qword ptr [rip + memset_ptr]
	mov rdi, qword ptr [rbp - 48]
.L10c150:
	add r12, r13
	lea r15, [r15 + 2*r14]
	sub rbx, r13
	je .L10cbb7
.L10c160:
	mov r14, qword ptr [rbp - 64]
	lea rdx, [rbp - 4240]
	cmp rbx, r14
	cmovb r14, rbx
	mov rsi, r14
	vzeroupper
	call drwav_read_pcm_frames
	test rax, rax
	je .L10cbb7
	mov r13, rax
	cmp rax, r14
	ja .L10d130
	mov rdi, qword ptr [rbp - 48]
	mov r14, r13
	vmovq xmm1, qword ptr [rip + long_aee438]
	vbroadcastsd ymm11, qword ptr [rip + long_aee438]
	vbroadcastsd ymm12, qword ptr [rip + long_aee840]
	vbroadcastsd ymm13, qword ptr [rip + long_aee858]
	vmovdqa xmm14, xmmword ptr [rip + wav_block_ab88e0]
	vmovdqa xmm15, xmmword ptr [rip + wav_block_ab5f70]
	vmovss xmm10, dword ptr [rip + int_aedc74]
	vxorps xmm9, xmm9, xmm9
	movzx eax, word ptr [rdi + 120]
	imul r14, rax
	mov rcx, r14
	imul rcx, qword ptr [rbp - 72]
	cmp rcx, 4097
	jae .L10d10b
	mov ecx, dword ptr [rbp - 56]
	cmp ecx, 8
	je .L10c21d
	cmp ecx, 4
	jne .L10c13a
	test ax, ax
	je .L10c150
	cmp r14, 8
	jae .L10c237
	xor eax, eax
	jmp .L10c579
.L10c21d:
	test ax, ax
	je .L10c150
	cmp r14, 8
	jae .L10c2ec
	xor eax, eax
	jmp .L10c531
.L10c237:
	cmp r14, 16
	jae .L10c3f0
	xor eax, eax
.L10c243:
	vbroadcastss ymm5, dword ptr [rip + int_aedc74]
	vbroadcastss ymm6, dword ptr [rip + int_aedad8]
	vbroadcastss ymm7, dword ptr [rip + wav_int_aee21c]
	vmovdqa xmm8, xmmword ptr [rip + wav_block_ab74f0]
	vmovdqa xmm11, xmmword ptr [rip + wav_block_ab8240]
	mov rcx, rax
	mov rax, r14
	and rax, -8
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L10c280:
	vmovups ymm0, ymmword ptr [rbp + 4*rcx - 4240]
	vcmpordps ymm1, ymm9, ymm0
	vextractf128 xmm2, ymm1, 1
	vpackssdw xmm1, xmm1, xmm2
	vcmpleps ymm2, ymm0, ymm5
	vextractf128 xmm3, ymm2, 1
	vpackssdw xmm2, xmm2, xmm3
	vcmpleps ymm3, ymm6, ymm0
	vmulps ymm0, ymm0, ymm7
	vextractf128 xmm4, ymm3, 1
	vpackssdw xmm3, xmm3, xmm4
	vcvttps2dq ymm0, ymm0
	vextracti128 xmm4, ymm0, 1
	vpackssdw xmm0, xmm0, xmm4
	vpblendvb xmm0, xmm0, xmm8, xmm3
	vpblendvb xmm0, xmm0, xmm11, xmm2
	vpand xmm0, xmm1, xmm0
	vmovdqu xmmword ptr [r15 + 2*rcx], xmm0
	add rcx, 8
	cmp rax, rcx
	jne .L10c280
	jmp .L10c570
.L10c2ec:
	mov rax, r14
	xor ecx, ecx
	vxorps xmm10, xmm10, xmm10
	and rax, -8
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L10c300:
	vmovupd ymm1, ymmword ptr [rbp + 8*rcx - 4240]
	vmovupd ymm2, ymmword ptr [rbp + 8*rcx - 4208]
	vcmpordpd ymm0, ymm9, ymm1
	vextractf128 xmm3, ymm0, 1
	vpackssdw xmm0, xmm0, xmm3
	vcmpordpd ymm3, ymm9, ymm2
	vextractf128 xmm4, ymm3, 1
	vpackssdw xmm0, xmm0, xmm0
	vpackssdw xmm3, xmm3, xmm4
	vcmplepd ymm4, ymm1, ymm11
	vextractf128 xmm5, ymm4, 1
	vpackssdw xmm3, xmm3, xmm3
	vpackssdw xmm4, xmm4, xmm5
	vcmplepd ymm5, ymm2, ymm11
	vextractf128 xmm6, ymm5, 1
	vpackssdw xmm4, xmm4, xmm4
	vpackssdw xmm5, xmm5, xmm6
	vcmplepd ymm6, ymm12, ymm1
	vmulpd ymm1, ymm13, ymm1
	vextractf128 xmm7, ymm6, 1
	vpackssdw xmm5, xmm5, xmm5
	vpackssdw xmm6, xmm6, xmm7
	vcmplepd ymm7, ymm12, ymm2
	vmulpd ymm2, ymm13, ymm2
	vcvttpd2dq xmm1, ymm1
	vextractf128 xmm8, ymm7, 1
	vpackssdw xmm6, xmm6, xmm6
	vpackssdw xmm7, xmm7, xmm8
	vcvttpd2dq xmm2, ymm2
	vpackssdw xmm7, xmm7, xmm7
	vpackssdw xmm1, xmm1, xmm1
	vpblendvb xmm1, xmm1, xmm14, xmm6
	vpblendvb xmm1, xmm1, xmm15, xmm4
	vpackssdw xmm2, xmm2, xmm2
	vpblendvb xmm0, xmm10, xmm1, xmm0
	vpblendvb xmm1, xmm2, xmm14, xmm7
	vpblendvb xmm1, xmm1, xmm15, xmm5
	vpblendvb xmm1, xmm10, xmm1, xmm3
	vpunpcklqdq xmm0, xmm0, xmm1
	vmovdqu xmmword ptr [r15 + 2*rcx], xmm0
	add rcx, 8
	cmp rax, rcx
	jne .L10c300
	vmovq xmm1, qword ptr [rip + long_aee438]
	cmp r14, rax
	jne .L10c531
	jmp .L10c150
.L10c3f0:
	vbroadcastss ymm11, dword ptr [rip + int_aedc74]
	vbroadcastss ymm12, dword ptr [rip + int_aedad8]
	vbroadcastss ymm13, dword ptr [rip + wav_int_aee21c]
	vmovdqa xmm14, xmmword ptr [rip + wav_block_ab74f0]
	vmovdqa xmm15, xmmword ptr [rip + wav_block_ab8240]
	mov rax, r14
	xor ecx, ecx
	and rax, -16
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L10c430:
	vmovups ymm1, ymmword ptr [rbp + 4*rcx - 4240]
	vmovups ymm2, ymmword ptr [rbp + 4*rcx - 4208]
	vcmpordps ymm0, ymm9, ymm1
	vextractf128 xmm3, ymm0, 1
	vpackssdw xmm0, xmm0, xmm3
	vcmpordps ymm3, ymm9, ymm2
	vextractf128 xmm4, ymm3, 1
	vpackssdw xmm3, xmm3, xmm4
	vcmpleps ymm4, ymm1, ymm11
	vextractf128 xmm5, ymm4, 1
	vpackssdw xmm4, xmm4, xmm5
	vcmpleps ymm5, ymm2, ymm11
	vextractf128 xmm6, ymm5, 1
	vpackssdw xmm5, xmm5, xmm6
	vcmpleps ymm6, ymm12, ymm1
	vmulps ymm1, ymm13, ymm1
	vextractf128 xmm7, ymm6, 1
	vpackssdw xmm6, xmm6, xmm7
	vcmpleps ymm7, ymm12, ymm2
	vmulps ymm2, ymm13, ymm2
	vcvttps2dq ymm1, ymm1
	vextractf128 xmm8, ymm7, 1
	vpackssdw xmm7, xmm7, xmm8
	vcvttps2dq ymm2, ymm2
	vextracti128 xmm8, ymm1, 1
	vpackssdw xmm1, xmm1, xmm8
	vextracti128 xmm8, ymm2, 1
	vpblendvb xmm1, xmm1, xmm14, xmm6
	vpblendvb xmm1, xmm1, xmm15, xmm4
	vpackssdw xmm2, xmm2, xmm8
	vpand xmm0, xmm0, xmm1
	vpblendvb xmm1, xmm2, xmm14, xmm7
	vpblendvb xmm1, xmm1, xmm15, xmm5
	vmovdqu xmmword ptr [r15 + 2*rcx], xmm0
	vpand xmm1, xmm3, xmm1
	vmovdqu xmmword ptr [r15 + 2*rcx + 16], xmm1
	add rcx, 16
	cmp rax, rcx
	jne .L10c430
	cmp r14, rax
	je .L10c150
	test r14b, 8
	je .L10c579
	jmp .L10c243
.L10c513:
	xor ecx, ecx
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L10c520:
	mov word ptr [r15 + 2*rax], cx
	inc rax
	cmp r14, rax
	je .L10c150
.L10c531:
	vmovsd xmm0, qword ptr [rbp + 8*rax - 4240]
	vucomisd xmm0, xmm0
	jp .L10c513
	vucomisd xmm1, xmm0
	mov cx, 32768
	jae .L10c520
	vucomisd xmm0, qword ptr [rip + long_aee840]
	mov cx, 32767
	jae .L10c520
	vmulsd xmm0, xmm0, qword ptr [rip + long_aee858]
	vcvttsd2si ecx, xmm0
	jmp .L10c520
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L10c570:
	cmp r14, rax
	je .L10c150
.L10c579:
	vmovss xmm0, dword ptr [rbp + 4*rax - 4240]
	vucomiss xmm0, xmm0
	jp .L10c5b6
	vucomiss xmm10, xmm0
	mov cx, 32768
	jae .L10c5ac
	vucomiss xmm0, dword ptr [rip + int_aedad8]
	mov cx, 32767
	jae .L10c5ac
	vmulss xmm0, xmm0, dword ptr [rip + wav_int_aee21c]
	vcvttss2si ecx, xmm0
.L10c5ac:
	mov word ptr [r15 + 2*rax], cx
	inc rax
	jmp .L10c570
.L10c5b6:
	xor ecx, ecx
	jmp .L10c5ac
.L10c5ba:
	movzx eax, word ptr [r11 + 78]
	imul ecx, eax
	shr ecx, 3
.L10c5c5:
	xor r12d, r12d
	test ecx, ecx
	je .L10cbb7
	cmp ecx, eax
	jne .L10cbb7
	movzx edi, word ptr [r11 + 120]
	mov eax, ecx
	xor edx, edx
	xor r12d, r12d
	div di
	cmp ecx, edi
	jb .L10cbb7
	test dx, dx
	jne .L10cbb7
	mov esi, eax
	mov ax, 4096
	xor edx, edx
	xor r12d, r12d
	lea r13, [rip + wav_data_3483270]
	div cx
	movzx eax, ax
	mov qword ptr [rbp - 56], rax
	movzx eax, si
	mov qword ptr [rbp - 64], rax
	jmp .L10c62d
.L10c61d:
	add r12, rax
	lea r15, [r15 + 2*rcx]
	sub rbx, rax
	je .L10cbb7
.L10c62d:
	mov r14, qword ptr [rbp - 56]
	mov rdi, r11
	lea rdx, [rbp - 4240]
	cmp rbx, r14
	cmovb r14, rbx
	mov rsi, r14
	call drwav_read_pcm_frames
	test rax, rax
	je .L10cbb7
	cmp rax, r14
	ja .L10d196
	mov r11, qword ptr [rbp - 48]
	mov rcx, rax
	movzx edx, word ptr [r11 + 120]
	imul rcx, rdx
	mov rsi, rcx
	imul rsi, qword ptr [rbp - 64]
	cmp rsi, 4097
	jae .L10d152
	test dx, dx
	je .L10c61d
	cmp rcx, 4
	jae .L10c693
	xor edx, edx
	jmp .L10c850
.L10c693:
	cmp rcx, 16
	jae .L10c6a0
	xor edx, edx
	jmp .L10c7dc
.L10c6a0:
	mov rdx, rcx
	xor esi, esi
	and rdx, -16
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L10c6b0:
	movzx edi, byte ptr [rbp + rsi - 4240]
	movzx edi, word ptr [r13 + 2*rdi]
	vmovd xmm0, edi
	movzx edi, byte ptr [rbp + rsi - 4239]
	vpinsrw xmm0, xmm0, word ptr [r13 + 2*rdi], 1
	movzx edi, byte ptr [rbp + rsi - 4238]
	vpinsrw xmm0, xmm0, word ptr [r13 + 2*rdi], 2
	movzx edi, byte ptr [rbp + rsi - 4237]
	vpinsrw xmm0, xmm0, word ptr [r13 + 2*rdi], 3
	movzx edi, byte ptr [rbp + rsi - 4236]
	vpinsrw xmm0, xmm0, word ptr [r13 + 2*rdi], 4
	movzx edi, byte ptr [rbp + rsi - 4235]
	vpinsrw xmm0, xmm0, word ptr [r13 + 2*rdi], 5
	movzx edi, byte ptr [rbp + rsi - 4234]
	vpinsrw xmm0, xmm0, word ptr [r13 + 2*rdi], 6
	movzx edi, byte ptr [rbp + rsi - 4233]
	vpinsrw xmm0, xmm0, word ptr [r13 + 2*rdi], 7
	movzx edi, byte ptr [rbp + rsi - 4232]
	movzx edi, word ptr [r13 + 2*rdi]
	vmovd xmm1, edi
	movzx edi, byte ptr [rbp + rsi - 4231]
	vpinsrw xmm1, xmm1, word ptr [r13 + 2*rdi], 1
	movzx edi, byte ptr [rbp + rsi - 4230]
	vpinsrw xmm1, xmm1, word ptr [r13 + 2*rdi], 2
	movzx edi, byte ptr [rbp + rsi - 4229]
	vpinsrw xmm1, xmm1, word ptr [r13 + 2*rdi], 3
	movzx edi, byte ptr [rbp + rsi - 4228]
	vpinsrw xmm1, xmm1, word ptr [r13 + 2*rdi], 4
	movzx edi, byte ptr [rbp + rsi - 4227]
	vpinsrw xmm1, xmm1, word ptr [r13 + 2*rdi], 5
	movzx edi, byte ptr [rbp + rsi - 4226]
	vpinsrw xmm1, xmm1, word ptr [r13 + 2*rdi], 6
	movzx edi, byte ptr [rbp + rsi - 4225]
	vpinsrw xmm1, xmm1, word ptr [r13 + 2*rdi], 7
	vmovdqu xmmword ptr [r15 + 2*rsi], xmm0
	vmovdqu xmmword ptr [r15 + 2*rsi + 16], xmm1
	add rsi, 16
	cmp rdx, rsi
	jne .L10c6b0
	cmp rcx, rdx
	je .L10c61d
	test cl, 12
	je .L10c850
.L10c7dc:
	mov rsi, rdx
	mov rdx, rcx
	and rdx, -4
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L10c7f0:
	movzx edi, byte ptr [rbp + rsi - 4240]
	movzx r8d, byte ptr [rbp + rsi - 4239]
	movzx r9d, byte ptr [rbp + rsi - 4238]
	movzx r10d, byte ptr [rbp + rsi - 4237]
	movzx edi, word ptr [r13 + 2*rdi]
	vmovd xmm0, edi
	vpinsrw xmm0, xmm0, word ptr [r13 + 2*r8], 1
	vpinsrw xmm0, xmm0, word ptr [r13 + 2*r9], 2
	vpinsrw xmm0, xmm0, word ptr [r13 + 2*r10], 3
	vmovq qword ptr [r15 + 2*rsi], xmm0
	add rsi, 4
	cmp rdx, rsi
	jne .L10c7f0
	jmp .L10c866
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L10c850:
	movzx esi, byte ptr [rbp + rdx - 4240]
	movzx esi, word ptr [r13 + 2*rsi]
	mov word ptr [r15 + 2*rdx], si
	inc rdx
.L10c866:
	cmp rcx, rdx
	jne .L10c850
	jmp .L10c61d
.L10c870:
	movzx eax, word ptr [r11 + 78]
	imul ecx, eax
	shr ecx, 3
.L10c87b:
	xor r12d, r12d
	test ecx, ecx
	je .L10cbb7
	cmp ecx, eax
	jne .L10cbb7
	movzx edi, word ptr [r11 + 120]
	mov eax, ecx
	xor edx, edx
	xor r12d, r12d
	div di
	cmp ecx, edi
	jb .L10cbb7
	test dx, dx
	jne .L10cbb7
	mov esi, eax
	mov ax, 4096
	xor edx, edx
	xor r12d, r12d
	lea r13, [rip + wav_data_3483470]
	div cx
	movzx eax, ax
	mov qword ptr [rbp - 56], rax
	movzx eax, si
	mov qword ptr [rbp - 64], rax
	jmp .L10c8e3
.L10c8d3:
	add r12, rax
	lea r15, [r15 + 2*rcx]
	sub rbx, rax
	je .L10cbb7
.L10c8e3:
	mov r14, qword ptr [rbp - 56]
	mov rdi, r11
	lea rdx, [rbp - 4240]
	cmp rbx, r14
	cmovb r14, rbx
	mov rsi, r14
	call drwav_read_pcm_frames
	test rax, rax
	je .L10cbb7
	cmp rax, r14
	ja .L10d1b8
	mov r11, qword ptr [rbp - 48]
	mov rcx, rax
	movzx edx, word ptr [r11 + 120]
	imul rcx, rdx
	mov rsi, rcx
	imul rsi, qword ptr [rbp - 64]
	cmp rsi, 4097
	jae .L10d174
	test dx, dx
	je .L10c8d3
	cmp rcx, 4
	jae .L10c949
	xor edx, edx
	jmp .L10cb00
.L10c949:
	cmp rcx, 16
	jae .L10c956
	xor edx, edx
	jmp .L10ca8c
.L10c956:
	mov rdx, rcx
	xor esi, esi
	and rdx, -16
	nop
.L10c960:
	movzx edi, byte ptr [rbp + rsi - 4240]
	movzx edi, word ptr [r13 + 2*rdi]
	vmovd xmm0, edi
	movzx edi, byte ptr [rbp + rsi - 4239]
	vpinsrw xmm0, xmm0, word ptr [r13 + 2*rdi], 1
	movzx edi, byte ptr [rbp + rsi - 4238]
	vpinsrw xmm0, xmm0, word ptr [r13 + 2*rdi], 2
	movzx edi, byte ptr [rbp + rsi - 4237]
	vpinsrw xmm0, xmm0, word ptr [r13 + 2*rdi], 3
	movzx edi, byte ptr [rbp + rsi - 4236]
	vpinsrw xmm0, xmm0, word ptr [r13 + 2*rdi], 4
	movzx edi, byte ptr [rbp + rsi - 4235]
	vpinsrw xmm0, xmm0, word ptr [r13 + 2*rdi], 5
	movzx edi, byte ptr [rbp + rsi - 4234]
	vpinsrw xmm0, xmm0, word ptr [r13 + 2*rdi], 6
	movzx edi, byte ptr [rbp + rsi - 4233]
	vpinsrw xmm0, xmm0, word ptr [r13 + 2*rdi], 7
	movzx edi, byte ptr [rbp + rsi - 4232]
	movzx edi, word ptr [r13 + 2*rdi]
	vmovd xmm1, edi
	movzx edi, byte ptr [rbp + rsi - 4231]
	vpinsrw xmm1, xmm1, word ptr [r13 + 2*rdi], 1
	movzx edi, byte ptr [rbp + rsi - 4230]
	vpinsrw xmm1, xmm1, word ptr [r13 + 2*rdi], 2
	movzx edi, byte ptr [rbp + rsi - 4229]
	vpinsrw xmm1, xmm1, word ptr [r13 + 2*rdi], 3
	movzx edi, byte ptr [rbp + rsi - 4228]
	vpinsrw xmm1, xmm1, word ptr [r13 + 2*rdi], 4
	movzx edi, byte ptr [rbp + rsi - 4227]
	vpinsrw xmm1, xmm1, word ptr [r13 + 2*rdi], 5
	movzx edi, byte ptr [rbp + rsi - 4226]
	vpinsrw xmm1, xmm1, word ptr [r13 + 2*rdi], 6
	movzx edi, byte ptr [rbp + rsi - 4225]
	vpinsrw xmm1, xmm1, word ptr [r13 + 2*rdi], 7
	vmovdqu xmmword ptr [r15 + 2*rsi], xmm0
	vmovdqu xmmword ptr [r15 + 2*rsi + 16], xmm1
	add rsi, 16
	cmp rdx, rsi
	jne .L10c960
	cmp rcx, rdx
	je .L10c8d3
	test cl, 12
	je .L10cb00
.L10ca8c:
	mov rsi, rdx
	mov rdx, rcx
	and rdx, -4
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L10caa0:
	movzx edi, byte ptr [rbp + rsi - 4240]
	movzx r8d, byte ptr [rbp + rsi - 4239]
	movzx r9d, byte ptr [rbp + rsi - 4238]
	movzx r10d, byte ptr [rbp + rsi - 4237]
	movzx edi, word ptr [r13 + 2*rdi]
	vmovd xmm0, edi
	vpinsrw xmm0, xmm0, word ptr [r13 + 2*r8], 1
	vpinsrw xmm0, xmm0, word ptr [r13 + 2*r9], 2
	vpinsrw xmm0, xmm0, word ptr [r13 + 2*r10], 3
	vmovq qword ptr [r15 + 2*rsi], xmm0
	add rsi, 4
	cmp rdx, rsi
	jne .L10caa0
	jmp .L10cb16
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L10cb00:
	movzx esi, byte ptr [rbp + rdx - 4240]
	movzx esi, word ptr [r13 + 2*rsi]
	mov word ptr [r15 + 2*rdx], si
	inc rdx
.L10cb16:
	cmp rcx, rdx
	jne .L10cb00
	jmp .L10c8d3
.L10cb20:
	movzx ecx, word ptr [rdi + 78]
	imul ecx, eax
	shr ecx, 3
.L10cb2a:
	test ecx, ecx
	je .L10cbb4
	movzx esi, word ptr [rdi + 120]
	mov eax, ecx
	xor edx, edx
	xor r12d, r12d
	div esi
	mov qword ptr [rbp - 56], rax
	cmp ecx, esi
	jb .L10cbb7
	test edx, edx
	jne .L10cbb7
	mov eax, 4096
	xor edx, edx
	vpbroadcastd xmm5, dword ptr [rip + int_aedf68]
	xor r12d, r12d
	div ecx
	mov qword ptr [rbp - 104], rax
	mov edx, 64
	mov rcx, qword ptr [rbp - 56]
	lea eax, [8*rcx]
	mov r14d, ecx
	sub edx, eax
	mov eax, r14d
	vmovd xmm0, edx
	and eax, 12
	mov qword ptr [rbp - 64], rax
	lea eax, [rdx + 8*rax]
	mov dword ptr [rbp - 76], eax
	lea eax, [rcx - 1]
	mov qword ptr [rbp - 96], rdx
	vpbroadcastd xmm0, xmm0
	vpaddd xmm0, xmm0, xmmword ptr [rip + wav_block_ab70e0]
	vmovdqa xmmword ptr [rbp - 128], xmm0
	mov qword ptr [rbp - 88], rax
	vmovdqa xmmword ptr [rbp - 144], xmm5
	jmp .L10cbf6
.L10cbb4:
	xor r12d, r12d
.L10cbb7:
	mov rax, r12
	add rsp, 4200
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
.L10cbcf:
	lea rdx, [r13 + r13]
	mov rdi, r15
	xor esi, esi
	vzeroupper
	call qword ptr [rip + memset_ptr]
.L10cbe2:
	mov rdi, qword ptr [rbp - 48]
.L10cbe6:
	mov rax, qword ptr [rbp - 72]
	lea r15, [r15 + 2*r13]
	add r12, rax
	sub rbx, rax
	je .L10cbb7
.L10cbf6:
	mov r13, qword ptr [rbp - 104]
	lea rdx, [rbp - 4240]
	cmp rbx, r13
	cmovb r13, rbx
	mov rsi, r13
	vzeroupper
	call drwav_read_pcm_frames
	test rax, rax
	je .L10cbb7
	cmp rax, r13
	ja .L10d1ff
	mov rdi, qword ptr [rbp - 48]
	mov r13, rax
	vmovdqa xmm5, xmmword ptr [rbp - 144]
	vmovdqa xmm4, xmmword ptr [rip + wav_block_ab8240]
	vmovdqa ymm6, ymmword ptr [rip + wav_block_aeae60]
	movzx esi, word ptr [rdi + 120]
	imul r13, rsi
	mov rcx, r13
	imul rcx, r14
	cmp rcx, 4097
	jae .L10d1da
	mov rcx, qword ptr [rbp - 88]
	mov qword ptr [rbp - 72], rax
	cmp ecx, 3
	ja .L10ccf1
	lea rdx, [rip + jpt_10CC7B]
	movsxd rcx, dword ptr [rdx + 4*rcx]
	add rcx, rdx
	jmp rcx
	test rsi, rsi
	je .L10cbe6
	cmp r13, 8
	jae .L10cdfc
	xor eax, eax
	jmp .L10d0c9
	test rsi, rsi
	je .L10cbe6
	cmp r13, 4
	jae .L10cdde
	xor eax, eax
	jmp .L10cef8
	test rsi, rsi
	je .L10cbe6
	cmp r13, 4
	jae .L10cdeb
	xor eax, eax
	jmp .L10d0f9
	test rsi, rsi
	je .L10cbe6
	lea rdx, [r13 + r13]
	mov rdi, r15
	lea rsi, [rbp - 4240]
	vzeroupper
	call qword ptr [rip + memcpy_ptr]
	jmp .L10cbe2
.L10ccf1:
	cmp dword ptr [rbp - 56], 8
	ja .L10cbcf
	test rsi, rsi
	je .L10cbe6
	xor eax, eax
	mov rcx, r15
	lea rdx, [rbp - 4240]
	jmp .L10cd3a
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L10cd20:
	shr rsi, 48
	add rdx, r14
	inc rax
	mov word ptr [rcx], si
	add rcx, 2
	cmp rax, r13
	je .L10cbe6
.L10cd3a:
	cmp dword ptr [rbp - 56], 4
	jae .L10cd4b
	mov r8, qword ptr [rbp - 96]
	xor r11d, r11d
	xor esi, esi
	jmp .L10cdae
.L10cd4b:
	vmovdqa xmm1, xmmword ptr [rbp - 128]
	mov rsi, qword ptr [rbp - 64]
	vpxor xmm0, xmm0, xmm0
	xor r8d, r8d
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L10cd60:
	vpmovzxbq ymm2, dword ptr [rdx + r8]
	vpmovzxdq ymm3, xmm1
	add r8, 4
	vpaddd xmm1, xmm1, xmm5
	add rsi, -4
	vpsllvq ymm2, ymm2, ymm3
	vpor ymm0, ymm2, ymm0
	jne .L10cd60
	vextracti128 xmm1, ymm0, 1
	mov r9, qword ptr [rbp - 64]
	mov r8d, dword ptr [rbp - 76]
	vpor xmm0, xmm0, xmm1
	vpshufd xmm1, xmm0, 238
	vpor xmm0, xmm0, xmm1
	vmovq rsi, xmm0
	mov r11, r9
	cmp r9d, r14d
	je .L10cd20
.L10cdae:
	mov r9, r14
	sub r9, r11
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L10cdc0:
	movzx r10d, byte ptr [rdx + r11]
	inc r11
	shlx r10, r10, r8
	add r8d, 8
	or rsi, r10
	dec r9
	jne .L10cdc0
	jmp .L10cd20
.L10cdde:
	cmp r13, 16
	jae .L10ce0d
	xor eax, eax
	jmp .L10ceab
.L10cdeb:
	cmp r13, 32
	jae .L10cf29
	xor eax, eax
	jmp .L10cfd1
.L10cdfc:
	cmp r13, 64
	jae .L10d005
	xor eax, eax
	jmp .L10d08d
.L10ce0d:
	mov rax, r13
	lea rcx, [rbp - 4194]
	xor edx, edx
	and rax, -16
.L10ce1d:
	movzx esi, word ptr [rcx - 45]
	movzx r8d, word ptr [rcx - 21]
	vmovd xmm0, esi
	vpinsrw xmm0, xmm0, word ptr [rcx - 42], 1
	vmovd xmm1, r8d
	vpinsrw xmm1, xmm1, word ptr [rcx - 18], 1
	vpinsrw xmm0, xmm0, word ptr [rcx - 39], 2
	vpinsrw xmm1, xmm1, word ptr [rcx - 15], 2
	vpinsrw xmm0, xmm0, word ptr [rcx - 36], 3
	vpinsrw xmm1, xmm1, word ptr [rcx - 12], 3
	vpinsrw xmm0, xmm0, word ptr [rcx - 33], 4
	vpinsrw xmm1, xmm1, word ptr [rcx - 9], 4
	vpinsrw xmm0, xmm0, word ptr [rcx - 30], 5
	vpinsrw xmm1, xmm1, word ptr [rcx - 6], 5
	vpinsrw xmm0, xmm0, word ptr [rcx - 27], 6
	vpinsrw xmm1, xmm1, word ptr [rcx - 3], 6
	vpinsrw xmm0, xmm0, word ptr [rcx - 24], 7
	vpinsrw xmm1, xmm1, word ptr [rcx], 7
	add rcx, 48
	vmovdqu xmmword ptr [r15 + 2*rdx + 16], xmm1
	vmovdqu xmmword ptr [r15 + 2*rdx], xmm0
	add rdx, 16
	cmp rax, rdx
	jne .L10ce1d
	cmp r13, rax
	je .L10cbe6
	test r13b, 12
	je .L10cef8
.L10ceab:
	mov rcx, rax
	mov rax, r13
	lea rsi, [rbp - 4230]
	lea rdx, [rcx + 2*rcx]
	and rax, -4
	add rdx, rsi
.L10cec3:
	movzx esi, word ptr [rdx - 9]
	vmovd xmm0, esi
	vpinsrw xmm0, xmm0, word ptr [rdx - 6], 1
	vpinsrw xmm0, xmm0, word ptr [rdx - 3], 2
	vpinsrw xmm0, xmm0, word ptr [rdx], 3
	add rdx, 12
	vmovq qword ptr [r15 + 2*rcx], xmm0
	add rcx, 4
	cmp rax, rcx
	jne .L10cec3
	cmp r13, rax
	je .L10cbe6
.L10cef8:
	lea rcx, [rax + 2*rax]
	lea rdx, [rbp - 4239]
	add rcx, rdx
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L10cf10:
	movzx edx, word ptr [rcx]
	add rcx, 3
	mov word ptr [r15 + 2*rax], dx
	inc rax
	cmp r13, rax
	jne .L10cf10
	jmp .L10cbe6
.L10cf29:
	mov rax, r13
	xor ecx, ecx
	and rax, -32
.L10cf32:
	vmovdqu ymm1, ymmword ptr [rbp + 4*rcx - 4208]
	vmovdqu ymm0, ymmword ptr [rbp + 4*rcx - 4240]
	vmovdqu ymm2, ymmword ptr [rbp + 4*rcx - 4176]
	vmovdqu ymm3, ymmword ptr [rbp + 4*rcx - 4144]
	vpsrld ymm1, ymm1, 16
	vpsrld ymm0, ymm0, 16
	vpsrld ymm2, ymm2, 16
	vpsrld ymm3, ymm3, 16
	vextracti128 xmm5, ymm1, 1
	vextracti128 xmm4, ymm0, 1
	vextracti128 xmm6, ymm2, 1
	vpackusdw xmm1, xmm1, xmm5
	vextracti128 xmm5, ymm3, 1
	vpackusdw xmm0, xmm0, xmm4
	vpackusdw xmm2, xmm2, xmm6
	vpackusdw xmm3, xmm3, xmm5
	vmovdqu xmmword ptr [r15 + 2*rcx], xmm0
	vmovdqu xmmword ptr [r15 + 2*rcx + 16], xmm1
	vmovdqu xmmword ptr [r15 + 2*rcx + 32], xmm2
	vmovdqu xmmword ptr [r15 + 2*rcx + 48], xmm3
	add rcx, 32
	cmp rax, rcx
	jne .L10cf32
	cmp r13, rax
	je .L10cbe6
	test r13b, 28
	je .L10d0f9
.L10cfd1:
	vmovq xmm1, qword ptr [rip + block_ab8fc0]
	mov rcx, rax
	mov rax, r13
	and rax, -4
.L10cfe3:
	vmovdqa xmm0, xmmword ptr [rbp + 4*rcx - 4240]
	vpshufb xmm0, xmm0, xmm1
	vmovq qword ptr [r15 + 2*rcx], xmm0
	add rcx, 4
	cmp rax, rcx
	jne .L10cfe3
	jmp .L10d0f0
.L10d005:
	mov rax, r13
	xor ecx, ecx
	and rax, -64
.L10d00e:
	vpmovzxbw ymm0, xmmword ptr [rbp + rcx - 4240]
	vpmovzxbw ymm1, xmmword ptr [rbp + rcx - 4224]
	vpmovzxbw ymm2, xmmword ptr [rbp + rcx - 4208]
	vpmovzxbw ymm3, xmmword ptr [rbp + rcx - 4192]
	vpsllw ymm0, ymm0, 8
	vpsllw ymm1, ymm1, 8
	vpsllw ymm2, ymm2, 8
	vpsllw ymm3, ymm3, 8
	vpxor ymm0, ymm0, ymm6
	vpxor ymm1, ymm1, ymm6
	vpxor ymm2, ymm2, ymm6
	vpxor ymm3, ymm3, ymm6
	vmovdqu ymmword ptr [r15 + 2*rcx], ymm0
	vmovdqu ymmword ptr [r15 + 2*rcx + 32], ymm1
	vmovdqu ymmword ptr [r15 + 2*rcx + 64], ymm2
	vmovdqu ymmword ptr [r15 + 2*rcx + 96], ymm3
	add rcx, 64
	cmp rax, rcx
	jne .L10d00e
	cmp r13, rax
	je .L10cbe6
	test r13b, 56
	je .L10d0c9
.L10d08d:
	mov rcx, rax
	mov rax, r13
	and rax, -8
.L10d097:
	vpmovzxbw xmm0, qword ptr [rbp + rcx - 4240]
	vpsllw xmm0, xmm0, 8
	vpxor xmm0, xmm0, xmm4
	vmovdqu xmmword ptr [r15 + 2*rcx], xmm0
	add rcx, 8
	cmp rax, rcx
	jne .L10d097
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L10d0c0:
	cmp r13, rax
	je .L10cbe6
.L10d0c9:
	movzx ecx, byte ptr [rbp + rax - 4240]
	shl ecx, 8
	xor ecx, 32768
	mov word ptr [r15 + 2*rax], cx
	inc rax
	jmp .L10d0c0
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L10d0f0:
	cmp r13, rax
	je .L10cbe6
.L10d0f9:
	movzx ecx, word ptr [rbp + 4*rax - 4238]
	mov word ptr [r15 + 2*rax], cx
	inc rax
	jmp .L10d0f0
.L10d10b:
	lea rdi, [rip + aDrwavReadPcmFr_1]
	lea rsi, [rip + aToolsAirplayRx_0]
	lea rcx, [rip + a0]
	mov edx, 6994
	vzeroupper
	.byte 0x67,0xe8,0xc2,0x63,0xf6,0xff
	ud2
.L10d130:
	lea rdi, [rip + aDrwavReadPcmFr_1]
	lea rsi, [rip + aToolsAirplayRx_0]
	lea rcx, [rip + aFramesreadFram]
	mov edx, 6989
	.byte 0x67,0xe8,0xa0,0x63,0xf6,0xff
	ud2
.L10d152:
	lea rdi, [rip + aDrwavReadPcmFr_2]
	lea rsi, [rip + aToolsAirplayRx_0]
	lea rcx, [rip + a0]
	mov edx, 7044
	.byte 0x67,0xe8,0x7e,0x63,0xf6,0xff
	ud2
.L10d174:
	lea rdi, [rip + aDrwavReadPcmFr_3]
	lea rsi, [rip + aToolsAirplayRx_0]
	lea rcx, [rip + a0]
	mov edx, 7094
	.byte 0x67,0xe8,0x5c,0x63,0xf6,0xff
	ud2
.L10d196:
	lea rdi, [rip + aDrwavReadPcmFr_2]
	lea rsi, [rip + aToolsAirplayRx_0]
	lea rcx, [rip + aFramesreadFram]
	mov edx, 7039
	.byte 0x67,0xe8,0x3a,0x63,0xf6,0xff
	ud2
.L10d1b8:
	lea rdi, [rip + aDrwavReadPcmFr_3]
	lea rsi, [rip + aToolsAirplayRx_0]
	lea rcx, [rip + aFramesreadFram]
	mov edx, 7089
	.byte 0x67,0xe8,0x18,0x63,0xf6,0xff
	ud2
.L10d1da:
	lea rdi, [rip + aDrwavReadPcmFr_4]
	lea rsi, [rip + aToolsAirplayRx_0]
	lea rcx, [rip + a0]
	mov edx, 6944
	vzeroupper
	.byte 0x67,0xe8,0xf3,0x62,0xf6,0xff
	ud2
.L10d1ff:
	lea rdi, [rip + aDrwavReadPcmFr_4]
	lea rsi, [rip + aToolsAirplayRx_0]
	lea rcx, [rip + aFramesreadFram]
	mov edx, 6939
	.byte 0x67,0xe8,0xd1,0x62,0xf6,0xff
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
	.size drwav_read_pcm_frames_s16, . - drwav_read_pcm_frames_s16
.endif

// Compares two 16 byte GUIDs.
.ifndef FROM_C_drwav__guid_equal
	.section .text.drwav__guid_equal,"ax",@progbits
	.globl drwav__guid_equal
	.type drwav__guid_equal,@function
drwav__guid_equal:
	xor eax, eax
	movzx ecx, byte ptr [rdi]
	cmp cl, byte ptr [rsi]
	jne .L10d2db
	movzx ecx, byte ptr [rdi + 1]
	cmp cl, byte ptr [rsi + 1]
	jne .L10d2db
	movzx ecx, byte ptr [rdi + 2]
	cmp cl, byte ptr [rsi + 2]
	jne .L10d2db
	movzx ecx, byte ptr [rdi + 3]
	cmp cl, byte ptr [rsi + 3]
	jne .L10d2db
	movzx ecx, byte ptr [rdi + 4]
	cmp cl, byte ptr [rsi + 4]
	jne .L10d2db
	movzx ecx, byte ptr [rdi + 5]
	cmp cl, byte ptr [rsi + 5]
	jne .L10d2db
	movzx ecx, byte ptr [rdi + 6]
	cmp cl, byte ptr [rsi + 6]
	jne .L10d2db
	movzx ecx, byte ptr [rdi + 7]
	cmp cl, byte ptr [rsi + 7]
	jne .L10d2db
	movzx ecx, byte ptr [rdi + 8]
	cmp cl, byte ptr [rsi + 8]
	jne .L10d2db
	movzx ecx, byte ptr [rdi + 9]
	cmp cl, byte ptr [rsi + 9]
	jne .L10d2db
	movzx ecx, byte ptr [rdi + 10]
	cmp cl, byte ptr [rsi + 10]
	jne .L10d2db
	movzx ecx, byte ptr [rdi + 11]
	cmp cl, byte ptr [rsi + 11]
	jne .L10d2db
	movzx ecx, byte ptr [rdi + 12]
	cmp cl, byte ptr [rsi + 12]
	jne .L10d2db
	movzx ecx, byte ptr [rdi + 13]
	cmp cl, byte ptr [rsi + 13]
	jne .L10d2db
	movzx ecx, byte ptr [rdi + 14]
	cmp cl, byte ptr [rsi + 14]
	jne .L10d2db
	movzx ecx, byte ptr [rdi + 15]
	xor eax, eax
	cmp cl, byte ptr [rsi + 15]
	sete al
.L10d2db:
	ret
	int3
	int3
	int3
	int3
	.size drwav__guid_equal, . - drwav__guid_equal
.endif

// Reads the next chunk's id and size.
.ifndef FROM_C_drwav__read_chunk_header
	.section .text.drwav__read_chunk_header,"ax",@progbits
	.globl drwav__read_chunk_header
	.type drwav__read_chunk_header,@function
drwav__read_chunk_header:
	cmp edx, 4
	ja .L11ae0e
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov r14, r8
	mov rbx, rcx
	mov r13d, edx
	mov r12, rsi
	mov r15, rdi
	cmp edx, 2
	je .L11adb2
	mov edx, 4
	mov rdi, r12
	mov rsi, r14
	call r15
	mov rcx, rax
	mov eax, 4294967243
	cmp rcx, 4
	jne .L11ae2a
	lea rsi, [rbp - 44]
	mov edx, 4
	mov rdi, r12
	call r15
	mov rcx, rax
	mov eax, 4294967286
	cmp rcx, 4
	jne .L11ae2a
	cmp r13d, 4
	je .L11adab
	cmp r13d, 1
	jne .L11ae14
.L11adab:
	movbe eax, dword ptr [rbp - 44]
	jmp .L11ae17
.L11adb2:
	mov edx, 16
	mov rdi, r12
	mov rsi, r14
	call r15
	mov rcx, rax
	mov eax, 4294967243
	cmp rcx, 16
	jne .L11ae2a
	lea rsi, [rbp - 56]
	mov edx, 8
	mov rdi, r12
	call r15
	mov rcx, rax
	mov eax, 4294967286
	cmp rcx, 8
	jne .L11ae2a
	mov rcx, qword ptr [rbp - 56]
	mov qword ptr [r14 + 16], rcx
	cmp rcx, 23
	jbe .L11ae2a
	lea rax, [rcx - 24]
	and ecx, 7
	mov qword ptr [r14 + 16], rax
	mov dword ptr [r14 + 24], ecx
	add qword ptr [rbx], 24
	jmp .L11ae28
.L11ae0e:
	mov eax, 4294967286
	ret
.L11ae14:
	mov eax, dword ptr [rbp - 44]
.L11ae17:
	mov ecx, eax
	and eax, 1
	mov qword ptr [r14 + 16], rcx
	mov dword ptr [r14 + 24], eax
	add qword ptr [rbx], 8
.L11ae28:
	xor eax, eax
.L11ae2a:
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
	.size drwav__read_chunk_header, . - drwav__read_chunk_header
.endif

// Seeks forward in steps of at most 2 GB.
.ifndef FROM_C_drwav__seek_forward
	.section .text.drwav__seek_forward,"ax",@progbits
	.globl drwav__seek_forward
	.type drwav__seek_forward,@function
drwav__seek_forward:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov rax, rsi
	xor r15d, r15d
	mov rbx, rdx
	mov r14, rsi
	mov rcx, rdi
	shr rax, 31
	je .L11aec4
	mov rdi, rbx
	mov esi, 2147483647
	xor edx, edx
	mov r13, rcx
	call rcx
	test eax, eax
	je .L11aeb0
	mov r12d, 2147483648
	add r14, -2147483647
	mov r15d, 1
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L11ae90:
	cmp r14, r12
	jb .L11aec1
	mov rdi, rbx
	mov esi, 2147483647
	mov edx, 1
	call r13
	add r14, -2147483647
	test eax, eax
	jne .L11ae90
.L11aeb0:
	xor eax, eax
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L11aec1:
	mov rcx, r13
.L11aec4:
	mov rdi, rbx
	mov esi, r14d
	mov edx, r15d
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp rcx
	int3
	int3
	int3
	.size drwav__seek_forward, . - drwav__seek_forward
.endif

// Converts an 80 bit AIFF float to an integer.
.ifndef FROM_C_drwav__aiff_extended_to_s64
	.section .text.drwav__aiff_extended_to_s64,"ax",@progbits
	.globl drwav__aiff_extended_to_s64
	.type drwav__aiff_extended_to_s64,@function
drwav__aiff_extended_to_s64:
	movzx ecx, byte ptr [rdi]
	movzx esi, byte ptr [rdi + 1]
	movbe rax, qword ptr [rdi + 2]
	mov edx, ecx
	and edx, 127
	shl edx, 8
	or edx, esi
	jne .L11af01
	test rax, rax
	jne .L11af01
.L11aefe:
	xor eax, eax
	ret
.L11af01:
	shr ecx, 7
	cmp edx, 32767
	je .L11af17
	lea esi, [rdx - 16383]
	cmp esi, 63
	jb .L11af2c
.L11af17:
	movabs rdx, 9223372036854775807
	lea rax, [rdx + 1]
.L11af25:
	test ecx, ecx
	cmove rax, rdx
	ret
.L11af2c:
	test esi, esi
	je .L11aefe
	mov sil, 62
	sub sil, dl
	shrx rdx, rax, rsi
	mov rax, rdx
	neg rax
	jmp .L11af25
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
	.size drwav__aiff_extended_to_s64, . - drwav__aiff_extended_to_s64
.endif

// Handles one WAV metadata chunk.
.ifndef FROM_C_drwav__metadata_process_chunk
	.section .text.drwav__metadata_process_chunk,"ax",@progbits
	.globl drwav__metadata_process_chunk
	.type drwav__metadata_process_chunk,@function
drwav__metadata_process_chunk:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 344
	mov qword ptr [rbp - 48], 0
	movzx eax, byte ptr [rsi]
	add eax, -76
	cmp eax, 39
	ja .L11b267
	lea rcx, [rip + jpt_11AF89]
	movsxd rax, dword ptr [rcx + 4*rax]
	add rax, rcx
	jmp rax
	cmp byte ptr [rsi + 1], 73
	jne .L11b267
	cmp byte ptr [rsi + 2], 83
	jne .L11b267
	cmp byte ptr [rsi + 3], 84
	je .L11afc8
	jmp .L11b267
	cmp byte ptr [rsi + 1], 105
	jne .L11b267
	cmp byte ptr [rsi + 2], 115
	jne .L11b267
	cmp byte ptr [rsi + 3], 116
	jne .L11b267
.L11afc8:
	mov rax, qword ptr [rsi + 16]
	test rax, rax
	je .L11b279
	xor ebx, ebx
	mov qword ptr [rbp - 72], 0
	jmp .L11b2a1
	cmp byte ptr [rsi + 1], 99
	jne .L11b267
	cmp byte ptr [rsi + 2], 105
	jne .L11b267
	cmp byte ptr [rsi + 3], 100
	jne .L11b267
	cmp qword ptr [rsi + 16], 24
	jne .L11b279
	mov eax, dword ptr [rdi + 24]
	cmp eax, 1
	je .L11b7ce
	test eax, eax
	je .L11b262
	jmp .L11be21
	cmp byte ptr [rsi + 1], 109
	jne .L11b267
	cmp byte ptr [rsi + 2], 112
	jne .L11b267
	cmp byte ptr [rsi + 3], 108
	jne .L11b267
	cmp qword ptr [rsi + 16], 36
	jb .L11b279
	mov eax, dword ptr [rdi + 24]
	cmp eax, 1
	je .L11b8ac
	test eax, eax
	jne .L11be21
	mov rax, qword ptr [rdi + 16]
	mov rcx, rdi
	mov r14, rsi
	mov esi, 28
	mov edx, 1
	mov rbx, rcx
	mov rdi, rax
	call qword ptr [rcx + 8]
	test eax, eax
	je .L11bcac
	mov rax, qword ptr [rbx]
	test rax, rax
	je .L11bdda
	mov rdi, qword ptr [rbx + 16]
	lea rsi, [rbp - 384]
	mov edx, 4
	call rax
	lea r12, [rax + 28]
	mov qword ptr [rbp - 48], r12
	cmp rax, 4
	jne .L11b279
	mov rax, qword ptr [rbx]
	test rax, rax
	je .L11bdda
	mov rdi, qword ptr [rbx + 16]
	mov r15d, dword ptr [rbp - 384]
	lea rsi, [rbp - 384]
	mov edx, 4
	call rax
	add r12, rax
	mov qword ptr [rbp - 48], r12
	cmp rax, 4
	jne .L11b279
	mov rdx, qword ptr [r14 + 16]
	cmp rdx, 36
	jb .L11b279
	add rdx, -36
	movabs rax, -6148914691236517205
	mulx rax, rax, rax
	shr rax, 4
	cmp rax, r15
	jb .L11b279
	mov eax, dword ptr [rbp - 384]
	lea rcx, [8*r15]
	lea rcx, [rcx + 2*rcx]
	sub rdx, rcx
	cmp rdx, rax
	jb .L11b279
	inc dword ptr [rbx + 40]
	lea rcx, [r15 + 2*r15]
	mov rdx, qword ptr [rbx + 72]
	lea rax, [rax + 8*rcx]
	lea rax, [rdx + rax + 7]
	mov qword ptr [rbx + 72], rax
	jmp .L11b279
	cmp byte ptr [rsi + 1], 101
	jne .L11b267
	cmp byte ptr [rsi + 2], 120
	jne .L11b267
	cmp byte ptr [rsi + 3], 116
	jne .L11b267
	cmp qword ptr [rsi + 16], 602
	jb .L11b279
	cmp dword ptr [rdi + 24], 0
	mov r12, rsi
	je .L11bc14
	mov rbx, rdi
	call drwav__metadata_get_next_object
	mov rdx, qword ptr [r12 + 16]
	mov rdi, rbx
	mov rsi, rax
	call drwav__read_bext_to_metadata_obj
	mov qword ptr [rbp - 48], rax
	cmp rax, qword ptr [r12 + 16]
	jne .L11b279
	inc qword ptr [rbx + 64]
	jmp .L11b279
	cmp byte ptr [rsi + 1], 117
	jne .L11b267
	cmp byte ptr [rsi + 2], 101
	jne .L11b267
	cmp byte ptr [rsi + 3], 32
	jne .L11b267
	mov rax, qword ptr [rsi + 16]
	cmp rax, 4
	jb .L11b279
	cmp dword ptr [rdi + 24], 0
	je .L11bc5e
	mov rbx, rdi
	mov r14, rsi
	call drwav__metadata_get_next_object
	lea rcx, [rbp - 384]
	mov rdi, rbx
	mov rsi, r14
	mov rdx, rax
	mov r15, rbx
	mov rbx, r14
	call drwav__read_cue_to_metadata_obj
	cmp dword ptr [rbp - 384], 0
	mov qword ptr [rbp - 48], rax
	jne .L11b279
	cmp rax, qword ptr [rbx + 16]
	jne .L11b279
.L11b22f:
	inc qword ptr [r15 + 64]
	jmp .L11b279
	cmp byte ptr [rsi + 1], 110
	jne .L11b267
	cmp byte ptr [rsi + 2], 115
	jne .L11b267
	cmp byte ptr [rsi + 3], 116
	jne .L11b267
	cmp qword ptr [rsi + 16], 7
	jne .L11b279
	mov eax, dword ptr [rdi + 24]
	cmp eax, 1
	je .L11bb36
	test eax, eax
	jne .L11be21
.L11b262:
	inc dword ptr [rdi + 40]
	jmp .L11b279
.L11b267:
	mov rdx, qword ptr [rsi + 16]
	mov ecx, 1
	call drwav__metadata_process_unknown_chunk
	mov qword ptr [rbp - 48], rax
.L11b279:
	mov rax, qword ptr [rbp - 48]
.L11b27d:
	add rsp, 344
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L11b28f:
	mov eax, 3
.L11b294:
	mov qword ptr [rbp - 72], rax
.L11b298:
	mov rax, qword ptr [rsi + 16]
	cmp rbx, rax
	jae .L11b279
.L11b2a1:
	sub rax, rbx
	cmp rax, 4
	jb .L11b279
	mov rcx, qword ptr [rdi]
	test rcx, rcx
	je .L11bdda
	mov rax, qword ptr [rdi + 16]
	mov r15, rsi
	mov r13, rdi
	mov edx, 4
	lea rsi, [rbp - 384]
	mov rdi, rax
	call rcx
	add rbx, rax
	mov qword ptr [rbp - 48], rbx
	cmp rax, 4
	jne .L11b279
	movzx eax, byte ptr [rbp - 384]
	mov rdi, r13
	mov rsi, r15
	cmp eax, 73
	je .L11b316
	cmp eax, 97
	jne .L11b33b
	cmp byte ptr [rbp - 383], 100
	jne .L11b33b
	cmp byte ptr [rbp - 382], 116
	jne .L11b33b
	cmp byte ptr [rbp - 381], 108
	je .L11b28f
	jmp .L11b33b
.L11b316:
	cmp byte ptr [rbp - 383], 78
	jne .L11b33b
	cmp byte ptr [rbp - 382], 70
	jne .L11b33b
	cmp byte ptr [rbp - 381], 79
	jne .L11b33b
	mov eax, 2
	jmp .L11b294
.L11b33b:
	mov rax, qword ptr [rsi + 16]
	sub rax, rbx
	cmp rax, 4
	jb .L11b279
	mov edx, 4
	mov rdi, r13
	lea rsi, [rbp - 112]
	lea rcx, [rbp - 48]
	call drwav__metadata_parser_read
	cmp rax, 4
	jne .L11b279
	mov r12d, dword ptr [rbp - 112]
	mov rcx, qword ptr [r15 + 16]
	mov rbx, qword ptr [rbp - 48]
	mov rsi, r15
	mov r14d, r12d
	sub rcx, rbx
	and r14d, 1
	lea rax, [r14 + r12]
	cmp rax, rcx
	ja .L11b279
	movzx eax, byte ptr [rbp - 384]
	mov rdi, r13
	cmp eax, 73
	je .L11b4c7
	cmp eax, 110
	je .L11b425
	cmp eax, 108
	jne .L11b746
	movzx ecx, byte ptr [rbp - 383]
	movzx eax, byte ptr [rbp - 382]
	mov edx, ecx
	mov r8d, eax
	xor dl, 97
	xor r8b, 98
	or r8b, dl
	movzx edx, byte ptr [rbp - 381]
	mov r9d, edx
	xor r9b, 108
	or r9b, r8b
	je .L11b44c
	xor cl, 116
	xor al, 120
	xor dl, 116
	or al, cl
	or dl, al
	jne .L11b746
	cmp r12d, 20
	jb .L11b509
	cmp dword ptr [rdi + 24], 0
	je .L11b5eb
	mov qword ptr [rbp - 80], rdi
	call drwav__metadata_get_next_object
	mov rdi, qword ptr [rbp - 80]
	mov rsi, rax
	mov rdx, r12
	call drwav__read_list_labelled_cue_region_to_metadata_obj
	jmp .L11b4ac
.L11b425:
	cmp byte ptr [rbp - 383], 111
	jne .L11b746
	cmp byte ptr [rbp - 382], 116
	jne .L11b746
	cmp byte ptr [rbp - 381], 101
	jne .L11b746
.L11b44c:
	cmp r12d, 4
	jb .L11b509
	cmp dword ptr [rdi + 24], 0
	je .L11b56c
	mov qword ptr [rbp - 80], rdi
	call drwav__metadata_get_next_object
	vmovd xmm0, dword ptr [rbp - 384]
	movzx ecx, byte ptr [rbp - 381]
	mov rdi, qword ptr [rbp - 80]
	mov rsi, rax
	vpinsrb xmm0, xmm0, byte ptr [rbp - 382], 2
	vpinsrb xmm0, xmm0, ecx, 3
	xor ecx, ecx
	vmovd edx, xmm0
	cmp edx, 1818386796
	mov rdx, r12
	setne cl
	shl ecx, 6
	add ecx, 64
	call drwav__read_list_label_or_note_to_metadata_obj
.L11b4ac:
	cmp rax, r12
	jne .L11b759
	inc qword ptr [r13 + 64]
	mov rdi, r13
	add rbx, r12
	mov rsi, r15
	jmp .L11b795
.L11b4c7:
	movzx esi, byte ptr [rbp - 383]
	movzx r10d, byte ptr [rbp - 382]
	movzx edx, byte ptr [rbp - 381]
	mov eax, esi
	mov r8d, r10d
	mov r9d, edx
	xor al, 83
	xor r8b, 70
	xor r9b, 84
	or r8b, al
	or r9b, r8b
	jne .L11b510
	mov rsi, r12
	mov edx, 512
	call drwav__metadata_process_info_text_chunk
	jmp .L11b759
.L11b509:
	xor eax, eax
	jmp .L11b76f
.L11b510:
	mov r11d, esi
	mov r8d, r10d
	mov r9d, edx
	xor r11b, 67
	xor r8b, 79
	xor r9b, 80
	or r8b, r11b
	or r9b, r8b
	jne .L11b53f
	mov rsi, r12
	mov edx, 1024
	call drwav__metadata_process_info_text_chunk
	jmp .L11b759
.L11b53f:
	mov r8d, esi
	mov r9d, r10d
	mov ecx, edx
	xor r8b, 78
	xor r9b, 65
	xor cl, 77
	or r9b, r8b
	or cl, r9b
	jne .L11b584
	mov rsi, r12
	mov edx, 2048
	call drwav__metadata_process_info_text_chunk
	jmp .L11b759
.L11b56c:
	mov rax, -3
.L11b573:
	add rax, r12
	inc dword ptr [rdi + 40]
	add qword ptr [rdi + 72], rax
	xor eax, eax
	jmp .L11b76f
.L11b584:
	cmp dl, 84
	mov r9d, esi
	mov r8d, r10d
	sete cl
	xor r9b, 65
	xor r8b, 82
	or r9b, r8b
	sete r9b
	and cl, r9b
	cmp cl, 1
	jne .L11b5b9
	mov rsi, r12
	mov edx, 4096
	call drwav__metadata_process_info_text_chunk
	jmp .L11b759
.L11b5b9:
	cmp dl, 84
	mov ecx, r10d
	mov byte ptr [rbp - 64], r9b
	sete r9b
	xor cl, 77
	or cl, r11b
	sete cl
	and r9b, cl
	cmp r9b, 1
	jne .L11b5f7
	mov rsi, r12
	mov edx, 8192
	call drwav__metadata_process_info_text_chunk
	jmp .L11b759
.L11b5eb:
	mov rax, -19
	jmp .L11b573
.L11b5f7:
	mov byte ptr [rbp - 49], cl
	mov ecx, edx
	or r11b, r8b
	xor cl, 68
	or r11b, cl
	jne .L11b619
	mov rsi, r12
	mov edx, 16384
	call drwav__metadata_process_info_text_chunk
	jmp .L11b759
.L11b619:
	mov r9d, r10d
	mov r11d, ecx
	mov ecx, esi
	xor cl, 71
	xor r9b, 78
	or r9b, cl
	mov ecx, edx
	xor cl, 82
	or cl, r9b
	jne .L11b647
	mov rsi, r12
	mov edx, 32768
	call drwav__metadata_process_info_text_chunk
	jmp .L11b759
.L11b647:
	mov ecx, esi
	xor cl, 80
	or cl, r8b
	or cl, r11b
	jne .L11b666
	mov rsi, r12
	mov edx, 65536
	call drwav__metadata_process_info_text_chunk
	jmp .L11b759
.L11b666:
	mov ecx, esi
	mov edi, edx
	xor cl, 84
	xor dil, 75
	or cl, r8b
	or dil, cl
	jne .L11b68e
	mov rdi, r13
	mov rsi, r12
	mov edx, 131072
	call drwav__metadata_process_info_text_chunk
	jmp .L11b759
.L11b68e:
	movzx edi, byte ptr [rbp - 64]
	cmp dl, 76
	sete cl
	and dil, cl
	cmp dil, 1
	jne .L11b6b6
	mov rdi, r13
	mov rsi, r12
	mov edx, 262144
	call drwav__metadata_process_info_text_chunk
	jmp .L11b759
.L11b6b6:
	movzx edi, byte ptr [rbp - 49]
	cmp dl, 83
	sete cl
	and dil, cl
	cmp dil, 1
	jne .L11b6db
	mov rdi, r13
	mov rsi, r12
	mov edx, 524288
	call drwav__metadata_process_info_text_chunk
	jmp .L11b759
.L11b6db:
	mov ecx, esi
	mov edi, r10d
	mov r8d, edx
	xor cl, 75
	xor dil, 69
	xor r8b, 89
	or cl, dil
	or r8b, cl
	jne .L11b708
	mov rdi, r13
	mov rsi, r12
	mov edx, 1048576
	call drwav__metadata_process_info_text_chunk
	jmp .L11b759
.L11b708:
	xor sil, 77
	or sil, dil
	or sil, r11b
	jne .L11b726
	mov rdi, r13
	mov rsi, r12
	mov edx, 2097152
	call drwav__metadata_process_info_text_chunk
	jmp .L11b759
.L11b726:
	xor r10b, 66
	xor dl, 74
	mov rdi, r13
	or al, r10b
	or dl, al
	jne .L11b746
	mov rsi, r12
	mov edx, 4194304
	call drwav__metadata_process_info_text_chunk
	jmp .L11b759
.L11b746:
	lea rsi, [rbp - 384]
	mov rdx, r12
	mov rcx, qword ptr [rbp - 72]
	call drwav__metadata_process_unknown_chunk
.L11b759:
	add rbx, rax
	mov rsi, r15
	mov rdi, r13
	mov qword ptr [rbp - 48], rbx
	cmp rax, r12
	ja .L11bdff
.L11b76f:
	sub r12, rax
	jbe .L11b799
	mov rdi, qword ptr [rdi + 16]
	mov esi, r12d
	mov edx, 1
	call qword ptr [r13 + 8]
	test eax, eax
	je .L11b279
	mov rsi, r15
	mov rdi, r13
	add rbx, r12
.L11b795:
	mov qword ptr [rbp - 48], rbx
.L11b799:
	test r14, r14
	je .L11b298
	mov rdi, qword ptr [rdi + 16]
	mov esi, 1
	mov edx, 1
	call qword ptr [r13 + 8]
	test eax, eax
	je .L11b279
	inc rbx
	mov rsi, r15
	mov rdi, r13
	mov qword ptr [rbp - 48], rbx
	jmp .L11b298
.L11b7ce:
	mov rax, qword ptr [rdi + 64]
	mov ecx, dword ptr [rdi + 40]
	cmp rax, rcx
	jae .L11bbfb
	mov rbx, qword ptr [rdi + 32]
	imul r14, rax, 112
	vpxor xmm0, xmm0, xmm0
	mov r15, rsi
	lea rsi, [rbp - 384]
	mov edx, 24
	mov r12, rdi
	vmovdqu ymmword ptr [rbx + r14 + 80], ymm0
	vmovdqu ymmword ptr [rbx + r14 + 64], ymm0
	vmovdqu ymmword ptr [rbx + r14 + 32], ymm0
	vmovdqu ymmword ptr [rbx + r14], ymm0
	mov rax, qword ptr [rdi + 16]
	mov rdi, rax
	vzeroupper
	call qword ptr [r12]
	cmp dword ptr [r12 + 24], 1
	jne .L11be43
	mov rdi, r12
	mov rsi, r15
	cmp rax, 24
	jne .L11bbfd
	add rbx, r14
	mov dword ptr [rbx], 16
	mov eax, dword ptr [rbp - 384]
	mov dword ptr [rbx + 8], eax
	movzx eax, word ptr [rbp - 380]
	mov word ptr [rbx + 12], ax
	movzx eax, word ptr [rbp - 378]
	mov word ptr [rbx + 14], ax
	vmovss xmm0, dword ptr [rbp - 376]
	vmovss dword ptr [rbx + 16], xmm0
	mov eax, dword ptr [rbp - 372]
	mov dword ptr [rbx + 20], eax
	movzx eax, word ptr [rbp - 368]
	mov word ptr [rbx + 24], ax
	movzx eax, word ptr [rbp - 366]
	mov word ptr [rbx + 26], ax
	mov eax, 24
	vmovd xmm0, dword ptr [rbp - 364]
	vmovd dword ptr [rbx + 28], xmm0
	jmp .L11bbfd
.L11b8ac:
	mov rax, qword ptr [rdi + 64]
	mov ecx, dword ptr [rdi + 40]
	cmp rax, rcx
	jae .L11bca0
	imul r13, rax, 112
	mov r12, qword ptr [rdi + 32]
	vpxor xmm0, xmm0, xmm0
	mov qword ptr [rbp - 72], rsi
	vmovdqu ymmword ptr [r12 + r13 + 80], ymm0
	vmovdqu ymmword ptr [r12 + r13 + 64], ymm0
	vmovdqu ymmword ptr [r12 + r13 + 32], ymm0
	vmovdqu ymmword ptr [r12 + r13], ymm0
	mov rcx, qword ptr [rdi]
	test rcx, rcx
	je .L11bdda
	mov rax, qword ptr [rdi + 16]
	mov r15, rdi
	lea rsi, [rbp - 384]
	mov edx, 36
	mov rdi, rax
	vzeroupper
	call rcx
	cmp dword ptr [r15 + 24], 1
	jne .L11be87
	mov r14, rax
	cmp rax, 36
	mov rax, qword ptr [rbp - 72]
	jne .L11bca3
	mov rdx, qword ptr [rax + 16]
	mov r14d, 36
	cmp rdx, 36
	jb .L11bca3
	add rdx, -36
	movabs rax, -6148914691236517205
	mov esi, dword ptr [rbp - 356]
	mulx rax, rax, rax
	shr rax, 4
	cmp rax, rsi
	jb .L11bca3
	mov r8d, dword ptr [rbp - 352]
	lea rax, [8*rsi]
	lea rax, [rax + 2*rax]
	sub rdx, rax
	sub rdx, r8
	jb .L11bca3
	add r12, r13
	mov qword ptr [rbp - 64], rdx
	mov rcx, r15
	mov dword ptr [r12], 2
	mov edi, dword ptr [rbp - 384]
	mov dword ptr [r12 + 8], edi
	mov edi, dword ptr [rbp - 380]
	mov dword ptr [r12 + 12], edi
	mov edi, dword ptr [rbp - 376]
	mov dword ptr [r12 + 16], edi
	mov edi, dword ptr [rbp - 372]
	mov dword ptr [r12 + 20], edi
	mov edi, dword ptr [rbp - 368]
	mov dword ptr [r12 + 24], edi
	mov edi, dword ptr [rbp - 364]
	mov dword ptr [r12 + 28], edi
	mov edi, dword ptr [rbp - 360]
	mov dword ptr [r12 + 32], edi
	mov dword ptr [r12 + 36], esi
	mov dword ptr [r12 + 40], r8d
	mov rdx, qword ptr [r15 + 56]
	mov rsi, rdx
	and rsi, 7
	je .L11ba04
	sub rdx, rsi
	add rdx, 8
	mov qword ptr [rcx + 56], rdx
.L11ba04:
	mov esi, dword ptr [rcx + 40]
	add rax, rdx
	imul rsi, rsi, 112
	add rsi, qword ptr [rcx + 48]
	add rsi, qword ptr [rcx + 72]
	cmp rax, rsi
	ja .L11bea9
	mov qword ptr [rcx + 56], rax
	mov qword ptr [r12 + 48], rdx
	cmp dword ptr [r12 + 36], 0
	je .L11bac6
	xor r13d, r13d
	xor ebx, ebx
.L11ba39:
	mov rax, qword ptr [rcx]
	test rax, rax
	je .L11bdda
	mov rdi, qword ptr [rcx + 16]
	mov edx, 24
	lea rsi, [rbp - 112]
	call rax
	add r14, rax
	cmp rax, 24
	jne .L11bca3
	mov eax, dword ptr [rbp - 112]
	mov rcx, qword ptr [r12 + 48]
	inc rbx
	mov dword ptr [rcx + r13], eax
	mov eax, dword ptr [rbp - 108]
	mov rcx, qword ptr [r12 + 48]
	mov dword ptr [rcx + r13 + 4], eax
	mov eax, dword ptr [rbp - 104]
	mov rcx, qword ptr [r12 + 48]
	mov dword ptr [rcx + r13 + 8], eax
	mov eax, dword ptr [rbp - 100]
	mov rcx, qword ptr [r12 + 48]
	mov dword ptr [rcx + r13 + 12], eax
	mov eax, dword ptr [rbp - 96]
	mov rcx, qword ptr [r12 + 48]
	mov dword ptr [rcx + r13 + 16], eax
	mov eax, dword ptr [rbp - 92]
	mov rcx, qword ptr [r12 + 48]
	mov dword ptr [rcx + r13 + 20], eax
	add r13, 24
	mov rcx, r15
	mov eax, dword ptr [r12 + 36]
	cmp rbx, rax
	jb .L11ba39
.L11bac6:
	mov eax, dword ptr [r12 + 40]
	test rax, rax
	je .L11bd61
	mov edx, dword ptr [rcx + 40]
	mov rsi, qword ptr [rcx + 56]
	imul rdx, rdx, 112
	add rdx, qword ptr [rcx + 48]
	add rax, rsi
	add rdx, qword ptr [rcx + 72]
	cmp rax, rdx
	ja .L11bea9
	mov qword ptr [r15 + 56], rax
	mov qword ptr [r12 + 56], rsi
	test rsi, rsi
	je .L11becb
	mov rax, qword ptr [r15]
	test rax, rax
	je .L11bdda
	mov edx, dword ptr [r12 + 40]
	mov rdi, qword ptr [r15 + 16]
	call rax
	mov ecx, dword ptr [r12 + 40]
	add r14, rax
	cmp rax, rcx
	mov rax, qword ptr [rbp - 64]
	jne .L11bca3
	jmp .L11bd65
.L11bb36:
	mov rax, qword ptr [rdi + 64]
	mov ecx, dword ptr [rdi + 40]
	cmp rax, rcx
	jae .L11bbfb
	mov rbx, qword ptr [rdi + 32]
	imul r14, rax, 112
	vpxor xmm0, xmm0, xmm0
	mov r15, rsi
	lea rsi, [rbp - 384]
	mov edx, 7
	mov r12, rdi
	vmovdqu ymmword ptr [rbx + r14 + 80], ymm0
	vmovdqu ymmword ptr [rbx + r14 + 64], ymm0
	vmovdqu ymmword ptr [rbx + r14 + 32], ymm0
	vmovdqu ymmword ptr [rbx + r14], ymm0
	mov rax, qword ptr [rdi + 16]
	mov rdi, rax
	vzeroupper
	call qword ptr [r12]
	cmp dword ptr [r12 + 24], 1
	jne .L11be65
	mov rdi, r12
	mov rsi, r15
	cmp rax, 7
	jne .L11bbfd
	add rbx, r14
	mov dword ptr [rbx], 4
	movzx eax, byte ptr [rbp - 384]
	mov byte ptr [rbx + 8], al
	movzx eax, byte ptr [rbp - 383]
	mov byte ptr [rbx + 9], al
	movzx eax, byte ptr [rbp - 382]
	mov byte ptr [rbx + 10], al
	movzx eax, byte ptr [rbp - 381]
	mov byte ptr [rbx + 11], al
	movzx eax, byte ptr [rbp - 380]
	mov byte ptr [rbx + 12], al
	movzx eax, byte ptr [rbp - 379]
	mov byte ptr [rbx + 13], al
	movzx eax, byte ptr [rbp - 378]
	mov byte ptr [rbx + 14], al
	mov eax, 7
	jmp .L11bbfd
.L11bbfb:
	xor eax, eax
.L11bbfd:
	mov qword ptr [rbp - 48], rax
	cmp rax, qword ptr [rsi + 16]
	jne .L11b279
	inc qword ptr [rdi + 64]
	jmp .L11b279
.L11bc14:
	lea rsi, [rbp - 384]
	lea rcx, [rbp - 48]
	mov edx, 256
	mov byte ptr [rbp - 128], 0
	mov rbx, rdi
	call drwav__metadata_parser_read
	cmp rax, 256
	jne .L11b279
	cmp byte ptr [rbp - 384], 0
	je .L11bcb3
	lea rdi, [rbp - 383]
	call qword ptr [rip + strlen_ptr]
	mov r14, rax
	add r14, -533
	jmp .L11bcba
.L11bc5e:
	lea rdx, [rax - 4]
	movabs rcx, -6148914691236517205
	inc dword ptr [rdi + 40]
	mulx rcx, rcx, rcx
	mov rdx, qword ptr [rdi + 72]
	shr rcx, 4
	shl rcx, 3
	lea rcx, [rcx + 2*rcx]
	neg rcx
	lea rcx, [rax + rcx - 4]
	not rcx
	add rcx, rax
	lea rax, [rdx + rcx + 4]
	mov qword ptr [rdi + 72], rax
	jmp .L11b279
.L11bca0:
	xor r14d, r14d
.L11bca3:
	mov qword ptr [rbp - 48], r14
	jmp .L11b279
.L11bcac:
	xor eax, eax
	jmp .L11b27d
.L11bcb3:
	mov r14, -534
.L11bcba:
	lea rsi, [rbp - 384]
	lea rcx, [rbp - 48]
	mov edx, 32
	mov rdi, rbx
	mov byte ptr [rbp - 352], 0
	call drwav__metadata_parser_read
	cmp rax, 32
	jne .L11b279
	cmp byte ptr [rbp - 384], 0
	je .L11bd01
	lea rdi, [rbp - 383]
	call qword ptr [rip + strlen_ptr]
	mov r15, rax
	inc r15
	jmp .L11bd04
.L11bd01:
	xor r15d, r15d
.L11bd04:
	lea rsi, [rbp - 384]
	lea rcx, [rbp - 48]
	mov edx, 32
	mov rdi, rbx
	mov byte ptr [rbp - 352], 0
	call drwav__metadata_parser_read
	cmp rax, 32
	jne .L11b279
	cmp byte ptr [rbp - 384], 0
	je .L11bd48
	lea rdi, [rbp - 383]
	call qword ptr [rip + strlen_ptr]
	inc rax
	jmp .L11bd4a
.L11bd48:
	xor eax, eax
.L11bd4a:
	add r14, r15
	add r14, rax
	add r14, qword ptr [r12 + 16]
	add qword ptr [rbx + 72], r14
	inc dword ptr [rbx + 40]
	jmp .L11b279
.L11bd61:
	mov rax, qword ptr [rbp - 64]
.L11bd65:
	test rax, rax
	je .L11bdc3
	mov r12, qword ptr [rbp - 64]
	mov rbx, qword ptr [r15 + 8]
	mov r13, qword ptr [r15 + 16]
	mov rax, r12
	shr rax, 31
	je .L11bdaa
	mov r12, qword ptr [rbp - 64]
.L11bd83:
	mov rdi, r13
	mov esi, 2147483647
	mov edx, 1
	call rbx
	test eax, eax
	je .L11bca3
	add r12, -2147483647
	cmp r12, 2147483647
	ja .L11bd83
.L11bdaa:
	mov rdi, r13
	mov esi, r12d
	mov edx, 1
	call rbx
	test eax, eax
	je .L11bca3
	add r14, qword ptr [rbp - 64]
.L11bdc3:
	mov rax, qword ptr [rbp - 72]
	mov qword ptr [rbp - 48], r14
	cmp r14, qword ptr [rax + 16]
	jne .L11b279
	jmp .L11b22f
.L11bdda:
	lea rdi, [rip + aDrwavOnRead]
	lea rsi, [rip + aToolsAirplayRx_0]
	lea rcx, [rip + aOnreadVoid0]
	mov edx, 2065
	vzeroupper
	.byte 0x67,0xe8,0xf3,0x76,0xf5,0xff
	ud2
.L11bdff:
	lea rdi, [rip + aDrwavMetadataP]
	lea rsi, [rip + aToolsAirplayRx_0]
	lea rcx, [rip + aSubchunkbytesr]
	mov edx, 3106
	.byte 0x67,0xe8,0xd1,0x76,0xf5,0xff
	ud2
.L11be21:
	lea rdi, [rip + aDrwavMetadataG]
	lea rsi, [rip + aToolsAirplayRx_0]
	lea rcx, [rip + aPparserStageDr]
	mov edx, 2207
	.byte 0x67,0xe8,0xaf,0x76,0xf5,0xff
	ud2
.L11be43:
	lea rdi, [rip + aDrwavReadAcidT]
	lea rsi, [rip + aToolsAirplayRx_0]
	lea rcx, [rip + aPparserStageDr]
	mov edx, 2438
	.byte 0x67,0xe8,0x8d,0x76,0xf5,0xff
	ud2
.L11be65:
	lea rdi, [rip + aDrwavReadInstT]
	lea rsi, [rip + aToolsAirplayRx_0]
	lea rcx, [rip + aPparserStageDr]
	mov edx, 2411
	.byte 0x67,0xe8,0x6b,0x76,0xf5,0xff
	ud2
.L11be87:
	lea rdi, [rip + aDrwavReadSmplT]
	lea rsi, [rip + aToolsAirplayRx_0]
	lea rcx, [rip + aPparserStageDr]
	mov edx, 2270
	.byte 0x67,0xe8,0x49,0x76,0xf5,0xff
	ud2
.L11bea9:
	lea rdi, [rip + aDrwavMetadataG_0]
	lea rsi, [rip + aToolsAirplayRx_0]
	lea rcx, [rip + aPresultSizePpa]
	mov edx, 2158
	.byte 0x67,0xe8,0x27,0x76,0xf5,0xff
	ud2
.L11becb:
	lea rdi, [rip + aDrwavReadSmplT]
	lea rsi, [rip + aToolsAirplayRx_0]
	lea rcx, [rip + aPmetadataDataS]
	mov edx, 2321
	.byte 0x67,0xe8,0x05,0x76,0xf5,0xff
	ud2
	int3
	int3
	int3
	.size drwav__metadata_process_chunk, . - drwav__metadata_process_chunk
.endif

// Allocates the block that holds all metadata.
.ifndef FROM_C_drwav__metadata_alloc
	.section .text.drwav__metadata_alloc,"ax",@progbits
	.globl drwav__metadata_alloc
	.type drwav__metadata_alloc,@function
drwav__metadata_alloc:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov rax, qword ptr [rdi + 72]
	mov edx, dword ptr [rdi + 40]
	test rax, rax
	sete r8b
	test edx, edx
	sete r9b
	xor ecx, ecx
	test r8b, r9b
	jne .L11bf84
	mov ecx, edx
	imul rbx, rcx, 112
	mov ecx, 4294967292
	add rbx, rax
	je .L11bf84
	mov rax, qword ptr [rdi + 48]
	mov rcx, qword ptr [rsi]
	mov r14, rdi
	mov r15, rsi
	mov rdi, rax
	mov rsi, rcx
	call qword ptr [r15 + 24]
	mov rsi, qword ptr [r15]
	mov rdi, rbx
	call qword ptr [r15 + 8]
	mov ecx, 4294967292
	mov qword ptr [r14 + 48], rax
	mov qword ptr [r14 + 56], rax
	test rax, rax
	je .L11bf84
	mov ecx, dword ptr [r14 + 40]
	mov rsi, qword ptr [r14 + 72]
	mov rdx, r14
	imul rcx, rcx, 112
	add rcx, rax
	add rsi, rcx
	cmp rcx, rsi
	ja .L11bf91
	mov qword ptr [rdx + 56], rcx
	xor ecx, ecx
	mov qword ptr [rdx + 32], rax
	mov qword ptr [rdx + 64], 0
.L11bf84:
	mov eax, ecx
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
.L11bf91:
	lea rdi, [rip + aDrwavMetadataG_0]
	lea rsi, [rip + aToolsAirplayRx_0]
	lea rcx, [rip + aPresultSizePpa]
	mov edx, 2158
	.byte 0x67,0xe8,0x3f,0x75,0xf5,0xff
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
	.size drwav__metadata_alloc, . - drwav__metadata_alloc
.endif

// Reads through the callback and counts the bytes.
.ifndef FROM_C_drwav__metadata_parser_read
	.section .text.drwav__metadata_parser_read,"ax",@progbits
	.globl drwav__metadata_parser_read
	.type drwav__metadata_parser_read,@function
drwav__metadata_parser_read:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rax, qword ptr [rdi]
	test rcx, rcx
	je .L11bfe6
	test rax, rax
	je .L11bff2
	mov rdi, qword ptr [rdi + 16]
	mov rbx, rcx
	call rax
	add qword ptr [rbx], rax
	add rsp, 8
	pop rbx
	pop rbp
	ret
.L11bfe6:
	mov rdi, qword ptr [rdi + 16]
	add rsp, 8
	pop rbx
	pop rbp
	jmp rax
.L11bff2:
	lea rdi, [rip + aDrwavOnRead]
	lea rsi, [rip + aToolsAirplayRx_0]
	lea rcx, [rip + aOnreadVoid0]
	mov edx, 2065
	.byte 0x67,0xe8,0xde,0x74,0xf5,0xff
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
	.size drwav__metadata_parser_read, . - drwav__metadata_parser_read
.endif

// Returns the next cleared metadata record.
.ifndef FROM_C_drwav__metadata_get_next_object
	.section .text.drwav__metadata_get_next_object,"ax",@progbits
	.globl drwav__metadata_get_next_object
	.type drwav__metadata_get_next_object,@function
drwav__metadata_get_next_object:
	cmp dword ptr [rdi + 24], 1
	jne .L11c060
	mov rax, qword ptr [rdi + 64]
	mov ecx, dword ptr [rdi + 40]
	cmp rax, rcx
	jae .L11c05d
	imul rcx, rax, 112
	mov rdx, qword ptr [rdi + 32]
	vxorps xmm0, xmm0, xmm0
	lea rax, [rdx + rcx]
	vmovups ymmword ptr [rdx + rcx + 80], ymm0
	vmovups ymmword ptr [rdx + rcx + 64], ymm0
	vmovups ymmword ptr [rdx + rcx + 32], ymm0
	vmovups ymmword ptr [rdx + rcx], ymm0
	vzeroupper
	ret
.L11c05d:
	xor eax, eax
	ret
.L11c060:
	push rbp
	mov rbp, rsp
	lea rdi, [rip + aDrwavMetadataG]
	lea rsi, [rip + aToolsAirplayRx_0]
	lea rcx, [rip + aPparserStageDr]
	mov edx, 2207
	.byte 0x67,0xe8,0x6c,0x74,0xf5,0xff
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
	.size drwav__metadata_get_next_object, . - drwav__metadata_get_next_object
.endif

// Reads cue points into metadata.
.ifndef FROM_C_drwav__read_cue_to_metadata_obj
	.section .text.drwav__read_cue_to_metadata_obj,"ax",@progbits
	.globl drwav__read_cue_to_metadata_obj
	.type drwav__read_cue_to_metadata_obj,@function
drwav__read_cue_to_metadata_obj:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 56
	mov dword ptr [rcx], 4294967263
	test rdx, rdx
	je .L11c246
	mov rax, qword ptr [rdi]
	mov r14, rdi
	mov qword ptr [rbp - 88], rcx
	test rax, rax
	je .L11c25b
	mov rdi, qword ptr [r14 + 16]
	mov rbx, rdx
	mov r12, rsi
	lea rsi, [rbp - 44]
	mov edx, 4
	call rax
	cmp dword ptr [r14 + 24], 1
	jne .L11c27d
	mov r15, rax
	cmp rax, 4
	jne .L11c249
	mov dword ptr [rbx], 8
	movabs rcx, -6148914691236517205
	mov r15d, 4
	mov eax, dword ptr [rbp - 44]
	mov dword ptr [rbx + 8], eax
	mov rdx, qword ptr [r12 + 16]
	add rdx, -4
	mulx rcx, rcx, rcx
	shr rcx, 4
	cmp rcx, rax
	jne .L11c249
	shl rax, 3
	lea rcx, [rax + 2*rax]
	mov rax, qword ptr [r14 + 56]
	mov rdx, rax
	and rdx, 7
	je .L11c147
	sub rax, rdx
	add rax, 8
	mov qword ptr [r14 + 56], rax
.L11c147:
	mov edx, dword ptr [r14 + 40]
	add rcx, rax
	imul rdx, rdx, 112
	add rdx, qword ptr [r14 + 48]
	add rdx, qword ptr [r14 + 72]
	cmp rcx, rdx
	ja .L11c29f
	mov qword ptr [r14 + 56], rcx
	mov qword ptr [rbx + 16], rax
	test rax, rax
	je .L11c2c1
	cmp dword ptr [rbx + 8], 0
	je .L11c23a
	xor r13d, r13d
	xor r12d, r12d
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L11c190:
	mov rax, qword ptr [r14]
	test rax, rax
	je .L11c25b
	mov rdi, qword ptr [r14 + 16]
	mov edx, 24
	lea rsi, [rbp - 80]
	call rax
	add r15, rax
	cmp rax, 24
	jne .L11c249
	mov eax, dword ptr [rbp - 80]
	mov rcx, qword ptr [rbx + 16]
	inc r12
	mov dword ptr [rcx + r13], eax
	mov eax, dword ptr [rbp - 76]
	mov rcx, qword ptr [rbx + 16]
	mov dword ptr [rcx + r13 + 4], eax
	movzx eax, byte ptr [rbp - 72]
	mov rcx, qword ptr [rbx + 16]
	mov byte ptr [rcx + r13 + 8], al
	movzx eax, byte ptr [rbp - 71]
	mov rcx, qword ptr [rbx + 16]
	mov byte ptr [rcx + r13 + 9], al
	movzx eax, byte ptr [rbp - 70]
	mov rcx, qword ptr [rbx + 16]
	mov byte ptr [rcx + r13 + 10], al
	movzx eax, byte ptr [rbp - 69]
	mov rcx, qword ptr [rbx + 16]
	mov byte ptr [rcx + r13 + 11], al
	mov eax, dword ptr [rbp - 68]
	mov rcx, qword ptr [rbx + 16]
	mov dword ptr [rcx + r13 + 12], eax
	mov eax, dword ptr [rbp - 64]
	mov rcx, qword ptr [rbx + 16]
	mov dword ptr [rcx + r13 + 16], eax
	mov eax, dword ptr [rbp - 60]
	mov rcx, qword ptr [rbx + 16]
	mov dword ptr [rcx + r13 + 20], eax
	add r13, 24
	mov eax, dword ptr [rbx + 8]
	cmp r12, rax
	jb .L11c190
.L11c23a:
	mov rax, qword ptr [rbp - 88]
	mov dword ptr [rax], 0
	jmp .L11c249
.L11c246:
	xor r15d, r15d
.L11c249:
	mov rax, r15
	add rsp, 56
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L11c25b:
	lea rdi, [rip + aDrwavOnRead]
	lea rsi, [rip + aToolsAirplayRx_0]
	lea rcx, [rip + aOnreadVoid0]
	mov edx, 2065
	.byte 0x67,0xe8,0x75,0x72,0xf5,0xff
	ud2
.L11c27d:
	lea rdi, [rip + aDrwavReadCueTo]
	lea rsi, [rip + aToolsAirplayRx_0]
	lea rcx, [rip + aPparserStageDr]
	mov edx, 2356
	.byte 0x67,0xe8,0x53,0x72,0xf5,0xff
	ud2
.L11c29f:
	lea rdi, [rip + aDrwavMetadataG_0]
	lea rsi, [rip + aToolsAirplayRx_0]
	lea rcx, [rip + aPresultSizePpa]
	mov edx, 2158
	.byte 0x67,0xe8,0x31,0x72,0xf5,0xff
	ud2
.L11c2c1:
	lea rdi, [rip + aDrwavReadCueTo]
	lea rsi, [rip + aToolsAirplayRx_0]
	lea rcx, [rip + aPmetadataDataC]
	mov edx, 2368
	.byte 0x67,0xe8,0x0f,0x72,0xf5,0xff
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
	.size drwav__read_cue_to_metadata_obj, . - drwav__read_cue_to_metadata_obj
.endif

// Reads a broadcast extension chunk into metadata.
.ifndef FROM_C_drwav__read_bext_to_metadata_obj
	.section .text.drwav__read_bext_to_metadata_obj,"ax",@progbits
	.globl drwav__read_bext_to_metadata_obj
	.type drwav__read_bext_to_metadata_obj,@function
drwav__read_bext_to_metadata_obj:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 616
	test rsi, rsi
	je .L11c3c6
	mov r14, rdi
	mov rdi, qword ptr [rdi + 16]
	mov r15, rdx
	mov rbx, rsi
	lea rsi, [rbp - 656]
	mov edx, 602
	call qword ptr [r14]
	cmp dword ptr [r14 + 24], 1
	jne .L11c613
	cmp rax, 602
	jne .L11c5d9
	mov dword ptr [rbx], 32
	cmp byte ptr [rbp - 656], 0
	je .L11c3cd
	mov eax, 1
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L11c360:
	cmp byte ptr [rbp + rax - 656], 0
	lea r13, [rax + 1]
	je .L11c37c
	dec rax
	cmp rax, 255
	mov rax, r13
	jb .L11c360
.L11c37c:
	mov eax, dword ptr [r14 + 40]
	mov r12, qword ptr [r14 + 56]
	imul rcx, rax, 112
	add rcx, qword ptr [r14 + 48]
	lea rax, [r12 + r13]
	add rcx, qword ptr [r14 + 72]
	cmp rax, rcx
	ja .L11c5ee
	mov qword ptr [r14 + 56], rax
	test r12, r12
	je .L11c635
	lea rdx, [r13 - 1]
	lea rsi, [rbp - 656]
	mov rdi, r12
	call qword ptr [rip + memcpy_ptr]
	mov byte ptr [r12 + r13 - 1], 0
	jmp .L11c3d0
.L11c3c6:
	xor eax, eax
	jmp .L11c5d9
.L11c3cd:
	xor r12d, r12d
.L11c3d0:
	mov qword ptr [rbx + 8], r12
	cmp byte ptr [rbp - 400], 0
	je .L11c44a
	lea rsi, [rbp - 400]
	xor eax, eax
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L11c3f0:
	cmp byte ptr [rbp + rax - 399], 0
	lea r12, [rax + 1]
	je .L11c407
	cmp rax, 31
	mov rax, r12
	jb .L11c3f0
.L11c407:
	mov eax, dword ptr [r14 + 40]
	mov r13, qword ptr [r14 + 56]
	imul rcx, rax, 112
	add rcx, qword ptr [r14 + 48]
	lea rax, [r13 + r12 + 1]
	add rcx, qword ptr [r14 + 72]
	cmp rax, rcx
	ja .L11c5ee
	mov qword ptr [r14 + 56], rax
	test r13, r13
	je .L11c635
	mov rdi, r13
	mov rdx, r12
	call qword ptr [rip + memcpy_ptr]
	mov byte ptr [r13 + r12], 0
	jmp .L11c44d
.L11c44a:
	xor r13d, r13d
.L11c44d:
	mov qword ptr [rbx + 16], r13
	cmp byte ptr [rbp - 368], 0
	je .L11c4ca
	lea rsi, [rbp - 368]
	xor eax, eax
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L11c470:
	cmp byte ptr [rbp + rax - 367], 0
	lea r12, [rax + 1]
	je .L11c487
	cmp rax, 31
	mov rax, r12
	jb .L11c470
.L11c487:
	mov eax, dword ptr [r14 + 40]
	mov r13, qword ptr [r14 + 56]
	imul rcx, rax, 112
	add rcx, qword ptr [r14 + 48]
	lea rax, [r13 + r12 + 1]
	add rcx, qword ptr [r14 + 72]
	cmp rax, rcx
	ja .L11c5ee
	mov qword ptr [r14 + 56], rax
	test r13, r13
	je .L11c635
	mov rdi, r13
	mov rdx, r12
	call qword ptr [rip + memcpy_ptr]
	mov byte ptr [r13 + r12], 0
	jmp .L11c4cd
.L11c4ca:
	xor r13d, r13d
.L11c4cd:
	mov qword ptr [rbx + 24], r13
	mov rax, qword ptr [rbp - 336]
	mov qword ptr [rbx + 32], rax
	movzx eax, word ptr [rbp - 328]
	mov word ptr [rbx + 40], ax
	mov rax, qword ptr [rbp - 326]
	mov qword ptr [rbx + 42], rax
	mov rax, qword ptr [rbp - 318]
	mov qword ptr [rbx + 56], rax
	movzx eax, word ptr [rbp - 310]
	mov word ptr [rbx + 64], ax
	mov ecx, dword ptr [r14 + 40]
	mov rax, qword ptr [r14 + 56]
	imul rdx, rcx, 112
	add rdx, qword ptr [r14 + 48]
	lea rcx, [rax + 64]
	add rdx, qword ptr [r14 + 72]
	cmp rcx, rdx
	ja .L11c5ee
	mov qword ptr [r14 + 56], rcx
	mov qword ptr [rbx + 88], rax
	test rax, rax
	je .L11c54f
	vmovups ymm0, ymmword ptr [rbp - 308]
	vmovups ymm1, ymmword ptr [rbp - 276]
	vmovups ymmword ptr [rax + 32], ymm1
	vmovups ymmword ptr [rax], ymm0
.L11c54f:
	mov rax, qword ptr [rbp - 244]
	mov rdx, r15
	add rdx, -602
	mov qword ptr [rbx + 96], rax
	movzx eax, word ptr [rbp - 236]
	mov word ptr [rbx + 104], ax
	je .L11c5c5
	mov eax, dword ptr [r14 + 40]
	mov rsi, qword ptr [r14 + 56]
	imul rcx, rax, 112
	add rcx, qword ptr [r14 + 48]
	lea rax, [rsi + r15 - 601]
	add rcx, qword ptr [r14 + 72]
	cmp rax, rcx
	ja .L11c5ee
	mov qword ptr [r14 + 56], rax
	mov qword ptr [rbx + 72], rsi
	test rsi, rsi
	je .L11c657
	mov rdi, qword ptr [r14 + 16]
	vzeroupper
	call qword ptr [r14]
	mov dword ptr [rbx + 80], eax
	mov eax, eax
	mov rcx, qword ptr [rbx + 72]
	mov byte ptr [rcx + rax], 0
	mov eax, dword ptr [rbx + 80]
	add rax, 602
	jmp .L11c5d9
.L11c5c5:
	mov eax, 602
	mov qword ptr [rbx + 72], 0
	mov dword ptr [rbx + 80], 0
.L11c5d9:
	add rsp, 616
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
.L11c5ee:
	lea rdi, [rip + aDrwavMetadataG_0]
	lea rsi, [rip + aToolsAirplayRx_0]
	lea rcx, [rip + aPresultSizePpa]
	mov edx, 2158
	vzeroupper
	.byte 0x67,0xe8,0xdf,0x6e,0xf5,0xff
	ud2
.L11c613:
	lea rdi, [rip + aDrwavReadBextT]
	lea rsi, [rip + aToolsAirplayRx_0]
	lea rcx, [rip + aPparserStageDr]
	mov edx, 2626
	.byte 0x67,0xe8,0xbd,0x6e,0xf5,0xff
	ud2
.L11c635:
	lea rdi, [rip + aDrwavMetadataC]
	lea rsi, [rip + aToolsAirplayRx_0]
	lea rcx, [rip + aResultVoid0]
	mov edx, 2483
	.byte 0x67,0xe8,0x9b,0x6e,0xf5,0xff
	ud2
.L11c657:
	lea rdi, [rip + aDrwavReadBextT]
	lea rsi, [rip + aToolsAirplayRx_0]
	lea rcx, [rip + aPmetadataDataB]
	mov edx, 2669
	vzeroupper
	.byte 0x67,0xe8,0x76,0x6e,0xf5,0xff
	ud2
	int3
	int3
	int3
	int3
	.size drwav__read_bext_to_metadata_obj, . - drwav__read_bext_to_metadata_obj
.endif

// Reads a label or note entry.
.ifndef FROM_C_drwav__read_list_label_or_note_to_metadata_obj
	.section .text.drwav__read_list_label_or_note_to_metadata_obj,"ax",@progbits
	.globl drwav__read_list_label_or_note_to_metadata_obj
	.type drwav__read_list_label_or_note_to_metadata_obj,@function
drwav__read_list_label_or_note_to_metadata_obj:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 16
	test rsi, rsi
	je .L11c73c
	mov rax, qword ptr [rdi]
	mov r14, rdi
	test rax, rax
	je .L11c761
	mov rdi, qword ptr [r14 + 16]
	mov r15, rdx
	mov rbx, rsi
	lea rsi, [rbp - 36]
	mov edx, 4
	mov r12d, ecx
	call rax
	cmp dword ptr [r14 + 24], 1
	jne .L11c783
	cmp rax, 4
	jne .L11c754
	mov dword ptr [rbx], r12d
	add r15d, -4
	mov eax, dword ptr [rbp - 36]
	mov dword ptr [rbx + 8], eax
	mov qword ptr [rbx + 16], 0
	mov dword ptr [rbx + 12], 0
	je .L11c740
	mov eax, dword ptr [r14 + 40]
	mov edx, r15d
	mov r15, qword ptr [r14 + 56]
	imul rcx, rax, 112
	add rcx, qword ptr [r14 + 48]
	lea rax, [r15 + rdx + 1]
	add rcx, qword ptr [r14 + 72]
	cmp rax, rcx
	ja .L11c7a5
	mov qword ptr [r14 + 56], rax
	mov rsi, r15
	mov rdi, qword ptr [r14 + 16]
	call qword ptr [r14]
	mov byte ptr [r15 + rax], 0
	test rax, rax
	je .L11c747
	cmp byte ptr [r15 + rax - 1], 1
	mov ecx, eax
	sbb ecx, 0
	jmp .L11c749
.L11c73c:
	xor eax, eax
	jmp .L11c754
.L11c740:
	mov eax, 4
	jmp .L11c754
.L11c747:
	xor ecx, ecx
.L11c749:
	add rax, 4
	mov qword ptr [rbx + 16], r15
	mov dword ptr [rbx + 12], ecx
.L11c754:
	add rsp, 16
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
.L11c761:
	lea rdi, [rip + aDrwavOnRead]
	lea rsi, [rip + aToolsAirplayRx_0]
	lea rcx, [rip + aOnreadVoid0]
	mov edx, 2065
	.byte 0x67,0xe8,0x6f,0x6d,0xf5,0xff
	ud2
.L11c783:
	lea rdi, [rip + aDrwavReadListL]
	lea rsi, [rip + aToolsAirplayRx_0]
	lea rcx, [rip + aPparserStageDr]
	mov edx, 2726
	.byte 0x67,0xe8,0x4d,0x6d,0xf5,0xff
	ud2
.L11c7a5:
	lea rdi, [rip + aDrwavMetadataG_0]
	lea rsi, [rip + aToolsAirplayRx_0]
	lea rcx, [rip + aPresultSizePpa]
	mov edx, 2158
	.byte 0x67,0xe8,0x2b,0x6d,0xf5,0xff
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
	.size drwav__read_list_label_or_note_to_metadata_obj, . - drwav__read_list_label_or_note_to_metadata_obj
.endif

// Reads a labelled cue region entry.
.ifndef FROM_C_drwav__read_list_labelled_cue_region_to_metadata_obj
	.section .text.drwav__read_list_labelled_cue_region_to_metadata_obj,"ax",@progbits
	.globl drwav__read_list_labelled_cue_region_to_metadata_obj
	.type drwav__read_list_labelled_cue_region_to_metadata_obj,@function
drwav__read_list_labelled_cue_region_to_metadata_obj:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 24
	test rsi, rsi
	je .L11c89a
	mov rax, qword ptr [rdi]
	mov r14, rdi
	test rax, rax
	je .L11c8bd
	mov rdi, qword ptr [r14 + 16]
	mov r15, rdx
	mov rbx, rsi
	lea rsi, [rbp - 48]
	mov edx, 20
	call rax
	cmp dword ptr [r14 + 24], 1
	jne .L11c8df
	cmp rax, 20
	jne .L11c8b2
	mov dword ptr [rbx], 256
	add r15d, -20
	mov rax, qword ptr [rbp - 48]
	mov qword ptr [rbx + 8], rax
	mov eax, dword ptr [rbp - 40]
	mov dword ptr [rbx + 16], eax
	mov rax, qword ptr [rbp - 36]
	mov qword ptr [rbx + 20], rax
	mov qword ptr [rbx + 32], 0
	mov dword ptr [rbx + 28], 0
	je .L11c89e
	mov eax, dword ptr [r14 + 40]
	mov edx, r15d
	mov r15, qword ptr [r14 + 56]
	imul rcx, rax, 112
	add rcx, qword ptr [r14 + 48]
	lea rax, [r15 + rdx + 1]
	add rcx, qword ptr [r14 + 72]
	cmp rax, rcx
	ja .L11c901
	mov qword ptr [r14 + 56], rax
	mov rsi, r15
	mov rdi, qword ptr [r14 + 16]
	call qword ptr [r14]
	mov byte ptr [r15 + rax], 0
	test rax, rax
	je .L11c8a5
	cmp byte ptr [r15 + rax - 1], 1
	mov ecx, eax
	sbb ecx, 0
	jmp .L11c8a7
.L11c89a:
	xor eax, eax
	jmp .L11c8b2
.L11c89e:
	mov eax, 20
	jmp .L11c8b2
.L11c8a5:
	xor ecx, ecx
.L11c8a7:
	add rax, 20
	mov qword ptr [rbx + 32], r15
	mov dword ptr [rbx + 28], ecx
.L11c8b2:
	add rsp, 24
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
.L11c8bd:
	lea rdi, [rip + aDrwavOnRead]
	lea rsi, [rip + aToolsAirplayRx_0]
	lea rcx, [rip + aOnreadVoid0]
	mov edx, 2065
	.byte 0x67,0xe8,0x13,0x6c,0xf5,0xff
	ud2
.L11c8df:
	lea rdi, [rip + aDrwavReadListL_0]
	lea rsi, [rip + aToolsAirplayRx_0]
	lea rcx, [rip + aPparserStageDr]
	mov edx, 2750
	.byte 0x67,0xe8,0xf1,0x6b,0xf5,0xff
	ud2
.L11c901:
	lea rdi, [rip + aDrwavMetadataG_0]
	lea rsi, [rip + aToolsAirplayRx_0]
	lea rcx, [rip + aPresultSizePpa]
	mov edx, 2158
	.byte 0x67,0xe8,0xcf,0x6b,0xf5,0xff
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
	.size drwav__read_list_labelled_cue_region_to_metadata_obj, . - drwav__read_list_labelled_cue_region_to_metadata_obj
.endif

// Counts or stores one LIST INFO text entry.
.ifndef FROM_C_drwav__metadata_process_info_text_chunk
	.section .text.drwav__metadata_process_info_text_chunk,"ax",@progbits
	.globl drwav__metadata_process_info_text_chunk
	.type drwav__metadata_process_info_text_chunk,@function
drwav__metadata_process_info_text_chunk:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov eax, dword ptr [rdi + 24]
	cmp eax, 1
	je .L11c962
	test eax, eax
	jne .L11ca38
	inc dword ptr [rdi + 40]
	mov rax, qword ptr [rdi + 72]
	lea rax, [rsi + rax + 1]
	mov qword ptr [rdi + 72], rax
	xor eax, eax
	jmp .L11ca2c
.L11c962:
	mov rax, qword ptr [rdi + 64]
	mov ecx, dword ptr [rdi + 40]
	cmp rax, rcx
	jae .L11ca03
	mov r15, qword ptr [rdi + 32]
	imul rax, rax, 112
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [r15 + rax], ymm0
	vmovups ymmword ptr [r15 + rax + 80], ymm0
	vmovups ymmword ptr [r15 + rax + 64], ymm0
	vmovups ymmword ptr [r15 + rax + 32], ymm0
	mov dword ptr [r15 + rax], edx
	mov dword ptr [r15 + rax + 8], 0
	test rsi, rsi
	je .L11ca07
	mov ecx, dword ptr [rdi + 40]
	mov rbx, qword ptr [rdi + 56]
	imul rdx, rcx, 112
	add rdx, qword ptr [rdi + 48]
	lea rcx, [rbx + rsi + 1]
	add rdx, qword ptr [rdi + 72]
	cmp rcx, rdx
	ja .L11ca5a
	mov qword ptr [rdi + 56], rcx
	add r15, rax
	mov r14, rsi
	mov rcx, rdi
	mov rsi, rbx
	mov rax, qword ptr [rdi + 16]
	mov rdx, r14
	mov r12, rcx
	mov rdi, rax
	vzeroupper
	call qword ptr [rcx]
	mov byte ptr [rbx + rax], 0
	test rax, rax
	je .L11ca10
	cmp byte ptr [rbx + rax - 1], 1
	mov ecx, eax
	sbb ecx, 0
	jmp .L11ca12
.L11ca03:
	xor eax, eax
	jmp .L11ca2c
.L11ca07:
	xor eax, eax
	cmp rax, rsi
	je .L11ca25
	jmp .L11ca2c
.L11ca10:
	xor ecx, ecx
.L11ca12:
	mov rsi, r14
	mov rdi, r12
	mov qword ptr [r15 + 16], rbx
	mov dword ptr [r15 + 8], ecx
	cmp rax, rsi
	jne .L11ca2c
.L11ca25:
	inc qword ptr [rdi + 64]
	mov rax, rsi
.L11ca2c:
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
.L11ca38:
	lea rdi, [rip + aDrwavMetadataG]
	lea rsi, [rip + aToolsAirplayRx_0]
	lea rcx, [rip + aPparserStageDr]
	mov edx, 2207
	.byte 0x67,0xe8,0x98,0x6a,0xf5,0xff
	ud2
.L11ca5a:
	lea rdi, [rip + aDrwavMetadataG_0]
	lea rsi, [rip + aToolsAirplayRx_0]
	lea rcx, [rip + aPresultSizePpa]
	mov edx, 2158
	vzeroupper
	.byte 0x67,0xe8,0x73,0x6a,0xf5,0xff
	ud2
	int3
	.size drwav__metadata_process_info_text_chunk, . - drwav__metadata_process_info_text_chunk
.endif

// Counts or stores an unknown chunk.
.ifndef FROM_C_drwav__metadata_process_unknown_chunk
	.section .text.drwav__metadata_process_unknown_chunk,"ax",@progbits
	.globl drwav__metadata_process_unknown_chunk
	.type drwav__metadata_process_unknown_chunk,@function
drwav__metadata_process_unknown_chunk:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	test ecx, ecx
	je .L11cba9
	movzx eax, byte ptr [rsi]
	cmp eax, 102
	je .L11cab6
	cmp eax, 100
	jne .L11cae5
	cmp byte ptr [rsi + 1], 97
	jne .L11cae5
	cmp byte ptr [rsi + 2], 116
	jne .L11cae5
	cmp byte ptr [rsi + 3], 97
	jne .L11cae5
	jmp .L11cba9
.L11cab6:
	movzx eax, byte ptr [rsi + 1]
	cmp eax, 97
	je .L11cad5
	cmp eax, 109
	jne .L11cae5
	cmp byte ptr [rsi + 2], 116
	jne .L11cae5
	cmp byte ptr [rsi + 3], 32
	jne .L11cae5
	jmp .L11cba9
.L11cad5:
	cmp byte ptr [rsi + 2], 99
	jne .L11cae5
	cmp byte ptr [rsi + 3], 116
	je .L11cba9
.L11cae5:
	mov eax, dword ptr [rdi + 24]
	cmp eax, 1
	je .L11cb01
	test eax, eax
	jne .L11cbb6
	inc dword ptr [rdi + 40]
	add qword ptr [rdi + 72], rdx
	jmp .L11cba9
.L11cb01:
	mov rax, qword ptr [rdi + 64]
	mov r8d, dword ptr [rdi + 40]
	cmp rax, r8
	jae .L11cba9
	mov rbx, qword ptr [rdi + 32]
	imul r14, rax, 112
	vxorps xmm0, xmm0, xmm0
	mov r15, rdi
	vmovups ymmword ptr [rbx + r14], ymm0
	vmovups ymmword ptr [rbx + r14 + 80], ymm0
	vmovups ymmword ptr [rbx + r14 + 64], ymm0
	vmovups ymmword ptr [rbx + r14 + 32], ymm0
	mov dword ptr [rbx + r14], 1
	mov dword ptr [rbx + r14 + 12], ecx
	movzx eax, byte ptr [rsi]
	mov byte ptr [rbx + r14 + 8], al
	movzx eax, byte ptr [rsi + 1]
	mov byte ptr [rbx + r14 + 9], al
	movzx eax, byte ptr [rsi + 2]
	mov byte ptr [rbx + r14 + 10], al
	movzx eax, byte ptr [rsi + 3]
	mov rsi, rdx
	mov byte ptr [rbx + r14 + 11], al
	mov dword ptr [rbx + r14 + 16], edx
	mov edx, 1
	vzeroupper
	call drwav__metadata_get_memory
	mov qword ptr [rbx + r14 + 24], rax
	test rax, rax
	je .L11cbd8
	add rbx, r14
	mov rdi, qword ptr [r15 + 16]
	mov rsi, rax
	mov edx, dword ptr [rbx + 16]
	call qword ptr [r15]
	mov ecx, dword ptr [rbx + 16]
	cmp rax, rcx
	jne .L11cbab
	inc qword ptr [r15 + 64]
	jmp .L11cbab
.L11cba9:
	xor eax, eax
.L11cbab:
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
.L11cbb6:
	lea rdi, [rip + aDrwavMetadataG]
	lea rsi, [rip + aToolsAirplayRx_0]
	lea rcx, [rip + aPparserStageDr]
	mov edx, 2207
	.byte 0x67,0xe8,0x1a,0x69,0xf5,0xff
	ud2
.L11cbd8:
	lea rdi, [rip + aDrwavMetadataP_0]
	lea rsi, [rip + aToolsAirplayRx_0]
	lea rcx, [rip + aPmetadataDataU]
	mov edx, 2828
	.byte 0x67,0xe8,0xf8,0x68,0xf5,0xff
	ud2
	int3
	int3
	int3
	int3
	int3
	int3
	.size drwav__metadata_process_unknown_chunk, . - drwav__metadata_process_unknown_chunk
.endif

// Takes an aligned piece of the metadata block.
.ifndef FROM_C_drwav__metadata_get_memory
	.section .text.drwav__metadata_get_memory,"ax",@progbits
	.globl drwav__metadata_get_memory
	.type drwav__metadata_get_memory,@function
drwav__metadata_get_memory:
	mov rcx, qword ptr [rdi + 56]
	mov r8, rdx
	mov rax, rcx
	shr rax, 32
	je .L11cc46
	mov rax, rcx
	xor edx, edx
	div r8
	test rdx, rdx
	je .L11cc27
.L11cc1d:
	sub r8, rdx
	add rcx, r8
	mov qword ptr [rdi + 56], rcx
.L11cc27:
	mov eax, dword ptr [rdi + 40]
	add rsi, rcx
	imul rax, rax, 112
	add rax, qword ptr [rdi + 48]
	add rax, qword ptr [rdi + 72]
	cmp rsi, rax
	ja .L11cc54
	mov rax, rcx
	mov qword ptr [rdi + 56], rsi
	ret
.L11cc46:
	mov eax, ecx
	xor edx, edx
	div r8d
	test rdx, rdx
	jne .L11cc1d
	jmp .L11cc27
.L11cc54:
	push rbp
	mov rbp, rsp
	lea rdi, [rip + aDrwavMetadataG_0]
	lea rsi, [rip + aToolsAirplayRx_0]
	lea rcx, [rip + aPresultSizePpa]
	mov edx, 2158
	.byte 0x67,0xe8,0x78,0x68,0xf5,0xff
	ud2
	int3
	int3
	int3
	int3
	int3
	int3
	.size drwav__metadata_get_memory, . - drwav__metadata_get_memory
.endif

// File seek callback.
.ifndef FROM_C_drwav__on_seek_stdio
	.section .text.drwav__on_seek_stdio,"ax",@progbits
	.globl drwav__on_seek_stdio
	.type drwav__on_seek_stdio,@function
drwav__on_seek_stdio:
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
	.size drwav__on_seek_stdio, . - drwav__on_seek_stdio
.endif

// File position callback.
.ifndef FROM_C_drwav__on_tell_stdio
	.section .text.drwav__on_tell_stdio,"ax",@progbits
	.globl drwav__on_tell_stdio
	.type drwav__on_tell_stdio,@function
drwav__on_tell_stdio:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	test rdi, rdi
	je .L11cce1
	mov rbx, rsi
	test rsi, rsi
	je .L11cd03
	call qword ptr [rip + ftell_ptr]
	test rax, rax
	js .L11ccd8
	mov qword ptr [rbx], rax
	mov eax, 1
	jmp .L11ccda
.L11ccd8:
	xor eax, eax
.L11ccda:
	add rsp, 8
	pop rbx
	pop rbp
	ret
.L11cce1:
	lea rdi, [rip + aDrwavOnTellStd]
	lea rsi, [rip + aToolsAirplayRx_0]
	lea rcx, [rip + aPfilestdioVoid]
	mov edx, 5441
	.byte 0x67,0xe8,0xef,0x67,0xf5,0xff
	ud2
.L11cd03:
	lea rdi, [rip + aDrwavOnTellStd]
	lea rsi, [rip + aToolsAirplayRx_0]
	lea rcx, [rip + aPcursorVoid0]
	mov edx, 5442
	.byte 0x67,0xe8,0xcd,0x67,0xf5,0xff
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
	.size drwav__on_tell_stdio, . - drwav__on_tell_stdio
.endif
