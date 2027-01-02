// The exact code of goodloader/files_and_settings.c, function by function. Assembled, it is byte for byte what the original has.
	.include "goodloader/names.inc"
	.intel_syntax noprefix

.ifndef FROM_C_make_folders
	.section .text.make_folders,"ax",@progbits
	.globl make_folders
	.type make_folders,@function
make_folders:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 256
	mov rcx, rdi
	lea rdx, [rip + aS_1]
	lea rdi, [rbp - 288]
	mov esi, 256
	xor eax, eax
	call qword ptr [rip + snprintf_ptr]
	lea rdi, [rbp - 287]
	mov esi, 47
	call qword ptr [rip + strchr_ptr]
	test rax, rax
	je .L3ed17
	mov r15, qword ptr [rip + mkdir_ptr]
	mov r12, qword ptr [rip + strchr_ptr]
	mov rbx, rax
	lea r14, [rbp - 288]
	nop
.L3ecf0:
	mov rdi, r14
	mov esi, 511
	mov byte ptr [rbx], 0
	call r15
	mov byte ptr [rbx], 47
	inc rbx
	mov esi, 47
	mov rdi, rbx
	call r12
	mov rbx, rax
	test rax, rax
	jne .L3ecf0
.L3ed17:
	lea rdi, [rbp - 288]
	mov esi, 511
	call qword ptr [rip + mkdir_ptr]
	add rsp, 256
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
	.size make_folders, . - make_folders
.endif

.ifndef FROM_C_cfg_same
	.section .text.cfg_same,"ax",@progbits
	.globl cfg_same
	.type cfg_same,@function
cfg_same:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov rbx, rsi
	mov r14, rdi
	call qword ptr [rip + strlen_ptr]
	mov r15, rax
	cmp rax, 5
	jb .L3f466
	lea r12, [r14 + r15 - 4]
	lea rsi, [rip + aAsi]
	mov rdi, r12
	.byte 0x67,0xe8,0xd8,0xe5,0x01,0x00
	test eax, eax
	je .L3f460
	lea rsi, [rip + aDll]
	mov rdi, r12
	.byte 0x67,0xe8,0xc4,0xe5,0x01,0x00
	test eax, eax
	jne .L3f46b
.L3f460:
	add r15, -4
	jmp .L3f46b
.L3f466:
	test r15, r15
	je .L3f4cf
.L3f46b:
	mov rdi, rbx
	call qword ptr [rip + strlen_ptr]
	mov r12, rax
	cmp rax, 5
	jb .L3f4ae
	lea r13, [rbx + r12 - 4]
	lea rsi, [rip + aAsi]
	mov rdi, r13
	.byte 0x67,0xe8,0x8e,0xe5,0x01,0x00
	test eax, eax
	je .L3f4aa
	lea rsi, [rip + aDll]
	mov rdi, r13
	.byte 0x67,0xe8,0x7a,0xe5,0x01,0x00
	test eax, eax
	jne .L3f4ae
.L3f4aa:
	add r12, -4
.L3f4ae:
	xor eax, eax
	cmp r15, r12
	jne .L3f4d1
	mov rdi, r14
	mov rsi, rbx
	mov rdx, r15
	call qword ptr [rip + strncasecmp_ptr]
	mov ecx, eax
	xor eax, eax
	test ecx, ecx
	sete al
	jmp .L3f4d1
.L3f4cf:
	xor eax, eax
.L3f4d1:
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	.size cfg_same, . - cfg_same
.endif

.ifndef FROM_C_cfg_line
	.section .text.cfg_line,"ax",@progbits
	.globl cfg_line
	.type cfg_line,@function
cfg_line:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov r15, qword ptr [rdi + 8]
	xor ecx, ecx
	cmp r15, rsi
	jbe .L3fa50
	mov r12, qword ptr [rdi]
	mov rax, rdx
	mov qword ptr [rbp - 48], rdi
	mov rbx, rsi
	mov qword ptr [rbp - 56], rax
	lea r13, [r12 + r15]
	lea r14, [r12 + rsi]
	mov esi, 10
	mov rdx, r13
	mov rdi, r14
	sub rdx, r14
	call qword ptr [rip + memchr_ptr]
	mov rcx, rax
	mov rdi, qword ptr [rbp - 56]
	vxorps xmm0, xmm0, xmm0
	sub rcx, r12
	inc rcx
	test rax, rax
	cmove rax, r13
	cmove rcx, r15
	mov qword ptr [rdi], rbx
	mov qword ptr [rdi + 8], rcx
	vmovups ymmword ptr [rdi + 240], ymm0
	vmovups ymmword ptr [rdi + 16], ymm0
	vmovups ymmword ptr [rdi + 48], ymm0
	vmovups ymmword ptr [rdi + 80], ymm0
	vmovups ymmword ptr [rdi + 112], ymm0
	vmovups ymmword ptr [rdi + 144], ymm0
	vmovups ymmword ptr [rdi + 176], ymm0
	vmovups ymmword ptr [rdi + 208], ymm0
	vmovups ymmword ptr [rdi + 264], ymm0
	test rbx, rbx
	jne .L3f841
	mov rcx, qword ptr [rbp - 48]
	cmp qword ptr [rcx + 8], 3
	jb .L3f841
	movzx ecx, word ptr [r14]
	movzx edx, byte ptr [r14 + 2]
	xor esi, esi
	xor ecx, 48111
	xor edx, 191
	or dx, cx
	sete sil
	lea rcx, [rsi + 2*rsi]
	add r14, rcx
.L3f841:
	mov rbx, r14
	mov ecx, 1
	cmp r14, rax
	jae .L3fa50
	lea r15, [rdi + 16]
	mov r12, rbx
	jmp .L3f877
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L3f860:
	cmp edx, 9
	jne .L3f896
.L3f865:
	inc rbx
	inc r12
	inc r14
	cmp rax, r14
	je .L3fa50
.L3f877:
	movzx edx, byte ptr [rbx]
	cmp edx, 31
	jle .L3f860
	cmp edx, 32
	je .L3f865
	cmp edx, 35
	je .L3fa50
	cmp edx, 59
	je .L3fa50
.L3f896:
	mov rdx, rax
	mov rdi, rbx
	mov esi, 61
	mov qword ptr [rbp - 48], rax
	sub rdx, r12
	vzeroupper
	call qword ptr [rip + memchr_ptr]
	test rax, rax
	je .L3fa4b
	mov rdx, qword ptr [rbp - 48]
	mov r13, rax
	mov esi, 35
	mov qword ptr [rbp - 64], r15
	mov r15, rax
	mov rdi, r13
	sub rdx, rax
	call qword ptr [rip + memchr_ptr]
	mov r14, rax
	cmp rbx, r13
	jae .L3f900
	mov rax, r13
	sub rax, r12
	add rax, rbx
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L3f8f0:
	cmp byte ptr [rbx], 32
	ja .L3f900
	inc rbx
	cmp rbx, r13
	jne .L3f8f0
	mov rbx, rax
.L3f900:
	mov rcx, r13
	sub rcx, rbx
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L3f910:
	mov rax, rcx
	cmp r15, rbx
	jbe .L3f927
	cmp byte ptr [r15 - 1], 33
	lea r15, [r15 - 1]
	lea rcx, [rax - 1]
	jb .L3f910
.L3f927:
	mov rdi, qword ptr [rbp - 64]
	cmp rax, 95
	mov r15d, 95
	mov rsi, rbx
	cmovb r15, rax
	mov rdx, r15
	call qword ptr [rip + memcpy_ptr]
	inc r13
	test r14, r14
	mov rax, r14
	mov rcx, qword ptr [rbp - 56]
	cmove rax, qword ptr [rbp - 48]
	mov byte ptr [rcx + r15 + 16], 0
	cmp r13, rax
	jae .L3f982
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L3f970:
	cmp byte ptr [r13], 32
	ja .L3f982
	inc r13
	cmp r13, rax
	jne .L3f970
	mov r13, rax
.L3f982:
	mov rdx, rax
	lea r15, [rcx + 112]
	sub rdx, r13
	.byte 0x0f,0x1f,0x40,0x00
.L3f990:
	mov rcx, rdx
	cmp rax, r13
	jbe .L3f9a6
	cmp byte ptr [rax - 1], 33
	lea rax, [rax - 1]
	lea rdx, [rcx - 1]
	jb .L3f990
.L3f9a6:
	cmp rcx, 23
	mov r12d, 23
	mov rdi, r15
	mov rsi, r13
	cmovb r12, rcx
	mov rdx, r12
	call qword ptr [rip + memcpy_ptr]
	mov byte ptr [r15 + r12], 0
	test r14, r14
	je .L3fa4b
	mov rax, qword ptr [rbp - 48]
	inc r14
	cmp r14, rax
	jae .L3f9f0
	mov rdi, qword ptr [rbp - 56]
.L3f9dd:
	cmp byte ptr [r14], 32
	ja .L3f9f4
	inc r14
	cmp r14, rax
	jne .L3f9dd
	mov r14, rax
	jmp .L3f9f4
.L3f9f0:
	mov rdi, qword ptr [rbp - 56]
.L3f9f4:
	mov rdx, rax
	add rdi, 136
	sub rdx, r14
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L3fa10:
	mov rcx, rdx
	cmp rax, r14
	jbe .L3fa26
	cmp byte ptr [rax - 1], 33
	lea rax, [rax - 1]
	lea rdx, [rcx - 1]
	jb .L3fa10
.L3fa26:
	cmp rcx, 159
	mov r15d, 159
	mov rsi, r14
	mov rbx, rdi
	cmovb r15, rcx
	mov rdx, r15
	call qword ptr [rip + memcpy_ptr]
	mov byte ptr [rbx + r15], 0
.L3fa4b:
	mov ecx, 1
.L3fa50:
	mov eax, ecx
	add rsp, 24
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
	.size cfg_line, . - cfg_line
.endif

.ifndef FROM_C_cfg_load
	.section .text.cfg_load,"ax",@progbits
	.globl cfg_load
	.type cfg_load,@function
cfg_load:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 128
	mov qword ptr [rbp - 40], 0
	mov rbx, rdi
	mov r12, rsi
	mov rdi, qword ptr [rdi]
	call qword ptr [rip + free_ptr]
	vxorps xmm0, xmm0, xmm0
	lea rsi, [rbp - 160]
	mov rdi, r12
	mov qword ptr [rbx + 16], 0
	vmovups xmmword ptr [rbx], xmm0
	call qword ptr [rip + stat_ptr]
	xor r14d, r14d
	mov r15d, 0
	test eax, eax
	jne .L40a4c
	movzx ecx, word ptr [rbp - 152]
	xor r14d, r14d
	and ecx, 61440
	cmp ecx, 32768
	jne .L40a49
	cmp qword ptr [rbp - 88], 262144
	mov r15d, 0
	jg .L40a4c
	lea rsi, [rbp - 40]
	mov rdi, r12
	mov r14d, eax
	call slurp
	mov r15, rax
	mov eax, r14d
	mov r14, qword ptr [rbp - 40]
	jmp .L40a4c
.L40a49:
	xor r15d, r15d
.L40a4c:
	test eax, eax
	lea rsi, [r14 + 1]
	mov edi, 1
	sete al
	test r15, r15
	sete cl
	cmp qword ptr [rbp - 88], 0
	setne dl
	and dl, cl
	and dl, al
	movzx eax, dl
	mov dword ptr [rbx + 16], eax
	call qword ptr [rip + calloc_ptr]
	mov qword ptr [rbx], rax
	test r15, r15
	je .L40a9a
	test rax, rax
	je .L40a9a
	mov rdi, rax
	mov rsi, r15
	mov rdx, r14
	call qword ptr [rip + memcpy_ptr]
	mov qword ptr [rbx + 8], r14
	jmp .L40aa6
.L40a9a:
	test rax, rax
	jne .L40aa6
	mov dword ptr [rbx + 16], 1
.L40aa6:
	mov rdi, r15
	call qword ptr [rip + free_ptr]
	add rsp, 128
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
	int3
	.size cfg_load, . - cfg_load
.endif

.ifndef FROM_C_cfg_set
	.section .text.cfg_set,"ax",@progbits
	.globl cfg_set
	.type cfg_set,@function
cfg_set:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 680
	mov r8, rdx
	mov r10, rsi
	mov rbx, rdi
	test rcx, rcx
	je .L40af9
	cmp byte ptr [rcx], 0
	lea rax, [rip + data_d2228]
	lea r9, [rip + text_d842e]
	cmove r9, rax
	jmp .L40b03
.L40af9:
	lea rcx, [rip + data_d2228]
	mov r9, rcx
.L40b03:
	mov qword ptr [rsp], rcx
	lea rdx, [rip + aSSSS_0]
	lea rdi, [rbp - 704]
	mov esi, 320
	mov rcx, r10
	xor eax, eax
	mov qword ptr [rbp - 72], r10
	call qword ptr [rip + snprintf_ptr]
	movsxd rcx, eax
	mov dword ptr [rbp - 64], eax
	mov rax, qword ptr [rbx + 8]
	lea rdx, [rbp - 376]
	mov rdi, rbx
	xor esi, esi
	mov qword ptr [rbp - 48], rbx
	mov qword ptr [rbp - 56], rcx
	lea r12, [rcx + rax + 2]
	call cfg_line
	test eax, eax
	je .L40ba6
	mov r15, qword ptr [rbp - 56]
	mov r13, qword ptr [rbp - 72]
	mov r14, qword ptr [rbp - 48]
	lea rbx, [rbp - 376]
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L40b70:
	lea rdi, [rbp - 360]
	mov rsi, r13
	call cfg_same
	mov rsi, qword ptr [rbp - 368]
	test eax, eax
	mov rax, r15
	mov ecx, 0
	mov rdi, r14
	mov rdx, rbx
	cmove rax, rcx
	add r12, rax
	call cfg_line
	test eax, eax
	jne .L40b70
.L40ba6:
	cmp dword ptr [rbp - 64], 320
	mov ebx, 4294967295
	jae .L40ce1
	mov rdi, r12
	call qword ptr [rip + malloc_ptr]
	test rax, rax
	je .L40ce1
	mov r15, qword ptr [rbp - 48]
	lea rdx, [rbp - 376]
	xor esi, esi
	mov r13, rax
	xor r14d, r14d
	mov rdi, r15
	call cfg_line
	mov r12d, 0
	test eax, eax
	je .L40cac
	xor r15d, r15d
	xor ebx, ebx
	mov qword ptr [rbp - 80], r13
	jmp .L40c51
	.byte 0x66,0x90
.L40c00:
	lea rdi, [r13 + rbx]
	mov r13, qword ptr [rbp - 368]
	mov r14, rbx
	mov rbx, r13
	sub rbx, r15
	test r12d, r12d
	cmovne rbx, qword ptr [rbp - 56]
	mov rdx, rbx
	call qword ptr [rip + memcpy_ptr]
	add r14, rbx
	mov rdi, qword ptr [rbp - 48]
	mov rsi, r13
	lea rdx, [rbp - 376]
	mov rbx, r14
	mov r14, qword ptr [rbp - 64]
	or r14d, r12d
	call cfg_line
	mov r15, r13
	mov r13, qword ptr [rbp - 80]
	test eax, eax
	je .L40c7f
.L40c51:
	mov rsi, qword ptr [rbp - 72]
	lea rdi, [rbp - 360]
	mov qword ptr [rbp - 64], r14
	call cfg_same
	mov r12d, eax
	lea rsi, [rbp - 704]
	test eax, eax
	jne .L40c00
	mov rax, qword ptr [rbp - 48]
	mov rsi, qword ptr [rax]
	add rsi, r15
	jmp .L40c00
.L40c7f:
	mov r12, rbx
	test r14d, r14d
	jne .L40ca3
	test r12, r12
	je .L40ca3
	cmp byte ptr [r13 + r12 - 1], 10
	mov r15, qword ptr [rbp - 48]
	je .L40cac
	mov byte ptr [r13 + r12], 10
	inc r12
	jmp .L40cac
.L40ca3:
	mov r15, qword ptr [rbp - 48]
	test r14d, r14d
	jne .L40cc9
.L40cac:
	mov rbx, qword ptr [rbp - 56]
	mov rdi, r13
	lea rsi, [rbp - 704]
	add rdi, r12
	mov rdx, rbx
	call qword ptr [rip + memcpy_ptr]
	add r12, rbx
.L40cc9:
	mov byte ptr [r13 + r12], 0
	mov rdi, qword ptr [r15]
	call qword ptr [rip + free_ptr]
	xor ebx, ebx
	mov qword ptr [r15], r13
	mov qword ptr [r15 + 8], r12
.L40ce1:
	mov eax, ebx
	add rsp, 680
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
	.size cfg_set, . - cfg_set
.endif

.ifndef FROM_C_slurp
	.section .text.slurp,"ax",@progbits
	.globl slurp
	.type slurp,@function
slurp:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov r13, rsi
	xor esi, esi
	xor eax, eax
	xor r14d, r14d
	call qword ptr [rip + open_ptr]
	test eax, eax
	js .L40dbb
	mov rbx, qword ptr [rip + lseek_ptr]
	mov edi, eax
	xor esi, esi
	mov edx, 2
	mov r15d, eax
	call rbx
	mov edi, r15d
	xor esi, esi
	xor edx, edx
	mov r12, rax
	call rbx
	mov rdi, r12
	call qword ptr [rip + malloc_ptr]
	test rax, rax
	je .L40da4
	mov rbx, qword ptr [rip + read_ptr]
	mov r14, rax
	xor ecx, ecx
	mov qword ptr [rbp - 48], r13
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L40d70:
	mov rdx, r12
	mov r13, rcx
	sub rdx, rcx
	jbe .L40d8d
	lea rsi, [r14 + r13]
	mov edi, r15d
	call rbx
	lea rcx, [rax + r13]
	test rax, rax
	jg .L40d70
.L40d8d:
	mov edi, r15d
	call qword ptr [rip + close_ptr]
	cmp r12, r13
	jne .L40daf
	mov rax, qword ptr [rbp - 48]
	mov qword ptr [rax], r12
	jmp .L40dbb
.L40da4:
	mov edi, r15d
	call qword ptr [rip + close_ptr]
	jmp .L40db8
.L40daf:
	mov rdi, r14
	call qword ptr [rip + free_ptr]
.L40db8:
	xor r14d, r14d
.L40dbb:
	mov rax, r14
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
	.size slurp, . - slurp
.endif

.ifndef FROM_C_replace_file
	.section .text.replace_file,"ax",@progbits
	.globl replace_file
	.type replace_file,@function
replace_file:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 528
	mov rbx, rdi
	lea r12, [rbp - 560]
	mov r14, rdx
	mov r15, rsi
	lea rdx, [rip + aSNew]
	mov esi, 520
	xor eax, eax
	mov rdi, r12
	mov rcx, rbx
	call qword ptr [rip + snprintf_ptr]
	mov rdi, r12
	mov esi, 1537
	mov edx, 438
	xor eax, eax
	call qword ptr [rip + open_ptr]
	test eax, eax
	js .L40e6d
	mov edi, eax
	mov rsi, r15
	mov rdx, r14
	mov r12d, eax
	call qword ptr [rip + write_ptr]
	cmp rax, r14
	jne .L40e77
	mov edi, r12d
	call qword ptr [rip + fsync_ptr]
	mov edi, r12d
	mov r14d, eax
	call qword ptr [rip + close_ptr]
	test r14d, r14d
	jne .L40e80
	lea rdi, [rbp - 560]
	mov rsi, rbx
	call qword ptr [rip + rename_ptr]
	test eax, eax
	jne .L40e80
	xor eax, eax
	jmp .L40ea2
.L40e6d:
	call qword ptr [rip + __error_ptr]
	mov ebx, dword ptr [rax]
	jmp .L40e95
.L40e77:
	mov edi, r12d
	call qword ptr [rip + close_ptr]
.L40e80:
	call qword ptr [rip + __error_ptr]
	mov ebx, dword ptr [rax]
	lea rdi, [rbp - 560]
	call qword ptr [rip + unlink_ptr]
.L40e95:
	call qword ptr [rip + __error_ptr]
	mov dword ptr [rax], ebx
	mov eax, 4294967295
.L40ea2:
	add rsp, 528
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
	int3
	int3
	int3
	int3
	.size replace_file, . - replace_file
.endif

.ifndef FROM_C_folder_names
	.section .text.folder_names,"ax",@progbits
	.globl folder_names
	.type folder_names,@function
folder_names:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov rbx, rsi
	call qword ptr [rip + opendir_ptr]
	test rax, rax
	je .L420f4
	mov qword ptr [rbp - 48], rbx
	mov r13, qword ptr [rip + readdir_ptr]
	mov rbx, qword ptr [rip + strdup_ptr]
	mov r15, rax
	xor eax, eax
	xor r12d, r12d
	xor r14d, r14d
	mov qword ptr [rbp - 56], rax
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L42060:
	mov rdi, r15
	call r13
	test rax, rax
	je .L420cc
	cmp byte ptr [rax + 8], 46
	je .L42060
	mov rdx, qword ptr [rbp - 56]
	mov ecx, edx
	cmp r12, rcx
	jne .L420b5
	lea ecx, [rdx + rdx]
	mov qword ptr [rbp - 64], rax
	mov rdi, r14
	mov rbx, rdx
	movsxd rax, ecx
	lea rsi, [8*rax + 256]
	call qword ptr [rip + realloc_ptr]
	test rax, rax
	je .L420cc
	lea ebx, [rbx + rbx + 32]
	mov r14, rax
	mov rax, qword ptr [rbp - 64]
	mov qword ptr [rbp - 56], rbx
	mov rbx, qword ptr [rip + strdup_ptr]
.L420b5:
	add rax, 8
	mov rdi, rax
	call rbx
	mov qword ptr [r14 + 8*r12], rax
	test rax, rax
	je .L420cc
	inc r12
	jmp .L42060
.L420cc:
	mov rdi, r15
	call qword ptr [rip + closedir_ptr]
	test r12d, r12d
	je .L420fc
	movsxd rsi, r12d
	lea rcx, [rip + by_name]
	mov edx, 8
	mov rdi, r14
	call qword ptr [rip + qsort_ptr]
	jmp .L420ff
.L420f4:
	xor r14d, r14d
	xor r12d, r12d
	jmp .L42103
.L420fc:
	xor r12d, r12d
.L420ff:
	mov rbx, qword ptr [rbp - 48]
.L42103:
	mov dword ptr [rbx], r12d
	mov rax, r14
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
	.size folder_names, . - folder_names
.endif

.ifndef FROM_C_file_says
	.section .text.file_says,"ax",@progbits
	.globl file_says
	.type file_says,@function
file_says:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 24
	mov r14, rdi
	mov rdi, rsi
	mov qword ptr [rbp - 64], rsi
	call qword ptr [rip + strlen_ptr]
	mov r15, rax
	mov rdi, r14
	xor esi, esi
	xor eax, eax
	xor ebx, ebx
	call qword ptr [rip + open_ptr]
	test eax, eax
	js .L43133
	lea rbx, [rip + data_6a2a60]
	mov edx, 65536
	mov edi, eax
	mov r14d, eax
	mov rsi, rbx
	call qword ptr [rip + read_ptr]
	test rax, rax
	jle .L43128
	lea rcx, [r15 - 1]
	xor r13d, r13d
	mov dword ptr [rbp - 44], r14d
	mov qword ptr [rbp - 56], rcx
	jmp .L4309f
	nop
.L43060:
	mov r13, qword ptr [rbp - 56]
	mov r14d, dword ptr [rbp - 44]
	lea rbx, [rip + data_6a2a60]
.L4306f:
	sub r12, r13
	mov rdi, rbx
	mov rdx, r13
	mov rsi, r12
	call qword ptr [rip + memmove_ptr]
	mov edx, 65536
	lea rsi, [rbx + r13]
	mov edi, r14d
	sub rdx, r13
	call qword ptr [rip + read_ptr]
	test rax, rax
	jle .L43128
.L4309f:
	mov rcx, r13
	mov r13, rax
	add r13, rcx
	lea r12, [rbx + r13]
	cmp r13, r15
	jb .L4306f
	mov rax, qword ptr [rbp - 64]
	mov r14, rbx
	movsx ebx, byte ptr [rax]
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L430c0:
	sub r13, r15
	mov rdi, r14
	mov esi, ebx
	inc r13
	mov rdx, r13
	call qword ptr [rip + memchr_ptr]
	test rax, rax
	je .L43060
	mov rsi, qword ptr [rbp - 64]
	mov rdi, rax
	mov rdx, r15
	mov r14, rax
	call qword ptr [rip + memcmp_ptr]
	test eax, eax
	je .L43103
	inc r14
	mov r13, r12
	sub r13, r14
	cmp r13, r15
	jae .L430c0
	jmp .L43060
.L43103:
	mov rdx, qword ptr [rbp - 56]
	sub r12, r15
	lea rdi, [rip + data_6a2a60]
	inc r12
	mov rsi, r12
	call qword ptr [rip + memmove_ptr]
	mov r14d, dword ptr [rbp - 44]
	mov ebx, 1
	jmp .L4312a
.L43128:
	xor ebx, ebx
.L4312a:
	mov edi, r14d
	call qword ptr [rip + close_ptr]
.L43133:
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
	int3
	int3
	.size file_says, . - file_says
.endif

.ifndef FROM_C_read_whole
	.section .text.read_whole,"ax",@progbits
	.globl read_whole
	.type read_whole,@function
read_whole:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 136
	mov rbx, rsi
	xor esi, esi
	xor eax, eax
	call qword ptr [rip + open_ptr]
	mov r14d, eax
	test eax, eax
	.byte 0x0f,0x88,0x7c,0x00,0x00,0x00
	lea rsi, [rbp - 168]
	mov edi, r14d
	call qword ptr [rip + fstat_ptr]
	test eax, eax
	jne .L431f8
	mov rdi, qword ptr [rbp - 96]
	test rdi, rdi
	jle .L431f8
	cmp rdi, 201326593
	jge .L431f8
	call qword ptr [rip + malloc_ptr]
	test rax, rax
	setne r12b
	je .L43247
	mov rdx, qword ptr [rbp - 96]
	mov r15, rax
	test rdx, rdx
	je .L431fe
	mov qword ptr [rbp - 48], rbx
	mov rbx, qword ptr [rip + read_ptr]
	xor r13d, r13d
	nop
.L431d0:
	lea rsi, [r15 + r13]
	sub rdx, r13
	mov edi, r14d
	call rbx
	test rax, rax
	jle .L431ed
	mov rdx, qword ptr [rbp - 96]
	add r13, rax
	cmp r13, rdx
	jb .L431d0
.L431ed:
	mov rbx, qword ptr [rbp - 48]
	test r14d, r14d
	jns .L43206
	jmp .L43216
.L431f8:
	xor r12d, r12d
	xor r15d, r15d
.L431fe:
	xor r13d, r13d
	test r14d, r14d
	js .L43216
.L43206:
	mov edi, r14d
	call qword ptr [rip + close_ptr]
	test r12b, r12b
	jne .L4321b
	jmp .L43226
.L43216:
	test r12b, r12b
	je .L43226
.L4321b:
	cmp r13, qword ptr [rbp - 96]
	jne .L43226
	mov qword ptr [rbx], r13
	jmp .L43232
.L43226:
	mov rdi, r15
	call qword ptr [rip + free_ptr]
	xor r15d, r15d
.L43232:
	mov rax, r15
	add rsp, 136
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L43247:
	xor r13d, r13d
	xor r15d, r15d
	xor r12d, r12d
	jmp .L43206
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size read_whole, . - read_whole
.endif

.ifndef FROM_C_saved_path
	.section .text.saved_path,"ax",@progbits
	.globl saved_path
	.type saved_path,@function
saved_path:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 392
	lea r15, [rbp - 144]
	mov rbx, rsi
	mov rcx, rdi
	lea rdx, [rip + aS_1]
	mov esi, 96
	xor eax, eax
	xor r12d, r12d
	mov rdi, r15
	call qword ptr [rip + snprintf_ptr]
	movzx r14d, byte ptr [rbp - 144]
	test r14b, r14b
	je .L44e21
	mov qword ptr [rbp - 48], rbx
	mov rbx, qword ptr [rip + strcspn_ptr]
	lea r12, [rip + reject]
	mov r13d, r14d
	jmp .L44ce6
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L44cd0:
	cmp byte ptr [r15 + rax], 1
	sbb rax, -1
	movzx r13d, byte ptr [r15 + rax]
	add r15, rax
	test r13b, r13b
	je .L44d09
.L44ce6:
	mov rdi, r15
	mov rsi, r12
	call rbx
	cmp r13b, 46
	jne .L44cd0
	cmp rax, 2
	jne .L44cd0
	cmp byte ptr [r15 + 1], 46
	jne .L44cd0
	xor r12d, r12d
	jmp .L44e21
.L44d09:
	lea rdi, [rbp - 144]
	call qword ptr [rip + strlen_ptr]
	mov rbx, qword ptr [rbp - 48]
	mov r12d, 0
	cmp rax, 4
	jae .L44dd9
.L44d2a:
	lea rax, [rbp - 432]
	xor ecx, ecx
	lea rdx, [rip + a2b]
	lea rsi, [rip + a25]
	lea rdi, [rip + a2e]
	mov r8d, 43
	jmp .L44d74
.L44d50:
	mov r10, rsi
.L44d53:
	movzx r9d, byte ptr [r10 + 2]
	movzx r10d, word ptr [r10]
	mov byte ptr [rax + 2], r9b
	mov word ptr [rax], r10w
	add rax, 3
.L44d68:
	movzx r14d, byte ptr [rbp + rcx - 143]
	inc rcx
.L44d74:
	cmp r14b, 37
	je .L44d50
	movzx r9d, r14b
	mov r10, rdx
	cmp r9d, 43
	je .L44d53
	test r9d, r9d
	je .L44daa
	test rcx, rcx
	jne .L44d9a
	mov r10, rdi
	cmp r14b, 46
	je .L44d53
.L44d9a:
	cmp r14b, 47
	cmove r9d, r8d
	mov byte ptr [rax], r9b
	inc rax
	jmp .L44d68
.L44daa:
	mov byte ptr [rax], 0
	lea rdx, [rip + aDataLeonidaMod_4]
	lea rcx, [rbp - 432]
	mov esi, 512
	mov rdi, rbx
	xor eax, eax
	call qword ptr [rip + snprintf_ptr]
	xor r12d, r12d
	cmp eax, 512
	setl r12b
	jmp .L44e21
.L44dd9:
	lea r15, [rbp + rax - 148]
	lea rsi, [rip + aTmp]
	mov rdi, r15
	.byte 0x67,0xe8,0x2f,0x8c,0x01,0x00
	test eax, eax
	je .L44e21
	lea rsi, [rip + aAsi]
	mov rdi, r15
	.byte 0x67,0xe8,0x1b,0x8c,0x01,0x00
	test eax, eax
	je .L44e21
	lea rsi, [rip + aDll]
	mov rdi, r15
	.byte 0x67,0xe8,0x07,0x8c,0x01,0x00
	test eax, eax
	jne .L44d2a
.L44e21:
	mov eax, r12d
	add rsp, 392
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
	.size saved_path, . - saved_path
.endif

.ifndef FROM_C_home_of
	.section .text.home_of,"ax",@progbits
	.globl home_of
	.type home_of,@function
home_of:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 72
	mov eax, dword ptr [rip + g_homes_1]
	mov r13, rdi
	mov qword ptr [rbp - 96], rsi
	mov qword ptr [rbp - 48], rax
	test eax, eax
	jle .L44fb7
	mov r14, qword ptr [rbp - 48]
	mov rbx, qword ptr [rip + g_homes_0]
	lea r12, [rip + strcasecmp]
	xor r15d, r15d
	shl r14, 4
	nop
.L44fa0:
	mov rdi, qword ptr [rbx + r15]
	mov rsi, r13
	call r12
	test eax, eax
	je .L44feb
	add r15, 16
	cmp r14, r15
	jne .L44fa0
.L44fb7:
	lea rsi, [rip + shared_end_kLua]
	mov edx, 13
	mov rdi, r13
	call qword ptr [rip + strncasecmp_ptr]
	test eax, eax
	je .L4501a
	mov rdi, r13
	mov esi, 47
	call qword ptr [rip + strchr_ptr]
	mov rbx, rax
	test rax, rax
	jne .L4501e
	jmp .L452dc
.L44feb:
	mov rcx, qword ptr [rbx + r15 + 8]
	mov rdi, qword ptr [rbp - 96]
	lea rdx, [rip + aS_1]
	mov esi, 512
	xor eax, eax
	call qword ptr [rip + snprintf_ptr]
	mov ecx, eax
	xor eax, eax
	cmp ecx, 512
	setl al
	jmp .L452de
.L4501a:
	lea rbx, [r13 + 12]
.L4501e:
	mov rdi, r13
	mov esi, 47
	call qword ptr [rip + strrchr_ptr]
	mov qword ptr [rbp - 112], r13
	cmp rax, rbx
	jbe .L45189
	mov qword ptr [rbp - 104], rbx
.L4503d:
	cmp dword ptr [rbp - 48], 0
	mov qword ptr [rbp - 88], rax
	jle .L45160
	mov rdx, rax
	mov rcx, qword ptr [rip + g_homes_0]
	mov ebx, 8
	sub rdx, r13
	inc rdx
	lea rax, [r13 + rdx]
	xor r13d, r13d
	mov qword ptr [rbp - 56], rdx
	mov qword ptr [rbp - 80], rax
	jmp .L4509b
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L45080:
	mov rcx, r14
.L45083:
	movsxd rax, dword ptr [rbp - 48]
	mov rdx, qword ptr [rbp - 56]
	inc r13
	add rbx, 16
	cmp r13, rax
	jge .L45160
.L4509b:
	mov r15, qword ptr [rcx + rbx - 8]
	mov rsi, qword ptr [rbp - 112]
	mov r12, rdx
	mov r14, rcx
	mov rdi, r15
	call qword ptr [rip + strncasecmp_ptr]
	test eax, eax
	jne .L45080
	mov rdi, r15
	call qword ptr [rip + strlen_ptr]
	mov qword ptr [rbp - 64], r14
	mov r14, qword ptr [r14 + rbx]
	mov rcx, r12
	mov r12, rax
	sub r12, rcx
	mov rdi, r14
	call qword ptr [rip + strlen_ptr]
	mov rcx, rax
	mov rax, r12
	mov qword ptr [rbp - 72], r12
	cmp rcx, r12
	jbe .L45153
	add r15, qword ptr [rbp - 56]
	lea rdi, [r14 + rcx]
	sub rdi, qword ptr [rbp - 72]
	mov r12, rcx
	mov rsi, r15
	.byte 0x67,0xe8,0x1f,0x89,0x01,0x00
	mov rcx, qword ptr [rbp - 64]
	test eax, eax
	jne .L45083
	mov rdi, qword ptr [rbp - 96]
	mov r9, qword ptr [rbp - 80]
	mov esi, 512
	lea rdx, [rip + aSS_4]
	mov r8, r14
	xor eax, eax
	mov rcx, r12
	sub ecx, dword ptr [rbp - 72]
	call qword ptr [rip + snprintf_ptr]
	cmp eax, 512
	jl .L452ed
	mov rcx, qword ptr [rip + g_homes_0]
	mov eax, dword ptr [rip + g_homes_1]
	mov qword ptr [rbp - 48], rax
	jmp .L45083
.L45153:
	mov rcx, qword ptr [rbp - 64]
	jmp .L45083
	.byte 0x0f,0x1f,0x40,0x00
.L45160:
	mov rcx, qword ptr [rbp - 88]
	mov r13, qword ptr [rbp - 112]
	mov rbx, qword ptr [rbp - 104]
	dec rcx
	nop
.L45170:
	cmp rcx, rbx
	jbe .L45189
	cmp byte ptr [rcx], 47
	lea rax, [rcx - 1]
	mov rcx, rax
	jne .L45170
	inc rax
	jmp .L4503d
.L45189:
	cmp dword ptr [rbp - 48], 0
	jle .L452dc
	inc rbx
	mov rcx, qword ptr [rip + g_homes_0]
	mov r15d, 8
	xor r12d, r12d
	mov r14, rbx
	mov qword ptr [rbp - 104], rbx
	sub r14, r13
	lea rax, [r13 + r14]
	mov qword ptr [rbp - 64], r14
	mov qword ptr [rbp - 88], rax
	mov qword ptr [rbp - 56], rcx
	jmp .L451e8
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L451d0:
	movsxd rax, dword ptr [rbp - 48]
	mov r14, qword ptr [rbp - 64]
	inc r12
	add r15, 16
	cmp r12, rax
	jge .L452dc
.L451e8:
	mov rax, qword ptr [rbp - 56]
	mov r13, qword ptr [rax + r15 - 8]
	mov rdi, r13
	call is_mod_file
	test eax, eax
	je .L451d0
	mov rsi, qword ptr [rbp - 112]
	mov rdi, r13
	mov rdx, r14
	call qword ptr [rip + strncasecmp_ptr]
	test eax, eax
	jne .L451d0
	lea rbx, [r13 + r14]
	mov rdi, rbx
	call qword ptr [rip + strlen_ptr]
	mov r14, rax
	add r14, -4
	je .L451d0
	mov rdi, rbx
	mov qword ptr [rbp - 72], rbx
	mov rbx, qword ptr [rbp - 104]
	mov rdx, r14
	mov rsi, rbx
	call qword ptr [rip + strncasecmp_ptr]
	test eax, eax
	jne .L451d0
	movzx eax, byte ptr [rbx + r14]
	and al, -2
	cmp al, 46
	jne .L451d0
	mov rbx, qword ptr [rip + strlen_ptr]
	mov rdi, r13
	call rbx
	mov rcx, qword ptr [rbp - 56]
	mov r14, rax
	sub r14, qword ptr [rbp - 64]
	mov r13, qword ptr [rcx + r15]
	mov rdi, r13
	call rbx
	cmp rax, r14
	jbe .L451d0
	mov rsi, qword ptr [rbp - 72]
	lea rdi, [r13 + rax]
	mov qword ptr [rbp - 80], rax
	sub rdi, r14
	.byte 0x67,0xe8,0x93,0x87,0x01,0x00
	test eax, eax
	jne .L451d0
	mov rcx, qword ptr [rbp - 80]
	mov rdi, qword ptr [rbp - 96]
	mov r9, qword ptr [rbp - 88]
	mov esi, 512
	lea rdx, [rip + aSS_4]
	mov r8, r13
	xor eax, eax
	sub ecx, r14d
	call qword ptr [rip + snprintf_ptr]
	cmp eax, 512
	jl .L452ed
	mov rax, qword ptr [rip + g_homes_0]
	mov qword ptr [rbp - 56], rax
	mov eax, dword ptr [rip + g_homes_1]
	mov qword ptr [rbp - 48], rax
	jmp .L451d0
.L452dc:
	xor eax, eax
.L452de:
	add rsp, 72
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L452ed:
	mov eax, 1
	jmp .L452de
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size home_of, . - home_of
.endif

.ifndef FROM_C_read_mode
	.section .text.read_mode,"ax",@progbits
	.globl read_mode
	.type read_mode,@function
read_mode:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	sub rsp, 24
	vxorps xmm0, xmm0, xmm0
	lea rdi, [rip + aDataLeonidaMod_12]
	xor esi, esi
	xor eax, eax
	xor ebx, ebx
	vmovaps xmmword ptr [rbp - 48], xmm0
	call qword ptr [rip + open_ptr]
	test eax, eax
	js .L45688
	lea rsi, [rbp - 48]
	mov edx, 15
	mov edi, eax
	mov r14d, eax
	call qword ptr [rip + read_ptr]
	mov edi, r14d
	mov r15, rax
	call qword ptr [rip + close_ptr]
	mov ebx, 4294967295
	test r15, r15
	jle .L45651
	xor eax, eax
	movabs rcx, 4294976513
	jmp .L454f3
	nop dword ptr [rax]
.L454f0:
	inc rax
.L454f3:
	movzx edx, byte ptr [rbp + rax - 48]
	cmp rdx, 32
	ja .L454f0
	bt rcx, rdx
	jae .L454f0
	add rax, -3
	cmp rax, 4
	ja .L45651
	lea rcx, [rip + jpt_45520]
	movsxd rax, dword ptr [rcx + 4*rax]
	add rax, rcx
	jmp rax
	mov eax, 25978
	movzx ecx, byte ptr [rbp - 46]
	xor eax, dword ptr [rbp - 48]
	xor ecx, 110
	or cx, ax
	je .L45636
	mov eax, 24946
	movzx ecx, byte ptr [rbp - 46]
	xor eax, dword ptr [rbp - 48]
	xor ecx, 119
	or cx, ax
	je .L4563d
	mov eax, 29537
	movzx ecx, byte ptr [rbp - 46]
	xor eax, dword ptr [rbp - 48]
	xor ecx, 109
	or cx, ax
	jne .L45651
	mov eax, 8
	jmp .L45642
	mov eax, 1702061426
	mov ecx, 1702261349
	xor eax, dword ptr [rbp - 48]
	xor ecx, dword ptr [rbp - 45]
	or ecx, eax
	jne .L45651
	mov eax, 10
	jmp .L45642
	mov eax, 1970170227
	movzx ecx, byte ptr [rbp - 44]
	xor eax, dword ptr [rbp - 48]
	xor ecx, 105
	or ecx, eax
	je .L4562f
	mov eax, 1768120694
	movzx ecx, byte ptr [rbp - 44]
	xor eax, dword ptr [rbp - 48]
	xor ecx, 111
	or ecx, eax
	jne .L45651
	mov eax, 5
	jmp .L45642
	mov eax, 1868722030
	movzx ecx, word ptr [rbp - 44]
	xor eax, dword ptr [rbp - 48]
	xor ecx, 31076
	or ecx, eax
	jne .L45651
	mov eax, 1
	jmp .L45642
	cmp dword ptr [rbp - 48], 1819047270
	jne .L455f5
	xor eax, eax
	jmp .L45642
.L455f5:
	cmp dword ptr [rbp - 48], 1801677172
	mov eax, 2
	je .L45642
	cmp dword ptr [rbp - 48], 1953066601
	mov eax, 6
	je .L45642
	cmp dword ptr [rbp - 48], 1802465132
	mov eax, 9
	je .L45642
	cmp dword ptr [rbp - 48], 1701080931
	mov eax, 11
	je .L45642
	jmp .L45651
.L4562f:
	mov eax, 3
	jmp .L45642
.L45636:
	mov eax, 4
	jmp .L45642
.L4563d:
	mov eax, 7
.L45642:
	lea rax, [rax + 2*rax]
	lea rcx, [rip + vp_mode_from_text_kModes]
	mov ebx, dword ptr [rcx + 4*rax + 8]
.L45651:
	cmp ebx, dword ptr [rip + read_mode_told]
	je .L45688
	lea r14, [rbp - 48]
	lea rsi, [rip + text_d45ab]
	mov rdi, r14
	call qword ptr [rip + strcspn_ptr]
	mov esi, eax
	lea rdi, [rip + aModeSD]
	mov rdx, r14
	mov ecx, ebx
	xor eax, eax
	mov dword ptr [rip + read_mode_told], ebx
	call say
.L45688:
	mov eax, ebx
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
	.size read_mode, . - read_mode
.endif
