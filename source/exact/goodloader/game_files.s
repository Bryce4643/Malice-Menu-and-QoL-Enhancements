// The exact code of goodloader/game_files.c, function by function. Assembled, it is byte for byte what the original has.
	.include "goodloader/names.inc"
	.intel_syntax noprefix

.ifndef FROM_C_watch
	.section .text.watch,"ax",@progbits
	.globl watch
	.type watch,@function
watch:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 6520
	mov r14d, esi
	mov ebx, edi
	lea rsi, [rbp - 6560]
	mov edi, 4
	call qword ptr [rip + clock_gettime_ptr]
	movabs rdx, 4835703278458516699
	mulx r15, r15, qword ptr [rbp - 6552]
	cmp dword ptr [rip + g_run], ebx
	jne .L3b15e
	imul rax, qword ptr [rbp - 6560], 1000
	mov rsi, qword ptr [rip + long_670270]
	shr r15, 18
	add r15, rax
	test rsi, rsi
	je .L3b12f
	vxorps xmm0, xmm0, xmm0
	lea rdx, [rbp - 6560]
	mov ecx, 192
	mov edi, ebx
	vmovups ymmword ptr [rbp - 6400], ymm0
	vmovups ymmword ptr [rbp - 6432], ymm0
	vmovups ymmword ptr [rbp - 6464], ymm0
	vmovups ymmword ptr [rbp - 6496], ymm0
	vmovups ymmword ptr [rbp - 6528], ymm0
	vmovups ymmword ptr [rbp - 6560], ymm0
	vzeroupper
	.byte 0x67,0xe8,0x59,0x5b,0x06,0x00
	test eax, eax
	je .L3b13c
	call qword ptr [rip + getpid_ptr]
	cmp dword ptr [rip + g_own_known], 0
	je .L3b15e
	mov edi, eax
	mov r15d, eax
	.byte 0x67,0xe8,0x8b,0x1b,0x06,0x00
	mov rsi, qword ptr [rip + g_own_authid]
	cmp rax, rsi
	je .L3b15e
	mov edi, r15d
	.byte 0x67,0xe8,0x66,0x1c,0x06,0x00
	lea rsi, [rip + data_6b2f10]
	mov edi, r15d
	.byte 0x67,0xe8,0x36,0x1d,0x06,0x00
	xor r12d, r12d
	jmp .L3b161
.L3b12f:
	mov rdi, r15
	call run_lives
	xor r12d, r12d
	jmp .L3b161
.L3b13c:
	mov eax, dword ptr [rbp - 6536]
	mov ecx, dword ptr [rip + data_6702d0]
	cmp eax, ecx
	jb .L3b15e
	mov edx, dword ptr [rbp - 6540]
	cmp edx, dword ptr [rip + data_6702cc]
	jae .L3b232
.L3b15e:
	xor r12d, r12d
.L3b161:
	movzx eax, r12b
	or eax, r14d
	je .L3b18c
	mov edi, ebx
	vzeroupper
	call print_log
	cmp dword ptr [rip + int_6702ac], 0
	je .L3b18c
	mov dword ptr [rip + int_6702ac], 0
	call state_write
.L3b18c:
	test r12b, r12b
	je .L3b21d
	lea rsi, [rbp - 6560]
	mov edi, 4
	vzeroupper
	call qword ptr [rip + clock_gettime_ptr]
	movabs rdx, 4835703278458516699
	imul rax, qword ptr [rbp - 6560], 1000
	mov edi, ebx
	mulx rcx, rcx, qword ptr [rbp - 6552]
	lea rdx, [rbp - 6560]
	mov dword ptr [rbp - 6560], 3
	shr rcx, 18
	add rcx, rax
	mov eax, dword ptr [rip + data_6702c0]
	mov dword ptr [rip + int_6702a4], eax
	mov eax, dword ptr [rip + data_6702d0]
	mov dword ptr [rip + int_6702a0], eax
	mov qword ptr [rip + long_670288], rcx
	mov byte ptr [rip + byte_670417], 0
	mov ecx, 4
	mov rsi, qword ptr [rip + long_670270]
	add rsi, 8
	call mem_write
.L3b21d:
	add rsp, 6520
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
.L3b232:
	cmp eax, ecx
	je .L3b23d
	mov qword ptr [rip + long_670280], r15
.L3b23d:
	mov eax, dword ptr [rbp - 6524]
	mov ecx, dword ptr [rip + data_6702dc]
	mov edx, dword ptr [rbp - 6528]
	cmp edx, dword ptr [rip + block_6702d8]
	je .L3b264
	xor edx, edx
	cmp eax, ecx
	setne dl
	mov dword ptr [rip + int_6702b0], edx
.L3b264:
	cmp eax, ecx
	je .L3b291
	mov rax, qword ptr [rip + long_670298]
	test rax, rax
	je .L3b283
	mov rcx, r15
	sub rcx, rax
	cmp rcx, 5001
	jb .L3b28a
.L3b283:
	mov qword ptr [rip + long_670290], r15
.L3b28a:
	mov qword ptr [rip + long_670298], r15
.L3b291:
	mov rdi, r15
	call run_lives
	cmp dword ptr [rip + int_6702a4], 0
	je .L3b2ff
	mov eax, dword ptr [rbp - 6536]
	sub eax, dword ptr [rip + int_6702a0]
	cmp eax, 121
	jb .L3b2ff
	sub r15, qword ptr [rip + long_670288]
	cmp r15, 10001
	jb .L3b2ff
	lea rsi, [rip + aTheGameGoesOnA]
	xor edi, edi
	xor eax, eax
	mov dword ptr [rbp - 52], 0
	mov dword ptr [rip + int_6702a4], 0
	call say_for
	mov rsi, qword ptr [rip + long_670270]
	lea rdx, [rbp - 52]
	mov ecx, 4
	mov edi, ebx
	add rsi, 8
	call mem_write
.L3b2ff:
	vmovups ymm1, ymmword ptr [rbp - 6528]
	mov ecx, dword ptr [rbp - 6532]
	mov r13d, dword ptr [rip + data_6702cc]
	vmovups ymm2, ymmword ptr [rbp - 6496]
	vmovups ymm0, ymmword ptr [rbp - 6560]
	mov eax, dword ptr [rbp - 6552]
	mov r15d, dword ptr [rbp - 6540]
	mov dword ptr [rbp - 48], ecx
	mov ecx, dword ptr [rip + data_6702d4]
	dec eax
	cmp eax, 2
	setb r12b
	vmovups ymmword ptr [rip + block_6702d8], ymm1
	vmovups ymm1, ymmword ptr [rbp - 6464]
	vmovups ymmword ptr [rip + block_6702f8], ymm2
	vmovups ymm2, ymmword ptr [rbp - 6432]
	mov dword ptr [rbp - 44], ecx
	vmovups ymmword ptr [rip + block_6702b8], ymm0
	vmovups ymmword ptr [rip + block_670318], ymm1
	vmovups ymm1, ymmword ptr [rbp - 6400]
	vmovups ymmword ptr [rip + block_670338], ymm2
	vmovups ymmword ptr [rip + block_670358], ymm1
	cmp r15d, r13d
	jne .L3b398
	cmp eax, 1
	ja .L3b3d7
.L3b398:
	mov esi, 192
	add rsi, qword ptr [rip + long_670270]
	lea rdx, [rbp - 6368]
	mov ecx, 6304
	mov edi, ebx
	vzeroupper
	call mem_read
	test eax, eax
	jne .L3b3d7
	lea rdi, [rip + data_670378]
	mov edx, 6304
	lea rsi, [rbp - 6368]
	call qword ptr [rip + memcpy_ptr]
.L3b3d7:
	cmp r15d, r13d
	je .L3b3ee
	vzeroupper
	call mods_take
	mov dword ptr [rip + int_6702ac], 1
.L3b3ee:
	mov eax, dword ptr [rbp - 44]
	cmp dword ptr [rbp - 48], eax
	je .L3b161
	vzeroupper
	call watch_costs
	jmp .L3b161
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size watch, . - watch
.endif

.ifndef FROM_C_watch_costs
	.section .text.watch_costs,"ax",@progbits
	.globl watch_costs
	.type watch_costs,@function
watch_costs:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 1976
	lea rdi, [rbp - 592]
	mov edx, 528
	xor esi, esi
	call qword ptr [rip + memset_ptr]
	lea rax, [rip + aGoodloader]
	mov r9d, dword ptr [rip + data_670368]
	mov qword ptr [rbp - 592], rax
	mov eax, dword ptr [rip + int_6a0748]
	mov dword ptr [rbp - 584], r9d
	test eax, eax
	jle .L43d27
	imul rcx, rax, 664
	xor edx, edx
	lea rsi, [rip + g_mods]
	.byte 0x66,0x90
.L43d10:
	mov dword ptr [rdx + rsi + 652], 0
	add rdx, 664
	cmp rcx, rdx
	jne .L43d10
.L43d27:
	mov ecx, dword ptr [rip + data_6702c8]
	mov qword ptr [rbp - 56], rax
	test ecx, ecx
	je .L43eb1
	mov edi, dword ptr [rip + g_code_count]
	cmp ecx, 32
	mov eax, 32
	mov ebx, 47
	cmovb eax, ecx
	xor r8d, r8d
	mov qword ptr [rbp - 64], rax
	jmp .L43db0
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L43d60:
	lea rax, [rip + data_6b2f30]
	lea rcx, [rip + g_run]
	lea rdx, [rip + g_mods]
	movsxd rax, dword ptr [r13 + rax + 96]
	mov ecx, dword ptr [rcx + 4*r8 + 128]
	imul rax, rax, 664
	add dword ptr [rax + rdx + 652], ecx
.L43d90:
	lea rax, [rip + g_run]
	mov r9d, dword ptr [rbp - 44]
	add r9d, dword ptr [rax + 4*r8 + 128]
	inc r8
	cmp r8, qword ptr [rbp - 64]
	je .L43eb1
.L43db0:
	mov dword ptr [rbp - 44], r9d
	test edi, edi
	jle .L43d90
	lea rcx, [r8 + 2*r8]
	lea rax, [rip + g_run]
	lea r9, [rip + data_6b2f31]
	xor r12d, r12d
	shl rcx, 6
	lea rcx, [rcx + rax + 432]
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L43de0:
	imul r13, r12, 100
	lea rax, [rip + data_6b2f30]
	xor r10d, r10d
	movzx esi, byte ptr [r13 + rax]
	test sil, sil
	je .L43e60
	mov r15, r9
	mov r14, rcx
	nop
.L43e00:
	mov r11d, esi
	lea eax, [rsi - 65]
	movzx edx, sil
	or r11b, 32
	cmp sil, 92
	cmove edx, ebx
	cmp al, 26
	movzx eax, byte ptr [r14]
	movzx esi, r11b
	cmovae esi, edx
	mov r11d, eax
	lea edx, [rax - 65]
	or r11b, 32
	cmp al, 92
	cmove eax, ebx
	cmp dl, 26
	movzx edx, r11b
	cmovae edx, eax
	cmp sil, dl
	jne .L43e70
	movzx esi, byte ptr [r15]
	inc r14
	inc r15
	test sil, sil
	jne .L43e00
	jmp .L43e74
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L43e60:
	mov r14, rcx
	jmp .L43e74
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L43e70:
	movzx r10d, sil
.L43e74:
	movzx eax, byte ptr [r14]
	mov esi, eax
	lea edx, [rax - 65]
	or sil, 32
	cmp al, 92
	cmove eax, ebx
	cmp dl, 26
	movzx edx, sil
	cmovae edx, eax
	movzx eax, dl
	cmp r10d, eax
	je .L43d60
	inc r12
	add r9, 100
	cmp r12, rdi
	jne .L43de0
	jmp .L43d90
.L43eb1:
	mov rdx, qword ptr [rbp - 56]
	mov r15d, 1
	test edx, edx
	jle .L43f0c
	mov ecx, 1
	lea rdi, [rip + g_mods]
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L43ed0:
	mov esi, dword ptr [rdi + 652]
	cmp esi, 50
	jb .L43ef7
	movsxd r15, r15d
	mov rax, r15
	inc r15d
	shl rax, 4
	mov qword ptr [rbp + rax - 592], rdi
	mov dword ptr [rbp + rax - 584], esi
.L43ef7:
	cmp rcx, rdx
	jae .L43f0c
	add rdi, 664
	inc rcx
	cmp r15d, 33
	jl .L43ed0
.L43f0c:
	mov dword ptr [rip + int_6702ac], 1
	mov dword ptr [rip + int_6a0768], 1
	cmp r9d, 5000
	jae .L43f47
	mov eax, dword ptr [rip + watch_costs_told]
	mov ecx, eax
	sub ecx, r9d
	neg ecx
	sub eax, r9d
	cmovb eax, ecx
	cmp eax, 2000
	jb .L441f1
.L43f47:
	mov eax, r9d
	lea rdx, [rip + aModsUUMsAFrame]
	lea rdi, [rbp - 2000]
	mov esi, 1400
	mov dword ptr [rip + watch_costs_told], r9d
	imul r8, rax, 1374389535
	imul rcx, rax, 274877907
	shr r8, 37
	shr rcx, 38
	imul rax, r8, 429496730
	shr rax, 32
	add eax, eax
	lea eax, [rax + 4*rax]
	sub r8d, eax
	xor eax, eax
	call qword ptr [rip + snprintf_ptr]
	mov ebx, eax
	test r15d, r15d
	je .L440a1
	mov r12d, r15d
	mov r14d, r15d
	jmp .L44042
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L43fb0:
	movsxd r13, eax
	movsxd rcx, ebx
	mov esi, 1400
	lea rdx, [rip + data_d2228]
	sub rsi, rcx
	lea rdi, [rbp + rcx - 2000]
	cmp r14d, r15d
	lea rcx, [rip + text_d316d]
	mov rax, r13
	cmove rcx, rdx
	shl rax, 4
	mov r8, qword ptr [rbp + rax - 592]
	mov eax, dword ptr [rbp + rax - 584]
	imul r9, rax, 274877907
	imul rax, rax, 1374389535
	shr rax, 37
	shr r9, 38
	imul rdx, rax, 429496730
	shr rdx, 32
	add edx, edx
	lea edx, [rdx + 4*rdx]
	sub eax, edx
	lea rdx, [rip + aSSUU]
	mov dword ptr [rsp], eax
	xor eax, eax
	call qword ptr [rip + snprintf_ptr]
	add ebx, eax
.L4402d:
	shl r13, 4
	dec r14d
	mov dword ptr [rbp + r13 - 584], 0
	je .L440a1
.L44042:
	mov eax, 0
	cmp r15d, 2
	jl .L44090
	xor esi, esi
	mov ecx, 1
	lea rdx, [rbp - 568]
	jmp .L4406e
	nop dword ptr [rax]
.L44060:
	inc rcx
	add rdx, 16
	mov esi, eax
	cmp r12, rcx
	je .L44090
.L4406e:
	movsxd r8, esi
	mov eax, ecx
	mov edi, dword ptr [rdx]
	shl r8, 4
	cmp edi, dword ptr [rbp + r8 - 584]
	ja .L44060
	mov eax, esi
	jmp .L44060
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L44090:
	cmp ebx, 1400
	jl .L43fb0
	movsxd r13, eax
	jmp .L4402d
.L440a1:
	mov eax, dword ptr [rip + data_67036c]
	cmp eax, 100
	jb .L4410a
	cmp ebx, 1400
	jge .L4410a
	mov eax, eax
	movsxd rcx, ebx
	mov esi, 1400
	lea rdx, [rip + aSUUOfIt]
	imul r9, rax, 1374389535
	imul r8, rax, 274877907
	lea rdi, [rbp + rcx - 2000]
	sub rsi, rcx
	lea rcx, [rip + aTexts]
	shr r9, 37
	shr r8, 38
	imul rax, r9, 429496730
	shr rax, 32
	add eax, eax
	lea eax, [rax + 4*rax]
	sub r9d, eax
	xor eax, eax
	call qword ptr [rip + snprintf_ptr]
	add ebx, eax
.L4410a:
	mov eax, dword ptr [rip + data_670370]
	cmp eax, 100
	jb .L44173
	cmp ebx, 1399
	jg .L44173
	mov eax, eax
	movsxd rcx, ebx
	mov esi, 1400
	lea rdx, [rip + aSUUOfIt]
	imul r9, rax, 1374389535
	imul r8, rax, 274877907
	lea rdi, [rbp + rcx - 2000]
	sub rsi, rcx
	lea rcx, [rip + aMemoryQueries]
	shr r9, 37
	shr r8, 38
	imul rax, r9, 429496730
	shr rax, 32
	add eax, eax
	lea eax, [rax + 4*rax]
	sub r9d, eax
	xor eax, eax
	call qword ptr [rip + snprintf_ptr]
	add ebx, eax
.L44173:
	mov eax, dword ptr [rip + data_670374]
	cmp eax, 100
	jb .L441da
	cmp ebx, 1399
	jg .L441da
	mov eax, eax
	movsxd rcx, ebx
	mov esi, 1400
	lea rdx, [rip + aSUUOfIt]
	imul r9, rax, 1374389535
	imul r8, rax, 274877907
	lea rdi, [rbp + rcx - 2000]
	sub rsi, rcx
	lea rcx, [rip + aFaults]
	shr r9, 37
	shr r8, 38
	imul rax, r9, 429496730
	shr rax, 32
	add eax, eax
	lea eax, [rax + 4*rax]
	sub r9d, eax
	xor eax, eax
	call qword ptr [rip + snprintf_ptr]
.L441da:
	lea rsi, [rip + aS_1]
	lea rdx, [rbp - 2000]
	xor edi, edi
	xor eax, eax
	call say_for
.L441f1:
	add rsp, 1976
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
	.size watch_costs, . - watch_costs
.endif

.ifndef FROM_C_watch_begin
	.section .text.watch_begin,"ax",@progbits
	.globl watch_begin
	.type watch_begin,@function
watch_begin:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 40
	mov r14d, edi
	mov edi, dword ptr [rip + fd]
	mov rbx, rdx
	mov r15, rsi
	test edi, edi
	js .L48686
	call qword ptr [rip + close_ptr]
.L48686:
	lea rdi, [rip + g_run]
	mov edx, 6576
	xor esi, esi
	call qword ptr [rip + memset_ptr]
	test r15, r15
	je .L48705
	add r15, 440
	lea rdx, [rip + long_670270]
	mov ecx, 8
	mov edi, r14d
	mov rsi, r15
	.byte 0x67,0xe8,0x82,0x85,0x05,0x00
	test eax, eax
	je .L48791
	call qword ptr [rip + getpid_ptr]
	cmp dword ptr [rip + g_own_known], 0
	je .L48705
	mov edi, eax
	mov r15d, eax
	.byte 0x67,0xe8,0xb0,0x45,0x05,0x00
	mov rsi, qword ptr [rip + g_own_authid]
	cmp rax, rsi
	je .L48705
	mov edi, r15d
	.byte 0x67,0xe8,0x8b,0x46,0x05,0x00
	lea rsi, [rip + data_6b2f10]
	mov edi, r15d
	.byte 0x67,0xe8,0x5b,0x47,0x05,0x00
.L48705:
	mov qword ptr [rip + long_670270], 0
.L48710:
	mov eax, r14d
	vxorps xmm0, xmm0, xmm0
	mov dword ptr [rip + g_run], r14d
	mov qword ptr [rip + long_670280], rbx
	mov qword ptr [rip + long_670278], rbx
	mov qword ptr [rbp - 56], rax
	movabs rax, -9223372036854644741
	mov qword ptr [rbp - 48], rax
	vmovups xmmword ptr [rbp - 40], xmm0
	call qword ptr [rip + kqueue_ptr]
	mov dword ptr [rip + fd], eax
	test eax, eax
	js .L48786
	lea rsi, [rbp - 56]
	mov edi, eax
	mov edx, 1
	xor ecx, ecx
	xor r8d, r8d
	xor r9d, r9d
	call qword ptr [rip + kevent_ptr]
	test eax, eax
	je .L48786
	mov edi, dword ptr [rip + fd]
	call qword ptr [rip + close_ptr]
	mov dword ptr [rip + fd], 4294967295
.L48786:
	add rsp, 40
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
.L48791:
	mov rsi, qword ptr [rip + long_670270]
	test rsi, rsi
	je .L48710
	add rsi, 36
	lea rdx, [rip + data_6702dc]
	mov ecx, 4
	mov edi, r14d
	mov dword ptr [rip + data_6702dc], 0
	.byte 0x67,0xe8,0x7c,0x84,0x05,0x00
	test eax, eax
	je .L48710
	call qword ptr [rip + getpid_ptr]
	cmp dword ptr [rip + g_own_known], 0
	je .L4880b
	mov edi, eax
	mov r15d, eax
	.byte 0x67,0xe8,0xaa,0x44,0x05,0x00
	mov rsi, qword ptr [rip + g_own_authid]
	cmp rax, rsi
	je .L4880b
	mov edi, r15d
	.byte 0x67,0xe8,0x85,0x45,0x05,0x00
	lea rsi, [rip + data_6b2f10]
	mov edi, r15d
	.byte 0x67,0xe8,0x55,0x46,0x05,0x00
.L4880b:
	mov dword ptr [rip + data_6702dc], 0
	jmp .L48710
	int3
	int3
	int3
	int3
	int3
	int3
	.size watch_begin, . - watch_begin
.endif

.ifndef FROM_C_patch
	.section .text.patch,"ax",@progbits
	.globl patch
	.type patch,@function
patch:
	push rbp
	mov rbp, rsp
	sub rsp, 16
	sub rdx, rsi
	lea rax, [rdx + 2147483643]
	shr rax, 32
	jne .L48c89
	add edx, -5
	mov byte ptr [rbp - 5], -23
	mov ecx, 5
	mov dword ptr [rbp - 4], edx
	lea rdx, [rbp - 5]
	call mem_write
	test eax, eax
	je .L48c9e
	lea rdi, [rip + aPatchFailed]
	xor eax, eax
	call say
	mov eax, 4294967295
	jmp .L48ca0
.L48c89:
	lea rdi, [rip + aTargetOutOfRea]
	xor eax, eax
	call say
	mov eax, 4294967294
	jmp .L48ca0
.L48c9e:
	xor eax, eax
.L48ca0:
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
	.size patch, . - patch
.endif

.ifndef FROM_C_disk_clear
	.section .text.disk_clear,"ax",@progbits
	.globl disk_clear
	.type disk_clear,@function
disk_clear:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov rbx, qword ptr [rip + data_671c28]
	test rbx, rbx
	je .L4a482
	mov r14d, dword ptr [rip + data_671c24]
	test r14d, r14d
	je .L4a482
	mov r13, qword ptr [rip + free_ptr]
	lea r15, [rbx + 24]
	xor r12d, r12d
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L4a450:
	mov rdi, qword ptr [r15 - 24]
	call r13
	mov rdi, qword ptr [r15 - 8]
	call r13
	mov rdi, qword ptr [r15]
	call r13
	vxorps xmm0, xmm0, xmm0
	mov qword ptr [r15 + 8], 0
	inc r12
	vmovups xmmword ptr [r15 - 8], xmm0
	add r15, 40
	cmp r12, r14
	jb .L4a450
.L4a482:
	mov rdi, qword ptr [rip + g_disk]
	mov r14, qword ptr [rip + free_ptr]
	call r14
	mov rdi, rbx
	call r14
	mov edi, dword ptr [rip + data_671c30]
	test edi, edi
	js .L4a4a9
	call qword ptr [rip + close_ptr]
.L4a4a9:
	mov edi, dword ptr [rip + data_671c34]
	test edi, edi
	js .L4a4b9
	call qword ptr [rip + close_ptr]
.L4a4b9:
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [rip + g_disk], ymm0
	vmovups ymmword ptr [rip + data_671c98], ymm0
	vmovups ymmword ptr [rip + data_671c78], ymm0
	vmovups ymmword ptr [rip + block_671c58], ymm0
	vmovups ymmword ptr [rip + block_671c38], ymm0
	mov qword ptr [rip + data_671c30], -1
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
	int3
	.size disk_clear, . - disk_clear
.endif

.ifndef FROM_C_disk_place
	.section .text.disk_place,"ax",@progbits
	.globl disk_place
	.type disk_place,@function
disk_place:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 104
	cmp dword ptr [rip + data_671c24], 0
	mov qword ptr [rbp - 56], rsi
	je .L5a250
	lea rbx, [rip + disk_place_l]
	xor r12d, r12d
	mov dword ptr [rbp - 44], 0
	mov dword ptr [rbp - 48], edi
	jmp .L59f18
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L59ef0:
	mov eax, dword ptr [rip + disk_place_l]
	add rax, 16383
	and rax, -16384
	add qword ptr [rbp - 56], rax
.L59f06:
	mov eax, dword ptr [rip + data_671c24]
	inc r12
	cmp r12, rax
	jae .L5a257
.L59f18:
	mov r14, qword ptr [rip + g_disk]
	lea rax, [r12 + 4*r12]
	test byte ptr [r14 + 8*rax + 48], 1
	je .L59f06
	add r14, 16
	cmp qword ptr [rbp - 56], 0
	mov qword ptr [rbp - 104], rax
	mov qword ptr [r14 + 8*rax + 16], 0
	je .L5a14b
	mov edi, r12d
	mov rsi, rbx
	call disk_layout
	test eax, eax
	mov dword ptr [rbp - 92], eax
	sete al
	mov dword ptr [rbp - 60], eax
	jne .L5a157
	cmp dword ptr [rip + int_766634], 0
	mov ecx, 0
	mov qword ptr [rbp - 72], rcx
	jle .L5a15d
	mov rax, qword ptr [rbp - 56]
	xor edx, edx
	mov qword ptr [rbp - 112], r14
	mov qword ptr [rbp - 120], r12
	add rax, 16383
	mov qword ptr [rbp - 128], rax
	xor eax, eax
	mov qword ptr [rbp - 72], rax
	jmp .L59fbc
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L59fa0:
	movsxd rcx, dword ptr [rip + int_766634]
	mov r14, qword ptr [rbp - 112]
	inc rdx
	cmp rdx, rcx
	setl cl
	test al, cl
	je .L5a15d
.L59fbc:
	mov rax, rdx
	mov qword ptr [rbp - 88], rdx
	shl rax, 5
	lea r13, [rax + rbx + 8]
	mov qword ptr [rbp - 80], rax
	mov eax, dword ptr [rax + rbx + 8]
	add rax, qword ptr [rbp - 56]
	xor ebx, ebx
	and rax, -16384
	mov qword ptr [rbp - 144], rax
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L59ff0:
	mov r14d, dword ptr [r13 + 4]
	sub r14d, ebx
	jbe .L5a070
	mov rsi, qword ptr [r13 + 16]
	cmp r14d, 65536
	mov eax, 65536
	mov edi, r12d
	lea r12, [rip + data_767260]
	mov r15d, ebx
	cmovae r14d, eax
	mov rcx, r12
	mov edx, r14d
	add rsi, r15
	call disk_get
	test eax, eax
	jne .L5a110
	add r15, qword ptr [rbp - 56]
	mov eax, dword ptr [r13]
	mov edi, dword ptr [rbp - 48]
	mov ecx, r14d
	mov rdx, r12
	add r15, rax
	mov rsi, r15
	call mem_write
	mov r12, qword ptr [rbp - 120]
	mov rdx, qword ptr [rbp - 88]
	add ebx, r14d
	test eax, eax
	je .L59ff0
	xor eax, eax
	lea rbx, [rip + disk_place_l]
	jmp .L5a121
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L5a070:
	mov rcx, qword ptr [rbp - 80]
	lea rbx, [rip + disk_place_l]
	cmp dword ptr [rcx + rbx + 32], 0
	je .L5a13d
	mov eax, dword ptr [r13]
	mov r15d, dword ptr [rbp - 48]
	mov r13, qword ptr [rbp - 144]
	mov r14d, dword ptr [rcx + rbx + 16]
	mov edi, r15d
	mov rsi, r13
	mov qword ptr [rbp - 136], rax
	call physical_page
	mov ebx, 4294967295
	test rax, rax
	je .L5a0f5
	mov rax, r14
	mov r14, qword ptr [rbp - 128]
	mov edi, r15d
	mov rsi, r13
	sub r14, r13
	add r14, qword ptr [rbp - 136]
	add r14, rax
	and r14, -16384
	mov rdx, r14
	call mem_make_executable
	test eax, eax
	jne .L5a0f5
	mov edi, dword ptr [rbp - 48]
	mov rsi, r13
	mov rdx, r14
	call page_set_execute
	neg eax
	sbb ebx, ebx
.L5a0f5:
	test ebx, ebx
	lea rbx, [rip + disk_place_l]
	sete al
	jmp .L5a11d
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L5a110:
	mov r12, qword ptr [rbp - 120]
	xor eax, eax
	lea rbx, [rip + disk_place_l]
.L5a11d:
	mov rdx, qword ptr [rbp - 88]
.L5a121:
	mov rcx, qword ptr [rbp - 80]
	cmp dword ptr [rcx + rbx + 32], 0
	je .L59fa0
.L5a130:
	mov ecx, dword ptr [rcx + rbx + 16]
	add qword ptr [rbp - 72], rcx
	jmp .L59fa0
.L5a13d:
	mov al, 1
	cmp dword ptr [rcx + rbx + 32], 0
	jne .L5a130
	jmp .L59fa0
.L5a14b:
	mov dword ptr [rbp - 60], 0
	jmp .L5a200
.L5a157:
	xor ecx, ecx
	mov qword ptr [rbp - 72], rcx
.L5a15d:
	test al, al
	je .L5a200
	mov rax, qword ptr [rbp - 104]
	mov rbx, qword ptr [rbp - 56]
	mov rcx, r14
	lea rax, [r14 + 8*rax + 16]
	mov qword ptr [rax], rbx
	lea rax, [8*r12]
	mov r14d, dword ptr [rip + disk_place_l]
	lea rax, [rax + 4*rax]
	mov dword ptr [rcx + rax + 24], r14d
	mov rcx, qword ptr [rip + g_disk]
	mov edx, dword ptr [rip + data_671c24]
	mov r15d, dword ptr [rcx + rax + 44]
	lea rdx, [rdx + 4*rdx]
	lea rdx, [rcx + 8*rdx + 16]
	add r15, rdx
	mov rdi, r15
	call say_owner
	mov r9, qword ptr [rbp - 72]
	shr r14d, 10
	mov rdi, rax
	mov r8, rbx
	lea rsi, [rip + aLargeDllSUKbAt]
	mov rdx, r15
	xor eax, eax
	lea rbx, [rip + disk_place_l]
	mov ecx, r14d
	shr r9, 10
	call say_for
	cmp dword ptr [rbp - 92], 0
	jne .L59f06
	jmp .L59ef0
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L5a200:
	mov rax, qword ptr [rip + g_disk]
	mov rdx, qword ptr [rbp - 104]
	mov ecx, dword ptr [rip + data_671c24]
	mov r14d, dword ptr [rax + 8*rdx + 44]
	lea rcx, [rcx + 4*rcx]
	lea rcx, [rax + 8*rcx + 16]
	add r14, rcx
	mov rdi, r14
	call say_owner
	mov rdi, rax
	lea rsi, [rip + aErrorCouldNotP]
	mov rdx, r14
	xor eax, eax
	call say_for
	inc dword ptr [rbp - 44]
	cmp byte ptr [rbp - 60], 0
	jne .L59ef0
	jmp .L59f06
.L5a250:
	mov dword ptr [rbp - 44], 0
.L5a257:
	mov eax, dword ptr [rbp - 44]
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
	.size disk_place, . - disk_place
.endif

.ifndef FROM_C_disk_layout
	.section .text.disk_layout,"ax",@progbits
	.globl disk_layout
	.type disk_layout,@function
disk_layout:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov rax, qword ptr [rip + g_disk]
	mov ecx, edi
	mov r15d, 65536
	lea r14, [rip + disk_layout_head]
	mov rbx, rsi
	lea rcx, [rcx + 4*rcx]
	mov r12, qword ptr [rax + 8*rcx + 16]
	mov rcx, r14
	cmp r12, 65536
	cmovb r15, r12
	xor esi, esi
	mov edx, r15d
	call disk_get
	mov ecx, eax
	mov eax, 4294967295
	test ecx, ecx
	je .L5b822
.L5b813:
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L5b822:
	cmp r15d, 64
	jb .L5b813
	movzx ecx, word ptr [rip + disk_layout_head]
	cmp ecx, 23117
	jne .L5b813
	mov edi, dword ptr [rip + int_6d666c]
	mov ecx, r15d
	sub ecx, edi
	jb .L5b813
	cmp ecx, 136
	jb .L5b813
	cmp dword ptr [rdi + r14], 17744
	jne .L5b813
	movzx ecx, word ptr [rdi + r14 + 4]
	cmp ecx, 34404
	jne .L5b813
	movzx ecx, word ptr [rdi + r14 + 24]
	cmp ecx, 523
	jne .L5b813
	movzx edx, word ptr [rdi + r14 + 6]
	movzx r8d, word ptr [rdi + r14 + 20]
	mov ecx, dword ptr [rdi + r14 + 80]
	mov esi, dword ptr [rdi + r14 + 84]
	mov dword ptr [rbx], ecx
	cmp edx, 96
	ja .L5b813
	lea edi, [rdi + r8 + 24]
	sub r15d, edi
	jb .L5b813
	mov r8d, 3435973837
	imul r8, r15
	shr r8, 37
	cmp r8d, edx
	jb .L5b813
	cmp r12, rsi
	jb .L5b813
	cmp esi, ecx
	ja .L5b813
	mov dword ptr [rbx + 16], esi
	mov dword ptr [rbx + 12], esi
	mov qword ptr [rbx + 24], 0
	mov dword ptr [rbx + 32], 0
	mov qword ptr [rbx + 4], 1
	test edx, edx
	je .L5b9b4
	mov eax, edx
	mov esi, edi
	mov r10b, 1
	mov r9d, 1
	mov edi, 1
	mov rdx, rax
	lea rsi, [rsi + r14 + 8]
	neg rdx
	jmp .L5b955
.L5b909:
	movsxd r8, r9d
	inc r9d
	mov r10d, 285
	shl r8, 5
	mov dword ptr [rbx + 4], r9d
	mov dword ptr [rbx + r8 + 8], r15d
	mov dword ptr [rbx + r8 + 12], r14d
	mov dword ptr [rbx + r8 + 16], r11d
	mov qword ptr [rbx + r8 + 24], r13
	bextr r10d, dword ptr [rsi + 28], r10d
	mov dword ptr [rbx + r8 + 32], r10d
.L5b93c:
	cmp rdi, rax
	lea r8, [rdx + rdi + 1]
	setb r10b
	inc rdi
	add rsi, 40
	cmp r8, 1
	je .L5b9a6
.L5b955:
	mov r15d, dword ptr [rsi + 8]
	mov r11d, dword ptr [rsi]
	cmp r11d, r15d
	mov r14d, r15d
	cmovb r14d, r11d
	test r11d, r11d
	cmove r14d, r15d
	cmp r11d, r14d
	cmovbe r11d, r14d
	test r11d, r11d
	je .L5b93c
	mov r15d, dword ptr [rsi + 4]
	mov r13d, ecx
	sub r13d, r15d
	jb .L5b9a6
	cmp r11d, r13d
	ja .L5b9a6
	mov r13d, dword ptr [rsi + 12]
	test r14d, r14d
	je .L5b909
	mov r8d, r14d
	add r8, r13
	cmp r8, r12
	jbe .L5b909
.L5b9a6:
	movzx eax, r10b
	and eax, 1
	neg eax
	jmp .L5b813
.L5b9b4:
	xor eax, eax
	jmp .L5b813
	int3
	int3
	int3
	int3
	int3
	.size disk_layout, . - disk_layout
.endif

.ifndef FROM_C_disk_get
	.section .text.disk_get,"ax",@progbits
	.globl disk_get
	.type disk_get,@function
disk_get:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 168
	mov eax, 4294967295
	mov r15d, edi
	cmp dword ptr [rip + data_671c24], edi
	jbe .L5bb78
	mov r8, qword ptr [rip + g_disk]
	lea r14, [r15 + 4*r15]
	mov r8, qword ptr [r8 + 8*r14 + 16]
	sub r8, rsi
	jb .L5bb78
	mov r13d, edx
	cmp r8, r13
	jb .L5bb78
	mov rbx, qword ptr [rip + data_671c28]
	mov r12d, edi
	mov qword ptr [rbp - 56], rsi
	mov qword ptr [rbp - 64], rcx
	mov r8, qword ptr [rbx + 8*r14]
	test r8, r8
	je .L5bb59
	mov eax, dword ptr [rip + data_671c34]
	mov dword ptr [rbp - 44], edx
	test eax, eax
	js .L5ba41
	cmp dword ptr [rip + block_671c38], edi
	je .L5ba80
.L5ba41:
	test eax, eax
	js .L5ba54
	mov edi, eax
	lea r14, [rbx + 8*r14]
	call qword ptr [rip + close_ptr]
	mov r8, qword ptr [r14]
.L5ba54:
	mov rdi, r8
	xor esi, esi
	xor eax, eax
	mov dword ptr [rip + data_671c34], 4294967295
	call qword ptr [rip + open_ptr]
	mov dword ptr [rip + data_671c34], eax
	mov dword ptr [rip + block_671c38], r12d
	test eax, eax
	js .L5bb70
.L5ba80:
	lea rsi, [rbp - 200]
	mov edi, eax
	call qword ptr [rip + fstat_ptr]
	test eax, eax
	jne .L5bb70
	lea rax, [8*r15]
	mov rdx, qword ptr [rip + g_disk]
	mov r8, qword ptr [rbp - 56]
	mov r11, qword ptr [rbp - 64]
	mov edi, r12d
	lea r10, [rax + 4*rax]
	mov rax, qword ptr [rbp - 128]
	mov ecx, dword ptr [rbx + r10 + 32]
	add rax, rcx
	cmp rax, qword ptr [rdx + r10 + 16]
	mov eax, 4294967295
	jne .L5bb78
	mov esi, dword ptr [rbp - 44]
	mov r14, rcx
	lea r9, [rbx + r10 + 16]
	sub r14, r8
	cmp r14, r13
	cmova r14d, esi
	xor eax, eax
	cmp rcx, r8
	cmovbe r14d, eax
	mov edx, r14d
	test r14d, r14d
	je .L5bb2c
	mov rsi, qword ptr [r9]
	mov rdi, r11
	mov qword ptr [rbp - 80], r9
	mov r13, r10
	mov qword ptr [rbp - 72], rdx
	add rsi, r8
	call qword ptr [rip + memcpy_ptr]
	mov rdx, qword ptr [rbp - 72]
	mov r9, qword ptr [rbp - 80]
	mov esi, dword ptr [rbp - 44]
	mov r11, qword ptr [rbp - 64]
	mov r8, qword ptr [rbp - 56]
	mov r10, r13
	xor eax, eax
	mov edi, r12d
.L5bb2c:
	sub esi, r14d
	je .L5bb78
	lea rax, [rbx + r10 + 32]
	mov edi, dword ptr [rip + data_671c34]
	add r11, rdx
	add r8, rdx
	mov ecx, esi
	mov rsi, r9
	mov eax, dword ptr [rax]
	mov rdx, r11
	sub r8, rax
	call view_read
	mov edi, r12d
	jmp .L5bb78
.L5bb59:
	mov edi, dword ptr [rip + data_671c30]
	lea rsi, [rbp - 200]
	call qword ptr [rip + fstat_ptr]
	test eax, eax
	je .L5bbc2
.L5bb70:
	mov edi, r12d
.L5bb73:
	mov eax, 4294967295
.L5bb78:
	cmp dword ptr [rip + data_671c24], edi
	jbe .L5bbb0
	mov rcx, qword ptr [rip + g_disk]
	lea rdx, [r15 + 4*r15]
	test byte ptr [rcx + 8*rdx + 48], 4
	je .L5bbb0
	mov edi, dword ptr [rip + data_671c34]
	test edi, edi
	js .L5bba6
	mov ebx, eax
	call qword ptr [rip + close_ptr]
	mov eax, ebx
.L5bba6:
	mov dword ptr [rip + data_671c34], 4294967295
.L5bbb0:
	add rsp, 168
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L5bbc2:
	mov rcx, qword ptr [rbp - 64]
	mov rax, qword ptr [rbp - 128]
	mov edi, r12d
	cmp rax, qword ptr [rip + data_671c88]
	mov eax, 4294967295
	jne .L5bb78
	mov rdx, qword ptr [rbp - 160]
	cmp rdx, qword ptr [rip + data_671c68]
	jne .L5bb78
	mov rdx, qword ptr [rbp - 56]
	add rdx, qword ptr [rbx + 8*r14 + 8]
	mov eax, dword ptr [rip + data_671c30]
	mov r14, qword ptr [rip + pread_ptr]
	xor ebx, ebx
	mov dword ptr [rbp - 44], eax
	mov qword ptr [rbp - 56], rdx
.L5bc0a:
	mov rdx, r13
	sub rdx, rbx
	jbe .L5bc38
	mov rax, qword ptr [rbp - 56]
	mov edi, dword ptr [rbp - 44]
	lea rsi, [rcx + rbx]
	lea rcx, [rax + rbx]
	call r14
	mov rcx, qword ptr [rbp - 64]
	mov edi, r12d
	add rbx, rax
	test rax, rax
	jg .L5bc0a
	jmp .L5bb73
.L5bc38:
	xor eax, eax
	jmp .L5bb78
	int3
	.size disk_get, . - disk_get
.endif

.ifndef FROM_C_view_read
	.section .text.view_read,"ax",@progbits
	.globl view_read
	.type view_read,@function
view_read:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 584
	mov r13, r8
	mov r15d, ecx
	mov r12, rdx
	mov ebx, ecx
	xor r14d, r14d
	mov qword ptr [rbp - 80], rsi
	mov dword ptr [rbp - 52], edi
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L5bc70:
	mov rdx, rbx
	sub rdx, r14
	jbe .L5bca8
	mov edi, dword ptr [rbp - 52]
	lea rsi, [r12 + r14]
	lea rcx, [r14 + r13]
	call qword ptr [rip + pread_ptr]
	add r14, rax
	test rax, rax
	jg .L5bc70
.L5bc91:
	mov eax, 4294967295
.L5bc96:
	add rsp, 584
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L5bca8:
	mov rdx, qword ptr [rbp - 80]
	xor eax, eax
	cmp qword ptr [rdx + 8], 0
	je .L5bc96
	test r15d, r15d
	je .L5bc96
	xor ebx, ebx
	mov dword ptr [rbp - 48], r15d
	mov qword ptr [rbp - 104], r13
	mov qword ptr [rbp - 88], r12
	jmp .L5bcf3
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L5bcd0:
	mov r13, qword ptr [rbp - 104]
	mov r15d, dword ptr [rbp - 48]
	mov r12, qword ptr [rbp - 88]
	mov rdx, qword ptr [rbp - 80]
	mov rbx, qword ptr [rbp - 72]
	mov rsi, qword ptr [rbp - 64]
.L5bce8:
	add ebx, esi
	cmp ebx, r15d
	jae .L5c024
.L5bcf3:
	mov esi, ebx
	mov ecx, 256
	lea rdi, [rsi + r13]
	movzx eax, dil
	sub ecx, eax
	mov eax, r15d
	sub eax, ebx
	cmp ecx, eax
	mov ebx, eax
	mov rax, rdi
	cmovb ebx, ecx
	mov ecx, dword ptr [rdx + 20]
	shr rax, 12
	cmp rax, rcx
	jae .L5bce8
	mov rcx, qword ptr [rdx + 8]
	movzx eax, byte ptr [rcx + rax]
	mov byte ptr [rbp - 41], al
	test al, al
	je .L5be70
	cmp ebx, 256
	jne .L5be70
	mov rax, r12
	xor r13d, r13d
	xor r14d, r14d
	cmp byte ptr [rbp - 41], 1
	mov qword ptr [rbp - 72], rbx
	lea r15, [r12 + rsi]
	mov qword ptr [rbp - 64], rsi
	vmovups ymm0, ymmword ptr [rax + rsi + 224]
	setne r13b
	sete r14b
	xor ebx, ebx
	shl r13d, 4
	lea r12, [8*r14 + 8]
	add r14d, 3
	add r13d, 16
	vmovups ymmword ptr [rbp - 144], ymm0
	vmovups ymm0, ymmword ptr [rax + rsi + 192]
	vmovups ymmword ptr [rbp - 176], ymm0
	vmovups ymm0, ymmword ptr [rax + rsi + 160]
	vmovups ymmword ptr [rbp - 208], ymm0
	vmovups ymm0, ymmword ptr [rax + rsi + 128]
	vmovups ymmword ptr [rbp - 240], ymm0
	vmovups ymm0, ymmword ptr [rax + rsi]
	vmovups ymm1, ymmword ptr [rax + rsi + 32]
	vmovups ymm2, ymmword ptr [rax + rsi + 64]
	vmovups ymm3, ymmword ptr [rax + rsi + 96]
	vmovups ymmword ptr [rbp - 272], ymm3
	vmovups ymmword ptr [rbp - 304], ymm2
	vmovups ymmword ptr [rbp - 336], ymm1
	vmovups ymmword ptr [rbp - 368], ymm0
	jmp .L5be48
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L5be00:
	mov esi, ebx
	shl eax, 4
	shr esi, 2
	and esi, 4
	lea ecx, [rsi + 2*rcx]
	or eax, ecx
	mov ecx, edx
.L5be12:
	lea edx, [rbx + rbx]
	shlx edi, ebx, r14d
	and edx, 8
	add rdi, r15
	or edx, eax
	add edx, ecx
	shlx eax, edx, r14d
	mov rdx, r12
	lea rsi, [rbp + rax - 368]
	vzeroupper
	call qword ptr [rip + memcpy_ptr]
	inc ebx
	cmp r13d, ebx
	je .L5bcd0
.L5be48:
	mov edx, ebx
	mov eax, 257
	mov esi, 259
	bextr ecx, ebx, eax
	and edx, 1
	bextr eax, ebx, esi
	cmp byte ptr [rbp - 41], 1
	jne .L5be00
	shl edx, 2
	lea eax, [rdx + 2*rax]
	jmp .L5be12
	nop
.L5be70:
	cmp byte ptr [rbp - 41], 0
	je .L5bce8
	mov qword ptr [rbp - 72], rbx
	mov rbx, rdi
	xor r14d, r14d
	mov qword ptr [rbp - 64], rsi
	mov qword ptr [rbp - 96], rdi
	and rbx, -256
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L5bea0:
	cmp r14, 255
	ja .L5bed5
	mov edi, dword ptr [rbp - 52]
	mov edx, 256
	mov rcx, r14
	lea rsi, [rbp + r14 - 624]
	sub rdx, r14
	or rcx, rbx
	call qword ptr [rip + pread_ptr]
	add r14, rax
	test rax, rax
	jg .L5bea0
	jmp .L5bc91
.L5bed5:
	vmovups ymm1, ymmword ptr [rbp - 432]
	vmovups ymm2, ymmword ptr [rbp - 464]
	vmovups ymm0, ymmword ptr [rbp - 400]
	vmovups ymm4, ymmword ptr [rbp - 624]
	vmovups ymm3, ymmword ptr [rbp - 528]
	xor r15d, r15d
	xor r14d, r14d
	cmp byte ptr [rbp - 41], 1
	setne r15b
	sete r14b
	xor ebx, ebx
	shl r15d, 4
	lea r12, [8*r14 + 8]
	add r14d, 3
	add r15d, 16
	vmovups ymmword ptr [rbp - 176], ymm1
	vmovups ymm1, ymmword ptr [rbp - 496]
	vmovups ymmword ptr [rbp - 208], ymm2
	vmovups ymm2, ymmword ptr [rbp - 560]
	vmovups ymmword ptr [rbp - 144], ymm0
	vmovups ymmword ptr [rbp - 272], ymm3
	vmovups ymmword ptr [rbp - 368], ymm4
	vmovups ymmword ptr [rbp - 240], ymm1
	vmovups ymm1, ymmword ptr [rbp - 592]
	vmovups ymmword ptr [rbp - 304], ymm2
	vmovups ymmword ptr [rbp - 336], ymm1
	jmp .L5bfc9
	nop
.L5bf80:
	mov esi, ebx
	shl eax, 4
	shr esi, 2
	and esi, 4
	lea ecx, [rsi + 2*rcx]
	or eax, ecx
	mov ecx, edx
.L5bf92:
	lea edx, [rbx + rbx]
	and edx, 8
	or edx, eax
	add edx, ecx
	shlx ecx, ebx, r14d
	shlx eax, edx, r14d
	lea rdi, [rbp + rcx - 624]
	mov rdx, r12
	lea rsi, [rbp + rax - 368]
	vzeroupper
	call qword ptr [rip + memcpy_ptr]
	inc ebx
	cmp r15d, ebx
	je .L5bff0
.L5bfc9:
	mov edx, ebx
	mov eax, 257
	mov esi, 259
	bextr ecx, ebx, eax
	and edx, 1
	bextr eax, ebx, esi
	cmp byte ptr [rbp - 41], 1
	jne .L5bf80
	shl edx, 2
	lea eax, [rdx + 2*rax]
	jmp .L5bf92
.L5bff0:
	movzx eax, byte ptr [rbp - 96]
	mov rbx, qword ptr [rbp - 72]
	mov r12, qword ptr [rbp - 88]
	mov r14, qword ptr [rbp - 64]
	lea rdi, [r12 + r14]
	lea rsi, [rbp + rax - 624]
	mov edx, ebx
	call qword ptr [rip + memcpy_ptr]
	mov r15d, dword ptr [rbp - 48]
	mov rdx, qword ptr [rbp - 80]
	mov rsi, r14
	jmp .L5bce8
.L5c024:
	xor eax, eax
	jmp .L5bc96
	int3
	int3
	int3
	int3
	int3
	.size view_read, . - view_read
.endif

.ifndef FROM_C_map_new
	.section .text.map_new,"ax",@progbits
	.globl map_new
	.type map_new,@function
map_new:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 216
	vmovaps ymm0, ymmword ptr [rip + block_dc000]
	mov qword ptr [rbp - 208], rdx
	mov qword ptr [rbp - 200], rcx
	mov eax, 4294967295
	mov qword ptr [rbp - 64], 0
	mov qword ptr [rbp - 56], 0
	mov dword ptr [rbp - 44], 0
	vmovups ymmword ptr [rbp - 192], ymm0
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [rbp - 240], ymm0
	vmovups ymmword ptr [rbp - 256], ymm0
	test rdx, rdx
	je .L5cdfa
	cmp dword ptr [rsi + 40], 0
	je .L5cc7a
	add rsp, 216
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	vzeroupper
	jmp map_from_pool
.L5cc7a:
	mov r13, rsi
	mov rsi, qword ptr [rsi]
	mov rbx, rcx
	mov r15, rdx
	vxorps xmm0, xmm0, xmm0
	lea rdx, [rbp - 208]
	lea rcx, [rbp - 128]
	lea r8, [rbp - 64]
	mov qword ptr [rbp - 112], 0
	mov r14, rdi
	vmovaps xmmword ptr [rbp - 128], xmm0
	vzeroupper
	call borrow_ask
	test eax, eax
	je .L5ccbf
.L5ccb5:
	mov eax, 4294967295
	jmp .L5cdfa
.L5ccbf:
	mov r12, qword ptr [rbp - 64]
	cmp r12, r15
	jne .L5cd3a
	mov rsi, qword ptr [r13 + 32]
	vxorps xmm0, xmm0, xmm0
	lea rdx, [rbp - 128]
	lea rcx, [rbp - 160]
	lea r8, [rbp - 72]
	mov rdi, r14
	mov qword ptr [rbp - 128], r15
	mov qword ptr [rbp - 120], 0
	mov qword ptr [rbp - 112], rbx
	mov qword ptr [rbp - 88], 0
	mov qword ptr [rbp - 72], 0
	mov qword ptr [rbp - 144], 0
	mov rbx, r15
	vmovups xmmword ptr [rbp - 104], xmm0
	vmovaps xmmword ptr [rbp - 160], xmm0
	call borrow_ask
	test eax, eax
	setne al
	cmp qword ptr [rbp - 72], r15
	setne cl
	or cl, al
	movzx eax, cl
	neg eax
	jmp .L5cdfa
.L5cd3a:
	mov rsi, qword ptr [r13 + 8]
	vxorps xmm0, xmm0, xmm0
	lea rdx, [rbp - 256]
	lea rcx, [rbp - 128]
	lea r8, [rbp - 56]
	mov rdi, r14
	mov qword ptr [rbp - 112], 0
	vmovaps xmmword ptr [rbp - 128], xmm0
	call borrow_ask
	xor r8d, r8d
	test eax, eax
	jne .L5cd86
	mov edi, dword ptr [r14]
	mov rsi, qword ptr [rbp - 56]
	lea rdx, [rbp - 44]
	mov ecx, 4
	call mem_read
	mov r8d, dword ptr [rbp - 44]
.L5cd86:
	mov rsi, rbx
	shr rsi, 10
	cmp qword ptr [r13 + 16], 0
	je .L5cdb0
	cmp qword ptr [r13 + 24], 0
	mov rax, r13
	lea rax, [rip + aAndThisFirmwar]
	lea r9, [rip + aAskingTheSyste]
	cmove r9, rax
	jmp .L5cdb7
.L5cdb0:
	lea r9, [rip + aAndThisFirmwar]
.L5cdb7:
	mov rdx, r15
	lea rdi, [rip + aMemoryTheGameS]
	mov rcx, r12
	xor eax, eax
	call say
	cmp qword ptr [r13 + 16], 0
	je .L5ccb5
	cmp qword ptr [r13 + 24], 0
	mov rsi, r13
	mov eax, 4294967295
	je .L5cdfa
	mov rdi, r14
	mov rdx, r15
	mov rcx, rbx
	mov dword ptr [rsi + 40], 1
	call map_from_pool
.L5cdfa:
	add rsp, 216
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
	int3
	.size map_new, . - map_new
.endif

.ifndef FROM_C_map_from_pool
	.section .text.map_from_pool,"ax",@progbits
	.globl map_from_pool
	.type map_from_pool,@function
map_from_pool:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 168
	mov rax, qword ptr [rdi + 16]
	mov r15, rcx
	mov qword ptr [rbp - 80], rdx
	mov qword ptr [rbp - 56], 0
	mov byte ptr [rbp - 57], 0
	mov r12, rsi
	mov r14, rdx
	lea rdx, [rbp - 208]
	lea r8, [rbp - 56]
	mov rbx, rdi
	lea rcx, [rax + 72]
	add rax, 80
	mov qword ptr [rbp - 208], rcx
	mov qword ptr [rbp - 200], r15
	mov qword ptr [rbp - 192], 3
	mov qword ptr [rbp - 184], 0
	mov qword ptr [rbp - 176], rax
	movabs rax, 7233184850426949447
	mov qword ptr [rbp - 168], 0
	lea rcx, [rbp - 80]
	mov qword ptr [rbp - 72], rax
	mov qword ptr [rbp - 65], 7497060
	mov rsi, qword ptr [rsi + 16]
	call borrow_ask
	mov ecx, eax
	mov eax, 4294967295
	test ecx, ecx
	jne .L5cedc
	mov edx, dword ptr [rbp - 56]
	test edx, edx
	je .L5cef1
	shr r15, 10
	lea rdi, [rip + aMemoryTheSyste]
	xor eax, eax
	mov rsi, r15
	call say
.L5ced7:
	mov eax, 4294967295
.L5cedc:
	add rsp, 168
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	vzeroupper
	ret
.L5cef1:
	mov r13, qword ptr [rbp - 80]
	cmp r13, r14
	jne .L5cf70
	mov rsi, qword ptr [r12 + 32]
	vxorps xmm0, xmm0, xmm0
	lea rdx, [rbp - 160]
	lea rcx, [rbp - 112]
	lea r8, [rbp - 48]
	mov rdi, rbx
	mov qword ptr [rbp - 160], r14
	mov qword ptr [rbp - 152], 0
	mov qword ptr [rbp - 144], r15
	mov qword ptr [rbp - 120], 0
	mov qword ptr [rbp - 48], 0
	mov qword ptr [rbp - 96], 0
	vmovups xmmword ptr [rbp - 136], xmm0
	vmovaps xmmword ptr [rbp - 112], xmm0
	call borrow_ask
	test eax, eax
	setne al
	cmp qword ptr [rbp - 48], r14
	setne cl
	or cl, al
	movzx eax, cl
	neg eax
	jmp .L5cedc
.L5cf70:
	lea rdi, [rip + aMemoryTheSyste_0]
	mov rsi, r13
	mov rdx, r14
	xor eax, eax
	call say
	vxorps xmm0, xmm0, xmm0
	mov qword ptr [rbp - 160], r13
	mov qword ptr [rbp - 152], r15
	vmovups ymmword ptr [rbp - 144], ymm0
	mov rsi, qword ptr [r12 + 24]
	test rsi, rsi
	je .L5ced7
	vxorps xmm0, xmm0, xmm0
	lea rdx, [rbp - 160]
	lea rcx, [rbp - 112]
	lea r8, [rbp - 48]
	mov rdi, rbx
	mov qword ptr [rbp - 96], 0
	vmovaps xmmword ptr [rbp - 112], xmm0
	vzeroupper
	call borrow_ask
	jmp .L5ced7
	int3
	int3
	int3
	int3
	.size map_from_pool, . - map_from_pool
.endif

.ifndef FROM_C_serve_map
	.section .text.serve_map,"ax",@progbits
	.globl serve_map
	.type serve_map,@function
serve_map:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 56
	mov r15d, esi
	mov ebx, edi
	vxorps xmm0, xmm0, xmm0
	lea rsi, [rbp - 80]
	mov edi, 4
	mov qword ptr [rbp - 64], 0
	vmovaps xmmword ptr [rbp - 96], xmm0
	call qword ptr [rip + clock_gettime_ptr]
	movabs rdx, 4835703278458516699
	imul rax, qword ptr [rbp - 80], 1000
	mulx r13, r13, qword ptr [rbp - 72]
	shr r13, 18
	add r13, rax
	test r15d, r15d
	jne .L5d313
	mov rax, r13
	sub rax, qword ptr [rip + data_6d59e0]
	xor r14d, r14d
	cmp rax, 1000
	jb .L5d3f4
.L5d313:
	mov rsi, qword ptr [rip + g_list]
	test rsi, rsi
	je .L5d386
.L5d31f:
	add rsi, 147472
	lea rdx, [rbp - 56]
	mov ecx, 8
	mov edi, ebx
	mov qword ptr [rbp - 56], 0
	.byte 0x67,0xe8,0x01,0x39,0x04,0x00
	test eax, eax
	jne .L5d36f
	mov esi, 131084
	add rsi, qword ptr [rip + g_list]
	lea rdx, [rbp - 44]
	mov ecx, 4
	mov edi, ebx
	mov dword ptr [rbp - 44], 0
	.byte 0x67,0xe8,0xd9,0x38,0x04,0x00
	test eax, eax
	je .L5d41b
.L5d36f:
	call qword ptr [rip + getpid_ptr]
	mov r14d, 4294967295
	cmp dword ptr [rip + g_own_known], 0
	jne .L5d3c7
	jmp .L5d3f4
.L5d386:
	mov esi, 464
	add rsi, qword ptr [rip + base_glob]
	lea rdx, [rip + g_list]
	mov ecx, 8
	mov edi, ebx
	mov qword ptr [rip + g_list], 0
	.byte 0x67,0xe8,0x8f,0x38,0x04,0x00
	test eax, eax
	je .L5d406
	call qword ptr [rip + getpid_ptr]
	xor r14d, r14d
	cmp dword ptr [rip + g_own_known], 0
	je .L5d3f4
.L5d3c7:
	mov edi, eax
	mov ebx, eax
	.byte 0x67,0xe8,0xbf,0xf8,0x03,0x00
	mov rsi, qword ptr [rip + g_own_authid]
	cmp rax, rsi
	je .L5d3f4
	mov edi, ebx
	.byte 0x67,0xe8,0x9b,0xf9,0x03,0x00
	lea rsi, [rip + data_6b2f10]
	mov edi, ebx
	.byte 0x67,0xe8,0x6c,0xfa,0x03,0x00
.L5d3f4:
	mov eax, r14d
	add rsp, 56
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L5d406:
	mov rsi, qword ptr [rip + g_list]
	test rsi, rsi
	jne .L5d31f
	xor r14d, r14d
	jmp .L5d3f4
.L5d41b:
	xor r14d, r14d
	mov eax, dword ptr [rbp - 56]
	cmp eax, dword ptr [rbp - 44]
	jne .L5d3f4
	or r15d, dword ptr [rbp - 52]
	je .L5d3f4
	lea rsi, [rbp - 80]
	xor edi, edi
	xor r14d, r14d
	call qword ptr [rip + clock_gettime_ptr]
	lea rsi, [rbp - 64]
	mov edi, ebx
	call mem_map
	mov r15, rax
	test rax, rax
	je .L5d47f
	mov r12, qword ptr [rbp - 64]
	mov rdi, r15
	xor edx, edx
	mov rsi, r12
	call pack_map
	mov r14d, eax
	mov dword ptr [rbp - 88], eax
	test eax, eax
	jne .L5d47f
	mov rdi, r15
	mov rsi, r12
	mov edx, 1
	call pack_map
	mov r14d, eax
	mov dword ptr [rbp - 88], eax
.L5d47f:
	mov rdi, r15
	call qword ptr [rip + free_ptr]
	movabs rdx, 4835703278458516699
	imul rax, qword ptr [rbp - 80], 1000
	mulx rcx, rcx, qword ptr [rbp - 72]
	mov qword ptr [rip + data_6d59e0], r13
	shr rcx, 18
	add rcx, rax
	mov qword ptr [rbp - 96], rcx
	test r14d, r14d
	je .L5d52e
	inc dword ptr [rbp - 44]
	mov rsi, qword ptr [rip + g_list]
	mov ecx, r14d
	lea rdx, [rip + data_777380]
	mov edi, ebx
	shl rcx, 4
	call mem_write
	mov r14d, 4294967295
	test eax, eax
	jne .L5d3f4
	mov esi, 131072
	add rsi, qword ptr [rip + g_list]
	lea rdx, [rbp - 96]
	mov ecx, 12
	mov edi, ebx
	call mem_write
	test eax, eax
	jne .L5d3f4
	mov esi, 131084
	add rsi, qword ptr [rip + g_list]
	lea rdx, [rbp - 44]
	mov ecx, 4
	mov edi, ebx
	call mem_write
	neg eax
	sbb r14d, r14d
	jmp .L5d3f4
.L5d52e:
	mov eax, dword ptr [rip + long_6d59e8]
	xor r14d, r14d
	lea ecx, [rax + 1]
	mov dword ptr [rip + long_6d59e8], ecx
	test eax, eax
	jne .L5d3f4
	test r15, r15
	lea rax, [rip + aCannotBeRead]
	lea rsi, [rip + aIsTooLong]
	lea rdi, [rip + aTheListOfTheGa]
	cmove rsi, rax
	xor eax, eax
	xor r14d, r14d
	call say
	jmp .L5d3f4
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size serve_map, . - serve_map
.endif

.ifndef FROM_C_serve_reads
	.section .text.serve_reads,"ax",@progbits
	.globl serve_reads
	.type serve_reads,@function
serve_reads:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 136
	test rsi, rsi
	je .L5d62b
	vxorps xmm0, xmm0, xmm0
	lea rdx, [rbp - 176]
	mov ecx, 128
	mov r14, rsi
	mov r15d, edi
	vmovups ymmword ptr [rbp - 80], ymm0
	vmovups ymmword ptr [rbp - 112], ymm0
	vmovups ymmword ptr [rbp - 144], ymm0
	vmovups ymmword ptr [rbp - 176], ymm0
	vzeroupper
	.byte 0x67,0xe8,0x6a,0x36,0x04,0x00
	test eax, eax
	je .L5d632
	call qword ptr [rip + getpid_ptr]
	cmp dword ptr [rip + g_own_known], 0
	mov ebx, 4294967295
	je .L5d7aa
	mov edi, eax
	mov r14d, eax
	.byte 0x67,0xe8,0x93,0xf6,0x03,0x00
	mov rsi, qword ptr [rip + g_own_authid]
	cmp rax, rsi
	je .L5d7aa
	mov edi, r14d
	.byte 0x67,0xe8,0x6a,0xf7,0x03,0x00
	lea rsi, [rip + data_6b2f10]
	mov edi, r14d
	.byte 0x67,0xe8,0x3a,0xf8,0x03,0x00
	jmp .L5d7aa
.L5d62b:
	xor ebx, ebx
	jmp .L5d7aa
.L5d632:
	mov r12d, 28
	lea r13, [rbp - 44]
	xor ebx, ebx
	jmp .L5d655
.L5d640:
	add r12, 32
	add r14, 32
	cmp r12, 156
	je .L5d7aa
.L5d655:
	cmp dword ptr [rbp + r12 - 204], 1
	jne .L5d640
	mov edx, dword ptr [rbp + r12 - 180]
	cmp edx, 131072
	ja .L5d6c0
	mov edi, dword ptr [rbp + r12 - 200]
	mov rsi, qword ptr [rbp + r12 - 196]
	lea rcx, [rip + data_797380]
	call disk_get
	test eax, eax
	jne .L5d6c0
	mov rsi, qword ptr [rbp + r12 - 188]
	mov ecx, dword ptr [rbp + r12 - 180]
	mov edi, r15d
	lea rdx, [rip + data_797380]
	call mem_write
	test eax, eax
	je .L5d791
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L5d6c0:
	mov eax, dword ptr [rbp + r12 - 200]
	mov ecx, dword ptr [rip + data_671c24]
	mov dword ptr [rbp - 48], 3
	mov dword ptr [rbp - 44], 0
	cmp eax, ecx
	jae .L5d720
	mov rdx, qword ptr [rip + g_disk]
	lea rax, [rax + 4*rax]
	lea rcx, [rcx + 4*rcx]
	mov edi, dword ptr [rdx + 8*rax + 44]
	lea rcx, [rdx + 8*rcx + 16]
	add rdi, rcx
	call mod_of_data
	mov rdi, rax
	mov eax, dword ptr [rbp + r12 - 200]
	mov ecx, dword ptr [rip + data_671c24]
	jmp .L5d722
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L5d720:
	xor edi, edi
.L5d722:
	lea rdx, [rip + aAFileThatDoesN]
	cmp eax, ecx
	jae .L5d74c
	mov rdx, qword ptr [rip + g_disk]
	mov ecx, ecx
	mov eax, eax
	lea rcx, [rcx + 4*rcx]
	lea rax, [rax + 4*rax]
	lea rcx, [rdx + 8*rcx + 16]
	mov edx, dword ptr [rdx + 8*rax + 44]
	add rdx, rcx
.L5d74c:
	lea rsi, [rip + aDiskCannotDeli]
	xor eax, eax
	call say_for
.L5d75a:
	lea rsi, [r14 + 28]
	mov ecx, 4
	mov edi, r15d
	mov rdx, r13
	call mem_write
	test eax, eax
	jne .L5d7a5
	mov ecx, 4
	mov edi, r15d
	mov rsi, r14
	lea rdx, [rbp - 48]
	call mem_write
	test eax, eax
	jne .L5d7a5
	inc ebx
	jmp .L5d640
.L5d791:
	mov eax, dword ptr [rbp + r12 - 180]
	mov dword ptr [rbp - 48], 2
	mov dword ptr [rbp - 44], eax
	jmp .L5d75a
.L5d7a5:
	mov ebx, 4294967295
.L5d7aa:
	mov eax, ebx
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
	.size serve_reads, . - serve_reads
.endif

.ifndef FROM_C_pack_map
	.section .text.pack_map,"ax",@progbits
	.globl pack_map
	.type pack_map,@function
pack_map:
	test rsi, rsi
	je .L5d91d
	push rbx
	add rdi, 16
	xor eax, eax
	lea rcx, [rip + data_777380]
	jmp .L5d8c9
.L5d899:
	cmp eax, 8192
	.byte 0x0f,0x84,0x7c,0x00,0x00,0x00
.L5d8a4:
	mov r11d, eax
	inc eax
	or r9, r10
	shl r11, 4
	mov qword ptr [r11 + rcx], r9
.L5d8b4:
	lea r9, [r11 + rcx + 8]
	mov qword ptr [r9], r8
	.byte 0x0f,0x1f,0x40,0x00
.L5d8c0:
	add rdi, 24
	dec rsi
	je .L5d922
.L5d8c9:
	mov r9, qword ptr [rdi - 16]
	test r9d, 4095
	jne .L5d8c0
	mov r8, qword ptr [rdi - 8]
	cmp r9, r8
	jae .L5d8c0
	mov r10d, dword ptr [rdi]
	and r10d, 4095
	test eax, eax
	je .L5d8a4
	lea r11d, [rax - 1]
	shl r11, 4
	mov rbx, qword ptr [r11 + rcx + 8]
	cmp r9, rbx
	jb .L5d8c0
	test edx, edx
	je .L5d899
	cmp rbx, r9
	jne .L5d899
	mov rbx, qword ptr [r11 + rcx]
	and ebx, 4095
	cmp rbx, r10
	.byte 0x0f,0x85,0x7e,0xff,0xff,0xff
	jmp .L5d8b4
.L5d91d:
	xor eax, eax
	ret
	xor eax, eax
.L5d922:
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
	int3
	int3
	.size pack_map, . - pack_map
.endif
