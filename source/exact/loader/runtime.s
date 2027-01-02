// The exact code of loader/runtime.c, function by function. Assembled, it is byte for byte what the original has.
	.include "loader/names.inc"
	.intel_syntax noprefix

// Unsure: handler that only stores the low 32 bits of a value into a global.
.ifndef FROM_C_store_return_value_global
	.section .text.store_return_value_global,"ax",@progbits
	.globl store_return_value_global
	.type store_return_value_global,@function
store_return_value_global:
	.globl inside_0
inside_0:
	mov qword ptr [rip + runtime_long_3554014], rsp
	and rsp, -16
	call start_payload
	mov rsp, qword ptr [rip + runtime_long_3554014]
	ret
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size store_return_value_global, . - store_return_value_global
.endif

// Empty function.
.ifndef FROM_C_do_nothing
	.section .text.do_nothing,"ax",@progbits
	.globl do_nothing
	.type do_nothing,@function
do_nothing:
	ret
	int3
	.size do_nothing, . - do_nothing
.endif

// Hashes a symbol name and encodes it as the 11 character NID string.
.ifndef FROM_C_compute_symbol_nid
	.section .text.compute_symbol_nid,"ax",@progbits
	.globl compute_symbol_nid
	.type compute_symbol_nid,@function
compute_symbol_nid:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 136
	mov rbx, rsi
	mov r14, rdi
	vmovaps xmm0, xmmword ptr [rip + runtime_block_ab6340]
	vmovups xmmword ptr [rbp - 132], xmm0
	mov eax, 3285377520
	mov qword ptr [rbp - 116], rax
	mov dword ptr [rbp - 108], 0
	mov r12, -1
	mov eax, 4294967288
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L8e0:
	add eax, 8
	cmp byte ptr [r14 + r12 + 1], 0
	lea r12, [r12 + 1]
	jne .L8e0
	mov dword ptr [rbp - 112], eax
	mov rax, r12
	shr rax, 29
	add dword ptr [rbp - 108], eax
	cmp r12, 64
	jb .L971
	lea rsi, [rbp - 104]
	xor eax, eax
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L910:
	movzx ecx, byte ptr [r14 + rax]
	mov byte ptr [rbp + rax - 104], cl
	inc rax
	cmp rax, 64
	jne .L910
	lea rdi, [rbp - 132]
	call sha1_transform_block
	mov r13d, 64
	cmp r12, 128
	jb .L974
	mov r13d, 191
	lea r15, [rbp - 132]
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L950:
	lea esi, [r13 - 127]
	add rsi, r14
	mov rdi, r15
	call sha1_transform_block
	mov eax, r13d
	add r13d, 64
	cmp r12, rax
	ja .L950
	add r13d, -127
	jmp .L974
.L971:
	xor r13d, r13d
.L974:
	sub r12, r13
	je .L991
	add r14, r13
	xor eax, eax
	.byte 0x66,0x90
.L980:
	movzx ecx, byte ptr [r14 + rax]
	mov byte ptr [rbp + rax - 104], cl
	inc rax
	cmp r12, rax
	jne .L980
.L991:
	mov eax, dword ptr [rbp - 112]
	mov ecx, eax
	shr ecx, 7
	lea edx, [rax + 128]
	mov dword ptr [rbp - 112], edx
	cmp ecx, 33554431
	jb .L9ad
	inc dword ptr [rbp - 108]
.L9ad:
	mov ecx, 1539
	bextr eax, eax, ecx
	cmp eax, 48
	jb .La06
	lea rsi, [rbp - 104]
	lea rcx, [rbp + rax - 104]
	mov r14d, 64
	sub r14d, eax
	xor eax, eax
	lea rdx, [rip + runtime_data_ab8670]
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L9e0:
	movzx edi, byte ptr [rax + rdx]
	mov byte ptr [rcx + rax], dil
	inc rax
	cmp r14, rax
	jne .L9e0
	lea rdi, [rbp - 132]
	call sha1_transform_block
	xor eax, eax
	cmp r14d, 16
	jne .La0f
	jmp .La3a
.La06:
	xor r14d, r14d
	cmp r14d, 16
	je .La3a
.La0f:
	lea rax, [rbp + rax - 104]
	xor ecx, ecx
	lea rdx, [rip + runtime_data_ab8670]
	nop dword ptr [rax]
.La20:
	lea rsi, [r14 + rcx]
	movzx esi, byte ptr [rdx + rsi]
	mov byte ptr [rax + rcx], sil
	lea rsi, [r14 + rcx + 1]
	inc rcx
	cmp rsi, 16
	jne .La20
.La3a:
	mov eax, dword ptr [rbp - 112]
	mov ecx, dword ptr [rbp - 108]
	xor edx, edx
	xor esi, esi
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.La50:
	cmp rsi, 4
	mov edi, eax
	cmovb edi, ecx
	mov r8d, edx
	not r8b
	and r8b, 24
	shrx edi, edi, r8d
	mov byte ptr [rbp + rsi - 168], dil
	inc rsi
	add edx, 8
	cmp rsi, 8
	jne .La50
	mov eax, dword ptr [rbp - 112]
	mov ecx, eax
	shr ecx, 3
	lea edx, [rax + 8]
	mov dword ptr [rbp - 112], edx
	cmp ecx, 536870911
	jb .La95
	inc dword ptr [rbp - 108]
.La95:
	mov ecx, 1539
	bextr r14d, eax, ecx
	cmp r14d, 63
	jne .Lac5
	lea rsi, [rbp - 104]
	mov byte ptr [rbp + r14 - 104], -128
	lea rdi, [rbp - 132]
	call sha1_transform_block
	xor eax, eax
	cmp r14d, 63
	jne .Lace
	jmp .Lad3
.Lac5:
	mov rax, r14
	cmp r14d, 63
	je .Lad3
.Lace:
	mov byte ptr [rbp + rax - 104], -128
.Lad3:
	mov eax, dword ptr [rbp - 112]
	mov ecx, eax
	and ecx, 504
	cmp ecx, 448
	jne .Lc21
.Laea:
	sub eax, -64
	mov dword ptr [rbp - 112], eax
	jb .Laf5
	inc dword ptr [rbp - 108]
.Laf5:
	xor eax, eax
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lb00:
	movzx ecx, byte ptr [rbp + rax - 168]
	mov byte ptr [rbp + rax - 48], cl
	inc rax
	cmp rax, 8
	jne .Lb00
	lea rsi, [rbp - 104]
	lea rdi, [rbp - 132]
	call sha1_transform_block
	xor eax, eax
	xor ecx, ecx
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.Lb30:
	mov edx, ecx
	and edx, -4
	lea rdx, [rbp + rdx - 132]
	mov esi, eax
	not esi
	and esi, 24
	shr esi, 3
	movzx edx, byte ptr [rsi + rdx]
	mov byte ptr [rbp + rcx - 160], dl
	inc rcx
	add eax, 8
	cmp rcx, 20
	jne .Lb30
	mov rax, qword ptr [rbp - 160]
	movbe qword ptr [rbp - 160], rax
	xor eax, eax
.Lb70:
	mov byte ptr [rbp + rax - 152], 0
	inc rax
	cmp rax, 8
	jne .Lb70
	mov rax, -4
	lea rcx, [rbp - 158]
	lea rdx, [rip + aAbcdefghijklmn]
	mov esi, 1548
	mov edi, 1542
.Lba0:
	movzx r8d, byte ptr [rcx - 2]
	movzx r9d, byte ptr [rcx - 1]
	movzx r10d, byte ptr [rcx]
	mov r11d, r8d
	shl r11d, 16
	shl r9d, 8
	lea r14d, [r9 + r10]
	bextr r14d, r14d, edi
	or r9d, r11d
	bextr r9d, r9d, esi
	shr r8d, 2
	movzx r8d, byte ptr [r8 + rdx]
	mov byte ptr [rbx + rax + 4], r8b
	movzx r8d, byte ptr [r9 + rdx]
	mov byte ptr [rbx + rax + 5], r8b
	movzx r8d, byte ptr [r14 + rdx]
	mov byte ptr [rbx + rax + 6], r8b
	and r10d, 63
	movzx r8d, byte ptr [r10 + rdx]
	mov byte ptr [rbx + rax + 7], r8b
	add rax, 4
	add rcx, 3
	cmp rax, 7
	jb .Lba0
	mov byte ptr [rbx + 11], 0
	mov rax, rbx
	add rsp, 136
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.Lc21:
	lea r14, [rbp - 104]
	mov r12d, 1539
	lea r15, [rbp - 132]
	jmp .Lc57
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lc40:
	mov eax, dword ptr [rbp - 112]
	mov ecx, eax
	and ecx, 504
	cmp ecx, 448
	je .Laea
.Lc57:
	mov ecx, eax
	sub ecx, -8
	mov dword ptr [rbp - 112], ecx
	jb .Lc64
	inc dword ptr [rbp - 108]
.Lc64:
	bextr r13d, eax, r12d
	cmp r13d, 63
	jne .Lc90
	mov byte ptr [rbp + r13 - 104], 0
	mov rdi, r15
	mov rsi, r14
	call sha1_transform_block
	xor eax, eax
	cmp r13d, 63
	je .Lc40
	jmp .Lc99
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.Lc90:
	mov rax, r13
	cmp r13d, 63
	je .Lc40
.Lc99:
	mov byte ptr [rbp + rax - 104], 0
	jmp .Lc40
	.size compute_symbol_nid, . - compute_symbol_nid
.endif

// SHA-1 compression of one 64 byte block into the five state words.
.ifndef FROM_C_sha1_transform_block
	.section .text.sha1_transform_block,"ax",@progbits
	.globl sha1_transform_block
	.type sha1_transform_block,@function
sha1_transform_block:
	push rbp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 72
	mov r11d, dword ptr [rdi]
	mov r10d, dword ptr [rdi + 4]
	mov r9d, dword ptr [rdi + 8]
	mov r8d, dword ptr [rdi + 12]
	mov qword ptr [rsp + 64], rdi
	mov edx, dword ptr [rdi + 16]
	xor eax, eax
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lcd0:
	mov ecx, dword ptr [rsi + 4*rax]
	movbe dword ptr [rsp + 4*rax - 48], ecx
	inc rax
	cmp rax, 16
	jne .Lcd0
	andn eax, r10d, r8d
	mov ecx, r9d
	and ecx, r10d
	or ecx, eax
	rorx eax, r11d, 27
	add eax, edx
	add eax, ecx
	mov edi, dword ptr [rsp - 48]
	mov esi, dword ptr [rsp - 44]
	mov dword ptr [rsp - 92], esi
	lea ecx, [rdi + rax + 1518500249]
	mov dword ptr [rsp + 36], edx
	rorx edx, r10d, 2
	andn eax, r11d, r9d
	mov ebx, r8d
	mov dword ptr [rsp + 32], r8d
	mov r8d, edx
	and r8d, r11d
	or r8d, eax
	rorx eax, ecx, 27
	add r8d, ebx
	add r8d, esi
	lea r8d, [rax + r8 + 1518500249]
	rorx eax, r11d, 2
	mov r14, r9
	mov qword ptr [rsp + 48], r9
	andn r9d, ecx, edx
	mov qword ptr [rsp + 56], r10
	mov r10d, eax
	and r10d, ecx
	or r10d, r9d
	mov ebx, dword ptr [rsp - 40]
	add r10d, r14d
	add r10d, ebx
	rorx r9d, r8d, 27
	lea r9d, [r9 + r10 + 1518500249]
	rorx ecx, ecx, 2
	mov r10d, ecx
	and r10d, r8d
	mov qword ptr [rsp + 40], r11
	andn r11d, r8d, eax
	or r10d, r11d
	mov r13d, dword ptr [rsp - 36]
	add edx, r13d
	add edx, r10d
	rorx r10d, r9d, 27
	lea r10d, [r10 + rdx + 1518500249]
	rorx edx, r8d, 2
	mov r8d, edx
	and r8d, r9d
	andn r11d, r9d, ecx
	or r8d, r11d
	mov esi, dword ptr [rsp - 32]
	mov dword ptr [rsp - 60], esi
	add eax, esi
	add eax, r8d
	rorx r8d, r10d, 27
	lea r8d, [r8 + rax + 1518500249]
	rorx eax, r9d, 2
	mov r9d, eax
	and r9d, r10d
	andn r11d, r10d, edx
	or r9d, r11d
	mov esi, dword ptr [rsp - 28]
	mov dword ptr [rsp - 72], esi
	add ecx, esi
	add ecx, r9d
	rorx r9d, r8d, 27
	lea r9d, [r9 + rcx + 1518500249]
	rorx ecx, r10d, 2
	mov r10d, ecx
	and r10d, r8d
	andn r11d, r8d, eax
	or r10d, r11d
	mov esi, dword ptr [rsp - 24]
	mov dword ptr [rsp - 68], esi
	add edx, esi
	add edx, r10d
	rorx r10d, r9d, 27
	lea r10d, [r10 + rdx + 1518500249]
	rorx edx, r8d, 2
	mov r8d, edx
	and r8d, r9d
	andn r11d, r9d, ecx
	or r8d, r11d
	mov esi, dword ptr [rsp - 20]
	mov dword ptr [rsp - 96], esi
	add eax, esi
	add eax, r8d
	rorx r8d, r10d, 27
	lea r8d, [r8 + rax + 1518500249]
	rorx eax, r9d, 2
	mov r9d, eax
	and r9d, r10d
	andn r11d, r10d, edx
	or r9d, r11d
	mov r14d, dword ptr [rsp - 16]
	add ecx, r14d
	mov dword ptr [rsp - 52], r14d
	add ecx, r9d
	rorx r9d, r8d, 27
	lea r9d, [r9 + rcx + 1518500249]
	rorx ecx, r10d, 2
	mov r10d, ecx
	and r10d, r8d
	andn r11d, r8d, eax
	or r10d, r11d
	mov esi, dword ptr [rsp - 12]
	mov dword ptr [rsp - 112], esi
	add edx, esi
	add edx, r10d
	rorx r10d, r9d, 27
	lea r10d, [r10 + rdx + 1518500249]
	rorx edx, r8d, 2
	mov r8d, edx
	and r8d, r9d
	andn r11d, r9d, ecx
	or r8d, r11d
	mov esi, dword ptr [rsp - 8]
	mov dword ptr [rsp - 104], esi
	add eax, esi
	add eax, r8d
	rorx r8d, r10d, 27
	lea r11d, [r8 + rax + 1518500249]
	rorx eax, r9d, 2
	mov r8d, eax
	and r8d, r10d
	andn r9d, r10d, edx
	or r8d, r9d
	mov esi, dword ptr [rsp - 4]
	mov dword ptr [rsp - 108], esi
	add ecx, esi
	add ecx, r8d
	rorx r8d, r11d, 27
	lea ecx, [r8 + rcx + 1518500249]
	rorx r8d, r10d, 2
	mov r9d, r8d
	and r9d, r11d
	andn r10d, r11d, eax
	or r9d, r10d
	mov esi, dword ptr [rsp]
	mov dword ptr [rsp - 100], esi
	add edx, esi
	add edx, r9d
	rorx r9d, ecx, 27
	lea r10d, [r9 + rdx + 1518500249]
	rorx edx, r11d, 2
	mov r9d, edx
	and r9d, ecx
	andn r11d, ecx, r8d
	or r9d, r11d
	mov esi, dword ptr [rsp + 4]
	add eax, esi
	mov dword ptr [rsp - 116], esi
	add eax, r9d
	rorx r9d, r10d, 27
	lea r11d, [r9 + rax + 1518500249]
	rorx ecx, ecx, 2
	mov eax, ecx
	and eax, r10d
	andn r9d, r10d, edx
	or eax, r9d
	mov ebp, dword ptr [rsp + 8]
	add r8d, ebp
	mov dword ptr [rsp - 76], ebp
	add r8d, eax
	rorx eax, r11d, 27
	lea r9d, [rax + r8 + 1518500249]
	rorx eax, r10d, 2
	mov r8d, eax
	and r8d, r11d
	andn r10d, r11d, ecx
	or r8d, r10d
	mov r15d, dword ptr [rsp + 12]
	add edx, r15d
	mov dword ptr [rsp - 80], r15d
	add edx, r8d
	rorx r8d, r9d, 27
	lea r8d, [r8 + rdx + 1518500249]
	rorx edx, r11d, 2
	mov r10d, edx
	and r10d, r9d
	andn r11d, r9d, eax
	or r10d, r11d
	xor edi, ebx
	mov r11d, r14d
	xor r11d, esi
	xor r11d, edi
	rorx r12d, r11d, 31
	add ecx, r12d
	mov dword ptr [rsp - 84], r12d
	add ecx, r10d
	rorx edi, r8d, 27
	lea edi, [rdi + rcx + 1518500249]
	rorx ecx, r9d, 2
	mov r10d, ecx
	and r10d, r8d
	andn r9d, r8d, edx
	or r10d, r9d
	mov esi, dword ptr [rsp - 92]
	xor esi, r13d
	mov r9d, dword ptr [rsp - 112]
	xor r9d, ebp
	xor r9d, esi
	rorx r14d, r9d, 31
	add eax, r14d
	mov dword ptr [rsp - 88], r14d
	add eax, r10d
	rorx esi, edi, 27
	lea eax, [rsi + rax + 1518500249]
	rorx esi, r8d, 2
	mov r8d, esi
	and r8d, edi
	andn r10d, edi, ecx
	or r8d, r10d
	mov r9, rbx
	mov ebx, dword ptr [rsp - 60]
	xor r9d, ebx
	mov r10d, dword ptr [rsp - 104]
	xor r10d, r15d
	xor r10d, r9d
	rorx ebp, r10d, 31
	add edx, ebp
	mov dword ptr [rsp - 64], ebp
	add edx, r8d
	rorx r8d, eax, 27
	lea r8d, [r8 + rdx + 1518500249]
	rorx edx, edi, 2
	mov edi, edx
	and edi, eax
	andn r10d, eax, esi
	or edi, r10d
	mov r11d, dword ptr [rsp - 72]
	xor r13d, r11d
	xor r13d, dword ptr [rsp - 108]
	xor r13d, r12d
	rorx r15d, r13d, 31
	add ecx, r15d
	add ecx, edi
	rorx edi, r8d, 27
	lea edi, [rdi + rcx + 1518500249]
	rorx eax, eax, 2
	mov ecx, eax
	xor ecx, edx
	xor ecx, r8d
	mov r9d, dword ptr [rsp - 68]
	mov r10d, ebx
	xor r10d, r9d
	xor r10d, dword ptr [rsp - 100]
	xor r10d, r14d
	rorx r12d, r10d, 31
	add esi, r12d
	add esi, ecx
	rorx ecx, edi, 27
	lea esi, [rcx + rsi + 1859775393]
	rorx ecx, r8d, 2
	mov r8d, ecx
	xor r8d, eax
	xor r8d, edi
	mov ebx, dword ptr [rsp - 96]
	xor r11d, ebx
	xor r11d, dword ptr [rsp - 116]
	xor r11d, ebp
	rorx r14d, r11d, 31
	add edx, r14d
	add edx, r8d
	rorx r8d, esi, 27
	lea r8d, [r8 + rdx + 1859775393]
	rorx edx, edi, 2
	mov edi, edx
	xor edi, ecx
	xor edi, esi
	mov r10d, dword ptr [rsp - 52]
	xor r9d, r10d
	xor r9d, dword ptr [rsp - 76]
	xor r9d, r15d
	rorx r13d, r9d, 31
	add eax, r13d
	add eax, edi
	rorx edi, r8d, 27
	lea edi, [rdi + rax + 1859775393]
	rorx eax, esi, 2
	mov esi, eax
	xor esi, edx
	xor esi, r8d
	mov r9d, ebx
	mov r11d, dword ptr [rsp - 112]
	xor r9d, r11d
	xor r9d, dword ptr [rsp - 80]
	xor r9d, r12d
	rorx ebp, r9d, 31
	add ecx, ebp
	mov dword ptr [rsp - 56], ebp
	add ecx, esi
	rorx esi, edi, 27
	lea esi, [rsi + rcx + 1859775393]
	rorx ecx, r8d, 2
	mov r8d, ecx
	xor r8d, eax
	xor r8d, edi
	mov ebx, dword ptr [rsp - 104]
	xor r10d, ebx
	xor r10d, dword ptr [rsp - 84]
	xor r10d, r14d
	rorx r9d, r10d, 31
	mov dword ptr [rsp - 96], r9d
	add edx, r9d
	add edx, r8d
	rorx r8d, esi, 27
	lea r8d, [r8 + rdx + 1859775393]
	rorx edx, edi, 2
	mov edi, edx
	xor edi, ecx
	xor edi, esi
	mov r10d, dword ptr [rsp - 108]
	xor r11d, r10d
	xor r11d, dword ptr [rsp - 88]
	xor r11d, r13d
	rorx r9d, r11d, 31
	mov dword ptr [rsp - 92], r9d
	add eax, r9d
	add eax, edi
	rorx edi, r8d, 27
	lea edi, [rdi + rax + 1859775393]
	rorx eax, esi, 2
	mov esi, eax
	xor esi, edx
	xor esi, r8d
	mov r11d, dword ptr [rsp - 100]
	xor ebx, r11d
	xor ebx, dword ptr [rsp - 64]
	xor ebx, ebp
	rorx ebp, ebx, 31
	add ecx, ebp
	mov dword ptr [rsp - 60], ebp
	add ecx, esi
	rorx esi, edi, 27
	lea esi, [rsi + rcx + 1859775393]
	rorx ecx, r8d, 2
	mov r8d, ecx
	xor r8d, eax
	xor r8d, edi
	mov r9d, r10d
	mov r10d, dword ptr [rsp - 116]
	xor r9d, r10d
	xor r9d, r15d
	xor r9d, dword ptr [rsp - 96]
	rorx r9d, r9d, 31
	mov dword ptr [rsp - 112], r9d
	add edx, r9d
	add edx, r8d
	rorx r8d, esi, 27
	lea r8d, [r8 + rdx + 1859775393]
	rorx edx, edi, 2
	mov edi, edx
	xor edi, ecx
	xor edi, esi
	mov r9d, r11d
	mov r11d, dword ptr [rsp - 76]
	xor r9d, r11d
	xor r9d, r12d
	xor r9d, dword ptr [rsp - 92]
	rorx r9d, r9d, 31
	mov dword ptr [rsp - 108], r9d
	add eax, r9d
	add eax, edi
	rorx edi, r8d, 27
	lea edi, [rdi + rax + 1859775393]
	rorx r9d, esi, 2
	mov esi, r9d
	xor esi, edx
	xor esi, r8d
	mov ebx, dword ptr [rsp - 80]
	xor r10d, ebx
	xor r10d, r14d
	xor r10d, ebp
	rorx ebp, r10d, 31
	add ecx, ebp
	mov dword ptr [rsp - 72], ebp
	add ecx, esi
	rorx esi, edi, 27
	lea esi, [rsi + rcx + 1859775393]
	rorx ecx, r8d, 2
	mov r8d, ecx
	xor r8d, r9d
	xor r8d, edi
	mov r10d, dword ptr [rsp - 84]
	xor r11d, r10d
	xor r11d, r13d
	xor r11d, dword ptr [rsp - 112]
	rorx eax, r11d, 31
	mov dword ptr [rsp - 116], eax
	add edx, eax
	add edx, r8d
	rorx r8d, esi, 27
	lea r8d, [r8 + rdx + 1859775393]
	rorx edx, edi, 2
	mov edi, edx
	xor edi, ecx
	xor edi, esi
	mov eax, ebx
	mov ebx, dword ptr [rsp - 88]
	xor eax, ebx
	xor eax, dword ptr [rsp - 56]
	xor eax, dword ptr [rsp - 108]
	rorx eax, eax, 31
	mov dword ptr [rsp - 104], eax
	add r9d, eax
	add r9d, edi
	rorx edi, r8d, 27
	lea edi, [rdi + r9 + 1859775393]
	mov r9d, r10d
	mov dword ptr [rsp - 48], r10d
	rorx eax, esi, 2
	mov esi, eax
	xor esi, edx
	xor esi, r8d
	mov r10d, dword ptr [rsp - 64]
	xor r9d, r10d
	xor r9d, dword ptr [rsp - 96]
	xor r9d, ebp
	rorx r9d, r9d, 31
	mov dword ptr [rsp - 100], r9d
	add ecx, r9d
	add ecx, esi
	rorx esi, edi, 27
	lea r11d, [rsi + rcx + 1859775393]
	mov r9d, ebx
	mov dword ptr [rsp - 44], ebx
	rorx ecx, r8d, 2
	mov esi, ecx
	xor esi, eax
	xor esi, edi
	xor r9d, r15d
	xor r9d, dword ptr [rsp - 92]
	xor r9d, dword ptr [rsp - 116]
	rorx r8d, r9d, 31
	add edx, r8d
	mov dword ptr [rsp - 68], r8d
	add edx, esi
	rorx esi, r11d, 27
	lea r9d, [rsi + rdx + 1859775393]
	mov dword ptr [rsp - 40], r10d
	rorx edx, edi, 2
	mov esi, edx
	xor esi, ecx
	xor esi, r11d
	xor r10d, r12d
	xor r10d, dword ptr [rsp - 60]
	xor r10d, dword ptr [rsp - 104]
	rorx r10d, r10d, 31
	add eax, r10d
	mov dword ptr [rsp - 88], r10d
	add eax, esi
	rorx esi, r9d, 27
	lea edi, [rsi + rax + 1859775393]
	mov dword ptr [rsp - 36], r15d
	rorx eax, r11d, 2
	mov esi, eax
	xor esi, edx
	xor esi, r9d
	xor r15d, r14d
	xor r15d, dword ptr [rsp - 112]
	xor r15d, dword ptr [rsp - 100]
	rorx ebp, r15d, 31
	add ecx, ebp
	mov dword ptr [rsp - 80], ebp
	add ecx, esi
	rorx esi, edi, 27
	lea r11d, [rsi + rcx + 1859775393]
	mov dword ptr [rsp - 32], r12d
	rorx ecx, r9d, 2
	mov esi, ecx
	xor esi, eax
	xor esi, edi
	xor r12d, r13d
	xor r12d, dword ptr [rsp - 108]
	xor r12d, r8d
	rorx r12d, r12d, 31
	add edx, r12d
	add edx, esi
	rorx esi, r11d, 27
	lea esi, [rsi + rdx + 1859775393]
	mov dword ptr [rsp - 28], r14d
	rorx edx, edi, 2
	mov edi, edx
	xor edi, ecx
	xor edi, r11d
	mov ebx, dword ptr [rsp - 56]
	xor r14d, ebx
	xor r14d, dword ptr [rsp - 72]
	xor r14d, r10d
	rorx r10d, r14d, 31
	add eax, r10d
	mov dword ptr [rsp - 76], r10d
	add eax, edi
	rorx edi, esi, 27
	lea r8d, [rdi + rax + 1859775393]
	mov dword ptr [rsp - 24], r13d
	rorx edi, r11d, 2
	mov eax, edi
	xor eax, edx
	xor eax, esi
	mov r11d, dword ptr [rsp - 96]
	xor r13d, r11d
	xor r13d, dword ptr [rsp - 116]
	xor r13d, ebp
	rorx r14d, r13d, 31
	add ecx, r14d
	mov dword ptr [rsp - 64], r14d
	add ecx, eax
	rorx eax, r8d, 27
	lea r9d, [rax + rcx + 1859775393]
	mov dword ptr [rsp - 20], ebx
	rorx eax, esi, 2
	mov ecx, eax
	xor ecx, edi
	xor ecx, r8d
	mov r13d, dword ptr [rsp - 92]
	xor ebx, r13d
	xor ebx, dword ptr [rsp - 104]
	xor ebx, r12d
	rorx ebp, ebx, 31
	add edx, ebp
	mov dword ptr [rsp - 84], ebp
	add edx, ecx
	rorx ecx, r9d, 27
	lea ecx, [rcx + rdx + 1859775393]
	rorx edx, r8d, 2
	mov esi, r9d
	and esi, edx
	mov r8d, r9d
	or r8d, edx
	and r8d, eax
	or r8d, esi
	mov esi, r11d
	mov dword ptr [rsp - 16], r11d
	mov r11d, dword ptr [rsp - 60]
	xor esi, r11d
	xor esi, dword ptr [rsp - 100]
	xor esi, r10d
	rorx r15d, esi, 31
	add edi, r15d
	add edi, r8d
	rorx esi, ecx, 27
	lea esi, [rsi + rdi - 1894007588]
	rorx edi, r9d, 2
	mov r8d, ecx
	and r8d, edi
	mov r9d, ecx
	or r9d, edi
	and r9d, edx
	or r9d, r8d
	mov r8d, r13d
	mov dword ptr [rsp - 12], r13d
	mov ebx, dword ptr [rsp - 112]
	xor r8d, ebx
	xor r8d, dword ptr [rsp - 68]
	xor r8d, r14d
	rorx r13d, r8d, 31
	add eax, r13d
	mov dword ptr [rsp - 92], r13d
	add eax, r9d
	rorx r8d, esi, 27
	lea eax, [r8 + rax - 1894007588]
	rorx r10d, ecx, 2
	mov ecx, esi
	and ecx, r10d
	mov r8d, esi
	or r8d, r10d
	and r8d, edi
	or r8d, ecx
	mov dword ptr [rsp - 8], r11d
	mov r9d, dword ptr [rsp - 108]
	xor r11d, r9d
	xor r11d, dword ptr [rsp - 88]
	xor r11d, ebp
	rorx r11d, r11d, 31
	add edx, r11d
	mov dword ptr [rsp - 96], r11d
	add edx, r8d
	rorx ecx, eax, 27
	lea ecx, [rcx + rdx - 1894007588]
	rorx edx, esi, 2
	mov esi, eax
	and esi, edx
	mov r8d, eax
	or r8d, edx
	and r8d, r10d
	or r8d, esi
	mov esi, ebx
	mov dword ptr [rsp - 4], ebx
	mov r14d, dword ptr [rsp - 72]
	xor esi, r14d
	xor esi, dword ptr [rsp - 80]
	xor esi, r15d
	mov dword ptr [rsp - 52], r15d
	rorx ebp, esi, 31
	add edi, ebp
	mov dword ptr [rsp - 112], ebp
	add edi, r8d
	rorx esi, ecx, 27
	lea esi, [rsi + rdi - 1894007588]
	rorx edi, eax, 2
	mov eax, ecx
	and eax, edi
	mov r8d, ecx
	or r8d, edi
	and r8d, edx
	or r8d, eax
	mov eax, r9d
	mov dword ptr [rsp], r9d
	mov ebx, dword ptr [rsp - 116]
	xor eax, ebx
	xor eax, r12d
	xor eax, r13d
	rorx r13d, eax, 31
	add r10d, r13d
	mov dword ptr [rsp - 108], r13d
	add r10d, r8d
	rorx eax, esi, 27
	lea r8d, [rax + r10 - 1894007588]
	rorx eax, ecx, 2
	mov ecx, esi
	and ecx, eax
	mov r9d, esi
	or r9d, eax
	and r9d, edi
	or r9d, ecx
	mov ecx, r14d
	mov dword ptr [rsp + 4], r14d
	mov r10d, dword ptr [rsp - 104]
	xor ecx, r10d
	xor ecx, dword ptr [rsp - 76]
	xor ecx, r11d
	rorx r14d, ecx, 31
	add edx, r14d
	add edx, r9d
	rorx ecx, r8d, 27
	lea ecx, [rcx + rdx - 1894007588]
	rorx edx, esi, 2
	mov esi, r8d
	and esi, edx
	mov r9d, r8d
	or r9d, edx
	and r9d, eax
	or r9d, esi
	mov esi, ebx
	mov dword ptr [rsp + 8], ebx
	mov ebx, dword ptr [rsp - 100]
	xor esi, ebx
	xor esi, dword ptr [rsp - 64]
	xor esi, ebp
	rorx ebp, esi, 31
	add edi, ebp
	mov dword ptr [rsp - 116], ebp
	add edi, r9d
	rorx esi, ecx, 27
	lea esi, [rsi + rdi - 1894007588]
	rorx edi, r8d, 2
	mov r8d, ecx
	and r8d, edi
	mov r9d, ecx
	or r9d, edi
	and r9d, edx
	or r9d, r8d
	mov r8d, r10d
	mov r11d, dword ptr [rsp - 68]
	xor r8d, r11d
	xor r8d, dword ptr [rsp - 84]
	xor r8d, r13d
	rorx r13d, r8d, 31
	add eax, r13d
	add eax, r9d
	rorx r8d, esi, 27
	lea r8d, [r8 + rax - 1894007588]
	rorx eax, ecx, 2
	mov ecx, esi
	and ecx, eax
	mov r10d, esi
	or r10d, eax
	and r10d, edi
	or r10d, ecx
	mov ecx, ebx
	mov ebx, dword ptr [rsp - 88]
	xor ecx, ebx
	xor ecx, r15d
	xor ecx, r14d
	mov r15d, r14d
	mov dword ptr [rsp - 56], r14d
	rorx r14d, ecx, 31
	add edx, r14d
	mov dword ptr [rsp - 100], r14d
	add edx, r10d
	rorx ecx, r8d, 27
	lea r10d, [rcx + rdx - 1894007588]
	rorx edx, esi, 2
	mov ecx, r8d
	and ecx, edx
	mov esi, r8d
	or esi, edx
	and esi, eax
	or esi, ecx
	mov ecx, r11d
	mov r11d, dword ptr [rsp - 80]
	xor ecx, r11d
	xor ecx, dword ptr [rsp - 92]
	xor ecx, ebp
	rorx ebp, ecx, 31
	add edi, ebp
	mov dword ptr [rsp - 104], ebp
	add edi, esi
	rorx ecx, r10d, 27
	lea esi, [rcx + rdi - 1894007588]
	rorx ecx, r8d, 2
	mov edi, r10d
	and edi, ecx
	mov r8d, r10d
	or r8d, ecx
	and r8d, edx
	or r8d, edi
	mov edi, ebx
	xor edi, r12d
	xor edi, dword ptr [rsp - 96]
	xor edi, r13d
	rorx ebx, edi, 31
	add eax, ebx
	mov dword ptr [rsp - 88], ebx
	add eax, r8d
	rorx edi, esi, 27
	lea edi, [rdi + rax - 1894007588]
	rorx eax, r10d, 2
	mov r8d, esi
	and r8d, eax
	mov r10d, esi
	or r10d, eax
	and r10d, ecx
	or r10d, r8d
	mov r8d, r11d
	mov r9d, dword ptr [rsp - 76]
	xor r8d, r9d
	xor r8d, dword ptr [rsp - 112]
	xor r8d, r14d
	rorx r14d, r8d, 31
	add edx, r14d
	mov dword ptr [rsp - 80], r14d
	add edx, r10d
	rorx r8d, edi, 27
	lea r10d, [r8 + rdx - 1894007588]
	rorx edx, esi, 2
	mov esi, edi
	and esi, edx
	mov r8d, edi
	or r8d, edx
	and r8d, eax
	or r8d, esi
	mov r11d, dword ptr [rsp - 64]
	xor r12d, r11d
	xor r12d, dword ptr [rsp - 108]
	xor r12d, ebp
	rorx ebp, r12d, 31
	add ecx, ebp
	mov dword ptr [rsp - 68], ebp
	add ecx, r8d
	rorx esi, r10d, 27
	lea esi, [rsi + rcx - 1894007588]
	rorx ecx, edi, 2
	mov edi, r10d
	and edi, ecx
	mov r8d, r10d
	or r8d, ecx
	and r8d, edx
	or r8d, edi
	mov edi, r9d
	mov r9d, dword ptr [rsp - 84]
	xor edi, r9d
	xor edi, r15d
	xor edi, ebx
	rorx ebx, edi, 31
	add eax, ebx
	mov dword ptr [rsp - 76], ebx
	add eax, r8d
	rorx edi, esi, 27
	lea edi, [rdi + rax - 1894007588]
	rorx eax, r10d, 2
	mov r8d, esi
	and r8d, eax
	mov r10d, esi
	or r10d, eax
	and r10d, ecx
	or r10d, r8d
	mov r15d, dword ptr [rsp - 52]
	mov r8d, r11d
	xor r8d, r15d
	xor r8d, dword ptr [rsp - 116]
	xor r8d, r14d
	rorx r14d, r8d, 31
	add edx, r14d
	mov dword ptr [rsp - 72], r14d
	add edx, r10d
	rorx r8d, edi, 27
	lea r8d, [r8 + rdx - 1894007588]
	rorx edx, esi, 2
	mov esi, edi
	and esi, edx
	mov r11d, edi
	or r11d, edx
	and r11d, eax
	or r11d, esi
	mov esi, r9d
	mov r9d, dword ptr [rsp - 92]
	xor esi, r9d
	xor esi, r13d
	xor esi, ebp
	rorx r12d, esi, 31
	add ecx, r12d
	mov dword ptr [rsp - 84], r12d
	add ecx, r11d
	rorx esi, r8d, 27
	lea esi, [rsi + rcx - 1894007588]
	rorx ecx, edi, 2
	mov edi, r8d
	and edi, ecx
	mov r11d, r8d
	or r11d, ecx
	and r11d, edx
	or r11d, edi
	mov edi, r15d
	mov ebp, dword ptr [rsp - 96]
	xor edi, ebp
	xor edi, dword ptr [rsp - 100]
	xor edi, ebx
	rorx edi, edi, 31
	mov dword ptr [rsp - 60], edi
	add eax, edi
	add eax, r11d
	rorx edi, esi, 27
	lea r15d, [rdi + rax - 1894007588]
	rorx eax, r8d, 2
	mov edi, esi
	and edi, eax
	mov r8d, esi
	or r8d, eax
	and r8d, ecx
	or r8d, edi
	mov edi, r9d
	mov r10d, dword ptr [rsp - 112]
	xor edi, r10d
	xor edi, dword ptr [rsp - 104]
	xor edi, r14d
	rorx r11d, edi, 31
	add edx, r11d
	add edx, r8d
	rorx edi, r15d, 27
	lea r8d, [rdi + rdx - 1894007588]
	rorx edx, esi, 2
	mov esi, r15d
	and esi, edx
	mov edi, r15d
	or edi, edx
	and edi, eax
	or edi, esi
	mov esi, ebp
	mov r9d, dword ptr [rsp - 108]
	xor esi, r9d
	xor esi, dword ptr [rsp - 88]
	xor esi, r12d
	rorx ebx, esi, 31
	add ecx, ebx
	mov dword ptr [rsp - 92], ebx
	add ecx, edi
	rorx esi, r8d, 27
	lea esi, [rsi + rcx - 1894007588]
	rorx ecx, r15d, 2
	mov edi, r8d
	and edi, ecx
	mov r15d, r8d
	or r15d, ecx
	and r15d, edx
	or r15d, edi
	mov edi, r10d
	mov r10d, dword ptr [rsp - 56]
	xor edi, r10d
	xor edi, dword ptr [rsp - 80]
	mov r12d, dword ptr [rsp - 60]
	xor edi, r12d
	rorx ebp, edi, 31
	add eax, ebp
	mov dword ptr [rsp - 96], ebp
	add eax, r15d
	rorx edi, esi, 27
	lea edi, [rdi + rax - 1894007588]
	rorx eax, r8d, 2
	mov r8d, eax
	xor r8d, ecx
	xor r8d, esi
	mov r15d, r9d
	mov r9d, dword ptr [rsp - 116]
	xor r15d, r9d
	xor r15d, dword ptr [rsp - 68]
	xor r15d, r11d
	mov r14d, r11d
	mov dword ptr [rsp - 52], r11d
	rorx r11d, r15d, 31
	add edx, r11d
	mov dword ptr [rsp - 108], r11d
	add edx, r8d
	rorx r8d, edi, 27
	lea r8d, [r8 + rdx - 899497514]
	rorx edx, esi, 2
	mov esi, edx
	xor esi, eax
	xor esi, edi
	mov r15d, r10d
	xor r15d, r13d
	xor r15d, dword ptr [rsp - 76]
	xor r15d, ebx
	rorx ebx, r15d, 31
	add ecx, ebx
	add ecx, esi
	rorx esi, r8d, 27
	lea esi, [rsi + rcx - 899497514]
	rorx ecx, edi, 2
	mov edi, ecx
	xor edi, edx
	xor edi, r8d
	mov r15d, r9d
	mov r9d, dword ptr [rsp - 100]
	xor r15d, r9d
	xor r15d, dword ptr [rsp - 72]
	xor r15d, ebp
	rorx ebp, r15d, 31
	add eax, ebp
	mov dword ptr [rsp - 112], ebp
	add eax, edi
	rorx edi, esi, 27
	lea edi, [rdi + rax - 899497514]
	rorx eax, r8d, 2
	mov r8d, eax
	xor r8d, ecx
	xor r8d, esi
	mov r10d, dword ptr [rsp - 104]
	xor r13d, r10d
	xor r13d, dword ptr [rsp - 84]
	xor r13d, r11d
	rorx r15d, r13d, 31
	add edx, r15d
	add edx, r8d
	rorx r8d, edi, 27
	lea edx, [r8 + rdx - 899497514]
	rorx r13d, esi, 2
	mov esi, r13d
	xor esi, eax
	xor esi, edi
	mov r8d, r9d
	mov r11d, dword ptr [rsp - 88]
	xor r8d, r11d
	xor r8d, r12d
	xor r8d, ebx
	mov r12d, ebx
	mov dword ptr [rsp - 56], ebx
	rorx ebx, r8d, 31
	add ecx, ebx
	mov dword ptr [rsp - 116], ebx
	add ecx, esi
	rorx esi, edx, 27
	lea esi, [rsi + rcx - 899497514]
	rorx ecx, edi, 2
	mov edi, ecx
	xor edi, r13d
	xor edi, edx
	mov r8d, r10d
	mov r10d, dword ptr [rsp - 80]
	xor r8d, r10d
	xor r8d, r14d
	xor r8d, ebp
	rorx r9d, r8d, 31
	add eax, r9d
	mov dword ptr [rsp - 100], r9d
	add eax, edi
	rorx edi, esi, 27
	lea r8d, [rdi + rax - 899497514]
	rorx edx, edx, 2
	mov eax, edx
	xor eax, ecx
	xor eax, esi
	mov edi, r11d
	mov r11d, dword ptr [rsp - 68]
	xor edi, r11d
	xor edi, dword ptr [rsp - 92]
	xor edi, r15d
	mov dword ptr [rsp - 64], r15d
	rorx r14d, edi, 31
	add r13d, r14d
	mov dword ptr [rsp - 88], r14d
	add r13d, eax
	rorx eax, r8d, 27
	lea edi, [rax + r13 - 899497514]
	rorx eax, esi, 2
	mov esi, eax
	xor esi, edx
	xor esi, r8d
	mov r13d, r10d
	mov r10d, dword ptr [rsp - 76]
	xor r13d, r10d
	xor r13d, dword ptr [rsp - 96]
	xor r13d, ebx
	rorx ebp, r13d, 31
	add ecx, ebp
	mov dword ptr [rsp - 80], ebp
	add ecx, esi
	rorx esi, edi, 27
	lea esi, [rsi + rcx - 899497514]
	rorx ecx, r8d, 2
	mov r8d, ecx
	xor r8d, eax
	xor r8d, edi
	mov r13d, r11d
	mov r11d, dword ptr [rsp - 72]
	xor r13d, r11d
	xor r13d, dword ptr [rsp - 108]
	xor r13d, r9d
	rorx r9d, r13d, 31
	add edx, r9d
	mov dword ptr [rsp - 68], r9d
	add edx, r8d
	rorx r8d, esi, 27
	lea r8d, [r8 + rdx - 899497514]
	rorx edx, edi, 2
	mov edi, edx
	xor edi, ecx
	xor edi, esi
	mov ebx, dword ptr [rsp - 84]
	xor r10d, ebx
	xor r10d, r12d
	xor r10d, r14d
	rorx r12d, r10d, 31
	add eax, r12d
	mov dword ptr [rsp + 28], r12d
	add eax, edi
	rorx edi, r8d, 27
	lea edi, [rdi + rax - 899497514]
	rorx eax, esi, 2
	mov esi, eax
	xor esi, edx
	xor esi, r8d
	mov r10d, r11d
	mov r11d, dword ptr [rsp - 60]
	xor r10d, r11d
	xor r10d, dword ptr [rsp - 112]
	xor r10d, ebp
	rorx r13d, r10d, 31
	add ecx, r13d
	mov dword ptr [rsp - 72], r13d
	add ecx, esi
	rorx esi, edi, 27
	lea esi, [rsi + rcx - 899497514]
	rorx ecx, r8d, 2
	mov r8d, ecx
	xor r8d, eax
	xor r8d, edi
	mov r10d, ebx
	mov r14d, dword ptr [rsp - 52]
	xor r10d, r14d
	xor r10d, r15d
	xor r10d, r9d
	rorx r9d, r10d, 31
	mov dword ptr [rsp - 104], r9d
	add edx, r9d
	add edx, r8d
	rorx r8d, esi, 27
	lea edx, [r8 + rdx - 899497514]
	rorx r10d, edi, 2
	mov edi, r10d
	xor edi, ecx
	xor edi, esi
	mov r8d, r11d
	mov r9d, dword ptr [rsp - 92]
	xor r8d, r9d
	mov ebp, dword ptr [rsp - 116]
	xor r8d, ebp
	xor r8d, r12d
	rorx ebx, r8d, 31
	add eax, ebx
	add eax, edi
	rorx edi, edx, 27
	lea r15d, [rdi + rax - 899497514]
	rorx r8d, esi, 2
	mov edi, r8d
	xor edi, r10d
	xor edi, edx
	mov r12d, dword ptr [rsp - 96]
	mov eax, r14d
	xor eax, r12d
	mov r11d, dword ptr [rsp - 100]
	xor eax, r11d
	xor eax, r13d
	rorx eax, eax, 31
	mov dword ptr [rsp - 84], eax
	add ecx, eax
	add ecx, edi
	rorx edi, r15d, 27
	lea esi, [rdi + rcx - 899497514]
	mov dword ptr [rsp - 76], esi
	mov dword ptr [rsp - 48], ebp
	mov dword ptr [rsp - 44], r11d
	mov eax, dword ptr [rsp - 88]
	mov dword ptr [rsp - 40], eax
	mov r11d, dword ptr [rsp - 108]
	mov ecx, r9d
	xor ecx, r11d
	xor ecx, eax
	rorx edi, edx, 2
	mov edx, edi
	xor edx, r8d
	xor edx, r15d
	mov r13d, dword ptr [rsp - 104]
	xor ecx, r13d
	rorx r14d, ecx, 31
	add r10d, r14d
	add r10d, edx
	rorx edx, esi, 27
	lea ebp, [rdx + r10 - 899497514]
	mov eax, dword ptr [rsp - 80]
	mov dword ptr [rsp - 36], eax
	mov edx, r12d
	mov r12d, dword ptr [rsp - 56]
	xor edx, r12d
	xor edx, eax
	mov eax, dword ptr [rsp - 68]
	mov dword ptr [rsp - 32], eax
	mov ecx, dword ptr [rsp + 28]
	mov dword ptr [rsp - 28], ecx
	mov r9d, dword ptr [rsp - 72]
	mov dword ptr [rsp - 24], r9d
	mov dword ptr [rsp - 20], r13d
	mov dword ptr [rsp - 16], ebx
	xor edx, ebx
	mov r10d, r11d
	mov r11d, dword ptr [rsp - 112]
	xor r10d, r11d
	xor r10d, eax
	mov eax, dword ptr [rsp - 84]
	mov dword ptr [rsp - 12], eax
	xor r10d, eax
	mov esi, r10d
	mov r13d, dword ptr [rsp - 64]
	mov r10d, r12d
	xor r10d, r13d
	xor r10d, ecx
	mov dword ptr [rsp - 8], r14d
	xor r10d, r14d
	mov r12d, r10d
	mov eax, dword ptr [rsp - 116]
	xor eax, r11d
	xor eax, r9d
	rorx r10d, r15d, 2
	rorx r11d, edx, 31
	mov dword ptr [rsp - 4], r11d
	rorx edx, esi, 31
	mov dword ptr [rsp], edx
	mov r15d, dword ptr [rsp - 76]
	rorx ebx, r15d, 2
	rorx esi, ebp, 2
	mov r14d, esi
	xor r14d, ebx
	rorx r12d, r12d, 31
	mov dword ptr [rsp + 4], r12d
	xor eax, r11d
	rorx eax, eax, 31
	mov dword ptr [rsp + 8], eax
	add eax, ebx
	xor ebx, r10d
	add r12d, r10d
	xor r10d, edi
	xor r10d, r15d
	add r8d, r11d
	add r8d, r10d
	rorx ecx, ebp, 27
	lea ecx, [rcx + r8 - 899497514]
	xor ebx, ebp
	add edi, edx
	add edi, ebx
	rorx r8d, ecx, 27
	lea r8d, [r8 + rdi - 899497514]
	xor r14d, ecx
	add r12d, r14d
	rorx edi, r8d, 27
	lea edi, [rdi + r12 - 899497514]
	rorx ecx, ecx, 2
	mov r9d, ecx
	xor r9d, esi
	xor r9d, r8d
	add eax, r9d
	rorx r9d, edi, 27
	mov r10d, eax
	add eax, r9d
	lea r9d, [r9 + r10 - 899497514]
	mov r10d, dword ptr [rsp - 100]
	xor r10d, r13d
	xor r10d, dword ptr [rsp - 104]
	xor r10d, edx
	rorx r8d, r8d, 2
	rorx edx, r10d, 31
	mov r10, qword ptr [rsp + 40]
	add r10d, edx
	add r10d, esi
	mov esi, r8d
	xor esi, ecx
	xor esi, edi
	add r10d, esi
	rorx esi, r9d, 27
	lea esi, [rsi + r10 - 899497514]
	mov r9, qword ptr [rsp + 64]
	mov dword ptr [r9], esi
	mov rsi, qword ptr [rsp + 56]
	lea eax, [rsi + rax - 899497514]
	mov dword ptr [r9 + 4], eax
	rorx eax, edi, 2
	add eax, dword ptr [rsp + 48]
	mov dword ptr [r9 + 8], eax
	add r8d, dword ptr [rsp + 32]
	mov dword ptr [r9 + 12], r8d
	add ecx, dword ptr [rsp + 36]
	mov dword ptr [r9 + 16], ecx
	mov dword ptr [rsp + 12], edx
	add rsp, 72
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
	.size sha1_transform_block, . - sha1_transform_block
.endif

// Turns a symbol name into its NID and looks it up in the given module handle.
.ifndef FROM_C_resolve_symbol_by_name
	.section .text.resolve_symbol_by_name,"ax",@progbits
	.globl resolve_symbol_by_name
	.type resolve_symbol_by_name,@function
resolve_symbol_by_name:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 24
	mov ebx, esi
	mov r14d, edi
	lea r15, [rbp - 36]
	mov rdi, rdx
	mov rsi, r15
	.byte 0x67,0xe8,0x9e,0xdc,0xff,0xff
	mov edi, r14d
	mov esi, ebx
	mov rdx, r15
	call resolve_nid_in_process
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
	.size resolve_symbol_by_name, . - resolve_symbol_by_name
.endif

// Opens a local TCP socket that either connects to or binds a port.
.ifndef FROM_C_open_local_port_socket
	.section .text.open_local_port_socket,"ax",@progbits
	.globl open_local_port_socket
	.type open_local_port_socket,@function
open_local_port_socket:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 40
	mov r14d, esi
	mov word ptr [rbp - 56], 512
	movbe word ptr [rbp - 54], di
	mov edi, 2
	mov esi, 1
	xor edx, edx
	mov dword ptr [rbp - 52], 16777343
	mov qword ptr [rbp - 48], 0
	call qword ptr [rip + socket_ptr]
	mov dword ptr [rbp - 28], 0
	test eax, eax
	js .L26472
	mov ebx, eax
	test r14d, r14d
	je .L26484
	lea rsi, [rbp - 56]
	mov edi, ebx
	mov edx, 16
	call qword ptr [rip + bind_ptr]
	test eax, eax
	je .L26477
	call qword ptr [rip + __error_ptr]
	mov eax, dword ptr [rax]
	mov dword ptr [rbp - 28], eax
.L2645f:
	mov edi, ebx
	call qword ptr [rip + close_ptr]
	mov ebx, dword ptr [rbp - 28]
	call qword ptr [rip + __error_ptr]
	mov dword ptr [rax], ebx
.L26472:
	mov ebx, 4294967295
.L26477:
	mov eax, ebx
	add rsp, 40
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
.L26484:
	mov r15, qword ptr [rip + fcntl_ptr]
	mov edi, ebx
	mov esi, 3
	xor edx, edx
	xor eax, eax
	call r15
	mov edx, eax
	mov r14d, eax
	mov edi, ebx
	mov esi, 4
	xor eax, eax
	mov dword ptr [rbp - 40], ebx
	mov dword ptr [rbp - 36], 4
	mov dword ptr [rbp - 32], 4
	or edx, 4
	call r15
	lea rsi, [rbp - 56]
	mov edi, ebx
	mov edx, 16
	call qword ptr [rip + connect_ptr]
	test eax, eax
	je .L26531
	call qword ptr [rip + __error_ptr]
	mov eax, dword ptr [rax]
	mov dword ptr [rbp - 28], eax
	cmp eax, 36
	jne .L26529
	lea rdi, [rbp - 40]
	mov esi, 1
	mov edx, 2000
	call qword ptr [rip + poll_ptr]
	cmp eax, 1
	jne .L2651a
	lea rcx, [rbp - 28]
	lea r8, [rbp - 32]
	mov edi, ebx
	mov esi, 65535
	mov edx, 4103
	call qword ptr [rip + getsockopt_ptr]
	test eax, eax
	je .L26526
.L2651a:
	mov dword ptr [rbp - 28], 60
	jmp .L2645f
.L26526:
	mov eax, dword ptr [rbp - 28]
.L26529:
	test eax, eax
	jne .L2645f
.L26531:
	mov edi, ebx
	mov esi, 4
	mov edx, r14d
	xor eax, eax
	call qword ptr [rip + fcntl_ptr]
	jmp .L26477
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size open_local_port_socket, . - open_local_port_socket
.endif

// Thunk to the case insensitive string compare.
.ifndef FROM_C_j_strcasecmp
	.section .text.j_strcasecmp,"ax",@progbits
	.globl j_strcasecmp
	.type j_strcasecmp,@function
j_strcasecmp:
	jmp strcasecmp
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
	.size j_strcasecmp, . - j_strcasecmp
.endif

// Sort callback comparing two pairs of integers.
.ifndef FROM_C_compare_int_pairs
	.section .text.compare_int_pairs,"ax",@progbits
	.globl compare_int_pairs
	.type compare_int_pairs,@function
compare_int_pairs:
	mov eax, dword ptr [rsi]
	cmp dword ptr [rdi], eax
	jne .L3901a
	mov ecx, dword ptr [rsi + 4]
	mov eax, 4294967295
	cmp dword ptr [rdi + 4], ecx
	ja .L39019
	setb al
	movzx eax, al
.L39019:
	ret
.L3901a:
	setae al
	movzx eax, al
	lea eax, [rax + rax - 1]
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
	.size compare_int_pairs, . - compare_int_pairs
.endif

// Appends bytes to a growing buffer.
.ifndef FROM_C_append_to_buffer
	.section .text.append_to_buffer,"ax",@progbits
	.globl append_to_buffer
	.type append_to_buffer,@function
append_to_buffer:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov rax, qword ptr [rdi + 8]
	mov r15, qword ptr [rdi + 16]
	mov rbx, rdx
	mov r14, rdi
	add rax, rdx
	cmp rax, r15
	jbe .L4be94
	mov rdi, qword ptr [r14]
	lea r15, [rax + rax + 64]
	mov r12, rsi
	mov rsi, r15
	call qword ptr [rip + realloc_ptr]
	test rax, rax
	je .L4beaf
	mov rsi, r12
	mov qword ptr [r14], rax
	mov qword ptr [r14 + 16], r15
.L4be94:
	test r15, r15
	je .L4beb7
	mov rdi, qword ptr [r14]
	add rdi, qword ptr [r14 + 8]
	mov rdx, rbx
	call qword ptr [rip + memcpy_ptr]
	add qword ptr [r14 + 8], rbx
	jmp .L4beb7
.L4beaf:
	mov qword ptr [r14 + 16], 0
.L4beb7:
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size append_to_buffer, . - append_to_buffer
.endif

// Unsure: clears a counter in an object.
.ifndef FROM_C_reset_wait_count
	.section .text.reset_wait_count,"ax",@progbits
	.globl reset_wait_count
	.type reset_wait_count,@function
reset_wait_count:
	mov dword ptr [rdi + 1176], 0
	ret
	int3
	int3
	int3
	int3
	int3
	.size reset_wait_count, . - reset_wait_count
.endif

// Unsure: runs a routine on an embedded object if the counter is zero.
.ifndef FROM_C_call_object_method_unless_held
	.section .text.call_object_method_unless_held,"ax",@progbits
	.globl call_object_method_unless_held
	.type call_object_method_unless_held,@function
call_object_method_unless_held:
	cmp dword ptr [rdi + 1176], 0
	je .L5c41a
	ret
.L5c41a:
	add rdi, 8
	xor esi, esi
	xor edx, edx
	jmp library_171f30
	nop
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size call_object_method_unless_held, . - call_object_method_unless_held
.endif

// Unsure: runs another routine on an embedded object if the counter is zero.
.ifndef FROM_C_call_second_method_unless_held
	.section .text.call_second_method_unless_held,"ax",@progbits
	.globl call_second_method_unless_held
	.type call_second_method_unless_held,@function
call_second_method_unless_held:
	cmp dword ptr [rdi + 1176], 0
	je .L5c43a
	ret
.L5c43a:
	add rdi, 8
	jmp library_1725b0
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
	.size call_second_method_unless_held, . - call_second_method_unless_held
.endif

// Unsure: raises the counter in an object.
.ifndef FROM_C_increment_hold_count
	.section .text.increment_hold_count,"ax",@progbits
	.globl increment_hold_count
	.type increment_hold_count,@function
increment_hold_count:
	inc dword ptr [rdi + 1176]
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
	.size increment_hold_count, . - increment_hold_count
.endif

// Unsure: returns 0 if held and ready, else 35.
.ifndef FROM_C_check_object_ready
	.section .text.check_object_ready,"ax",@progbits
	.globl check_object_ready
	.type check_object_ready,@function
check_object_ready:
	cmp dword ptr [rdi + 1176], 0
	mov eax, 35
	je .L5c480
	cmp byte ptr [rdi + 588], 0
	je .L5c480
	cmp dword ptr [rdi + 328], 0
	je .L5c481
.L5c480:
	ret
.L5c481:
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
	.size check_object_ready, . - check_object_ready
.endif

// Unsure: returns a 48 byte block of an object if it is valid.
.ifndef FROM_C_get_object_data_block
	.section .text.get_object_data_block,"ax",@progbits
	.globl get_object_data_block
	.type get_object_data_block,@function
get_object_data_block:
	mov rax, rdi
	test rsi, rsi
	je .L5c49e
	mov dword ptr [rsi], 48
.L5c49e:
	cmp byte ptr [rax + 588], 0
	je .L5c4b0
	cmp dword ptr [rax + 328], 0
	je .L5c4b3
.L5c4b0:
	xor eax, eax
	ret
.L5c4b3:
	add rax, 8
	ret
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size get_object_data_block, . - get_object_data_block
.endif

// Converts a short UTF-8 text to 16 bit characters.
.ifndef FROM_C_utf8_to_utf16
	.section .text.utf8_to_utf16,"ax",@progbits
	.globl utf8_to_utf16
	.type utf8_to_utf16,@function
utf8_to_utf16:
	movzx r8d, byte ptr [rsi]
	test r8b, r8b
	je .L6630a
	push rbx
	xor ecx, ecx
	mov edx, 63
	xor eax, eax
.L66267:
	movzx r8d, r8b
	test r8b, r8b
	jns .L662e1
	mov r10d, r8d
	mov r9d, 1
	and r10d, -32
	cmp r10d, 192
	je .L6629c
	mov r10d, r8d
	mov r9d, 2
	and r10d, -16
	cmp r10d, 224
	jne .L66305
.L6629c:
	shrx r10d, edx, r9d
	and r8d, r10d
	mov r10d, r9d
	inc r9d
	add r10, rsi
	inc rsi
.L662b0:
	movzx r11d, byte ptr [rsi]
	mov ebx, r11d
	and ebx, -64
	cmp ebx, 128
	jne .L66305
	mov ebx, r8d
	and r11d, 63
	inc rsi
	dec r9d
	shl ebx, 6
	mov r8d, r11d
	or r8d, ebx
	cmp r9d, 1
	jg .L662b0
	mov rsi, r10
.L662e1:
	mov word ptr [rdi + 2*rcx], r8w
	inc eax
	movzx r8d, byte ptr [rsi + 1]
	test r8b, r8b
	je .L66307
	inc rsi
	cmp rcx, 30
	lea rcx, [rcx + 1]
	jb .L66267
	jmp .L66307
.L66305:
	mov eax, ecx
.L66307:
	pop rbx
	jmp .L6630c
.L6630a:
	xor eax, eax
.L6630c:
	mov eax, eax
	mov word ptr [rdi + 2*rax], 0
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
	.size utf8_to_utf16, . - utf8_to_utf16
.endif

// Sort callback comparing two strings through pointers.
.ifndef FROM_C_compare_string_pointers
	.section .text.compare_string_pointers,"ax",@progbits
	.globl compare_string_pointers
	.type compare_string_pointers,@function
compare_string_pointers:
	mov rdi, qword ptr [rdi]
	mov rsi, qword ptr [rsi]
	jmp qword ptr [rip + strcmp_ptr]
	int3
	int3
	int3
	int3
	.size compare_string_pointers, . - compare_string_pointers
.endif

// Thunk to the string compare.
.ifndef FROM_C_strcmp
	.section .text.strcmp,"ax",@progbits
	.globl strcmp
	.type strcmp,@function
strcmp:
	jmp qword ptr [rip + strcmp_ptr]
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size strcmp, . - strcmp
.endif

// Prints an assertion failure message and aborts.
.ifndef FROM_C_assert_fail
	.section .text.assert_fail,"ax",@progbits
	.globl assert_fail
	.type assert_fail,@function
assert_fail:
	push rbp
	mov rbp, rsp
	mov r9d, edx
	mov r8, rsi
	mov rax, rdi
	mov rdx, qword ptr [rip + __stderrp_ptr]
	mov rdi, qword ptr [rdx]
	test rax, rax
	jne .L7352c
	lea rsi, [rip + aAssertionFaile]
	mov rdx, rcx
	mov rcx, r8
	mov r8d, r9d
	xor eax, eax
	call qword ptr [rip + fprintf_ptr]
	call qword ptr [rip + abort_ptr]
	ud2
.L7352c:
	lea rsi, [rip + aAssertionFaile_0]
	mov rdx, rcx
	mov rcx, rax
	xor eax, eax
	call qword ptr [rip + fprintf_ptr]
	call qword ptr [rip + abort_ptr]
	ud2
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size assert_fail, . - assert_fail
.endif

// Thunk to the imported local time function.
.ifndef FROM_C_localtime_s
	.section .text.localtime_s,"ax",@progbits
	.globl localtime_s
	.type localtime_s,@function
localtime_s:
	jmp qword ptr [rip + localtime_s_ptr]
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size localtime_s, . - localtime_s
.endif

// Compares two strings ignoring case.
.ifndef FROM_C_strcasecmp
	.section .text.strcasecmp,"ax",@progbits
	.globl strcasecmp
	.type strcasecmp,@function
strcasecmp:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov rbx, rsi
	movzx r14d, byte ptr [rdi]
	test r14d, r14d
	je .L73a6a
	mov r15, rdi
	inc r15
	jmp .L73a3f
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L73a30:
	inc rbx
	movzx r14d, byte ptr [r15]
	inc r15
	test r14d, r14d
	je .L73a6a
.L73a3f:
	movzx r12d, byte ptr [rbx]
	test r12d, r12d
	je .L73a6a
	cmp r14b, r12b
	je .L73a30
	mov edi, r14d
	mov r13, qword ptr [rip + tolower_ptr]
	call r13
	mov rcx, r13
	mov r13d, eax
	mov edi, r12d
	call rcx
	cmp r13d, eax
	je .L73a30
.L73a6a:
	mov r15, qword ptr [rip + tolower_ptr]
	mov edi, r14d
	call r15
	mov r14d, eax
	movzx edi, byte ptr [rbx]
	call r15
	sub r14d, eax
	mov eax, r14d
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
	.size strcasecmp, . - strcasecmp
.endif

// Finds a substring ignoring case.
.ifndef FROM_C_sys_strcasestr
	.section .text.sys_strcasestr,"ax",@progbits
	.globl sys_strcasestr
	.type sys_strcasestr,@function
sys_strcasestr:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov r14, rsi
	mov rbx, rdi
	mov rdi, rsi
	call qword ptr [rip + strlen_ptr]
	cmp byte ptr [rbx], 0
	je .L73aea
	mov r15, rax
	mov r12, qword ptr [rip + strncasecmp_ptr]
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L73ad0:
	mov rdi, rbx
	mov rsi, r14
	mov rdx, r15
	call r12
	test eax, eax
	je .L73aec
	cmp byte ptr [rbx + 1], 0
	lea rbx, [rbx + 1]
	jne .L73ad0
.L73aea:
	xor ebx, ebx
.L73aec:
	mov rax, rbx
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
	.size sys_strcasestr, . - sys_strcasestr
.endif

// Resolves a host and service into a list of socket addresses.
.ifndef FROM_C_sys_getaddrinfo
	.section .text.sys_getaddrinfo,"ax",@progbits
	.globl sys_getaddrinfo
	.type sys_getaddrinfo,@function
sys_getaddrinfo:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 120
	mov dword ptr [rbp - 44], 0
	mov eax, 8
	mov r8, rdi
	or r8, rsi
	je .L73fdd
	mov r13d, 6
	mov r12d, 1
	test rdx, rdx
	je .L73d08
	mov eax, 12
	cmp dword ptr [rdx + 16], 0
	jne .L73fdd
	cmp qword ptr [rdx + 24], 0
	jne .L73fdd
	cmp qword ptr [rdx + 32], 0
	jne .L73fdd
	cmp qword ptr [rdx + 40], 0
	jne .L73fdd
	mov r15d, dword ptr [rdx]
	mov eax, 3
	test r15d, 4294963952
	jne .L73fdd
	test dword ptr [rdx + 4], 4294967293
	jne .L73fec
	mov r8d, dword ptr [rdx + 8]
	mov eax, 10
	cmp r8d, 3
	ja .L73fdd
	mov edx, dword ptr [rdx + 12]
	mov eax, 13
	cmp edx, 17
	ja .L73fdd
	mov r9d, 131139
	bt r9d, edx
	jae .L73fdd
	mov eax, edx
	or eax, r8d
	je .L73d0e
	mov r9d, edx
	xor r9d, 6
	mov eax, r8d
	xor eax, 1
	or eax, edx
	sete al
	or r9d, r8d
	je .L73d0e
	test al, al
	jne .L73d0e
	mov r9d, edx
	xor r9d, 17
	mov eax, r8d
	xor eax, 2
	or eax, edx
	sete al
	or r9d, r8d
	mov r13d, 17
	mov r12d, 2
	je .L73d0e
	test al, al
	jne .L73d0e
	mov eax, edx
	xor eax, 1
	or eax, r8d
	sete al
	xor r8d, 3
	or r8d, edx
	sete dl
	or dl, al
	movzx eax, dl
	lea r12d, [rax + rax + 1]
	xor al, 1
	movzx eax, al
	lea r13d, [rax + 4*rax + 1]
	jmp .L73d0e
.L73d08:
	mov r15d, 1536
.L73d0e:
	test rsi, rsi
	mov qword ptr [rbp - 56], rdi
	je .L73d50
	mov rdi, rsi
	mov rbx, rcx
	call qword ptr [rip + atoi_ptr]
	mov rdi, qword ptr [rbp - 56]
	mov rcx, rbx
	mov r14d, eax
	mov edx, eax
	add edx, 4294901760
	mov eax, 9
	cmp edx, 4294901761
	jb .L73fdd
	test rdi, rdi
	jne .L73d58
	jmp .L73dd3
.L73d50:
	xor r14d, r14d
	test rdi, rdi
	je .L73dd3
.L73d58:
	test r15d, 1024
	jne .L73d84
.L73d61:
	mov rbx, rcx
	test r15b, 4
	jne .L73db4
	lea rsi, [rbp - 44]
	mov rdi, qword ptr [rbp - 56]
	call resolve_host_address
	test eax, eax
	mov rcx, rbx
	jne .L73fd8
	jmp .L73dd3
.L73d84:
	mov qword ptr [rbp - 64], rcx
	lea rdi, [rbp - 72]
	call qword ptr [rip + getifaddrs_ptr]
	test eax, eax
	jne .L73fd8
	mov dword ptr [rbp - 84], r15d
	mov r15, qword ptr [rbp - 72]
	test r15, r15
	je .L73fce
	xor ebx, ebx
	xor eax, eax
	jmp .L73e8c
.L73db4:
	lea rsi, [rbp - 88]
	mov rdi, qword ptr [rbp - 56]
	call qword ptr [rip + __inet_aton_ptr]
	test eax, eax
	je .L73fd8
	mov rcx, rbx
	mov eax, dword ptr [rbp - 88]
	mov dword ptr [rbp - 44], eax
.L73dd3:
	mov qword ptr [rbp - 64], rcx
	mov ebx, r15d
	mov edi, 16
	call qword ptr [rip + malloc_ptr]
	mov r15, rax
	mov eax, 6
	test r15, r15
	je .L73fdd
	mov byte ptr [r15 + 1], 2
	movbe word ptr [r15 + 2], r14w
	mov eax, dword ptr [rbp - 44]
	mov dword ptr [r15 + 4], eax
	mov edi, 48
	call qword ptr [rip + malloc_ptr]
	test rax, rax
	je .L73fa2
	mov qword ptr [rax + 32], r15
	mov dword ptr [rax + 4], 2
	mov dword ptr [rax + 16], 16
	mov dword ptr [rax + 8], r12d
	mov dword ptr [rax + 12], r13d
	mov qword ptr [rax + 24], 0
	mov qword ptr [rax + 40], 0
	test bl, 2
	je .L73e63
	mov rdi, qword ptr [rbp - 56]
	mov r14, rax
	call qword ptr [rip + strdup_ptr]
	mov rcx, rax
	mov rax, r14
	mov qword ptr [r14 + 24], rcx
.L73e63:
	mov rcx, qword ptr [rbp - 64]
	mov qword ptr [rcx], rax
	xor eax, eax
	jmp .L73fdd
.L73e71:
	mov ebx, 1
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L73e80:
	mov r15, qword ptr [r15]
	test r15, r15
	je .L73fb2
.L73e8c:
	mov rcx, qword ptr [r15 + 24]
	test rcx, rcx
	je .L73e80
	mov edx, dword ptr [r15 + 16]
	test dl, 1
	je .L73e80
	movzx esi, byte ptr [rcx + 1]
	cmp esi, 28
	je .L73ec2
	cmp esi, 2
	jne .L73e80
	test ebx, ebx
	jne .L73e71
	movbe ecx, dword ptr [rcx + 4]
	xor ebx, ebx
	cmp ecx, 2130706433
	setne bl
	jmp .L73e80
.L73ec2:
	test eax, eax
	je .L73ecd
	mov eax, 1
	jmp .L73e80
.L73ecd:
	cmp dword ptr [rcx + 8], 0
	jne .L73eea
	cmp dword ptr [rcx + 12], 0
	jne .L73eea
	cmp dword ptr [rcx + 16], 0
	jne .L73eea
	xor eax, eax
	cmp dword ptr [rcx + 20], 16777216
	je .L73e80
.L73eea:
	test dl, 24
	je .L73f07
	cmp byte ptr [rcx + 8], -2
	jne .L73f07
	movzx ecx, byte ptr [rcx + 9]
	and cl, -64
	xor eax, eax
	cmp cl, -128
	je .L73e80
.L73f07:
	mov dword ptr [rbp - 80], ebx
	mov rbx, qword ptr [r15 + 8]
	mov edi, 28
	mov esi, 268435458
	xor edx, edx
	call qword ptr [rip + socket_ptr]
	mov edx, 4294967295
	test eax, eax
	js .L73f93
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [rbp - 128], ymm0
	vmovups ymmword ptr [rbp - 160], ymm0
	mov qword ptr [rbp - 96], 0
	mov edx, 16
	lea rdi, [rbp - 160]
	mov rsi, rbx
	mov ebx, eax
	vzeroupper
	call qword ptr [rip + strlcpy_ptr]
	mov esi, 3225971052
	mov edi, ebx
	lea rdx, [rbp - 160]
	xor eax, eax
	call qword ptr [rip + ioctl_ptr]
	mov dword ptr [rbp - 76], eax
	mov edi, ebx
	call qword ptr [rip + close_ptr]
	mov edx, 4294967295
	cmp dword ptr [rbp - 76], 0
	js .L73f93
	mov eax, 259
	bextr edx, dword ptr [rbp - 124], eax
.L73f93:
	xor eax, eax
	test edx, edx
	sete al
	mov ebx, dword ptr [rbp - 80]
	jmp .L73e80
.L73fa2:
	mov rdi, r15
	call qword ptr [rip + free_ptr]
	mov eax, 6
	jmp .L73fdd
.L73fb2:
	mov rdi, qword ptr [rbp - 72]
	call qword ptr [rip + freeifaddrs_ptr]
	test ebx, ebx
	mov rcx, qword ptr [rbp - 64]
	mov r15d, dword ptr [rbp - 84]
	jne .L73d61
	jmp .L73fd8
.L73fce:
	mov rdi, qword ptr [rbp - 72]
	call qword ptr [rip + freeifaddrs_ptr]
.L73fd8:
	mov eax, 4
.L73fdd:
	add rsp, 120
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L73fec:
	mov eax, 5
	jmp .L73fdd
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size sys_getaddrinfo, . - sys_getaddrinfo
.endif

// Frees a list of resolved addresses.
.ifndef FROM_C_sys_freeaddrinfo
	.section .text.sys_freeaddrinfo,"ax",@progbits
	.globl sys_freeaddrinfo
	.type sys_freeaddrinfo,@function
sys_freeaddrinfo:
	test rdi, rdi
	je .L74056
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov rbx, rdi
	mov r14, qword ptr [rip + free_ptr]
	jmp .L7402e
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L74020:
	mov rdi, rbx
	call r14
	mov rbx, r15
	test r15, r15
	je .L7404c
.L7402e:
	mov rdi, qword ptr [rbx + 24]
	mov r15, qword ptr [rbx + 40]
	test rdi, rdi
	je .L7403e
	call r14
.L7403e:
	mov rdi, qword ptr [rbx + 32]
	test rdi, rdi
	je .L74020
	call r14
	jmp .L74020
.L7404c:
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
.L74056:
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
	.size sys_freeaddrinfo, . - sys_freeaddrinfo
.endif

// Opens a local TCP socket that either connects to or binds a port.
.ifndef FROM_C_open_local_port_socket_92fb0
	.section .text.open_local_port_socket_92fb0,"ax",@progbits
	.globl open_local_port_socket_92fb0
	.type open_local_port_socket_92fb0,@function
open_local_port_socket_92fb0:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 40
	mov r14d, esi
	mov word ptr [rbp - 56], 512
	movbe word ptr [rbp - 54], di
	mov edi, 2
	mov esi, 1
	xor edx, edx
	mov dword ptr [rbp - 52], 16777343
	mov qword ptr [rbp - 48], 0
	call qword ptr [rip + socket_ptr]
	mov dword ptr [rbp - 28], 0
	test eax, eax
	js .L93032
	mov ebx, eax
	test r14d, r14d
	je .L93044
	lea rsi, [rbp - 56]
	mov edi, ebx
	mov edx, 16
	call qword ptr [rip + bind_ptr]
	test eax, eax
	je .L93037
	call qword ptr [rip + __error_ptr]
	mov eax, dword ptr [rax]
	mov dword ptr [rbp - 28], eax
.L9301f:
	mov edi, ebx
	call qword ptr [rip + close_ptr]
	mov ebx, dword ptr [rbp - 28]
	call qword ptr [rip + __error_ptr]
	mov dword ptr [rax], ebx
.L93032:
	mov ebx, 4294967295
.L93037:
	mov eax, ebx
	add rsp, 40
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
.L93044:
	mov r15, qword ptr [rip + fcntl_ptr]
	mov edi, ebx
	mov esi, 3
	xor edx, edx
	xor eax, eax
	call r15
	mov edx, eax
	mov r14d, eax
	mov edi, ebx
	mov esi, 4
	xor eax, eax
	mov dword ptr [rbp - 40], ebx
	mov dword ptr [rbp - 36], 4
	mov dword ptr [rbp - 32], 4
	or edx, 4
	call r15
	lea rsi, [rbp - 56]
	mov edi, ebx
	mov edx, 16
	call qword ptr [rip + connect_ptr]
	test eax, eax
	je .L930f1
	call qword ptr [rip + __error_ptr]
	mov eax, dword ptr [rax]
	mov dword ptr [rbp - 28], eax
	cmp eax, 36
	jne .L930e9
	lea rdi, [rbp - 40]
	mov esi, 1
	mov edx, 2000
	call qword ptr [rip + poll_ptr]
	cmp eax, 1
	jne .L930da
	lea rcx, [rbp - 28]
	lea r8, [rbp - 32]
	mov edi, ebx
	mov esi, 65535
	mov edx, 4103
	call qword ptr [rip + getsockopt_ptr]
	test eax, eax
	je .L930e6
.L930da:
	mov dword ptr [rbp - 28], 60
	jmp .L9301f
.L930e6:
	mov eax, dword ptr [rbp - 28]
.L930e9:
	test eax, eax
	jne .L9301f
.L930f1:
	mov edi, ebx
	mov esi, 4
	mov edx, r14d
	xor eax, eax
	call qword ptr [rip + fcntl_ptr]
	jmp .L93037
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size open_local_port_socket_92fb0, . - open_local_port_socket_92fb0
.endif

// Thunk to the case insensitive string compare.
.ifndef FROM_C_j_strcasecmp_981e0
	.section .text.j_strcasecmp_981e0,"ax",@progbits
	.globl j_strcasecmp_981e0
	.type j_strcasecmp_981e0,@function
j_strcasecmp_981e0:
	jmp strcasecmp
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
	.size j_strcasecmp_981e0, . - j_strcasecmp_981e0
.endif

// Sort callback comparing two pairs of integers.
.ifndef FROM_C_compare_int_pairs_a5bc0
	.section .text.compare_int_pairs_a5bc0,"ax",@progbits
	.globl compare_int_pairs_a5bc0
	.type compare_int_pairs_a5bc0,@function
compare_int_pairs_a5bc0:
	mov eax, dword ptr [rsi]
	cmp dword ptr [rdi], eax
	jne .La5bda
	mov ecx, dword ptr [rsi + 4]
	mov eax, 4294967295
	cmp dword ptr [rdi + 4], ecx
	ja .La5bd9
	setb al
	movzx eax, al
.La5bd9:
	ret
.La5bda:
	setae al
	movzx eax, al
	lea eax, [rax + rax - 1]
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
	.size compare_int_pairs_a5bc0, . - compare_int_pairs_a5bc0
.endif

// Appends bytes to a growing buffer.
.ifndef FROM_C_append_to_buffer_b8a10
	.section .text.append_to_buffer_b8a10,"ax",@progbits
	.globl append_to_buffer_b8a10
	.type append_to_buffer_b8a10,@function
append_to_buffer_b8a10:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov rax, qword ptr [rdi + 8]
	mov r15, qword ptr [rdi + 16]
	mov rbx, rdx
	mov r14, rdi
	add rax, rdx
	cmp rax, r15
	jbe .Lb8a54
	mov rdi, qword ptr [r14]
	lea r15, [rax + rax + 64]
	mov r12, rsi
	mov rsi, r15
	call qword ptr [rip + realloc_ptr]
	test rax, rax
	je .Lb8a6f
	mov rsi, r12
	mov qword ptr [r14], rax
	mov qword ptr [r14 + 16], r15
.Lb8a54:
	test r15, r15
	je .Lb8a77
	mov rdi, qword ptr [r14]
	add rdi, qword ptr [r14 + 8]
	mov rdx, rbx
	call qword ptr [rip + memcpy_ptr]
	add qword ptr [r14 + 8], rbx
	jmp .Lb8a77
.Lb8a6f:
	mov qword ptr [r14 + 16], 0
.Lb8a77:
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size append_to_buffer_b8a10, . - append_to_buffer_b8a10
.endif

// Unsure: clears a counter in an object.
.ifndef FROM_C_reset_wait_count_c8fc0
	.section .text.reset_wait_count_c8fc0,"ax",@progbits
	.globl reset_wait_count_c8fc0
	.type reset_wait_count_c8fc0,@function
reset_wait_count_c8fc0:
	mov dword ptr [rdi + 1176], 0
	ret
	int3
	int3
	int3
	int3
	int3
	.size reset_wait_count_c8fc0, . - reset_wait_count_c8fc0
.endif

// Unsure: runs a routine on an embedded object if the counter is zero.
.ifndef FROM_C_call_object_method_unless_held_c8fd0
	.section .text.call_object_method_unless_held_c8fd0,"ax",@progbits
	.globl call_object_method_unless_held_c8fd0
	.type call_object_method_unless_held_c8fd0,@function
call_object_method_unless_held_c8fd0:
	cmp dword ptr [rdi + 1176], 0
	je .Lc8fda
	ret
.Lc8fda:
	add rdi, 8
	xor esi, esi
	xor edx, edx
	jmp library_171f30
	nop
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size call_object_method_unless_held_c8fd0, . - call_object_method_unless_held_c8fd0
.endif

// Unsure: runs another routine on an embedded object if the counter is zero.
.ifndef FROM_C_call_second_method_unless_held_c8ff0
	.section .text.call_second_method_unless_held_c8ff0,"ax",@progbits
	.globl call_second_method_unless_held_c8ff0
	.type call_second_method_unless_held_c8ff0,@function
call_second_method_unless_held_c8ff0:
	cmp dword ptr [rdi + 1176], 0
	je .Lc8ffa
	ret
.Lc8ffa:
	add rdi, 8
	jmp library_1725b0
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
	.size call_second_method_unless_held_c8ff0, . - call_second_method_unless_held_c8ff0
.endif

// Unsure: raises the counter in an object.
.ifndef FROM_C_increment_hold_count_c9010
	.section .text.increment_hold_count_c9010,"ax",@progbits
	.globl increment_hold_count_c9010
	.type increment_hold_count_c9010,@function
increment_hold_count_c9010:
	inc dword ptr [rdi + 1176]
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
	.size increment_hold_count_c9010, . - increment_hold_count_c9010
.endif

// Unsure: returns 0 if held and ready, else 35.
.ifndef FROM_C_check_object_ready_c9020
	.section .text.check_object_ready_c9020,"ax",@progbits
	.globl check_object_ready_c9020
	.type check_object_ready_c9020,@function
check_object_ready_c9020:
	cmp dword ptr [rdi + 1176], 0
	mov eax, 35
	je .Lc9040
	cmp byte ptr [rdi + 588], 0
	je .Lc9040
	cmp dword ptr [rdi + 328], 0
	je .Lc9041
.Lc9040:
	ret
.Lc9041:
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
	.size check_object_ready_c9020, . - check_object_ready_c9020
.endif

// Unsure: returns a 48 byte block of an object if it is valid.
.ifndef FROM_C_get_object_data_block_c9050
	.section .text.get_object_data_block_c9050,"ax",@progbits
	.globl get_object_data_block_c9050
	.type get_object_data_block_c9050,@function
get_object_data_block_c9050:
	mov rax, rdi
	test rsi, rsi
	je .Lc905e
	mov dword ptr [rsi], 48
.Lc905e:
	cmp byte ptr [rax + 588], 0
	je .Lc9070
	cmp dword ptr [rax + 328], 0
	je .Lc9073
.Lc9070:
	xor eax, eax
	ret
.Lc9073:
	add rax, 8
	ret
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size get_object_data_block_c9050, . - get_object_data_block_c9050
.endif

// Converts a short UTF-8 text to 16 bit characters.
.ifndef FROM_C_utf8_to_utf16_d2e10
	.section .text.utf8_to_utf16_d2e10,"ax",@progbits
	.globl utf8_to_utf16_d2e10
	.type utf8_to_utf16_d2e10,@function
utf8_to_utf16_d2e10:
	movzx r8d, byte ptr [rsi]
	test r8b, r8b
	je .Ld2eca
	push rbx
	xor ecx, ecx
	mov edx, 63
	xor eax, eax
.Ld2e27:
	movzx r8d, r8b
	test r8b, r8b
	jns .Ld2ea1
	mov r10d, r8d
	mov r9d, 1
	and r10d, -32
	cmp r10d, 192
	je .Ld2e5c
	mov r10d, r8d
	mov r9d, 2
	and r10d, -16
	cmp r10d, 224
	jne .Ld2ec5
.Ld2e5c:
	shrx r10d, edx, r9d
	and r8d, r10d
	mov r10d, r9d
	inc r9d
	add r10, rsi
	inc rsi
.Ld2e70:
	movzx r11d, byte ptr [rsi]
	mov ebx, r11d
	and ebx, -64
	cmp ebx, 128
	jne .Ld2ec5
	mov ebx, r8d
	and r11d, 63
	inc rsi
	dec r9d
	shl ebx, 6
	mov r8d, r11d
	or r8d, ebx
	cmp r9d, 1
	jg .Ld2e70
	mov rsi, r10
.Ld2ea1:
	mov word ptr [rdi + 2*rcx], r8w
	inc eax
	movzx r8d, byte ptr [rsi + 1]
	test r8b, r8b
	je .Ld2ec7
	inc rsi
	cmp rcx, 30
	lea rcx, [rcx + 1]
	jb .Ld2e27
	jmp .Ld2ec7
.Ld2ec5:
	mov eax, ecx
.Ld2ec7:
	pop rbx
	jmp .Ld2ecc
.Ld2eca:
	xor eax, eax
.Ld2ecc:
	mov eax, eax
	mov word ptr [rdi + 2*rax], 0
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
	.size utf8_to_utf16_d2e10, . - utf8_to_utf16_d2e10
.endif

// Returns the monotonic clock in milliseconds.
.ifndef FROM_C_get_monotonic_ms
	.section .text.get_monotonic_ms,"ax",@progbits
	.globl get_monotonic_ms
	.type get_monotonic_ms,@function
get_monotonic_ms:
	push rbp
	mov rbp, rsp
	sub rsp, 16
	lea rsi, [rbp - 16]
	mov edi, 4
	call qword ptr [rip + clock_gettime_ptr]
	movabs rax, 4835703278458516699
	imul rcx, qword ptr [rbp - 16], 1000
	imul qword ptr [rbp - 8]
	mov rax, rdx
	sar rdx, 18
	shr rax, 63
	add rax, rdx
	add rax, rcx
	add rsp, 16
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
	.size get_monotonic_ms, . - get_monotonic_ms
.endif

// Thunk to malloc.
.ifndef FROM_C_malloc_thunk
	.section .text.malloc_thunk,"ax",@progbits
	.globl malloc_thunk
	.type malloc_thunk,@function
malloc_thunk:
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
	.size malloc_thunk, . - malloc_thunk
.endif

// Thunk to free.
.ifndef FROM_C_free_thunk
	.section .text.free_thunk,"ax",@progbits
	.globl free_thunk
	.type free_thunk,@function
free_thunk:
	jmp qword ptr [rip + free_ptr]
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size free_thunk, . - free_thunk
.endif

// Thunk to free.
.ifndef FROM_C_drwav_free_thunk
	.section .text.drwav_free_thunk,"ax",@progbits
	.globl drwav_free_thunk
	.type drwav_free_thunk,@function
drwav_free_thunk:
	jmp qword ptr [rip + free_ptr]
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size drwav_free_thunk, . - drwav_free_thunk
.endif

// Thunk to realloc.
.ifndef FROM_C_realloc_thunk
	.section .text.realloc_thunk,"ax",@progbits
	.globl realloc_thunk
	.type realloc_thunk,@function
realloc_thunk:
	jmp qword ptr [rip + realloc_ptr]
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size realloc_thunk, . - realloc_thunk
.endif

// Thunk to malloc.
.ifndef FROM_C_malloc_thunk_wav
	.section .text.malloc_thunk_wav,"ax",@progbits
	.globl malloc_thunk_wav
	.type malloc_thunk_wav,@function
malloc_thunk_wav:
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
	.size malloc_thunk_wav, . - malloc_thunk_wav
.endif

// Thunk to realloc.
.ifndef FROM_C_realloc_thunk_wav
	.section .text.realloc_thunk_wav,"ax",@progbits
	.globl realloc_thunk_wav
	.type realloc_thunk_wav,@function
realloc_thunk_wav:
	jmp qword ptr [rip + realloc_ptr]
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size realloc_thunk_wav, . - realloc_thunk_wav
.endif

// Thunk to malloc.
.ifndef FROM_C_malloc_thunk_flac
	.section .text.malloc_thunk_flac,"ax",@progbits
	.globl malloc_thunk_flac
	.type malloc_thunk_flac,@function
malloc_thunk_flac:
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
	.size malloc_thunk_flac, . - malloc_thunk_flac
.endif

// Thunk to realloc.
.ifndef FROM_C_realloc_thunk_flac
	.section .text.realloc_thunk_flac,"ax",@progbits
	.globl realloc_thunk_flac
	.type realloc_thunk_flac,@function
realloc_thunk_flac:
	jmp qword ptr [rip + realloc_ptr]
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size realloc_thunk_flac, . - realloc_thunk_flac
.endif

// Thunk to free.
.ifndef FROM_C_free_thunk_flac
	.section .text.free_thunk_flac,"ax",@progbits
	.globl free_thunk_flac
	.type free_thunk_flac,@function
free_thunk_flac:
	jmp qword ptr [rip + free_ptr]
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size free_thunk_flac, . - free_thunk_flac
.endif

// Converts a time into the caller's calendar structure.
.ifndef FROM_C_sys_gmtime_r
	.section .text.sys_gmtime_r,"ax",@progbits
	.globl sys_gmtime_r
	.type sys_gmtime_r,@function
sys_gmtime_r:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rbx, rsi
	mov rdi, qword ptr [rdi]
	call convert_seconds_to_tm
	test eax, eax
	js .L152c87
	mov dword ptr [rbx + 32], 0
	vxorps xmm0, xmm0, xmm0
	vmovups xmmword ptr [rbx + 40], xmm0
	jmp .L152c95
.L152c87:
	call qword ptr [rip + __error_ptr]
	mov dword ptr [rax], 84
	xor ebx, ebx
.L152c95:
	mov rax, rbx
	add rsp, 8
	pop rbx
	pop rbp
	ret
	int3
	.size sys_gmtime_r, . - sys_gmtime_r
.endif

// Splits seconds since 1970 into calendar fields.
.ifndef FROM_C_convert_seconds_to_tm
	.section .text.convert_seconds_to_tm,"ax",@progbits
	.globl convert_seconds_to_tm
	.type convert_seconds_to_tm,@function
convert_seconds_to_tm:
	movabs rax, -67908586878892801
	add rax, rdi
	mov ecx, 4294967295
	movabs rdx, -135817173789408001
	cmp rax, rdx
	jb .L152f36
	add rdi, -951868800
	movabs rdx, 1749024623285053783
	mov rax, rdi
	imul rdx
	mov r8, rdx
	mov rax, rdx
	shr rax, 63
	sar r8, 13
	add r8, rax
	imul rax, r8, 86400
	sub rdi, rax
	lea r10d, [rdi + 86400]
	mov r11, rdi
	sar r11, 31
	test edi, edi
	cmovns r10d, edi
	lea r9, [r11 + r8 + 3]
	movabs rdx, 5270498306774157605
	mov rax, r9
	imul rdx
	lea rdi, [r11 + r8]
	mov rax, rdx
	shr rax, 63
	shr rdx
	add edx, eax
	lea eax, [8*rdx]
	sub edx, eax
	lea r8d, [r9 + rdx + 7]
	mov eax, r9d
	add eax, edx
	cmovns r8d, eax
	movabs rdx, 4137408090565272301
	mov rax, rdi
	imul rdx
	mov rax, rdx
	shr rax, 63
	sar rdx, 15
	add rdx, rax
	imul rax, rdx, 146097
	sub rdi, rax
	lea r9d, [rdi + 146097]
	test edi, edi
	cmovns r9d, edi
	lea r11d, [r9 - 146096]
	mov eax, 3
	cmp r11d, 36524
	jb .L152da2
	mov eax, r9d
	shr eax, 2
	imul rax, rax, 963321983
	shr rax, 43
.L152da2:
	push rbp
	push r15
	push r14
	push r12
	push rbx
	sar rdi, 31
	imul r11d, eax, 4294930772
	lea ebx, [r11 + r9]
	lea r9d, [r11 + r9 - 36525]
	mov r11d, 24
	cmp r9d, 1461
	jb .L152de8
	movsxd r9, ebx
	imul r11, r9, 376287347
	mov r9, r11
	shr r9, 63
	sar r11, 39
	add r11d, r9d
.L152de8:
	add rdi, rdx
	imul edx, r11d, 4294965835
	lea r9d, [rdx + rbx]
	lea edx, [rdx + rbx - 1460]
	mov ebx, 3
	cmp edx, 365
	jb .L152e25
	movsxd rdx, r9d
	imul rbx, rdx, -1282606671
	shr rbx, 32
	add ebx, r9d
	mov edx, ebx
	shr edx, 31
	sar ebx, 8
	add ebx, edx
.L152e25:
	imul r14d, ebx, 4294966931
	lea edx, [r14 + r9]
	test ebx, ebx
	sete bpl
	test r11d, r11d
	setne r15b
	test eax, eax
	sete r12b
	or r12b, r15b
	and r12b, bpl
	movzx r15d, r12b
	lea ebp, [r15 + rdx + 59]
	cmp edx, 306
	lea r9d, [r14 + r9 - 306]
	cmovl r9d, ebp
	imul eax, eax, 100
	lea r11d, [rax + 4*r11]
	add r11d, ebx
	imul rax, rdi, 400
	movsxd rdi, r11d
	add rax, rdi
	xor edi, edi
	cmp edx, 31
	jl .L152eb1
	mov r11d, 31
	xor edi, edi
	lea rbx, [rip + runtime_data_3499a70]
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L152ea0:
	sub edx, r11d
	movsx r11d, byte ptr [rdi + rbx + 1]
	inc rdi
	cmp edx, r11d
	jge .L152ea0
.L152eb1:
	cmp edi, 10
	sbb rax, -1
	lea r11, [rax - 2147483548]
	movabs rbx, -4294967296
	cmp r11, rbx
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	jb .L152f36
	lea ecx, [rdi - 12]
	cmp edi, 10
	cmovb ecx, edi
	add eax, 100
	mov dword ptr [rsi + 20], eax
	add ecx, 2
	mov dword ptr [rsi + 16], ecx
	inc edx
	mov dword ptr [rsi + 12], edx
	mov dword ptr [rsi + 24], r8d
	mov dword ptr [rsi + 28], r9d
	mov eax, r10d
	mov ecx, 2443359173
	imul rcx, rax
	shr rcx, 43
	mov edx, 2290649225
	imul rdx, rax
	mov dword ptr [rsi + 8], ecx
	shr rdx, 37
	imul rax, rdx, 143165577
	shr rax, 33
	imul eax, eax, 60
	imul ecx, edx, 60
	sub edx, eax
	mov dword ptr [rsi + 4], edx
	sub r10d, ecx
	mov dword ptr [rsi], r10d
	xor ecx, ecx
.L152f36:
	mov eax, ecx
	ret
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size convert_seconds_to_tm, . - convert_seconds_to_tm
.endif

// Converts a time into a static calendar structure.
.ifndef FROM_C_sys_gmtime
	.section .text.sys_gmtime,"ax",@progbits
	.globl sys_gmtime
	.type sys_gmtime,@function
sys_gmtime:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	mov rdi, qword ptr [rdi]
	lea rbx, [rip + runtime_data_54b1770]
	mov rsi, rbx
	call convert_seconds_to_tm
	test eax, eax
	js .L152f74
	mov dword ptr [rip + runtime_int_54b1790], 0
	vxorps xmm0, xmm0, xmm0
	vmovups xmmword ptr [rip + runtime_block_54b1798], xmm0
	jmp .L152f82
.L152f74:
	call qword ptr [rip + __error_ptr]
	mov dword ptr [rax], 84
	xor ebx, ebx
.L152f82:
	mov rax, rbx
	add rsp, 8
	pop rbx
	pop rbp
	ret
	int3
	int3
	int3
	int3
	.size sys_gmtime, . - sys_gmtime
.endif
