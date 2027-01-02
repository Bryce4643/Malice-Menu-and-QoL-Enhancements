// The exact code of loader/online_crypto.c, function by function. Assembled, it is byte for byte what the original has.
	.include "loader/names.inc"
	.intel_syntax noprefix

// Converts a hex string into bytes.
.ifndef FROM_C_decode_hex_bytes
	.section .text.decode_hex_bytes,"ax",@progbits
	.globl decode_hex_bytes
	.type decode_hex_bytes,@function
decode_hex_bytes:
	movzx ecx, byte ptr [rsi]
	test cl, cl
	je .L3045c
	xor eax, eax
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L30410:
	movzx edx, byte ptr [rsi + 2*rax + 1]
	test dl, dl
	je .L3045c
	xor r8d, r8d
	cmp cl, 58
	mov r9d, edx
	setge r8b
	or r9b, 32
	lea r8d, [r8 + 8*r8]
	add r9b, -87
	add r8b, cl
	lea ecx, [rdx - 48]
	cmp dl, 58
	movzx edx, r9b
	movzx ecx, cl
	cmovl edx, ecx
	shl r8b, 4
	or r8b, dl
	mov byte ptr [rdi + rax], r8b
	movzx ecx, byte ptr [rsi + 2*rax + 2]
	inc rax
	test cl, cl
	jne .L30410
.L3045c:
	ret
	int3
	int3
	int3
	.size decode_hex_bytes, . - decode_hex_bytes
.endif

// Compares a byte buffer with the value of a hex string.
.ifndef FROM_C_matches_hex_bytes
	.section .text.matches_hex_bytes,"ax",@progbits
	.globl matches_hex_bytes
	.type matches_hex_bytes,@function
matches_hex_bytes:
	push rbp
	mov rbp, rsp
	sub rsp, 128
	movzx ecx, byte ptr [rsi]
	xor eax, eax
	test cl, cl
	je .L304cd
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L30480:
	movzx edx, byte ptr [rsi + 2*rax + 1]
	test dl, dl
	je .L304cd
	xor r8d, r8d
	cmp cl, 58
	mov r9d, edx
	setge r8b
	or r9b, 32
	lea r8d, [r8 + 8*r8]
	add r9b, -87
	add r8b, cl
	lea ecx, [rdx - 48]
	cmp dl, 58
	movzx edx, r9b
	movzx ecx, cl
	cmovl edx, ecx
	shl r8b, 4
	or r8b, dl
	mov byte ptr [rbp + rax - 128], r8b
	movzx ecx, byte ptr [rsi + 2*rax + 2]
	inc rax
	test cl, cl
	jne .L30480
.L304cd:
	movsxd rdx, eax
	lea rsi, [rbp - 128]
	call qword ptr [rip + memcmp_ptr]
	xor ecx, ecx
	test eax, eax
	sete cl
	mov eax, ecx
	add rsp, 128
	pop rbp
	ret
	int3
	int3
	int3
	int3
	.size matches_hex_bytes, . - matches_hex_bytes
.endif

// Computes an X25519 shared secret or public key.
.ifndef FROM_C_x25519_scalar_multiply
	.section .text.x25519_scalar_multiply,"ax",@progbits
	.globl x25519_scalar_multiply
	.type x25519_scalar_multiply,@function
x25519_scalar_multiply:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	and rsp, -32
	sub rsp, 1056
	vxorps xmm0, xmm0, xmm0
	mov qword ptr [rsp + 48], 0
	mov qword ptr [rsp + 96], 0
	mov qword ptr [rsp + 192], 0
	mov qword ptr [rsp + 760], rdi
	mov cl, 51
	xor r14d, r14d
	vmovups ymmword ptr [rsp + 16], ymm0
	vmovups ymmword ptr [rsp + 160], ymm0
	mov qword ptr [rsp + 16], 1
	vmovups ymmword ptr [rsp + 64], ymm0
	mov qword ptr [rsp + 160], 1
	vmovdqu ymm0, ymmword ptr [rsi]
	vmovdqu ymmword ptr [rsp + 304], ymm0
	and byte ptr [rsp + 304], -8
	movzx eax, byte ptr [rsp + 335]
	and al, 63
	or al, 64
	mov byte ptr [rsp + 335], al
	mov rsi, qword ptr [rdx]
	mov rdi, qword ptr [rdx + 8]
	mov rax, qword ptr [rdx + 16]
	mov rdx, qword ptr [rdx + 24]
	mov r9, rdi
	bzhi r8, rsi, rcx
	shr rsi, 51
	shr rdi, 38
	shl r9, 13
	mov qword ptr [rsp + 720], r8
	mov r8, rax
	shr rax, 25
	or r9, rsi
	shl r8, 26
	bzhi rsi, r9, rcx
	or r8, rdi
	mov qword ptr [rsp + 728], rsi
	bzhi rsi, r8, rcx
	mov qword ptr [rsp + 736], rsi
	mov esi, 13068
	bextr rsi, rdx, rsi
	shl rdx, 39
	or rdx, rax
	mov qword ptr [rsp + 144], rsi
	bzhi rax, rdx, rcx
	mov ecx, 254
	mov qword ptr [rsp + 744], rax
	mov qword ptr [rsp + 752], rsi
	mov rdx, qword ptr [rsp + 728]
	mov rax, qword ptr [rsp + 720]
	mov rsi, qword ptr [rsp + 736]
	mov qword ptr [rsp + 120], rdx
	mov rdx, qword ptr [rsp + 744]
	mov qword ptr [rsp + 112], rax
	mov qword ptr [rsp + 128], rsi
	mov qword ptr [rsp + 136], rdx
	.byte 0x0f,0x1f,0x40,0x00
.L30650:
	mov dword ptr [rsp + 712], ecx
	shr ecx, 3
	vmovdqu ymm1, ymmword ptr [rsp + 112]
	mov rax, r14
	vmovdqu ymm0, ymmword ptr [rsp + 16]
	mov rsi, qword ptr [rsp + 144]
	mov rbx, qword ptr [rsp + 48]
	mov r15, qword ptr [rsp + 96]
	movzx ecx, byte ptr [rsp + rcx + 304]
	mov edx, dword ptr [rsp + 712]
	and dl, 7
	mov r13, rsi
	shrx r14d, ecx, edx
	mov rdx, qword ptr [rsp + 192]
	xor r13, rbx
	and r14d, 1
	xor rax, r14
	neg rax
	vmovdqa ymmword ptr [rsp + 800], ymm1
	vpxor ymm1, ymm1, ymm0
	vmovq xmm2, rax
	mov r12, rdx
	and r13, rax
	xor r12, r15
	xor rbx, r13
	xor r13, rsi
	and r12, rax
	vpbroadcastq ymm2, xmm2
	xor r15, r12
	xor r12, rdx
	lea rcx, [r15 + rbx]
	vpand ymm1, ymm1, ymm2
	mov qword ptr [rsp + 288], rcx
	vpxor ymm0, ymm1, ymm0
	vmovdqa ymmword ptr [rsp + 768], ymm1
	vmovdqu ymm1, ymmword ptr [rsp + 160]
	vmovdqa ymmword ptr [rsp + 832], ymm0
	vmovq rax, xmm0
	vmovdqu ymmword ptr [rsp + 16], ymm0
	vpextrq r8, xmm0, 1
	vextracti128 xmm0, ymm0, 1
	vmovq rdx, xmm0
	vpextrq rsi, xmm0, 1
	vmovdqu ymm0, ymmword ptr [rsp + 64]
	vmovdqa ymmword ptr [rsp + 864], ymm1
	vpxor ymm1, ymm1, ymm0
	vpand ymm1, ymm1, ymm2
	vpxor ymm0, ymm1, ymm0
	vmovdqa ymmword ptr [rsp + 992], ymm1
	vmovq rdi, xmm0
	vpextrq r10, xmm0, 1
	vmovdqa ymmword ptr [rsp + 960], ymm0
	vmovdqu ymmword ptr [rsp + 64], ymm0
	vextracti128 xmm0, ymm0, 1
	vmovq r9, xmm0
	add r10, r8
	vpextrq r8, xmm0, 1
	add rdi, rax
	add r9, rdx
	lea rdx, [rsp + 256]
	mov qword ptr [rsp + 256], rdi
	lea rdi, [rsp + 384]
	mov qword ptr [rsp + 264], r10
	add r8, rsi
	mov rsi, rdx
	mov qword ptr [rsp + 272], r9
	mov qword ptr [rsp + 280], r8
	vzeroupper
	call fe25519_multiply
	vmovdqa ymm0, ymmword ptr [rsp + 832]
	vmovdqa ymm1, ymmword ptr [rip + online_crypto_block_aec840]
	movabs rax, 9007199254740988
	lea rdi, [rsp + 336]
	vpsubq ymm0, ymm0, ymmword ptr [rsp + 960]
	add rbx, rax
	sub rbx, r15
	lea r15, [rsp + 672]
	mov rsi, r15
	mov rdx, r15
	vpaddq ymm0, ymm0, ymm1
	vmovdqu ymmword ptr [rsp + 672], ymm0
	mov qword ptr [rsp + 704], rbx
	vzeroupper
	call fe25519_multiply
	vmovdqu ymm0, ymmword ptr [rsp + 384]
	vmovdqa ymm3, ymmword ptr [rip + online_crypto_block_aec840]
	vmovdqa ymm1, ymmword ptr [rsp + 992]
	mov rbx, qword ptr [rsp + 416]
	movabs rcx, 9007199254740988
	lea rdi, [rsp + 480]
	lea rsi, [rsp + 528]
	lea rdx, [rsp + 256]
	vpxor ymm1, ymm1, ymmword ptr [rsp + 864]
	lea rax, [rbx + rcx]
	sub rax, qword ptr [rsp + 368]
	vmovdqa ymmword ptr [rsp + 832], ymm0
	vpsubq ymm0, ymm0, ymmword ptr [rsp + 336]
	vmovdqu ymmword ptr [rsp + 160], ymm1
	vpaddq ymm0, ymm0, ymm3
	vmovdqu ymmword ptr [rsp + 624], ymm0
	vmovdqa ymm0, ymmword ptr [rsp + 768]
	mov qword ptr [rsp + 656], rax
	lea rax, [r12 + r13]
	add r13, rcx
	vpxor ymm0, ymm0, ymmword ptr [rsp + 800]
	sub r13, r12
	vpaddq ymm2, ymm1, ymm0
	vmovdqu ymmword ptr [rsp + 112], ymm0
	vpsubq ymm0, ymm0, ymm1
	vpaddq ymm0, ymm0, ymm3
	vmovdqu ymmword ptr [rsp + 576], ymm2
	mov qword ptr [rsp + 608], rax
	vmovdqu ymmword ptr [rsp + 528], ymm0
	mov qword ptr [rsp + 560], r13
	vzeroupper
	call fe25519_multiply
	lea rdi, [rsp + 432]
	lea rsi, [rsp + 576]
	mov rdx, r15
	call fe25519_multiply
	vmovdqu ymm1, ymmword ptr [rsp + 480]
	vmovdqu ymm0, ymmword ptr [rsp + 432]
	mov r15, qword ptr [rsp + 512]
	mov r12, qword ptr [rsp + 464]
	lea r13, [rsp + 208]
	lea rdi, [rsp + 112]
	mov rsi, r13
	mov rdx, r13
	lea rax, [r12 + r15]
	mov qword ptr [rsp + 240], rax
	vmovdqa ymmword ptr [rsp + 800], ymm0
	vpaddq ymm0, ymm0, ymm1
	vmovdqa ymmword ptr [rsp + 768], ymm1
	vmovdqu ymmword ptr [rsp + 208], ymm0
	vzeroupper
	call fe25519_multiply
	vmovdqa ymm0, ymmword ptr [rsp + 768]
	movabs rax, 9007199254740988
	mov rdi, r13
	mov rsi, r13
	mov rdx, r13
	vpsubq ymm0, ymm0, ymmword ptr [rsp + 800]
	add r15, rax
	vpaddq ymm0, ymm0, ymmword ptr [rip + online_crypto_block_aec840]
	sub r15, r12
	vmovdqu ymmword ptr [rsp + 208], ymm0
	mov qword ptr [rsp + 240], r15
	vzeroupper
	call fe25519_multiply
	lea rdi, [rsp + 160]
	lea rsi, [rsp + 720]
	mov rdx, r13
	call fe25519_multiply
	lea rdi, [rsp + 16]
	lea rsi, [rsp + 384]
	lea rdx, [rsp + 336]
	call fe25519_multiply
	lea r15, [rsp + 624]
	mov rdi, r13
	lea rsi, [rip + online_crypto_data_b02af0]
	mov rdx, r15
	call fe25519_multiply
	vmovdqa ymm0, ymmword ptr [rsp + 832]
	lea rdi, [rsp + 64]
	mov rsi, r15
	mov rdx, r13
	vpaddq ymm0, ymm0, ymmword ptr [rsp + 208]
	vmovdqu ymmword ptr [rsp + 208], ymm0
	add qword ptr [rsp + 240], rbx
	vzeroupper
	call fe25519_multiply
	mov ecx, dword ptr [rsp + 712]
	add ecx, -1
	jb .L30650
	vmovdqu ymm0, ymmword ptr [rsp + 16]
	vmovdqu ymm1, ymmword ptr [rsp + 112]
	neg r14
	mov r15d, 253
	lea rbx, [rsp + 912]
	vmovq xmm3, r14
	vpbroadcastq ymm3, xmm3
	vpxor ymm2, ymm1, ymm0
	vpand ymm2, ymm2, ymm3
	vpxor ymm0, ymm2, ymm0
	vmovdqu ymmword ptr [rsp + 16], ymm0
	vpxor ymm0, ymm2, ymm1
	vmovdqu ymm1, ymmword ptr [rsp + 160]
	vmovdqu ymmword ptr [rsp + 112], ymm0
	vmovdqu ymm0, ymmword ptr [rsp + 64]
	mov rax, qword ptr [rsp + 48]
	mov rcx, qword ptr [rsp + 144]
	mov rdx, rcx
	xor rdx, rax
	and rdx, r14
	vpxor ymm2, ymm1, ymm0
	xor rax, rdx
	xor rdx, rcx
	vpand ymm2, ymm2, ymm3
	mov qword ptr [rsp + 48], rax
	mov qword ptr [rsp + 144], rdx
	vpxor ymm0, ymm2, ymm0
	vmovdqu ymmword ptr [rsp + 64], ymm0
	vpxor ymm0, ymm2, ymm1
	vmovdqu ymmword ptr [rsp + 160], ymm0
	mov rax, qword ptr [rsp + 96]
	mov rcx, qword ptr [rsp + 192]
	mov rdx, rcx
	xor rdx, rax
	and rdx, r14
	lea r14, [rsp + 64]
	xor rax, rdx
	xor rdx, rcx
	mov qword ptr [rsp + 96], rax
	mov qword ptr [rsp + 192], rdx
	mov qword ptr [rsp + 944], rax
	vmovups ymm0, ymmword ptr [rsp + 64]
	vmovups ymmword ptr [rsp + 912], ymm0
	jmp .L30b46
	nop dword ptr [rax]
.L30b40:
	add r15d, -1
	jae .L30b73
.L30b46:
	mov rdi, rbx
	mov rsi, rbx
	mov rdx, rbx
	vzeroupper
	call fe25519_multiply
	cmp r15d, 2
	je .L30b40
	cmp r15d, 4
	je .L30b40
	mov rdi, rbx
	mov rsi, rbx
	mov rdx, r14
	call fe25519_multiply
	jmp .L30b40
.L30b73:
	vmovups ymm0, ymmword ptr [rsp + 912]
	mov rax, qword ptr [rsp + 944]
	lea rdi, [rsp + 16]
	lea rdx, [rsp + 64]
	mov rsi, rdi
	mov qword ptr [rsp + 96], rax
	vmovups ymmword ptr [rsp + 64], ymm0
	vzeroupper
	call fe25519_multiply
	mov rsi, qword ptr [rsp + 16]
	mov al, 51
	movabs r15, 9223372036854771712
	bzhi rdx, rsi, rax
	shr rsi, 51
	add rsi, qword ptr [rsp + 24]
	bzhi rcx, rsi, rax
	shr rsi, 51
	add rsi, qword ptr [rsp + 32]
	mov r8, rsi
	bzhi rdi, rsi, rax
	shr r8, 51
	add r8, qword ptr [rsp + 40]
	bzhi rsi, r8, rax
	shr r8, 51
	add r8, qword ptr [rsp + 48]
	bzhi r9, r8, rax
	shr r8, 51
	lea r10, [r8 + 8*r8]
	lea r8, [r8 + 2*r10]
	add r8, rdx
	bzhi rdx, r8, rax
	shr r8, 51
	add r8, rcx
	bzhi rcx, r8, rax
	shr r8, 51
	add r8, rdi
	bzhi rdi, r8, rax
	shr r8, 51
	add r8, rsi
	bzhi r10, r8, rax
	shr r8, 51
	add r8, r9
	bzhi r9, r8, rax
	shr r8, 51
	lea rsi, [r8 + 8*r8]
	lea rsi, [r8 + 2*rsi]
	add rsi, rdx
	bzhi r8, rsi, rax
	shr rsi, 51
	add rsi, rcx
	bzhi rcx, rsi, rax
	shr rsi, 51
	add rsi, rdi
	bzhi rdx, rsi, rax
	shr rsi, 51
	add rsi, r10
	bzhi r11, rsi, rax
	shr rsi, 51
	add rsi, r9
	mov rdi, rsi
	bzhi r10, rsi, rax
	shr rdi, 51
	lea r9, [rdi + 8*rdi]
	lea rdi, [rdi + 2*r9]
	lea r9, [rdi + r8]
	lea rdi, [r8 + rdi + 19]
	shr rdi, 51
	add rdi, rcx
	shr rdi, 51
	add rdi, rdx
	shr rdi, 51
	add rdi, r11
	shr rdi, 51
	add rdi, r10
	shr rdi, 51
	lea r8, [rdi + 8*rdi]
	lea r10, [rdi + 2*r8]
	add r10, r9
	mov r14, r10
	bzhi r12, r10, rax
	mov r8, r10
	mov qword ptr [rsp + 800], r10
	mov qword ptr [rsp + 768], r10
	mov qword ptr [rsp + 864], r10
	shr r14, 51
	shr r8, 16
	add r14, rcx
	mov rbx, r14
	mov rdi, r14
	shr rbx, 51
	shl rdi, 51
	add rbx, rdx
	or r12, rdi
	shr rdi, 56
	mov r9, rbx
	mov rdx, rbx
	shr r9, 51
	shl rdx, 38
	add r9, r11
	mov r11, r10
	mov rcx, r9
	mov r13, r9
	shr r11, 32
	shr rcx, 51
	shr r13, 39
	add rcx, rsi
	mov qword ptr [rsp + 712], r13
	and r13d, 4095
	mov rsi, rbx
	mov rax, rcx
	mov qword ptr [rsp + 832], rcx
	shr rsi, 26
	shl rax, 12
	and r15, rax
	mov al, 38
	or r13, r15
	shr r15, 56
	or r10d, r15d
	mov r15, r14
	shr r15, 13
	bzhi rcx, r15, rax
	mov rax, qword ptr [rsp + 760]
	or r15d, r10d
	mov r10, r9
	shr r9, 7
	or r15d, esi
	and esi, 33554431
	shl r10, 25
	or rcx, rdx
	or rsi, r10
	mov qword ptr [rax], r12
	mov qword ptr [rax + 8], rcx
	mov qword ptr [rax + 16], rsi
	mov qword ptr [rax + 24], r13
	mov rax, qword ptr [rsp + 800]
	shr r12, 48
	shr rcx, 32
	shr rsi, 24
	shr r13, 8
	or r9d, esi
	shr rax, 8
	or eax, r8d
	mov r8, rax
	mov rax, qword ptr [rsp + 768]
	shr rax, 24
	or r11d, eax
	mov rax, qword ptr [rsp + 864]
	or r11d, r8d
	mov r8, rdx
	shr r8, 48
	shr rax, 40
	or eax, r11d
	mov r11, r14
	or edi, eax
	shr r11, 21
	mov rax, r10
	or edi, r12d
	mov r12, r14
	shr r14, 37
	shr rax, 40
	shr r12, 29
	or r12d, r11d
	or r14d, r12d
	or r14d, edi
	mov rdi, rdx
	shr rdx, 56
	shr rdi, 40
	or ecx, r14d
	or r8d, edi
	or edx, r8d
	or edx, ecx
	mov rcx, rbx
	shr rbx, 42
	shr rcx, 34
	or ebx, ecx
	mov rcx, r10
	shr r10, 56
	or ebx, edx
	mov rdx, qword ptr [rsp + 832]
	shr rcx, 48
	or ecx, eax
	or r9d, ebx
	or r10d, ecx
	or r10d, r9d
	mov rax, rdx
	mov rcx, rdx
	or r13d, r10d
	shr rax, 4
	shr rcx, 12
	or ecx, eax
	mov rax, rdx
	shr rax, 20
	or eax, ecx
	mov rcx, rdx
	shr rdx, 36
	shr rcx, 28
	or ecx, eax
	xor eax, eax
	or edx, ecx
	mov rcx, qword ptr [rsp + 712]
	mov byte ptr [rsp + 304], 0
	mov byte ptr [rsp + 305], 0
	mov byte ptr [rsp + 306], 0
	mov byte ptr [rsp + 307], 0
	mov byte ptr [rsp + 308], 0
	mov byte ptr [rsp + 309], 0
	mov byte ptr [rsp + 310], 0
	mov byte ptr [rsp + 311], 0
	mov byte ptr [rsp + 312], 0
	mov byte ptr [rsp + 313], 0
	mov byte ptr [rsp + 314], 0
	mov byte ptr [rsp + 315], 0
	mov byte ptr [rsp + 316], 0
	mov byte ptr [rsp + 317], 0
	mov byte ptr [rsp + 318], 0
	mov byte ptr [rsp + 319], 0
	mov byte ptr [rsp + 320], 0
	mov byte ptr [rsp + 321], 0
	mov byte ptr [rsp + 322], 0
	mov byte ptr [rsp + 323], 0
	mov byte ptr [rsp + 324], 0
	mov byte ptr [rsp + 325], 0
	mov byte ptr [rsp + 326], 0
	mov byte ptr [rsp + 327], 0
	mov byte ptr [rsp + 328], 0
	mov byte ptr [rsp + 329], 0
	mov byte ptr [rsp + 330], 0
	mov byte ptr [rsp + 331], 0
	mov byte ptr [rsp + 332], 0
	mov byte ptr [rsp + 333], 0
	mov byte ptr [rsp + 334], 0
	mov byte ptr [rsp + 335], 0
	mov byte ptr [rsp + 16], 0
	mov byte ptr [rsp + 17], 0
	mov byte ptr [rsp + 18], 0
	mov byte ptr [rsp + 19], 0
	mov byte ptr [rsp + 20], 0
	mov byte ptr [rsp + 21], 0
	mov byte ptr [rsp + 22], 0
	mov byte ptr [rsp + 23], 0
	mov byte ptr [rsp + 24], 0
	mov byte ptr [rsp + 25], 0
	mov byte ptr [rsp + 26], 0
	mov byte ptr [rsp + 27], 0
	mov byte ptr [rsp + 28], 0
	mov byte ptr [rsp + 29], 0
	mov byte ptr [rsp + 30], 0
	mov byte ptr [rsp + 31], 0
	mov byte ptr [rsp + 32], 0
	mov byte ptr [rsp + 33], 0
	mov byte ptr [rsp + 34], 0
	mov byte ptr [rsp + 35], 0
	mov byte ptr [rsp + 36], 0
	mov byte ptr [rsp + 37], 0
	mov byte ptr [rsp + 38], 0
	mov byte ptr [rsp + 39], 0
	mov byte ptr [rsp + 40], 0
	mov byte ptr [rsp + 41], 0
	mov byte ptr [rsp + 42], 0
	mov byte ptr [rsp + 43], 0
	mov byte ptr [rsp + 44], 0
	mov byte ptr [rsp + 45], 0
	mov byte ptr [rsp + 46], 0
	mov byte ptr [rsp + 47], 0
	mov byte ptr [rsp + 48], 0
	mov byte ptr [rsp + 49], 0
	mov byte ptr [rsp + 50], 0
	mov byte ptr [rsp + 51], 0
	mov byte ptr [rsp + 52], 0
	mov byte ptr [rsp + 53], 0
	mov byte ptr [rsp + 54], 0
	mov byte ptr [rsp + 55], 0
	mov byte ptr [rsp + 64], 0
	mov byte ptr [rsp + 65], 0
	mov byte ptr [rsp + 66], 0
	mov byte ptr [rsp + 67], 0
	mov byte ptr [rsp + 68], 0
	mov byte ptr [rsp + 69], 0
	mov byte ptr [rsp + 70], 0
	mov byte ptr [rsp + 71], 0
	mov byte ptr [rsp + 72], 0
	mov byte ptr [rsp + 73], 0
	mov byte ptr [rsp + 74], 0
	mov byte ptr [rsp + 75], 0
	mov byte ptr [rsp + 76], 0
	mov byte ptr [rsp + 77], 0
	mov byte ptr [rsp + 78], 0
	mov byte ptr [rsp + 79], 0
	mov byte ptr [rsp + 80], 0
	mov byte ptr [rsp + 81], 0
	mov byte ptr [rsp + 82], 0
	mov byte ptr [rsp + 83], 0
	mov byte ptr [rsp + 84], 0
	mov byte ptr [rsp + 85], 0
	mov byte ptr [rsp + 86], 0
	mov byte ptr [rsp + 87], 0
	mov byte ptr [rsp + 88], 0
	mov byte ptr [rsp + 89], 0
	mov byte ptr [rsp + 90], 0
	mov byte ptr [rsp + 91], 0
	mov byte ptr [rsp + 92], 0
	mov byte ptr [rsp + 93], 0
	mov byte ptr [rsp + 94], 0
	mov byte ptr [rsp + 95], 0
	mov byte ptr [rsp + 96], 0
	mov byte ptr [rsp + 97], 0
	mov byte ptr [rsp + 98], 0
	mov byte ptr [rsp + 99], 0
	mov byte ptr [rsp + 100], 0
	mov byte ptr [rsp + 101], 0
	mov byte ptr [rsp + 102], 0
	mov byte ptr [rsp + 103], 0
	mov byte ptr [rsp + 112], 0
	mov byte ptr [rsp + 113], 0
	mov byte ptr [rsp + 114], 0
	mov byte ptr [rsp + 115], 0
	mov byte ptr [rsp + 116], 0
	mov byte ptr [rsp + 117], 0
	mov byte ptr [rsp + 118], 0
	mov byte ptr [rsp + 119], 0
	mov byte ptr [rsp + 120], 0
	mov byte ptr [rsp + 121], 0
	mov byte ptr [rsp + 122], 0
	mov byte ptr [rsp + 123], 0
	mov byte ptr [rsp + 124], 0
	mov byte ptr [rsp + 125], 0
	mov byte ptr [rsp + 126], 0
	mov byte ptr [rsp + 127], 0
	mov byte ptr [rsp + 128], 0
	mov byte ptr [rsp + 129], 0
	mov byte ptr [rsp + 130], 0
	mov byte ptr [rsp + 131], 0
	mov byte ptr [rsp + 132], 0
	mov byte ptr [rsp + 133], 0
	mov byte ptr [rsp + 134], 0
	mov byte ptr [rsp + 135], 0
	mov byte ptr [rsp + 136], 0
	mov byte ptr [rsp + 137], 0
	mov byte ptr [rsp + 138], 0
	mov byte ptr [rsp + 139], 0
	mov byte ptr [rsp + 140], 0
	mov byte ptr [rsp + 141], 0
	mov byte ptr [rsp + 142], 0
	mov byte ptr [rsp + 143], 0
	mov byte ptr [rsp + 144], 0
	mov byte ptr [rsp + 145], 0
	mov byte ptr [rsp + 146], 0
	mov byte ptr [rsp + 147], 0
	mov byte ptr [rsp + 148], 0
	mov byte ptr [rsp + 149], 0
	mov byte ptr [rsp + 150], 0
	mov byte ptr [rsp + 151], 0
	mov byte ptr [rsp + 160], 0
	mov byte ptr [rsp + 161], 0
	mov byte ptr [rsp + 162], 0
	mov byte ptr [rsp + 163], 0
	mov byte ptr [rsp + 164], 0
	mov byte ptr [rsp + 165], 0
	mov byte ptr [rsp + 166], 0
	mov byte ptr [rsp + 167], 0
	mov byte ptr [rsp + 168], 0
	mov byte ptr [rsp + 169], 0
	mov byte ptr [rsp + 170], 0
	mov byte ptr [rsp + 171], 0
	mov byte ptr [rsp + 172], 0
	mov byte ptr [rsp + 173], 0
	mov byte ptr [rsp + 174], 0
	mov byte ptr [rsp + 175], 0
	mov byte ptr [rsp + 176], 0
	mov byte ptr [rsp + 177], 0
	mov byte ptr [rsp + 178], 0
	mov byte ptr [rsp + 179], 0
	mov byte ptr [rsp + 180], 0
	mov byte ptr [rsp + 181], 0
	mov byte ptr [rsp + 182], 0
	mov byte ptr [rsp + 183], 0
	mov byte ptr [rsp + 184], 0
	mov byte ptr [rsp + 185], 0
	mov byte ptr [rsp + 186], 0
	mov byte ptr [rsp + 187], 0
	mov byte ptr [rsp + 188], 0
	mov byte ptr [rsp + 189], 0
	mov byte ptr [rsp + 190], 0
	mov byte ptr [rsp + 191], 0
	mov byte ptr [rsp + 192], 0
	mov byte ptr [rsp + 193], 0
	mov byte ptr [rsp + 194], 0
	mov byte ptr [rsp + 195], 0
	mov byte ptr [rsp + 196], 0
	mov byte ptr [rsp + 197], 0
	mov byte ptr [rsp + 198], 0
	mov byte ptr [rsp + 199], 0
	mov byte ptr [rsp + 256], 0
	mov byte ptr [rsp + 257], 0
	mov byte ptr [rsp + 258], 0
	mov byte ptr [rsp + 259], 0
	mov byte ptr [rsp + 260], 0
	mov byte ptr [rsp + 261], 0
	mov byte ptr [rsp + 262], 0
	mov byte ptr [rsp + 263], 0
	mov byte ptr [rsp + 264], 0
	mov byte ptr [rsp + 265], 0
	mov byte ptr [rsp + 266], 0
	mov byte ptr [rsp + 267], 0
	mov byte ptr [rsp + 268], 0
	mov byte ptr [rsp + 269], 0
	mov byte ptr [rsp + 270], 0
	mov byte ptr [rsp + 271], 0
	mov byte ptr [rsp + 272], 0
	mov byte ptr [rsp + 273], 0
	mov byte ptr [rsp + 274], 0
	mov byte ptr [rsp + 275], 0
	mov byte ptr [rsp + 276], 0
	mov byte ptr [rsp + 277], 0
	mov byte ptr [rsp + 278], 0
	mov byte ptr [rsp + 279], 0
	mov byte ptr [rsp + 280], 0
	mov byte ptr [rsp + 281], 0
	mov byte ptr [rsp + 282], 0
	mov byte ptr [rsp + 283], 0
	mov byte ptr [rsp + 284], 0
	mov byte ptr [rsp + 285], 0
	mov byte ptr [rsp + 286], 0
	mov byte ptr [rsp + 287], 0
	mov byte ptr [rsp + 288], 0
	mov byte ptr [rsp + 289], 0
	mov byte ptr [rsp + 290], 0
	mov byte ptr [rsp + 291], 0
	mov byte ptr [rsp + 292], 0
	mov byte ptr [rsp + 293], 0
	mov byte ptr [rsp + 294], 0
	mov byte ptr [rsp + 295], 0
	mov byte ptr [rsp + 384], 0
	mov byte ptr [rsp + 385], 0
	mov byte ptr [rsp + 386], 0
	mov byte ptr [rsp + 387], 0
	mov byte ptr [rsp + 388], 0
	mov byte ptr [rsp + 389], 0
	mov byte ptr [rsp + 390], 0
	mov byte ptr [rsp + 391], 0
	mov byte ptr [rsp + 392], 0
	mov byte ptr [rsp + 393], 0
	mov byte ptr [rsp + 394], 0
	mov byte ptr [rsp + 395], 0
	mov byte ptr [rsp + 396], 0
	mov byte ptr [rsp + 397], 0
	mov byte ptr [rsp + 398], 0
	mov byte ptr [rsp + 399], 0
	mov byte ptr [rsp + 400], 0
	mov byte ptr [rsp + 401], 0
	mov byte ptr [rsp + 402], 0
	mov byte ptr [rsp + 403], 0
	mov byte ptr [rsp + 404], 0
	mov byte ptr [rsp + 405], 0
	mov byte ptr [rsp + 406], 0
	mov byte ptr [rsp + 407], 0
	mov byte ptr [rsp + 408], 0
	mov byte ptr [rsp + 409], 0
	mov byte ptr [rsp + 410], 0
	mov byte ptr [rsp + 411], 0
	mov byte ptr [rsp + 412], 0
	mov byte ptr [rsp + 413], 0
	mov byte ptr [rsp + 414], 0
	mov byte ptr [rsp + 415], 0
	mov byte ptr [rsp + 416], 0
	mov byte ptr [rsp + 417], 0
	mov byte ptr [rsp + 418], 0
	mov byte ptr [rsp + 419], 0
	mov byte ptr [rsp + 420], 0
	mov byte ptr [rsp + 421], 0
	mov byte ptr [rsp + 422], 0
	mov byte ptr [rsp + 423], 0
	mov byte ptr [rsp + 672], 0
	mov byte ptr [rsp + 673], 0
	mov byte ptr [rsp + 674], 0
	mov byte ptr [rsp + 675], 0
	mov byte ptr [rsp + 676], 0
	mov byte ptr [rsp + 677], 0
	mov byte ptr [rsp + 678], 0
	mov byte ptr [rsp + 679], 0
	mov byte ptr [rsp + 680], 0
	mov byte ptr [rsp + 681], 0
	mov byte ptr [rsp + 682], 0
	mov byte ptr [rsp + 683], 0
	mov byte ptr [rsp + 684], 0
	mov byte ptr [rsp + 685], 0
	mov byte ptr [rsp + 686], 0
	mov byte ptr [rsp + 687], 0
	mov byte ptr [rsp + 688], 0
	mov byte ptr [rsp + 689], 0
	mov byte ptr [rsp + 690], 0
	mov byte ptr [rsp + 691], 0
	mov byte ptr [rsp + 692], 0
	mov byte ptr [rsp + 693], 0
	mov byte ptr [rsp + 694], 0
	mov byte ptr [rsp + 695], 0
	mov byte ptr [rsp + 696], 0
	mov byte ptr [rsp + 697], 0
	mov byte ptr [rsp + 698], 0
	mov byte ptr [rsp + 699], 0
	mov byte ptr [rsp + 700], 0
	mov byte ptr [rsp + 701], 0
	mov byte ptr [rsp + 702], 0
	mov byte ptr [rsp + 703], 0
	mov byte ptr [rsp + 704], 0
	mov byte ptr [rsp + 705], 0
	mov byte ptr [rsp + 706], 0
	mov byte ptr [rsp + 707], 0
	mov byte ptr [rsp + 708], 0
	mov byte ptr [rsp + 709], 0
	mov byte ptr [rsp + 710], 0
	mov byte ptr [rsp + 711], 0
	mov byte ptr [rsp + 336], 0
	mov byte ptr [rsp + 337], 0
	mov byte ptr [rsp + 338], 0
	mov byte ptr [rsp + 339], 0
	mov byte ptr [rsp + 340], 0
	mov byte ptr [rsp + 341], 0
	mov byte ptr [rsp + 342], 0
	mov byte ptr [rsp + 343], 0
	mov byte ptr [rsp + 344], 0
	mov byte ptr [rsp + 345], 0
	mov byte ptr [rsp + 346], 0
	mov byte ptr [rsp + 347], 0
	mov byte ptr [rsp + 348], 0
	mov byte ptr [rsp + 349], 0
	mov byte ptr [rsp + 350], 0
	mov byte ptr [rsp + 351], 0
	mov byte ptr [rsp + 352], 0
	mov byte ptr [rsp + 353], 0
	mov byte ptr [rsp + 354], 0
	mov byte ptr [rsp + 355], 0
	mov byte ptr [rsp + 356], 0
	mov byte ptr [rsp + 357], 0
	mov byte ptr [rsp + 358], 0
	mov byte ptr [rsp + 359], 0
	mov byte ptr [rsp + 360], 0
	mov byte ptr [rsp + 361], 0
	mov byte ptr [rsp + 362], 0
	mov byte ptr [rsp + 363], 0
	mov byte ptr [rsp + 364], 0
	mov byte ptr [rsp + 365], 0
	mov byte ptr [rsp + 366], 0
	mov byte ptr [rsp + 367], 0
	mov byte ptr [rsp + 368], 0
	mov byte ptr [rsp + 369], 0
	mov byte ptr [rsp + 370], 0
	mov byte ptr [rsp + 371], 0
	mov byte ptr [rsp + 372], 0
	mov byte ptr [rsp + 373], 0
	mov byte ptr [rsp + 374], 0
	mov byte ptr [rsp + 375], 0
	mov byte ptr [rsp + 624], 0
	mov byte ptr [rsp + 625], 0
	mov byte ptr [rsp + 626], 0
	mov byte ptr [rsp + 627], 0
	mov byte ptr [rsp + 628], 0
	mov byte ptr [rsp + 629], 0
	mov byte ptr [rsp + 630], 0
	mov byte ptr [rsp + 631], 0
	mov byte ptr [rsp + 632], 0
	mov byte ptr [rsp + 633], 0
	mov byte ptr [rsp + 634], 0
	mov byte ptr [rsp + 635], 0
	mov byte ptr [rsp + 636], 0
	mov byte ptr [rsp + 637], 0
	mov byte ptr [rsp + 638], 0
	mov byte ptr [rsp + 639], 0
	mov byte ptr [rsp + 640], 0
	mov byte ptr [rsp + 641], 0
	mov byte ptr [rsp + 642], 0
	mov byte ptr [rsp + 643], 0
	mov byte ptr [rsp + 644], 0
	mov byte ptr [rsp + 645], 0
	mov byte ptr [rsp + 646], 0
	mov byte ptr [rsp + 647], 0
	mov byte ptr [rsp + 648], 0
	mov byte ptr [rsp + 649], 0
	mov byte ptr [rsp + 650], 0
	mov byte ptr [rsp + 651], 0
	mov byte ptr [rsp + 652], 0
	mov byte ptr [rsp + 653], 0
	mov byte ptr [rsp + 654], 0
	mov byte ptr [rsp + 655], 0
	mov byte ptr [rsp + 656], 0
	mov byte ptr [rsp + 657], 0
	mov byte ptr [rsp + 658], 0
	mov byte ptr [rsp + 659], 0
	mov byte ptr [rsp + 660], 0
	mov byte ptr [rsp + 661], 0
	mov byte ptr [rsp + 662], 0
	mov byte ptr [rsp + 663], 0
	mov byte ptr [rsp + 576], 0
	mov byte ptr [rsp + 577], 0
	mov byte ptr [rsp + 578], 0
	mov byte ptr [rsp + 579], 0
	mov byte ptr [rsp + 580], 0
	mov byte ptr [rsp + 581], 0
	mov byte ptr [rsp + 582], 0
	mov byte ptr [rsp + 583], 0
	mov byte ptr [rsp + 584], 0
	mov byte ptr [rsp + 585], 0
	mov byte ptr [rsp + 586], 0
	mov byte ptr [rsp + 587], 0
	mov byte ptr [rsp + 588], 0
	mov byte ptr [rsp + 589], 0
	mov byte ptr [rsp + 590], 0
	mov byte ptr [rsp + 591], 0
	mov byte ptr [rsp + 592], 0
	mov byte ptr [rsp + 593], 0
	mov byte ptr [rsp + 594], 0
	mov byte ptr [rsp + 595], 0
	mov byte ptr [rsp + 596], 0
	mov byte ptr [rsp + 597], 0
	mov byte ptr [rsp + 598], 0
	mov byte ptr [rsp + 599], 0
	mov byte ptr [rsp + 600], 0
	mov byte ptr [rsp + 601], 0
	mov byte ptr [rsp + 602], 0
	mov byte ptr [rsp + 603], 0
	mov byte ptr [rsp + 604], 0
	mov byte ptr [rsp + 605], 0
	mov byte ptr [rsp + 606], 0
	mov byte ptr [rsp + 607], 0
	mov byte ptr [rsp + 608], 0
	mov byte ptr [rsp + 609], 0
	mov byte ptr [rsp + 610], 0
	mov byte ptr [rsp + 611], 0
	mov byte ptr [rsp + 612], 0
	mov byte ptr [rsp + 613], 0
	mov byte ptr [rsp + 614], 0
	mov byte ptr [rsp + 615], 0
	mov byte ptr [rsp + 528], 0
	mov byte ptr [rsp + 529], 0
	mov byte ptr [rsp + 530], 0
	mov byte ptr [rsp + 531], 0
	mov byte ptr [rsp + 532], 0
	mov byte ptr [rsp + 533], 0
	mov byte ptr [rsp + 534], 0
	mov byte ptr [rsp + 535], 0
	mov byte ptr [rsp + 536], 0
	mov byte ptr [rsp + 537], 0
	mov byte ptr [rsp + 538], 0
	mov byte ptr [rsp + 539], 0
	mov byte ptr [rsp + 540], 0
	mov byte ptr [rsp + 541], 0
	mov byte ptr [rsp + 542], 0
	mov byte ptr [rsp + 543], 0
	mov byte ptr [rsp + 544], 0
	mov byte ptr [rsp + 545], 0
	mov byte ptr [rsp + 546], 0
	mov byte ptr [rsp + 547], 0
	mov byte ptr [rsp + 548], 0
	mov byte ptr [rsp + 549], 0
	mov byte ptr [rsp + 550], 0
	mov byte ptr [rsp + 551], 0
	mov byte ptr [rsp + 552], 0
	mov byte ptr [rsp + 553], 0
	mov byte ptr [rsp + 554], 0
	mov byte ptr [rsp + 555], 0
	mov byte ptr [rsp + 556], 0
	mov byte ptr [rsp + 557], 0
	mov byte ptr [rsp + 558], 0
	mov byte ptr [rsp + 559], 0
	mov byte ptr [rsp + 560], 0
	mov byte ptr [rsp + 561], 0
	mov byte ptr [rsp + 562], 0
	mov byte ptr [rsp + 563], 0
	mov byte ptr [rsp + 564], 0
	mov byte ptr [rsp + 565], 0
	mov byte ptr [rsp + 566], 0
	mov byte ptr [rsp + 567], 0
	mov byte ptr [rsp + 480], 0
	mov byte ptr [rsp + 481], 0
	mov byte ptr [rsp + 482], 0
	mov byte ptr [rsp + 483], 0
	mov byte ptr [rsp + 484], 0
	mov byte ptr [rsp + 485], 0
	mov byte ptr [rsp + 486], 0
	mov byte ptr [rsp + 487], 0
	mov byte ptr [rsp + 488], 0
	mov byte ptr [rsp + 489], 0
	mov byte ptr [rsp + 490], 0
	mov byte ptr [rsp + 491], 0
	mov byte ptr [rsp + 492], 0
	mov byte ptr [rsp + 493], 0
	mov byte ptr [rsp + 494], 0
	mov byte ptr [rsp + 495], 0
	mov byte ptr [rsp + 496], 0
	mov byte ptr [rsp + 497], 0
	mov byte ptr [rsp + 498], 0
	mov byte ptr [rsp + 499], 0
	mov byte ptr [rsp + 500], 0
	mov byte ptr [rsp + 501], 0
	mov byte ptr [rsp + 502], 0
	mov byte ptr [rsp + 503], 0
	mov byte ptr [rsp + 504], 0
	mov byte ptr [rsp + 505], 0
	mov byte ptr [rsp + 506], 0
	mov byte ptr [rsp + 507], 0
	mov byte ptr [rsp + 508], 0
	mov byte ptr [rsp + 509], 0
	mov byte ptr [rsp + 510], 0
	mov byte ptr [rsp + 511], 0
	mov byte ptr [rsp + 512], 0
	mov byte ptr [rsp + 513], 0
	mov byte ptr [rsp + 514], 0
	mov byte ptr [rsp + 515], 0
	mov byte ptr [rsp + 516], 0
	mov byte ptr [rsp + 517], 0
	mov byte ptr [rsp + 518], 0
	mov byte ptr [rsp + 519], 0
	mov byte ptr [rsp + 432], 0
	mov byte ptr [rsp + 433], 0
	mov byte ptr [rsp + 434], 0
	mov byte ptr [rsp + 435], 0
	mov byte ptr [rsp + 436], 0
	mov byte ptr [rsp + 437], 0
	mov byte ptr [rsp + 438], 0
	mov byte ptr [rsp + 439], 0
	mov byte ptr [rsp + 440], 0
	mov byte ptr [rsp + 441], 0
	mov byte ptr [rsp + 442], 0
	mov byte ptr [rsp + 443], 0
	mov byte ptr [rsp + 444], 0
	mov byte ptr [rsp + 445], 0
	mov byte ptr [rsp + 446], 0
	mov byte ptr [rsp + 447], 0
	mov byte ptr [rsp + 448], 0
	mov byte ptr [rsp + 449], 0
	mov byte ptr [rsp + 450], 0
	mov byte ptr [rsp + 451], 0
	mov byte ptr [rsp + 452], 0
	mov byte ptr [rsp + 453], 0
	mov byte ptr [rsp + 454], 0
	mov byte ptr [rsp + 455], 0
	mov byte ptr [rsp + 456], 0
	mov byte ptr [rsp + 457], 0
	mov byte ptr [rsp + 458], 0
	mov byte ptr [rsp + 459], 0
	mov byte ptr [rsp + 460], 0
	mov byte ptr [rsp + 461], 0
	mov byte ptr [rsp + 462], 0
	mov byte ptr [rsp + 463], 0
	mov byte ptr [rsp + 464], 0
	mov byte ptr [rsp + 465], 0
	mov byte ptr [rsp + 466], 0
	mov byte ptr [rsp + 467], 0
	mov byte ptr [rsp + 468], 0
	mov byte ptr [rsp + 469], 0
	mov byte ptr [rsp + 470], 0
	mov byte ptr [rsp + 471], 0
	mov byte ptr [rsp + 208], 0
	mov byte ptr [rsp + 209], 0
	mov byte ptr [rsp + 210], 0
	mov byte ptr [rsp + 211], 0
	mov byte ptr [rsp + 212], 0
	mov byte ptr [rsp + 213], 0
	mov byte ptr [rsp + 214], 0
	mov byte ptr [rsp + 215], 0
	mov byte ptr [rsp + 216], 0
	mov byte ptr [rsp + 217], 0
	mov byte ptr [rsp + 218], 0
	mov byte ptr [rsp + 219], 0
	mov byte ptr [rsp + 220], 0
	mov byte ptr [rsp + 221], 0
	mov byte ptr [rsp + 222], 0
	mov byte ptr [rsp + 223], 0
	mov byte ptr [rsp + 224], 0
	mov byte ptr [rsp + 225], 0
	mov byte ptr [rsp + 226], 0
	mov byte ptr [rsp + 227], 0
	mov byte ptr [rsp + 228], 0
	mov byte ptr [rsp + 229], 0
	mov byte ptr [rsp + 230], 0
	mov byte ptr [rsp + 231], 0
	mov byte ptr [rsp + 232], 0
	mov byte ptr [rsp + 233], 0
	mov byte ptr [rsp + 234], 0
	mov byte ptr [rsp + 235], 0
	mov byte ptr [rsp + 236], 0
	mov byte ptr [rsp + 237], 0
	mov byte ptr [rsp + 238], 0
	mov byte ptr [rsp + 239], 0
	mov byte ptr [rsp + 240], 0
	mov byte ptr [rsp + 241], 0
	mov byte ptr [rsp + 242], 0
	mov byte ptr [rsp + 243], 0
	mov byte ptr [rsp + 244], 0
	mov byte ptr [rsp + 245], 0
	mov byte ptr [rsp + 246], 0
	mov byte ptr [rsp + 247], 0
	or edx, r13d
	or r15d, edx
	or cl, r15b
	sete al
	neg eax
	lea rsp, [rbp - 40]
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
	.size x25519_scalar_multiply, . - x25519_scalar_multiply
.endif

// Encrypts a packet body with a counter nonce and appends the authentication tag.
.ifndef FROM_C_seal_packet_with_counter
	.section .text.seal_packet_with_counter,"ax",@progbits
	.globl seal_packet_with_counter
	.type seal_packet_with_counter,@function
seal_packet_with_counter:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov dword ptr [rbp - 48], 0
	mov qword ptr [rbp - 56], 0
	lea r13, [rbp - 56]
	mov r14, rdi
	lea r15, [rsi + 8]
	movsxd r12, edx
	mov rbx, rsi
	mov eax, dword ptr [rsi + 4]
	mov rdi, r15
	mov esi, r12d
	mov rdx, r14
	mov rcx, r13
	mov dword ptr [rbp - 52], eax
	call chacha20_xor
	lea rdi, [rbx + r12 + 8]
	mov rsi, r14
	mov rdx, r13
	mov rcx, rbx
	mov r8d, 8
	mov r9, r15
	mov dword ptr [rsp], r12d
	call poly1305_aead_tag
	add r12d, 24
	mov eax, r12d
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
	.size seal_packet_with_counter, . - seal_packet_with_counter
.endif

// Checks and decrypts a received packet, returning its plain length.
.ifndef FROM_C_open_packet_with_counter
	.section .text.open_packet_with_counter,"ax",@progbits
	.globl open_packet_with_counter
	.type open_packet_with_counter,@function
open_packet_with_counter:
	mov eax, 4294967295
	cmp edx, 24
	jb .L320f2
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 24
	mov dword ptr [rbp - 16], 0
	mov qword ptr [rbp - 24], 0
	mov rcx, rsi
	lea r8, [rsi + 8]
	mov eax, dword ptr [rsi + 4]
	mov dword ptr [rbp - 20], eax
	mov eax, edx
	add edx, -24
	lea rax, [rsi + rax - 16]
	mov ebx, edx
	mov rdx, rcx
	mov ecx, 8
	mov qword ptr [rsp], rax
	lea rax, [rbp - 24]
	mov r9d, ebx
	mov rsi, rax
	call chacha20_poly1305_decrypt
	neg eax
	sbb eax, eax
	or eax, ebx
	add rsp, 24
	pop rbx
	pop rbp
.L320f2:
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
	.size open_packet_with_counter, . - open_packet_with_counter
.endif

// Produces one ChaCha20 key stream block from key, counter and nonce.
.ifndef FROM_C_chacha20_block
	.section .text.chacha20_block,"ax",@progbits
	.globl chacha20_block
	.type chacha20_block,@function
chacha20_block:
	push rbp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 264
	mov byte ptr [rsp + 64], 0
	mov byte ptr [rsp + 175], 0
	mov byte ptr [rsp + 146], 0
	mov byte ptr [rsp + 174], 0
	mov byte ptr [rsp + 116], 0
	mov byte ptr [rsp + 173], 0
	mov byte ptr [rsp + 144], 0
	mov byte ptr [rsp + 172], 0
	mov byte ptr [rsp + 88], 0
	mov byte ptr [rsp + 171], 0
	mov byte ptr [rsp + 142], 0
	mov byte ptr [rsp + 170], 0
	mov byte ptr [rsp + 112], 0
	mov byte ptr [rsp + 169], 0
	mov byte ptr [rsp + 140], 0
	mov byte ptr [rsp + 168], 0
	mov byte ptr [rsp + 48], 0
	mov byte ptr [rsp + 167], 0
	mov byte ptr [rsp + 138], 0
	mov byte ptr [rsp + 166], 0
	mov byte ptr [rsp + 108], 0
	mov byte ptr [rsp + 165], 0
	mov byte ptr [rsp + 136], 0
	mov byte ptr [rsp + 164], 0
	mov byte ptr [rsp + 80], 0
	mov byte ptr [rsp + 163], 0
	mov byte ptr [rsp + 134], 0
	mov byte ptr [rsp + 162], 0
	mov byte ptr [rsp + 104], 0
	mov byte ptr [rsp + 161], 0
	mov byte ptr [rsp + 132], 0
	mov byte ptr [rsp + 160], 0
	mov byte ptr [rsp + 32], 0
	mov byte ptr [rsp + 159], 0
	mov byte ptr [rsp + 130], 0
	mov byte ptr [rsp + 158], 0
	mov byte ptr [rsp + 100], 0
	mov byte ptr [rsp + 157], 0
	mov byte ptr [rsp + 128], 0
	mov byte ptr [rsp + 156], 0
	mov byte ptr [rsp + 72], 0
	mov byte ptr [rsp + 155], 0
	mov byte ptr [rsp + 126], 0
	mov byte ptr [rsp + 154], 0
	mov byte ptr [rsp + 96], 0
	mov byte ptr [rsp + 153], 0
	mov byte ptr [rsp + 124], 0
	mov byte ptr [rsp + 152], 0
	mov byte ptr [rsp + 176], 101
	mov byte ptr [rsp + 215], 120
	mov byte ptr [rsp + 206], 112
	mov byte ptr [rsp + 214], 97
	mov byte ptr [rsp + 196], 110
	mov byte ptr [rsp + 213], 100
	mov byte ptr [rsp + 204], 32
	mov byte ptr [rsp + 212], 51
	mov byte ptr [rsp + 184], 50
	mov byte ptr [rsp + 211], 45
	mov byte ptr [rsp + 202], 98
	mov byte ptr [rsp + 210], 121
	mov byte ptr [rsp + 192], 116
	mov byte ptr [rsp + 209], 101
	mov byte ptr [rsp + 200], 32
	mov byte ptr [rsp + 208], 107
	mov qword ptr [rsp + 256], rdi
	movzx eax, byte ptr [rsi]
	movzx edi, byte ptr [rsi + 1]
	movzx r8d, byte ptr [rsi + 2]
	movzx r9d, byte ptr [rsi + 3]
	mov byte ptr [rsp + 64], al
	mov byte ptr [rsp + 175], dil
	mov byte ptr [rsp + 146], r8b
	mov byte ptr [rsp + 174], r9b
	movzx eax, byte ptr [rsi + 4]
	movzx edi, byte ptr [rsi + 5]
	movzx r8d, byte ptr [rsi + 6]
	movzx r9d, byte ptr [rsi + 7]
	movzx ebp, byte ptr [rsp + 146]
	movzx r13d, byte ptr [rsp + 175]
	movzx r11d, byte ptr [rsp + 64]
	mov byte ptr [rsp + 116], al
	mov byte ptr [rsp + 173], dil
	mov byte ptr [rsp + 144], r8b
	mov byte ptr [rsp + 172], r9b
	movzx eax, byte ptr [rsi + 8]
	movzx edi, byte ptr [rsi + 9]
	movzx r8d, byte ptr [rsi + 10]
	movzx r9d, byte ptr [rsi + 11]
	mov byte ptr [rsp + 88], al
	mov byte ptr [rsp + 171], dil
	mov byte ptr [rsp + 142], r8b
	mov byte ptr [rsp + 170], r9b
	movzx eax, byte ptr [rsi + 12]
	movzx edi, byte ptr [rsi + 13]
	movzx r8d, byte ptr [rsi + 14]
	movzx r9d, byte ptr [rsi + 15]
	mov byte ptr [rsp + 112], al
	mov byte ptr [rsp + 169], dil
	mov byte ptr [rsp + 140], r8b
	mov byte ptr [rsp + 168], r9b
	movzx eax, byte ptr [rsi + 16]
	movzx edi, byte ptr [rsi + 17]
	movzx r8d, byte ptr [rsi + 18]
	movzx r9d, byte ptr [rsi + 19]
	mov byte ptr [rsp + 167], dil
	mov byte ptr [rsp + 138], r8b
	mov byte ptr [rsp + 166], r9b
	mov byte ptr [rsp + 48], al
	movzx eax, byte ptr [rsi + 20]
	movzx edi, byte ptr [rsi + 21]
	movzx r8d, byte ptr [rsi + 22]
	movzx r9d, byte ptr [rsi + 23]
	movzx r10d, byte ptr [rsp + 138]
	movzx ebx, byte ptr [rsp + 166]
	movzx r12d, byte ptr [rsp + 167]
	mov byte ptr [rsp + 108], al
	mov byte ptr [rsp + 165], dil
	mov byte ptr [rsp + 136], r8b
	mov byte ptr [rsp + 164], r9b
	movzx eax, byte ptr [rsi + 24]
	movzx edi, byte ptr [rsi + 25]
	movzx r8d, byte ptr [rsi + 26]
	movzx r9d, byte ptr [rsi + 27]
	mov byte ptr [rsp + 162], r9b
	mov byte ptr [rsp + 80], al
	mov byte ptr [rsp + 163], dil
	mov byte ptr [rsp + 134], r8b
	movzx r9d, byte ptr [rsp + 48]
	movzx eax, byte ptr [rsi + 28]
	movzx edi, byte ptr [rsi + 29]
	movzx r8d, byte ptr [rsi + 30]
	movzx esi, byte ptr [rsi + 31]
	mov byte ptr [rsp + 32], dl
	mov byte ptr [rsp + 159], dh
	movzx r14d, byte ptr [rsp + 32]
	mov byte ptr [rsp + 104], al
	mov eax, edx
	shr edx, 24
	mov byte ptr [rsp + 161], dil
	mov byte ptr [rsp + 132], r8b
	mov byte ptr [rsp + 160], sil
	shr eax, 16
	mov byte ptr [rsp + 158], dl
	mov byte ptr [rsp + 130], al
	movzx eax, byte ptr [rcx]
	movzx edx, byte ptr [rcx + 1]
	movzx esi, byte ptr [rcx + 2]
	movzx edi, byte ptr [rcx + 3]
	movzx r15d, byte ptr [rsp + 130]
	mov byte ptr [rsp + 128], sil
	mov byte ptr [rsp + 100], al
	mov byte ptr [rsp + 157], dl
	mov byte ptr [rsp + 156], dil
	shl r15d, 16
	movzx eax, byte ptr [rcx + 4]
	movzx edx, byte ptr [rcx + 5]
	movzx esi, byte ptr [rcx + 6]
	movzx edi, byte ptr [rcx + 7]
	movzx r8d, byte ptr [rsp + 128]
	mov byte ptr [rsp + 154], dil
	mov byte ptr [rsp + 72], al
	mov byte ptr [rsp + 155], dl
	mov byte ptr [rsp + 126], sil
	movzx edi, byte ptr [rsp + 172]
	shl r8d, 16
	movzx esi, byte ptr [rcx + 10]
	movzx eax, byte ptr [rcx + 8]
	movzx edx, byte ptr [rcx + 9]
	movzx ecx, byte ptr [rcx + 11]
	mov byte ptr [rsp + 6], bpl
	shl ebp, 16
	mov byte ptr [rsp + 15], r13b
	shl r13d, 8
	mov byte ptr [rsp - 16], r11b
	mov byte ptr [rsp + 4], r10b
	mov byte ptr [rsp + 12], bl
	shl ebx, 24
	shl r10d, 16
	mov byte ptr [rsp + 13], r12b
	shl r12d, 8
	mov byte ptr [rsp - 32], r9b
	or r10d, ebx
	or r12d, r10d
	mov byte ptr [rsp - 42], dil
	movzx edi, byte ptr [rsp + 170]
	or r12d, r9d
	mov byte ptr [rsp + 124], sil
	movzx esi, byte ptr [rsp + 214]
	mov byte ptr [rsp + 153], dl
	movzx edx, byte ptr [rsp + 206]
	mov byte ptr [rsp + 152], cl
	movzx ecx, byte ptr [rsp + 215]
	mov byte ptr [rsp + 96], al
	movzx eax, byte ptr [rsp + 176]
	movzx r10d, byte ptr [rsp - 42]
	mov dword ptr [rsp + 240], r12d
	mov byte ptr [rsp - 44], dil
	movzx edi, byte ptr [rsp + 168]
	mov byte ptr [rsp - 34], sil
	movzx esi, byte ptr [rsp + 212]
	mov byte ptr [rsp - 54], dl
	movzx edx, byte ptr [rsp + 204]
	mov byte ptr [rsp - 33], cl
	movzx ecx, byte ptr [rsp + 213]
	mov byte ptr [rsp - 128], al
	movzx eax, byte ptr [rsp + 196]
	shl r10d, 24
	mov byte ptr [rsp - 46], dil
	movzx edi, byte ptr [rsp + 164]
	mov byte ptr [rsp - 36], sil
	movzx esi, byte ptr [rsp + 210]
	mov byte ptr [rsp - 56], dl
	movzx edx, byte ptr [rsp + 202]
	mov byte ptr [rsp - 35], cl
	movzx ecx, byte ptr [rsp + 211]
	mov byte ptr [rsp - 76], al
	movzx eax, byte ptr [rsp + 184]
	mov byte ptr [rsp - 48], dil
	movzx edi, byte ptr [rsp + 162]
	mov byte ptr [rsp - 38], sil
	movzx esi, byte ptr [rsp + 208]
	mov byte ptr [rsp - 58], dl
	movzx edx, byte ptr [rsp + 200]
	mov byte ptr [rsp - 37], cl
	movzx ecx, byte ptr [rsp + 209]
	mov byte ptr [rsp - 104], al
	movzx eax, byte ptr [rsp + 192]
	mov byte ptr [rsp - 50], dil
	movzx edi, byte ptr [rsp + 160]
	mov byte ptr [rsp - 40], sil
	movzx esi, byte ptr [rsp + 174]
	mov byte ptr [rsp - 60], dl
	movzx edx, byte ptr [rsp + 144]
	mov byte ptr [rsp - 39], cl
	movzx ecx, byte ptr [rsp + 173]
	mov byte ptr [rsp - 80], al
	movzx eax, byte ptr [rsp + 116]
	movzx ebx, byte ptr [rsp - 39]
	mov byte ptr [rsp - 52], dil
	movzx edi, byte ptr [rsp - 54]
	mov byte ptr [rsp + 14], sil
	shl esi, 24
	mov byte ptr [rsp - 62], dl
	mov byte ptr [rsp - 41], cl
	mov byte ptr [rsp - 84], al
	movzx eax, byte ptr [rsp + 88]
	movzx edx, byte ptr [rsp + 142]
	movzx ecx, byte ptr [rsp + 171]
	or ebp, esi
	movzx r9d, byte ptr [rsp - 62]
	movzx esi, byte ptr [rsp + 154]
	shl ebx, 8
	or r13d, ebp
	movzx ebp, byte ptr [rsp - 41]
	or r13d, r11d
	movzx r11d, byte ptr [rsp - 34]
	shl edi, 16
	mov byte ptr [rsp - 112], al
	movzx eax, byte ptr [rsp + 112]
	mov byte ptr [rsp - 64], dl
	movzx edx, byte ptr [rsp + 140]
	mov byte ptr [rsp - 43], cl
	movzx ecx, byte ptr [rsp + 169]
	mov dword ptr [rsp + 220], r13d
	movzx r13d, byte ptr [rsp + 159]
	shl r9d, 16
	mov byte ptr [rsp + 10], sil
	shl esi, 24
	or r9d, r10d
	shl ebp, 8
	movzx r10d, byte ptr [rsp - 36]
	shl r11d, 24
	or ebp, r9d
	movzx r9d, byte ptr [rsp - 56]
	or edi, r11d
	movzx r11d, byte ptr [rsp - 33]
	mov byte ptr [rsp - 88], al
	movzx eax, byte ptr [rsp + 108]
	mov byte ptr [rsp - 66], dl
	movzx edx, byte ptr [rsp + 136]
	mov byte ptr [rsp - 45], cl
	movzx ecx, byte ptr [rsp + 165]
	shl r13d, 8
	movzx r12d, byte ptr [rsp - 45]
	shl r10d, 24
	shl r9d, 16
	shl r11d, 8
	or r9d, r10d
	movzx r10d, byte ptr [rsp - 35]
	mov byte ptr [rsp - 92], al
	movzx eax, byte ptr [rsp + 80]
	mov byte ptr [rsp - 68], dl
	mov byte ptr [rsp - 47], cl
	movzx edx, byte ptr [rsp + 134]
	movzx ecx, byte ptr [rsp + 163]
	or r11d, edi
	movzx edi, byte ptr [rsp - 128]
	shl r12d, 8
	shl r10d, 8
	mov byte ptr [rsp - 120], al
	movzx eax, byte ptr [rsp + 104]
	mov byte ptr [rsp - 70], dl
	movzx edx, byte ptr [rsp + 132]
	mov byte ptr [rsp - 49], cl
	movzx ecx, byte ptr [rsp + 161]
	or r11d, edi
	movzx edi, byte ptr [rsp + 158]
	or r10d, r9d
	movzx r9d, byte ptr [rsp + 157]
	mov dword ptr [rsp + 216], r11d
	movzx r11d, byte ptr [rsp + 156]
	mov byte ptr [rsp - 96], al
	movzx eax, byte ptr [rsp + 100]
	mov byte ptr [rsp - 72], dl
	movzx edx, byte ptr [rsp + 126]
	mov byte ptr [rsp - 51], cl
	movzx ecx, byte ptr [rsp + 72]
	shl edi, 24
	shl r9d, 8
	or r15d, edi
	movzx edi, byte ptr [rsp - 84]
	shl r11d, 24
	or r8d, r11d
	or r13d, r15d
	movzx r15d, byte ptr [rsp - 47]
	or r9d, r8d
	movzx r8d, byte ptr [rsp - 48]
	or r13d, r14d
	movzx r14d, byte ptr [rsp + 155]
	mov byte ptr [rsp + 2], dl
	shl edx, 16
	mov byte ptr [rsp - 8], cl
	or r9d, eax
	movzx eax, byte ptr [rsp - 92]
	or edx, esi
	movzx esi, byte ptr [rsp - 70]
	or ebp, edi
	movzx edi, byte ptr [rsp - 76]
	shl r15d, 8
	shl r8d, 24
	mov byte ptr [rsp + 11], r14b
	shl r14d, 8
	or r14d, edx
	movzx edx, byte ptr [rsp - 50]
	shl esi, 16
	or r10d, edi
	movzx edi, byte ptr [rsp - 68]
	or r14d, ecx
	movzx ecx, byte ptr [rsp - 120]
	mov dword ptr [rsp + 228], r10d
	movzx r10d, byte ptr [rsp - 43]
	shl edx, 24
	shl edi, 16
	or esi, edx
	mov edx, r9d
	or edi, r8d
	movzx r8d, byte ptr [rsp - 44]
	shl r10d, 8
	or r15d, edi
	movzx edi, byte ptr [rsp - 64]
	or r15d, eax
	movzx eax, byte ptr [rsp - 112]
	shl r8d, 24
	shl edi, 16
	or edi, r8d
	movzx r8d, byte ptr [rsp - 104]
	or r10d, edi
	movzx edi, byte ptr [rsp - 58]
	or r10d, eax
	movzx eax, byte ptr [rsp - 38]
	shl edi, 16
	shl eax, 24
	or edi, eax
	movzx eax, byte ptr [rsp - 37]
	shl eax, 8
	or eax, edi
	or eax, r8d
	mov dword ptr [rsp + 244], eax
	movzx eax, byte ptr [rsp - 49]
	shl eax, 8
	or eax, esi
	movzx esi, byte ptr [rsp - 46]
	or eax, ecx
	movzx ecx, byte ptr [rsp - 66]
	mov dword ptr [rsp + 252], eax
	movzx eax, byte ptr [rsp + 153]
	shl esi, 24
	shl ecx, 16
	or ecx, esi
	movzx esi, byte ptr [rsp - 60]
	mov byte ptr [rsp + 9], al
	shl eax, 8
	or r12d, ecx
	movzx ecx, byte ptr [rsp - 88]
	shl esi, 16
	or r12d, ecx
	movzx ecx, byte ptr [rsp - 40]
	shl ecx, 24
	or esi, ecx
	movzx ecx, byte ptr [rsp - 80]
	or ebx, esi
	movzx esi, byte ptr [rsp + 152]
	or ebx, ecx
	movzx ecx, byte ptr [rsp + 124]
	mov byte ptr [rsp + 8], sil
	shl esi, 24
	mov byte ptr [rsp], cl
	shl ecx, 16
	or ecx, esi
	movzx esi, byte ptr [rsp - 72]
	or eax, ecx
	movzx ecx, byte ptr [rsp + 96]
	shl esi, 16
	or eax, ecx
	mov byte ptr [rsp - 4], cl
	movzx ecx, byte ptr [rsp - 52]
	mov dword ptr [rsp + 248], eax
	movzx eax, byte ptr [rsp - 51]
	shl ecx, 24
	or esi, ecx
	shl eax, 8
	mov ecx, r13d
	or eax, esi
	movzx esi, byte ptr [rsp - 96]
	or eax, esi
	mov esi, 10
	mov dword ptr [rsp + 224], eax
	mov eax, dword ptr [rsp + 220]
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L32a20:
	mov dword ptr [rsp + 220], esi
	mov esi, dword ptr [rsp + 216]
	mov r13d, dword ptr [rsp + 240]
	add ebx, r12d
	add esi, eax
	xor ecx, esi
	rorx edi, ecx, 16
	mov ecx, dword ptr [rsp + 228]
	add r13d, edi
	xor eax, r13d
	rorx r8d, eax, 20
	mov eax, ebp
	add ecx, ebp
	add esi, r8d
	mov ebp, r15d
	mov r15d, r10d
	xor edx, ecx
	xor edi, esi
	rorx r9d, edx, 16
	mov edx, dword ptr [rsp + 244]
	add ebp, r9d
	xor eax, ebp
	rorx r11d, eax, 20
	add edx, r10d
	rorx r10d, edi, 24
	add ecx, r11d
	add r13d, r10d
	xor r14d, edx
	xor r9d, ecx
	xor r8d, r13d
	rorx r9d, r9d, 24
	rorx r14d, r14d, 16
	rorx eax, r8d, 25
	add ebp, r9d
	mov dword ptr [rsp + 236], eax
	mov eax, dword ptr [rsp + 252]
	xor r11d, ebp
	rorx edi, r11d, 25
	add esi, edi
	add eax, r14d
	xor r15d, eax
	rorx r11d, r15d, 20
	add edx, r11d
	xor r14d, edx
	rorx r8d, r14d, 24
	add eax, r8d
	mov dword ptr [rsp + 232], r8d
	mov r8d, dword ptr [rsp + 248]
	xor r11d, eax
	rorx r14d, r11d, 25
	add ecx, r14d
	xor r8d, ebx
	xor r10d, ecx
	rorx r11d, r8d, 16
	mov r8d, ebx
	mov ebx, dword ptr [rsp + 224]
	add ebx, r11d
	xor r12d, ebx
	rorx r15d, r12d, 20
	add r8d, r15d
	xor r11d, r8d
	rorx r11d, r11d, 24
	add ebx, r11d
	xor r11d, esi
	rorx r12d, r11d, 16
	xor r15d, ebx
	add eax, r12d
	rorx r15d, r15d, 25
	xor edi, eax
	add edx, r15d
	rorx r11d, edi, 20
	rorx edi, r10d, 16
	xor r9d, edx
	add esi, r11d
	add ebx, edi
	rorx r10d, r9d, 16
	xor r12d, esi
	mov dword ptr [rsp + 216], esi
	xor r14d, ebx
	add r13d, r10d
	rorx esi, r12d, 24
	xor r15d, r13d
	add eax, esi
	mov dword ptr [rsp + 248], esi
	mov esi, dword ptr [rsp + 236]
	mov dword ptr [rsp + 252], eax
	xor r11d, eax
	rorx eax, r14d, 20
	add ecx, eax
	xor edi, ecx
	mov dword ptr [rsp + 228], ecx
	rorx ecx, edi, 24
	rorx edi, r15d, 20
	add ebx, ecx
	add edx, edi
	mov dword ptr [rsp + 224], ebx
	xor eax, ebx
	mov ebx, r8d
	mov r8d, dword ptr [rsp + 232]
	xor r10d, edx
	mov dword ptr [rsp + 244], edx
	add ebx, esi
	rorx edx, r10d, 24
	rorx r10d, eax, 25
	add r13d, edx
	xor edi, r13d
	mov dword ptr [rsp + 240], r13d
	xor r8d, ebx
	rorx r12d, edi, 25
	rorx r9d, r8d, 16
	add ebp, r9d
	xor esi, ebp
	rorx r8d, esi, 20
	add ebx, r8d
	xor r9d, ebx
	rorx esi, r9d, 24
	add ebp, esi
	mov r14d, esi
	mov esi, dword ptr [rsp + 220]
	xor r8d, ebp
	mov r15d, ebp
	rorx ebp, r11d, 25
	rorx eax, r8d, 25
	dec esi
	jne .L32a20
	mov byte ptr [rsp - 16], al
	mov byte ptr [rsp + 15], ah
	mov dword ptr [rsp + 220], eax
	shr eax, 24
	mov r11d, ebp
	mov byte ptr [rsp + 16], cl
	mov byte ptr [rsp + 151], ch
	mov byte ptr [rsp - 80], bl
	mov byte ptr [rsp - 39], bh
	mov r9d, edx
	mov byte ptr [rsp + 92], dl
	mov byte ptr [rsp + 149], dh
	shr edx, 24
	mov edi, r14d
	mov r8d, r10d
	mov byte ptr [rsp + 14], al
	mov eax, dword ptr [rsp + 216]
	mov dword ptr [rsp + 216], ecx
	shr ecx, 24
	mov byte ptr [rsp + 148], dl
	mov edx, r12d
	shr edi, 16
	shr r8d, 16
	shr r9d, 16
	shr r11d, 16
	mov byte ptr [rsp + 150], cl
	mov ecx, dword ptr [rsp + 248]
	shr edx, 16
	mov byte ptr [rsp + 2], dil
	mov byte ptr [rsp - 64], r8b
	movzx r8d, byte ptr [rsp + 174]
	mov byte ptr [rsp + 120], r9b
	movzx r9d, byte ptr [rsp + 172]
	mov byte ptr [rsp - 62], r11b
	movzx r11d, byte ptr [rsp + 168]
	mov byte ptr [rsp - 66], dl
	movzx edx, byte ptr [rsp + 206]
	mov byte ptr [rsp - 128], al
	mov byte ptr [rsp - 33], ah
	mov dword ptr [rsp + 236], eax
	shr eax, 24
	mov byte ptr [rsp - 34], al
	mov eax, dword ptr [rsp + 240]
	mov byte ptr [rsp - 4], cl
	mov byte ptr [rsp + 9], ch
	shl r8d, 24
	shl r9d, 24
	shl r11d, 24
	shl edx, 16
	movzx edi, byte ptr [rsp - 34]
	mov byte ptr [rsp - 32], al
	mov byte ptr [rsp + 13], ah
	mov dword ptr [rsp + 232], eax
	shr eax, 24
	mov byte ptr [rsp + 12], al
	mov eax, ebp
	shl edi, 24
	mov byte ptr [rsp - 84], al
	mov byte ptr [rsp - 41], ah
	shr eax, 24
	mov byte ptr [rsp - 42], al
	mov eax, dword ptr [rsp + 228]
	mov ebp, eax
	mov byte ptr [rsp - 76], al
	mov byte ptr [rsp - 35], ah
	shr eax, 24
	mov byte ptr [rsp - 36], al
	mov eax, r15d
	shr ebp, 16
	shr r15d, 16
	mov byte ptr [rsp - 92], al
	mov byte ptr [rsp - 47], ah
	shr eax, 24
	mov byte ptr [rsp - 56], bpl
	movzx ebp, byte ptr [rsp + 12]
	mov byte ptr [rsp - 68], r15b
	mov byte ptr [rsp - 48], al
	mov eax, r10d
	movzx r10d, byte ptr [rsp + 170]
	mov byte ptr [rsp - 112], al
	mov byte ptr [rsp - 43], ah
	shr eax, 24
	mov byte ptr [rsp - 44], al
	mov eax, dword ptr [rsp + 244]
	shl ebp, 24
	shl r10d, 24
	mov r13d, eax
	mov byte ptr [rsp - 104], al
	mov byte ptr [rsp - 37], ah
	shr eax, 24
	mov byte ptr [rsp - 38], al
	mov eax, r14d
	shr r13d, 16
	movzx r14d, byte ptr [rsp - 48]
	mov byte ptr [rsp - 8], al
	mov byte ptr [rsp + 11], ah
	shr eax, 24
	mov byte ptr [rsp - 58], r13b
	mov byte ptr [rsp + 10], al
	mov eax, dword ptr [rsp + 252]
	shl r14d, 24
	mov esi, eax
	mov byte ptr [rsp - 120], al
	mov byte ptr [rsp - 49], ah
	shr eax, 24
	mov byte ptr [rsp - 50], al
	mov eax, r12d
	shr esi, 16
	movzx r12d, byte ptr [rsp + 157]
	mov byte ptr [rsp - 88], al
	mov byte ptr [rsp - 45], ah
	shr eax, 24
	mov byte ptr [rsp - 70], sil
	movzx esi, byte ptr [rsp + 214]
	mov byte ptr [rsp - 46], al
	mov eax, ebx
	shr ebx, 24
	mov byte ptr [rsp - 40], bl
	mov ebx, ecx
	shr ecx, 24
	shr eax, 16
	mov byte ptr [rsp + 8], cl
	mov ecx, dword ptr [rsp + 220]
	mov byte ptr [rsp - 60], al
	shr ebx, 16
	shl r12d, 8
	shl esi, 24
	mov byte ptr [rsp], bl
	movzx ebx, byte ptr [rsp - 37]
	or edx, esi
	shr ecx, 16
	mov byte ptr [rsp + 6], cl
	mov ecx, dword ptr [rsp + 236]
	shl ebx, 8
	shr ecx, 16
	mov byte ptr [rsp - 54], cl
	mov ecx, dword ptr [rsp + 216]
	movzx esi, byte ptr [rsp - 54]
	shr ecx, 16
	mov byte ptr [rsp + 122], cl
	mov ecx, dword ptr [rsp + 232]
	shl esi, 16
	or esi, edi
	movzx edi, byte ptr [rsp - 36]
	shr ecx, 16
	mov byte ptr [rsp + 4], cl
	mov ecx, dword ptr [rsp + 224]
	shl edi, 24
	mov eax, ecx
	mov byte ptr [rsp - 96], cl
	mov byte ptr [rsp - 51], ch
	shr ecx, 24
	shr eax, 16
	mov byte ptr [rsp - 52], cl
	movzx ecx, byte ptr [rsp + 176]
	mov byte ptr [rsp - 72], al
	movzx eax, byte ptr [rsp + 215]
	shl eax, 8
	or eax, edx
	movzx edx, byte ptr [rsp - 128]
	or eax, ecx
	movzx ecx, byte ptr [rsp - 33]
	shl ecx, 8
	or ecx, esi
	movzx esi, byte ptr [rsp + 212]
	or ecx, edx
	movzx edx, byte ptr [rsp + 204]
	add ecx, eax
	movzx eax, byte ptr [rsp + 213]
	mov byte ptr [rsp - 128], cl
	mov byte ptr [rsp - 33], ch
	mov dword ptr [rsp + 216], ecx
	shr ecx, 24
	mov byte ptr [rsp - 34], cl
	movzx ecx, byte ptr [rsp + 196]
	shl esi, 24
	shl edx, 16
	or edx, esi
	shl eax, 8
	movzx esi, byte ptr [rsp - 56]
	or eax, edx
	movzx edx, byte ptr [rsp - 35]
	or eax, ecx
	movzx ecx, byte ptr [rsp - 76]
	shl esi, 16
	or esi, edi
	shl edx, 8
	movzx edi, byte ptr [rsp + 208]
	or edx, esi
	movzx esi, byte ptr [rsp + 210]
	or edx, ecx
	movzx ecx, byte ptr [rsp + 184]
	add edx, eax
	movzx eax, byte ptr [rsp + 211]
	mov byte ptr [rsp - 76], dl
	mov byte ptr [rsp - 35], dh
	mov dword ptr [rsp + 228], edx
	shr edx, 24
	shl edi, 24
	mov byte ptr [rsp - 36], dl
	movzx edx, byte ptr [rsp + 202]
	shl esi, 24
	shl eax, 8
	shl edx, 16
	or edx, esi
	movzx esi, byte ptr [rsp - 38]
	or eax, edx
	movzx edx, byte ptr [rsp - 58]
	or eax, ecx
	movzx ecx, byte ptr [rsp - 104]
	shl esi, 24
	shl edx, 16
	or edx, esi
	movzx esi, byte ptr [rsp + 200]
	or ebx, edx
	or ebx, ecx
	movzx ecx, byte ptr [rsp + 192]
	add ebx, eax
	movzx eax, byte ptr [rsp + 209]
	shl esi, 16
	mov byte ptr [rsp - 104], bl
	mov byte ptr [rsp - 37], bh
	mov dword ptr [rsp + 224], ebx
	shr ebx, 24
	or esi, edi
	movzx edi, byte ptr [rsp - 40]
	mov byte ptr [rsp - 38], bl
	movzx ebx, byte ptr [rsp - 39]
	shl eax, 8
	or eax, esi
	movzx esi, byte ptr [rsp - 60]
	or eax, ecx
	movzx ecx, byte ptr [rsp - 80]
	shl edi, 24
	shl ebx, 8
	shl esi, 16
	or esi, edi
	movzx edi, byte ptr [rsp + 146]
	or ebx, esi
	or ebx, ecx
	movzx ecx, byte ptr [rsp + 64]
	add ebx, eax
	movzx eax, byte ptr [rsp + 175]
	shl edi, 16
	mov esi, ebx
	mov byte ptr [rsp - 80], bl
	mov byte ptr [rsp - 39], bh
	shr ebx, 24
	or edi, r8d
	movzx r8d, byte ptr [rsp + 14]
	mov byte ptr [rsp - 40], bl
	movzx ebx, byte ptr [rsp + 15]
	shr esi, 16
	mov byte ptr [rsp - 60], sil
	movzx esi, byte ptr [rsp - 34]
	shl eax, 8
	or eax, edi
	movzx edi, byte ptr [rsp + 6]
	or eax, ecx
	movzx ecx, byte ptr [rsp - 16]
	shl r8d, 24
	shl ebx, 8
	shl edi, 16
	or edi, r8d
	or ebx, edi
	movzx edi, byte ptr [rsp + 144]
	or ebx, ecx
	movzx ecx, byte ptr [rsp + 116]
	add ebx, eax
	movzx eax, byte ptr [rsp + 173]
	mov r8d, ebx
	mov byte ptr [rsp - 16], bl
	mov byte ptr [rsp + 15], bh
	shr ebx, 24
	shl edi, 16
	mov byte ptr [rsp + 14], bl
	movzx ebx, byte ptr [rsp - 41]
	shr r8d, 16
	or edi, r9d
	movzx r9d, byte ptr [rsp - 42]
	mov byte ptr [rsp + 6], r8b
	shl eax, 8
	or eax, edi
	movzx edi, byte ptr [rsp - 62]
	or eax, ecx
	movzx ecx, byte ptr [rsp - 84]
	shl ebx, 8
	shl r9d, 24
	shl edi, 16
	or edi, r9d
	or ebx, edi
	movzx edi, byte ptr [rsp + 142]
	or ebx, ecx
	movzx ecx, byte ptr [rsp + 88]
	add ebx, eax
	movzx eax, byte ptr [rsp + 171]
	mov r9d, ebx
	mov byte ptr [rsp - 84], bl
	mov byte ptr [rsp - 41], bh
	shr ebx, 24
	shl edi, 16
	mov byte ptr [rsp - 42], bl
	movzx ebx, byte ptr [rsp - 43]
	shr r9d, 16
	or edi, r10d
	movzx r10d, byte ptr [rsp - 44]
	mov byte ptr [rsp - 62], r9b
	shl eax, 8
	or eax, edi
	movzx edi, byte ptr [rsp - 64]
	or eax, ecx
	movzx ecx, byte ptr [rsp - 112]
	shl ebx, 8
	shl r10d, 24
	shl edi, 16
	or edi, r10d
	or ebx, edi
	movzx edi, byte ptr [rsp + 140]
	or ebx, ecx
	movzx ecx, byte ptr [rsp + 112]
	add ebx, eax
	movzx eax, byte ptr [rsp + 169]
	mov r10d, ebx
	mov byte ptr [rsp - 112], bl
	mov byte ptr [rsp - 43], bh
	shr ebx, 24
	shl edi, 16
	mov byte ptr [rsp - 44], bl
	movzx ebx, byte ptr [rsp - 45]
	shr r10d, 16
	or edi, r11d
	movzx r11d, byte ptr [rsp - 46]
	mov byte ptr [rsp - 64], r10b
	shl eax, 8
	or eax, edi
	movzx edi, byte ptr [rsp - 66]
	or eax, ecx
	movzx ecx, byte ptr [rsp - 88]
	shl ebx, 8
	shl r11d, 24
	shl edi, 16
	or edi, r11d
	or ebx, edi
	movzx edi, byte ptr [rsp + 138]
	or ebx, ecx
	movzx ecx, byte ptr [rsp + 48]
	add ebx, eax
	movzx eax, byte ptr [rsp + 167]
	mov r11d, ebx
	mov byte ptr [rsp - 88], bl
	mov byte ptr [rsp - 45], bh
	shr ebx, 24
	mov byte ptr [rsp - 46], bl
	movzx ebx, byte ptr [rsp + 166]
	shl edi, 16
	shr r11d, 16
	mov byte ptr [rsp - 66], r11b
	shl eax, 8
	shl ebx, 24
	or edi, ebx
	movzx ebx, byte ptr [rsp + 13]
	or eax, edi
	movzx edi, byte ptr [rsp + 4]
	or eax, ecx
	movzx ecx, byte ptr [rsp - 32]
	shl ebx, 8
	shl edi, 16
	or edi, ebp
	movzx ebp, byte ptr [rsp + 164]
	or ebx, edi
	movzx edi, byte ptr [rsp + 108]
	or ebx, ecx
	add ebx, eax
	movzx eax, byte ptr [rsp + 165]
	mov edx, ebx
	mov byte ptr [rsp - 32], bl
	mov byte ptr [rsp + 13], bh
	shr ebx, 24
	shl ebp, 24
	mov byte ptr [rsp + 12], bl
	movzx ebx, byte ptr [rsp + 136]
	shr edx, 16
	mov byte ptr [rsp + 4], dl
	shl eax, 8
	shl ebx, 16
	or ebx, ebp
	movzx ebp, byte ptr [rsp - 68]
	or eax, ebx
	movzx ebx, byte ptr [rsp - 47]
	or eax, edi
	movzx edi, byte ptr [rsp - 92]
	shl ebp, 16
	or ebp, r14d
	shl ebx, 8
	movzx r14d, byte ptr [rsp + 162]
	or ebx, ebp
	or ebx, edi
	movzx edi, byte ptr [rsp + 80]
	add ebx, eax
	movzx eax, byte ptr [rsp + 163]
	mov ebp, ebx
	mov byte ptr [rsp - 92], bl
	mov byte ptr [rsp - 47], bh
	shr ebx, 24
	shl r14d, 24
	mov byte ptr [rsp - 48], bl
	movzx ebx, byte ptr [rsp + 134]
	shr ebp, 16
	mov byte ptr [rsp - 68], bpl
	shl eax, 8
	shl ebx, 16
	or ebx, r14d
	movzx r14d, byte ptr [rsp - 70]
	or eax, ebx
	movzx ebx, byte ptr [rsp - 50]
	or eax, edi
	movzx edi, byte ptr [rsp - 120]
	shl r14d, 16
	shl ebx, 24
	or r14d, ebx
	movzx ebx, byte ptr [rsp - 49]
	shl ebx, 8
	or ebx, r14d
	or ebx, edi
	movzx edi, byte ptr [rsp + 132]
	add ebx, eax
	movzx eax, byte ptr [rsp + 104]
	mov r14d, ebx
	mov byte ptr [rsp - 120], bl
	mov byte ptr [rsp - 49], bh
	shr ebx, 24
	mov byte ptr [rsp - 50], bl
	movzx ebx, byte ptr [rsp + 160]
	shr r14d, 16
	shl edi, 16
	mov byte ptr [rsp - 70], r14b
	shl ebx, 24
	or edi, ebx
	movzx ebx, byte ptr [rsp + 161]
	shl ebx, 8
	or ebx, edi
	movzx edi, byte ptr [rsp - 72]
	or ebx, eax
	movzx eax, byte ptr [rsp - 52]
	shl edi, 16
	shl eax, 24
	or edi, eax
	movzx eax, byte ptr [rsp - 51]
	shl eax, 8
	or eax, edi
	movzx edi, byte ptr [rsp - 96]
	or eax, edi
	movzx edi, byte ptr [rsp + 158]
	add eax, ebx
	movzx ebx, byte ptr [rsp + 122]
	mov r15d, eax
	mov byte ptr [rsp - 96], al
	mov byte ptr [rsp - 51], ah
	shr eax, 24
	mov byte ptr [rsp - 52], al
	movzx eax, byte ptr [rsp + 130]
	shr r15d, 16
	shl edi, 24
	mov byte ptr [rsp - 72], r15b
	shl ebx, 16
	shl eax, 16
	or eax, edi
	movzx edi, byte ptr [rsp + 159]
	shl edi, 8
	or edi, eax
	movzx eax, byte ptr [rsp + 32]
	or edi, eax
	movzx eax, byte ptr [rsp + 150]
	shl eax, 24
	or ebx, eax
	movzx eax, byte ptr [rsp + 151]
	shl eax, 8
	or eax, ebx
	movzx ebx, byte ptr [rsp + 16]
	or eax, ebx
	movzx ebx, byte ptr [rsp + 128]
	add eax, edi
	mov edi, eax
	mov byte ptr [rsp + 16], al
	mov byte ptr [rsp + 151], ah
	shr eax, 24
	mov byte ptr [rsp + 150], al
	movzx eax, byte ptr [rsp + 156]
	shr edi, 16
	shl ebx, 16
	mov byte ptr [rsp + 122], dil
	mov rdi, qword ptr [rsp + 256]
	shl eax, 24
	or ebx, eax
	movzx eax, byte ptr [rsp + 100]
	or r12d, ebx
	movzx ebx, byte ptr [rsp + 120]
	or r12d, eax
	movzx eax, byte ptr [rsp + 148]
	shl ebx, 16
	shl eax, 24
	or ebx, eax
	movzx eax, byte ptr [rsp + 149]
	shl eax, 8
	or eax, ebx
	movzx ebx, byte ptr [rsp + 92]
	or eax, ebx
	movzx ebx, byte ptr [rsp + 126]
	add eax, r12d
	movzx r12d, byte ptr [rsp + 2]
	mov r13d, eax
	mov byte ptr [rsp + 92], al
	mov byte ptr [rsp + 149], ah
	shr eax, 24
	mov byte ptr [rsp + 148], al
	movzx eax, byte ptr [rsp + 154]
	shr r13d, 16
	shl ebx, 16
	mov byte ptr [rsp + 120], r13b
	shl r12d, 16
	shl eax, 24
	or ebx, eax
	movzx eax, byte ptr [rsp + 155]
	shl eax, 8
	or eax, ebx
	movzx ebx, byte ptr [rsp + 72]
	or eax, ebx
	movzx ebx, byte ptr [rsp + 10]
	shl ebx, 24
	or r12d, ebx
	movzx ebx, byte ptr [rsp + 11]
	shl ebx, 8
	or ebx, r12d
	movzx r12d, byte ptr [rsp - 8]
	or ebx, r12d
	movzx r12d, byte ptr [rsp + 124]
	add ebx, eax
	movzx eax, byte ptr [rsp + 153]
	mov ecx, ebx
	mov byte ptr [rsp - 8], bl
	mov byte ptr [rsp + 11], bh
	shr ebx, 24
	mov byte ptr [rsp + 10], bl
	movzx ebx, byte ptr [rsp + 152]
	shr ecx, 16
	shl r12d, 16
	mov byte ptr [rsp + 2], cl
	movzx ecx, byte ptr [rsp - 33]
	shl eax, 8
	shl ebx, 24
	or r12d, ebx
	movzx ebx, byte ptr [rsp + 96]
	or eax, r12d
	movzx r12d, byte ptr [rsp]
	or eax, ebx
	movzx ebx, byte ptr [rsp + 8]
	shl r12d, 16
	shl ebx, 24
	or r12d, ebx
	movzx ebx, byte ptr [rsp + 9]
	shl ebx, 8
	or ebx, r12d
	movzx r12d, byte ptr [rsp - 4]
	or ebx, r12d
	add ebx, eax
	mov eax, dword ptr [rsp + 216]
	mov r12d, ebx
	mov byte ptr [rsp - 4], bl
	mov byte ptr [rsp + 9], bh
	shr ebx, 24
	shr r12d, 16
	mov byte ptr [rsp + 8], bl
	mov byte ptr [rsp], r12b
	shr eax, 16
	mov byte ptr [rsp - 54], al
	mov eax, dword ptr [rsp + 228]
	movzx edx, byte ptr [rsp - 54]
	shr eax, 16
	mov byte ptr [rsp - 56], al
	mov eax, dword ptr [rsp + 224]
	shr eax, 16
	mov byte ptr [rsp - 58], al
	movzx eax, byte ptr [rsp - 128]
	mov byte ptr [rdi], al
	mov byte ptr [rdi + 1], cl
	mov byte ptr [rdi + 2], dl
	mov byte ptr [rdi + 3], sil
	movzx eax, byte ptr [rsp - 76]
	movzx ecx, byte ptr [rsp - 35]
	movzx edx, byte ptr [rsp - 56]
	movzx esi, byte ptr [rsp - 36]
	mov byte ptr [rdi + 4], al
	mov byte ptr [rdi + 5], cl
	mov byte ptr [rdi + 6], dl
	mov byte ptr [rdi + 7], sil
	movzx eax, byte ptr [rsp - 104]
	movzx ecx, byte ptr [rsp - 37]
	movzx edx, byte ptr [rsp - 58]
	movzx esi, byte ptr [rsp - 38]
	mov byte ptr [rdi + 8], al
	mov byte ptr [rdi + 9], cl
	mov byte ptr [rdi + 10], dl
	mov byte ptr [rdi + 11], sil
	movzx eax, byte ptr [rsp - 80]
	movzx ecx, byte ptr [rsp - 39]
	movzx edx, byte ptr [rsp - 60]
	movzx esi, byte ptr [rsp - 40]
	mov byte ptr [rdi + 12], al
	mov byte ptr [rdi + 13], cl
	mov byte ptr [rdi + 14], dl
	mov byte ptr [rdi + 15], sil
	movzx eax, byte ptr [rsp - 16]
	movzx ecx, byte ptr [rsp + 15]
	movzx edx, byte ptr [rsp + 6]
	movzx esi, byte ptr [rsp + 14]
	mov byte ptr [rdi + 16], al
	mov byte ptr [rdi + 17], cl
	mov byte ptr [rdi + 18], dl
	mov byte ptr [rdi + 19], sil
	movzx eax, byte ptr [rsp - 84]
	movzx ecx, byte ptr [rsp - 41]
	movzx edx, byte ptr [rsp - 62]
	movzx esi, byte ptr [rsp - 42]
	mov byte ptr [rdi + 20], al
	mov byte ptr [rdi + 21], cl
	mov byte ptr [rdi + 22], dl
	mov byte ptr [rdi + 23], sil
	movzx eax, byte ptr [rsp - 112]
	movzx ecx, byte ptr [rsp - 43]
	movzx edx, byte ptr [rsp - 64]
	movzx esi, byte ptr [rsp - 44]
	mov byte ptr [rdi + 24], al
	mov byte ptr [rdi + 25], cl
	mov byte ptr [rdi + 26], dl
	mov byte ptr [rdi + 27], sil
	movzx eax, byte ptr [rsp - 88]
	movzx ecx, byte ptr [rsp - 45]
	movzx edx, byte ptr [rsp - 66]
	movzx esi, byte ptr [rsp - 46]
	mov byte ptr [rdi + 28], al
	mov byte ptr [rdi + 29], cl
	mov byte ptr [rdi + 30], dl
	mov byte ptr [rdi + 31], sil
	movzx eax, byte ptr [rsp - 32]
	movzx ecx, byte ptr [rsp + 13]
	movzx edx, byte ptr [rsp + 4]
	movzx esi, byte ptr [rsp + 12]
	mov byte ptr [rdi + 32], al
	mov byte ptr [rdi + 33], cl
	mov byte ptr [rdi + 34], dl
	mov byte ptr [rdi + 35], sil
	movzx eax, byte ptr [rsp - 92]
	movzx ecx, byte ptr [rsp - 47]
	movzx edx, byte ptr [rsp - 68]
	movzx esi, byte ptr [rsp - 48]
	mov byte ptr [rdi + 36], al
	mov byte ptr [rdi + 37], cl
	mov byte ptr [rdi + 38], dl
	mov byte ptr [rdi + 39], sil
	movzx eax, byte ptr [rsp - 120]
	movzx ecx, byte ptr [rsp - 49]
	movzx edx, byte ptr [rsp - 70]
	movzx esi, byte ptr [rsp - 50]
	mov byte ptr [rdi + 40], al
	mov byte ptr [rdi + 41], cl
	mov byte ptr [rdi + 42], dl
	mov byte ptr [rdi + 43], sil
	movzx eax, byte ptr [rsp - 96]
	movzx ecx, byte ptr [rsp - 51]
	movzx edx, byte ptr [rsp - 72]
	movzx esi, byte ptr [rsp - 52]
	mov byte ptr [rdi + 44], al
	mov byte ptr [rdi + 45], cl
	mov byte ptr [rdi + 46], dl
	mov byte ptr [rdi + 47], sil
	movzx eax, byte ptr [rsp + 16]
	movzx ecx, byte ptr [rsp + 151]
	movzx edx, byte ptr [rsp + 122]
	movzx esi, byte ptr [rsp + 150]
	mov byte ptr [rdi + 48], al
	mov byte ptr [rdi + 49], cl
	mov byte ptr [rdi + 50], dl
	mov byte ptr [rdi + 51], sil
	movzx eax, byte ptr [rsp + 92]
	movzx ecx, byte ptr [rsp + 149]
	movzx edx, byte ptr [rsp + 120]
	movzx esi, byte ptr [rsp + 148]
	mov byte ptr [rdi + 52], al
	mov byte ptr [rdi + 53], cl
	mov byte ptr [rdi + 54], dl
	mov byte ptr [rdi + 55], sil
	movzx eax, byte ptr [rsp - 8]
	movzx ecx, byte ptr [rsp + 11]
	movzx edx, byte ptr [rsp + 2]
	movzx esi, byte ptr [rsp + 10]
	mov byte ptr [rdi + 56], al
	mov byte ptr [rdi + 57], cl
	mov byte ptr [rdi + 58], dl
	mov byte ptr [rdi + 59], sil
	movzx eax, byte ptr [rsp - 4]
	movzx ecx, byte ptr [rsp + 9]
	movzx edx, byte ptr [rsp]
	movzx esi, byte ptr [rsp + 8]
	mov byte ptr [rdi + 60], al
	mov byte ptr [rdi + 61], cl
	mov byte ptr [rdi + 62], dl
	mov byte ptr [rdi + 63], sil
	mov byte ptr [rsp + 176], 0
	mov byte ptr [rsp + 215], 0
	mov byte ptr [rsp + 206], 0
	mov byte ptr [rsp + 214], 0
	mov byte ptr [rsp + 196], 0
	mov byte ptr [rsp + 213], 0
	mov byte ptr [rsp + 204], 0
	mov byte ptr [rsp + 212], 0
	mov byte ptr [rsp + 184], 0
	mov byte ptr [rsp + 211], 0
	mov byte ptr [rsp + 202], 0
	mov byte ptr [rsp + 210], 0
	mov byte ptr [rsp + 192], 0
	mov byte ptr [rsp + 209], 0
	mov byte ptr [rsp + 200], 0
	mov byte ptr [rsp + 208], 0
	mov byte ptr [rsp + 64], 0
	mov byte ptr [rsp + 175], 0
	mov byte ptr [rsp + 146], 0
	mov byte ptr [rsp + 174], 0
	mov byte ptr [rsp + 116], 0
	mov byte ptr [rsp + 173], 0
	mov byte ptr [rsp + 144], 0
	mov byte ptr [rsp + 172], 0
	mov byte ptr [rsp + 88], 0
	mov byte ptr [rsp + 171], 0
	mov byte ptr [rsp + 142], 0
	mov byte ptr [rsp + 170], 0
	mov byte ptr [rsp + 112], 0
	mov byte ptr [rsp + 169], 0
	mov byte ptr [rsp + 140], 0
	mov byte ptr [rsp + 168], 0
	mov byte ptr [rsp + 48], 0
	mov byte ptr [rsp + 167], 0
	mov byte ptr [rsp + 138], 0
	mov byte ptr [rsp + 166], 0
	mov byte ptr [rsp + 108], 0
	mov byte ptr [rsp + 165], 0
	mov byte ptr [rsp + 136], 0
	mov byte ptr [rsp + 164], 0
	mov byte ptr [rsp + 80], 0
	mov byte ptr [rsp + 163], 0
	mov byte ptr [rsp + 134], 0
	mov byte ptr [rsp + 162], 0
	mov byte ptr [rsp + 104], 0
	mov byte ptr [rsp + 161], 0
	mov byte ptr [rsp + 132], 0
	mov byte ptr [rsp + 160], 0
	mov byte ptr [rsp + 32], 0
	mov byte ptr [rsp + 159], 0
	mov byte ptr [rsp + 130], 0
	mov byte ptr [rsp + 158], 0
	mov byte ptr [rsp + 100], 0
	mov byte ptr [rsp + 157], 0
	mov byte ptr [rsp + 128], 0
	mov byte ptr [rsp + 156], 0
	mov byte ptr [rsp + 72], 0
	mov byte ptr [rsp + 155], 0
	mov byte ptr [rsp + 126], 0
	mov byte ptr [rsp + 154], 0
	mov byte ptr [rsp + 96], 0
	mov byte ptr [rsp + 153], 0
	mov byte ptr [rsp + 124], 0
	mov byte ptr [rsp + 152], 0
	mov byte ptr [rsp - 128], 0
	mov byte ptr [rsp - 33], 0
	mov byte ptr [rsp - 54], 0
	mov byte ptr [rsp - 34], 0
	mov byte ptr [rsp - 76], 0
	mov byte ptr [rsp - 35], 0
	mov byte ptr [rsp - 56], 0
	mov byte ptr [rsp - 36], 0
	mov byte ptr [rsp - 104], 0
	mov byte ptr [rsp - 37], 0
	mov byte ptr [rsp - 58], 0
	mov byte ptr [rsp - 38], 0
	mov byte ptr [rsp - 80], 0
	mov byte ptr [rsp - 39], 0
	mov byte ptr [rsp - 60], 0
	mov byte ptr [rsp - 40], 0
	mov byte ptr [rsp - 16], 0
	mov byte ptr [rsp + 15], 0
	mov byte ptr [rsp + 6], 0
	mov byte ptr [rsp + 14], 0
	mov byte ptr [rsp - 84], 0
	mov byte ptr [rsp - 41], 0
	mov byte ptr [rsp - 62], 0
	mov byte ptr [rsp - 42], 0
	mov byte ptr [rsp - 112], 0
	mov byte ptr [rsp - 43], 0
	mov byte ptr [rsp - 64], 0
	mov byte ptr [rsp - 44], 0
	mov byte ptr [rsp - 88], 0
	mov byte ptr [rsp - 45], 0
	mov byte ptr [rsp - 66], 0
	mov byte ptr [rsp - 46], 0
	mov byte ptr [rsp - 32], 0
	mov byte ptr [rsp + 13], 0
	mov byte ptr [rsp + 4], 0
	mov byte ptr [rsp + 12], 0
	mov byte ptr [rsp - 92], 0
	mov byte ptr [rsp - 47], 0
	mov byte ptr [rsp - 68], 0
	mov byte ptr [rsp - 48], 0
	mov byte ptr [rsp - 120], 0
	mov byte ptr [rsp - 49], 0
	mov byte ptr [rsp - 70], 0
	mov byte ptr [rsp - 50], 0
	mov byte ptr [rsp - 96], 0
	mov byte ptr [rsp - 51], 0
	mov byte ptr [rsp - 72], 0
	mov byte ptr [rsp - 52], 0
	mov byte ptr [rsp + 16], 0
	mov byte ptr [rsp + 151], 0
	mov byte ptr [rsp + 122], 0
	mov byte ptr [rsp + 150], 0
	mov byte ptr [rsp + 92], 0
	mov byte ptr [rsp + 149], 0
	mov byte ptr [rsp + 120], 0
	mov byte ptr [rsp + 148], 0
	mov byte ptr [rsp - 8], 0
	mov byte ptr [rsp + 11], 0
	mov byte ptr [rsp + 2], 0
	mov byte ptr [rsp + 10], 0
	mov byte ptr [rsp - 4], 0
	mov byte ptr [rsp + 9], 0
	mov byte ptr [rsp], 0
	mov byte ptr [rsp + 8], 0
	add rsp, 264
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
	.size chacha20_block, . - chacha20_block
.endif

// Encrypts data and computes its authentication tag.
.ifndef FROM_C_chacha20_poly1305_encrypt
	.section .text.chacha20_poly1305_encrypt,"ax",@progbits
	.globl chacha20_poly1305_encrypt
	.type chacha20_poly1305_encrypt,@function
chacha20_poly1305_encrypt:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov r13, rsi
	mov r15, rdi
	mov dword ptr [rbp - 44], ecx
	mov r12, rdx
	mov rdi, r8
	mov esi, r9d
	mov ebx, r9d
	mov r14, r8
	mov rdx, r15
	mov rcx, r13
	call chacha20_xor
	mov rdi, qword ptr [rbp + 16]
	mov r8d, dword ptr [rbp - 44]
	mov rsi, r15
	mov rdx, r13
	mov rcx, r12
	mov r9, r14
	mov dword ptr [rsp], ebx
	call poly1305_aead_tag
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	int3
	.size chacha20_poly1305_encrypt, . - chacha20_poly1305_encrypt
.endif

// Verifies the tag and then decrypts the data.
.ifndef FROM_C_chacha20_poly1305_decrypt
	.section .text.chacha20_poly1305_decrypt,"ax",@progbits
	.globl chacha20_poly1305_decrypt
	.type chacha20_poly1305_decrypt,@function
chacha20_poly1305_decrypt:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	mov r13, qword ptr [rbp + 16]
	mov r15, r8
	mov r12, rdi
	mov r14, rsi
	mov r8d, ecx
	mov rcx, rdx
	mov ebx, r9d
	mov dword ptr [rsp], r9d
	lea rdi, [rbp - 64]
	mov rsi, r12
	mov rdx, r14
	mov r9, r15
	call poly1305_aead_tag
	vmovdqu xmm0, xmmword ptr [r13]
	mov eax, 4294967295
	vpxor xmm0, xmm0, xmmword ptr [rbp - 64]
	vptest xmm0, xmm0
	jne .L33b86
	mov rdi, r15
	mov esi, ebx
	mov rdx, r12
	mov rcx, r14
	call chacha20_xor
	xor eax, eax
.L33b86:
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
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size chacha20_poly1305_decrypt, . - chacha20_poly1305_decrypt
.endif

// Multiplies two Curve25519 field elements.
.ifndef FROM_C_fe25519_multiply
	.section .text.fe25519_multiply,"ax",@progbits
	.globl fe25519_multiply
	.type fe25519_multiply,@function
fe25519_multiply:
	push rbp
	push r15
	push r14
	push r13
	push r12
	push rbx
	mov r10, rdx
	mov qword ptr [rsp - 8], rdi
	mov rdx, qword ptr [rdx]
	mov rdi, qword ptr [rsi]
	mov r13, qword ptr [rsi + 24]
	mov r12, qword ptr [rsi + 32]
	mov rax, qword ptr [r10 + 24]
	mov qword ptr [rsp - 104], rdi
	mov r14, rdx
	mulx rdi, r8, rdi
	lea rcx, [rax + 8*rax]
	mov qword ptr [rsp - 32], rax
	mov qword ptr [rsp - 72], r14
	lea r11, [rax + 2*rcx]
	mov rax, qword ptr [r10 + 32]
	mov qword ptr [rsp - 112], r11
	lea rcx, [rax + 8*rax]
	mov qword ptr [rsp - 16], rax
	lea r9, [rax + 2*rcx]
	mov rax, qword ptr [rsi + 8]
	mov qword ptr [rsp - 64], r9
	mov rdx, rax
	mov qword ptr [rsp - 96], rax
	mov rax, qword ptr [r10 + 16]
	mulx rbx, r9, r9
	add r9, r8
	mov qword ptr [rsp - 88], rax
	adc rbx, rdi
	mov rdi, qword ptr [rsi + 16]
	mov rdx, rdi
	mov qword ptr [rsp - 80], rdi
	mulx rbp, r15, r11
	lea rdx, [rax + 8*rax]
	lea r11, [rax + 2*rdx]
	mov rdx, r13
	mulx rax, r8, r11
	add r15, r9
	mov r9, qword ptr [rsp - 104]
	adc rbp, rbx
	add r8, r15
	adc rax, rbp
	mov rbp, qword ptr [r10 + 8]
	lea rdx, [rbp + 8*rbp]
	lea r15, [rbp + 2*rdx]
	mov rdx, r12
	mulx r15, rcx, r15
	mov rdx, r9
	add rcx, r8
	mov r8, qword ptr [rsp - 96]
	adc r15, rax
	mulx rax, rsi, rbp
	mov qword ptr [rsp - 24], rcx
	mov rcx, r14
	mov rdx, r8
	mulx r10, rbx, r14
	mov r14, qword ptr [rsp - 64]
	mov rdx, rdi
	mov rdi, qword ptr [rsp - 112]
	add rbx, rsi
	adc r10, rax
	mulx rsi, rax, r14
	mov rdx, r13
	add rax, rbx
	adc rsi, r10
	mulx rbx, r10, rdi
	mov rdx, r12
	mulx r11, rdx, r11
	add r10, rax
	adc rbx, rsi
	add rdx, r10
	adc r11, rbx
	mov qword ptr [rsp - 48], rdx
	mov rdx, r9
	mov qword ptr [rsp - 40], r11
	mov r11, qword ptr [rsp - 88]
	mulx rax, rsi, r11
	mov rdx, r8
	mov r8, qword ptr [rsp - 80]
	mulx rbx, r10, rbp
	add r10, rsi
	mov rdx, r8
	adc rbx, rax
	mulx rsi, rax, rcx
	mov rdx, r13
	add rax, r10
	mulx rcx, r10, r14
	mov rdx, r12
	adc rsi, rbx
	add r10, rax
	adc rcx, rsi
	mulx rsi, rdx, rdi
	add rdx, r10
	mov r10, qword ptr [rsp - 96]
	mov qword ptr [rsp - 56], rdx
	mov rdx, r9
	mov r9, qword ptr [rsp - 32]
	adc rsi, rcx
	mov qword ptr [rsp - 112], rsi
	mulx rax, rcx, r9
	mov rdx, r10
	mulx rbx, rdi, r11
	mov rdx, r8
	mov r11, r8
	add rdi, rcx
	adc rbx, rax
	mulx rcx, rax, rbp
	mov rdx, r13
	add rax, rdi
	mov rdi, qword ptr [rsp - 72]
	adc rcx, rbx
	mulx rsi, r8, rdi
	mov rdx, r12
	mulx r14, rbx, r14
	mov rdx, qword ptr [rsp - 104]
	add r8, rax
	adc rsi, rcx
	add rbx, r8
	mulx rax, rcx, qword ptr [rsp - 16]
	mov rdx, r10
	adc r14, rsi
	mulx r8, rsi, r9
	mov rdx, r11
	add rsi, rcx
	mulx rcx, r10, qword ptr [rsp - 88]
	mov rdx, r13
	adc r8, rax
	mulx r11, r9, rbp
	mov rdx, r12
	mov r12, qword ptr [rsp - 24]
	mov rax, r12
	add r10, rsi
	mov rsi, r15
	adc rcx, r8
	mulx rdx, r8, rdi
	add r9, r10
	adc r11, rcx
	add r8, r9
	adc rdx, r11
	shl r15, 13
	shr rax, 51
	shr rsi, 51
	or rax, r15
	add rax, qword ptr [rsp - 48]
	adc rsi, qword ptr [rsp - 40]
	mov rcx, rax
	shr rcx, 51
	mov r9, rsi
	shl rsi, 13
	or rcx, rsi
	shr r9, 51
	add rcx, qword ptr [rsp - 56]
	adc r9, qword ptr [rsp - 112]
	mov rsi, rcx
	shr rsi, 51
	mov r10, r9
	shl r9, 13
	or rsi, r9
	shr r10, 51
	add rsi, rbx
	adc r10, r14
	mov rdi, rsi
	mov r9, r10
	shl r10, 13
	shr rdi, 51
	or rdi, r10
	shr r9, 51
	add rdi, r8
	mov r8b, 51
	adc r9, rdx
	mov rdx, rdi
	bzhi r10, r12, r8
	mov r11, r9
	shr rdx, 51
	shr r9, 51
	shl r11, 13
	or rdx, r11
	lea r11, [r9 + 8*r9]
	lea r9, [r9 + 2*r11]
	mov r11d, 19
	mulx rdx, r11, r11
	add r11, r10
	mov r10, qword ptr [rsp - 8]
	adc rdx, r9
	bzhi r9, r11, r8
	shr r11, 51
	bzhi rax, rax, r8
	bzhi rcx, rcx, r8
	shl rdx, 13
	or r11, rdx
	bzhi rdx, rsi, r8
	add r11, rax
	mov qword ptr [r10], r9
	mov qword ptr [r10 + 8], r11
	mov qword ptr [r10 + 16], rcx
	bzhi rcx, rdi, r8
	mov qword ptr [r10 + 24], rdx
	mov qword ptr [r10 + 32], rcx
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
	.size fe25519_multiply, . - fe25519_multiply
.endif

// Encrypts or decrypts a buffer with the ChaCha20 key stream.
.ifndef FROM_C_chacha20_xor
	.section .text.chacha20_xor,"ax",@progbits
	.globl chacha20_xor
	.type chacha20_xor,@function
chacha20_xor:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 120
	mov qword ptr [rbp - 160], rcx
	mov qword ptr [rbp - 152], rdx
	test esi, esi
	jle .L34015
	mov eax, esi
	mov r12, rdi
	mov r14d, esi
	mov edx, 1
	xor ecx, ecx
	mov esi, 63
	xor edi, edi
	xor r13d, r13d
	dec eax
	shr eax, 6
	inc eax
	mov dword ptr [rbp - 116], eax
	jmp .L33f2d
	.byte 0x0f,0x1f,0x40,0x00
.L33f10:
	lea eax, [rdx + 1]
	add r13, 64
	inc rcx
	add r12, 64
	add rdi, -64
	cmp edx, dword ptr [rbp - 116]
	mov edx, eax
	je .L34015
.L33f2d:
	cmp r13, r14
	mov rbx, r14
	mov qword ptr [rbp - 144], rcx
	mov rax, rcx
	mov rcx, qword ptr [rbp - 160]
	mov qword ptr [rbp - 128], rdi
	mov qword ptr [rbp - 136], rdx
	cmova rbx, r13
	lea r15, [rbx + rdi]
	lea rdi, [rbp - 112]
	cmp r15, 63
	cmovae r15, rsi
	mov rsi, qword ptr [rbp - 152]
	shl rax, 6
	sub rbx, rax
	vzeroupper
	call chacha20_block
	cmp rbx, 32
	jae .L33f90
	mov rcx, qword ptr [rbp - 144]
	xor ebx, ebx
	mov esi, 63
	jmp .L33fe2
	nop
.L33f90:
	cmp rbx, 63
	mov eax, 63
	mov ecx, 32
	mov esi, 63
	cmovae rbx, rax
	inc rbx
	mov eax, ebx
	and eax, 31
	cmove rax, rcx
	sub r15, rax
	sub rbx, rax
	xor eax, eax
	inc r15
	.byte 0x66,0x90
.L33fc0:
	vmovups ymm0, ymmword ptr [r12 + rax]
	vxorps ymm0, ymm0, ymmword ptr [rbp + rax - 112]
	vmovups ymmword ptr [r12 + rax], ymm0
	add rax, 32
	cmp r15, rax
	jne .L33fc0
	mov rcx, qword ptr [rbp - 144]
.L33fe2:
	mov rdx, qword ptr [rbp - 136]
	mov rdi, qword ptr [rbp - 128]
	nop dword ptr [rax]
.L33ff0:
	lea rax, [r13 + rbx]
	cmp rax, r14
	jae .L33f10
	movzx eax, byte ptr [rbp + rbx - 112]
	xor byte ptr [r12 + rbx], al
	inc rbx
	cmp rbx, 64
	jne .L33ff0
	jmp .L33f10
.L34015:
	mov byte ptr [rbp - 112], 0
	mov byte ptr [rbp - 111], 0
	mov byte ptr [rbp - 110], 0
	mov byte ptr [rbp - 109], 0
	mov byte ptr [rbp - 108], 0
	mov byte ptr [rbp - 107], 0
	mov byte ptr [rbp - 106], 0
	mov byte ptr [rbp - 105], 0
	mov byte ptr [rbp - 104], 0
	mov byte ptr [rbp - 103], 0
	mov byte ptr [rbp - 102], 0
	mov byte ptr [rbp - 101], 0
	mov byte ptr [rbp - 100], 0
	mov byte ptr [rbp - 99], 0
	mov byte ptr [rbp - 98], 0
	mov byte ptr [rbp - 97], 0
	mov byte ptr [rbp - 96], 0
	mov byte ptr [rbp - 95], 0
	mov byte ptr [rbp - 94], 0
	mov byte ptr [rbp - 93], 0
	mov byte ptr [rbp - 92], 0
	mov byte ptr [rbp - 91], 0
	mov byte ptr [rbp - 90], 0
	mov byte ptr [rbp - 89], 0
	mov byte ptr [rbp - 88], 0
	mov byte ptr [rbp - 87], 0
	mov byte ptr [rbp - 86], 0
	mov byte ptr [rbp - 85], 0
	mov byte ptr [rbp - 84], 0
	mov byte ptr [rbp - 83], 0
	mov byte ptr [rbp - 82], 0
	mov byte ptr [rbp - 81], 0
	mov byte ptr [rbp - 80], 0
	mov byte ptr [rbp - 79], 0
	mov byte ptr [rbp - 78], 0
	mov byte ptr [rbp - 77], 0
	mov byte ptr [rbp - 76], 0
	mov byte ptr [rbp - 75], 0
	mov byte ptr [rbp - 74], 0
	mov byte ptr [rbp - 73], 0
	mov byte ptr [rbp - 72], 0
	mov byte ptr [rbp - 71], 0
	mov byte ptr [rbp - 70], 0
	mov byte ptr [rbp - 69], 0
	mov byte ptr [rbp - 68], 0
	mov byte ptr [rbp - 67], 0
	mov byte ptr [rbp - 66], 0
	mov byte ptr [rbp - 65], 0
	mov byte ptr [rbp - 64], 0
	mov byte ptr [rbp - 63], 0
	mov byte ptr [rbp - 62], 0
	mov byte ptr [rbp - 61], 0
	mov byte ptr [rbp - 60], 0
	mov byte ptr [rbp - 59], 0
	mov byte ptr [rbp - 58], 0
	mov byte ptr [rbp - 57], 0
	mov byte ptr [rbp - 56], 0
	mov byte ptr [rbp - 55], 0
	mov byte ptr [rbp - 54], 0
	mov byte ptr [rbp - 53], 0
	mov byte ptr [rbp - 52], 0
	mov byte ptr [rbp - 51], 0
	mov byte ptr [rbp - 50], 0
	mov byte ptr [rbp - 49], 0
	add rsp, 120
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
	.size chacha20_xor, . - chacha20_xor
.endif

// Computes the Poly1305 tag over the header and ciphertext.
.ifndef FROM_C_poly1305_aead_tag
	.section .text.poly1305_aead_tag,"ax",@progbits
	.globl poly1305_aead_tag
	.type poly1305_aead_tag,@function
poly1305_aead_tag:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 168
	movsxd rbx, dword ptr [rbp + 16]
	mov r15, rcx
	mov rcx, rdx
	mov qword ptr [rbp - 184], rdi
	mov r12d, r8d
	lea rdi, [rbp - 160]
	xor edx, edx
	mov r14, r9
	mov qword ptr [rbp - 208], r12
	mov qword ptr [rbp - 200], rbx
	call chacha20_block
	mov esi, dword ptr [rbp - 156]
	mov edx, dword ptr [rbp - 160]
	mov eax, dword ptr [rbp - 152]
	mov ecx, dword ptr [rbp - 148]
	vmovaps xmm1, xmmword ptr [rbp - 144]
	vxorps xmm0, xmm0, xmm0
	mov r8d, esi
	mov edi, edx
	shr edx, 26
	shr esi, 20
	shl r8d, 6
	and edi, 67108863
	or r8d, edx
	mov edx, eax
	mov dword ptr [rbp - 96], edi
	shr eax, 14
	lea rdi, [rbp + r12 - 176]
	shl edx, 12
	and r8d, 67108611
	or edx, esi
	mov dword ptr [rbp - 92], r8d
	xor esi, esi
	and edx, 67092735
	mov dword ptr [rbp - 88], edx
	mov edx, 5128
	bextr edx, ecx, edx
	shl ecx, 18
	or ecx, eax
	and ecx, 66076671
	mov dword ptr [rbp - 84], ecx
	mov dword ptr [rbp - 80], edx
	mov edx, 16
	vmovups xmmword ptr [rbp - 76], xmm0
	mov dword ptr [rbp - 60], 0
	vmovups xmmword ptr [rbp - 56], xmm1
	sub rdx, r12
	call qword ptr [rip + memset_ptr]
	lea r13, [rbp - 176]
	mov rsi, r15
	mov rdx, r12
	mov rdi, r13
	call qword ptr [rip + memcpy_ptr]
	lea rdi, [rbp - 96]
	mov rsi, r13
	call poly1305_block
	cmp rbx, 16
	jl .L34652
	lea r15, [rbp - 96]
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L34250:
	mov rdi, r15
	mov rsi, r14
	call poly1305_block
	lea eax, [rbx - 16]
	add r14, 16
	cmp ebx, 31
	mov ebx, eax
	ja .L34250
	test eax, eax
	je .L3429b
.L3426d:
	lea r15, [rbp - 176]
	vxorps xmm0, xmm0, xmm0
	movsxd rdx, eax
	mov rsi, r14
	mov rdi, r15
	vmovaps xmmword ptr [rbp - 176], xmm0
	call qword ptr [rip + memcpy_ptr]
	lea rdi, [rbp - 96]
	mov rsi, r15
	call poly1305_block
.L3429b:
	lea rdi, [rbp - 96]
	lea rsi, [rbp - 208]
	call poly1305_block
	mov esi, dword ptr [rbp - 76]
	mov ecx, esi
	and esi, 67108863
	shr ecx, 26
	add ecx, dword ptr [rbp - 72]
	mov edx, ecx
	and ecx, 67108863
	shr edx, 26
	add edx, dword ptr [rbp - 68]
	mov r9d, edx
	and edx, 67108863
	shr r9d, 26
	add r9d, dword ptr [rbp - 64]
	mov r11d, r9d
	and r9d, 67108863
	shr r11d, 26
	add r11d, dword ptr [rbp - 60]
	mov eax, r11d
	and r11d, 67108863
	shr eax, 26
	lea eax, [rax + 4*rax]
	add eax, esi
	mov edi, eax
	and eax, 67108863
	shr edi, 26
	add edi, ecx
	mov r8d, edi
	and edi, 67108863
	shr r8d, 26
	add r8d, edx
	mov esi, r8d
	and r8d, 67108863
	shr esi, 26
	add esi, r9d
	mov r10d, esi
	and esi, 67108863
	shr r10d, 26
	add r10d, r11d
	mov ecx, r10d
	mov r9d, r10d
	shr ecx, 26
	and r9d, 67108863
	lea ecx, [rcx + 4*rcx]
	lea r12d, [rcx + rax]
	lea eax, [rax + rcx + 5]
	mov ecx, eax
	shr ecx, 26
	add ecx, edi
	mov edx, ecx
	shr edx, 26
	add edx, r8d
	mov r15d, edx
	shr r15d, 26
	add r15d, esi
	mov ebx, r15d
	shr ebx, 26
	add ebx, r9d
	mov r14d, ebx
	shr r14d, 26
	mov r9d, r14d
	dec r14d
	neg r9d
	and r8d, r14d
	and r12d, r14d
	and edi, r14d
	and esi, r14d
	and r14d, r10d
	mov r11d, r9d
	and r9d, ebx
	and r11d, 67108863
	or r9d, r14d
	and edx, r11d
	and eax, r11d
	and ecx, r11d
	and r11d, r15d
	shl r9, 40
	or edx, r8d
	or ecx, edi
	or r11d, esi
	or eax, r12d
	mov rdi, qword ptr [rbp - 48]
	mov esi, edx
	shl rcx, 26
	shl rdx, 52
	shl r11, 14
	shr esi, 12
	add rax, qword ptr [rbp - 56]
	adc rdi, 0
	add rax, rcx
	adc rdi, 0
	add rax, rdx
	mov rdx, qword ptr [rbp - 184]
	adc rdi, rsi
	add r9, r11
	add r9, rdi
	mov qword ptr [rdx], rax
	mov qword ptr [rdx + 8], r9
	mov byte ptr [rbp - 96], 0
	mov byte ptr [rbp - 95], 0
	mov byte ptr [rbp - 94], 0
	mov byte ptr [rbp - 93], 0
	mov byte ptr [rbp - 92], 0
	mov byte ptr [rbp - 91], 0
	mov byte ptr [rbp - 90], 0
	mov byte ptr [rbp - 89], 0
	mov byte ptr [rbp - 88], 0
	mov byte ptr [rbp - 87], 0
	mov byte ptr [rbp - 86], 0
	mov byte ptr [rbp - 85], 0
	mov byte ptr [rbp - 84], 0
	mov byte ptr [rbp - 83], 0
	mov byte ptr [rbp - 82], 0
	mov byte ptr [rbp - 81], 0
	mov byte ptr [rbp - 80], 0
	mov byte ptr [rbp - 79], 0
	mov byte ptr [rbp - 78], 0
	mov byte ptr [rbp - 77], 0
	mov byte ptr [rbp - 76], 0
	mov byte ptr [rbp - 75], 0
	mov byte ptr [rbp - 74], 0
	mov byte ptr [rbp - 73], 0
	mov byte ptr [rbp - 72], 0
	mov byte ptr [rbp - 71], 0
	mov byte ptr [rbp - 70], 0
	mov byte ptr [rbp - 69], 0
	mov byte ptr [rbp - 68], 0
	mov byte ptr [rbp - 67], 0
	mov byte ptr [rbp - 66], 0
	mov byte ptr [rbp - 65], 0
	mov byte ptr [rbp - 64], 0
	mov byte ptr [rbp - 63], 0
	mov byte ptr [rbp - 62], 0
	mov byte ptr [rbp - 61], 0
	mov byte ptr [rbp - 60], 0
	mov byte ptr [rbp - 59], 0
	mov byte ptr [rbp - 58], 0
	mov byte ptr [rbp - 57], 0
	mov byte ptr [rbp - 56], 0
	mov byte ptr [rbp - 55], 0
	mov byte ptr [rbp - 54], 0
	mov byte ptr [rbp - 53], 0
	mov byte ptr [rbp - 52], 0
	mov byte ptr [rbp - 51], 0
	mov byte ptr [rbp - 50], 0
	mov byte ptr [rbp - 49], 0
	mov byte ptr [rbp - 48], 0
	mov byte ptr [rbp - 47], 0
	mov byte ptr [rbp - 46], 0
	mov byte ptr [rbp - 45], 0
	mov byte ptr [rbp - 44], 0
	mov byte ptr [rbp - 43], 0
	mov byte ptr [rbp - 42], 0
	mov byte ptr [rbp - 41], 0
	mov byte ptr [rbp - 160], 0
	mov byte ptr [rbp - 159], 0
	mov byte ptr [rbp - 158], 0
	mov byte ptr [rbp - 157], 0
	mov byte ptr [rbp - 156], 0
	mov byte ptr [rbp - 155], 0
	mov byte ptr [rbp - 154], 0
	mov byte ptr [rbp - 153], 0
	mov byte ptr [rbp - 152], 0
	mov byte ptr [rbp - 151], 0
	mov byte ptr [rbp - 150], 0
	mov byte ptr [rbp - 149], 0
	mov byte ptr [rbp - 148], 0
	mov byte ptr [rbp - 147], 0
	mov byte ptr [rbp - 146], 0
	mov byte ptr [rbp - 145], 0
	mov byte ptr [rbp - 144], 0
	mov byte ptr [rbp - 143], 0
	mov byte ptr [rbp - 142], 0
	mov byte ptr [rbp - 141], 0
	mov byte ptr [rbp - 140], 0
	mov byte ptr [rbp - 139], 0
	mov byte ptr [rbp - 138], 0
	mov byte ptr [rbp - 137], 0
	mov byte ptr [rbp - 136], 0
	mov byte ptr [rbp - 135], 0
	mov byte ptr [rbp - 134], 0
	mov byte ptr [rbp - 133], 0
	mov byte ptr [rbp - 132], 0
	mov byte ptr [rbp - 131], 0
	mov byte ptr [rbp - 130], 0
	mov byte ptr [rbp - 129], 0
	mov byte ptr [rbp - 128], 0
	mov byte ptr [rbp - 127], 0
	mov byte ptr [rbp - 126], 0
	mov byte ptr [rbp - 125], 0
	mov byte ptr [rbp - 124], 0
	mov byte ptr [rbp - 123], 0
	mov byte ptr [rbp - 122], 0
	mov byte ptr [rbp - 121], 0
	mov byte ptr [rbp - 120], 0
	mov byte ptr [rbp - 119], 0
	mov byte ptr [rbp - 118], 0
	mov byte ptr [rbp - 117], 0
	mov byte ptr [rbp - 116], 0
	mov byte ptr [rbp - 115], 0
	mov byte ptr [rbp - 114], 0
	mov byte ptr [rbp - 113], 0
	mov byte ptr [rbp - 112], 0
	mov byte ptr [rbp - 111], 0
	mov byte ptr [rbp - 110], 0
	mov byte ptr [rbp - 109], 0
	mov byte ptr [rbp - 108], 0
	mov byte ptr [rbp - 107], 0
	mov byte ptr [rbp - 106], 0
	mov byte ptr [rbp - 105], 0
	mov byte ptr [rbp - 104], 0
	mov byte ptr [rbp - 103], 0
	mov byte ptr [rbp - 102], 0
	mov byte ptr [rbp - 101], 0
	mov byte ptr [rbp - 100], 0
	mov byte ptr [rbp - 99], 0
	mov byte ptr [rbp - 98], 0
	mov byte ptr [rbp - 97], 0
	add rsp, 168
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L34652:
	mov eax, ebx
	test eax, eax
	jne .L3426d
	jmp .L3429b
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
	.size poly1305_aead_tag, . - poly1305_aead_tag
.endif

// Adds one 16 byte block into the Poly1305 state.
.ifndef FROM_C_poly1305_block
	.section .text.poly1305_block,"ax",@progbits
	.globl poly1305_block
	.type poly1305_block,@function
poly1305_block:
	push rbp
	push r15
	push r14
	push r13
	push r12
	push rbx
	mov eax, dword ptr [rdi + 12]
	mov ebp, dword ptr [rsi + 4]
	mov r14d, dword ptr [rsi + 8]
	mov r9d, dword ptr [rdi]
	mov r11d, dword ptr [rdi + 8]
	mov qword ptr [rsp - 16], rdi
	lea r10d, [rax + 4*rax]
	mov qword ptr [rsp - 32], rax
	mov eax, dword ptr [rdi + 16]
	mov ebx, ebp
	mov ecx, r14d
	shr ebp, 20
	shr r14d, 14
	mov rdx, r9
	mov qword ptr [rsp - 24], r9
	shl ebx, 6
	shl ecx, 12
	mov qword ptr [rsp - 40], r10
	or ecx, ebp
	mov ebp, dword ptr [rdi + 4]
	and ecx, 67108863
	add ecx, dword ptr [rdi + 28]
	mov qword ptr [rsp - 8], rax
	lea r13d, [rax + 4*rax]
	mov eax, dword ptr [rsi]
	lea r12d, [rbp + 4*rbp]
	mov r8d, eax
	shr eax, 26
	or ebx, eax
	mov eax, dword ptr [rsi + 12]
	mov rsi, rcx
	and r8d, 67108863
	add r8d, dword ptr [rdi + 20]
	and ebx, 67108863
	add ebx, dword ptr [rdi + 24]
	imul rsi, r10
	lea r10d, [r11 + 4*r11]
	mov r15d, eax
	shr eax, 8
	shl r15d, 18
	imul rdx, r8
	or r15d, r14d
	mov r14d, dword ptr [rdi + 36]
	and r15d, 67108863
	add r15d, dword ptr [rdi + 32]
	mov rdi, r9
	lea r14d, [r14 + rax + 16777216]
	mov rax, rbx
	imul rax, r13
	imul r12, r14
	add rsi, rax
	mov rax, r15
	imul rax, r10
	imul r10, r14
	add rax, rdx
	mov rdx, r8
	add rax, rsi
	imul rdx, rbp
	mov rsi, r9
	mov r9, r11
	add r12, rax
	mov rax, rcx
	imul rsi, rbx
	imul rax, r13
	add rax, rdx
	mov rdx, r15
	imul rdx, qword ptr [rsp - 40]
	add rdx, rsi
	mov rsi, r15
	add rdx, rax
	mov rax, r8
	imul rsi, r13
	imul r13, r14
	add r10, rdx
	mov rdx, rbx
	imul rax, r11
	mov r11, r8
	imul r11, qword ptr [rsp - 32]
	imul r8, qword ptr [rsp - 8]
	imul rdx, rbp
	add rdx, rax
	mov rax, rdi
	mov rdi, qword ptr [rsp - 40]
	imul rax, rcx
	imul rdi, r14
	add rsi, rax
	mov rax, rbx
	imul rbx, qword ptr [rsp - 32]
	add rsi, rdx
	mov rdx, qword ptr [rsp - 24]
	imul rax, r9
	add rdi, rsi
	mov rsi, rcx
	imul rcx, r9
	imul rsi, rbp
	imul r14, rdx
	imul rdx, r15
	add rax, r11
	imul r15, rbp
	add rbx, r8
	add rdx, rsi
	add r15, rcx
	add rdx, rax
	add r15, rbx
	add r13, rdx
	mov rdx, r12
	add r14, r15
	and r12d, 67108863
	shr rdx, 26
	add rdx, r10
	mov rax, rdx
	and edx, 67108863
	shr rax, 26
	add rax, rdi
	mov rcx, rax
	shr rcx, 26
	add rcx, r13
	mov rsi, rcx
	shr rsi, 26
	add rsi, r14
	mov rdi, rsi
	and esi, 67108863
	shr rdi, 26
	lea rdi, [rdi + 4*rdi]
	add rdi, r12
	vmovd xmm0, edi
	shr rdi, 26
	add edi, edx
	vpinsrd xmm0, xmm0, edi, 1
	vpinsrd xmm0, xmm0, eax, 2
	mov rax, qword ptr [rsp - 16]
	vpinsrd xmm0, xmm0, ecx, 3
	vpand xmm0, xmm0, xmmword ptr [rip + online_crypto_block_ab6100]
	vmovdqu xmmword ptr [rax + 20], xmm0
	mov dword ptr [rax + 36], esi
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
	.size poly1305_block, . - poly1305_block
.endif

// Converts a hex string into bytes.
.ifndef FROM_C_decode_hex_bytes_9cfc0
	.section .text.decode_hex_bytes_9cfc0,"ax",@progbits
	.globl decode_hex_bytes_9cfc0
	.type decode_hex_bytes_9cfc0,@function
decode_hex_bytes_9cfc0:
	movzx ecx, byte ptr [rsi]
	test cl, cl
	je .L9d01c
	xor eax, eax
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L9cfd0:
	movzx edx, byte ptr [rsi + 2*rax + 1]
	test dl, dl
	je .L9d01c
	xor r8d, r8d
	cmp cl, 58
	mov r9d, edx
	setge r8b
	or r9b, 32
	lea r8d, [r8 + 8*r8]
	add r9b, -87
	add r8b, cl
	lea ecx, [rdx - 48]
	cmp dl, 58
	movzx edx, r9b
	movzx ecx, cl
	cmovl edx, ecx
	shl r8b, 4
	or r8b, dl
	mov byte ptr [rdi + rax], r8b
	movzx ecx, byte ptr [rsi + 2*rax + 2]
	inc rax
	test cl, cl
	jne .L9cfd0
.L9d01c:
	ret
	int3
	int3
	int3
	.size decode_hex_bytes_9cfc0, . - decode_hex_bytes_9cfc0
.endif

// Compares a byte buffer with the value of a hex string.
.ifndef FROM_C_matches_hex_bytes_9d020
	.section .text.matches_hex_bytes_9d020,"ax",@progbits
	.globl matches_hex_bytes_9d020
	.type matches_hex_bytes_9d020,@function
matches_hex_bytes_9d020:
	push rbp
	mov rbp, rsp
	sub rsp, 128
	movzx ecx, byte ptr [rsi]
	xor eax, eax
	test cl, cl
	je .L9d08d
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L9d040:
	movzx edx, byte ptr [rsi + 2*rax + 1]
	test dl, dl
	je .L9d08d
	xor r8d, r8d
	cmp cl, 58
	mov r9d, edx
	setge r8b
	or r9b, 32
	lea r8d, [r8 + 8*r8]
	add r9b, -87
	add r8b, cl
	lea ecx, [rdx - 48]
	cmp dl, 58
	movzx edx, r9b
	movzx ecx, cl
	cmovl edx, ecx
	shl r8b, 4
	or r8b, dl
	mov byte ptr [rbp + rax - 128], r8b
	movzx ecx, byte ptr [rsi + 2*rax + 2]
	inc rax
	test cl, cl
	jne .L9d040
.L9d08d:
	movsxd rdx, eax
	lea rsi, [rbp - 128]
	call qword ptr [rip + memcmp_ptr]
	xor ecx, ecx
	test eax, eax
	sete cl
	mov eax, ecx
	add rsp, 128
	pop rbp
	ret
	int3
	int3
	int3
	int3
	.size matches_hex_bytes_9d020, . - matches_hex_bytes_9d020
.endif

// Computes an X25519 shared secret or public key.
.ifndef FROM_C_x25519_scalar_multiply_9d0b0
	.section .text.x25519_scalar_multiply_9d0b0,"ax",@progbits
	.globl x25519_scalar_multiply_9d0b0
	.type x25519_scalar_multiply_9d0b0,@function
x25519_scalar_multiply_9d0b0:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	and rsp, -32
	sub rsp, 1056
	vxorps xmm0, xmm0, xmm0
	mov qword ptr [rsp + 48], 0
	mov qword ptr [rsp + 96], 0
	mov qword ptr [rsp + 192], 0
	mov qword ptr [rsp + 760], rdi
	mov cl, 51
	xor r14d, r14d
	vmovups ymmword ptr [rsp + 16], ymm0
	vmovups ymmword ptr [rsp + 160], ymm0
	mov qword ptr [rsp + 16], 1
	vmovups ymmword ptr [rsp + 64], ymm0
	mov qword ptr [rsp + 160], 1
	vmovdqu ymm0, ymmword ptr [rsi]
	vmovdqu ymmword ptr [rsp + 304], ymm0
	and byte ptr [rsp + 304], -8
	movzx eax, byte ptr [rsp + 335]
	and al, 63
	or al, 64
	mov byte ptr [rsp + 335], al
	mov rsi, qword ptr [rdx]
	mov rdi, qword ptr [rdx + 8]
	mov rax, qword ptr [rdx + 16]
	mov rdx, qword ptr [rdx + 24]
	mov r9, rdi
	bzhi r8, rsi, rcx
	shr rsi, 51
	shr rdi, 38
	shl r9, 13
	mov qword ptr [rsp + 720], r8
	mov r8, rax
	shr rax, 25
	or r9, rsi
	shl r8, 26
	bzhi rsi, r9, rcx
	or r8, rdi
	mov qword ptr [rsp + 728], rsi
	bzhi rsi, r8, rcx
	mov qword ptr [rsp + 736], rsi
	mov esi, 13068
	bextr rsi, rdx, rsi
	shl rdx, 39
	or rdx, rax
	mov qword ptr [rsp + 144], rsi
	bzhi rax, rdx, rcx
	mov ecx, 254
	mov qword ptr [rsp + 744], rax
	mov qword ptr [rsp + 752], rsi
	mov rdx, qword ptr [rsp + 728]
	mov rax, qword ptr [rsp + 720]
	mov rsi, qword ptr [rsp + 736]
	mov qword ptr [rsp + 120], rdx
	mov rdx, qword ptr [rsp + 744]
	mov qword ptr [rsp + 112], rax
	mov qword ptr [rsp + 128], rsi
	mov qword ptr [rsp + 136], rdx
	.byte 0x0f,0x1f,0x40,0x00
.L9d210:
	mov dword ptr [rsp + 712], ecx
	shr ecx, 3
	vmovdqu ymm1, ymmword ptr [rsp + 112]
	mov rax, r14
	vmovdqu ymm0, ymmword ptr [rsp + 16]
	mov rsi, qword ptr [rsp + 144]
	mov rbx, qword ptr [rsp + 48]
	mov r15, qword ptr [rsp + 96]
	movzx ecx, byte ptr [rsp + rcx + 304]
	mov edx, dword ptr [rsp + 712]
	and dl, 7
	mov r13, rsi
	shrx r14d, ecx, edx
	mov rdx, qword ptr [rsp + 192]
	xor r13, rbx
	and r14d, 1
	xor rax, r14
	neg rax
	vmovdqa ymmword ptr [rsp + 800], ymm1
	vpxor ymm1, ymm1, ymm0
	vmovq xmm2, rax
	mov r12, rdx
	and r13, rax
	xor r12, r15
	xor rbx, r13
	xor r13, rsi
	and r12, rax
	vpbroadcastq ymm2, xmm2
	xor r15, r12
	xor r12, rdx
	lea rcx, [r15 + rbx]
	vpand ymm1, ymm1, ymm2
	mov qword ptr [rsp + 288], rcx
	vpxor ymm0, ymm1, ymm0
	vmovdqa ymmword ptr [rsp + 768], ymm1
	vmovdqu ymm1, ymmword ptr [rsp + 160]
	vmovdqa ymmword ptr [rsp + 832], ymm0
	vmovq rax, xmm0
	vmovdqu ymmword ptr [rsp + 16], ymm0
	vpextrq r8, xmm0, 1
	vextracti128 xmm0, ymm0, 1
	vmovq rdx, xmm0
	vpextrq rsi, xmm0, 1
	vmovdqu ymm0, ymmword ptr [rsp + 64]
	vmovdqa ymmword ptr [rsp + 864], ymm1
	vpxor ymm1, ymm1, ymm0
	vpand ymm1, ymm1, ymm2
	vpxor ymm0, ymm1, ymm0
	vmovdqa ymmword ptr [rsp + 992], ymm1
	vmovq rdi, xmm0
	vpextrq r10, xmm0, 1
	vmovdqa ymmword ptr [rsp + 960], ymm0
	vmovdqu ymmword ptr [rsp + 64], ymm0
	vextracti128 xmm0, ymm0, 1
	vmovq r9, xmm0
	add r10, r8
	vpextrq r8, xmm0, 1
	add rdi, rax
	add r9, rdx
	lea rdx, [rsp + 256]
	mov qword ptr [rsp + 256], rdi
	lea rdi, [rsp + 384]
	mov qword ptr [rsp + 264], r10
	add r8, rsi
	mov rsi, rdx
	mov qword ptr [rsp + 272], r9
	mov qword ptr [rsp + 280], r8
	vzeroupper
	call fe25519_multiply_a0760
	vmovdqa ymm0, ymmword ptr [rsp + 832]
	vmovdqa ymm1, ymmword ptr [rip + online_crypto_block_aec840]
	movabs rax, 9007199254740988
	lea rdi, [rsp + 336]
	vpsubq ymm0, ymm0, ymmword ptr [rsp + 960]
	add rbx, rax
	sub rbx, r15
	lea r15, [rsp + 672]
	mov rsi, r15
	mov rdx, r15
	vpaddq ymm0, ymm0, ymm1
	vmovdqu ymmword ptr [rsp + 672], ymm0
	mov qword ptr [rsp + 704], rbx
	vzeroupper
	call fe25519_multiply_a0760
	vmovdqu ymm0, ymmword ptr [rsp + 384]
	vmovdqa ymm3, ymmword ptr [rip + online_crypto_block_aec840]
	vmovdqa ymm1, ymmword ptr [rsp + 992]
	mov rbx, qword ptr [rsp + 416]
	movabs rcx, 9007199254740988
	lea rdi, [rsp + 480]
	lea rsi, [rsp + 528]
	lea rdx, [rsp + 256]
	vpxor ymm1, ymm1, ymmword ptr [rsp + 864]
	lea rax, [rbx + rcx]
	sub rax, qword ptr [rsp + 368]
	vmovdqa ymmword ptr [rsp + 832], ymm0
	vpsubq ymm0, ymm0, ymmword ptr [rsp + 336]
	vmovdqu ymmword ptr [rsp + 160], ymm1
	vpaddq ymm0, ymm0, ymm3
	vmovdqu ymmword ptr [rsp + 624], ymm0
	vmovdqa ymm0, ymmword ptr [rsp + 768]
	mov qword ptr [rsp + 656], rax
	lea rax, [r12 + r13]
	add r13, rcx
	vpxor ymm0, ymm0, ymmword ptr [rsp + 800]
	sub r13, r12
	vpaddq ymm2, ymm1, ymm0
	vmovdqu ymmword ptr [rsp + 112], ymm0
	vpsubq ymm0, ymm0, ymm1
	vpaddq ymm0, ymm0, ymm3
	vmovdqu ymmword ptr [rsp + 576], ymm2
	mov qword ptr [rsp + 608], rax
	vmovdqu ymmword ptr [rsp + 528], ymm0
	mov qword ptr [rsp + 560], r13
	vzeroupper
	call fe25519_multiply_a0760
	lea rdi, [rsp + 432]
	lea rsi, [rsp + 576]
	mov rdx, r15
	call fe25519_multiply_a0760
	vmovdqu ymm1, ymmword ptr [rsp + 480]
	vmovdqu ymm0, ymmword ptr [rsp + 432]
	mov r15, qword ptr [rsp + 512]
	mov r12, qword ptr [rsp + 464]
	lea r13, [rsp + 208]
	lea rdi, [rsp + 112]
	mov rsi, r13
	mov rdx, r13
	lea rax, [r12 + r15]
	mov qword ptr [rsp + 240], rax
	vmovdqa ymmword ptr [rsp + 800], ymm0
	vpaddq ymm0, ymm0, ymm1
	vmovdqa ymmword ptr [rsp + 768], ymm1
	vmovdqu ymmword ptr [rsp + 208], ymm0
	vzeroupper
	call fe25519_multiply_a0760
	vmovdqa ymm0, ymmword ptr [rsp + 768]
	movabs rax, 9007199254740988
	mov rdi, r13
	mov rsi, r13
	mov rdx, r13
	vpsubq ymm0, ymm0, ymmword ptr [rsp + 800]
	add r15, rax
	vpaddq ymm0, ymm0, ymmword ptr [rip + online_crypto_block_aec840]
	sub r15, r12
	vmovdqu ymmword ptr [rsp + 208], ymm0
	mov qword ptr [rsp + 240], r15
	vzeroupper
	call fe25519_multiply_a0760
	lea rdi, [rsp + 160]
	lea rsi, [rsp + 720]
	mov rdx, r13
	call fe25519_multiply_a0760
	lea rdi, [rsp + 16]
	lea rsi, [rsp + 384]
	lea rdx, [rsp + 336]
	call fe25519_multiply_a0760
	lea r15, [rsp + 624]
	mov rdi, r13
	lea rsi, [rip + online_crypto_data_b487c0]
	mov rdx, r15
	call fe25519_multiply_a0760
	vmovdqa ymm0, ymmword ptr [rsp + 832]
	lea rdi, [rsp + 64]
	mov rsi, r15
	mov rdx, r13
	vpaddq ymm0, ymm0, ymmword ptr [rsp + 208]
	vmovdqu ymmword ptr [rsp + 208], ymm0
	add qword ptr [rsp + 240], rbx
	vzeroupper
	call fe25519_multiply_a0760
	mov ecx, dword ptr [rsp + 712]
	add ecx, -1
	jb .L9d210
	vmovdqu ymm0, ymmword ptr [rsp + 16]
	vmovdqu ymm1, ymmword ptr [rsp + 112]
	neg r14
	mov r15d, 253
	lea rbx, [rsp + 912]
	vmovq xmm3, r14
	vpbroadcastq ymm3, xmm3
	vpxor ymm2, ymm1, ymm0
	vpand ymm2, ymm2, ymm3
	vpxor ymm0, ymm2, ymm0
	vmovdqu ymmword ptr [rsp + 16], ymm0
	vpxor ymm0, ymm2, ymm1
	vmovdqu ymm1, ymmword ptr [rsp + 160]
	vmovdqu ymmword ptr [rsp + 112], ymm0
	vmovdqu ymm0, ymmword ptr [rsp + 64]
	mov rax, qword ptr [rsp + 48]
	mov rcx, qword ptr [rsp + 144]
	mov rdx, rcx
	xor rdx, rax
	and rdx, r14
	vpxor ymm2, ymm1, ymm0
	xor rax, rdx
	xor rdx, rcx
	vpand ymm2, ymm2, ymm3
	mov qword ptr [rsp + 48], rax
	mov qword ptr [rsp + 144], rdx
	vpxor ymm0, ymm2, ymm0
	vmovdqu ymmword ptr [rsp + 64], ymm0
	vpxor ymm0, ymm2, ymm1
	vmovdqu ymmword ptr [rsp + 160], ymm0
	mov rax, qword ptr [rsp + 96]
	mov rcx, qword ptr [rsp + 192]
	mov rdx, rcx
	xor rdx, rax
	and rdx, r14
	lea r14, [rsp + 64]
	xor rax, rdx
	xor rdx, rcx
	mov qword ptr [rsp + 96], rax
	mov qword ptr [rsp + 192], rdx
	mov qword ptr [rsp + 944], rax
	vmovups ymm0, ymmword ptr [rsp + 64]
	vmovups ymmword ptr [rsp + 912], ymm0
	jmp .L9d706
	nop dword ptr [rax]
.L9d700:
	add r15d, -1
	jae .L9d733
.L9d706:
	mov rdi, rbx
	mov rsi, rbx
	mov rdx, rbx
	vzeroupper
	call fe25519_multiply_a0760
	cmp r15d, 2
	je .L9d700
	cmp r15d, 4
	je .L9d700
	mov rdi, rbx
	mov rsi, rbx
	mov rdx, r14
	call fe25519_multiply_a0760
	jmp .L9d700
.L9d733:
	vmovups ymm0, ymmword ptr [rsp + 912]
	mov rax, qword ptr [rsp + 944]
	lea rdi, [rsp + 16]
	lea rdx, [rsp + 64]
	mov rsi, rdi
	mov qword ptr [rsp + 96], rax
	vmovups ymmword ptr [rsp + 64], ymm0
	vzeroupper
	call fe25519_multiply_a0760
	mov rsi, qword ptr [rsp + 16]
	mov al, 51
	movabs r15, 9223372036854771712
	bzhi rdx, rsi, rax
	shr rsi, 51
	add rsi, qword ptr [rsp + 24]
	bzhi rcx, rsi, rax
	shr rsi, 51
	add rsi, qword ptr [rsp + 32]
	mov r8, rsi
	bzhi rdi, rsi, rax
	shr r8, 51
	add r8, qword ptr [rsp + 40]
	bzhi rsi, r8, rax
	shr r8, 51
	add r8, qword ptr [rsp + 48]
	bzhi r9, r8, rax
	shr r8, 51
	lea r10, [r8 + 8*r8]
	lea r8, [r8 + 2*r10]
	add r8, rdx
	bzhi rdx, r8, rax
	shr r8, 51
	add r8, rcx
	bzhi rcx, r8, rax
	shr r8, 51
	add r8, rdi
	bzhi rdi, r8, rax
	shr r8, 51
	add r8, rsi
	bzhi r10, r8, rax
	shr r8, 51
	add r8, r9
	bzhi r9, r8, rax
	shr r8, 51
	lea rsi, [r8 + 8*r8]
	lea rsi, [r8 + 2*rsi]
	add rsi, rdx
	bzhi r8, rsi, rax
	shr rsi, 51
	add rsi, rcx
	bzhi rcx, rsi, rax
	shr rsi, 51
	add rsi, rdi
	bzhi rdx, rsi, rax
	shr rsi, 51
	add rsi, r10
	bzhi r11, rsi, rax
	shr rsi, 51
	add rsi, r9
	mov rdi, rsi
	bzhi r10, rsi, rax
	shr rdi, 51
	lea r9, [rdi + 8*rdi]
	lea rdi, [rdi + 2*r9]
	lea r9, [rdi + r8]
	lea rdi, [r8 + rdi + 19]
	shr rdi, 51
	add rdi, rcx
	shr rdi, 51
	add rdi, rdx
	shr rdi, 51
	add rdi, r11
	shr rdi, 51
	add rdi, r10
	shr rdi, 51
	lea r8, [rdi + 8*rdi]
	lea r10, [rdi + 2*r8]
	add r10, r9
	mov r14, r10
	bzhi r12, r10, rax
	mov r8, r10
	mov qword ptr [rsp + 800], r10
	mov qword ptr [rsp + 768], r10
	mov qword ptr [rsp + 864], r10
	shr r14, 51
	shr r8, 16
	add r14, rcx
	mov rbx, r14
	mov rdi, r14
	shr rbx, 51
	shl rdi, 51
	add rbx, rdx
	or r12, rdi
	shr rdi, 56
	mov r9, rbx
	mov rdx, rbx
	shr r9, 51
	shl rdx, 38
	add r9, r11
	mov r11, r10
	mov rcx, r9
	mov r13, r9
	shr r11, 32
	shr rcx, 51
	shr r13, 39
	add rcx, rsi
	mov qword ptr [rsp + 712], r13
	and r13d, 4095
	mov rsi, rbx
	mov rax, rcx
	mov qword ptr [rsp + 832], rcx
	shr rsi, 26
	shl rax, 12
	and r15, rax
	mov al, 38
	or r13, r15
	shr r15, 56
	or r10d, r15d
	mov r15, r14
	shr r15, 13
	bzhi rcx, r15, rax
	mov rax, qword ptr [rsp + 760]
	or r15d, r10d
	mov r10, r9
	shr r9, 7
	or r15d, esi
	and esi, 33554431
	shl r10, 25
	or rcx, rdx
	or rsi, r10
	mov qword ptr [rax], r12
	mov qword ptr [rax + 8], rcx
	mov qword ptr [rax + 16], rsi
	mov qword ptr [rax + 24], r13
	mov rax, qword ptr [rsp + 800]
	shr r12, 48
	shr rcx, 32
	shr rsi, 24
	shr r13, 8
	or r9d, esi
	shr rax, 8
	or eax, r8d
	mov r8, rax
	mov rax, qword ptr [rsp + 768]
	shr rax, 24
	or r11d, eax
	mov rax, qword ptr [rsp + 864]
	or r11d, r8d
	mov r8, rdx
	shr r8, 48
	shr rax, 40
	or eax, r11d
	mov r11, r14
	or edi, eax
	shr r11, 21
	mov rax, r10
	or edi, r12d
	mov r12, r14
	shr r14, 37
	shr rax, 40
	shr r12, 29
	or r12d, r11d
	or r14d, r12d
	or r14d, edi
	mov rdi, rdx
	shr rdx, 56
	shr rdi, 40
	or ecx, r14d
	or r8d, edi
	or edx, r8d
	or edx, ecx
	mov rcx, rbx
	shr rbx, 42
	shr rcx, 34
	or ebx, ecx
	mov rcx, r10
	shr r10, 56
	or ebx, edx
	mov rdx, qword ptr [rsp + 832]
	shr rcx, 48
	or ecx, eax
	or r9d, ebx
	or r10d, ecx
	or r10d, r9d
	mov rax, rdx
	mov rcx, rdx
	or r13d, r10d
	shr rax, 4
	shr rcx, 12
	or ecx, eax
	mov rax, rdx
	shr rax, 20
	or eax, ecx
	mov rcx, rdx
	shr rdx, 36
	shr rcx, 28
	or ecx, eax
	xor eax, eax
	or edx, ecx
	mov rcx, qword ptr [rsp + 712]
	mov byte ptr [rsp + 304], 0
	mov byte ptr [rsp + 305], 0
	mov byte ptr [rsp + 306], 0
	mov byte ptr [rsp + 307], 0
	mov byte ptr [rsp + 308], 0
	mov byte ptr [rsp + 309], 0
	mov byte ptr [rsp + 310], 0
	mov byte ptr [rsp + 311], 0
	mov byte ptr [rsp + 312], 0
	mov byte ptr [rsp + 313], 0
	mov byte ptr [rsp + 314], 0
	mov byte ptr [rsp + 315], 0
	mov byte ptr [rsp + 316], 0
	mov byte ptr [rsp + 317], 0
	mov byte ptr [rsp + 318], 0
	mov byte ptr [rsp + 319], 0
	mov byte ptr [rsp + 320], 0
	mov byte ptr [rsp + 321], 0
	mov byte ptr [rsp + 322], 0
	mov byte ptr [rsp + 323], 0
	mov byte ptr [rsp + 324], 0
	mov byte ptr [rsp + 325], 0
	mov byte ptr [rsp + 326], 0
	mov byte ptr [rsp + 327], 0
	mov byte ptr [rsp + 328], 0
	mov byte ptr [rsp + 329], 0
	mov byte ptr [rsp + 330], 0
	mov byte ptr [rsp + 331], 0
	mov byte ptr [rsp + 332], 0
	mov byte ptr [rsp + 333], 0
	mov byte ptr [rsp + 334], 0
	mov byte ptr [rsp + 335], 0
	mov byte ptr [rsp + 16], 0
	mov byte ptr [rsp + 17], 0
	mov byte ptr [rsp + 18], 0
	mov byte ptr [rsp + 19], 0
	mov byte ptr [rsp + 20], 0
	mov byte ptr [rsp + 21], 0
	mov byte ptr [rsp + 22], 0
	mov byte ptr [rsp + 23], 0
	mov byte ptr [rsp + 24], 0
	mov byte ptr [rsp + 25], 0
	mov byte ptr [rsp + 26], 0
	mov byte ptr [rsp + 27], 0
	mov byte ptr [rsp + 28], 0
	mov byte ptr [rsp + 29], 0
	mov byte ptr [rsp + 30], 0
	mov byte ptr [rsp + 31], 0
	mov byte ptr [rsp + 32], 0
	mov byte ptr [rsp + 33], 0
	mov byte ptr [rsp + 34], 0
	mov byte ptr [rsp + 35], 0
	mov byte ptr [rsp + 36], 0
	mov byte ptr [rsp + 37], 0
	mov byte ptr [rsp + 38], 0
	mov byte ptr [rsp + 39], 0
	mov byte ptr [rsp + 40], 0
	mov byte ptr [rsp + 41], 0
	mov byte ptr [rsp + 42], 0
	mov byte ptr [rsp + 43], 0
	mov byte ptr [rsp + 44], 0
	mov byte ptr [rsp + 45], 0
	mov byte ptr [rsp + 46], 0
	mov byte ptr [rsp + 47], 0
	mov byte ptr [rsp + 48], 0
	mov byte ptr [rsp + 49], 0
	mov byte ptr [rsp + 50], 0
	mov byte ptr [rsp + 51], 0
	mov byte ptr [rsp + 52], 0
	mov byte ptr [rsp + 53], 0
	mov byte ptr [rsp + 54], 0
	mov byte ptr [rsp + 55], 0
	mov byte ptr [rsp + 64], 0
	mov byte ptr [rsp + 65], 0
	mov byte ptr [rsp + 66], 0
	mov byte ptr [rsp + 67], 0
	mov byte ptr [rsp + 68], 0
	mov byte ptr [rsp + 69], 0
	mov byte ptr [rsp + 70], 0
	mov byte ptr [rsp + 71], 0
	mov byte ptr [rsp + 72], 0
	mov byte ptr [rsp + 73], 0
	mov byte ptr [rsp + 74], 0
	mov byte ptr [rsp + 75], 0
	mov byte ptr [rsp + 76], 0
	mov byte ptr [rsp + 77], 0
	mov byte ptr [rsp + 78], 0
	mov byte ptr [rsp + 79], 0
	mov byte ptr [rsp + 80], 0
	mov byte ptr [rsp + 81], 0
	mov byte ptr [rsp + 82], 0
	mov byte ptr [rsp + 83], 0
	mov byte ptr [rsp + 84], 0
	mov byte ptr [rsp + 85], 0
	mov byte ptr [rsp + 86], 0
	mov byte ptr [rsp + 87], 0
	mov byte ptr [rsp + 88], 0
	mov byte ptr [rsp + 89], 0
	mov byte ptr [rsp + 90], 0
	mov byte ptr [rsp + 91], 0
	mov byte ptr [rsp + 92], 0
	mov byte ptr [rsp + 93], 0
	mov byte ptr [rsp + 94], 0
	mov byte ptr [rsp + 95], 0
	mov byte ptr [rsp + 96], 0
	mov byte ptr [rsp + 97], 0
	mov byte ptr [rsp + 98], 0
	mov byte ptr [rsp + 99], 0
	mov byte ptr [rsp + 100], 0
	mov byte ptr [rsp + 101], 0
	mov byte ptr [rsp + 102], 0
	mov byte ptr [rsp + 103], 0
	mov byte ptr [rsp + 112], 0
	mov byte ptr [rsp + 113], 0
	mov byte ptr [rsp + 114], 0
	mov byte ptr [rsp + 115], 0
	mov byte ptr [rsp + 116], 0
	mov byte ptr [rsp + 117], 0
	mov byte ptr [rsp + 118], 0
	mov byte ptr [rsp + 119], 0
	mov byte ptr [rsp + 120], 0
	mov byte ptr [rsp + 121], 0
	mov byte ptr [rsp + 122], 0
	mov byte ptr [rsp + 123], 0
	mov byte ptr [rsp + 124], 0
	mov byte ptr [rsp + 125], 0
	mov byte ptr [rsp + 126], 0
	mov byte ptr [rsp + 127], 0
	mov byte ptr [rsp + 128], 0
	mov byte ptr [rsp + 129], 0
	mov byte ptr [rsp + 130], 0
	mov byte ptr [rsp + 131], 0
	mov byte ptr [rsp + 132], 0
	mov byte ptr [rsp + 133], 0
	mov byte ptr [rsp + 134], 0
	mov byte ptr [rsp + 135], 0
	mov byte ptr [rsp + 136], 0
	mov byte ptr [rsp + 137], 0
	mov byte ptr [rsp + 138], 0
	mov byte ptr [rsp + 139], 0
	mov byte ptr [rsp + 140], 0
	mov byte ptr [rsp + 141], 0
	mov byte ptr [rsp + 142], 0
	mov byte ptr [rsp + 143], 0
	mov byte ptr [rsp + 144], 0
	mov byte ptr [rsp + 145], 0
	mov byte ptr [rsp + 146], 0
	mov byte ptr [rsp + 147], 0
	mov byte ptr [rsp + 148], 0
	mov byte ptr [rsp + 149], 0
	mov byte ptr [rsp + 150], 0
	mov byte ptr [rsp + 151], 0
	mov byte ptr [rsp + 160], 0
	mov byte ptr [rsp + 161], 0
	mov byte ptr [rsp + 162], 0
	mov byte ptr [rsp + 163], 0
	mov byte ptr [rsp + 164], 0
	mov byte ptr [rsp + 165], 0
	mov byte ptr [rsp + 166], 0
	mov byte ptr [rsp + 167], 0
	mov byte ptr [rsp + 168], 0
	mov byte ptr [rsp + 169], 0
	mov byte ptr [rsp + 170], 0
	mov byte ptr [rsp + 171], 0
	mov byte ptr [rsp + 172], 0
	mov byte ptr [rsp + 173], 0
	mov byte ptr [rsp + 174], 0
	mov byte ptr [rsp + 175], 0
	mov byte ptr [rsp + 176], 0
	mov byte ptr [rsp + 177], 0
	mov byte ptr [rsp + 178], 0
	mov byte ptr [rsp + 179], 0
	mov byte ptr [rsp + 180], 0
	mov byte ptr [rsp + 181], 0
	mov byte ptr [rsp + 182], 0
	mov byte ptr [rsp + 183], 0
	mov byte ptr [rsp + 184], 0
	mov byte ptr [rsp + 185], 0
	mov byte ptr [rsp + 186], 0
	mov byte ptr [rsp + 187], 0
	mov byte ptr [rsp + 188], 0
	mov byte ptr [rsp + 189], 0
	mov byte ptr [rsp + 190], 0
	mov byte ptr [rsp + 191], 0
	mov byte ptr [rsp + 192], 0
	mov byte ptr [rsp + 193], 0
	mov byte ptr [rsp + 194], 0
	mov byte ptr [rsp + 195], 0
	mov byte ptr [rsp + 196], 0
	mov byte ptr [rsp + 197], 0
	mov byte ptr [rsp + 198], 0
	mov byte ptr [rsp + 199], 0
	mov byte ptr [rsp + 256], 0
	mov byte ptr [rsp + 257], 0
	mov byte ptr [rsp + 258], 0
	mov byte ptr [rsp + 259], 0
	mov byte ptr [rsp + 260], 0
	mov byte ptr [rsp + 261], 0
	mov byte ptr [rsp + 262], 0
	mov byte ptr [rsp + 263], 0
	mov byte ptr [rsp + 264], 0
	mov byte ptr [rsp + 265], 0
	mov byte ptr [rsp + 266], 0
	mov byte ptr [rsp + 267], 0
	mov byte ptr [rsp + 268], 0
	mov byte ptr [rsp + 269], 0
	mov byte ptr [rsp + 270], 0
	mov byte ptr [rsp + 271], 0
	mov byte ptr [rsp + 272], 0
	mov byte ptr [rsp + 273], 0
	mov byte ptr [rsp + 274], 0
	mov byte ptr [rsp + 275], 0
	mov byte ptr [rsp + 276], 0
	mov byte ptr [rsp + 277], 0
	mov byte ptr [rsp + 278], 0
	mov byte ptr [rsp + 279], 0
	mov byte ptr [rsp + 280], 0
	mov byte ptr [rsp + 281], 0
	mov byte ptr [rsp + 282], 0
	mov byte ptr [rsp + 283], 0
	mov byte ptr [rsp + 284], 0
	mov byte ptr [rsp + 285], 0
	mov byte ptr [rsp + 286], 0
	mov byte ptr [rsp + 287], 0
	mov byte ptr [rsp + 288], 0
	mov byte ptr [rsp + 289], 0
	mov byte ptr [rsp + 290], 0
	mov byte ptr [rsp + 291], 0
	mov byte ptr [rsp + 292], 0
	mov byte ptr [rsp + 293], 0
	mov byte ptr [rsp + 294], 0
	mov byte ptr [rsp + 295], 0
	mov byte ptr [rsp + 384], 0
	mov byte ptr [rsp + 385], 0
	mov byte ptr [rsp + 386], 0
	mov byte ptr [rsp + 387], 0
	mov byte ptr [rsp + 388], 0
	mov byte ptr [rsp + 389], 0
	mov byte ptr [rsp + 390], 0
	mov byte ptr [rsp + 391], 0
	mov byte ptr [rsp + 392], 0
	mov byte ptr [rsp + 393], 0
	mov byte ptr [rsp + 394], 0
	mov byte ptr [rsp + 395], 0
	mov byte ptr [rsp + 396], 0
	mov byte ptr [rsp + 397], 0
	mov byte ptr [rsp + 398], 0
	mov byte ptr [rsp + 399], 0
	mov byte ptr [rsp + 400], 0
	mov byte ptr [rsp + 401], 0
	mov byte ptr [rsp + 402], 0
	mov byte ptr [rsp + 403], 0
	mov byte ptr [rsp + 404], 0
	mov byte ptr [rsp + 405], 0
	mov byte ptr [rsp + 406], 0
	mov byte ptr [rsp + 407], 0
	mov byte ptr [rsp + 408], 0
	mov byte ptr [rsp + 409], 0
	mov byte ptr [rsp + 410], 0
	mov byte ptr [rsp + 411], 0
	mov byte ptr [rsp + 412], 0
	mov byte ptr [rsp + 413], 0
	mov byte ptr [rsp + 414], 0
	mov byte ptr [rsp + 415], 0
	mov byte ptr [rsp + 416], 0
	mov byte ptr [rsp + 417], 0
	mov byte ptr [rsp + 418], 0
	mov byte ptr [rsp + 419], 0
	mov byte ptr [rsp + 420], 0
	mov byte ptr [rsp + 421], 0
	mov byte ptr [rsp + 422], 0
	mov byte ptr [rsp + 423], 0
	mov byte ptr [rsp + 672], 0
	mov byte ptr [rsp + 673], 0
	mov byte ptr [rsp + 674], 0
	mov byte ptr [rsp + 675], 0
	mov byte ptr [rsp + 676], 0
	mov byte ptr [rsp + 677], 0
	mov byte ptr [rsp + 678], 0
	mov byte ptr [rsp + 679], 0
	mov byte ptr [rsp + 680], 0
	mov byte ptr [rsp + 681], 0
	mov byte ptr [rsp + 682], 0
	mov byte ptr [rsp + 683], 0
	mov byte ptr [rsp + 684], 0
	mov byte ptr [rsp + 685], 0
	mov byte ptr [rsp + 686], 0
	mov byte ptr [rsp + 687], 0
	mov byte ptr [rsp + 688], 0
	mov byte ptr [rsp + 689], 0
	mov byte ptr [rsp + 690], 0
	mov byte ptr [rsp + 691], 0
	mov byte ptr [rsp + 692], 0
	mov byte ptr [rsp + 693], 0
	mov byte ptr [rsp + 694], 0
	mov byte ptr [rsp + 695], 0
	mov byte ptr [rsp + 696], 0
	mov byte ptr [rsp + 697], 0
	mov byte ptr [rsp + 698], 0
	mov byte ptr [rsp + 699], 0
	mov byte ptr [rsp + 700], 0
	mov byte ptr [rsp + 701], 0
	mov byte ptr [rsp + 702], 0
	mov byte ptr [rsp + 703], 0
	mov byte ptr [rsp + 704], 0
	mov byte ptr [rsp + 705], 0
	mov byte ptr [rsp + 706], 0
	mov byte ptr [rsp + 707], 0
	mov byte ptr [rsp + 708], 0
	mov byte ptr [rsp + 709], 0
	mov byte ptr [rsp + 710], 0
	mov byte ptr [rsp + 711], 0
	mov byte ptr [rsp + 336], 0
	mov byte ptr [rsp + 337], 0
	mov byte ptr [rsp + 338], 0
	mov byte ptr [rsp + 339], 0
	mov byte ptr [rsp + 340], 0
	mov byte ptr [rsp + 341], 0
	mov byte ptr [rsp + 342], 0
	mov byte ptr [rsp + 343], 0
	mov byte ptr [rsp + 344], 0
	mov byte ptr [rsp + 345], 0
	mov byte ptr [rsp + 346], 0
	mov byte ptr [rsp + 347], 0
	mov byte ptr [rsp + 348], 0
	mov byte ptr [rsp + 349], 0
	mov byte ptr [rsp + 350], 0
	mov byte ptr [rsp + 351], 0
	mov byte ptr [rsp + 352], 0
	mov byte ptr [rsp + 353], 0
	mov byte ptr [rsp + 354], 0
	mov byte ptr [rsp + 355], 0
	mov byte ptr [rsp + 356], 0
	mov byte ptr [rsp + 357], 0
	mov byte ptr [rsp + 358], 0
	mov byte ptr [rsp + 359], 0
	mov byte ptr [rsp + 360], 0
	mov byte ptr [rsp + 361], 0
	mov byte ptr [rsp + 362], 0
	mov byte ptr [rsp + 363], 0
	mov byte ptr [rsp + 364], 0
	mov byte ptr [rsp + 365], 0
	mov byte ptr [rsp + 366], 0
	mov byte ptr [rsp + 367], 0
	mov byte ptr [rsp + 368], 0
	mov byte ptr [rsp + 369], 0
	mov byte ptr [rsp + 370], 0
	mov byte ptr [rsp + 371], 0
	mov byte ptr [rsp + 372], 0
	mov byte ptr [rsp + 373], 0
	mov byte ptr [rsp + 374], 0
	mov byte ptr [rsp + 375], 0
	mov byte ptr [rsp + 624], 0
	mov byte ptr [rsp + 625], 0
	mov byte ptr [rsp + 626], 0
	mov byte ptr [rsp + 627], 0
	mov byte ptr [rsp + 628], 0
	mov byte ptr [rsp + 629], 0
	mov byte ptr [rsp + 630], 0
	mov byte ptr [rsp + 631], 0
	mov byte ptr [rsp + 632], 0
	mov byte ptr [rsp + 633], 0
	mov byte ptr [rsp + 634], 0
	mov byte ptr [rsp + 635], 0
	mov byte ptr [rsp + 636], 0
	mov byte ptr [rsp + 637], 0
	mov byte ptr [rsp + 638], 0
	mov byte ptr [rsp + 639], 0
	mov byte ptr [rsp + 640], 0
	mov byte ptr [rsp + 641], 0
	mov byte ptr [rsp + 642], 0
	mov byte ptr [rsp + 643], 0
	mov byte ptr [rsp + 644], 0
	mov byte ptr [rsp + 645], 0
	mov byte ptr [rsp + 646], 0
	mov byte ptr [rsp + 647], 0
	mov byte ptr [rsp + 648], 0
	mov byte ptr [rsp + 649], 0
	mov byte ptr [rsp + 650], 0
	mov byte ptr [rsp + 651], 0
	mov byte ptr [rsp + 652], 0
	mov byte ptr [rsp + 653], 0
	mov byte ptr [rsp + 654], 0
	mov byte ptr [rsp + 655], 0
	mov byte ptr [rsp + 656], 0
	mov byte ptr [rsp + 657], 0
	mov byte ptr [rsp + 658], 0
	mov byte ptr [rsp + 659], 0
	mov byte ptr [rsp + 660], 0
	mov byte ptr [rsp + 661], 0
	mov byte ptr [rsp + 662], 0
	mov byte ptr [rsp + 663], 0
	mov byte ptr [rsp + 576], 0
	mov byte ptr [rsp + 577], 0
	mov byte ptr [rsp + 578], 0
	mov byte ptr [rsp + 579], 0
	mov byte ptr [rsp + 580], 0
	mov byte ptr [rsp + 581], 0
	mov byte ptr [rsp + 582], 0
	mov byte ptr [rsp + 583], 0
	mov byte ptr [rsp + 584], 0
	mov byte ptr [rsp + 585], 0
	mov byte ptr [rsp + 586], 0
	mov byte ptr [rsp + 587], 0
	mov byte ptr [rsp + 588], 0
	mov byte ptr [rsp + 589], 0
	mov byte ptr [rsp + 590], 0
	mov byte ptr [rsp + 591], 0
	mov byte ptr [rsp + 592], 0
	mov byte ptr [rsp + 593], 0
	mov byte ptr [rsp + 594], 0
	mov byte ptr [rsp + 595], 0
	mov byte ptr [rsp + 596], 0
	mov byte ptr [rsp + 597], 0
	mov byte ptr [rsp + 598], 0
	mov byte ptr [rsp + 599], 0
	mov byte ptr [rsp + 600], 0
	mov byte ptr [rsp + 601], 0
	mov byte ptr [rsp + 602], 0
	mov byte ptr [rsp + 603], 0
	mov byte ptr [rsp + 604], 0
	mov byte ptr [rsp + 605], 0
	mov byte ptr [rsp + 606], 0
	mov byte ptr [rsp + 607], 0
	mov byte ptr [rsp + 608], 0
	mov byte ptr [rsp + 609], 0
	mov byte ptr [rsp + 610], 0
	mov byte ptr [rsp + 611], 0
	mov byte ptr [rsp + 612], 0
	mov byte ptr [rsp + 613], 0
	mov byte ptr [rsp + 614], 0
	mov byte ptr [rsp + 615], 0
	mov byte ptr [rsp + 528], 0
	mov byte ptr [rsp + 529], 0
	mov byte ptr [rsp + 530], 0
	mov byte ptr [rsp + 531], 0
	mov byte ptr [rsp + 532], 0
	mov byte ptr [rsp + 533], 0
	mov byte ptr [rsp + 534], 0
	mov byte ptr [rsp + 535], 0
	mov byte ptr [rsp + 536], 0
	mov byte ptr [rsp + 537], 0
	mov byte ptr [rsp + 538], 0
	mov byte ptr [rsp + 539], 0
	mov byte ptr [rsp + 540], 0
	mov byte ptr [rsp + 541], 0
	mov byte ptr [rsp + 542], 0
	mov byte ptr [rsp + 543], 0
	mov byte ptr [rsp + 544], 0
	mov byte ptr [rsp + 545], 0
	mov byte ptr [rsp + 546], 0
	mov byte ptr [rsp + 547], 0
	mov byte ptr [rsp + 548], 0
	mov byte ptr [rsp + 549], 0
	mov byte ptr [rsp + 550], 0
	mov byte ptr [rsp + 551], 0
	mov byte ptr [rsp + 552], 0
	mov byte ptr [rsp + 553], 0
	mov byte ptr [rsp + 554], 0
	mov byte ptr [rsp + 555], 0
	mov byte ptr [rsp + 556], 0
	mov byte ptr [rsp + 557], 0
	mov byte ptr [rsp + 558], 0
	mov byte ptr [rsp + 559], 0
	mov byte ptr [rsp + 560], 0
	mov byte ptr [rsp + 561], 0
	mov byte ptr [rsp + 562], 0
	mov byte ptr [rsp + 563], 0
	mov byte ptr [rsp + 564], 0
	mov byte ptr [rsp + 565], 0
	mov byte ptr [rsp + 566], 0
	mov byte ptr [rsp + 567], 0
	mov byte ptr [rsp + 480], 0
	mov byte ptr [rsp + 481], 0
	mov byte ptr [rsp + 482], 0
	mov byte ptr [rsp + 483], 0
	mov byte ptr [rsp + 484], 0
	mov byte ptr [rsp + 485], 0
	mov byte ptr [rsp + 486], 0
	mov byte ptr [rsp + 487], 0
	mov byte ptr [rsp + 488], 0
	mov byte ptr [rsp + 489], 0
	mov byte ptr [rsp + 490], 0
	mov byte ptr [rsp + 491], 0
	mov byte ptr [rsp + 492], 0
	mov byte ptr [rsp + 493], 0
	mov byte ptr [rsp + 494], 0
	mov byte ptr [rsp + 495], 0
	mov byte ptr [rsp + 496], 0
	mov byte ptr [rsp + 497], 0
	mov byte ptr [rsp + 498], 0
	mov byte ptr [rsp + 499], 0
	mov byte ptr [rsp + 500], 0
	mov byte ptr [rsp + 501], 0
	mov byte ptr [rsp + 502], 0
	mov byte ptr [rsp + 503], 0
	mov byte ptr [rsp + 504], 0
	mov byte ptr [rsp + 505], 0
	mov byte ptr [rsp + 506], 0
	mov byte ptr [rsp + 507], 0
	mov byte ptr [rsp + 508], 0
	mov byte ptr [rsp + 509], 0
	mov byte ptr [rsp + 510], 0
	mov byte ptr [rsp + 511], 0
	mov byte ptr [rsp + 512], 0
	mov byte ptr [rsp + 513], 0
	mov byte ptr [rsp + 514], 0
	mov byte ptr [rsp + 515], 0
	mov byte ptr [rsp + 516], 0
	mov byte ptr [rsp + 517], 0
	mov byte ptr [rsp + 518], 0
	mov byte ptr [rsp + 519], 0
	mov byte ptr [rsp + 432], 0
	mov byte ptr [rsp + 433], 0
	mov byte ptr [rsp + 434], 0
	mov byte ptr [rsp + 435], 0
	mov byte ptr [rsp + 436], 0
	mov byte ptr [rsp + 437], 0
	mov byte ptr [rsp + 438], 0
	mov byte ptr [rsp + 439], 0
	mov byte ptr [rsp + 440], 0
	mov byte ptr [rsp + 441], 0
	mov byte ptr [rsp + 442], 0
	mov byte ptr [rsp + 443], 0
	mov byte ptr [rsp + 444], 0
	mov byte ptr [rsp + 445], 0
	mov byte ptr [rsp + 446], 0
	mov byte ptr [rsp + 447], 0
	mov byte ptr [rsp + 448], 0
	mov byte ptr [rsp + 449], 0
	mov byte ptr [rsp + 450], 0
	mov byte ptr [rsp + 451], 0
	mov byte ptr [rsp + 452], 0
	mov byte ptr [rsp + 453], 0
	mov byte ptr [rsp + 454], 0
	mov byte ptr [rsp + 455], 0
	mov byte ptr [rsp + 456], 0
	mov byte ptr [rsp + 457], 0
	mov byte ptr [rsp + 458], 0
	mov byte ptr [rsp + 459], 0
	mov byte ptr [rsp + 460], 0
	mov byte ptr [rsp + 461], 0
	mov byte ptr [rsp + 462], 0
	mov byte ptr [rsp + 463], 0
	mov byte ptr [rsp + 464], 0
	mov byte ptr [rsp + 465], 0
	mov byte ptr [rsp + 466], 0
	mov byte ptr [rsp + 467], 0
	mov byte ptr [rsp + 468], 0
	mov byte ptr [rsp + 469], 0
	mov byte ptr [rsp + 470], 0
	mov byte ptr [rsp + 471], 0
	mov byte ptr [rsp + 208], 0
	mov byte ptr [rsp + 209], 0
	mov byte ptr [rsp + 210], 0
	mov byte ptr [rsp + 211], 0
	mov byte ptr [rsp + 212], 0
	mov byte ptr [rsp + 213], 0
	mov byte ptr [rsp + 214], 0
	mov byte ptr [rsp + 215], 0
	mov byte ptr [rsp + 216], 0
	mov byte ptr [rsp + 217], 0
	mov byte ptr [rsp + 218], 0
	mov byte ptr [rsp + 219], 0
	mov byte ptr [rsp + 220], 0
	mov byte ptr [rsp + 221], 0
	mov byte ptr [rsp + 222], 0
	mov byte ptr [rsp + 223], 0
	mov byte ptr [rsp + 224], 0
	mov byte ptr [rsp + 225], 0
	mov byte ptr [rsp + 226], 0
	mov byte ptr [rsp + 227], 0
	mov byte ptr [rsp + 228], 0
	mov byte ptr [rsp + 229], 0
	mov byte ptr [rsp + 230], 0
	mov byte ptr [rsp + 231], 0
	mov byte ptr [rsp + 232], 0
	mov byte ptr [rsp + 233], 0
	mov byte ptr [rsp + 234], 0
	mov byte ptr [rsp + 235], 0
	mov byte ptr [rsp + 236], 0
	mov byte ptr [rsp + 237], 0
	mov byte ptr [rsp + 238], 0
	mov byte ptr [rsp + 239], 0
	mov byte ptr [rsp + 240], 0
	mov byte ptr [rsp + 241], 0
	mov byte ptr [rsp + 242], 0
	mov byte ptr [rsp + 243], 0
	mov byte ptr [rsp + 244], 0
	mov byte ptr [rsp + 245], 0
	mov byte ptr [rsp + 246], 0
	mov byte ptr [rsp + 247], 0
	or edx, r13d
	or r15d, edx
	or cl, r15b
	sete al
	neg eax
	lea rsp, [rbp - 40]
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
	.size x25519_scalar_multiply_9d0b0, . - x25519_scalar_multiply_9d0b0
.endif

// Encrypts a packet body with a counter nonce and appends the authentication tag.
.ifndef FROM_C_seal_packet_with_counter_9ebd0
	.section .text.seal_packet_with_counter_9ebd0,"ax",@progbits
	.globl seal_packet_with_counter_9ebd0
	.type seal_packet_with_counter_9ebd0,@function
seal_packet_with_counter_9ebd0:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov dword ptr [rbp - 48], 0
	mov qword ptr [rbp - 56], 0
	lea r13, [rbp - 56]
	mov r14, rdi
	lea r15, [rsi + 8]
	movsxd r12, edx
	mov rbx, rsi
	mov eax, dword ptr [rsi + 4]
	mov rdi, r15
	mov esi, r12d
	mov rdx, r14
	mov rcx, r13
	mov dword ptr [rbp - 52], eax
	call chacha20_xor_a0a80
	lea rdi, [rbx + r12 + 8]
	mov rsi, r14
	mov rdx, r13
	mov rcx, rbx
	mov r8d, 8
	mov r9, r15
	mov dword ptr [rsp], r12d
	call poly1305_aead_tag_a0cf0
	add r12d, 24
	mov eax, r12d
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
	.size seal_packet_with_counter_9ebd0, . - seal_packet_with_counter_9ebd0
.endif

// Checks and decrypts a received packet, returning its plain length.
.ifndef FROM_C_open_packet_with_counter_9ec50
	.section .text.open_packet_with_counter_9ec50,"ax",@progbits
	.globl open_packet_with_counter_9ec50
	.type open_packet_with_counter_9ec50,@function
open_packet_with_counter_9ec50:
	mov eax, 4294967295
	cmp edx, 24
	jb .L9ecb2
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 24
	mov dword ptr [rbp - 16], 0
	mov qword ptr [rbp - 24], 0
	mov rcx, rsi
	lea r8, [rsi + 8]
	mov eax, dword ptr [rsi + 4]
	mov dword ptr [rbp - 20], eax
	mov eax, edx
	add edx, -24
	lea rax, [rsi + rax - 16]
	mov ebx, edx
	mov rdx, rcx
	mov ecx, 8
	mov qword ptr [rsp], rax
	lea rax, [rbp - 24]
	mov r9d, ebx
	mov rsi, rax
	call chacha20_poly1305_decrypt_a06e0
	neg eax
	sbb eax, eax
	or eax, ebx
	add rsp, 24
	pop rbx
	pop rbp
.L9ecb2:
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
	.size open_packet_with_counter_9ec50, . - open_packet_with_counter_9ec50
.endif

// Produces one ChaCha20 key stream block from key, counter and nonce.
.ifndef FROM_C_chacha20_block_9ecc0
	.section .text.chacha20_block_9ecc0,"ax",@progbits
	.globl chacha20_block_9ecc0
	.type chacha20_block_9ecc0,@function
chacha20_block_9ecc0:
	push rbp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 264
	mov byte ptr [rsp + 64], 0
	mov byte ptr [rsp + 175], 0
	mov byte ptr [rsp + 146], 0
	mov byte ptr [rsp + 174], 0
	mov byte ptr [rsp + 116], 0
	mov byte ptr [rsp + 173], 0
	mov byte ptr [rsp + 144], 0
	mov byte ptr [rsp + 172], 0
	mov byte ptr [rsp + 88], 0
	mov byte ptr [rsp + 171], 0
	mov byte ptr [rsp + 142], 0
	mov byte ptr [rsp + 170], 0
	mov byte ptr [rsp + 112], 0
	mov byte ptr [rsp + 169], 0
	mov byte ptr [rsp + 140], 0
	mov byte ptr [rsp + 168], 0
	mov byte ptr [rsp + 48], 0
	mov byte ptr [rsp + 167], 0
	mov byte ptr [rsp + 138], 0
	mov byte ptr [rsp + 166], 0
	mov byte ptr [rsp + 108], 0
	mov byte ptr [rsp + 165], 0
	mov byte ptr [rsp + 136], 0
	mov byte ptr [rsp + 164], 0
	mov byte ptr [rsp + 80], 0
	mov byte ptr [rsp + 163], 0
	mov byte ptr [rsp + 134], 0
	mov byte ptr [rsp + 162], 0
	mov byte ptr [rsp + 104], 0
	mov byte ptr [rsp + 161], 0
	mov byte ptr [rsp + 132], 0
	mov byte ptr [rsp + 160], 0
	mov byte ptr [rsp + 32], 0
	mov byte ptr [rsp + 159], 0
	mov byte ptr [rsp + 130], 0
	mov byte ptr [rsp + 158], 0
	mov byte ptr [rsp + 100], 0
	mov byte ptr [rsp + 157], 0
	mov byte ptr [rsp + 128], 0
	mov byte ptr [rsp + 156], 0
	mov byte ptr [rsp + 72], 0
	mov byte ptr [rsp + 155], 0
	mov byte ptr [rsp + 126], 0
	mov byte ptr [rsp + 154], 0
	mov byte ptr [rsp + 96], 0
	mov byte ptr [rsp + 153], 0
	mov byte ptr [rsp + 124], 0
	mov byte ptr [rsp + 152], 0
	mov byte ptr [rsp + 176], 101
	mov byte ptr [rsp + 215], 120
	mov byte ptr [rsp + 206], 112
	mov byte ptr [rsp + 214], 97
	mov byte ptr [rsp + 196], 110
	mov byte ptr [rsp + 213], 100
	mov byte ptr [rsp + 204], 32
	mov byte ptr [rsp + 212], 51
	mov byte ptr [rsp + 184], 50
	mov byte ptr [rsp + 211], 45
	mov byte ptr [rsp + 202], 98
	mov byte ptr [rsp + 210], 121
	mov byte ptr [rsp + 192], 116
	mov byte ptr [rsp + 209], 101
	mov byte ptr [rsp + 200], 32
	mov byte ptr [rsp + 208], 107
	mov qword ptr [rsp + 256], rdi
	movzx eax, byte ptr [rsi]
	movzx edi, byte ptr [rsi + 1]
	movzx r8d, byte ptr [rsi + 2]
	movzx r9d, byte ptr [rsi + 3]
	mov byte ptr [rsp + 64], al
	mov byte ptr [rsp + 175], dil
	mov byte ptr [rsp + 146], r8b
	mov byte ptr [rsp + 174], r9b
	movzx eax, byte ptr [rsi + 4]
	movzx edi, byte ptr [rsi + 5]
	movzx r8d, byte ptr [rsi + 6]
	movzx r9d, byte ptr [rsi + 7]
	movzx ebp, byte ptr [rsp + 146]
	movzx r13d, byte ptr [rsp + 175]
	movzx r11d, byte ptr [rsp + 64]
	mov byte ptr [rsp + 116], al
	mov byte ptr [rsp + 173], dil
	mov byte ptr [rsp + 144], r8b
	mov byte ptr [rsp + 172], r9b
	movzx eax, byte ptr [rsi + 8]
	movzx edi, byte ptr [rsi + 9]
	movzx r8d, byte ptr [rsi + 10]
	movzx r9d, byte ptr [rsi + 11]
	mov byte ptr [rsp + 88], al
	mov byte ptr [rsp + 171], dil
	mov byte ptr [rsp + 142], r8b
	mov byte ptr [rsp + 170], r9b
	movzx eax, byte ptr [rsi + 12]
	movzx edi, byte ptr [rsi + 13]
	movzx r8d, byte ptr [rsi + 14]
	movzx r9d, byte ptr [rsi + 15]
	mov byte ptr [rsp + 112], al
	mov byte ptr [rsp + 169], dil
	mov byte ptr [rsp + 140], r8b
	mov byte ptr [rsp + 168], r9b
	movzx eax, byte ptr [rsi + 16]
	movzx edi, byte ptr [rsi + 17]
	movzx r8d, byte ptr [rsi + 18]
	movzx r9d, byte ptr [rsi + 19]
	mov byte ptr [rsp + 167], dil
	mov byte ptr [rsp + 138], r8b
	mov byte ptr [rsp + 166], r9b
	mov byte ptr [rsp + 48], al
	movzx eax, byte ptr [rsi + 20]
	movzx edi, byte ptr [rsi + 21]
	movzx r8d, byte ptr [rsi + 22]
	movzx r9d, byte ptr [rsi + 23]
	movzx r10d, byte ptr [rsp + 138]
	movzx ebx, byte ptr [rsp + 166]
	movzx r12d, byte ptr [rsp + 167]
	mov byte ptr [rsp + 108], al
	mov byte ptr [rsp + 165], dil
	mov byte ptr [rsp + 136], r8b
	mov byte ptr [rsp + 164], r9b
	movzx eax, byte ptr [rsi + 24]
	movzx edi, byte ptr [rsi + 25]
	movzx r8d, byte ptr [rsi + 26]
	movzx r9d, byte ptr [rsi + 27]
	mov byte ptr [rsp + 162], r9b
	mov byte ptr [rsp + 80], al
	mov byte ptr [rsp + 163], dil
	mov byte ptr [rsp + 134], r8b
	movzx r9d, byte ptr [rsp + 48]
	movzx eax, byte ptr [rsi + 28]
	movzx edi, byte ptr [rsi + 29]
	movzx r8d, byte ptr [rsi + 30]
	movzx esi, byte ptr [rsi + 31]
	mov byte ptr [rsp + 32], dl
	mov byte ptr [rsp + 159], dh
	movzx r14d, byte ptr [rsp + 32]
	mov byte ptr [rsp + 104], al
	mov eax, edx
	shr edx, 24
	mov byte ptr [rsp + 161], dil
	mov byte ptr [rsp + 132], r8b
	mov byte ptr [rsp + 160], sil
	shr eax, 16
	mov byte ptr [rsp + 158], dl
	mov byte ptr [rsp + 130], al
	movzx eax, byte ptr [rcx]
	movzx edx, byte ptr [rcx + 1]
	movzx esi, byte ptr [rcx + 2]
	movzx edi, byte ptr [rcx + 3]
	movzx r15d, byte ptr [rsp + 130]
	mov byte ptr [rsp + 128], sil
	mov byte ptr [rsp + 100], al
	mov byte ptr [rsp + 157], dl
	mov byte ptr [rsp + 156], dil
	shl r15d, 16
	movzx eax, byte ptr [rcx + 4]
	movzx edx, byte ptr [rcx + 5]
	movzx esi, byte ptr [rcx + 6]
	movzx edi, byte ptr [rcx + 7]
	movzx r8d, byte ptr [rsp + 128]
	mov byte ptr [rsp + 154], dil
	mov byte ptr [rsp + 72], al
	mov byte ptr [rsp + 155], dl
	mov byte ptr [rsp + 126], sil
	movzx edi, byte ptr [rsp + 172]
	shl r8d, 16
	movzx esi, byte ptr [rcx + 10]
	movzx eax, byte ptr [rcx + 8]
	movzx edx, byte ptr [rcx + 9]
	movzx ecx, byte ptr [rcx + 11]
	mov byte ptr [rsp + 6], bpl
	shl ebp, 16
	mov byte ptr [rsp + 15], r13b
	shl r13d, 8
	mov byte ptr [rsp - 16], r11b
	mov byte ptr [rsp + 4], r10b
	mov byte ptr [rsp + 12], bl
	shl ebx, 24
	shl r10d, 16
	mov byte ptr [rsp + 13], r12b
	shl r12d, 8
	mov byte ptr [rsp - 32], r9b
	or r10d, ebx
	or r12d, r10d
	mov byte ptr [rsp - 42], dil
	movzx edi, byte ptr [rsp + 170]
	or r12d, r9d
	mov byte ptr [rsp + 124], sil
	movzx esi, byte ptr [rsp + 214]
	mov byte ptr [rsp + 153], dl
	movzx edx, byte ptr [rsp + 206]
	mov byte ptr [rsp + 152], cl
	movzx ecx, byte ptr [rsp + 215]
	mov byte ptr [rsp + 96], al
	movzx eax, byte ptr [rsp + 176]
	movzx r10d, byte ptr [rsp - 42]
	mov dword ptr [rsp + 240], r12d
	mov byte ptr [rsp - 44], dil
	movzx edi, byte ptr [rsp + 168]
	mov byte ptr [rsp - 34], sil
	movzx esi, byte ptr [rsp + 212]
	mov byte ptr [rsp - 54], dl
	movzx edx, byte ptr [rsp + 204]
	mov byte ptr [rsp - 33], cl
	movzx ecx, byte ptr [rsp + 213]
	mov byte ptr [rsp - 128], al
	movzx eax, byte ptr [rsp + 196]
	shl r10d, 24
	mov byte ptr [rsp - 46], dil
	movzx edi, byte ptr [rsp + 164]
	mov byte ptr [rsp - 36], sil
	movzx esi, byte ptr [rsp + 210]
	mov byte ptr [rsp - 56], dl
	movzx edx, byte ptr [rsp + 202]
	mov byte ptr [rsp - 35], cl
	movzx ecx, byte ptr [rsp + 211]
	mov byte ptr [rsp - 76], al
	movzx eax, byte ptr [rsp + 184]
	mov byte ptr [rsp - 48], dil
	movzx edi, byte ptr [rsp + 162]
	mov byte ptr [rsp - 38], sil
	movzx esi, byte ptr [rsp + 208]
	mov byte ptr [rsp - 58], dl
	movzx edx, byte ptr [rsp + 200]
	mov byte ptr [rsp - 37], cl
	movzx ecx, byte ptr [rsp + 209]
	mov byte ptr [rsp - 104], al
	movzx eax, byte ptr [rsp + 192]
	mov byte ptr [rsp - 50], dil
	movzx edi, byte ptr [rsp + 160]
	mov byte ptr [rsp - 40], sil
	movzx esi, byte ptr [rsp + 174]
	mov byte ptr [rsp - 60], dl
	movzx edx, byte ptr [rsp + 144]
	mov byte ptr [rsp - 39], cl
	movzx ecx, byte ptr [rsp + 173]
	mov byte ptr [rsp - 80], al
	movzx eax, byte ptr [rsp + 116]
	movzx ebx, byte ptr [rsp - 39]
	mov byte ptr [rsp - 52], dil
	movzx edi, byte ptr [rsp - 54]
	mov byte ptr [rsp + 14], sil
	shl esi, 24
	mov byte ptr [rsp - 62], dl
	mov byte ptr [rsp - 41], cl
	mov byte ptr [rsp - 84], al
	movzx eax, byte ptr [rsp + 88]
	movzx edx, byte ptr [rsp + 142]
	movzx ecx, byte ptr [rsp + 171]
	or ebp, esi
	movzx r9d, byte ptr [rsp - 62]
	movzx esi, byte ptr [rsp + 154]
	shl ebx, 8
	or r13d, ebp
	movzx ebp, byte ptr [rsp - 41]
	or r13d, r11d
	movzx r11d, byte ptr [rsp - 34]
	shl edi, 16
	mov byte ptr [rsp - 112], al
	movzx eax, byte ptr [rsp + 112]
	mov byte ptr [rsp - 64], dl
	movzx edx, byte ptr [rsp + 140]
	mov byte ptr [rsp - 43], cl
	movzx ecx, byte ptr [rsp + 169]
	mov dword ptr [rsp + 220], r13d
	movzx r13d, byte ptr [rsp + 159]
	shl r9d, 16
	mov byte ptr [rsp + 10], sil
	shl esi, 24
	or r9d, r10d
	shl ebp, 8
	movzx r10d, byte ptr [rsp - 36]
	shl r11d, 24
	or ebp, r9d
	movzx r9d, byte ptr [rsp - 56]
	or edi, r11d
	movzx r11d, byte ptr [rsp - 33]
	mov byte ptr [rsp - 88], al
	movzx eax, byte ptr [rsp + 108]
	mov byte ptr [rsp - 66], dl
	movzx edx, byte ptr [rsp + 136]
	mov byte ptr [rsp - 45], cl
	movzx ecx, byte ptr [rsp + 165]
	shl r13d, 8
	movzx r12d, byte ptr [rsp - 45]
	shl r10d, 24
	shl r9d, 16
	shl r11d, 8
	or r9d, r10d
	movzx r10d, byte ptr [rsp - 35]
	mov byte ptr [rsp - 92], al
	movzx eax, byte ptr [rsp + 80]
	mov byte ptr [rsp - 68], dl
	mov byte ptr [rsp - 47], cl
	movzx edx, byte ptr [rsp + 134]
	movzx ecx, byte ptr [rsp + 163]
	or r11d, edi
	movzx edi, byte ptr [rsp - 128]
	shl r12d, 8
	shl r10d, 8
	mov byte ptr [rsp - 120], al
	movzx eax, byte ptr [rsp + 104]
	mov byte ptr [rsp - 70], dl
	movzx edx, byte ptr [rsp + 132]
	mov byte ptr [rsp - 49], cl
	movzx ecx, byte ptr [rsp + 161]
	or r11d, edi
	movzx edi, byte ptr [rsp + 158]
	or r10d, r9d
	movzx r9d, byte ptr [rsp + 157]
	mov dword ptr [rsp + 216], r11d
	movzx r11d, byte ptr [rsp + 156]
	mov byte ptr [rsp - 96], al
	movzx eax, byte ptr [rsp + 100]
	mov byte ptr [rsp - 72], dl
	movzx edx, byte ptr [rsp + 126]
	mov byte ptr [rsp - 51], cl
	movzx ecx, byte ptr [rsp + 72]
	shl edi, 24
	shl r9d, 8
	or r15d, edi
	movzx edi, byte ptr [rsp - 84]
	shl r11d, 24
	or r8d, r11d
	or r13d, r15d
	movzx r15d, byte ptr [rsp - 47]
	or r9d, r8d
	movzx r8d, byte ptr [rsp - 48]
	or r13d, r14d
	movzx r14d, byte ptr [rsp + 155]
	mov byte ptr [rsp + 2], dl
	shl edx, 16
	mov byte ptr [rsp - 8], cl
	or r9d, eax
	movzx eax, byte ptr [rsp - 92]
	or edx, esi
	movzx esi, byte ptr [rsp - 70]
	or ebp, edi
	movzx edi, byte ptr [rsp - 76]
	shl r15d, 8
	shl r8d, 24
	mov byte ptr [rsp + 11], r14b
	shl r14d, 8
	or r14d, edx
	movzx edx, byte ptr [rsp - 50]
	shl esi, 16
	or r10d, edi
	movzx edi, byte ptr [rsp - 68]
	or r14d, ecx
	movzx ecx, byte ptr [rsp - 120]
	mov dword ptr [rsp + 228], r10d
	movzx r10d, byte ptr [rsp - 43]
	shl edx, 24
	shl edi, 16
	or esi, edx
	mov edx, r9d
	or edi, r8d
	movzx r8d, byte ptr [rsp - 44]
	shl r10d, 8
	or r15d, edi
	movzx edi, byte ptr [rsp - 64]
	or r15d, eax
	movzx eax, byte ptr [rsp - 112]
	shl r8d, 24
	shl edi, 16
	or edi, r8d
	movzx r8d, byte ptr [rsp - 104]
	or r10d, edi
	movzx edi, byte ptr [rsp - 58]
	or r10d, eax
	movzx eax, byte ptr [rsp - 38]
	shl edi, 16
	shl eax, 24
	or edi, eax
	movzx eax, byte ptr [rsp - 37]
	shl eax, 8
	or eax, edi
	or eax, r8d
	mov dword ptr [rsp + 244], eax
	movzx eax, byte ptr [rsp - 49]
	shl eax, 8
	or eax, esi
	movzx esi, byte ptr [rsp - 46]
	or eax, ecx
	movzx ecx, byte ptr [rsp - 66]
	mov dword ptr [rsp + 252], eax
	movzx eax, byte ptr [rsp + 153]
	shl esi, 24
	shl ecx, 16
	or ecx, esi
	movzx esi, byte ptr [rsp - 60]
	mov byte ptr [rsp + 9], al
	shl eax, 8
	or r12d, ecx
	movzx ecx, byte ptr [rsp - 88]
	shl esi, 16
	or r12d, ecx
	movzx ecx, byte ptr [rsp - 40]
	shl ecx, 24
	or esi, ecx
	movzx ecx, byte ptr [rsp - 80]
	or ebx, esi
	movzx esi, byte ptr [rsp + 152]
	or ebx, ecx
	movzx ecx, byte ptr [rsp + 124]
	mov byte ptr [rsp + 8], sil
	shl esi, 24
	mov byte ptr [rsp], cl
	shl ecx, 16
	or ecx, esi
	movzx esi, byte ptr [rsp - 72]
	or eax, ecx
	movzx ecx, byte ptr [rsp + 96]
	shl esi, 16
	or eax, ecx
	mov byte ptr [rsp - 4], cl
	movzx ecx, byte ptr [rsp - 52]
	mov dword ptr [rsp + 248], eax
	movzx eax, byte ptr [rsp - 51]
	shl ecx, 24
	or esi, ecx
	shl eax, 8
	mov ecx, r13d
	or eax, esi
	movzx esi, byte ptr [rsp - 96]
	or eax, esi
	mov esi, 10
	mov dword ptr [rsp + 224], eax
	mov eax, dword ptr [rsp + 220]
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L9f5e0:
	mov dword ptr [rsp + 220], esi
	mov esi, dword ptr [rsp + 216]
	mov r13d, dword ptr [rsp + 240]
	add ebx, r12d
	add esi, eax
	xor ecx, esi
	rorx edi, ecx, 16
	mov ecx, dword ptr [rsp + 228]
	add r13d, edi
	xor eax, r13d
	rorx r8d, eax, 20
	mov eax, ebp
	add ecx, ebp
	add esi, r8d
	mov ebp, r15d
	mov r15d, r10d
	xor edx, ecx
	xor edi, esi
	rorx r9d, edx, 16
	mov edx, dword ptr [rsp + 244]
	add ebp, r9d
	xor eax, ebp
	rorx r11d, eax, 20
	add edx, r10d
	rorx r10d, edi, 24
	add ecx, r11d
	add r13d, r10d
	xor r14d, edx
	xor r9d, ecx
	xor r8d, r13d
	rorx r9d, r9d, 24
	rorx r14d, r14d, 16
	rorx eax, r8d, 25
	add ebp, r9d
	mov dword ptr [rsp + 236], eax
	mov eax, dword ptr [rsp + 252]
	xor r11d, ebp
	rorx edi, r11d, 25
	add esi, edi
	add eax, r14d
	xor r15d, eax
	rorx r11d, r15d, 20
	add edx, r11d
	xor r14d, edx
	rorx r8d, r14d, 24
	add eax, r8d
	mov dword ptr [rsp + 232], r8d
	mov r8d, dword ptr [rsp + 248]
	xor r11d, eax
	rorx r14d, r11d, 25
	add ecx, r14d
	xor r8d, ebx
	xor r10d, ecx
	rorx r11d, r8d, 16
	mov r8d, ebx
	mov ebx, dword ptr [rsp + 224]
	add ebx, r11d
	xor r12d, ebx
	rorx r15d, r12d, 20
	add r8d, r15d
	xor r11d, r8d
	rorx r11d, r11d, 24
	add ebx, r11d
	xor r11d, esi
	rorx r12d, r11d, 16
	xor r15d, ebx
	add eax, r12d
	rorx r15d, r15d, 25
	xor edi, eax
	add edx, r15d
	rorx r11d, edi, 20
	rorx edi, r10d, 16
	xor r9d, edx
	add esi, r11d
	add ebx, edi
	rorx r10d, r9d, 16
	xor r12d, esi
	mov dword ptr [rsp + 216], esi
	xor r14d, ebx
	add r13d, r10d
	rorx esi, r12d, 24
	xor r15d, r13d
	add eax, esi
	mov dword ptr [rsp + 248], esi
	mov esi, dword ptr [rsp + 236]
	mov dword ptr [rsp + 252], eax
	xor r11d, eax
	rorx eax, r14d, 20
	add ecx, eax
	xor edi, ecx
	mov dword ptr [rsp + 228], ecx
	rorx ecx, edi, 24
	rorx edi, r15d, 20
	add ebx, ecx
	add edx, edi
	mov dword ptr [rsp + 224], ebx
	xor eax, ebx
	mov ebx, r8d
	mov r8d, dword ptr [rsp + 232]
	xor r10d, edx
	mov dword ptr [rsp + 244], edx
	add ebx, esi
	rorx edx, r10d, 24
	rorx r10d, eax, 25
	add r13d, edx
	xor edi, r13d
	mov dword ptr [rsp + 240], r13d
	xor r8d, ebx
	rorx r12d, edi, 25
	rorx r9d, r8d, 16
	add ebp, r9d
	xor esi, ebp
	rorx r8d, esi, 20
	add ebx, r8d
	xor r9d, ebx
	rorx esi, r9d, 24
	add ebp, esi
	mov r14d, esi
	mov esi, dword ptr [rsp + 220]
	xor r8d, ebp
	mov r15d, ebp
	rorx ebp, r11d, 25
	rorx eax, r8d, 25
	dec esi
	jne .L9f5e0
	mov byte ptr [rsp - 16], al
	mov byte ptr [rsp + 15], ah
	mov dword ptr [rsp + 220], eax
	shr eax, 24
	mov r11d, ebp
	mov byte ptr [rsp + 16], cl
	mov byte ptr [rsp + 151], ch
	mov byte ptr [rsp - 80], bl
	mov byte ptr [rsp - 39], bh
	mov r9d, edx
	mov byte ptr [rsp + 92], dl
	mov byte ptr [rsp + 149], dh
	shr edx, 24
	mov edi, r14d
	mov r8d, r10d
	mov byte ptr [rsp + 14], al
	mov eax, dword ptr [rsp + 216]
	mov dword ptr [rsp + 216], ecx
	shr ecx, 24
	mov byte ptr [rsp + 148], dl
	mov edx, r12d
	shr edi, 16
	shr r8d, 16
	shr r9d, 16
	shr r11d, 16
	mov byte ptr [rsp + 150], cl
	mov ecx, dword ptr [rsp + 248]
	shr edx, 16
	mov byte ptr [rsp + 2], dil
	mov byte ptr [rsp - 64], r8b
	movzx r8d, byte ptr [rsp + 174]
	mov byte ptr [rsp + 120], r9b
	movzx r9d, byte ptr [rsp + 172]
	mov byte ptr [rsp - 62], r11b
	movzx r11d, byte ptr [rsp + 168]
	mov byte ptr [rsp - 66], dl
	movzx edx, byte ptr [rsp + 206]
	mov byte ptr [rsp - 128], al
	mov byte ptr [rsp - 33], ah
	mov dword ptr [rsp + 236], eax
	shr eax, 24
	mov byte ptr [rsp - 34], al
	mov eax, dword ptr [rsp + 240]
	mov byte ptr [rsp - 4], cl
	mov byte ptr [rsp + 9], ch
	shl r8d, 24
	shl r9d, 24
	shl r11d, 24
	shl edx, 16
	movzx edi, byte ptr [rsp - 34]
	mov byte ptr [rsp - 32], al
	mov byte ptr [rsp + 13], ah
	mov dword ptr [rsp + 232], eax
	shr eax, 24
	mov byte ptr [rsp + 12], al
	mov eax, ebp
	shl edi, 24
	mov byte ptr [rsp - 84], al
	mov byte ptr [rsp - 41], ah
	shr eax, 24
	mov byte ptr [rsp - 42], al
	mov eax, dword ptr [rsp + 228]
	mov ebp, eax
	mov byte ptr [rsp - 76], al
	mov byte ptr [rsp - 35], ah
	shr eax, 24
	mov byte ptr [rsp - 36], al
	mov eax, r15d
	shr ebp, 16
	shr r15d, 16
	mov byte ptr [rsp - 92], al
	mov byte ptr [rsp - 47], ah
	shr eax, 24
	mov byte ptr [rsp - 56], bpl
	movzx ebp, byte ptr [rsp + 12]
	mov byte ptr [rsp - 68], r15b
	mov byte ptr [rsp - 48], al
	mov eax, r10d
	movzx r10d, byte ptr [rsp + 170]
	mov byte ptr [rsp - 112], al
	mov byte ptr [rsp - 43], ah
	shr eax, 24
	mov byte ptr [rsp - 44], al
	mov eax, dword ptr [rsp + 244]
	shl ebp, 24
	shl r10d, 24
	mov r13d, eax
	mov byte ptr [rsp - 104], al
	mov byte ptr [rsp - 37], ah
	shr eax, 24
	mov byte ptr [rsp - 38], al
	mov eax, r14d
	shr r13d, 16
	movzx r14d, byte ptr [rsp - 48]
	mov byte ptr [rsp - 8], al
	mov byte ptr [rsp + 11], ah
	shr eax, 24
	mov byte ptr [rsp - 58], r13b
	mov byte ptr [rsp + 10], al
	mov eax, dword ptr [rsp + 252]
	shl r14d, 24
	mov esi, eax
	mov byte ptr [rsp - 120], al
	mov byte ptr [rsp - 49], ah
	shr eax, 24
	mov byte ptr [rsp - 50], al
	mov eax, r12d
	shr esi, 16
	movzx r12d, byte ptr [rsp + 157]
	mov byte ptr [rsp - 88], al
	mov byte ptr [rsp - 45], ah
	shr eax, 24
	mov byte ptr [rsp - 70], sil
	movzx esi, byte ptr [rsp + 214]
	mov byte ptr [rsp - 46], al
	mov eax, ebx
	shr ebx, 24
	mov byte ptr [rsp - 40], bl
	mov ebx, ecx
	shr ecx, 24
	shr eax, 16
	mov byte ptr [rsp + 8], cl
	mov ecx, dword ptr [rsp + 220]
	mov byte ptr [rsp - 60], al
	shr ebx, 16
	shl r12d, 8
	shl esi, 24
	mov byte ptr [rsp], bl
	movzx ebx, byte ptr [rsp - 37]
	or edx, esi
	shr ecx, 16
	mov byte ptr [rsp + 6], cl
	mov ecx, dword ptr [rsp + 236]
	shl ebx, 8
	shr ecx, 16
	mov byte ptr [rsp - 54], cl
	mov ecx, dword ptr [rsp + 216]
	movzx esi, byte ptr [rsp - 54]
	shr ecx, 16
	mov byte ptr [rsp + 122], cl
	mov ecx, dword ptr [rsp + 232]
	shl esi, 16
	or esi, edi
	movzx edi, byte ptr [rsp - 36]
	shr ecx, 16
	mov byte ptr [rsp + 4], cl
	mov ecx, dword ptr [rsp + 224]
	shl edi, 24
	mov eax, ecx
	mov byte ptr [rsp - 96], cl
	mov byte ptr [rsp - 51], ch
	shr ecx, 24
	shr eax, 16
	mov byte ptr [rsp - 52], cl
	movzx ecx, byte ptr [rsp + 176]
	mov byte ptr [rsp - 72], al
	movzx eax, byte ptr [rsp + 215]
	shl eax, 8
	or eax, edx
	movzx edx, byte ptr [rsp - 128]
	or eax, ecx
	movzx ecx, byte ptr [rsp - 33]
	shl ecx, 8
	or ecx, esi
	movzx esi, byte ptr [rsp + 212]
	or ecx, edx
	movzx edx, byte ptr [rsp + 204]
	add ecx, eax
	movzx eax, byte ptr [rsp + 213]
	mov byte ptr [rsp - 128], cl
	mov byte ptr [rsp - 33], ch
	mov dword ptr [rsp + 216], ecx
	shr ecx, 24
	mov byte ptr [rsp - 34], cl
	movzx ecx, byte ptr [rsp + 196]
	shl esi, 24
	shl edx, 16
	or edx, esi
	shl eax, 8
	movzx esi, byte ptr [rsp - 56]
	or eax, edx
	movzx edx, byte ptr [rsp - 35]
	or eax, ecx
	movzx ecx, byte ptr [rsp - 76]
	shl esi, 16
	or esi, edi
	shl edx, 8
	movzx edi, byte ptr [rsp + 208]
	or edx, esi
	movzx esi, byte ptr [rsp + 210]
	or edx, ecx
	movzx ecx, byte ptr [rsp + 184]
	add edx, eax
	movzx eax, byte ptr [rsp + 211]
	mov byte ptr [rsp - 76], dl
	mov byte ptr [rsp - 35], dh
	mov dword ptr [rsp + 228], edx
	shr edx, 24
	shl edi, 24
	mov byte ptr [rsp - 36], dl
	movzx edx, byte ptr [rsp + 202]
	shl esi, 24
	shl eax, 8
	shl edx, 16
	or edx, esi
	movzx esi, byte ptr [rsp - 38]
	or eax, edx
	movzx edx, byte ptr [rsp - 58]
	or eax, ecx
	movzx ecx, byte ptr [rsp - 104]
	shl esi, 24
	shl edx, 16
	or edx, esi
	movzx esi, byte ptr [rsp + 200]
	or ebx, edx
	or ebx, ecx
	movzx ecx, byte ptr [rsp + 192]
	add ebx, eax
	movzx eax, byte ptr [rsp + 209]
	shl esi, 16
	mov byte ptr [rsp - 104], bl
	mov byte ptr [rsp - 37], bh
	mov dword ptr [rsp + 224], ebx
	shr ebx, 24
	or esi, edi
	movzx edi, byte ptr [rsp - 40]
	mov byte ptr [rsp - 38], bl
	movzx ebx, byte ptr [rsp - 39]
	shl eax, 8
	or eax, esi
	movzx esi, byte ptr [rsp - 60]
	or eax, ecx
	movzx ecx, byte ptr [rsp - 80]
	shl edi, 24
	shl ebx, 8
	shl esi, 16
	or esi, edi
	movzx edi, byte ptr [rsp + 146]
	or ebx, esi
	or ebx, ecx
	movzx ecx, byte ptr [rsp + 64]
	add ebx, eax
	movzx eax, byte ptr [rsp + 175]
	shl edi, 16
	mov esi, ebx
	mov byte ptr [rsp - 80], bl
	mov byte ptr [rsp - 39], bh
	shr ebx, 24
	or edi, r8d
	movzx r8d, byte ptr [rsp + 14]
	mov byte ptr [rsp - 40], bl
	movzx ebx, byte ptr [rsp + 15]
	shr esi, 16
	mov byte ptr [rsp - 60], sil
	movzx esi, byte ptr [rsp - 34]
	shl eax, 8
	or eax, edi
	movzx edi, byte ptr [rsp + 6]
	or eax, ecx
	movzx ecx, byte ptr [rsp - 16]
	shl r8d, 24
	shl ebx, 8
	shl edi, 16
	or edi, r8d
	or ebx, edi
	movzx edi, byte ptr [rsp + 144]
	or ebx, ecx
	movzx ecx, byte ptr [rsp + 116]
	add ebx, eax
	movzx eax, byte ptr [rsp + 173]
	mov r8d, ebx
	mov byte ptr [rsp - 16], bl
	mov byte ptr [rsp + 15], bh
	shr ebx, 24
	shl edi, 16
	mov byte ptr [rsp + 14], bl
	movzx ebx, byte ptr [rsp - 41]
	shr r8d, 16
	or edi, r9d
	movzx r9d, byte ptr [rsp - 42]
	mov byte ptr [rsp + 6], r8b
	shl eax, 8
	or eax, edi
	movzx edi, byte ptr [rsp - 62]
	or eax, ecx
	movzx ecx, byte ptr [rsp - 84]
	shl ebx, 8
	shl r9d, 24
	shl edi, 16
	or edi, r9d
	or ebx, edi
	movzx edi, byte ptr [rsp + 142]
	or ebx, ecx
	movzx ecx, byte ptr [rsp + 88]
	add ebx, eax
	movzx eax, byte ptr [rsp + 171]
	mov r9d, ebx
	mov byte ptr [rsp - 84], bl
	mov byte ptr [rsp - 41], bh
	shr ebx, 24
	shl edi, 16
	mov byte ptr [rsp - 42], bl
	movzx ebx, byte ptr [rsp - 43]
	shr r9d, 16
	or edi, r10d
	movzx r10d, byte ptr [rsp - 44]
	mov byte ptr [rsp - 62], r9b
	shl eax, 8
	or eax, edi
	movzx edi, byte ptr [rsp - 64]
	or eax, ecx
	movzx ecx, byte ptr [rsp - 112]
	shl ebx, 8
	shl r10d, 24
	shl edi, 16
	or edi, r10d
	or ebx, edi
	movzx edi, byte ptr [rsp + 140]
	or ebx, ecx
	movzx ecx, byte ptr [rsp + 112]
	add ebx, eax
	movzx eax, byte ptr [rsp + 169]
	mov r10d, ebx
	mov byte ptr [rsp - 112], bl
	mov byte ptr [rsp - 43], bh
	shr ebx, 24
	shl edi, 16
	mov byte ptr [rsp - 44], bl
	movzx ebx, byte ptr [rsp - 45]
	shr r10d, 16
	or edi, r11d
	movzx r11d, byte ptr [rsp - 46]
	mov byte ptr [rsp - 64], r10b
	shl eax, 8
	or eax, edi
	movzx edi, byte ptr [rsp - 66]
	or eax, ecx
	movzx ecx, byte ptr [rsp - 88]
	shl ebx, 8
	shl r11d, 24
	shl edi, 16
	or edi, r11d
	or ebx, edi
	movzx edi, byte ptr [rsp + 138]
	or ebx, ecx
	movzx ecx, byte ptr [rsp + 48]
	add ebx, eax
	movzx eax, byte ptr [rsp + 167]
	mov r11d, ebx
	mov byte ptr [rsp - 88], bl
	mov byte ptr [rsp - 45], bh
	shr ebx, 24
	mov byte ptr [rsp - 46], bl
	movzx ebx, byte ptr [rsp + 166]
	shl edi, 16
	shr r11d, 16
	mov byte ptr [rsp - 66], r11b
	shl eax, 8
	shl ebx, 24
	or edi, ebx
	movzx ebx, byte ptr [rsp + 13]
	or eax, edi
	movzx edi, byte ptr [rsp + 4]
	or eax, ecx
	movzx ecx, byte ptr [rsp - 32]
	shl ebx, 8
	shl edi, 16
	or edi, ebp
	movzx ebp, byte ptr [rsp + 164]
	or ebx, edi
	movzx edi, byte ptr [rsp + 108]
	or ebx, ecx
	add ebx, eax
	movzx eax, byte ptr [rsp + 165]
	mov edx, ebx
	mov byte ptr [rsp - 32], bl
	mov byte ptr [rsp + 13], bh
	shr ebx, 24
	shl ebp, 24
	mov byte ptr [rsp + 12], bl
	movzx ebx, byte ptr [rsp + 136]
	shr edx, 16
	mov byte ptr [rsp + 4], dl
	shl eax, 8
	shl ebx, 16
	or ebx, ebp
	movzx ebp, byte ptr [rsp - 68]
	or eax, ebx
	movzx ebx, byte ptr [rsp - 47]
	or eax, edi
	movzx edi, byte ptr [rsp - 92]
	shl ebp, 16
	or ebp, r14d
	shl ebx, 8
	movzx r14d, byte ptr [rsp + 162]
	or ebx, ebp
	or ebx, edi
	movzx edi, byte ptr [rsp + 80]
	add ebx, eax
	movzx eax, byte ptr [rsp + 163]
	mov ebp, ebx
	mov byte ptr [rsp - 92], bl
	mov byte ptr [rsp - 47], bh
	shr ebx, 24
	shl r14d, 24
	mov byte ptr [rsp - 48], bl
	movzx ebx, byte ptr [rsp + 134]
	shr ebp, 16
	mov byte ptr [rsp - 68], bpl
	shl eax, 8
	shl ebx, 16
	or ebx, r14d
	movzx r14d, byte ptr [rsp - 70]
	or eax, ebx
	movzx ebx, byte ptr [rsp - 50]
	or eax, edi
	movzx edi, byte ptr [rsp - 120]
	shl r14d, 16
	shl ebx, 24
	or r14d, ebx
	movzx ebx, byte ptr [rsp - 49]
	shl ebx, 8
	or ebx, r14d
	or ebx, edi
	movzx edi, byte ptr [rsp + 132]
	add ebx, eax
	movzx eax, byte ptr [rsp + 104]
	mov r14d, ebx
	mov byte ptr [rsp - 120], bl
	mov byte ptr [rsp - 49], bh
	shr ebx, 24
	mov byte ptr [rsp - 50], bl
	movzx ebx, byte ptr [rsp + 160]
	shr r14d, 16
	shl edi, 16
	mov byte ptr [rsp - 70], r14b
	shl ebx, 24
	or edi, ebx
	movzx ebx, byte ptr [rsp + 161]
	shl ebx, 8
	or ebx, edi
	movzx edi, byte ptr [rsp - 72]
	or ebx, eax
	movzx eax, byte ptr [rsp - 52]
	shl edi, 16
	shl eax, 24
	or edi, eax
	movzx eax, byte ptr [rsp - 51]
	shl eax, 8
	or eax, edi
	movzx edi, byte ptr [rsp - 96]
	or eax, edi
	movzx edi, byte ptr [rsp + 158]
	add eax, ebx
	movzx ebx, byte ptr [rsp + 122]
	mov r15d, eax
	mov byte ptr [rsp - 96], al
	mov byte ptr [rsp - 51], ah
	shr eax, 24
	mov byte ptr [rsp - 52], al
	movzx eax, byte ptr [rsp + 130]
	shr r15d, 16
	shl edi, 24
	mov byte ptr [rsp - 72], r15b
	shl ebx, 16
	shl eax, 16
	or eax, edi
	movzx edi, byte ptr [rsp + 159]
	shl edi, 8
	or edi, eax
	movzx eax, byte ptr [rsp + 32]
	or edi, eax
	movzx eax, byte ptr [rsp + 150]
	shl eax, 24
	or ebx, eax
	movzx eax, byte ptr [rsp + 151]
	shl eax, 8
	or eax, ebx
	movzx ebx, byte ptr [rsp + 16]
	or eax, ebx
	movzx ebx, byte ptr [rsp + 128]
	add eax, edi
	mov edi, eax
	mov byte ptr [rsp + 16], al
	mov byte ptr [rsp + 151], ah
	shr eax, 24
	mov byte ptr [rsp + 150], al
	movzx eax, byte ptr [rsp + 156]
	shr edi, 16
	shl ebx, 16
	mov byte ptr [rsp + 122], dil
	mov rdi, qword ptr [rsp + 256]
	shl eax, 24
	or ebx, eax
	movzx eax, byte ptr [rsp + 100]
	or r12d, ebx
	movzx ebx, byte ptr [rsp + 120]
	or r12d, eax
	movzx eax, byte ptr [rsp + 148]
	shl ebx, 16
	shl eax, 24
	or ebx, eax
	movzx eax, byte ptr [rsp + 149]
	shl eax, 8
	or eax, ebx
	movzx ebx, byte ptr [rsp + 92]
	or eax, ebx
	movzx ebx, byte ptr [rsp + 126]
	add eax, r12d
	movzx r12d, byte ptr [rsp + 2]
	mov r13d, eax
	mov byte ptr [rsp + 92], al
	mov byte ptr [rsp + 149], ah
	shr eax, 24
	mov byte ptr [rsp + 148], al
	movzx eax, byte ptr [rsp + 154]
	shr r13d, 16
	shl ebx, 16
	mov byte ptr [rsp + 120], r13b
	shl r12d, 16
	shl eax, 24
	or ebx, eax
	movzx eax, byte ptr [rsp + 155]
	shl eax, 8
	or eax, ebx
	movzx ebx, byte ptr [rsp + 72]
	or eax, ebx
	movzx ebx, byte ptr [rsp + 10]
	shl ebx, 24
	or r12d, ebx
	movzx ebx, byte ptr [rsp + 11]
	shl ebx, 8
	or ebx, r12d
	movzx r12d, byte ptr [rsp - 8]
	or ebx, r12d
	movzx r12d, byte ptr [rsp + 124]
	add ebx, eax
	movzx eax, byte ptr [rsp + 153]
	mov ecx, ebx
	mov byte ptr [rsp - 8], bl
	mov byte ptr [rsp + 11], bh
	shr ebx, 24
	mov byte ptr [rsp + 10], bl
	movzx ebx, byte ptr [rsp + 152]
	shr ecx, 16
	shl r12d, 16
	mov byte ptr [rsp + 2], cl
	movzx ecx, byte ptr [rsp - 33]
	shl eax, 8
	shl ebx, 24
	or r12d, ebx
	movzx ebx, byte ptr [rsp + 96]
	or eax, r12d
	movzx r12d, byte ptr [rsp]
	or eax, ebx
	movzx ebx, byte ptr [rsp + 8]
	shl r12d, 16
	shl ebx, 24
	or r12d, ebx
	movzx ebx, byte ptr [rsp + 9]
	shl ebx, 8
	or ebx, r12d
	movzx r12d, byte ptr [rsp - 4]
	or ebx, r12d
	add ebx, eax
	mov eax, dword ptr [rsp + 216]
	mov r12d, ebx
	mov byte ptr [rsp - 4], bl
	mov byte ptr [rsp + 9], bh
	shr ebx, 24
	shr r12d, 16
	mov byte ptr [rsp + 8], bl
	mov byte ptr [rsp], r12b
	shr eax, 16
	mov byte ptr [rsp - 54], al
	mov eax, dword ptr [rsp + 228]
	movzx edx, byte ptr [rsp - 54]
	shr eax, 16
	mov byte ptr [rsp - 56], al
	mov eax, dword ptr [rsp + 224]
	shr eax, 16
	mov byte ptr [rsp - 58], al
	movzx eax, byte ptr [rsp - 128]
	mov byte ptr [rdi], al
	mov byte ptr [rdi + 1], cl
	mov byte ptr [rdi + 2], dl
	mov byte ptr [rdi + 3], sil
	movzx eax, byte ptr [rsp - 76]
	movzx ecx, byte ptr [rsp - 35]
	movzx edx, byte ptr [rsp - 56]
	movzx esi, byte ptr [rsp - 36]
	mov byte ptr [rdi + 4], al
	mov byte ptr [rdi + 5], cl
	mov byte ptr [rdi + 6], dl
	mov byte ptr [rdi + 7], sil
	movzx eax, byte ptr [rsp - 104]
	movzx ecx, byte ptr [rsp - 37]
	movzx edx, byte ptr [rsp - 58]
	movzx esi, byte ptr [rsp - 38]
	mov byte ptr [rdi + 8], al
	mov byte ptr [rdi + 9], cl
	mov byte ptr [rdi + 10], dl
	mov byte ptr [rdi + 11], sil
	movzx eax, byte ptr [rsp - 80]
	movzx ecx, byte ptr [rsp - 39]
	movzx edx, byte ptr [rsp - 60]
	movzx esi, byte ptr [rsp - 40]
	mov byte ptr [rdi + 12], al
	mov byte ptr [rdi + 13], cl
	mov byte ptr [rdi + 14], dl
	mov byte ptr [rdi + 15], sil
	movzx eax, byte ptr [rsp - 16]
	movzx ecx, byte ptr [rsp + 15]
	movzx edx, byte ptr [rsp + 6]
	movzx esi, byte ptr [rsp + 14]
	mov byte ptr [rdi + 16], al
	mov byte ptr [rdi + 17], cl
	mov byte ptr [rdi + 18], dl
	mov byte ptr [rdi + 19], sil
	movzx eax, byte ptr [rsp - 84]
	movzx ecx, byte ptr [rsp - 41]
	movzx edx, byte ptr [rsp - 62]
	movzx esi, byte ptr [rsp - 42]
	mov byte ptr [rdi + 20], al
	mov byte ptr [rdi + 21], cl
	mov byte ptr [rdi + 22], dl
	mov byte ptr [rdi + 23], sil
	movzx eax, byte ptr [rsp - 112]
	movzx ecx, byte ptr [rsp - 43]
	movzx edx, byte ptr [rsp - 64]
	movzx esi, byte ptr [rsp - 44]
	mov byte ptr [rdi + 24], al
	mov byte ptr [rdi + 25], cl
	mov byte ptr [rdi + 26], dl
	mov byte ptr [rdi + 27], sil
	movzx eax, byte ptr [rsp - 88]
	movzx ecx, byte ptr [rsp - 45]
	movzx edx, byte ptr [rsp - 66]
	movzx esi, byte ptr [rsp - 46]
	mov byte ptr [rdi + 28], al
	mov byte ptr [rdi + 29], cl
	mov byte ptr [rdi + 30], dl
	mov byte ptr [rdi + 31], sil
	movzx eax, byte ptr [rsp - 32]
	movzx ecx, byte ptr [rsp + 13]
	movzx edx, byte ptr [rsp + 4]
	movzx esi, byte ptr [rsp + 12]
	mov byte ptr [rdi + 32], al
	mov byte ptr [rdi + 33], cl
	mov byte ptr [rdi + 34], dl
	mov byte ptr [rdi + 35], sil
	movzx eax, byte ptr [rsp - 92]
	movzx ecx, byte ptr [rsp - 47]
	movzx edx, byte ptr [rsp - 68]
	movzx esi, byte ptr [rsp - 48]
	mov byte ptr [rdi + 36], al
	mov byte ptr [rdi + 37], cl
	mov byte ptr [rdi + 38], dl
	mov byte ptr [rdi + 39], sil
	movzx eax, byte ptr [rsp - 120]
	movzx ecx, byte ptr [rsp - 49]
	movzx edx, byte ptr [rsp - 70]
	movzx esi, byte ptr [rsp - 50]
	mov byte ptr [rdi + 40], al
	mov byte ptr [rdi + 41], cl
	mov byte ptr [rdi + 42], dl
	mov byte ptr [rdi + 43], sil
	movzx eax, byte ptr [rsp - 96]
	movzx ecx, byte ptr [rsp - 51]
	movzx edx, byte ptr [rsp - 72]
	movzx esi, byte ptr [rsp - 52]
	mov byte ptr [rdi + 44], al
	mov byte ptr [rdi + 45], cl
	mov byte ptr [rdi + 46], dl
	mov byte ptr [rdi + 47], sil
	movzx eax, byte ptr [rsp + 16]
	movzx ecx, byte ptr [rsp + 151]
	movzx edx, byte ptr [rsp + 122]
	movzx esi, byte ptr [rsp + 150]
	mov byte ptr [rdi + 48], al
	mov byte ptr [rdi + 49], cl
	mov byte ptr [rdi + 50], dl
	mov byte ptr [rdi + 51], sil
	movzx eax, byte ptr [rsp + 92]
	movzx ecx, byte ptr [rsp + 149]
	movzx edx, byte ptr [rsp + 120]
	movzx esi, byte ptr [rsp + 148]
	mov byte ptr [rdi + 52], al
	mov byte ptr [rdi + 53], cl
	mov byte ptr [rdi + 54], dl
	mov byte ptr [rdi + 55], sil
	movzx eax, byte ptr [rsp - 8]
	movzx ecx, byte ptr [rsp + 11]
	movzx edx, byte ptr [rsp + 2]
	movzx esi, byte ptr [rsp + 10]
	mov byte ptr [rdi + 56], al
	mov byte ptr [rdi + 57], cl
	mov byte ptr [rdi + 58], dl
	mov byte ptr [rdi + 59], sil
	movzx eax, byte ptr [rsp - 4]
	movzx ecx, byte ptr [rsp + 9]
	movzx edx, byte ptr [rsp]
	movzx esi, byte ptr [rsp + 8]
	mov byte ptr [rdi + 60], al
	mov byte ptr [rdi + 61], cl
	mov byte ptr [rdi + 62], dl
	mov byte ptr [rdi + 63], sil
	mov byte ptr [rsp + 176], 0
	mov byte ptr [rsp + 215], 0
	mov byte ptr [rsp + 206], 0
	mov byte ptr [rsp + 214], 0
	mov byte ptr [rsp + 196], 0
	mov byte ptr [rsp + 213], 0
	mov byte ptr [rsp + 204], 0
	mov byte ptr [rsp + 212], 0
	mov byte ptr [rsp + 184], 0
	mov byte ptr [rsp + 211], 0
	mov byte ptr [rsp + 202], 0
	mov byte ptr [rsp + 210], 0
	mov byte ptr [rsp + 192], 0
	mov byte ptr [rsp + 209], 0
	mov byte ptr [rsp + 200], 0
	mov byte ptr [rsp + 208], 0
	mov byte ptr [rsp + 64], 0
	mov byte ptr [rsp + 175], 0
	mov byte ptr [rsp + 146], 0
	mov byte ptr [rsp + 174], 0
	mov byte ptr [rsp + 116], 0
	mov byte ptr [rsp + 173], 0
	mov byte ptr [rsp + 144], 0
	mov byte ptr [rsp + 172], 0
	mov byte ptr [rsp + 88], 0
	mov byte ptr [rsp + 171], 0
	mov byte ptr [rsp + 142], 0
	mov byte ptr [rsp + 170], 0
	mov byte ptr [rsp + 112], 0
	mov byte ptr [rsp + 169], 0
	mov byte ptr [rsp + 140], 0
	mov byte ptr [rsp + 168], 0
	mov byte ptr [rsp + 48], 0
	mov byte ptr [rsp + 167], 0
	mov byte ptr [rsp + 138], 0
	mov byte ptr [rsp + 166], 0
	mov byte ptr [rsp + 108], 0
	mov byte ptr [rsp + 165], 0
	mov byte ptr [rsp + 136], 0
	mov byte ptr [rsp + 164], 0
	mov byte ptr [rsp + 80], 0
	mov byte ptr [rsp + 163], 0
	mov byte ptr [rsp + 134], 0
	mov byte ptr [rsp + 162], 0
	mov byte ptr [rsp + 104], 0
	mov byte ptr [rsp + 161], 0
	mov byte ptr [rsp + 132], 0
	mov byte ptr [rsp + 160], 0
	mov byte ptr [rsp + 32], 0
	mov byte ptr [rsp + 159], 0
	mov byte ptr [rsp + 130], 0
	mov byte ptr [rsp + 158], 0
	mov byte ptr [rsp + 100], 0
	mov byte ptr [rsp + 157], 0
	mov byte ptr [rsp + 128], 0
	mov byte ptr [rsp + 156], 0
	mov byte ptr [rsp + 72], 0
	mov byte ptr [rsp + 155], 0
	mov byte ptr [rsp + 126], 0
	mov byte ptr [rsp + 154], 0
	mov byte ptr [rsp + 96], 0
	mov byte ptr [rsp + 153], 0
	mov byte ptr [rsp + 124], 0
	mov byte ptr [rsp + 152], 0
	mov byte ptr [rsp - 128], 0
	mov byte ptr [rsp - 33], 0
	mov byte ptr [rsp - 54], 0
	mov byte ptr [rsp - 34], 0
	mov byte ptr [rsp - 76], 0
	mov byte ptr [rsp - 35], 0
	mov byte ptr [rsp - 56], 0
	mov byte ptr [rsp - 36], 0
	mov byte ptr [rsp - 104], 0
	mov byte ptr [rsp - 37], 0
	mov byte ptr [rsp - 58], 0
	mov byte ptr [rsp - 38], 0
	mov byte ptr [rsp - 80], 0
	mov byte ptr [rsp - 39], 0
	mov byte ptr [rsp - 60], 0
	mov byte ptr [rsp - 40], 0
	mov byte ptr [rsp - 16], 0
	mov byte ptr [rsp + 15], 0
	mov byte ptr [rsp + 6], 0
	mov byte ptr [rsp + 14], 0
	mov byte ptr [rsp - 84], 0
	mov byte ptr [rsp - 41], 0
	mov byte ptr [rsp - 62], 0
	mov byte ptr [rsp - 42], 0
	mov byte ptr [rsp - 112], 0
	mov byte ptr [rsp - 43], 0
	mov byte ptr [rsp - 64], 0
	mov byte ptr [rsp - 44], 0
	mov byte ptr [rsp - 88], 0
	mov byte ptr [rsp - 45], 0
	mov byte ptr [rsp - 66], 0
	mov byte ptr [rsp - 46], 0
	mov byte ptr [rsp - 32], 0
	mov byte ptr [rsp + 13], 0
	mov byte ptr [rsp + 4], 0
	mov byte ptr [rsp + 12], 0
	mov byte ptr [rsp - 92], 0
	mov byte ptr [rsp - 47], 0
	mov byte ptr [rsp - 68], 0
	mov byte ptr [rsp - 48], 0
	mov byte ptr [rsp - 120], 0
	mov byte ptr [rsp - 49], 0
	mov byte ptr [rsp - 70], 0
	mov byte ptr [rsp - 50], 0
	mov byte ptr [rsp - 96], 0
	mov byte ptr [rsp - 51], 0
	mov byte ptr [rsp - 72], 0
	mov byte ptr [rsp - 52], 0
	mov byte ptr [rsp + 16], 0
	mov byte ptr [rsp + 151], 0
	mov byte ptr [rsp + 122], 0
	mov byte ptr [rsp + 150], 0
	mov byte ptr [rsp + 92], 0
	mov byte ptr [rsp + 149], 0
	mov byte ptr [rsp + 120], 0
	mov byte ptr [rsp + 148], 0
	mov byte ptr [rsp - 8], 0
	mov byte ptr [rsp + 11], 0
	mov byte ptr [rsp + 2], 0
	mov byte ptr [rsp + 10], 0
	mov byte ptr [rsp - 4], 0
	mov byte ptr [rsp + 9], 0
	mov byte ptr [rsp], 0
	mov byte ptr [rsp + 8], 0
	add rsp, 264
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
	.size chacha20_block_9ecc0, . - chacha20_block_9ecc0
.endif

// Encrypts data and computes its authentication tag.
.ifndef FROM_C_chacha20_poly1305_encrypt_a0680
	.section .text.chacha20_poly1305_encrypt_a0680,"ax",@progbits
	.globl chacha20_poly1305_encrypt_a0680
	.type chacha20_poly1305_encrypt_a0680,@function
chacha20_poly1305_encrypt_a0680:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov r13, rsi
	mov r15, rdi
	mov dword ptr [rbp - 44], ecx
	mov r12, rdx
	mov rdi, r8
	mov esi, r9d
	mov ebx, r9d
	mov r14, r8
	mov rdx, r15
	mov rcx, r13
	call chacha20_xor_a0a80
	mov rdi, qword ptr [rbp + 16]
	mov r8d, dword ptr [rbp - 44]
	mov rsi, r15
	mov rdx, r13
	mov rcx, r12
	mov r9, r14
	mov dword ptr [rsp], ebx
	call poly1305_aead_tag_a0cf0
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	int3
	.size chacha20_poly1305_encrypt_a0680, . - chacha20_poly1305_encrypt_a0680
.endif

// Verifies the tag and then decrypts the data.
.ifndef FROM_C_chacha20_poly1305_decrypt_a06e0
	.section .text.chacha20_poly1305_decrypt_a06e0,"ax",@progbits
	.globl chacha20_poly1305_decrypt_a06e0
	.type chacha20_poly1305_decrypt_a06e0,@function
chacha20_poly1305_decrypt_a06e0:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	mov r13, qword ptr [rbp + 16]
	mov r15, r8
	mov r12, rdi
	mov r14, rsi
	mov r8d, ecx
	mov rcx, rdx
	mov ebx, r9d
	mov dword ptr [rsp], r9d
	lea rdi, [rbp - 64]
	mov rsi, r12
	mov rdx, r14
	mov r9, r15
	call poly1305_aead_tag_a0cf0
	vmovdqu xmm0, xmmword ptr [r13]
	mov eax, 4294967295
	vpxor xmm0, xmm0, xmmword ptr [rbp - 64]
	vptest xmm0, xmm0
	jne .La0746
	mov rdi, r15
	mov esi, ebx
	mov rdx, r12
	mov rcx, r14
	call chacha20_xor_a0a80
	xor eax, eax
.La0746:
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
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size chacha20_poly1305_decrypt_a06e0, . - chacha20_poly1305_decrypt_a06e0
.endif

// Multiplies two Curve25519 field elements.
.ifndef FROM_C_fe25519_multiply_a0760
	.section .text.fe25519_multiply_a0760,"ax",@progbits
	.globl fe25519_multiply_a0760
	.type fe25519_multiply_a0760,@function
fe25519_multiply_a0760:
	push rbp
	push r15
	push r14
	push r13
	push r12
	push rbx
	mov r10, rdx
	mov qword ptr [rsp - 8], rdi
	mov rdx, qword ptr [rdx]
	mov rdi, qword ptr [rsi]
	mov r13, qword ptr [rsi + 24]
	mov r12, qword ptr [rsi + 32]
	mov rax, qword ptr [r10 + 24]
	mov qword ptr [rsp - 104], rdi
	mov r14, rdx
	mulx rdi, r8, rdi
	lea rcx, [rax + 8*rax]
	mov qword ptr [rsp - 32], rax
	mov qword ptr [rsp - 72], r14
	lea r11, [rax + 2*rcx]
	mov rax, qword ptr [r10 + 32]
	mov qword ptr [rsp - 112], r11
	lea rcx, [rax + 8*rax]
	mov qword ptr [rsp - 16], rax
	lea r9, [rax + 2*rcx]
	mov rax, qword ptr [rsi + 8]
	mov qword ptr [rsp - 64], r9
	mov rdx, rax
	mov qword ptr [rsp - 96], rax
	mov rax, qword ptr [r10 + 16]
	mulx rbx, r9, r9
	add r9, r8
	mov qword ptr [rsp - 88], rax
	adc rbx, rdi
	mov rdi, qword ptr [rsi + 16]
	mov rdx, rdi
	mov qword ptr [rsp - 80], rdi
	mulx rbp, r15, r11
	lea rdx, [rax + 8*rax]
	lea r11, [rax + 2*rdx]
	mov rdx, r13
	mulx rax, r8, r11
	add r15, r9
	mov r9, qword ptr [rsp - 104]
	adc rbp, rbx
	add r8, r15
	adc rax, rbp
	mov rbp, qword ptr [r10 + 8]
	lea rdx, [rbp + 8*rbp]
	lea r15, [rbp + 2*rdx]
	mov rdx, r12
	mulx r15, rcx, r15
	mov rdx, r9
	add rcx, r8
	mov r8, qword ptr [rsp - 96]
	adc r15, rax
	mulx rax, rsi, rbp
	mov qword ptr [rsp - 24], rcx
	mov rcx, r14
	mov rdx, r8
	mulx r10, rbx, r14
	mov r14, qword ptr [rsp - 64]
	mov rdx, rdi
	mov rdi, qword ptr [rsp - 112]
	add rbx, rsi
	adc r10, rax
	mulx rsi, rax, r14
	mov rdx, r13
	add rax, rbx
	adc rsi, r10
	mulx rbx, r10, rdi
	mov rdx, r12
	mulx r11, rdx, r11
	add r10, rax
	adc rbx, rsi
	add rdx, r10
	adc r11, rbx
	mov qword ptr [rsp - 48], rdx
	mov rdx, r9
	mov qword ptr [rsp - 40], r11
	mov r11, qword ptr [rsp - 88]
	mulx rax, rsi, r11
	mov rdx, r8
	mov r8, qword ptr [rsp - 80]
	mulx rbx, r10, rbp
	add r10, rsi
	mov rdx, r8
	adc rbx, rax
	mulx rsi, rax, rcx
	mov rdx, r13
	add rax, r10
	mulx rcx, r10, r14
	mov rdx, r12
	adc rsi, rbx
	add r10, rax
	adc rcx, rsi
	mulx rsi, rdx, rdi
	add rdx, r10
	mov r10, qword ptr [rsp - 96]
	mov qword ptr [rsp - 56], rdx
	mov rdx, r9
	mov r9, qword ptr [rsp - 32]
	adc rsi, rcx
	mov qword ptr [rsp - 112], rsi
	mulx rax, rcx, r9
	mov rdx, r10
	mulx rbx, rdi, r11
	mov rdx, r8
	mov r11, r8
	add rdi, rcx
	adc rbx, rax
	mulx rcx, rax, rbp
	mov rdx, r13
	add rax, rdi
	mov rdi, qword ptr [rsp - 72]
	adc rcx, rbx
	mulx rsi, r8, rdi
	mov rdx, r12
	mulx r14, rbx, r14
	mov rdx, qword ptr [rsp - 104]
	add r8, rax
	adc rsi, rcx
	add rbx, r8
	mulx rax, rcx, qword ptr [rsp - 16]
	mov rdx, r10
	adc r14, rsi
	mulx r8, rsi, r9
	mov rdx, r11
	add rsi, rcx
	mulx rcx, r10, qword ptr [rsp - 88]
	mov rdx, r13
	adc r8, rax
	mulx r11, r9, rbp
	mov rdx, r12
	mov r12, qword ptr [rsp - 24]
	mov rax, r12
	add r10, rsi
	mov rsi, r15
	adc rcx, r8
	mulx rdx, r8, rdi
	add r9, r10
	adc r11, rcx
	add r8, r9
	adc rdx, r11
	shl r15, 13
	shr rax, 51
	shr rsi, 51
	or rax, r15
	add rax, qword ptr [rsp - 48]
	adc rsi, qword ptr [rsp - 40]
	mov rcx, rax
	shr rcx, 51
	mov r9, rsi
	shl rsi, 13
	or rcx, rsi
	shr r9, 51
	add rcx, qword ptr [rsp - 56]
	adc r9, qword ptr [rsp - 112]
	mov rsi, rcx
	shr rsi, 51
	mov r10, r9
	shl r9, 13
	or rsi, r9
	shr r10, 51
	add rsi, rbx
	adc r10, r14
	mov rdi, rsi
	mov r9, r10
	shl r10, 13
	shr rdi, 51
	or rdi, r10
	shr r9, 51
	add rdi, r8
	mov r8b, 51
	adc r9, rdx
	mov rdx, rdi
	bzhi r10, r12, r8
	mov r11, r9
	shr rdx, 51
	shr r9, 51
	shl r11, 13
	or rdx, r11
	lea r11, [r9 + 8*r9]
	lea r9, [r9 + 2*r11]
	mov r11d, 19
	mulx rdx, r11, r11
	add r11, r10
	mov r10, qword ptr [rsp - 8]
	adc rdx, r9
	bzhi r9, r11, r8
	shr r11, 51
	bzhi rax, rax, r8
	bzhi rcx, rcx, r8
	shl rdx, 13
	or r11, rdx
	bzhi rdx, rsi, r8
	add r11, rax
	mov qword ptr [r10], r9
	mov qword ptr [r10 + 8], r11
	mov qword ptr [r10 + 16], rcx
	bzhi rcx, rdi, r8
	mov qword ptr [r10 + 24], rdx
	mov qword ptr [r10 + 32], rcx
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
	.size fe25519_multiply_a0760, . - fe25519_multiply_a0760
.endif

// Encrypts or decrypts a buffer with the ChaCha20 key stream.
.ifndef FROM_C_chacha20_xor_a0a80
	.section .text.chacha20_xor_a0a80,"ax",@progbits
	.globl chacha20_xor_a0a80
	.type chacha20_xor_a0a80,@function
chacha20_xor_a0a80:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 120
	mov qword ptr [rbp - 160], rcx
	mov qword ptr [rbp - 152], rdx
	test esi, esi
	jle .La0bd5
	mov eax, esi
	mov r12, rdi
	mov r14d, esi
	mov edx, 1
	xor ecx, ecx
	mov esi, 63
	xor edi, edi
	xor r13d, r13d
	dec eax
	shr eax, 6
	inc eax
	mov dword ptr [rbp - 116], eax
	jmp .La0aed
	.byte 0x0f,0x1f,0x40,0x00
.La0ad0:
	lea eax, [rdx + 1]
	add r13, 64
	inc rcx
	add r12, 64
	add rdi, -64
	cmp edx, dword ptr [rbp - 116]
	mov edx, eax
	je .La0bd5
.La0aed:
	cmp r13, r14
	mov rbx, r14
	mov qword ptr [rbp - 144], rcx
	mov rax, rcx
	mov rcx, qword ptr [rbp - 160]
	mov qword ptr [rbp - 128], rdi
	mov qword ptr [rbp - 136], rdx
	cmova rbx, r13
	lea r15, [rbx + rdi]
	lea rdi, [rbp - 112]
	cmp r15, 63
	cmovae r15, rsi
	mov rsi, qword ptr [rbp - 152]
	shl rax, 6
	sub rbx, rax
	vzeroupper
	call chacha20_block_9ecc0
	cmp rbx, 32
	jae .La0b50
	mov rcx, qword ptr [rbp - 144]
	xor ebx, ebx
	mov esi, 63
	jmp .La0ba2
	nop
.La0b50:
	cmp rbx, 63
	mov eax, 63
	mov ecx, 32
	mov esi, 63
	cmovae rbx, rax
	inc rbx
	mov eax, ebx
	and eax, 31
	cmove rax, rcx
	sub r15, rax
	sub rbx, rax
	xor eax, eax
	inc r15
	.byte 0x66,0x90
.La0b80:
	vmovups ymm0, ymmword ptr [r12 + rax]
	vxorps ymm0, ymm0, ymmword ptr [rbp + rax - 112]
	vmovups ymmword ptr [r12 + rax], ymm0
	add rax, 32
	cmp r15, rax
	jne .La0b80
	mov rcx, qword ptr [rbp - 144]
.La0ba2:
	mov rdx, qword ptr [rbp - 136]
	mov rdi, qword ptr [rbp - 128]
	nop dword ptr [rax]
.La0bb0:
	lea rax, [r13 + rbx]
	cmp rax, r14
	jae .La0ad0
	movzx eax, byte ptr [rbp + rbx - 112]
	xor byte ptr [r12 + rbx], al
	inc rbx
	cmp rbx, 64
	jne .La0bb0
	jmp .La0ad0
.La0bd5:
	mov byte ptr [rbp - 112], 0
	mov byte ptr [rbp - 111], 0
	mov byte ptr [rbp - 110], 0
	mov byte ptr [rbp - 109], 0
	mov byte ptr [rbp - 108], 0
	mov byte ptr [rbp - 107], 0
	mov byte ptr [rbp - 106], 0
	mov byte ptr [rbp - 105], 0
	mov byte ptr [rbp - 104], 0
	mov byte ptr [rbp - 103], 0
	mov byte ptr [rbp - 102], 0
	mov byte ptr [rbp - 101], 0
	mov byte ptr [rbp - 100], 0
	mov byte ptr [rbp - 99], 0
	mov byte ptr [rbp - 98], 0
	mov byte ptr [rbp - 97], 0
	mov byte ptr [rbp - 96], 0
	mov byte ptr [rbp - 95], 0
	mov byte ptr [rbp - 94], 0
	mov byte ptr [rbp - 93], 0
	mov byte ptr [rbp - 92], 0
	mov byte ptr [rbp - 91], 0
	mov byte ptr [rbp - 90], 0
	mov byte ptr [rbp - 89], 0
	mov byte ptr [rbp - 88], 0
	mov byte ptr [rbp - 87], 0
	mov byte ptr [rbp - 86], 0
	mov byte ptr [rbp - 85], 0
	mov byte ptr [rbp - 84], 0
	mov byte ptr [rbp - 83], 0
	mov byte ptr [rbp - 82], 0
	mov byte ptr [rbp - 81], 0
	mov byte ptr [rbp - 80], 0
	mov byte ptr [rbp - 79], 0
	mov byte ptr [rbp - 78], 0
	mov byte ptr [rbp - 77], 0
	mov byte ptr [rbp - 76], 0
	mov byte ptr [rbp - 75], 0
	mov byte ptr [rbp - 74], 0
	mov byte ptr [rbp - 73], 0
	mov byte ptr [rbp - 72], 0
	mov byte ptr [rbp - 71], 0
	mov byte ptr [rbp - 70], 0
	mov byte ptr [rbp - 69], 0
	mov byte ptr [rbp - 68], 0
	mov byte ptr [rbp - 67], 0
	mov byte ptr [rbp - 66], 0
	mov byte ptr [rbp - 65], 0
	mov byte ptr [rbp - 64], 0
	mov byte ptr [rbp - 63], 0
	mov byte ptr [rbp - 62], 0
	mov byte ptr [rbp - 61], 0
	mov byte ptr [rbp - 60], 0
	mov byte ptr [rbp - 59], 0
	mov byte ptr [rbp - 58], 0
	mov byte ptr [rbp - 57], 0
	mov byte ptr [rbp - 56], 0
	mov byte ptr [rbp - 55], 0
	mov byte ptr [rbp - 54], 0
	mov byte ptr [rbp - 53], 0
	mov byte ptr [rbp - 52], 0
	mov byte ptr [rbp - 51], 0
	mov byte ptr [rbp - 50], 0
	mov byte ptr [rbp - 49], 0
	add rsp, 120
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
	.size chacha20_xor_a0a80, . - chacha20_xor_a0a80
.endif

// Computes the Poly1305 tag over the header and ciphertext.
.ifndef FROM_C_poly1305_aead_tag_a0cf0
	.section .text.poly1305_aead_tag_a0cf0,"ax",@progbits
	.globl poly1305_aead_tag_a0cf0
	.type poly1305_aead_tag_a0cf0,@function
poly1305_aead_tag_a0cf0:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 168
	movsxd rbx, dword ptr [rbp + 16]
	mov r15, rcx
	mov rcx, rdx
	mov qword ptr [rbp - 184], rdi
	mov r12d, r8d
	lea rdi, [rbp - 160]
	xor edx, edx
	mov r14, r9
	mov qword ptr [rbp - 208], r12
	mov qword ptr [rbp - 200], rbx
	call chacha20_block_9ecc0
	mov esi, dword ptr [rbp - 156]
	mov edx, dword ptr [rbp - 160]
	mov eax, dword ptr [rbp - 152]
	mov ecx, dword ptr [rbp - 148]
	vmovaps xmm1, xmmword ptr [rbp - 144]
	vxorps xmm0, xmm0, xmm0
	mov r8d, esi
	mov edi, edx
	shr edx, 26
	shr esi, 20
	shl r8d, 6
	and edi, 67108863
	or r8d, edx
	mov edx, eax
	mov dword ptr [rbp - 96], edi
	shr eax, 14
	lea rdi, [rbp + r12 - 176]
	shl edx, 12
	and r8d, 67108611
	or edx, esi
	mov dword ptr [rbp - 92], r8d
	xor esi, esi
	and edx, 67092735
	mov dword ptr [rbp - 88], edx
	mov edx, 5128
	bextr edx, ecx, edx
	shl ecx, 18
	or ecx, eax
	and ecx, 66076671
	mov dword ptr [rbp - 84], ecx
	mov dword ptr [rbp - 80], edx
	mov edx, 16
	vmovups xmmword ptr [rbp - 76], xmm0
	mov dword ptr [rbp - 60], 0
	vmovups xmmword ptr [rbp - 56], xmm1
	sub rdx, r12
	call qword ptr [rip + memset_ptr]
	lea r13, [rbp - 176]
	mov rsi, r15
	mov rdx, r12
	mov rdi, r13
	call qword ptr [rip + memcpy_ptr]
	lea rdi, [rbp - 96]
	mov rsi, r13
	call poly1305_block_a1230
	cmp rbx, 16
	jl .La1212
	lea r15, [rbp - 96]
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.La0e10:
	mov rdi, r15
	mov rsi, r14
	call poly1305_block_a1230
	lea eax, [rbx - 16]
	add r14, 16
	cmp ebx, 31
	mov ebx, eax
	ja .La0e10
	test eax, eax
	je .La0e5b
.La0e2d:
	lea r15, [rbp - 176]
	vxorps xmm0, xmm0, xmm0
	movsxd rdx, eax
	mov rsi, r14
	mov rdi, r15
	vmovaps xmmword ptr [rbp - 176], xmm0
	call qword ptr [rip + memcpy_ptr]
	lea rdi, [rbp - 96]
	mov rsi, r15
	call poly1305_block_a1230
.La0e5b:
	lea rdi, [rbp - 96]
	lea rsi, [rbp - 208]
	call poly1305_block_a1230
	mov esi, dword ptr [rbp - 76]
	mov ecx, esi
	and esi, 67108863
	shr ecx, 26
	add ecx, dword ptr [rbp - 72]
	mov edx, ecx
	and ecx, 67108863
	shr edx, 26
	add edx, dword ptr [rbp - 68]
	mov r9d, edx
	and edx, 67108863
	shr r9d, 26
	add r9d, dword ptr [rbp - 64]
	mov r11d, r9d
	and r9d, 67108863
	shr r11d, 26
	add r11d, dword ptr [rbp - 60]
	mov eax, r11d
	and r11d, 67108863
	shr eax, 26
	lea eax, [rax + 4*rax]
	add eax, esi
	mov edi, eax
	and eax, 67108863
	shr edi, 26
	add edi, ecx
	mov r8d, edi
	and edi, 67108863
	shr r8d, 26
	add r8d, edx
	mov esi, r8d
	and r8d, 67108863
	shr esi, 26
	add esi, r9d
	mov r10d, esi
	and esi, 67108863
	shr r10d, 26
	add r10d, r11d
	mov ecx, r10d
	mov r9d, r10d
	shr ecx, 26
	and r9d, 67108863
	lea ecx, [rcx + 4*rcx]
	lea r12d, [rcx + rax]
	lea eax, [rax + rcx + 5]
	mov ecx, eax
	shr ecx, 26
	add ecx, edi
	mov edx, ecx
	shr edx, 26
	add edx, r8d
	mov r15d, edx
	shr r15d, 26
	add r15d, esi
	mov ebx, r15d
	shr ebx, 26
	add ebx, r9d
	mov r14d, ebx
	shr r14d, 26
	mov r9d, r14d
	dec r14d
	neg r9d
	and r8d, r14d
	and r12d, r14d
	and edi, r14d
	and esi, r14d
	and r14d, r10d
	mov r11d, r9d
	and r9d, ebx
	and r11d, 67108863
	or r9d, r14d
	and edx, r11d
	and eax, r11d
	and ecx, r11d
	and r11d, r15d
	shl r9, 40
	or edx, r8d
	or ecx, edi
	or r11d, esi
	or eax, r12d
	mov rdi, qword ptr [rbp - 48]
	mov esi, edx
	shl rcx, 26
	shl rdx, 52
	shl r11, 14
	shr esi, 12
	add rax, qword ptr [rbp - 56]
	adc rdi, 0
	add rax, rcx
	adc rdi, 0
	add rax, rdx
	mov rdx, qword ptr [rbp - 184]
	adc rdi, rsi
	add r9, r11
	add r9, rdi
	mov qword ptr [rdx], rax
	mov qword ptr [rdx + 8], r9
	mov byte ptr [rbp - 96], 0
	mov byte ptr [rbp - 95], 0
	mov byte ptr [rbp - 94], 0
	mov byte ptr [rbp - 93], 0
	mov byte ptr [rbp - 92], 0
	mov byte ptr [rbp - 91], 0
	mov byte ptr [rbp - 90], 0
	mov byte ptr [rbp - 89], 0
	mov byte ptr [rbp - 88], 0
	mov byte ptr [rbp - 87], 0
	mov byte ptr [rbp - 86], 0
	mov byte ptr [rbp - 85], 0
	mov byte ptr [rbp - 84], 0
	mov byte ptr [rbp - 83], 0
	mov byte ptr [rbp - 82], 0
	mov byte ptr [rbp - 81], 0
	mov byte ptr [rbp - 80], 0
	mov byte ptr [rbp - 79], 0
	mov byte ptr [rbp - 78], 0
	mov byte ptr [rbp - 77], 0
	mov byte ptr [rbp - 76], 0
	mov byte ptr [rbp - 75], 0
	mov byte ptr [rbp - 74], 0
	mov byte ptr [rbp - 73], 0
	mov byte ptr [rbp - 72], 0
	mov byte ptr [rbp - 71], 0
	mov byte ptr [rbp - 70], 0
	mov byte ptr [rbp - 69], 0
	mov byte ptr [rbp - 68], 0
	mov byte ptr [rbp - 67], 0
	mov byte ptr [rbp - 66], 0
	mov byte ptr [rbp - 65], 0
	mov byte ptr [rbp - 64], 0
	mov byte ptr [rbp - 63], 0
	mov byte ptr [rbp - 62], 0
	mov byte ptr [rbp - 61], 0
	mov byte ptr [rbp - 60], 0
	mov byte ptr [rbp - 59], 0
	mov byte ptr [rbp - 58], 0
	mov byte ptr [rbp - 57], 0
	mov byte ptr [rbp - 56], 0
	mov byte ptr [rbp - 55], 0
	mov byte ptr [rbp - 54], 0
	mov byte ptr [rbp - 53], 0
	mov byte ptr [rbp - 52], 0
	mov byte ptr [rbp - 51], 0
	mov byte ptr [rbp - 50], 0
	mov byte ptr [rbp - 49], 0
	mov byte ptr [rbp - 48], 0
	mov byte ptr [rbp - 47], 0
	mov byte ptr [rbp - 46], 0
	mov byte ptr [rbp - 45], 0
	mov byte ptr [rbp - 44], 0
	mov byte ptr [rbp - 43], 0
	mov byte ptr [rbp - 42], 0
	mov byte ptr [rbp - 41], 0
	mov byte ptr [rbp - 160], 0
	mov byte ptr [rbp - 159], 0
	mov byte ptr [rbp - 158], 0
	mov byte ptr [rbp - 157], 0
	mov byte ptr [rbp - 156], 0
	mov byte ptr [rbp - 155], 0
	mov byte ptr [rbp - 154], 0
	mov byte ptr [rbp - 153], 0
	mov byte ptr [rbp - 152], 0
	mov byte ptr [rbp - 151], 0
	mov byte ptr [rbp - 150], 0
	mov byte ptr [rbp - 149], 0
	mov byte ptr [rbp - 148], 0
	mov byte ptr [rbp - 147], 0
	mov byte ptr [rbp - 146], 0
	mov byte ptr [rbp - 145], 0
	mov byte ptr [rbp - 144], 0
	mov byte ptr [rbp - 143], 0
	mov byte ptr [rbp - 142], 0
	mov byte ptr [rbp - 141], 0
	mov byte ptr [rbp - 140], 0
	mov byte ptr [rbp - 139], 0
	mov byte ptr [rbp - 138], 0
	mov byte ptr [rbp - 137], 0
	mov byte ptr [rbp - 136], 0
	mov byte ptr [rbp - 135], 0
	mov byte ptr [rbp - 134], 0
	mov byte ptr [rbp - 133], 0
	mov byte ptr [rbp - 132], 0
	mov byte ptr [rbp - 131], 0
	mov byte ptr [rbp - 130], 0
	mov byte ptr [rbp - 129], 0
	mov byte ptr [rbp - 128], 0
	mov byte ptr [rbp - 127], 0
	mov byte ptr [rbp - 126], 0
	mov byte ptr [rbp - 125], 0
	mov byte ptr [rbp - 124], 0
	mov byte ptr [rbp - 123], 0
	mov byte ptr [rbp - 122], 0
	mov byte ptr [rbp - 121], 0
	mov byte ptr [rbp - 120], 0
	mov byte ptr [rbp - 119], 0
	mov byte ptr [rbp - 118], 0
	mov byte ptr [rbp - 117], 0
	mov byte ptr [rbp - 116], 0
	mov byte ptr [rbp - 115], 0
	mov byte ptr [rbp - 114], 0
	mov byte ptr [rbp - 113], 0
	mov byte ptr [rbp - 112], 0
	mov byte ptr [rbp - 111], 0
	mov byte ptr [rbp - 110], 0
	mov byte ptr [rbp - 109], 0
	mov byte ptr [rbp - 108], 0
	mov byte ptr [rbp - 107], 0
	mov byte ptr [rbp - 106], 0
	mov byte ptr [rbp - 105], 0
	mov byte ptr [rbp - 104], 0
	mov byte ptr [rbp - 103], 0
	mov byte ptr [rbp - 102], 0
	mov byte ptr [rbp - 101], 0
	mov byte ptr [rbp - 100], 0
	mov byte ptr [rbp - 99], 0
	mov byte ptr [rbp - 98], 0
	mov byte ptr [rbp - 97], 0
	add rsp, 168
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.La1212:
	mov eax, ebx
	test eax, eax
	jne .La0e2d
	jmp .La0e5b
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
	.size poly1305_aead_tag_a0cf0, . - poly1305_aead_tag_a0cf0
.endif

// Adds one 16 byte block into the Poly1305 state.
.ifndef FROM_C_poly1305_block_a1230
	.section .text.poly1305_block_a1230,"ax",@progbits
	.globl poly1305_block_a1230
	.type poly1305_block_a1230,@function
poly1305_block_a1230:
	push rbp
	push r15
	push r14
	push r13
	push r12
	push rbx
	mov eax, dword ptr [rdi + 12]
	mov ebp, dword ptr [rsi + 4]
	mov r14d, dword ptr [rsi + 8]
	mov r9d, dword ptr [rdi]
	mov r11d, dword ptr [rdi + 8]
	mov qword ptr [rsp - 16], rdi
	lea r10d, [rax + 4*rax]
	mov qword ptr [rsp - 32], rax
	mov eax, dword ptr [rdi + 16]
	mov ebx, ebp
	mov ecx, r14d
	shr ebp, 20
	shr r14d, 14
	mov rdx, r9
	mov qword ptr [rsp - 24], r9
	shl ebx, 6
	shl ecx, 12
	mov qword ptr [rsp - 40], r10
	or ecx, ebp
	mov ebp, dword ptr [rdi + 4]
	and ecx, 67108863
	add ecx, dword ptr [rdi + 28]
	mov qword ptr [rsp - 8], rax
	lea r13d, [rax + 4*rax]
	mov eax, dword ptr [rsi]
	lea r12d, [rbp + 4*rbp]
	mov r8d, eax
	shr eax, 26
	or ebx, eax
	mov eax, dword ptr [rsi + 12]
	mov rsi, rcx
	and r8d, 67108863
	add r8d, dword ptr [rdi + 20]
	and ebx, 67108863
	add ebx, dword ptr [rdi + 24]
	imul rsi, r10
	lea r10d, [r11 + 4*r11]
	mov r15d, eax
	shr eax, 8
	shl r15d, 18
	imul rdx, r8
	or r15d, r14d
	mov r14d, dword ptr [rdi + 36]
	and r15d, 67108863
	add r15d, dword ptr [rdi + 32]
	mov rdi, r9
	lea r14d, [r14 + rax + 16777216]
	mov rax, rbx
	imul rax, r13
	imul r12, r14
	add rsi, rax
	mov rax, r15
	imul rax, r10
	imul r10, r14
	add rax, rdx
	mov rdx, r8
	add rax, rsi
	imul rdx, rbp
	mov rsi, r9
	mov r9, r11
	add r12, rax
	mov rax, rcx
	imul rsi, rbx
	imul rax, r13
	add rax, rdx
	mov rdx, r15
	imul rdx, qword ptr [rsp - 40]
	add rdx, rsi
	mov rsi, r15
	add rdx, rax
	mov rax, r8
	imul rsi, r13
	imul r13, r14
	add r10, rdx
	mov rdx, rbx
	imul rax, r11
	mov r11, r8
	imul r11, qword ptr [rsp - 32]
	imul r8, qword ptr [rsp - 8]
	imul rdx, rbp
	add rdx, rax
	mov rax, rdi
	mov rdi, qword ptr [rsp - 40]
	imul rax, rcx
	imul rdi, r14
	add rsi, rax
	mov rax, rbx
	imul rbx, qword ptr [rsp - 32]
	add rsi, rdx
	mov rdx, qword ptr [rsp - 24]
	imul rax, r9
	add rdi, rsi
	mov rsi, rcx
	imul rcx, r9
	imul rsi, rbp
	imul r14, rdx
	imul rdx, r15
	add rax, r11
	imul r15, rbp
	add rbx, r8
	add rdx, rsi
	add r15, rcx
	add rdx, rax
	add r15, rbx
	add r13, rdx
	mov rdx, r12
	add r14, r15
	and r12d, 67108863
	shr rdx, 26
	add rdx, r10
	mov rax, rdx
	and edx, 67108863
	shr rax, 26
	add rax, rdi
	mov rcx, rax
	shr rcx, 26
	add rcx, r13
	mov rsi, rcx
	shr rsi, 26
	add rsi, r14
	mov rdi, rsi
	and esi, 67108863
	shr rdi, 26
	lea rdi, [rdi + 4*rdi]
	add rdi, r12
	vmovd xmm0, edi
	shr rdi, 26
	add edi, edx
	vpinsrd xmm0, xmm0, edi, 1
	vpinsrd xmm0, xmm0, eax, 2
	mov rax, qword ptr [rsp - 16]
	vpinsrd xmm0, xmm0, ecx, 3
	vpand xmm0, xmm0, xmmword ptr [rip + online_crypto_block_ab6100]
	vmovdqu xmmword ptr [rax + 20], xmm0
	mov dword ptr [rax + 36], esi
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
	.size poly1305_block_a1230, . - poly1305_block_a1230
.endif

// Computes the SHA-1 of a buffer.
.ifndef FROM_C_sha1_hash
	.section .text.sha1_hash,"ax",@progbits
	.globl sha1_hash
	.type sha1_hash,@function
sha1_hash:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 152
	vmovaps xmm0, xmmword ptr [rip + block_3480480]
	mov rbx, rdx
	mov r14, rsi
	mov r13, rdi
	mov dword ptr [rbp - 48], 3285377520
	vmovaps xmmword ptr [rbp - 64], xmm0
	cmp rsi, 64
	jae .Lf9ffb
	xor eax, eax
	jmp .Lfa02e
.Lf9ffb:
	xor r12d, r12d
	lea r15, [rbp - 64]
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lfa010:
	lea rsi, [r13 + r12]
	mov rdi, r15
	call sha1_transform
	lea rax, [r12 + 64]
	sub r12, -128
	cmp r12, r14
	mov r12, rax
	jbe .Lfa010
.Lfa02e:
	mov r15, r14
	add r13, rax
	lea r12, [rbp - 192]
	vxorps xmm0, xmm0, xmm0
	sub r15, rax
	mov rdi, r12
	mov rsi, r13
	vmovups ymmword ptr [rbp - 96], ymm0
	vmovups ymmword ptr [rbp - 128], ymm0
	vmovups ymmword ptr [rbp - 160], ymm0
	vmovups ymmword ptr [rbp - 192], ymm0
	mov rdx, r15
	vzeroupper
	call qword ptr [rip + memcpy_ptr]
	xor eax, eax
	cmp r15, 56
	lea ecx, [8*r14]
	mov byte ptr [rbp + r15 - 192], -128
	lea rdi, [rbp - 64]
	mov rsi, r12
	setae al
	shl eax, 6
	mov byte ptr [rbp + rax - 129], cl
	mov ecx, r14d
	shr ecx, 5
	mov byte ptr [rbp + rax - 130], cl
	mov ecx, r14d
	shr ecx, 13
	mov byte ptr [rbp + rax - 131], cl
	mov ecx, r14d
	shr ecx, 21
	mov byte ptr [rbp + rax - 132], cl
	mov rcx, r14
	shr rcx, 29
	mov byte ptr [rbp + rax - 133], cl
	mov rcx, r14
	shr rcx, 37
	mov byte ptr [rbp + rax - 134], cl
	mov rcx, r14
	shr r14, 53
	shr rcx, 45
	mov byte ptr [rbp + rax - 135], cl
	mov byte ptr [rbp + rax - 136], r14b
	call sha1_transform
	cmp r15, 56
	jb .Lfa10e
	lea rsi, [rbp - 128]
	lea rdi, [rbp - 64]
	call sha1_transform
.Lfa10e:
	vpbroadcastd xmm0, dword ptr [rbp - 64]
	vmovd xmm4, dword ptr [rip + block_ab74d0]
	vpbroadcastd xmm1, dword ptr [rbp - 60]
	vpbroadcastd xmm2, dword ptr [rbp - 56]
	vpbroadcastd xmm3, dword ptr [rbp - 52]
	vpshufb xmm0, xmm0, xmm4
	vpshufb xmm1, xmm1, xmm4
	vpunpckldq xmm0, xmm0, xmm1
	vmovq xmm1, qword ptr [rip + long_ab9180]
	vpshufb xmm3, xmm3, xmm1
	vpshufb xmm1, xmm2, xmm1
	vpunpckldq xmm1, xmm1, xmm3
	vpblendd xmm0, xmm0, xmm1, 12
	vmovdqu xmmword ptr [rbx], xmm0
	vpbroadcastd xmm0, dword ptr [rbp - 48]
	vpshufb xmm0, xmm0, xmm4
	vmovd dword ptr [rbx + 16], xmm0
	add rsp, 152
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	int3
	int3
	.size sha1_hash, . - sha1_hash
.endif

// Processes one 64 byte SHA-1 block.
.ifndef FROM_C_sha1_transform
	.section .text.sha1_transform,"ax",@progbits
	.globl sha1_transform
	.type sha1_transform,@function
sha1_transform:
	push rbx
	sub rsp, 192
	vmovd xmm1, dword ptr [rip + block_ab8530]
	vmovdqu xmm2, xmmword ptr [rsi]
	vmovdqu xmm3, xmmword ptr [rsi + 16]
	vmovd xmm8, dword ptr [rip + block_ab58d0]
	vmovdqu xmm0, xmmword ptr [rdi]
	mov eax, dword ptr [rdi + 16]
	xor ecx, ecx
	vpshufb xmm4, xmm3, xmm1
	vpshufb xmm5, xmm2, xmm1
	vpunpckldq xmm4, xmm5, xmm4
	vmovd xmm5, dword ptr [rip + block_ab6bc0]
	vpmovzxbd ymm4, xmm4
	vpslld ymm4, ymm4, 16
	vpshufb xmm6, xmm3, xmm5
	vpshufb xmm7, xmm2, xmm5
	vpshufb xmm3, xmm3, xmm8
	vpshufb xmm2, xmm2, xmm8
	vpunpckldq xmm2, xmm2, xmm3
	vmovdqu ymm3, ymmword ptr [rsi]
	vpunpckldq xmm6, xmm7, xmm6
	vpmovzxbd ymm2, xmm2
	vpslld ymm3, ymm3, 24
	vpor ymm3, ymm4, ymm3
	vpmovzxbd ymm4, xmm6
	vpslld ymm4, ymm4, 8
	vpor ymm2, ymm4, ymm2
	vpor ymm2, ymm3, ymm2
	vmovdqu ymmword ptr [rsp - 128], ymm2
	vmovdqu xmm3, xmmword ptr [rsi + 48]
	vmovdqu xmm2, xmmword ptr [rsi + 32]
	vpshufb xmm4, xmm3, xmm1
	vpshufb xmm1, xmm2, xmm1
	vpunpckldq xmm1, xmm1, xmm4
	vpshufb xmm4, xmm3, xmm5
	vpshufb xmm5, xmm2, xmm5
	vpshufb xmm3, xmm3, xmm8
	vpshufb xmm2, xmm2, xmm8
	vpunpckldq xmm2, xmm2, xmm3
	vmovdqu ymm3, ymmword ptr [rsi + 32]
	vpunpckldq xmm4, xmm5, xmm4
	vpmovzxbd ymm1, xmm1
	vpmovzxbd ymm4, xmm4
	vpmovzxbd ymm2, xmm2
	vpslld ymm1, ymm1, 16
	vpslld ymm4, ymm4, 8
	vpor ymm2, ymm4, ymm2
	vpslld ymm3, ymm3, 24
	vpor ymm1, ymm1, ymm3
	vpor ymm1, ymm1, ymm2
	vmovdqu ymmword ptr [rsp - 96], ymm1
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.Lfa280:
	mov edx, dword ptr [rsp + 4*rcx - 96]
	xor edx, dword ptr [rsp + 4*rcx - 76]
	xor edx, dword ptr [rsp + 4*rcx - 120]
	xor edx, dword ptr [rsp + 4*rcx - 128]
	rorx edx, edx, 31
	mov dword ptr [rsp + 4*rcx - 64], edx
	inc rcx
	cmp rcx, 64
	jne .Lfa280
	vpextrd ebx, xmm0, 3
	vpextrd r10d, xmm0, 2
	vpextrd ecx, xmm0, 1
	vmovd r11d, xmm0
	xor edx, edx
	mov r9d, eax
	jmp .Lfa309
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lfa2d0:
	mov r11d, r10d
	andn ebx, r10d, esi
	and r11d, r8d
	lea ebx, [r11 + rbx + 1518500249]
.Lfa2e3:
	rorx r11d, ecx, 27
	rorx r10d, r10d, 2
	add r11d, r9d
	mov r9d, esi
	add r11d, ebx
	add r11d, dword ptr [rsp + 4*rdx - 128]
	inc rdx
	mov ebx, r8d
	cmp rdx, 80
	je .Lfa35f
.Lfa309:
	mov r8d, r10d
	mov r10d, ecx
	mov esi, ebx
	mov ecx, r11d
	cmp rdx, 19
	jbe .Lfa2d0
	cmp rdx, 39
	ja .Lfa330
	mov ebx, esi
	xor ebx, r8d
	xor ebx, r10d
	add ebx, 1859775393
	jmp .Lfa2e3
.Lfa330:
	cmp rdx, 59
	ja .Lfa34f
	mov r11d, esi
	mov ebx, esi
	or r11d, r8d
	and ebx, r8d
	and r11d, r10d
	or ebx, r11d
	add ebx, 2400959708
	jmp .Lfa2e3
.Lfa34f:
	mov ebx, esi
	xor ebx, r8d
	xor ebx, r10d
	add ebx, 3395469782
	jmp .Lfa2e3
.Lfa35f:
	vmovd xmm1, r11d
	add esi, eax
	vpinsrd xmm1, xmm1, ecx, 1
	vpinsrd xmm1, xmm1, r10d, 2
	vpinsrd xmm1, xmm1, r8d, 3
	vpaddd xmm0, xmm1, xmm0
	vmovdqu xmmword ptr [rdi], xmm0
	mov dword ptr [rdi + 16], esi
	add rsp, 192
	pop rbx
	vzeroupper
	ret
	int3
	.size sha1_transform, . - sha1_transform
.endif

// Clears the TLS client context.
.ifndef FROM_C_br_ssl_client_zero
	.section .text.br_ssl_client_zero,"ax",@progbits
	.globl br_ssl_client_zero
	.type br_ssl_client_zero,@function
br_ssl_client_zero:
	mov edx, 3720
	xor esi, esi
	jmp qword ptr [rip + memset_ptr]
	int3
	int3
	int3
	.size br_ssl_client_zero, . - br_ssl_client_zero
.endif

// Starts a new TLS handshake for a server name.
.ifndef FROM_C_br_ssl_client_reset
	.section .text.br_ssl_client_reset,"ax",@progbits
	.globl br_ssl_client_reset
	.type br_ssl_client_reset,@function
br_ssl_client_reset:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov r12d, edx
	mov r15, rsi
	xor esi, esi
	xor edx, edx
	xor ecx, ecx
	mov rbx, rdi
	xor r14d, r14d
	.byte 0x67,0xe8,0xbd,0x4e,0x00,0x00
	movzx eax, word ptr [rbx + 1440]
	mov word ptr [rbx + 104], ax
	test r12d, r12d
	jne .L15761a
	mov byte ptr [rbx + 1894], 0
.L15761a:
	mov rdi, rbx
	.byte 0x67,0xe8,0x1d,0x51,0x00,0x00
	test eax, eax
	je .L157694
	mov byte ptr [rbx + 2083], 0
	test r15, r15
	je .L157657
	mov rdi, r15
	call qword ptr [rip + strlen_ptr]
	inc rax
	cmp rax, 257
	jb .L157660
	mov rdi, rbx
	mov esi, 1
	.byte 0x67,0xe8,0x5b,0x4e,0x00,0x00
	jmp .L157694
.L157657:
	mov byte ptr [rbx + 1541], 0
	jmp .L157673
.L157660:
	lea rdi, [rbx + 1541]
	mov rsi, r15
	mov rdx, rax
	call qword ptr [rip + memcpy_ptr]
.L157673:
	lea rsi, [rip + br_ssl_hs_client_init_main]
	lea rdx, [rip + br_ssl_hs_client_run]
	mov rdi, rbx
	.byte 0x67,0xe8,0xe6,0x5c,0x00,0x00
	xor r14d, r14d
	cmp dword ptr [rbx], 0
	sete r14b
.L157694:
	mov eax, r14d
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size br_ssl_client_reset, . - br_ssl_client_reset
.endif

// Sets up a TLS client with all algorithms and certificate checking.
.ifndef FROM_C_br_ssl_client_init_full
	.section .text.br_ssl_client_init_full,"ax",@progbits
	.globl br_ssl_client_init_full
	.type br_ssl_client_init_full,@function
br_ssl_client_init_full:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov r12, rcx
	mov r13, rdx
	mov r14, rsi
	mov rbx, rdi
	.byte 0x67,0xe8,0x10,0xff,0xff,0xff
	lea r15, [rip + online_crypto_data_a3aa18]
	mov rdi, r14
	mov rdx, r13
	mov rcx, r12
	mov dword ptr [rbx + 1440], 50529025
	mov rsi, r15
	.byte 0x67,0xe8,0xed,0xae,0x01,0x00
	lea rsi, [rip + online_crypto_data_349c8b0]
	mov edx, 45
	mov rdi, rbx
	.byte 0x67,0xe8,0x38,0x52,0x00,0x00
	mov rdi, rbx
	.byte 0x67,0xe8,0x2f,0x0c,0x00,0x00
	mov rdi, rbx
	.byte 0x67,0xe8,0x16,0xe0,0x00,0x00
	mov rdi, rbx
	.byte 0x67,0xe8,0x8d,0x82,0x00,0x00
	vmovups xmm0, xmmword ptr [rbx + 3600]
	mov rax, qword ptr [rbx + 3592]
	lea rdx, [rip + online_crypto_data_a3aa50]
	lea rcx, [rip + online_crypto_data_a3aa88]
	mov rdi, rbx
	vmovups xmmword ptr [r14 + 3152], xmm0
	mov qword ptr [r14 + 3168], rax
	mov qword ptr [rbx + 3328], rdx
	mov qword ptr [r14 + 2592], rdx
	mov qword ptr [rbx + 3336], rcx
	mov qword ptr [r14 + 2600], rcx
	lea rdx, [rip + online_crypto_data_a3a9e0]
	lea rcx, [rip + online_crypto_data_a3aac0]
	mov qword ptr [rbx + 3344], rdx
	mov qword ptr [r14 + 2608], rdx
	mov qword ptr [rbx + 3352], r15
	mov qword ptr [r14 + 2616], r15
	mov qword ptr [rbx + 3360], rcx
	mov qword ptr [r14 + 2624], rcx
	lea rdx, [rip + online_crypto_data_a3aaf8]
	lea rcx, [rip + br_tls10_prf]
	mov qword ptr [rbx + 3368], rdx
	mov qword ptr [r14 + 2632], rdx
	mov qword ptr [rbx + 3376], r14
	mov qword ptr [rbx + 3432], rcx
	lea rdx, [rip + br_tls12_sha256_prf]
	lea rcx, [rip + br_tls12_sha384_prf]
	mov qword ptr [rbx + 3440], rdx
	mov qword ptr [rbx + 3448], rcx
	.byte 0x67,0xe8,0x7d,0x6b,0x00,0x00
	mov rdi, rbx
	.byte 0x67,0xe8,0xe4,0x6b,0x00,0x00
	mov rdi, rbx
	.byte 0x67,0xe8,0x2b,0x6c,0x00,0x00
	mov rdi, rbx
	.byte 0x67,0xe8,0x62,0x81,0x00,0x00
	mov rdi, rbx
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp br_ssl_engine_set_default_chapol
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
	.size br_ssl_client_init_full, . - br_ssl_client_init_full
.endif

// SHA-256 compression of one block.
.ifndef FROM_C_br_sha2small_round
	.section .text.br_sha2small_round,"ax",@progbits
	.globl br_sha2small_round
	.type br_sha2small_round,@function
br_sha2small_round:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 280
	mov r15, rsi
	mov rdx, rdi
	lea rdi, [rbp - 320]
	mov esi, 16
	mov ebx, 16
	.byte 0x67,0xe8,0xaf,0x06,0x00,0x00
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L157860:
	mov eax, dword ptr [rbp + 4*rbx - 328]
	rorx ecx, eax, 17
	rorx edx, eax, 19
	shr eax, 10
	xor edx, ecx
	mov ecx, dword ptr [rbp + 4*rbx - 380]
	xor eax, edx
	add eax, dword ptr [rbp + 4*rbx - 348]
	add eax, dword ptr [rbp + 4*rbx - 384]
	rorx edx, ecx, 7
	rorx esi, ecx, 18
	shr ecx, 3
	xor esi, edx
	xor ecx, esi
	add eax, ecx
	mov dword ptr [rbp + 4*rbx - 320], eax
	inc rbx
	cmp rbx, 64
	jne .L157860
	vmovdqu xmm1, xmmword ptr [r15]
	vmovdqu xmm0, xmmword ptr [r15 + 16]
	mov r10d, dword ptr [r15]
	mov r11d, dword ptr [r15 + 4]
	mov r9d, dword ptr [r15 + 8]
	mov esi, dword ptr [r15 + 12]
	mov r14d, dword ptr [r15 + 16]
	mov eax, dword ptr [r15 + 20]
	mov ecx, dword ptr [r15 + 24]
	mov r8d, dword ptr [r15 + 28]
	mov r12, -8
	mov qword ptr [rbp - 56], r15
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L1578f0:
	rorx edi, r14d, 6
	rorx ebx, r14d, 11
	rorx r15d, r14d, 25
	lea rdx, [rip + online_crypto_data_349c950]
	xor ebx, edi
	mov edi, eax
	xor r15d, ebx
	andn ebx, r14d, ecx
	and edi, r14d
	add ecx, dword ptr [rdx + 4*r12 + 36]
	or edi, ebx
	rorx ebx, r10d, 13
	add ecx, dword ptr [rbp + 4*r12 - 284]
	add edi, r8d
	rorx r8d, r10d, 2
	add edi, r15d
	add edi, dword ptr [rdx + 4*r12 + 32]
	xor ebx, r8d
	rorx r15d, r10d, 22
	mov r8d, r11d
	add edi, dword ptr [rbp + 4*r12 - 288]
	or r8d, r9d
	xor r15d, ebx
	mov ebx, r11d
	and ebx, r9d
	and r8d, r10d
	or r8d, ebx
	add r8d, r15d
	mov r15d, r14d
	add esi, edi
	add r8d, edi
	rorx edi, esi, 6
	rorx ebx, esi, 11
	and r15d, esi
	xor ebx, edi
	rorx edi, esi, 25
	xor edi, ebx
	andn ebx, esi, eax
	add eax, dword ptr [rdx + 4*r12 + 40]
	or r15d, ebx
	rorx ebx, r8d, 13
	add eax, dword ptr [rbp + 4*r12 - 280]
	add ecx, r15d
	mov r15d, r10d
	add ecx, edi
	rorx edi, r8d, 2
	or r15d, r11d
	xor ebx, edi
	rorx edi, r8d, 22
	and r15d, r8d
	add r9d, ecx
	xor edi, ebx
	mov ebx, r10d
	and ebx, r11d
	or r15d, ebx
	rorx ebx, r9d, 11
	add r15d, edi
	rorx edi, r9d, 6
	add ecx, r15d
	mov r15d, esi
	xor ebx, edi
	rorx edi, r9d, 25
	xor edi, ebx
	andn ebx, r9d, r14d
	and r15d, r9d
	add r14d, dword ptr [rdx + 4*r12 + 44]
	or r15d, ebx
	rorx ebx, ecx, 13
	add r14d, dword ptr [rbp + 4*r12 - 276]
	add eax, r15d
	mov r15d, r8d
	add eax, edi
	rorx edi, ecx, 2
	or r15d, r10d
	xor ebx, edi
	rorx edi, ecx, 22
	and r15d, ecx
	add r11d, eax
	xor edi, ebx
	mov ebx, r8d
	and ebx, r10d
	or r15d, ebx
	rorx ebx, r11d, 11
	add r15d, edi
	rorx edi, r11d, 6
	add eax, r15d
	mov r15d, r9d
	xor ebx, edi
	rorx edi, r11d, 25
	xor edi, ebx
	andn ebx, r11d, esi
	and r15d, r11d
	add esi, dword ptr [rdx + 4*r12 + 48]
	or r15d, ebx
	rorx ebx, eax, 13
	add esi, dword ptr [rbp + 4*r12 - 272]
	add r14d, r15d
	mov r15d, ecx
	add r14d, edi
	rorx edi, eax, 2
	or r15d, r8d
	xor ebx, edi
	rorx edi, eax, 22
	and r15d, eax
	add r10d, r14d
	xor edi, ebx
	mov ebx, ecx
	mov r13d, r10d
	and ebx, r8d
	or r15d, ebx
	rorx ebx, r10d, 11
	add r15d, edi
	rorx edi, r10d, 6
	add r15d, r14d
	mov r14d, r11d
	xor ebx, edi
	rorx edi, r10d, 25
	xor edi, ebx
	andn ebx, r10d, r9d
	and r14d, r10d
	add r9d, dword ptr [rdx + 4*r12 + 52]
	or r14d, ebx
	rorx ebx, r15d, 22
	add r9d, dword ptr [rbp + 4*r12 - 268]
	add esi, r14d
	mov r14d, esi
	rorx esi, r15d, 2
	add r14d, edi
	rorx edi, r15d, 13
	xor edi, esi
	mov esi, eax
	add r8d, r14d
	or esi, ecx
	xor ebx, edi
	mov edi, eax
	and r13d, r8d
	and edi, ecx
	and esi, r15d
	or esi, edi
	mov edi, r15d
	add esi, ebx
	mov ebx, dword ptr [rbp + 4*r12 - 264]
	add ebx, dword ptr [rdx + 4*r12 + 56]
	and edi, eax
	mov dword ptr [rbp - 44], edi
	andn edi, r8d, r11d
	add esi, r14d
	or r13d, edi
	mov edi, dword ptr [rbp + 4*r12 - 260]
	add edi, dword ptr [rdx + 4*r12 + 60]
	rorx edx, r8d, 11
	add r12, 8
	add r13d, r9d
	mov r9d, r15d
	or r9d, eax
	add ebx, r11d
	rorx r11d, r8d, 6
	and r9d, esi
	or r9d, dword ptr [rbp - 44]
	xor edx, r11d
	rorx r11d, r8d, 25
	xor r11d, edx
	add edi, r10d
	add r13d, r11d
	add ecx, r13d
	rorx edx, ecx, 6
	rorx r11d, ecx, 11
	xor r11d, edx
	rorx edx, ecx, 25
	xor edx, r11d
	andn r11d, ecx, r10d
	mov r10d, r8d
	and r10d, ecx
	or r10d, r11d
	add r10d, ebx
	mov ebx, ecx
	add r10d, edx
	add eax, r10d
	rorx edx, eax, 6
	rorx r11d, eax, 11
	and ebx, eax
	xor r11d, edx
	rorx edx, eax, 25
	xor edx, r11d
	andn r11d, eax, r8d
	or ebx, r11d
	add ebx, edi
	rorx edi, esi, 13
	add ebx, edx
	rorx edx, esi, 2
	xor edi, edx
	rorx edx, esi, 22
	lea r14d, [rbx + r15]
	xor edx, edi
	add r9d, edx
	add r9d, r13d
	rorx edx, r9d, 2
	rorx edi, r9d, 13
	xor edi, edx
	rorx edx, r9d, 22
	xor edx, edi
	mov edi, esi
	and edi, r15d
	or r15d, esi
	and r15d, r9d
	or r15d, edi
	add r15d, edx
	mov r11d, r15d
	mov r15d, r9d
	add r11d, r10d
	mov r10d, r9d
	and r15d, esi
	or r10d, esi
	rorx edx, r11d, 2
	rorx edi, r11d, 13
	rorx r13d, r11d, 22
	and r10d, r11d
	xor edi, edx
	xor r13d, edi
	or r10d, r15d
	add r10d, r13d
	add r10d, ebx
	cmp r12, 56
	jb .L1578f0
	vmovd xmm2, r10d
	mov rdx, qword ptr [rbp - 56]
	vpinsrd xmm2, xmm2, r11d, 1
	vpinsrd xmm2, xmm2, r9d, 2
	vpinsrd xmm2, xmm2, esi, 3
	vpaddd xmm1, xmm2, xmm1
	vmovdqu xmmword ptr [rdx], xmm1
	vmovd xmm1, r14d
	vpinsrd xmm1, xmm1, eax, 1
	vpinsrd xmm1, xmm1, ecx, 2
	vpinsrd xmm1, xmm1, r8d, 3
	vpaddd xmm0, xmm1, xmm0
	vmovdqu xmmword ptr [rdx + 16], xmm0
	add rsp, 280
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size br_sha2small_round, . - br_sha2small_round
.endif

// Starts a SHA-224 hash.
.ifndef FROM_C_br_sha224_init
	.section .text.br_sha224_init,"ax",@progbits
	.globl br_sha224_init
	.type br_sha224_init,@function
br_sha224_init:
	lea rcx, [rip + online_crypto_data_349c910]
	lea rax, [rip + online_crypto_data_a3a9e0]
	vmovups ymm0, ymmword ptr [rcx]
	mov qword ptr [rdi], rax
	vmovups ymmword ptr [rdi + 80], ymm0
	mov qword ptr [rdi + 72], 0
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
	.size br_sha224_init, . - br_sha224_init
.endif

// Feeds data into a SHA-224 or SHA-256 hash.
.ifndef FROM_C_br_sha224_update
	.section .text.br_sha224_update,"ax",@progbits
	.globl br_sha224_update
	.type br_sha224_update,@function
br_sha224_update:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov r15, qword ptr [rdi + 72]
	lea rax, [r15 + rdx]
	mov qword ptr [rdi + 72], rax
	test rdx, rdx
	je .L157d52
	mov rcx, rdi
	mov rbx, rdx
	mov r14, rsi
	and r15d, 63
	lea r12, [rdi + 8]
	add rcx, 80
	mov qword ptr [rbp - 48], rcx
	jmp .L157d18
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L157d10:
	add r14, r13
	sub rbx, r13
	je .L157d52
.L157d18:
	mov r13d, 64
	lea rdi, [r12 + r15]
	mov rsi, r14
	sub r13, r15
	cmp r13, rbx
	cmovae r13, rbx
	mov rdx, r13
	call qword ptr [rip + memcpy_ptr]
	add r15, r13
	cmp r15, 64
	jne .L157d10
	mov rsi, qword ptr [rbp - 48]
	mov rdi, r12
	call br_sha2small_round
	xor r15d, r15d
	jmp .L157d10
.L157d52:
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
	.size br_sha224_update, . - br_sha224_update
.endif

// Writes the SHA-224 digest.
.ifndef FROM_C_br_sha224_out
	.section .text.br_sha224_out,"ax",@progbits
	.globl br_sha224_out
	.type br_sha224_out,@function
br_sha224_out:
	mov edx, 7
	.byte 0xe9,0x06,0x00,0x00,0x00
	int3
	int3
	int3
	int3
	int3
	int3
	.size br_sha224_out, . - br_sha224_out
.endif

// Pads and writes a SHA-2 digest of the given length.
.ifndef FROM_C_sha2small_out
	.section .text.sha2small_out,"ax",@progbits
	.globl sha2small_out
	.type sha2small_out,@function
sha2small_out:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 104
	mov r13, qword ptr [rdi + 72]
	mov rbx, rsi
	mov r14d, edx
	mov r15, rdi
	lea rsi, [rdi + 8]
	lea rdi, [rbp - 112]
	mov r12d, r13d
	and r12d, 63
	mov rdx, r12
	call qword ptr [rip + memcpy_ptr]
	vmovups ymm0, ymmword ptr [r15 + 80]
	lea rdi, [rbp + r12 - 111]
	mov byte ptr [rbp + r12 - 112], -128
	vmovups ymmword ptr [rbp - 144], ymm0
	cmp r12, 56
	jb .L157e0b
	xor r12, 63
	xor esi, esi
	mov rdx, r12
	vzeroupper
	call qword ptr [rip + memset_ptr]
	lea rdi, [rbp - 112]
	lea rsi, [rbp - 144]
	call br_sha2small_round
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [rbp - 88], ymm0
	vmovups ymmword ptr [rbp - 112], ymm0
	mov r13, qword ptr [r15 + 72]
	jmp .L157e1e
.L157e0b:
	mov edx, 55
	xor esi, esi
	sub rdx, r12
	vzeroupper
	call qword ptr [rip + memset_ptr]
.L157e1e:
	lea r15, [rbp - 144]
	shl r13, 3
	lea rdi, [rbp - 112]
	mov rsi, r15
	movbe qword ptr [rbp - 56], r13
	vzeroupper
	call br_sha2small_round
	mov edx, r14d
	mov rdi, rbx
	mov rsi, r15
	.byte 0x67,0xe8,0xc3,0x01,0x00,0x00
	add rsp, 104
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
	.size sha2small_out, . - sha2small_out
.endif

// Saves the hash state.
.ifndef FROM_C_br_sha224_state
	.section .text.br_sha224_state,"ax",@progbits
	.globl br_sha224_state
	.type br_sha224_state,@function
br_sha224_state:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rax, rsi
	mov rbx, rdi
	lea rsi, [rdi + 80]
	mov edx, 8
	mov rdi, rax
	.byte 0x67,0xe8,0x92,0x01,0x00,0x00
	mov rax, qword ptr [rbx + 72]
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
	.size br_sha224_state, . - br_sha224_state
.endif

// Restores the hash state.
.ifndef FROM_C_br_sha224_set_state
	.section .text.br_sha224_set_state,"ax",@progbits
	.globl br_sha224_set_state
	.type br_sha224_set_state,@function
br_sha224_set_state:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov rbx, rdx
	mov rdx, rsi
	mov r14, rdi
	add rdi, 80
	mov esi, 8
	.byte 0x67,0xe8,0x51,0x00,0x00,0x00
	mov qword ptr [r14 + 72], rbx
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
	.size br_sha224_set_state, . - br_sha224_set_state
.endif

// Starts a SHA-256 hash.
.ifndef FROM_C_br_sha256_init
	.section .text.br_sha256_init,"ax",@progbits
	.globl br_sha256_init
	.type br_sha256_init,@function
br_sha256_init:
	lea rcx, [rip + online_crypto_data_349c930]
	lea rax, [rip + online_crypto_data_a3aa18]
	vmovups ymm0, ymmword ptr [rcx]
	mov qword ptr [rdi], rax
	vmovups ymmword ptr [rdi + 80], ymm0
	mov qword ptr [rdi + 72], 0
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
	.size br_sha256_init, . - br_sha256_init
.endif

// Writes the SHA-256 digest.
.ifndef FROM_C_br_sha256_out
	.section .text.br_sha256_out,"ax",@progbits
	.globl br_sha256_out
	.type br_sha256_out,@function
br_sha256_out:
	mov edx, 8
	jmp sha2small_out
	int3
	int3
	int3
	int3
	int3
	int3
	.size br_sha256_out, . - br_sha256_out
.endif

// Reads big endian words.
.ifndef FROM_C_br_range_dec32be
	.section .text.br_range_dec32be,"ax",@progbits
	.globl br_range_dec32be
	.type br_range_dec32be,@function
br_range_dec32be:
	test rsi, rsi
	je .L157f40
	cmp rsi, 8
	jb .L157f23
	lea rcx, [rdx + 4*rsi]
	lea rax, [rdi + 4*rsi]
	cmp rdi, rcx
	setb cl
	cmp rdx, rax
	setb al
	test cl, al
	je .L157f44
.L157f23:
	mov rax, rdx
	mov rcx, rdi
	mov r8, rsi
.L157f2c:
	xor edx, edx
	.byte 0x66,0x90
.L157f30:
	mov esi, dword ptr [rax + 4*rdx]
	movbe dword ptr [rcx + 4*rdx], esi
	inc rdx
	cmp r8, rdx
	jne .L157f30
.L157f40:
	vzeroupper
	ret
.L157f44:
	vmovd xmm0, dword ptr [rip + block_ab8530]
	vmovd xmm1, dword ptr [rip + block_ab6bc0]
	vmovd xmm2, dword ptr [rip + block_ab58d0]
	mov r9, rsi
	mov r8d, esi
	xor r10d, r10d
	and r9, -8
	and r8d, 7
	lea rax, [rdx + 4*r9]
	lea rcx, [rdi + 4*r9]
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L157f80:
	vmovdqu xmm3, xmmword ptr [rdx + 4*r10]
	vmovdqu xmm4, xmmword ptr [rdx + 4*r10 + 16]
	vpshufb xmm5, xmm4, xmm0
	vpshufb xmm6, xmm3, xmm0
	vpshufb xmm7, xmm3, xmm1
	vpshufb xmm3, xmm3, xmm2
	vpunpckldq xmm5, xmm6, xmm5
	vpshufb xmm6, xmm4, xmm1
	vpshufb xmm4, xmm4, xmm2
	vpunpckldq xmm3, xmm3, xmm4
	vmovdqu ymm4, ymmword ptr [rdx + 4*r10]
	vpmovzxbd ymm5, xmm5
	vpunpckldq xmm6, xmm7, xmm6
	vpmovzxbd ymm3, xmm3
	vpslld ymm5, ymm5, 16
	vpslld ymm4, ymm4, 24
	vpor ymm4, ymm5, ymm4
	vpmovzxbd ymm5, xmm6
	vpslld ymm5, ymm5, 8
	vpor ymm3, ymm5, ymm3
	vpor ymm3, ymm4, ymm3
	vmovdqu ymmword ptr [rdi + 4*r10], ymm3
	add r10, 8
	cmp r9, r10
	jne .L157f80
	cmp rsi, r9
	jne .L157f2c
	jmp .L157f40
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
	.size br_range_dec32be, . - br_range_dec32be
.endif

// Writes big endian words.
.ifndef FROM_C_br_range_enc32be
	.section .text.br_range_enc32be,"ax",@progbits
	.globl br_range_enc32be
	.type br_range_enc32be,@function
br_range_enc32be:
	test rdx, rdx
	je .L158068
	cmp rdx, 4
	jb .L158033
	lea rcx, [rsi + 4*rdx]
	lea rax, [rdi + 4*rdx]
	cmp rdi, rcx
	setb cl
	cmp rsi, rax
	setb al
	test cl, al
	je .L15806c
.L158033:
	mov rcx, rdi
	mov r8, rdx
	mov r9, rsi
.L15803c:
	vmovd xmm0, dword ptr [rip + block_ab74d0]
	xor eax, eax
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L158050:
	vpbroadcastd xmm1, dword ptr [r9 + 4*rax]
	vpshufb xmm1, xmm1, xmm0
	vmovd dword ptr [rcx + 4*rax], xmm1
	inc rax
	cmp r8, rax
	jne .L158050
.L158068:
	vzeroupper
	ret
.L15806c:
	cmp rdx, 16
	jae .L158079
	xor eax, eax
	jmp .L15825c
.L158079:
	vmovdqa ymm0, ymmword ptr [rip + online_crypto_block_aeae80]
	vmovdqa ymm1, ymmword ptr [rip + online_crypto_block_aec5a0]
	vmovdqa ymm2, ymmword ptr [rip + online_crypto_block_aec5c0]
	vmovdqa ymm3, ymmword ptr [rip + online_crypto_block_aea360]
	vpbroadcastd ymm4, dword ptr [rip + online_crypto_int_aeda94]
	mov rax, rdx
	xor ecx, ecx
	and rax, -16
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L1580b0:
	vmovdqu xmm6, xmmword ptr [rsi + 4*rcx]
	vmovdqu xmm7, xmmword ptr [rsi + 4*rcx + 16]
	vmovdqu xmm5, xmmword ptr [rsi + 4*rcx + 32]
	vpsrld xmm8, xmm6, 24
	vpsrld xmm9, xmm6, 16
	vpsrld xmm10, xmm6, 8
	vinserti128 ymm8, ymm8, xmm9, 1
	vinserti128 ymm9, ymm10, xmm6, 1
	vpermd ymm6, ymm0, ymm9
	vpermd ymm10, ymm1, ymm8
	vpermd ymm9, ymm2, ymm9
	vpermd ymm8, ymm3, ymm8
	vpblendd ymm10, ymm10, ymm6, 204
	vpblendd ymm8, ymm8, ymm9, 204
	vmovdqu xmm6, xmmword ptr [rsi + 4*rcx + 48]
	vpsrld xmm9, xmm7, 24
	vpand ymm8, ymm8, ymm4
	vpand ymm10, ymm10, ymm4
	vpackusdw ymm8, ymm10, ymm8
	vextracti128 xmm10, ymm8, 1
	vpackuswb xmm8, xmm8, xmm10
	vpsrld xmm10, xmm7, 16
	vpshufd xmm8, xmm8, 216
	vinserti128 ymm9, ymm9, xmm10, 1
	vmovdqu xmmword ptr [rdi + 4*rcx], xmm8
	vpsrld xmm8, xmm7, 8
	vinserti128 ymm7, ymm8, xmm7, 1
	vpermd ymm10, ymm1, ymm9
	vpermd ymm9, ymm3, ymm9
	vpermd ymm8, ymm0, ymm7
	vpermd ymm7, ymm2, ymm7
	vpblendd ymm7, ymm9, ymm7, 204
	vpblendd ymm8, ymm10, ymm8, 204
	vpsrld xmm9, xmm5, 24
	vpand ymm7, ymm7, ymm4
	vpand ymm8, ymm8, ymm4
	vpackusdw ymm7, ymm8, ymm7
	vextracti128 xmm8, ymm7, 1
	vpackuswb xmm7, xmm7, xmm8
	vpsrld xmm8, xmm5, 16
	vpshufd xmm7, xmm7, 216
	vinserti128 ymm8, ymm9, xmm8, 1
	vmovdqu xmmword ptr [rdi + 4*rcx + 16], xmm7
	vpsrld xmm7, xmm5, 8
	vinserti128 ymm5, ymm7, xmm5, 1
	vpermd ymm9, ymm1, ymm8
	vpermd ymm8, ymm3, ymm8
	vpermd ymm7, ymm0, ymm5
	vpermd ymm5, ymm2, ymm5
	vpblendd ymm5, ymm8, ymm5, 204
	vpblendd ymm7, ymm9, ymm7, 204
	vpsrld xmm8, xmm6, 24
	vpand ymm5, ymm5, ymm4
	vpand ymm7, ymm7, ymm4
	vpackusdw ymm5, ymm7, ymm5
	vextracti128 xmm7, ymm5, 1
	vpackuswb xmm5, xmm5, xmm7
	vpsrld xmm7, xmm6, 16
	vpshufd xmm5, xmm5, 216
	vinserti128 ymm7, ymm8, xmm7, 1
	vmovdqu xmmword ptr [rdi + 4*rcx + 32], xmm5
	vpsrld xmm5, xmm6, 8
	vinserti128 ymm5, ymm5, xmm6, 1
	vpermd ymm8, ymm1, ymm7
	vpermd ymm7, ymm3, ymm7
	vpermd ymm6, ymm0, ymm5
	vpermd ymm5, ymm2, ymm5
	vpblendd ymm6, ymm8, ymm6, 204
	vpblendd ymm5, ymm7, ymm5, 204
	vpand ymm5, ymm5, ymm4
	vpand ymm6, ymm6, ymm4
	vpackusdw ymm5, ymm6, ymm5
	vextracti128 xmm6, ymm5, 1
	vpackuswb xmm5, xmm5, xmm6
	vpshufd xmm5, xmm5, 216
	vmovdqu xmmword ptr [rdi + 4*rcx + 48], xmm5
	add rcx, 16
	cmp rax, rcx
	jne .L1580b0
	cmp rdx, rax
	je .L158068
	test dl, 12
	je .L158318
.L15825c:
	vmovdqa ymm0, ymmword ptr [rip + online_crypto_block_aeae80]
	vmovdqa ymm1, ymmword ptr [rip + online_crypto_block_aec5a0]
	vmovdqa ymm2, ymmword ptr [rip + online_crypto_block_aec5c0]
	vmovdqa ymm3, ymmword ptr [rip + online_crypto_block_aea360]
	vpbroadcastd ymm4, dword ptr [rip + online_crypto_int_aeda94]
	mov r10, rdx
	mov r8d, edx
	and r10, -4
	and r8d, 3
	lea rcx, [rdi + 4*r10]
	lea r9, [rsi + 4*r10]
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L1582a0:
	vmovdqu xmm5, xmmword ptr [rsi + 4*rax]
	vpsrld xmm6, xmm5, 24
	vpsrld xmm7, xmm5, 16
	vpsrld xmm8, xmm5, 8
	vinserti128 ymm6, ymm6, xmm7, 1
	vinserti128 ymm5, ymm8, xmm5, 1
	vpermd ymm7, ymm0, ymm5
	vpermd ymm8, ymm1, ymm6
	vpermd ymm5, ymm2, ymm5
	vpermd ymm6, ymm3, ymm6
	vpblendd ymm5, ymm6, ymm5, 204
	vpblendd ymm7, ymm8, ymm7, 204
	vpand ymm5, ymm5, ymm4
	vpand ymm6, ymm7, ymm4
	vpackusdw ymm5, ymm6, ymm5
	vextracti128 xmm6, ymm5, 1
	vpackuswb xmm5, xmm5, xmm6
	vpshufd xmm5, xmm5, 216
	vmovdqu xmmword ptr [rdi + 4*rax], xmm5
	add rax, 4
	cmp r10, rax
	jne .L1582a0
	cmp rdx, r10
	jne .L15803c
	jmp .L158068
.L158318:
	and edx, 15
	lea rcx, [rdi + 4*rax]
	lea r9, [rsi + 4*rax]
	mov r8, rdx
	jmp .L15803c
	int3
	int3
	int3
	int3
	int3
	.size br_range_enc32be, . - br_range_enc32be
.endif

// Sets the RSA public operation of the client.
.ifndef FROM_C_br_ssl_client_set_default_rsapub
	.section .text.br_ssl_client_set_default_rsapub,"ax",@progbits
	.globl br_ssl_client_set_default_rsapub
	.type br_ssl_client_set_default_rsapub,@function
br_ssl_client_set_default_rsapub:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	.byte 0x67,0xe8,0x11,0x00,0x00,0x00
	mov qword ptr [rbx + 3712], rax
	add rsp, 8
	pop rbx
	pop rbp
	ret
	int3
	int3
	int3
	.size br_ssl_client_set_default_rsapub, . - br_ssl_client_set_default_rsapub
.endif

// Returns the default RSA public function.
.ifndef FROM_C_br_rsa_public_get_default
	.section .text.br_rsa_public_get_default,"ax",@progbits
	.globl br_rsa_public_get_default
	.type br_rsa_public_get_default,@function
br_rsa_public_get_default:
	lea rax, [rip + br_rsa_i31_public]
	ret
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size br_rsa_public_get_default, . - br_rsa_public_get_default
.endif

// RSA public key operation.
.ifndef FROM_C_br_rsa_i31_public
	.section .text.br_rsa_i31_public,"ax",@progbits
	.globl br_rsa_i31_public
	.type br_rsa_i31_public,@function
br_rsa_i31_public:
	mov r9, qword ptr [rdx + 8]
	xor eax, eax
	test r9, r9
	je .L1584c4
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 2200
	mov rcx, qword ptr [rdx]
	lea r8, [8*r9]
	lea rbx, [8*r9 + 30]
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1583a0:
	cmp byte ptr [rcx], 0
	jne .L1583ba
	inc rcx
	add rbx, -8
	add r8, -8
	dec r9
	jne .L1583a0
	jmp .L1584b3
.L1583ba:
	cmp r9, 513
	setae r10b
	cmp rsi, r9
	setne r9b
	or r9b, r10b
	jne .L1584b3
	cmp r8, 31
	mov eax, 31
	mov qword ptr [rbp - 56], rdx
	mov r15, rsi
	mov r12, rdi
	mov rsi, rcx
	cmovl rax, r8
	sub rbx, rax
	movabs rax, 595056260442243601
	mov rdx, rbx
	mulx rax, rax, rax
	lea rdx, [rbp - 2224]
	mov qword ptr [rbp - 48], rdi
	mov rdi, rdx
	mov rdx, r15
	sub rbx, rax
	shr rbx
	add rbx, rax
	shr rbx, 4
	add rbx, 3
	mov rax, rbx
	shr rax
	lea r14, [rbp + 8*rax - 2224]
	.byte 0x67,0xe8,0x96,0x00,0x00,0x00
	mov edi, dword ptr [rbp - 2220]
	.byte 0x67,0xe8,0xda,0x01,0x00,0x00
	mov rdi, r14
	mov rsi, r12
	mov rdx, r15
	lea rcx, [rbp - 2224]
	mov r13d, eax
	.byte 0x67,0xe8,0x11,0x02,0x00,0x00
	mov r12d, eax
	mov rax, qword ptr [rbp - 56]
	and rbx, -2
	mov rdi, r14
	lea rcx, [rbp - 2224]
	mov r8d, r13d
	and r12d, r13d
	lea r9, [rbp + 8*rbx - 2224]
	and r12d, 1
	mov rsi, qword ptr [rax + 16]
	mov rdx, qword ptr [rax + 24]
	mov eax, 270
	sub rax, rbx
	mov qword ptr [rsp], rax
	.byte 0x67,0xe8,0x50,0x03,0x00,0x00
	mov rdi, qword ptr [rbp - 48]
	mov rsi, r15
	mov rdx, r14
	.byte 0x67,0xe8,0x80,0x1b,0x00,0x00
	mov eax, r12d
.L1584b3:
	add rsp, 2200
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
.L1584c4:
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
	.size br_rsa_i31_public, . - br_rsa_i31_public
.endif

// Reads a big number from bytes.
.ifndef FROM_C_br_i31_decode
	.section .text.br_i31_decode,"ax",@progbits
	.globl br_i31_decode
	.type br_i31_decode,@function
br_i31_decode:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	test rdx, rdx
	je .L158539
	mov rax, rsi
	mov esi, 1
	xor ecx, ecx
	xor edi, edi
	jmp .L15850f
	.byte 0x0f,0x1f,0x40,0x00
.L1584f0:
	and edi, 2147483647
	lea r9d, [rcx - 23]
	not cl
	mov dword ptr [rbx + 4*rsi], edi
	shrx edi, r8d, ecx
	inc rsi
	mov ecx, r9d
	dec rdx
	je .L15852d
.L15850f:
	movzx r8d, byte ptr [rax + rdx - 1]
	mov r9d, edi
	shlx edi, r8d, ecx
	or edi, r9d
	cmp ecx, 23
	jge .L1584f0
	add ecx, 8
	dec rdx
	jne .L15850f
.L15852d:
	test ecx, ecx
	je .L15853e
	mov dword ptr [rbx + 4*rsi], edi
	inc rsi
	jmp .L15853e
.L158539:
	mov esi, 1
.L15853e:
	lea rdi, [rbx + 4]
	dec rsi
	.byte 0x67,0xe8,0x15,0x00,0x00,0x00
	mov dword ptr [rbx], eax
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
	int3
	int3
	int3
	.size br_i31_decode, . - br_i31_decode
.endif

// Returns the encoded bit length of a big number.
.ifndef FROM_C_br_i31_bit_length
	.section .text.br_i31_bit_length,"ax",@progbits
	.globl br_i31_bit_length
	.type br_i31_bit_length,@function
br_i31_bit_length:
	test rsi, rsi
	je .L158588
	xor edx, edx
	xor ecx, ecx
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L158570:
	test edx, edx
	cmove edx, dword ptr [rdi + 4*rsi - 4]
	lea rsi, [rsi - 1]
	cmove ecx, esi
	test rsi, rsi
	jne .L158570
	shl ecx, 5
	jmp .L15858c
.L158588:
	xor ecx, ecx
	xor edx, edx
.L15858c:
	xor eax, eax
	test edx, edx
	mov r10d, 1
	setne al
	or eax, ecx
	mov ecx, 65535
	sub ecx, edx
	or ecx, edx
	shr ecx, 27
	and ecx, -16
	shrx esi, edx, ecx
	mov edx, 255
	or ecx, eax
	sub edx, esi
	or edx, esi
	shr edx, 31
	lea edi, [8*rdx]
	lea eax, [rcx + 8*rdx]
	shrx edi, esi, edi
	mov esi, 15
	sub esi, edi
	or esi, edi
	shr esi, 31
	lea r8d, [4*rsi]
	lea eax, [rax + 4*rsi]
	shrx edi, edi, r8d
	mov r8d, 3
	sub r8d, edi
	or r8d, edi
	shr r8d, 31
	lea r9d, [r8 + r8]
	lea eax, [rax + 2*r8]
	shrx edi, edi, r9d
	sub r10d, edi
	or r10d, edi
	shr r10d, 31
	add eax, r10d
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
	.size br_i31_bit_length, . - br_i31_bit_length
.endif

// Computes the Montgomery inverse constant.
.ifndef FROM_C_br_i31_ninv31
	.section .text.br_i31_ninv31,"ax",@progbits
	.globl br_i31_ninv31
	.type br_i31_ninv31,@function
br_i31_ninv31:
	mov eax, 2
	mov esi, 2
	mov ecx, 2
	sub eax, edi
	mov edx, eax
	imul edx, edi
	sub esi, edx
	mov edx, 2
	imul esi, eax
	mov eax, esi
	imul eax, edi
	sub edx, eax
	imul edx, esi
	mov eax, edx
	imul eax, edi
	sub ecx, eax
	imul ecx, edx
	mov eax, ecx
	imul eax, edi
	and edi, 1
	neg edi
	add eax, 2147483646
	imul eax, ecx
	and eax, edi
	and eax, 2147483647
	ret
	int3
	int3
	.size br_i31_ninv31, . - br_i31_ninv31
.endif

// Reads a number that must be below the modulus.
.ifndef FROM_C_br_i31_decode_mod
	.section .text.br_i31_decode_mod,"ax",@progbits
	.globl br_i31_decode_mod
	.type br_i31_decode_mod,@function
br_i31_decode_mod:
	mov r10d, dword ptr [rcx]
	lea eax, [r10 + 31]
	shr eax, 5
	lea r8d, [4*rax]
	cmp r8, rdx
	cmovbe r8, rdx
	add r8, 4
	je .L1587e0
	push rbp
	push r15
	push r14
	push r13
	push r12
	push rbx
	lea r10, [rdx + rsi - 1]
	mov r11d, 1
	xor r14d, r14d
	xor r12d, r12d
	xor ebx, ebx
	xor r9d, r9d
	jmp .L1586d2
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1586c0:
	add r14d, 8
.L1586c4:
	inc rbx
	dec r10
	mov r12d, ebp
	cmp r8, rbx
	je .L15873c
.L1586d2:
	mov r15d, 0
	cmp rbx, rdx
	jae .L1586e1
	movzx r15d, byte ptr [r10]
.L1586e1:
	shlx ebp, r15d, r14d
	or ebp, r12d
	cmp r14d, 23
	jl .L1586c0
	and ebp, 2147483647
	mov r12d, 1
	cmp r11, rax
	ja .L158722
	mov r12d, dword ptr [rcx + 4*r11]
	mov r13d, r12d
	sub r13d, ebp
	sub ebp, r12d
	andn r13d, r12d, r13d
	or ebp, r12d
	shr r13d, 31
	sar ebp, 31
	or ebp, r13d
	mov r12d, ebp
.L158722:
	lea r13d, [r14 - 23]
	test ebp, ebp
	not r14b
	shrx ebp, r15d, r14d
	cmovne r9d, r12d
	inc r11
	mov r14d, r13d
	jmp .L1586c4
.L15873c:
	mov r10d, r9d
	and r9d, -2
	lea rsi, [rdx + rsi - 1]
	mov r11d, 1
	xor ebx, ebx
	xor r12d, r12d
	xor r14d, r14d
	shr r10d
	or r9d, r10d
	mov r10d, r9d
	and r10d, 2147483647
	jmp .L15878f
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L158770:
	lea r12d, [rbx - 23]
	not bl
	inc r11
	shrx ebp, r15d, ebx
	mov ebx, r12d
.L158781:
	inc r14
	dec rsi
	mov r12d, ebp
	cmp r8, r14
	je .L1587c5
.L15878f:
	mov r15d, 0
	cmp r14, rdx
	jae .L15879e
	movzx r15d, byte ptr [rsi]
.L15879e:
	shlx ebp, r15d, ebx
	or ebp, r12d
	cmp ebx, 23
	jl .L1587c0
	cmp r11, rax
	ja .L158770
	and ebp, r10d
	mov dword ptr [rdi + 4*r11], ebp
	jmp .L158770
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L1587c0:
	add ebx, 8
	jmp .L158781
.L1587c5:
	mov r10d, dword ptr [rcx]
	mov eax, 257
	bextr eax, r9d, eax
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	mov dword ptr [rdi], r10d
	ret
.L1587e0:
	xor eax, eax
	mov dword ptr [rdi], r10d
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
	.size br_i31_decode_mod, . - br_i31_decode_mod
.endif

// Windowed modular exponentiation.
.ifndef FROM_C_br_i31_modpow_opt
	.section .text.br_i31_modpow_opt,"ax",@progbits
	.globl br_i31_modpow_opt
	.type br_i31_modpow_opt,@function
br_i31_modpow_opt:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 248
	mov eax, dword ptr [rcx]
	mov r10, qword ptr [rbp + 16]
	mov r13, rdi
	mov qword ptr [rbp - 112], rdx
	add eax, 31
	mov edi, eax
	mov dword ptr [rbp - 52], eax
	shr edi, 5
	lea rdx, [rdi + 1]
	cmp eax, 128
	jb .L15891d
	mov r12d, edx
	shr r12d
	lea rax, [4*r12]
	cmp rax, r10
	ja .L15891d
	mov rbx, rcx
	mov dword ptr [rbp - 64], r8d
	mov qword ptr [rbp - 128], rdx
	mov qword ptr [rbp - 216], rsi
	mov qword ptr [rbp - 88], r9
	mov qword ptr [rbp - 152], rdi
	test r12, r12
	je .L15888b
	lea r14, [rip + br_i31_muladd_small]
	mov r15, r12
	.byte 0x66,0x90
.L158870:
	mov rdi, r13
	xor esi, esi
	mov rdx, rbx
	call r14
	mov rdi, r13
	xor esi, esi
	mov rdx, rbx
	call r14
	dec r15
	jne .L158870
.L15888b:
	mov r10, qword ptr [rbp + 16]
	mov r14, qword ptr [rbp - 152]
	mov r9, qword ptr [rbp - 88]
	mov rcx, qword ptr [rbp - 128]
	and ecx, -2
	mov eax, ecx
	sub r10, rcx
	test r14, r14
	je .L158947
	xor ecx, ecx
	jmp .L1588fb
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1588c0:
	mov esi, dword ptr [rbx + 4*rcx + 8]
	mov r8d, dword ptr [rbx + 4*rdi]
	lea rdx, [rcx + 2]
	shl rsi, 31
	add rsi, r8
	mov r8d, dword ptr [r13 + 4*rdi]
	mov edi, dword ptr [r13 + 4*rcx + 8]
	shl rdi, 31
	add rdi, r8
.L1588e4:
	shr rcx
	lea r8, [r9 + 8*r12]
	mov qword ptr [r9 + 8*rcx], rsi
	mov qword ptr [r8 + 8*rcx], rdi
	mov rcx, rdx
	cmp rdx, r14
	jae .L158947
.L1588fb:
	mov rdi, rcx
	or rdi, 1
	cmp rdi, r14
	jne .L1588c0
	lea edx, [4*r14]
	mov esi, dword ptr [rbx + rdx]
	mov edi, dword ptr [r13 + rdx]
	lea rdx, [rcx + 2]
	jmp .L1588e4
.L15891d:
	xor eax, eax
	cmp r10, rdi
	jbe .L1593f5
	lea rax, [r9 + 4*rdx]
	mov rdx, qword ptr [rbp - 112]
	mov rdi, r13
	mov qword ptr [rsp], rax
	.byte 0x67,0xe8,0xb3,0x11,0x00,0x00
	mov eax, 1
	jmp .L1593f5
.L158947:
	lea rsi, [r9 + 8*rax]
	mov eax, r12d
	mov r15d, 5
	mov qword ptr [rbp - 72], rbx
	mov qword ptr [rbp - 208], r13
	shl eax, 5
	mov qword ptr [rbp - 160], rsi
	add rax, r12
	cmp rax, r10
	jbe .L1589ec
	mov eax, r12d
	mov r15d, 4
	shl eax, 4
	add rax, r12
	cmp rax, r10
	jbe .L1589ec
	lea rax, [r12 + 8*r12]
	mov r15d, 3
	cmp rax, r10
	jbe .L1589ec
	lea rax, [r12 + 4*r12]
	mov r15d, 2
	cmp rax, r10
	jbe .L1589ec
	mov eax, dword ptr [rbp - 64]
	mov rcx, qword ptr [r9]
	lea edx, [8*r12]
	lea rdi, [rsi + rdx]
	lea rsi, [r9 + 8*r12]
	mov qword ptr [rbp - 136], rdi
	imul rcx, rax
	add rcx, 2
	imul rcx, rax
	mov al, 62
	bzhi rbx, rcx, rax
	call qword ptr [rip + memcpy_ptr]
	mov dword ptr [rbp - 76], 1
	mov dword ptr [rbp - 116], 0
	jmp .L158a9f
.L1589ec:
	mov eax, dword ptr [rbp - 64]
	mov rcx, qword ptr [r9]
	lea edx, [8*r12]
	mov r14, r9
	add rsi, rdx
	mov qword ptr [rbp - 64], rdx
	lea r13, [rsi + rdx]
	mov qword ptr [rbp - 136], rsi
	lea rsi, [r9 + 8*r12]
	mov rdi, r13
	mov qword ptr [rbp - 104], rsi
	imul rcx, rax
	add rcx, 2
	imul rcx, rax
	mov al, 62
	bzhi rax, rcx, rax
	mov qword ptr [rbp - 96], rax
	call qword ptr [rip + memcpy_ptr]
	mov eax, 1
	mov dword ptr [rbp - 76], r15d
	shlx ebx, eax, r15d
	lea rax, [r12 + 4*r12]
	add rbx, -2
	lea r15, [r14 + 8*rax]
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L158a60:
	mov rdx, qword ptr [rbp - 104]
	mov r9, qword ptr [rbp - 96]
	mov rdi, r15
	mov rsi, r13
	mov rcx, r14
	mov r8, r12
	call br_i62_montymul
	mov rax, qword ptr [rbp - 64]
	add r15, rax
	add r13, rax
	dec rbx
	jne .L158a60
	mov r13, qword ptr [rbp - 208]
	mov r14, qword ptr [rbp - 152]
	mov rbx, qword ptr [rbp - 96]
	mov al, 1
	mov dword ptr [rbp - 116], eax
.L158a9f:
	mov r15, qword ptr [rbp - 72]
	lea rdi, [r13 + 4]
	xor esi, esi
	mov qword ptr [rbp - 248], rdi
	mov edx, dword ptr [r15]
	mov dword ptr [r13], edx
	add edx, 31
	shr edx, 3
	and edx, -4
	call qword ptr [rip + memset_ptr]
	mov eax, dword ptr [r15]
	mov rdi, r13
	xor esi, esi
	mov rdx, r15
	add eax, 31
	shr eax, 5
	mov dword ptr [r13 + 4*rax], 1
	.byte 0x67,0xe8,0x7a,0x0c,0x00,0x00
	test r14b, 1
	je .L158afa
	mov rdi, r13
	xor esi, esi
	mov rdx, r15
	.byte 0x67,0xe8,0x66,0x0c,0x00,0x00
.L158afa:
	mov rcx, qword ptr [rbp - 88]
	mov qword ptr [rbp - 96], rbx
	test r14d, r14d
	je .L158b3e
	lea rax, [r14 - 1]
	xor edi, edi
	jmp .L158b32
	nop
.L158b10:
	mov edx, dword ptr [r13 + 4*rdi + 8]
	mov esi, dword ptr [r13 + 4*rdi + 4]
	shl rdx, 31
	add rdx, rsi
.L158b21:
	lea rsi, [rcx + 8*r12]
	mov qword ptr [rsi + 4*rdi], rdx
	add rdi, 2
	cmp rdi, r14
	jae .L158b3e
.L158b32:
	cmp rax, rdi
	jne .L158b10
	mov edx, dword ptr [r13 + 4*r14]
	jmp .L158b21
.L158b3e:
	cmp qword ptr [rbp - 112], 0
	mov esi, dword ptr [rbp - 52]
	lea r14, [rcx + 8*r12]
	je .L159103
	mov rax, qword ptr [rbp - 160]
	mov edx, dword ptr [rbp - 76]
	lea esi, [8*r12]
	xor r8d, r8d
	mov dword ptr [rbp - 44], 0
	mov qword ptr [rbp - 240], r12
	mov qword ptr [rbp - 168], rsi
	lea rdi, [rax + rsi]
	mov eax, 1
	shlx eax, eax, edx
	mov qword ptr [rbp - 64], rdi
	mov dword ptr [rbp - 200], eax
	mov eax, 4294967295
	bzhi eax, eax, edx
	mov rdx, qword ptr [rbp - 136]
	mov dword ptr [rbp - 196], eax
	mov eax, r12d
	shl eax, 5
	add rax, rcx
	mov qword ptr [rbp - 280], rax
	lea rax, [rdi + rsi]
	mov qword ptr [rbp - 272], rax
	mov eax, r12d
	and eax, -16
	mov qword ptr [rbp - 144], rax
	mov eax, r12d
	and eax, -4
	mov qword ptr [rbp - 104], rax
	mov rax, qword ptr [rbp - 128]
	shr eax, 5
	shl eax, 7
	mov qword ptr [rbp - 232], rax
	lea rax, [r12 + 2*r12]
	lea rbx, [rcx + 8*rax + 96]
	lea rax, [rdx + rsi + 96]
	add rdx, rsi
	mov qword ptr [rbp - 264], rax
	mov eax, r12d
	mov qword ptr [rbp - 256], rdx
	lea rdx, [rcx + rsi + 96]
	shl eax, 4
	mov qword ptr [rbp - 72], rdx
	lea rax, [rax + rcx + 96]
	mov qword ptr [rbp - 192], rax
	mov al, 1
	jmp .L158c54
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L158c30:
	mov r8, qword ptr [rbp - 176]
	test r8d, r8d
	setg cl
	cmp qword ptr [rbp - 112], 0
	setne al
	or cl, al
	cmp cl, 1
	mov rcx, qword ptr [rbp - 88]
	jne .L159103
.L158c54:
	mov esi, dword ptr [rbp - 76]
	cmp r8d, esi
	jge .L158c8b
	test al, 1
	je .L158fb0
	mov rdx, qword ptr [rbp - 216]
	mov edi, dword ptr [rbp - 44]
	dec qword ptr [rbp - 112]
	add r8d, 8
	movzx eax, byte ptr [rdx]
	shl edi, 8
	inc rdx
	mov qword ptr [rbp - 216], rdx
	or edi, eax
	mov dword ptr [rbp - 44], edi
.L158c8b:
	sub r8d, esi
	shrx eax, dword ptr [rbp - 44], r8d
	mov edx, r8d
	mov r8d, esi
	and eax, dword ptr [rbp - 196]
	mov dword ptr [rbp - 48], eax
	mov eax, dword ptr [rbp - 200]
	mov qword ptr [rbp - 224], rax
.L158cb0:
	lea r13, [rcx + 8*r12]
	mov r15, qword ptr [rbp - 160]
	mov r12, qword ptr [rbp - 168]
	mov r14d, r8d
	mov qword ptr [rbp - 184], rdx
	mov qword ptr [rbp - 176], r8
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L158ce0:
	mov r8, qword ptr [rbp - 240]
	mov r9, qword ptr [rbp - 96]
	mov rdi, r15
	mov rsi, r13
	mov rdx, r13
	vzeroupper
	call br_i62_montymul
	mov rdi, r13
	mov rsi, r15
	mov rdx, r12
	call qword ptr [rip + memcpy_ptr]
	mov rcx, qword ptr [rbp - 88]
	dec r14d
	jne .L158ce0
	mov rax, qword ptr [rbp - 176]
	mov r12, qword ptr [rbp - 240]
	mov rdx, qword ptr [rbp - 184]
	mov r13d, eax
.L158d2c:
	cmp byte ptr [rbp - 116], 0
	mov eax, edx
	mov r15, qword ptr [rbp - 160]
	mov rdx, qword ptr [rbp - 168]
	lea r14, [rcx + 8*r12]
	mov qword ptr [rbp - 176], rax
	je .L158f50
	mov rdi, qword ptr [rbp - 136]
	xor esi, esi
	vzeroupper
	call qword ptr [rip + memset_ptr]
	mov r11, qword ptr [rbp - 168]
	mov rcx, qword ptr [rbp - 88]
	test r13d, r13d
	je .L158f50
	mov rax, qword ptr [rbp - 272]
	cmp rax, qword ptr [rbp - 280]
	mov rdi, qword ptr [rbp - 224]
	mov eax, 2
	mov rsi, r11
	mov r8, qword ptr [rbp - 64]
	setb dl
	cmp edi, 3
	cmovb edi, eax
	mov eax, dword ptr [rbp - 48]
	imul rsi, rdi
	mov r10, rdi
	mov rdi, qword ptr [rbp - 264]
	add rsi, r8
	cmp r8, rsi
	setb sil
	and sil, dl
	mov edx, 1
	mov byte ptr [rbp - 184], sil
	mov rsi, qword ptr [rbp - 256]
	jmp .L158df2
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L158de0:
	inc rdx
	add rdi, r11
	add rsi, r11
	cmp rdx, r10
	je .L158f50
.L158df2:
	test r12, r12
	je .L158de0
	mov r9d, dword ptr [rbp - 52]
	cmp r9d, 224
	setb r8b
	or r8b, byte ptr [rbp - 184]
	test r8b, 1
	je .L158e20
	xor r8d, r8d
	jmp .L158f39
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L158e20:
	cmp r9d, 992
	jae .L158e31
	xor r9d, r9d
	jmp .L158eee
.L158e31:
	mov r9, qword ptr [rbp - 232]
	xor r8d, r8d
	jmp .L158e8f
	nop dword ptr [rax]
.L158e40:
	vxorps xmm0, xmm0, xmm0
	vpxor xmm1, xmm1, xmm1
	vpxor xmm2, xmm2, xmm2
	vpxor xmm3, xmm3, xmm3
.L158e50:
	vorps ymm0, ymm0, ymmword ptr [rbx + r8 - 96]
	vpor ymm1, ymm1, ymmword ptr [rbx + r8 - 64]
	vpor ymm2, ymm2, ymmword ptr [rbx + r8 - 32]
	vpor ymm3, ymm3, ymmword ptr [rbx + r8]
	vmovups ymmword ptr [rbx + r8 - 96], ymm0
	vmovdqu ymmword ptr [rbx + r8 - 64], ymm1
	vmovdqu ymmword ptr [rbx + r8 - 32], ymm2
	vmovdqu ymmword ptr [rbx + r8], ymm3
	sub r8, -128
	cmp r9, r8
	je .L158eb1
.L158e8f:
	cmp rdx, rax
	jne .L158e40
	vmovups ymm0, ymmword ptr [rdi + r8 - 96]
	vmovdqu ymm1, ymmword ptr [rdi + r8 - 64]
	vmovdqu ymm2, ymmword ptr [rdi + r8 - 32]
	vmovdqu ymm3, ymmword ptr [rdi + r8]
	jmp .L158e50
.L158eb1:
	cmp r12d, dword ptr [rbp - 144]
	je .L158de0
	mov r8, qword ptr [rbp - 144]
	test byte ptr [rbp - 128], 24
	mov r9, r8
	jne .L158eee
	jmp .L158f39
.L158ed0:
	vxorps xmm0, xmm0, xmm0
.L158ed4:
	mov r8, qword ptr [rbp - 64]
	vorps ymm0, ymm0, ymmword ptr [r8 + 8*r9]
	vmovups ymmword ptr [r8 + 8*r9], ymm0
	add r9, 4
	cmp qword ptr [rbp - 104], r9
	je .L158f00
.L158eee:
	cmp rdx, rax
	jne .L158ed0
	vmovups ymm0, ymmword ptr [rsi + 8*r9]
	jmp .L158ed4
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L158f00:
	mov r9, qword ptr [rbp - 104]
	mov r8, r9
	cmp r12d, r9d
	jne .L158f39
	jmp .L158de0
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L158f20:
	mov r9, qword ptr [rsi + 8*r8]
.L158f24:
	mov r13, qword ptr [rbp - 64]
	or qword ptr [r13 + 8*r8], r9
	inc r8
	cmp r12, r8
	je .L158de0
.L158f39:
	cmp rdx, rax
	je .L158f20
	xor r9d, r9d
	jmp .L158f24
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L158f50:
	mov rdx, qword ptr [rbp - 136]
	mov r9, qword ptr [rbp - 96]
	mov rdi, r15
	mov rsi, r14
	mov r8, r12
	vzeroupper
	call br_i62_montymul
	mov esi, dword ptr [rbp - 52]
	mov rdi, qword ptr [rbp - 104]
	mov r10, qword ptr [rbp - 192]
	mov r8d, dword ptr [rbp - 48]
	test r12, r12
	je .L158c30
	cmp esi, 224
	jae .L158fa0
	xor eax, eax
	jmp .L1590e0
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L158fa0:
	cmp esi, 992
	jae .L158fe6
	xor ecx, ecx
	jmp .L1590b0
	nop
.L158fb0:
	bzhi esi, dword ptr [rbp - 44], r8d
	mov eax, 1
	xor edx, edx
	mov r13d, r8d
	shlx eax, eax, r8d
	mov qword ptr [rbp - 224], rax
	mov eax, 0
	mov qword ptr [rbp - 112], rax
	mov dword ptr [rbp - 48], esi
	test r8d, r8d
	jg .L158cb0
	jmp .L158d2c
.L158fe6:
	xor eax, eax
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L158ff0:
	mov rcx, qword ptr [rbp - 72]
	mov rsi, qword ptr [rbp - 72]
	mov rdi, qword ptr [rbp - 72]
	mov r11, qword ptr [rbp - 192]
	test r8d, r8d
	mov r8, qword ptr [rbp - 72]
	lea rdx, [r10 + rax]
	lea r9, [r10 + rax - 96]
	lea r10, [r10 + rax - 64]
	lea rcx, [rcx + rax]
	lea rsi, [rsi + rax - 96]
	lea rdi, [rdi + rax - 64]
	lea r8, [r8 + rax - 32]
	lea r11, [r11 + rax - 32]
	cmove r11, r8
	cmove rdx, rcx
	cmove r9, rsi
	cmove r10, rdi
	mov rcx, qword ptr [rbp - 72]
	mov r8d, dword ptr [rbp - 48]
	vmovdqu ymm1, ymmword ptr [r10]
	vmovups ymm0, ymmword ptr [r9]
	vmovdqu ymm2, ymmword ptr [r11]
	vmovdqu ymm3, ymmword ptr [rdx]
	mov r10, qword ptr [rbp - 192]
	vmovups ymmword ptr [rcx + rax - 96], ymm0
	vmovdqu ymmword ptr [rcx + rax - 64], ymm1
	vmovdqu ymmword ptr [rcx + rax - 32], ymm2
	vmovdqu ymmword ptr [rcx + rax], ymm3
	sub rax, -128
	cmp qword ptr [rbp - 232], rax
	jne .L158ff0
	mov esi, dword ptr [rbp - 52]
	mov rdi, qword ptr [rbp - 104]
	cmp r12d, dword ptr [rbp - 144]
	je .L158c30
	mov rax, qword ptr [rbp - 144]
	test byte ptr [rbp - 128], 24
	mov rcx, rax
	je .L1590e0
	.byte 0x66,0x90
.L1590b0:
	test r8d, r8d
	lea rax, [r14 + 8*rcx]
	lea rdx, [r15 + 8*rcx]
	cmove rdx, rax
	vmovups ymm0, ymmword ptr [rdx]
	vmovups ymmword ptr [r14 + 8*rcx], ymm0
	add rcx, 4
	cmp rdi, rcx
	jne .L1590b0
	mov rax, rdi
	cmp r12d, edi
	je .L158c30
	.byte 0x66,0x90
.L1590e0:
	test r8d, r8d
	lea rcx, [r14 + 8*rax]
	lea rdx, [r15 + 8*rax]
	cmove rdx, rcx
	mov rcx, qword ptr [rdx]
	mov qword ptr [r14 + 8*rax], rcx
	inc rax
	cmp r12, rax
	jne .L1590e0
	jmp .L158c30
.L159103:
	mov rbx, qword ptr [rbp - 152]
	mov r15d, esi
	test r12, r12
	je .L15923f
	mov r11, qword ptr [rbp - 96]
	xor eax, eax
	shl r11, 2
	jmp .L159141
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L159130:
	shr r10, 2
	inc rax
	mov qword ptr [r14 + 8*r12 - 8], r10
	cmp rax, r12
	je .L1591ae
.L159141:
	mov r8, qword ptr [rcx + 8*r12]
	mov rdx, r11
	imul rdx, r8
	shl r8, 2
	mulx rdi, rsi, qword ptr [rcx]
	add r8, rsi
	adc rdi, 0
	shr r8, 62
	lea r10, [r8 + 4*rdi]
	cmp r12, 1
	je .L159130
	mov esi, 1
	nop
.L159170:
	mulx r8, rdi, qword ptr [rcx + 8*rsi]
	mov r9, qword ptr [r14 + 8*rsi]
	and r10, -4
	shl r9, 2
	add rdi, r10
	adc r8, 0
	add rdi, r9
	mov r9, rdi
	adc r8, 0
	shr rdi, 2
	shr r9, 62
	mov qword ptr [r14 + 8*rsi - 8], rdi
	inc rsi
	lea r10, [r9 + 4*r8]
	cmp r12, rsi
	jne .L159170
	jmp .L159130
.L1591ae:
	lea eax, [8*r12]
	xor r8d, r8d
	xor esi, esi
	lea rdx, [rcx + rax]
	nop
.L1591c0:
	add r8, qword ptr [rcx + rsi]
	mov rdi, qword ptr [rdx + rsi]
	add rsi, 8
	sub rdi, r8
	mov r8, rdi
	shr r8, 63
	cmp rax, rsi
	jne .L1591c0
	mov eax, 4294967295
	lea r11d, [8*r12]
	xor esi, esi
	mov dil, 62
	add r8d, eax
	lea rdx, [rcx + r11]
	mov rax, r8
	shl rax, 32
	or rax, r8
	xor r8d, r8d
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L159210:
	add rsi, qword ptr [rcx + r8]
	mov r9, qword ptr [rdx + r8]
	andn r10, rax, r9
	sub r9, rsi
	mov rsi, r9
	and r9, rax
	bzhi r9, r9, rdi
	shr rsi, 63
	or r9, r10
	mov qword ptr [rdx + r8], r9
	add r8, 8
	cmp r11, r8
	jne .L159210
.L15923f:
	mov r11, qword ptr [rbp - 208]
	mov eax, 1
	test ebx, ebx
	je .L1593f5
	cmp r15d, 992
	jae .L159263
	xor ecx, ecx
	jmp .L159419
.L159263:
	mov rdx, qword ptr [rbp - 88]
	lea rcx, [4*rbx - 4]
	and rcx, -8
	add rdx, rcx
	lea rdx, [rdx + 8*r12 + 8]
	cmp qword ptr [rbp - 248], rdx
	jae .L159295
	lea rcx, [r11 + rcx + 12]
	cmp r14, rcx
	jae .L159295
	xor ecx, ecx
	jmp .L159419
.L159295:
	vmovq xmm0, rbx
	vmovdqa xmm1, xmmword ptr [rip + block_ab8b60]
	vpbroadcastq ymm3, qword ptr [rip + online_crypto_long_aee9f0]
	lea rdx, [rbx - 1]
	mov edi, 5
	shr rdx
	inc rdx
	vpbroadcastq ymm4, xmm0
	vbroadcastss xmm0, dword ptr [rip + int_aee1b8]
	mov rsi, rdx
	and rsi, -4
	lea rcx, [rsi + rsi]
	mov r8, rsi
	vpor xmm2, xmm4, xmm1
	vpor ymm4, ymm4, ymm3
	jmp .L1592ee
.L1592e0:
	add rdi, 8
	add r8, -4
	je .L1593f0
.L1592ee:
	vmovups xmm6, xmmword ptr [r14 + 4*rdi - 20]
	vmovdqu ymm5, ymmword ptr [r14 + 4*rdi - 20]
	lea r9, [rdi - 4]
	vshufps xmm6, xmm6, xmmword ptr [r14 + 4*rdi - 4], 136
	vandps xmm7, xmm6, xmm0
	vmovq xmm6, r9
	vmovss dword ptr [r11 + 4*rdi - 16], xmm7
	vextractps dword ptr [r11 + 4*rdi - 8], xmm7, 1
	vextractps dword ptr [r11 + 4*rdi], xmm7, 2
	vextractps dword ptr [r11 + 4*rdi + 8], xmm7, 3
	vpxor xmm7, xmm6, xmm1
	vpcmpgtq xmm7, xmm2, xmm7
	vpextrb r9d, xmm7, 0
	test r9b, 1
	je .L159352
	vmovq r9, xmm5
	shr r9, 31
	mov dword ptr [r11 + 4*rdi - 12], r9d
.L159352:
	lea r9, [rdi - 2]
	lea r10, [rdi + 2]
	vmovq xmm7, rdi
	vmovq xmm8, r10
	vmovq xmm9, r9
	vpunpcklqdq xmm7, xmm7, xmm8
	vpunpcklqdq xmm6, xmm6, xmm9
	vinserti128 ymm6, ymm6, xmm7, 1
	vpxor xmm7, xmm6, xmm1
	vpcmpgtq xmm7, xmm2, xmm7
	vpextrb r9d, xmm7, 8
	test r9b, 1
	je .L15939d
	vpextrq r9, xmm5, 1
	shr r9, 31
	mov dword ptr [r11 + 4*rdi - 4], r9d
.L15939d:
	vpxor ymm6, ymm6, ymm3
	vextracti128 xmm5, ymm5, 1
	vpcmpgtq ymm6, ymm4, ymm6
	vextracti128 xmm6, ymm6, 1
	vpextrb r9d, xmm6, 0
	test r9b, 1
	je .L1593cc
	vmovq r9, xmm5
	shr r9, 31
	mov dword ptr [r11 + 4*rdi + 4], r9d
.L1593cc:
	vpextrb r9d, xmm6, 8
	test r9b, 1
	je .L1592e0
	vpextrq r9, xmm5, 1
	shr r9, 31
	mov dword ptr [r11 + 4*rdi + 12], r9d
	jmp .L1592e0
.L1593f0:
	cmp rdx, rsi
	jne .L159419
.L1593f5:
	add rsp, 248
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L159410:
	add rcx, 2
	cmp rcx, rbx
	jae .L1593f5
.L159419:
	mov rdx, qword ptr [r14 + 4*rcx]
	lea rdi, [rcx + 1]
	mov esi, edx
	and esi, 2147483647
	mov dword ptr [r11 + 4*rcx + 4], esi
	cmp rdi, rbx
	jae .L159410
	shr rdx, 31
	mov dword ptr [r11 + 4*rcx + 8], edx
	jmp .L159410
	int3
	int3
	.size br_i31_modpow_opt, . - br_i31_modpow_opt
.endif

// Montgomery multiplication on 62 bit limbs.
.ifndef FROM_C_br_i62_montymul
	.section .text.br_i62_montymul,"ax",@progbits
	.globl br_i62_montymul
	.type br_i62_montymul,@function
br_i62_montymul:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	mov r13, rdx
	mov qword ptr [rbp - 64], rsi
	lea rdx, [8*r8]
	xor esi, esi
	mov qword ptr [rbp - 48], r9
	mov rbx, r8
	mov r14, rcx
	mov r15, rdi
	lea r12, [r8 - 1]
	call qword ptr [rip + memset_ptr]
	mov rax, rbx
	sub rax, 1
	mov qword ptr [rbp - 56], rax
	jb .L15974e
	mov rdi, qword ptr [rbp - 48]
	and r12, -4
	xor esi, esi
	xor ecx, ecx
	shl rdi, 2
	mov qword ptr [rbp - 48], rdi
	jmp .L1594ce
.L1594a0:
	mov rsi, qword ptr [rbp - 80]
	mov rcx, qword ptr [rbp - 56]
	mov al, 62
	mov rdi, qword ptr [rbp - 48]
	add rsi, r10
	bzhi rax, rsi, rax
	shr rsi, 62
	mov qword ptr [r15 + 8*rcx], rax
	mov rcx, qword ptr [rbp - 72]
	inc rcx
	cmp rcx, rbx
	je .L1596d0
.L1594ce:
	mov rax, qword ptr [rbp - 64]
	mov rdx, qword ptr [r13]
	mov qword ptr [rbp - 72], rcx
	mov r8, qword ptr [r15]
	mov qword ptr [rbp - 80], rsi
	mov rax, qword ptr [rax + 8*rcx]
	mov rcx, rdx
	imul rcx, rax
	shl rax, 2
	mulx r10, rdx, rax
	add rcx, r8
	shl r8, 2
	imul rcx, rdi
	add r8, rdx
	adc r10, 0
	mov rdx, rcx
	mulx rdx, r11, qword ptr [r14]
	add r8, r11
	adc r10, rdx
	test r12, r12
	je .L159670
	mov r8d, 4
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L159530:
	mov rdx, rax
	mov r9, qword ptr [r15 + 8*r8 - 24]
	lea rsi, [4*r10]
	mov r11, r8
	mulx rdi, rdx, qword ptr [r13 + 8*r8 - 24]
	shl r9, 2
	add rsi, rdx
	mov rdx, rcx
	mulx rdx, r8, qword ptr [r14 + 8*r8 - 24]
	adc rdi, 0
	add rsi, r8
	mov r8, qword ptr [r15 + 8*r11 - 16]
	adc rdi, rdx
	shr r10, 62
	add rsi, r9
	mov rdx, rax
	adc r10, rdi
	shr rsi, 2
	mov qword ptr [r15 + 8*r11 - 32], rsi
	mulx rsi, rdi, qword ptr [r13 + 8*r11 - 16]
	mov rdx, rcx
	mulx r9, rdx, qword ptr [r14 + 8*r11 - 16]
	add rdx, rdi
	adc r9, rsi
	shl r8, 2
	add r8, rdx
	lea rdx, [4*r10]
	adc r9, 0
	shr r10, 62
	add rdx, r8
	adc r10, r9
	shr rdx, 2
	mov qword ptr [r15 + 8*r11 - 24], rdx
	mov rdx, rax
	mulx rsi, rdi, qword ptr [r13 + 8*r11 - 8]
	mov rdx, rcx
	mov r9, qword ptr [r15 + 8*r11 - 8]
	mulx r8, rdx, qword ptr [r14 + 8*r11 - 8]
	add rdx, rdi
	adc r8, rsi
	shl r9, 2
	add r9, rdx
	lea rdx, [4*r10]
	adc r8, 0
	shr r10, 62
	add rdx, r9
	adc r10, r8
	shr rdx, 2
	mov qword ptr [r15 + 8*r11 - 16], rdx
	mov rdx, rax
	mulx rsi, rdi, qword ptr [r13 + 8*r11]
	mov rdx, rcx
	mulx r8, rdx, qword ptr [r14 + 8*r11]
	add rdx, rdi
	mov rdi, qword ptr [r15 + 8*r11]
	adc r8, rsi
	shl rdi, 2
	add rdi, rdx
	lea rdx, [4*r10]
	adc r8, 0
	shr r10, 62
	add rdx, rdi
	adc r10, r8
	shr rdx, 2
	lea r8, [r11 + 4]
	mov qword ptr [r15 + 8*r11 - 8], rdx
	inc r11
	cmp r11, r12
	jbe .L159530
	add r8, -3
	cmp r8, rbx
	jb .L159680
	jmp .L1594a0
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L159670:
	mov r8d, 1
	cmp r8, rbx
	jae .L1594a0
	nop
.L159680:
	mov rdx, rax
	mov rdi, qword ptr [r15 + 8*r8]
	lea r9, [4*r10]
	mulx rsi, rdx, qword ptr [r13 + 8*r8]
	shl rdi, 2
	add r9, rdx
	mov rdx, rcx
	mulx rdx, r11, qword ptr [r14 + 8*r8]
	adc rsi, 0
	add r9, r11
	adc rsi, rdx
	shr r10, 62
	add r9, rdi
	adc r10, rsi
	shr r9, 2
	mov qword ptr [r15 + 8*r8 - 8], r9
	inc r8
	cmp rbx, r8
	jne .L159680
	jmp .L1594a0
.L1596d0:
	xor eax, eax
	xor ecx, ecx
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1596e0:
	add rax, qword ptr [r14 + 8*rcx]
	mov rdx, qword ptr [r15 + 8*rcx]
	inc rcx
	sub rdx, rax
	mov rax, rdx
	shr rax, 63
	cmp rbx, rcx
	jne .L1596e0
	xor eax, 1
	xor ecx, ecx
	mov dl, 62
	or esi, eax
	neg esi
	mov rax, rsi
	shl rax, 32
	or rax, rsi
	xor esi, esi
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L159720:
	add rcx, qword ptr [r14 + 8*rsi]
	mov rdi, qword ptr [r15 + 8*rsi]
	andn r8, rax, rdi
	sub rdi, rcx
	mov rcx, rdi
	and rdi, rax
	bzhi rdi, rdi, rdx
	shr rcx, 63
	or rdi, r8
	mov qword ptr [r15 + 8*rsi], rdi
	inc rsi
	cmp rbx, rsi
	jne .L159720
.L15974e:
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
	int3
	.size br_i62_montymul, . - br_i62_montymul
.endif

// Shifts in a word and reduces modulo.
.ifndef FROM_C_br_i31_muladd_small
	.section .text.br_i31_muladd_small,"ax",@progbits
	.globl br_i31_muladd_small
	.type br_i31_muladd_small,@function
br_i31_muladd_small:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov r12d, dword ptr [rdx]
	test r12d, r12d
	je .L159961
	mov r14, rdx
	mov rbx, rdi
	cmp r12d, 31
	ja .L1597b0
	mov eax, dword ptr [rbx + 4]
	mov edx, dword ptr [r14 + 4]
	lea rcx, [rbp - 60]
	mov edi, eax
	shl eax, 31
	or eax, esi
	shr edi
	mov esi, eax
	.byte 0x67,0xe8,0xcb,0x01,0x00,0x00
	mov eax, dword ptr [rbp - 60]
	mov dword ptr [rbx + 4], eax
	jmp .L159961
.L1597b0:
	lea r13d, [r12 + 31]
	mov dword ptr [rbp - 44], esi
	shr r13d, 5
	and r12d, 31
	mov eax, dword ptr [rbx + 4*r13]
	mov dword ptr [rbp - 56], eax
	je .L159840
	mov ecx, r12d
	lea r15d, [4*r13]
	lea rdi, [rbx + 8]
	xor cl, 31
	lea rdx, [r15 - 4]
	shlx esi, eax, ecx
	mov dword ptr [rbp - 52], ecx
	shrx ecx, dword ptr [rbx + r15 - 4], r12d
	and esi, 2147483647
	or esi, ecx
	mov dword ptr [rbp - 48], esi
	lea rsi, [rbx + 4]
	call qword ptr [rip + memmove_ptr]
	mov eax, dword ptr [rbp - 44]
	mov edx, dword ptr [rbp - 52]
	mov dword ptr [rbx + 4], eax
	shlx eax, dword ptr [rbx + r15], edx
	shlx edx, dword ptr [r14 + r15], edx
	shrx ecx, dword ptr [rbx + r15 - 4], r12d
	shrx esi, dword ptr [r14 + r15 - 4], r12d
	mov r12d, dword ptr [rbp - 48]
	mov r15d, edx
	and eax, 2147483647
	and r15d, 2147483647
	or eax, ecx
	or r15d, esi
	jmp .L15986b
.L159840:
	lea r15d, [4*r13]
	lea rdi, [rbx + 8]
	lea rsi, [rbx + 4]
	mov r12d, eax
	lea rdx, [r15 - 4]
	call qword ptr [rip + memmove_ptr]
	mov eax, dword ptr [rbp - 44]
	mov dword ptr [rbx + 4], eax
	mov eax, dword ptr [rbx + r15]
	mov r15d, dword ptr [r14 + r15]
.L15986b:
	mov esi, r12d
	mov edi, r12d
	lea rcx, [rbp - 64]
	mov edx, r15d
	shl esi, 31
	shr edi
	or esi, eax
	.byte 0x67,0xe8,0xeb,0x00,0x00,0x00
	test r13, r13
	.byte 0x0f,0x84,0x7e,0x00,0x00,0x00
	sub eax, 1
	mov edx, 2147483647
	sbb ecx, ecx
	xor ecx, eax
	cmp r12d, r15d
	mov eax, 1
	cmovne edx, ecx
	xor ecx, ecx
	xor esi, esi
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L1598b0:
	mov edi, dword ptr [r14 + 4*rsi + 4]
	mov r9d, ecx
	mov ecx, dword ptr [rbx + 4*rsi + 4]
	mov r8, rdi
	mov r10d, edi
	imul r8, rdx
	add r9, r8
	mov r8d, r9d
	and r8d, 2147483647
	sub ecx, r8d
	mov r8d, ecx
	and r8d, 2147483647
	sub r10d, r8d
	mov dword ptr [rbx + 4*rsi + 4], r8d
	andn r10d, edi, r10d
	shr r10d, 31
	cmp edi, r8d
	cmovne eax, r10d
	shr r9, 31
	shr ecx, 31
	inc rsi
	add ecx, r9d
	cmp r13, rsi
	jne .L1598b0
	jmp .L159913
	mov eax, 1
	xor ecx, ecx
.L159913:
	mov r8d, dword ptr [rbp - 56]
	mov esi, ecx
	mov edx, r8d
	xor esi, r8d
	sub edx, ecx
	andn edi, esi, edx
	mov edx, ecx
	sub ecx, r8d
	and edx, esi
	andn ecx, esi, ecx
	and esi, r8d
	or esi, ecx
	or edx, edi
	mov rdi, rbx
	shr esi, 31
	shr edx, 31
	or esi, eax
	andn r15d, edx, esi
	mov rsi, r14
	.byte 0x67,0xe8,0xee,0x00,0x00,0x00
	mov rdi, rbx
	mov rsi, r14
	mov edx, r15d
	.byte 0x67,0xe8,0x3f,0x01,0x00,0x00
.L159961:
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size br_i31_muladd_small, . - br_i31_muladd_small
.endif

// Constant time division of 64 by 32 bits.
.ifndef FROM_C_br_divrem
	.section .text.br_divrem,"ax",@progbits
	.globl br_divrem
	.type br_divrem,@function
br_divrem:
	push rbp
	push r14
	push rbx
	xor eax, eax
	cmp edi, edx
	mov r8d, 32
	mov r9d, 1
	cmove edi, eax
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L159990:
	dec r8d
	shlx r10d, edi, r9d
	mov ebp, esi
	shrx r11d, esi, r8d
	or r11d, r10d
	mov r10d, r11d
	xor r11d, edx
	sub r10d, edx
	andn ebx, r11d, r10d
	and r11d, edx
	or r11d, ebx
	shrx ebx, edi, r8d
	not r11d
	shr r11d, 31
	or ebx, r11d
	mov r11d, edi
	shrx edi, r10d, r9d
	shlx r10d, edx, r8d
	inc r9d
	sub esi, r10d
	lea r10d, [rbx - 1]
	shlx r14d, ebx, r8d
	neg ebx
	and edi, ebx
	and ebx, esi
	and r11d, r10d
	and ebp, r10d
	or eax, r14d
	mov esi, ebx
	or edi, r11d
	or esi, ebp
	cmp r8d, 1
	ja .L159990
	mov r8d, esi
	mov r9d, esi
	sub r8d, edx
	xor r9d, edx
	andn r10d, r9d, r8d
	and r9d, edx
	or r9d, r10d
	not r9d
	shr r9d, 31
	or edi, r9d
	mov edx, edi
	or eax, edi
	dec edi
	neg edx
	and edi, esi
	and edx, r8d
	or edx, edi
	mov dword ptr [rcx], edx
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
	int3
	int3
	.size br_divrem, . - br_divrem
.endif

// Conditionally adds two big numbers.
.ifndef FROM_C_br_i31_add
	.section .text.br_i31_add,"ax",@progbits
	.globl br_i31_add
	.type br_i31_add,@function
br_i31_add:
	mov ecx, dword ptr [rdi]
	xor eax, eax
	add ecx, 63
	cmp ecx, 64
	jb .L159a92
	shr ecx, 5
	neg edx
	mov r8d, 1
	xor r9d, r9d
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L159a60:
	mov r10d, dword ptr [rdi + 4*r8]
	add r9d, r10d
	add r9d, dword ptr [rsi + 4*r8]
	andn r10d, edx, r10d
	mov eax, r9d
	and r9d, edx
	and r9d, 2147483647
	shr eax, 31
	or r9d, r10d
	mov dword ptr [rdi + 4*r8], r9d
	inc r8
	mov r9d, eax
	cmp rcx, r8
	jne .L159a60
.L159a92:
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
	.size br_i31_add, . - br_i31_add
.endif

// Conditionally subtracts two big numbers.
.ifndef FROM_C_br_i31_sub
	.section .text.br_i31_sub,"ax",@progbits
	.globl br_i31_sub
	.type br_i31_sub,@function
br_i31_sub:
	mov ecx, dword ptr [rdi]
	xor eax, eax
	add ecx, 63
	cmp ecx, 64
	jb .L159aef
	shr ecx, 5
	neg edx
	mov r8d, 1
	xor eax, eax
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L159ac0:
	add eax, dword ptr [rsi + 4*r8]
	mov r9d, dword ptr [rdi + 4*r8]
	andn r10d, edx, r9d
	sub r9d, eax
	mov eax, r9d
	and r9d, edx
	and r9d, 2147483647
	shr eax, 31
	or r9d, r10d
	mov dword ptr [rdi + 4*r8], r9d
	inc r8
	cmp rcx, r8
	jne .L159ac0
.L159aef:
	ret
	.size br_i31_sub, . - br_i31_sub
.endif

// Modular exponentiation.
.ifndef FROM_C_br_i31_modpow
	.section .text.br_i31_modpow,"ax",@progbits
	.globl br_i31_modpow
	.type br_i31_modpow,@function
br_i31_modpow:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 56
	mov qword ptr [rbp - 72], rdx
	mov edx, dword ptr [rcx]
	mov r14, rdi
	mov qword ptr [rbp - 56], rsi
	mov rdi, r9
	mov rbx, r9
	mov dword ptr [rbp - 48], r8d
	mov r15, rcx
	mov rsi, r14
	add edx, 63
	shr edx, 3
	and edx, -4
	mov qword ptr [rbp - 96], rdx
	call qword ptr [rip + memcpy_ptr]
	mov rdi, rbx
	mov rsi, r15
	mov r12, rbx
	.byte 0x67,0xe8,0x00,0x01,0x00,0x00
	mov edx, dword ptr [r15]
	lea rdi, [r14 + 4]
	xor esi, esi
	mov qword ptr [rbp - 88], r15
	xor r13d, r13d
	mov dword ptr [r14], edx
	add edx, 31
	shr edx, 3
	and edx, -4
	call qword ptr [rip + memset_ptr]
	mov rcx, qword ptr [rbp - 72]
	mov qword ptr [rbp - 80], r14
	mov dword ptr [r14 + 4], 1
	lea eax, [8*rcx]
	test eax, eax
	je .L159c2c
	mov qword ptr [rbp - 64], r12
	add qword ptr [rbp - 56], rcx
	mov r14, qword ptr [rbp - 88]
	mov r12d, dword ptr [rbp - 48]
	mov dword ptr [rbp - 44], eax
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L159ba0:
	mov eax, r13d
	mov rcx, qword ptr [rbp - 56]
	mov rbx, qword ptr [rbp - 80]
	mov rdi, qword ptr [rbp + 16]
	mov rdx, qword ptr [rbp - 64]
	mov r8d, r12d
	shr eax, 3
	not eax
	cdqe
	movzx eax, byte ptr [rcx + rax]
	mov ecx, r13d
	mov rsi, rbx
	and cl, 7
	shrx r15d, eax, ecx
	mov rcx, r14
	and r15d, 1
	.byte 0x67,0xe8,0xb4,0x00,0x00,0x00
	mov edi, r15d
	mov r15, qword ptr [rbp - 96]
	mov rdx, qword ptr [rbp + 16]
	mov rsi, rbx
	mov rbx, qword ptr [rbp - 64]
	mov rcx, r15
	.byte 0x67,0xe8,0xc9,0x02,0x00,0x00
	mov rdi, qword ptr [rbp + 16]
	mov rsi, rbx
	mov rdx, rbx
	mov rcx, r14
	mov r8d, r12d
	.byte 0x67,0xe8,0x83,0x00,0x00,0x00
	mov rsi, qword ptr [rbp + 16]
	mov rdi, rbx
	mov rdx, r15
	call qword ptr [rip + memcpy_ptr]
	mov eax, dword ptr [rbp - 44]
	inc r13d
	cmp eax, r13d
	jne .L159ba0
.L159c2c:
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
	.size br_i31_modpow, . - br_i31_modpow
.endif

// Converts to Montgomery form.
.ifndef FROM_C_br_i31_to_monty
	.section .text.br_i31_to_monty,"ax",@progbits
	.globl br_i31_to_monty
	.type br_i31_to_monty,@function
br_i31_to_monty:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov r15d, dword ptr [rsi]
	add r15d, 31
	shr r15d, 5
	je .L159c80
	lea r12, [rip + br_i31_muladd_small]
	mov rbx, rsi
	mov r14, rdi
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L159c70:
	mov rdi, r14
	xor esi, esi
	mov rdx, rbx
	call r12
	dec r15d
	jne .L159c70
.L159c80:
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
	.size br_i31_to_monty, . - br_i31_to_monty
.endif

// Montgomery multiplication.
.ifndef FROM_C_br_i31_montymul
	.section .text.br_i31_montymul,"ax",@progbits
	.globl br_i31_montymul
	.type br_i31_montymul,@function
br_i31_montymul:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov eax, dword ptr [rcx]
	mov r12, rdx
	mov r14, rdi
	mov dword ptr [rbp - 44], r8d
	mov qword ptr [rbp - 56], rsi
	add rdi, 4
	xor esi, esi
	mov rbx, rcx
	xor r15d, r15d
	lea edx, [rax + 31]
	mov dword ptr [r14], eax
	mov r13d, edx
	shr edx, 3
	and edx, -4
	shr r13d, 5
	call qword ptr [rip + memset_ptr]
	mov r11d, dword ptr [rbp - 44]
	test r13d, r13d
	je .L159e7f
	mov eax, r13d
	xor r15d, r15d
	xor ecx, ecx
	and eax, -4
	jmp .L159d10
.L159cf0:
	add r15d, r8d
	inc rcx
	mov edx, r15d
	shr r15d, 31
	and edx, 2147483647
	mov dword ptr [r14 + 4*r13], edx
	cmp rcx, r13
	je .L159e7f
.L159d10:
	mov rdx, qword ptr [rbp - 56]
	mov esi, dword ptr [r12 + 4]
	lea rdi, [r14 + 4]
	mov edx, dword ptr [rdx + 4*rcx + 4]
	imul esi, edx
	add esi, dword ptr [rdi]
	imul esi, r11d
	and esi, 2147483647
	mov esi, esi
	test rax, rax
	je .L159e30
	xor edi, edi
	xor r8d, r8d
.L159d40:
	mov r9d, dword ptr [r14 + 4*rdi + 4]
	mov r10d, dword ptr [r14 + 4*rdi + 8]
	add r9, r8
	mov r8d, dword ptr [r12 + 4*rdi + 4]
	imul r8, rdx
	add r8, r9
	mov r9d, dword ptr [rbx + 4*rdi + 4]
	imul r9, rsi
	add r9, r8
	mov r8, r9
	and r9d, 2147483647
	mov dword ptr [r14 + 4*rdi], r9d
	shr r8, 31
	mov r9d, dword ptr [r12 + 4*rdi + 8]
	imul r9, rdx
	add r9, r10
	mov r10d, dword ptr [rbx + 4*rdi + 8]
	imul r10, rsi
	add r10, r9
	add r10, r8
	mov r8, r10
	and r10d, 2147483647
	mov dword ptr [r14 + 4*rdi + 4], r10d
	shr r8, 31
	mov r10d, dword ptr [r12 + 4*rdi + 12]
	mov r9d, dword ptr [r14 + 4*rdi + 12]
	imul r10, rdx
	add r10, r9
	mov r9d, dword ptr [rbx + 4*rdi + 12]
	imul r9, rsi
	add r9, r10
	add r9, r8
	mov r8, r9
	and r9d, 2147483647
	mov dword ptr [r14 + 4*rdi + 8], r9d
	shr r8, 31
	mov r10d, dword ptr [r12 + 4*rdi + 16]
	mov r9d, dword ptr [r14 + 4*rdi + 16]
	imul r10, rdx
	add r10, r9
	mov r9d, dword ptr [rbx + 4*rdi + 16]
	imul r9, rsi
	add r9, r10
	add r9, r8
	mov r8, r9
	and r9d, 2147483647
	mov dword ptr [r14 + 4*rdi + 12], r9d
	add rdi, 4
	shr r8, 31
	cmp rdi, rax
	jb .L159d40
	cmp rdi, r13
	jb .L159e40
	jmp .L159cf0
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L159e30:
	xor r8d, r8d
	xor edi, edi
	cmp rdi, r13
	jae .L159cf0
	.byte 0x66,0x90
.L159e40:
	mov r9d, dword ptr [r14 + 4*rdi + 4]
	add r9, r8
	mov r8d, dword ptr [r12 + 4*rdi + 4]
	imul r8, rdx
	add r8, r9
	mov r9d, dword ptr [rbx + 4*rdi + 4]
	imul r9, rsi
	add r9, r8
	mov r8, r9
	and r9d, 2147483647
	mov dword ptr [r14 + 4*rdi], r9d
	inc rdi
	shr r8, 31
	cmp r13, rdi
	jne .L159e40
	jmp .L159cf0
.L159e7f:
	mov eax, dword ptr [rbx]
	lea r12, [rip + br_i31_sub]
	mov rdi, r14
	mov rsi, rbx
	xor edx, edx
	mov dword ptr [r14], eax
	call r12
	xor eax, 1
	mov rdi, r14
	mov rsi, rbx
	or r15d, eax
	mov rax, r12
	mov edx, r15d
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp rax
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size br_i31_montymul, . - br_i31_montymul
.endif

// Constant time conditional copy.
.ifndef FROM_C_br_ccopy
	.section .text.br_ccopy,"ax",@progbits
	.globl br_ccopy
	.type br_ccopy,@function
br_ccopy:
	test rcx, rcx
	je .L159f1d
	neg dil
	cmp rcx, 8
	jb .L159ee8
	lea r8, [rdx + rcx]
	lea rax, [rsi + rcx]
	cmp rsi, r8
	setb r8b
	cmp rdx, rax
	setb al
	test r8b, al
	je .L159f21
.L159ee8:
	mov r8, rcx
	mov r9, rsi
	mov r10, rdx
.L159ef1:
	xor eax, eax
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L159f00:
	movzx ecx, byte ptr [r9 + rax]
	movzx edx, byte ptr [r10 + rax]
	xor dl, cl
	and dl, dil
	xor dl, cl
	mov byte ptr [r9 + rax], dl
	inc rax
	cmp r8, rax
	jne .L159f00
.L159f1d:
	vzeroupper
	ret
.L159f21:
	cmp rcx, 128
	jae .L159f31
	xor eax, eax
	jmp .L159fc8
.L159f31:
	vmovd xmm0, edi
	mov rax, rcx
	xor r8d, r8d
	and rax, -128
	vpbroadcastb ymm0, xmm0
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L159f50:
	vpandn ymm1, ymm0, ymmword ptr [rsi + r8]
	vpand ymm2, ymm0, ymmword ptr [rdx + r8]
	vpand ymm3, ymm0, ymmword ptr [rdx + r8 + 32]
	vpand ymm4, ymm0, ymmword ptr [rdx + r8 + 64]
	vpand ymm5, ymm0, ymmword ptr [rdx + r8 + 96]
	vpor ymm1, ymm2, ymm1
	vpandn ymm2, ymm0, ymmword ptr [rsi + r8 + 32]
	vpor ymm2, ymm3, ymm2
	vpandn ymm3, ymm0, ymmword ptr [rsi + r8 + 64]
	vpor ymm3, ymm4, ymm3
	vpandn ymm4, ymm0, ymmword ptr [rsi + r8 + 96]
	vmovdqu ymmword ptr [rsi + r8], ymm1
	vmovdqu ymmword ptr [rsi + r8 + 32], ymm2
	vmovdqu ymmword ptr [rsi + r8 + 64], ymm3
	vpor ymm4, ymm5, ymm4
	vmovdqu ymmword ptr [rsi + r8 + 96], ymm4
	sub r8, -128
	cmp rax, r8
	jne .L159f50
	cmp rcx, rax
	je .L159f1d
	test cl, 120
	je .L15a022
.L159fc8:
	vmovd xmm0, edi
	mov r11, rcx
	mov r8d, ecx
	and r11, -8
	and r8d, 7
	lea r9, [rsi + r11]
	lea r10, [rdx + r11]
	vpbroadcastb xmm0, xmm0
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L159ff0:
	vmovq xmm1, qword ptr [rdx + rax]
	vmovq xmm2, qword ptr [rsi + rax]
	vpandn xmm2, xmm0, xmm2
	vpand xmm1, xmm1, xmm0
	vpor xmm1, xmm1, xmm2
	vmovq qword ptr [rsi + rax], xmm1
	add rax, 8
	cmp r11, rax
	jne .L159ff0
	cmp rcx, r11
	jne .L159ef1
	jmp .L159f1d
.L15a022:
	and ecx, 127
	add rsi, rax
	add rdx, rax
	jmp .L159ee8
	.size br_ccopy, . - br_ccopy
.endif

// Writes a big number as bytes.
.ifndef FROM_C_br_i31_encode
	.section .text.br_i31_encode,"ax",@progbits
	.globl br_i31_encode
	.type br_i31_encode,@function
br_i31_encode:
	push rbx
	mov ecx, dword ptr [rdx]
	mov rax, rsi
	add ecx, 31
	shr ecx, 5
	je .L15a0ce
	test rax, rax
	je .L15a0f4
	vmovd xmm0, dword ptr [rip + block_ab74d0]
	add rdi, rax
	mov esi, 1
	xor r8d, r8d
	xor r10d, r10d
	jmp .L15a081
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L15a070:
	mov r8d, 31
.L15a076:
	inc rsi
	mov r10d, r9d
	test rax, rax
	je .L15a0f4
.L15a081:
	mov r9d, 0
	cmp rsi, rcx
	ja .L15a090
	mov r9d, dword ptr [rdx + 4*rsi]
.L15a090:
	test r8d, r8d
	je .L15a070
	shlx ebx, r9d, r8d
	or ebx, r10d
	cmp rax, 4
	jb .L15a0da
	vmovd xmm1, ebx
	mov r10d, r8d
	dec r8d
	add rax, -4
	neg r10b
	shrx r9d, r9d, r10d
	vpbroadcastd xmm1, xmm1
	vpshufb xmm1, xmm1, xmm0
	vmovd dword ptr [rdi - 4], xmm1
	add rdi, -4
	jmp .L15a076
.L15a0ce:
	xor esi, esi
	mov rdx, rax
	pop rbx
	jmp qword ptr [rip + memset_ptr]
.L15a0da:
	cmp rax, 1
	je .L15a0f1
	cmp rax, 2
	je .L15a0ee
	mov eax, ebx
	shr eax, 16
	mov byte ptr [rdi - 3], al
.L15a0ee:
	mov byte ptr [rdi - 2], bh
.L15a0f1:
	mov byte ptr [rdi - 1], bl
.L15a0f4:
	pop rbx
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
	.size br_i31_encode, . - br_i31_encode
.endif

// MD5 compression of one block.
.ifndef FROM_C_br_md5_round
	.section .text.br_md5_round,"ax",@progbits
	.globl br_md5_round
	.type br_md5_round,@function
br_md5_round:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 200
	mov ebx, dword ptr [rsi + 8]
	mov r14d, dword ptr [rsi + 4]
	mov r15d, dword ptr [rsi + 12]
	mov rdx, rdi
	mov qword ptr [rbp - 240], rsi
	lea rdi, [rbp - 160]
	mov r12d, ebx
	andn eax, r14d, r15d
	and r12d, r14d
	or r12d, eax
	add r12d, dword ptr [rsi]
	mov esi, 16
	.byte 0x67,0xe8,0x24,0x0a,0x00,0x00
	mov eax, dword ptr [rbp - 160]
	mov esi, dword ptr [rbp - 156]
	mov ecx, r14d
	mov r9d, dword ptr [rbp - 136]
	mov qword ptr [rbp - 96], rax
	lea eax, [rax + r12 - 680876936]
	add r15d, esi
	mov qword ptr [rbp - 48], rsi
	mov r12d, dword ptr [rbp - 124]
	mov qword ptr [rbp - 224], r9
	rorx edx, eax, 25
	add edx, r14d
	andn eax, edx, ebx
	and ecx, edx
	mov esi, edx
	or ecx, eax
	mov qword ptr [rbp - 64], r12
	lea eax, [r15 + rcx - 389564586]
	rorx eax, eax, 20
	add eax, edx
	andn ecx, eax, r14d
	and esi, eax
	mov edi, eax
	or esi, ecx
	mov ecx, dword ptr [rbp - 152]
	add ebx, ecx
	mov qword ptr [rbp - 72], rcx
	lea ecx, [rbx + rsi + 606105819]
	mov ebx, dword ptr [rbp - 104]
	rorx esi, ecx, 15
	add esi, eax
	andn ecx, esi, edx
	and edi, esi
	mov r8d, esi
	or edi, ecx
	mov ecx, dword ptr [rbp - 148]
	mov qword ptr [rbp - 168], rbx
	add r14d, ecx
	mov qword ptr [rbp - 232], rcx
	lea ecx, [r14 + rdi - 1044525330]
	rorx ecx, ecx, 10
	add ecx, esi
	andn edi, ecx, eax
	and r8d, ecx
	or r8d, edi
	mov edi, dword ptr [rbp - 144]
	add r8d, edx
	lea edx, [rdi + r8 - 176418897]
	mov r15, rdi
	mov r8d, ecx
	rorx edi, edx, 25
	mov qword ptr [rbp - 208], r15
	add edi, ecx
	andn edx, edi, esi
	and r8d, edi
	add esi, r9d
	or r8d, edx
	mov edx, dword ptr [rbp - 140]
	add eax, edx
	mov qword ptr [rbp - 56], rdx
	lea eax, [rax + r8 + 1200080426]
	mov r8d, edi
	rorx edx, eax, 20
	add edx, edi
	andn eax, edx, ecx
	and r8d, edx
	or r8d, eax
	lea eax, [rsi + r8 - 1473231341]
	mov esi, edx
	rorx eax, eax, 15
	add eax, edx
	and esi, eax
	andn r8d, eax, edi
	or esi, r8d
	mov r8d, dword ptr [rbp - 132]
	add ecx, r8d
	mov qword ptr [rbp - 216], r8
	lea ecx, [rcx + rsi - 45705983]
	mov esi, eax
	rorx ecx, ecx, 10
	add ecx, eax
	andn r8d, ecx, edx
	and esi, ecx
	add edx, r12d
	or esi, r8d
	add esi, edi
	mov edi, dword ptr [rbp - 128]
	lea esi, [rdi + rsi + 1770035416]
	mov qword ptr [rbp - 80], rdi
	rorx r11d, esi, 25
	mov esi, ecx
	add r11d, ecx
	and esi, r11d
	andn edi, r11d, eax
	or esi, edi
	lea edx, [rdx + rsi - 1958414417]
	mov esi, r11d
	rorx edx, edx, 20
	add edx, r11d
	and esi, edx
	andn edi, edx, ecx
	or esi, edi
	mov edi, dword ptr [rbp - 120]
	add eax, edi
	mov r10, rdi
	mov qword ptr [rbp - 176], rdi
	lea eax, [rax + rsi - 42063]
	rorx esi, eax, 15
	mov eax, edx
	add esi, edx
	and eax, esi
	andn edi, esi, r11d
	or eax, edi
	mov edi, dword ptr [rbp - 116]
	add ecx, edi
	mov r14, rdi
	mov qword ptr [rbp - 88], rdi
	lea eax, [rcx + rax - 1990404162]
	rorx edi, eax, 10
	mov eax, esi
	add edi, esi
	and eax, edi
	andn ecx, edi, edx
	or eax, ecx
	mov ecx, dword ptr [rbp - 112]
	add eax, r11d
	lea eax, [rcx + rax + 1804603682]
	mov qword ptr [rbp - 192], rcx
	rorx r8d, eax, 25
	mov eax, edi
	add r8d, edi
	andn ecx, r8d, esi
	and eax, r8d
	add esi, ebx
	or eax, ecx
	mov ecx, dword ptr [rbp - 108]
	add edx, ecx
	mov r11, rcx
	lea eax, [rdx + rax - 40341101]
	mov qword ptr [rbp - 184], r11
	rorx ecx, eax, 20
	mov eax, r8d
	add ecx, r8d
	and eax, ecx
	andn edx, ecx, edi
	or eax, edx
	mov edx, ecx
	lea eax, [rsi + rax - 1502002290]
	rorx eax, eax, 15
	add eax, ecx
	and edx, eax
	andn esi, eax, r8d
	or edx, esi
	mov esi, dword ptr [rbp - 100]
	add edi, esi
	mov r13, rsi
	mov qword ptr [rbp - 200], rsi
	andn esi, ecx, eax
	lea edx, [rdi + rdx + 1236535329]
	rorx edi, edx, 10
	add edi, eax
	mov edx, edi
	and edx, ecx
	add ecx, r9d
	mov r9, qword ptr [rbp - 56]
	or esi, edx
	mov rdx, qword ptr [rbp - 48]
	add esi, r8d
	lea edx, [rdx + rsi - 165796510]
	andn esi, eax, edi
	rorx r8d, edx, 27
	add r8d, edi
	mov edx, r8d
	and edx, eax
	add eax, r14d
	mov r14, qword ptr [rbp - 80]
	or esi, edx
	lea ecx, [rcx + rsi - 1069501632]
	andn esi, edi, r8d
	rorx ecx, ecx, 23
	add ecx, r8d
	mov edx, ecx
	and edx, edi
	add edi, dword ptr [rbp - 96]
	or esi, edx
	lea eax, [rax + rsi + 643717713]
	andn esi, r8d, ecx
	rorx eax, eax, 18
	add eax, ecx
	mov edx, eax
	and edx, r8d
	or esi, edx
	lea edx, [rdi + rsi - 373897302]
	andn esi, ecx, eax
	rorx edi, edx, 12
	add edi, eax
	mov edx, edi
	and edx, ecx
	add ecx, r10d
	mov r10, r15
	mov r15, r11
	or esi, edx
	add esi, r8d
	lea edx, [r9 + rsi - 701558691]
	andn esi, eax, edi
	rorx r8d, edx, 27
	add r8d, edi
	mov edx, r8d
	and edx, eax
	add eax, r13d
	mov r13, qword ptr [rbp - 192]
	or esi, edx
	lea ecx, [rcx + rsi + 38016083]
	andn esi, edi, r8d
	rorx ecx, ecx, 23
	add ecx, r8d
	mov edx, ecx
	and edx, edi
	add edi, r10d
	or esi, edx
	lea eax, [rax + rsi - 660478335]
	andn esi, r8d, ecx
	rorx eax, eax, 18
	add eax, ecx
	mov edx, eax
	and edx, r8d
	or esi, edx
	lea edx, [rdi + rsi - 405537848]
	andn esi, ecx, eax
	rorx edi, edx, 12
	add edi, eax
	mov edx, edi
	and edx, ecx
	add ecx, ebx
	or esi, edx
	add esi, r8d
	lea edx, [r12 + rsi + 568446438]
	andn esi, eax, edi
	mov r12, qword ptr [rbp - 232]
	rorx r8d, edx, 27
	add r8d, edi
	mov edx, r8d
	and edx, eax
	add eax, r12d
	or esi, edx
	lea ecx, [rcx + rsi - 1019803690]
	andn esi, edi, r8d
	rorx ecx, ecx, 23
	add ecx, r8d
	mov edx, ecx
	and edx, edi
	add edi, r14d
	or esi, edx
	lea eax, [rax + rsi - 187363961]
	andn esi, r8d, ecx
	rorx eax, eax, 18
	add eax, ecx
	mov edx, eax
	and edx, r8d
	or esi, edx
	lea edx, [rdi + rsi + 1163531501]
	andn esi, ecx, eax
	rorx edi, edx, 12
	add edi, eax
	mov edx, edi
	and edx, ecx
	add ecx, dword ptr [rbp - 72]
	or esi, edx
	add esi, r8d
	lea edx, [r11 + rsi - 1444681467]
	andn esi, eax, edi
	mov r11, qword ptr [rbp - 216]
	rorx r8d, edx, 27
	add r8d, edi
	mov edx, r8d
	and edx, eax
	add eax, r11d
	or esi, edx
	lea ecx, [rcx + rsi - 51403784]
	andn esi, edi, r8d
	rorx ecx, ecx, 23
	add ecx, r8d
	mov edx, ecx
	and edx, edi
	add edi, r13d
	or esi, edx
	lea eax, [rax + rsi + 1735328473]
	andn esi, r8d, ecx
	rorx eax, eax, 18
	add eax, ecx
	mov edx, eax
	and edx, r8d
	or esi, edx
	lea edx, [rdi + rsi - 1926607734]
	rorx edi, edx, 12
	mov edx, eax
	add edi, eax
	add eax, dword ptr [rbp - 88]
	xor edx, edi
	mov esi, edx
	xor esi, ecx
	add ecx, r14d
	mov r14, qword ptr [rbp - 176]
	add esi, r8d
	lea esi, [r9 + rsi - 378558]
	mov r9, qword ptr [rbp - 96]
	rorx r8d, esi, 28
	add r8d, edi
	xor edx, r8d
	lea ecx, [rdx + rcx - 2022574463]
	mov edx, r8d
	rorx ecx, ecx, 21
	xor edx, edi
	add edi, ebx
	mov rbx, qword ptr [rbp - 224]
	add ecx, r8d
	xor edx, ecx
	lea eax, [rdx + rax + 1839030562]
	mov edx, ecx
	rorx eax, eax, 16
	xor edx, r8d
	add eax, ecx
	xor edx, eax
	lea edx, [rdx + rdi - 35309556]
	rorx edi, edx, 9
	mov edx, eax
	add edi, eax
	xor edx, edi
	mov esi, edx
	xor esi, ecx
	add ecx, r10d
	mov r10, r11
	mov r11, qword ptr [rbp - 200]
	add esi, r8d
	mov r8, qword ptr [rbp - 48]
	add eax, r10d
	lea esi, [r8 + rsi - 1530992060]
	rorx r8d, esi, 28
	add r8d, edi
	xor edx, r8d
	lea ecx, [rdx + rcx + 1272893353]
	mov edx, r8d
	rorx ecx, ecx, 21
	xor edx, edi
	add edi, r14d
	add ecx, r8d
	xor edx, ecx
	lea eax, [rdx + rax - 155497632]
	mov edx, ecx
	rorx eax, eax, 16
	xor edx, r8d
	add eax, ecx
	xor edx, eax
	mov esi, eax
	lea edx, [rdx + rdi - 1094730640]
	rorx edi, edx, 9
	add edi, eax
	add eax, r12d
	xor esi, edi
	mov edx, esi
	xor edx, ecx
	add ecx, r9d
	add edx, r8d
	lea edx, [r15 + rdx + 681279174]
	rorx edx, edx, 28
	add edx, edi
	xor esi, edx
	lea ecx, [rsi + rcx - 358537222]
	mov esi, edx
	rorx ecx, ecx, 21
	xor esi, edi
	add edi, ebx
	add ecx, edx
	xor esi, ecx
	lea eax, [rsi + rax - 722521979]
	rorx r8d, eax, 16
	mov eax, ecx
	add r8d, ecx
	xor eax, edx
	xor eax, r8d
	lea eax, [rax + rdi + 76029189]
	rorx edi, eax, 9
	mov eax, r8d
	add edi, r8d
	add r8d, r11d
	xor eax, edi
	mov esi, eax
	xor esi, ecx
	add ecx, r13d
	add esi, edx
	mov rdx, qword ptr [rbp - 64]
	lea edx, [rdx + rsi - 640364487]
	rorx esi, edx, 28
	add esi, edi
	xor eax, esi
	lea eax, [rax + rcx - 421815835]
	mov ecx, esi
	rorx eax, eax, 21
	xor ecx, edi
	add eax, esi
	xor ecx, eax
	lea ecx, [rcx + r8 + 530742520]
	mov r8, qword ptr [rbp - 72]
	rorx edx, ecx, 16
	mov ecx, eax
	add edx, eax
	xor ecx, esi
	xor ecx, edx
	add edi, r8d
	lea ecx, [rcx + rdi - 995338651]
	mov rdi, r10
	mov r10, qword ptr [rbp - 88]
	rorx ecx, ecx, 9
	add edi, eax
	not eax
	add ecx, edx
	or eax, ecx
	xor eax, edx
	add eax, esi
	mov rsi, qword ptr [rbp - 56]
	lea eax, [r9 + rax - 198630844]
	mov r9, qword ptr [rbp - 168]
	rorx eax, eax, 26
	add eax, ecx
	add esi, ecx
	add r9d, edx
	not edx
	or edx, eax
	xor edx, ecx
	not ecx
	lea edx, [rdx + rdi + 1126891415]
	rorx edx, edx, 22
	add edx, eax
	or ecx, edx
	xor ecx, eax
	lea ecx, [rcx + r9 - 1416354905]
	rorx edi, ecx, 17
	mov ecx, eax
	add edi, edx
	not ecx
	or ecx, edi
	add r14d, edi
	xor ecx, edx
	lea ecx, [rcx + rsi - 57434055]
	mov rsi, r12
	rorx ecx, ecx, 11
	add esi, edx
	not edx
	add ecx, edi
	or edx, ecx
	xor edx, edi
	not edi
	add edx, eax
	lea eax, [r13 + rdx + 1700485571]
	rorx eax, eax, 26
	add eax, ecx
	or edi, eax
	xor edi, ecx
	lea edx, [rdi + rsi - 1894986606]
	mov rsi, qword ptr [rbp - 48]
	rorx edx, edx, 22
	add edx, eax
	add r11d, edx
	add esi, ecx
	not ecx
	or ecx, edx
	xor ecx, eax
	lea ecx, [rcx + r14 - 1051523]
	rorx edi, ecx, 17
	mov ecx, eax
	add edi, edx
	not ecx
	or ecx, edi
	add ebx, edi
	xor ecx, edx
	not edx
	lea ecx, [rcx + rsi - 2054922799]
	rorx ecx, ecx, 11
	add ecx, edi
	or edx, ecx
	xor edx, edi
	not edi
	add edx, eax
	mov rax, qword ptr [rbp - 80]
	lea eax, [rax + rdx + 1873313359]
	rorx eax, eax, 26
	add eax, ecx
	or edi, eax
	mov esi, eax
	xor edi, ecx
	not esi
	lea edx, [rdi + r11 - 30611744]
	mov rdi, qword ptr [rbp - 184]
	rorx edx, edx, 22
	add edx, eax
	add r10d, edx
	add edi, ecx
	not ecx
	or ecx, edx
	xor ecx, eax
	lea ecx, [rcx + rbx - 1560198380]
	rorx ecx, ecx, 17
	add ecx, edx
	or esi, ecx
	xor esi, edx
	not edx
	lea esi, [rsi + rdi + 1309151649]
	mov rdi, r8
	mov r8, qword ptr [rbp - 64]
	rorx esi, esi, 11
	add edi, ecx
	add esi, ecx
	or edx, esi
	xor edx, ecx
	not ecx
	add r8d, esi
	add edx, eax
	mov rax, qword ptr [rbp - 208]
	lea eax, [rax + rdx - 145523070]
	mov edx, esi
	rorx eax, eax, 26
	not edx
	add eax, esi
	or ecx, eax
	vmovd xmm0, eax
	xor ecx, esi
	lea ecx, [rcx + r10 - 1120210379]
	rorx ecx, ecx, 22
	add ecx, eax
	or edx, ecx
	xor edx, eax
	not eax
	lea edx, [rdx + rdi + 718787259]
	rorx edx, edx, 17
	add edx, ecx
	or eax, edx
	xor eax, ecx
	lea eax, [rax + r8 - 343485551]
	rorx eax, eax, 11
	add eax, edx
	vpinsrd xmm0, xmm0, eax, 1
	vpinsrd xmm0, xmm0, edx, 2
	vpinsrd xmm0, xmm0, ecx, 3
	mov rcx, qword ptr [rbp - 240]
	vpaddd xmm0, xmm0, xmmword ptr [rcx]
	vmovdqu xmmword ptr [rcx], xmm0
	add rsp, 200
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
	.size br_md5_round, . - br_md5_round
.endif

// Starts an MD5 hash.
.ifndef FROM_C_br_md5_init
	.section .text.br_md5_init,"ax",@progbits
	.globl br_md5_init
	.type br_md5_init,@function
br_md5_init:
	lea rcx, [rip + online_crypto_data_349ca50]
	lea rax, [rip + online_crypto_data_a3aa50]
	vmovaps xmm0, xmmword ptr [rcx]
	mov qword ptr [rdi], rax
	vmovups xmmword ptr [rdi + 80], xmm0
	mov qword ptr [rdi + 72], 0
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
	.size br_md5_init, . - br_md5_init
.endif

// Feeds data into MD5.
.ifndef FROM_C_br_md5_update
	.section .text.br_md5_update,"ax",@progbits
	.globl br_md5_update
	.type br_md5_update,@function
br_md5_update:
	test rdx, rdx
	je .L15aa39
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov r12, qword ptr [rdi + 72]
	mov rbx, rdx
	mov r14, rsi
	mov r15, rdi
	and r12d, 63
	jmp .L15a9e8
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L15a9e0:
	add r14, r13
	sub rbx, r13
	je .L15aa2b
.L15a9e8:
	mov r13d, 64
	lea rax, [r15 + 8]
	mov rsi, r14
	sub r13, r12
	lea rdi, [rax + r12]
	cmp r13, rbx
	cmovae r13, rbx
	mov rdx, r13
	call qword ptr [rip + memcpy_ptr]
	add qword ptr [r15 + 72], r13
	add r12, r13
	cmp r12, 64
	jne .L15a9e0
	lea rdi, [r15 + 8]
	lea rsi, [r15 + 80]
	call br_md5_round
	xor r12d, r12d
	jmp .L15a9e0
.L15aa2b:
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
.L15aa39:
	ret
	int3
	int3
	int3
	int3
	int3
	int3
	.size br_md5_update, . - br_md5_update
.endif

// Writes the MD5 digest.
.ifndef FROM_C_br_md5_out
	.section .text.br_md5_out,"ax",@progbits
	.globl br_md5_out
	.type br_md5_out,@function
br_md5_out:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 80
	mov r12, qword ptr [rdi + 72]
	mov rbx, rsi
	mov r14, rdi
	lea rsi, [rdi + 8]
	lea rdi, [rbp - 112]
	mov r15d, r12d
	and r15d, 63
	mov rdx, r15
	call qword ptr [rip + memcpy_ptr]
	vmovups xmm0, xmmword ptr [r14 + 80]
	lea rdi, [rbp + r15 - 111]
	mov byte ptr [rbp + r15 - 112], -128
	vmovaps xmmword ptr [rbp - 48], xmm0
	cmp r15, 56
	jb .L15aabd
	xor r15, 63
	xor esi, esi
	mov rdx, r15
	call qword ptr [rip + memset_ptr]
	lea rdi, [rbp - 112]
	lea rsi, [rbp - 48]
	call br_md5_round
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [rbp - 88], ymm0
	vmovups ymmword ptr [rbp - 112], ymm0
	mov r12, qword ptr [r14 + 72]
	jmp .L15aacd
.L15aabd:
	mov edx, 55
	xor esi, esi
	sub rdx, r15
	call qword ptr [rip + memset_ptr]
.L15aacd:
	lea r14, [rbp - 48]
	shl r12, 3
	lea rdi, [rbp - 112]
	mov rsi, r14
	mov qword ptr [rbp - 56], r12
	vzeroupper
	call br_md5_round
	mov edx, 4
	mov rdi, rbx
	mov rsi, r14
	.byte 0x67,0xe8,0x77,0x01,0x00,0x00
	add rsp, 80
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
	int3
	int3
	.size br_md5_out, . - br_md5_out
.endif

// Saves the MD5 state.
.ifndef FROM_C_br_md5_state
	.section .text.br_md5_state,"ax",@progbits
	.globl br_md5_state
	.type br_md5_state,@function
br_md5_state:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rax, rsi
	mov rbx, rdi
	lea rsi, [rdi + 80]
	mov edx, 4
	mov rdi, rax
	.byte 0x67,0xe8,0x42,0x01,0x00,0x00
	mov rax, qword ptr [rbx + 72]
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
	.size br_md5_state, . - br_md5_state
.endif

// Restores the MD5 state.
.ifndef FROM_C_br_md5_set_state
	.section .text.br_md5_set_state,"ax",@progbits
	.globl br_md5_set_state
	.type br_md5_set_state,@function
br_md5_set_state:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov rbx, rdx
	mov rdx, rsi
	mov r14, rdi
	add rdi, 80
	mov esi, 4
	.byte 0x67,0xe8,0x11,0x00,0x00,0x00
	mov qword ptr [r14 + 72], rbx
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
	.size br_md5_set_state, . - br_md5_set_state
.endif

// Reads little endian words.
.ifndef FROM_C_br_range_dec32le
	.section .text.br_range_dec32le,"ax",@progbits
	.globl br_range_dec32le
	.type br_range_dec32le,@function
br_range_dec32le:
	test rsi, rsi
	je .L15ac4f
	cmp rsi, 4
	mov rcx, rdi
	setb al
	sub rcx, rdx
	cmp rcx, 128
	setb cl
	or cl, al
	je .L15aba2
	mov rcx, rdx
	mov r8, rdi
.L15ab9a:
	mov r9, rsi
	jmp .L15ac38
.L15aba2:
	cmp rsi, 32
	jae .L15abac
	xor eax, eax
	jmp .L15ac02
.L15abac:
	mov rax, rsi
	xor ecx, ecx
	and rax, -32
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L15abc0:
	vmovups ymm0, ymmword ptr [rdx + 4*rcx]
	vmovups ymm1, ymmword ptr [rdx + 4*rcx + 32]
	vmovups ymm2, ymmword ptr [rdx + 4*rcx + 64]
	vmovups ymm3, ymmword ptr [rdx + 4*rcx + 96]
	vmovups ymmword ptr [rdi + 4*rcx], ymm0
	vmovups ymmword ptr [rdi + 4*rcx + 32], ymm1
	vmovups ymmword ptr [rdi + 4*rcx + 64], ymm2
	vmovups ymmword ptr [rdi + 4*rcx + 96], ymm3
	add rcx, 32
	cmp rax, rcx
	jne .L15abc0
	cmp rsi, rax
	je .L15ac4f
	test sil, 28
	je .L15ac53
.L15ac02:
	mov r10, rsi
	mov r9d, esi
	and r10, -4
	and r9d, 3
	lea rcx, [rdx + 4*r10]
	lea r8, [rdi + 4*r10]
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L15ac20:
	vmovups xmm0, xmmword ptr [rdx + 4*rax]
	vmovups xmmword ptr [rdi + 4*rax], xmm0
	add rax, 4
	cmp r10, rax
	jne .L15ac20
	cmp rsi, r10
	je .L15ac4f
.L15ac38:
	xor eax, eax
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L15ac40:
	mov edx, dword ptr [rcx + 4*rax]
	mov dword ptr [r8 + 4*rax], edx
	inc rax
	cmp r9, rax
	jne .L15ac40
.L15ac4f:
	vzeroupper
	ret
.L15ac53:
	lea rcx, [rdx + 4*rax]
	lea r8, [rdi + 4*rax]
	and esi, 31
	jmp .L15ab9a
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
	.size br_range_dec32le, . - br_range_dec32le
.endif

// Writes little endian words.
.ifndef FROM_C_br_range_enc32le
	.section .text.br_range_enc32le,"ax",@progbits
	.globl br_range_enc32le
	.type br_range_enc32le,@function
br_range_enc32le:
	test rdx, rdx
	je .L15ad4f
	cmp rdx, 4
	mov rcx, rdi
	setb al
	sub rcx, rsi
	cmp rcx, 128
	setb cl
	or cl, al
	je .L15aca2
	mov rcx, rdi
	mov r8, rdx
	mov r9, rsi
	jmp .L15ad38
.L15aca2:
	cmp rdx, 32
	jae .L15acac
	xor eax, eax
	jmp .L15ad01
.L15acac:
	mov rax, rdx
	xor ecx, ecx
	and rax, -32
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L15acc0:
	vmovups ymm0, ymmword ptr [rsi + 4*rcx]
	vmovups ymm1, ymmword ptr [rsi + 4*rcx + 32]
	vmovups ymm2, ymmword ptr [rsi + 4*rcx + 64]
	vmovups ymm3, ymmword ptr [rsi + 4*rcx + 96]
	vmovups ymmword ptr [rdi + 4*rcx], ymm0
	vmovups ymmword ptr [rdi + 4*rcx + 32], ymm1
	vmovups ymmword ptr [rdi + 4*rcx + 64], ymm2
	vmovups ymmword ptr [rdi + 4*rcx + 96], ymm3
	add rcx, 32
	cmp rax, rcx
	jne .L15acc0
	cmp rdx, rax
	je .L15ad4f
	test dl, 28
	je .L15ad53
.L15ad01:
	mov r10, rdx
	mov r8d, edx
	and r10, -4
	and r8d, 3
	lea rcx, [rdi + 4*r10]
	lea r9, [rsi + 4*r10]
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L15ad20:
	vmovups xmm0, xmmword ptr [rsi + 4*rax]
	vmovups xmmword ptr [rdi + 4*rax], xmm0
	add rax, 4
	cmp r10, rax
	jne .L15ad20
	cmp rdx, r10
	je .L15ad4f
.L15ad38:
	xor eax, eax
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L15ad40:
	mov edx, dword ptr [r9 + 4*rax]
	mov dword ptr [rcx + 4*rax], edx
	inc rax
	cmp r8, rax
	jne .L15ad40
.L15ad4f:
	vzeroupper
	ret
.L15ad53:
	and edx, 31
	lea rcx, [rdi + 4*rax]
	lea r9, [rsi + 4*rax]
	mov r8, rdx
	jmp .L15ad38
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
	.size br_range_enc32le, . - br_range_enc32le
.endif

// SHA-1 compression of one block.
.ifndef FROM_C_br_sha1_round
	.section .text.br_sha1_round,"ax",@progbits
	.globl br_sha1_round
	.type br_sha1_round,@function
br_sha1_round:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 328
	mov r13d, dword ptr [rsi]
	mov r12d, dword ptr [rsi + 4]
	mov r14d, dword ptr [rsi + 8]
	mov r15d, dword ptr [rsi + 12]
	mov ebx, dword ptr [rsi + 16]
	mov rdx, rdi
	mov qword ptr [rbp - 48], rsi
	lea rdi, [rbp - 368]
	mov esi, 16
	.byte 0x67,0xe8,0x51,0xd1,0xff,0xff
	xor eax, eax
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L15adc0:
	mov ecx, dword ptr [rbp + 4*rax - 336]
	xor ecx, dword ptr [rbp + 4*rax - 316]
	xor ecx, dword ptr [rbp + 4*rax - 360]
	xor ecx, dword ptr [rbp + 4*rax - 368]
	rorx ecx, ecx, 31
	mov dword ptr [rbp + 4*rax - 304], ecx
	inc rax
	cmp rax, 64
	jne .L15adc0
	mov rax, -5
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L15ae00:
	mov esi, r14d
	rorx ecx, r13d, 27
	andn edx, r12d, r15d
	and esi, r12d
	add ecx, ebx
	or esi, edx
	add esi, ecx
	mov ecx, dword ptr [rbp + 4*rax - 348]
	lea r8d, [rcx + rsi + 1518500249]
	rorx ecx, r12d, 2
	andn esi, r13d, r14d
	add r14d, dword ptr [rbp + 4*rax - 340]
	mov edi, ecx
	rorx edx, r8d, 27
	andn r9d, r8d, ecx
	add ecx, dword ptr [rbp + 4*rax - 336]
	rorx ebx, r8d, 2
	and edi, r13d
	mov r11d, ebx
	or edi, esi
	add edi, r15d
	add edi, dword ptr [rbp + 4*rax - 344]
	lea esi, [rdx + rdi + 1518500249]
	rorx edx, r13d, 2
	mov r10d, edx
	rorx edi, esi, 27
	and r11d, esi
	rorx r15d, esi, 2
	and r10d, r8d
	or r10d, r9d
	andn r9d, esi, edx
	add edx, dword ptr [rbp + 4*rax - 332]
	add rax, 5
	add r14d, r10d
	or r11d, r9d
	mov r9d, r15d
	lea edi, [rdi + r14 + 1518500249]
	add ecx, r11d
	rorx r8d, edi, 27
	andn esi, edi, ebx
	and r9d, edi
	rorx r14d, edi, 2
	lea r12d, [r8 + rcx + 1518500249]
	or r9d, esi
	rorx ecx, r12d, 27
	add edx, r9d
	lea r13d, [rcx + rdx + 1518500249]
	cmp rax, 15
	jb .L15ae00
	mov eax, 15
	nop dword ptr [rax]
.L15aef0:
	mov edx, r14d
	rorx ecx, r13d, 27
	xor edx, r12d
	add ecx, ebx
	xor edx, r15d
	add edx, ecx
	mov ecx, dword ptr [rbp + 4*rax - 348]
	lea esi, [rcx + rdx + 1859775393]
	mov edx, r14d
	rorx ecx, r12d, 2
	add r14d, dword ptr [rbp + 4*rax - 340]
	xor edx, r13d
	rorx edi, esi, 27
	rorx ebx, esi, 2
	xor edx, ecx
	add edx, r15d
	add edx, dword ptr [rbp + 4*rax - 344]
	lea edi, [rdi + rdx + 1859775393]
	rorx edx, r13d, 2
	mov r9d, edx
	rorx r8d, edi, 27
	rorx r15d, edi, 2
	xor r9d, ecx
	add ecx, dword ptr [rbp + 4*rax - 336]
	xor r9d, esi
	add r14d, r9d
	mov r9d, ebx
	xor r9d, edx
	add edx, dword ptr [rbp + 4*rax - 332]
	lea r8d, [r8 + r14 + 1859775393]
	add rax, 5
	xor r9d, edi
	mov edi, r15d
	rorx esi, r8d, 27
	rorx r14d, r8d, 2
	xor edi, ebx
	add ecx, r9d
	lea r12d, [rsi + rcx + 1859775393]
	xor edi, r8d
	rorx ecx, r12d, 27
	add edx, edi
	lea r13d, [rcx + rdx + 1859775393]
	cmp rax, 35
	jb .L15aef0
	mov eax, 35
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L15afd0:
	rorx ecx, r12d, 2
	mov edi, r14d
	mov esi, r14d
	rorx edx, r13d, 27
	or edi, ecx
	and esi, ecx
	add edx, ebx
	and edi, r13d
	or edi, esi
	mov esi, r15d
	or esi, r14d
	add edi, r15d
	and r15d, r14d
	add edi, dword ptr [rbp + 4*rax - 344]
	add r14d, dword ptr [rbp + 4*rax - 340]
	and esi, r12d
	or esi, r15d
	add esi, edx
	mov edx, dword ptr [rbp + 4*rax - 348]
	lea r8d, [rdx + rsi - 1894007588]
	rorx edx, r8d, 27
	rorx ebx, r8d, 2
	lea esi, [rdx + rdi - 1894007588]
	rorx edx, r13d, 2
	mov r11d, ebx
	mov r10d, edx
	mov r9d, edx
	or r11d, edx
	rorx r15d, esi, 2
	rorx edi, esi, 27
	or r10d, ecx
	and r9d, ecx
	add ecx, dword ptr [rbp + 4*rax - 336]
	and r11d, esi
	mov esi, r15d
	and r10d, r8d
	and esi, ebx
	or r10d, r9d
	mov r9d, ebx
	and r9d, edx
	add edx, dword ptr [rbp + 4*rax - 332]
	add r14d, r10d
	add rax, 5
	or r11d, r9d
	mov r9d, r15d
	lea edi, [rdi + r14 - 1894007588]
	or r9d, ebx
	rorx r8d, edi, 27
	add ecx, r11d
	rorx r14d, edi, 2
	and r9d, edi
	lea r12d, [r8 + rcx - 1894007588]
	or r9d, esi
	rorx ecx, r12d, 27
	add edx, r9d
	lea r13d, [rcx + rdx - 1894007588]
	cmp rax, 55
	jb .L15afd0
	mov eax, 55
	nop dword ptr [rax]
.L15b0d0:
	mov edx, r14d
	rorx ecx, r13d, 27
	xor edx, r12d
	add ecx, ebx
	xor edx, r15d
	add edx, ecx
	mov ecx, dword ptr [rbp + 4*rax - 348]
	lea esi, [rcx + rdx - 899497514]
	mov edx, r14d
	rorx ecx, r12d, 2
	add r14d, dword ptr [rbp + 4*rax - 340]
	xor edx, r13d
	rorx edi, esi, 27
	rorx ebx, esi, 2
	xor edx, ecx
	add edx, r15d
	add edx, dword ptr [rbp + 4*rax - 344]
	lea edi, [rdi + rdx - 899497514]
	rorx edx, r13d, 2
	mov r9d, edx
	rorx r8d, edi, 27
	rorx r15d, edi, 2
	xor r9d, ecx
	add ecx, dword ptr [rbp + 4*rax - 336]
	xor r9d, esi
	add r14d, r9d
	mov r9d, ebx
	xor r9d, edx
	add edx, dword ptr [rbp + 4*rax - 332]
	lea r8d, [r8 + r14 - 899497514]
	add rax, 5
	xor r9d, edi
	mov edi, r15d
	rorx esi, r8d, 27
	rorx r14d, r8d, 2
	xor edi, ebx
	add ecx, r9d
	lea r12d, [rsi + rcx - 899497514]
	xor edi, r8d
	rorx ecx, r12d, 27
	add edx, edi
	lea r13d, [rcx + rdx - 899497514]
	cmp rax, 75
	jb .L15b0d0
	vmovd xmm0, r13d
	mov rax, qword ptr [rbp - 48]
	vpinsrd xmm0, xmm0, r12d, 1
	vpinsrd xmm0, xmm0, r14d, 2
	vpinsrd xmm0, xmm0, r15d, 3
	vpaddd xmm0, xmm0, xmmword ptr [rax]
	vmovdqu xmmword ptr [rax], xmm0
	add dword ptr [rax + 16], ebx
	add rsp, 328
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
	.size br_sha1_round, . - br_sha1_round
.endif

// Starts a SHA-1 hash.
.ifndef FROM_C_br_sha1_init
	.section .text.br_sha1_init,"ax",@progbits
	.globl br_sha1_init
	.type br_sha1_init,@function
br_sha1_init:
	lea rcx, [rip + online_crypto_data_349ca60]
	lea rax, [rip + online_crypto_data_a3aa88]
	vmovaps xmm0, xmmword ptr [rcx]
	mov qword ptr [rdi], rax
	mov dword ptr [rdi + 96], 3285377520
	vmovups xmmword ptr [rdi + 80], xmm0
	mov qword ptr [rdi + 72], 0
	ret
	int3
	int3
	int3
	int3
	int3
	int3
	.size br_sha1_init, . - br_sha1_init
.endif

// Feeds data into SHA-1.
.ifndef FROM_C_br_sha1_update
	.section .text.br_sha1_update,"ax",@progbits
	.globl br_sha1_update
	.type br_sha1_update,@function
br_sha1_update:
	test rdx, rdx
	je .L15b299
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov r12, qword ptr [rdi + 72]
	mov rbx, rdx
	mov r14, rsi
	mov r15, rdi
	and r12d, 63
	jmp .L15b248
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L15b240:
	add r14, r13
	sub rbx, r13
	je .L15b28b
.L15b248:
	mov r13d, 64
	lea rax, [r15 + 8]
	mov rsi, r14
	sub r13, r12
	lea rdi, [rax + r12]
	cmp r13, rbx
	cmovae r13, rbx
	mov rdx, r13
	call qword ptr [rip + memcpy_ptr]
	add qword ptr [r15 + 72], r13
	add r12, r13
	cmp r12, 64
	jne .L15b240
	lea rdi, [r15 + 8]
	lea rsi, [r15 + 80]
	call br_sha1_round
	xor r12d, r12d
	jmp .L15b240
.L15b28b:
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
.L15b299:
	ret
	int3
	int3
	int3
	int3
	int3
	int3
	.size br_sha1_update, . - br_sha1_update
.endif

// Writes the SHA-1 digest.
.ifndef FROM_C_br_sha1_out
	.section .text.br_sha1_out,"ax",@progbits
	.globl br_sha1_out
	.type br_sha1_out,@function
br_sha1_out:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 96
	mov r12, qword ptr [rdi + 72]
	mov rbx, rsi
	mov r14, rdi
	lea rsi, [rdi + 8]
	lea rdi, [rbp - 128]
	mov r15d, r12d
	and r15d, 63
	mov rdx, r15
	call qword ptr [rip + memcpy_ptr]
	vmovups xmm0, xmmword ptr [r14 + 80]
	lea rdi, [rbp + r15 - 127]
	vmovaps xmmword ptr [rbp - 64], xmm0
	mov eax, dword ptr [r14 + 96]
	mov byte ptr [rbp + r15 - 128], -128
	mov dword ptr [rbp - 48], eax
	cmp r15, 56
	jb .L15b324
	xor r15, 63
	xor esi, esi
	mov rdx, r15
	call qword ptr [rip + memset_ptr]
	lea rdi, [rbp - 128]
	lea rsi, [rbp - 64]
	call br_sha1_round
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [rbp - 104], ymm0
	vmovups ymmword ptr [rbp - 128], ymm0
	mov r12, qword ptr [r14 + 72]
	jmp .L15b334
.L15b324:
	mov edx, 55
	xor esi, esi
	sub rdx, r15
	call qword ptr [rip + memset_ptr]
.L15b334:
	lea r14, [rbp - 64]
	shl r12, 3
	lea rdi, [rbp - 128]
	mov rsi, r14
	movbe qword ptr [rbp - 72], r12
	vzeroupper
	call br_sha1_round
	mov edx, 5
	mov rdi, rbx
	mov rsi, r14
	.byte 0x67,0xe8,0xae,0xcc,0xff,0xff
	add rsp, 96
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	int3
	.size br_sha1_out, . - br_sha1_out
.endif

// Saves the SHA-1 state.
.ifndef FROM_C_br_sha1_state
	.section .text.br_sha1_state,"ax",@progbits
	.globl br_sha1_state
	.type br_sha1_state,@function
br_sha1_state:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rax, rsi
	mov rbx, rdi
	lea rsi, [rdi + 80]
	mov edx, 5
	mov rdi, rax
	.byte 0x67,0xe8,0x82,0xcc,0xff,0xff
	mov rax, qword ptr [rbx + 72]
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
	.size br_sha1_state, . - br_sha1_state
.endif

// Restores the SHA-1 state.
.ifndef FROM_C_br_sha1_set_state
	.section .text.br_sha1_set_state,"ax",@progbits
	.globl br_sha1_set_state
	.type br_sha1_set_state,@function
br_sha1_set_state:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov rbx, rdx
	mov rdx, rsi
	mov r14, rdi
	add rdi, 80
	mov esi, 5
	.byte 0x67,0xe8,0x41,0xcb,0xff,0xff
	mov qword ptr [r14 + 72], rbx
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
	.size br_sha1_set_state, . - br_sha1_set_state
.endif

// Starts a SHA-384 hash.
.ifndef FROM_C_br_sha384_init
	.section .text.br_sha384_init,"ax",@progbits
	.globl br_sha384_init
	.type br_sha384_init,@function
br_sha384_init:
	vmovups ymm0, ymmword ptr [rip + online_crypto_block_349ca80]
	vmovups ymm1, ymmword ptr [rip + online_crypto_block_349caa0]
	lea rax, [rip + online_crypto_data_a3aac0]
	mov qword ptr [rdi], rax
	vmovups ymmword ptr [rdi + 144], ymm0
	vmovups ymmword ptr [rdi + 176], ymm1
	mov qword ptr [rdi + 136], 0
	vzeroupper
	ret
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size br_sha384_init, . - br_sha384_init
.endif

// Feeds data into SHA-384 or SHA-512.
.ifndef FROM_C_br_sha384_update
	.section .text.br_sha384_update,"ax",@progbits
	.globl br_sha384_update
	.type br_sha384_update,@function
br_sha384_update:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov r15, qword ptr [rdi + 136]
	lea rax, [r15 + rdx]
	mov qword ptr [rdi + 136], rax
	test rdx, rdx
	je .L15b4a5
	mov rcx, rdi
	mov rbx, rdx
	mov r14, rsi
	and r15d, 127
	lea r12, [rdi + 8]
	add rcx, 144
	mov qword ptr [rbp - 48], rcx
	jmp .L15b468
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L15b460:
	add r14, r13
	sub rbx, r13
	je .L15b4a5
.L15b468:
	mov r13d, 128
	lea rdi, [r12 + r15]
	mov rsi, r14
	sub r13, r15
	cmp r13, rbx
	cmovae r13, rbx
	mov rdx, r13
	call qword ptr [rip + memcpy_ptr]
	add r15, r13
	cmp r15, 128
	jne .L15b460
	mov rsi, qword ptr [rbp - 48]
	mov rdi, r12
	call br_sha2big_round
	xor r15d, r15d
	jmp .L15b460
.L15b4a5:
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
	.size br_sha384_update, . - br_sha384_update
.endif

// Writes the SHA-384 digest.
.ifndef FROM_C_br_sha384_out
	.section .text.br_sha384_out,"ax",@progbits
	.globl br_sha384_out
	.type br_sha384_out,@function
br_sha384_out:
	mov edx, 6
	.byte 0xe9,0x06,0x00,0x00,0x00
	int3
	int3
	int3
	int3
	int3
	int3
	.size br_sha384_out, . - br_sha384_out
.endif

// Pads and writes a long SHA-2 digest.
.ifndef FROM_C_sha2big_out
	.section .text.sha2big_out,"ax",@progbits
	.globl sha2big_out
	.type sha2big_out,@function
sha2big_out:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 200
	mov r13, qword ptr [rdi + 136]
	mov rbx, rsi
	mov r14d, edx
	mov r15, rdi
	lea rsi, [rdi + 8]
	lea rdi, [rbp - 176]
	mov r12d, r13d
	and r12d, 127
	mov rdx, r12
	call qword ptr [rip + memcpy_ptr]
	vmovups ymm0, ymmword ptr [r15 + 144]
	vmovups ymm1, ymmword ptr [r15 + 176]
	lea rdi, [rbp + r12 - 175]
	mov byte ptr [rbp + r12 - 176], -128
	vmovups ymmword ptr [rbp - 240], ymm0
	vmovups ymmword ptr [rbp - 208], ymm1
	cmp r12, 112
	jb .L15b594
	xor r12, 127
	xor esi, esi
	mov rdx, r12
	vzeroupper
	call qword ptr [rip + memset_ptr]
	lea rdi, [rbp - 176]
	lea rsi, [rbp - 240]
	call br_sha2big_round
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [rbp - 96], ymm0
	vmovups ymmword ptr [rbp - 112], ymm0
	vmovups ymmword ptr [rbp - 144], ymm0
	vmovups ymmword ptr [rbp - 176], ymm0
	mov r13, qword ptr [r15 + 136]
	jmp .L15b5a7
.L15b594:
	mov edx, 111
	xor esi, esi
	sub rdx, r12
	vzeroupper
	call qword ptr [rip + memset_ptr]
.L15b5a7:
	mov rax, r13
	mov rdx, r13
	mov dword ptr [rbp - 61], 0
	mov dword ptr [rbp - 64], 0
	mov rcx, r13
	lea r15, [rbp - 240]
	lea rdi, [rbp - 176]
	shr rax, 61
	shr rdx, 53
	shr rcx, 29
	mov rsi, r15
	mov byte ptr [rbp - 57], al
	mov byte ptr [rbp - 56], dl
	mov rdx, r13
	lea eax, [8*r13]
	shr rdx, 45
	mov byte ptr [rbp - 55], dl
	mov rdx, r13
	shr rdx, 37
	mov byte ptr [rbp - 54], dl
	mov byte ptr [rbp - 53], cl
	mov ecx, r13d
	shr ecx, 21
	mov byte ptr [rbp - 52], cl
	mov ecx, r13d
	shr r13d, 5
	shr ecx, 13
	mov byte ptr [rbp - 51], cl
	mov byte ptr [rbp - 50], r13b
	mov byte ptr [rbp - 49], al
	vzeroupper
	call br_sha2big_round
	mov edx, r14d
	mov rdi, rbx
	mov rsi, r15
	.byte 0x67,0xe8,0x8c,0x05,0x00,0x00
	add rsp, 200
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
	.size sha2big_out, . - sha2big_out
.endif

// Saves the SHA-384 state.
.ifndef FROM_C_br_sha384_state
	.section .text.br_sha384_state,"ax",@progbits
	.globl br_sha384_state
	.type br_sha384_state,@function
br_sha384_state:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rax, rsi
	mov rbx, rdi
	lea rsi, [rdi + 144]
	mov edx, 8
	mov rdi, rax
	.byte 0x67,0xe8,0x4f,0x05,0x00,0x00
	mov rax, qword ptr [rbx + 136]
	add rsp, 8
	pop rbx
	pop rbp
	ret
	int3
	.size br_sha384_state, . - br_sha384_state
.endif

// Restores the SHA-384 state.
.ifndef FROM_C_br_sha384_set_state
	.section .text.br_sha384_set_state,"ax",@progbits
	.globl br_sha384_set_state
	.type br_sha384_set_state,@function
br_sha384_set_state:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov rbx, rdx
	mov rdx, rsi
	mov r14, rdi
	add rdi, 144
	mov esi, 8
	.byte 0x67,0xe8,0x4e,0x05,0x00,0x00
	mov qword ptr [r14 + 136], rbx
	pop rbx
	pop r14
	pop rbp
	ret
	int3
	int3
	.size br_sha384_set_state, . - br_sha384_set_state
.endif

// Starts a SHA-512 hash.
.ifndef FROM_C_br_sha512_init
	.section .text.br_sha512_init,"ax",@progbits
	.globl br_sha512_init
	.type br_sha512_init,@function
br_sha512_init:
	vmovups ymm0, ymmword ptr [rip + online_crypto_block_349cac0]
	vmovups ymm1, ymmword ptr [rip + online_crypto_block_349cae0]
	lea rax, [rip + online_crypto_data_a3aaf8]
	mov qword ptr [rdi], rax
	vmovups ymmword ptr [rdi + 144], ymm0
	vmovups ymmword ptr [rdi + 176], ymm1
	mov qword ptr [rdi + 136], 0
	vzeroupper
	ret
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size br_sha512_init, . - br_sha512_init
.endif

// Writes the SHA-512 digest.
.ifndef FROM_C_br_sha512_out
	.section .text.br_sha512_out,"ax",@progbits
	.globl br_sha512_out
	.type br_sha512_out,@function
br_sha512_out:
	mov edx, 8
	jmp sha2big_out
	int3
	int3
	int3
	int3
	int3
	int3
	.size br_sha512_out, . - br_sha512_out
.endif

// SHA-512 compression of one block.
.ifndef FROM_C_br_sha2big_round
	.section .text.br_sha2big_round,"ax",@progbits
	.globl br_sha2big_round
	.type br_sha2big_round,@function
br_sha2big_round:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 712
	mov rbx, rsi
	mov rdx, rdi
	lea rdi, [rbp - 752]
	mov esi, 16
	.byte 0x67,0xe8,0xc4,0x04,0x00,0x00
	xor eax, eax
	.byte 0x66,0x90
.L15b730:
	mov rcx, qword ptr [rbp + 8*rax - 640]
	rorx rdx, rcx, 19
	rorx rsi, rcx, 61
	shr rcx, 6
	xor rsi, rdx
	mov rdx, qword ptr [rbp + 8*rax - 744]
	xor rcx, rsi
	add rcx, qword ptr [rbp + 8*rax - 680]
	add rcx, qword ptr [rbp + 8*rax - 752]
	rorx rsi, rdx, 1
	rorx rdi, rdx, 8
	shr rdx, 7
	xor rdi, rsi
	xor rdx, rdi
	add rcx, rdx
	mov qword ptr [rbp + 8*rax - 624], rcx
	inc rax
	cmp rax, 64
	jne .L15b730
	mov r11, qword ptr [rbx]
	mov rax, qword ptr [rbx + 8]
	mov r15, qword ptr [rbx + 16]
	mov r14, qword ptr [rbx + 24]
	mov rsi, qword ptr [rbx + 32]
	mov rdx, qword ptr [rbx + 40]
	mov r10, qword ptr [rbx + 48]
	mov qword ptr [rbp - 112], rbx
	mov rbx, qword ptr [rbx + 56]
	mov r12, -8
	lea r13, [rip + online_crypto_data_349cb00]
	mov qword ptr [rbp - 48], r11
	mov qword ptr [rbp - 56], rax
	mov qword ptr [rbp - 64], r15
	mov qword ptr [rbp - 72], r14
	mov qword ptr [rbp - 80], rsi
	mov qword ptr [rbp - 88], rdx
	mov qword ptr [rbp - 96], r10
	mov qword ptr [rbp - 104], rbx
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L15b7f0:
	rorx r8, rsi, 14
	rorx r9, rsi, 18
	rorx rdi, rsi, 41
	rorx rcx, r11, 28
	xor r9, r8
	mov r8, rdx
	xor rdi, r9
	andn r9, rsi, r10
	and r8, rsi
	add r10, qword ptr [r13 + 8*r12 + 72]
	or r8, r9
	rorx r9, r11, 39
	add r10, qword ptr [rbp + 8*r12 - 680]
	add r8, rbx
	mov rbx, rax
	add r8, rdi
	add r8, qword ptr [r13 + 8*r12 + 64]
	rorx rdi, r11, 34
	or rbx, r15
	add r8, qword ptr [rbp + 8*r12 - 688]
	xor rdi, rcx
	and rbx, r11
	xor r9, rdi
	mov rdi, rax
	and rdi, r15
	or rbx, rdi
	add rbx, r9
	mov r9, rsi
	add r14, r8
	add rbx, r8
	rorx rdi, r14, 14
	rorx r8, r14, 18
	rorx rcx, r14, 41
	and r9, r14
	xor r8, rdi
	xor rcx, r8
	andn r8, r14, rdx
	add rdx, qword ptr [r13 + 8*r12 + 80]
	or r9, r8
	rorx r8, rbx, 34
	add rdx, qword ptr [rbp + 8*r12 - 672]
	add r10, r9
	rorx r9, rbx, 28
	add r10, rcx
	xor r8, r9
	rorx rcx, rbx, 39
	mov r9, r11
	or r9, rax
	xor rcx, r8
	mov r8, r11
	add r15, r10
	and r8, rax
	and r9, rbx
	rorx rdi, r15, 14
	or r9, r8
	rorx r8, r15, 18
	add r9, rcx
	xor r8, rdi
	rorx rdi, r15, 41
	add r10, r9
	mov r9, r14
	xor rdi, r8
	andn r8, r15, rsi
	add rsi, qword ptr [r13 + 8*r12 + 88]
	and r9, r15
	add rsi, qword ptr [rbp + 8*r12 - 664]
	or r9, r8
	rorx r8, r10, 34
	add rdx, r9
	rorx r9, r10, 28
	add rdx, rdi
	xor r8, r9
	rorx rdi, r10, 39
	mov r9, rbx
	or r9, r11
	xor rdi, r8
	mov r8, rbx
	add rax, rdx
	and r8, r11
	and r9, r10
	or r9, r8
	rorx r8, rax, 18
	add r9, rdi
	rorx rdi, rax, 14
	add rdx, r9
	mov r9, r15
	xor r8, rdi
	rorx rdi, rax, 41
	xor rdi, r8
	andn r8, rax, r14
	and r9, rax
	rorx rcx, rdx, 28
	add r14, qword ptr [r13 + 8*r12 + 96]
	or r9, r8
	rorx r8, rdx, 34
	add r14, qword ptr [rbp + 8*r12 - 656]
	add rsi, r9
	mov r9, r10
	xor r8, rcx
	mov rcx, r10
	or r9, rbx
	add rsi, rdi
	rorx rdi, rdx, 39
	and rcx, rbx
	and r9, rdx
	xor rdi, r8
	add r11, rsi
	or r9, rcx
	rorx r8, r11, 18
	add r9, rdi
	rorx rdi, r11, 14
	add rsi, r9
	mov r9, rax
	xor r8, rdi
	rorx rdi, r11, 41
	xor rdi, r8
	andn r8, r11, r15
	and r9, r11
	add r15, qword ptr [r13 + 8*r12 + 104]
	or r9, r8
	add r15, qword ptr [rbp + 8*r12 - 648]
	add r14, r9
	rorx r9, rsi, 34
	mov r8, r14
	rorx r14, rsi, 28
	add r8, rdi
	xor r9, r14
	rorx rdi, rsi, 39
	mov r14, rdx
	or r14, r10
	xor rdi, r9
	mov r9, rdx
	add rbx, r8
	and r9, r10
	and r14, rsi
	andn rcx, rbx, rax
	or r14, r9
	rorx r9, rbx, 18
	add r14, rdi
	rorx rdi, rbx, 14
	xor r9, rdi
	rorx rdi, rbx, 41
	add r14, r8
	xor rdi, r9
	mov r9, r11
	and r9, rbx
	or r9, rcx
	rorx rcx, r14, 28
	add r15, r9
	rorx r9, r14, 34
	mov r8, r15
	mov r15, rsi
	xor r9, rcx
	mov rcx, rsi
	or r15, rdx
	add r8, rdi
	rorx rdi, r14, 39
	and rcx, rdx
	and r15, r14
	xor rdi, r9
	mov r9, qword ptr [rbp + 8*r12 - 640]
	add r9, qword ptr [r13 + 8*r12 + 112]
	add r10, r8
	or r15, rcx
	mov rcx, rbx
	add r15, rdi
	rorx rdi, r10, 14
	and rcx, r10
	add r15, r8
	rorx r8, r10, 18
	xor r8, rdi
	rorx rdi, r10, 41
	xor rdi, r8
	andn r8, r10, r11
	add r9, rax
	rorx rax, r15, 28
	or rcx, r8
	mov r8, qword ptr [rbp + 8*r12 - 632]
	add r8, qword ptr [r13 + 8*r12 + 120]
	add r12, 8
	add r9, rcx
	rorx rcx, r15, 34
	add r9, rdi
	xor rcx, rax
	rorx rdi, r15, 39
	mov rax, r14
	or rax, rsi
	xor rdi, rcx
	mov rcx, r14
	add rdx, r9
	and rcx, rsi
	and rax, r15
	or rax, rcx
	rorx rcx, rdx, 14
	add r8, r11
	mov r11, r15
	add rax, rdi
	rorx rdi, rdx, 18
	or r11, r14
	add rax, r9
	mov r9, r10
	xor rdi, rcx
	rorx rcx, rdx, 41
	xor rcx, rdi
	andn rdi, rdx, rbx
	and r9, rdx
	and r11, rax
	or r9, rdi
	rorx rdi, rax, 34
	add r8, r9
	rorx r9, rax, 28
	xor rdi, r9
	mov r9, r15
	add r8, rcx
	rorx rcx, rax, 39
	and r9, r14
	xor rcx, rdi
	add rsi, r8
	or r11, r9
	add r11, rcx
	add r11, r8
	cmp r12, 72
	jb .L15b7f0
	add r11, qword ptr [rbp - 48]
	add rax, qword ptr [rbp - 56]
	add r15, qword ptr [rbp - 64]
	add r14, qword ptr [rbp - 72]
	add rsi, qword ptr [rbp - 80]
	add rdx, qword ptr [rbp - 88]
	add r10, qword ptr [rbp - 96]
	add rbx, qword ptr [rbp - 104]
	mov rcx, qword ptr [rbp - 112]
	mov qword ptr [rcx], r11
	mov qword ptr [rcx + 8], rax
	mov qword ptr [rcx + 16], r15
	mov qword ptr [rcx + 24], r14
	mov qword ptr [rcx + 32], rsi
	mov qword ptr [rcx + 40], rdx
	mov qword ptr [rcx + 48], r10
	mov qword ptr [rcx + 56], rbx
	add rsp, 712
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	int3
	.size br_sha2big_round, . - br_sha2big_round
.endif

// Writes big endian 64 bit words.
.ifndef FROM_C_br_range_enc64be
	.section .text.br_range_enc64be,"ax",@progbits
	.globl br_range_enc64be
	.type br_range_enc64be,@function
br_range_enc64be:
	test rdx, rdx
	je .L15bbe2
	xor eax, eax
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L15bbd0:
	mov rcx, qword ptr [rsi + 8*rax]
	movbe qword ptr [rdi + 8*rax], rcx
	inc rax
	cmp rdx, rax
	jne .L15bbd0
.L15bbe2:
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
	.size br_range_enc64be, . - br_range_enc64be
.endif

// Reads big endian 64 bit words.
.ifndef FROM_C_br_range_dec64be
	.section .text.br_range_dec64be,"ax",@progbits
	.globl br_range_dec64be
	.type br_range_dec64be,@function
br_range_dec64be:
	test rsi, rsi
	je .L15bc12
	xor eax, eax
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L15bc00:
	mov rcx, qword ptr [rdx + 8*rax]
	movbe qword ptr [rdi + 8*rax], rcx
	inc rax
	cmp rsi, rax
	jne .L15bc00
.L15bc12:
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
	.size br_range_dec64be, . - br_range_dec64be
.endif

// TLS 1.0 key derivation function.
.ifndef FROM_C_br_tls10_prf
	.section .text.br_tls10_prf,"ax",@progbits
	.globl br_tls10_prf
	.type br_tls10_prf,@function
br_tls10_prf:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov r12, rsi
	lea r13, [rcx + 1]
	mov r15, rdx
	xor esi, esi
	mov qword ptr [rbp - 64], r9
	mov r14, r8
	mov qword ptr [rbp - 48], r8
	mov qword ptr [rbp - 56], rcx
	mov rbx, rdi
	mov rdx, r12
	shr r13
	call qword ptr [rip + memset_ptr]
	lea rdx, [rip + online_crypto_data_a3aa50]
	mov rdi, rbx
	mov rsi, r12
	mov rcx, r15
	mov r8, r13
	mov r9, r14
	push qword ptr [rbp + 16]
	mov r14, qword ptr [rbp - 64]
	push r14
	.byte 0x67,0xe8,0x40,0x00,0x00,0x00
	add rsp, 16
	add r15, qword ptr [rbp - 56]
	lea rdx, [rip + online_crypto_data_a3aa88]
	mov r9, qword ptr [rbp - 48]
	mov rdi, rbx
	mov rsi, r12
	mov r8, r13
	sub r15, r13
	mov rcx, r15
	push qword ptr [rbp + 16]
	push r14
	.byte 0x67,0xe8,0x13,0x00,0x00,0x00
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
	int3
	int3
	.size br_tls10_prf, . - br_tls10_prf
.endif

// Expands a secret with HMAC for the TLS PRF.
.ifndef FROM_C_br_tls_phash
	.section .text.br_tls_phash,"ax",@progbits
	.globl br_tls_phash
	.type br_tls_phash,@function
br_tls_phash:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 584
	mov qword ptr [rbp - 72], r9
	test rsi, rsi
	je .L15bf20
	mov r14, qword ptr [rbp - 72]
	mov rax, qword ptr [rbp + 24]
	mov r15, rdi
	mov r12, rcx
	mov rbx, rdx
	mov qword ptr [rbp - 80], rsi
	mov qword ptr [rbp - 48], r8
	mov rdi, r14
	mov qword ptr [rbp - 56], rax
	call qword ptr [rip + strlen_ptr]
	mov ecx, 1800
	mov r13, rax
	lea rdi, [rbp - 344]
	mov rsi, rbx
	mov rdx, r12
	bextr eax, dword ptr [rbx + 8], ecx
	mov rcx, qword ptr [rbp - 48]
	mov qword ptr [rbp - 64], rax
	.byte 0x67,0xe8,0x10,0x02,0x00,0x00
	lea rbx, [rbp - 624]
	lea rsi, [rbp - 344]
	xor edx, edx
	mov rdi, rbx
	.byte 0x67,0xe8,0x57,0x05,0x00,0x00
	mov rdi, rbx
	mov rsi, r14
	mov rdx, r13
	mov qword ptr [rbp - 48], r13
	.byte 0x67,0xe8,0xd4,0x05,0x00,0x00
	cmp qword ptr [rbp + 16], 0
	je .L15bd97
	mov rax, qword ptr [rbp + 24]
	lea rbx, [rip + br_hmac_update]
	mov r13, qword ptr [rbp + 16]
	lea r14, [rbp - 624]
	lea r12, [rax + 8]
	nop dword ptr [rax]
.L15bd80:
	mov rsi, qword ptr [r12 - 8]
	mov rdx, qword ptr [r12]
	mov rdi, r14
	call rbx
	add r12, 16
	dec r13
	jne .L15bd80
.L15bd97:
	lea rbx, [rbp - 624]
	lea r13, [rbp - 144]
	mov rdi, rbx
	mov rsi, r13
	.byte 0x67,0xe8,0x8f,0x05,0x00,0x00
	add qword ptr [rbp - 56], 8
	lea rax, [rip + br_hmac_init]
	lea r12, [rip + br_hmac_update]
	mov r14, qword ptr [rbp - 64]
	lea rsi, [rbp - 344]
	nop
.L15bdd0:
	mov rdi, rbx
	xor edx, edx
	call rax
	mov rdi, rbx
	mov rsi, r13
	mov rdx, r14
	call r12
	mov rsi, qword ptr [rbp - 72]
	mov rdx, qword ptr [rbp - 48]
	mov rdi, rbx
	call r12
	cmp qword ptr [rbp + 16], 0
	je .L15be17
	mov r13, qword ptr [rbp - 56]
	mov r14, qword ptr [rbp + 16]
.L15be00:
	mov rsi, qword ptr [r13 - 8]
	mov rdx, qword ptr [r13]
	mov rdi, rbx
	call r12
	add r13, 16
	dec r14
	jne .L15be00
.L15be17:
	mov rdi, rbx
	lea rsi, [rbp - 208]
	.byte 0x67,0xe8,0x19,0x05,0x00,0x00
	mov rdi, qword ptr [rbp - 80]
	mov r12, qword ptr [rbp - 64]
	cmp r12, rdi
	mov rax, rdi
	cmovb rax, r12
	test r12d, r12d
	je .L15be50
	cmp rax, 8
	jae .L15be60
	xor ecx, ecx
	lea rbx, [rbp - 144]
	jmp .L15bea0
	nop
.L15be50:
	xor eax, eax
	lea rbx, [rbp - 144]
	jmp .L15beb4
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L15be60:
	mov ecx, eax
	xor edx, edx
	and ecx, 120
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L15be70:
	mov rsi, qword ptr [rbp + rdx - 208]
	xor qword ptr [r15 + rdx], rsi
	add rdx, 8
	cmp rcx, rdx
	jne .L15be70
	lea rbx, [rbp - 144]
	cmp rax, rcx
	je .L15beb4
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L15bea0:
	movzx edx, byte ptr [rbp + rcx - 208]
	xor byte ptr [r15 + rcx], dl
	inc rcx
	cmp rax, rcx
	jne .L15bea0
.L15beb4:
	sub rdi, rax
	je .L15bf20
	lea r14, [rip + br_hmac_init]
	mov qword ptr [rbp - 80], rdi
	lea rdi, [rbp - 624]
	lea rsi, [rbp - 344]
	xor edx, edx
	add r15, rax
	mov r13, r12
	call r14
	mov rdx, r12
	lea r12, [rip + br_hmac_update]
	lea rdi, [rbp - 624]
	mov rsi, rbx
	call r12
	lea rdi, [rbp - 624]
	mov rsi, rbx
	.byte 0x67,0xe8,0x3c,0x04,0x00,0x00
	mov rax, r14
	mov r14, r13
	mov r13, rbx
	lea rbx, [rbp - 624]
	lea rsi, [rbp - 344]
	jmp .L15bdd0
.L15bf20:
	add rsp, 584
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
	.size br_tls_phash, . - br_tls_phash
.endif

// Prepares an HMAC key.
.ifndef FROM_C_br_hmac_key_init
	.section .text.br_hmac_key_init,"ax",@progbits
	.globl br_hmac_key_init
	.type br_hmac_key_init,@function
br_hmac_key_init:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 552
	mov qword ptr [rdi], rsi
	mov qword ptr [rbp - 528], rsi
	mov r14, rcx
	mov ecx, 1
	mov r15, rdx
	mov r12, rsi
	mov qword ptr [rbp - 48], rdi
	mov ebx, dword ptr [rsi + 8]
	mov eax, ebx
	shr eax, 23
	and al, 15
	shlx rax, rcx, rax
	cmp r14, rax
	jbe .L15bfd1
	lea r13, [rbp - 528]
	mov rdi, r13
	call qword ptr [r12 + 16]
	mov rdi, r13
	mov rsi, r15
	mov rdx, r14
	call qword ptr [r12 + 24]
	mov rdi, r13
	mov r13, qword ptr [rbp - 48]
	lea r15, [rbp - 592]
	mov rsi, r15
	call qword ptr [r12 + 32]
	mov eax, 1800
	bextr r14d, dword ptr [r12 + 8], eax
	mov r12, qword ptr [rbp - 528]
	mov ebx, dword ptr [r12 + 8]
	jmp .L15bfd4
.L15bfd1:
	mov r13, rdi
.L15bfd4:
	lea rax, [r13 + 8]
	lea rdi, [rbp - 320]
	mov rsi, r15
	mov rdx, r14
	mov qword ptr [rbp - 56], rax
	call qword ptr [rip + memcpy_ptr]
	test r14, r14
	je .L15c0c3
	cmp r14, 8
	jae .L15c005
	xor eax, eax
	jmp .L15c0b3
.L15c005:
	cmp r14, 128
	jae .L15c012
	xor eax, eax
	jmp .L15c08c
.L15c012:
	vmovaps ymm0, ymmword ptr [rip + block_aeb480]
	mov rax, r14
	xor ecx, ecx
	and rax, -128
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L15c030:
	vxorps ymm1, ymm0, ymmword ptr [rbp + rcx - 320]
	vxorps ymm2, ymm0, ymmword ptr [rbp + rcx - 288]
	vxorps ymm3, ymm0, ymmword ptr [rbp + rcx - 256]
	vxorps ymm4, ymm0, ymmword ptr [rbp + rcx - 224]
	vmovups ymmword ptr [rbp + rcx - 320], ymm1
	vmovups ymmword ptr [rbp + rcx - 288], ymm2
	vmovups ymmword ptr [rbp + rcx - 256], ymm3
	vmovups ymmword ptr [rbp + rcx - 224], ymm4
	sub rcx, -128
	cmp rax, rcx
	jne .L15c030
	cmp r14, rax
	je .L15c0c3
	test r14b, 120
	je .L15c0b3
.L15c08c:
	mov rcx, rax
	mov rax, r14
	movabs rdx, 3906369333256140342
	and rax, -8
.L15c0a0:
	xor qword ptr [rbp + rcx - 320], rdx
	add rcx, 8
	cmp rax, rcx
	jne .L15c0a0
	jmp .L15c0be
.L15c0b3:
	xor byte ptr [rbp + rax - 320], 54
	inc rax
.L15c0be:
	cmp r14, rax
	jne .L15c0b3
.L15c0c3:
	shr ebx, 23
	mov eax, 1
	lea rdi, [rbp + r14 - 320]
	mov esi, 54
	and bl, 15
	mov qword ptr [rbp - 64], rdi
	shlx rbx, rax, rbx
	mov rdx, rbx
	sub rdx, r14
	vzeroupper
	call qword ptr [rip + memset_ptr]
	lea r13, [rbp - 528]
	mov rdi, r13
	call qword ptr [r12 + 16]
	mov rax, qword ptr [rbp - 528]
	lea rsi, [rbp - 320]
	mov rdi, r13
	mov rdx, rbx
	call qword ptr [rax + 24]
	mov rax, qword ptr [rbp - 528]
	mov rsi, qword ptr [rbp - 56]
	mov rdi, r13
	mov r13, qword ptr [rbp - 48]
	call qword ptr [rax + 40]
	mov r12, qword ptr [rbp - 528]
	lea rdi, [rbp - 320]
	mov rsi, r15
	mov rdx, r14
	mov ebx, dword ptr [r12 + 8]
	call qword ptr [rip + memcpy_ptr]
	test r14, r14
	je .L15c223
	cmp r14, 8
	jae .L15c163
	xor eax, eax
	jmp .L15c213
.L15c163:
	cmp r14, 128
	jae .L15c170
	xor eax, eax
	jmp .L15c1ec
.L15c170:
	vmovaps ymm0, ymmword ptr [rip + block_aea4e0]
	mov rax, r14
	xor ecx, ecx
	and rax, -128
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L15c190:
	vxorps ymm1, ymm0, ymmword ptr [rbp + rcx - 320]
	vxorps ymm2, ymm0, ymmword ptr [rbp + rcx - 288]
	vxorps ymm3, ymm0, ymmword ptr [rbp + rcx - 256]
	vxorps ymm4, ymm0, ymmword ptr [rbp + rcx - 224]
	vmovups ymmword ptr [rbp + rcx - 320], ymm1
	vmovups ymmword ptr [rbp + rcx - 288], ymm2
	vmovups ymmword ptr [rbp + rcx - 256], ymm3
	vmovups ymmword ptr [rbp + rcx - 224], ymm4
	sub rcx, -128
	cmp rax, rcx
	jne .L15c190
	cmp r14, rax
	je .L15c223
	test r14b, 120
	je .L15c213
.L15c1ec:
	mov rcx, rax
	mov rax, r14
	movabs rdx, 6655295901103053916
	and rax, -8
.L15c200:
	xor qword ptr [rbp + rcx - 320], rdx
	add rcx, 8
	cmp rax, rcx
	jne .L15c200
	jmp .L15c21e
.L15c213:
	xor byte ptr [rbp + rax - 320], 92
	inc rax
.L15c21e:
	cmp r14, rax
	jne .L15c213
.L15c223:
	shr ebx, 23
	mov eax, 1
	mov rdi, qword ptr [rbp - 64]
	mov esi, 92
	add r13, 72
	and bl, 15
	shlx rbx, rax, rbx
	mov rdx, rbx
	sub rdx, r14
	vzeroupper
	call qword ptr [rip + memset_ptr]
	lea r14, [rbp - 528]
	mov rdi, r14
	call qword ptr [r12 + 16]
	mov rax, qword ptr [rbp - 528]
	lea rsi, [rbp - 320]
	mov rdi, r14
	mov rdx, rbx
	call qword ptr [rax + 24]
	mov rax, qword ptr [rbp - 528]
	mov rdi, r14
	mov rsi, r13
	call qword ptr [rax + 40]
	add rsp, 552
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
	.size br_hmac_key_init, . - br_hmac_key_init
.endif

// Starts an HMAC computation.
.ifndef FROM_C_br_hmac_init
	.section .text.br_hmac_init,"ax",@progbits
	.globl br_hmac_init
	.type br_hmac_init,@function
br_hmac_init:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov r13, qword ptr [rsi]
	mov ecx, 1
	mov r14, rdx
	mov r15, rsi
	mov rbx, rdi
	mov eax, dword ptr [r13 + 8]
	shr eax, 23
	and al, 15
	shlx r12, rcx, rax
	call qword ptr [r13 + 16]
	lea rsi, [r15 + 8]
	mov rdi, rbx
	mov rdx, r12
	call qword ptr [r13 + 48]
	vmovups ymm0, ymmword ptr [r15 + 72]
	vmovups ymm1, ymmword ptr [r15 + 104]
	mov eax, 1800
	vmovups ymmword ptr [rbx + 240], ymm1
	vmovups ymmword ptr [rbx + 208], ymm0
	bextr eax, dword ptr [r13 + 8], eax
	cmp r14, rax
	mov rcx, rax
	cmovb rcx, r14
	test r14, r14
	cmove rcx, rax
	mov qword ptr [rbx + 272], rcx
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
	.size br_hmac_init, . - br_hmac_init
.endif

// Feeds data into an HMAC.
.ifndef FROM_C_br_hmac_update
	.section .text.br_hmac_update,"ax",@progbits
	.globl br_hmac_update
	.type br_hmac_update,@function
br_hmac_update:
	mov rax, qword ptr [rdi]
	mov rax, qword ptr [rax + 24]
	jmp rax
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size br_hmac_update, . - br_hmac_update
.endif

// Writes the HMAC value.
.ifndef FROM_C_br_hmac_out
	.section .text.br_hmac_out,"ax",@progbits
	.globl br_hmac_out
	.type br_hmac_out,@function
br_hmac_out:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 280
	mov r14, qword ptr [rdi]
	lea r15, [rbp - 112]
	mov qword ptr [rbp - 48], rsi
	mov rbx, rdi
	mov rsi, r15
	call qword ptr [r14 + 32]
	mov eax, dword ptr [r14 + 8]
	lea r13, [rbp - 320]
	mov ecx, 1
	mov rdi, r13
	shr eax, 23
	and al, 15
	shlx r12, rcx, rax
	call qword ptr [r14 + 16]
	lea rsi, [rbx + 208]
	mov rdi, r13
	mov rdx, r12
	call qword ptr [r14 + 48]
	mov eax, 1800
	mov rdi, r13
	mov rsi, r15
	bextr edx, dword ptr [r14 + 8], eax
	call qword ptr [r14 + 24]
	mov rdi, r13
	mov rsi, r15
	call qword ptr [r14 + 32]
	mov rdx, qword ptr [rbx + 272]
	mov rdi, qword ptr [rbp - 48]
	mov rsi, r15
	call qword ptr [rip + memcpy_ptr]
	mov rax, qword ptr [rbx + 272]
	add rsp, 280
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
	.size br_hmac_out, . - br_hmac_out
.endif

// TLS 1.2 PRF with SHA-256.
.ifndef FROM_C_br_tls12_sha256_prf
	.section .text.br_tls12_sha256_prf,"ax",@progbits
	.globl br_tls12_sha256_prf
	.type br_tls12_sha256_prf,@function
br_tls12_sha256_prf:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov r13, rsi
	mov r12, rdx
	xor esi, esi
	mov qword ptr [rbp - 48], r9
	mov r14, r8
	mov r15, rcx
	mov rbx, rdi
	mov rdx, r13
	call qword ptr [rip + memset_ptr]
	lea rdx, [rip + online_crypto_data_a3aa18]
	mov rdi, rbx
	mov rsi, r13
	mov rcx, r12
	mov r8, r15
	mov r9, r14
	push qword ptr [rbp + 16]
	push qword ptr [rbp - 48]
	.byte 0x67,0xe8,0x82,0xf8,0xff,0xff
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
	.size br_tls12_sha256_prf, . - br_tls12_sha256_prf
.endif

// TLS 1.2 PRF with SHA-384.
.ifndef FROM_C_br_tls12_sha384_prf
	.section .text.br_tls12_sha384_prf,"ax",@progbits
	.globl br_tls12_sha384_prf
	.type br_tls12_sha384_prf,@function
br_tls12_sha384_prf:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov r13, rsi
	mov r12, rdx
	xor esi, esi
	mov qword ptr [rbp - 48], r9
	mov r14, r8
	mov r15, rcx
	mov rbx, rdi
	mov rdx, r13
	call qword ptr [rip + memset_ptr]
	lea rdx, [rip + online_crypto_data_a3aac0]
	mov rdi, rbx
	mov rsi, r13
	mov rcx, r12
	mov r8, r15
	mov r9, r14
	push qword ptr [rbp + 16]
	push qword ptr [rbp - 48]
	.byte 0x67,0xe8,0x22,0xf8,0xff,0xff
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
	.size br_tls12_sha384_prf, . - br_tls12_sha384_prf
.endif

// Records an engine error.
.ifndef FROM_C_br_ssl_engine_fail
	.section .text.br_ssl_engine_fail,"ax",@progbits
	.globl br_ssl_engine_fail
	.type br_ssl_engine_fail,@function
br_ssl_engine_fail:
	cmp byte ptr [rdi + 96], 0
	je .L15c4bc
	mov byte ptr [rdi + 96], 0
	mov dword ptr [rdi], esi
.L15c4bc:
	ret
	int3
	int3
	int3
	.size br_ssl_engine_fail, . - br_ssl_engine_fail
.endif

// Sets the input and output record buffers.
.ifndef FROM_C_br_ssl_engine_set_buffers_bidi
	.section .text.br_ssl_engine_set_buffers_bidi,"ax",@progbits
	.globl br_ssl_engine_set_buffers_bidi
	.type br_ssl_engine_set_buffers_bidi,@function
br_ssl_engine_set_buffers_bidi:
	test rsi, rsi
	je .L15c4e5
	test ecx, ecx
	je .L15c573
	cmp rdx, 1433
	ja .L15c57e
	mov byte ptr [rdi + 96], 0
	mov dword ptr [rdi], 1
	ret
.L15c4e5:
	mov word ptr [rdi + 96], 3
	mov dword ptr [rdi], 0
	mov dword ptr [rdi + 102], 0
	mov word ptr [rdi + 99], 0
	cmp qword ptr [rdi + 8], 0
	jne .L15c50f
	mov byte ptr [rdi + 96], 0
	mov dword ptr [rdi], 1
.L15c50f:
	lea rax, [rip + online_crypto_data_a3ab30]
	vxorps xmm0, xmm0, xmm0
	mov qword ptr [rdi + 696], rax
	vmovups xmmword ptr [rdi + 48], xmm0
	mov qword ptr [rdi + 64], 5
	mov rax, qword ptr [rdi + 32]
	movzx edx, word ptr [rdi + 40]
	mov qword ptr [rdi + 72], 5
	lea rcx, [rax - 5]
	add rax, -16395
	lea rsi, [rdx + 5]
	cmp rax, -16385
	mov eax, 16389
	cmovae rax, rcx
	lea rcx, [rax - 5]
	cmp rcx, rdx
	cmovbe rsi, rax
	mov qword ptr [rdi + 80], rsi
	mov qword ptr [rdi + 88], 5
	ret
.L15c573:
	xor ecx, ecx
	xor r8d, r8d
	.byte 0xe9,0x33,0x00,0x00,0x00
	nop
.L15c57e:
	cmp rdx, 17307
	mov eax, 17306
	cmovae rax, rdx
	lea r8, [rax - 16709]
	lea rcx, [rsi + rax - 16709]
	sub rdx, r8
	.byte 0xe9,0x0b,0x00,0x00,0x00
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
	mov word ptr [rdi + 96], 3
	mov dword ptr [rdi], 0
	mov dword ptr [rdi + 102], 0
	mov word ptr [rdi + 99], 0
	test rsi, rsi
	je .L15c6ca
	test rcx, rcx
	mov qword ptr [rdi + 8], rsi
	mov qword ptr [rdi + 24], rdx
	mov eax, 14
	cmove r8, rdx
	cmove rcx, rsi
	cmp r8, 16469
	mov qword ptr [rdi + 16], rcx
	mov qword ptr [rdi + 32], r8
	setae cl
	cmp rdx, 16709
	setae sil
	test sil, cl
	jne .L15c6b3
	cmp r8, 8277
	mov eax, 12
	setae cl
	cmp rdx, 8517
	setae sil
	test sil, cl
	jne .L15c6b3
	cmp r8, 4181
	setae cl
	cmp rdx, 4421
	setae sil
	test sil, cl
	jne .L15c6b3
	cmp r8, 2133
	mov eax, 11
	setae cl
	cmp rdx, 2373
	setae sil
	test sil, cl
	jne .L15c6b3
	cmp r8, 1109
	mov eax, 10
	setae cl
	cmp rdx, 1349
	setae sil
	test sil, cl
	jne .L15c6b3
	cmp r8, 597
	mov eax, 9
	setae cl
	cmp rdx, 837
	setae dl
	test dl, cl
	jne .L15c6b3
	mov byte ptr [rdi + 96], 0
	mov dword ptr [rdi], 1
	ret
.L15c6b3:
	mov ecx, 1
	shlx ecx, ecx, eax
	mov word ptr [rdi + 40], cx
	mov byte ptr [rdi + 42], al
	mov byte ptr [rdi + 43], 0
	jmp .L15c6db
.L15c6ca:
	cmp qword ptr [rdi + 8], 0
	jne .L15c6db
	mov byte ptr [rdi + 96], 0
	mov dword ptr [rdi], 1
.L15c6db:
	lea rax, [rip + online_crypto_data_a3ab30]
	vxorps xmm0, xmm0, xmm0
	mov qword ptr [rdi + 696], rax
	vmovups xmmword ptr [rdi + 48], xmm0
	mov qword ptr [rdi + 64], 5
	mov rax, qword ptr [rdi + 32]
	movzx edx, word ptr [rdi + 40]
	mov qword ptr [rdi + 72], 5
	lea rcx, [rax - 5]
	add rax, -16395
	lea rsi, [rdx + 5]
	cmp rax, -16385
	mov eax, 16389
	cmovae rax, rcx
	lea rcx, [rax - 5]
	cmp rcx, rdx
	cmovbe rsi, rax
	mov qword ptr [rdi + 80], rsi
	mov qword ptr [rdi + 88], 5
	ret
	int3
	.size br_ssl_engine_set_buffers_bidi, . - br_ssl_engine_set_buffers_bidi
.endif

// Seeds the engine's random generator.
.ifndef FROM_C_br_ssl_engine_init_rand
	.section .text.br_ssl_engine_init_rand,"ax",@progbits
	.globl br_ssl_engine_init_rand
	.type br_ssl_engine_init_rand,@function
br_ssl_engine_init_rand:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov ecx, dword ptr [rdi + 1432]
	mov rbx, rdi
	test ecx, ecx
	je .L15c762
	cmp dword ptr [rbx + 1436], 0
	jne .L15c7e7
	jmp .L15c7b3
.L15c762:
	mov rsi, qword ptr [rbx + 3352]
	test rsi, rsi
	jne .L15c78a
	mov rsi, qword ptr [rbx + 3360]
	test rsi, rsi
	jne .L15c78a
	mov rsi, qword ptr [rbx + 3336]
	test rsi, rsi
	je .L15c80b
.L15c78a:
	lea rdi, [rbx + 1288]
	xor edx, edx
	xor ecx, ecx
	.byte 0x67,0xe8,0xa5,0x15,0x00,0x00
	mov ecx, 1
	mov dword ptr [rbx + 1432], 1
	cmp dword ptr [rbx + 1436], 0
	jne .L15c7e7
.L15c7b3:
	xor edi, edi
	.byte 0x67,0xe8,0x45,0x19,0x00,0x00
	test rax, rax
	je .L15c7d7
	lea rdi, [rbx + 1288]
	call rax
	test eax, eax
	je .L15c7d7
	mov dword ptr [rbx + 1432], 2
.L15c7d7:
	mov dword ptr [rbx + 1436], 1
	mov ecx, dword ptr [rbx + 1432]
.L15c7e7:
	mov eax, 1
	cmp ecx, 1
	jg .L15c804
	cmp byte ptr [rbx + 96], 0
	je .L15c802
	mov eax, 8
	mov byte ptr [rbx + 96], 0
.L15c800:
	mov dword ptr [rbx], eax
.L15c802:
	xor eax, eax
.L15c804:
	add rsp, 8
	pop rbx
	pop rbp
	ret
.L15c80b:
	cmp byte ptr [rbx + 96], 0
	je .L15c802
	mov byte ptr [rbx + 96], 0
	mov eax, 2
	jmp .L15c800
	int3
	int3
	int3
	int3
	.size br_ssl_engine_init_rand, . - br_ssl_engine_init_rand
.endif

// Adds entropy to the random generator.
.ifndef FROM_C_br_ssl_engine_inject_entropy
	.section .text.br_ssl_engine_inject_entropy,"ax",@progbits
	.globl br_ssl_engine_inject_entropy
	.type br_ssl_engine_inject_entropy,@function
br_ssl_engine_inject_entropy:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	cmp dword ptr [rdi + 1432], 0
	mov rbx, rdi
	jne .L15c884
	mov rax, qword ptr [rbx + 3352]
	test rax, rax
	jne .L15c85a
	mov rax, qword ptr [rbx + 3360]
	test rax, rax
	jne .L15c85a
	mov rax, qword ptr [rbx + 3336]
	test rax, rax
	je .L15c8a6
.L15c85a:
	mov r14, rsi
	mov r15, rdx
	lea rdi, [rbx + 1288]
	mov rsi, rax
	xor edx, edx
	xor ecx, ecx
	.byte 0x67,0xe8,0xcc,0x14,0x00,0x00
	mov rsi, r14
	mov rdx, r15
	mov dword ptr [rbx + 1432], 1
.L15c884:
	lea rdi, [rbx + 1288]
	.byte 0x67,0xe8,0x2f,0x15,0x00,0x00
	mov dword ptr [rbx + 1432], 2
.L15c89b:
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
.L15c8a6:
	cmp byte ptr [rbx + 96], 0
	je .L15c89b
	mov byte ptr [rbx + 96], 0
	mov dword ptr [rbx], 2
	jmp .L15c89b
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size br_ssl_engine_inject_entropy, . - br_ssl_engine_inject_entropy
.endif

// Tells whether no incoming record is partly received.
.ifndef FROM_C_br_ssl_engine_recvrec_finished
	.section .text.br_ssl_engine_recvrec_finished,"ax",@progbits
	.globl br_ssl_engine_recvrec_finished
	.type br_ssl_engine_recvrec_finished,@function
br_ssl_engine_recvrec_finished:
	movzx ecx, byte ptr [rdi + 96]
	mov eax, 1
	or ecx, 2
	cmp ecx, 3
	jne .L15c8e2
	cmp qword ptr [rdi + 64], 0
	je .L15c8e2
	xor eax, eax
	cmp qword ptr [rdi + 48], 5
	setb al
.L15c8e2:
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
	.size br_ssl_engine_recvrec_finished, . - br_ssl_engine_recvrec_finished
.endif

// Limits a plaintext record to 16 KB.
.ifndef FROM_C_clear_max_plaintext
	.section .text.clear_max_plaintext,"ax",@progbits
	.globl clear_max_plaintext
	.type clear_max_plaintext,@function
clear_max_plaintext:
	mov rcx, qword ptr [rdx]
	mov rax, qword ptr [rsi]
	sub rcx, rax
	cmp rcx, 16385
	jb .L15c90b
	add rax, 16384
	mov qword ptr [rdx], rax
.L15c90b:
	ret
	int3
	int3
	int3
	int3
	.size clear_max_plaintext, . - clear_max_plaintext
.endif

// Writes the header of an unencrypted record.
.ifndef FROM_C_clear_encrypt
	.section .text.clear_encrypt,"ax",@progbits
	.globl clear_encrypt
	.type clear_encrypt,@function
clear_encrypt:
	mov byte ptr [rcx - 5], sil
	mov byte ptr [rcx - 4], dh
	mov byte ptr [rcx - 3], dl
	lea rax, [rcx - 5]
	movzx edx, word ptr [r8]
	movbe word ptr [rcx - 2], dx
	add qword ptr [r8], 5
	ret
	int3
	int3
	int3
	.size clear_encrypt, . - clear_encrypt
.endif

// Sets the list of cipher suites.
.ifndef FROM_C_br_ssl_engine_set_suites
	.section .text.br_ssl_engine_set_suites,"ax",@progbits
	.globl br_ssl_engine_set_suites
	.type br_ssl_engine_set_suites,@function
br_ssl_engine_set_suites:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov rbx, rdx
	add rdx, rdx
	cmp rdx, 97
	jb .L15c955
	cmp byte ptr [rdi + 96], 0
	je .L15c96f
	mov byte ptr [rdi + 96], 0
	mov dword ptr [rdi], 1
	jmp .L15c96f
.L15c955:
	lea rax, [rdi + 1444]
	mov r14, rdi
	mov rdi, rax
	call qword ptr [rip + memcpy_ptr]
	mov byte ptr [r14 + 1540], bl
.L15c96f:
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
	int3
	int3
	.size br_ssl_engine_set_suites, . - br_ssl_engine_set_suites
.endif

// Passes pending handshake bytes into a record.
.ifndef FROM_C_br_ssl_engine_flush_record
	.section .text.br_ssl_engine_flush_record,"ax",@progbits
	.globl br_ssl_engine_flush_record
	.type br_ssl_engine_flush_record,@function
br_ssl_engine_flush_record:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rdx, qword ptr [rdi + 2912]
	sub rdx, qword ptr [rdi + 2920]
	mov rbx, rdi
	je .L15ca13
	cmp byte ptr [rbx + 96], 3
	jne .L15c9ad
	mov rax, qword ptr [rbx + 8]
	cmp rax, qword ptr [rbx + 16]
	jne .L15c9ad
	mov byte ptr [rbx + 96], 2
.L15c9ad:
	add rdx, qword ptr [rbx + 72]
	mov qword ptr [rbx + 72], rdx
	mov rax, qword ptr [rbx + 80]
	cmp rdx, rax
	jb .L15ca1b
	lea rax, [rdx + 1]
	mov rsi, rdx
	mov qword ptr [rbx + 80], rax
	mov rcx, qword ptr [rbx + 88]
	sub rsi, rcx
	mov qword ptr [rbp - 16], rsi
	je .L15ca1b
	add rcx, qword ptr [rbx + 16]
	mov rax, qword ptr [rbx + 696]
	movzx esi, byte ptr [rbx + 100]
	movzx edx, word ptr [rbx + 104]
	lea rdi, [rbx + 696]
	lea r8, [rbp - 16]
	call qword ptr [rax + 16]
	sub rax, qword ptr [rbx + 16]
	mov qword ptr [rbx + 72], rax
	mov qword ptr [rbx + 80], rax
	mov rdx, rax
	mov rcx, qword ptr [rbp - 16]
	add rcx, rax
	mov qword ptr [rbx + 88], rcx
	jmp .L15ca1b
.L15ca13:
	mov rdx, qword ptr [rbx + 72]
	mov rax, qword ptr [rbx + 80]
.L15ca1b:
	cmp rdx, rax
	je .L15ca6b
	mov rcx, qword ptr [rbx + 88]
	mov rsi, rdx
	mov rax, rdx
	sub rsi, rcx
	je .L15ca6b
	mov qword ptr [rbp - 16], rsi
	lea rdi, [rbx + 696]
	lea r8, [rbp - 16]
	add rcx, qword ptr [rbx + 16]
	mov rax, qword ptr [rbx + 696]
	movzx esi, byte ptr [rbx + 100]
	movzx edx, word ptr [rbx + 104]
	call qword ptr [rax + 16]
	sub rax, qword ptr [rbx + 16]
	mov qword ptr [rbx + 72], rax
	mov qword ptr [rbx + 80], rax
	mov rcx, qword ptr [rbp - 16]
	add rcx, rax
	mov qword ptr [rbx + 88], rcx
.L15ca6b:
	movzx ecx, byte ptr [rbx + 96]
	and cl, -2
	cmp cl, 2
	jne .L15ca8d
	mov rcx, qword ptr [rbx + 80]
	sub rcx, rax
	mov qword ptr [rbx + 2936], rcx
	je .L15ca98
	add rax, qword ptr [rbx + 16]
	jmp .L15ca9a
.L15ca8d:
	mov qword ptr [rbx + 2936], 0
.L15ca98:
	xor eax, eax
.L15ca9a:
	mov qword ptr [rbx + 2912], rax
	mov qword ptr [rbx + 2920], rax
	add rsp, 8
	pop rbx
	pop rbp
	ret
	int3
	.size br_ssl_engine_flush_record, . - br_ssl_engine_flush_record
.endif

// Returns the buffer for outgoing application data.
.ifndef FROM_C_br_ssl_engine_sendapp_buf
	.section .text.br_ssl_engine_sendapp_buf,"ax",@progbits
	.globl br_ssl_engine_sendapp_buf
	.type br_ssl_engine_sendapp_buf,@function
br_ssl_engine_sendapp_buf:
	test byte ptr [rdi + 1280], 1
	je .L15cad9
	movzx eax, byte ptr [rdi + 96]
	and al, -2
	cmp al, 2
	jne .L15cad9
	mov rax, qword ptr [rdi + 80]
	sub rax, qword ptr [rdi + 72]
	mov qword ptr [rsi], rax
	je .L15cae0
	mov rax, qword ptr [rdi + 16]
	add rax, qword ptr [rdi + 72]
	ret
.L15cad9:
	mov qword ptr [rsi], 0
.L15cae0:
	xor eax, eax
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
	.size br_ssl_engine_sendapp_buf, . - br_ssl_engine_sendapp_buf
.endif

// Accepts written application data.
.ifndef FROM_C_br_ssl_engine_sendapp_ack
	.section .text.br_ssl_engine_sendapp_ack,"ax",@progbits
	.globl br_ssl_engine_sendapp_ack
	.type br_ssl_engine_sendapp_ack,@function
br_ssl_engine_sendapp_ack:
	cmp byte ptr [rdi + 96], 3
	jne .L15cb04
	mov rax, qword ptr [rdi + 8]
	cmp rax, qword ptr [rdi + 16]
	jne .L15cb04
	mov byte ptr [rdi + 96], 2
.L15cb04:
	add rsi, qword ptr [rdi + 72]
	mov qword ptr [rdi + 72], rsi
	cmp rsi, qword ptr [rdi + 80]
	jb .L15cb6f
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	lea rax, [rsi + 1]
	mov qword ptr [rdi + 80], rax
	mov rcx, qword ptr [rdi + 88]
	sub rsi, rcx
	mov qword ptr [rbp - 16], rsi
	je .L15cb69
	add rcx, qword ptr [rdi + 16]
	mov r9, qword ptr [rdi + 696]
	movzx esi, byte ptr [rdi + 100]
	movzx edx, word ptr [rdi + 104]
	lea rax, [rdi + 696]
	mov rbx, rdi
	lea r8, [rbp - 16]
	mov rdi, rax
	call qword ptr [r9 + 16]
	sub rax, qword ptr [rbx + 16]
	mov qword ptr [rbx + 72], rax
	mov qword ptr [rbx + 80], rax
	add rax, qword ptr [rbp - 16]
	mov qword ptr [rbx + 88], rax
.L15cb69:
	add rsp, 8
	pop rbx
	pop rbp
.L15cb6f:
	ret
	.size br_ssl_engine_sendapp_ack, . - br_ssl_engine_sendapp_ack
.endif

// Returns received application data.
.ifndef FROM_C_br_ssl_engine_recvapp_buf
	.section .text.br_ssl_engine_recvapp_buf,"ax",@progbits
	.globl br_ssl_engine_recvapp_buf
	.type br_ssl_engine_recvapp_buf,@function
br_ssl_engine_recvapp_buf:
	test byte ptr [rdi + 1280], 1
	je .L15cba1
	cmp byte ptr [rdi + 99], 23
	jne .L15cba1
	movzx eax, byte ptr [rdi + 96]
	or eax, 2
	cmp eax, 3
	jne .L15cba1
	mov rax, qword ptr [rdi + 56]
	sub rax, qword ptr [rdi + 48]
	mov qword ptr [rsi], rax
	je .L15cba8
	mov rax, qword ptr [rdi + 8]
	add rax, qword ptr [rdi + 48]
	ret
.L15cba1:
	mov qword ptr [rsi], 0
.L15cba8:
	xor eax, eax
	ret
	int3
	int3
	int3
	int3
	int3
	.size br_ssl_engine_recvapp_buf, . - br_ssl_engine_recvapp_buf
.endif

// Releases read application data.
.ifndef FROM_C_br_ssl_engine_recvapp_ack
	.section .text.br_ssl_engine_recvapp_ack,"ax",@progbits
	.globl br_ssl_engine_recvapp_ack
	.type br_ssl_engine_recvapp_ack,@function
br_ssl_engine_recvapp_ack:
	add rsi, qword ptr [rdi + 48]
	mov qword ptr [rdi + 48], rsi
	cmp rsi, qword ptr [rdi + 56]
	jne .L15cbd5
	cmp qword ptr [rdi + 64], 0
	je .L15cbd6
	mov qword ptr [rdi + 56], 5
	mov qword ptr [rdi + 48], 5
.L15cbd5:
	ret
.L15cbd6:
	lea rax, [rdi + 48]
	vxorps xmm0, xmm0, xmm0
	vmovups xmmword ptr [rax], xmm0
	mov qword ptr [rdi + 64], 5
	cmp byte ptr [rdi + 96], 1
	jne .L15cbd5
	mov byte ptr [rdi + 96], 3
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
	.size br_ssl_engine_recvapp_ack, . - br_ssl_engine_recvapp_ack
.endif

// Releases read record payload.
.ifndef FROM_C_br_ssl_engine_recvpld_ack
	.section .text.br_ssl_engine_recvpld_ack,"ax",@progbits
	.globl br_ssl_engine_recvpld_ack
	.type br_ssl_engine_recvpld_ack,@function
br_ssl_engine_recvpld_ack:
	add rsi, qword ptr [rdi + 48]
	mov qword ptr [rdi + 48], rsi
	cmp rsi, qword ptr [rdi + 56]
	jne .L15cc25
	cmp qword ptr [rdi + 64], 0
	je .L15cc26
	mov qword ptr [rdi + 56], 5
	mov qword ptr [rdi + 48], 5
.L15cc25:
	ret
.L15cc26:
	lea rax, [rdi + 48]
	vxorps xmm0, xmm0, xmm0
	vmovups xmmword ptr [rax], xmm0
	mov qword ptr [rdi + 64], 5
	cmp byte ptr [rdi + 96], 1
	jne .L15cc25
	mov byte ptr [rdi + 96], 3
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
	.size br_ssl_engine_recvpld_ack, . - br_ssl_engine_recvpld_ack
.endif

// Returns record bytes waiting to be sent.
.ifndef FROM_C_br_ssl_engine_sendrec_buf
	.section .text.br_ssl_engine_sendrec_buf,"ax",@progbits
	.globl br_ssl_engine_sendrec_buf
	.type br_ssl_engine_sendrec_buf,@function
br_ssl_engine_sendrec_buf:
	movzx eax, byte ptr [rdi + 96]
	and al, -2
	cmp al, 2
	jne .L15cc70
	mov rax, qword ptr [rdi + 88]
	sub rax, qword ptr [rdi + 72]
	jbe .L15cc70
	mov qword ptr [rsi], rax
	mov rax, qword ptr [rdi + 16]
	add rax, qword ptr [rdi + 72]
	ret
.L15cc70:
	xor eax, eax
	mov qword ptr [rsi], 0
	ret
	int3
	int3
	int3
	int3
	int3
	int3
	.size br_ssl_engine_sendrec_buf, . - br_ssl_engine_sendrec_buf
.endif

// Marks record bytes as sent.
.ifndef FROM_C_br_ssl_engine_sendrec_ack
	.section .text.br_ssl_engine_sendrec_ack,"ax",@progbits
	.globl br_ssl_engine_sendrec_ack
	.type br_ssl_engine_sendrec_ack,@function
br_ssl_engine_sendrec_ack:
	mov rax, qword ptr [rdi + 72]
	add rax, rsi
	mov qword ptr [rdi + 72], rax
	mov qword ptr [rdi + 80], rax
	cmp rax, qword ptr [rdi + 88]
	jne .L15cd30
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 16
	mov qword ptr [rbp - 32], 5
	mov rbx, rdi
	mov r14, rsi
	lea rsi, [rbp - 32]
	lea rdx, [rbp - 24]
	mov rax, qword ptr [rdi + 32]
	add rdi, 696
	add rax, -5
	mov qword ptr [rbp - 24], rax
	mov rax, qword ptr [rbx + 696]
	call qword ptr [rax + 8]
	mov rax, qword ptr [rbp - 24]
	mov rcx, qword ptr [rbp - 32]
	movzx esi, word ptr [rbx + 40]
	mov rdx, rax
	lea rdi, [rcx + rsi]
	mov qword ptr [rbx + 72], rcx
	sub rdx, rcx
	cmp rdx, rsi
	cmovbe rdi, rax
	mov qword ptr [rbx + 80], rdi
	mov qword ptr [rbx + 88], rcx
	cmp byte ptr [rbx + 96], 2
	jne .L15cd0a
	mov byte ptr [rbx + 96], 3
.L15cd0a:
	test r14, r14
	je .L15cd28
	cmp byte ptr [rbx + 100], 23
	jne .L15cd1e
	test byte ptr [rbx + 1280], 1
	jne .L15cd28
.L15cd1e:
	mov rdi, rbx
	xor esi, esi
	call jump_handshake
.L15cd28:
	add rsp, 16
	pop rbx
	pop r14
	pop rbp
.L15cd30:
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
	.size br_ssl_engine_sendrec_ack, . - br_ssl_engine_sendrec_ack
.endif

// Runs the handshake processor on the available data.
.ifndef FROM_C_jump_handshake
	.section .text.jump_handshake,"ax",@progbits
	.globl jump_handshake
	.type jump_handshake,@function
jump_handshake:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov rbx, rdi
	lea r14, [rdi + 2112]
	lea r15, [rdi + 2912]
	xor r12d, r12d
	jmp .L15cd8b
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L15cd70:
	mov qword ptr [rbx + 56], 5
	mov qword ptr [rbx + 48], 5
.L15cd80:
	xor esi, esi
	test rax, rax
	jne .L15cf2c
.L15cd8b:
	movzx eax, byte ptr [rbx + 96]
	mov ecx, eax
	or ecx, 2
	cmp ecx, 3
	jne .L15cda6
	mov rcx, qword ptr [rbx + 48]
	mov r13, qword ptr [rbx + 56]
	sub r13, rcx
	jne .L15cdc0
.L15cda6:
	mov qword ptr [rbx + 2904], 0
	xor r13d, r13d
	jmp .L15cddb
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L15cdc0:
	mov rdx, qword ptr [rbx + 8]
	add rcx, rdx
	mov qword ptr [rbx + 2904], rcx
	test rdx, rdx
	je .L15cddb
	cmp byte ptr [rbx + 99], 23
	cmove r13, r12
.L15cddb:
	and al, -2
	cmp al, 2
	jne .L15cdf2
	mov rcx, qword ptr [rbx + 72]
	mov rax, qword ptr [rbx + 80]
	sub rax, rcx
	jne .L15cf00
.L15cdf2:
	vxorps xmm0, xmm0, xmm0
	xor eax, eax
	vmovups xmmword ptr [r15], xmm0
.L15cdfd:
	mov rdi, r14
	mov qword ptr [rbx + 2928], r13
	mov qword ptr [rbx + 2936], rax
	mov byte ptr [rbx + 2952], sil
	call qword ptr [rbx + 2944]
	movzx ecx, byte ptr [rbx + 96]
	test cl, cl
	je .L15cf2c
	mov rax, qword ptr [rbx + 2912]
	sub rax, qword ptr [rbx + 2920]
	.byte 0x0f,0x84,0x75,0x00,0x00,0x00
	cmp cl, 3
	jne .L15ce50
	mov rcx, qword ptr [rbx + 8]
	cmp rcx, qword ptr [rbx + 16]
	jne .L15ce50
	mov byte ptr [rbx + 96], 2
	.byte 0x66,0x90
.L15ce50:
	add rax, qword ptr [rbx + 72]
	mov qword ptr [rbx + 72], rax
	cmp rax, qword ptr [rbx + 80]
	jb .L15ceb0
	lea rcx, [rax + 1]
	mov qword ptr [rbx + 80], rcx
	mov rcx, qword ptr [rbx + 88]
	sub rax, rcx
	mov qword ptr [rbp - 48], rax
	je .L15ceb0
	add rcx, qword ptr [rbx + 16]
	mov rax, qword ptr [rbx + 696]
	movzx esi, byte ptr [rbx + 100]
	movzx edx, word ptr [rbx + 104]
	lea rdi, [rbx + 696]
	lea r8, [rbp - 48]
	call qword ptr [rax + 16]
	sub rax, qword ptr [rbx + 16]
	mov qword ptr [rbx + 72], rax
	mov qword ptr [rbx + 80], rax
	add rax, qword ptr [rbp - 48]
	mov qword ptr [rbx + 88], rax
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L15ceb0:
	mov rax, qword ptr [rbx + 2928]
	sub r13, rax
	je .L15cf2c
	add r13, qword ptr [rbx + 48]
	mov qword ptr [rbx + 48], r13
	cmp r13, qword ptr [rbx + 56]
	jne .L15cd80
	cmp qword ptr [rbx + 64], 0
	jne .L15cd70
	lea rcx, [rbx + 48]
	vxorps xmm0, xmm0, xmm0
	vmovups xmmword ptr [rcx], xmm0
	mov qword ptr [rbx + 64], 5
	cmp byte ptr [rbx + 96], 1
	jne .L15cd80
	mov byte ptr [rbx + 96], 3
	jmp .L15cd80
.L15cf00:
	mov rdx, qword ptr [rbx + 16]
	lea rdi, [rdx + rcx]
	mov qword ptr [rbx + 2912], rdi
	mov qword ptr [rbx + 2920], rdi
	test rdx, rdx
	je .L15cdfd
	cmp rcx, qword ptr [rbx + 88]
	cmovne rax, r12
	jmp .L15cdfd
.L15cf2c:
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
	.size jump_handshake, . - jump_handshake
.endif

// Returns room for incoming record bytes.
.ifndef FROM_C_br_ssl_engine_recvrec_buf
	.section .text.br_ssl_engine_recvrec_buf,"ax",@progbits
	.globl br_ssl_engine_recvrec_buf
	.type br_ssl_engine_recvrec_buf,@function
br_ssl_engine_recvrec_buf:
	cmp byte ptr [rdi + 98], 0
	je .L15cf50
.L15cf46:
	xor eax, eax
	mov qword ptr [rsi], 0
	ret
.L15cf50:
	movzx eax, byte ptr [rdi + 96]
	or eax, 2
	cmp eax, 3
	jne .L15cf46
	mov rax, qword ptr [rdi + 48]
	cmp rax, qword ptr [rdi + 56]
	jne .L15cf46
	mov rcx, qword ptr [rdi + 24]
	mov rdx, qword ptr [rdi + 64]
	sub rcx, rax
	cmp rdx, rcx
	cmovb rcx, rdx
	mov qword ptr [rsi], rcx
	mov rax, qword ptr [rdi + 8]
	add rax, qword ptr [rdi + 48]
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
	.size br_ssl_engine_recvrec_buf, . - br_ssl_engine_recvrec_buf
.endif

// Processes received record bytes.
.ifndef FROM_C_br_ssl_engine_recvrec_ack
	.section .text.br_ssl_engine_recvrec_ack,"ax",@progbits
	.globl br_ssl_engine_recvrec_ack
	.type br_ssl_engine_recvrec_ack,@function
br_ssl_engine_recvrec_ack:
	movzx ecx, byte ptr [rdi + 96]
	mov rax, rsi
	cmp cl, 3
	jne .L15cfae
	mov cl, 3
	mov rdx, qword ptr [rdi + 8]
	cmp rdx, qword ptr [rdi + 16]
	jne .L15cfae
	mov cl, 1
	mov byte ptr [rdi + 96], 1
.L15cfae:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 16
	mov rsi, qword ptr [rdi + 48]
	lea r14, [rdi + 48]
	add rsi, rax
	mov qword ptr [rdi + 48], rsi
	mov qword ptr [rdi + 56], rsi
	mov rdx, qword ptr [rdi + 64]
	mov r8, rdx
	sub r8, rax
	mov qword ptr [rdi + 64], r8
	cmp rsi, 5
	jae .L15d026
.L15cfe4:
	mov rax, rsi
.L15cfe7:
	movzx ecx, cl
	or ecx, 2
	cmp ecx, 3
	jne .L15d235
	sub rsi, rax
	je .L15d235
	cmp qword ptr [rdi + 8], 0
	je .L15d235
	movzx eax, byte ptr [rdi + 99]
	lea ecx, [rax - 20]
	cmp ecx, 3
	jae .L15d173
	xor esi, esi
	call jump_handshake
	jmp .L15d235
.L15d026:
	jne .L15d06e
	mov rax, qword ptr [rdi + 8]
	movzx edx, byte ptr [rax]
	mov byte ptr [rdi + 99], dl
	movzx esi, byte ptr [rax + 1]
	cmp esi, 3
	jne .L15d0f2
	movzx edx, byte ptr [rax + 2]
	shl esi, 8
	or edx, esi
	movzx esi, word ptr [rdi + 102]
	test esi, esi
	je .L15d11b
	cmp edx, esi
	je .L15d11b
	mov eax, 4
	test cl, cl
	jne .L15d0ff
	jmp .L15d235
.L15d06e:
	cmp byte ptr [rdi + 97], 0
	je .L15d10a
	cmp rdx, rax
	jne .L15cfe4
	add rsi, -5
	lea rax, [rdi + 112]
	mov rbx, rdi
	lea r8, [rbp - 40]
	mov qword ptr [rbp - 40], rsi
	mov rcx, qword ptr [rdi + 8]
	mov r9, qword ptr [rdi + 112]
	movzx esi, byte ptr [rdi + 99]
	movzx edx, word ptr [rdi + 102]
	mov rdi, rax
	add rcx, 5
	call qword ptr [r9 + 16]
	test rax, rax
	je .L15d1a6
	sub rax, qword ptr [rbx + 8]
	mov rdi, rbx
	mov qword ptr [rbx + 48], rax
	mov rdx, qword ptr [rbp - 40]
	lea rsi, [rax + rdx]
	mov qword ptr [rbx + 56], rsi
	movzx ecx, byte ptr [rbx + 96]
	test rdx, rdx
	jne .L15cfe7
	vxorps xmm0, xmm0, xmm0
	vmovups xmmword ptr [r14], xmm0
	mov qword ptr [rdi + 64], 5
	jmp .L15d22c
.L15d0f2:
	mov eax, 3
	test cl, cl
	je .L15d235
.L15d0ff:
	mov byte ptr [rdi + 96], 0
	mov dword ptr [rdi], eax
	jmp .L15d235
.L15d10a:
	mov qword ptr [r14], 5
	mov eax, 5
	jmp .L15cfe7
.L15d11b:
	mov word ptr [rdi + 102], dx
	movbe ax, word ptr [rax + 3]
	cmp byte ptr [rdi + 97], 0
	movzx r15d, ax
	je .L15d1ba
	mov rcx, qword ptr [rdi + 112]
	mov ebx, r15d
	lea rax, [rdi + 112]
	mov r12, rdi
	mov rdi, rax
	mov rsi, rbx
	call qword ptr [rcx + 8]
	test eax, eax
	je .L15d201
	mov rax, qword ptr [r12 + 24]
	mov rdi, r12
	add rax, -5
	cmp rax, rbx
	jae .L15d1d2
	cmp byte ptr [rdi + 96], 0
	mov eax, 6
	jne .L15d0ff
	jmp .L15d235
.L15d173:
	cmp eax, 23
	jne .L15d197
	movzx eax, byte ptr [rdi + 1280]
	cmp eax, 1
	je .L15d235
	cmp eax, 2
	jne .L15d197
	call br_ssl_engine_recvpld_ack
	jmp .L15d235
.L15d197:
	mov byte ptr [rdi + 96], 0
	mov dword ptr [rdi], 10
	jmp .L15d235
.L15d1a6:
	cmp byte ptr [rbx + 96], 0
	mov eax, 7
	mov rdi, rbx
	jne .L15d0ff
	jmp .L15d235
.L15d1ba:
	cmp r15d, 16385
	jb .L15d1d2
	mov eax, 5
	test cl, cl
	jne .L15d0ff
	jmp .L15d235
.L15d1d2:
	test r15d, r15d
	je .L15d217
	mov eax, r15d
	mov qword ptr [rdi + 56], 5
	mov qword ptr [rdi + 48], 5
	mov esi, 5
	mov qword ptr [rdi + 64], rax
	mov eax, 5
	movzx ecx, byte ptr [rdi + 96]
	jmp .L15cfe7
.L15d201:
	cmp byte ptr [r12 + 96], 0
	mov eax, 5
	mov rdi, r12
	jne .L15d0ff
	jmp .L15d235
.L15d217:
	vxorps xmm0, xmm0, xmm0
	vmovups xmmword ptr [r14], xmm0
	mov qword ptr [rdi + 64], 5
	movzx ecx, byte ptr [rdi + 96]
.L15d22c:
	cmp cl, 1
	jne .L15d242
	mov byte ptr [rdi + 96], 3
.L15d235:
	add rsp, 16
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
.L15d242:
	xor eax, eax
	xor esi, esi
	jmp .L15cfe7
	int3
	int3
	int3
	int3
	int3
	.size br_ssl_engine_recvrec_ack, . - br_ssl_engine_recvrec_ack
.endif

// Returns which operations the engine can do.
.ifndef FROM_C_br_ssl_engine_current_state
	.section .text.br_ssl_engine_current_state,"ax",@progbits
	.globl br_ssl_engine_current_state
	.type br_ssl_engine_current_state,@function
br_ssl_engine_current_state:
	movzx ecx, byte ptr [rdi + 96]
	test ecx, ecx
	je .L15d2c8
	mov edx, ecx
	xor eax, eax
	and dl, -2
	cmp dl, 2
	jne .L15d27a
	mov rsi, qword ptr [rdi + 88]
	cmp rsi, qword ptr [rdi + 72]
	jbe .L15d27a
	xor eax, eax
	cmp qword ptr [rdi + 16], 0
	setne al
	add eax, eax
.L15d27a:
	cmp byte ptr [rdi + 98], 0
	je .L15d2ce
.L15d280:
	test byte ptr [rdi + 1280], 1
	je .L15d2c7
	cmp dl, 2
	jne .L15d2a2
	mov rdx, qword ptr [rdi + 80]
	cmp rdx, qword ptr [rdi + 72]
	je .L15d2a2
	cmp qword ptr [rdi + 16], 0
	je .L15d2a2
	or eax, 8
.L15d2a2:
	cmp byte ptr [rdi + 99], 23
	jne .L15d2c7
	or ecx, 2
	cmp ecx, 3
	jne .L15d2c7
	mov rcx, qword ptr [rdi + 56]
	cmp rcx, qword ptr [rdi + 48]
	je .L15d2c7
	cmp qword ptr [rdi + 8], 0
	lea ecx, [rax + 16]
	cmove ecx, eax
	mov eax, ecx
.L15d2c7:
	ret
.L15d2c8:
	mov eax, 1
	ret
.L15d2ce:
	mov esi, ecx
	or esi, 2
	cmp esi, 3
	jne .L15d280
	mov rsi, qword ptr [rdi + 48]
	cmp rsi, qword ptr [rdi + 56]
	jne .L15d280
	cmp qword ptr [rdi + 8], 0
	je .L15d280
	or eax, 4
	jmp .L15d280
	int3
	int3
	.size br_ssl_engine_current_state, . - br_ssl_engine_current_state
.endif

// Closes the current outgoing record.
.ifndef FROM_C_br_ssl_engine_flush
	.section .text.br_ssl_engine_flush,"ax",@progbits
	.globl br_ssl_engine_flush
	.type br_ssl_engine_flush,@function
br_ssl_engine_flush:
	cmp byte ptr [rdi + 96], 0
	je .L15d36a
	test byte ptr [rdi + 1280], 1
	je .L15d36a
	mov rax, qword ptr [rdi + 72]
	cmp rax, qword ptr [rdi + 80]
	je .L15d36a
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rcx, qword ptr [rdi + 88]
	sub rax, rcx
	sete r8b
	test esi, esi
	mov qword ptr [rbp - 16], rax
	sete dl
	test dl, r8b
	jne .L15d364
	add rcx, qword ptr [rdi + 16]
	mov r9, qword ptr [rdi + 696]
	movzx esi, byte ptr [rdi + 100]
	movzx edx, word ptr [rdi + 104]
	lea rax, [rdi + 696]
	mov rbx, rdi
	lea r8, [rbp - 16]
	mov rdi, rax
	call qword ptr [r9 + 16]
	sub rax, qword ptr [rbx + 16]
	mov qword ptr [rbx + 72], rax
	mov qword ptr [rbx + 80], rax
	add rax, qword ptr [rbp - 16]
	mov qword ptr [rbx + 88], rax
.L15d364:
	add rsp, 8
	pop rbx
	pop rbp
.L15d36a:
	ret
	int3
	int3
	int3
	int3
	int3
	.size br_ssl_engine_flush, . - br_ssl_engine_flush
.endif

// Resets the engine for a handshake.
.ifndef FROM_C_br_ssl_engine_hs_reset
	.section .text.br_ssl_engine_hs_reset,"ax",@progbits
	.globl br_ssl_engine_hs_reset
	.type br_ssl_engine_hs_reset,@function
br_ssl_engine_hs_reset:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 24
	vxorps xmm0, xmm0, xmm0
	mov r14, rdx
	mov r15, rsi
	mov rbx, rdi
	vmovups xmmword ptr [rdi + 48], xmm0
	mov qword ptr [rdi + 64], 5
	cmp byte ptr [rdi + 96], 1
	jne .L15d3a1
	mov byte ptr [rbx + 96], 3
.L15d3a1:
	mov qword ptr [rbp - 40], 5
	lea rdi, [rbx + 696]
	lea rsi, [rbp - 40]
	lea rdx, [rbp - 32]
	mov rax, qword ptr [rbx + 32]
	add rax, -5
	mov qword ptr [rbp - 32], rax
	mov rax, qword ptr [rbx + 696]
	call qword ptr [rax + 8]
	mov rax, qword ptr [rbp - 32]
	mov rcx, qword ptr [rbp - 40]
	movzx esi, word ptr [rbx + 40]
	mov rdx, rax
	lea rdi, [rcx + rsi]
	mov qword ptr [rbx + 72], rcx
	sub rdx, rcx
	cmp rdx, rsi
	cmovbe rdi, rax
	mov qword ptr [rbx + 80], rdi
	mov qword ptr [rbx + 88], rcx
	cmp byte ptr [rbx + 96], 2
	jne .L15d401
	mov byte ptr [rbx + 96], 3
.L15d401:
	lea rax, [rbx + 2136]
	lea rdi, [rbx + 2112]
	lea rcx, [rbx + 2264]
	mov qword ptr [rbx + 2112], rax
	mov qword ptr [rbx + 2120], rcx
	call r15
	mov rdi, rbx
	xor esi, esi
	mov qword ptr [rbx + 2944], r14
	mov byte ptr [rbx + 98], 0
	mov byte ptr [rbx + 1280], 0
	mov byte ptr [rbx + 2953], 0
	call jump_handshake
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
	int3
	int3
	int3
	.size br_ssl_engine_hs_reset, . - br_ssl_engine_hs_reset
.endif

// Returns the PRF for the negotiated version and hash.
.ifndef FROM_C_br_ssl_engine_get_PRF
	.section .text.br_ssl_engine_get_PRF,"ax",@progbits
	.globl br_ssl_engine_get_PRF
	.type br_ssl_engine_get_PRF,@function
br_ssl_engine_get_PRF:
	xor eax, eax
	cmp esi, 5
	mov ecx, 3432
	sete al
	cmp word ptr [rdi + 1896], 771
	lea rax, [8*rax + 3440]
	cmovae rcx, rax
	mov rax, qword ptr [rdi + rcx]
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
	.size br_ssl_engine_get_PRF, . - br_ssl_engine_get_PRF
.endif

// Derives the master secret.
.ifndef FROM_C_br_ssl_engine_compute_master
	.section .text.br_ssl_engine_compute_master,"ax",@progbits
	.globl br_ssl_engine_compute_master
	.type br_ssl_engine_compute_master,@function
br_ssl_engine_compute_master:
	push rbp
	mov rbp, rsp
	sub rsp, 48
	mov rax, rdi
	add rdi, 1797
	mov r10d, 3432
	lea r8, [rbp - 32]
	mov r9d, 2
	mov qword ptr [rbp - 32], rdi
	lea rdi, [rax + 1829]
	mov qword ptr [rbp - 24], 32
	mov qword ptr [rbp - 16], rdi
	xor edi, edi
	cmp esi, 5
	mov qword ptr [rbp - 8], 32
	sete dil
	cmp word ptr [rax + 1896], 771
	mov qword ptr [rsp], r8
	lea r8, [rip + aMasterSecret]
	lea rsi, [8*rdi + 3440]
	lea rdi, [rax + 1900]
	cmovae r10, rsi
	mov esi, 48
	call qword ptr [rax + r10]
	add rsp, 48
	pop rbp
	ret
	.size br_ssl_engine_compute_master, . - br_ssl_engine_compute_master
.endif

// Activates CBC decryption for incoming records.
.ifndef FROM_C_br_ssl_engine_switch_cbc_in
	.section .text.br_ssl_engine_switch_cbc_in,"ax",@progbits
	.globl br_ssl_engine_switch_cbc_in
	.type br_ssl_engine_switch_cbc_in,@function
br_ssl_engine_switch_cbc_in:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 248
	movsxd rax, ecx
	mov r14, r9
	mov rbx, rdi
	mov dword ptr [rbp - 44], esi
	mov qword ptr [rbp - 56], r8
	mov r12, qword ptr [rdi + 8*rax + 3320]
	movzx eax, word ptr [rdi + 1896]
	mov ecx, dword ptr [r12 + 8]
	cmp ax, 769
	jbe .L15d553
	xor r13d, r13d
	jmp .L15d557
.L15d553:
	mov r13d, dword ptr [r8 + 8]
.L15d557:
	mov esi, 1800
	mov r10d, 3432
	bextr r15d, ecx, esi
	lea rcx, [r14 + r15]
	lea rsi, [r13 + rcx]
	lea rcx, [rbx + 1829]
	mov qword ptr [rbp - 96], rcx
	lea rcx, [rbx + 1797]
	mov qword ptr [rbp - 88], 32
	mov qword ptr [rbp - 80], rcx
	xor ecx, ecx
	cmp edx, 5
	mov qword ptr [rbp - 72], 32
	lea rdx, [rbx + 1900]
	sete cl
	cmp ax, 771
	lea rax, [8*rcx + 3440]
	cmovae r10, rax
	add rsi, rsi
	sub rsp, 8
	lea rax, [rbp - 96]
	lea r8, [rip + aKeyExpansion]
	lea rdi, [rbp - 288]
	mov ecx, 48
	mov r9d, 2
	push rax
	call qword ptr [rbx + r10]
	add rsp, 16
	xor edx, edx
	cmp dword ptr [rbp - 44], 0
	mov r10, r13
	mov rsi, r15
	lea rax, [rbp + 2*r15 - 288]
	lea rcx, [r14 + r15]
	lea rdi, [rbx + 112]
	lea rcx, [rbp + 2*rcx - 288]
	cmove rsi, rdx
	cmove r10, rdx
	cmovne rdx, r14
	add rdx, rax
	mov rax, qword ptr [rbx + 3528]
	add r10, rcx
	test r13, r13
	lea r9, [rbp + rsi - 288]
	cmove r10, r13
	sub rsp, 8
	mov rsi, qword ptr [rbp - 56]
	mov rcx, r14
	mov r8, r12
	push r10
	push r15
	push r15
	call qword ptr [rax + 24]
	add rsp, 32
	mov byte ptr [rbx + 97], 1
	add rsp, 248
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	int3
	.size br_ssl_engine_switch_cbc_in, . - br_ssl_engine_switch_cbc_in
.endif

// Activates CBC encryption for outgoing records.
.ifndef FROM_C_br_ssl_engine_switch_cbc_out
	.section .text.br_ssl_engine_switch_cbc_out,"ax",@progbits
	.globl br_ssl_engine_switch_cbc_out
	.type br_ssl_engine_switch_cbc_out,@function
br_ssl_engine_switch_cbc_out:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 248
	movsxd rax, ecx
	mov rbx, r9
	mov r13, rdi
	mov dword ptr [rbp - 44], esi
	mov qword ptr [rbp - 56], r8
	mov r15, qword ptr [rdi + 8*rax + 3320]
	movzx eax, word ptr [rdi + 1896]
	mov ecx, dword ptr [r15 + 8]
	cmp ax, 769
	jbe .L15d6a2
	xor r12d, r12d
	jmp .L15d6a6
.L15d6a2:
	mov r12d, dword ptr [r8 + 8]
.L15d6a6:
	mov esi, 1800
	mov r10d, 3432
	bextr r14d, ecx, esi
	lea rcx, [rbx + r14]
	lea rsi, [r12 + rcx]
	lea rcx, [r13 + 1829]
	mov qword ptr [rbp - 96], rcx
	lea rcx, [r13 + 1797]
	mov qword ptr [rbp - 88], 32
	mov qword ptr [rbp - 80], rcx
	xor ecx, ecx
	cmp edx, 5
	mov qword ptr [rbp - 72], 32
	lea rdx, [r13 + 1900]
	sete cl
	cmp ax, 771
	lea rax, [8*rcx + 3440]
	cmovae r10, rax
	add rsi, rsi
	sub rsp, 8
	lea r11, [rbp - 96]
	lea r8, [rip + aKeyExpansion]
	lea rdi, [rbp - 288]
	mov ecx, 48
	mov r9d, 2
	push r11
	call qword ptr [r13 + r10]
	add rsp, 16
	xor edx, edx
	cmp dword ptr [rbp - 44], 0
	mov r10d, 0
	mov esi, 0
	lea rax, [rbp + 2*r14 - 288]
	lea rcx, [rbx + r14]
	lea rcx, [rbp + 2*rcx - 288]
	cmove rdx, rbx
	cmove rsi, r14
	cmove r10, r12
	add rdx, rax
	mov rax, qword ptr [r13 + 3536]
	add r10, rcx
	test r12, r12
	lea r9, [rbp + rsi - 288]
	cmove r10, r12
	add r13, 696
	sub rsp, 8
	mov rsi, qword ptr [rbp - 56]
	mov rdi, r13
	mov rcx, rbx
	mov r8, r15
	push r10
	push r14
	push r14
	call qword ptr [rax + 24]
	add rsp, 280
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
	.size br_ssl_engine_switch_cbc_out, . - br_ssl_engine_switch_cbc_out
.endif

// Activates GCM for incoming records.
.ifndef FROM_C_br_ssl_engine_switch_gcm_in
	.section .text.br_ssl_engine_switch_gcm_in,"ax",@progbits
	.globl br_ssl_engine_switch_gcm_in
	.type br_ssl_engine_switch_gcm_in,@function
br_ssl_engine_switch_gcm_in:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 128
	lea rax, [rdi + 1829]
	mov r15, rcx
	mov r10d, 3432
	lea rcx, [rbp - 64]
	mov r12d, esi
	mov r14, r8
	lea rsi, [r8 + r8 + 8]
	mov rbx, rdi
	lea r8, [rip + aKeyExpansion]
	mov r9d, 2
	mov qword ptr [rbp - 64], rax
	lea rax, [rdi + 1797]
	mov qword ptr [rbp - 56], 32
	mov qword ptr [rbp - 48], rax
	xor eax, eax
	cmp edx, 5
	mov qword ptr [rbp - 40], 32
	lea rdx, [rdi + 1900]
	sete al
	cmp word ptr [rdi + 1896], 771
	mov qword ptr [rsp], rcx
	lea rdi, [rbp - 144]
	mov ecx, 48
	lea rax, [8*rax + 3440]
	cmovae r10, rax
	call qword ptr [rbx + r10]
	xor eax, eax
	xor ecx, ecx
	test r12d, r12d
	mov r8, qword ptr [rbx + 3504]
	mov r12, qword ptr [rbx + 3544]
	lea rsi, [rbp + 2*r14 - 144]
	lea rdi, [rbx + 112]
	setne cl
	cmovne rax, r14
	lea r9, [rsi + 4*rcx]
	lea rdx, [rbp + rax - 144]
	mov rsi, r15
	mov rcx, r14
	call qword ptr [r12 + 24]
	mov byte ptr [rbx + 97], 1
	add rsp, 128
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
	.size br_ssl_engine_switch_gcm_in, . - br_ssl_engine_switch_gcm_in
.endif

// Activates GCM for outgoing records.
.ifndef FROM_C_br_ssl_engine_switch_gcm_out
	.section .text.br_ssl_engine_switch_gcm_out,"ax",@progbits
	.globl br_ssl_engine_switch_gcm_out
	.type br_ssl_engine_switch_gcm_out,@function
br_ssl_engine_switch_gcm_out:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 128
	lea rax, [rdi + 1829]
	mov r14, rcx
	mov r10d, 3432
	lea rcx, [rbp - 64]
	mov r12d, esi
	mov rbx, r8
	lea rsi, [r8 + r8 + 8]
	mov r15, rdi
	lea r8, [rip + aKeyExpansion]
	mov r9d, 2
	mov qword ptr [rbp - 64], rax
	lea rax, [rdi + 1797]
	mov qword ptr [rbp - 56], 32
	mov qword ptr [rbp - 48], rax
	xor eax, eax
	cmp edx, 5
	mov qword ptr [rbp - 40], 32
	lea rdx, [rdi + 1900]
	sete al
	cmp word ptr [rdi + 1896], 771
	mov qword ptr [rsp], rcx
	lea rdi, [rbp - 144]
	mov ecx, 48
	lea rax, [8*rax + 3440]
	cmovae r10, rax
	call qword ptr [r15 + r10]
	xor eax, eax
	xor ecx, ecx
	test r12d, r12d
	mov r8, qword ptr [r15 + 3504]
	mov r12, qword ptr [r15 + 3552]
	lea rsi, [rbp + 2*rbx - 144]
	sete cl
	cmove rax, rbx
	add r15, 696
	lea r9, [rsi + 4*rcx]
	lea rdx, [rbp + rax - 144]
	mov rdi, r15
	mov rsi, r14
	mov rcx, rbx
	call qword ptr [r12 + 24]
	add rsp, 128
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	int3
	int3
	int3
	.size br_ssl_engine_switch_gcm_out, . - br_ssl_engine_switch_gcm_out
.endif

// Activates ChaCha20-Poly1305 for incoming records.
.ifndef FROM_C_br_ssl_engine_switch_chapol_in
	.section .text.br_ssl_engine_switch_chapol_in,"ax",@progbits
	.globl br_ssl_engine_switch_chapol_in
	.type br_ssl_engine_switch_chapol_in,@function
br_ssl_engine_switch_chapol_in:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 144
	lea rax, [rdi + 1829]
	mov r10d, 3432
	lea rcx, [rbp - 48]
	mov r14d, esi
	mov rbx, rdi
	lea r8, [rip + aKeyExpansion]
	mov esi, 88
	mov r9d, 2
	mov qword ptr [rbp - 48], rax
	lea rax, [rdi + 1797]
	mov qword ptr [rbp - 40], 32
	mov qword ptr [rbp - 32], rax
	xor eax, eax
	cmp edx, 5
	mov qword ptr [rbp - 24], 32
	lea rdx, [rdi + 1900]
	sete al
	cmp word ptr [rdi + 1896], 771
	mov qword ptr [rsp], rcx
	lea rdi, [rbp - 144]
	mov ecx, 48
	lea rax, [8*rax + 3440]
	cmovae r10, rax
	call qword ptr [rbx + r10]
	xor eax, eax
	test r14d, r14d
	mov r14, qword ptr [rbx + 3560]
	mov rsi, qword ptr [rbx + 3512]
	mov rdx, qword ptr [rbx + 3520]
	lea rcx, [rbp - 80]
	lea r8, [rbp - 68]
	lea rdi, [rbx + 112]
	setne al
	cmove r8, rcx
	shl eax, 5
	lea rcx, [rbp + rax - 144]
	call qword ptr [r14 + 24]
	mov byte ptr [rbx + 97], 1
	add rsp, 144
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
	.size br_ssl_engine_switch_chapol_in, . - br_ssl_engine_switch_chapol_in
.endif

// Activates ChaCha20-Poly1305 for outgoing records.
.ifndef FROM_C_br_ssl_engine_switch_chapol_out
	.section .text.br_ssl_engine_switch_chapol_out,"ax",@progbits
	.globl br_ssl_engine_switch_chapol_out
	.type br_ssl_engine_switch_chapol_out,@function
br_ssl_engine_switch_chapol_out:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 144
	lea rax, [rdi + 1829]
	mov r10d, 3432
	lea rcx, [rbp - 48]
	mov r14d, esi
	mov rbx, rdi
	lea r8, [rip + aKeyExpansion]
	mov esi, 88
	mov r9d, 2
	mov qword ptr [rbp - 48], rax
	lea rax, [rdi + 1797]
	mov qword ptr [rbp - 40], 32
	mov qword ptr [rbp - 32], rax
	xor eax, eax
	cmp edx, 5
	mov qword ptr [rbp - 24], 32
	lea rdx, [rdi + 1900]
	sete al
	cmp word ptr [rdi + 1896], 771
	mov qword ptr [rsp], rcx
	lea rdi, [rbp - 144]
	mov ecx, 48
	lea rax, [8*rax + 3440]
	cmovae r10, rax
	call qword ptr [rbx + r10]
	xor eax, eax
	test r14d, r14d
	mov r14, qword ptr [rbx + 3568]
	mov rsi, qword ptr [rbx + 3512]
	mov rdx, qword ptr [rbx + 3520]
	lea rcx, [rbp - 68]
	lea r8, [rbp - 80]
	lea rdi, [rbx + 696]
	sete al
	cmove r8, rcx
	shl eax, 5
	lea rcx, [rbp + rax - 144]
	call qword ptr [r14 + 24]
	add rsp, 144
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
	.size br_ssl_engine_switch_chapol_out, . - br_ssl_engine_switch_chapol_out
.endif

// Activates CCM for incoming records.
.ifndef FROM_C_br_ssl_engine_switch_ccm_in
	.section .text.br_ssl_engine_switch_ccm_in,"ax",@progbits
	.globl br_ssl_engine_switch_ccm_in
	.type br_ssl_engine_switch_ccm_in,@function
br_ssl_engine_switch_ccm_in:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 136
	lea rax, [rdi + 1829]
	mov r12, rcx
	mov r10d, 3432
	lea rcx, [rbp - 80]
	mov rbx, r9
	mov r13d, esi
	mov r15, r8
	lea rsi, [r8 + r8 + 8]
	mov r14, rdi
	lea r8, [rip + aKeyExpansion]
	mov r9d, 2
	mov qword ptr [rbp - 80], rax
	lea rax, [rdi + 1797]
	mov qword ptr [rbp - 72], 32
	mov qword ptr [rbp - 64], rax
	xor eax, eax
	cmp edx, 5
	mov qword ptr [rbp - 56], 32
	lea rdx, [rdi + 1900]
	sete al
	cmp word ptr [rdi + 1896], 771
	mov qword ptr [rsp], rcx
	lea rdi, [rbp - 160]
	mov ecx, 48
	lea rax, [8*rax + 3440]
	cmovae r10, rax
	call qword ptr [r14 + r10]
	xor eax, eax
	xor ecx, ecx
	test r13d, r13d
	mov r13, qword ptr [r14 + 3576]
	lea rsi, [rbp + 2*r15 - 160]
	lea rdi, [r14 + 112]
	mov r9, rbx
	setne cl
	cmovne rax, r15
	lea r8, [rsi + 4*rcx]
	lea rdx, [rbp + rax - 160]
	mov rsi, r12
	mov rcx, r15
	call qword ptr [r13 + 24]
	mov byte ptr [r14 + 97], 1
	add rsp, 136
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	int3
	int3
	.size br_ssl_engine_switch_ccm_in, . - br_ssl_engine_switch_ccm_in
.endif

// Activates CCM for outgoing records.
.ifndef FROM_C_br_ssl_engine_switch_ccm_out
	.section .text.br_ssl_engine_switch_ccm_out,"ax",@progbits
	.globl br_ssl_engine_switch_ccm_out
	.type br_ssl_engine_switch_ccm_out,@function
br_ssl_engine_switch_ccm_out:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 136
	lea rax, [rdi + 1829]
	mov r15, rcx
	mov r10d, 3432
	lea rcx, [rbp - 80]
	mov rbx, r9
	mov r13d, esi
	mov r14, r8
	lea rsi, [r8 + r8 + 8]
	mov r12, rdi
	lea r8, [rip + aKeyExpansion]
	mov r9d, 2
	mov qword ptr [rbp - 80], rax
	lea rax, [rdi + 1797]
	mov qword ptr [rbp - 72], 32
	mov qword ptr [rbp - 64], rax
	xor eax, eax
	cmp edx, 5
	mov qword ptr [rbp - 56], 32
	lea rdx, [rdi + 1900]
	sete al
	cmp word ptr [rdi + 1896], 771
	mov qword ptr [rsp], rcx
	lea rdi, [rbp - 160]
	mov ecx, 48
	lea rax, [8*rax + 3440]
	cmovae r10, rax
	call qword ptr [r12 + r10]
	xor eax, eax
	xor ecx, ecx
	test r13d, r13d
	mov r13, qword ptr [r12 + 3584]
	lea rsi, [rbp + 2*r14 - 160]
	mov r9, rbx
	sete cl
	cmove rax, r14
	add r12, 696
	lea r8, [rsi + 4*rcx]
	lea rdx, [rbp + rax - 160]
	mov rdi, r12
	mov rsi, r15
	mov rcx, r14
	call qword ptr [r13 + 24]
	add rsp, 136
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size br_ssl_engine_switch_ccm_out, . - br_ssl_engine_switch_ccm_out
.endif

// Sets up the HMAC random generator.
.ifndef FROM_C_br_hmac_drbg_init
	.section .text.br_hmac_drbg_init,"ax",@progbits
	.globl br_hmac_drbg_init
	.type br_hmac_drbg_init,@function
br_hmac_drbg_init:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	lea rax, [rip + online_crypto_data_a3ab48]
	mov qword ptr [rbp - 48], rcx
	mov ecx, 1800
	mov rbx, qword ptr [rip + memset_ptr]
	mov r14, rdx
	mov r15, rsi
	mov r12, rdi
	mov qword ptr [rdi], rax
	add rdi, 8
	bextr r13d, dword ptr [rsi + 8], ecx
	xor esi, esi
	mov rdx, r13
	call rbx
	lea rdi, [r12 + 72]
	mov esi, 1
	mov rdx, r13
	call rbx
	mov rdx, qword ptr [rbp - 48]
	mov qword ptr [r12 + 136], r15
	mov rdi, r12
	mov rsi, r14
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	.byte 0xe9,0x0a,0x00,0x00,0x00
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
	.size br_hmac_drbg_init, . - br_hmac_drbg_init
.endif

// Mixes seed data into the generator.
.ifndef FROM_C_br_hmac_drbg_update
	.section .text.br_hmac_drbg_update,"ax",@progbits
	.globl br_hmac_drbg_update
	.type br_hmac_drbg_update,@function
br_hmac_drbg_update:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 472
	mov r12, qword ptr [rdi + 136]
	mov eax, 1800
	lea r15, [rbp - 224]
	mov qword ptr [rbp - 56], rdx
	mov qword ptr [rbp - 72], rsi
	lea rdx, [rdi + 8]
	mov rbx, rdi
	mov rdi, r15
	mov qword ptr [rbp - 64], rdx
	bextr r14d, dword ptr [r12 + 8], eax
	mov rsi, r12
	mov rcx, r14
	mov qword ptr [rbp - 88], r14
	.byte 0x67,0xe8,0x2c,0xe1,0xff,0xff
	lea r13, [rbp - 504]
	mov rsi, r15
	xor edx, edx
	mov rdi, r13
	.byte 0x67,0xe8,0x77,0xe4,0xff,0xff
	lea r15, [rip + br_hmac_update]
	add rbx, 72
	mov rdi, r13
	mov rdx, r14
	mov rsi, rbx
	call r15
	lea rsi, [rbp - 41]
	mov edx, 1
	mov rdi, r13
	mov byte ptr [rbp - 41], 0
	call r15
	mov rsi, qword ptr [rbp - 72]
	mov rdx, qword ptr [rbp - 56]
	mov rdi, r13
	call r15
	mov r15, qword ptr [rbp - 64]
	lea r14, [rip + br_hmac_out]
	mov rdi, r13
	mov rsi, r15
	call r14
	mov rdx, r15
	mov r15, qword ptr [rbp - 88]
	lea rdi, [rbp - 224]
	mov rsi, r12
	mov qword ptr [rbp - 80], r12
	mov rcx, r15
	.byte 0x67,0xe8,0xad,0xe0,0xff,0xff
	mov rdi, r13
	lea rsi, [rbp - 224]
	xor edx, edx
	.byte 0x67,0xe8,0xfb,0xe3,0xff,0xff
	mov rdi, r13
	mov rsi, rbx
	mov rdx, r15
	.byte 0x67,0xe8,0x7c,0xe4,0xff,0xff
	mov rdi, r13
	mov rsi, rbx
	call r14
	cmp qword ptr [rbp - 56], 0
	je .L15df67
	lea rax, [rip + br_hmac_init]
	lea rsi, [rbp - 224]
	mov rdi, r13
	xor edx, edx
	call rax
	lea r14, [rip + br_hmac_update]
	mov rdi, r13
	mov rsi, rbx
	mov rdx, r15
	call r14
	lea rsi, [rbp - 41]
	mov edx, 1
	mov rdi, r13
	mov byte ptr [rbp - 41], 1
	call r14
	mov rsi, qword ptr [rbp - 72]
	mov rdx, qword ptr [rbp - 56]
	mov rdi, r13
	call r14
	mov r12, qword ptr [rbp - 64]
	lea rax, [rip + br_hmac_out]
	mov rdi, r13
	mov rsi, r12
	call rax
	mov rsi, qword ptr [rbp - 80]
	lea r14, [rbp - 224]
	mov rdx, r12
	mov rcx, r15
	mov rdi, r14
	.byte 0x67,0xe8,0x02,0xe0,0xff,0xff
	mov rdi, r13
	mov rsi, r14
	xor edx, edx
	.byte 0x67,0xe8,0x54,0xe3,0xff,0xff
	mov rdi, r13
	mov rsi, rbx
	mov rdx, r15
	.byte 0x67,0xe8,0xd5,0xe3,0xff,0xff
	mov rdi, r13
	mov rsi, rbx
	.byte 0x67,0xe8,0xd9,0xe3,0xff,0xff
.L15df67:
	add rsp, 472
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
	.size br_hmac_drbg_update, . - br_hmac_drbg_update
.endif

// Produces random bytes.
.ifndef FROM_C_br_hmac_drbg_generate
	.section .text.br_hmac_drbg_generate,"ax",@progbits
	.globl br_hmac_drbg_generate
	.type br_hmac_drbg_generate,@function
br_hmac_drbg_generate:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 456
	mov r15, rsi
	mov rsi, qword ptr [rdi + 136]
	mov eax, 1800
	mov r13, rdx
	lea rdx, [rdi + 8]
	mov qword ptr [rbp - 56], rdi
	lea rdi, [rbp - 216]
	mov qword ptr [rbp - 64], rdx
	bextr r12d, dword ptr [rsi + 8], eax
	mov qword ptr [rbp - 72], rsi
	mov rcx, r12
	.byte 0x67,0xe8,0x74,0xdf,0xff,0xff
	test r13, r13
	je .L15e045
	mov rax, qword ptr [rbp - 56]
	add rax, 72
	mov qword ptr [rbp - 80], rax
	mov rbx, qword ptr [rbp - 80]
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L15dff0:
	lea r14, [rbp - 496]
	lea rsi, [rbp - 216]
	xor edx, edx
	mov rdi, r14
	.byte 0x67,0xe8,0x97,0xe2,0xff,0xff
	mov rdi, r14
	mov rsi, rbx
	mov rdx, r12
	.byte 0x67,0xe8,0x18,0xe3,0xff,0xff
	mov rdi, r14
	mov rsi, rbx
	.byte 0x67,0xe8,0x1c,0xe3,0xff,0xff
	cmp r13, r12
	mov r14, r12
	mov rdi, r15
	mov rsi, rbx
	cmovb r14, r13
	mov rdx, r14
	call qword ptr [rip + memcpy_ptr]
	add r15, r14
	sub r13, r14
	jne .L15dff0
.L15e045:
	lea r15, [rbp - 496]
	lea rsi, [rbp - 216]
	xor edx, edx
	mov rdi, r15
	.byte 0x67,0xe8,0x42,0xe2,0xff,0xff
	mov r14, qword ptr [rbp - 56]
	lea rbx, [rip + br_hmac_update]
	mov rdi, r15
	mov rdx, r12
	add r14, 72
	mov rsi, r14
	call rbx
	lea rsi, [rbp - 41]
	mov edx, 1
	mov rdi, r15
	mov byte ptr [rbp - 41], 0
	call rbx
	mov rbx, qword ptr [rbp - 64]
	lea r13, [rip + br_hmac_out]
	mov rdi, r15
	mov rsi, rbx
	call r13
	mov rsi, qword ptr [rbp - 72]
	lea rdi, [rbp - 216]
	mov rdx, rbx
	mov rcx, r12
	.byte 0x67,0xe8,0x8b,0xde,0xff,0xff
	mov rdi, r15
	lea rsi, [rbp - 216]
	xor edx, edx
	.byte 0x67,0xe8,0xd9,0xe1,0xff,0xff
	mov rdi, r15
	mov rsi, r14
	mov rdx, r12
	.byte 0x67,0xe8,0x5a,0xe2,0xff,0xff
	mov rdi, r15
	mov rsi, r14
	call r13
	add rsp, 456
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
	.size br_hmac_drbg_generate, . - br_hmac_drbg_generate
.endif

// Picks the system entropy source.
.ifndef FROM_C_br_prng_seeder_system
	.section .text.br_prng_seeder_system,"ax",@progbits
	.globl br_prng_seeder_system
	.type br_prng_seeder_system,@function
br_prng_seeder_system:
	xor eax, eax
	xchg rsi, rbx
	cpuid
	xchg rsi, rbx
	test eax, eax
	je .L15e123
	mov eax, 1
	xchg rsi, rbx
	cpuid
	xchg rsi, rbx
	test ecx, 1073741824
	jne .L15e138
.L15e123:
	lea rax, [rip + seeder_urandom]
	test rdi, rdi
	je .L15e14e
	lea rcx, [rip + aUrandom]
	jmp .L15e14b
.L15e138:
	lea rax, [rip + seeder_rdrand]
	test rdi, rdi
	je .L15e14e
	lea rcx, [rip + aRdrand]
.L15e14b:
	mov qword ptr [rdi], rcx
.L15e14e:
	ret
	int3
	.size br_prng_seeder_system, . - br_prng_seeder_system
.endif

// Seeds from the RDRAND instruction.
.ifndef FROM_C_seeder_rdrand
	.section .text.seeder_rdrand,"ax",@progbits
	.globl seeder_rdrand
	.type seeder_rdrand,@function
seeder_rdrand:
	push rbp
	mov rbp, rsp
	sub rsp, 32
	mov rax, -4
	jmp .L15e182
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L15e170:
	mov dword ptr [rbp + rax - 28], ecx
	add rax, 4
	cmp rax, 28
	jae .L15e273
.L15e182:
	rdrand ecx
	setb dl
	mov esi, ecx
	dec esi
	cmp esi, -2
	setb sil
	test dl, sil
	jne .L15e170
	rdrand ecx
	setb dl
	mov esi, ecx
	dec esi
	cmp esi, -2
	setb sil
	test dl, sil
	jne .L15e170
	rdrand ecx
	setb dl
	mov esi, ecx
	dec esi
	cmp esi, -2
	setb sil
	test dl, sil
	jne .L15e170
	rdrand ecx
	setb dl
	mov esi, ecx
	dec esi
	cmp esi, -2
	setb sil
	test dl, sil
	jne .L15e170
	rdrand ecx
	setb dl
	mov esi, ecx
	dec esi
	cmp esi, -2
	setb sil
	test dl, sil
	jne .L15e170
	rdrand ecx
	setb dl
	mov esi, ecx
	dec esi
	cmp esi, -2
	setb sil
	test dl, sil
	jne .L15e170
	rdrand ecx
	setb dl
	mov esi, ecx
	dec esi
	cmp esi, -2
	setb sil
	test dl, sil
	jne .L15e170
	rdrand ecx
	setb dl
	mov esi, ecx
	dec esi
	cmp esi, -2
	setb sil
	test dl, sil
	jne .L15e170
	rdrand ecx
	setb dl
	mov esi, ecx
	dec esi
	cmp esi, -2
	setb sil
	test dl, sil
	jne .L15e170
	rdrand ecx
	jae .L15e269
	lea edx, [rcx - 1]
	cmp edx, -3
	jbe .L15e170
.L15e269:
	add rsp, 32
	pop rbp
	.byte 0xe9,0x1d,0x00,0x00,0x00
.L15e273:
	mov rax, qword ptr [rdi]
	lea rsi, [rbp - 32]
	mov edx, 32
	call qword ptr [rax + 24]
	mov eax, 1
	add rsp, 32
	pop rbp
	ret
	int3
	int3
	int3
	.size seeder_rdrand, . - seeder_rdrand
.endif

// Seeds from /dev/urandom.
.ifndef FROM_C_seeder_urandom
	.section .text.seeder_urandom,"ax",@progbits
	.globl seeder_urandom
	.type seeder_urandom,@function
seeder_urandom:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	mov rbx, rdi
	lea rdi, [rip + aDevUrandom]
	xor esi, esi
	xor eax, eax
	xor r15d, r15d
	call qword ptr [rip + open_ptr]
	test eax, eax
	js .L15e341
	mov r15, qword ptr [rip + read_ptr]
	mov r13, qword ptr [rip + __error_ptr]
	mov r14d, eax
	xor r12d, r12d
	jmp .L15e2e9
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L15e2e0:
	add r12, rax
.L15e2e3:
	cmp r12, 32
	jae .L15e317
.L15e2e9:
	mov edx, 32
	lea rsi, [rbp + r12 - 80]
	mov edi, r14d
	sub rdx, r12
	call r15
	test rax, rax
	jns .L15e2e0
	call r13
	cmp dword ptr [rax], 4
	je .L15e2e3
	mov edi, r14d
	call qword ptr [rip + close_ptr]
	xor r15d, r15d
	jmp .L15e341
.L15e317:
	mov edi, r14d
	call qword ptr [rip + close_ptr]
	xor r15d, r15d
	cmp r12, 32
	jne .L15e341
	mov rax, qword ptr [rbx]
	lea rsi, [rbp - 80]
	mov edx, 32
	mov rdi, rbx
	call qword ptr [rax + 24]
	mov r15d, 1
.L15e341:
	mov eax, r15d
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
	.size seeder_urandom, . - seeder_urandom
.endif

// Selects the AES CBC implementations.
.ifndef FROM_C_br_ssl_engine_set_default_aes_cbc
	.section .text.br_ssl_engine_set_default_aes_cbc,"ax",@progbits
	.globl br_ssl_engine_set_default_aes_cbc
	.type br_ssl_engine_set_default_aes_cbc,@function
br_ssl_engine_set_default_aes_cbc:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	lea rax, [rip + online_crypto_data_a3ad98]
	lea rcx, [rip + online_crypto_data_a3adb8]
	mov rbx, rdi
	mov qword ptr [rdi + 3528], rax
	mov qword ptr [rdi + 3536], rcx
	.byte 0x67,0xe8,0xf4,0x01,0x01,0x00
	mov r14, rax
	.byte 0x67,0xe8,0xdb,0xf5,0x00,0x00
	test r14, r14
	setne cl
	test rax, rax
	setne dl
	test cl, dl
	jne .L15e3b3
	lea r14, [rip + online_crypto_data_a3aeb8]
	lea rax, [rip + online_crypto_data_a3ae98]
.L15e3b3:
	mov qword ptr [rbx + 3456], r14
	mov qword ptr [rbx + 3464], rax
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
	.size br_ssl_engine_set_default_aes_cbc, . - br_ssl_engine_set_default_aes_cbc
.endif

// Selects the AES CCM implementations.
.ifndef FROM_C_br_ssl_engine_set_default_aes_ccm
	.section .text.br_ssl_engine_set_default_aes_ccm,"ax",@progbits
	.globl br_ssl_engine_set_default_aes_ccm
	.type br_ssl_engine_set_default_aes_ccm,@function
br_ssl_engine_set_default_aes_ccm:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	lea rax, [rip + online_crypto_data_a3add8]
	lea rcx, [rip + online_crypto_data_a3adf8]
	mov rbx, rdi
	mov qword ptr [rdi + 3576], rax
	mov qword ptr [rdi + 3584], rcx
	.byte 0x67,0xe8,0x75,0x07,0x01,0x00
	test rax, rax
	jne .L15e407
	lea rax, [rip + online_crypto_data_a3aef8]
.L15e407:
	mov qword ptr [rbx + 3480], rax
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
	int3
	int3
	.size br_ssl_engine_set_default_aes_ccm, . - br_ssl_engine_set_default_aes_ccm
.endif

// Selects the AES GCM implementations.
.ifndef FROM_C_br_ssl_engine_set_default_aes_gcm
	.section .text.br_ssl_engine_set_default_aes_gcm,"ax",@progbits
	.globl br_ssl_engine_set_default_aes_gcm
	.type br_ssl_engine_set_default_aes_gcm,@function
br_ssl_engine_set_default_aes_gcm:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	lea rax, [rip + online_crypto_data_a3ae58]
	lea rcx, [rip + online_crypto_data_a3ae78]
	mov rbx, rdi
	mov qword ptr [rdi + 3544], rax
	mov qword ptr [rdi + 3552], rcx
	.byte 0x67,0xe8,0xe5,0x02,0x01,0x00
	test rax, rax
	jne .L15e457
	lea rax, [rip + online_crypto_data_a3aed8]
.L15e457:
	mov qword ptr [rbx + 3472], rax
	.byte 0x67,0xe8,0x1c,0x00,0x00,0x00
	test rax, rax
	jne .L15e470
	lea rax, [rip + br_ghash_ctmul64]
.L15e470:
	mov qword ptr [rbx + 3504], rax
	add rsp, 8
	pop rbx
	pop rbp
	ret
	int3
	int3
	.size br_ssl_engine_set_default_aes_gcm, . - br_ssl_engine_set_default_aes_gcm
.endif

// Returns the carry-less multiply GHASH if supported.
.ifndef FROM_C_br_ghash_pclmul_get
	.section .text.br_ghash_pclmul_get,"ax",@progbits
	.globl br_ghash_pclmul_get
	.type br_ghash_pclmul_get,@function
br_ghash_pclmul_get:
	xor eax, eax
	xchg rsi, rbx
	cpuid
	xchg rsi, rbx
	test eax, eax
	je .L15e4a0
	mov eax, 1
	xchg rsi, rbx
	cpuid
	xchg rsi, rbx
	test cl, 2
	jne .L15e4a3
.L15e4a0:
	xor eax, eax
	ret
.L15e4a3:
	lea rax, [rip + br_ghash_pclmul]
	ret
	int3
	int3
	int3
	int3
	int3
	.size br_ghash_pclmul_get, . - br_ghash_pclmul_get
.endif

// GHASH using carry-less multiply.
.ifndef FROM_C_br_ghash_pclmul
	.section .text.br_ghash_pclmul,"ax",@progbits
	.globl br_ghash_pclmul
	.type br_ghash_pclmul,@function
br_ghash_pclmul:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 104
	mov r12d, ecx
	mov rax, rsi
	mov rsi, rcx
	mov r15, rcx
	mov r14, rdx
	and r12d, 63
	and rsi, -64
	shr r15, 6
	lea r13, [r12 + 15]
	add rsi, rdx
	mov ebx, r13d
	shr ebx, 4
	test cl, 15
	je .L15e533
	lea rcx, [rbp - 144]
	mov qword ptr [rbp - 80], rdi
	mov rdx, r12
	mov qword ptr [rbp - 64], rax
	mov rdi, rcx
	call qword ptr [rip + memcpy_ptr]
	and r13d, -16
	lea rdi, [rbp + r12 - 144]
	xor esi, esi
	sub r13, r12
	mov rdx, r13
	call qword ptr [rip + memset_ptr]
	mov rax, qword ptr [rbp - 64]
	mov rdi, qword ptr [rbp - 80]
	lea rsi, [rbp - 144]
.L15e533:
	vmovdqu xmm1, xmmword ptr [rax]
	vmovdqu xmm0, xmmword ptr [rdi]
	vmovdqa xmm2, xmmword ptr [rip + block_ab8d60]
	movabs rax, 9223372036854775807
	vpshufb xmm5, xmm0, xmm2
	vpshufb xmm0, xmm1, xmm2
	vpshufd xmm1, xmm0, 14
	vpxor xmm1, xmm1, xmm0
	test r15, r15
	je .L15e9c6
	vmovdqa xmm3, xmm0
	pclmulqdq xmm3, xmm0, 17
	vpshufd xmm6, xmm3, 14
	vmovdqa xmm4, xmm0
	pclmulqdq xmm4, xmm0, 0
	vpsrlq xmm8, xmm3, 63
	vpshufd xmm7, xmm4, 14
	vpaddq xmm3, xmm3, xmm3
	vpaddq xmm10, xmm4, xmm4
	vpsrlq xmm9, xmm4, 63
	vpaddq xmm6, xmm6, xmm6
	vpsrlq xmm13, xmm10, 7
	vpsrlq xmm12, xmm10, 2
	vpor xmm6, xmm8, xmm6
	vpsrlq xmm8, xmm7, 63
	vpaddq xmm7, xmm7, xmm7
	vpor xmm3, xmm8, xmm3
	vmovdqa xmm8, xmmword ptr [rip + block_ab5910]
	vpor xmm7, xmm9, xmm7
	vpand xmm11, xmm8, xmm4
	vpxor xmm11, xmm11, xmm13
	vpxor xmm11, xmm11, xmm12
	vpsllq xmm12, xmm4, 63
	vpsllq xmm4, xmm4, 58
	vpxor xmm4, xmm12, xmm4
	vpxor xmm4, xmm4, xmm7
	vpsrlq xmm12, xmm4, 1
	vpsrlq xmm13, xmm4, 2
	vpxor xmm12, xmm13, xmm12
	vpsrlq xmm13, xmm4, 7
	vpxor xmm6, xmm13, xmm6
	vpxor xmm6, xmm12, xmm6
	vpxor xmm4, xmm6, xmm4
	vpsllq xmm6, xmm9, 63
	vpxor xmm3, xmm3, xmm6
	vpsllq xmm6, xmm7, 62
	vpsllq xmm7, xmm7, 57
	vpxor xmm6, xmm7, xmm6
	vpxor xmm3, xmm11, xmm3
	vmovdqa xmm7, xmm1
	vpxor xmm3, xmm3, xmm6
	vpxor xmm6, xmm10, xmm3
	vpxor xmm9, xmm4, xmm6
	vpunpcklqdq xmm3, xmm6, xmm4
	vmovdqa xmm4, xmm0
	pclmulqdq xmm4, xmm3, 17
	vmovdqa xmm6, xmm0
	pclmulqdq xmm6, xmm3, 0
	pclmulqdq xmm7, xmm9, 0
	vpxor xmm7, xmm4, xmm7
	vpaddq xmm11, xmm6, xmm6
	vpand xmm12, xmm8, xmm6
	vpxor xmm7, xmm7, xmm6
	vmovdqa xmmword ptr [rbp - 80], xmm9
	vpshufd xmm9, xmm4, 14
	vpsrlq xmm14, xmm11, 7
	vpsrlq xmm13, xmm11, 2
	vpshufd xmm10, xmm7, 14
	vpaddq xmm9, xmm9, xmm9
	vpxor xmm12, xmm12, xmm14
	vpxor xmm4, xmm10, xmm4
	vpshufd xmm10, xmm6, 14
	vpxor xmm12, xmm12, xmm13
	vpsllq xmm13, xmm6, 63
	vpxor xmm7, xmm10, xmm7
	vpsrlq xmm10, xmm4, 63
	vpaddq xmm4, xmm4, xmm4
	vpor xmm9, xmm9, xmm10
	vpsrlq xmm10, xmm7, 63
	vpaddq xmm7, xmm7, xmm7
	vpor xmm4, xmm10, xmm4
	vpsrlq xmm10, xmm6, 63
	vpsllq xmm6, xmm6, 58
	vpor xmm7, xmm10, xmm7
	vpxor xmm6, xmm13, xmm6
	vpxor xmm4, xmm11, xmm4
	vpxor xmm6, xmm6, xmm7
	vpsrlq xmm13, xmm6, 1
	vpsrlq xmm14, xmm6, 7
	vpxor xmm9, xmm13, xmm9
	vpsrlq xmm13, xmm6, 2
	vpxor xmm13, xmm14, xmm13
	vpxor xmm9, xmm13, xmm9
	vpxor xmm9, xmm9, xmm6
	vpsllq xmm6, xmm10, 63
	vpsllq xmm10, xmm7, 62
	vpsllq xmm7, xmm7, 57
	vpxor xmm6, xmm10, xmm6
	vpxor xmm7, xmm12, xmm7
	vpxor xmm6, xmm7, xmm6
	vpxor xmm4, xmm6, xmm4
	vpunpcklqdq xmm6, xmm4, xmm9
	vpxor xmm4, xmm9, xmm4
	vmovdqa xmm9, xmm3
	vmovdqa xmmword ptr [rbp - 64], xmm4
	vmovdqa xmm4, xmm3
	pclmulqdq xmm4, xmm3, 17
	pclmulqdq xmm9, xmm3, 0
	vpshufd xmm10, xmm4, 14
	vpaddq xmm13, xmm9, xmm9
	vpsrlq xmm12, xmm4, 63
	vpshufd xmm11, xmm9, 14
	vpand xmm8, xmm9, xmm8
	vpaddq xmm4, xmm4, xmm4
	vpaddq xmm10, xmm10, xmm10
	vpsrlq xmm15, xmm13, 7
	vpsrlq xmm14, xmm13, 2
	vpxor xmm8, xmm8, xmm15
	vpor xmm10, xmm10, xmm12
	vpsrlq xmm12, xmm11, 63
	vpaddq xmm11, xmm11, xmm11
	vpor xmm4, xmm12, xmm4
	vpsrlq xmm12, xmm9, 63
	vpxor xmm8, xmm8, xmm14
	vpsllq xmm14, xmm9, 63
	vpsllq xmm9, xmm9, 58
	vpor xmm11, xmm11, xmm12
	vpxor xmm9, xmm14, xmm9
	vpxor xmm9, xmm9, xmm11
	vpsrlq xmm7, xmm9, 7
	vpsrlq xmm14, xmm9, 1
	vpsrlq xmm15, xmm9, 2
	vpxor xmm14, xmm15, xmm14
	vpxor xmm10, xmm10, xmm7
	vpxor xmm10, xmm10, xmm14
	vpxor xmm9, xmm10, xmm9
	vpsllq xmm10, xmm12, 63
	vpxor xmm4, xmm10, xmm4
	vpsllq xmm10, xmm11, 57
	vpxor xmm4, xmm8, xmm4
	vpsllq xmm8, xmm11, 62
	vpxor xmm8, xmm10, xmm8
	vpxor xmm4, xmm8, xmm4
	vpxor xmm4, xmm13, xmm4
	vpunpcklqdq xmm8, xmm4, xmm9
	vpxor xmm9, xmm9, xmm4
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L15e800:
	vmovdqu xmm4, xmmword ptr [r14]
	vmovdqu xmm10, xmmword ptr [r14 + 16]
	vmovdqu xmm11, xmmword ptr [r14 + 32]
	vmovdqu xmm15, xmmword ptr [r14 + 48]
	add r14, 64
	vpshufb xmm4, xmm4, xmm2
	vpshufb xmm13, xmm10, xmm2
	vpshufb xmm7, xmm11, xmm2
	vpshufb xmm11, xmm15, xmm2
	vpxor xmm12, xmm5, xmm4
	vpshufd xmm4, xmm13, 14
	vmovdqa xmm15, xmm13
	vmovdqa xmm14, xmm7
	vpxor xmm5, xmm13, xmm4
	vpshufd xmm4, xmm7, 14
	vpxor xmm10, xmm4, xmm7
	vmovdqa xmm4, xmm12
	pclmulqdq xmm4, xmm8, 17
	pclmulqdq xmm15, xmm6, 17
	pclmulqdq xmm14, xmm3, 17
	vpxor xmm14, xmm15, xmm14
	vpshufd xmm15, xmm11, 14
	vpxor xmm4, xmm14, xmm4
	vmovdqa xmm14, xmm11
	pclmulqdq xmm14, xmm0, 17
	vpxor xmm15, xmm15, xmm11
	vpxor xmm4, xmm14, xmm4
	vpshufd xmm14, xmm12, 14
	vpxor xmm14, xmm12, xmm14
	pclmulqdq xmm12, xmm8, 0
	pclmulqdq xmm13, xmm6, 0
	pclmulqdq xmm7, xmm3, 0
	vpxor xmm7, xmm13, xmm7
	pclmulqdq xmm11, xmm0, 0
	pclmulqdq xmm14, xmm9, 0
	vmovq xmm13, rax
	vpxor xmm7, xmm12, xmm7
	vpxor xmm11, xmm11, xmm7
	vmovaps xmm7, xmmword ptr [rbp - 64]
	pclmulqdq xmm5, xmm7, 0
	vmovaps xmm7, xmmword ptr [rbp - 80]
	pclmulqdq xmm10, xmm7, 0
	vpxor xmm5, xmm10, xmm5
	pclmulqdq xmm15, xmm1, 0
	vpxor xmm7, xmm15, xmm4
	dec r15
	vpxor xmm5, xmm14, xmm5
	vpaddq xmm12, xmm11, xmm11
	vpand xmm13, xmm11, xmm13
	vpxor xmm5, xmm5, xmm7
	vpshufd xmm7, xmm4, 238
	vpsrlq xmm15, xmm12, 7
	vpsrlq xmm14, xmm12, 2
	vpxor xmm5, xmm11, xmm5
	vpaddq xmm7, xmm7, xmm7
	vpxor xmm13, xmm13, xmm15
	vpshufd xmm10, xmm5, 14
	vpxor xmm13, xmm13, xmm14
	vpsllq xmm14, xmm11, 63
	vpxor xmm4, xmm10, xmm4
	vpshufd xmm10, xmm11, 14
	vpxor xmm5, xmm10, xmm5
	vpsrlq xmm10, xmm4, 63
	vpaddq xmm4, xmm4, xmm4
	vpor xmm7, xmm10, xmm7
	vpsrlq xmm10, xmm5, 63
	vpaddq xmm5, xmm5, xmm5
	vpor xmm4, xmm10, xmm4
	vpsrlq xmm10, xmm11, 63
	vpsllq xmm11, xmm11, 58
	vpor xmm5, xmm10, xmm5
	vpxor xmm11, xmm14, xmm11
	vpsllq xmm10, xmm10, 63
	vpxor xmm4, xmm12, xmm4
	vpxor xmm11, xmm11, xmm5
	vpsrlq xmm14, xmm11, 1
	vpsrlq xmm15, xmm11, 7
	vpxor xmm7, xmm14, xmm7
	vpsrlq xmm14, xmm11, 2
	vpxor xmm14, xmm15, xmm14
	vpxor xmm7, xmm14, xmm7
	vpsllq xmm14, xmm5, 62
	vpsllq xmm5, xmm5, 57
	vpxor xmm10, xmm14, xmm10
	vpxor xmm5, xmm13, xmm5
	vpxor xmm7, xmm11, xmm7
	vpxor xmm5, xmm10, xmm5
	vpxor xmm4, xmm5, xmm4
	vpunpcklqdq xmm5, xmm4, xmm7
	jne .L15e800
.L15e9c6:
	test rbx, rbx
	je .L15eae8
	vmovdqa xmm2, xmmword ptr [rip + block_ab8d60]
	vmovq xmm3, rax
	shl ebx, 4
	xor ecx, ecx
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L15e9f0:
	vmovdqu xmm4, xmmword ptr [rsi + rcx]
	add rcx, 16
	vpshufb xmm4, xmm4, xmm2
	vpxor xmm4, xmm5, xmm4
	vpshufd xmm5, xmm4, 14
	vmovdqa xmm6, xmm4
	pclmulqdq xmm6, xmm0, 17
	vpxor xmm5, xmm4, xmm5
	pclmulqdq xmm4, xmm0, 0
	vpxor xmm7, xmm6, xmm4
	pclmulqdq xmm5, xmm1, 0
	vpshufd xmm9, xmm4, 14
	vpsrlq xmm13, xmm4, 63
	vpxor xmm5, xmm7, xmm5
	vshufpd xmm7, xmm6, xmm6, 3
	vpshufd xmm8, xmm5, 14
	vpxor xmm5, xmm9, xmm5
	vpaddq xmm7, xmm7, xmm7
	vpxor xmm6, xmm8, xmm6
	vpsrlq xmm9, xmm5, 63
	vpaddq xmm5, xmm5, xmm5
	vpsrlq xmm10, xmm6, 63
	vpaddq xmm6, xmm6, xmm6
	vpor xmm5, xmm13, xmm5
	vpor xmm6, xmm9, xmm6
	vpaddq xmm9, xmm4, xmm4
	vpor xmm7, xmm10, xmm7
	vpand xmm10, xmm4, xmm3
	vpsrlq xmm12, xmm9, 7
	vpsrlq xmm11, xmm9, 2
	vpxor xmm6, xmm9, xmm6
	vpxor xmm10, xmm10, xmm12
	vpxor xmm10, xmm10, xmm11
	vpsllq xmm11, xmm4, 63
	vpsllq xmm4, xmm4, 58
	vpxor xmm4, xmm11, xmm4
	vpxor xmm4, xmm4, xmm5
	vpsrlq xmm11, xmm4, 1
	vpsrlq xmm12, xmm4, 7
	vpxor xmm7, xmm11, xmm7
	vpsrlq xmm11, xmm4, 2
	vpxor xmm11, xmm12, xmm11
	vpxor xmm7, xmm11, xmm7
	vpsllq xmm11, xmm5, 62
	vpsllq xmm5, xmm5, 57
	vpxor xmm4, xmm7, xmm4
	vpsllq xmm7, xmm13, 63
	vpxor xmm5, xmm10, xmm5
	vpxor xmm7, xmm11, xmm7
	vpxor xmm5, xmm5, xmm7
	vpxor xmm5, xmm5, xmm6
	vpunpcklqdq xmm5, xmm5, xmm4
	cmp rbx, rcx
	jne .L15e9f0
.L15eae8:
	vpshufb xmm0, xmm5, xmmword ptr [rip + block_ab8d60]
	vmovdqu xmmword ptr [rdi], xmm0
	add rsp, 104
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
	.size br_ghash_pclmul, . - br_ghash_pclmul
.endif

// Portable constant time GHASH.
.ifndef FROM_C_br_ghash_ctmul64
	.section .text.br_ghash_ctmul64,"ax",@progbits
	.globl br_ghash_ctmul64
	.type br_ghash_ctmul64,@function
br_ghash_ctmul64:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	and rsp, -32
	sub rsp, 864
	vmovdqu xmm0, xmmword ptr [rdi]
	vmovdqa xmm4, xmmword ptr [rip + online_crypto_block_ab5f90]
	vmovdqa xmm5, xmmword ptr [rip + online_crypto_block_ab7100]
	mov qword ptr [rsp + 16], rdx
	mov qword ptr [rsp + 8], rcx
	vpshufb xmm1, xmm0, xmmword ptr [rip + online_crypto_block_ab6980]
	vpshufb xmm2, xmm0, xmmword ptr [rip + online_crypto_block_ab7d30]
	vpshufb xmm3, xmm0, xmmword ptr [rip + online_crypto_block_ab6c30]
	vpsllvq xmm1, xmm1, xmm4
	vpsllvq xmm2, xmm2, xmm5
	vpor xmm1, xmm1, xmm2
	vpshufb xmm2, xmm0, xmmword ptr [rip + online_crypto_block_ab76e0]
	vpor xmm2, xmm2, xmm3
	vpshufb xmm3, xmm0, xmmword ptr [rip + online_crypto_block_ab6990]
	vpor xmm1, xmm1, xmm2
	vpshufb xmm2, xmm0, xmmword ptr [rip + online_crypto_block_ab93a0]
	vpsllq xmm1, xmm1, 32
	vpsllvq xmm3, xmm3, xmm5
	vpsllvq xmm2, xmm2, xmm4
	vpshufb xmm4, xmm0, xmmword ptr [rip + online_crypto_block_ab89c0]
	vpshufb xmm0, xmm0, xmmword ptr [rip + online_crypto_block_ab8fd0]
	vpor xmm2, xmm2, xmm3
	vpor xmm2, xmm2, xmm4
	vpor xmm0, xmm2, xmm0
	vpor xmm13, xmm0, xmm1
	test rcx, rcx
	je .L15f85f
	vmovdqu xmm0, xmmword ptr [rsi]
	vmovdqa xmm3, xmmword ptr [rip + online_crypto_block_ab5f90]
	vmovdqa xmm4, xmmword ptr [rip + online_crypto_block_ab7100]
	vmovdqa xmm15, xmmword ptr [rip + block_ab5ba0]
	vmovdqa xmm6, xmmword ptr [rip + online_crypto_block_ab83c0]
	movabs r14, 3689348814741910323
	movabs r13, 6148914691236517205
	movabs r12, 3689348814741910321
	mov qword ptr [rsp + 24], rdi
	vpshufb xmm1, xmm0, xmmword ptr [rip + online_crypto_block_ab93a0]
	vpshufb xmm2, xmm0, xmmword ptr [rip + online_crypto_block_ab6990]
	vpsllvq xmm1, xmm1, xmm3
	vpsllvq xmm2, xmm2, xmm4
	vpor xmm1, xmm1, xmm2
	vpshufb xmm2, xmm0, xmmword ptr [rip + online_crypto_block_ab6980]
	vpsllvq xmm2, xmm2, xmm3
	vpshufb xmm3, xmm0, xmmword ptr [rip + online_crypto_block_ab7d30]
	vpsllvq xmm3, xmm3, xmm4
	vpshufb xmm4, xmm0, xmmword ptr [rip + online_crypto_block_ab6c30]
	vpor xmm2, xmm2, xmm3
	vpshufb xmm3, xmm0, xmmword ptr [rip + online_crypto_block_ab76e0]
	vpor xmm3, xmm3, xmm4
	vpor xmm2, xmm2, xmm3
	vpshufb xmm3, xmm0, xmmword ptr [rip + online_crypto_block_ab89c0]
	vpshufb xmm0, xmm0, xmmword ptr [rip + online_crypto_block_ab8fd0]
	vpsllq xmm2, xmm2, 32
	vpor xmm1, xmm1, xmm3
	vmovdqa xmm3, xmmword ptr [rip + block_ab89b0]
	vpor xmm0, xmm1, xmm0
	vpor xmm0, xmm0, xmm2
	vpshufb xmm1, xmm0, xmmword ptr [rip + block_ab5b90]
	vpshufd xmm5, xmm0, 238
	vpxor xmm7, xmm0, xmm5
	vpbroadcastq ymm7, xmm7
	vpand xmm2, xmm15, xmm1
	vpsrlw xmm1, xmm1, 4
	vpshufb xmm2, xmm3, xmm2
	vmovdqa xmm3, xmmword ptr [rip + block_ab7360]
	vpand xmm1, xmm15, xmm1
	vpshufb xmm1, xmm3, xmm1
	vpor xmm3, xmm2, xmm1
	vmovdqa ymm1, ymmword ptr [rip + online_crypto_block_aeb8c0]
	vpand xmm2, xmm5, xmm6
	vpshufd xmm4, xmm3, 238
	vpand xmm5, xmm5, xmm1
	vpand xmm8, xmm7, xmm1
	vinserti128 ymm9, ymm5, xmm5, 1
	vinserti128 ymm10, ymm8, xmm8, 1
	vinserti128 ymm8, ymm2, xmm2, 1
	vpand xmm5, xmm7, xmm6
	vmovdqa ymmword ptr [rsp + 800], ymm9
	vpshufd ymm9, ymm9, 78
	vmovdqa ymmword ptr [rsp + 768], ymm10
	vpblendd ymm8, ymm9, ymm8, 60
	vpshufd ymm9, ymm10, 78
	vmovdqa ymmword ptr [rsp + 736], ymm8
	vinserti128 ymm8, ymm5, xmm5, 1
	vpblendd ymm8, ymm9, ymm8, 60
	vmovdqa ymmword ptr [rsp + 704], ymm8
	vpand xmm8, xmm4, xmm1
	vinserti128 ymm10, ymm8, xmm8, 1
	vpand xmm8, xmm4, xmm6
	vpxor xmm4, xmm3, xmm4
	vinserti128 ymm9, ymm8, xmm8, 1
	vmovdqa ymmword ptr [rsp + 672], ymm10
	vpshufd ymm10, ymm10, 78
	vpblendd ymm9, ymm10, ymm9, 60
	vmovdqa ymmword ptr [rsp + 640], ymm9
	vpbroadcastq ymm9, xmm3
	vpermq ymm3, ymm3, 85
	vpand xmm10, xmm9, xmm1
	vinserti128 ymm12, ymm10, xmm10, 1
	vpand xmm10, xmm9, xmm6
	vinserti128 ymm11, ymm10, xmm10, 1
	vpermq ymm10, ymm10, 80
	vmovdqa ymmword ptr [rsp + 608], ymm12
	vpshufd ymm12, ymm12, 78
	vpblendd ymm11, ymm12, ymm11, 60
	vmovdqa ymm12, ymmword ptr [rip + online_crypto_block_aec120]
	vmovdqa ymmword ptr [rsp + 64], ymm10
	vmovdqa ymmword ptr [rsp + 576], ymm11
	vpermq ymm11, ymm0, 85
	vpbroadcastq ymm0, xmm0
	vpand ymm3, ymm12, ymm3
	vpand ymm7, ymm12, ymm7
	vpand ymm11, ymm11, ymm12
	vmovdqa ymmword ptr [rsp + 480], ymm3
	vpbroadcastq ymm3, xmm4
	vmovdqa ymmword ptr [rsp + 544], ymm7
	vpand ymm7, ymm9, ymm12
	vmovdqa ymmword ptr [rsp + 128], ymm11
	vmovdqa ymmword ptr [rsp + 512], ymm7
	vpand ymm12, ymm12, ymm3
	vpand xmm4, xmm3, xmm6
	vpand xmm3, xmm3, xmm1
	vpand ymm1, ymm0, ymm1
	vmovdqa ymmword ptr [rsp + 384], ymm1
	vpand ymm1, ymm0, ymmword ptr [rip + online_crypto_block_aed860]
	vinserti128 ymm6, ymm3, xmm3, 1
	vinserti128 ymm3, ymm4, xmm4, 1
	vmovdqa ymmword ptr [rsp + 96], ymm12
	vmovdqa ymmword ptr [rsp + 448], ymm6
	vpshufd ymm6, ymm6, 78
	vpblendd ymm3, ymm6, ymm3, 60
	vmovdqa ymmword ptr [rsp + 416], ymm3
	vpermq ymm3, ymm2, 80
	vpermq ymm2, ymm8, 80
	vmovdqa ymmword ptr [rsp + 256], ymm3
	vmovdqa ymmword ptr [rsp + 192], ymm2
	vmovdqa ymmword ptr [rsp + 352], ymm1
	vpand ymm1, ymm0, ymmword ptr [rip + online_crypto_block_aeab60]
	vpand ymm0, ymm0, ymmword ptr [rip + online_crypto_block_aea620]
	vmovdqa ymmword ptr [rsp + 320], ymm1
	vpermq ymm1, ymm5, 80
	vmovdqa ymmword ptr [rsp + 288], ymm0
	vmovdqa ymmword ptr [rsp + 224], ymm1
	vpermq ymm1, ymm4, 80
	vmovdqa ymmword ptr [rsp + 160], ymm1
	jmp .L15f7d7
	.byte 0x0f,0x1f,0x40,0x00
.L15eed0:
	mov rcx, qword ptr [rsp + 16]
	add qword ptr [rsp + 8], -16
	mov rbx, rcx
	add rcx, 16
	mov qword ptr [rsp + 16], rcx
.L15eee7:
	vmovdqu xmm0, xmmword ptr [rbx]
	vmovdqa xmm4, xmmword ptr [rip + online_crypto_block_ab5f90]
	vmovdqa xmm5, xmmword ptr [rip + online_crypto_block_ab7100]
	vmovdqa ymm9, ymmword ptr [rip + online_crypto_block_ae8e00]
	vmovdqa ymm8, ymmword ptr [rsp + 320]
	movabs r11, 4919131752989213764
	movabs r10, -8608480567731124088
	vmovdqa ymm14, ymmword ptr [rip + online_crypto_block_aecc00]
	mov r15b, 63
	movabs rbx, 1085102592571150095
	vpshufb xmm1, xmm0, xmmword ptr [rip + online_crypto_block_ab6980]
	vpshufb xmm2, xmm0, xmmword ptr [rip + online_crypto_block_ab7d30]
	vpshufb xmm3, xmm0, xmmword ptr [rip + online_crypto_block_ab6c30]
	vpsrlq ymm6, ymm8, 32
	vpsllvq xmm1, xmm1, xmm4
	vpsllvq xmm2, xmm2, xmm5
	vpor xmm1, xmm1, xmm2
	vpshufb xmm2, xmm0, xmmword ptr [rip + online_crypto_block_ab76e0]
	vpor xmm2, xmm2, xmm3
	vpshufb xmm3, xmm0, xmmword ptr [rip + online_crypto_block_ab6990]
	vpor xmm1, xmm1, xmm2
	vpshufb xmm2, xmm0, xmmword ptr [rip + online_crypto_block_ab93a0]
	vpsllq xmm1, xmm1, 32
	vpsllvq xmm3, xmm3, xmm5
	vpsllvq xmm2, xmm2, xmm4
	vpor xmm2, xmm2, xmm3
	vpshufb xmm3, xmm0, xmmword ptr [rip + online_crypto_block_ab89c0]
	vpshufb xmm0, xmm0, xmmword ptr [rip + online_crypto_block_ab8fd0]
	vpor xmm2, xmm2, xmm3
	vmovdqa xmm3, xmmword ptr [rip + block_ab89b0]
	vpor xmm0, xmm2, xmm0
	vpor xmm0, xmm0, xmm1
	vpxor xmm2, xmm13, xmm0
	vpshufb xmm0, xmm2, xmmword ptr [rip + block_ab5b90]
	vmovdqa xmm13, xmmword ptr [rip + online_crypto_block_ab8070]
	vpextrq rcx, xmm2, 1
	vmovq rdx, xmm2
	mov rsi, rcx
	xor rdx, rcx
	and rcx, r10
	and rsi, r11
	vpand xmm1, xmm15, xmm0
	vpsrlw xmm0, xmm0, 4
	vpshufb xmm1, xmm3, xmm1
	vmovdqa xmm3, xmmword ptr [rip + block_ab7360]
	vpand xmm0, xmm15, xmm0
	vpshufb xmm0, xmm3, xmm0
	vpor xmm3, xmm1, xmm0
	vpbroadcastq xmm0, xmm2
	vpand xmm1, xmm0, xmmword ptr [rip + online_crypto_block_ab65f0]
	vpshufd xmm2, xmm2, 238
	vpand xmm0, xmm9, xmm0
	vpand xmm2, xmm13, xmm2
	vmovq rdi, xmm3
	vpextrq r8, xmm3, 1
	vpermq ymm5, ymm0, 1
	vpermq ymm0, ymm0, 84
	mov r9, rdi
	vpsrlq ymm7, ymm5, 32
	vpmuludq ymm6, ymm5, ymm6
	vpmuludq ymm5, ymm8, ymm5
	and r9, r11
	vpmuludq ymm7, ymm8, ymm7
	vmovdqa ymm8, ymmword ptr [rsp + 352]
	vpermq ymm4, ymm1, 1
	vpermq ymm1, ymm1, 84
	vpaddq ymm6, ymm6, ymm7
	vpsllq ymm6, ymm6, 32
	vpsrlq ymm7, ymm4, 32
	vpaddq ymm5, ymm5, ymm6
	vpsrlq ymm6, ymm8, 32
	vpmuludq ymm7, ymm8, ymm7
	vpmuludq ymm6, ymm4, ymm6
	vpmuludq ymm4, ymm8, ymm4
	vmovdqa ymm8, ymmword ptr [rsp + 768]
	vpaddq ymm6, ymm6, ymm7
	vmovdqa ymm7, ymmword ptr [rsp + 384]
	vpsllq ymm6, ymm6, 32
	vpaddq ymm4, ymm4, ymm6
	vpsrlq ymm6, ymm1, 32
	vpxor ymm4, ymm5, ymm4
	vpsrlq ymm5, ymm7, 32
	vpmuludq ymm6, ymm6, ymm7
	vpmuludq ymm5, ymm1, ymm5
	vpmuludq ymm1, ymm1, ymm7
	vmovdqa ymm7, ymmword ptr [rsp + 288]
	vpaddq ymm5, ymm5, ymm6
	vpsrlq ymm6, ymm0, 32
	vpsllq ymm5, ymm5, 32
	vpaddq ymm1, ymm1, ymm5
	vpsrlq ymm5, ymm7, 32
	vpmuludq ymm6, ymm6, ymm7
	vpmuludq ymm5, ymm0, ymm5
	vpmuludq ymm0, ymm0, ymm7
	vmovdqa ymm7, ymmword ptr [rsp + 800]
	vpaddq ymm5, ymm5, ymm6
	vpsllq ymm5, ymm5, 32
	vpaddq ymm0, ymm0, ymm5
	vpxor ymm1, ymm1, ymm0
	vpxor ymm1, ymm4, ymm1
	vpand ymm4, ymm9, ymm1
	vmovdqa ymm9, ymmword ptr [rsp + 704]
	vextracti128 xmm5, ymm4, 1
	vpor xmm4, xmm4, xmm5
	vpshufd xmm5, xmm4, 238
	vpor xmm4, xmm4, xmm5
	vpsrlq ymm5, ymm7, 32
	vmovq rax, xmm4
	vpermq ymm4, ymm2, 20
	vpermq ymm2, ymm2, 65
	vpsrlq ymm6, ymm4, 32
	vpmuludq ymm5, ymm4, ymm5
	vpmuludq ymm4, ymm4, ymm7
	vpmuludq ymm6, ymm6, ymm7
	vmovdqa ymm7, ymmword ptr [rsp + 256]
	vpaddq ymm5, ymm5, ymm6
	vpsrlq ymm6, ymm2, 32
	vpsllq ymm5, ymm5, 32
	vpaddq ymm4, ymm4, ymm5
	vpsrlq ymm5, ymm7, 32
	vpmuludq ymm6, ymm6, ymm7
	vpmuludq ymm5, ymm2, ymm5
	vpmuludq ymm2, ymm2, ymm7
	vmovdqa ymm7, ymmword ptr [rsp + 736]
	vpaddq ymm5, ymm5, ymm6
	vpsllq ymm5, ymm5, 32
	vpaddq ymm2, ymm2, ymm5
	vpsrlq ymm5, ymm11, 32
	vpxor ymm2, ymm4, ymm2
	vmovq xmm4, rsi
	mov rsi, rdx
	and rsi, r11
	vpbroadcastq ymm4, xmm4
	vpsrlq ymm6, ymm4, 32
	vpmuludq ymm5, ymm4, ymm5
	vpmuludq ymm4, ymm11, ymm4
	vpmuludq ymm6, ymm11, ymm6
	vpaddq ymm5, ymm5, ymm6
	vpsllq ymm5, ymm5, 32
	vpaddq ymm4, ymm4, ymm5
	vpsrlq ymm5, ymm7, 32
	vpxor ymm2, ymm2, ymm4
	vmovq xmm4, rcx
	vpbroadcastq ymm4, xmm4
	vpsrlq ymm6, ymm4, 32
	vpmuludq ymm5, ymm4, ymm5
	vpmuludq ymm4, ymm4, ymm7
	vpmuludq ymm6, ymm6, ymm7
	vpaddq ymm5, ymm5, ymm6
	vpsrlq ymm6, ymm8, 32
	vpsllq ymm5, ymm5, 32
	vpaddq ymm4, ymm4, ymm5
	vpxor ymm2, ymm2, ymm4
	vpand ymm4, ymm14, ymm2
	vextracti128 xmm2, ymm2, 1
	vextracti128 xmm5, ymm4, 1
	vpor xmm4, xmm4, xmm5
	vpshufd xmm5, xmm4, 238
	vpor xmm4, xmm4, xmm5
	vmovq rcx, xmm4
	vmovq xmm4, rdx
	and rdx, r10
	vpbroadcastq xmm4, xmm4
	vpand xmm4, xmm13, xmm4
	vpermq ymm5, ymm4, 20
	vpermq ymm4, ymm4, 65
	vpsrlq ymm7, ymm5, 32
	vpmuludq ymm6, ymm5, ymm6
	vpmuludq ymm5, ymm8, ymm5
	vpmuludq ymm7, ymm8, ymm7
	vmovdqa ymm8, ymmword ptr [rsp + 224]
	vpaddq ymm6, ymm6, ymm7
	vpsrlq ymm7, ymm4, 32
	vpsllq ymm6, ymm6, 32
	vpaddq ymm5, ymm5, ymm6
	vpsrlq ymm6, ymm8, 32
	vpmuludq ymm7, ymm8, ymm7
	vpmuludq ymm6, ymm4, ymm6
	vpmuludq ymm4, ymm8, ymm4
	vmovdqa ymm8, ymmword ptr [rsp + 544]
	vpaddq ymm6, ymm6, ymm7
	vpsllq ymm6, ymm6, 32
	vpaddq ymm4, ymm4, ymm6
	vpxor ymm4, ymm5, ymm4
	vmovq xmm5, rsi
	mov rsi, rdi
	and rdi, r10
	vpsrlq ymm6, ymm8, 32
	xor rsi, r8
	vpbroadcastq ymm5, xmm5
	vpsrlq ymm7, ymm5, 32
	vpmuludq ymm6, ymm5, ymm6
	vpmuludq ymm5, ymm8, ymm5
	vpmuludq ymm7, ymm8, ymm7
	vpaddq ymm6, ymm6, ymm7
	vpsrlq ymm7, ymm9, 32
	vpsllq ymm6, ymm6, 32
	vpaddq ymm5, ymm5, ymm6
	vmovq xmm6, rdx
	vpbroadcastq ymm6, xmm6
	vpsrlq ymm8, ymm6, 32
	vpmuludq ymm7, ymm6, ymm7
	vpmuludq ymm6, ymm9, ymm6
	vpmuludq ymm8, ymm8, ymm9
	vpaddq ymm7, ymm8, ymm7
	vmovdqa ymm8, ymmword ptr [rsp + 608]
	vpsllq ymm7, ymm7, 32
	vpaddq ymm6, ymm6, ymm7
	vpxor ymm5, ymm5, ymm6
	vpxor ymm4, ymm4, ymm5
	vpand ymm4, ymm14, ymm4
	vextracti128 xmm5, ymm4, 1
	vpor xmm4, xmm4, xmm5
	vpshufd xmm5, xmm4, 238
	vpsrlq ymm6, ymm8, 32
	vpor xmm4, xmm4, xmm5
	vmovq rdx, xmm4
	vpbroadcastq xmm4, xmm3
	vpshufd xmm3, xmm3, 238
	vpand xmm4, xmm13, xmm4
	vpand xmm3, xmm13, xmm3
	vpermq ymm5, ymm4, 20
	vpermq ymm4, ymm4, 65
	xor rdx, rcx
	add rcx, rcx
	xor rdx, rax
	vpsrlq ymm7, ymm5, 32
	vpmuludq ymm6, ymm5, ymm6
	vpmuludq ymm5, ymm8, ymm5
	vpmuludq ymm7, ymm8, ymm7
	vmovdqa ymm8, ymmword ptr [rsp + 512]
	vpaddq ymm6, ymm6, ymm7
	vpsrlq ymm7, ymm4, 32
	vpsllq ymm6, ymm6, 32
	vpmuludq ymm7, ymm10, ymm7
	vpaddq ymm5, ymm5, ymm6
	vpsrlq ymm6, ymm10, 32
	vpmuludq ymm6, ymm4, ymm6
	vpmuludq ymm4, ymm10, ymm4
	vpaddq ymm6, ymm6, ymm7
	vpsllq ymm6, ymm6, 32
	vpaddq ymm4, ymm4, ymm6
	vpsrlq ymm6, ymm8, 32
	vpxor ymm4, ymm5, ymm4
	vmovq xmm5, r9
	mov r9, r8
	and r8, r10
	and r9, r11
	vpbroadcastq ymm5, xmm5
	vpsrlq ymm7, ymm5, 32
	vpmuludq ymm6, ymm5, ymm6
	vpmuludq ymm5, ymm8, ymm5
	vpmuludq ymm7, ymm8, ymm7
	vmovdqa ymm8, ymmword ptr [rsp + 576]
	vpaddq ymm6, ymm6, ymm7
	vpsllq ymm6, ymm6, 32
	vpaddq ymm5, ymm5, ymm6
	vpxor ymm4, ymm4, ymm5
	vmovq xmm5, rdi
	vpsrlq ymm6, ymm8, 32
	vpbroadcastq ymm5, xmm5
	vpsrlq ymm7, ymm5, 32
	vpmuludq ymm6, ymm5, ymm6
	vpmuludq ymm5, ymm8, ymm5
	vpmuludq ymm7, ymm8, ymm7
	vmovdqa ymm8, ymmword ptr [rsp + 416]
	vpaddq ymm6, ymm6, ymm7
	vmovdqa ymm7, ymmword ptr [rsp + 672]
	vpsllq ymm6, ymm6, 32
	vpaddq ymm5, ymm5, ymm6
	vpxor ymm4, ymm4, ymm5
	vpand ymm4, ymm14, ymm4
	vextracti128 xmm5, ymm4, 1
	vpor xmm4, xmm4, xmm5
	vpshufd xmm5, xmm4, 238
	vpor xmm4, xmm4, xmm5
	vpsrlq ymm5, ymm7, 32
	vmovq rdi, xmm4
	vpermq ymm4, ymm3, 20
	vpermq ymm3, ymm3, 65
	vpsrlq ymm6, ymm4, 32
	vpmuludq ymm5, ymm4, ymm5
	vpmuludq ymm4, ymm4, ymm7
	vpmuludq ymm6, ymm6, ymm7
	vmovdqa ymm7, ymmword ptr [rsp + 192]
	vpaddq ymm5, ymm5, ymm6
	vpsrlq ymm6, ymm3, 32
	vpsllq ymm5, ymm5, 32
	vpaddq ymm4, ymm4, ymm5
	vpsrlq ymm5, ymm7, 32
	vpmuludq ymm6, ymm6, ymm7
	vpmuludq ymm5, ymm3, ymm5
	vpmuludq ymm3, ymm3, ymm7
	vmovdqa ymm7, ymmword ptr [rsp + 480]
	vpaddq ymm5, ymm5, ymm6
	vpsllq ymm5, ymm5, 32
	vpaddq ymm3, ymm3, ymm5
	vpxor ymm3, ymm4, ymm3
	vmovq xmm4, r9
	mov r9, rsi
	vpsrlq ymm5, ymm7, 32
	and r9, r11
	movabs r11, 1085102592571150087
	vpbroadcastq ymm4, xmm4
	vpsrlq ymm6, ymm4, 32
	vpmuludq ymm5, ymm4, ymm5
	vpmuludq ymm4, ymm4, ymm7
	vpmuludq ymm6, ymm6, ymm7
	vmovdqa ymm7, ymmword ptr [rsp + 640]
	vpaddq ymm5, ymm5, ymm6
	vpsllq ymm5, ymm5, 32
	vpaddq ymm4, ymm4, ymm5
	vpxor ymm3, ymm3, ymm4
	vmovq xmm4, r8
	vpsrlq ymm5, ymm7, 32
	vpbroadcastq ymm4, xmm4
	vpsrlq ymm6, ymm4, 32
	vpmuludq ymm5, ymm4, ymm5
	vpmuludq ymm4, ymm4, ymm7
	vpmuludq ymm6, ymm6, ymm7
	vmovdqa ymm7, ymmword ptr [rsp + 448]
	vpaddq ymm5, ymm5, ymm6
	vpsllq ymm5, ymm5, 32
	vpaddq ymm4, ymm4, ymm5
	vpxor ymm3, ymm3, ymm4
	vpand ymm3, ymm14, ymm3
	vpsrlq ymm5, ymm7, 32
	vextracti128 xmm4, ymm3, 1
	vpor xmm3, xmm3, xmm4
	vpshufd xmm4, xmm3, 238
	vpor xmm3, xmm3, xmm4
	vmovq r8, xmm3
	vmovq xmm3, rsi
	and rsi, r10
	movabs r10, 6148914691236517204
	vpbroadcastq xmm3, xmm3
	vpand xmm3, xmm13, xmm3
	vpermq ymm4, ymm3, 20
	vpermq ymm3, ymm3, 65
	vpsrlq ymm6, ymm4, 32
	vpmuludq ymm5, ymm4, ymm5
	vpmuludq ymm4, ymm4, ymm7
	vpmuludq ymm6, ymm6, ymm7
	vmovdqa ymm7, ymmword ptr [rsp + 160]
	vpaddq ymm5, ymm5, ymm6
	vpsrlq ymm6, ymm3, 32
	vpsllq ymm5, ymm5, 32
	vpaddq ymm4, ymm4, ymm5
	vpsrlq ymm5, ymm7, 32
	vpmuludq ymm6, ymm6, ymm7
	vpmuludq ymm5, ymm3, ymm5
	vpmuludq ymm3, ymm3, ymm7
	vpaddq ymm5, ymm5, ymm6
	vpsllq ymm5, ymm5, 32
	vpaddq ymm3, ymm3, ymm5
	vpsrlq ymm5, ymm12, 32
	vpxor ymm3, ymm4, ymm3
	vmovq xmm4, r9
	vpbroadcastq ymm4, xmm4
	vpsrlq ymm6, ymm4, 32
	vpmuludq ymm5, ymm4, ymm5
	vpmuludq ymm4, ymm12, ymm4
	vpmuludq ymm6, ymm12, ymm6
	vpaddq ymm5, ymm5, ymm6
	vpsrlq ymm6, ymm8, 32
	vpsllq ymm5, ymm5, 32
	vpaddq ymm4, ymm4, ymm5
	vmovq xmm5, rsi
	bzhi rsi, r8, r15
	xor r8, rdi
	bswap rdi
	bswap rsi
	vpbroadcastq ymm5, xmm5
	vpsrlq ymm7, ymm5, 32
	vpmuludq ymm6, ymm5, ymm6
	vpmuludq ymm5, ymm8, ymm5
	vpmuludq ymm7, ymm8, ymm7
	vpaddq ymm6, ymm6, ymm7
	vpsllq ymm6, ymm6, 32
	vpaddq ymm5, ymm5, ymm6
	vpxor ymm4, ymm4, ymm5
	vpxor ymm3, ymm3, ymm4
	vpand ymm3, ymm3, ymmword ptr [rip + online_crypto_block_aeb580]
	vextracti128 xmm4, ymm3, 1
	vpor xmm3, xmm3, xmm4
	vpshufd xmm4, xmm3, 238
	vpor xmm3, xmm3, xmm4
	vmovq r9, xmm3
	xor r8, r9
	mov r9, rdi
	and rdi, rbx
	shr r9, 4
	shl rdi, 4
	and r9, rbx
	or rdi, r9
	mov r9, rdi
	shr rdi, 2
	and r9, r14
	and rdi, r14
	lea rdi, [rdi + 4*r9]
	mov r9, rdi
	shr rdi
	and r9, r13
	and rdi, r10
	lea rdi, [rdi + 2*r9]
	mov r9, rsi
	and rsi, rbx
	shr r9, 4
	shl rsi, 4
	shr rdi
	and r9, r11
	xor rdx, rdi
	or rsi, r9
	mov r9, rsi
	shr rsi, 2
	and r9, r14
	and rsi, r12
	lea rsi, [rsi + 4*r9]
	mov r9, rsi
	shr rsi
	and r9, r13
	and rsi, r10
	lea r9, [rsi + 2*r9]
	vmovq rsi, xmm2
	shr rsi, 63
	or rsi, r9
	bzhi r9, r8, r15
	bswap r9
	vmovq xmm2, rsi
	mov r8, r9
	and r9, rbx
	shr r8, 4
	shl r9, 4
	and r8, r11
	lea r11, [rax + rax]
	or r9, r8
	mov r8, r9
	shr r9, 2
	and r8, r14
	and r9, r12
	lea rdi, [r9 + 4*r8]
	mov r9, r11
	mov r8, rdi
	shr rdi
	shr r9, 2
	and rdi, r10
	and r8, r13
	mov r10, r11
	lea r8, [rdi + 2*r8]
	vpextrq rdi, xmm1, 1
	shr r10, 7
	xor r8, rcx
	shr rdi, 63
	lea rdi, [rdi + 2*rdx]
	shr rdx, 63
	or rdx, r8
	bzhi r8, rax, r15
	shl rax, 58
	vmovq xmm3, rdi
	xor r9, r8
	xor r10, r9
	vmovq r9, xmm0
	xor r10, rdx
	shl r9, 63
	vmovq xmm0, r10
	xor rax, r9
	xor rax, rdi
	cmp qword ptr [rsp + 8], 0
	vmovq xmm1, rax
	vpsrlq xmm4, xmm1, 2
	vpsrlq xmm5, xmm1, 1
	vpunpcklqdq xmm0, xmm0, xmm4
	vpsllq xmm4, xmm3, 62
	vpunpcklqdq xmm2, xmm4, xmm2
	vpsllq xmm4, xmm3, 63
	vpsllq xmm3, xmm3, 57
	vpunpcklqdq xmm4, xmm4, xmm5
	vpxor xmm2, xmm2, xmm4
	vpsrlq xmm4, xmm1, 7
	vpunpcklqdq xmm3, xmm3, xmm4
	vmovq xmm4, r11
	vpxor xmm2, xmm2, xmm3
	vpunpcklqdq xmm1, xmm4, xmm1
	vpxor xmm1, xmm2, xmm1
	vpxor xmm13, xmm0, xmm1
	je .L15f84d
.L15f7d7:
	cmp qword ptr [rsp + 8], 16
	jae .L15eed0
	mov rdx, qword ptr [rsp + 8]
	mov rsi, qword ptr [rsp + 16]
	lea rbx, [rsp + 48]
	vmovdqa xmmword ptr [rsp + 32], xmm13
	mov rdi, rbx
	mov r15, rdx
	vzeroupper
	call qword ptr [rip + memcpy_ptr]
	mov edx, 16
	lea rdi, [rsp + r15 + 48]
	xor esi, esi
	sub rdx, r15
	call qword ptr [rip + memset_ptr]
	vmovdqa xmm13, xmmword ptr [rsp + 32]
	vmovdqa ymm10, ymmword ptr [rsp + 64]
	vmovdqa ymm12, ymmword ptr [rsp + 96]
	vmovdqa ymm11, ymmword ptr [rsp + 128]
	vmovdqa xmm15, xmmword ptr [rip + block_ab5ba0]
	mov qword ptr [rsp + 8], 0
	jmp .L15eee7
.L15f84d:
	mov rdi, qword ptr [rsp + 24]
	vpextrq rcx, xmm13, 1
	vmovq rax, xmm13
	jmp .L15f86a
.L15f85f:
	vmovq rax, xmm13
	vpextrq rcx, xmm13, 1
.L15f86a:
	mov rsi, rcx
	mov rdx, rcx
	shr rsi, 56
	shr rdx, 32
	mov byte ptr [rdi], sil
	mov rsi, rcx
	shr rsi, 48
	mov byte ptr [rdi + 1], sil
	mov rsi, rcx
	shr rsi, 40
	mov byte ptr [rdi + 2], sil
	mov byte ptr [rdi + 3], dl
	mov edx, ecx
	shr edx, 24
	mov byte ptr [rdi + 4], dl
	mov edx, ecx
	shr edx, 16
	mov byte ptr [rdi + 5], dl
	mov rdx, rax
	mov byte ptr [rdi + 6], ch
	mov byte ptr [rdi + 7], cl
	mov rcx, rax
	shr rdx, 56
	shr rcx, 32
	mov byte ptr [rdi + 8], dl
	mov rdx, rax
	shr rdx, 48
	mov byte ptr [rdi + 9], dl
	mov rdx, rax
	shr rdx, 40
	mov byte ptr [rdi + 10], dl
	mov byte ptr [rdi + 11], cl
	mov ecx, eax
	shr ecx, 24
	mov byte ptr [rdi + 12], cl
	mov ecx, eax
	shr ecx, 16
	mov byte ptr [rdi + 13], cl
	mov byte ptr [rdi + 14], ah
	mov byte ptr [rdi + 15], al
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
	.size br_ghash_ctmul64, . - br_ghash_ctmul64
.endif

// Selects the ChaCha20-Poly1305 implementations.
.ifndef FROM_C_br_ssl_engine_set_default_chapol
	.section .text.br_ssl_engine_set_default_chapol,"ax",@progbits
	.globl br_ssl_engine_set_default_chapol
	.type br_ssl_engine_set_default_chapol,@function
br_ssl_engine_set_default_chapol:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	lea rax, [rip + online_crypto_data_a3ae18]
	lea rcx, [rip + online_crypto_data_a3ae38]
	mov rbx, rdi
	mov qword ptr [rdi + 3560], rax
	mov qword ptr [rdi + 3568], rcx
	.byte 0x67,0xe8,0x65,0x03,0x01,0x00
	test rax, rax
	jne .L15f937
	lea rax, [rip + br_chacha20_ct_run]
.L15f937:
	mov qword ptr [rbx + 3512], rax
	.byte 0x67,0xe8,0xdc,0x25,0x01,0x00
	test rax, rax
	jne .L15f950
	lea rax, [rip + library_170f90]
.L15f950:
	mov qword ptr [rbx + 3520], rax
	add rsp, 8
	pop rbx
	pop rbp
	ret
	int3
	int3
	.size br_ssl_engine_set_default_chapol, . - br_ssl_engine_set_default_chapol
.endif

// Selects the 3DES CBC implementations.
.ifndef FROM_C_br_ssl_engine_set_default_des_cbc
	.section .text.br_ssl_engine_set_default_des_cbc,"ax",@progbits
	.globl br_ssl_engine_set_default_des_cbc
	.type br_ssl_engine_set_default_des_cbc,@function
br_ssl_engine_set_default_des_cbc:
	lea rax, [rip + online_crypto_data_a3ad98]
	lea rcx, [rip + online_crypto_data_a3adb8]
	lea rdx, [rip + online_crypto_data_a3b008]
	mov qword ptr [rdi + 3528], rax
	mov qword ptr [rdi + 3536], rcx
	lea rcx, [rip + online_crypto_data_a3afe8]
	mov qword ptr [rdi + 3488], rdx
	mov qword ptr [rdi + 3496], rcx
	ret
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size br_ssl_engine_set_default_des_cbc, . - br_ssl_engine_set_default_des_cbc
.endif

// Selects the elliptic curve and ECDSA verify code.
.ifndef FROM_C_br_ssl_engine_set_default_ecdsa
	.section .text.br_ssl_engine_set_default_ecdsa,"ax",@progbits
	.globl br_ssl_engine_set_default_ecdsa
	.type br_ssl_engine_set_default_ecdsa,@function
br_ssl_engine_set_default_ecdsa:
	lea rax, [rip + online_crypto_data_a3ab68]
	lea rcx, [rip + br_ecdsa_i31_vrfy_asn1]
	mov qword ptr [rdi + 3592], rax
	mov qword ptr [rdi + 3608], rcx
	ret
	int3
	int3
	int3
	.size br_ssl_engine_set_default_ecdsa, . - br_ssl_engine_set_default_ecdsa
.endif

// Returns a curve's generator point.
.ifndef FROM_C_ec_all_generator
	.section .text.ec_all_generator,"ax",@progbits
	.globl ec_all_generator
	.type ec_all_generator,@function
ec_all_generator:
	cmp edi, 29
	je .L15f9d9
	cmp edi, 23
	jne .L15f9e8
	lea rax, [rip + online_crypto_data_a3aba0]
	mov edi, 23
	jmp qword ptr [rax + 8]
.L15f9d9:
	lea rax, [rip + online_crypto_data_a3abd8]
	mov edi, 29
	jmp qword ptr [rax + 8]
.L15f9e8:
	lea rax, [rip + online_crypto_pointer_a3ac10]
	jmp qword ptr [rax + 8]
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
	.size ec_all_generator, . - ec_all_generator
.endif

// Returns a curve's order.
.ifndef FROM_C_ec_all_order
	.section .text.ec_all_order,"ax",@progbits
	.globl ec_all_order
	.type ec_all_order,@function
ec_all_order:
	cmp edi, 29
	je .L15fa19
	cmp edi, 23
	jne .L15fa28
	lea rax, [rip + online_crypto_data_a3aba0]
	mov edi, 23
	jmp qword ptr [rax + 16]
.L15fa19:
	lea rax, [rip + online_crypto_data_a3abd8]
	mov edi, 29
	jmp qword ptr [rax + 16]
.L15fa28:
	lea rax, [rip + online_crypto_pointer_a3ac10]
	jmp qword ptr [rax + 16]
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
	.size ec_all_order, . - ec_all_order
.endif

// Returns where the X coordinate lies in a point.
.ifndef FROM_C_ec_all_xoff
	.section .text.ec_all_xoff,"ax",@progbits
	.globl ec_all_xoff
	.type ec_all_xoff,@function
ec_all_xoff:
	cmp edi, 29
	je .L15fa59
	cmp edi, 23
	jne .L15fa68
	lea rax, [rip + online_crypto_data_a3aba0]
	mov edi, 23
	jmp qword ptr [rax + 24]
.L15fa59:
	lea rax, [rip + online_crypto_data_a3abd8]
	mov edi, 29
	jmp qword ptr [rax + 24]
.L15fa68:
	lea rax, [rip + online_crypto_pointer_a3ac10]
	jmp qword ptr [rax + 24]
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
	.size ec_all_xoff, . - ec_all_xoff
.endif

// Multiplies a point by a scalar on any curve.
.ifndef FROM_C_ec_all_mul
	.section .text.ec_all_mul,"ax",@progbits
	.globl ec_all_mul
	.type ec_all_mul,@function
ec_all_mul:
	cmp r8d, 29
	je .L15fa9c
	cmp r8d, 23
	jne .L15faac
	lea rax, [rip + online_crypto_data_a3aba0]
	mov r8d, 23
	jmp qword ptr [rax + 32]
.L15fa9c:
	lea rax, [rip + online_crypto_data_a3abd8]
	mov r8d, 29
	jmp qword ptr [rax + 32]
.L15faac:
	lea rax, [rip + online_crypto_pointer_a3ac10]
	jmp qword ptr [rax + 32]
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
	.size ec_all_mul, . - ec_all_mul
.endif

// Multiplies the generator on any curve.
.ifndef FROM_C_ec_all_mulgen
	.section .text.ec_all_mulgen,"ax",@progbits
	.globl ec_all_mulgen
	.type ec_all_mulgen,@function
ec_all_mulgen:
	cmp ecx, 29
	je .L15fad9
	cmp ecx, 23
	jne .L15fae8
	lea rax, [rip + online_crypto_data_a3aba0]
	mov ecx, 23
	jmp qword ptr [rax + 40]
.L15fad9:
	lea rax, [rip + online_crypto_data_a3abd8]
	mov ecx, 29
	jmp qword ptr [rax + 40]
.L15fae8:
	lea rax, [rip + online_crypto_pointer_a3ac10]
	jmp qword ptr [rax + 40]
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
	.size ec_all_mulgen, . - ec_all_mulgen
.endif

// Computes a sum of two point products on any curve.
.ifndef FROM_C_ec_all_muladd
	.section .text.ec_all_muladd,"ax",@progbits
	.globl ec_all_muladd
	.type ec_all_muladd,@function
ec_all_muladd:
	push rbp
	mov rbp, rsp
	mov r10d, dword ptr [rbp + 24]
	mov rax, qword ptr [rbp + 16]
	cmp r10d, 29
	je .L15fb23
	cmp r10d, 23
	jne .L15fb37
	lea r10, [rip + online_crypto_data_a3aba0]
	push 23
	jmp .L15fb2c
.L15fb23:
	lea r10, [rip + online_crypto_data_a3abd8]
	push 29
.L15fb2c:
	push rax
	call qword ptr [r10 + 48]
	add rsp, 16
	pop rbp
	ret
.L15fb37:
	lea rax, [rip + online_crypto_pointer_a3ac10]
	pop rbp
	jmp qword ptr [rax + 48]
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
	.size ec_all_muladd, . - ec_all_muladd
.endif

// Returns the P-256 generator.
.ifndef FROM_C_p256_generator
	.section .text.p256_generator,"ax",@progbits
	.globl p256_generator
	.type p256_generator,@function
p256_generator:
	lea rax, [rip + online_crypto_data_349ce10]
	mov qword ptr [rsi], 65
	ret
	int3
	.size p256_generator, . - p256_generator
.endif

// Returns the P-256 order.
.ifndef FROM_C_p256_order
	.section .text.p256_order,"ax",@progbits
	.globl p256_order
	.type p256_order,@function
p256_order:
	lea rax, [rip + online_crypto_data_349ce60]
	mov qword ptr [rsi], 32
	ret
	int3
	.size p256_order, . - p256_order
.endif

// Returns the X offset of a P-256 point.
.ifndef FROM_C_p256_xoff
	.section .text.p256_xoff,"ax",@progbits
	.globl p256_xoff
	.type p256_xoff,@function
p256_xoff:
	mov eax, 1
	mov qword ptr [rsi], 32
	ret
	int3
	int3
	int3
	.size p256_xoff, . - p256_xoff
.endif

// Multiplies a P-256 point by a scalar.
.ifndef FROM_C_p256_mul
	.section .text.p256_mul,"ax",@progbits
	.globl p256_mul
	.type p256_mul,@function
p256_mul:
	xor eax, eax
	cmp rsi, 65
	jne .L15fd30
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 104
	mov rbx, rcx
	mov r14, rdx
	mov r12, rdi
	xor r15d, r15d
	cmp rcx, 32
	ja .L15fce6
	xor ecx, ecx
	test rbx, rbx
	je .L15fbc7
	cmp rbx, 4
	jae .L15fbce
	xor eax, eax
	jmp .L15fc7b
.L15fbc7:
	xor eax, eax
	jmp .L15fce2
.L15fbce:
	cmp rbx, 16
	jae .L15fbda
	xor eax, eax
	xor ecx, ecx
	jmp .L15fc3c
.L15fbda:
	mov eax, ebx
	vpxor xmm0, xmm0, xmm0
	xor ecx, ecx
	vpxor xmm1, xmm1, xmm1
	and eax, 48
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L15fbf0:
	vpmovzxbd ymm2, qword ptr [r14 + rcx]
	vpmovzxbd ymm3, qword ptr [r14 + rcx + 8]
	add rcx, 16
	vpor ymm0, ymm0, ymm2
	vpor ymm1, ymm1, ymm3
	cmp rax, rcx
	jne .L15fbf0
	vpor ymm0, ymm1, ymm0
	vextracti128 xmm1, ymm0, 1
	vpor xmm0, xmm0, xmm1
	vpshufd xmm1, xmm0, 238
	vpor xmm0, xmm0, xmm1
	vpshufd xmm1, xmm0, 85
	vpor xmm0, xmm0, xmm1
	vmovd ecx, xmm0
	cmp rbx, rax
	je .L15fc8a
	test bl, 12
	je .L15fc7b
.L15fc3c:
	vmovd xmm0, ecx
	mov rdx, rax
	mov eax, ebx
	and eax, 60
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L15fc50:
	vpmovzxbd xmm1, dword ptr [r14 + rdx]
	add rdx, 4
	vpor xmm0, xmm0, xmm1
	cmp rax, rdx
	jne .L15fc50
	vpshufd xmm1, xmm0, 238
	vpor xmm0, xmm0, xmm1
	vpshufd xmm1, xmm0, 85
	vpor xmm0, xmm0, xmm1
	vmovd ecx, xmm0
	jmp .L15fc85
.L15fc7b:
	movzx edx, byte ptr [r14 + rax]
	inc rax
	or ecx, edx
.L15fc85:
	cmp rbx, rax
	jne .L15fc7b
.L15fc8a:
	test ecx, ecx
	setne al
	cmp rbx, 32
	jne .L15fce2
	xor esi, esi
	lea rax, [rip + online_crypto_data_349ce60]
	xor edx, edx
	jmp .L15fcb9
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L15fcb0:
	inc rdx
	cmp rdx, 32
	je .L15fcd6
.L15fcb9:
	test esi, esi
	jne .L15fcb0
	movzx esi, byte ptr [r14 + rdx]
	movzx edi, byte ptr [rdx + rax]
	cmp esi, edi
	seta sil
	sbb sil, 0
	movsx esi, sil
	jmp .L15fcb0
.L15fcd6:
	test ecx, ecx
	setne cl
	test esi, esi
	sets al
	and al, cl
.L15fce2:
	movzx r15d, al
.L15fce6:
	lea rdi, [rbp - 136]
	mov rsi, r12
	vzeroupper
	call p256_point_decode
	mov r13d, eax
	lea rdi, [rbp - 136]
	mov rsi, r14
	mov rdx, rbx
	and r13d, r15d
	call p256_point_mul
	mov rdi, r12
	lea rsi, [rbp - 136]
	call p256_point_encode
	and eax, r13d
	add rsp, 104
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
.L15fd30:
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
	.size p256_mul, . - p256_mul
.endif

// Multiplies the P-256 generator.
.ifndef FROM_C_p256_mulgen
	.section .text.p256_mulgen,"ax",@progbits
	.globl p256_mulgen
	.type p256_mulgen,@function
p256_mulgen:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 96
	lea r14, [rbp - 112]
	mov rcx, rdx
	mov rdx, rsi
	mov rbx, rdi
	lea rsi, [rip + online_crypto_data_349cec0]
	mov rdi, r14
	call p256_point_mulgen
	mov rdi, rbx
	mov rsi, r14
	call p256_point_encode
	mov eax, 65
	add rsp, 96
	pop rbx
	pop r14
	pop rbp
	ret
	.size p256_mulgen, . - p256_mulgen
.endif

// Computes a sum of two P-256 products.
.ifndef FROM_C_p256_muladd
	.section .text.p256_muladd,"ax",@progbits
	.globl p256_muladd
	.type p256_muladd,@function
p256_muladd:
	xor eax, eax
	cmp rdx, 65
	jne .L15ff34
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 216
	mov r14, rcx
	mov rcx, rdi
	lea rbx, [rbp - 152]
	mov r13, rsi
	mov r15, r9
	mov r12, r8
	mov rdi, rbx
	mov rsi, rcx
	mov qword ptr [rbp - 56], rcx
	call p256_point_decode
	mov rdi, rbx
	mov rsi, r14
	mov rdx, r12
	mov dword ptr [rbp - 44], eax
	call p256_point_mul
	test r13, r13
	je .L15fe01
	lea rbx, [rbp - 248]
	mov rsi, r13
	mov rdi, rbx
	call p256_point_decode
	and dword ptr [rbp - 44], eax
	mov rdx, qword ptr [rbp + 16]
	mov rdi, rbx
	mov rsi, r15
	call p256_point_mul
	jmp .L15fe1b
.L15fe01:
	mov rcx, qword ptr [rbp + 16]
	lea rsi, [rip + online_crypto_data_349cec0]
	lea rdi, [rbp - 248]
	mov rdx, r15
	call p256_point_mulgen
.L15fe1b:
	lea r13, [rbp - 248]
	lea rdi, [rbp - 152]
	mov rsi, r13
	call p256_point_add
	mov r9, qword ptr [rbp - 88]
	mov r8, qword ptr [rbp - 80]
	mov r12d, eax
	mov r10, qword ptr [rbp - 72]
	mov r15, qword ptr [rbp - 64]
	mov r14d, 4294967295
	mov rax, r9
	mov rsi, r8
	mov r11, r15
	add rax, 1
	adc rsi, 0
	setb cl
	movzx edx, cl
	movabs rcx, -4294967296
	add rcx, rsi
	adc rdx, -1
	sar rdx, 63
	mov rsi, rdx
	add rsi, r10
	adc rdx, 0
	sar rdx, 63
	add r11, rdx
	mov rdi, r11
	adc rdx, 0
	xor ebx, ebx
	add rdi, r14
	mov rdi, r13
	sbb rbx, rdx
	add r11, r14
	adc rdx, -1
	and rax, rbx
	and rcx, rbx
	and rsi, rbx
	and r11, rbx
	xor ebx, ebx
	and r9, rdx
	and r8, rdx
	and r10, rdx
	and rdx, r15
	or rax, r9
	or rcx, r8
	or rsi, r10
	or r11, rdx
	mov qword ptr [rbp - 88], rax
	mov qword ptr [rbp - 80], rcx
	mov qword ptr [rbp - 72], rsi
	mov qword ptr [rbp - 64], r11
	or rsi, rcx
	or r11, rax
	or r11, rsi
	mov eax, r11d
	shr r11, 32
	or rax, r11
	sete bl
	call p256_point_double
	lea r14, [rbp - 152]
	andn edi, r12d, ebx
	mov ecx, 96
	mov rdx, r13
	mov rsi, r14
	.byte 0x67,0xe8,0xb2,0x9f,0xff,0xff
	mov rdi, qword ptr [rbp - 56]
	mov rsi, r14
	call p256_point_encode
	and r12d, ebx
	andn eax, r12d, dword ptr [rbp - 44]
	add rsp, 216
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
.L15ff34:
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
	.size p256_muladd, . - p256_muladd
.endif

// Reads and validates an encoded P-256 point.
.ifndef FROM_C_p256_point_decode
	.section .text.p256_point_decode,"ax",@progbits
	.globl p256_point_decode
	.type p256_point_decode,@function
p256_point_decode:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 152
	mov rcx, qword ptr [rsi + 1]
	movzx eax, byte ptr [rsi]
	lea r15, [rip + online_crypto_data_349ce80]
	lea r14, [rbp - 80]
	mov qword ptr [rbp - 96], rdi
	mov rdi, r14
	mov rdx, r15
	movbe qword ptr [rbp - 56], rcx
	mov byte ptr [rbp - 41], al
	mov rax, qword ptr [rsi + 9]
	movbe qword ptr [rbp - 64], rax
	mov rax, qword ptr [rsi + 17]
	movbe qword ptr [rbp - 72], rax
	mov rax, qword ptr [rsi + 25]
	movbe qword ptr [rbp - 80], rax
	mov rax, qword ptr [rsi + 33]
	movbe qword ptr [rbp - 104], rax
	mov rax, qword ptr [rsi + 41]
	movbe qword ptr [rbp - 112], rax
	mov rax, qword ptr [rsi + 49]
	movbe qword ptr [rbp - 120], rax
	mov rax, qword ptr [rsi + 57]
	mov rsi, r14
	movbe qword ptr [rbp - 128], rax
	call p256_montymul
	lea r12, [rbp - 128]
	mov rdx, r15
	mov rdi, r12
	mov rsi, r12
	call p256_montymul
	lea rdi, [rbp - 192]
	mov rsi, r12
	mov rdx, r12
	call p256_montymul
	lea r15, [rbp - 160]
	mov rsi, r14
	mov rdx, r14
	mov rdi, r15
	call p256_montymul
	mov rdi, r15
	mov rsi, r15
	mov rdx, r14
	call p256_montymul
	mov r11, qword ptr [rbp - 192]
	xor r13d, r13d
	sub r11, qword ptr [rbp - 160]
	mov eax, 0
	mov rcx, qword ptr [rbp - 184]
	mov esi, 0
	mov edi, 0
	mov r12, qword ptr [rbp - 168]
	mov edx, 4294967295
	mov rbx, qword ptr [rbp - 80]
	vmovups ymm0, ymmword ptr [rbp - 80]
	vmovups ymm1, ymmword ptr [rip + online_crypto_block_aed1e0]
	lea rdx, [rdx + 1]
	mov qword ptr [rbp - 88], rdx
	sbb rax, rax
	sub rcx, qword ptr [rbp - 152]
	sbb rsi, rsi
	add rcx, rax
	adc rsi, rax
	mov rax, qword ptr [rbp - 176]
	sub rax, qword ptr [rbp - 144]
	mov r8, rsi
	sbb rdi, rdi
	sar r8, 63
	add rax, rsi
	mov esi, 0
	adc r8, rdi
	sub r12, qword ptr [rbp - 136]
	mov rdi, r8
	sbb rsi, rsi
	sar rdi, 63
	add r12, r8
	mov r8d, 0
	adc rdi, rsi
	mov r10d, edi
	and r10d, 1
	sub r11, r10
	sbb r8, r8
	shl rdi, 32
	and rdi, rdx
	add rcx, r8
	adc r8, 0
	add rcx, rdi
	adc r8, 0
	xor r9d, r9d
	add r12, r10
	mov r10, qword ptr [rbp - 64]
	setb r9b
	sub r12, rdi
	mov rdi, r8
	sbb r9, 0
	add rdi, rax
	mov rdi, r12
	adc rdi, 0
	mov edi, 0
	adc r9, 0
	and r9d, 1
	add r8, rax
	adc r12, r9
	sub r11, r9
	sbb rdi, rdi
	shl r9, 32
	add rcx, rdi
	adc rdi, 0
	add rcx, r9
	adc rdi, 0
	sub r12, r9
	mov r9, qword ptr [rbp - 56]
	add rdi, r8
	mov r8, qword ptr [rbp - 72]
	adc r12, 0
	add r11, rbx
	mov r15, r8
	adc r15, 0
	setb sil
	xor edx, edx
	add rdi, r10
	setb dl
	xor r14d, r14d
	add r12, r9
	setb r14b
	add r15, rcx
	movzx ecx, sil
	adc rdi, rcx
	mov rcx, r14
	adc rdx, r12
	setb sil
	adc rcx, 0
	add sil, -1
	mov r12, rcx
	adc r11, r14
	mov r14d, 0
	adc r15, 0
	setb sil
	shl r12, 32
	sub r15, r12
	movzx esi, sil
	sbb rsi, 0
	and esi, 1
	neg rsi
	add rdi, rsi
	adc rsi, 0
	mov rax, rsi
	sar rax, 63
	sub rdx, rcx
	sbb r14, r14
	add rdx, r12
	adc r14, 0
	add rdx, rsi
	adc r14, rax
	add r11, r14
	mov rcx, r14
	adc r15, 0
	setb al
	shl rcx, 32
	sub r15, rcx
	movzx eax, al
	sbb rax, 0
	sub rcx, r14
	mov r14, r8
	and eax, 1
	lea r12, [rcx + rdx]
	neg rax
	add rdi, rax
	adc r12, rax
	add r11, rbx
	adc r14, 0
	setb cl
	xor eax, eax
	add rdi, r10
	setb al
	xor edx, edx
	add r12, r9
	movzx ecx, cl
	setb dl
	add r14, r15
	adc rdi, rcx
	mov r15, rdx
	adc rax, r12
	setb cl
	adc r15, 0
	add cl, -1
	adc r11, rdx
	mov rdx, r15
	adc r14, 0
	setb cl
	shl rdx, 32
	sub r14, rdx
	movzx ecx, cl
	sbb rcx, 0
	and ecx, 1
	neg rcx
	add rdi, rcx
	adc rcx, 0
	mov rsi, rcx
	sar rsi, 63
	sub rax, r15
	mov r15d, 0
	sbb r15, r15
	add rax, rdx
	adc r15, 0
	add rax, rcx
	adc r15, rsi
	add r11, r15
	mov rdx, r15
	adc r14, 0
	setb cl
	shl rdx, 32
	sub r14, rdx
	movzx ecx, cl
	sbb rcx, 0
	sub rdx, r15
	and ecx, 1
	lea r15, [rdx + rax]
	neg rcx
	add rdi, rcx
	adc r15, rcx
	add r11, rbx
	adc r8, 0
	setb cl
	xor eax, eax
	add rdi, r10
	setb al
	xor edx, edx
	add r15, r9
	movzx ecx, cl
	setb dl
	add r8, r14
	adc rdi, rcx
	mov r9, rdx
	adc rax, r15
	setb cl
	adc r9, 0
	add cl, -1
	adc r11, rdx
	adc r8, 0
	setb cl
	movzx r10d, cl
	mov rcx, r9
	shl rcx, 32
	sub r8, rcx
	sbb r10, 0
	and r10d, 1
	neg r10
	add rdi, r10
	adc r10, 0
	mov rdx, r10
	sar rdx, 63
	sub rax, r9
	mov r9d, 0
	sbb r9, r9
	add rax, rcx
	adc r9, 0
	add rax, r10
	adc r9, rdx
	add r11, r9
	mov rdx, r9
	adc r8, 0
	setb cl
	shl rdx, 32
	movzx ecx, cl
	sub r8, rdx
	sbb rcx, 0
	sub rdx, r9
	movabs r9, 2838148052449706529
	and ecx, 1
	lea r10, [rdx + rax]
	mov eax, 0
	movabs rdx, 5985277524727025520
	neg rcx
	add rdi, rcx
	adc r10, rcx
	add r9, r11
	adc rax, -1
	mov rcx, rax
	sar rcx, 63
	add rax, r8
	mov r8d, 0
	adc rcx, 0
	add rdx, rax
	movabs rax, 1899920169839284522
	adc rcx, -1
	mov rsi, rcx
	sar rsi, 63
	add rcx, rdi
	movabs rdi, 2580555864783501260
	adc rsi, 0
	add rax, rcx
	adc rsi, -1
	mov r11, rsi
	sar r11, 63
	add rsi, r10
	adc r11, 0
	add rdi, rsi
	mov esi, 4294967295
	adc r11, -1
	mov ecx, r11d
	and ecx, 1
	sub r9, rcx
	sbb r8, r8
	shl r11, 32
	and r11, qword ptr [rbp - 88]
	add rdx, r8
	adc r8, 0
	add rdx, r11
	adc r8, 0
	xor r10d, r10d
	add rdi, rcx
	setb r10b
	sub rdi, r11
	mov rcx, r8
	sbb r10, 0
	add rcx, rax
	mov rcx, rdi
	adc rcx, 0
	adc r10, 0
	and r10d, 1
	add r8, rax
	mov eax, 0
	adc rdi, r10
	sub r9, r10
	sbb rax, rax
	shl r10, 32
	mov r15, r9
	add rdx, rax
	adc rax, 0
	add rdx, r10
	adc rax, 0
	sub rdi, r10
	mov r10d, 0
	add rax, r8
	movabs r8, -4294967296
	adc rdi, 0
	add r15, 1
	adc r8, rdx
	mov r11, rdi
	adc r10, -1
	sar r10, 63
	mov r14, r10
	add r14, rax
	adc r10, 0
	sar r10, 63
	add r11, r10
	mov rcx, r11
	adc r10, 0
	add rcx, rsi
	sbb r13, r10
	add r11, rsi
	adc r10, -1
	and r15, r13
	and r8, r13
	and r14, r13
	and r11, r13
	and r9, r10
	and rdx, r10
	and rax, r10
	and r10, rdi
	or r15, r9
	or r8, rdx
	or r14, rax
	or r11, r10
	or r8, r15
	or r11, r14
	or r11, r8
	mov eax, r11d
	shr r11, 32
	or rax, r11
	mov rax, qword ptr [rbp - 96]
	vmovups ymmword ptr [rax], ymm0
	vmovups ymm0, ymmword ptr [rbp - 128]
	vmovups ymmword ptr [rax + 32], ymm0
	vmovups ymmword ptr [rax + 64], ymm1
	sete al
	cmp byte ptr [rbp - 41], 4
	sete cl
	and cl, al
	movzx eax, cl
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
	int3
	int3
	int3
	int3
	int3
	int3
	.size p256_point_decode, . - p256_point_decode
.endif

// Scalar multiplication of a P-256 point.
.ifndef FROM_C_p256_point_mul
	.section .text.p256_point_mul,"ax",@progbits
	.globl p256_point_mul
	.type p256_point_mul,@function
p256_point_mul:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 1992
	vmovups ymm0, ymmword ptr [rdi]
	vmovups ymm1, ymmword ptr [rdi + 32]
	vmovups ymm2, ymmword ptr [rdi + 64]
	mov r14d, 2
	lea rbx, [rbp - 1936]
	mov qword ptr [rbp - 72], rdx
	mov qword ptr [rbp - 64], rsi
	mov qword ptr [rbp - 56], rdi
	vmovups ymmword ptr [rbp - 1968], ymm2
	vmovups ymmword ptr [rbp - 2000], ymm1
	vmovups ymmword ptr [rbp - 2032], ymm0
	jmp .L160570
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L160550:
	lea rsi, [rbp + rax - 2032]
	mov rdi, rbx
	vzeroupper
	call p256_point_add
.L160563:
	inc r14
	add rbx, 96
	cmp r14, 16
	je .L1605b9
.L160570:
	mov eax, r14d
	shr eax
	lea rax, [rax + 2*rax]
	shl rax, 5
	vmovups ymm0, ymmword ptr [rbp + rax - 2128]
	vmovups ymm1, ymmword ptr [rbp + rax - 2096]
	vmovups ymm2, ymmword ptr [rbp + rax - 2064]
	vmovups ymmword ptr [rbx + 64], ymm2
	vmovups ymmword ptr [rbx + 32], ymm1
	vmovups ymmword ptr [rbx], ymm0
	test r14b, 1
	jne .L160550
	mov rdi, rbx
	vzeroupper
	call p256_point_double
	jmp .L160563
.L1605b9:
	vmovups ymm0, ymmword ptr [rbp - 1968]
	vmovups ymm1, ymmword ptr [rbp - 1872]
	lea rsi, [rbp - 1968]
	lea rdx, [rbp - 1872]
	lea rdi, [rbp - 592]
	vmovups ymmword ptr [rbp - 1968], ymm1
	vmovups ymmword ptr [rbp - 112], ymm0
	vmovups ymmword ptr [rbp - 1872], ymm0
	vzeroupper
	call p256_montymul
	vmovups ymm0, ymmword ptr [rbp - 1776]
	vmovups ymm1, ymmword ptr [rbp - 1680]
	lea rsi, [rbp - 1776]
	lea rdx, [rbp - 1680]
	lea rdi, [rbp - 560]
	vmovups ymmword ptr [rbp - 1776], ymm1
	vmovups ymmword ptr [rbp - 112], ymm0
	vmovups ymmword ptr [rbp - 1680], ymm0
	vzeroupper
	call p256_montymul
	vmovups ymm0, ymmword ptr [rbp - 1584]
	vmovups ymm1, ymmword ptr [rbp - 1488]
	lea rsi, [rbp - 1584]
	lea rdx, [rbp - 1488]
	lea rdi, [rbp - 528]
	vmovups ymmword ptr [rbp - 1584], ymm1
	vmovups ymmword ptr [rbp - 112], ymm0
	vmovups ymmword ptr [rbp - 1488], ymm0
	vzeroupper
	call p256_montymul
	vmovups ymm0, ymmword ptr [rbp - 1392]
	vmovups ymm1, ymmword ptr [rbp - 1296]
	lea rsi, [rbp - 1392]
	lea rdx, [rbp - 1296]
	lea rdi, [rbp - 496]
	vmovups ymmword ptr [rbp - 1392], ymm1
	vmovups ymmword ptr [rbp - 112], ymm0
	vmovups ymmword ptr [rbp - 1296], ymm0
	vzeroupper
	call p256_montymul
	vmovups ymm0, ymmword ptr [rbp - 1200]
	vmovups ymm1, ymmword ptr [rbp - 1104]
	lea rsi, [rbp - 1200]
	lea rdx, [rbp - 1104]
	lea rdi, [rbp - 464]
	vmovups ymmword ptr [rbp - 1200], ymm1
	vmovups ymmword ptr [rbp - 112], ymm0
	vmovups ymmword ptr [rbp - 1104], ymm0
	vzeroupper
	call p256_montymul
	vmovups ymm0, ymmword ptr [rbp - 1008]
	vmovups ymm1, ymmword ptr [rbp - 912]
	lea rsi, [rbp - 1008]
	lea rdx, [rbp - 912]
	lea rdi, [rbp - 432]
	vmovups ymmword ptr [rbp - 1008], ymm1
	vmovups ymmword ptr [rbp - 112], ymm0
	vmovups ymmword ptr [rbp - 912], ymm0
	vzeroupper
	call p256_montymul
	vmovups ymm0, ymmword ptr [rbp - 816]
	vmovups ymm1, ymmword ptr [rbp - 720]
	lea rsi, [rbp - 816]
	lea rdx, [rbp - 720]
	lea rdi, [rbp - 400]
	vmovups ymmword ptr [rbp - 816], ymm1
	vmovups ymmword ptr [rbp - 112], ymm0
	vmovups ymmword ptr [rbp - 720], ymm0
	vzeroupper
	call p256_montymul
	vmovups ymm0, ymmword ptr [rbp - 624]
	vmovups ymm1, ymmword ptr [rip + online_crypto_block_aed1e0]
	mov r12d, 1
	mov r14d, 2
	vmovups ymmword ptr [rbp - 368], ymm0
	vmovups ymmword ptr [rbp - 624], ymm1
	jmp .L1607d4
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1607c0:
	mov r14, qword ptr [rbp - 80]
	inc r12d
	add r14d, r14d
	cmp r12d, 4
	je .L160a7d
.L1607d4:
	lea rdi, [rbp - 1968]
	lea rbx, [rbp - 560]
	mov rsi, rdi
	mov rdx, rbx
	vzeroupper
	call p256_montymul
	lea rdi, [rbp - 1872]
	mov rdx, rbx
	mov rsi, rdi
	call p256_montymul
	mov eax, 2
	lea rdi, [rbp - 1776]
	shrx eax, eax, r12d
	mov rsi, rdi
	xor eax, 1
	shl eax, 5
	lea rdx, [rbp + rax - 592]
	call p256_montymul
	mov eax, 3
	lea rdi, [rbp - 1680]
	shrx eax, eax, r12d
	mov rsi, rdi
	xor eax, 1
	shl eax, 5
	lea rdx, [rbp + rax - 592]
	call p256_montymul
	mov eax, 4
	lea rdi, [rbp - 1584]
	shrx eax, eax, r12d
	mov rsi, rdi
	xor eax, 1
	shl eax, 5
	lea rdx, [rbp + rax - 592]
	call p256_montymul
	mov eax, 5
	lea rdi, [rbp - 1488]
	shrx eax, eax, r12d
	mov rsi, rdi
	xor eax, 1
	shl eax, 5
	lea rdx, [rbp + rax - 592]
	call p256_montymul
	mov eax, 6
	lea rdi, [rbp - 1392]
	shrx eax, eax, r12d
	mov rsi, rdi
	xor eax, 1
	shl eax, 5
	lea rdx, [rbp + rax - 592]
	call p256_montymul
	mov eax, 7
	lea rdi, [rbp - 1296]
	shrx eax, eax, r12d
	mov rsi, rdi
	xor eax, 1
	shl eax, 5
	lea rdx, [rbp + rax - 592]
	call p256_montymul
	mov eax, 8
	lea rdi, [rbp - 1200]
	shrx eax, eax, r12d
	mov rsi, rdi
	xor eax, 1
	shl eax, 5
	lea rdx, [rbp + rax - 592]
	call p256_montymul
	mov eax, 9
	lea rdi, [rbp - 1104]
	shrx eax, eax, r12d
	mov rsi, rdi
	xor eax, 1
	shl eax, 5
	lea rdx, [rbp + rax - 592]
	call p256_montymul
	mov eax, 10
	lea rdi, [rbp - 1008]
	shrx eax, eax, r12d
	mov rsi, rdi
	xor eax, 1
	shl eax, 5
	lea rdx, [rbp + rax - 592]
	call p256_montymul
	mov eax, 11
	lea rdi, [rbp - 912]
	shrx eax, eax, r12d
	mov rsi, rdi
	xor eax, 1
	shl eax, 5
	lea rdx, [rbp + rax - 592]
	call p256_montymul
	mov eax, 12
	lea rdi, [rbp - 816]
	shrx eax, eax, r12d
	mov rsi, rdi
	xor eax, 1
	shl eax, 5
	lea rdx, [rbp + rax - 592]
	call p256_montymul
	mov eax, 13
	lea rdi, [rbp - 720]
	shrx eax, eax, r12d
	mov rsi, rdi
	xor eax, 1
	shl eax, 5
	lea rdx, [rbp + rax - 592]
	call p256_montymul
	mov eax, 14
	lea rdi, [rbp - 624]
	shrx eax, eax, r12d
	mov rsi, rdi
	xor eax, 1
	shl eax, 5
	lea rdx, [rbp + rax - 592]
	call p256_montymul
	lea eax, [r14 + 14]
	mov qword ptr [rbp - 80], r14
	sarx r13d, eax, r12d
	mov dword ptr [rbp - 44], r13d
	sar r13d
	test r13d, r13d
	jle .L160a4c
	lea r15, [rbp - 592]
	mov r14d, r13d
	mov rbx, r15
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L160a30:
	lea rdx, [r15 + 32]
	mov rdi, rbx
	mov rsi, r15
	call p256_montymul
	add r15, 64
	add rbx, 32
	dec r14
	jne .L160a30
.L160a4c:
	mov ecx, dword ptr [rbp - 44]
	test cl, 1
	je .L1607c0
	movsxd rcx, ecx
	movsxd rax, r13d
	shl rcx, 5
	shl rax, 5
	vmovups ymm0, ymmword ptr [rbp + rcx - 592]
	vmovups ymmword ptr [rbp + rax - 592], ymm0
	jmp .L1607c0
.L160a7d:
	lea rsi, [rbp - 592]
	lea rdi, [rbp - 112]
	vzeroupper
	call p256_field_invert
	lea rbx, [rbp - 176]
	lea r14, [rbp - 144]
	xor r12d, r12d
	xor r13d, r13d
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L160ab0:
	lea rsi, [rbp + r13 - 1968]
	mov rdi, rbx
	lea rdx, [rbp - 112]
	lea r15, [rbp + r13 - 2032]
	call p256_montymul
	mov rdi, r14
	mov rsi, rbx
	mov rdx, rbx
	call p256_montymul
	mov rdi, rbx
	mov rsi, rbx
	mov rdx, r14
	call p256_montymul
	lea rdi, [rbp + r12 - 2032]
	mov rsi, r15
	mov rdx, r14
	call p256_montymul
	lea rdi, [rbp + r12 - 2000]
	lea rsi, [rbp + r13 - 2000]
	mov rdx, rbx
	call p256_montymul
	add r13, 96
	add r12, 64
	cmp r13, 1440
	jne .L160ab0
	mov rdi, qword ptr [rbp - 56]
	mov rdx, qword ptr [rbp - 64]
	mov rcx, qword ptr [rbp - 72]
	lea rsi, [rbp - 2032]
	call p256_point_mulgen
	add rsp, 1992
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	int3
	int3
	.size p256_point_mul, . - p256_point_mul
.endif

// Converts a point to affine form and writes it.
.ifndef FROM_C_p256_point_encode
	.section .text.p256_point_encode,"ax",@progbits
	.globl p256_point_encode
	.type p256_point_encode,@function
p256_point_encode:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 152
	lea r15, [rbp - 160]
	mov r14, rsi
	mov rbx, rdi
	add rsi, 64
	mov rdi, r15
	mov qword ptr [rbp - 120], r14
	call p256_field_invert
	lea r12, [rbp - 192]
	mov rsi, r15
	mov rdx, r15
	mov rdi, r12
	call p256_montymul
	mov rdi, r15
	mov rsi, r15
	mov rdx, r12
	call p256_montymul
	mov rdi, r12
	mov rsi, r14
	mov rdx, r12
	call p256_montymul
	lea rsi, [r14 + 32]
	mov rdi, r15
	mov rdx, r15
	call p256_montymul
	lea r13, [rip + online_crypto_data_349cea0]
	mov rdi, r12
	mov rsi, r12
	mov rdx, r13
	call p256_montymul
	mov rdi, r15
	mov rsi, r15
	mov rdx, r13
	call p256_montymul
	mov rcx, qword ptr [rbp - 160]
	mov r14, qword ptr [rbp - 152]
	mov rdx, qword ptr [rbp - 144]
	mov r12, qword ptr [rbp - 192]
	mov r11, qword ptr [rbp - 184]
	mov r8d, 4294967295
	mov rdi, qword ptr [rbp - 176]
	mov rsi, qword ptr [rbp - 168]
	mov qword ptr [rbp - 96], rcx
	add rcx, 1
	mov qword ptr [rbp - 88], r14
	mov r13, r11
	mov qword ptr [rbp - 80], rdx
	adc r14, 0
	mov qword ptr [rbp - 112], rcx
	setb al
	movzx r10d, al
	movabs rax, -4294967296
	add r14, rax
	adc r10, -1
	mov qword ptr [rbp - 64], r14
	mov r14, qword ptr [rbp - 136]
	mov byte ptr [rbx], 4
	sar r10, 63
	mov rcx, r10
	add rcx, rdx
	mov rdx, rsi
	adc r10, 0
	mov qword ptr [rbp - 72], r14
	mov qword ptr [rbp - 104], rcx
	sar r10, 63
	add r14, r10
	mov rcx, r14
	adc r10, 0
	xor r15d, r15d
	add rcx, r8
	mov ecx, 0
	sbb rcx, r10
	add r14, r8
	mov qword ptr [rbp - 48], rcx
	mov rcx, r12
	adc r10, -1
	add rcx, 1
	adc r13, 0
	mov qword ptr [rbp - 56], rcx
	setb cl
	add r13, rax
	movzx ecx, cl
	adc rcx, -1
	sar rcx, 63
	mov r9, rcx
	add r9, rdi
	adc rcx, 0
	sar rcx, 63
	add rdx, rcx
	mov rax, rdx
	adc rcx, 0
	add rax, r8
	sbb r15, rcx
	add rdx, r8
	mov r8, qword ptr [rbp - 48]
	adc rcx, -1
	and rdx, r15
	and r12, rcx
	and r11, rcx
	and rdi, rcx
	and rcx, rsi
	mov rsi, qword ptr [rbp - 88]
	or rdx, rcx
	mov rcx, r9
	mov rax, rdx
	and rcx, r15
	shr rax, 56
	or rcx, rdi
	mov rdi, qword ptr [rbp - 80]
	mov byte ptr [rbx + 1], al
	mov rax, rdx
	and rsi, r10
	shr rax, 48
	mov byte ptr [rbx + 2], al
	mov rax, rdx
	shr rax, 40
	and rdi, r10
	mov byte ptr [rbx + 3], al
	mov rax, rdx
	shr rax, 32
	mov byte ptr [rbx + 4], al
	mov eax, edx
	shr eax, 24
	mov byte ptr [rbx + 5], al
	mov eax, edx
	shr eax, 16
	mov byte ptr [rbx + 6], al
	mov rax, rcx
	mov byte ptr [rbx + 7], dh
	mov byte ptr [rbx + 8], dl
	mov rdx, qword ptr [rbp - 96]
	shr rax, 56
	mov byte ptr [rbx + 9], al
	mov rax, rcx
	shr rax, 48
	mov byte ptr [rbx + 10], al
	mov rax, rcx
	and rdx, r10
	and r10, qword ptr [rbp - 72]
	shr rax, 40
	mov byte ptr [rbx + 11], al
	mov rax, rcx
	shr rax, 32
	mov byte ptr [rbx + 12], al
	mov eax, ecx
	shr eax, 24
	mov byte ptr [rbx + 13], al
	mov eax, ecx
	shr eax, 16
	mov byte ptr [rbx + 14], al
	mov byte ptr [rbx + 15], ch
	mov byte ptr [rbx + 16], cl
	mov rcx, r13
	and rcx, r15
	or rcx, r11
	mov rax, rcx
	shr rax, 56
	mov byte ptr [rbx + 17], al
	mov rax, rcx
	shr rax, 48
	mov byte ptr [rbx + 18], al
	mov rax, rcx
	shr rax, 40
	mov byte ptr [rbx + 19], al
	mov rax, rcx
	shr rax, 32
	mov byte ptr [rbx + 20], al
	mov eax, ecx
	shr eax, 24
	mov byte ptr [rbx + 21], al
	mov eax, ecx
	shr eax, 16
	mov byte ptr [rbx + 22], al
	mov byte ptr [rbx + 23], ch
	mov byte ptr [rbx + 24], cl
	mov rcx, qword ptr [rbp - 56]
	and rcx, r15
	or rcx, r12
	mov rax, rcx
	shr rax, 56
	mov byte ptr [rbx + 25], al
	mov rax, rcx
	shr rax, 48
	mov byte ptr [rbx + 26], al
	mov rax, rcx
	shr rax, 40
	mov byte ptr [rbx + 27], al
	mov rax, rcx
	shr rax, 32
	mov byte ptr [rbx + 28], al
	mov eax, ecx
	shr eax, 24
	mov byte ptr [rbx + 29], al
	mov eax, ecx
	shr eax, 16
	mov byte ptr [rbx + 30], al
	mov byte ptr [rbx + 31], ch
	mov byte ptr [rbx + 32], cl
	mov rcx, r14
	and rcx, r8
	or rcx, r10
	mov rax, rcx
	shr rax, 56
	mov byte ptr [rbx + 33], al
	mov rax, rcx
	shr rax, 48
	mov byte ptr [rbx + 34], al
	mov rax, rcx
	shr rax, 40
	mov byte ptr [rbx + 35], al
	mov rax, rcx
	shr rax, 32
	mov byte ptr [rbx + 36], al
	mov eax, ecx
	shr eax, 24
	mov byte ptr [rbx + 37], al
	mov eax, ecx
	shr eax, 16
	mov byte ptr [rbx + 38], al
	mov byte ptr [rbx + 39], ch
	mov byte ptr [rbx + 40], cl
	mov rcx, qword ptr [rbp - 104]
	and rcx, r8
	or rcx, rdi
	mov rax, rcx
	shr rax, 56
	mov byte ptr [rbx + 41], al
	mov rax, rcx
	shr rax, 48
	mov byte ptr [rbx + 42], al
	mov rax, rcx
	shr rax, 40
	mov byte ptr [rbx + 43], al
	mov rax, rcx
	shr rax, 32
	mov byte ptr [rbx + 44], al
	mov eax, ecx
	shr eax, 24
	mov byte ptr [rbx + 45], al
	mov eax, ecx
	shr eax, 16
	mov byte ptr [rbx + 46], al
	mov byte ptr [rbx + 47], ch
	mov byte ptr [rbx + 48], cl
	mov rcx, qword ptr [rbp - 64]
	and rcx, r8
	or rcx, rsi
	mov rax, rcx
	shr rax, 56
	mov byte ptr [rbx + 49], al
	mov rax, rcx
	shr rax, 48
	mov byte ptr [rbx + 50], al
	mov rax, rcx
	shr rax, 40
	mov byte ptr [rbx + 51], al
	mov rax, rcx
	shr rax, 32
	mov byte ptr [rbx + 52], al
	mov eax, ecx
	shr eax, 24
	mov byte ptr [rbx + 53], al
	mov eax, ecx
	shr eax, 16
	mov byte ptr [rbx + 54], al
	mov byte ptr [rbx + 55], ch
	mov byte ptr [rbx + 56], cl
	mov rcx, qword ptr [rbp - 112]
	and rcx, r8
	or rcx, rdx
	mov rax, rcx
	shr rax, 56
	mov byte ptr [rbx + 57], al
	mov rax, rcx
	shr rax, 48
	mov byte ptr [rbx + 58], al
	mov rax, rcx
	shr rax, 40
	mov byte ptr [rbx + 59], al
	mov rax, rcx
	shr rax, 32
	mov byte ptr [rbx + 60], al
	mov eax, ecx
	shr eax, 24
	mov byte ptr [rbx + 61], al
	mov eax, ecx
	shr eax, 16
	mov byte ptr [rbx + 62], al
	mov rax, qword ptr [rbp - 120]
	mov byte ptr [rbx + 63], ch
	mov byte ptr [rbx + 64], cl
	vmovdqu xmm0, xmmword ptr [rax + 64]
	vpor xmm0, xmm0, xmmword ptr [rax + 80]
	vpshufd xmm1, xmm0, 238
	vpor xmm0, xmm0, xmm1
	vmovq rax, xmm0
	mov rdx, rax
	mov ecx, eax
	xor eax, eax
	shr rdx, 32
	or rcx, rdx
	setne al
	add rsp, 152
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
	.size p256_point_encode, . - p256_point_encode
.endif

// P-256 field Montgomery multiplication.
.ifndef FROM_C_p256_montymul
	.section .text.p256_montymul,"ax",@progbits
	.globl p256_montymul
	.type p256_montymul,@function
p256_montymul:
	push rbp
	push r15
	push r14
	push r13
	push r12
	push rbx
	mov r9, rdx
	mov qword ptr [rsp - 24], rdi
	mov rdx, qword ptr [rdx]
	mov rdi, qword ptr [rsi]
	mov r13d, 1
	mov qword ptr [rsp - 8], rsi
	mov rcx, qword ptr [r9 + 8]
	mulx r8, r10, rdi
	mov qword ptr [rsp - 16], rdx
	mov rdx, rcx
	mulx r14, rdx, rdi
	mov r11, r10
	mov rbx, r10
	add rdx, r8
	mov r8, qword ptr [r9 + 16]
	mov r9, qword ptr [r9 + 24]
	adc r14, 0
	shl r11, 32
	add r11, rdx
	adc r14, 0
	shr rbx, 32
	mov rdx, r8
	mulx r15, rdx, rdi
	add rbx, rdx
	mov rdx, r9
	mulx rax, rdi, rdi
	adc r15, 0
	add rbx, r14
	mov rdx, r10
	adc r15, 0
	add rdi, r10
	adc rax, 0
	add rdi, r15
	movabs r15, -4294967296
	mulx r15, r12, r15
	adc rax, 0
	add r12, rdi
	adc r15, rax
	setb dl
	movzx r14d, dl
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L161040:
	mov rax, qword ptr [rsp - 8]
	mov rdx, qword ptr [rax + 8*r13]
	mulx rdi, r10, qword ptr [rsp - 16]
	mulx rax, rbp, rcx
	add rbp, rbx
	adc rax, 0
	add r10, r11
	adc rbp, rdi
	mulx r11, rdi, r8
	mov rbx, r10
	adc rax, 0
	add rdi, r12
	adc r11, 0
	add rdi, rax
	mulx rsi, rax, r9
	mov rdx, r10
	adc r11, 0
	add rax, r15
	adc rsi, 0
	add rax, r11
	mov r11, r10
	movabs r10, -4294967295
	adc rsi, 0
	shl r11, 32
	mulx r15, r12, r10
	shr rbx, 32
	add r11, rbp
	adc rbx, rdi
	adc r12, rax
	lea rax, [rsi + r14]
	adc r15, rax
	setb al
	add rsi, r14
	movzx r14d, al
	adc r14, 0
	inc r13
	cmp r13, 4
	jne .L161040
	mov rax, r14
	xor ecx, ecx
	shl rax, 32
	sub rbx, rax
	sbb rcx, rcx
	add r11, r14
	adc rbx, 0
	adc rcx, 0
	sar rcx, 63
	add r12, rcx
	adc rcx, 0
	sub r15, r14
	sar rcx, 63
	add r15, rax
	add r15, rcx
	mov rcx, qword ptr [rsp - 24]
	mov qword ptr [rcx], r11
	mov qword ptr [rcx + 8], rbx
	mov qword ptr [rcx + 16], r12
	mov qword ptr [rcx + 24], r15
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
	.size p256_montymul, . - p256_montymul
.endif

// Doubles a P-256 point.
.ifndef FROM_C_p256_point_double
	.section .text.p256_point_double,"ax",@progbits
	.globl p256_point_double
	.type p256_point_double,@function
p256_point_double:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 168
	lea rdx, [rdi + 64]
	mov rbx, rdi
	lea rdi, [rbp - 80]
	mov rsi, rdx
	mov qword ptr [rbp - 96], rdx
	call p256_montymul
	mov r13, qword ptr [rbp - 80]
	mov rsi, qword ptr [rbx + 8]
	mov r12, qword ptr [rbx]
	mov r10, qword ptr [rbp - 72]
	mov r11, qword ptr [rbp - 56]
	mov rax, rbx
	mov r14, qword ptr [rbx + 16]
	mov rdx, qword ptr [rbp - 64]
	mov qword ptr [rbp - 168], rbx
	mov r15, r13
	mov rdi, rsi
	mov r8, r11
	add r15, r12
	adc rdi, 0
	setb cl
	add rdi, r10
	movzx r9d, cl
	mov rcx, qword ptr [rax + 24]
	adc r9, r14
	setb bl
	xor eax, eax
	movzx ebx, bl
	add r8, rcx
	setb al
	add r9, rdx
	adc r8, rbx
	mov rbx, rax
	mov qword ptr [rbp - 48], rax
	setb byte ptr [rbp - 88]
	adc rbx, 0
	sub r12, r13
	mov r13d, 0
	sbb r13, r13
	sub rsi, r10
	mov r10d, 0
	sbb r10, r10
	add rsi, r13
	adc r10, r13
	sub r14, rdx
	mov edx, 0
	mov rax, r10
	sbb rdx, rdx
	sar rax, 63
	add r14, r10
	mov r10d, 0
	adc rax, rdx
	sub rcx, r11
	mov edx, 0
	mov r13, rax
	sbb rdx, rdx
	sar r13, 63
	add rcx, rax
	adc r13, rdx
	mov edx, 4294967295
	mov eax, r13d
	and eax, 1
	sub r12, rax
	sbb r10, r10
	inc rdx
	shl r13, 32
	and r13, rdx
	add rsi, r10
	mov qword ptr [rbp - 176], rdx
	mov rdx, rbx
	adc r10, 0
	add rsi, r13
	adc r10, 0
	xor r11d, r11d
	add rcx, rax
	setb r11b
	sub rcx, r13
	mov rax, r10
	sbb r11, 0
	add rax, r14
	mov rax, rcx
	adc rax, 0
	adc r11, 0
	and r11d, 1
	add r10, r14
	adc rcx, r11
	add byte ptr [rbp - 88], -1
	adc r15, qword ptr [rbp - 48]
	adc rdi, 0
	setb al
	shl rdx, 32
	sub rdi, rdx
	movzx eax, al
	sbb rax, 0
	and eax, 1
	neg rax
	add r9, rax
	adc rax, 0
	mov r14, rax
	sar r14, 63
	sub r8, rbx
	mov ebx, 0
	sbb rbx, rbx
	add r8, rdx
	adc rbx, 0
	add r8, rax
	adc rbx, r14
	add r15, rbx
	mov rdx, rbx
	adc rdi, 0
	mov qword ptr [rbp - 128], r15
	setb al
	shl rdx, 32
	sub rdi, rdx
	movzx eax, al
	sbb rax, 0
	sub rdx, rbx
	mov qword ptr [rbp - 120], rdi
	lea rdi, [rbp - 160]
	and eax, 1
	add rdx, r8
	mov r13, rdi
	neg rax
	add r9, rax
	adc rdx, rax
	sub r12, r11
	mov eax, 0
	mov qword ptr [rbp - 112], r9
	sbb rax, rax
	shl r11, 32
	mov qword ptr [rbp - 104], rdx
	mov qword ptr [rbp - 80], r12
	lea rdx, [rbp - 128]
	add rsi, rax
	adc rax, 0
	add rsi, r11
	adc rax, 0
	sub rcx, r11
	mov qword ptr [rbp - 72], rsi
	lea rsi, [rbp - 80]
	add rax, r10
	adc rcx, 0
	mov qword ptr [rbp - 64], rax
	mov qword ptr [rbp - 56], rcx
	call p256_montymul
	mov rdi, qword ptr [rbp - 136]
	mov rsi, qword ptr [rbp - 160]
	mov r8, qword ptr [rbp - 144]
	mov rax, qword ptr [rbp - 152]
	mov r15d, 0
	mov r11d, 0
	mov rdx, rdi
	mov rcx, rsi
	mov r10, r8
	lea rbx, [rdi + rdi]
	shr rdx, 63
	shr rcx, 63
	shr r10, 63
	mov r14, rdx
	lea r9, [rcx + 2*rax]
	mov rcx, rax
	shl r14, 32
	sub r9, r14
	sbb r15, r15
	shr rcx, 63
	lea rcx, [rcx + 2*r8]
	add rcx, r15
	adc r15, 0
	mov r12, r15
	sar r12, 63
	sub r10, rdx
	lea rdx, [rdx + 2*rsi]
	sbb r11, r11
	add r10, rbx
	adc r11, 0
	add r10, r14
	adc r11, 0
	add r10, r15
	adc r11, r12
	add rdx, r11
	mov r14, r11
	adc r9, 0
	setb bl
	shl r14, 32
	movzx ebx, bl
	sub r9, r14
	sbb rbx, 0
	sub r14, r11
	and ebx, 1
	add r10, r14
	mov r14, qword ptr [rbp - 168]
	neg rbx
	add rcx, rbx
	adc r10, rbx
	add rdx, rsi
	adc rax, 0
	setb r11b
	xor esi, esi
	add rcx, r8
	setb sil
	xor r8d, r8d
	add r10, rdi
	movzx edi, r11b
	setb r8b
	add rax, r9
	adc rcx, rdi
	mov rdi, r8
	adc rsi, r10
	setb r9b
	adc rdi, 0
	add r9b, -1
	mov r9, rdi
	adc rdx, r8
	adc rax, 0
	setb r8b
	shl r9, 32
	movzx r8d, r8b
	sub rax, r9
	sbb r8, 0
	and r8d, 1
	neg r8
	add rcx, r8
	adc r8, 0
	mov r10, r8
	sar r10, 63
	sub rsi, rdi
	mov edi, 0
	sbb rdi, rdi
	add rsi, r9
	adc rdi, 0
	add rsi, r8
	adc rdi, r10
	add rdx, rdi
	mov r8, rdi
	adc rax, 0
	mov qword ptr [rbp - 80], rdx
	setb dl
	shl r8, 32
	sub rax, r8
	mov qword ptr [rbp - 72], rax
	movzx eax, dl
	sbb rax, 0
	sub r8, rdi
	mov rdi, r13
	and eax, 1
	lea rdx, [r8 + rsi]
	neg rax
	add rcx, rax
	adc rdx, rax
	mov qword ptr [rbp - 64], rcx
	mov qword ptr [rbp - 56], rdx
	lea rdx, [r14 + 32]
	mov rsi, rdx
	mov qword ptr [rbp - 48], rdx
	call p256_montymul
	mov r10, qword ptr [rbp - 136]
	mov rcx, qword ptr [rbp - 160]
	mov r9, qword ptr [rbp - 144]
	mov rdi, qword ptr [rbp - 152]
	mov ebx, 0
	lea r8, [r10 + r10]
	shr r10, 63
	mov rax, r9
	mov r11, r10
	lea rsi, [r10 + 2*rcx]
	shr rcx, 63
	shr rax, 63
	lea rdx, [rcx + 2*rdi]
	shl r11, 32
	sub rdx, r11
	sbb rbx, rbx
	shr rdi, 63
	lea rcx, [rdi + 2*r9]
	mov edi, 0
	add rcx, rbx
	adc rbx, 0
	mov r9, rbx
	sar r9, 63
	sub rax, r10
	sbb rdi, rdi
	add rax, r8
	adc rdi, 0
	add rax, r11
	adc rdi, 0
	add rax, rbx
	mov rbx, r14
	adc rdi, r9
	add rsi, rdi
	mov r8, rdi
	adc rdx, 0
	mov qword ptr [rbp - 160], rsi
	setb sil
	shl r8, 32
	sub rdx, r8
	movzx esi, sil
	sbb rsi, 0
	sub r8, rdi
	mov qword ptr [rbp - 152], rdx
	lea rdi, [rbp - 128]
	mov rdx, r13
	and esi, 1
	add rax, r8
	neg rsi
	add rcx, rsi
	adc rax, rsi
	mov rsi, r14
	mov qword ptr [rbp - 144], rcx
	mov qword ptr [rbp - 136], rax
	call p256_montymul
	mov r8, qword ptr [rbp - 104]
	mov rcx, qword ptr [rbp - 128]
	mov rdi, qword ptr [rbp - 112]
	mov rsi, qword ptr [rbp - 120]
	mov r10d, 0
	lea rdx, [r8 + r8]
	shr r8, 63
	mov rax, rdi
	mov r9, r8
	lea r12, [r8 + 2*rcx]
	shr rcx, 63
	shr rax, 63
	lea r15, [rcx + 2*rsi]
	shl r9, 32
	mov ecx, 0
	sub r15, r9
	sbb r10, r10
	shr rsi, 63
	lea r13, [rsi + 2*rdi]
	mov rdi, rbx
	add r13, r10
	adc r10, 0
	mov rsi, r10
	sar rsi, 63
	sub rax, r8
	sbb rcx, rcx
	add rax, rdx
	adc rcx, 0
	add rax, r9
	adc rcx, 0
	add rax, r10
	adc rcx, rsi
	add r12, rcx
	mov rsi, rcx
	adc r15, 0
	setb dl
	shl rsi, 32
	movzx edx, dl
	sub r15, rsi
	sbb rdx, 0
	sub rsi, rcx
	and edx, 1
	lea r14, [rsi + rax]
	neg rdx
	add r13, rdx
	adc r14, rdx
	lea rdx, [rbp - 80]
	mov rsi, rdx
	call p256_montymul
	mov rcx, qword ptr [rbx]
	mov rax, qword ptr [rbx + 8]
	mov edx, 0
	mov rsi, qword ptr [rbx + 16]
	mov edi, 0
	mov r11, qword ptr [rbp - 176]
	sub rcx, r12
	sbb rdx, rdx
	sub rax, r15
	sbb rdi, rdi
	add rax, rdx
	adc rdi, rdx
	sub rsi, r13
	mov edx, 0
	mov r8, rdi
	sbb rdx, rdx
	sar r8, 63
	add rsi, rdi
	mov edi, 0
	adc r8, rdx
	mov rdx, qword ptr [rbx + 24]
	mov ebx, 0
	mov r9, r8
	sub rdx, r14
	sbb rdi, rdi
	sar r9, 63
	add rdx, r8
	adc r9, rdi
	mov edi, 0
	mov r10d, r9d
	and r10d, 1
	sub rcx, r10
	sbb rdi, rdi
	shl r9, 32
	and r9, r11
	add rax, rdi
	adc rdi, 0
	add rax, r9
	adc rdi, 0
	xor r8d, r8d
	add rdx, r10
	setb r8b
	sub rdx, r9
	mov r9, rdi
	sbb r8, 0
	add r9, rsi
	mov r9, rdx
	adc r9, 0
	adc r8, 0
	and r8d, 1
	add rdi, rsi
	mov esi, 0
	adc rdx, r8
	sub rcx, r8
	sbb rsi, rsi
	shl r8, 32
	add rax, rsi
	adc rsi, 0
	add rax, r8
	adc rsi, 0
	sub rdx, r8
	mov r8d, 0
	add rsi, rdi
	mov edi, 0
	adc rdx, 0
	sub rcx, r12
	sbb rdi, rdi
	sub rax, r15
	sbb r8, r8
	add rax, rdi
	adc r8, rdi
	sub rsi, r13
	mov edi, 0
	mov r10, r8
	sbb rdi, rdi
	sar r10, 63
	add rsi, r8
	adc r10, rdi
	sub rdx, r14
	mov edi, 0
	mov r9, r10
	sbb rdi, rdi
	sar r9, 63
	add rdx, r10
	adc r9, rdi
	mov edi, 0
	mov r10d, r9d
	and r10d, 1
	sub rcx, r10
	sbb rdi, rdi
	shl r9, 32
	and r9, r11
	add rax, rdi
	adc rdi, 0
	add rax, r9
	adc rdi, 0
	xor r8d, r8d
	add rdx, r10
	setb r8b
	sub rdx, r9
	mov r9, rdi
	sbb r8, 0
	add r9, rsi
	mov r9, rdx
	adc r9, 0
	adc r8, 0
	and r8d, 1
	add rdi, rsi
	mov esi, 0
	adc rdx, r8
	sub rcx, r8
	sbb rsi, rsi
	shl r8, 32
	add rax, rsi
	adc rsi, 0
	add rax, r8
	adc rsi, 0
	sub rdx, r8
	mov r8d, 0
	add rsi, rdi
	mov edi, 0
	adc rdx, 0
	sub r12, rcx
	sbb rdi, rdi
	sub r15, rax
	sbb r8, r8
	add r15, rdi
	adc r8, rdi
	sub r13, rsi
	mov edi, 0
	mov r9, r8
	sbb rdi, rdi
	sar r9, 63
	add r13, r8
	mov r8d, 0
	adc r9, rdi
	sub r14, rdx
	mov rdi, r9
	sbb r8, r8
	sar rdi, 63
	add r14, r9
	adc rdi, r8
	mov r8d, edi
	and r8d, 1
	sub r12, r8
	sbb rbx, rbx
	shl rdi, 32
	mov qword ptr [rbp - 88], r12
	and rdi, r11
	add r15, rbx
	adc rbx, 0
	add r15, rdi
	adc rbx, 0
	xor r12d, r12d
	add r14, r8
	setb r12b
	sub r14, rdi
	mov rdi, rbx
	sbb r12, 0
	add rdi, r13
	mov rdi, r14
	adc rdi, 0
	lea rdi, [rbp - 208]
	adc r12, 0
	and r12d, 1
	add rbx, r13
	mov r13, qword ptr [rbp - 168]
	adc r14, r12
	mov qword ptr [r13], rcx
	mov qword ptr [r13 + 8], rax
	mov qword ptr [r13 + 16], rsi
	mov qword ptr [r13 + 24], rdx
	mov rsi, qword ptr [rbp - 48]
	mov rdx, qword ptr [rbp - 96]
	call p256_montymul
	mov r10, qword ptr [rbp - 184]
	mov rcx, qword ptr [rbp - 208]
	mov rsi, qword ptr [rbp - 200]
	mov r9, qword ptr [rbp - 192]
	lea rax, [r10 + r10]
	shr r10, 63
	mov r11, r10
	lea r8, [r10 + 2*rcx]
	shr rcx, 63
	mov qword ptr [rbp - 96], rax
	mov rax, r9
	lea rdx, [rcx + 2*rsi]
	shl r11, 32
	shr rax, 63
	mov ecx, 0
	sub rdx, r11
	sbb rcx, rcx
	shr rsi, 63
	lea r9, [rsi + 2*r9]
	mov esi, 0
	add r9, rcx
	adc rcx, 0
	mov rdi, rcx
	sar rdi, 63
	sub rax, r10
	sbb rsi, rsi
	add rax, qword ptr [rbp - 96]
	adc rsi, 0
	add rax, r11
	adc rsi, 0
	add rax, rcx
	adc rsi, rdi
	add r8, rsi
	mov rdi, rsi
	adc rdx, 0
	mov qword ptr [r13 + 64], r8
	setb cl
	shl rdi, 32
	sub rdx, rdi
	movzx ecx, cl
	sbb rcx, 0
	sub rdi, rsi
	mov qword ptr [r13 + 72], rdx
	lea rsi, [rbp - 80]
	lea rdx, [rbp - 128]
	and ecx, 1
	add rax, rdi
	mov rdi, qword ptr [rbp - 48]
	neg rcx
	add r9, rcx
	adc rax, rcx
	mov rcx, qword ptr [rbp - 88]
	mov qword ptr [r13 + 80], r9
	mov qword ptr [r13 + 88], rax
	mov eax, 0
	sub rcx, r12
	sbb rax, rax
	shl r12, 32
	mov qword ptr [rbp - 128], rcx
	add r15, rax
	adc rax, 0
	add r15, r12
	adc rax, 0
	sub r14, r12
	mov qword ptr [rbp - 120], r15
	add rax, rbx
	adc r14, 0
	mov qword ptr [rbp - 112], rax
	mov qword ptr [rbp - 104], r14
	call p256_montymul
	lea rdx, [rbp - 160]
	lea rdi, [rbp - 208]
	mov rsi, rdx
	call p256_montymul
	mov r10, qword ptr [rbp - 184]
	mov rcx, qword ptr [rbp - 208]
	mov r9, qword ptr [rbp - 192]
	mov rsi, qword ptr [rbp - 200]
	mov ebx, 0
	lea r8, [r10 + r10]
	shr r10, 63
	mov rax, r9
	mov r11, r10
	lea rdi, [r10 + 2*rcx]
	shr rcx, 63
	shr rax, 63
	lea rdx, [rcx + 2*rsi]
	shl r11, 32
	mov ecx, 0
	sub rdx, r11
	sbb rbx, rbx
	shr rsi, 63
	lea rsi, [rsi + 2*r9]
	add rsi, rbx
	adc rbx, 0
	mov r9, rbx
	sar r9, 63
	sub rax, r10
	sbb rcx, rcx
	add rax, r8
	adc rcx, 0
	add rax, r11
	mov r11, qword ptr [r13 + 56]
	adc rcx, 0
	add rax, rbx
	mov rbx, qword ptr [r13 + 48]
	adc rcx, r9
	add rdi, rcx
	adc rdx, 0
	setb r8b
	movzx r9d, r8b
	mov r8, rcx
	shl r8, 32
	sub rdx, r8
	sbb r9, 0
	sub r8, rcx
	mov rcx, qword ptr [r13 + 32]
	and r9d, 1
	add r8, rax
	mov rax, qword ptr [r13 + 40]
	neg r9
	add rsi, r9
	adc r8, r9
	sub rcx, rdi
	mov edi, 0
	sbb rdi, rdi
	sub rax, rdx
	mov edx, 0
	sbb rdx, rdx
	add rax, rdi
	adc rdx, rdi
	sub rbx, rsi
	mov esi, 0
	mov r10, rdx
	sbb rsi, rsi
	sar r10, 63
	add rbx, rdx
	adc r10, rsi
	sub r11, r8
	mov esi, 0
	mov r9, r10
	sbb rsi, rsi
	sar r9, 63
	add r11, r10
	adc r9, rsi
	mov esi, 0
	mov r10d, r9d
	and r10d, 1
	sub rcx, r10
	sbb rsi, rsi
	shl r9, 32
	and r9, qword ptr [rbp - 176]
	add rax, rsi
	adc rsi, 0
	add rax, r9
	adc rsi, 0
	xor r8d, r8d
	add r11, r10
	setb r8b
	sub r11, r9
	mov r9, rsi
	sbb r8, 0
	add r9, rbx
	mov r9, r11
	adc r9, 0
	adc r8, 0
	and r8d, 1
	add rsi, rbx
	adc r11, r8
	sub rcx, r8
	mov qword ptr [r13 + 32], rcx
	mov ecx, 0
	sbb rcx, rcx
	shl r8, 32
	add rax, rcx
	adc rcx, 0
	add rax, r8
	adc rcx, 0
	sub r11, r8
	mov qword ptr [r13 + 40], rax
	add rcx, rsi
	adc r11, 0
	mov qword ptr [r13 + 48], rcx
	mov qword ptr [r13 + 56], r11
	add rsp, 168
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
	.size p256_point_double, . - p256_point_double
.endif

// Adds two P-256 points.
.ifndef FROM_C_p256_point_add
	.section .text.p256_point_add,"ax",@progbits
	.globl p256_point_add
	.type p256_point_add,@function
p256_point_add:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 296
	lea rbx, [rsi + 64]
	lea r14, [rbp - 304]
	mov r15, rsi
	mov r12, rdi
	mov qword ptr [rbp - 208], rdi
	mov rdi, r14
	mov rsi, rbx
	mov rdx, rbx
	mov qword ptr [rbp - 232], rbx
	call p256_montymul
	lea rdi, [rbp - 160]
	mov rsi, r12
	mov rdx, r14
	call p256_montymul
	lea r13, [rbp - 96]
	mov rsi, rbx
	mov rdx, r14
	mov rdi, r13
	call p256_montymul
	lea rsi, [r12 + 32]
	mov rdi, r14
	mov rdx, r13
	mov qword ptr [rbp - 216], rsi
	call p256_montymul
	lea rbx, [r12 + 64]
	mov rdi, r13
	mov rsi, rbx
	mov rdx, rbx
	mov qword ptr [rbp - 224], rbx
	call p256_montymul
	lea rdi, [rbp - 128]
	mov rsi, r15
	mov rdx, r13
	call p256_montymul
	lea r14, [rbp - 272]
	mov rsi, rbx
	mov rdx, r13
	mov rdi, r14
	call p256_montymul
	add r15, 32
	mov rdi, r13
	mov rdx, r14
	mov rsi, r15
	call p256_montymul
	mov r13, qword ptr [rbp - 96]
	sub r13, qword ptr [rbp - 304]
	mov eax, 0
	mov rbx, qword ptr [rbp - 88]
	mov ecx, 0
	mov rsi, qword ptr [rbp - 80]
	mov r12, qword ptr [rbp - 72]
	mov r8d, 0
	mov r14d, 0
	mov r10, qword ptr [rbp - 128]
	mov r15, qword ptr [rbp - 112]
	mov r11d, 0
	sbb rax, rax
	sub rbx, qword ptr [rbp - 296]
	sbb rcx, rcx
	add rbx, rax
	adc rcx, rax
	sub rsi, qword ptr [rbp - 288]
	mov eax, 0
	mov rdi, rcx
	sbb rax, rax
	sar rdi, 63
	add rsi, rcx
	adc rdi, rax
	sub r12, qword ptr [rbp - 280]
	mov eax, 0
	mov r9, rdi
	sbb rax, rax
	sar r9, 63
	add r12, rdi
	adc r9, rax
	mov eax, 0
	and r9d, 1
	sub r13, r9
	mov rdi, r9
	sbb rax, rax
	shl rdi, 32
	add rbx, rax
	adc rax, 0
	add rbx, rdi
	adc rax, 0
	xor ecx, ecx
	add r12, r9
	mov r9, qword ptr [rbp - 120]
	setb cl
	sub r12, rdi
	mov rdi, rax
	sbb rcx, 0
	add rdi, rsi
	mov rdi, r12
	adc rdi, 0
	mov edi, 0
	adc rcx, 0
	and ecx, 1
	add rax, rsi
	adc r12, rcx
	sub r13, rcx
	sbb r8, r8
	shl rcx, 32
	add rbx, r8
	adc r8, 0
	add rbx, rcx
	adc r8, 0
	sub r12, rcx
	add r8, rax
	mov rax, r13
	adc r12, 0
	add rax, 1
	mov qword ptr [rbp - 64], rax
	movabs rax, -4294967296
	mov rdx, r12
	adc rax, rbx
	adc rdi, -1
	mov qword ptr [rbp - 200], rax
	sar rdi, 63
	mov rax, rdi
	add rax, r8
	adc rdi, 0
	mov qword ptr [rbp - 56], rax
	mov eax, 4294967295
	sar rdi, 63
	add rdx, rdi
	mov rcx, rdx
	adc rdi, 0
	add rcx, rax
	mov ecx, 0
	sbb r14, rdi
	add rdx, rax
	mov eax, 0
	adc rdi, -1
	sub r10, qword ptr [rbp - 160]
	mov qword ptr [rbp - 48], rdx
	mov edx, 0
	sbb rax, rax
	sub r9, qword ptr [rbp - 152]
	sbb rcx, rcx
	add r9, rax
	adc rcx, rax
	sub r15, qword ptr [rbp - 144]
	mov rax, rcx
	sbb r11, r11
	sar rax, 63
	add r15, rcx
	adc rax, r11
	mov r11, qword ptr [rbp - 104]
	sub r11, qword ptr [rbp - 136]
	mov rcx, rax
	sbb rdx, rdx
	sar rcx, 63
	add r11, rax
	adc rcx, rdx
	mov edx, 0
	and ecx, 1
	sub r10, rcx
	mov rsi, rcx
	sbb rdx, rdx
	shl rsi, 32
	add r9, rdx
	adc rdx, 0
	add r9, rsi
	adc rdx, 0
	xor eax, eax
	add r11, rcx
	setb al
	sub r11, rsi
	mov rcx, rdx
	mov rsi, qword ptr [rbp - 48]
	sbb rax, 0
	add rcx, r15
	mov rcx, r11
	adc rcx, 0
	mov ecx, 0
	adc rax, 0
	and eax, 1
	add rdx, r15
	lea r15, [rbp - 336]
	adc r11, rax
	sub r10, rax
	sbb rcx, rcx
	shl rax, 32
	mov qword ptr [rbp - 128], r10
	add r9, rcx
	adc rcx, 0
	add r9, rax
	adc rcx, 0
	sub r11, rax
	mov qword ptr [rbp - 120], r9
	mov r9, qword ptr [rbp - 56]
	add rcx, rdx
	mov rdx, qword ptr [rbp - 64]
	adc r11, 0
	and r13, rdi
	and r8, rdi
	and rbx, rdi
	mov qword ptr [rbp - 112], rcx
	and rdi, r12
	and rsi, r14
	or rsi, rdi
	mov rdi, r15
	mov qword ptr [rbp - 104], r11
	and r9, r14
	mov qword ptr [rbp - 48], rsi
	and rdx, r14
	or r9, r8
	or rdx, r13
	mov r13, qword ptr [rbp - 200]
	mov qword ptr [rbp - 56], r9
	mov rcx, rdx
	mov qword ptr [rbp - 64], rdx
	mov rdx, r9
	mov qword ptr [rbp - 96], rcx
	and r13, r14
	or r13, rbx
	mov qword ptr [rbp - 88], r13
	mov qword ptr [rbp - 80], rdx
	lea rdx, [rbp - 128]
	mov qword ptr [rbp - 72], rsi
	mov rsi, rdx
	mov rbx, rdx
	call p256_montymul
	lea rdi, [rbp - 192]
	lea rsi, [rbp - 160]
	mov rdx, r15
	call p256_montymul
	lea rdi, [rbp - 272]
	mov rsi, r15
	mov rdx, rbx
	call p256_montymul
	mov r12, qword ptr [rbp - 208]
	lea rdx, [rbp - 96]
	mov rsi, rdx
	mov rdi, r12
	call p256_montymul
	mov rcx, qword ptr [r12]
	sub rcx, qword ptr [rbp - 272]
	mov edx, 0
	mov rax, qword ptr [r12 + 8]
	mov edi, 0
	mov rsi, qword ptr [r12 + 16]
	mov r11d, 0
	sbb rdx, rdx
	sub rax, qword ptr [rbp - 264]
	sbb rdi, rdi
	add rax, rdx
	adc rdi, rdx
	sub rsi, qword ptr [rbp - 256]
	mov edx, 0
	mov r8, rdi
	sbb rdx, rdx
	sar r8, 63
	add rsi, rdi
	mov edi, 0
	adc r8, rdx
	mov rdx, qword ptr [r12 + 24]
	sub rdx, qword ptr [rbp - 248]
	mov r9, r8
	sbb rdi, rdi
	sar r9, 63
	add rdx, r8
	adc r9, rdi
	mov edi, 0
	and r9d, 1
	sub rcx, r9
	mov r10, r9
	sbb rdi, rdi
	shl r10, 32
	add rax, rdi
	adc rdi, 0
	add rax, r10
	adc rdi, 0
	xor r8d, r8d
	add rdx, r9
	setb r8b
	sub rdx, r10
	mov r9, rdi
	mov r10d, 0
	sbb r8, 0
	add r9, rsi
	mov r9, rdx
	adc r9, 0
	mov r9, qword ptr [rbp - 176]
	adc r8, 0
	and r8d, 1
	add rdi, rsi
	mov rsi, qword ptr [rbp - 184]
	adc rdx, r8
	sub rcx, r8
	sbb r10, r10
	shl r8, 32
	add rax, r10
	adc r10, 0
	add rax, r8
	adc r10, 0
	sub rdx, r8
	mov r8d, 0
	add r10, rdi
	mov rdi, qword ptr [rbp - 192]
	adc rdx, 0
	sub rcx, rdi
	sbb r8, r8
	sub rax, rsi
	sbb r11, r11
	add rax, r8
	adc r11, r8
	sub r10, r9
	mov r8d, 0
	mov rbx, r11
	sbb r8, r8
	sar rbx, 63
	add r10, r11
	mov r11d, 0
	adc rbx, r8
	mov r8, qword ptr [rbp - 168]
	mov r14, rbx
	sub rdx, r8
	sbb r11, r11
	sar r14, 63
	add rdx, rbx
	adc r14, r11
	mov r11d, 0
	and r14d, 1
	sub rcx, r14
	mov r15, r14
	sbb r11, r11
	shl r15, 32
	add rax, r11
	adc r11, 0
	add rax, r15
	adc r11, 0
	xor ebx, ebx
	add rdx, r14
	setb bl
	sub rdx, r15
	mov r14, r11
	sbb rbx, 0
	add r14, r10
	mov r14, rdx
	adc r14, 0
	adc rbx, 0
	and ebx, 1
	add r11, r10
	mov r10d, 0
	adc rdx, rbx
	sub rcx, rbx
	sbb r10, r10
	shl rbx, 32
	add rax, r10
	adc r10, 0
	add rax, rbx
	adc r10, 0
	sub rdx, rbx
	mov ebx, 0
	add r10, r11
	mov r11d, 0
	adc rdx, 0
	sub rcx, rdi
	sbb r11, r11
	sub rax, rsi
	sbb rbx, rbx
	add rax, r11
	adc rbx, r11
	sub r10, r9
	mov r11d, 0
	mov r14, rbx
	sbb r11, r11
	sar r14, 63
	add r10, rbx
	adc r14, r11
	sub rdx, r8
	mov r11d, 0
	mov r15, r14
	sbb r11, r11
	sar r15, 63
	add rdx, r14
	adc r15, r11
	mov r11d, 0
	and r15d, 1
	sub rcx, r15
	mov r14, r15
	sbb r11, r11
	shl r14, 32
	add rax, r11
	adc r11, 0
	add rax, r14
	adc r11, 0
	xor ebx, ebx
	add rdx, r15
	setb bl
	sub rdx, r14
	mov r14, r11
	sbb rbx, 0
	add r14, r10
	mov r14, rdx
	adc r14, 0
	adc rbx, 0
	and ebx, 1
	add r11, r10
	mov r10d, 0
	adc rdx, rbx
	sub rcx, rbx
	sbb r10, r10
	shl rbx, 32
	mov qword ptr [r12], rcx
	add rax, r10
	adc r10, 0
	add rax, rbx
	adc r10, 0
	sub rdx, rbx
	mov ebx, 0
	mov qword ptr [r12 + 8], rax
	add r10, r11
	mov r11d, 0
	adc rdx, 0
	sub rdi, rcx
	mov qword ptr [r12 + 16], r10
	sbb r11, r11
	sub rsi, rax
	mov eax, 0
	mov qword ptr [r12 + 24], rdx
	sbb rbx, rbx
	add rsi, r11
	adc rbx, r11
	sub r9, r10
	mov r11d, 0
	mov r14, rbx
	sbb r11, r11
	sar r14, 63
	add r9, rbx
	adc r14, r11
	sub r8, rdx
	mov r11d, 0
	lea rdx, [rbp - 192]
	mov r15, r14
	sbb r11, r11
	sar r15, 63
	add r8, r14
	adc r15, r11
	mov r11d, 0
	and r15d, 1
	sub rdi, r15
	mov r14, r15
	sbb r11, r11
	shl r14, 32
	add rsi, r11
	adc r11, 0
	add rsi, r14
	adc r11, 0
	xor ebx, ebx
	add r8, r15
	setb bl
	sub r8, r14
	mov r14, r11
	sbb rbx, 0
	add r14, r9
	mov r14, r8
	adc r14, 0
	adc rbx, 0
	and ebx, 1
	add r11, r9
	adc r8, rbx
	sub rdi, rbx
	sbb rax, rax
	shl rbx, 32
	mov qword ptr [rbp - 192], rdi
	mov rdi, qword ptr [rbp - 216]
	add rsi, rax
	adc rax, 0
	add rsi, rbx
	adc rax, 0
	sub r8, rbx
	mov qword ptr [rbp - 184], rsi
	lea rsi, [rbp - 96]
	add rax, r11
	adc r8, 0
	mov qword ptr [rbp - 176], rax
	mov qword ptr [rbp - 168], r8
	call p256_montymul
	lea rbx, [rbp - 160]
	lea rsi, [rbp - 272]
	lea rdx, [rbp - 304]
	mov rdi, rbx
	call p256_montymul
	mov rcx, qword ptr [r12 + 32]
	sub rcx, qword ptr [rbp - 160]
	mov edx, 0
	mov rax, qword ptr [r12 + 40]
	mov esi, 0
	mov rdi, qword ptr [r12 + 48]
	mov r14, qword ptr [rbp - 224]
	sbb rdx, rdx
	sub rax, qword ptr [rbp - 152]
	sbb rsi, rsi
	add rax, rdx
	adc rsi, rdx
	sub rdi, qword ptr [rbp - 144]
	mov edx, 0
	mov r8, rsi
	sbb rdx, rdx
	sar r8, 63
	add rdi, rsi
	mov esi, 0
	adc r8, rdx
	mov rdx, qword ptr [r12 + 56]
	sub rdx, qword ptr [rbp - 136]
	mov r9, r8
	sbb rsi, rsi
	sar r9, 63
	add rdx, r8
	adc r9, rsi
	mov esi, 0
	and r9d, 1
	sub rcx, r9
	mov r10, r9
	sbb rsi, rsi
	shl r10, 32
	add rax, rsi
	adc rsi, 0
	add rax, r10
	adc rsi, 0
	xor r8d, r8d
	add rdx, r9
	setb r8b
	sub rdx, r10
	mov r9, rsi
	sbb r8, 0
	add r9, rdi
	mov r9, rdx
	adc r9, 0
	mov r9, qword ptr [rbp - 48]
	adc r8, 0
	and r8d, 1
	add rsi, rdi
	adc rdx, r8
	or r13, qword ptr [rbp - 64]
	or r9, qword ptr [rbp - 56]
	xor r15d, r15d
	or r9, r13
	mov edi, r9d
	shr r9, 32
	or r9, rdi
	mov rdi, rbx
	setne r15b
	sub rcx, r8
	mov qword ptr [r12 + 32], rcx
	mov ecx, 0
	sbb rcx, rcx
	shl r8, 32
	add rax, rcx
	adc rcx, 0
	add rax, r8
	adc rcx, 0
	sub rdx, r8
	mov qword ptr [r12 + 40], rax
	add rcx, rsi
	mov rsi, r14
	adc rdx, 0
	mov qword ptr [r12 + 48], rcx
	mov qword ptr [r12 + 56], rdx
	mov rdx, qword ptr [rbp - 232]
	call p256_montymul
	mov rdi, r14
	mov rsi, rbx
	lea rdx, [rbp - 128]
	call p256_montymul
	mov eax, r15d
	add rsp, 296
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
	.size p256_point_add, . - p256_point_add
.endif

// Table based multiplication of the generator.
.ifndef FROM_C_p256_point_mulgen
	.section .text.p256_point_mulgen,"ax",@progbits
	.globl p256_point_mulgen
	.type p256_point_mulgen,@function
p256_point_mulgen:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	and rsp, -32
	sub rsp, 640
	vpxor xmm0, xmm0, xmm0
	mov qword ptr [rsp + 264], rdi
	vmovdqu ymmword ptr [rsp + 384], ymm0
	vmovdqu ymmword ptr [rsp + 352], ymm0
	vmovdqu ymmword ptr [rsp + 320], ymm0
	test rcx, rcx
	je .L162f8d
	mov rbx, rsi
	mov r14d, 1
	lea r12, [rsp + 320]
	mov qword ptr [rsp + 288], rsi
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1624f0:
	movzx r15d, byte ptr [rdx]
	mov al, 1
	mov qword ptr [rsp + 280], rcx
	mov qword ptr [rsp + 272], rdx
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L162510:
	mov rdi, r12
	mov qword ptr [rsp + 312], rax
	mov dword ptr [rsp + 28], r14d
	vzeroupper
	call p256_point_double
	mov rdi, r12
	call p256_point_double
	mov rdi, r12
	call p256_point_double
	mov rdi, r12
	call p256_point_double
	mov eax, 1028
	vpxor xmm2, xmm2, xmm2
	mov ecx, 1
	vpxor xmm3, xmm3, xmm3
	mov dword ptr [rsp + 24], r15d
	bextr esi, r15d, eax
	mov eax, 32
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L162570:
	mov edx, esi
	xor edx, ecx
	inc ecx
	dec edx
	sar edx, 31
	movsxd rdx, edx
	vmovq xmm0, rdx
	vpbroadcastq ymm0, xmm0
	vpand ymm1, ymm0, ymmword ptr [rbx + rax - 32]
	vpand ymm0, ymm0, ymmword ptr [rbx + rax]
	add rax, 64
	vpor ymm2, ymm2, ymm1
	vpor ymm3, ymm3, ymm0
	cmp rax, 992
	jne .L162570
	vmovups ymm0, ymmword ptr [rsp + 320]
	vmovups ymm1, ymmword ptr [rsp + 352]
	vmovups ymm4, ymmword ptr [rsp + 384]
	mov rax, qword ptr [rsp + 368]
	mov r12, qword ptr [rsp + 352]
	mov r15, qword ptr [rsp + 360]
	lea rbx, [rsp + 32]
	lea r13, [rsp + 224]
	mov dword ptr [rsp + 20], esi
	vmovdqu ymmword ptr [rsp + 512], ymm2
	vmovdqu ymmword ptr [rsp + 544], ymm3
	vmovdqa ymmword ptr [rsp + 448], ymm2
	vmovdqa ymmword ptr [rsp + 480], ymm3
	mov rdi, rbx
	mov rsi, r13
	mov rdx, r13
	mov qword ptr [rsp], rax
	mov rax, qword ptr [rsp + 376]
	vmovups ymmword ptr [rsp + 160], ymm0
	vmovups ymmword ptr [rsp + 192], ymm1
	vmovups ymmword ptr [rsp + 224], ymm4
	vmovups ymmword ptr [rsp + 128], ymm0
	mov qword ptr [rsp + 8], rax
	vzeroupper
	call p256_montymul
	lea rdi, [rsp + 64]
	lea rsi, [rsp + 512]
	mov rdx, rbx
	call p256_montymul
	lea r14, [rsp + 416]
	mov rsi, r13
	mov rdx, rbx
	mov rdi, r14
	call p256_montymul
	mov rdi, rbx
	lea rsi, [rsp + 544]
	mov rdx, r14
	call p256_montymul
	mov rax, qword ptr [rsp + 32]
	mov r10, qword ptr [rsp + 40]
	mov edx, 0
	mov rcx, qword ptr [rsp + 48]
	mov r9, qword ptr [rsp + 56]
	mov r14, qword ptr [rsp + 72]
	mov rbx, qword ptr [rsp + 88]
	sub rax, r12
	mov r12, qword ptr [rsp + 80]
	mov r11, rax
	mov eax, 0
	sbb rax, rax
	sub r10, r15
	mov r15, qword ptr [rsp + 64]
	sbb rdx, rdx
	add r10, rax
	adc rdx, rax
	sub rcx, qword ptr [rsp]
	mov eax, 0
	mov rdi, rdx
	sbb rax, rax
	sar rdi, 63
	add rcx, rdx
	adc rdi, rax
	sub r9, qword ptr [rsp + 8]
	mov eax, 0
	mov rsi, rdi
	sbb rax, rax
	sar rsi, 63
	add r9, rdi
	mov edi, 0
	adc rsi, rax
	movabs rax, 4294967296
	mov r8d, esi
	and r8d, 1
	sub r11, r8
	sbb rdi, rdi
	shl rsi, 32
	and rsi, rax
	add r10, rdi
	adc rdi, 0
	add r10, rsi
	adc rdi, 0
	xor eax, eax
	add r9, r8
	setb al
	sub r9, rsi
	mov rsi, rdi
	sbb rax, 0
	add rsi, rcx
	mov rsi, r9
	adc rsi, 0
	mov esi, 0
	adc rax, 0
	and eax, 1
	add rdi, rcx
	adc r9, rax
	sub r11, rax
	sbb rsi, rsi
	shl rax, 32
	mov qword ptr [rsp + 304], r11
	add r10, rsi
	adc rsi, 0
	add r10, rax
	adc rsi, 0
	sub r9, rax
	mov rcx, r10
	movabs rax, -4294967296
	add rsi, rdi
	mov edi, 0
	adc r9, 0
	add r11, 1
	adc rcx, rax
	adc rdi, -1
	mov qword ptr [rsp], rcx
	mov ecx, 4294967295
	sar rdi, 63
	mov rax, rdi
	add rax, rsi
	adc rdi, 0
	mov qword ptr [rsp + 8], rax
	sar rdi, 63
	mov r8, rdi
	add r8, r9
	mov rax, r8
	adc rdi, 0
	add rax, rcx
	mov eax, 0
	sbb rax, rdi
	add r8, rcx
	mov ecx, 0
	adc rdi, -1
	sub r15, qword ptr [rsp + 128]
	mov qword ptr [rsp + 296], rax
	mov eax, 0
	sbb rax, rax
	sub r14, qword ptr [rsp + 136]
	sbb rcx, rcx
	add r14, rax
	adc rcx, rax
	sub r12, qword ptr [rsp + 144]
	mov eax, 0
	mov r13, rcx
	sbb rax, rax
	sar r13, 63
	add r12, rcx
	adc r13, rax
	sub rbx, qword ptr [rsp + 152]
	mov eax, 0
	mov rcx, r13
	sbb rax, rax
	sar rcx, 63
	add rbx, r13
	mov r13d, 0
	adc rcx, rax
	movabs rax, 4294967296
	mov edx, ecx
	and edx, 1
	sub r15, rdx
	sbb r13, r13
	shl rcx, 32
	and rcx, rax
	add r14, r13
	adc r13, 0
	add r14, rcx
	adc r13, 0
	xor eax, eax
	add rbx, rdx
	mov rdx, qword ptr [rsp + 8]
	setb al
	sub rbx, rcx
	mov rcx, r13
	sbb rax, 0
	add rcx, r12
	mov rcx, rbx
	adc rcx, 0
	mov ecx, 0
	adc rax, 0
	and eax, 1
	add r13, r12
	adc rbx, rax
	sub r15, rax
	sbb rcx, rcx
	shl rax, 32
	mov qword ptr [rsp + 64], r15
	add r14, rcx
	adc rcx, 0
	add r14, rax
	adc rcx, 0
	sub rbx, rax
	mov qword ptr [rsp + 72], r14
	mov rax, qword ptr [rsp + 304]
	add rcx, r13
	adc rbx, 0
	mov qword ptr [rsp + 80], rcx
	and r10, rdi
	and rsi, rdi
	mov qword ptr [rsp + 88], rbx
	mov rbx, qword ptr [rsp + 296]
	and rax, rdi
	and rdi, r9
	and r11, rbx
	and rdx, rbx
	and r8, rbx
	or r11, rax
	or rdx, rsi
	or r8, rdi
	mov qword ptr [rsp + 32], r11
	mov r11, qword ptr [rsp]
	and r11, rbx
	lea rbx, [rsp + 576]
	or r11, r10
	mov rdi, rbx
	mov qword ptr [rsp + 40], r11
	mov qword ptr [rsp + 48], rdx
	lea rdx, [rsp + 64]
	mov qword ptr [rsp + 56], r8
	mov rsi, rdx
	mov r14, rdx
	call p256_montymul
	lea r12, [rsp + 320]
	lea rdi, [rsp + 96]
	mov rdx, rbx
	mov rsi, r12
	call p256_montymul
	lea rdi, [rsp + 416]
	mov rsi, rbx
	mov rdx, r14
	call p256_montymul
	lea rdx, [rsp + 32]
	lea rdi, [rsp + 160]
	mov rsi, rdx
	call p256_montymul
	mov rcx, qword ptr [rsp + 160]
	sub rcx, qword ptr [rsp + 416]
	mov edx, 0
	mov rax, qword ptr [rsp + 168]
	mov edi, 0
	mov rsi, qword ptr [rsp + 176]
	movabs r13, 4294967296
	mov r11d, 0
	sbb rdx, rdx
	sub rax, qword ptr [rsp + 424]
	sbb rdi, rdi
	add rax, rdx
	adc rdi, rdx
	sub rsi, qword ptr [rsp + 432]
	mov edx, 0
	mov r8, rdi
	sbb rdx, rdx
	sar r8, 63
	add rsi, rdi
	mov edi, 0
	adc r8, rdx
	mov rdx, qword ptr [rsp + 184]
	sub rdx, qword ptr [rsp + 440]
	mov r9, r8
	sbb rdi, rdi
	sar r9, 63
	add rdx, r8
	adc r9, rdi
	mov edi, 0
	mov r10d, r9d
	and r10d, 1
	sub rcx, r10
	sbb rdi, rdi
	shl r9, 32
	and r9, r13
	add rax, rdi
	adc rdi, 0
	add rax, r9
	adc rdi, 0
	xor r8d, r8d
	add rdx, r10
	mov r10d, 0
	setb r8b
	sub rdx, r9
	mov r9, rdi
	sbb r8, 0
	add r9, rsi
	mov r9, rdx
	adc r9, 0
	mov r9, qword ptr [rsp + 112]
	adc r8, 0
	and r8d, 1
	add rdi, rsi
	mov rsi, qword ptr [rsp + 104]
	adc rdx, r8
	sub rcx, r8
	sbb r10, r10
	shl r8, 32
	add rax, r10
	adc r10, 0
	add rax, r8
	adc r10, 0
	sub rdx, r8
	mov r8d, 0
	add r10, rdi
	mov rdi, qword ptr [rsp + 96]
	adc rdx, 0
	sub rcx, rdi
	sbb r8, r8
	sub rax, rsi
	sbb r11, r11
	add rax, r8
	adc r11, r8
	sub r10, r9
	mov r8d, 0
	mov rbx, r11
	sbb r8, r8
	sar rbx, 63
	add r10, r11
	mov r11d, 0
	adc rbx, r8
	mov r8, qword ptr [rsp + 120]
	mov r14, rbx
	sub rdx, r8
	sbb r11, r11
	sar r14, 63
	add rdx, rbx
	adc r14, r11
	mov r11d, 0
	mov r15d, r14d
	and r15d, 1
	sub rcx, r15
	sbb r11, r11
	shl r14, 32
	and r14, r13
	add rax, r11
	adc r11, 0
	add rax, r14
	adc r11, 0
	xor ebx, ebx
	add rdx, r15
	setb bl
	sub rdx, r14
	mov r14, r11
	sbb rbx, 0
	add r14, r10
	mov r14, rdx
	adc r14, 0
	adc rbx, 0
	and ebx, 1
	add r11, r10
	mov r10d, 0
	adc rdx, rbx
	sub rcx, rbx
	sbb r10, r10
	shl rbx, 32
	add rax, r10
	adc r10, 0
	add rax, rbx
	adc r10, 0
	sub rdx, rbx
	mov ebx, 0
	add r10, r11
	mov r11d, 0
	adc rdx, 0
	sub rcx, rdi
	sbb r11, r11
	sub rax, rsi
	sbb rbx, rbx
	add rax, r11
	adc rbx, r11
	sub r10, r9
	mov r11d, 0
	mov r15, rbx
	sbb r11, r11
	sar r15, 63
	add r10, rbx
	adc r15, r11
	sub rdx, r8
	mov r11d, 0
	mov r14, r15
	sbb r11, r11
	sar r14, 63
	add rdx, r15
	adc r14, r11
	mov r11d, 0
	mov r15d, r14d
	and r15d, 1
	sub rcx, r15
	sbb r11, r11
	shl r14, 32
	and r14, r13
	add rax, r11
	adc r11, 0
	add rax, r14
	adc r11, 0
	xor ebx, ebx
	add rdx, r15
	setb bl
	sub rdx, r14
	mov r14, r11
	sbb rbx, 0
	add r14, r10
	mov r14, rdx
	adc r14, 0
	adc rbx, 0
	and ebx, 1
	add r11, r10
	mov r10d, 0
	adc rdx, rbx
	sub rcx, rbx
	sbb r10, r10
	shl rbx, 32
	mov qword ptr [rsp + 160], rcx
	add rax, r10
	adc r10, 0
	add rax, rbx
	adc r10, 0
	sub rdx, rbx
	mov ebx, 0
	mov qword ptr [rsp + 168], rax
	add r10, r11
	mov r11d, 0
	adc rdx, 0
	sub rdi, rcx
	mov qword ptr [rsp + 176], r10
	sbb r11, r11
	sub rsi, rax
	mov eax, 0
	mov qword ptr [rsp + 184], rdx
	sbb rbx, rbx
	add rsi, r11
	adc rbx, r11
	sub r9, r10
	mov r11d, 0
	mov r15, rbx
	sbb r11, r11
	sar r15, 63
	add r9, rbx
	adc r15, r11
	sub r8, rdx
	mov r11d, 0
	lea rdx, [rsp + 96]
	mov r14, r15
	sbb r11, r11
	sar r14, 63
	add r8, r15
	adc r14, r11
	mov r11d, 0
	mov r15d, r14d
	and r15d, 1
	sub rdi, r15
	sbb r11, r11
	shl r14, 32
	and r14, r13
	add rsi, r11
	adc r11, 0
	add rsi, r14
	adc r11, 0
	xor ebx, ebx
	add r8, r15
	setb bl
	sub r8, r14
	mov r14, r11
	sbb rbx, 0
	add r14, r9
	mov r14, r8
	adc r14, 0
	adc rbx, 0
	and ebx, 1
	add r11, r9
	adc r8, rbx
	sub rdi, rbx
	sbb rax, rax
	shl rbx, 32
	mov qword ptr [rsp + 96], rdi
	lea rdi, [rsp + 192]
	add rsi, rax
	adc rax, 0
	add rsi, rbx
	adc rax, 0
	sub r8, rbx
	mov qword ptr [rsp + 104], rsi
	lea rsi, [rsp + 32]
	add rax, r11
	adc r8, 0
	mov qword ptr [rsp + 112], rax
	mov qword ptr [rsp + 120], r8
	call p256_montymul
	lea rdi, [rsp + 128]
	lea rsi, [rsp + 416]
	lea rdx, [rsp + 352]
	call p256_montymul
	mov rcx, qword ptr [rsp + 192]
	sub rcx, qword ptr [rsp + 128]
	mov edx, 0
	mov rax, qword ptr [rsp + 200]
	mov edi, 0
	mov rsi, qword ptr [rsp + 208]
	sbb rdx, rdx
	sub rax, qword ptr [rsp + 136]
	sbb rdi, rdi
	add rax, rdx
	adc rdi, rdx
	sub rsi, qword ptr [rsp + 144]
	mov edx, 0
	mov r8, rdi
	sbb rdx, rdx
	sar r8, 63
	add rsi, rdi
	mov edi, 0
	adc r8, rdx
	mov rdx, qword ptr [rsp + 216]
	sub rdx, qword ptr [rsp + 152]
	mov r9, r8
	sbb rdi, rdi
	sar r9, 63
	add rdx, r8
	adc r9, rdi
	mov edi, 0
	mov r10d, r9d
	and r10d, 1
	sub rcx, r10
	sbb rdi, rdi
	shl r9, 32
	and r9, r13
	add rax, rdi
	adc rdi, 0
	add rax, r9
	adc rdi, 0
	xor r8d, r8d
	add rdx, r10
	setb r8b
	sub rdx, r9
	mov r9, rdi
	sbb r8, 0
	add r9, rsi
	mov r9, rdx
	adc r9, 0
	adc r8, 0
	and r8d, 1
	add rdi, rsi
	adc rdx, r8
	xor ebx, ebx
	cmp dword ptr [rsp + 20], 0
	setne bl
	sub rcx, r8
	mov qword ptr [rsp + 192], rcx
	mov ecx, 0
	sbb rcx, rcx
	shl r8, 32
	add rax, rcx
	adc rcx, 0
	add rax, r8
	adc rcx, 0
	sub rdx, r8
	mov qword ptr [rsp + 200], rax
	add rcx, rdi
	lea rdi, [rsp + 224]
	adc rdx, 0
	mov qword ptr [rsp + 208], rcx
	mov rsi, rdi
	mov qword ptr [rsp + 216], rdx
	lea rdx, [rsp + 64]
	call p256_montymul
	mov r14d, dword ptr [rsp + 28]
	mov ecx, 96
	mov rsi, r12
	lea rdx, [rsp + 160]
	mov eax, r14d
	andn edi, r14d, ebx
	and eax, ebx
	neg rax
	vmovq xmm0, rax
	and eax, -2
	vmovd xmm2, eax
	vpbroadcastq ymm0, xmm0
	vpand ymm1, ymm0, ymmword ptr [rsp + 448]
	vpor ymm1, ymm1, ymmword ptr [rsp + 320]
	vpunpcklqdq xmm2, xmm0, xmm2
	vinserti128 ymm2, ymm0, xmm2, 1
	vmovdqu ymmword ptr [rsp + 320], ymm1
	vpand ymm1, ymm0, ymmword ptr [rsp + 480]
	vpand ymm0, ymm0, ymmword ptr [rip + online_crypto_block_ae87c0]
	vpor ymm1, ymm1, ymmword ptr [rsp + 352]
	vpblendd ymm0, ymm0, ymm2, 240
	vmovdqu ymmword ptr [rsp + 352], ymm1
	vpor ymm0, ymm0, ymmword ptr [rsp + 384]
	vmovdqu ymmword ptr [rsp + 384], ymm0
	vzeroupper
	.byte 0x67,0xe8,0x78,0x6f,0xff,0xff
	mov r15d, dword ptr [rsp + 24]
	andn r14d, ebx, r14d
	mov rbx, qword ptr [rsp + 288]
	mov eax, 0
	shl r15d, 4
	test byte ptr [rsp + 312], 1
	jne .L162510
	mov rdx, qword ptr [rsp + 272]
	mov rcx, qword ptr [rsp + 280]
	inc rdx
	dec rcx
	jne .L1624f0
.L162f8d:
	vmovups ymm0, ymmword ptr [rsp + 320]
	vmovups ymm1, ymmword ptr [rsp + 352]
	vmovups ymm2, ymmword ptr [rsp + 384]
	mov rax, qword ptr [rsp + 264]
	vmovups ymmword ptr [rax + 64], ymm2
	vmovups ymmword ptr [rax + 32], ymm1
	vmovups ymmword ptr [rax], ymm0
	lea rsp, [rbp - 40]
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
	.size p256_point_mulgen, . - p256_point_mulgen
.endif

// Inverts a P-256 field element.
.ifndef FROM_C_p256_field_invert
	.section .text.p256_field_invert,"ax",@progbits
	.globl p256_field_invert
	.type p256_field_invert,@function
p256_field_invert:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 72
	vmovups ymm0, ymmword ptr [rsi]
	mov r14, rsi
	mov ebx, 30
	lea r15, [rbp - 80]
	mov qword ptr [rbp - 48], rdi
	vmovups ymmword ptr [rbp - 80], ymm0
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L163000:
	mov rdi, r15
	mov rsi, r15
	mov rdx, r15
	vzeroupper
	call p256_montymul
	mov rdi, r15
	mov rsi, r15
	mov rdx, r14
	call p256_montymul
	dec ebx
	jne .L163000
	vmovups ymm0, ymmword ptr [rbp - 80]
	mov r13d, 224
	lea r12, [rbp - 112]
	lea rbx, [rip + jpt_16307E]
	vmovups ymmword ptr [rbp - 112], ymm0
	jmp .L163054
.L163040:
	mov rdx, r15
.L163043:
	mov rdi, r12
	mov rsi, r12
	call p256_montymul
.L16304e:
	add r13d, -1
	jae .L1630a0
.L163054:
	mov rdi, r12
	mov rsi, r12
	mov rdx, r12
	vzeroupper
	call p256_montymul
	cmp r13d, 64
	jg .L163080
	cmp r13d, 34
	ja .L16304e
	mov eax, r13d
	mov rdx, r14
	movsxd rax, dword ptr [rbx + 4*rax]
	add rax, rbx
	jmp rax
.L163080:
	mov rdx, r14
	cmp r13d, 224
	je .L163043
	mov rdx, r14
	cmp r13d, 192
	je .L163043
	cmp r13d, 65
	je .L163040
	jmp .L16304e
.L1630a0:
	vmovups ymm0, ymmword ptr [rbp - 112]
	mov rax, qword ptr [rbp - 48]
	vmovups ymmword ptr [rax], ymm0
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
	.size p256_field_invert, . - p256_field_invert
.endif

// Returns the Curve25519 base point.
.ifndef FROM_C_c25519_generator
	.section .text.c25519_generator,"ax",@progbits
	.globl c25519_generator
	.type c25519_generator,@function
c25519_generator:
	lea rax, [rip + online_crypto_block_349d280]
	mov qword ptr [rsi], 32
	ret
	int3
	.size c25519_generator, . - c25519_generator
.endif

// Returns the Curve25519 order.
.ifndef FROM_C_c25519_order
	.section .text.c25519_order,"ax",@progbits
	.globl c25519_order
	.type c25519_order,@function
c25519_order:
	lea rax, [rip + online_crypto_data_349d2a0]
	mov qword ptr [rsi], 32
	ret
	int3
	.size c25519_order, . - c25519_order
.endif

// Returns the X offset of a Curve25519 point.
.ifndef FROM_C_c25519_xoff
	.section .text.c25519_xoff,"ax",@progbits
	.globl c25519_xoff
	.type c25519_xoff,@function
c25519_xoff:
	xor eax, eax
	mov qword ptr [rsi], 32
	ret
	int3
	int3
	int3
	int3
	int3
	int3
	.size c25519_xoff, . - c25519_xoff
.endif

// Curve25519 scalar multiplication.
.ifndef FROM_C_c25519_mul
	.section .text.c25519_mul,"ax",@progbits
	.globl c25519_mul
	.type c25519_mul,@function
c25519_mul:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 632
	cmp rsi, 32
	mov rbx, rdx
	setne dl
	cmp rcx, 33
	setae sil
	xor eax, eax
	or sil, dl
	jne .L163d95
	vmovups ymm0, ymmword ptr [rdi]
	mov edx, 32
	lea r15, [rbp - 672]
	mov qword ptr [rbp - 248], rdi
	xor esi, esi
	xor r12d, r12d
	mov r14, rcx
	vandps ymm0, ymm0, ymmword ptr [rip + online_crypto_block_ae87e0]
	sub rdx, rcx
	mov rdi, r15
	vmovups ymmword ptr [rbp - 480], ymm0
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [rbp - 144], ymm0
	mov qword ptr [rbp - 144], 1
	vmovups ymm2, ymmword ptr [rbp - 480]
	vmovups ymmword ptr [rbp - 208], ymm0
	mov rax, qword ptr [rbp - 144]
	vmovups xmm1, xmmword ptr [rbp - 136]
	mov qword ptr [rbp - 240], rax
	mov rax, qword ptr [rbp - 120]
	vmovups ymmword ptr [rbp - 112], ymm2
	vmovups xmmword ptr [rbp - 232], xmm1
	mov qword ptr [rbp - 216], rax
	vzeroupper
	call qword ptr [rip + memset_ptr]
	sub r15, r14
	mov rsi, rbx
	mov rdx, r14
	add r15, 32
	mov rdi, r15
	call qword ptr [rip + memcpy_ptr]
	and byte ptr [rbp - 641], -8
	mov ecx, 254
	movzx eax, byte ptr [rbp - 672]
	and al, 63
	or al, 64
	mov byte ptr [rbp - 672], al
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1631f0:
	mov dword ptr [rbp - 44], ecx
	shr ecx, 3
	lea rdx, [rbp - 672]
	mov rdi, qword ptr [rbp - 112]
	mov r15, qword ptr [rbp - 144]
	mov eax, r12d
	mov rbx, qword ptr [rbp - 136]
	mov r14, qword ptr [rbp - 208]
	mov r9, qword ptr [rbp - 232]
	mov r8, qword ptr [rbp - 224]
	sub rdx, rcx
	movzx ecx, byte ptr [rdx + 31]
	mov edx, dword ptr [rbp - 44]
	and dl, 7
	mov rsi, rdi
	xor rsi, r15
	shrx ecx, ecx, edx
	mov rdx, qword ptr [rbp - 104]
	and ecx, 1
	xor eax, ecx
	mov qword ptr [rbp - 320], rcx
	mov rcx, qword ptr [rbp - 216]
	neg rax
	and rsi, rax
	xor r15, rsi
	xor rsi, rdi
	mov rdi, qword ptr [rbp - 96]
	mov qword ptr [rbp - 168], rsi
	mov rsi, rdx
	mov qword ptr [rbp - 144], r15
	xor rsi, rbx
	and rsi, rax
	xor rbx, rsi
	xor rsi, rdx
	mov rdx, rdi
	mov qword ptr [rbp - 136], rbx
	mov qword ptr [rbp - 160], rsi
	mov rsi, qword ptr [rbp - 128]
	mov r13, qword ptr [rbp - 120]
	xor rdx, rsi
	and rdx, rax
	xor rsi, rdx
	xor rdx, rdi
	mov rdi, qword ptr [rbp - 240]
	mov qword ptr [rbp - 152], rdx
	mov rdx, qword ptr [rbp - 88]
	mov qword ptr [rbp - 80], rsi
	mov r12, rdx
	xor r12, r13
	and r12, rax
	xor r13, r12
	xor r12, rdx
	mov rdx, rdi
	xor rdx, r14
	and rdx, rax
	xor r14, rdx
	xor rdx, rdi
	mov rdi, qword ptr [rbp - 200]
	mov qword ptr [rbp - 280], rdx
	mov rdx, r9
	mov r11, r14
	xor rdx, rdi
	and rdx, rax
	xor rdi, rdx
	xor rdx, r9
	mov r10, rdi
	mov qword ptr [rbp - 56], rdi
	mov rdi, qword ptr [rbp - 192]
	mov qword ptr [rbp - 272], rdx
	mov rdx, r8
	xor rdx, rdi
	and rdx, rax
	xor rdi, rdx
	xor rdx, r8
	mov r9, rdi
	mov qword ptr [rbp - 64], rdi
	mov rdi, qword ptr [rbp - 184]
	mov qword ptr [rbp - 264], rdx
	mov rdx, rcx
	xor rdx, rdi
	and rdx, rax
	mov rax, rbx
	xor rdi, rdx
	xor rdx, rcx
	add r11, r15
	adc rax, 0
	mov qword ptr [rbp - 256], rdx
	mov r8, rdi
	mov qword ptr [rbp - 72], rdi
	setb dl
	add rax, r10
	movzx edx, dl
	adc rdx, rsi
	setb sil
	add rdx, r9
	movzx esi, sil
	adc rsi, r13
	setb dil
	add rsi, r8
	mov r8b, 63
	movzx edi, dil
	adc rdi, 0
	bzhi r8, rsi, r8
	shr rsi, 63
	lea rsi, [rsi + 2*rdi]
	lea rdi, [rsi + 8*rsi]
	mov edi, edi
	lea rsi, [rsi + 2*rdi]
	lea rdi, [rbp - 416]
	add rsi, r11
	adc rax, 0
	mov qword ptr [rbp - 448], rsi
	adc rdx, 0
	mov qword ptr [rbp - 440], rax
	mov qword ptr [rbp - 432], rdx
	lea rdx, [rbp - 448]
	adc r8, 0
	mov rsi, rdx
	mov qword ptr [rbp - 424], r8
	call f255_montymul
	sub r15, r14
	mov eax, 0
	mov rdx, qword ptr [rbp - 80]
	lea rdi, [rbp - 352]
	sbb rax, rax
	add r15, -38
	adc rax, -1
	xor ecx, ecx
	neg rax
	add rax, qword ptr [rbp - 56]
	setb cl
	sub rbx, rax
	adc rcx, 0
	xor eax, eax
	add rcx, qword ptr [rbp - 64]
	setb al
	sub rdx, rcx
	adc rax, 0
	xor ecx, ecx
	add rax, qword ptr [rbp - 72]
	setb cl
	sub r13, rax
	mov eax, 0
	sbb rax, rcx
	mov cl, 63
	not eax
	bzhi rcx, r13, rcx
	sar r13, 63
	and eax, 38
	and r13d, 19
	add r13, rax
	mov rax, rdx
	lea rdx, [rbp - 384]
	add r13, r15
	mov rsi, rdx
	adc rbx, 0
	mov qword ptr [rbp - 384], r13
	adc rax, 0
	mov qword ptr [rbp - 376], rbx
	adc rcx, 0
	mov qword ptr [rbp - 368], rax
	mov qword ptr [rbp - 360], rcx
	call f255_montymul
	mov rax, qword ptr [rbp - 416]
	mov ecx, 0
	mov rsi, qword ptr [rbp - 408]
	mov r8b, 63
	mov r10, qword ptr [rbp - 280]
	mov r11, qword ptr [rbp - 168]
	mov r13, qword ptr [rbp - 272]
	mov rbx, qword ptr [rbp - 152]
	mov r15, qword ptr [rbp - 264]
	mov r14, qword ptr [rbp - 256]
	mov qword ptr [rbp - 312], rax
	sub rax, qword ptr [rbp - 352]
	mov qword ptr [rbp - 304], rsi
	sbb rcx, rcx
	add rax, -38
	adc rcx, -1
	xor edx, edx
	neg rcx
	add rcx, qword ptr [rbp - 344]
	setb dl
	sub rsi, rcx
	adc rdx, 0
	xor ecx, ecx
	add rdx, qword ptr [rbp - 336]
	mov rdi, rsi
	mov rsi, qword ptr [rbp - 400]
	setb cl
	mov qword ptr [rbp - 296], rsi
	sub rsi, rdx
	adc rcx, 0
	xor edx, edx
	add rcx, qword ptr [rbp - 328]
	mov r9, rsi
	mov rsi, qword ptr [rbp - 392]
	setb dl
	mov qword ptr [rbp - 288], rsi
	sub rsi, rcx
	mov ecx, 0
	sbb rcx, rdx
	bzhi rdx, rsi, r8
	sar rsi, 63
	not ecx
	and esi, 19
	and ecx, 38
	add rsi, rcx
	mov rcx, r10
	add rsi, rax
	adc rdi, 0
	mov qword ptr [rbp - 64], rsi
	adc r9, 0
	mov qword ptr [rbp - 56], rdi
	mov qword ptr [rbp - 72], r9
	mov r9, qword ptr [rbp - 160]
	adc rdx, 0
	add rcx, r11
	mov qword ptr [rbp - 80], rdx
	mov rax, r9
	adc rax, 0
	setb dl
	add rax, r13
	movzx edx, dl
	adc rdx, rbx
	setb sil
	add rdx, r15
	movzx esi, sil
	adc rsi, r12
	setb dil
	add rsi, r14
	movzx edi, dil
	adc rdi, 0
	bzhi r8, rsi, r8
	shr rsi, 63
	lea rsi, [rsi + 2*rdi]
	lea rdi, [rsi + 8*rsi]
	mov edi, edi
	lea rsi, [rsi + 2*rdi]
	lea rdi, [rbp - 544]
	add rsi, rcx
	adc rax, 0
	mov qword ptr [rbp - 608], rsi
	mov rsi, r11
	adc rdx, 0
	mov qword ptr [rbp - 600], rax
	mov eax, 0
	adc r8, 0
	sub rsi, r10
	mov qword ptr [rbp - 592], rdx
	mov rdx, qword ptr [rbp - 64]
	sbb rax, rax
	add rsi, -38
	mov qword ptr [rbp - 584], r8
	adc rax, -1
	xor ecx, ecx
	neg rax
	add rax, r13
	mov qword ptr [rbp - 640], rdx
	mov rdx, qword ptr [rbp - 72]
	setb cl
	sub r9, rax
	adc rcx, 0
	xor eax, eax
	add rcx, r15
	setb al
	sub rbx, rcx
	adc rax, 0
	xor ecx, ecx
	add rax, r14
	setb cl
	sub r12, rax
	mov eax, 0
	sbb rax, rcx
	mov cl, 63
	not eax
	bzhi rcx, r12, rcx
	sar r12, 63
	and eax, 38
	and r12d, 19
	add r12, rax
	mov rax, r9
	add r12, rsi
	lea rsi, [rbp - 576]
	adc rax, 0
	mov qword ptr [rbp - 576], r12
	adc rbx, 0
	mov qword ptr [rbp - 568], rax
	adc rcx, 0
	mov qword ptr [rbp - 560], rbx
	mov qword ptr [rbp - 552], rcx
	mov rcx, qword ptr [rbp - 56]
	mov qword ptr [rbp - 632], rcx
	mov rcx, qword ptr [rbp - 80]
	mov qword ptr [rbp - 624], rdx
	lea rdx, [rbp - 448]
	mov qword ptr [rbp - 616], rcx
	call f255_montymul
	lea rdi, [rbp - 512]
	lea rsi, [rbp - 608]
	lea rdx, [rbp - 384]
	call f255_montymul
	mov rbx, qword ptr [rbp - 512]
	mov r12, qword ptr [rbp - 544]
	mov rcx, qword ptr [rbp - 504]
	mov r14, qword ptr [rbp - 536]
	mov rdx, qword ptr [rbp - 496]
	mov r15, qword ptr [rbp - 528]
	mov rsi, qword ptr [rbp - 488]
	mov r13, qword ptr [rbp - 520]
	mov r8b, 63
	mov rax, rbx
	mov qword ptr [rbp - 152], rcx
	mov qword ptr [rbp - 160], rdx
	mov qword ptr [rbp - 168], rsi
	add rax, r12
	adc rcx, r14
	adc rdx, r15
	adc rsi, r13
	setb dil
	bzhi r8, rsi, r8
	shr rsi, 63
	movzx edi, dil
	lea rsi, [rsi + 2*rdi]
	lea rdi, [rsi + 8*rsi]
	lea rsi, [rsi + 2*rdi]
	lea rdi, [rbp - 112]
	add rsi, rax
	adc rcx, 0
	mov qword ptr [rbp - 112], rsi
	mov rsi, rdi
	adc rdx, 0
	mov qword ptr [rbp - 104], rcx
	mov qword ptr [rbp - 96], rdx
	adc r8, 0
	mov rdx, rdi
	mov qword ptr [rbp - 88], r8
	call f255_montymul
	sub r12, rbx
	mov eax, 0
	lea rbx, [rbp - 240]
	sbb rax, rax
	add r12, -38
	mov rdi, rbx
	mov rsi, rbx
	mov rdx, rbx
	adc rax, -1
	xor ecx, ecx
	neg rax
	add rax, qword ptr [rbp - 152]
	setb cl
	sub r14, rax
	adc rcx, 0
	xor eax, eax
	add rcx, qword ptr [rbp - 160]
	setb al
	sub r15, rcx
	adc rax, 0
	xor ecx, ecx
	add rax, qword ptr [rbp - 168]
	setb cl
	sub r13, rax
	mov eax, 0
	sbb rax, rcx
	mov cl, 63
	not eax
	bzhi rcx, r13, rcx
	sar r13, 63
	and eax, 38
	and r13d, 19
	add r13, rax
	add r13, r12
	mov r12, qword ptr [rbp - 320]
	adc r14, 0
	mov qword ptr [rbp - 240], r13
	adc r15, 0
	mov qword ptr [rbp - 232], r14
	adc rcx, 0
	mov qword ptr [rbp - 224], r15
	mov qword ptr [rbp - 216], rcx
	call f255_montymul
	mov rdi, rbx
	lea rsi, [rbp - 480]
	mov rdx, rbx
	call f255_montymul
	lea rdi, [rbp - 144]
	lea rsi, [rbp - 416]
	lea rdx, [rbp - 352]
	call f255_montymul
	mov rdx, qword ptr [rbp - 64]
	mov r9d, 121665
	mov r10b, 63
	mulx rcx, rsi, r9
	mov rdx, qword ptr [rbp - 56]
	mulx rdi, rax, r9
	mov rdx, qword ptr [rbp - 72]
	add rax, rcx
	mulx r8, rcx, r9
	mov rdx, qword ptr [rbp - 80]
	adc rcx, rdi
	mulx rdi, r9, r9
	adc r9, r8
	adc rdi, 0
	bzhi rdx, r9, r10
	shr r9, 63
	lea rdi, [r9 + 2*rdi]
	lea r8, [rdi + 8*rdi]
	mov r8d, r8d
	lea rdi, [rdi + 2*r8]
	mov r8b, 63
	add rdi, rsi
	adc rax, 0
	adc rcx, 0
	adc rdx, 0
	bzhi rsi, rdx, r10
	sar rdx, 63
	and edx, 19
	add rdx, rdi
	adc rax, 0
	adc rcx, 0
	adc rsi, 0
	add rdx, qword ptr [rbp - 312]
	adc rax, qword ptr [rbp - 304]
	adc rcx, qword ptr [rbp - 296]
	adc rsi, qword ptr [rbp - 288]
	setb dil
	bzhi r8, rsi, r8
	shr rsi, 63
	movzx edi, dil
	lea rsi, [rsi + 2*rdi]
	lea rdi, [rsi + 8*rsi]
	lea rsi, [rsi + 2*rdi]
	lea rdi, [rbp - 208]
	add rsi, rdx
	mov rdx, rdi
	adc rax, 0
	mov qword ptr [rbp - 208], rsi
	lea rsi, [rbp - 640]
	adc rcx, 0
	mov qword ptr [rbp - 200], rax
	adc r8, 0
	mov qword ptr [rbp - 192], rcx
	mov qword ptr [rbp - 184], r8
	call f255_montymul
	mov ecx, dword ptr [rbp - 44]
	add ecx, -1
	jb .L1631f0
	vmovdqu ymm0, ymmword ptr [rbp - 144]
	vmovdqu ymm1, ymmword ptr [rbp - 112]
	mov eax, r12d
	lea rbx, [rbp - 480]
	neg rax
	mov rdi, rbx
	mov rsi, rbx
	mov rdx, rbx
	vmovq xmm3, rax
	vpbroadcastq ymm3, xmm3
	vpxor ymm2, ymm1, ymm0
	vpinsrq xmm1, xmm1, qword ptr [rbp - 112], 0
	vpand ymm2, ymm2, ymm3
	vpxor ymm0, ymm2, ymm0
	vmovdqu ymmword ptr [rbp - 144], ymm0
	vmovdqu ymm0, ymmword ptr [rbp - 208]
	vpblendvb ymm0, ymm0, ymmword ptr [rbp - 240], ymm3
	vpxor xmm1, xmm2, xmm1
	vmovdqa xmmword ptr [rbp - 112], xmm1
	vextracti128 xmm1, ymm2, 1
	vpxor xmm1, xmm1, xmmword ptr [rbp - 96]
	vmovdqu ymmword ptr [rbp - 208], ymm0
	vmovups ymm0, ymmword ptr [rbp - 208]
	vmovq qword ptr [rbp - 96], xmm1
	vmovups ymmword ptr [rbp - 480], ymm0
	vzeroupper
	call f255_montymul
	lea r14, [rbp - 208]
	mov rdi, rbx
	mov rsi, rbx
	mov rdx, r14
	call f255_montymul
	mov rdi, rbx
	mov rsi, rbx
	mov rdx, rbx
	call f255_montymul
	mov rdi, rbx
	mov rsi, rbx
	mov rdx, r14
	call f255_montymul
	mov rdi, rbx
	mov rsi, rbx
	mov rdx, rbx
	call f255_montymul
	mov rdi, rbx
	mov rsi, rbx
	mov rdx, r14
	call f255_montymul
	mov rdi, rbx
	mov rsi, rbx
	mov rdx, rbx
	call f255_montymul
	mov rdi, rbx
	mov rsi, rbx
	mov rdx, r14
	call f255_montymul
	mov rdi, rbx
	mov rsi, rbx
	mov rdx, rbx
	call f255_montymul
	mov rdi, rbx
	mov rsi, rbx
	mov rdx, r14
	call f255_montymul
	mov rdi, rbx
	mov rsi, rbx
	mov rdx, rbx
	call f255_montymul
	mov rdi, rbx
	mov rsi, rbx
	mov rdx, r14
	call f255_montymul
	mov rdi, rbx
	mov rsi, rbx
	mov rdx, rbx
	call f255_montymul
	mov rdi, rbx
	mov rsi, rbx
	mov rdx, r14
	call f255_montymul
	mov rdi, rbx
	mov rsi, rbx
	mov rdx, rbx
	call f255_montymul
	mov rdi, rbx
	mov rsi, rbx
	mov rdx, r14
	call f255_montymul
	mov rdi, rbx
	mov rsi, rbx
	mov rdx, rbx
	call f255_montymul
	mov rdi, rbx
	mov rsi, rbx
	mov rdx, r14
	call f255_montymul
	mov rdi, rbx
	mov rsi, rbx
	mov rdx, rbx
	call f255_montymul
	mov rdi, rbx
	mov rsi, rbx
	mov rdx, r14
	call f255_montymul
	mov rdi, rbx
	mov rsi, rbx
	mov rdx, rbx
	call f255_montymul
	mov rdi, rbx
	mov rsi, rbx
	mov rdx, r14
	call f255_montymul
	mov rdi, rbx
	mov rsi, rbx
	mov rdx, rbx
	call f255_montymul
	mov rdi, rbx
	mov rsi, rbx
	mov rdx, r14
	call f255_montymul
	mov rdi, rbx
	mov rsi, rbx
	mov rdx, rbx
	call f255_montymul
	mov rdi, rbx
	mov rsi, rbx
	mov rdx, r14
	call f255_montymul
	mov rdi, rbx
	mov rsi, rbx
	mov rdx, rbx
	call f255_montymul
	mov rdi, rbx
	mov rsi, rbx
	mov rdx, r14
	call f255_montymul
	mov rdi, rbx
	mov rsi, rbx
	mov rdx, rbx
	call f255_montymul
	mov rdi, rbx
	mov rsi, rbx
	mov rdx, r14
	call f255_montymul
	vmovups ymm0, ymmword ptr [rbp - 480]
	mov r15d, 14
	lea r14, [rbp - 112]
	vmovups ymmword ptr [rbp - 112], ymm0
	nop
.L163bc0:
	mov rdi, r14
	mov rsi, r14
	mov rdx, r14
	vzeroupper
	call f255_montymul
	mov rdi, r14
	mov rsi, r14
	mov rdx, r14
	call f255_montymul
	mov rdi, r14
	mov rsi, r14
	mov rdx, r14
	call f255_montymul
	mov rdi, r14
	mov rsi, r14
	mov rdx, r14
	call f255_montymul
	mov rdi, r14
	mov rsi, r14
	mov rdx, r14
	call f255_montymul
	mov rdi, r14
	mov rsi, r14
	mov rdx, r14
	call f255_montymul
	mov rdi, r14
	mov rsi, r14
	mov rdx, r14
	call f255_montymul
	mov rdi, r14
	mov rsi, r14
	mov rdx, r14
	call f255_montymul
	mov rdi, r14
	mov rsi, r14
	mov rdx, r14
	call f255_montymul
	mov rdi, r14
	mov rsi, r14
	mov rdx, r14
	call f255_montymul
	mov rdi, r14
	mov rsi, r14
	mov rdx, r14
	call f255_montymul
	mov rdi, r14
	mov rsi, r14
	mov rdx, r14
	call f255_montymul
	mov rdi, r14
	mov rsi, r14
	mov rdx, r14
	call f255_montymul
	mov rdi, r14
	mov rsi, r14
	mov rdx, r14
	call f255_montymul
	mov rdi, r14
	mov rsi, r14
	mov rdx, r14
	call f255_montymul
	mov rdi, r14
	mov rsi, r14
	mov rdx, r14
	call f255_montymul
	mov rdi, r14
	mov rsi, r14
	mov rdx, rbx
	call f255_montymul
	dec r15d
	jne .L163bc0
	mov r15d, 14
	lea rbx, [rbp - 112]
	mov r12d, 65515
	lea r14, [rbp - 208]
	jmp .L163ce6
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L163ce0:
	add r15d, -1
	jae .L163d0a
.L163ce6:
	mov rdi, rbx
	mov rsi, rbx
	mov rdx, rbx
	call f255_montymul
	bt r12d, r15d
	jae .L163ce0
	mov rdi, rbx
	mov rsi, r14
	mov rdx, rbx
	call f255_montymul
	jmp .L163ce0
.L163d0a:
	lea rdi, [rbp - 144]
	lea rdx, [rbp - 112]
	mov rsi, rdi
	call f255_montymul
	vmovdqu ymm0, ymmword ptr [rbp - 144]
	mov rsi, qword ptr [rbp - 128]
	mov dl, 63
	vmovq rax, xmm0
	vpextrq rcx, xmm0, 1
	add rax, 19
	vmovq xmm2, rax
	mov rax, qword ptr [rbp - 120]
	adc rcx, 0
	adc rsi, 0
	vmovq xmm1, rcx
	vmovq xmm3, rsi
	adc rax, 0
	vpunpcklqdq xmm1, xmm2, xmm1
	bzhi rdx, rax, rdx
	sar rax, 63
	vmovq xmm2, rdx
	vpunpcklqdq xmm2, xmm3, xmm2
	vinserti128 ymm1, ymm1, xmm2, 1
	vmovq xmm2, rax
	mov rax, qword ptr [rbp - 248]
	vpbroadcastq ymm2, xmm2
	vpblendvb ymm0, ymm0, ymm1, ymm2
	vmovdqu ymmword ptr [rax], ymm0
	mov eax, 1
.L163d95:
	add rsp, 632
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
	.size c25519_mul, . - c25519_mul
.endif

// Multiplies the Curve25519 base point.
.ifndef FROM_C_c25519_mulgen
	.section .text.c25519_mulgen,"ax",@progbits
	.globl c25519_mulgen
	.type c25519_mulgen,@function
c25519_mulgen:
	push rbp
	mov rbp, rsp
	vmovups ymm0, ymmword ptr [rip + online_crypto_block_349d280]
	mov rcx, rdx
	mov rdx, rsi
	mov esi, 32
	vmovups ymmword ptr [rdi], ymm0
	vzeroupper
	call c25519_mul
	mov eax, 32
	pop rbp
	ret
	int3
	int3
	int3
	int3
	int3
	int3
	.size c25519_mulgen, . - c25519_mulgen
.endif

// Always fails as Curve25519 has no point addition.
.ifndef FROM_C_c25519_muladd
	.section .text.c25519_muladd,"ax",@progbits
	.globl c25519_muladd
	.type c25519_muladd,@function
c25519_muladd:
	xor eax, eax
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
	.size c25519_muladd, . - c25519_muladd
.endif

// Multiplication modulo 2^255-19.
.ifndef FROM_C_f255_montymul
	.section .text.f255_montymul,"ax",@progbits
	.globl f255_montymul
	.type f255_montymul,@function
f255_montymul:
	push rbp
	push r15
	push r14
	push r13
	push r12
	push rbx
	mov r11, rsi
	mov r9, qword ptr [rdx]
	mov rsi, qword ptr [rdx + 8]
	mov rax, rdx
	mov qword ptr [rsp - 8], rdi
	mov rbx, qword ptr [r11]
	mov rdi, qword ptr [rax + 24]
	mov r10, qword ptr [r11 + 8]
	mov rdx, r9
	mov qword ptr [rsp - 40], rsi
	mulx rcx, rdx, rbx
	mov qword ptr [rsp - 32], rdi
	mov qword ptr [rsp - 16], rdx
	mov rdx, rsi
	mulx r14, r12, rbx
	mov rdx, qword ptr [rax + 16]
	add r12, rcx
	mulx r15, r13, rbx
	mov qword ptr [rsp - 48], rdx
	mov rdx, rdi
	mulx rbp, rax, rbx
	mov rdx, r10
	mulx rbx, r8, r9
	adc r13, r14
	adc rax, r15
	mulx rcx, r15, rsi
	mulx r14, rsi, rdi
	adc rsi, rbp
	mov rbp, qword ptr [rsp - 48]
	adc r14, 0
	add r15, r13
	adc rcx, 0
	add r8, r12
	adc r15, rbx
	mov rbx, qword ptr [rsp - 40]
	mov qword ptr [rsp - 24], r8
	mulx r13, rdi, rbp
	mov rdx, qword ptr [r11 + 16]
	adc rcx, 0
	add rdi, rax
	adc r13, 0
	add rdi, rcx
	mulx rcx, r12, rbx
	mulx rax, r10, r9
	adc r13, 0
	add r13, rsi
	adc r14, 0
	add r12, rdi
	adc rcx, 0
	add r10, r15
	adc r12, rax
	mulx rsi, rax, rbp
	adc rcx, 0
	add rax, r13
	mov r13, qword ptr [rsp - 32]
	adc rsi, 0
	add rax, rcx
	adc rsi, 0
	mulx r15, rdi, r13
	mov rdx, qword ptr [r11 + 24]
	add rdi, r14
	adc r15, 0
	add rdi, rsi
	mulx r8, rsi, rbx
	mulx rcx, r9, r9
	adc r15, 0
	add rsi, rax
	adc r8, 0
	add r9, r12
	adc rsi, rcx
	mulx rax, rcx, rbp
	adc r8, 0
	add rcx, rdi
	mov edi, 19
	adc rax, 0
	add rcx, r8
	mulx r14, r8, r13
	adc rax, 0
	add r8, r15
	mov r15b, 63
	adc r14, 0
	add r8, rax
	mov rax, r9
	adc r14, 0
	shr rax, 63
	lea rdx, [rax + 2*rsi]
	shr rsi, 63
	lea rax, [rsi + 2*rcx]
	shr rcx, 63
	mulx r11, r13, rdi
	mov rdx, rax
	lea rcx, [rcx + 2*r8]
	shr r8, 63
	mulx r12, rax, rdi
	lea rsi, [r8 + 2*r14]
	mov rdx, rcx
	shr r14, 62
	bzhi rsi, rsi, r15
	add rax, r11
	mulx r11, rcx, rdi
	mov rdx, rsi
	mulx rdx, rsi, rdi
	adc rcx, r12
	adc rsi, r11
	mov rdi, rsi
	adc rdx, 0
	neg r14d
	xor r11d, r11d
	shr rdi, 63
	and r14d, 361
	lea rdx, [rdi + 2*rdx]
	lea rdi, [rdx + 8*rdx]
	mov edi, edi
	lea rdi, [rdx + 2*rdi]
	add rdi, r14
	add r13, qword ptr [rsp - 16]
	setb r11b
	xor edx, edx
	add rax, qword ptr [rsp - 24]
	setb dl
	xor ebx, ebx
	add rcx, r10
	setb bl
	bzhi r9, r9, r15
	bzhi rsi, rsi, r15
	add rsi, r9
	add r13, rdi
	adc rax, r11
	adc rdx, rcx
	adc rbx, rsi
	setb cl
	bzhi rsi, rbx, r15
	shr rbx, 63
	movzx ecx, cl
	lea rcx, [rbx + 2*rcx]
	lea rdi, [rcx + 8*rcx]
	lea rcx, [rcx + 2*rdi]
	mov rdi, qword ptr [rsp - 8]
	add rcx, r13
	adc rax, 0
	adc rdx, 0
	adc rsi, 0
	mov qword ptr [rdi], rcx
	mov qword ptr [rdi + 8], rax
	mov qword ptr [rdi + 16], rdx
	mov qword ptr [rdi + 24], rsi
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
	.size f255_montymul, . - f255_montymul
.endif

// Returns a prime curve's generator.
.ifndef FROM_C_ec_prime_generator
	.section .text.ec_prime_generator,"ax",@progbits
	.globl ec_prime_generator
	.type ec_prime_generator,@function
ec_prime_generator:
	movsxd rax, edi
	lea rcx, [rip + online_crypto_pointer_a3acc8]
	mov rax, qword ptr [rcx + 8*rax - 184]
	mov rcx, qword ptr [rax + 32]
	mov qword ptr [rsi], rcx
	mov rax, qword ptr [rax + 24]
	ret
	int3
	int3
	.size ec_prime_generator, . - ec_prime_generator
.endif

// Returns a prime curve's order.
.ifndef FROM_C_ec_prime_order
	.section .text.ec_prime_order,"ax",@progbits
	.globl ec_prime_order
	.type ec_prime_order,@function
ec_prime_order:
	movsxd rax, edi
	lea rcx, [rip + online_crypto_pointer_a3acc8]
	mov rax, qword ptr [rcx + 8*rax - 184]
	mov rcx, qword ptr [rax + 16]
	mov qword ptr [rsi], rcx
	mov rax, qword ptr [rax + 8]
	ret
	int3
	int3
	.size ec_prime_order, . - ec_prime_order
.endif

// Returns the X offset for a prime curve.
.ifndef FROM_C_ec_prime_xoff
	.section .text.ec_prime_xoff,"ax",@progbits
	.globl ec_prime_xoff
	.type ec_prime_xoff,@function
ec_prime_xoff:
	movsxd rax, edi
	lea rcx, [rip + online_crypto_pointer_a3acc8]
	mov rax, qword ptr [rcx + 8*rax - 184]
	mov rax, qword ptr [rax + 32]
	shr rax
	mov qword ptr [rsi], rax
	mov eax, 1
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
	.size ec_prime_xoff, . - ec_prime_xoff
.endif

// Scalar multiplication on a generic prime curve.
.ifndef FROM_C_ec_prime_mul
	.section .text.ec_prime_mul,"ax",@progbits
	.globl ec_prime_mul
	.type ec_prime_mul,@function
ec_prime_mul:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 696
	movsxd rax, r8d
	mov r12, rcx
	mov r13, rdx
	mov rdx, rsi
	lea rsi, [rip + online_crypto_pointer_a3ac50]
	lea rcx, [rax + 4*rax]
	xor eax, eax
	cmp rdx, qword ptr [rsi + 8*rcx - 888]
	jne .L16422e
	lea r15, [rsi + 8*rcx]
	mov rbx, rdi
	lea rdi, [rbp - 500]
	lea r14, [r15 - 920]
	mov rsi, rbx
	mov rcx, r14
	call ec_point_decode
	mov rsi, r13
	lea rdi, [rbp - 500]
	mov rdx, r12
	mov rcx, r14
	mov dword ptr [rbp - 44], eax
	mov r13, r14
	call ec_point_mul
	mov rax, qword ptr [r15 - 920]
	lea rdi, [rbp - 576]
	xor esi, esi
	mov ecx, dword ptr [rax]
	mov byte ptr [rbx], 4
	vmovups ymm2, ymmword ptr [rbp - 340]
	vmovups ymm1, ymmword ptr [rbp - 372]
	vmovups ymm0, ymmword ptr [rbp - 308]
	vmovups ymm4, ymmword ptr [rbp - 500]
	vmovups ymm3, ymmword ptr [rbp - 404]
	mov edx, ecx
	shr ecx, 5
	neg ecx
	lea r12d, [rdx + rcx + 7]
	mov ecx, dword ptr [rbp - 276]
	shr r12d, 3
	vmovups ymmword ptr [rbp - 112], ymm2
	vmovups ymmword ptr [rbp - 144], ymm1
	vmovups ymm1, ymmword ptr [rbp - 468]
	vmovups ymm2, ymmword ptr [rbp - 436]
	vmovups ymmword ptr [rbp - 80], ymm0
	vmovups ymmword ptr [rbp - 176], ymm3
	vmovups ymmword ptr [rbp - 272], ymm4
	mov dword ptr [rbp - 48], ecx
	vmovups ymmword ptr [rbp - 208], ymm2
	vmovups ymmword ptr [rbp - 240], ymm1
	mov r14d, dword ptr [rax]
	lea edx, [r14 + 63]
	shr edx, 3
	and edx, -4
	vzeroupper
	call qword ptr [rip + memset_ptr]
	mov dword ptr [rbp - 576], r14d
	lea r14, [rbp - 272]
	lea rcx, [rip + online_crypto_data_349d5b0]
	lea rsi, [rbp - 728]
	mov rdx, r13
	mov dword ptr [rbp - 572], 1
	mov rdi, r14
	call run_code
	lea r15, [rip + br_i31_encode]
	lea rdi, [rbx + 1]
	mov rsi, r12
	mov rdx, r14
	call r15
	lea rdi, [rbx + r12 + 1]
	lea rdx, [rbp - 196]
	mov rsi, r12
	call r15
	mov eax, dword ptr [rbp - 44]
.L16422e:
	add rsp, 696
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size ec_prime_mul, . - ec_prime_mul
.endif

// Multiplies the generator of a prime curve.
.ifndef FROM_C_ec_prime_mulgen
	.section .text.ec_prime_mulgen,"ax",@progbits
	.globl ec_prime_mulgen
	.type ec_prime_mulgen,@function
ec_prime_mulgen:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	movsxd r12, ecx
	lea rax, [rip + online_crypto_pointer_a3acc8]
	mov r14, rsi
	mov rbx, rdx
	mov r15, rdi
	mov rax, qword ptr [rax + 8*r12 - 184]
	mov r13, qword ptr [rax + 32]
	mov rsi, qword ptr [rax + 24]
	mov rdx, r13
	call qword ptr [rip + memcpy_ptr]
	mov rdi, r15
	mov rsi, r13
	mov rdx, r14
	mov rcx, rbx
	mov r8d, r12d
	call ec_prime_mul
	mov rax, r13
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size ec_prime_mulgen, . - ec_prime_mulgen
.endif

// Computes a sum of two products on a prime curve.
.ifndef FROM_C_ec_prime_muladd
	.section .text.ec_prime_muladd,"ax",@progbits
	.globl ec_prime_muladd
	.type ec_prime_muladd,@function
ec_prime_muladd:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 968
	movsxd r15, dword ptr [rbp + 24]
	mov r12, rdx
	mov r13, rsi
	mov rsi, rdi
	lea rdx, [rip + online_crypto_pointer_a3ac50]
	xor eax, eax
	lea rdi, [r15 + 4*r15]
	cmp r12, qword ptr [rdx + 8*rdi - 888]
	jne .L1644d2
	lea r14, [rdx + 8*rdi - 920]
	mov qword ptr [rbp - 64], rcx
	lea rdi, [rbp - 308]
	mov rdx, r12
	mov qword ptr [rbp - 72], r8
	mov qword ptr [rbp - 48], r9
	mov qword ptr [rbp - 80], rsi
	mov rcx, r14
	call ec_point_decode
	mov ebx, eax
	test r13, r13
	jne .L164323
	movsxd rax, r15d
	lea rcx, [rip + online_crypto_pointer_a3acc8]
	mov rax, qword ptr [rcx + 8*rax - 184]
	mov r13, qword ptr [rax + 24]
.L164323:
	lea r15, [rbp - 1000]
	mov rsi, r13
	mov rdx, r12
	mov rcx, r14
	mov rdi, r15
	call ec_point_decode
	mov rsi, qword ptr [rbp - 64]
	mov rdx, qword ptr [rbp - 72]
	lea r12, [rbp - 308]
	and eax, ebx
	mov rcx, r14
	mov rdi, r12
	mov dword ptr [rbp - 52], eax
	call ec_point_mul
	mov rsi, qword ptr [rbp - 48]
	mov rdx, qword ptr [rbp + 16]
	mov rdi, r15
	mov rcx, r14
	call ec_point_mul
	lea rcx, [rip + online_crypto_data_349d570]
	mov rdi, r12
	mov rsi, r15
	mov rdx, r14
	call run_code
	lea rcx, [rip + online_crypto_data_349d540]
	mov rdi, r15
	mov rsi, r15
	mov rdx, r14
	mov ebx, eax
	mov dword ptr [rbp - 48], eax
	call run_code
	lea rdi, [rbp - 156]
	.byte 0x67,0xe8,0x07,0x0b,0x00,0x00
	andn edi, ebx, eax
	mov ecx, 228
	mov rsi, r12
	mov rdx, r15
	mov r13d, eax
	.byte 0x67,0xe8,0xfe,0x5a,0xff,0xff
	mov rax, qword ptr [r14]
	mov r15, qword ptr [rbp - 80]
	lea rdi, [rbp - 620]
	xor esi, esi
	mov ecx, dword ptr [rax]
	mov byte ptr [r15], 4
	vmovups ymm2, ymmword ptr [rbp - 148]
	vmovups ymm1, ymmword ptr [rbp - 180]
	vmovups ymm0, ymmword ptr [rbp - 116]
	vmovups ymm4, ymmword ptr [rbp - 308]
	vmovups ymm3, ymmword ptr [rbp - 212]
	mov edx, ecx
	shr ecx, 5
	neg ecx
	lea r12d, [rdx + rcx + 7]
	mov ecx, dword ptr [rbp - 84]
	shr r12d, 3
	vmovups ymmword ptr [rbp - 384], ymm2
	vmovups ymmword ptr [rbp - 416], ymm1
	vmovups ymm1, ymmword ptr [rbp - 276]
	vmovups ymm2, ymmword ptr [rbp - 244]
	vmovups ymmword ptr [rbp - 352], ymm0
	vmovups ymmword ptr [rbp - 448], ymm3
	vmovups ymmword ptr [rbp - 544], ymm4
	mov dword ptr [rbp - 320], ecx
	vmovups ymmword ptr [rbp - 480], ymm2
	vmovups ymmword ptr [rbp - 512], ymm1
	mov ebx, dword ptr [rax]
	lea edx, [rbx + 63]
	shr edx, 3
	and edx, -4
	vzeroupper
	call qword ptr [rip + memset_ptr]
	mov dword ptr [rbp - 620], ebx
	lea rbx, [rbp - 544]
	lea rcx, [rip + online_crypto_data_349d5b0]
	lea rsi, [rbp - 772]
	mov rdx, r14
	mov dword ptr [rbp - 616], 1
	mov rdi, rbx
	call run_code
	lea r14, [rip + br_i31_encode]
	lea rdi, [r15 + 1]
	mov rsi, r12
	mov rdx, rbx
	call r14
	lea rdi, [r15 + r12 + 1]
	lea rdx, [rbp - 468]
	mov rsi, r12
	call r14
	and r13d, dword ptr [rbp - 48]
	andn eax, r13d, dword ptr [rbp - 52]
.L1644d2:
	add rsp, 968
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
	.size ec_prime_muladd, . - ec_prime_muladd
.endif

// Reads and validates a prime curve point.
.ifndef FROM_C_ec_point_decode
	.section .text.ec_point_decode,"ax",@progbits
	.globl ec_point_decode
	.type ec_point_decode,@function
ec_point_decode:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 248
	vxorps xmm0, xmm0, xmm0
	mov dword ptr [rdi + 224], 0
	mov rbx, rcx
	vmovups ymmword ptr [rdi + 192], ymm0
	vmovups ymmword ptr [rdi + 160], ymm0
	vmovups ymmword ptr [rdi + 128], ymm0
	vmovups ymmword ptr [rdi + 96], ymm0
	vmovups ymmword ptr [rdi + 64], ymm0
	vmovups ymmword ptr [rdi + 32], ymm0
	vmovups ymmword ptr [rdi], ymm0
	mov rcx, qword ptr [rcx]
	mov eax, dword ptr [rcx]
	mov dword ptr [rdi + 152], eax
	mov dword ptr [rdi + 76], eax
	mov dword ptr [rdi], eax
	mov eax, dword ptr [rcx]
	mov r8d, eax
	shr eax, 5
	neg eax
	lea r15d, [r8 + rax + 7]
	xor eax, eax
	mov r8d, r15d
	shr r8d, 2
	or r8, 1
	cmp rdx, r8
	jne .L16463f
	lea r12, [rip + br_i31_decode_mod]
	lea rax, [rdi + 76]
	shr r15d, 3
	mov r14, rsi
	mov qword ptr [rbp - 56], rdi
	mov qword ptr [rbp - 48], rax
	lea rax, [rsi + 1]
	mov rdx, r15
	mov rsi, rax
	vzeroupper
	call r12
	mov rcx, qword ptr [rbx]
	mov rdi, qword ptr [rbp - 48]
	lea rsi, [r14 + r15 + 1]
	mov rdx, r15
	mov r13d, eax
	call r12
	xor r12d, r12d
	cmp byte ptr [r14], 4
	mov rcx, qword ptr [rbx]
	mov rsi, qword ptr [rbx + 16]
	mov r14, qword ptr [rip + memcpy_ptr]
	lea rdi, [rbp - 284]
	sete r12b
	and r12d, r13d
	mov r13d, dword ptr [rcx]
	and r12d, eax
	lea r15d, [r13 + 63]
	shr r15d, 3
	and r15d, -4
	mov rdx, r15
	call r14
	mov rsi, qword ptr [rbx + 8]
	lea rdi, [rbp - 208]
	mov rdx, r15
	call r14
	lea rdi, [rbp - 132]
	xor esi, esi
	mov rdx, r15
	call qword ptr [rip + memset_ptr]
	mov rdi, qword ptr [rbp - 56]
	lea rcx, [rip + online_crypto_data_349d520]
	lea rsi, [rbp - 284]
	mov rdx, rbx
	mov dword ptr [rbp - 132], r13d
	mov dword ptr [rbp - 128], 1
	call run_code
	andn eax, eax, r12d
.L16463f:
	add rsp, 248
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
	int3
	int3
	.size ec_point_decode, . - ec_point_decode
.endif

// Multiplies a point on a prime curve.
.ifndef FROM_C_ec_point_mul
	.section .text.ec_point_mul,"ax",@progbits
	.globl ec_point_mul
	.type ec_point_mul,@function
ec_point_mul:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 1224
	vmovups ymm0, ymmword ptr [rdi]
	vmovups ymm1, ymmword ptr [rdi + 32]
	vmovups ymm2, ymmword ptr [rdi + 64]
	vmovups ymm3, ymmword ptr [rdi + 96]
	mov r14, rcx
	lea r15, [rbp - 1264]
	mov r12, rdx
	mov r13, rsi
	mov rbx, rdi
	lea rcx, [rip + online_crypto_data_349d540]
	mov rsi, r15
	mov rdx, r14
	vmovups ymmword ptr [rbp - 1264], ymm0
	vmovups ymmword ptr [rbp - 1232], ymm1
	vmovups ymmword ptr [rbp - 1200], ymm2
	vmovups ymmword ptr [rbp - 1168], ymm3
	vmovups ymm0, ymmword ptr [rdi + 128]
	vmovups ymmword ptr [rbp - 1136], ymm0
	vmovups ymm0, ymmword ptr [rdi + 160]
	vmovups ymmword ptr [rbp - 1104], ymm0
	vmovups ymm0, ymmword ptr [rdi + 192]
	vmovups ymmword ptr [rbp - 1072], ymm0
	mov eax, dword ptr [rdi + 224]
	mov rdi, r15
	mov dword ptr [rbp - 1040], eax
	vzeroupper
	call run_code
	vmovups ymm0, ymmword ptr [rbx]
	vmovups ymm1, ymmword ptr [rbx + 32]
	vmovups ymm2, ymmword ptr [rbx + 64]
	vmovups ymm3, ymmword ptr [rbx + 96]
	mov rsi, r15
	mov r15, r14
	lea rcx, [rip + online_crypto_data_349d570]
	lea rdi, [rbp - 1024]
	mov qword ptr [rbp - 56], rbx
	mov r14, r13
	mov rdx, r15
	vmovups ymmword ptr [rbp - 1024], ymm0
	vmovups ymmword ptr [rbp - 992], ymm1
	vmovups ymmword ptr [rbp - 960], ymm2
	vmovups ymmword ptr [rbp - 928], ymm3
	vmovups ymm0, ymmword ptr [rbx + 128]
	vmovups ymmword ptr [rbp - 896], ymm0
	vmovups ymm0, ymmword ptr [rbx + 160]
	vmovups ymmword ptr [rbp - 864], ymm0
	vmovups ymm0, ymmword ptr [rbx + 192]
	vmovups ymmword ptr [rbp - 832], ymm0
	mov eax, dword ptr [rbx + 224]
	mov dword ptr [rbp - 800], eax
	vzeroupper
	call run_code
	vxorps xmm0, xmm0, xmm0
	mov qword ptr [rbp - 64], r15
	vmovups ymmword ptr [rbp - 304], ymm0
	vmovups ymmword ptr [rbp - 272], ymm0
	vmovups ymmword ptr [rbp - 240], ymm0
	vmovups ymmword ptr [rbp - 208], ymm0
	vmovups ymmword ptr [rbp - 176], ymm0
	vmovups ymmword ptr [rbp - 144], ymm0
	vmovups ymmword ptr [rbp - 112], ymm0
	mov rax, qword ptr [r15]
	mov eax, dword ptr [rax]
	mov dword ptr [rbp - 156], eax
	mov dword ptr [rbp - 232], eax
	mov dword ptr [rbp - 308], eax
	test r12, r12
	je .L164a0c
	mov eax, 1
	lea r13, [rbp - 308]
	.byte 0x0f,0x1f,0x40,0x00
.L164810:
	mov qword ptr [rbp - 72], r12
	mov r12d, 6
	mov qword ptr [rbp - 80], r14
	.byte 0x66,0x90
.L164820:
	mov r15, qword ptr [rbp - 64]
	mov rbx, qword ptr [rbp - 56]
	mov rdi, r13
	mov rsi, r13
	lea rcx, [rip + online_crypto_data_349d540]
	mov dword ptr [rbp - 44], eax
	mov rdx, r15
	vzeroupper
	call run_code
	mov rdi, r13
	mov rsi, r13
	mov rdx, r15
	lea rcx, [rip + online_crypto_data_349d540]
	call run_code
	vmovups ymm0, ymmword ptr [rbx]
	vmovups ymm1, ymmword ptr [rbx + 32]
	vmovups ymm2, ymmword ptr [rbx + 64]
	vmovups ymm3, ymmword ptr [rbx + 96]
	vmovups ymm4, ymmword ptr [rbp - 308]
	mov ecx, 228
	lea rsi, [rbp - 784]
	lea rdx, [rbp - 1264]
	vmovups ymmword ptr [rbp - 752], ymm1
	vmovups ymmword ptr [rbp - 720], ymm2
	vmovups ymmword ptr [rbp - 688], ymm3
	vmovups ymmword ptr [rbp - 784], ymm0
	vmovups ymm1, ymmword ptr [rbp - 116]
	vmovups ymm2, ymmword ptr [rbp - 148]
	vmovups ymm3, ymmword ptr [rbp - 212]
	vmovups ymm0, ymmword ptr [rbx + 128]
	vmovups ymmword ptr [rbp - 656], ymm0
	vmovups ymm0, ymmword ptr [rbx + 160]
	vmovups ymmword ptr [rbp - 624], ymm0
	vmovups ymm0, ymmword ptr [rbx + 192]
	vmovups ymmword ptr [rbp - 592], ymm0
	mov eax, dword ptr [rbx + 224]
	vmovups ymmword ptr [rbp - 352], ymm1
	vmovups ymm1, ymmword ptr [rbp - 180]
	vmovups ymmword ptr [rbp - 384], ymm2
	vmovups ymm2, ymmword ptr [rbp - 244]
	vmovups ymmword ptr [rbp - 448], ymm3
	vmovups ymmword ptr [rbp - 544], ymm4
	lea rbx, [rip + br_ccopy]
	mov dword ptr [rbp - 560], eax
	mov eax, dword ptr [rbp - 84]
	vmovups ymmword ptr [rbp - 416], ymm1
	vmovups ymm1, ymmword ptr [rbp - 276]
	mov dword ptr [rbp - 320], eax
	vmovups ymmword ptr [rbp - 480], ymm2
	vmovups ymmword ptr [rbp - 512], ymm1
	movzx eax, byte ptr [r14]
	xor r14d, r14d
	shrx r15d, eax, r12d
	and r15d, 3
	setne r14b
	xor edi, edi
	cmp r15d, 2
	sete dil
	vzeroupper
	call rbx
	xor edi, edi
	cmp r15d, 3
	lea r15, [rbp - 784]
	mov ecx, 228
	lea rdx, [rbp - 1024]
	sete dil
	mov rsi, r15
	call rbx
	mov rdx, qword ptr [rbp - 64]
	lea rdi, [rbp - 544]
	mov rsi, r15
	lea rcx, [rip + online_crypto_data_349d570]
	call run_code
	mov edi, dword ptr [rbp - 44]
	mov ecx, 228
	mov rsi, r13
	mov rdx, r15
	and edi, r14d
	call rbx
	mov eax, dword ptr [rbp - 44]
	mov ecx, 228
	mov rsi, r13
	lea rdx, [rbp - 544]
	andn edi, eax, r14d
	call rbx
	mov eax, dword ptr [rbp - 44]
	add r12d, -2
	andn eax, r14d, eax
	mov r14, qword ptr [rbp - 80]
	cmp r12d, -2
	jne .L164820
	mov r12, qword ptr [rbp - 72]
	inc r14
	dec r12
	jne .L164810
.L164a0c:
	mov eax, dword ptr [rbp - 84]
	mov rcx, qword ptr [rbp - 56]
	mov dword ptr [rcx + 224], eax
	vmovups ymm0, ymmword ptr [rbp - 116]
	vmovups ymmword ptr [rcx + 192], ymm0
	vmovups ymm0, ymmword ptr [rbp - 148]
	vmovups ymmword ptr [rcx + 160], ymm0
	vmovups xmm0, xmmword ptr [rbp - 180]
	vmovups xmmword ptr [rcx + 128], xmm0
	mov rax, qword ptr [rbp - 164]
	mov qword ptr [rcx + 144], rax
	mov eax, dword ptr [rbp - 156]
	mov dword ptr [rcx + 152], eax
	mov eax, dword ptr [rbp - 152]
	mov dword ptr [rcx + 156], eax
	vmovups ymm0, ymmword ptr [rbp - 308]
	vmovups ymm1, ymmword ptr [rbp - 276]
	vmovups ymm2, ymmword ptr [rbp - 244]
	vmovups ymm3, ymmword ptr [rbp - 212]
	vmovups ymmword ptr [rcx + 96], ymm3
	vmovups ymmword ptr [rcx + 64], ymm2
	vmovups ymmword ptr [rcx + 32], ymm1
	vmovups ymmword ptr [rcx], ymm0
	add rsp, 1224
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
	int3
	int3
	.size ec_point_mul, . - ec_point_mul
.endif

// Runs the small program of curve field operations.
.ifndef FROM_C_run_code
	.section .text.run_code,"ax",@progbits
	.globl run_code
	.type run_code,@function
run_code:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 1112
	mov eax, dword ptr [rdi + 224]
	mov qword ptr [rbp - 56], rdx
	mov qword ptr [rbp - 64], rdi
	mov dword ptr [rbp - 912], eax
	vmovups ymm0, ymmword ptr [rdi + 192]
	vmovups ymmword ptr [rbp - 944], ymm0
	vmovups ymm0, ymmword ptr [rdi + 160]
	vmovups ymmword ptr [rbp - 976], ymm0
	vmovups ymm0, ymmword ptr [rdi + 128]
	vmovups ymmword ptr [rbp - 1008], ymm0
	vmovups ymm0, ymmword ptr [rdi]
	vmovups ymm1, ymmword ptr [rdi + 32]
	vmovups ymm2, ymmword ptr [rdi + 64]
	vmovups ymm3, ymmword ptr [rdi + 96]
	vmovups ymmword ptr [rbp - 1040], ymm3
	vmovups ymmword ptr [rbp - 1072], ymm2
	vmovups ymmword ptr [rbp - 1104], ymm1
	vmovups ymmword ptr [rbp - 1136], ymm0
	mov eax, dword ptr [rsi + 224]
	mov dword ptr [rbp - 684], eax
	vmovups ymm0, ymmword ptr [rsi + 192]
	vmovups ymmword ptr [rbp - 716], ymm0
	vmovups ymm0, ymmword ptr [rsi + 160]
	vmovups ymmword ptr [rbp - 748], ymm0
	vmovups ymm0, ymmword ptr [rsi + 128]
	vmovups ymmword ptr [rbp - 780], ymm0
	vmovups ymm0, ymmword ptr [rsi]
	vmovups ymm1, ymmword ptr [rsi + 32]
	vmovups ymm2, ymmword ptr [rsi + 64]
	vmovups ymm3, ymmword ptr [rsi + 96]
	vmovups ymmword ptr [rbp - 812], ymm3
	vmovups ymmword ptr [rbp - 844], ymm2
	vmovups ymmword ptr [rbp - 876], ymm1
	vmovups ymmword ptr [rbp - 908], ymm0
	movzx eax, word ptr [rcx]
	test ax, ax
	je .L164e1e
	mov r14, rcx
	mov r13d, 1032
	mov dword ptr [rbp - 44], 1
	add r14, 2
	jmp .L164c81
	mov rax, qword ptr [rbp - 56]
	lea rdi, [rbp - 144]
	mov rdx, qword ptr [rax]
	mov eax, dword ptr [rdx]
	mov ecx, eax
	shr eax, 5
	neg eax
	lea r13d, [rcx + rax + 7]
	shr r13d, 3
	mov rsi, r13
	vzeroupper
	.byte 0x67,0xe8,0x25,0x54,0xff,0xff
	mov eax, r15d
	mov rdx, qword ptr [rbp - 56]
	add byte ptr [rbp + r13 - 145], -2
	lea rsi, [rbp - 144]
	imul rax, rax, 76
	mov rcx, qword ptr [rdx]
	mov r8d, dword ptr [rdx + 24]
	mov rdx, r13
	mov r13d, 1032
	lea rdi, [rbp + rax - 1136]
	mov eax, ebx
	imul rax, rax, 76
	lea r9, [rbp + rax - 1136]
	mov eax, r12d
	imul rax, rax, 76
	lea rax, [rbp + rax - 1136]
	mov qword ptr [rsp], rax
	.byte 0x67,0xe8,0x8b,0x4e,0xff,0xff
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L164c70:
	movzx eax, word ptr [r14]
	add r14, 2
	test ax, ax
	je .L164e25
.L164c81:
	movzx r12d, ax
	mov eax, r12d
	bextr r15d, r12d, r13d
	shr eax, 12
	cmp eax, 4
	ja .L164df6
	lea rdx, [rip + jpt_164CB5]
	mov ecx, 1028
	movsxd rax, dword ptr [rdx + 4*rax]
	bextr ebx, r12d, ecx
	and r12d, 15
	add rax, rdx
	jmp rax
	mov ecx, ebx
	mov eax, r15d
	imul rcx, rcx, 76
	imul rax, rax, 76
	vmovups ymm0, ymmword ptr [rbp + rcx - 1136]
	vmovups ymm1, ymmword ptr [rbp + rcx - 1104]
	vmovups ymm2, ymmword ptr [rbp + rcx - 1092]
	vmovups ymmword ptr [rbp + rax - 1092], ymm2
	vmovups ymmword ptr [rbp + rax - 1104], ymm1
	vmovups ymmword ptr [rbp + rax - 1136], ymm0
	jmp .L164c70
	mov eax, r15d
	mov rcx, qword ptr [rbp - 56]
	mov edx, 1
	imul rax, rax, 76
	mov r13, qword ptr [rcx]
	lea r12, [rbp + rax - 1136]
	mov eax, ebx
	imul rax, rax, 76
	mov rdi, r12
	lea rsi, [rbp + rax - 1136]
	vzeroupper
	.byte 0x67,0xe8,0x6c,0x4d,0xff,0xff
	mov rsi, r13
	mov rdi, r12
	mov edx, eax
	mov r13d, 1032
	.byte 0x67,0xe8,0xf8,0x4c,0xff,0xff
	jmp .L164c70
	mov eax, r15d
	mov ecx, ebx
	mov r9, qword ptr [rbp - 56]
	imul rax, rax, 76
	imul rcx, rcx, 76
	mov r8d, dword ptr [r9 + 24]
	lea rdi, [rbp + rax - 1136]
	mov eax, r12d
	lea rsi, [rbp + rcx - 1136]
	mov rcx, qword ptr [r9]
	imul rax, rax, 76
	lea rdx, [rbp + rax - 1136]
	vzeroupper
	.byte 0x67,0xe8,0x03,0x4f,0xff,0xff
	jmp .L164c70
	mov eax, r15d
	mov edx, 1
	imul rax, rax, 76
	lea r13, [rbp + rax - 1136]
	mov eax, ebx
	imul rax, rax, 76
	mov rdi, r13
	lea rsi, [rbp + rax - 1136]
	vzeroupper
	.byte 0x67,0xe8,0x80,0x4c,0xff,0xff
	mov rbx, qword ptr [rbp - 56]
	lea r15, [rip + br_i31_sub]
	mov rdi, r13
	xor edx, edx
	mov r12d, eax
	mov rsi, qword ptr [rbx]
	call r15
	mov rsi, qword ptr [rbx]
	xor eax, 1
	mov rdi, r13
	mov r13d, 1032
	or r12d, eax
	mov edx, r12d
	call r15
	jmp .L164c70
.L164df6:
	mov eax, r15d
	imul rax, rax, 76
	lea rdi, [rbp + rax - 1136]
	vzeroupper
	.byte 0x67,0xe8,0xa2,0x00,0x00,0x00
	mov ecx, dword ptr [rbp - 44]
	andn ecx, eax, ecx
	mov dword ptr [rbp - 44], ecx
	jmp .L164c70
.L164e1e:
	mov dword ptr [rbp - 44], 1
.L164e25:
	mov eax, dword ptr [rbp - 912]
	mov rcx, qword ptr [rbp - 64]
	mov dword ptr [rcx + 224], eax
	mov eax, dword ptr [rbp - 44]
	vmovups ymm0, ymmword ptr [rbp - 944]
	vmovups ymmword ptr [rcx + 192], ymm0
	vmovups ymm0, ymmword ptr [rbp - 976]
	vmovups ymmword ptr [rcx + 160], ymm0
	vmovups ymm0, ymmword ptr [rbp - 1008]
	vmovups ymmword ptr [rcx + 128], ymm0
	vmovups ymm0, ymmword ptr [rbp - 1136]
	vmovups ymm1, ymmword ptr [rbp - 1104]
	vmovups ymm2, ymmword ptr [rbp - 1072]
	vmovups ymm3, ymmword ptr [rbp - 1040]
	vmovups ymmword ptr [rcx + 96], ymm3
	vmovups ymmword ptr [rcx + 64], ymm2
	vmovups ymmword ptr [rcx + 32], ymm1
	vmovups ymmword ptr [rcx], ymm0
	add rsp, 1112
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
	.size run_code, . - run_code
.endif

// Tells whether a big number is zero.
.ifndef FROM_C_br_i31_iszero
	.section .text.br_i31_iszero,"ax",@progbits
	.globl br_i31_iszero
	.type br_i31_iszero,@function
br_i31_iszero:
	mov ecx, dword ptr [rdi]
	add ecx, 31
	mov eax, ecx
	shr eax, 5
	je .L164ed0
	mov eax, eax
	xor esi, esi
	cmp ecx, 256
	jae .L164ed6
.L164ec8:
	mov r8, rax
	jmp .L165000
.L164ed0:
	mov eax, 1
	ret
.L164ed6:
	cmp ecx, 1024
	jae .L164ee7
	xor edx, edx
	xor esi, esi
	jmp .L164f98
.L164ee7:
	mov esi, ecx
	mov edx, eax
	lea r8, [rdi + 4*rax - 28]
	vpxor xmm0, xmm0, xmm0
	xor r9d, r9d
	vpxor xmm1, xmm1, xmm1
	vpxor xmm2, xmm2, xmm2
	vpxor xmm3, xmm3, xmm3
	shr esi, 10
	and edx, -32
	shl esi, 5
	neg rsi
	nop
.L164f10:
	vpshufd ymm4, ymmword ptr [r8 + 4*r9], 27
	vpermq ymm4, ymm4, 78
	vpor ymm0, ymm4, ymm0
	vpshufd ymm4, ymmword ptr [r8 + 4*r9 - 32], 27
	vpermq ymm4, ymm4, 78
	vpor ymm1, ymm4, ymm1
	vpshufd ymm4, ymmword ptr [r8 + 4*r9 - 64], 27
	vpermq ymm4, ymm4, 78
	vpor ymm2, ymm4, ymm2
	vpshufd ymm4, ymmword ptr [r8 + 4*r9 - 96], 27
	add r9, -32
	vpermq ymm4, ymm4, 78
	vpor ymm3, ymm4, ymm3
	cmp rsi, r9
	jne .L164f10
	vpor ymm0, ymm1, ymm0
	vpor ymm0, ymm2, ymm0
	vpor ymm0, ymm3, ymm0
	vextracti128 xmm1, ymm0, 1
	vpor xmm0, xmm0, xmm1
	vpshufd xmm1, xmm0, 238
	vpor xmm0, xmm0, xmm1
	vpshufd xmm1, xmm0, 85
	vpor xmm0, xmm0, xmm1
	vmovd esi, xmm0
	cmp edx, eax
	je .L165009
	test al, 24
	.byte 0x0f,0x84,0x7c,0x00,0x00,0x00
.L164f98:
	shr ecx, 8
	vmovd xmm0, esi
	mov r9d, eax
	mov r8d, eax
	neg rdx
	lea rsi, [rdi + 4*rax - 28]
	shl ecx, 3
	and r9d, -8
	and r8d, 7
	neg rcx
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L164fc0:
	vpshufd ymm1, ymmword ptr [rsi + 4*rdx], 27
	add rdx, -8
	vpermq ymm1, ymm1, 78
	vpor ymm0, ymm1, ymm0
	cmp rcx, rdx
	jne .L164fc0
	vextracti128 xmm1, ymm0, 1
	vpor xmm0, xmm0, xmm1
	vpshufd xmm1, xmm0, 238
	vpor xmm0, xmm0, xmm1
	vpshufd xmm1, xmm0, 85
	vpor xmm0, xmm0, xmm1
	vmovd esi, xmm0
	cmp r9d, eax
	je .L165009
	.byte 0x66,0x90
.L165000:
	or esi, dword ptr [rdi + 4*r8]
	dec r8
	jne .L165000
.L165009:
	xor eax, eax
	test esi, esi
	sete al
	vzeroupper
	ret
	and eax, 31
	jmp .L164ec8
	int3
	int3
	int3
	int3
	.size br_i31_iszero, . - br_i31_iszero
.endif

// Verifies an ASN.1 encoded ECDSA signature.
.ifndef FROM_C_br_ecdsa_i31_vrfy_asn1
	.section .text.br_ecdsa_i31_vrfy_asn1,"ax",@progbits
	.globl br_ecdsa_i31_vrfy_asn1
	.type br_ecdsa_i31_vrfy_asn1,@function
br_ecdsa_i31_vrfy_asn1:
	xor eax, eax
	cmp r9, 144
	ja .L1650a1
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 296
	lea rax, [rbp - 336]
	mov r14, rdi
	mov r15, rsi
	mov r12, rdx
	mov rsi, r8
	mov rdx, r9
	mov r13, rcx
	mov rbx, r9
	mov rdi, rax
	call qword ptr [rip + memcpy_ptr]
	lea rdi, [rbp - 336]
	mov rsi, rbx
	.byte 0x67,0xe8,0x3c,0x00,0x00,0x00
	mov rdi, r14
	mov rsi, r15
	mov rdx, r12
	mov rcx, r13
	lea r8, [rbp - 336]
	mov r9, rax
	.byte 0x67,0xe8,0xc0,0x01,0x00,0x00
	add rsp, 296
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
.L1650a1:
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
	.size br_ecdsa_i31_vrfy_asn1, . - br_ecdsa_i31_vrfy_asn1
.endif

// Converts an ECDSA signature to raw form.
.ifndef FROM_C_br_ecdsa_asn1_to_raw
	.section .text.br_ecdsa_asn1_to_raw,"ax",@progbits
	.globl br_ecdsa_asn1_to_raw
	.type br_ecdsa_asn1_to_raw,@function
br_ecdsa_asn1_to_raw:
	cmp rsi, 8
	jb .L16522c
	cmp byte ptr [rdi], 48
	jne .L16522c
	movzx ecx, byte ptr [rdi + 1]
	cmp rcx, 129
	jb .L1650f3
	cmp ecx, 129
	jne .L16522c
	movzx ecx, byte ptr [rdi + 2]
	lea rdx, [rsi - 3]
	mov eax, 3
	cmp rdx, rcx
	je .L165105
	jmp .L16522c
.L1650f3:
	lea rdx, [rsi - 2]
	mov eax, 2
	cmp rdx, rcx
	jne .L16522c
.L165105:
	cmp byte ptr [rdi + rax], 2
	jne .L16522c
	movzx ecx, byte ptr [rdi + rax + 1]
	test cl, cl
	js .L16522c
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 280
	lea rbx, [rax + rcx + 4]
	sub rsi, rbx
	jb .L16522f
	lea rdx, [rax + rcx + 2]
	cmp byte ptr [rdi + rdx], 2
	jne .L16522f
	add rdx, rdi
	movzx r8d, byte ptr [rdx + 1]
	movzx r14d, r8b
	test r14b, r14b
	setns r8b
	cmp rsi, r14
	sete sil
	and sil, r8b
	cmp sil, 1
	jne .L16522f
	lea r15, [rdi + rax + 2]
	test rcx, rcx
	je .L165192
	mov r12, rcx
.L165181:
	cmp byte ptr [r15], 0
	jne .L165195
	inc r15
	dec r12
	jne .L165181
	mov r15, rdx
.L165192:
	xor r12d, r12d
.L165195:
	add rbx, rdi
	mov qword ptr [rbp - 56], rdi
	test r14, r14
	je .L1651bc
	add rax, rdi
	add rax, r14
	lea rax, [rcx + rax + 4]
.L1651ac:
	cmp byte ptr [rbx], 0
	jne .L1651bf
	inc rbx
	dec r14
	jne .L1651ac
	mov rbx, rax
.L1651bc:
	xor r14d, r14d
.L1651bf:
	cmp r12, r14
	mov r13, r14
	lea rdi, [rbp - 320]
	cmova r13, r12
	xor esi, esi
	lea rdx, [r13 + r13]
	mov qword ptr [rbp - 48], rdx
	call qword ptr [rip + memset_ptr]
	mov rax, qword ptr [rip + memcpy_ptr]
	lea rdi, [rbp + r13 - 320]
	mov rsi, r15
	mov rdx, r12
	sub rdi, r12
	mov r15, rax
	call rax
	lea rdi, [rbp + 2*r13 - 320]
	mov rsi, rbx
	mov rdx, r14
	sub rdi, r14
	call r15
	mov rbx, qword ptr [rbp - 48]
	mov rdi, qword ptr [rbp - 56]
	lea rsi, [rbp - 320]
	mov rdx, rbx
	call r15
	mov rax, rbx
	jmp .L165231
.L16522c:
	xor eax, eax
	ret
.L16522f:
	xor eax, eax
.L165231:
	add rsp, 280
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
	.size br_ecdsa_asn1_to_raw, . - br_ecdsa_asn1_to_raw
.endif

// Verifies a raw ECDSA signature.
.ifndef FROM_C_br_ecdsa_i31_vrfy_raw
	.section .text.br_ecdsa_i31_vrfy_raw,"ax",@progbits
	.globl br_ecdsa_i31_vrfy_raw
	.type br_ecdsa_i31_vrfy_raw,@function
br_ecdsa_i31_vrfy_raw:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 760
	mov r15, rdx
	mov edx, dword ptr [rdi]
	mov eax, dword ptr [rcx]
	xor r13d, r13d
	bt edx, eax
	jae .L165551
	add eax, -23
	cmp eax, 2
	ja .L165551
	mov rbx, r9
	test bl, 1
	jne .L165551
	mov eax, eax
	lea rdx, [rip + online_crypto_pointer_a3ad58]
	mov rdx, qword ptr [rdx + 8*rax]
	mov rax, qword ptr [rcx + 16]
	cmp rax, qword ptr [rdx + 32]
	jne .L165551
	mov r12, rsi
	mov rsi, qword ptr [rdx + 8]
	mov qword ptr [rbp - 64], rdx
	mov rdx, qword ptr [rdx + 16]
	mov qword ptr [rbp - 96], rdi
	lea rdi, [rbp - 176]
	mov r14, r8
	mov qword ptr [rbp - 80], rax
	mov qword ptr [rbp - 88], rcx
	shr rbx
	mov qword ptr [rbp - 56], rsi
	mov qword ptr [rbp - 72], rdx
	.byte 0x67,0xe8,0xf0,0x31,0xff,0xff
	mov edi, dword ptr [rbp - 172]
	.byte 0x67,0xe8,0x34,0x33,0xff,0xff
	lea rdi, [rbp - 576]
	mov rsi, r14
	mov rdx, rbx
	lea rcx, [rbp - 176]
	mov dword ptr [rbp - 44], eax
	.byte 0x67,0xe8,0x67,0x33,0xff,0xff
	test eax, eax
	je .L165551
	add r14, rbx
	lea rdi, [rbp - 256]
	lea rcx, [rbp - 176]
	mov rdx, rbx
	mov rsi, r14
	.byte 0x67,0xe8,0x42,0x33,0xff,0xff
	test eax, eax
	je .L165551
	lea rdi, [rbp - 256]
	.byte 0x67,0xe8,0x6d,0xfb,0xff,0xff
	test eax, eax
	jne .L165551
	mov r13d, dword ptr [rbp - 44]
	lea rdi, [rbp - 256]
	lea rsi, [rbp - 176]
	mov edx, r13d
	.byte 0x67,0xe8,0x0a,0x02,0x00,0x00
	mov r14, qword ptr [rbp - 72]
	mov rsi, qword ptr [rbp - 56]
	lea rdi, [rbp - 416]
	mov rdx, r14
	call qword ptr [rip + memcpy_ptr]
	add byte ptr [rbp + r14 - 417], -2
	sub rsp, 8
	lea rax, [rbp - 496]
	lea rbx, [rbp - 336]
	lea rdi, [rbp - 256]
	lea rsi, [rbp - 416]
	mov rdx, r14
	lea rcx, [rbp - 176]
	mov r8d, r13d
	mov r9, rbx
	push rax
	.byte 0x67,0xe8,0x32,0x47,0xff,0xff
	add rsp, 16
	mov ecx, dword ptr [rbp - 176]
	mov rdi, rbx
	mov rsi, r12
	mov rdx, r15
	.byte 0x67,0xe8,0x59,0x02,0x00,0x00
	lea r15, [rip + br_i31_sub]
	lea r13, [rbp - 176]
	mov rdi, rbx
	xor edx, edx
	mov rsi, r13
	call r15
	xor eax, 1
	mov rdi, rbx
	mov rsi, r13
	mov edx, eax
	call r15
	mov r15d, dword ptr [rbp - 44]
	lea rdi, [rbp - 496]
	mov rsi, rbx
	lea rdx, [rbp - 256]
	mov rcx, r13
	mov r8d, r15d
	.byte 0x67,0xe8,0x71,0x48,0xff,0xff
	lea r12, [rip + br_i31_encode]
	lea rdi, [rbp - 656]
	mov rsi, r14
	lea rdx, [rbp - 496]
	call r12
	lea rsi, [rbp - 576]
	mov rdi, rbx
	lea rdx, [rbp - 256]
	mov rcx, r13
	mov r8d, r15d
	.byte 0x67,0xe8,0x39,0x48,0xff,0xff
	lea r13, [rbp - 416]
	mov rsi, r14
	mov rdx, rbx
	mov rdi, r13
	call r12
	mov rax, qword ptr [rbp - 88]
	mov r15, qword ptr [rbp - 80]
	lea rbx, [rbp - 800]
	mov rdi, rbx
	mov rsi, qword ptr [rax + 8]
	mov rdx, r15
	call qword ptr [rip + memcpy_ptr]
	mov rax, qword ptr [rbp - 64]
	mov rdi, rbx
	xor esi, esi
	mov rdx, r15
	mov rcx, r13
	mov r8, r14
	lea r9, [rbp - 656]
	mov eax, dword ptr [rax]
	push rax
	push r14
	mov rax, qword ptr [rbp - 96]
	call qword ptr [rax + 48]
	add rsp, 16
	mov edx, dword ptr [rbp - 176]
	lea rdi, [rbp - 332]
	xor esi, esi
	mov ebx, eax
	mov dword ptr [rbp - 336], edx
	add edx, 31
	shr edx, 3
	and edx, -4
	call qword ptr [rip + memset_ptr]
	shr r15
	lea r14, [rbp - 336]
	lea rsi, [rbp - 799]
	mov rdi, r14
	mov rdx, r15
	.byte 0x67,0xe8,0xdb,0x2f,0xff,0xff
	mov eax, dword ptr [rbp - 176]
	mov rdi, r14
	mov r15, r14
	lea r14, [rip + br_i31_sub]
	lea r12, [rbp - 176]
	xor edx, edx
	mov rsi, r12
	mov dword ptr [rbp - 336], eax
	call r14
	xor eax, 1
	mov rdi, r15
	mov rsi, r12
	mov edx, eax
	call r14
	mov rdi, r15
	lea rsi, [rbp - 576]
	mov edx, 1
	call r14
	mov rdi, r15
	andn ebx, eax, ebx
	.byte 0x67,0xe8,0x65,0xf9,0xff,0xff
	mov r13d, eax
	and r13d, ebx
.L165551:
	mov eax, r13d
	add rsp, 760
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
	.size br_ecdsa_i31_vrfy_raw, . - br_ecdsa_i31_vrfy_raw
.endif

// Converts out of Montgomery form.
.ifndef FROM_C_br_i31_from_monty
	.section .text.br_i31_from_monty,"ax",@progbits
	.globl br_i31_from_monty
	.type br_i31_from_monty,@function
br_i31_from_monty:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov eax, dword ptr [rsi]
	add eax, 31
	shr eax, 5
	je .L165601
	lea rcx, [rax - 1]
	xor r8d, r8d
	jmp .L16559c
	nop dword ptr [rax]
.L165590:
	inc r8
	mov dword ptr [rdi + 4*rax], r10d
	cmp r8, rax
	je .L165601
.L16559c:
	mov r11d, dword ptr [rdi + 4]
	mov r10d, dword ptr [rsi + 4]
	mov r9d, r11d
	imul r9d, edx
	and r9d, 2147483647
	imul r10, r9
	add r10, r11
	shr r10, 31
	cmp eax, 1
	je .L165590
	xor r11d, r11d
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1655d0:
	mov r14d, dword ptr [rsi + 4*r11 + 8]
	mov ebx, dword ptr [rdi + 4*r11 + 8]
	imul r14, r9
	add rbx, r10
	add r14, rbx
	mov r10, r14
	and r14d, 2147483647
	mov dword ptr [rdi + 4*r11 + 4], r14d
	shr r10, 31
	inc r11
	cmp rcx, r11
	jne .L1655d0
	jmp .L165590
.L165601:
	lea r15, [rip + br_i31_sub]
	xor edx, edx
	mov rbx, rdi
	mov r14, rsi
	call r15
	xor eax, 1
	mov rdi, rbx
	mov rsi, r14
	mov edx, eax
	mov rax, r15
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	jmp rax
	int3
	int3
	int3
	.size br_i31_from_monty, . - br_i31_from_monty
.endif

// Turns a hash into a number of the order's length.
.ifndef FROM_C_br_ecdsa_i31_bits2int
	.section .text.br_ecdsa_i31_bits2int,"ax",@progbits
	.globl br_ecdsa_i31_bits2int
	.type br_ecdsa_i31_bits2int,@function
br_ecdsa_i31_bits2int:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov eax, ecx
	mov ebx, ecx
	mov r12, rsi
	mov r15, rdx
	lea edx, [8*rdx]
	xor r13d, r13d
	mov r14, rdi
	add rdi, 4
	shr eax, 5
	mov dword ptr [r14], ebx
	sub ecx, eax
	neg eax
	mov esi, ecx
	lea eax, [rbx + rax + 7]
	neg esi
	shr eax, 3
	and esi, 7
	cmp edx, ecx
	lea edx, [rbx + 31]
	cmova r15, rax
	cmova r13d, esi
	shr edx, 3
	xor esi, esi
	and edx, -4
	call qword ptr [rip + memset_ptr]
	mov rdi, r14
	mov rsi, r12
	mov rdx, r15
	.byte 0x67,0xe8,0x35,0x2e,0xff,0xff
	mov rdi, r14
	mov esi, r13d
	.byte 0x67,0xe8,0x19,0x00,0x00,0x00
	mov dword ptr [r14], ebx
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
	.size br_ecdsa_i31_bits2int, . - br_ecdsa_i31_bits2int
.endif

// Shifts a big number right.
.ifndef FROM_C_br_i31_rshift
	.section .text.br_i31_rshift,"ax",@progbits
	.globl br_i31_rshift
	.type br_i31_rshift,@function
br_i31_rshift:
	mov eax, dword ptr [rdi]
	add eax, 31
	shr eax, 5
	je .L165718
	shrx ecx, dword ptr [rdi + 4], esi
	cmp eax, 1
	je .L165715
	mov edx, 31
	mov r8d, 1
	sub edx, esi
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1656f0:
	mov r9d, dword ptr [rdi + 4*r8 + 4]
	shlx r10d, r9d, edx
	or r10d, ecx
	shrx ecx, r9d, esi
	and r10d, 2147483647
	mov dword ptr [rdi + 4*r8], r10d
	inc r8
	cmp rax, r8
	jne .L1656f0
.L165715:
	mov dword ptr [rdi + 4*rax], ecx
.L165718:
	ret
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size br_i31_rshift, . - br_i31_rshift
.endif

// Sets the RSA signature verify function.
.ifndef FROM_C_br_ssl_engine_set_default_rsavrfy
	.section .text.br_ssl_engine_set_default_rsavrfy,"ax",@progbits
	.globl br_ssl_engine_set_default_rsavrfy
	.type br_ssl_engine_set_default_rsavrfy,@function
br_ssl_engine_set_default_rsavrfy:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	.byte 0x67,0xe8,0x11,0x00,0x00,0x00
	mov qword ptr [rbx + 3600], rax
	add rsp, 8
	pop rbx
	pop rbp
	ret
	int3
	int3
	int3
	.size br_ssl_engine_set_default_rsavrfy, . - br_ssl_engine_set_default_rsavrfy
.endif

// Returns the default RSA verify function.
.ifndef FROM_C_br_rsa_pkcs1_vrfy_get_default
	.section .text.br_rsa_pkcs1_vrfy_get_default,"ax",@progbits
	.globl br_rsa_pkcs1_vrfy_get_default
	.type br_rsa_pkcs1_vrfy_get_default,@function
br_rsa_pkcs1_vrfy_get_default:
	lea rax, [rip + br_rsa_i31_pkcs1_vrfy]
	ret
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size br_rsa_pkcs1_vrfy_get_default, . - br_rsa_pkcs1_vrfy_get_default
.endif

// Verifies an RSA PKCS#1 signature.
.ifndef FROM_C_br_rsa_i31_pkcs1_vrfy
	.section .text.br_rsa_i31_pkcs1_vrfy,"ax",@progbits
	.globl br_rsa_i31_pkcs1_vrfy
	.type br_rsa_i31_pkcs1_vrfy,@function
br_rsa_i31_pkcs1_vrfy:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 536
	mov r15, rsi
	xor r14d, r14d
	cmp rsi, 512
	ja .L1657c8
	lea r13, [rbp - 576]
	mov rsi, rdi
	mov qword ptr [rbp - 48], rdx
	mov rdx, r15
	mov rbx, r9
	mov r12, r8
	mov qword ptr [rbp - 56], rcx
	mov rdi, r13
	call qword ptr [rip + memcpy_ptr]
	mov rdi, r13
	mov rsi, r15
	mov rdx, r12
	.byte 0x67,0xe8,0xba,0x2b,0xff,0xff
	test eax, eax
	je .L1657c8
	mov rdx, qword ptr [rbp - 48]
	mov rcx, qword ptr [rbp - 56]
	lea rdi, [rbp - 576]
	mov rsi, r15
	mov r8, rbx
	.byte 0x67,0xe8,0x1b,0x00,0x00,0x00
	mov r14d, eax
.L1657c8:
	mov eax, r14d
	add rsp, 536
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
	.size br_rsa_i31_pkcs1_vrfy, . - br_rsa_i31_pkcs1_vrfy
.endif

// Checks the signature padding and extracts the hash.
.ifndef FROM_C_br_rsa_pkcs1_sig_unpad
	.section .text.br_rsa_pkcs1_sig_unpad,"ax",@progbits
	.globl br_rsa_pkcs1_sig_unpad
	.type br_rsa_pkcs1_sig_unpad,@function
br_rsa_pkcs1_sig_unpad:
	xor eax, eax
	cmp rsi, 11
	jb .L165803
	mov r9, -65280
	movzx r10d, word ptr [rdi + 8]
	xor r9, qword ptr [rdi]
	xor r10, 65535
	or r10, r9
	je .L165804
.L165803:
	ret
.L165804:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 88
	mov r14, rcx
	mov ebx, 10
	neg r14
.L165820:
	cmp byte ptr [rdi + rbx], -1
	jne .L165831
	inc rbx
	cmp rsi, rbx
	jne .L165820
	mov rbx, rsi
.L165831:
	test rdx, rdx
	je .L165878
	movzx r13d, byte ptr [rdx]
	mov qword ptr [rbp - 48], rdi
	mov r15, rsi
	mov qword ptr [rbp - 120], rdx
	lea rdi, [rbp - 112]
	xor esi, esi
	mov qword ptr [rbp - 64], r8
	mov qword ptr [rbp - 56], rcx
	lea r12, [r13 + 9]
	mov rdx, r12
	call qword ptr [rip + memset_ptr]
	mov rax, qword ptr [rbp - 56]
	mov rdx, r15
	sub rdx, rax
	sub rdx, rbx
	cmp rdx, r12
	jne .L1658a6
	lea rcx, [r13 + 2]
	jmp .L1658bf
.L165878:
	mov rdx, rsi
	lea r9, [rcx + 1]
	sub rdx, rbx
	cmp rdx, r9
	jne .L165937
	cmp byte ptr [rdi + rbx], 0
	mov r15, rsi
	mov qword ptr [rbp - 64], r8
	mov qword ptr [rbp - 56], rcx
	mov qword ptr [rbp - 48], rdi
	jne .L165937
	jmp .L165916
.L1658a6:
	lea rcx, [r13 + 11]
	cmp rdx, rcx
	jne .L165935
	lea rcx, [r13 + 4]
	mov r12, rdx
	mov byte ptr [rbp + rdx - 116], 5
.L1658bf:
	mov rsi, qword ptr [rbp - 120]
	lea edx, [rcx + rax]
	inc r13
	mov byte ptr [rbp - 111], 48
	lea rdi, [rbp - 106]
	add dl, 4
	mov byte ptr [rbp - 110], dl
	mov rdx, r13
	mov byte ptr [rbp - 109], 48
	mov byte ptr [rbp - 108], cl
	mov byte ptr [rbp - 107], 6
	mov r13, rax
	call qword ptr [rip + memcpy_ptr]
	add rbx, qword ptr [rbp - 48]
	lea rdi, [rbp - 112]
	mov rdx, r12
	mov byte ptr [rbp + r12 - 114], 4
	mov byte ptr [rbp + r12 - 113], r13b
	mov rsi, rbx
	call qword ptr [rip + memcmp_ptr]
	test eax, eax
	mov eax, 0
	jne .L165937
.L165916:
	mov rsi, qword ptr [rbp - 48]
	mov rdi, qword ptr [rbp - 64]
	mov rdx, qword ptr [rbp - 56]
	add rsi, r15
	add rsi, r14
	call qword ptr [rip + memcpy_ptr]
	mov eax, 1
	jmp .L165937
.L165935:
	xor eax, eax
.L165937:
	add rsp, 88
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
	.size br_rsa_pkcs1_sig_unpad, . - br_rsa_pkcs1_sig_unpad
.endif

// Initialises the handshake state machine.
.ifndef FROM_C_br_ssl_hs_client_init_main
	.section .text.br_ssl_hs_client_init_main,"ax",@progbits
	.globl br_ssl_hs_client_init_main
	.type br_ssl_hs_client_init_main,@function
br_ssl_hs_client_init_main:
	mov rax, qword ptr [rdi + 8]
	lea rcx, [rax + 4]
	mov qword ptr [rdi + 8], rcx
	lea rcx, [rip + online_crypto_data_349dc05]
	mov dword ptr [rax], 0
	mov qword ptr [rdi + 16], rcx
	ret
	int3
	int3
	.size br_ssl_hs_client_init_main, . - br_ssl_hs_client_init_main
.endif

// Runs the TLS client handshake state machine.
.ifndef FROM_C_br_ssl_hs_client_run
	.section .text.br_ssl_hs_client_run,"ax",@progbits
	.globl br_ssl_hs_client_run
	.type br_ssl_hs_client_run,@function
br_ssl_hs_client_run:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 744
	lea rcx, [rdi - 571]
	lea rdx, [rdi + 848]
	mov rbx, qword ptr [rdi]
	mov r13, qword ptr [rdi + 8]
	mov r12, qword ptr [rdi + 16]
	lea rax, [rdi + 280]
	mov r10, rdi
	lea r15, [rip + jpt_165AA1]
	lea r9, [rip + online_crypto_data_349d920]
	mov qword ptr [rbp - 80], rdi
	mov qword ptr [rbp - 200], rcx
	lea rcx, [rdi - 2112]
	mov qword ptr [rbp - 104], rdx
	lea rdx, [rdi + 1216]
	mov qword ptr [rbp - 96], rax
	mov qword ptr [rbp - 48], rcx
	lea rcx, [rdi - 315]
	mov qword ptr [rbp - 192], rdx
	lea rdx, [rdi - 283]
	mov qword ptr [rbp - 184], rcx
	lea rcx, [rdi - 163]
	mov qword ptr [rbp - 176], rdx
	lea rdx, [rdi - 824]
	mov qword ptr [rbp - 144], rcx
	lea rcx, [rdi + 282]
	mov qword ptr [rbp - 128], rdx
	lea rdx, [rdi + 296]
	mov qword ptr [rbp - 160], rcx
	lea rcx, [rdi - 212]
	mov qword ptr [rbp - 152], rdx
	mov qword ptr [rbp - 168], rcx
	jmp .L165a80
	mov r9d, dword ptr [r14 - 4]
	mov r8d, dword ptr [r14 - 8]
	mov esi, dword ptr [r14 - 16]
	mov edx, dword ptr [r14 - 12]
	mov rcx, qword ptr [r10 + 1368]
	mov rdi, qword ptr [rbp - 48]
	add r14, -16
	mov rbx, r10
	vzeroupper
	.byte 0x67,0xe8,0xe3,0x81,0xff,0xff
.L165a6d:
	mov r10, rbx
	lea r9, [rip + online_crypto_data_349d920]
	mov rbx, r14
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L165a80:
	movzx eax, byte ptr [r12]
	inc r12
	mov r14, rbx
	cmp al, 87
	ja .L165b80
.L165a93:
	lea rbx, [r14 - 4]
.L165a97:
	movzx eax, al
	movsxd rax, dword ptr [r15 + 4*rax]
	add rax, r15
	jmp rax
	mov qword ptr [rbp - 88], r13
	movzx r13d, word ptr [r10 + 1312]
	mov qword ptr [rbp - 64], rbx
	mov qword ptr [rbp - 72], r14
	mov qword ptr [rbp - 56], r12
	test r13, r13
	je .L165bd7
	mov rax, qword ptr [rbp - 64]
	mov rcx, qword ptr [rbp - 80]
	xor r15d, r15d
	mov r14d, dword ptr [rax]
	mov rbx, qword ptr [rcx + 1304]
	jmp .L165aec
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L165ae0:
	inc r15
	cmp r13, r15
	je .L165bd7
.L165aec:
	mov r12, qword ptr [rbx + 8*r15]
	mov rdi, r12
	vzeroupper
	call qword ptr [rip + strlen_ptr]
	cmp rax, r14
	jne .L165ae0
	mov rdi, qword ptr [rbp - 96]
	mov rsi, r12
	mov rdx, r14
	call qword ptr [rip + memcmp_ptr]
	test eax, eax
	jne .L165ae0
	mov rbx, qword ptr [rbp - 64]
	mov r12, qword ptr [rbp - 56]
	mov r10, qword ptr [rbp - 80]
	mov r13, qword ptr [rbp - 88]
	mov r14, qword ptr [rbp - 72]
	lea r9, [rip + online_crypto_data_349d920]
	mov dword ptr [rbx], r15d
	lea r15, [rip + jpt_165AA1]
	movzx eax, byte ptr [r12]
	inc r12
	cmp al, 88
	jb .L165a97
	jmp .L165b80
	movzx ebx, word ptr [r10 + 1312]
	test rbx, rbx
	jne .L167258
	mov dword ptr [r14], 0
	add r14, 4
	movzx eax, byte ptr [r12]
	inc r12
	cmp al, 88
	jb .L165a93
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L165b80:
	movzx eax, al
	lea rcx, [rip + online_crypto_data_349e5d0]
	movzx eax, word ptr [rcx + 2*rax - 176]
	xor ecx, ecx
	add rax, r9
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L165ba0:
	mov edx, ecx
	movzx ecx, byte ptr [rax]
	inc rax
	shl edx, 7
	mov esi, ecx
	and ecx, 127
	or ecx, edx
	test sil, sil
	js .L165ba0
	mov edx, ecx
	sub r12d, r9d
	shl ecx, 16
	mov rbx, r14
	add ecx, r12d
	mov r12, rax
	mov dword ptr [r13 + 4*rdx], ecx
	lea r13, [r13 + 4*rdx + 4]
	jmp .L165a80
.L165bd7:
	mov rax, qword ptr [rbp - 64]
	mov rbx, qword ptr [rbp - 72]
	mov r10, qword ptr [rbp - 80]
	mov r13, qword ptr [rbp - 88]
	mov dword ptr [rax], 4294967295
.L165bed:
	mov r12, qword ptr [rbp - 56]
	lea r15, [rip + jpt_165AA1]
	lea r9, [rip + online_crypto_data_349d920]
	jmp .L165a80
	movzx eax, byte ptr [rbx]
	mov byte ptr [rbp - 768], al
	cmp qword ptr [r10 + 824], 0
	je .L166d0b
	cmp byte ptr [r10 - 2012], 22
	jne .L165c5a
	mov rdi, qword ptr [rbp - 104]
	lea rsi, [rbp - 768]
	mov edx, 1
	mov qword ptr [rbp - 64], rbx
	mov rbx, r10
	vzeroupper
	.byte 0x67,0xe8,0x6b,0x18,0x00,0x00
	mov r10, rbx
	mov rbx, qword ptr [rbp - 64]
	movzx eax, byte ptr [rbp - 768]
	lea r9, [rip + online_crypto_data_349d920]
.L165c5a:
	mov rcx, qword ptr [r10 + 800]
	lea rdx, [rcx + 1]
	mov qword ptr [r10 + 800], rdx
	mov byte ptr [rcx], al
	dec qword ptr [r10 + 824]
	mov eax, 4294967295
	jmp .L166d0d
	mov rdi, qword ptr [r10 + 1264]
	mov esi, dword ptr [rbx]
	mov r14, rbx
	mov rbx, r10
	mov rax, qword ptr [rdi]
	vzeroupper
	call qword ptr [rax + 16]
	jmp .L166b1a
	mov rax, qword ptr [r10 + 816]
	test rax, rax
	je .L166b3a
	mov rcx, qword ptr [r10 + 792]
	lea rdx, [rcx + 1]
	mov qword ptr [r10 + 792], rdx
	movzx ecx, byte ptr [rcx]
	mov byte ptr [rbp - 768], cl
	cmp byte ptr [r10 - 2013], 22
	jne .L165d05
	mov rdi, qword ptr [rbp - 104]
	lea rsi, [rbp - 768]
	mov edx, 1
	mov rbx, r10
	vzeroupper
	.byte 0x67,0xe8,0xc3,0x17,0x00,0x00
	movzx ecx, byte ptr [rbp - 768]
	mov rax, qword ptr [rbx + 816]
	mov r10, rbx
	lea r9, [rip + online_crypto_data_349d920]
.L165d05:
	movzx ecx, cl
	dec rax
	mov dword ptr [r14], ecx
	add r14, 4
	mov qword ptr [r10 + 816], rax
	mov rbx, r14
	jmp .L165a80
	mov r9d, dword ptr [r14 - 4]
	mov r8d, dword ptr [r14 - 8]
	mov esi, dword ptr [r14 - 16]
	mov edx, dword ptr [r14 - 12]
	mov rcx, qword ptr [r10 + 1368]
	mov rdi, qword ptr [rbp - 48]
	add r14, -16
	mov rbx, r10
	vzeroupper
	.byte 0x67,0xe8,0x14,0x7e,0xff,0xff
	jmp .L165a6d
	mov rdi, qword ptr [r10 + 1264]
	xor esi, esi
	mov qword ptr [rbp - 72], r14
	mov r14, r10
	xor ebx, ebx
	mov rax, qword ptr [rdi]
	vzeroupper
	call qword ptr [rax + 48]
	cmp byte ptr [rax], 2
	jne .L165d74
	mov ebx, dword ptr [rax + 8]
.L165d74:
	mov dword ptr [r14 + 1512], ebx
	mov rbx, qword ptr [rbp - 72]
	mov r10, r14
	lea r9, [rip + online_crypto_data_349d920]
	jmp .L165a80
	mov rdi, qword ptr [r10 + 1264]
	mov rbx, r10
	mov rax, qword ptr [rdi]
	vzeroupper
	call qword ptr [rax + 40]
	mov r10, rbx
	lea r9, [rip + online_crypto_data_349d920]
	jmp .L166f39
	mov rdi, qword ptr [r10 + 1264]
	jmp .L1663c5
	mov edi, dword ptr [r14 - 12]
	mov rax, qword ptr [rbp - 48]
	mov esi, dword ptr [r14 - 8]
	mov edx, dword ptr [r14 - 4]
	add r14, -12
	mov rbx, r10
	add rsi, rax
	add rdi, rax
	vzeroupper
	call qword ptr [rip + memcpy_ptr]
	jmp .L165a6d
	mov esi, dword ptr [r14 - 8]
	add rsi, qword ptr [rbp - 48]
	mov edx, dword ptr [r14 - 4]
	mov rdi, qword ptr [rbp - 128]
	add r14, -8
	mov rbx, r10
	vzeroupper
	.byte 0x67,0xe8,0x79,0x81,0xff,0xff
	jmp .L165a6d
	mov rdi, qword ptr [r10 + 1264]
	jmp .L166642
	mov eax, dword ptr [r14 - 4]
	jmp .L166f39
	mov rdi, qword ptr [r10 + 1264]
	mov r15d, dword ptr [rbx]
	xor esi, esi
	mov qword ptr [rbp - 72], r14
	mov rax, qword ptr [rdi]
	vzeroupper
	call qword ptr [rax + 48]
	mov r14, qword ptr [rax + 16]
	mov esi, 60
	test r14, r14
	je .L16729c
	add rax, 8
	mov rcx, qword ptr [rbp - 80]
	add r14, -51
	mov rdx, qword ptr [rax]
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L165e60:
	cmp byte ptr [rdx], 0
	jne .L166bce
	inc rdx
	dec r14
	cmp r14, -51
	jne .L165e60
	jmp .L16729c
	mov rdi, qword ptr [r10 + 1264]
	mov r14d, dword ptr [rbx]
	xor esi, esi
	mov qword ptr [rbp - 64], rbx
	mov rbx, r10
	mov rax, qword ptr [rdi]
	vzeroupper
	call qword ptr [rax + 48]
	mov rdx, qword ptr [rax + 24]
	mov qword ptr [rbp - 288], rdx
	cmp rdx, 133
	ja .L1672e1
	mov rsi, qword ptr [rax + 16]
	lea rdi, [rbp - 768]
	call qword ptr [rip + memcpy_ptr]
	mov rdi, qword ptr [rbx + 1520]
	lea rdx, [rbp - 288]
	lea rsi, [rbp - 768]
	mov rax, qword ptr [rdi]
	call qword ptr [rax + 56]
	test eax, eax
	je .L1672e1
	mov rcx, qword ptr [rbp - 288]
	mov rdi, qword ptr [rbp - 48]
	lea rdx, [rbp - 768]
	mov esi, r14d
	.byte 0x67,0xe8,0x93,0x75,0xff,0xff
	mov r10, rbx
	mov rbx, qword ptr [rbp - 64]
	lea r9, [rip + online_crypto_data_349d920]
	jmp .L165a80
	mov eax, dword ptr [rbx]
	mov rcx, qword ptr [rbp - 48]
	mov eax, dword ptr [rcx + rax]
	jmp .L166d0d
	cmp qword ptr [r10 + 816], 0
	mov ecx, 1
	jne .L165f4e
	mov rdi, qword ptr [rbp - 48]
	mov rbx, r10
	vzeroupper
	.byte 0x67,0xe8,0x83,0x69,0xff,0xff
	xor ecx, ecx
	test eax, eax
	mov r10, rbx
	lea r9, [rip + online_crypto_data_349d920]
	sete cl
.L165f4e:
	mov dword ptr [r14], ecx
	jmp .L166f3c
	xor eax, eax
	cmp rax, qword ptr [r10 + 824]
	sbb eax, eax
	jmp .L166f39
	cmp dword ptr [r14 - 8], 0
	mov eax, dword ptr [r14 - 4]
	mov qword ptr [rbp - 64], rbx
	mov qword ptr [rbp - 56], r12
	mov qword ptr [rbp - 88], r13
	mov dword ptr [rbp - 136], eax
	je .L166d17
	movzx r12d, byte ptr [r10 - 164]
	movzx r13d, byte ptr [r10 - 30]
	mov rdx, qword ptr [rbp - 144]
	jmp .L166d3b
	mov r8d, dword ptr [r14 - 4]
	mov esi, dword ptr [r14 - 12]
	mov edx, dword ptr [r14 - 8]
	mov rcx, qword ptr [r10 + 1360]
	mov rdi, qword ptr [rbp - 48]
	add r14, -12
	mov rbx, r10
	vzeroupper
	.byte 0x67,0xe8,0xf9,0x77,0xff,0xff
	jmp .L165a6d
	mov eax, dword ptr [r14 - 8]
	xor ecx, ecx
	cmp eax, dword ptr [r14 - 4]
	setg cl
	jmp .L166447
	xor eax, eax
	cmp rax, qword ptr [r10 + 1496]
	sbb eax, eax
	jmp .L166f39
	mov eax, dword ptr [r14 - 8]
	xor ecx, ecx
	cmp eax, dword ptr [r14 - 4]
	setne cl
	jmp .L166447
	movzx esi, byte ptr [r10 + 1529]
	mov qword ptr [rbp - 72], r14
	test esi, esi
	je .L166ea2
	mov r14, qword ptr [rbp - 96]
	mov rdi, qword ptr [rbp - 104]
	mov rdx, r14
	vzeroupper
	.byte 0x67,0xe8,0xd8,0x15,0x00,0x00
	mov rdx, rax
	jmp .L166ed8
	mov rdi, qword ptr [r10 + 1264]
	lea rsi, [rbp - 768]
	mov rbx, r10
	mov rax, qword ptr [rdi]
	vzeroupper
	call qword ptr [rax + 48]
	test rax, rax
	je .L166f1c
	movzx eax, byte ptr [rax]
	or eax, dword ptr [rbp - 768]
	jmp .L166f1e
	xor eax, eax
	cmp rax, qword ptr [r10 + 1488]
	sbb eax, eax
	jmp .L166f39
	mov rdi, qword ptr [rbp - 104]
	mov rbx, r10
	vzeroupper
	.byte 0x67,0xe8,0x0f,0x13,0x00,0x00
	jmp .L165a6d
	mov eax, dword ptr [r14 - 8]
	xor ecx, ecx
	cmp eax, dword ptr [r14 - 4]
	setl cl
	jmp .L166447
	mov eax, dword ptr [rbx]
	mov rcx, qword ptr [rbp - 48]
	movzx eax, byte ptr [rcx + rax]
	jmp .L166d0d
	mov rax, r14
	mov r14, qword ptr [r10 + 824]
	mov rbx, rax
	test r14, r14
	je .L165a80
	mov r15d, dword ptr [rax - 4]
	mov ebx, dword ptr [rax - 8]
	mov qword ptr [rbp - 72], rax
	mov rax, qword ptr [rbp - 48]
	mov rdi, qword ptr [r10 + 800]
	mov qword ptr [rbp - 56], r12
	mov r12, r10
	cmp r14, r15
	lea rsi, [rax + rbx]
	cmovae r14, r15
	mov rdx, r14
	vzeroupper
	call qword ptr [rip + memcpy_ptr]
	cmp byte ptr [r12 - 2012], 22
	jne .L166111
	mov rsi, qword ptr [r12 + 800]
	mov rdi, qword ptr [rbp - 104]
	mov rdx, r14
	.byte 0x67,0xe8,0x9f,0x13,0x00,0x00
.L166111:
	mov rax, qword ptr [rbp - 72]
	add ebx, r14d
	sub r15d, r14d
	mov dword ptr [rax - 8], ebx
	mov dword ptr [rax - 4], r15d
	add qword ptr [r12 + 800], r14
	sub qword ptr [r12 + 824], r14
	jmp .L166878
	mov r8d, dword ptr [r14 - 4]
	mov esi, dword ptr [r14 - 12]
	mov edx, dword ptr [r14 - 8]
	mov rcx, qword ptr [r10 + 1360]
	mov rdi, qword ptr [rbp - 48]
	add r14, -12
	mov rbx, r10
	vzeroupper
	.byte 0x67,0xe8,0x52,0x77,0xff,0xff
	jmp .L165a6d
	mov eax, dword ptr [rbx]
	xor ecx, ecx
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L166170:
	mov edx, ecx
	movzx ecx, byte ptr [r12]
	inc r12
	shl edx, 7
	mov esi, ecx
	and ecx, 127
	or ecx, edx
	test sil, sil
	js .L166170
	mov ecx, ecx
	mov rdx, r13
	shl rcx, 2
	sub rdx, rcx
	mov dword ptr [rdx - 8], eax
	jmp .L165a80
	movzx ecx, byte ptr [r14 - 4]
	shl dword ptr [r14 - 8], cl
	jmp .L165a80
	mov eax, dword ptr [r14 - 4]
	add dword ptr [r14 - 8], eax
	jmp .L165a80
	mov rax, qword ptr [r10 + 1280]
	test rax, rax
	je .L166b3a
	mov rcx, qword ptr [r10 + 1272]
	dec rax
	mov rdx, qword ptr [rcx]
	mov qword ptr [r10 + 1288], rdx
	mov rdx, qword ptr [rcx + 8]
	add rcx, 16
	mov qword ptr [r10 + 1296], rdx
	mov qword ptr [r10 + 1272], rcx
	mov qword ptr [r10 + 1280], rax
	mov dword ptr [r14], edx
	jmp .L166f3c
	mov eax, dword ptr [r14 - 4]
	and dword ptr [r14 - 8], eax
	jmp .L165a80
	mov eax, dword ptr [r14 - 8]
	mov ecx, dword ptr [r14 - 4]
	mov rdx, qword ptr [rbp - 48]
	add r14, -8
	mov rbx, r14
	mov dword ptr [rdx + rcx], eax
	jmp .L165a80
	movzx eax, byte ptr [r12]
	inc r12
	mov edx, eax
	mov ecx, eax
	and eax, 127
	and edx, 64
	add edx, edx
	sub eax, edx
	test cl, cl
	jns .L166f39
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L166250:
	movzx ecx, byte ptr [r12]
	shl eax, 7
	inc r12
	mov edx, ecx
	and ecx, 127
	or eax, ecx
	test dl, dl
	js .L166250
	jmp .L166f39
	mov eax, dword ptr [r14 - 8]
	jmp .L166f39
	vmovq xmm0, qword ptr [r14 - 8]
	mov rbx, r14
	vpshufd xmm0, xmm0, 225
	vmovq qword ptr [r14 - 8], xmm0
	jmp .L165a80
	mov eax, dword ptr [r14 - 8]
	xor ecx, ecx
	cmp eax, dword ptr [r14 - 4]
	sete cl
	jmp .L166447
	xor eax, eax
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1662b0:
	mov ecx, eax
	movzx eax, byte ptr [r12]
	inc r12
	shl ecx, 7
	mov edx, eax
	and eax, 127
	or eax, ecx
	test dl, dl
	js .L1662b0
	mov eax, eax
	mov rcx, r13
	shl rax, 2
	sub rcx, rax
	mov eax, dword ptr [rcx - 8]
	jmp .L166f39
	movzx eax, byte ptr [r12]
	inc r12
	mov edx, eax
	mov ecx, eax
	and eax, 127
	and edx, 64
	add edx, edx
	sub eax, edx
	test cl, cl
	jns .L166316
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L166300:
	movzx ecx, byte ptr [r12]
	shl eax, 7
	inc r12
	mov edx, ecx
	and ecx, 127
	or eax, ecx
	test dl, dl
	js .L166300
.L166316:
	cmp dword ptr [rbx], 0
	jne .L165a80
	jmp .L16648f
	mov r12d, dword ptr [r13 - 4]
	add r13, -4
	mov eax, r12d
	shr eax, 16
	shl eax, 2
	sub r13, rax
	and r12, 65535
	je .L1672f7
	add r12, r9
	mov rbx, r14
	jmp .L165a80
	mov eax, dword ptr [rbx]
	lea rcx, [rip + online_crypto_data_349e6e0]
	movzx eax, byte ptr [rax + rcx]
	jmp .L166d0d
	mov eax, dword ptr [r14 - 8]
	xor ecx, ecx
	cmp eax, dword ptr [r14 - 4]
	setge cl
	jmp .L166447
	xor eax, eax
	cmp dword ptr [r14 - 8], 0
	mov r9d, dword ptr [r14 - 4]
	mov ecx, dword ptr [r14 - 12]
	mov esi, dword ptr [r14 - 20]
	mov edx, dword ptr [r14 - 16]
	mov rdi, qword ptr [rbp - 48]
	lea r14, [r14 - 20]
	mov rbx, r10
	sete al
	shl eax, 5
	mov r8, qword ptr [r10 + rax + 1352]
	vzeroupper
	.byte 0x67,0xe8,0x63,0x71,0xff,0xff
	jmp .L166b1a
	mov rdi, qword ptr [r10 + 1520]
	mov rbx, r14
	test rdi, rdi
	je .L165a80
.L1663c5:
	mov rax, qword ptr [rdi]
	mov rbx, r10
	vzeroupper
	call qword ptr [rax + 32]
	jmp .L165a6d
	movzx eax, byte ptr [r12]
	mov edx, eax
	mov ecx, eax
	and eax, 127
	and edx, 64
	add edx, edx
	sub eax, edx
	test cl, cl
	jns .L166407
	nop dword ptr [rax]
.L1663f0:
	movzx ecx, byte ptr [r12 + 1]
	shl eax, 7
	inc r12
	mov edx, ecx
	and ecx, 127
	or eax, ecx
	test dl, dl
	js .L1663f0
.L166407:
	cdqe
	mov rbx, r14
	lea r12, [r12 + rax + 1]
	jmp .L165a80
	mov rdi, qword ptr [r10 + 1520]
	mov rbx, r14
	test rdi, rdi
	je .L165a80
	mov rax, qword ptr [rdi]
	mov rbx, r10
	vzeroupper
	call qword ptr [rax + 40]
	jmp .L165a6d
	mov eax, dword ptr [r14 - 8]
	xor ecx, ecx
	cmp eax, dword ptr [r14 - 4]
	setle cl
.L166447:
	neg ecx
	mov dword ptr [r14 - 8], ecx
	jmp .L165a80
	movzx eax, byte ptr [r12]
	inc r12
	mov edx, eax
	mov ecx, eax
	and eax, 127
	and edx, 64
	add edx, edx
	sub eax, edx
	test cl, cl
	jns .L166486
	.byte 0x0f,0x1f,0x40,0x00
.L166470:
	movzx ecx, byte ptr [r12]
	shl eax, 7
	inc r12
	mov edx, ecx
	and ecx, 127
	or eax, ecx
	test dl, dl
	js .L166470
.L166486:
	cmp dword ptr [rbx], 0
	je .L165a80
.L16648f:
	cdqe
	add r12, rax
	jmp .L165a80
	movzx ecx, byte ptr [r14 - 4]
	sar dword ptr [r14 - 8], cl
	jmp .L165a80
	mov eax, dword ptr [r14 - 4]
	sub dword ptr [r14 - 8], eax
	jmp .L165a80
	mov eax, dword ptr [r14 - 8]
	imul eax, dword ptr [r14 - 4]
	mov dword ptr [r14 - 8], eax
	jmp .L165a80
	mov eax, dword ptr [rbx]
	mov rcx, qword ptr [r10 + 1304]
	mov qword ptr [rbp - 72], r14
	mov qword ptr [rbp - 64], rbx
	mov rbx, r10
	mov r14, qword ptr [rcx + 8*rax]
	mov rdi, r14
	vzeroupper
	call qword ptr [rip + strlen_ptr]
	mov rdi, qword ptr [rbp - 96]
	mov rsi, r14
	mov rdx, rax
	mov qword ptr [rbp - 56], r12
	mov r12, rax
	call qword ptr [rip + memcpy_ptr]
	mov rax, qword ptr [rbp - 64]
	mov r10, rbx
	mov rbx, qword ptr [rbp - 72]
	lea r9, [rip + online_crypto_data_349d920]
	mov dword ptr [rax], r12d
	mov r12, qword ptr [rbp - 56]
	jmp .L165a80
	mov qword ptr [r10 + 816], 0
	mov rbx, r14
	jmp .L165a80
	mov rax, qword ptr [r10 + 1480]
	test rax, rax
	je .L166f37
	mov eax, dword ptr [rax]
	jmp .L166f39
	mov eax, dword ptr [rbx]
	mov rcx, qword ptr [rbp - 48]
	movzx eax, word ptr [rcx + rax]
	jmp .L166d0d
	xor eax, eax
	cmp dword ptr [r14 - 8], 0
	mov r9d, dword ptr [r14 - 4]
	mov ecx, dword ptr [r14 - 12]
	mov esi, dword ptr [r14 - 20]
	mov edx, dword ptr [r14 - 16]
	mov rdi, qword ptr [rbp - 48]
	lea r14, [r14 - 20]
	mov rbx, r10
	sete al
	shl eax, 5
	mov r8, qword ptr [r10 + rax + 1344]
	vzeroupper
	.byte 0x67,0xe8,0xcf,0x70,0xff,0xff
	jmp .L166b1a
	mov rdi, qword ptr [r10 + 1520]
	test rdi, rdi
	je .L165a80
	mov esi, dword ptr [rbx]
	mov rax, qword ptr [rdi]
	mov r14, rbx
	mov rbx, r10
	vzeroupper
	call qword ptr [rax + 16]
	jmp .L166b1a
	mov rdi, qword ptr [r10 + 1520]
	test rdi, rdi
	je .L166f48
	mov edx, dword ptr [rbx]
	mov rax, qword ptr [rdi]
	mov rsi, qword ptr [rbp - 48]
	lea rcx, [rbp - 768]
	mov r14, rbx
	mov rbx, r10
	vzeroupper
	call qword ptr [rax + 48]
	movzx eax, byte ptr [rbp - 768]
	mov r10, rbx
	mov rbx, r14
	lea r9, [rip + online_crypto_data_349d920]
	mov byte ptr [r10 + 1528], al
	movzx eax, byte ptr [rbp - 764]
	mov byte ptr [r10 + 1529], al
	mov rax, qword ptr [rbp - 760]
	mov qword ptr [r10 + 1272], rax
	mov rax, qword ptr [rbp - 752]
	mov qword ptr [r10 + 1280], rax
	jmp .L165a80
	mov rdi, qword ptr [r10 + 1520]
	test rdi, rdi
	je .L165a80
.L166642:
	mov edx, dword ptr [rbx]
	mov rax, qword ptr [rdi]
	mov rsi, qword ptr [rbp - 96]
	mov r14, rbx
	mov rbx, r10
	vzeroupper
	call qword ptr [rax + 24]
	jmp .L166b1a
	xor eax, eax
	cmp rax, qword ptr [r10 + 816]
	sbb eax, eax
	jmp .L166f39
	mov rdi, qword ptr [r10 + 1520]
	mov rbx, r14
	test rdi, rdi
	je .L165a80
	mov rax, qword ptr [rdi]
	mov rbx, r10
	vzeroupper
	call qword ptr [rax + 8]
	jmp .L165a6d
	mov qword ptr [rbp - 56], r12
	mov r12d, dword ptr [r14 - 4]
	mov eax, dword ptr [r14 - 8]
	mov rdi, qword ptr [rbp - 48]
	mov rbx, r10
	mov r15, r14
	mov esi, r12d
	mov dword ptr [rbp - 64], eax
	vzeroupper
	.byte 0x67,0xe8,0xab,0x6d,0xff,0xff
	lea rcx, [rbp - 768]
	mov r14, rax
	mov qword ptr [rbp - 288], rcx
	cmp word ptr [rbx - 216], 771
	jb .L166b46
	mov rdi, qword ptr [rbp - 104]
	lea rdx, [rbp - 768]
	mov esi, r12d
	.byte 0x67,0xe8,0x17,0x0f,0x00,0x00
	jmp .L166b78
	mov rax, qword ptr [r10 + 1296]
	mov rsi, qword ptr [r10 + 1288]
	mov rdi, qword ptr [rbp - 96]
	mov rbx, r14
	mov r14d, 512
	cmp rax, 512
	cmovb r14, rax
	mov rdx, r14
	vzeroupper
	call qword ptr [rip + memcpy_ptr]
	mov r10, qword ptr [rbp - 80]
	lea r9, [rip + online_crypto_data_349d920]
	add qword ptr [r10 + 1288], r14
	sub qword ptr [r10 + 1296], r14
	mov dword ptr [rbx], r14d
	add rbx, 4
	jmp .L165a80
	mov esi, dword ptr [r14 - 8]
	mov edx, dword ptr [r14 - 4]
	mov rdi, qword ptr [rbp - 48]
	add r14, -8
	mov rbx, r10
	vzeroupper
	.byte 0x67,0xe8,0x40,0x72,0xff,0xff
	jmp .L165a6d
	mov rax, qword ptr [r10 + 1280]
	test rax, rax
	je .L166f60
	mov rcx, qword ptr [r10 + 1272]
	cmp rax, 5
	jae .L16701e
	xor edx, edx
	xor edi, edi
	jmp .L1671ce
	mov edi, dword ptr [r14 - 8]
	add rdi, qword ptr [rbp - 48]
	mov edx, dword ptr [r14 - 4]
	xor esi, esi
	add r14, -8
	mov rbx, r10
	vzeroupper
	call qword ptr [rip + memset_ptr]
	jmp .L165a6d
	mov eax, dword ptr [r14 - 4]
	movzx ecx, byte ptr [r14 - 8]
	mov rdx, qword ptr [rbp - 48]
	add r14, -8
	mov rbx, r14
	mov byte ptr [rdx + rax], cl
	jmp .L165a80
	neg dword ptr [rbx]
	mov rbx, r14
	jmp .L165a80
	mov rdi, qword ptr [rbp - 48]
	mov rbx, r10
	vzeroupper
	.byte 0x67,0xe8,0x98,0x61,0xff,0xff
	jmp .L165a6d
	mov rax, r14
	mov r14, qword ptr [r10 + 816]
	mov rbx, rax
	test r14, r14
	je .L165a80
	mov r15d, dword ptr [rax - 4]
	mov ebx, dword ptr [rax - 8]
	mov qword ptr [rbp - 72], rax
	mov rax, qword ptr [rbp - 48]
	mov rsi, qword ptr [r10 + 792]
	mov qword ptr [rbp - 56], r12
	mov r12, r10
	cmp r14, r15
	lea rdi, [rax + rbx]
	cmovae r14, r15
	mov rdx, r14
	vzeroupper
	call qword ptr [rip + memcpy_ptr]
	cmp byte ptr [r12 - 2013], 22
	jne .L166857
	mov rsi, qword ptr [r12 + 792]
	mov rdi, qword ptr [rbp - 104]
	mov rdx, r14
	.byte 0x67,0xe8,0x59,0x0c,0x00,0x00
.L166857:
	mov rax, qword ptr [rbp - 72]
	add ebx, r14d
	sub r15d, r14d
	mov dword ptr [rax - 8], ebx
	mov dword ptr [rax - 4], r15d
	add qword ptr [r12 + 792], r14
	sub qword ptr [r12 + 816], r14
.L166878:
	mov rbx, rax
	mov r10, r12
	jmp .L165bed
	not dword ptr [rbx]
	mov rbx, r14
	jmp .L165a80
	mov eax, dword ptr [r14 - 4]
	or dword ptr [r14 - 8], eax
	jmp .L165a80
	vpxor xmm0, xmm0, xmm0
	vpcmpeqq ymm0, ymm0, ymmword ptr [r10 + 1232]
	xor eax, eax
	cmp qword ptr [r10 + 1224], 0
	setne al
	lea edx, [4*rax]
	vmovmskpd esi, ymm0
	xor esi, 15
	mov edi, esi
	mov r8d, esi
	mov ecx, esi
	and esi, 1
	and dil, 4
	and r8b, 2
	add eax, esi
	lea edx, [rdx + 8*rsi]
	shr cl, 3
	shr r8b
	shr dil, 2
	movzx ecx, cl
	movzx esi, r8b
	movzx r8d, dil
	mov edi, r8d
	add eax, esi
	shl esi, 4
	add r8d, ecx
	shl ecx, 6
	or esi, edx
	shl edi, 5
	add r8d, eax
	or edi, esi
	or ecx, edi
	mov dword ptr [r14], ecx
	mov dword ptr [r14 + 4], r8d
	add r14, 8
	mov rbx, r14
	jmp .L165a80
	mov edi, dword ptr [r14 - 12]
	mov rax, qword ptr [rbp - 48]
	mov esi, dword ptr [r14 - 8]
	mov edx, dword ptr [r14 - 4]
	mov rbx, r10
	add rsi, rax
	add rdi, rax
	vzeroupper
	call qword ptr [rip + memcmp_ptr]
	cmp eax, 1
	mov r10, rbx
	lea rbx, [r14 - 8]
	lea r9, [rip + online_crypto_data_349d920]
	sbb eax, eax
	mov dword ptr [r14 - 12], eax
	jmp .L165a80
	mov eax, dword ptr [r14 - 8]
	mov rdi, qword ptr [r10 + 1264]
	mov qword ptr [rbp - 88], r13
	movsxd r13, dword ptr [r14 - 12]
	xor esi, esi
	mov qword ptr [rbp - 56], r12
	mov qword ptr [rbp - 72], r14
	mov rbx, r10
	mov dword ptr [rbp - 112], eax
	mov eax, dword ptr [r14 - 4]
	mov qword ptr [rbp - 64], rax
	mov rax, qword ptr [rdi]
	vzeroupper
	call qword ptr [rax + 48]
	lea r12, [rbp - 768]
	mov r14, rax
	mov rdi, r12
	.byte 0x67,0xe8,0x80,0x09,0x00,0x00
	mov rax, qword ptr [rbp - 192]
	mov rdi, r12
	vmovups ymm0, ymmword ptr [rax]
	vmovdqu ymm1, ymmword ptr [rax + 16]
	lea rax, [rbp - 400]
	vmovdqu ymmword ptr [rax + 16], ymm1
	vmovups ymmword ptr [rax], ymm0
	vzeroupper
	.byte 0x67,0xe8,0xc4,0x09,0x00,0x00
	lea r15, [rip + br_multihash_update]
	mov rsi, qword ptr [rbp - 184]
	mov edx, 32
	mov rdi, r12
	call r15
	mov rsi, qword ptr [rbp - 176]
	mov edx, 32
	mov rdi, r12
	call r15
	vmovd xmm0, dword ptr [rip + online_crypto_int_aedd94]
	lea rsi, [rbp - 120]
	mov edx, 4
	mov rdi, r12
	vpinsrb xmm0, xmm0, byte ptr [rbx - 164], 2
	vpinsrb xmm0, xmm0, byte ptr [rbx - 30], 3
	vmovd dword ptr [rbp - 120], xmm0
	call r15
	movzx edx, byte ptr [rbx - 30]
	mov rsi, qword ptr [rbp - 144]
	mov rdi, r12
	call r15
	lea rdi, [rbp - 768]
	lea rdx, [rbp - 288]
	test r13, r13
	je .L166f67
	mov esi, r13d
	.byte 0x67,0xe8,0xab,0x0b,0x00,0x00
	test rax, rax
	je .L16702d
	cmp dword ptr [rbp - 112], 0
	mov r10, qword ptr [rbp - 80]
	mov r12, rax
	lea r15, [rip + jpt_165AA1]
	je .L1671f7
	lea rax, [rip + online_crypto_pointer_a3ad70]
	mov rdx, qword ptr [rax + 8*r13 - 16]
	mov r13, qword ptr [rbp - 88]
	jmp .L166fce
	movzx eax, word ptr [r14 - 8]
	mov ecx, dword ptr [r14 - 4]
	mov rdx, qword ptr [rbp - 48]
	add r14, -8
	mov rbx, r14
	mov word ptr [rdx + rcx], ax
	jmp .L165a80
	mov edi, dword ptr [rbx]
	add rdi, qword ptr [rbp - 48]
	mov qword ptr [rbp - 64], rbx
	mov rbx, r10
	vzeroupper
	call qword ptr [rip + strlen_ptr]
	mov rcx, qword ptr [rbp - 64]
	mov r10, rbx
	lea r9, [rip + online_crypto_data_349d920]
	mov rbx, r14
	mov dword ptr [rcx], eax
	jmp .L165a80
	mov esi, dword ptr [r14 - 8]
	mov edx, dword ptr [r14 - 4]
	mov rdi, qword ptr [rbp - 48]
	add r14, -8
	mov rbx, r10
	vzeroupper
	.byte 0x67,0xe8,0x8e,0x6f,0xff,0xff
	jmp .L165a6d
	xor esi, esi
	cmp dword ptr [rbx], 0
	mov rdi, qword ptr [r10 + 1264]
	mov r14, rbx
	mov rbx, r10
	mov rax, qword ptr [rdi]
	cmovne rsi, qword ptr [rbp - 200]
	vzeroupper
	call qword ptr [rax + 8]
.L166b1a:
	mov r10, rbx
	mov rbx, r14
	lea r9, [rip + online_crypto_data_349d920]
	jmp .L165a80
	movzx ecx, byte ptr [r14 - 4]
	shr dword ptr [r14 - 8], cl
	jmp .L165a80
.L166b3a:
	mov dword ptr [r14], 4294967295
	jmp .L166f3c
.L166b46:
	mov r12, qword ptr [rbp - 104]
	lea rbx, [rip + br_multihash_out]
	lea rdx, [rbp - 768]
	mov esi, 1
	mov rdi, r12
	call rbx
	mov rdi, r12
	mov esi, 2
	lea rdx, [rbp - 752]
	call rbx
	mov eax, 36
.L166b78:
	mov rbx, r15
	mov rdi, qword ptr [rbp - 96]
	mov rdx, qword ptr [rbp - 168]
	mov qword ptr [rbp - 280], rax
	lea rcx, [rbp - 288]
	lea rax, [rip + aServerFinished]
	lea r8, [rip + aClientFinished]
	mov esi, 12
	mov r9d, 1
	add rbx, -8
	cmp dword ptr [rbp - 64], 0
	mov qword ptr [rsp], rcx
	mov ecx, 48
	cmove r8, rax
	call r14
.L166bc5:
	mov r10, qword ptr [rbp - 80]
	jmp .L165bed
.L166bce:
	lea rdx, [r14 + 51]
	cmp rdx, 59
	jb .L16729c
	mov esi, 23
	cmp rdx, 512
	ja .L16729c
	movzx edx, word ptr [rcx - 670]
	mov qword ptr [rbp - 64], rbx
	mov ebx, r15d
	mov r15, qword ptr [rbp - 128]
	lea rsi, [rcx + r14 + 283]
	mov qword ptr [rbp - 56], r12
	mov qword ptr [rbp - 88], r13
	mov qword ptr [rbp - 112], rax
	lea r12, [r14 + 2]
	mov r13, rcx
	mov qword ptr [rbp - 136], rsi
	lea rsi, [rcx + r14 + 285]
	mov rdi, r15
	movbe word ptr [rcx + r14 + 283], dx
	mov edx, 46
	.byte 0x67,0xe8,0x3d,0x73,0xff,0xff
	mov rdi, qword ptr [rbp - 48]
	mov rdx, qword ptr [rbp - 136]
	mov ecx, 48
	mov esi, ebx
	.byte 0x67,0xe8,0x35,0x68,0xff,0xff
	mov rsi, qword ptr [rbp - 160]
	mov rdi, r15
	mov rdx, r14
	mov word ptr [r13 + 280], 512
	mov byte ptr [r13 + r14 + 282], 0
	.byte 0x67,0xe8,0xff,0x72,0xff,0xff
	mov ebx, 2
	jmp .L166c98
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L166c90:
	inc rbx
	cmp r12, rbx
	je .L166cca
.L166c98:
	mov rax, qword ptr [rbp - 96]
	mov r15, qword ptr [rbp - 128]
	cmp byte ptr [rax + rbx], 0
	jne .L166c90
	mov rax, qword ptr [rbp - 96]
	lea r13, [rax + rbx]
	.byte 0x66,0x90
.L166cb0:
	mov edx, 1
	mov rdi, r15
	mov rsi, r13
	.byte 0x67,0xe8,0xbf,0x72,0xff,0xff
	cmp byte ptr [r13], 0
	je .L166cb0
	jmp .L166c90
.L166cca:
	mov rdi, qword ptr [rbp - 96]
	mov rdx, qword ptr [rbp - 112]
	mov rax, qword ptr [rbp - 80]
	lea rsi, [r14 + 51]
	call qword ptr [rax + 1600]
	test eax, eax
	je .L16730c
	mov rax, qword ptr [rbp - 64]
	mov rbx, qword ptr [rbp - 72]
	mov r13, qword ptr [rbp - 88]
	mov r12, qword ptr [rbp - 56]
	add r14d, 51
	lea r15, [rip + jpt_165AA1]
	mov dword ptr [rax], r14d
	jmp .L166f0c
.L166d0b:
	xor eax, eax
.L166d0d:
	mov dword ptr [rbx], eax
	mov rbx, r14
	jmp .L165a80
.L166d17:
	mov rdi, qword ptr [r10 + 1264]
	xor esi, esi
	mov rbx, r10
	mov rax, qword ptr [rdi]
	vzeroupper
	call qword ptr [rax + 48]
	mov r12d, dword ptr [rax + 8]
	mov rdx, qword ptr [rax + 16]
	mov r13, qword ptr [rax + 24]
	mov r10, rbx
.L166d3b:
	mov rax, qword ptr [r10 + 1480]
	add r14, -8
	mov ecx, dword ptr [rax]
	bt ecx, r12d
	jae .L1672d0
	lea rsi, [rbp - 120]
	mov edi, r12d
	mov qword ptr [rbp - 112], rdx
	vzeroupper
	call qword ptr [rax + 16]
	movzx eax, byte ptr [rax]
	mov ecx, 255
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L166d70:
	mov ebx, ecx
	shr ecx
	cmp ebx, eax
	jae .L166d70
	mov rdx, qword ptr [rbp - 120]
	mov rdi, qword ptr [rbp - 128]
	lea rsi, [rbp - 288]
	.byte 0x67,0xe8,0xf3,0x71,0xff,0xff
	mov rax, qword ptr [rbp - 120]
	and byte ptr [rbp - 288], bl
	mov rbx, qword ptr [rbp - 80]
	lea rsi, [rbp - 352]
	mov edi, r12d
	or byte ptr [rbp + rax - 289], 1
	mov rax, qword ptr [rbx + 1480]
	call qword ptr [rax + 8]
	mov rsi, qword ptr [rbp - 112]
	cmp qword ptr [rbp - 352], r13
	jne .L1672d0
	mov qword ptr [rbp - 72], r14
	lea r14, [rbp - 768]
	mov rdx, r13
	mov rdi, r14
	call qword ptr [rip + memcpy_ptr]
	mov rax, qword ptr [rbx + 1480]
	mov rcx, qword ptr [rbp - 120]
	mov rdi, r14
	mov r14, qword ptr [rbp - 72]
	lea rdx, [rbp - 288]
	mov rsi, r13
	mov r8d, r12d
	call qword ptr [rax + 32]
	test eax, eax
	je .L1672d0
	mov rax, qword ptr [rbx + 1480]
	lea rsi, [rbp - 208]
	mov edi, r12d
	call qword ptr [rax + 24]
	mov rcx, qword ptr [rbp - 208]
	mov rdi, qword ptr [rbp - 48]
	mov esi, dword ptr [rbp - 136]
	lea rdx, [rbp + rax - 768]
	.byte 0x67,0xe8,0x54,0x66,0xff,0xff
	mov rax, qword ptr [rbx + 1480]
	mov rdx, qword ptr [rbp - 120]
	lea r14, [rbp - 768]
	lea rsi, [rbp - 288]
	mov ecx, r12d
	mov rdi, r14
	call qword ptr [rax + 40]
	mov rbx, qword ptr [rbp - 352]
	mov rdi, qword ptr [rbp - 96]
	mov rsi, r14
	mov rdx, rbx
	call qword ptr [rip + memcpy_ptr]
	mov rsi, rbx
	test esi, esi
	js .L1672fc
	mov rax, qword ptr [rbp - 72]
	mov r13, qword ptr [rbp - 88]
	mov r12, qword ptr [rbp - 56]
	mov r10, qword ptr [rbp - 80]
	mov rbx, qword ptr [rbp - 64]
	lea r9, [rip + online_crypto_data_349d920]
	mov dword ptr [rax], esi
	jmp .L165a80
.L166ea2:
	mov rbx, qword ptr [rbp - 104]
	mov r14, qword ptr [rbp - 96]
	mov esi, 1
	mov rdi, rbx
	mov rdx, r14
	vzeroupper
	.byte 0x67,0xe8,0x42,0x07,0x00,0x00
	mov rdx, qword ptr [rbp - 152]
	mov rdi, rbx
	mov esi, 2
	.byte 0x67,0xe8,0x2d,0x07,0x00,0x00
	mov edx, 36
.L166ed8:
	mov rcx, qword ptr [rbp - 80]
	mov r8d, 512
	mov rdi, qword ptr [rcx + 1520]
	movzx esi, byte ptr [rcx + 1529]
	mov rcx, r14
	mov rax, qword ptr [rdi]
	call qword ptr [rax + 64]
	test rax, rax
	je .L1672ec
	mov rbx, qword ptr [rbp - 72]
	mov dword ptr [rbx], eax
	add rbx, 4
.L166f0c:
	mov r10, qword ptr [rbp - 80]
	lea r9, [rip + online_crypto_data_349d920]
	jmp .L165a80
.L166f1c:
	xor eax, eax
.L166f1e:
	mov dword ptr [r14], eax
	add r14, 4
	mov r10, rbx
	lea r9, [rip + online_crypto_data_349d920]
	mov rbx, r14
	jmp .L165a80
.L166f37:
	xor eax, eax
.L166f39:
	mov dword ptr [r14], eax
.L166f3c:
	add r14, 4
	mov rbx, r14
	jmp .L165a80
.L166f48:
	mov byte ptr [r10 + 1529], 0
	mov qword ptr [r10 + 1280], 0
	jmp .L165a80
.L166f60:
	xor edi, edi
	mov dword ptr [r14], edi
	jmp .L166f3c
.L166f67:
	mov esi, 1
	.byte 0x67,0xe8,0x8e,0x06,0x00,0x00
	mov ebx, 26
	test rax, rax
	je .L167032
	lea rdi, [rbp - 768]
	mov esi, 2
	lea rdx, [rbp - 272]
	.byte 0x67,0xe8,0x67,0x06,0x00,0x00
	mov r10, qword ptr [rbp - 80]
	mov r13, qword ptr [rbp - 88]
	mov r12, qword ptr [rbp - 56]
	lea r15, [rip + jpt_165AA1]
	lea r9, [rip + online_crypto_data_349d920]
	test rax, rax
	je .L167245
	cmp dword ptr [rbp - 112], 0
	je .L1671fd
	mov r12d, 36
	xor edx, edx
.L166fce:
	mov rsi, qword ptr [rbp - 64]
	mov rdi, qword ptr [rbp - 96]
	add r14, 8
	lea r9, [rbp - 352]
	mov rcx, r12
	mov r8, r14
	mov r14, r10
	call qword ptr [r10 + 1488]
	test eax, eax
	je .L167014
	lea rdi, [rbp - 352]
	lea rsi, [rbp - 288]
	mov rdx, r12
	call qword ptr [rip + memcmp_ptr]
	test eax, eax
	je .L167235
.L167014:
	mov ebx, 27
	jmp .L167237
.L16701e:
	cmp rax, 17
	jae .L167051
	xor edx, edx
	xor edi, edi
	jmp .L167150
.L16702d:
	mov ebx, 26
.L167032:
	mov r10, qword ptr [rbp - 80]
	mov r13, qword ptr [rbp - 88]
	mov r12, qword ptr [rbp - 56]
	lea r15, [rip + jpt_165AA1]
	lea r9, [rip + online_crypto_data_349d920]
	jmp .L167245
.L167051:
	mov edx, eax
	mov esi, 16
	lea rdi, [rcx + 200]
	vpxor xmm0, xmm0, xmm0
	mov r8, rax
	vpxor xmm1, xmm1, xmm1
	vpxor xmm2, xmm2, xmm2
	vpxor xmm3, xmm3, xmm3
	and edx, 15
	cmovne rsi, rdx
	mov rdx, rax
	sub rdx, rsi
	nop
.L167080:
	vmovdqa xmm8, xmmword ptr [rip + block_ab6580]
	vmovdqu xmm4, xmmword ptr [rdi - 192]
	vmovdqu xmm5, xmmword ptr [rdi - 128]
	vmovdqu xmm6, xmmword ptr [rdi - 64]
	vmovdqu xmm7, xmmword ptr [rdi]
	add r8, -16
	vpermd ymm9, ymm8, ymmword ptr [rdi - 160]
	vpunpckldq xmm4, xmm4, xmmword ptr [rdi - 176]
	vpunpckldq xmm5, xmm5, xmmword ptr [rdi - 112]
	vpunpckldq xmm6, xmm6, xmmword ptr [rdi - 48]
	vpunpckldq xmm7, xmm7, xmmword ptr [rdi + 16]
	vpblendd xmm4, xmm4, xmm9, 12
	vpermd ymm9, ymm8, ymmword ptr [rdi - 96]
	vpblendd xmm5, xmm5, xmm9, 12
	vpermd ymm9, ymm8, ymmword ptr [rdi - 32]
	vpermd ymm8, ymm8, ymmword ptr [rdi + 32]
	add rdi, 256
	vpblendd xmm6, xmm6, xmm9, 12
	vpbroadcastd xmm9, dword ptr [rip + online_crypto_int_aedd94]
	vpblendd xmm7, xmm7, xmm8, 12
	vpaddd xmm0, xmm9, xmm0
	vpaddd xmm1, xmm9, xmm1
	vpaddd xmm2, xmm9, xmm2
	vpaddd xmm3, xmm9, xmm3
	vpaddd xmm0, xmm0, xmm4
	vpaddd xmm1, xmm1, xmm5
	vpaddd xmm2, xmm2, xmm6
	vpaddd xmm3, xmm3, xmm7
	cmp rsi, r8
	jne .L167080
	vpaddd xmm0, xmm1, xmm0
	vpaddd xmm0, xmm2, xmm0
	vpaddd xmm0, xmm3, xmm0
	vpshufd xmm1, xmm0, 238
	vpaddd xmm0, xmm0, xmm1
	vpshufd xmm1, xmm0, 85
	vpaddd xmm0, xmm0, xmm1
	vmovd edi, xmm0
	cmp esi, 5
	.byte 0x0f,0x82,0x7e,0x00,0x00,0x00
.L167150:
	mov r8, rdx
	mov edx, eax
	mov esi, 4
	vmovd xmm0, edi
	and edx, 3
	cmovne rsi, rdx
	mov rdx, rax
	sub rdx, rsi
	add rsi, r8
	shl r8, 4
	sub rsi, rax
	lea rdi, [rcx + r8 + 8]
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L167180:
	vmovdqa xmm2, xmmword ptr [rip + block_ab6580]
	vmovdqu xmm1, xmmword ptr [rdi]
	vpbroadcastd xmm3, dword ptr [rip + online_crypto_int_aedd94]
	vpermd ymm2, ymm2, ymmword ptr [rdi + 32]
	vpunpckldq xmm1, xmm1, xmmword ptr [rdi + 16]
	add rdi, 64
	add rsi, 4
	vpaddd xmm0, xmm0, xmm3
	vpblendd xmm1, xmm1, xmm2, 12
	vpaddd xmm0, xmm0, xmm1
	jne .L167180
	vpshufd xmm1, xmm0, 238
	vpaddd xmm0, xmm0, xmm1
	vpshufd xmm1, xmm0, 85
	vpaddd xmm0, xmm0, xmm1
	vmovd edi, xmm0
.L1671ce:
	sub rax, rdx
	shl rdx, 4
	lea rcx, [rcx + rdx + 8]
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L1671e0:
	mov edx, dword ptr [rcx]
	add rcx, 16
	dec rax
	lea edi, [rdi + rdx + 3]
	jne .L1671e0
	mov dword ptr [r14], edi
	jmp .L166f3c
.L1671f7:
	mov r13, qword ptr [rbp - 88]
	jmp .L167203
.L1671fd:
	mov r12d, 36
.L167203:
	mov r9, qword ptr [rbp - 64]
	mov rdi, qword ptr [r10 + 1480]
	mov r8, qword ptr [rbp - 96]
	add r14, 8
	lea rsi, [rbp - 288]
	mov rdx, r12
	mov rcx, r14
	mov r14, r10
	call qword ptr [r10 + 1496]
	test eax, eax
	je .L167014
.L167235:
	xor ebx, ebx
.L167237:
	mov r12, qword ptr [rbp - 56]
	lea r9, [rip + online_crypto_data_349d920]
	mov r10, r14
.L167245:
	mov rax, qword ptr [rbp - 72]
	mov dword ptr [rax - 12], ebx
	add rax, -8
	mov rbx, rax
	jmp .L165a80
.L167258:
	mov r15, qword ptr [r10 + 1304]
	mov qword ptr [rbp - 72], r14
	mov qword ptr [rbp - 56], r12
	mov r14d, 6
	xor r12d, r12d
.L167270:
	mov rdi, qword ptr [r15 + 8*r12]
	vzeroupper
	call qword ptr [rip + strlen_ptr]
	lea r14, [r14 + rax + 1]
	inc r12
	cmp rbx, r12
	jne .L167270
	mov rbx, qword ptr [rbp - 72]
	mov dword ptr [rbx], r14d
	add rbx, 4
	jmp .L166bc5
	mov esi, dword ptr [rbx]
.L16729c:
	mov r14, rbx
.L16729f:
	mov rdi, qword ptr [rbp - 48]
	vzeroupper
	.byte 0x67,0xe8,0x04,0x52,0xff,0xff
	mov r10, qword ptr [rbp - 80]
.L1672b0:
	mov qword ptr [r10], r14
	mov qword ptr [r10 + 8], r13
	mov qword ptr [r10 + 16], r12
	add rsp, 744
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
.L1672d0:
	mov r13, qword ptr [rbp - 88]
	mov r12, qword ptr [rbp - 56]
	mov esi, 4294967270
	neg esi
	jmp .L16729f
.L1672e1:
	mov r14, qword ptr [rbp - 64]
	mov esi, 26
	jmp .L16729f
.L1672ec:
	mov r14, qword ptr [rbp - 72]
	mov esi, 26
	jmp .L16729f
.L1672f7:
	xor r12d, r12d
	jmp .L1672b0
.L1672fc:
	mov r13, qword ptr [rbp - 88]
	mov r12, qword ptr [rbp - 56]
	mov r14, qword ptr [rbp - 72]
	neg esi
	jmp .L16729f
.L16730c:
	mov r14, qword ptr [rbp - 64]
	mov r13, qword ptr [rbp - 88]
	mov r12, qword ptr [rbp - 56]
	mov esi, 23
	jmp .L16729f
	int3
	.size br_ssl_hs_client_run, . - br_ssl_hs_client_run
.endif

// Clears the multi hash context.
.ifndef FROM_C_br_multihash_zero
	.section .text.br_multihash_zero,"ax",@progbits
	.globl br_multihash_zero
	.type br_multihash_zero,@function
br_multihash_zero:
	vxorps xmm0, xmm0, xmm0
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
	.size br_multihash_zero, . - br_multihash_zero
.endif

// Starts all configured hashes.
.ifndef FROM_C_br_multihash_init
	.section .text.br_multihash_init,"ax",@progbits
	.globl br_multihash_init
	.type br_multihash_init,@function
br_multihash_init:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 216
	mov qword ptr [rdi + 128], 0
	mov rbx, rdi
	mov r15, qword ptr [rdi + 368]
	test r15, r15
	je .L1673d6
	lea r14, [rbp - 232]
	mov rdi, r14
	call qword ptr [r15 + 16]
	lea rsi, [rbx + 136]
	mov rdi, r14
	call qword ptr [r15 + 40]
.L1673d6:
	mov r15, qword ptr [rbx + 376]
	test r15, r15
	je .L1673fe
	lea r14, [rbp - 232]
	mov rdi, r14
	call qword ptr [r15 + 16]
	lea rsi, [rbx + 152]
	mov rdi, r14
	call qword ptr [r15 + 40]
.L1673fe:
	mov r15, qword ptr [rbx + 384]
	test r15, r15
	je .L167426
	lea r14, [rbp - 232]
	mov rdi, r14
	call qword ptr [r15 + 16]
	lea rsi, [rbx + 172]
	mov rdi, r14
	call qword ptr [r15 + 40]
.L167426:
	mov r15, qword ptr [rbx + 392]
	test r15, r15
	je .L16744e
	lea r14, [rbp - 232]
	mov rdi, r14
	call qword ptr [r15 + 16]
	lea rsi, [rbx + 204]
	mov rdi, r14
	call qword ptr [r15 + 40]
.L16744e:
	mov r15, qword ptr [rbx + 400]
	test r15, r15
	je .L167476
	lea r14, [rbp - 232]
	mov rdi, r14
	call qword ptr [r15 + 16]
	lea rsi, [rbx + 240]
	mov rdi, r14
	call qword ptr [r15 + 40]
.L167476:
	mov r15, qword ptr [rbx + 408]
	test r15, r15
	je .L1674a1
	lea r14, [rbp - 232]
	mov rdi, r14
	call qword ptr [r15 + 16]
	add rbx, 304
	mov rdi, r14
	mov rsi, rbx
	call qword ptr [r15 + 40]
.L1674a1:
	add rsp, 216
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	int3
	.size br_multihash_init, . - br_multihash_init
.endif

// Feeds data into all hashes.
.ifndef FROM_C_br_multihash_update
	.section .text.br_multihash_update,"ax",@progbits
	.globl br_multihash_update
	.type br_multihash_update,@function
br_multihash_update:
	test rdx, rdx
	je .L1675f8
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 232
	mov rcx, qword ptr [rdi + 128]
	mov r14, rdx
	mov r13, rsi
	mov r15, rdi
	lea r12, [rbp - 272]
	and ecx, 127
	jmp .L16750a
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L1674f0:
	mov r14, qword ptr [rbp - 64]
	mov r13, qword ptr [rbp - 56]
	xor ecx, ecx
.L1674fa:
	mov rax, qword ptr [rbp - 48]
	add r13, rax
	sub r14, rax
	je .L1675e7
.L16750a:
	mov ebx, 128
	lea rdi, [r15 + rcx]
	mov rsi, r13
	mov qword ptr [rbp - 48], rcx
	sub rbx, rcx
	cmp rbx, r14
	cmovae rbx, r14
	mov rdx, rbx
	call qword ptr [rip + memcpy_ptr]
	mov rcx, qword ptr [rbp - 48]
	add qword ptr [r15 + 128], rbx
	mov qword ptr [rbp - 48], rbx
	add rcx, rbx
	cmp rcx, 128
	jne .L1674fa
	xor eax, eax
	mov qword ptr [rbp - 56], r13
	mov qword ptr [rbp - 64], r14
	jmp .L1675c0
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L167560:
	mov ecx, eax
	mov r14d, 136
	shr ecx
	mov edx, ecx
	and ecx, eax
	add ecx, eax
	lea eax, [rdx + 4*rcx]
	mov ecx, 2
.L167578:
	mov rdx, qword ptr [r15 + 128]
	mov eax, eax
	add r14, r15
	mov rdi, r12
	shlx rax, rax, rcx
	add r14, rax
	mov rsi, r14
	add rdx, -128
	call qword ptr [r13 + 48]
	mov edx, 128
	mov rdi, r12
	mov rsi, r15
	call qword ptr [r13 + 24]
	mov rdi, r12
	mov rsi, r14
	call qword ptr [r13 + 40]
.L1675b3:
	mov rax, rbx
	cmp rbx, 6
	je .L1674f0
.L1675c0:
	mov r13, qword ptr [r15 + 8*rax + 368]
	lea rbx, [rax + 1]
	test r13, r13
	je .L1675b3
	cmp rbx, 5
	jb .L167560
	add eax, -4
	mov r14d, 240
	mov ecx, 6
	jmp .L167578
.L1675e7:
	add rsp, 232
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
.L1675f8:
	ret
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size br_multihash_update, . - br_multihash_update
.endif

// Reads the digest of one hash.
.ifndef FROM_C_br_multihash_out
	.section .text.br_multihash_out,"ax",@progbits
	.globl br_multihash_out
	.type br_multihash_out,@function
br_multihash_out:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 208
	movsxd rax, esi
	mov r12, qword ptr [rdi + 8*rax + 360]
	test r12, r12
	je .L167639
	mov rbx, rdx
	cmp esi, 5
	jl .L16763d
	add esi, -5
	mov eax, 240
	mov ecx, 6
	jmp .L167657
.L167639:
	xor eax, eax
	jmp .L1676b0
.L16763d:
	lea eax, [rsi - 1]
	mov ecx, eax
	shr ecx
	and eax, ecx
	lea eax, [rax + rsi - 1]
	lea esi, [rcx + 4*rax]
	mov eax, 136
	mov ecx, 2
.L167657:
	mov edx, esi
	add rax, rdi
	lea r14, [rbp - 240]
	mov r15, rdi
	shlx rcx, rdx, rcx
	mov rdx, qword ptr [rdi + 128]
	mov rdi, r14
	add rax, rcx
	mov rsi, rax
	and rdx, -128
	call qword ptr [r12 + 48]
	mov rdx, qword ptr [r15 + 128]
	mov rdi, r14
	mov rsi, r15
	and edx, 127
	call qword ptr [r12 + 24]
	mov rdi, r14
	mov rsi, rbx
	call qword ptr [r12 + 32]
	mov eax, 1800
	bextr eax, dword ptr [r12 + 8], eax
.L1676b0:
	add rsp, 208
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size br_multihash_out, . - br_multihash_out
.endif

// Checks an incoming CBC record length.
.ifndef FROM_C_cbc_check_length
	.section .text.cbc_check_length,"ax",@progbits
	.globl cbc_check_length
	.type cbc_check_length,@function
cbc_check_length:
	mov rax, qword ptr [rdi + 16]
	mov rcx, qword ptr [rdi + 552]
	mov eax, dword ptr [rax + 8]
	mov r8, rax
	lea rdx, [rcx + rax]
	add rcx, 16640
	neg r8
	and rdx, r8
	and rcx, r8
	xor r8d, r8d
	cmp dword ptr [rdi + 576], 0
	cmovne r8, rax
	add rdx, r8
	add r8, rcx
	cmp rdx, rsi
	setbe al
	cmp rsi, r8
	setbe cl
	and cl, al
	movzx eax, cl
	ret
	int3
	int3
	int3
	int3
	int3
	.size cbc_check_length, . - cbc_check_length
.endif

// Decrypts and authenticates a CBC record.
.ifndef FROM_C_cbc_decrypt
	.section .text.cbc_decrypt,"ax",@progbits
	.globl cbc_decrypt
	.type cbc_decrypt,@function
cbc_decrypt:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 488
	mov r14, rdi
	mov r12, qword ptr [r8]
	mov rbx, rcx
	mov dword ptr [rbp - 68], edx
	mov dword ptr [rbp - 64], esi
	add rdi, 16
	mov qword ptr [rbp - 168], r8
	mov rax, qword ptr [r14 + 16]
	lea rsi, [r14 + 560]
	mov rdx, rbx
	mov ecx, r12d
	mov r13d, dword ptr [rax + 8]
	call qword ptr [rax + 24]
	mov eax, dword ptr [r14 + 576]
	mov qword ptr [rbp - 176], r14
	test eax, eax
	cmove r13d, eax
	sub r12d, r13d
	add r13, rbx
	mov rbx, qword ptr [r14 + 552]
	lea r9d, [r12 - 256]
	lea rax, [rbx + 256]
	cmp rax, r12
	cmovae r9d, ebx
	dec r12d
	mov ecx, r12d
	movzx eax, byte ptr [r12 + r13]
	mov r15d, r12d
	sub ecx, r9d
	mov edx, ecx
	not edx
	add edx, eax
	sub r15d, eax
	or edx, ecx
	mov r14d, edx
	shr r14d, 31
	test edx, edx
	cmovns r15d, r9d
	cmp r12d, r9d
	jbe .L167802
	mov edx, r15d
	mov ecx, r9d
	neg edx
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1677d0:
	mov r8d, r15d
	lea edi, [rdx + rcx]
	mov esi, r14d
	mov r14d, 0
	xor r8d, ecx
	andn edi, r8d, edi
	and r8d, r15d
	cmp byte ptr [r13 + rcx], al
	cmove r14d, esi
	or r8d, edi
	cmovs r14d, esi
	inc rcx
	cmp rcx, r12
	jb .L1677d0
.L167802:
	mov eax, r9d
	mov qword ptr [rbp - 88], r12
	mov r12d, r15d
	lea rdi, [rbp - 240]
	xor esi, esi
	mov rdx, rbx
	mov qword ptr [rbp - 96], r13
	xor r13d, r13d
	mov dword ptr [rbp - 60], r9d
	sub eax, ebx
	sub r12d, ebx
	mov dword ptr [rbp - 48], eax
	call qword ptr [rip + memset_ptr]
	mov ecx, dword ptr [rbp - 48]
	mov r11, qword ptr [rbp - 88]
	mov qword ptr [rbp - 56], r12
	mov r9d, r12d
	mov r12, qword ptr [rbp - 96]
	mov eax, ecx
	mov qword ptr [rbp - 80], rax
	cmp ecx, r11d
	jae .L1678e2
	mov ecx, dword ptr [rbp - 60]
	mov rsi, qword ptr [rbp - 80]
	mov eax, r15d
	xor r13d, r13d
	xor edi, edi
	neg eax
	mov qword ptr [rbp - 48], rax
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L167870:
	mov rax, qword ptr [rbp - 48]
	mov rdx, r9
	mov r10d, r15d
	xor r10d, esi
	lea r9d, [rax + rsi]
	lea r8d, [rax + rcx]
	mov rax, qword ptr [rbp - 56]
	andn r9d, r10d, r9d
	and r10d, r15d
	or r10d, r9d
	mov r9d, eax
	xor r9d, esi
	andn r8d, r9d, r8d
	and r9d, eax
	mov eax, 0
	or r9d, r8d
	movzx r8d, byte ptr [r12 + rsi]
	mov r9, rdx
	cmovs r8d, eax
	sar r10d, 31
	and r10d, r8d
	mov r8d, edi
	or byte ptr [rbp + r8 - 240], r10b
	cmp rdx, rsi
	cmove r13d, edi
	inc edi
	cmp rbx, rdi
	cmove edi, eax
	inc rsi
	inc rcx
	cmp rsi, r11
	jb .L167870
.L1678e2:
	mov r12d, 5
	mov qword ptr [rbp - 48], r9
	jmp .L167912
	.byte 0x66,0x90
.L1678f0:
	lea rdi, [rbp - 240]
	lea rsi, [rbp - 528]
	mov rdx, rbx
	call qword ptr [rip + memcpy_ptr]
	andn r13d, r15d, r13d
	sub r12d, 1
	jb .L16796a
.L167912:
	mov eax, 1
	shlx r15d, eax, r12d
	test rbx, rbx
	je .L1678f0
	shrx ecx, r13d, r12d
	mov eax, r15d
	xor edx, edx
	neg cl
	nop dword ptr [rax]
.L167930:
	movzx edi, byte ptr [rbp + rax - 240]
	movzx esi, byte ptr [rbp + rdx - 240]
	inc rax
	xor dil, sil
	and dil, cl
	xor dil, sil
	cmp rax, rbx
	mov esi, 0
	mov byte ptr [rbp + rdx - 528], dil
	cmove rax, rsi
	inc rdx
	cmp rbx, rdx
	jne .L167930
	jmp .L1678f0
.L16796a:
	mov r13, qword ptr [rbp - 176]
	mov r12, qword ptr [rbp - 88]
	lea r15, [rbp - 528]
	mov rdi, r15
	mov rax, qword ptr [r13 + 8]
	lea rsi, [r13 + 416]
	sub r12d, ebx
	mov rdx, rax
	lea rcx, [rax + 1]
	shr rdx, 56
	mov qword ptr [r13 + 8], rcx
	mov rcx, rax
	mov byte ptr [rbp - 160], dl
	mov rdx, rax
	shr rcx, 32
	shr rdx, 48
	mov byte ptr [rbp - 159], dl
	mov rdx, rax
	shr rdx, 40
	mov byte ptr [rbp - 158], dl
	mov byte ptr [rbp - 157], cl
	mov ecx, eax
	mov rdx, rbx
	shr ecx, 24
	mov byte ptr [rbp - 156], cl
	mov ecx, eax
	shr ecx, 16
	mov byte ptr [rbp - 155], cl
	mov byte ptr [rbp - 154], ah
	mov byte ptr [rbp - 153], al
	mov eax, dword ptr [rbp - 64]
	mov byte ptr [rbp - 152], al
	mov eax, dword ptr [rbp - 68]
	mov byte ptr [rbp - 151], ah
	mov byte ptr [rbp - 150], al
	mov rax, qword ptr [rbp - 56]
	mov byte ptr [rbp - 149], ah
	mov byte ptr [rbp - 148], al
	.byte 0x67,0xe8,0x84,0x48,0xff,0xff
	lea rbx, [rbp - 160]
	mov edx, 13
	mov rdi, r15
	mov rsi, rbx
	.byte 0x67,0xe8,0xfc,0x48,0xff,0xff
	mov rdi, r15
	mov r15, qword ptr [rbp - 96]
	mov rdx, qword ptr [rbp - 48]
	mov rcx, qword ptr [rbp - 80]
	mov r8, r12
	mov r9, rbx
	mov rsi, r15
	.byte 0x67,0xe8,0xce,0x06,0x00,0x00
	mov rax, qword ptr [r13 + 552]
	test rax, rax
	je .L167ab7
	mov r11, qword ptr [rbp - 56]
	cmp rax, 4
	jb .L167a7d
	lea rcx, [rax - 1]
	cmp ecx, -1
	sete dl
	shr rcx, 32
	setne cl
	or cl, dl
	je .L167afa
.L167a7d:
	xor ecx, ecx
	xor edx, edx
.L167a81:
	inc edx
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L167a90:
	movzx esi, byte ptr [rbp + rcx - 160]
	xor sil, byte ptr [rbp + rcx - 240]
	movzx ecx, sil
	dec ecx
	shr ecx, 31
	and r14d, ecx
	mov ecx, edx
	inc edx
	cmp rax, rcx
	ja .L167a90
	jmp .L167abb
.L167ab7:
	mov r11, qword ptr [rbp - 56]
.L167abb:
	lea eax, [r11 - 16385]
	andn eax, r11d, eax
	shr eax, 31
	test r14d, eax
	je .L167adf
	mov rax, qword ptr [rbp - 168]
	mov rcx, qword ptr [rbp - 48]
	mov qword ptr [rax], rcx
	jmp .L167ae2
.L167adf:
	xor r15d, r15d
.L167ae2:
	mov rax, r15
	add rsp, 488
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
.L167afa:
	movabs rdx, 8589934560
	cmp rax, 32
	jae .L167b11
	xor ecx, ecx
	jmp .L167c28
.L167b11:
	vmovd xmm0, r14d
	mov rcx, rax
	vpcmpeqd ymm1, ymm1, ymm1
	xor esi, esi
	vpcmpeqd ymm2, ymm2, ymm2
	vpcmpeqd ymm3, ymm3, ymm3
	vpcmpeqd ymm4, ymm4, ymm4
	and rcx, rdx
	.byte 0xc4,0xe3,0x7d,0x02,0x05,0xa8,0x4a,0x98,0x00,0xfe
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L167b40:
	mov rdi, qword ptr [rbp + rsi - 160]
	mov r8, qword ptr [rbp + rsi - 152]
	mov r9, qword ptr [rbp + rsi - 144]
	mov r10, qword ptr [rbp + rsi - 136]
	xor rdi, qword ptr [rbp + rsi - 240]
	xor r8, qword ptr [rbp + rsi - 232]
	xor r9, qword ptr [rbp + rsi - 224]
	xor r10, qword ptr [rbp + rsi - 216]
	add rsi, 32
	vmovq xmm5, rdi
	vmovq xmm6, r8
	vmovq xmm7, r9
	vmovq xmm8, r10
	vpmovzxbd ymm5, xmm5
	vpmovzxbd ymm6, xmm6
	vpmovzxbd ymm7, xmm7
	vpmovzxbd ymm8, xmm8
	vpaddd ymm5, ymm5, ymm1
	vpaddd ymm7, ymm7, ymm1
	vpaddd ymm6, ymm6, ymm1
	vpaddd ymm8, ymm8, ymm1
	vpsrld ymm9, ymm6, 31
	vpsrld ymm5, ymm5, 31
	vpsrld ymm7, ymm7, 31
	vpsrld ymm6, ymm8, 31
	vpand ymm0, ymm5, ymm0
	vpand ymm2, ymm9, ymm2
	vpand ymm3, ymm7, ymm3
	vpand ymm4, ymm6, ymm4
	cmp rcx, rsi
	jne .L167b40
	vpand ymm0, ymm2, ymm0
	vpand ymm0, ymm3, ymm0
	vpand ymm0, ymm4, ymm0
	vextracti128 xmm1, ymm0, 1
	vpand xmm0, xmm0, xmm1
	vpshufd xmm1, xmm0, 238
	vpand xmm0, xmm0, xmm1
	vpshufd xmm1, xmm0, 85
	vpand xmm0, xmm0, xmm1
	vmovd r14d, xmm0
	cmp rax, rcx
	je .L167abb
	test al, 28
	.byte 0x0f,0x84,0x7c,0x00,0x00,0x00
.L167c28:
	vmovdqa xmm0, xmmword ptr [rip + online_crypto_block_ab8ba0]
	add rdx, 28
	mov rsi, rcx
	vpcmpeqd xmm1, xmm1, xmm1
	mov rcx, rdx
	and rcx, rax
	vpinsrd xmm0, xmm0, r14d, 0
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L167c50:
	mov edx, dword ptr [rbp + rsi - 160]
	xor edx, dword ptr [rbp + rsi - 240]
	add rsi, 4
	vmovd xmm2, edx
	vpmovzxbd xmm2, xmm2
	vpaddd xmm2, xmm2, xmm1
	vpsrld xmm2, xmm2, 31
	vpand xmm0, xmm2, xmm0
	cmp rcx, rsi
	jne .L167c50
	vpshufd xmm1, xmm0, 238
	mov edx, ecx
	vpand xmm0, xmm0, xmm1
	vpshufd xmm1, xmm0, 85
	vpand xmm0, xmm0, xmm1
	vmovd r14d, xmm0
	cmp rax, rcx
	jne .L167a81
	jmp .L167abb
	mov edx, ecx
	jmp .L167a81
	int3
	int3
	int3
	int3
	int3
	.size cbc_decrypt, . - cbc_decrypt
.endif

// Sets up CBC decryption of records.
.ifndef FROM_C_in_cbc_init
	.section .text.in_cbc_init,"ax",@progbits
	.globl in_cbc_init
	.type in_cbc_init,@function
in_cbc_init:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	lea rax, [rip + online_crypto_data_a3ad98]
	mov r14, qword ptr [rbp + 16]
	mov r15, rsi
	mov rsi, rdx
	mov rbx, rdi
	mov rdx, rcx
	mov r12, r9
	mov r13, r8
	mov qword ptr [rdi], rax
	mov qword ptr [rdi + 8], 0
	add rdi, 16
	call qword ptr [r15 + 16]
	lea rdi, [rbx + 416]
	mov rsi, r13
	mov rdx, r12
	mov rcx, r14
	.byte 0x67,0xe8,0x3c,0x42,0xff,0xff
	mov rax, qword ptr [rbp + 24]
	mov rsi, qword ptr [rbp + 32]
	lea rdi, [rbx + 560]
	mov qword ptr [rbx + 552], rax
	test rsi, rsi
	je .L167d2d
	mov edx, dword ptr [r15 + 8]
	call qword ptr [rip + memcpy_ptr]
	xor eax, eax
	jmp .L167d3a
.L167d2d:
	vxorps xmm0, xmm0, xmm0
	mov eax, 1
	vmovups xmmword ptr [rdi], xmm0
.L167d3a:
	mov dword ptr [rbx + 576], eax
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	int3
	.size in_cbc_init, . - in_cbc_init
.endif

// Computes the room for plaintext in a CBC record.
.ifndef FROM_C_cbc_max_plaintext
	.section .text.cbc_max_plaintext,"ax",@progbits
	.globl cbc_max_plaintext
	.type cbc_max_plaintext,@function
cbc_max_plaintext:
	mov rax, qword ptr [rdi + 16]
	cmp dword ptr [rdi + 576], 0
	mov eax, dword ptr [rax + 8]
	je .L167d6b
	mov rcx, qword ptr [rsi]
	add rcx, rax
	neg rax
	jmp .L167d85
.L167d6b:
	mov rcx, qword ptr [rdi + 552]
	mov r8, qword ptr [rsi]
	lea rcx, [rax + rcx + 1]
	neg rax
	and rcx, rax
	lea rcx, [r8 + rcx + 4]
.L167d85:
	mov qword ptr [rsi], rcx
	mov rsi, qword ptr [rdx]
	mov rdi, qword ptr [rdi + 552]
	sub rsi, rcx
	not rdi
	and rsi, rax
	add rdi, rsi
	mov esi, 16384
	cmp rdi, 16384
	cmovb rsi, rdi
	add rsi, rcx
	mov qword ptr [rdx], rsi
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
	.size cbc_max_plaintext, . - cbc_max_plaintext
.endif

// Authenticates and encrypts a CBC record.
.ifndef FROM_C_cbc_encrypt
	.section .text.cbc_encrypt,"ax",@progbits
	.globl cbc_encrypt
	.type cbc_encrypt,@function
cbc_encrypt:
.L167dc0:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 360
	mov qword ptr [rbp - 80], rcx
	mov rcx, qword ptr [rdi + 16]
	cmp dword ptr [rdi + 576], 0
	mov r12, qword ptr [r8]
	lea rax, [rdi + 16]
	mov r15d, esi
	mov r13, rdi
	mov dword ptr [rbp - 60], edx
	mov qword ptr [rbp - 120], r8
	mov qword ptr [rbp - 112], rax
	mov ebx, dword ptr [rcx + 8]
	je .L167e64
	mov rax, qword ptr [r13 + 8]
	mov qword ptr [rbp - 72], r12
	lea r12, [rbp - 400]
	lea rsi, [r13 + 416]
	mov rdx, rbx
	mov rdi, r12
	movbe qword ptr [rbp - 53], rax
	.byte 0x67,0xe8,0x78,0x44,0xff,0xff
	lea rsi, [rbp - 53]
	mov edx, 8
	mov rdi, r12
	.byte 0x67,0xe8,0xf6,0x44,0xff,0xff
	mov r14, qword ptr [rbp - 80]
	mov rax, rbx
	mov rdi, r12
	neg rax
	mov qword ptr [rbp - 96], rax
	sub r14, rbx
	mov rsi, r14
	.byte 0x67,0xe8,0xe9,0x44,0xff,0xff
	add r14, -5
	mov qword ptr [rbp - 88], r14
	jmp .L167ef9
.L167e64:
	cmp r12, 2
	mov rdx, qword ptr [rbp - 80]
	setb al
	cmp r15d, 23
	setne cl
	or cl, al
	jne .L167ee3
	mov rax, qword ptr [r13 + 552]
	mov rcx, rbx
	mov r14, rbx
	lea r8, [rbp - 400]
	mov rdi, r13
	mov esi, 23
	neg rcx
	mov qword ptr [rbp - 96], rcx
	lea rax, [rbx + rax + 1]
	mov rbx, rdx
	and rax, rcx
	mov rcx, rdx
	movzx edx, byte ptr [rdx]
	sub rcx, rax
	neg rax
	add rcx, -4
	mov byte ptr [rbx + rax - 4], dl
	mov edx, dword ptr [rbp - 60]
	mov qword ptr [rbp - 400], 1
	call .L167dc0
	inc rbx
	dec r12
	mov qword ptr [rbp - 88], rax
	mov qword ptr [rbp - 80], rbx
	mov qword ptr [rbp - 72], r12
	jmp .L167efc
.L167ee3:
	mov rcx, rbx
	lea rax, [rdx - 5]
	mov qword ptr [rbp - 72], r12
	neg rcx
	mov qword ptr [rbp - 88], rax
	mov qword ptr [rbp - 96], rcx
.L167ef9:
	mov r14, rbx
.L167efc:
	mov rax, qword ptr [r13 + 8]
	mov rbx, qword ptr [rbp - 72]
	lea r12, [rbp - 400]
	lea rsi, [r13 + 416]
	mov dword ptr [rbp - 104], r15d
	mov rdi, r12
	mov rdx, rax
	lea rcx, [rax + 1]
	shr rdx, 56
	mov qword ptr [r13 + 8], rcx
	mov rcx, rax
	mov byte ptr [rbp - 53], dl
	mov rdx, rax
	shr rcx, 32
	shr rdx, 48
	mov byte ptr [rbp - 52], dl
	mov rdx, rax
	shr rdx, 40
	mov byte ptr [rbp - 51], dl
	mov byte ptr [rbp - 50], cl
	mov ecx, eax
	shr ecx, 24
	mov byte ptr [rbp - 49], cl
	mov ecx, eax
	shr ecx, 16
	mov byte ptr [rbp - 48], cl
	mov byte ptr [rbp - 47], ah
	mov byte ptr [rbp - 46], al
	mov eax, dword ptr [rbp - 60]
	mov byte ptr [rbp - 45], r15b
	mov ecx, eax
	shr ecx, 8
	mov byte ptr [rbp - 44], cl
	mov byte ptr [rbp - 43], al
	mov byte ptr [rbp - 42], bh
	mov byte ptr [rbp - 41], bl
	mov dword ptr [rbp - 100], ecx
	mov rdx, qword ptr [r13 + 552]
	.byte 0x67,0xe8,0x19,0x43,0xff,0xff
	lea r15, [rip + br_hmac_update]
	lea rsi, [rbp - 53]
	mov edx, 13
	mov rdi, r12
	call r15
	mov rax, r15
	mov r15, qword ptr [rbp - 80]
	mov rdi, r12
	mov rdx, rbx
	mov rsi, r15
	call rax
	lea rsi, [r15 + rbx]
	mov rdi, r12
	.byte 0x67,0xe8,0x84,0x43,0xff,0xff
	add rbx, qword ptr [r13 + 552]
	lea rax, [r14 - 1]
	mov r12, r14
	and rax, rbx
	lea rdi, [r15 + rbx]
	mov qword ptr [rbp - 72], rbx
	sub r14, rax
	lea eax, [r14 - 1]
	mov rdx, r14
	movzx esi, al
	call qword ptr [rip + memset_ptr]
	xor eax, eax
	cmp dword ptr [r13 + 576], 0
	mov rsi, r13
	mov r13, qword ptr [rbp - 96]
	mov rdi, qword ptr [rbp - 112]
	cmove r12, rax
	cmove r13, rax
	mov rax, qword ptr [rsi + 16]
	add rsi, 560
	mov rbx, r12
	add rbx, qword ptr [rbp - 72]
	lea r12, [r15 + r13]
	mov rdx, r12
	add rbx, r14
	mov rcx, rbx
	call qword ptr [rax + 24]
	mov eax, dword ptr [rbp - 104]
	mov rcx, r15
	mov rdx, r13
	mov byte ptr [r15 + r13 - 5], al
	mov eax, dword ptr [rbp - 100]
	mov byte ptr [r15 + r13 - 4], al
	mov eax, dword ptr [rbp - 60]
	mov byte ptr [r15 + r13 - 3], al
	mov byte ptr [rcx + rdx - 2], bh
	mov rdx, qword ptr [rbp - 88]
	mov rax, qword ptr [rbp - 120]
	mov byte ptr [r15 + r13 - 1], bl
	add rbx, r12
	sub rbx, rdx
	mov qword ptr [rax], rbx
	mov rax, rdx
	add rsp, 360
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
	.size cbc_encrypt, . - cbc_encrypt
.endif

// Sets up CBC encryption of records.
.ifndef FROM_C_out_cbc_init
	.section .text.out_cbc_init,"ax",@progbits
	.globl out_cbc_init
	.type out_cbc_init,@function
out_cbc_init:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	lea rax, [rip + online_crypto_data_a3adb8]
	mov r14, qword ptr [rbp + 16]
	mov r15, rsi
	mov rsi, rdx
	mov rbx, rdi
	mov rdx, rcx
	mov r12, r9
	mov r13, r8
	mov qword ptr [rdi], rax
	mov qword ptr [rdi + 8], 0
	add rdi, 16
	call qword ptr [r15 + 16]
	lea rdi, [rbx + 416]
	mov rsi, r13
	mov rdx, r12
	mov rcx, r14
	.byte 0x67,0xe8,0x6c,0x3e,0xff,0xff
	mov rax, qword ptr [rbp + 24]
	mov rsi, qword ptr [rbp + 32]
	lea rdi, [rbx + 560]
	mov qword ptr [rbx + 552], rax
	test rsi, rsi
	je .L1680fd
	mov edx, dword ptr [r15 + 8]
	call qword ptr [rip + memcpy_ptr]
	xor eax, eax
	jmp .L16810a
.L1680fd:
	vxorps xmm0, xmm0, xmm0
	mov eax, 1
	vmovups xmmword ptr [rdi], xmm0
.L16810a:
	mov dword ptr [rbx + 576], eax
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	int3
	.size out_cbc_init, . - out_cbc_init
.endif

// Constant time HMAC over data of secret length.
.ifndef FROM_C_br_hmac_outCT
	.section .text.br_hmac_outCT,"ax",@progbits
	.globl br_hmac_outCT
	.type br_hmac_outCT,@function
br_hmac_outCT:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 456
	vmovups ymm0, ymmword ptr [rdi]
	vmovups ymm1, ymmword ptr [rdi + 32]
	vmovups ymm2, ymmword ptr [rdi + 64]
	vmovups ymm3, ymmword ptr [rdi + 96]
	mov rbx, rcx
	mov eax, 285
	mov qword ptr [rbp - 56], rdx
	mov edx, 1800
	mov qword ptr [rbp - 88], rsi
	mov qword ptr [rbp - 136], rdi
	lea rsi, [rbp - 496]
	mov qword ptr [rbp - 128], r9
	mov qword ptr [rbp - 64], r8
	vmovups ymmword ptr [rbp - 432], ymm0
	vmovups ymmword ptr [rbp - 400], ymm1
	vmovups ymmword ptr [rbp - 368], ymm2
	vmovups ymmword ptr [rbp - 336], ymm3
	vmovups ymm0, ymmword ptr [rdi + 128]
	mov r12, qword ptr [rbp - 432]
	vmovups ymmword ptr [rbp - 304], ymm0
	vmovups ymm0, ymmword ptr [rdi + 160]
	vmovups ymmword ptr [rbp - 272], ymm0
	vmovups ymm0, ymmword ptr [rdi + 176]
	lea rdi, [rbp - 432]
	vmovups ymmword ptr [rbp - 256], ymm0
	mov ecx, dword ptr [r12 + 8]
	mov r15d, ecx
	bextr eax, ecx, eax
	mov dword ptr [rbp - 108], ecx
	shr r15d, 23
	lea r14d, [8*rax + 9]
	mov eax, 1
	and r15b, 15
	shlx r13, rax, r15
	bextr eax, ecx, edx
	mov qword ptr [rbp - 120], rax
	vzeroupper
	call qword ptr [r12 + 40]
	mov qword ptr [rbp - 72], r13
	add rbx, rax
	neg r13
	mov ecx, 4294967295
	mov qword ptr [rbp - 104], r12
	mov qword ptr [rbp - 80], rax
	and r13, rbx
	bzhi ecx, ecx, r15d
	mov rbx, r13
	mov dword ptr [rbp - 48], ecx
	sub rbx, rax
	jbe .L16826c
	mov r15, qword ptr [rbp - 88]
	lea rdi, [rbp - 432]
	mov rdx, rbx
	mov rsi, r15
	call qword ptr [r12 + 24]
	mov rdi, qword ptr [rbp - 56]
	mov rdx, qword ptr [rbp - 64]
	add r15, rbx
	mov rsi, r13
	mov qword ptr [rbp - 88], r15
	mov rax, rdi
	sub rdx, rbx
	sub rax, rbx
	mov qword ptr [rbp - 96], rax
	jmp .L16827b
.L16826c:
	mov rdi, qword ptr [rbp - 56]
	mov rdx, qword ptr [rbp - 64]
	mov rsi, rax
	mov qword ptr [rbp - 96], rdi
.L16827b:
	mov eax, dword ptr [rbp - 48]
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [rbp - 192], ymm0
	vmovups ymmword ptr [rbp - 224], ymm0
	and esi, eax
	add r14d, eax
	mov rax, qword ptr [rbp - 72]
	neg eax
	add r14d, esi
	lea ecx, [rdx + r14]
	and ecx, eax
	sub ecx, esi
	mov qword ptr [rbp - 64], rcx
	jne .L16832c
.L1682ae:
	mov r12, qword ptr [rbp - 104]
	lea rbx, [rbp - 432]
	mov rdi, rbx
	vzeroupper
	call qword ptr [r12 + 16]
	mov r14, qword ptr [rbp - 136]
	mov rdx, qword ptr [rbp - 72]
	mov rdi, rbx
	lea rsi, [r14 + 208]
	call qword ptr [r12 + 48]
	mov rdx, qword ptr [rbp - 120]
	lea r15, [rbp - 224]
	mov rdi, rbx
	mov rsi, r15
	call qword ptr [r12 + 24]
	mov rdi, rbx
	mov rsi, r15
	call qword ptr [r12 + 32]
	mov rdx, qword ptr [r14 + 272]
	mov rdi, qword ptr [rbp - 128]
	mov rsi, r15
	call qword ptr [rip + memcpy_ptr]
	mov rax, qword ptr [r14 + 272]
	add rsp, 456
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L16832c:
	mov r15, qword ptr [rbp - 80]
	xor ebx, ebx
	add r15, rdi
	mov rdi, qword ptr [rbp - 96]
	shl r15, 3
	mov qword ptr [rbp - 80], r15
	add r14d, edi
	and r14d, eax
	mov eax, esi
	not eax
	lea ecx, [r14 + rax]
	lea eax, [r14 + rax - 7]
	mov dword ptr [rbp - 56], eax
	mov rax, qword ptr [rbp - 72]
	add eax, -8
	mov dword ptr [rbp - 112], eax
	mov eax, ecx
	mov qword ptr [rbp - 144], rax
	mov eax, edi
	mov qword ptr [rbp - 160], rax
	mov eax, esi
	sub esi, r14d
	mov r14d, edi
	add esi, 8
	mov qword ptr [rbp - 152], rax
	jmp .L1683a6
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L168390:
	inc rbx
	dec r14d
	mov rdx, r13
	mov rsi, r15
	cmp qword ptr [rbp - 64], rbx
	je .L1682ae
.L1683a6:
	mov r8, qword ptr [rbp - 104]
	mov r13, rdx
	cmp rdx, rbx
	jbe .L1683c0
	mov rax, qword ptr [rbp - 88]
	movzx eax, byte ptr [rax + rbx]
	jmp .L1683c2
	.byte 0x0f,0x1f,0x40,0x00
.L1683c0:
	xor eax, eax
.L1683c2:
	mov rcx, qword ptr [rbp - 152]
	lea r12d, [rcx + rbx]
	and r12d, dword ptr [rbp - 48]
	mov ecx, r12d
	sub ecx, dword ptr [rbp - 112]
	jae .L1683e0
	xor ecx, ecx
	jmp .L1683fa
	nop dword ptr [rax]
.L1683e0:
	shl ecx, 3
	mov dl, 56
	sub dl, cl
	test dword ptr [rbp - 108], 1073741824
	movzx edx, dl
	cmove edx, ecx
	shrx rcx, qword ptr [rbp - 80], rdx
.L1683fa:
	cmp qword ptr [rbp - 160], rbx
	mov edi, dword ptr [rbp - 56]
	movzx eax, al
	mov edx, 128
	mov r15, rsi
	movzx ecx, cl
	cmove eax, edx
	lea edx, [rsi + rbx]
	mov esi, edi
	xor esi, ebx
	andn edx, esi, edx
	and esi, edi
	lea rdi, [rbp - 432]
	or esi, edx
	mov edx, 0
	cmovs ecx, edx
	mov edx, ebx
	xor edx, dword ptr [rbp - 96]
	andn esi, edx, r14d
	and edx, ebx
	or edx, esi
	mov edx, 1
	lea rsi, [rbp - 41]
	cmovns ecx, eax
	mov byte ptr [rbp - 41], cl
	vzeroupper
	call qword ptr [r8 + 24]
	cmp r12d, dword ptr [rbp - 48]
	jne .L168390
	mov rax, qword ptr [rbp - 104]
	lea r12, [rbp - 496]
	lea rdi, [rbp - 432]
	mov rsi, r12
	call qword ptr [rax + 40]
	xor edi, edi
	cmp qword ptr [rbp - 144], rbx
	mov rcx, qword ptr [rbp - 120]
	lea rsi, [rbp - 224]
	mov rdx, r12
	sete dil
	.byte 0x67,0xe8,0x25,0x1a,0xff,0xff
	jmp .L168390
	.size br_hmac_outCT, . - br_hmac_outCT
.endif

// Checks an incoming CCM record length.
.ifndef FROM_C_ccm_check_length
	.section .text.ccm_check_length,"ax",@progbits
	.globl ccm_check_length
	.type ccm_check_length,@function
ccm_check_length:
	mov rax, qword ptr [rdi + 280]
	lea rcx, [rax + 8]
	cmp rsi, rcx
	setae cl
	add rax, 16392
	cmp rsi, rax
	setbe al
	and al, cl
	movzx eax, al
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
	.size ccm_check_length, . - ccm_check_length
.endif

// Decrypts and verifies a CCM record.
.ifndef FROM_C_ccm_decrypt
	.section .text.ccm_decrypt,"ax",@progbits
	.globl ccm_decrypt
	.type ccm_decrypt,@function
ccm_decrypt:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 120
	mov eax, dword ptr [rdi + 272]
	mov rbx, qword ptr [r8]
	sub rbx, qword ptr [rdi + 280]
	mov r15, rcx
	mov r12, rdi
	lea r13, [rbp - 160]
	mov r14, r8
	add r15, 8
	mov dword ptr [rbp - 68], eax
	mov rax, qword ptr [rcx]
	add rbx, -8
	mov qword ptr [rbp - 64], rax
	mov rax, qword ptr [rdi + 8]
	lea rcx, [rax + 1]
	mov qword ptr [rdi + 8], rcx
	mov rdi, rax
	mov rcx, rax
	shr rdi, 56
	shr rcx, 32
	mov byte ptr [rbp - 53], dil
	mov rdi, rax
	shr rdi, 48
	mov byte ptr [rbp - 52], dil
	mov rdi, rax
	shr rdi, 40
	mov byte ptr [rbp - 51], dil
	mov byte ptr [rbp - 50], cl
	mov ecx, eax
	mov rdi, r13
	shr ecx, 24
	mov byte ptr [rbp - 49], cl
	mov ecx, eax
	shr ecx, 16
	mov byte ptr [rbp - 48], cl
	mov byte ptr [rbp - 47], ah
	mov byte ptr [rbp - 46], al
	mov byte ptr [rbp - 45], sil
	lea rsi, [r12 + 16]
	mov byte ptr [rbp - 44], dh
	mov byte ptr [rbp - 43], dl
	mov byte ptr [rbp - 42], bh
	mov byte ptr [rbp - 41], bl
	.byte 0x67,0xe8,0xf2,0x02,0x00,0x00
	mov r9, qword ptr [r12 + 280]
	lea rsi, [rbp - 68]
	mov edx, 12
	mov ecx, 13
	mov rdi, r13
	mov r8, rbx
	.byte 0x67,0xe8,0xe0,0x02,0x00,0x00
	lea rsi, [rbp - 53]
	mov edx, 13
	mov rdi, r13
	.byte 0x67,0xe8,0xae,0x04,0x00,0x00
	mov rdi, r13
	.byte 0x67,0xe8,0x65,0x05,0x00,0x00
	mov rdi, r13
	xor esi, esi
	mov rdx, r15
	mov rcx, rbx
	.byte 0x67,0xe8,0xb4,0x05,0x00,0x00
	lea rsi, [r15 + rbx]
	mov rdi, r13
	.byte 0x67,0xe8,0x37,0x09,0x00,0x00
	test eax, eax
	je .L1685e2
	mov qword ptr [r14], rbx
	jmp .L1685e5
.L1685e2:
	xor r15d, r15d
.L1685e5:
	mov rax, r15
	add rsp, 120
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
	.size ccm_decrypt, . - ccm_decrypt
.endif

// Sets up CCM decryption of records.
.ifndef FROM_C_in_ccm_init
	.section .text.in_ccm_init,"ax",@progbits
	.globl in_ccm_init
	.type in_ccm_init,@function
in_ccm_init:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov r14, r8
	lea r8, [rip + online_crypto_data_a3add8]
	mov rax, rsi
	mov rsi, rdx
	mov r15, rdi
	mov rdx, rcx
	mov rbx, r9
	mov qword ptr [rdi], r8
	mov qword ptr [rdi + 8], 0
	add rdi, 16
	call qword ptr [rax + 16]
	mov eax, dword ptr [r14]
	mov dword ptr [r15 + 272], eax
	mov qword ptr [r15 + 280], rbx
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
	int3
	int3
	int3
	int3
	.size in_ccm_init, . - in_ccm_init
.endif

// Computes the room for plaintext in a CCM record.
.ifndef FROM_C_ccm_max_plaintext
	.section .text.ccm_max_plaintext,"ax",@progbits
	.globl ccm_max_plaintext
	.type ccm_max_plaintext,@function
ccm_max_plaintext:
	mov rax, qword ptr [rsi]
	lea rcx, [rax + 8]
	mov qword ptr [rsi], rcx
	mov rsi, qword ptr [rdi + 280]
	mov rcx, qword ptr [rdx]
	add rsi, rax
	neg rsi
	lea rcx, [rcx + rsi - 8]
	mov esi, 16384
	cmp rcx, 16384
	cmovb rsi, rcx
	lea rax, [rsi + rax + 8]
	mov qword ptr [rdx], rax
	ret
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size ccm_max_plaintext, . - ccm_max_plaintext
.endif

// Encrypts and tags a CCM record.
.ifndef FROM_C_ccm_encrypt
	.section .text.ccm_encrypt,"ax",@progbits
	.globl ccm_encrypt
	.type ccm_encrypt,@function
ccm_encrypt:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 136
	mov eax, dword ptr [rdi + 272]
	mov r9d, edx
	mov rdx, qword ptr [r8]
	mov rbx, rcx
	lea r14, [rbp - 176]
	mov dword ptr [rbp - 64], esi
	mov r13, rdi
	mov qword ptr [rbp - 88], r8
	mov r15d, r9d
	mov dword ptr [rbp - 60], r9d
	shr r15d, 8
	mov dword ptr [rbp - 76], eax
	mov r12, rdx
	mov rax, qword ptr [rdi + 8]
	mov rcx, rax
	movbe qword ptr [rbp - 72], rax
	inc rcx
	mov qword ptr [rdi + 8], rcx
	mov rcx, rax
	shr rcx, 56
	mov byte ptr [rbp - 53], cl
	mov rcx, rax
	shr rcx, 48
	mov byte ptr [rbp - 52], cl
	mov rcx, rax
	shr rcx, 40
	mov byte ptr [rbp - 51], cl
	mov rcx, rax
	shr rcx, 32
	mov byte ptr [rbp - 50], cl
	mov ecx, eax
	shr ecx, 24
	mov byte ptr [rbp - 49], cl
	mov ecx, eax
	shr ecx, 16
	mov byte ptr [rbp - 48], cl
	mov byte ptr [rbp - 47], ah
	mov byte ptr [rbp - 46], al
	mov byte ptr [rbp - 45], sil
	lea rsi, [rdi + 16]
	mov rdi, r14
	mov byte ptr [rbp - 44], r15b
	mov byte ptr [rbp - 43], r9b
	mov byte ptr [rbp - 42], dh
	mov byte ptr [rbp - 41], dl
	.byte 0x67,0xe8,0x1a,0x01,0x00,0x00
	mov r9, qword ptr [r13 + 280]
	lea rsi, [rbp - 76]
	mov edx, 12
	mov ecx, 13
	mov rdi, r14
	mov r8, r12
	.byte 0x67,0xe8,0x09,0x01,0x00,0x00
	lea rsi, [rbp - 53]
	mov edx, 13
	mov rdi, r14
	.byte 0x67,0xe8,0xd7,0x02,0x00,0x00
	mov rdi, r14
	.byte 0x67,0xe8,0x8e,0x03,0x00,0x00
	mov rdi, r14
	mov esi, 1
	mov rdx, rbx
	mov rcx, r12
	.byte 0x67,0xe8,0xda,0x03,0x00,0x00
	lea rsi, [rbx + r12]
	mov rdi, r14
	.byte 0x67,0xe8,0xcd,0x06,0x00,0x00
	mov rsi, qword ptr [rbp - 72]
	mov rdx, qword ptr [r13 + 280]
	lea rax, [rbx - 13]
	mov qword ptr [rbx - 8], rsi
	mov esi, dword ptr [rbp - 64]
	lea rcx, [r12 + rdx + 8]
	lea rdx, [r12 + rdx + 13]
	mov byte ptr [rbx - 13], sil
	mov esi, dword ptr [rbp - 60]
	mov byte ptr [rbx - 12], r15b
	mov byte ptr [rbx - 11], sil
	mov rsi, qword ptr [rbp - 88]
	mov byte ptr [rbx - 10], ch
	mov byte ptr [rbx - 9], cl
	mov qword ptr [rsi], rdx
	add rsp, 136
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
	.size ccm_encrypt, . - ccm_encrypt
.endif

// Sets up CCM encryption of records.
.ifndef FROM_C_out_ccm_init
	.section .text.out_ccm_init,"ax",@progbits
	.globl out_ccm_init
	.type out_ccm_init,@function
out_ccm_init:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov r14, r8
	lea r8, [rip + online_crypto_data_a3adf8]
	mov rax, rsi
	mov rsi, rdx
	mov r15, rdi
	mov rdx, rcx
	mov rbx, r9
	mov qword ptr [rdi], r8
	mov qword ptr [rdi + 8], 0
	add rdi, 16
	call qword ptr [rax + 16]
	mov eax, dword ptr [r14]
	mov dword ptr [r15 + 272], eax
	mov qword ptr [r15 + 280], rbx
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
	int3
	int3
	int3
	int3
	.size out_ccm_init, . - out_ccm_init
.endif

// Binds a CCM context to a block cipher.
.ifndef FROM_C_br_ccm_init
	.section .text.br_ccm_init,"ax",@progbits
	.globl br_ccm_init
	.type br_ccm_init,@function
br_ccm_init:
	mov qword ptr [rdi], rsi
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
	.size br_ccm_init, . - br_ccm_init
.endif

// Starts a CCM computation with a nonce.
.ifndef FROM_C_br_ccm_reset
	.section .text.br_ccm_reset,"ax",@progbits
	.globl br_ccm_reset
	.type br_ccm_reset,@function
br_ccm_reset:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 56
	mov r12, rcx
	lea r10, [rdx - 14]
	xor eax, eax
	cmp r10, -7
	jb .L168a4a
	lea rcx, [r9 - 4]
	mov r14, rdx
	mov edx, r9d
	cmp rcx, 13
	setae cl
	or dl, cl
	test dl, 1
	jne .L168a4a
	mov r13d, 15
	xor eax, eax
	mov edx, 14
	lea ecx, [4*r9 + 248]
	mov rbx, rdi
	mov qword ptr [rdi + 80], r9
	lea rdi, [rbp - 79]
	mov qword ptr [rbp - 48], rsi
	mov r15, r8
	sub r13d, r14d
	test r12, r12
	setne al
	sub edx, r14d
	shl eax, 6
	or ecx, edx
	mov dword ptr [rbp - 52], edx
	mov rdx, r14
	or ecx, eax
	mov byte ptr [rbp - 80], cl
	call qword ptr [rip + memcpy_ptr]
	mov qword ptr [rbp - 88], r13
	neg r13
	xor edx, edx
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L168920:
	mov byte ptr [rbp + rdx - 65], r15b
	shr r15, 8
	dec rdx
	cmp r13, rdx
	jne .L168920
	xor eax, eax
	test r15, r15
	jne .L168a4a
	vxorps xmm0, xmm0, xmm0
	lea rsi, [rbx + 24]
	lea rdx, [rbp - 80]
	mov ecx, 16
	vmovups xmmword ptr [rbx + 24], xmm0
	mov rdi, qword ptr [rbx]
	mov rax, qword ptr [rdi]
	call qword ptr [rax + 48]
	mov rax, r12
	mov rdx, r12
	shr rax, 32
	jne .L168999
	cmp rdx, 65280
	jb .L1689e3
	mov eax, edx
	mov rsi, qword ptr [rbp - 48]
	mov word ptr [rbx + 56], 65279
	mov ecx, 61
	shr eax, 24
	mov byte ptr [rbx + 58], al
	mov eax, edx
	shr eax, 16
	mov byte ptr [rbx + 59], al
	mov byte ptr [rbx + 60], dh
	mov eax, 6
	jmp .L1689f9
.L168999:
	mov rcx, rdx
	mov word ptr [rbx + 56], 65535
	mov rsi, qword ptr [rbp - 48]
	shr rcx, 56
	mov byte ptr [rbx + 58], cl
	mov rcx, rdx
	shr rcx, 48
	mov byte ptr [rbx + 59], cl
	mov rcx, rdx
	shr rcx, 40
	mov byte ptr [rbx + 60], cl
	mov byte ptr [rbx + 61], al
	mov eax, edx
	mov ecx, 65
	shr eax, 24
	mov byte ptr [rbx + 62], al
	mov eax, edx
	shr eax, 16
	mov byte ptr [rbx + 63], al
	mov byte ptr [rbx + 64], dh
	mov eax, 10
	jmp .L1689f9
.L1689e3:
	mov rsi, qword ptr [rbp - 48]
	test rdx, rdx
	je .L168a59
	mov eax, 2
	mov ecx, 57
	mov byte ptr [rbx + 56], dh
.L1689f9:
	mov byte ptr [rbx + rcx], dl
.L1689fc:
	mov qword ptr [rbx + 72], rax
	mov eax, dword ptr [rbp - 52]
	lea rdi, [rbx + 9]
	mov rdx, r14
	lea r15, [rbx + 8]
	mov byte ptr [rbx + 8], al
	call qword ptr [rip + memcpy_ptr]
	mov edx, dword ptr [rbp - 88]
	lea rdi, [rbx + r14 + 9]
	xor esi, esi
	call qword ptr [rip + memset_ptr]
	vxorps xmm0, xmm0, xmm0
	lea rdx, [rbx + 40]
	mov ecx, 16
	mov rsi, r15
	vmovups xmmword ptr [rbx + 40], xmm0
	mov rdi, qword ptr [rbx]
	mov rax, qword ptr [rdi]
	call qword ptr [rax + 40]
	mov eax, 1
.L168a4a:
	add rsp, 56
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L168a59:
	xor eax, eax
	jmp .L1689fc
	int3
	int3
	int3
	.size br_ccm_reset, . - br_ccm_reset
.endif

// Feeds additional authenticated data.
.ifndef FROM_C_br_ccm_aad_inject
	.section .text.br_ccm_aad_inject,"ax",@progbits
	.globl br_ccm_aad_inject
	.type br_ccm_aad_inject,@function
br_ccm_aad_inject:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov r12, qword ptr [rdi + 72]
	mov r14, rsi
	mov rbx, rdi
	test r12, r12
	je .L168aa4
	mov r13d, 16
	mov r15, rdx
	lea rdi, [rbx + r12 + 56]
	sub r13, r12
	sub r15, r13
	jae .L168aa9
	mov rsi, r14
	mov r14, rdx
	call qword ptr [rip + memcpy_ptr]
	add r12, r14
	jmp .L168b02
.L168aa4:
	mov r15, rdx
	jmp .L168ad1
.L168aa9:
	mov rsi, r14
	mov rdx, r13
	lea r12, [rbx + 56]
	call qword ptr [rip + memcpy_ptr]
	mov rdi, qword ptr [rbx]
	lea rsi, [rbx + 24]
	mov ecx, 16
	mov rdx, r12
	add r14, r13
	mov rax, qword ptr [rdi]
	call qword ptr [rax + 48]
.L168ad1:
	mov rdi, qword ptr [rbx]
	mov r12d, r15d
	and r15, -16
	lea rsi, [rbx + 24]
	mov rdx, r14
	mov rcx, r15
	and r12d, 15
	mov rax, qword ptr [rdi]
	call qword ptr [rax + 48]
	add r15, r14
	lea rdi, [rbx + 56]
	mov rdx, r12
	mov rsi, r15
	call qword ptr [rip + memcpy_ptr]
.L168b02:
	mov qword ptr [rbx + 72], r12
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
	.size br_ccm_aad_inject, . - br_ccm_aad_inject
.endif

// Ends the additional data.
.ifndef FROM_C_br_ccm_flip
	.section .text.br_ccm_flip,"ax",@progbits
	.globl br_ccm_flip
	.type br_ccm_flip,@function
br_ccm_flip:
	mov rcx, qword ptr [rdi + 72]
	test rcx, rcx
	je .L168b70
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov edx, 16
	lea rax, [rdi + rcx + 56]
	lea rbx, [rdi + 56]
	mov r14, rdi
	xor esi, esi
	sub rdx, rcx
	mov rdi, rax
	call qword ptr [rip + memset_ptr]
	mov rdi, qword ptr [r14]
	lea rsi, [r14 + 24]
	mov ecx, 16
	mov rdx, rbx
	mov rax, qword ptr [rdi]
	call qword ptr [rax + 48]
	mov qword ptr [r14 + 72], 0
	pop rbx
	pop r14
	pop rbp
.L168b70:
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
	.size br_ccm_flip, . - br_ccm_flip
.endif

// Encrypts or decrypts CCM data.
.ifndef FROM_C_br_ccm_run
	.section .text.br_ccm_run,"ax",@progbits
	.globl br_ccm_run
	.type br_ccm_run,@function
br_ccm_run:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov r15, qword ptr [rdi + 72]
	mov r12, rcx
	mov r14, rdx
	mov r13d, esi
	mov rbx, rdi
	test r15, r15
	je .L168dc0
	mov eax, 16
	sub rax, r15
	cmp rax, r12
	cmovae rax, r12
	test r13d, r13d
	je .L168bf5
	test rax, rax
	je .L168d94
	lea rcx, [rbx + r15 + 56]
	cmp rax, 8
	jb .L168bee
	lea rdx, [rbx + r15]
	lea rsi, [r14 + rax]
	cmp rcx, rsi
	lea rdx, [rax + rdx + 56]
	setb sil
	cmp r14, rdx
	setb dl
	test sil, dl
	je .L168c2f
.L168bee:
	xor edx, edx
	jmp .L168d7b
.L168bf5:
	test rax, rax
	je .L168d94
	lea rcx, [rbx + r15 + 56]
	cmp rax, 8
	jb .L168c28
	lea rsi, [rbx + r15]
	lea rdx, [r14 + rax]
	lea rsi, [rax + rsi + 56]
	cmp r14, rsi
	setb sil
	cmp rcx, rdx
	setb dl
	test sil, dl
	je .L168c39
.L168c28:
	xor edx, edx
	jmp .L168d5b
.L168c2f:
	cmp rax, 64
	jae .L168c4a
	xor edx, edx
	jmp .L168caa
.L168c39:
	cmp rax, 64
	jae .L168ce1
	xor edx, edx
	jmp .L168d32
.L168c4a:
	mov rdx, rax
	lea rsi, [r15 + rbx + 88]
	xor edi, edi
	and rdx, -64
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L168c60:
	vmovups ymm0, ymmword ptr [r14 + rdi]
	vmovups ymm1, ymmword ptr [r14 + rdi + 32]
	vxorps ymm2, ymm0, ymmword ptr [rsi + rdi - 32]
	vmovups ymmword ptr [rsi + rdi - 32], ymm0
	vxorps ymm0, ymm1, ymmword ptr [rsi + rdi]
	vmovups ymmword ptr [rsi + rdi], ymm1
	vmovups ymmword ptr [r14 + rdi], ymm2
	vmovups ymmword ptr [r14 + rdi + 32], ymm0
	add rdi, 64
	cmp rdx, rdi
	jne .L168c60
	cmp rax, rdx
	je .L168d94
	test al, 56
	je .L168d7b
.L168caa:
	mov rsi, rdx
	mov rdx, rax
	and rdx, -8
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L168cc0:
	mov rdi, qword ptr [r14 + rsi]
	mov r8, qword ptr [rcx + rsi]
	xor r8, rdi
	mov qword ptr [rcx + rsi], rdi
	mov qword ptr [r14 + rsi], r8
	add rsi, 8
	cmp rdx, rsi
	jne .L168cc0
	jmp .L168d76
.L168ce1:
	mov rdx, rax
	lea rsi, [r15 + rbx + 88]
	xor edi, edi
	and rdx, -64
	nop
.L168cf0:
	vmovups ymm0, ymmword ptr [r14 + rdi]
	vmovups ymm1, ymmword ptr [r14 + rdi + 32]
	vxorps ymm0, ymm0, ymmword ptr [rsi + rdi - 32]
	vxorps ymm1, ymm1, ymmword ptr [rsi + rdi]
	vmovups ymmword ptr [r14 + rdi], ymm0
	vmovups ymmword ptr [r14 + rdi + 32], ymm1
	vmovups ymmword ptr [rsi + rdi - 32], ymm0
	vmovups ymmword ptr [rsi + rdi], ymm1
	add rdi, 64
	cmp rdx, rdi
	jne .L168cf0
	cmp rax, rdx
	je .L168d94
	test al, 56
	je .L168d5b
.L168d32:
	mov rsi, rdx
	mov rdx, rax
	and rdx, -8
	.byte 0x0f,0x1f,0x40,0x00
.L168d40:
	mov rdi, qword ptr [r14 + rsi]
	xor rdi, qword ptr [rcx + rsi]
	mov qword ptr [r14 + rsi], rdi
	mov qword ptr [rcx + rsi], rdi
	add rsi, 8
	cmp rdx, rsi
	jne .L168d40
	jmp .L168d6f
.L168d5b:
	movzx esi, byte ptr [r14 + rdx]
	xor sil, byte ptr [rcx + rdx]
	mov byte ptr [r14 + rdx], sil
	mov byte ptr [rcx + rdx], sil
	inc rdx
.L168d6f:
	cmp rax, rdx
	jne .L168d5b
	jmp .L168d94
.L168d76:
	cmp rax, rdx
	je .L168d94
.L168d7b:
	movzx esi, byte ptr [r14 + rdx]
	movzx edi, byte ptr [rcx + rdx]
	xor dil, sil
	mov byte ptr [rcx + rdx], sil
	mov byte ptr [r14 + rdx], dil
	inc rdx
	jmp .L168d76
.L168d94:
	add r15, rax
	cmp r15, 16
	jb .L168e5e
	mov rdi, qword ptr [rbx]
	sub r12, rax
	add r14, rax
	lea rsi, [rbx + 24]
	lea rdx, [rbx + 56]
	mov ecx, 16
	mov rax, qword ptr [rdi]
	vzeroupper
	call qword ptr [rax + 48]
.L168dc0:
	mov rdi, qword ptr [rbx]
	mov r15, r12
	and r12, -16
	xor eax, eax
	test r13d, r13d
	lea rsi, [rbx + 8]
	lea rdx, [rbx + 24]
	mov rcx, r14
	setne al
	mov r8, r12
	mov r9, qword ptr [rdi]
	call qword ptr [r9 + 8*rax + 24]
	and r15, 15
	je .L168e5b
	vxorps xmm0, xmm0, xmm0
	add r14, r12
	lea r12, [rbx + 56]
	mov ecx, 16
	lea rsi, [rbx + 8]
	vmovups xmmword ptr [rbx + 56], xmm0
	mov rdx, r12
	mov rdi, qword ptr [rbx]
	mov rax, qword ptr [rdi]
	call qword ptr [rax + 40]
	xor eax, eax
	test r13d, r13d
	je .L168e40
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L168e20:
	movzx ecx, byte ptr [r14 + rax]
	movzx edx, byte ptr [r12 + rax]
	xor dl, cl
	mov byte ptr [r12 + rax], cl
	mov byte ptr [r14 + rax], dl
	inc rax
	cmp r15, rax
	jne .L168e20
	jmp .L168e5e
	.byte 0x66,0x90
.L168e40:
	movzx ecx, byte ptr [r14 + rax]
	xor cl, byte ptr [r12 + rax]
	mov byte ptr [r14 + rax], cl
	mov byte ptr [r12 + rax], cl
	inc rax
	cmp r15, rax
	jne .L168e40
	jmp .L168e5e
.L168e5b:
	xor r15d, r15d
.L168e5e:
	mov qword ptr [rbx + 72], r15
	add rsp, 8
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
	int3
	int3
	.size br_ccm_run, . - br_ccm_run
.endif

// Writes the CCM tag.
.ifndef FROM_C_br_ccm_get_tag
	.section .text.br_ccm_get_tag,"ax",@progbits
	.globl br_ccm_get_tag
	.type br_ccm_get_tag,@function
br_ccm_get_tag:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov rax, qword ptr [rdi + 72]
	mov r14, rsi
	mov rbx, rdi
	test rax, rax
	je .L168ec7
	mov edx, 16
	lea rdi, [rbx + rax + 56]
	xor esi, esi
	lea r15, [rbx + 56]
	sub rdx, rax
	call qword ptr [rip + memset_ptr]
	mov rdi, qword ptr [rbx]
	lea rsi, [rbx + 24]
	mov ecx, 16
	mov rdx, r15
	mov rax, qword ptr [rdi]
	call qword ptr [rax + 48]
.L168ec7:
	cmp qword ptr [rbx + 80], 0
	je .L168ee7
	xor eax, eax
.L168ed0:
	movzx ecx, byte ptr [rbx + rax + 40]
	xor byte ptr [rbx + rax + 24], cl
	inc rax
	mov rdx, qword ptr [rbx + 80]
	cmp rax, rdx
	jb .L168ed0
	jmp .L168ee9
.L168ee7:
	xor edx, edx
.L168ee9:
	lea rsi, [rbx + 24]
	mov rdi, r14
	call qword ptr [rip + memcpy_ptr]
	mov rax, qword ptr [rbx + 80]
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
	.size br_ccm_get_tag, . - br_ccm_get_tag
.endif

// Compares the CCM tag in constant time.
.ifndef FROM_C_br_ccm_check_tag
	.section .text.br_ccm_check_tag,"ax",@progbits
	.globl br_ccm_check_tag
	.type br_ccm_check_tag,@function
br_ccm_check_tag:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 16
	mov rax, qword ptr [rdi + 72]
	mov rbx, rsi
	mov r12, rdi
	test rax, rax
	je .L168f5f
	mov edx, 16
	lea rdi, [r12 + rax + 56]
	xor esi, esi
	lea r14, [r12 + 56]
	sub rdx, rax
	call qword ptr [rip + memset_ptr]
	mov rdi, qword ptr [r12]
	lea rsi, [r12 + 24]
	mov ecx, 16
	mov rdx, r14
	mov rax, qword ptr [rdi]
	call qword ptr [rax + 48]
.L168f5f:
	cmp qword ptr [r12 + 80], 0
	mov r15d, 1
	je .L1690f3
	xor eax, eax
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L168f80:
	movzx ecx, byte ptr [r12 + rax + 40]
	xor byte ptr [r12 + rax + 24], cl
	inc rax
	mov r14, qword ptr [r12 + 80]
	cmp rax, r14
	jb .L168f80
	add r12, 24
	lea rdi, [rbp - 48]
	mov rdx, r14
	mov rsi, r12
	call qword ptr [rip + memcpy_ptr]
	test r14, r14
	je .L1690f3
	cmp r14, 4
	jae .L168fc5
	xor r15d, r15d
	xor eax, eax
	jmp .L1690d6
.L168fc5:
	cmp r14, 32
	jae .L168fd5
	xor eax, eax
	xor r15d, r15d
	jmp .L169090
.L168fd5:
	mov rax, r14
	vpxor xmm0, xmm0, xmm0
	xor ecx, ecx
	vpxor xmm1, xmm1, xmm1
	vpxor xmm2, xmm2, xmm2
	vpxor xmm3, xmm3, xmm3
	and rax, -32
	.byte 0x66,0x90
.L168ff0:
	mov rsi, qword ptr [rbx + rcx + 8]
	xor rsi, qword ptr [rbp + rcx - 40]
	mov rdx, qword ptr [rbx + rcx]
	mov rdi, qword ptr [rbx + rcx + 16]
	mov r8, qword ptr [rbx + rcx + 24]
	xor rdx, qword ptr [rbp + rcx - 48]
	xor rdi, qword ptr [rbp + rcx - 32]
	xor r8, qword ptr [rbp + rcx - 24]
	add rcx, 32
	vmovq xmm5, rsi
	vmovq xmm4, rdx
	vmovq xmm6, rdi
	vmovq xmm7, r8
	vpmovzxbd ymm5, xmm5
	vpmovzxbd ymm4, xmm4
	vpmovzxbd ymm6, xmm6
	vpor ymm1, ymm1, ymm5
	vpmovzxbd ymm5, xmm7
	vpor ymm0, ymm0, ymm4
	vpor ymm2, ymm2, ymm6
	vpor ymm3, ymm3, ymm5
	cmp rax, rcx
	jne .L168ff0
	vpor ymm0, ymm1, ymm0
	vpor ymm0, ymm2, ymm0
	vpor ymm0, ymm3, ymm0
	vextracti128 xmm1, ymm0, 1
	vpor xmm0, xmm0, xmm1
	vpshufd xmm1, xmm0, 238
	vpor xmm0, xmm0, xmm1
	vpshufd xmm1, xmm0, 85
	vpor xmm0, xmm0, xmm1
	vmovd r15d, xmm0
	cmp r14, rax
	je .L1690ec
	test r14b, 28
	je .L1690d6
.L169090:
	vmovd xmm0, r15d
	mov rcx, rax
	mov rax, r14
	and rax, -4
	nop
.L1690a0:
	mov edx, dword ptr [rbx + rcx]
	xor edx, dword ptr [rbp + rcx - 48]
	add rcx, 4
	vmovd xmm1, edx
	vpmovzxbd xmm1, xmm1
	vpor xmm0, xmm0, xmm1
	cmp rax, rcx
	jne .L1690a0
	vpshufd xmm1, xmm0, 238
	vpor xmm0, xmm0, xmm1
	vpshufd xmm1, xmm0, 85
	vpor xmm0, xmm0, xmm1
	vmovd r15d, xmm0
	jmp .L1690e7
.L1690d6:
	movzx ecx, byte ptr [rbx + rax]
	xor cl, byte ptr [rbp + rax - 48]
	inc rax
	movzx ecx, cl
	or r15d, ecx
.L1690e7:
	cmp r14, rax
	jne .L1690d6
.L1690ec:
	dec r15d
	shr r15d, 31
.L1690f3:
	mov eax, r15d
	add rsp, 16
	pop rbx
	pop r12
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
	.size br_ccm_check_tag, . - br_ccm_check_tag
.endif

// Checks an incoming ChaCha20-Poly1305 record length.
.ifndef FROM_C_chapol_check_length
	.section .text.chapol_check_length,"ax",@progbits
	.globl chapol_check_length
	.type chapol_check_length,@function
chapol_check_length:
	add rsi, -16
	xor eax, eax
	cmp rsi, 16385
	setb al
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
	.size chapol_check_length, . - chapol_check_length
.endif

// Decrypts and verifies a ChaCha20-Poly1305 record.
.ifndef FROM_C_chapol_decrypt
	.section .text.chapol_decrypt,"ax",@progbits
	.globl chapol_decrypt
	.type chapol_decrypt,@function
chapol_decrypt:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 48
	mov r12, qword ptr [r8]
	mov byte ptr [rbp - 37], sil
	mov byte ptr [rbp - 36], dh
	mov byte ptr [rbp - 35], dl
	mov r15, rcx
	mov r14, r8
	mov rax, rdi
	lea rbx, [r12 - 16]
	mov byte ptr [rbp - 34], bh
	mov byte ptr [rbp - 33], bl
	mov rcx, qword ptr [rdi + 48]
	mov qword ptr [rbp - 64], rcx
	mov ecx, dword ptr [rdi + 56]
	mov dword ptr [rbp - 56], ecx
	mov rcx, qword ptr [rdi + 8]
	mov r11, rcx
	lea rdx, [rcx + 1]
	mov r10, rcx
	mov r9, rcx
	mov r8, rcx
	mov esi, ecx
	shr r11, 56
	mov qword ptr [rdi + 8], rdx
	shr r10, 48
	shr r9, 40
	mov edi, ecx
	shr r8, 32
	mov edx, ecx
	shr esi, 16
	vmovd xmm1, r11d
	vmovq xmm0, qword ptr [rbp - 60]
	shr edi, 24
	shr edx, 8
	mov byte ptr [rbp - 45], r11b
	mov byte ptr [rbp - 44], r10b
	mov byte ptr [rbp - 43], r9b
	mov byte ptr [rbp - 42], r8b
	mov byte ptr [rbp - 41], dil
	mov byte ptr [rbp - 40], sil
	mov byte ptr [rbp - 39], dl
	mov byte ptr [rbp - 38], cl
	vpinsrb xmm1, xmm1, r10d, 1
	vpinsrb xmm1, xmm1, r9d, 2
	vpinsrb xmm1, xmm1, r8d, 3
	vpinsrb xmm1, xmm1, edi, 4
	lea rdi, [rax + 16]
	vpinsrb xmm1, xmm1, esi, 5
	vpinsrb xmm1, xmm1, edx, 6
	vpinsrb xmm1, xmm1, ecx, 7
	vpxor xmm0, xmm0, xmm1
	vmovq qword ptr [rbp - 60], xmm0
	sub rsp, 8
	lea r10, [rbp - 80]
	lea rsi, [rbp - 64]
	lea r8, [rbp - 45]
	mov r9d, 13
	mov rdx, r15
	mov rcx, rbx
	push 0
	push qword ptr [rax + 64]
	push r10
	call qword ptr [rax + 72]
	add rsp, 32
	vmovdqu xmm0, xmmword ptr [r15 + r12 - 16]
	vpxor xmm0, xmm0, xmmword ptr [rbp - 80]
	vptest xmm0, xmm0
	je .L169246
	xor r15d, r15d
	jmp .L169249
.L169246:
	mov qword ptr [r14], rbx
.L169249:
	mov rax, r15
	add rsp, 48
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
	.size chapol_decrypt, . - chapol_decrypt
.endif

// Sets up ChaCha20-Poly1305 decryption.
.ifndef FROM_C_in_chapol_init
	.section .text.in_chapol_init,"ax",@progbits
	.globl in_chapol_init
	.type in_chapol_init,@function
in_chapol_init:
	lea rax, [rip + online_crypto_data_a3ae18]
	mov qword ptr [rdi], rax
	mov qword ptr [rdi + 8], 0
	mov qword ptr [rdi + 64], rsi
	mov qword ptr [rdi + 72], rdx
	vmovups ymm0, ymmword ptr [rcx]
	vmovups ymmword ptr [rdi + 16], ymm0
	mov rax, qword ptr [r8]
	mov qword ptr [rdi + 48], rax
	mov eax, dword ptr [r8 + 8]
	mov dword ptr [rdi + 56], eax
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
	.size in_chapol_init, . - in_chapol_init
.endif

// Computes the plaintext room in a record.
.ifndef FROM_C_chapol_max_plaintext
	.section .text.chapol_max_plaintext,"ax",@progbits
	.globl chapol_max_plaintext
	.type chapol_max_plaintext,@function
chapol_max_plaintext:
	mov rcx, qword ptr [rsi]
	mov rax, qword ptr [rdx]
	mov esi, 16384
	sub rax, rcx
	add rax, -16
	cmp rax, 16384
	cmovb rsi, rax
	add rsi, rcx
	mov qword ptr [rdx], rsi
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
	.size chapol_max_plaintext, . - chapol_max_plaintext
.endif

// Encrypts and tags a ChaCha20-Poly1305 record.
.ifndef FROM_C_chapol_encrypt
	.section .text.chapol_encrypt,"ax",@progbits
	.globl chapol_encrypt
	.type chapol_encrypt,@function
chapol_encrypt:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	mov rbx, qword ptr [r8]
	mov r13d, edx
	mov r12d, esi
	mov r15d, edx
	mov r14, rcx
	mov qword ptr [rbp - 80], r8
	mov rax, rdi
	shr r13d, 8
	mov byte ptr [rbp - 45], r12b
	mov byte ptr [rbp - 44], r13b
	mov byte ptr [rbp - 43], r15b
	mov byte ptr [rbp - 42], bh
	mov byte ptr [rbp - 41], bl
	lea r10, [r14 + rbx]
	mov rcx, qword ptr [rdi + 48]
	mov qword ptr [rbp - 72], rcx
	mov ecx, dword ptr [rdi + 56]
	mov dword ptr [rbp - 64], ecx
	mov rcx, qword ptr [rdi + 8]
	lea rdx, [rcx + 1]
	mov qword ptr [rdi + 8], rdx
	mov rdx, rcx
	add rdi, 16
	shr rdx, 56
	vmovq xmm1, qword ptr [rbp - 68]
	vmovd xmm0, edx
	mov byte ptr [rbp - 53], dl
	mov rdx, rcx
	shr rdx, 48
	mov byte ptr [rbp - 52], dl
	vpinsrb xmm0, xmm0, edx, 1
	mov rdx, rcx
	shr rdx, 40
	mov byte ptr [rbp - 51], dl
	vpinsrb xmm0, xmm0, edx, 2
	mov rdx, rcx
	shr rdx, 32
	mov byte ptr [rbp - 50], dl
	vpinsrb xmm0, xmm0, edx, 3
	mov edx, ecx
	shr edx, 24
	mov byte ptr [rbp - 49], dl
	vpinsrb xmm0, xmm0, edx, 4
	mov edx, ecx
	shr edx, 16
	mov byte ptr [rbp - 48], dl
	vpinsrb xmm0, xmm0, edx, 5
	mov edx, ecx
	shr edx, 8
	vpinsrb xmm0, xmm0, edx, 6
	mov byte ptr [rbp - 47], dl
	mov byte ptr [rbp - 46], cl
	vpinsrb xmm0, xmm0, ecx, 7
	vpxor xmm0, xmm1, xmm0
	vmovq qword ptr [rbp - 68], xmm0
	sub rsp, 8
	lea rsi, [rbp - 72]
	lea r8, [rbp - 53]
	mov r9d, 13
	mov rdx, r14
	mov rcx, rbx
	push 1
	push qword ptr [rax + 64]
	push r10
	call qword ptr [rax + 72]
	add rsp, 32
	lea ecx, [rbx + 16]
	mov rdx, r14
	mov byte ptr [r14 - 5], r12b
	mov byte ptr [r14 - 4], r13b
	mov byte ptr [r14 - 3], r15b
	add rbx, 21
	lea rax, [r14 - 5]
	mov byte ptr [rdx - 2], ch
	mov rdx, qword ptr [rbp - 80]
	mov byte ptr [r14 - 1], cl
	mov qword ptr [rdx], rbx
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
	int3
	int3
	int3
	.size chapol_encrypt, . - chapol_encrypt
.endif

// Sets up ChaCha20-Poly1305 encryption.
.ifndef FROM_C_out_chapol_init
	.section .text.out_chapol_init,"ax",@progbits
	.globl out_chapol_init
	.type out_chapol_init,@function
out_chapol_init:
	lea rax, [rip + online_crypto_data_a3ae38]
	mov qword ptr [rdi], rax
	mov qword ptr [rdi + 8], 0
	mov qword ptr [rdi + 64], rsi
	mov qword ptr [rdi + 72], rdx
	vmovups ymm0, ymmword ptr [rcx]
	vmovups ymmword ptr [rdi + 16], ymm0
	mov rax, qword ptr [r8]
	mov qword ptr [rdi + 48], rax
	mov eax, dword ptr [r8 + 8]
	mov dword ptr [rdi + 56], eax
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
	.size out_chapol_init, . - out_chapol_init
.endif

// Checks an incoming GCM record length.
.ifndef FROM_C_gcm_check_length
	.section .text.gcm_check_length,"ax",@progbits
	.globl gcm_check_length
	.type gcm_check_length,@function
gcm_check_length:
	add rsi, -24
	xor eax, eax
	cmp rsi, 16385
	setb al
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
	.size gcm_check_length, . - gcm_check_length
.endif

// Decrypts and verifies a GCM record.
.ifndef FROM_C_gcm_decrypt
	.section .text.gcm_decrypt,"ax",@progbits
	.globl gcm_decrypt
	.type gcm_decrypt,@function
gcm_decrypt:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 88
	mov rax, qword ptr [r8]
	mov qword ptr [rbp - 120], rcx
	lea r14, [rcx + 8]
	mov r13, rdi
	lea r12, [rbp - 96]
	vxorps xmm0, xmm0, xmm0
	mov qword ptr [rbp - 112], r8
	lea r15, [r13 + 284]
	mov qword ptr [rbp - 128], rax
	lea rbx, [rax - 24]
	mov rax, qword ptr [rdi + 8]
	lea rcx, [rax + 1]
	mov qword ptr [rdi + 8], rcx
	mov rdi, rax
	mov rcx, rax
	mov dword ptr [rbp - 80], 0
	mov dword ptr [rbp - 77], 0
	mov byte ptr [rbp - 73], 104
	vmovaps xmmword ptr [rbp - 96], xmm0
	shr rdi, 56
	shr rcx, 32
	mov byte ptr [rbp - 53], dil
	mov rdi, rax
	shr rdi, 48
	mov byte ptr [rbp - 52], dil
	mov rdi, rax
	shr rdi, 40
	mov byte ptr [rbp - 51], dil
	mov byte ptr [rbp - 50], cl
	mov ecx, eax
	mov rdi, r12
	shr ecx, 24
	mov byte ptr [rbp - 49], cl
	mov ecx, eax
	shr ecx, 16
	mov byte ptr [rbp - 48], cl
	mov byte ptr [rbp - 47], ah
	mov byte ptr [rbp - 46], al
	mov byte ptr [rbp - 45], sil
	mov byte ptr [rbp - 44], dh
	mov byte ptr [rbp - 43], dl
	mov rdx, rbx
	mov rcx, rbx
	lea eax, [8*rbx]
	mov rsi, r15
	mov byte ptr [rbp - 42], bh
	mov byte ptr [rbp - 41], bl
	shr rdx, 53
	shr rcx, 29
	mov byte ptr [rbp - 72], dl
	mov rdx, rbx
	shr rdx, 45
	mov byte ptr [rbp - 71], dl
	mov rdx, rbx
	shr rdx, 37
	mov byte ptr [rbp - 70], dl
	mov byte ptr [rbp - 69], cl
	mov ecx, ebx
	lea rdx, [rbp - 53]
	shr ecx, 21
	mov byte ptr [rbp - 68], cl
	mov ecx, ebx
	shr ecx, 13
	mov byte ptr [rbp - 67], cl
	mov ecx, ebx
	shr ecx, 5
	mov byte ptr [rbp - 66], cl
	mov ecx, 13
	mov byte ptr [rbp - 65], al
	call qword ptr [r13 + 272]
	mov rdi, r12
	mov rsi, r15
	mov rdx, r14
	mov rcx, rbx
	call qword ptr [r13 + 272]
	lea rdx, [rbp - 80]
	mov ecx, 16
	mov rdi, r12
	mov rsi, r15
	call qword ptr [r13 + 272]
	mov eax, dword ptr [r13 + 280]
	mov r12, qword ptr [rbp - 120]
	lea r15, [r13 + 16]
	lea rsi, [rbp - 80]
	mov edx, 2
	mov rcx, r14
	mov r8, rbx
	mov qword ptr [rbp - 104], r14
	mov rdi, r15
	mov dword ptr [rbp - 80], eax
	mov rax, qword ptr [r12]
	mov qword ptr [rbp - 76], rax
	mov rax, qword ptr [r13 + 16]
	call qword ptr [rax + 24]
	mov rax, qword ptr [r13 + 16]
	mov r8d, 16
	mov rdi, r15
	lea rsi, [rbp - 80]
	mov edx, 1
	lea rcx, [rbp - 96]
	call qword ptr [rax + 24]
	mov rax, qword ptr [rbp - 128]
	vmovdqu xmm0, xmmword ptr [r12 + rax - 16]
	vpxor xmm0, xmm0, xmmword ptr [rbp - 96]
	vptest xmm0, xmm0
	je .L169616
	xor eax, eax
	jmp .L169621
.L169616:
	mov rax, qword ptr [rbp - 112]
	mov qword ptr [rax], rbx
	mov rax, qword ptr [rbp - 104]
.L169621:
	add rsp, 88
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size gcm_decrypt, . - gcm_decrypt
.endif

// Sets up GCM decryption of records.
.ifndef FROM_C_in_gcm_init
	.section .text.in_gcm_init,"ax",@progbits
	.globl in_gcm_init
	.type in_gcm_init,@function
in_gcm_init:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	lea rax, [rip + online_crypto_data_a3ae58]
	lea r13, [rdi + 16]
	mov rbx, rsi
	mov rsi, rdx
	mov r14, rdi
	mov rdx, rcx
	mov r15, r9
	mov r12, r8
	mov qword ptr [rdi], rax
	mov qword ptr [rdi + 8], 0
	mov rdi, r13
	call qword ptr [rbx + 16]
	mov qword ptr [r14 + 272], r12
	vxorps xmm0, xmm0, xmm0
	lea rsi, [rbp - 56]
	mov r8d, 16
	mov rdi, r13
	xor edx, edx
	mov eax, dword ptr [r15]
	mov dword ptr [r14 + 280], eax
	vmovups xmmword ptr [r14 + 284], xmm0
	add r14, 284
	mov dword ptr [rbp - 48], 0
	mov qword ptr [rbp - 56], 0
	mov rcx, r14
	call qword ptr [rbx + 24]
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
	int3
	int3
	.size in_gcm_init, . - in_gcm_init
.endif

// Computes the plaintext room in a GCM record.
.ifndef FROM_C_gcm_max_plaintext
	.section .text.gcm_max_plaintext,"ax",@progbits
	.globl gcm_max_plaintext
	.type gcm_max_plaintext,@function
gcm_max_plaintext:
	mov rax, qword ptr [rsi]
	lea rcx, [rax + 8]
	mov qword ptr [rsi], rcx
	mov esi, 16384
	mov rcx, qword ptr [rdx]
	sub rcx, rax
	add rcx, -24
	cmp rcx, 16384
	cmovb rsi, rcx
	lea rax, [rsi + rax + 8]
	mov qword ptr [rdx], rax
	ret
	int3
	int3
	int3
	.size gcm_max_plaintext, . - gcm_max_plaintext
.endif

// Encrypts and tags a GCM record.
.ifndef FROM_C_gcm_encrypt
	.section .text.gcm_encrypt,"ax",@progbits
	.globl gcm_encrypt
	.type gcm_encrypt,@function
gcm_encrypt:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 88
	vxorps xmm0, xmm0, xmm0
	mov rbx, qword ptr [r8]
	lea r14, [rdi + 16]
	lea r12, [rbp - 80]
	mov qword ptr [rbp - 104], r8
	mov dword ptr [rbp - 84], edx
	mov dword ptr [rbp - 88], esi
	mov r13, rdi
	mov edx, 2
	mov r15, rcx
	vmovaps xmmword ptr [rbp - 128], xmm0
	mov rsi, r12
	mov rax, qword ptr [rdi + 8]
	mov r8, rbx
	movbe qword ptr [rcx - 8], rax
	mov eax, dword ptr [rdi + 280]
	mov dword ptr [rbp - 80], eax
	mov rax, qword ptr [rcx - 8]
	mov qword ptr [rbp - 76], rax
	mov rax, qword ptr [rdi + 16]
	mov rdi, r14
	call qword ptr [rax + 24]
	mov rax, qword ptr [r13 + 16]
	lea rcx, [rbp - 128]
	mov r8d, 16
	mov rdi, r14
	mov rsi, r12
	mov edx, 1
	call qword ptr [rax + 24]
	mov rax, qword ptr [r13 + 8]
	lea r14, [r15 + rbx]
	lea r12, [r13 + 284]
	vxorps xmm0, xmm0, xmm0
	mov rdi, r14
	mov rsi, r12
	mov rdx, rax
	lea rcx, [rax + 1]
	shr rdx, 56
	mov qword ptr [r13 + 8], rcx
	mov rcx, rax
	mov dword ptr [rbp - 80], 0
	mov dword ptr [rbp - 77], 0
	mov byte ptr [rbp - 73], 104
	mov byte ptr [rbp - 53], dl
	mov rdx, rax
	shr rcx, 32
	shr rdx, 48
	mov byte ptr [rbp - 52], dl
	mov rdx, rax
	shr rdx, 40
	mov byte ptr [rbp - 51], dl
	mov byte ptr [rbp - 50], cl
	mov ecx, eax
	mov rdx, rbx
	shr ecx, 24
	shr rdx, 53
	mov byte ptr [rbp - 49], cl
	mov ecx, eax
	mov byte ptr [rbp - 72], dl
	mov rdx, rbx
	shr ecx, 16
	shr rdx, 45
	mov byte ptr [rbp - 48], cl
	mov byte ptr [rbp - 47], ah
	mov byte ptr [rbp - 46], al
	mov eax, dword ptr [rbp - 88]
	mov byte ptr [rbp - 71], dl
	mov rdx, rbx
	shr rdx, 37
	mov byte ptr [rbp - 70], dl
	lea rdx, [rbp - 53]
	mov byte ptr [rbp - 45], al
	mov eax, dword ptr [rbp - 84]
	mov ecx, eax
	shr ecx, 8
	mov byte ptr [rbp - 44], cl
	mov dword ptr [rbp - 92], ecx
	mov rcx, rbx
	mov byte ptr [rbp - 43], al
	lea eax, [8*rbx]
	mov byte ptr [rbp - 42], bh
	mov byte ptr [rbp - 41], bl
	shr rcx, 29
	mov byte ptr [rbp - 69], cl
	mov ecx, ebx
	shr ecx, 21
	mov byte ptr [rbp - 68], cl
	mov ecx, ebx
	shr ecx, 13
	mov byte ptr [rbp - 67], cl
	mov ecx, ebx
	shr ecx, 5
	mov byte ptr [rbp - 66], cl
	mov ecx, 13
	mov byte ptr [rbp - 65], al
	vmovups xmmword ptr [r15 + rbx], xmm0
	call qword ptr [r13 + 272]
	mov rdi, r14
	mov rsi, r12
	mov rdx, r15
	mov rcx, rbx
	call qword ptr [r13 + 272]
	lea rdx, [rbp - 80]
	mov ecx, 16
	mov rdi, r14
	mov rsi, r12
	call qword ptr [r13 + 272]
	vmovups xmm0, xmmword ptr [r15 + rbx]
	mov ecx, dword ptr [rbp - 88]
	mov rdx, r15
	lea rax, [r15 - 13]
	vxorps xmm0, xmm0, xmmword ptr [rbp - 128]
	vmovups xmmword ptr [r15 + rbx], xmm0
	mov byte ptr [r15 - 13], cl
	mov ecx, dword ptr [rbp - 92]
	mov byte ptr [r15 - 12], cl
	mov ecx, dword ptr [rbp - 84]
	mov byte ptr [r15 - 11], cl
	lea ecx, [rbx + 24]
	add rbx, 29
	mov byte ptr [rdx - 10], ch
	mov rdx, qword ptr [rbp - 104]
	mov byte ptr [r15 - 9], cl
	mov qword ptr [rdx], rbx
	add rsp, 88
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
	.size gcm_encrypt, . - gcm_encrypt
.endif

// Sets up GCM encryption of records.
.ifndef FROM_C_out_gcm_init
	.section .text.out_gcm_init,"ax",@progbits
	.globl out_gcm_init
	.type out_gcm_init,@function
out_gcm_init:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	lea rax, [rip + online_crypto_data_a3ae78]
	lea r13, [rdi + 16]
	mov rbx, rsi
	mov rsi, rdx
	mov r14, rdi
	mov rdx, rcx
	mov r15, r9
	mov r12, r8
	mov qword ptr [rdi], rax
	mov qword ptr [rdi + 8], 0
	mov rdi, r13
	call qword ptr [rbx + 16]
	mov qword ptr [r14 + 272], r12
	vxorps xmm0, xmm0, xmm0
	lea rsi, [rbp - 56]
	mov r8d, 16
	mov rdi, r13
	xor edx, edx
	mov eax, dword ptr [r15]
	mov dword ptr [r14 + 280], eax
	vmovups xmmword ptr [r14 + 284], xmm0
	add r14, 284
	mov dword ptr [rbp - 48], 0
	mov qword ptr [rbp - 56], 0
	mov rcx, r14
	call qword ptr [rbx + 24]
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
	int3
	int3
	.size out_gcm_init, . - out_gcm_init
.endif

// Sets up AES CBC decryption, 64 bit version.
.ifndef FROM_C_br_aes_ct64_cbcdec_init
	.section .text.br_aes_ct64_cbcdec_init,"ax",@progbits
	.globl br_aes_ct64_cbcdec_init
	.type br_aes_ct64_cbcdec_init,@function
br_aes_ct64_cbcdec_init:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	lea rax, [rip + online_crypto_data_a3ae98]
	mov rbx, rdi
	mov qword ptr [rdi], rax
	add rdi, 8
	.byte 0x67,0xe8,0xc3,0x09,0x00,0x00
	mov dword ptr [rbx + 248], eax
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
	.size br_aes_ct64_cbcdec_init, . - br_aes_ct64_cbcdec_init
.endif

.ifndef FROM_C_function_1699c0
	.section .text.function_1699c0,"ax",@progbits
	.globl function_1699c0
	.type function_1699c0,@function
function_1699c0:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 1192
	mov rbx, rsi
	mov esi, dword ptr [rdi + 248]
	mov r14, rdx
	mov qword ptr [rbp - 208], rdi
	lea rdx, [rdi + 8]
	lea rdi, [rbp - 1232]
	mov r15, rcx
	.byte 0x67,0xe8,0x85,0x0c,0x00,0x00
	lea rdi, [rbp - 128]
	mov esi, 4
	mov rdx, rbx
	mov qword ptr [rbp - 200], rbx
	.byte 0x67,0xe8,0x5c,0x11,0xff,0xff
	test r15, r15
	je .L169d01
	lea r13, [rbp - 112]
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L169a30:
	cmp r15, 64
	mov esi, 64
	lea r12, [rbp - 272]
	mov rdx, r14
	cmovb rsi, r15
	mov rdi, r12
	shr esi, 2
	.byte 0x67,0xe8,0x1d,0x11,0xff,0xff
	mov rdx, r12
	lea r12, [rip + br_aes_ct64_interleave_in]
	lea rbx, [rbp - 192]
	lea rsi, [rbp - 160]
	mov rdi, rbx
	call r12
	lea rdi, [rbp - 184]
	lea rsi, [rbp - 152]
	lea rdx, [rbp - 256]
	call r12
	lea rdi, [rbp - 176]
	lea rsi, [rbp - 144]
	lea rdx, [rbp - 240]
	call r12
	lea rdi, [rbp - 168]
	lea rsi, [rbp - 136]
	lea rdx, [rbp - 224]
	call r12
	lea r12, [rip + br_aes_ct64_ortho]
	mov rdi, rbx
	call r12
	mov rax, qword ptr [rbp - 208]
	lea rsi, [rbp - 1232]
	mov rdx, rbx
	mov edi, dword ptr [rax + 248]
	.byte 0x67,0xe8,0x1d,0x1f,0x00,0x00
	mov rdi, rbx
	call r12
	mov rsi, qword ptr [rbp - 192]
	mov rdx, qword ptr [rbp - 160]
	lea rbx, [rip + br_aes_ct64_interleave_out]
	mov rdi, r13
	call rbx
	mov rsi, qword ptr [rbp - 184]
	mov rdx, qword ptr [rbp - 152]
	lea rdi, [rbp - 96]
	call rbx
	mov rsi, qword ptr [rbp - 176]
	mov rdx, qword ptr [rbp - 144]
	lea rdi, [rbp - 80]
	call rbx
	mov rsi, qword ptr [rbp - 168]
	mov rdx, qword ptr [rbp - 136]
	lea rdi, [rbp - 64]
	call rbx
	vmovaps xmm0, xmmword ptr [rbp - 112]
	vxorps xmm0, xmm0, xmmword ptr [rbp - 128]
	vmovaps xmmword ptr [rbp - 112], xmm0
	cmp r15, 64
	jb .L169baf
	vmovups ymm0, ymmword ptr [rbp - 96]
	lea rax, [rbp - 224]
	mov edx, 16
	mov rdi, r14
	mov rsi, r13
	vxorps ymm0, ymm0, ymmword ptr [rbp - 272]
	vmovaps xmm1, xmmword ptr [rax]
	vmovups ymmword ptr [rbp - 96], ymm0
	vmovaps xmmword ptr [rbp - 128], xmm1
	vmovaps xmm0, xmmword ptr [rbp - 64]
	vxorps xmm0, xmm0, xmmword ptr [rbp - 240]
	vmovaps xmmword ptr [rbp - 64], xmm0
	vzeroupper
	.byte 0x67,0xe8,0xd4,0x10,0xff,0xff
	add r14, 64
	add r15, -64
	jne .L169a30
	jmp .L169d01
.L169baf:
	mov rdx, r15
	shr rdx, 2
	cmp r15, 20
	jb .L169ce3
	cmp rdx, 6
	mov eax, 5
	mov esi, 4
	cmovae rax, rdx
	add rax, -4
	cmp rax, 4
	jb .L169cd0
	cmp rax, 32
	jae .L169bed
	xor ecx, ecx
	jmp .L169c7a
.L169bed:
	mov rcx, rax
	mov esi, 5
	and rcx, -32
	cmp rdx, 6
	cmovae rsi, rdx
	xor edi, edi
	add rsi, -4
	and rsi, -32
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L169c10:
	vmovups ymm0, ymmword ptr [rbp + 4*rdi - 96]
	vmovups ymm1, ymmword ptr [rbp + 4*rdi - 64]
	vmovups ymm2, ymmword ptr [rbp + 4*rdi - 32]
	vmovups ymm3, ymmword ptr [rbp + 4*rdi]
	vxorps ymm0, ymm0, ymmword ptr [rbp + 4*rdi - 272]
	vxorps ymm1, ymm1, ymmword ptr [rbp + 4*rdi - 240]
	vxorps ymm2, ymm2, ymmword ptr [rbp + 4*rdi - 208]
	vxorps ymm3, ymm3, ymmword ptr [rbp + 4*rdi - 176]
	vmovups ymmword ptr [rbp + 4*rdi - 96], ymm0
	vmovups ymmword ptr [rbp + 4*rdi - 64], ymm1
	vmovups ymmword ptr [rbp + 4*rdi - 32], ymm2
	vmovups ymmword ptr [rbp + 4*rdi], ymm3
	add rdi, 32
	cmp rsi, rdi
	jne .L169c10
	cmp rax, rcx
	je .L169ce3
	test al, 28
	je .L169d29
.L169c7a:
	mov rdi, rax
	mov r8d, 5
	and rdi, -4
	cmp rdx, 6
	cmovae r8, rdx
	lea rsi, [rdi + 4]
	add r8, -4
	and r8, -4
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L169ca0:
	vmovaps xmm0, xmmword ptr [rbp + 4*rcx - 96]
	vxorps xmm0, xmm0, xmmword ptr [rbp + 4*rcx - 272]
	vmovaps xmmword ptr [rbp + 4*rcx - 96], xmm0
	add rcx, 4
	cmp r8, rcx
	jne .L169ca0
	cmp rax, rdi
	je .L169ce3
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L169cd0:
	mov eax, dword ptr [rbp + 4*rsi - 288]
	xor dword ptr [rbp + 4*rsi - 112], eax
	inc rsi
	cmp rsi, rdx
	jb .L169cd0
.L169ce3:
	vmovups xmm0, xmmword ptr [rbp + 4*rdx - 288]
	lea rsi, [rbp - 112]
	mov rdi, r14
	vmovaps xmmword ptr [rbp - 128], xmm0
	vzeroupper
	.byte 0x67,0xe8,0x6f,0x0f,0xff,0xff
.L169d01:
	mov rdi, qword ptr [rbp - 200]
	lea rsi, [rbp - 128]
	mov edx, 4
	.byte 0x67,0xe8,0x59,0x0f,0xff,0xff
	add rsp, 1192
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L169d29:
	or rcx, 4
	mov rsi, rcx
	jmp .L169cd0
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
	.size function_1699c0, . - function_1699c0
.endif

// Bitsliced AES S-box on 64 bit words.
.ifndef FROM_C_br_aes_ct64_bitslice_Sbox
	.section .text.br_aes_ct64_bitslice_Sbox,"ax",@progbits
	.globl br_aes_ct64_bitslice_Sbox
	.type br_aes_ct64_bitslice_Sbox,@function
br_aes_ct64_bitslice_Sbox:
	push rbp
	push r15
	push r14
	push r13
	push r12
	push rbx
	mov rcx, rdi
	mov rdx, qword ptr [rdi + 56]
	mov rax, qword ptr [rdi + 48]
	mov rdi, qword ptr [rdi + 32]
	mov r14, qword ptr [rcx + 16]
	mov r9, qword ptr [rcx + 8]
	mov r8, rcx
	mov rsi, qword ptr [rcx]
	mov r12, qword ptr [r8 + 40]
	mov qword ptr [rsp - 8], r8
	mov qword ptr [rsp - 80], rdx
	mov r15, r9
	mov r11, r14
	mov rcx, r14
	mov qword ptr [rsp - 88], rsi
	xor r15, rdx
	xor r11, rdx
	xor rcx, rdi
	xor r12, rax
	mov rbx, r15
	mov qword ptr [rsp - 120], r15
	mov r15, r11
	mov r11, r8
	mov r10, rcx
	mov r8, rsi
	mov rcx, qword ptr [r11 + 24]
	xor rbx, r10
	xor r8, r12
	mov qword ptr [rsp - 16], r10
	mov qword ptr [rsp - 40], r15
	mov rsi, r8
	xor r9, r8
	mov qword ptr [rsp - 128], r8
	mov qword ptr [rsp - 56], rbx
	xor rsi, rdi
	xor rdi, rdx
	mov rdx, r15
	mov qword ptr [rsp - 64], r9
	mov qword ptr [rsp - 104], rsi
	mov qword ptr [rsp - 24], rdi
	xor rcx, rbx
	xor r14, rcx
	xor rcx, rax
	mov rbp, r14
	mov r11, rcx
	mov qword ptr [rsp - 112], r14
	xor rbp, r12
	xor r11, rdi
	mov rax, rbp
	mov r13, r11
	xor r12, r11
	xor rax, r11
	and r13, rdi
	mov rsi, rax
	mov qword ptr [rsp - 32], rax
	mov rax, r14
	mov rdi, rsi
	mov rsi, rbp
	and rax, rbx
	mov rbx, qword ptr [rsp - 128]
	and rdi, r10
	mov r10, qword ptr [rsp - 88]
	and rsi, r15
	xor rcx, rax
	xor rdi, r13
	xor rsi, r13
	mov r13, r9
	xor r13, r15
	mov r15, r14
	mov r14, qword ptr [rsp - 80]
	mov qword ptr [rsp - 48], r13
	xor r15, r10
	mov r8, r15
	mov qword ptr [rsp - 96], r15
	mov r15, r11
	and r8, r13
	mov r13, qword ptr [rsp - 104]
	xor r15, r10
	xor rcx, r8
	mov r8, r12
	xor rcx, rdi
	and r13, r10
	xor r13, rdx
	mov rdx, qword ptr [rsp - 120]
	xor r13, rbp
	xor r13, rax
	mov rax, r9
	mov r9, r15
	and rax, rbx
	xor r13, rsi
	and r8, rdx
	xor rax, r12
	xor rax, r8
	xor r8, r14
	xor rax, rdx
	mov rdx, rcx
	xor rax, rdi
	mov rdi, rbx
	xor rdx, r13
	xor rdi, r14
	and rcx, rax
	and r9, rdi
	mov qword ptr [rsp - 72], rdi
	xor r9, r12
	xor r8, r9
	xor r8, rsi
	mov rsi, r8
	mov r9, r8
	xor rsi, rcx
	xor r9, rax
	mov rdi, rsi
	and rdi, rdx
	xor rdi, r13
	xor r13, rcx
	and r13, r9
	and r15, rdi
	mov r14, r13
	xor r13, rcx
	and r13, r8
	xor r14, r8
	xor rax, r13
	xor r13, rsi
	mov rsi, rdi
	and r13, rdi
	mov r9, rax
	and qword ptr [rsp - 112], rax
	xor rsi, r14
	and rax, qword ptr [rsp - 56]
	xor r13, rdx
	mov rdx, r10
	xor r9, r14
	and r11, rsi
	mov r8, r13
	mov rcx, r13
	and qword ptr [rsp - 96], r9
	and rdx, r14
	and r14, qword ptr [rsp - 104]
	and rbx, r13
	and r13, qword ptr [rsp - 64]
	xor r8, rdi
	xor rcx, r9
	and r9, qword ptr [rsp - 48]
	mov qword ptr [rsp - 128], rbx
	mov rbx, qword ptr [rsp - 32]
	and rdi, qword ptr [rsp - 72]
	and r12, r8
	and r8, qword ptr [rsp - 120]
	mov r10, rcx
	and rbp, rcx
	and rcx, qword ptr [rsp - 40]
	xor r10, rsi
	and rsi, qword ptr [rsp - 24]
	xor r11, r12
	xor r13, r15
	xor r15, rdx
	and rbx, r10
	and r10, qword ptr [rsp - 16]
	xor r14, r9
	xor r9, rax
	xor rbp, rbx
	xor r11, rbx
	mov rbx, qword ptr [rsp - 128]
	mov rax, r8
	xor r8, r13
	xor rax, rdx
	mov rdx, qword ptr [rsp - 112]
	xor rsi, r10
	xor rcx, r10
	xor rdx, r12
	xor rax, rdx
	mov r12, rdx
	xor rdi, rax
	xor rax, r13
	xor rax, rsi
	xor rsi, rbx
	xor rbx, r11
	mov rdx, rbx
	mov rbx, qword ptr [rsp - 96]
	xor rbp, rsi
	xor rsi, r9
	mov r9, qword ptr [rsp - 8]
	not rax
	xor rdi, rbp
	xor rcx, rdx
	mov rdx, rdx
	xor r8, rbp
	xor rcx, rdi
	xor r14, rdi
	not r8
	not rcx
	xor rbx, rsi
	xor rsi, r11
	xor r12, rbx
	mov r11, rbx
	mov qword ptr [r9 + 56], rsi
	xor rdx, r12
	xor r11, r15
	not rdx
	mov qword ptr [r9 + 48], rdx
	mov qword ptr [r9 + 40], rcx
	mov qword ptr [r9 + 32], r12
	mov qword ptr [r9 + 24], r11
	mov qword ptr [r9 + 16], r14
	mov qword ptr [r9 + 8], r8
	mov qword ptr [r9], rax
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
	.size br_aes_ct64_bitslice_Sbox, . - br_aes_ct64_bitslice_Sbox
.endif

// Switches data between normal and bitsliced form.
.ifndef FROM_C_br_aes_ct64_ortho
	.section .text.br_aes_ct64_ortho,"ax",@progbits
	.globl br_aes_ct64_ortho
	.type br_aes_ct64_ortho,@function
br_aes_ct64_ortho:
	push r14
	push rbx
	vmovdqu xmm0, xmmword ptr [rdi + 32]
	mov rcx, qword ptr [rdi + 48]
	mov r8, qword ptr [rdi + 56]
	.byte 0xc4,0xe2,0x7d,0x5a,0x1d,0x77,0xc9,0x94,0x00
	movabs r10, 6148914691236517205
	movabs r14, -6148914691236517206
	movabs rax, -3074457345618258603
	vmovq xmm7, qword ptr [rdi + 8]
	mov rsi, qword ptr [rdi]
	vpcmpeqd ymm5, ymm5, ymm5
	mov rdx, qword ptr [rdi + 24]
	mov r11, rcx
	shr rcx
	mov rbx, r8
	and r8, r14
	shr rsi
	and rcx, r10
	and rbx, rax
	and r11, r10
	and rax, rdx
	and rdx, r14
	or r8, rcx
	mov rcx, qword ptr [rdi + 16]
	vpaddq xmm1, xmm0, xmm0
	vpsrlq xmm2, xmm0, 1
	vpand xmm0, xmm0, xmmword ptr [rip + online_crypto_block_ab69a0]
	vpaddq xmm7, xmm7, xmm7
	vpalignr xmm1, xmm2, xmm1, 8
	mov r9, rcx
	vpand xmm1, xmm1, xmm3
	and rcx, r10
	shr r9
	lea rax, [rcx + 2*rax]
	and r9, r10
	lea r10, [r11 + 2*rbx]
	lea r11, [4*r8]
	vmovq xmm6, r9
	vpor xmm0, xmm1, xmm0
	vpunpcklqdq xmm6, xmm7, xmm6
	vmovq xmm7, rsi
	vpsrlq xmm1, xmm0, 2
	vpinsrq xmm2, xmm0, r11, 1
	vinserti128 ymm1, ymm2, xmm1, 1
	vmovq xmm2, r10
	vpbroadcastq xmm7, xmm7
	vinserti128 ymm6, ymm6, xmm7, 1
	vmovdqa xmm7, xmmword ptr [rip + online_crypto_block_ab89d0]
	vpbroadcastq ymm2, xmm2
	vpermq ymm6, ymm6, 196
	vpsllq xmm4, xmm2, 2
	vpblendd xmm0, xmm0, xmm4, 3
	vpblendd ymm0, ymm0, ymm2, 48
	vmovq xmm2, r8
	vpbroadcastq ymm2, xmm2
	vpinsrq xmm7, xmm7, rdx, 1
	vpblendd ymm7, ymm3, ymm7, 15
	vpand ymm3, ymm6, ymm3
	vpblendd ymm0, ymm0, ymm2, 192
	vmovdqa ymm2, ymmword ptr [rip + online_crypto_block_aeb8e0]
	vpor ymm6, ymm6, ymm7
	vpblendd ymm3, ymm3, ymm6, 12
	vpand ymm0, ymm0, ymm2
	vpandn ymm1, ymm2, ymm1
	vpor ymm0, ymm0, ymm1
	vextracti128 xmm4, ymm0, 1
	vpsllq xmm1, xmm0, 4
	vmovq r8, xmm4
	vpextrq r10, xmm4, 1
	vmovdqu xmm4, xmmword ptr [rdi]
	shl r8, 4
	shl r10, 4
	vpermq ymm4, ymm4, 68
	vpblendd ymm4, ymm4, ymm5, 12
	vmovdqa ymm5, ymmword ptr [rip + online_crypto_block_aed4e0]
	vpand ymm4, ymm4, ymm5
	vpor ymm3, ymm3, ymm4
	vpsllvq ymm4, ymm6, ymm5
	vmovq xmm5, rax
	vpbroadcastq ymm5, xmm5
	vpblendd ymm4, ymm3, ymm4, 12
	vpsrlvq ymm4, ymm4, ymmword ptr [rip + online_crypto_block_aed200]
	vextracti128 xmm3, ymm3, 1
	vpsllq xmm7, xmm5, 2
	vpblendd xmm3, xmm7, xmm3, 12
	vinserti128 ymm3, ymm3, xmm6, 1
	vpblendd ymm3, ymm3, ymm5, 48
	vpbroadcastq ymm5, qword ptr [rip + online_crypto_long_aee478]
	vpand ymm3, ymm3, ymm2
	vpandn ymm2, ymm2, ymm4
	vmovq xmm4, r10
	vpor ymm2, ymm3, ymm2
	vpsrlq ymm3, ymm2, 4
	vpbroadcastq ymm4, xmm4
	vpand ymm3, ymm3, ymm5
	vmovq xmm5, r8
	vpblendd ymm4, ymm2, ymm4, 192
	vpand ymm4, ymm4, ymmword ptr [rip + online_crypto_block_ae9160]
	vpbroadcastq ymm5, xmm5
	vpunpckhqdq ymm2, ymm5, ymm2
	vpblendd ymm1, ymm2, ymm1, 15
	vpand ymm1, ymm1, ymmword ptr [rip + online_crypto_block_ae7f80]
	vpor ymm1, ymm1, ymm4
	vpbroadcastq ymm4, qword ptr [rip + online_crypto_long_aee860]
	vmovdqu ymmword ptr [rdi], ymm1
	vpand ymm0, ymm0, ymm4
	vpor ymm0, ymm0, ymm3
	vmovdqu ymmword ptr [rdi + 32], ymm0
	pop rbx
	pop r14
	vzeroupper
	ret
	int3
	int3
	int3
	int3
	.size br_aes_ct64_ortho, . - br_aes_ct64_ortho
.endif

// Spreads a block into two bitslice words.
.ifndef FROM_C_br_aes_ct64_interleave_in
	.section .text.br_aes_ct64_interleave_in,"ax",@progbits
	.globl br_aes_ct64_interleave_in
	.type br_aes_ct64_interleave_in,@function
br_aes_ct64_interleave_in:
	mov ecx, dword ptr [rdx + 4]
	mov eax, dword ptr [rdx]
	mov r8d, dword ptr [rdx + 8]
	mov edx, dword ptr [rdx + 12]
	mov r10, rcx
	mov r9, rax
	shl r10, 16
	shl r9, 16
	or r10, rcx
	mov rcx, r8
	or r9, rax
	mov rax, rdx
	shl rcx, 16
	shl rax, 16
	or rcx, r8
	movabs r8, 281470681808895
	or rax, rdx
	and r9, r8
	and r10, r8
	and rcx, r8
	and rax, r8
	mov rdx, r9
	mov r8, r10
	mov r11, rcx
	shl rcx, 8
	shl rdx, 8
	shl r8, 8
	shl r11, 16
	or r8, r10
	movabs r10, 71777214294589695
	or rdx, r9
	or rcx, r11
	and rdx, r10
	and r8, r10
	movabs r10, -71777214294589696
	and rcx, r10
	or rcx, rdx
	mov rdx, rax
	shl rax, 8
	shl rdx, 16
	mov qword ptr [rdi], rcx
	or rax, rdx
	and rax, r10
	or rax, r8
	mov qword ptr [rsi], rax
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
	.size br_aes_ct64_interleave_in, . - br_aes_ct64_interleave_in
.endif

// Collects a block from two bitslice words.
.ifndef FROM_C_br_aes_ct64_interleave_out
	.section .text.br_aes_ct64_interleave_out,"ax",@progbits
	.globl br_aes_ct64_interleave_out
	.type br_aes_ct64_interleave_out,@function
br_aes_ct64_interleave_out:
	vmovq xmm0, rdx
	vmovq xmm1, rsi
	vpunpcklqdq xmm0, xmm1, xmm0
	vpand xmm1, xmm0, xmmword ptr [rip + online_crypto_block_ab6ef0]
	vpshufb xmm0, xmm0, xmmword ptr [rip + online_crypto_block_ab7ee0]
	vpsrlvq xmm3, xmm0, xmmword ptr [rip + online_crypto_block_ab7b60]
	vpsrlvq xmm0, xmm0, xmmword ptr [rip + online_crypto_block_ab7110]
	vpsrlq xmm2, xmm1, 8
	vpor xmm1, xmm2, xmm1
	vpxor xmm2, xmm2, xmm2
	vpblendw xmm1, xmm1, xmm2, 170
	vpshufd xmm2, xmm1, 232
	vpshufb xmm1, xmm1, xmmword ptr [rip + online_crypto_block_ab89e0]
	vpor xmm0, xmm3, xmm0
	vpshufd xmm0, xmm0, 232
	vpor xmm1, xmm1, xmm2
	vpunpcklqdq xmm0, xmm1, xmm0
	vmovdqu xmmword ptr [rdi], xmm0
	ret
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size br_aes_ct64_interleave_out, . - br_aes_ct64_interleave_out
.endif

// Expands an AES key, 64 bit version.
.ifndef FROM_C_br_aes_ct64_keysched
	.section .text.br_aes_ct64_keysched,"ax",@progbits
	.globl br_aes_ct64_keysched
	.type br_aes_ct64_keysched,@function
br_aes_ct64_keysched:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 360
	mov rbx, rdx
	mov rdx, rsi
	cmp rbx, 16
	je .L16a3b8
	cmp rbx, 32
	je .L16a3ad
	xor eax, eax
	cmp rbx, 24
	jne .L16a662
	mov qword ptr [rbp - 48], rdi
	mov eax, 12
	jmp .L16a3c1
.L16a3ad:
	mov eax, 14
	mov qword ptr [rbp - 48], rdi
	jmp .L16a3c1
.L16a3b8:
	mov qword ptr [rbp - 48], rdi
	mov eax, 10
.L16a3c1:
	mov r15, rbx
	lea rdi, [rbp - 400]
	mov qword ptr [rbp - 128], rax
	lea r14d, [4*rax]
	shr r15, 2
	mov rsi, r15
	.byte 0x67,0xe8,0x8c,0x07,0xff,0xff
	mov qword ptr [rbp - 136], rbx
	and rbx, -4
	mov qword ptr [rbp - 120], r14
	sub r14, r15
	mov qword ptr [rbp - 152], r15
	lea r13, [rbp - 112]
	xor r15d, r15d
	xor r12d, r12d
	mov eax, dword ptr [rbp + rbx - 404]
	lea rcx, [rbp + rbx - 400]
	add r14, 4
	xor ebx, ebx
	mov qword ptr [rbp - 144], rcx
	jmp .L16a4a8
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L16a430:
	vpxor xmm0, xmm0, xmm0
	mov rdi, r13
	rorx eax, eax, 8
	vmovdqu ymmword ptr [rbp - 112], ymm0
	vmovdqu ymmword ptr [rbp - 80], ymm0
	mov qword ptr [rbp - 112], rax
	vzeroupper
	call br_aes_ct64_ortho
	mov rdi, r13
	call br_aes_ct64_bitslice_Sbox
	mov rdi, r13
	call br_aes_ct64_ortho
	mov eax, ebx
	lea rcx, [rip + online_crypto_data_349e797]
	movzx eax, byte ptr [rax + rcx]
	xor eax, dword ptr [rbp - 112]
.L16a473:
	xor eax, dword ptr [rbp + 4*r15 - 400]
	mov rcx, qword ptr [rbp - 144]
	inc r12d
	mov edx, 0
	mov dword ptr [rcx + 4*r15], eax
	xor ecx, ecx
	cmp r12d, dword ptr [rbp - 152]
	sete cl
	cmove r12d, edx
	inc r15
	add ebx, ecx
	cmp r14, r15
	je .L16a4f1
.L16a4a8:
	test r12d, r12d
	je .L16a430
	cmp qword ptr [rbp - 136], 28
	jb .L16a473
	cmp r12d, 4
	jne .L16a473
	vpxor xmm0, xmm0, xmm0
	mov rdi, r13
	mov eax, eax
	vmovdqu ymmword ptr [rbp - 112], ymm0
	vmovdqu ymmword ptr [rbp - 80], ymm0
	mov qword ptr [rbp - 112], rax
	vzeroupper
	call br_aes_ct64_ortho
	mov rdi, r13
	call br_aes_ct64_bitslice_Sbox
	mov rdi, r13
	call br_aes_ct64_ortho
	mov eax, dword ptr [rbp - 112]
	jmp .L16a473
.L16a4f1:
	mov ebx, dword ptr [rbp - 120]
	mov r12, qword ptr [rbp - 48]
	movabs r13, 71777214294589695
	movabs r14, 281470681808895
	mov r15, -4
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L16a520:
	mov eax, dword ptr [rbp + 4*r15 - 384]
	mov ecx, dword ptr [rbp + 4*r15 - 380]
	mov edx, dword ptr [rbp + 4*r15 - 376]
	mov esi, dword ptr [rbp + 4*r15 - 372]
	mov rdi, rax
	mov r8, rcx
	mov r11, rdx
	shl rdi, 16
	shl r8, 16
	shl r11, 16
	or r8, rcx
	or rdi, rax
	or r11, rdx
	mov rcx, rsi
	shl rcx, 16
	and rdi, r14
	and r11, r14
	and r8, r14
	or rcx, rsi
	mov r9, r11
	mov r10, rdi
	mov rsi, r8
	shl r11, 8
	shl r10, 8
	shl rsi, 8
	shl r9, 16
	and rcx, r14
	or r10, rdi
	or rsi, r8
	or r11, r9
	movabs r8, -71777214294589696
	mov rdx, rcx
	shl rcx, 8
	lea rdi, [rbp - 112]
	and r10, r13
	and r11, r8
	shl rdx, 16
	and rsi, r13
	or r11, r10
	or rcx, rdx
	vmovq xmm0, r11
	and rcx, r8
	or rcx, rsi
	vpbroadcastq ymm0, xmm0
	vmovdqu ymmword ptr [rbp - 112], ymm0
	vmovq xmm0, rcx
	vpbroadcastq ymm0, xmm0
	vmovdqu ymmword ptr [rbp - 80], ymm0
	vzeroupper
	call br_aes_ct64_ortho
	vmovdqa xmm0, xmmword ptr [rbp - 112]
	vmovdqa xmm1, xmmword ptr [rbp - 80]
	vmovdqu ymm4, ymmword ptr [rbp - 80]
	vpalignr xmm2, xmm1, xmm0, 8
	vpblendd xmm0, xmm0, xmm1, 12
	vmovdqu ymm1, ymmword ptr [rbp - 112]
	vpand xmm2, xmm2, xmmword ptr [rip + online_crypto_block_ab8070]
	vpand xmm0, xmm0, xmmword ptr [rip + online_crypto_block_ab8260]
	vpunpcklqdq ymm3, ymm1, ymm4
	vpunpckhqdq ymm1, ymm1, ymm4
	vpor xmm0, xmm0, xmm2
	vextracti128 xmm3, ymm3, 1
	vpand xmm3, xmm3, xmmword ptr [rip + online_crypto_block_ab7910]
	vextracti128 xmm1, ymm1, 1
	vpand xmm1, xmm1, xmmword ptr [rip + online_crypto_block_ab5940]
	vpor xmm0, xmm0, xmm3
	vpor xmm0, xmm0, xmm1
	vmovdqu xmmword ptr [r12 + 4*r15 + 16], xmm0
	add r15, 4
	cmp r15, rbx
	jb .L16a520
	mov rax, qword ptr [rbp - 128]
.L16a662:
	add rsp, 360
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
	.size br_aes_ct64_keysched, . - br_aes_ct64_keysched
.endif

// Expands the compact round keys.
.ifndef FROM_C_br_aes_ct64_skey_expand
	.section .text.br_aes_ct64_skey_expand,"ax",@progbits
	.globl br_aes_ct64_skey_expand
	.type br_aes_ct64_skey_expand,@function
br_aes_ct64_skey_expand:
	add esi, esi
	mov eax, esi
	add eax, 2
	je .L16a741
	mov eax, eax
	add esi, -6
	cmp esi, 1073741816
	ja .L16a6be
	mov rsi, rax
	lea rcx, [rdx + 8*rax]
	shl rsi, 5
	add rsi, rdi
	cmp rdx, rsi
	setb sil
	cmp rdi, rcx
	setb cl
	test sil, cl
	je .L16a745
.L16a6be:
	xor ecx, ecx
	xor esi, esi
.L16a6c2:
	push r14
	push rbx
	movabs r8, 1229782938247303441
	nop
.L16a6d0:
	mov r9, qword ptr [rdx + 8*rcx]
	mov r14d, esi
	inc rcx
	mov r10, r9
	mov r11, r9
	mov rbx, r9
	shr r9, 3
	and r10, r8
	shr r11
	shr rbx, 2
	and r9, r8
	lea r10, [r10 + 4*r10]
	and r11, r8
	and rbx, r8
	lea r9, [r9 + 4*r9]
	lea r10, [r10 + 2*r10]
	lea r9, [r9 + 2*r9]
	mov qword ptr [rdi + 8*r14], r10
	lea r10, [r11 + 4*r11]
	lea r11d, [rsi + 1]
	lea r10, [r10 + 2*r10]
	mov qword ptr [rdi + 8*r11], r10
	lea r10, [rbx + 4*rbx]
	lea r11d, [rsi + 2]
	lea r10, [r10 + 2*r10]
	mov qword ptr [rdi + 8*r11], r10
	lea r10d, [rsi + 3]
	add esi, 4
	mov qword ptr [rdi + 8*r10], r9
	cmp rax, rcx
	jne .L16a6d0
	pop rbx
	pop r14
.L16a741:
	vzeroupper
	ret
.L16a745:
	vpbroadcastq ymm0, qword ptr [rip + online_crypto_long_aef050]
	mov ecx, eax
	xor r8d, r8d
	and ecx, 2147483644
	lea esi, [4*rcx]
	mov r9, rcx
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L16a770:
	vmovdqu ymm1, ymmword ptr [rdx + 2*r8]
	vmovdqu xmm6, xmmword ptr [rdx + 2*r8]
	mov r10d, r8d
	add r8, 16
	and r10d, -16
	add r9, -4
	vpsrlq ymm2, ymm1, 1
	vpsrlq ymm3, ymm1, 2
	vpsrlq ymm4, ymm1, 3
	vinserti128 ymm5, ymm2, xmm4, 1
	vinserti128 ymm6, ymm6, xmm3, 1
	vpunpcklqdq ymm8, ymm1, ymm2
	vpunpckhqdq ymm1, ymm1, ymm2
	vpunpcklqdq ymm7, ymm6, ymm5
	vpunpckhqdq ymm5, ymm6, ymm5
	vpunpcklqdq ymm6, ymm3, ymm4
	vpunpckhqdq ymm3, ymm3, ymm4
	vperm2i128 ymm1, ymm1, ymm3, 49
	vperm2i128 ymm6, ymm8, ymm6, 49
	vpand ymm4, ymm7, ymm0
	vpand ymm3, ymm5, ymm0
	vpsllq ymm5, ymm4, 4
	vpsubq ymm4, ymm5, ymm4
	vpsllq ymm5, ymm3, 4
	vpand ymm1, ymm1, ymm0
	vpand ymm2, ymm6, ymm0
	vpsubq ymm3, ymm5, ymm3
	vmovdqu ymmword ptr [rdi + 8*r10], ymm4
	vpsllq ymm5, ymm2, 4
	vpsllq ymm6, ymm1, 4
	vmovdqu ymmword ptr [rdi + 8*r10 + 32], ymm3
	vpsubq ymm2, ymm5, ymm2
	vpsubq ymm1, ymm6, ymm1
	vmovdqu ymmword ptr [rdi + 8*r10 + 96], ymm1
	vmovdqu ymmword ptr [rdi + 8*r10 + 64], ymm2
	jne .L16a770
	cmp ecx, eax
	jne .L16a6c2
	jmp .L16a741
	int3
	int3
	int3
	int3
	.size br_aes_ct64_skey_expand, . - br_aes_ct64_skey_expand
.endif

// Sets up AES CBC encryption.
.ifndef FROM_C_br_aes_ct64_cbcenc_init
	.section .text.br_aes_ct64_cbcenc_init,"ax",@progbits
	.globl br_aes_ct64_cbcenc_init
	.type br_aes_ct64_cbcenc_init,@function
br_aes_ct64_cbcenc_init:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	lea rax, [rip + online_crypto_data_a3aeb8]
	mov rbx, rdi
	mov qword ptr [rdi], rax
	add rdi, 8
	.byte 0x67,0xe8,0x23,0xfb,0xff,0xff
	mov dword ptr [rbx + 248], eax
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
	.size br_aes_ct64_cbcenc_init, . - br_aes_ct64_cbcenc_init
.endif

// Encrypts in CBC mode.
.ifndef FROM_C_br_aes_ct64_cbcenc_run
	.section .text.br_aes_ct64_cbcenc_run,"ax",@progbits
	.globl br_aes_ct64_cbcenc_run
	.type br_aes_ct64_cbcenc_run,@function
br_aes_ct64_cbcenc_run:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 1080
	mov rbx, rsi
	mov esi, dword ptr [rdi + 248]
	mov r15, rdx
	mov qword ptr [rbp - 96], rdi
	lea rdx, [rdi + 8]
	lea rdi, [rbp - 1120]
	mov r14, rcx
	.byte 0x67,0xe8,0xe8,0xfd,0xff,0xff
	lea rdi, [rbp - 80]
	mov esi, 4
	mov rdx, rbx
	mov qword ptr [rbp - 88], rbx
	.byte 0x67,0xe8,0xc2,0x02,0xff,0xff
	test r14, r14
	je .L16a950
	mov rax, r14
	xor r14d, r14d
	nop dword ptr [rax]
.L16a8c0:
	vmovups xmm0, xmmword ptr [r15 + r14]
	lea r13, [rbp - 160]
	lea rsi, [rbp - 128]
	lea rdx, [rbp - 64]
	mov r12, rax
	vxorps xmm0, xmm0, xmmword ptr [rbp - 80]
	mov rdi, r13
	vmovaps xmmword ptr [rbp - 64], xmm0
	.byte 0x67,0xe8,0x65,0xf9,0xff,0xff
	lea rbx, [rip + br_aes_ct64_ortho]
	mov rdi, r13
	call rbx
	mov rax, qword ptr [rbp - 96]
	lea rsi, [rbp - 1120]
	mov rdx, r13
	mov edi, dword ptr [rax + 248]
	.byte 0x67,0xe8,0xdf,0x18,0x00,0x00
	mov rdi, r13
	call rbx
	mov rsi, qword ptr [rbp - 160]
	mov rdx, qword ptr [rbp - 128]
	lea rdi, [rbp - 64]
	.byte 0x67,0xe8,0xd5,0xf9,0xff,0xff
	vmovaps xmm0, xmmword ptr [rbp - 64]
	vmovaps xmm1, xmmword ptr [rbp - 64]
	mov rax, r12
	vmovaps xmmword ptr [rbp - 80], xmm0
	vmovups xmmword ptr [r15 + r14], xmm1
	add r14, 16
	cmp r12, r14
	jne .L16a8c0
.L16a950:
	mov rdi, qword ptr [rbp - 88]
	lea rsi, [rbp - 80]
	mov edx, 4
	.byte 0x67,0xe8,0x0d,0x03,0xff,0xff
	add rsp, 1080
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
	.size br_aes_ct64_cbcenc_run, . - br_aes_ct64_cbcenc_run
.endif

// Sets up AES CTR mode.
.ifndef FROM_C_br_aes_ct64_ctr_init
	.section .text.br_aes_ct64_ctr_init,"ax",@progbits
	.globl br_aes_ct64_ctr_init
	.type br_aes_ct64_ctr_init,@function
br_aes_ct64_ctr_init:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	lea rax, [rip + online_crypto_data_a3aed8]
	mov rbx, rdi
	mov qword ptr [rdi], rax
	add rdi, 8
	.byte 0x67,0xe8,0xd3,0xf9,0xff,0xff
	mov dword ptr [rbx + 248], eax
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
	.size br_aes_ct64_ctr_init, . - br_aes_ct64_ctr_init
.endif

// Encrypts or decrypts in CTR mode.
.ifndef FROM_C_br_aes_ct64_ctr_run
	.section .text.br_aes_ct64_ctr_run,"ax",@progbits
	.globl br_aes_ct64_ctr_run
	.type br_aes_ct64_ctr_run,@function
br_aes_ct64_ctr_run:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 1256
	mov r15, rsi
	mov esi, dword ptr [rdi + 248]
	mov ebx, edx
	mov qword ptr [rbp - 144], rdi
	lea rdx, [rdi + 8]
	lea rdi, [rbp - 1296]
	mov r13, r8
	mov r14, rcx
	.byte 0x67,0xe8,0x93,0xfc,0xff,0xff
	lea rdi, [rbp - 336]
	mov esi, 3
	mov rdx, r15
	.byte 0x67,0xe8,0x6e,0x01,0xff,0xff
	mov eax, dword ptr [rbp - 328]
	mov dword ptr [rbp - 312], eax
	mov rcx, qword ptr [rbp - 336]
	mov qword ptr [rbp - 320], rcx
	mov qword ptr [rbp - 304], rcx
	mov dword ptr [rbp - 296], eax
	mov qword ptr [rbp - 288], rcx
	mov dword ptr [rbp - 280], eax
	test r13, r13
	je .L16ad17
	mov qword ptr [rbp - 56], r14
	mov qword ptr [rbp - 48], 0
	mov qword ptr [rbp - 136], r13
	mov qword ptr [rbp - 64], r13
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L16aa60:
	vmovups ymm0, ymmword ptr [rbp - 336]
	vmovups ymm1, ymmword ptr [rbp - 304]
	lea r12, [rip + br_aes_ct64_interleave_in]
	lea r15, [rbp - 128]
	lea eax, [rbx + 1]
	lea ecx, [rbx + 2]
	lea r13d, [rbx + 3]
	lea rsi, [rbp - 96]
	lea rdx, [rbp - 208]
	mov rdi, r15
	vmovups ymmword ptr [rbp - 208], ymm0
	vmovups ymmword ptr [rbp - 176], ymm1
	movbe dword ptr [rbp - 196], ebx
	movbe dword ptr [rbp - 180], eax
	movbe dword ptr [rbp - 164], ecx
	movbe dword ptr [rbp - 148], r13d
	vzeroupper
	call r12
	lea rdi, [rbp - 120]
	lea rsi, [rbp - 88]
	lea rdx, [rbp - 192]
	call r12
	mov r14, rbx
	lea rbx, [rbp - 176]
	lea rdi, [rbp - 112]
	lea rsi, [rbp - 80]
	mov rdx, rbx
	call r12
	lea rdi, [rbp - 104]
	lea rsi, [rbp - 72]
	lea rdx, [rbp - 160]
	call r12
	lea r12, [rip + br_aes_ct64_ortho]
	mov rdi, r15
	call r12
	mov rax, qword ptr [rbp - 144]
	lea rsi, [rbp - 1296]
	mov rdx, r15
	mov edi, dword ptr [rax + 248]
	.byte 0x67,0xe8,0xc0,0x16,0x00,0x00
	mov rdi, r15
	call r12
	mov rsi, qword ptr [rbp - 128]
	mov rdx, qword ptr [rbp - 96]
	lea r15, [rip + br_aes_ct64_interleave_out]
	lea r12, [rbp - 208]
	mov rdi, r12
	call r15
	mov rsi, qword ptr [rbp - 120]
	mov rdx, qword ptr [rbp - 88]
	lea rdi, [rbp - 192]
	call r15
	mov rsi, qword ptr [rbp - 112]
	mov rdx, qword ptr [rbp - 80]
	mov rdi, rbx
	call r15
	mov rsi, qword ptr [rbp - 104]
	mov rdx, qword ptr [rbp - 72]
	lea rdi, [rbp - 160]
	call r15
	mov edx, 16
	lea rdi, [rbp - 272]
	mov rsi, r12
	.byte 0x67,0xe8,0xd7,0x00,0xff,0xff
	mov r10, qword ptr [rbp - 64]
	cmp r10, 65
	jb .L16abec
	mov rax, qword ptr [rbp - 56]
	mov rcx, qword ptr [rbp - 48]
	add r10, -64
	inc r13d
	mov qword ptr [rbp - 64], r10
	mov ebx, r13d
	vmovups ymm0, ymmword ptr [rax + rcx]
	vmovups ymm1, ymmword ptr [rax + rcx + 32]
	vxorps ymm0, ymm0, ymmword ptr [rbp - 272]
	vxorps ymm1, ymm1, ymmword ptr [rbp - 240]
	vmovups ymmword ptr [rax + rcx], ymm0
	vmovups ymmword ptr [rax + rcx + 32], ymm1
	add rcx, 64
	mov qword ptr [rbp - 48], rcx
	jmp .L16aa60
.L16abec:
	mov r9, qword ptr [rbp - 136]
	xor eax, eax
	mov rbx, r14
	mov r14, qword ptr [rbp - 56]
	mov r15, qword ptr [rbp - 48]
	mov rcx, r9
	sub rcx, 64
	cmovae rax, rcx
	mov rcx, r9
	add rax, 63
	and rax, -64
	sub rcx, rax
	cmp rcx, 8
	jae .L16ac34
	add r14, r15
	mov rax, r10
	lea r11, [rbp - 272]
	mov rsi, r14
	jmp .L16acfe
.L16ac34:
	cmp rcx, 128
	jae .L16ac44
	xor edx, edx
	.byte 0xe9,0x7d,0x00,0x00,0x00
.L16ac44:
	mov rdx, rcx
	xor esi, esi
	and rdx, -128
	nop dword ptr [rax]
.L16ac50:
	lea rdi, [r14 + rsi]
	vmovups ymm0, ymmword ptr [r15 + rdi]
	vmovups ymm1, ymmword ptr [r15 + rdi + 32]
	vmovups ymm2, ymmword ptr [r15 + rdi + 64]
	vmovups ymm3, ymmword ptr [r15 + rdi + 96]
	vxorps ymm0, ymm0, ymmword ptr [rbp + rsi - 272]
	vxorps ymm1, ymm1, ymmword ptr [rbp + rsi - 240]
	vxorps ymm2, ymm2, ymmword ptr [rbp + rsi - 208]
	vxorps ymm3, ymm3, ymmword ptr [rbp + rsi - 176]
	sub rsi, -128
	vmovups ymmword ptr [r15 + rdi], ymm0
	vmovups ymmword ptr [r15 + rdi + 32], ymm1
	vmovups ymmword ptr [r15 + rdi + 64], ymm2
	vmovups ymmword ptr [r15 + rdi + 96], ymm3
	cmp rdx, rsi
	jne .L16ac50
	cmp rcx, rdx
	je .L16ad10
	test cl, 120
	je .L16ad2e
	and r9d, 7
	lea rsi, [r14 + r15]
	sub rcx, r9
	add rax, r9
	lea r11, [rbp + rcx - 272]
	add rsi, rcx
	sub rax, r15
	nop dword ptr [rax]
.L16ace0:
	mov r8, qword ptr [rbp + rdx - 272]
	lea rdi, [r14 + rdx]
	add rdx, 8
	xor qword ptr [r15 + rdi], r8
	cmp rcx, rdx
	jne .L16ace0
	test r9, r9
	je .L16ad10
.L16acfe:
	xor ecx, ecx
.L16ad00:
	movzx edx, byte ptr [r11 + rcx]
	xor byte ptr [rsi + rcx], dl
	inc rcx
	cmp rax, rcx
	jne .L16ad00
.L16ad10:
	shr r10d, 4
	add ebx, r10d
.L16ad17:
	mov eax, ebx
	add rsp, 1256
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
.L16ad2e:
	add r14, rdx
	sub r9, rdx
	lea r11, [rbp + rdx - 272]
	add r14, r15
	sub r9, r15
	mov rsi, r14
	mov rax, r9
	jmp .L16acfe
	int3
	int3
	int3
	int3
	int3
	int3
	.size br_aes_ct64_ctr_run, . - br_aes_ct64_ctr_run
.endif

// Sets up the combined CTR and CBC-MAC code.
.ifndef FROM_C_br_aes_ct64_ctrcbc_init
	.section .text.br_aes_ct64_ctrcbc_init,"ax",@progbits
	.globl br_aes_ct64_ctrcbc_init
	.type br_aes_ct64_ctrcbc_init,@function
br_aes_ct64_ctrcbc_init:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	lea rax, [rip + online_crypto_data_a3aef8]
	mov rbx, rdi
	mov qword ptr [rdi], rax
	add rdi, 8
	.byte 0x67,0xe8,0x03,0xf6,0xff,0xff
	mov dword ptr [rbx + 248], eax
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
	.size br_aes_ct64_ctrcbc_init, . - br_aes_ct64_ctrcbc_init
.endif

// CTR encryption for CCM.
.ifndef FROM_C_br_aes_ct64_ctrcbc_ctr
	.section .text.br_aes_ct64_ctrcbc_ctr,"ax",@progbits
	.globl br_aes_ct64_ctrcbc_ctr
	.type br_aes_ct64_ctrcbc_ctr,@function
br_aes_ct64_ctrcbc_ctr:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 1224
	mov rbx, rsi
	mov esi, dword ptr [rdi + 248]
	mov r14, rdx
	mov qword ptr [rbp - 160], rdi
	lea rdx, [rdi + 8]
	lea rdi, [rbp - 1264]
	mov r15, rcx
	.byte 0x67,0xe8,0xc5,0xf8,0xff,0xff
	vmovdqu xmm0, xmmword ptr [rbx]
	vpshufb xmm1, xmm0, xmmword ptr [rip + online_crypto_block_ab8270]
	vpshufb xmm2, xmm0, xmmword ptr [rip + online_crypto_block_ab93b0]
	vpshufb xmm3, xmm0, xmmword ptr [rip + online_crypto_block_ab7d40]
	vpsllvd xmm1, xmm1, xmmword ptr [rip + online_crypto_block_ab83d0]
	vpsllvd xmm2, xmm2, xmmword ptr [rip + online_crypto_block_ab76f0]
	vpsrld xmm0, xmm0, 24
	vpor xmm0, xmm3, xmm0
	vpor xmm1, xmm2, xmm1
	vpor xmm0, xmm1, xmm0
	vmovdqa xmmword ptr [rbp - 144], xmm0
	test r15, r15
	je .L16b160
	xor r12d, r12d
	mov qword ptr [rbp - 48], r14
	mov qword ptr [rbp - 56], rbx
	mov qword ptr [rbp - 152], r15
.L16ae20:
	mov rax, r15
	mov ecx, 16
	mov qword ptr [rbp - 168], r15
	shr rax, 2
	cmp r15, 64
	cmovae eax, ecx
	test eax, eax
	jle .L16aef0
	vmovdqa xmm0, xmmword ptr [rbp - 144]
	mov r8d, 4294967294
	mov ecx, eax
	xor eax, eax
	vpextrd edx, xmm0, 3
	vmovd r9d, xmm0
	vpextrd edi, xmm0, 1
	vpextrd esi, xmm0, 2
	sub r8d, edx
	.byte 0x66,0x90
.L16ae70:
	movbe dword ptr [rbp + 4*rax - 304], r9d
	mov r10d, r9d
	mov r9d, r8d
	movbe dword ptr [rbp + 4*rax - 300], edi
	movbe dword ptr [rbp + 4*rax - 296], esi
	movbe dword ptr [rbp + 4*rax - 292], edx
	and r9d, edx
	inc edx
	shr r9d, 31
	add esi, r9d
	cmovne r9d, r12d
	add edi, r9d
	cmovne r9d, r12d
	add rax, 4
	dec r8d
	add r9d, r10d
	cmp rax, rcx
	jb .L16ae70
	vmovd xmm0, r9d
	vpinsrd xmm0, xmm0, edi, 1
	vpinsrd xmm0, xmm0, esi, 2
	vpinsrd xmm0, xmm0, edx, 3
	vmovdqa xmmword ptr [rbp - 144], xmm0
	jmp .L16aef2
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L16aef0:
	xor eax, eax
.L16aef2:
	mov edx, 16
	mov ecx, eax
	xor esi, esi
	sub edx, eax
	lea rdi, [rbp + 4*rcx - 304]
	movsxd rdx, edx
	shl rdx, 2
	vzeroupper
	call qword ptr [rip + memset_ptr]
	lea r14, [rip + br_aes_ct64_interleave_in]
	lea rdi, [rbp - 128]
	lea rsi, [rbp - 96]
	lea rdx, [rbp - 304]
	call r14
	lea rbx, [rbp - 288]
	lea rdi, [rbp - 120]
	lea rsi, [rbp - 88]
	mov rdx, rbx
	call r14
	lea r13, [rbp - 272]
	lea rdi, [rbp - 112]
	lea rsi, [rbp - 80]
	mov rdx, r13
	call r14
	lea rdi, [rbp - 104]
	lea rsi, [rbp - 72]
	lea rdx, [rbp - 256]
	call r14
	lea r14, [rip + br_aes_ct64_ortho]
	lea r15, [rbp - 128]
	mov rdi, r15
	call r14
	mov rax, qword ptr [rbp - 160]
	lea rsi, [rbp - 1264]
	mov rdx, r15
	mov edi, dword ptr [rax + 248]
	.byte 0x67,0xe8,0x58,0x12,0x00,0x00
	mov rdi, r15
	call r14
	mov rsi, qword ptr [rbp - 128]
	mov rdx, qword ptr [rbp - 96]
	lea r14, [rip + br_aes_ct64_interleave_out]
	lea r15, [rbp - 304]
	mov rdi, r15
	call r14
	mov rsi, qword ptr [rbp - 120]
	mov rdx, qword ptr [rbp - 88]
	mov rdi, rbx
	call r14
	mov rsi, qword ptr [rbp - 112]
	mov rdx, qword ptr [rbp - 80]
	mov rdi, r13
	call r14
	mov rsi, qword ptr [rbp - 104]
	mov rdx, qword ptr [rbp - 72]
	lea rdi, [rbp - 256]
	call r14
	mov edx, 16
	lea rdi, [rbp - 240]
	mov rsi, r15
	.byte 0x67,0xe8,0x73,0xfc,0xfe,0xff
	mov r15, qword ptr [rbp - 168]
	cmp r15, 65
	jb .L16b041
	mov rax, qword ptr [rbp - 48]
	add r15, -64
	vmovdqu ymm0, ymmword ptr [rax]
	vmovdqu ymm1, ymmword ptr [rax + 32]
	vpxor ymm0, ymm0, ymmword ptr [rbp - 240]
	vpxor ymm1, ymm1, ymmword ptr [rbp - 208]
	vmovdqu ymmword ptr [rax], ymm0
	vmovdqu ymmword ptr [rax + 32], ymm1
	add rax, 64
	mov qword ptr [rbp - 48], rax
	jmp .L16ae20
.L16b041:
	mov rdi, qword ptr [rbp - 152]
	xor ecx, ecx
	mov rax, rdi
	sub rax, 64
	cmovae rcx, rax
	mov rax, rdi
	add rcx, 63
	and rcx, -64
	sub rax, rcx
	cmp rax, 8
	jae .L16b07d
	mov rdx, qword ptr [rbp - 48]
	mov rbx, qword ptr [rbp - 56]
	lea r8, [rbp - 240]
	jmp .L16b14a
.L16b07d:
	mov rbx, qword ptr [rbp - 56]
	mov r9, qword ptr [rbp - 48]
	cmp rax, 128
	jae .L16b094
	xor ecx, ecx
	.byte 0xe9,0x7c,0x00,0x00,0x00
.L16b094:
	mov rcx, rax
	xor edx, edx
	and rcx, -128
	nop dword ptr [rax]
.L16b0a0:
	vmovdqu ymm0, ymmword ptr [r9 + rdx]
	vmovdqu ymm1, ymmword ptr [r9 + rdx + 32]
	vmovdqu ymm2, ymmword ptr [r9 + rdx + 64]
	vmovdqu ymm3, ymmword ptr [r9 + rdx + 96]
	vpxor ymm0, ymm0, ymmword ptr [rbp + rdx - 240]
	vpxor ymm1, ymm1, ymmword ptr [rbp + rdx - 208]
	vpxor ymm2, ymm2, ymmword ptr [rbp + rdx - 176]
	vpxor ymm3, ymm3, ymmword ptr [rbp + rdx - 144]
	vmovdqu ymmword ptr [r9 + rdx], ymm0
	vmovdqu ymmword ptr [r9 + rdx + 32], ymm1
	vmovdqu ymmword ptr [r9 + rdx + 64], ymm2
	vmovdqu ymmword ptr [r9 + rdx + 96], ymm3
	sub rdx, -128
	cmp rcx, rdx
	jne .L16b0a0
	cmp rax, rcx
	je .L16b160
	test al, 120
	je .L16b1bd
	and edi, 7
	sub rax, rdi
	lea r8, [rbp + rax - 240]
	lea rdx, [r9 + rax]
	sub r15, rax
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L16b130:
	mov rsi, qword ptr [rbp + rcx - 240]
	xor qword ptr [r9 + rcx], rsi
	add rcx, 8
	cmp rax, rcx
	jne .L16b130
	test rdi, rdi
	je .L16b160
.L16b14a:
	xor eax, eax
	.byte 0x0f,0x1f,0x40,0x00
.L16b150:
	movzx ecx, byte ptr [r8 + rax]
	xor byte ptr [rdx + rax], cl
	inc rax
	cmp r15, rax
	jne .L16b150
.L16b160:
	vmovdqa xmm1, xmmword ptr [rbp - 144]
	vmovdqa ymm2, ymmword ptr [rip + online_crypto_block_aecf00]
	vpshufd xmm0, xmm1, 80
	vpshufd xmm1, xmm1, 250
	vpermq ymm0, ymm0, 80
	vpermq ymm1, ymm1, 80
	vpshufb ymm1, ymm1, ymm2
	vpshufb ymm0, ymm0, ymm2
	vpackusdw ymm0, ymm0, ymm1
	vextracti128 xmm1, ymm0, 1
	vpackuswb xmm0, xmm0, xmm1
	vpshufd xmm0, xmm0, 216
	vmovdqu xmmword ptr [rbx], xmm0
	add rsp, 1224
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
.L16b1bd:
	add r9, rcx
	lea r8, [rbp + rcx - 240]
	sub r15, rcx
	mov rdx, r9
	jmp .L16b14a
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
	.size br_aes_ct64_ctrcbc_ctr, . - br_aes_ct64_ctrcbc_ctr
.endif

// CBC-MAC over blocks.
.ifndef FROM_C_br_aes_ct64_ctrcbc_mac
	.section .text.br_aes_ct64_ctrcbc_mac,"ax",@progbits
	.globl br_aes_ct64_ctrcbc_mac
	.type br_aes_ct64_ctrcbc_mac,@function
br_aes_ct64_ctrcbc_mac:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 1064
	mov rbx, rsi
	mov esi, dword ptr [rdi + 248]
	mov r15, rdx
	mov r12, rdi
	lea rdx, [rdi + 8]
	lea rdi, [rbp - 1104]
	mov r13, rcx
	.byte 0x67,0xe8,0x69,0xf4,0xff,0xff
	vmovups xmm0, xmmword ptr [rbx]
	vxorps xmm1, xmm1, xmm1
	mov qword ptr [rbp - 48], rbx
	vmovups ymmword ptr [rbp - 112], ymm1
	vmovups ymmword ptr [rbp - 144], ymm1
	test r13, r13
	je .L16b2c2
	mov qword ptr [rbp - 64], r15
	xor r15d, r15d
	lea r14, [rbp - 144]
	mov qword ptr [rbp - 56], r13
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L16b250:
	mov rax, qword ptr [rbp - 64]
	lea r13, [rbp - 80]
	mov rdi, r14
	lea rsi, [rbp - 112]
	mov rdx, r13
	vxorps xmm0, xmm0, xmmword ptr [rax + r15]
	vmovaps xmmword ptr [rbp - 80], xmm0
	vzeroupper
	.byte 0x67,0xe8,0xda,0xef,0xff,0xff
	lea rbx, [rip + br_aes_ct64_ortho]
	mov rdi, r14
	call rbx
	mov edi, dword ptr [r12 + 248]
	lea rsi, [rbp - 1104]
	mov rdx, r14
	.byte 0x67,0xe8,0x56,0x0f,0x00,0x00
	mov rdi, r14
	call rbx
	mov rsi, qword ptr [rbp - 144]
	mov rdx, qword ptr [rbp - 112]
	mov rdi, r13
	.byte 0x67,0xe8,0x4d,0xf0,0xff,0xff
	vmovaps xmm0, xmmword ptr [rbp - 80]
	add r15, 16
	cmp qword ptr [rbp - 56], r15
	jne .L16b250
.L16b2c2:
	mov rax, qword ptr [rbp - 48]
	vmovups xmmword ptr [rax], xmm0
	add rsp, 1064
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
	int3
	.size br_aes_ct64_ctrcbc_mac, . - br_aes_ct64_ctrcbc_mac
.endif

// Encrypts in CTR mode and updates the CBC-MAC.
.ifndef FROM_C_br_aes_ct64_ctrcbc_encrypt
	.section .text.br_aes_ct64_ctrcbc_encrypt,"ax",@progbits
	.globl br_aes_ct64_ctrcbc_encrypt
	.type br_aes_ct64_ctrcbc_encrypt,@function
br_aes_ct64_ctrcbc_encrypt:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 1144
	mov rbx, rsi
	mov esi, dword ptr [rdi + 248]
	mov r15, rdx
	mov r14, rdi
	lea rdx, [rdi + 8]
	lea rdi, [rbp - 1184]
	mov r12, r8
	mov r13, rcx
	.byte 0x67,0xe8,0x66,0xf3,0xff,0xff
	vmovdqu xmm0, xmmword ptr [rbx]
	vpshufb xmm3, xmm0, xmmword ptr [rip + online_crypto_block_ab7d40]
	vpshufb xmm1, xmm0, xmmword ptr [rip + online_crypto_block_ab8270]
	vpshufb xmm2, xmm0, xmmword ptr [rip + online_crypto_block_ab93b0]
	vpsllvd xmm1, xmm1, xmmword ptr [rip + online_crypto_block_ab83d0]
	vpsllvd xmm2, xmm2, xmmword ptr [rip + online_crypto_block_ab76f0]
	vpsrld xmm0, xmm0, 24
	vpor xmm0, xmm3, xmm0
	vmovups xmm3, xmmword ptr [r15]
	vpor xmm1, xmm2, xmm1
	vpor xmm0, xmm1, xmm0
	vpxor xmm1, xmm1, xmm1
	vmovdqu ymmword ptr [rbp - 160], ymm1
	vmovdqu ymmword ptr [rbp - 192], ymm1
	test r12, r12
	je .L16b6b1
	vpextrd edx, xmm0, 3
	mov qword ptr [rbp - 120], r13
	mov r13d, 4294967294
	vmovd eax, xmm0
	mov qword ptr [rbp - 112], r14
	vpextrd ecx, xmm0, 1
	vpextrd r14d, xmm0, 2
	mov qword ptr [rbp - 224], r15
	lea r15, [rip + br_aes_ct64_interleave_in]
	mov qword ptr [rbp - 216], rbx
	lea rbx, [rbp - 192]
	lea rsi, [rbp - 160]
	mov qword ptr [rbp - 104], r12
	lea r12, [rbp - 184]
	vmovaps xmmword ptr [rbp - 208], xmm3
	mov rdi, rbx
	sub r13d, edx
	movbe dword ptr [rbp - 96], eax
	movbe dword ptr [rbp - 92], ecx
	movbe dword ptr [rbp - 88], r14d
	movbe dword ptr [rbp - 84], edx
	mov qword ptr [rbp - 56], rdx
	vmovaps xmmword ptr [rbp - 80], xmm3
	and r13d, edx
	xor edx, edx
	shr r13d, 31
	add r14d, r13d
	cmovne r13d, edx
	add ecx, r13d
	cmovne r13d, edx
	lea rdx, [rbp - 96]
	mov dword ptr [rbp - 44], ecx
	add r13d, eax
	vzeroupper
	call r15
	mov rdi, r12
	lea rsi, [rbp - 152]
	lea rdx, [rbp - 80]
	call r15
	lea r12, [rip + br_aes_ct64_ortho]
	mov rdi, rbx
	call r12
	mov rax, qword ptr [rbp - 112]
	lea rsi, [rbp - 1184]
	mov rdx, rbx
	mov edi, dword ptr [rax + 248]
	.byte 0x67,0xe8,0x95,0x0d,0x00,0x00
	mov rdi, rbx
	call r12
	mov rsi, qword ptr [rbp - 192]
	mov rdx, qword ptr [rbp - 160]
	lea rbx, [rip + br_aes_ct64_interleave_out]
	lea rdi, [rbp - 96]
	call rbx
	mov rsi, qword ptr [rbp - 184]
	mov rdx, qword ptr [rbp - 152]
	lea rdi, [rbp - 80]
	call rbx
	mov rax, qword ptr [rbp - 120]
	vmovaps xmm0, xmmword ptr [rbp - 96]
	vxorps xmm0, xmm0, xmmword ptr [rax]
	vmovups xmmword ptr [rax], xmm0
	vxorps xmm0, xmm0, xmmword ptr [rbp - 208]
	mov rax, qword ptr [rbp - 104]
	cmp rax, 16
	je .L16b614
	add rax, -32
	mov edx, 4294967293
	mov qword ptr [rbp - 128], 0
	mov qword ptr [rbp - 104], rax
	mov rax, qword ptr [rbp - 56]
	sub edx, eax
	add eax, 2
	mov rcx, rax
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L16b4e0:
	mov esi, dword ptr [rbp - 44]
	mov eax, r13d
	lea r13d, [rcx - 1]
	mov r12d, edx
	lea r15, [rip + br_aes_ct64_interleave_in]
	lea rbx, [rbp - 192]
	mov qword ptr [rbp - 56], rcx
	movbe dword ptr [rbp - 96], eax
	mov rdi, rbx
	movbe dword ptr [rbp - 92], esi
	movbe dword ptr [rbp - 88], r14d
	movbe dword ptr [rbp - 84], r13d
	and r13d, edx
	mov edx, 0
	vmovaps xmmword ptr [rbp - 80], xmm0
	shr r13d, 31
	add r14d, r13d
	cmovne r13d, edx
	mov dword ptr [rbp - 208], r14d
	add esi, r13d
	cmovne r13d, edx
	mov dword ptr [rbp - 44], esi
	lea rsi, [rbp - 160]
	lea rdx, [rbp - 96]
	add r13d, eax
	call r15
	lea rdi, [rbp - 184]
	lea rsi, [rbp - 152]
	lea rdx, [rbp - 80]
	call r15
	lea r14, [rip + br_aes_ct64_ortho]
	mov rdi, rbx
	call r14
	mov rax, qword ptr [rbp - 112]
	lea rsi, [rbp - 1184]
	mov rdx, rbx
	mov edi, dword ptr [rax + 248]
	.byte 0x67,0xe8,0x62,0x0c,0x00,0x00
	mov rdi, rbx
	call r14
	mov rsi, qword ptr [rbp - 192]
	mov rdx, qword ptr [rbp - 160]
	lea r14, [rip + br_aes_ct64_interleave_out]
	lea rdi, [rbp - 96]
	call r14
	mov rsi, qword ptr [rbp - 184]
	mov rdx, qword ptr [rbp - 152]
	lea rdi, [rbp - 80]
	call r14
	mov rax, qword ptr [rbp - 120]
	mov rcx, qword ptr [rbp - 128]
	vmovaps xmm0, xmmword ptr [rbp - 96]
	vxorps xmm0, xmm0, xmmword ptr [rax + rcx + 16]
	vmovups xmmword ptr [rax + rcx + 16], xmm0
	vxorps xmm0, xmm0, xmmword ptr [rbp - 80]
	cmp qword ptr [rbp - 104], rcx
	je .L16b60b
	mov rax, qword ptr [rbp - 56]
	mov r14d, dword ptr [rbp - 208]
	mov edx, r12d
	add rcx, 16
	mov qword ptr [rbp - 128], rcx
	dec edx
	inc eax
	mov rcx, rax
	jmp .L16b4e0
.L16b60b:
	mov r14d, dword ptr [rbp - 208]
	jmp .L16b61e
.L16b614:
	mov rax, qword ptr [rbp - 56]
	inc eax
	mov qword ptr [rbp - 56], rax
.L16b61e:
	lea rbx, [rbp - 192]
	lea r12, [rbp - 96]
	lea rsi, [rbp - 160]
	vmovaps xmmword ptr [rbp - 96], xmm0
	mov rdi, rbx
	mov rdx, r12
	.byte 0x67,0xe8,0x0f,0xec,0xff,0xff
	lea r15, [rip + br_aes_ct64_ortho]
	mov rdi, rbx
	call r15
	mov rax, qword ptr [rbp - 112]
	lea rsi, [rbp - 1184]
	mov rdx, rbx
	mov edi, dword ptr [rax + 248]
	.byte 0x67,0xe8,0x88,0x0b,0x00,0x00
	mov rdi, rbx
	call r15
	mov rsi, qword ptr [rbp - 192]
	mov rdx, qword ptr [rbp - 160]
	mov rdi, r12
	.byte 0x67,0xe8,0x7b,0xec,0xff,0xff
	vmovd xmm0, r13d
	vpinsrd xmm0, xmm0, dword ptr [rbp - 44], 1
	vmovaps xmm3, xmmword ptr [rbp - 96]
	mov rbx, qword ptr [rbp - 216]
	mov r15, qword ptr [rbp - 224]
	vpinsrd xmm0, xmm0, r14d, 2
	vpinsrd xmm0, xmm0, dword ptr [rbp - 56], 3
.L16b6b1:
	vmovdqa ymm2, ymmword ptr [rip + online_crypto_block_aecf00]
	vpshufd xmm1, xmm0, 80
	vpshufd xmm0, xmm0, 250
	vpermq ymm1, ymm1, 80
	vpermq ymm0, ymm0, 80
	vpshufb ymm0, ymm0, ymm2
	vpshufb ymm1, ymm1, ymm2
	vpackusdw ymm0, ymm1, ymm0
	vextracti128 xmm1, ymm0, 1
	vpackuswb xmm0, xmm0, xmm1
	vpshufd xmm0, xmm0, 216
	vmovdqu xmmword ptr [rbx], xmm0
	vmovups xmmword ptr [r15], xmm3
	add rsp, 1144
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
	.size br_aes_ct64_ctrcbc_encrypt, . - br_aes_ct64_ctrcbc_encrypt
.endif

// Updates the CBC-MAC and decrypts in CTR mode.
.ifndef FROM_C_br_aes_ct64_ctrcbc_decrypt
	.section .text.br_aes_ct64_ctrcbc_decrypt,"ax",@progbits
	.globl br_aes_ct64_ctrcbc_decrypt
	.type br_aes_ct64_ctrcbc_decrypt,@function
br_aes_ct64_ctrcbc_decrypt:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 1128
	mov r14, rsi
	mov esi, dword ptr [rdi + 248]
	mov rbx, rdx
	mov r13, rdi
	lea rdx, [rdi + 8]
	lea rdi, [rbp - 1168]
	mov r15, r8
	mov r12, rcx
	.byte 0x67,0xe8,0x36,0xef,0xff,0xff
	vmovdqu xmm0, xmmword ptr [r14]
	vpshufb xmm1, xmm0, xmmword ptr [rip + online_crypto_block_ab8270]
	vpshufb xmm2, xmm0, xmmword ptr [rip + online_crypto_block_ab93b0]
	vpsllvd xmm1, xmm1, xmmword ptr [rip + online_crypto_block_ab83d0]
	vpsllvd xmm2, xmm2, xmmword ptr [rip + online_crypto_block_ab76f0]
	vpor xmm1, xmm2, xmm1
	vpshufb xmm2, xmm0, xmmword ptr [rip + online_crypto_block_ab7d40]
	vpsrld xmm0, xmm0, 24
	vpor xmm0, xmm2, xmm0
	vpxor xmm2, xmm2, xmm2
	vpor xmm1, xmm1, xmm0
	vmovdqu xmm0, xmmword ptr [rbx]
	vmovdqu ymmword ptr [rbp - 176], ymm2
	vmovdqu ymmword ptr [rbp - 208], ymm2
	test r15, r15
	je .L16b9a4
	mov qword ptr [rbp - 120], r12
	mov qword ptr [rbp - 136], r15
	vpextrd r10d, xmm1, 3
	mov r9d, 4294967294
	mov qword ptr [rbp - 104], r14
	vmovd r14d, xmm1
	vpextrd r8d, xmm1, 1
	vpextrd edi, xmm1, 2
	vmovd eax, xmm0
	vpextrd ecx, xmm0, 3
	mov qword ptr [rbp - 112], rbx
	vpshufd xmm0, xmm0, 233
	xor ebx, ebx
	mov qword ptr [rbp - 128], r13
	mov r15, qword ptr [rbp - 120]
	sub r9d, r10d
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L16b800:
	movbe dword ptr [rbp - 96], r14d
	movbe dword ptr [rbp - 92], r8d
	movbe dword ptr [rbp - 88], edi
	mov esi, r10d
	mov edx, r14d
	mov r14d, r9d
	lea r12, [rip + br_aes_ct64_interleave_in]
	lea r13, [rbp - 208]
	mov dword ptr [rbp - 48], r9d
	xor ecx, dword ptr [r15 + rbx + 12]
	bswap esi
	and r14d, r10d
	inc r10d
	vmovd xmm1, esi
	vpinsrd xmm1, xmm1, dword ptr [r15 + rbx], 1
	shr r14d, 31
	lea rsi, [rbp - 176]
	mov dword ptr [rbp - 44], r10d
	add edi, r14d
	mov dword ptr [rbp - 56], edi
	mov rdi, r13
	mov dword ptr [rbp - 68], ecx
	mov ecx, 0
	vmovq xmm2, qword ptr [r15 + rbx + 4]
	cmovne r14d, ecx
	add r8d, r14d
	cmovne r14d, ecx
	mov dword ptr [rbp - 52], r8d
	add r14d, edx
	lea rdx, [rbp - 96]
	vpunpcklqdq xmm1, xmm1, xmm2
	vmovd xmm2, eax
	vpsllq xmm2, xmm2, 32
	vpunpcklqdq xmm0, xmm2, xmm0
	vpxor xmm0, xmm1, xmm0
	vmovdqu xmmword ptr [rbp - 84], xmm0
	vzeroupper
	call r12
	lea rdi, [rbp - 200]
	lea rsi, [rbp - 168]
	lea rdx, [rbp - 80]
	call r12
	lea r12, [rip + br_aes_ct64_ortho]
	mov rdi, r13
	call r12
	mov rax, qword ptr [rbp - 128]
	lea rsi, [rbp - 1168]
	mov rdx, r13
	mov edi, dword ptr [rax + 248]
	.byte 0x67,0xe8,0x13,0x09,0x00,0x00
	mov rdi, r13
	call r12
	mov rsi, qword ptr [rbp - 208]
	mov rdx, qword ptr [rbp - 176]
	lea r12, [rip + br_aes_ct64_interleave_out]
	lea rdi, [rbp - 96]
	call r12
	mov rsi, qword ptr [rbp - 200]
	mov rdx, qword ptr [rbp - 168]
	lea rdi, [rbp - 80]
	call r12
	vmovdqa xmm0, xmmword ptr [rbp - 96]
	mov r9d, dword ptr [rbp - 48]
	mov r10d, dword ptr [rbp - 44]
	mov r8d, dword ptr [rbp - 52]
	mov edi, dword ptr [rbp - 56]
	dec r9d
	vpshufd xmm1, xmm0, 250
	vpmovzxbd ymm0, xmm0
	vpermq ymm1, ymm1, 80
	vpshufb ymm1, ymm1, ymmword ptr [rip + online_crypto_block_ae82a0]
	vpackusdw ymm0, ymm0, ymm1
	vextracti128 xmm1, ymm0, 1
	vpackuswb xmm0, xmm0, xmm1
	vpshufd xmm0, xmm0, 216
	vpxor xmm0, xmm0, xmmword ptr [r15 + rbx]
	vmovdqu xmmword ptr [r15 + rbx], xmm0
	add rbx, 16
	vmovq xmm0, qword ptr [rbp - 76]
	mov eax, dword ptr [rbp - 80]
	mov ecx, dword ptr [rbp - 68]
	cmp qword ptr [rbp - 136], rbx
	jne .L16b800
	vmovdqa xmm0, xmmword ptr [rbp - 80]
	vmovd xmm1, r14d
	mov rbx, qword ptr [rbp - 112]
	mov r14, qword ptr [rbp - 104]
	vpinsrd xmm1, xmm1, r8d, 1
	vpinsrd xmm1, xmm1, edi, 2
	vpinsrd xmm1, xmm1, r10d, 3
.L16b9a4:
	vmovdqa ymm3, ymmword ptr [rip + online_crypto_block_aecf00]
	vpshufd xmm2, xmm1, 80
	vpshufd xmm1, xmm1, 250
	vpermq ymm2, ymm2, 80
	vpermq ymm1, ymm1, 80
	vpshufb ymm1, ymm1, ymm3
	vpshufb ymm2, ymm2, ymm3
	vpackusdw ymm1, ymm2, ymm1
	vextracti128 xmm2, ymm1, 1
	vpackuswb xmm1, xmm1, xmm2
	vpshufd xmm1, xmm1, 216
	vmovdqu xmmword ptr [r14], xmm1
	vmovdqu xmmword ptr [rbx], xmm0
	add rsp, 1128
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
	.size br_aes_ct64_ctrcbc_decrypt, . - br_aes_ct64_ctrcbc_decrypt
.endif

// Bitsliced AES decryption rounds.
.ifndef FROM_C_br_aes_ct64_bitslice_decrypt
	.section .text.br_aes_ct64_bitslice_decrypt,"ax",@progbits
	.globl br_aes_ct64_bitslice_decrypt
	.type br_aes_ct64_bitslice_decrypt,@function
br_aes_ct64_bitslice_decrypt:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	and rsp, -32
	sub rsp, 320
	lea eax, [8*rdi]
	mov r15, rdx
	mov qword ptr [rsp], rsi
	mov rcx, qword ptr [rsi + 8*rax]
	xor qword ptr [rdx], rcx
	mov rcx, qword ptr [rsi + 8*rax + 8]
	xor qword ptr [rdx + 8], rcx
	mov rcx, qword ptr [rsi + 8*rax + 16]
	xor qword ptr [rdx + 16], rcx
	mov rcx, qword ptr [rsi + 8*rax + 24]
	xor qword ptr [rdx + 24], rcx
	mov rcx, qword ptr [rsi + 8*rax + 32]
	xor qword ptr [rdx + 32], rcx
	mov rcx, qword ptr [rsi + 8*rax + 40]
	xor qword ptr [rdx + 40], rcx
	mov rcx, qword ptr [rsi + 8*rax + 48]
	xor qword ptr [rdx + 48], rcx
	mov rax, qword ptr [rsi + 8*rax + 56]
	xor qword ptr [rdx + 56], rax
	dec edi
	je .L16bfbd
	vbroadcastsd ymm1, qword ptr [rip + online_crypto_long_aeec48]
	vpbroadcastq ymm0, qword ptr [rip + online_crypto_long_aeefc0]
	vpbroadcastq ymm2, qword ptr [rip + online_crypto_long_aee948]
	mov ecx, edi
	lea r12, [8*rcx]
	dec rcx
	vmovaps ymmword ptr [rsp + 224], ymm1
	vpbroadcastq ymm1, qword ptr [rip + online_crypto_long_aeed58]
	vmovdqa ymmword ptr [rsp + 256], ymm0
	vmovdqa ymmword ptr [rsp + 192], ymm2
	vmovdqa ymmword ptr [rsp + 160], ymm1
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L16bad0:
	vmovdqu ymm0, ymmword ptr [r15]
	vmovdqa ymm6, ymmword ptr [rsp + 256]
	vmovdqa ymm8, ymmword ptr [rip + online_crypto_block_ae93a0]
	vmovdqa ymm7, ymmword ptr [rsp + 224]
	vmovdqa ymm9, ymmword ptr [rip + online_crypto_block_ae99c0]
	vmovdqa ymm10, ymmword ptr [rsp + 192]
	vmovdqa ymm11, ymmword ptr [rsp + 160]
	vpxor xmm5, xmm5, xmm5
	vmovdqu ymm1, ymmword ptr [r15 + 32]
	mov qword ptr [rsp + 152], rcx
	mov r13, qword ptr [rsp]
	mov qword ptr [rsp + 64], r12
	vpsllq ymm3, ymm0, 4
	vpblendw ymm2, ymm5, ymm0, 17
	vpshufb ymm4, ymm0, ymm8
	vpand ymm3, ymm3, ymm6
	vpor ymm2, ymm3, ymm2
	vpsrlq ymm3, ymm0, 12
	vpand ymm3, ymm3, ymm7
	vpor ymm3, ymm3, ymm4
	vpsllq ymm4, ymm0, 12
	vpor ymm2, ymm2, ymm3
	vpshufb ymm3, ymm0, ymm9
	vpsrlq ymm0, ymm0, 4
	vpand ymm4, ymm10, ymm4
	vpor ymm3, ymm3, ymm4
	vpand ymm0, ymm11, ymm0
	vpor ymm0, ymm3, ymm0
	vpshufb ymm3, ymm1, ymm8
	vpor ymm0, ymm2, ymm0
	vpsllq ymm2, ymm1, 4
	vmovdqu ymmword ptr [r15], ymm0
	vpblendw ymm0, ymm5, ymm1, 17
	vpand ymm2, ymm2, ymm6
	vpor ymm0, ymm2, ymm0
	vpsrlq ymm2, ymm1, 12
	vpand ymm2, ymm2, ymm7
	vpor ymm2, ymm2, ymm3
	vpsllq ymm3, ymm1, 12
	vpor ymm0, ymm0, ymm2
	vpshufb ymm2, ymm1, ymm9
	vpsrlq ymm1, ymm1, 4
	vpand ymm3, ymm10, ymm3
	vpor ymm2, ymm2, ymm3
	vpand ymm1, ymm11, ymm1
	vpor ymm1, ymm2, ymm1
	vpor ymm0, ymm0, ymm1
	vmovdqu ymmword ptr [r15 + 32], ymm0
	mov rdi, qword ptr [r15 + 24]
	mov r9, qword ptr [r15 + 32]
	mov rcx, qword ptr [r15 + 40]
	mov rdx, qword ptr [r15]
	mov rbx, qword ptr [r15 + 8]
	mov rsi, qword ptr [r15 + 16]
	mov r11, qword ptr [r15 + 48]
	mov rax, qword ptr [r15 + 56]
	mov r10, rdi
	mov r8, r9
	xor rdi, rbx
	mov r14, rcx
	xor r10, rdx
	xor r8, rbx
	xor rdi, r11
	xor r14, r10
	xor r10, r11
	xor r11, r8
	xor r8, rax
	xor rax, rsi
	xor rsi, rdx
	xor r9, rax
	xor rax, rcx
	mov qword ptr [r15 + 56], r11
	mov qword ptr [r15 + 48], r14
	xor rsi, rcx
	not r8
	mov qword ptr [r15 + 40], r9
	mov qword ptr [r15 + 32], rdi
	mov rdi, r15
	not rax
	mov qword ptr [r15 + 24], rsi
	mov qword ptr [r15 + 16], r8
	mov qword ptr [r15 + 8], r10
	mov qword ptr [r15], rax
	vzeroupper
	.byte 0x67,0xe8,0xf9,0xe0,0xff,0xff
	mov r8, qword ptr [r15 + 24]
	mov r10, qword ptr [r15 + 32]
	mov rax, qword ptr [r15 + 40]
	mov rdx, qword ptr [r15]
	mov rdi, qword ptr [r15 + 8]
	mov r12, qword ptr [r15 + 48]
	mov rbx, qword ptr [r15 + 16]
	mov r9, qword ptr [r15 + 56]
	mov r14, r8
	mov rcx, r10
	xor r8, rdi
	mov r11, rax
	xor r14, rdx
	xor rcx, rdi
	xor r8, r12
	xor r11, r14
	xor r14, r12
	xor r12, rcx
	xor rcx, r9
	xor r9, rbx
	xor rbx, rdx
	xor r10, r9
	xor r9, rax
	xor rbx, rax
	not rcx
	mov rax, qword ptr [rsp + 64]
	mov qword ptr [r15 + 56], r12
	mov qword ptr [r15 + 48], r11
	and eax, -8
	not r9
	mov qword ptr [r15 + 40], r10
	mov qword ptr [r15 + 32], r8
	mov qword ptr [r15 + 24], rbx
	mov qword ptr [r15 + 16], rcx
	mov qword ptr [r15 + 8], r14
	mov qword ptr [r15], r9
	xor r9, qword ptr [r13 + 8*rax]
	mov qword ptr [r15], r9
	xor r14, qword ptr [r13 + 8*rax + 8]
	mov qword ptr [r15 + 8], r14
	mov rsi, r14
	xor rcx, qword ptr [r13 + 8*rax + 16]
	mov qword ptr [r15 + 16], rcx
	xor rbx, qword ptr [r13 + 8*rax + 24]
	mov qword ptr [r15 + 24], rbx
	mov qword ptr [rsp + 8], rbx
	rorx rbx, r14, 16
	xor r8, qword ptr [r13 + 8*rax + 32]
	mov qword ptr [rsp + 48], rbx
	mov qword ptr [r15 + 32], r8
	mov qword ptr [rsp + 32], r8
	xor r10, qword ptr [r13 + 8*rax + 40]
	mov qword ptr [r15 + 40], r10
	rorx rdx, r10, 16
	mov r14, r10
	mov qword ptr [rsp + 136], r10
	xor r10, r9
	xor r11, qword ptr [r13 + 8*rax + 48]
	xor r14, rdx
	mov qword ptr [rsp + 56], rdx
	mov qword ptr [rsp + 104], r10
	mov qword ptr [r15 + 48], r11
	rorx rdi, r11, 16
	xor r12, qword ptr [r13 + 8*rax + 56]
	mov rax, rdi
	mov r13, r11
	mov r11, rsi
	mov rdx, rdi
	mov qword ptr [rsp + 144], rdi
	rorx rdi, r9, 16
	xor rax, rbx
	mov qword ptr [rsp + 96], rdi
	mov qword ptr [rsp + 128], rax
	xor rax, rsi
	mov rsi, r14
	xor rsi, r12
	mov qword ptr [rsp + 40], r12
	xor rsi, rax
	rorx rax, r12, 16
	mov r12, r11
	xor rdx, rax
	mov qword ptr [rsp + 120], rax
	rorx rax, rsi, 32
	xor r12, rcx
	mov rsi, rdx
	mov qword ptr [rsp + 72], r12
	mov r12, r8
	rorx r8, r8, 16
	xor rsi, rdi
	xor r12, r8
	mov qword ptr [rsp + 24], r8
	mov r8, rcx
	xor rsi, rbx
	mov rbx, r14
	xor r12, r14
	xor r8, rdx
	xor rsi, r10
	xor rbx, rdi
	xor rsi, rax
	mov rax, r11
	mov r11, r13
	mov rdi, rbx
	xor rax, r9
	xor r9, r13
	mov r13, qword ptr [rsp + 8]
	mov qword ptr [rsp + 112], rsi
	xor rdi, r11
	mov rsi, rax
	mov qword ptr [rsp + 80], rax
	rorx rax, rcx, 16
	xor rbx, rsi
	xor r9, rax
	xor rbx, rcx
	xor r8, r9
	mov r9, qword ptr [rsp + 120]
	rorx r10, r13, 16
	xor rcx, r13
	xor rbx, rax
	mov r13, qword ptr [rsp + 56]
	mov qword ptr [rsp + 16], r10
	xor r10, r14
	xor r14, rax
	mov qword ptr [rsp + 88], r10
	mov r10, rdx
	xor r10, rsi
	xor r10, qword ptr [rsp + 48]
	mov rsi, qword ptr [rsp + 96]
	xor r10, rax
	xor rax, rdx
	xor rax, rcx
	xor rax, qword ptr [rsp + 32]
	xor rcx, r11
	xor rax, qword ptr [rsp + 24]
	xor rcx, r14
	mov r14, qword ptr [rsp + 40]
	xor rcx, rdx
	rorx rcx, rcx, 32
	xor rdi, r14
	xor rax, rcx
	mov rcx, r11
	xor rcx, r13
	xor rax, rcx
	xor rcx, rsi
	xor rcx, qword ptr [rsp + 104]
	rorx rcx, rcx, 32
	xor rdi, rcx
	rorx rcx, r8, 32
	mov r8, qword ptr [rsp + 8]
	xor r10, rcx
	mov rcx, qword ptr [rsp + 112]
	xor rdi, r9
	mov qword ptr [r15], rdi
	mov rdi, qword ptr [rsp + 80]
	xor r10, r11
	xor rcx, r13
	mov r13, r9
	mov qword ptr [r15 + 8], rcx
	mov rcx, r9
	xor rdi, r8
	mov r9, qword ptr [rsp + 48]
	mov qword ptr [r15 + 16], r10
	mov r10, qword ptr [rsp + 32]
	xor rcx, r11
	xor rcx, rsi
	mov rsi, qword ptr [rsp + 128]
	xor rdi, rcx
	mov rcx, qword ptr [rsp + 88]
	xor r9, rdx
	xor rcx, r14
	xor rcx, rdi
	rorx rcx, rcx, 32
	xor rbx, rcx
	mov rcx, qword ptr [rsp + 72]
	xor r9, rcx
	xor rsi, rcx
	mov rcx, qword ptr [rsp + 16]
	xor r12, rsi
	xor r9, r8
	mov r8, r8
	xor r12, r14
	xor r8, r10
	rorx rdi, r12, 32
	mov r12, qword ptr [rsp + 64]
	xor r9, rcx
	xor rcx, r11
	xor r9, rdi
	xor rbx, rcx
	mov rdi, qword ptr [rsp + 24]
	mov r14, r9
	mov r9, r11
	mov r11, qword ptr [rsp + 136]
	mov qword ptr [r15 + 24], rbx
	mov rbx, qword ptr [rsp + 56]
	add r12, -8
	xor r13, rdi
	xor rdi, r11
	xor rdi, rbx
	xor rdi, r14
	mov qword ptr [r15 + 32], rdi
	mov rdi, qword ptr [rsp + 40]
	mov qword ptr [r15 + 40], rax
	mov rax, r8
	mov r8, r8
	xor rax, rdi
	xor rax, rcx
	mov rcx, qword ptr [rsp + 152]
	xor rax, rdx
	xor rdx, qword ptr [rsp + 16]
	rorx rax, rax, 32
	xor rdx, r8
	xor rdx, r11
	xor r11, r10
	xor rdx, rax
	mov rax, rbx
	xor r13, r11
	xor rax, rdi
	xor rdi, r13
	xor r13, r9
	xor rax, rdx
	mov qword ptr [r15 + 48], rax
	rorx rax, rdi, 32
	xor rax, qword ptr [rsp + 144]
	xor r13, rax
	mov eax, ecx
	dec rcx
	mov qword ptr [r15 + 56], r13
	test eax, eax
	jne .L16bad0
.L16bfbd:
	vmovdqu ymm1, ymmword ptr [r15]
	vpbroadcastq ymm5, qword ptr [rip + online_crypto_long_aeefc0]
	vmovdqa ymm7, ymmword ptr [rip + online_crypto_block_ae93a0]
	vpbroadcastq ymm6, qword ptr [rip + online_crypto_long_aeec48]
	vmovdqa ymm12, ymmword ptr [rip + online_crypto_block_ae99c0]
	vpbroadcastq ymm10, qword ptr [rip + online_crypto_long_aee948]
	vpbroadcastq ymm11, qword ptr [rip + online_crypto_long_aeed58]
	vpxor xmm2, xmm2, xmm2
	vmovdqu ymm0, ymmword ptr [r15 + 32]
	vpsllq ymm4, ymm1, 4
	vpblendw ymm3, ymm2, ymm1, 17
	vpsllq ymm9, ymm1, 12
	vpshufb ymm8, ymm1, ymm7
	vpand ymm4, ymm4, ymm5
	vpand ymm9, ymm9, ymm10
	vpor ymm3, ymm4, ymm3
	vpsrlq ymm4, ymm1, 12
	vpand ymm4, ymm4, ymm6
	vpor ymm4, ymm8, ymm4
	vpshufb ymm8, ymm1, ymm12
	vpsrlq ymm1, ymm1, 4
	vpor ymm8, ymm8, ymm9
	vpand ymm1, ymm11, ymm1
	vpor ymm3, ymm3, ymm4
	vpor ymm1, ymm8, ymm1
	vpor ymm1, ymm3, ymm1
	vpshufb ymm3, ymm0, ymm7
	vmovdqu ymmword ptr [r15], ymm1
	vpblendw ymm1, ymm2, ymm0, 17
	vpsllq ymm2, ymm0, 4
	vpand ymm2, ymm2, ymm5
	vpor ymm1, ymm2, ymm1
	vpsrlq ymm2, ymm0, 12
	vpand ymm2, ymm2, ymm6
	vpor ymm2, ymm2, ymm3
	vpsllq ymm3, ymm0, 12
	vpor ymm1, ymm1, ymm2
	vpshufb ymm2, ymm0, ymm12
	vpsrlq ymm0, ymm0, 4
	vpand ymm3, ymm10, ymm3
	vpor ymm2, ymm2, ymm3
	vpand ymm0, ymm11, ymm0
	vpor ymm0, ymm2, ymm0
	vpor ymm0, ymm1, ymm0
	vmovdqu ymmword ptr [r15 + 32], ymm0
	mov rdi, qword ptr [r15 + 24]
	mov r9, qword ptr [r15 + 32]
	mov rcx, qword ptr [r15 + 40]
	mov rdx, qword ptr [r15]
	mov rbx, qword ptr [r15 + 8]
	mov rsi, qword ptr [r15 + 16]
	mov r11, qword ptr [r15 + 48]
	mov rax, qword ptr [r15 + 56]
	mov r10, rdi
	mov r8, r9
	xor rdi, rbx
	mov r14, rcx
	xor r10, rdx
	xor r8, rbx
	xor rdi, r11
	xor r14, r10
	xor r10, r11
	xor r11, r8
	xor r8, rax
	xor rax, rsi
	xor rsi, rdx
	xor r9, rax
	xor rax, rcx
	mov qword ptr [r15 + 56], r11
	mov qword ptr [r15 + 48], r14
	xor rsi, rcx
	not r8
	mov qword ptr [r15 + 40], r9
	mov qword ptr [r15 + 32], rdi
	mov rdi, r15
	not rax
	mov qword ptr [r15 + 24], rsi
	mov qword ptr [r15 + 16], r8
	mov qword ptr [r15 + 8], r10
	mov qword ptr [r15], rax
	vzeroupper
	.byte 0x67,0xe8,0x1b,0xdc,0xff,0xff
	mov rcx, qword ptr [r15 + 24]
	mov rax, qword ptr [r15 + 32]
	mov r11, qword ptr [r15 + 40]
	mov r10, qword ptr [r15]
	mov r8, qword ptr [r15 + 8]
	mov rdx, qword ptr [r15 + 16]
	mov rbx, qword ptr [r15 + 48]
	mov rdi, qword ptr [r15 + 56]
	mov r13, qword ptr [rsp]
	mov r9, rcx
	mov rsi, rax
	xor rcx, r8
	mov r14, r11
	xor r9, r10
	xor rsi, r8
	xor rcx, rbx
	xor r14, r9
	xor r9, rbx
	xor rbx, rsi
	xor rsi, rdi
	xor rdi, rdx
	xor rdx, r10
	xor rax, rdi
	xor rdi, r11
	xor rdx, r11
	not rsi
	mov qword ptr [r15 + 56], rbx
	mov qword ptr [r15 + 48], r14
	not rdi
	mov qword ptr [r15 + 40], rax
	mov qword ptr [r15 + 32], rcx
	mov qword ptr [r15 + 24], rdx
	mov qword ptr [r15 + 16], rsi
	mov qword ptr [r15 + 8], r9
	mov qword ptr [r15], rdi
	xor rdi, qword ptr [r13]
	mov qword ptr [r15], rdi
	xor r9, qword ptr [r13 + 8]
	mov qword ptr [r15 + 8], r9
	xor rsi, qword ptr [r13 + 16]
	mov qword ptr [r15 + 16], rsi
	xor rdx, qword ptr [r13 + 24]
	mov qword ptr [r15 + 24], rdx
	xor rcx, qword ptr [r13 + 32]
	mov qword ptr [r15 + 32], rcx
	xor rax, qword ptr [r13 + 40]
	mov qword ptr [r15 + 40], rax
	xor r14, qword ptr [r13 + 48]
	mov qword ptr [r15 + 48], r14
	xor rbx, qword ptr [r13 + 56]
	mov qword ptr [r15 + 56], rbx
	lea rsp, [rbp - 40]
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
	.size br_aes_ct64_bitslice_decrypt, . - br_aes_ct64_bitslice_decrypt
.endif

// Bitsliced AES encryption rounds.
.ifndef FROM_C_br_aes_ct64_bitslice_encrypt
	.section .text.br_aes_ct64_bitslice_encrypt,"ax",@progbits
	.globl br_aes_ct64_bitslice_encrypt
	.type br_aes_ct64_bitslice_encrypt,@function
br_aes_ct64_bitslice_encrypt:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	and rsp, -32
	sub rsp, 192
	mov rax, qword ptr [rsi]
	mov rbx, rdx
	mov r14, rsi
	mov qword ptr [rsp + 8], rdi
	xor qword ptr [rdx], rax
	mov rax, qword ptr [rsi + 8]
	xor qword ptr [rdx + 8], rax
	mov rax, qword ptr [rsi + 16]
	xor qword ptr [rdx + 16], rax
	mov rax, qword ptr [rsi + 24]
	xor qword ptr [rdx + 24], rax
	mov rax, qword ptr [rsi + 32]
	xor qword ptr [rdx + 32], rax
	mov rax, qword ptr [rsi + 40]
	xor qword ptr [rdx + 40], rax
	mov rax, qword ptr [rsi + 48]
	xor qword ptr [rdx + 48], rax
	mov rax, qword ptr [rsi + 56]
	xor qword ptr [rdx + 56], rax
	cmp edi, 2
	jb .L16c4e7
	vbroadcastsd ymm1, qword ptr [rip + online_crypto_long_aee378]
	vpbroadcastq ymm0, qword ptr [rip + online_crypto_long_aeefc8]
	vpbroadcastq ymm2, qword ptr [rip + online_crypto_long_aeeda0]
	mov eax, dword ptr [rsp + 8]
	mov r13d, 8
	shl rax, 3
	mov qword ptr [rsp + 16], rax
	vmovaps ymmword ptr [rsp + 96], ymm1
	vpbroadcastq ymm1, qword ptr [rip + online_crypto_long_aee8e0]
	vmovdqa ymmword ptr [rsp + 128], ymm0
	vmovdqa ymmword ptr [rsp + 64], ymm2
	vmovdqa ymmword ptr [rsp + 32], ymm1
	.byte 0x0f,0x1f,0x40,0x00
.L16c2b0:
	mov rdi, rbx
	vzeroupper
	.byte 0x67,0xe8,0x84,0xda,0xff,0xff
	vmovdqu ymm1, ymmword ptr [rbx]
	vmovdqa ymm8, ymmword ptr [rsp + 128]
	vmovdqa ymm10, ymmword ptr [rip + online_crypto_block_ae99c0]
	vmovdqa ymm9, ymmword ptr [rsp + 96]
	vmovdqa ymm11, ymmword ptr [rip + online_crypto_block_ae93a0]
	vmovdqa ymm12, ymmword ptr [rsp + 64]
	vmovdqu ymm0, ymmword ptr [rbx + 32]
	vmovdqa ymm13, ymmword ptr [rsp + 32]
	vpxor xmm7, xmm7, xmm7
	vpsrlq ymm3, ymm1, 4
	vpsllq ymm4, ymm1, 12
	vpsrlq ymm6, ymm1, 12
	vpblendw ymm2, ymm7, ymm1, 17
	vpshufb ymm5, ymm1, ymm10
	vpand ymm3, ymm8, ymm3
	vpand ymm4, ymm9, ymm4
	vpand ymm6, ymm12, ymm6
	vpor ymm2, ymm3, ymm2
	vpshufb ymm3, ymm1, ymm11
	vpor ymm4, ymm4, ymm5
	vpsllq ymm1, ymm1, 4
	vpblendw ymm5, ymm7, ymm0, 17
	vpor ymm3, ymm3, ymm6
	vpsrlq ymm6, ymm0, 4
	vpor ymm2, ymm2, ymm4
	vpsllq ymm4, ymm0, 12
	vpand ymm1, ymm13, ymm1
	vpand ymm6, ymm8, ymm6
	vpand ymm4, ymm9, ymm4
	vpor ymm1, ymm3, ymm1
	vpor ymm5, ymm6, ymm5
	vpshufb ymm6, ymm0, ymm10
	vpor ymm1, ymm2, ymm1
	vpor ymm3, ymm4, ymm6
	vpsrlq ymm6, ymm0, 12
	vpshufb ymm4, ymm0, ymm11
	vpsllq ymm0, ymm0, 4
	vmovdqu ymmword ptr [rbx], ymm1
	vpand ymm6, ymm12, ymm6
	vpand ymm0, ymm13, ymm0
	vpor ymm3, ymm5, ymm3
	vpor ymm4, ymm4, ymm6
	vpor ymm0, ymm4, ymm0
	vpor ymm0, ymm3, ymm0
	vmovdqu ymmword ptr [rbx + 32], ymm0
	mov rdi, qword ptr [rbx]
	mov r9, qword ptr [rbx + 56]
	mov rsi, qword ptr [rbx + 8]
	mov rdx, qword ptr [rbx + 16]
	mov rcx, qword ptr [rbx + 24]
	mov rax, qword ptr [rbx + 32]
	rorx r15, r9, 16
	rorx r8, rdi, 16
	rorx r12, rsi, 16
	rorx r10, rdx, 16
	rorx r11, rcx, 16
	xor r9, r15
	xor rdi, r8
	mov qword ptr [rsp + 24], r15
	xor rsi, r12
	xor rdx, r10
	xor rcx, r11
	rorx r15, rdi, 32
	xor r8, r9
	xor rdi, r9
	xor r8, r15
	rorx r15, rsi, 32
	xor rsi, r10
	rorx r10, rax, 16
	xor rdi, r15
	rorx r15, rdx, 32
	xor rdx, r9
	xor rax, r10
	xor rsi, r15
	rorx r15, rcx, 32
	xor rcx, r9
	xor rdi, r12
	rorx r9, r9, 32
	xor rdx, r15
	rorx r15, rax, 32
	xor rcx, r15
	mov r15, qword ptr [rbx + 40]
	xor rdx, r11
	xor rcx, r10
	rorx r12, r15, 16
	xor r15, r12
	xor rax, r12
	mov r12, qword ptr [rbx + 48]
	mov qword ptr [rbx], r8
	mov qword ptr [rbx + 8], rdi
	mov qword ptr [rbx + 16], rsi
	mov qword ptr [rbx + 24], rdx
	mov qword ptr [rbx + 32], rcx
	rorx r11, r15, 32
	xor rax, r11
	mov qword ptr [rbx + 40], rax
	rorx r10, r12, 16
	xor r12, r10
	xor r15, r10
	rorx r10, r12, 32
	xor r12, qword ptr [rsp + 24]
	xor r15, r10
	mov qword ptr [rbx + 48], r15
	xor r12, r9
	mov r9d, r13d
	add r13, 8
	mov qword ptr [rbx + 56], r12
	and r9d, -8
	xor r8, qword ptr [r14 + 8*r9]
	mov qword ptr [rbx], r8
	xor rdi, qword ptr [r14 + 8*r9 + 8]
	mov qword ptr [rbx + 8], rdi
	xor rsi, qword ptr [r14 + 8*r9 + 16]
	mov qword ptr [rbx + 16], rsi
	xor rdx, qword ptr [r14 + 8*r9 + 24]
	mov qword ptr [rbx + 24], rdx
	xor rcx, qword ptr [r14 + 8*r9 + 32]
	mov qword ptr [rbx + 32], rcx
	xor rax, qword ptr [r14 + 8*r9 + 40]
	mov qword ptr [rbx + 40], rax
	xor r15, qword ptr [r14 + 8*r9 + 48]
	mov qword ptr [rbx + 48], r15
	xor r12, qword ptr [r14 + 8*r9 + 56]
	mov qword ptr [rbx + 56], r12
	cmp qword ptr [rsp + 16], r13
	jne .L16c2b0
.L16c4e7:
	mov rdi, rbx
	vzeroupper
	.byte 0x67,0xe8,0x4d,0xd8,0xff,0xff
	vmovdqu ymm1, ymmword ptr [rbx]
	vpbroadcastq ymm5, qword ptr [rip + online_crypto_long_aeefc8]
	vmovdqa ymm7, ymmword ptr [rip + online_crypto_block_ae99c0]
	vpbroadcastq ymm6, qword ptr [rip + online_crypto_long_aee378]
	vmovdqa ymm12, ymmword ptr [rip + online_crypto_block_ae93a0]
	vpbroadcastq ymm10, qword ptr [rip + online_crypto_long_aeeda0]
	vpbroadcastq ymm11, qword ptr [rip + online_crypto_long_aee8e0]
	vpxor xmm2, xmm2, xmm2
	vmovdqu ymm0, ymmword ptr [rbx + 32]
	mov rcx, qword ptr [rsp + 8]
	shl ecx, 3
	vpsrlq ymm4, ymm1, 4
	vpblendw ymm3, ymm2, ymm1, 17
	vpsrlq ymm9, ymm1, 12
	vpshufb ymm8, ymm1, ymm7
	vpand ymm4, ymm4, ymm5
	vpand ymm9, ymm9, ymm10
	vpor ymm3, ymm4, ymm3
	vpsllq ymm4, ymm1, 12
	vpand ymm4, ymm4, ymm6
	vpor ymm4, ymm8, ymm4
	vpshufb ymm8, ymm1, ymm12
	vpsllq ymm1, ymm1, 4
	vpor ymm8, ymm8, ymm9
	vpand ymm1, ymm11, ymm1
	vpor ymm3, ymm3, ymm4
	vpor ymm1, ymm8, ymm1
	vpor ymm1, ymm3, ymm1
	vpshufb ymm3, ymm0, ymm7
	vmovdqu ymmword ptr [rbx], ymm1
	vpblendw ymm1, ymm2, ymm0, 17
	vpsrlq ymm2, ymm0, 4
	vpand ymm2, ymm2, ymm5
	vpor ymm1, ymm2, ymm1
	vpsllq ymm2, ymm0, 12
	vpand ymm2, ymm2, ymm6
	vpor ymm2, ymm2, ymm3
	vpsrlq ymm3, ymm0, 12
	vpor ymm1, ymm1, ymm2
	vpshufb ymm2, ymm0, ymm12
	vpsllq ymm0, ymm0, 4
	vpand ymm3, ymm10, ymm3
	vpor ymm2, ymm2, ymm3
	vpand ymm0, ymm11, ymm0
	vpor ymm0, ymm2, ymm0
	vpor ymm0, ymm1, ymm0
	vmovdqu ymmword ptr [rbx + 32], ymm0
	mov rax, qword ptr [r14 + 8*rcx]
	xor qword ptr [rbx], rax
	mov rax, qword ptr [r14 + 8*rcx + 8]
	xor qword ptr [rbx + 8], rax
	mov rax, qword ptr [r14 + 8*rcx + 16]
	xor qword ptr [rbx + 16], rax
	mov rax, qword ptr [r14 + 8*rcx + 24]
	xor qword ptr [rbx + 24], rax
	mov rax, qword ptr [r14 + 8*rcx + 32]
	xor qword ptr [rbx + 32], rax
	mov rax, qword ptr [r14 + 8*rcx + 40]
	xor qword ptr [rbx + 40], rax
	mov rax, qword ptr [r14 + 8*rcx + 48]
	xor qword ptr [rbx + 48], rax
	mov rax, qword ptr [r14 + 8*rcx + 56]
	xor qword ptr [rbx + 56], rax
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
	.size br_aes_ct64_bitslice_encrypt, . - br_aes_ct64_bitslice_encrypt
.endif

// Sets up AES CBC decryption, 32 bit version.
.ifndef FROM_C_br_aes_ct_cbcdec_init
	.section .text.br_aes_ct_cbcdec_init,"ax",@progbits
	.globl br_aes_ct_cbcdec_init
	.type br_aes_ct_cbcdec_init,@function
br_aes_ct_cbcdec_init:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	lea rax, [rip + online_crypto_data_a3af30]
	mov rbx, rdi
	mov qword ptr [rdi], rax
	add rdi, 8
	.byte 0x67,0xe8,0x43,0x06,0x00,0x00
	mov dword ptr [rbx + 248], eax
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
	.size br_aes_ct_cbcdec_init, . - br_aes_ct_cbcdec_init
.endif

// Decrypts in CBC mode.
.ifndef FROM_C_br_aes_ct_cbcdec_run
	.section .text.br_aes_ct_cbcdec_run,"ax",@progbits
	.globl br_aes_ct_cbcdec_run
	.type br_aes_ct_cbcdec_run,@function
br_aes_ct_cbcdec_run:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 584
	mov rbx, rsi
	mov esi, dword ptr [rdi + 248]
	mov r15, rdx
	mov qword ptr [rbp - 96], rdi
	lea rdx, [rdi + 8]
	lea rdi, [rbp - 624]
	mov r14, rcx
	.byte 0x67,0xe8,0x58,0x0a,0x00,0x00
	test r14, r14
	je .L16c7d2
	vmovdqu xmm0, xmmword ptr [rbx]
	add r15, 16
	mov qword ptr [rbp - 88], rbx
	nop dword ptr [rax]
.L16c6c0:
	vmovups xmm1, xmmword ptr [r15 - 16]
	vmovdqa xmmword ptr [rbp - 144], xmm0
	vmovss dword ptr [rbp - 80], xmm1
	vextractps dword ptr [rbp - 72], xmm1, 1
	vextractps dword ptr [rbp - 64], xmm1, 2
	vmovaps xmmword ptr [rbp - 112], xmm1
	vextractps dword ptr [rbp - 56], xmm1, 3
	cmp r14, 32
	jb .L16c710
	vmovdqu xmm0, xmmword ptr [r15]
	mov eax, dword ptr [r15 + 8]
	mov ecx, dword ptr [r15]
	mov edx, dword ptr [r15 + 4]
	jmp .L16c71a
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L16c710:
	vpxor xmm0, xmm0, xmm0
	xor eax, eax
	xor edx, edx
	xor ecx, ecx
.L16c71a:
	lea rbx, [rip + br_aes_ct_ortho]
	lea r13, [rbp - 80]
	mov dword ptr [rbp - 76], ecx
	mov dword ptr [rbp - 68], edx
	mov dword ptr [rbp - 60], eax
	mov dword ptr [rbp - 48], ecx
	mov dword ptr [rbp - 44], edx
	mov r12d, eax
	vmovdqa xmmword ptr [rbp - 128], xmm0
	vpextrd dword ptr [rbp - 52], xmm0, 3
	mov rdi, r13
	call rbx
	mov rax, qword ptr [rbp - 96]
	lea rsi, [rbp - 624]
	mov rdx, r13
	mov edi, dword ptr [rax + 248]
	.byte 0x67,0xe8,0x9e,0x0a,0x00,0x00
	mov rdi, r13
	call rbx
	vmovaps xmm0, xmmword ptr [rbp - 80]
	vshufps xmm0, xmm0, xmmword ptr [rbp - 64], 136
	vxorps xmm0, xmm0, xmmword ptr [rbp - 144]
	vmovups xmmword ptr [r15 - 16], xmm0
	cmp r14, 31
	jbe .L16c7e1
	vpshufd xmm0, xmmword ptr [rbp - 76], 232
	vmovdqa xmm1, xmmword ptr [rbp - 128]
	lea rax, [r15 - 16]
	add r15, 32
	add r14, -32
	vpinsrd xmm0, xmm0, dword ptr [rbp - 60], 2
	vpinsrd xmm0, xmm0, dword ptr [rbp - 52], 3
	vpxor xmm0, xmm0, xmmword ptr [rbp - 112]
	vmovdqu xmmword ptr [rax + 16], xmm0
	vmovdqa xmm0, xmm1
	jne .L16c6c0
	mov rbx, qword ptr [rbp - 88]
	mov r13d, dword ptr [rbp - 48]
	mov edx, dword ptr [rbp - 44]
	vpextrd eax, xmm1, 3
	jmp .L16c801
.L16c7d2:
	mov r13d, dword ptr [rbx]
	mov edx, dword ptr [rbx + 4]
	mov r12d, dword ptr [rbx + 8]
	mov eax, dword ptr [rbx + 12]
	jmp .L16c801
.L16c7e1:
	vmovdqa xmm0, xmmword ptr [rbp - 112]
	mov rbx, qword ptr [rbp - 88]
	vmovd r13d, xmm0
	vpextrd edx, xmm0, 1
	vpextrd r12d, xmm0, 2
	vpextrd eax, xmm0, 3
.L16c801:
	mov dword ptr [rbx], r13d
	mov dword ptr [rbx + 4], edx
	mov dword ptr [rbx + 8], r12d
	mov dword ptr [rbx + 12], eax
	add rsp, 584
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size br_aes_ct_cbcdec_run, . - br_aes_ct_cbcdec_run
.endif

// Bitsliced AES S-box on 32 bit words.
.ifndef FROM_C_br_aes_ct_bitslice_Sbox
	.section .text.br_aes_ct_bitslice_Sbox,"ax",@progbits
	.globl br_aes_ct_bitslice_Sbox
	.type br_aes_ct_bitslice_Sbox,@function
br_aes_ct_bitslice_Sbox:
	push rbp
	push r15
	push r14
	push r13
	push r12
	push rbx
	mov rcx, rdi
	mov edx, dword ptr [rdi + 28]
	mov eax, dword ptr [rdi + 24]
	mov edi, dword ptr [rdi + 16]
	mov ebp, dword ptr [rcx + 8]
	mov r9d, dword ptr [rcx + 4]
	mov r8, rcx
	mov esi, dword ptr [rcx]
	mov r11, r8
	mov r15d, dword ptr [r8 + 20]
	mov qword ptr [rsp - 8], r8
	mov dword ptr [rsp - 44], edx
	mov ecx, ebp
	mov r8d, esi
	mov dword ptr [rsp - 48], esi
	xor ecx, edi
	xor r15d, eax
	mov r10d, ecx
	mov ecx, r9d
	xor r8d, r15d
	xor ecx, edx
	mov esi, r8d
	mov dword ptr [rsp - 12], r10d
	xor r9d, r8d
	mov dword ptr [rsp - 68], r8d
	mov ebx, ecx
	mov dword ptr [rsp - 64], ecx
	mov ecx, ebp
	xor esi, edi
	xor edi, edx
	mov r12d, r9d
	mov dword ptr [rsp - 36], r9d
	xor ecx, edx
	xor ebx, r10d
	mov dword ptr [rsp - 56], esi
	mov dword ptr [rsp - 16], edi
	mov r14d, ecx
	mov ecx, dword ptr [r11 + 12]
	mov dword ptr [rsp - 32], ebx
	xor r12d, r14d
	mov edx, r14d
	mov dword ptr [rsp - 24], r14d
	mov dword ptr [rsp - 28], r12d
	xor ecx, ebx
	xor ebp, ecx
	xor ecx, eax
	mov r13d, ebp
	mov r11d, ecx
	mov dword ptr [rsp - 60], ebp
	xor r13d, r15d
	xor r11d, edi
	mov eax, r13d
	xor r15d, r11d
	xor eax, r11d
	mov esi, eax
	mov dword ptr [rsp - 20], eax
	mov eax, r11d
	and eax, edi
	mov edi, esi
	mov esi, r13d
	and edi, r10d
	mov r10d, dword ptr [rsp - 48]
	and esi, r14d
	mov r14d, ebp
	xor edi, eax
	xor esi, eax
	mov eax, ebp
	and eax, ebx
	mov ebx, dword ptr [rsp - 68]
	xor ecx, eax
	xor r14d, r10d
	mov r8d, r14d
	mov dword ptr [rsp - 52], r14d
	mov r14d, r11d
	and r8d, r12d
	mov r12d, dword ptr [rsp - 56]
	xor r14d, r10d
	xor ecx, r8d
	mov r8d, r15d
	xor ecx, edi
	and r12d, r10d
	xor r12d, edx
	mov edx, dword ptr [rsp - 64]
	xor r12d, r13d
	xor r12d, eax
	mov eax, r9d
	and eax, ebx
	xor r12d, esi
	and r8d, edx
	xor eax, r15d
	xor eax, r8d
	xor eax, edx
	mov edx, dword ptr [rsp - 44]
	xor eax, edi
	mov edi, ebx
	xor edi, edx
	xor r8d, edx
	mov edx, r14d
	and edx, edi
	mov dword ptr [rsp - 40], edi
	xor edx, r15d
	xor r8d, edx
	mov edx, ecx
	and ecx, eax
	xor r8d, esi
	xor edx, r12d
	mov esi, r8d
	mov r9d, r8d
	xor esi, ecx
	xor r9d, eax
	mov edi, esi
	and edi, edx
	xor edi, r12d
	xor r12d, ecx
	and r12d, r9d
	and r14d, edi
	mov ebp, r12d
	xor r12d, ecx
	and r12d, r8d
	xor ebp, r8d
	xor eax, r12d
	xor r12d, esi
	mov esi, edi
	and r12d, edi
	mov r9d, eax
	and dword ptr [rsp - 60], eax
	xor esi, ebp
	and eax, dword ptr [rsp - 32]
	xor r12d, edx
	mov edx, r10d
	xor r9d, ebp
	and r11d, esi
	mov r8d, r12d
	mov ecx, r12d
	and dword ptr [rsp - 52], r9d
	and edx, ebp
	and ebp, dword ptr [rsp - 56]
	and ebx, r12d
	and r12d, dword ptr [rsp - 36]
	xor r8d, edi
	xor ecx, r9d
	and r9d, dword ptr [rsp - 28]
	mov dword ptr [rsp - 68], ebx
	mov ebx, dword ptr [rsp - 20]
	and edi, dword ptr [rsp - 40]
	and r15d, r8d
	and r8d, dword ptr [rsp - 64]
	mov r10d, ecx
	and r13d, ecx
	and ecx, dword ptr [rsp - 24]
	xor r10d, esi
	and esi, dword ptr [rsp - 16]
	xor r11d, r15d
	xor r12d, r14d
	xor r14d, edx
	and ebx, r10d
	and r10d, dword ptr [rsp - 12]
	xor ebp, r9d
	xor r9d, eax
	xor r13d, ebx
	xor r11d, ebx
	mov ebx, dword ptr [rsp - 68]
	mov eax, r8d
	xor r8d, r12d
	xor eax, edx
	mov edx, dword ptr [rsp - 60]
	xor esi, r10d
	xor ecx, r10d
	xor edx, r15d
	xor eax, edx
	mov r15d, edx
	xor edi, eax
	xor eax, r12d
	xor eax, esi
	xor esi, ebx
	xor ebx, r11d
	mov edx, ebx
	mov ebx, dword ptr [rsp - 52]
	xor r13d, esi
	xor esi, r9d
	mov r9, qword ptr [rsp - 8]
	not eax
	xor edi, r13d
	xor ecx, edx
	mov edx, edx
	xor r8d, r13d
	xor ecx, edi
	xor ebp, edi
	not r8d
	not ecx
	xor ebx, esi
	xor esi, r11d
	xor r15d, ebx
	mov r11d, ebx
	mov dword ptr [r9 + 28], esi
	xor edx, r15d
	xor r11d, r14d
	not edx
	mov dword ptr [r9 + 24], edx
	mov dword ptr [r9 + 20], ecx
	mov dword ptr [r9 + 16], r15d
	mov dword ptr [r9 + 12], r11d
	mov dword ptr [r9 + 8], ebp
	mov dword ptr [r9 + 4], r8d
	mov dword ptr [r9], eax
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
	.size br_aes_ct_bitslice_Sbox, . - br_aes_ct_bitslice_Sbox
.endif

// Switches 32 bit data between normal and bitsliced form.
.ifndef FROM_C_br_aes_ct_ortho
	.section .text.br_aes_ct_ortho,"ax",@progbits
	.globl br_aes_ct_ortho
	.type br_aes_ct_ortho,@function
br_aes_ct_ortho:
	vmovq xmm0, qword ptr [rdi]
	vmovd xmm5, dword ptr [rdi + 20]
	mov edx, dword ptr [rdi + 24]
	mov ecx, dword ptr [rdi + 16]
	mov eax, dword ptr [rdi + 28]
	mov r9d, edx
	shr edx
	shr ecx
	mov r10d, eax
	and eax, 2863311530
	and edx, 1431655765
	and r9d, 1431655765
	and r10d, 3579139413
	lea r9d, [r9 + 2*r10]
	vpaddd xmm1, xmm0, xmm0
	vpsrld xmm2, xmm0, 1
	vpaddd xmm5, xmm5, xmm5
	vpblendd xmm1, xmm2, xmm1, 2
	vpinsrd xmm5, xmm5, edx, 1
	vpshufd xmm2, xmm1, 225
	vpbroadcastq xmm1, qword ptr [rip + online_crypto_long_aeef20]
	vpinsrd xmm5, xmm5, ecx, 3
	vpshufd xmm5, xmm5, 196
	vpand xmm2, xmm2, xmm1
	vpandn xmm0, xmm1, xmm0
	vpinsrd xmm6, xmm1, eax, 1
	vpor xmm0, xmm2, xmm0
	vmovq xmm2, qword ptr [rdi + 8]
	vpextrd esi, xmm0, 1
	vmovd r8d, xmm0
	shr esi, 2
	shr r8d, 2
	vmovd xmm7, esi
	vpbroadcastd ymm7, xmm7
	vpaddd xmm3, xmm2, xmm2
	vpsrld xmm4, xmm2, 1
	vpandn xmm2, xmm1, xmm2
	vpblendd xmm3, xmm4, xmm3, 2
	vpcmpeqd xmm4, xmm4, xmm4
	vpshufd xmm3, xmm3, 225
	vpand xmm3, xmm3, xmm1
	vpand xmm1, xmm5, xmm1
	vpor xmm5, xmm5, xmm6
	vmovdqa xmm6, xmmword ptr [rip + online_crypto_block_aec600]
	vpor xmm2, xmm3, xmm2
	vpbroadcastq xmm3, qword ptr [rdi + 16]
	vpblendd xmm1, xmm1, xmm5, 2
	vpinsrd xmm6, xmm6, r8d, 2
	vpblendd xmm3, xmm3, xmm4, 2
	vmovdqa xmm4, xmmword ptr [rip + online_crypto_block_ab6c40]
	vinserti128 ymm0, ymm6, xmm0, 1
	vpand xmm3, xmm3, xmm4
	vpsllvd xmm4, xmm5, xmm4
	vpor xmm1, xmm1, xmm3
	vpslld xmm3, xmm2, 2
	vpbroadcastq ymm2, xmm2
	vpblendd ymm6, ymm0, ymm2, 192
	vpblendd xmm4, xmm1, xmm4, 2
	vpsrlvd xmm4, xmm4, xmmword ptr [rip + online_crypto_block_ab5dd0]
	vpshufd xmm1, xmm1, 238
	vpblendd ymm0, ymm0, ymm2, 200
	vpblendd ymm6, ymm6, ymm7, 128
	vmovd xmm7, r9d
	vpblendd ymm0, ymm0, ymm3, 3
	vpermq ymm0, ymm0, 78
	vpand ymm0, ymm0, ymmword ptr [rip + online_crypto_block_aec3a0]
	vpblendd ymm6, ymm6, ymm3, 3
	vpand ymm2, ymm6, ymmword ptr [rip + online_crypto_block_ae82c0]
	vpand xmm4, xmm4, xmmword ptr [rip + online_crypto_block_ab5fa0]
	vpslld xmm7, xmm7, 2
	vpblendd xmm1, xmm7, xmm1, 2
	vpunpcklqdq xmm1, xmm1, xmm5
	vpinsrd xmm1, xmm1, r9d, 2
	vpand xmm1, xmm1, xmmword ptr [rip + online_crypto_block_ab6f00]
	vpor xmm1, xmm1, xmm4
	vpextrd eax, xmm1, 2
	vpblendd ymm0, ymm0, ymm1, 8
	vpslld xmm3, xmm1, 4
	vpor ymm0, ymm0, ymm2
	vpsllvd ymm2, ymm1, ymm2
	shl eax, 4
	vmovd xmm4, eax
	vpblendd ymm2, ymm0, ymm2, 8
	vextracti128 xmm0, ymm0, 1
	vpsrlvd ymm2, ymm2, ymmword ptr [rip + online_crypto_block_ae7d80]
	vpbroadcastd xmm4, xmm4
	vpunpckhdq xmm0, xmm4, xmm0
	vinserti128 ymm0, ymm0, xmm1, 1
	vpand ymm1, ymm2, ymmword ptr [rip + online_crypto_block_ae8b80]
	vpblendd ymm0, ymm0, ymm3, 3
	vpand ymm0, ymm0, ymmword ptr [rip + online_crypto_block_ae93c0]
	vpor ymm0, ymm0, ymm1
	vmovdqu ymmword ptr [rdi], ymm0
	vzeroupper
	ret
	int3
	int3
	int3
	int3
	int3
	.size br_aes_ct_ortho, . - br_aes_ct_ortho
.endif

// Expands an AES key, 32 bit version.
.ifndef FROM_C_br_aes_ct_keysched
	.section .text.br_aes_ct_keysched,"ax",@progbits
	.globl br_aes_ct_keysched
	.type br_aes_ct_keysched,@function
br_aes_ct_keysched:
	cmp rdx, 16
	je .L16ccc6
	cmp rdx, 32
	je .L16ccbf
	xor eax, eax
	cmp rdx, 24
	jne .L16cf9b
	mov eax, 12
	jmp .L16cccb
.L16ccbf:
	mov eax, 14
	jmp .L16cccb
.L16ccc6:
	mov eax, 10
.L16cccb:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 568
	mov rcx, rdx
	mov qword ptr [rbp - 64], rax
	lea r9d, [4*rax]
	mov qword ptr [rbp - 72], rdi
	mov qword ptr [rbp - 80], rdx
	shr rcx, 2
	mov eax, ecx
	mov qword ptr [rbp - 48], rcx
	cmp rax, 4
	jb .L16cd33
	lea r8, [rbp - 604]
	lea rdi, [rbp + 8*rax - 612]
	lea rcx, [rax - 1]
	cmp rdi, r8
	setb dil
	cmp rcx, 536870912
	setae cl
	or cl, dil
	je .L16cf9f
.L16cd33:
	xor ecx, ecx
.L16cd35:
	lea edx, [rcx + rcx]
	lea edi, [4*rcx]
	sub rax, rcx
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L16cd50:
	movsxd rdi, edi
	movsxd rdx, edx
	mov ecx, dword ptr [rsi + rdi]
	add edi, 4
	mov dword ptr [rbp + 4*rdx - 608], ecx
	mov dword ptr [rbp + 4*rdx - 604], ecx
	add edx, 2
	dec rax
	jne .L16cd50
.L16cd72:
	mov r15, qword ptr [rbp - 48]
	lea r12, [rbp - 128]
	xor r13d, r13d
	xor ebx, ebx
	xor r14d, r14d
	mov qword ptr [rbp - 56], r9
	lea eax, [r15 + r15]
	sub r15, r9
	add r15, -4
	mov qword ptr [rbp - 88], rax
	jmp .L16ce21
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L16cda0:
	rorx eax, ecx, 8
	mov rdi, r12
	vmovd xmm0, eax
	vpbroadcastd ymm0, xmm0
	vmovdqu ymmword ptr [rbp - 128], ymm0
	vzeroupper
	call br_aes_ct_ortho
	mov rdi, r12
	call br_aes_ct_bitslice_Sbox
	mov rdi, r12
	call br_aes_ct_ortho
	mov eax, ebx
	lea rcx, [rip + online_crypto_data_349e7a1]
	movzx ecx, byte ptr [rax + rcx]
	xor ecx, dword ptr [rbp - 128]
.L16cddf:
	movsxd r13, r13d
	mov rax, qword ptr [rbp - 88]
	inc r14d
	mov edx, 0
	xor ecx, dword ptr [rbp + 4*r13 - 608]
	add eax, r13d
	cdqe
	mov dword ptr [rbp + 4*rax - 608], ecx
	mov dword ptr [rbp + 4*rax - 604], ecx
	xor eax, eax
	cmp r14d, dword ptr [rbp - 48]
	sete al
	cmove r14d, edx
	add r13d, 2
	add ebx, eax
	inc r15
	je .L16ce68
.L16ce21:
	test r14d, r14d
	je .L16cda0
	cmp qword ptr [rbp - 80], 28
	jb .L16cddf
	cmp r14d, 4
	jne .L16cddf
	vmovd xmm0, ecx
	mov rdi, r12
	vpbroadcastd ymm0, xmm0
	vmovdqu ymmword ptr [rbp - 128], ymm0
	vzeroupper
	call br_aes_ct_ortho
	mov rdi, r12
	call br_aes_ct_bitslice_Sbox
	mov rdi, r12
	call br_aes_ct_ortho
	mov ecx, dword ptr [rbp - 128]
	jmp .L16cddf
.L16ce68:
	mov r12, qword ptr [rbp - 56]
	lea r15, [rbp - 608]
	mov r14, -4
	mov ebx, r12d
	nop dword ptr [rax]
.L16ce80:
	mov rdi, r15
	vzeroupper
	call br_aes_ct_ortho
	add r15, 32
	add r14, 4
	cmp r14, rbx
	jb .L16ce80
	vbroadcastss ymm0, dword ptr [rip + online_crypto_int_aedd3c]
	mov rdx, qword ptr [rbp - 72]
	or r12d, 4
	xor ecx, ecx
	mov eax, r12d
	and eax, -16
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L16cec0:
	vmovups ymm1, ymmword ptr [rbp + 8*rcx - 608]
	vmovups ymm2, ymmword ptr [rbp + 8*rcx - 576]
	vmovups ymm3, ymmword ptr [rbp + 8*rcx - 544]
	vmovups ymm4, ymmword ptr [rbp + 8*rcx - 512]
	vshufps ymm5, ymm1, ymm2, 136
	vshufps ymm1, ymm1, ymm2, 221
	vshufps ymm2, ymm3, ymm4, 136
	vshufps ymm3, ymm3, ymm4, 221
	vpermpd ymm1, ymm1, 216
	vpermpd ymm2, ymm2, 216
	vpermpd ymm3, ymm3, 216
	vpermpd ymm5, ymm5, 216
	vandps ymm1, ymm1, ymm0
	vandnps ymm4, ymm0, ymm5
	vandps ymm3, ymm3, ymm0
	vandnps ymm2, ymm0, ymm2
	vorps ymm1, ymm1, ymm4
	vorps ymm2, ymm3, ymm2
	vmovups ymmword ptr [rdx + 4*rcx], ymm1
	vmovups ymmword ptr [rdx + 4*rcx + 32], ymm2
	add rcx, 16
	cmp rax, rcx
	jne .L16cec0
	vbroadcastss xmm0, dword ptr [rip + online_crypto_int_aee028]
	vbroadcastss xmm1, dword ptr [rip + online_crypto_int_aedd3c]
	.byte 0x66,0x90
.L16cf50:
	vmovaps xmm2, xmmword ptr [rbp + 8*rax - 608]
	vmovaps xmm3, xmmword ptr [rbp + 8*rax - 592]
	vshufps xmm4, xmm2, xmm3, 136
	vshufps xmm2, xmm2, xmm3, 221
	vandps xmm4, xmm4, xmm0
	vandps xmm2, xmm2, xmm1
	vorps xmm2, xmm2, xmm4
	vmovups xmmword ptr [rdx + 4*rax], xmm2
	add rax, 4
	cmp r12, rax
	jne .L16cf50
	mov rax, qword ptr [rbp - 64]
	add rsp, 568
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
.L16cf9b:
	vzeroupper
	ret
.L16cf9f:
	xor r10d, r10d
	cmp eax, 32
	jae .L16cfae
	xor ecx, ecx
	jmp .L16d089
.L16cfae:
	mov rcx, qword ptr [rbp - 48]
	and ecx, -32
	xor edi, edi
	mov r8, rcx
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L16cfc0:
	movsxd r10, r10d
	movsxd rdi, edi
	vpermpd ymm1, ymmword ptr [rsi + r10], 216
	vpermpd ymm3, ymmword ptr [rsi + r10 + 32], 216
	vpermpd ymm4, ymmword ptr [rsi + r10 + 64], 216
	vmovdqu ymm0, ymmword ptr [rsi + r10 + 96]
	sub r10d, -128
	vshufps ymm2, ymm1, ymm1, 80
	vshufps ymm1, ymm1, ymm1, 250
	vmovups ymmword ptr [rbp + 4*rdi - 576], ymm1
	vshufps ymm1, ymm3, ymm3, 80
	vmovups ymmword ptr [rbp + 4*rdi - 608], ymm2
	vshufps ymm2, ymm3, ymm3, 250
	vmovups ymmword ptr [rbp + 4*rdi - 544], ymm1
	vshufps ymm1, ymm4, ymm4, 80
	vmovups ymmword ptr [rbp + 4*rdi - 512], ymm2
	vshufps ymm2, ymm4, ymm4, 250
	vmovups ymmword ptr [rbp + 4*rdi - 480], ymm1
	vpermq ymm1, ymm0, 216
	vmovups ymmword ptr [rbp + 4*rdi - 448], ymm2
	vpshufd ymm2, ymm1, 80
	vpshufd ymm1, ymm1, 250
	vmovdqu ymmword ptr [rbp + 4*rdi - 384], ymm1
	vmovdqu ymmword ptr [rbp + 4*rdi - 416], ymm2
	add edi, 64
	add r8, -32
	jne .L16cfc0
	cmp eax, ecx
	jne .L16d080
	vextracti128 xmm0, ymm0, 1
	vpextrd ecx, xmm0, 3
	jmp .L16cd72
.L16d080:
	test dl, 112
	je .L16cd35
.L16d089:
	mov r10, rcx
	mov rcx, qword ptr [rbp - 48]
	and ecx, -4
	mov rdi, r10
	lea r8d, [r10 + r10]
	shl r10d, 2
	sub rdi, rcx
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L16d0b0:
	movsxd r10, r10d
	movsxd r8, r8d
	vmovdqu xmm0, xmmword ptr [rsi + r10]
	add r10d, 16
	vpermq ymm1, ymm0, 216
	vpshufd ymm1, ymm1, 80
	vmovdqu ymmword ptr [rbp + 4*r8 - 608], ymm1
	add r8d, 8
	add rdi, 4
	jne .L16d0b0
	cmp eax, ecx
	jne .L16cd35
	vpextrd ecx, xmm0, 3
	jmp .L16cd72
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
	.size br_aes_ct_keysched, . - br_aes_ct_keysched
.endif

// Expands the compact 32 bit round keys.
.ifndef FROM_C_br_aes_ct_skey_expand
	.section .text.br_aes_ct_skey_expand,"ax",@progbits
	.globl br_aes_ct_skey_expand
	.type br_aes_ct_skey_expand,@function
br_aes_ct_skey_expand:
	shl esi, 2
	mov eax, esi
	add eax, 4
	je .L16d17c
	mov eax, eax
	add esi, -12
	cmp esi, 2147483632
	ja .L16d131
	lea rsi, [rdi + 8*rax]
	lea rcx, [rdx + 4*rax]
	cmp rdx, rsi
	setb sil
	cmp rdi, rcx
	setb cl
	test sil, cl
	je .L16d180
.L16d131:
	xor ecx, ecx
	xor esi, esi
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L16d140:
	mov r8d, dword ptr [rdx + 4*rcx]
	mov r10d, esi
	inc rcx
	mov r9d, r8d
	and r8d, 2863311530
	and r9d, 1431655765
	lea r9d, [r9 + 2*r9]
	mov dword ptr [rdi + 4*r10], r9d
	mov r10d, r8d
	shr r10d
	or r10d, r8d
	lea r8d, [rsi + 1]
	add esi, 2
	mov dword ptr [rdi + 4*r8], r10d
	cmp rax, rcx
	jne .L16d140
.L16d17c:
	vzeroupper
	ret
.L16d180:
	vpbroadcastd ymm0, dword ptr [rip + online_crypto_int_aee028]
	vpbroadcastd ymm1, dword ptr [rip + online_crypto_int_aedd3c]
	mov ecx, eax
	xor r8d, r8d
	and ecx, -8
	lea esi, [rcx + rcx]
	mov r9, rcx
.L16d1a0:
	vmovdqu ymm2, ymmword ptr [rdx + 2*r8]
	mov r10d, r8d
	add r8, 16
	and r10d, -16
	add r9, -8
	vpand ymm3, ymm2, ymm0
	vpand ymm2, ymm2, ymm1
	vpaddd ymm4, ymm3, ymm3
	vpor ymm3, ymm3, ymm4
	vpsrld ymm4, ymm2, 1
	vpor ymm2, ymm4, ymm2
	vpunpckhdq ymm4, ymm3, ymm2
	vpunpckldq ymm2, ymm3, ymm2
	vperm2i128 ymm3, ymm2, ymm4, 32
	vperm2i128 ymm2, ymm2, ymm4, 49
	vmovdqu ymmword ptr [rdi + 4*r10 + 32], ymm2
	vmovdqu ymmword ptr [rdi + 4*r10], ymm3
	jne .L16d1a0
	cmp ecx, eax
	jne .L16d140
	jmp .L16d17c
	int3
	int3
	int3
	int3
	int3
	.size br_aes_ct_skey_expand, . - br_aes_ct_skey_expand
.endif

// Bitsliced AES decryption rounds on 32 bit words.
.ifndef FROM_C_br_aes_ct_bitslice_decrypt
	.section .text.br_aes_ct_bitslice_decrypt,"ax",@progbits
	.globl br_aes_ct_bitslice_decrypt
	.type br_aes_ct_bitslice_decrypt,@function
br_aes_ct_bitslice_decrypt:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	and rsp, -32
	sub rsp, 352
	lea eax, [8*rdi]
	mov r14, rdx
	mov qword ptr [rsp + 104], rsi
	mov ecx, dword ptr [rsi + 4*rax]
	xor dword ptr [rdx], ecx
	mov ecx, dword ptr [rsi + 4*rax + 4]
	xor dword ptr [rdx + 4], ecx
	mov ecx, dword ptr [rsi + 4*rax + 8]
	xor dword ptr [rdx + 8], ecx
	mov ecx, dword ptr [rsi + 4*rax + 12]
	xor dword ptr [rdx + 12], ecx
	mov ecx, dword ptr [rsi + 4*rax + 16]
	xor dword ptr [rdx + 16], ecx
	mov ecx, dword ptr [rsi + 4*rax + 20]
	xor dword ptr [rdx + 20], ecx
	mov ecx, dword ptr [rsi + 4*rax + 24]
	xor dword ptr [rdx + 24], ecx
	mov eax, dword ptr [rsi + 4*rax + 28]
	xor dword ptr [rdx + 28], eax
	dec edi
	je .L16d795
	vbroadcastss ymm1, dword ptr [rip + online_crypto_int_aede98]
	vbroadcastss ymm2, dword ptr [rip + online_crypto_int_aeda98]
	vpbroadcastd ymm0, dword ptr [rip + online_crypto_int_aeddec]
	mov ecx, edi
	mov qword ptr [rsp + 24], r14
	lea rbx, [8*rcx]
	dec rcx
	vmovaps ymmword ptr [rsp + 256], ymm1
	vbroadcastss ymm1, dword ptr [rip + online_crypto_int_aedd08]
	vmovaps ymmword ptr [rsp + 224], ymm2
	vpbroadcastd ymm2, dword ptr [rip + online_crypto_int_aedb50]
	vmovdqa ymmword ptr [rsp + 288], ymm0
	vmovaps ymmword ptr [rsp + 192], ymm1
	vpbroadcastd ymm1, dword ptr [rip + int_aedd28]
	vmovdqa ymmword ptr [rsp + 160], ymm2
	vmovdqa ymmword ptr [rsp + 128], ymm1
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L16d2f0:
	vmovdqu ymm0, ymmword ptr [r14]
	vpxor xmm4, xmm4, xmm4
	mov qword ptr [rsp + 120], rcx
	mov r13, rbx
	mov qword ptr [rsp + 112], rbx
	mov rbx, qword ptr [rsp + 104]
	mov rdi, r14
	vpand ymm1, ymm0, ymmword ptr [rip + online_crypto_block_aeaea0]
	vpslld ymm2, ymm0, 2
	vpand ymm2, ymm2, ymmword ptr [rsp + 288]
	vpslld ymm3, ymm0, 4
	vpand ymm3, ymm3, ymmword ptr [rsp + 224]
	vpor ymm1, ymm2, ymm1
	vpsrld ymm2, ymm0, 6
	vpand ymm2, ymm2, ymmword ptr [rsp + 256]
	vpor ymm2, ymm2, ymm3
	vpslld ymm3, ymm0, 6
	vpand ymm3, ymm3, ymmword ptr [rsp + 160]
	vpor ymm1, ymm1, ymm2
	vpsrld ymm2, ymm0, 4
	vpand ymm2, ymm2, ymmword ptr [rsp + 192]
	vpsrld ymm0, ymm0, 2
	vpand ymm0, ymm0, ymmword ptr [rsp + 128]
	vpor ymm2, ymm2, ymm3
	vpor ymm0, ymm2, ymm0
	vpor ymm0, ymm1, ymm0
	vextracti128 xmm2, ymm0, 1
	vpshufd xmm1, xmm0, 71
	vmovdqu ymmword ptr [r14], ymm0
	vpshufd xmm3, xmm2, 146
	vpshufd xmm2, xmm2, 238
	mov eax, dword ptr [r14 + 28]
	vpblendd xmm4, xmm4, xmm3, 2
	vpblendd xmm0, xmm0, xmm2, 2
	vpxor xmm1, xmm1, xmm4
	vpextrd ecx, xmm1, 1
	xor ecx, dword ptr [r14 + 24]
	vpxor xmm0, xmm1, xmm0
	vpbroadcastd xmm2, xmm0
	mov dword ptr [r14 + 28], ecx
	vmovq xmm1, qword ptr [r14 + 16]
	xor eax, dword ptr [r14 + 8]
	vpinsrd xmm2, xmm2, eax, 0
	xor eax, dword ptr [r14 + 20]
	vpxor xmm1, xmm1, xmm2
	vmovq qword ptr [r14 + 20], xmm1
	vpcmpeqd xmm1, xmm1, xmm1
	vpblendd xmm1, xmm3, xmm1, 2
	not eax
	vpxor xmm0, xmm1, xmm0
	vmovdqu xmmword ptr [r14 + 4], xmm0
	mov dword ptr [r14], eax
	vzeroupper
	.byte 0x67,0xe8,0x19,0xf4,0xff,0xff
	mov r10d, dword ptr [r14 + 16]
	mov rcx, qword ptr [rsp + 24]
	mov r8d, dword ptr [r14 + 12]
	mov edi, dword ptr [r14 + 4]
	mov eax, dword ptr [r14 + 20]
	mov edx, dword ptr [r14]
	mov esi, dword ptr [r14 + 24]
	mov r15d, dword ptr [r14 + 8]
	mov r14d, dword ptr [rcx + 28]
	mov ecx, r10d
	mov r12d, r8d
	xor r8d, edi
	mov r11d, eax
	xor ecx, edi
	mov rdi, qword ptr [rsp + 24]
	xor r12d, edx
	xor r8d, esi
	xor r11d, r12d
	xor r12d, esi
	xor esi, ecx
	xor ecx, r14d
	xor r14d, r15d
	xor r15d, edx
	mov rdx, qword ptr [rsp + 24]
	mov dword ptr [rdi + 28], esi
	mov rdi, qword ptr [rsp + 24]
	xor r10d, r14d
	xor r15d, eax
	not ecx
	xor r14d, eax
	mov rax, qword ptr [rsp + 24]
	not r14d
	mov dword ptr [rdi + 24], r11d
	mov rdi, qword ptr [rsp + 24]
	mov dword ptr [rdi + 20], r10d
	mov dword ptr [rdx + 16], r8d
	mov rdx, qword ptr [rsp + 24]
	mov dword ptr [rdx + 12], r15d
	mov rdx, qword ptr [rsp + 24]
	mov dword ptr [rdx + 8], ecx
	mov rdx, qword ptr [rsp + 24]
	mov dword ptr [rdx + 4], r12d
	mov dword ptr [rax], r14d
	mov eax, r13d
	mov rdx, qword ptr [rsp + 24]
	and eax, -8
	xor r14d, dword ptr [rbx + 4*rax]
	mov dword ptr [rdx], r14d
	mov rdx, qword ptr [rsp + 24]
	xor r12d, dword ptr [rbx + 4*rax + 4]
	mov dword ptr [rdx + 4], r12d
	mov rdx, qword ptr [rsp + 24]
	rorx r13d, r12d, 8
	xor ecx, dword ptr [rbx + 4*rax + 8]
	mov dword ptr [rsp + 48], r13d
	mov dword ptr [rdx + 8], ecx
	mov rdx, qword ptr [rsp + 24]
	xor r15d, dword ptr [rbx + 4*rax + 12]
	mov dword ptr [rdx + 12], r15d
	mov rdx, qword ptr [rsp + 24]
	mov dword ptr [rsp + 36], r15d
	xor r8d, dword ptr [rbx + 4*rax + 16]
	mov dword ptr [rdx + 16], r8d
	mov rdx, qword ptr [rsp + 24]
	mov dword ptr [rsp + 40], r8d
	mov r8d, r11d
	xor r10d, dword ptr [rbx + 4*rax + 20]
	mov dword ptr [rdx + 20], r10d
	mov rdx, qword ptr [rsp + 24]
	mov r11d, r10d
	rorx r10d, r10d, 8
	xor r8d, dword ptr [rbx + 4*rax + 24]
	mov r9d, r11d
	mov dword ptr [rsp + 96], r11d
	xor r11d, r14d
	mov dword ptr [rsp + 88], r10d
	xor r9d, r10d
	mov r10d, r11d
	mov dword ptr [rsp + 76], r11d
	mov dword ptr [rdx + 24], r8d
	mov edx, esi
	rorx edi, r8d, 8
	mov esi, r9d
	mov dword ptr [rsp + 60], r8d
	xor edx, dword ptr [rbx + 4*rax + 28]
	mov eax, edi
	mov dword ptr [rsp + 100], edi
	mov ebx, r12d
	xor eax, r13d
	xor ebx, ecx
	mov dword ptr [rsp + 92], eax
	xor eax, r12d
	mov dword ptr [rsp + 52], ebx
	xor esi, edx
	mov dword ptr [rsp + 80], edx
	xor esi, eax
	rorx eax, edx, 8
	mov edx, edi
	rorx edi, r14d, 8
	xor edx, eax
	mov dword ptr [rsp + 84], eax
	rorx eax, esi, 16
	rorx esi, dword ptr [rsp + 36], 8
	mov dword ptr [rsp + 72], edi
	mov r11d, edx
	xor r11d, edi
	xor r11d, r13d
	xor r11d, r10d
	mov r10d, edx
	xor r11d, eax
	mov eax, r9d
	mov dword ptr [rsp + 68], esi
	xor esi, r9d
	xor eax, edi
	mov edi, r12d
	rorx r12d, ecx, 8
	mov dword ptr [rsp + 64], esi
	xor edi, r14d
	xor r14d, r8d
	mov r8d, dword ptr [rsp + 40]
	mov r15d, edi
	mov dword ptr [rsp + 56], edi
	mov edi, eax
	xor r14d, r12d
	xor eax, r15d
	xor r10d, r15d
	mov r15d, ecx
	xor eax, ecx
	xor ecx, dword ptr [rsp + 36]
	xor r10d, r13d
	mov r13d, dword ptr [rsp + 60]
	xor r15d, edx
	rorx esi, r8d, 8
	mov ebx, r8d
	xor eax, r12d
	xor r10d, r12d
	xor r15d, r14d
	mov r14d, dword ptr [rsp + 84]
	xor ebx, esi
	mov dword ptr [rsp + 44], esi
	xor ebx, r9d
	xor r9d, r12d
	xor r12d, edx
	xor edi, r13d
	xor r12d, ecx
	xor ecx, r13d
	xor ecx, r9d
	xor r12d, r8d
	mov r9d, dword ptr [rsp + 88]
	mov r8d, dword ptr [rsp + 80]
	xor ecx, edx
	xor r12d, esi
	mov esi, dword ptr [rsp + 72]
	rorx ecx, ecx, 16
	xor r12d, ecx
	mov ecx, r13d
	xor ecx, r9d
	xor edi, r8d
	xor r11d, r9d
	xor r12d, ecx
	xor ecx, esi
	xor ecx, dword ptr [rsp + 76]
	rorx ecx, ecx, 16
	xor edi, ecx
	mov rcx, qword ptr [rsp + 24]
	xor edi, r14d
	mov dword ptr [rcx], edi
	rorx ecx, r15d, 16
	mov edi, dword ptr [rsp + 56]
	mov r15d, r8d
	xor r10d, ecx
	mov rcx, qword ptr [rsp + 24]
	xor r10d, r13d
	mov dword ptr [rcx + 4], r11d
	mov ecx, r14d
	mov r11d, dword ptr [rsp + 68]
	xor ecx, r13d
	xor ecx, esi
	mov esi, dword ptr [rsp + 36]
	xor edi, esi
	xor edi, ecx
	mov ecx, dword ptr [rsp + 64]
	xor ecx, r8d
	xor ecx, edi
	mov edi, dword ptr [rsp + 92]
	rorx ecx, ecx, 16
	xor eax, ecx
	mov ecx, dword ptr [rsp + 52]
	xor edi, ecx
	xor ebx, edi
	mov edi, dword ptr [rsp + 48]
	xor ebx, r8d
	mov r8d, r13d
	mov r13d, r11d
	xor edi, edx
	xor edi, ecx
	rorx ecx, ebx, 16
	mov rbx, qword ptr [rsp + 112]
	xor edi, esi
	xor edi, r11d
	xor edi, ecx
	mov rcx, qword ptr [rsp + 24]
	add rbx, -8
	mov dword ptr [rcx + 8], r10d
	mov r10, qword ptr [rsp + 24]
	mov ecx, r11d
	mov r11d, r9d
	xor ecx, r8d
	xor eax, ecx
	mov dword ptr [r10 + 12], eax
	mov eax, dword ptr [rsp + 44]
	mov r10d, dword ptr [rsp + 96]
	xor r14d, eax
	xor eax, r10d
	xor eax, r9d
	mov r9d, dword ptr [rsp + 40]
	xor eax, edi
	mov rdi, qword ptr [rsp + 24]
	xor esi, r9d
	mov dword ptr [rdi + 16], eax
	mov rax, qword ptr [rsp + 24]
	mov edi, esi
	mov dword ptr [rax + 20], r12d
	mov eax, esi
	mov esi, r15d
	xor eax, r15d
	xor eax, ecx
	mov rcx, qword ptr [rsp + 120]
	xor eax, edx
	xor edx, r13d
	xor edx, edi
	rorx eax, eax, 16
	mov edi, r14d
	mov r14, qword ptr [rsp + 24]
	xor edx, r10d
	xor r10d, r9d
	xor edx, eax
	mov eax, r11d
	mov r11, qword ptr [rsp + 24]
	xor edi, r10d
	xor eax, r15d
	xor esi, edi
	xor edi, r8d
	xor eax, edx
	mov dword ptr [r11 + 24], eax
	rorx eax, esi, 16
	xor eax, dword ptr [rsp + 100]
	xor edi, eax
	mov eax, ecx
	dec rcx
	mov dword ptr [r14 + 28], edi
	test eax, eax
	jne .L16d2f0
.L16d795:
	vmovdqu ymm0, ymmword ptr [r14]
	vpbroadcastd ymm3, dword ptr [rip + online_crypto_int_aeddec]
	vpbroadcastd ymm4, dword ptr [rip + online_crypto_int_aeda98]
	mov rdi, r14
	vpand ymm1, ymm0, ymmword ptr [rip + online_crypto_block_aeaea0]
	vpslld ymm2, ymm0, 2
	vpand ymm2, ymm2, ymm3
	vpbroadcastd ymm3, dword ptr [rip + online_crypto_int_aede98]
	vpor ymm1, ymm2, ymm1
	vpsrld ymm2, ymm0, 6
	vpand ymm2, ymm2, ymm3
	vpslld ymm3, ymm0, 4
	vpand ymm3, ymm3, ymm4
	vpbroadcastd ymm4, dword ptr [rip + online_crypto_int_aedb50]
	vpor ymm2, ymm2, ymm3
	vpbroadcastd ymm3, dword ptr [rip + online_crypto_int_aedd08]
	vpor ymm1, ymm1, ymm2
	vpsrld ymm2, ymm0, 4
	vpand ymm2, ymm2, ymm3
	vpslld ymm3, ymm0, 6
	vpsrld ymm0, ymm0, 2
	vpand ymm3, ymm3, ymm4
	vpxor xmm4, xmm4, xmm4
	vpor ymm2, ymm2, ymm3
	vpbroadcastd ymm3, dword ptr [rip + int_aedd28]
	vpand ymm0, ymm0, ymm3
	vpor ymm0, ymm2, ymm0
	vpor ymm0, ymm1, ymm0
	vextracti128 xmm2, ymm0, 1
	vpshufd xmm1, xmm0, 71
	vmovdqu ymmword ptr [r14], ymm0
	vpshufd xmm3, xmm2, 146
	vpshufd xmm2, xmm2, 238
	mov ecx, dword ptr [r14 + 28]
	vpblendd xmm4, xmm4, xmm3, 2
	vpblendd xmm0, xmm0, xmm2, 2
	vpxor xmm1, xmm1, xmm4
	vpextrd eax, xmm1, 1
	xor eax, dword ptr [r14 + 24]
	vpxor xmm0, xmm1, xmm0
	vpbroadcastd xmm2, xmm0
	mov dword ptr [r14 + 28], eax
	vmovq xmm1, qword ptr [r14 + 16]
	xor ecx, dword ptr [r14 + 8]
	vpinsrd xmm2, xmm2, ecx, 0
	xor ecx, dword ptr [r14 + 20]
	vpxor xmm1, xmm1, xmm2
	vmovq qword ptr [r14 + 20], xmm1
	vpcmpeqd xmm1, xmm1, xmm1
	vpblendd xmm1, xmm3, xmm1, 2
	not ecx
	vpxor xmm0, xmm1, xmm0
	vmovdqu xmmword ptr [r14 + 4], xmm0
	mov dword ptr [r14], ecx
	vzeroupper
	.byte 0x67,0xe8,0x6e,0xef,0xff,0xff
	mov ecx, dword ptr [r14 + 12]
	mov eax, dword ptr [r14 + 16]
	mov r11d, dword ptr [r14 + 20]
	mov r10d, dword ptr [r14]
	mov r8d, dword ptr [r14 + 4]
	mov edx, dword ptr [r14 + 8]
	mov ebx, dword ptr [r14 + 24]
	mov edi, dword ptr [r14 + 28]
	mov r9d, ecx
	mov esi, eax
	xor ecx, r8d
	mov r15d, r11d
	xor r9d, r10d
	xor esi, r8d
	xor ecx, ebx
	xor r15d, r9d
	xor r9d, ebx
	xor ebx, esi
	xor esi, edi
	xor edi, edx
	xor edx, r10d
	xor eax, edi
	xor edi, r11d
	xor edx, r11d
	mov r11, qword ptr [rsp + 104]
	not esi
	mov dword ptr [r14 + 28], ebx
	mov dword ptr [r14 + 24], r15d
	not edi
	mov dword ptr [r14 + 20], eax
	mov dword ptr [r14 + 16], ecx
	mov dword ptr [r14 + 12], edx
	mov dword ptr [r14 + 8], esi
	mov dword ptr [r14 + 4], r9d
	mov dword ptr [r14], edi
	xor edi, dword ptr [r11]
	mov dword ptr [r14], edi
	xor r9d, dword ptr [r11 + 4]
	mov dword ptr [r14 + 4], r9d
	xor esi, dword ptr [r11 + 8]
	mov dword ptr [r14 + 8], esi
	xor edx, dword ptr [r11 + 12]
	mov dword ptr [r14 + 12], edx
	xor ecx, dword ptr [r11 + 16]
	mov dword ptr [r14 + 16], ecx
	xor eax, dword ptr [r11 + 20]
	mov dword ptr [r14 + 20], eax
	xor r15d, dword ptr [r11 + 24]
	mov dword ptr [r14 + 24], r15d
	xor ebx, dword ptr [r11 + 28]
	mov dword ptr [r14 + 28], ebx
	lea rsp, [rbp - 40]
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size br_aes_ct_bitslice_decrypt, . - br_aes_ct_bitslice_decrypt
.endif

// Returns the AES-NI CBC decryption class if supported.
.ifndef FROM_C_br_aes_x86ni_cbcdec_get_vtable
	.section .text.br_aes_x86ni_cbcdec_get_vtable,"ax",@progbits
	.globl br_aes_x86ni_cbcdec_get_vtable
	.type br_aes_x86ni_cbcdec_get_vtable,@function
br_aes_x86ni_cbcdec_get_vtable:
	push rbp
	mov rbp, rsp
	.byte 0x67,0xe8,0x06,0x04,0x00,0x00
	test eax, eax
	je .L16d987
	lea rax, [rip + online_crypto_data_a3af50]
	pop rbp
	ret
.L16d987:
	xor eax, eax
	pop rbp
	ret
	int3
	int3
	int3
	int3
	int3
	.size br_aes_x86ni_cbcdec_get_vtable, . - br_aes_x86ni_cbcdec_get_vtable
.endif

// Sets up AES-NI CBC decryption.
.ifndef FROM_C_br_aes_x86ni_cbcdec_init
	.section .text.br_aes_x86ni_cbcdec_init,"ax",@progbits
	.globl br_aes_x86ni_cbcdec_init
	.type br_aes_x86ni_cbcdec_init,@function
br_aes_x86ni_cbcdec_init:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	lea rax, [rip + online_crypto_data_a3af50]
	mov rbx, rdi
	mov qword ptr [rdi], rax
	add rdi, 8
	.byte 0x67,0xe8,0x43,0x0b,0x00,0x00
	mov dword ptr [rbx + 248], eax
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
	.size br_aes_x86ni_cbcdec_init, . - br_aes_x86ni_cbcdec_init
.endif

// Decrypts in CBC mode with AES-NI.
.ifndef FROM_C_br_aes_x86ni_cbcdec_run
	.section .text.br_aes_x86ni_cbcdec_run,"ax",@progbits
	.globl br_aes_x86ni_cbcdec_run
	.type br_aes_x86ni_cbcdec_run,@function
br_aes_x86ni_cbcdec_run:
	sub rsp, 296
	mov eax, dword ptr [rdi + 248]
	vmovdqu xmm1, xmmword ptr [rsi]
	lea r8d, [rax + 1]
	cmp r8d, 1
	mov r8d, eax
	adc r8d, 1
	xor r9d, r9d
	shl r8, 4
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L16d9f0:
	mov r10d, r9d
	and r10d, -16
	vmovdqu xmm0, xmmword ptr [rdi + r10 + 8]
	vmovdqa xmmword ptr [rsp + r9 + 48], xmm0
	add r9, 16
	cmp r8, r9
	jne .L16d9f0
	test rcx, rcx
	je .L16dd51
	vmovaps xmm3, xmmword ptr [rsp + 64]
	vmovaps xmm2, xmmword ptr [rsp + 80]
	vmovdqa xmm0, xmmword ptr [rsp + 48]
	vmovdqa xmm6, xmmword ptr [rsp + 128]
	vmovdqa xmm7, xmmword ptr [rsp + 144]
	vmovdqa xmm8, xmmword ptr [rsp + 160]
	vmovdqa xmm9, xmmword ptr [rsp + 176]
	vmovdqa xmm10, xmmword ptr [rsp + 192]
	vmovdqa xmm11, xmmword ptr [rsp + 208]
	add rdx, 48
	vmovaps xmmword ptr [rsp + 16], xmm3
	vmovaps xmmword ptr [rsp], xmm2
	vmovaps xmm3, xmmword ptr [rsp + 96]
	vmovaps xmm2, xmmword ptr [rsp + 112]
	vmovdqa xmmword ptr [rsp + 32], xmm0
	vmovaps xmmword ptr [rsp - 16], xmm3
	vmovaps xmmword ptr [rsp - 32], xmm2
	vmovaps xmm3, xmmword ptr [rsp + 224]
	vmovaps xmm2, xmmword ptr [rsp + 240]
	vmovaps xmmword ptr [rsp - 96], xmm3
	vmovaps xmmword ptr [rsp - 112], xmm2
	vmovdqa xmm3, xmmword ptr [rsp + 256]
	vmovdqa xmm2, xmmword ptr [rsp + 272]
	vmovdqa xmmword ptr [rsp - 64], xmm3
	vmovdqa xmmword ptr [rsp - 80], xmm2
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L16dad0:
	vmovdqu xmm0, xmmword ptr [rdx - 48]
	cmp rcx, 64
	jb .L16daf0
	vmovdqu xmm14, xmmword ptr [rdx - 32]
	vmovdqu xmm15, xmmword ptr [rdx - 16]
	vmovdqu xmm5, xmmword ptr [rdx]
	jmp .L16db20
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L16daf0:
	vmovdqa xmm14, xmm0
	vmovdqa xmm15, xmm0
	vmovdqa xmm5, xmm0
	cmp rcx, 32
	jb .L16db20
	vmovdqu xmm14, xmmword ptr [rdx - 32]
	cmp rcx, 48
	jb .L16db18
	vmovdqu xmm15, xmmword ptr [rdx - 16]
	vmovdqa xmm5, xmm15
	jmp .L16db20
.L16db18:
	vmovdqa xmm15, xmm0
	vmovdqa xmm5, xmm14
.L16db20:
	vmovdqa xmm3, xmmword ptr [rsp + 32]
	vmovdqa xmmword ptr [rsp - 128], xmm1
	vpxor xmm1, xmm3, xmm0
	vpxor xmm2, xmm14, xmm3
	vpxor xmm12, xmm15, xmm3
	vpxor xmm13, xmm3, xmm5
	vmovdqa xmm3, xmmword ptr [rsp + 16]
	vaesdec xmm1, xmm1, xmm3
	vaesdec xmm2, xmm2, xmm3
	vaesdec xmm12, xmm12, xmm3
	vaesdec xmm13, xmm13, xmm3
	vmovdqa xmm3, xmmword ptr [rsp]
	vaesdec xmm1, xmm1, xmm3
	vaesdec xmm2, xmm2, xmm3
	vaesdec xmm12, xmm12, xmm3
	vaesdec xmm13, xmm13, xmm3
	vmovdqa xmm3, xmmword ptr [rsp - 16]
	vaesdec xmm1, xmm1, xmm3
	vaesdec xmm2, xmm2, xmm3
	vaesdec xmm12, xmm12, xmm3
	vaesdec xmm13, xmm13, xmm3
	vmovdqa xmm3, xmmword ptr [rsp - 32]
	vaesdec xmm1, xmm1, xmm3
	vaesdec xmm2, xmm2, xmm3
	vaesdec xmm12, xmm12, xmm3
	vaesdec xmm13, xmm13, xmm3
	vaesdec xmm1, xmm1, xmm6
	vaesdec xmm2, xmm2, xmm6
	vaesdec xmm12, xmm12, xmm6
	vaesdec xmm13, xmm13, xmm6
	vaesdec xmm1, xmm1, xmm7
	vaesdec xmm2, xmm2, xmm7
	vaesdec xmm12, xmm12, xmm7
	vaesdec xmm13, xmm13, xmm7
	vaesdec xmm1, xmm1, xmm8
	vaesdec xmm2, xmm2, xmm8
	vaesdec xmm13, xmm13, xmm8
	vaesdec xmm12, xmm12, xmm8
	vaesdec xmm13, xmm13, xmm9
	vaesdec xmm1, xmm1, xmm9
	vaesdec xmm3, xmm12, xmm9
	vaesdec xmm2, xmm2, xmm9
	vaesdec xmm12, xmm1, xmm10
	vaesdec xmm1, xmm2, xmm10
	vaesdec xmm2, xmm3, xmm10
	vaesdec xmm13, xmm13, xmm10
	cmp eax, 12
	je .L16dc30
	cmp eax, 10
	jne .L16dc80
	vaesdeclast xmm12, xmm12, xmm11
	vaesdeclast xmm1, xmm1, xmm11
	vaesdeclast xmm2, xmm2, xmm11
	vaesdeclast xmm13, xmm13, xmm11
	jmp .L16dd08
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L16dc30:
	vaesdec xmm3, xmm12, xmm11
	vaesdec xmm12, xmm13, xmm11
	vmovdqa xmm13, xmmword ptr [rsp - 96]
	vaesdec xmm1, xmm1, xmm11
	vaesdec xmm2, xmm2, xmm11
	vmovdqa xmm4, xmmword ptr [rsp - 112]
	vaesdec xmm1, xmm1, xmm13
	vaesdec xmm2, xmm2, xmm13
	vaesdec xmm3, xmm3, xmm13
	vaesdec xmm13, xmm12, xmm13
	vaesdeclast xmm12, xmm3, xmm4
	vaesdeclast xmm1, xmm1, xmm4
	vaesdeclast xmm2, xmm2, xmm4
	vaesdeclast xmm13, xmm13, xmm4
	jmp .L16dd08
	nop dword ptr [rax]
.L16dc80:
	vaesdec xmm3, xmm12, xmm11
	vaesdec xmm12, xmm13, xmm11
	vmovdqa xmm13, xmmword ptr [rsp - 96]
	vaesdec xmm1, xmm1, xmm11
	vaesdec xmm2, xmm2, xmm11
	vmovdqa xmm4, xmmword ptr [rsp - 112]
	vmovdqa xmmword ptr [rsp - 48], xmm5
	vmovdqa xmm5, xmmword ptr [rsp - 80]
	vaesdec xmm3, xmm3, xmm13
	vaesdec xmm1, xmm1, xmm13
	vaesdec xmm2, xmm2, xmm13
	vaesdec xmm12, xmm12, xmm13
	vmovdqa xmm13, xmmword ptr [rsp - 64]
	vaesdec xmm3, xmm3, xmm4
	vaesdec xmm1, xmm1, xmm4
	vaesdec xmm2, xmm2, xmm4
	vaesdec xmm12, xmm12, xmm4
	vaesdec xmm1, xmm1, xmm13
	vaesdec xmm2, xmm2, xmm13
	vaesdec xmm3, xmm3, xmm13
	vaesdec xmm13, xmm12, xmm13
	vaesdeclast xmm12, xmm3, xmm5
	vaesdeclast xmm1, xmm1, xmm5
	vaesdeclast xmm2, xmm2, xmm5
	vaesdeclast xmm13, xmm13, xmm5
	vmovdqa xmm5, xmmword ptr [rsp - 48]
.L16dd08:
	vmovdqa xmm3, xmmword ptr [rsp - 128]
	vpxor xmm1, xmm1, xmm0
	vpxor xmm0, xmm14, xmm2
	vpxor xmm3, xmm12, xmm3
	vmovdqu xmmword ptr [rdx - 48], xmm3
	cmp rcx, 63
	jbe .L16dd57
	vmovdqu xmmword ptr [rdx - 32], xmm1
	lea rdi, [rdx - 48]
	vmovdqu xmmword ptr [rdx - 16], xmm0
	vpxor xmm2, xmm13, xmm15
	add rdx, 64
	add rcx, -64
	vmovdqa xmm1, xmm5
	vmovdqu xmmword ptr [rdi + 48], xmm2
	jne .L16dad0
	jmp .L16dd6d
.L16dd51:
	vmovdqa xmm5, xmm1
	jmp .L16dd6d
.L16dd57:
	cmp rcx, 32
	jb .L16dd6d
	vmovdqu xmmword ptr [rdx - 32], xmm1
	cmp rcx, 48
	jb .L16dd6d
	vmovdqu xmmword ptr [rdx - 16], xmm0
.L16dd6d:
	vmovdqu xmmword ptr [rsi], xmm5
	add rsp, 296
	ret
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size br_aes_x86ni_cbcdec_run, . - br_aes_x86ni_cbcdec_run
.endif

// Tells whether the processor has AES-NI.
.ifndef FROM_C_br_aes_x86ni_supported
	.section .text.br_aes_x86ni_supported,"ax",@progbits
	.globl br_aes_x86ni_supported
	.type br_aes_x86ni_supported,@function
br_aes_x86ni_supported:
	xor eax, eax
	xchg rsi, rbx
	cpuid
	xchg rsi, rbx
	test eax, eax
	je .L16ddaa
	mov eax, 1
	xchg rdi, rbx
	cpuid
	xchg rdi, rbx
	mov esi, 1
	not ecx
	test ecx, 34078720
	je .L16ddac
.L16ddaa:
	xor esi, esi
.L16ddac:
	mov eax, esi
	ret
	int3
	.size br_aes_x86ni_supported, . - br_aes_x86ni_supported
.endif

// Makes the AES-NI encryption round keys.
.ifndef FROM_C_br_aes_x86ni_keysched_enc
	.section .text.br_aes_x86ni_keysched_enc,"ax",@progbits
	.globl br_aes_x86ni_keysched_enc
	.type br_aes_x86ni_keysched_enc,@function
br_aes_x86ni_keysched_enc:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 248
	lea r14, [rbp - 272]
	mov rbx, rdi
	mov rdi, r14
	call x86ni_keysched
	mov edx, eax
	mov rdi, rbx
	mov rsi, r14
	mov r15d, eax
	shl edx, 4
	add edx, 16
	call qword ptr [rip + memcpy_ptr]
	mov eax, r15d
	add rsp, 248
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
	.size br_aes_x86ni_keysched_enc, . - br_aes_x86ni_keysched_enc
.endif

// Expands an AES key with AES-NI.
.ifndef FROM_C_x86ni_keysched
	.section .text.x86ni_keysched,"ax",@progbits
	.globl x86ni_keysched
	.type x86ni_keysched,@function
x86ni_keysched:
	cmp rdx, 32
	je .L16e25c
	cmp rdx, 24
	je .L16e00a
	xor eax, eax
	cmp rdx, 16
	jne .L16e4ed
	vmovdqu xmm0, xmmword ptr [rsi]
	mov eax, 10
	mov ecx, 160
	vaeskeygenassist xmm1, xmm0, 1
	vpslldq xmm2, xmm0, 4
	vmovdqa xmmword ptr [rdi], xmm0
	vpxor xmm0, xmm0, xmm2
	vpslldq xmm2, xmm0, 4
	vpxor xmm0, xmm0, xmm2
	vpslldq xmm2, xmm0, 4
	vpshufd xmm1, xmm1, 255
	vpxor xmm1, xmm1, xmm2
	vpxor xmm0, xmm1, xmm0
	vaeskeygenassist xmm1, xmm0, 2
	vpslldq xmm2, xmm0, 4
	vmovdqa xmmword ptr [rdi + 16], xmm0
	vpxor xmm0, xmm0, xmm2
	vpslldq xmm2, xmm0, 4
	vpxor xmm0, xmm0, xmm2
	vpslldq xmm2, xmm0, 4
	vpshufd xmm1, xmm1, 255
	vpxor xmm1, xmm1, xmm2
	vpxor xmm0, xmm1, xmm0
	vaeskeygenassist xmm1, xmm0, 4
	vpslldq xmm2, xmm0, 4
	vmovdqa xmmword ptr [rdi + 32], xmm0
	vpxor xmm0, xmm0, xmm2
	vpslldq xmm2, xmm0, 4
	vpxor xmm0, xmm0, xmm2
	vpslldq xmm2, xmm0, 4
	vpshufd xmm1, xmm1, 255
	vpxor xmm1, xmm1, xmm2
	vpxor xmm0, xmm1, xmm0
	vaeskeygenassist xmm1, xmm0, 8
	vpslldq xmm2, xmm0, 4
	vmovdqa xmmword ptr [rdi + 48], xmm0
	vpxor xmm0, xmm0, xmm2
	vpslldq xmm2, xmm0, 4
	vpxor xmm0, xmm0, xmm2
	vpslldq xmm2, xmm0, 4
	vpshufd xmm1, xmm1, 255
	vpxor xmm1, xmm1, xmm2
	vpxor xmm0, xmm1, xmm0
	vaeskeygenassist xmm1, xmm0, 16
	vpslldq xmm2, xmm0, 4
	vmovdqa xmmword ptr [rdi + 64], xmm0
	vpxor xmm0, xmm0, xmm2
	vpslldq xmm2, xmm0, 4
	vpxor xmm0, xmm0, xmm2
	vpslldq xmm2, xmm0, 4
	vpshufd xmm1, xmm1, 255
	vpxor xmm1, xmm1, xmm2
	vpxor xmm0, xmm1, xmm0
	vaeskeygenassist xmm1, xmm0, 32
	vpslldq xmm2, xmm0, 4
	vmovdqa xmmword ptr [rdi + 80], xmm0
	vpxor xmm0, xmm0, xmm2
	vpslldq xmm2, xmm0, 4
	vpxor xmm0, xmm0, xmm2
	vpslldq xmm2, xmm0, 4
	vpshufd xmm1, xmm1, 255
	vpxor xmm1, xmm1, xmm2
	vpxor xmm0, xmm1, xmm0
	vaeskeygenassist xmm1, xmm0, 64
	vpslldq xmm2, xmm0, 4
	vmovdqa xmmword ptr [rdi + 96], xmm0
	vpxor xmm0, xmm0, xmm2
	vpslldq xmm2, xmm0, 4
	vpxor xmm0, xmm0, xmm2
	vpslldq xmm2, xmm0, 4
	vpshufd xmm1, xmm1, 255
	vpxor xmm1, xmm1, xmm2
	vpxor xmm0, xmm1, xmm0
	vaeskeygenassist xmm1, xmm0, 128
	vpslldq xmm2, xmm0, 4
	vmovdqa xmmword ptr [rdi + 112], xmm0
	vpxor xmm0, xmm0, xmm2
	vpslldq xmm2, xmm0, 4
	vpxor xmm0, xmm0, xmm2
	vpslldq xmm2, xmm0, 4
	vpshufd xmm1, xmm1, 255
	vpxor xmm1, xmm1, xmm2
	vpxor xmm0, xmm1, xmm0
	vaeskeygenassist xmm1, xmm0, 27
	vpslldq xmm2, xmm0, 4
	vmovdqa xmmword ptr [rdi + 128], xmm0
	vpxor xmm0, xmm0, xmm2
	vpslldq xmm2, xmm0, 4
	vpxor xmm0, xmm0, xmm2
	vpslldq xmm2, xmm0, 4
	vpshufd xmm1, xmm1, 255
	vpxor xmm1, xmm1, xmm2
	vpxor xmm0, xmm1, xmm0
	vaeskeygenassist xmm1, xmm0, 54
	vpslldq xmm2, xmm0, 4
	vmovdqa xmmword ptr [rdi + 144], xmm0
	vpxor xmm0, xmm0, xmm2
	vpslldq xmm2, xmm0, 4
	vpxor xmm0, xmm0, xmm2
	vpslldq xmm2, xmm0, 4
	vpshufd xmm1, xmm1, 255
	vpxor xmm1, xmm1, xmm2
	jmp .L16e4e4
.L16e00a:
	vpshufd xmm1, xmmword ptr [rsi + 8], 78
	vmovdqu xmm0, xmmword ptr [rsi]
	mov eax, 12
	mov ecx, 192
	vaeskeygenassist xmm2, xmm1, 1
	vpslldq xmm3, xmm0, 4
	vpslldq xmm5, xmm0, 12
	vpslldq xmm4, xmm0, 8
	vmovdqa xmmword ptr [rdi], xmm0
	vpxor xmm3, xmm3, xmm5
	vpxor xmm3, xmm3, xmm4
	vpxor xmm0, xmm3, xmm0
	vpslldq xmm3, xmm1, 4
	vpshufd xmm2, xmm2, 85
	vpxor xmm3, xmm3, xmm1
	vpxor xmm0, xmm2, xmm0
	vpshufd xmm2, xmm0, 255
	vpunpcklqdq xmm1, xmm1, xmm0
	vpslldq xmm5, xmm0, 12
	vpslldq xmm4, xmm0, 8
	vpxor xmm2, xmm3, xmm2
	vmovdqa xmmword ptr [rdi + 16], xmm1
	vpslldq xmm3, xmm0, 4
	vpalignr xmm1, xmm2, xmm0, 8
	vpxor xmm3, xmm3, xmm5
	vmovdqa xmmword ptr [rdi + 32], xmm1
	vaeskeygenassist xmm1, xmm2, 2
	vpxor xmm3, xmm3, xmm4
	vpxor xmm0, xmm3, xmm0
	vpslldq xmm3, xmm2, 4
	vpxor xmm2, xmm3, xmm2
	vpshufd xmm1, xmm1, 85
	vpxor xmm0, xmm1, xmm0
	vpshufd xmm1, xmm0, 255
	vpslldq xmm3, xmm0, 4
	vpslldq xmm5, xmm0, 12
	vpslldq xmm4, xmm0, 8
	vmovdqa xmmword ptr [rdi + 48], xmm0
	vpxor xmm1, xmm2, xmm1
	vpxor xmm3, xmm3, xmm5
	vaeskeygenassist xmm2, xmm1, 4
	vpxor xmm3, xmm3, xmm4
	vpxor xmm0, xmm3, xmm0
	vpslldq xmm3, xmm1, 4
	vpxor xmm3, xmm3, xmm1
	vpshufd xmm2, xmm2, 85
	vpxor xmm0, xmm2, xmm0
	vpshufd xmm2, xmm0, 255
	vpunpcklqdq xmm1, xmm1, xmm0
	vpslldq xmm5, xmm0, 12
	vpslldq xmm4, xmm0, 8
	vpxor xmm2, xmm3, xmm2
	vmovdqa xmmword ptr [rdi + 64], xmm1
	vpslldq xmm3, xmm0, 4
	vpalignr xmm1, xmm2, xmm0, 8
	vpxor xmm3, xmm3, xmm5
	vmovdqa xmmword ptr [rdi + 80], xmm1
	vaeskeygenassist xmm1, xmm2, 8
	vpxor xmm3, xmm3, xmm4
	vpxor xmm0, xmm3, xmm0
	vpslldq xmm3, xmm2, 4
	vpxor xmm2, xmm3, xmm2
	vpshufd xmm1, xmm1, 85
	vpxor xmm0, xmm1, xmm0
	vpshufd xmm1, xmm0, 255
	vpslldq xmm3, xmm0, 4
	vpslldq xmm5, xmm0, 12
	vpslldq xmm4, xmm0, 8
	vmovdqa xmmword ptr [rdi + 96], xmm0
	vpxor xmm1, xmm2, xmm1
	vpxor xmm3, xmm3, xmm5
	vaeskeygenassist xmm2, xmm1, 16
	vpxor xmm3, xmm3, xmm4
	vpxor xmm0, xmm3, xmm0
	vpslldq xmm3, xmm1, 4
	vpxor xmm3, xmm3, xmm1
	vpshufd xmm2, xmm2, 85
	vpxor xmm0, xmm2, xmm0
	vpshufd xmm2, xmm0, 255
	vpunpcklqdq xmm1, xmm1, xmm0
	vpslldq xmm5, xmm0, 12
	vpslldq xmm4, xmm0, 8
	vpxor xmm2, xmm3, xmm2
	vmovdqa xmmword ptr [rdi + 112], xmm1
	vpslldq xmm3, xmm0, 4
	vpalignr xmm1, xmm2, xmm0, 8
	vpxor xmm3, xmm3, xmm5
	vmovdqa xmmword ptr [rdi + 128], xmm1
	vaeskeygenassist xmm1, xmm2, 32
	vpxor xmm3, xmm3, xmm4
	vpxor xmm0, xmm3, xmm0
	vpslldq xmm3, xmm2, 4
	vpxor xmm2, xmm3, xmm2
	vpshufd xmm1, xmm1, 85
	vpxor xmm0, xmm1, xmm0
	vpshufd xmm1, xmm0, 255
	vpslldq xmm3, xmm0, 4
	vpslldq xmm5, xmm0, 12
	vpslldq xmm4, xmm0, 8
	vmovdqa xmmword ptr [rdi + 144], xmm0
	vpxor xmm1, xmm2, xmm1
	vpxor xmm3, xmm3, xmm5
	vaeskeygenassist xmm2, xmm1, 64
	vpxor xmm3, xmm3, xmm4
	vpxor xmm0, xmm3, xmm0
	vpslldq xmm3, xmm1, 4
	vpxor xmm3, xmm3, xmm1
	vpshufd xmm2, xmm2, 85
	vpxor xmm0, xmm2, xmm0
	vpshufd xmm2, xmm0, 255
	vpunpcklqdq xmm1, xmm1, xmm0
	vpslldq xmm4, xmm0, 12
	vpxor xmm2, xmm3, xmm2
	vmovdqa xmmword ptr [rdi + 160], xmm1
	vpslldq xmm3, xmm0, 8
	vpalignr xmm1, xmm2, xmm0, 8
	vmovdqa xmmword ptr [rdi + 176], xmm1
	vaeskeygenassist xmm1, xmm2, 128
	vpslldq xmm2, xmm0, 4
	vpxor xmm2, xmm2, xmm4
	vpxor xmm2, xmm2, xmm3
	vpxor xmm0, xmm2, xmm0
	vpshufd xmm1, xmm1, 85
	jmp .L16e4e4
.L16e25c:
	vmovdqu xmm1, xmmword ptr [rsi + 16]
	vmovdqu xmm0, xmmword ptr [rsi]
	mov eax, 14
	mov ecx, 224
	vaeskeygenassist xmm2, xmm1, 1
	vpslldq xmm3, xmm0, 4
	vpslldq xmm5, xmm0, 12
	vpslldq xmm4, xmm0, 8
	vmovdqa xmmword ptr [rdi], xmm0
	vmovdqa xmmword ptr [rdi + 16], xmm1
	vpxor xmm3, xmm3, xmm5
	vpslldq xmm5, xmm1, 12
	vpxor xmm3, xmm3, xmm4
	vpslldq xmm4, xmm1, 8
	vpxor xmm0, xmm3, xmm0
	vpslldq xmm3, xmm1, 4
	vpshufd xmm2, xmm2, 255
	vpxor xmm3, xmm3, xmm5
	vpxor xmm0, xmm2, xmm0
	vpxor xmm3, xmm3, xmm4
	vaeskeygenassist xmm2, xmm0, 0
	vpxor xmm1, xmm3, xmm1
	vpslldq xmm3, xmm0, 4
	vpslldq xmm5, xmm0, 12
	vpslldq xmm4, xmm0, 8
	vmovdqa xmmword ptr [rdi + 32], xmm0
	vpxor xmm3, xmm3, xmm5
	vpxor xmm3, xmm3, xmm4
	vpxor xmm0, xmm3, xmm0
	vpshufd xmm2, xmm2, 170
	vpxor xmm1, xmm1, xmm2
	vaeskeygenassist xmm2, xmm1, 2
	vpslldq xmm3, xmm1, 4
	vpslldq xmm5, xmm1, 12
	vpslldq xmm4, xmm1, 8
	vmovdqa xmmword ptr [rdi + 48], xmm1
	vpxor xmm3, xmm3, xmm5
	vpxor xmm3, xmm3, xmm4
	vpxor xmm1, xmm3, xmm1
	vpshufd xmm2, xmm2, 255
	vpxor xmm0, xmm2, xmm0
	vaeskeygenassist xmm2, xmm0, 0
	vpslldq xmm3, xmm0, 4
	vpslldq xmm5, xmm0, 12
	vpslldq xmm4, xmm0, 8
	vmovdqa xmmword ptr [rdi + 64], xmm0
	vpxor xmm3, xmm3, xmm5
	vpxor xmm3, xmm3, xmm4
	vpxor xmm0, xmm3, xmm0
	vpshufd xmm2, xmm2, 170
	vpxor xmm1, xmm2, xmm1
	vaeskeygenassist xmm2, xmm1, 4
	vpslldq xmm3, xmm1, 4
	vpslldq xmm5, xmm1, 12
	vpslldq xmm4, xmm1, 8
	vmovdqa xmmword ptr [rdi + 80], xmm1
	vpxor xmm3, xmm3, xmm5
	vpxor xmm3, xmm3, xmm4
	vpxor xmm1, xmm3, xmm1
	vpshufd xmm2, xmm2, 255
	vpxor xmm0, xmm2, xmm0
	vaeskeygenassist xmm2, xmm0, 0
	vpslldq xmm3, xmm0, 4
	vpslldq xmm5, xmm0, 12
	vpslldq xmm4, xmm0, 8
	vmovdqa xmmword ptr [rdi + 96], xmm0
	vpxor xmm3, xmm3, xmm5
	vpxor xmm3, xmm3, xmm4
	vpxor xmm0, xmm3, xmm0
	vpshufd xmm2, xmm2, 170
	vpxor xmm1, xmm2, xmm1
	vaeskeygenassist xmm2, xmm1, 8
	vpslldq xmm3, xmm1, 4
	vpslldq xmm5, xmm1, 12
	vpslldq xmm4, xmm1, 8
	vmovdqa xmmword ptr [rdi + 112], xmm1
	vpxor xmm3, xmm3, xmm5
	vpxor xmm3, xmm3, xmm4
	vpxor xmm1, xmm3, xmm1
	vpshufd xmm2, xmm2, 255
	vpxor xmm0, xmm2, xmm0
	vaeskeygenassist xmm2, xmm0, 0
	vpslldq xmm3, xmm0, 4
	vpslldq xmm5, xmm0, 12
	vpslldq xmm4, xmm0, 8
	vmovdqa xmmword ptr [rdi + 128], xmm0
	vpxor xmm3, xmm3, xmm5
	vpxor xmm3, xmm3, xmm4
	vpxor xmm0, xmm3, xmm0
	vpshufd xmm2, xmm2, 170
	vpxor xmm1, xmm2, xmm1
	vaeskeygenassist xmm2, xmm1, 16
	vpslldq xmm3, xmm1, 4
	vpslldq xmm5, xmm1, 12
	vpslldq xmm4, xmm1, 8
	vmovdqa xmmword ptr [rdi + 144], xmm1
	vpxor xmm3, xmm3, xmm5
	vpxor xmm3, xmm3, xmm4
	vpxor xmm1, xmm3, xmm1
	vpshufd xmm2, xmm2, 255
	vpxor xmm0, xmm2, xmm0
	vaeskeygenassist xmm2, xmm0, 0
	vpslldq xmm3, xmm0, 4
	vpslldq xmm5, xmm0, 12
	vpslldq xmm4, xmm0, 8
	vmovdqa xmmword ptr [rdi + 160], xmm0
	vpxor xmm3, xmm3, xmm5
	vpxor xmm3, xmm3, xmm4
	vpxor xmm0, xmm3, xmm0
	vpshufd xmm2, xmm2, 170
	vpxor xmm1, xmm2, xmm1
	vaeskeygenassist xmm2, xmm1, 32
	vpslldq xmm3, xmm1, 4
	vpslldq xmm5, xmm1, 12
	vpslldq xmm4, xmm1, 8
	vmovdqa xmmword ptr [rdi + 176], xmm1
	vpxor xmm3, xmm3, xmm5
	vpxor xmm3, xmm3, xmm4
	vpxor xmm1, xmm3, xmm1
	vpshufd xmm2, xmm2, 255
	vpxor xmm0, xmm2, xmm0
	vaeskeygenassist xmm2, xmm0, 0
	vmovdqa xmmword ptr [rdi + 192], xmm0
	vpslldq xmm4, xmm0, 12
	vpslldq xmm3, xmm0, 8
	vpshufd xmm2, xmm2, 170
	vpxor xmm1, xmm2, xmm1
	vpslldq xmm2, xmm0, 4
	vmovdqa xmmword ptr [rdi + 208], xmm1
	vaeskeygenassist xmm1, xmm1, 64
	vpxor xmm2, xmm2, xmm4
	vpxor xmm2, xmm2, xmm3
	vpxor xmm0, xmm2, xmm0
	vpshufd xmm1, xmm1, 255
.L16e4e4:
	vpxor xmm0, xmm1, xmm0
	vmovdqa xmmword ptr [rdi + rcx], xmm0
.L16e4ed:
	ret
	int3
	int3
	.size x86ni_keysched, . - x86ni_keysched
.endif

// Makes the AES-NI decryption round keys.
.ifndef FROM_C_br_aes_x86ni_keysched_dec
	.section .text.br_aes_x86ni_keysched_dec,"ax",@progbits
	.globl br_aes_x86ni_keysched_dec
	.type br_aes_x86ni_keysched_dec,@function
br_aes_x86ni_keysched_dec:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 248
	mov rbx, rdi
	lea rdi, [rbp - 256]
	call x86ni_keysched
	mov ecx, eax
	mov eax, eax
	mov edx, ecx
	shl edx, 4
	vmovdqa xmm0, xmmword ptr [rbp + rdx - 256]
	vmovdqu xmmword ptr [rbx], xmm0
	cmp ecx, 2
	jb .L16e558
	mov ecx, eax
	lea rdx, [rbx + 16]
	shl ecx, 4
	add rcx, -16
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L16e540:
	vaesimc xmm0, xmmword ptr [rbp + rcx - 256]
	vmovdqu xmmword ptr [rdx], xmm0
	add rdx, 16
	add rcx, -16
	jne .L16e540
.L16e558:
	vmovaps xmm0, xmmword ptr [rbp - 256]
	mov ecx, eax
	shl ecx, 4
	vmovups xmmword ptr [rbx + rcx], xmm0
	add rsp, 248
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
	int3
	int3
	int3
	.size br_aes_x86ni_keysched_dec, . - br_aes_x86ni_keysched_dec
.endif

// Returns the AES-NI CBC encryption class if supported.
.ifndef FROM_C_br_aes_x86ni_cbcenc_get_vtable
	.section .text.br_aes_x86ni_cbcenc_get_vtable,"ax",@progbits
	.globl br_aes_x86ni_cbcenc_get_vtable
	.type br_aes_x86ni_cbcenc_get_vtable,@function
br_aes_x86ni_cbcenc_get_vtable:
	push rbp
	mov rbp, rsp
	.byte 0x67,0xe8,0xf6,0xf7,0xff,0xff
	test eax, eax
	je .L16e597
	lea rax, [rip + online_crypto_data_a3af70]
	pop rbp
	ret
.L16e597:
	xor eax, eax
	pop rbp
	ret
	int3
	int3
	int3
	int3
	int3
	.size br_aes_x86ni_cbcenc_get_vtable, . - br_aes_x86ni_cbcenc_get_vtable
.endif

// Sets up AES-NI CBC encryption.
.ifndef FROM_C_br_aes_x86ni_cbcenc_init
	.section .text.br_aes_x86ni_cbcenc_init,"ax",@progbits
	.globl br_aes_x86ni_cbcenc_init
	.type br_aes_x86ni_cbcenc_init,@function
br_aes_x86ni_cbcenc_init:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	lea rax, [rip + online_crypto_data_a3af70]
	mov rbx, rdi
	mov qword ptr [rdi], rax
	add rdi, 8
	.byte 0x67,0xe8,0xf3,0xf7,0xff,0xff
	mov dword ptr [rbx + 248], eax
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
	.size br_aes_x86ni_cbcenc_init, . - br_aes_x86ni_cbcenc_init
.endif

// Encrypts in CBC mode with AES-NI.
.ifndef FROM_C_br_aes_x86ni_cbcenc_run
	.section .text.br_aes_x86ni_cbcenc_run,"ax",@progbits
	.globl br_aes_x86ni_cbcenc_run
	.type br_aes_x86ni_cbcenc_run,@function
br_aes_x86ni_cbcenc_run:
	sub rsp, 120
	mov eax, dword ptr [rdi + 248]
	vmovdqu xmm0, xmmword ptr [rsi]
	lea r8d, [rax + 1]
	cmp r8d, 1
	mov r8d, eax
	adc r8d, 1
	xor r9d, r9d
	shl r8, 4
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L16e600:
	mov r10d, r9d
	and r10d, -16
	vmovdqu xmm1, xmmword ptr [rdi + r10 + 8]
	vmovdqa xmmword ptr [rsp + r9 - 128], xmm1
	add r9, 16
	cmp r8, r9
	jne .L16e600
	test rcx, rcx
	je .L16e71b
	vmovdqa xmm1, xmmword ptr [rsp - 128]
	vmovdqa xmm2, xmmword ptr [rsp - 112]
	vmovdqa xmm3, xmmword ptr [rsp - 96]
	vmovdqa xmm4, xmmword ptr [rsp - 80]
	vmovdqa xmm5, xmmword ptr [rsp - 64]
	vmovdqa xmm6, xmmword ptr [rsp - 48]
	vmovdqa xmm7, xmmword ptr [rsp - 32]
	vmovdqa xmm8, xmmword ptr [rsp - 16]
	vmovdqa xmm9, xmmword ptr [rsp]
	vmovdqa xmm10, xmmword ptr [rsp + 16]
	vmovdqa xmm11, xmmword ptr [rsp + 32]
	vmovdqa xmm12, xmmword ptr [rsp + 48]
	vmovdqa xmm13, xmmword ptr [rsp + 64]
	vmovdqa xmm14, xmmword ptr [rsp + 80]
	vmovdqa xmm15, xmmword ptr [rsp + 96]
	xor edi, edi
	jmp .L16e6ad
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L16e690:
	vaesenc xmm0, xmm0, xmm11
	vaesenc xmm0, xmm0, xmm12
	vaesenclast xmm0, xmm0, xmm13
.L16e69f:
	vmovdqu xmmword ptr [rdx + rdi], xmm0
	add rdi, 16
	cmp rcx, rdi
	je .L16e71b
.L16e6ad:
	vpxor xmm0, xmm0, xmmword ptr [rdx + rdi]
	vpxor xmm0, xmm0, xmm1
	vaesenc xmm0, xmm0, xmm2
	vaesenc xmm0, xmm0, xmm3
	vaesenc xmm0, xmm0, xmm4
	vaesenc xmm0, xmm0, xmm5
	vaesenc xmm0, xmm0, xmm6
	vaesenc xmm0, xmm0, xmm7
	vaesenc xmm0, xmm0, xmm8
	vaesenc xmm0, xmm0, xmm9
	vaesenc xmm0, xmm0, xmm10
	cmp eax, 12
	je .L16e690
	cmp eax, 10
	jne .L16e700
	vaesenclast xmm0, xmm0, xmm11
	jmp .L16e69f
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L16e700:
	vaesenc xmm0, xmm0, xmm11
	vaesenc xmm0, xmm0, xmm12
	vaesenc xmm0, xmm0, xmm13
	vaesenc xmm0, xmm0, xmm14
	vaesenclast xmm0, xmm0, xmm15
	jmp .L16e69f
.L16e71b:
	vmovdqu xmmword ptr [rsi], xmm0
	add rsp, 120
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
	.size br_aes_x86ni_cbcenc_run, . - br_aes_x86ni_cbcenc_run
.endif

// Returns the AES-NI CTR class if supported.
.ifndef FROM_C_br_aes_x86ni_ctr_get_vtable
	.section .text.br_aes_x86ni_ctr_get_vtable,"ax",@progbits
	.globl br_aes_x86ni_ctr_get_vtable
	.type br_aes_x86ni_ctr_get_vtable,@function
br_aes_x86ni_ctr_get_vtable:
	push rbp
	mov rbp, rsp
	.byte 0x67,0xe8,0x46,0xf6,0xff,0xff
	test eax, eax
	je .L16e747
	lea rax, [rip + online_crypto_data_a3af90]
	pop rbp
	ret
.L16e747:
	xor eax, eax
	pop rbp
	ret
	int3
	int3
	int3
	int3
	int3
	.size br_aes_x86ni_ctr_get_vtable, . - br_aes_x86ni_ctr_get_vtable
.endif

// Sets up AES-NI CTR mode.
.ifndef FROM_C_br_aes_x86ni_ctr_init
	.section .text.br_aes_x86ni_ctr_init,"ax",@progbits
	.globl br_aes_x86ni_ctr_init
	.type br_aes_x86ni_ctr_init,@function
br_aes_x86ni_ctr_init:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	lea rax, [rip + online_crypto_data_a3af90]
	mov rbx, rdi
	mov qword ptr [rdi], rax
	add rdi, 8
	.byte 0x67,0xe8,0x43,0xf6,0xff,0xff
	mov dword ptr [rbx + 248], eax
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
	.size br_aes_x86ni_ctr_init, . - br_aes_x86ni_ctr_init
.endif

// Runs CTR mode with AES-NI.
.ifndef FROM_C_br_aes_x86ni_ctr_run
	.section .text.br_aes_x86ni_ctr_run,"ax",@progbits
	.globl br_aes_x86ni_ctr_run
	.type br_aes_x86ni_ctr_run,@function
br_aes_x86ni_ctr_run:
	push rbx
	sub rsp, 288
	vmovq xmm0, qword ptr [rsi]
	mov r9d, dword ptr [rdi + 248]
	mov eax, edx
	vpinsrd xmm0, xmm0, dword ptr [rsi + 8], 2
	lea edx, [r9 + 1]
	cmp edx, 1
	mov edx, r9d
	adc edx, 1
	xor esi, esi
	shl rdx, 4
	vpbroadcastd xmm1, xmm0
	vpblendd xmm0, xmm0, xmm1, 8
	vmovdqa xmmword ptr [rsp - 32], xmm0
.L16e7c0:
	mov r10d, esi
	and r10d, -16
	vmovdqu xmm1, xmmword ptr [rdi + r10 + 8]
	vmovdqa xmmword ptr [rsp + rsi + 48], xmm1
	add rsi, 16
	cmp rdx, rsi
	jne .L16e7c0
	test r8, r8
	je .L16eb2f
	vmovaps xmm1, xmmword ptr [rsp + 64]
	vmovaps xmm2, xmmword ptr [rsp + 224]
	vmovdqa xmm0, xmmword ptr [rsp + 48]
	vmovdqa xmm3, xmmword ptr [rsp + 80]
	vmovdqa xmm4, xmmword ptr [rsp + 96]
	vmovdqa xmm5, xmmword ptr [rsp + 112]
	vmovdqa xmm6, xmmword ptr [rsp + 128]
	vmovdqa xmm7, xmmword ptr [rsp + 144]
	vmovdqa xmm8, xmmword ptr [rsp + 160]
	vmovdqa xmm9, xmmword ptr [rsp + 176]
	vmovdqa xmm10, xmmword ptr [rsp + 192]
	vmovdqa xmm11, xmmword ptr [rsp + 208]
	xor edi, edi
	xor r10d, r10d
	mov esi, r8d
	vmovaps xmmword ptr [rsp - 64], xmm1
	vmovaps xmm1, xmmword ptr [rsp + 240]
	vmovaps xmmword ptr [rsp - 112], xmm2
	vmovdqa xmm2, xmmword ptr [rsp + 256]
	vmovdqa xmmword ptr [rsp - 48], xmm0
	vmovaps xmmword ptr [rsp - 128], xmm1
	vmovdqa xmm1, xmmword ptr [rsp + 272]
	vmovdqa xmmword ptr [rsp - 80], xmm2
	vmovdqa xmmword ptr [rsp - 96], xmm1
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L16e890:
	vmovdqa xmm0, xmmword ptr [rsp - 32]
	mov edx, eax
	bswap eax
	vpinsrd xmm12, xmm0, eax, 3
	lea eax, [rdx + 1]
	bswap eax
	vpinsrd xmm13, xmm0, eax, 3
	lea eax, [rdx + 2]
	bswap eax
	vpinsrd xmm14, xmm0, eax, 3
	lea eax, [rdx + 3]
	mov r11d, eax
	bswap r11d
	vpinsrd xmm15, xmm0, r11d, 3
	vmovdqa xmm0, xmmword ptr [rsp - 48]
	vpxor xmm12, xmm12, xmm0
	vpxor xmm13, xmm13, xmm0
	vpxor xmm14, xmm14, xmm0
	vpxor xmm15, xmm15, xmm0
	vmovdqa xmm0, xmmword ptr [rsp - 64]
	vaesenc xmm12, xmm12, xmm0
	vaesenc xmm13, xmm13, xmm0
	vaesenc xmm14, xmm14, xmm0
	vaesenc xmm15, xmm15, xmm0
	vaesenc xmm12, xmm12, xmm3
	vaesenc xmm13, xmm13, xmm3
	vaesenc xmm14, xmm14, xmm3
	vaesenc xmm15, xmm15, xmm3
	vaesenc xmm12, xmm12, xmm4
	vaesenc xmm13, xmm13, xmm4
	vaesenc xmm14, xmm14, xmm4
	vaesenc xmm15, xmm15, xmm4
	vaesenc xmm12, xmm12, xmm5
	vaesenc xmm13, xmm13, xmm5
	vaesenc xmm14, xmm14, xmm5
	vaesenc xmm15, xmm15, xmm5
	vaesenc xmm12, xmm12, xmm6
	vaesenc xmm13, xmm13, xmm6
	vaesenc xmm14, xmm14, xmm6
	vaesenc xmm15, xmm15, xmm6
	vaesenc xmm12, xmm12, xmm7
	vaesenc xmm13, xmm13, xmm7
	vaesenc xmm14, xmm14, xmm7
	vaesenc xmm15, xmm15, xmm7
	vaesenc xmm12, xmm12, xmm8
	vaesenc xmm13, xmm13, xmm8
	vaesenc xmm14, xmm14, xmm8
	vaesenc xmm15, xmm15, xmm8
	vaesenc xmm12, xmm12, xmm9
	vaesenc xmm0, xmm14, xmm9
	vaesenc xmm13, xmm13, xmm9
	vaesenc xmm1, xmm15, xmm9
	vaesenc xmm14, xmm12, xmm10
	vaesenc xmm15, xmm13, xmm10
	vaesenc xmm12, xmm0, xmm10
	vaesenc xmm13, xmm1, xmm10
	cmp r9d, 12
	je .L16e9c0
	cmp r9d, 10
	jne .L16ea00
	vaesenclast xmm14, xmm14, xmm11
	vaesenclast xmm15, xmm15, xmm11
	vaesenclast xmm12, xmm12, xmm11
	vaesenclast xmm13, xmm13, xmm11
	jmp .L16ea7c
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L16e9c0:
	vmovdqa xmm2, xmmword ptr [rsp - 112]
	vaesenc xmm0, xmm14, xmm11
	vaesenc xmm1, xmm15, xmm11
	vaesenc xmm12, xmm12, xmm11
	vaesenc xmm13, xmm13, xmm11
	vaesenc xmm0, xmm0, xmm2
	vaesenc xmm1, xmm1, xmm2
	vaesenc xmm12, xmm12, xmm2
	vaesenc xmm13, xmm13, xmm2
	vmovdqa xmm2, xmmword ptr [rsp - 128]
	jmp .L16ea68
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L16ea00:
	vmovdqa xmm2, xmmword ptr [rsp - 112]
	vaesenc xmm0, xmm14, xmm11
	vaesenc xmm1, xmm15, xmm11
	vaesenc xmm12, xmm12, xmm11
	vaesenc xmm13, xmm13, xmm11
	vaesenc xmm0, xmm0, xmm2
	vaesenc xmm1, xmm1, xmm2
	vaesenc xmm12, xmm12, xmm2
	vaesenc xmm13, xmm13, xmm2
	vmovdqa xmm2, xmmword ptr [rsp - 128]
	vaesenc xmm0, xmm0, xmm2
	vaesenc xmm1, xmm1, xmm2
	vaesenc xmm12, xmm12, xmm2
	vaesenc xmm13, xmm13, xmm2
	vmovdqa xmm2, xmmword ptr [rsp - 80]
	vaesenc xmm0, xmm0, xmm2
	vaesenc xmm1, xmm1, xmm2
	vaesenc xmm12, xmm12, xmm2
	vaesenc xmm13, xmm13, xmm2
	vmovdqa xmm2, xmmword ptr [rsp - 96]
.L16ea68:
	vaesenclast xmm14, xmm0, xmm2
	vaesenclast xmm15, xmm1, xmm2
	vaesenclast xmm12, xmm12, xmm2
	vaesenclast xmm13, xmm13, xmm2
.L16ea7c:
	lea r11, [r8 + r10]
	cmp r11, 63
	jbe .L16eacf
	vpxor xmm0, xmm14, xmmword ptr [rcx + rdi]
	vpxor xmm1, xmm15, xmmword ptr [rcx + rdi + 16]
	vpxor xmm12, xmm12, xmmword ptr [rcx + rdi + 32]
	vpxor xmm13, xmm13, xmmword ptr [rcx + rdi + 48]
	add esi, -64
	add r10, -64
	inc eax
	vmovdqu xmmword ptr [rcx + rdi], xmm0
	vmovdqu xmmword ptr [rcx + rdi + 16], xmm1
	vmovdqu xmmword ptr [rcx + rdi + 32], xmm12
	vmovdqu xmmword ptr [rcx + rdi + 48], xmm13
	add rdi, 64
	cmp r8, rdi
	jne .L16e890
	add edx, 4
	jmp .L16eb2d
.L16eacf:
	vmovdqa xmmword ptr [rsp - 16], xmm14
	vmovdqa xmmword ptr [rsp], xmm15
	vmovdqa xmmword ptr [rsp + 16], xmm12
	vmovdqa xmmword ptr [rsp + 32], xmm13
	cmp r11, 8
	jb .L16eb08
	mov rax, rdi
	not rax
	add rax, r8
	cmp eax, -1
	sete r8b
	shr rax, 32
	setne al
	or al, r8b
	je .L16eb38
.L16eb08:
	xor eax, eax
	xor r8d, r8d
.L16eb0d:
	inc r8d
.L16eb10:
	movzx r9d, byte ptr [rsp + rax - 16]
	add rax, rcx
	xor byte ptr [rdi + rax], r9b
	mov eax, r8d
	inc r8d
	cmp r11, rax
	ja .L16eb10
.L16eb28:
	shr esi, 4
	add edx, esi
.L16eb2d:
	mov eax, edx
.L16eb2f:
	add rsp, 288
	pop rbx
	ret
.L16eb38:
	mov eax, r11d
	xor r9d, r9d
	and eax, 56
	mov r8d, eax
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L16eb50:
	mov r10, qword ptr [rsp + r9 - 16]
	lea rbx, [rcx + r9]
	add r9, 8
	xor qword ptr [rdi + rbx], r10
	cmp rax, r9
	jne .L16eb50
	cmp r11, rax
	jne .L16eb0d
	jmp .L16eb28
	int3
	int3
	int3
	.size br_aes_x86ni_ctr_run, . - br_aes_x86ni_ctr_run
.endif

// Returns the AES-NI CTR with CBC-MAC class if supported.
.ifndef FROM_C_br_aes_x86ni_ctrcbc_get_vtable
	.section .text.br_aes_x86ni_ctrcbc_get_vtable,"ax",@progbits
	.globl br_aes_x86ni_ctrcbc_get_vtable
	.type br_aes_x86ni_ctrcbc_get_vtable,@function
br_aes_x86ni_ctrcbc_get_vtable:
	push rbp
	mov rbp, rsp
	.byte 0x67,0xe8,0x06,0xf2,0xff,0xff
	test eax, eax
	je .L16eb87
	lea rax, [rip + online_crypto_data_a3afb0]
	pop rbp
	ret
.L16eb87:
	xor eax, eax
	pop rbp
	ret
	int3
	int3
	int3
	int3
	int3
	.size br_aes_x86ni_ctrcbc_get_vtable, . - br_aes_x86ni_ctrcbc_get_vtable
.endif

// Sets up the AES-NI combined code.
.ifndef FROM_C_br_aes_x86ni_ctrcbc_init
	.section .text.br_aes_x86ni_ctrcbc_init,"ax",@progbits
	.globl br_aes_x86ni_ctrcbc_init
	.type br_aes_x86ni_ctrcbc_init,@function
br_aes_x86ni_ctrcbc_init:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	lea rax, [rip + online_crypto_data_a3afb0]
	mov rbx, rdi
	mov qword ptr [rdi], rax
	add rdi, 8
	.byte 0x67,0xe8,0x03,0xf2,0xff,0xff
	mov dword ptr [rbx + 248], eax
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
	.size br_aes_x86ni_ctrcbc_init, . - br_aes_x86ni_ctrcbc_init
.endif

// CTR encryption with AES-NI.
.ifndef FROM_C_br_aes_x86ni_ctrcbc_ctr
	.section .text.br_aes_x86ni_ctrcbc_ctr,"ax",@progbits
	.globl br_aes_x86ni_ctrcbc_ctr
	.type br_aes_x86ni_ctrcbc_ctr,@function
br_aes_x86ni_ctrcbc_ctr:
	sub rsp, 360
	mov eax, dword ptr [rdi + 248]
	lea r8d, [rax + 1]
	cmp r8d, 1
	mov r8d, eax
	adc r8d, 1
	xor r9d, r9d
	shl r8, 4
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L16ebf0:
	mov r10d, r9d
	and r10d, -16
	vmovups xmm0, xmmword ptr [rdi + r10 + 8]
	vmovaps xmmword ptr [rsp + r9 + 112], xmm0
	add r9, 16
	cmp r8, r9
	jne .L16ebf0
	vmovdqu xmm0, xmmword ptr [rsi]
	vpshufb xmm15, xmm0, xmmword ptr [rip + block_ab8d60]
	test rcx, rcx
	je .L16f0bd
	vmovd xmm0, dword ptr [rip + int_aedf08]
	vpxor xmm2, xmm2, xmm2
	vmovaps xmm5, xmmword ptr [rsp + 128]
	vmovdqa xmm7, xmmword ptr [rsp + 160]
	vmovdqa xmm8, xmmword ptr [rsp + 176]
	vmovdqa xmm9, xmmword ptr [rsp + 192]
	vmovdqa xmm10, xmmword ptr [rsp + 208]
	vmovdqa xmm11, xmmword ptr [rsp + 224]
	vmovdqa xmm12, xmmword ptr [rsp + 240]
	vmovdqa xmm13, xmmword ptr [rsp + 256]
	vmovdqa xmm14, xmmword ptr [rsp + 272]
	vmovdqa xmm6, xmmword ptr [rip + online_crypto_block_ab8fe0]
	vpaddq xmm1, xmm15, xmm0
	vmovaps xmmword ptr [rsp + 16], xmm5
	vmovaps xmm5, xmmword ptr [rsp + 288]
	vpcmpeqq xmm3, xmm1, xmm2
	vpsrlq xmm3, xmm3, 63
	vpslldq xmm3, xmm3, 8
	vpaddq xmm4, xmm3, xmm1
	vpaddq xmm1, xmm4, xmm0
	vpcmpeqq xmm3, xmm1, xmm2
	vpsrlq xmm3, xmm3, 63
	vpslldq xmm3, xmm3, 8
	vmovaps xmmword ptr [rsp - 48], xmm5
	vmovaps xmm5, xmmword ptr [rsp + 320]
	vpaddq xmm3, xmm3, xmm1
	vpaddq xmm0, xmm3, xmm0
	vpcmpeqq xmm1, xmm0, xmm2
	vmovdqa xmm2, xmm3
	vpsrlq xmm1, xmm1, 63
	vpslldq xmm1, xmm1, 8
	vpaddq xmm3, xmm1, xmm0
	vmovdqa xmm1, xmm4
	vmovaps xmm4, xmmword ptr [rsp + 112]
	vmovaps xmmword ptr [rsp - 16], xmm5
	vmovdqa xmm5, xmmword ptr [rip + online_crypto_block_ab63d0]
	vmovaps xmmword ptr [rsp + 32], xmm4
	vmovaps xmm4, xmmword ptr [rsp + 144]
	vmovaps xmmword ptr [rsp], xmm4
	vmovaps xmm4, xmmword ptr [rsp + 304]
	vmovaps xmmword ptr [rsp - 64], xmm4
	vmovdqa xmm4, xmmword ptr [rsp + 336]
	vmovdqa xmmword ptr [rsp - 32], xmm4
	jmp .L16ee13
	nop
.L16ed40:
	vaesenclast xmm15, xmm15, xmm14
	vaesenclast xmm0, xmm0, xmm14
	vaesenclast xmm1, xmm1, xmm14
	vaesenclast xmm2, xmm2, xmm14
	cmp rcx, 63
	jbe .L16eff2
.L16ed5e:
	vpxor xmm3, xmm15, xmmword ptr [rdx]
	vpxor xmm0, xmm0, xmmword ptr [rdx + 16]
	vpxor xmm1, xmm1, xmmword ptr [rdx + 32]
	vpxor xmm2, xmm2, xmmword ptr [rdx + 48]
	vmovdqa xmm4, xmmword ptr [rip + block_ab8b60]
	vmovdqu xmmword ptr [rdx], xmm3
	vmovd xmm3, dword ptr [rip + int_aedb00]
	vmovdqu xmmword ptr [rdx + 16], xmm0
	vmovdqu xmmword ptr [rdx + 32], xmm1
	vmovdqu xmmword ptr [rdx + 48], xmm2
	add rdx, 64
	add rcx, -64
	vpaddq xmm0, xmm3, xmmword ptr [rsp - 80]
	vpaddq xmm1, xmm3, xmmword ptr [rsp - 96]
	vpaddq xmm2, xmm3, xmmword ptr [rsp - 112]
	vpaddq xmm3, xmm3, xmmword ptr [rsp - 128]
	vpxor xmm15, xmm0, xmm4
	vpcmpgtq xmm15, xmm15, xmm5
	vpandn xmm15, xmm15, xmm6
	vpslldq xmm15, xmm15, 8
	vpaddq xmm15, xmm15, xmm0
	vpxor xmm0, xmm1, xmm4
	vpcmpgtq xmm0, xmm0, xmm5
	vpandn xmm0, xmm0, xmm6
	vpslldq xmm0, xmm0, 8
	vpaddq xmm1, xmm0, xmm1
	vpxor xmm0, xmm2, xmm4
	vpcmpgtq xmm0, xmm0, xmm5
	vpandn xmm0, xmm0, xmm6
	vpslldq xmm0, xmm0, 8
	vpaddq xmm2, xmm0, xmm2
	vpxor xmm0, xmm3, xmm4
	vpcmpgtq xmm0, xmm0, xmm5
	vpandn xmm0, xmm0, xmm6
	vpslldq xmm0, xmm0, 8
	vpaddq xmm3, xmm0, xmm3
	je .L16f0bd
.L16ee13:
	vmovdqa xmm4, xmmword ptr [rip + block_ab8d60]
	vmovdqa xmmword ptr [rsp - 80], xmm15
	vmovdqa xmmword ptr [rsp - 128], xmm3
	vmovdqa xmmword ptr [rsp - 96], xmm1
	vmovdqa xmmword ptr [rsp - 112], xmm2
	vpshufb xmm0, xmm15, xmm4
	vpshufb xmm15, xmm3, xmm4
	vmovdqa xmm3, xmmword ptr [rsp + 32]
	vpshufb xmm1, xmm1, xmm4
	vpshufb xmm2, xmm2, xmm4
	vpxor xmm0, xmm3, xmm0
	vpxor xmm1, xmm3, xmm1
	vpxor xmm2, xmm3, xmm2
	vpxor xmm15, xmm15, xmm3
	vmovdqa xmm3, xmmword ptr [rsp + 16]
	vaesenc xmm0, xmm0, xmm3
	vaesenc xmm1, xmm1, xmm3
	vaesenc xmm2, xmm2, xmm3
	vaesenc xmm15, xmm15, xmm3
	vmovdqa xmm3, xmmword ptr [rsp]
	vaesenc xmm0, xmm0, xmm3
	vaesenc xmm1, xmm1, xmm3
	vaesenc xmm2, xmm2, xmm3
	vaesenc xmm15, xmm15, xmm3
	vaesenc xmm0, xmm0, xmm7
	vaesenc xmm1, xmm1, xmm7
	vaesenc xmm2, xmm2, xmm7
	vaesenc xmm15, xmm15, xmm7
	vaesenc xmm0, xmm0, xmm8
	vaesenc xmm1, xmm1, xmm8
	vaesenc xmm2, xmm2, xmm8
	vaesenc xmm15, xmm15, xmm8
	vaesenc xmm0, xmm0, xmm9
	vaesenc xmm1, xmm1, xmm9
	vaesenc xmm2, xmm2, xmm9
	vaesenc xmm15, xmm15, xmm9
	vaesenc xmm0, xmm0, xmm10
	vaesenc xmm1, xmm1, xmm10
	vaesenc xmm2, xmm2, xmm10
	vaesenc xmm15, xmm15, xmm10
	vaesenc xmm0, xmm0, xmm11
	vaesenc xmm1, xmm1, xmm11
	vaesenc xmm2, xmm2, xmm11
	vaesenc xmm15, xmm15, xmm11
	vaesenc xmm0, xmm0, xmm12
	vaesenc xmm3, xmm15, xmm12
	vaesenc xmm1, xmm1, xmm12
	vaesenc xmm2, xmm2, xmm12
	vaesenc xmm15, xmm0, xmm13
	vaesenc xmm0, xmm1, xmm13
	vaesenc xmm1, xmm2, xmm13
	vaesenc xmm2, xmm3, xmm13
	cmp eax, 12
	je .L16efa0
	cmp eax, 10
	je .L16ed40
	vmovdqa xmm4, xmmword ptr [rsp - 48]
	vaesenc xmm3, xmm15, xmm14
	vaesenc xmm0, xmm0, xmm14
	vaesenc xmm1, xmm1, xmm14
	vaesenc xmm2, xmm2, xmm14
	vaesenc xmm3, xmm3, xmm4
	vaesenc xmm0, xmm0, xmm4
	vaesenc xmm1, xmm1, xmm4
	vaesenc xmm2, xmm2, xmm4
	vmovdqa xmm4, xmmword ptr [rsp - 64]
	vaesenc xmm3, xmm3, xmm4
	vaesenc xmm0, xmm0, xmm4
	vaesenc xmm1, xmm1, xmm4
	vaesenc xmm2, xmm2, xmm4
	vmovdqa xmm4, xmmword ptr [rsp - 16]
	vaesenc xmm3, xmm3, xmm4
	vaesenc xmm0, xmm0, xmm4
	vaesenc xmm1, xmm1, xmm4
	vaesenc xmm2, xmm2, xmm4
	vmovdqa xmm4, xmmword ptr [rsp - 32]
	jmp .L16efd4
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L16efa0:
	vmovdqa xmm4, xmmword ptr [rsp - 48]
	vaesenc xmm3, xmm15, xmm14
	vaesenc xmm0, xmm0, xmm14
	vaesenc xmm1, xmm1, xmm14
	vaesenc xmm2, xmm2, xmm14
	vaesenc xmm3, xmm3, xmm4
	vaesenc xmm0, xmm0, xmm4
	vaesenc xmm1, xmm1, xmm4
	vaesenc xmm2, xmm2, xmm4
	vmovdqa xmm4, xmmword ptr [rsp - 64]
.L16efd4:
	vaesenclast xmm15, xmm3, xmm4
	vaesenclast xmm0, xmm0, xmm4
	vaesenclast xmm1, xmm1, xmm4
	vaesenclast xmm2, xmm2, xmm4
	cmp rcx, 63
	ja .L16ed5e
.L16eff2:
	vmovdqa xmmword ptr [rsp + 48], xmm15
	vmovdqa xmmword ptr [rsp + 64], xmm0
	vmovdqa xmmword ptr [rsp + 80], xmm1
	vmovdqa xmmword ptr [rsp + 96], xmm2
	cmp rcx, 8
	jae .L16f02a
	vmovdqa xmm0, xmmword ptr [rsp - 80]
	vmovdqa xmm1, xmmword ptr [rsp - 96]
	vmovdqa xmm15, xmmword ptr [rsp - 112]
	vmovdqa xmm2, xmmword ptr [rsp - 128]
	jmp .L16f059
.L16f02a:
	vmovdqa xmm0, xmmword ptr [rsp - 80]
	vmovdqa xmm1, xmmword ptr [rsp - 96]
	vmovdqa xmm15, xmmword ptr [rsp - 112]
	vmovdqa xmm2, xmmword ptr [rsp - 128]
	lea rax, [rcx - 1]
	cmp eax, -1
	sete dil
	shr rax, 32
	setne al
	or al, dil
	je .L16f08f
.L16f059:
	xor eax, eax
	xor edi, edi
.L16f05d:
	inc edi
	nop
.L16f060:
	movzx r8d, byte ptr [rsp + rax + 48]
	xor byte ptr [rdx + rax], r8b
	mov eax, edi
	inc edi
	cmp rcx, rax
	ja .L16f060
.L16f073:
	cmp rcx, 48
	je .L16f0b9
	cmp rcx, 32
	je .L16f0bd
	vmovdqa xmm15, xmm0
	cmp rcx, 16
	jne .L16f0bd
	vmovdqa xmm15, xmm1
	jmp .L16f0bd
.L16f08f:
	mov eax, ecx
	xor r8d, r8d
	and eax, 56
	mov edi, eax
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L16f0a0:
	mov r9, qword ptr [rsp + r8 + 48]
	xor qword ptr [rdx + r8], r9
	add r8, 8
	cmp rax, r8
	jne .L16f0a0
	cmp rcx, rax
	je .L16f073
	jmp .L16f05d
.L16f0b9:
	vmovdqa xmm15, xmm2
.L16f0bd:
	vpshufb xmm0, xmm15, xmmword ptr [rip + block_ab8d60]
	vmovdqu xmmword ptr [rsi], xmm0
	add rsp, 360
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
	.size br_aes_x86ni_ctrcbc_ctr, . - br_aes_x86ni_ctrcbc_ctr
.endif

// CBC-MAC with AES-NI.
.ifndef FROM_C_br_aes_x86ni_ctrcbc_mac
	.section .text.br_aes_x86ni_ctrcbc_mac,"ax",@progbits
	.globl br_aes_x86ni_ctrcbc_mac
	.type br_aes_x86ni_ctrcbc_mac,@function
br_aes_x86ni_ctrcbc_mac:
	sub rsp, 120
	mov eax, dword ptr [rdi + 248]
	vmovdqu xmm0, xmmword ptr [rsi]
	lea r8d, [rax + 1]
	cmp r8d, 1
	mov r8d, eax
	adc r8d, 1
	xor r9d, r9d
	shl r8, 4
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L16f110:
	mov r10d, r9d
	and r10d, -16
	vmovdqu xmm1, xmmword ptr [rdi + r10 + 8]
	vmovdqa xmmword ptr [rsp + r9 - 128], xmm1
	add r9, 16
	cmp r8, r9
	jne .L16f110
	test rcx, rcx
	je .L16f21b
	vmovdqa xmm1, xmmword ptr [rsp - 128]
	vmovdqa xmm2, xmmword ptr [rsp - 112]
	vmovdqa xmm3, xmmword ptr [rsp - 96]
	vmovdqa xmm4, xmmword ptr [rsp - 80]
	vmovdqa xmm5, xmmword ptr [rsp - 64]
	vmovdqa xmm6, xmmword ptr [rsp - 48]
	vmovdqa xmm7, xmmword ptr [rsp - 32]
	vmovdqa xmm8, xmmword ptr [rsp - 16]
	vmovdqa xmm9, xmmword ptr [rsp]
	vmovdqa xmm10, xmmword ptr [rsp + 16]
	vmovdqa xmm11, xmmword ptr [rsp + 32]
	vmovdqa xmm12, xmmword ptr [rsp + 48]
	vmovdqa xmm13, xmmword ptr [rsp + 64]
	vmovdqa xmm14, xmmword ptr [rsp + 80]
	vmovdqa xmm15, xmmword ptr [rsp + 96]
	xor edi, edi
	jmp .L16f1b8
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L16f1a0:
	vaesenc xmm0, xmm0, xmm11
	vaesenc xmm0, xmm0, xmm12
	vaesenclast xmm0, xmm0, xmm13
.L16f1af:
	add rdi, 16
	cmp rcx, rdi
	je .L16f21b
.L16f1b8:
	vpxor xmm0, xmm0, xmmword ptr [rdx + rdi]
	vpxor xmm0, xmm0, xmm1
	vaesenc xmm0, xmm0, xmm2
	vaesenc xmm0, xmm0, xmm3
	vaesenc xmm0, xmm0, xmm4
	vaesenc xmm0, xmm0, xmm5
	vaesenc xmm0, xmm0, xmm6
	vaesenc xmm0, xmm0, xmm7
	vaesenc xmm0, xmm0, xmm8
	vaesenc xmm0, xmm0, xmm9
	vaesenc xmm0, xmm0, xmm10
	cmp eax, 12
	je .L16f1a0
	cmp eax, 10
	jne .L16f200
	vaesenclast xmm0, xmm0, xmm11
	jmp .L16f1af
	nop
.L16f200:
	vaesenc xmm0, xmm0, xmm11
	vaesenc xmm0, xmm0, xmm12
	vaesenc xmm0, xmm0, xmm13
	vaesenc xmm0, xmm0, xmm14
	vaesenclast xmm0, xmm0, xmm15
	jmp .L16f1af
.L16f21b:
	vmovdqu xmmword ptr [rsi], xmm0
	add rsp, 120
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
	.size br_aes_x86ni_ctrcbc_mac, . - br_aes_x86ni_ctrcbc_mac
.endif

// Encrypts and updates the CBC-MAC with AES-NI.
.ifndef FROM_C_br_aes_x86ni_ctrcbc_encrypt
	.section .text.br_aes_x86ni_ctrcbc_encrypt,"ax",@progbits
	.globl br_aes_x86ni_ctrcbc_encrypt
	.type br_aes_x86ni_ctrcbc_encrypt,@function
br_aes_x86ni_ctrcbc_encrypt:
	sub rsp, 200
	mov eax, dword ptr [rdi + 248]
	lea r9d, [rax + 1]
	cmp r9d, 1
	mov r9d, eax
	adc r9d, 1
	xor r10d, r10d
	shl r9, 4
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L16f260:
	mov r11d, r10d
	and r11d, -16
	vmovups xmm0, xmmword ptr [rdi + r11 + 8]
	vmovaps xmmword ptr [rsp + r10 - 48], xmm0
	add r10, 16
	cmp r9, r10
	jne .L16f260
	vmovdqu xmm3, xmmword ptr [rsi]
	vmovdqu xmm2, xmmword ptr [rdx]
	vpshufb xmm0, xmm3, xmmword ptr [rip + block_ab8d60]
	test r8, r8
	je .L16f5cb
	vmovdqa xmm6, xmmword ptr [rsp - 48]
	vmovdqa xmm7, xmmword ptr [rsp - 32]
	vmovdqa xmm8, xmmword ptr [rsp - 16]
	vmovdqa xmm9, xmmword ptr [rsp]
	vmovaps xmm1, xmmword ptr [rsp + 144]
	vmovdqa xmm10, xmmword ptr [rsp + 16]
	vmovdqa xmm11, xmmword ptr [rsp + 32]
	vmovdqa xmm12, xmmword ptr [rsp + 48]
	vmovdqa xmm13, xmmword ptr [rsp + 64]
	vmovdqa xmm14, xmmword ptr [rsp + 80]
	vmovdqa xmm15, xmmword ptr [rsp + 96]
	vmovdqa xmm4, xmmword ptr [rsp + 112]
	vmovdqa xmm5, xmmword ptr [rsp + 128]
	vpxor xmm3, xmm6, xmm3
	vmovaps xmmword ptr [rsp - 128], xmm1
	vmovaps xmm1, xmmword ptr [rsp + 160]
	vaesenc xmm3, xmm3, xmm7
	vaesenc xmm3, xmm3, xmm8
	vmovaps xmmword ptr [rsp - 96], xmm1
	vmovaps xmm1, xmmword ptr [rsp + 176]
	vaesenc xmm3, xmm3, xmm9
	vaesenc xmm3, xmm3, xmm10
	vmovaps xmmword ptr [rsp - 112], xmm1
	vmovups xmm1, xmmword ptr [rcx]
	vaesenc xmm3, xmm3, xmm11
	vaesenc xmm3, xmm3, xmm12
	vmovaps xmmword ptr [rsp - 80], xmm1
	vaesenc xmm3, xmm3, xmm13
	vaesenc xmm3, xmm3, xmm14
	vaesenc xmm3, xmm3, xmm15
	cmp eax, 10
	jne .L16f356
	vaesenclast xmm3, xmm3, xmm4
	jmp .L16f383
.L16f356:
	vaesenc xmm3, xmm3, xmm4
	vaesenc xmm3, xmm3, xmm5
	cmp eax, 12
	jne .L16f36e
	vaesenclast xmm3, xmm3, xmmword ptr [rsp - 128]
	jmp .L16f383
.L16f36e:
	vaesenc xmm3, xmm3, xmmword ptr [rsp - 128]
	vaesenc xmm3, xmm3, xmmword ptr [rsp - 96]
	vaesenclast xmm3, xmm3, xmmword ptr [rsp - 112]
.L16f383:
	vmovdqa xmm1, xmm2
	vpxor xmm2, xmm3, xmmword ptr [rsp - 80]
	vpaddq xmm0, xmm0, xmmword ptr [rip + block_ab7ce0]
	vpxor xmm3, xmm1, xmm2
	vpxor xmm1, xmm1, xmm1
	vmovdqu xmmword ptr [rcx], xmm2
	vpcmpeqq xmm2, xmm0, xmm1
	vpsrlq xmm2, xmm2, 63
	vpslldq xmm2, xmm2, 8
	vpaddq xmm0, xmm2, xmm0
	cmp r8, 16
	je .L16f561
	mov edi, 16
	vmovdqa xmmword ptr [rsp - 64], xmm15
	jmp .L16f414
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L16f3d0:
	vaesenclast xmm3, xmm3, xmm4
	vaesenclast xmm2, xmm2, xmm4
.L16f3da:
	vpxor xmm1, xmm3, xmmword ptr [rcx + rdi]
	vpaddq xmm0, xmm0, xmmword ptr [rip + block_ab7ce0]
	vmovdqu xmmword ptr [rcx + rdi], xmm1
	vpxor xmm3, xmm2, xmm1
	vpxor xmm1, xmm1, xmm1
	add rdi, 16
	vpcmpeqq xmm1, xmm0, xmm1
	vpsrlq xmm1, xmm1, 63
	vpslldq xmm1, xmm1, 8
	vpaddq xmm0, xmm1, xmm0
	cmp r8, rdi
	je .L16f561
.L16f414:
	vpshufb xmm2, xmm0, xmmword ptr [rip + block_ab8d60]
	vpxor xmm3, xmm6, xmm3
	vaesenc xmm3, xmm3, xmm7
	vaesenc xmm3, xmm3, xmm8
	vpxor xmm2, xmm6, xmm2
	vaesenc xmm2, xmm2, xmm7
	vaesenc xmm3, xmm3, xmm9
	vaesenc xmm2, xmm2, xmm8
	vaesenc xmm3, xmm3, xmm10
	vaesenc xmm2, xmm2, xmm9
	vaesenc xmm3, xmm3, xmm11
	vaesenc xmm2, xmm2, xmm10
	vaesenc xmm3, xmm3, xmm12
	vaesenc xmm2, xmm2, xmm11
	vaesenc xmm3, xmm3, xmm13
	vaesenc xmm2, xmm2, xmm12
	vaesenc xmm1, xmm3, xmm14
	vaesenc xmm2, xmm2, xmm13
	vaesenc xmm2, xmm2, xmm14
	vaesenc xmm3, xmm2, xmm15
	vaesenc xmm2, xmm1, xmm15
	cmp eax, 10
	je .L16f3d0
	vaesenc xmm1, xmm3, xmm4
	vaesenc xmm2, xmm2, xmm4
	vaesenc xmm3, xmm1, xmm5
	vaesenc xmm2, xmm2, xmm5
	cmp eax, 12
	jne .L16f4c0
	vmovdqa xmm1, xmmword ptr [rsp - 128]
	vaesenclast xmm3, xmm3, xmm1
	vaesenclast xmm2, xmm2, xmm1
	jmp .L16f3da
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L16f4c0:
	vmovdqa xmm15, xmm14
	vmovdqa xmm14, xmm13
	vmovdqa xmm13, xmm12
	vmovdqa xmm12, xmm11
	vmovdqa xmm11, xmm10
	vmovdqa xmm10, xmm9
	vmovdqa xmm9, xmm8
	vmovdqa xmm8, xmm7
	vmovdqa xmm7, xmm6
	vmovdqa xmm6, xmm4
	vmovdqa xmm4, xmm5
	vmovdqa xmm5, xmmword ptr [rsp - 128]
	vaesenc xmm1, xmm3, xmm5
	vmovdqa xmm3, xmmword ptr [rsp - 96]
	vaesenc xmm2, xmm2, xmm5
	vmovdqa xmm5, xmmword ptr [rsp - 112]
	vaesenc xmm2, xmm2, xmm3
	vaesenc xmm1, xmm1, xmm3
	vaesenclast xmm3, xmm1, xmm5
	vaesenclast xmm2, xmm2, xmm5
	vmovdqa xmm5, xmm4
	vmovdqa xmm4, xmm6
	vmovdqa xmm6, xmm7
	vmovdqa xmm7, xmm8
	vmovdqa xmm8, xmm9
	vmovdqa xmm9, xmm10
	vmovdqa xmm10, xmm11
	vmovdqa xmm11, xmm12
	vmovdqa xmm12, xmm13
	vmovdqa xmm13, xmm14
	vmovdqa xmm14, xmm15
	vmovdqa xmm15, xmmword ptr [rsp - 64]
	jmp .L16f3da
.L16f561:
	vpxor xmm1, xmm3, xmm6
	vaesenc xmm1, xmm1, xmm7
	vaesenc xmm1, xmm1, xmm8
	vaesenc xmm1, xmm1, xmm9
	vaesenc xmm1, xmm1, xmm10
	vaesenc xmm1, xmm1, xmm11
	vaesenc xmm1, xmm1, xmm12
	vaesenc xmm1, xmm1, xmm13
	vaesenc xmm1, xmm1, xmm14
	vaesenc xmm2, xmm1, xmm15
	cmp eax, 10
	jne .L16f59e
	vaesenclast xmm2, xmm2, xmm4
	jmp .L16f5cb
.L16f59e:
	vaesenc xmm1, xmm2, xmm4
	vaesenc xmm2, xmm1, xmm5
	cmp eax, 12
	jne .L16f5b6
	vaesenclast xmm2, xmm2, xmmword ptr [rsp - 128]
	jmp .L16f5cb
.L16f5b6:
	vaesenc xmm1, xmm2, xmmword ptr [rsp - 128]
	vaesenc xmm1, xmm1, xmmword ptr [rsp - 96]
	vaesenclast xmm2, xmm1, xmmword ptr [rsp - 112]
.L16f5cb:
	vpshufb xmm0, xmm0, xmmword ptr [rip + block_ab8d60]
	vmovdqu xmmword ptr [rsi], xmm0
	vmovdqu xmmword ptr [rdx], xmm2
	add rsp, 200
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
	.size br_aes_x86ni_ctrcbc_encrypt, . - br_aes_x86ni_ctrcbc_encrypt
.endif

// Updates the CBC-MAC and decrypts with AES-NI.
.ifndef FROM_C_br_aes_x86ni_ctrcbc_decrypt
	.section .text.br_aes_x86ni_ctrcbc_decrypt,"ax",@progbits
	.globl br_aes_x86ni_ctrcbc_decrypt
	.type br_aes_x86ni_ctrcbc_decrypt,@function
br_aes_x86ni_ctrcbc_decrypt:
	sub rsp, 184
	mov eax, dword ptr [rdi + 248]
	lea r9d, [rax + 1]
	cmp r9d, 1
	mov r9d, eax
	adc r9d, 1
	xor r10d, r10d
	shl r9, 4
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L16f620:
	mov r11d, r10d
	and r11d, -16
	vmovups xmm0, xmmword ptr [rdi + r11 + 8]
	vmovaps xmmword ptr [rsp + r10 - 64], xmm0
	add r10, 16
	cmp r9, r10
	jne .L16f620
	vmovdqu xmm0, xmmword ptr [rsi]
	vmovdqu xmm14, xmmword ptr [rdx]
	test r8, r8
	je .L16f82e
	vmovaps xmm13, xmmword ptr [rsp + 128]
	vpshufb xmm2, xmm0, xmmword ptr [rip + block_ab8d60]
	vmovdqa xmm12, xmmword ptr [rsp + 112]
	vmovdqa xmm15, xmmword ptr [rsp + 144]
	vmovdqa xmm0, xmmword ptr [rsp - 64]
	vmovdqa xmm1, xmmword ptr [rsp - 48]
	vmovdqa xmm3, xmmword ptr [rsp - 32]
	vmovdqa xmm4, xmmword ptr [rsp - 16]
	vmovdqa xmm5, xmmword ptr [rsp]
	vmovdqa xmm6, xmmword ptr [rsp + 16]
	vmovdqa xmm7, xmmword ptr [rsp + 32]
	vmovdqa xmm8, xmmword ptr [rsp + 48]
	vmovdqa xmm9, xmmword ptr [rsp + 64]
	vmovdqa xmm10, xmmword ptr [rsp + 80]
	vmovdqa xmm11, xmmword ptr [rsp + 96]
	xor edi, edi
	vmovaps xmmword ptr [rsp - 128], xmm13
	vmovdqa xmm13, xmmword ptr [rsp + 160]
	vmovdqa xmmword ptr [rsp - 112], xmm12
	vmovdqa xmmword ptr [rsp - 80], xmm15
	vmovdqa xmmword ptr [rsp - 96], xmm13
	jmp .L16f743
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L16f6e0:
	vmovdqa xmm13, xmmword ptr [rsp - 112]
	vaesenc xmm12, xmm12, xmm11
	vaesenc xmm14, xmm14, xmm11
	vaesenc xmm12, xmm12, xmm13
	vaesenc xmm14, xmm14, xmm13
	vmovdqa xmm13, xmmword ptr [rsp - 128]
.L16f700:
	vaesenclast xmm12, xmm12, xmm13
	vaesenclast xmm14, xmm14, xmm13
.L16f70a:
	vpaddq xmm2, xmm2, xmmword ptr [rip + block_ab7ce0]
	vpxor xmm12, xmm12, xmm15
	vmovdqu xmmword ptr [rcx + rdi], xmm12
	vpxor xmm12, xmm12, xmm12
	add rdi, 16
	vpcmpeqq xmm12, xmm2, xmm12
	vpsrlq xmm12, xmm12, 63
	vpslldq xmm12, xmm12, 8
	vpaddq xmm2, xmm12, xmm2
	cmp r8, rdi
	je .L16f825
.L16f743:
	vmovdqu xmm15, xmmword ptr [rcx + rdi]
	vpshufb xmm12, xmm2, xmmword ptr [rip + block_ab8d60]
	vpxor xmm14, xmm15, xmm14
	vpxor xmm12, xmm12, xmm0
	vpxor xmm14, xmm14, xmm0
	vaesenc xmm12, xmm12, xmm1
	vaesenc xmm14, xmm14, xmm1
	vaesenc xmm12, xmm12, xmm3
	vaesenc xmm14, xmm14, xmm3
	vaesenc xmm12, xmm12, xmm4
	vaesenc xmm14, xmm14, xmm4
	vaesenc xmm12, xmm12, xmm5
	vaesenc xmm14, xmm14, xmm5
	vaesenc xmm12, xmm12, xmm6
	vaesenc xmm14, xmm14, xmm6
	vaesenc xmm12, xmm12, xmm7
	vaesenc xmm14, xmm14, xmm7
	vaesenc xmm12, xmm12, xmm8
	vaesenc xmm14, xmm14, xmm8
	vaesenc xmm12, xmm12, xmm9
	vaesenc xmm14, xmm14, xmm9
	vaesenc xmm12, xmm12, xmm10
	vaesenc xmm14, xmm14, xmm10
	cmp eax, 12
	je .L16f6e0
	cmp eax, 10
	jne .L16f7e0
	vaesenclast xmm12, xmm12, xmm11
	vaesenclast xmm14, xmm14, xmm11
	jmp .L16f70a
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L16f7e0:
	vmovdqa xmm13, xmmword ptr [rsp - 112]
	vaesenc xmm12, xmm12, xmm11
	vaesenc xmm14, xmm14, xmm11
	vaesenc xmm12, xmm12, xmm13
	vaesenc xmm14, xmm14, xmm13
	vmovdqa xmm13, xmmword ptr [rsp - 128]
	vaesenc xmm12, xmm12, xmm13
	vaesenc xmm14, xmm14, xmm13
	vmovdqa xmm13, xmmword ptr [rsp - 80]
	vaesenc xmm12, xmm12, xmm13
	vaesenc xmm14, xmm14, xmm13
	vmovdqa xmm13, xmmword ptr [rsp - 96]
	jmp .L16f700
.L16f825:
	vpshufb xmm0, xmm2, xmmword ptr [rip + block_ab8d60]
.L16f82e:
	vmovdqu xmmword ptr [rsi], xmm0
	vmovdqu xmmword ptr [rdx], xmm14
	add rsp, 184
	ret
	int3
	int3
	.size br_aes_x86ni_ctrcbc_decrypt, . - br_aes_x86ni_ctrcbc_decrypt
.endif

// Portable ChaCha20.
.ifndef FROM_C_br_chacha20_ct_run
	.section .text.br_chacha20_ct_run,"ax",@progbits
	.globl br_chacha20_ct_run
	.type br_chacha20_ct_run,@function
br_chacha20_ct_run:
	mov eax, edx
	test r8, r8
	je .L16fc83
	push rbp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	vmovdqu xmm0, xmmword ptr [rdi]
	vmovdqa xmm1, xmmword ptr [rip + online_crypto_block_ab67d0]
	mov ebx, dword ptr [rdi + 20]
	mov r11d, dword ptr [rdi + 16]
	mov r10d, dword ptr [rsi]
	mov edx, dword ptr [rdi + 28]
	mov r9d, dword ptr [rdi + 24]
	mov edi, dword ptr [rsi + 4]
	mov esi, dword ptr [rsi + 8]
	mov dword ptr [rsp - 88], edx
	mov dword ptr [rsp - 92], r9d
	mov dword ptr [rsp - 96], edi
	mov dword ptr [rsp - 100], esi
	mov dword ptr [rsp - 60], ebx
	mov dword ptr [rsp - 64], r11d
	mov dword ptr [rsp - 68], r10d
	vmovd dword ptr [rsp - 72], xmm0
	vpextrd dword ptr [rsp - 76], xmm0, 1
	vpextrd dword ptr [rsp - 80], xmm0, 2
	vpextrd dword ptr [rsp - 84], xmm0, 3
	jmp .L16f8ce
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L16f8c0:
	add rcx, rsi
	inc eax
	sub r8, rsi
	je .L16fc75
.L16f8ce:
	mov qword ptr [rsp - 48], rcx
	mov ecx, dword ptr [rsp - 76]
	mov esi, r10d
	mov r10d, dword ptr [rsp - 100]
	mov qword ptr [rsp - 40], r8
	mov r13d, r11d
	mov r12d, dword ptr [rsp - 72]
	mov r11d, dword ptr [rsp - 80]
	mov r8d, dword ptr [rsp - 96]
	mov edi, dword ptr [rsp - 92]
	mov r14d, 1797285236
	mov r15d, 2036477234
	mov r9d, 857760878
	mov ebp, 1634760805
	mov edx, ebx
	mov dword ptr [rsp - 52], 10
	mov dword ptr [rsp - 56], eax
	mov dword ptr [rsp - 124], eax
	mov dword ptr [rsp - 112], ecx
	mov dword ptr [rsp - 120], r10d
	mov ecx, dword ptr [rsp - 84]
	mov r10d, dword ptr [rsp - 88]
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L16f940:
	mov ebx, dword ptr [rsp - 112]
	mov eax, r11d
	mov dword ptr [rsp - 116], r11d
	mov r11d, dword ptr [rsp - 124]
	add ebp, r12d
	add r14d, ecx
	add r15d, eax
	mov eax, dword ptr [rsp - 120]
	xor r8d, r15d
	rorx r8d, r8d, 16
	add r9d, ebx
	xor r11d, ebp
	add edi, r8d
	xor esi, r9d
	rorx r11d, r11d, 16
	xor eax, r14d
	rorx esi, esi, 16
	add r13d, r11d
	rorx eax, eax, 16
	mov dword ptr [rsp - 124], r11d
	add edx, esi
	mov dword ptr [rsp - 108], esi
	mov esi, dword ptr [rsp - 116]
	xor r12d, r13d
	add r10d, eax
	mov dword ptr [rsp - 104], eax
	xor ebx, edx
	rorx eax, r12d, 20
	xor ecx, r10d
	rorx r11d, ebx, 20
	mov dword ptr [rsp - 116], eax
	add ebp, eax
	mov eax, dword ptr [rsp - 104]
	rorx ecx, ecx, 20
	mov ebx, dword ptr [rsp - 108]
	add r9d, r11d
	mov dword ptr [rsp - 120], r11d
	mov r11d, dword ptr [rsp - 124]
	add r14d, ecx
	xor esi, edi
	rorx esi, esi, 20
	add r15d, esi
	xor eax, r14d
	xor ebx, r9d
	xor r8d, r15d
	xor r11d, ebp
	rorx ebx, ebx, 24
	rorx r12d, r11d, 24
	rorx r11d, eax, 24
	rorx r8d, r8d, 24
	mov dword ptr [rsp - 124], ebx
	mov eax, dword ptr [rsp - 120]
	add edx, ebx
	mov ebx, dword ptr [rsp - 116]
	add r10d, r11d
	add edi, r8d
	add r13d, r12d
	mov dword ptr [rsp - 112], r12d
	xor ecx, r10d
	xor esi, edi
	rorx r12d, ecx, 25
	rorx ecx, esi, 25
	mov dword ptr [rsp - 116], ecx
	add r9d, ecx
	mov ecx, dword ptr [rsp - 124]
	xor eax, edx
	add r15d, r12d
	xor ebx, r13d
	rorx eax, eax, 25
	rorx ebx, ebx, 25
	mov dword ptr [rsp - 120], eax
	add ebp, eax
	mov eax, dword ptr [rsp - 112]
	add r14d, ebx
	xor r11d, ebp
	xor r8d, r14d
	vmovd xmm3, ebp
	xor ecx, r15d
	rorx esi, r8d, 16
	rorx r11d, r11d, 16
	rorx ecx, ecx, 16
	add edx, esi
	mov dword ptr [rsp - 104], esi
	add edi, r11d
	mov esi, dword ptr [rsp - 116]
	add r13d, ecx
	mov dword ptr [rsp - 108], ecx
	mov ecx, dword ptr [rsp - 120]
	xor eax, r9d
	xor ebx, edx
	vpinsrd xmm3, xmm3, r9d, 1
	rorx r8d, eax, 16
	xor r12d, r13d
	vpinsrd xmm3, xmm3, r15d, 2
	rorx ebx, ebx, 20
	add r10d, r8d
	rorx eax, r12d, 20
	vpinsrd xmm3, xmm3, r14d, 3
	xor esi, r10d
	xor ecx, edi
	rorx esi, esi, 20
	rorx ecx, ecx, 20
	vmovd xmm2, ecx
	vpinsrd xmm2, xmm2, esi, 1
	vpinsrd xmm2, xmm2, eax, 2
	vpinsrd xmm2, xmm2, ebx, 3
	vpaddd xmm2, xmm2, xmm3
	vmovd ebp, xmm2
	vpextrd r15d, xmm2, 2
	vpextrd r14d, xmm2, 3
	xor r11d, ebp
	rorx r9d, r11d, 24
	add edi, r9d
	mov dword ptr [rsp - 120], r9d
	vpextrd r9d, xmm2, 1
	xor ecx, edi
	rorx ecx, ecx, 25
	xor r8d, r9d
	mov dword ptr [rsp - 112], ecx
	rorx ecx, r8d, 24
	mov r8d, dword ptr [rsp - 104]
	add r10d, ecx
	mov dword ptr [rsp - 124], ecx
	mov ecx, dword ptr [rsp - 108]
	xor esi, r10d
	rorx r11d, esi, 25
	xor r8d, r14d
	xor ecx, r15d
	rorx r8d, r8d, 24
	rorx esi, ecx, 24
	add edx, r8d
	add r13d, esi
	xor ebx, edx
	xor eax, r13d
	dec dword ptr [rsp - 52]
	rorx r12d, ebx, 25
	rorx ecx, eax, 25
	jne .L16f940
	vmovd xmm3, r12d
	vpinsrd xmm3, xmm3, dword ptr [rsp - 112], 1
	mov ebx, dword ptr [rsp - 60]
	add edi, dword ptr [rsp - 92]
	add r10d, dword ptr [rsp - 88]
	vinserti128 ymm2, ymm2, xmm0, 1
	mov eax, dword ptr [rsp - 56]
	add r8d, dword ptr [rsp - 96]
	add edx, ebx
	vpinsrd xmm3, xmm3, r11d, 2
	mov r11d, dword ptr [rsp - 64]
	vpinsrd xmm3, xmm3, ecx, 3
	mov ecx, dword ptr [rsp - 124]
	vinserti128 ymm3, ymm1, xmm3, 1
	vpaddd ymm2, ymm2, ymm3
	add r13d, r11d
	vmovdqu ymmword ptr [rsp - 32], ymm2
	mov dword ptr [rsp], r13d
	mov dword ptr [rsp + 4], edx
	mov dword ptr [rsp + 8], edi
	mov dword ptr [rsp + 12], r10d
	mov r10d, dword ptr [rsp - 68]
	add ecx, eax
	mov dword ptr [rsp + 16], ecx
	mov ecx, dword ptr [rsp - 120]
	add ecx, dword ptr [rsp - 100]
	add esi, r10d
	mov dword ptr [rsp + 20], esi
	mov dword ptr [rsp + 24], r8d
	mov r8, qword ptr [rsp - 40]
	mov esi, 64
	mov dword ptr [rsp + 28], ecx
	cmp r8, 64
	cmovb rsi, r8
	cmp r8, 32
	jae .L16fc30
	mov rcx, qword ptr [rsp - 48]
	xor edi, edi
	jmp .L16fc60
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L16fc30:
	mov rcx, qword ptr [rsp - 48]
	mov edi, esi
	xor edx, edx
	and edi, 96
	.byte 0x0f,0x1f,0x40,0x00
.L16fc40:
	vmovdqu ymm2, ymmword ptr [rcx + rdx]
	vpxor ymm2, ymm2, ymmword ptr [rsp + rdx - 32]
	vmovdqu ymmword ptr [rcx + rdx], ymm2
	add rdx, 32
	cmp rdi, rdx
	jne .L16fc40
	jmp .L16fc6b
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L16fc60:
	movzx edx, byte ptr [rsp + rdi - 32]
	xor byte ptr [rcx + rdi], dl
	inc rdi
.L16fc6b:
	cmp rsi, rdi
	jne .L16fc60
	jmp .L16f8c0
.L16fc75:
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
.L16fc83:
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
	.size br_chacha20_ct_run, . - br_chacha20_ct_run
.endif

// Returns the SSE2 ChaCha20 function.
.ifndef FROM_C_br_chacha20_sse2_get
	.section .text.br_chacha20_sse2_get,"ax",@progbits
	.globl br_chacha20_sse2_get
	.type br_chacha20_sse2_get,@function
br_chacha20_sse2_get:
	lea rax, [rip + br_chacha20_sse2_run]
	ret
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size br_chacha20_sse2_get, . - br_chacha20_sse2_get
.endif

// ChaCha20 using SSE2.
.ifndef FROM_C_br_chacha20_sse2_run
	.section .text.br_chacha20_sse2_run,"ax",@progbits
	.globl br_chacha20_sse2_run
	.type br_chacha20_sse2_run,@function
br_chacha20_sse2_run:
	vmovq xmm0, qword ptr [rsi]
	vpshufd xmm0, xmm0, 80
	vpinsrd xmm0, xmm0, edx, 0
	vpinsrd xmm0, xmm0, dword ptr [rsi + 8], 3
	test r8, r8
	je .L16fea4
	vmovdqu xmm1, xmmword ptr [rdi]
	vmovdqu xmm2, xmmword ptr [rdi + 16]
	vmovdqa xmm3, xmmword ptr [rip + online_crypto_block_ab67d0]
	vmovdqa xmm4, xmmword ptr [rip + online_crypto_block_ab8bb0]
	vmovdqa xmm5, xmmword ptr [rip + online_crypto_block_ab7700]
	vmovdqa xmm6, xmmword ptr [rip + online_crypto_block_ab7520]
	vmovdqa xmm7, xmmword ptr [rip + online_crypto_block_ab67d0]
	vmovd xmm8, dword ptr [rip + int_aedf08]
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L16fd00:
	mov eax, 10
	vmovdqa xmm9, xmm3
	vmovdqa xmm12, xmm0
	vmovdqa xmm10, xmm2
	vmovdqa xmm11, xmm1
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L16fd20:
	vpaddd xmm9, xmm9, xmm11
	dec eax
	vpxor xmm12, xmm9, xmm12
	vpshufb xmm12, xmm12, xmm4
	vpaddd xmm10, xmm12, xmm10
	vpshufb xmm12, xmm12, xmm5
	vpxor xmm11, xmm10, xmm11
	vpsrld xmm13, xmm11, 20
	vpslld xmm11, xmm11, 12
	vpor xmm11, xmm11, xmm13
	vpaddd xmm9, xmm11, xmm9
	vpshufb xmm13, xmm9, xmm5
	vpxor xmm12, xmm13, xmm12
	vpaddd xmm10, xmm12, xmm10
	vpshufb xmm12, xmm12, xmm6
	vpxor xmm11, xmm10, xmm11
	vpshufd xmm10, xmm10, 78
	vpsrld xmm13, xmm11, 25
	vpslld xmm11, xmm11, 7
	vpor xmm11, xmm11, xmm13
	vpshufd xmm11, xmm11, 57
	vpaddd xmm9, xmm11, xmm9
	vpshufb xmm13, xmm9, xmm4
	vpxor xmm12, xmm13, xmm12
	vpaddd xmm10, xmm12, xmm10
	vpshufb xmm12, xmm12, xmm5
	vpxor xmm11, xmm10, xmm11
	vpsrld xmm13, xmm11, 20
	vpslld xmm11, xmm11, 12
	vpor xmm11, xmm11, xmm13
	vpaddd xmm9, xmm11, xmm9
	vpshufb xmm13, xmm9, xmm5
	vpxor xmm12, xmm13, xmm12
	vpaddd xmm10, xmm12, xmm10
	vpshufd xmm12, xmm12, 57
	vpxor xmm11, xmm10, xmm11
	vpshufd xmm10, xmm10, 78
	vpsrld xmm13, xmm11, 25
	vpslld xmm11, xmm11, 7
	vpor xmm11, xmm11, xmm13
	vpshufd xmm11, xmm11, 147
	jne .L16fd20
	vpaddd xmm13, xmm9, xmm7
	vpaddd xmm9, xmm12, xmm0
	vpaddd xmm11, xmm11, xmm1
	vpaddd xmm10, xmm10, xmm2
	vpaddd xmm0, xmm8, xmm0
	cmp r8, 63
	jbe .L16fe4d
	vpxor xmm12, xmm13, xmmword ptr [rcx]
	vpxor xmm11, xmm11, xmmword ptr [rcx + 16]
	vpxor xmm10, xmm10, xmmword ptr [rcx + 32]
	vpxor xmm9, xmm9, xmmword ptr [rcx + 48]
	vmovdqu xmmword ptr [rcx], xmm12
	vmovdqu xmmword ptr [rcx + 16], xmm11
	vmovdqu xmmword ptr [rcx + 32], xmm10
	vmovdqu xmmword ptr [rcx + 48], xmm9
	add rcx, 64
	add r8, -64
	jne .L16fd00
	jmp .L16fea4
.L16fe4d:
	vmovdqa xmmword ptr [rsp - 72], xmm13
	vmovdqa xmmword ptr [rsp - 56], xmm11
	vmovdqa xmmword ptr [rsp - 40], xmm10
	vmovdqa xmmword ptr [rsp - 24], xmm9
	cmp r8, 8
	jae .L16fe6f
	xor eax, eax
	jmp .L16fe97
.L16fe6f:
	mov eax, r8d
	xor edx, edx
	and eax, 56
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L16fe80:
	mov rsi, qword ptr [rsp + rdx - 72]
	xor qword ptr [rcx + rdx], rsi
	add rdx, 8
	cmp rax, rdx
	jne .L16fe80
.L16fe92:
	cmp r8, rax
	je .L16fea4
.L16fe97:
	movzx edx, byte ptr [rsp + rax - 72]
	xor byte ptr [rcx + rax], dl
	inc rax
	jmp .L16fe92
.L16fea4:
	vmovd eax, xmm0
	ret
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size br_chacha20_sse2_run, . - br_chacha20_sse2_run
.endif

// Sets up DES CBC decryption.
.ifndef FROM_C_br_des_ct_cbcdec_init
	.section .text.br_des_ct_cbcdec_init,"ax",@progbits
	.globl br_des_ct_cbcdec_init
	.type br_des_ct_cbcdec_init,@function
br_des_ct_cbcdec_init:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	lea rax, [rip + online_crypto_data_a3afe8]
	lea r14, [rdi + 8]
	mov rbx, rdi
	mov r15, rdx
	mov qword ptr [rdi], rax
	mov rdi, r14
	.byte 0x67,0xe8,0x49,0x01,0x00,0x00
	mov dword ptr [rbx + 392], eax
	cmp r15, 8
	jne .L16fef6
	mov rdi, r14
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	jmp library_170f50
	nop
.L16fef6:
	lea rax, [rbx + 388]
	mov rcx, -2
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L16ff10:
	mov edx, dword ptr [rbx + 4*rcx + 16]
	mov esi, dword ptr [rax - 4]
	mov dword ptr [rbx + 4*rcx + 16], esi
	mov dword ptr [rax - 4], edx
	mov edx, dword ptr [rbx + 4*rcx + 20]
	mov esi, dword ptr [rax]
	mov dword ptr [rbx + 4*rcx + 20], esi
	mov dword ptr [rax], edx
	add rcx, 2
	add rax, -8
	cmp rcx, 46
	jb .L16ff10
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
	int3
	int3
	.size br_des_ct_cbcdec_init, . - br_des_ct_cbcdec_init
.endif
