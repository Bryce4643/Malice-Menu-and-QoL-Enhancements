// The exact code of loader/vorbis.c, function by function. Assembled, it is byte for byte what the original has.
	.include "loader/names.inc"
	.intel_syntax noprefix

// Frees all memory of a Vorbis decoder and closes its file.
.ifndef FROM_C_vorbis_deinit
	.section .text.vorbis_deinit,"ax",@progbits
	.globl vorbis_deinit
	.type vorbis_deinit,@function
vorbis_deinit:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	cmp qword ptr [rdi + 152], 0
	mov rbx, rdi
	jne .L10d305
	mov rdi, qword ptr [rbx + 24]
	call qword ptr [rip + free_ptr]
.L10d305:
	cmp qword ptr [rbx + 40], 0
	je .L10d345
	mov eax, dword ptr [rbx + 32]
	test eax, eax
	jle .L10d345
	mov r15, qword ptr [rip + free_ptr]
	xor r14d, r14d
	jmp .L10d32b
	nop
.L10d320:
	inc r14
	movsxd rcx, eax
	cmp r14, rcx
	jge .L10d345
.L10d32b:
	cmp qword ptr [rbx + 152], 0
	jne .L10d320
	mov rax, qword ptr [rbx + 40]
	mov rdi, qword ptr [rax + 8*r14]
	call r15
	mov eax, dword ptr [rbx + 32]
	jmp .L10d320
.L10d345:
	cmp qword ptr [rbx + 152], 0
	jne .L10d359
	mov rdi, qword ptr [rbx + 40]
	call qword ptr [rip + free_ptr]
.L10d359:
	cmp qword ptr [rbx + 496], 0
	je .L10d443
	cmp dword ptr [rbx + 360], 0
	jle .L10d443
	mov r15, qword ptr [rip + free_ptr]
	xor r14d, r14d
	jmp .L10d3a1
.L10d380:
	cmp qword ptr [rbx + 152], 0
	je .L10d420
.L10d38e:
	movsxd rax, dword ptr [rbx + 360]
	inc r14
	cmp r14, rax
	jge .L10d443
.L10d3a1:
	mov rax, qword ptr [rbx + 496]
	mov rcx, r14
	shl rcx, 5
	cmp qword ptr [rax + rcx + 16], 0
	lea r12, [rax + rcx]
	je .L10d428
	movzx ecx, byte ptr [r12 + 13]
	mov rax, qword ptr [rbx + 208]
	imul rdx, rcx, 2120
	cmp dword ptr [rax + rdx + 4], 0
	jle .L10d380
	xor r13d, r13d
	jmp .L10d3f7
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L10d3e0:
	movzx edx, cl
	inc r13
	imul rdx, rdx, 2120
	movsxd rdx, dword ptr [rax + rdx + 4]
	cmp r13, rdx
	jge .L10d380
.L10d3f7:
	cmp qword ptr [rbx + 152], 0
	jne .L10d3e0
	mov rax, qword ptr [r12 + 16]
	mov rdi, qword ptr [rax + 8*r13]
	call r15
	mov rax, qword ptr [rbx + 208]
	movzx ecx, byte ptr [r12 + 13]
	jmp .L10d3e0
	.byte 0x0f,0x1f,0x40,0x00
.L10d420:
	mov rdi, qword ptr [r12 + 16]
	call r15
.L10d428:
	cmp qword ptr [rbx + 152], 0
	jne .L10d38e
	mov rdi, qword ptr [r12 + 24]
	call r15
	jmp .L10d38e
.L10d443:
	cmp qword ptr [rbx + 208], 0
	je .L10d53b
	cmp dword ptr [rbx + 200], 0
	jle .L10d524
	mov r12, qword ptr [rip + free_ptr]
	mov r14d, 8
	xor r15d, r15d
	jmp .L10d48f
.L10d470:
	test rax, rax
	je .L10d4f0
.L10d475:
	movsxd rax, dword ptr [rbx + 200]
	inc r15
	add r14, 2120
	cmp r15, rax
	jge .L10d524
.L10d48f:
	mov rax, qword ptr [rbx + 152]
	mov r13, qword ptr [rbx + 208]
	test rax, rax
	jne .L10d4d0
	mov rdi, qword ptr [r13 + r14]
	call r12
	mov rax, qword ptr [rbx + 152]
	test rax, rax
	jne .L10d4d0
	mov rdi, qword ptr [r13 + r14 + 24]
	call r12
	mov rax, qword ptr [rbx + 152]
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L10d4d0:
	mov rdi, qword ptr [r13 + r14 + 32]
	cmp rdi, qword ptr [rbx + 1904]
	je .L10d470
	test rax, rax
	jne .L10d475
	call r12
	mov rax, qword ptr [rbx + 152]
	jmp .L10d470
	nop
.L10d4f0:
	mov rdi, qword ptr [r13 + r14 + 2088]
	call r12
	cmp qword ptr [rbx + 152], 0
	jne .L10d475
	mov rax, qword ptr [r13 + r14 + 2096]
	lea rdi, [rax - 4]
	test rax, rax
	cmove rdi, rax
	call r12
	jmp .L10d475
.L10d524:
	cmp qword ptr [rbx + 152], 0
	jne .L10d569
	mov rdi, qword ptr [rbx + 208]
	call qword ptr [rip + free_ptr]
.L10d53b:
	cmp qword ptr [rbx + 152], 0
	jne .L10d569
	mov rdi, qword ptr [rbx + 352]
	call qword ptr [rip + free_ptr]
	cmp qword ptr [rbx + 152], 0
	jne .L10d569
	mov rdi, qword ptr [rbx + 496]
	call qword ptr [rip + free_ptr]
.L10d569:
	cmp qword ptr [rbx + 512], 0
	je .L10d5d6
	mov eax, dword ptr [rbx + 504]
	test eax, eax
	jle .L10d5bf
	mov r15, qword ptr [rip + free_ptr]
	xor r14d, r14d
	xor r12d, r12d
	jmp .L10d59f
	.byte 0x0f,0x1f,0x40,0x00
.L10d590:
	inc r12
	movsxd rcx, eax
	add r14, 48
	cmp r12, rcx
	jge .L10d5bf
.L10d59f:
	cmp qword ptr [rbx + 152], 0
	jne .L10d590
	mov rax, qword ptr [rbx + 512]
	mov rdi, qword ptr [rax + r14]
	call r15
	mov eax, dword ptr [rbx + 504]
	jmp .L10d590
.L10d5bf:
	cmp qword ptr [rbx + 152], 0
	jne .L10d5d6
	mov rdi, qword ptr [rbx + 512]
	call qword ptr [rip + free_ptr]
.L10d5d6:
	cmp dword ptr [rbx + 4], 0
	jle .L10d646
	mov r15, qword ptr [rip + free_ptr]
	xor r14d, r14d
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L10d5f0:
	cmp qword ptr [rbx + 152], 0
	jne .L10d630
	mov rdi, qword ptr [rbx + 8*r14 + 920]
	call r15
	cmp qword ptr [rbx + 152], 0
	jne .L10d630
	mov rdi, qword ptr [rbx + 8*r14 + 1176]
	call r15
	cmp qword ptr [rbx + 152], 0
	jne .L10d630
	mov rdi, qword ptr [rbx + 8*r14 + 1312]
	call r15
	nop
.L10d630:
	movsxd rcx, dword ptr [rbx + 4]
	lea rax, [r14 + 1]
	cmp rax, rcx
	jge .L10d646
	cmp r14, 15
	mov r14, rax
	jb .L10d5f0
.L10d646:
	cmp qword ptr [rbx + 152], 0
	jne .L10d805
	mov rdi, qword ptr [rbx + 1472]
	call qword ptr [rip + free_ptr]
	cmp qword ptr [rbx + 152], 0
	jne .L10d805
	mov rdi, qword ptr [rbx + 1488]
	call qword ptr [rip + free_ptr]
	cmp qword ptr [rbx + 152], 0
	jne .L10d805
	mov rdi, qword ptr [rbx + 1504]
	call qword ptr [rip + free_ptr]
	cmp qword ptr [rbx + 152], 0
	jne .L10d805
	mov rdi, qword ptr [rbx + 1520]
	call qword ptr [rip + free_ptr]
	cmp qword ptr [rbx + 152], 0
	jne .L10d805
	mov rdi, qword ptr [rbx + 1536]
	call qword ptr [rip + free_ptr]
	cmp qword ptr [rbx + 152], 0
	jne .L10d805
	mov rdi, qword ptr [rbx + 1480]
	call qword ptr [rip + free_ptr]
	cmp qword ptr [rbx + 152], 0
	jne .L10d805
	mov rdi, qword ptr [rbx + 1496]
	call qword ptr [rip + free_ptr]
	cmp qword ptr [rbx + 152], 0
	jne .L10d805
	mov rdi, qword ptr [rbx + 1512]
	call qword ptr [rip + free_ptr]
	cmp qword ptr [rbx + 152], 0
	jne .L10d805
	mov rdi, qword ptr [rbx + 1528]
	call qword ptr [rip + free_ptr]
	cmp qword ptr [rbx + 152], 0
	jne .L10d805
	mov rdi, qword ptr [rbx + 1544]
	call qword ptr [rip + free_ptr]
	cmp qword ptr [rbx + 152], 0
	jne .L10d805
	mov rdi, qword ptr [rbx + 1896]
	mov qword ptr [rbx + 1896], 0
	call qword ptr [rip + free_ptr]
	mov rdi, qword ptr [rbx + 1904]
	mov qword ptr [rbx + 1904], 0
	cmp qword ptr [rbx + 152], 0
	je .L10d7ae
	mov qword ptr [rbx + 1912], 0
	mov qword ptr [rbx + 1920], 0
	jmp .L10d805
.L10d7ae:
	call qword ptr [rip + free_ptr]
	mov rdi, qword ptr [rbx + 1912]
	mov qword ptr [rbx + 1912], 0
	cmp qword ptr [rbx + 152], 0
	je .L10d7dd
	mov qword ptr [rbx + 1920], 0
	jmp .L10d805
.L10d7dd:
	call qword ptr [rip + free_ptr]
	cmp qword ptr [rbx + 152], 0
	mov rdi, qword ptr [rbx + 1920]
	mov qword ptr [rbx + 1920], 0
	jne .L10d805
	call qword ptr [rip + free_ptr]
.L10d805:
	cmp dword ptr [rbx + 60], 0
	je .L10d823
	mov rdi, qword ptr [rbx + 48]
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp qword ptr [rip + fclose_ptr]
.L10d823:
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
	.size vorbis_deinit, . - vorbis_deinit
.endif

// Searches the Ogg pages for the frame holding a sample.
.ifndef FROM_C_stb_vorbis_seek_frame
	.section .text.stb_vorbis_seek_frame,"ax",@progbits
	.globl stb_vorbis_seek_frame
	.type stb_vorbis_seek_frame,@function
stb_vorbis_seek_frame:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 152
	mov r14, rsi
	mov rbx, rdi
	.byte 0x67,0xe8,0x20,0x12,0x00,0x00
	test rax, rax
	je .L10d970
	mov r13d, 11
	cmp r14, rax
	jg .L10e386
	mov eax, dword ptr [rbx + 196]
	sub eax, dword ptr [rbx + 192]
	mov rcx, r14
	xor r12d, r12d
	lea r15, [rbp - 64]
	sar eax, 2
	cdqe
	sub rcx, rax
	cmovge r12, rcx
	mov rcx, qword ptr [rbx + 120]
	mov qword ptr [rbp - 48], rcx
	vmovupd xmm0, xmmword ptr [rbx + 104]
	vmovapd xmmword ptr [rbp - 64], xmm0
	jmp .L10d8d5
	.byte 0x66,0x90
.L10d8b0:
	mov rax, qword ptr [rbx + 80]
	mov qword ptr [rbx + 64], rax
	mov dword ptr [rbx + 176], 1
.L10d8c2:
	mov rdi, rbx
	mov rsi, r15
	call get_seek_page_info
	test eax, eax
	je .L10e378
.L10d8d5:
	mov rax, qword ptr [rbp - 48]
	cmp rax, -1
	jne .L10d97b
	mov rsi, qword ptr [rbp - 56]
	mov dword ptr [rbx + 176], 0
	cmp qword ptr [rbx + 64], 0
	je .L10d910
	mov eax, dword ptr [rbx + 88]
	cmp rsi, rax
	jge .L10d8b0
	add rsi, qword ptr [rbx + 72]
	mov qword ptr [rbx + 64], rsi
	jmp .L10d8c2
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L10d910:
	movabs rax, 4611686018427387904
	cmp rsi, rax
	jbe .L10d932
	mov dword ptr [rbx + 176], 1
	mov rsi, -1
	jmp .L10d938
.L10d932:
	mov eax, dword ptr [rbx + 56]
	add rsi, rax
.L10d938:
	mov rax, qword ptr [rip + fseek_ptr]
	mov rdi, qword ptr [rbx + 48]
	xor edx, edx
	call rax
	test eax, eax
	je .L10d8c2
	mov dword ptr [rbx + 176], 1
	mov edx, 2
	mov rdi, qword ptr [rbx + 48]
	mov esi, dword ptr [rbx + 56]
	call qword ptr [rip + fseek_ptr]
	jmp .L10d8c2
.L10d970:
	mov r13d, 7
	jmp .L10e386
.L10d97b:
	mov rcx, qword ptr [rbx + 144]
	cmp rcx, -1
	je .L10e481
	cmp r12, rax
	jle .L10da01
	vmovapd xmm0, xmmword ptr [rbp - 64]
	mov qword ptr [rbp - 160], rcx
	mov rax, qword ptr [rbx + 136]
	mov r15, qword ptr [rbx + 128]
	mov rcx, qword ptr [rbp - 48]
	mov rdx, qword ptr [rbp - 56]
	mov qword ptr [rbp - 152], rax
	mov qword ptr [rbp - 96], rcx
	vmovapd xmmword ptr [rbp - 112], xmm0
	cmp rdx, r15
	jne .L10dcb6
.L10d9cc:
	mov r15, qword ptr [rbp - 64]
	mov dword ptr [rbx + 176], 0
	cmp qword ptr [rbx + 64], 0
	je .L10e103
	mov eax, dword ptr [rbx + 88]
	cmp r15, rax
	jge .L10e134
	mov rax, qword ptr [rbx + 72]
	add rax, r15
	mov qword ptr [rbx + 64], rax
	jmp .L10e17a
.L10da01:
	mov rdi, rbx
	call stb_vorbis_seek_start
	test eax, eax
	je .L10e38d
	mov rax, qword ptr [rbx + 1440]
	mov r13d, 37
	cmp rax, r14
	jg .L10e386
.L10da27:
	cmp dword ptr [rbx + 1448], 0
	je .L10e4a3
	cmp rax, r14
	jg .L10e4c5
	jge .L10e0ed
	mov eax, dword ptr [rbx + 196]
	lea r12, [rbp - 124]
	lea r15d, [rax + 2*rax]
	sub r15d, dword ptr [rbx + 192]
	sar r15d, 2
	jmp .L10da83
.L10da5e:
	mov qword ptr [rbx + 1456], 0
	mov dword ptr [rbx + 1464], 1
.L10da73:
	mov rax, qword ptr [rbx + 1440]
	cmp rax, r14
	jge .L10e0ed
.L10da83:
	mov rdi, rbx
	lea rsi, [rbp - 132]
	lea rdx, [rbp - 184]
	lea rcx, [rbp - 128]
	lea r8, [rbp - 180]
	mov r9, r12
	call vorbis_decode_initial
	test eax, eax
	je .L10e125
	mov ecx, dword ptr [rbx + 520]
	test ecx, ecx
	jle .L10dae0
	lea eax, [rcx - 1]
	cmp ecx, 16384
	ja .L10dc12
	cmp ecx, 16
	ja .L10dc38
	mov eax, eax
	lea rcx, [rip + vorbis_data_ab8dd0]
	movsx eax, byte ptr [rax + rcx]
	jmp .L10dae2
.L10dae0:
	xor eax, eax
.L10dae2:
	movsxd rcx, dword ptr [rbp - 124]
	lea rsi, [rbx + 524]
	xor edx, edx
	cwde
	lea rcx, [rcx + 2*rcx]
	cmp byte ptr [rsi + 2*rcx], 0
	setne dl
	lea ecx, [rax + 2*rdx + 8]
	lea eax, [rax + 2*rdx + 15]
	test cx, cx
	cmovns eax, ecx
	movsx ecx, ax
	shr eax, 3
	sar ecx, 3
	add byte ptr [rbx + 1828], al
	sub dword ptr [rbx + 1852], ecx
	neg ecx
	mov rax, qword ptr [rbx + 64]
	movsxd r13, ecx
	test rax, rax
	je .L10db45
	add rax, r13
	mov qword ptr [rbx + 64], rax
	cmp rax, qword ptr [rbx + 80]
	jb .L10db61
	mov dword ptr [rbx + 176], 1
	jmp .L10db61
.L10db45:
	mov rdi, qword ptr [rbx + 48]
	call qword ptr [rip + ftell_ptr]
	mov rdi, qword ptr [rbx + 48]
	add r13, rax
	xor edx, edx
	mov rsi, r13
	call qword ptr [rip + fseek_ptr]
.L10db61:
	mov eax, dword ptr [rbx + 1832]
	cmp eax, -1
	jne .L10db72
	mov eax, dword ptr [rbx + 1568]
.L10db72:
	dec eax
	mov dword ptr [rbx + 1832], eax
	mov dword ptr [rbx + 1848], 0
	movsxd rax, dword ptr [rbp - 128]
	movsxd rcx, dword ptr [rbp - 132]
	sub rax, rcx
	add rax, qword ptr [rbx + 1440]
	cmp rax, r14
	jg .L10e0f9
	lea rcx, [rax + r15]
	cmp rcx, r14
	jle .L10dbdd
	mov rdi, rbx
	lea rsi, [rbp - 64]
	lea rdx, [rbp - 80]
	lea rcx, [rbp - 112]
	call vorbis_decode_packet_rest
	test eax, eax
	je .L10da5e
	mov esi, dword ptr [rbp - 64]
	mov edx, dword ptr [rbp - 80]
	mov ecx, dword ptr [rbp - 112]
	mov rdi, rbx
	call vorbis_finish_frame
	jmp .L10da5e
.L10dbdd:
	mov rdi, rbx
	mov qword ptr [rbx + 1440], rax
	mov dword ptr [rbx + 1304], 0
	call maybe_start_packet
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L10dc00:
	mov rdi, rbx
	call get8_packet_raw
	cmp eax, -1
	jne .L10dc00
	jmp .L10da73
.L10dc12:
	cmp ecx, 16777216
	ja .L10dc56
	cmp ecx, 524288
	ja .L10dc74
	shr eax, 15
	lea rcx, [rip + vorbis_data_ab8dd0]
	movsx eax, byte ptr [rax + rcx]
	add eax, 15
	jmp .L10dae2
.L10dc38:
	cmp ecx, 512
	ja .L10dc8a
	shr eax, 5
	lea rcx, [rip + vorbis_data_ab8dd0]
	movsx eax, byte ptr [rax + rcx]
	add eax, 5
	jmp .L10dae2
.L10dc56:
	cmp ecx, 536870912
	ja .L10dca0
	shr eax, 25
	lea rcx, [rip + vorbis_data_ab8dd0]
	movsx eax, byte ptr [rax + rcx]
	add eax, 25
	jmp .L10dae2
.L10dc74:
	shr eax, 20
	lea rcx, [rip + vorbis_data_ab8dd0]
	movsx eax, byte ptr [rax + rcx]
	add eax, 20
	jmp .L10dae2
.L10dc8a:
	shr eax, 10
	lea rcx, [rip + vorbis_data_ab8dd0]
	movsx eax, byte ptr [rax + rcx]
	add eax, 10
	jmp .L10dae2
.L10dca0:
	shr eax, 30
	lea rcx, [rip + vorbis_data_ab8dd0]
	movsx eax, byte ptr [rax + rcx]
	add eax, 30
	jmp .L10dae2
.L10dcb6:
	vcvtsi2sd xmm0, xmm15, r12
	xor esi, esi
	vxorpd xmm4, xmm4, xmm4
	vmovsd qword ptr [rbp - 176], xmm0
	vxorpd xmm0, xmm0, xmm0
	vmovsd qword ptr [rbp - 144], xmm0
.L10dcd5:
	mov rax, qword ptr [rip + fseek_ptr]
	mov r13, r15
	sub r13, rdx
	jle .L10e380
	mov qword ptr [rbp - 168], rdx
	mov qword ptr [rbp - 72], rsi
	cmp r13, 65536
	jg .L10dd32
	mov dword ptr [rbx + 176], 0
	vmovsd qword ptr [rbp - 120], xmm4
	cmp qword ptr [rbx + 64], 0
	je .L10ddda
	mov eax, dword ptr [rbx + 88]
	cmp rdx, rax
	jge .L10de03
	mov rax, qword ptr [rbx + 72]
	add rax, rdx
	mov qword ptr [rbx + 64], rax
	jmp .L10dfbc
.L10dd32:
	cmp esi, 1
	ja .L10dd99
	test esi, esi
	je .L10de1a
	vcvtsi2sd xmm0, xmm15, qword ptr [rbp - 96]
	vmovsd xmm1, qword ptr [rbp - 176]
	vmovsd xmm2, qword ptr [rip + vorbis_long_aee9d8]
	vxorpd xmm3, xmm3, xmm3
	vsubsd xmm0, xmm1, xmm0
	vmulsd xmm0, xmm0, qword ptr [rbp - 144]
	vcmplesd xmm1, xmm3, xmm0
	vmaxsd xmm2, xmm2, xmm0
	vblendvpd xmm0, xmm0, xmm2, xmm1
	vmovsd xmm2, qword ptr [rip + vorbis_long_aeead0]
	vcmpltsd xmm1, xmm0, xmm3
	vminsd xmm2, xmm2, xmm0
	vblendvpd xmm0, xmm0, xmm2, xmm1
	.byte 0xc4,0xe2,0xf9,0xb9,0x25,0x84,0x07,0x9e,0x00
	jmp .L10de58
.L10dd99:
	mov rax, r13
	mov dword ptr [rbx + 176], 0
	vmovsd qword ptr [rbp - 120], xmm4
	shr rax
	cmp qword ptr [rbx + 64], 0
	lea rsi, [rdx + rax - 32768]
	je .L10debc
	mov eax, dword ptr [rbx + 88]
	cmp rsi, rax
	jge .L10dea5
	add rsi, qword ptr [rbx + 72]
	mov qword ptr [rbx + 64], rsi
	jmp .L10df7f
.L10ddda:
	movabs rcx, 4611686018427387904
	cmp rdx, rcx
	jbe .L10dede
	mov dword ptr [rbx + 176], 1
	mov rsi, -1
	jmp .L10dee4
.L10de03:
	mov rax, qword ptr [rbx + 80]
	mov qword ptr [rbx + 64], rax
	mov dword ptr [rbx + 176], 1
	jmp .L10dfbc
.L10de1a:
	mov rax, qword ptr [rbp - 64]
	mov rcx, qword ptr [rbp - 152]
	sub rcx, rax
	vcvtsi2sd xmm0, xmm15, rcx
	vcvtsi2sd xmm1, xmm15, qword ptr [rbp - 160]
	vdivsd xmm1, xmm0, xmm1
	vcvtsi2sd xmm0, xmm15, rax
	mov rax, r12
	sub rax, qword ptr [rbp - 48]
	vcvtsi2sd xmm4, xmm15, rax
	vmovsd qword ptr [rbp - 144], xmm1
	vfmadd213sd xmm4, xmm1, xmm0
.L10de58:
	vcvtsi2sd xmm0, xmm15, rdx
	lea rax, [r15 - 65536]
	mov dword ptr [rbx + 176], 0
	cmp qword ptr [rbx + 64], 0
	vmaxsd xmm0, xmm0, xmm4
	vcvtsi2sd xmm1, xmm15, rax
	vminsd xmm0, xmm1, xmm0
	vcvttsd2si rax, xmm0
	vmovsd qword ptr [rbp - 120], xmm0
	je .L10df15
	mov ecx, dword ptr [rbx + 88]
	cmp rax, rcx
	jge .L10dea5
	add rax, qword ptr [rbx + 72]
	mov qword ptr [rbx + 64], rax
	jmp .L10df7f
.L10dea5:
	mov rax, qword ptr [rbx + 80]
	mov qword ptr [rbx + 64], rax
	mov dword ptr [rbx + 176], 1
	jmp .L10df7f
.L10debc:
	movabs rax, 4611686018427387904
	cmp rsi, rax
	jbe .L10df37
	mov dword ptr [rbx + 176], 1
	mov rsi, -1
	jmp .L10df3d
.L10dede:
	mov esi, dword ptr [rbx + 56]
	add rsi, rdx
.L10dee4:
	mov rdi, qword ptr [rbx + 48]
	xor edx, edx
	call rax
	test eax, eax
	je .L10dfbc
	mov dword ptr [rbx + 176], 1
	mov edx, 2
	mov rdi, qword ptr [rbx + 48]
	mov esi, dword ptr [rbx + 56]
	call qword ptr [rip + fseek_ptr]
	jmp .L10dfbc
.L10df15:
	movabs rcx, 4611686018427387904
	cmp rax, rcx
	jbe .L10df4a
	mov dword ptr [rbx + 176], 1
	mov rsi, -1
	jmp .L10df50
.L10df37:
	mov eax, dword ptr [rbx + 56]
	add rsi, rax
.L10df3d:
	mov rax, qword ptr [rip + fseek_ptr]
	mov rdi, qword ptr [rbx + 48]
	jmp .L10df5b
.L10df4a:
	mov esi, dword ptr [rbx + 56]
	add rsi, rax
.L10df50:
	mov rdi, qword ptr [rbx + 48]
	mov rax, qword ptr [rip + fseek_ptr]
.L10df5b:
	xor edx, edx
	call rax
	test eax, eax
	je .L10df7f
	mov dword ptr [rbx + 176], 1
	mov edx, 2
	mov rdi, qword ptr [rbx + 48]
	mov esi, dword ptr [rbx + 56]
	call qword ptr [rip + fseek_ptr]
.L10df7f:
	mov rdi, rbx
	xor esi, esi
	xor edx, edx
	call vorbis_find_page_check_eof
	test eax, eax
	jne .L10dfbc
	jmp .L10e378
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L10dfa0:
	mov rax, qword ptr [rbx + 80]
	mov qword ptr [rbx + 64], rax
	mov dword ptr [rbx + 176], 1
.L10dfb2:
	cmp qword ptr [rbp - 112], r15
	jge .L10e45f
.L10dfbc:
	mov rdi, rbx
	lea rsi, [rbp - 112]
	call get_seek_page_info
	test eax, eax
	je .L10e378
	mov rax, qword ptr [rbp - 96]
	cmp rax, -1
	jne .L10e070
	mov rsi, qword ptr [rbp - 104]
	mov dword ptr [rbx + 176], 0
	cmp qword ptr [rbx + 64], 0
	je .L10e010
	mov eax, dword ptr [rbx + 88]
	cmp rsi, rax
	jge .L10dfa0
	add rsi, qword ptr [rbx + 72]
	mov qword ptr [rbx + 64], rsi
	jmp .L10dfb2
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L10e010:
	movabs rax, 4611686018427387904
	cmp rsi, rax
	jbe .L10e032
	mov dword ptr [rbx + 176], 1
	mov rsi, -1
	jmp .L10e038
.L10e032:
	mov eax, dword ptr [rbx + 56]
	add rsi, rax
.L10e038:
	mov rax, qword ptr [rip + fseek_ptr]
	mov rdi, qword ptr [rbx + 48]
	xor edx, edx
	call rax
	test eax, eax
	je .L10dfb2
	mov dword ptr [rbx + 176], 1
	mov edx, 2
	mov rdi, qword ptr [rbx + 48]
	mov esi, dword ptr [rbx + 56]
	call qword ptr [rip + fseek_ptr]
	jmp .L10dfb2
.L10e070:
	vmovsd xmm4, qword ptr [rbp - 120]
	mov rcx, qword ptr [rbp - 112]
	cmp rcx, r15
	jne .L10e0a0
	mov rsi, qword ptr [rbp - 72]
	mov rdx, qword ptr [rbp - 168]
	cmp esi, 1
	ja .L10d9cc
	cmp r13, 65537
	jge .L10e0dd
	jmp .L10d9cc
.L10e0a0:
	mov rsi, qword ptr [rbp - 72]
	cmp r12, rax
	jge .L10e0c7
	mov rdx, qword ptr [rbp - 104]
	mov r15, rcx
	mov qword ptr [rbp - 160], rax
	mov qword ptr [rbp - 152], rdx
	mov rdx, qword ptr [rbp - 168]
	jmp .L10e0dd
.L10e0c7:
	vmovapd xmm0, xmmword ptr [rbp - 112]
	mov rax, qword ptr [rbp - 96]
	mov qword ptr [rbp - 48], rax
	vmovapd xmmword ptr [rbp - 64], xmm0
	mov rdx, qword ptr [rbp - 56]
.L10e0dd:
	inc esi
	cmp rdx, r15
	jne .L10dcd5
	jmp .L10d9cc
.L10e0ed:
	cmp rax, r14
	jne .L10e125
	mov qword ptr [rbx + 1456], r14
.L10e0f9:
	mov eax, 1
	jmp .L10e38f
.L10e103:
	movabs rax, 4611686018427387904
	cmp r15, rax
	jbe .L10e148
	mov dword ptr [rbx + 176], 1
	mov rsi, -1
	jmp .L10e14e
.L10e125:
	mov dword ptr [rbx + 180], 37
	jmp .L10e38d
.L10e134:
	mov rax, qword ptr [rbx + 80]
	mov qword ptr [rbx + 64], rax
	mov dword ptr [rbx + 176], 1
	jmp .L10e17a
.L10e148:
	mov esi, dword ptr [rbx + 56]
	add rsi, r15
.L10e14e:
	mov rdi, qword ptr [rbx + 48]
	xor edx, edx
	call qword ptr [rip + fseek_ptr]
	test eax, eax
	je .L10e17a
	mov dword ptr [rbx + 176], 1
	mov edx, 2
	mov rdi, qword ptr [rbx + 48]
	mov esi, dword ptr [rbx + 56]
	call qword ptr [rip + fseek_ptr]
.L10e17a:
	mov rdi, rbx
	call start_page
	mov r13d, 37
	test eax, eax
	je .L10e386
	mov eax, dword ptr [rbx + 1856]
	test eax, eax
	js .L10e4e7
	test eax, eax
	jle .L10e1c6
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L10e1b0:
	mov ecx, eax
	cmp byte ptr [rbx + rcx + 1571], -1
	jne .L10e3a1
	dec eax
	jg .L10e1b0
	xor eax, eax
.L10e1c6:
	test byte ptr [rbx + 1827], 1
	je .L10e3a1
	cmp r15, 65535
	jle .L10e1ef
	mov esi, dword ptr [rbx + 96]
	lea rax, [r15 - 65536]
	cmp rax, rsi
	cmova rsi, rax
	jmp .L10e1f2
.L10e1ef:
	mov esi, dword ptr [rbx + 96]
.L10e1f2:
	mov dword ptr [rbx + 176], 0
	cmp qword ptr [rbx + 64], 0
	je .L10e218
	mov eax, dword ptr [rbx + 88]
	cmp rsi, rax
	jae .L10e24d
	add rsi, qword ptr [rbx + 72]
	mov qword ptr [rbx + 64], rsi
	jmp .L10e298
.L10e218:
	movabs rax, 4611686018427387904
	cmp rsi, rax
	jbe .L10e23a
	mov dword ptr [rbx + 176], 1
	mov rsi, -1
	jmp .L10e240
.L10e23a:
	mov eax, dword ptr [rbx + 56]
	add rsi, rax
.L10e240:
	mov rax, qword ptr [rip + fseek_ptr]
	mov rdi, qword ptr [rbx + 48]
	jmp .L10e261
.L10e24d:
	mov rax, qword ptr [rbx + 80]
	mov qword ptr [rbx + 64], rax
	mov dword ptr [rbx + 176], 1
	jmp .L10e298
.L10e261:
	xor edx, edx
	call rax
	test eax, eax
	je .L10e298
	mov dword ptr [rbx + 176], 1
	mov edx, 2
	mov rdi, qword ptr [rbx + 48]
	mov esi, dword ptr [rbx + 56]
	call qword ptr [rip + fseek_ptr]
	jmp .L10e298
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L10e290:
	add r12, qword ptr [rbx + 72]
	mov qword ptr [rbx + 64], r12
.L10e298:
	mov rdi, rbx
	lea rsi, [rbp - 80]
	xor edx, edx
	call vorbis_find_page_check_eof
	test eax, eax
	je .L10e378
	mov r12, qword ptr [rbp - 80]
	mov rax, qword ptr [rbx + 64]
	cmp r12, r15
	jl .L10e2dd
	test rax, rax
	je .L10e2c5
	sub eax, dword ptr [rbx + 72]
	jmp .L10e2d2
.L10e2c5:
	mov rdi, qword ptr [rbx + 48]
	call qword ptr [rip + ftell_ptr]
	sub eax, dword ptr [rbx + 56]
.L10e2d2:
	mov eax, eax
	cmp r15, rax
	jg .L10e334
	mov rax, qword ptr [rbx + 64]
.L10e2dd:
	mov dword ptr [rbx + 176], 0
	test rax, rax
	je .L10e2f9
	mov eax, dword ptr [rbx + 88]
	cmp r12, rax
	jl .L10e290
	jmp .L10e24d
.L10e2f9:
	movabs rax, 4611686018427387904
	cmp r12, rax
	jbe .L10e31b
	mov dword ptr [rbx + 176], 1
	mov r12, -1
	jmp .L10e321
.L10e31b:
	mov eax, dword ptr [rbx + 56]
	add r12, rax
.L10e321:
	mov rax, qword ptr [rip + fseek_ptr]
	mov rdi, qword ptr [rbx + 48]
	mov rsi, r12
	jmp .L10e261
.L10e334:
	mov r12, qword ptr [rbx + 64]
	test r12, r12
	je .L10e343
	sub r12d, dword ptr [rbx + 72]
	jmp .L10e354
.L10e343:
	mov rdi, qword ptr [rbx + 48]
	call qword ptr [rip + ftell_ptr]
	mov r12, rax
	sub r12d, dword ptr [rbx + 56]
.L10e354:
	mov rdi, rbx
	call start_page
	test eax, eax
	je .L10e378
	mov eax, dword ptr [rbx + 1568]
	mov r15d, r12d
	dec eax
	test eax, eax
	jg .L10e1b0
	jmp .L10e1c6
.L10e378:
	mov rdi, rbx
	call stb_vorbis_seek_start
.L10e380:
	mov r13d, 37
.L10e386:
	mov dword ptr [rbx + 180], r13d
.L10e38d:
	xor eax, eax
.L10e38f:
	add rsp, 152
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L10e3a1:
	mov dword ptr [rbx + 1448], 0
	mov dword ptr [rbx + 1836], 0
	mov qword ptr [rbx + 1848], 0
	mov byte ptr [rbx + 1828], 0
	mov dword ptr [rbx + 1304], 0
	mov qword ptr [rbp - 72], r14
	mov dword ptr [rbx + 1832], eax
	test eax, eax
	jle .L10e436
	mov r12d, eax
	xor r14d, r14d
	jmp .L10e40b
.L10e3e7:
	mov rdi, qword ptr [rbx + 48]
	call qword ptr [rip + ftell_ptr]
	mov rdi, qword ptr [rbx + 48]
	add r15, rax
	xor edx, edx
	mov rsi, r15
	call qword ptr [rip + fseek_ptr]
.L10e403:
	inc r14
	cmp r12, r14
	je .L10e436
.L10e40b:
	movzx r15d, byte ptr [rbx + r14 + 1572]
	mov rax, qword ptr [rbx + 64]
	test rax, rax
	je .L10e3e7
	add rax, r15
	mov qword ptr [rbx + 64], rax
	cmp rax, qword ptr [rbx + 80]
	jb .L10e403
	mov dword ptr [rbx + 176], 1
	jmp .L10e403
.L10e436:
	mov rdi, rbx
	call vorbis_pump_first_frame
	mov r14, qword ptr [rbp - 72]
	test eax, eax
	je .L10e38d
	mov rax, qword ptr [rbx + 1440]
	cmp rax, r14
	jg .L10e386
	jmp .L10da27
.L10e45f:
	lea rdi, [rip + aSeekToSampleCo]
	lea rsi, [rip + aToolsAirplayRx_1]
	lea rcx, [rip + aMidPageStartRi]
	mov edx, 4913
	.byte 0x67,0xe8,0x71,0x50,0xf6,0xff
	ud2
.L10e481:
	lea rdi, [rip + aSeekToSampleCo]
	lea rsi, [rip + aToolsAirplayRx_1]
	lea rcx, [rip + aRightLastDecod]
	mov edx, 4855
	.byte 0x67,0xe8,0x4f,0x50,0xf6,0xff
	ud2
.L10e4a3:
	lea rdi, [rip + aStbVorbisSeekF]
	lea rsi, [rip + aToolsAirplayRx_1]
	lea rcx, [rip + aFCurrentLocVal]
	mov edx, 5023
	.byte 0x67,0xe8,0x2d,0x50,0xf6,0xff
	ud2
.L10e4c5:
	lea rdi, [rip + aStbVorbisSeekF]
	lea rsi, [rip + aToolsAirplayRx_1]
	lea rcx, [rip + aFCurrentLocSam]
	mov edx, 5024
	.byte 0x67,0xe8,0x0b,0x50,0xf6,0xff
	ud2
.L10e4e7:
	lea rdi, [rip + aSeekToSampleCo]
	lea rsi, [rip + aToolsAirplayRx_1]
	lea rcx, [rip + aEndPos0]
	mov edx, 4936
	.byte 0x67,0xe8,0xe9,0x4f,0xf6,0xff
	ud2
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size stb_vorbis_seek_frame, . - stb_vorbis_seek_frame
.endif

// Decodes and discards the first frame and resets the position.
.ifndef FROM_C_vorbis_pump_first_frame
	.section .text.vorbis_pump_first_frame,"ax",@progbits
	.globl vorbis_pump_first_frame
	.type vorbis_pump_first_frame,@function
vorbis_pump_first_frame:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 16
	lea rsi, [rbp - 28]
	lea rdx, [rbp - 20]
	lea rcx, [rbp - 24]
	mov rbx, rdi
	call vorbis_decode_packet_rest
	test eax, eax
	je .L10e54a
	mov esi, dword ptr [rbp - 28]
	mov edx, dword ptr [rbp - 20]
	mov ecx, dword ptr [rbp - 24]
	mov rdi, rbx
	mov r14d, eax
	call vorbis_finish_frame
	mov eax, r14d
.L10e54a:
	mov qword ptr [rbx + 1456], 0
	mov dword ptr [rbx + 1464], 1
	add rsp, 16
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
	.size vorbis_pump_first_frame, . - vorbis_pump_first_frame
.endif

// Starts the next Vorbis packet if needed.
.ifndef FROM_C_maybe_start_packet
	.section .text.maybe_start_packet,"ax",@progbits
	.globl maybe_start_packet
	.type maybe_start_packet,@function
maybe_start_packet:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	cmp dword ptr [rdi + 1832], -1
	mov rbx, rdi
	je .L10e5c5
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L10e590:
	cmp dword ptr [rbx + 1832], -1
	jne .L10e5e1
	mov rdi, rbx
	call start_page
	mov ecx, eax
	xor eax, eax
	test ecx, ecx
	je .L10e70d
	test byte ptr [rbx + 1827], 1
	je .L10e590
	mov dword ptr [rbx + 180], 32
	jmp .L10e70d
.L10e5c5:
	mov rax, qword ptr [rbx + 64]
	test rax, rax
	je .L10e607
	cmp rax, qword ptr [rbx + 80]
	jae .L10e61a
	lea rcx, [rax + 1]
	mov qword ptr [rbx + 64], rcx
	movzx ecx, byte ptr [rax]
	jmp .L10e626
.L10e5e1:
	mov eax, 1
	mov dword ptr [rbx + 1836], 0
	mov qword ptr [rbx + 1848], 0
	mov byte ptr [rbx + 1828], 0
	jmp .L10e70d
.L10e607:
	mov rdi, qword ptr [rbx + 48]
	call qword ptr [rip + fgetc_ptr]
	cmp eax, -1
	je .L10e61a
	mov ecx, eax
	jmp .L10e626
.L10e61a:
	mov dword ptr [rbx + 176], 1
	xor ecx, ecx
.L10e626:
	xor eax, eax
	cmp dword ptr [rbx + 176], 0
	jne .L10e70d
	cmp cl, 79
	jne .L10e703
	mov rcx, qword ptr [rbx + 64]
	test rcx, rcx
	je .L10e65e
	cmp rcx, qword ptr [rbx + 80]
	jae .L10e6f9
	lea rdx, [rcx + 1]
	mov qword ptr [rbx + 64], rdx
	movzx ecx, byte ptr [rcx]
	jmp .L10e675
.L10e65e:
	mov rdi, qword ptr [rbx + 48]
	call qword ptr [rip + fgetc_ptr]
	mov ecx, eax
	xor eax, eax
	cmp ecx, -1
	je .L10e6f9
.L10e675:
	cmp cl, 103
	jne .L10e703
	mov rcx, qword ptr [rbx + 64]
	test rcx, rcx
	je .L10e69a
	cmp rcx, qword ptr [rbx + 80]
	jae .L10e6f9
	lea rdx, [rcx + 1]
	mov qword ptr [rbx + 64], rdx
	movzx ecx, byte ptr [rcx]
	jmp .L10e6ad
.L10e69a:
	mov rdi, qword ptr [rbx + 48]
	call qword ptr [rip + fgetc_ptr]
	mov ecx, eax
	xor eax, eax
	cmp ecx, -1
	je .L10e6f9
.L10e6ad:
	cmp cl, 103
	jne .L10e703
	mov rdi, rbx
	call get8
	cmp al, 83
	jne .L10e714
	mov rdi, rbx
	call start_page_no_capturepattern
	test eax, eax
	je .L10e71e
	test byte ptr [rbx + 1827], 1
	mov eax, 0
	je .L10e590
	mov dword ptr [rbx + 1836], 0
	mov byte ptr [rbx + 1828], 0
	mov dword ptr [rbx + 180], 32
	jmp .L10e70d
.L10e6f9:
	mov dword ptr [rbx + 176], 1
.L10e703:
	mov dword ptr [rbx + 180], 30
.L10e70d:
	add rsp, 8
	pop rbx
	pop rbp
	ret
.L10e714:
	mov dword ptr [rbx + 180], 30
.L10e71e:
	xor eax, eax
	jmp .L10e70d
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size maybe_start_packet, . - maybe_start_packet
.endif

// Seeks to an exact sample.
.ifndef FROM_C_stb_vorbis_seek
	.section .text.stb_vorbis_seek,"ax",@progbits
	.globl stb_vorbis_seek
	.type stb_vorbis_seek,@function
stb_vorbis_seek:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 16
	mov r14, rsi
	mov rbx, rdi
	.byte 0x67,0xe8,0xf5,0xf0,0xff,0xff
	test eax, eax
	je .L10e7a5
	mov r12, qword ptr [rbx + 1440]
	cmp r14, r12
	je .L10e875
	lea rsi, [rbp - 44]
	lea rdx, [rbp - 36]
	lea rcx, [rbp - 40]
	mov rdi, rbx
	call vorbis_decode_packet_rest
	test eax, eax
	je .L10e7b6
	mov r15d, dword ptr [rbp - 36]
	mov esi, dword ptr [rbp - 44]
	mov ecx, dword ptr [rbp - 40]
	mov rdi, rbx
	mov edx, r15d
	call vorbis_finish_frame
	movsxd rcx, dword ptr [rbx + 4]
	test rcx, rcx
	jle .L10e84b
	movsxd rdx, r15d
	cmp ecx, 4
	jae .L10e7cb
	xor esi, esi
	jmp .L10e821
.L10e7a5:
	mov dword ptr [rbx + 1464], 0
	xor eax, eax
	jmp .L10e88b
.L10e7b6:
	mov qword ptr [rbx + 1884], 0
	xor eax, eax
	xor r15d, r15d
	jmp .L10e85b
.L10e7cb:
	vmovq xmm0, rdx
	mov edi, 7426
	mov esi, ecx
	xor r8d, r8d
	bextr edi, ecx, edi
	and esi, 2147483644
	shl rdi, 5
	vpbroadcastq ymm0, xmm0
	vpsllq ymm0, ymm0, 2
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L10e800:
	vpaddq ymm1, ymm0, ymmword ptr [rbx + r8 + 920]
	vmovdqu ymmword ptr [rbx + r8 + 1048], ymm1
	add r8, 32
	cmp rdi, r8
	jne .L10e800
	cmp esi, ecx
	je .L10e84b
.L10e821:
	shl rdx, 2
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L10e830:
	mov rdi, qword ptr [rbx + 8*rsi + 920]
	add rdi, rdx
	mov qword ptr [rbx + 8*rsi + 1048], rdi
	inc rsi
	cmp rcx, rsi
	jne .L10e830
.L10e84b:
	add eax, r15d
	mov dword ptr [rbx + 1884], r15d
	mov dword ptr [rbx + 1888], eax
.L10e85b:
	cmp r14, r12
	jle .L10e89b
	mov ecx, r14d
	sub ecx, r12d
	add r15d, ecx
	cmp r15d, eax
	jg .L10e8c0
	mov dword ptr [rbx + 1884], r15d
.L10e875:
	mov eax, 1
	mov dword ptr [rbx + 1464], 1
	mov qword ptr [rbx + 1456], r14
.L10e88b:
	add rsp, 16
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
.L10e89b:
	lea rdi, [rip + aStbVorbisSeek6]
	lea rsi, [rip + aToolsAirplayRx_1]
	lea rcx, [rip + aSampleNumberFr]
	mov edx, 5069
	vzeroupper
	.byte 0x67,0xe8,0x32,0x4c,0xf6,0xff
	ud2
.L10e8c0:
	lea rdi, [rip + aStbVorbisSeek6]
	lea rsi, [rip + aToolsAirplayRx_1]
	lea rcx, [rip + aFChannelBuffer]
	mov edx, 5070
	vzeroupper
	.byte 0x67,0xe8,0x0d,0x4c,0xf6,0xff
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
	.size stb_vorbis_seek, . - stb_vorbis_seek
.endif

// Rewinds to the first audio packet.
.ifndef FROM_C_stb_vorbis_seek_start
	.section .text.stb_vorbis_seek_start,"ax",@progbits
	.globl stb_vorbis_seek_start
	.type stb_vorbis_seek_start,@function
stb_vorbis_seek_start:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 16
	mov eax, dword ptr [rdi + 96]
	mov dword ptr [rdi + 176], 0
	mov rbx, rdi
	cmp qword ptr [rdi + 64], 0
	je .L10e921
	cmp eax, dword ptr [rbx + 88]
	jae .L10e955
	add rax, qword ptr [rbx + 72]
	mov qword ptr [rbx + 64], rax
	jmp .L10e967
.L10e921:
	mov esi, dword ptr [rbx + 56]
	mov rdi, qword ptr [rbx + 48]
	xor edx, edx
	add rsi, rax
	call qword ptr [rip + fseek_ptr]
	test eax, eax
	je .L10e967
	mov dword ptr [rbx + 176], 1
	mov edx, 2
	mov rdi, qword ptr [rbx + 48]
	mov esi, dword ptr [rbx + 56]
	call qword ptr [rip + fseek_ptr]
	jmp .L10e967
.L10e955:
	mov rax, qword ptr [rbx + 80]
	mov qword ptr [rbx + 64], rax
	mov dword ptr [rbx + 176], 1
.L10e967:
	lea rsi, [rbp - 28]
	lea rdx, [rbp - 20]
	lea rcx, [rbp - 24]
	mov rdi, rbx
	mov dword ptr [rbx + 1304], 0
	mov byte ptr [rbx + 1829], 1
	mov dword ptr [rbx + 1832], 4294967295
	call vorbis_decode_packet_rest
	test eax, eax
	je .L10e9b1
	mov esi, dword ptr [rbp - 28]
	mov edx, dword ptr [rbp - 20]
	mov ecx, dword ptr [rbp - 24]
	mov rdi, rbx
	mov r14d, eax
	call vorbis_finish_frame
	mov eax, r14d
.L10e9b1:
	mov qword ptr [rbx + 1456], 0
	mov dword ptr [rbx + 1464], 1
	add rsp, 16
	pop rbx
	pop r14
	pop rbp
	ret
	int3
	.size stb_vorbis_seek_start, . - stb_vorbis_seek_start
.endif

// Moves the read position of the Vorbis input.
.ifndef FROM_C_set_file_offset
	.section .text.set_file_offset,"ax",@progbits
	.globl set_file_offset
	.type set_file_offset,@function
set_file_offset:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov dword ptr [rdi + 176], 0
	cmp qword ptr [rdi + 64], 0
	je .L10e9f9
	mov eax, dword ptr [rdi + 88]
	cmp rsi, rax
	jge .L10ea1b
	add rsi, qword ptr [rdi + 72]
	mov qword ptr [rdi + 64], rsi
	jmp .L10ea6a
.L10e9f9:
	movabs rax, 4611686018427387905
	cmp rsi, rax
	jb .L10ea2f
	mov dword ptr [rdi + 176], 1
	mov rsi, -1
	jmp .L10ea35
.L10ea1b:
	mov rax, qword ptr [rdi + 80]
	mov qword ptr [rdi + 64], rax
	mov dword ptr [rdi + 176], 1
	jmp .L10ea6a
.L10ea2f:
	mov eax, dword ptr [rdi + 56]
	add rsi, rax
.L10ea35:
	mov rbx, rdi
	mov rdi, qword ptr [rdi + 48]
	xor edx, edx
	call qword ptr [rip + fseek_ptr]
	test eax, eax
	je .L10ea6a
	mov dword ptr [rbx + 176], 1
	mov edx, 2
	mov rdi, qword ptr [rbx + 48]
	mov esi, dword ptr [rbx + 56]
	add rsp, 8
	pop rbx
	pop rbp
	jmp qword ptr [rip + fseek_ptr]
.L10ea6a:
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
	int3
	int3
	int3
	.size set_file_offset, . - set_file_offset
.endif

// Finds the last page and returns the total sample count.
.ifndef FROM_C_stb_vorbis_stream_length_in_samples
	.section .text.stb_vorbis_stream_length_in_samples,"ax",@progbits
	.globl stb_vorbis_stream_length_in_samples
	.type stb_vorbis_stream_length_in_samples,@function
stb_vorbis_stream_length_in_samples:
	mov rcx, qword ptr [rdi + 912]
	test rcx, rcx
	jne inside_10ee6e
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	mov r14, qword ptr [rdi + 64]
	mov rbx, rdi
	test r14, r14
	je .L10eab3
	sub r14d, dword ptr [rbx + 72]
	jmp .L10eac4
.L10eab3:
	mov rdi, qword ptr [rbx + 48]
	call qword ptr [rip + ftell_ptr]
	mov r14, rax
	sub r14d, dword ptr [rbx + 56]
.L10eac4:
	mov eax, dword ptr [rbx + 88]
	cmp eax, 65535
	jbe .L10eade
	mov ecx, dword ptr [rbx + 96]
	lea edx, [rax - 65536]
	cmp edx, ecx
	cmova ecx, edx
	jmp .L10eae1
.L10eade:
	mov ecx, dword ptr [rbx + 96]
.L10eae1:
	mov dword ptr [rbx + 176], 0
	mov ecx, ecx
	cmp qword ptr [rbx + 64], 0
	je .L10eb02
	cmp ecx, eax
	jae .L10eb36
	add rcx, qword ptr [rbx + 72]
	mov qword ptr [rbx + 64], rcx
	jmp .L10eb48
.L10eb02:
	mov esi, dword ptr [rbx + 56]
	mov rdi, qword ptr [rbx + 48]
	xor edx, edx
	add rsi, rcx
	call qword ptr [rip + fseek_ptr]
	test eax, eax
	je .L10eb48
	mov dword ptr [rbx + 176], 1
	mov edx, 2
	mov rdi, qword ptr [rbx + 48]
	mov esi, dword ptr [rbx + 56]
	call qword ptr [rip + fseek_ptr]
	jmp .L10eb48
.L10eb36:
	mov rax, qword ptr [rbx + 80]
	mov qword ptr [rbx + 64], rax
	mov dword ptr [rbx + 176], 1
.L10eb48:
	lea rsi, [rbp - 56]
	lea rdx, [rbp - 48]
	mov rdi, rbx
	call vorbis_find_page_check_eof
	test eax, eax
	je inside_10edda
	mov r15, qword ptr [rbx + 64]
	test r15, r15
	je .L10eb7a
	sub r15d, dword ptr [rbx + 72]
	cmp qword ptr [rbp - 48], 0
	jne .L10ec91
	jmp .L10eb96
.L10eb7a:
	mov rdi, qword ptr [rbx + 48]
	call qword ptr [rip + ftell_ptr]
	mov r15, rax
	sub r15d, dword ptr [rbx + 56]
	cmp qword ptr [rbp - 48], 0
	jne .L10ec91
.L10eb96:
	lea r12, [rbp - 56]
	lea r13, [rbp - 48]
	jmp .L10ebaf
.L10eba0:
	sub r15d, dword ptr [rbx + 72]
	cmp qword ptr [rbp - 48], 0
	jne .L10ec91
.L10ebaf:
	mov rsi, qword ptr [rbp - 56]
	mov dword ptr [rbx + 176], 0
	cmp qword ptr [rbx + 64], 0
	je .L10ebe0
	mov eax, dword ptr [rbx + 88]
	cmp rsi, rax
	jge .L10ec10
	add rsi, qword ptr [rbx + 72]
	mov qword ptr [rbx + 64], rsi
	.byte 0xe9,0x7d,0x00,0x00,0x00
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L10ebe0:
	movabs rax, 4611686018427387905
	cmp rsi, rax
	jb .L10ec24
	mov dword ptr [rbx + 176], 1
	mov rsi, -1
	jmp .L10ec2a
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L10ec10:
	mov rax, qword ptr [rbx + 80]
	mov qword ptr [rbx + 64], rax
	mov dword ptr [rbx + 176], 1
	jmp .L10ec56
.L10ec24:
	mov eax, dword ptr [rbx + 56]
	add rsi, rax
.L10ec2a:
	mov rdi, qword ptr [rbx + 48]
	xor edx, edx
	call qword ptr [rip + fseek_ptr]
	test eax, eax
	je .L10ec56
	mov dword ptr [rbx + 176], 1
	mov edx, 2
	mov rdi, qword ptr [rbx + 48]
	mov esi, dword ptr [rbx + 56]
	call qword ptr [rip + fseek_ptr]
.L10ec56:
	mov rdi, rbx
	mov rsi, r12
	mov rdx, r13
	call vorbis_find_page_check_eof
	test eax, eax
	je .L10ec91
	mov r15, qword ptr [rbx + 64]
	test r15, r15
	jne .L10eba0
	mov rdi, qword ptr [rbx + 48]
	call qword ptr [rip + ftell_ptr]
	mov r15, rax
	sub r15d, dword ptr [rbx + 56]
	cmp qword ptr [rbp - 48], 0
	je .L10ebaf
.L10ec91:
	mov dword ptr [rbx + 176], 0
	mov r15d, r15d
	cmp qword ptr [rbx + 64], 0
	je .L10ecb8
	cmp r15d, dword ptr [rbx + 88]
	.byte 0x73,0x45
	mov rax, qword ptr [rbx + 72]
	add rax, r15
	mov qword ptr [rbx + 64], rax
	.byte 0xeb,0x4a
.L10ecb8:
	mov esi, dword ptr [rbx + 56]
	mov rdi, qword ptr [rbx + 48]
	xor edx, edx
	add rsi, r15
	call qword ptr [rip + fseek_ptr]
	test eax, eax
	je .L10ecea
	mov dword ptr [rbx + 176], 1
	mov edx, 2
	mov rdi, qword ptr [rbx + 48]
	mov esi, dword ptr [rbx + 56]
	call qword ptr [rip + fseek_ptr]
.L10ecea:
	mov rax, qword ptr [rbx + 64]
	.byte 0xeb,0x12
	.size stb_vorbis_stream_length_in_samples, . - stb_vorbis_stream_length_in_samples
.endif

// Unsure: split off tail of the length search that reads the last page header.
.ifndef FROM_C_stb_vorbis_stream_length_tail
	.section .text.stb_vorbis_stream_length_tail,"ax",@progbits
	.globl stb_vorbis_stream_length_tail
	.type stb_vorbis_stream_length_tail,@function
stb_vorbis_stream_length_tail:
	mov rax, qword ptr [rbx + 80]
	mov qword ptr [rbx + 64], rax
	mov dword ptr [rbx + 176], 1
	.globl inside_10ed02
inside_10ed02:
	mov qword ptr [rbp - 64], r15
	test rax, rax
	je .L10ed1b
	add rax, 6
	cmp rax, qword ptr [rbx + 80]
	ja .L10ed39
	mov qword ptr [rbx + 64], rax
	jmp .L10ed43
.L10ed1b:
	mov rcx, qword ptr [rbx + 48]
	lea rdi, [rbp - 70]
	mov esi, 6
	mov edx, 1
	call qword ptr [rip + fread_ptr]
	cmp rax, 1
	je .L10ed43
.L10ed39:
	mov dword ptr [rbx + 176], 1
.L10ed43:
	mov r15, qword ptr [rip + fgetc_ptr]
	mov r13, -8
	xor r12d, r12d
	jmp .L10ed81
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L10ed60:
	mov dword ptr [rbx + 176], 1
	xor eax, eax
.L10ed6c:
	add r13, 8
	movzx eax, al
	shlx rax, rax, r13
	add r12, rax
	cmp r13, 56
	jae .L10edae
.L10ed81:
	mov rax, qword ptr [rbx + 64]
	test rax, rax
	je .L10eda0
	cmp rax, qword ptr [rbx + 80]
	jae .L10ed60
	lea rcx, [rax + 1]
	mov qword ptr [rbx + 64], rcx
	movzx eax, byte ptr [rax]
	jmp .L10ed6c
	nop dword ptr [rax]
.L10eda0:
	mov rdi, qword ptr [rbx + 48]
	call r15
	cmp eax, -1
	jne .L10ed6c
	jmp .L10ed60
.L10edae:
	cmp r12, -1
	je .L10edda
	mov rax, qword ptr [rbp - 64]
	mov qword ptr [rbx + 912], r12
	mov qword ptr [rbx + 128], rax
	mov rax, qword ptr [rbp - 56]
	mov qword ptr [rbx + 136], rax
	mov qword ptr [rbx + 144], r12
	jmp .L10edef
	.globl inside_10edda
inside_10edda:
.L10edda:
	mov dword ptr [rbx + 180], 36
	mov qword ptr [rbx + 912], -1
.L10edef:
	mov dword ptr [rbx + 176], 0
	mov eax, r14d
	cmp qword ptr [rbx + 64], 0
	je .L10ee13
	cmp r14d, dword ptr [rbx + 88]
	jae .L10ee47
	add rax, qword ptr [rbx + 72]
	mov qword ptr [rbx + 64], rax
	jmp .L10ee59
.L10ee13:
	mov esi, dword ptr [rbx + 56]
	mov rdi, qword ptr [rbx + 48]
	xor edx, edx
	add rsi, rax
	call qword ptr [rip + fseek_ptr]
	test eax, eax
	je .L10ee59
	mov dword ptr [rbx + 176], 1
	mov edx, 2
	mov rdi, qword ptr [rbx + 48]
	mov esi, dword ptr [rbx + 56]
	call qword ptr [rip + fseek_ptr]
	jmp .L10ee59
.L10ee47:
	mov rax, qword ptr [rbx + 80]
	mov qword ptr [rbx + 64], rax
	mov dword ptr [rbx + 176], 1
.L10ee59:
	mov rcx, qword ptr [rbx + 912]
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	.globl inside_10ee6e
inside_10ee6e:
	xor eax, eax
	cmp rcx, -1
	cmovne rax, rcx
	ret
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size stb_vorbis_stream_length_tail, . - stb_vorbis_stream_length_tail
.endif

// Unsure: split off part of the page search that returns zero at end of input.
.ifndef FROM_C_vorbis_find_page_check_eof
	.section .text.vorbis_find_page_check_eof,"ax",@progbits
	.globl vorbis_find_page_check_eof
	.type vorbis_find_page_check_eof,@function
vorbis_find_page_check_eof:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 72
	cmp dword ptr [rdi + 176], 0
	je .L10eeaf
	.globl inside_10ee9a
inside_10ee9a:
	xor r13d, r13d
	.globl inside_10ee9d
inside_10ee9d:
	mov eax, r13d
	add rsp, 72
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L10eeaf:
	mov r14, qword ptr [rip + fgetc_ptr]
	mov r15, rdx
	mov rbx, rdi
	mov qword ptr [rbp - 56], rsi
	.byte 0xeb,0x21
	.globl inside_10eec2
inside_10eec2:
	mov rax, qword ptr [rbx + 80]
	mov qword ptr [rbx + 64], rax
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
	.size vorbis_find_page_check_eof, . - vorbis_find_page_check_eof
.endif

// Unsure: split off part of the page search that flags end of input.
.ifndef FROM_C_vorbis_find_page_set_eof
	.section .text.vorbis_find_page_set_eof,"ax",@progbits
	.globl vorbis_find_page_set_eof
	.type vorbis_find_page_set_eof,@function
vorbis_find_page_set_eof:
	mov dword ptr [rbx + 176], 1
	.globl inside_10eeda
inside_10eeda:
	cmp dword ptr [rbx + 176], 0
	.byte 0x75,0xb7
	.globl inside_10eee3
inside_10eee3:
	mov rax, qword ptr [rbx + 64]
	test rax, rax
	.byte 0x74,0x14
	cmp rax, qword ptr [rbx + 80]
	.size vorbis_find_page_set_eof, . - vorbis_find_page_set_eof
.endif

// Searches for the next Ogg page capture pattern.
.ifndef FROM_C_vorbis_find_page
	.section .text.vorbis_find_page,"ax",@progbits
	.globl vorbis_find_page
	.type vorbis_find_page,@function
vorbis_find_page:
	.byte 0x73,0xde
	lea rcx, [rax + 1]
	mov qword ptr [rbx + 64], rcx
	movzx eax, byte ptr [rax]
	jmp .L10ef0c
	nop
	.globl inside_10ef00
inside_10ef00:
	mov rdi, qword ptr [rbx + 48]
	call r14
	cmp eax, -1
	.byte 0x74,0xc4
.L10ef0c:
	cmp al, 79
	.byte 0x75,0xca
	mov r12, qword ptr [rbx + 64]
	test r12, r12
	je .L10ef1f
	sub r12d, dword ptr [rbx + 72]
	jmp .L10ef30
.L10ef1f:
	mov rdi, qword ptr [rbx + 48]
	call qword ptr [rip + ftell_ptr]
	mov r12, rax
	sub r12d, dword ptr [rbx + 56]
.L10ef30:
	xor r13d, r13d
	lea eax, [r12 - 25]
	cmp eax, dword ptr [rbx + 88]
	ja inside_10ee9d
	mov rax, qword ptr [rbx + 64]
	test rax, rax
	je .L10ef61
	cmp rax, qword ptr [rbx + 80]
	jae .L10f27a
	lea rcx, [rax + 1]
	mov qword ptr [rbx + 64], rcx
	movzx eax, byte ptr [rax]
	jmp .L10ef71
.L10ef61:
	mov rdi, qword ptr [rbx + 48]
	call r14
	cmp eax, -1
	je .L10f27a
.L10ef71:
	cmp al, 103
	jne .L10f070
	mov rax, qword ptr [rbx + 64]
	test rax, rax
	je .L10ef99
	cmp rax, qword ptr [rbx + 80]
	jae .L10f27a
	lea rcx, [rax + 1]
	mov qword ptr [rbx + 64], rcx
	movzx eax, byte ptr [rax]
	jmp .L10efa9
.L10ef99:
	mov rdi, qword ptr [rbx + 48]
	call r14
	cmp eax, -1
	je .L10f27a
.L10efa9:
	cmp al, 103
	jne .L10f070
	mov rax, qword ptr [rbx + 64]
	test rax, rax
	je .L10efd1
	cmp rax, qword ptr [rbx + 80]
	jae .L10f27a
	lea rcx, [rax + 1]
	mov qword ptr [rbx + 64], rcx
	movzx eax, byte ptr [rax]
	jmp .L10efe1
.L10efd1:
	mov rdi, qword ptr [rbx + 48]
	call r14
	cmp eax, -1
	je .L10f27a
.L10efe1:
	cmp al, 83
	jne .L10f070
	cmp dword ptr [rbx + 176], 0
	jne inside_10ee9d
	mov r14d, 4
	mov dword ptr [rbp - 96], 1399285583
	jmp .L10f02e
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L10f010:
	mov dword ptr [rbx + 176], 1
	xor eax, eax
.L10f01c:
	mov byte ptr [rbp + r14 - 96], al
	inc r14
	cmp r14, 27
	je .L10f0e3
.L10f02e:
	mov rax, qword ptr [rbx + 64]
	test rax, rax
	je .L10f050
	cmp rax, qword ptr [rbx + 80]
	jae .L10f010
	lea rcx, [rax + 1]
	mov qword ptr [rbx + 64], rcx
	movzx eax, byte ptr [rax]
	jmp .L10f01c
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L10f050:
	mov rdi, qword ptr [rbx + 48]
	call qword ptr [rip + fgetc_ptr]
	cmp eax, -1
	jne .L10f01c
	jmp .L10f010
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L10f070:
	cmp dword ptr [rbx + 176], 0
	jne inside_10ee9d
.L10f07d:
	mov dword ptr [rbx + 176], 0
	mov eax, r12d
	cmp qword ptr [rbx + 64], 0
	je .L10f0a8
	cmp r12d, dword ptr [rbx + 88]
	jae inside_10eec2
	add rax, qword ptr [rbx + 72]
	mov qword ptr [rbx + 64], rax
	jmp inside_10eeda
.L10f0a8:
	mov esi, dword ptr [rbx + 56]
	mov rdi, qword ptr [rbx + 48]
	xor edx, edx
	add rsi, rax
	call qword ptr [rip + fseek_ptr]
	test eax, eax
	je inside_10eeda
	mov dword ptr [rbx + 176], 1
	mov edx, 2
	mov rdi, qword ptr [rbx + 48]
	mov esi, dword ptr [rbx + 56]
	call qword ptr [rip + fseek_ptr]
	jmp inside_10eeda
.L10f0e3:
	cmp dword ptr [rbx + 176], 0
	jne inside_10ee9a
	cmp byte ptr [rbp - 92], 0
	mov r14, qword ptr [rip + fgetc_ptr]
	jne .L10f07d
	mov eax, dword ptr [rbp - 74]
	xor r13d, r13d
	lea rdi, [rip + vorbis_crc_table]
	mov dword ptr [rbp - 74], 0
	mov dword ptr [rbp - 44], eax
	xor eax, eax
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L10f120:
	movzx ecx, byte ptr [rbp + rax - 96]
	mov edx, r13d
	shr r13d, 24
	inc rax
	mov esi, r13d
	shl edx, 8
	mov r13d, edx
	xor esi, ecx
	xor r13d, dword ptr [rdi + 4*rsi]
	cmp rax, 27
	jne .L10f120
	movzx r14d, byte ptr [rbp - 70]
	mov qword ptr [rbp - 104], r15
	test r14d, r14d
	je .L10f24e
	xor ecx, ecx
	jmp .L10f195
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L10f160:
	mov dword ptr [rbx + 176], 1
	xor eax, eax
.L10f16c:
	mov ecx, r13d
	shr r13d, 24
	movzx eax, al
	mov edx, r13d
	shl ecx, 8
	mov r13d, ecx
	xor edx, eax
	lea rcx, [rip + vorbis_crc_table]
	xor r13d, dword ptr [rcx + 4*rdx]
	lea ecx, [r15 + rax]
	dec r14d
	je .L10f1d1
.L10f195:
	mov rax, qword ptr [rbx + 64]
	mov r15d, ecx
	test rax, rax
	je .L10f1c0
	cmp rax, qword ptr [rbx + 80]
	jae .L10f160
	lea rcx, [rax + 1]
	mov qword ptr [rbx + 64], rcx
	movzx eax, byte ptr [rax]
	jmp .L10f16c
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L10f1c0:
	mov rdi, qword ptr [rbx + 48]
	call qword ptr [rip + fgetc_ptr]
	cmp eax, -1
	jne .L10f16c
	jmp .L10f160
.L10f1d1:
	mov r14, qword ptr [rip + fgetc_ptr]
	test ecx, ecx
	je .L10f255
	cmp dword ptr [rbx + 176], 0
	jne inside_10ee9a
	add r15d, eax
	jmp .L10f21f
	.byte 0x66,0x90
.L10f1f0:
	mov dword ptr [rbx + 176], 1
	xor eax, eax
.L10f1fc:
	mov ecx, r13d
	movzx eax, al
	shr r13d, 24
	lea rdx, [rip + vorbis_crc_table]
	xor r13d, eax
	shl ecx, 8
	xor ecx, dword ptr [rdx + 4*r13]
	dec r15d
	mov r13d, ecx
	je .L10f258
.L10f21f:
	mov rax, qword ptr [rbx + 64]
	test rax, rax
	je .L10f240
	cmp rax, qword ptr [rbx + 80]
	jae .L10f1f0
	lea rcx, [rax + 1]
	mov qword ptr [rbx + 64], rcx
	movzx eax, byte ptr [rax]
	jmp .L10f1fc
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L10f240:
	mov rdi, qword ptr [rbx + 48]
	call r14
	cmp eax, -1
	jne .L10f1fc
	jmp .L10f1f0
.L10f24e:
	mov r14, qword ptr [rip + fgetc_ptr]
.L10f255:
	mov ecx, r13d
.L10f258:
	mov r15, qword ptr [rbp - 104]
	cmp ecx, dword ptr [rbp - 44]
	jne .L10f07d
	cmp qword ptr [rbp - 56], 0
	je .L10f29f
	mov rax, qword ptr [rbx + 64]
	test rax, rax
	je .L10f289
	sub eax, dword ptr [rbx + 72]
	jmp .L10f296
.L10f27a:
	mov dword ptr [rbx + 176], 1
	jmp inside_10ee9d
.L10f289:
	mov rdi, qword ptr [rbx + 48]
	call qword ptr [rip + ftell_ptr]
	sub eax, dword ptr [rbx + 56]
.L10f296:
	mov rcx, qword ptr [rbp - 56]
	mov eax, eax
	mov qword ptr [rcx], rax
.L10f29f:
	test r15, r15
	je .L10f2b5
	movzx eax, byte ptr [rbp - 91]
	mov ecx, 258
	bextr eax, eax, ecx
	mov qword ptr [r15], rax
.L10f2b5:
	dec r12d
	mov rdi, rbx
	mov rsi, r12
	call set_file_offset
	mov r13d, 1
	jmp inside_10ee9d
	int3
	int3
	.size vorbis_find_page, . - vorbis_find_page
.endif

// Reads a number of bytes from memory or file.
.ifndef FROM_C_vorbis_getn
	.section .text.vorbis_getn,"ax",@progbits
	.globl vorbis_getn
	.type vorbis_getn,@function
vorbis_getn:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov rax, qword ptr [rdi + 64]
	mov rbx, rdi
	mov r14d, edx
	test rax, rax
	je .L10f30a
	lea rcx, [rax + r14]
	cmp rcx, qword ptr [rbx + 80]
	ja .L10f32d
	mov rdi, rsi
	mov rsi, rax
	mov rdx, r14
	call qword ptr [rip + memcpy_ptr]
	add qword ptr [rbx + 64], r14
	mov eax, 1
	jmp .L10f339
.L10f30a:
	mov rcx, qword ptr [rbx + 48]
	mov rdi, rsi
	mov edx, 1
	mov rsi, r14
	call qword ptr [rip + fread_ptr]
	mov rcx, rax
	mov eax, 1
	cmp rcx, 1
	je .L10f339
.L10f32d:
	xor eax, eax
	mov dword ptr [rbx + 176], 1
.L10f339:
	pop rbx
	pop r14
	pop rbp
	ret
	int3
	int3
	.size vorbis_getn, . - vorbis_getn
.endif

// Decodes the rest of a Vorbis audio packet.
.ifndef FROM_C_vorbis_decode_packet_rest
	.section .text.vorbis_decode_packet_rest,"ax",@progbits
	.globl vorbis_decode_packet_rest
	.type vorbis_decode_packet_rest,@function
vorbis_decode_packet_rest:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 2616
	mov r15, rdx
	mov qword ptr [rbp - 168], rsi
	lea rdx, [rbp - 220]
	lea r8, [rbp - 184]
	lea r9, [rbp - 188]
	mov rbx, rcx
	mov r14, rdi
	mov rsi, r15
	call vorbis_decode_initial
	test eax, eax
	je .L110345
	movsxd rax, dword ptr [rbp - 188]
	mov qword ptr [rbp - 200], r15
	lea rcx, [rax + 2*rax]
	mov eax, dword ptr [r15]
	mov r15d, dword ptr [rbx]
	mov qword ptr [rbp - 208], rcx
	mov dword ptr [rbp - 180], eax
	mov eax, dword ptr [rbp - 184]
	mov dword ptr [rbp - 44], r15d
	mov dword ptr [rbp - 100], eax
	movzx eax, byte ptr [r14 + 2*rcx + 524]
	mov eax, dword ptr [r14 + 4*rax + 184]
	mov dword ptr [rbp - 124], eax
	movzx eax, byte ptr [r14 + 2*rcx + 525]
	lea rax, [rax + 2*rax]
	shl eax, 4
	add rax, qword ptr [r14 + 512]
	mov qword ptr [rbp - 88], rax
	mov eax, dword ptr [r14 + 4]
	test eax, eax
	jle .L1101df
	xor edx, edx
	jmp .L10f42f
.L10f3fa:
	mov dword ptr [r14 + 1848], 4294967295
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L10f410:
	mov rdx, qword ptr [rbp - 80]
	mov dword ptr [rbp + 4*rdx - 2656], 1
.L10f41f:
	movsxd rax, dword ptr [r14 + 4]
	inc rdx
	cmp rdx, rax
	jge .L1101df
.L10f42f:
	mov rdi, qword ptr [rbp - 88]
	mov rsi, rdx
	lea rcx, [rsi + 2*rsi]
	mov qword ptr [rbp - 80], rsi
	mov rax, qword ptr [rdi]
	movzx eax, byte ptr [rax + rcx + 2]
	mov dword ptr [rbp + 4*rsi - 2656], 0
	movzx eax, byte ptr [rdi + rax + 11]
	cmp word ptr [r14 + 2*rax + 220], 0
	je .L110a25
	imul rax, rax, 1596
	mov rcx, qword ptr [r14 + 352]
	mov qword ptr [rbp - 136], rax
	lea r13, [rcx + rax]
	mov eax, dword ptr [r14 + 1848]
	mov qword ptr [rbp - 152], rcx
	test eax, eax
	js .L10f410
	je .L10f4a0
	mov ecx, dword ptr [r14 + 1844]
	jmp .L10f4ea
.L10f4a0:
	mov dword ptr [r14 + 1844], 0
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L10f4b0:
	mov rdi, r14
	call get8_packet_raw
	cmp eax, -1
	je .L10f3fa
	mov edx, dword ptr [r14 + 1848]
	shlx ecx, eax, edx
	add ecx, dword ptr [r14 + 1844]
	lea eax, [rdx + 8]
	mov dword ptr [r14 + 1844], ecx
	mov dword ptr [r14 + 1848], eax
	cmp edx, -7
	jl .L10f4b0
.L10f4ea:
	mov edx, ecx
	dec eax
	shr edx
	mov dword ptr [r14 + 1844], edx
	mov dword ptr [r14 + 1848], eax
	test cl, 1
	je .L10f410
	movzx eax, byte ptr [r13 + 1588]
	lea rcx, [rip + vorbis_data_ab5dc0]
	mov r12d, dword ptr [rcx + 4*rax - 4]
	mov rax, qword ptr [rbp - 80]
	mov r15, qword ptr [r14 + 8*rax + 1312]
	mov qword ptr [rbp - 112], r12
	mov qword ptr [rbp - 64], r15
	test r12d, r12d
	js .L10f56a
	cmp r12d, 16383
	ja .L10f582
	cmp r12d, 16
	jae .L10f5fb
	lea rax, [rip + vorbis_data_ab8dd0]
	mov rdi, r14
	movsx ebx, byte ptr [r12 + rax]
	lea esi, [rbx - 1]
	call get_bits
	mov rsi, rbx
	mov word ptr [r15], ax
	jmp .L10f6aa
.L10f56a:
	mov rdi, r14
	mov esi, 4294967295
	call get_bits
	mov word ptr [r15], ax
	xor esi, esi
	jmp .L10f6aa
.L10f582:
	xor eax, eax
	cmp r12d, 524288
	lea rdx, [rip + vorbis_data_ab8dd0]
	mov rdi, r14
	setae al
	xor ecx, ecx
	cmp r12d, 536870912
	setae cl
	cmp r12d, 16777216
	lea eax, [rax + 4*rax + 15]
	lea ecx, [rcx + 4*rcx + 25]
	cmovb ecx, eax
	shrx rax, r12, rcx
	movsx eax, byte ptr [rax + rdx]
	lea esi, [rcx + rax - 1]
	call get_bits
	mov rcx, qword ptr [rbp - 64]
	mov rdx, qword ptr [rbp - 112]
	mov word ptr [rcx], ax
	mov eax, edx
	cmp edx, 16777216
	jae .L10f637
	cmp edx, 524287
	ja .L10f652
	shr eax, 15
	lea rcx, [rip + vorbis_data_ab8dd0]
	movsx esi, byte ptr [rax + rcx]
	add esi, 15
	jmp .L10f6a6
.L10f5fb:
	mov eax, r12d
	cmp r12d, 512
	jae .L10f665
	shr eax, 5
	lea rbx, [rip + vorbis_data_ab8dd0]
	mov rdi, r14
	movsx esi, byte ptr [rax + rbx]
	add esi, 4
	call get_bits
	mov r15, qword ptr [rbp - 64]
	mov word ptr [r15], ax
	mov eax, r12d
	shr eax, 5
	movsx esi, byte ptr [rax + rbx]
	add esi, 5
	jmp .L10f6aa
.L10f637:
	cmp edx, 536870911
	ja .L10f695
	shr eax, 25
	lea rcx, [rip + vorbis_data_ab8dd0]
	movsx esi, byte ptr [rax + rcx]
	add esi, 25
	jmp .L10f6a6
.L10f652:
	shr eax, 20
	lea rcx, [rip + vorbis_data_ab8dd0]
	movsx esi, byte ptr [rax + rcx]
	add esi, 20
	jmp .L10f6a6
.L10f665:
	shr eax, 10
	lea rbx, [rip + vorbis_data_ab8dd0]
	mov rdi, r14
	movsx esi, byte ptr [rax + rbx]
	add esi, 9
	call get_bits
	mov r15, qword ptr [rbp - 64]
	mov word ptr [r15], ax
	mov eax, r12d
	shr eax, 10
	movsx esi, byte ptr [rax + rbx]
	add esi, 10
	jmp .L10f6aa
.L10f695:
	shr eax, 30
	lea rcx, [rip + vorbis_data_ab8dd0]
	movsx esi, byte ptr [rax + rcx]
	add esi, 30
.L10f6a6:
	mov r15, qword ptr [rbp - 64]
.L10f6aa:
	mov rdi, r14
	dec esi
	call get_bits
	mov word ptr [r15 + 2], ax
	mov qword ptr [rbp - 120], r13
	cmp byte ptr [r13], 0
	je .L10f9f0
	lea rax, [r13 + 82]
	mov rdx, r15
	mov r12d, 2
	xor ebx, ebx
	mov qword ptr [rbp - 176], rax
	jmp .L10f70a
.L10f6e0:
	mov rax, qword ptr [rbp - 136]
	mov rcx, qword ptr [rbp - 152]
	lea r13, [rcx + rax]
.L10f6f2:
	mov rbx, qword ptr [rbp - 160]
	movzx eax, byte ptr [r13]
	inc rbx
	cmp rbx, rax
	jae .L10f9f0
.L10f70a:
	movzx ecx, byte ptr [r13 + rbx + 1]
	mov qword ptr [rbp - 160], rbx
	movzx eax, byte ptr [r13 + rcx + 33]
	movzx esi, byte ptr [r13 + rcx + 49]
	mov dword ptr [rbp - 56], eax
	mov dword ptr [rbp - 144], esi
	test esi, esi
	je .L10f830
	movzx eax, byte ptr [r13 + rcx + 65]
	mov qword ptr [rbp - 96], rcx
	imul r15, rax, 2120
	add r15, qword ptr [r14 + 208]
	mov eax, dword ptr [r14 + 1848]
	cmp eax, 9
	jg .L10f7d0
	test eax, eax
	jne .L10f770
	mov dword ptr [r14 + 1844], 0
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L10f770:
	cmp dword ptr [r14 + 1836], 0
	je .L10f784
	cmp byte ptr [r14 + 1828], 0
	je .L10f7d0
.L10f784:
	mov rdi, r14
	call get8_packet_raw
	cmp eax, -1
	je .L10f7d0
	vmovdqa xmm1, xmmword ptr [rip + vorbis_block_ab8b90]
	vmovq xmm0, qword ptr [r14 + 1844]
	mov ecx, dword ptr [r14 + 1848]
	shlx eax, eax, ecx
	vpinsrd xmm1, xmm1, eax, 0
	vpaddd xmm0, xmm0, xmm1
	vmovq qword ptr [r14 + 1844], xmm0
	cmp ecx, 17
	jl .L10f770
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L10f7d0:
	mov eax, dword ptr [r14 + 1844]
	mov ecx, eax
	and ecx, 1023
	movsx ebx, word ptr [r15 + 2*rcx + 48]
	test ebx, ebx
	js .L10f840
	mov rcx, qword ptr [r15 + 8]
	movsxd rdx, ebx
	movzx ecx, byte ptr [rcx + rdx]
	mov edx, 4294967295
	shrx eax, eax, ecx
	mov dword ptr [r14 + 1844], eax
	mov eax, dword ptr [r14 + 1848]
	sub eax, ecx
	mov ecx, 0
	test eax, eax
	cmovle eax, ecx
	cmovs ebx, edx
	mov dword ptr [r14 + 1848], eax
	jmp .L10f84d
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L10f830:
	xor ebx, ebx
	cmp dword ptr [rbp - 56], 0
	jne .L10f873
	jmp .L10f6f2
	nop dword ptr [rax]
.L10f840:
	mov rdi, r14
	mov rsi, r15
	call codebook_decode_scalar_raw
	mov ebx, eax
.L10f84d:
	cmp byte ptr [r15 + 27], 0
	mov rdx, qword ptr [rbp - 64]
	je .L10f865
	mov rax, qword ptr [r15 + 2104]
	movsxd rcx, ebx
	mov ebx, dword ptr [rax + 4*rcx]
.L10f865:
	mov rcx, qword ptr [rbp - 96]
	cmp dword ptr [rbp - 56], 0
	je .L10f6f2
.L10f873:
	mov esi, dword ptr [rbp - 144]
	shl ecx, 4
	add rcx, qword ptr [rbp - 176]
	mov eax, 4294967295
	movsxd r12, r12d
	xor r13d, r13d
	shlx eax, eax, esi
	not eax
	mov qword ptr [rbp - 96], rcx
	mov dword ptr [rbp - 68], eax
	jmp .L10f8c2
	.byte 0x66,0x90
.L10f8a0:
	xor eax, eax
.L10f8a2:
	mov esi, dword ptr [rbp - 144]
	mov word ptr [rdx + 2*r12], ax
	inc r12
	inc r13d
	sarx ebx, ebx, esi
	cmp r13d, dword ptr [rbp - 56]
	je .L10f6e0
.L10f8c2:
	mov eax, ebx
	and eax, dword ptr [rbp - 68]
	movsx rax, word ptr [rcx + 2*rax]
	test rax, rax
	js .L10f8a0
	imul r15, rax, 2120
	add r15, qword ptr [r14 + 208]
	mov eax, dword ptr [r14 + 1848]
	cmp eax, 9
	jg .L10f960
	test eax, eax
	jne .L10f900
	mov dword ptr [r14 + 1844], 0
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L10f900:
	cmp dword ptr [r14 + 1836], 0
	je .L10f914
	cmp byte ptr [r14 + 1828], 0
	je .L10f960
.L10f914:
	mov rdi, r14
	call get8_packet_raw
	cmp eax, -1
	je .L10f960
	vmovdqa xmm1, xmmword ptr [rip + vorbis_block_ab8b90]
	vmovq xmm0, qword ptr [r14 + 1844]
	mov ecx, dword ptr [r14 + 1848]
	shlx eax, eax, ecx
	vpinsrd xmm1, xmm1, eax, 0
	vpaddd xmm0, xmm0, xmm1
	vmovq qword ptr [r14 + 1844], xmm0
	cmp ecx, 17
	jl .L10f900
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L10f960:
	mov ecx, dword ptr [r14 + 1844]
	mov eax, ecx
	and eax, 1023
	movsx eax, word ptr [r15 + 2*rax + 48]
	test eax, eax
	js .L10f9c0
	mov rdx, qword ptr [r15 + 8]
	movsxd rsi, eax
	movzx edx, byte ptr [rdx + rsi]
	mov esi, 4294967295
	shrx ecx, ecx, edx
	mov dword ptr [r14 + 1844], ecx
	mov ecx, dword ptr [r14 + 1848]
	sub ecx, edx
	mov edx, 0
	test ecx, ecx
	cmovle ecx, edx
	cmovs eax, esi
	mov dword ptr [r14 + 1848], ecx
	jmp .L10f9cb
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L10f9c0:
	mov rdi, r14
	mov rsi, r15
	call codebook_decode_scalar_raw
.L10f9cb:
	cmp byte ptr [r15 + 27], 0
	mov rdx, qword ptr [rbp - 64]
	je .L10f9e2
	mov rcx, qword ptr [r15 + 2104]
	cdqe
	mov eax, dword ptr [rcx + 4*rax]
.L10f9e2:
	mov rcx, qword ptr [rbp - 96]
	jmp .L10f8a2
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L10f9f0:
	cmp dword ptr [r14 + 1848], -1
	je .L10fb78
	mov word ptr [rbp - 1376], 257
	mov r15d, dword ptr [rbp - 44]
	movsxd rax, dword ptr [r13 + 1592]
	mov qword ptr [rbp - 56], rax
	cmp rax, 3
	jl .L10fb58
	mov rax, qword ptr [rbp - 56]
	mov rcx, qword ptr [rbp - 152]
	xor r8d, r8d
	lea rsi, [rax - 2]
	mov rax, qword ptr [rbp - 136]
	lea rdi, [rcx + rax + 1093]
	jmp .L10fa77
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L10fa50:
	mov byte ptr [rbp + r8 - 1374], 0
.L10fa59:
	mov r15d, dword ptr [rbp - 44]
	mov r13, qword ptr [rbp - 120]
.L10fa61:
	mov rax, qword ptr [rbp - 64]
	mov word ptr [rax + 2*r8 + 4], dx
.L10fa6b:
	inc r8
	cmp rsi, r8
	je .L10fb58
.L10fa77:
	movzx r9d, byte ptr [rdi + 2*r8 - 1]
	movzx r10d, byte ptr [rdi + 2*r8]
	mov rcx, qword ptr [rbp - 64]
	movzx eax, word ptr [rdi + 2*r8 - 751]
	lea edx, [r9 + r9]
	lea ebx, [r10 + r10]
	movzx r15d, word ptr [r13 + rbx + 338]
	movsx r12d, word ptr [rcx + rdx]
	movsx ebx, word ptr [rcx + rbx]
	movzx r11d, word ptr [r13 + rdx + 338]
	mov edx, ebx
	mov r13d, r12d
	sub r15d, r11d
	sub edx, r12d
	sub r13d, ebx
	cmovl r13d, edx
	sub eax, r11d
	movzx edx, r13w
	imul eax, edx
	cdq
	idiv r15d
	mov edx, eax
	neg edx
	cmp ebx, r12d
	cmovns edx, eax
	movsx eax, word ptr [rcx + 2*r8 + 4]
	add edx, r12d
	test eax, eax
	je .L10fa50
	mov rcx, qword ptr [rbp - 112]
	mov ebx, edx
	mov byte ptr [rbp + r10 - 1376], 1
	mov byte ptr [rbp + r9 - 1376], 1
	mov byte ptr [rbp + r8 - 1374], 1
	mov r11d, ecx
	sub r11d, edx
	cmp r11d, edx
	cmovl ebx, r11d
	add ebx, ebx
	cmp ebx, eax
	jle .L10fb30
	test al, 1
	jne .L10fb4d
	shr eax
	add edx, eax
	jmp .L10fa59
	.byte 0x66,0x90
.L10fb30:
	mov r15d, dword ptr [rbp - 44]
	mov r13, qword ptr [rbp - 120]
	cmp r11d, edx
	jg .L10fa6b
	not eax
	add eax, dword ptr [rbp - 112]
	mov edx, eax
	jmp .L10fa61
.L10fb4d:
	inc eax
	shr eax
	sub edx, eax
	jmp .L10fa59
.L10fb58:
	mov rcx, qword ptr [rbp - 56]
	mov rdx, qword ptr [rbp - 80]
	mov r8, qword ptr [rbp - 64]
	test ecx, ecx
	jle .L10f41f
	cmp ecx, 8
	jae .L10fb81
	xor eax, eax
	jmp .L1101cc
.L10fb78:
	mov r15d, dword ptr [rbp - 44]
	jmp .L10f410
.L10fb81:
	cmp ecx, 64
	jae .L10fb8d
	xor eax, eax
	jmp .L1100c6
.L10fb8d:
	mov eax, ecx
	lea rdx, [r8 + 126]
	xor esi, esi
	and eax, 2147483584
	jmp .L10fbad
	.byte 0x0f,0x1f,0x40,0x00
.L10fba0:
	add rsi, 64
	cmp rax, rsi
	je .L1100ad
.L10fbad:
	vpxor xmm0, xmm0, xmm0
	vpcmpeqb xmm2, xmm0, xmmword ptr [rbp + rsi - 1376]
	vmovd edi, xmm2
	test dil, 1
	je .L10fbcb
	mov word ptr [rdx + 2*rsi - 126], 65535
.L10fbcb:
	vpextrb edi, xmm2, 1
	test dil, 1
	je .L10fbde
	mov word ptr [rdx + 2*rsi - 124], 65535
.L10fbde:
	vpextrb edi, xmm2, 2
	test dil, 1
	je .L10fbf1
	mov word ptr [rdx + 2*rsi - 122], 65535
.L10fbf1:
	vpextrb edi, xmm2, 3
	test dil, 1
	je .L10fc04
	mov word ptr [rdx + 2*rsi - 120], 65535
.L10fc04:
	vpextrb edi, xmm2, 4
	test dil, 1
	je .L10fc17
	mov word ptr [rdx + 2*rsi - 118], 65535
.L10fc17:
	vpextrb edi, xmm2, 5
	test dil, 1
	je .L10fc2a
	mov word ptr [rdx + 2*rsi - 116], 65535
.L10fc2a:
	vpextrb edi, xmm2, 6
	test dil, 1
	je .L10fc3d
	mov word ptr [rdx + 2*rsi - 114], 65535
.L10fc3d:
	vpextrb edi, xmm2, 7
	test dil, 1
	je .L10fc50
	mov word ptr [rdx + 2*rsi - 112], 65535
.L10fc50:
	vpextrb edi, xmm2, 8
	test dil, 1
	je .L10fc63
	mov word ptr [rdx + 2*rsi - 110], 65535
.L10fc63:
	vpextrb edi, xmm2, 9
	test dil, 1
	je .L10fc76
	mov word ptr [rdx + 2*rsi - 108], 65535
.L10fc76:
	vmovdqa xmm3, xmmword ptr [rbp + rsi - 1360]
	vmovdqa xmm1, xmmword ptr [rbp + rsi - 1344]
	vmovdqa xmm0, xmmword ptr [rbp + rsi - 1328]
	vpextrb edi, xmm2, 10
	test dil, 1
	je .L10fca4
	mov word ptr [rdx + 2*rsi - 106], 65535
.L10fca4:
	vpextrb edi, xmm2, 11
	test dil, 1
	je .L10fcb7
	mov word ptr [rdx + 2*rsi - 104], 65535
.L10fcb7:
	vpextrb edi, xmm2, 12
	test dil, 1
	je .L10fcca
	mov word ptr [rdx + 2*rsi - 102], 65535
.L10fcca:
	vpextrb edi, xmm2, 13
	test dil, 1
	je .L10fcdd
	mov word ptr [rdx + 2*rsi - 100], 65535
.L10fcdd:
	vpextrb edi, xmm2, 14
	test dil, 1
	je .L10fcf0
	mov word ptr [rdx + 2*rsi - 98], 65535
.L10fcf0:
	vpextrb edi, xmm2, 15
	test dil, 1
	je .L10fd03
	mov word ptr [rdx + 2*rsi - 96], 65535
.L10fd03:
	vpxor xmm2, xmm2, xmm2
	vpcmpeqb xmm2, xmm3, xmm2
	vmovd edi, xmm2
	test dil, 1
	je .L10fd1c
	mov word ptr [rdx + 2*rsi - 94], 65535
.L10fd1c:
	vpextrb edi, xmm2, 1
	test dil, 1
	je .L10fd2f
	mov word ptr [rdx + 2*rsi - 92], 65535
.L10fd2f:
	vpextrb edi, xmm2, 2
	test dil, 1
	je .L10fd42
	mov word ptr [rdx + 2*rsi - 90], 65535
.L10fd42:
	vpextrb edi, xmm2, 3
	test dil, 1
	je .L10fd55
	mov word ptr [rdx + 2*rsi - 88], 65535
.L10fd55:
	vpextrb edi, xmm2, 4
	test dil, 1
	je .L10fd68
	mov word ptr [rdx + 2*rsi - 86], 65535
.L10fd68:
	vpextrb edi, xmm2, 5
	test dil, 1
	je .L10fd7b
	mov word ptr [rdx + 2*rsi - 84], 65535
.L10fd7b:
	vpextrb edi, xmm2, 6
	test dil, 1
	je .L10fd8e
	mov word ptr [rdx + 2*rsi - 82], 65535
.L10fd8e:
	vpextrb edi, xmm2, 7
	test dil, 1
	je .L10fda1
	mov word ptr [rdx + 2*rsi - 80], 65535
.L10fda1:
	vpextrb edi, xmm2, 8
	test dil, 1
	je .L10fdb4
	mov word ptr [rdx + 2*rsi - 78], 65535
.L10fdb4:
	vpextrb edi, xmm2, 9
	test dil, 1
	je .L10fdc7
	mov word ptr [rdx + 2*rsi - 76], 65535
.L10fdc7:
	vpextrb edi, xmm2, 10
	test dil, 1
	je .L10fdda
	mov word ptr [rdx + 2*rsi - 74], 65535
.L10fdda:
	vpextrb edi, xmm2, 11
	test dil, 1
	je .L10fded
	mov word ptr [rdx + 2*rsi - 72], 65535
.L10fded:
	vpextrb edi, xmm2, 12
	test dil, 1
	je .L10fe00
	mov word ptr [rdx + 2*rsi - 70], 65535
.L10fe00:
	vpextrb edi, xmm2, 13
	test dil, 1
	je .L10fe13
	mov word ptr [rdx + 2*rsi - 68], 65535
.L10fe13:
	vpextrb edi, xmm2, 14
	test dil, 1
	je .L10fe26
	mov word ptr [rdx + 2*rsi - 66], 65535
.L10fe26:
	vpextrb edi, xmm2, 15
	test dil, 1
	je .L10fe39
	mov word ptr [rdx + 2*rsi - 64], 65535
.L10fe39:
	vpxor xmm2, xmm2, xmm2
	vpcmpeqb xmm1, xmm1, xmm2
	vmovd edi, xmm1
	test dil, 1
	je .L10fe52
	mov word ptr [rdx + 2*rsi - 62], 65535
.L10fe52:
	vpextrb edi, xmm1, 1
	test dil, 1
	je .L10fe65
	mov word ptr [rdx + 2*rsi - 60], 65535
.L10fe65:
	vpextrb edi, xmm1, 2
	test dil, 1
	je .L10fe78
	mov word ptr [rdx + 2*rsi - 58], 65535
.L10fe78:
	vpextrb edi, xmm1, 3
	test dil, 1
	je .L10fe8b
	mov word ptr [rdx + 2*rsi - 56], 65535
.L10fe8b:
	vpextrb edi, xmm1, 4
	test dil, 1
	je .L10fe9e
	mov word ptr [rdx + 2*rsi - 54], 65535
.L10fe9e:
	vpextrb edi, xmm1, 5
	test dil, 1
	je .L10feb1
	mov word ptr [rdx + 2*rsi - 52], 65535
.L10feb1:
	vpextrb edi, xmm1, 6
	test dil, 1
	je .L10fec4
	mov word ptr [rdx + 2*rsi - 50], 65535
.L10fec4:
	vpextrb edi, xmm1, 7
	test dil, 1
	je .L10fed7
	mov word ptr [rdx + 2*rsi - 48], 65535
.L10fed7:
	vpextrb edi, xmm1, 8
	test dil, 1
	je .L10feea
	mov word ptr [rdx + 2*rsi - 46], 65535
.L10feea:
	vpextrb edi, xmm1, 9
	test dil, 1
	je .L10fefd
	mov word ptr [rdx + 2*rsi - 44], 65535
.L10fefd:
	vpextrb edi, xmm1, 10
	test dil, 1
	je .L10ff10
	mov word ptr [rdx + 2*rsi - 42], 65535
.L10ff10:
	vpextrb edi, xmm1, 11
	test dil, 1
	je .L10ff23
	mov word ptr [rdx + 2*rsi - 40], 65535
.L10ff23:
	vpextrb edi, xmm1, 12
	test dil, 1
	je .L10ff36
	mov word ptr [rdx + 2*rsi - 38], 65535
.L10ff36:
	vpextrb edi, xmm1, 13
	test dil, 1
	je .L10ff49
	mov word ptr [rdx + 2*rsi - 36], 65535
.L10ff49:
	vpextrb edi, xmm1, 14
	test dil, 1
	je .L10ff5c
	mov word ptr [rdx + 2*rsi - 34], 65535
.L10ff5c:
	vpextrb edi, xmm1, 15
	test dil, 1
	je .L10ff6f
	mov word ptr [rdx + 2*rsi - 32], 65535
.L10ff6f:
	vpxor xmm1, xmm1, xmm1
	vpcmpeqb xmm0, xmm0, xmm1
	vmovd edi, xmm0
	test dil, 1
	je .L10ff88
	mov word ptr [rdx + 2*rsi - 30], 65535
.L10ff88:
	vpextrb edi, xmm0, 1
	test dil, 1
	je .L10ff9b
	mov word ptr [rdx + 2*rsi - 28], 65535
.L10ff9b:
	vpextrb edi, xmm0, 2
	test dil, 1
	je .L10ffae
	mov word ptr [rdx + 2*rsi - 26], 65535
.L10ffae:
	vpextrb edi, xmm0, 3
	test dil, 1
	je .L10ffc1
	mov word ptr [rdx + 2*rsi - 24], 65535
.L10ffc1:
	vpextrb edi, xmm0, 4
	test dil, 1
	je .L10ffd4
	mov word ptr [rdx + 2*rsi - 22], 65535
.L10ffd4:
	vpextrb edi, xmm0, 5
	test dil, 1
	je .L10ffe7
	mov word ptr [rdx + 2*rsi - 20], 65535
.L10ffe7:
	vpextrb edi, xmm0, 6
	test dil, 1
	je .L10fffa
	mov word ptr [rdx + 2*rsi - 18], 65535
.L10fffa:
	vpextrb edi, xmm0, 7
	test dil, 1
	je .L11000d
	mov word ptr [rdx + 2*rsi - 16], 65535
.L11000d:
	vpextrb edi, xmm0, 8
	test dil, 1
	je .L110020
	mov word ptr [rdx + 2*rsi - 14], 65535
.L110020:
	vpextrb edi, xmm0, 9
	test dil, 1
	je .L110033
	mov word ptr [rdx + 2*rsi - 12], 65535
.L110033:
	vpextrb edi, xmm0, 10
	test dil, 1
	je .L110046
	mov word ptr [rdx + 2*rsi - 10], 65535
.L110046:
	vpextrb edi, xmm0, 11
	test dil, 1
	je .L110059
	mov word ptr [rdx + 2*rsi - 8], 65535
.L110059:
	vpextrb edi, xmm0, 12
	test dil, 1
	je .L11006c
	mov word ptr [rdx + 2*rsi - 6], 65535
.L11006c:
	vpextrb edi, xmm0, 13
	test dil, 1
	je .L11007f
	mov word ptr [rdx + 2*rsi - 4], 65535
.L11007f:
	vpextrb edi, xmm0, 14
	test dil, 1
	je .L110092
	mov word ptr [rdx + 2*rsi - 2], 65535
.L110092:
	vpextrb edi, xmm0, 15
	test dil, 1
	je .L10fba0
	mov word ptr [rdx + 2*rsi], 65535
	jmp .L10fba0
.L1100ad:
	mov rcx, qword ptr [rbp - 56]
	mov rdx, qword ptr [rbp - 80]
	cmp eax, ecx
	je .L10f41f
	test cl, 56
	je .L1101cc
.L1100c6:
	mov rdx, rax
	mov eax, ecx
	and eax, 2147483640
	jmp .L1100ed
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1100e0:
	add rdx, 8
	cmp rax, rdx
	je .L1101a4
.L1100ed:
	vmovq xmm0, qword ptr [rbp + rdx - 1376]
	vpxor xmm1, xmm1, xmm1
	vpcmpeqb xmm0, xmm0, xmm1
	vmovd esi, xmm0
	test sil, 1
	je .L11010f
	mov word ptr [r8 + 2*rdx], 65535
.L11010f:
	vpextrb esi, xmm0, 1
	test sil, 1
	je .L110123
	mov word ptr [r8 + 2*rdx + 2], 65535
.L110123:
	vpextrb esi, xmm0, 2
	test sil, 1
	je .L110137
	mov word ptr [r8 + 2*rdx + 4], 65535
.L110137:
	vpextrb esi, xmm0, 3
	test sil, 1
	je .L11014b
	mov word ptr [r8 + 2*rdx + 6], 65535
.L11014b:
	vpextrb esi, xmm0, 4
	test sil, 1
	je .L11015f
	mov word ptr [r8 + 2*rdx + 8], 65535
.L11015f:
	vpextrb esi, xmm0, 5
	test sil, 1
	je .L110173
	mov word ptr [r8 + 2*rdx + 10], 65535
.L110173:
	vpextrb esi, xmm0, 6
	test sil, 1
	je .L110187
	mov word ptr [r8 + 2*rdx + 12], 65535
.L110187:
	vpextrb esi, xmm0, 7
	test sil, 1
	je .L1100e0
	mov word ptr [r8 + 2*rdx + 14], 65535
	jmp .L1100e0
.L1101a4:
	mov rdx, qword ptr [rbp - 80]
	cmp eax, ecx
	jne .L1101cc
	jmp .L10f41f
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1101c0:
	inc rax
	cmp rcx, rax
	je .L10f41f
.L1101cc:
	cmp byte ptr [rbp + rax - 1376], 0
	jne .L1101c0
	mov word ptr [r8 + 2*rax], 65535
	jmp .L1101c0
.L1101df:
	mov rbx, qword ptr [r14 + 152]
	test rbx, rbx
	je .L1101ff
	mov ecx, dword ptr [r14 + 160]
	cmp ecx, dword ptr [r14 + 172]
	jne .L110aff
.L1101ff:
	movsxd rdx, eax
	lea rdi, [rbp - 1376]
	lea rsi, [rbp - 2656]
	shl rdx, 2
	call qword ptr [rip + memcpy_ptr]
	mov rax, qword ptr [rbp - 88]
	movzx ecx, word ptr [rax + 8]
	test rcx, rcx
	je .L11027e
	mov rax, qword ptr [rbp - 88]
	lea rcx, [rcx + 2*rcx]
	xor edx, edx
	mov rax, qword ptr [rax]
	jmp .L11025f
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L110240:
	mov dword ptr [rbp + 4*rdi - 2656], 0
	mov dword ptr [rbp + 4*rsi - 2656], 0
.L110256:
	add rdx, 3
	cmp rcx, rdx
	je .L11027e
.L11025f:
	movzx esi, byte ptr [rax + rdx]
	movzx edi, byte ptr [rax + rdx + 1]
	cmp dword ptr [rbp + 4*rsi - 2656], 0
	je .L110240
	cmp dword ptr [rbp + 4*rdi - 2656], 0
	jne .L110256
	jmp .L110240
.L11027e:
	mov eax, dword ptr [rbp - 124]
	mov rcx, qword ptr [rbp - 88]
	sar eax
	cmp byte ptr [rcx + 10], 0
	mov dword ptr [rbp - 56], eax
	je .L110357
	mov r13, qword ptr [rbp - 88]
	xor r12d, r12d
	lea rbx, [rbp - 352]
	lea r15, [rbp - 1632]
	jmp .L1102d4
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L1102b0:
	movzx r8d, byte ptr [r13 + r12 + 27]
	mov ecx, dword ptr [rbp - 56]
	mov rdi, r14
	mov rsi, rbx
	mov r9, r15
	call decode_residue
	movzx eax, byte ptr [r13 + 10]
	inc r12
	cmp r12, rax
	jae .L11034c
.L1102d4:
	movsxd rax, dword ptr [r14 + 4]
	mov edx, 0
	test rax, rax
	jle .L1102b0
	mov rcx, qword ptr [rbp - 88]
	xor edx, edx
	xor esi, esi
	mov rcx, qword ptr [rcx]
	add rcx, 2
	jmp .L110327
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L110300:
	mov dil, 1
	xor r8d, r8d
.L110306:
	movsxd rdx, edx
	mov byte ptr [rbp + rdx - 1632], dil
	mov qword ptr [rbp + 8*rdx - 352], r8
	inc edx
.L11031b:
	inc rsi
	add rcx, 3
	cmp rax, rsi
	je .L1102b0
.L110327:
	movzx edi, byte ptr [rcx]
	cmp r12, rdi
	jne .L11031b
	cmp dword ptr [rbp + 4*rsi - 2656], 0
	jne .L110300
	mov r8, qword ptr [r14 + 8*rsi + 920]
	xor edi, edi
	jmp .L110306
.L110345:
	xor eax, eax
	jmp .L110a90
.L11034c:
	mov rbx, qword ptr [r14 + 152]
	mov r15d, dword ptr [rbp - 44]
.L110357:
	test rbx, rbx
	je .L110370
	mov eax, dword ptr [r14 + 160]
	cmp eax, dword ptr [r14 + 172]
	jne .L110b21
.L110370:
	mov rax, qword ptr [rbp - 88]
	mov ebx, dword ptr [rbp - 56]
	movzx eax, word ptr [rax + 8]
	test rax, rax
	je .L11050a
	mov rcx, qword ptr [rbp - 88]
	mov edi, 7171
	mov esi, ebx
	lea rdx, [4*rbx]
	vpxor xmm0, xmm0, xmm0
	vpxor xmm1, xmm1, xmm1
	vpcmpeqd ymm2, ymm2, ymm2
	bextr edi, dword ptr [rbp - 56], edi
	and esi, 2147483640
	mov rcx, qword ptr [rcx]
	shl rdi, 5
	jmp .L1103ca
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1103c0:
	cmp r8, 1
	jle .L11050a
.L1103ca:
	cmp dword ptr [rbp - 56], 0
	mov r8, rax
	lea rax, [rax - 1]
	jle .L1103c0
	lea r10, [rax + 2*rax]
	cmp dword ptr [rbp - 56], 8
	movzx r9d, byte ptr [rcx + r10]
	movzx r10d, byte ptr [rcx + r10 + 1]
	mov r9, qword ptr [r14 + 8*r9 + 920]
	mov r10, qword ptr [r14 + 8*r10 + 920]
	jae .L110410
	xor r11d, r11d
	jmp .L1104d0
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L110410:
	lea r11, [r10 + rdx]
	cmp r9, r11
	jae .L11042a
	lea r11, [r9 + rdx]
	cmp r10, r11
	jae .L11042a
	xor r11d, r11d
	jmp .L1104d0
.L11042a:
	xor r11d, r11d
	nop dword ptr [rax]
.L110430:
	vmovups ymm3, ymmword ptr [r9 + r11]
	vmovups ymm6, ymmword ptr [r10 + r11]
	vcmpnltps ymm7, ymm1, ymm6
	vcmpltps ymm8, ymm1, ymm6
	vsubps ymm9, ymm3, ymm6
	vaddps ymm6, ymm3, ymm6
	vcmpnltps ymm5, ymm1, ymm3
	vcmpltps ymm4, ymm1, ymm3
	vandps ymm5, ymm8, ymm5
	vandps ymm7, ymm4, ymm7
	vandps ymm4, ymm8, ymm4
	vblendvps ymm8, ymm3, ymm6, ymm5
	vblendvps ymm8, ymm8, ymm3, ymm7
	vblendvps ymm3, ymm9, ymm3, ymm5
	vxorps ymm5, ymm4, ymm2
	vblendvps ymm3, ymm3, ymm6, ymm7
	vmaskmovps ymmword ptr [r9 + r11], ymm5, ymm3
	vblendvps ymm3, ymm8, ymm9, ymm4
	vmovups ymmword ptr [r10 + r11], ymm3
	add r11, 32
	cmp rdi, r11
	jne .L110430
	mov r11, rsi
	cmp esi, ebx
	jne .L1104d0
	jmp .L1103c0
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1104b0:
	vmovaps xmm5, xmm3
	vsubss xmm3, xmm3, xmm4
.L1104b8:
	vmovss dword ptr [r9 + 4*r11], xmm3
	vmovss dword ptr [r10 + 4*r11], xmm5
	inc r11
	cmp rbx, r11
	je .L1103c0
.L1104d0:
	vmovss xmm3, dword ptr [r9 + 4*r11]
	vmovss xmm4, dword ptr [r10 + 4*r11]
	vucomiss xmm3, xmm0
	jbe .L1104f0
	vucomiss xmm4, xmm0
	jbe .L110500
	vsubss xmm5, xmm3, xmm4
	jmp .L1104b8
	.byte 0x66,0x90
.L1104f0:
	vucomiss xmm4, xmm0
	jbe .L1104b0
	vaddss xmm5, xmm3, xmm4
	jmp .L1104b8
	.byte 0x0f,0x1f,0x40,0x00
.L110500:
	vmovaps xmm5, xmm3
	vaddss xmm3, xmm3, xmm4
	jmp .L1104b8
.L11050a:
	mov r9d, dword ptr [r14 + 4]
	test r9d, r9d
	jle .L110940
	movsxd rcx, dword ptr [rbp - 56]
	mov rax, qword ptr [rbp - 208]
	lea r8, [rip + vorbis_data_3483670]
	xor r13d, r13d
	mov qword ptr [rbp - 216], rbx
	lea r12, [r14 + 2*rax + 524]
	shl rcx, 2
	mov qword ptr [rbp - 176], rcx
	mov qword ptr [rbp - 112], r12
	jmp .L11056f
.L11054c:
	mov dword ptr [r14 + 180], 21
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L110560:
	inc r13
	movsxd rax, r9d
	cmp r13, rax
	jge .L1108ff
.L11056f:
	cmp dword ptr [rbp + 4*r13 - 1376], 0
	mov rdi, qword ptr [r14 + 8*r13 + 920]
	je .L1105b0
	mov rdx, qword ptr [rbp - 176]
	xor esi, esi
	vzeroupper
	call qword ptr [rip + memset_ptr]
	mov r9d, dword ptr [r14 + 4]
.L110598:
	lea r8, [rip + vorbis_data_3483670]
	jmp .L110560
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1105b0:
	mov rdx, qword ptr [rbp - 88]
	lea rcx, [r13 + 2*r13]
	mov rax, qword ptr [rdx]
	movzx eax, byte ptr [rax + rcx + 2]
	movzx eax, byte ptr [rdx + rax + 11]
	cmp word ptr [r14 + 2*rax + 220], 0
	je .L11054c
	mov qword ptr [rbp - 136], rdi
	mov rdi, qword ptr [r14 + 8*r13 + 1312]
	mov rcx, qword ptr [r14 + 352]
	imul rax, rax, 1596
	mov dword ptr [rbp - 80], r9d
	xor r11d, r11d
	mov qword ptr [rbp - 120], r13
	movsx r9d, word ptr [rdi]
	movzx edx, byte ptr [rcx + rax + 1588]
	movsxd r10, dword ptr [rcx + rax + 1592]
	imul r9d, edx
	cmp r10, 2
	jl .L1107b0
	add rcx, rax
	xor r11d, r11d
	mov ebx, 1
	mov qword ptr [rbp - 152], rdi
	mov dword ptr [rbp - 68], edx
	mov qword ptr [rbp - 96], r10
	mov qword ptr [rbp - 144], rcx
	jmp .L11065f
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L110650:
	mov r9d, r15d
.L110653:
	inc rbx
	cmp rbx, r10
	je .L1107b0
.L11065f:
	movzx eax, byte ptr [rcx + rbx + 838]
	movsx r15d, word ptr [rdi + 2*rax]
	test r15d, r15d
	js .L110653
	movzx r12d, word ptr [rcx + 2*rax + 338]
	imul r15d, edx
	mov esi, r12d
	sub esi, r11d
	je .L110650
	mov ecx, r15d
	mov r13d, r9d
	sub ecx, r9d
	sub r13d, r15d
	mov eax, ecx
	cmovl r13d, ecx
	cdq
	idiv esi
	mov edx, r15d
	mov r15d, dword ptr [rbp - 56]
	mov r10d, eax
	neg r10d
	cmovs r10d, eax
	cmp r12d, r15d
	cmovl r15d, r12d
	cmp r11d, r15d
	jge .L11076b
	mov rdi, qword ptr [rbp - 136]
	mov dword ptr [rbp - 64], edx
	movzx edx, r9b
	mov dword ptr [rbp - 160], r12d
	vmovss xmm0, dword ptr [r8 + 4*rdx]
	mov edx, r11d
	inc r11d
	vmulss xmm0, xmm0, dword ptr [rdi + 4*rdx]
	vmovss dword ptr [rdi + 4*rdx], xmm0
	cmp r11d, r15d
	jae .L110784
	imul r10d, esi
	sar ecx, 31
	inc rdx
	mov r12d, r15d
	xor r11d, r11d
	or ecx, 1
	sub r13d, r10d
	xor r10d, r10d
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L110710:
	add r10d, r13d
	mov r15d, ecx
	mov r8d, esi
	cmp r10d, esi
	cmovl r15d, r11d
	cmovl r8d, r11d
	add r9d, eax
	add r9d, r15d
	sub r10d, r8d
	lea r15, [rip + vorbis_data_3483670]
	movzx r8d, r9b
	vmovss xmm0, dword ptr [r15 + 4*r8]
	lea r8, [rip + vorbis_data_3483670]
	vmulss xmm0, xmm0, dword ptr [rdi + 4*rdx]
	vmovss dword ptr [rdi + 4*rdx], xmm0
	inc rdx
	cmp r12, rdx
	jne .L110710
	mov r11d, dword ptr [rbp - 160]
	mov r9d, dword ptr [rbp - 64]
	mov rdi, qword ptr [rbp - 152]
	jmp .L110771
.L11076b:
	mov r11d, r12d
	mov r9d, edx
.L110771:
	mov rcx, qword ptr [rbp - 144]
	mov edx, dword ptr [rbp - 68]
	mov r10, qword ptr [rbp - 96]
	jmp .L110653
.L110784:
	mov r11d, dword ptr [rbp - 160]
	mov r9d, dword ptr [rbp - 64]
	mov rcx, qword ptr [rbp - 144]
	mov edx, dword ptr [rbp - 68]
	mov r10, qword ptr [rbp - 96]
	mov rdi, qword ptr [rbp - 152]
	jmp .L110653
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L1107b0:
	cmp r11d, dword ptr [rbp - 56]
	jge .L1107f5
	movzx eax, r9b
	mov rbx, qword ptr [rbp - 216]
	mov r13, qword ptr [rbp - 120]
	mov ecx, r11d
	vmovss xmm0, dword ptr [r8 + 4*rax]
	mov rax, rbx
	sub rax, rcx
	cmp rax, 4
	jae .L11080a
	mov r15d, dword ptr [rbp - 44]
	mov r12, qword ptr [rbp - 112]
	mov r9d, dword ptr [rbp - 80]
	mov rdi, qword ptr [rbp - 136]
	mov rsi, rcx
	jmp .L1108e0
.L1107f5:
	mov r15d, dword ptr [rbp - 44]
	mov r12, qword ptr [rbp - 112]
	mov r9d, dword ptr [rbp - 80]
	mov r13, qword ptr [rbp - 120]
	jmp .L110560
.L11080a:
	mov r15d, dword ptr [rbp - 44]
	mov r12, qword ptr [rbp - 112]
	mov r9d, dword ptr [rbp - 80]
	mov rdi, qword ptr [rbp - 136]
	cmp rax, 32
	jae .L110827
	xor edx, edx
	jmp .L110893
.L110827:
	mov rdx, rax
	vbroadcastss ymm1, xmm0
	lea rsi, [rdi + 4*rcx + 96]
	xor r8d, r8d
	and rdx, -32
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L110840:
	vmulps ymm2, ymm1, ymmword ptr [rsi + 4*r8 - 96]
	vmulps ymm3, ymm1, ymmword ptr [rsi + 4*r8 - 64]
	vmulps ymm4, ymm1, ymmword ptr [rsi + 4*r8 - 32]
	vmulps ymm5, ymm1, ymmword ptr [rsi + 4*r8]
	vmovups ymmword ptr [rsi + 4*r8 - 96], ymm2
	vmovups ymmword ptr [rsi + 4*r8 - 64], ymm3
	vmovups ymmword ptr [rsi + 4*r8 - 32], ymm4
	vmovups ymmword ptr [rsi + 4*r8], ymm5
	add r8, 32
	cmp rdx, r8
	jne .L110840
	cmp rax, rdx
	je .L110598
	lea r8, [rip + vorbis_data_3483670]
	test al, 28
	je .L1108f7
.L110893:
	mov r8, rax
	vbroadcastss xmm1, xmm0
	and r8, -4
	lea rsi, [r8 + rcx]
	lea rcx, [rdi + 4*rcx]
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1108b0:
	vmulps xmm2, xmm1, xmmword ptr [rcx + 4*rdx]
	vmovups xmmword ptr [rcx + 4*rdx], xmm2
	add rdx, 4
	cmp r8, rdx
	jne .L1108b0
	cmp rax, r8
	lea r8, [rip + vorbis_data_3483670]
	je .L110560
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1108e0:
	vmulss xmm1, xmm0, dword ptr [rdi + 4*rsi]
	vmovss dword ptr [rdi + 4*rsi], xmm1
	inc rsi
	cmp rbx, rsi
	jne .L1108e0
	jmp .L110560
.L1108f7:
	add rdx, rcx
	mov rsi, rdx
	jmp .L1108e0
.L1108ff:
	mov r13, r12
	mov r12d, dword ptr [rbp - 124]
	test r9d, r9d
	jle .L110940
	xor ebx, ebx
	nop dword ptr [rax]
.L110910:
	mov rdi, qword ptr [r14 + 8*rbx + 920]
	movzx ecx, byte ptr [r13]
	mov esi, r12d
	mov rdx, r14
	vzeroupper
	call inverse_mdct
	movsxd rax, dword ptr [r14 + 4]
	inc rbx
	cmp rbx, rax
	jl .L110910
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L110940:
	mov rdi, r14
	vzeroupper
	call get8_packet_raw
	cmp eax, -1
	jne .L110940
	cmp byte ptr [r14 + 1829], 0
	mov edi, dword ptr [rbp - 180]
	je .L110aa2
	mov eax, dword ptr [rbp - 56]
	mov ecx, dword ptr [rbp - 124]
	sub ecx, dword ptr [rbp - 100]
	neg eax
	cdqe
	mov qword ptr [r14 + 1440], rax
	mov dword ptr [r14 + 1872], ecx
	mov dword ptr [r14 + 1448], 1
	mov byte ptr [r14 + 1829], 0
.L110992:
	mov eax, dword ptr [r14 + 1448]
	mov ecx, dword ptr [r14 + 1840]
	cmp ecx, dword ptr [r14 + 1856]
	jne .L110a18
	test eax, eax
	je .L110a34
	test byte ptr [r14 + 1827], 4
	je .L110a34
	mov edx, dword ptr [rbp - 100]
	mov rax, qword ptr [r14 + 1440]
	mov rcx, qword ptr [r14 + 1864]
	sub edx, edi
	movsxd rdx, edx
	add rdx, rax
	cmp rcx, rdx
	jge .L110a34
	cmp dword ptr [r14 + 1304], 0
	js .L110af0
	mov edx, ecx
	mov r8d, dword ptr [rbp - 100]
	xor esi, esi
	sub edx, eax
	cmp rcx, rax
	cmovge esi, edx
	add esi, edi
	mov rdi, qword ptr [rbp - 168]
	cmp esi, r8d
	cmovge esi, r8d
	movsxd rdx, esi
	add rdx, rax
	mov dword ptr [rdi], esi
	mov qword ptr [r14 + 1440], rdx
	jmp .L110a8b
.L110a18:
	test eax, eax
	je .L110a61
	mov rax, qword ptr [r14 + 1440]
	jmp .L110a51
.L110a25:
	mov dword ptr [r14 + 180], 21
	xor eax, eax
	jmp .L110a90
.L110a34:
	mov ecx, dword ptr [rbp - 56]
	mov rax, qword ptr [r14 + 1864]
	mov dword ptr [r14 + 1448], 1
	sub ecx, edi
	movsxd rcx, ecx
	sub rax, rcx
.L110a51:
	sub r15d, edi
	movsxd rcx, r15d
	add rcx, rax
	mov qword ptr [r14 + 1440], rcx
.L110a61:
	cmp qword ptr [r14 + 152], 0
	je .L110a7f
	mov eax, dword ptr [r14 + 160]
	cmp eax, dword ptr [r14 + 172]
	jne .L110b43
.L110a7f:
	mov rax, qword ptr [rbp - 168]
	mov ecx, dword ptr [rbp - 100]
	mov dword ptr [rax], ecx
.L110a8b:
	mov eax, 1
.L110a90:
	add rsp, 2616
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L110aa2:
	mov eax, dword ptr [r14 + 1872]
	test eax, eax
	je .L110992
	mov edx, r15d
	mov ecx, eax
	sub edx, edi
	sub ecx, edx
	jge .L110ad7
	mov rcx, qword ptr [rbp - 200]
	add edi, eax
	mov dword ptr [rcx], edi
	mov dword ptr [r14 + 1872], 0
	jmp .L110992
.L110ad7:
	mov rax, qword ptr [rbp - 200]
	mov dword ptr [r14 + 1872], ecx
	mov edi, r15d
	mov dword ptr [rax], r15d
	jmp .L110992
.L110af0:
	mov rax, qword ptr [rbp - 168]
	mov dword ptr [rax], 0
	jmp .L110a8b
.L110aff:
	lea rdi, [rip + aVorbisDecodePa]
	lea rsi, [rip + aToolsAirplayRx_1]
	lea rcx, [rip + aFAllocAllocBuf]
	mov edx, 3319
	.byte 0x67,0xe8,0xd1,0x29,0xf6,0xff
	ud2
.L110b21:
	lea rdi, [rip + aVorbisDecodePa]
	lea rsi, [rip + aToolsAirplayRx_1]
	lea rcx, [rip + aFAllocAllocBuf]
	mov edx, 3352
	.byte 0x67,0xe8,0xaf,0x29,0xf6,0xff
	ud2
.L110b43:
	lea rdi, [rip + aVorbisDecodePa]
	lea rsi, [rip + aToolsAirplayRx_1]
	lea rcx, [rip + aFAllocAllocBuf]
	mov edx, 3488
	.byte 0x67,0xe8,0x8d,0x29,0xf6,0xff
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
	.size vorbis_decode_packet_rest, . - vorbis_decode_packet_rest
.endif

// Overlaps the window with the previous frame.
.ifndef FROM_C_vorbis_finish_frame
	.section .text.vorbis_finish_frame,"ax",@progbits
	.globl vorbis_finish_frame
	.type vorbis_finish_frame,@function
vorbis_finish_frame:
	mov r8d, dword ptr [rdi + 1304]
	xor eax, eax
	test r8d, r8d
	js .L110f8c
	push rbp
	push r15
	push r14
	push r13
	push r12
	push rbx
	mov dword ptr [rsp - 24], esi
	mov dword ptr [rsp - 28], ecx
	mov qword ptr [rsp - 16], r8
	test r8, r8
	je .L110dbb
	add r8d, r8d
	mov r9d, 1520
	cmp r8d, dword ptr [rdi + 192]
	je .L110bc7
	mov r9d, 1528
	cmp r8d, dword ptr [rdi + 196]
	jne .L110f82
.L110bc7:
	mov r10, qword ptr [rdi + r9]
	test r10, r10
	je .L110f82
	movsxd rax, dword ptr [rdi + 4]
	test rax, rax
	jle .L110f5c
	mov r9, rax
	mov rax, qword ptr [rsp - 16]
	movsxd rsi, edx
	xor ebx, ebx
	mov dword ptr [rsp - 20], edx
	lea rcx, [rsi + rax]
	mov r12d, eax
	mov r8d, eax
	shl rcx, 2
	and r12d, 2147483632
	and r8d, 2147483644
	mov qword ptr [rsp - 8], rcx
	mov rcx, r9
	jmp .L110c2c
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L110c20:
	inc rbx
	cmp rbx, rcx
	je .L110dc4
.L110c2c:
	mov rbp, qword ptr [rdi + 8*rbx + 920]
	mov rdx, qword ptr [rdi + 8*rbx + 1176]
	lea r14, [rbp + 4*rsi]
	cmp eax, 4
	jae .L110c80
.L110c46:
	xor r13d, r13d
.L110c49:
	lea r15, [rax - 1]
	sub r15, r13
.L110c50:
	vmovss xmm1, dword ptr [rdx + 4*r13]
	vmovss xmm0, dword ptr [r14 + 4*r13]
	vmulss xmm1, xmm1, dword ptr [r10 + 4*r15]
	vfmadd231ss xmm1, xmm0, dword ptr [r10 + 4*r13]
	vmovss dword ptr [r14 + 4*r13], xmm1
	inc r13
	add r15, -1
	jb .L110c50
	jmp .L110c20
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L110c80:
	mov r9, qword ptr [rsp - 8]
	lea r13, [rbp + r9]
	lea r9, [4*rax]
	lea r15, [rdx + r9]
	lea r9, [r10 + 4*rax]
	cmp r14, r9
	setb r11b
	cmp r10, r13
	setb r9b
	cmp r14, r15
	setb r15b
	cmp rdx, r13
	setb r13b
	test r11b, r9b
	jne .L110c46
	and r15b, r13b
	mov r13d, 0
	.byte 0x0f,0x85,0x7f,0xff,0xff,0xff
	cmp eax, 16
	jae .L110cd6
	xor ebp, ebp
	jmp .L110d64
.L110cd6:
	lea r9, [4*rsi + 32]
	lea r13, [r10 + 4*rax - 32]
	xor r15d, r15d
	add rbp, r9
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L110cf0:
	vpermilps ymm2, ymmword ptr [r13], 27
	vpermilps ymm3, ymmword ptr [r13 - 32], 27
	vmovups ymm0, ymmword ptr [rbp + 4*r15 - 32]
	vmovups ymm1, ymmword ptr [rbp + 4*r15]
	add r13, -64
	vpermpd ymm2, ymm2, 78
	vpermpd ymm3, ymm3, 78
	vmulps ymm2, ymm2, ymmword ptr [rdx + 4*r15]
	vmulps ymm3, ymm3, ymmword ptr [rdx + 4*r15 + 32]
	vfmadd231ps ymm2, ymm0, ymmword ptr [r10 + 4*r15]
	vfmadd231ps ymm3, ymm1, ymmword ptr [r10 + 4*r15 + 32]
	vmovups ymmword ptr [rbp + 4*r15 - 32], ymm2
	vmovups ymmword ptr [rbp + 4*r15], ymm3
	add r15, 16
	cmp r12, r15
	jne .L110cf0
	cmp r12d, eax
	je .L110c20
	mov rbp, r12
	mov r13, r12
	test al, 12
	je .L110c49
.L110d64:
	lea r9, [4*rbp]
	lea r15, [r10 + 4*rax - 16]
	sub r15, r9
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L110d80:
	vpermilps xmm1, xmmword ptr [r15], 27
	vmovups xmm0, xmmword ptr [r14 + 4*rbp]
	add r15, -16
	vmulps xmm1, xmm1, xmmword ptr [rdx + 4*rbp]
	vfmadd231ps xmm1, xmm0, xmmword ptr [r10 + 4*rbp]
	vmovups xmmword ptr [r14 + 4*rbp], xmm1
	add rbp, 4
	cmp r8, rbp
	jne .L110d80
	mov r13, r8
	cmp r8d, eax
	je .L110c20
	jmp .L110c49
.L110dbb:
	mov eax, dword ptr [rdi + 4]
	mov dword ptr [rsp - 20], edx
	jmp .L110dcf
.L110dc4:
	mov rax, rcx
	mov esi, dword ptr [rsp - 24]
	mov ecx, dword ptr [rsp - 28]
.L110dcf:
	mov edx, esi
	mov r8d, 4294967295
	sub edx, ecx
	test edx, edx
	cmovg r8d, edx
	mov dword ptr [rdi + 1304], r8d
	test eax, eax
	jle .L110f49
	mov r11d, edx
	movsxd r10, ecx
	mov r9d, eax
	xor r13d, r13d
	mov ebx, r11d
	mov r15d, r11d
	and ebx, -32
	and r15d, -4
	jmp .L110e1c
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L110e10:
	inc r13
	cmp r13, r9
	je .L110f49
.L110e1c:
	cmp esi, ecx
	jle .L110e10
	mov r8, qword ptr [rdi + 8*r13 + 920]
	mov rax, qword ptr [rdi + 8*r13 + 1176]
	lea r12, [r8 + 4*r10]
	cmp edx, 4
	jae .L110e50
	xor r8d, r8d
	jmp .L110f30
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L110e50:
	lea rcx, [4*r10]
	mov rbp, rax
	sub rbp, rcx
	sub rbp, r8
	cmp rbp, 128
	jae .L110e7a
	mov esi, dword ptr [rsp - 24]
	mov ecx, dword ptr [rsp - 28]
	xor r8d, r8d
	jmp .L110f30
.L110e7a:
	mov esi, dword ptr [rsp - 24]
	mov ecx, dword ptr [rsp - 28]
	cmp edx, 32
	jae .L110e8c
	xor r14d, r14d
	jmp .L110f00
.L110e8c:
	lea r14, [4*r10 + 96]
	add r8, r14
	xor r14d, r14d
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L110ea0:
	vmovups ymm0, ymmword ptr [r8 + 4*r14 - 96]
	vmovups ymm1, ymmword ptr [r8 + 4*r14 - 64]
	vmovups ymm2, ymmword ptr [r8 + 4*r14 - 32]
	vmovups ymm3, ymmword ptr [r8 + 4*r14]
	vmovups ymmword ptr [rax + 4*r14], ymm0
	vmovups ymmword ptr [rax + 4*r14 + 32], ymm1
	vmovups ymmword ptr [rax + 4*r14 + 64], ymm2
	vmovups ymmword ptr [rax + 4*r14 + 96], ymm3
	add r14, 32
	cmp rbx, r14
	jne .L110ea0
	cmp ebx, r11d
	je .L110e10
	mov r14, rbx
	mov r8, rbx
	test r11b, 28
	je .L110f30
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L110f00:
	vmovups xmm0, xmmword ptr [r12 + 4*r14]
	vmovups xmmword ptr [rax + 4*r14], xmm0
	add r14, 4
	cmp r15, r14
	jne .L110f00
	mov r8, r15
	cmp r15d, r11d
	je .L110e10
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L110f30:
	vmovss xmm0, dword ptr [r12 + 4*r8]
	vmovss dword ptr [rax + 4*r8], xmm0
	inc r8
	cmp r11, r8
	jne .L110f30
	jmp .L110e10
.L110f49:
	cmp qword ptr [rsp - 16], 0
	mov edx, dword ptr [rsp - 20]
	mov eax, 0
	jne .L110f73
	jmp .L110f82
.L110f5c:
	mov eax, esi
	mov r8d, 4294967295
	sub eax, ecx
	test eax, eax
	cmovg r8d, eax
	mov dword ptr [rdi + 1304], r8d
.L110f73:
	cmp esi, ecx
	cmovl ecx, esi
	sub ecx, edx
	add dword ptr [rdi + 1876], ecx
	mov eax, ecx
.L110f82:
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
.L110f8c:
	vzeroupper
	ret
	.size vorbis_finish_frame, . - vorbis_finish_frame
.endif

// Creates a decoder on an open file.
.ifndef FROM_C_stb_vorbis_open_file_section
	.section .text.stb_vorbis_open_file_section,"ax",@progbits
	.globl stb_vorbis_open_file_section
	.type stb_vorbis_open_file_section,@function
stb_vorbis_open_file_section:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 1944
	mov rbx, rdx
	mov r15d, esi
	mov r12, rdi
	lea rdi, [rbp - 1984]
	mov edx, 1928
	xor esi, esi
	mov r14d, r8d
	mov r13, rcx
	call qword ptr [rip + memset_ptr]
	test r13, r13
	je .L110fef
	vmovups xmm0, xmmword ptr [r13]
	vmovups xmmword ptr [rbp - 1832], xmm0
	mov eax, dword ptr [rbp - 1824]
	and eax, -8
	mov dword ptr [rbp - 1824], eax
	mov dword ptr [rbp - 1812], eax
.L110fef:
	mov rdi, r12
	mov qword ptr [rbp - 1808], 0
	mov qword ptr [rbp - 1920], 0
	mov qword ptr [rbp - 1776], 0
	mov dword ptr [rbp - 104], 4294967295
	mov qword ptr [rbp - 1936], r12
	call qword ptr [rip + ftell_ptr]
	lea rdi, [rbp - 1984]
	mov dword ptr [rbp - 1928], eax
	mov dword ptr [rbp - 1896], r14d
	mov dword ptr [rbp - 1924], r15d
	call start_decoder
	test eax, eax
	je .L111095
	add dword ptr [rbp - 1976], 1928
	mov r14, qword ptr [rbp - 1832]
	test r14, r14
	je .L1110b3
	mov ecx, dword ptr [rbp - 1812]
	mov eax, dword ptr [rbp - 1816]
	sub ecx, 1928
	setl dl
	cmp ecx, eax
	setl cl
	or cl, dl
	jne .L111095
	movsxd rcx, eax
	add eax, 1928
	add r14, rcx
	mov dword ptr [rbp - 1816], eax
	test r14, r14
	jne .L1110c6
.L111095:
	test rbx, rbx
	je .L1110a2
	mov eax, dword ptr [rbp - 1804]
	mov dword ptr [rbx], eax
.L1110a2:
	lea rdi, [rbp - 1984]
	call vorbis_deinit
	xor r14d, r14d
	jmp .L11111a
.L1110b3:
	mov edi, 1928
	call qword ptr [rip + malloc_ptr]
	mov r14, rax
	test r14, r14
	je .L111095
.L1110c6:
	lea rsi, [rbp - 1984]
	mov edx, 1928
	mov rdi, r14
	call qword ptr [rip + memcpy_ptr]
	lea rsi, [rbp - 52]
	lea rdx, [rbp - 44]
	lea rcx, [rbp - 48]
	mov rdi, r14
	call vorbis_decode_packet_rest
	test eax, eax
	je .L111104
	mov esi, dword ptr [rbp - 52]
	mov edx, dword ptr [rbp - 44]
	mov ecx, dword ptr [rbp - 48]
	mov rdi, r14
	call vorbis_finish_frame
.L111104:
	mov qword ptr [r14 + 1456], 0
	mov dword ptr [r14 + 1464], 1
.L11111a:
	mov rax, r14
	add rsp, 1944
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	int3
	.size stb_vorbis_open_file_section, . - stb_vorbis_open_file_section
.endif

// Reads the Vorbis header packets and builds codebooks and modes.
.ifndef FROM_C_start_decoder
	.section .text.start_decoder,"ax",@progbits
	.globl start_decoder
	.type start_decoder,@function
start_decoder:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	and rsp, -32
	sub rsp, 1184
	mov rbx, rdi
	mov byte ptr [rdi + 1829], 1
	call start_page
	mov ecx, eax
	xor eax, eax
	test ecx, ecx
	je .L11125f
	movzx ecx, byte ptr [rbx + 1827]
	test cl, 2
	je .L111255
	test cl, 4
	jne .L111255
	test cl, 1
	jne .L111255
	cmp dword ptr [rbx + 1568], 1
	jne .L111255
	movzx eax, byte ptr [rbx + 1572]
	cmp eax, 30
	je .L11120d
	cmp eax, 64
	jne .L11127a
	lea rsi, [rsp + 16]
	mov rdi, rbx
	mov edx, 6
	call vorbis_getn
	cmp dword ptr [rsp + 16], 1752394086
	jne .L11127a
	cmp byte ptr [rsp + 20], 101
	jne .L11127a
	test eax, eax
	je .L11127a
	cmp byte ptr [rsp + 21], 97
	jne .L11127a
	mov rdi, rbx
	call get8
	cmp al, 100
	jne .L11127a
	mov rdi, rbx
	call get8
	test al, al
	jne .L11127a
	mov dword ptr [rbx + 180], 38
	jmp .L111284
.L11120d:
	mov rdi, rbx
	call get8
	cmp al, 1
	jne .L11127a
	lea rsi, [rsp + 16]
	mov rdi, rbx
	mov edx, 6
	call vorbis_getn
	test eax, eax
	je .L113110
	movzx ecx, word ptr [rsp + 20]
	mov eax, dword ptr [rsp + 16]
	xor eax, dword ptr [rip + vorbis_header_magic]
	xor cx, word ptr [rip + vorbis_header_magic_tail]
	movzx ecx, cx
	or ecx, eax
	mov eax, 0
	je .L11126e
.L111255:
	mov dword ptr [rbx + 180], 34
.L11125f:
	lea rsp, [rbp - 40]
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L11126e:
	mov rdi, rbx
	call get32
	test eax, eax
	je .L111288
.L11127a:
	mov dword ptr [rbx + 180], 34
.L111284:
	xor eax, eax
	jmp .L11125f
.L111288:
	mov rdi, rbx
	call get8
	movzx ecx, al
	mov dword ptr [rbx + 4], ecx
	test cl, cl
	je .L11127a
	cmp al, 17
	jb .L1112aa
	mov dword ptr [rbx + 180], 5
	jmp .L111284
.L1112aa:
	mov rdi, rbx
	call get32
	mov dword ptr [rbx], eax
	test eax, eax
	je .L11127a
	mov rdi, rbx
	call get32
	mov rdi, rbx
	call get32
	mov rdi, rbx
	call get32
	mov rdi, rbx
	call get8
	movzx r13d, al
	mov edx, 1
	mov ecx, r13d
	shr r13d, 4
	and ecx, 15
	shlx esi, edx, ecx
	shlx edx, edx, r13d
	mov dword ptr [rbx + 192], esi
	lea esi, [rcx - 14]
	mov dword ptr [rbx + 196], edx
	cmp esi, -7
	jbe .L111312
	cmp al, -32
	jge .L111312
	cmp ecx, r13d
	jbe .L111321
.L111312:
	mov dword ptr [rbx + 180], 20
	jmp .L111284
.L111321:
	mov rdi, rbx
	call get8
	test al, 1
	je .L11127a
	mov rdi, rbx
	call start_page
	test eax, eax
	je .L111284
	mov rdi, rbx
	call start_packet
	test eax, eax
	je .L111284
	mov rdi, rbx
	call next_segment
	test eax, eax
	je .L111284
	mov rdi, rbx
	call get8_packet_raw
	mov dword ptr [rbx + 1848], 0
	cmp eax, 3
	jne .L111312
	mov rdi, rbx
	call get8_packet_raw
	mov rdi, rbx
	mov dword ptr [rbx + 1848], 0
	mov byte ptr [rsp + 16], al
	call get8_packet_raw
	mov rdi, rbx
	mov dword ptr [rbx + 1848], 0
	mov byte ptr [rsp + 17], al
	call get8_packet_raw
	mov rdi, rbx
	mov dword ptr [rbx + 1848], 0
	mov byte ptr [rsp + 18], al
	call get8_packet_raw
	mov rdi, rbx
	mov dword ptr [rbx + 1848], 0
	mov byte ptr [rsp + 19], al
	call get8_packet_raw
	mov rdi, rbx
	mov dword ptr [rbx + 1848], 0
	mov byte ptr [rsp + 20], al
	call get8_packet_raw
	mov dword ptr [rbx + 1848], 0
	mov byte ptr [rsp + 21], al
	movzx ecx, word ptr [rsp + 20]
	mov eax, dword ptr [rsp + 16]
	xor eax, dword ptr [rip + vorbis_header_magic]
	xor cx, word ptr [rip + vorbis_header_magic_tail]
	movzx ecx, cx
	or ecx, eax
	jne .L111312
	mov rdi, rbx
	call get32_packet
	cmp eax, 2147483647
	jae .L111312
	mov r14d, eax
	mov rdi, rbx
	lea esi, [r14 + 1]
	call setup_malloc
	mov qword ptr [rbx + 24], rax
	test rax, rax
	je .L1132a8
	test r14d, r14d
	je .L11147f
	mov r14d, r14d
	xor r15d, r15d
.L111457:
	mov rdi, rbx
	call get8_packet_raw
	mov dword ptr [rbx + 1848], 0
	mov rcx, qword ptr [rbx + 24]
	mov byte ptr [rcx + r15], al
	inc r15
	cmp r14, r15
	jne .L111457
	mov rax, qword ptr [rbx + 24]
	jmp .L111482
.L11147f:
	xor r14d, r14d
.L111482:
	mov rdi, rbx
	mov byte ptr [rax + r14], 0
	call get32_packet
	mov dword ptr [rbx + 32], eax
	mov qword ptr [rbx + 40], 0
	test eax, eax
	jle .L11156b
	cmp eax, 268435456
	jae .L111312
	shl eax, 3
	mov rdi, rbx
	mov esi, eax
	call setup_malloc
	mov qword ptr [rbx + 40], rax
	test rax, rax
	je .L1132a8
	movsxd rdx, dword ptr [rbx + 32]
	mov rdi, rax
	xor esi, esi
	shl rdx, 3
	call qword ptr [rip + memset_ptr]
	cmp dword ptr [rbx + 32], 0
	jle .L11156b
	xor r15d, r15d
	jmp .L1114fd
.L1114e9:
	xor r14d, r14d
.L1114ec:
	mov byte ptr [rax + r14], 0
	inc r15
	movsxd rax, dword ptr [rbx + 32]
	cmp r15, rax
	jge .L11156b
.L1114fd:
	mov rdi, rbx
	call get32_packet
	cmp eax, 2147483647
	jae .L111312
	mov r14d, eax
	mov rdi, rbx
	lea esi, [r14 + 1]
	call setup_malloc
	mov rcx, qword ptr [rbx + 40]
	mov qword ptr [rcx + 8*r15], rax
	test rax, rax
	je .L1132a8
	test r14d, r14d
	je .L1114e9
	mov r14d, r14d
	xor r12d, r12d
.L11153b:
	mov rdi, rbx
	call get8_packet_raw
	mov dword ptr [rbx + 1848], 0
	mov rcx, qword ptr [rbx + 40]
	mov rcx, qword ptr [rcx + 8*r15]
	mov byte ptr [rcx + r12], al
	inc r12
	cmp r14, r12
	jne .L11153b
	mov rax, qword ptr [rbx + 40]
	mov rax, qword ptr [rax + 8*r15]
	jmp .L1114ec
.L11156b:
	mov rdi, rbx
	call get8_packet_raw
	mov dword ptr [rbx + 1848], 0
	test al, 1
	je .L111312
	movzx esi, byte ptr [rbx + 1828]
	mov rdi, rbx
	call skip
	mov byte ptr [rbx + 1828], 0
.L11159b:
	mov rdi, rbx
	call next_segment
	mov rdi, rbx
	mov esi, eax
	mov r14d, eax
	call skip
	mov byte ptr [rbx + 1828], 0
	test r14d, r14d
	jne .L11159b
	mov rdi, rbx
	call start_packet
	test eax, eax
	je .L111284
	call crc32_init
	mov rdi, rbx
	call get8_packet_raw
	mov dword ptr [rbx + 1848], 0
	cmp eax, 5
	jne .L111312
	mov rdi, rbx
	call get8_packet_raw
	mov rdi, rbx
	mov dword ptr [rbx + 1848], 0
	mov byte ptr [rsp + 16], al
	call get8_packet_raw
	mov rdi, rbx
	mov dword ptr [rbx + 1848], 0
	mov byte ptr [rsp + 17], al
	call get8_packet_raw
	mov rdi, rbx
	mov dword ptr [rbx + 1848], 0
	mov byte ptr [rsp + 18], al
	call get8_packet_raw
	mov rdi, rbx
	mov dword ptr [rbx + 1848], 0
	mov byte ptr [rsp + 19], al
	call get8_packet_raw
	mov rdi, rbx
	mov dword ptr [rbx + 1848], 0
	mov byte ptr [rsp + 20], al
	call get8_packet_raw
	mov dword ptr [rbx + 1848], 0
	mov byte ptr [rsp + 21], al
	movzx ecx, word ptr [rsp + 20]
	mov eax, dword ptr [rsp + 16]
	xor eax, dword ptr [rip + vorbis_header_magic]
	xor cx, word ptr [rip + vorbis_header_magic_tail]
	movzx ecx, cx
	or ecx, eax
	jne .L111312
	mov rdi, rbx
	mov esi, 8
	call get_bits
	inc eax
	mov dword ptr [rbx + 200], eax
	cmp dword ptr [rbx + 1848], 0
	js .L113110
	imul esi, eax, 2120
	mov rdi, rbx
	call setup_malloc
	mov qword ptr [rbx + 208], rax
	test rax, rax
	je .L1132a8
	movsxd rcx, dword ptr [rbx + 200]
	mov rdi, rax
	xor esi, esi
	imul rdx, rcx, 2120
	call qword ptr [rip + memset_ptr]
	cmp dword ptr [rbx + 200], 0
	jle .L1121c2
	vpbroadcastd xmm0, dword ptr [rip + int_aedf08]
	vpbroadcastd ymm1, dword ptr [rip + int_aedf08]
	mov qword ptr [rsp + 40], 0
	vmovdqa xmmword ptr [rsp + 48], xmm0
	vmovdqa ymmword ptr [rsp + 128], ymm1
.L111721:
	imul rax, qword ptr [rsp + 40], 2120
	mov rdi, rbx
	mov esi, 8
	add rax, qword ptr [rbx + 208]
	mov qword ptr [rsp], rax
	vzeroupper
	call get_bits
	cmp al, 66
	jne .L111312
	mov rdi, rbx
	mov esi, 8
	call get_bits
	cmp al, 67
	jne .L111312
	mov rdi, rbx
	mov esi, 8
	call get_bits
	cmp al, 86
	jne .L111312
	mov rdi, rbx
	mov esi, 8
	call get_bits
	mov rdi, rbx
	mov esi, 8
	mov r15d, eax
	call get_bits
	mov r14, qword ptr [rsp]
	shl eax, 8
	movzx ecx, r15b
	mov rdi, rbx
	mov esi, 8
	or ecx, eax
	mov dword ptr [r14], ecx
	call get_bits
	mov rdi, rbx
	mov esi, 8
	mov r15d, eax
	call get_bits
	mov rdi, rbx
	mov esi, 8
	mov r12d, eax
	call get_bits
	shl r12d, 8
	shl eax, 16
	mov rdi, rbx
	mov esi, 1
	movzx ecx, r12w
	or ecx, eax
	movzx eax, r15b
	or eax, ecx
	mov dword ptr [r14 + 4], eax
	call get_bits
	mov r12d, eax
	test eax, eax
	je .L111800
	xor ecx, ecx
	jmp .L11180f
.L111800:
	mov rdi, rbx
	mov esi, 1
	call get_bits
	mov ecx, eax
.L11180f:
	mov rax, qword ptr [rsp]
	mov byte ptr [rax + 27], cl
	mov edi, dword ptr [rax]
	mov esi, dword ptr [rax + 4]
	test edi, edi
	je .L111835
	test esi, esi
	je .L11183d
	mov eax, 262144
	xor edx, edx
	idiv esi
	cmp eax, edi
	jge .L11183f
	jmp .L111312
.L111835:
	test esi, esi
	jne .L111312
.L11183d:
	xor esi, esi
.L11183f:
	cmp dword ptr [rbx + 1848], 0
	js .L113110
	mov rdi, rbx
	test cl, cl
	je .L111866
	call setup_temp_malloc
	mov qword ptr [rsp + 8], rax
	mov qword ptr [rbx + 1896], rax
	jmp .L11187b
.L111866:
	call setup_malloc
	mov rdx, qword ptr [rsp]
	mov rcx, rax
	mov qword ptr [rsp + 8], rcx
	mov qword ptr [rdx + 8], rcx
.L11187b:
	cmp qword ptr [rsp + 8], 0
	je .L1132a8
	mov rax, qword ptr [rsp]
	add rax, 4
	mov qword ptr [rsp + 24], rax
	test r12d, r12d
	je .L111929
	mov rdi, rbx
	mov esi, 5
	call get_bits
	mov rcx, qword ptr [rsp + 24]
	mov r12d, eax
	mov esi, dword ptr [rcx]
	test esi, esi
	jle .L111921
	inc r12d
	xor r14d, r14d
.L1118be:
	sub esi, r14d
	mov edi, esi
	call ilog
	mov rdi, rbx
	mov esi, eax
	call get_bits
	cmp dword ptr [rbx + 1848], 0
	js .L113110
	cmp r12d, 32
	jge .L111312
	mov rcx, qword ptr [rsp + 24]
	lea r15d, [rax + r14]
	cmp r15d, dword ptr [rcx]
	jg .L111312
	movsxd rdi, r14d
	add rdi, qword ptr [rsp + 8]
	movsxd rdx, eax
	mov esi, r12d
	call qword ptr [rip + memset_ptr]
	mov rax, qword ptr [rsp + 24]
	inc r12d
	mov r14d, r15d
	mov esi, dword ptr [rax]
	cmp r15d, esi
	jl .L1118be
.L111921:
	xor r12d, r12d
	jmp .L1119b2
.L111929:
	mov rax, qword ptr [rsp + 24]
	xor r12d, r12d
	mov esi, dword ptr [rax]
	test esi, esi
	jle .L1119b2
	xor r14d, r14d
	jmp .L111956
.L11193c:
	mov rax, qword ptr [rsp + 8]
	mov byte ptr [rax + r14], -1
.L111946:
	mov rax, qword ptr [rsp + 24]
	inc r14
	movsxd rsi, dword ptr [rax]
	cmp r14, rsi
	jge .L1119b2
.L111956:
	mov rax, qword ptr [rsp]
	cmp byte ptr [rax + 27], 0
	je .L111980
	mov rdi, rbx
	mov esi, 1
	call get_bits
	cmp dword ptr [rbx + 1848], 0
	js .L113110
	test eax, eax
	jne .L11198d
	jmp .L11193c
.L111980:
	cmp dword ptr [rbx + 1848], 0
	js .L113110
.L11198d:
	mov rdi, rbx
	mov esi, 5
	call get_bits
	mov rcx, qword ptr [rsp + 8]
	inc al
	mov byte ptr [rcx + r14], al
	cmp al, 32
	je .L111312
	inc r12d
	jmp .L111946
.L1119b2:
	mov rax, qword ptr [rsp]
	cmp byte ptr [rax + 27], 0
	je .L111aff
	mov eax, esi
	sar eax, 2
	cmp r12d, eax
	jge .L111a65
	mov rax, qword ptr [rsp]
	lea rcx, [rax + 2112]
	mov dword ptr [rax + 2112], r12d
	mov qword ptr [rsp + 32], rcx
	test r12d, r12d
	je .L111ac9
	mov rdi, rbx
	mov esi, r12d
	call setup_malloc
	mov rcx, qword ptr [rsp]
	mov qword ptr [rcx + 8], rax
	test rax, rax
	je .L1132a8
	mov r14, qword ptr [rsp]
	mov rdi, rbx
	mov esi, dword ptr [r14 + 2112]
	shl esi, 2
	call setup_temp_malloc
	mov qword ptr [r14 + 40], rax
	mov qword ptr [rbx + 1904], rax
	test rax, rax
	je .L1132a8
	mov rax, qword ptr [rsp + 32]
	mov rdi, rbx
	mov esi, dword ptr [rax]
	shl esi, 2
	call setup_temp_malloc
	mov qword ptr [rbx + 1912], rax
	test rax, rax
	je .L1132a8
	mov r12, rax
	mov rax, qword ptr [rsp + 32]
	mov eax, dword ptr [rax]
	shl eax, 3
	jmp .L111ace
.L111a65:
	cmp esi, dword ptr [rbx + 16]
	jle .L111a6d
	mov dword ptr [rbx + 16], esi
.L111a6d:
	mov rdi, rbx
	call setup_malloc
	mov rcx, qword ptr [rsp]
	mov qword ptr [rcx + 8], rax
	test rax, rax
	je .L1132a8
	mov r14, qword ptr [rsp + 24]
	mov rsi, qword ptr [rsp + 8]
	mov rdi, rax
	movsxd rdx, dword ptr [r14]
	call qword ptr [rip + memcpy_ptr]
	mov eax, dword ptr [r14]
	mov rdi, qword ptr [rbx + 1896]
	mov qword ptr [rbx + 1896], 0
	cmp qword ptr [rbx + 152], 0
	je .L111ae8
	add eax, 7
	and eax, -8
	add dword ptr [rbx + 172], eax
	jmp .L111aee
.L111ac9:
	xor eax, eax
	xor r12d, r12d
.L111ace:
	mov rcx, qword ptr [rsp + 24]
	mov edx, dword ptr [rcx]
	add eax, edx
	cmp eax, dword ptr [rbx + 16]
	jbe .L111cfc
	mov dword ptr [rbx + 16], eax
	jmp .L111cfc
.L111ae8:
	call qword ptr [rip + free_ptr]
.L111aee:
	mov rax, qword ptr [rsp]
	mov rcx, qword ptr [rax + 8]
	mov byte ptr [rax + 27], 0
	mov qword ptr [rsp + 8], rcx
.L111aff:
	mov rax, qword ptr [rsp + 24]
	movsxd rsi, dword ptr [rax]
	test rsi, rsi
	jle .L111b1a
	cmp esi, 4
	jae .L111b21
	xor eax, eax
	xor ecx, ecx
	jmp .L111ca3
.L111b1a:
	xor ecx, ecx
	jmp .L111cbd
.L111b21:
	cmp esi, 32
	jae .L111b2f
	xor eax, eax
	xor ecx, ecx
	jmp .L111c3d
.L111b2f:
	mov eax, esi
	vpxor xmm0, xmm0, xmm0
	xor ecx, ecx
	vpxor xmm1, xmm1, xmm1
	vpxor xmm2, xmm2, xmm2
	vpxor xmm3, xmm3, xmm3
	and eax, 2147483616
.L111b48:
	mov rdx, qword ptr [rsp + 8]
	vmovdqa xmm8, xmmword ptr [rip + vorbis_block_ab65d0]
	vmovdqa xmm9, xmmword ptr [rip + vorbis_block_ab8050]
	vmovdqa ymm10, ymmword ptr [rsp + 128]
	vmovq xmm4, qword ptr [rdx + rcx]
	vmovq xmm5, qword ptr [rdx + rcx + 8]
	vmovq xmm6, qword ptr [rdx + rcx + 16]
	vmovq xmm7, qword ptr [rdx + rcx + 24]
	add rcx, 32
	vpaddb xmm4, xmm8, xmm4
	vpaddb xmm5, xmm8, xmm5
	vpaddb xmm6, xmm8, xmm6
	vpaddb xmm7, xmm8, xmm7
	vpmaxub xmm8, xmm9, xmm4
	vpcmpeqb xmm4, xmm8, xmm4
	vpcmpeqd xmm8, xmm8, xmm8
	vpxor xmm4, xmm8, xmm4
	vpmovzxbd ymm4, xmm4
	vpand ymm4, ymm10, ymm4
	vpaddd ymm0, ymm0, ymm4
	vpmaxub xmm4, xmm9, xmm5
	vpcmpeqb xmm4, xmm5, xmm4
	vpmaxub xmm5, xmm9, xmm6
	vpxor xmm4, xmm8, xmm4
	vpcmpeqb xmm5, xmm6, xmm5
	vpmovzxbd ymm4, xmm4
	vpxor xmm5, xmm8, xmm5
	vpmovzxbd ymm5, xmm5
	vpand ymm4, ymm10, ymm4
	vpaddd ymm1, ymm1, ymm4
	vpand ymm4, ymm10, ymm5
	vpaddd ymm2, ymm2, ymm4
	vpmaxub xmm4, xmm9, xmm7
	vpcmpeqb xmm4, xmm7, xmm4
	vpxor xmm4, xmm8, xmm4
	vpmovzxbd ymm4, xmm4
	vpand ymm4, ymm10, ymm4
	vpaddd ymm3, ymm3, ymm4
	cmp rax, rcx
	jne .L111b48
	vpaddd ymm0, ymm1, ymm0
	vpaddd ymm0, ymm2, ymm0
	vpaddd ymm0, ymm3, ymm0
	vextracti128 xmm1, ymm0, 1
	vpaddd xmm0, xmm0, xmm1
	vpshufd xmm1, xmm0, 238
	vpaddd xmm0, xmm0, xmm1
	vpshufd xmm1, xmm0, 85
	vpaddd xmm0, xmm0, xmm1
	vmovd ecx, xmm0
	cmp eax, esi
	je .L111cbd
	test sil, 28
	je .L111ca3
.L111c3d:
	vmovd xmm0, ecx
	mov rdx, rax
	mov eax, esi
	and eax, 2147483644
.L111c4b:
	mov rcx, qword ptr [rsp + 8]
	vmovd xmm1, dword ptr [rcx + rdx]
	add rdx, 4
	vpaddb xmm1, xmm1, xmmword ptr [rip + vorbis_block_ab8060]
	vpmaxub xmm2, xmm1, xmmword ptr [rip + vorbis_block_ab63b0]
	vpcmpeqb xmm1, xmm1, xmm2
	vpcmpeqd xmm2, xmm2, xmm2
	vpxor xmm1, xmm1, xmm2
	vpmovzxbd xmm1, xmm1
	vpand xmm1, xmm1, xmmword ptr [rsp + 48]
	vpaddd xmm0, xmm0, xmm1
	cmp rax, rdx
	jne .L111c4b
	vpshufd xmm1, xmm0, 238
	vpaddd xmm0, xmm0, xmm1
	vpshufd xmm1, xmm0, 85
	vpaddd xmm0, xmm0, xmm1
	vmovd ecx, xmm0
	cmp eax, esi
	je .L111cbd
.L111ca3:
	mov rdx, qword ptr [rsp + 8]
	movzx edx, byte ptr [rdx + rax]
	add dl, -11
	cmp dl, -12
	adc ecx, 0
	inc rax
	cmp rsi, rax
	jne .L111ca3
.L111cbd:
	mov r14, qword ptr [rsp]
	mov rdi, rbx
	shl esi, 2
	mov dword ptr [r14 + 2112], ecx
	vzeroupper
	call setup_malloc
	mov qword ptr [r14 + 40], rax
	test rax, rax
	je .L1132a8
	mov rcx, qword ptr [rsp + 24]
	mov rax, qword ptr [rsp]
	xor r12d, r12d
	mov edx, dword ptr [rcx]
	add rax, 2112
	mov qword ptr [rsp + 32], rax
.L111cfc:
	mov rdi, qword ptr [rsp]
	mov rsi, qword ptr [rsp + 8]
	mov rcx, r12
	call compute_codewords
	test eax, eax
	je .L111312
	mov rax, qword ptr [rsp + 32]
	mov eax, dword ptr [rax]
	test eax, eax
	je .L111d92
	lea esi, [4*rax + 4]
	mov rdi, rbx
	call setup_malloc
	mov rcx, qword ptr [rsp]
	mov qword ptr [rcx + 2096], rax
	test rax, rax
	je .L1132a8
	mov r14, qword ptr [rsp]
	mov rdi, rbx
	mov eax, dword ptr [r14 + 2112]
	lea esi, [4*rax + 4]
	call setup_malloc
	mov qword ptr [r14 + 2104], rax
	test rax, rax
	je .L1132a8
	mov rdi, qword ptr [rsp]
	mov rsi, qword ptr [rsp + 8]
	mov rcx, rax
	mov rdx, r12
	add rcx, 4
	mov qword ptr [rdi + 2104], rcx
	mov dword ptr [rax], 4294967295
	call compute_sorted_huffman
.L111d92:
	mov rax, qword ptr [rsp]
	cmp byte ptr [rax + 27], 0
	je .L111e47
	mov rax, qword ptr [rsp + 32]
	mov rdi, qword ptr [rbx + 1912]
	mov eax, dword ptr [rax]
	mov qword ptr [rbx + 1912], 0
	cmp qword ptr [rbx + 152], 0
	je .L111de0
	lea ecx, [4*rax + 7]
	and ecx, -8
	add dword ptr [rbx + 172], ecx
	mov qword ptr [rbx + 1904], 0
	jmp .L111e0d
.L111de0:
	call qword ptr [rip + free_ptr]
	mov rax, qword ptr [rsp + 32]
	cmp qword ptr [rbx + 152], 0
	mov rdi, qword ptr [rbx + 1904]
	mov eax, dword ptr [rax]
	mov qword ptr [rbx + 1904], 0
	je .L11200a
.L111e0d:
	lea eax, [4*rax + 7]
	and eax, -8
	add dword ptr [rbx + 172], eax
	mov rax, qword ptr [rsp + 24]
	mov eax, dword ptr [rax]
	mov qword ptr [rbx + 1896], 0
.L111e2f:
	add eax, 7
	and eax, -8
	add dword ptr [rbx + 172], eax
.L111e3b:
	mov rax, qword ptr [rsp]
	mov qword ptr [rax + 40], 0
.L111e47:
	mov r14, qword ptr [rsp]
	mov rdi, r14
	call compute_accelerated_huffman
	mov rdi, rbx
	mov esi, 4
	call get_bits
	mov byte ptr [r14 + 25], al
	movzx eax, al
	cmp eax, 3
	jae .L111312
	test eax, eax
	je .L1121a5
	mov rdi, rbx
	mov esi, 32
	call get_bits
	mov edi, eax
	call float32_unpack
	mov r14, qword ptr [rsp]
	mov rdi, rbx
	mov esi, 32
	vmovd dword ptr [r14 + 16], xmm0
	call get_bits
	mov edi, eax
	call float32_unpack
	mov rdi, rbx
	mov esi, 4
	vmovd dword ptr [r14 + 20], xmm0
	call get_bits
	inc al
	mov rdi, rbx
	mov esi, 1
	mov byte ptr [r14 + 24], al
	call get_bits
	mov byte ptr [r14 + 26], al
	cmp byte ptr [r14 + 25], 1
	mov eax, dword ptr [r14]
	mov edi, dword ptr [r14 + 4]
	jne .L111ef2
	mov esi, eax
	call lookup1_values
	test eax, eax
	jns .L111ef5
	jmp .L111312
.L111ef2:
	imul eax, edi
.L111ef5:
	mov rcx, qword ptr [rsp]
	mov dword ptr [rcx + 28], eax
	test eax, eax
	je .L111312
	add eax, eax
	mov rdi, rbx
	mov esi, eax
	call setup_temp_malloc
	mov qword ptr [rbx + 1920], rax
	test rax, rax
	je .L1132a8
	mov rcx, qword ptr [rsp]
	mov r15, rax
	mov esi, dword ptr [rcx + 28]
	test esi, esi
	jle .L111f63
	xor r14d, r14d
.L111f31:
	mov rax, qword ptr [rsp]
	mov rdi, rbx
	movzx esi, byte ptr [rax + 24]
	call get_bits
	cmp dword ptr [rbx + 1848], 0
	js .L111312
	mov rcx, qword ptr [rsp]
	mov word ptr [r15 + 2*r14], ax
	inc r14
	movsxd rsi, dword ptr [rcx + 28]
	cmp r14, rsi
	jl .L111f31
.L111f63:
	mov rax, qword ptr [rsp]
	cmp byte ptr [rax + 25], 1
	jne .L111f95
	mov rax, qword ptr [rsp]
	movzx eax, byte ptr [rax + 27]
	mov byte ptr [rsp + 8], al
	test al, al
	je .L112042
	mov rax, qword ptr [rsp + 32]
	mov eax, dword ptr [rax]
	test eax, eax
	jne .L112049
	jmp .L112174
.L111f95:
	mov rdi, rbx
	shl esi, 2
	call setup_malloc
	mov rcx, qword ptr [rsp]
	mov qword ptr [rcx + 32], rax
	test rax, rax
	je .L1132a8
	mov rcx, qword ptr [rsp]
	movsxd rsi, dword ptr [rcx + 28]
	test rsi, rsi
	jle .L112174
	mov rcx, qword ptr [rsp]
	vpxor xmm0, xmm0, xmm0
	xor edx, edx
	movzx ecx, byte ptr [rcx + 26]
	jmp .L111fde
.L111fd2:
	inc rdx
	cmp rsi, rdx
	je .L112174
.L111fde:
	mov r8, qword ptr [rsp]
	movzx edi, word ptr [r15 + 2*rdx]
	vmovss xmm2, dword ptr [r8 + 20]
	vcvtsi2ss xmm1, xmm15, edi
	vfmadd213ss xmm2, xmm1, dword ptr [r8 + 16]
	vaddss xmm1, xmm0, xmm2
	vmovss dword ptr [rax + 4*rdx], xmm1
	test cl, cl
	je .L111fd2
	vmovaps xmm0, xmm1
	jmp .L111fd2
.L11200a:
	call qword ptr [rip + free_ptr]
	mov rax, qword ptr [rsp + 24]
	cmp qword ptr [rbx + 152], 0
	mov rdi, qword ptr [rbx + 1896]
	mov eax, dword ptr [rax]
	mov qword ptr [rbx + 1896], 0
	jne .L111e2f
	call qword ptr [rip + free_ptr]
	jmp .L111e3b
.L112042:
	mov rax, qword ptr [rsp + 24]
	mov eax, dword ptr [rax]
.L112049:
	mov r14, qword ptr [rsp]
	mov rdi, rbx
	imul eax, dword ptr [r14]
	shl eax, 2
	mov esi, eax
	call setup_malloc
	mov qword ptr [r14 + 32], rax
	test rax, rax
	je .L1132a8
	cmp byte ptr [rsp + 8], 0
	mov rcx, rax
	mov rax, qword ptr [rsp + 32]
	cmove rax, qword ptr [rsp + 24]
	movsxd rax, dword ptr [rax]
	mov qword ptr [rsp + 32], rax
	test rax, rax
	jle .L112169
	mov rax, qword ptr [rsp]
	vpxor xmm0, xmm0, xmm0
	xor r14d, r14d
	mov r9d, dword ptr [rax]
	lea rax, [4*r9]
	movsxd r10, r9d
	mov qword ptr [rsp + 24], r9
	neg r9
	mov qword ptr [rsp + 72], rax
	jmp .L1120d0
.L1120b7:
	add rcx, qword ptr [rsp + 72]
	mov rax, r14
	inc rax
	mov r14, rax
	cmp rax, qword ptr [rsp + 32]
	je .L112169
.L1120d0:
	cmp byte ptr [rsp + 8], 0
	je .L1120e8
	mov rax, qword ptr [rsp]
	mov rax, qword ptr [rax + 2104]
	mov esi, dword ptr [rax + 4*r14]
	jmp .L1120eb
.L1120e8:
	mov esi, r14d
.L1120eb:
	cmp dword ptr [rsp + 24], 0
	jle .L1120b7
	mov rax, qword ptr [rsp]
	mov r11d, 1
	mov r8d, 1
	mov edi, dword ptr [rax + 28]
	movzx r12d, byte ptr [rax + 26]
	jmp .L11211e
.L11210c:
	imul r11d, edi
.L112110:
	lea rax, [r9 + r8 + 1]
	inc r8
	cmp rax, 1
	je .L1120b7
.L11211e:
	mov eax, esi
	xor edx, edx
	div r11d
	xor edx, edx
	div edi
	movsxd rax, edx
	mov rdx, qword ptr [rsp]
	movzx eax, word ptr [r15 + 2*rax]
	vmovss xmm2, dword ptr [rdx + 20]
	vcvtsi2ss xmm1, xmm15, eax
	vfmadd213ss xmm2, xmm1, dword ptr [rdx + 16]
	vaddss xmm1, xmm0, xmm2
	vmovss dword ptr [rcx + 4*r8 - 4], xmm1
	test r12b, r12b
	je .L112158
	vmovaps xmm0, xmm1
.L112158:
	cmp r8, r10
	jge .L112110
	mov eax, edi
	mul r11d
	jno .L11210c
	jmp .L111312
.L112169:
	mov rax, qword ptr [rsp]
	mov byte ptr [rax + 25], 2
	mov esi, dword ptr [rax + 28]
.L112174:
	mov rdi, qword ptr [rbx + 1920]
	mov qword ptr [rbx + 1920], 0
	cmp qword ptr [rbx + 152], 0
	je .L11219f
	lea eax, [rsi + rsi + 7]
	and eax, -8
	add dword ptr [rbx + 172], eax
	jmp .L1121a5
.L11219f:
	call qword ptr [rip + free_ptr]
.L1121a5:
	mov rdx, qword ptr [rsp + 40]
	movsxd rax, dword ptr [rbx + 200]
	inc rdx
	mov qword ptr [rsp + 40], rdx
	cmp rdx, rax
	jl .L111721
.L1121c2:
	mov rdi, rbx
	mov esi, 6
	call get_bits
	cmp al, -1
	je .L1121fb
	inc eax
	movzx r14d, al
	cmp r14d, 1
	adc r14d, 0
.L1121e1:
	mov rdi, rbx
	mov esi, 16
	call get_bits
	test eax, eax
	jne .L111312
	dec r14d
	jne .L1121e1
.L1121fb:
	mov rdi, rbx
	mov esi, 6
	call get_bits
	inc eax
	mov dword ptr [rbx + 216], eax
	cmp dword ptr [rbx + 1848], 0
	js .L113110
	imul esi, eax, 1596
	mov rdi, rbx
	call setup_malloc
	mov qword ptr [rbx + 352], rax
	test rax, rax
	je .L1132a8
	cmp dword ptr [rbx + 216], 0
	jle .L1128dd
	mov eax, 9
	mov qword ptr [rsp + 32], 0
	mov qword ptr [rsp + 112], 0
	mov qword ptr [rsp + 40], 0
	mov qword ptr [rsp + 88], rax
	mov eax, 1
	mov qword ptr [rsp + 72], rax
	mov eax, 82
	mov qword ptr [rsp + 120], rax
	mov eax, 434
	mov qword ptr [rsp + 96], rax
	mov eax, 338
	mov qword ptr [rsp + 80], rax
	mov eax, 838
	mov qword ptr [rsp + 104], rax
.L11229f:
	mov rdi, rbx
	mov esi, 16
	call get_bits
	mov rcx, qword ptr [rsp + 40]
	mov word ptr [rbx + 2*rcx + 220], ax
	movzx eax, ax
	cmp eax, 2
	jae .L111312
	imul r12, qword ptr [rsp + 40], 1596
	test eax, eax
	je .L11313a
	mov r14, qword ptr [rbx + 352]
	mov rdi, rbx
	mov esi, 5
	lea rax, [r14 + r12]
	mov qword ptr [rsp], rax
	call get_bits
	mov qword ptr [rsp + 24], r14
	mov byte ptr [r14 + r12], al
	test al, al
	je .L11242b
	mov rax, qword ptr [rsp + 72]
	mov rcx, qword ptr [rsp + 24]
	mov r12d, 4294967295
	xor r14d, r14d
	lea r15, [rcx + rax]
.L11231a:
	mov rdi, rbx
	mov esi, 4
	call get_bits
	mov rcx, qword ptr [rsp]
	mov byte ptr [r15 + r14], al
	movzx eax, al
	cmp eax, r12d
	cmovg r12d, eax
	inc r14
	movzx eax, byte ptr [rcx]
	cmp r14, rax
	jb .L11231a
	mov rax, qword ptr [rsp + 120]
	mov rcx, qword ptr [rsp + 24]
	inc r12d
	xor r15d, r15d
	add rax, rcx
	mov qword ptr [rsp + 8], rax
.L11235c:
	mov rdi, rbx
	mov esi, 3
	call get_bits
	mov rcx, qword ptr [rsp]
	inc al
	mov rdi, rbx
	mov esi, 2
	mov byte ptr [rcx + r15 + 33], al
	call get_bits
	mov rcx, qword ptr [rsp]
	mov byte ptr [rcx + r15 + 49], al
	cmp dword ptr [rbx + 1848], 0
	js .L11311f
	test al, al
	je .L1123cc
	mov rdi, rbx
	mov esi, 8
	call get_bits
	mov rcx, qword ptr [rsp]
	mov byte ptr [rcx + r15 + 65], al
	movzx eax, al
	cmp eax, dword ptr [rbx + 200]
	jge .L1128cd
	mov rax, qword ptr [rsp]
	cmp byte ptr [rax + r15 + 49], 31
	je .L112413
.L1123cc:
	xor r14d, r14d
.L1123cf:
	mov rdi, rbx
	mov esi, 8
	call get_bits
	mov rcx, qword ptr [rsp + 8]
	dec eax
	mov word ptr [rcx + 2*r14], ax
	cwde
	cmp dword ptr [rbx + 200], eax
	jle .L1128cd
	mov rax, qword ptr [rsp]
	mov ecx, 1
	inc r14
	movzx eax, byte ptr [rax + r15 + 49]
	shlx eax, ecx, eax
	cdqe
	cmp r14, rax
	jl .L1123cf
.L112413:
	add qword ptr [rsp + 8], 16
	mov rax, r15
	inc rax
	mov r15, rax
	cmp rax, r12
	jne .L11235c
.L11242b:
	mov rdi, rbx
	mov esi, 2
	mov dword ptr [rsp + 8], 2
	call get_bits
	mov r14, qword ptr [rsp]
	inc al
	mov rdi, rbx
	mov esi, 4
	mov byte ptr [r14 + 1588], al
	call get_bits
	mov edx, 1
	mov byte ptr [r14 + 1589], al
	mov word ptr [r14 + 338], 0
	lea rcx, [r14 + 338]
	shlx eax, edx, eax
	mov qword ptr [rsp + 48], rcx
	mov word ptr [r14 + 340], ax
	mov dword ptr [r14 + 1592], 2
	movzx eax, byte ptr [r14]
	test al, al
	je .L112544
	mov dword ptr [rsp + 8], 2
	mov qword ptr [rsp + 128], 0
	jmp .L1124d1
.L1124b6:
	mov rsi, qword ptr [rsp + 128]
	movzx ecx, al
	inc rsi
	mov qword ptr [rsp + 128], rsi
	cmp rsi, rcx
	jae .L11253d
.L1124d1:
	mov rcx, qword ptr [rsp]
	mov rdx, qword ptr [rsp + 128]
	movzx r14d, byte ptr [rcx + rdx + 1]
	cmp byte ptr [rcx + r14 + 33], 0
	je .L1124b6
	xor r15d, r15d
.L1124ee:
	mov r12, qword ptr [rsp]
	mov rdi, rbx
	movzx esi, byte ptr [r12 + 1589]
	call get_bits
	movsxd rcx, dword ptr [r12 + 1592]
	inc r15d
	mov word ptr [r12 + 2*rcx + 338], ax
	lea eax, [rcx + 1]
	mov dword ptr [r12 + 1592], eax
	mov dword ptr [rsp + 8], eax
	movzx eax, byte ptr [r12 + r14 + 33]
	cmp r15d, eax
	jb .L1124ee
	mov rax, qword ptr [rsp]
	movzx eax, byte ptr [rax]
	jmp .L1124b6
.L11253d:
	cmp dword ptr [rsp + 8], 0
	jle .L1125ae
.L112544:
	mov ecx, dword ptr [rsp + 8]
	mov eax, ecx
	cmp ecx, 4
	jb .L11257f
	mov rcx, qword ptr [rsp]
	lea rdx, [rsp + 160]
	lea rcx, [rcx + 2*rax + 338]
	cmp rdx, rcx
	jae .L11274b
	lea rcx, [rsp + 4*rax + 160]
	cmp qword ptr [rsp + 48], rcx
	jae .L11274b
.L11257f:
	xor ecx, ecx
.L112581:
	mov rdx, qword ptr [rsp + 112]
	mov rsi, qword ptr [rsp + 24]
	add rdx, rsi
.L11258e:
	movzx esi, word ptr [rdx + 2*rcx + 338]
	mov word ptr [rsp + 4*rcx + 160], si
	mov word ptr [rsp + 4*rcx + 162], cx
	inc rcx
	cmp rax, rcx
	jne .L11258e
.L1125ae:
	movsxd rsi, dword ptr [rsp + 8]
	mov edx, 4
	lea rdi, [rsp + 160]
	lea rcx, [rip + point_compare]
	vzeroupper
	call qword ptr [rip + qsort_ptr]
	mov rax, qword ptr [rsp]
	mov ecx, dword ptr [rax + 1592]
	mov eax, 1
	cmp ecx, 2
	cmovge eax, ecx
	xor edx, edx
	dec eax
.L1125e9:
	cmp rax, rdx
	je .L112609
	movzx esi, word ptr [rsp + 4*rdx + 160]
	cmp si, word ptr [rsp + 4*rdx + 164]
	lea rdx, [rdx + 1]
	jne .L1125e9
	jmp .L1128cd
.L112609:
	test ecx, ecx
	jle .L1126db
	mov rax, qword ptr [rsp + 104]
	mov rcx, qword ptr [rsp + 24]
	xor edx, edx
	add rax, rcx
.L112620:
	movzx ecx, byte ptr [rsp + 4*rdx + 162]
	mov rsi, qword ptr [rsp]
	mov byte ptr [rax + rdx], cl
	inc rdx
	movsxd rcx, dword ptr [rsi + 1592]
	cmp rdx, rcx
	jl .L112620
	cmp ecx, 3
	jl .L1126db
	mov rax, qword ptr [rsp + 24]
	add rax, qword ptr [rsp + 80]
	mov qword ptr [rsp + 24], rax
	mov eax, 2
	jmp .L11267f
.L11265d:
	mov rcx, qword ptr [rsp]
	mov byte ptr [rcx + 2*rax + 1088], dl
	mov byte ptr [rcx + 2*rax + 1089], dil
	inc rax
	movsxd rcx, dword ptr [rcx + 1592]
	cmp rax, rcx
	jge .L1126db
.L11267f:
	mov ecx, 4294967295
	mov esi, 65536
	xor edx, edx
	xor edi, edi
	xor r8d, r8d
	jmp .L11269a
.L112692:
	inc r8
	cmp rax, r8
	je .L11265d
.L11269a:
	mov r9, qword ptr [rsp + 24]
	movzx r9d, word ptr [r9 + 2*r8]
	cmp ecx, r9d
	jge .L1126be
	mov r10, qword ptr [rsp + 48]
	movzx edx, dl
	cmp r9w, word ptr [r10 + 2*rax]
	cmovb edx, r8d
	cmovb ecx, r9d
.L1126be:
	cmp esi, r9d
	jbe .L112692
	mov r10, qword ptr [rsp + 48]
	movzx edi, dil
	cmp r9w, word ptr [r10 + 2*rax]
	cmova edi, r8d
	cmova esi, r9d
	jmp .L112692
.L1126db:
	mov rax, qword ptr [rsp + 32]
	mov rdx, qword ptr [rsp + 40]
	cmp ecx, eax
	cmovg eax, ecx
	movsxd rcx, dword ptr [rbx + 216]
	add qword ptr [rsp + 88], 1596
	add qword ptr [rsp + 72], 1596
	add qword ptr [rsp + 120], 1596
	add qword ptr [rsp + 96], 1596
	add qword ptr [rsp + 80], 1596
	add qword ptr [rsp + 112], 1596
	add qword ptr [rsp + 104], 1596
	inc rdx
	mov qword ptr [rsp + 32], rax
	mov qword ptr [rsp + 40], rdx
	cmp rdx, rcx
	jl .L11229f
	jmp .L11324e
.L11274b:
	cmp dword ptr [rsp + 8], 64
	jae .L112759
	xor ecx, ecx
	jmp .L112864
.L112759:
	vmovdqa ymm0, ymmword ptr [rip + block_aead60]
	mov rdx, qword ptr [rsp + 96]
	mov rsi, qword ptr [rsp + 24]
	mov ecx, eax
	and ecx, 2147483584
	add rdx, rsi
	xor esi, esi
.L112778:
	vmovdqu ymm4, ymmword ptr [rdx + 2*rsi - 96]
	vpaddw ymm1, ymm0, ymmword ptr [rip + block_ae8240]
	vmovdqu ymm5, ymmword ptr [rdx + 2*rsi - 64]
	vpaddw ymm2, ymm0, ymmword ptr [rip + block_ae9120]
	vmovdqu ymm6, ymmword ptr [rdx + 2*rsi - 32]
	vpaddw ymm3, ymm0, ymmword ptr [rip + block_aed7e0]
	vmovdqu ymm7, ymmword ptr [rdx + 2*rsi]
	vpunpckhwd ymm8, ymm4, ymm0
	vpunpcklwd ymm4, ymm4, ymm0
	vpaddw ymm0, ymm0, ymmword ptr [rip + block_aece20]
	vperm2i128 ymm9, ymm4, ymm8, 32
	vperm2i128 ymm4, ymm4, ymm8, 49
	vmovdqu ymmword ptr [rsp + 4*rsi + 192], ymm4
	vpunpckhwd ymm4, ymm5, ymm1
	vpunpcklwd ymm1, ymm5, ymm1
	vmovdqu ymmword ptr [rsp + 4*rsi + 160], ymm9
	vperm2i128 ymm5, ymm1, ymm4, 32
	vperm2i128 ymm1, ymm1, ymm4, 49
	vmovdqu ymmword ptr [rsp + 4*rsi + 256], ymm1
	vpunpckhwd ymm1, ymm6, ymm2
	vpunpcklwd ymm2, ymm6, ymm2
	vmovdqu ymmword ptr [rsp + 4*rsi + 224], ymm5
	vperm2i128 ymm4, ymm2, ymm1, 32
	vperm2i128 ymm1, ymm2, ymm1, 49
	vpunpcklwd ymm2, ymm7, ymm3
	vmovdqu ymmword ptr [rsp + 4*rsi + 320], ymm1
	vpunpckhwd ymm1, ymm7, ymm3
	vmovdqu ymmword ptr [rsp + 4*rsi + 288], ymm4
	vperm2i128 ymm3, ymm2, ymm1, 32
	vperm2i128 ymm1, ymm2, ymm1, 49
	vmovdqu ymmword ptr [rsp + 4*rsi + 384], ymm1
	vmovdqu ymmword ptr [rsp + 4*rsi + 352], ymm3
	add rsi, 64
	cmp rcx, rsi
	jne .L112778
	cmp ecx, eax
	je .L1125ae
	test al, 60
	je .L112581
.L112864:
	mov rdi, rcx
	mov r8, qword ptr [rsp + 80]
	mov ecx, eax
	vmovd xmm0, edi
	and ecx, 2147483644
	lea rsi, [rsp + 4*rdi + 160]
	mov rdx, rcx
	sub rdx, rdi
	vpbroadcastw xmm0, xmm0
	vpor xmm0, xmm0, xmmword ptr [rip + vorbis_block_ab5da0]
	lea rdi, [r8 + 2*rdi]
	add rdi, qword ptr [rsp + 24]
	xor r8d, r8d
.L11289f:
	vmovq xmm1, qword ptr [rdi + 2*r8]
	vpunpcklwd xmm1, xmm1, xmm0
	vpaddw xmm0, xmm0, xmmword ptr [rip + vorbis_block_ab8db0]
	vmovdqa xmmword ptr [rsi + 4*r8], xmm1
	add r8, 4
	cmp rdx, r8
	jne .L11289f
	cmp ecx, eax
	je .L1125ae
	jmp .L112581
.L1128cd:
	mov eax, 20
.L1128d2:
	mov dword ptr [rbx + 180], eax
	jmp .L111284
.L1128dd:
	mov qword ptr [rsp + 32], 0
.L1128e6:
	mov rdi, rbx
	mov esi, 6
	call get_bits
	inc eax
	mov dword ptr [rbx + 360], eax
	cmp dword ptr [rbx + 1848], 0
	js .L113110
	shl eax, 5
	mov rdi, rbx
	mov esi, eax
	call setup_malloc
	mov qword ptr [rbx + 496], rax
	test rax, rax
	je .L1132a8
	movsxd rdx, dword ptr [rbx + 360]
	shlx ecx, dword ptr [rbx + 4], r13d
	mov rdi, rax
	xor esi, esi
	shl rdx, 5
	mov dword ptr [rsp], ecx
	call qword ptr [rip + memset_ptr]
	cmp dword ptr [rbx + 360], 0
	jle .L112c7a
	mov qword ptr [rsp + 24], 0
.L11295a:
	mov r14, qword ptr [rsp + 24]
	mov rdi, rbx
	mov esi, 16
	mov r12, r14
	shl r12, 5
	add r12, qword ptr [rbx + 496]
	call get_bits
	mov word ptr [rbx + 2*r14 + 364], ax
	movzx eax, ax
	mov dword ptr [rsp + 8], 20
	cmp eax, 2
	ja .L113131
	mov rdi, rbx
	mov esi, 24
	call get_bits
	mov rdi, rbx
	mov esi, 24
	mov dword ptr [r12], eax
	call get_bits
	mov dword ptr [r12 + 4], eax
	cmp eax, dword ptr [r12]
	jb .L113131
	cmp eax, dword ptr [rsp]
	ja .L113131
	mov rdi, rbx
	mov esi, 24
	call get_bits
	inc eax
	mov dword ptr [r12 + 8], eax
	cmp eax, dword ptr [rsp]
	ja .L113131
	mov rdi, rbx
	mov esi, 6
	call get_bits
	inc al
	mov rdi, rbx
	mov esi, 8
	mov byte ptr [r12 + 12], al
	call get_bits
	mov byte ptr [r12 + 13], al
	cmp dword ptr [rbx + 1848], 0
	js .L113129
	movzx eax, al
	cmp eax, dword ptr [rbx + 200]
	jge .L113131
	cmp byte ptr [r12 + 12], 0
	je .L112a98
	xor r13d, r13d
	jmp .L112a65
.L112a39:
	mov rdi, rbx
	mov esi, 5
	call get_bits
	movzx eax, al
	shl eax, 3
.L112a4c:
	add eax, r15d
	mov byte ptr [rsp + r13 + 160], al
	inc r13
	movzx eax, byte ptr [r12 + 12]
	cmp r13, rax
	jae .L112a8a
.L112a65:
	mov rdi, rbx
	mov esi, 3
	call get_bits
	mov rdi, rbx
	mov esi, 1
	mov r15d, eax
	call get_bits
	test eax, eax
	jne .L112a39
	xor eax, eax
	jmp .L112a4c
.L112a8a:
	cmp dword ptr [rbx + 1848], 0
	jns .L112a9a
	jmp .L113129
.L112a98:
	xor eax, eax
.L112a9a:
	movzx esi, al
	mov rdi, rbx
	shl esi, 4
	call setup_malloc
	mov qword ptr [r12 + 24], rax
	test rax, rax
	je .L11323d
	cmp byte ptr [r12 + 12], 0
	je .L112b55
	xor r15d, r15d
	mov qword ptr [rsp + 48], 0
.L112ace:
	mov rcx, qword ptr [rsp + 48]
	xor r13d, r13d
	movzx r14d, byte ptr [rsp + rcx + 160]
	jmp .L112af5
.L112ae1:
	lea rcx, [rax + r15]
	mov word ptr [rcx + 2*r13], 65535
.L112aec:
	inc r13
	cmp r13, 8
	je .L112b35
.L112af5:
	bt r14d, r13d
	jae .L112ae1
	mov rdi, rbx
	mov esi, 8
	call get_bits
	mov ecx, eax
	mov rax, qword ptr [r12 + 24]
	lea rdx, [rax + r15]
	mov word ptr [rdx + 2*r13], cx
	cmp dword ptr [rbx + 1848], 0
	js .L113129
	movsx ecx, cx
	cmp dword ptr [rbx + 200], ecx
	jg .L112aec
	jmp .L113131
.L112b35:
	mov rsi, qword ptr [rsp + 48]
	movzx ecx, byte ptr [r12 + 12]
	add r15, 16
	inc rsi
	mov qword ptr [rsp + 48], rsi
	cmp rsi, rcx
	jb .L112ace
.L112b55:
	movzx ecx, byte ptr [r12 + 13]
	mov rax, qword ptr [rbx + 208]
	mov rdi, rbx
	imul rcx, rcx, 2120
	mov esi, dword ptr [rax + rcx + 4]
	shl esi, 3
	call setup_malloc
	mov qword ptr [r12 + 16], rax
	test rax, rax
	je .L11323d
	movzx edx, byte ptr [r12 + 13]
	mov rcx, qword ptr [rbx + 208]
	mov rdi, rax
	xor esi, esi
	imul rdx, rdx, 2120
	movsxd rdx, dword ptr [rcx + rdx + 4]
	shl rdx, 3
	call qword ptr [rip + memset_ptr]
	movzx ecx, byte ptr [r12 + 13]
	mov rax, qword ptr [rbx + 208]
	imul rcx, rcx, 2120
	cmp dword ptr [rax + rcx + 4], 0
	jle .L112c5d
	add rax, rcx
	xor r14d, r14d
	jmp .L112bfa
.L112bd5:
	movzx eax, byte ptr [r12 + 13]
	mov rdx, qword ptr [rbx + 208]
	inc r14
	imul rcx, rax, 2120
	lea rax, [rdx + rcx]
	movsxd rcx, dword ptr [rdx + rcx + 4]
	cmp r14, rcx
	jge .L112c5d
.L112bfa:
	mov r15d, dword ptr [rax]
	mov rdi, rbx
	mov esi, r15d
	call setup_malloc
	mov rcx, qword ptr [r12 + 16]
	mov qword ptr [rcx + 8*r14], rax
	test rax, rax
	je .L11323d
	test r15d, r15d
	jle .L112bd5
	movzx esi, byte ptr [r12 + 12]
	inc r15
	mov ecx, r14d
.L112c2b:
	mov eax, ecx
	movzx esi, sil
	cdq
	idiv esi
	mov rax, qword ptr [r12 + 16]
	mov rax, qword ptr [rax + 8*r14]
	mov byte ptr [rax + r15 - 2], dl
	mov eax, ecx
	dec r15
	movzx esi, byte ptr [r12 + 12]
	cdq
	idiv esi
	mov ecx, eax
	cmp r15, 1
	ja .L112c2b
	jmp .L112bd5
.L112c5d:
	mov rdx, qword ptr [rsp + 24]
	movsxd rax, dword ptr [rbx + 360]
	inc rdx
	mov qword ptr [rsp + 24], rdx
	cmp rdx, rax
	jl .L11295a
.L112c7a:
	mov rdi, rbx
	mov esi, 6
	call get_bits
	inc eax
	mov dword ptr [rbx + 504], eax
	cmp dword ptr [rbx + 1848], 0
	js .L113110
	shl eax, 4
	mov rdi, rbx
	lea esi, [rax + 2*rax]
	call setup_malloc
	mov qword ptr [rbx + 512], rax
	test rax, rax
	je .L1132a8
	movsxd rcx, dword ptr [rbx + 504]
	mov rdi, rax
	xor esi, esi
	shl rcx, 4
	lea rdx, [rcx + 2*rcx]
	call qword ptr [rip + memset_ptr]
	cmp dword ptr [rbx + 504], 0
	jle .L112f2c
	mov eax, 11
	mov qword ptr [rsp], 0
	mov qword ptr [rsp + 8], rax
.L112cf3:
	mov r12, qword ptr [rbx + 512]
	mov rdi, rbx
	mov esi, 16
	call get_bits
	test eax, eax
	jne .L111312
	mov rax, qword ptr [rsp]
	mov rdi, rbx
	lea r13, [rax + 2*rax]
	mov eax, dword ptr [rbx + 4]
	shl r13, 4
	add r13, r12
	lea esi, [rax + 2*rax]
	call setup_malloc
	mov qword ptr [r13], rax
	test rax, rax
	je .L1132a8
	mov rdi, rbx
	mov esi, 1
	call get_bits
	test eax, eax
	je .L112d5b
	mov rdi, rbx
	mov esi, 4
	call get_bits
	inc al
	jmp .L112d5d
.L112d5b:
	mov al, 1
.L112d5d:
	mov rdi, rbx
	mov esi, 1
	mov byte ptr [r13 + 10], al
	call get_bits
	test eax, eax
	je .L112e20
	mov rdi, rbx
	mov esi, 8
	call get_bits
	inc eax
	mov word ptr [r13 + 8], ax
	movzx ecx, ax
	mov edi, dword ptr [rbx + 4]
	cmp edi, ecx
	jl .L111312
	test ax, ax
	je .L112e27
	xor r14d, r14d
	xor r15d, r15d
.L112da7:
	dec edi
	call ilog
	mov rdi, rbx
	mov esi, eax
	call get_bits
	mov rcx, qword ptr [r13]
	mov byte ptr [rcx + r14], al
	mov edi, dword ptr [rbx + 4]
	dec edi
	call ilog
	mov rdi, rbx
	mov esi, eax
	call get_bits
	mov rcx, qword ptr [r13]
	mov byte ptr [rcx + r14 + 1], al
	cmp dword ptr [rbx + 1848], 0
	js .L113110
	movzx ecx, byte ptr [rcx + r14]
	mov edi, dword ptr [rbx + 4]
	cmp edi, ecx
	jle .L111312
	movzx edx, al
	cmp edi, edx
	jbe .L111312
	cmp cl, al
	je .L111312
	movzx eax, word ptr [r13 + 8]
	inc r15
	add r14, 3
	cmp r15, rax
	jb .L112da7
	jmp .L112e27
.L112e20:
	mov word ptr [r13 + 8], 0
.L112e27:
	mov rdi, rbx
	mov esi, 2
	call get_bits
	test eax, eax
	jne .L111312
	movzx eax, byte ptr [r13 + 10]
	mov ecx, dword ptr [rbx + 4]
	cmp al, 1
	jbe .L112e86
	test ecx, ecx
	jle .L112ea6
	mov r14d, 2
	xor r15d, r15d
.L112e55:
	mov rdi, rbx
	mov esi, 4
	call get_bits
	mov rcx, qword ptr [r13]
	mov byte ptr [rcx + r14], al
	cmp byte ptr [r13 + 10], al
	jbe .L111312
	movsxd rax, dword ptr [rbx + 4]
	inc r15
	add r14, 3
	cmp r15, rax
	jl .L112e55
	jmp .L112ea6
.L112e86:
	test ecx, ecx
	jle .L112ea2
	mov rdx, qword ptr [r13]
	lea rcx, [rcx + 2*rcx]
	xor esi, esi
.L112e94:
	mov byte ptr [rdx + rsi + 2], 0
	add rsi, 3
	cmp rcx, rsi
	jne .L112e94
.L112ea2:
	test al, al
	je .L112f0b
.L112ea6:
	add r12, qword ptr [rsp + 8]
	xor r14d, r14d
.L112eae:
	mov rdi, rbx
	mov esi, 8
	call get_bits
	mov rdi, rbx
	mov esi, 8
	call get_bits
	mov rdi, rbx
	mov esi, 8
	mov byte ptr [r12 + r14], al
	call get_bits
	mov byte ptr [r12 + r14 + 16], al
	movzx ecx, byte ptr [r12 + r14]
	cmp dword ptr [rbx + 216], ecx
	jle .L111312
	movzx eax, al
	cmp eax, dword ptr [rbx + 360]
	jge .L111312
	movzx eax, byte ptr [r13 + 10]
	inc r14
	cmp r14, rax
	jb .L112eae
.L112f0b:
	mov rdx, qword ptr [rsp]
	movsxd rax, dword ptr [rbx + 504]
	add qword ptr [rsp + 8], 48
	inc rdx
	mov qword ptr [rsp], rdx
	cmp rdx, rax
	jl .L112cf3
.L112f2c:
	mov rdi, rbx
	mov esi, 6
	call get_bits
	lea ecx, [rax + 1]
	mov dword ptr [rbx + 520], ecx
	cmp eax, 2147483647
	jae .L112fe6
	lea r14, [rbx + 528]
	xor r15d, r15d
.L112f57:
	mov rdi, rbx
	mov esi, 1
	call get_bits
	mov rdi, rbx
	mov esi, 16
	mov byte ptr [r14 - 4], al
	call get_bits
	mov rdi, rbx
	mov esi, 16
	mov word ptr [r14 - 2], ax
	call get_bits
	mov rdi, rbx
	mov esi, 8
	mov word ptr [r14], ax
	call get_bits
	mov byte ptr [r14 - 3], al
	cmp dword ptr [rbx + 1848], 0
	js .L113110
	cmp word ptr [r14 - 2], 0
	jne .L111312
	cmp word ptr [r14], 0
	jne .L111312
	movzx eax, al
	cmp eax, dword ptr [rbx + 504]
	jge .L111312
	movsxd rax, dword ptr [rbx + 520]
	inc r15
	add r14, 6
	cmp r15, rax
	jl .L112f57
.L112fe6:
	mov rdi, rbx
	call get8_packet_raw
	cmp eax, -1
	jne .L112fe6
	mov dword ptr [rbx + 1304], 0
	cmp dword ptr [rbx + 4], 0
	jle .L1130a0
	mov r15, qword ptr [rip + memset_ptr]
	xor r14d, r14d
.L113011:
	mov esi, dword ptr [rbx + 196]
	mov rdi, rbx
	shl esi, 2
	call setup_malloc
	mov qword ptr [rbx + 8*r14 + 920], rax
	mov rdi, rbx
	mov esi, dword ptr [rbx + 196]
	add esi, esi
	call setup_malloc
	mov rdi, rbx
	mov rsi, qword ptr [rsp + 32]
	mov qword ptr [rbx + 8*r14 + 1176], rax
	call setup_malloc
	mov qword ptr [rbx + 8*r14 + 1312], rax
	mov rdi, qword ptr [rbx + 8*r14 + 920]
	test rdi, rdi
	je .L1132a8
	cmp qword ptr [rbx + 8*r14 + 1176], 0
	je .L1132a8
	test rax, rax
	je .L1132a8
	movsxd rdx, dword ptr [rbx + 196]
	xor esi, esi
	shl rdx, 2
	call r15
	movsxd rax, dword ptr [rbx + 4]
	inc r14
	cmp r14, rax
	jl .L113011
.L1130a0:
	mov edx, dword ptr [rbx + 192]
	mov rdi, rbx
	xor esi, esi
	call init_blocksize
	test eax, eax
	je .L111284
	mov edx, dword ptr [rbx + 196]
	mov rdi, rbx
	mov esi, 1
	call init_blocksize
	test eax, eax
	je .L111284
	mov rax, qword ptr [rbx + 192]
	mov esi, dword ptr [rbx + 196]
	mov qword ptr [rbx + 184], rax
	lea ecx, [rsi + rsi]
	movsxd rdi, dword ptr [rbx + 360]
	test rdi, rdi
	jle .L113269
	mov r8, qword ptr [rbx + 496]
	xor r9d, r9d
	xor r10d, r10d
	add r8, 8
	jmp .L113227
.L113110:
	mov dword ptr [rbx + 180], 10
	jmp .L111284
.L11311f:
	mov eax, 10
	jmp .L1128d2
.L113129:
	mov dword ptr [rsp + 8], 10
.L113131:
	mov eax, dword ptr [rsp + 8]
	jmp .L1128d2
.L11313a:
	mov r14, qword ptr [rbx + 352]
	mov rdi, rbx
	mov esi, 8
	call get_bits
	mov rdi, rbx
	mov esi, 16
	mov byte ptr [r14 + r12], al
	call get_bits
	mov rdi, rbx
	mov esi, 16
	mov word ptr [r14 + r12 + 2], ax
	call get_bits
	mov rdi, rbx
	mov esi, 6
	mov word ptr [r14 + r12 + 4], ax
	call get_bits
	mov rdi, rbx
	mov esi, 8
	mov byte ptr [r14 + r12 + 6], al
	call get_bits
	mov rdi, rbx
	mov esi, 4
	mov byte ptr [r14 + r12 + 7], al
	call get_bits
	inc al
	mov byte ptr [r14 + r12 + 8], al
	je .L1131e1
	add qword ptr [rsp + 88], r14
	add r12, r14
	xor r14d, r14d
.L1131bd:
	mov rdi, rbx
	mov esi, 8
	call get_bits
	mov rcx, qword ptr [rsp + 88]
	mov byte ptr [rcx + r14], al
	inc r14
	movzx eax, byte ptr [r12 + 8]
	cmp r14, rax
	jb .L1131bd
.L1131e1:
	mov dword ptr [rbx + 180], 4
	jmp .L111284
.L1131f0:
	mov eax, edx
	mov r11d, dword ptr [r8 - 4]
	shr eax, 31
	add eax, edx
	mov edx, dword ptr [r8 - 8]
	sar eax
	cmp edx, eax
	cmovae edx, eax
	cmp r11d, eax
	cmovb eax, r11d
	sub eax, edx
	xor edx, edx
	div dword ptr [r8]
	cmp eax, r9d
	cmovg r9d, eax
	inc r10
	add r8, 32
	cmp rdi, r10
	je .L11325f
.L113227:
	cmp word ptr [rbx + 2*r10 + 364], 2
	mov edx, esi
	jne .L1131f0
	mov edx, dword ptr [rbx + 4]
	imul edx, esi
	jmp .L1131f0
.L11323d:
	mov dword ptr [rsp + 8], 3
	mov eax, dword ptr [rsp + 8]
	jmp .L1128d2
.L11324e:
	mov rax, qword ptr [rsp + 32]
	add eax, eax
	mov qword ptr [rsp + 32], rax
	jmp .L1128e6
.L11325f:
	lea eax, [8*r9 + 8]
	jmp .L11326e
.L113269:
	mov eax, 8
.L11326e:
	imul eax, dword ptr [rbx + 4]
	cmp ecx, eax
	cmova eax, ecx
	mov dword ptr [rbx + 12], eax
	cmp qword ptr [rbx + 152], 0
	je .L1132b7
	mov ecx, dword ptr [rbx + 172]
	cmp ecx, dword ptr [rbx + 160]
	jne .L1132f1
	movsxd rdx, dword ptr [rbx + 168]
	mov eax, eax
	lea rax, [rax + rdx + 1928]
	cmp rax, rcx
	jbe .L1132b7
.L1132a8:
	mov dword ptr [rbx + 180], 3
	jmp .L111284
.L1132b7:
	cmp dword ptr [rbx + 1832], -1
	je .L1132c9
	mov dword ptr [rbx + 96], 0
	jmp .L1132e7
.L1132c9:
	mov rax, qword ptr [rbx + 64]
	test rax, rax
	je .L1132d7
	sub eax, dword ptr [rbx + 72]
	jmp .L1132e4
.L1132d7:
	mov rdi, qword ptr [rbx + 48]
	call qword ptr [rip + ftell_ptr]
	sub eax, dword ptr [rbx + 56]
.L1132e4:
	mov dword ptr [rbx + 96], eax
.L1132e7:
	mov eax, 1
	jmp .L11125f
.L1132f1:
	lea rdi, [rip + aStartDecoder]
	lea rsi, [rip + aToolsAirplayRx_1]
	lea rcx, [rip + aFTempOffsetFAl]
	mov edx, 4273
	.byte 0x67,0xe8,0xdf,0x01,0xf6,0xff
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
	.size start_decoder, . - start_decoder
.endif

// Opens an Ogg Vorbis file by name.
.ifndef FROM_C_stb_vorbis_open_filename
	.section .text.stb_vorbis_open_filename,"ax",@progbits
	.globl stb_vorbis_open_filename
	.type stb_vorbis_open_filename,@function
stb_vorbis_open_filename:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov rbx, rsi
	lea rsi, [rip + aRb]
	mov r14, rdx
	call qword ptr [rip + fopen_ptr]
	test rax, rax
	je .L1133ad
	mov r13, qword ptr [rip + ftell_ptr]
	mov rdi, rax
	mov r15, rax
	call r13
	mov qword ptr [rbp - 48], r14
	mov r14, qword ptr [rip + fseek_ptr]
	mov rdi, r15
	xor esi, esi
	mov edx, 2
	mov r12, rax
	call r14
	mov rdi, r15
	call r13
	mov r13, rax
	mov esi, r12d
	mov rdi, r15
	xor edx, edx
	sub r13d, r12d
	call r14
	mov rcx, qword ptr [rbp - 48]
	mov rdi, r15
	mov esi, 1
	mov rdx, rbx
	mov r8d, r13d
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp stb_vorbis_open_file_section
.L1133ad:
	test rbx, rbx
	je .L1133b8
	mov dword ptr [rbx], 6
.L1133b8:
	xor eax, eax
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
	.size stb_vorbis_open_filename, . - stb_vorbis_open_filename
.endif

// Mixes float channels into interleaved 16 bit samples.
.ifndef FROM_C_convert_channels_short_interleaved
	.section .text.convert_channels_short_interleaved,"ax",@progbits
	.globl convert_channels_short_interleaved
	.type convert_channels_short_interleaved,@function
convert_channels_short_interleaved:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 280
	mov r10d, edx
	mov dword ptr [rbp - 48], r9d
	mov qword ptr [rbp - 64], rcx
	cmp edx, 6
	jg .L113d52
	cmp edi, 2
	jne .L113d52
	cmp r10d, 2
	je .L113d52
	movsxd rax, r10d
	lea rcx, [rip + vorbis_data_3483a70]
	vmovss xmm10, dword ptr [rip + int_aedad8]
	vmovss xmm7, dword ptr [rip + int_aedc74]
	vbroadcastss xmm4, dword ptr [rip + int_aedd28]
	vbroadcastss xmm5, dword ptr [rip + int_aeddd0]
	vmovss xmm9, dword ptr [rip + int_aedbf4]
	vbroadcastss xmm3, dword ptr [rip + int_aedad8]
	vbroadcastss xmm6, dword ptr [rip + int_aedc74]
	vbroadcastss xmm11, dword ptr [rip + int_aedbf4]
	vbroadcastss ymm12, dword ptr [rip + int_aedad8]
	vbroadcastss ymm13, dword ptr [rip + int_aedd28]
	vbroadcastss ymm14, dword ptr [rip + int_aeddd0]
	vbroadcastss ymm15, dword ptr [rip + int_aedbf4]
	mov edi, r10d
	vxorps xmm0, xmm0, xmm0
	lea r13, [rip + jpt_11362D]
	vxorps xmm8, xmm8, xmm8
	mov qword ptr [rbp - 280], rsi
	mov dword ptr [rbp - 68], r10d
	lea rax, [rax + 2*rax]
	lea rax, [rcx + 2*rax]
	mov ecx, dword ptr [rbp - 48]
	mov qword ptr [rbp - 288], rcx
	movsxd rcx, r8d
	lea rdx, [4*rcx + 32]
	shl rcx, 2
	mov qword ptr [rbp - 264], rcx
	lea rcx, [rsi + 48]
	mov qword ptr [rbp - 256], rdx
	mov qword ptr [rbp - 272], rcx
	mov cl, 1
	jmp .L1134ef
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L1134e0:
	test byte ptr [rbp - 100], 1
	mov ecx, 0
	je .L113fa2
.L1134ef:
	cmp dword ptr [rbp - 48], 0
	mov r14, qword ptr [rbp - 64]
	mov dword ptr [rbp - 100], ecx
	jle .L1134e0
	mov rdx, qword ptr [rbp - 256]
	mov r11, qword ptr [rbp - 264]
	mov ecx, 16
	xor esi, esi
	xor ebx, ebx
	xor r15d, r15d
	mov qword ptr [rbp - 56], rcx
	mov qword ptr [rbp - 88], rdx
	jmp .L113548
.L113520:
	mov rsi, qword ptr [rbp - 304]
	add qword ptr [rbp - 88], 64
	mov r10d, dword ptr [rbp - 68]
	add r15d, -16
	add r11, 64
	add ebx, 32
	add rsi, 16
	cmp rsi, qword ptr [rbp - 288]
	jae .L1134e0
.L113548:
	mov edx, dword ptr [rbp - 48]
	mov rcx, qword ptr [rbp - 56]
	lea r9d, [rcx + rsi]
	mov qword ptr [rbp - 248], r15
	mov dword ptr [rbp - 104], ebx
	mov qword ptr [rbp - 304], rsi
	vmovups ymmword ptr [rbp - 144], ymm0
	vmovups ymmword ptr [rbp - 176], ymm0
	vmovups ymmword ptr [rbp - 208], ymm0
	vmovups ymmword ptr [rbp - 240], ymm0
	mov qword ptr [rbp - 80], r9
	mov r8d, edx
	sub r8d, esi
	cmp r9d, edx
	cmovle r8d, ecx
	mov qword ptr [rbp - 56], r8
	test r10d, r10d
	jle .L113630
	mov r8, qword ptr [rbp - 80]
	mov r9d, dword ptr [rbp - 48]
	mov r10, qword ptr [rbp - 248]
	cmp r9d, r8d
	mov edx, r8d
	cmovl edx, r9d
	lea esi, [rdx + r10]
	mov qword ptr [rbp - 296], rdx
	movsxd rbx, esi
	mov ecx, ebx
	mov r15, rbx
	and ecx, 7
	test dl, 7
	mov edx, 8
	cmove rcx, rdx
	mov rdx, rbx
	and r15, -16
	and rbx, -4
	sub rdx, rcx
	cmp r9d, r8d
	mov qword ptr [rbp - 312], r15
	mov qword ptr [rbp - 96], rbx
	cmovl r8d, r9d
	xor r9d, r9d
	xor ebx, ebx
	movzx r9d, byte ptr [rax + r9]
	add r8d, r10d
	movsxd r15, r8d
	mov r8, r15
	mov r10, r15
	sub r8, rcx
	mov rcx, r15
	and r10, -4
	and r9d, 6
	and rcx, -16
	movsxd r9, dword ptr [r13 + 4*r9]
	add r9, r13
	jmp r9
.L113630:
	mov rcx, qword ptr [rbp - 56]
	mov ebx, dword ptr [rbp - 104]
	mov r15, qword ptr [rbp - 248]
	mov r9, qword ptr [rbp - 80]
	add ecx, ecx
	test ecx, ecx
	jle .L113520
	mov r8d, dword ptr [rbp - 48]
	mov rcx, qword ptr [rbp - 280]
	mov esi, r9d
	movsxd rdx, ebx
	cmp r8d, r9d
	lea rcx, [rcx + 2*rdx]
	cmovl esi, r8d
	add esi, r15d
	add esi, esi
	cmp esi, 4
	jae .L113680
	xor edx, edx
	jmp .L11389e
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L113680:
	cmp esi, 32
	jae .L11368c
	xor edx, edx
	jmp .L113822
.L11368c:
	mov r8, qword ptr [rbp - 272]
	mov r10d, dword ptr [rbp - 48]
	vmovaps xmm11, xmm4
	vmovaps ymm4, ymm15
	vmovaps ymm15, ymm14
	vmovaps ymm14, ymm13
	vbroadcastss ymm13, dword ptr [rip + int_aedc74]
	lea r8, [r8 + 2*rdx]
	mov edx, esi
	and edx, -32
	cmp r10d, r9d
	cmovl r9d, r10d
	xor r10d, r10d
	add r9d, r15d
	add r9d, r9d
	and r9d, -32
	nop
.L1136d0:
	vmovups ymm8, ymmword ptr [rbp + 4*r10 - 208]
	vmovups ymm7, ymmword ptr [rbp + 4*r10 - 240]
	vmovups ymm9, ymmword ptr [rbp + 4*r10 - 176]
	vmovups ymm10, ymmword ptr [rbp + 4*r10 - 144]
	vminps ymm8, ymm8, ymm12
	vminps ymm7, ymm7, ymm12
	vminps ymm9, ymm9, ymm12
	vminps ymm10, ymm10, ymm12
	vmaxps ymm8, ymm8, ymm13
	vmaxps ymm7, ymm7, ymm13
	vmaxps ymm9, ymm9, ymm13
	vmaxps ymm10, ymm10, ymm13
	vcmpltps ymm2, ymm0, ymm8
	vcmpltps ymm1, ymm0, ymm7
	vcmpltps ymm3, ymm0, ymm9
	vcmpltps ymm6, ymm0, ymm10
	vblendvps ymm2, ymm15, ymm14, ymm2
	vblendvps ymm1, ymm15, ymm14, ymm1
	vblendvps ymm3, ymm15, ymm14, ymm3
	vblendvps ymm6, ymm15, ymm14, ymm6
	vfmadd231ps ymm2, ymm4, ymm8
	vfmadd231ps ymm1, ymm4, ymm7
	vfmadd231ps ymm3, ymm4, ymm9
	vfmadd231ps ymm6, ymm4, ymm10
	vcvttps2dq ymm2, ymm2
	vcvttps2dq ymm1, ymm1
	vcvttps2dq ymm3, ymm3
	vcvttps2dq ymm6, ymm6
	vextracti128 xmm8, ymm2, 1
	vextracti128 xmm7, ymm1, 1
	vextracti128 xmm9, ymm3, 1
	vpackssdw xmm2, xmm2, xmm8
	vextracti128 xmm8, ymm6, 1
	vpackssdw xmm1, xmm1, xmm7
	vpackssdw xmm3, xmm3, xmm9
	vpackssdw xmm6, xmm6, xmm8
	vmovdqu xmmword ptr [r8 + 2*r10 - 48], xmm1
	vmovdqu xmmword ptr [r8 + 2*r10 - 32], xmm2
	vmovdqu xmmword ptr [r8 + 2*r10 - 16], xmm3
	vmovdqu xmmword ptr [r8 + 2*r10], xmm6
	add r10, 32
	cmp r9, r10
	jne .L1136d0
	vmovaps ymm13, ymm14
	vmovaps ymm14, ymm15
	vmovaps ymm15, ymm4
	vmovaps xmm4, xmm11
	vmovss xmm10, dword ptr [rip + int_aedad8]
	vmovss xmm7, dword ptr [rip + int_aedc74]
	vmovss xmm9, dword ptr [rip + int_aedbf4]
	vbroadcastss xmm3, dword ptr [rip + int_aedad8]
	vbroadcastss xmm6, dword ptr [rip + int_aedc74]
	vbroadcastss xmm11, dword ptr [rip + int_aedbf4]
	mov r9, qword ptr [rbp - 80]
	vpxor xmm8, xmm8, xmm8
	cmp edx, esi
	je .L113520
	test sil, 28
	je .L11389e
.L113822:
	mov r10d, dword ptr [rbp - 48]
	mov r8, rdx
	mov edx, esi
	vxorps xmm12, xmm12, xmm12
	and edx, -4
	cmp r10d, r9d
	cmovl r9d, r10d
	add r9d, r15d
	add r9d, r9d
	and r9d, -4
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L113850:
	vmovaps xmm1, xmmword ptr [rbp + 4*r8 - 240]
	vminps xmm1, xmm1, xmm3
	vmaxps xmm1, xmm1, xmm6
	vcmpltps xmm2, xmm12, xmm1
	vblendvps xmm2, xmm5, xmm4, xmm2
	vfmadd231ps xmm2, xmm11, xmm1
	vcvttps2dq xmm1, xmm2
	vpackssdw xmm1, xmm1, xmm1
	vmovq qword ptr [rcx + 2*r8], xmm1
	add r8, 4
	cmp r9, r8
	jne .L113850
	vbroadcastss ymm12, dword ptr [rip + int_aedad8]
	mov r9, qword ptr [rbp - 80]
	cmp edx, esi
	je .L113520
.L11389e:
	mov esi, dword ptr [rbp - 48]
	cmp esi, r9d
	cmovl r9d, esi
	add r9d, r15d
	add r9d, r9d
	.byte 0x66,0x90
.L1138b0:
	vmovss xmm1, dword ptr [rbp + 4*rdx - 240]
	vminss xmm1, xmm1, xmm10
	vmaxss xmm1, xmm1, xmm7
	vcmpltss xmm2, xmm8, xmm1
	vblendvps xmm2, xmm5, xmm4, xmm2
	vfmadd231ss xmm2, xmm1, xmm9
	vcvttss2si esi, xmm2
	mov word ptr [rcx + 2*rdx], si
	inc rdx
	cmp r9, rdx
	jne .L1138b0
	jmp .L113520
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	cmp dword ptr [rbp - 56], 0
	jle .L113d30
	mov r12, qword ptr [r14 + 8*rbx]
	mov r9d, 0
	cmp esi, 9
	jb .L1139b1
	lea r9, [r12 + r11]
	xor r14d, r14d
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L113920:
	vmovups ymm1, ymmword ptr [rbp + 8*r14 - 236]
	vshufps ymm1, ymm1, ymmword ptr [rbp + 8*r14 - 204], 136
	vpermpd ymm1, ymm1, 216
	vaddps ymm1, ymm1, ymmword ptr [r9 + 4*r14]
	vextractf128 xmm2, ymm1, 1
	vmovss dword ptr [rbp + 8*r14 - 236], xmm1
	vextractps dword ptr [rbp + 8*r14 - 228], xmm1, 1
	vextractps dword ptr [rbp + 8*r14 - 220], xmm1, 2
	vextractps dword ptr [rbp + 8*r14 - 212], xmm1, 3
	vmovss dword ptr [rbp + 8*r14 - 204], xmm2
	vextractps dword ptr [rbp + 8*r14 - 196], xmm2, 1
	vextractps dword ptr [rbp + 8*r14 - 188], xmm2, 2
	vextractps dword ptr [rbp + 8*r14 - 180], xmm2, 3
	add r14, 8
	cmp r8, r14
	jne .L113920
	mov r14, qword ptr [rbp - 64]
	mov r9, rdx
.L1139b1:
	add r12, r11
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1139c0:
	vmovss xmm1, dword ptr [r12 + 4*r9]
	vaddss xmm1, xmm1, dword ptr [rbp + 8*r9 - 236]
	vmovss dword ptr [rbp + 8*r9 - 236], xmm1
	inc r9
	cmp r15, r9
	jne .L1139c0
	jmp .L113d30
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	cmp dword ptr [rbp - 56], 0
	jle .L113d30
	mov r12, qword ptr [r14 + 8*rbx]
	mov r9d, 0
	cmp esi, 9
	jb .L113ab1
	lea r9, [r12 + r11]
	xor r14d, r14d
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L113a20:
	vmovups ymm1, ymmword ptr [rbp + 8*r14 - 240]
	vshufps ymm1, ymm1, ymmword ptr [rbp + 8*r14 - 208], 136
	vpermpd ymm1, ymm1, 216
	vaddps ymm1, ymm1, ymmword ptr [r9 + 4*r14]
	vextractf128 xmm2, ymm1, 1
	vmovss dword ptr [rbp + 8*r14 - 240], xmm1
	vextractps dword ptr [rbp + 8*r14 - 232], xmm1, 1
	vextractps dword ptr [rbp + 8*r14 - 224], xmm1, 2
	vextractps dword ptr [rbp + 8*r14 - 216], xmm1, 3
	vmovss dword ptr [rbp + 8*r14 - 208], xmm2
	vextractps dword ptr [rbp + 8*r14 - 200], xmm2, 1
	vextractps dword ptr [rbp + 8*r14 - 192], xmm2, 2
	vextractps dword ptr [rbp + 8*r14 - 184], xmm2, 3
	add r14, 8
	cmp r8, r14
	jne .L113a20
	mov r14, qword ptr [rbp - 64]
	mov r9, rdx
.L113ab1:
	add r12, r11
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L113ac0:
	vmovss xmm1, dword ptr [r12 + 4*r9]
	vaddss xmm1, xmm1, dword ptr [rbp + 8*r9 - 240]
	vmovss dword ptr [rbp + 8*r9 - 240], xmm1
	inc r9
	cmp r15, r9
	jne .L113ac0
	jmp .L113d30
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
	cmp dword ptr [rbp - 56], 0
	jle .L113d30
	mov r12, qword ptr [r14 + 8*rbx]
	mov r14d, 0
	cmp esi, 4
	jb .L113cef
	mov r9d, 0
	cmp esi, 16
	jb .L113c73
	mov r9, qword ptr [rbp - 88]
	xor r14d, r14d
	add r9, r12
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L113b30:
	vmovups ymm3, ymmword ptr [rbp + 8*r14 - 240]
	vmovups ymm6, ymmword ptr [rbp + 8*r14 - 208]
	vmovups ymm1, ymmword ptr [r9 + 4*r14 - 32]
	vmovups ymm7, ymmword ptr [rbp + 8*r14 - 176]
	vmovups ymm8, ymmword ptr [rbp + 8*r14 - 144]
	vmovups ymm2, ymmword ptr [r9 + 4*r14]
	vshufps ymm9, ymm3, ymm6, 136
	vshufps ymm3, ymm3, ymm6, 221
	vshufps ymm6, ymm7, ymm8, 136
	vshufps ymm7, ymm7, ymm8, 221
	vpermpd ymm9, ymm9, 216
	vpermpd ymm3, ymm3, 216
	vpermpd ymm6, ymm6, 216
	vpermpd ymm7, ymm7, 216
	vaddps ymm8, ymm9, ymm1
	vaddps ymm1, ymm1, ymm3
	vaddps ymm6, ymm2, ymm6
	vaddps ymm2, ymm2, ymm7
	vunpckhps ymm3, ymm8, ymm1
	vunpcklps ymm1, ymm8, ymm1
	vperm2f128 ymm7, ymm1, ymm3, 49
	vperm2f128 ymm1, ymm1, ymm3, 32
	vmovups ymmword ptr [rbp + 8*r14 - 240], ymm1
	vunpckhps ymm1, ymm6, ymm2
	vunpcklps ymm2, ymm6, ymm2
	vmovups ymmword ptr [rbp + 8*r14 - 208], ymm7
	vperm2f128 ymm3, ymm2, ymm1, 49
	vperm2f128 ymm1, ymm2, ymm1, 32
	vmovups ymmword ptr [rbp + 8*r14 - 176], ymm1
	vmovups ymmword ptr [rbp + 8*r14 - 144], ymm3
	add r14, 16
	cmp rcx, r14
	jne .L113b30
	mov r14, qword ptr [rbp - 312]
	cmp r14d, esi
	jne .L113c40
	vmovss xmm7, dword ptr [rip + int_aedc74]
	vmovss xmm9, dword ptr [rip + int_aedbf4]
	vbroadcastss xmm3, dword ptr [rip + int_aedad8]
	vbroadcastss xmm6, dword ptr [rip + int_aedc74]
	mov r14, qword ptr [rbp - 64]
	vxorps xmm8, xmm8, xmm8
	jmp .L113d30
	.byte 0x0f,0x1f,0x40,0x00
.L113c40:
	vmovss xmm7, dword ptr [rip + int_aedc74]
	vmovss xmm9, dword ptr [rip + int_aedbf4]
	vbroadcastss xmm3, dword ptr [rip + int_aedad8]
	vbroadcastss xmm6, dword ptr [rip + int_aedc74]
	test byte ptr [rbp - 296], 12
	mov r9, r14
	vxorps xmm8, xmm8, xmm8
	je .L113cef
.L113c73:
	lea r14, [r12 + r11]
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L113c80:
	vmovaps xmm2, xmmword ptr [rbp + 8*r9 - 240]
	vmovaps xmm3, xmmword ptr [rbp + 8*r9 - 224]
	vmovups xmm1, xmmword ptr [r14 + 4*r9]
	vshufps xmm6, xmm2, xmm3, 136
	vshufps xmm2, xmm2, xmm3, 221
	vaddps xmm3, xmm1, xmm6
	vaddps xmm1, xmm1, xmm2
	vunpckhps xmm2, xmm3, xmm1
	vunpcklps xmm1, xmm3, xmm1
	vmovaps xmmword ptr [rbp + 8*r9 - 240], xmm1
	vmovaps xmmword ptr [rbp + 8*r9 - 224], xmm2
	add r9, 4
	cmp r10, r9
	jne .L113c80
	vbroadcastss xmm3, dword ptr [rip + int_aedad8]
	vbroadcastss xmm6, dword ptr [rip + int_aedc74]
	mov r9, qword ptr [rbp - 96]
	mov r14, r9
	cmp r9d, esi
	je .L113d26
.L113cef:
	add r12, r11
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L113d00:
	vmovsd xmm1, qword ptr [rbp + 8*r14 - 240]
	vbroadcastss xmm2, dword ptr [r12 + 4*r14]
	vaddps xmm1, xmm2, xmm1
	vmovlps qword ptr [rbp + 8*r14 - 240], xmm1
	inc r14
	cmp r15, r14
	jne .L113d00
.L113d26:
	mov r14, qword ptr [rbp - 64]
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L113d30:
	inc rbx
	cmp rbx, rdi
	je .L113630
	movzx r9d, byte ptr [rax + rbx]
	and r9d, 6
	movsxd r9, dword ptr [r13 + 4*r9]
	add r9, r13
	jmp r9
	ud2
.L113d52:
	cmp edi, r10d
	cmovl r10d, edi
	cmp dword ptr [rbp - 48], 0
	jle .L113fa2
	vmovss xmm2, dword ptr [rip + int_aedad8]
	vmovss xmm3, dword ptr [rip + int_aedc74]
	vbroadcastss xmm5, dword ptr [rip + int_aedd28]
	vbroadcastss xmm6, dword ptr [rip + int_aeddd0]
	vmovss xmm7, dword ptr [rip + int_aedbf4]
	vbroadcastss xmm8, dword ptr [rip + int_aedad8]
	vbroadcastss xmm9, dword ptr [rip + int_aedc74]
	vbroadcastss xmm11, dword ptr [rip + int_aedbf4]
	mov eax, dword ptr [rbp - 48]
	mov r13d, r10d
	mov r14d, r10d
	movsxd rbx, r8d
	mov r12, rsi
	xor r8d, r8d
	vxorps xmm4, xmm4, xmm4
	vxorps xmm10, xmm10, xmm10
	mov dword ptr [rbp - 88], edi
	mov dword ptr [rbp - 68], r10d
	shr r14d, 2
	shl r14d, 3
	mov qword ptr [rbp - 96], rax
	mov eax, r13d
	and eax, 2147483644
	mov qword ptr [rbp - 48], rax
	add eax, eax
	mov qword ptr [rbp - 80], rax
	jmp .L113dfd
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L113df0:
	inc r8
	cmp r8, qword ptr [rbp - 96]
	je .L113fa2
.L113dfd:
	test r10d, r10d
	jle .L113e20
	mov r11, r12
	cmp r10d, 4
	jae .L113e30
	xor eax, eax
	mov r12, r11
	jmp .L113ed0
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L113e20:
	xor r15d, r15d
	jmp .L113f1c
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L113e30:
	mov rax, qword ptr [rbp - 80]
	mov r9, qword ptr [rbp - 64]
	xor ecx, ecx
	mov qword ptr [rbp - 56], r8
	lea r12, [r11 + rax]
	lea rax, [4*r8]
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L113e50:
	mov rdx, qword ptr [r9 + 4*rcx]
	mov rsi, qword ptr [r9 + 4*rcx + 8]
	mov rdi, qword ptr [r9 + 4*rcx + 16]
	mov r8, qword ptr [r9 + 4*rcx + 24]
	add rdx, rax
	add rsi, rax
	add rdi, rax
	add r8, rax
	vmovss xmm0, dword ptr [rdx + 4*rbx]
	vinsertps xmm0, xmm0, dword ptr [rsi + 4*rbx], 16
	vinsertps xmm0, xmm0, dword ptr [rdi + 4*rbx], 32
	vinsertps xmm0, xmm0, dword ptr [r8 + 4*rbx], 48
	vminps xmm0, xmm0, xmm8
	vmaxps xmm0, xmm0, xmm9
	vcmpltps xmm1, xmm10, xmm0
	vblendvps xmm1, xmm6, xmm5, xmm1
	vfmadd231ps xmm1, xmm11, xmm0
	vcvttps2dq xmm0, xmm1
	vpackssdw xmm0, xmm0, xmm0
	vmovq qword ptr [r11 + rcx], xmm0
	add rcx, 8
	cmp r14, rcx
	jne .L113e50
	mov rcx, qword ptr [rbp - 48]
	mov edi, dword ptr [rbp - 88]
	mov r8, qword ptr [rbp - 56]
	mov r15d, r10d
	mov rax, rcx
	cmp ecx, r13d
	je .L113f1c
.L113ed0:
	mov rsi, qword ptr [rbp - 64]
	lea rcx, [4*r8]
	.byte 0x0f,0x1f,0x40,0x00
.L113ee0:
	mov rdx, qword ptr [rsi + 8*rax]
	inc rax
	add rdx, rcx
	vmovss xmm0, dword ptr [rdx + 4*rbx]
	vminss xmm0, xmm0, xmm2
	vmaxss xmm0, xmm0, xmm3
	vcmpltss xmm1, xmm4, xmm0
	vblendvps xmm1, xmm6, xmm5, xmm1
	vfmadd231ss xmm1, xmm0, xmm7
	vcvttss2si edx, xmm1
	mov word ptr [r12], dx
	add r12, 2
	cmp r13, rax
	jne .L113ee0
	mov r15d, r10d
.L113f1c:
	cmp r15d, edi
	jge .L113df0
	not r15d
	xor esi, esi
	mov qword ptr [rbp - 56], r8
	add r15d, edi
	mov rdi, r12
	lea rdx, [r15 + r15 + 2]
	call qword ptr [rip + memset_ptr]
	vbroadcastss xmm11, dword ptr [rip + int_aedbf4]
	vbroadcastss xmm9, dword ptr [rip + int_aedc74]
	vbroadcastss xmm8, dword ptr [rip + int_aedad8]
	vmovss xmm7, dword ptr [rip + int_aedbf4]
	vbroadcastss xmm6, dword ptr [rip + int_aeddd0]
	vbroadcastss xmm5, dword ptr [rip + int_aedd28]
	vmovss xmm3, dword ptr [rip + int_aedc74]
	vmovss xmm2, dword ptr [rip + int_aedad8]
	mov r8, qword ptr [rbp - 56]
	mov edi, dword ptr [rbp - 88]
	mov r10d, dword ptr [rbp - 68]
	vxorps xmm10, xmm10, xmm10
	vxorps xmm4, xmm4, xmm4
	lea r12, [r12 + 2*r15 + 2]
	jmp .L113df0
.L113fa2:
	add rsp, 280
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
	.size convert_channels_short_interleaved, . - convert_channels_short_interleaved
.endif

// Delivers interleaved 16 bit samples.
.ifndef FROM_C_stb_vorbis_get_samples_short_interleaved
	.section .text.stb_vorbis_get_samples_short_interleaved,"ax",@progbits
	.globl stb_vorbis_get_samples_short_interleaved
	.type stb_vorbis_get_samples_short_interleaved,@function
stb_vorbis_get_samples_short_interleaved:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov eax, ecx
	mov r15, rdx
	mov dword ptr [rbp - 44], esi
	mov r14, rdi
	xor ebx, ebx
	cdq
	idiv esi
	mov r12d, eax
	mov dword ptr [rbp - 48], eax
	jmp .L114019
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L113ff0:
	imul r13d, dword ptr [rbp - 44]
	mov dword ptr [r14 + 1884], r12d
	add r12d, eax
	mov dword ptr [r14 + 1888], r12d
	mov r12d, dword ptr [rbp - 48]
	movsxd rcx, r13d
	lea r15, [r15 + 2*rcx]
	test eax, eax
	je .L114160
.L114019:
	mov r13d, r12d
	sub r13d, ebx
	jle .L114160
	mov r8d, dword ptr [r14 + 1884]
	mov eax, dword ptr [r14 + 1888]
	sub eax, r8d
	lea ecx, [rax + rbx]
	cmp ecx, r12d
	cmovl r13d, eax
	test r13d, r13d
	je .L114068
	mov edx, dword ptr [r14 + 4]
	mov edi, dword ptr [rbp - 44]
	mov rsi, r15
	lea rcx, [r14 + 920]
	mov r9d, r13d
	vzeroupper
	call convert_channels_short_interleaved
	mov r8d, dword ptr [r14 + 1884]
.L114068:
	add r8d, r13d
	add ebx, r13d
	mov dword ptr [r14 + 1884], r8d
	cmp ebx, r12d
	je .L114150
	mov rdi, r14
	lea rsi, [rbp - 60]
	lea rdx, [rbp - 52]
	lea rcx, [rbp - 56]
	vzeroupper
	call vorbis_decode_packet_rest
	test eax, eax
	je .L114155
	mov r12d, dword ptr [rbp - 52]
	mov esi, dword ptr [rbp - 60]
	mov ecx, dword ptr [rbp - 56]
	mov rdi, r14
	mov edx, r12d
	call vorbis_finish_frame
	movsxd rcx, dword ptr [r14 + 4]
	test rcx, rcx
	jle .L113ff0
	movsxd rdx, r12d
	cmp ecx, 4
	jae .L1140d0
	xor esi, esi
	jmp .L114125
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L1140d0:
	vmovq xmm0, rdx
	mov esi, 7426
	xor r8d, r8d
	bextr edi, ecx, esi
	mov esi, ecx
	and esi, 2147483644
	shl rdi, 5
	vpbroadcastq ymm0, xmm0
	vpsllq ymm0, ymm0, 2
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L114100:
	vpaddq ymm1, ymm0, ymmword ptr [r14 + r8 + 920]
	vmovdqu ymmword ptr [r14 + r8 + 1048], ymm1
	add r8, 32
	cmp rdi, r8
	jne .L114100
	cmp esi, ecx
	je .L113ff0
.L114125:
	shl rdx, 2
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L114130:
	mov rdi, qword ptr [r14 + 8*rsi + 920]
	add rdi, rdx
	mov qword ptr [r14 + 8*rsi + 1048], rdi
	inc rsi
	cmp rcx, rsi
	jne .L114130
	jmp .L113ff0
.L114150:
	mov ebx, r12d
	jmp .L114160
.L114155:
	mov qword ptr [r14 + 1884], 0
.L114160:
	movsxd rax, ebx
	mov rdi, r14
	add qword ptr [r14 + 1456], rax
	vzeroupper
	.byte 0x67,0xe8,0x0a,0xa9,0xff,0xff
	test rax, rax
	je .L114195
	mov rcx, qword ptr [r14 + 1456]
	cmp rax, rcx
	jge .L114195
	mov rdx, rax
	sub eax, ecx
	add ebx, eax
	mov qword ptr [r14 + 1456], rdx
.L114195:
	mov eax, ebx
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
	int3
	.size stb_vorbis_get_samples_short_interleaved, . - stb_vorbis_get_samples_short_interleaved
.endif

// Reads an Ogg page header's position and size for seeking.
.ifndef FROM_C_get_seek_page_info
	.section .text.get_seek_page_info,"ax",@progbits
	.globl get_seek_page_info
	.type get_seek_page_info,@function
get_seek_page_info:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 288
	mov rcx, qword ptr [rdi + 64]
	mov r14, rsi
	mov rbx, rdi
	test rcx, rcx
	je .L11cd5d
	mov eax, dword ptr [rbx + 72]
	mov edx, ecx
	sub edx, eax
	mov qword ptr [r14], rdx
	jmp .L11cd76
.L11cd5d:
	mov rdi, qword ptr [rbx + 48]
	call qword ptr [rip + ftell_ptr]
	sub eax, dword ptr [rbx + 56]
	mov rcx, qword ptr [rbx + 64]
	mov qword ptr [r14], rax
	test rcx, rcx
	je .L11cdde
.L11cd76:
	lea rax, [rcx + 27]
	cmp rax, qword ptr [rbx + 80]
	jbe .L11cd91
.L11cd80:
	mov dword ptr [rbx + 176], 1
	xor eax, eax
	jmp .L11d015
.L11cd91:
	vmovdqu xmm0, xmmword ptr [rcx]
	vmovdqu xmm1, xmmword ptr [rcx + 11]
	vmovdqu xmmword ptr [rbp - 53], xmm1
	vmovdqa xmmword ptr [rbp - 64], xmm0
	mov qword ptr [rbx + 64], rax
.L11cda8:
	xor eax, eax
	cmp dword ptr [rbp - 64], 1399285583
	jne .L11d015
	movzx r15d, byte ptr [rbp - 38]
	mov rsi, qword ptr [rbx + 64]
	test rsi, rsi
	je .L11cdfe
	lea r12, [rsi + r15]
	cmp r12, qword ptr [rbx + 80]
	jbe .L11ce23
	mov dword ptr [rbx + 176], 1
	jmp .L11d015
.L11cdde:
	mov rcx, qword ptr [rbx + 48]
	lea rdi, [rbp - 64]
	mov esi, 27
	mov edx, 1
	call qword ptr [rip + fread_ptr]
	cmp rax, 1
	jne .L11cd80
	jmp .L11cda8
.L11cdfe:
	mov rcx, qword ptr [rbx + 48]
	lea rdi, [rbp - 320]
	mov edx, 1
	mov rsi, r15
	call qword ptr [rip + fread_ptr]
	cmp rax, 1
	jne .L11cd80
	jmp .L11ce37
.L11ce23:
	lea rdi, [rbp - 320]
	mov rdx, r15
	call qword ptr [rip + memcpy_ptr]
	mov qword ptr [rbx + 64], r12
.L11ce37:
	xor ecx, ecx
	test r15, r15
	je .L11cf64
	cmp r15b, 8
	jae .L11ce4f
	xor eax, eax
	jmp .L11cf50
.L11ce4f:
	cmp r15b, 32
	jae .L11ce5e
	xor eax, eax
	xor ecx, ecx
	jmp .L11cef8
.L11ce5e:
	mov eax, r15d
	vpxor xmm0, xmm0, xmm0
	xor ecx, ecx
	vpxor xmm1, xmm1, xmm1
	vpxor xmm2, xmm2, xmm2
	vpxor xmm3, xmm3, xmm3
	and eax, -32
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L11ce80:
	vpmovzxbd ymm5, qword ptr [rbp + rcx - 312]
	vpmovzxbd ymm4, qword ptr [rbp + rcx - 320]
	vpmovzxbd ymm6, qword ptr [rbp + rcx - 304]
	vpaddd ymm1, ymm1, ymm5
	vpmovzxbd ymm5, qword ptr [rbp + rcx - 296]
	vpaddd ymm0, ymm0, ymm4
	vpaddd ymm2, ymm2, ymm6
	add rcx, 32
	vpaddd ymm3, ymm3, ymm5
	cmp rax, rcx
	jne .L11ce80
	vpaddd ymm0, ymm1, ymm0
	vpaddd ymm0, ymm2, ymm0
	vpaddd ymm0, ymm3, ymm0
	vextracti128 xmm1, ymm0, 1
	vpaddd xmm0, xmm0, xmm1
	vpshufd xmm1, xmm0, 238
	vpaddd xmm0, xmm0, xmm1
	vpshufd xmm1, xmm0, 85
	vpaddd xmm0, xmm0, xmm1
	vmovd ecx, xmm0
	cmp eax, r15d
	je .L11cf62
	test r15b, 24
	je .L11cf50
.L11cef8:
	vmovd xmm0, ecx
	mov rdx, rax
	mov eax, r15d
	and eax, -8
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L11cf10:
	vpmovzxbd ymm1, qword ptr [rbp + rdx - 320]
	add rdx, 8
	vpaddd ymm0, ymm0, ymm1
	cmp rax, rdx
	jne .L11cf10
	vextracti128 xmm1, ymm0, 1
	vpaddd xmm0, xmm0, xmm1
	vpshufd xmm1, xmm0, 238
	vpaddd xmm0, xmm0, xmm1
	vpshufd xmm1, xmm0, 85
	vpaddd xmm0, xmm0, xmm1
	vmovd ecx, xmm0
	cmp eax, r15d
	je .L11cf62
	.byte 0x0f,0x1f,0x40,0x00
.L11cf50:
	movzx edx, byte ptr [rbp + rax - 320]
	inc rax
	add ecx, edx
	cmp r15, rax
	jne .L11cf50
.L11cf62:
	mov ecx, ecx
.L11cf64:
	mov rsi, qword ptr [r14]
	add r15, rcx
	lea rax, [rsi + r15 + 27]
	mov qword ptr [r14 + 8], rax
	mov rax, qword ptr [rbp - 58]
	mov qword ptr [r14 + 16], rax
	mov dword ptr [rbx + 176], 0
	cmp qword ptr [rbx + 64], 0
	je .L11cf9e
	mov eax, dword ptr [rbx + 88]
	cmp rsi, rax
	jge .L11cfc0
	add rsi, qword ptr [rbx + 72]
	mov qword ptr [rbx + 64], rsi
	jmp .L11d010
.L11cf9e:
	movabs rax, 4611686018427387905
	cmp rsi, rax
	jb .L11cfd4
	mov dword ptr [rbx + 176], 1
	mov rsi, -1
	jmp .L11cfda
.L11cfc0:
	mov rax, qword ptr [rbx + 80]
	mov qword ptr [rbx + 64], rax
	mov dword ptr [rbx + 176], 1
	jmp .L11d010
.L11cfd4:
	mov eax, dword ptr [rbx + 56]
	add rsi, rax
.L11cfda:
	mov rdi, qword ptr [rbx + 48]
	xor edx, edx
	vzeroupper
	call qword ptr [rip + fseek_ptr]
	mov ecx, eax
	mov eax, 1
	test ecx, ecx
	je .L11d015
	mov dword ptr [rbx + 176], 1
	mov edx, 2
	mov rdi, qword ptr [rbx + 48]
	mov esi, dword ptr [rbx + 56]
	call qword ptr [rip + fseek_ptr]
.L11d010:
	mov eax, 1
.L11d015:
	add rsp, 288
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
	.size get_seek_page_info, . - get_seek_page_info
.endif

// Checks the OggS pattern and starts the page.
.ifndef FROM_C_start_page
	.section .text.start_page,"ax",@progbits
	.globl start_page
	.type start_page,@function
start_page:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rax, qword ptr [rdi + 64]
	mov rbx, rdi
	test rax, rax
	je .L11d059
	cmp rax, qword ptr [rbx + 80]
	jae .L11d113
	lea rcx, [rax + 1]
	mov qword ptr [rbx + 64], rcx
	movzx eax, byte ptr [rax]
	jmp .L11d06c
.L11d059:
	mov rdi, qword ptr [rbx + 48]
	call qword ptr [rip + fgetc_ptr]
	cmp eax, -1
	je .L11d113
.L11d06c:
	cmp al, 79
	jne .L11d11d
	mov rax, qword ptr [rbx + 64]
	test rax, rax
	je .L11d094
	cmp rax, qword ptr [rbx + 80]
	jae .L11d113
	lea rcx, [rax + 1]
	mov qword ptr [rbx + 64], rcx
	movzx eax, byte ptr [rax]
	jmp .L11d0a3
.L11d094:
	mov rdi, qword ptr [rbx + 48]
	call qword ptr [rip + fgetc_ptr]
	cmp eax, -1
	je .L11d113
.L11d0a3:
	cmp al, 103
	jne .L11d11d
	mov rax, qword ptr [rbx + 64]
	test rax, rax
	je .L11d0c3
	cmp rax, qword ptr [rbx + 80]
	jae .L11d113
	lea rcx, [rax + 1]
	mov qword ptr [rbx + 64], rcx
	movzx eax, byte ptr [rax]
	jmp .L11d0d2
.L11d0c3:
	mov rdi, qword ptr [rbx + 48]
	call qword ptr [rip + fgetc_ptr]
	cmp eax, -1
	je .L11d113
.L11d0d2:
	cmp al, 103
	jne .L11d11d
	mov rax, qword ptr [rbx + 64]
	test rax, rax
	je .L11d0f2
	cmp rax, qword ptr [rbx + 80]
	jae .L11d113
	lea rcx, [rax + 1]
	mov qword ptr [rbx + 64], rcx
	movzx eax, byte ptr [rax]
	jmp .L11d101
.L11d0f2:
	mov rdi, qword ptr [rbx + 48]
	call qword ptr [rip + fgetc_ptr]
	cmp eax, -1
	je .L11d113
.L11d101:
	cmp al, 83
	jne .L11d11d
	mov rdi, rbx
	add rsp, 8
	pop rbx
	pop rbp
	.byte 0xe9,0x7d,0x00,0x00,0x00
.L11d113:
	mov dword ptr [rbx + 176], 1
.L11d11d:
	mov dword ptr [rbx + 180], 30
	xor eax, eax
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size start_page, . - start_page
.endif

// Skips bytes of the input.
.ifndef FROM_C_skip
	.section .text.skip,"ax",@progbits
	.globl skip
	.type skip,@function
skip:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov rax, qword ptr [rdi + 64]
	mov ebx, esi
	test rax, rax
	je .L11d161
	movsxd rcx, ebx
	add rax, rcx
	mov qword ptr [rdi + 64], rax
	cmp rax, qword ptr [rdi + 80]
	jb .L11d15c
	mov dword ptr [rdi + 176], 1
.L11d15c:
	pop rbx
	pop r14
	pop rbp
	ret
.L11d161:
	mov rax, qword ptr [rdi + 48]
	mov r14, rdi
	mov rdi, rax
	call qword ptr [rip + ftell_ptr]
	mov rdi, qword ptr [r14 + 48]
	movsxd rsi, ebx
	xor edx, edx
	add rsi, rax
	pop rbx
	pop r14
	pop rbp
	jmp qword ptr [rip + fseek_ptr]
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size skip, . - skip
.endif

// Reads the rest of an Ogg page header.
.ifndef FROM_C_start_page_no_capturepattern
	.section .text.start_page_no_capturepattern,"ax",@progbits
	.globl start_page_no_capturepattern
	.type start_page_no_capturepattern,@function
start_page_no_capturepattern:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	cmp byte ptr [rdi + 1829], 0
	mov rbx, rdi
	je .L11d1cc
	mov rax, qword ptr [rbx + 64]
	test rax, rax
	je .L11d1b8
	sub eax, dword ptr [rbx + 72]
	jmp .L11d1c5
.L11d1b8:
	mov rdi, qword ptr [rbx + 48]
	call qword ptr [rip + ftell_ptr]
	sub eax, dword ptr [rbx + 56]
.L11d1c5:
	add eax, -4
	mov qword ptr [rbx + 104], rax
.L11d1cc:
	mov rax, qword ptr [rbx + 64]
	test rax, rax
	je .L11d1e8
	cmp rax, qword ptr [rbx + 80]
	jae .L11d20c
	lea rcx, [rax + 1]
	mov qword ptr [rbx + 64], rcx
	movzx eax, byte ptr [rax]
	jmp .L11d1f7
.L11d1e8:
	mov rdi, qword ptr [rbx + 48]
	call qword ptr [rip + fgetc_ptr]
	cmp eax, -1
	je .L11d20c
.L11d1f7:
	test al, al
	je .L11d216
	mov dword ptr [rbx + 180], 31
	xor eax, eax
	jmp .L11d541
.L11d20c:
	mov dword ptr [rbx + 176], 1
.L11d216:
	mov rax, qword ptr [rbx + 64]
	test rax, rax
	je .L11d232
	cmp rax, qword ptr [rbx + 80]
	jae .L11d241
	lea rcx, [rax + 1]
	mov qword ptr [rbx + 64], rcx
	movzx eax, byte ptr [rax]
	jmp .L11d24d
.L11d232:
	mov rdi, qword ptr [rbx + 48]
	call qword ptr [rip + fgetc_ptr]
	cmp eax, -1
	jne .L11d24d
.L11d241:
	mov dword ptr [rbx + 176], 1
	xor eax, eax
.L11d24d:
	mov r12, qword ptr [rip + fgetc_ptr]
	mov r14, -8
	xor r15d, r15d
	mov byte ptr [rbx + 1827], al
	jmp .L11d291
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L11d270:
	mov dword ptr [rbx + 176], 1
	xor eax, eax
.L11d27c:
	add r14, 8
	movzx eax, al
	shlx rax, rax, r14
	add r15, rax
	cmp r14, 56
	jae .L11d2be
.L11d291:
	mov rax, qword ptr [rbx + 64]
	test rax, rax
	je .L11d2b0
	cmp rax, qword ptr [rbx + 80]
	jae .L11d270
	lea rcx, [rax + 1]
	mov qword ptr [rbx + 64], rcx
	movzx eax, byte ptr [rax]
	jmp .L11d27c
	nop dword ptr [rax]
.L11d2b0:
	mov rdi, qword ptr [rbx + 48]
	call r12
	cmp eax, -1
	jne .L11d27c
	jmp .L11d270
.L11d2be:
	mov rax, r15
	shr rax, 50
	je .L11d2d8
	mov dword ptr [rbx + 180], 39
	xor eax, eax
	jmp .L11d541
.L11d2d8:
	mov rdi, rbx
	call get32
	mov rdi, rbx
	call get32
	mov eax, eax
	mov rdi, rbx
	mov qword ptr [rbx + 1560], rax
	call get32
	mov rax, qword ptr [rbx + 64]
	test rax, rax
	je .L11d32a
	mov rcx, qword ptr [rbx + 80]
	cmp rax, rcx
	jae .L11d33f
	lea rsi, [rax + 1]
	lea r14, [rbx + 1572]
	mov qword ptr [rbx + 64], rsi
	movzx r12d, byte ptr [rax]
	mov dword ptr [rbx + 1568], r12d
	mov rax, r12
	jmp .L11d36a
.L11d32a:
	mov rdi, qword ptr [rbx + 48]
	call qword ptr [rip + fgetc_ptr]
	cmp eax, -1
	je .L11d33f
	movzx r12d, al
	jmp .L11d34c
.L11d33f:
	mov dword ptr [rbx + 176], 1
	xor r12d, r12d
.L11d34c:
	mov rsi, qword ptr [rbx + 64]
	lea r14, [rbx + 1572]
	mov eax, r12d
	mov dword ptr [rbx + 1568], r12d
	test rsi, rsi
	je .L11d389
	mov rcx, qword ptr [rbx + 80]
.L11d36a:
	lea r13, [rsi + rax]
	cmp r13, rcx
	ja .L11d3fd
	mov rdi, r14
	mov rdx, rax
	call qword ptr [rip + memcpy_ptr]
	mov qword ptr [rbx + 64], r13
	jmp .L11d3ab
.L11d389:
	mov rcx, qword ptr [rbx + 48]
	mov edx, 1
	mov rdi, r14
	mov rsi, rax
	call qword ptr [rip + fread_ptr]
	cmp rax, 1
	jne .L11d3fd
	mov r12d, dword ptr [rbx + 1568]
.L11d3ab:
	mov eax, r12d
	mov ecx, r12d
	mov dword ptr [rbx + 1856], 4294967294
	lea rdx, [rax + r14 - 1]
.L11d3c0:
	test ecx, ecx
	jle .L11d3dc
	dec ecx
	cmp byte ptr [rdx], -1
	lea rdx, [rdx - 1]
	je .L11d3c0
	mov dword ptr [rbx + 1856], ecx
	mov qword ptr [rbx + 1864], r15
.L11d3dc:
	cmp byte ptr [rbx + 1829], 0
	je .L11d532
	test r12d, r12d
	jle .L11d415
	cmp r12d, 8
	jae .L11d41c
	xor ecx, ecx
	xor edx, edx
	jmp .L11d510
.L11d3fd:
	movabs rax, 42949672961
	mov qword ptr [rbx + 176], rax
	xor eax, eax
	jmp .L11d541
.L11d415:
	xor edx, edx
	jmp .L11d51f
.L11d41c:
	cmp r12d, 32
	jae .L11d42b
	xor ecx, ecx
	xor edx, edx
	jmp .L11d4b8
.L11d42b:
	mov ecx, eax
	vpxor xmm0, xmm0, xmm0
	xor edx, edx
	vpxor xmm1, xmm1, xmm1
	vpxor xmm2, xmm2, xmm2
	vpxor xmm3, xmm3, xmm3
	and ecx, 2147483616
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L11d450:
	vpmovzxbd ymm5, qword ptr [r14 + rdx + 8]
	vpmovzxbd ymm4, qword ptr [r14 + rdx]
	vpmovzxbd ymm6, qword ptr [r14 + rdx + 16]
	vpaddd ymm1, ymm1, ymm5
	vpmovzxbd ymm5, qword ptr [r14 + rdx + 24]
	vpaddd ymm0, ymm0, ymm4
	vpaddd ymm2, ymm2, ymm6
	add rdx, 32
	vpaddd ymm3, ymm3, ymm5
	cmp rcx, rdx
	jne .L11d450
	vpaddd ymm0, ymm1, ymm0
	vpaddd ymm0, ymm2, ymm0
	vpaddd ymm0, ymm3, ymm0
	vextracti128 xmm1, ymm0, 1
	vpaddd xmm0, xmm0, xmm1
	vpshufd xmm1, xmm0, 238
	vpaddd xmm0, xmm0, xmm1
	vpshufd xmm1, xmm0, 85
	vpaddd xmm0, xmm0, xmm1
	vmovd edx, xmm0
	cmp ecx, eax
	je .L11d51f
	test al, 24
	je .L11d510
.L11d4b8:
	vmovd xmm0, edx
	mov rsi, rcx
	mov ecx, eax
	and ecx, 2147483640
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L11d4d0:
	vpmovzxbd ymm1, qword ptr [r14 + rsi]
	add rsi, 8
	vpaddd ymm0, ymm0, ymm1
	cmp rcx, rsi
	jne .L11d4d0
	vextracti128 xmm1, ymm0, 1
	vpaddd xmm0, xmm0, xmm1
	vpshufd xmm1, xmm0, 238
	vpaddd xmm0, xmm0, xmm1
	vpshufd xmm1, xmm0, 85
	vpaddd xmm0, xmm0, xmm1
	vmovd edx, xmm0
	cmp ecx, eax
	je .L11d51f
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L11d510:
	movzx esi, byte ptr [r14 + rcx]
	inc rcx
	add edx, esi
	cmp rax, rcx
	jne .L11d510
.L11d51f:
	lea eax, [r12 + rdx + 27]
	cdqe
	add rax, qword ptr [rbx + 104]
	mov qword ptr [rbx + 112], rax
	mov qword ptr [rbx + 120], r15
.L11d532:
	mov eax, 1
	mov dword ptr [rbx + 1832], 0
.L11d541:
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
	int3
	.size start_page_no_capturepattern, . - start_page_no_capturepattern
.endif

// Reads one byte.
.ifndef FROM_C_get8
	.section .text.get8,"ax",@progbits
	.globl get8
	.type get8,@function
get8:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rax, qword ptr [rdi + 64]
	test rax, rax
	je .L11d582
	cmp rax, qword ptr [rdi + 80]
	jae .L11d5a0
	lea rcx, [rax + 1]
	mov qword ptr [rdi + 64], rcx
	movzx eax, byte ptr [rax]
	jmp .L11d5ac
.L11d582:
	mov rbx, rdi
	mov rdi, qword ptr [rdi + 48]
	call qword ptr [rip + fgetc_ptr]
	cmp eax, -1
	jne .L11d5ac
	mov dword ptr [rbx + 176], 1
	jmp .L11d5aa
.L11d5a0:
	mov dword ptr [rdi + 176], 1
.L11d5aa:
	xor eax, eax
.L11d5ac:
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
	int3
	.size get8, . - get8
.endif

// Reads a 32 bit number.
.ifndef FROM_C_get32
	.section .text.get32,"ax",@progbits
	.globl get32
	.type get32,@function
get32:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov rcx, qword ptr [rdi + 64]
	mov rbx, rdi
	test rcx, rcx
	je .L11d5ef
	mov rax, qword ptr [rbx + 80]
	cmp rcx, rax
	jae .L11d604
	lea rdx, [rcx + 1]
	mov qword ptr [rbx + 64], rdx
	movzx r14d, byte ptr [rcx]
	cmp rdx, rax
	jb .L11d623
	jmp .L11d655
.L11d5ef:
	mov rdi, qword ptr [rbx + 48]
	call qword ptr [rip + fgetc_ptr]
	cmp eax, -1
	je .L11d604
	movzx r14d, al
	jmp .L11d611
.L11d604:
	mov dword ptr [rbx + 176], 1
	xor r14d, r14d
.L11d611:
	mov rdx, qword ptr [rbx + 64]
	test rdx, rdx
	je .L11d63b
	mov rax, qword ptr [rbx + 80]
	cmp rdx, rax
	jae .L11d655
.L11d623:
	lea rcx, [rdx + 1]
	mov qword ptr [rbx + 64], rcx
	movzx edx, byte ptr [rdx]
	shl edx, 8
	or r14d, edx
	cmp rcx, rax
	jb .L11d671
	jmp .L11d6a3
.L11d63b:
	mov rdi, qword ptr [rbx + 48]
	call qword ptr [rip + fgetc_ptr]
	cmp eax, -1
	je .L11d655
	shl eax, 8
	movzx eax, ax
	or r14d, eax
	jmp .L11d65f
.L11d655:
	mov dword ptr [rbx + 176], 1
.L11d65f:
	mov rcx, qword ptr [rbx + 64]
	test rcx, rcx
	je .L11d689
	mov rax, qword ptr [rbx + 80]
	cmp rcx, rax
	jae .L11d6a3
.L11d671:
	lea rdx, [rcx + 1]
	mov qword ptr [rbx + 64], rdx
	movzx ecx, byte ptr [rcx]
	shl ecx, 16
	or r14d, ecx
	cmp rdx, rax
	jb .L11d6bf
	jmp .L11d6db
.L11d689:
	mov rdi, qword ptr [rbx + 48]
	call qword ptr [rip + fgetc_ptr]
	cmp eax, -1
	je .L11d6a3
	movzx eax, al
	shl eax, 16
	or r14d, eax
	jmp .L11d6ad
.L11d6a3:
	mov dword ptr [rbx + 176], 1
.L11d6ad:
	mov rdx, qword ptr [rbx + 64]
	test rdx, rdx
	je .L11d6cc
	mov rax, qword ptr [rbx + 80]
	cmp rdx, rax
	jae .L11d6db
.L11d6bf:
	lea rax, [rdx + 1]
	mov qword ptr [rbx + 64], rax
	movzx eax, byte ptr [rdx]
	jmp .L11d6e7
.L11d6cc:
	mov rdi, qword ptr [rbx + 48]
	call qword ptr [rip + fgetc_ptr]
	cmp eax, -1
	jne .L11d6e7
.L11d6db:
	mov dword ptr [rbx + 176], 1
	xor eax, eax
.L11d6e7:
	movzx eax, al
	shl eax, 24
	or eax, r14d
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
	.size get32, . - get32
.endif

// Reads the mode and window bounds of a packet.
.ifndef FROM_C_vorbis_decode_initial
	.section .text.vorbis_decode_initial,"ax",@progbits
	.globl vorbis_decode_initial
	.type vorbis_decode_initial,@function
vorbis_decode_initial:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov qword ptr [rdi + 1884], 0
	xor r14d, r14d
	cmp dword ptr [rdi + 176], 0
	je .L11d73a
.L11d728:
	mov eax, r14d
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L11d73a:
	mov rbx, rdi
	mov r12, r9
	mov qword ptr [rbp - 56], rsi
	mov qword ptr [rbp - 48], rdx
	mov r13, rcx
	mov r15, r8
.L11d74e:
	mov rdi, rbx
	call maybe_start_packet
	test eax, eax
	je .L11d728
	mov eax, dword ptr [rbx + 1848]
	test eax, eax
	js .L11d813
	je .L11d780
	mov ecx, dword ptr [rbx + 1844]
	jmp .L11d7c2
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L11d780:
	mov dword ptr [rbx + 1844], 0
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L11d790:
	mov rdi, rbx
	call get8_packet_raw
	cmp eax, -1
	je .L11d809
	mov edx, dword ptr [rbx + 1848]
	shlx ecx, eax, edx
	add ecx, dword ptr [rbx + 1844]
	lea eax, [rdx + 8]
	mov dword ptr [rbx + 1844], ecx
	mov dword ptr [rbx + 1848], eax
	cmp edx, -7
	jl .L11d790
.L11d7c2:
	mov edx, ecx
	dec eax
	shr edx
	mov dword ptr [rbx + 1844], edx
	mov dword ptr [rbx + 1848], eax
	test cl, 1
	je .L11d813
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L11d7e0:
	mov rdi, rbx
	call get8_packet_raw
	mov dword ptr [rbx + 1848], 0
	cmp eax, -1
	jne .L11d7e0
	cmp dword ptr [rbx + 176], 0
	je .L11d74e
	jmp .L11d728
.L11d809:
	mov dword ptr [rbx + 1848], 4294967295
.L11d813:
	cmp qword ptr [rbx + 152], 0
	je .L11d82f
	mov eax, dword ptr [rbx + 160]
	cmp eax, dword ptr [rbx + 172]
	jne .L11dae2
.L11d82f:
	mov ecx, dword ptr [rbx + 520]
	xor r14d, r14d
	mov esi, 0
	test ecx, ecx
	jle .L11d8f7
	lea eax, [rcx - 1]
	cmp ecx, 16384
	ja .L11d867
	cmp ecx, 16
	ja .L11d88a
	mov eax, eax
	lea rcx, [rip + vorbis_data_ab8dd0]
	movsx esi, byte ptr [rax + rcx]
	jmp .L11d8f7
.L11d867:
	cmp ecx, 16777216
	ja .L11d8a5
	cmp ecx, 524288
	ja .L11d8c0
	shr eax, 15
	lea rcx, [rip + vorbis_data_ab8dd0]
	movsx esi, byte ptr [rax + rcx]
	add esi, 15
	jmp .L11d8f7
.L11d88a:
	cmp ecx, 512
	ja .L11d8d3
	shr eax, 5
	lea rcx, [rip + vorbis_data_ab8dd0]
	movsx esi, byte ptr [rax + rcx]
	add esi, 5
	jmp .L11d8f7
.L11d8a5:
	cmp ecx, 536870912
	ja .L11d8e6
	shr eax, 25
	lea rcx, [rip + vorbis_data_ab8dd0]
	movsx esi, byte ptr [rax + rcx]
	add esi, 25
	jmp .L11d8f7
.L11d8c0:
	shr eax, 20
	lea rcx, [rip + vorbis_data_ab8dd0]
	movsx esi, byte ptr [rax + rcx]
	add esi, 20
	jmp .L11d8f7
.L11d8d3:
	shr eax, 10
	lea rcx, [rip + vorbis_data_ab8dd0]
	movsx esi, byte ptr [rax + rcx]
	add esi, 10
	jmp .L11d8f7
.L11d8e6:
	shr eax, 30
	lea rcx, [rip + vorbis_data_ab8dd0]
	movsx esi, byte ptr [rax + rcx]
	add esi, 30
.L11d8f7:
	mov rdi, rbx
	call get_bits
	cmp eax, -1
	je .L11d728
	cmp eax, dword ptr [rbx + 520]
	jge .L11d728
	mov dword ptr [r12], eax
	cdqe
	lea rax, [rax + 2*rax]
	cmp byte ptr [rbx + 2*rax + 524], 0
	je .L11d957
	mov r14d, dword ptr [rbx + 196]
	mov esi, dword ptr [rbx + 1848]
	mov rdi, qword ptr [rbp - 48]
	mov r8, qword ptr [rbp - 56]
	lea r9, [rbx + 2*rax + 524]
	test esi, esi
	js .L11d97b
	mov qword ptr [rbp - 64], r9
	je .L11d98b
	mov eax, dword ptr [rbx + 1844]
	jmp .L11d9d6
.L11d957:
	mov r14d, dword ptr [rbx + 192]
	mov rdi, qword ptr [rbp - 48]
	mov r8, qword ptr [rbp - 56]
	mov r9b, 1
	xor eax, eax
	mov rcx, r15
	mov rdx, r13
	mov esi, r14d
	sar esi
	jmp .L11da9f
.L11d97b:
	mov rcx, r15
	mov rdx, r13
	xor r12d, r12d
	xor eax, eax
	jmp .L11da6a
.L11d98b:
	mov dword ptr [rbx + 1844], 0
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L11d9a0:
	mov rdi, rbx
	call get8_packet_raw
	cmp eax, -1
	je .L11da3d
	mov ecx, dword ptr [rbx + 1848]
	shlx eax, eax, ecx
	add eax, dword ptr [rbx + 1844]
	lea esi, [rcx + 8]
	mov dword ptr [rbx + 1844], eax
	mov dword ptr [rbx + 1848], esi
	cmp ecx, -7
	jl .L11d9a0
.L11d9d6:
	mov r12d, eax
	and r12d, 1
	dec esi
	mov dword ptr [rbx + 1848], esi
	je .L11d9eb
	shr eax
	jmp .L11da27
.L11d9eb:
	mov dword ptr [rbx + 1844], 0
.L11d9f5:
	mov rdi, rbx
	call get8_packet_raw
	cmp eax, -1
	je .L11da4c
	mov ecx, dword ptr [rbx + 1848]
	shlx eax, eax, ecx
	add eax, dword ptr [rbx + 1844]
	lea esi, [rcx + 8]
	mov dword ptr [rbx + 1844], eax
	mov dword ptr [rbx + 1848], esi
	cmp ecx, -7
	jl .L11d9f5
.L11da27:
	mov ecx, eax
	dec esi
	and al, 1
	shr ecx
	mov dword ptr [rbx + 1844], ecx
	mov dword ptr [rbx + 1848], esi
	jmp .L11da58
.L11da3d:
	mov dword ptr [rbx + 1848], 4294967295
	xor r12d, r12d
	jmp .L11da56
.L11da4c:
	mov dword ptr [rbx + 1848], 4294967295
.L11da56:
	xor eax, eax
.L11da58:
	mov rdi, qword ptr [rbp - 48]
	mov r8, qword ptr [rbp - 56]
	mov r9, qword ptr [rbp - 64]
	mov rcx, r15
	mov rdx, r13
.L11da6a:
	mov esi, r14d
	sar esi
	cmp byte ptr [r9], 0
	sete r9b
	je .L11da9f
	test r12d, r12d
	jne .L11da9f
	mov r9d, r14d
	sub r9d, dword ptr [rbx + 192]
	sar r9d, 2
	mov dword ptr [r8], r9d
	mov r8d, dword ptr [rbx + 192]
	add r8d, r14d
	sar r8d, 2
	jmp .L11daac
.L11da9f:
	mov dword ptr [r8], 0
	or al, r9b
	mov r8d, esi
.L11daac:
	mov dword ptr [rdi], r8d
	test al, 1
	je .L11dab7
	mov dword ptr [rdx], esi
	jmp .L11dad4
.L11dab7:
	lea r14d, [r14 + 2*r14]
	mov eax, r14d
	sub eax, dword ptr [rbx + 192]
	sar eax, 2
	mov dword ptr [rdx], eax
	add r14d, dword ptr [rbx + 192]
	sar r14d, 2
.L11dad4:
	mov dword ptr [rcx], r14d
	mov r14d, 1
	jmp .L11d728
.L11dae2:
	lea rdi, [rip + aVorbisDecodeIn]
	lea rsi, [rip + aToolsAirplayRx_1]
	lea rcx, [rip + aFAllocAllocBuf]
	mov edx, 3169
	.byte 0x67,0xe8,0xee,0x59,0xf5,0xff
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
	.size vorbis_decode_initial, . - vorbis_decode_initial
.endif

// Returns the number of bits of a value.
.ifndef FROM_C_ilog
	.section .text.ilog,"ax",@progbits
	.globl ilog
	.type ilog,@function
ilog:
	test edi, edi
	js .L11db2f
	cmp edi, 16383
	ja .L11db32
	cmp edi, 15
	ja .L11db54
	mov eax, edi
	lea rcx, [rip + vorbis_data_ab8dd0]
	movsx eax, byte ptr [rax + rcx]
	ret
.L11db2f:
	xor eax, eax
	ret
.L11db32:
	cmp edi, 16777215
	ja .L11db6e
	cmp edi, 524287
	ja .L11db88
	shr edi, 15
	lea rax, [rip + vorbis_data_ab8dd0]
	movsx eax, byte ptr [rdi + rax]
	add eax, 15
	ret
.L11db54:
	cmp edi, 511
	ja .L11db9a
	shr edi, 5
	lea rax, [rip + vorbis_data_ab8dd0]
	movsx eax, byte ptr [rdi + rax]
	add eax, 5
	ret
.L11db6e:
	cmp edi, 536870911
	ja .L11dbac
	shr edi, 25
	lea rax, [rip + vorbis_data_ab8dd0]
	movsx eax, byte ptr [rdi + rax]
	add eax, 25
	ret
.L11db88:
	shr edi, 20
	lea rax, [rip + vorbis_data_ab8dd0]
	movsx eax, byte ptr [rdi + rax]
	add eax, 20
	ret
.L11db9a:
	shr edi, 10
	lea rax, [rip + vorbis_data_ab8dd0]
	movsx eax, byte ptr [rdi + rax]
	add eax, 10
	ret
.L11dbac:
	shr edi, 30
	lea rax, [rip + vorbis_data_ab8dd0]
	movsx eax, byte ptr [rdi + rax]
	add eax, 30
	ret
	int3
	int3
	.size ilog, . - ilog
.endif

// Reads bits from the current packet.
.ifndef FROM_C_get_bits
	.section .text.get_bits,"ax",@progbits
	.globl get_bits
	.type get_bits,@function
get_bits:
.L11dbc0:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov ecx, dword ptr [rdi + 1848]
	xor eax, eax
	test ecx, ecx
	js .L11dcf0
	mov r14d, esi
	mov rbx, rdi
	cmp ecx, esi
	jge .L11dc9c
	cmp r14d, 25
	jb .L11dc5e
	cmp ecx, 23
	ja .L11dc40
	test ecx, ecx
	jne .L11dc10
	mov dword ptr [rbx + 1844], 0
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L11dc10:
	mov rdi, rbx
	call get8_packet_raw
	cmp eax, -1
	je .L11dccd
	mov edx, dword ptr [rbx + 1848]
	shlx eax, eax, edx
	lea ecx, [rdx + 8]
	add dword ptr [rbx + 1844], eax
	mov dword ptr [rbx + 1848], ecx
	cmp edx, 16
	jl .L11dc10
.L11dc40:
	mov eax, dword ptr [rbx + 1844]
	add ecx, -24
	mov r15d, eax
	shr eax, 24
	and r15d, 16777215
	mov dword ptr [rbx + 1844], eax
	jmp .L11dcd5
.L11dc5e:
	test ecx, ecx
	jne .L11dc70
	mov dword ptr [rbx + 1844], 0
	.byte 0x0f,0x1f,0x40,0x00
.L11dc70:
	mov rdi, rbx
	call get8_packet_raw
	cmp eax, -1
	je .L11dcbf
	mov ecx, dword ptr [rbx + 1848]
	shlx eax, eax, ecx
	add ecx, 8
	add dword ptr [rbx + 1844], eax
	mov dword ptr [rbx + 1848], ecx
	cmp ecx, r14d
	jl .L11dc70
.L11dc9c:
	sub ecx, r14d
	jl .L11dcfb
	mov edx, dword ptr [rbx + 1844]
	bzhi eax, edx, r14d
	shrx edx, edx, r14d
	mov dword ptr [rbx + 1844], edx
	mov dword ptr [rbx + 1848], ecx
	jmp .L11dcf0
.L11dcbf:
	mov dword ptr [rbx + 1848], 4294967295
	xor eax, eax
	jmp .L11dcf0
.L11dccd:
	xor r15d, r15d
	mov ecx, 4294967295
.L11dcd5:
	add r14d, -24
	mov rdi, rbx
	mov dword ptr [rbx + 1848], ecx
	mov esi, r14d
	call .L11dbc0
	shl eax, 24
	or eax, r15d
.L11dcf0:
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
.L11dcfb:
	lea rdi, [rip + aGetBits]
	lea rsi, [rip + aToolsAirplayRx_1]
	lea rcx, [rip + aFValidBitsN]
	mov edx, 1674
	.byte 0x67,0xe8,0xd5,0x57,0xf5,0xff
	ud2
	int3
	int3
	int3
	.size get_bits, . - get_bits
.endif

// Returns the next byte of the packet, moving to the next segment.
.ifndef FROM_C_get8_packet_raw
	.section .text.get8_packet_raw,"ax",@progbits
	.globl get8_packet_raw
	.type get8_packet_raw,@function
get8_packet_raw:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	movzx ecx, byte ptr [rdi + 1828]
	test cl, cl
	je .L11dd66
.L11dd31:
	dec cl
	mov byte ptr [rdi + 1828], cl
	inc dword ptr [rdi + 1852]
	mov rax, qword ptr [rdi + 64]
	test rax, rax
	je .L11dddf
	cmp rax, qword ptr [rdi + 80]
	jae .L11ddfd
	lea rcx, [rax + 1]
	mov qword ptr [rdi + 64], rcx
	movzx eax, byte ptr [rax]
	jmp .L11de09
.L11dd66:
	cmp dword ptr [rdi + 1836], 0
	mov eax, 4294967295
	jne .L11de0c
	mov edx, dword ptr [rdi + 1832]
	cmp edx, -1
	je .L11de13
.L11dd87:
	lea esi, [rdx + 1]
	movsxd rcx, edx
	mov dword ptr [rdi + 1832], esi
	movzx ecx, byte ptr [rdi + rcx + 1572]
	cmp cl, -1
	je .L11ddb0
	mov dword ptr [rdi + 1836], 1
	mov dword ptr [rdi + 1840], edx
.L11ddb0:
	cmp esi, dword ptr [rdi + 1568]
	jl .L11ddc2
	mov dword ptr [rdi + 1832], 4294967295
.L11ddc2:
	cmp byte ptr [rdi + 1828], 0
	jne .L11de66
	mov byte ptr [rdi + 1828], cl
	test cl, cl
	jne .L11dd31
	jmp .L11de0c
.L11dddf:
	mov rbx, rdi
	mov rdi, qword ptr [rdi + 48]
	call qword ptr [rip + fgetc_ptr]
	cmp eax, -1
	jne .L11de09
	mov dword ptr [rbx + 176], 1
	jmp .L11de07
.L11ddfd:
	mov dword ptr [rdi + 176], 1
.L11de07:
	xor eax, eax
.L11de09:
	movzx eax, al
.L11de0c:
	add rsp, 8
	pop rbx
	pop rbp
	ret
.L11de13:
	mov eax, dword ptr [rdi + 1568]
	mov rbx, rdi
	dec eax
	mov dword ptr [rdi + 1840], eax
	call start_page
	test eax, eax
	je .L11de4a
	test byte ptr [rbx + 1827], 1
	mov rdi, rbx
	mov eax, 4294967295
	jne .L11de5b
	mov dword ptr [rdi + 180], 32
	jmp .L11de0c
.L11de4a:
	mov dword ptr [rbx + 1836], 1
	mov eax, 4294967295
	jmp .L11de0c
.L11de5b:
	mov edx, dword ptr [rdi + 1832]
	jmp .L11dd87
.L11de66:
	lea rdi, [rip + aNextSegment]
	lea rsi, [rip + aToolsAirplayRx_1]
	lea rcx, [rip + aFBytesInSeg0]
	mov edx, 1605
	.byte 0x67,0xe8,0x6a,0x56,0xf5,0xff
	ud2
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size get8_packet_raw, . - get8_packet_raw
.endif

// Moves to the next segment of the packet.
.ifndef FROM_C_next_segment
	.section .text.next_segment,"ax",@progbits
	.globl next_segment
	.type next_segment,@function
next_segment:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	xor eax, eax
	cmp dword ptr [rdi + 1836], 0
	jne .L11def8
	mov ecx, dword ptr [rdi + 1832]
	cmp ecx, -1
	je .L11deff
.L11deac:
	lea edx, [rcx + 1]
	movsxd rax, ecx
	mov dword ptr [rdi + 1832], edx
	movzx eax, byte ptr [rdi + rax + 1572]
	cmp eax, 255
	je .L11ded7
	mov dword ptr [rdi + 1836], 1
	mov dword ptr [rdi + 1840], ecx
.L11ded7:
	cmp edx, dword ptr [rdi + 1568]
	jl .L11dee9
	mov dword ptr [rdi + 1832], 4294967295
.L11dee9:
	cmp byte ptr [rdi + 1828], 0
	jne .L11df4f
	mov byte ptr [rdi + 1828], al
.L11def8:
	add rsp, 8
	pop rbx
	pop rbp
	ret
.L11deff:
	mov eax, dword ptr [rdi + 1568]
	mov rbx, rdi
	dec eax
	mov dword ptr [rdi + 1840], eax
	call start_page
	test eax, eax
	je .L11df36
	test byte ptr [rbx + 1827], 1
	mov rdi, rbx
	mov eax, 0
	jne .L11df44
	mov dword ptr [rdi + 180], 32
	jmp .L11def8
.L11df36:
	mov dword ptr [rbx + 1836], 1
	xor eax, eax
	jmp .L11def8
.L11df44:
	mov ecx, dword ptr [rdi + 1832]
	jmp .L11deac
.L11df4f:
	lea rdi, [rip + aNextSegment]
	lea rsi, [rip + aToolsAirplayRx_1]
	lea rcx, [rip + aFBytesInSeg0]
	mov edx, 1605
	.byte 0x67,0xe8,0x81,0x55,0xf5,0xff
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
	.size next_segment, . - next_segment
.endif

// Starts pages until a packet begins.
.ifndef FROM_C_start_packet
	.section .text.start_packet,"ax",@progbits
	.globl start_packet
	.type start_packet,@function
start_packet:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rdi
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L11df90:
	cmp dword ptr [rbx + 1832], -1
	jne .L11dfbe
	mov rdi, rbx
	call start_page
	mov ecx, eax
	xor eax, eax
	test ecx, ecx
	je .L11dfdf
	test byte ptr [rbx + 1827], 1
	je .L11df90
	mov dword ptr [rbx + 180], 32
	jmp .L11dfdf
.L11dfbe:
	mov eax, 1
	mov dword ptr [rbx + 1836], 0
	mov qword ptr [rbx + 1848], 0
	mov byte ptr [rbx + 1828], 0
.L11dfdf:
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
	.size start_packet, . - start_packet
.endif

// Decodes one Huffman symbol.
.ifndef FROM_C_codebook_decode_scalar_raw
	.section .text.codebook_decode_scalar_raw,"ax",@progbits
	.globl codebook_decode_scalar_raw
	.type codebook_decode_scalar_raw,@function
codebook_decode_scalar_raw:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	mov eax, dword ptr [rdi + 1848]
	mov r14, rsi
	mov rbx, rdi
	cmp eax, 24
	jg .L11e071
	test eax, eax
	jne .L11e020
	mov dword ptr [rbx + 1844], 0
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L11e020:
	cmp dword ptr [rbx + 1836], 0
	je .L11e032
	cmp byte ptr [rbx + 1828], 0
	je .L11e071
.L11e032:
	mov rdi, rbx
	call get8_packet_raw
	cmp eax, -1
	je .L11e071
	vmovdqa xmm1, xmmword ptr [rip + vorbis_block_ab8b90]
	vmovq xmm0, qword ptr [rbx + 1844]
	mov ecx, dword ptr [rbx + 1848]
	shlx eax, eax, ecx
	vpinsrd xmm1, xmm1, eax, 0
	vpaddd xmm0, xmm0, xmm1
	vmovq qword ptr [rbx + 1844], xmm0
	cmp ecx, 17
	jl .L11e020
.L11e071:
	mov rcx, qword ptr [r14 + 40]
	test rcx, rcx
	je .L11e11b
	movsxd rsi, dword ptr [r14 + 4]
	cmp rsi, 9
	jl .L11e098
	mov rdx, qword ptr [r14 + 2096]
	test rdx, rdx
	jne .L11e12b
.L11e098:
	cmp byte ptr [r14 + 27], 0
	jne .L11e20e
	test esi, esi
	jle .L11e1eb
	mov rdx, qword ptr [r14 + 8]
	xor eax, eax
	mov edi, 2
	jmp .L11e0cc
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L11e0c0:
	inc rax
	cmp rsi, rax
	je .L11e1eb
.L11e0cc:
	movzx r8d, byte ptr [rdx + rax]
	cmp r8d, 255
	je .L11e0c0
	lea r9d, [r8 - 1]
	shlx r10d, edi, r9d
	mov r9d, dword ptr [rbx + 1844]
	dec r10d
	and r10d, r9d
	cmp dword ptr [rcx + 4*rax], r10d
	jne .L11e0c0
	mov esi, dword ptr [rbx + 1848]
	cmp esi, r8d
	jl .L11e1f5
	shrx ecx, r9d, r8d
	mov dword ptr [rbx + 1844], ecx
	movzx ecx, byte ptr [rdx + rax]
	sub esi, ecx
	jmp .L11e1fc
.L11e11b:
	mov rdx, qword ptr [r14 + 2096]
	test rdx, rdx
	je .L11e207
.L11e12b:
	mov ecx, dword ptr [rbx + 1844]
	mov esi, dword ptr [r14 + 2112]
	xor eax, eax
	cmp esi, 2
	jl .L11e1b6
	mov eax, ecx
	xor r9d, r9d
	bswap eax
	mov edi, eax
	shr eax, 4
	and edi, 252645135
	and eax, 252645135
	shl edi, 4
	or eax, edi
	mov edi, eax
	shr eax, 2
	and edi, 858993459
	and eax, 858993459
	lea eax, [rax + 4*rdi]
	mov edi, eax
	shr eax
	and edi, 1431655765
	and eax, 1431655765
	lea edi, [rax + 2*rdi]
	jmp .L11e1a2
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L11e190:
	sub esi, r8d
	mov r8d, esi
.L11e196:
	mov esi, r8d
	mov r9d, eax
	cmp r8d, 1
	jle .L11e1b6
.L11e1a2:
	mov r8d, esi
	shr r8d
	lea eax, [r8 + r9]
	cmp dword ptr [rdx + 4*rax], edi
	jbe .L11e190
	mov eax, r9d
	jmp .L11e196
.L11e1b6:
	cmp byte ptr [r14 + 27], 0
	jne .L11e1c9
	mov rdx, qword ptr [r14 + 2104]
	mov eax, eax
	mov eax, dword ptr [rdx + 4*rax]
.L11e1c9:
	mov rdx, qword ptr [r14 + 8]
	movsxd rsi, eax
	movzx edx, byte ptr [rdx + rsi]
	mov esi, dword ptr [rbx + 1848]
	sub esi, edx
	jl .L11e1f5
	shrx ecx, ecx, edx
	mov dword ptr [rbx + 1844], ecx
	jmp .L11e1fc
.L11e1eb:
	mov dword ptr [rbx + 180], 21
.L11e1f5:
	mov eax, 4294967295
	xor esi, esi
.L11e1fc:
	mov dword ptr [rbx + 1848], esi
.L11e202:
	pop rbx
	pop r14
	pop rbp
	ret
.L11e207:
	mov eax, 4294967295
	jmp .L11e202
.L11e20e:
	lea rdi, [rip + aCodebookDecode]
	lea rsi, [rip + aToolsAirplayRx_1]
	lea rcx, [rip + aCSparse]
	mov edx, 1747
	.byte 0x67,0xe8,0xc2,0x52,0xf5,0xff
	ud2
	.size codebook_decode_scalar_raw, . - codebook_decode_scalar_raw
.endif

// Decodes the residue of the channels.
.ifndef FROM_C_decode_residue
	.section .text.decode_residue,"ax",@progbits
	.globl decode_residue
	.type decode_residue,@function
decode_residue:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	and rsp, -32
	sub rsp, 224
	mov rbx, rsp
	mov qword ptr [rbx + 56], r9
	mov r9, qword ptr [rdi + 496]
	mov r15d, r8d
	mov r13, rsi
	mov rax, qword ptr [rdi + 208]
	mov dword ptr [rbx + 20], edx
	mov qword ptr [rbx + 88], rcx
	movzx r8d, word ptr [rdi + 2*r15 + 364]
	shl r15, 5
	movzx esi, byte ptr [r9 + r15 + 13]
	mov word ptr [rbx + 36], r8w
	imul rsi, rsi, 2120
	cmp r8w, 2
	movsxd rax, dword ptr [rax + rsi]
	mov esi, dword ptr [r9 + r15 + 4]
	mov qword ptr [rbx + 104], rax
	mov eax, 1
	cmove eax, edx
	mov edx, dword ptr [r9 + r15]
	imul eax, ecx
	cmp edx, eax
	cmovae edx, eax
	cmp esi, eax
	cmovb eax, esi
	sub eax, edx
	xor edx, edx
	div dword ptr [r9 + r15 + 8]
	mov r10d, dword ptr [rdi + 172]
	mov r14, qword ptr [rdi + 152]
	movsxd r11, dword ptr [rdi + 4]
	test r14, r14
	je .L11e30f
	lea esi, [8*rax + 8]
	imul esi, r11d
	lea edx, [rsi - 2147483641]
	cmp edx, 2147483656
	mov edx, r10d
	setb r8b
	sub edx, esi
	setl sil
	or sil, r8b
	jne .L11e305
	cmp edx, dword ptr [rdi + 168]
	jge .L11e33a
.L11e305:
	xor r14d, r14d
	test r11d, r11d
	jg .L11e34b
	jmp .L11e36f
.L11e30f:
	movsxd rdx, eax
	mov r14, rsp
	lea rdx, [8*rdx + 8]
	imul rdx, r11
	add rdx, 15
	and rdx, -16
	sub r14, rdx
	and r14, -32
	mov rsp, r14
	test r11d, r11d
	jg .L11e34b
	jmp .L11e36f
.L11e33a:
	mov dword ptr [rdi + 172], edx
	movsxd rdx, edx
	add r14, rdx
	test r11d, r11d
	jle .L11e36f
.L11e34b:
	lea esi, [8*rax]
	lea rdx, [r14 + 8*r11]
	xor r8d, r8d
	movsxd rsi, esi
	.byte 0x0f,0x1f,0x40,0x00
.L11e360:
	mov qword ptr [r14 + 8*r8], rdx
	add rdx, rsi
	inc r8
	cmp r11, r8
	jne .L11e360
.L11e36f:
	mov edx, dword ptr [rbx + 20]
	add r9, r15
	mov qword ptr [rbx + 112], r14
	mov qword ptr [rbx + 40], rax
	mov dword ptr [rbx + 172], r10d
	mov qword ptr [rbx + 24], rdi
	mov qword ptr [rbx + 152], r13
	mov qword ptr [rbx + 48], r9
	mov ecx, edx
	mov qword ptr [rbx + 80], rcx
	test edx, edx
	jle .L11e411
	movsxd r12, dword ptr [rbx + 88]
	mov r15, qword ptr [rip + memset_ptr]
	xor r14d, r14d
	shl r12, 2
	jmp .L11e3c9
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L11e3c0:
	inc r14
	cmp qword ptr [rbx + 80], r14
	je .L11e3e3
.L11e3c9:
	mov rax, qword ptr [rbx + 56]
	cmp byte ptr [rax + r14], 0
	jne .L11e3c0
	mov rdi, qword ptr [r13 + 8*r14]
	xor esi, esi
	mov rdx, r12
	call r15
	jmp .L11e3c0
.L11e3e3:
	cmp word ptr [rbx + 36], 2
	sete al
	cmp dword ptr [rbx + 20], 1
	setne cl
	test cl, al
	je .L11e445
	mov rcx, qword ptr [rbx + 56]
	xor eax, eax
	.byte 0x0f,0x1f,0x40,0x00
.L11e400:
	cmp byte ptr [rcx + rax], 0
	je .L11e41a
	inc rax
	cmp qword ptr [rbx + 80], rax
	jne .L11e400
	jmp .L11e423
.L11e411:
	xor eax, eax
	cmp word ptr [rbx + 36], 2
	jne .L11e445
.L11e41a:
	cmp eax, dword ptr [rbx + 20]
	jne .L11ea7a
.L11e423:
	mov rax, qword ptr [rbx + 24]
	mov ecx, dword ptr [rbx + 172]
	mov dword ptr [rax + 172], ecx
	lea rsp, [rbp - 40]
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
.L11e445:
	mov qword ptr [rbx + 120], 0
.L11e44d:
	cmp dword ptr [rbx + 40], 0
	mov r14, qword ptr [rbx + 24]
	jle .L11ea60
	cmp dword ptr [rbx + 20], 0
	mov qword ptr [rbx + 144], 0
	setle al
	cmp qword ptr [rbx + 120], 0
	setne cl
	xor r13d, r13d
	or cl, al
	mov byte ptr [rbx + 39], cl
.L11e47d:
	mov rdx, qword ptr [rbx + 48]
	test cl, cl
	je .L11e8d0
.L11e489:
	cmp dword ptr [rbx + 104], 0
	jle .L11ea3b
	mov rax, qword ptr [rbx + 40]
	cmp r13d, eax
	jge .L11ea3f
	mov qword ptr [rbx + 128], 0
.L11e4ab:
	cmp dword ptr [rbx + 20], 0
	mov qword ptr [rbx + 176], r13
	jle .L11e890
	xor ecx, ecx
	jmp .L11e4d4
.L11e4c0:
	mov rcx, qword ptr [rbx + 160]
	inc rcx
	cmp rcx, qword ptr [rbx + 80]
	je .L11e890
.L11e4d4:
	mov rax, qword ptr [rbx + 56]
	mov qword ptr [rbx + 160], rcx
	cmp byte ptr [rax + rcx], 0
	jne .L11e4c0
	mov rax, qword ptr [rbx + 112]
	mov rcx, qword ptr [rbx + 160]
	mov rdx, qword ptr [rbx + 48]
	mov rax, qword ptr [rax + 8*rcx]
	mov rcx, qword ptr [rbx + 144]
	mov rax, qword ptr [rax + 8*rcx]
	mov rcx, qword ptr [rbx + 128]
	movzx eax, byte ptr [rax + rcx]
	mov rcx, qword ptr [rbx + 120]
	shl eax, 4
	add rax, qword ptr [rdx + 24]
	movsx rax, word ptr [rax + 2*rcx]
	test rax, rax
	js .L11e4c0
	mov rcx, qword ptr [rbx + 48]
	imul r12, rax, 2120
	mov rax, qword ptr [rbx + 24]
	mov edi, dword ptr [rcx + 8]
	mov esi, dword ptr [rcx]
	add r12, qword ptr [rax + 208]
	mov rax, qword ptr [rbx + 152]
	mov ecx, edi
	imul ecx, dword ptr [rbx + 176]
	cmp word ptr [rbx + 36], 0
	mov dword ptr [rbx + 68], edi
	lea edx, [rcx + rsi]
	mov qword ptr [rbx + 88], rdx
	mov rdx, qword ptr [rbx + 160]
	mov rax, qword ptr [rax + 8*rdx]
	mov qword ptr [rbx + 96], rax
	je .L11e79c
	test edi, edi
	jle .L11e4c0
	mov rax, qword ptr [rbx + 96]
	xor r15d, r15d
	add rax, 96
	mov qword ptr [rbx + 184], rax
	jmp .L11e5a3
	.byte 0x66,0x90
.L11e590:
	add r13d, ecx
	add r15d, ecx
	mov qword ptr [rbx + 88], r13
	cmp r15d, r14d
	jge .L11e4c0
.L11e5a3:
	mov rdi, qword ptr [rbx + 24]
	mov rsi, r12
	vzeroupper
	call codebook_decode_start
	vxorps xmm4, xmm4, xmm4
	test eax, eax
	js .L11e423
	mov r13, qword ptr [rbx + 88]
	mov rcx, qword ptr [rbx + 96]
	mov r14d, dword ptr [rbx + 68]
	movsxd r8, r13d
	mov edi, r14d
	lea rdx, [rcx + 4*r8]
	mov ecx, dword ptr [r12]
	sub edi, r15d
	cmp edi, ecx
	cmovge edi, ecx
	imul eax, ecx
	cmp byte ptr [r12 + 26], 0
	je .L11e640
	test edi, edi
	jle .L11e590
	cdqe
	mov esi, edi
	vpxor xmm0, xmm0, xmm0
	xor edi, edi
	shl rax, 2
	add rax, qword ptr [r12 + 32]
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L11e610:
	vaddss xmm0, xmm0, dword ptr [rax + 4*rdi]
	vaddss xmm1, xmm0, dword ptr [rdx + 4*rdi]
	vmovss dword ptr [rdx + 4*rdi], xmm1
	inc rdi
	vaddss xmm0, xmm0, dword ptr [r12 + 16]
	cmp rsi, rdi
	jne .L11e610
	jmp .L11e590
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L11e640:
	test edi, edi
	jle .L11e590
	mov r9, qword ptr [r12 + 32]
	movsxd r11, eax
	mov eax, edi
	lea rsi, [r9 + 4*r11]
	cmp edi, 4
	jae .L11e662
	xor edi, edi
	jmp .L11e780
.L11e662:
	lea r10, [r11 + rax]
	mov qword ptr [rbx + 136], r9
	lea r10, [r9 + 4*r10]
	cmp rdx, r10
	jae .L11e68e
	mov r9, qword ptr [rbx + 96]
	lea r10, [r8 + rax]
	lea r10, [r9 + 4*r10]
	cmp rsi, r10
	jae .L11e68e
	xor edi, edi
	jmp .L11e780
.L11e68e:
	cmp edi, 32
	jae .L11e69a
	xor edi, edi
	jmp .L11e736
.L11e69a:
	mov r9, qword ptr [rbx + 184]
	mov edi, 6661
	vxorps xmm5, xmm5, xmm5
	bextr r10d, eax, edi
	mov edi, eax
	and edi, 2147483616
	shl r10, 7
	lea r8, [r9 + 4*r8]
	mov r9, qword ptr [rbx + 136]
	lea r9, [r9 + 4*r11 + 96]
	xor r11d, r11d
	.byte 0x66,0x90
.L11e6d0:
	vaddps ymm0, ymm5, ymmword ptr [r9 + r11 - 96]
	vaddps ymm1, ymm5, ymmword ptr [r9 + r11 - 64]
	vaddps ymm2, ymm5, ymmword ptr [r9 + r11 - 32]
	vaddps ymm3, ymm5, ymmword ptr [r9 + r11]
	vaddps ymm0, ymm0, ymmword ptr [r8 + r11 - 96]
	vaddps ymm1, ymm1, ymmword ptr [r8 + r11 - 64]
	vaddps ymm2, ymm2, ymmword ptr [r8 + r11 - 32]
	vaddps ymm3, ymm3, ymmword ptr [r8 + r11]
	vmovups ymmword ptr [r8 + r11 - 96], ymm0
	vmovups ymmword ptr [r8 + r11 - 64], ymm1
	vmovups ymmword ptr [r8 + r11 - 32], ymm2
	vmovups ymmword ptr [r8 + r11], ymm3
	sub r11, -128
	cmp r10, r11
	jne .L11e6d0
	cmp edi, eax
	je .L11e590
	test al, 28
	je .L11e780
.L11e736:
	mov r8, rdi
	mov edi, eax
	vxorps xmm1, xmm1, xmm1
	and edi, 2147483644
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L11e750:
	vaddps xmm0, xmm1, xmmword ptr [rsi + 4*r8]
	vaddps xmm0, xmm0, xmmword ptr [rdx + 4*r8]
	vmovups xmmword ptr [rdx + 4*r8], xmm0
	add r8, 4
	cmp rdi, r8
	jne .L11e750
	cmp edi, eax
	je .L11e590
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L11e780:
	vaddss xmm0, xmm4, dword ptr [rsi + 4*rdi]
	vaddss xmm0, xmm0, dword ptr [rdx + 4*rdi]
	vmovss dword ptr [rdx + 4*rdi], xmm0
	inc rdi
	cmp rax, rdi
	jne .L11e780
	jmp .L11e590
.L11e79c:
	mov eax, edi
	cdq
	idiv dword ptr [r12]
	test eax, eax
	jle .L11e4c0
	add ecx, esi
	mov r9d, dword ptr [rbx + 68]
	mov rsi, qword ptr [rbx + 96]
	mov edx, eax
	xor r14d, r14d
	movsxd rax, ecx
	lea r13, [4*rdx]
	mov qword ptr [rbx + 136], rdx
	sub r9d, ecx
	lea r15, [rsi + 4*rax]
	jmp .L11e7f7
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L11e7e0:
	inc r14
	dec r9d
	add r15, 4
	cmp r14, qword ptr [rbx + 136]
	je .L11e4c0
.L11e7f7:
	mov rdi, qword ptr [rbx + 24]
	mov rsi, r12
	mov dword ptr [rbx + 96], r9d
	vzeroupper
	call codebook_decode_start
	test eax, eax
	js .L11e423
	mov rcx, qword ptr [rbx + 88]
	mov edx, dword ptr [rbx + 68]
	mov r9d, dword ptr [rbx + 96]
	add ecx, r14d
	sub edx, ecx
	mov ecx, dword ptr [r12]
	cmp edx, ecx
	cmovge edx, ecx
	test edx, edx
	jle .L11e7e0
	imul eax, ecx
	movzx edx, byte ptr [r12 + 26]
	vpxor xmm0, xmm0, xmm0
	mov rsi, r15
	cdqe
	shl rax, 2
	add rax, qword ptr [r12 + 32]
	cmp ecx, r9d
	cmovge ecx, r9d
	xor edi, edi
	shl rcx, 2
	jmp .L11e870
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L11e860:
	add rdi, 4
	add rsi, r13
	cmp rcx, rdi
	je .L11e7e0
.L11e870:
	vaddss xmm1, xmm0, dword ptr [rax + rdi]
	vaddss xmm2, xmm1, dword ptr [rsi]
	vmovss dword ptr [rsi], xmm2
	test dl, dl
	je .L11e860
	vmovaps xmm0, xmm1
	jmp .L11e860
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L11e890:
	mov r13, qword ptr [rbx + 176]
	mov rcx, qword ptr [rbx + 128]
	inc rcx
	inc r13d
	mov qword ptr [rbx + 128], rcx
	cmp rcx, qword ptr [rbx + 104]
	jge .L11ea37
	mov rax, qword ptr [rbx + 40]
	mov r14, qword ptr [rbx + 24]
	cmp r13d, eax
	jl .L11e4ab
	jmp .L11ea3f
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L11e8d0:
	xor r15d, r15d
	jmp .L11e933
.L11e8d5:
	mov rdi, r14
	mov rsi, r12
	vzeroupper
	call codebook_decode_scalar_raw
	cmp byte ptr [r12 + 27], 0
	je .L11e8f8
.L11e8eb:
	mov rcx, qword ptr [r12 + 2104]
	cdqe
	mov eax, dword ptr [rcx + 4*rax]
.L11e8f8:
	cmp eax, -1
	je .L11e423
	mov rdx, qword ptr [rbx + 48]
	mov rsi, qword ptr [rbx + 112]
	cdqe
	mov r14, qword ptr [rbx + 24]
	mov rcx, qword ptr [rdx + 16]
	mov rax, qword ptr [rcx + 8*rax]
	mov rcx, qword ptr [rsi + 8*r15]
	mov rsi, qword ptr [rbx + 144]
	mov qword ptr [rcx + 8*rsi], rax
.L11e926:
	inc r15
	cmp r15, qword ptr [rbx + 80]
	je .L11e489
.L11e933:
	mov rax, qword ptr [rbx + 56]
	cmp byte ptr [rax + r15], 0
	jne .L11e926
	movzx eax, byte ptr [rdx + 13]
	imul r12, rax, 2120
	add r12, qword ptr [r14 + 208]
	mov eax, dword ptr [r14 + 1848]
	cmp eax, 9
	jg .L11e9d0
	test eax, eax
	jne .L11e970
	mov dword ptr [r14 + 1844], 0
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L11e970:
	cmp dword ptr [r14 + 1836], 0
	je .L11e984
	cmp byte ptr [r14 + 1828], 0
	je .L11e9d0
.L11e984:
	mov rdi, r14
	vzeroupper
	call get8_packet_raw
	cmp eax, -1
	je .L11e9d0
	vmovdqa xmm1, xmmword ptr [rip + vorbis_block_ab8b90]
	vmovq xmm0, qword ptr [r14 + 1844]
	mov ecx, dword ptr [r14 + 1848]
	shlx eax, eax, ecx
	vpinsrd xmm1, xmm1, eax, 0
	vpaddd xmm0, xmm0, xmm1
	vmovq qword ptr [r14 + 1844], xmm0
	cmp ecx, 17
	jl .L11e970
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L11e9d0:
	mov ecx, dword ptr [r14 + 1844]
	mov eax, ecx
	and eax, 1023
	movsx eax, word ptr [r12 + 2*rax + 48]
	test eax, eax
	js .L11e8d5
	mov rdx, qword ptr [r12 + 8]
	movsxd rsi, eax
	movzx edx, byte ptr [rdx + rsi]
	mov esi, 4294967295
	shrx ecx, ecx, edx
	mov dword ptr [r14 + 1844], ecx
	mov ecx, dword ptr [r14 + 1848]
	sub ecx, edx
	mov edx, 0
	test ecx, ecx
	cmovle ecx, edx
	cmovs eax, esi
	mov dword ptr [r14 + 1848], ecx
	cmp byte ptr [r12 + 27], 0
	jne .L11e8eb
	jmp .L11e8f8
.L11ea37:
	mov r14, qword ptr [rbx + 24]
.L11ea3b:
	mov rax, qword ptr [rbx + 40]
.L11ea3f:
	inc qword ptr [rbx + 144]
	movzx ecx, byte ptr [rbx + 39]
	cmp r13d, eax
	jl .L11e47d
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L11ea60:
	mov rcx, qword ptr [rbx + 120]
	inc rcx
	mov qword ptr [rbx + 120], rcx
	cmp rcx, 8
	jne .L11e44d
	jmp .L11e423
.L11ea7a:
	cmp dword ptr [rbx + 20], 3
	mov qword ptr [rbx + 56], 0
	setl al
	cmp dword ptr [rbx + 40], 0
	setle cl
	or cl, al
	mov byte ptr [rbx + 68], cl
.L11ea95:
	cmp dword ptr [rbx + 20], 2
	jne .L11eab1
	cmp dword ptr [rbx + 40], 0
	mov r14, qword ptr [rbx + 24]
	mov rdx, qword ptr [rbx + 48]
	jle .L11eac3
	xor r13d, r13d
	xor r15d, r15d
	jmp .L11eaf3
.L11eab1:
	cmp byte ptr [rbx + 68], 0
	mov r14, qword ptr [rbx + 24]
	mov rsi, qword ptr [rbx + 48]
	je .L11ed29
.L11eac3:
	mov rcx, qword ptr [rbx + 56]
	inc rcx
	mov qword ptr [rbx + 56], rcx
	cmp rcx, 8
	jne .L11ea95
	jmp .L11e423
.L11ead9:
	mov r13, qword ptr [rbx + 80]
	mov r14, qword ptr [rbx + 24]
	mov rdx, qword ptr [rbx + 48]
	lea r13d, [r13 + rax - 1]
.L11eaea:
	inc r15
	cmp r13d, dword ptr [rbx + 40]
	jge .L11eac3
.L11eaf3:
	mov eax, dword ptr [rdx + 8]
	imul eax, r13d
	add eax, dword ptr [rdx]
	mov ecx, eax
	sar eax
	and ecx, 1
	cmp qword ptr [rbx + 56], 0
	mov dword ptr [rbx + 72], eax
	mov dword ptr [rbx + 76], ecx
	jne .L11ec37
	movzx eax, byte ptr [rdx + 13]
	imul r12, rax, 2120
	add r12, qword ptr [r14 + 208]
	mov eax, dword ptr [r14 + 1848]
	cmp eax, 9
	jg .L11eba6
	test eax, eax
	jne .L11eb50
	mov dword ptr [r14 + 1844], 0
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L11eb50:
	cmp dword ptr [r14 + 1836], 0
	je .L11eb64
	cmp byte ptr [r14 + 1828], 0
	je .L11eba6
.L11eb64:
	mov rdi, r14
	call get8_packet_raw
	cmp eax, -1
	je .L11eba6
	vmovdqa xmm1, xmmword ptr [rip + vorbis_block_ab8b90]
	vmovq xmm0, qword ptr [r14 + 1844]
	mov ecx, dword ptr [r14 + 1848]
	shlx eax, eax, ecx
	vpinsrd xmm1, xmm1, eax, 0
	vpaddd xmm0, xmm0, xmm1
	vmovq qword ptr [r14 + 1844], xmm0
	cmp ecx, 17
	jl .L11eb50
.L11eba6:
	mov ecx, dword ptr [r14 + 1844]
	mov eax, ecx
	and eax, 1023
	movsx eax, word ptr [r12 + 2*rax + 48]
	test eax, eax
	js .L11ed0d
	mov rdx, qword ptr [r12 + 8]
	movsxd rsi, eax
	movzx edx, byte ptr [rdx + rsi]
	mov esi, 4294967295
	shrx ecx, ecx, edx
	mov dword ptr [r14 + 1844], ecx
	mov ecx, dword ptr [r14 + 1848]
	sub ecx, edx
	mov edx, 0
	test ecx, ecx
	cmovle ecx, edx
	cmovs eax, esi
	mov dword ptr [r14 + 1848], ecx
	cmp byte ptr [r12 + 27], 0
	je .L11ec11
.L11ec04:
	mov rcx, qword ptr [r12 + 2104]
	cdqe
	mov eax, dword ptr [rcx + 4*rax]
.L11ec11:
	cmp eax, -1
	je .L11e423
	mov rdx, qword ptr [rbx + 48]
	mov rsi, qword ptr [rbx + 112]
	cdqe
	mov r14, qword ptr [rbx + 24]
	mov rcx, qword ptr [rdx + 16]
	mov rax, qword ptr [rcx + 8*rax]
	mov rcx, qword ptr [rsi]
	mov qword ptr [rcx + 8*r15], rax
.L11ec37:
	cmp dword ptr [rbx + 104], 0
	jle .L11eaea
	cmp r13d, dword ptr [rbx + 40]
	jge .L11eaea
	mov r14d, r13d
	mov r12d, 1
	mov qword ptr [rbx + 80], r13
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L11ec60:
	mov rcx, qword ptr [rbx + 112]
	mov rdx, qword ptr [rbx + 48]
	mov rsi, qword ptr [rbx + 56]
	mov rcx, qword ptr [rcx]
	mov eax, dword ptr [rdx + 8]
	mov rcx, qword ptr [rcx + 8*r15]
	movzx ecx, byte ptr [rcx + r12 - 1]
	shl ecx, 4
	add rcx, qword ptr [rdx + 24]
	movsx rcx, word ptr [rcx + 2*rsi]
	test rcx, rcx
	js .L11ecd0
	mov rdi, qword ptr [rbx + 24]
	imul rsi, rcx, 2120
	mov rdx, qword ptr [rbx + 152]
	mov ecx, 2
	lea r8, [rbx + 76]
	lea r9, [rbx + 72]
	add rsi, qword ptr [rdi + 208]
	push rax
	push qword ptr [rbx + 88]
	call codebook_decode_deinterleave_repeat
	add rsp, 16
	test eax, eax
	je .L11e423
	inc r13d
	jmp .L11ece9
	nop dword ptr [rax]
.L11ecd0:
	lea ecx, [r14 + r12]
	inc r13d
	imul eax, ecx
	add eax, dword ptr [rdx]
	mov ecx, eax
	sar eax
	and ecx, 1
	mov dword ptr [rbx + 72], eax
	mov dword ptr [rbx + 76], ecx
.L11ece9:
	lea rax, [r12 + 1]
	cmp r12, qword ptr [rbx + 104]
	jge .L11ead9
	add r12d, r14d
	cmp r12d, dword ptr [rbx + 40]
	mov r12, rax
	jl .L11ec60
	jmp .L11ead9
.L11ed0d:
	mov rdi, r14
	mov rsi, r12
	call codebook_decode_scalar_raw
	cmp byte ptr [r12 + 27], 0
	jne .L11ec04
	jmp .L11ec11
.L11ed29:
	xor r13d, r13d
	xor r15d, r15d
	jmp .L11ed4f
.L11ed31:
	mov r13, qword ptr [rbx + 80]
	mov r14, qword ptr [rbx + 24]
	mov rsi, qword ptr [rbx + 48]
	lea r13d, [r13 + rax - 1]
.L11ed42:
	inc r15
	cmp r13d, dword ptr [rbx + 40]
	jge .L11eac3
.L11ed4f:
	mov eax, dword ptr [rsi + 8]
	imul eax, r13d
	add eax, dword ptr [rsi]
	cdq
	idiv dword ptr [rbx + 20]
	cmp qword ptr [rbx + 56], 0
	mov dword ptr [rbx + 76], edx
	mov dword ptr [rbx + 72], eax
	jne .L11ee87
	movzx eax, byte ptr [rsi + 13]
	imul r12, rax, 2120
	add r12, qword ptr [r14 + 208]
	mov eax, dword ptr [r14 + 1848]
	cmp eax, 9
	jg .L11edf6
	test eax, eax
	jne .L11eda0
	mov dword ptr [r14 + 1844], 0
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L11eda0:
	cmp dword ptr [r14 + 1836], 0
	je .L11edb4
	cmp byte ptr [r14 + 1828], 0
	je .L11edf6
.L11edb4:
	mov rdi, r14
	call get8_packet_raw
	cmp eax, -1
	je .L11edf6
	vmovdqa xmm1, xmmword ptr [rip + vorbis_block_ab8b90]
	vmovq xmm0, qword ptr [r14 + 1844]
	mov ecx, dword ptr [r14 + 1848]
	shlx eax, eax, ecx
	vpinsrd xmm1, xmm1, eax, 0
	vpaddd xmm0, xmm0, xmm1
	vmovq qword ptr [r14 + 1844], xmm0
	cmp ecx, 17
	jl .L11eda0
.L11edf6:
	mov ecx, dword ptr [r14 + 1844]
	mov eax, ecx
	and eax, 1023
	movsx eax, word ptr [r12 + 2*rax + 48]
	test eax, eax
	js .L11ef5a
	mov rdx, qword ptr [r12 + 8]
	movsxd rsi, eax
	movzx edx, byte ptr [rdx + rsi]
	mov esi, 4294967295
	shrx ecx, ecx, edx
	mov dword ptr [r14 + 1844], ecx
	mov ecx, dword ptr [r14 + 1848]
	sub ecx, edx
	mov edx, 0
	test ecx, ecx
	cmovle ecx, edx
	cmovs eax, esi
	mov dword ptr [r14 + 1848], ecx
	cmp byte ptr [r12 + 27], 0
	je .L11ee61
.L11ee54:
	mov rcx, qword ptr [r12 + 2104]
	cdqe
	mov eax, dword ptr [rcx + 4*rax]
.L11ee61:
	cmp eax, -1
	je .L11e423
	mov rsi, qword ptr [rbx + 48]
	mov rdx, qword ptr [rbx + 112]
	cdqe
	mov r14, qword ptr [rbx + 24]
	mov rcx, qword ptr [rsi + 16]
	mov rax, qword ptr [rcx + 8*rax]
	mov rcx, qword ptr [rdx]
	mov qword ptr [rcx + 8*r15], rax
.L11ee87:
	cmp dword ptr [rbx + 104], 0
	jle .L11ed42
	cmp r13d, dword ptr [rbx + 40]
	jge .L11ed42
	mov r14d, r13d
	mov r12d, 1
	mov qword ptr [rbx + 80], r13
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L11eeb0:
	mov rcx, qword ptr [rbx + 112]
	mov rdx, qword ptr [rbx + 48]
	mov rsi, qword ptr [rbx + 56]
	mov rcx, qword ptr [rcx]
	mov eax, dword ptr [rdx + 8]
	mov rcx, qword ptr [rcx + 8*r15]
	movzx ecx, byte ptr [rcx + r12 - 1]
	shl ecx, 4
	add rcx, qword ptr [rdx + 24]
	movsx rcx, word ptr [rcx + 2*rsi]
	test rcx, rcx
	js .L11ef20
	mov rdi, qword ptr [rbx + 24]
	imul rsi, rcx, 2120
	mov rdx, qword ptr [rbx + 152]
	mov ecx, dword ptr [rbx + 20]
	lea r8, [rbx + 76]
	lea r9, [rbx + 72]
	add rsi, qword ptr [rdi + 208]
	push rax
	push qword ptr [rbx + 88]
	call codebook_decode_deinterleave_repeat
	add rsp, 16
	test eax, eax
	je .L11e423
	inc r13d
	jmp .L11ef36
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L11ef20:
	lea ecx, [r14 + r12]
	inc r13d
	imul eax, ecx
	add eax, dword ptr [rdx]
	cdq
	idiv dword ptr [rbx + 20]
	mov dword ptr [rbx + 76], edx
	mov dword ptr [rbx + 72], eax
.L11ef36:
	lea rax, [r12 + 1]
	cmp r12, qword ptr [rbx + 104]
	jge .L11ed31
	add r12d, r14d
	cmp r12d, dword ptr [rbx + 40]
	mov r12, rax
	jl .L11eeb0
	jmp .L11ed31
.L11ef5a:
	mov rdi, r14
	mov rsi, r12
	call codebook_decode_scalar_raw
	cmp byte ptr [r12 + 27], 0
	jne .L11ee54
	jmp .L11ee61
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size decode_residue, . - decode_residue
.endif

// Performs the inverse MDCT of a block.
.ifndef FROM_C_inverse_mdct
	.section .text.inverse_mdct,"ax",@progbits
	.globl inverse_mdct
	.type inverse_mdct,@function
inverse_mdct:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	and rsp, -32
	sub rsp, 192
	mov rbx, rsp
	mov r10, rdx
	mov r13, rdi
	mov edx, esi
	mov r11d, esi
	mov edi, dword ptr [r10 + 172]
	mov r12, qword ptr [r10 + 152]
	sar edx
	movsxd rax, edx
	test r12, r12
	je .L11eff7
	lea esi, [4*rdx - 2147483641]
	cmp esi, 2147483656
	jb .L11eff2
	lea esi, [4*rdx]
	mov r8d, edi
	add esi, 7
	and esi, 2147483640
	sub r8d, esi
	jl .L11eff2
	cmp r8d, dword ptr [r10 + 168]
	jge .L11f4ac
.L11eff2:
	xor r12d, r12d
	jmp .L11f010
.L11eff7:
	lea rsi, [4*rax + 15]
	mov r12, rsp
	and rsi, -16
	sub r12, rsi
	and r12, -32
	mov rsp, r12
.L11f010:
	mov esi, ecx
	lea r15, [r12 + 4*rax]
	lea r14, [4*rax]
	lea rcx, [r12 + 4*rax - 8]
	mov dword ptr [rbx + 20], r11d
	mov qword ptr [rbx + 152], r10
	mov dword ptr [rbx + 92], edi
	mov r8, qword ptr [r10 + 8*rsi + 1472]
	mov qword ptr [rbx + 104], r14
	mov qword ptr [rbx + 136], rsi
	mov qword ptr [rbx + 128], r15
	mov qword ptr [rbx + 32], r8
	test edx, edx
	je .L11f06e
	lea r9, [r14 - 16]
	cmp r9, 256
	jae .L11f076
	mov rdi, r15
	mov rsi, r13
	mov r15, r8
	jmp .L11f25d
.L11f06e:
	mov r15, r8
	jmp .L11f2b5
.L11f076:
	mov rdi, r14
	mov r14, r9
	or r9, 12
	mov qword ptr [rbx + 40], rdx
	shr r14, 4
	add r9, r13
	lea rsi, [8*r14]
	sub rdi, rsi
	lea rsi, [rdi + r12 - 8]
	lea rdi, [r8 + 8*r14 + 8]
	cmp rsi, r9
	setb r9b
	cmp r13, r15
	setb r10b
	cmp rsi, rdi
	setb dl
	cmp r8, r15
	setb sil
	test r9b, r10b
	jne .L11f24b
	and dl, sil
	jne .L11f24b
	vbroadcastsd ymm0, qword ptr [rip + long_aee580]
	vbroadcastsd ymm1, qword ptr [rip + long_aeebd8]
	vbroadcastsd ymm2, qword ptr [rip + vorbis_long_aeeb48]
	vmovaps ymm3, ymmword ptr [rip + vorbis_block_aea060]
	vmovaps ymm4, ymmword ptr [rip + vorbis_block_ae8280]
	vmovaps ymm5, ymmword ptr [rip + vorbis_block_aea8a0]
	vmovaps ymm6, ymmword ptr [rip + vorbis_block_aec8c0]
	lea rsi, [r14 + 1]
	mov r8, qword ptr [rbx + 32]
	mov r9d, 8
	not r14
	lea rdi, [r12 + 4*rax]
	mov edx, esi
	and edx, 7
	cmovne r9, rdx
	xor r10d, r10d
	xor r11d, r11d
	sub rsi, r9
	add r14, r9
	lea r9, [4*rax]
	lea rdx, [8*rsi]
	lea r15, [r8 + 8*rsi]
	shl rsi, 4
	lea r9, [r9 + r12 - 64]
	sub rcx, rdx
	sub rdi, rdx
	add rsi, r13
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L11f160:
	vmovups ymm8, ymmword ptr [r13 + 2*r11 + 64]
	vmovups ymm9, ymmword ptr [r13 + 2*r11 + 96]
	vmovups ymm7, ymmword ptr [r13 + 2*r11 + 32]
	vmovups xmm12, xmmword ptr [r13 + 2*r11 + 16]
	vpermps ymm10, ymm0, ymm9
	vpermps ymm11, ymm0, ymm8
	vpermps ymm9, ymm1, ymm9
	vpermps ymm8, ymm1, ymm8
	vpermps ymm14, ymm0, ymm7
	vpermps ymm7, ymm1, ymm7
	vblendps ymm10, ymm11, ymm10, 192
	vmovups xmm11, xmmword ptr [r13 + 2*r11]
	vblendps ymm8, ymm8, ymm9, 192
	vunpckhps xmm9, xmm11, xmm12
	vunpcklps xmm13, xmm11, xmm12
	vmovsd xmm7, xmm7, xmm9
	vmovups ymm9, ymmword ptr [r8 + r11 + 32]
	vmovsd xmm13, xmm14, xmm13
	vblendps ymm7, ymm7, ymm8, 240
	vmovups ymm8, ymmword ptr [r8 + r11]
	vblendps ymm10, ymm13, ymm10, 240
	add r11, 64
	vshufps ymm11, ymm8, ymm9, 136
	vshufps ymm8, ymm8, ymm9, 221
	vpermpd ymm8, ymm8, 216
	vpermpd ymm11, ymm11, 216
	vxorps ymm9, ymm8, ymm2
	vmulps ymm9, ymm9, ymm7
	vmulps ymm7, ymm11, ymm7
	vfmadd231ps ymm9, ymm10, ymm11
	vfmadd231ps ymm7, ymm10, ymm8
	vpermps ymm8, ymm3, ymm9
	vpermps ymm10, ymm4, ymm7
	vpermps ymm9, ymm5, ymm9
	vpermps ymm7, ymm6, ymm7
	vblendps ymm8, ymm10, ymm8, 170
	vblendps ymm7, ymm7, ymm9, 170
	vmovups ymmword ptr [r9 + 8*r10], ymm7
	vmovups ymmword ptr [r9 + 8*r10 + 32], ymm8
	add r10, -8
	cmp r14, r10
	jne .L11f160
	mov r11d, dword ptr [rbx + 20]
	jmp .L11f259
.L11f24b:
	mov r8, qword ptr [rbx + 32]
	lea rdi, [r12 + 4*rax]
	mov rsi, r13
	mov r15, r8
.L11f259:
	mov rdx, qword ptr [rbx + 40]
.L11f25d:
	lea r9, [r13 + 4*rax]
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L11f270:
	vmovss xmm1, dword ptr [rsi + 8]
	vmovss xmm0, dword ptr [rsi]
	vmulss xmm1, xmm1, dword ptr [r15 + 4]
	vfmsub231ss xmm1, xmm0, dword ptr [r15]
	vmovss dword ptr [rdi - 4], xmm1
	mov rdi, rcx
	vmovss xmm1, dword ptr [rsi + 8]
	vmovss xmm0, dword ptr [rsi]
	add rsi, 16
	vmulss xmm1, xmm1, dword ptr [r15]
	vfmadd231ss xmm1, xmm0, dword ptr [r15 + 4]
	add r15, 8
	vmovss dword ptr [rcx], xmm1
	add rcx, -8
	cmp rsi, r9
	jne .L11f270
.L11f2b5:
	mov r14d, r11d
	sar r14d, 2
	cmp rcx, r12
	jb .L11f312
	lea rsi, [4*rax]
	lea rsi, [rsi + r13 - 4]
	.byte 0x66,0x90
.L11f2d0:
	vmovss xmm0, dword ptr [rsi - 8]
	vmovss xmm1, dword ptr [rsi]
	vmulss xmm0, xmm0, dword ptr [r15 + 4]
	vfnmadd231ss xmm0, xmm1, dword ptr [r15]
	vmovss dword ptr [rcx + 4], xmm0
	vmovss xmm1, dword ptr [r15]
	vmovss xmm0, dword ptr [rsi]
	vmulss xmm1, xmm1, dword ptr [rsi - 8]
	add rsi, -16
	vfnmsub231ss xmm1, xmm0, dword ptr [r15 + 4]
	add r15, 8
	vmovss dword ptr [rcx], xmm1
	add rcx, -8
	cmp rcx, r12
	jae .L11f2d0
.L11f312:
	movsxd r9, r14d
	lea rax, [r8 + 4*rax - 32]
	cmp rax, r8
	jb .L11f3f9
	lea rcx, [r13 + 4*r9 + 12]
	lea rdi, [r12 + 4*r9 + 4]
	xor esi, esi
	nop
.L11f330:
	vmovss xmm1, dword ptr [rdi + rsi]
	vmovss xmm2, dword ptr [r12 + rsi + 4]
	vmovss xmm0, dword ptr [rdi + rsi - 4]
	vsubss xmm0, xmm0, dword ptr [r12 + rsi]
	vsubss xmm3, xmm1, xmm2
	vaddss xmm1, xmm1, xmm2
	vmovss dword ptr [rcx + rsi - 8], xmm1
	vmovss xmm1, dword ptr [rdi + rsi - 4]
	vaddss xmm1, xmm1, dword ptr [r12 + rsi]
	vmovss dword ptr [rcx + rsi - 12], xmm1
	vmulss xmm1, xmm0, dword ptr [rax + 20]
	vfmsub231ss xmm1, xmm3, dword ptr [rax + 16]
	vmovss dword ptr [r13 + rsi + 4], xmm1
	vmulss xmm1, xmm3, dword ptr [rax + 20]
	vfmadd231ss xmm1, xmm0, dword ptr [rax + 16]
	vmovss dword ptr [r13 + rsi], xmm1
	vmovss xmm1, dword ptr [rdi + rsi + 8]
	vmovss xmm2, dword ptr [r12 + rsi + 12]
	vmovss xmm0, dword ptr [rdi + rsi + 4]
	vsubss xmm0, xmm0, dword ptr [r12 + rsi + 8]
	vsubss xmm3, xmm1, xmm2
	vaddss xmm1, xmm1, xmm2
	vmovss dword ptr [rcx + rsi], xmm1
	vmovss xmm1, dword ptr [rdi + rsi + 4]
	vaddss xmm1, xmm1, dword ptr [r12 + rsi + 8]
	vmovss dword ptr [rcx + rsi - 4], xmm1
	vmulss xmm1, xmm0, dword ptr [rax + 4]
	vfmsub231ss xmm1, xmm3, dword ptr [rax]
	vmovss dword ptr [r13 + rsi + 12], xmm1
	vmulss xmm1, xmm3, dword ptr [rax + 4]
	vfmadd231ss xmm1, xmm0, dword ptr [rax]
	add rax, -32
	vmovss dword ptr [r13 + rsi + 8], xmm1
	add rsi, 16
	cmp rax, r8
	jae .L11f330
.L11f3f9:
	mov eax, r11d
	mov qword ptr [rbx + 144], r12
	mov qword ptr [rbx + 120], r9
	mov dword ptr [rbx + 48], r14d
	sar eax, 3
	mov qword ptr [rbx + 64], rax
	test r11d, r11d
	js .L11f439
	cmp r11d, 16383
	ja .L11f446
	cmp r11d, 15
	ja .L11f471
	mov eax, r11d
	lea rcx, [rip + vorbis_data_ab8dd0]
	movsx eax, byte ptr [rax + rcx]
	jmp .L11f4f5
.L11f439:
	mov qword ptr [rbx + 24], 0
	jmp .L11f4f9
.L11f446:
	mov eax, r11d
	cmp r11d, 16777215
	ja .L11f490
	cmp r11d, 524287
	ja .L11f4be
	shr eax, 15
	lea rcx, [rip + vorbis_data_ab8dd0]
	movsx eax, byte ptr [rax + rcx]
	add eax, 15
	jmp .L11f4f5
.L11f471:
	mov eax, r11d
	cmp r11d, 511
	ja .L11f4d1
	shr eax, 5
	lea rcx, [rip + vorbis_data_ab8dd0]
	movsx eax, byte ptr [rax + rcx]
	add eax, 5
	jmp .L11f4f5
.L11f490:
	cmp r11d, 536870911
	ja .L11f4e4
	shr eax, 25
	lea rcx, [rip + vorbis_data_ab8dd0]
	movsx eax, byte ptr [rax + rcx]
	add eax, 25
	jmp .L11f4f5
.L11f4ac:
	movsxd rsi, r8d
	mov dword ptr [r10 + 172], r8d
	add r12, rsi
	jmp .L11f010
.L11f4be:
	shr eax, 20
	lea rcx, [rip + vorbis_data_ab8dd0]
	movsx eax, byte ptr [rax + rcx]
	add eax, 20
	jmp .L11f4f5
.L11f4d1:
	shr eax, 10
	lea rcx, [rip + vorbis_data_ab8dd0]
	movsx eax, byte ptr [rax + rcx]
	add eax, 10
	jmp .L11f4f5
.L11f4e4:
	shr eax, 30
	lea rcx, [rip + vorbis_data_ab8dd0]
	movsx eax, byte ptr [rax + rcx]
	add eax, 30
.L11f4f5:
	mov qword ptr [rbx + 24], rax
.L11f4f9:
	mov rax, qword ptr [rbx + 64]
	mov r12d, r11d
	dec edx
	mov rsi, r13
	sar r12d, 4
	mov r15, rdx
	mov edi, r12d
	mov r14d, eax
	neg r14d
	mov ecx, r14d
	vzeroupper
	call imdct_step3_iter0_loop
	mov edx, r15d
	sub edx, dword ptr [rbx + 48]
	mov r8, qword ptr [rbx + 32]
	mov edi, r12d
	mov rsi, r13
	mov ecx, r14d
	call imdct_step3_iter0_loop
	mov r14d, dword ptr [rbx + 20]
	mov r8, qword ptr [rbx + 32]
	neg r12d
	mov rsi, r13
	mov edx, r15d
	mov r9d, 16
	mov qword ptr [rbx + 40], r15
	mov ecx, r12d
	sar r14d, 5
	mov edi, r14d
	call imdct_step3_inner_r_loop
	mov edx, r15d
	mov r15, qword ptr [rbx + 64]
	mov r8, qword ptr [rbx + 32]
	mov edi, r14d
	mov rsi, r13
	mov ecx, r12d
	mov r9d, 16
	sub edx, r15d
	call imdct_step3_inner_r_loop
	lea eax, [r15 + r15]
	mov r15, qword ptr [rbx + 40]
	mov r8, qword ptr [rbx + 32]
	mov edi, r14d
	mov rsi, r13
	mov ecx, r12d
	mov r9d, 16
	mov edx, r15d
	sub edx, eax
	call imdct_step3_inner_r_loop
	mov rax, qword ptr [rbx + 64]
	mov r8, qword ptr [rbx + 32]
	mov edx, r15d
	mov edi, r14d
	mov rsi, r13
	mov ecx, r12d
	mov r9d, 16
	mov dword ptr [rbx + 88], r14d
	mov qword ptr [rbx + 72], r13
	lea eax, [rax + 2*rax]
	sub edx, eax
	call imdct_step3_inner_r_loop
	mov rdx, qword ptr [rbx + 24]
	mov esi, 2
	lea eax, [rdx - 4]
	sar eax
	mov dword ptr [rbx + 60], eax
	cmp eax, 3
	jl .L11f68f
	mov r13, qword ptr [rbx + 72]
	mov r14, qword ptr [rbx + 32]
	mov ecx, 2
	jmp .L11f60b
	.byte 0x66,0x90
.L11f600:
	mov rcx, qword ptr [rbx + 112]
	inc ecx
	cmp ecx, dword ptr [rbx + 60]
	je .L11f686
.L11f60b:
	mov eax, 2
	mov qword ptr [rbx + 112], rcx
	shlx r12d, eax, ecx
	test r12d, r12d
	jle .L11f600
	mov rdx, qword ptr [rbx + 112]
	mov ecx, dword ptr [rbx + 20]
	lea eax, [rdx + 2]
	sarx esi, ecx, eax
	lea eax, [rdx + 4]
	sarx eax, ecx, eax
	mov dword ptr [rbx + 48], esi
	sar esi
	mov dword ptr [rbx + 100], eax
	mov eax, 8
	neg esi
	shlx eax, eax, edx
	mov dword ptr [rbx + 80], esi
	mov dword ptr [rbx + 96], eax
	mov rax, qword ptr [rbx + 40]
	mov r15d, eax
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L11f660:
	mov edi, dword ptr [rbx + 100]
	mov ecx, dword ptr [rbx + 80]
	mov r9d, dword ptr [rbx + 96]
	mov rsi, r13
	mov edx, r15d
	mov r8, r14
	call imdct_step3_inner_r_loop
	sub r15d, dword ptr [rbx + 48]
	dec r12d
	jne .L11f660
	jmp .L11f600
.L11f686:
	mov eax, dword ptr [rbx + 60]
	mov rdx, qword ptr [rbx + 24]
	mov esi, eax
.L11f68f:
	add edx, -7
	cmp esi, edx
	jge .L11f8f0
	vbroadcastss xmm0, dword ptr [rip + int_aede0c]
	mov rax, qword ptr [rbx + 72]
	mov rcx, qword ptr [rbx + 104]
	mov qword ptr [rbx + 24], rdx
	lea rax, [rcx + rax - 4]
	mov qword ptr [rbx + 80], rax
	jmp .L11f6d2
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L11f6c0:
	mov rsi, qword ptr [rbx + 48]
	mov rdx, qword ptr [rbx + 24]
	inc esi
	cmp esi, edx
	je .L11f8f0
.L11f6d2:
	lea eax, [rsi + 6]
	mov qword ptr [rbx + 48], rsi
	sarx r10d, dword ptr [rbx + 20], eax
	test r10d, r10d
	jle .L11f6c0
	mov rdx, qword ptr [rbx + 48]
	mov ecx, 8
	mov eax, 2
	mov r8, qword ptr [rbx + 32]
	shlx r11d, eax, edx
	lea eax, [rdx + 2]
	shlx ecx, ecx, edx
	sarx eax, dword ptr [rbx + 20], eax
	movsxd r14, ecx
	mov ecx, 16
	lea r9d, [r11 + 1]
	shlx ecx, ecx, edx
	movsxd r15, ecx
	mov ecx, 24
	shlx ecx, ecx, edx
	movsxd r12, ecx
	mov ecx, 32
	movsxd r13, eax
	shlx ecx, ecx, edx
	sar eax
	movsxd rdx, ecx
	movsxd rcx, eax
	mov rax, qword ptr [rbx + 80]
	shl r13, 2
	not rcx
	neg r13
	shl rcx, 2
	jmp .L11f771
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L11f760:
	add rax, -32
	lea r8, [r8 + 4*rdx]
	dec r10d
	jle .L11f6c0
.L11f771:
	test r11d, r11d
	jle .L11f760
	vmovss xmm6, dword ptr [r8 + 4*r14 + 4]
	vmovss xmm4, dword ptr [r8 + 4*r15 + 4]
	vmovss xmm2, dword ptr [r8 + 4*r12 + 4]
	vmovss xmm8, dword ptr [r8 + 4]
	vbroadcastss xmm1, dword ptr [r8 + 4*r12]
	mov esi, r9d
	mov rdi, rax
	vxorps xmm7, xmm6, xmm0
	vxorps xmm5, xmm4, xmm0
	vxorps xmm3, xmm2, xmm0
	vxorps xmm9, xmm8, xmm0
	vinsertps xmm2, xmm3, xmm2, 28
	vinsertps xmm4, xmm5, xmm4, 28
	vinsertps xmm6, xmm7, xmm6, 28
	vbroadcastss xmm3, dword ptr [r8 + 4*r15]
	vbroadcastss xmm5, dword ptr [r8 + 4*r14]
	vbroadcastss xmm7, dword ptr [r8]
	vinsertps xmm8, xmm9, xmm8, 28
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L11f7e0:
	vmovsd xmm9, qword ptr [rdi - 4]
	vmovsd xmm10, qword ptr [rdi + rcx]
	dec esi
	vmovshdup xmm11, xmm9
	vaddss xmm11, xmm11, dword ptr [rdi + rcx + 4]
	vsubps xmm10, xmm9, xmm10
	vmovss dword ptr [rdi], xmm11
	vaddss xmm9, xmm9, dword ptr [rdi + rcx]
	vmovss dword ptr [rdi - 4], xmm9
	vmulps xmm9, xmm8, xmm10
	vshufps xmm9, xmm9, xmm9, 225
	vfmadd231ps xmm9, xmm7, xmm10
	vmovlps qword ptr [rdi + rcx], xmm9
	vmovsd xmm9, qword ptr [rdi - 12]
	vmovsd xmm10, qword ptr [rdi + rcx - 8]
	vmovshdup xmm11, xmm9
	vaddss xmm11, xmm11, dword ptr [rdi + rcx - 4]
	vsubps xmm10, xmm9, xmm10
	vmovss dword ptr [rdi - 8], xmm11
	vaddss xmm9, xmm9, dword ptr [rdi + rcx - 8]
	vmovss dword ptr [rdi - 12], xmm9
	vmulps xmm9, xmm10, xmm6
	vshufps xmm9, xmm9, xmm9, 225
	vfmadd231ps xmm9, xmm5, xmm10
	vmovlps qword ptr [rdi + rcx - 8], xmm9
	vmovsd xmm9, qword ptr [rdi - 20]
	vmovsd xmm10, qword ptr [rdi + rcx - 16]
	vmovshdup xmm11, xmm9
	vaddss xmm11, xmm11, dword ptr [rdi + rcx - 12]
	vsubps xmm10, xmm9, xmm10
	vmovss dword ptr [rdi - 16], xmm11
	vaddss xmm9, xmm9, dword ptr [rdi + rcx - 16]
	vmovss dword ptr [rdi - 20], xmm9
	vmulps xmm9, xmm10, xmm4
	vshufps xmm9, xmm9, xmm9, 225
	vfmadd231ps xmm9, xmm3, xmm10
	vmovlps qword ptr [rdi + rcx - 16], xmm9
	vmovsd xmm9, qword ptr [rdi - 28]
	vmovsd xmm10, qword ptr [rdi + rcx - 24]
	vmovshdup xmm11, xmm9
	vaddss xmm11, xmm11, dword ptr [rdi + rcx - 20]
	vsubps xmm10, xmm9, xmm10
	vmovss dword ptr [rdi - 24], xmm11
	vaddss xmm9, xmm9, dword ptr [rdi + rcx - 24]
	vmovss dword ptr [rdi - 28], xmm9
	vmulps xmm9, xmm10, xmm2
	vshufps xmm9, xmm9, xmm9, 225
	vfmadd231ps xmm9, xmm1, xmm10
	vmovlps qword ptr [rdi + rcx - 24], xmm9
	add rdi, r13
	cmp esi, 1
	ja .L11f7e0
	jmp .L11f760
.L11f8f0:
	mov r11, qword ptr [rbx + 144]
	mov rax, qword ptr [rbx + 120]
	mov edx, dword ptr [rbx + 88]
	mov r10, qword ptr [rbx + 72]
	mov r14, qword ptr [rbx + 104]
	lea rax, [r11 + 4*rax]
	test edx, edx
	jle .L11fad3
	movsxd rcx, dword ptr [rbx + 40]
	shl edx, 4
	mov rsi, qword ptr [rbx + 32]
	vbroadcastss xmm0, dword ptr [rip + int_aede0c]
	movsxd rdx, edx
	shl rdx, 2
	lea rcx, [r10 + 4*rcx]
	sub rcx, rdx
	movsxd rdx, dword ptr [rbx + 64]
	vmovss xmm1, dword ptr [rsi + 4*rdx]
	lea rdx, [r14 + r10 - 64]
	vxorps xmm0, xmm1, xmm0
	vinsertps xmm1, xmm1, xmm0, 16
	vshufps xmm0, xmm1, xmm1, 16
	vshufps xmm1, xmm1, xmm1, 4
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L11f960:
	vmovsd xmm6, qword ptr [rdx]
	vmovsd xmm11, qword ptr [rdx + 16]
	vmovsd xmm7, qword ptr [rdx + 56]
	vmovsd xmm8, qword ptr [rdx + 24]
	vmovsd xmm10, qword ptr [rdx + 8]
	vmovsd xmm12, qword ptr [rdx + 40]
	vmovsd xmm9, qword ptr [rdx + 48]
	vmovsd xmm13, qword ptr [rdx + 32]
	lea rsi, [rdx - 64]
	vshufps xmm5, xmm6, xmm11, 17
	vmovlhps xmm14, xmm6, xmm11
	vsubps xmm2, xmm7, xmm8
	vsubps xmm3, xmm12, xmm10
	vaddps xmm7, xmm8, xmm7
	vaddps xmm8, xmm12, xmm10
	vmovss xmm12, dword ptr [rdx + 52]
	vshufps xmm6, xmm11, xmm6, 0
	vshufps xmm4, xmm13, xmm9, 17
	vshufps xmm5, xmm11, xmm5, 129
	vshufps xmm14, xmm11, xmm14, 132
	vmovss xmm11, dword ptr [rdx + 20]
	vshufps xmm4, xmm9, xmm4, 129
	vsubps xmm5, xmm4, xmm5
	vmovlhps xmm4, xmm13, xmm9
	vshufps xmm4, xmm9, xmm4, 132
	vshufps xmm9, xmm9, xmm13, 0
	vmovddup xmm2, xmm2
	vshufps xmm3, xmm3, xmm3, 17
	vsubps xmm14, xmm4, xmm14
	vaddps xmm4, xmm14, xmm5
	vsubps xmm15, xmm5, xmm14
	vshufps xmm14, xmm14, xmm14, 138
	vshufps xmm5, xmm5, xmm5, 138
	vmovss xmm9, xmm9, xmm12
	vinsertps xmm9, xmm9, dword ptr [rdx + 36], 48
	vmovss xmm6, xmm6, xmm11
	vinsertps xmm6, xmm6, dword ptr [rdx + 4], 48
	vblendps xmm4, xmm4, xmm15, 2
	vsubps xmm15, xmm14, xmm5
	vaddps xmm5, xmm14, xmm5
	vmulps xmm4, xmm0, xmm4
	vblendps xmm5, xmm15, xmm5, 2
	vmulps xmm5, xmm5, xmm1
	vaddps xmm6, xmm9, xmm6
	vsubps xmm9, xmm7, xmm8
	vaddps xmm7, xmm8, xmm7
	vmovddup xmm7, xmm7
	vshufps xmm8, xmm6, xmm6, 27
	vinsertf128 ymm7, ymm9, xmm7, 1
	vsubps xmm9, xmm6, xmm8
	vaddps xmm6, xmm8, xmm6
	vshufpd ymm7, ymm7, ymm7, 12
	vinsertf128 ymm6, ymm9, xmm6, 1
	vshufpd ymm6, ymm6, ymm6, 12
	vaddps ymm8, ymm7, ymm6
	vsubps ymm6, ymm7, ymm6
	vaddps xmm7, xmm2, xmm3
	vsubps xmm2, xmm2, xmm3
	vblendps xmm3, xmm2, xmm7, 8
	vblendps xmm2, xmm7, xmm2, 2
	vblendps ymm6, ymm6, ymm8, 201
	vinsertf128 ymm2, ymm2, xmm3, 1
	vsubps xmm3, xmm4, xmm5
	vaddps xmm4, xmm4, xmm5
	vmovups ymmword ptr [rdx + 32], ymm6
	vshufpd ymm2, ymm2, ymm2, 12
	vinsertf128 ymm3, ymm3, xmm4, 1
	vshufpd ymm3, ymm3, ymm3, 12
	vaddps ymm4, ymm2, ymm3
	vsubps ymm2, ymm2, ymm3
	vblendps ymm2, ymm2, ymm4, 201
	vmovups ymmword ptr [rdx], ymm2
	add rdx, -4
	cmp rdx, rcx
	mov rdx, rsi
	ja .L11f960
.L11fad3:
	mov r9, qword ptr [rbx + 152]
	mov rdi, qword ptr [rbx + 136]
	mov r8, qword ptr [rbx + 128]
	add rax, -16
	cmp rax, r11
	jb .L11fb84
	mov rcx, qword ptr [r9 + 8*rdi + 1536]
	lea rdx, [r14 + r11 - 4]
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L11fb10:
	movzx esi, word ptr [rcx]
	vmovss xmm0, dword ptr [r10 + 4*rsi]
	vmovss dword ptr [rdx], xmm0
	vmovss xmm0, dword ptr [r10 + 4*rsi + 4]
	vmovss dword ptr [rdx - 4], xmm0
	vmovss xmm0, dword ptr [r10 + 4*rsi + 8]
	vmovss dword ptr [rax + 12], xmm0
	vmovss xmm0, dword ptr [r10 + 4*rsi + 12]
	vmovss dword ptr [rax + 8], xmm0
	movzx esi, word ptr [rcx + 2]
	add rcx, 4
	vmovss xmm0, dword ptr [r10 + 4*rsi]
	vmovss dword ptr [rdx - 8], xmm0
	vmovss xmm0, dword ptr [r10 + 4*rsi + 4]
	vmovss dword ptr [rdx - 12], xmm0
	add rdx, -16
	vmovss xmm0, dword ptr [r10 + 4*rsi + 8]
	vmovss dword ptr [rax + 4], xmm0
	vmovss xmm0, dword ptr [r10 + 4*rsi + 12]
	vmovss dword ptr [rax], xmm0
	add rax, -16
	cmp rax, r11
	jae .L11fb10
.L11fb84:
	lea rax, [r8 - 16]
	cmp r11, rax
	jae .L11fc8a
	vbroadcastss xmm0, dword ptr [rip + int_aede0c]
	mov rcx, qword ptr [r9 + 8*rdi + 1504]
	xor edx, edx
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L11fbb0:
	vmovsd xmm1, qword ptr [r11 + rdx]
	vmovsd xmm2, qword ptr [rax + 8]
	lea rsi, [r11 + rdx + 16]
	vsubps xmm3, xmm1, xmm2
	vaddps xmm1, xmm1, xmm2
	vxorps xmm4, xmm3, xmm0
	vmovshdup xmm5, xmm1
	vblendps xmm2, xmm3, xmm1, 2
	vinsertps xmm4, xmm5, xmm4, 16
	vbroadcastss xmm5, dword ptr [rcx + rdx]
	vmulps xmm4, xmm4, xmm5
	vbroadcastss xmm5, dword ptr [rcx + rdx + 4]
	vfmadd213ps xmm5, xmm2, xmm4
	vblendps xmm2, xmm1, xmm3, 2
	vaddps xmm2, xmm2, xmm5
	vblendps xmm1, xmm1, xmm5, 2
	vmovlps qword ptr [r11 + rdx], xmm2
	vblendps xmm2, xmm5, xmm3, 2
	vsubps xmm1, xmm1, xmm2
	vmovlps qword ptr [rax + 8], xmm1
	vmovsd xmm1, qword ptr [r11 + rdx + 8]
	vmovsd xmm2, qword ptr [rax]
	vsubps xmm3, xmm1, xmm2
	vaddps xmm1, xmm1, xmm2
	vxorps xmm4, xmm3, xmm0
	vmovshdup xmm5, xmm1
	vblendps xmm2, xmm3, xmm1, 2
	vinsertps xmm4, xmm5, xmm4, 16
	vbroadcastss xmm5, dword ptr [rcx + rdx + 8]
	vmulps xmm4, xmm4, xmm5
	vbroadcastss xmm5, dword ptr [rcx + rdx + 12]
	vfmadd213ps xmm5, xmm2, xmm4
	vblendps xmm2, xmm1, xmm3, 2
	vaddps xmm2, xmm2, xmm5
	vsubss xmm1, xmm1, xmm5
	vmovlps qword ptr [r11 + rdx + 8], xmm2
	vsubps xmm2, xmm5, xmm3
	vmovss dword ptr [rax], xmm1
	add rdx, 16
	vextractps dword ptr [rax + 4], xmm2, 1
	add rax, -16
	cmp rsi, rax
	jb .L11fbb0
.L11fc8a:
	add r8, -32
	cmp r8, r11
	jb .L11fe0c
	vbroadcastss xmm0, dword ptr [rip + int_aede0c]
	mov rcx, qword ptr [r9 + 8*rdi + 1488]
	movsxd rax, dword ptr [rbx + 20]
	lea rdi, [r10 - 4]
	lea rdx, [r11 - 4]
	lea rsi, [r11 - 32]
	add r10, 12
	add rcx, -4
.L11fcc0:
	vmovss xmm1, dword ptr [rcx + r14 - 4]
	vmovss xmm4, dword ptr [rdx + r14]
	vmovss xmm2, dword ptr [rcx + r14]
	vmovss xmm3, dword ptr [rdx + r14 - 4]
	lea r8, [rsi + r14 - 32]
	add rsi, -32
	vmulss xmm5, xmm4, xmm1
	vfmsub231ss xmm5, xmm3, xmm2
	vmulss xmm2, xmm4, xmm2
	vfnmsub231ss xmm2, xmm3, xmm1
	vxorps xmm1, xmm5, xmm0
	vmovss dword ptr [r10 - 12], xmm5
	vmovss dword ptr [rdi + r14], xmm1
	vmovss dword ptr [r10 + r14 - 12], xmm2
	vmovss dword ptr [rdi + 4*rax], xmm2
	vmovss xmm1, dword ptr [rcx + r14 - 12]
	vmovss xmm4, dword ptr [rdx + r14 - 8]
	vmovss xmm2, dword ptr [rcx + r14 - 8]
	vmovss xmm3, dword ptr [rdx + r14 - 12]
	vmulss xmm5, xmm4, xmm1
	vfmsub231ss xmm5, xmm3, xmm2
	vmulss xmm2, xmm4, xmm2
	vfnmsub231ss xmm2, xmm3, xmm1
	vxorps xmm1, xmm5, xmm0
	vmovss dword ptr [r10 - 8], xmm5
	vmovss dword ptr [rdi + r14 - 4], xmm1
	vmovss dword ptr [r10 + r14 - 8], xmm2
	vmovss dword ptr [rdi + 4*rax - 4], xmm2
	vmovss xmm1, dword ptr [rcx + r14 - 20]
	vmovss xmm4, dword ptr [rdx + r14 - 16]
	vmovss xmm2, dword ptr [rcx + r14 - 16]
	vmovss xmm3, dword ptr [rdx + r14 - 20]
	vmulss xmm5, xmm4, xmm1
	vfmsub231ss xmm5, xmm3, xmm2
	vmulss xmm2, xmm4, xmm2
	vfnmsub231ss xmm2, xmm3, xmm1
	vxorps xmm1, xmm5, xmm0
	vmovss dword ptr [r10 - 4], xmm5
	vmovss dword ptr [rdi + r14 - 8], xmm1
	vmovss dword ptr [r10 + r14 - 4], xmm2
	vmovss dword ptr [rdi + 4*rax - 8], xmm2
	vmovss xmm1, dword ptr [rcx + r14 - 28]
	vmovss xmm4, dword ptr [rdx + r14 - 24]
	vmovss xmm2, dword ptr [rcx + r14 - 24]
	vmovss xmm3, dword ptr [rdx + r14 - 28]
	add rdx, -32
	add rcx, -32
	vmulss xmm5, xmm4, xmm1
	vfmsub231ss xmm5, xmm3, xmm2
	vmulss xmm2, xmm4, xmm2
	vfnmsub231ss xmm2, xmm3, xmm1
	vxorps xmm1, xmm5, xmm0
	vmovss dword ptr [r10], xmm5
	vmovss dword ptr [rdi + r14 - 12], xmm1
	vmovss dword ptr [r10 + r14], xmm2
	vmovss dword ptr [rdi + 4*rax - 12], xmm2
	add rdi, -16
	add r10, 16
	cmp r8, r11
	jae .L11fcc0
.L11fe0c:
	mov eax, dword ptr [rbx + 92]
	mov dword ptr [r9 + 172], eax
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
	.size inverse_mdct, . - inverse_mdct
.endif

// Allocates temporary memory from the end of the buffer or by malloc.
.ifndef FROM_C_setup_temp_malloc
	.section .text.setup_temp_malloc,"ax",@progbits
	.globl setup_temp_malloc
	.type setup_temp_malloc,@function
setup_temp_malloc:
	lea eax, [rsi - 2147483641]
	cmp eax, 2147483656
	jae .L11fe40
	xor eax, eax
	ret
.L11fe40:
	mov rax, qword ptr [rdi + 152]
	add esi, 7
	and esi, 2147483640
	test rax, rax
	je .L11fe62
	mov ecx, dword ptr [rdi + 172]
	sub ecx, esi
	jge .L11fe6a
	xor eax, eax
	ret
.L11fe62:
	mov edi, esi
	jmp qword ptr [rip + malloc_ptr]
.L11fe6a:
	cmp ecx, dword ptr [rdi + 168]
	jge .L11fe75
	xor eax, eax
	ret
.L11fe75:
	mov dword ptr [rdi + 172], ecx
	movsxd rcx, ecx
	add rax, rcx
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
	.size setup_temp_malloc, . - setup_temp_malloc
.endif

// Decodes codebook vectors into two interleaved channels.
.ifndef FROM_C_codebook_decode_deinterleave_repeat
	.section .text.codebook_decode_deinterleave_repeat,"ax",@progbits
	.globl codebook_decode_deinterleave_repeat
	.type codebook_decode_deinterleave_repeat,@function
codebook_decode_deinterleave_repeat:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	cmp byte ptr [rsi + 25], 0
	mov r14, rdi
	je .L120117
	mov eax, dword ptr [rbp + 24]
	mov ebx, dword ptr [r8]
	mov r15d, dword ptr [r9]
	mov qword ptr [rbp - 72], r8
	mov qword ptr [rbp - 80], r9
	test eax, eax
	jle .L1200f9
	mov edi, dword ptr [rbp + 16]
	mov r12d, ecx
	mov ecx, dword ptr [rsi]
	mov r13, rdx
	mov qword ptr [rbp - 64], rsi
	imul edi, r12d
	mov dword ptr [rbp - 44], edi
	jmp .L11feeb
	nop
.L11fee0:
	mov eax, dword ptr [rbp - 52]
	sub eax, ecx
	jle .L1200f9
.L11feeb:
	mov dword ptr [rbp - 52], eax
	mov eax, dword ptr [r14 + 1848]
	mov dword ptr [rbp - 48], ecx
	cmp eax, 9
	jg .L11ff70
	test eax, eax
	jne .L11ff10
	mov dword ptr [r14 + 1844], 0
	.byte 0x0f,0x1f,0x40,0x00
.L11ff10:
	cmp dword ptr [r14 + 1836], 0
	je .L11ff24
	cmp byte ptr [r14 + 1828], 0
	je .L11ff70
.L11ff24:
	mov rdi, r14
	call get8_packet_raw
	cmp eax, -1
	je .L11ff70
	vmovdqa xmm1, xmmword ptr [rip + vorbis_block_ab8b90]
	vmovq xmm0, qword ptr [r14 + 1844]
	mov ecx, dword ptr [r14 + 1848]
	shlx eax, eax, ecx
	vpinsrd xmm1, xmm1, eax, 0
	vpaddd xmm0, xmm0, xmm1
	vmovq qword ptr [r14 + 1844], xmm0
	cmp ecx, 17
	jl .L11ff10
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L11ff70:
	mov ecx, dword ptr [r14 + 1844]
	mov rsi, qword ptr [rbp - 64]
	mov eax, ecx
	and eax, 1023
	movsx eax, word ptr [rsi + 2*rax + 48]
	test eax, eax
	js .L11ffd0
	mov rdx, qword ptr [rsi + 8]
	movsxd rdi, eax
	mov r10d, 0
	movzx edx, byte ptr [rdx + rdi]
	shrx ecx, ecx, edx
	mov dword ptr [r14 + 1844], ecx
	mov ecx, dword ptr [r14 + 1848]
	sub ecx, edx
	mov edx, 4294967295
	test ecx, ecx
	cmovle ecx, r10d
	cmovs eax, edx
	mov dword ptr [r14 + 1848], ecx
	cmp byte ptr [rsi + 27], 0
	jne .L11ffe5
	jmp .L11fff1
	.byte 0x66,0x90
.L11ffd0:
	mov rdi, r14
	call codebook_decode_scalar_raw
	mov rsi, qword ptr [rbp - 64]
	xor r10d, r10d
	cmp byte ptr [rsi + 27], 0
	je .L11fff1
.L11ffe5:
	cmp eax, dword ptr [rsi + 2112]
	jge .L120141
.L11fff1:
	vpxor xmm1, xmm1, xmm1
	test eax, eax
	js .L12010d
	mov edx, r15d
	mov edi, dword ptr [rbp - 44]
	mov r8d, dword ptr [rbp - 48]
	imul edx, r12d
	add edx, ebx
	mov ecx, edi
	sub ecx, edx
	add edx, r8d
	cmp edx, edi
	cmovle ecx, r8d
	imul eax, dword ptr [rsi]
	cmp byte ptr [rsi + 26], 0
	je .L120090
	test ecx, ecx
	jle .L11fee0
	cdqe
	mov edx, ecx
	vpxor xmm0, xmm0, xmm0
	xor r9d, r9d
	shl rax, 2
	add rax, qword ptr [rsi + 32]
	jmp .L12005e
.L120040:
	inc ebx
	xor edi, edi
	cmp ebx, r12d
	sete dil
	cmove ebx, r10d
	inc r9
	add r15d, edi
	cmp r9, rdx
	jae .L11fee0
.L12005e:
	vaddss xmm0, xmm0, dword ptr [rax + 4*r9]
	movsxd rdi, ebx
	mov rdi, qword ptr [r13 + 8*rdi]
	test rdi, rdi
	je .L120040
	movsxd r8, r15d
	vaddss xmm1, xmm0, dword ptr [rdi + 4*r8]
	vmovss dword ptr [rdi + 4*r8], xmm1
	jmp .L120040
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L120090:
	test ecx, ecx
	jle .L11fee0
	cdqe
	mov edx, ecx
	xor r9d, r9d
	shl rax, 2
	jmp .L1200ce
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1200b0:
	inc ebx
	xor edi, edi
	cmp ebx, r12d
	sete dil
	cmove ebx, r10d
	inc r9
	add r15d, edi
	cmp r9, rdx
	jae .L11fee0
.L1200ce:
	movsxd rdi, ebx
	mov rdi, qword ptr [r13 + 8*rdi]
	test rdi, rdi
	je .L1200b0
	mov r8, qword ptr [rsi + 32]
	add r8, rax
	vaddss xmm0, xmm1, dword ptr [r8 + 4*r9]
	movsxd r8, r15d
	vaddss xmm0, xmm0, dword ptr [rdi + 4*r8]
	vmovss dword ptr [rdi + 4*r8], xmm0
	jmp .L1200b0
.L1200f9:
	mov rax, qword ptr [rbp - 72]
	mov dword ptr [rax], ebx
	mov rax, qword ptr [rbp - 80]
	mov dword ptr [rax], r15d
	mov eax, 1
	jmp .L120124
.L12010d:
	cmp byte ptr [r14 + 1828], 0
	je .L120133
.L120117:
	mov dword ptr [r14 + 180], 21
	xor eax, eax
.L120124:
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L120133:
	xor eax, eax
	cmp dword ptr [r14 + 1836], 0
	jne .L120124
	jmp .L120117
.L120141:
	lea rdi, [rip + aCodebookDecode_0]
	lea rsi, [rip + aToolsAirplayRx_1]
	lea rcx, [rip + aCSparseZCSorte]
	mov edx, 1933
	.byte 0x67,0xe8,0x8f,0x33,0xf5,0xff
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
	.size codebook_decode_deinterleave_repeat, . - codebook_decode_deinterleave_repeat
.endif

// Decodes the codebook entry that starts a vector.
.ifndef FROM_C_codebook_decode_start
	.section .text.codebook_decode_start,"ax",@progbits
	.globl codebook_decode_start
	.type codebook_decode_start,@function
codebook_decode_start:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	cmp byte ptr [rsi + 25], 0
	mov rbx, rdi
	je .L120245
	mov eax, dword ptr [rbx + 1848]
	mov r14, rsi
	cmp eax, 9
	jg .L1201f1
	test eax, eax
	jne .L1201a0
	mov dword ptr [rbx + 1844], 0
.L1201a0:
	cmp dword ptr [rbx + 1836], 0
	je .L1201b2
	cmp byte ptr [rbx + 1828], 0
	je .L1201f1
.L1201b2:
	mov rdi, rbx
	call get8_packet_raw
	cmp eax, -1
	je .L1201f1
	vmovdqa xmm1, xmmword ptr [rip + vorbis_block_ab8b90]
	vmovq xmm0, qword ptr [rbx + 1844]
	mov ecx, dword ptr [rbx + 1848]
	shlx eax, eax, ecx
	vpinsrd xmm1, xmm1, eax, 0
	vpaddd xmm0, xmm0, xmm1
	vmovq qword ptr [rbx + 1844], xmm0
	cmp ecx, 17
	jl .L1201a0
.L1201f1:
	mov eax, dword ptr [rbx + 1844]
	mov ecx, eax
	and ecx, 1023
	movsx ecx, word ptr [r14 + 2*rcx + 48]
	test ecx, ecx
	js .L12024c
	mov rdx, qword ptr [r14 + 8]
	movsxd rsi, ecx
	movzx edx, byte ptr [rdx + rsi]
	shrx eax, eax, edx
	mov dword ptr [rbx + 1844], eax
	mov eax, dword ptr [rbx + 1848]
	sub eax, edx
	xor edx, edx
	test eax, eax
	cmovg edx, eax
	mov eax, 4294967295
	cmovns eax, ecx
	mov dword ptr [rbx + 1848], edx
	cmp byte ptr [r14 + 27], 0
	jne .L12025e
	jmp .L120267
.L120245:
	mov eax, 4294967295
	jmp .L120274
.L12024c:
	mov rdi, rbx
	mov rsi, r14
	call codebook_decode_scalar_raw
	cmp byte ptr [r14 + 27], 0
	je .L120267
.L12025e:
	cmp eax, dword ptr [r14 + 2112]
	jge .L12028e
.L120267:
	test eax, eax
	jns .L12027e
	cmp byte ptr [rbx + 1828], 0
	je .L120283
.L120274:
	mov dword ptr [rbx + 180], 21
.L12027e:
	pop rbx
	pop r14
	pop rbp
	ret
.L120283:
	cmp dword ptr [rbx + 1836], 0
	jne .L12027e
	jmp .L120274
.L12028e:
	lea rdi, [rip + aCodebookDecode_1]
	lea rsi, [rip + aToolsAirplayRx_1]
	lea rcx, [rip + aZCSortedEntrie]
	mov edx, 1839
	.byte 0x67,0xe8,0x42,0x32,0xf5,0xff
	ud2
	.size codebook_decode_start, . - codebook_decode_start
.endif

// First butterfly pass of the inverse MDCT.
.ifndef FROM_C_imdct_step3_iter0_loop
	.section .text.imdct_step3_iter0_loop,"ax",@progbits
	.globl imdct_step3_iter0_loop
	.type imdct_step3_iter0_loop,@function
imdct_step3_iter0_loop:
	push rbp
	mov rbp, rsp
	test dil, 3
	jne .L120437
	sar edi, 2
	test edi, edi
	jle .L120435
	movsxd rax, edx
	movsxd rcx, ecx
	inc edi
	lea rax, [rsi + 4*rax]
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1202e0:
	vmovss xmm1, dword ptr [rax]
	vmovss xmm2, dword ptr [rax + 4*rcx]
	vmovss xmm0, dword ptr [rax - 4]
	dec edi
	vsubss xmm4, xmm0, dword ptr [rax + 4*rcx - 4]
	vsubss xmm3, xmm1, xmm2
	vaddss xmm1, xmm1, xmm2
	vmovss dword ptr [rax], xmm1
	vaddss xmm0, xmm0, dword ptr [rax + 4*rcx - 4]
	vmovss dword ptr [rax - 4], xmm0
	vmulss xmm0, xmm4, dword ptr [r8 + 4]
	vfmsub231ss xmm0, xmm3, dword ptr [r8]
	vmovss dword ptr [rax + 4*rcx], xmm0
	vmulss xmm0, xmm3, dword ptr [r8 + 4]
	vfmadd231ss xmm0, xmm4, dword ptr [r8]
	vmovss dword ptr [rax + 4*rcx - 4], xmm0
	vmovss xmm1, dword ptr [rax - 8]
	vmovss xmm2, dword ptr [rax + 4*rcx - 8]
	vmovss xmm0, dword ptr [rax - 12]
	vsubss xmm4, xmm0, dword ptr [rax + 4*rcx - 12]
	vsubss xmm3, xmm1, xmm2
	vaddss xmm1, xmm1, xmm2
	vmovss dword ptr [rax - 8], xmm1
	vaddss xmm0, xmm0, dword ptr [rax + 4*rcx - 12]
	vmovss dword ptr [rax - 12], xmm0
	vmulss xmm0, xmm4, dword ptr [r8 + 36]
	vfmsub231ss xmm0, xmm3, dword ptr [r8 + 32]
	vmovss dword ptr [rax + 4*rcx - 8], xmm0
	vmulss xmm0, xmm3, dword ptr [r8 + 36]
	vfmadd231ss xmm0, xmm4, dword ptr [r8 + 32]
	vmovss dword ptr [rax + 4*rcx - 12], xmm0
	vmovss xmm1, dword ptr [rax - 16]
	vmovss xmm2, dword ptr [rax + 4*rcx - 16]
	vmovss xmm0, dword ptr [rax - 20]
	vsubss xmm4, xmm0, dword ptr [rax + 4*rcx - 20]
	vsubss xmm3, xmm1, xmm2
	vaddss xmm1, xmm1, xmm2
	vmovss dword ptr [rax - 16], xmm1
	vaddss xmm0, xmm0, dword ptr [rax + 4*rcx - 20]
	vmovss dword ptr [rax - 20], xmm0
	vmulss xmm0, xmm4, dword ptr [r8 + 68]
	vfmsub231ss xmm0, xmm3, dword ptr [r8 + 64]
	vmovss dword ptr [rax + 4*rcx - 16], xmm0
	vmulss xmm0, xmm3, dword ptr [r8 + 68]
	vfmadd231ss xmm0, xmm4, dword ptr [r8 + 64]
	vmovss dword ptr [rax + 4*rcx - 20], xmm0
	vmovss xmm1, dword ptr [rax - 24]
	vmovss xmm2, dword ptr [rax + 4*rcx - 24]
	vmovss xmm0, dword ptr [rax - 28]
	vsubss xmm4, xmm0, dword ptr [rax + 4*rcx - 28]
	vsubss xmm3, xmm1, xmm2
	vaddss xmm1, xmm1, xmm2
	vmovss dword ptr [rax - 24], xmm1
	vaddss xmm0, xmm0, dword ptr [rax + 4*rcx - 28]
	vmovss dword ptr [rax - 28], xmm0
	vmulss xmm0, xmm4, dword ptr [r8 + 100]
	vfmsub231ss xmm0, xmm3, dword ptr [r8 + 96]
	vmovss dword ptr [rax + 4*rcx - 24], xmm0
	vmulss xmm0, xmm3, dword ptr [r8 + 100]
	vfmadd231ss xmm0, xmm4, dword ptr [r8 + 96]
	sub r8, -128
	vmovss dword ptr [rax + 4*rcx - 28], xmm0
	add rax, -32
	cmp edi, 1
	ja .L1202e0
.L120435:
	pop rbp
	ret
.L120437:
	lea rdi, [rip + aImdctStep3Iter]
	lea rsi, [rip + aToolsAirplayRx_1]
	lea rcx, [rip + aN30]
	mov edx, 2440
	.byte 0x67,0xe8,0x99,0x30,0xf5,0xff
	ud2
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size imdct_step3_iter0_loop, . - imdct_step3_iter0_loop
.endif

// Inner butterfly pass of the inverse MDCT.
.ifndef FROM_C_imdct_step3_inner_r_loop
	.section .text.imdct_step3_inner_r_loop,"ax",@progbits
	.globl imdct_step3_inner_r_loop
	.type imdct_step3_inner_r_loop,@function
imdct_step3_inner_r_loop:
	sar edi, 2
	test edi, edi
	jle .L1205f2
	movsxd rax, edx
	movsxd rdx, r9d
	movsxd rcx, ecx
	inc edi
	shl rdx, 2
	lea rax, [rsi + 4*rax]
	lea rsi, [rdx + rdx]
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L120490:
	vmovss xmm1, dword ptr [rax]
	vmovss xmm2, dword ptr [rax + 4*rcx]
	vmovss xmm0, dword ptr [rax - 4]
	lea r9, [r8 + rdx]
	dec edi
	vsubss xmm4, xmm0, dword ptr [rax + 4*rcx - 4]
	vsubss xmm3, xmm1, xmm2
	vaddss xmm1, xmm1, xmm2
	vmovss dword ptr [rax], xmm1
	vaddss xmm0, xmm0, dword ptr [rax + 4*rcx - 4]
	vmovss dword ptr [rax - 4], xmm0
	vmulss xmm0, xmm4, dword ptr [r8 + 4]
	vfmsub231ss xmm0, xmm3, dword ptr [r8]
	vmovss dword ptr [rax + 4*rcx], xmm0
	vmulss xmm0, xmm3, dword ptr [r8 + 4]
	vfmadd231ss xmm0, xmm4, dword ptr [r8]
	vmovss dword ptr [rax + 4*rcx - 4], xmm0
	vmovss xmm1, dword ptr [rax - 8]
	vmovss xmm2, dword ptr [rax + 4*rcx - 8]
	vmovss xmm0, dword ptr [rax - 12]
	vsubss xmm4, xmm0, dword ptr [rax + 4*rcx - 12]
	vsubss xmm3, xmm1, xmm2
	vaddss xmm1, xmm1, xmm2
	vmovss dword ptr [rax - 8], xmm1
	vaddss xmm0, xmm0, dword ptr [rax + 4*rcx - 12]
	vmovss dword ptr [rax - 12], xmm0
	vmulss xmm0, xmm4, dword ptr [r8 + rdx + 4]
	vfmsub231ss xmm0, xmm3, dword ptr [r8 + rdx]
	vmovss dword ptr [rax + 4*rcx - 8], xmm0
	vmulss xmm0, xmm3, dword ptr [r8 + rdx + 4]
	vfmadd231ss xmm0, xmm4, dword ptr [r8 + rdx]
	lea r8, [r9 + rdx]
	vmovss dword ptr [rax + 4*rcx - 12], xmm0
	vmovss xmm1, dword ptr [rax - 16]
	vmovss xmm2, dword ptr [rax + 4*rcx - 16]
	vmovss xmm0, dword ptr [rax - 20]
	vsubss xmm4, xmm0, dword ptr [rax + 4*rcx - 20]
	vsubss xmm3, xmm1, xmm2
	vaddss xmm1, xmm1, xmm2
	vmovss dword ptr [rax - 16], xmm1
	vaddss xmm0, xmm0, dword ptr [rax + 4*rcx - 20]
	vmovss dword ptr [rax - 20], xmm0
	vmulss xmm0, xmm4, dword ptr [rdx + r9 + 4]
	vfmsub231ss xmm0, xmm3, dword ptr [rdx + r9]
	vmovss dword ptr [rax + 4*rcx - 16], xmm0
	vmulss xmm0, xmm3, dword ptr [rdx + r9 + 4]
	vfmadd231ss xmm0, xmm4, dword ptr [rdx + r9]
	vmovss dword ptr [rax + 4*rcx - 20], xmm0
	vmovss xmm1, dword ptr [rax - 24]
	vmovss xmm2, dword ptr [rax + 4*rcx - 24]
	vmovss xmm0, dword ptr [rax - 28]
	vsubss xmm4, xmm0, dword ptr [rax + 4*rcx - 28]
	vsubss xmm3, xmm1, xmm2
	vaddss xmm1, xmm1, xmm2
	vmovss dword ptr [rax - 24], xmm1
	vaddss xmm0, xmm0, dword ptr [rax + 4*rcx - 28]
	vmovss dword ptr [rax - 28], xmm0
	vmulss xmm0, xmm4, dword ptr [rdx + r8 + 4]
	vfmsub231ss xmm0, xmm3, dword ptr [rdx + r8]
	vmovss dword ptr [rax + 4*rcx - 24], xmm0
	vmulss xmm0, xmm3, dword ptr [rdx + r8 + 4]
	vfmadd231ss xmm0, xmm4, dword ptr [rdx + r8]
	add r8, rsi
	vmovss dword ptr [rax + 4*rcx - 28], xmm0
	add rax, -32
	cmp edi, 1
	ja .L120490
.L1205f2:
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
	.size imdct_step3_inner_r_loop, . - imdct_step3_inner_r_loop
.endif

// Reads 32 bits from the packet byte by byte.
.ifndef FROM_C_get32_packet
	.section .text.get32_packet,"ax",@progbits
	.globl get32_packet
	.type get32_packet,@function
get32_packet:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov rbx, rdi
	call get8_packet_raw
	mov rdi, rbx
	mov r14d, eax
	mov dword ptr [rbx + 1848], 0
	call get8_packet_raw
	mov r15d, eax
	mov rdi, rbx
	mov dword ptr [rbx + 1848], 0
	shl r15d, 8
	or r15d, r14d
	call get8_packet_raw
	mov r14d, eax
	mov rdi, rbx
	mov dword ptr [rbx + 1848], 0
	shl r14d, 16
	call get8_packet_raw
	shl eax, 24
	mov dword ptr [rbx + 1848], 0
	or eax, r14d
	or eax, r15d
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
	.size get32_packet, . - get32_packet
.endif

// Allocates setup memory from the buffer or by malloc.
.ifndef FROM_C_setup_malloc
	.section .text.setup_malloc,"ax",@progbits
	.globl setup_malloc
	.type setup_malloc,@function
setup_malloc:
	lea eax, [rsi - 2147483641]
	cmp eax, 2147483656
	jae .L120690
	xor eax, eax
	ret
.L120690:
	add esi, 7
	and esi, 2147483640
	add dword ptr [rdi + 8], esi
	mov rax, qword ptr [rdi + 152]
	test rax, rax
	je .L1206c7
	mov edx, dword ptr [rdi + 172]
	mov ecx, dword ptr [rdi + 168]
	sub edx, esi
	setl r8b
	cmp edx, ecx
	setl dl
	or dl, r8b
	je .L1206cf
	xor eax, eax
	ret
.L1206c7:
	mov edi, esi
	jmp qword ptr [rip + malloc_ptr]
.L1206cf:
	movsxd rdx, ecx
	add esi, ecx
	add rax, rdx
	mov dword ptr [rdi + 168], esi
	ret
	int3
	int3
	.size setup_malloc, . - setup_malloc
.endif

// Builds the Ogg CRC table.
.ifndef FROM_C_crc32_init
	.section .text.crc32_init,"ax",@progbits
	.globl crc32_init
	.type crc32_init,@function
crc32_init:
	vmovdqa ymm0, ymmword ptr [rip + block_ae9080]
	vpbroadcastd ymm1, dword ptr [rip + vorbis_int_aee178]
	vpbroadcastd ymm2, dword ptr [rip + vorbis_int_aee06c]
	xor eax, eax
	lea rcx, [rip + vorbis_crc_table]
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L120710:
	vpslld ymm4, ymm0, 24
	vpslld ymm3, ymm0, 25
	vpaddd ymm0, ymm0, ymm2
	vpsrad ymm4, ymm4, 31
	vpand ymm4, ymm4, ymm1
	vpxor ymm4, ymm4, ymm3
	vpsrad ymm3, ymm3, 31
	vpaddd ymm4, ymm4, ymm4
	vpand ymm3, ymm3, ymm1
	vpxor ymm3, ymm3, ymm4
	vpsrad ymm4, ymm4, 31
	vpaddd ymm3, ymm3, ymm3
	vpand ymm4, ymm4, ymm1
	vpxor ymm4, ymm4, ymm3
	vpsrad ymm3, ymm3, 31
	vpaddd ymm4, ymm4, ymm4
	vpand ymm3, ymm3, ymm1
	vpxor ymm3, ymm3, ymm4
	vpsrad ymm4, ymm4, 31
	vpaddd ymm3, ymm3, ymm3
	vpand ymm4, ymm4, ymm1
	vpxor ymm4, ymm4, ymm3
	vpsrad ymm3, ymm3, 31
	vpaddd ymm4, ymm4, ymm4
	vpand ymm3, ymm3, ymm1
	vpxor ymm3, ymm3, ymm4
	vpsrad ymm4, ymm4, 31
	vpaddd ymm3, ymm3, ymm3
	vpand ymm4, ymm4, ymm1
	vpxor ymm4, ymm4, ymm3
	vpsrad ymm3, ymm3, 31
	vpaddd ymm4, ymm4, ymm4
	vpand ymm3, ymm3, ymm1
	vpxor ymm3, ymm3, ymm4
	vmovdqu ymmword ptr [rax + rcx], ymm3
	add rax, 32
	cmp rax, 1024
	jne .L120710
	vzeroupper
	ret
	int3
	int3
	int3
	int3
	int3
	.size crc32_init, . - crc32_init
.endif

// Assigns Huffman codewords from code lengths.
.ifndef FROM_C_compute_codewords
	.section .text.compute_codewords,"ax",@progbits
	.globl compute_codewords
	.type compute_codewords,@function
compute_codewords:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 128
	vpxor xmm0, xmm0, xmm0
	vmovdqu ymmword ptr [rbp - 64], ymm0
	vmovdqu ymmword ptr [rbp - 96], ymm0
	vmovdqu ymmword ptr [rbp - 128], ymm0
	vmovdqu ymmword ptr [rbp - 160], ymm0
	test edx, edx
	jle .L120811
	mov eax, edx
	xor r8d, r8d
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L120800:
	cmp byte ptr [rsi + r8], -1
	jne .L120814
	inc r8
	cmp rax, r8
	jne .L120800
	jmp .L120819
.L120811:
	xor r8d, r8d
.L120814:
	cmp r8d, edx
	jne .L120850
.L120819:
	cmp dword ptr [rdi + 2112], 0
	mov eax, 1
	je .L120b4d
	lea rdi, [rip + aComputeCodewor]
	lea rsi, [rip + aToolsAirplayRx_1]
	lea rcx, [rip + aCSortedEntries]
	mov edx, 1107
	vzeroupper
	.byte 0x67,0xe8,0xa2,0x2c,0xf5,0xff
	ud2
.L120850:
	mov eax, r8d
	movzx r9d, byte ptr [rsi + rax]
	cmp r9b, 32
	jae .L120b91
	cmp byte ptr [rdi + 27], 0
	mov r10, qword ptr [rdi + 40]
	je .L12087f
	mov dword ptr [r10], 0
	mov r10, qword ptr [rdi + 8]
	mov byte ptr [r10], r9b
	mov dword ptr [rcx], r8d
	jmp .L120887
.L12087f:
	mov dword ptr [r10 + 4*rax], 0
.L120887:
	movzx eax, byte ptr [rsi + rax]
	test rax, rax
	je .L120a08
	mov r11d, 1
	cmp al, 4
	jb .L1209d4
	cmp al, 32
	jae .L1208b4
	mov r10d, 1
	xor r9d, r9d
	jmp .L12096d
.L1208b4:
	vmovdqa ymm0, ymmword ptr [rip + vorbis_block_aeb500]
	vpbroadcastd ymm1, dword ptr [rip + int_aedf68]
	vpbroadcastd ymm2, dword ptr [rip + int_aee018]
	vpbroadcastd ymm3, dword ptr [rip + int_aedddc]
	vpbroadcastd ymm4, dword ptr [rip + vorbis_int_aee06c]
	vpbroadcastd ymm5, dword ptr [rip + int_aedf08]
	mov r9d, eax
	mov r11d, eax
	xor ebx, ebx
	shr r11d, 5
	and r9d, -32
	lea r10, [r9 + 1]
	shl r11d, 7
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L120910:
	vpsubd ymm6, ymm1, ymm0
	vpsubd ymm7, ymm2, ymm0
	vpsubd ymm8, ymm3, ymm0
	vpsubd ymm9, ymm4, ymm0
	vpaddd ymm0, ymm0, ymm1
	vpsllvd ymm6, ymm5, ymm6
	vpsllvd ymm7, ymm5, ymm7
	vpsllvd ymm8, ymm5, ymm8
	vpsllvd ymm9, ymm5, ymm9
	vmovdqu ymmword ptr [rbp + rbx - 156], ymm6
	vmovdqu ymmword ptr [rbp + rbx - 124], ymm7
	vmovdqu ymmword ptr [rbp + rbx - 92], ymm8
	vmovdqu ymmword ptr [rbp + rbx - 60], ymm9
	sub rbx, -128
	cmp r11, rbx
	jne .L120910
	cmp r9d, eax
	je .L120a08
	test al, 28
	je .L120b60
.L12096d:
	vmovd xmm0, r10d
	vpbroadcastd xmm1, dword ptr [rip + int_aedf68]
	vpbroadcastd xmm2, dword ptr [rip + int_aedf08]
	vpbroadcastd xmm3, dword ptr [rip + int_aedb00]
	mov ebx, eax
	and ebx, -4
	lea r11, [rbx + 1]
	vpbroadcastd xmm0, xmm0
	vpaddd xmm0, xmm0, xmmword ptr [rip + block_ab6780]
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1209b0:
	vpsubd xmm4, xmm1, xmm0
	vpaddd xmm0, xmm0, xmm3
	vpsllvd xmm4, xmm2, xmm4
	vmovdqu xmmword ptr [rbp + 4*r9 - 156], xmm4
	add r9, 4
	cmp rbx, r9
	jne .L1209b0
	cmp ebx, eax
	je .L120a08
.L1209d4:
	mov r9d, 32
	inc rax
	mov r10d, 1
	sub r9d, r11d
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1209f0:
	shlx ebx, r10d, r9d
	dec r9d
	mov dword ptr [rbp + 4*r11 - 160], ebx
	inc r11
	cmp rax, r11
	jne .L1209f0
.L120a08:
	inc r8d
	mov eax, 1
	cmp r8d, edx
	jge .L120b4d
	mov r8d, r8d
	mov r9d, 1
	mov r10d, 1
	jmp .L120a41
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L120a30:
	inc r8
	mov eax, 1
	cmp edx, r8d
	jle .L120b4d
.L120a41:
	movzx r14d, byte ptr [rsi + r8]
	cmp r14d, 255
	je .L120a30
	cmp r14b, 31
	ja .L120bb6
	xor eax, eax
	mov r11d, r14d
	test r14b, r14b
	je .L120b4d
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L120a70:
	mov r11d, r11d
	mov ebx, dword ptr [rbp + 4*r11 - 160]
	test ebx, ebx
	jne .L120a89
	dec r11d
	jne .L120a70
	jmp .L120b4d
.L120a89:
	mov eax, ebx
	mov dword ptr [rbp + 4*r11 - 160], 0
	bswap eax
	mov r15d, eax
	shr eax, 4
	and r15d, 252645135
	and eax, 252645135
	shl r15d, 4
	or eax, r15d
	mov r15d, eax
	shr eax, 2
	and r15d, 858993459
	and eax, 858993459
	lea eax, [rax + 4*r15]
	mov r15d, eax
	shr eax
	and r15d, 1431655765
	and eax, 1431655765
	cmp byte ptr [rdi + 27], 0
	lea eax, [rax + 2*r15]
	mov r15, qword ptr [rdi + 40]
	je .L120afc
	movsxd r12, r10d
	mov dword ptr [r15 + 4*r12], eax
	mov rax, qword ptr [rdi + 8]
	mov byte ptr [rax + r12], r14b
	mov dword ptr [rcx + 4*r12], r8d
	jmp .L120b00
.L120afc:
	mov dword ptr [r15 + 4*r8], eax
.L120b00:
	movzx r14d, byte ptr [rsi + r8]
	inc r10d
	cmp r11d, r14d
	jge .L120a30
	mov eax, 32
	sub eax, r14d
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L120b20:
	mov r14d, r14d
	cmp dword ptr [rbp + 4*r14 - 160], 0
	jne .L120b6c
	shlx r15d, r9d, eax
	inc eax
	add r15d, ebx
	mov dword ptr [rbp + 4*r14 - 160], r15d
	dec r14d
	cmp r14d, r11d
	jg .L120b20
	jmp .L120a30
.L120b4d:
	add rsp, 128
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
.L120b60:
	or r9, 1
	mov r11, r9
	jmp .L1209d4
.L120b6c:
	lea rdi, [rip + aComputeCodewor]
	lea rsi, [rip + aToolsAirplayRx_1]
	lea rcx, [rip + aAvailableY0]
	mov edx, 1137
	vzeroupper
	.byte 0x67,0xe8,0x61,0x29,0xf5,0xff
	ud2
.L120b91:
	lea rdi, [rip + aComputeCodewor]
	lea rsi, [rip + aToolsAirplayRx_1]
	lea rcx, [rip + aLenK32]
	mov edx, 1108
	vzeroupper
	.byte 0x67,0xe8,0x3c,0x29,0xf5,0xff
	ud2
.L120bb6:
	lea rdi, [rip + aComputeCodewor]
	lea rsi, [rip + aToolsAirplayRx_1]
	lea rcx, [rip + aZ32]
	mov edx, 1122
	vzeroupper
	.byte 0x67,0xe8,0x17,0x29,0xf5,0xff
	ud2
	int3
	int3
	int3
	int3
	int3
	.size compute_codewords, . - compute_codewords
.endif

// Builds the sorted codeword table for slow decoding.
.ifndef FROM_C_compute_sorted_huffman
	.section .text.compute_sorted_huffman,"ax",@progbits
	.globl compute_sorted_huffman
	.type compute_sorted_huffman,@function
compute_sorted_huffman:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	cmp byte ptr [rdi + 27], 0
	mov rbx, rdx
	mov r14, rsi
	mov r15, rdi
	je .L120c76
	mov eax, dword ptr [r15 + 2112]
	test eax, eax
	jle .L120d12
	mov rcx, qword ptr [r15 + 40]
	mov rdx, qword ptr [r15 + 2096]
	xor esi, esi
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L120c20:
	movbe eax, dword ptr [rcx + 4*rsi]
	mov edi, eax
	shr eax, 4
	and edi, 252645135
	and eax, 252645135
	shl edi, 4
	or eax, edi
	mov edi, eax
	shr eax, 2
	and edi, 858993459
	and eax, 858993459
	lea eax, [rax + 4*rdi]
	mov edi, eax
	shr eax
	and edi, 1431655765
	and eax, 1431655765
	lea eax, [rax + 2*rdi]
	mov dword ptr [rdx + 4*rsi], eax
	inc rsi
	movsxd rax, dword ptr [r15 + 2112]
	cmp rsi, rax
	jl .L120c20
	jmp .L120d12
.L120c76:
	mov edx, dword ptr [r15 + 4]
	xor eax, eax
	test edx, edx
	jle .L120d05
	xor ecx, ecx
	jmp .L120c9b
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L120c90:
	inc rcx
	movsxd rsi, edx
	cmp rcx, rsi
	jge .L120d05
.L120c9b:
	movzx esi, byte ptr [r14 + rcx]
	inc sil
	cmp sil, 12
	jb .L120c90
	mov rdx, qword ptr [r15 + 40]
	movbe edx, dword ptr [rdx + 4*rcx]
	mov r8, qword ptr [r15 + 2096]
	movsxd rdi, eax
	inc eax
	mov esi, edx
	shr edx, 4
	and esi, 252645135
	and edx, 252645135
	shl esi, 4
	or edx, esi
	mov esi, edx
	shr edx, 2
	and esi, 858993459
	and edx, 858993459
	lea edx, [rdx + 4*rsi]
	mov esi, edx
	shr edx
	and esi, 1431655765
	and edx, 1431655765
	lea edx, [rdx + 2*rsi]
	mov dword ptr [r8 + 4*rdi], edx
	mov edx, dword ptr [r15 + 4]
	jmp .L120c90
.L120d05:
	cmp eax, dword ptr [r15 + 2112]
	jne .L120ed9
.L120d12:
	mov rdi, qword ptr [r15 + 2096]
	movsxd rsi, eax
	lea rcx, [rip + uint32_compare]
	mov edx, 4
	lea r12, [r15 + 2112]
	call qword ptr [rip + qsort_ptr]
	mov rax, qword ptr [r15 + 2096]
	movsxd rcx, dword ptr [r15 + 2112]
	mov dword ptr [rax + 4*rcx], 4294967295
	lea rax, [r15 + 4]
	cmp byte ptr [r15 + 27], 0
	cmove r12, rax
	movsxd rax, dword ptr [r12]
	test rax, rax
	jle .L120e8c
	xor ecx, ecx
	jmp .L120d87
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L120d70:
	mov rdx, qword ptr [r15 + 2104]
	mov dword ptr [rdx + 4*r9], ecx
.L120d7b:
	inc rcx
	cmp rcx, rax
	je .L120e8c
.L120d87:
	movzx edx, byte ptr [r15 + 27]
	test dl, dl
	je .L120db0
	mov esi, dword ptr [rbx + 4*rcx]
	movzx esi, byte ptr [r14 + rsi]
	cmp sil, -1
	jne .L120dbe
	jmp .L120eb7
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L120db0:
	movzx esi, byte ptr [r14 + rcx]
	lea edi, [rsi + 1]
	cmp dil, 12
	jb .L120d7b
.L120dbe:
	mov rdi, qword ptr [r15 + 40]
	movbe edi, dword ptr [rdi + 4*rcx]
	mov r10d, dword ptr [r15 + 2112]
	xor r9d, r9d
	mov r8d, edi
	shr edi, 4
	and r8d, 252645135
	and edi, 252645135
	shl r8d, 4
	or edi, r8d
	mov r8d, edi
	shr edi, 2
	and r8d, 858993459
	and edi, 858993459
	lea edi, [rdi + 4*r8]
	mov r8d, edi
	shr edi
	and r8d, 1431655765
	and edi, 1431655765
	lea edi, [rdi + 2*r8]
	mov r8, qword ptr [r15 + 2096]
	cmp r10d, 2
	jge .L120e39
	jmp .L120e63
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L120e30:
	mov r10d, r11d
	cmp r11d, 1
	jle .L120e60
.L120e39:
	mov r11d, r10d
	shr r11d
	lea r12d, [r11 + r9]
	cmp dword ptr [r8 + 4*r12], edi
	ja .L120e30
	sub r10d, r11d
	mov r9d, r12d
	mov r11d, r10d
	jmp .L120e30
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L120e60:
	mov r9d, r9d
.L120e63:
	cmp dword ptr [r8 + 4*r9], edi
	jne .L120e95
	test dl, dl
	je .L120d70
	mov edx, dword ptr [rbx + 4*rcx]
	mov rdi, qword ptr [r15 + 2104]
	mov dword ptr [rdi + 4*r9], edx
	mov rdx, qword ptr [r15 + 8]
	mov byte ptr [rdx + r9], sil
	jmp .L120d7b
.L120e8c:
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
.L120e95:
	lea rdi, [rip + aComputeSortedH]
	lea rsi, [rip + aToolsAirplayRx_1]
	lea rcx, [rip + aCSortedCodewor]
	mov edx, 1234
	.byte 0x67,0xe8,0x3b,0x26,0xf5,0xff
	ud2
.L120eb7:
	lea rdi, [rip + aIncludeInSort]
	lea rsi, [rip + aToolsAirplayRx_1]
	lea rcx, [rip + aLenNoCode]
	mov edx, 1184
	.byte 0x67,0xe8,0x19,0x26,0xf5,0xff
	ud2
.L120ed9:
	lea rdi, [rip + aComputeSortedH]
	lea rsi, [rip + aToolsAirplayRx_1]
	lea rcx, [rip + aKCSortedEntrie]
	mov edx, 1204
	.byte 0x67,0xe8,0xf7,0x25,0xf5,0xff
	ud2
	int3
	int3
	int3
	int3
	int3
	.size compute_sorted_huffman, . - compute_sorted_huffman
.endif

// Builds the fast Huffman lookup table.
.ifndef FROM_C_compute_accelerated_huffman
	.section .text.compute_accelerated_huffman,"ax",@progbits
	.globl compute_accelerated_huffman
	.type compute_accelerated_huffman,@function
compute_accelerated_huffman:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	lea r14, [rdi + 48]
	mov rbx, rdi
	mov edx, 2048
	mov esi, 255
	mov rdi, r14
	call qword ptr [rip + memset_ptr]
	movzx eax, byte ptr [rbx + 27]
	lea rcx, [rbx + 2112]
	lea rdx, [rbx + 4]
	test al, al
	cmovne rdx, rcx
	mov edx, dword ptr [rdx]
	test edx, edx
	jle .L121016
	cmp edx, 32767
	mov ecx, 32767
	mov edi, 1
	cmovb ecx, edx
	mov rdx, qword ptr [rbx + 8]
	xor esi, esi
	jmp .L120f6c
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L120f60:
	inc rsi
	cmp rsi, rcx
	je .L121016
.L120f6c:
	cmp byte ptr [rdx + rsi], 10
	ja .L120f60
	test al, al
	je .L120fdb
	mov r8, qword ptr [rbx + 2096]
	movbe r8d, dword ptr [r8 + 4*rsi]
	mov r9d, r8d
	shr r8d, 4
	and r9d, 252645135
	and r8d, 252645135
	shl r9d, 4
	or r8d, r9d
	mov r9d, r8d
	shr r8d, 2
	and r9d, 858993459
	and r8d, 858993459
	lea r8d, [r8 + 4*r9]
	mov r9d, r8d
	shr r8d
	and r9d, 1431655765
	and r8d, 1431655765
	lea r8d, [r8 + 2*r9]
	cmp r8d, 1023
	jbe .L120ff0
	jmp .L120f60
.L120fdb:
	mov r8, qword ptr [rbx + 40]
	mov r8d, dword ptr [r8 + 4*rsi]
	cmp r8d, 1023
	ja .L120f60
.L120ff0:
	mov r9d, r8d
	mov r8d, r8d
	mov word ptr [r14 + 2*r8], si
	movzx r8d, byte ptr [rdx + rsi]
	shlx r8d, edi, r8d
	add r8d, r9d
	cmp r8d, 1024
	jb .L120ff0
	jmp .L120f60
.L121016:
	pop rbx
	pop r14
	pop rbp
	ret
	int3
	int3
	int3
	int3
	int3
	.size compute_accelerated_huffman, . - compute_accelerated_huffman
.endif

// Converts a packed Vorbis float.
.ifndef FROM_C_float32_unpack
	.section .text.float32_unpack,"ax",@progbits
	.globl float32_unpack
	.type float32_unpack,@function
float32_unpack:
	mov eax, edi
	and eax, 2097151
	vcvtsi2sd xmm0, xmm15, eax
	test edi, edi
	jns .L121037
	vorpd xmm0, xmm0, xmmword ptr [rip + block_ab8b60]
.L121037:
	push rbp
	mov rbp, rsp
	vcvtsd2ss xmm0, xmm0, xmm0
	mov eax, 2581
	bextr edi, edi, eax
	add edi, 4294966508
	vcvtss2sd xmm0, xmm0, xmm0
	call qword ptr [rip + ldexp_ptr]
	vcvtsd2ss xmm0, xmm0, xmm0
	pop rbp
	ret
	int3
	.size float32_unpack, . - float32_unpack
.endif

// Finds the largest integer whose power fits the entry count.
.ifndef FROM_C_lookup1_values
	.section .text.lookup1_values,"ax",@progbits
	.globl lookup1_values
	.type lookup1_values,@function
lookup1_values:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 32
	vcvtsi2sd xmm0, xmm15, edi
	mov ebx, esi
	vmovsd qword ptr [rbp - 32], xmm0
	call qword ptr [rip + log_ptr]
	vcvtsi2sd xmm1, xmm15, ebx
	vdivsd xmm0, xmm0, xmm1
	vmovsd qword ptr [rbp - 24], xmm1
	call qword ptr [rip + exp_ptr]
	vroundsd xmm0, xmm0, xmm0, 9
	vmovsd xmm1, qword ptr [rbp - 24]
	mov r14, qword ptr [rip + pow_ptr]
	vcvttsd2si ebx, xmm0
	vaddsd xmm0, xmm0, qword ptr [rip + long_aee840]
	call r14
	vmovsd xmm1, qword ptr [rbp - 32]
	vroundsd xmm0, xmm0, xmm0, 9
	vucomisd xmm1, xmm0
	vmovsd xmm1, qword ptr [rbp - 24]
	sbb ebx, -1
	vcvtsi2sd xmm0, xmm15, ebx
	vmovsd qword ptr [rbp - 40], xmm0
	vaddsd xmm0, xmm0, qword ptr [rip + long_aee840]
	call r14
	vmovsd xmm1, qword ptr [rbp - 32]
	mov eax, 4294967295
	vucomisd xmm1, xmm0
	jae .L121110
	vmovsd xmm0, qword ptr [rbp - 40]
	vmovsd xmm1, qword ptr [rbp - 24]
	call qword ptr [rip + pow_ptr]
	vroundsd xmm0, xmm0, xmm0, 9
	vucomisd xmm0, qword ptr [rbp - 32]
	mov eax, 4294967295
	cmova ebx, eax
	mov eax, ebx
.L121110:
	add rsp, 32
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
	.size lookup1_values, . - lookup1_values
.endif

// Compares two 16 bit values for sorting.
.ifndef FROM_C_point_compare
	.section .text.point_compare,"ax",@progbits
	.globl point_compare
	.type point_compare,@function
point_compare:
	movzx eax, word ptr [rdi]
	cmp ax, word ptr [rsi]
	seta al
	sbb al, 0
	movsx eax, al
	ret
	int3
	.size point_compare, . - point_compare
.endif

// Builds twiddle, window and bit reverse tables for a block size.
.ifndef FROM_C_init_blocksize
	.section .text.init_blocksize,"ax",@progbits
	.globl init_blocksize
	.type init_blocksize,@function
init_blocksize:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	and rsp, -32
	sub rsp, 928
	mov ebx, edx
	mov r14d, edx
	lea eax, [rbx + rbx]
	and r14d, -4
	and eax, -4
	lea ecx, [rax - 2147483641]
	mov qword ptr [rsp + 392], rax
	mov dword ptr [rsp + 284], ecx
	cmp ecx, 2147483656
	jae .L12118d
	mov esi, esi
	xor r12d, r12d
	xor r13d, r13d
	mov qword ptr [rdi + 8*rsi + 1472], 0
	jmp .L121271
.L12118d:
	mov r12d, dword ptr [rdi + 8]
	mov r13, qword ptr [rdi + 152]
	lea r15d, [rax + 7]
	mov esi, esi
	and r15d, 2147483640
	add r12d, r15d
	test r13, r13
	je .L1211cc
	mov ecx, dword ptr [rdi + 172]
	mov eax, dword ptr [rdi + 168]
	sub ecx, r15d
	setl dl
	cmp ecx, eax
	setl cl
	or cl, dl
	je .L12121a
	xor ecx, ecx
	jmp .L121229
.L1211cc:
	mov qword ptr [rsp + 120], rbx
	mov ebx, r15d
	mov r13, rdi
	mov qword ptr [rsp + 24], rsi
	mov rdi, rbx
	call qword ptr [rip + malloc_ptr]
	mov rcx, rax
	mov rax, qword ptr [rsp + 24]
	mov rdi, rbx
	mov rbx, qword ptr [rsp + 120]
	add r12d, r15d
	mov qword ptr [r13 + 8*rax + 1472], rcx
	mov dword ptr [r13 + 8], r12d
	mov r12, rcx
	call qword ptr [rip + malloc_ptr]
	mov rsi, qword ptr [rsp + 24]
	mov rdi, r13
	mov r13, rax
	jmp .L121271
.L12121a:
	movsxd rcx, eax
	add eax, r15d
	add rcx, r13
	mov dword ptr [rdi + 168], eax
.L121229:
	add r12d, r15d
	mov qword ptr [rdi + 8*rsi + 1472], rcx
	mov r8, rcx
	mov dword ptr [rdi + 8], r12d
	mov ecx, dword ptr [rdi + 172]
	mov eax, dword ptr [rdi + 168]
	sub ecx, r15d
	setl dl
	cmp ecx, eax
	setl cl
	or cl, dl
	je .L12125e
	xor r13d, r13d
	mov r12, r8
	jmp .L121271
.L12125e:
	add r15d, eax
	movsxd rcx, eax
	mov r12, r8
	add r13, rcx
	mov dword ptr [rdi + 168], r15d
.L121271:
	lea eax, [r14 - 2147483641]
	mov qword ptr [rdi + 8*rsi + 1488], r13
	cmp eax, 2147483656
	jb .L1212bf
	add r14d, 7
	and r14d, 2147483640
	add dword ptr [rdi + 8], r14d
	mov rax, qword ptr [rdi + 152]
	test rax, rax
	je .L1212c3
	mov ecx, dword ptr [rdi + 172]
	mov r8d, dword ptr [rdi + 168]
	sub ecx, r14d
	setl dl
	cmp ecx, r8d
	setl cl
	or cl, dl
	je .L1212da
.L1212bf:
	xor eax, eax
	jmp .L1212ea
.L1212c3:
	mov r15, rdi
	mov edi, r14d
	mov r14, rsi
	call qword ptr [rip + malloc_ptr]
	mov rsi, r14
	mov rdi, r15
	jmp .L1212ea
.L1212da:
	add r14d, r8d
	movsxd rcx, r8d
	add rax, rcx
	mov dword ptr [rdi + 168], r14d
.L1212ea:
	mov qword ptr [rdi + 8*rsi + 1504], rax
	test r12, r12
	je .L1222ff
	test r13, r13
	je .L1222ff
	test rax, rax
	je .L1222ff
	mov ecx, ebx
	mov edx, ebx
	mov qword ptr [rsp + 256], r12
	mov qword ptr [rsp + 344], rax
	mov qword ptr [rsp + 24], rsi
	mov qword ptr [rsp + 112], rdi
	mov qword ptr [rsp + 120], rbx
	sar ecx, 2
	sar edx, 3
	mov dword ptr [rsp + 20], edx
	mov qword ptr [rsp + 216], rcx
	test ecx, ecx
	jle .L121497
	vcvtsi2sd xmm0, xmm15, dword ptr [rsp + 120]
	mov rax, qword ptr [rsp + 216]
	vmovapd xmmword ptr [rsp + 224], xmm0
	cmp eax, 8
	jae .L1214cc
	xor r12d, r12d
.L12136d:
	xor r15d, r15d
	vmovapd xmm1, xmm0
.L121374:
	vbroadcastss xmm0, dword ptr [rip + int_aede0c]
	lea rax, [r13 + 4*r12]
	mov r13, qword ptr [rip + sincos_ptr]
	lea r14d, [r12 + 1]
	xor ebx, ebx
	mov qword ptr [rsp + 32], rax
	mov rax, qword ptr [rsp + 256]
	lea r12, [rax + 4*r12 + 4]
	mov rax, qword ptr [rsp + 216]
	sub eax, r15d
	shl r15d, 2
	mov qword ptr [rsp + 128], rax
	vmovapd xmmword ptr [rsp + 64], xmm0
	nop
.L1213c0:
	vmovsd xmm2, qword ptr [rip + long_aef048]
	vcvtsi2sd xmm0, xmm15, r15d
	lea rdi, [rsp + 568]
	lea rsi, [rsp + 560]
	vmulsd xmm0, xmm0, xmm2
	vdivsd xmm0, xmm0, xmm1
	vzeroupper
	call r13
	vmovsd xmm0, qword ptr [rsp + 568]
	vmovsd xmm1, qword ptr [rsp + 560]
	lea rdi, [rsp + 552]
	lea rsi, [rsp + 544]
	vcvtsd2ss xmm1, xmm1, xmm1
	vcvtsd2ss xmm0, xmm0, xmm0
	vxorps xmm0, xmm0, xmmword ptr [rsp + 64]
	vmovss dword ptr [r12 + 8*rbx - 4], xmm1
	vmovss dword ptr [r12 + 8*rbx], xmm0
	vcvtsi2sd xmm0, xmm15, r14d
	vmulsd xmm0, xmm0, qword ptr [rip + long_aef048]
	vdivsd xmm0, xmm0, qword ptr [rsp + 224]
	vmulsd xmm0, xmm0, qword ptr [rip + long_aee9c0]
	call r13
	vmovsd xmm0, qword ptr [rsp + 544]
	vbroadcastss xmm2, dword ptr [rip + int_aedd28]
	vmovaps xmm1, xmmword ptr [rsp + 224]
	mov rax, qword ptr [rsp + 32]
	add r14d, 2
	add r15d, 4
	vmovhpd xmm0, xmm0, qword ptr [rsp + 552]
	vcvtpd2ps xmm0, xmm0
	vmulps xmm0, xmm0, xmm2
	vmovlps qword ptr [rax + 8*rbx], xmm0
	inc rbx
	cmp dword ptr [rsp + 128], ebx
	jne .L1213c0
.L121497:
	cmp dword ptr [rsp + 20], 0
	jle .L121f5c
	vcvtsi2sd xmm0, xmm15, dword ptr [rsp + 120]
	mov eax, dword ptr [rsp + 20]
	vmovapd xmmword ptr [rsp + 352], xmm0
	cmp eax, 8
	jae .L121b7e
	xor r15d, r15d
	xor ecx, ecx
	vmovapd xmm1, xmm0
	jmp .L121eae
.L1214cc:
	mov rcx, qword ptr [rsp + 256]
	dec eax
	lea r14, [r13 + 4]
	lea rbx, [r13 + 8*rax + 4]
	lea r15, [r13 + 8*rax + 8]
	lea rdi, [rcx + 8*rax + 8]
	lea rdx, [rcx + 8*rax + 4]
	lea rsi, [rcx + 4]
	cmp rcx, rdi
	setb r12b
	cmp rsi, rdx
	setb r11b
	cmp rcx, rbx
	setb al
	cmp r13, rdx
	setb r8b
	cmp rcx, r15
	setb cl
	cmp r14, rdx
	setb r9b
	cmp rsi, rbx
	setb dl
	cmp r13, rdi
	setb r10b
	cmp rsi, r15
	setb sil
	cmp r14, rdi
	setb byte ptr [rsp + 32]
	cmp r13, r15
	setb dil
	cmp r14, rbx
	setb bl
	test r12b, r11b
	jne .L12238e
	and al, r8b
	jne .L12238e
	and cl, r9b
	jne .L12238e
	and dl, r10b
	mov r12d, 0
	jne .L12136d
	and sil, byte ptr [rsp + 32]
	jne .L122337
	vmovaps xmm1, xmmword ptr [rsp + 224]
	and dil, bl
	mov r15d, 0
	jne .L121374
	vbroadcastsd ymm0, xmm1
	vbroadcastss ymm3, dword ptr [rip + int_aede0c]
	vbroadcastss ymm2, dword ptr [rip + vorbis_int_aee06c]
	mov r15d, dword ptr [rsp + 216]
	mov rbx, qword ptr [rip + sincos_ptr]
	xor r14d, r14d
	vmovaps ymmword ptr [rsp + 352], ymm0
	vmovdqa ymm0, ymmword ptr [rip + block_ae9080]
	mov qword ptr [rsp + 384], r15
	and r15d, 2147483640
	lea r12d, [r15 + r15]
	vmovaps ymmword ptr [rsp + 832], ymm3
	vmovapd ymmword ptr [rsp + 864], ymm2
	nop
.L1215f0:
	vmovdqa ymmword ptr [rsp + 128], ymm0
	vbroadcastsd ymm2, qword ptr [rip + long_aef048]
	vmovapd ymm3, ymmword ptr [rsp + 352]
	lea rdi, [rsp + 712]
	lea rsi, [rsp + 704]
	vmovdqa ymm0, ymmword ptr [rsp + 128]
	vpslld ymm0, ymm0, 2
	vcvtdq2pd ymm1, xmm0
	vextracti128 xmm0, ymm0, 1
	vcvtdq2pd ymm0, xmm0
	vmulpd ymm1, ymm1, ymm2
	vmulpd ymm0, ymm0, ymm2
	vdivpd ymm1, ymm1, ymm3
	vdivpd ymm0, ymm0, ymm3
	vmovapd ymmword ptr [rsp + 32], ymm1
	vmovapd ymmword ptr [rsp + 64], ymm0
	vzeroupper
	call rbx
	vmovsd xmm0, qword ptr [rsp + 704]
	lea rdi, [rsp + 728]
	lea rsi, [rsp + 720]
	vmovaps xmmword ptr [rsp + 160], xmm0
	vpermilpd xmm0, xmmword ptr [rsp + 64], 1
	call rbx
	vmovaps xmm0, xmmword ptr [rsp + 160]
	lea rdi, [rsp + 744]
	lea rsi, [rsp + 736]
	vmovhps xmm0, xmm0, qword ptr [rsp + 720]
	vmovaps ymmword ptr [rsp + 160], ymm0
	vmovaps ymm0, ymmword ptr [rsp + 64]
	vextractf128 xmm0, ymm0, 1
	vmovaps xmmword ptr [rsp + 288], xmm0
	vzeroupper
	call rbx
	vmovsd xmm0, qword ptr [rsp + 736]
	lea rdi, [rsp + 760]
	lea rsi, [rsp + 752]
	vmovaps xmmword ptr [rsp + 64], xmm0
	vpermilpd xmm0, xmmword ptr [rsp + 288], 1
	call rbx
	vmovaps xmm0, xmmword ptr [rsp + 64]
	vmovaps ymm1, ymmword ptr [rsp + 160]
	lea rdi, [rsp + 776]
	lea rsi, [rsp + 768]
	vmovhps xmm0, xmm0, qword ptr [rsp + 752]
	vinsertf128 ymm0, ymm1, xmm0, 1
	vmovaps ymmword ptr [rsp + 64], ymm0
	vmovaps ymm0, ymmword ptr [rsp + 32]
	vzeroupper
	call rbx
	vmovsd xmm0, qword ptr [rsp + 768]
	lea rdi, [rsp + 792]
	lea rsi, [rsp + 784]
	vmovaps xmmword ptr [rsp + 160], xmm0
	vpermilpd xmm0, xmmword ptr [rsp + 32], 1
	call rbx
	vmovaps xmm0, xmmword ptr [rsp + 160]
	lea rdi, [rsp + 808]
	lea rsi, [rsp + 800]
	vmovhps xmm0, xmm0, qword ptr [rsp + 784]
	vmovaps ymmword ptr [rsp + 160], ymm0
	vmovaps ymm0, ymmword ptr [rsp + 32]
	vextractf128 xmm0, ymm0, 1
	vmovaps xmmword ptr [rsp + 288], xmm0
	vzeroupper
	call rbx
	vmovsd xmm0, qword ptr [rsp + 800]
	lea rdi, [rsp + 824]
	lea rsi, [rsp + 816]
	vmovaps xmmword ptr [rsp + 32], xmm0
	vpermilpd xmm0, xmmword ptr [rsp + 288], 1
	call rbx
	vmovapd xmm0, xmmword ptr [rsp + 32]
	vmovapd ymm1, ymmword ptr [rsp + 160]
	vmovsd xmm2, qword ptr [rsp + 744]
	vmovsd xmm3, qword ptr [rsp + 808]
	mov rax, qword ptr [rsp + 256]
	lea rdi, [rsp + 648]
	lea rsi, [rsp + 640]
	vmovhpd xmm0, xmm0, qword ptr [rsp + 816]
	vmovhpd xmm2, xmm2, qword ptr [rsp + 760]
	vmovhpd xmm3, xmm3, qword ptr [rsp + 824]
	vinsertf128 ymm0, ymm1, xmm0, 1
	vcvtpd2ps xmm1, ymmword ptr [rsp + 64]
	vcvtpd2ps xmm0, ymm0
	vinsertf128 ymm0, ymm0, xmm1, 1
	vmovsd xmm1, qword ptr [rsp + 712]
	vmovhpd xmm1, xmm1, qword ptr [rsp + 728]
	vinsertf128 ymm1, ymm1, xmm2, 1
	vmovsd xmm2, qword ptr [rsp + 776]
	vmovhpd xmm2, xmm2, qword ptr [rsp + 792]
	vcvtpd2ps xmm1, ymm1
	vinsertf128 ymm2, ymm2, xmm3, 1
	vcvtpd2ps xmm2, ymm2
	vinsertf128 ymm1, ymm2, xmm1, 1
	vxorpd ymm1, ymm1, ymmword ptr [rsp + 832]
	vunpckhps ymm2, ymm0, ymm1
	vunpcklps ymm0, ymm0, ymm1
	vperm2f128 ymm1, ymm0, ymm2, 32
	vperm2f128 ymm0, ymm0, ymm2, 49
	vbroadcastsd ymm2, qword ptr [rip + long_aef048]
	vmovupd ymmword ptr [rax + 4*r14 + 32], ymm0
	vmovd xmm0, r14d
	vmovupd ymmword ptr [rax + 4*r14], ymm1
	vpbroadcastd ymm0, xmm0
	vpor ymm0, ymm0, ymmword ptr [rip + vorbis_block_aebe40]
	vextracti128 xmm1, ymm0, 1
	vcvtdq2pd ymm0, xmm0
	vcvtdq2pd ymm1, xmm1
	vmulpd ymm0, ymm0, ymm2
	vmulpd ymm1, ymm1, ymm2
	vmovapd ymm2, ymmword ptr [rsp + 352]
	vdivpd ymm0, ymm0, ymm2
	vdivpd ymm1, ymm1, ymm2
	vbroadcastsd ymm2, qword ptr [rip + long_aee9c0]
	vmulpd ymm0, ymm0, ymm2
	vmovapd ymmword ptr [rsp + 32], ymm0
	vmulpd ymm0, ymm1, ymm2
	vmovapd ymmword ptr [rsp + 64], ymm0
	vzeroupper
	call rbx
	vmovsd xmm0, qword ptr [rsp + 640]
	lea rdi, [rsp + 664]
	lea rsi, [rsp + 656]
	vmovaps xmmword ptr [rsp + 160], xmm0
	vpermilpd xmm0, xmmword ptr [rsp + 64], 1
	call rbx
	vmovaps xmm0, xmmword ptr [rsp + 160]
	lea rdi, [rsp + 680]
	lea rsi, [rsp + 672]
	vmovhps xmm0, xmm0, qword ptr [rsp + 656]
	vmovaps ymmword ptr [rsp + 160], ymm0
	vmovaps ymm0, ymmword ptr [rsp + 64]
	vextractf128 xmm0, ymm0, 1
	vmovaps xmmword ptr [rsp + 288], xmm0
	vzeroupper
	call rbx
	vmovsd xmm0, qword ptr [rsp + 672]
	lea rdi, [rsp + 696]
	lea rsi, [rsp + 688]
	vmovaps xmmword ptr [rsp + 64], xmm0
	vpermilpd xmm0, xmmword ptr [rsp + 288], 1
	call rbx
	vmovaps xmm0, xmmword ptr [rsp + 64]
	vmovaps ymm1, ymmword ptr [rsp + 160]
	lea rdi, [rsp + 584]
	lea rsi, [rsp + 576]
	vmovhps xmm0, xmm0, qword ptr [rsp + 688]
	vinsertf128 ymm0, ymm1, xmm0, 1
	vmovaps ymmword ptr [rsp + 64], ymm0
	vmovaps ymm0, ymmword ptr [rsp + 32]
	vzeroupper
	call rbx
	vmovsd xmm0, qword ptr [rsp + 576]
	lea rdi, [rsp + 600]
	lea rsi, [rsp + 592]
	vmovaps xmmword ptr [rsp + 160], xmm0
	vpermilpd xmm0, xmmword ptr [rsp + 32], 1
	call rbx
	vmovaps xmm0, xmmword ptr [rsp + 160]
	lea rdi, [rsp + 616]
	lea rsi, [rsp + 608]
	vmovhps xmm0, xmm0, qword ptr [rsp + 592]
	vmovaps ymmword ptr [rsp + 160], ymm0
	vmovaps ymm0, ymmword ptr [rsp + 32]
	vextractf128 xmm0, ymm0, 1
	vmovaps xmmword ptr [rsp + 288], xmm0
	vzeroupper
	call rbx
	vmovsd xmm0, qword ptr [rsp + 608]
	lea rdi, [rsp + 632]
	lea rsi, [rsp + 624]
	vmovaps xmmword ptr [rsp + 32], xmm0
	vpermilpd xmm0, xmmword ptr [rsp + 288], 1
	call rbx
	vmovapd xmm0, xmmword ptr [rsp + 32]
	vmovapd ymm1, ymmword ptr [rsp + 160]
	vmovsd xmm2, qword ptr [rsp + 680]
	vmovsd xmm3, qword ptr [rsp + 616]
	vmovhpd xmm0, xmm0, qword ptr [rsp + 624]
	vmovhpd xmm2, xmm2, qword ptr [rsp + 696]
	vmovhpd xmm3, xmm3, qword ptr [rsp + 632]
	vinsertf128 ymm0, ymm1, xmm0, 1
	vcvtpd2ps xmm1, ymmword ptr [rsp + 64]
	vcvtpd2ps xmm0, ymm0
	vinsertf128 ymm0, ymm0, xmm1, 1
	vmovsd xmm1, qword ptr [rsp + 648]
	vmovhpd xmm1, xmm1, qword ptr [rsp + 664]
	vinsertf128 ymm1, ymm1, xmm2, 1
	vmovsd xmm2, qword ptr [rsp + 584]
	vmovhpd xmm2, xmm2, qword ptr [rsp + 600]
	vcvtpd2ps xmm1, ymm1
	vinsertf128 ymm2, ymm2, xmm3, 1
	vbroadcastss ymm3, dword ptr [rip + int_aedd28]
	vcvtpd2ps xmm2, ymm2
	vinsertf128 ymm1, ymm2, xmm1, 1
	vunpckhps ymm2, ymm0, ymm1
	vunpcklps ymm0, ymm0, ymm1
	vperm2f128 ymm1, ymm0, ymm2, 49
	vperm2f128 ymm0, ymm0, ymm2, 32
	vmulps ymm0, ymm0, ymm3
	vmulps ymm1, ymm1, ymm3
	vmovups ymmword ptr [r13 + 4*r14], ymm0
	vmovdqa ymm0, ymmword ptr [rsp + 128]
	vmovups ymmword ptr [r13 + 4*r14 + 32], ymm1
	add r14, 16
	vpaddd ymm0, ymm0, ymmword ptr [rsp + 864]
	cmp r12, r14
	jne .L1215f0
	vmovaps xmm1, xmmword ptr [rsp + 224]
	cmp r15d, dword ptr [rsp + 384]
	jne .L121374
	jmp .L121497
.L121b7e:
	vbroadcastss ymm1, dword ptr [rip + int_aede0c]
	mov r13, qword ptr [rip + sincos_ptr]
	mov rbx, qword ptr [rsp + 344]
	mov eax, eax
	vbroadcastsd ymm0, xmm0
	xor r12d, r12d
	lea r14, [rsp + 464]
	mov qword ptr [rsp + 832], rax
	and eax, 2147483640
	lea r15d, [rax + rax]
	mov qword ptr [rsp + 256], rax
	vmovapd ymmword ptr [rsp + 160], ymm0
	vmovapd ymmword ptr [rsp + 288], ymm1
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L121be0:
	vmovd xmm0, r12d
	vbroadcastsd ymm2, qword ptr [rip + long_aef048]
	vmovapd ymm3, ymmword ptr [rsp + 160]
	lea rdi, [rsp + 488]
	lea rsi, [rsp + 480]
	vpbroadcastd ymm0, xmm0
	vpaddd ymm0, ymm0, ymm0
	vpor ymm0, ymm0, ymmword ptr [rip + vorbis_block_aece80]
	vcvtdq2pd ymm1, xmm0
	vextracti128 xmm0, ymm0, 1
	vcvtdq2pd ymm0, xmm0
	vmulpd ymm1, ymm1, ymm2
	vmulpd ymm0, ymm0, ymm2
	vdivpd ymm1, ymm1, ymm3
	vdivpd ymm0, ymm0, ymm3
	vmovapd ymmword ptr [rsp + 224], ymm1
	vmovapd ymmword ptr [rsp + 32], ymm0
	vzeroupper
	call r13
	vmovsd xmm0, qword ptr [rsp + 480]
	lea rdi, [rsp + 504]
	lea rsi, [rsp + 496]
	vmovaps xmmword ptr [rsp + 128], xmm0
	vpermilpd xmm0, xmmword ptr [rsp + 32], 1
	call r13
	vmovaps xmm0, xmmword ptr [rsp + 128]
	lea rdi, [rsp + 520]
	lea rsi, [rsp + 512]
	vmovhps xmm0, xmm0, qword ptr [rsp + 496]
	vmovaps ymmword ptr [rsp + 128], ymm0
	vmovaps ymm0, ymmword ptr [rsp + 32]
	vextractf128 xmm0, ymm0, 1
	vmovaps xmmword ptr [rsp + 64], xmm0
	vzeroupper
	call r13
	vmovsd xmm0, qword ptr [rsp + 512]
	lea rdi, [rsp + 536]
	lea rsi, [rsp + 528]
	vmovaps xmmword ptr [rsp + 32], xmm0
	vpermilpd xmm0, xmmword ptr [rsp + 64], 1
	call r13
	vmovaps xmm0, xmmword ptr [rsp + 32]
	vmovaps ymm1, ymmword ptr [rsp + 128]
	lea rdi, [rsp + 424]
	lea rsi, [rsp + 416]
	vmovhps xmm0, xmm0, qword ptr [rsp + 528]
	vinsertf128 ymm0, ymm1, xmm0, 1
	vmovaps ymmword ptr [rsp + 32], ymm0
	vmovaps ymm0, ymmword ptr [rsp + 224]
	vzeroupper
	call r13
	vmovsd xmm0, qword ptr [rsp + 416]
	lea rdi, [rsp + 440]
	lea rsi, [rsp + 432]
	vmovaps xmmword ptr [rsp + 128], xmm0
	vpermilpd xmm0, xmmword ptr [rsp + 224], 1
	call r13
	vmovaps xmm0, xmmword ptr [rsp + 128]
	lea rdi, [rsp + 456]
	lea rsi, [rsp + 448]
	vmovhps xmm0, xmm0, qword ptr [rsp + 432]
	vmovaps ymmword ptr [rsp + 128], ymm0
	vmovaps ymm0, ymmword ptr [rsp + 224]
	vextractf128 xmm0, ymm0, 1
	vmovaps xmmword ptr [rsp + 64], xmm0
	vzeroupper
	call r13
	vmovsd xmm0, qword ptr [rsp + 448]
	lea rdi, [rsp + 472]
	mov rsi, r14
	vmovaps xmmword ptr [rsp + 224], xmm0
	vpermilpd xmm0, xmmword ptr [rsp + 64], 1
	call r13
	vmovapd xmm0, xmmword ptr [rsp + 224]
	vmovapd ymm1, ymmword ptr [rsp + 128]
	vmovsd xmm2, qword ptr [rsp + 520]
	vmovsd xmm3, qword ptr [rsp + 456]
	vmovhpd xmm0, xmm0, qword ptr [rsp + 464]
	vmovhpd xmm2, xmm2, qword ptr [rsp + 536]
	vmovhpd xmm3, xmm3, qword ptr [rsp + 472]
	vinsertf128 ymm0, ymm1, xmm0, 1
	vcvtpd2ps xmm1, ymmword ptr [rsp + 32]
	vcvtpd2ps xmm0, ymm0
	vinsertf128 ymm0, ymm0, xmm1, 1
	vmovsd xmm1, qword ptr [rsp + 488]
	vmovhpd xmm1, xmm1, qword ptr [rsp + 504]
	vinsertf128 ymm1, ymm1, xmm2, 1
	vmovsd xmm2, qword ptr [rsp + 424]
	vmovhpd xmm2, xmm2, qword ptr [rsp + 440]
	vcvtpd2ps xmm1, ymm1
	vinsertf128 ymm2, ymm2, xmm3, 1
	vcvtpd2ps xmm2, ymm2
	vinsertf128 ymm1, ymm2, xmm1, 1
	vxorpd ymm1, ymm1, ymmword ptr [rsp + 288]
	vunpckhps ymm2, ymm0, ymm1
	vunpcklps ymm0, ymm0, ymm1
	vperm2f128 ymm1, ymm0, ymm2, 32
	vperm2f128 ymm0, ymm0, ymm2, 49
	vmovupd ymmword ptr [rbx + 4*r12 + 32], ymm0
	vmovupd ymmword ptr [rbx + 4*r12], ymm1
	add r12, 16
	cmp r15, r12
	jne .L121be0
	vmovapd xmm1, xmmword ptr [rsp + 352]
	mov rcx, qword ptr [rsp + 256]
	cmp ecx, dword ptr [rsp + 832]
	je .L121f5c
.L121eae:
	vbroadcastss xmm0, dword ptr [rip + int_aede0c]
	mov edx, dword ptr [rsp + 20]
	mov rax, qword ptr [rsp + 344]
	mov r14, qword ptr [rip + sincos_ptr]
	xor ebx, ebx
	mov r13d, edx
	lea r12, [rax + 4*r15 + 4]
	lea r15d, [r15 + r15 + 2]
	sub r13d, ecx
	vmovapd xmmword ptr [rsp + 224], xmm0
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L121ef0:
	vcvtsi2sd xmm0, xmm15, r15d
	vmulsd xmm0, xmm0, qword ptr [rip + long_aef048]
	lea rdi, [rsp + 408]
	lea rsi, [rsp + 400]
	vdivsd xmm0, xmm0, xmm1
	vzeroupper
	call r14
	vmovsd xmm0, qword ptr [rsp + 408]
	vmovsd xmm1, qword ptr [rsp + 400]
	add r15d, 4
	vcvtsd2ss xmm1, xmm1, xmm1
	vcvtsd2ss xmm0, xmm0, xmm0
	vxorps xmm0, xmm0, xmmword ptr [rsp + 224]
	vmovss dword ptr [r12 + 8*rbx - 4], xmm1
	vmovapd xmm1, xmmword ptr [rsp + 352]
	vmovss dword ptr [r12 + 8*rbx], xmm0
	inc rbx
	cmp r13d, ebx
	jne .L121ef0
.L121f5c:
	cmp dword ptr [rsp + 284], 2147483656
	mov r8, qword ptr [rsp + 24]
	mov eax, 1520
	jae .L121f7d
	mov rdi, qword ptr [rsp + 112]
	jmp .L1222f4
.L121f7d:
	mov rdi, qword ptr [rsp + 112]
	mov r9, qword ptr [rsp + 392]
	mov ebx, dword ptr [rdi + 8]
	add r9d, 7
	and r9d, 2147483640
	add ebx, r9d
	mov dword ptr [rdi + 8], ebx
	mov r15, qword ptr [rdi + 152]
	test r15, r15
	je .L121fdd
	mov edx, dword ptr [rdi + 172]
	mov ecx, dword ptr [rdi + 168]
	sub edx, r9d
	setl sil
	cmp edx, ecx
	setl dl
	or dl, sil
	jne .L1222f4
	movsxd r12, ecx
	add r9d, ecx
	add r12, r15
	mov dword ptr [rdi + 168], r9d
	jmp .L121ff6
.L121fdd:
	mov edi, r9d
	vzeroupper
	call qword ptr [rip + malloc_ptr]
	mov r8, qword ptr [rsp + 24]
	mov rdi, qword ptr [rsp + 112]
	mov r12, rax
.L121ff6:
	mov rax, qword ptr [rsp + 120]
	mov qword ptr [rdi + 8*r8 + 1520], r12
	test r12, r12
	je .L1222ff
	sar eax
	mov dword ptr [rsp + 832], ebx
	test eax, eax
	jle .L122287
	vcvtsi2sd xmm0, xmm15, eax
	mov r14d, eax
	vmovapd xmmword ptr [rsp + 352], xmm0
	cmp eax, 4
	jae .L12203e
	xor r13d, r13d
	vmovapd xmm1, xmm0
	jmp .L12221e
.L12203e:
	vbroadcastsd ymm0, xmm0
	vbroadcastss xmm1, dword ptr [rip + int_aedb00]
	mov qword ptr [rsp + 864], r15
	mov r15, qword ptr [rip + sin_ptr]
	mov eax, 7426
	mov r13d, r14d
	xor ebx, ebx
	bextr eax, r14d, eax
	and r13d, 2147483644
	vmovapd ymmword ptr [rsp + 160], ymm0
	vmovdqa xmm0, xmmword ptr [rip + block_ab6780]
	shl rax, 4
	mov qword ptr [rsp + 288], rax
	vmovapd xmmword ptr [rsp + 256], xmm1
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1220a0:
	vmovdqa xmmword ptr [rsp + 224], xmm0
	vbroadcastsd ymm1, qword ptr [rip + long_aee9c0]
	vbroadcastsd ymm2, qword ptr [rip + long_aef048]
	vcvtdq2pd ymm0, xmmword ptr [rsp + 224]
	vaddpd ymm0, ymm0, ymm1
	vdivpd ymm0, ymm0, ymmword ptr [rsp + 160]
	vmulpd ymm0, ymm0, ymm1
	vmulpd ymm0, ymm0, ymm2
	vmovapd ymmword ptr [rsp + 32], ymm0
	vextractf128 xmm0, ymm0, 1
	vmovapd xmmword ptr [rsp + 64], xmm0
	vzeroupper
	call r15
	vmovapd xmmword ptr [rsp + 128], xmm0
	vpermilpd xmm0, xmmword ptr [rsp + 64], 1
	call r15
	vmovapd xmm1, xmmword ptr [rsp + 128]
	vunpcklpd xmm0, xmm1, xmm0
	vmovapd xmmword ptr [rsp + 128], xmm0
	vmovaps ymm0, ymmword ptr [rsp + 32]
	vzeroupper
	call r15
	vmovaps xmmword ptr [rsp + 64], xmm0
	vpermilpd xmm0, xmmword ptr [rsp + 32], 1
	call r15
	vmovapd xmm1, xmmword ptr [rsp + 64]
	vunpcklpd xmm0, xmm1, xmm0
	vbroadcastsd ymm1, qword ptr [rip + vorbis_long_aeee68]
	vinsertf128 ymm0, ymm0, xmmword ptr [rsp + 128], 1
	vcvtpd2ps xmm0, ymm0
	vmulps xmm0, xmm0, xmm0
	vcvtps2pd ymm0, xmm0
	vmulpd ymm0, ymm0, ymm1
	vmovapd ymmword ptr [rsp + 32], ymm0
	vextractf128 xmm0, ymm0, 1
	vmovapd xmmword ptr [rsp + 64], xmm0
	vzeroupper
	call r15
	vmovapd xmmword ptr [rsp + 128], xmm0
	vpermilpd xmm0, xmmword ptr [rsp + 64], 1
	call r15
	vmovapd xmm1, xmmword ptr [rsp + 128]
	vunpcklpd xmm0, xmm1, xmm0
	vmovapd xmmword ptr [rsp + 128], xmm0
	vmovaps ymm0, ymmword ptr [rsp + 32]
	vzeroupper
	call r15
	vmovaps xmmword ptr [rsp + 64], xmm0
	vpermilpd xmm0, xmmword ptr [rsp + 32], 1
	call r15
	vmovapd xmm1, xmmword ptr [rsp + 64]
	vunpcklpd xmm0, xmm1, xmm0
	vinsertf128 ymm0, ymm0, xmmword ptr [rsp + 128], 1
	vcvtpd2ps xmm0, ymm0
	vmovupd xmmword ptr [r12 + rbx], xmm0
	vmovdqa xmm0, xmmword ptr [rsp + 224]
	add rbx, 16
	vpaddd xmm0, xmm0, xmmword ptr [rsp + 256]
	cmp qword ptr [rsp + 288], rbx
	jne .L1220a0
	vmovapd xmm1, xmmword ptr [rsp + 352]
	mov r15, qword ptr [rsp + 864]
	cmp r13d, r14d
	je .L122287
.L12221e:
	mov rbx, qword ptr [rip + sin_ptr]
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L122230:
	vmovsd xmm2, qword ptr [rip + long_aee9c0]
	vcvtsi2sd xmm0, xmm15, r13d
	vaddsd xmm0, xmm0, xmm2
	vdivsd xmm0, xmm0, xmm1
	vmulsd xmm0, xmm0, xmm2
	vmulsd xmm0, xmm0, qword ptr [rip + long_aef048]
	vzeroupper
	call rbx
	vcvtsd2ss xmm0, xmm0, xmm0
	vmulss xmm0, xmm0, xmm0
	vcvtss2sd xmm0, xmm0, xmm0
	vmulsd xmm0, xmm0, qword ptr [rip + vorbis_long_aeee68]
	call rbx
	vmovapd xmm1, xmmword ptr [rsp + 352]
	vcvtsd2ss xmm0, xmm0, xmm0
	vmovss dword ptr [r12 + 4*r13], xmm0
	inc r13
	cmp r14, r13
	jne .L122230
.L122287:
	mov rsi, qword ptr [rsp + 216]
	mov eax, 1536
	and esi, -2
	lea ecx, [rsi - 2147483641]
	cmp ecx, 2147483656
	jae .L1222b1
	mov rdi, qword ptr [rsp + 112]
	mov r8, qword ptr [rsp + 24]
	jmp .L1222f4
.L1222b1:
	mov ecx, dword ptr [rsp + 832]
	mov rdi, qword ptr [rsp + 112]
	mov r8, qword ptr [rsp + 24]
	add esi, 7
	and esi, 2147483640
	add ecx, esi
	mov dword ptr [rdi + 8], ecx
	test r15, r15
	je .L12231d
	mov edx, dword ptr [rdi + 172]
	mov ecx, dword ptr [rdi + 168]
	mov r9, rsi
	sub edx, esi
	setl sil
	cmp edx, ecx
	setl dl
	or dl, sil
	je .L122348
.L1222f4:
	add rax, rdi
	mov qword ptr [rax + 8*r8], 0
.L1222ff:
	mov dword ptr [rdi + 180], 3
	xor eax, eax
.L12230b:
	lea rsp, [rbp - 40]
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
.L12231d:
	mov edi, esi
	vzeroupper
	call qword ptr [rip + malloc_ptr]
	mov r8, qword ptr [rsp + 24]
	mov rdi, qword ptr [rsp + 112]
	mov r15, rax
	jmp .L122358
.L122337:
	vmovaps xmm1, xmmword ptr [rsp + 224]
	xor r15d, r15d
	jmp .L121374
.L122348:
	add r9d, ecx
	movsxd rax, ecx
	add r15, rax
	mov dword ptr [rdi + 168], r9d
.L122358:
	mov rcx, qword ptr [rsp + 120]
	mov qword ptr [rdi + 8*r8 + 1536], r15
	test r15, r15
	je .L1222ff
	test ecx, ecx
	js .L12239d
	mov esi, dword ptr [rsp + 20]
	cmp ecx, 16383
	ja .L1223c5
	cmp ecx, 15
	ja .L1223fc
	mov eax, ecx
	lea rcx, [rip + vorbis_data_ab8dd0]
	movsx edx, byte ptr [rax + rcx]
	jmp .L1223a3
.L12238e:
	xor r15d, r15d
	vmovapd xmm1, xmm0
	xor r12d, r12d
	jmp .L121374
.L12239d:
	mov esi, dword ptr [rsp + 20]
	xor edx, edx
.L1223a3:
	mov eax, 1
	test esi, esi
	jle .L12230b
	mov ecx, 36
	sub ecx, edx
	mov edx, esi
	cmp esi, 4
	jae .L1223ec
	xor esi, esi
	jmp .L1225d0
.L1223c5:
	cmp ecx, 16777215
	ja .L12241b
	cmp ecx, 524287
	ja .L122635
	shr ecx, 15
	lea rax, [rip + vorbis_data_ab8dd0]
	movsx edx, byte ptr [rcx + rax]
	add edx, 15
	jmp .L1223a3
.L1223ec:
	vmovd xmm0, ecx
	cmp esi, 16
	jae .L12243d
	xor esi, esi
	jmp .L12252a
.L1223fc:
	cmp ecx, 511
	ja .L12264b
	shr ecx, 5
	lea rax, [rip + vorbis_data_ab8dd0]
	movsx edx, byte ptr [rcx + rax]
	add edx, 5
	jmp .L1223a3
.L12241b:
	cmp ecx, 536870911
	ja .L122661
	shr ecx, 25
	lea rax, [rip + vorbis_data_ab8dd0]
	movsx edx, byte ptr [rcx + rax]
	add edx, 25
	jmp .L1223a3
.L12243d:
	vmovdqa ymm2, ymmword ptr [rip + block_ae7e60]
	vmovdqa ymm3, ymmword ptr [rip + block_ae9080]
	vmovdqa ymm4, ymmword ptr [rip + block_aec8a0]
	vmovdqa ymm5, ymmword ptr [rip + vorbis_block_ae84c0]
	vmovdqa ymm6, ymmword ptr [rip + vorbis_block_aeb140]
	vmovdqa ymm7, ymmword ptr [rip + vorbis_block_aec340]
	vpbroadcastd ymm9, dword ptr [rip + int_aedddc]
	mov edi, edx
	mov esi, edx
	vpbroadcastd ymm1, xmm0
	xor r8d, r8d
	vpxor xmm8, xmm8, xmm8
	shr edi, 4
	and esi, 2147483632
	shl edi, 5
.L122493:
	vpshufb ymm10, ymm3, ymm4
	vpaddd ymm3, ymm9, ymm3
	vpand ymm11, ymm10, ymm5
	vpsrlw ymm10, ymm10, 4
	vpand ymm10, ymm10, ymm5
	vpshufb ymm11, ymm6, ymm11
	vpshufb ymm10, ymm7, ymm10
	vpor ymm10, ymm11, ymm10
	vpshufb ymm11, ymm2, ymm4
	vpaddd ymm2, ymm9, ymm2
	vpand ymm12, ymm11, ymm5
	vpsrlw ymm11, ymm11, 4
	vpsrlvd ymm10, ymm10, ymm1
	vpand ymm11, ymm11, ymm5
	vpshufb ymm12, ymm6, ymm12
	vpshufb ymm11, ymm7, ymm11
	vpor ymm11, ymm12, ymm11
	vpblendw ymm10, ymm10, ymm8, 170
	vpsrlvd ymm11, ymm11, ymm1
	vpblendw ymm11, ymm11, ymm8, 170
	vpackusdw ymm10, ymm10, ymm11
	vpermq ymm10, ymm10, 216
	vpsllw ymm10, ymm10, 2
	vmovdqu ymmword ptr [r15 + r8], ymm10
	add r8, 32
	cmp rdi, r8
	jne .L122493
	cmp esi, edx
	je .L12230b
	test dl, 12
	je .L1225d0
.L12252a:
	mov rdi, rsi
	vmovdqa xmm2, xmmword ptr [rip + vorbis_block_ab8580]
	vmovdqa xmm3, xmmword ptr [rip + block_ab5ba0]
	vmovdqa xmm4, xmmword ptr [rip + block_ab89b0]
	vmovdqa xmm5, xmmword ptr [rip + block_ab7360]
	vmovq xmm6, qword ptr [rip + block_ab88b0]
	vpbroadcastd xmm7, dword ptr [rip + int_aedb00]
	mov esi, edx
	vpbroadcastd xmm0, xmm0
	vmovd xmm1, edi
	and esi, 2147483644
	vpbroadcastd xmm1, xmm1
	vpor xmm1, xmm1, xmmword ptr [rip + block_ab6780]
.L12257c:
	vpshufb xmm8, xmm1, xmm2
	vpaddd xmm1, xmm1, xmm7
	vpand xmm9, xmm8, xmm3
	vpsrlw xmm8, xmm8, 4
	vpand xmm8, xmm8, xmm3
	vpshufb xmm9, xmm4, xmm9
	vpshufb xmm8, xmm5, xmm8
	vpor xmm8, xmm9, xmm8
	vpsrlvd xmm8, xmm8, xmm0
	vpshufb xmm8, xmm8, xmm6
	vpsllw xmm8, xmm8, 2
	vmovq qword ptr [r15 + 2*rdi], xmm8
	add rdi, 4
	cmp rsi, rdi
	jne .L12257c
	cmp esi, edx
	je .L12230b
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L1225d0:
	mov edi, esi
	bswap edi
	mov r8d, edi
	shr edi, 4
	and r8d, 252645135
	and edi, 252645135
	shl r8d, 4
	or edi, r8d
	mov r8d, edi
	shr edi, 2
	and r8d, 858993459
	and edi, 858993459
	lea edi, [rdi + 4*r8]
	mov r8d, edi
	shr edi
	and r8d, 1431655765
	and edi, 1431655765
	lea edi, [rdi + 2*r8]
	shrx edi, edi, ecx
	shl edi, 2
	mov word ptr [r15 + 2*rsi], di
	inc rsi
	cmp rdx, rsi
	jne .L1225d0
	jmp .L12230b
.L122635:
	shr ecx, 20
	lea rax, [rip + vorbis_data_ab8dd0]
	movsx edx, byte ptr [rcx + rax]
	add edx, 20
	jmp .L1223a3
.L12264b:
	shr ecx, 10
	lea rax, [rip + vorbis_data_ab8dd0]
	movsx edx, byte ptr [rcx + rax]
	add edx, 10
	jmp .L1223a3
.L122661:
	shr ecx, 30
	lea rax, [rip + vorbis_data_ab8dd0]
	movsx edx, byte ptr [rcx + rax]
	add edx, 30
	jmp .L1223a3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size init_blocksize, . - init_blocksize
.endif

// Compares two 32 bit values for sorting.
.ifndef FROM_C_uint32_compare
	.section .text.uint32_compare,"ax",@progbits
	.globl uint32_compare
	.type uint32_compare,@function
uint32_compare:
	mov eax, dword ptr [rdi]
	cmp eax, dword ptr [rsi]
	seta al
	sbb al, 0
	movsx eax, al
	ret
	int3
	int3
	int3
	.size uint32_compare, . - uint32_compare
.endif
