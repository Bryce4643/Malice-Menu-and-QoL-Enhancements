// The exact code of loader/zlib.c, function by function. Assembled, it is byte for byte what the original has.
	.include "loader/names.inc"
	.intel_syntax noprefix

// Inflates a gzip compressed download into a new buffer.
.ifndef FROM_C_gunzip_http_body
	.section .text.gunzip_http_body,"ax",@progbits
	.globl gunzip_http_body
	.type gunzip_http_body,@function
gunzip_http_body:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 112
	mov r12, rdi
	mov edi, 2097152
	mov r14, rdx
	mov r15d, esi
	call qword ptr [rip + malloc_ptr]
	vxorps xmm0, xmm0, xmm0
	mov rbx, rax
	vmovups ymmword ptr [rbp - 64], ymm0
	vmovups ymmword ptr [rbp - 80], ymm0
	vmovups ymmword ptr [rbp - 112], ymm0
	vmovups ymmword ptr [rbp - 144], ymm0
	test rax, rax
	je .L464cb
	lea rdx, [rip + a132]
	lea rdi, [rbp - 144]
	mov esi, 31
	mov ecx, 112
	vzeroupper
	.byte 0x67,0xe8,0x59,0xd9,0x10,0x00
	test eax, eax
	je .L464e9
.L464cb:
	mov rdi, rbx
	vzeroupper
	call qword ptr [rip + free_ptr]
	xor ebx, ebx
.L464d9:
	mov rax, rbx
	add rsp, 112
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
.L464e9:
	mov qword ptr [rbp - 144], r12
	lea r12, [rbp - 144]
	mov esi, 4
	mov dword ptr [rbp - 136], r15d
	mov qword ptr [rbp - 120], rbx
	mov dword ptr [rbp - 112], 2097152
	mov rdi, r12
	.byte 0x67,0xe8,0x19,0xda,0x10,0x00
	mov r15d, eax
	mov eax, dword ptr [rbp - 104]
	mov rdi, r12
	mov dword ptr [r14], eax
	.byte 0x67,0xe8,0x77,0xfa,0x10,0x00
	add r15d, 5
	cmp r15d, 6
	ja .L464cb
	mov eax, 97
	bt eax, r15d
	jb .L464d9
	jmp .L464cb
	.size gunzip_http_body, . - gunzip_http_body
.endif

// Inflates a gzip compressed download into a new buffer.
.ifndef FROM_C_gunzip_http_body_b3020
	.section .text.gunzip_http_body_b3020,"ax",@progbits
	.globl gunzip_http_body_b3020
	.type gunzip_http_body_b3020,@function
gunzip_http_body_b3020:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 112
	mov r12, rdi
	mov edi, 2097152
	mov r14, rdx
	mov r15d, esi
	call qword ptr [rip + malloc_ptr]
	vxorps xmm0, xmm0, xmm0
	mov rbx, rax
	vmovups ymmword ptr [rbp - 64], ymm0
	vmovups ymmword ptr [rbp - 80], ymm0
	vmovups ymmword ptr [rbp - 112], ymm0
	vmovups ymmword ptr [rbp - 144], ymm0
	test rax, rax
	je .Lb308b
	lea rdx, [rip + a132]
	lea rdi, [rbp - 144]
	mov esi, 31
	mov ecx, 112
	vzeroupper
	.byte 0x67,0xe8,0x99,0x0d,0x0a,0x00
	test eax, eax
	je .Lb30a9
.Lb308b:
	mov rdi, rbx
	vzeroupper
	call qword ptr [rip + free_ptr]
	xor ebx, ebx
.Lb3099:
	mov rax, rbx
	add rsp, 112
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
.Lb30a9:
	mov qword ptr [rbp - 144], r12
	lea r12, [rbp - 144]
	mov esi, 4
	mov dword ptr [rbp - 136], r15d
	mov qword ptr [rbp - 120], rbx
	mov dword ptr [rbp - 112], 2097152
	mov rdi, r12
	.byte 0x67,0xe8,0x59,0x0e,0x0a,0x00
	mov r15d, eax
	mov eax, dword ptr [rbp - 104]
	mov rdi, r12
	mov dword ptr [r14], eax
	.byte 0x67,0xe8,0xb7,0x2e,0x0a,0x00
	add r15d, 5
	cmp r15d, 6
	ja .Lb308b
	mov eax, 97
	bt eax, r15d
	jb .Lb3099
	jmp .Lb308b
	.size gunzip_http_body_b3020, . - gunzip_http_body_b3020
.endif

// Computes the Adler-32 checksum.
.ifndef FROM_C_adler32
	.section .text.adler32,"ax",@progbits
	.globl adler32
	.type adler32,@function
adler32:
	mov edx, edx
	jmp inside_152fe0
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.globl inside_153350
inside_153350:
	test rsi, rsi
	je .L1536ed
	push rbp
	push r15
	push r14
	push r13
	push r12
	push rbx
	mov r9d, 4294967295
	mov eax, edi
	mov r11, rdx
	xor rax, r9
	cmp rdx, 47
	jb .L15395c
	test sil, 7
	je .L1533be
	lea rcx, [rsi + 1]
	lea rdx, [rip + zlib_data_3499a80]
	.byte 0x0f,0x1f,0x40,0x00
.L153390:
	mov rdi, rax
	xor al, byte ptr [rsi]
	mov r8, r11
	dec r11
	inc rsi
	shr rdi, 8
	movzx eax, al
	mov eax, dword ptr [rdx + 4*rax]
	xor rax, rdi
	cmp r8, 1
	je .L1533be
	mov edi, ecx
	inc rcx
	and edi, 7
	test rdi, rdi
	jne .L153390
.L1533be:
	movabs rcx, -3689348814741910323
	mov rdx, r11
	mulx rcx, rcx, rcx
	shr rcx, 5
	mov rdi, rcx
	lea rdx, [8*rcx]
	lea rbx, [rdx + 4*rdx]
	dec rdi
	je .L1536f0
	lea rcx, [rcx + 4*rcx]
	mov qword ptr [rsp - 48], rbx
	lea r10, [rip + zlib_data_3499e80]
	xor r9d, r9d
	xor edx, edx
	xor ebx, ebx
	mov qword ptr [rsp - 40], r11
	mov qword ptr [rsp - 32], rsi
	lea rcx, [8*rcx - 40]
	mov qword ptr [rsp - 56], rcx
	xor ecx, ecx
	.byte 0x0f,0x1f,0x40,0x00
.L153420:
	mov r8, qword ptr [rsi]
	mov r14, rdi
	mov r12d, 2064
	mov r11, qword ptr [rsi + 16]
	xor eax, r8d
	xor ebx, r11d
	mov qword ptr [rsp - 8], r8
	movzx ebp, ah
	movzx edi, al
	mov ebp, dword ptr [r10 + 4*rbp + 1024]
	xor ebp, dword ptr [r10 + 4*rdi]
	mov edi, 2064
	bextr edi, eax, edi
	shr eax, 24
	xor ebp, dword ptr [r10 + 4*rdi + 2048]
	xor ebp, dword ptr [r10 + 4*rax + 3072]
	mov rax, qword ptr [rsi + 8]
	xor edx, eax
	mov qword ptr [rsp - 24], rax
	movzx edi, dh
	movzx eax, dl
	mov r13d, dword ptr [r10 + 4*rdi + 1024]
	xor r13d, dword ptr [r10 + 4*rax]
	bextr eax, edx, r12d
	shr edx, 24
	movzx edi, bh
	xor r13d, dword ptr [r10 + 4*rax + 2048]
	mov rax, qword ptr [rsi + 24]
	mov r15d, dword ptr [r10 + 4*rdi + 1024]
	mov rdi, r14
	xor r13d, dword ptr [r10 + 4*rdx + 3072]
	mov rdx, rcx
	mov rcx, r9
	mov r9, rsi
	xor ecx, eax
	mov qword ptr [rsp - 64], rax
	mov rax, qword ptr [rsi + 32]
	movzx r8d, cl
	xor edx, eax
	mov qword ptr [rsp - 16], rax
	movzx eax, bl
	xor r15d, dword ptr [r10 + 4*rax]
	movzx eax, ch
	movzx esi, dl
	mov r14d, dword ptr [r10 + 4*rax + 1024]
	movzx eax, dh
	xor r14d, dword ptr [r10 + 4*r8]
	mov r8d, dword ptr [r10 + 4*rax + 1024]
	bextr eax, ebx, r12d
	xor r8d, dword ptr [r10 + 4*rsi]
	mov rsi, r9
	mov r9, qword ptr [rsp - 24]
	shr ebx, 24
	xor r15d, dword ptr [r10 + 4*rax + 2048]
	bextr eax, ecx, r12d
	shr ecx, 24
	add rsi, 40
	xor r14d, dword ptr [r10 + 4*rax + 2048]
	bextr eax, edx, r12d
	mov r12, qword ptr [rsp - 64]
	shr edx, 24
	xor r15d, dword ptr [r10 + 4*rbx + 3072]
	xor r14d, dword ptr [r10 + 4*rcx + 3072]
	mov rcx, qword ptr [rsp - 8]
	xor r8d, dword ptr [r10 + 4*rax + 2048]
	xor r8d, dword ptr [r10 + 4*rdx + 3072]
	mov rdx, qword ptr [rsp - 16]
	mov rax, rcx
	shr rax, 32
	movzx eax, al
	xor ebp, dword ptr [r10 + 4*rax + 4096]
	mov rax, r9
	shr rax, 32
	movzx eax, al
	xor r13d, dword ptr [r10 + 4*rax + 4096]
	mov rax, r11
	shr rax, 32
	movzx eax, al
	xor r15d, dword ptr [r10 + 4*rax + 4096]
	mov rax, r12
	shr rax, 32
	movzx eax, al
	xor r14d, dword ptr [r10 + 4*rax + 4096]
	mov rax, rdx
	shr rax, 32
	movzx eax, al
	xor r8d, dword ptr [r10 + 4*rax + 4096]
	mov rax, rcx
	shr rax, 40
	movzx eax, al
	xor ebp, dword ptr [r10 + 4*rax + 5120]
	mov rax, r9
	shr rax, 40
	movzx eax, al
	xor r13d, dword ptr [r10 + 4*rax + 5120]
	mov rax, r11
	shr rax, 40
	movzx eax, al
	xor r15d, dword ptr [r10 + 4*rax + 5120]
	mov rax, r12
	shr rax, 40
	movzx eax, al
	xor r14d, dword ptr [r10 + 4*rax + 5120]
	mov rax, rdx
	shr rax, 40
	movzx eax, al
	xor r8d, dword ptr [r10 + 4*rax + 5120]
	mov rax, rcx
	shr rcx, 56
	shr rax, 48
	movzx eax, al
	xor ebp, dword ptr [r10 + 4*rax + 6144]
	mov rax, r9
	shr r9, 56
	shr rax, 48
	movzx eax, al
	xor r13d, dword ptr [r10 + 4*rax + 6144]
	mov rax, r11
	shr r11, 56
	shr rax, 48
	movzx eax, al
	xor r15d, dword ptr [r10 + 4*rax + 6144]
	mov rax, r12
	mov r12, rdx
	shr rax, 48
	shr r12, 56
	movzx eax, al
	xor r14d, dword ptr [r10 + 4*rax + 6144]
	mov rax, rdx
	mov edx, r13d
	xor edx, dword ptr [r10 + 4*r9 + 7168]
	shr rax, 48
	movzx eax, al
	mov ebx, r15d
	xor ebx, dword ptr [r10 + 4*r11 + 7168]
	xor r8d, dword ptr [r10 + 4*rax + 6144]
	mov eax, ebp
	xor eax, dword ptr [r10 + 4*rcx + 7168]
	mov rcx, qword ptr [rsp - 64]
	mov r9d, r14d
	shr rcx, 56
	xor r9d, dword ptr [r10 + 4*rcx + 7168]
	mov ecx, r8d
	xor ecx, dword ptr [r10 + 4*r12 + 7168]
	dec rdi
	jne .L153420
	mov rsi, qword ptr [rsp - 32]
	add rsi, qword ptr [rsp - 56]
	mov r8d, ebx
	mov r11, qword ptr [rsp - 40]
	mov rbx, qword ptr [rsp - 48]
	mov r10d, r9d
	mov edx, edx
	mov edi, ecx
	mov r9d, 4294967295
	mov r14, r8
	jmp .L1536fa
.L1536ed:
	xor eax, eax
	ret
.L1536f0:
	xor edx, edx
	xor r10d, r10d
	xor edi, edi
	xor r14d, r14d
.L1536fa:
	mov eax, eax
	xor rax, qword ptr [rsi]
	lea r8, [rip + zlib_data_3499a80]
	xor rdx, qword ptr [rsi + 8]
	xor r14, qword ptr [rsi + 16]
	xor r10, qword ptr [rsi + 24]
	xor rdi, qword ptr [rsi + 32]
	sub r11, rbx
	add rsi, 40
	movzx ecx, al
	shr rax, 8
	mov ecx, dword ptr [r8 + 4*rcx]
	xor rcx, rax
	movzx eax, cl
	shr rcx, 8
	mov eax, dword ptr [r8 + 4*rax]
	xor rax, rcx
	movzx ecx, al
	shr rax, 8
	mov ecx, dword ptr [r8 + 4*rcx]
	xor rcx, rax
	movzx eax, cl
	shr rcx, 8
	mov eax, dword ptr [r8 + 4*rax]
	xor rax, rcx
	movzx ecx, al
	shr rax, 8
	mov ecx, dword ptr [r8 + 4*rcx]
	xor rcx, rax
	movzx eax, cl
	shr rcx, 8
	mov eax, dword ptr [r8 + 4*rax]
	xor rax, rcx
	movzx ecx, al
	shr rax, 8
	mov ecx, dword ptr [r8 + 4*rcx]
	xor rcx, rax
	movzx eax, cl
	shr rcx, 8
	xor ecx, dword ptr [r8 + 4*rax]
	xor rdx, rcx
	movzx ecx, dl
	mov rax, rdx
	mov ecx, dword ptr [r8 + 4*rcx]
	shr rax, 8
	xor rcx, rax
	movzx eax, cl
	shr rcx, 8
	mov eax, dword ptr [r8 + 4*rax]
	xor rax, rcx
	movzx ecx, al
	shr rax, 8
	mov ecx, dword ptr [r8 + 4*rcx]
	xor rcx, rax
	movzx eax, cl
	shr rcx, 8
	mov eax, dword ptr [r8 + 4*rax]
	xor rax, rcx
	movzx ecx, al
	shr rax, 8
	mov ecx, dword ptr [r8 + 4*rcx]
	xor rcx, rax
	movzx eax, cl
	shr rcx, 8
	mov eax, dword ptr [r8 + 4*rax]
	xor rax, rcx
	movzx ecx, al
	shr rax, 8
	mov ecx, dword ptr [r8 + 4*rcx]
	xor rcx, rax
	movzx eax, cl
	shr rcx, 8
	xor ecx, dword ptr [r8 + 4*rax]
	xor r14, rcx
	movzx ecx, r14b
	mov rax, r14
	mov ecx, dword ptr [r8 + 4*rcx]
	shr rax, 8
	xor rcx, rax
	movzx eax, cl
	shr rcx, 8
	mov eax, dword ptr [r8 + 4*rax]
	xor rax, rcx
	movzx ecx, al
	shr rax, 8
	mov ecx, dword ptr [r8 + 4*rcx]
	xor rcx, rax
	movzx eax, cl
	shr rcx, 8
	mov eax, dword ptr [r8 + 4*rax]
	xor rax, rcx
	movzx ecx, al
	shr rax, 8
	mov ecx, dword ptr [r8 + 4*rcx]
	xor rcx, rax
	movzx eax, cl
	shr rcx, 8
	mov eax, dword ptr [r8 + 4*rax]
	xor rax, rcx
	movzx ecx, al
	shr rax, 8
	mov ecx, dword ptr [r8 + 4*rcx]
	xor rcx, rax
	movzx eax, cl
	shr rcx, 8
	xor ecx, dword ptr [r8 + 4*rax]
	xor r10, rcx
	movzx ecx, r10b
	mov rax, r10
	mov ecx, dword ptr [r8 + 4*rcx]
	shr rax, 8
	xor rcx, rax
	movzx eax, cl
	shr rcx, 8
	mov eax, dword ptr [r8 + 4*rax]
	xor rax, rcx
	movzx ecx, al
	shr rax, 8
	mov ecx, dword ptr [r8 + 4*rcx]
	xor rcx, rax
	movzx eax, cl
	shr rcx, 8
	mov eax, dword ptr [r8 + 4*rax]
	xor rax, rcx
	movzx ecx, al
	shr rax, 8
	mov ecx, dword ptr [r8 + 4*rcx]
	xor rcx, rax
	movzx eax, cl
	shr rcx, 8
	mov eax, dword ptr [r8 + 4*rax]
	xor rax, rcx
	movzx ecx, al
	shr rax, 8
	mov ecx, dword ptr [r8 + 4*rcx]
	xor rcx, rax
	movzx eax, cl
	shr rcx, 8
	xor ecx, dword ptr [r8 + 4*rax]
	xor rdi, rcx
	movzx ecx, dil
	mov rax, rdi
	mov ecx, dword ptr [r8 + 4*rcx]
	shr rax, 8
	xor rcx, rax
	movzx eax, cl
	shr rcx, 8
	mov eax, dword ptr [r8 + 4*rax]
	xor rax, rcx
	movzx ecx, al
	shr rax, 8
	mov ecx, dword ptr [r8 + 4*rcx]
	xor rcx, rax
	movzx eax, cl
	shr rcx, 8
	mov eax, dword ptr [r8 + 4*rax]
	xor rax, rcx
	movzx ecx, al
	shr rax, 8
	mov ecx, dword ptr [r8 + 4*rcx]
	xor rcx, rax
	movzx eax, cl
	shr rcx, 8
	mov eax, dword ptr [r8 + 4*rax]
	xor rax, rcx
	movzx ecx, al
	shr rax, 8
	mov ecx, dword ptr [r8 + 4*rcx]
	xor rcx, rax
	mov rax, rcx
	movzx edx, cl
	shr rax, 8
	xor eax, dword ptr [r8 + 4*rdx]
.L15395c:
	cmp r11, 8
	jb .L153a19
	lea rcx, [rip + zlib_data_3499a80]
	nop dword ptr [rax]
.L153970:
	mov rdx, rax
	xor al, byte ptr [rsi]
	add r11, -8
	shr rdx, 8
	movzx eax, al
	mov eax, dword ptr [rcx + 4*rax]
	xor rax, rdx
	mov rdx, rax
	xor al, byte ptr [rsi + 1]
	shr rdx, 8
	movzx eax, al
	mov eax, dword ptr [rcx + 4*rax]
	xor rax, rdx
	mov rdx, rax
	xor al, byte ptr [rsi + 2]
	shr rdx, 8
	movzx eax, al
	mov eax, dword ptr [rcx + 4*rax]
	xor rax, rdx
	mov rdx, rax
	xor al, byte ptr [rsi + 3]
	shr rdx, 8
	movzx eax, al
	mov eax, dword ptr [rcx + 4*rax]
	xor rax, rdx
	mov rdx, rax
	xor al, byte ptr [rsi + 4]
	shr rdx, 8
	movzx eax, al
	mov eax, dword ptr [rcx + 4*rax]
	xor rax, rdx
	mov rdx, rax
	xor al, byte ptr [rsi + 5]
	shr rdx, 8
	movzx eax, al
	mov eax, dword ptr [rcx + 4*rax]
	xor rax, rdx
	mov rdx, rax
	xor al, byte ptr [rsi + 6]
	shr rdx, 8
	movzx eax, al
	mov eax, dword ptr [rcx + 4*rax]
	xor rax, rdx
	mov rdx, rax
	xor al, byte ptr [rsi + 7]
	add rsi, 8
	shr rdx, 8
	movzx eax, al
	mov eax, dword ptr [rcx + 4*rax]
	xor rax, rdx
	cmp r11, 7
	ja .L153970
.L153a19:
	test r11, r11
	je .L153a4b
	xor ecx, ecx
	lea rdx, [rip + zlib_data_3499a80]
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L153a30:
	mov rdi, rax
	xor al, byte ptr [rsi + rcx]
	inc rcx
	shr rdi, 8
	movzx eax, al
	mov eax, dword ptr [rdx + 4*rax]
	xor rax, rdi
	cmp r11, rcx
	jne .L153a30
.L153a4b:
	xor rax, r9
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
	.size adler32, . - adler32
.endif

// Computes the CRC-32 checksum.
.ifndef FROM_C_crc32
	.section .text.crc32,"ax",@progbits
	.globl crc32
	.type crc32,@function
crc32:
	mov edx, edx
	jmp inside_153350
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size crc32, . - crc32
.endif

// Frees a compression stream.
.ifndef FROM_C_deflateEnd
	.section .text.deflateEnd,"ax",@progbits
	.globl deflateEnd
	.type deflateEnd,@function
deflateEnd:
	mov eax, 4294967294
	test rdi, rdi
	je .L153b71
	cmp qword ptr [rdi + 64], 0
	je .L153b71
	mov rcx, qword ptr [rdi + 72]
	test rcx, rcx
	je .L153b71
	mov rsi, qword ptr [rdi + 56]
	test rsi, rsi
	je .L153b71
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	cmp qword ptr [rsi], rdi
	jne .L153b6d
	mov ebx, dword ptr [rsi + 8]
	lea edx, [rbx - 57]
	cmp edx, 56
	ja .L153b72
	movabs r8, 72127979962044417
	bt r8, rdx
	jae .L153b72
.L153ad6:
	mov rax, qword ptr [rsi + 16]
	mov r14, rdi
	test rax, rax
	je .L153af6
	mov rdi, qword ptr [rdi + 80]
	mov rsi, rax
	call rcx
	mov rsi, qword ptr [r14 + 56]
	mov rcx, qword ptr [r14 + 72]
	mov rdi, r14
.L153af6:
	mov rax, qword ptr [rsi + 120]
	test rax, rax
	je .L153b13
	mov rdi, qword ptr [rdi + 80]
	mov rsi, rax
	call rcx
	mov rsi, qword ptr [r14 + 56]
	mov rcx, qword ptr [r14 + 72]
	mov rdi, r14
.L153b13:
	mov rax, qword ptr [rsi + 112]
	test rax, rax
	je .L153b30
	mov rdi, qword ptr [rdi + 80]
	mov rsi, rax
	call rcx
	mov rsi, qword ptr [r14 + 56]
	mov rcx, qword ptr [r14 + 72]
	mov rdi, r14
.L153b30:
	mov rax, qword ptr [rsi + 96]
	test rax, rax
	je .L153b4d
	mov rdi, qword ptr [rdi + 80]
	mov rsi, rax
	call rcx
	mov rsi, qword ptr [r14 + 56]
	mov rcx, qword ptr [r14 + 72]
	mov rdi, r14
.L153b4d:
	mov rax, qword ptr [rdi + 80]
	mov r14, rdi
	mov rdi, rax
	call rcx
	xor eax, eax
	cmp ebx, 113
	mov qword ptr [r14 + 56], 0
	setne al
	lea eax, [rax + 2*rax - 3]
.L153b6d:
	pop rbx
	pop r14
	pop rbp
.L153b71:
	ret
.L153b72:
	cmp ebx, 666
	je .L153ad6
	cmp ebx, 42
	je .L153ad6
	jmp .L153b6d
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size deflateEnd, . - deflateEnd
.endif

// Resets a decompression stream.
.ifndef FROM_C_inflateReset
	.section .text.inflateReset,"ax",@progbits
	.globl inflateReset
	.type inflateReset,@function
inflateReset:
	mov eax, 4294967294
	test rdi, rdi
	je .L153bb6
	cmp qword ptr [rdi + 64], 0
	je .L153bb6
	cmp qword ptr [rdi + 72], 0
	je .L153bb6
	mov rcx, qword ptr [rdi + 56]
	test rcx, rcx
	je .L153bb6
	cmp qword ptr [rcx], rdi
	je .L153bb7
.L153bb6:
	ret
.L153bb7:
	mov edx, 4294951116
	add edx, dword ptr [rcx + 8]
	cmp edx, 31
	ja .L153bb6
	vxorps xmm0, xmm0, xmm0
	mov qword ptr [rcx + 60], 0
	mov dword ptr [rcx + 68], 0
	mov qword ptr [rcx + 40], 0
	mov qword ptr [rdi + 16], 0
	mov dword ptr [rdi + 88], 0
	vmovups xmmword ptr [rdi + 40], xmm0
	mov eax, dword ptr [rcx + 16]
	test rax, rax
	je .L153c02
	and eax, 1
	mov qword ptr [rdi + 96], rax
.L153c02:
	movabs rax, -4294967296
	mov qword ptr [rcx + 8], 16180
	mov qword ptr [rcx + 20], rax
	lea rax, [rcx + 1368]
	mov dword ptr [rcx + 28], 32768
	mov qword ptr [rcx + 48], 0
	mov qword ptr [rcx + 80], 0
	mov dword ptr [rcx + 88], 0
	mov qword ptr [rcx + 144], rax
	mov qword ptr [rcx + 112], rax
	mov qword ptr [rcx + 104], rax
	movabs rax, -4294967295
	mov qword ptr [rcx + 7144], rax
	xor eax, eax
	ret
	.size inflateReset, . - inflateReset
.endif

// Resets a stream with a new window size.
.ifndef FROM_C_inflateReset2
	.section .text.inflateReset2,"ax",@progbits
	.globl inflateReset2
	.type inflateReset2,@function
inflateReset2:
	mov eax, 4294967294
	test rdi, rdi
	je .L153e1b
	cmp qword ptr [rdi + 64], 0
	je .L153e1b
	mov rcx, qword ptr [rdi + 72]
	test rcx, rcx
	je .L153e1b
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov r14, qword ptr [rdi + 56]
	test r14, r14
	je .L153e13
	cmp qword ptr [r14], rdi
	jne .L153e13
	mov edx, 4294951116
	add edx, dword ptr [r14 + 8]
	cmp edx, 31
	ja .L153e13
	mov ebx, esi
	test esi, esi
	js .L153cd9
	mov r15d, ebx
	mov edx, ebx
	shr r15d, 4
	and edx, 15
	add r15d, 5
	cmp ebx, 48
	cmovae edx, ebx
	mov ebx, edx
	jmp .L153ce7
.L153cd9:
	cmp ebx, -15
	jb .L153e13
	neg ebx
	xor r15d, r15d
.L153ce7:
	lea edx, [rbx - 8]
	cmp edx, 8
	jae .L153e0b
.L153cf3:
	mov rsi, qword ptr [r14 + 72]
	test rsi, rsi
	je .L153d02
	cmp dword ptr [r14 + 56], ebx
	jne .L153d0c
.L153d02:
	mov dword ptr [r14 + 16], r15d
	mov dword ptr [r14 + 56], ebx
	jmp .L153d3c
.L153d0c:
	mov rax, qword ptr [rdi + 80]
	mov r12, rdi
	mov rdi, rax
	call rcx
	mov qword ptr [r14 + 72], 0
	mov rdi, r12
	mov eax, 4294967294
	cmp qword ptr [r12 + 64], 0
	mov dword ptr [r14 + 16], r15d
	mov dword ptr [r14 + 56], ebx
	je .L153e13
.L153d3c:
	cmp qword ptr [rdi + 72], 0
	je .L153e13
	mov rcx, qword ptr [rdi + 56]
	test rcx, rcx
	je .L153e13
	cmp qword ptr [rcx], rdi
	jne .L153e13
	mov edx, 4294951116
	add edx, dword ptr [rcx + 8]
	cmp edx, 31
	ja .L153e13
	vxorps xmm0, xmm0, xmm0
	mov qword ptr [rcx + 60], 0
	mov dword ptr [rcx + 68], 0
	mov qword ptr [rcx + 40], 0
	mov qword ptr [rdi + 16], 0
	mov dword ptr [rdi + 88], 0
	vmovups xmmword ptr [rdi + 40], xmm0
	mov eax, dword ptr [rcx + 16]
	test rax, rax
	je .L153dac
	and eax, 1
	mov qword ptr [rdi + 96], rax
.L153dac:
	movabs rax, -4294967296
	mov qword ptr [rcx + 8], 16180
	mov qword ptr [rcx + 20], rax
	lea rax, [rcx + 1368]
	mov dword ptr [rcx + 28], 32768
	mov qword ptr [rcx + 48], 0
	mov qword ptr [rcx + 80], 0
	mov dword ptr [rcx + 88], 0
	mov qword ptr [rcx + 144], rax
	mov qword ptr [rcx + 112], rax
	mov qword ptr [rcx + 104], rax
	movabs rax, -4294967295
	mov qword ptr [rcx + 7144], rax
	xor eax, eax
	jmp .L153e13
.L153e0b:
	test ebx, ebx
	je .L153cf3
.L153e13:
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
.L153e1b:
	ret
	int3
	int3
	int3
	int3
	.size inflateReset2, . - inflateReset2
.endif

// Creates a decompression stream.
.ifndef FROM_C_inflateInit2_
	.section .text.inflateInit2_,"ax",@progbits
	.globl inflateInit2_
	.type inflateInit2_,@function
inflateInit2_:
	mov eax, 4294967290
	test rdx, rdx
	je .L153ee1
	cmp ecx, 112
	jne .L153ee1
	cmp byte ptr [rdx], 49
	jne .L153ee1
	test rdi, rdi
	je .L153edc
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov qword ptr [rdi + 48], 0
	mov rax, qword ptr [rdi + 64]
	test rax, rax
	je .L153ee2
	cmp qword ptr [rdi + 72], 0
	mov ebx, esi
	je .L153f02
.L153e71:
	mov r15, rdi
	mov rdi, qword ptr [rdi + 80]
	mov esi, 1
	mov edx, 7160
	call rax
	test rax, rax
	je .L153f12
	mov rdi, rax
	mov edx, 7152
	xor esi, esi
	mov r14, rax
	add rdi, 8
	call qword ptr [rip + memset_ptr]
	mov rdi, r15
	mov esi, ebx
	mov qword ptr [r15 + 56], r14
	mov qword ptr [r14], r15
	mov dword ptr [r14 + 8], 16180
	call inflateReset2
	mov ebx, eax
	xor eax, eax
	test ebx, ebx
	je .L153f17
	mov rdi, qword ptr [r15 + 80]
	mov rsi, r14
	call qword ptr [r15 + 72]
	mov eax, ebx
	mov qword ptr [r15 + 56], 0
	jmp .L153f17
.L153edc:
	mov eax, 4294967294
.L153ee1:
	ret
.L153ee2:
	lea rax, [rip + zcalloc]
	mov qword ptr [rdi + 64], rax
	mov qword ptr [rdi + 80], 0
	cmp qword ptr [rdi + 72], 0
	mov ebx, esi
	jne .L153e71
.L153f02:
	lea rcx, [rip + zcfree]
	mov qword ptr [rdi + 72], rcx
	jmp .L153e71
.L153f12:
	mov eax, 4294967292
.L153f17:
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
	.size inflateInit2_, . - inflateInit2_
.endif

// Decompresses data.
.ifndef FROM_C_inflate
	.section .text.inflate,"ax",@progbits
	.globl inflate
	.type inflate,@function
inflate:
	mov eax, 4294967294
	test rdi, rdi
	je .L155ef3
	cmp qword ptr [rdi + 64], 0
	je .L155ef3
	cmp qword ptr [rdi + 72], 0
	je .L155ef3
	mov r11, qword ptr [rdi + 56]
	test r11, r11
	je .L155ef3
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 152
	cmp qword ptr [r11], rdi
	jne .L155ee2
	mov edx, dword ptr [r11 + 8]
	lea ecx, [rdx - 16180]
	cmp ecx, 31
	ja .L155ee2
	mov r13, qword ptr [rdi + 24]
	test r13, r13
	je .L155ee2
	mov r12, qword ptr [rdi]
	mov r15d, esi
	test r12, r12
	je .L155be1
.L153fad:
	cmp edx, 16191
	jne .L153fc2
	mov edx, 16192
	mov dword ptr [r11 + 8], 16192
.L153fc2:
	mov ecx, dword ptr [rdi + 8]
	mov r8d, dword ptr [rdi + 32]
	mov rbx, qword ptr [r11 + 80]
	mov r10d, dword ptr [r11 + 88]
	lea r9, [r11 + 144]
	lea r14, [r11 + 120]
	lea esi, [r15 - 5]
	lea rax, [r11 + 1368]
	mov dword ptr [rbp - 100], 0
	mov qword ptr [rbp - 96], rdi
	mov qword ptr [rbp - 80], r11
	mov qword ptr [rbp - 88], r15
	mov qword ptr [rbp - 136], r9
	mov qword ptr [rbp - 160], r14
	lea r9, [r11 + 152]
	lea r14, [r11 + 792]
	mov dword ptr [rbp - 144], esi
	mov qword ptr [rbp - 168], rax
	mov qword ptr [rbp - 128], r9
	mov qword ptr [rbp - 120], r14
	lea r9, [r11 + 124]
	lea r14, [rip + jpt_15405F]
	mov qword ptr [rbp - 184], r9
	mov esi, ecx
	mov dword ptr [rbp - 148], ecx
	mov dword ptr [rbp - 104], r8d
.L154049:
	add edx, 4294951116
	cmp edx, 30
	ja .L155f6c
	movsxd rax, dword ptr [r14 + 4*rdx]
	add rax, r14
	jmp rax
	mov eax, dword ptr [r11 + 16]
	test eax, eax
	je .L154d9a
	cmp r10d, 15
	ja .L15409c
	mov ecx, r10d
.L154076:
	sub esi, 1
	jb .L155bf7
	movzx edx, byte ptr [r12]
	lea r10, [rcx + 8]
	inc r12
	shlx rdx, rdx, rcx
	add rbx, rdx
	cmp rcx, 8
	mov rcx, r10
	jb .L154076
.L15409c:
	test al, 2
	je .L154e69
	cmp rbx, 35615
	jne .L154e69
	cmp dword ptr [r11 + 56], 0
	mov r15d, r8d
	mov qword ptr [rbp - 64], rsi
	jne .L1540c7
	mov dword ptr [r11 + 56], 15
.L1540c7:
	lea r14, [rip + crc32]
	xor edi, edi
	xor esi, esi
	xor edx, edx
	xor ebx, ebx
	vzeroupper
	call r14
	mov rcx, qword ptr [rbp - 80]
	lea rsi, [rbp - 108]
	mov rdi, rax
	mov edx, 2
	mov qword ptr [rcx + 32], rax
	mov word ptr [rbp - 108], 35615
	call r14
	mov r11, qword ptr [rbp - 80]
	mov r8d, r15d
	mov rdi, qword ptr [rbp - 96]
	mov r15, qword ptr [rbp - 88]
	xor r10d, r10d
	mov qword ptr [r11 + 32], rax
	mov dword ptr [r11 + 8], 16181
.L154117:
	mov rsi, qword ptr [rbp - 64]
	mov edx, dword ptr [r11 + 8]
	lea r14, [rip + jpt_15405F]
	jmp .L154049
	mov eax, dword ptr [r11 + 100]
	mov dword ptr [rbp - 44], r8d
	test eax, eax
	je .L154f40
.L15413b:
	cmp r10d, eax
	jae .L154dd6
	mov ecx, r10d
	mov r9, rsi
	mov edx, esi
	mov rsi, r12
.L15414f:
	sub edx, 1
	jb .L155c82
	movzx r8d, byte ptr [rsi]
	inc rsi
	shlx r8, r8, rcx
	add ecx, 8
	add rbx, r8
	cmp ecx, eax
	jb .L15414f
	jmp .L154de1
	cmp r10d, 13
	ja .L1541a2
	mov eax, r10d
.L15417c:
	sub esi, 1
	jb .L155c1d
	movzx ecx, byte ptr [r12]
	lea r10, [rax + 8]
	inc r12
	shlx rcx, rcx, rax
	add rbx, rcx
	cmp rax, 6
	mov rax, r10
	jb .L15417c
.L1541a2:
	mov edx, ebx
	add r10d, -14
	and edx, 31
	lea eax, [rdx + 257]
	mov dword ptr [r11 + 132], eax
	mov eax, 1285
	bextr ecx, ebx, eax
	lea eax, [rcx + 1]
	mov dword ptr [r11 + 136], eax
	mov eax, 1034
	bextr eax, ebx, eax
	shr rbx, 14
	add eax, 4
	mov dword ptr [r11 + 128], eax
	cmp edx, 29
	ja .L154db2
	cmp ecx, 30
	jae .L154db2
	mov qword ptr [rbp - 72], r13
	mov dword ptr [r11 + 140], 0
	mov r13, rsi
	mov dword ptr [r11 + 8], 16197
	xor ecx, ecx
	jmp .L1544c1
	mov eax, r10d
	and al, 7
	shrx rbx, rbx, rax
	mov eax, r10d
	and eax, -8
	cmp eax, 31
	ja .L1548b6
	and r10d, -8
.L154234:
	sub esi, 1
	jb .L155bf0
	movzx eax, byte ptr [r12]
	inc r12
	shlx rax, rax, r10
	add rbx, rax
	lea rax, [r10 + 8]
	cmp r10, 24
	mov r10, rax
	jb .L154234
	mov r10d, eax
	jmp .L1548b9
	mov eax, dword ptr [r11 + 100]
	jmp .L1550fa
	mov ecx, dword ptr [r11 + 140]
	jmp .L1549c8
	mov qword ptr [rbp - 64], rsi
	mov dword ptr [rbp - 44], r8d
	jmp .L154f57
	cmp r10d, 15
	jbe .L15548c
	jmp .L1554b5
	cmp r10d, 15
	ja .L1542c2
	mov eax, r10d
.L15429c:
	sub esi, 1
	jb .L155c1d
	movzx ecx, byte ptr [r12]
	lea r10, [rax + 8]
	inc r12
	shlx rcx, rcx, rax
	add rbx, rcx
	cmp rax, 8
	mov rax, r10
	jb .L15429c
.L1542c2:
	mov dword ptr [r11 + 24], ebx
	cmp bl, 8
	jne .L154dca
	test ebx, 57344
	je .L15538b
	lea rax, [rip + aUnknownHeaderF]
	jmp .L155a62
	cmp r10d, 31
	jbe .L1553fc
	jmp .L155425
	test r8d, r8d
	je .L155cb6
	movzx eax, byte ptr [r11 + 92]
	dec r8d
	mov byte ptr [r13], al
	mov dword ptr [r11 + 8], 16200
	inc r13
	mov edx, dword ptr [r11 + 8]
	jmp .L154049
	cmp r10d, 31
	ja .L15434e
	mov r10d, r10d
.L154328:
	sub esi, 1
	jb .L155bf0
	movzx eax, byte ptr [r12]
	lea rcx, [r10 + 8]
	inc r12
	shlx rax, rax, r10
	add rbx, rax
	cmp r10, 24
	mov r10, rcx
	jb .L154328
.L15434e:
	bswap ebx
	xor r10d, r10d
	mov qword ptr [r11 + 32], rbx
	mov qword ptr [rdi + 96], rbx
	xor ebx, ebx
	mov dword ptr [r11 + 8], 16190
	cmp dword ptr [r11 + 20], 0
	je .L155f37
	mov rax, r13
	mov qword ptr [rbp - 64], rsi
	xor edi, edi
	xor esi, esi
	xor edx, edx
	mov r13, r10
	mov dword ptr [rbp - 44], r8d
	mov qword ptr [rbp - 72], rax
	vzeroupper
	.byte 0x67,0xe8,0xaf,0xef,0xff,0xff
	mov rcx, qword ptr [rbp - 72]
	mov r11, qword ptr [rbp - 80]
	mov rsi, qword ptr [rbp - 64]
	mov r8d, dword ptr [rbp - 44]
	mov rdi, qword ptr [rbp - 96]
	mov r10, r13
	mov r13, rcx
	mov qword ptr [r11 + 32], rax
	mov qword ptr [rdi + 96], rax
	mov dword ptr [r11 + 8], 16191
	cmp dword ptr [rbp - 144], 2
	jb .L155ccf
	cmp dword ptr [r11 + 12], 0
	je .L1543ee
	mov dword ptr [r11 + 8], 16206
	mov eax, r10d
	and r10d, -8
	mov edx, dword ptr [r11 + 8]
	and al, 7
	shrx rbx, rbx, rax
	jmp .L154049
.L1543ee:
	cmp r10d, 2
	ja .L154417
	test esi, esi
	je .L155bf0
	movzx eax, byte ptr [r12]
	mov ecx, r10d
	dec esi
	inc r12
	or ecx, 8
	shlx rax, rax, r10
	mov r10d, ecx
	add rbx, rax
.L154417:
	mov eax, ebx
	and eax, 1
	mov dword ptr [r11 + 12], eax
	mov eax, ebx
	shr eax
	and eax, 3
	je .L154e10
	cmp eax, 2
	je .L154e09
	cmp eax, 1
	jne .L154e17
	mov rdi, r11
	mov qword ptr [rbp - 72], r13
	mov r14, r10
	mov dword ptr [rbp - 44], r8d
	mov r13, rsi
	vzeroupper
	.byte 0x67,0xe8,0x27,0x31,0x00,0x00
	mov rsi, r13
	mov r11, qword ptr [rbp - 80]
	mov r8d, dword ptr [rbp - 44]
	mov r13, qword ptr [rbp - 72]
	mov rdi, qword ptr [rbp - 96]
	mov r10, r14
	lea r14, [rip + jpt_15405F]
	mov dword ptr [r11 + 8], 16199
	cmp r15d, 6
	jne .L154e2b
	jmp .L155f84
	mov eax, dword ptr [r11 + 24]
	test eax, 1024
	jne .L154985
	mov ecx, r10d
	jmp .L15553c
	mov eax, dword ptr [r11 + 128]
	mov ecx, dword ptr [r11 + 140]
	mov qword ptr [rbp - 72], r13
	mov r13, rsi
	cmp ecx, eax
	jae .L154712
.L1544c1:
	mov edx, ecx
	mov esi, eax
	mov dword ptr [rbp - 44], r8d
	inc ecx
	xor r8d, r8d
	sub rsi, rdx
	add rdx, rdx
	jmp .L15451f
.L1544d6:
	mov r14, r10
.L1544d9:
	lea r10d, [rcx + r8]
	mov r9d, ebx
	add r14d, -3
	shr rbx, 3
	mov dword ptr [r11 + 140], r10d
	lea r10, [rdx + 2*r8]
	lea r11, [rip + zlib_data_349bf00]
	and r9d, 7
	inc r8
	movzx r10d, word ptr [r11 + r10]
	mov r11, qword ptr [rbp - 80]
	mov word ptr [r11 + 2*r10 + 152], r9w
	mov r10, r14
	cmp rsi, r8
	je .L15470c
.L15451f:
	cmp r10d, 2
	ja .L1544d6
	test r13d, r13d
	je .L155c44
	movzx r9d, byte ptr [r12]
	dec r13d
	inc r12
	shlx r9, r9, r10
	or r10d, 8
	add rbx, r9
	mov r14d, r10d
	jmp .L1544d9
	mov r15d, r8d
	jmp .L154902
	mov rax, rbx
	jmp .L1548f4
	mov r15, r12
	mov eax, esi
.L15455f:
	mov r12, r15
	mov r15, qword ptr [rbp - 88]
	mov esi, eax
	mov dword ptr [r11 + 8], 16200
	cmp esi, 6
	jb .L1545e4
	cmp r8d, 258
	jb .L1545e4
	mov qword ptr [rdi + 24], r13
	mov dword ptr [rdi + 32], r8d
	mov qword ptr [rdi], r12
	mov dword ptr [rdi + 8], esi
	mov rdi, qword ptr [rbp - 96]
	mov esi, dword ptr [rbp - 104]
	mov qword ptr [r11 + 80], rbx
	mov dword ptr [r11 + 88], r10d
	vzeroupper
	.byte 0x67,0xe8,0x7c,0x1a,0x00,0x00
	mov r11, qword ptr [rbp - 80]
	mov rdi, qword ptr [rbp - 96]
	cmp dword ptr [r11 + 8], 16191
	mov r13, qword ptr [rdi + 24]
	mov r8d, dword ptr [rdi + 32]
	mov r12, qword ptr [rdi]
	mov esi, dword ptr [rdi + 8]
	mov rbx, qword ptr [r11 + 80]
	mov r10d, dword ptr [r11 + 88]
	jne .L154da2
	mov dword ptr [r11 + 7148], 4294967295
	mov edx, dword ptr [r11 + 8]
	jmp .L154049
.L1545e4:
	mov dword ptr [r11 + 7148], 0
	mov qword ptr [rbp - 64], rsi
	mov dword ptr [rbp - 44], r8d
	movzx esi, byte ptr [r11 + 120]
	mov rdx, qword ptr [r11 + 104]
	bzhi r8d, ebx, esi
	movzx eax, byte ptr [rdx + 4*r8 + 1]
	movzx ecx, al
	cmp r10d, ecx
	jae .L1547ef
	mov eax, 4294967295
	mov ecx, r10d
	mov r9, r12
	mov qword ptr [rbp - 56], r10
	shlx r8d, eax, esi
	mov rax, qword ptr [rbp - 64]
	not r8d
	mov esi, eax
.L154634:
	sub esi, 1
	jb .L155c01
	movzx eax, byte ptr [r9]
	mov r10d, r8d
	inc r9
	shlx rax, rax, rcx
	add rcx, 8
	add rbx, rax
	and r10d, ebx
	movzx eax, byte ptr [rdx + 4*r10 + 1]
	cmp rcx, rax
	jb .L154634
	lea r8, [rdx + 4*r10]
	mov r10d, ecx
	mov r12, r9
	mov ecx, eax
	mov qword ptr [rbp - 64], rsi
	jmp .L1547f3
	mov eax, dword ptr [r11 + 16]
	test eax, eax
	je .L154dab
	cmp r10d, 31
	ja .L1546b1
	mov ecx, r10d
.L15468b:
	sub esi, 1
	jb .L155bf7
	movzx edx, byte ptr [r12]
	lea r10, [rcx + 8]
	inc r12
	shlx rdx, rdx, rcx
	add rbx, rdx
	cmp rcx, 24
	mov rcx, r10
	jb .L15468b
.L1546b1:
	mov r14, rsi
	mov esi, dword ptr [rbp - 104]
	mov ecx, eax
	mov edx, esi
	sub edx, r8d
	add qword ptr [rdi + 40], rdx
	add qword ptr [r11 + 40], rdx
	and ecx, 4
	je .L1559bc
	cmp esi, r8d
	je .L1559bc
	mov rsi, r13
	mov rdi, qword ptr [r11 + 32]
	mov dword ptr [rbp - 44], r8d
	mov qword ptr [rbp - 56], r10
	sub rsi, rdx
	cmp dword ptr [r11 + 24], 0
	je .L155992
	vzeroupper
	.byte 0x67,0xe8,0x62,0xf3,0xff,0xff
	jmp .L15599b
	mov eax, dword ptr [r11 + 16]
	jmp .L155a04
.L15470c:
	mov r8d, dword ptr [rbp - 44]
	mov ecx, eax
.L154712:
	mov qword ptr [rbp - 56], r10
	cmp ecx, 18
	ja .L154756
	mov eax, ecx
	lea rdx, [rip + zlib_data_349bf00]
	lea rcx, [rdx + 2*rax]
	inc rax
	mov rdx, rax
.L15472e:
	movzx esi, word ptr [rcx]
	inc rdx
	add rcx, 2
	mov word ptr [r11 + 2*rsi + 152], 0
	cmp eax, 19
	mov rax, rdx
	jne .L15472e
	mov dword ptr [r11 + 140], 19
.L154756:
	mov dword ptr [rbp - 44], r8d
	mov rax, qword ptr [rbp - 168]
	mov rsi, qword ptr [rbp - 128]
	mov rcx, qword ptr [rbp - 136]
	mov r8, qword ptr [rbp - 160]
	mov r9, qword ptr [rbp - 120]
	mov r15, qword ptr [rbp - 72]
	xor edi, edi
	mov edx, 19
	mov r14, r11
	mov qword ptr [r11 + 144], rax
	mov qword ptr [r11 + 112], rax
	mov qword ptr [r11 + 104], rax
	mov dword ptr [r11 + 120], 7
	vzeroupper
	.byte 0x67,0xe8,0x6b,0x26,0x00,0x00
	test eax, eax
	je .L154994
	mov rdi, qword ptr [rbp - 96]
	mov dword ptr [rbp - 100], eax
	lea rax, [rip + aInvalidCodeLen]
	mov r11, r14
	mov r8d, dword ptr [rbp - 44]
	mov r10, qword ptr [rbp - 56]
	mov rsi, r13
	mov qword ptr [rdi + 48], rax
	mov dword ptr [r14 + 8], 16209
	mov rax, r15
	mov r15, qword ptr [rbp - 88]
	lea r14, [rip + jpt_15405F]
	mov edx, dword ptr [r11 + 8]
	mov r13, rax
	jmp .L154049
.L1547ef:
	lea r8, [rdx + 4*r8]
.L1547f3:
	movzx esi, word ptr [r8 + 2]
	movzx r8d, byte ptr [r8]
	lea r9d, [r8 - 1]
	cmp r9b, 14
	ja .L154d93
	movzx r8d, r8b
	movzx esi, si
	mov r14, r10
	add r8d, ecx
	bzhi r9d, ebx, r8d
	shrx r10d, r9d, ecx
	add r10d, esi
	movzx r9d, byte ptr [rdx + 4*r10 + 1]
	lea r11d, [rcx + r9]
	cmp r11d, r14d
	jbe .L154ebc
	mov r9d, 4294967295
	mov qword ptr [rbp - 56], r14
	mov qword ptr [rbp - 72], r13
	shlx r10d, r9d, r8d
	mov r9, qword ptr [rbp - 64]
	mov r8d, r14d
	mov r14, r12
	not r10d
	mov r11d, r9d
.L15485a:
	sub r11d, 1
	jb .L155c50
	movzx r9d, byte ptr [r14]
	inc r14
	shlx r9, r9, r8
	add r8, 8
	add rbx, r9
	mov r9d, ebx
	and r9d, r10d
	shrx r15d, r9d, ecx
	add r15d, esi
	movzx r9d, byte ptr [rdx + 4*r15 + 1]
	lea r13d, [rcx + r9]
	cmp r8, r13
	jb .L15485a
	mov esi, r11d
	lea rdx, [rdx + 4*r15]
	mov r15, qword ptr [rbp - 88]
	mov r11, qword ptr [rbp - 80]
	mov r13, qword ptr [rbp - 72]
	mov r12, r14
	mov r10d, r8d
	mov qword ptr [rbp - 64], rsi
	jmp .L154ec7
.L1548b6:
	mov r10d, eax
.L1548b9:
	mov rcx, rbx
	movzx eax, bx
	shr rcx, 16
	xor rcx, rax
	cmp rcx, 65535
	jne .L154dbe
	movzx ecx, bx
	xor eax, eax
	mov r10d, 0
	mov dword ptr [r11 + 92], ecx
	mov dword ptr [r11 + 8], 16194
	cmp r15d, 6
	je .L155f76
.L1548f4:
	mov r15d, r8d
	mov rbx, rax
	mov dword ptr [r11 + 8], 16195
.L154902:
	mov r14d, dword ptr [r11 + 92]
	test r14d, r14d
	je .L154966
	cmp r14d, esi
	cmovae r14d, esi
	cmp r14d, r15d
	cmovae r14d, r15d
	test r14d, r14d
	je .L155f54
	mov edx, r14d
	mov qword ptr [rbp - 64], rsi
	mov rdi, r13
	mov rsi, r12
	mov qword ptr [rbp - 56], r10
	mov qword ptr [rbp - 72], rdx
	vzeroupper
	call qword ptr [rip + memcpy_ptr]
	mov r11, qword ptr [rbp - 80]
	mov rsi, qword ptr [rbp - 64]
	mov rax, qword ptr [rbp - 72]
	mov r10, qword ptr [rbp - 56]
	mov rdi, qword ptr [rbp - 96]
	sub r15d, r14d
	sub dword ptr [r11 + 92], r14d
	sub esi, r14d
	add r12, rax
	add r13, rax
	jmp .L15496e
.L154966:
	mov dword ptr [r11 + 8], 16191
.L15496e:
	mov r8d, r15d
	mov r15, qword ptr [rbp - 88]
	mov edx, dword ptr [r11 + 8]
	lea r14, [rip + jpt_15405F]
	jmp .L154049
.L154985:
	cmp r10d, 15
	ja .L15557f
	jmp .L155556
.L154994:
	mov rdi, qword ptr [rbp - 96]
	mov r8d, dword ptr [rbp - 44]
	mov r10, qword ptr [rbp - 56]
	mov rsi, r13
	mov r11, r14
	mov r13, r15
	xor ecx, ecx
	mov dword ptr [r14 + 140], 0
	mov dword ptr [r14 + 8], 16198
	mov dword ptr [rbp - 100], 0
	mov rax, r15
.L1549c8:
	mov eax, dword ptr [r11 + 132]
	mov edx, dword ptr [r11 + 136]
	mov dword ptr [rbp - 44], r8d
	mov qword ptr [rbp - 56], r10
	add edx, eax
	mov dword ptr [rbp - 140], eax
	mov dword ptr [rbp - 64], edx
	cmp ecx, edx
	jae .L154d17
	mov r14, rsi
	movzx esi, byte ptr [r11 + 120]
	mov rax, qword ptr [r11 + 104]
	mov r8d, 4294967295
	mov qword ptr [rbp - 72], rcx
	shlx esi, r8d, esi
	not esi
.L154a0e:
	mov r10d, esi
	mov rdx, qword ptr [rbp - 56]
	and r10d, ebx
	movzx r9d, byte ptr [rax + 4*r10 + 1]
	movzx r8d, r9b
	cmp edx, r8d
	jae .L154a66
	mov r9d, edx
	mov ecx, r14d
	mov r15, r12
.L154a30:
	sub ecx, 1
	jb .L155c27
	movzx r8d, byte ptr [r15]
	mov r10d, esi
	inc r15
	shlx r8, r8, r9
	add r9, 8
	add rbx, r8
	and r10d, ebx
	movzx r8d, byte ptr [rax + 4*r10 + 1]
	cmp r9, r8
	jb .L154a30
	mov qword ptr [rbp - 56], r9
	mov r9d, r8d
	jmp .L154a6c
.L154a66:
	mov r15, r12
	mov ecx, r14d
.L154a6c:
	movzx r10d, word ptr [rax + 4*r10 + 2]
	cmp r10d, 15
	ja .L154aab
	mov rdx, qword ptr [rbp - 56]
	shrx rbx, rbx, r9
	sub edx, r8d
	mov qword ptr [rbp - 56], rdx
	mov rdx, qword ptr [rbp - 72]
	lea r9d, [rdx + 1]
	mov r8d, edx
	mov dword ptr [r11 + 140], r9d
	mov word ptr [r11 + 2*r8 + 152], r10w
	mov edx, r9d
	jmp .L154d02
.L154aab:
	cmp r10d, 16
	je .L154b36
	lea r14, [rip + jpt_15405F]
	cmp r10d, 17
	jne .L154bc1
	mov rdx, qword ptr [rbp - 56]
	lea r10d, [r8 + 3]
	cmp edx, r10d
	jae .L154b13
	mov edx, edx
	mov r10d, r10d
	mov qword ptr [rbp - 56], rdx
.L154adc:
	sub ecx, 1
	jb .L155c8b
	movzx r11d, byte ptr [r15]
	mov r14, qword ptr [rbp - 56]
	inc r15
	shlx r11, r11, r14
	add r14, 8
	add rbx, r11
	mov rdx, r14
	mov qword ptr [rbp - 56], r14
	cmp r14, r10
	jb .L154adc
	mov r11, qword ptr [rbp - 80]
	lea r14, [rip + jpt_15405F]
.L154b13:
	mov rdx, qword ptr [rbp - 56]
	shrx rbx, rbx, r9
	mov r9d, ebx
	shr rbx, 3
	and r9d, 7
	add r9d, 3
	sub edx, r8d
	add edx, -3
	jmp .L154c2c
.L154b36:
	mov rdx, qword ptr [rbp - 56]
	lea r10d, [r8 + 2]
	cmp edx, r10d
	jae .L154b7c
	mov edx, edx
	mov r10d, r10d
	mov qword ptr [rbp - 56], rdx
.L154b4c:
	sub ecx, 1
	jb .L155c8b
	movzx r11d, byte ptr [r15]
	mov r14, qword ptr [rbp - 56]
	inc r15
	shlx r11, r11, r14
	add r14, 8
	add rbx, r11
	mov rdx, r14
	mov qword ptr [rbp - 56], r14
	cmp r14, r10
	jb .L154b4c
	mov r11, qword ptr [rbp - 80]
.L154b7c:
	mov r10, qword ptr [rbp - 56]
	mov rdx, qword ptr [rbp - 72]
	lea r14, [rip + jpt_15405F]
	shrx rbx, rbx, r9
	sub r10d, r8d
	test edx, edx
	je .L155bb8
	lea r8d, [rdx - 1]
	mov r9d, ebx
	add r10d, -2
	shr rbx, 2
	movzx r8d, word ptr [r11 + 2*r8 + 152]
	and r9d, 3
	mov qword ptr [rbp - 56], r10
	add r9d, 3
	jmp .L154c37
.L154bc1:
	mov rdx, qword ptr [rbp - 56]
	lea r10d, [r8 + 7]
	cmp edx, r10d
	jae .L154c0e
	mov edx, edx
	mov r10d, r10d
	mov qword ptr [rbp - 56], rdx
.L154bd7:
	sub ecx, 1
	jb .L155c8b
	movzx r11d, byte ptr [r15]
	mov r14, qword ptr [rbp - 56]
	inc r15
	shlx r11, r11, r14
	add r14, 8
	add rbx, r11
	mov rdx, r14
	mov qword ptr [rbp - 56], r14
	cmp r14, r10
	jb .L154bd7
	mov r11, qword ptr [rbp - 80]
	lea r14, [rip + jpt_15405F]
.L154c0e:
	mov rdx, qword ptr [rbp - 56]
	shrx rbx, rbx, r9
	mov r9d, ebx
	shr rbx, 7
	and r9d, 127
	add r9d, 11
	sub edx, r8d
	add edx, -7
.L154c2c:
	mov qword ptr [rbp - 56], rdx
	mov rdx, qword ptr [rbp - 72]
	xor r8d, r8d
.L154c37:
	lea r10d, [r9 + rdx]
	cmp r10d, dword ptr [rbp - 64]
	ja .L155b78
	cmp r9d, 64
	jb .L154cd1
	mov r10d, r9d
	neg r10d
	cmp edx, r10d
	ja .L154ccb
	mov r14d, r9d
	vmovd xmm0, r8d
	mov r10d, r9d
	mov qword ptr [rbp - 72], r13
	and r14d, -64
	and r10d, 63
	lea r11d, [rdx + r14]
	mov qword ptr [rbp - 176], r14
	mov r12d, r14d
	mov r14, qword ptr [rbp - 80]
	vpbroadcastw ymm0, xmm0
.L154c88:
	mov r13d, edx
	add edx, 64
	add r12d, -64
	vmovdqu ymmword ptr [r14 + 2*r13 + 152], ymm0
	vmovdqu ymmword ptr [r14 + 2*r13 + 184], ymm0
	vmovdqu ymmword ptr [r14 + 2*r13 + 216], ymm0
	vmovdqu ymmword ptr [r14 + 2*r13 + 248], ymm0
	jne .L154c88
	mov r13, qword ptr [rbp - 72]
	cmp r9d, dword ptr [rbp - 176]
	jne .L154cda
	jmp .L154cf5
.L154ccb:
	mov r14, qword ptr [rbp - 80]
	jmp .L154cd4
.L154cd1:
	mov r14, r11
.L154cd4:
	mov r10d, r9d
	mov r11d, edx
.L154cda:
	mov r9d, r11d
.L154cdd:
	lea r11d, [r9 + 1]
	mov r9d, r9d
	dec r10d
	mov word ptr [r14 + 2*r9 + 152], r8w
	mov r9d, r11d
	jne .L154cdd
.L154cf5:
	mov dword ptr [r14 + 140], r11d
	mov edx, r11d
	mov r11, r14
.L154d02:
	mov r14d, ecx
	mov r12, r15
	mov qword ptr [rbp - 72], rdx
	cmp edx, dword ptr [rbp - 64]
	jb .L154a0e
	jmp .L154d1c
.L154d17:
	mov r15, r12
	mov ecx, esi
.L154d1c:
	cmp word ptr [r11 + 664], 0
	lea r14, [rip + jpt_15405F]
	je .L154e3c
	mov dword ptr [rbp - 64], ecx
	mov rax, qword ptr [rbp - 168]
	mov rsi, qword ptr [rbp - 128]
	mov edx, dword ptr [rbp - 140]
	mov rcx, qword ptr [rbp - 136]
	mov r8, qword ptr [rbp - 160]
	mov r9, qword ptr [rbp - 120]
	mov edi, 1
	mov r14, r11
	mov qword ptr [r11 + 144], rax
	mov qword ptr [r11 + 104], rax
	mov dword ptr [r11 + 120], 9
	vzeroupper
	.byte 0x67,0xe8,0x94,0x20,0x00,0x00
	test eax, eax
	je .L1552fc
	mov dword ptr [rbp - 100], eax
	lea rax, [rip + aInvalidLiteral]
	jmp .L155354
.L154d93:
	xor ecx, ecx
	jmp .L154ee1
.L154d9a:
	mov dword ptr [r11 + 8], 16192
.L154da2:
	mov edx, dword ptr [r11 + 8]
	jmp .L154049
.L154dab:
	xor eax, eax
	jmp .L1559fc
.L154db2:
	lea rax, [rip + aTooManyLengthO]
	jmp .L155a62
.L154dbe:
	lea rax, [rip + aInvalidStoredB]
	jmp .L155a62
.L154dca:
	lea rax, [rip + aUnknownCompres_1]
	jmp .L155a62
.L154dd6:
	mov rcx, rsi
	mov rsi, r12
	mov edx, ecx
	mov ecx, r10d
.L154de1:
	bzhi r8d, ebx, eax
	add r8d, dword ptr [r11 + 92]
	sub ecx, eax
	mov r12, rsi
	shrx rbx, rbx, rax
	mov esi, edx
	mov r10d, ecx
	mov dword ptr [r11 + 92], r8d
	add dword ptr [r11 + 7148], eax
	jmp .L154f44
.L154e09:
	mov eax, 16196
	jmp .L154e27
.L154e10:
	mov eax, 16193
	jmp .L154e27
.L154e17:
	lea rax, [rip + aInvalidBlockTy]
	mov qword ptr [rdi + 48], rax
	mov eax, 16209
.L154e27:
	mov dword ptr [r11 + 8], eax
.L154e2b:
	mov edx, dword ptr [r11 + 8]
	shr rbx, 3
	add r10d, -3
	jmp .L154049
.L154e3c:
	lea rax, [rip + aInvalidCodeMis]
.L154e43:
	mov qword ptr [rdi + 48], rax
	mov dword ptr [r11 + 8], 16209
	mov r12, r15
	mov r15, qword ptr [rbp - 88]
	mov r10, qword ptr [rbp - 56]
	mov r8d, dword ptr [rbp - 44]
	mov esi, ecx
	mov edx, dword ptr [r11 + 8]
	jmp .L154049
.L154e69:
	mov rcx, qword ptr [r11 + 48]
	test rcx, rcx
	je .L154e79
	mov dword ptr [rcx + 72], 4294967295
.L154e79:
	test al, 1
	je .L154eb0
	mov eax, ebx
	mov rcx, rbx
	movabs rdx, -1190112520884487201
	shl eax, 8
	shr rcx, 8
	movzx eax, ax
	add rcx, rax
	imul rdx, rcx
	movabs rcx, 595056260442243601
	cmp rdx, rcx
	jb .L155ace
.L154eb0:
	lea rax, [rip + aIncorrectHeade]
	jmp .L155a62
.L154ebc:
	mov r11, qword ptr [rbp - 80]
	lea rdx, [rdx + 4*r10]
	mov r10, r14
.L154ec7:
	movzx esi, word ptr [rdx + 2]
	movzx r8d, byte ptr [rdx]
	shrx rbx, rbx, rax
	lea r14, [rip + jpt_15405F]
	sub r10d, ecx
	mov eax, r9d
.L154ee1:
	movzx eax, al
	add ecx, eax
	shrx rbx, rbx, rax
	sub r10d, eax
	movzx eax, si
	mov dword ptr [r11 + 7148], ecx
	mov dword ptr [r11 + 92], eax
	test r8b, r8b
	je .L1552c3
	mov rsi, qword ptr [rbp - 64]
	test r8b, 32
	jne .L1552dc
	test r8b, 64
	jne .L155972
	movzx eax, r8b
	mov r8d, dword ptr [rbp - 44]
	and eax, 15
	mov dword ptr [r11 + 100], eax
	mov dword ptr [r11 + 8], 16201
	mov dword ptr [rbp - 44], r8d
	test eax, eax
	jne .L15413b
.L154f40:
	mov r8d, dword ptr [r11 + 92]
.L154f44:
	mov dword ptr [r11 + 7152], r8d
	mov qword ptr [rbp - 64], rsi
	mov dword ptr [r11 + 8], 16202
.L154f57:
	movzx esi, byte ptr [r11 + 124]
	mov rdx, qword ptr [r11 + 112]
	mov qword ptr [rbp - 56], r10
	bzhi r8d, ebx, esi
	movzx eax, byte ptr [rdx + 4*r8 + 1]
	movzx ecx, al
	cmp r10d, ecx
	jae .L154fd0
	mov eax, 4294967295
	mov ecx, r10d
	mov r9, r12
	shlx r8d, eax, esi
	mov rax, qword ptr [rbp - 64]
	not r8d
	mov esi, eax
.L154f90:
	sub esi, 1
	jb .L155c01
	movzx eax, byte ptr [r9]
	mov r10d, r8d
	inc r9
	shlx rax, rax, rcx
	add rcx, 8
	add rbx, rax
	and r10d, ebx
	movzx eax, byte ptr [rdx + 4*r10 + 1]
	cmp rcx, rax
	jb .L154f90
	mov qword ptr [rbp - 56], rcx
	lea r10, [rdx + 4*r10]
	mov r12, r9
	mov ecx, eax
	mov qword ptr [rbp - 64], rsi
	jmp .L154fd4
.L154fd0:
	lea r10, [rdx + 4*r8]
.L154fd4:
	movzx r8d, word ptr [r10 + 2]
	movzx esi, byte ptr [r10]
	cmp esi, 16
	jae .L155084
	add esi, ecx
	movzx r8d, r8w
	mov r14, qword ptr [rbp - 56]
	bzhi r9d, ebx, esi
	shrx r10d, r9d, ecx
	add r10d, r8d
	movzx r9d, byte ptr [rdx + 4*r10 + 1]
	lea r11d, [rcx + r9]
	cmp r11d, r14d
	jbe .L155091
	mov r9d, 4294967295
	mov qword ptr [rbp - 72], r13
	shlx r10d, r9d, esi
	mov r9, qword ptr [rbp - 64]
	mov esi, r14d
	mov r14, r12
	not r10d
	mov r11d, r9d
.L15502f:
	sub r11d, 1
	jb .L155c50
	movzx r9d, byte ptr [r14]
	inc r14
	shlx r9, r9, rsi
	add rsi, 8
	add rbx, r9
	mov r9d, ebx
	and r9d, r10d
	shrx r15d, r9d, ecx
	add r15d, r8d
	movzx r9d, byte ptr [rdx + 4*r15 + 1]
	lea r13d, [rcx + r9]
	cmp rsi, r13
	jb .L15502f
	lea rdx, [rdx + 4*r15]
	mov r15, qword ptr [rbp - 88]
	mov r13, qword ptr [rbp - 72]
	mov r8d, r11d
	mov r12, r14
	mov r10d, esi
	mov qword ptr [rbp - 64], r8
	jmp .L155098
.L155084:
	mov ecx, dword ptr [r11 + 7148]
	mov r10, qword ptr [rbp - 56]
	jmp .L1550bd
.L155091:
	lea rdx, [rdx + 4*r10]
	mov r10, r14
.L155098:
	mov r11, qword ptr [rbp - 80]
	sub r10d, ecx
	movzx r8d, word ptr [rdx + 2]
	movzx esi, byte ptr [rdx]
	shrx rbx, rbx, rax
	lea r14, [rip + jpt_15405F]
	mov eax, r9d
	add ecx, dword ptr [r11 + 7148]
.L1550bd:
	movzx eax, al
	add ecx, eax
	shrx rbx, rbx, rax
	sub r10d, eax
	mov dword ptr [r11 + 7148], ecx
	test sil, 64
	jne .L155133
	movzx eax, sil
	movzx ecx, r8w
	mov r8d, dword ptr [rbp - 44]
	mov rsi, qword ptr [rbp - 64]
	and eax, 15
	mov dword ptr [r11 + 96], ecx
	mov dword ptr [r11 + 100], eax
	mov dword ptr [r11 + 8], 16203
.L1550fa:
	test eax, eax
	je .L155178
	mov r9d, r8d
	cmp r10d, eax
	jae .L15514b
	mov ecx, r10d
	mov qword ptr [rbp - 64], rsi
	mov edx, esi
	mov rsi, r12
.L155112:
	sub edx, 1
	jb .L155c6d
	movzx r8d, byte ptr [rsi]
	inc rsi
	shlx r8, r8, rcx
	add ecx, 8
	add rbx, r8
	cmp ecx, eax
	jb .L155112
	jmp .L155156
.L155133:
	lea rax, [rip + aInvalidDistanc]
	mov qword ptr [rdi + 48], rax
	mov dword ptr [r11 + 8], 16209
	jmp .L1552cb
.L15514b:
	mov rcx, rsi
	mov rsi, r12
	mov edx, ecx
	mov ecx, r10d
.L155156:
	bzhi r8d, ebx, eax
	sub ecx, eax
	mov r12, rsi
	shrx rbx, rbx, rax
	mov esi, edx
	add dword ptr [r11 + 96], r8d
	add dword ptr [r11 + 7148], eax
	mov r10d, ecx
	mov r8d, r9d
.L155178:
	mov dword ptr [r11 + 8], 16204
	test r8d, r8d
	je .L155cb6
	mov eax, dword ptr [rbp - 104]
	mov ecx, dword ptr [r11 + 96]
	sub eax, r8d
	cmp ecx, eax
	jbe .L1551b5
	sub ecx, eax
	cmp ecx, dword ptr [r11 + 64]
	jbe .L1551c3
	cmp dword ptr [r11 + 7144], 0
	je .L1551c3
	lea rax, [rip + aInvalidDistanc_0]
	jmp .L155a62
.L1551b5:
	mov rdx, r13
	sub rdx, rcx
	mov ecx, dword ptr [r11 + 92]
	mov eax, ecx
	jmp .L1551e8
.L1551c3:
	mov edx, dword ptr [r11 + 68]
	mov eax, ecx
	sub eax, edx
	jbe .L1551d5
	mov edx, dword ptr [r11 + 60]
	sub edx, eax
	jmp .L1551d9
.L1551d5:
	sub edx, ecx
	mov eax, ecx
.L1551d9:
	mov ecx, dword ptr [r11 + 92]
	mov edx, edx
	add rdx, qword ptr [r11 + 72]
	cmp eax, ecx
	cmovae eax, ecx
.L1551e8:
	cmp eax, r8d
	mov r14d, r8d
	mov qword ptr [rbp - 64], rsi
	cmovae eax, r8d
	sub ecx, eax
	lea r9d, [rax - 1]
	mov dword ptr [r11 + 92], ecx
	cmp r9d, 127
	jb .L155284
	mov rcx, r13
	sub rcx, rdx
	cmp rcx, 128
	jb .L155284
	inc r9
	mov qword ptr [rbp - 56], r10
	mov r8d, eax
	xor r11d, r11d
	mov r10, r9
	and r10, -128
	lea rcx, [r13 + r10]
	sub r8d, r10d
	lea rsi, [rdx + r10]
.L155235:
	vmovdqu ymm0, ymmword ptr [rdx + r11]
	vmovups ymm1, ymmword ptr [rdx + r11 + 32]
	vmovups ymm2, ymmword ptr [rdx + r11 + 64]
	vmovups ymm3, ymmword ptr [rdx + r11 + 96]
	vmovdqu ymmword ptr [r13 + r11], ymm0
	vmovups ymmword ptr [r13 + r11 + 32], ymm1
	vmovups ymmword ptr [r13 + r11 + 64], ymm2
	vmovups ymmword ptr [r13 + r11 + 96], ymm3
	sub r11, -128
	cmp r10, r11
	jne .L155235
	mov r11, qword ptr [rbp - 80]
	cmp r9, r10
	mov r10, qword ptr [rbp - 56]
	jne .L15528d
	jmp .L1552a6
.L155284:
	mov rcx, r13
	mov r8d, eax
	mov rsi, rdx
.L15528d:
	mov r8d, r8d
	xor edx, edx
.L155292:
	movzx r9d, byte ptr [rsi + rdx]
	mov byte ptr [rcx + rdx], r9b
	inc rdx
	cmp r8d, edx
	jne .L155292
	add rcx, rdx
.L1552a6:
	mov r8d, r14d
	sub r8d, eax
	cmp dword ptr [r11 + 92], 0
	jne .L1552bb
	mov dword ptr [r11 + 8], 16200
.L1552bb:
	mov r13, rcx
	jmp .L155952
.L1552c3:
	mov dword ptr [r11 + 8], 16205
.L1552cb:
	mov r8d, dword ptr [rbp - 44]
	mov rsi, qword ptr [rbp - 64]
	mov edx, dword ptr [r11 + 8]
	jmp .L154049
.L1552dc:
	mov dword ptr [r11 + 7148], 4294967295
	mov dword ptr [r11 + 8], 16191
	mov r8d, dword ptr [rbp - 44]
	mov edx, dword ptr [r11 + 8]
	jmp .L154049
.L1552fc:
	mov rax, qword ptr [r14 + 144]
	mov rcx, qword ptr [rbp - 128]
	mov r8, qword ptr [rbp - 184]
	mov r9, qword ptr [rbp - 120]
	mov edi, 2
	mov qword ptr [r14 + 112], rax
	mov dword ptr [r14 + 124], 6
	mov eax, dword ptr [r14 + 132]
	mov edx, dword ptr [r14 + 136]
	lea rsi, [rcx + 2*rax]
	mov rcx, qword ptr [rbp - 136]
	.byte 0x67,0xe8,0xce,0x1a,0x00,0x00
	mov dword ptr [rbp - 100], eax
	test eax, eax
	je .L155a97
	lea rax, [rip + aInvalidDistanc_1]
.L155354:
	mov rdi, qword ptr [rbp - 96]
	mov ecx, dword ptr [rbp - 64]
	mov r11, r14
	mov r12, r15
	mov r8d, dword ptr [rbp - 44]
	mov r15, qword ptr [rbp - 88]
	mov r10, qword ptr [rbp - 56]
	mov qword ptr [rdi + 48], rax
	mov dword ptr [r14 + 8], 16209
	mov esi, ecx
	lea r14, [rip + jpt_15405F]
	mov edx, dword ptr [r11 + 8]
	jmp .L154049
.L15538b:
	mov rax, qword ptr [r11 + 48]
	test rax, rax
	je .L1553a0
	mov ecx, 264
	bextr ecx, ebx, ecx
	mov dword ptr [rax], ecx
.L1553a0:
	test ebx, 512
	je .L1553ef
	test byte ptr [r11 + 16], 4
	je .L1553ef
	mov word ptr [rbp - 108], bx
	mov qword ptr [rbp - 72], r13
	mov r13, r14
	mov r14, rsi
	lea rsi, [rbp - 108]
	mov edx, 2
	mov ebx, r8d
	mov rdi, qword ptr [r11 + 32]
	vzeroupper
	.byte 0x67,0xe8,0x8a,0xe6,0xff,0xff
	mov rsi, r14
	mov r14, r13
	mov r11, qword ptr [rbp - 80]
	mov r13, qword ptr [rbp - 72]
	mov rdi, qword ptr [rbp - 96]
	mov r8d, ebx
	mov qword ptr [r11 + 32], rax
.L1553ef:
	mov dword ptr [r11 + 8], 16182
	xor r10d, r10d
	xor ebx, ebx
.L1553fc:
	mov r10d, r10d
.L1553ff:
	sub esi, 1
	jb .L155bf0
	movzx eax, byte ptr [r12]
	lea rcx, [r10 + 8]
	inc r12
	shlx rax, rax, r10
	add rbx, rax
	cmp r10, 24
	mov r10, rcx
	jb .L1553ff
.L155425:
	mov rax, qword ptr [r11 + 48]
	test rax, rax
	je .L155432
	mov qword ptr [rax + 8], rbx
.L155432:
	test byte ptr [r11 + 25], 2
	je .L15547f
	test byte ptr [r11 + 16], 4
	je .L15547f
	mov dword ptr [rbp - 108], ebx
	mov qword ptr [rbp - 72], r13
	mov r13, r14
	mov r14, rsi
	lea rsi, [rbp - 108]
	mov edx, 4
	mov ebx, r8d
	mov rdi, qword ptr [r11 + 32]
	vzeroupper
	.byte 0x67,0xe8,0xfa,0xe5,0xff,0xff
	mov rsi, r14
	mov r14, r13
	mov r11, qword ptr [rbp - 80]
	mov r13, qword ptr [rbp - 72]
	mov rdi, qword ptr [rbp - 96]
	mov r8d, ebx
	mov qword ptr [r11 + 32], rax
.L15547f:
	mov dword ptr [r11 + 8], 16183
	xor r10d, r10d
	xor ebx, ebx
.L15548c:
	mov r10d, r10d
.L15548f:
	sub esi, 1
	jb .L155bf0
	movzx eax, byte ptr [r12]
	lea rcx, [r10 + 8]
	inc r12
	shlx rax, rax, r10
	add rbx, rax
	cmp r10, 8
	mov r10, rcx
	jb .L15548f
.L1554b5:
	mov rax, qword ptr [r11 + 48]
	test rax, rax
	je .L1554ce
	movzx ecx, bl
	mov dword ptr [rax + 16], ecx
	mov rcx, rbx
	shr rcx, 8
	mov dword ptr [rax + 20], ecx
.L1554ce:
	test byte ptr [r11 + 25], 2
	je .L15551c
	test byte ptr [r11 + 16], 4
	je .L15551c
	mov word ptr [rbp - 108], bx
	mov qword ptr [rbp - 72], r13
	mov r13, r14
	mov r14, rsi
	lea rsi, [rbp - 108]
	mov edx, 2
	mov ebx, r8d
	mov rdi, qword ptr [r11 + 32]
	vzeroupper
	.byte 0x67,0xe8,0x5d,0xe5,0xff,0xff
	mov rsi, r14
	mov r14, r13
	mov r11, qword ptr [rbp - 80]
	mov r13, qword ptr [rbp - 72]
	mov rdi, qword ptr [rbp - 96]
	mov r8d, ebx
	mov qword ptr [r11 + 32], rax
.L15551c:
	mov dword ptr [r11 + 8], 16184
	xor ebx, ebx
	mov r10d, 0
	mov ecx, 0
	mov eax, dword ptr [r11 + 24]
	test eax, 1024
	jne .L155556
.L15553c:
	mov rax, qword ptr [r11 + 48]
	test rax, rax
	je .L1555e1
	mov qword ptr [rax + 24], 0
	jmp .L1555e1
.L155556:
	mov r10d, r10d
.L155559:
	sub esi, 1
	jb .L155bf0
	movzx ecx, byte ptr [r12]
	lea rdx, [r10 + 8]
	inc r12
	shlx rcx, rcx, r10
	add rbx, rcx
	cmp r10, 8
	mov r10, rdx
	jb .L155559
.L15557f:
	mov dword ptr [r11 + 92], ebx
	mov rcx, qword ptr [r11 + 48]
	test rcx, rcx
	je .L15558f
	mov dword ptr [rcx + 32], ebx
.L15558f:
	test eax, 512
	je .L1555dd
	test byte ptr [r11 + 16], 4
	je .L1555dd
	mov word ptr [rbp - 108], bx
	mov qword ptr [rbp - 72], r13
	mov r13, r14
	mov r14, rsi
	lea rsi, [rbp - 108]
	mov edx, 2
	mov ebx, r8d
	mov rdi, qword ptr [r11 + 32]
	vzeroupper
	.byte 0x67,0xe8,0x9c,0xe4,0xff,0xff
	mov r11, qword ptr [rbp - 80]
	mov rsi, r14
	mov r14, r13
	mov r13, qword ptr [rbp - 72]
	mov rdi, qword ptr [rbp - 96]
	mov r8d, ebx
	mov qword ptr [r11 + 32], rax
.L1555dd:
	xor ebx, ebx
	xor ecx, ecx
.L1555e1:
	mov r10d, ecx
	mov dword ptr [r11 + 8], 16185
	mov ecx, dword ptr [r11 + 24]
	test ecx, 1024
	je .L1556dc
	mov edx, dword ptr [r11 + 92]
	mov r14, r15
	mov r15d, esi
	cmp edx, esi
	cmovb r15d, edx
	test r15d, r15d
	je .L1556ca
	mov dword ptr [rbp - 44], r8d
	mov r8, qword ptr [r11 + 48]
	mov qword ptr [rbp - 72], r13
	mov r13, rsi
	test r8, r8
	je .L155675
	mov rax, qword ptr [r8 + 24]
	test rax, rax
	je .L155675
	mov esi, dword ptr [r8 + 32]
	mov r8d, dword ptr [r8 + 36]
	sub esi, edx
	mov edx, r8d
	sub edx, esi
	jbe .L155675
	mov ecx, esi
	add esi, r15d
	mov qword ptr [rbp - 56], r10
	add rax, rcx
	cmp esi, r8d
	mov rsi, r12
	cmovbe edx, r15d
	mov rdi, rax
	vzeroupper
	call qword ptr [rip + memcpy_ptr]
	mov r11, qword ptr [rbp - 80]
	mov r10, qword ptr [rbp - 56]
	mov rdi, qword ptr [rbp - 96]
	mov ecx, dword ptr [r11 + 24]
.L155675:
	test ecx, 512
	je .L1556ab
	test byte ptr [r11 + 16], 4
	je .L1556ab
	mov rdi, qword ptr [r11 + 32]
	mov rsi, r12
	mov edx, r15d
	mov qword ptr [rbp - 56], r10
	vzeroupper
	.byte 0x67,0xe8,0xc5,0xe3,0xff,0xff
	mov r11, qword ptr [rbp - 80]
	mov r10, qword ptr [rbp - 56]
	mov rdi, qword ptr [rbp - 96]
	mov qword ptr [r11 + 32], rax
.L1556ab:
	mov edx, dword ptr [r11 + 92]
	mov rsi, r13
	mov r8d, dword ptr [rbp - 44]
	mov r13, qword ptr [rbp - 72]
	mov eax, r15d
	sub esi, r15d
	add r12, rax
	sub edx, r15d
	mov dword ptr [r11 + 92], edx
.L1556ca:
	mov r15, r14
	lea r14, [rip + jpt_15405F]
	test edx, edx
	jne .L155ccf
.L1556dc:
	mov dword ptr [r11 + 92], 0
	mov dword ptr [r11 + 8], 16186
	test byte ptr [r11 + 25], 8
	jne .L15570d
	mov rax, qword ptr [r11 + 48]
	test rax, rax
	je .L1557bd
	mov qword ptr [rax + 40], 0
	jmp .L1557bd
.L15570d:
	test esi, esi
	je .L155bf0
	mov r14d, esi
	xor r15d, r15d
	mov dword ptr [rbp - 44], r8d
	mov qword ptr [rbp - 72], r13
.L155723:
	movzx r13d, byte ptr [r12 + r15]
	mov rcx, qword ptr [r11 + 48]
	test rcx, rcx
	je .L15574e
	mov rax, qword ptr [rcx + 40]
	test rax, rax
	je .L15574e
	mov edx, dword ptr [r11 + 92]
	cmp edx, dword ptr [rcx + 48]
	jae .L15574e
	lea ecx, [rdx + 1]
	mov dword ptr [r11 + 92], ecx
	mov byte ptr [rax + rdx], r13b
.L15574e:
	inc r15
	test r13b, r13b
	je .L15575b
	cmp r15, r14
	jb .L155723
.L15575b:
	test byte ptr [r11 + 25], 2
	je .L155798
	test byte ptr [r11 + 16], 4
	je .L155798
	mov rdi, qword ptr [r11 + 32]
	mov qword ptr [rbp - 64], rsi
	mov rsi, r12
	mov edx, r15d
	mov qword ptr [rbp - 56], r10
	vzeroupper
	.byte 0x67,0xe8,0xdc,0xe2,0xff,0xff
	mov r11, qword ptr [rbp - 80]
	mov rsi, qword ptr [rbp - 64]
	mov r10, qword ptr [rbp - 56]
	mov rdi, qword ptr [rbp - 96]
	mov qword ptr [r11 + 32], rax
.L155798:
	test r13b, r13b
	jne .L155ca2
	sub r14, r15
	add r12, r15
	mov r15, qword ptr [rbp - 88]
	mov r13, qword ptr [rbp - 72]
	mov r8d, dword ptr [rbp - 44]
	mov esi, r14d
	lea r14, [rip + jpt_15405F]
.L1557bd:
	mov dword ptr [r11 + 92], 0
	mov dword ptr [r11 + 8], 16187
	test byte ptr [r11 + 25], 16
	jne .L1557ee
	mov rax, qword ptr [r11 + 48]
	test rax, rax
	je .L15589e
	mov qword ptr [rax + 56], 0
	jmp .L15589e
.L1557ee:
	test esi, esi
	je .L155bf0
	mov r14d, esi
	xor r15d, r15d
	mov dword ptr [rbp - 44], r8d
	mov qword ptr [rbp - 72], r13
.L155804:
	movzx r13d, byte ptr [r12 + r15]
	mov rcx, qword ptr [r11 + 48]
	test rcx, rcx
	je .L15582f
	mov rax, qword ptr [rcx + 56]
	test rax, rax
	je .L15582f
	mov edx, dword ptr [r11 + 92]
	cmp edx, dword ptr [rcx + 64]
	jae .L15582f
	lea ecx, [rdx + 1]
	mov dword ptr [r11 + 92], ecx
	mov byte ptr [rax + rdx], r13b
.L15582f:
	inc r15
	test r13b, r13b
	je .L15583c
	cmp r15, r14
	jb .L155804
.L15583c:
	test byte ptr [r11 + 25], 2
	je .L155879
	test byte ptr [r11 + 16], 4
	je .L155879
	mov rdi, qword ptr [r11 + 32]
	mov qword ptr [rbp - 64], rsi
	mov rsi, r12
	mov edx, r15d
	mov qword ptr [rbp - 56], r10
	vzeroupper
	.byte 0x67,0xe8,0xfb,0xe1,0xff,0xff
	mov r11, qword ptr [rbp - 80]
	mov rsi, qword ptr [rbp - 64]
	mov r10, qword ptr [rbp - 56]
	mov rdi, qword ptr [rbp - 96]
	mov qword ptr [r11 + 32], rax
.L155879:
	test r13b, r13b
	jne .L155ca2
	sub r14, r15
	add r12, r15
	mov r15, qword ptr [rbp - 88]
	mov r13, qword ptr [rbp - 72]
	mov r8d, dword ptr [rbp - 44]
	mov esi, r14d
	lea r14, [rip + jpt_15405F]
.L15589e:
	mov dword ptr [r11 + 8], 16188
	mov eax, dword ptr [r11 + 24]
	test eax, 512
	je .L1558f6
	cmp r10d, 15
	ja .L1558e0
	mov ecx, r10d
.L1558ba:
	sub esi, 1
	jb .L155bf7
	movzx edx, byte ptr [r12]
	lea r10, [rcx + 8]
	inc r12
	shlx rdx, rdx, rcx
	add rbx, rdx
	cmp rcx, 8
	mov rcx, r10
	jb .L1558ba
.L1558e0:
	test byte ptr [r11 + 16], 4
	je .L1558f1
	movzx ecx, word ptr [r11 + 32]
	cmp rbx, rcx
	jne .L155966
.L1558f1:
	xor ebx, ebx
	xor r10d, r10d
.L1558f6:
	mov qword ptr [rbp - 72], r13
	mov rcx, qword ptr [r11 + 48]
	mov r13d, r8d
	mov r14, r10
	mov qword ptr [rbp - 64], rsi
	test rcx, rcx
	je .L155921
	mov edx, 265
	bextr eax, eax, edx
	mov dword ptr [rcx + 68], eax
	mov dword ptr [rcx + 72], 1
.L155921:
	xor edi, edi
	xor esi, esi
	xor edx, edx
	vzeroupper
	.byte 0x67,0xe8,0x30,0xe1,0xff,0xff
	mov r11, qword ptr [rbp - 80]
	mov rdi, qword ptr [rbp - 96]
	mov r8d, r13d
	mov r13, qword ptr [rbp - 72]
	mov r10, r14
	mov qword ptr [r11 + 32], rax
	mov qword ptr [rdi + 96], rax
	mov dword ptr [r11 + 8], 16191
.L155952:
	mov rsi, qword ptr [rbp - 64]
	mov edx, dword ptr [r11 + 8]
	lea r14, [rip + jpt_15405F]
	jmp .L154049
.L155966:
	lea rax, [rip + aHeaderCrcMisma]
	jmp .L155a62
.L155972:
	lea rax, [rip + aInvalidLiteral_0]
	mov r8d, dword ptr [rbp - 44]
	mov qword ptr [rdi + 48], rax
	mov dword ptr [r11 + 8], 16209
	mov edx, dword ptr [r11 + 8]
	jmp .L154049
.L155992:
	vzeroupper
	.byte 0x67,0xe8,0xa5,0xd9,0xff,0xff
.L15599b:
	mov r11, qword ptr [rbp - 80]
	mov rdi, qword ptr [rbp - 96]
	mov r10, qword ptr [rbp - 56]
	mov r8d, dword ptr [rbp - 44]
	mov qword ptr [r11 + 32], rax
	mov qword ptr [rdi + 96], rax
	mov eax, dword ptr [r11 + 16]
	mov ecx, eax
	and ecx, 4
.L1559bc:
	mov rsi, r14
	test ecx, ecx
	je .L1559ec
	cmp dword ptr [r11 + 24], 0
	mov ecx, ebx
	lea r14, [rip + jpt_15405F]
	bswap ecx
	cmovne rcx, rbx
	cmp rcx, qword ptr [r11 + 32]
	jne .L155a77
	xor ebx, ebx
	xor r10d, r10d
	mov dword ptr [rbp - 104], r8d
	jmp .L1559fc
.L1559ec:
	xor ebx, ebx
	xor r10d, r10d
	mov dword ptr [rbp - 104], r8d
	lea r14, [rip + jpt_15405F]
.L1559fc:
	mov dword ptr [r11 + 8], 16207
.L155a04:
	test eax, eax
	je .L155cc0
	cmp dword ptr [r11 + 24], 0
	je .L155cc0
	cmp r10d, 31
	ja .L155a46
	mov ecx, r10d
.L155a20:
	sub esi, 1
	jb .L155bf7
	movzx edx, byte ptr [r12]
	lea r10, [rcx + 8]
	inc r12
	shlx rdx, rdx, rcx
	add rbx, rdx
	cmp rcx, 24
	mov rcx, r10
	jb .L155a20
.L155a46:
	test al, 4
	je .L155cbb
	mov eax, dword ptr [r11 + 40]
	cmp rbx, rax
	je .L155cbb
	lea rax, [rip + aIncorrectLengt]
.L155a62:
	mov qword ptr [rdi + 48], rax
	mov dword ptr [r11 + 8], 16209
	mov edx, dword ptr [r11 + 8]
	jmp .L154049
.L155a77:
	lea rax, [rip + aIncorrectDataC]
	mov dword ptr [rbp - 104], r8d
	mov qword ptr [rdi + 48], rax
	mov dword ptr [r11 + 8], 16209
	mov edx, dword ptr [r11 + 8]
	jmp .L154049
.L155a97:
	cmp dword ptr [rbp - 88], 6
	mov rdi, qword ptr [rbp - 96]
	mov r8d, dword ptr [rbp - 44]
	mov r10, qword ptr [rbp - 56]
	mov eax, dword ptr [rbp - 64]
	mov dword ptr [r14 + 8], 16199
	mov r11, r14
	lea r14, [rip + jpt_15405F]
	mov dword ptr [rbp - 100], 0
	jne .L15455f
	jmp .L155f91
.L155ace:
	mov ecx, ebx
	mov rax, r15
	mov r15, r13
	mov qword ptr [rbp - 64], rsi
	mov dword ptr [rbp - 44], r8d
	mov r13, rax
	and ecx, 15
	cmp ecx, 8
	jne .L155b67
	mov rax, rbx
	mov esi, dword ptr [r11 + 56]
	shr rax, 4
	mov ecx, eax
	and ecx, 15
	lea edx, [rcx + 8]
	test esi, esi
	jne .L155b09
	mov rsi, qword ptr [rbp - 80]
	mov dword ptr [rsi + 56], edx
	mov esi, edx
.L155b09:
	cmp ecx, 7
	ja .L155b84
	cmp edx, esi
	ja .L155b84
	mov r14, qword ptr [rbp - 80]
	mov eax, 256
	xor edi, edi
	xor esi, esi
	xor edx, edx
	shlx eax, eax, ecx
	mov dword ptr [r14 + 28], eax
	mov dword ptr [r14 + 24], 0
	vzeroupper
	.byte 0x67,0xe8,0x05,0xd8,0xff,0xff
	mov rdi, qword ptr [rbp - 96]
	mov qword ptr [r14 + 32], rax
	xor r10d, r10d
	mov r11, r14
	mov qword ptr [rdi + 96], rax
	xor eax, eax
	test ebx, 8192
	sete al
	xor ebx, ebx
	lea eax, [rax + rax + 16189]
	mov dword ptr [r14 + 8], eax
	jmp .L155ba6
.L155b67:
	mov rdi, qword ptr [rbp - 96]
	lea rax, [rip + aUnknownCompres_1]
	mov qword ptr [rdi + 48], rax
	jmp .L155b9e
.L155b78:
	lea rax, [rip + aInvalidBitLeng]
	jmp .L154e43
.L155b84:
	mov rdi, qword ptr [rbp - 96]
	mov r11, qword ptr [rbp - 80]
	lea rcx, [rip + aInvalidWindowS_0]
	add r10d, -4
	mov rbx, rax
	mov qword ptr [rdi + 48], rcx
.L155b9e:
	mov dword ptr [r11 + 8], 16209
.L155ba6:
	mov r8d, dword ptr [rbp - 44]
	mov rax, r13
	mov r13, r15
	mov r15, rax
	jmp .L154117
.L155bb8:
	lea rax, [rip + aInvalidBitLeng]
	mov r12, r15
	mov r15, qword ptr [rbp - 88]
	mov r8d, dword ptr [rbp - 44]
	mov esi, ecx
	mov qword ptr [rdi + 48], rax
	mov dword ptr [r11 + 8], 16209
	mov edx, dword ptr [r11 + 8]
	jmp .L154049
.L155be1:
	cmp dword ptr [rdi + 8], 0
	jne .L155ee2
	jmp .L153fad
.L155bf0:
	xor esi, esi
	jmp .L155ccf
.L155bf7:
	xor esi, esi
	mov r10d, ecx
	jmp .L155ccf
.L155c01:
	mov rcx, qword ptr [rbp - 64]
	mov r10, qword ptr [rbp - 56]
	mov eax, ecx
	lea r10d, [r10 + 8*rcx]
.L155c0f:
	mov r8d, dword ptr [rbp - 44]
	add r12, rax
	xor esi, esi
	jmp .L155ccf
.L155c1d:
	xor esi, esi
	mov r10d, eax
	jmp .L155ccf
.L155c27:
	mov r10, qword ptr [rbp - 56]
	mov r15, qword ptr [rbp - 88]
	mov r8d, dword ptr [rbp - 44]
	mov eax, r14d
	xor esi, esi
	add r12, rax
	lea r10d, [r10 + 8*r14]
	jmp .L155ccf
.L155c44:
	mov r8d, dword ptr [rbp - 44]
	mov r13, qword ptr [rbp - 72]
	xor esi, esi
	jmp .L155ccf
.L155c50:
	mov rcx, qword ptr [rbp - 64]
	mov r10, qword ptr [rbp - 56]
	mov r15, qword ptr [rbp - 88]
	mov r11, qword ptr [rbp - 80]
	xor esi, esi
	mov eax, ecx
	lea r10d, [r10 + 8*rcx]
	add r12, rax
	jmp .L155cac
.L155c6d:
	mov r14, qword ptr [rbp - 64]
	xor esi, esi
	mov r8d, r9d
	mov eax, r14d
	lea r10d, [r10 + 8*r14]
	add r12, rax
	jmp .L155ccf
.L155c82:
	lea r10d, [r10 + 8*r9]
	mov eax, r9d
	jmp .L155c0f
.L155c8b:
	mov r12, r15
	mov r11, qword ptr [rbp - 80]
	mov r15, qword ptr [rbp - 88]
	mov r10, qword ptr [rbp - 56]
	mov r8d, dword ptr [rbp - 44]
	xor esi, esi
	jmp .L155ccf
.L155ca2:
	add r12, r15
	sub esi, r15d
	mov r15, qword ptr [rbp - 88]
.L155cac:
	mov r13, qword ptr [rbp - 72]
	mov r8d, dword ptr [rbp - 44]
	jmp .L155ccf
.L155cb6:
	xor r8d, r8d
	jmp .L155ccf
.L155cbb:
	xor ebx, ebx
	xor r10d, r10d
.L155cc0:
	mov dword ptr [r11 + 8], 16208
	mov dword ptr [rbp - 100], 1
.L155ccf:
	mov qword ptr [rdi + 24], r13
	mov dword ptr [rdi + 32], r8d
	mov qword ptr [rdi], r12
	mov dword ptr [rdi + 8], esi
	mov qword ptr [r11 + 80], rbx
	mov dword ptr [r11 + 88], r10d
	cmp dword ptr [r11 + 60], 0
	je .L155db7
.L155cf0:
	mov rbx, qword ptr [rdi + 56]
	mov rax, qword ptr [rbx + 72]
	test rax, rax
	jne .L155d36
	movzx eax, byte ptr [rbx + 56]
	mov rdi, qword ptr [rdi + 80]
	mov r15, qword ptr [rbp - 96]
	mov ecx, 1
	mov edx, 1
	mov r14d, r8d
	shlx esi, ecx, eax
	vzeroupper
	call qword ptr [r15 + 64]
	mov rcx, qword ptr [rbp - 80]
	mov r8d, r14d
	mov qword ptr [rbx + 72], rax
	test rax, rax
	je .L155f29
.L155d36:
	mov ecx, dword ptr [rbp - 104]
	mov r14d, dword ptr [rbx + 60]
	mov r15d, ecx
	sub r15d, r8d
	test r14d, r14d
	jne .L155d62
	movzx ecx, byte ptr [rbx + 56]
	mov edx, 1
	shlx r14d, edx, ecx
	mov dword ptr [rbx + 60], r14d
	mov qword ptr [rbx + 64], 0
.L155d62:
	cmp r14d, r15d
	jbe .L155dde
	mov ecx, dword ptr [rbx + 68]
	mov r12d, r15d
	mov rsi, r13
	sub r14d, ecx
	cmp r14d, r15d
	cmovb r12d, r14d
	add rax, rcx
	mov ecx, r15d
	sub rsi, rcx
	mov rdi, rax
	mov rdx, r12
	vzeroupper
	call qword ptr [rip + memcpy_ptr]
	cmp r14d, r15d
	jae .L155ef7
	mov rdi, qword ptr [rbx + 72]
	sub r15d, r12d
	sub r13, r15
	mov rdx, r15
	mov rsi, r13
	call qword ptr [rip + memcpy_ptr]
	mov dword ptr [rbx + 68], r15d
	jmp .L155dfa
.L155db7:
	cmp dword ptr [rbp - 104], r8d
	je .L155e0c
	mov eax, dword ptr [r11 + 8]
	cmp eax, 16208
	ja .L155e0c
	cmp r15d, 4
	jne .L155cf0
	cmp eax, 16205
	ja .L155e0c
	jmp .L155cf0
.L155dde:
	mov edx, r14d
	mov rdi, rax
	sub r13, rdx
	mov rsi, r13
	vzeroupper
	call qword ptr [rip + memcpy_ptr]
	mov dword ptr [rbx + 68], 0
.L155dfa:
	mov eax, dword ptr [rbx + 60]
	mov rdi, qword ptr [rbp - 96]
	mov r11, qword ptr [rbp - 80]
	mov r15, qword ptr [rbp - 88]
.L155e09:
	mov dword ptr [rbx + 64], eax
.L155e0c:
	mov r13, r15
	mov r15d, dword ptr [rbp - 148]
	mov r12d, dword ptr [rbp - 104]
	mov r14d, dword ptr [rdi + 8]
	mov ebx, dword ptr [rdi + 32]
	mov eax, r15d
	mov edx, r12d
	sub eax, r14d
	sub edx, ebx
	add qword ptr [rdi + 16], rax
	add qword ptr [rdi + 40], rdx
	add qword ptr [r11 + 40], rdx
	test byte ptr [r11 + 16], 4
	je .L155e7a
	cmp r12d, ebx
	je .L155e7a
	mov rsi, qword ptr [rdi + 24]
	mov rdi, qword ptr [r11 + 32]
	sub rsi, rdx
	cmp dword ptr [r11 + 24], 0
	je .L155e61
	vzeroupper
	.byte 0x67,0xe8,0x01,0xdc,0xff,0xff
	jmp .L155e6a
.L155e61:
	vzeroupper
	.byte 0x67,0xe8,0xd6,0xd4,0xff,0xff
.L155e6a:
	mov r11, qword ptr [rbp - 80]
	mov rdi, qword ptr [rbp - 96]
	mov qword ptr [r11 + 32], rax
	mov qword ptr [rdi + 96], rax
.L155e7a:
	xor eax, eax
	cmp dword ptr [r11 + 12], 0
	mov ecx, dword ptr [r11 + 8]
	setne al
	xor edx, edx
	shl eax, 6
	add eax, dword ptr [r11 + 88]
	cmp ecx, 16191
	sete dl
	shl edx, 7
	cmp ecx, 16199
	sete sil
	cmp ecx, 16194
	sete cl
	xor r15d, r14d
	xor r12d, ebx
	or cl, sil
	movzx ecx, cl
	shl ecx, 8
	add ecx, edx
	mov edx, dword ptr [rbp - 100]
	add ecx, eax
	mov eax, 4294967291
	mov dword ptr [rdi + 88], ecx
	test edx, edx
	cmovne eax, edx
	or r12d, r15d
	cmove edx, eax
	cmp r13d, 4
	cmove edx, eax
	mov eax, edx
.L155ee2:
	add rsp, 152
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
.L155ef3:
	vzeroupper
	ret
.L155ef7:
	mov ecx, dword ptr [rbx + 68]
	mov edx, dword ptr [rbx + 60]
	mov eax, dword ptr [rbx + 64]
	mov rdi, qword ptr [rbp - 96]
	mov r11, qword ptr [rbp - 80]
	mov r15, qword ptr [rbp - 88]
	xor esi, esi
	add ecx, r12d
	cmp ecx, edx
	cmovne esi, ecx
	mov dword ptr [rbx + 68], esi
	cmp eax, edx
	jae .L155e0c
	add eax, r12d
	jmp .L155e09
.L155f29:
	mov dword ptr [rcx + 8], 16210
	mov eax, 4294967292
	jmp .L155ee2
.L155f37:
	mov qword ptr [rdi + 24], r13
	mov dword ptr [rdi + 32], r8d
	mov qword ptr [rdi], r12
	mov dword ptr [rdi + 8], esi
	mov qword ptr [r11 + 80], rbx
	mov dword ptr [r11 + 88], r10d
	mov eax, 2
	jmp .L155ee2
.L155f54:
	mov r8d, r15d
	mov r15, qword ptr [rbp - 88]
	jmp .L155ccf
	mov dword ptr [rbp - 100], 4294967293
	jmp .L155ccf
.L155f6c:
	mov eax, 4294967294
	jmp .L155ee2
.L155f76:
	mov r15, qword ptr [rbp - 88]
	xor ebx, ebx
	xor r10d, r10d
	jmp .L155ccf
.L155f84:
	shr rbx, 3
	add r10d, -3
	jmp .L155ccf
.L155f91:
	mov r12, r15
	mov r15, qword ptr [rbp - 88]
	mov esi, eax
	jmp .L155ccf
	int3
	.size inflate, . - inflate
.endif

// Frees a decompression stream.
.ifndef FROM_C_inflateEnd
	.section .text.inflateEnd,"ax",@progbits
	.globl inflateEnd
	.type inflateEnd,@function
inflateEnd:
	mov eax, 4294967294
	test rdi, rdi
	je .L155fc8
	cmp qword ptr [rdi + 64], 0
	je .L155fc8
	mov rdx, qword ptr [rdi + 72]
	test rdx, rdx
	je .L155fc8
	mov rsi, qword ptr [rdi + 56]
	test rsi, rsi
	je .L155fc8
	cmp qword ptr [rsi], rdi
	je .L155fc9
.L155fc8:
	ret
.L155fc9:
	mov ecx, 4294951116
	add ecx, dword ptr [rsi + 8]
	cmp ecx, 31
	ja .L155fc8
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rax, qword ptr [rsi + 72]
	test rax, rax
	je .L155fff
	mov rcx, qword ptr [rdi + 80]
	mov rbx, rdi
	mov rsi, rax
	mov rdi, rcx
	call rdx
	mov rsi, qword ptr [rbx + 56]
	mov rdx, qword ptr [rbx + 72]
	mov rdi, rbx
.L155fff:
	mov rax, qword ptr [rdi + 80]
	mov rbx, rdi
	mov rdi, rax
	call rdx
	xor eax, eax
	mov qword ptr [rbx + 56], 0
	add rsp, 8
	pop rbx
	pop rbp
	ret
	int3
	int3
	int3
	int3
	.size inflateEnd, . - inflateEnd
.endif

// Fast inner decoding loop.
.ifndef FROM_C_inflate_fast
	.section .text.inflate_fast,"ax",@progbits
	.globl inflate_fast
	.type inflate_fast,@function
inflate_fast:
	push rbp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 112
	mov rbx, qword ptr [rdi + 56]
	mov edx, dword ptr [rdi + 32]
	mov rbp, qword ptr [rdi + 24]
	mov r11d, esi
	mov r14d, dword ptr [rdi + 8]
	mov r8, qword ptr [rdi]
	not r11d
	mov r10d, dword ptr [rbx + 68]
	lea eax, [rbp + rdx]
	lea r9d, [rdx - 257]
	mov r13, qword ptr [rbx + 80]
	mov r15d, dword ptr [rbx + 88]
	add r14d, -5
	add r11d, eax
	add r14, r8
	add r9, rbp
	mov dword ptr [rsp - 20], r11d
	mov r11, qword ptr [rbx + 104]
	mov ecx, r10d
	mov qword ptr [rsp - 16], r10
	not ecx
	add ecx, eax
	mov eax, r10d
	sub ecx, esi
	and eax, -128
	mov dword ptr [rsp + 36], ecx
	mov ecx, esi
	mov rsi, rbp
	mov qword ptr [rsp + 72], rax
	sub ecx, edx
	mov edx, r10d
	sub rsi, rcx
	movzx ecx, byte ptr [rbx + 120]
	sub edx, eax
	mov qword ptr [rsp + 88], rsi
	mov esi, 4294967295
	mov dword ptr [rsp + 32], edx
	mov edx, dword ptr [rbx + 64]
	shlx r12d, esi, ecx
	movzx ecx, byte ptr [rbx + 124]
	mov dword ptr [rsp + 44], edx
	mov rdx, qword ptr [rbx + 72]
	not r12d
	shlx ecx, esi, ecx
	movabs rsi, 8589934464
	not ecx
	or rsi, 64
	add rax, rdx
	mov qword ptr [rsp - 48], rdx
	mov qword ptr [rsp + 104], rcx
	mov ecx, dword ptr [rbx + 60]
	mov qword ptr [rsp + 64], rsi
	mov rsi, qword ptr [rbx + 112]
	mov qword ptr [rsp + 48], rax
	lea rax, [rdx + 96]
	mov qword ptr [rsp + 24], rax
	lea rax, [rdx + 32]
	mov qword ptr [rsp + 56], rax
	mov qword ptr [rsp + 80], rcx
	add ecx, r10d
	mov qword ptr [rsp + 96], rsi
	mov dword ptr [rsp + 40], ecx
.L15611e:
	cmp r15d, 14
	ja .L156149
	movzx eax, byte ptr [r8]
	movzx ecx, byte ptr [r8 + 1]
	lea esi, [r15 + 8]
	add r8, 2
	shlx rax, rax, r15
	or r15d, 16
	add rax, r13
	shlx r13, rcx, rsi
	add r13, rax
.L156149:
	mov eax, r13d
	and eax, r12d
	movzx ecx, byte ptr [r11 + 4*rax + 1]
	lea rsi, [r11 + 4*rax]
	movzx eax, byte ptr [r11 + 4*rax]
	shrx r13, r13, rcx
	sub r15d, ecx
	test al, al
	je .L1561a2
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L156170:
	test al, 16
	jne .L1561c0
	test al, 64
	jne .L156d66
	movzx ecx, word ptr [rsi + 2]
	bzhi eax, r13d, eax
	lea rcx, [r11 + 4*rcx]
	movzx edx, byte ptr [rcx + 4*rax + 1]
	lea rsi, [rcx + 4*rax]
	movzx eax, byte ptr [rcx + 4*rax]
	shrx r13, r13, rdx
	sub r15d, edx
	test al, al
	jne .L156170
.L1561a2:
	movzx eax, byte ptr [rsi + 2]
	mov byte ptr [rbp], al
	inc rbp
	cmp r8, r14
	jb .L1568f1
	jmp .L156d98
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L1561c0:
	mov qword ptr [rsp - 56], r12
	movzx r12d, word ptr [rsi + 2]
	movzx eax, al
	mov qword ptr [rsp - 80], r9
	and eax, 15
	je .L1561ff
	cmp r15d, eax
	jae .L1561ef
	movzx ecx, byte ptr [r8]
	inc r8
	shlx rcx, rcx, r15
	add r15d, 8
	add r13, rcx
.L1561ef:
	bzhi ecx, r13d, eax
	shrx r13, r13, rax
	sub r15d, eax
	add r12d, ecx
.L1561ff:
	cmp r15d, 14
	ja .L156231
	movzx eax, byte ptr [r8]
	movzx ecx, byte ptr [r8 + 1]
	lea esi, [r15 + 8]
	add r8, 2
	mov qword ptr [rsp - 72], r8
	shlx rax, rax, r15
	or r15d, 16
	add rax, r13
	shlx r13, rcx, rsi
	add r13, rax
	jmp .L156236
.L156231:
	mov qword ptr [rsp - 72], r8
.L156236:
	mov eax, r13d
	and eax, dword ptr [rsp + 104]
	mov rsi, qword ptr [rsp + 96]
	movzx ecx, byte ptr [rsi + 4*rax + 1]
	movzx r8d, byte ptr [rsi + 4*rax]
	lea r9, [rsi + 4*rax]
	sub r15d, ecx
	shrx r13, r13, rcx
	mov r10d, r15d
	test r8b, 16
	jne .L1562a4
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L156270:
	test r8b, 64
	jne .L156d78
	movzx eax, word ptr [r9 + 2]
	bzhi ecx, r13d, r8d
	lea rax, [rsi + 4*rax]
	movzx edx, byte ptr [rax + 4*rcx + 1]
	movzx r8d, byte ptr [rax + 4*rcx]
	lea r9, [rax + 4*rcx]
	shrx r13, r13, rdx
	sub r10d, edx
	test r8b, 16
	je .L156270
.L1562a4:
	and r8d, 15
	mov qword ptr [rsp - 88], rbx
	mov qword ptr [rsp - 104], rdi
	mov qword ptr [rsp - 112], r14
	cmp r10d, r8d
	jae .L1562f3
	mov rdx, qword ptr [rsp - 72]
	lea r15d, [r10 + 8]
	movzx eax, byte ptr [rdx]
	shlx rcx, rax, r10
	add rcx, r13
	cmp r15d, r8d
	jae .L1562fb
	movzx eax, byte ptr [rdx + 1]
	add r10d, 16
	add rdx, 2
	mov qword ptr [rsp - 72], rdx
	shlx rax, rax, r15
	mov r15d, r10d
	add rcx, rax
	jmp .L156303
.L1562f3:
	mov r15d, r10d
	mov rcx, r13
	jmp .L156303
.L1562fb:
	inc rdx
	mov qword ptr [rsp - 72], rdx
.L156303:
	movzx r14d, word ptr [r9 + 2]
	mov eax, ebp
	sub eax, dword ptr [rsp + 88]
	bzhi r10d, ecx, r8d
	shrx r13, rcx, r8
	sub r15d, r8d
	lea edi, [r10 + r14]
	mov ebx, edi
	sub ebx, eax
	jbe .L156417
	mov rcx, qword ptr [rsp - 16]
	mov rdx, qword ptr [rsp - 48]
	cmp ebx, dword ptr [rsp + 44]
	jbe .L15634b
	mov rax, qword ptr [rsp - 88]
	cmp dword ptr [rax + 7144], 0
	jne .L156de4
.L15634b:
	test ecx, ecx
	je .L156750
	mov esi, ecx
	sub esi, ebx
	jae .L1567ce
	mov eax, dword ptr [rsp + 40]
	mov r9d, r12d
	mov esi, eax
	sub esi, ebx
	sub ebx, ecx
	lea r8, [rdx + rsi]
	sub r9d, ebx
	jbe .L156840
	add r10d, dword ptr [rsp + 36]
	mov dword ptr [rsp - 64], edi
	add r10d, r14d
	sub r10d, ebp
	cmp r10d, 63
	jb .L15639f
	mov rcx, rbp
	sub rcx, rdx
	sub rcx, rsi
	cmp rcx, 64
	jae .L156bb6
.L15639f:
	mov rdi, qword ptr [rsp - 104]
	mov r14, qword ptr [rsp - 112]
	xor r10d, r10d
	mov r12, rbp
.L1563af:
	mov ecx, ebx
	xor esi, esi
	xor eax, eax
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1563c0:
	movzx edx, byte ptr [r8 + rsi]
	dec rax
	mov byte ptr [r12 + rsi], dl
	inc rsi
	cmp ecx, esi
	jne .L1563c0
	sub r12, rax
	not rax
	mov rdx, r10
	add rdx, rax
	mov rax, qword ptr [rsp - 16]
	mov ecx, r9d
	sub r9d, eax
	jbe .L156c1d
.L1563f0:
	mov r8, rdx
	mov rdx, qword ptr [rsp + 72]
	mov rcx, qword ptr [rsp + 24]
	cmp eax, 128
	jae .L156c2d
	mov ecx, eax
	mov rax, qword ptr [rsp - 48]
	mov rbp, r12
	jmp .L156d1f
.L156417:
	mov eax, 2
	mov ecx, edi
	mov r8, rbp
	mov edx, 4294967293
	sub eax, r12d
	sub r8, rcx
	cmp eax, -2
	cmovae edx, eax
	add edx, r12d
	cmp edx, 189
	.byte 0x0f,0x83,0x7c,0x00,0x00,0x00
.L156441:
	mov rdi, qword ptr [rsp - 104]
.L156446:
	mov r14, qword ptr [rsp - 112]
.L15644b:
	xor eax, eax
	nop dword ptr [rax]
.L156450:
	movzx ecx, byte ptr [r8 + rax]
	add r12d, -3
	mov byte ptr [rbp + rax], cl
	movzx ecx, byte ptr [r8 + rax + 1]
	mov byte ptr [rbp + rax + 1], cl
	movzx ecx, byte ptr [r8 + rax + 2]
	mov byte ptr [rbp + rax + 2], cl
	add rax, 3
	cmp r12d, 2
	ja .L156450
	lea rcx, [rbp + rax - 3]
	add rbp, rax
	lea rsi, [r8 + rax]
	lea rax, [r8 + rax - 3]
	mov rdx, rbp
	mov r8, qword ptr [rsp - 72]
	test r12d, r12d
	je .L156748
.L15649d:
	movzx esi, byte ptr [rsi]
	mov byte ptr [rdx], sil
	cmp r12d, 2
	jne .L1567c2
	movzx eax, byte ptr [rax + 4]
	mov byte ptr [rcx + 4], al
	add rcx, 5
	jmp .L1567c6
	mov r10, rcx
	mov qword ptr [rsp - 8], rdx
	mov edx, 4294967293
	lea rdi, [rbp + 1]
	lea rbx, [rbp + 2]
	neg r10
	cmp eax, -2
	cmovb eax, edx
	mov edx, 2863311531
	add eax, r12d
	imul rax, rdx
	shr rax, 33
	lea rdx, [rax + 2*rax]
	lea rax, [rbp + rdx + 2]
	lea r9, [rbp + rdx + 1]
	lea r14, [rbp + rdx + 3]
	sub rdx, rcx
	lea rcx, [rbp + r10 + 1]
	cmp rbp, rax
	mov qword ptr [rsp + 8], rcx
	lea rcx, [rbp + rdx + 2]
	lea rsi, [rbp + rdx + 1]
	setb byte ptr [rsp - 113]
	cmp rdi, r9
	mov qword ptr [rsp - 40], rcx
	lea rcx, [rbp + r10 + 2]
	mov qword ptr [rsp - 32], rsi
	setb byte ptr [rsp + 16]
	cmp rbp, r14
	mov qword ptr [rsp - 64], rcx
	lea rcx, [rbp + rdx + 3]
	mov rdx, qword ptr [rsp + 8]
	setb byte ptr [rsp - 114]
	cmp rbx, r9
	mov qword ptr [rsp], rcx
	setb byte ptr [rsp - 115]
	cmp rbp, rsi
	mov rsi, qword ptr [rsp - 40]
	setb byte ptr [rsp - 116]
	cmp r8, r9
	setb byte ptr [rsp - 117]
	cmp rbp, rsi
	setb byte ptr [rsp - 118]
	cmp rdx, r9
	setb byte ptr [rsp - 119]
	cmp rbp, rcx
	mov rcx, qword ptr [rsp - 32]
	setb byte ptr [rsp - 120]
	cmp qword ptr [rsp - 64], r9
	mov r9, qword ptr [rsp]
	setb byte ptr [rsp - 121]
	cmp rdi, r14
	setb byte ptr [rsp - 122]
	cmp rbx, rax
	setb byte ptr [rsp - 123]
	cmp rdi, rcx
	setb byte ptr [rsp - 124]
	cmp r8, rax
	setb byte ptr [rsp - 125]
	cmp rdi, rsi
	setb byte ptr [rsp - 126]
	cmp rdx, rax
	setb byte ptr [rsp - 127]
	cmp rdi, r9
	mov rdi, qword ptr [rsp - 64]
	setb byte ptr [rsp - 89]
	cmp rdi, rax
	setb byte ptr [rsp - 90]
	cmp rbx, rcx
	setb byte ptr [rsp - 32]
	cmp r8, r14
	setb byte ptr [rsp - 91]
	cmp rbx, rsi
	setb byte ptr [rsp - 40]
	cmp rdx, r14
	setb al
	cmp rbx, r9
	setb sil
	cmp rdi, r14
	movzx edi, byte ptr [rsp + 16]
	setb cl
	test byte ptr [rsp - 113], dil
	jne .L156441
	movzx edx, byte ptr [rsp - 115]
	and byte ptr [rsp - 114], dl
	jne .L156441
	movzx edx, byte ptr [rsp - 117]
	mov rdi, qword ptr [rsp - 104]
	mov r14, qword ptr [rsp - 112]
	mov rbx, qword ptr [rsp - 8]
	and byte ptr [rsp - 116], dl
	jne .L15644b
	movzx edx, byte ptr [rsp - 119]
	and byte ptr [rsp - 118], dl
	jne .L15644b
	movzx edx, byte ptr [rsp - 121]
	and byte ptr [rsp - 120], dl
	jne .L15644b
	movzx edx, byte ptr [rsp - 123]
	and byte ptr [rsp - 122], dl
	jne .L15644b
	movzx edx, byte ptr [rsp - 125]
	and byte ptr [rsp - 124], dl
	jne .L15644b
	movzx edx, byte ptr [rsp - 127]
	and byte ptr [rsp - 126], dl
	jne .L15644b
	movzx edx, byte ptr [rsp - 90]
	and byte ptr [rsp - 89], dl
	jne .L15644b
	movzx edx, byte ptr [rsp - 91]
	and byte ptr [rsp - 32], dl
	jne .L15644b
	and byte ptr [rsp - 40], al
	jne .L15644b
	and sil, cl
	jne .L15644b
	mov eax, 2863311531
	mov r9, rdi
	mov r14, rbp
	imul rbx, rax
	shr rbx, 33
	inc ebx
	mov ecx, ebx
	and ecx, -32
	lea rax, [rcx + 2*rcx]
	lea edi, [rcx + 2*rcx]
	sub r12d, edi
	lea rdx, [rbp + rax]
	lea rsi, [r8 + rax]
	mov rdi, rcx
.L1566f0:
	vmovups ymm0, ymmword ptr [r14 + r10]
	vmovups ymm1, ymmword ptr [r14 + r10 + 32]
	vmovups ymm2, ymmword ptr [r14 + r10 + 64]
	vmovups ymmword ptr [r14 + 64], ymm2
	vmovups ymmword ptr [r14 + 32], ymm1
	vmovups ymmword ptr [r14], ymm0
	add r14, 96
	add rdi, -32
	jne .L1566f0
	cmp rcx, rbx
	jne .L156b2e
	mov r14, qword ptr [rsp - 112]
	lea rcx, [rbp + rax - 3]
	lea rax, [r8 + rax - 3]
	mov rdi, r9
	mov r8, qword ptr [rsp - 72]
	test r12d, r12d
	jne .L15649d
.L156748:
	mov rbp, rdx
	jmp .L1568d9
.L156750:
	mov rsi, qword ptr [rsp + 80]
	sub esi, ebx
	mov r9d, r12d
	lea r8, [rdx + rsi]
	sub r9d, ebx
	jbe .L156840
	add r10d, dword ptr [rsp - 20]
	mov edx, edi
	add r10d, r14d
	sub r10d, ebp
	cmp r10d, 127
	jb .L156795
	mov rax, qword ptr [rsp - 48]
	mov rcx, rbp
	add rax, rsi
	sub rcx, rax
	cmp rcx, 128
	jae .L156b3c
.L156795:
	mov rdi, qword ptr [rsp - 104]
	mov r14, qword ptr [rsp - 112]
	mov r12, rbp
.L1567a2:
	mov eax, ebx
	xor ecx, ecx
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L1567b0:
	movzx esi, byte ptr [r8 + rcx]
	mov byte ptr [r12 + rcx], sil
	inc rcx
	cmp eax, ecx
	jne .L1567b0
	jmp .L156830
.L1567c2:
	add rcx, 4
.L1567c6:
	mov rbp, rcx
	jmp .L1568d9
.L1567ce:
	mov r9d, r12d
	lea r8, [rdx + rsi]
	sub r9d, ebx
	jbe .L156840
	add r10d, dword ptr [rsp - 20]
	mov edx, edi
	add r10d, r14d
	sub r10d, ebp
	cmp r10d, 127
	jb .L156808
	mov rax, qword ptr [rsp - 48]
	mov rcx, rbp
	add rax, rsi
	sub rcx, rax
	cmp rcx, 128
	jae .L156c58
.L156808:
	mov rdi, qword ptr [rsp - 104]
	mov r14, qword ptr [rsp - 112]
	mov r12, rbp
.L156815:
	mov eax, ebx
	xor ecx, ecx
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L156820:
	movzx esi, byte ptr [r8 + rcx]
	mov byte ptr [r12 + rcx], sil
	inc rcx
	cmp eax, ecx
	jne .L156820
.L156830:
	add r12, rcx
.L156833:
	mov eax, edx
	mov r8, r12
	mov rbp, r12
	sub r8, rax
	jmp .L15684d
.L156840:
	mov rdi, qword ptr [rsp - 104]
	mov r14, qword ptr [rsp - 112]
	mov r9d, r12d
.L15684d:
	cmp r9d, 3
	jb .L1568a7
	lea eax, [r9 - 3]
	cmp eax, 93
	jae .L1568ff
.L156860:
	mov rbx, r8
	mov r12, rbp
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L156870:
	movzx eax, byte ptr [rbx]
	add r9d, -3
	mov byte ptr [r12], al
	movzx eax, byte ptr [rbx + 1]
	mov byte ptr [r12 + 1], al
	movzx eax, byte ptr [rbx + 2]
	add rbx, 3
	mov byte ptr [r12 + 2], al
	add r12, 3
	cmp r9d, 2
	ja .L156870
.L15689b:
	mov r8, qword ptr [rsp - 72]
	test r9d, r9d
	jne .L1568b7
	jmp .L1568d6
.L1568a7:
	mov r12, rbp
	mov rbx, r8
	mov r8, qword ptr [rsp - 72]
	test r9d, r9d
	je .L1568d6
.L1568b7:
	movzx eax, byte ptr [rbx]
	mov byte ptr [r12], al
	cmp r9d, 2
	jne .L1568d3
	movzx eax, byte ptr [rbx + 1]
	mov byte ptr [r12 + 1], al
	add r12, 2
	jmp .L1568d6
.L1568d3:
	inc r12
.L1568d6:
	mov rbp, r12
.L1568d9:
	mov rbx, qword ptr [rsp - 88]
	mov r9, qword ptr [rsp - 80]
	mov r12, qword ptr [rsp - 56]
	cmp r8, r14
	jae .L156d98
.L1568f1:
	cmp rbp, r9
	jb .L15611e
	jmp .L156d98
.L1568ff:
	mov ecx, 2863311531
	mov qword ptr [rsp - 40], rax
	lea rdi, [rbp + 1]
	lea rsi, [rbp + 2]
	lea rdx, [r8 + 1]
	imul rax, rcx
	lea rcx, [r8 + 2]
	mov qword ptr [rsp + 8], rdx
	mov qword ptr [rsp + 16], rcx
	shr rax, 33
	lea r14, [rax + 2*rax]
	lea r10, [rbp + r14 + 2]
	lea rax, [rbp + r14 + 1]
	lea rbx, [rbp + r14 + 3]
	lea r12, [r8 + r14 + 1]
	lea rcx, [r8 + r14 + 2]
	lea r14, [r8 + r14 + 3]
	cmp rbp, r10
	setb byte ptr [rsp - 64]
	cmp rdi, rax
	setb byte ptr [rsp - 113]
	cmp rbp, rbx
	setb byte ptr [rsp]
	cmp rsi, rax
	setb byte ptr [rsp - 32]
	cmp rbp, r12
	setb byte ptr [rsp - 114]
	cmp r8, rax
	setb byte ptr [rsp - 115]
	cmp rbp, rcx
	setb byte ptr [rsp - 116]
	cmp rdx, rax
	mov rdx, qword ptr [rsp + 16]
	setb byte ptr [rsp - 117]
	cmp rbp, r14
	setb byte ptr [rsp - 8]
	cmp rdx, rax
	mov rax, qword ptr [rsp + 8]
	setb byte ptr [rsp - 118]
	cmp rdi, rbx
	setb byte ptr [rsp - 119]
	cmp rsi, r10
	setb byte ptr [rsp - 120]
	cmp rdi, r12
	setb byte ptr [rsp - 121]
	cmp r8, r10
	setb byte ptr [rsp - 122]
	cmp rdi, rcx
	setb byte ptr [rsp - 123]
	cmp rax, r10
	setb byte ptr [rsp - 124]
	cmp rdi, r14
	setb byte ptr [rsp - 125]
	cmp rdx, r10
	setb byte ptr [rsp - 126]
	cmp rsi, r12
	setb r10b
	cmp r8, rbx
	setb byte ptr [rsp - 127]
	cmp rsi, rcx
	setb dil
	cmp rax, rbx
	setb r12b
	cmp rsi, r14
	setb sil
	cmp rdx, rbx
	movzx edx, byte ptr [rsp - 113]
	setb cl
	test byte ptr [rsp - 64], dl
	jne .L156d51
	movzx eax, byte ptr [rsp - 32]
	and byte ptr [rsp], al
	jne .L156d51
	movzx eax, byte ptr [rsp - 115]
	mov ebx, edi
	mov rdi, qword ptr [rsp - 104]
	mov r14, qword ptr [rsp - 112]
	mov rdx, qword ptr [rsp - 40]
	and byte ptr [rsp - 114], al
	jne .L156860
	movzx eax, byte ptr [rsp - 117]
	and byte ptr [rsp - 116], al
	jne .L156860
	movzx eax, byte ptr [rsp - 118]
	and byte ptr [rsp - 8], al
	jne .L156860
	movzx eax, byte ptr [rsp - 120]
	and byte ptr [rsp - 119], al
	jne .L156860
	movzx eax, byte ptr [rsp - 122]
	and byte ptr [rsp - 121], al
	jne .L156860
	movzx eax, byte ptr [rsp - 124]
	and byte ptr [rsp - 123], al
	jne .L156860
	movzx eax, byte ptr [rsp - 126]
	and byte ptr [rsp - 125], al
	jne .L156860
	and r10b, byte ptr [rsp - 127]
	jne .L156860
	and bl, r12b
	jne .L156860
	and sil, cl
	jne .L156860
	mov eax, 2863311531
	xor esi, esi
	imul rdx, rax
	shr rdx, 33
	inc edx
	mov eax, edx
	and eax, -32
	lea r12, [rax + 2*rax]
	lea ecx, [rax + 2*rax]
	lea rbx, [r8 + r12]
	sub r9d, ecx
	add r12, rbp
	mov rcx, rax
	.byte 0x66,0x90
.L156af0:
	vmovups ymm0, ymmword ptr [r8 + rsi]
	vmovups ymm1, ymmword ptr [r8 + rsi + 32]
	vmovups ymm2, ymmword ptr [r8 + rsi + 64]
	vmovups ymmword ptr [rbp + rsi + 64], ymm2
	vmovups ymmword ptr [rbp + rsi + 32], ymm1
	vmovups ymmword ptr [rbp + rsi], ymm0
	add rsi, 96
	add rcx, -32
	jne .L156af0
	cmp rax, rdx
	jne .L156870
	jmp .L15689b
.L156b2e:
	mov rbp, rdx
	mov r8, rsi
	mov rdi, r9
	jmp .L156446
.L156b3c:
	add rsi, qword ptr [rsp + 24]
	inc r10
	mov rdi, qword ptr [rsp - 104]
	mov r14, qword ptr [rsp - 112]
	xor ecx, ecx
	mov rax, r10
	and rax, -128
	lea r12, [rbp + rax]
	sub ebx, eax
	add r8, rax
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L156b70:
	vmovups ymm0, ymmword ptr [rsi + rcx - 96]
	vmovups ymm1, ymmword ptr [rsi + rcx - 64]
	vmovups ymm2, ymmword ptr [rsi + rcx - 32]
	vmovups ymm3, ymmword ptr [rsi + rcx]
	vmovups ymmword ptr [rbp + rcx], ymm0
	vmovups ymmword ptr [rbp + rcx + 32], ymm1
	vmovups ymmword ptr [rbp + rcx + 64], ymm2
	vmovups ymmword ptr [rbp + rcx + 96], ymm3
	sub rcx, -128
	cmp rax, rcx
	jne .L156b70
	cmp r10, rax
	jne .L1567a2
	jmp .L156833
.L156bb6:
	inc r10
	add rsi, qword ptr [rsp + 56]
	mov rdi, qword ptr [rsp - 104]
	mov r14, qword ptr [rsp - 112]
	xor eax, eax
	mov rdx, r10
	and rdx, qword ptr [rsp + 64]
	lea r12, [rbp + rdx]
	sub ebx, edx
	add r8, rdx
	.byte 0x0f,0x1f,0x40,0x00
.L156be0:
	vmovups ymm0, ymmword ptr [rsi + rax - 32]
	vmovups ymm1, ymmword ptr [rsi + rax]
	vmovups ymmword ptr [rbp + rax], ymm0
	vmovups ymmword ptr [rbp + rax + 32], ymm1
	add rax, 64
	cmp rdx, rax
	jne .L156be0
	cmp r10, rdx
	jne .L156cc6
	dec rdx
	mov rax, qword ptr [rsp - 16]
	mov ecx, r9d
	sub r9d, eax
	ja .L1563f0
.L156c1d:
	mov r8, qword ptr [rsp - 48]
	mov rbp, r12
	mov r9d, ecx
	jmp .L15684d
.L156c2d:
	mov rsi, qword ptr [rsp - 48]
	sub rbp, rsi
	lea rax, [rbp + r8 + 1]
	cmp rax, 128
	jae .L156cce
	mov rax, qword ptr [rsp - 16]
	mov rbp, r12
	mov ecx, eax
	mov rax, rsi
	jmp .L156d1f
.L156c58:
	add rsi, qword ptr [rsp + 24]
	inc r10
	mov rdi, qword ptr [rsp - 104]
	mov r14, qword ptr [rsp - 112]
	xor ecx, ecx
	mov rax, r10
	and rax, -128
	lea r12, [rbp + rax]
	sub ebx, eax
	add r8, rax
	nop dword ptr [rax]
.L156c80:
	vmovups ymm0, ymmword ptr [rsi + rcx - 96]
	vmovups ymm1, ymmword ptr [rsi + rcx - 64]
	vmovups ymm2, ymmword ptr [rsi + rcx - 32]
	vmovups ymm3, ymmword ptr [rsi + rcx]
	vmovups ymmword ptr [rbp + rcx], ymm0
	vmovups ymmword ptr [rbp + rcx + 32], ymm1
	vmovups ymmword ptr [rbp + rcx + 64], ymm2
	vmovups ymmword ptr [rbp + rcx + 96], ymm3
	sub rcx, -128
	cmp rax, rcx
	jne .L156c80
	cmp r10, rax
	jne .L156815
	jmp .L156833
.L156cc6:
	mov r10, rdx
	jmp .L1563af
.L156cce:
	lea rbp, [r12 + rdx]
	xor eax, eax
.L156cd4:
	vmovups ymm0, ymmword ptr [rcx + rax - 96]
	vmovups ymm1, ymmword ptr [rcx + rax - 64]
	vmovups ymm2, ymmword ptr [rcx + rax - 32]
	vmovups ymm3, ymmword ptr [rcx + rax]
	vmovups ymmword ptr [r12 + rax], ymm0
	vmovups ymmword ptr [r12 + rax + 32], ymm1
	vmovups ymmword ptr [r12 + rax + 64], ymm2
	vmovups ymmword ptr [r12 + rax + 96], ymm3
	sub rax, -128
	cmp rdx, rax
	jne .L156cd4
	mov ecx, dword ptr [rsp + 32]
	mov rax, qword ptr [rsp + 48]
	cmp rdx, qword ptr [rsp - 16]
	je .L156d42
.L156d1f:
	mov ecx, ecx
	xor esi, esi
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L156d30:
	movzx edx, byte ptr [rax + rsi]
	mov byte ptr [rbp + rsi], dl
	inc rsi
	cmp ecx, esi
	jne .L156d30
	add rbp, rsi
.L156d42:
	mov eax, dword ptr [rsp - 64]
	mov r8, rbp
	sub r8, rax
	jmp .L15684d
.L156d51:
	mov rdi, qword ptr [rsp - 104]
	mov r14, qword ptr [rsp - 112]
	mov rbx, r8
	mov r12, rbp
	jmp .L156870
.L156d66:
	mov ecx, 16191
	test al, 32
	jne .L156d95
	lea rax, [rip + aInvalidLiteral_0]
	jmp .L156d8c
.L156d78:
	mov r8, qword ptr [rsp - 72]
	mov r9, qword ptr [rsp - 80]
	mov r15d, r10d
	lea rax, [rip + aInvalidDistanc]
.L156d8c:
	mov ecx, 16209
	mov qword ptr [rdi + 48], rax
.L156d95:
	mov dword ptr [rbx + 8], ecx
.L156d98:
	mov eax, r15d
	sub r9d, ebp
	and r15d, 7
	shr eax, 3
	add r9d, 257
	sub r8, rax
	bzhi eax, r13d, r15d
	sub r14d, r8d
	mov qword ptr [rdi], r8
	mov qword ptr [rdi + 24], rbp
	add r14d, 5
	mov dword ptr [rdi + 8], r14d
	mov dword ptr [rdi + 32], r9d
	mov qword ptr [rbx + 80], rax
	mov dword ptr [rbx + 88], r15d
	add rsp, 112
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
.L156de4:
	mov rbx, qword ptr [rsp - 88]
	mov rdi, qword ptr [rsp - 104]
	mov r14, qword ptr [rsp - 112]
	mov r8, qword ptr [rsp - 72]
	mov r9, qword ptr [rsp - 80]
	lea rax, [rip + aInvalidDistanc_0]
	jmp .L156d8c
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size inflate_fast, . - inflate_fast
.endif

// Builds Huffman decoding tables.
.ifndef FROM_C_inflate_table
	.section .text.inflate_table,"ax",@progbits
	.globl inflate_table
	.type inflate_table,@function
inflate_table:
	push rbp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 56
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [rsp - 96], ymm0
	test edx, edx
	je .L156e7d
	mov eax, edx
	xor r10d, r10d
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L156e40:
	movzx r11d, word ptr [rsi + 2*r10]
	inc r10
	inc word ptr [rsp + 2*r11 - 96]
	cmp rax, r10
	jne .L156e40
	movzx ebp, word ptr [rsp - 66]
	mov r10d, dword ptr [r8]
	mov r11d, 15
	test bp, bp
	jne .L156f58
	cmp word ptr [rsp - 68], 0
	je .L156e88
.L156e72:
	mov r11d, 14
	jmp .L156f56
.L156e7d:
	mov r10d, dword ptr [r8]
	cmp word ptr [rsp - 68], 0
	jne .L156e72
.L156e88:
	cmp word ptr [rsp - 70], 0
	je .L156e9b
	mov r11d, 13
	jmp .L156f56
.L156e9b:
	cmp word ptr [rsp - 72], 0
	je .L156eae
	mov r11d, 12
	jmp .L156f56
.L156eae:
	cmp word ptr [rsp - 74], 0
	je .L156ec1
	mov r11d, 11
	jmp .L156f56
.L156ec1:
	cmp word ptr [rsp - 76], 0
	je .L156ed4
	mov r11d, 10
	jmp .L156f56
.L156ed4:
	cmp word ptr [rsp - 78], 0
	je .L156ee4
	mov r11d, 9
	jmp .L156f56
.L156ee4:
	cmp word ptr [rsp - 80], 0
	je .L156ef4
	mov r11d, 8
	jmp .L156f56
.L156ef4:
	cmp word ptr [rsp - 82], 0
	je .L156f04
	mov r11d, 7
	jmp .L156f56
.L156f04:
	cmp word ptr [rsp - 84], 0
	je .L156f14
	mov r11d, 6
	jmp .L156f56
.L156f14:
	cmp word ptr [rsp - 86], 0
	je .L156f24
	mov r11d, 5
	jmp .L156f56
.L156f24:
	cmp word ptr [rsp - 88], 0
	je .L156f34
	mov r11d, 4
	jmp .L156f56
.L156f34:
	cmp word ptr [rsp - 90], 0
	je .L156f44
	mov r11d, 3
	jmp .L156f56
.L156f44:
	cmp word ptr [rsp - 92], 0
	je .L15751e
	mov r11d, 2
.L156f56:
	xor ebp, ebp
.L156f58:
	cmp r10d, r11d
	mov eax, r11d
	mov ebx, 1
	cmovae r10d, r11d
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L156f70:
	cmp word ptr [rsp + 2*rbx - 96], 0
	jne .L156f87
	inc rbx
	cmp rax, rbx
	jne .L156f70
	mov r13b, 1
	mov ebx, eax
	jmp .L156f8a
.L156f87:
	mov r13b, 1
.L156f8a:
	movzx r14d, word ptr [rsp - 94]
	cmp r10d, ebx
	mov eax, 4294967295
	cmovbe r10d, ebx
	cmp r14d, 2
	ja .L15750c
	movzx r15d, word ptr [rsp - 92]
	lea r12d, [r15 + 2*r14]
	cmp r12d, 4
	ja .L15750c
	mov qword ptr [rsp + 40], r9
	movzx r9d, word ptr [rsp - 90]
	mov qword ptr [rsp + 32], rcx
	lea ecx, [r9 + 2*r12]
	cmp ecx, 8
	ja .L15750c
	movzx r12d, word ptr [rsp - 88]
	lea ecx, [r12 + 2*rcx]
	cmp ecx, 16
	ja .L15750c
	mov qword ptr [rsp - 24], r12
	movzx r12d, word ptr [rsp - 86]
	lea ecx, [r12 + 2*rcx]
	mov qword ptr [rsp - 120], r12
	cmp ecx, 32
	ja .L15750c
	movzx r12d, word ptr [rsp - 84]
	lea ecx, [r12 + 2*rcx]
	cmp ecx, 64
	ja .L15750c
	mov qword ptr [rsp - 32], r12
	movzx r12d, word ptr [rsp - 82]
	lea ecx, [r12 + 2*rcx]
	mov qword ptr [rsp - 104], r12
	cmp ecx, 128
	ja .L15750c
	movzx r12d, word ptr [rsp - 80]
	lea ecx, [r12 + 2*rcx]
	cmp ecx, 256
	ja .L15750c
	mov qword ptr [rsp - 112], r12
	movzx r12d, word ptr [rsp - 78]
	lea ecx, [r12 + 2*rcx]
	mov qword ptr [rsp - 8], r12
	cmp ecx, 512
	ja .L15750c
	movzx r12d, word ptr [rsp - 76]
	lea ecx, [r12 + 2*rcx]
	cmp ecx, 1024
	ja .L15750c
	mov qword ptr [rsp - 16], r12
	movzx r12d, word ptr [rsp - 74]
	lea ecx, [r12 + 2*rcx]
	mov qword ptr [rsp - 40], r12
	cmp ecx, 2048
	ja .L15750c
	movzx r12d, word ptr [rsp - 72]
	lea ecx, [r12 + 2*rcx]
	cmp ecx, 4096
	ja .L15750c
	mov qword ptr [rsp - 48], r12
	movzx r12d, word ptr [rsp - 70]
	lea ecx, [r12 + 2*rcx]
	mov qword ptr [rsp - 56], r12
	cmp ecx, 8192
	ja .L15750c
	movzx r12d, word ptr [rsp - 68]
	lea ecx, [r12 + 2*rcx]
	mov qword ptr [rsp + 48], r12
	cmp ecx, 16384
	ja .L15750c
	movzx ebp, bp
	lea ebp, [rbp + 2*rcx]
	cmp ebp, 32768
	ja .L15750c
	test edi, edi
	sete cl
	cmp ebp, 32768
	je .L157120
	or cl, r13b
	jne .L15750c
.L157120:
	mov rax, qword ptr [rsp - 24]
	add r15d, r14d
	mov rcx, qword ptr [rsp - 120]
	mov word ptr [rsp + 2], 0
	mov word ptr [rsp + 4], r14w
	mov rbp, qword ptr [rsp - 16]
	mov r13, qword ptr [rsp - 40]
	mov r12, qword ptr [rsp + 48]
	mov r14, qword ptr [rsp + 40]
	add r9d, r15d
	mov word ptr [rsp + 6], r15w
	mov word ptr [rsp + 8], r9w
	add eax, r9d
	mov qword ptr [rsp - 24], rax
	add ecx, eax
	mov rax, qword ptr [rsp - 32]
	mov r9, qword ptr [rsp - 24]
	mov qword ptr [rsp - 120], rcx
	add eax, ecx
	mov rcx, qword ptr [rsp - 104]
	mov word ptr [rsp + 10], r9w
	mov r9, qword ptr [rsp - 120]
	mov qword ptr [rsp - 32], rax
	add ecx, eax
	mov rax, qword ptr [rsp - 112]
	mov word ptr [rsp + 12], r9w
	mov r9, qword ptr [rsp - 32]
	mov qword ptr [rsp - 104], rcx
	add eax, ecx
	mov rcx, qword ptr [rsp - 8]
	mov word ptr [rsp + 14], r9w
	mov r9, qword ptr [rsp - 104]
	mov qword ptr [rsp - 112], rax
	add ecx, eax
	mov rax, qword ptr [rsp - 56]
	mov word ptr [rsp + 16], r9w
	mov r9, qword ptr [rsp - 112]
	add ebp, ecx
	mov qword ptr [rsp - 8], rcx
	mov rcx, qword ptr [rsp - 48]
	add r13d, ebp
	mov word ptr [rsp + 18], r9w
	mov r9, qword ptr [rsp - 8]
	add ecx, r13d
	add eax, ecx
	add r12d, eax
	mov word ptr [rsp + 20], r9w
	mov word ptr [rsp + 22], bp
	mov word ptr [rsp + 24], r13w
	mov word ptr [rsp + 26], cx
	mov word ptr [rsp + 28], ax
	mov word ptr [rsp + 30], r12w
	test edx, edx
	je .L15723f
	mov eax, edx
	xor ecx, ecx
	jmp .L157222
.L15721a:
	inc rcx
	cmp rax, rcx
	je .L15723f
.L157222:
	movzx edx, word ptr [rsi + 2*rcx]
	test rdx, rdx
	je .L15721a
	movzx r9d, word ptr [rsp + 2*rdx]
	lea ebp, [r9 + 1]
	mov word ptr [rsp + 2*rdx], bp
	mov word ptr [r14 + 2*r9], cx
	jmp .L15721a
.L15723f:
	cmp edi, 2
	je .L15729f
	cmp edi, 1
	je .L157260
	test edi, edi
	jne .L1572d7
	xor eax, eax
	mov dword ptr [rsp - 104], 20
	jmp .L1572e1
.L157260:
	mov eax, 1
	cmp r10d, 9
	ja .L15750c
	mov al, 1
	mov dword ptr [rsp - 104], 257
	mov qword ptr [rsp - 48], rax
	lea rax, [rip + zlib_data_349bf70]
	mov qword ptr [rsp - 40], rax
	lea rax, [rip + zlib_data_349bf30]
	mov qword ptr [rsp - 112], rax
	xor eax, eax
	mov qword ptr [rsp - 56], rax
	jmp .L1572fb
.L15729f:
	mov eax, 1
	cmp r10d, 9
	ja .L15750c
	lea rax, [rip + zlib_data_349bff0]
	lea rcx, [rip + zlib_data_349bfb0]
	mov dword ptr [rsp - 104], 0
	mov qword ptr [rsp - 40], rax
	mov al, 1
	mov qword ptr [rsp - 112], rcx
	mov qword ptr [rsp - 56], rax
	jmp .L1572f4
.L1572d7:
	xor eax, eax
	mov dword ptr [rsp - 104], 0
.L1572e1:
	mov qword ptr [rsp - 56], rax
	xor eax, eax
	mov qword ptr [rsp - 112], rax
	xor eax, eax
	mov qword ptr [rsp - 40], rax
.L1572f4:
	xor eax, eax
	mov qword ptr [rsp - 48], rax
.L1572fb:
	mov rcx, qword ptr [rsp + 32]
	mov eax, 1
	xor r15d, r15d
	mov r9d, r10d
	xor r14d, r14d
	mov dword ptr [rsp - 120], 0
	mov dword ptr [rsp - 32], 4294967295
	shlx eax, eax, r10d
	mov dword ptr [rsp - 16], eax
	mov eax, 4294967295
	bzhi eax, eax, r10d
	mov r13, qword ptr [rcx]
	mov dword ptr [rsp - 8], eax
.L157338:
	mov rdx, qword ptr [rsp + 40]
	mov eax, 1
	shlx eax, eax, r9d
	mov dword ptr [rsp - 24], eax
.L15734b:
	mov eax, r15d
	movzx edi, word ptr [rdx + 2*rax]
	mov edx, dword ptr [rsp - 104]
	movzx ecx, di
	lea eax, [rcx + 1]
	cmp eax, edx
	jae .L157364
	xor eax, eax
	jmp .L157380
.L157364:
	sub ecx, edx
	jae .L15736e
	mov al, 96
	xor edi, edi
	jmp .L157380
.L15736e:
	mov rax, qword ptr [rsp - 40]
	mov rdx, qword ptr [rsp - 112]
	movzx edi, word ptr [rdx + 2*rcx]
	movzx eax, byte ptr [rax + 2*rcx]
.L157380:
	mov r9d, dword ptr [rsp - 120]
	mov ebp, dword ptr [rsp - 24]
	mov ecx, ebx
	mov edx, 4294967295
	sub ecx, r9d
	mov ebp, ebp
	shlx r12d, edx, ecx
	shrx edx, r14d, r9d
	add edx, r12d
.L1573a2:
	lea r9d, [rdx + rbp]
	add ebp, r12d
	mov byte ptr [r13 + 4*r9], al
	mov byte ptr [r13 + 4*r9 + 1], cl
	mov word ptr [r13 + 4*r9 + 2], di
	jne .L1573a2
	lea eax, [rbx - 1]
	mov edx, 1
	shlx edx, edx, eax
.L1573c8:
	mov eax, edx
	shr edx
	test eax, r14d
	jne .L1573c8
	lea edx, [rax - 1]
	and edx, r14d
	add edx, eax
	cmp eax, 1
	mov eax, 0
	mov r14d, edx
	mov rdx, qword ptr [rsp + 40]
	cmovb r14d, eax
	mov eax, ebx
	inc r15d
	dec word ptr [rsp + 2*rax - 96]
	jne .L15740d
	cmp ebx, r11d
	je .L1574dc
	mov eax, r15d
	movzx eax, word ptr [rdx + 2*rax]
	movzx ebx, word ptr [rsi + 2*rax]
.L15740d:
	cmp ebx, r10d
	jbe .L15734b
	mov ecx, r14d
	and ecx, dword ptr [rsp - 8]
	cmp ecx, dword ptr [rsp - 32]
	je .L15734b
	mov eax, dword ptr [rsp - 120]
	mov r9d, ebx
	test eax, eax
	cmove eax, r10d
	mov dword ptr [rsp - 120], eax
	sub r9d, eax
	mov eax, 1
	shlx eax, eax, r9d
	cmp ebx, r11d
	jae .L15747b
	mov r9d, r11d
	sub r9d, dword ptr [rsp - 120]
	mov edi, ebx
.L157454:
	mov edx, edi
	movzx edx, word ptr [rsp + 2*rdx - 96]
	sub eax, edx
	jle .L15746a
	add eax, eax
	inc edi
	cmp edi, r11d
	jb .L157454
	jmp .L157471
.L15746a:
	sub edi, dword ptr [rsp - 120]
	mov r9d, edi
.L157471:
	mov eax, 1
	shlx eax, eax, r9d
.L15747b:
	mov edx, dword ptr [rsp - 16]
	add edx, eax
	mov eax, 1
	cmp edx, 853
	mov dword ptr [rsp - 16], edx
	setae dil
	cmp edx, 593
	setae dl
	test byte ptr [rsp - 48], dil
	jne .L15750c
	and dl, byte ptr [rsp - 56]
	jne .L15750c
	mov eax, dword ptr [rsp - 24]
	mov rdx, qword ptr [rsp + 32]
	mov dword ptr [rsp - 32], ecx
	lea r13, [r13 + 4*rax]
	mov rax, qword ptr [rdx]
	mov edx, ecx
	mov edi, r13d
	sub edi, eax
	mov byte ptr [rax + 4*rdx], r9b
	mov byte ptr [rax + 4*rdx + 1], r10b
	shr edi, 2
	mov word ptr [rax + 4*rdx + 2], di
	jmp .L157338
.L1574dc:
	test r14d, r14d
	je .L1574f7
	mov eax, r14d
	mov byte ptr [r13 + 4*rax], 64
	mov byte ptr [r13 + 4*rax + 1], cl
	mov word ptr [r13 + 4*rax + 2], 0
.L1574f7:
	mov eax, dword ptr [rsp - 16]
	mov rcx, qword ptr [rsp + 32]
	shl rax, 2
	add qword ptr [rcx], rax
.L157507:
	xor eax, eax
	mov dword ptr [r8], r10d
.L15750c:
	add rsp, 56
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
.L15751e:
	cmp word ptr [rsp - 94], 0
	je .L157546
	xor eax, eax
	test r10d, r10d
	mov r11d, 1
	mov ebx, 1
	setne al
	xor r13d, r13d
	xor ebp, ebp
	mov r10d, eax
	jmp .L156f8a
.L157546:
	mov rax, qword ptr [rcx]
	mov rdx, rcx
	mov r10d, 1
	lea rcx, [rax + 4]
	mov qword ptr [rdx], rcx
	mov dword ptr [rax], 320
	mov rax, qword ptr [rdx]
	lea rcx, [rax + 4]
	mov qword ptr [rdx], rcx
	mov dword ptr [rax], 320
	jmp .L157507
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size inflate_table, . - inflate_table
.endif

// Selects the fixed Huffman tables.
.ifndef FROM_C_inflate_fixed
	.section .text.inflate_fixed,"ax",@progbits
	.globl inflate_fixed
	.type inflate_fixed,@function
inflate_fixed:
	lea rax, [rip + zlib_data_349c030]
	movabs rdx, 21474836489
	lea rcx, [rip + zlib_data_349c830]
	mov qword ptr [rdi + 104], rax
	mov qword ptr [rdi + 120], rdx
	mov qword ptr [rdi + 112], rcx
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
	.size inflate_fixed, . - inflate_fixed
.endif

// Default zlib allocator.
.ifndef FROM_C_zcalloc
	.section .text.zcalloc,"ax",@progbits
	.globl zcalloc
	.type zcalloc,@function
zcalloc:
	mov edi, esi
	imul edi, edx
	jmp qword ptr [rip + malloc_ptr]
	int3
	int3
	int3
	int3
	int3
	.size zcalloc, . - zcalloc
.endif

// Default zlib release function.
.ifndef FROM_C_zcfree
	.section .text.zcfree,"ax",@progbits
	.globl zcfree
	.type zcfree,@function
zcfree:
	mov rdi, rsi
	jmp qword ptr [rip + free_ptr]
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size zcfree, . - zcfree
.endif
