// The exact code of goodloader/mods.c, function by function. Assembled, it is byte for byte what the original has.
	.include "goodloader/names.inc"
	.intel_syntax noprefix

.ifndef FROM_C_list_mods
	.section .text.list_mods,"ax",@progbits
	.globl list_mods
	.type list_mods,@function
list_mods:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 152
	mov dword ptr [rip + g_code_count], 0
	mov dword ptr [rip + int_6a0748], 0
	call switches_read
	lea rbx, [rbp - 192]
	mov rdi, rbx
	call mod_roots
	mov rdi, rbx
	mov esi, eax
	call tell_needs
	mov eax, dword ptr [rip + int_6a0748]
	test eax, eax
	jle .L3af76
	lea rbx, [rip + s1]
	lea r14, [rip + aSLiesOneFolder]
	lea r15, [rip + aS_1]
	xor r13d, r13d
	jmp .L3af12
	.byte 0x66,0x90
.L3af00:
	inc r13
	movsxd rcx, eax
	add rbx, 664
	cmp r13, rcx
	jge .L3af76
.L3af12:
	mov ecx, dword ptr [rbx + 296]
	cmp ecx, 1
	je .L3af00
	cmp ecx, 4
	je .L3af00
	cmp dword ptr [rbx + 304], 0
	jne .L3af00
	cmp byte ptr [rbx + 200], 0
	je .L3af00
	lea r12, [rbx - 352]
	lea rcx, [rbx + 200]
	mov esi, 3
	mov rdx, r14
	xor eax, eax
	mov dword ptr [rbx + 304], 1
	mov rdi, r12
	call mod_set
	mov rdi, r12
	mov rsi, r15
	mov rdx, rbx
	xor eax, eax
	call say_for
	mov eax, dword ptr [rip + int_6a0748]
	jmp .L3af00
.L3af76:
	call switches_complete
	lea rdi, [rip + aNobody]
	call suspected
	mov r15d, dword ptr [rip + int_6a0748]
	test r15d, r15d
	jle .L3b011
	mov ebx, eax
	lea r14, [rip + s1]
	lea r12, [rip + mods_wait_kWhy]
	xor r13d, r13d
	jmp .L3afe2
.L3afa8:
	lea rdi, [r14 - 352]
	xor esi, esi
	lea rdx, [rip + aS_1]
	mov rcx, r12
	xor eax, eax
	call mod_set
	mov r15d, dword ptr [rip + int_6a0748]
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L3afd0:
	inc r13
	movsxd rax, r15d
	add r14, 664
	cmp r13, rax
	jge .L3b011
.L3afe2:
	cmp dword ptr [r14 + 296], 0
	jne .L3afd0
	cmp dword ptr [r14 + 304], 0
	je .L3afd0
	cmp ebx, 2
	jge .L3afa8
	mov rdi, r14
	mov rsi, r12
	call qword ptr [rip + strcmp_ptr]
	test eax, eax
	jne .L3afd0
	mov byte ptr [r14], 0
	jmp .L3afd0
.L3b011:
	add rsp, 152
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp state_write
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size list_mods, . - list_mods
.endif

.ifndef FROM_C_mod_is_off
	.section .text.mod_is_off,"ax",@progbits
	.globl mod_is_off
	.type mod_is_off,@function
mod_is_off:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 696
	mov rsi, rdi
	lea rdi, [rbp - 144]
	call mod_name
	lea rdi, [rip + buf]
	lea rdx, [rbp - 440]
	xor esi, esi
	xor r13d, r13d
	call cfg_line
	test eax, eax
	je .L3f2a1
	lea rbx, [rbp - 424]
	lea r14, [rbp - 144]
	lea r15, [rip + buf]
	lea r12, [rbp - 440]
	jmp .L3f256
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L3f240:
	mov rsi, qword ptr [rbp - 432]
	mov rdi, r15
	mov rdx, r12
	call cfg_line
	test eax, eax
	je .L3f282
.L3f256:
	mov rdi, rbx
	mov rsi, r14
	call cfg_same
	test eax, eax
	je .L3f240
	mov edx, 296
	lea rdi, [rbp - 736]
	mov rsi, r12
	call qword ptr [rip + memcpy_ptr]
	mov r13d, 1
	jmp .L3f240
.L3f282:
	test r13d, r13d
	je .L3f2a1
	lea rdi, [rbp - 624]
	call switch_from
	mov ecx, eax
	xor eax, eax
	dec ecx
	cmp ecx, 2
	setb al
	jmp .L3f2a3
.L3f2a1:
	xor eax, eax
.L3f2a3:
	add rsp, 696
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
	.size mod_is_off, . - mod_is_off
.endif

.ifndef FROM_C_mod_name
	.section .text.mod_name,"ax",@progbits
	.globl mod_name
	.type mod_name,@function
mod_name:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov rbx, rdi
	mov rdi, rsi
	mov r14, rsi
	call qword ptr [rip + strlen_ptr]
	mov r15, rax
	cmp rax, 5
	jb .L3f534
	lea r12, [r14 + r15 - 4]
	lea rsi, [rip + aAsi]
	mov rdi, r12
	.byte 0x67,0xe8,0x08,0xe5,0x01,0x00
	test eax, eax
	je .L3f530
	lea rsi, [rip + aDll]
	mov rdi, r12
	.byte 0x67,0xe8,0xf4,0xe4,0x01,0x00
	test eax, eax
	jne .L3f534
.L3f530:
	add r15, -4
.L3f534:
	lea rax, [r14 + r15]
	test r15, r15
	jle .L3f551
	nop dword ptr [rax]
.L3f540:
	cmp byte ptr [r14], 32
	ja .L3f551
	inc r14
	dec r15
	jne .L3f540
	mov r14, rax
.L3f551:
	mov rdx, rax
	sub rdx, r14
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L3f560:
	mov rcx, rdx
	cmp rax, r14
	jbe .L3f576
	cmp byte ptr [rax - 1], 33
	lea rax, [rax - 1]
	lea rdx, [rcx - 1]
	jb .L3f560
.L3f576:
	cmp rcx, 95
	mov r15d, 95
	mov rdi, rbx
	mov rsi, r14
	cmovb r15, rcx
	mov rdx, r15
	call qword ptr [rip + memcpy_ptr]
	mov byte ptr [rbx + r15], 0
	movsx r14d, byte ptr [rbx]
	test r14d, r14d
	je .L3f637
	cmp r14b, 32
	jb .L3f5e7
	lea rdi, [rip + text_d745a]
	mov edx, 5
	mov esi, r14d
	call qword ptr [rip + memchr_ptr]
	test rax, rax
	jne .L3f5e7
	movzx eax, r14b
	cmp eax, 63
	ja .L3f5ea
	mov eax, 1
	movabs rcx, 576460786663161857
	shlx rax, rax, r14
	and rcx, rax
	je .L3f5ea
.L3f5e7:
	mov byte ptr [rbx], 95
.L3f5ea:
	movzx eax, byte ptr [rbx + 1]
	test al, al
	je .L3f637
	mov r15, qword ptr [rip + memchr_ptr]
	add rbx, 2
	lea r14, [rip + text_d745a]
	jmp .L3f61e
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L3f610:
	mov byte ptr [rbx - 1], 95
.L3f614:
	movzx eax, byte ptr [rbx]
	inc rbx
	test al, al
	je .L3f637
.L3f61e:
	cmp al, 32
	jb .L3f610
	movsx esi, al
	mov edx, 5
	mov rdi, r14
	call r15
	test rax, rax
	jne .L3f610
	jmp .L3f614
.L3f637:
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size mod_name, . - mod_name
.endif

.ifndef FROM_C_switch_from
	.section .text.switch_from,"ax",@progbits
	.globl switch_from
	.type switch_from,@function
switch_from:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	lea rsi, [rip + aOn]
	mov rbx, rdi
	.byte 0x67,0xe8,0xca,0xe3,0x01,0x00
	test eax, eax
	je .L3f718
	lea rsi, [rip + aOff]
	mov rdi, rbx
	.byte 0x67,0xe8,0xb2,0xe3,0x01,0x00
	test eax, eax
	je .L3f71c
	lea rsi, [rip + aCrashed]
	mov rdi, rbx
	.byte 0x67,0xe8,0x9a,0xe3,0x01,0x00
	test eax, eax
	je .L3f723
	lea rsi, [rip + a1]
	mov rdi, rbx
	.byte 0x67,0xe8,0x82,0xe3,0x01,0x00
	test eax, eax
	je .L3f72a
	lea rsi, [rip + a0]
	mov rdi, rbx
	.byte 0x67,0xe8,0x6a,0xe3,0x01,0x00
	test eax, eax
	je .L3f731
	lea rsi, [rip + aTrue]
	mov rdi, rbx
	.byte 0x67,0xe8,0x56,0xe3,0x01,0x00
	test eax, eax
	je .L3f738
	lea rsi, [rip + src]
	mov rdi, rbx
	.byte 0x67,0xe8,0x42,0xe3,0x01,0x00
	test eax, eax
	je .L3f73f
	lea rsi, [rip + aYes_1]
	mov rdi, rbx
	.byte 0x67,0xe8,0x2e,0xe3,0x01,0x00
	test eax, eax
	je .L3f746
	lea rsi, [rip + aNo]
	mov rdi, rbx
	.byte 0x67,0xe8,0x1a,0xe3,0x01,0x00
	mov ecx, eax
	mov eax, 3
	test ecx, ecx
	jne .L3f759
	mov eax, 8
	jmp .L3f74b
.L3f718:
	xor eax, eax
	jmp .L3f74b
.L3f71c:
	mov eax, 1
	jmp .L3f74b
.L3f723:
	mov eax, 2
	jmp .L3f74b
.L3f72a:
	mov eax, 3
	jmp .L3f74b
.L3f731:
	mov eax, 4
	jmp .L3f74b
.L3f738:
	mov eax, 5
	jmp .L3f74b
.L3f73f:
	mov eax, 6
	jmp .L3f74b
.L3f746:
	mov eax, 7
.L3f74b:
	shl eax, 4
	lea rcx, [rip + switch_from_kWords]
	mov eax, dword ptr [rax + rcx + 8]
.L3f759:
	add rsp, 8
	pop rbx
	pop rbp
	ret
	.size switch_from, . - switch_from
.endif

.ifndef FROM_C_tell_needs
	.section .text.tell_needs,"ax",@progbits
	.globl tell_needs
	.type tell_needs,@function
tell_needs:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 1048
	lea rbx, [rbp - 1076]
	vxorps xmm0, xmm0, xmm0
	mov r15d, esi
	mov r14, rdi
	mov edx, 772
	xor esi, esi
	mov rdi, rbx
	vmovups ymmword ptr [rbp - 224], ymm0
	vmovups ymmword ptr [rbp - 240], ymm0
	vmovups ymmword ptr [rbp - 272], ymm0
	vmovups ymmword ptr [rbp - 304], ymm0
	vzeroupper
	call qword ptr [rip + memset_ptr]
	test r15d, r15d
	jle .L3ff9a
	mov r13d, r15d
	xor ebx, ebx
	lea r12, [rip + data_d2228]
	lea r15, [rbp - 304]
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L3faf0:
	mov rsi, qword ptr [r14 + 8*rbx]
	mov rdi, r15
	mov rdx, r12
	call mods_add_in
	inc rbx
	cmp r13, rbx
	jne .L3faf0
	mov eax, dword ptr [rbp - 296]
	lea rbx, [rbp - 1076]
	mov qword ptr [rip + g_needing], r15
	mov qword ptr [rbp - 96], 0
	test eax, eax
	jle .L3ffa8
	mov r15, qword ptr [rbp - 304]
	imul r12, rax, 88
	xor r13d, r13d
	xor r14d, r14d
	.byte 0x0f,0x1f,0x40,0x00
.L3fb40:
	mov rdi, qword ptr [r15 + r13]
	call need_machine
	not eax
	add r13, 88
	shr eax, 31
	or r14d, eax
	cmp r12, r13
	jne .L3fb40
	xor eax, eax
	xor r13d, r13d
	mov dword ptr [rbp - 68], 0
	mov dword ptr [rbp - 76], 0
	mov dword ptr [rbp - 72], 0
	mov qword ptr [rbp - 120], rax
	mov qword ptr [rbp - 128], r13
	.byte 0x0f,0x1f,0x40,0x00
.L3fb80:
	mov r15, qword ptr [rbp - 304]
	imul r12, r13, 88
	mov rdi, qword ptr [r15 + r12]
	call is_mod_file
	test eax, eax
	je .L3ff7e
	mov rdi, qword ptr [r15 + r12 + 8]
	lea rsi, [rbp - 136]
	mov qword ptr [rbp - 136], 0
	mov qword ptr [rbp - 184], rdi
	call read_whole
	mov r8, rax
	test rax, rax
	je .L3fbe0
	mov r9, qword ptr [rbp - 136]
	cmp r9, 64
	jb .L3fbe0
	movzx eax, word ptr [r8]
	cmp eax, 23117
	je .L3fc0a
	nop
.L3fbe0:
	mov rdi, r8
	call qword ptr [rip + free_ptr]
	test r14d, r14d
	jne .L3ff24
	movsxd rax, dword ptr [rbp - 296]
	inc r13
	cmp r13, rax
	jl .L3fb80
	jmp .L3ffa8
.L3fc0a:
	mov ecx, dword ptr [r8 + 60]
	mov rax, r9
	sub rax, rcx
	jb .L3fbe0
	cmp rax, 84
	jb .L3fbe0
	cmp dword ptr [r8 + rcx], 17744
	jne .L3fbe0
	mov eax, dword ptr [r8 + rcx + 80]
	mov edx, 4096
	add eax, edx
	cmp eax, 4097
	jb .L3fbe0
	lea rax, [rcx + 148]
	cmp rax, r9
	ja .L3fbe0
	mov eax, dword ptr [r8 + rcx + 144]
	mov r10, r9
	test eax, eax
	je .L3fcb3
	movzx edx, word ptr [r8 + rcx + 6]
	mov r10, r9
	test dx, dx
	je .L3fcb3
	movzx esi, word ptr [r8 + rcx + 20]
	mov r10, r9
	lea rdi, [rcx + rsi + 48]
	cmp rdi, r9
	ja .L3fcb3
	dec edx
	lea rcx, [rcx + rsi + 88]
	.byte 0x0f,0x1f,0x40,0x00
.L3fc80:
	mov r10d, eax
	sub r10d, dword ptr [r8 + rcx - 52]
	jb .L3fc9e
	cmp r10d, dword ptr [r8 + rcx - 48]
	jae .L3fc9e
	mov esi, dword ptr [r8 + rcx - 44]
	add r10, rsi
	cmp r10, r9
	jb .L3fcb3
.L3fc9e:
	sub dx, 1
	jb .L3fcb0
	lea rsi, [rcx + 40]
	cmp rcx, r9
	mov rcx, rsi
	jbe .L3fc80
.L3fcb0:
	mov r10, r9
.L3fcb3:
	lea rcx, [r10 + 20]
	cmp rcx, r9
	ja .L3fbe0
	xor r11d, r11d
.L3fcc3:
	mov rax, r10
	mov eax, dword ptr [r8 + r10 + 12]
	test eax, eax
	je .L3fbe0
	mov edx, dword ptr [r8 + 60]
	mov r10, rcx
	movzx ecx, word ptr [r8 + rdx + 6]
	test cx, cx
	je .L3fbe0
	movzx esi, word ptr [r8 + rdx + 20]
	lea rdi, [rdx + rsi + 48]
	cmp rdi, r9
	ja .L3fbe0
	dec ecx
	lea rsi, [rdx + rsi + 88]
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L3fd10:
	mov edi, eax
	sub edi, dword ptr [r8 + rsi - 52]
	jb .L3fd30
	cmp edi, dword ptr [r8 + rsi - 48]
	jae .L3fd30
	mov edx, dword ptr [r8 + rsi - 44]
	add rdi, rdx
	mov rdx, r9
	sub rdx, rdi
	ja .L3fd4b
.L3fd30:
	sub cx, 1
	jb .L3fbe0
	lea rdx, [rsi + 40]
	cmp rsi, r9
	mov rsi, rdx
	jbe .L3fd10
	jmp .L3fbe0
.L3fd4b:
	add rdi, r8
	xor esi, esi
	mov qword ptr [rbp - 112], r8
	mov qword ptr [rbp - 168], r9
	mov qword ptr [rbp - 160], r10
	mov dword ptr [rbp - 100], r11d
	mov qword ptr [rbp - 56], rdi
	call qword ptr [rip + memchr_ptr]
	mov r8, qword ptr [rbp - 112]
	test rax, rax
	je .L3fbe0
	mov rax, qword ptr [rbp - 56]
	cmp byte ptr [rax], 0
	je .L3feec
	xor ecx, ecx
	.byte 0x0f,0x1f,0x40,0x00
.L3fd90:
	lea rax, [rip + need_given_kStarts]
	mov qword ptr [rbp - 88], rcx
	mov rdi, qword ptr [rcx + rax]
	mov qword ptr [rbp - 64], rdi
	call qword ptr [rip + strlen_ptr]
	mov rdi, qword ptr [rbp - 56]
	mov rsi, qword ptr [rbp - 64]
	mov rdx, rax
	call qword ptr [rip + strncasecmp_ptr]
	test eax, eax
	je .L3feec
	mov rcx, qword ptr [rbp - 88]
	add rcx, 8
	cmp rcx, 152
	jne .L3fd90
	mov rdi, qword ptr [rbp - 56]
	lea rsi, [rip + aVicehookDll]
	.byte 0x67,0xe8,0x3c,0xdc,0x01,0x00
	test eax, eax
	je .L3feec
	mov rcx, -1
.L3fdf3:
	cmp rcx, 46
	je .L3fe2b
	lea rax, [rip + data_dc958]
	mov rdi, qword ptr [rbp - 56]
	mov qword ptr [rbp - 64], rcx
	movsxd rsi, dword ptr [rax + 4*rcx + 8]
	add rsi, rax
	.byte 0x67,0xe8,0x0a,0xdc,0x01,0x00
	mov rcx, qword ptr [rbp - 64]
	inc rcx
	test eax, eax
	jne .L3fdf3
	cmp rcx, 47
	jb .L3feec
.L3fe2b:
	mov eax, dword ptr [rbp - 296]
	test eax, eax
	jle .L3fed5
	mov rcx, qword ptr [rbp - 304]
	mov qword ptr [rbp - 152], rax
	neg rax
	mov byte ptr [rbp - 41], 1
	mov qword ptr [rbp - 144], rax
	mov eax, 1
	mov qword ptr [rbp - 88], rax
	jmp .L3fe8c
.L3fe60:
	mov rdx, qword ptr [rbp - 88]
	cmp rdx, qword ptr [rbp - 152]
	mov rax, qword ptr [rbp - 144]
	lea rax, [rax + rdx + 1]
	setb byte ptr [rbp - 41]
	inc rdx
	add rcx, 88
	mov qword ptr [rbp - 88], rdx
	cmp rax, 1
	je .L3fecf
.L3fe8c:
	mov rdi, qword ptr [rcx]
	mov qword ptr [rbp - 64], rcx
	mov qword ptr [rbp - 176], rdi
	call is_mod_file
	mov rcx, qword ptr [rbp - 64]
	test eax, eax
	je .L3fe60
	mov rdi, qword ptr [rbp - 176]
	mov esi, 47
	call qword ptr [rip + strrchr_ptr]
	mov rsi, qword ptr [rbp - 56]
	lea rdi, [rax + 1]
	.byte 0x67,0xe8,0x59,0xdb,0x01,0x00
	mov rcx, qword ptr [rbp - 64]
	test eax, eax
	jne .L3fe60
.L3fecf:
	test byte ptr [rbp - 41], 1
	jne .L3feec
.L3fed5:
	mov rsi, qword ptr [rbp - 184]
	mov rdx, qword ptr [rbp - 56]
	lea rdi, [rbp - 1076]
	call need_told
.L3feec:
	mov r11d, dword ptr [rbp - 100]
	mov r8, qword ptr [rbp - 112]
	mov r9, qword ptr [rbp - 168]
	mov r10, qword ptr [rbp - 160]
	cmp r11d, 254
	ja .L3fbe0
	inc r11d
	lea rcx, [r10 + 20]
	cmp rcx, r9
	jbe .L3fcc3
	jmp .L3fbe0
.L3ff24:
	lea rbx, [r15 + r12 + 8]
	lea rsi, [rip + kLuaInside]
	mov rdi, qword ptr [rbx]
	call file_says
	test eax, eax
	je .L3ff73
	mov rdi, qword ptr [rbx]
	lea rsi, [rip + aLuau]
	call file_says
	mov r15d, eax
	or r15d, dword ptr [rbp - 72]
	mov rdi, qword ptr [rbx]
	lea rsi, [rip + aMainLua]
	call file_says
	or eax, dword ptr [rbp - 76]
	mov dword ptr [rbp - 68], r15d
	mov dword ptr [rbp - 72], r15d
	mov qword ptr [rbp - 120], rax
	mov dword ptr [rbp - 76], eax
.L3ff73:
	mov r13, qword ptr [rbp - 128]
	lea rbx, [rbp - 1076]
.L3ff7e:
	movsxd r15, dword ptr [rbp - 296]
	inc r13
	cmp r13, r15
	jge .L40040
	mov qword ptr [rbp - 128], r13
	jmp .L3fb80
.L3ff9a:
	lea rax, [rbp - 304]
	mov qword ptr [rip + g_needing], rax
.L3ffa8:
	lea rdi, [rbp - 304]
	call mods_free
	cmp dword ptr [rbp - 308], 0
	mov byte ptr [rip + tell_needs_text], 0
	jle .L4002e
	mov r13, qword ptr [rip + snprintf_ptr]
	mov r15d, 1
	lea r14, [rip + aMissingSNeeded]
	xor r12d, r12d
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L3ffe0:
	mov esi, 600
	lea rax, [rip + tell_needs_text]
	lea r8, [rbx + 64]
	mov rdx, r14
	mov rcx, rbx
	lea rdi, [rax + r12]
	sub rsi, r12
	xor eax, eax
	call r13
	movsxd rcx, dword ptr [rbp - 308]
	cmp r15, rcx
	jge .L4002e
	cdqe
	add rbx, 192
	inc r15
	lea rcx, [r12 + rax + 220]
	add r12, rax
	cmp rcx, 600
	jb .L3ffe0
.L4002e:
	add rsp, 1048
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L40040:
	mov eax, dword ptr [rbp - 68]
	mov dword ptr [rbp - 96], eax
	mov rax, qword ptr [rbp - 120]
	mov dword ptr [rbp - 92], eax
	test r14d, r14d
	je .L3ffa8
	test r15d, r15d
	jle .L3ffa8
	mov r12d, 8
	xor r13d, r13d
	lea r14, [rbp - 1076]
	jmp .L4009a
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L40080:
	inc r13
	movsxd rax, r15d
	add r12, 88
	lea rbx, [rbp - 1076]
	cmp r13, rax
	jge .L3ffa8
.L4009a:
	mov rbx, qword ptr [rbp - 304]
	mov rdi, qword ptr [rbx + r12 - 8]
	call need_machine
	test eax, eax
	js .L40080
	mov eax, eax
	cmp dword ptr [rbp + 4*rax - 96], 0
	jne .L40080
	shl rax, 4
	lea rcx, [rip + kMachines]
	mov rsi, qword ptr [rbx + r12]
	mov rdi, r14
	mov rdx, qword ptr [rax + rcx + 8]
	call need_told
	mov r15d, dword ptr [rbp - 296]
	jmp .L40080
	int3
	int3
	int3
	.size tell_needs, . - tell_needs
.endif

.ifndef FROM_C_mod_roots
	.section .text.mod_roots,"ax",@progbits
	.globl mod_roots
	.type mod_roots,@function
mod_roots:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 136
	mov r12, qword ptr [rip + snprintf_ptr]
	lea rbx, [rip + aDataLeonidaMod]
	lea r14, [rip + mod_roots_path]
	mov r15, rdi
	lea rcx, [rip + aAsi_2]
	mov esi, 64
	xor eax, eax
	mov rdi, r14
	mov rdx, rbx
	call r12
	mov qword ptr [r15], r14
	lea r14, [rip + s]
	lea rcx, [rip + aDll_2]
	mov esi, 64
	mov rdx, rbx
	xor eax, eax
	mov rdi, r14
	call r12
	mov qword ptr [r15 + 8], r14
	mov qword ptr [rbp - 48], r15
	mov r14d, 2
	lea r15, [rbp - 168]
	xor r12d, r12d
	jmp .L4016d
	.byte 0x66,0x90
.L40160:
	inc r12d
	cmp r12d, 8
	je .L4024c
.L4016d:
	movsxd r13, r14d
	lea rax, [rip + mod_roots_path]
	mov esi, 64
	lea rdx, [rip + aMntUsbDLeonida]
	mov ecx, r12d
	lea r8, [rip + aAsi_2]
	mov rbx, r13
	shl rbx, 6
	add rbx, rax
	xor eax, eax
	mov rdi, rbx
	call qword ptr [rip + snprintf_ptr]
	mov rdi, rbx
	mov rsi, r15
	call qword ptr [rip + stat_ptr]
	test eax, eax
	jne .L401d6
	movzx eax, word ptr [rbp - 160]
	and eax, 61440
	movzx eax, ax
	cmp eax, 16384
	jne .L401d6
	mov rax, qword ptr [rbp - 48]
	mov qword ptr [rax + 8*r13], rbx
	inc r13d
	mov r14d, r13d
.L401d6:
	movsxd r13, r14d
	lea rax, [rip + mod_roots_path]
	mov esi, 64
	lea rdx, [rip + aMntUsbDLeonida]
	mov ecx, r12d
	lea r8, [rip + aDll_2]
	mov rbx, r13
	shl rbx, 6
	add rbx, rax
	xor eax, eax
	mov rdi, rbx
	call qword ptr [rip + snprintf_ptr]
	mov rdi, rbx
	mov rsi, r15
	call qword ptr [rip + stat_ptr]
	test eax, eax
	jne .L40160
	movzx eax, word ptr [rbp - 160]
	and eax, 61440
	movzx eax, ax
	cmp eax, 16384
	jne .L40160
	mov rax, qword ptr [rbp - 48]
	mov qword ptr [rax + 8*r13], rbx
	inc r13d
	mov r14d, r13d
	jmp .L40160
.L4024c:
	mov eax, r14d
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
	.size mod_roots, . - mod_roots
.endif

.ifndef FROM_C_switches_complete
	.section .text.switches_complete,"ax",@progbits
	.globl switches_complete
	.type switches_complete,@function
switches_complete:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 312
	cmp qword ptr [rip + n], 0
	jne .L402d0
	cmp dword ptr [rip + int_6a0760], 0
	jne .L402d0
	lea rdi, [rip + kSwitches]
	call qword ptr [rip + strdup_ptr]
	test rax, rax
	je .L402d0
	mov rdi, qword ptr [rip + buf]
	mov rbx, rax
	call qword ptr [rip + free_ptr]
	mov rdi, rbx
	mov qword ptr [rip + buf], rbx
	call qword ptr [rip + strlen_ptr]
	mov qword ptr [rip + n], rax
.L402d0:
	cmp dword ptr [rip + int_6a0748], 0
	jle .L40447
	xor r12d, r12d
	lea r15, [rbp - 336]
	lea rbx, [rip + g_mods]
	lea r14, [rip + buf]
	lea rdx, [rbp - 352]
	mov dword ptr [rbp - 44], 0
	jmp .L4033a
.L40305:
	mov rdi, r14
	mov rsi, r13
	lea rdx, [rip + aOn]
	xor ecx, ecx
	call cfg_set
	cmp eax, 1
	adc dword ptr [rbp - 44], 0
.L40320:
	lea rdx, [rbp - 352]
.L40327:
	movsxd rax, dword ptr [rip + int_6a0748]
	inc r12
	cmp r12, rax
	jge .L403c6
.L4033a:
	imul r13, r12, 664
	cmp dword ptr [r13 + rbx + 656], 0
	je .L40327
	mov eax, dword ptr [r13 + rbx + 648]
	cmp eax, 1
	je .L40327
	cmp eax, 4
	je .L40327
	mov rdi, r14
	xor esi, esi
	add r13, rbx
	call cfg_line
	test eax, eax
	je .L40305
	mov qword ptr [rbp - 56], r12
	mov r12, r14
	xor ebx, ebx
	lea r14, [rbp - 352]
	nop
.L40380:
	mov rdi, r15
	mov rsi, r13
	call cfg_same
	mov rsi, qword ptr [rbp - 344]
	test eax, eax
	mov eax, 1
	mov rdi, r12
	mov rdx, r14
	cmovne ebx, eax
	call cfg_line
	test eax, eax
	jne .L40380
	mov r14, r12
	mov r12, qword ptr [rbp - 56]
	test ebx, ebx
	lea rbx, [rip + g_mods]
	jne .L40320
	jmp .L40305
.L403c6:
	cmp dword ptr [rbp - 44], 0
	je .L40447
	cmp dword ptr [rip + int_6a0760], 0
	lea rdx, [rip + aWhatIsThereCan]
	je .L403fd
.L403dc:
	lea rsi, [rip + aSwitchesCouldN]
	xor edi, edi
	xor eax, eax
	add rsp, 312
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp say_for
.L403fd:
	mov rbx, rdx
	mov rsi, qword ptr [rip + buf]
	mov rdx, qword ptr [rip + n]
	lea rdi, [rip + aDataLeonidaMod_7]
	call replace_file
	test eax, eax
	je .L4043d
	cmp dword ptr [rip + int_6a0760], 0
	mov rdx, rbx
	jne .L403dc
	call qword ptr [rip + __error_ptr]
	mov edi, dword ptr [rax]
	call qword ptr [rip + strerror_ptr]
	mov rdx, rax
	jmp .L403dc
.L4043d:
	mov dword ptr [rip + int_6a2778], 0
.L40447:
	add rsp, 312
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
	.size switches_complete, . - switches_complete
.endif

.ifndef FROM_C_switches_read
	.section .text.switches_read,"ax",@progbits
	.globl switches_read
	.type switches_read,@function
switches_read:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 296
	call switches_load
	cmp dword ptr [rip + int_6a2778], 0
	je .L40796
	cmp dword ptr [rip + int_6a0760], 0
	lea rdx, [rip + aWhatIsThereCan]
	je .L40842
.L40786:
	lea rsi, [rip + aSwitchesCouldN]
	xor edi, edi
	xor eax, eax
	call say_for
.L40796:
	cmp dword ptr [rip + int_6a0760], 0
	je .L407af
.L4079f:
	lea rsi, [rip + aSwitchesDataLe]
	xor edi, edi
	xor eax, eax
	call say_for
.L407af:
	lea rdi, [rip + buf]
	lea rdx, [rbp - 336]
	xor esi, esi
	call cfg_line
	test eax, eax
	je .L40830
	lea rbx, [rbp - 320]
	lea r14, [rbp - 224]
	lea r15, [rip + buf]
	lea r12, [rbp - 336]
	lea r13, [rip + aSwitchesSSSays]
	jmp .L40806
	nop dword ptr [rax]
.L407f0:
	mov rsi, qword ptr [rbp - 328]
	mov rdi, r15
	mov rdx, r12
	call cfg_line
	test eax, eax
	je .L40830
.L40806:
	cmp byte ptr [rbp - 320], 0
	je .L407f0
	mov rdi, r14
	call switch_from
	cmp eax, 3
	jne .L407f0
	xor edi, edi
	mov rsi, r13
	mov rdx, rbx
	mov rcx, r14
	xor eax, eax
	call say_for
	jmp .L407f0
.L40830:
	add rsp, 296
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L40842:
	mov rbx, rdx
	mov rsi, qword ptr [rip + buf]
	mov rdx, qword ptr [rip + n]
	lea rdi, [rip + aDataLeonidaMod_7]
	call replace_file
	test eax, eax
	je .L40889
	cmp dword ptr [rip + int_6a0760], 0
	mov rdx, rbx
	jne .L40786
	call qword ptr [rip + __error_ptr]
	mov edi, dword ptr [rax]
	call qword ptr [rip + strerror_ptr]
	mov rdx, rax
	jmp .L40786
.L40889:
	mov dword ptr [rip + int_6a2778], 0
	cmp dword ptr [rip + int_6a0760], 0
	jne .L4079f
	jmp .L407af
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size switches_read, . - switches_read
.endif

.ifndef FROM_C_switches_load
	.section .text.switches_load,"ax",@progbits
	.globl switches_load
	.type switches_load,@function
switches_load:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 128
	lea rdi, [rip + aDataLeonidaMod_7]
	lea rsi, [rbp - 160]
	call qword ptr [rip + stat_ptr]
	test eax, eax
	je .L40902
	vxorps xmm0, xmm0, xmm0
	xor eax, eax
	vmovups ymmword ptr [rbp - 72], ymm0
	vmovups ymmword ptr [rbp - 96], ymm0
	vmovups ymmword ptr [rbp - 128], ymm0
	vmovups ymmword ptr [rbp - 160], ymm0
	cmp rax, qword ptr [rip + long_6a27a8]
	je .L4090f
	jmp .L4092a
.L40902:
	mov rax, qword ptr [rbp - 120]
	cmp rax, qword ptr [rip + long_6a27a8]
	jne .L4092a
.L4090f:
	mov rax, qword ptr [rbp - 88]
	cmp rax, qword ptr [rip + long_6a27c8]
	jne .L4092a
	mov eax, dword ptr [rbp - 156]
	cmp eax, dword ptr [rip + int_6a2784]
	je .L40934
.L4092a:
	mov dword ptr [rip + int_6a2778], 0
.L40934:
	lea rdi, [rip + buf]
	lea rsi, [rip + aDataLeonidaMod_7]
	vzeroupper
	call cfg_load
	cmp dword ptr [rip + int_6a2778], 0
	jle .L40998
	lea rbx, [rip + data_6a0778]
	xor r12d, r12d
	lea r14, [rip + buf]
	lea r15, [rip + aCrashed]
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L40970:
	lea rcx, [rbx + 96]
	mov rdi, r14
	mov rsi, rbx
	mov rdx, r15
	call cfg_set
	movsxd rax, dword ptr [rip + int_6a2778]
	inc r12
	add rbx, 256
	cmp r12, rax
	jl .L40970
.L40998:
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
	int3
	int3
	int3
	.size switches_load, . - switches_load
.endif

.ifndef FROM_C_need_told
	.section .text.need_told,"ax",@progbits
	.globl need_told
	.type need_told,@function
need_told:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 392
	mov r15d, dword ptr [rdi + 768]
	mov qword ptr [rbp - 48], rsi
	mov qword ptr [rbp - 80], rdx
	mov qword ptr [rbp - 72], rdi
	test r15d, r15d
	jle .L40f2f
	mov r12, qword ptr [rip + strncasecmp_ptr]
	mov r13, rdx
	xor r14d, r14d
	mov rbx, rdi
	.byte 0x0f,0x1f,0x40,0x00
.L40f00:
	mov edx, 63
	mov rdi, rbx
	mov rsi, r13
	call r12
	test eax, eax
	je .L40f24
	inc r14
	add rbx, 192
	cmp r15, r14
	jne .L40f00
	mov r14d, r15d
.L40f24:
	cmp r14d, 4
	jne .L40f32
	jmp .L4116e
.L40f2f:
	xor r14d, r14d
.L40f32:
	mov rcx, qword ptr [rbp - 80]
	mov eax, r14d
	lea r12, [rax + 2*rax]
	cmp r14d, r15d
	jne .L40f75
	mov r14, qword ptr [rbp - 72]
	mov rbx, r12
	inc r15d
	lea rdx, [rip + aS_1]
	mov esi, 64
	xor eax, eax
	shl rbx, 6
	lea rdi, [r14 + rbx]
	mov dword ptr [r14 + 768], r15d
	call qword ptr [rip + snprintf_ptr]
	mov byte ptr [r14 + rbx + 64], 0
.L40f75:
	mov rbx, qword ptr [rbp - 48]
	mov esi, 47
	mov qword ptr [rbp - 64], r12
	mov rdi, rbx
	call qword ptr [rip + strrchr_ptr]
	mov rdi, rbx
	mov esi, 47
	mov qword ptr [rbp - 56], rax
	call qword ptr [rip + strchr_ptr]
	test rax, rax
	je .L41001
	mov r14, qword ptr [rip + strncasecmp_ptr]
	mov r12, qword ptr [rip + strchr_ptr]
	mov r15, rax
	xor r13d, r13d
	lea rbx, [rip + aPackages]
	jmp .L40fd6
	nop
.L40fc0:
	inc r15
	mov esi, 47
	mov rdi, r15
	call r12
	mov r15, rax
	test rax, rax
	je .L41004
.L40fd6:
	mov edx, 10
	mov rdi, r15
	mov rsi, rbx
	call r14
	test eax, eax
	jne .L40fc0
	lea rax, [r15 + 9]
	lea rdi, [r15 + 10]
	mov esi, 47
	mov qword ptr [rbp - 56], rax
	call r12
	mov r13, rax
	jmp .L40fc0
.L41001:
	xor r13d, r13d
.L41004:
	test r13, r13
	jne .L41041
	mov r14, qword ptr [rbp - 56]
	mov r15, qword ptr [rbp - 64]
	test r14, r14
	je .L4103c
	cmp r14, qword ptr [rbp - 48]
	jbe .L41034
	lea rsi, [rip + aMainLua_0]
	mov rdi, r14
	.byte 0x67,0xe8,0xf4,0xc9,0x01,0x00
	test eax, eax
	je .L41250
.L41034:
	inc r14
	mov r13, r14
	jmp .L4105d
.L4103c:
	mov rax, r14
	jmp .L41049
.L41041:
	mov rax, qword ptr [rbp - 56]
	mov r15, qword ptr [rbp - 64]
.L41049:
	mov r14, r13
.L4104c:
	test rax, rax
	lea r13, [rax + 1]
	cmove r13, qword ptr [rbp - 48]
	test r14, r14
	jne .L41088
.L4105d:
	mov rdi, r13
	call qword ptr [rip + strlen_ptr]
	mov rbx, rax
	cmp rax, 5
	jb .L4108e
	lea r14, [r13 + rbx - 5]
	lea rsi, [rip + aLuau]
	mov rdi, r14
	.byte 0x67,0xe8,0x9c,0xc9,0x01,0x00
	test eax, eax
	jne .L4108e
.L41088:
	sub r14, r13
	mov rbx, r14
.L4108e:
	mov r14, qword ptr [rip + snprintf_ptr]
	lea rdx, [rip + aS_2]
	lea rdi, [rbp - 144]
	mov esi, 64
	mov ecx, ebx
	mov r8, r13
	xor eax, eax
	call r14
	mov rax, qword ptr [rbp - 72]
	shl r15, 6
	lea rbx, [rip + aS_3]
	lea r13, [rbp - 432]
	mov esi, 132
	mov rdi, r13
	mov rdx, rbx
	lea r15, [rax + r15 + 64]
	xor eax, eax
	mov rcx, r15
	call r14
	lea r12, [rbp - 224]
	mov esi, 72
	mov rdx, rbx
	lea rcx, [rbp - 144]
	xor eax, eax
	mov rdi, r12
	call r14
	mov rdi, r15
	call qword ptr [rip + strlen_ptr]
	mov rdi, r13
	mov rsi, r12
	mov rbx, rax
	call qword ptr [rip + strstr_ptr]
	test rax, rax
	jne .L4116e
	lea rdi, [rbp - 144]
	call qword ptr [rip + strlen_ptr]
	lea rax, [rbx + rax + 3]
	cmp rax, 128
	ja .L4116e
	mov esi, 128
	add r15, rbx
	lea rax, [rip + data_d2228]
	lea rcx, [rip + text_d19d7]
	lea rdx, [rip + aSS]
	lea r8, [rbp - 144]
	sub rsi, rbx
	test rbx, rbx
	mov rdi, r15
	cmove rcx, rax
	xor eax, eax
	call qword ptr [rip + snprintf_ptr]
.L4116e:
	mov rax, qword ptr [rip + g_needing]
	cmp dword ptr [rax + 8], 0
	jle .L4123e
	mov r15d, 80
	lea r12, [rbp - 432]
	xor r13d, r13d
	jmp .L411c2
.L41191:
	mov esi, dword ptr [rbx + 648]
.L41197:
	mov rdi, rbx
	lea rdx, [rip + aS_1]
	mov rcx, r12
	xor eax, eax
	call mod_set
	mov rax, qword ptr [rip + g_needing]
.L411b2:
	movsxd rcx, dword ptr [rax + 8]
	inc r13
	add r15, 88
	cmp r13, rcx
	jge .L4123e
.L411c2:
	mov r14, qword ptr [rax]
	mov rcx, qword ptr [rbp - 48]
	cmp qword ptr [r14 + r15 - 72], rcx
	jne .L411b2
	cmp qword ptr [r14 + r15], 0
	je .L411b2
	mov rcx, qword ptr [rbp - 80]
	mov esi, 200
	mov rdi, r12
	lea rdx, [rip + aNeedsSWhichIsN]
	xor eax, eax
	call qword ptr [rip + snprintf_ptr]
	mov rbx, qword ptr [r14 + r15]
	mov rdi, r12
	lea rsi, [rbx + 352]
	call qword ptr [rip + strcmp_ptr]
	test eax, eax
	je .L4123e
	mov rdi, rbx
	lea rsi, [rip + aS_1]
	mov rdx, r12
	xor eax, eax
	call say_for
	mov rdi, qword ptr [r14 + r15 - 80]
	mov rbx, qword ptr [r14 + r15]
	call is_mod_file
	test eax, eax
	jne .L41191
	mov esi, 3
	jmp .L41197
.L4123e:
	add rsp, 392
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L41250:
	lea rcx, [r14 - 1]
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L41260:
	cmp rcx, qword ptr [rbp - 48]
	jbe .L4127a
	cmp byte ptr [rcx], 47
	lea rax, [rcx - 1]
	mov rcx, rax
	jne .L41260
	inc rax
	jmp .L4104c
.L4127a:
	mov rax, qword ptr [rbp - 48]
	jmp .L4104c
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size need_told, . - need_told
.endif

.ifndef FROM_C_mods_free
	.section .text.mods_free,"ax",@progbits
	.globl mods_free
	.type mods_free,@function
mods_free:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	cmp dword ptr [rdi + 8], 0
	mov rbx, rdi
	jle .L41307
	mov r12, qword ptr [rip + free_ptr]
	mov r14d, 56
	xor r15d, r15d
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L412c0:
	mov r13, qword ptr [rbx]
	mov rdi, qword ptr [r13 + r14 - 56]
	call r12
	mov rdi, qword ptr [r13 + r14 - 48]
	call r12
	mov rdi, qword ptr [r13 + r14 - 8]
	call r12
	mov rdi, qword ptr [r13 + r14]
	call r12
	vxorps xmm0, xmm0, xmm0
	mov qword ptr [r13 + r14 + 8], 0
	inc r15
	vmovups xmmword ptr [r13 + r14 - 8], xmm0
	add r14, 88
	movsxd rax, dword ptr [rbx + 8]
	cmp r15, rax
	jl .L412c0
.L41307:
	mov rdi, qword ptr [rbx]
	mov r14, qword ptr [rip + free_ptr]
	call r14
	mov rdi, qword ptr [rbx + 16]
	call r14
	mov rdi, qword ptr [rbx + 72]
	call r14
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [rbx + 80], ymm0
	vmovups ymmword ptr [rbx + 64], ymm0
	vmovups ymmword ptr [rbx + 32], ymm0
	vmovups ymmword ptr [rbx], ymm0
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
	.size mods_free, . - mods_free
.endif

.ifndef FROM_C_mods_add_in
	.section .text.mods_add_in,"ax",@progbits
	.globl mods_add_in
	.type mods_add_in,@function
mods_add_in:
.L41350:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 1928
	lea rbx, [rip + strcasecmp]
	mov qword ptr [rbp - 136], rsi
	mov r14, rdi
	lea rsi, [rip + aMods]
	mov rdi, rdx
	mov r12, rdx
	call rbx
	lea rsi, [rip + aScripts]
	mov rdi, r12
	mov dword ptr [rbp - 116], eax
	call rbx
	mov cl, 1
	mov qword ptr [rbp - 64], r14
	mov dword ptr [rbp - 88], ecx
	test eax, eax
	je .L413d5
	lea rsi, [rip + mods_add_in_kLua]
	mov rdi, r12
	.byte 0x67,0xe8,0x70,0xc6,0x01,0x00
	test eax, eax
	je .L413d5
	lea rsi, [rip + aPackages_0]
	mov rdi, r12
	.byte 0x67,0xe8,0x5c,0xc6,0x01,0x00
	test eax, eax
	mov dword ptr [rbp - 88], 0
	setne al
	mov dword ptr [rbp - 84], eax
	jmp .L413dc
.L413d5:
	mov dword ptr [rbp - 84], 0
.L413dc:
	mov rdi, qword ptr [rbp - 136]
	lea rsi, [rbp - 92]
	mov dword ptr [rbp - 92], 0
	call folder_names
	mov r14d, dword ptr [rbp - 92]
	mov r15, rax
	test r14d, r14d
	jle .L41fe1
	lea rbx, [rbp - 1248]
	xor r13d, r13d
	mov qword ptr [rbp - 104], r12
	mov qword ptr [rbp - 72], r15
	jmp .L41442
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L41420:
	mov rax, qword ptr [rbp - 64]
	inc dword ptr [rax + 60]
.L41427:
	movsxd r14, dword ptr [rbp - 92]
	mov r15, qword ptr [rbp - 72]
	inc r13
	lea rbx, [rbp - 1248]
	cmp r13, r14
	jge .L41fb1
.L41442:
	vxorps xmm0, xmm0, xmm0
	mov rcx, qword ptr [rbp - 136]
	mov esi, 512
	mov rdi, rbx
	lea rdx, [rip + aSS_0]
	xor eax, eax
	vmovups ymmword ptr [rbp - 480], ymm0
	vmovups ymmword ptr [rbp - 512], ymm0
	vmovups ymmword ptr [rbp - 544], ymm0
	vmovups ymmword ptr [rbp - 576], ymm0
	vmovups ymmword ptr [rbp - 608], ymm0
	vmovups ymmword ptr [rbp - 640], ymm0
	mov r8, qword ptr [r15 + 8*r13]
	vzeroupper
	call qword ptr [rip + snprintf_ptr]
	mov rdi, rbx
	lea rsi, [rbp - 1368]
	call qword ptr [rip + stat_ptr]
	test eax, eax
	jne .L41420
	movzx r12d, word ptr [rbp - 1360]
	and r12d, 61440
	cmp r12d, 16384
	jne .L41549
	cmp dword ptr [rbp - 116], 0
	je .L415a7
	mov rax, qword ptr [rbp - 104]
	cmp byte ptr [rax], 0
	jne .L415c3
	mov rax, qword ptr [rbp - 72]
	lea rbx, [rip + strcasecmp]
	lea rsi, [rip + aMods_0]
	mov r15, qword ptr [rax + 8*r13]
	mov rdi, r15
	call rbx
	test eax, eax
	je .L4185c
	mov rdi, r15
	lea rsi, [rip + aPlugins]
	call rbx
	test eax, eax
	je .L4185c
	mov rdi, r15
	lea rsi, [rip + aScripts_0]
	call rbx
	test eax, eax
	je .L4185c
	mov rdi, r15
	lea rsi, [rip + aPackages_1]
	call rbx
	lea rbx, [rbp - 1248]
	test eax, eax
	jne .L415c3
	jmp .L41863
.L41549:
	mov r14, qword ptr [r15 + 8*r13]
	mov rdi, r14
	call qword ptr [rip + strlen_ptr]
	mov dword ptr [rbp - 44], r12d
	cmp rax, 4
	jae .L4156b
	mov r12, r13
	xor r15d, r15d
	jmp .L41723
.L4156b:
	lea r15, [rip + strcasecmp]
	lea rbx, [r14 + rax - 4]
	lea rsi, [rip + aAsi]
	mov rdi, rbx
	call r15
	mov r12, r13
	test eax, eax
	je .L41720
	mov rdi, rbx
	lea rsi, [rip + aDll]
	call r15
	test eax, eax
	sete r15b
	jmp .L41723
.L415a7:
	mov r15, qword ptr [r15 + 8*r13]
	lea rsi, [rip + aScripts_0]
	mov rdi, r15
	.byte 0x67,0xe8,0x65,0xc4,0x01,0x00
	test eax, eax
	je .L41863
.L415c3:
	cmp byte ptr [rbp - 88], 0
	je .L4162a
.L415c9:
	lea r15, [rbp - 1968]
	mov esi, 600
	lea rdx, [rip + aSMainLua]
	mov rcx, rbx
	xor eax, eax
	mov rdi, r15
	call qword ptr [rip + snprintf_ptr]
	mov rdi, r15
	lea rsi, [rbp - 440]
	call qword ptr [rip + stat_ptr]
	movzx ecx, word ptr [rbp - 432]
	test eax, eax
	mov r15, qword ptr [rbp - 72]
	mov rdi, rbx
	setne al
	and ecx, 61440
	cmp ecx, 32768
	setne bl
	or bl, al
	mov eax, dword ptr [rbp - 88]
	or al, bl
	je .L41641
	xor bl, 1
	jmp .L41655
.L4162a:
	mov rax, qword ptr [rbp - 104]
	cmp byte ptr [rax], 0
	je .L415c9
	cmp dword ptr [rbp - 116], 0
	je .L415c9
	mov r15, qword ptr [rbp - 72]
	xor ebx, ebx
	jmp .L41655
.L41641:
	mov rsi, qword ptr [r15 + 8*r13]
	mov rdx, r15
	mov ecx, r14d
	call has_program
	test eax, eax
	sete bl
.L41655:
	mov rcx, qword ptr [rbp - 104]
	xor eax, eax
	cmp byte ptr [rcx], 0
	jne .L4189c
	mov edx, 0
	test bl, bl
	jne .L4189e
	mov qword ptr [rbp - 80], r13
	lea r13, [rbp - 1968]
	lea rbx, [rbp - 1248]
	mov esi, 600
	lea rdx, [rip + aSMods]
	xor eax, eax
	mov rdi, r13
	mov rcx, rbx
	call qword ptr [rip + snprintf_ptr]
	mov rdi, r13
	lea rsi, [rbp - 440]
	call qword ptr [rip + stat_ptr]
	test eax, eax
	jne .L416c7
	movzx eax, word ptr [rbp - 432]
	and eax, 61440
	movzx eax, ax
	cmp eax, 16384
	je .L41713
.L416c7:
	mov esi, 600
	mov rdi, r13
	lea rdx, [rip + aSPackages]
	mov rcx, rbx
	xor eax, eax
	call qword ptr [rip + snprintf_ptr]
	mov rdi, r13
	lea rsi, [rbp - 440]
	call qword ptr [rip + stat_ptr]
	test eax, eax
	jne .L41a52
	movzx eax, word ptr [rbp - 432]
	and eax, 61440
	movzx eax, ax
	cmp eax, 16384
	jne .L41a52
.L41713:
	mov r13, qword ptr [rbp - 80]
.L41717:
	xor edx, edx
	mov al, 1
	jmp .L417eb
.L41720:
	mov r15b, 1
.L41723:
	mov rax, qword ptr [rbp - 104]
	cmp byte ptr [rax], 0
	jne .L4173f
	mov rdi, r14
	call qword ptr [rip + strlen_ptr]
	cmp rax, 4
	jae .L417f2
.L4173f:
	mov rdi, r14
	call is_useless
	test eax, eax
	je .L417d0
.L4174f:
	mov rdi, r14
	call qword ptr [rip + strlen_ptr]
	mov r15, rax
	cmp rax, 4
	jae .L41770
	mov r13, r12
	cmp r15, 3
	jne .L41427
	jmp .L417a0
.L41770:
	lea rbx, [r14 + r15 - 4]
	lea rsi, [rip + aZip]
	mov rdi, rbx
	.byte 0x67,0xe8,0x9b,0xc2,0x01,0x00
	mov r13, r12
	test eax, eax
	je .L417ba
	mov rdi, rbx
	lea rsi, [rip + aRar]
	.byte 0x67,0xe8,0x84,0xc2,0x01,0x00
	test eax, eax
	je .L417ba
.L417a0:
	lea rdi, [r14 + r15 - 3]
	lea rsi, [rip + a7z]
	.byte 0x67,0xe8,0x6e,0xc2,0x01,0x00
	test eax, eax
	jne .L41427
.L417ba:
	lea rdi, [rip + aModsSHasToBeUn]
	mov rsi, r14
	xor eax, eax
	call say
	jmp .L41427
.L417d0:
	test r15b, r15b
	je .L419e3
	mov r13, r12
	mov r15, qword ptr [rbp - 72]
	mov r12d, dword ptr [rbp - 44]
	mov edx, 1
	xor eax, eax
.L417eb:
	xor ebx, ebx
	jmp .L4189e
.L417f2:
	mov r13, rax
	add rax, r14
	lea rsi, [rip + aPng]
	lea rbx, [rax - 4]
	mov qword ptr [rbp - 56], rax
	mov rdi, rbx
	.byte 0x67,0xe8,0x10,0xc2,0x01,0x00
	test eax, eax
	je .L4174f
	mov rdi, rbx
	lea rsi, [rip + aJpg]
	.byte 0x67,0xe8,0xf8,0xc1,0x01,0x00
	test eax, eax
	je .L4174f
	cmp r13, 4
	je .L4173f
	mov rdi, qword ptr [rbp - 56]
	lea rsi, [rip + aJpeg]
	add rdi, -5
	.byte 0x67,0xe8,0xd1,0xc1,0x01,0x00
	test eax, eax
	jne .L4173f
	jmp .L4174f
.L4185c:
	lea rbx, [rbp - 1248]
.L41863:
	mov rcx, qword ptr [rbp - 104]
	lea r14, [rbp - 640]
	mov esi, 192
	lea rdx, [rip + aSS_1]
	mov r8, r15
	xor eax, eax
	mov rdi, r14
	call qword ptr [rip + snprintf_ptr]
	mov rdi, qword ptr [rbp - 64]
	mov rsi, rbx
	mov rdx, r14
	call .L41350
	jmp .L41427
.L4189c:
	xor edx, edx
.L4189e:
	movzx ecx, r12w
	mov edi, eax
	cmp ecx, 16384
	mov rcx, qword ptr [rbp - 64]
	setne sil
	cmp dword ptr [rcx + 88], 0
	je .L41c36
.L418bc:
	mov qword ptr [rcx + 96], 0
.L418c4:
	mov r15, qword ptr [rbp - 64]
	lea rcx, [rip + mods_add_in_kLua]
	lea rsi, [rip + data_d2228]
	mov dword ptr [r15 + 104], 0
	test dil, dil
	cmovne rcx, rsi
	jne .L41903
	mov rdx, qword ptr [rbp - 72]
	test bl, bl
	jne .L41907
	mov rcx, qword ptr [rbp - 104]
	lea rax, [rip + aMods]
	cmp byte ptr [rcx], 0
	cmove rcx, rax
	jmp .L41907
.L41903:
	mov rdx, qword ptr [rbp - 72]
.L41907:
	mov r8, rsi
	lea r14, [rbp - 640]
	test dil, dil
	jne .L4191a
	mov r8, qword ptr [rdx + 8*r13]
.L4191a:
	test dil, dil
	lea r9, [rip + text_d2042]
	movzx ebx, r12w
	mov rdi, r14
	lea rdx, [rip + aSSS]
	cmovne r9, rsi
	cmp ebx, 16384
	cmovne r9, rsi
	mov esi, 192
	xor eax, eax
	call qword ptr [rip + snprintf_ptr]
	mov rdi, r15
	lea rsi, [rbp - 1248]
	mov rdx, r14
	cmp ebx, 16384
	jne .L4196e
	mov ecx, 1
	call mods_walk
	jmp .L4197a
.L4196e:
	lea rcx, [rbp - 1368]
	call mods_note
.L4197a:
	mov rdi, qword ptr [r15 + 96]
	test rdi, rdi
	je .L41427
	cmp ebx, 16384
	jne .L41427
	mov rax, qword ptr [rbp - 64]
	mov ecx, dword ptr [rax + 104]
	test ecx, ecx
	je .L41427
	cmp dword ptr [rdi + 656], 0
	jne .L41427
	cmp ecx, 1
	lea r8, [rip + aS_14]
	lea rax, [rip + data_d2228]
	lea rdx, [rip + aDModelFileS]
	mov dword ptr [rdi + 656], 1
	cmove r8, rax
	xor esi, esi
	xor eax, eax
	call mod_set
	jmp .L41427
.L419e3:
	mov rdi, r14
	mov esi, 46
	call qword ptr [rip + strrchr_ptr]
	mov r15, qword ptr [rbp - 72]
	mov r13, r12
	test rax, rax
	je .L41c0e
	sub eax, r14d
	lea r15, [rbp - 640]
	mov esi, 192
	lea rdx, [rip + aS_2]
	mov r8, r14
	xor ebx, ebx
	mov ecx, eax
	mov rdi, r15
	xor eax, eax
	call qword ptr [rip + snprintf_ptr]
	mov rcx, qword ptr [rbp - 64]
	mov r12d, dword ptr [rbp - 44]
	mov esi, 0
	mov edx, 0
	mov edi, 0
	mov r14, r15
	cmp dword ptr [rcx + 88], 0
	jne .L418bc
	jmp .L41c3c
.L41a52:
	mov dword ptr [rbp - 44], r12d
	lea r12, [rbp - 1968]
	mov esi, 600
	lea rdx, [rip + aSS_0]
	mov rcx, rbx
	lea r8, [rip + aPlugins]
	xor eax, eax
	mov dword ptr [rbp - 440], 0
	xor r15d, r15d
	mov rdi, r12
	call qword ptr [rip + snprintf_ptr]
	mov rdi, r12
	lea rsi, [rbp - 440]
	call folder_names
	mov qword ptr [rbp - 56], rax
	mov eax, dword ptr [rbp - 440]
	mov qword ptr [rbp - 112], rax
	test eax, eax
	.byte 0x0f,0x8e,0x7f,0x00,0x00,0x00
	xor r12d, r12d
	xor r15d, r15d
	jmp .L41ada
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L41ac0:
	xor eax, eax
.L41ac2:
	movzx eax, al
	mov rdi, r13
	or r15d, eax
	call qword ptr [rip + free_ptr]
	inc r12
	cmp qword ptr [rbp - 112], r12
	je .L41b2f
.L41ada:
	mov rax, qword ptr [rbp - 56]
	mov r13, qword ptr [rax + 8*r12]
	mov rdi, r13
	call qword ptr [rip + strlen_ptr]
	cmp rax, 4
	jb .L41ac0
	lea rbx, [r13 + rax - 4]
	lea rax, [rip + strcasecmp]
	lea rsi, [rip + aAsi]
	mov rdi, rbx
	call rax
	test eax, eax
	je .L41b24
	mov rdi, rbx
	lea rsi, [rip + aDll]
	.byte 0x67,0xe8,0x03,0xbf,0x01,0x00
	test eax, eax
	sete al
	jmp .L41b26
.L41b24:
	mov al, 1
.L41b26:
	lea rbx, [rbp - 1248]
	jmp .L41ac2
.L41b2f:
	mov rdi, qword ptr [rbp - 56]
	mov r13, qword ptr [rip + free_ptr]
	call r13
	lea r12, [rbp - 1968]
	mov esi, 600
	lea rdx, [rip + aSS_0]
	mov rcx, rbx
	lea r8, [rip + aScripts_0]
	xor eax, eax
	mov dword ptr [rbp - 440], 0
	mov rdi, r12
	call qword ptr [rip + snprintf_ptr]
	mov rdi, r12
	lea rsi, [rbp - 440]
	call folder_names
	mov r12d, dword ptr [rbp - 440]
	mov qword ptr [rbp - 56], rax
	test r12d, r12d
	jle .L41bed
	xor ebx, ebx
	jmp .L41bd2
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L41ba0:
	lea rdi, [r13 + rax - 5]
	lea rsi, [rip + aLuau]
	.byte 0x67,0xe8,0x6e,0xbe,0x01,0x00
	test eax, eax
	sete al
.L41bb7:
	mov rdi, r13
	mov r13, qword ptr [rip + free_ptr]
	movzx eax, al
	or r15d, eax
	call r13
	inc rbx
	cmp r12, rbx
	je .L41bed
.L41bd2:
	mov rax, qword ptr [rbp - 56]
	mov r13, qword ptr [rax + 8*rbx]
	mov rdi, r13
	call qword ptr [rip + strlen_ptr]
	cmp rax, 5
	jae .L41ba0
	xor eax, eax
	jmp .L41bb7
.L41bed:
	mov rdi, qword ptr [rbp - 56]
	call r13
	test r15d, r15d
	je .L41f70
	mov r15, qword ptr [rbp - 72]
	mov r13, qword ptr [rbp - 80]
	mov r12d, dword ptr [rbp - 44]
	jmp .L41717
.L41c0e:
	mov rcx, qword ptr [rbp - 64]
	xor ebx, ebx
	mov r12d, dword ptr [rbp - 44]
	mov esi, 0
	mov edx, 0
	mov eax, 0
	mov edi, 0
	cmp dword ptr [rcx + 88], 0
	jne .L418bc
.L41c36:
	mov r14, qword ptr [r15 + 8*r13]
	mov edi, eax
.L41c3c:
	mov r15d, edi
	mov dword ptr [rbp - 124], edx
	mov dword ptr [rbp - 44], r12d
	mov dword ptr [rbp - 112], edi
	mov dword ptr [rbp - 56], ebx
	mov dword ptr [rbp - 120], esi
	or r15b, bl
	or r15b, sil
	mov eax, r15d
	or al, byte ptr [rbp - 84]
	jne .L41c78
	mov rax, qword ptr [rbp - 72]
	lea rsi, [rip + aLib]
	mov rdi, qword ptr [rax + 8*r13]
	.byte 0x67,0xe8,0xae,0xbd,0x01,0x00
	test eax, eax
	setne r15b
.L41c78:
	lea rdi, [rbp - 736]
	mov rsi, r14
	call mod_name
	movsxd r12, dword ptr [rip + int_6a0748]
	test r12, r12
	jle .L41ce3
	mov rbx, r13
	mov r13d, r12d
	lea r14, [rip + g_mods]
	mov qword ptr [rbp - 80], r13
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L41cb0:
	mov rdi, r14
	lea rsi, [rbp - 736]
	call cfg_same
	test eax, eax
	jne .L41e6b
	add r14, 664
	dec r13
	jne .L41cb0
	cmp dword ptr [rbp - 80], 255
	mov r13, rbx
	jg .L41e70
.L41ce3:
	lea eax, [r12 + 1]
	imul r12, r12, 664
	lea rbx, [rip + g_mods]
	mov edx, 664
	xor esi, esi
	mov dword ptr [rip + int_6a0748], eax
	lea r14, [rbx + r12]
	mov rdi, r14
	call qword ptr [rip + memset_ptr]
	mov rdi, r14
	lea rsi, [rbp - 736]
	call qword ptr [rip + strcpy_ptr]
	lea rdi, [r12 + rbx + 96]
	mov esi, 256
	lea rdx, [rip + aS_1]
	lea rcx, [rbp - 1248]
	xor eax, eax
	call qword ptr [rip + snprintf_ptr]
	lea rdi, [rip + buf]
	xor esi, esi
	lea rdx, [rbp - 1968]
	call cfg_line
	test eax, eax
	je .L41ec8
	mov qword ptr [rbp - 144], r12
	mov qword ptr [rbp - 80], r13
	xor r12d, r12d
	lea r13, [rbp - 1952]
	jmp .L41d9a
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L41d80:
	mov rsi, qword ptr [rbp - 1960]
	lea rdi, [rip + buf]
	mov rdx, rbx
	call cfg_line
	test eax, eax
	je .L41dd1
.L41d9a:
	mov rdi, r13
	lea rsi, [rbp - 736]
	call cfg_same
	lea rbx, [rbp - 1968]
	test eax, eax
	je .L41d80
	mov edx, 296
	lea rdi, [rbp - 440]
	mov rsi, rbx
	call qword ptr [rip + memcpy_ptr]
	mov r12d, 1
	jmp .L41d80
.L41dd1:
	test r12d, r12d
	je .L41ec4
	lea rdi, [rbp - 328]
	call switch_from
	mov r13, qword ptr [rbp - 80]
	mov r12d, dword ptr [rbp - 44]
	mov ebx, dword ptr [rbp - 56]
	lea ecx, [rax - 1]
	cmp ecx, 1
	ja .L41ecf
	xor ecx, ecx
	cmp eax, 1
	mov esi, 200
	lea rdx, [rip + aS_1]
	setne cl
	lea eax, [rcx + 2*rcx + 1]
	mov rcx, qword ptr [rbp - 144]
	mov dword ptr [r14 + 648], eax
	lea rax, [rip + g_mods]
	mov dword ptr [rcx + rax + 656], 1
	lea rdi, [rcx + rax + 352]
	lea rcx, [rip + aItClosedTheGam]
	lea rax, [rip + aSwitchedOffInS]
	cmove rcx, rax
	cmp byte ptr [rbp - 304], 0
	lea rax, [rbp - 304]
	cmovne rcx, rax
	xor eax, eax
	call qword ptr [rip + snprintf_ptr]
	jmp .L41ecf
.L41e6b:
	mov r13, rbx
	jmp .L41ec8
.L41e70:
	mov rax, qword ptr [rbp - 64]
	mov r12d, dword ptr [rbp - 44]
	mov ebx, dword ptr [rbp - 56]
	mov edi, dword ptr [rbp - 112]
	mov qword ptr [rax + 96], 0
	cmp dword ptr [rax + 88], 0
	jne .L418c4
	mov rbx, qword ptr [rbp - 64]
	mov eax, dword ptr [rbx + 64]
	lea ecx, [rax + 1]
	mov dword ptr [rbx + 64], ecx
	test eax, eax
	jne .L41ebc
	mov rax, qword ptr [rbp - 72]
	lea rdi, [rip + aModsOnlyTheFir]
	mov esi, 256
	mov rdx, qword ptr [rax + 8*r13]
	xor eax, eax
	call say
.L41ebc:
	inc dword ptr [rbx + 60]
	jmp .L41427
.L41ec4:
	mov r13, qword ptr [rbp - 80]
.L41ec8:
	mov r12d, dword ptr [rbp - 44]
	mov ebx, dword ptr [rbp - 56]
.L41ecf:
	cmp dword ptr [rbp - 124], 0
	je .L41ef4
	lea rdi, [r14 + 96]
	mov esi, 256
	lea rdx, [rip + aS_1]
	lea rcx, [rbp - 1248]
	xor eax, eax
	call qword ptr [rip + snprintf_ptr]
.L41ef4:
	movzx eax, r15b
	or dword ptr [r14 + 656], eax
	cmp byte ptr [rbp - 120], 0
	mov rax, qword ptr [rbp - 64]
	mov qword ptr [rax + 96], r14
	je .L41f47
	mov rax, qword ptr [rbp - 72]
	mov r15, qword ptr [rax + 8*r13]
	mov rdi, r15
	call is_pc_only
	test eax, eax
	je .L41f47
	mov rdi, r14
	mov esi, 1
	lea rdx, [rip + aNotNeededGoodl]
	mov rcx, r15
	xor eax, eax
	call mod_set
	mov rax, qword ptr [rbp - 64]
	mov r14, qword ptr [rax + 96]
	test r14, r14
	je .L41f68
.L41f47:
	mov eax, dword ptr [r14 + 648]
	mov edi, dword ptr [rbp - 112]
	cmp eax, 1
	je .L41427
	cmp eax, 4
	je .L41427
	jmp .L418c4
.L41f68:
	mov edi, dword ptr [rbp - 112]
	jmp .L418c4
.L41f70:
	lea rbx, [rbp - 1248]
	mov rdi, rbx
	call has_lua_mods
	mov r15, qword ptr [rbp - 72]
	mov r13, qword ptr [rbp - 80]
	mov r12d, dword ptr [rbp - 44]
	test eax, eax
	je .L41fa8
	mov rsi, qword ptr [r15 + 8*r13]
	mov rdi, rbx
	mov rdx, r15
	mov ecx, r14d
	call has_program
	test eax, eax
	sete al
	jmp .L41faa
.L41fa8:
	xor eax, eax
.L41faa:
	xor edx, edx
	jmp .L417eb
.L41fb1:
	mov rax, qword ptr [rbp - 64]
	mov r12, qword ptr [rip + free_ptr]
	mov qword ptr [rax + 96], 0
	test r14d, r14d
	jle .L41fed
	mov ebx, r14d
	xor r14d, r14d
	nop
.L41fd0:
	mov rdi, qword ptr [r15 + 8*r14]
	call r12
	inc r14
	cmp rbx, r14
	jne .L41fd0
	jmp .L41fed
.L41fe1:
	mov rax, qword ptr [rbp - 64]
	mov qword ptr [rax + 96], 0
.L41fed:
	mov rdi, r15
	call qword ptr [rip + free_ptr]
	add rsp, 1928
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
	.size mods_add_in, . - mods_add_in
.endif

.ifndef FROM_C_is_useless
	.section .text.is_useless,"ax",@progbits
	.globl is_useless
	.type is_useless,@function
is_useless:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov r14, rdi
	call qword ptr [rip + strlen_ptr]
	lea r15, [r14 + rax]
	cmp rax, 4
	jae .L4219d
	cmp rax, 3
	jne .L42180
	add r15, -3
	lea rsi, [rip + a7z]
	mov rdi, r15
	.byte 0x67,0xe8,0xc5,0xb8,0x01,0x00
	mov ebx, 1
	test eax, eax
	je .L422dc
	lea rsi, [rip + aMd]
.L4216f:
	mov rdi, r15
	.byte 0x67,0xe8,0xa8,0xb8,0x01,0x00
	test eax, eax
	je .L422dc
.L42180:
	lea rsi, [rip + aO6tailPart]
	mov rdi, r14
	call qword ptr [rip + strstr_ptr]
	xor ebx, ebx
	test rax, rax
	setne bl
	jmp .L422dc
.L4219d:
	lea r12, [r15 - 4]
	lea rsi, [rip + aExe]
	mov qword ptr [rbp - 48], rax
	mov rdi, r12
	.byte 0x67,0xe8,0x6b,0xb8,0x01,0x00
	mov ebx, 1
	test eax, eax
	je .L422dc
	lea rsi, [rip + aZip]
	mov rdi, r12
	.byte 0x67,0xe8,0x4e,0xb8,0x01,0x00
	test eax, eax
	je .L422dc
	lea rsi, [rip + aRar]
	mov rdi, r12
	.byte 0x67,0xe8,0x36,0xb8,0x01,0x00
	test eax, eax
	je .L422dc
	lea r13, [r15 - 3]
	lea rsi, [rip + a7z]
	mov rdi, r13
	.byte 0x67,0xe8,0x1a,0xb8,0x01,0x00
	test eax, eax
	je .L422dc
	lea rsi, [rip + aPdb]
	mov rdi, r12
	.byte 0x67,0xe8,0x02,0xb8,0x01,0x00
	test eax, eax
	je .L422dc
	lea rsi, [rip + aLib_0]
	mov rdi, r12
	.byte 0x67,0xe8,0xea,0xb7,0x01,0x00
	test eax, eax
	je .L422dc
	lea rsi, [rip + aLog]
	mov rdi, r12
	.byte 0x67,0xe8,0xd2,0xb7,0x01,0x00
	test eax, eax
	je .L422dc
	lea rsi, [rip + aMd]
	mov rdi, r13
	.byte 0x67,0xe8,0xba,0xb7,0x01,0x00
	test eax, eax
	je .L422dc
	mov rax, qword ptr [rbp - 48]
	cmp rax, 10
	jae .L42280
	cmp rax, 7
	jb .L42180
	jmp .L42295
.L42280:
	lea rdi, [r15 - 10]
	lea rsi, [rip + aReadmeTxt]
	.byte 0x67,0xe8,0x8f,0xb7,0x01,0x00
	test eax, eax
	je .L422dc
.L42295:
	lea r12, [r15 - 7]
	lea rsi, [rip + aO6tail]
	mov rdi, r12
	.byte 0x67,0xe8,0x77,0xb7,0x01,0x00
	test eax, eax
	je .L422dc
	lea rsi, [rip + aO6meta]
	mov rdi, r12
	.byte 0x67,0xe8,0x63,0xb7,0x01,0x00
	test eax, eax
	je .L422dc
	cmp qword ptr [rbp - 48], 16
	jb .L42180
	add r15, -16
	lea rsi, [rip + aOpensixLiteTxt]
	jmp .L4216f
.L422dc:
	mov eax, ebx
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
	.size is_useless, . - is_useless
.endif

.ifndef FROM_C_has_program
	.section .text.has_program,"ax",@progbits
	.globl has_program
	.type has_program,@function
has_program:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 72
	mov qword ptr [rbp - 80], rdi
	mov rdi, rsi
	mov ebx, ecx
	mov r12, rdx
	mov qword ptr [rbp - 96], rsi
	call qword ptr [rip + strlen_ptr]
	mov dword ptr [rbp - 44], 0
	test ebx, ebx
	jle .L423e6
	mov qword ptr [rbp - 88], rax
	add rax, 4
	xor r15d, r15d
	mov qword ptr [rbp - 64], r12
	mov qword ptr [rbp - 72], rax
	mov eax, ebx
	xor ebx, ebx
	mov qword ptr [rbp - 56], rax
	jmp .L42364
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L42350:
	xor ecx, ecx
.L42352:
	movzx eax, cl
	inc r15
	or ebx, eax
	cmp qword ptr [rbp - 56], r15
	je .L423e8
.L42364:
	mov r14, qword ptr [r12 + 8*r15]
	mov rdi, r14
	call qword ptr [rip + strlen_ptr]
	cmp rax, 4
	jb .L42350
	lea r12, [rip + strcasecmp]
	lea rdi, [r14 + rax - 4]
	lea rsi, [rip + aAsi]
	mov r13, rax
	mov qword ptr [rbp - 104], rdi
	call r12
	test eax, eax
	je .L423b8
	mov rdi, qword ptr [rbp - 104]
	lea rsi, [rip + aDll]
	call r12
	xor ecx, ecx
	test eax, eax
	jne .L423dd
	mov r12, qword ptr [rbp - 64]
	cmp r13, qword ptr [rbp - 72]
	je .L423c2
	jmp .L42352
.L423b8:
	mov r12, qword ptr [rbp - 64]
	cmp r13, qword ptr [rbp - 72]
	jne .L42350
.L423c2:
	mov rsi, qword ptr [rbp - 96]
	mov rdx, qword ptr [rbp - 88]
	mov rdi, r14
	call qword ptr [rip + strncasecmp_ptr]
	test eax, eax
	sete cl
	jmp .L42352
.L423dd:
	mov r12, qword ptr [rbp - 64]
	jmp .L42352
.L423e6:
	xor ebx, ebx
.L423e8:
	mov rdi, qword ptr [rbp - 80]
	lea rsi, [rbp - 44]
	call folder_names
	mov r15d, dword ptr [rbp - 44]
	mov r12, rax
	test r15d, r15d
	jle .L42479
	xor r14d, r14d
	mov qword ptr [rbp - 56], r15
	jmp .L42429
.L4240a:
	mov ecx, 1
.L4240f:
	mov r12, r15
	mov r15, qword ptr [rbp - 56]
.L42416:
	mov rdi, r13
	or ebx, ecx
	call qword ptr [rip + free_ptr]
	inc r14
	cmp r15, r14
	je .L42479
.L42429:
	mov r13, qword ptr [r12 + 8*r14]
	mov rdi, r13
	call qword ptr [rip + strlen_ptr]
	mov ecx, 0
	cmp rax, 4
	jb .L42416
	mov r15, r12
	lea r12, [r13 + rax - 4]
	lea rax, [rip + strcasecmp]
	lea rsi, [rip + aAsi]
	mov rdi, r12
	call rax
	test eax, eax
	je .L4240a
	mov rdi, r12
	lea rsi, [rip + aDll]
	.byte 0x67,0xe8,0xb0,0xb5,0x01,0x00
	xor ecx, ecx
	test eax, eax
	sete cl
	jmp .L4240f
.L42479:
	mov rdi, r12
	call qword ptr [rip + free_ptr]
	mov eax, ebx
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
	int3
	int3
	int3
	int3
	.size has_program, . - has_program
.endif

.ifndef FROM_C_has_lua_mods
	.section .text.has_lua_mods,"ax",@progbits
	.globl has_lua_mods
	.type has_lua_mods,@function
has_lua_mods:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 2264
	lea r14, [rbp - 784]
	mov rcx, rdi
	lea rdx, [rip + aSScripts]
	mov esi, 600
	xor eax, eax
	mov dword ptr [rbp - 44], 0
	xor ebx, ebx
	mov rdi, r14
	call qword ptr [rip + snprintf_ptr]
	lea rsi, [rbp - 44]
	mov rdi, r14
	call folder_names
	mov r12, rax
	mov eax, dword ptr [rbp - 44]
	test eax, eax
	jle .L425aa
	xor r15d, r15d
	xor ebx, ebx
	mov qword ptr [rbp - 56], rax
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L42510:
	mov r8, qword ptr [r12 + 8*r15]
	mov r13, qword ptr [rip + snprintf_ptr]
	lea r14, [rbp - 2304]
	mov esi, 900
	lea rdx, [rip + aSS_0]
	lea rcx, [rbp - 784]
	xor eax, eax
	mov rdi, r14
	call r13
	mov r8, r13
	lea r13, [rbp - 1392]
	mov esi, 600
	lea rdx, [rip + aSMainLua]
	mov rcx, r14
	xor eax, eax
	mov rdi, r13
	call r8
	mov rdi, r13
	lea rsi, [rbp - 176]
	call qword ptr [rip + stat_ptr]
	movzx ecx, word ptr [rbp - 168]
	test eax, eax
	mov rdi, qword ptr [r12 + 8*r15]
	sete al
	and ecx, 61440
	cmp ecx, 32768
	sete cl
	and cl, al
	movzx eax, cl
	or ebx, eax
	call qword ptr [rip + free_ptr]
	mov rax, qword ptr [rbp - 56]
	inc r15
	cmp rax, r15
	jne .L42510
.L425aa:
	mov rdi, r12
	call qword ptr [rip + free_ptr]
	mov eax, ebx
	add rsp, 2264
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
	.size has_lua_mods, . - has_lua_mods
.endif

.ifndef FROM_C_is_pc_only
	.section .text.is_pc_only,"ax",@progbits
	.globl is_pc_only
	.type is_pc_only,@function
is_pc_only:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	lea rsi, [rip + aVicehookDll_0]
	mov r14, rdi
	.byte 0x67,0xe8,0x39,0xb4,0x01,0x00
	mov ebx, 1
	test eax, eax
	je .L426e3
	lea rsi, [rip + aViseCoreDll]
	mov rdi, r14
	.byte 0x67,0xe8,0x1c,0xb4,0x01,0x00
	test eax, eax
	je .L426e3
	lea rsi, [rip + aXinput14Dll]
	mov rdi, r14
	.byte 0x67,0xe8,0x04,0xb4,0x01,0x00
	test eax, eax
	je .L426e3
	lea rsi, [rip + aXinput13Dll]
	mov rdi, r14
	.byte 0x67,0xe8,0xec,0xb3,0x01,0x00
	test eax, eax
	je .L426e3
	lea rsi, [rip + aXinput910Dll]
	mov rdi, r14
	.byte 0x67,0xe8,0xd4,0xb3,0x01,0x00
	test eax, eax
	je .L426e3
	lea rsi, [rip + aDinput8Dll]
	mov rdi, r14
	.byte 0x67,0xe8,0xbc,0xb3,0x01,0x00
	test eax, eax
	je .L426e3
	lea rsi, [rip + aDxgiDll]
	mov rdi, r14
	.byte 0x67,0xe8,0xa8,0xb3,0x01,0x00
	test eax, eax
	je .L426e3
	lea rsi, [rip + aD3d11Dll]
	mov rdi, r14
	.byte 0x67,0xe8,0x94,0xb3,0x01,0x00
	test eax, eax
	je .L426e3
	lea rsi, [rip + aD3d12Dll]
	mov rdi, r14
	.byte 0x67,0xe8,0x80,0xb3,0x01,0x00
	test eax, eax
	je .L426e3
	lea rsi, [rip + aVersionDll]
	mov rdi, r14
	.byte 0x67,0xe8,0x6c,0xb3,0x01,0x00
	test eax, eax
	je .L426e3
	lea rsi, [rip + aWinmmDll]
	mov rdi, r14
	.byte 0x67,0xe8,0x58,0xb3,0x01,0x00
	test eax, eax
	je .L426e3
	lea rsi, [rip + aDsoundDll]
	mov rdi, r14
	.byte 0x67,0xe8,0x44,0xb3,0x01,0x00
	xor ebx, ebx
	test eax, eax
	sete bl
.L426e3:
	mov eax, ebx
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
	.size is_pc_only, . - is_pc_only
.endif

.ifndef FROM_C_mod_set
	.section .text.mod_set,"ax",@progbits
	.globl mod_set
	.type mod_set,@function
mod_set:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 208
	mov ebx, esi
	mov r14, rdi
	mov qword ptr [rbp - 200], rcx
	mov qword ptr [rbp - 192], r8
	mov qword ptr [rbp - 184], r9
	test al, al
	je .L4274d
	vmovaps xmmword ptr [rbp - 176], xmm0
	vmovaps xmmword ptr [rbp - 160], xmm1
	vmovaps xmmword ptr [rbp - 144], xmm2
	vmovaps xmmword ptr [rbp - 128], xmm3
	vmovaps xmmword ptr [rbp - 112], xmm4
	vmovaps xmmword ptr [rbp - 96], xmm5
	vmovaps xmmword ptr [rbp - 80], xmm6
	vmovaps xmmword ptr [rbp - 64], xmm7
.L4274d:
	lea rax, [rbp - 224]
	lea rcx, [rbp + 16]
	add rdi, 352
	mov esi, 200
	mov qword ptr [rbp - 32], rax
	mov qword ptr [rbp - 40], rcx
	movabs rax, 206158430232
	lea rcx, [rbp - 48]
	mov qword ptr [rbp - 48], rax
	call qword ptr [rip + vsnprintf_ptr]
	movzx ecx, byte ptr [r14 + 352]
	test cl, cl
	je .L427b5
	lea rax, [r14 + 353]
	jmp .L427aa
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L427a0:
	movzx ecx, byte ptr [rax]
	inc rax
	test cl, cl
	je .L427b5
.L427aa:
	cmp cl, 31
	ja .L427a0
	mov byte ptr [rax - 1], 32
	jmp .L427a0
.L427b5:
	mov dword ptr [r14 + 648], ebx
	add rsp, 208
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
	.size mod_set, . - mod_set
.endif

.ifndef FROM_C_mods_note
	.section .text.mods_note,"ax",@progbits
	.globl mods_note
	.type mods_note,@function
mods_note:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov eax, dword ptr [rdi + 8]
	mov r14, qword ptr [rdi]
	mov r12, rcx
	mov r13, rsi
	mov rbx, rdi
	mov qword ptr [rbp - 56], rdx
	cmp eax, dword ptr [rdi + 12]
	jne .L42830
	cdqe
	mov rdi, r14
	lea r15, [rax + rax + 256]
	imul rsi, r15, 88
	call qword ptr [rip + realloc_ptr]
	test rax, rax
	je .L4291e
	mov qword ptr [rbx], rax
	mov dword ptr [rbx + 12], r15d
	mov r14, rax
	mov qword ptr [rbp - 64], r13
	mov qword ptr [rbp - 48], r12
	mov eax, dword ptr [rbx + 8]
	jmp .L42838
.L42830:
	mov qword ptr [rbp - 64], r13
	mov qword ptr [rbp - 48], r12
.L42838:
	mov r15, qword ptr [rip + strdup_ptr]
	mov rdi, qword ptr [rbp - 56]
	movsxd r13, eax
	imul r12, r13, 88
	call r15
	mov rdi, qword ptr [rbp - 64]
	mov rcx, r15
	mov r15, rax
	call rcx
	mov rcx, qword ptr [rbp - 48]
	mov qword ptr [rbp - 48], r15
	mov r8d, dword ptr [rbx + 88]
	mov rsi, qword ptr [rbx + 96]
	movabs rdx, 116444736000000000
	vxorps xmm0, xmm0, xmm0
	mov rdi, qword ptr [rcx + 72]
	imul rcx, qword ptr [rcx + 40], 10000000
	mov qword ptr [r14 + r12], r15
	mov qword ptr [r14 + r12 + 8], rax
	mov r15, rax
	mov qword ptr [r14 + r12 + 16], rdi
	mov rdi, qword ptr [rbp - 56]
	add rdx, rcx
	mov qword ptr [r14 + r12 + 24], rdx
	mov dword ptr [r14 + r12 + 32], r13d
	vmovups ymmword ptr [r14 + r12 + 36], ymm0
	mov qword ptr [r14 + r12 + 68], 0
	mov dword ptr [r14 + r12 + 76], r8d
	mov qword ptr [r14 + r12 + 80], rsi
	vzeroupper
	call qword ptr [rip + strlen_ptr]
	cmp rax, 95
	ja .L428df
	cmp qword ptr [rbp - 48], 0
	je .L428df
	test r15, r15
	je .L428df
	inc dword ptr [rbx + 8]
	jmp .L42921
.L428df:
	mov rdi, qword ptr [rbx + 96]
	mov rdx, qword ptr [rbp - 56]
	lea rsi, [rip + aSIsLeftOutItsN]
	xor eax, eax
	add r14, r12
	call say_for
	inc dword ptr [rbx + 60]
	mov rbx, qword ptr [rip + free_ptr]
	mov rdi, qword ptr [r14]
	call rbx
	mov rdi, qword ptr [r14 + 8]
	mov rax, rbx
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	jmp rax
.L4291e:
	inc dword ptr [rbx + 60]
.L42921:
	add rsp, 24
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size mods_note, . - mods_note
.endif

.ifndef FROM_C_mods_walk
	.section .text.mods_walk,"ax",@progbits
	.globl mods_walk
	.type mods_walk,@function
mods_walk:
.L42930:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 1624
	mov rax, rsi
	mov qword ptr [rbp - 48], rdi
	lea rsi, [rbp - 52]
	mov r14d, ecx
	mov qword ptr [rbp - 64], rdx
	mov dword ptr [rbp - 52], 0
	mov rdi, rax
	mov qword ptr [rbp - 112], rax
	call folder_names
	mov ebx, dword ptr [rbp - 52]
	mov r12, rax
	test ebx, ebx
	jle .L42daf
	lea eax, [r14 + 1]
	mov qword ptr [rbp - 96], r14
	lea r14, [rip + strcasecmp]
	xor r13d, r13d
	mov qword ptr [rbp - 80], r12
	mov qword ptr [rbp - 72], rbx
	mov dword ptr [rbp - 84], eax
	jmp .L429ba
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L429a0:
	mov rax, qword ptr [rbp - 48]
	mov r14, rbx
	mov rbx, qword ptr [rbp - 72]
	inc dword ptr [rax + 60]
.L429ae:
	inc r13
	cmp rbx, r13
	je .L42d8b
.L429ba:
	mov r15, qword ptr [rbp - 80]
	mov rcx, qword ptr [rbp - 112]
	mov r12, qword ptr [rip + snprintf_ptr]
	mov esi, 512
	lea rdi, [rbp - 1056]
	lea rdx, [rip + aSS_0]
	xor eax, eax
	mov rbx, r14
	mov r8, qword ptr [r15 + 8*r13]
	call r12
	mov r8, qword ptr [r15 + 8*r13]
	mov rcx, qword ptr [rbp - 64]
	mov r14d, eax
	mov esi, 192
	lea rdi, [rbp - 304]
	lea rdx, [rip + aSS]
	xor eax, eax
	call r12
	cmp r14d, 511
	jg .L429a0
	cmp eax, 191
	jg .L429a0
	lea rdi, [rbp - 1056]
	lea rsi, [rbp - 424]
	call qword ptr [rip + stat_ptr]
	test eax, eax
	jne .L429a0
	movzx eax, word ptr [rbp - 416]
	and eax, 61440
	cmp eax, 16384
	jne .L42b1f
	mov rdi, qword ptr [rbp - 64]
	lea rsi, [rip + aScripts]
	mov r14, rbx
	call rbx
	mov rbx, qword ptr [rbp - 72]
	lea rcx, [rip + data_d2228]
	test eax, eax
	jne .L42ad4
	lea r15, [rbp - 1664]
	mov esi, 600
	lea rdx, [rip + aSMainLua]
	lea rcx, [rbp - 1056]
	xor eax, eax
	mov rdi, r15
	call qword ptr [rip + snprintf_ptr]
	mov rdi, r15
	lea rsi, [rbp - 544]
	call qword ptr [rip + stat_ptr]
	movzx ecx, word ptr [rbp - 536]
	test eax, eax
	sete al
	and ecx, 61440
	cmp ecx, 32768
	sete cl
	and cl, al
	lea rax, [rip + aMods]
	test cl, 1
	lea rcx, [rip + data_d2228]
	cmovne rcx, rax
.L42ad4:
	mov esi, 193
	lea rdi, [rbp - 1664]
	lea rdx, [rip + aSS_1]
	lea r8, [rbp - 304]
	xor eax, eax
	call qword ptr [rip + snprintf_ptr]
	cmp dword ptr [rbp - 96], 7
	jg .L429ae
	mov rdi, qword ptr [rbp - 48]
	mov ecx, dword ptr [rbp - 84]
	lea rsi, [rbp - 1056]
	lea rdx, [rbp - 1664]
	call .L42930
	jmp .L429ae
.L42b1f:
	lea rdi, [rbp - 304]
	call qword ptr [rip + strlen_ptr]
	mov r14, rax
	lea r12, [rbp + rax - 304]
	cmp rax, 7
	jae .L42b6b
.L42b3d:
	lea rdi, [rbp - 304]
	lea rsi, [rip + aO6tailPart]
	call qword ptr [rip + strstr_ptr]
	mov r15d, 1
	test rax, rax
	jne .L42bc2
	cmp r14, 4
	jae .L42d17
.L42b66:
	xor r15d, r15d
	jmp .L42bc2
.L42b6b:
	lea rdi, [r12 - 7]
	lea rsi, [rip + aO6tail]
	mov qword ptr [rbp - 104], r12
	mov r12, rbx
	mov r15, rdi
	call rbx
	test eax, eax
	je .L42bbc
	mov rdi, r15
	lea rsi, [rip + aO6meta]
	call r12
	test eax, eax
	je .L42bbc
	mov r12, qword ptr [rbp - 104]
	mov r15d, 1
	cmp r14, 16
	jb .L42b3d
	lea rdi, [r12 - 16]
	lea rsi, [rip + aOpensixLiteTxt]
	call rbx
	test eax, eax
	jne .L42b3d
	jmp .L42bc2
.L42bbc:
	mov r15d, 1
.L42bc2:
	mov rax, qword ptr [rbp - 48]
	add dword ptr [rax + 104], r15d
	cmp dword ptr [rbp - 96], 1
	jne .L42c58
	mov rax, qword ptr [rbp - 48]
	mov r14, qword ptr [rax + 96]
	test r14, r14
	je .L42c58
	mov rdi, qword ptr [rbp - 64]
	mov edx, 5
	lea rsi, [rip + aMods]
	call qword ptr [rip + strncmp_ptr]
	test eax, eax
	jne .L42c58
	mov rax, qword ptr [rbp - 80]
	mov r15, qword ptr [rax + 8*r13]
	mov rdi, r15
	call qword ptr [rip + strlen_ptr]
	cmp rax, 4
	jb .L42c58
	lea r12, [r15 + rax - 4]
	lea rsi, [rip + aAsi]
	mov rdi, r12
	call rbx
	test eax, eax
	je .L42c37
	mov rdi, r12
	lea rsi, [rip + aDll]
	call rbx
	test eax, eax
	jne .L42c58
.L42c37:
	add r14, 552
	mov esi, 96
	lea rdx, [rip + aS_1]
	mov rcx, r15
	xor eax, eax
	mov rdi, r14
	call qword ptr [rip + snprintf_ptr]
.L42c58:
	mov rdi, qword ptr [rbp - 64]
	mov edx, 12
	lea rsi, [rip + aScriptsLib]
	call qword ptr [rip + strncasecmp_ptr]
	lea r14, [rip + data_d2228]
	mov rcx, r14
	test eax, eax
	jne .L42cb8
	lea rdi, [rbp - 304]
	call qword ptr [rip + strlen_ptr]
	mov rcx, r14
	cmp rax, 4
	jb .L42cb8
	lea rcx, [rbp - 308]
	lea rsi, [rip + aLua]
	add rax, rcx
	mov rdi, rax
	call rbx
	test eax, eax
	mov rcx, r14
	lea rdx, [rip + aMods]
	cmove rcx, rdx
.L42cb8:
	lea r14, [rbp - 304]
	mov esi, 193
	lea rdi, [rbp - 1664]
	lea rdx, [rip + aSS]
	xor eax, eax
	mov r8, r14
	call qword ptr [rip + snprintf_ptr]
	mov rdi, r14
	call is_useless
	mov r14, rbx
	mov rbx, qword ptr [rbp - 72]
	test eax, eax
	jne .L429ae
	mov rdi, qword ptr [rbp - 48]
	lea rsi, [rbp - 1056]
	lea rdx, [rbp - 1664]
	lea rcx, [rbp - 424]
	call mods_note
	jmp .L429ae
.L42d17:
	add r12, -4
	lea rsi, [rip + aPft]
	mov r14, rbx
	mov rdi, r12
	call rbx
	test eax, eax
	je .L42bc2
	mov rdi, r12
	lea rsi, [rip + aZft]
	call r14
	test eax, eax
	je .L42bc2
	mov rdi, r12
	lea rsi, [rip + aZdr]
	call r14
	test eax, eax
	je .L42bc2
	mov rdi, r12
	lea rsi, [rip + aZdd]
	call r14
	test eax, eax
	je .L42bc2
	mov rdi, r12
	lea rsi, [rip + aZtd]
	call r14
	test eax, eax
	jne .L42b66
	jmp .L42bc2
.L42d8b:
	mov r12, qword ptr [rbp - 80]
	test ebx, ebx
	jle .L42daf
	mov r15, qword ptr [rip + free_ptr]
	xor r14d, r14d
	nop dword ptr [rax]
.L42da0:
	mov rdi, qword ptr [r12 + 8*r14]
	call r15
	inc r14
	cmp rbx, r14
	jne .L42da0
.L42daf:
	mov rdi, r12
	call qword ptr [rip + free_ptr]
	add rsp, 1624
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
	.size mods_walk, . - mods_walk
.endif

.ifndef FROM_C_need_machine
	.section .text.need_machine,"ax",@progbits
	.globl need_machine
	.type need_machine,@function
need_machine:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov r15, qword ptr [rip + strncasecmp_ptr]
	lea rsi, [rip + aMods]
	mov edx, 5
	mov r14, rdi
	call r15
	xor ecx, ecx
	test eax, eax
	lea rsi, [rip + aScripts]
	mov edx, 8
	sete cl
	lea r12, [rcx + 4*rcx]
	lea rbx, [r14 + r12]
	mov rdi, rbx
	call r15
	mov r15d, eax
	lea r14, [r14 + r12 + 8]
	test eax, eax
	jne .L42e4e
	lea rsi, [rip + aLib_1]
	mov edx, 4
	mov rdi, r14
	call qword ptr [rip + strncasecmp_ptr]
	test eax, eax
	je .L42ece
.L42e4e:
	mov rdi, rbx
	call qword ptr [rip + strlen_ptr]
	cmp rax, 5
	jb .L42e73
	lea rdi, [rbx + rax - 5]
	lea rsi, [rip + aLuau]
	.byte 0x67,0xe8,0xb1,0xab,0x01,0x00
	test eax, eax
	je .L42eae
.L42e73:
	mov eax, 4294967295
	test r15d, r15d
	jne .L42ed7
	mov rdi, r14
	mov esi, 47
	call qword ptr [rip + strchr_ptr]
	mov rdi, rax
	mov eax, 4294967295
	test rdi, rdi
	je .L42ed7
	lea rsi, [rip + aMainLua_0]
	.byte 0x67,0xe8,0x7b,0xab,0x01,0x00
	neg eax
	sbb eax, eax
	or eax, 1
	jmp .L42ed7
.L42eae:
	test r15d, r15d
	je .L42ed5
	lea rsi, [rip + aPackages_0]
	mov edx, 9
	mov rdi, rbx
	call qword ptr [rip + strncasecmp_ptr]
	neg eax
	sbb eax, eax
	jmp .L42ed7
.L42ece:
	mov eax, 4294967295
	jmp .L42ed7
.L42ed5:
	xor eax, eax
.L42ed7:
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	.size need_machine, . - need_machine
.endif

.ifndef FROM_C_is_mod_file
	.section .text.is_mod_file,"ax",@progbits
	.globl is_mod_file
	.type is_mod_file,@function
is_mod_file:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	lea rsi, [rip + aMods]
	mov edx, 5
	mov rbx, rdi
	call qword ptr [rip + strncasecmp_ptr]
	test eax, eax
	je .L42f76
	lea rsi, [rip + aPlugins_0]
	mov edx, 8
	mov rdi, rbx
	call qword ptr [rip + strncasecmp_ptr]
	test eax, eax
	je .L42f7c
	lea rsi, [rip + aPackages_0]
	mov edx, 9
	mov rdi, rbx
	call qword ptr [rip + strncasecmp_ptr]
	xor r14d, r14d
	test eax, eax
	jne .L42fdf
	add rbx, 9
	mov esi, 47
	mov rdi, rbx
	call qword ptr [rip + strchr_ptr]
	test rax, rax
	je .L42fdf
	lea rsi, [rip + aPlugins_1]
	mov edx, 9
	mov rdi, rax
	mov rbx, rax
	call qword ptr [rip + strncasecmp_ptr]
	test eax, eax
	jne .L42fdf
	add rbx, 9
	jmp .L42f80
.L42f76:
	add rbx, 5
	jmp .L42f80
.L42f7c:
	add rbx, 8
.L42f80:
	mov rdi, rbx
	mov esi, 47
	call qword ptr [rip + strchr_ptr]
	xor r14d, r14d
	test rax, rax
	jne .L42fdf
	mov rdi, rbx
	call qword ptr [rip + strlen_ptr]
	cmp rax, 4
	jb .L42fdf
	lea rbx, [rbx + rax - 4]
	lea rsi, [rip + aAsi]
	mov rdi, rbx
	.byte 0x67,0xe8,0x66,0xaa,0x01,0x00
	test eax, eax
	je .L42fd9
	lea rsi, [rip + aDll]
	mov rdi, rbx
	.byte 0x67,0xe8,0x52,0xaa,0x01,0x00
	xor r14d, r14d
	test eax, eax
	sete r14b
	jmp .L42fdf
.L42fd9:
	mov r14d, 1
.L42fdf:
	mov eax, r14d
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
	.size is_mod_file, . - is_mod_file
.endif

.ifndef FROM_C_suspected
	.section .text.suspected,"ax",@progbits
	.globl suspected
	.type suspected,@function
suspected:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 600
	cmp byte ptr [rip + suspected_known], 0
	mov rbx, rdi
	jne .L4329a
	lea rdi, [rip + g_suspects]
	lea rsi, [rip + aDataLeonidaMod_3]
	mov byte ptr [rip + suspected_known], 1
	call cfg_load
.L4329a:
	lea rdi, [rip + g_suspects]
	lea rdx, [rbp - 336]
	xor esi, esi
	xor r13d, r13d
	call cfg_line
	test eax, eax
	je .L43326
	lea r14, [rbp - 320]
	lea r15, [rip + g_suspects]
	lea r12, [rbp - 336]
	jmp .L432e6
	nop dword ptr [rax]
.L432d0:
	mov rsi, qword ptr [rbp - 328]
	mov rdi, r15
	mov rdx, r12
	call cfg_line
	test eax, eax
	je .L43312
.L432e6:
	mov rdi, r14
	mov rsi, rbx
	call cfg_same
	test eax, eax
	je .L432d0
	mov edx, 296
	lea rdi, [rbp - 632]
	mov rsi, r12
	call qword ptr [rip + memcpy_ptr]
	mov r13d, 1
	jmp .L432d0
.L43312:
	test r13d, r13d
	je .L43326
	lea rdi, [rbp - 520]
	call qword ptr [rip + atoi_ptr]
	jmp .L43328
.L43326:
	xor eax, eax
.L43328:
	add rsp, 600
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
	.size suspected, . - suspected
.endif

.ifndef FROM_C_mod_crashed
	.section .text.mod_crashed,"ax",@progbits
	.globl mod_crashed
	.type mod_crashed,@function
mod_crashed:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 408
	mov rbx, rdi
	vxorps xmm0, xmm0, xmm0
	xor edi, edi
	mov r15, rdx
	mov r14, rsi
	mov qword ptr [rbp - 80], 0
	vmovaps xmmword ptr [rbp - 96], xmm0
	call qword ptr [rip + time_ptr]
	lea r12, [rbp - 288]
	vxorps xmm0, xmm0, xmm0
	lea rdi, [rbp - 64]
	mov qword ptr [rbp - 64], rax
	mov rsi, r12
	vmovups ymmword ptr [rbp - 264], ymm0
	vmovups ymmword ptr [rbp - 288], ymm0
	vzeroupper
	.byte 0x67,0xe8,0xbb,0xa7,0x01,0x00
	lea r13, [rbp - 96]
	lea rdx, [rip + aYMDHM]
	mov esi, 24
	mov rcx, r12
	mov rdi, r13
	call qword ptr [rip + strftime_ptr]
	lea r12, [rbp - 448]
	lea rdx, [rip + aSS_2]
	mov esi, 160
	mov rcx, r13
	mov r8, r15
	xor eax, eax
	mov rdi, r12
	call qword ptr [rip + snprintf_ptr]
	lea rdx, [rip + aS_1]
	mov rdi, rbx
	mov esi, 4
	mov rcx, r12
	xor eax, eax
	call mod_set
	call switches_read
	lea rdi, [rip + buf]
	lea rdx, [rip + aCrashed]
	mov rsi, rbx
	mov rcx, r12
	call cfg_set
	test eax, eax
	je .L43429
	lea r12, [rip + aNoMemory]
	jmp .L43450
.L43429:
	cmp dword ptr [rip + int_6a0760], 0
	je .L43593
.L43436:
	lea r12, [rip + aWhatIsThereCan]
	lea rsi, [rip + aSwitchesCouldN]
	xor edi, edi
	xor eax, eax
	mov rdx, r12
	call say_for
.L43450:
	movsxd rdi, dword ptr [rip + int_6a2778]
	cmp rdi, 32
	je .L43546
	mov qword ptr [rbp - 48], r15
	mov r15, qword ptr [rip + snprintf_ptr]
	mov qword ptr [rbp - 56], r14
	lea r13, [rip + aS_1]
	shl rdi, 8
	lea r14, [rip + data_6a0778]
	mov esi, 96
	mov rcx, rbx
	xor eax, eax
	add rdi, r14
	mov rdx, r13
	call r15
	movsxd rax, dword ptr [rip + int_6a2778]
	mov esi, 160
	mov rdx, r13
	lea ecx, [rax + 1]
	shl rax, 8
	lea rdi, [rax + r14 + 96]
	mov dword ptr [rip + int_6a2778], ecx
	lea rcx, [rbp - 448]
	xor eax, eax
	call r15
	lea rdi, [rip + aDataLeonidaMod_7]
	lea rsi, [rbp - 224]
	call qword ptr [rip + stat_ptr]
	test eax, eax
	je .L434fe
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [rbp - 136], ymm0
	vmovups ymmword ptr [rbp - 160], ymm0
	vmovups ymmword ptr [rbp - 192], ymm0
	vmovups ymmword ptr [rbp - 224], ymm0
.L434fe:
	vmovups ymm0, ymmword ptr [rbp - 224]
	vmovups ymm1, ymmword ptr [rbp - 192]
	vmovups ymm3, ymmword ptr [rbp - 136]
	vmovups ymm2, ymmword ptr [rbp - 160]
	mov r14, qword ptr [rbp - 56]
	mov r15, qword ptr [rbp - 48]
	vmovups ymmword ptr [rip + block_6a27d8], ymm3
	vmovups ymmword ptr [rip + data_6a27c0], ymm2
	vmovups ymmword ptr [rip + data_6a27a0], ymm1
	vmovups ymmword ptr [rip + data_6a2780], ymm0
.L43546:
	lea rsi, [rip + aSSS_0]
	lea r8, [rip + aItStaysOffAsLo]
	mov rdi, rbx
	mov rdx, r14
	mov rcx, r15
	xor eax, eax
	vzeroupper
	call say_for
	lea rdi, [rip + aSSItIsOffOnlyU]
	mov rsi, rbx
	mov rdx, r14
	mov rcx, r12
	mov r8, rbx
	xor eax, eax
	call notice
.L43581:
	add rsp, 408
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L43593:
	mov rsi, qword ptr [rip + buf]
	mov rdx, qword ptr [rip + n]
	lea rdi, [rip + aDataLeonidaMod_7]
	call replace_file
	test eax, eax
	je .L435ed
	cmp dword ptr [rip + int_6a0760], 0
	jne .L43436
	call qword ptr [rip + __error_ptr]
	mov edi, dword ptr [rax]
	call qword ptr [rip + strerror_ptr]
	mov r12, rax
	mov rdx, rax
	lea rsi, [rip + aSwitchesCouldN]
	xor edi, edi
	xor eax, eax
	call say_for
	test r12, r12
	jne .L43450
	jmp .L435f7
.L435ed:
	mov dword ptr [rip + int_6a2778], 0
.L435f7:
	lea rsi, [rip + aSSS_0]
	lea r8, [rip + aItIsSwitchedOf]
	mov rdi, rbx
	mov rdx, r14
	mov rcx, r15
	xor eax, eax
	call say_for
	lea rdi, [rip + aSSAndIsSwitche]
	mov rsi, rbx
	mov rdx, r14
	xor eax, eax
	call notice
	jmp .L43581
	int3
	int3
	.size mod_crashed, . - mod_crashed
.endif

.ifndef FROM_C_mods_take
	.section .text.mods_take,"ax",@progbits
	.globl mods_take
	.type mods_take,@function
mods_take:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov eax, dword ptr [rip + data_6702c8]
	mov dword ptr [rbp - 48], eax
	test eax, eax
	je .L43c96
	mov ecx, dword ptr [rip + g_code_count]
	mov r13d, 47
	xor r12d, r12d
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L43aa0:
	test ecx, ecx
	jle .L43c50
	lea rdx, [r12 + 2*r12]
	lea rax, [rip + g_run]
	mov dword ptr [rbp - 44], ecx
	lea rsi, [rip + data_6b2f31]
	xor edi, edi
	shl rdx, 6
	mov qword ptr [rbp - 56], rdx
	lea r14, [rdx + rax + 432]
	mov edx, ecx
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L43ae0:
	imul r8, rdi, 100
	lea rax, [rip + data_6b2f30]
	xor r9d, r9d
	movzx eax, byte ptr [r8 + rax]
	test al, al
	je .L43b50
	mov r11, rsi
	mov r10, r14
	nop dword ptr [rax]
.L43b00:
	mov r15d, eax
	lea ecx, [rax - 65]
	movzx ebx, al
	or r15b, 32
	cmp al, 92
	cmove ebx, r13d
	cmp cl, 26
	movzx ecx, byte ptr [r10]
	movzx eax, r15b
	cmovae eax, ebx
	mov r15d, ecx
	lea ebx, [rcx - 65]
	or r15b, 32
	cmp cl, 92
	cmove ecx, r13d
	cmp bl, 26
	movzx ebx, r15b
	cmovae ebx, ecx
	cmp al, bl
	jne .L43b60
	movzx eax, byte ptr [r11]
	inc r10
	inc r11
	test al, al
	jne .L43b00
	jmp .L43b64
.L43b50:
	mov r10, r14
	jmp .L43b64
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L43b60:
	movzx r9d, al
.L43b64:
	movzx eax, byte ptr [r10]
	mov r10d, eax
	lea ecx, [rax - 65]
	or r10b, 32
	cmp al, 92
	cmove eax, r13d
	cmp cl, 26
	movzx ecx, r10b
	cmovae ecx, eax
	movzx eax, cl
	cmp r9d, eax
	je .L43bb0
	inc rdi
	add rsi, 100
	cmp rdi, rdx
	jne .L43ae0
.L43b9a:
	mov ecx, dword ptr [rbp - 44]
	jmp .L43c50
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L43bb0:
	mov rdx, qword ptr [rbp - 56]
	lea rax, [rip + data_6b2f30]
	lea rcx, [rip + g_run]
	movsxd rax, dword ptr [r8 + rax + 96]
	mov edx, dword ptr [rdx + rcx + 528]
	cmp edx, 1
	je .L43c67
	mov ecx, dword ptr [rbp - 44]
	cmp edx, 2
	jne .L43c50
	imul rbx, rax, 664
	lea rax, [rip + g_mods]
	mov rdi, r14
	mov esi, 47
	add rbx, rax
	call qword ptr [rip + strrchr_ptr]
	mov rdx, qword ptr [rbp - 56]
	lea rcx, [rax + 1]
	test rax, rax
	lea rax, [rip + g_run]
	mov rdi, rbx
	mov esi, 3
	cmove rcx, r14
	lea r8, [rdx + rax + 532]
	lea rdx, [rip + aSS_3]
	xor eax, eax
	call mod_set
	mov eax, dword ptr [rip + data_6702c8]
	mov ecx, dword ptr [rip + g_code_count]
	mov dword ptr [rbp - 48], eax
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L43c50:
	cmp r12, 30
	ja .L43c96
	mov eax, dword ptr [rbp - 48]
	inc r12
	cmp r12, rax
	jb .L43aa0
	jmp .L43c96
.L43c67:
	imul rax, rax, 664
	lea rcx, [rip + g_mods]
	cmp dword ptr [rax + rcx + 648], 0
	jne .L43b9a
	lea rax, [rax + rcx + 648]
	mov dword ptr [rax], 2
	jmp .L43b9a
.L43c96:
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
	int3
	.size mods_take, . - mods_take
.endif

.ifndef FROM_C_mod_of_data
	.section .text.mod_of_data,"ax",@progbits
	.globl mod_of_data
	.type mod_of_data,@function
mod_of_data:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 104
	lea rsi, [rip + shared_end_kLua]
	mov edx, 13
	mov r14, rdi
	call qword ptr [rip + strncasecmp_ptr]
	test eax, eax
	je .L45341
	mov rdi, r14
	mov esi, 47
	call qword ptr [rip + strchr_ptr]
	mov r14, rax
	test rax, rax
	jne .L45345
	jmp .L45411
.L45341:
	add r14, 12
.L45345:
	inc r14
	lea rsi, [rip + text_d2042]
	mov rdi, r14
	call qword ptr [rip + strcspn_ptr]
	mov ecx, eax
	lea rdx, [rip + aS_2]
	lea rdi, [rbp - 128]
	mov esi, 96
	mov r8, r14
	xor eax, eax
	xor ebx, ebx
	call qword ptr [rip + snprintf_ptr]
	mov r15d, dword ptr [rip + int_6a0748]
	test r15d, r15d
	jle .L453ad
	lea rbx, [rip + g_mods]
	lea r14, [rbp - 128]
	.byte 0x66,0x90
.L45390:
	mov rdi, rbx
	mov rsi, r14
	call cfg_same
	test eax, eax
	jne .L453ad
	add rbx, 664
	dec r15
	jne .L45390
	xor ebx, ebx
.L453ad:
	lea rdi, [rbp - 128]
	mov esi, 46
	call qword ptr [rip + strrchr_ptr]
	test rbx, rbx
	jne .L453fd
	test rax, rax
	je .L453fd
	mov byte ptr [rax], 0
	mov r15d, dword ptr [rip + int_6a0748]
	test r15d, r15d
	jle .L45411
	lea rbx, [rip + g_mods]
	lea r14, [rbp - 128]
.L453e0:
	mov rdi, rbx
	mov rsi, r14
	call cfg_same
	test eax, eax
	jne .L45402
	add rbx, 664
	dec r15
	jne .L453e0
	jmp .L45411
.L453fd:
	test rbx, rbx
	je .L45411
.L45402:
	xor eax, eax
	cmp dword ptr [rbx + 656], 0
	cmovne rax, rbx
	jmp .L45413
.L45411:
	xor eax, eax
.L45413:
	add rsp, 104
	pop rbx
	pop r14
	pop r15
	pop rbp
	ret
	int3
	int3
	.size mod_of_data, . - mod_of_data
.endif

.ifndef FROM_C_left_out
	.section .text.left_out,"ax",@progbits
	.globl left_out
	.type left_out,@function
left_out:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	mov r15d, dword ptr [rip + g_left_out_1]
	test r15d, r15d
	jle .L45469
	mov rbx, qword ptr [rip + g_left_out_0]
	lea r12, [rip + strcasecmp]
	mov r14, rdi
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L45450:
	mov rdi, rbx
	mov rsi, r14
	call r12
	test eax, eax
	je .L4546b
	add rbx, 296
	dec r15
	jne .L45450
.L45469:
	xor ebx, ebx
.L4546b:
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
	int3
	.size left_out, . - left_out
.endif

.ifndef FROM_C_only_runs
	.section .text.only_runs,"ax",@progbits
	.globl only_runs
	.type only_runs,@function
only_runs:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 16
	mov rbx, rsi
	mov qword ptr [rbp - 40], 0
	mov qword ptr [rip + g_page_marks], 0
	call page_tables
	test rax, rax
	je .L458e5
	mov ecx, 2343
	lea rsi, [rbp - 40]
	mov edx, 8
	bextr rcx, rbx, rcx
	lea rdi, [rax + 8*rcx]
	.byte 0x67,0xe8,0x40,0x65,0x05,0x00
	test eax, eax
	jne .L458db
	mov rax, qword ptr [rbp - 40]
	test al, 1
	je .L458db
	movabs r14, -8935141660703064064
	mov rcx, rax
	and rcx, r14
	or qword ptr [rip + g_page_marks], rcx
	test al, al
	js .L458dd
	lea r15, [rip + data_7c7590]
	movabs r12, 4503599627366400
	mov ecx, 2334
	lea rsi, [rbp - 40]
	mov edx, 8
	and rax, r12
	bextr rcx, rbx, rcx
	add rax, qword ptr [r15]
	lea rdi, [rax + 8*rcx]
	.byte 0x67,0xe8,0xd9,0x64,0x05,0x00
	test eax, eax
	jne .L458db
	mov rax, qword ptr [rbp - 40]
	test al, 1
	je .L458db
	mov rcx, rax
	and rcx, r14
	or qword ptr [rip + g_page_marks], rcx
	test al, al
	js .L458dd
	and rax, r12
	add rax, qword ptr [r15]
	mov ecx, 2325
	lea rsi, [rbp - 40]
	mov edx, 8
	bextr ecx, ebx, ecx
	lea rdi, [rax + 8*rcx]
	.byte 0x67,0xe8,0x91,0x64,0x05,0x00
	test eax, eax
	jne .L458db
	mov rax, qword ptr [rbp - 40]
	test al, 1
	je .L458db
	mov rcx, rax
	and rcx, r14
	or qword ptr [rip + g_page_marks], rcx
	test al, al
	js .L458dd
	and rax, r12
	add rax, qword ptr [r15]
	mov ecx, 2316
	lea rsi, [rbp - 40]
	mov edx, 8
	bextr ecx, ebx, ecx
	lea rdi, [rax + 8*rcx]
	.byte 0x67,0xe8,0x51,0x64,0x05,0x00
	test eax, eax
	jne .L458db
	mov rax, qword ptr [rbp - 40]
	test al, 1
	jne .L45906
.L458db:
	xor eax, eax
.L458dd:
	test rax, rax
	setne al
	jmp .L458e7
.L458e5:
	xor eax, eax
.L458e7:
	movzx ecx, byte ptr [rip + data_6b5bcf]
	and cl, 4
	shr cl, 2
	and cl, al
	movzx eax, cl
	add rsp, 16
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
.L45906:
	and r14, rax
	or qword ptr [rip + g_page_marks], r14
	jmp .L458dd
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size only_runs, . - only_runs
.endif

.ifndef FROM_C_has_prologue
	.section .text.has_prologue,"ax",@progbits
	.globl has_prologue
	.type has_prologue,@function
has_prologue:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 16
	mov rbx, rdx
	lea rdx, [rbp - 24]
	mov ecx, 6
	mov word ptr [rbp - 20], 0
	mov dword ptr [rbp - 24], 0
	.byte 0x67,0xe8,0x16,0xb0,0x05,0x00
	test eax, eax
	je .L45c71
	call qword ptr [rip + getpid_ptr]
	xor ebx, ebx
	cmp dword ptr [rip + g_own_known], 0
	je .L45c88
	mov edi, eax
	mov r14d, eax
	.byte 0x67,0xe8,0x46,0x70,0x05,0x00
	mov rsi, qword ptr [rip + g_own_authid]
	cmp rax, rsi
	je .L45c88
	mov edi, r14d
	.byte 0x67,0xe8,0x21,0x71,0x05,0x00
	lea rsi, [rip + data_6b2f10]
	mov edi, r14d
	.byte 0x67,0xe8,0xf1,0x71,0x05,0x00
	jmp .L45c88
.L45c71:
	movzx ecx, word ptr [rbp - 20]
	mov eax, dword ptr [rbp - 24]
	xor eax, dword ptr [rbx]
	xor cx, word ptr [rbx + 4]
	xor ebx, ebx
	movzx ecx, cx
	or ecx, eax
	sete bl
.L45c88:
	mov eax, ebx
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
	int3
	int3
	int3
	int3
	int3
	.size has_prologue, . - has_prologue
.endif

.ifndef FROM_C_tell_time
	.section .text.tell_time,"ax",@progbits
	.globl tell_time
	.type tell_time,@function
tell_time:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 24
	mov rbx, rdi
	lea rsi, [rbp - 24]
	mov edi, 4
	call qword ptr [rip + clock_gettime_ptr]
	movabs rdx, 4835703278458516699
	imul rax, qword ptr [rbp - 24], 1000
	lea rdi, [rip + aTimeSLluMsAfte]
	mov rsi, rbx
	mulx rdx, rdx, qword ptr [rbp - 16]
	shr rdx, 18
	add rdx, rax
	sub rdx, qword ptr [rip + g_born]
	xor eax, eax
	call say
	add rsp, 24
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
	.size tell_time, . - tell_time
.endif

.ifndef FROM_C_turn_on
	.section .text.turn_on,"ax",@progbits
	.globl turn_on
	.type turn_on,@function
turn_on:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov rax, qword ptr [rip + g_game]
	mov ebx, 4294967295
	mov r13, qword ptr [rax + 680]
	mov qword ptr [rbp - 56], r13
	cmp qword ptr [rdx + 408], 0
	je .L48b09
	mov r14, rsi
	mov rsi, qword ptr [rax + 672]
	mov r12, rdx
	lea rdx, [rbp - 48]
	mov ecx, 8
	mov r15d, edi
	mov qword ptr [rbp - 48], 0
	.byte 0x67,0xe8,0xc3,0x81,0x05,0x00
	test eax, eax
	je .L48ac2
	call qword ptr [rip + getpid_ptr]
	cmp dword ptr [rip + g_own_known], 0
	je .L48b09
	mov edi, eax
	mov r14d, eax
	.byte 0x67,0xe8,0xf5,0x41,0x05,0x00
	mov rsi, qword ptr [rip + g_own_authid]
	cmp rax, rsi
	je .L48b09
	mov edi, r14d
	.byte 0x67,0xe8,0xd0,0x42,0x05,0x00
	lea rsi, [rip + data_6b2f10]
	mov edi, r14d
	.byte 0x67,0xe8,0xa0,0x43,0x05,0x00
	jmp .L48b09
.L48ac2:
	cmp qword ptr [rbp - 48], r13
	jne .L48b09
	lea rsi, [r14 + 416]
	lea rdx, [rbp - 56]
	mov ecx, 8
	mov edi, r15d
	call mem_write
	test eax, eax
	jne .L48b09
	mov rax, qword ptr [rip + g_game]
	add r14, qword ptr [r12 + 408]
	mov edi, r15d
	mov rsi, qword ptr [rax + 672]
	mov rdx, r14
	call slot_put
	neg eax
	sbb ebx, ebx
.L48b09:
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
	.size turn_on, . - turn_on
.endif

.ifndef FROM_C_modnext
	.section .text.modnext,"ax",@progbits
	.globl modnext
	.type modnext,@function
modnext:
	mov rax, 300
	mov r10, rcx
	syscall
	ret
	.size modnext, . - modnext
.endif

.ifndef FROM_C_modstat
	.section .text.modstat,"ax",@progbits
	.globl modstat
	.type modstat,@function
modstat:
	mov rax, 301
	mov r10, rcx
	syscall
	ret
	.size modstat, . - modstat
.endif

.ifndef FROM_C_modfnext
	.section .text.modfnext,"ax",@progbits
	.globl modfnext
	.type modfnext,@function
modfnext:
	mov rax, 302
	mov r10, rcx
	syscall
	ret
	.size modfnext, . - modfnext
.endif

.ifndef FROM_C_sys_modfind
	.section .text.sys_modfind,"ax",@progbits
	.globl sys_modfind
	.type sys_modfind,@function
sys_modfind:
	mov rax, 303
	mov r10, rcx
	syscall
	ret
	.size sys_modfind, . - sys_modfind
.endif
