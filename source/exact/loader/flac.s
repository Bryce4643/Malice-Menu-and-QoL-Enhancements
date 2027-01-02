// The exact code of loader/flac.c, function by function. Assembled, it is byte for byte what the original has.
	.include "loader/names.inc"
	.intel_syntax noprefix

// Seeks a FLAC stream to a sample.
.ifndef FROM_C_drflac_seek_to_pcm_frame
	.section .text.drflac_seek_to_pcm_frame,"ax",@progbits
	.globl drflac_seek_to_pcm_frame
	.type drflac_seek_to_pcm_frame,@function
drflac_seek_to_pcm_frame:
.L1184e0:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	test rdi, rdi
	je .L118f96
	mov r8, qword ptr [rdi + 232]
	mov r12, rsi
	mov rbx, rdi
	mov r15d, 1
	cmp r8, rsi
	je .L118f99
	test r12, r12
	je .L1185b1
	mov rax, qword ptr [rbx + 56]
	movzx edx, word ptr [rbx + 88]
	cmp r12, rax
	mov r13, rax
	cmovb r13, r12
	test rax, rax
	cmovne r12, r13
	cmp dx, word ptr [rbx + 288]
	ja .L11870c
	mov ecx, dword ptr [rbx + 96]
	cmp edx, ecx
	jb .L11870c
	movsx rsi, byte ptr [rbx + 90]
	cmp rsi, 11
	jge inside_1193d9
	lea rdi, [rip + data_3483a9a]
	movzx esi, byte ptr [rsi + rdi]
	cmp sil, byte ptr [rbx + 52]
	jne .L11870c
	movzx edi, sil
	cmp sil, 2
	mov esi, 1
	cmovae esi, edi
	cmp byte ptr [rbx + 53], 32
	movzx esi, sil
	jne .L1186be
	shl esi, 4
	xor edi, edi
.L118597:
	cmp qword ptr [rbx + rdi + 112], 0
	je .L11870c
	add rdi, 16
	cmp rsi, rdi
	jne .L118597
	jmp .L1186d4
.L1185b1:
	mov qword ptr [rbx + 232], 0
	xor r15d, r15d
	mov r14, qword ptr [rbx + 240]
	mov rax, qword ptr [rbx + 328]
	mov rdi, qword ptr [rbx + 344]
	test r14, -2147483648
	je .L118630
	mov esi, 2147483647
	xor edx, edx
	call rax
	test eax, eax
	je .L118688
	add r14, -2147483647
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L118600:
	mov rax, qword ptr [rbx + 328]
	mov rdi, qword ptr [rbx + 344]
	test r14, -2147483648
	je .L118637
	mov esi, 2147483647
	mov edx, 1
	call rax
	add r14, -2147483647
	test eax, eax
	jne .L118600
	jmp .L118688
.L118630:
	mov esi, r14d
	xor edx, edx
	jmp .L11863f
.L118637:
	mov esi, r14d
	mov edx, 1
.L11863f:
	call rax
	test eax, eax
	je .L118688
	movabs rax, 274877907456
	mov r15d, 1
	vxorps xmm0, xmm0, xmm0
	mov qword ptr [rbx + 368], rax
	mov qword ptr [rbx + 4472], 0
	mov qword ptr [rbx + 4488], 0
	mov dword ptr [rbx + 4496], 0
	vmovups xmmword ptr [rbx + 352], xmm0
.L118688:
	vxorps xmm0, xmm0, xmm0
	mov qword ptr [rbx + 232], 0
	vmovups ymmword ptr [rbx + 200], ymm0
	vmovups ymmword ptr [rbx + 168], ymm0
	vmovups ymmword ptr [rbx + 136], ymm0
	vmovups ymmword ptr [rbx + 104], ymm0
	vmovups ymmword ptr [rbx + 72], ymm0
	jmp .L118f99
.L1186be:
	shl esi, 4
	xor edi, edi
.L1186c3:
	cmp qword ptr [rbx + rdi + 112], 0
	je .L11870c
	add rdi, 16
	cmp rsi, rdi
	jne .L1186c3
.L1186d4:
	mov rsi, r12
	sub rsi, r8
	jbe .L1186e8
	cmp rsi, rcx
	jae .L11870c
	sub ecx, esi
	mov dword ptr [rbx + 96], ecx
	jmp .L1186fa
.L1186e8:
	mov rsi, r8
	sub edx, ecx
	sub rsi, r12
	cmp rsi, rdx
	jae .L11870c
	add esi, ecx
	mov dword ptr [rbx + 96], esi
.L1186fa:
	mov qword ptr [rbx + 232], r12
	mov r15d, 1
	jmp .L118f99
.L11870c:
	test byte ptr [rbx + 312], 1
	mov qword ptr [rbp - 72], r8
	jne .L1187ae
	mov rcx, qword ptr [rbx + 296]
	test rcx, rcx
	je .L1187ae
	mov edi, dword ptr [rbx + 68]
	test rdi, rdi
	je .L1187ae
	mov r8, qword ptr [rcx]
	cmp r8, r12
	ja .L1187ae
	lea edx, [rdi - 1]
	xor esi, esi
	cmp r8, r12
	jae .L11876f
	shl rdi, 3
	mov esi, 4294967295
	mov r8d, 24
	lea rdi, [rdi + 2*rdi]
.L11875a:
	cmp rdi, r8
	je .L11876d
	inc esi
	cmp qword ptr [rcx + r8], r12
	lea r8, [r8 + 24]
	jb .L11875a
	jmp .L11876f
.L11876d:
	mov esi, edx
.L11876f:
	mov edi, esi
	lea r14, [rdi + 2*rdi]
	movzx esi, word ptr [rcx + 8*r14 + 16]
	test si, si
	je .L1187ae
	cmp si, word ptr [rbx + 54]
	ja .L1187ae
	lea rsi, [rcx + 8*r14]
	test rax, rax
	je .L118794
	cmp qword ptr [rsi], rax
	ja .L1187ae
.L118794:
	mov r10, qword ptr [rsi + 8]
	mov rsi, qword ptr [rbx + 240]
	mov r8, rsi
	not r8
	cmp r10, r8
	jbe .L118fcb
	.globl inside_1187ae
inside_1187ae:
.L1187ae:
	test byte ptr [rbx + 312], 2
	jne .L1189c0
	cmp qword ptr [rbx + 56], 0
	je .L1189c0
	movzx eax, word ptr [rbx + 54]
	mov r14, qword ptr [rbx + 240]
	mov rdi, qword ptr [rbx + 344]
	mov r13d, 4096
	lea ecx, [rax + rax]
	test eax, eax
	mov rax, qword ptr [rbx + 328]
	cmovne r13, rcx
	test r14, -2147483648
	je .L118853
	mov esi, 2147483647
	xor edx, edx
	vzeroupper
	call rax
	test eax, eax
	je .L11898f
	add r14, -2147483647
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L118820:
	mov rax, qword ptr [rbx + 328]
	mov rdi, qword ptr [rbx + 344]
	test r14, -2147483648
	je .L11885a
	mov esi, 2147483647
	mov edx, 1
	call rax
	add r14, -2147483647
	test eax, eax
	jne .L118820
	jmp .L11898f
.L118853:
	mov esi, r14d
	xor edx, edx
	jmp .L118862
.L11885a:
	mov esi, r14d
	mov edx, 1
.L118862:
	vzeroupper
	call rax
	test eax, eax
	je .L11898f
	movabs rax, 274877907456
	vxorps xmm0, xmm0, xmm0
	mov qword ptr [rbx + 368], rax
	mov qword ptr [rbx + 4472], 0
	mov qword ptr [rbx + 4488], 0
	mov dword ptr [rbx + 4496], 0
	vmovups xmmword ptr [rbx + 352], xmm0
	vxorps xmm0, xmm0, xmm0
	mov qword ptr [rbx + 232], 0
	vmovups ymmword ptr [rbx + 72], ymm0
	vmovups ymmword ptr [rbx + 104], ymm0
	vmovups ymmword ptr [rbx + 136], ymm0
	vmovups ymmword ptr [rbx + 168], ymm0
	vmovups ymmword ptr [rbx + 200], ymm0
	cmp r12, r13
	jae .L118a7e
	lea r14, [rbx + 320]
	lea r13, [rbx + 104]
	xor edx, edx
	mov rsi, r12
.L1188f6:
	mov eax, dword ptr [rbx + 96]
	test rax, rax
	je .L118921
	mov rcx, rsi
	sub rcx, rax
	jb .L119127
	add rdx, rax
	mov rsi, rcx
	mov dword ptr [rbx + 96], 0
	test rcx, rcx
	jne .L1188f6
	jmp .L118fb2
.L118921:
	mov qword ptr [rbp - 56], rsi
	mov qword ptr [rbp - 48], rdx
.L118929:
	movzx esi, byte ptr [rbx + 53]
	mov rdi, r14
	lea rdx, [rbx + 72]
	vzeroupper
	call drflac__read_next_flac_frame_header
	test eax, eax
	je .L118e27
	mov rdi, rbx
	call drflac__decode_flac_frame
	test eax, eax
	je .L118976
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [r13 + 96], ymm0
	vmovups ymmword ptr [r13 + 64], ymm0
	vmovups ymmword ptr [r13 + 32], ymm0
	vmovups ymmword ptr [r13], ymm0
	cmp eax, -100
	je .L118929
	jmp .L118fae
.L118976:
	mov rsi, qword ptr [rbp - 56]
	mov rdx, qword ptr [rbp - 48]
	mov rcx, rsi
	test rcx, rcx
	jne .L1188f6
	jmp .L118fb2
.L11898f:
	vxorps xmm0, xmm0, xmm0
	mov qword ptr [rbx + 232], 0
	vmovups ymmword ptr [rbx + 200], ymm0
	vmovups ymmword ptr [rbx + 168], ymm0
	vmovups ymmword ptr [rbx + 136], ymm0
	vmovups ymmword ptr [rbx + 104], ymm0
	vmovups ymmword ptr [rbx + 72], ymm0
.L1189c0:
	test byte ptr [rbx + 312], 4
	jne .L118e7f
	mov r13, qword ptr [rbx + 232]
	cmp r12, r13
	jae .L118a57
	mov r14, qword ptr [rbx + 240]
	mov rax, qword ptr [rbx + 328]
	mov rdi, qword ptr [rbx + 344]
	test r14, -2147483648
	je .L118a63
	mov esi, 2147483647
	xor edx, edx
	vzeroupper
	call rax
	test eax, eax
	je .L118b65
	add r14, -2147483647
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L118a20:
	mov rax, qword ptr [rbx + 328]
	mov rdi, qword ptr [rbx + 344]
	test r14, -2147483648
	je .L118ae0
	mov esi, 2147483647
	mov edx, 1
	call rax
	add r14, -2147483647
	test eax, eax
	jne .L118a20
	jmp .L118b65
.L118a57:
	test r13, r13
	je .L118a6a
	xor eax, eax
	jmp .L118bbf
.L118a63:
	mov esi, r14d
	xor edx, edx
	jmp .L118ae8
.L118a6a:
	cmp dword ptr [rbx + 96], 0
	je .L118b9b
	xor r13d, r13d
	xor eax, eax
	jmp .L118bbf
.L118a7e:
	movzx eax, byte ptr [rbx + 52]
	imul rax, qword ptr [rbx + 56]
	movzx ecx, byte ptr [rbx + 53]
	mov rdx, qword ptr [rbx + 240]
	mov rdi, rbx
	imul rcx, rax
	vcvtsi2ss xmm0, xmm15, rcx
	vmulss xmm0, xmm0, dword ptr [rip + flac_int_aee060]
	vcvttss2si rax, xmm0
	vsubss xmm0, xmm0, dword ptr [rip + flac_int_aedde8]
	mov rsi, rax
	sar rsi, 63
	vcvttss2si rcx, xmm0
	and rcx, rsi
	mov rsi, r12
	or rcx, rax
	add rcx, rdx
	vzeroupper
	call drflac__seek_to_pcm_frame__binary_search
	test eax, eax
	jne .L118fc2
	jmp .L1189c0
.L118ae0:
	mov esi, r14d
	mov edx, 1
.L118ae8:
	vzeroupper
	call rax
	test eax, eax
	je .L118b65
	movabs rax, 274877907456
	vxorps xmm0, xmm0, xmm0
	lea rdx, [rbx + 72]
	mov qword ptr [rbx + 368], rax
	mov qword ptr [rbx + 4472], 0
	mov qword ptr [rbx + 4488], 0
	mov dword ptr [rbx + 4496], 0
	vmovups xmmword ptr [rbx + 352], xmm0
	vxorps xmm0, xmm0, xmm0
	mov qword ptr [rbx + 232], 0
	vmovups ymmword ptr [rbx + 72], ymm0
	vmovups ymmword ptr [rbx + 104], ymm0
	vmovups ymmword ptr [rbx + 136], ymm0
	vmovups ymmword ptr [rbx + 168], ymm0
	vmovups ymmword ptr [rbx + 200], ymm0
	jmp .L118b9f
.L118b65:
	vxorps xmm0, xmm0, xmm0
	mov qword ptr [rbx + 232], 0
	vmovups ymmword ptr [rbx + 200], ymm0
	vmovups ymmword ptr [rbx + 168], ymm0
	vmovups ymmword ptr [rbx + 136], ymm0
	vmovups ymmword ptr [rbx + 104], ymm0
	vmovups ymmword ptr [rbx + 72], ymm0
	jmp .L118e7f
.L118b9b:
	lea rdx, [rbx + 72]
.L118b9f:
	movzx esi, byte ptr [rbx + 53]
	lea rdi, [rbx + 320]
	vzeroupper
	call drflac__read_next_flac_frame_header
	test eax, eax
	je .L118e7f
	mov al, 1
	xor r13d, r13d
.L118bbf:
	mov rcx, qword ptr [rbx + 72]
	test rcx, rcx
	jne .L118bd3
	mov edx, dword ptr [rbx + 80]
	movzx ecx, word ptr [rbx + 54]
	imul rcx, rdx
.L118bd3:
	movzx edx, word ptr [rbx + 88]
	mov rsi, r13
	add rdx, rcx
	cmp rdx, 1
	adc rdx, -1
	sub rsi, rcx
	lea r14, [rsi + rdx + 1]
	cmp r12, r14
	jae .L118c17
	test al, al
	je .L118c40
	mov rdi, rbx
	vzeroupper
	call drflac__decode_flac_frame
	test eax, eax
	je .L118d7a
	cmp eax, -100
	je .L118d0c
	jmp .L118e7f
.L118c17:
	test al, al
	je .L118cf0
	mov rdi, rbx
.L118c22:
	vzeroupper
	call drflac__seek_to_next_flac_frame
	cmp eax, -100
	je .L118d0c
	test eax, eax
	je .L118d00
	jmp .L118e7f
.L118c40:
	mov rdx, r12
	sub rdx, r13
	je .L118e23
	lea r14, [rbx + 104]
	xor esi, esi
	mov rdi, rdx
	lea r13, [rbx + 320]
	mov qword ptr [rbp - 56], rdx
.L118c60:
	mov eax, dword ptr [rbx + 96]
	test rax, rax
	je .L118c8b
	mov rcx, rdi
	sub rcx, rax
	jb .L119134
	add rsi, rax
	mov rdi, rcx
	mov dword ptr [rbx + 96], 0
.L118c81:
	test rcx, rcx
	jne .L118c60
	jmp .L118e6f
.L118c8b:
	mov qword ptr [rbp - 64], rdi
	mov qword ptr [rbp - 48], rsi
.L118c93:
	movzx esi, byte ptr [rbx + 53]
	mov rdi, r13
	lea rdx, [rbx + 72]
	vzeroupper
	call drflac__read_next_flac_frame_header
	test eax, eax
	je .L118e4c
	mov rdi, rbx
	call drflac__decode_flac_frame
	test eax, eax
	je .L118cdf
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [r14 + 96], ymm0
	vmovups ymmword ptr [r14 + 64], ymm0
	vmovups ymmword ptr [r14 + 32], ymm0
	vmovups ymmword ptr [r14], ymm0
	cmp eax, -100
	je .L118c93
	jmp .L118e67
.L118cdf:
	mov rdi, qword ptr [rbp - 64]
	mov rdx, qword ptr [rbp - 56]
	mov rsi, qword ptr [rbp - 48]
	mov rcx, rdi
	jmp .L118c81
.L118cf0:
	mov eax, dword ptr [rbx + 96]
	mov dword ptr [rbx + 96], 0
	add r13, rax
	mov r14, r13
.L118d00:
	mov r13, r14
	cmp r14, r12
	je .L118fc2
.L118d0c:
	movzx esi, byte ptr [rbx + 53]
	lea rdi, [rbx + 320]
	lea rdx, [rbx + 72]
	vzeroupper
	call drflac__read_next_flac_frame_header
	test eax, eax
	je .L118e7f
	lea rax, [rbx + 72]
	mov rax, qword ptr [rax]
	test rax, rax
	jne .L118d42
	mov ecx, dword ptr [rbx + 80]
	movzx eax, word ptr [rbx + 54]
	imul rax, rcx
.L118d42:
	movzx ecx, word ptr [rbx + 88]
	mov rdx, r13
	mov rdi, rbx
	add rcx, rax
	cmp rcx, 1
	adc rcx, -1
	sub rdx, rax
	lea r14, [rdx + rcx + 1]
	cmp r12, r14
	jae .L118c22
	call drflac__decode_flac_frame
	cmp eax, -100
	je .L118d0c
	test eax, eax
	jne .L118e7f
.L118d7a:
	mov rdx, r12
	sub rdx, r13
	je .L118e23
	lea r14, [rbx + 104]
	xor esi, esi
	mov rdi, rdx
	lea r13, [rbx + 320]
	mov qword ptr [rbp - 56], rdx
.L118d9a:
	mov eax, dword ptr [rbx + 96]
	test rax, rax
	je .L118dc5
	mov rcx, rdi
	sub rcx, rax
	jb .L119134
	add rsi, rax
	mov rdi, rcx
	mov dword ptr [rbx + 96], 0
.L118dbb:
	test rcx, rcx
	jne .L118d9a
	jmp .L118e6f
.L118dc5:
	mov qword ptr [rbp - 64], rdi
	mov qword ptr [rbp - 48], rsi
.L118dcd:
	movzx esi, byte ptr [rbx + 53]
	mov rdi, r13
	lea rdx, [rbx + 72]
	vzeroupper
	call drflac__read_next_flac_frame_header
	test eax, eax
	je .L118e4c
	mov rdi, rbx
	call drflac__decode_flac_frame
	test eax, eax
	je .L118e12
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [r14 + 96], ymm0
	vmovups ymmword ptr [r14 + 64], ymm0
	vmovups ymmword ptr [r14 + 32], ymm0
	vmovups ymmword ptr [r14], ymm0
	cmp eax, -100
	je .L118dcd
	jmp .L118e67
.L118e12:
	mov rdi, qword ptr [rbp - 64]
	mov rdx, qword ptr [rbp - 56]
	mov rsi, qword ptr [rbp - 48]
	mov rcx, rdi
	jmp .L118dbb
.L118e23:
	xor esi, esi
	jmp .L118e6f
.L118e27:
	mov rdx, qword ptr [rbp - 48]
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [r13 + 96], ymm0
	vmovups ymmword ptr [r13 + 64], ymm0
	vmovups ymmword ptr [r13 + 32], ymm0
	vmovups ymmword ptr [r13], ymm0
	jmp .L118fb2
.L118e4c:
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [r14 + 96], ymm0
	vmovups ymmword ptr [r14 + 64], ymm0
	vmovups ymmword ptr [r14 + 32], ymm0
	vmovups ymmword ptr [r14], ymm0
.L118e67:
	mov rdx, qword ptr [rbp - 56]
	mov rsi, qword ptr [rbp - 48]
.L118e6f:
	add qword ptr [rbx + 232], rsi
	cmp rsi, rdx
	je .L118fc2
.L118e7f:
	mov r14, qword ptr [rbx + 240]
	mov rax, qword ptr [rbx + 328]
	mov rdi, qword ptr [rbx + 344]
	test r14, -2147483648
	je .L118ef0
	mov esi, 2147483647
	xor edx, edx
	vzeroupper
	call rax
	test eax, eax
	je .L118f45
	add r14, -2147483647
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L118ec0:
	mov rax, qword ptr [rbx + 328]
	mov rdi, qword ptr [rbx + 344]
	test r14, -2147483648
	je .L118ef7
	mov esi, 2147483647
	mov edx, 1
	call rax
	add r14, -2147483647
	test eax, eax
	jne .L118ec0
	jmp .L118f45
.L118ef0:
	mov esi, r14d
	xor edx, edx
	jmp .L118eff
.L118ef7:
	mov esi, r14d
	mov edx, 1
.L118eff:
	vzeroupper
	call rax
	test eax, eax
	je .L118f45
	movabs rax, 274877907456
	vxorps xmm0, xmm0, xmm0
	mov qword ptr [rbx + 368], rax
	mov qword ptr [rbx + 4472], 0
	mov qword ptr [rbx + 4488], 0
	mov dword ptr [rbx + 4496], 0
	vmovups xmmword ptr [rbx + 352], xmm0
.L118f45:
	mov rsi, qword ptr [rbp - 72]
	vxorps xmm0, xmm0, xmm0
	mov qword ptr [rbx + 232], 0
	vmovups ymmword ptr [rbx + 200], ymm0
	vmovups ymmword ptr [rbx + 168], ymm0
	vmovups ymmword ptr [rbx + 136], ymm0
	vmovups ymmword ptr [rbx + 104], ymm0
	vmovups ymmword ptr [rbx + 72], ymm0
	test rsi, rsi
	je .L118f96
	mov rdi, rbx
	vzeroupper
	call .L1184e0
	test eax, eax
	jne .L118f96
	mov rdi, rbx
	call drflac__seek_to_first_pcm_frame
.L118f96:
	xor r15d, r15d
.L118f99:
	mov eax, r15d
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
.L118fae:
	mov rdx, qword ptr [rbp - 48]
.L118fb2:
	add qword ptr [rbx + 232], rdx
	cmp rdx, r12
	jne .L1189c0
	.globl inside_118fc2
inside_118fc2:
.L118fc2:
	mov qword ptr [rbx + 232], r12
	jmp .L118f99
.L118fcb:
	test rax, rax
	je .L1190fb
	movzx r9d, byte ptr [rbx + 52]
	imul rax, r9
	movzx r9d, byte ptr [rbx + 53]
	imul r9, rax
	vcvtsi2ss xmm0, xmm15, r9
	vmulss xmm0, xmm0, dword ptr [rip + flac_int_aee060]
	vcvttss2si rax, xmm0
	vsubss xmm0, xmm0, dword ptr [rip + flac_int_aedde8]
	mov r9, rax
	sar r9, 63
	vcvttss2si r11, xmm0
	and r11, r9
	or r11, rax
	add r11, rsi
	cmp edi, edx
	jae .L119050
	inc edi
	lea rax, [rdi + 2*rdi]
	cmp qword ptr [rcx + 8*rax], -1
	je .L119050
	lea rcx, [rcx + 8*rax]
	mov rax, qword ptr [rcx + 8]
	cmp r10, rax
	jae .L1187ae
	cmp rax, r8
	ja .L1187ae
	cmp word ptr [rcx + 16], 0
	je .L1187ae
	lea r11, [rsi + rax - 1]
.L119050:
	add rsi, r10
	mov qword ptr [rbp - 48], r11
	cmp rsi, r11
	ja .L1187ae
	lea rdi, [rbx + 320]
	mov qword ptr [rbp - 56], rsi
	call drflac__seek_to_byte
	test eax, eax
	je .L1190fb
	vxorps xmm0, xmm0, xmm0
	lea rdx, [rbx + 72]
	lea rdi, [rbx + 320]
	vmovups ymmword ptr [rbx + 200], ymm0
	vmovups ymmword ptr [rbx + 168], ymm0
	vmovups ymmword ptr [rbx + 136], ymm0
	vmovups ymmword ptr [rbx + 104], ymm0
	vmovups ymmword ptr [rbx + 72], ymm0
	movzx esi, byte ptr [rbx + 53]
	vzeroupper
	call drflac__read_next_flac_frame_header
	mov rdx, qword ptr [rbp - 56]
	test eax, eax
	je .L1190fb
	lea rax, [rbx + 72]
	mov rax, qword ptr [rax]
	test rax, rax
	jne .L1190d4
	mov ecx, dword ptr [rbx + 80]
	movzx eax, word ptr [rbx + 54]
	imul rax, rcx
.L1190d4:
	mov qword ptr [rbx + 232], rax
	cmp rax, r13
	ja .L1187ae
	mov rcx, qword ptr [rbp - 48]
	mov rdi, rbx
	mov rsi, r13
	call drflac__seek_to_pcm_frame__binary_search
	test eax, eax
	jne .L118fc2
.L1190fb:
	mov rcx, qword ptr [rbx + 296]
	mov rax, qword ptr [rbx + 232]
	mov rdx, qword ptr [rcx + 8*r14]
	cmp r12, rax
	jb .L119141
	cmp rdx, rax
	ja .L119141
	test rax, rax
	je .L119186
	xor ecx, ecx
	mov qword ptr [rbp - 48], rax
	jmp .L1191be
.L119127:
	sub eax, esi
	add rdx, rsi
	mov dword ptr [rbx + 96], eax
	jmp .L118fb2
.L119134:
	sub eax, edi
	add rsi, rdi
	mov dword ptr [rbx + 96], eax
	jmp .L118e6f
.L119141:
	lea rax, [rcx + 8*r14]
	lea r14, [rbx + 320]
	mov qword ptr [rbp - 48], rdx
	mov rsi, qword ptr [rax + 8]
	add rsi, qword ptr [rbx + 240]
	mov rdi, r14
	call drflac__seek_to_byte
	test eax, eax
	je .L1187ae
	movzx esi, byte ptr [rbx + 53]
	lea rdx, [rbx + 72]
	mov rdi, r14
	call drflac__read_next_flac_frame_header
	mov cl, 1
	test eax, eax
	jne .L1191be
	jmp .L1187ae
.L119186:
	cmp dword ptr [rbx + 96], 0
	je .L119198
	mov qword ptr [rbp - 48], 0
	xor ecx, ecx
	jmp .L1191be
.L119198:
	movzx esi, byte ptr [rbx + 53]
	lea rdx, [rbx + 72]
	lea rdi, [rbx + 320]
	call drflac__read_next_flac_frame_header
	test eax, eax
	je .L1187ae
	mov cl, 1
	mov qword ptr [rbp - 48], 0
.L1191be:
	mov rax, qword ptr [rbx + 72]
	test rax, rax
	jne .L1191d2
	mov edx, dword ptr [rbx + 80]
	movzx eax, word ptr [rbx + 54]
	imul rax, rdx
.L1191d2:
	movzx edx, word ptr [rbx + 88]
	mov rdi, qword ptr [rbp - 48]
	lea r14, [rbx + 72]
	add rdx, rax
	mov rsi, rdi
	cmp rdx, 1
	adc rdx, -1
	sub rsi, rax
	lea r13, [rsi + rdx + 1]
	cmp r12, r13
	jae .L11921b
	test cl, cl
	je .L119241
	mov rdi, rbx
	call drflac__decode_flac_frame
	test eax, eax
	je inside_119372
	cmp eax, -100
	je .L11930b
	jmp .L1187ae
.L11921b:
	test cl, cl
	je .L1192ee
	mov rdi, rbx
	.globl inside_119226
inside_119226:
	call drflac__seek_to_next_flac_frame
	cmp eax, -100
	je .L11930b
	test eax, eax
	je .L1192fe
	jmp .L1187ae
.L119241:
	mov rdx, r12
	sub rdx, rdi
	je inside_119392
	lea r13, [rbx + 104]
	xor esi, esi
	mov rdi, rdx
	mov qword ptr [rbp - 56], rdx
.L11925a:
	mov eax, dword ptr [rbx + 96]
	test rax, rax
	je .L119285
	mov rcx, rdi
	sub rcx, rax
	jb inside_1193cf
	add rsi, rax
	mov rdi, rcx
	mov dword ptr [rbx + 96], 0
.L11927b:
	test rcx, rcx
	jne .L11925a
	jmp inside_1193ba
.L119285:
	mov qword ptr [rbp - 64], rdi
	mov qword ptr [rbp - 48], rsi
.L11928d:
	movzx esi, byte ptr [rbx + 53]
	lea rdi, [rbx + 320]
	mov rdx, r14
	vzeroupper
	call drflac__read_next_flac_frame_header
	test eax, eax
	je inside_119396
	mov rdi, rbx
	call drflac__decode_flac_frame
	test eax, eax
	je .L1192dd
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [r13 + 96], ymm0
	vmovups ymmword ptr [r13 + 64], ymm0
	vmovups ymmword ptr [r13 + 32], ymm0
	vmovups ymmword ptr [r13], ymm0
	cmp eax, -100
	je .L11928d
	jmp inside_1193b2
.L1192dd:
	mov rdi, qword ptr [rbp - 64]
	mov rdx, qword ptr [rbp - 56]
	mov rsi, qword ptr [rbp - 48]
	mov rcx, rdi
	jmp .L11927b
.L1192ee:
	mov eax, dword ptr [rbx + 96]
	mov dword ptr [rbx + 96], 0
	add rdi, rax
	mov r13, rdi
.L1192fe:
	mov qword ptr [rbp - 48], r13
	cmp r13, r12
	je .L118fc2
	.globl inside_11930b
inside_11930b:
.L11930b:
	movzx esi, byte ptr [rbx + 53]
	lea rdi, [rbx + 320]
	mov rdx, r14
	call drflac__read_next_flac_frame_header
	test eax, eax
	.size drflac_seek_to_pcm_frame, . - drflac_seek_to_pcm_frame
.endif

// Decodes frames forward until the target sample is reached.
.ifndef FROM_C_drflac__seek_by_decoding_frames
	.section .text.drflac__seek_by_decoding_frames,"ax",@progbits
	.globl drflac__seek_by_decoding_frames
	.type drflac__seek_by_decoding_frames,@function
drflac__seek_by_decoding_frames:
	je inside_1187ae
	mov rax, qword ptr [r14]
	test rax, rax
	jne .L119339
	mov ecx, dword ptr [rbx + 80]
	movzx eax, word ptr [rbx + 54]
	imul rax, rcx
.L119339:
	movzx ecx, word ptr [rbx + 88]
	mov rdx, qword ptr [rbp - 48]
	mov rdi, rbx
	add rcx, rax
	cmp rcx, 1
	adc rcx, -1
	sub rdx, rax
	lea r13, [rdx + rcx + 1]
	cmp r12, r13
	jae inside_119226
	call drflac__decode_flac_frame
	cmp eax, -100
	.byte 0x74,0xa1
	test eax, eax
	jne inside_1187ae
	.globl inside_119372
inside_119372:
	mov r14, r12
	sub r14, qword ptr [rbp - 48]
	mov rdi, rbx
	mov rsi, r14
	call drflac__seek_forward_by_pcm_frames
	cmp rax, r14
	jne inside_1187ae
	jmp inside_118fc2
	.globl inside_119392
inside_119392:
	xor esi, esi
	jmp .L1193ba
	.globl inside_119396
inside_119396:
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [r13 + 96], ymm0
	vmovups ymmword ptr [r13 + 64], ymm0
	vmovups ymmword ptr [r13 + 32], ymm0
	vmovups ymmword ptr [r13], ymm0
	.globl inside_1193b2
inside_1193b2:
	mov rdx, qword ptr [rbp - 56]
	mov rsi, qword ptr [rbp - 48]
	.globl inside_1193ba
inside_1193ba:
.L1193ba:
	add qword ptr [rbx + 232], rsi
	cmp rsi, rdx
	jne inside_1187ae
	jmp inside_118fc2
	.globl inside_1193cf
inside_1193cf:
	sub eax, edi
	add rsi, rdi
	mov dword ptr [rbx + 96], eax
	jmp .L1193ba
	.globl inside_1193d9
inside_1193d9:
	lea rdi, [rip + aDrflacGetChann]
	lea rsi, [rip + aToolsAirplayRx_2]
	lea rcx, [rip + aChannelassignm]
	mov edx, 5770
	.byte 0x67,0xe8,0xf7,0xa0,0xf5,0xff
	ud2
	int3
	int3
	int3
	int3
	int3
	.size drflac__seek_by_decoding_frames, . - drflac__seek_by_decoding_frames
.endif

// File read callback.
.ifndef FROM_C_drflac__on_read_stdio
	.section .text.drflac__on_read_stdio,"ax",@progbits
	.globl drflac__on_read_stdio
	.type drflac__on_read_stdio,@function
drflac__on_read_stdio:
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
	.size drflac__on_read_stdio, . - drflac__on_read_stdio
.endif

// File seek callback.
.ifndef FROM_C_drflac__on_seek_stdio
	.section .text.drflac__on_seek_stdio,"ax",@progbits
	.globl drflac__on_seek_stdio
	.type drflac__on_seek_stdio,@function
drflac__on_seek_stdio:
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
	.size drflac__on_seek_stdio, . - drflac__on_seek_stdio
.endif

// File position callback.
.ifndef FROM_C_drflac__on_tell_stdio
	.section .text.drflac__on_tell_stdio,"ax",@progbits
	.globl drflac__on_tell_stdio
	.type drflac__on_tell_stdio,@function
drflac__on_tell_stdio:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	test rdi, rdi
	je .L122ae8
	mov rbx, rsi
	test rsi, rsi
	je .L122b0a
	call qword ptr [rip + ftell_ptr]
	mov qword ptr [rbx], rax
	mov eax, 1
	add rsp, 8
	pop rbx
	pop rbp
	ret
.L122ae8:
	lea rdi, [rip + aDrflacOnTellSt]
	lea rsi, [rip + aToolsAirplayRx_2]
	lea rcx, [rip + aPfilestdioVoid]
	mov edx, 9344
	.byte 0x67,0xe8,0xe8,0x09,0xf5,0xff
	ud2
.L122b0a:
	lea rdi, [rip + aDrflacOnTellSt]
	lea rsi, [rip + aToolsAirplayRx_2]
	lea rcx, [rip + aPcursorVoid0]
	mov edx, 9345
	.byte 0x67,0xe8,0xc6,0x09,0xf5,0xff
	ud2
	int3
	int3
	int3
	int3
	.size drflac__on_tell_stdio, . - drflac__on_tell_stdio
.endif

// Seeks the input to a byte position and resets the bit reader.
.ifndef FROM_C_drflac__seek_to_byte
	.section .text.drflac__seek_to_byte,"ax",@progbits
	.globl drflac__seek_to_byte
	.type drflac__seek_to_byte,@function
drflac__seek_to_byte:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov rax, rsi
	mov rbx, rdi
	mov r15, rsi
	shr rax, 31
	mov rax, qword ptr [rdi + 8]
	mov rdi, qword ptr [rdi + 24]
	je .L122bca
	mov esi, 2147483647
	xor edx, edx
	xor r14d, r14d
	call rax
	test eax, eax
	je .L122c1f
	add r15, -2147483647
	.byte 0x0f,0x1f,0x40,0x00
.L122ba0:
	mov rax, qword ptr [rbx + 8]
	mov rdi, qword ptr [rbx + 24]
	test r15, -2147483648
	je .L122bd4
	mov esi, 2147483647
	mov edx, 1
	call rax
	add r15, -2147483647
	test eax, eax
	jne .L122ba0
	jmp .L122c1f
.L122bca:
	xor r14d, r14d
	mov esi, r15d
	xor edx, edx
	jmp .L122bdc
.L122bd4:
	mov esi, r15d
	mov edx, 1
.L122bdc:
	call rax
	test eax, eax
	je .L122c1f
	movabs rax, 274877907456
	mov r14d, 1
	vxorps xmm0, xmm0, xmm0
	mov qword ptr [rbx + 48], rax
	mov qword ptr [rbx + 4152], 0
	mov qword ptr [rbx + 4168], 0
	mov dword ptr [rbx + 4176], 0
	vmovups xmmword ptr [rbx + 32], xmm0
.L122c1f:
	mov eax, r14d
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	int3
	int3
	int3
	.size drflac__seek_to_byte, . - drflac__seek_to_byte
.endif

// Decodes all subframes of a frame and checks its CRC.
.ifndef FROM_C_drflac__decode_flac_frame
	.section .text.drflac__decode_flac_frame,"ax",@progbits
	.globl drflac__decode_flac_frame
	.type drflac__decode_flac_frame,@function
drflac__decode_flac_frame:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	vxorps xmm0, xmm0, xmm0
	mov dword ptr [rdi + 96], 0
	vmovups ymmword ptr [rdi + 104], ymm0
	vmovups ymmword ptr [rdi + 136], ymm0
	vmovups ymmword ptr [rdi + 168], ymm0
	vmovups ymmword ptr [rdi + 200], ymm0
	movsx rax, byte ptr [rdi + 90]
	cmp rax, 11
	jge .L1231b9
	lea rcx, [rip + data_3483a9a]
	mov rbx, rdi
	mov r15d, 4294967295
	movzx r13d, byte ptr [rax + rcx]
	cmp r13b, byte ptr [rdi + 52]
	jne .L1231a4
	movzx r14d, word ptr [rbx + 88]
	cmp r14w, word ptr [rbx + 288]
	jbe .L122d47
	cmp byte ptr [rbx + 53], 32
	movzx eax, r14w
	sete cl
	or cl, 2
	shlx edi, eax, ecx
	mov rax, qword ptr [rbx + 24]
	add edi, 63
	and edi, -64
	imul rdi, r13
	add rdi, 64
	test rax, rax
	je .L122ce4
	mov rsi, qword ptr [rbx + 16]
	vzeroupper
	call rax
	test rax, rax
	jne .L122d08
	jmp .L122f2c
.L122ce4:
	mov rax, qword ptr [rbx + 32]
	test rax, rax
	je .L122f2c
	mov rdx, qword ptr [rbx + 16]
	mov rsi, rdi
	xor edi, edi
	vzeroupper
	call rax
	test rax, rax
	je .L122f2c
.L122d08:
	mov rdi, qword ptr [rbx + 280]
	test rdi, rdi
	je .L122d29
	mov rcx, qword ptr [rbx + 40]
	test rcx, rcx
	je .L122d29
	mov rsi, qword ptr [rbx + 16]
	mov r12, rax
	call rcx
	mov rax, r12
.L122d29:
	mov qword ptr [rbx + 280], rax
	add rax, 63
	mov word ptr [rbx + 288], r14w
	and rax, -64
	mov qword ptr [rbx + 272], rax
.L122d47:
	cmp r13b, 2
	mov r14d, 1
	lea r12, [rbx + 72]
	cmovae r14d, r13d
	cmp byte ptr [rbx + 53], 32
	jne .L122dad
	xor r13d, r13d
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L122d70:
	movzx r8d, word ptr [rbx + 88]
	lea rdi, [rbx + 320]
	mov rsi, r12
	mov edx, r13d
	xor ecx, ecx
	imul r8d, r13d
	shl r8, 3
	add r8, qword ptr [rbx + 272]
	vzeroupper
	call drflac__decode_subframe
	test eax, eax
	je .L1231a4
	inc r13d
	cmp r14d, r13d
	jne .L122d70
	jmp .L122deb
.L122dad:
	xor r13d, r13d
.L122db0:
	movzx ecx, word ptr [rbx + 88]
	lea rdi, [rbx + 320]
	mov rsi, r12
	mov edx, r13d
	xor r8d, r8d
	imul ecx, r13d
	shl rcx, 2
	add rcx, qword ptr [rbx + 272]
	vzeroupper
	call drflac__decode_subframe
	test eax, eax
	je .L1231a4
	inc r13d
	cmp r14d, r13d
	jne .L122db0
.L122deb:
	mov eax, dword ptr [rbx + 372]
	mov esi, eax
	neg esi
	and esi, 7
	je .L122e18
	lea rdx, [rbp - 43]
	lea rdi, [rbx + 320]
	call drflac__read_uint8
	test eax, eax
	je .L12319e
	mov eax, dword ptr [rbx + 372]
.L122e18:
	mov edx, eax
	mov ecx, 64
	sub rcx, rdx
	test cl, 7
	jne .L1231de
	cmp eax, 64
	jne .L122f37
	movzx r12d, word ptr [rbx + 4480]
	mov ecx, dword ptr [rbx + 4496]
	cmp rcx, 7
	ja .L12315a
	lea rdx, [rip + jpt_122E61]
	mov rax, qword ptr [rbx + 4488]
	movsxd rcx, dword ptr [rdx + 4*rcx]
	add rcx, rdx
	jmp rcx
	movzx edi, r12w
	mov rdx, rax
	lea rsi, [rip + flac_data_3483ab0]
	mov ecx, r12d
	mov r8d, eax
	shr rdx, 56
	shr edi, 8
	shl ecx, 8
	shr r8d, 24
	xor edi, edx
	movzx edx, word ptr [rsi + 2*rdi]
	mov rdi, rax
	shr rdi, 48
	xor ecx, edx
	shl edx, 8
	movzx ecx, ch
	xor edi, ecx
	movzx ecx, dil
	mov rdi, rax
	movzx ecx, word ptr [rsi + 2*rcx]
	shr rdi, 40
	xor edx, ecx
	shl ecx, 8
	movzx edx, dh
	xor edi, edx
	movzx edx, dil
	movzx edi, word ptr [rsi + 2*rdx]
	mov rdx, rax
	shr rdx, 32
	xor ecx, edi
	shl edi, 8
	movzx ecx, ch
	xor edx, ecx
	movzx ecx, dl
	movzx edx, word ptr [rsi + 2*rcx]
	xor edi, edx
	shl edx, 8
	mov ecx, edi
	movzx edi, ch
	xor edi, r8d
	movzx ecx, word ptr [rsi + 2*rdi]
	mov edi, eax
	shr edi, 16
	xor edx, ecx
	shl ecx, 8
	movzx edx, dh
	xor ecx, eax
	xor edx, edi
	movzx edx, dl
	movzx edx, word ptr [rsi + 2*rdx]
	xor ecx, edx
	shl edx, 8
	movzx ecx, ch
	movzx r12d, word ptr [rsi + 2*rcx]
	xor edx, r12d
	shl r12d, 8
	movzx ecx, dh
	xor ecx, eax
	movzx eax, cl
	xor r12w, word ptr [rsi + 2*rax]
	mov word ptr [rbx + 4480], r12w
	jmp .L12316c
.L122f2c:
	mov r15d, 4294967292
	jmp .L1231a4
.L122f37:
	mov edx, dword ptr [rbx + 4496]
	movzx r12d, word ptr [rbx + 4480]
	shr eax, 3
	not edx
	add edx, eax
	cmp edx, 7
	ja .L12306b
	lea rsi, [rip + jpt_122F6C]
	shrx rcx, qword ptr [rbx + 4488], rcx
	movsxd rdx, dword ptr [rsi + 4*rdx]
	add rdx, rsi
	jmp rdx
	movzx esi, r12w
	mov rdx, rcx
	lea rdi, [rip + flac_data_3483ab0]
	shl r12d, 8
	shr rdx, 56
	shr esi, 8
	xor esi, edx
	xor r12w, word ptr [rdi + 2*rsi]
	movzx esi, r12w
	mov rdx, rcx
	shl r12d, 8
	shr rdx, 48
	shr esi, 8
	xor edx, esi
	lea rsi, [rip + flac_data_3483ab0]
	movzx edx, dl
	xor r12w, word ptr [rsi + 2*rdx]
	movzx esi, r12w
	mov rdx, rcx
	shl r12d, 8
	shr rdx, 40
	shr esi, 8
	xor edx, esi
	lea rsi, [rip + flac_data_3483ab0]
	movzx edx, dl
	xor r12w, word ptr [rsi + 2*rdx]
	movzx esi, r12w
	mov rdx, rcx
	shl r12d, 8
	shr rdx, 32
	shr esi, 8
	xor edx, esi
	lea rsi, [rip + flac_data_3483ab0]
	movzx edx, dl
	xor r12w, word ptr [rsi + 2*rdx]
	movzx esi, r12w
	mov edx, ecx
	lea rdi, [rip + flac_data_3483ab0]
	shl r12d, 8
	shr edx, 24
	shr esi, 8
	xor esi, edx
	xor r12w, word ptr [rdi + 2*rsi]
	movzx esi, r12w
	mov edx, ecx
	lea rdi, [rip + flac_data_3483ab0]
	shl r12d, 8
	shr edx, 16
	shr esi, 8
	xor esi, edx
	movzx edx, sil
	xor r12w, word ptr [rdi + 2*rdx]
	mov edx, ecx
	lea rsi, [rip + flac_data_3483ab0]
	xor edx, r12d
	shl r12d, 8
	movzx edx, dh
	xor r12w, word ptr [rsi + 2*rdx]
	movzx edx, r12w
	shl r12d, 8
	shr edx, 8
	xor ecx, edx
	lea rdx, [rip + flac_data_3483ab0]
	movzx ecx, cl
	xor r12w, word ptr [rdx + 2*rcx]
.L12306b:
	mov word ptr [rbx + 4480], r12w
	mov dword ptr [rbx + 4496], eax
	jmp .L12316c
	movzx edx, r12w
	mov rcx, rax
	shl r12d, 8
	shr rcx, 48
	shr edx, 8
	xor ecx, edx
	lea rdx, [rip + flac_data_3483ab0]
	movzx ecx, cl
	xor r12w, word ptr [rdx + 2*rcx]
	movzx edx, r12w
	mov rcx, rax
	shl r12d, 8
	shr rcx, 40
	shr edx, 8
	xor ecx, edx
	lea rdx, [rip + flac_data_3483ab0]
	movzx ecx, cl
	xor r12w, word ptr [rdx + 2*rcx]
	movzx edx, r12w
	mov rcx, rax
	shl r12d, 8
	shr rcx, 32
	shr edx, 8
	xor ecx, edx
	lea rdx, [rip + flac_data_3483ab0]
	movzx ecx, cl
	xor r12w, word ptr [rdx + 2*rcx]
	movzx edx, r12w
	mov ecx, eax
	lea rsi, [rip + flac_data_3483ab0]
	shl r12d, 8
	shr ecx, 24
	shr edx, 8
	xor edx, ecx
	xor r12w, word ptr [rsi + 2*rdx]
	movzx edx, r12w
	mov ecx, eax
	lea rsi, [rip + flac_data_3483ab0]
	shl r12d, 8
	shr ecx, 16
	shr edx, 8
	xor edx, ecx
	movzx ecx, dl
	xor r12w, word ptr [rsi + 2*rcx]
	mov ecx, eax
	lea rdx, [rip + flac_data_3483ab0]
	xor ecx, r12d
	shl r12d, 8
	movzx ecx, ch
	xor r12w, word ptr [rdx + 2*rcx]
	movzx ecx, r12w
	shl r12d, 8
	shr ecx, 8
	xor eax, ecx
	lea rcx, [rip + flac_data_3483ab0]
	movzx eax, al
	xor r12w, word ptr [rcx + 2*rax]
.L12315a:
	mov word ptr [rbx + 4480], r12w
	mov dword ptr [rbx + 4496], 0
.L12316c:
	lea rdx, [rbp - 42]
	lea rdi, [rbx + 320]
	mov esi, 16
	call drflac__read_uint16
	test eax, eax
	je .L12319e
	mov r15d, 4294967196
	cmp r12w, word ptr [rbp - 42]
	jne .L1231a4
	movzx eax, word ptr [rbx + 88]
	xor r15d, r15d
	mov dword ptr [rbx + 96], eax
	jmp .L1231a4
.L12319e:
	mov r15d, 4294967243
.L1231a4:
	mov eax, r15d
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
.L1231b9:
	lea rdi, [rip + aDrflacGetChann]
	lea rsi, [rip + aToolsAirplayRx_2]
	lea rcx, [rip + aChannelassignm]
	mov edx, 5770
	vzeroupper
	.byte 0x67,0xe8,0x14,0x03,0xf5,0xff
	ud2
.L1231de:
	lea rdi, [rip + aDrflacFlushCrc]
	lea rsi, [rip + aToolsAirplayRx_2]
	lea rcx, [rip + aSizeofBsCache8]
	mov edx, 2214
	.byte 0x67,0xe8,0xf2,0x02,0xf5,0xff
	ud2
	.size drflac__decode_flac_frame, . - drflac__decode_flac_frame
.endif

// Finds and parses the next frame header.
.ifndef FROM_C_drflac__read_next_flac_frame_header
	.section .text.drflac__read_next_flac_frame_header,"ax",@progbits
	.globl drflac__read_next_flac_frame_header
	.type drflac__read_next_flac_frame_header,@function
drflac__read_next_flac_frame_header:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 88
	mov byte ptr [rbp - 43], 0
	mov byte ptr [rbp - 42], 0
	mov byte ptr [rbp - 47], 0
	mov byte ptr [rbp - 46], 0
	mov byte ptr [rbp - 45], 0
	mov byte ptr [rbp - 44], 0
	mov r14d, esi
	xor esi, esi
	mov rbx, rdx
	mov r15, rdi
	sub esi, dword ptr [rdi + 52]
	and esi, 7
	call drflac__seek_bits
	test eax, eax
	je .L123a6e
	mov dword ptr [rbp - 52], r14d
	lea rax, [rbx + 16]
	lea rcx, [rbx + 20]
	mov qword ptr [rbp - 72], rbx
	lea rbx, [rbp - 80]
	lea r13, [rbp - 54]
	lea r14, [rbp - 42]
	mov qword ptr [rbp - 96], rax
	mov qword ptr [rbp - 120], rcx
.L12326b:
	mov word ptr [r15 + 4160], 0
	mov rdi, r15
	mov esi, 8
	mov rdx, rbx
	mov eax, dword ptr [r15 + 52]
	shr eax, 3
	mov dword ptr [r15 + 4176], eax
	call drflac__read_uint8
	lea r12, [rbp - 53]
	test eax, eax
	je .L123a6e
.L12329f:
	cmp byte ptr [rbp - 80], -1
	je .L1232f8
.L1232a5:
	mov word ptr [r15 + 4160], 0
	mov rdi, r15
	mov esi, 8
	mov rdx, rbx
	mov eax, dword ptr [r15 + 52]
	shr eax, 3
	mov dword ptr [r15 + 4176], eax
	call drflac__read_uint8
	test eax, eax
	jne .L12329f
	jmp .L123a6e
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1232e0:
	mov eax, dword ptr [r15 + 52]
	shr eax, 3
	mov dword ptr [r15 + 4176], eax
	mov word ptr [r15 + 4160], 514
.L1232f8:
	mov rdi, r15
	mov esi, 6
	mov rdx, r13
	call drflac__read_uint8
	test eax, eax
	je .L123a6e
	movzx ebx, byte ptr [rbp - 54]
	mov rdi, r15
	cmp bl, 62
	je .L123350
	mov esi, 2
	mov rdx, r12
	call drflac__read_uint8
	test eax, eax
	je .L123a6e
	shl bl, 2
	or bl, byte ptr [rbp - 53]
	cmp bl, -1
	je .L1232e0
	lea rbx, [rbp - 80]
	jmp .L1232a5
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L123350:
	mov esi, 1
	lea rdx, [rbp - 43]
	call drflac__read_uint8
	test eax, eax
	je .L123a6e
	movzx eax, byte ptr [rbp - 43]
	cmp rax, 1
	je .L123a30
	not eax
	mov rdx, r14
	lea r14, [rip + flac_data_3483d20]
	mov rdi, r15
	mov esi, 1
	and eax, 1
	movzx r12d, byte ptr [rax + r14]
	call drflac__read_uint8
	test eax, eax
	je .L123a6e
	movzx eax, byte ptr [rbp - 42]
	xor r12b, -100
	mov rdi, r15
	mov esi, 4
	lea rdx, [rbp - 47]
	lea ebx, [r12 + r12]
	shr r12b, 7
	mov byte ptr [rbp - 88], al
	and al, 1
	xor al, r12b
	movzx eax, al
	xor bl, byte ptr [rax + r14]
	call drflac__read_uint8
	test eax, eax
	je .L123a6e
	movzx ecx, byte ptr [rbp - 47]
	lea r14, [rbp - 42]
	test ecx, ecx
	je .L123a30
	mov eax, ebx
	mov dword ptr [rbp - 100], ecx
	and cl, 15
	lea r14, [rip + flac_data_3483d20]
	mov rdi, r15
	mov esi, 4
	lea rdx, [rbp - 46]
	shr al, 4
	xor cl, al
	movzx eax, cl
	movzx r12d, byte ptr [rax + r14]
	call drflac__read_uint8
	test eax, eax
	je .L123a6e
	movzx eax, byte ptr [rbp - 46]
	shl bl, 4
	mov rdi, r15
	mov esi, 4
	lea rdx, [rbp - 45]
	xor bl, r12b
	shr bl, 4
	mov qword ptr [rbp - 112], rax
	and al, 15
	xor al, bl
	movzx eax, al
	movzx ebx, byte ptr [rax + r14]
	call drflac__read_uint8
	test eax, eax
	je .L123a6e
	movzx eax, byte ptr [rbp - 45]
	lea r14, [rbp - 42]
	mov byte ptr [rbp - 48], al
	cmp al, 10
	ja .L123a30
	shl r12b, 4
	lea rcx, [rip + flac_data_3483d20]
	mov rdi, r15
	mov esi, 3
	lea rdx, [rbp - 44]
	xor r12b, bl
	shl bl, 4
	shr r12b, 4
	xor r12b, byte ptr [rbp - 48]
	movzx eax, r12b
	xor bl, byte ptr [rax + rcx]
	call drflac__read_uint8
	test eax, eax
	je .L123a6e
	movzx eax, byte ptr [rbp - 44]
	cmp rax, 3
	je .L123a30
	lea r12d, [8*rbx]
	mov qword ptr [rbp - 64], rax
	shr bl, 5
	and al, 7
	lea rcx, [rip + flac_data_3483d20]
	mov rdi, r15
	mov esi, 1
	lea rdx, [rbp - 43]
	xor al, bl
	movzx eax, al
	xor r12b, byte ptr [rax + rcx]
	call drflac__read_uint8
	test eax, eax
	je .L123a6e
	movzx eax, byte ptr [rbp - 43]
	cmp al, 1
	je .L123a30
	lea ecx, [r12 + r12]
	shr r12b, 7
	and al, 1
	lea rdx, [rip + flac_data_3483d20]
	xor al, r12b
	movzx eax, al
	xor cl, byte ptr [rax + rdx]
	cmp byte ptr [rbp - 88], 1
	mov byte ptr [rbp - 41], cl
	jne .L12353b
	mov rdi, r15
	lea rsi, [rbp - 80]
	lea rdx, [rbp - 41]
	call drflac__read_utf8_coded_number
	test eax, eax
	jne .L123557
	mov rbx, qword ptr [rbp - 72]
	mov dword ptr [rbx + 8], 0
	mov rax, qword ptr [rbp - 80]
	mov qword ptr [rbx], rax
	jmp .L123576
.L12353b:
	mov rdi, r15
	lea rsi, [rbp - 80]
	lea rdx, [rbp - 41]
	mov qword ptr [rbp - 80], 0
	call drflac__read_utf8_coded_number
	test eax, eax
	je .L123565
.L123557:
	cmp eax, -53
	jne .L123a30
	jmp .L123a6e
.L123565:
	mov rbx, qword ptr [rbp - 72]
	mov eax, dword ptr [rbp - 80]
	mov dword ptr [rbx + 8], eax
	mov qword ptr [rbx], 0
.L123576:
	mov ecx, dword ptr [rbp - 100]
	mov r12d, dword ptr [rbp - 52]
	mov rsi, qword ptr [rbp - 64]
	mov ax, 192
	cmp ecx, 1
	je .L12364a
	cmp cl, 5
	ja .L12359d
	mov eax, 144
	jmp .L123645
.L12359d:
	cmp ecx, 7
	je .L1235e9
	cmp ecx, 6
	jne .L12363d
	mov rdx, qword ptr [rbp - 96]
	mov rdi, r15
	mov esi, 8
	call drflac__read_uint16
	test eax, eax
	je .L123a6e
	mov rax, qword ptr [rbp - 96]
	movzx ecx, byte ptr [rbp - 41]
	lea rdx, [rip + flac_data_3483d20]
	mov rsi, qword ptr [rbp - 64]
	mov eax, dword ptr [rax]
	xor cl, al
	inc eax
	movzx ecx, cl
	movzx ecx, byte ptr [rcx + rdx]
	mov byte ptr [rbp - 41], cl
	jmp .L12364a
.L1235e9:
	mov rdx, qword ptr [rbp - 96]
	mov rdi, r15
	mov esi, 16
	call drflac__read_uint16
	test eax, eax
	je .L123a6e
	mov rax, qword ptr [rbp - 96]
	lea rdx, [rip + flac_data_3483d20]
	mov rsi, qword ptr [rbp - 64]
	movzx eax, word ptr [rax]
	mov ecx, eax
	shr ecx, 8
	xor cl, byte ptr [rbp - 41]
	movzx ecx, cl
	movzx ecx, byte ptr [rcx + rdx]
	xor cl, al
	movzx ecx, cl
	movzx ecx, byte ptr [rcx + rdx]
	mov byte ptr [rbp - 41], cl
	cmp ax, -1
	je .L123a6e
	inc eax
	jmp .L12364a
.L12363d:
	add cl, -8
	mov eax, 256
.L123645:
	shlx eax, eax, ecx
.L12364a:
	mov rcx, qword ptr [rbp - 96]
	mov word ptr [rcx], ax
	mov rcx, qword ptr [rbp - 112]
	cmp cl, 11
	ja .L123669
	lea rax, [rip + flac_data_3483cf0]
	mov eax, dword ptr [rax + 4*rcx]
	jmp .L1239d6
.L123669:
	cmp rcx, 14
	je .L123829
	cmp ecx, 13
	je .L123757
	cmp ecx, 12
	jne .L123a30
	mov eax, dword ptr [r15 + 52]
	cmp eax, 64
	jne .L1236a6
	mov rdi, r15
	call drflac__reload_cache
	test eax, eax
	je .L123a6e
	mov eax, dword ptr [r15 + 52]
	mov rsi, qword ptr [rbp - 64]
.L1236a6:
	mov ebx, eax
	mov r12d, 64
	sub r12, rbx
	cmp r12, 8
	jae .L123990
	cmp ebx, 64
	je .L123a8b
	mov rax, -1
	mov rdi, r15
	shrx rax, rax, r12
	andn rax, rax, qword ptr [r15 + 4152]
	mov qword ptr [rbp - 88], rax
	call drflac__reload_cache
	test eax, eax
	je .L123a6e
	mov edx, dword ptr [r15 + 52]
	mov ecx, 8
	mov esi, 64
	sub ecx, r12d
	mov eax, ecx
	sub rsi, rdx
	cmp rsi, rax
	jb .L123a6e
	shrx rdx, qword ptr [rbp - 88], rbx
	mov rsi, qword ptr [r15 + 4152]
	mov edi, eax
	mov r8, -1
	mov rbx, qword ptr [rbp - 72]
	neg al
	mov r12d, dword ptr [rbp - 52]
	shrx r8, r8, rdi
	andn r8, r8, rsi
	shlx edx, edx, ecx
	shrx rax, r8, rax
	or eax, edx
	mov dword ptr [rbx + 12], eax
	add dword ptr [r15 + 52], ecx
	shlx rcx, rsi, rdi
	mov rsi, qword ptr [rbp - 64]
	jmp .L1239b2
.L123757:
	mov eax, dword ptr [r15 + 52]
	cmp eax, 64
	jne .L123778
	mov rdi, r15
	call drflac__reload_cache
	test eax, eax
	je .L123a6e
	mov eax, dword ptr [r15 + 52]
	mov rsi, qword ptr [rbp - 64]
.L123778:
	mov ebx, eax
	mov r12d, 64
	sub r12, rbx
	cmp r12, 16
	jae .L1238f8
	cmp ebx, 64
	je .L123a8b
	mov rax, -1
	mov rdi, r15
	shrx rax, rax, r12
	andn rax, rax, qword ptr [r15 + 4152]
	mov qword ptr [rbp - 88], rax
	call drflac__reload_cache
	test eax, eax
	je .L123a6e
	mov edx, dword ptr [r15 + 52]
	mov ecx, 16
	mov esi, 64
	sub ecx, r12d
	mov eax, ecx
	sub rsi, rdx
	cmp rsi, rax
	jb .L123a6e
	shrx rdx, qword ptr [rbp - 88], rbx
	mov rsi, qword ptr [r15 + 4152]
	mov edi, eax
	mov r8, -1
	mov rbx, qword ptr [rbp - 72]
	neg al
	mov r12d, dword ptr [rbp - 52]
	shrx r8, r8, rdi
	andn r8, r8, rsi
	shlx edx, edx, ecx
	shrx rax, r8, rax
	or eax, edx
	mov dword ptr [rbx + 12], eax
	add dword ptr [r15 + 52], ecx
	shlx rcx, rsi, rdi
	mov rsi, qword ptr [rbp - 64]
	jmp .L12391a
.L123829:
	mov eax, dword ptr [r15 + 52]
	cmp eax, 64
	jne .L12384a
	mov rdi, r15
	call drflac__reload_cache
	test eax, eax
	je .L123a6e
	mov eax, dword ptr [r15 + 52]
	mov rsi, qword ptr [rbp - 64]
.L12384a:
	mov ebx, eax
	mov r12d, 64
	sub r12, rbx
	cmp r12, 16
	jae .L123945
	cmp ebx, 64
	je .L123a8b
	mov rax, -1
	mov rdi, r15
	shrx rax, rax, r12
	andn rax, rax, qword ptr [r15 + 4152]
	mov qword ptr [rbp - 88], rax
	call drflac__reload_cache
	test eax, eax
	je .L123a6e
	mov edx, dword ptr [r15 + 52]
	mov ecx, 16
	mov esi, 64
	sub ecx, r12d
	mov eax, ecx
	sub rsi, rdx
	cmp rsi, rax
	jb .L123a6e
	shrx rdx, qword ptr [rbp - 88], rbx
	mov rsi, qword ptr [r15 + 4152]
	mov edi, eax
	mov r8, -1
	mov rbx, qword ptr [rbp - 72]
	neg al
	mov r12d, dword ptr [rbp - 52]
	shrx r8, r8, rdi
	andn r8, r8, rsi
	shlx edx, edx, ecx
	shrx rax, r8, rax
	or eax, edx
	mov dword ptr [rbx + 12], eax
	add dword ptr [r15 + 52], ecx
	shlx rcx, rsi, rdi
	mov rsi, qword ptr [rbp - 64]
	jmp .L123967
.L1238f8:
	mov rcx, qword ptr [r15 + 4152]
	mov rbx, qword ptr [rbp - 72]
	mov r12d, dword ptr [rbp - 52]
	mov rax, rcx
	shl rcx, 16
	shr rax, 48
	mov dword ptr [rbx + 12], eax
	add dword ptr [r15 + 52], 16
.L12391a:
	mov qword ptr [r15 + 4152], rcx
	mov ecx, eax
	lea rdx, [rip + flac_data_3483d20]
	shr ecx, 8
	xor cl, byte ptr [rbp - 41]
	movzx ecx, cl
	xor al, byte ptr [rcx + rdx]
	movzx eax, al
	movzx eax, byte ptr [rax + rdx]
	mov byte ptr [rbp - 41], al
	jmp .L1239d9
.L123945:
	mov rcx, qword ptr [r15 + 4152]
	mov rbx, qword ptr [rbp - 72]
	mov r12d, dword ptr [rbp - 52]
	mov rax, rcx
	shl rcx, 16
	shr rax, 48
	mov dword ptr [rbx + 12], eax
	add dword ptr [r15 + 52], 16
.L123967:
	mov qword ptr [r15 + 4152], rcx
	mov ecx, eax
	lea rdx, [rip + flac_data_3483d20]
	shr ecx, 8
	xor cl, byte ptr [rbp - 41]
	movzx ecx, cl
	movzx ecx, byte ptr [rcx + rdx]
	xor cl, al
	add eax, eax
	movzx ecx, cl
	lea eax, [rax + 4*rax]
	jmp .L1239cf
.L123990:
	mov rcx, qword ptr [r15 + 4152]
	mov rbx, qword ptr [rbp - 72]
	mov r12d, dword ptr [rbp - 52]
	mov rax, rcx
	shl rcx, 8
	shr rax, 56
	mov dword ptr [rbx + 12], eax
	add dword ptr [r15 + 52], 8
.L1239b2:
	mov qword ptr [r15 + 4152], rcx
	lea rdx, [rip + flac_data_3483d20]
	movzx ecx, byte ptr [rbp - 41]
	xor cl, al
	imul eax, eax, 1000
	movzx ecx, cl
.L1239cf:
	movzx ecx, byte ptr [rcx + rdx]
	mov byte ptr [rbp - 41], cl
.L1239d6:
	mov dword ptr [rbx + 12], eax
.L1239d9:
	lea rax, [rip + flac_data_aee7a8]
	movzx edx, byte ptr [rbp - 48]
	test rsi, rsi
	movzx ecx, r12b
	movzx eax, byte ptr [rsi + rax]
	mov byte ptr [rbx + 18], dl
	cmove eax, ecx
	mov byte ptr [rbx + 19], al
	test cl, cl
	je .L123a0c
	cmp r12b, 31
	ja .L123a08
	cmp al, 32
	jne .L123a0c
	jmp .L123a6e
.L123a08:
	cmp al, 32
	jne .L123a6e
.L123a0c:
	mov rbx, qword ptr [rbp - 120]
	mov rdi, r15
	mov esi, 8
	mov rdx, rbx
	call drflac__read_uint8
	test eax, eax
	je .L123a6e
	movzx eax, byte ptr [rbx]
	cmp al, byte ptr [rbp - 41]
	je .L123a83
	.byte 0x0f,0x1f,0x40,0x00
.L123a30:
	mov byte ptr [rbp - 41], -50
	mov byte ptr [rbp - 43], 0
	mov byte ptr [rbp - 42], 0
	mov byte ptr [rbp - 47], 0
	mov byte ptr [rbp - 46], 0
	mov byte ptr [rbp - 45], 0
	mov byte ptr [rbp - 44], 0
	xor esi, esi
	mov rdi, r15
	xor r12d, r12d
	sub esi, dword ptr [r15 + 52]
	and esi, 7
	call drflac__seek_bits
	lea rbx, [rbp - 80]
	test eax, eax
	jne .L12326b
	jmp .L123a71
.L123a6e:
	xor r12d, r12d
.L123a71:
	mov eax, r12d
	add rsp, 88
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L123a83:
	mov r12d, 1
	jmp .L123a71
.L123a8b:
	lea rdi, [rip + aDrflacReadUint]
	lea rsi, [rip + aToolsAirplayRx_2]
	lea rcx, [rip + aBitcounthi0]
	mov edx, 2399
	.byte 0x67,0xe8,0x45,0xfa,0xf4,0xff
	ud2
	int3
	int3
	int3
	.size drflac__read_next_flac_frame_header, . - drflac__read_next_flac_frame_header
.endif

// Decodes one subframe by its type.
.ifndef FROM_C_drflac__decode_subframe
	.section .text.drflac__decode_subframe,"ax",@progbits
	.globl drflac__decode_subframe
	.type drflac__decode_subframe,@function
drflac__decode_subframe:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov rax, rcx
	or rax, r8
	je .L123c0c
	mov r14, rcx
	mov ebx, edx
	mov r13, rsi
	mov r12, rdi
	test rcx, rcx
	je .L123ae3
	test r8, r8
	jne .L123c2e
.L123ae3:
	movsxd rax, ebx
	mov rdi, r12
	mov qword ptr [rbp - 48], r8
	shl rax, 4
	lea r15, [r13 + rax + 32]
	mov rsi, r15
	call drflac__read_subframe_header
	mov ecx, eax
	xor eax, eax
	test ecx, ecx
	je .L123bfd
	movzx edx, byte ptr [r13 + 19]
	movzx ecx, byte ptr [r13 + 18]
	cmp cl, 8
	jne .L123b35
	cmp ebx, 1
	je .L123b48
.L123b1e:
	cmp cl, 9
	sete cl
	test ebx, ebx
	sete sil
	and sil, cl
	movzx ecx, sil
	add edx, ecx
	jmp .L123b4a
.L123b35:
	cmp cl, 10
	sete sil
	cmp ebx, 1
	sete dil
	test dil, sil
	je .L123b1e
.L123b48:
	inc edx
.L123b4a:
	movzx ecx, byte ptr [r15 + 1]
	sub edx, ecx
	jbe .L123bfd
	test r14, r14
	je .L123b66
	cmp edx, 32
	jbe .L123b6f
	jmp .L123bfd
.L123b66:
	cmp edx, 33
	ja .L123bfd
.L123b6f:
	movzx esi, word ptr [r13 + 16]
	movzx ecx, byte ptr [r15 + 2]
	cmp si, cx
	jb .L123bfd
	movzx edi, byte ptr [r15]
	cmp rdi, 32
	ja .L123bfd
	lea r8, [rip + jpt_123B96]
	movsxd rdi, dword ptr [r8 + 4*rdi]
	add rdi, r8
	jmp rdi
	mov r8, qword ptr [rbp - 48]
	mov rdi, r12
	mov rcx, r14
	call drflac__decode_samples__constant
	jmp .L123be0
	mov r9, qword ptr [rbp - 48]
	movzx ecx, cl
	mov rdi, r12
	mov r8, r14
	call drflac__decode_samples__fixed
	jmp .L123be0
	mov r8, qword ptr [rbp - 48]
	mov rdi, r12
	mov rcx, r14
	call drflac__decode_samples__verbatim
	jmp .L123be0
	mov r9, qword ptr [rbp - 48]
	movzx ecx, cl
	mov rdi, r12
	mov r8, r14
	call drflac__decode_samples__lpc
.L123be0:
	test eax, eax
	mov eax, 0
	je .L123bfd
	mov rax, qword ptr [rbp - 48]
	test r14, r14
	cmovne rax, r14
	mov qword ptr [r15 + 8], rax
	mov eax, 1
.L123bfd:
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L123c0c:
	lea rdi, [rip + aDrflacDecodeSu]
	lea rsi, [rip + aToolsAirplayRx_2]
	lea rcx, [rip + aPdecodedsample]
	mov edx, 5593
	.byte 0x67,0xe8,0xc4,0xf8,0xf4,0xff
	ud2
.L123c2e:
	lea rdi, [rip + aDrflacDecodeSu]
	lea rsi, [rip + aToolsAirplayRx_2]
	lea rcx, [rip + aPdecodedsample_0]
	mov edx, 5594
	.byte 0x67,0xe8,0xa2,0xf8,0xf4,0xff
	ud2
	.size drflac__decode_subframe, . - drflac__decode_subframe
.endif

// Reads up to 8 bits.
.ifndef FROM_C_drflac__read_uint8
	.section .text.drflac__read_uint8,"ax",@progbits
	.globl drflac__read_uint8
	.type drflac__read_uint8,@function
drflac__read_uint8:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov ecx, dword ptr [rdi + 52]
	mov rbx, rdx
	mov r15d, esi
	mov r14, rdi
	cmp ecx, 64
	jne .L123c83
	mov rdi, r14
	call drflac__reload_cache
	test eax, eax
	je .L123d63
	mov ecx, dword ptr [r14 + 52]
.L123c83:
	mov r12d, ecx
	mov r13d, 64
	mov eax, r15d
	sub r13, r12
	cmp r13, rax
	jae .L123d26
	cmp r12d, 64
	je .L123d74
	mov rax, -1
	mov rdi, r14
	shrx rax, rax, r13
	andn rax, rax, qword ptr [r14 + 4152]
	mov qword ptr [rbp - 48], rax
	call drflac__reload_cache
	mov ecx, eax
	xor eax, eax
	test ecx, ecx
	je .L123d65
	mov ecx, dword ptr [r14 + 52]
	mov esi, 64
	sub r15d, r13d
	mov edx, r15d
	sub rsi, rcx
	cmp rsi, rdx
	jb .L123d65
	shrx rax, qword ptr [rbp - 48], r12
	mov rdi, qword ptr [r14 + 4152]
	mov r8d, edx
	neg dl
	add ecx, r15d
	mov dword ptr [r14 + 52], ecx
	shlx rcx, rdi, r8
	shlx esi, eax, r15d
	mov rax, -1
	shrx rax, rax, r8
	andn rax, rax, rdi
	shrx rax, rax, rdx
	or eax, esi
	jmp .L123d53
.L123d26:
	mov rcx, qword ptr [r14 + 4152]
	mov edx, eax
	mov rsi, -1
	add r12d, r15d
	neg al
	shrx rsi, rsi, rdx
	mov dword ptr [r14 + 52], r12d
	andn rsi, rsi, rcx
	shlx rcx, rcx, rdx
	shrx rax, rsi, rax
.L123d53:
	mov qword ptr [r14 + 4152], rcx
	mov byte ptr [rbx], al
	mov eax, 1
	jmp .L123d65
.L123d63:
	xor eax, eax
.L123d65:
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L123d74:
	lea rdi, [rip + aDrflacReadUint]
	lea rsi, [rip + aToolsAirplayRx_2]
	lea rcx, [rip + aBitcounthi0]
	mov edx, 2399
	.byte 0x67,0xe8,0x5c,0xf7,0xf4,0xff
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
	.size drflac__read_uint8, . - drflac__read_uint8
.endif

// Reads up to 16 bits.
.ifndef FROM_C_drflac__read_uint16
	.section .text.drflac__read_uint16,"ax",@progbits
	.globl drflac__read_uint16
	.type drflac__read_uint16,@function
drflac__read_uint16:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov ecx, dword ptr [rdi + 52]
	mov rbx, rdx
	mov r15d, esi
	mov r14, rdi
	cmp ecx, 64
	jne .L123dd3
	mov rdi, r14
	call drflac__reload_cache
	test eax, eax
	je .L123eb4
	mov ecx, dword ptr [r14 + 52]
.L123dd3:
	mov r12d, ecx
	mov r13d, 64
	mov eax, r15d
	sub r13, r12
	cmp r13, rax
	jae .L123e76
	cmp r12d, 64
	je .L123ec5
	mov rax, -1
	mov rdi, r14
	shrx rax, rax, r13
	andn rax, rax, qword ptr [r14 + 4152]
	mov qword ptr [rbp - 48], rax
	call drflac__reload_cache
	mov ecx, eax
	xor eax, eax
	test ecx, ecx
	je .L123eb6
	mov ecx, dword ptr [r14 + 52]
	mov esi, 64
	sub r15d, r13d
	mov edx, r15d
	sub rsi, rcx
	cmp rsi, rdx
	jb .L123eb6
	shrx rax, qword ptr [rbp - 48], r12
	mov rdi, qword ptr [r14 + 4152]
	mov r8d, edx
	neg dl
	add ecx, r15d
	mov dword ptr [r14 + 52], ecx
	shlx rcx, rdi, r8
	shlx esi, eax, r15d
	mov rax, -1
	shrx rax, rax, r8
	andn rax, rax, rdi
	shrx rax, rax, rdx
	or eax, esi
	jmp .L123ea3
.L123e76:
	mov rcx, qword ptr [r14 + 4152]
	mov edx, eax
	mov rsi, -1
	add r12d, r15d
	neg al
	shrx rsi, rsi, rdx
	mov dword ptr [r14 + 52], r12d
	andn rsi, rsi, rcx
	shlx rcx, rcx, rdx
	shrx rax, rsi, rax
.L123ea3:
	mov qword ptr [r14 + 4152], rcx
	mov word ptr [rbx], ax
	mov eax, 1
	jmp .L123eb6
.L123eb4:
	xor eax, eax
.L123eb6:
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L123ec5:
	lea rdi, [rip + aDrflacReadUint]
	lea rsi, [rip + aToolsAirplayRx_2]
	lea rcx, [rip + aBitcounthi0]
	mov edx, 2399
	.byte 0x67,0xe8,0x0b,0xf6,0xf4,0xff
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
	.size drflac__read_uint16, . - drflac__read_uint16
.endif

// Reads a subframe's type and wasted bits.
.ifndef FROM_C_drflac__read_subframe_header
	.section .text.drflac__read_subframe_header,"ax",@progbits
	.globl drflac__read_subframe_header
	.type drflac__read_subframe_header,@function
drflac__read_subframe_header:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov rbx, rsi
	lea rdx, [rbp - 25]
	mov esi, 8
	mov r14, rdi
	call drflac__read_uint8
	movzx ecx, byte ptr [rbp - 25]
	test cl, cl
	setns dl
	and dl, al
	xor eax, eax
	cmp dl, 1
	jne .L1240b8
	movzx edx, cl
	mov byte ptr [rbx + 2], 0
	shr edx
	cmp edx, 1
	je .L123f3b
	test edx, edx
	jne .L123f40
	mov byte ptr [rbx], 0
	jmp .L123f61
.L123f3b:
	mov byte ptr [rbx], 1
	jmp .L123f61
.L123f40:
	cmp cl, 64
	jae .L123f56
	test cl, 16
	jne .L123fe5
	mov byte ptr [rbx], -1
	jmp .L1240b8
.L123f56:
	and dl, 31
	mov byte ptr [rbx], 32
	inc dl
	mov byte ptr [rbx + 2], dl
.L123f61:
	mov eax, 1
	mov byte ptr [rbx + 1], 0
	test cl, 1
	je .L1240b8
	xor r15d, r15d
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L123f80:
	mov rcx, qword ptr [r14 + 4152]
	test rcx, rcx
	jne .L123fa5
	sub r15d, dword ptr [r14 + 52]
	mov rdi, r14
	add r15d, 64
	call drflac__reload_cache
	test eax, eax
	jne .L123f80
	jmp .L124096
.L123fa5:
	cmp rcx, 1
	jne .L123fcd
	sub r15d, dword ptr [r14 + 52]
	mov rdi, r14
	call drflac__reload_cache
	test eax, eax
	je .L124096
	add r15d, 63
	mov eax, 1
	jmp .L1240b1
.L123fcd:
	mov rdx, rcx
	lea rax, [rip + flac_data_3483cb0]
	shr rdx, 60
	je .L124003
	mov edx, dword ptr [rax + 4*rdx]
	jmp .L12407e
.L123fe5:
	and dl, 7
	mov byte ptr [rbx], 8
	mov byte ptr [rbx + 2], dl
	cmp dl, 5
	jb .L123f61
	mov byte ptr [rbx], -1
	mov byte ptr [rbx + 2], 0
	jmp .L1240b8
.L124003:
	mov rdx, rcx
	mov rsi, rcx
	xor edi, edi
	shr rdx, 32
	shl rsi, 32
	test rdx, rdx
	cmovne rsi, rcx
	sete dil
	mov rdx, rsi
	mov r9, rsi
	shl edi, 5
	shr rdx, 48
	shl r9, 16
	lea r8d, [rdi + 16]
	test rdx, rdx
	cmovne r9, rsi
	cmovne r8d, edi
	mov rdx, r9
	mov rdi, r9
	lea esi, [r8 + 8]
	shr rdx, 56
	shl rdi, 8
	test rdx, rdx
	cmovne rdi, r9
	cmovne esi, r8d
	mov r8, rdi
	mov r9, rdi
	lea edx, [rsi + 4]
	shr r8, 60
	shl r9, 4
	test r8, r8
	cmovne r9, rdi
	cmovne edx, esi
	shr r9, 60
	add edx, dword ptr [rax + 4*r9]
.L12407e:
	mov esi, dword ptr [r14 + 52]
	mov edi, 64
	mov eax, 1
	mov edx, edx
	sub rdi, rsi
	cmp rdi, rdx
	jae .L12409a
.L124096:
	xor eax, eax
	jmp .L1240b8
.L12409a:
	add esi, edx
	lea r15d, [r15 + rdx - 1]
	shlx rcx, rcx, rdx
	mov dword ptr [r14 + 52], esi
	mov qword ptr [r14 + 4152], rcx
.L1240b1:
	inc r15b
	mov byte ptr [rbx + 1], r15b
.L1240b8:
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
	.size drflac__read_subframe_header, . - drflac__read_subframe_header
.endif

// Fills a constant subframe.
.ifndef FROM_C_drflac__decode_samples__constant
	.section .text.drflac__decode_samples__constant,"ax",@progbits
	.globl drflac__decode_samples__constant
	.type drflac__decode_samples__constant,@function
drflac__decode_samples__constant:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 24
	mov rax, rcx
	or rax, r8
	je .L1242ea
	mov rbx, rcx
	mov r14d, esi
	test rcx, rcx
	je .L1240fd
	test r8, r8
	jne .L12430c
.L1240fd:
	test rbx, rbx
	je .L124134
	lea rax, [rbp - 28]
	mov esi, edx
	mov rdx, rax
	call drflac__read_int32
	test eax, eax
	je .L12419b
	test r14d, r14d
	je .L12424b
	mov eax, dword ptr [rbp - 28]
	mov ecx, r14d
	cmp r14d, 4
	jae .L1241a2
	xor edx, edx
	jmp .L124240
.L124134:
	test edx, edx
	je .L12432e
	cmp edx, 65
	jae .L124350
	lea rax, [rbp - 40]
	mov r15, rdx
	mov esi, edx
	mov rbx, r8
	mov rdx, rax
	call drflac__read_uint64
	test eax, eax
	je .L12419b
	mov rcx, qword ptr [rbp - 40]
	cmp r15d, 64
	je .L12417a
	lea eax, [r15 - 1]
	bt rcx, rax
	sbb rax, rax
	shlx rax, rax, r15
	or rcx, rax
.L12417a:
	mov rdx, rbx
	mov eax, 1
	test r14d, r14d
	je .L1242dc
	mov esi, r14d
	cmp r14d, 4
	jae .L1241b0
	xor edi, edi
	jmp .L1242d0
.L12419b:
	xor eax, eax
	jmp .L1242dc
.L1241a2:
	vmovd xmm0, eax
	cmp r14d, 32
	jae .L1241c6
	xor edx, edx
	jmp .L124209
.L1241b0:
	vmovq xmm0, rcx
	cmp r14d, 16
	jae .L124255
	xor edi, edi
	jmp .L12429e
.L1241c6:
	mov esi, ecx
	mov edx, ecx
	vpbroadcastd ymm1, xmm0
	xor edi, edi
	shr esi, 5
	and edx, 65504
	shl rsi, 7
	.byte 0x66,0x90
.L1241e0:
	vmovdqu ymmword ptr [rbx + rdi], ymm1
	vmovdqu ymmword ptr [rbx + rdi + 32], ymm1
	vmovdqu ymmword ptr [rbx + rdi + 64], ymm1
	vmovdqu ymmword ptr [rbx + rdi + 96], ymm1
	sub rdi, -128
	cmp rsi, rdi
	jne .L1241e0
	cmp edx, ecx
	je .L12424b
	test cl, 28
	je .L124240
.L124209:
	mov rsi, rdx
	mov edx, ecx
	vpbroadcastd xmm0, xmm0
	and edx, 65532
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L124220:
	vmovdqu xmmword ptr [rbx + 4*rsi], xmm0
	add rsi, 4
	cmp rdx, rsi
	jne .L124220
	cmp edx, ecx
	je .L12424b
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L124240:
	mov dword ptr [rbx + 4*rdx], eax
	inc rdx
	cmp rcx, rdx
	jne .L124240
.L12424b:
	mov eax, 1
	jmp .L1242dc
.L124255:
	mov r8d, esi
	mov edi, esi
	vpbroadcastq ymm1, xmm0
	xor r9d, r9d
	shr r8d, 4
	and edi, 65520
	shl r8, 7
.L124270:
	vmovdqu ymmword ptr [rdx + r9], ymm1
	vmovdqu ymmword ptr [rdx + r9 + 32], ymm1
	vmovdqu ymmword ptr [rdx + r9 + 64], ymm1
	vmovdqu ymmword ptr [rdx + r9 + 96], ymm1
	sub r9, -128
	cmp r8, r9
	jne .L124270
	cmp edi, esi
	je .L1242dc
	test sil, 12
	je .L1242d0
.L12429e:
	mov r8, rdi
	mov edi, esi
	vpbroadcastq ymm0, xmm0
	and edi, 65532
	.byte 0x66,0x90
.L1242b0:
	vmovdqu ymmword ptr [rdx + 8*r8], ymm0
	add r8, 4
	cmp rdi, r8
	jne .L1242b0
	cmp edi, esi
	je .L1242dc
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1242d0:
	mov qword ptr [rdx + 8*rdi], rcx
	inc rdi
	cmp rsi, rdi
	jne .L1242d0
.L1242dc:
	add rsp, 24
	pop rbx
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
.L1242ea:
	lea rdi, [rip + aDrflacDecodeSa]
	lea rsi, [rip + aToolsAirplayRx_2]
	lea rcx, [rip + aPdecodedsample_1]
	mov edx, 5185
	.byte 0x67,0xe8,0xe6,0xf1,0xf4,0xff
	ud2
.L12430c:
	lea rdi, [rip + aDrflacDecodeSa]
	lea rsi, [rip + aToolsAirplayRx_2]
	lea rcx, [rip + aPdecodedsample_2]
	mov edx, 5186
	.byte 0x67,0xe8,0xc4,0xf1,0xf4,0xff
	ud2
.L12432e:
	lea rdi, [rip + aDrflacReadInt6]
	lea rsi, [rip + aToolsAirplayRx_2]
	lea rcx, [rip + aBitcount0]
	mov edx, 2474
	.byte 0x67,0xe8,0xa2,0xf1,0xf4,0xff
	ud2
.L124350:
	lea rdi, [rip + aDrflacReadInt6]
	lea rsi, [rip + aToolsAirplayRx_2]
	lea rcx, [rip + aBitcount64]
	mov edx, 2475
	.byte 0x67,0xe8,0x80,0xf1,0xf4,0xff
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
	.size drflac__decode_samples__constant, . - drflac__decode_samples__constant
.endif

// Reads an uncompressed subframe.
.ifndef FROM_C_drflac__decode_samples__verbatim
	.section .text.drflac__decode_samples__verbatim,"ax",@progbits
	.globl drflac__decode_samples__verbatim
	.type drflac__decode_samples__verbatim,@function
drflac__decode_samples__verbatim:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov rax, rcx
	or rax, r8
	je .L1244e0
	mov r12, r8
	mov r13, rcx
	mov ebx, edx
	mov r14, rdi
	test rcx, rcx
	je .L1243b6
	test r12, r12
	jne .L124502
.L1243b6:
	test r13, r13
	je .L1243f0
	mov eax, 1
	test esi, esi
	je .L12446b
	mov r15d, esi
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L1243d0:
	mov rdi, r14
	mov esi, ebx
	mov rdx, r13
	call drflac__read_int32
	test eax, eax
	je .L124469
	add r13, 4
	dec r15
	jne .L1243d0
	jmp .L124462
.L1243f0:
	test esi, esi
	je .L124462
	lea eax, [rbx - 1]
	mov r15d, esi
	xor r13d, r13d
	mov qword ptr [rbp - 56], rax
	mov eax, ebx
	mov qword ptr [rbp - 48], rax
	jmp .L12441c
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L124410:
	mov qword ptr [r12 + 8*r13], rax
	inc r13
	cmp r15, r13
	je .L124462
.L12441c:
	test r12, r12
	je .L1244be
	test ebx, ebx
	je .L12449c
	cmp ebx, 65
	jae .L12447a
	mov rdi, r14
	mov esi, ebx
	lea rdx, [rbp - 64]
	call drflac__read_uint64
	test eax, eax
	je .L124469
	mov rax, qword ptr [rbp - 64]
	cmp ebx, 64
	je .L124410
	mov rcx, qword ptr [rbp - 56]
	mov rdx, qword ptr [rbp - 48]
	bt rax, rcx
	sbb rcx, rcx
	shlx rcx, rcx, rdx
	or rax, rcx
	jmp .L124410
.L124462:
	mov eax, 1
	jmp .L12446b
.L124469:
	xor eax, eax
.L12446b:
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L12447a:
	lea rdi, [rip + aDrflacReadInt6]
	lea rsi, [rip + aToolsAirplayRx_2]
	lea rcx, [rip + aBitcount64]
	mov edx, 2475
	.byte 0x67,0xe8,0x56,0xf0,0xf4,0xff
	ud2
.L12449c:
	lea rdi, [rip + aDrflacReadInt6]
	lea rsi, [rip + aToolsAirplayRx_2]
	lea rcx, [rip + aBitcount0]
	mov edx, 2474
	.byte 0x67,0xe8,0x34,0xf0,0xf4,0xff
	ud2
.L1244be:
	lea rdi, [rip + aDrflacReadInt6]
	lea rsi, [rip + aToolsAirplayRx_2]
	lea rcx, [rip + aPresultoutVoid]
	mov edx, 2473
	.byte 0x67,0xe8,0x12,0xf0,0xf4,0xff
	ud2
.L1244e0:
	lea rdi, [rip + aDrflacDecodeSa_0]
	lea rsi, [rip + aToolsAirplayRx_2]
	lea rcx, [rip + aPdecodedsample_1]
	mov edx, 5219
	.byte 0x67,0xe8,0xf0,0xef,0xf4,0xff
	ud2
.L124502:
	lea rdi, [rip + aDrflacDecodeSa_0]
	lea rsi, [rip + aToolsAirplayRx_2]
	lea rcx, [rip + aPdecodedsample_2]
	mov edx, 5220
	.byte 0x67,0xe8,0xce,0xef,0xf4,0xff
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
	.size drflac__decode_samples__verbatim, . - drflac__decode_samples__verbatim
.endif

// Decodes a fixed predictor subframe.
.ifndef FROM_C_drflac__decode_samples__fixed
	.section .text.drflac__decode_samples__fixed,"ax",@progbits
	.globl drflac__decode_samples__fixed
	.type drflac__decode_samples__fixed,@function
drflac__decode_samples__fixed:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	mov rax, r8
	or rax, r9
	je .L1246e0
	mov r14, r9
	mov r12d, edx
	mov r13, rdi
	test r8, r8
	je .L124564
	test r14, r14
	jne .L124702
.L124564:
	mov dword ptr [rbp - 48], esi
	mov qword ptr [rbp - 56], r8
	mov dword ptr [rbp - 44], ecx
	test r8, r8
	je .L1245b1
	test cl, cl
	je .L12462e
	movzx ebx, byte ptr [rbp - 44]
	mov r15, qword ptr [rbp - 56]
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L124590:
	mov rdi, r13
	mov esi, r12d
	mov rdx, r15
	call drflac__read_int32
	test eax, eax
	je .L124669
	add r15, 4
	dec rbx
	jne .L124590
	jmp .L12462e
.L1245b1:
	test cl, cl
	je .L12462e
	movzx r15d, byte ptr [rbp - 44]
	lea eax, [r12 - 1]
	xor ebx, ebx
	mov qword ptr [rbp - 72], rax
	mov eax, r12d
	mov qword ptr [rbp - 64], rax
	jmp .L1245dc
	.byte 0x66,0x90
.L1245d0:
	mov qword ptr [r14 + 8*rbx], rax
	inc rbx
	cmp r15, rbx
	je .L12462e
.L1245dc:
	test r14, r14
	je .L12469c
	test r12d, r12d
	je .L1246be
	cmp r12d, 65
	jae .L12467a
	mov rdi, r13
	mov esi, r12d
	lea rdx, [rbp - 80]
	call drflac__read_uint64
	test eax, eax
	je .L124669
	mov rax, qword ptr [rbp - 80]
	cmp r12d, 64
	je .L1245d0
	mov rcx, qword ptr [rbp - 72]
	mov rdx, qword ptr [rbp - 64]
	bt rax, rcx
	sbb rcx, rcx
	shlx rcx, rcx, rdx
	or rax, rcx
	jmp .L1245d0
.L12462e:
	movzx ecx, byte ptr [rbp - 44]
	lea r10, [rip + flac_fixed_coefficients]
	mov eax, ecx
	shl eax, 4
	add r10, rax
	sub rsp, 8
	mov edx, dword ptr [rbp - 48]
	mov rdi, r13
	mov esi, r12d
	xor r8d, r8d
	mov r9d, 4
	push r14
	push qword ptr [rbp - 56]
	push r10
	call drflac__decode_samples_with_residual
	add rsp, 72
	jmp .L12466f
.L124669:
	xor eax, eax
	add rsp, 40
.L12466f:
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L12467a:
	lea rdi, [rip + aDrflacReadInt6]
	lea rsi, [rip + aToolsAirplayRx_2]
	lea rcx, [rip + aBitcount64]
	mov edx, 2475
	.byte 0x67,0xe8,0x56,0xee,0xf4,0xff
	ud2
.L12469c:
	lea rdi, [rip + aDrflacReadInt6]
	lea rsi, [rip + aToolsAirplayRx_2]
	lea rcx, [rip + aPresultoutVoid]
	mov edx, 2473
	.byte 0x67,0xe8,0x34,0xee,0xf4,0xff
	ud2
.L1246be:
	lea rdi, [rip + aDrflacReadInt6]
	lea rsi, [rip + aToolsAirplayRx_2]
	lea rcx, [rip + aBitcount0]
	mov edx, 2474
	.byte 0x67,0xe8,0x12,0xee,0xf4,0xff
	ud2
.L1246e0:
	lea rdi, [rip + aDrflacDecodeSa_1]
	lea rsi, [rip + aToolsAirplayRx_2]
	lea rcx, [rip + aPdecodedsample_1]
	mov edx, 5251
	.byte 0x67,0xe8,0xf0,0xed,0xf4,0xff
	ud2
.L124702:
	lea rdi, [rip + aDrflacDecodeSa_1]
	lea rsi, [rip + aToolsAirplayRx_2]
	lea rcx, [rip + aPdecodedsample_2]
	mov edx, 5252
	.byte 0x67,0xe8,0xce,0xed,0xf4,0xff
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
	.size drflac__decode_samples__fixed, . - drflac__decode_samples__fixed
.endif

// Decodes a linear prediction subframe.
.ifndef FROM_C_drflac__decode_samples__lpc
	.section .text.drflac__decode_samples__lpc,"ax",@progbits
	.globl drflac__decode_samples__lpc
	.type drflac__decode_samples__lpc,@function
drflac__decode_samples__lpc:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 168
	mov rax, r8
	or rax, r9
	je .L1249b4
	mov r14, r9
	mov r12d, edx
	mov r13, rdi
	test r8, r8
	je .L124767
	test r14, r14
	jne .L1249d6
.L124767:
	mov dword ptr [rbp - 68], esi
	mov qword ptr [rbp - 80], r8
	mov dword ptr [rbp - 48], ecx
	test r8, r8
	je .L1247b4
	test cl, cl
	je .L124848
	movzx ebx, byte ptr [rbp - 48]
	mov r15, qword ptr [rbp - 80]
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L124790:
	mov rdi, r13
	mov esi, r12d
	mov rdx, r15
	call drflac__read_int32
	test eax, eax
	je .L124938
	add r15, 4
	dec rbx
	jne .L124790
	jmp .L124848
.L1247b4:
	test cl, cl
	je .L124848
	movzx ebx, byte ptr [rbp - 48]
	lea eax, [r12 - 1]
	xor r15d, r15d
	mov qword ptr [rbp - 56], rax
	mov eax, r12d
	mov qword ptr [rbp - 64], rax
	jmp .L1247ec
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1247e0:
	mov qword ptr [r14 + 8*r15], rax
	inc r15
	cmp rbx, r15
	je .L124848
.L1247ec:
	test r14, r14
	je .L124992
	test r12d, r12d
	je .L124970
	cmp r12d, 65
	jae .L12494e
	mov rdi, r13
	mov esi, r12d
	lea rdx, [rbp - 208]
	call drflac__read_uint64
	test eax, eax
	je .L124938
	mov rax, qword ptr [rbp - 208]
	cmp r12d, 64
	je .L1247e0
	mov rcx, qword ptr [rbp - 56]
	mov rdx, qword ptr [rbp - 64]
	bt rax, rcx
	sbb rcx, rcx
	shlx rcx, rcx, rdx
	or rax, rcx
	jmp .L1247e0
.L124848:
	lea rdx, [rbp - 41]
	mov rdi, r13
	mov esi, 4
	call drflac__read_uint8
	xor ecx, ecx
	test eax, eax
	je .L12493a
	movzx ebx, byte ptr [rbp - 41]
	cmp bl, 15
	je .L12493a
	lea r15, [rbp - 208]
	mov rdi, r13
	mov esi, 5
	mov rdx, r15
	call drflac__read_int32
	test eax, eax
	je .L124938
	mov eax, dword ptr [rbp - 208]
	test al, al
	js .L124938
	inc bl
	cmp byte ptr [rbp - 48], 0
	vxorps xmm0, xmm0, xmm0
	mov dword ptr [rbp - 64], eax
	movzx eax, bl
	vmovups ymmword ptr [rbp - 112], ymm0
	vmovups ymmword ptr [rbp - 144], ymm0
	vmovups ymmword ptr [rbp - 176], ymm0
	vmovups ymmword ptr [rbp - 208], ymm0
	mov dword ptr [rbp - 56], eax
	je .L1248fe
	movzx ebx, byte ptr [rbp - 48]
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1248e0:
	mov esi, dword ptr [rbp - 56]
	mov rdi, r13
	mov rdx, r15
	vzeroupper
	call drflac__read_int32
	test eax, eax
	je .L124938
	add r15, 4
	dec rbx
	jne .L1248e0
.L1248fe:
	mov r8d, dword ptr [rbp - 64]
	movzx ecx, byte ptr [rbp - 48]
	and r8d, 127
	sub rsp, 8
	mov edx, dword ptr [rbp - 68]
	mov r9d, dword ptr [rbp - 56]
	lea rax, [rbp - 208]
	mov rdi, r13
	mov esi, r12d
	push r14
	push qword ptr [rbp - 80]
	push rax
	vzeroupper
	call drflac__decode_samples_with_residual
	add rsp, 32
	mov ecx, eax
	jmp .L12493a
.L124938:
	xor ecx, ecx
.L12493a:
	mov eax, ecx
	add rsp, 168
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L12494e:
	lea rdi, [rip + aDrflacReadInt6]
	lea rsi, [rip + aToolsAirplayRx_2]
	lea rcx, [rip + aBitcount64]
	mov edx, 2475
	.byte 0x67,0xe8,0x82,0xeb,0xf4,0xff
	ud2
.L124970:
	lea rdi, [rip + aDrflacReadInt6]
	lea rsi, [rip + aToolsAirplayRx_2]
	lea rcx, [rip + aBitcount0]
	mov edx, 2474
	.byte 0x67,0xe8,0x60,0xeb,0xf4,0xff
	ud2
.L124992:
	lea rdi, [rip + aDrflacReadInt6]
	lea rsi, [rip + aToolsAirplayRx_2]
	lea rcx, [rip + aPresultoutVoid]
	mov edx, 2473
	.byte 0x67,0xe8,0x3e,0xeb,0xf4,0xff
	ud2
.L1249b4:
	lea rdi, [rip + aDrflacDecodeSa_2]
	lea rsi, [rip + aToolsAirplayRx_2]
	lea rcx, [rip + aPdecodedsample_1]
	mov edx, 5283
	.byte 0x67,0xe8,0x1c,0xeb,0xf4,0xff
	ud2
.L1249d6:
	lea rdi, [rip + aDrflacDecodeSa_2]
	lea rsi, [rip + aToolsAirplayRx_2]
	lea rcx, [rip + aPdecodedsample_2]
	mov edx, 5284
	.byte 0x67,0xe8,0xfa,0xea,0xf4,0xff
	ud2
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size drflac__decode_samples__lpc, . - drflac__decode_samples__lpc
.endif

// Refills the bit cache and updates the CRC.
.ifndef FROM_C_drflac__reload_cache
	.section .text.drflac__reload_cache,"ax",@progbits
	.globl drflac__reload_cache
	.type drflac__reload_cache,@function
drflac__reload_cache:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	movzx ecx, word ptr [rdi + 4160]
	mov edx, dword ptr [rdi + 4176]
	cmp rdx, 7
	ja .L124bbe
	lea rsi, [rip + jpt_124A33]
	mov rax, qword ptr [rdi + 4168]
	movsxd rdx, dword ptr [rsi + 4*rdx]
	add rdx, rsi
	jmp rdx
	movzx esi, cx
	mov rdx, rax
	mov ebx, ecx
	lea rcx, [rip + flac_data_3483ab0]
	shr rdx, 56
	shr esi, 8
	shl ebx, 8
	xor esi, edx
	movzx edx, word ptr [rcx + 2*rsi]
	mov rsi, rax
	shr rsi, 48
	xor ebx, edx
	shl edx, 8
	movzx ebx, bh
	xor esi, ebx
	movzx esi, sil
	movzx ebx, word ptr [rcx + 2*rsi]
	mov rsi, rax
	shr rsi, 40
	xor edx, ebx
	shl ebx, 8
	movzx edx, dh
	xor esi, edx
	movzx edx, sil
	mov rsi, rax
	movzx edx, word ptr [rcx + 2*rdx]
	shr rsi, 32
	xor ebx, edx
	shl edx, 8
	movzx ebx, bh
	xor esi, ebx
	movzx esi, sil
	movzx ebx, word ptr [rcx + 2*rsi]
	mov esi, eax
	shr esi, 24
	xor edx, ebx
	shl ebx, 8
	movzx edx, dh
	xor edx, esi
	mov esi, eax
	movzx edx, word ptr [rcx + 2*rdx]
	shr esi, 16
	xor ebx, edx
	shl edx, 8
	movzx ebx, bh
	xor edx, eax
	xor ebx, esi
	movzx esi, bl
	movzx ebx, word ptr [rcx + 2*rsi]
	xor edx, ebx
	shl ebx, 8
	movzx edx, dh
	movzx edx, word ptr [rcx + 2*rdx]
	xor ebx, edx
	shl edx, 8
	movzx esi, bh
	xor esi, eax
	movzx eax, sil
	xor dx, word ptr [rcx + 2*rax]
	mov word ptr [rdi + 4160], dx
	jmp .L124bcf
	movzx esi, cx
	mov rdx, rax
	shl ecx, 8
	shr rdx, 48
	shr esi, 8
	xor edx, esi
	lea rsi, [rip + flac_data_3483ab0]
	movzx edx, dl
	xor cx, word ptr [rsi + 2*rdx]
	movzx esi, cx
	mov rdx, rax
	shl ecx, 8
	shr rdx, 40
	shr esi, 8
	xor edx, esi
	lea rsi, [rip + flac_data_3483ab0]
	movzx edx, dl
	xor cx, word ptr [rsi + 2*rdx]
	movzx esi, cx
	mov rdx, rax
	shl ecx, 8
	shr rdx, 32
	shr esi, 8
	xor edx, esi
	lea rsi, [rip + flac_data_3483ab0]
	movzx edx, dl
	xor cx, word ptr [rsi + 2*rdx]
	movzx esi, cx
	mov edx, eax
	lea r8, [rip + flac_data_3483ab0]
	shl ecx, 8
	shr edx, 24
	shr esi, 8
	xor esi, edx
	xor cx, word ptr [r8 + 2*rsi]
	movzx esi, cx
	mov edx, eax
	lea r8, [rip + flac_data_3483ab0]
	shl ecx, 8
	shr edx, 16
	shr esi, 8
	xor esi, edx
	movzx edx, sil
	xor cx, word ptr [r8 + 2*rdx]
	mov edx, eax
	lea rsi, [rip + flac_data_3483ab0]
	xor edx, ecx
	shl ecx, 8
	movzx edx, dh
	xor cx, word ptr [rsi + 2*rdx]
	movzx edx, cx
	shl ecx, 8
	shr edx, 8
	xor eax, edx
	lea rdx, [rip + flac_data_3483ab0]
	movzx eax, al
	xor cx, word ptr [rdx + 2*rax]
.L124bbe:
	mov word ptr [rdi + 4160], cx
	mov dword ptr [rdi + 4176], 0
.L124bcf:
	mov eax, dword ptr [rdi + 48]
	cmp rax, 511
	ja .L124c03
	lea ecx, [rax + 1]
	lea rbx, [rdi + 8*rax + 56]
	mov dword ptr [rdi + 48], ecx
.L124be5:
	mov rax, qword ptr [rbx]
	movbe qword ptr [rdi + 4152], rax
	mov dword ptr [rdi + 52], 0
	movbe qword ptr [rdi + 4168], rax
	jmp .L124c60
.L124c03:
	mov rcx, qword ptr [rdi + 32]
	test rcx, rcx
	je .L124c6d
	cmp rcx, 8
	jae .L124e40
.L124c16:
	shl ecx, 3
	mov eax, 64
	mov rsi, -1
	sub eax, ecx
	shrx rsi, rsi, rcx
	neg ecx
	mov dword ptr [rdi + 52], eax
	shr eax, 3
	movbe rdx, qword ptr [rdi + 40]
	andn rdx, rsi, rdx
	shrx rcx, rdx, rcx
	mov qword ptr [rdi + 4152], rdx
	mov qword ptr [rdi + 32], 0
	mov qword ptr [rdi + 4168], rcx
	mov dword ptr [rdi + 4176], eax
.L124c60:
	mov eax, 1
.L124c65:
	pop rbx
	pop r14
	pop rbp
	vzeroupper
	ret
.L124c6d:
	mov rax, qword ptr [rdi + 24]
	lea rbx, [rdi + 56]
	mov rcx, rdi
	mov edx, 4096
	mov rsi, rbx
	mov r14, rcx
	mov rdi, rax
	call qword ptr [rcx]
	cmp rax, 4096
	jne .L124ca0
	mov rdi, r14
	mov dword ptr [r14 + 48], 1
	jmp .L124be5
.L124ca0:
	mov rdx, rax
	mov rcx, rax
	mov rdi, r14
	shr rdx, 3
	and rcx, 7
	mov qword ptr [r14 + 32], rcx
	je .L124cd1
	mov rsi, qword ptr [rdi + 8*rdx + 56]
	mov qword ptr [rdi + 40], rsi
	test rdx, rdx
	jne .L124cda
	mov dword ptr [rdi + 48], 512
	jmp .L124c16
.L124cd1:
	test rdx, rdx
	je .L124e22
.L124cda:
	mov ecx, 512
	mov r8, rax
	mov r9, rdx
	sub rcx, rdx
	cmp rax, 32
	setb sil
	and r8, -128
	cmp r8, 4096
	sete r8b
	or r8b, sil
	jne .L124dde
	movabs rsi, 2305843009213693936
	cmp rax, 128
	jae .L124d1f
	xor r8d, r8d
	jmp .L124d9d
.L124d1f:
	mov r10, rax
	mov r8, rdx
	lea r9, [rdi + 8*rdx + 24]
	xor r11d, r11d
	shr r10, 7
	and r8, rsi
	shl r10, 4
	neg r10
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L124d40:
	vmovups ymm0, ymmword ptr [r9 + 8*r11 - 96]
	vmovups ymm1, ymmword ptr [r9 + 8*r11 - 64]
	vmovups ymm2, ymmword ptr [r9 + 8*r11 - 32]
	vmovups ymm3, ymmword ptr [r9 + 8*r11]
	vmovups ymmword ptr [rdi + 8*r11 + 4120], ymm3
	vmovups ymmword ptr [rdi + 8*r11 + 4088], ymm2
	vmovups ymmword ptr [rdi + 8*r11 + 4056], ymm1
	vmovups ymmword ptr [rdi + 8*r11 + 4024], ymm0
	add r11, -16
	cmp r10, r11
	jne .L124d40
	cmp rdx, r8
	.byte 0x0f,0x84,0x7c,0x00,0x00,0x00
	test al, 96
	je .L124e37
.L124d9d:
	shr rax, 5
	mov r9d, edx
	add rsi, 12
	lea r10, [rdi + 8*rdx + 24]
	neg r8
	shl rax, 2
	and rsi, rdx
	and r9d, 3
	neg rax
	.byte 0x66,0x90
.L124dc0:
	vmovups ymm0, ymmword ptr [r10 + 8*r8]
	vmovups ymmword ptr [rdi + 8*r8 + 4120], ymm0
	add r8, -4
	cmp rax, r8
	jne .L124dc0
	cmp rdx, rsi
	je .L124e11
.L124dde:
	shl rdx, 3
	mov rax, rdi
	sub rax, rdx
	mov rdx, r9
	add rax, 4144
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L124e00:
	mov rsi, qword ptr [rdi + 8*r9 + 48]
	dec rdx
	mov qword ptr [rax + 8*r9], rsi
	mov r9, rdx
	jne .L124e00
.L124e11:
	lea eax, [rcx + 1]
	mov dword ptr [rdi + 48], eax
	mov eax, ecx
	lea rbx, [rbx + 8*rax]
	jmp .L124be5
.L124e22:
	movabs rax, 274877907456
	mov qword ptr [rdi + 48], rax
	xor eax, eax
	jmp .L124c65
.L124e37:
	mov r9d, edx
	and r9d, 15
	jmp .L124dde
.L124e40:
	lea rdi, [rip + aDrflacReloadCa]
	lea rsi, [rip + aToolsAirplayRx_2]
	lea rcx, [rip + aBytesreadSizeo]
	mov edx, 2327
	.byte 0x67,0xe8,0x90,0xe6,0xf4,0xff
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
	.size drflac__reload_cache, . - drflac__reload_cache
.endif

// Reads a signed value of up to 32 bits.
.ifndef FROM_C_drflac__read_int32
	.section .text.drflac__read_int32,"ax",@progbits
	.globl drflac__read_int32
	.type drflac__read_int32,@function
drflac__read_int32:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	test esi, esi
	je .L124fd3
	mov r14d, esi
	cmp esi, 33
	jae .L124ff5
	mov ecx, dword ptr [rdi + 52]
	mov rbx, rdx
	mov r15, rdi
	cmp ecx, 64
	jne .L124eb4
	mov rdi, r15
	call drflac__reload_cache
	test eax, eax
	je .L124fc2
	mov ecx, dword ptr [r15 + 52]
.L124eb4:
	mov r12d, ecx
	mov r13d, 64
	mov eax, r14d
	sub r13, r12
	cmp r13, rax
	jae .L124f6d
	mov qword ptr [rbp - 48], rbx
	cmp r12d, 64
	je .L125017
	mov rax, -1
	mov rdi, r15
	shrx rax, rax, r13
	andn rbx, rax, qword ptr [r15 + 4152]
	call drflac__reload_cache
	mov ecx, eax
	xor eax, eax
	test ecx, ecx
	je .L124fc4
	mov edx, dword ptr [r15 + 52]
	mov ecx, r14d
	mov edi, 64
	sub ecx, r13d
	mov esi, ecx
	sub rdi, rdx
	cmp rdi, rsi
	jb .L124fc4
	mov r8, qword ptr [r15 + 4152]
	shrx rax, rbx, r12
	mov r9d, esi
	mov rbx, qword ptr [rbp - 48]
	neg sil
	add edx, ecx
	shlx edi, eax, ecx
	mov rax, -1
	mov dword ptr [r15 + 52], edx
	shrx rax, rax, r9
	andn rax, rax, r8
	shlx rcx, r8, r9
	shrx rax, rax, rsi
	mov qword ptr [r15 + 4152], rcx
	or eax, edi
	cmp r14d, 32
	jne .L124fa7
	jmp .L124fb9
.L124f6d:
	mov rcx, qword ptr [r15 + 4152]
	mov edx, eax
	mov rsi, -1
	add r12d, r14d
	neg al
	shrx rsi, rsi, rdx
	mov dword ptr [r15 + 52], r12d
	andn rsi, rsi, rcx
	shlx rcx, rcx, rdx
	shrx rax, rsi, rax
	mov qword ptr [r15 + 4152], rcx
	cmp r14d, 32
	je .L124fb9
.L124fa7:
	lea ecx, [r14 - 1]
	bt eax, ecx
	sbb ecx, ecx
	shlx ecx, ecx, r14d
	or ecx, eax
	mov eax, ecx
.L124fb9:
	mov dword ptr [rbx], eax
	mov eax, 1
	jmp .L124fc4
.L124fc2:
	xor eax, eax
.L124fc4:
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L124fd3:
	lea rdi, [rip + aDrflacReadInt3]
	lea rsi, [rip + aToolsAirplayRx_2]
	lea rcx, [rip + aBitcount0]
	mov edx, 2424
	.byte 0x67,0xe8,0xfd,0xe4,0xf4,0xff
	ud2
.L124ff5:
	lea rdi, [rip + aDrflacReadInt3]
	lea rsi, [rip + aToolsAirplayRx_2]
	lea rcx, [rip + aBitcount32]
	mov edx, 2425
	.byte 0x67,0xe8,0xdb,0xe4,0xf4,0xff
	ud2
.L125017:
	lea rdi, [rip + aDrflacReadUint]
	lea rsi, [rip + aToolsAirplayRx_2]
	lea rcx, [rip + aBitcounthi0]
	mov edx, 2399
	.byte 0x67,0xe8,0xb9,0xe4,0xf4,0xff
	ud2
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size drflac__read_int32, . - drflac__read_int32
.endif

// Reads up to 64 bits.
.ifndef FROM_C_drflac__read_uint64
	.section .text.drflac__read_uint64,"ax",@progbits
	.globl drflac__read_uint64
	.type drflac__read_uint64,@function
drflac__read_uint64:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	test esi, esi
	je .L1252b5
	mov rbx, rdx
	mov r15d, esi
	mov r14, rdi
	cmp esi, 32
	jbe .L12514c
	mov ecx, dword ptr [r14 + 52]
	cmp ecx, 64
	jne .L125088
	mov rdi, r14
	call drflac__reload_cache
	test eax, eax
	je .L1252a4
	mov ecx, dword ptr [r14 + 52]
.L125088:
	add r15d, -32
	mov r13d, ecx
	mov r12d, 64
	mov eax, r15d
	sub r12, r13
	cmp r12, rax
	jae .L12515b
	mov qword ptr [rbp - 48], rbx
	cmp r13d, 64
	je .L1252d7
	mov rax, -1
	mov rdi, r14
	shrx rax, rax, r12
	andn rbx, rax, qword ptr [r14 + 4152]
	call drflac__reload_cache
	mov ecx, eax
	xor eax, eax
	test ecx, ecx
	je .L1252a6
	mov ecx, dword ptr [r14 + 52]
	mov esi, 64
	sub r15d, r12d
	mov edx, r15d
	sub rsi, rcx
	cmp rsi, rdx
	jb .L1252a6
	mov rsi, qword ptr [r14 + 4152]
	mov edi, edx
	mov r8, -1
	shrx rax, rbx, r13
	mov rbx, qword ptr [rbp - 48]
	neg dl
	add ecx, r15d
	shrx r8, r8, rdi
	shlx eax, eax, r15d
	mov r15d, 32
	mov r13d, ecx
	mov dword ptr [r14 + 52], ecx
	andn r8, r8, rsi
	shrx r12, r8, rdx
	shlx rdx, rsi, rdi
	or r12d, eax
	mov qword ptr [r14 + 4152], rdx
	cmp r13d, 64
	je .L12519b
	jmp .L1251af
.L12514c:
	mov r13d, dword ptr [r14 + 52]
	xor r12d, r12d
	cmp r13d, 64
	je .L12519b
	jmp .L1251af
.L12515b:
	mov rcx, qword ptr [r14 + 4152]
	mov edx, eax
	mov rsi, -1
	add r13d, r15d
	neg al
	mov r15d, 32
	shrx rsi, rsi, rdx
	mov dword ptr [r14 + 52], r13d
	andn rsi, rsi, rcx
	shlx rcx, rcx, rdx
	shrx r12, rsi, rax
	mov qword ptr [r14 + 4152], rcx
	cmp r13d, 64
	jne .L1251af
.L12519b:
	mov rdi, r14
	call drflac__reload_cache
	test eax, eax
	je .L1252a4
	mov r13d, dword ptr [r14 + 52]
.L1251af:
	mov qword ptr [rbp - 48], rbx
	mov r13d, r13d
	mov ebx, 64
	mov eax, r15d
	sub rbx, r13
	cmp rbx, rax
	jae .L125259
	cmp r13d, 64
	je .L1252d7
	mov rax, -1
	mov rdi, r14
	shrx rax, rax, rbx
	andn rax, rax, qword ptr [r14 + 4152]
	mov qword ptr [rbp - 56], rax
	call drflac__reload_cache
	mov ecx, eax
	xor eax, eax
	test ecx, ecx
	je .L1252a6
	mov ecx, dword ptr [r14 + 52]
	mov esi, 64
	sub r15d, ebx
	mov edx, r15d
	sub rsi, rcx
	cmp rsi, rdx
	jb .L1252a6
	shrx rax, qword ptr [rbp - 56], r13
	mov rdi, qword ptr [r14 + 4152]
	mov r8d, edx
	neg dl
	add ecx, r15d
	mov dword ptr [r14 + 52], ecx
	shlx rcx, rdi, r8
	shlx esi, eax, r15d
	mov rax, -1
	shrx rax, rax, r8
	andn rax, rax, rdi
	shrx rax, rax, rdx
	or eax, esi
	jmp .L125286
.L125259:
	mov rcx, qword ptr [r14 + 4152]
	mov edx, eax
	mov rsi, -1
	add r13d, r15d
	neg al
	shrx rsi, rsi, rdx
	mov dword ptr [r14 + 52], r13d
	andn rsi, rsi, rcx
	shlx rcx, rcx, rdx
	shrx rax, rsi, rax
.L125286:
	mov rdx, qword ptr [rbp - 48]
	shl r12, 32
	mov eax, eax
	mov qword ptr [r14 + 4152], rcx
	or rax, r12
	mov qword ptr [rdx], rax
	mov eax, 1
	jmp .L1252a6
.L1252a4:
	xor eax, eax
.L1252a6:
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L1252b5:
	lea rdi, [rip + aDrflacReadUint_0]
	lea rsi, [rip + aToolsAirplayRx_2]
	lea rcx, [rip + aBitcount0]
	mov edx, 2449
	.byte 0x67,0xe8,0x1b,0xe2,0xf4,0xff
	ud2
.L1252d7:
	lea rdi, [rip + aDrflacReadUint]
	lea rsi, [rip + aToolsAirplayRx_2]
	lea rcx, [rip + aBitcounthi0]
	mov edx, 2399
	.byte 0x67,0xe8,0xf9,0xe1,0xf4,0xff
	ud2
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size drflac__read_uint64, . - drflac__read_uint64
.endif

// Decodes the residual and applies prediction.
.ifndef FROM_C_drflac__decode_samples_with_residual
	.section .text.drflac__decode_samples_with_residual,"ax",@progbits
	.globl drflac__decode_samples_with_residual
	.type drflac__decode_samples_with_residual,@function
drflac__decode_samples_with_residual:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 248
	mov qword ptr [rbp - 240], r9
	mov dword ptr [rbp - 72], r8d
	mov qword ptr [rbp - 232], rsi
	test edx, edx
	je .L1267ce
	mov r12, qword ptr [rbp + 24]
	mov r15, qword ptr [rbp + 32]
	mov rax, r12
	or rax, r15
	je .L1267f0
	mov ebx, edx
	mov r13, rdi
	mov qword ptr [rbp - 64], rcx
	test r12, r12
	je .L125359
	test r15, r15
	jne .L126812
.L125359:
	lea rdx, [rbp - 51]
	mov rdi, r13
	mov esi, 2
	call drflac__read_uint8
	movzx ecx, byte ptr [rbp - 51]
	test eax, eax
	sete al
	cmp cl, 2
	mov byte ptr [rbp - 49], cl
	setae cl
	xor r14d, r14d
	or cl, al
	jne .L12676a
	lea rdx, [rbp - 50]
	mov rdi, r13
	mov esi, 4
	call drflac__read_uint8
	test eax, eax
	je .L12676a
	movzx edi, byte ptr [rbp - 50]
	mov rdx, qword ptr [rbp - 64]
	bzhi eax, ebx, edi
	shrx ecx, ebx, edi
	setne al
	mov dword ptr [rbp - 172], ecx
	sub ecx, edx
	setb sil
	mov dword ptr [rbp - 48], ecx
	or sil, al
	jne .L12676a
	mov r8d, edx
	xor eax, eax
	test r12, r12
	mov rsi, qword ptr [rbp - 232]
	mov r9d, 32
	mov r14d, edi
	mov dword ptr [rbp - 108], edi
	cmove rax, r8
	lea rbx, [r12 + 4*r8]
	mov qword ptr [rbp - 128], r8
	mov r10, r8
	lea rax, [r15 + 8*rax]
	cmove rbx, r12
	lzcnt ecx, edx
	mov r15, qword ptr [rbp + 16]
	mov qword ptr [rbp - 80], rax
	mov eax, 1
	sub r9d, ecx
	test edx, edx
	shlx r12d, eax, edi
	mov rax, qword ptr [rbp - 240]
	cmove r9d, edx
	lea ecx, [rsi - 1]
	neg r10
	mov qword ptr [rbp - 192], rcx
	mov qword ptr [rbp - 96], r10
	add eax, esi
	add r9d, eax
	mov rax, -1
	shlx rax, rax, rcx
	mov ecx, r8d
	mov dword ptr [rbp - 176], r9d
	mov qword ptr [rbp - 224], rax
	not rax
	and ecx, -4
	mov qword ptr [rbp - 216], rax
	mov eax, r8d
	neg rcx
	and eax, 240
	mov qword ptr [rbp - 200], rcx
	mov qword ptr [rbp - 184], rax
	mov eax, r8d
	and eax, 252
	mov qword ptr [rbp - 208], rax
	mov eax, r8d
	and eax, -16
	neg rax
	mov r8, rax
	mov eax, dword ptr [rbp - 72]
	mov qword ptr [rbp - 152], r8
	mov qword ptr [rbp - 160], rax
.L1254aa:
	test byte ptr [rbp - 49], 1
	mov byte ptr [rbp - 41], 0
	je .L125520
	mov rdi, r13
	mov esi, 5
	lea rdx, [rbp - 41]
	vzeroupper
	call drflac__read_uint8
	test eax, eax
	je .L126767
	movzx eax, byte ptr [rbp - 41]
	cmp al, 31
	je .L125544
.L1254d8:
	cmp al, -1
	je .L125548
	test rbx, rbx
	je .L125d81
	sub rsp, 8
	mov edx, dword ptr [rbp - 48]
	mov r9d, dword ptr [rbp - 72]
	mov rsi, qword ptr [rbp - 232]
	mov r8, qword ptr [rbp - 64]
	movzx ecx, al
	mov rdi, r13
	push rbx
	push r15
	push qword ptr [rbp - 240]
	call drflac__decode_samples_with_residual__rice
	add rsp, 32
	test eax, eax
	jne .L1258bc
	jmp .L126767
.L125520:
	mov rdi, r13
	mov esi, 4
	lea rdx, [rbp - 41]
	vzeroupper
	call drflac__read_uint8
	test eax, eax
	je .L126767
	movzx eax, byte ptr [rbp - 41]
	cmp al, 15
	jne .L1254d8
.L125544:
	mov byte ptr [rbp - 41], -1
.L125548:
	mov rdi, r13
	mov esi, 5
	lea rdx, [rbp - 42]
	mov dword ptr [rbp - 68], r12d
	mov qword ptr [rbp - 88], rbx
	mov byte ptr [rbp - 42], 0
	call drflac__read_uint8
	mov rdi, qword ptr [rbp - 64]
	test eax, eax
	je .L126767
	cmp qword ptr [rbp - 88], 0
	movzx esi, byte ptr [rbp - 42]
	mov dword ptr [rbp - 104], esi
	je .L1255a0
	cmp sil, 31
	ja .L126834
	cmp dword ptr [rbp - 48], 0
	je .L1258b0
	mov r12d, dword ptr [rbp - 48]
	mov r14, qword ptr [rbp - 88]
	jmp .L125aa8
.L1255a0:
	cmp dword ptr [rbp - 192], 33
	mov r8, qword ptr [rbp - 152]
	mov r10, qword ptr [rbp - 96]
	jae .L126856
	cmp sil, 32
	jae .L126878
	cmp dword ptr [rbp - 48], 0
	je .L1258b0
	mov rcx, qword ptr [rbp - 80]
	mov eax, dword ptr [rbp - 48]
	xor ebx, ebx
	lea r12, [rcx - 32]
	lea r14, [rcx - 8]
	mov qword ptr [rbp - 136], rax
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1255f0:
	mov dword ptr [rbp - 112], 0
	test esi, esi
	je .L125624
	mov rdi, r13
	lea rdx, [rbp - 112]
	vzeroupper
	call drflac__read_int32
	mov esi, dword ptr [rbp - 104]
	mov r10, qword ptr [rbp - 96]
	mov r8, qword ptr [rbp - 152]
	mov rdi, qword ptr [rbp - 64]
	test eax, eax
	je .L126767
.L125624:
	test edi, edi
	je .L125640
	cmp edi, 4
	jae .L125650
	xor edx, edx
	xor eax, eax
	jmp .L125837
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L125640:
	xor eax, eax
	jmp .L125857
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L125650:
	cmp edi, 16
	jae .L12565e
	xor ecx, ecx
	xor eax, eax
	jmp .L1257af
.L12565e:
	mov rdx, qword ptr [rbp - 128]
	vpxor xmm0, xmm0, xmm0
	lea rax, [r15 + 48]
	xor ecx, ecx
	vpxor xmm1, xmm1, xmm1
	vpxor xmm2, xmm2, xmm2
	vpxor xmm3, xmm3, xmm3
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L125680:
	vpermq ymm9, ymmword ptr [r12 + 8*rcx], 27
	vpmovsxdq ymm6, xmmword ptr [rax - 48]
	vpermq ymm10, ymmword ptr [r12 + 8*rcx - 32], 27
	vpmovsxdq ymm7, xmmword ptr [rax - 32]
	vpermq ymm11, ymmword ptr [r12 + 8*rcx - 64], 27
	vpmovsxdq ymm8, xmmword ptr [rax - 16]
	vpermq ymm5, ymmword ptr [r12 + 8*rcx - 96], 27
	vpmovsxdq ymm4, xmmword ptr [rax]
	add rcx, -16
	add rax, 64
	vpsrlq ymm13, ymm6, 32
	vpsrlq ymm12, ymm9, 32
	vpmuludq ymm13, ymm9, ymm13
	vpmuludq ymm12, ymm12, ymm6
	vpmuludq ymm6, ymm9, ymm6
	vpsrlq ymm9, ymm7, 32
	vpmuludq ymm9, ymm10, ymm9
	vpaddq ymm0, ymm6, ymm0
	vpsrlq ymm6, ymm10, 32
	vpaddq ymm12, ymm13, ymm12
	vpmuludq ymm6, ymm6, ymm7
	vpmuludq ymm7, ymm10, ymm7
	vpsllq ymm12, ymm12, 32
	vpaddq ymm0, ymm12, ymm0
	vpaddq ymm6, ymm9, ymm6
	vpaddq ymm1, ymm7, ymm1
	vpsrlq ymm7, ymm8, 32
	vpsllq ymm6, ymm6, 32
	vpmuludq ymm7, ymm11, ymm7
	vpaddq ymm1, ymm1, ymm6
	vpsrlq ymm6, ymm11, 32
	vpmuludq ymm6, ymm8, ymm6
	vpaddq ymm6, ymm7, ymm6
	vpmuludq ymm7, ymm11, ymm8
	vpsllq ymm6, ymm6, 32
	vpaddq ymm2, ymm7, ymm2
	vpsrlq ymm7, ymm4, 32
	vpaddq ymm2, ymm2, ymm6
	vpsrlq ymm6, ymm5, 32
	vpmuludq ymm7, ymm5, ymm7
	vpmuludq ymm6, ymm6, ymm4
	vpmuludq ymm4, ymm5, ymm4
	vpaddq ymm6, ymm7, ymm6
	vpaddq ymm3, ymm4, ymm3
	vpsllq ymm6, ymm6, 32
	vpaddq ymm3, ymm3, ymm6
	cmp r8, rcx
	jne .L125680
	vpaddq ymm0, ymm1, ymm0
	mov rcx, qword ptr [rbp - 184]
	vpaddq ymm0, ymm2, ymm0
	vpaddq ymm0, ymm3, ymm0
	vextracti128 xmm1, ymm0, 1
	vpaddq xmm0, xmm0, xmm1
	vpshufd xmm1, xmm0, 238
	vpaddq xmm0, xmm0, xmm1
	vmovq rax, xmm0
	cmp ecx, edx
	je .L125857
	mov r9, rdx
	mov rdx, rcx
	test r9b, 12
	je .L125837
.L1257af:
	mov rdx, qword ptr [rbp - 200]
	vmovq xmm0, rax
	lea rax, [r15 + 4*rcx]
	neg rcx
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1257d0:
	vpermq ymm2, ymmword ptr [r12 + 8*rcx], 27
	vpmovsxdq ymm1, xmmword ptr [rax]
	add rcx, -4
	add rax, 16
	vpsrlq ymm4, ymm1, 32
	vpsrlq ymm3, ymm2, 32
	vpmuludq ymm4, ymm2, ymm4
	vpmuludq ymm3, ymm3, ymm1
	vpmuludq ymm1, ymm2, ymm1
	vpaddq ymm3, ymm4, ymm3
	vpaddq ymm0, ymm1, ymm0
	vpsllq ymm3, ymm3, 32
	vpaddq ymm0, ymm0, ymm3
	cmp rdx, rcx
	jne .L1257d0
	vextracti128 xmm1, ymm0, 1
	mov rcx, qword ptr [rbp - 208]
	vpaddq xmm0, xmm0, xmm1
	vpshufd xmm1, xmm0, 238
	vpaddq xmm0, xmm0, xmm1
	vmovq rax, xmm0
	mov rdx, rcx
	cmp ecx, dword ptr [rbp - 128]
	je .L125857
.L125837:
	lea rcx, [r15 + 4*rdx]
	neg rdx
	.byte 0x66,0x90
.L125840:
	movsxd r9, dword ptr [rcx]
	imul r9, qword ptr [r14 + 8*rdx]
	dec rdx
	add rcx, 4
	add rax, r9
	cmp r10, rdx
	jne .L125840
.L125857:
	mov rcx, qword ptr [rbp - 160]
	sarx rcx, rax, rcx
	movsxd rax, dword ptr [rbp - 112]
	add rax, rcx
	cmp rax, qword ptr [rbp - 224]
	jl .L126767
	cmp rax, qword ptr [rbp - 216]
	jg .L126767
	mov rcx, qword ptr [rbp - 80]
	add r12, 8
	add r14, 8
	mov qword ptr [rcx + 8*rbx], rax
	inc rbx
	cmp rbx, qword ptr [rbp - 136]
	jne .L1255f0
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1258b0:
	mov r14d, dword ptr [rbp - 108]
	mov rbx, qword ptr [rbp - 88]
	mov r12d, dword ptr [rbp - 68]
.L1258bc:
	cmp r12d, 1
	je .L126782
	mov edx, dword ptr [rbp - 48]
	test rbx, rbx
	mov ecx, 0
	mov eax, edx
	cmove rcx, rax
	lea rax, [rbx + 4*rax]
	cmovne rbx, rax
	dec r12d
	test r14b, r14b
	mov rax, qword ptr [rbp - 80]
	cmovne edx, dword ptr [rbp - 172]
	lea rax, [rax + 8*rcx]
	mov qword ptr [rbp - 80], rax
	mov dword ptr [rbp - 48], edx
	jmp .L1254aa
.L125900:
	mov ecx, eax
	mov eax, dword ptr [r14 - 124]
	imul eax, dword ptr [r15 + 120]
	add eax, ecx
	mov ecx, eax
	mov eax, dword ptr [r14 - 120]
	imul eax, dword ptr [r15 + 116]
	add eax, ecx
	mov ecx, eax
	mov eax, dword ptr [r14 - 116]
	imul eax, dword ptr [r15 + 112]
	add eax, ecx
	mov ecx, eax
	mov eax, dword ptr [r14 - 112]
	imul eax, dword ptr [r15 + 108]
	add eax, ecx
	mov ecx, eax
	mov eax, dword ptr [r14 - 108]
	imul eax, dword ptr [r15 + 104]
	add eax, ecx
	mov ecx, eax
	mov eax, dword ptr [r14 - 104]
	imul eax, dword ptr [r15 + 100]
	add eax, ecx
	mov ecx, eax
	mov eax, dword ptr [r14 - 100]
	imul eax, dword ptr [r15 + 96]
	add eax, ecx
	mov ecx, eax
	mov eax, dword ptr [r14 - 96]
	imul eax, dword ptr [r15 + 92]
	add eax, ecx
	mov ecx, eax
	mov eax, dword ptr [r14 - 92]
	imul eax, dword ptr [r15 + 88]
	add eax, ecx
	mov ecx, eax
	mov eax, dword ptr [r14 - 88]
	imul eax, dword ptr [r15 + 84]
	add eax, ecx
	mov ecx, eax
	mov eax, dword ptr [r14 - 84]
	imul eax, dword ptr [r15 + 80]
	add eax, ecx
	mov ecx, eax
	mov eax, dword ptr [r14 - 80]
	imul eax, dword ptr [r15 + 76]
	add eax, ecx
	mov ecx, eax
	mov eax, dword ptr [r14 - 76]
	imul eax, dword ptr [r15 + 72]
	add eax, ecx
	mov ecx, eax
	mov eax, dword ptr [r14 - 72]
	imul eax, dword ptr [r15 + 68]
	add eax, ecx
	mov ecx, eax
	mov eax, dword ptr [r14 - 68]
	imul eax, dword ptr [r15 + 64]
	add eax, ecx
	mov ecx, eax
	mov eax, dword ptr [r14 - 64]
	imul eax, dword ptr [r15 + 60]
	add eax, ecx
	mov ecx, eax
	mov eax, dword ptr [r14 - 60]
	imul eax, dword ptr [r15 + 56]
	add eax, ecx
	mov ecx, eax
	mov eax, dword ptr [r14 - 56]
	imul eax, dword ptr [r15 + 52]
	add eax, ecx
	mov ecx, eax
	mov eax, dword ptr [r14 - 52]
	imul eax, dword ptr [r15 + 48]
	add eax, ecx
	mov ecx, eax
	mov eax, dword ptr [r14 - 48]
	imul eax, dword ptr [r15 + 44]
	add eax, ecx
	mov ecx, eax
	mov eax, dword ptr [r14 - 44]
	imul eax, dword ptr [r15 + 40]
	add eax, ecx
	mov ecx, eax
	mov eax, dword ptr [r14 - 40]
	imul eax, dword ptr [r15 + 36]
	add eax, ecx
	mov ecx, eax
	mov eax, dword ptr [r14 - 36]
	imul eax, dword ptr [r15 + 32]
	add eax, ecx
	mov ecx, eax
	mov eax, dword ptr [r14 - 32]
	imul eax, dword ptr [r15 + 28]
	add eax, ecx
	mov ecx, eax
	mov eax, dword ptr [r14 - 28]
	imul eax, dword ptr [r15 + 24]
	add eax, ecx
	mov ecx, eax
	mov eax, dword ptr [r14 - 24]
	imul eax, dword ptr [r15 + 20]
	add eax, ecx
	mov ecx, eax
	mov eax, dword ptr [r14 - 20]
	imul eax, dword ptr [r15 + 16]
	add eax, ecx
	mov ecx, eax
	mov eax, dword ptr [r14 - 16]
	imul eax, dword ptr [r15 + 12]
	add eax, ecx
	mov ecx, eax
	mov eax, dword ptr [r14 - 12]
	imul eax, dword ptr [r15 + 8]
	add eax, ecx
	mov ecx, eax
	mov eax, dword ptr [r14 - 8]
	imul eax, dword ptr [r15 + 4]
	add eax, ecx
	mov ecx, dword ptr [r14 - 4]
	imul ecx, dword ptr [r15]
	add eax, ecx
.L125a90:
	mov ecx, dword ptr [rbp - 72]
	sarx eax, eax, ecx
.L125a98:
	add dword ptr [r14], eax
	add r14, 4
	dec r12
	je .L1258b0
.L125aa8:
	test esi, esi
	je .L125b00
	mov rdi, r13
	mov rdx, r14
	call drflac__read_int32
	mov rdi, qword ptr [rbp - 64]
	test eax, eax
	je .L126767
	cmp dword ptr [rbp - 176], 33
	jae .L125b10
.L125acc:
	mov esi, dword ptr [rbp - 104]
	cmp edi, 33
	jae .L1267ac
	xor eax, eax
	lea ecx, [rdi - 1]
	cmp ecx, 31
	ja .L125a90
	lea rdx, [rip + jpt_125AF0]
	movsxd rcx, dword ptr [rdx + 4*rcx]
	add rcx, rdx
	jmp rcx
	mov eax, dword ptr [r14 - 128]
	imul eax, dword ptr [r15 + 124]
	jmp .L125900
.L125b00:
	mov dword ptr [r14], 0
	cmp dword ptr [rbp - 176], 33
	jb .L125acc
.L125b10:
	mov esi, dword ptr [rbp - 104]
	cmp edi, 33
	jae .L12678a
	xor eax, eax
	lea ecx, [rdi - 1]
	cmp ecx, 31
	ja .L125d70
	lea rdx, [rip + jpt_125B38]
	movsxd rcx, dword ptr [rdx + 4*rcx]
	add rcx, rdx
	jmp rcx
	movsxd rcx, dword ptr [r15 + 124]
	movsxd rax, dword ptr [r14 - 128]
	imul rax, rcx
	mov rcx, rax
	movsxd rdx, dword ptr [r15 + 120]
	movsxd rax, dword ptr [r14 - 124]
	imul rax, rdx
	add rax, rcx
	mov rcx, rax
	movsxd rdx, dword ptr [r15 + 116]
	movsxd rax, dword ptr [r14 - 120]
	imul rax, rdx
	add rax, rcx
	mov rcx, rax
	movsxd rdx, dword ptr [r15 + 112]
	movsxd rax, dword ptr [r14 - 116]
	imul rax, rdx
	add rax, rcx
	mov rcx, rax
	movsxd rdx, dword ptr [r15 + 108]
	movsxd rax, dword ptr [r14 - 112]
	imul rax, rdx
	add rax, rcx
	mov rcx, rax
	movsxd rdx, dword ptr [r15 + 104]
	movsxd rax, dword ptr [r14 - 108]
	imul rax, rdx
	add rax, rcx
	mov rcx, rax
	movsxd rdx, dword ptr [r15 + 100]
	movsxd rax, dword ptr [r14 - 104]
	imul rax, rdx
	add rax, rcx
	mov rcx, rax
	movsxd rdx, dword ptr [r15 + 96]
	movsxd rax, dword ptr [r14 - 100]
	imul rax, rdx
	add rax, rcx
	mov rcx, rax
	movsxd rdx, dword ptr [r15 + 92]
	movsxd rax, dword ptr [r14 - 96]
	imul rax, rdx
	add rax, rcx
	mov rcx, rax
	movsxd rdx, dword ptr [r15 + 88]
	movsxd rax, dword ptr [r14 - 92]
	imul rax, rdx
	add rax, rcx
	mov rcx, rax
	movsxd rdx, dword ptr [r15 + 84]
	movsxd rax, dword ptr [r14 - 88]
	imul rax, rdx
	add rax, rcx
	mov rcx, rax
	movsxd rdx, dword ptr [r15 + 80]
	movsxd rax, dword ptr [r14 - 84]
	imul rax, rdx
	add rax, rcx
	mov rcx, rax
	movsxd rdx, dword ptr [r15 + 76]
	movsxd rax, dword ptr [r14 - 80]
	imul rax, rdx
	add rax, rcx
	mov rcx, rax
	movsxd rdx, dword ptr [r15 + 72]
	movsxd rax, dword ptr [r14 - 76]
	imul rax, rdx
	add rax, rcx
	mov rcx, rax
	movsxd rdx, dword ptr [r15 + 68]
	movsxd rax, dword ptr [r14 - 72]
	imul rax, rdx
	add rax, rcx
	mov rcx, rax
	movsxd rdx, dword ptr [r15 + 64]
	movsxd rax, dword ptr [r14 - 68]
	imul rax, rdx
	add rax, rcx
	mov rcx, rax
	movsxd rdx, dword ptr [r15 + 60]
	movsxd rax, dword ptr [r14 - 64]
	imul rax, rdx
	add rax, rcx
	mov rcx, rax
	movsxd rdx, dword ptr [r15 + 56]
	movsxd rax, dword ptr [r14 - 60]
	imul rax, rdx
	add rax, rcx
	mov rcx, rax
	movsxd rdx, dword ptr [r15 + 52]
	movsxd rax, dword ptr [r14 - 56]
	imul rax, rdx
	add rax, rcx
	mov rcx, rax
	movsxd rdx, dword ptr [r15 + 48]
	movsxd rax, dword ptr [r14 - 52]
	imul rax, rdx
	add rax, rcx
	mov rcx, rax
	movsxd rdx, dword ptr [r15 + 44]
	movsxd rax, dword ptr [r14 - 48]
	imul rax, rdx
	add rax, rcx
	mov rcx, rax
	movsxd rdx, dword ptr [r15 + 40]
	movsxd rax, dword ptr [r14 - 44]
	imul rax, rdx
	add rax, rcx
	mov rcx, rax
	movsxd rdx, dword ptr [r15 + 36]
	movsxd rax, dword ptr [r14 - 40]
	imul rax, rdx
	add rax, rcx
	mov rcx, rax
	movsxd rdx, dword ptr [r15 + 32]
	movsxd rax, dword ptr [r14 - 36]
	imul rax, rdx
	add rax, rcx
	mov rcx, rax
	movsxd rdx, dword ptr [r15 + 28]
	movsxd rax, dword ptr [r14 - 32]
	imul rax, rdx
	add rax, rcx
	mov rcx, rax
	movsxd rdx, dword ptr [r15 + 24]
	movsxd rax, dword ptr [r14 - 28]
	imul rax, rdx
	add rax, rcx
	mov rcx, rax
	movsxd rdx, dword ptr [r15 + 20]
	movsxd rax, dword ptr [r14 - 24]
	imul rax, rdx
	add rax, rcx
	mov rcx, rax
	movsxd rdx, dword ptr [r15 + 16]
	movsxd rax, dword ptr [r14 - 20]
	imul rax, rdx
	add rax, rcx
	mov rcx, rax
	movsxd rdx, dword ptr [r15 + 12]
	movsxd rax, dword ptr [r14 - 16]
	imul rax, rdx
	add rax, rcx
	mov rcx, rax
	movsxd rdx, dword ptr [r15 + 8]
	movsxd rax, dword ptr [r14 - 12]
	imul rax, rdx
	add rax, rcx
	mov rcx, rax
	movsxd rdx, dword ptr [r15 + 4]
	movsxd rax, dword ptr [r14 - 8]
	imul rax, rdx
	add rax, rcx
	movsxd rcx, dword ptr [r15]
	movsxd rdx, dword ptr [r14 - 4]
	imul rdx, rcx
	add rax, rdx
.L125d70:
	mov rcx, qword ptr [rbp - 160]
	sarx rax, rax, rcx
	jmp .L125a98
.L125d81:
	cmp dword ptr [rbp - 192], 33
	mov dword ptr [rbp - 136], eax
	jae .L12689a
	cmp dword ptr [rbp - 48], 0
	mov r10, qword ptr [rbp - 96]
	je .L1258bc
	mov edx, dword ptr [rbp - 136]
	mov ecx, 4294967295
	mov r11d, dword ptr [r13 + 52]
	mov qword ptr [rbp - 88], rbx
	mov dword ptr [rbp - 68], r12d
	shlx esi, ecx, edx
	movzx eax, dl
	not esi
	mov dword ptr [rbp - 164], esi
	lea esi, [rax + 1]
	mov qword ptr [rbp - 256], rsi
	mov esi, 63
	sub esi, eax
	shrx eax, ecx, edx
	mov dword ptr [rbp - 168], eax
	mov eax, dword ptr [rbp - 48]
	mov qword ptr [rbp - 280], rsi
	mov qword ptr [rbp - 272], rax
	mov rax, qword ptr [rbp - 80]
	lea rcx, [rax - 32]
	add rax, -8
	mov qword ptr [rbp - 120], rax
	xor eax, eax
	mov qword ptr [rbp - 144], rcx
.L125e0f:
	mov qword ptr [rbp - 104], rax
	mov rax, qword ptr [r13 + 4152]
	mov r8, qword ptr [rbp - 64]
	lea rbx, [rip + flac_data_3483ab0]
	test rax, rax
	je .L12601d
	mov rcx, rax
	shr rcx, 60
	je .L125e47
	lea rdx, [rip + flac_data_3483cb0]
	mov r12d, dword ptr [rdx + 4*rcx]
	jmp .L125ed0
.L125e47:
	mov rcx, rax
	mov rdx, rax
	xor esi, esi
	movabs r9, 281474976710656
	shr rcx, 32
	shl rdx, 32
	test rcx, rcx
	cmovne rdx, rax
	sete sil
	mov rdi, rdx
	shl esi, 5
	shl rdi, 16
	cmp rdx, r9
	lea ecx, [rsi + 16]
	movabs r9, 72057594037927936
	cmovae rdi, rdx
	cmovae ecx, esi
	mov rsi, rdi
	lea edx, [rcx + 8]
	shl rsi, 8
	cmp rdi, r9
	cmovae rsi, rdi
	cmovae edx, ecx
	movabs rdi, 1152921504606846976
	mov rcx, rsi
	lea r12d, [rdx + 4]
	shl rcx, 4
	cmp rsi, rdi
	cmovae rcx, rsi
	cmovae r12d, edx
	lea rdx, [rip + flac_data_3483cb0]
	shr rcx, 60
	add r12d, dword ptr [rdx + 4*rcx]
.L125ed0:
	dec r12d
	cmp r12d, 63
	ja .L12601d
	mov ecx, r12d
.L125ee0:
	shlx rax, rax, rcx
	add r11d, ecx
	mov rcx, qword ptr [rbp - 280]
	shrx r9, rax, rcx
	cmp r11d, ecx
	jbe .L12633d
	sub r11d, ecx
	mov qword ptr [rbp - 264], r9
	lea eax, [r11 - 1]
	cmp eax, 31
	jae .L1268bc
	mov r9d, dword ptr [r13 + 48]
	cmp r9, 511
	ja .L126351
	movzx edx, word ptr [r13 + 4160]
	mov esi, dword ptr [r13 + 4176]
	cmp rsi, 7
	ja .L12643a
	lea rax, [rip + jpt_125F53]
	mov rcx, qword ptr [r13 + 4168]
	movsxd rsi, dword ptr [rax + 4*rsi]
	add rsi, rax
	jmp rsi
	mov eax, edx
	movzx edx, dx
	mov rsi, rcx
	mov qword ptr [rbp - 248], r11
	shr rsi, 56
	shr edx, 8
	shl eax, 8
	mov r11, qword ptr [rbp - 248]
	xor edx, esi
	mov rsi, rcx
	movzx edx, word ptr [rbx + 2*rdx]
	shr rsi, 48
	xor eax, edx
	shl edx, 8
	movzx edi, ah
	xor esi, edi
	movzx esi, sil
	movzx eax, word ptr [rbx + 2*rsi]
	mov rsi, rcx
	shr rsi, 40
	xor edx, eax
	shl eax, 8
	movzx edx, dh
	xor esi, edx
	movzx edx, sil
	mov rsi, rcx
	movzx edx, word ptr [rbx + 2*rdx]
	shr rsi, 32
	xor eax, edx
	shl edx, 8
	movzx edi, ah
	xor esi, edi
	movzx esi, sil
	movzx eax, word ptr [rbx + 2*rsi]
	mov esi, ecx
	shr esi, 24
	xor edx, eax
	shl eax, 8
	movzx edx, dh
	xor edx, esi
	mov esi, ecx
	movzx edx, word ptr [rbx + 2*rdx]
	shr esi, 16
	xor eax, edx
	shl edx, 8
	movzx edi, ah
	xor edx, ecx
	xor edi, esi
	movzx esi, dil
	movzx eax, word ptr [rbx + 2*rsi]
	xor edx, eax
	shl eax, 8
	movzx edx, dh
	movzx edx, word ptr [rbx + 2*rdx]
	xor eax, edx
	shl edx, 8
	movzx esi, ah
	xor esi, ecx
	movzx ecx, sil
	xor dx, word ptr [rbx + 2*rcx]
	mov word ptr [r13 + 4160], dx
	jmp .L12644d
.L12601d:
	mov r12d, 64
	sub r12d, r11d
	jmp .L126041
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L126030:
	mov ecx, 64
.L126035:
	add r12d, ecx
	cmp ecx, 64
	jb .L125ee0
.L126041:
	mov eax, dword ptr [r13 + 48]
	cmp rax, 511
	ja .L126180
	movzx edx, word ptr [r13 + 4160]
	mov esi, dword ptr [r13 + 4176]
	cmp rsi, 7
	ja .L126254
	lea rdi, [rip + jpt_12607F]
	mov rcx, qword ptr [r13 + 4168]
	movsxd rsi, dword ptr [rdi + 4*rsi]
	add rsi, rdi
	jmp rsi
	mov ebx, edx
	movzx edx, dx
	mov rsi, rcx
	lea r9, [rip + flac_data_3483ab0]
	shr rsi, 56
	shr edx, 8
	shl ebx, 8
	xor edx, esi
	lea rsi, [rip + flac_data_3483ab0]
	movzx edx, word ptr [rsi + 2*rdx]
	mov rsi, rcx
	shr rsi, 48
	xor ebx, edx
	shl edx, 8
	movzx edi, bh
	xor esi, edi
	lea rdi, [rip + flac_data_3483ab0]
	movzx esi, sil
	movzx ebx, word ptr [rdi + 2*rsi]
	mov rsi, rcx
	shr rsi, 40
	xor edx, ebx
	shl ebx, 8
	movzx edx, dh
	xor esi, edx
	movzx edx, sil
	lea rsi, [rip + flac_data_3483ab0]
	movzx edx, word ptr [rsi + 2*rdx]
	mov rsi, rcx
	shr rsi, 32
	xor ebx, edx
	shl edx, 8
	movzx edi, bh
	xor esi, edi
	lea rdi, [rip + flac_data_3483ab0]
	movzx esi, sil
	movzx ebx, word ptr [rdi + 2*rsi]
	mov esi, ecx
	shr esi, 24
	xor edx, ebx
	shl ebx, 8
	movzx edx, dh
	xor edx, esi
	lea rsi, [rip + flac_data_3483ab0]
	movzx edx, word ptr [rsi + 2*rdx]
	mov esi, ecx
	shr esi, 16
	xor ebx, edx
	shl edx, 8
	movzx edi, bh
	xor edx, ecx
	xor edi, esi
	movzx esi, dil
	movzx ebx, word ptr [r9 + 2*rsi]
	lea rsi, [rip + flac_data_3483ab0]
	xor edx, ebx
	shl ebx, 8
	movzx edx, dh
	movzx edx, word ptr [rsi + 2*rdx]
	xor ebx, edx
	shl edx, 8
	movzx esi, bh
	lea rbx, [rip + flac_data_3483ab0]
	xor esi, ecx
	movzx ecx, sil
	xor dx, word ptr [rbx + 2*rcx]
	mov word ptr [r13 + 4160], dx
	jmp .L126267
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L126180:
	mov rdi, r13
	vzeroupper
	call drflac__reload_cache
	test eax, eax
	je .L126767
	mov rax, qword ptr [r13 + 4152]
	mov r11d, dword ptr [r13 + 52]
	mov r8, qword ptr [rbp - 64]
	mov r10, qword ptr [rbp - 96]
	test rax, rax
	jne .L12628b
	jmp .L126030
	movzx edi, dx
	mov rsi, rcx
	shl edx, 8
	shr rsi, 48
	shr edi, 8
	xor esi, edi
	movzx esi, sil
	xor dx, word ptr [rbx + 2*rsi]
	movzx edi, dx
	mov rsi, rcx
	shl edx, 8
	shr rsi, 40
	shr edi, 8
	xor esi, edi
	movzx esi, sil
	xor dx, word ptr [rbx + 2*rsi]
	movzx edi, dx
	mov rsi, rcx
	shl edx, 8
	shr rsi, 32
	shr edi, 8
	xor esi, edi
	movzx esi, sil
	xor dx, word ptr [rbx + 2*rsi]
	movzx edi, dx
	mov esi, ecx
	shl edx, 8
	shr esi, 24
	shr edi, 8
	xor edi, esi
	xor dx, word ptr [rbx + 2*rdi]
	movzx edi, dx
	mov esi, ecx
	shl edx, 8
	shr esi, 16
	shr edi, 8
	xor edi, esi
	movzx esi, dil
	xor dx, word ptr [rbx + 2*rsi]
	mov rdi, rbx
	mov ebx, ecx
	xor ebx, edx
	shl edx, 8
	movzx esi, bh
	mov rbx, rdi
	xor dx, word ptr [rdi + 2*rsi]
	movzx esi, dx
	shl edx, 8
	shr esi, 8
	xor ecx, esi
	movzx ecx, cl
	xor dx, word ptr [rbx + 2*rcx]
.L126254:
	mov word ptr [r13 + 4160], dx
	mov dword ptr [r13 + 4176], 0
.L126267:
	lea ecx, [rax + 1]
	xor r11d, r11d
	mov dword ptr [r13 + 48], ecx
	mov rax, qword ptr [r13 + 8*rax + 56]
	movbe qword ptr [r13 + 4168], rax
	bswap rax
	test rax, rax
	je .L126030
.L12628b:
	mov rcx, rax
	shr rcx, 60
	je .L1262b0
	lea rdx, [rip + flac_data_3483cb0]
	mov ecx, dword ptr [rdx + 4*rcx]
	jmp .L126336
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1262b0:
	mov rcx, rax
	mov rdx, rax
	xor esi, esi
	movabs r9, 281474976710656
	shr rcx, 32
	shl rdx, 32
	test rcx, rcx
	cmovne rdx, rax
	sete sil
	mov rdi, rdx
	shl esi, 5
	shl rdi, 16
	cmp rdx, r9
	lea ecx, [rsi + 16]
	movabs r9, 72057594037927936
	cmovae rdi, rdx
	cmovae ecx, esi
	mov rsi, rdi
	lea edx, [rcx + 8]
	shl rsi, 8
	cmp rdi, r9
	movabs r9, 1152921504606846976
	cmovae rsi, rdi
	cmovae edx, ecx
	mov rdi, rsi
	lea ecx, [rdx + 4]
	shl rdi, 4
	cmp rsi, r9
	cmovae rdi, rsi
	cmovae ecx, edx
	lea rdx, [rip + flac_data_3483cb0]
	shr rdi, 60
	add ecx, dword ptr [rdx + 4*rdi]
.L126336:
	dec ecx
	jmp .L126035
.L12633d:
	mov rcx, qword ptr [rbp - 256]
	shlx rax, rax, rcx
	add r11d, ecx
	jmp .L126481
.L126351:
	mov rdi, r13
	mov rbx, r11
	vzeroupper
	call drflac__reload_cache
	xor r14d, r14d
	test eax, eax
	je .L12676a
	mov edx, dword ptr [r13 + 52]
	mov r8, qword ptr [rbp - 64]
	mov r10, qword ptr [rbp - 96]
	mov ecx, 64
	mov eax, ebx
	sub rcx, rdx
	cmp rcx, rax
	jb .L12676a
	mov rcx, qword ptr [r13 + 4152]
	add edx, ebx
	mov r11d, edx
	jmp .L126469
	movzx edi, dx
	mov rsi, rcx
	shl edx, 8
	shr rsi, 48
	shr edi, 8
	xor esi, edi
	movzx esi, sil
	xor dx, word ptr [rbx + 2*rsi]
	movzx edi, dx
	mov rsi, rcx
	shl edx, 8
	shr rsi, 40
	shr edi, 8
	xor esi, edi
	movzx esi, sil
	xor dx, word ptr [rbx + 2*rsi]
	movzx edi, dx
	mov rsi, rcx
	shl edx, 8
	shr rsi, 32
	shr edi, 8
	xor esi, edi
	movzx esi, sil
	xor dx, word ptr [rbx + 2*rsi]
	movzx edi, dx
	mov esi, ecx
	shl edx, 8
	shr esi, 24
	shr edi, 8
	xor edi, esi
	xor dx, word ptr [rbx + 2*rdi]
	movzx edi, dx
	mov esi, ecx
	shl edx, 8
	shr esi, 16
	shr edi, 8
	xor edi, esi
	movzx esi, dil
	xor dx, word ptr [rbx + 2*rsi]
	mov rax, rbx
	mov ebx, ecx
	xor ebx, edx
	shl edx, 8
	movzx esi, bh
	mov rbx, rax
	xor dx, word ptr [rax + 2*rsi]
	movzx esi, dx
	shl edx, 8
	shr esi, 8
	xor ecx, esi
	movzx ecx, cl
	xor dx, word ptr [rbx + 2*rcx]
.L12643a:
	mov word ptr [r13 + 4160], dx
	mov dword ptr [r13 + 4176], 0
.L12644d:
	lea ecx, [r9 + 1]
	mov eax, r11d
	mov dword ptr [r13 + 48], ecx
	mov rcx, qword ptr [r13 + 8*r9 + 56]
	movbe qword ptr [r13 + 4168], rcx
	bswap rcx
.L126469:
	mov r9, qword ptr [rbp - 264]
	mov edx, eax
	shlx rax, rcx, rax
	neg dl
	shrx rdx, rcx, rdx
	or r9, rdx
.L126481:
	xor r14d, r14d
	mov qword ptr [r13 + 4152], rax
	mov dword ptr [r13 + 52], r11d
	cmp r12d, dword ptr [rbp - 168]
	ja .L12676a
	mov eax, dword ptr [rbp - 136]
	and r9d, dword ptr [rbp - 164]
	shlx eax, r12d, eax
	or r9d, eax
	cmp r9d, -1
	je .L12676a
	test r8d, r8d
	je .L1264d3
	cmp r8d, 4
	jae .L1264da
	mov r8, qword ptr [rbp - 120]
	xor edx, edx
	xor eax, eax
	jmp .L1266d7
.L1264d3:
	xor eax, eax
	jmp .L1266f7
.L1264da:
	cmp r8d, 16
	jae .L1264f4
	mov rdi, qword ptr [rbp - 144]
	mov r8, qword ptr [rbp - 120]
	xor ecx, ecx
	xor eax, eax
	jmp .L12664f
.L1264f4:
	mov rdx, qword ptr [rbp - 128]
	mov rsi, qword ptr [rbp - 152]
	mov rdi, qword ptr [rbp - 144]
	mov r8, qword ptr [rbp - 120]
	vpxor xmm0, xmm0, xmm0
	lea rax, [r15 + 48]
	xor ecx, ecx
	vpxor xmm1, xmm1, xmm1
	vpxor xmm2, xmm2, xmm2
	vpxor xmm3, xmm3, xmm3
.L126520:
	vpermq ymm9, ymmword ptr [rdi + 8*rcx], 27
	vpmovsxdq ymm6, xmmword ptr [rax - 48]
	vpermq ymm10, ymmword ptr [rdi + 8*rcx - 32], 27
	vpmovsxdq ymm7, xmmword ptr [rax - 32]
	vpermq ymm11, ymmword ptr [rdi + 8*rcx - 64], 27
	vpmovsxdq ymm8, xmmword ptr [rax - 16]
	vpermq ymm5, ymmword ptr [rdi + 8*rcx - 96], 27
	vpmovsxdq ymm4, xmmword ptr [rax]
	add rcx, -16
	add rax, 64
	vpsrlq ymm13, ymm6, 32
	vpsrlq ymm12, ymm9, 32
	vpmuludq ymm13, ymm9, ymm13
	vpmuludq ymm12, ymm12, ymm6
	vpmuludq ymm6, ymm9, ymm6
	vpsrlq ymm9, ymm7, 32
	vpmuludq ymm9, ymm10, ymm9
	vpaddq ymm0, ymm6, ymm0
	vpsrlq ymm6, ymm10, 32
	vpaddq ymm12, ymm13, ymm12
	vpmuludq ymm6, ymm6, ymm7
	vpmuludq ymm7, ymm10, ymm7
	vpsllq ymm12, ymm12, 32
	vpaddq ymm0, ymm12, ymm0
	vpaddq ymm6, ymm9, ymm6
	vpaddq ymm1, ymm7, ymm1
	vpsrlq ymm7, ymm8, 32
	vpsllq ymm6, ymm6, 32
	vpmuludq ymm7, ymm11, ymm7
	vpaddq ymm1, ymm1, ymm6
	vpsrlq ymm6, ymm11, 32
	vpmuludq ymm6, ymm8, ymm6
	vpaddq ymm6, ymm7, ymm6
	vpmuludq ymm7, ymm11, ymm8
	vpsllq ymm6, ymm6, 32
	vpaddq ymm2, ymm7, ymm2
	vpsrlq ymm7, ymm4, 32
	vpaddq ymm2, ymm2, ymm6
	vpsrlq ymm6, ymm5, 32
	vpmuludq ymm7, ymm5, ymm7
	vpmuludq ymm6, ymm6, ymm4
	vpmuludq ymm4, ymm5, ymm4
	vpaddq ymm6, ymm7, ymm6
	vpaddq ymm3, ymm4, ymm3
	vpsllq ymm6, ymm6, 32
	vpaddq ymm3, ymm3, ymm6
	cmp rsi, rcx
	jne .L126520
	vpaddq ymm0, ymm1, ymm0
	mov rcx, qword ptr [rbp - 184]
	vpaddq ymm0, ymm2, ymm0
	vpaddq ymm0, ymm3, ymm0
	vextracti128 xmm1, ymm0, 1
	vpaddq xmm0, xmm0, xmm1
	vpshufd xmm1, xmm0, 238
	vpaddq xmm0, xmm0, xmm1
	vmovq rax, xmm0
	cmp ecx, edx
	je .L1266f7
	mov rsi, rdx
	mov rdx, rcx
	test sil, 12
	je .L1266d7
.L12664f:
	mov rdx, qword ptr [rbp - 200]
	vmovq xmm0, rax
	lea rax, [r15 + 4*rcx]
	neg rcx
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L126670:
	vpermq ymm2, ymmword ptr [rdi + 8*rcx], 27
	vpmovsxdq ymm1, xmmword ptr [rax]
	add rcx, -4
	add rax, 16
	vpsrlq ymm4, ymm1, 32
	vpsrlq ymm3, ymm2, 32
	vpmuludq ymm4, ymm2, ymm4
	vpmuludq ymm3, ymm3, ymm1
	vpmuludq ymm1, ymm2, ymm1
	vpaddq ymm3, ymm4, ymm3
	vpaddq ymm0, ymm1, ymm0
	vpsllq ymm3, ymm3, 32
	vpaddq ymm0, ymm0, ymm3
	cmp rdx, rcx
	jne .L126670
	vextracti128 xmm1, ymm0, 1
	mov rcx, qword ptr [rbp - 208]
	vpaddq xmm0, xmm0, xmm1
	vpshufd xmm1, xmm0, 238
	vpaddq xmm0, xmm0, xmm1
	vmovq rax, xmm0
	mov rdx, rcx
	cmp ecx, dword ptr [rbp - 128]
	je .L1266f7
.L1266d7:
	lea rcx, [r15 + 4*rdx]
	neg rdx
	.byte 0x66,0x90
.L1266e0:
	movsxd rsi, dword ptr [rcx]
	imul rsi, qword ptr [r8 + 8*rdx]
	dec rdx
	add rcx, 4
	add rax, rsi
	cmp r10, rdx
	jne .L1266e0
.L1266f7:
	mov rdx, qword ptr [rbp - 160]
	mov ecx, r9d
	and r9d, 1
	shr ecx
	neg r9d
	xor r9d, ecx
	sarx rcx, rax, rdx
	movsxd rax, r9d
	add rax, rcx
	cmp rax, qword ptr [rbp - 224]
	jl .L12676a
	cmp rax, qword ptr [rbp - 216]
	jg .L12676a
	mov rcx, qword ptr [rbp - 80]
	mov rdx, qword ptr [rbp - 104]
	add qword ptr [rbp - 144], 8
	add qword ptr [rbp - 120], 8
	mov r14d, dword ptr [rbp - 108]
	mov rbx, qword ptr [rbp - 88]
	mov r12d, dword ptr [rbp - 68]
	mov qword ptr [rcx + 8*rdx], rax
	mov rax, rdx
	inc rax
	cmp rax, qword ptr [rbp - 272]
	jne .L125e0f
	jmp .L1258bc
.L126767:
	xor r14d, r14d
.L12676a:
	mov eax, r14d
	add rsp, 248
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
.L126782:
	mov r14d, 1
	jmp .L12676a
.L12678a:
	lea rdi, [rip + aDrflacCalculat]
	lea rsi, [rip + aToolsAirplayRx_2]
	lea rcx, [rip + aOrder32]
	mov edx, 3113
	.byte 0x67,0xe8,0x46,0xcd,0xf4,0xff
	ud2
.L1267ac:
	lea rdi, [rip + aDrflacCalculat_0]
	lea rsi, [rip + aToolsAirplayRx_2]
	lea rcx, [rip + aOrder32]
	mov edx, 3065
	.byte 0x67,0xe8,0x24,0xcd,0xf4,0xff
	ud2
.L1267ce:
	lea rdi, [rip + aDrflacDecodeSa_3]
	lea rsi, [rip + aToolsAirplayRx_2]
	lea rcx, [rip + aBlocksize0]
	mov edx, 4981
	.byte 0x67,0xe8,0x02,0xcd,0xf4,0xff
	ud2
.L1267f0:
	lea rdi, [rip + aDrflacDecodeSa_3]
	lea rsi, [rip + aToolsAirplayRx_2]
	lea rcx, [rip + aPdecodedsample_1]
	mov edx, 4982
	.byte 0x67,0xe8,0xe0,0xcc,0xf4,0xff
	ud2
.L126812:
	lea rdi, [rip + aDrflacDecodeSa_3]
	lea rsi, [rip + aToolsAirplayRx_2]
	lea rcx, [rip + aPdecodedsample_2]
	mov edx, 4983
	.byte 0x67,0xe8,0xbe,0xcc,0xf4,0xff
	ud2
.L126834:
	lea rdi, [rip + aDrflacDecodeSa_4]
	lea rsi, [rip + aToolsAirplayRx_2]
	lea rcx, [rip + aUnencodedbitsp]
	mov edx, 4850
	.byte 0x67,0xe8,0x9c,0xcc,0xf4,0xff
	ud2
.L126856:
	lea rdi, [rip + aDrflacDecodeSa_5]
	lea rsi, [rip + aToolsAirplayRx_2]
	lea rcx, [rip + aBitspersample0]
	mov edx, 4941
	.byte 0x67,0xe8,0x7a,0xcc,0xf4,0xff
	ud2
.L126878:
	lea rdi, [rip + aDrflacDecodeSa_5]
	lea rsi, [rip + aToolsAirplayRx_2]
	lea rcx, [rip + aUnencodedbitsp]
	mov edx, 4942
	.byte 0x67,0xe8,0x58,0xcc,0xf4,0xff
	ud2
.L12689a:
	lea rdi, [rip + aDrflacDecodeSa_6]
	lea rsi, [rip + aToolsAirplayRx_2]
	lea rcx, [rip + aBitspersample0]
	mov edx, 4893
	.byte 0x67,0xe8,0x36,0xcc,0xf4,0xff
	ud2
.L1268bc:
	lea rdi, [rip + aDrflacReadRice]
	lea rsi, [rip + aToolsAirplayRx_2]
	lea rcx, [rip + aRiceparampartl]
	mov edx, 3502
	vzeroupper
	.byte 0x67,0xe8,0x11,0xcc,0xf4,0xff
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
	.size drflac__decode_samples_with_residual, . - drflac__decode_samples_with_residual
.endif

// Decodes one Rice coded partition with prediction.
.ifndef FROM_C_drflac__decode_samples_with_residual__rice
	.section .text.drflac__decode_samples_with_residual__rice,"ax",@progbits
	.globl drflac__decode_samples_with_residual__rice
	.type drflac__decode_samples_with_residual__rice,@function
drflac__decode_samples_with_residual__rice:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 296
	mov r13, qword ptr [rbp + 32]
	mov r15d, ecx
	mov r12d, edx
	mov r14, rdi
	mov dword ptr [rbp - 136], r9d
	movzx ecx, r15b
	mov qword ptr [rbp - 144], r15
	test r8d, r8d
	je .L1290a4
	add esi, dword ptr [rbp + 16]
	mov qword ptr [rbp - 296], rcx
	mov rcx, -1
	mov edx, r12d
	lzcnt eax, r8d
	mov qword ptr [rbp - 256], r8
	shlx rcx, rcx, r15
	and edx, -4
	not ecx
	mov qword ptr [rbp - 320], rcx
	lea rcx, [r13 + 4*rdx]
	mov qword ptr [rbp - 304], rcx
	mov ecx, esi
	mov dword ptr [rbp - 324], esi
	sub ecx, eax
	add ecx, 32
	cmp ecx, 33
	jae .L129764
	mov rcx, rdx
	test edx, edx
	je .L12bd79
	mov rax, qword ptr [rbp - 296]
	lea rbx, [rip + flac_data_3483ab0]
	mov qword ptr [rbp - 312], rcx
	lea edx, [rax + 1]
	mov qword ptr [rbp - 120], rdx
	mov edx, 63
	sub edx, eax
	mov rax, qword ptr [r14 + 4152]
	mov qword ptr [rbp - 128], rdx
.L1269b8:
	mov r15d, dword ptr [r14 + 52]
	test rax, rax
	je .L126bd8
	mov rcx, rax
	shr rcx, 60
	je .L1269dd
	lea rdx, [rip + flac_data_3483cb0]
	mov ecx, dword ptr [rdx + 4*rcx]
	jmp .L126a69
.L1269dd:
	mov rcx, rax
	mov rdx, rax
	xor esi, esi
	movabs r8, 281474976710656
	shr rcx, 32
	shl rdx, 32
	test rcx, rcx
	cmovne rdx, rax
	sete sil
	mov rdi, rdx
	shl esi, 5
	shl rdi, 16
	cmp rdx, r8
	lea ecx, [rsi + 16]
	movabs r8, 72057594037927936
	cmovae rdi, rdx
	cmovae ecx, esi
	mov rsi, rdi
	lea edx, [rcx + 8]
	shl rsi, 8
	cmp rdi, r8
	cmovae rsi, rdi
	cmovae edx, ecx
	movabs rdi, 1152921504606846976
	mov rcx, rsi
	lea r8d, [rdx + 4]
	shl rcx, 4
	cmp rsi, rdi
	cmovae rcx, rsi
	cmovae r8d, edx
	lea rdx, [rip + flac_data_3483cb0]
	shr rcx, 60
	add r8d, dword ptr [rdx + 4*rcx]
	mov ecx, r8d
.L126a69:
	dec ecx
	cmp ecx, 63
	ja .L126bd8
	mov dword ptr [rbp - 88], ecx
.L126a77:
	shlx rax, rax, rcx
	add r15d, ecx
	mov rcx, qword ptr [rbp - 128]
	shrx rdx, rax, rcx
	mov qword ptr [rbp - 96], rdx
	cmp r15d, ecx
	jbe .L126eed
	sub r15d, ecx
	lea eax, [r15 - 1]
	cmp eax, 31
	jae .L12ca3d
	mov eax, dword ptr [r14 + 48]
	cmp rax, 511
	ja .L126efe
	movzx edx, word ptr [r14 + 4160]
	mov esi, dword ptr [r14 + 4176]
	cmp rsi, 7
	ja .L126fdc
	lea rdi, [rip + jpt_126AE3]
	mov rcx, qword ptr [r14 + 4168]
	movsxd rsi, dword ptr [rdi + 4*rsi]
	add rsi, rdi
	jmp rsi
	mov ebx, edx
	movzx edx, dx
	mov rsi, rcx
	lea r8, [rip + flac_data_3483ab0]
	shr rsi, 56
	shr edx, 8
	shl ebx, 8
	xor edx, esi
	lea rsi, [rip + flac_data_3483ab0]
	movzx edx, word ptr [rsi + 2*rdx]
	mov rsi, rcx
	shr rsi, 48
	xor ebx, edx
	shl edx, 8
	movzx edi, bh
	xor esi, edi
	lea rdi, [rip + flac_data_3483ab0]
	movzx esi, sil
	movzx ebx, word ptr [rdi + 2*rsi]
	mov rsi, rcx
	shr rsi, 40
	xor edx, ebx
	shl ebx, 8
	movzx edx, dh
	xor esi, edx
	movzx edx, sil
	lea rsi, [rip + flac_data_3483ab0]
	movzx edx, word ptr [rsi + 2*rdx]
	mov rsi, rcx
	shr rsi, 32
	xor ebx, edx
	shl edx, 8
	movzx edi, bh
	xor esi, edi
	lea rdi, [rip + flac_data_3483ab0]
	movzx esi, sil
	movzx ebx, word ptr [rdi + 2*rsi]
	mov esi, ecx
	shr esi, 24
	xor edx, ebx
	shl ebx, 8
	movzx edx, dh
	xor edx, esi
	lea rsi, [rip + flac_data_3483ab0]
	movzx edx, word ptr [rsi + 2*rdx]
	mov esi, ecx
	shr esi, 16
	xor ebx, edx
	shl edx, 8
	movzx edi, bh
	xor edx, ecx
	xor edi, esi
	movzx esi, dil
	movzx ebx, word ptr [r8 + 2*rsi]
	lea rsi, [rip + flac_data_3483ab0]
	xor edx, ebx
	shl ebx, 8
	movzx edx, dh
	movzx edx, word ptr [rsi + 2*rdx]
	xor ebx, edx
	shl edx, 8
	movzx esi, bh
	lea rbx, [rip + flac_data_3483ab0]
	xor esi, ecx
	movzx ecx, sil
	xor dx, word ptr [rbx + 2*rcx]
	mov word ptr [r14 + 4160], dx
	jmp .L126fef
.L126bd8:
	mov eax, 64
	sub eax, r15d
	mov dword ptr [rbp - 88], eax
	jmp .L126c01
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L126bf0:
	mov ecx, 64
.L126bf5:
	add dword ptr [rbp - 88], ecx
	cmp ecx, 64
	jb .L126a77
.L126c01:
	mov eax, dword ptr [r14 + 48]
	cmp rax, 511
	ja .L126d40
	movzx edx, word ptr [r14 + 4160]
	mov esi, dword ptr [r14 + 4176]
	cmp rsi, 7
	ja .L126e09
	lea rdi, [rip + jpt_126C3F]
	mov rcx, qword ptr [r14 + 4168]
	movsxd rsi, dword ptr [rdi + 4*rsi]
	add rsi, rdi
	jmp rsi
	mov ebx, edx
	movzx edx, dx
	mov rsi, rcx
	lea r8, [rip + flac_data_3483ab0]
	shr rsi, 56
	shr edx, 8
	shl ebx, 8
	xor edx, esi
	lea rsi, [rip + flac_data_3483ab0]
	movzx edx, word ptr [rsi + 2*rdx]
	mov rsi, rcx
	shr rsi, 48
	xor ebx, edx
	shl edx, 8
	movzx edi, bh
	xor esi, edi
	lea rdi, [rip + flac_data_3483ab0]
	movzx esi, sil
	movzx ebx, word ptr [rdi + 2*rsi]
	mov rsi, rcx
	shr rsi, 40
	xor edx, ebx
	shl ebx, 8
	movzx edx, dh
	xor esi, edx
	movzx edx, sil
	lea rsi, [rip + flac_data_3483ab0]
	movzx edx, word ptr [rsi + 2*rdx]
	mov rsi, rcx
	shr rsi, 32
	xor ebx, edx
	shl edx, 8
	movzx edi, bh
	xor esi, edi
	lea rdi, [rip + flac_data_3483ab0]
	movzx esi, sil
	movzx ebx, word ptr [rdi + 2*rsi]
	mov esi, ecx
	shr esi, 24
	xor edx, ebx
	shl ebx, 8
	movzx edx, dh
	xor edx, esi
	lea rsi, [rip + flac_data_3483ab0]
	movzx edx, word ptr [rsi + 2*rdx]
	mov esi, ecx
	shr esi, 16
	xor ebx, edx
	shl edx, 8
	movzx edi, bh
	xor edx, ecx
	xor edi, esi
	movzx esi, dil
	movzx ebx, word ptr [r8 + 2*rsi]
	lea rsi, [rip + flac_data_3483ab0]
	xor edx, ebx
	shl ebx, 8
	movzx edx, dh
	movzx edx, word ptr [rsi + 2*rdx]
	xor ebx, edx
	shl edx, 8
	movzx esi, bh
	lea rbx, [rip + flac_data_3483ab0]
	xor esi, ecx
	movzx ecx, sil
	xor dx, word ptr [rbx + 2*rcx]
	mov word ptr [r14 + 4160], dx
	jmp .L126e1c
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L126d40:
	mov rdi, r14
	call drflac__reload_cache
	test eax, eax
	je .L12ca29
	mov rax, qword ptr [r14 + 4152]
	mov r15d, dword ptr [r14 + 52]
	test rax, rax
	jne .L126e40
	jmp .L126bf0
	movzx edi, dx
	mov rsi, rcx
	shl edx, 8
	shr rsi, 48
	shr edi, 8
	xor esi, edi
	movzx esi, sil
	xor dx, word ptr [rbx + 2*rsi]
	movzx edi, dx
	mov rsi, rcx
	shl edx, 8
	shr rsi, 40
	shr edi, 8
	xor esi, edi
	movzx esi, sil
	xor dx, word ptr [rbx + 2*rsi]
	movzx edi, dx
	mov rsi, rcx
	shl edx, 8
	shr rsi, 32
	shr edi, 8
	xor esi, edi
	movzx esi, sil
	xor dx, word ptr [rbx + 2*rsi]
	movzx edi, dx
	mov esi, ecx
	shl edx, 8
	shr esi, 24
	shr edi, 8
	xor edi, esi
	xor dx, word ptr [rbx + 2*rdi]
	movzx edi, dx
	mov esi, ecx
	shl edx, 8
	shr esi, 16
	shr edi, 8
	xor edi, esi
	movzx esi, dil
	xor dx, word ptr [rbx + 2*rsi]
	mov rdi, rbx
	mov ebx, ecx
	xor ebx, edx
	shl edx, 8
	movzx esi, bh
	mov rbx, rdi
	xor dx, word ptr [rdi + 2*rsi]
	movzx esi, dx
	shl edx, 8
	shr esi, 8
	xor ecx, esi
	movzx ecx, cl
	xor dx, word ptr [rbx + 2*rcx]
.L126e09:
	mov word ptr [r14 + 4160], dx
	mov dword ptr [r14 + 4176], 0
.L126e1c:
	lea ecx, [rax + 1]
	xor r15d, r15d
	mov dword ptr [r14 + 48], ecx
	mov rax, qword ptr [r14 + 8*rax + 56]
	movbe qword ptr [r14 + 4168], rax
	bswap rax
	test rax, rax
	je .L126bf0
.L126e40:
	mov rcx, rax
	shr rcx, 60
	je .L126e60
	lea rdx, [rip + flac_data_3483cb0]
	mov ecx, dword ptr [rdx + 4*rcx]
	jmp .L126ee6
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L126e60:
	mov rcx, rax
	mov rdx, rax
	xor esi, esi
	movabs r8, 281474976710656
	shr rcx, 32
	shl rdx, 32
	test rcx, rcx
	cmovne rdx, rax
	sete sil
	mov rdi, rdx
	shl esi, 5
	shl rdi, 16
	cmp rdx, r8
	lea ecx, [rsi + 16]
	movabs r8, 72057594037927936
	cmovae rdi, rdx
	cmovae ecx, esi
	mov rsi, rdi
	lea edx, [rcx + 8]
	shl rsi, 8
	cmp rdi, r8
	movabs r8, 1152921504606846976
	cmovae rsi, rdi
	cmovae edx, ecx
	mov rdi, rsi
	lea ecx, [rdx + 4]
	shl rdi, 4
	cmp rsi, r8
	cmovae rdi, rsi
	cmovae ecx, edx
	lea rdx, [rip + flac_data_3483cb0]
	shr rdi, 60
	add ecx, dword ptr [rdx + 4*rdi]
.L126ee6:
	dec ecx
	jmp .L126bf5
.L126eed:
	mov rcx, qword ptr [rbp - 120]
	shlx rax, rax, rcx
	add r15d, ecx
	jmp .L12701c
.L126efe:
	mov rdi, r14
	call drflac__reload_cache
	mov ecx, eax
	xor eax, eax
	test ecx, ecx
	je .L12ca2b
	mov edx, dword ptr [r14 + 52]
	mov esi, 64
	mov ecx, r15d
	sub rsi, rdx
	cmp rsi, rcx
	jb .L12ca2b
	mov rax, qword ptr [r14 + 4152]
	add edx, r15d
	mov r15d, edx
	jmp .L12700a
	movzx edi, dx
	mov rsi, rcx
	shl edx, 8
	shr rsi, 48
	shr edi, 8
	xor esi, edi
	movzx esi, sil
	xor dx, word ptr [rbx + 2*rsi]
	movzx edi, dx
	mov rsi, rcx
	shl edx, 8
	shr rsi, 40
	shr edi, 8
	xor esi, edi
	movzx esi, sil
	xor dx, word ptr [rbx + 2*rsi]
	movzx edi, dx
	mov rsi, rcx
	shl edx, 8
	shr rsi, 32
	shr edi, 8
	xor esi, edi
	movzx esi, sil
	xor dx, word ptr [rbx + 2*rsi]
	movzx edi, dx
	mov esi, ecx
	shl edx, 8
	shr esi, 24
	shr edi, 8
	xor edi, esi
	xor dx, word ptr [rbx + 2*rdi]
	movzx edi, dx
	mov esi, ecx
	shl edx, 8
	shr esi, 16
	shr edi, 8
	xor edi, esi
	movzx esi, dil
	xor dx, word ptr [rbx + 2*rsi]
	mov rdi, rbx
	mov ebx, ecx
	xor ebx, edx
	shl edx, 8
	movzx esi, bh
	mov rbx, rdi
	xor dx, word ptr [rdi + 2*rsi]
	movzx esi, dx
	shl edx, 8
	shr esi, 8
	xor ecx, esi
	movzx ecx, cl
	xor dx, word ptr [rbx + 2*rcx]
.L126fdc:
	mov word ptr [r14 + 4160], dx
	mov dword ptr [r14 + 4176], 0
.L126fef:
	lea ecx, [rax + 1]
	mov dword ptr [r14 + 48], ecx
	mov ecx, r15d
	mov rax, qword ptr [r14 + 8*rax + 56]
	movbe qword ptr [r14 + 4168], rax
	bswap rax
.L12700a:
	mov edx, ecx
	neg dl
	shrx rdx, rax, rdx
	shlx rax, rax, rcx
	or qword ptr [rbp - 96], rdx
.L12701c:
	mov qword ptr [r14 + 4152], rax
	mov dword ptr [r14 + 52], r15d
	test rax, rax
	je .L127247
	mov rcx, rax
	shr rcx, 60
	je .L127048
	lea rdx, [rip + flac_data_3483cb0]
	mov ecx, dword ptr [rdx + 4*rcx]
	jmp .L1270d4
.L127048:
	mov rcx, rax
	mov rdx, rax
	xor esi, esi
	movabs r8, 281474976710656
	shr rcx, 32
	shl rdx, 32
	test rcx, rcx
	cmovne rdx, rax
	sete sil
	mov rdi, rdx
	shl esi, 5
	shl rdi, 16
	cmp rdx, r8
	lea ecx, [rsi + 16]
	movabs r8, 72057594037927936
	cmovae rdi, rdx
	cmovae ecx, esi
	mov rsi, rdi
	lea edx, [rcx + 8]
	shl rsi, 8
	cmp rdi, r8
	cmovae rsi, rdi
	cmovae edx, ecx
	movabs rdi, 1152921504606846976
	mov rcx, rsi
	lea r8d, [rdx + 4]
	shl rcx, 4
	cmp rsi, rdi
	cmovae rcx, rsi
	cmovae r8d, edx
	lea rdx, [rip + flac_data_3483cb0]
	shr rcx, 60
	add r8d, dword ptr [rdx + 4*rcx]
	mov ecx, r8d
.L1270d4:
	dec ecx
	cmp ecx, 63
	ja .L127247
	mov dword ptr [rbp - 80], ecx
.L1270e2:
	shlx rax, rax, rcx
	add r15d, ecx
	mov rcx, qword ptr [rbp - 128]
	mov dword ptr [rbp - 52], r12d
	shrx rdx, rax, rcx
	mov qword ptr [rbp - 72], rdx
	cmp r15d, ecx
	jbe .L12755d
	sub r15d, ecx
	lea eax, [r15 - 1]
	cmp eax, 31
	jae .L12ca3d
	mov eax, dword ptr [r14 + 48]
	cmp rax, 511
	ja .L12756e
	movzx edx, word ptr [r14 + 4160]
	mov esi, dword ptr [r14 + 4176]
	cmp rsi, 7
	ja .L12764c
	lea rdi, [rip + jpt_127152]
	mov rcx, qword ptr [r14 + 4168]
	movsxd rsi, dword ptr [rdi + 4*rsi]
	add rsi, rdi
	jmp rsi
	mov ebx, edx
	movzx edx, dx
	mov rsi, rcx
	lea r8, [rip + flac_data_3483ab0]
	shr rsi, 56
	shr edx, 8
	shl ebx, 8
	xor edx, esi
	lea rsi, [rip + flac_data_3483ab0]
	movzx edx, word ptr [rsi + 2*rdx]
	mov rsi, rcx
	shr rsi, 48
	xor ebx, edx
	shl edx, 8
	movzx edi, bh
	xor esi, edi
	lea rdi, [rip + flac_data_3483ab0]
	movzx esi, sil
	movzx ebx, word ptr [rdi + 2*rsi]
	mov rsi, rcx
	shr rsi, 40
	xor edx, ebx
	shl ebx, 8
	movzx edx, dh
	xor esi, edx
	movzx edx, sil
	lea rsi, [rip + flac_data_3483ab0]
	movzx edx, word ptr [rsi + 2*rdx]
	mov rsi, rcx
	shr rsi, 32
	xor ebx, edx
	shl edx, 8
	movzx edi, bh
	xor esi, edi
	lea rdi, [rip + flac_data_3483ab0]
	movzx esi, sil
	movzx ebx, word ptr [rdi + 2*rsi]
	mov esi, ecx
	shr esi, 24
	xor edx, ebx
	shl ebx, 8
	movzx edx, dh
	xor edx, esi
	lea rsi, [rip + flac_data_3483ab0]
	movzx edx, word ptr [rsi + 2*rdx]
	mov esi, ecx
	shr esi, 16
	xor ebx, edx
	shl edx, 8
	movzx edi, bh
	xor edx, ecx
	xor edi, esi
	movzx esi, dil
	movzx ebx, word ptr [r8 + 2*rsi]
	lea rsi, [rip + flac_data_3483ab0]
	xor edx, ebx
	shl ebx, 8
	movzx edx, dh
	movzx edx, word ptr [rsi + 2*rdx]
	xor ebx, edx
	shl edx, 8
	movzx esi, bh
	lea rbx, [rip + flac_data_3483ab0]
	xor esi, ecx
	movzx ecx, sil
	xor dx, word ptr [rbx + 2*rcx]
	mov word ptr [r14 + 4160], dx
	jmp .L12765f
.L127247:
	mov eax, 64
	sub eax, r15d
	mov dword ptr [rbp - 80], eax
	jmp .L127271
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L127260:
	mov ecx, 64
.L127265:
	add dword ptr [rbp - 80], ecx
	cmp ecx, 64
	jb .L1270e2
.L127271:
	mov eax, dword ptr [r14 + 48]
	cmp rax, 511
	ja .L1273b0
	movzx edx, word ptr [r14 + 4160]
	mov esi, dword ptr [r14 + 4176]
	cmp rsi, 7
	ja .L127479
	lea rdi, [rip + jpt_1272AF]
	mov rcx, qword ptr [r14 + 4168]
	movsxd rsi, dword ptr [rdi + 4*rsi]
	add rsi, rdi
	jmp rsi
	mov ebx, edx
	movzx edx, dx
	mov rsi, rcx
	lea r8, [rip + flac_data_3483ab0]
	shr rsi, 56
	shr edx, 8
	shl ebx, 8
	xor edx, esi
	lea rsi, [rip + flac_data_3483ab0]
	movzx edx, word ptr [rsi + 2*rdx]
	mov rsi, rcx
	shr rsi, 48
	xor ebx, edx
	shl edx, 8
	movzx edi, bh
	xor esi, edi
	lea rdi, [rip + flac_data_3483ab0]
	movzx esi, sil
	movzx ebx, word ptr [rdi + 2*rsi]
	mov rsi, rcx
	shr rsi, 40
	xor edx, ebx
	shl ebx, 8
	movzx edx, dh
	xor esi, edx
	movzx edx, sil
	lea rsi, [rip + flac_data_3483ab0]
	movzx edx, word ptr [rsi + 2*rdx]
	mov rsi, rcx
	shr rsi, 32
	xor ebx, edx
	shl edx, 8
	movzx edi, bh
	xor esi, edi
	lea rdi, [rip + flac_data_3483ab0]
	movzx esi, sil
	movzx ebx, word ptr [rdi + 2*rsi]
	mov esi, ecx
	shr esi, 24
	xor edx, ebx
	shl ebx, 8
	movzx edx, dh
	xor edx, esi
	lea rsi, [rip + flac_data_3483ab0]
	movzx edx, word ptr [rsi + 2*rdx]
	mov esi, ecx
	shr esi, 16
	xor ebx, edx
	shl edx, 8
	movzx edi, bh
	xor edx, ecx
	xor edi, esi
	movzx esi, dil
	movzx ebx, word ptr [r8 + 2*rsi]
	lea rsi, [rip + flac_data_3483ab0]
	xor edx, ebx
	shl ebx, 8
	movzx edx, dh
	movzx edx, word ptr [rsi + 2*rdx]
	xor ebx, edx
	shl edx, 8
	movzx esi, bh
	lea rbx, [rip + flac_data_3483ab0]
	xor esi, ecx
	movzx ecx, sil
	xor dx, word ptr [rbx + 2*rcx]
	mov word ptr [r14 + 4160], dx
	jmp .L12748c
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1273b0:
	mov rdi, r14
	call drflac__reload_cache
	test eax, eax
	je .L12ca29
	mov rax, qword ptr [r14 + 4152]
	mov r15d, dword ptr [r14 + 52]
	test rax, rax
	jne .L1274b0
	jmp .L127260
	movzx edi, dx
	mov rsi, rcx
	shl edx, 8
	shr rsi, 48
	shr edi, 8
	xor esi, edi
	movzx esi, sil
	xor dx, word ptr [rbx + 2*rsi]
	movzx edi, dx
	mov rsi, rcx
	shl edx, 8
	shr rsi, 40
	shr edi, 8
	xor esi, edi
	movzx esi, sil
	xor dx, word ptr [rbx + 2*rsi]
	movzx edi, dx
	mov rsi, rcx
	shl edx, 8
	shr rsi, 32
	shr edi, 8
	xor esi, edi
	movzx esi, sil
	xor dx, word ptr [rbx + 2*rsi]
	movzx edi, dx
	mov esi, ecx
	shl edx, 8
	shr esi, 24
	shr edi, 8
	xor edi, esi
	xor dx, word ptr [rbx + 2*rdi]
	movzx edi, dx
	mov esi, ecx
	shl edx, 8
	shr esi, 16
	shr edi, 8
	xor edi, esi
	movzx esi, dil
	xor dx, word ptr [rbx + 2*rsi]
	mov rdi, rbx
	mov ebx, ecx
	xor ebx, edx
	shl edx, 8
	movzx esi, bh
	mov rbx, rdi
	xor dx, word ptr [rdi + 2*rsi]
	movzx esi, dx
	shl edx, 8
	shr esi, 8
	xor ecx, esi
	movzx ecx, cl
	xor dx, word ptr [rbx + 2*rcx]
.L127479:
	mov word ptr [r14 + 4160], dx
	mov dword ptr [r14 + 4176], 0
.L12748c:
	lea ecx, [rax + 1]
	xor r15d, r15d
	mov dword ptr [r14 + 48], ecx
	mov rax, qword ptr [r14 + 8*rax + 56]
	movbe qword ptr [r14 + 4168], rax
	bswap rax
	test rax, rax
	je .L127260
.L1274b0:
	mov rcx, rax
	shr rcx, 60
	je .L1274d0
	lea rdx, [rip + flac_data_3483cb0]
	mov ecx, dword ptr [rdx + 4*rcx]
	jmp .L127556
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1274d0:
	mov rcx, rax
	mov rdx, rax
	xor esi, esi
	movabs r8, 281474976710656
	shr rcx, 32
	shl rdx, 32
	test rcx, rcx
	cmovne rdx, rax
	sete sil
	mov rdi, rdx
	shl esi, 5
	shl rdi, 16
	cmp rdx, r8
	lea ecx, [rsi + 16]
	movabs r8, 72057594037927936
	cmovae rdi, rdx
	cmovae ecx, esi
	mov rsi, rdi
	lea edx, [rcx + 8]
	shl rsi, 8
	cmp rdi, r8
	movabs r8, 1152921504606846976
	cmovae rsi, rdi
	cmovae edx, ecx
	mov rdi, rsi
	lea ecx, [rdx + 4]
	shl rdi, 4
	cmp rsi, r8
	cmovae rdi, rsi
	cmovae ecx, edx
	lea rdx, [rip + flac_data_3483cb0]
	shr rdi, 60
	add ecx, dword ptr [rdx + 4*rdi]
.L127556:
	dec ecx
	jmp .L127265
.L12755d:
	mov rcx, qword ptr [rbp - 120]
	shlx rax, rax, rcx
	add r15d, ecx
	jmp .L12768c
.L12756e:
	mov rdi, r14
	call drflac__reload_cache
	mov ecx, eax
	xor eax, eax
	test ecx, ecx
	je .L12ca2b
	mov edx, dword ptr [r14 + 52]
	mov esi, 64
	mov ecx, r15d
	sub rsi, rdx
	cmp rsi, rcx
	jb .L12ca2b
	mov rax, qword ptr [r14 + 4152]
	add edx, r15d
	mov r15d, edx
	jmp .L12767a
	movzx edi, dx
	mov rsi, rcx
	shl edx, 8
	shr rsi, 48
	shr edi, 8
	xor esi, edi
	movzx esi, sil
	xor dx, word ptr [rbx + 2*rsi]
	movzx edi, dx
	mov rsi, rcx
	shl edx, 8
	shr rsi, 40
	shr edi, 8
	xor esi, edi
	movzx esi, sil
	xor dx, word ptr [rbx + 2*rsi]
	movzx edi, dx
	mov rsi, rcx
	shl edx, 8
	shr rsi, 32
	shr edi, 8
	xor esi, edi
	movzx esi, sil
	xor dx, word ptr [rbx + 2*rsi]
	movzx edi, dx
	mov esi, ecx
	shl edx, 8
	shr esi, 24
	shr edi, 8
	xor edi, esi
	xor dx, word ptr [rbx + 2*rdi]
	movzx edi, dx
	mov esi, ecx
	shl edx, 8
	shr esi, 16
	shr edi, 8
	xor edi, esi
	movzx esi, dil
	xor dx, word ptr [rbx + 2*rsi]
	mov rdi, rbx
	mov ebx, ecx
	xor ebx, edx
	shl edx, 8
	movzx esi, bh
	mov rbx, rdi
	xor dx, word ptr [rdi + 2*rsi]
	movzx esi, dx
	shl edx, 8
	shr esi, 8
	xor ecx, esi
	movzx ecx, cl
	xor dx, word ptr [rbx + 2*rcx]
.L12764c:
	mov word ptr [r14 + 4160], dx
	mov dword ptr [r14 + 4176], 0
.L12765f:
	lea ecx, [rax + 1]
	mov dword ptr [r14 + 48], ecx
	mov ecx, r15d
	mov rax, qword ptr [r14 + 8*rax + 56]
	movbe qword ptr [r14 + 4168], rax
	bswap rax
.L12767a:
	mov edx, ecx
	neg dl
	shrx rdx, rax, rdx
	shlx rax, rax, rcx
	or qword ptr [rbp - 72], rdx
.L12768c:
	mov qword ptr [r14 + 4152], rax
	mov dword ptr [r14 + 52], r15d
	test rax, rax
	je .L1278b7
	mov rcx, rax
	shr rcx, 60
	je .L1276b9
	lea rdx, [rip + flac_data_3483cb0]
	mov r12d, dword ptr [rdx + 4*rcx]
	jmp .L127742
.L1276b9:
	mov rcx, rax
	mov rdx, rax
	xor esi, esi
	movabs r8, 281474976710656
	shr rcx, 32
	shl rdx, 32
	test rcx, rcx
	cmovne rdx, rax
	sete sil
	mov rdi, rdx
	shl esi, 5
	shl rdi, 16
	cmp rdx, r8
	lea ecx, [rsi + 16]
	movabs r8, 72057594037927936
	cmovae rdi, rdx
	cmovae ecx, esi
	mov rsi, rdi
	lea edx, [rcx + 8]
	shl rsi, 8
	cmp rdi, r8
	cmovae rsi, rdi
	cmovae edx, ecx
	movabs rdi, 1152921504606846976
	mov rcx, rsi
	lea r12d, [rdx + 4]
	shl rcx, 4
	cmp rsi, rdi
	cmovae rcx, rsi
	cmovae r12d, edx
	lea rdx, [rip + flac_data_3483cb0]
	shr rcx, 60
	add r12d, dword ptr [rdx + 4*rcx]
.L127742:
	dec r12d
	cmp r12d, 63
	ja .L1278b7
	mov ecx, r12d
.L127752:
	shlx rax, rax, rcx
	add r15d, ecx
	mov rcx, qword ptr [rbp - 128]
	mov qword ptr [rbp - 48], r13
	shrx rdx, rax, rcx
	mov qword ptr [rbp - 64], rdx
	cmp r15d, ecx
	jbe .L127bcd
	sub r15d, ecx
	lea eax, [r15 - 1]
	cmp eax, 31
	jae .L12ca3d
	mov eax, dword ptr [r14 + 48]
	cmp rax, 511
	ja .L127bde
	movzx edx, word ptr [r14 + 4160]
	mov esi, dword ptr [r14 + 4176]
	cmp rsi, 7
	ja .L127cbc
	lea rdi, [rip + jpt_1277C2]
	mov rcx, qword ptr [r14 + 4168]
	movsxd rsi, dword ptr [rdi + 4*rsi]
	add rsi, rdi
	jmp rsi
	mov ebx, edx
	movzx edx, dx
	mov rsi, rcx
	lea r8, [rip + flac_data_3483ab0]
	shr rsi, 56
	shr edx, 8
	shl ebx, 8
	xor edx, esi
	lea rsi, [rip + flac_data_3483ab0]
	movzx edx, word ptr [rsi + 2*rdx]
	mov rsi, rcx
	shr rsi, 48
	xor ebx, edx
	shl edx, 8
	movzx edi, bh
	xor esi, edi
	lea rdi, [rip + flac_data_3483ab0]
	movzx esi, sil
	movzx ebx, word ptr [rdi + 2*rsi]
	mov rsi, rcx
	shr rsi, 40
	xor edx, ebx
	shl ebx, 8
	movzx edx, dh
	xor esi, edx
	movzx edx, sil
	lea rsi, [rip + flac_data_3483ab0]
	movzx edx, word ptr [rsi + 2*rdx]
	mov rsi, rcx
	shr rsi, 32
	xor ebx, edx
	shl edx, 8
	movzx edi, bh
	xor esi, edi
	lea rdi, [rip + flac_data_3483ab0]
	movzx esi, sil
	movzx ebx, word ptr [rdi + 2*rsi]
	mov esi, ecx
	shr esi, 24
	xor edx, ebx
	shl ebx, 8
	movzx edx, dh
	xor edx, esi
	lea rsi, [rip + flac_data_3483ab0]
	movzx edx, word ptr [rsi + 2*rdx]
	mov esi, ecx
	shr esi, 16
	xor ebx, edx
	shl edx, 8
	movzx edi, bh
	xor edx, ecx
	xor edi, esi
	movzx esi, dil
	movzx ebx, word ptr [r8 + 2*rsi]
	lea rsi, [rip + flac_data_3483ab0]
	xor edx, ebx
	shl ebx, 8
	movzx edx, dh
	movzx edx, word ptr [rsi + 2*rdx]
	xor ebx, edx
	shl edx, 8
	movzx esi, bh
	lea rbx, [rip + flac_data_3483ab0]
	xor esi, ecx
	movzx ecx, sil
	xor dx, word ptr [rbx + 2*rcx]
	mov word ptr [r14 + 4160], dx
	jmp .L127ccf
.L1278b7:
	mov r12d, 64
	sub r12d, r15d
	jmp .L1278e1
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1278d0:
	mov ecx, 64
.L1278d5:
	add r12d, ecx
	cmp ecx, 64
	jb .L127752
.L1278e1:
	mov eax, dword ptr [r14 + 48]
	cmp rax, 511
	ja .L127a20
	movzx edx, word ptr [r14 + 4160]
	mov esi, dword ptr [r14 + 4176]
	cmp rsi, 7
	ja .L127ae9
	lea rdi, [rip + jpt_12791F]
	mov rcx, qword ptr [r14 + 4168]
	movsxd rsi, dword ptr [rdi + 4*rsi]
	add rsi, rdi
	jmp rsi
	mov ebx, edx
	movzx edx, dx
	mov rsi, rcx
	lea r8, [rip + flac_data_3483ab0]
	shr rsi, 56
	shr edx, 8
	shl ebx, 8
	xor edx, esi
	lea rsi, [rip + flac_data_3483ab0]
	movzx edx, word ptr [rsi + 2*rdx]
	mov rsi, rcx
	shr rsi, 48
	xor ebx, edx
	shl edx, 8
	movzx edi, bh
	xor esi, edi
	lea rdi, [rip + flac_data_3483ab0]
	movzx esi, sil
	movzx ebx, word ptr [rdi + 2*rsi]
	mov rsi, rcx
	shr rsi, 40
	xor edx, ebx
	shl ebx, 8
	movzx edx, dh
	xor esi, edx
	movzx edx, sil
	lea rsi, [rip + flac_data_3483ab0]
	movzx edx, word ptr [rsi + 2*rdx]
	mov rsi, rcx
	shr rsi, 32
	xor ebx, edx
	shl edx, 8
	movzx edi, bh
	xor esi, edi
	lea rdi, [rip + flac_data_3483ab0]
	movzx esi, sil
	movzx ebx, word ptr [rdi + 2*rsi]
	mov esi, ecx
	shr esi, 24
	xor edx, ebx
	shl ebx, 8
	movzx edx, dh
	xor edx, esi
	lea rsi, [rip + flac_data_3483ab0]
	movzx edx, word ptr [rsi + 2*rdx]
	mov esi, ecx
	shr esi, 16
	xor ebx, edx
	shl edx, 8
	movzx edi, bh
	xor edx, ecx
	xor edi, esi
	movzx esi, dil
	movzx ebx, word ptr [r8 + 2*rsi]
	lea rsi, [rip + flac_data_3483ab0]
	xor edx, ebx
	shl ebx, 8
	movzx edx, dh
	movzx edx, word ptr [rsi + 2*rdx]
	xor ebx, edx
	shl edx, 8
	movzx esi, bh
	lea rbx, [rip + flac_data_3483ab0]
	xor esi, ecx
	movzx ecx, sil
	xor dx, word ptr [rbx + 2*rcx]
	mov word ptr [r14 + 4160], dx
	jmp .L127afc
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L127a20:
	mov rdi, r14
	call drflac__reload_cache
	test eax, eax
	je .L12ca29
	mov rax, qword ptr [r14 + 4152]
	mov r15d, dword ptr [r14 + 52]
	test rax, rax
	jne .L127b20
	jmp .L1278d0
	movzx edi, dx
	mov rsi, rcx
	shl edx, 8
	shr rsi, 48
	shr edi, 8
	xor esi, edi
	movzx esi, sil
	xor dx, word ptr [rbx + 2*rsi]
	movzx edi, dx
	mov rsi, rcx
	shl edx, 8
	shr rsi, 40
	shr edi, 8
	xor esi, edi
	movzx esi, sil
	xor dx, word ptr [rbx + 2*rsi]
	movzx edi, dx
	mov rsi, rcx
	shl edx, 8
	shr rsi, 32
	shr edi, 8
	xor esi, edi
	movzx esi, sil
	xor dx, word ptr [rbx + 2*rsi]
	movzx edi, dx
	mov esi, ecx
	shl edx, 8
	shr esi, 24
	shr edi, 8
	xor edi, esi
	xor dx, word ptr [rbx + 2*rdi]
	movzx edi, dx
	mov esi, ecx
	shl edx, 8
	shr esi, 16
	shr edi, 8
	xor edi, esi
	movzx esi, dil
	xor dx, word ptr [rbx + 2*rsi]
	mov rdi, rbx
	mov ebx, ecx
	xor ebx, edx
	shl edx, 8
	movzx esi, bh
	mov rbx, rdi
	xor dx, word ptr [rdi + 2*rsi]
	movzx esi, dx
	shl edx, 8
	shr esi, 8
	xor ecx, esi
	movzx ecx, cl
	xor dx, word ptr [rbx + 2*rcx]
.L127ae9:
	mov word ptr [r14 + 4160], dx
	mov dword ptr [r14 + 4176], 0
.L127afc:
	lea ecx, [rax + 1]
	xor r15d, r15d
	mov dword ptr [r14 + 48], ecx
	mov rax, qword ptr [r14 + 8*rax + 56]
	movbe qword ptr [r14 + 4168], rax
	bswap rax
	test rax, rax
	je .L1278d0
.L127b20:
	mov rcx, rax
	shr rcx, 60
	je .L127b40
	lea rdx, [rip + flac_data_3483cb0]
	mov ecx, dword ptr [rdx + 4*rcx]
	jmp .L127bc6
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L127b40:
	mov rcx, rax
	mov rdx, rax
	xor esi, esi
	movabs r8, 281474976710656
	shr rcx, 32
	shl rdx, 32
	test rcx, rcx
	cmovne rdx, rax
	sete sil
	mov rdi, rdx
	shl esi, 5
	shl rdi, 16
	cmp rdx, r8
	lea ecx, [rsi + 16]
	movabs r8, 72057594037927936
	cmovae rdi, rdx
	cmovae ecx, esi
	mov rsi, rdi
	lea edx, [rcx + 8]
	shl rsi, 8
	cmp rdi, r8
	movabs r8, 1152921504606846976
	cmovae rsi, rdi
	cmovae edx, ecx
	mov rdi, rsi
	lea ecx, [rdx + 4]
	shl rdi, 4
	cmp rsi, r8
	cmovae rdi, rsi
	cmovae ecx, edx
	lea rdx, [rip + flac_data_3483cb0]
	shr rdi, 60
	add ecx, dword ptr [rdx + 4*rdi]
.L127bc6:
	dec ecx
	jmp .L1278d5
.L127bcd:
	mov rcx, qword ptr [rbp - 120]
	shlx rax, rax, rcx
	add r15d, ecx
	jmp .L127cfc
.L127bde:
	mov rdi, r14
	call drflac__reload_cache
	mov ecx, eax
	xor eax, eax
	test ecx, ecx
	je .L12ca2b
	mov edx, dword ptr [r14 + 52]
	mov esi, 64
	mov ecx, r15d
	sub rsi, rdx
	cmp rsi, rcx
	jb .L12ca2b
	mov rax, qword ptr [r14 + 4152]
	add edx, r15d
	mov r15d, edx
	jmp .L127cea
	movzx edi, dx
	mov rsi, rcx
	shl edx, 8
	shr rsi, 48
	shr edi, 8
	xor esi, edi
	movzx esi, sil
	xor dx, word ptr [rbx + 2*rsi]
	movzx edi, dx
	mov rsi, rcx
	shl edx, 8
	shr rsi, 40
	shr edi, 8
	xor esi, edi
	movzx esi, sil
	xor dx, word ptr [rbx + 2*rsi]
	movzx edi, dx
	mov rsi, rcx
	shl edx, 8
	shr rsi, 32
	shr edi, 8
	xor esi, edi
	movzx esi, sil
	xor dx, word ptr [rbx + 2*rsi]
	movzx edi, dx
	mov esi, ecx
	shl edx, 8
	shr esi, 24
	shr edi, 8
	xor edi, esi
	xor dx, word ptr [rbx + 2*rdi]
	movzx edi, dx
	mov esi, ecx
	shl edx, 8
	shr esi, 16
	shr edi, 8
	xor edi, esi
	movzx esi, dil
	xor dx, word ptr [rbx + 2*rsi]
	mov rdi, rbx
	mov ebx, ecx
	xor ebx, edx
	shl edx, 8
	movzx esi, bh
	mov rbx, rdi
	xor dx, word ptr [rdi + 2*rsi]
	movzx esi, dx
	shl edx, 8
	shr esi, 8
	xor ecx, esi
	movzx ecx, cl
	xor dx, word ptr [rbx + 2*rcx]
.L127cbc:
	mov word ptr [r14 + 4160], dx
	mov dword ptr [r14 + 4176], 0
.L127ccf:
	lea ecx, [rax + 1]
	mov dword ptr [r14 + 48], ecx
	mov ecx, r15d
	mov rax, qword ptr [r14 + 8*rax + 56]
	movbe qword ptr [r14 + 4168], rax
	bswap rax
.L127cea:
	mov edx, ecx
	neg dl
	shrx rdx, rax, rdx
	shlx rax, rax, rcx
	or qword ptr [rbp - 64], rdx
.L127cfc:
	mov qword ptr [r14 + 4152], rax
	mov dword ptr [r14 + 52], r15d
	test rax, rax
	je .L127f1f
	mov rcx, rax
	shr rcx, 60
	je .L127d29
	lea rdx, [rip + flac_data_3483cb0]
	mov r13d, dword ptr [rdx + 4*rcx]
	jmp .L127db2
.L127d29:
	mov rcx, rax
	mov rdx, rax
	xor esi, esi
	movabs r8, 281474976710656
	shr rcx, 32
	shl rdx, 32
	test rcx, rcx
	cmovne rdx, rax
	sete sil
	mov rdi, rdx
	shl esi, 5
	shl rdi, 16
	cmp rdx, r8
	lea ecx, [rsi + 16]
	movabs r8, 72057594037927936
	cmovae rdi, rdx
	cmovae ecx, esi
	mov rsi, rdi
	lea edx, [rcx + 8]
	shl rsi, 8
	cmp rdi, r8
	cmovae rsi, rdi
	cmovae edx, ecx
	movabs rdi, 1152921504606846976
	mov rcx, rsi
	lea r13d, [rdx + 4]
	shl rcx, 4
	cmp rsi, rdi
	cmovae rcx, rsi
	cmovae r13d, edx
	lea rdx, [rip + flac_data_3483cb0]
	shr rcx, 60
	add r13d, dword ptr [rdx + 4*rcx]
.L127db2:
	dec r13d
	cmp r13d, 63
	ja .L127f1f
	mov ecx, r13d
.L127dc2:
	shlx rax, rax, rcx
	add r15d, ecx
	mov rcx, qword ptr [rbp - 128]
	shrx r11, rax, rcx
	cmp r15d, ecx
	jbe .L12822d
	sub r15d, ecx
	lea eax, [r15 - 1]
	cmp eax, 31
	jae .L12ca3d
	mov eax, dword ptr [r14 + 48]
	cmp rax, 511
	ja .L12824a
	movzx edx, word ptr [r14 + 4160]
	mov esi, dword ptr [r14 + 4176]
	cmp rsi, 7
	ja .L12833a
	lea rdi, [rip + jpt_127E2A]
	mov rcx, qword ptr [r14 + 4168]
	movsxd rsi, dword ptr [rdi + 4*rsi]
	add rsi, rdi
	jmp rsi
	mov ebx, edx
	movzx edx, dx
	mov rsi, rcx
	lea r8, [rip + flac_data_3483ab0]
	shr rsi, 56
	shr edx, 8
	shl ebx, 8
	xor edx, esi
	lea rsi, [rip + flac_data_3483ab0]
	movzx edx, word ptr [rsi + 2*rdx]
	mov rsi, rcx
	shr rsi, 48
	xor ebx, edx
	shl edx, 8
	movzx edi, bh
	xor esi, edi
	lea rdi, [rip + flac_data_3483ab0]
	movzx esi, sil
	movzx ebx, word ptr [rdi + 2*rsi]
	mov rsi, rcx
	shr rsi, 40
	xor edx, ebx
	shl ebx, 8
	movzx edx, dh
	xor esi, edx
	movzx edx, sil
	lea rsi, [rip + flac_data_3483ab0]
	movzx edx, word ptr [rsi + 2*rdx]
	mov rsi, rcx
	shr rsi, 32
	xor ebx, edx
	shl edx, 8
	movzx edi, bh
	xor esi, edi
	lea rdi, [rip + flac_data_3483ab0]
	movzx esi, sil
	movzx ebx, word ptr [rdi + 2*rsi]
	mov esi, ecx
	shr esi, 24
	xor edx, ebx
	shl ebx, 8
	movzx edx, dh
	xor edx, esi
	lea rsi, [rip + flac_data_3483ab0]
	movzx edx, word ptr [rsi + 2*rdx]
	mov esi, ecx
	shr esi, 16
	xor ebx, edx
	shl edx, 8
	movzx edi, bh
	xor edx, ecx
	xor edi, esi
	movzx esi, dil
	lea rdi, [rip + flac_data_3483ab0]
	movzx ebx, word ptr [r8 + 2*rsi]
	lea rsi, [rip + flac_data_3483ab0]
	xor edx, ebx
	shl ebx, 8
	movzx edx, dh
	movzx edx, word ptr [rsi + 2*rdx]
	xor ebx, edx
	shl edx, 8
	movzx esi, bh
	xor esi, ecx
	movzx ecx, sil
	xor dx, word ptr [rdi + 2*rcx]
	mov word ptr [r14 + 4160], dx
	jmp .L12834d
.L127f1f:
	mov r13d, 64
	sub r13d, r15d
	jmp .L127f41
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L127f30:
	mov ecx, 64
.L127f35:
	add r13d, ecx
	cmp ecx, 64
	jb .L127dc2
.L127f41:
	mov eax, dword ptr [r14 + 48]
	cmp rax, 511
	ja .L128080
	movzx edx, word ptr [r14 + 4160]
	mov esi, dword ptr [r14 + 4176]
	cmp rsi, 7
	ja .L128149
	lea rdi, [rip + jpt_127F7F]
	mov rcx, qword ptr [r14 + 4168]
	movsxd rsi, dword ptr [rdi + 4*rsi]
	add rsi, rdi
	jmp rsi
	mov ebx, edx
	movzx edx, dx
	mov rsi, rcx
	lea r8, [rip + flac_data_3483ab0]
	shr rsi, 56
	shr edx, 8
	shl ebx, 8
	xor edx, esi
	lea rsi, [rip + flac_data_3483ab0]
	movzx edx, word ptr [rsi + 2*rdx]
	mov rsi, rcx
	shr rsi, 48
	xor ebx, edx
	shl edx, 8
	movzx edi, bh
	xor esi, edi
	lea rdi, [rip + flac_data_3483ab0]
	movzx esi, sil
	movzx ebx, word ptr [rdi + 2*rsi]
	mov rsi, rcx
	shr rsi, 40
	xor edx, ebx
	shl ebx, 8
	movzx edx, dh
	xor esi, edx
	movzx edx, sil
	lea rsi, [rip + flac_data_3483ab0]
	movzx edx, word ptr [rsi + 2*rdx]
	mov rsi, rcx
	shr rsi, 32
	xor ebx, edx
	shl edx, 8
	movzx edi, bh
	xor esi, edi
	lea rdi, [rip + flac_data_3483ab0]
	movzx esi, sil
	movzx ebx, word ptr [rdi + 2*rsi]
	mov esi, ecx
	shr esi, 24
	xor edx, ebx
	shl ebx, 8
	movzx edx, dh
	xor edx, esi
	lea rsi, [rip + flac_data_3483ab0]
	movzx edx, word ptr [rsi + 2*rdx]
	mov esi, ecx
	shr esi, 16
	xor ebx, edx
	shl edx, 8
	movzx edi, bh
	xor edx, ecx
	xor edi, esi
	movzx esi, dil
	movzx ebx, word ptr [r8 + 2*rsi]
	lea rsi, [rip + flac_data_3483ab0]
	xor edx, ebx
	shl ebx, 8
	movzx edx, dh
	movzx edx, word ptr [rsi + 2*rdx]
	xor ebx, edx
	shl edx, 8
	movzx esi, bh
	lea rbx, [rip + flac_data_3483ab0]
	xor esi, ecx
	movzx ecx, sil
	xor dx, word ptr [rbx + 2*rcx]
	mov word ptr [r14 + 4160], dx
	jmp .L12815c
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L128080:
	mov rdi, r14
	call drflac__reload_cache
	test eax, eax
	je .L12ca29
	mov rax, qword ptr [r14 + 4152]
	mov r15d, dword ptr [r14 + 52]
	test rax, rax
	jne .L128180
	jmp .L127f30
	movzx edi, dx
	mov rsi, rcx
	shl edx, 8
	shr rsi, 48
	shr edi, 8
	xor esi, edi
	movzx esi, sil
	xor dx, word ptr [rbx + 2*rsi]
	movzx edi, dx
	mov rsi, rcx
	shl edx, 8
	shr rsi, 40
	shr edi, 8
	xor esi, edi
	movzx esi, sil
	xor dx, word ptr [rbx + 2*rsi]
	movzx edi, dx
	mov rsi, rcx
	shl edx, 8
	shr rsi, 32
	shr edi, 8
	xor esi, edi
	movzx esi, sil
	xor dx, word ptr [rbx + 2*rsi]
	movzx edi, dx
	mov esi, ecx
	shl edx, 8
	shr esi, 24
	shr edi, 8
	xor edi, esi
	xor dx, word ptr [rbx + 2*rdi]
	movzx edi, dx
	mov esi, ecx
	shl edx, 8
	shr esi, 16
	shr edi, 8
	xor edi, esi
	movzx esi, dil
	xor dx, word ptr [rbx + 2*rsi]
	mov rdi, rbx
	mov ebx, ecx
	xor ebx, edx
	shl edx, 8
	movzx esi, bh
	mov rbx, rdi
	xor dx, word ptr [rdi + 2*rsi]
	movzx esi, dx
	shl edx, 8
	shr esi, 8
	xor ecx, esi
	movzx ecx, cl
	xor dx, word ptr [rbx + 2*rcx]
.L128149:
	mov word ptr [r14 + 4160], dx
	mov dword ptr [r14 + 4176], 0
.L12815c:
	lea ecx, [rax + 1]
	xor r15d, r15d
	mov dword ptr [r14 + 48], ecx
	mov rax, qword ptr [r14 + 8*rax + 56]
	movbe qword ptr [r14 + 4168], rax
	bswap rax
	test rax, rax
	je .L127f30
.L128180:
	mov rcx, rax
	shr rcx, 60
	je .L1281a0
	lea rdx, [rip + flac_data_3483cb0]
	mov ecx, dword ptr [rdx + 4*rcx]
	jmp .L128226
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1281a0:
	mov rcx, rax
	mov rdx, rax
	xor esi, esi
	movabs r8, 281474976710656
	shr rcx, 32
	shl rdx, 32
	test rcx, rcx
	cmovne rdx, rax
	sete sil
	mov rdi, rdx
	shl esi, 5
	shl rdi, 16
	cmp rdx, r8
	lea ecx, [rsi + 16]
	movabs r8, 72057594037927936
	cmovae rdi, rdx
	cmovae ecx, esi
	mov rsi, rdi
	lea edx, [rcx + 8]
	shl rsi, 8
	cmp rdi, r8
	movabs r8, 1152921504606846976
	cmovae rsi, rdi
	cmovae edx, ecx
	mov rdi, rsi
	lea ecx, [rdx + 4]
	shl rdi, 4
	cmp rsi, r8
	cmovae rdi, rsi
	cmovae ecx, edx
	lea rdx, [rip + flac_data_3483cb0]
	shr rdi, 60
	add ecx, dword ptr [rdx + 4*rdi]
.L128226:
	dec ecx
	jmp .L127f35
.L12822d:
	mov rcx, qword ptr [rbp - 120]
	mov rsi, qword ptr [rbp - 96]
	mov r9, qword ptr [rbp - 72]
	mov r10, qword ptr [rbp - 64]
	shlx rax, rax, rcx
	add r15d, ecx
	jmp .L128385
.L12824a:
	mov rdi, r14
	mov rbx, r11
	call drflac__reload_cache
	mov ecx, eax
	xor eax, eax
	test ecx, ecx
	je .L12ca2b
	mov edx, dword ptr [r14 + 52]
	mov esi, 64
	mov ecx, r15d
	sub rsi, rdx
	cmp rsi, rcx
	jb .L12ca2b
	mov rax, qword ptr [r14 + 4152]
	mov rsi, qword ptr [rbp - 96]
	mov r9, qword ptr [rbp - 72]
	mov r10, qword ptr [rbp - 64]
	add edx, r15d
	mov r11, rbx
	mov r15d, edx
	jmp .L128374
	movzx edi, dx
	mov rsi, rcx
	shl edx, 8
	shr rsi, 48
	shr edi, 8
	xor esi, edi
	movzx esi, sil
	xor dx, word ptr [rbx + 2*rsi]
	movzx edi, dx
	mov rsi, rcx
	shl edx, 8
	shr rsi, 40
	shr edi, 8
	xor esi, edi
	movzx esi, sil
	xor dx, word ptr [rbx + 2*rsi]
	movzx edi, dx
	mov rsi, rcx
	shl edx, 8
	shr rsi, 32
	shr edi, 8
	xor esi, edi
	movzx esi, sil
	xor dx, word ptr [rbx + 2*rsi]
	movzx edi, dx
	mov esi, ecx
	shl edx, 8
	shr esi, 24
	shr edi, 8
	xor edi, esi
	xor dx, word ptr [rbx + 2*rdi]
	movzx edi, dx
	mov esi, ecx
	shl edx, 8
	shr esi, 16
	shr edi, 8
	xor edi, esi
	movzx esi, dil
	xor dx, word ptr [rbx + 2*rsi]
	mov rdi, rbx
	mov ebx, ecx
	xor ebx, edx
	shl edx, 8
	movzx esi, bh
	mov rbx, rdi
	xor dx, word ptr [rdi + 2*rsi]
	movzx esi, dx
	shl edx, 8
	shr esi, 8
	xor ecx, esi
	movzx ecx, cl
	xor dx, word ptr [rbx + 2*rcx]
.L12833a:
	mov word ptr [r14 + 4160], dx
	mov dword ptr [r14 + 4176], 0
.L12834d:
	lea ecx, [rax + 1]
	mov rsi, qword ptr [rbp - 96]
	mov r9, qword ptr [rbp - 72]
	mov r10, qword ptr [rbp - 64]
	mov dword ptr [r14 + 48], ecx
	mov ecx, r15d
	mov rax, qword ptr [r14 + 8*rax + 56]
	movbe qword ptr [r14 + 4168], rax
	bswap rax
.L128374:
	mov edx, ecx
	neg dl
	shrx rdx, rax, rdx
	shlx rax, rax, rcx
	or r11, rdx
.L128385:
	mov rdi, qword ptr [rbp - 144]
	mov r8, qword ptr [rbp - 320]
	lea rbx, [rip + flac_data_aeed10]
	shlx edx, dword ptr [rbp - 88], edi
	and esi, r8d
	and r9d, r8d
	and r10d, r8d
	shlx ecx, r12d, edi
	and r11d, r8d
	or ecx, r10d
	or edx, esi
	shlx esi, dword ptr [rbp - 80], edi
	mov r10d, edx
	and edx, 1
	shr r10d
	xor r10d, dword ptr [rbx + 4*rdx]
	shlx edx, r13d, edi
	or edx, r11d
	or esi, r9d
	mov r8d, esi
	and esi, 1
	shr r8d
	xor r8d, dword ptr [rbx + 4*rsi]
	mov esi, ecx
	and ecx, 1
	mov dword ptr [rbp - 248], r10d
	shr esi
	xor esi, dword ptr [rbx + 4*rcx]
	mov rcx, qword ptr [rbp - 256]
	mov dword ptr [rbp - 112], r8d
	mov dword ptr [rbp - 104], esi
	mov esi, edx
	and edx, 1
	shr esi
	xor esi, dword ptr [rbx + 4*rdx]
	mov qword ptr [r14 + 4152], rax
	mov dword ptr [r14 + 52], r15d
	mov dword ptr [rbp - 64], esi
	cmp ecx, 33
	jae .L12ca81
	dec ecx
	lea rdx, [rip + flac_data_3480df8]
	xor r9d, r9d
	mov dword ptr [rbp - 272], 0
	mov dword ptr [rbp - 280], 0
	mov dword ptr [rbp - 152], 0
	mov dword ptr [rbp - 160], 0
	mov dword ptr [rbp - 168], 0
	mov dword ptr [rbp - 176], 0
	mov dword ptr [rbp - 184], 0
	mov dword ptr [rbp - 192], 0
	mov dword ptr [rbp - 200], 0
	mov dword ptr [rbp - 208], 0
	mov dword ptr [rbp - 216], 0
	mov dword ptr [rbp - 224], 0
	mov dword ptr [rbp - 232], 0
	mov dword ptr [rbp - 240], 0
	mov dword ptr [rbp - 264], 0
	mov dword ptr [rbp - 72], 0
	mov dword ptr [rbp - 96], 0
	mov dword ptr [rbp - 80], 0
	mov dword ptr [rbp - 88], 0
	xor edi, edi
	xor r8d, r8d
	xor r11d, r11d
	xor ebx, ebx
	xor r15d, r15d
	xor esi, esi
	xor r12d, r12d
	xor r13d, r13d
	xor r10d, r10d
	movsxd rcx, dword ptr [rdx + 4*rcx]
	add rcx, rdx
	mov rdx, qword ptr [rbp + 24]
	mov qword ptr [rbp - 288], rcx
	xor ecx, ecx
	jmp qword ptr [rbp - 288]
	mov r13, qword ptr [rbp - 48]
	mov rsi, rdx
	mov r15, qword ptr [rbp - 144]
	mov r12d, dword ptr [rbp - 52]
	xor r11d, r11d
	lea rbx, [rip + flac_data_3483ab0]
	mov ecx, dword ptr [r13 - 4]
	imul ecx, dword ptr [rdx]
	mov edx, dword ptr [rbp - 136]
	sarx ecx, ecx, edx
	add ecx, dword ptr [rbp - 248]
	mov dword ptr [r13], ecx
	imul ecx, dword ptr [rsi]
	sarx ecx, ecx, edx
	add ecx, dword ptr [rbp - 112]
	mov dword ptr [r13 + 4], ecx
	imul ecx, dword ptr [rsi]
	sarx r10d, ecx, edx
	add r10d, dword ptr [rbp - 104]
	mov rdx, rsi
	mov esi, dword ptr [rbp - 64]
	mov dword ptr [r13 + 8], r10d
	jmp .L12906f
	mov r13, qword ptr [rbp - 48]
	mov r8, rdx
	mov edi, dword ptr [rbp - 136]
	mov r15, qword ptr [rbp - 144]
	mov r12d, dword ptr [rbp - 52]
	lea rbx, [rip + flac_data_3483ab0]
	mov esi, dword ptr [r8]
	mov ecx, dword ptr [r13 - 8]
	mov edx, dword ptr [r13 - 4]
	imul ecx, dword ptr [r8 + 4]
	imul esi, edx
	add esi, ecx
	sarx ecx, esi, edi
	add ecx, dword ptr [rbp - 248]
	mov dword ptr [r13], ecx
	mov esi, dword ptr [r8]
	imul edx, dword ptr [r8 + 4]
	imul esi, ecx
	add esi, edx
	sarx r11d, esi, edi
	add r11d, dword ptr [rbp - 112]
	mov esi, dword ptr [rbp - 64]
	mov dword ptr [r13 + 4], r11d
	mov edx, dword ptr [r8]
	imul ecx, dword ptr [r8 + 4]
	imul edx, r11d
	add edx, ecx
	sarx r10d, edx, edi
	add r10d, dword ptr [rbp - 104]
	xor edi, edi
	mov rdx, r8
	mov dword ptr [r13 + 8], r10d
	jmp .L129067
	mov rcx, qword ptr [rbp - 48]
	mov ecx, dword ptr [rcx - 128]
	imul ecx, dword ptr [rdx + 124]
	mov dword ptr [rbp - 272], ecx
	mov rcx, qword ptr [rbp - 48]
	mov ecx, dword ptr [rcx - 124]
	imul ecx, dword ptr [rdx + 120]
	add ecx, dword ptr [rbp - 272]
	mov dword ptr [rbp - 280], ecx
	mov rcx, qword ptr [rbp - 48]
	mov ecx, dword ptr [rcx - 120]
	imul ecx, dword ptr [rdx + 116]
	add ecx, dword ptr [rbp - 280]
	mov dword ptr [rbp - 152], ecx
	mov rcx, qword ptr [rbp - 48]
	mov ecx, dword ptr [rcx - 116]
	imul ecx, dword ptr [rdx + 112]
	add ecx, dword ptr [rbp - 152]
	mov dword ptr [rbp - 160], ecx
	mov rcx, qword ptr [rbp - 48]
	mov ecx, dword ptr [rcx - 112]
	imul ecx, dword ptr [rdx + 108]
	add ecx, dword ptr [rbp - 160]
	mov dword ptr [rbp - 168], ecx
	mov rcx, qword ptr [rbp - 48]
	mov ecx, dword ptr [rcx - 108]
	imul ecx, dword ptr [rdx + 104]
	add ecx, dword ptr [rbp - 168]
	mov dword ptr [rbp - 176], ecx
	mov rcx, qword ptr [rbp - 48]
	mov ecx, dword ptr [rcx - 104]
	imul ecx, dword ptr [rdx + 100]
	add ecx, dword ptr [rbp - 176]
	mov dword ptr [rbp - 184], ecx
	mov rcx, qword ptr [rbp - 48]
	mov ecx, dword ptr [rcx - 100]
	imul ecx, dword ptr [rdx + 96]
	add ecx, dword ptr [rbp - 184]
	mov dword ptr [rbp - 192], ecx
	mov rcx, qword ptr [rbp - 48]
	mov ecx, dword ptr [rcx - 96]
	imul ecx, dword ptr [rdx + 92]
	add ecx, dword ptr [rbp - 192]
	mov dword ptr [rbp - 200], ecx
	mov rcx, qword ptr [rbp - 48]
	mov ecx, dword ptr [rcx - 92]
	imul ecx, dword ptr [rdx + 88]
	add ecx, dword ptr [rbp - 200]
	mov dword ptr [rbp - 208], ecx
	mov rcx, qword ptr [rbp - 48]
	mov ecx, dword ptr [rcx - 88]
	imul ecx, dword ptr [rdx + 84]
	add ecx, dword ptr [rbp - 208]
	mov dword ptr [rbp - 216], ecx
	mov rcx, qword ptr [rbp - 48]
	mov ecx, dword ptr [rcx - 84]
	imul ecx, dword ptr [rdx + 80]
	add ecx, dword ptr [rbp - 216]
	mov dword ptr [rbp - 224], ecx
	mov rcx, qword ptr [rbp - 48]
	mov ecx, dword ptr [rcx - 80]
	imul ecx, dword ptr [rdx + 76]
	add ecx, dword ptr [rbp - 224]
	mov dword ptr [rbp - 232], ecx
	mov rcx, qword ptr [rbp - 48]
	mov ecx, dword ptr [rcx - 76]
	imul ecx, dword ptr [rdx + 72]
	add ecx, dword ptr [rbp - 232]
	mov dword ptr [rbp - 240], ecx
	mov rcx, qword ptr [rbp - 48]
	mov ecx, dword ptr [rcx - 72]
	imul ecx, dword ptr [rdx + 68]
	add ecx, dword ptr [rbp - 240]
	mov dword ptr [rbp - 264], ecx
	mov rcx, qword ptr [rbp - 48]
	mov ecx, dword ptr [rcx - 68]
	imul ecx, dword ptr [rdx + 64]
	add ecx, dword ptr [rbp - 264]
	mov dword ptr [rbp - 72], ecx
	mov rcx, qword ptr [rbp - 48]
	mov ecx, dword ptr [rcx - 64]
	imul ecx, dword ptr [rdx + 60]
	add ecx, dword ptr [rbp - 72]
	mov dword ptr [rbp - 96], ecx
	mov rcx, qword ptr [rbp - 48]
	mov ecx, dword ptr [rcx - 60]
	imul ecx, dword ptr [rdx + 56]
	add ecx, dword ptr [rbp - 96]
	mov dword ptr [rbp - 80], ecx
	mov rcx, qword ptr [rbp - 48]
	mov ecx, dword ptr [rcx - 56]
	imul ecx, dword ptr [rdx + 52]
	add ecx, dword ptr [rbp - 80]
	mov dword ptr [rbp - 88], ecx
	mov rcx, qword ptr [rbp - 48]
	mov edi, dword ptr [rcx - 52]
	imul edi, dword ptr [rdx + 48]
	add edi, dword ptr [rbp - 88]
	mov rcx, qword ptr [rbp - 48]
	mov r8d, dword ptr [rcx - 48]
	imul r8d, dword ptr [rdx + 44]
	add r8d, edi
	mov rcx, qword ptr [rbp - 48]
	mov r11d, dword ptr [rcx - 44]
	imul r11d, dword ptr [rdx + 40]
	add r11d, r8d
	mov rcx, qword ptr [rbp - 48]
	mov ebx, dword ptr [rcx - 40]
	imul ebx, dword ptr [rdx + 36]
	add ebx, r11d
	mov rcx, qword ptr [rbp - 48]
	mov r15d, dword ptr [rcx - 36]
	imul r15d, dword ptr [rdx + 32]
	add r15d, ebx
	mov rcx, qword ptr [rbp - 48]
	mov esi, dword ptr [rcx - 32]
	imul esi, dword ptr [rdx + 28]
	add esi, r15d
	mov rcx, qword ptr [rbp - 48]
	mov r12d, dword ptr [rcx - 28]
	imul r12d, dword ptr [rdx + 24]
	add r12d, esi
	mov rcx, qword ptr [rbp - 48]
	mov r13d, dword ptr [rcx - 24]
	imul r13d, dword ptr [rdx + 20]
	add r13d, r12d
	mov rcx, qword ptr [rbp - 48]
	mov r10d, dword ptr [rcx - 20]
	imul r10d, dword ptr [rdx + 16]
	add r10d, r13d
	mov rcx, qword ptr [rbp - 48]
	mov ecx, dword ptr [rcx - 16]
	imul ecx, dword ptr [rdx + 12]
	add ecx, r10d
	mov r13, qword ptr [rbp - 48]
	mov r8, rdx
	mov edx, dword ptr [rdx + 8]
	mov r10d, dword ptr [rbp - 136]
	mov r15d, dword ptr [r8 + 4]
	mov esi, dword ptr [r8]
	mov edi, dword ptr [r13 - 4]
	mov ebx, dword ptr [r13 - 12]
	mov r11d, dword ptr [r13 - 8]
	imul edx, ebx
	imul r15d, r11d
	imul esi, edi
	mov dword ptr [rbp - 88], edi
	add edx, ecx
	add esi, r15d
	add esi, edx
	mov rdx, qword ptr [rbp - 256]
	sarx edi, esi, r10d
	add edi, dword ptr [rbp - 248]
	lea ecx, [rdx - 3]
	lea rdx, [rip + jpt_12888C]
	movsxd rcx, dword ptr [rdx + 4*rcx]
	mov dword ptr [r13], edi
	add rcx, rdx
	mov rdx, r8
	jmp rcx
	imul r11d, dword ptr [rdx + 8]
	mov ecx, dword ptr [rdx + 4]
	mov r8d, dword ptr [rbp - 88]
	mov edx, dword ptr [rdx]
	mov esi, dword ptr [rbp - 136]
	xor r9d, r9d
	imul ecx, r8d
	imul edx, edi
	add ecx, r11d
	add edx, ecx
	mov rcx, qword ptr [rbp + 24]
	sarx r11d, edx, esi
	add r11d, dword ptr [rbp - 112]
	mov rdx, qword ptr [rbp + 24]
	mov dword ptr [r13 + 4], r11d
	imul r8d, dword ptr [rcx + 8]
	mov ecx, dword ptr [rcx + 4]
	mov edx, dword ptr [rdx]
	imul ecx, edi
	imul edx, r11d
	add ecx, r8d
	add edx, ecx
	sarx r10d, edx, esi
	add r10d, dword ptr [rbp - 104]
	mov rdx, qword ptr [rbp + 24]
	mov dword ptr [r13 + 8], r10d
	jmp .L12904b
	mov r9d, dword ptr [r13 - 124]
	imul r9d, dword ptr [rdx + 124]
	mov ecx, r9d
	mov r9d, dword ptr [r13 - 120]
	imul r9d, dword ptr [rdx + 120]
	add r9d, ecx
	mov ecx, r9d
	mov r9d, dword ptr [r13 - 116]
	imul r9d, dword ptr [rdx + 116]
	add r9d, ecx
	mov ecx, r9d
	mov r9d, dword ptr [r13 - 112]
	imul r9d, dword ptr [rdx + 112]
	add r9d, ecx
	mov ecx, r9d
	mov r9d, dword ptr [r13 - 108]
	imul r9d, dword ptr [rdx + 108]
	add r9d, ecx
	mov ecx, r9d
	mov r9d, dword ptr [r13 - 104]
	imul r9d, dword ptr [rdx + 104]
	add r9d, ecx
	mov ecx, r9d
	mov r9d, dword ptr [r13 - 100]
	imul r9d, dword ptr [rdx + 100]
	add r9d, ecx
	mov ecx, r9d
	mov r9d, dword ptr [r13 - 96]
	imul r9d, dword ptr [rdx + 96]
	add r9d, ecx
	mov ecx, r9d
	mov r9d, dword ptr [r13 - 92]
	imul r9d, dword ptr [rdx + 92]
	add r9d, ecx
	mov ecx, r9d
	mov r9d, dword ptr [r13 - 88]
	imul r9d, dword ptr [rdx + 88]
	add r9d, ecx
	mov ecx, r9d
	mov r9d, dword ptr [r13 - 84]
	imul r9d, dword ptr [rdx + 84]
	add r9d, ecx
	mov ecx, r9d
	mov r9d, dword ptr [r13 - 80]
	imul r9d, dword ptr [rdx + 80]
	add r9d, ecx
	mov ecx, r9d
	mov r9d, dword ptr [r13 - 76]
	imul r9d, dword ptr [rdx + 76]
	add r9d, ecx
	mov ecx, r9d
	mov r9d, dword ptr [r13 - 72]
	imul r9d, dword ptr [rdx + 72]
	add r9d, ecx
	mov ecx, r9d
	mov r9d, dword ptr [r13 - 68]
	imul r9d, dword ptr [rdx + 68]
	add r9d, ecx
	mov ecx, r9d
	mov r9d, dword ptr [r13 - 64]
	imul r9d, dword ptr [rdx + 64]
	add r9d, ecx
	mov ecx, r9d
	mov r9d, dword ptr [r13 - 60]
	imul r9d, dword ptr [rdx + 60]
	add r9d, ecx
	mov ecx, r9d
	mov r9d, dword ptr [r13 - 56]
	imul r9d, dword ptr [rdx + 56]
	add r9d, ecx
	mov ecx, r9d
	mov r9d, dword ptr [r13 - 52]
	imul r9d, dword ptr [rdx + 52]
	add r9d, ecx
	mov ecx, r9d
	mov r9d, dword ptr [r13 - 48]
	imul r9d, dword ptr [rdx + 48]
	add r9d, ecx
	mov ecx, r9d
	mov r9d, dword ptr [r13 - 44]
	imul r9d, dword ptr [rdx + 44]
	add r9d, ecx
	mov ecx, r9d
	mov r9d, dword ptr [r13 - 40]
	imul r9d, dword ptr [rdx + 40]
	add r9d, ecx
	mov ecx, r9d
	mov r9d, dword ptr [r13 - 36]
	imul r9d, dword ptr [rdx + 36]
	add r9d, ecx
	mov ecx, r9d
	mov r9d, dword ptr [r13 - 32]
	imul r9d, dword ptr [rdx + 32]
	add r9d, ecx
	mov ecx, r9d
	mov r9d, dword ptr [r13 - 28]
	imul r9d, dword ptr [rdx + 28]
	add r9d, ecx
	mov ecx, r9d
	mov r9d, dword ptr [r13 - 24]
	imul r9d, dword ptr [rdx + 24]
	add r9d, ecx
	mov ecx, r9d
	mov r9d, dword ptr [r13 - 20]
	imul r9d, dword ptr [rdx + 20]
	add r9d, ecx
	mov ecx, r9d
	mov r9d, dword ptr [r13 - 16]
	imul r9d, dword ptr [rdx + 16]
	add r9d, ecx
	imul ebx, dword ptr [rdx + 12]
	mov ecx, dword ptr [rdx + 4]
	imul r11d, dword ptr [rdx + 8]
	imul ecx, dword ptr [rbp - 88]
	mov edx, dword ptr [rdx]
	mov dword ptr [rbp - 248], edi
	xor r8d, r8d
	mov dword ptr [rbp - 272], 0
	mov dword ptr [rbp - 280], 0
	mov dword ptr [rbp - 152], 0
	mov dword ptr [rbp - 160], 0
	mov dword ptr [rbp - 168], 0
	mov dword ptr [rbp - 176], 0
	mov dword ptr [rbp - 184], 0
	mov dword ptr [rbp - 192], 0
	mov dword ptr [rbp - 200], 0
	mov dword ptr [rbp - 208], 0
	mov dword ptr [rbp - 216], 0
	mov dword ptr [rbp - 224], 0
	mov dword ptr [rbp - 232], 0
	mov dword ptr [rbp - 72], 0
	mov dword ptr [rbp - 96], 0
	mov dword ptr [rbp - 80], 0
	xor esi, esi
	xor r10d, r10d
	xor r15d, r15d
	xor r12d, r12d
	imul edx, edi
	xor edi, edi
	add ebx, r9d
	add ecx, r11d
	xor r9d, r9d
	xor r11d, r11d
	add ecx, ebx
	xor ebx, ebx
	add edx, ecx
	mov ecx, dword ptr [rbp - 136]
	sarx ecx, edx, ecx
	add ecx, dword ptr [rbp - 112]
	mov dword ptr [rbp - 112], 0
	mov dword ptr [r13 + 4], ecx
	mov dword ptr [rbp - 288], ecx
	mov rcx, qword ptr [rbp - 256]
	xor r13d, r13d
	lea edx, [rcx - 4]
	lea rcx, [rip + flac_data_3480ef0]
	mov qword ptr [rbp - 264], rdx
	movsxd rdx, dword ptr [rcx + 4*rdx]
	add rdx, rcx
	xor ecx, ecx
	mov qword ptr [rbp - 240], rdx
	xor edx, edx
	jmp qword ptr [rbp - 240]
	mov rcx, qword ptr [rbp - 48]
	mov rsi, qword ptr [rbp + 24]
	mov edx, dword ptr [rcx - 120]
	imul edx, dword ptr [rsi + 124]
	mov dword ptr [rbp - 272], edx
	mov rcx, qword ptr [rbp - 48]
	mov rsi, qword ptr [rbp + 24]
	mov edx, dword ptr [rcx - 116]
	imul edx, dword ptr [rsi + 120]
	add edx, dword ptr [rbp - 272]
	mov dword ptr [rbp - 280], edx
	mov rcx, qword ptr [rbp - 48]
	mov rsi, qword ptr [rbp + 24]
	mov edx, dword ptr [rcx - 112]
	imul edx, dword ptr [rsi + 116]
	add edx, dword ptr [rbp - 280]
	mov dword ptr [rbp - 152], edx
	mov rcx, qword ptr [rbp - 48]
	mov rsi, qword ptr [rbp + 24]
	mov edx, dword ptr [rcx - 108]
	imul edx, dword ptr [rsi + 112]
	add edx, dword ptr [rbp - 152]
	mov dword ptr [rbp - 160], edx
	mov rcx, qword ptr [rbp - 48]
	mov rsi, qword ptr [rbp + 24]
	mov edx, dword ptr [rcx - 104]
	imul edx, dword ptr [rsi + 108]
	add edx, dword ptr [rbp - 160]
	mov dword ptr [rbp - 168], edx
	mov rcx, qword ptr [rbp - 48]
	mov rsi, qword ptr [rbp + 24]
	mov edx, dword ptr [rcx - 100]
	imul edx, dword ptr [rsi + 104]
	add edx, dword ptr [rbp - 168]
	mov dword ptr [rbp - 176], edx
	mov rcx, qword ptr [rbp - 48]
	mov rsi, qword ptr [rbp + 24]
	mov edx, dword ptr [rcx - 96]
	imul edx, dword ptr [rsi + 100]
	add edx, dword ptr [rbp - 176]
	mov dword ptr [rbp - 184], edx
	mov rcx, qword ptr [rbp - 48]
	mov rsi, qword ptr [rbp + 24]
	mov edx, dword ptr [rcx - 92]
	imul edx, dword ptr [rsi + 96]
	add edx, dword ptr [rbp - 184]
	mov dword ptr [rbp - 192], edx
	mov rcx, qword ptr [rbp - 48]
	mov rsi, qword ptr [rbp + 24]
	mov edx, dword ptr [rcx - 88]
	imul edx, dword ptr [rsi + 92]
	add edx, dword ptr [rbp - 192]
	mov dword ptr [rbp - 200], edx
	mov rcx, qword ptr [rbp - 48]
	mov rsi, qword ptr [rbp + 24]
	mov edx, dword ptr [rcx - 84]
	imul edx, dword ptr [rsi + 88]
	add edx, dword ptr [rbp - 200]
	mov dword ptr [rbp - 208], edx
	mov rcx, qword ptr [rbp - 48]
	mov rsi, qword ptr [rbp + 24]
	mov edx, dword ptr [rcx - 80]
	imul edx, dword ptr [rsi + 84]
	add edx, dword ptr [rbp - 208]
	mov dword ptr [rbp - 216], edx
	mov rcx, qword ptr [rbp - 48]
	mov rsi, qword ptr [rbp + 24]
	mov edx, dword ptr [rcx - 76]
	imul edx, dword ptr [rsi + 80]
	add edx, dword ptr [rbp - 216]
	mov dword ptr [rbp - 224], edx
	mov rcx, qword ptr [rbp - 48]
	mov rsi, qword ptr [rbp + 24]
	mov edx, dword ptr [rcx - 72]
	imul edx, dword ptr [rsi + 76]
	add edx, dword ptr [rbp - 224]
	mov dword ptr [rbp - 232], edx
	mov rcx, qword ptr [rbp - 48]
	mov rsi, qword ptr [rbp + 24]
	mov edx, dword ptr [rcx - 68]
	imul edx, dword ptr [rsi + 72]
	add edx, dword ptr [rbp - 232]
	mov dword ptr [rbp - 112], edx
	mov rcx, qword ptr [rbp - 48]
	mov rsi, qword ptr [rbp + 24]
	mov edx, dword ptr [rcx - 64]
	imul edx, dword ptr [rsi + 68]
	add edx, dword ptr [rbp - 112]
	mov dword ptr [rbp - 72], edx
	mov rcx, qword ptr [rbp - 48]
	mov rsi, qword ptr [rbp + 24]
	mov edx, dword ptr [rcx - 60]
	imul edx, dword ptr [rsi + 64]
	add edx, dword ptr [rbp - 72]
	mov dword ptr [rbp - 96], edx
	mov rcx, qword ptr [rbp - 48]
	mov rsi, qword ptr [rbp + 24]
	mov edx, dword ptr [rcx - 56]
	imul edx, dword ptr [rsi + 60]
	add edx, dword ptr [rbp - 96]
	mov dword ptr [rbp - 80], edx
	mov rcx, qword ptr [rbp - 48]
	mov rsi, qword ptr [rbp + 24]
	mov edx, dword ptr [rcx - 52]
	imul edx, dword ptr [rsi + 56]
	add edx, dword ptr [rbp - 80]
	mov rcx, qword ptr [rbp - 48]
	mov rsi, qword ptr [rbp + 24]
	mov edi, dword ptr [rcx - 48]
	imul edi, dword ptr [rsi + 52]
	add edi, edx
	mov rcx, qword ptr [rbp - 48]
	mov rdx, qword ptr [rbp + 24]
	mov esi, dword ptr [rcx - 44]
	imul esi, dword ptr [rdx + 48]
	add esi, edi
	mov rcx, qword ptr [rbp - 48]
	mov rdx, qword ptr [rbp + 24]
	mov ebx, dword ptr [rcx - 40]
	imul ebx, dword ptr [rdx + 44]
	add ebx, esi
	mov rcx, qword ptr [rbp - 48]
	mov rdx, qword ptr [rbp + 24]
	mov r10d, dword ptr [rcx - 36]
	imul r10d, dword ptr [rdx + 40]
	add r10d, ebx
	mov rcx, qword ptr [rbp - 48]
	mov rdx, qword ptr [rbp + 24]
	mov r15d, dword ptr [rcx - 32]
	imul r15d, dword ptr [rdx + 36]
	add r15d, r10d
	mov rcx, qword ptr [rbp - 48]
	mov rdx, qword ptr [rbp + 24]
	mov r9d, dword ptr [rcx - 28]
	imul r9d, dword ptr [rdx + 32]
	add r9d, r15d
	mov rcx, qword ptr [rbp - 48]
	mov rdx, qword ptr [rbp + 24]
	mov r12d, dword ptr [rcx - 24]
	imul r12d, dword ptr [rdx + 28]
	add r12d, r9d
	mov rcx, qword ptr [rbp - 48]
	mov rdx, qword ptr [rbp + 24]
	mov r13d, dword ptr [rcx - 20]
	imul r13d, dword ptr [rdx + 24]
	add r13d, r12d
	mov rcx, qword ptr [rbp - 48]
	mov rdx, qword ptr [rbp + 24]
	mov r11d, dword ptr [rcx - 16]
	imul r11d, dword ptr [rdx + 20]
	add r11d, r13d
	mov rcx, qword ptr [rbp - 48]
	mov rdx, qword ptr [rbp + 24]
	mov ecx, dword ptr [rcx - 12]
	imul ecx, dword ptr [rdx + 16]
	add ecx, r11d
	mov rsi, qword ptr [rbp + 24]
	mov r13, qword ptr [rbp - 48]
	mov r9d, dword ptr [rbp - 88]
	mov edi, dword ptr [rbp - 248]
	mov r11d, dword ptr [rbp - 288]
	mov edx, dword ptr [r13 - 8]
	imul edx, dword ptr [rsi + 12]
	mov r10d, dword ptr [rsi + 8]
	mov r15d, dword ptr [rsi + 4]
	mov ebx, dword ptr [rsi]
	imul r10d, r9d
	imul r15d, edi
	imul ebx, r11d
	add edx, ecx
	mov rcx, qword ptr [rbp - 264]
	add r10d, edx
	lea rdx, [rip + jpt_128EA3]
	add r15d, r10d
	mov r10d, dword ptr [rbp - 136]
	add ebx, r15d
	movsxd rcx, dword ptr [rdx + 4*rcx]
	sarx r10d, ebx, r10d
	add r10d, dword ptr [rbp - 104]
	add rcx, rdx
	mov rdx, rsi
	mov dword ptr [r13 + 8], r10d
	jmp rcx
	mov r8d, dword ptr [r13 - 116]
	imul r8d, dword ptr [rdx + 124]
	mov ecx, r8d
	mov r8d, dword ptr [r13 - 112]
	imul r8d, dword ptr [rdx + 120]
	add r8d, ecx
	mov ecx, r8d
	mov r8d, dword ptr [r13 - 108]
	imul r8d, dword ptr [rdx + 116]
	add r8d, ecx
	mov ecx, r8d
	mov r8d, dword ptr [r13 - 104]
	imul r8d, dword ptr [rdx + 112]
	add r8d, ecx
	mov ecx, r8d
	mov r8d, dword ptr [r13 - 100]
	imul r8d, dword ptr [rdx + 108]
	add r8d, ecx
	mov ecx, r8d
	mov r8d, dword ptr [r13 - 96]
	imul r8d, dword ptr [rdx + 104]
	add r8d, ecx
	mov ecx, r8d
	mov r8d, dword ptr [r13 - 92]
	imul r8d, dword ptr [rdx + 100]
	add r8d, ecx
	mov ecx, r8d
	mov r8d, dword ptr [r13 - 88]
	imul r8d, dword ptr [rdx + 96]
	add r8d, ecx
	mov ecx, r8d
	mov r8d, dword ptr [r13 - 84]
	imul r8d, dword ptr [rdx + 92]
	add r8d, ecx
	mov ecx, r8d
	mov r8d, dword ptr [r13 - 80]
	imul r8d, dword ptr [rdx + 88]
	add r8d, ecx
	mov ecx, r8d
	mov r8d, dword ptr [r13 - 76]
	imul r8d, dword ptr [rdx + 84]
	add r8d, ecx
	mov ecx, r8d
	mov r8d, dword ptr [r13 - 72]
	imul r8d, dword ptr [rdx + 80]
	add r8d, ecx
	mov ecx, r8d
	mov r8d, dword ptr [r13 - 68]
	imul r8d, dword ptr [rdx + 76]
	add r8d, ecx
	mov ecx, r8d
	mov r8d, dword ptr [r13 - 64]
	imul r8d, dword ptr [rdx + 72]
	add r8d, ecx
	mov ecx, r8d
	mov r8d, dword ptr [r13 - 60]
	imul r8d, dword ptr [rdx + 68]
	add r8d, ecx
	mov ecx, r8d
	mov r8d, dword ptr [r13 - 56]
	imul r8d, dword ptr [rdx + 64]
	add r8d, ecx
	mov ecx, r8d
	mov r8d, dword ptr [r13 - 52]
	imul r8d, dword ptr [rdx + 60]
	add r8d, ecx
	mov ecx, r8d
	mov r8d, dword ptr [r13 - 48]
	imul r8d, dword ptr [rdx + 56]
	add r8d, ecx
	mov ecx, r8d
	mov r8d, dword ptr [r13 - 44]
	imul r8d, dword ptr [rdx + 52]
	add r8d, ecx
	mov ecx, r8d
	mov r8d, dword ptr [r13 - 40]
	imul r8d, dword ptr [rdx + 48]
	add r8d, ecx
	mov ecx, r8d
	mov r8d, dword ptr [r13 - 36]
	imul r8d, dword ptr [rdx + 44]
	add r8d, ecx
	mov ecx, r8d
	mov r8d, dword ptr [r13 - 32]
	imul r8d, dword ptr [rdx + 40]
	add r8d, ecx
	mov ecx, r8d
	mov r8d, dword ptr [r13 - 28]
	imul r8d, dword ptr [rdx + 36]
	add r8d, ecx
	mov ecx, r8d
	mov r8d, dword ptr [r13 - 24]
	imul r8d, dword ptr [rdx + 32]
	add r8d, ecx
	mov ecx, r8d
	mov r8d, dword ptr [r13 - 20]
	imul r8d, dword ptr [rdx + 28]
	add r8d, ecx
	mov ecx, r8d
	mov r8d, dword ptr [r13 - 16]
	imul r8d, dword ptr [rdx + 24]
	add r8d, ecx
	mov ecx, r8d
	mov r8d, dword ptr [r13 - 12]
	imul r8d, dword ptr [rdx + 20]
	add r8d, ecx
	mov ecx, r8d
	mov r8d, dword ptr [r13 - 8]
	imul r8d, dword ptr [rdx + 16]
	add r8d, ecx
	imul r9d, dword ptr [rdx + 12]
	add r9d, r8d
.L12904b:
	imul edi, dword ptr [rdx + 8]
	mov r15, qword ptr [rbp - 144]
	mov r12d, dword ptr [rbp - 52]
	mov esi, dword ptr [rbp - 64]
	lea rbx, [rip + flac_data_3483ab0]
	add edi, r9d
.L129067:
	imul r11d, dword ptr [rdx + 4]
	add r11d, edi
.L12906f:
	imul r10d, dword ptr [rdx]
	mov ecx, dword ptr [rbp - 136]
	add r10d, r11d
	sarx ecx, r10d, ecx
	add ecx, esi
	mov dword ptr [r13 + 12], ecx
	mov rcx, qword ptr [rbp - 312]
	add r13, 16
	cmp r13, qword ptr [rbp - 304]
	jb .L1269b8
	jmp .L12bd79
.L1290a4:
	test r12d, r12d
	je .L12bd7e
	mov rax, -1
	xor esi, esi
	lea r13, [rip + flac_data_3483ab0]
	shlx rax, rax, r15
	not eax
	mov qword ptr [rbp - 80], rax
	lea eax, [rcx + 1]
	mov qword ptr [rbp - 256], rax
	mov eax, 63
	sub eax, ecx
	mov qword ptr [rbp - 88], rax
	mov eax, r12d
	mov qword ptr [rbp - 136], rax
	mov rax, qword ptr [r14 + 4152]
	jmp .L129147
.L1290f0:
	mov rcx, qword ptr [rbp - 256]
	shlx rax, rax, rcx
	add r15d, ecx
.L1290ff:
	mov rcx, qword ptr [rbp - 144]
	and ebx, dword ptr [rbp - 80]
	mov qword ptr [r14 + 4152], rax
	mov dword ptr [r14 + 52], r15d
	lea rdi, [rip + flac_data_aeed10]
	mov rsi, qword ptr [rbp - 48]
	shlx ecx, r12d, ecx
	or ecx, ebx
	mov edx, ecx
	and ecx, 1
	shr edx
	xor edx, dword ptr [rdi + 4*rcx]
	mov rcx, qword ptr [rbp + 32]
	mov dword ptr [rcx + 4*rsi], edx
	inc rsi
	cmp rsi, qword ptr [rbp - 136]
	je .L12bd7e
.L129147:
	mov r15d, dword ptr [r14 + 52]
	mov qword ptr [rbp - 48], rsi
	test rax, rax
	je .L129360
	mov rcx, rax
	shr rcx, 60
	je .L129180
	lea rdx, [rip + flac_data_3483cb0]
	mov r12d, dword ptr [rdx + 4*rcx]
	jmp .L129209
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L129180:
	mov rcx, rax
	mov rdx, rax
	xor esi, esi
	movabs r8, 281474976710656
	shr rcx, 32
	shl rdx, 32
	test rcx, rcx
	cmovne rdx, rax
	sete sil
	mov rdi, rdx
	shl esi, 5
	shl rdi, 16
	cmp rdx, r8
	lea ecx, [rsi + 16]
	movabs r8, 72057594037927936
	cmovae rdi, rdx
	cmovae ecx, esi
	mov rsi, rdi
	lea edx, [rcx + 8]
	shl rsi, 8
	cmp rdi, r8
	cmovae rsi, rdi
	cmovae edx, ecx
	movabs rdi, 1152921504606846976
	mov rcx, rsi
	lea r12d, [rdx + 4]
	shl rcx, 4
	cmp rsi, rdi
	cmovae rcx, rsi
	cmovae r12d, edx
	lea rdx, [rip + flac_data_3483cb0]
	shr rcx, 60
	add r12d, dword ptr [rdx + 4*rcx]
.L129209:
	dec r12d
	cmp r12d, 63
	ja .L129360
	mov ecx, r12d
.L129219:
	shlx rax, rax, rcx
	add r15d, ecx
	mov rcx, qword ptr [rbp - 88]
	shrx rbx, rax, rcx
	cmp r15d, ecx
	jbe .L1290f0
	sub r15d, ecx
	lea eax, [r15 - 1]
	cmp eax, 31
	jae .L12ca3d
	mov esi, dword ptr [r14 + 48]
	cmp rsi, 511
	ja .L12963d
	movzx edx, word ptr [r14 + 4160]
	mov eax, dword ptr [r14 + 4176]
	cmp rax, 7
	ja .L129720
	lea rdi, [rip + jpt_129282]
	mov rcx, qword ptr [r14 + 4168]
	movsxd rax, dword ptr [rdi + 4*rax]
	add rax, rdi
	jmp rax
	mov eax, edx
	movzx edx, dx
	mov rdi, rcx
	shr rdi, 56
	shr edx, 8
	shl eax, 8
	xor edx, edi
	mov rdi, rcx
	movzx edx, word ptr [r13 + 2*rdx]
	shr rdi, 48
	xor eax, edx
	shl edx, 8
	movzx eax, ah
	xor edi, eax
	movzx eax, dil
	movzx edi, word ptr [r13 + 2*rax]
	mov rax, rcx
	shr rax, 40
	xor edx, edi
	shl edi, 8
	movzx edx, dh
	xor eax, edx
	movzx eax, al
	movzx edx, word ptr [r13 + 2*rax]
	mov rax, rcx
	shr rax, 32
	xor edi, edx
	shl edx, 8
	mov r8d, edx
	mov edx, edi
	movzx edi, dh
	mov edx, r8d
	mov r8d, ecx
	xor eax, edi
	mov edi, ecx
	shr r8d, 16
	movzx eax, al
	shr edi, 24
	movzx eax, word ptr [r13 + 2*rax]
	xor edx, eax
	shl eax, 8
	movzx edx, dh
	xor edx, edi
	movzx edx, word ptr [r13 + 2*rdx]
	xor eax, edx
	shl edx, 8
	movzx edi, ah
	xor edx, ecx
	xor edi, r8d
	movzx eax, dil
	movzx eax, word ptr [r13 + 2*rax]
	xor edx, eax
	shl eax, 8
	movzx edx, dh
	movzx edx, word ptr [r13 + 2*rdx]
	xor eax, edx
	shl edx, 8
	movzx eax, ah
	xor eax, ecx
	movzx eax, al
	xor dx, word ptr [r13 + 2*rax]
	mov word ptr [r14 + 4160], dx
	jmp .L129733
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L129360:
	mov r12d, 64
	sub r12d, r15d
	jmp .L129381
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L129370:
	mov ecx, 64
.L129375:
	add r12d, ecx
	cmp ecx, 64
	jb .L129219
.L129381:
	mov eax, dword ptr [r14 + 48]
	cmp rax, 511
	ja .L129490
	movzx edx, word ptr [r14 + 4160]
	mov esi, dword ptr [r14 + 4176]
	cmp rsi, 7
	ja .L129561
	lea rdi, [rip + jpt_1293BF]
	mov rcx, qword ptr [r14 + 4168]
	movsxd rsi, dword ptr [rdi + 4*rsi]
	add rsi, rdi
	jmp rsi
	mov ebx, edx
	movzx edx, dx
	mov rsi, rcx
	shr rsi, 56
	shr edx, 8
	shl ebx, 8
	xor edx, esi
	mov rsi, rcx
	movzx edx, word ptr [r13 + 2*rdx]
	shr rsi, 48
	xor ebx, edx
	shl edx, 8
	movzx edi, bh
	xor esi, edi
	movzx esi, sil
	movzx ebx, word ptr [r13 + 2*rsi]
	mov rsi, rcx
	shr rsi, 40
	xor edx, ebx
	shl ebx, 8
	movzx edx, dh
	xor esi, edx
	movzx edx, sil
	mov rsi, rcx
	movzx edx, word ptr [r13 + 2*rdx]
	shr rsi, 32
	xor ebx, edx
	shl edx, 8
	movzx edi, bh
	xor esi, edi
	movzx esi, sil
	movzx ebx, word ptr [r13 + 2*rsi]
	mov esi, ecx
	shr esi, 24
	xor edx, ebx
	shl ebx, 8
	movzx edx, dh
	xor edx, esi
	mov esi, ecx
	movzx edx, word ptr [r13 + 2*rdx]
	shr esi, 16
	xor ebx, edx
	shl edx, 8
	movzx edi, bh
	xor edx, ecx
	xor edi, esi
	movzx esi, dil
	movzx ebx, word ptr [r13 + 2*rsi]
	xor edx, ebx
	shl ebx, 8
	movzx edx, dh
	movzx edx, word ptr [r13 + 2*rdx]
	xor ebx, edx
	shl edx, 8
	movzx esi, bh
	xor esi, ecx
	movzx ecx, sil
	xor dx, word ptr [r13 + 2*rcx]
	mov word ptr [r14 + 4160], dx
	jmp .L129574
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L129490:
	mov rdi, r14
	call drflac__reload_cache
	test eax, eax
	je .L12ca29
	mov rax, qword ptr [r14 + 4152]
	mov r15d, dword ptr [r14 + 52]
	test rax, rax
	jne .L129598
	jmp .L129370
	movzx edi, dx
	mov rsi, rcx
	shl edx, 8
	shr rsi, 48
	shr edi, 8
	xor esi, edi
	movzx esi, sil
	xor dx, word ptr [r13 + 2*rsi]
	movzx edi, dx
	mov rsi, rcx
	shl edx, 8
	shr rsi, 40
	shr edi, 8
	xor esi, edi
	movzx esi, sil
	xor dx, word ptr [r13 + 2*rsi]
	movzx edi, dx
	mov rsi, rcx
	shl edx, 8
	shr rsi, 32
	shr edi, 8
	xor esi, edi
	movzx esi, sil
	xor dx, word ptr [r13 + 2*rsi]
	movzx edi, dx
	mov esi, ecx
	shl edx, 8
	shr esi, 24
	shr edi, 8
	xor edi, esi
	xor dx, word ptr [r13 + 2*rdi]
	movzx edi, dx
	mov esi, ecx
	shl edx, 8
	shr esi, 16
	shr edi, 8
	xor edi, esi
	movzx esi, dil
	xor dx, word ptr [r13 + 2*rsi]
	mov ebx, ecx
	xor ebx, edx
	shl edx, 8
	movzx esi, bh
	xor dx, word ptr [r13 + 2*rsi]
	movzx esi, dx
	shl edx, 8
	shr esi, 8
	xor ecx, esi
	movzx ecx, cl
	xor dx, word ptr [r13 + 2*rcx]
.L129561:
	mov word ptr [r14 + 4160], dx
	mov dword ptr [r14 + 4176], 0
.L129574:
	lea ecx, [rax + 1]
	xor r15d, r15d
	mov dword ptr [r14 + 48], ecx
	mov rax, qword ptr [r14 + 8*rax + 56]
	movbe qword ptr [r14 + 4168], rax
	bswap rax
	test rax, rax
	je .L129370
.L129598:
	mov rcx, rax
	shr rcx, 60
	je .L1295b0
	lea rdx, [rip + flac_data_3483cb0]
	mov ecx, dword ptr [rdx + 4*rcx]
	jmp .L129636
.L1295b0:
	mov rcx, rax
	mov rdx, rax
	xor esi, esi
	movabs r8, 281474976710656
	shr rcx, 32
	shl rdx, 32
	test rcx, rcx
	cmovne rdx, rax
	sete sil
	mov rdi, rdx
	shl esi, 5
	shl rdi, 16
	cmp rdx, r8
	lea ecx, [rsi + 16]
	movabs r8, 72057594037927936
	cmovae rdi, rdx
	cmovae ecx, esi
	mov rsi, rdi
	lea edx, [rcx + 8]
	shl rsi, 8
	cmp rdi, r8
	movabs r8, 1152921504606846976
	cmovae rsi, rdi
	cmovae edx, ecx
	mov rdi, rsi
	lea ecx, [rdx + 4]
	shl rdi, 4
	cmp rsi, r8
	cmovae rdi, rsi
	cmovae ecx, edx
	lea rdx, [rip + flac_data_3483cb0]
	shr rdi, 60
	add ecx, dword ptr [rdx + 4*rdi]
.L129636:
	dec ecx
	jmp .L129375
.L12963d:
	mov rdi, r14
	call drflac__reload_cache
	mov ecx, eax
	xor eax, eax
	test ecx, ecx
	je .L12ca2b
	mov edx, dword ptr [r14 + 52]
	mov esi, 64
	mov ecx, r15d
	sub rsi, rdx
	cmp rsi, rcx
	jb .L12ca2b
	mov rax, qword ptr [r14 + 4152]
	add edx, r15d
	mov r15d, edx
	jmp .L12974e
	movzx edi, dx
	mov rax, rcx
	shl edx, 8
	shr rax, 48
	shr edi, 8
	xor eax, edi
	movzx eax, al
	xor dx, word ptr [r13 + 2*rax]
	movzx edi, dx
	mov rax, rcx
	shl edx, 8
	shr rax, 40
	shr edi, 8
	xor eax, edi
	movzx eax, al
	xor dx, word ptr [r13 + 2*rax]
	movzx edi, dx
	mov rax, rcx
	shl edx, 8
	shr rax, 32
	shr edi, 8
	xor eax, edi
	movzx eax, al
	xor dx, word ptr [r13 + 2*rax]
	movzx edi, dx
	mov eax, ecx
	shl edx, 8
	shr eax, 24
	shr edi, 8
	xor edi, eax
	xor dx, word ptr [r13 + 2*rdi]
	movzx edi, dx
	mov eax, ecx
	shl edx, 8
	shr eax, 16
	shr edi, 8
	xor edi, eax
	movzx eax, dil
	xor dx, word ptr [r13 + 2*rax]
	mov eax, ecx
	xor eax, edx
	shl edx, 8
	movzx eax, ah
	xor dx, word ptr [r13 + 2*rax]
	movzx eax, dx
	shl edx, 8
	shr eax, 8
	xor ecx, eax
	movzx eax, cl
	xor dx, word ptr [r13 + 2*rax]
.L129720:
	mov word ptr [r14 + 4160], dx
	mov dword ptr [r14 + 4176], 0
.L129733:
	lea eax, [rsi + 1]
	mov ecx, r15d
	mov dword ptr [r14 + 48], eax
	mov rax, qword ptr [r14 + 8*rsi + 56]
	movbe qword ptr [r14 + 4168], rax
	bswap rax
.L12974e:
	mov edx, ecx
	neg dl
	shrx rdx, rax, rdx
	shlx rax, rax, rcx
	or rbx, rdx
	jmp .L1290ff
.L129764:
	mov rcx, rdx
	test edx, edx
	je .L12bd79
	mov rax, qword ptr [rbp - 296]
	lea rbx, [rip + flac_data_3483ab0]
	mov qword ptr [rbp - 312], rcx
	lea edx, [rax + 1]
	mov qword ptr [rbp - 96], rdx
	mov edx, 63
	sub edx, eax
	mov eax, dword ptr [rbp - 136]
	mov qword ptr [rbp - 128], rdx
	mov qword ptr [rbp - 120], rax
	mov rax, qword ptr [r14 + 4152]
.L1297a7:
	mov r15d, dword ptr [r14 + 52]
	test rax, rax
	je .L1299c7
	mov rcx, rax
	shr rcx, 60
	je .L1297cc
	lea rdx, [rip + flac_data_3483cb0]
	mov ecx, dword ptr [rdx + 4*rcx]
	jmp .L129858
.L1297cc:
	mov rcx, rax
	mov rdx, rax
	xor esi, esi
	movabs r8, 281474976710656
	shr rcx, 32
	shl rdx, 32
	test rcx, rcx
	cmovne rdx, rax
	sete sil
	mov rdi, rdx
	shl esi, 5
	shl rdi, 16
	cmp rdx, r8
	lea ecx, [rsi + 16]
	movabs r8, 72057594037927936
	cmovae rdi, rdx
	cmovae ecx, esi
	mov rsi, rdi
	lea edx, [rcx + 8]
	shl rsi, 8
	cmp rdi, r8
	cmovae rsi, rdi
	cmovae edx, ecx
	movabs rdi, 1152921504606846976
	mov rcx, rsi
	lea r8d, [rdx + 4]
	shl rcx, 4
	cmp rsi, rdi
	cmovae rcx, rsi
	cmovae r8d, edx
	lea rdx, [rip + flac_data_3483cb0]
	shr rcx, 60
	add r8d, dword ptr [rdx + 4*rcx]
	mov ecx, r8d
.L129858:
	dec ecx
	cmp ecx, 63
	ja .L1299c7
	mov dword ptr [rbp - 88], ecx
.L129866:
	shlx rax, rax, rcx
	add r15d, ecx
	mov rcx, qword ptr [rbp - 128]
	shrx rdx, rax, rcx
	mov qword ptr [rbp - 72], rdx
	cmp r15d, ecx
	jbe .L129cdd
	sub r15d, ecx
	lea eax, [r15 - 1]
	cmp eax, 31
	jae .L12ca3d
	mov eax, dword ptr [r14 + 48]
	cmp rax, 511
	ja .L129cee
	movzx edx, word ptr [r14 + 4160]
	mov esi, dword ptr [r14 + 4176]
	cmp rsi, 7
	ja .L129dcc
	lea rdi, [rip + jpt_1298D2]
	mov rcx, qword ptr [r14 + 4168]
	movsxd rsi, dword ptr [rdi + 4*rsi]
	add rsi, rdi
	jmp rsi
	mov ebx, edx
	movzx edx, dx
	mov rsi, rcx
	lea r8, [rip + flac_data_3483ab0]
	shr rsi, 56
	shr edx, 8
	shl ebx, 8
	xor edx, esi
	lea rsi, [rip + flac_data_3483ab0]
	movzx edx, word ptr [rsi + 2*rdx]
	mov rsi, rcx
	shr rsi, 48
	xor ebx, edx
	shl edx, 8
	movzx edi, bh
	xor esi, edi
	lea rdi, [rip + flac_data_3483ab0]
	movzx esi, sil
	movzx ebx, word ptr [rdi + 2*rsi]
	mov rsi, rcx
	shr rsi, 40
	xor edx, ebx
	shl ebx, 8
	movzx edx, dh
	xor esi, edx
	movzx edx, sil
	lea rsi, [rip + flac_data_3483ab0]
	movzx edx, word ptr [rsi + 2*rdx]
	mov rsi, rcx
	shr rsi, 32
	xor ebx, edx
	shl edx, 8
	movzx edi, bh
	xor esi, edi
	lea rdi, [rip + flac_data_3483ab0]
	movzx esi, sil
	movzx ebx, word ptr [rdi + 2*rsi]
	mov esi, ecx
	shr esi, 24
	xor edx, ebx
	shl ebx, 8
	movzx edx, dh
	xor edx, esi
	lea rsi, [rip + flac_data_3483ab0]
	movzx edx, word ptr [rsi + 2*rdx]
	mov esi, ecx
	shr esi, 16
	xor ebx, edx
	shl edx, 8
	movzx edi, bh
	xor edx, ecx
	xor edi, esi
	movzx esi, dil
	movzx ebx, word ptr [r8 + 2*rsi]
	lea rsi, [rip + flac_data_3483ab0]
	xor edx, ebx
	shl ebx, 8
	movzx edx, dh
	movzx edx, word ptr [rsi + 2*rdx]
	xor ebx, edx
	shl edx, 8
	movzx esi, bh
	lea rbx, [rip + flac_data_3483ab0]
	xor esi, ecx
	movzx ecx, sil
	xor dx, word ptr [rbx + 2*rcx]
	mov word ptr [r14 + 4160], dx
	jmp .L129ddf
.L1299c7:
	mov eax, 64
	sub eax, r15d
	mov dword ptr [rbp - 88], eax
	jmp .L1299f1
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1299e0:
	mov ecx, 64
.L1299e5:
	add dword ptr [rbp - 88], ecx
	cmp ecx, 64
	jb .L129866
.L1299f1:
	mov eax, dword ptr [r14 + 48]
	cmp rax, 511
	ja .L129b30
	movzx edx, word ptr [r14 + 4160]
	mov esi, dword ptr [r14 + 4176]
	cmp rsi, 7
	ja .L129bf9
	lea rdi, [rip + jpt_129A2F]
	mov rcx, qword ptr [r14 + 4168]
	movsxd rsi, dword ptr [rdi + 4*rsi]
	add rsi, rdi
	jmp rsi
	mov ebx, edx
	movzx edx, dx
	mov rsi, rcx
	lea r8, [rip + flac_data_3483ab0]
	shr rsi, 56
	shr edx, 8
	shl ebx, 8
	xor edx, esi
	lea rsi, [rip + flac_data_3483ab0]
	movzx edx, word ptr [rsi + 2*rdx]
	mov rsi, rcx
	shr rsi, 48
	xor ebx, edx
	shl edx, 8
	movzx edi, bh
	xor esi, edi
	lea rdi, [rip + flac_data_3483ab0]
	movzx esi, sil
	movzx ebx, word ptr [rdi + 2*rsi]
	mov rsi, rcx
	shr rsi, 40
	xor edx, ebx
	shl ebx, 8
	movzx edx, dh
	xor esi, edx
	movzx edx, sil
	lea rsi, [rip + flac_data_3483ab0]
	movzx edx, word ptr [rsi + 2*rdx]
	mov rsi, rcx
	shr rsi, 32
	xor ebx, edx
	shl edx, 8
	movzx edi, bh
	xor esi, edi
	lea rdi, [rip + flac_data_3483ab0]
	movzx esi, sil
	movzx ebx, word ptr [rdi + 2*rsi]
	mov esi, ecx
	shr esi, 24
	xor edx, ebx
	shl ebx, 8
	movzx edx, dh
	xor edx, esi
	lea rsi, [rip + flac_data_3483ab0]
	movzx edx, word ptr [rsi + 2*rdx]
	mov esi, ecx
	shr esi, 16
	xor ebx, edx
	shl edx, 8
	movzx edi, bh
	xor edx, ecx
	xor edi, esi
	movzx esi, dil
	movzx ebx, word ptr [r8 + 2*rsi]
	lea rsi, [rip + flac_data_3483ab0]
	xor edx, ebx
	shl ebx, 8
	movzx edx, dh
	movzx edx, word ptr [rsi + 2*rdx]
	xor ebx, edx
	shl edx, 8
	movzx esi, bh
	lea rbx, [rip + flac_data_3483ab0]
	xor esi, ecx
	movzx ecx, sil
	xor dx, word ptr [rbx + 2*rcx]
	mov word ptr [r14 + 4160], dx
	jmp .L129c0c
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L129b30:
	mov rdi, r14
	call drflac__reload_cache
	test eax, eax
	je .L12ca29
	mov rax, qword ptr [r14 + 4152]
	mov r15d, dword ptr [r14 + 52]
	test rax, rax
	jne .L129c30
	jmp .L1299e0
	movzx edi, dx
	mov rsi, rcx
	shl edx, 8
	shr rsi, 48
	shr edi, 8
	xor esi, edi
	movzx esi, sil
	xor dx, word ptr [rbx + 2*rsi]
	movzx edi, dx
	mov rsi, rcx
	shl edx, 8
	shr rsi, 40
	shr edi, 8
	xor esi, edi
	movzx esi, sil
	xor dx, word ptr [rbx + 2*rsi]
	movzx edi, dx
	mov rsi, rcx
	shl edx, 8
	shr rsi, 32
	shr edi, 8
	xor esi, edi
	movzx esi, sil
	xor dx, word ptr [rbx + 2*rsi]
	movzx edi, dx
	mov esi, ecx
	shl edx, 8
	shr esi, 24
	shr edi, 8
	xor edi, esi
	xor dx, word ptr [rbx + 2*rdi]
	movzx edi, dx
	mov esi, ecx
	shl edx, 8
	shr esi, 16
	shr edi, 8
	xor edi, esi
	movzx esi, dil
	xor dx, word ptr [rbx + 2*rsi]
	mov rdi, rbx
	mov ebx, ecx
	xor ebx, edx
	shl edx, 8
	movzx esi, bh
	mov rbx, rdi
	xor dx, word ptr [rdi + 2*rsi]
	movzx esi, dx
	shl edx, 8
	shr esi, 8
	xor ecx, esi
	movzx ecx, cl
	xor dx, word ptr [rbx + 2*rcx]
.L129bf9:
	mov word ptr [r14 + 4160], dx
	mov dword ptr [r14 + 4176], 0
.L129c0c:
	lea ecx, [rax + 1]
	xor r15d, r15d
	mov dword ptr [r14 + 48], ecx
	mov rax, qword ptr [r14 + 8*rax + 56]
	movbe qword ptr [r14 + 4168], rax
	bswap rax
	test rax, rax
	je .L1299e0
.L129c30:
	mov rcx, rax
	shr rcx, 60
	je .L129c50
	lea rdx, [rip + flac_data_3483cb0]
	mov ecx, dword ptr [rdx + 4*rcx]
	jmp .L129cd6
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L129c50:
	mov rcx, rax
	mov rdx, rax
	xor esi, esi
	movabs r8, 281474976710656
	shr rcx, 32
	shl rdx, 32
	test rcx, rcx
	cmovne rdx, rax
	sete sil
	mov rdi, rdx
	shl esi, 5
	shl rdi, 16
	cmp rdx, r8
	lea ecx, [rsi + 16]
	movabs r8, 72057594037927936
	cmovae rdi, rdx
	cmovae ecx, esi
	mov rsi, rdi
	lea edx, [rcx + 8]
	shl rsi, 8
	cmp rdi, r8
	movabs r8, 1152921504606846976
	cmovae rsi, rdi
	cmovae edx, ecx
	mov rdi, rsi
	lea ecx, [rdx + 4]
	shl rdi, 4
	cmp rsi, r8
	cmovae rdi, rsi
	cmovae ecx, edx
	lea rdx, [rip + flac_data_3483cb0]
	shr rdi, 60
	add ecx, dword ptr [rdx + 4*rdi]
.L129cd6:
	dec ecx
	jmp .L1299e5
.L129cdd:
	mov rcx, qword ptr [rbp - 96]
	shlx rax, rax, rcx
	add r15d, ecx
	jmp .L129e0c
.L129cee:
	mov rdi, r14
	call drflac__reload_cache
	mov ecx, eax
	xor eax, eax
	test ecx, ecx
	je .L12ca2b
	mov edx, dword ptr [r14 + 52]
	mov esi, 64
	mov ecx, r15d
	sub rsi, rdx
	cmp rsi, rcx
	jb .L12ca2b
	mov rax, qword ptr [r14 + 4152]
	add edx, r15d
	mov r15d, edx
	jmp .L129dfa
	movzx edi, dx
	mov rsi, rcx
	shl edx, 8
	shr rsi, 48
	shr edi, 8
	xor esi, edi
	movzx esi, sil
	xor dx, word ptr [rbx + 2*rsi]
	movzx edi, dx
	mov rsi, rcx
	shl edx, 8
	shr rsi, 40
	shr edi, 8
	xor esi, edi
	movzx esi, sil
	xor dx, word ptr [rbx + 2*rsi]
	movzx edi, dx
	mov rsi, rcx
	shl edx, 8
	shr rsi, 32
	shr edi, 8
	xor esi, edi
	movzx esi, sil
	xor dx, word ptr [rbx + 2*rsi]
	movzx edi, dx
	mov esi, ecx
	shl edx, 8
	shr esi, 24
	shr edi, 8
	xor edi, esi
	xor dx, word ptr [rbx + 2*rdi]
	movzx edi, dx
	mov esi, ecx
	shl edx, 8
	shr esi, 16
	shr edi, 8
	xor edi, esi
	movzx esi, dil
	xor dx, word ptr [rbx + 2*rsi]
	mov rdi, rbx
	mov ebx, ecx
	xor ebx, edx
	shl edx, 8
	movzx esi, bh
	mov rbx, rdi
	xor dx, word ptr [rdi + 2*rsi]
	movzx esi, dx
	shl edx, 8
	shr esi, 8
	xor ecx, esi
	movzx ecx, cl
	xor dx, word ptr [rbx + 2*rcx]
.L129dcc:
	mov word ptr [r14 + 4160], dx
	mov dword ptr [r14 + 4176], 0
.L129ddf:
	lea ecx, [rax + 1]
	mov dword ptr [r14 + 48], ecx
	mov ecx, r15d
	mov rax, qword ptr [r14 + 8*rax + 56]
	movbe qword ptr [r14 + 4168], rax
	bswap rax
.L129dfa:
	mov edx, ecx
	neg dl
	shrx rdx, rax, rdx
	shlx rax, rax, rcx
	or qword ptr [rbp - 72], rdx
.L129e0c:
	mov qword ptr [r14 + 4152], rax
	mov dword ptr [r14 + 52], r15d
	test rax, rax
	je .L12a037
	mov rcx, rax
	shr rcx, 60
	je .L129e38
	lea rdx, [rip + flac_data_3483cb0]
	mov ecx, dword ptr [rdx + 4*rcx]
	jmp .L129ec4
.L129e38:
	mov rcx, rax
	mov rdx, rax
	xor esi, esi
	movabs r8, 281474976710656
	shr rcx, 32
	shl rdx, 32
	test rcx, rcx
	cmovne rdx, rax
	sete sil
	mov rdi, rdx
	shl esi, 5
	shl rdi, 16
	cmp rdx, r8
	lea ecx, [rsi + 16]
	movabs r8, 72057594037927936
	cmovae rdi, rdx
	cmovae ecx, esi
	mov rsi, rdi
	lea edx, [rcx + 8]
	shl rsi, 8
	cmp rdi, r8
	cmovae rsi, rdi
	cmovae edx, ecx
	movabs rdi, 1152921504606846976
	mov rcx, rsi
	lea r8d, [rdx + 4]
	shl rcx, 4
	cmp rsi, rdi
	cmovae rcx, rsi
	cmovae r8d, edx
	lea rdx, [rip + flac_data_3483cb0]
	shr rcx, 60
	add r8d, dword ptr [rdx + 4*rcx]
	mov ecx, r8d
.L129ec4:
	dec ecx
	cmp ecx, 63
	ja .L12a037
	mov dword ptr [rbp - 80], ecx
.L129ed2:
	shlx rax, rax, rcx
	add r15d, ecx
	mov rcx, qword ptr [rbp - 128]
	mov qword ptr [rbp - 48], r13
	shrx rdx, rax, rcx
	mov qword ptr [rbp - 64], rdx
	cmp r15d, ecx
	jbe .L12a34d
	sub r15d, ecx
	lea eax, [r15 - 1]
	cmp eax, 31
	jae .L12ca3d
	mov eax, dword ptr [r14 + 48]
	cmp rax, 511
	ja .L12a35e
	movzx edx, word ptr [r14 + 4160]
	mov esi, dword ptr [r14 + 4176]
	cmp rsi, 7
	ja .L12a43c
	lea rdi, [rip + jpt_129F42]
	mov rcx, qword ptr [r14 + 4168]
	movsxd rsi, dword ptr [rdi + 4*rsi]
	add rsi, rdi
	jmp rsi
	mov ebx, edx
	movzx edx, dx
	mov rsi, rcx
	lea r8, [rip + flac_data_3483ab0]
	shr rsi, 56
	shr edx, 8
	shl ebx, 8
	xor edx, esi
	lea rsi, [rip + flac_data_3483ab0]
	movzx edx, word ptr [rsi + 2*rdx]
	mov rsi, rcx
	shr rsi, 48
	xor ebx, edx
	shl edx, 8
	movzx edi, bh
	xor esi, edi
	lea rdi, [rip + flac_data_3483ab0]
	movzx esi, sil
	movzx ebx, word ptr [rdi + 2*rsi]
	mov rsi, rcx
	shr rsi, 40
	xor edx, ebx
	shl ebx, 8
	movzx edx, dh
	xor esi, edx
	movzx edx, sil
	lea rsi, [rip + flac_data_3483ab0]
	movzx edx, word ptr [rsi + 2*rdx]
	mov rsi, rcx
	shr rsi, 32
	xor ebx, edx
	shl edx, 8
	movzx edi, bh
	xor esi, edi
	lea rdi, [rip + flac_data_3483ab0]
	movzx esi, sil
	movzx ebx, word ptr [rdi + 2*rsi]
	mov esi, ecx
	shr esi, 24
	xor edx, ebx
	shl ebx, 8
	movzx edx, dh
	xor edx, esi
	lea rsi, [rip + flac_data_3483ab0]
	movzx edx, word ptr [rsi + 2*rdx]
	mov esi, ecx
	shr esi, 16
	xor ebx, edx
	shl edx, 8
	movzx edi, bh
	xor edx, ecx
	xor edi, esi
	movzx esi, dil
	movzx ebx, word ptr [r8 + 2*rsi]
	lea rsi, [rip + flac_data_3483ab0]
	xor edx, ebx
	shl ebx, 8
	movzx edx, dh
	movzx edx, word ptr [rsi + 2*rdx]
	xor ebx, edx
	shl edx, 8
	movzx esi, bh
	lea rbx, [rip + flac_data_3483ab0]
	xor esi, ecx
	movzx ecx, sil
	xor dx, word ptr [rbx + 2*rcx]
	mov word ptr [r14 + 4160], dx
	jmp .L12a44f
.L12a037:
	mov eax, 64
	sub eax, r15d
	mov dword ptr [rbp - 80], eax
	jmp .L12a061
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L12a050:
	mov ecx, 64
.L12a055:
	add dword ptr [rbp - 80], ecx
	cmp ecx, 64
	jb .L129ed2
.L12a061:
	mov eax, dword ptr [r14 + 48]
	cmp rax, 511
	ja .L12a1a0
	movzx edx, word ptr [r14 + 4160]
	mov esi, dword ptr [r14 + 4176]
	cmp rsi, 7
	ja .L12a269
	lea rdi, [rip + jpt_12A09F]
	mov rcx, qword ptr [r14 + 4168]
	movsxd rsi, dword ptr [rdi + 4*rsi]
	add rsi, rdi
	jmp rsi
	mov ebx, edx
	movzx edx, dx
	mov rsi, rcx
	lea r8, [rip + flac_data_3483ab0]
	shr rsi, 56
	shr edx, 8
	shl ebx, 8
	xor edx, esi
	lea rsi, [rip + flac_data_3483ab0]
	movzx edx, word ptr [rsi + 2*rdx]
	mov rsi, rcx
	shr rsi, 48
	xor ebx, edx
	shl edx, 8
	movzx edi, bh
	xor esi, edi
	lea rdi, [rip + flac_data_3483ab0]
	movzx esi, sil
	movzx ebx, word ptr [rdi + 2*rsi]
	mov rsi, rcx
	shr rsi, 40
	xor edx, ebx
	shl ebx, 8
	movzx edx, dh
	xor esi, edx
	movzx edx, sil
	lea rsi, [rip + flac_data_3483ab0]
	movzx edx, word ptr [rsi + 2*rdx]
	mov rsi, rcx
	shr rsi, 32
	xor ebx, edx
	shl edx, 8
	movzx edi, bh
	xor esi, edi
	lea rdi, [rip + flac_data_3483ab0]
	movzx esi, sil
	movzx ebx, word ptr [rdi + 2*rsi]
	mov esi, ecx
	shr esi, 24
	xor edx, ebx
	shl ebx, 8
	movzx edx, dh
	xor edx, esi
	lea rsi, [rip + flac_data_3483ab0]
	movzx edx, word ptr [rsi + 2*rdx]
	mov esi, ecx
	shr esi, 16
	xor ebx, edx
	shl edx, 8
	movzx edi, bh
	xor edx, ecx
	xor edi, esi
	movzx esi, dil
	movzx ebx, word ptr [r8 + 2*rsi]
	lea rsi, [rip + flac_data_3483ab0]
	xor edx, ebx
	shl ebx, 8
	movzx edx, dh
	movzx edx, word ptr [rsi + 2*rdx]
	xor ebx, edx
	shl edx, 8
	movzx esi, bh
	lea rbx, [rip + flac_data_3483ab0]
	xor esi, ecx
	movzx ecx, sil
	xor dx, word ptr [rbx + 2*rcx]
	mov word ptr [r14 + 4160], dx
	jmp .L12a27c
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L12a1a0:
	mov rdi, r14
	call drflac__reload_cache
	test eax, eax
	je .L12ca29
	mov rax, qword ptr [r14 + 4152]
	mov r15d, dword ptr [r14 + 52]
	test rax, rax
	jne .L12a2a0
	jmp .L12a050
	movzx edi, dx
	mov rsi, rcx
	shl edx, 8
	shr rsi, 48
	shr edi, 8
	xor esi, edi
	movzx esi, sil
	xor dx, word ptr [rbx + 2*rsi]
	movzx edi, dx
	mov rsi, rcx
	shl edx, 8
	shr rsi, 40
	shr edi, 8
	xor esi, edi
	movzx esi, sil
	xor dx, word ptr [rbx + 2*rsi]
	movzx edi, dx
	mov rsi, rcx
	shl edx, 8
	shr rsi, 32
	shr edi, 8
	xor esi, edi
	movzx esi, sil
	xor dx, word ptr [rbx + 2*rsi]
	movzx edi, dx
	mov esi, ecx
	shl edx, 8
	shr esi, 24
	shr edi, 8
	xor edi, esi
	xor dx, word ptr [rbx + 2*rdi]
	movzx edi, dx
	mov esi, ecx
	shl edx, 8
	shr esi, 16
	shr edi, 8
	xor edi, esi
	movzx esi, dil
	xor dx, word ptr [rbx + 2*rsi]
	mov rdi, rbx
	mov ebx, ecx
	xor ebx, edx
	shl edx, 8
	movzx esi, bh
	mov rbx, rdi
	xor dx, word ptr [rdi + 2*rsi]
	movzx esi, dx
	shl edx, 8
	shr esi, 8
	xor ecx, esi
	movzx ecx, cl
	xor dx, word ptr [rbx + 2*rcx]
.L12a269:
	mov word ptr [r14 + 4160], dx
	mov dword ptr [r14 + 4176], 0
.L12a27c:
	lea ecx, [rax + 1]
	xor r15d, r15d
	mov dword ptr [r14 + 48], ecx
	mov rax, qword ptr [r14 + 8*rax + 56]
	movbe qword ptr [r14 + 4168], rax
	bswap rax
	test rax, rax
	je .L12a050
.L12a2a0:
	mov rcx, rax
	shr rcx, 60
	je .L12a2c0
	lea rdx, [rip + flac_data_3483cb0]
	mov ecx, dword ptr [rdx + 4*rcx]
	jmp .L12a346
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L12a2c0:
	mov rcx, rax
	mov rdx, rax
	xor esi, esi
	movabs r8, 281474976710656
	shr rcx, 32
	shl rdx, 32
	test rcx, rcx
	cmovne rdx, rax
	sete sil
	mov rdi, rdx
	shl esi, 5
	shl rdi, 16
	cmp rdx, r8
	lea ecx, [rsi + 16]
	movabs r8, 72057594037927936
	cmovae rdi, rdx
	cmovae ecx, esi
	mov rsi, rdi
	lea edx, [rcx + 8]
	shl rsi, 8
	cmp rdi, r8
	movabs r8, 1152921504606846976
	cmovae rsi, rdi
	cmovae edx, ecx
	mov rdi, rsi
	lea ecx, [rdx + 4]
	shl rdi, 4
	cmp rsi, r8
	cmovae rdi, rsi
	cmovae ecx, edx
	lea rdx, [rip + flac_data_3483cb0]
	shr rdi, 60
	add ecx, dword ptr [rdx + 4*rdi]
.L12a346:
	dec ecx
	jmp .L12a055
.L12a34d:
	mov rcx, qword ptr [rbp - 96]
	shlx rax, rax, rcx
	add r15d, ecx
	jmp .L12a47c
.L12a35e:
	mov rdi, r14
	call drflac__reload_cache
	mov ecx, eax
	xor eax, eax
	test ecx, ecx
	je .L12ca2b
	mov edx, dword ptr [r14 + 52]
	mov esi, 64
	mov ecx, r15d
	sub rsi, rdx
	cmp rsi, rcx
	jb .L12ca2b
	mov rax, qword ptr [r14 + 4152]
	add edx, r15d
	mov r15d, edx
	jmp .L12a46a
	movzx edi, dx
	mov rsi, rcx
	shl edx, 8
	shr rsi, 48
	shr edi, 8
	xor esi, edi
	movzx esi, sil
	xor dx, word ptr [rbx + 2*rsi]
	movzx edi, dx
	mov rsi, rcx
	shl edx, 8
	shr rsi, 40
	shr edi, 8
	xor esi, edi
	movzx esi, sil
	xor dx, word ptr [rbx + 2*rsi]
	movzx edi, dx
	mov rsi, rcx
	shl edx, 8
	shr rsi, 32
	shr edi, 8
	xor esi, edi
	movzx esi, sil
	xor dx, word ptr [rbx + 2*rsi]
	movzx edi, dx
	mov esi, ecx
	shl edx, 8
	shr esi, 24
	shr edi, 8
	xor edi, esi
	xor dx, word ptr [rbx + 2*rdi]
	movzx edi, dx
	mov esi, ecx
	shl edx, 8
	shr esi, 16
	shr edi, 8
	xor edi, esi
	movzx esi, dil
	xor dx, word ptr [rbx + 2*rsi]
	mov rdi, rbx
	mov ebx, ecx
	xor ebx, edx
	shl edx, 8
	movzx esi, bh
	mov rbx, rdi
	xor dx, word ptr [rdi + 2*rsi]
	movzx esi, dx
	shl edx, 8
	shr esi, 8
	xor ecx, esi
	movzx ecx, cl
	xor dx, word ptr [rbx + 2*rcx]
.L12a43c:
	mov word ptr [r14 + 4160], dx
	mov dword ptr [r14 + 4176], 0
.L12a44f:
	lea ecx, [rax + 1]
	mov dword ptr [r14 + 48], ecx
	mov ecx, r15d
	mov rax, qword ptr [r14 + 8*rax + 56]
	movbe qword ptr [r14 + 4168], rax
	bswap rax
.L12a46a:
	mov edx, ecx
	neg dl
	shrx rdx, rax, rdx
	shlx rax, rax, rcx
	or qword ptr [rbp - 64], rdx
.L12a47c:
	mov qword ptr [r14 + 4152], rax
	mov dword ptr [r14 + 52], r15d
	test rax, rax
	je .L12a6a7
	mov rcx, rax
	shr rcx, 60
	je .L12a4a9
	lea rdx, [rip + flac_data_3483cb0]
	mov r13d, dword ptr [rdx + 4*rcx]
	jmp .L12a532
.L12a4a9:
	mov rcx, rax
	mov rdx, rax
	xor esi, esi
	movabs r8, 281474976710656
	shr rcx, 32
	shl rdx, 32
	test rcx, rcx
	cmovne rdx, rax
	sete sil
	mov rdi, rdx
	shl esi, 5
	shl rdi, 16
	cmp rdx, r8
	lea ecx, [rsi + 16]
	movabs r8, 72057594037927936
	cmovae rdi, rdx
	cmovae ecx, esi
	mov rsi, rdi
	lea edx, [rcx + 8]
	shl rsi, 8
	cmp rdi, r8
	cmovae rsi, rdi
	cmovae edx, ecx
	movabs rdi, 1152921504606846976
	mov rcx, rsi
	lea r13d, [rdx + 4]
	shl rcx, 4
	cmp rsi, rdi
	cmovae rcx, rsi
	cmovae r13d, edx
	lea rdx, [rip + flac_data_3483cb0]
	shr rcx, 60
	add r13d, dword ptr [rdx + 4*rcx]
.L12a532:
	dec r13d
	cmp r13d, 63
	ja .L12a6a7
	mov ecx, r13d
.L12a542:
	shlx rax, rax, rcx
	add r15d, ecx
	mov rcx, qword ptr [rbp - 128]
	mov dword ptr [rbp - 52], r12d
	shrx rdx, rax, rcx
	mov qword ptr [rbp - 104], rdx
	cmp r15d, ecx
	jbe .L12a9bd
	sub r15d, ecx
	lea eax, [r15 - 1]
	cmp eax, 31
	jae .L12ca3d
	mov eax, dword ptr [r14 + 48]
	cmp rax, 511
	ja .L12a9ce
	movzx edx, word ptr [r14 + 4160]
	mov esi, dword ptr [r14 + 4176]
	cmp rsi, 7
	ja .L12aaac
	lea rdi, [rip + jpt_12A5B2]
	mov rcx, qword ptr [r14 + 4168]
	movsxd rsi, dword ptr [rdi + 4*rsi]
	add rsi, rdi
	jmp rsi
	mov ebx, edx
	movzx edx, dx
	mov rsi, rcx
	lea r8, [rip + flac_data_3483ab0]
	shr rsi, 56
	shr edx, 8
	shl ebx, 8
	xor edx, esi
	lea rsi, [rip + flac_data_3483ab0]
	movzx edx, word ptr [rsi + 2*rdx]
	mov rsi, rcx
	shr rsi, 48
	xor ebx, edx
	shl edx, 8
	movzx edi, bh
	xor esi, edi
	lea rdi, [rip + flac_data_3483ab0]
	movzx esi, sil
	movzx ebx, word ptr [rdi + 2*rsi]
	mov rsi, rcx
	shr rsi, 40
	xor edx, ebx
	shl ebx, 8
	movzx edx, dh
	xor esi, edx
	movzx edx, sil
	lea rsi, [rip + flac_data_3483ab0]
	movzx edx, word ptr [rsi + 2*rdx]
	mov rsi, rcx
	shr rsi, 32
	xor ebx, edx
	shl edx, 8
	movzx edi, bh
	xor esi, edi
	lea rdi, [rip + flac_data_3483ab0]
	movzx esi, sil
	movzx ebx, word ptr [rdi + 2*rsi]
	mov esi, ecx
	shr esi, 24
	xor edx, ebx
	shl ebx, 8
	movzx edx, dh
	xor edx, esi
	lea rsi, [rip + flac_data_3483ab0]
	movzx edx, word ptr [rsi + 2*rdx]
	mov esi, ecx
	shr esi, 16
	xor ebx, edx
	shl edx, 8
	movzx edi, bh
	xor edx, ecx
	xor edi, esi
	movzx esi, dil
	movzx ebx, word ptr [r8 + 2*rsi]
	lea rsi, [rip + flac_data_3483ab0]
	xor edx, ebx
	shl ebx, 8
	movzx edx, dh
	movzx edx, word ptr [rsi + 2*rdx]
	xor ebx, edx
	shl edx, 8
	movzx esi, bh
	lea rbx, [rip + flac_data_3483ab0]
	xor esi, ecx
	movzx ecx, sil
	xor dx, word ptr [rbx + 2*rcx]
	mov word ptr [r14 + 4160], dx
	jmp .L12aabf
.L12a6a7:
	mov r13d, 64
	sub r13d, r15d
	jmp .L12a6d1
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L12a6c0:
	mov ecx, 64
.L12a6c5:
	add r13d, ecx
	cmp ecx, 64
	jb .L12a542
.L12a6d1:
	mov eax, dword ptr [r14 + 48]
	cmp rax, 511
	ja .L12a810
	movzx edx, word ptr [r14 + 4160]
	mov esi, dword ptr [r14 + 4176]
	cmp rsi, 7
	ja .L12a8d9
	lea rdi, [rip + jpt_12A70F]
	mov rcx, qword ptr [r14 + 4168]
	movsxd rsi, dword ptr [rdi + 4*rsi]
	add rsi, rdi
	jmp rsi
	mov ebx, edx
	movzx edx, dx
	mov rsi, rcx
	lea r8, [rip + flac_data_3483ab0]
	shr rsi, 56
	shr edx, 8
	shl ebx, 8
	xor edx, esi
	lea rsi, [rip + flac_data_3483ab0]
	movzx edx, word ptr [rsi + 2*rdx]
	mov rsi, rcx
	shr rsi, 48
	xor ebx, edx
	shl edx, 8
	movzx edi, bh
	xor esi, edi
	lea rdi, [rip + flac_data_3483ab0]
	movzx esi, sil
	movzx ebx, word ptr [rdi + 2*rsi]
	mov rsi, rcx
	shr rsi, 40
	xor edx, ebx
	shl ebx, 8
	movzx edx, dh
	xor esi, edx
	movzx edx, sil
	lea rsi, [rip + flac_data_3483ab0]
	movzx edx, word ptr [rsi + 2*rdx]
	mov rsi, rcx
	shr rsi, 32
	xor ebx, edx
	shl edx, 8
	movzx edi, bh
	xor esi, edi
	lea rdi, [rip + flac_data_3483ab0]
	movzx esi, sil
	movzx ebx, word ptr [rdi + 2*rsi]
	mov esi, ecx
	shr esi, 24
	xor edx, ebx
	shl ebx, 8
	movzx edx, dh
	xor edx, esi
	lea rsi, [rip + flac_data_3483ab0]
	movzx edx, word ptr [rsi + 2*rdx]
	mov esi, ecx
	shr esi, 16
	xor ebx, edx
	shl edx, 8
	movzx edi, bh
	xor edx, ecx
	xor edi, esi
	movzx esi, dil
	movzx ebx, word ptr [r8 + 2*rsi]
	lea rsi, [rip + flac_data_3483ab0]
	xor edx, ebx
	shl ebx, 8
	movzx edx, dh
	movzx edx, word ptr [rsi + 2*rdx]
	xor ebx, edx
	shl edx, 8
	movzx esi, bh
	lea rbx, [rip + flac_data_3483ab0]
	xor esi, ecx
	movzx ecx, sil
	xor dx, word ptr [rbx + 2*rcx]
	mov word ptr [r14 + 4160], dx
	jmp .L12a8ec
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L12a810:
	mov rdi, r14
	call drflac__reload_cache
	test eax, eax
	je .L12ca29
	mov rax, qword ptr [r14 + 4152]
	mov r15d, dword ptr [r14 + 52]
	test rax, rax
	jne .L12a910
	jmp .L12a6c0
	movzx edi, dx
	mov rsi, rcx
	shl edx, 8
	shr rsi, 48
	shr edi, 8
	xor esi, edi
	movzx esi, sil
	xor dx, word ptr [rbx + 2*rsi]
	movzx edi, dx
	mov rsi, rcx
	shl edx, 8
	shr rsi, 40
	shr edi, 8
	xor esi, edi
	movzx esi, sil
	xor dx, word ptr [rbx + 2*rsi]
	movzx edi, dx
	mov rsi, rcx
	shl edx, 8
	shr rsi, 32
	shr edi, 8
	xor esi, edi
	movzx esi, sil
	xor dx, word ptr [rbx + 2*rsi]
	movzx edi, dx
	mov esi, ecx
	shl edx, 8
	shr esi, 24
	shr edi, 8
	xor edi, esi
	xor dx, word ptr [rbx + 2*rdi]
	movzx edi, dx
	mov esi, ecx
	shl edx, 8
	shr esi, 16
	shr edi, 8
	xor edi, esi
	movzx esi, dil
	xor dx, word ptr [rbx + 2*rsi]
	mov rdi, rbx
	mov ebx, ecx
	xor ebx, edx
	shl edx, 8
	movzx esi, bh
	mov rbx, rdi
	xor dx, word ptr [rdi + 2*rsi]
	movzx esi, dx
	shl edx, 8
	shr esi, 8
	xor ecx, esi
	movzx ecx, cl
	xor dx, word ptr [rbx + 2*rcx]
.L12a8d9:
	mov word ptr [r14 + 4160], dx
	mov dword ptr [r14 + 4176], 0
.L12a8ec:
	lea ecx, [rax + 1]
	xor r15d, r15d
	mov dword ptr [r14 + 48], ecx
	mov rax, qword ptr [r14 + 8*rax + 56]
	movbe qword ptr [r14 + 4168], rax
	bswap rax
	test rax, rax
	je .L12a6c0
.L12a910:
	mov rcx, rax
	shr rcx, 60
	je .L12a930
	lea rdx, [rip + flac_data_3483cb0]
	mov ecx, dword ptr [rdx + 4*rcx]
	jmp .L12a9b6
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L12a930:
	mov rcx, rax
	mov rdx, rax
	xor esi, esi
	movabs r8, 281474976710656
	shr rcx, 32
	shl rdx, 32
	test rcx, rcx
	cmovne rdx, rax
	sete sil
	mov rdi, rdx
	shl esi, 5
	shl rdi, 16
	cmp rdx, r8
	lea ecx, [rsi + 16]
	movabs r8, 72057594037927936
	cmovae rdi, rdx
	cmovae ecx, esi
	mov rsi, rdi
	lea edx, [rcx + 8]
	shl rsi, 8
	cmp rdi, r8
	movabs r8, 1152921504606846976
	cmovae rsi, rdi
	cmovae edx, ecx
	mov rdi, rsi
	lea ecx, [rdx + 4]
	shl rdi, 4
	cmp rsi, r8
	cmovae rdi, rsi
	cmovae ecx, edx
	lea rdx, [rip + flac_data_3483cb0]
	shr rdi, 60
	add ecx, dword ptr [rdx + 4*rdi]
.L12a9b6:
	dec ecx
	jmp .L12a6c5
.L12a9bd:
	mov rcx, qword ptr [rbp - 96]
	shlx rax, rax, rcx
	add r15d, ecx
	jmp .L12aaec
.L12a9ce:
	mov rdi, r14
	call drflac__reload_cache
	mov ecx, eax
	xor eax, eax
	test ecx, ecx
	je .L12ca2b
	mov edx, dword ptr [r14 + 52]
	mov esi, 64
	mov ecx, r15d
	sub rsi, rdx
	cmp rsi, rcx
	jb .L12ca2b
	mov rax, qword ptr [r14 + 4152]
	add edx, r15d
	mov r15d, edx
	jmp .L12aada
	movzx edi, dx
	mov rsi, rcx
	shl edx, 8
	shr rsi, 48
	shr edi, 8
	xor esi, edi
	movzx esi, sil
	xor dx, word ptr [rbx + 2*rsi]
	movzx edi, dx
	mov rsi, rcx
	shl edx, 8
	shr rsi, 40
	shr edi, 8
	xor esi, edi
	movzx esi, sil
	xor dx, word ptr [rbx + 2*rsi]
	movzx edi, dx
	mov rsi, rcx
	shl edx, 8
	shr rsi, 32
	shr edi, 8
	xor esi, edi
	movzx esi, sil
	xor dx, word ptr [rbx + 2*rsi]
	movzx edi, dx
	mov esi, ecx
	shl edx, 8
	shr esi, 24
	shr edi, 8
	xor edi, esi
	xor dx, word ptr [rbx + 2*rdi]
	movzx edi, dx
	mov esi, ecx
	shl edx, 8
	shr esi, 16
	shr edi, 8
	xor edi, esi
	movzx esi, dil
	xor dx, word ptr [rbx + 2*rsi]
	mov rdi, rbx
	mov ebx, ecx
	xor ebx, edx
	shl edx, 8
	movzx esi, bh
	mov rbx, rdi
	xor dx, word ptr [rdi + 2*rsi]
	movzx esi, dx
	shl edx, 8
	shr esi, 8
	xor ecx, esi
	movzx ecx, cl
	xor dx, word ptr [rbx + 2*rcx]
.L12aaac:
	mov word ptr [r14 + 4160], dx
	mov dword ptr [r14 + 4176], 0
.L12aabf:
	lea ecx, [rax + 1]
	mov dword ptr [r14 + 48], ecx
	mov ecx, r15d
	mov rax, qword ptr [r14 + 8*rax + 56]
	movbe qword ptr [r14 + 4168], rax
	bswap rax
.L12aada:
	mov edx, ecx
	neg dl
	shrx rdx, rax, rdx
	shlx rax, rax, rcx
	or qword ptr [rbp - 104], rdx
.L12aaec:
	mov qword ptr [r14 + 4152], rax
	mov dword ptr [r14 + 52], r15d
	test rax, rax
	je .L12ad0f
	mov rcx, rax
	shr rcx, 60
	je .L12ab19
	lea rdx, [rip + flac_data_3483cb0]
	mov r12d, dword ptr [rdx + 4*rcx]
	jmp .L12aba2
.L12ab19:
	mov rcx, rax
	mov rdx, rax
	xor esi, esi
	movabs r8, 281474976710656
	shr rcx, 32
	shl rdx, 32
	test rcx, rcx
	cmovne rdx, rax
	sete sil
	mov rdi, rdx
	shl esi, 5
	shl rdi, 16
	cmp rdx, r8
	lea ecx, [rsi + 16]
	movabs r8, 72057594037927936
	cmovae rdi, rdx
	cmovae ecx, esi
	mov rsi, rdi
	lea edx, [rcx + 8]
	shl rsi, 8
	cmp rdi, r8
	cmovae rsi, rdi
	cmovae edx, ecx
	movabs rdi, 1152921504606846976
	mov rcx, rsi
	lea r12d, [rdx + 4]
	shl rcx, 4
	cmp rsi, rdi
	cmovae rcx, rsi
	cmovae r12d, edx
	lea rdx, [rip + flac_data_3483cb0]
	shr rcx, 60
	add r12d, dword ptr [rdx + 4*rcx]
.L12aba2:
	dec r12d
	cmp r12d, 63
	ja .L12ad0f
	mov ecx, r12d
.L12abb2:
	shlx rax, rax, rcx
	add r15d, ecx
	mov rcx, qword ptr [rbp - 128]
	shrx r11, rax, rcx
	cmp r15d, ecx
	jbe .L12b01d
	sub r15d, ecx
	lea eax, [r15 - 1]
	cmp eax, 31
	jae .L12ca3d
	mov eax, dword ptr [r14 + 48]
	cmp rax, 511
	ja .L12b03a
	movzx edx, word ptr [r14 + 4160]
	mov esi, dword ptr [r14 + 4176]
	cmp rsi, 7
	ja .L12b12a
	lea rdi, [rip + jpt_12AC1A]
	mov rcx, qword ptr [r14 + 4168]
	movsxd rsi, dword ptr [rdi + 4*rsi]
	add rsi, rdi
	jmp rsi
	mov ebx, edx
	movzx edx, dx
	mov rsi, rcx
	lea r8, [rip + flac_data_3483ab0]
	shr rsi, 56
	shr edx, 8
	shl ebx, 8
	xor edx, esi
	lea rsi, [rip + flac_data_3483ab0]
	movzx edx, word ptr [rsi + 2*rdx]
	mov rsi, rcx
	shr rsi, 48
	xor ebx, edx
	shl edx, 8
	movzx edi, bh
	xor esi, edi
	lea rdi, [rip + flac_data_3483ab0]
	movzx esi, sil
	movzx ebx, word ptr [rdi + 2*rsi]
	mov rsi, rcx
	shr rsi, 40
	xor edx, ebx
	shl ebx, 8
	movzx edx, dh
	xor esi, edx
	movzx edx, sil
	lea rsi, [rip + flac_data_3483ab0]
	movzx edx, word ptr [rsi + 2*rdx]
	mov rsi, rcx
	shr rsi, 32
	xor ebx, edx
	shl edx, 8
	movzx edi, bh
	xor esi, edi
	lea rdi, [rip + flac_data_3483ab0]
	movzx esi, sil
	movzx ebx, word ptr [rdi + 2*rsi]
	mov esi, ecx
	shr esi, 24
	xor edx, ebx
	shl ebx, 8
	movzx edx, dh
	xor edx, esi
	lea rsi, [rip + flac_data_3483ab0]
	movzx edx, word ptr [rsi + 2*rdx]
	mov esi, ecx
	shr esi, 16
	xor ebx, edx
	shl edx, 8
	movzx edi, bh
	xor edx, ecx
	xor edi, esi
	movzx esi, dil
	lea rdi, [rip + flac_data_3483ab0]
	movzx ebx, word ptr [r8 + 2*rsi]
	lea rsi, [rip + flac_data_3483ab0]
	xor edx, ebx
	shl ebx, 8
	movzx edx, dh
	movzx edx, word ptr [rsi + 2*rdx]
	xor ebx, edx
	shl edx, 8
	movzx esi, bh
	xor esi, ecx
	movzx ecx, sil
	xor dx, word ptr [rdi + 2*rcx]
	mov word ptr [r14 + 4160], dx
	jmp .L12b13d
.L12ad0f:
	mov r12d, 64
	sub r12d, r15d
	jmp .L12ad31
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L12ad20:
	mov ecx, 64
.L12ad25:
	add r12d, ecx
	cmp ecx, 64
	jb .L12abb2
.L12ad31:
	mov eax, dword ptr [r14 + 48]
	cmp rax, 511
	ja .L12ae70
	movzx edx, word ptr [r14 + 4160]
	mov esi, dword ptr [r14 + 4176]
	cmp rsi, 7
	ja .L12af39
	lea rdi, [rip + jpt_12AD6F]
	mov rcx, qword ptr [r14 + 4168]
	movsxd rsi, dword ptr [rdi + 4*rsi]
	add rsi, rdi
	jmp rsi
	mov ebx, edx
	movzx edx, dx
	mov rsi, rcx
	lea r8, [rip + flac_data_3483ab0]
	shr rsi, 56
	shr edx, 8
	shl ebx, 8
	xor edx, esi
	lea rsi, [rip + flac_data_3483ab0]
	movzx edx, word ptr [rsi + 2*rdx]
	mov rsi, rcx
	shr rsi, 48
	xor ebx, edx
	shl edx, 8
	movzx edi, bh
	xor esi, edi
	lea rdi, [rip + flac_data_3483ab0]
	movzx esi, sil
	movzx ebx, word ptr [rdi + 2*rsi]
	mov rsi, rcx
	shr rsi, 40
	xor edx, ebx
	shl ebx, 8
	movzx edx, dh
	xor esi, edx
	movzx edx, sil
	lea rsi, [rip + flac_data_3483ab0]
	movzx edx, word ptr [rsi + 2*rdx]
	mov rsi, rcx
	shr rsi, 32
	xor ebx, edx
	shl edx, 8
	movzx edi, bh
	xor esi, edi
	lea rdi, [rip + flac_data_3483ab0]
	movzx esi, sil
	movzx ebx, word ptr [rdi + 2*rsi]
	mov esi, ecx
	shr esi, 24
	xor edx, ebx
	shl ebx, 8
	movzx edx, dh
	xor edx, esi
	lea rsi, [rip + flac_data_3483ab0]
	movzx edx, word ptr [rsi + 2*rdx]
	mov esi, ecx
	shr esi, 16
	xor ebx, edx
	shl edx, 8
	movzx edi, bh
	xor edx, ecx
	xor edi, esi
	movzx esi, dil
	movzx ebx, word ptr [r8 + 2*rsi]
	lea rsi, [rip + flac_data_3483ab0]
	xor edx, ebx
	shl ebx, 8
	movzx edx, dh
	movzx edx, word ptr [rsi + 2*rdx]
	xor ebx, edx
	shl edx, 8
	movzx esi, bh
	lea rbx, [rip + flac_data_3483ab0]
	xor esi, ecx
	movzx ecx, sil
	xor dx, word ptr [rbx + 2*rcx]
	mov word ptr [r14 + 4160], dx
	jmp .L12af4c
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L12ae70:
	mov rdi, r14
	call drflac__reload_cache
	test eax, eax
	je .L12ca29
	mov rax, qword ptr [r14 + 4152]
	mov r15d, dword ptr [r14 + 52]
	test rax, rax
	jne .L12af70
	jmp .L12ad20
	movzx edi, dx
	mov rsi, rcx
	shl edx, 8
	shr rsi, 48
	shr edi, 8
	xor esi, edi
	movzx esi, sil
	xor dx, word ptr [rbx + 2*rsi]
	movzx edi, dx
	mov rsi, rcx
	shl edx, 8
	shr rsi, 40
	shr edi, 8
	xor esi, edi
	movzx esi, sil
	xor dx, word ptr [rbx + 2*rsi]
	movzx edi, dx
	mov rsi, rcx
	shl edx, 8
	shr rsi, 32
	shr edi, 8
	xor esi, edi
	movzx esi, sil
	xor dx, word ptr [rbx + 2*rsi]
	movzx edi, dx
	mov esi, ecx
	shl edx, 8
	shr esi, 24
	shr edi, 8
	xor edi, esi
	xor dx, word ptr [rbx + 2*rdi]
	movzx edi, dx
	mov esi, ecx
	shl edx, 8
	shr esi, 16
	shr edi, 8
	xor edi, esi
	movzx esi, dil
	xor dx, word ptr [rbx + 2*rsi]
	mov rdi, rbx
	mov ebx, ecx
	xor ebx, edx
	shl edx, 8
	movzx esi, bh
	mov rbx, rdi
	xor dx, word ptr [rdi + 2*rsi]
	movzx esi, dx
	shl edx, 8
	shr esi, 8
	xor ecx, esi
	movzx ecx, cl
	xor dx, word ptr [rbx + 2*rcx]
.L12af39:
	mov word ptr [r14 + 4160], dx
	mov dword ptr [r14 + 4176], 0
.L12af4c:
	lea ecx, [rax + 1]
	xor r15d, r15d
	mov dword ptr [r14 + 48], ecx
	mov rax, qword ptr [r14 + 8*rax + 56]
	movbe qword ptr [r14 + 4168], rax
	bswap rax
	test rax, rax
	je .L12ad20
.L12af70:
	mov rcx, rax
	shr rcx, 60
	je .L12af90
	lea rdx, [rip + flac_data_3483cb0]
	mov ecx, dword ptr [rdx + 4*rcx]
	jmp .L12b016
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L12af90:
	mov rcx, rax
	mov rdx, rax
	xor esi, esi
	movabs r8, 281474976710656
	shr rcx, 32
	shl rdx, 32
	test rcx, rcx
	cmovne rdx, rax
	sete sil
	mov rdi, rdx
	shl esi, 5
	shl rdi, 16
	cmp rdx, r8
	lea ecx, [rsi + 16]
	movabs r8, 72057594037927936
	cmovae rdi, rdx
	cmovae ecx, esi
	mov rsi, rdi
	lea edx, [rcx + 8]
	shl rsi, 8
	cmp rdi, r8
	movabs r8, 1152921504606846976
	cmovae rsi, rdi
	cmovae edx, ecx
	mov rdi, rsi
	lea ecx, [rdx + 4]
	shl rdi, 4
	cmp rsi, r8
	cmovae rdi, rsi
	cmovae ecx, edx
	lea rdx, [rip + flac_data_3483cb0]
	shr rdi, 60
	add ecx, dword ptr [rdx + 4*rdi]
.L12b016:
	dec ecx
	jmp .L12ad25
.L12b01d:
	mov rcx, qword ptr [rbp - 96]
	mov rsi, qword ptr [rbp - 72]
	mov r9, qword ptr [rbp - 64]
	mov r10, qword ptr [rbp - 104]
	shlx rax, rax, rcx
	add r15d, ecx
	jmp .L12b175
.L12b03a:
	mov rdi, r14
	mov rbx, r11
	call drflac__reload_cache
	mov ecx, eax
	xor eax, eax
	test ecx, ecx
	je .L12ca2b
	mov edx, dword ptr [r14 + 52]
	mov esi, 64
	mov ecx, r15d
	sub rsi, rdx
	cmp rsi, rcx
	jb .L12ca2b
	mov rax, qword ptr [r14 + 4152]
	mov rsi, qword ptr [rbp - 72]
	mov r9, qword ptr [rbp - 64]
	mov r10, qword ptr [rbp - 104]
	add edx, r15d
	mov r11, rbx
	mov r15d, edx
	jmp .L12b164
	movzx edi, dx
	mov rsi, rcx
	shl edx, 8
	shr rsi, 48
	shr edi, 8
	xor esi, edi
	movzx esi, sil
	xor dx, word ptr [rbx + 2*rsi]
	movzx edi, dx
	mov rsi, rcx
	shl edx, 8
	shr rsi, 40
	shr edi, 8
	xor esi, edi
	movzx esi, sil
	xor dx, word ptr [rbx + 2*rsi]
	movzx edi, dx
	mov rsi, rcx
	shl edx, 8
	shr rsi, 32
	shr edi, 8
	xor esi, edi
	movzx esi, sil
	xor dx, word ptr [rbx + 2*rsi]
	movzx edi, dx
	mov esi, ecx
	shl edx, 8
	shr esi, 24
	shr edi, 8
	xor edi, esi
	xor dx, word ptr [rbx + 2*rdi]
	movzx edi, dx
	mov esi, ecx
	shl edx, 8
	shr esi, 16
	shr edi, 8
	xor edi, esi
	movzx esi, dil
	xor dx, word ptr [rbx + 2*rsi]
	mov rdi, rbx
	mov ebx, ecx
	xor ebx, edx
	shl edx, 8
	movzx esi, bh
	mov rbx, rdi
	xor dx, word ptr [rdi + 2*rsi]
	movzx esi, dx
	shl edx, 8
	shr esi, 8
	xor ecx, esi
	movzx ecx, cl
	xor dx, word ptr [rbx + 2*rcx]
.L12b12a:
	mov word ptr [r14 + 4160], dx
	mov dword ptr [r14 + 4176], 0
.L12b13d:
	lea ecx, [rax + 1]
	mov rsi, qword ptr [rbp - 72]
	mov r9, qword ptr [rbp - 64]
	mov r10, qword ptr [rbp - 104]
	mov dword ptr [r14 + 48], ecx
	mov ecx, r15d
	mov rax, qword ptr [r14 + 8*rax + 56]
	movbe qword ptr [r14 + 4168], rax
	bswap rax
.L12b164:
	mov edx, ecx
	neg dl
	shrx rdx, rax, rdx
	shlx rax, rax, rcx
	or r11, rdx
.L12b175:
	mov rdi, qword ptr [rbp - 144]
	mov r8, qword ptr [rbp - 320]
	lea rbx, [rip + flac_data_aeed10]
	shlx edx, dword ptr [rbp - 88], edi
	and esi, r8d
	and r9d, r8d
	and r10d, r8d
	shlx ecx, r13d, edi
	and r11d, r8d
	or ecx, r10d
	or edx, esi
	shlx esi, dword ptr [rbp - 80], edi
	mov r10d, edx
	and edx, 1
	shr r10d
	xor r10d, dword ptr [rbx + 4*rdx]
	shlx edx, r12d, edi
	or edx, r11d
	or esi, r9d
	mov r8d, esi
	and esi, 1
	shr r8d
	xor r8d, dword ptr [rbx + 4*rsi]
	mov esi, ecx
	and ecx, 1
	mov dword ptr [rbp - 112], r10d
	shr esi
	xor esi, dword ptr [rbx + 4*rcx]
	mov rcx, qword ptr [rbp - 256]
	mov dword ptr [rbp - 104], r8d
	mov dword ptr [rbp - 64], esi
	mov esi, edx
	and edx, 1
	shr esi
	xor esi, dword ptr [rbx + 4*rdx]
	mov qword ptr [r14 + 4152], rax
	mov dword ptr [r14 + 52], r15d
	mov dword ptr [rbp - 248], esi
	cmp ecx, 33
	jae .L12ca5f
	dec ecx
	lea rdx, [rip + flac_data_3480b10]
	mov r12, qword ptr [rbp + 24]
	mov qword ptr [rbp - 272], 0
	mov qword ptr [rbp - 280], 0
	mov qword ptr [rbp - 152], 0
	mov qword ptr [rbp - 160], 0
	mov qword ptr [rbp - 168], 0
	mov qword ptr [rbp - 176], 0
	mov qword ptr [rbp - 184], 0
	mov qword ptr [rbp - 192], 0
	mov qword ptr [rbp - 200], 0
	mov qword ptr [rbp - 208], 0
	mov qword ptr [rbp - 216], 0
	mov qword ptr [rbp - 224], 0
	mov qword ptr [rbp - 232], 0
	mov qword ptr [rbp - 240], 0
	mov qword ptr [rbp - 264], 0
	mov qword ptr [rbp - 72], 0
	mov qword ptr [rbp - 80], 0
	mov qword ptr [rbp - 88], 0
	xor r13d, r13d
	xor r9d, r9d
	xor edi, edi
	xor r10d, r10d
	xor r8d, r8d
	xor esi, esi
	xor r11d, r11d
	xor ebx, ebx
	xor r15d, r15d
	movsxd rcx, dword ptr [rdx + 4*rcx]
	add rcx, rdx
	xor edx, edx
	mov qword ptr [rbp - 288], rcx
	xor ecx, ecx
	jmp qword ptr [rbp - 288]
	mov r13, qword ptr [rbp - 48]
	movsxd rcx, dword ptr [r12]
	mov rsi, qword ptr [rbp - 120]
	mov r8d, dword ptr [rbp - 112]
	mov edi, dword ptr [rbp - 104]
	mov r11d, dword ptr [rbp - 64]
	mov r15, qword ptr [rbp - 144]
	lea rbx, [rip + flac_data_3483ab0]
	movsxd rdx, dword ptr [r13 - 4]
	imul rdx, rcx
	sarx rcx, rdx, rsi
	add r8d, ecx
	mov dword ptr [r13], r8d
	movsxd rdx, r8d
	movsxd rcx, dword ptr [r12]
	imul rdx, rcx
	sarx rcx, rdx, rsi
	add edi, ecx
	mov dword ptr [r13 + 4], edi
	movsxd rdx, edi
	movsxd rcx, dword ptr [r12]
	imul rdx, rcx
	sarx rcx, rdx, rsi
	mov rsi, r12
	mov r12d, dword ptr [rbp - 52]
	add r11d, ecx
	xor ecx, ecx
	mov dword ptr [r13 + 8], r11d
	jmp .L12bd3f
	mov r13, qword ptr [rbp - 48]
	movsxd rcx, dword ptr [r12 + 4]
	movsxd r9, dword ptr [r12]
	mov rdi, qword ptr [rbp - 120]
	mov r8d, dword ptr [rbp - 112]
	mov r11d, dword ptr [rbp - 64]
	mov r15, qword ptr [rbp - 144]
	lea rbx, [rip + flac_data_3483ab0]
	movsxd rdx, dword ptr [r13 - 8]
	movsxd rsi, dword ptr [r13 - 4]
	imul rdx, rcx
	imul r9, rsi
	add r9, rdx
	sarx rcx, r9, rdi
	add r8d, ecx
	mov dword ptr [r13], r8d
	movsxd r9, r8d
	mov r8d, dword ptr [rbp - 104]
	movsxd rcx, dword ptr [r12 + 4]
	movsxd rdx, dword ptr [r12]
	imul rcx, rsi
	imul rdx, r9
	mov rsi, r12
	add rdx, rcx
	sarx rcx, rdx, rdi
	add r8d, ecx
	mov dword ptr [r13 + 4], r8d
	movsxd rcx, dword ptr [r12 + 4]
	movsxd rdx, dword ptr [r12]
	mov r12d, dword ptr [rbp - 52]
	imul rcx, r9
	movsxd r9, r8d
	xor r8d, r8d
	imul rdx, r9
	add rdx, rcx
	sarx rcx, rdx, rdi
	add r11d, ecx
	mov dword ptr [r13 + 8], r11d
	jmp .L12bd34
	mov rdx, qword ptr [rbp - 48]
	movsxd rcx, dword ptr [r12 + 124]
	movsxd rdx, dword ptr [rdx - 128]
	imul rdx, rcx
	mov qword ptr [rbp - 272], rdx
	mov rdx, qword ptr [rbp - 48]
	movsxd rcx, dword ptr [r12 + 120]
	movsxd rdx, dword ptr [rdx - 124]
	imul rdx, rcx
	add rdx, qword ptr [rbp - 272]
	mov qword ptr [rbp - 280], rdx
	mov rdx, qword ptr [rbp - 48]
	movsxd rcx, dword ptr [r12 + 116]
	movsxd rdx, dword ptr [rdx - 120]
	imul rdx, rcx
	add rdx, qword ptr [rbp - 280]
	mov qword ptr [rbp - 152], rdx
	mov rdx, qword ptr [rbp - 48]
	movsxd rcx, dword ptr [r12 + 112]
	movsxd rdx, dword ptr [rdx - 116]
	imul rdx, rcx
	add rdx, qword ptr [rbp - 152]
	mov qword ptr [rbp - 160], rdx
	mov rdx, qword ptr [rbp - 48]
	movsxd rcx, dword ptr [r12 + 108]
	movsxd rdx, dword ptr [rdx - 112]
	imul rdx, rcx
	add rdx, qword ptr [rbp - 160]
	mov qword ptr [rbp - 168], rdx
	mov rdx, qword ptr [rbp - 48]
	movsxd rcx, dword ptr [r12 + 104]
	movsxd rdx, dword ptr [rdx - 108]
	imul rdx, rcx
	add rdx, qword ptr [rbp - 168]
	mov qword ptr [rbp - 176], rdx
	mov rdx, qword ptr [rbp - 48]
	movsxd rcx, dword ptr [r12 + 100]
	movsxd rdx, dword ptr [rdx - 104]
	imul rdx, rcx
	add rdx, qword ptr [rbp - 176]
	mov qword ptr [rbp - 184], rdx
	mov rdx, qword ptr [rbp - 48]
	movsxd rcx, dword ptr [r12 + 96]
	movsxd rdx, dword ptr [rdx - 100]
	imul rdx, rcx
	add rdx, qword ptr [rbp - 184]
	mov qword ptr [rbp - 192], rdx
	mov rdx, qword ptr [rbp - 48]
	movsxd rcx, dword ptr [r12 + 92]
	movsxd rdx, dword ptr [rdx - 96]
	imul rdx, rcx
	add rdx, qword ptr [rbp - 192]
	mov qword ptr [rbp - 200], rdx
	mov rdx, qword ptr [rbp - 48]
	movsxd rcx, dword ptr [r12 + 88]
	movsxd rdx, dword ptr [rdx - 92]
	imul rdx, rcx
	add rdx, qword ptr [rbp - 200]
	mov qword ptr [rbp - 208], rdx
	mov rdx, qword ptr [rbp - 48]
	movsxd rcx, dword ptr [r12 + 84]
	movsxd rdx, dword ptr [rdx - 88]
	imul rdx, rcx
	add rdx, qword ptr [rbp - 208]
	mov qword ptr [rbp - 216], rdx
	mov rdx, qword ptr [rbp - 48]
	movsxd rcx, dword ptr [r12 + 80]
	movsxd rdx, dword ptr [rdx - 84]
	imul rdx, rcx
	add rdx, qword ptr [rbp - 216]
	mov qword ptr [rbp - 224], rdx
	mov rdx, qword ptr [rbp - 48]
	movsxd rcx, dword ptr [r12 + 76]
	movsxd rdx, dword ptr [rdx - 80]
	imul rdx, rcx
	add rdx, qword ptr [rbp - 224]
	mov qword ptr [rbp - 232], rdx
	mov rdx, qword ptr [rbp - 48]
	movsxd rcx, dword ptr [r12 + 72]
	movsxd rdx, dword ptr [rdx - 76]
	imul rdx, rcx
	add rdx, qword ptr [rbp - 232]
	mov qword ptr [rbp - 240], rdx
	mov rdx, qword ptr [rbp - 48]
	movsxd rcx, dword ptr [r12 + 68]
	movsxd rdx, dword ptr [rdx - 72]
	imul rdx, rcx
	add rdx, qword ptr [rbp - 240]
	mov qword ptr [rbp - 264], rdx
	mov rdx, qword ptr [rbp - 48]
	movsxd rcx, dword ptr [r12 + 64]
	movsxd rdx, dword ptr [rdx - 68]
	imul rdx, rcx
	add rdx, qword ptr [rbp - 264]
	mov qword ptr [rbp - 72], rdx
	mov rdx, qword ptr [rbp - 48]
	movsxd rcx, dword ptr [r12 + 60]
	movsxd rdx, dword ptr [rdx - 64]
	imul rdx, rcx
	add rdx, qword ptr [rbp - 72]
	mov qword ptr [rbp - 80], rdx
	mov rdx, qword ptr [rbp - 48]
	movsxd rcx, dword ptr [r12 + 56]
	movsxd rdx, dword ptr [rdx - 60]
	imul rdx, rcx
	add rdx, qword ptr [rbp - 80]
	mov qword ptr [rbp - 88], rdx
	mov rdx, qword ptr [rbp - 48]
	movsxd rcx, dword ptr [r12 + 52]
	movsxd r13, dword ptr [rdx - 56]
	imul r13, rcx
	add r13, qword ptr [rbp - 88]
	mov rcx, qword ptr [rbp - 48]
	movsxd rdx, dword ptr [r12 + 48]
	movsxd rcx, dword ptr [rcx - 52]
	imul rcx, rdx
	add rcx, r13
	mov rdx, qword ptr [rbp - 48]
	movsxd rsi, dword ptr [r12 + 44]
	movsxd rdx, dword ptr [rdx - 48]
	imul rdx, rsi
	add rdx, rcx
	mov rsi, qword ptr [rbp - 48]
	movsxd rcx, dword ptr [r12 + 40]
	movsxd r9, dword ptr [rsi - 44]
	imul r9, rcx
	add r9, rdx
	mov rdx, qword ptr [rbp - 48]
	movsxd rcx, dword ptr [r12 + 36]
	movsxd rdi, dword ptr [rdx - 40]
	imul rdi, rcx
	add rdi, r9
	mov rdx, qword ptr [rbp - 48]
	movsxd rcx, dword ptr [r12 + 32]
	movsxd r10, dword ptr [rdx - 36]
	imul r10, rcx
	add r10, rdi
	mov rdx, qword ptr [rbp - 48]
	movsxd rcx, dword ptr [r12 + 28]
	movsxd r8, dword ptr [rdx - 32]
	imul r8, rcx
	add r8, r10
	mov rdx, qword ptr [rbp - 48]
	movsxd rcx, dword ptr [r12 + 24]
	movsxd rsi, dword ptr [rdx - 28]
	imul rsi, rcx
	add rsi, r8
	mov rdx, qword ptr [rbp - 48]
	movsxd rcx, dword ptr [r12 + 20]
	movsxd r11, dword ptr [rdx - 24]
	imul r11, rcx
	add r11, rsi
	mov rdx, qword ptr [rbp - 48]
	movsxd rcx, dword ptr [r12 + 16]
	movsxd rbx, dword ptr [rdx - 20]
	imul rbx, rcx
	add rbx, r11
	mov rdx, qword ptr [rbp - 48]
	movsxd rcx, dword ptr [r12 + 12]
	movsxd r15, dword ptr [rdx - 16]
	imul r15, rcx
	add r15, rbx
	mov r13, qword ptr [rbp - 48]
	movsxd rdx, dword ptr [r12 + 4]
	movsxd rsi, dword ptr [r12]
	movsxd rcx, dword ptr [r12 + 8]
	mov r9, qword ptr [rbp - 120]
	mov r8d, dword ptr [rbp - 112]
	xor ebx, ebx
	movsxd r10, dword ptr [r13 - 8]
	movsxd rdi, dword ptr [r13 - 4]
	movsxd r11, dword ptr [r13 - 12]
	imul rdx, r10
	imul rsi, rdi
	imul rcx, r11
	add rsi, rdx
	mov rdx, qword ptr [rbp - 256]
	add rcx, r15
	add rsi, rcx
	sarx rcx, rsi, r9
	mov rsi, r12
	add r8d, ecx
	lea r15d, [rdx - 3]
	lea rdx, [rip + jpt_12B778]
	mov dword ptr [r13], r8d
	movsxd rcx, dword ptr [rdx + 4*r15]
	add rcx, rdx
	jmp rcx
	movsxd rcx, dword ptr [rsi + 124]
	movsxd rbx, dword ptr [r13 - 124]
	imul rbx, rcx
	movsxd rcx, dword ptr [rsi + 120]
	movsxd rdx, dword ptr [r13 - 120]
	imul rdx, rcx
	add rbx, rdx
	movsxd rcx, dword ptr [rsi + 116]
	movsxd rdx, dword ptr [r13 - 116]
	imul rdx, rcx
	add rbx, rdx
	movsxd rcx, dword ptr [rsi + 112]
	movsxd rdx, dword ptr [r13 - 112]
	imul rdx, rcx
	add rbx, rdx
	movsxd rcx, dword ptr [rsi + 108]
	movsxd rdx, dword ptr [r13 - 108]
	imul rdx, rcx
	add rbx, rdx
	movsxd rcx, dword ptr [rsi + 104]
	movsxd rdx, dword ptr [r13 - 104]
	imul rdx, rcx
	add rbx, rdx
	movsxd rcx, dword ptr [rsi + 100]
	movsxd rdx, dword ptr [r13 - 100]
	imul rdx, rcx
	add rbx, rdx
	movsxd rcx, dword ptr [rsi + 96]
	movsxd rdx, dword ptr [r13 - 96]
	imul rdx, rcx
	add rbx, rdx
	movsxd rcx, dword ptr [rsi + 92]
	movsxd rdx, dword ptr [r13 - 92]
	imul rdx, rcx
	add rbx, rdx
	movsxd rcx, dword ptr [rsi + 88]
	movsxd rdx, dword ptr [r13 - 88]
	imul rdx, rcx
	add rbx, rdx
	movsxd rcx, dword ptr [rsi + 84]
	movsxd rdx, dword ptr [r13 - 84]
	imul rdx, rcx
	add rbx, rdx
	movsxd rcx, dword ptr [rsi + 80]
	movsxd rdx, dword ptr [r13 - 80]
	imul rdx, rcx
	add rbx, rdx
	movsxd rcx, dword ptr [rsi + 76]
	movsxd rdx, dword ptr [r13 - 76]
	imul rdx, rcx
	add rbx, rdx
	movsxd rcx, dword ptr [rsi + 72]
	movsxd rdx, dword ptr [r13 - 72]
	imul rdx, rcx
	add rbx, rdx
	movsxd rcx, dword ptr [rsi + 68]
	movsxd rdx, dword ptr [r13 - 68]
	imul rdx, rcx
	add rbx, rdx
	movsxd rcx, dword ptr [rsi + 64]
	movsxd rdx, dword ptr [r13 - 64]
	imul rdx, rcx
	add rbx, rdx
	movsxd rcx, dword ptr [rsi + 60]
	movsxd rdx, dword ptr [r13 - 60]
	imul rdx, rcx
	add rbx, rdx
	movsxd rcx, dword ptr [rsi + 56]
	movsxd rdx, dword ptr [r13 - 56]
	imul rdx, rcx
	add rbx, rdx
	movsxd rcx, dword ptr [rsi + 52]
	movsxd rdx, dword ptr [r13 - 52]
	imul rdx, rcx
	add rbx, rdx
	movsxd rcx, dword ptr [rsi + 48]
	movsxd rdx, dword ptr [r13 - 48]
	imul rdx, rcx
	add rbx, rdx
	movsxd rcx, dword ptr [rsi + 44]
	movsxd rdx, dword ptr [r13 - 44]
	imul rdx, rcx
	add rbx, rdx
	movsxd rcx, dword ptr [rsi + 40]
	movsxd rdx, dword ptr [r13 - 40]
	imul rdx, rcx
	add rbx, rdx
	movsxd rcx, dword ptr [rsi + 36]
	movsxd rdx, dword ptr [r13 - 36]
	imul rdx, rcx
	add rbx, rdx
	movsxd rcx, dword ptr [rsi + 32]
	movsxd rdx, dword ptr [r13 - 32]
	imul rdx, rcx
	add rbx, rdx
	movsxd rcx, dword ptr [rsi + 28]
	movsxd rdx, dword ptr [r13 - 28]
	imul rdx, rcx
	add rbx, rdx
	movsxd rcx, dword ptr [rsi + 24]
	movsxd rdx, dword ptr [r13 - 24]
	imul rdx, rcx
	add rbx, rdx
	movsxd rcx, dword ptr [rsi + 20]
	movsxd rdx, dword ptr [r13 - 20]
	imul rdx, rcx
	add rbx, rdx
	movsxd rcx, dword ptr [rsi + 16]
	movsxd rdx, dword ptr [r13 - 16]
	imul rdx, rcx
	add rbx, rdx
	movsxd rcx, dword ptr [rsi + 12]
	imul r11, rcx
	add rbx, r11
	movsxd rcx, dword ptr [rsi + 8]
	movsxd r9, dword ptr [rsi + 4]
	movsxd rdx, dword ptr [rsi]
	movsxd r8, r8d
	mov r11d, dword ptr [rbp - 104]
	imul r10, rcx
	imul r9, rdi
	imul rdx, r8
	add r10, rbx
	mov rbx, qword ptr [rbp - 120]
	add r9, r10
	xor r10d, r10d
	add rdx, r9
	sarx rcx, rdx, rbx
	lea rdx, [rip + jpt_12B96E]
	movsxd r9, dword ptr [rdx + 4*r15]
	add r11d, ecx
	mov dword ptr [r13 + 4], r11d
	add r9, rdx
	jmp r9
	movsxd rcx, dword ptr [rsi + 124]
	movsxd r10, dword ptr [r13 - 120]
	imul r10, rcx
	movsxd rcx, dword ptr [rsi + 120]
	movsxd rdx, dword ptr [r13 - 116]
	imul rdx, rcx
	add r10, rdx
	movsxd rcx, dword ptr [rsi + 116]
	movsxd rdx, dword ptr [r13 - 112]
	imul rdx, rcx
	add r10, rdx
	movsxd rcx, dword ptr [rsi + 112]
	movsxd rdx, dword ptr [r13 - 108]
	imul rdx, rcx
	add r10, rdx
	movsxd rcx, dword ptr [rsi + 108]
	movsxd rdx, dword ptr [r13 - 104]
	imul rdx, rcx
	add r10, rdx
	movsxd rcx, dword ptr [rsi + 104]
	movsxd rdx, dword ptr [r13 - 100]
	imul rdx, rcx
	add r10, rdx
	movsxd rcx, dword ptr [rsi + 100]
	movsxd rdx, dword ptr [r13 - 96]
	imul rdx, rcx
	add r10, rdx
	movsxd rcx, dword ptr [rsi + 96]
	movsxd rdx, dword ptr [r13 - 92]
	imul rdx, rcx
	add r10, rdx
	movsxd rcx, dword ptr [rsi + 92]
	movsxd rdx, dword ptr [r13 - 88]
	imul rdx, rcx
	add r10, rdx
	movsxd rcx, dword ptr [rsi + 88]
	movsxd rdx, dword ptr [r13 - 84]
	imul rdx, rcx
	add r10, rdx
	movsxd rcx, dword ptr [rsi + 84]
	movsxd rdx, dword ptr [r13 - 80]
	imul rdx, rcx
	add r10, rdx
	movsxd rcx, dword ptr [rsi + 80]
	movsxd rdx, dword ptr [r13 - 76]
	imul rdx, rcx
	add r10, rdx
	movsxd rcx, dword ptr [rsi + 76]
	movsxd rdx, dword ptr [r13 - 72]
	imul rdx, rcx
	add r10, rdx
	movsxd rcx, dword ptr [rsi + 72]
	movsxd rdx, dword ptr [r13 - 68]
	imul rdx, rcx
	add r10, rdx
	movsxd rcx, dword ptr [rsi + 68]
	movsxd rdx, dword ptr [r13 - 64]
	imul rdx, rcx
	add r10, rdx
	movsxd rcx, dword ptr [rsi + 64]
	movsxd rdx, dword ptr [r13 - 60]
	imul rdx, rcx
	add r10, rdx
	movsxd rcx, dword ptr [rsi + 60]
	movsxd rdx, dword ptr [r13 - 56]
	imul rdx, rcx
	add r10, rdx
	movsxd rcx, dword ptr [rsi + 56]
	movsxd rdx, dword ptr [r13 - 52]
	imul rdx, rcx
	add r10, rdx
	movsxd rcx, dword ptr [rsi + 52]
	movsxd rdx, dword ptr [r13 - 48]
	imul rdx, rcx
	add r10, rdx
	movsxd rcx, dword ptr [rsi + 48]
	movsxd rdx, dword ptr [r13 - 44]
	imul rdx, rcx
	add r10, rdx
	movsxd rcx, dword ptr [rsi + 44]
	movsxd rdx, dword ptr [r13 - 40]
	imul rdx, rcx
	add r10, rdx
	movsxd rcx, dword ptr [rsi + 40]
	movsxd rdx, dword ptr [r13 - 36]
	imul rdx, rcx
	add r10, rdx
	movsxd rcx, dword ptr [rsi + 36]
	movsxd rdx, dword ptr [r13 - 32]
	imul rdx, rcx
	add r10, rdx
	movsxd rcx, dword ptr [rsi + 32]
	movsxd rdx, dword ptr [r13 - 28]
	imul rdx, rcx
	add r10, rdx
	movsxd rcx, dword ptr [rsi + 28]
	movsxd rdx, dword ptr [r13 - 24]
	imul rdx, rcx
	add r10, rdx
	movsxd rcx, dword ptr [rsi + 24]
	movsxd rdx, dword ptr [r13 - 20]
	imul rdx, rcx
	add r10, rdx
	movsxd rcx, dword ptr [rsi + 20]
	movsxd rdx, dword ptr [r13 - 16]
	imul rdx, rcx
	add r10, rdx
	movsxd rcx, dword ptr [rsi + 16]
	movsxd rdx, dword ptr [r13 - 12]
	imul rdx, rcx
	add r10, rdx
	movsxd rcx, dword ptr [rsi + 12]
	movsxd rdx, dword ptr [r13 - 8]
	imul rdx, rcx
	add r10, rdx
	movsxd rcx, dword ptr [rsi + 8]
	movsxd rdx, dword ptr [rsi + 4]
	movsxd r9, r11d
	mov rbx, qword ptr [rbp - 120]
	mov r11d, dword ptr [rbp - 64]
	mov r12d, dword ptr [rbp - 52]
	imul rcx, rdi
	imul rdx, r8
	add rcx, r10
	xor r10d, r10d
	add rdx, rcx
	movsxd rcx, dword ptr [rsi]
	imul rcx, r9
	add rcx, rdx
	lea rdx, [rip + jpt_12BB7B]
	sarx rcx, rcx, rbx
	lea rbx, [rip + flac_data_3483ab0]
	add r11d, ecx
	movsxd rcx, dword ptr [rdx + 4*r15]
	mov r15, qword ptr [rbp - 144]
	mov dword ptr [r13 + 8], r11d
	add rcx, rdx
	jmp rcx
	movsxd rcx, dword ptr [rsi + 124]
	movsxd r10, dword ptr [r13 - 116]
	imul r10, rcx
	movsxd rcx, dword ptr [rsi + 120]
	movsxd rdx, dword ptr [r13 - 112]
	imul rdx, rcx
	add r10, rdx
	movsxd rcx, dword ptr [rsi + 116]
	movsxd rdx, dword ptr [r13 - 108]
	imul rdx, rcx
	add r10, rdx
	movsxd rcx, dword ptr [rsi + 112]
	movsxd rdx, dword ptr [r13 - 104]
	imul rdx, rcx
	add r10, rdx
	movsxd rcx, dword ptr [rsi + 108]
	movsxd rdx, dword ptr [r13 - 100]
	imul rdx, rcx
	add r10, rdx
	movsxd rcx, dword ptr [rsi + 104]
	movsxd rdx, dword ptr [r13 - 96]
	imul rdx, rcx
	add r10, rdx
	movsxd rcx, dword ptr [rsi + 100]
	movsxd rdx, dword ptr [r13 - 92]
	imul rdx, rcx
	add r10, rdx
	movsxd rcx, dword ptr [rsi + 96]
	movsxd rdx, dword ptr [r13 - 88]
	imul rdx, rcx
	add r10, rdx
	movsxd rcx, dword ptr [rsi + 92]
	movsxd rdx, dword ptr [r13 - 84]
	imul rdx, rcx
	add r10, rdx
	movsxd rcx, dword ptr [rsi + 88]
	movsxd rdx, dword ptr [r13 - 80]
	imul rdx, rcx
	add r10, rdx
	movsxd rcx, dword ptr [rsi + 84]
	movsxd rdx, dword ptr [r13 - 76]
	imul rdx, rcx
	add r10, rdx
	movsxd rcx, dword ptr [rsi + 80]
	movsxd rdx, dword ptr [r13 - 72]
	imul rdx, rcx
	add r10, rdx
	movsxd rcx, dword ptr [rsi + 76]
	movsxd rdx, dword ptr [r13 - 68]
	imul rdx, rcx
	add r10, rdx
	movsxd rcx, dword ptr [rsi + 72]
	movsxd rdx, dword ptr [r13 - 64]
	imul rdx, rcx
	add r10, rdx
	movsxd rcx, dword ptr [rsi + 68]
	movsxd rdx, dword ptr [r13 - 60]
	imul rdx, rcx
	add r10, rdx
	movsxd rcx, dword ptr [rsi + 64]
	movsxd rdx, dword ptr [r13 - 56]
	imul rdx, rcx
	add r10, rdx
	movsxd rcx, dword ptr [rsi + 60]
	movsxd rdx, dword ptr [r13 - 52]
	imul rdx, rcx
	add r10, rdx
	movsxd rcx, dword ptr [rsi + 56]
	movsxd rdx, dword ptr [r13 - 48]
	imul rdx, rcx
	add r10, rdx
	movsxd rcx, dword ptr [rsi + 52]
	movsxd rdx, dword ptr [r13 - 44]
	imul rdx, rcx
	add r10, rdx
	movsxd rcx, dword ptr [rsi + 48]
	movsxd rdx, dword ptr [r13 - 40]
	imul rdx, rcx
	add r10, rdx
	movsxd rcx, dword ptr [rsi + 44]
	movsxd rdx, dword ptr [r13 - 36]
	imul rdx, rcx
	add r10, rdx
	movsxd rcx, dword ptr [rsi + 40]
	movsxd rdx, dword ptr [r13 - 32]
	imul rdx, rcx
	add r10, rdx
	movsxd rcx, dword ptr [rsi + 36]
	movsxd rdx, dword ptr [r13 - 28]
	imul rdx, rcx
	add r10, rdx
	movsxd rcx, dword ptr [rsi + 32]
	movsxd rdx, dword ptr [r13 - 24]
	imul rdx, rcx
	add r10, rdx
	movsxd rcx, dword ptr [rsi + 28]
	movsxd rdx, dword ptr [r13 - 20]
	imul rdx, rcx
	add r10, rdx
	movsxd rcx, dword ptr [rsi + 24]
	movsxd rdx, dword ptr [r13 - 16]
	imul rdx, rcx
	add r10, rdx
	movsxd rcx, dword ptr [rsi + 20]
	movsxd rdx, dword ptr [r13 - 12]
	imul rdx, rcx
	add r10, rdx
	movsxd rcx, dword ptr [rsi + 16]
	movsxd rdx, dword ptr [r13 - 8]
	imul rdx, rcx
	add r10, rdx
	movsxd rcx, dword ptr [rsi + 12]
	imul rdi, rcx
	add r10, rdi
	movsxd rcx, dword ptr [rsi + 8]
	imul r8, rcx
	add r8, r10
.L12bd34:
	movsxd rcx, dword ptr [rsi + 4]
	imul rcx, r9
	add rcx, r8
.L12bd3f:
	movsxd rsi, dword ptr [rsi]
	movsxd rdx, r11d
	mov rdi, qword ptr [rbp - 120]
	imul rsi, rdx
	mov edx, dword ptr [rbp - 248]
	add rsi, rcx
	sarx rcx, rsi, rdi
	add edx, ecx
	mov rcx, qword ptr [rbp - 312]
	mov dword ptr [r13 + 12], edx
	add r13, 16
	cmp r13, qword ptr [rbp - 304]
	jb .L1297a7
.L12bd79:
	cmp ecx, r12d
	jne .L12bd88
.L12bd7e:
	mov eax, 1
	jmp .L12ca2b
.L12bd88:
	mov rax, qword ptr [rbp - 296]
	lea r9, [rip + flac_data_3483ab0]
	mov dword ptr [rbp - 52], r12d
	lea edx, [rax + 1]
	mov qword ptr [rbp - 264], rdx
	mov edx, 63
	sub edx, eax
	mov eax, dword ptr [rbp - 136]
	mov qword ptr [rbp - 88], rdx
	mov qword ptr [rbp - 232], rax
	mov rax, qword ptr [r14 + 4152]
	jmp .L12bf2a
.L12bdc8:
	mov ecx, dword ptr [r13 - 124]
	imul ecx, dword ptr [rdx + 120]
	add esi, ecx
	mov ecx, dword ptr [r13 - 120]
	imul ecx, dword ptr [rdx + 116]
	add esi, ecx
	mov ecx, dword ptr [r13 - 116]
	imul ecx, dword ptr [rdx + 112]
	add esi, ecx
	mov ecx, dword ptr [r13 - 112]
	imul ecx, dword ptr [rdx + 108]
	add esi, ecx
	mov ecx, dword ptr [r13 - 108]
	imul ecx, dword ptr [rdx + 104]
	add esi, ecx
	mov ecx, dword ptr [r13 - 104]
	imul ecx, dword ptr [rdx + 100]
	add esi, ecx
	mov ecx, dword ptr [r13 - 100]
	imul ecx, dword ptr [rdx + 96]
	add esi, ecx
	mov ecx, dword ptr [r13 - 96]
	imul ecx, dword ptr [rdx + 92]
	add esi, ecx
	mov ecx, dword ptr [r13 - 92]
	imul ecx, dword ptr [rdx + 88]
	add esi, ecx
	mov ecx, dword ptr [r13 - 88]
	imul ecx, dword ptr [rdx + 84]
	add esi, ecx
	mov ecx, dword ptr [r13 - 84]
	imul ecx, dword ptr [rdx + 80]
	add esi, ecx
	mov ecx, dword ptr [r13 - 80]
	imul ecx, dword ptr [rdx + 76]
	add esi, ecx
	mov ecx, dword ptr [r13 - 76]
	imul ecx, dword ptr [rdx + 72]
	add esi, ecx
	mov ecx, dword ptr [r13 - 72]
	imul ecx, dword ptr [rdx + 68]
	add esi, ecx
	mov ecx, dword ptr [r13 - 68]
	imul ecx, dword ptr [rdx + 64]
	add esi, ecx
	mov ecx, dword ptr [r13 - 64]
	imul ecx, dword ptr [rdx + 60]
	add esi, ecx
	mov ecx, dword ptr [r13 - 60]
	imul ecx, dword ptr [rdx + 56]
	add esi, ecx
	mov ecx, dword ptr [r13 - 56]
	imul ecx, dword ptr [rdx + 52]
	add esi, ecx
	mov ecx, dword ptr [r13 - 52]
	imul ecx, dword ptr [rdx + 48]
	add esi, ecx
	mov ecx, dword ptr [r13 - 48]
	imul ecx, dword ptr [rdx + 44]
	add esi, ecx
	mov ecx, dword ptr [r13 - 44]
	imul ecx, dword ptr [rdx + 40]
	add esi, ecx
	mov ecx, dword ptr [r13 - 40]
	imul ecx, dword ptr [rdx + 36]
	add esi, ecx
	mov ecx, dword ptr [r13 - 36]
	imul ecx, dword ptr [rdx + 32]
	add esi, ecx
	mov ecx, dword ptr [r13 - 32]
	imul ecx, dword ptr [rdx + 28]
	add esi, ecx
	mov ecx, dword ptr [r13 - 28]
	imul ecx, dword ptr [rdx + 24]
	add esi, ecx
	mov ecx, dword ptr [r13 - 24]
	imul ecx, dword ptr [rdx + 20]
	add esi, ecx
	mov ecx, dword ptr [r13 - 20]
	imul ecx, dword ptr [rdx + 16]
	add esi, ecx
	mov ecx, dword ptr [r13 - 16]
	imul ecx, dword ptr [rdx + 12]
	add esi, ecx
	mov ecx, dword ptr [r13 - 12]
	imul ecx, dword ptr [rdx + 8]
	add esi, ecx
	mov ecx, dword ptr [r13 - 8]
	imul ecx, dword ptr [rdx + 4]
	add esi, ecx
	mov ecx, dword ptr [r13 - 4]
	imul ecx, dword ptr [rdx]
	mov edx, dword ptr [rbp - 136]
	add ecx, esi
	sarx ecx, ecx, edx
.L12bf08:
	shr edi
	xor r8d, edi
	add r8d, ecx
	mov rcx, qword ptr [rbp - 312]
	mov dword ptr [r13], r8d
	add r13, 4
	inc ecx
	cmp ecx, r12d
	jae .L12bd7e
.L12bf2a:
	mov r12d, dword ptr [r14 + 52]
	mov qword ptr [rbp - 312], rcx
	mov qword ptr [rbp - 48], r13
	test rax, rax
	je .L12c130
	mov rcx, rax
	shr rcx, 60
	je .L12bf5b
	lea rdx, [rip + flac_data_3483cb0]
	mov r13d, dword ptr [rdx + 4*rcx]
	jmp .L12bfe4
.L12bf5b:
	mov rcx, rax
	mov rdx, rax
	xor esi, esi
	movabs r8, 281474976710656
	shr rcx, 32
	shl rdx, 32
	test rcx, rcx
	cmovne rdx, rax
	sete sil
	mov rdi, rdx
	shl esi, 5
	shl rdi, 16
	cmp rdx, r8
	lea ecx, [rsi + 16]
	movabs r8, 72057594037927936
	cmovae rdi, rdx
	cmovae ecx, esi
	mov rsi, rdi
	lea edx, [rcx + 8]
	shl rsi, 8
	cmp rdi, r8
	cmovae rsi, rdi
	cmovae edx, ecx
	movabs rdi, 1152921504606846976
	mov rcx, rsi
	lea r13d, [rdx + 4]
	shl rcx, 4
	cmp rsi, rdi
	cmovae rcx, rsi
	cmovae r13d, edx
	lea rdx, [rip + flac_data_3483cb0]
	shr rcx, 60
	add r13d, dword ptr [rdx + 4*rcx]
.L12bfe4:
	dec r13d
	cmp r13d, 63
	ja .L12c130
	mov ecx, r13d
.L12bff4:
	shlx rax, rax, rcx
	add r12d, ecx
	mov rcx, qword ptr [rbp - 88]
	shrx rbx, rax, rcx
	cmp r12d, ecx
	jbe .L12c40d
	sub r12d, ecx
	lea eax, [r12 - 1]
	cmp eax, 31
	jae .L12ca3d
	mov esi, dword ptr [r14 + 48]
	cmp rsi, 511
	ja .L12c421
	movzx edx, word ptr [r14 + 4160]
	mov eax, dword ptr [r14 + 4176]
	cmp rax, 7
	ja .L12c50b
	lea rdi, [rip + jpt_12C05E]
	mov rcx, qword ptr [r14 + 4168]
	movsxd rax, dword ptr [rdi + 4*rax]
	add rax, rdi
	jmp rax
	mov eax, edx
	movzx edx, dx
	mov rdi, rcx
	shr rdi, 56
	shr edx, 8
	shl eax, 8
	xor edx, edi
	mov rdi, rcx
	movzx edx, word ptr [r9 + 2*rdx]
	shr rdi, 48
	xor eax, edx
	shl edx, 8
	movzx eax, ah
	xor edi, eax
	movzx eax, dil
	movzx edi, word ptr [r9 + 2*rax]
	mov rax, rcx
	shr rax, 40
	xor edx, edi
	shl edi, 8
	movzx edx, dh
	xor eax, edx
	movzx eax, al
	movzx edx, word ptr [r9 + 2*rax]
	mov rax, rcx
	shr rax, 32
	xor edi, edx
	shl edx, 8
	mov r8d, edx
	mov edx, edi
	movzx edi, dh
	mov edx, r8d
	mov r8d, ecx
	xor eax, edi
	mov edi, ecx
	shr r8d, 16
	movzx eax, al
	shr edi, 24
	movzx eax, word ptr [r9 + 2*rax]
	xor edx, eax
	shl eax, 8
	movzx edx, dh
	xor edx, edi
	movzx edx, word ptr [r9 + 2*rdx]
	xor eax, edx
	shl edx, 8
	movzx edi, ah
	xor edx, ecx
	xor edi, r8d
	movzx eax, dil
	movzx eax, word ptr [r9 + 2*rax]
	xor edx, eax
	shl eax, 8
	movzx edx, dh
	movzx edx, word ptr [r9 + 2*rdx]
	xor eax, edx
	shl edx, 8
	movzx eax, ah
	xor eax, ecx
	movzx eax, al
	xor dx, word ptr [r9 + 2*rax]
	mov word ptr [r14 + 4160], dx
	jmp .L12c51e
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L12c130:
	mov r13d, 64
	sub r13d, r12d
	jmp .L12c151
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L12c140:
	mov ecx, 64
.L12c145:
	add r13d, ecx
	cmp ecx, 64
	jb .L12bff4
.L12c151:
	mov eax, dword ptr [r14 + 48]
	cmp rax, 511
	ja .L12c260
	movzx edx, word ptr [r14 + 4160]
	mov esi, dword ptr [r14 + 4176]
	cmp rsi, 7
	ja .L12c331
	lea rdi, [rip + jpt_12C18F]
	mov rcx, qword ptr [r14 + 4168]
	movsxd rsi, dword ptr [rdi + 4*rsi]
	add rsi, rdi
	jmp rsi
	mov ebx, edx
	movzx edx, dx
	mov rsi, rcx
	shr rsi, 56
	shr edx, 8
	shl ebx, 8
	xor edx, esi
	mov rsi, rcx
	movzx edx, word ptr [r9 + 2*rdx]
	shr rsi, 48
	xor ebx, edx
	shl edx, 8
	movzx edi, bh
	xor esi, edi
	movzx esi, sil
	movzx ebx, word ptr [r9 + 2*rsi]
	mov rsi, rcx
	shr rsi, 40
	xor edx, ebx
	shl ebx, 8
	movzx edx, dh
	xor esi, edx
	movzx edx, sil
	mov rsi, rcx
	movzx edx, word ptr [r9 + 2*rdx]
	shr rsi, 32
	xor ebx, edx
	shl edx, 8
	movzx edi, bh
	xor esi, edi
	movzx esi, sil
	movzx ebx, word ptr [r9 + 2*rsi]
	mov esi, ecx
	shr esi, 24
	xor edx, ebx
	shl ebx, 8
	movzx edx, dh
	xor edx, esi
	mov esi, ecx
	movzx edx, word ptr [r9 + 2*rdx]
	shr esi, 16
	xor ebx, edx
	shl edx, 8
	movzx edi, bh
	xor edx, ecx
	xor edi, esi
	movzx esi, dil
	movzx ebx, word ptr [r9 + 2*rsi]
	xor edx, ebx
	shl ebx, 8
	movzx edx, dh
	movzx edx, word ptr [r9 + 2*rdx]
	xor ebx, edx
	shl edx, 8
	movzx esi, bh
	xor esi, ecx
	movzx ecx, sil
	xor dx, word ptr [r9 + 2*rcx]
	mov word ptr [r14 + 4160], dx
	jmp .L12c344
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L12c260:
	mov rdi, r14
	call drflac__reload_cache
	test eax, eax
	je .L12ca29
	mov rax, qword ptr [r14 + 4152]
	mov r12d, dword ptr [r14 + 52]
	lea r9, [rip + flac_data_3483ab0]
	test rax, rax
	jne .L12c368
	jmp .L12c140
	movzx edi, dx
	mov rsi, rcx
	shl edx, 8
	shr rsi, 48
	shr edi, 8
	xor esi, edi
	movzx esi, sil
	xor dx, word ptr [r9 + 2*rsi]
	movzx edi, dx
	mov rsi, rcx
	shl edx, 8
	shr rsi, 40
	shr edi, 8
	xor esi, edi
	movzx esi, sil
	xor dx, word ptr [r9 + 2*rsi]
	movzx edi, dx
	mov rsi, rcx
	shl edx, 8
	shr rsi, 32
	shr edi, 8
	xor esi, edi
	movzx esi, sil
	xor dx, word ptr [r9 + 2*rsi]
	movzx edi, dx
	mov esi, ecx
	shl edx, 8
	shr esi, 24
	shr edi, 8
	xor edi, esi
	xor dx, word ptr [r9 + 2*rdi]
	movzx edi, dx
	mov esi, ecx
	shl edx, 8
	shr esi, 16
	shr edi, 8
	xor edi, esi
	movzx esi, dil
	xor dx, word ptr [r9 + 2*rsi]
	mov ebx, ecx
	xor ebx, edx
	shl edx, 8
	movzx esi, bh
	xor dx, word ptr [r9 + 2*rsi]
	movzx esi, dx
	shl edx, 8
	shr esi, 8
	xor ecx, esi
	movzx ecx, cl
	xor dx, word ptr [r9 + 2*rcx]
.L12c331:
	mov word ptr [r14 + 4160], dx
	mov dword ptr [r14 + 4176], 0
.L12c344:
	lea ecx, [rax + 1]
	xor r12d, r12d
	mov dword ptr [r14 + 48], ecx
	mov rax, qword ptr [r14 + 8*rax + 56]
	movbe qword ptr [r14 + 4168], rax
	bswap rax
	test rax, rax
	je .L12c140
.L12c368:
	mov rcx, rax
	shr rcx, 60
	je .L12c380
	lea rdx, [rip + flac_data_3483cb0]
	mov ecx, dword ptr [rdx + 4*rcx]
	jmp .L12c406
.L12c380:
	mov rcx, rax
	mov rdx, rax
	xor esi, esi
	movabs r8, 281474976710656
	shr rcx, 32
	shl rdx, 32
	test rcx, rcx
	cmovne rdx, rax
	sete sil
	mov rdi, rdx
	shl esi, 5
	shl rdi, 16
	cmp rdx, r8
	lea ecx, [rsi + 16]
	movabs r8, 72057594037927936
	cmovae rdi, rdx
	cmovae ecx, esi
	mov rsi, rdi
	lea edx, [rcx + 8]
	shl rsi, 8
	cmp rdi, r8
	movabs r8, 1152921504606846976
	cmovae rsi, rdi
	cmovae edx, ecx
	mov rdi, rsi
	lea ecx, [rdx + 4]
	shl rdi, 4
	cmp rsi, r8
	cmovae rdi, rsi
	cmovae ecx, edx
	lea rdx, [rip + flac_data_3483cb0]
	shr rdi, 60
	add ecx, dword ptr [rdx + 4*rdi]
.L12c406:
	dec ecx
	jmp .L12c145
.L12c40d:
	mov rcx, qword ptr [rbp - 264]
	shlx rax, rax, rcx
	add r12d, ecx
	jmp .L12c54a
.L12c421:
	mov rdi, r14
	call drflac__reload_cache
	mov ecx, eax
	xor eax, eax
	test ecx, ecx
	je .L12ca2b
	mov edx, dword ptr [r14 + 52]
	mov esi, 64
	mov ecx, r12d
	lea r9, [rip + flac_data_3483ab0]
	sub rsi, rdx
	cmp rsi, rcx
	jb .L12ca2b
	mov rax, qword ptr [r14 + 4152]
	mov r15, qword ptr [rbp - 144]
	add edx, r12d
	mov r12d, edx
	jmp .L12c539
	movzx edi, dx
	mov rax, rcx
	shl edx, 8
	shr rax, 48
	shr edi, 8
	xor eax, edi
	movzx eax, al
	xor dx, word ptr [r9 + 2*rax]
	movzx edi, dx
	mov rax, rcx
	shl edx, 8
	shr rax, 40
	shr edi, 8
	xor eax, edi
	movzx eax, al
	xor dx, word ptr [r9 + 2*rax]
	movzx edi, dx
	mov rax, rcx
	shl edx, 8
	shr rax, 32
	shr edi, 8
	xor eax, edi
	movzx eax, al
	xor dx, word ptr [r9 + 2*rax]
	movzx edi, dx
	mov eax, ecx
	shl edx, 8
	shr eax, 24
	shr edi, 8
	xor edi, eax
	xor dx, word ptr [r9 + 2*rdi]
	movzx edi, dx
	mov eax, ecx
	shl edx, 8
	shr eax, 16
	shr edi, 8
	xor edi, eax
	movzx eax, dil
	xor dx, word ptr [r9 + 2*rax]
	mov eax, ecx
	xor eax, edx
	shl edx, 8
	movzx eax, ah
	xor dx, word ptr [r9 + 2*rax]
	movzx eax, dx
	shl edx, 8
	shr eax, 8
	xor ecx, eax
	movzx eax, cl
	xor dx, word ptr [r9 + 2*rax]
.L12c50b:
	mov word ptr [r14 + 4160], dx
	mov dword ptr [r14 + 4176], 0
.L12c51e:
	lea eax, [rsi + 1]
	mov ecx, r12d
	mov dword ptr [r14 + 48], eax
	mov rax, qword ptr [r14 + 8*rsi + 56]
	movbe qword ptr [r14 + 4168], rax
	bswap rax
.L12c539:
	mov edx, ecx
	neg dl
	shrx rdx, rax, rdx
	shlx rax, rax, rcx
	or rbx, rdx
.L12c54a:
	and ebx, dword ptr [rbp - 320]
	shlx edi, r13d, r15d
	mov qword ptr [r14 + 4152], rax
	mov dword ptr [r14 + 52], r12d
	lea rdx, [rip + flac_data_aeed10]
	or edi, ebx
	mov ecx, edi
	and ecx, 1
	mov r8d, dword ptr [rdx + 4*rcx]
	mov ecx, dword ptr [rbp - 324]
	mov rdx, qword ptr [rbp - 256]
	nop
.L12c580:
	shr edx
	inc ecx
	test edx, edx
	jne .L12c580
	mov r13, qword ptr [rbp - 48]
	mov r12d, dword ptr [rbp - 52]
	cmp ecx, 33
	jae .L12c5ca
	mov rcx, qword ptr [rbp - 256]
	cmp ecx, 33
	jae .L12ca81
	dec ecx
	lea rdx, [rip + jpt_12C5BB]
	xor esi, esi
	movsxd rcx, dword ptr [rdx + 4*rcx]
	add rcx, rdx
	mov rdx, qword ptr [rbp + 24]
	jmp rcx
	mov esi, dword ptr [r13 - 128]
	imul esi, dword ptr [rdx + 124]
	jmp .L12bdc8
.L12c5ca:
	mov rcx, qword ptr [rbp - 256]
	mov dword ptr [rbp - 72], r8d
	mov dword ptr [rbp - 96], edi
	cmp ecx, 33
	jae .L12ca5f
	dec ecx
	lea rdx, [rip + flac_data_3481018]
	mov r13, qword ptr [rbp - 48]
	mov qword ptr [rbp - 152], 0
	mov qword ptr [rbp - 160], 0
	mov qword ptr [rbp - 168], 0
	mov qword ptr [rbp - 176], 0
	mov qword ptr [rbp - 184], 0
	mov qword ptr [rbp - 192], 0
	mov qword ptr [rbp - 200], 0
	mov qword ptr [rbp - 208], 0
	mov qword ptr [rbp - 216], 0
	mov qword ptr [rbp - 224], 0
	mov qword ptr [rbp - 240], 0
	mov qword ptr [rbp - 288], 0
	mov qword ptr [rbp - 248], 0
	mov qword ptr [rbp - 112], 0
	mov qword ptr [rbp - 104], 0
	mov qword ptr [rbp - 120], 0
	mov qword ptr [rbp - 128], 0
	mov qword ptr [rbp - 304], 0
	mov qword ptr [rbp - 296], 0
	mov qword ptr [rbp - 80], 0
	xor edi, edi
	xor esi, esi
	xor r8d, r8d
	xor r15d, r15d
	xor r9d, r9d
	xor r10d, r10d
	xor r11d, r11d
	xor ebx, ebx
	xor r12d, r12d
	movsxd rcx, dword ptr [rdx + 4*rcx]
	add rcx, rdx
	xor edx, edx
	mov qword ptr [rbp - 64], rcx
	xor ecx, ecx
	jmp qword ptr [rbp - 64]
	mov rcx, qword ptr [rbp + 24]
	movsxd rdx, dword ptr [r13 - 128]
	movsxd rcx, dword ptr [rcx + 124]
	imul rdx, rcx
	mov qword ptr [rbp - 152], rdx
	mov rcx, qword ptr [rbp + 24]
	movsxd rdx, dword ptr [r13 - 124]
	movsxd rcx, dword ptr [rcx + 120]
	imul rdx, rcx
	add rdx, qword ptr [rbp - 152]
	mov qword ptr [rbp - 160], rdx
	mov rcx, qword ptr [rbp + 24]
	movsxd rdx, dword ptr [r13 - 120]
	movsxd rcx, dword ptr [rcx + 116]
	imul rdx, rcx
	add rdx, qword ptr [rbp - 160]
	mov qword ptr [rbp - 168], rdx
	mov rcx, qword ptr [rbp + 24]
	movsxd rdx, dword ptr [r13 - 116]
	movsxd rcx, dword ptr [rcx + 112]
	imul rdx, rcx
	add rdx, qword ptr [rbp - 168]
	mov qword ptr [rbp - 176], rdx
	mov rcx, qword ptr [rbp + 24]
	movsxd rdx, dword ptr [r13 - 112]
	movsxd rcx, dword ptr [rcx + 108]
	imul rdx, rcx
	add rdx, qword ptr [rbp - 176]
	mov qword ptr [rbp - 184], rdx
	mov rcx, qword ptr [rbp + 24]
	movsxd rdx, dword ptr [r13 - 108]
	movsxd rcx, dword ptr [rcx + 104]
	imul rdx, rcx
	add rdx, qword ptr [rbp - 184]
	mov qword ptr [rbp - 192], rdx
	mov rcx, qword ptr [rbp + 24]
	movsxd rdx, dword ptr [r13 - 104]
	movsxd rcx, dword ptr [rcx + 100]
	imul rdx, rcx
	add rdx, qword ptr [rbp - 192]
	mov qword ptr [rbp - 200], rdx
	mov rcx, qword ptr [rbp + 24]
	movsxd rdx, dword ptr [r13 - 100]
	movsxd rcx, dword ptr [rcx + 96]
	imul rdx, rcx
	add rdx, qword ptr [rbp - 200]
	mov qword ptr [rbp - 208], rdx
	mov rcx, qword ptr [rbp + 24]
	movsxd rdx, dword ptr [r13 - 96]
	movsxd rcx, dword ptr [rcx + 92]
	imul rdx, rcx
	add rdx, qword ptr [rbp - 208]
	mov qword ptr [rbp - 216], rdx
	mov rcx, qword ptr [rbp + 24]
	movsxd rdx, dword ptr [r13 - 92]
	movsxd rcx, dword ptr [rcx + 88]
	imul rdx, rcx
	add rdx, qword ptr [rbp - 216]
	mov qword ptr [rbp - 224], rdx
	mov rcx, qword ptr [rbp + 24]
	movsxd rdx, dword ptr [r13 - 88]
	movsxd rcx, dword ptr [rcx + 84]
	imul rdx, rcx
	add rdx, qword ptr [rbp - 224]
	mov qword ptr [rbp - 240], rdx
	mov rcx, qword ptr [rbp + 24]
	movsxd rdx, dword ptr [r13 - 84]
	movsxd rcx, dword ptr [rcx + 80]
	imul rdx, rcx
	add rdx, qword ptr [rbp - 240]
	mov qword ptr [rbp - 288], rdx
	mov rcx, qword ptr [rbp + 24]
	movsxd rdx, dword ptr [r13 - 80]
	movsxd rcx, dword ptr [rcx + 76]
	imul rdx, rcx
	add rdx, qword ptr [rbp - 288]
	mov qword ptr [rbp - 248], rdx
	mov rcx, qword ptr [rbp + 24]
	movsxd rdx, dword ptr [r13 - 76]
	movsxd rcx, dword ptr [rcx + 72]
	imul rdx, rcx
	add rdx, qword ptr [rbp - 248]
	mov qword ptr [rbp - 112], rdx
	mov rcx, qword ptr [rbp + 24]
	movsxd rdx, dword ptr [r13 - 72]
	movsxd rcx, dword ptr [rcx + 68]
	imul rdx, rcx
	add rdx, qword ptr [rbp - 112]
	mov qword ptr [rbp - 104], rdx
	mov rcx, qword ptr [rbp + 24]
	movsxd rdx, dword ptr [r13 - 68]
	movsxd rcx, dword ptr [rcx + 64]
	imul rdx, rcx
	add rdx, qword ptr [rbp - 104]
	mov qword ptr [rbp - 120], rdx
	mov rcx, qword ptr [rbp + 24]
	movsxd rdx, dword ptr [r13 - 64]
	movsxd rcx, dword ptr [rcx + 60]
	imul rdx, rcx
	add rdx, qword ptr [rbp - 120]
	mov qword ptr [rbp - 128], rdx
	mov rcx, qword ptr [rbp + 24]
	movsxd rdx, dword ptr [r13 - 60]
	movsxd rcx, dword ptr [rcx + 56]
	imul rdx, rcx
	add rdx, qword ptr [rbp - 128]
	mov qword ptr [rbp - 304], rdx
	mov rcx, qword ptr [rbp + 24]
	movsxd rdx, dword ptr [r13 - 56]
	movsxd rcx, dword ptr [rcx + 52]
	imul rdx, rcx
	add rdx, qword ptr [rbp - 304]
	mov qword ptr [rbp - 296], rdx
	mov rcx, qword ptr [rbp + 24]
	movsxd rdx, dword ptr [r13 - 52]
	movsxd rcx, dword ptr [rcx + 48]
	imul rdx, rcx
	add rdx, qword ptr [rbp - 296]
	mov qword ptr [rbp - 80], rdx
	mov rcx, qword ptr [rbp + 24]
	movsxd rdi, dword ptr [r13 - 48]
	movsxd rcx, dword ptr [rcx + 44]
	imul rdi, rcx
	add rdi, qword ptr [rbp - 80]
	mov rcx, qword ptr [rbp + 24]
	movsxd rdx, dword ptr [r13 - 44]
	movsxd rcx, dword ptr [rcx + 40]
	imul rdx, rcx
	add rdx, rdi
	mov rcx, qword ptr [rbp + 24]
	movsxd rsi, dword ptr [r13 - 40]
	movsxd rcx, dword ptr [rcx + 36]
	imul rsi, rcx
	add rsi, rdx
	mov rcx, qword ptr [rbp + 24]
	movsxd r8, dword ptr [r13 - 36]
	movsxd rcx, dword ptr [rcx + 32]
	imul r8, rcx
	add r8, rsi
	mov rcx, qword ptr [rbp + 24]
	movsxd r15, dword ptr [r13 - 32]
	movsxd rcx, dword ptr [rcx + 28]
	imul r15, rcx
	add r15, r8
	mov rcx, qword ptr [rbp + 24]
	movsxd rdx, dword ptr [rcx + 24]
	movsxd rcx, dword ptr [r13 - 28]
	imul rcx, rdx
	add rcx, r15
	mov rdx, qword ptr [rbp + 24]
	movsxd r9, dword ptr [r13 - 24]
	movsxd rdx, dword ptr [rdx + 20]
	imul r9, rdx
	add r9, rcx
	mov rcx, qword ptr [rbp + 24]
	movsxd r10, dword ptr [r13 - 20]
	movsxd rcx, dword ptr [rcx + 16]
	imul r10, rcx
	add r10, r9
	mov rcx, qword ptr [rbp + 24]
	movsxd r11, dword ptr [r13 - 16]
	movsxd rcx, dword ptr [rcx + 12]
	imul r11, rcx
	add r11, r10
	mov rcx, qword ptr [rbp + 24]
	movsxd rbx, dword ptr [r13 - 12]
	movsxd rcx, dword ptr [rcx + 8]
	imul rbx, rcx
	add rbx, r11
	mov rcx, qword ptr [rbp + 24]
	movsxd r12, dword ptr [r13 - 8]
	movsxd rcx, dword ptr [rcx + 4]
	imul r12, rcx
	add r12, rbx
	mov rdx, qword ptr [rbp + 24]
	movsxd rcx, dword ptr [r13 - 4]
	mov r15, qword ptr [rbp - 144]
	mov edi, dword ptr [rbp - 96]
	mov r8d, dword ptr [rbp - 72]
	lea r9, [rip + flac_data_3483ab0]
	movsxd rdx, dword ptr [rdx]
	imul rdx, rcx
	mov rcx, qword ptr [rbp - 232]
	add rdx, r12
	mov r12d, dword ptr [rbp - 52]
	sarx rcx, rdx, rcx
	jmp .L12bf08
.L12ca29:
	xor eax, eax
.L12ca2b:
	add rsp, 296
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L12ca3d:
	lea rdi, [rip + aDrflacReadRice]
	lea rsi, [rip + aToolsAirplayRx_2]
	lea rcx, [rip + aRiceparampartl]
	mov edx, 3502
	.byte 0x67,0xe8,0x93,0x6a,0xf4,0xff
	ud2
.L12ca5f:
	lea rdi, [rip + aDrflacCalculat]
	lea rsi, [rip + aToolsAirplayRx_2]
	lea rcx, [rip + aOrder32]
	mov edx, 3113
	.byte 0x67,0xe8,0x71,0x6a,0xf4,0xff
	ud2
.L12ca81:
	lea rdi, [rip + aDrflacCalculat_0]
	lea rsi, [rip + aToolsAirplayRx_2]
	lea rcx, [rip + aOrder32]
	mov edx, 3065
	.byte 0x67,0xe8,0x4f,0x6a,0xf4,0xff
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
	.size drflac__decode_samples_with_residual__rice, . - drflac__decode_samples_with_residual__rice
.endif

// Reads the UTF-8 style frame or sample number.
.ifndef FROM_C_drflac__read_utf8_coded_number
	.section .text.drflac__read_utf8_coded_number,"ax",@progbits
	.globl drflac__read_utf8_coded_number
	.type drflac__read_utf8_coded_number,@function
drflac__read_utf8_coded_number:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	mov dword ptr [rbp - 45], 0
	mov dword ptr [rbp - 48], 0
	mov r14, rsi
	mov r12, rdx
	mov esi, 8
	mov qword ptr [rbp - 72], rdi
	movzx ebx, byte ptr [rdx]
	lea rdx, [rbp - 48]
	call drflac__read_uint8
	test eax, eax
	je .L12cb15
	movsx rax, byte ptr [rbp - 48]
	lea r15, [rip + flac_data_3483d20]
	xor bl, al
	movzx ecx, bl
	movzx r13d, byte ptr [rcx + r15]
	test rax, rax
	js .L12cb26
	mov qword ptr [r14], rax
	mov byte ptr [r12], r13b
	jmp .L12cc09
.L12cb15:
	mov qword ptr [r14], 0
	mov eax, 4294967243
	jmp .L12cc0b
.L12cb26:
	movzx eax, al
	mov ecx, 2
	mov edx, eax
	and edx, -32
	cmp edx, 192
	je .L12cb93
	mov edx, eax
	mov ecx, 3
	and edx, -16
	cmp edx, 224
	je .L12cb93
	mov edx, eax
	mov ecx, 4
	and edx, -8
	cmp edx, 240
	je .L12cb93
	mov edx, eax
	mov ecx, 5
	and edx, -4
	cmp edx, 248
	je .L12cb93
	mov edx, eax
	mov ecx, 6
	and edx, -2
	cmp edx, 252
	je .L12cb93
	mov ecx, 7
	cmp eax, 254
	jne .L12cc2c
.L12cb93:
	mov edx, 127
	mov qword ptr [rbp - 56], r14
	mov r14d, ecx
	mov qword ptr [rbp - 64], r12
	lea r12, [rbp - 47]
	shrx ebx, edx, ecx
	dec r14
	and ebx, eax
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L12cbc0:
	mov rdi, qword ptr [rbp - 72]
	mov esi, 8
	mov rdx, r12
	call drflac__read_uint8
	test eax, eax
	je .L12cc1a
	mov rax, rbx
	movzx ebx, byte ptr [r12]
	inc r12
	shl rax, 6
	xor r13b, bl
	and ebx, 63
	movzx ecx, r13b
	or rbx, rax
	dec r14
	movzx r13d, byte ptr [rcx + r15]
	jne .L12cbc0
	mov rax, qword ptr [rbp - 56]
	mov rcx, qword ptr [rbp - 64]
	mov qword ptr [rax], rbx
	mov byte ptr [rcx], r13b
.L12cc09:
	xor eax, eax
.L12cc0b:
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L12cc1a:
	mov rax, qword ptr [rbp - 56]
	mov qword ptr [rax], 0
	mov eax, 4294967243
	jmp .L12cc0b
.L12cc2c:
	mov qword ptr [r14], 0
	mov eax, 4294967196
	jmp .L12cc0b
	int3
	int3
	int3
	int3
	int3
	int3
	.size drflac__read_utf8_coded_number, . - drflac__read_utf8_coded_number
.endif

// Skips a number of bits.
.ifndef FROM_C_drflac__seek_bits
	.section .text.drflac__seek_bits,"ax",@progbits
	.globl drflac__seek_bits
	.type drflac__seek_bits,@function
drflac__seek_bits:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 24
	mov eax, dword ptr [rdi + 52]
	mov ecx, 64
	mov r14, rsi
	mov rbx, rdi
	sub rcx, rax
	sub r14, rcx
	jbe .L12cca0
	lea r15, [rbp - 40]
	mov dword ptr [rbx + 52], 64
	mov qword ptr [rbx + 4152], 0
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L12cc80:
	cmp r14, 63
	jbe .L12ccb5
	mov rdi, rbx
	mov esi, 64
	mov rdx, r15
	call drflac__read_uint64
	add r14, -64
	test eax, eax
	jne .L12cc80
	jmp .L12ccde
.L12cca0:
	add eax, esi
	mov ecx, esi
	mov dword ptr [rbx + 52], eax
	shl qword ptr [rbx + 4152], cl
.L12ccae:
	mov eax, 1
	jmp .L12cce0
.L12ccb5:
	lea r15, [rbp - 26]
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L12ccc0:
	cmp r14, 8
	jb .L12cceb
	mov rdi, rbx
	mov esi, 8
	mov rdx, r15
	call drflac__read_uint8
	add r14, -8
	test eax, eax
	jne .L12ccc0
.L12ccde:
	xor eax, eax
.L12cce0:
	add rsp, 24
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
.L12cceb:
	test r14, r14
	je .L12ccae
	lea rdx, [rbp - 25]
	mov rdi, rbx
	mov esi, r14d
	call drflac__read_uint8
	jmp .L12cce0
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size drflac__seek_bits, . - drflac__seek_bits
.endif

// Skips samples by consuming frames.
.ifndef FROM_C_drflac__seek_forward_by_pcm_frames
	.section .text.drflac__seek_forward_by_pcm_frames,"ax",@progbits
	.globl drflac__seek_forward_by_pcm_frames
	.type drflac__seek_forward_by_pcm_frames,@function
drflac__seek_forward_by_pcm_frames:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov rbx, rdi
	test rsi, rsi
	je .L12cdd6
	mov r15, rsi
	lea r12, [rbx + 320]
	lea r13, [rbx + 72]
	lea r14, [rbx + 104]
	xor eax, eax
.L12cd3e:
	mov edx, dword ptr [rbx + 96]
	test rdx, rdx
	je .L12cd70
	mov rcx, r15
	sub rcx, rdx
	jb .L12ce18
	add rax, rdx
	mov r15, rcx
	mov dword ptr [rbx + 96], 0
	test rcx, rcx
	jne .L12cd3e
	jmp .L12cdff
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L12cd70:
	mov qword ptr [rbp - 48], rax
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L12cd80:
	movzx esi, byte ptr [rbx + 53]
	mov rdi, r12
	mov rdx, r13
	vzeroupper
	call drflac__read_next_flac_frame_header
	test eax, eax
	je .L12cdda
	mov rdi, rbx
	call drflac__decode_flac_frame
	test eax, eax
	je .L12cdc4
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [r14 + 96], ymm0
	vmovups ymmword ptr [r14 + 64], ymm0
	vmovups ymmword ptr [r14 + 32], ymm0
	vmovups ymmword ptr [r14], ymm0
	cmp eax, -100
	je .L12cd80
	jmp .L12cdfb
.L12cdc4:
	mov rax, qword ptr [rbp - 48]
	mov rcx, r15
	test rcx, rcx
	jne .L12cd3e
	jmp .L12cdff
.L12cdd6:
	xor eax, eax
	jmp .L12cdff
.L12cdda:
	mov rax, qword ptr [rbp - 48]
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [r14 + 96], ymm0
	vmovups ymmword ptr [r14 + 64], ymm0
	vmovups ymmword ptr [r14 + 32], ymm0
	vmovups ymmword ptr [r14], ymm0
	jmp .L12cdff
.L12cdfb:
	mov rax, qword ptr [rbp - 48]
.L12cdff:
	add qword ptr [rbx + 232], rax
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
.L12ce18:
	sub edx, r15d
	add rax, r15
	mov dword ptr [rbx + 96], edx
	jmp .L12cdff
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size drflac__seek_forward_by_pcm_frames, . - drflac__seek_forward_by_pcm_frames
.endif

// Returns a FLAC to its first frame.
.ifndef FROM_C_drflac__seek_to_first_pcm_frame
	.section .text.drflac__seek_to_first_pcm_frame,"ax",@progbits
	.globl drflac__seek_to_first_pcm_frame
	.type drflac__seek_to_first_pcm_frame,@function
drflac__seek_to_first_pcm_frame:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov rbx, rdi
	mov r14, qword ptr [rdi + 240]
	mov rax, qword ptr [rdi + 328]
	mov rdi, qword ptr [rdi + 344]
	test r14, -2147483648
	je .L12cea0
	mov esi, 2147483647
	xor edx, edx
	call rax
	test eax, eax
	je .L12cef2
	add r14, -2147483647
.L12ce70:
	mov rax, qword ptr [rbx + 328]
	mov rdi, qword ptr [rbx + 344]
	test r14, -2147483648
	je .L12cea7
	mov esi, 2147483647
	mov edx, 1
	call rax
	add r14, -2147483647
	test eax, eax
	jne .L12ce70
	jmp .L12cef2
.L12cea0:
	mov esi, r14d
	xor edx, edx
	jmp .L12ceaf
.L12cea7:
	mov esi, r14d
	mov edx, 1
.L12ceaf:
	call rax
	test eax, eax
	je .L12cef2
	movabs rax, 274877907456
	vxorps xmm0, xmm0, xmm0
	mov qword ptr [rbx + 368], rax
	mov qword ptr [rbx + 4472], 0
	mov qword ptr [rbx + 4488], 0
	mov dword ptr [rbx + 4496], 0
	vmovups xmmword ptr [rbx + 352], xmm0
.L12cef2:
	vxorps xmm0, xmm0, xmm0
	mov qword ptr [rbx + 232], 0
	vmovups ymmword ptr [rbx + 200], ymm0
	vmovups ymmword ptr [rbx + 168], ymm0
	vmovups ymmword ptr [rbx + 136], ymm0
	vmovups ymmword ptr [rbx + 104], ymm0
	vmovups ymmword ptr [rbx + 72], ymm0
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
	.size drflac__seek_to_first_pcm_frame, . - drflac__seek_to_first_pcm_frame
.endif

// Seeks by binary search over the file.
.ifndef FROM_C_drflac__seek_to_pcm_frame__binary_search
	.section .text.drflac__seek_to_pcm_frame__binary_search,"ax",@progbits
	.globl drflac__seek_to_pcm_frame__binary_search
	.type drflac__seek_to_pcm_frame__binary_search,@function
drflac__seek_to_pcm_frame__binary_search:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	mov r12, qword ptr [rdi + 56]
	mov qword ptr [rbp - 64], -1
	mov r13, rsi
	mov rbx, rdi
	mov r8, rcx
	movzx eax, word ptr [rdi + 54]
	mov edi, 4096
	lea esi, [rax + rax]
	test eax, eax
	cmovne rdi, rsi
	xor eax, eax
	sub r8, rdx
	jb .L12d6a8
	mov rsi, r13
	sub rsi, qword ptr [rbx + 232]
	jb .L12d6a8
	cmp r8, 2
	jae .L12d071
.L12cf8d:
	lea r8, [rbp - 64]
	mov rdi, rbx
	mov rsi, rdx
	call drflac__seek_to_approximate_flac_frame_to_byte
	test eax, eax
	je .L12d5b3
	mov rax, qword ptr [rbx + 232]
	cmp r13, rax
	jb .L12d5b3
	sub r13, rax
	mov qword ptr [rbp - 48], r13
	je .L12d567
	mov rax, r13
	lea r15, [rbx + 320]
	lea r12, [rbx + 72]
	lea r13, [rbx + 104]
	xor r14d, r14d
	mov rdx, rax
.L12cfd9:
	mov eax, dword ptr [rbx + 96]
	test rax, rax
	je .L12d004
	mov rcx, rdx
	sub rcx, rax
	jb .L12d58d
	add r14, rax
	mov rdx, rcx
	mov dword ptr [rbx + 96], 0
	test rcx, rcx
	jne .L12cfd9
	jmp .L12d59d
.L12d004:
	mov qword ptr [rbp - 56], rdx
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L12d010:
	movzx esi, byte ptr [rbx + 53]
	mov rdi, r15
	mov rdx, r12
	vzeroupper
	call drflac__read_next_flac_frame_header
	test eax, eax
	je .L12d4b0
	mov rdi, rbx
	call drflac__decode_flac_frame
	test eax, eax
	je .L12d05c
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [r13 + 96], ymm0
	vmovups ymmword ptr [r13 + 64], ymm0
	vmovups ymmword ptr [r13 + 32], ymm0
	vmovups ymmword ptr [r13], ymm0
	cmp eax, -100
	je .L12d010
	jmp .L12d59d
.L12d05c:
	mov rdx, qword ptr [rbp - 56]
	mov rcx, rdx
	test rcx, rcx
	jne .L12cfd9
	jmp .L12d59d
.L12d071:
	mov qword ptr [rbp - 72], rdi
	movzx eax, byte ptr [rbx + 52]
	movzx edi, byte ptr [rbx + 53]
	mov qword ptr [rbp - 56], rdx
	mov r15, rcx
	imul rdi, rax
	imul rsi, rdi
	vcvtsi2ss xmm0, xmm15, rsi
	vmulss xmm0, xmm0, dword ptr [rip + flac_int_aee060]
	vmulss xmm0, xmm0, dword ptr [rip + flac_int_aedc3c]
	vcvttss2si rax, xmm0
	vsubss xmm0, xmm0, dword ptr [rip + flac_int_aedde8]
	mov rsi, rax
	sar rsi, 63
	vcvttss2si rdi, xmm0
	and rdi, rsi
	or rdi, rax
	cmp r8, rdi
	lea rsi, [rdx + rdi]
	lea r8, [rbp - 64]
	mov rdi, rbx
	cmovb rsi, rcx
	call drflac__seek_to_approximate_flac_frame_to_byte
	test eax, eax
	je .L12d5b3
	mov rdx, qword ptr [rbp - 56]
	mov rcx, r15
	mov qword ptr [rbp - 48], r13
	jmp .L12d117
	.byte 0x0f,0x1f,0x40,0x00
.L12d0f0:
	mov rdi, rbx
	mov rdx, r15
	mov rcx, r13
	lea r8, [rbp - 64]
	call drflac__seek_to_approximate_flac_frame_to_byte
	mov rcx, r13
	mov r13, qword ptr [rbp - 48]
	mov r12, r14
	mov rdx, r15
	test eax, eax
	je .L12d5b3
.L12d117:
	lea rax, [rbx + 72]
	mov r14, qword ptr [rax]
	test r14, r14
	jne .L12d12f
	mov eax, dword ptr [rbx + 80]
	movzx r14d, word ptr [rbx + 54]
	imul r14, rax
.L12d12f:
	cmp r12, r14
	je .L12d280
	movzx eax, word ptr [rbx + 88]
	add rax, r14
	cmp rax, 1
	adc rax, -1
	cmp r13, r14
	jb .L12d155
	cmp rax, r13
	jae .L12d339
.L12d155:
	mov rax, r13
	sub rax, r14
	jae .L12d190
	mov r13, qword ptr [rbp - 64]
	cmp rdx, r13
	mov r15, r13
	mov rax, r13
	cmovb r15, rdx
	sub rax, r15
	shr rax
	add rax, r15
	cmp rax, r15
	cmovbe rax, r15
	jmp .L12d23c
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L12d190:
	cmp rax, qword ptr [rbp - 72]
	jb .L12d4d1
	mov r15, qword ptr [rbp - 64]
	cmp rcx, r15
	mov r13, r15
	cmova r13, rcx
	test r14, r14
	je .L12d221
	mov rsi, r15
	sub rsi, qword ptr [rbx + 240]
	movzx edi, byte ptr [rbx + 53]
	vmovsd xmm2, qword ptr [rip + flac_long_aee7f0]
	vcvtsi2sd xmm0, xmm15, rsi
	movzx esi, byte ptr [rbx + 52]
	imul rdi, rsi
	mov rsi, rdi
	imul rdi, rax
	imul rsi, r14
	vcvtsi2sd xmm1, xmm15, rsi
	vmulsd xmm1, xmm1, xmm2
	vdivsd xmm0, xmm0, xmm1
	vcvtsi2sd xmm1, xmm15, rdi
	vmulsd xmm1, xmm1, xmm2
	vmulsd xmm0, xmm1, xmm0
	vcvttsd2si rsi, xmm0
	vsubsd xmm0, xmm0, qword ptr [rip + long_aee8b8]
	mov rdi, rsi
	sar rdi, 63
	vcvttsd2si rax, xmm0
	and rax, rdi
	or rax, rsi
	add rax, r15
	cmp rax, r13
	jb .L12d22d
	mov rax, r13
	jmp .L12d22d
.L12d221:
	mov rax, r13
	sub rax, r15
	shr rax
	add rax, r15
.L12d22d:
	mov rsi, qword ptr [rbp - 56]
	cmp rsi, r15
	cmovbe rsi, r15
	mov qword ptr [rbp - 56], rsi
.L12d23c:
	mov rsi, r13
	xor rdx, r15
	xor rsi, rcx
	or rsi, rdx
	je .L12d3d7
	mov rcx, r13
	sub rcx, r15
	cmp rcx, 2
	jb .L12d4a0
	shr rcx
	mov rsi, rax
	add rcx, r15
	cmp rax, r13
	jb .L12d26f
	mov rsi, rcx
.L12d26f:
	cmp rax, r15
	ja .L12d0f0
	mov rsi, rcx
	jmp .L12d0f0
.L12d280:
	mov rdx, qword ptr [rbp - 56]
	lea r8, [rbp - 64]
	mov rdi, rbx
	mov rsi, rdx
	call drflac__seek_to_approximate_flac_frame_to_byte
	test eax, eax
	je .L12d5b3
	sub r13, qword ptr [rbx + 232]
	mov qword ptr [rbp - 48], r13
	je .L12d567
	lea r15, [rbx + 320]
	lea r12, [rbx + 104]
	xor r14d, r14d
.L12d2ba:
	mov eax, dword ptr [rbx + 96]
	test rax, rax
	je .L12d30d
	mov rcx, r13
	sub rcx, rax
	jb .L12d594
	add r14, rax
	mov r13, rcx
	mov dword ptr [rbx + 96], 0
.L12d2db:
	test rcx, rcx
	jne .L12d2ba
	jmp .L12d59d
.L12d2e5:
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [r12 + 96], ymm0
	vmovups ymmword ptr [r12 + 64], ymm0
	vmovups ymmword ptr [r12 + 32], ymm0
	vmovups ymmword ptr [r12], ymm0
	cmp eax, -100
	jne .L12d59d
.L12d30d:
	movzx esi, byte ptr [rbx + 53]
	mov rdi, r15
	lea rdx, [rbx + 72]
	vzeroupper
	call drflac__read_next_flac_frame_header
	test eax, eax
	je .L12d56c
	mov rdi, rbx
	call drflac__decode_flac_frame
	test eax, eax
	jne .L12d2e5
	mov rcx, r13
	jmp .L12d2db
.L12d339:
	sub r13, qword ptr [rbx + 232]
	mov qword ptr [rbp - 48], r13
	je .L12d567
	lea r15, [rbx + 320]
	lea r12, [rbx + 104]
	xor r14d, r14d
.L12d358:
	mov eax, dword ptr [rbx + 96]
	test rax, rax
	je .L12d3ab
	mov rcx, r13
	sub rcx, rax
	jb .L12d594
	add r14, rax
	mov r13, rcx
	mov dword ptr [rbx + 96], 0
.L12d379:
	test rcx, rcx
	jne .L12d358
	jmp .L12d59d
.L12d383:
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [r12 + 96], ymm0
	vmovups ymmword ptr [r12 + 64], ymm0
	vmovups ymmword ptr [r12 + 32], ymm0
	vmovups ymmword ptr [r12], ymm0
	cmp eax, -100
	jne .L12d59d
.L12d3ab:
	movzx esi, byte ptr [rbx + 53]
	mov rdi, r15
	lea rdx, [rbx + 72]
	vzeroupper
	call drflac__read_next_flac_frame_header
	test eax, eax
	je .L12d56c
	mov rdi, rbx
	call drflac__decode_flac_frame
	test eax, eax
	jne .L12d383
	mov rcx, r13
	jmp .L12d379
.L12d3d7:
	mov rdx, qword ptr [rbp - 56]
	lea r8, [rbp - 64]
	mov rdi, rbx
	mov rsi, rdx
	call drflac__seek_to_approximate_flac_frame_to_byte
	mov r13, qword ptr [rbp - 48]
	test eax, eax
	je .L12d5b3
	mov rax, qword ptr [rbx + 232]
	cmp r13, rax
	jb .L12d5b3
	sub r13, rax
	mov qword ptr [rbp - 48], r13
	je .L12d567
	lea r15, [rbx + 320]
	lea r12, [rbx + 104]
	xor r14d, r14d
.L12d421:
	mov eax, dword ptr [rbx + 96]
	test rax, rax
	je .L12d474
	mov rcx, r13
	sub rcx, rax
	jb .L12d594
	add r14, rax
	mov r13, rcx
	mov dword ptr [rbx + 96], 0
.L12d442:
	test rcx, rcx
	jne .L12d421
	jmp .L12d59d
.L12d44c:
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [r12 + 96], ymm0
	vmovups ymmword ptr [r12 + 64], ymm0
	vmovups ymmword ptr [r12 + 32], ymm0
	vmovups ymmword ptr [r12], ymm0
	cmp eax, -100
	jne .L12d59d
.L12d474:
	movzx esi, byte ptr [rbx + 53]
	mov rdi, r15
	lea rdx, [rbx + 72]
	vzeroupper
	call drflac__read_next_flac_frame_header
	test eax, eax
	je .L12d56c
	mov rdi, rbx
	call drflac__decode_flac_frame
	test eax, eax
	jne .L12d44c
	mov rcx, r13
	jmp .L12d442
.L12d4a0:
	mov rcx, r13
	mov r13, qword ptr [rbp - 48]
	mov rdx, qword ptr [rbp - 56]
	jmp .L12cf8d
.L12d4b0:
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [r13 + 96], ymm0
	vmovups ymmword ptr [r13 + 64], ymm0
	vmovups ymmword ptr [r13 + 32], ymm0
	vmovups ymmword ptr [r13], ymm0
	jmp .L12d59d
.L12d4d1:
	sub r13, qword ptr [rbx + 232]
	mov qword ptr [rbp - 48], r13
	je .L12d567
	lea r15, [rbx + 320]
	lea r12, [rbx + 104]
	xor r14d, r14d
.L12d4f0:
	mov eax, dword ptr [rbx + 96]
	test rax, rax
	je .L12d53f
	mov rcx, r13
	sub rcx, rax
	jb .L12d594
	add r14, rax
	mov r13, rcx
	mov dword ptr [rbx + 96], 0
.L12d511:
	test rcx, rcx
	jne .L12d4f0
	jmp .L12d59d
.L12d51b:
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [r12 + 96], ymm0
	vmovups ymmword ptr [r12 + 64], ymm0
	vmovups ymmword ptr [r12 + 32], ymm0
	vmovups ymmword ptr [r12], ymm0
	cmp eax, -100
	jne .L12d59d
.L12d53f:
	movzx esi, byte ptr [rbx + 53]
	mov rdi, r15
	lea rdx, [rbx + 72]
	vzeroupper
	call drflac__read_next_flac_frame_header
	test eax, eax
	je .L12d56c
	mov rdi, rbx
	call drflac__decode_flac_frame
	test eax, eax
	jne .L12d51b
	mov rcx, r13
	jmp .L12d511
.L12d567:
	xor r14d, r14d
	jmp .L12d59d
.L12d56c:
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [r12 + 96], ymm0
	vmovups ymmword ptr [r12 + 64], ymm0
	vmovups ymmword ptr [r12 + 32], ymm0
	vmovups ymmword ptr [r12], ymm0
	jmp .L12d59d
.L12d58d:
	sub eax, edx
	add r14, rdx
	jmp .L12d59a
.L12d594:
	sub eax, r13d
	add r14, r13
.L12d59a:
	mov dword ptr [rbx + 96], eax
.L12d59d:
	add qword ptr [rbx + 232], r14
	mov eax, 1
	cmp r14, qword ptr [rbp - 48]
	je .L12d6a8
.L12d5b3:
	mov r14, qword ptr [rbx + 240]
	mov rax, qword ptr [rbx + 328]
	mov rdi, qword ptr [rbx + 344]
	test r14, -2147483648
	je .L12d620
	mov esi, 2147483647
	xor edx, edx
	vzeroupper
	call rax
	test eax, eax
	je .L12d675
	add r14, -2147483647
	.byte 0x0f,0x1f,0x40,0x00
.L12d5f0:
	mov rax, qword ptr [rbx + 328]
	mov rdi, qword ptr [rbx + 344]
	test r14, -2147483648
	je .L12d627
	mov esi, 2147483647
	mov edx, 1
	call rax
	add r14, -2147483647
	test eax, eax
	jne .L12d5f0
	jmp .L12d675
.L12d620:
	mov esi, r14d
	xor edx, edx
	jmp .L12d62f
.L12d627:
	mov esi, r14d
	mov edx, 1
.L12d62f:
	vzeroupper
	call rax
	test eax, eax
	je .L12d675
	movabs rax, 274877907456
	vxorps xmm0, xmm0, xmm0
	mov qword ptr [rbx + 368], rax
	mov qword ptr [rbx + 4472], 0
	mov qword ptr [rbx + 4488], 0
	mov dword ptr [rbx + 4496], 0
	vmovups xmmword ptr [rbx + 352], xmm0
.L12d675:
	vxorps xmm0, xmm0, xmm0
	xor eax, eax
	mov qword ptr [rbx + 232], 0
	vmovups ymmword ptr [rbx + 200], ymm0
	vmovups ymmword ptr [rbx + 168], ymm0
	vmovups ymmword ptr [rbx + 136], ymm0
	vmovups ymmword ptr [rbx + 104], ymm0
	vmovups ymmword ptr [rbx + 72], ymm0
.L12d6a8:
	add rsp, 40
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
	.size drflac__seek_to_pcm_frame__binary_search, . - drflac__seek_to_pcm_frame__binary_search
.endif

// Finds a frame near a byte position.
.ifndef FROM_C_drflac__seek_to_approximate_flac_frame_to_byte
	.section .text.drflac__seek_to_approximate_flac_frame_to_byte,"ax",@progbits
	.globl drflac__seek_to_approximate_flac_frame_to_byte
	.type drflac__seek_to_approximate_flac_frame_to_byte,@function
drflac__seek_to_approximate_flac_frame_to_byte:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	cmp rsi, rdx
	jb .L12d9a8
	mov r12, rcx
	cmp rsi, rcx
	ja .L12d9ca
	mov rax, qword ptr [rdi + 240]
	lea rcx, [rdi + 352]
	mov r13, rdx
	mov rbx, rdi
	lea r14, [rdi + 72]
	mov qword ptr [rbp - 56], r8
	mov qword ptr [rbp - 48], rcx
	mov qword ptr [r8], rax
	jmp .L12d72e
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L12d710:
	test r12, r12
	je .L12d8b7
.L12d719:
	cmp r12, r13
	jbe .L12d870
.L12d722:
	mov rsi, r12
	sub rsi, r13
	shr rsi
	add rsi, r13
.L12d72e:
	mov rax, rsi
	mov rdi, qword ptr [rbx + 344]
	mov qword ptr [rbp - 64], r12
	mov r12, rsi
	shr rax, 31
	mov rax, qword ptr [rbx + 328]
	je .L12d7b0
	mov esi, 2147483647
	xor edx, edx
	call rax
	test eax, eax
	je .L12d719
	lea r15, [r12 - 2147483647]
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L12d770:
	mov rax, qword ptr [rbx + 328]
	mov rdi, qword ptr [rbx + 344]
	test r15, -2147483648
	je .L12d7b7
	mov esi, 2147483647
	mov edx, 1
	call rax
	add r15, -2147483647
	test eax, eax
	jne .L12d770
	jmp .L12d710
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L12d7b0:
	mov esi, r12d
	xor edx, edx
	jmp .L12d7bf
.L12d7b7:
	mov esi, r15d
	mov edx, 1
.L12d7bf:
	call rax
	test eax, eax
	je .L12d710
	movabs rax, 274877907456
	lea rcx, [rbx + 352]
	vxorps xmm0, xmm0, xmm0
	lea r15, [rbx + 320]
	mov qword ptr [rbx + 368], rax
	mov qword ptr [rbx + 4472], 0
	mov qword ptr [rbx + 4488], 0
	mov dword ptr [rbx + 4496], 0
	vmovups xmmword ptr [rcx], xmm0
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [r14 + 128], ymm0
	vmovups ymmword ptr [r14 + 96], ymm0
	vmovups ymmword ptr [r14 + 64], ymm0
	vmovups ymmword ptr [r14 + 32], ymm0
	vmovups ymmword ptr [r14], ymm0
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L12d840:
	movzx esi, byte ptr [rbx + 53]
	mov rdi, r15
	mov rdx, r14
	vzeroupper
	call drflac__read_next_flac_frame_header
	test eax, eax
	je .L12d867
	mov rdi, rbx
	call drflac__decode_flac_frame
	test eax, eax
	je .L12d874
	cmp eax, -53
	jne .L12d840
.L12d867:
	cmp r12, r13
	ja .L12d722
.L12d870:
	xor eax, eax
	jmp .L12d8a5
.L12d874:
	mov rax, qword ptr [rbx + 72]
	test rax, rax
	jne .L12d888
	mov ecx, dword ptr [rbx + 80]
	movzx eax, word ptr [rbx + 54]
	imul rax, rcx
.L12d888:
	mov qword ptr [rbx + 232], rax
	cmp r12, qword ptr [rbp - 64]
	ja .L12d9ec
	mov rax, qword ptr [rbp - 56]
	mov qword ptr [rax], r12
	mov eax, 1
.L12d8a5:
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
.L12d8b7:
	mov r15, qword ptr [rbx + 240]
	mov rax, qword ptr [rbx + 328]
	mov rdi, qword ptr [rbx + 344]
	test r15, -2147483648
	je .L12d920
	mov esi, 2147483647
	xor edx, edx
	call rax
	test eax, eax
	je .L12d972
	add r15, -2147483647
	nop dword ptr [rax]
.L12d8f0:
	mov rax, qword ptr [rbx + 328]
	mov rdi, qword ptr [rbx + 344]
	test r15, -2147483648
	je .L12d927
	mov esi, 2147483647
	mov edx, 1
	call rax
	add r15, -2147483647
	test eax, eax
	jne .L12d8f0
	jmp .L12d972
.L12d920:
	mov esi, r15d
	xor edx, edx
	jmp .L12d92f
.L12d927:
	mov esi, r15d
	mov edx, 1
.L12d92f:
	call rax
	test eax, eax
	je .L12d972
	mov rcx, qword ptr [rbp - 48]
	movabs rax, 274877907456
	vxorps xmm0, xmm0, xmm0
	mov qword ptr [rbx + 368], rax
	mov qword ptr [rbx + 4472], 0
	mov qword ptr [rbx + 4488], 0
	mov dword ptr [rbx + 4496], 0
	vmovups xmmword ptr [rcx], xmm0
.L12d972:
	vxorps xmm0, xmm0, xmm0
	mov qword ptr [r14 + 160], 0
	xor eax, eax
	vmovups ymmword ptr [r14 + 128], ymm0
	vmovups ymmword ptr [r14 + 96], ymm0
	vmovups ymmword ptr [r14 + 64], ymm0
	vmovups ymmword ptr [r14 + 32], ymm0
	vmovups ymmword ptr [r14], ymm0
	jmp .L12d8a5
.L12d9a8:
	lea rdi, [rip + aDrflacSeekToAp]
	lea rsi, [rip + aToolsAirplayRx_2]
	lea rcx, [rip + aTargetbyteRang]
	mov edx, 6139
	.byte 0x67,0xe8,0x28,0x5b,0xf4,0xff
	ud2
.L12d9ca:
	lea rdi, [rip + aDrflacSeekToAp]
	lea rsi, [rip + aToolsAirplayRx_2]
	lea rcx, [rip + aTargetbyteRang_0]
	mov edx, 6140
	.byte 0x67,0xe8,0x06,0x5b,0xf4,0xff
	ud2
.L12d9ec:
	lea rdi, [rip + aDrflacSeekToAp]
	lea rsi, [rip + aToolsAirplayRx_2]
	lea rcx, [rip + aTargetbyteRang_0]
	mov edx, 6202
	.byte 0x67,0xe8,0xe4,0x5a,0xf4,0xff
	ud2
	int3
	int3
	.size drflac__seek_to_approximate_flac_frame_to_byte, . - drflac__seek_to_approximate_flac_frame_to_byte
.endif

// Skips over one frame without decoding samples.
.ifndef FROM_C_drflac__seek_to_next_flac_frame
	.section .text.drflac__seek_to_next_flac_frame,"ax",@progbits
	.globl drflac__seek_to_next_flac_frame
	.type drflac__seek_to_next_flac_frame,@function
drflac__seek_to_next_flac_frame:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov dword ptr [rdi + 96], 0
	movsx rax, byte ptr [rdi + 90]
	cmp rax, 11
	jge .L12dfb9
	lea rcx, [rip + data_3483a9a]
	mov rbx, rdi
	add rdi, 320
	mov r12d, 4294967295
	movzx eax, byte ptr [rax + rcx]
	lea r13, [rbx + 104]
	mov qword ptr [rbp - 56], rbx
	cmp al, 1
	adc eax, 0
	xor r14d, r14d
	movzx r15d, al
	shl r15d, 4
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L12da70:
	lea rsi, [r13 + r14]
	call drflac__read_subframe_header
	test eax, eax
	je .L12dd12
	movzx esi, byte ptr [rbx + 91]
	movzx eax, byte ptr [rbx + 90]
	cmp al, 8
	jne .L12dab0
	cmp r14, 16
	je .L12dac0
.L12da94:
	cmp al, 9
	sete al
	test r14, r14
	sete cl
	and cl, al
	movzx eax, cl
	add esi, eax
	jmp .L12dac2
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L12dab0:
	cmp al, 10
	sete cl
	cmp r14, 16
	sete dl
	test dl, cl
	je .L12da94
.L12dac0:
	inc esi
.L12dac2:
	movzx eax, byte ptr [r13 + r14 + 1]
	lea rdi, [rbx + 320]
	sub esi, eax
	jbe .L12dd12
	mov qword ptr [r13 + r14 + 8], 0
	movzx eax, byte ptr [r13 + r14]
	cmp rax, 32
	ja .L12dd12
	lea rcx, [rip + jpt_12DAFE]
	movsxd rax, dword ptr [rcx + 4*rax]
	add rax, rcx
	jmp rax
	mov esi, esi
	call drflac__seek_bits
	jmp .L12dbc2
	.byte 0x0f,0x1f,0x40,0x00
	movzx eax, word ptr [rbx + 88]
	imul esi, eax
	call drflac__seek_bits
	jmp .L12dbc2
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	movzx eax, byte ptr [r13 + r14 + 2]
	mov rbx, rdi
	imul esi, eax
	call drflac__seek_bits
	test eax, eax
	je .L12dd0e
	mov rdi, rbx
	mov esi, 4
	lea rdx, [rbp - 41]
	call drflac__read_uint8
	test eax, eax
	je .L12dd0e
	movzx eax, byte ptr [rbp - 41]
	cmp al, 15
	je .L12dd0e
	movzx ecx, byte ptr [r13 + r14 + 2]
	inc al
	mov rdi, rbx
	movzx esi, al
	imul rsi, rcx
	add rsi, 5
	jmp .L12db9c
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	movzx eax, byte ptr [r13 + r14 + 2]
	mov rbx, rdi
	imul esi, eax
.L12db9c:
	call drflac__seek_bits
	test eax, eax
	je .L12dd0e
	mov rax, qword ptr [rbp - 56]
	mov rdi, rbx
	movzx esi, word ptr [rax + 88]
	movzx edx, byte ptr [rax + r14 + 106]
	mov rbx, rax
	call drflac__read_and_seek_residual
.L12dbc2:
	test eax, eax
	je .L12dd12
	add r14, 16
	lea rdi, [rbx + 320]
	cmp r15, r14
	jne .L12da70
	xor esi, esi
	sub esi, dword ptr [rbx + 372]
	and esi, 7
	call drflac__seek_bits
	test eax, eax
	je .L12dd12
	mov eax, dword ptr [rbx + 372]
	mov ecx, 64
	sub rcx, rax
	test cl, 7
	jne .L12dfdb
	cmp eax, 64
	jne .L12dd48
	movzx r15d, word ptr [rbx + 4480]
	mov ecx, dword ptr [rbx + 4496]
	cmp rcx, 7
	ja .L12df6b
	lea rdx, [rip + jpt_12DC43]
	mov rax, qword ptr [rbx + 4488]
	movsxd rcx, dword ptr [rdx + 4*rcx]
	add rcx, rdx
	jmp rcx
	movzx edi, r15w
	mov rdx, rax
	lea rsi, [rip + flac_data_3483ab0]
	mov ecx, r15d
	mov r8d, eax
	shr rdx, 56
	shr edi, 8
	shl ecx, 8
	shr r8d, 24
	xor edi, edx
	movzx edx, word ptr [rsi + 2*rdi]
	mov rdi, rax
	shr rdi, 48
	xor ecx, edx
	shl edx, 8
	movzx ecx, ch
	xor edi, ecx
	movzx ecx, dil
	mov rdi, rax
	movzx ecx, word ptr [rsi + 2*rcx]
	shr rdi, 40
	xor edx, ecx
	shl ecx, 8
	movzx edx, dh
	xor edi, edx
	movzx edx, dil
	movzx edi, word ptr [rsi + 2*rdx]
	mov rdx, rax
	shr rdx, 32
	xor ecx, edi
	shl edi, 8
	movzx ecx, ch
	xor edx, ecx
	movzx ecx, dl
	movzx edx, word ptr [rsi + 2*rcx]
	xor edi, edx
	shl edx, 8
	mov ecx, edi
	movzx edi, ch
	xor edi, r8d
	movzx ecx, word ptr [rsi + 2*rdi]
	mov edi, eax
	shr edi, 16
	xor edx, ecx
	shl ecx, 8
	movzx edx, dh
	xor ecx, eax
	xor edx, edi
	movzx edx, dl
	movzx edx, word ptr [rsi + 2*rdx]
	xor ecx, edx
	shl edx, 8
	movzx ecx, ch
	movzx r15d, word ptr [rsi + 2*rcx]
	xor edx, r15d
	shl r15d, 8
	movzx ecx, dh
	xor ecx, eax
	movzx eax, cl
	xor r15w, word ptr [rsi + 2*rax]
	mov word ptr [rbx + 4480], r15w
	jmp .L12df7d
.L12dd0e:
	mov rbx, qword ptr [rbp - 56]
.L12dd12:
	vxorps xmm0, xmm0, xmm0
	mov eax, r12d
	vmovups ymmword ptr [rbx + 200], ymm0
	vmovups ymmword ptr [rbx + 168], ymm0
	vmovups ymmword ptr [rbx + 136], ymm0
	vmovups ymmword ptr [rbx + 104], ymm0
.L12dd36:
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
.L12dd48:
	mov edx, dword ptr [rbx + 4496]
	movzx r15d, word ptr [rbx + 4480]
	shr eax, 3
	not edx
	add edx, eax
	cmp edx, 7
	ja .L12de7c
	lea rsi, [rip + jpt_12DD7D]
	shrx rcx, qword ptr [rbx + 4488], rcx
	movsxd rdx, dword ptr [rsi + 4*rdx]
	add rdx, rsi
	jmp rdx
	movzx esi, r15w
	mov rdx, rcx
	lea rdi, [rip + flac_data_3483ab0]
	shl r15d, 8
	shr rdx, 56
	shr esi, 8
	xor esi, edx
	xor r15w, word ptr [rdi + 2*rsi]
	movzx esi, r15w
	mov rdx, rcx
	shl r15d, 8
	shr rdx, 48
	shr esi, 8
	xor edx, esi
	lea rsi, [rip + flac_data_3483ab0]
	movzx edx, dl
	xor r15w, word ptr [rsi + 2*rdx]
	movzx esi, r15w
	mov rdx, rcx
	shl r15d, 8
	shr rdx, 40
	shr esi, 8
	xor edx, esi
	lea rsi, [rip + flac_data_3483ab0]
	movzx edx, dl
	xor r15w, word ptr [rsi + 2*rdx]
	movzx esi, r15w
	mov rdx, rcx
	shl r15d, 8
	shr rdx, 32
	shr esi, 8
	xor edx, esi
	lea rsi, [rip + flac_data_3483ab0]
	movzx edx, dl
	xor r15w, word ptr [rsi + 2*rdx]
	movzx esi, r15w
	mov edx, ecx
	lea rdi, [rip + flac_data_3483ab0]
	shl r15d, 8
	shr edx, 24
	shr esi, 8
	xor esi, edx
	xor r15w, word ptr [rdi + 2*rsi]
	movzx esi, r15w
	mov edx, ecx
	lea rdi, [rip + flac_data_3483ab0]
	shl r15d, 8
	shr edx, 16
	shr esi, 8
	xor esi, edx
	movzx edx, sil
	xor r15w, word ptr [rdi + 2*rdx]
	mov edx, ecx
	lea rsi, [rip + flac_data_3483ab0]
	xor edx, r15d
	shl r15d, 8
	movzx edx, dh
	xor r15w, word ptr [rsi + 2*rdx]
	movzx edx, r15w
	shl r15d, 8
	shr edx, 8
	xor ecx, edx
	lea rdx, [rip + flac_data_3483ab0]
	movzx ecx, cl
	xor r15w, word ptr [rdx + 2*rcx]
.L12de7c:
	mov word ptr [rbx + 4480], r15w
	mov dword ptr [rbx + 4496], eax
	jmp .L12df7d
	movzx edx, r15w
	mov rcx, rax
	shl r15d, 8
	shr rcx, 48
	shr edx, 8
	xor ecx, edx
	lea rdx, [rip + flac_data_3483ab0]
	movzx ecx, cl
	xor r15w, word ptr [rdx + 2*rcx]
	movzx edx, r15w
	mov rcx, rax
	shl r15d, 8
	shr rcx, 40
	shr edx, 8
	xor ecx, edx
	lea rdx, [rip + flac_data_3483ab0]
	movzx ecx, cl
	xor r15w, word ptr [rdx + 2*rcx]
	movzx edx, r15w
	mov rcx, rax
	shl r15d, 8
	shr rcx, 32
	shr edx, 8
	xor ecx, edx
	lea rdx, [rip + flac_data_3483ab0]
	movzx ecx, cl
	xor r15w, word ptr [rdx + 2*rcx]
	movzx edx, r15w
	mov ecx, eax
	lea rsi, [rip + flac_data_3483ab0]
	shl r15d, 8
	shr ecx, 24
	shr edx, 8
	xor edx, ecx
	xor r15w, word ptr [rsi + 2*rdx]
	movzx edx, r15w
	mov ecx, eax
	lea rsi, [rip + flac_data_3483ab0]
	shl r15d, 8
	shr ecx, 16
	shr edx, 8
	xor edx, ecx
	movzx ecx, dl
	xor r15w, word ptr [rsi + 2*rcx]
	mov ecx, eax
	lea rdx, [rip + flac_data_3483ab0]
	xor ecx, r15d
	shl r15d, 8
	movzx ecx, ch
	xor r15w, word ptr [rdx + 2*rcx]
	movzx ecx, r15w
	shl r15d, 8
	shr ecx, 8
	xor eax, ecx
	lea rcx, [rip + flac_data_3483ab0]
	movzx eax, al
	xor r15w, word ptr [rcx + 2*rax]
.L12df6b:
	mov word ptr [rbx + 4480], r15w
	mov dword ptr [rbx + 4496], 0
.L12df7d:
	lea rdi, [rbx + 320]
	lea rdx, [rbp - 44]
	mov esi, 16
	call drflac__read_uint16
	test eax, eax
	je .L12dfae
	mov r12d, 4294967196
	xor eax, eax
	cmp r15w, word ptr [rbp - 44]
	jne .L12dd12
	jmp .L12dd36
.L12dfae:
	mov r12d, 4294967243
	jmp .L12dd12
.L12dfb9:
	lea rdi, [rip + aDrflacGetChann]
	lea rsi, [rip + aToolsAirplayRx_2]
	lea rcx, [rip + aChannelassignm]
	mov edx, 5770
	.byte 0x67,0xe8,0x17,0x55,0xf4,0xff
	ud2
.L12dfdb:
	lea rdi, [rip + aDrflacFlushCrc]
	lea rsi, [rip + aToolsAirplayRx_2]
	lea rcx, [rip + aSizeofBsCache8]
	mov edx, 2214
	.byte 0x67,0xe8,0xf5,0x54,0xf4,0xff
	ud2
	int3
	int3
	int3
	.size drflac__seek_to_next_flac_frame, . - drflac__seek_to_next_flac_frame
.endif

// Skips a subframe's residual.
.ifndef FROM_C_drflac__read_and_seek_residual
	.section .text.drflac__read_and_seek_residual,"ax",@progbits
	.globl drflac__read_and_seek_residual
	.type drflac__read_and_seek_residual,@function
drflac__read_and_seek_residual:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 56
	test esi, esi
	je .L12e797
	mov r14d, edx
	mov r15d, esi
	lea rdx, [rbp - 45]
	mov esi, 2
	mov r12, rdi
	call drflac__read_uint8
	movzx edx, byte ptr [rbp - 45]
	test eax, eax
	sete al
	cmp dl, 2
	setae cl
	xor r13d, r13d
	or cl, al
	jne .L12e77d
	mov byte ptr [rbp - 43], dl
	lea rdx, [rbp - 44]
	mov rdi, r12
	mov esi, 4
	call drflac__read_uint8
	test eax, eax
	je .L12e77d
	movzx eax, byte ptr [rbp - 44]
	mov ecx, 1
	shlx edx, ecx, eax
	lea ecx, [rdx + 65535]
	test ecx, r15d
	jne .L12e77d
	shrx eax, r15d, eax
	mov dword ptr [rbp - 56], eax
	sub eax, r14d
	mov qword ptr [rbp - 64], rax
	jb .L12e77d
	mov r13d, dword ptr [rbp - 56]
	lea rbx, [rbp - 41]
	movabs r15, 1152921504606846976
	lea r14, [rip + flac_data_3483ab0]
.L12e0b1:
	test byte ptr [rbp - 43], 1
	mov qword ptr [rbp - 88], rdx
	mov byte ptr [rbp - 41], 0
	je .L12e0e1
	mov rdi, r12
	mov esi, 5
	mov rdx, rbx
	call drflac__read_uint8
	test eax, eax
	je .L12e77a
	movzx eax, byte ptr [rbp - 41]
	cmp al, 31
	jne .L12e101
	jmp .L12e133
.L12e0e1:
	mov rdi, r12
	mov esi, 4
	mov rdx, rbx
	call drflac__read_uint8
	test eax, eax
	je .L12e77a
	movzx eax, byte ptr [rbp - 41]
	cmp al, 15
	je .L12e133
.L12e101:
	cmp al, -1
	je .L12e133
	cmp dword ptr [rbp - 64], 0
	je .L12e16b
	movzx eax, al
	xor edx, edx
	lea ecx, [rax + 1]
	mov qword ptr [rbp - 80], rcx
	mov ecx, 63
	sub ecx, eax
	mov rax, qword ptr [r12 + 4152]
	mov dword ptr [rbp - 68], ecx
	mov ecx, dword ptr [r12 + 52]
	jmp .L12e1bb
.L12e133:
	mov rdi, r12
	mov esi, 5
	lea rdx, [rbp - 42]
	mov byte ptr [rbp - 42], 0
	call drflac__read_uint8
	test eax, eax
	je .L12e77a
	movzx eax, byte ptr [rbp - 42]
	mov rsi, qword ptr [rbp - 64]
	mov rdi, r12
	imul esi, eax
	call drflac__seek_bits
	test eax, eax
	je .L12e77a
.L12e16b:
	mov rdx, qword ptr [rbp - 88]
	cmp edx, 1
	je .L12e78f
	mov eax, r13d
	dec edx
	mov qword ptr [rbp - 64], rax
	jmp .L12e0b1
.L12e186:
	shlx rax, rax, rdx
	mov rdx, qword ptr [rbp - 80]
	shlx rax, rax, rdx
	add ecx, edx
	mov edx, dword ptr [rbp - 52]
.L12e199:
	inc edx
	lea rbx, [rbp - 41]
	movabs r15, 1152921504606846976
	mov qword ptr [r12 + 4152], rax
	mov dword ptr [r12 + 52], ecx
	cmp edx, dword ptr [rbp - 64]
	je .L12e16b
.L12e1bb:
	mov dword ptr [rbp - 52], edx
	test rax, rax
	je .L12e39e
	mov rdx, rax
	shr rdx, 60
	je .L12e1dc
	lea rsi, [rip + flac_data_3483cb0]
	mov edx, dword ptr [rsi + 4*rdx]
	jmp .L12e259
.L12e1dc:
	mov rdx, rax
	mov rsi, rax
	xor edi, edi
	movabs r9, 281474976710656
	shr rdx, 32
	shl rsi, 32
	test rdx, rdx
	cmovne rsi, rax
	sete dil
	mov r8, rsi
	shl edi, 5
	shl r8, 16
	cmp rsi, r9
	lea edx, [rdi + 16]
	movabs r9, 72057594037927936
	cmovae r8, rsi
	cmovae edx, edi
	mov rdi, r8
	lea esi, [rdx + 8]
	shl rdi, 8
	cmp r8, r9
	cmovae rdi, r8
	cmovae esi, edx
	mov r8, rdi
	lea edx, [rsi + 4]
	shl r8, 4
	cmp rdi, r15
	cmovae r8, rdi
	cmovae edx, esi
	lea rsi, [rip + flac_data_3483cb0]
	shr r8, 60
	add edx, dword ptr [rsi + 4*r8]
.L12e259:
	dec edx
	cmp edx, 63
	ja .L12e39e
.L12e264:
	add ecx, edx
	mov r15d, ecx
	sub r15d, dword ptr [rbp - 68]
	jbe .L12e186
	lea eax, [r15 - 1]
	cmp eax, 31
	jae .L12e7b9
	mov eax, dword ptr [r12 + 48]
	cmp rax, 511
	ja .L12e654
	movzx edx, word ptr [r12 + 4160]
	mov esi, dword ptr [r12 + 4176]
	cmp rsi, 7
	ja .L12e738
	lea rdi, [rip + jpt_12E2C2]
	mov rcx, qword ptr [r12 + 4168]
	movsxd rsi, dword ptr [rdi + 4*rsi]
	add rsi, rdi
	jmp rsi
	mov ebx, edx
	movzx edx, dx
	mov rsi, rcx
	shr rsi, 56
	shr edx, 8
	shl ebx, 8
	xor edx, esi
	mov rsi, rcx
	movzx edx, word ptr [r14 + 2*rdx]
	shr rsi, 48
	xor ebx, edx
	shl edx, 8
	movzx edi, bh
	xor esi, edi
	movzx esi, sil
	movzx ebx, word ptr [r14 + 2*rsi]
	mov rsi, rcx
	shr rsi, 40
	xor edx, ebx
	shl ebx, 8
	movzx edx, dh
	xor esi, edx
	movzx edx, sil
	mov rsi, rcx
	movzx edx, word ptr [r14 + 2*rdx]
	shr rsi, 32
	xor ebx, edx
	shl edx, 8
	movzx edi, bh
	xor esi, edi
	movzx esi, sil
	movzx ebx, word ptr [r14 + 2*rsi]
	mov esi, ecx
	shr esi, 24
	xor edx, ebx
	shl ebx, 8
	movzx edx, dh
	xor edx, esi
	mov esi, ecx
	movzx edx, word ptr [r14 + 2*rdx]
	shr esi, 16
	xor ebx, edx
	shl edx, 8
	movzx edi, bh
	xor edx, ecx
	xor edi, esi
	movzx esi, dil
	movzx ebx, word ptr [r14 + 2*rsi]
	xor edx, ebx
	shl ebx, 8
	movzx edx, dh
	movzx edx, word ptr [r14 + 2*rdx]
	xor ebx, edx
	shl edx, 8
	movzx esi, bh
	xor esi, ecx
	movzx ecx, sil
	xor dx, word ptr [r14 + 2*rcx]
	mov word ptr [r12 + 4160], dx
	jmp .L12e74d
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L12e390:
	mov edx, 64
.L12e395:
	cmp edx, 64
	jb .L12e264
.L12e39e:
	mov eax, dword ptr [r12 + 48]
	cmp rax, 511
	ja .L12e4b0
	movzx edx, word ptr [r12 + 4160]
	mov esi, dword ptr [r12 + 4176]
	cmp rsi, 7
	ja .L12e57c
	lea rdi, [rip + jpt_12E3E0]
	mov rcx, qword ptr [r12 + 4168]
	movsxd rsi, dword ptr [rdi + 4*rsi]
	add rsi, rdi
	jmp rsi
	mov ebx, edx
	movzx edx, dx
	mov rsi, rcx
	shr rsi, 56
	shr edx, 8
	shl ebx, 8
	xor edx, esi
	mov rsi, rcx
	movzx edx, word ptr [r14 + 2*rdx]
	shr rsi, 48
	xor ebx, edx
	shl edx, 8
	movzx edi, bh
	xor esi, edi
	movzx esi, sil
	movzx ebx, word ptr [r14 + 2*rsi]
	mov rsi, rcx
	shr rsi, 40
	xor edx, ebx
	shl ebx, 8
	movzx edx, dh
	xor esi, edx
	movzx edx, sil
	mov rsi, rcx
	movzx edx, word ptr [r14 + 2*rdx]
	shr rsi, 32
	xor ebx, edx
	shl edx, 8
	movzx edi, bh
	xor esi, edi
	movzx esi, sil
	movzx ebx, word ptr [r14 + 2*rsi]
	mov esi, ecx
	shr esi, 24
	xor edx, ebx
	shl ebx, 8
	movzx edx, dh
	xor edx, esi
	mov esi, ecx
	movzx edx, word ptr [r14 + 2*rdx]
	shr esi, 16
	xor ebx, edx
	shl edx, 8
	movzx edi, bh
	xor edx, ecx
	xor edi, esi
	movzx esi, dil
	movzx ebx, word ptr [r14 + 2*rsi]
	xor edx, ebx
	shl ebx, 8
	movzx edx, dh
	movzx edx, word ptr [r14 + 2*rdx]
	xor ebx, edx
	shl edx, 8
	movzx esi, bh
	xor esi, ecx
	movzx ecx, sil
	xor dx, word ptr [r14 + 2*rcx]
	mov word ptr [r12 + 4160], dx
	jmp .L12e591
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L12e4b0:
	mov rdi, r12
	call drflac__reload_cache
	test eax, eax
	je .L12e77a
	mov rax, qword ptr [r12 + 4152]
	mov ecx, dword ptr [r12 + 52]
	test rax, rax
	jne .L12e5b6
	jmp .L12e390
	movzx edi, dx
	mov rsi, rcx
	shl edx, 8
	shr rsi, 48
	shr edi, 8
	xor esi, edi
	movzx esi, sil
	xor dx, word ptr [r14 + 2*rsi]
	movzx edi, dx
	mov rsi, rcx
	shl edx, 8
	shr rsi, 40
	shr edi, 8
	xor esi, edi
	movzx esi, sil
	xor dx, word ptr [r14 + 2*rsi]
	movzx edi, dx
	mov rsi, rcx
	shl edx, 8
	shr rsi, 32
	shr edi, 8
	xor esi, edi
	movzx esi, sil
	xor dx, word ptr [r14 + 2*rsi]
	movzx edi, dx
	mov esi, ecx
	shl edx, 8
	shr esi, 24
	shr edi, 8
	xor edi, esi
	xor dx, word ptr [r14 + 2*rdi]
	movzx edi, dx
	mov esi, ecx
	shl edx, 8
	shr esi, 16
	shr edi, 8
	xor edi, esi
	movzx esi, dil
	xor dx, word ptr [r14 + 2*rsi]
	mov ebx, ecx
	xor ebx, edx
	shl edx, 8
	movzx esi, bh
	xor dx, word ptr [r14 + 2*rsi]
	movzx esi, dx
	shl edx, 8
	shr esi, 8
	xor ecx, esi
	movzx ecx, cl
	xor dx, word ptr [r14 + 2*rcx]
.L12e57c:
	mov word ptr [r12 + 4160], dx
	mov dword ptr [r12 + 4176], 0
.L12e591:
	lea ecx, [rax + 1]
	mov dword ptr [r12 + 48], ecx
	xor ecx, ecx
	mov rax, qword ptr [r12 + 8*rax + 56]
	movbe qword ptr [r12 + 4168], rax
	bswap rax
	test rax, rax
	je .L12e390
.L12e5b6:
	mov rdx, rax
	shr rdx, 60
	je .L12e5d0
	lea rsi, [rip + flac_data_3483cb0]
	mov edx, dword ptr [rsi + 4*rdx]
	.byte 0xe9,0x7f,0x00,0x00,0x00
	.byte 0x66,0x90
.L12e5d0:
	mov rdx, rax
	mov rsi, rax
	xor edi, edi
	movabs r9, 281474976710656
	shr rdx, 32
	shl rsi, 32
	test rdx, rdx
	cmovne rsi, rax
	sete dil
	mov r8, rsi
	shl edi, 5
	shl r8, 16
	cmp rsi, r9
	lea edx, [rdi + 16]
	movabs r9, 72057594037927936
	cmovae r8, rsi
	cmovae edx, edi
	mov rdi, r8
	lea esi, [rdx + 8]
	shl rdi, 8
	cmp r8, r9
	cmovae rdi, r8
	cmovae esi, edx
	mov r8, rdi
	lea edx, [rsi + 4]
	shl r8, 4
	cmp rdi, r15
	cmovae r8, rdi
	cmovae edx, esi
	lea rsi, [rip + flac_data_3483cb0]
	shr r8, 60
	add edx, dword ptr [rsi + 4*r8]
	dec edx
	jmp .L12e395
.L12e654:
	mov rdi, r12
	call drflac__reload_cache
	xor r13d, r13d
	test eax, eax
	je .L12e77d
	mov edx, dword ptr [r12 + 52]
	mov ecx, 64
	mov eax, r15d
	sub rcx, rdx
	cmp rcx, rax
	jb .L12e77d
	mov rcx, qword ptr [r12 + 4152]
	mov r13d, dword ptr [rbp - 56]
	add edx, r15d
	mov r15d, edx
	jmp .L12e76a
	movzx edi, dx
	mov rsi, rcx
	shl edx, 8
	shr rsi, 48
	shr edi, 8
	xor esi, edi
	movzx esi, sil
	xor dx, word ptr [r14 + 2*rsi]
	movzx edi, dx
	mov rsi, rcx
	shl edx, 8
	shr rsi, 40
	shr edi, 8
	xor esi, edi
	movzx esi, sil
	xor dx, word ptr [r14 + 2*rsi]
	movzx edi, dx
	mov rsi, rcx
	shl edx, 8
	shr rsi, 32
	shr edi, 8
	xor esi, edi
	movzx esi, sil
	xor dx, word ptr [r14 + 2*rsi]
	movzx edi, dx
	mov esi, ecx
	shl edx, 8
	shr esi, 24
	shr edi, 8
	xor edi, esi
	xor dx, word ptr [r14 + 2*rdi]
	movzx edi, dx
	mov esi, ecx
	shl edx, 8
	shr esi, 16
	shr edi, 8
	xor edi, esi
	movzx esi, dil
	xor dx, word ptr [r14 + 2*rsi]
	mov ebx, ecx
	xor ebx, edx
	shl edx, 8
	movzx esi, bh
	xor dx, word ptr [r14 + 2*rsi]
	movzx esi, dx
	shl edx, 8
	shr esi, 8
	xor ecx, esi
	movzx ecx, cl
	xor dx, word ptr [r14 + 2*rcx]
.L12e738:
	mov word ptr [r12 + 4160], dx
	mov dword ptr [r12 + 4176], 0
.L12e74d:
	lea ecx, [rax + 1]
	mov dword ptr [r12 + 48], ecx
	mov rcx, qword ptr [r12 + 8*rax + 56]
	mov eax, r15d
	movbe qword ptr [r12 + 4168], rcx
	bswap rcx
.L12e76a:
	mov edx, dword ptr [rbp - 52]
	shlx rax, rcx, rax
	mov ecx, r15d
	jmp .L12e199
.L12e77a:
	xor r13d, r13d
.L12e77d:
	mov eax, r13d
	add rsp, 56
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L12e78f:
	mov r13d, 1
	jmp .L12e77d
.L12e797:
	lea rdi, [rip + aDrflacReadAndS]
	lea rsi, [rip + aToolsAirplayRx_2]
	lea rcx, [rip + aBlocksize0]
	mov edx, 5101
	.byte 0x67,0xe8,0x39,0x4d,0xf4,0xff
	ud2
.L12e7b9:
	lea rdi, [rip + aDrflacSeekRice]
	lea rsi, [rip + aToolsAirplayRx_2]
	lea rcx, [rip + aRiceparampartl]
	mov edx, 3615
	.byte 0x67,0xe8,0x17,0x4d,0xf4,0xff
	ud2
	int3
	int3
	int3
	int3
	int3
	.size drflac__read_and_seek_residual, . - drflac__read_and_seek_residual
.endif

// Parses a FLAC picture block and copies the image.
.ifndef FROM_C_read_flac_picture_block
	.section .text.read_flac_picture_block,"ax",@progbits
	.globl read_flac_picture_block
	.type read_flac_picture_block,@function
read_flac_picture_block:
	cmp rsi, 8
	jb .L12e90b
	movbe eax, dword ptr [rdi + 4]
	lea rcx, [rsi - 8]
	cmp rcx, rax
	jb .L12e90b
	add eax, 4
	lea rcx, [rax + 8]
	cmp rcx, rsi
	ja .L12e90b
	movbe ecx, dword ptr [rdi + rax + 4]
	mov r8, rsi
	sub r8, rax
	add r8, -8
	cmp r8, rcx
	jb .L12e90b
	add rax, 4
	add ecx, 4
	lea r8, [rax + rcx + 20]
	cmp r8, rsi
	ja .L12e90b
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	add rax, rcx
	movbe ebx, dword ptr [rdi + rax + 16]
	sub rsi, rax
	add rsi, -20
	cmp rsi, rbx
	jb .L12e8fd
	movbe ecx, dword ptr [rdi]
	xor r15d, r15d
	cmp ecx, 3
	sete r12b
	cmp ebx, 9
	jb .L12e8fd
	add rdi, rax
	add rdi, 20
	movzx eax, word ptr [rdi]
	movzx esi, byte ptr [rdi + 2]
	xor eax, 55551
	xor esi, 255
	or si, ax
	je .L12e8a5
	movabs rax, 727905341920923785
	cmp qword ptr [rdi], rax
	jne .L12e8fd
.L12e8a5:
	cmp rbx, qword ptr [rdx + 16]
	ja .L12e8fd
	mov r14, qword ptr [rdx]
	cmp ecx, 3
	je .L12e8b8
	test r14, r14
	jne .L12e8fd
.L12e8b8:
	mov qword ptr [rbp - 48], rdi
	mov rdi, rbx
	mov r13, rdx
	call qword ptr [rip + malloc_ptr]
	mov rsi, qword ptr [rbp - 48]
	test rax, rax
	je .L12e8fd
	mov rdi, rax
	mov rdx, rbx
	mov r15b, r12b
	mov r12, r13
	mov r13, rax
	call qword ptr [rip + memcpy_ptr]
	mov rdi, r14
	call qword ptr [rip + free_ptr]
	mov qword ptr [r12], r13
	mov qword ptr [r12 + 8], rbx
	mov dword ptr [r12 + 24], r15d
.L12e8fd:
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
.L12e90b:
	ret
	int3
	int3
	int3
	int3
	.size read_flac_picture_block, . - read_flac_picture_block
.endif
