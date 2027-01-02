// The exact code of goodloader/preparing_mods.c, function by function. Assembled, it is byte for byte what the original has.
	.include "goodloader/names.inc"
	.intel_syntax noprefix

.ifndef FROM_C_by_name
	.section .text.by_name,"ax",@progbits
	.globl by_name
	.type by_name,@function
by_name:
	mov rdi, qword ptr [rdi]
	mov rsi, qword ptr [rsi]
	jmp qword ptr [rip + strcmp_ptr]
	int3
	int3
	int3
	int3
	.size by_name, . - by_name
.endif

.ifndef FROM_C_box_ours
	.section .text.box_ours,"ax",@progbits
	.globl box_ours
	.type box_ours,@function
box_ours:
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 480
	lea rsi, [rbp - 488]
	mov r14, rdi
	.byte 0x67,0xe8,0x12,0xad,0x01,0x00
	xor ebx, ebx
	test eax, eax
	jne .L436b7
	lea rdi, [rbp - 104]
	mov rsi, r14
	call qword ptr [rip + strcmp_ptr]
	test eax, eax
	jne .L436b7
	mov eax, 1819047278
	mov ecx, 7562860
	xor eax, dword ptr [rbp - 208]
	xor ecx, dword ptr [rbp - 205]
	or ecx, eax
	jne .L436b7
	test byte ptr [rbp - 480], 1
	je .L436b7
	lea r14, [rbp - 192]
	mov rdi, r14
	call qword ptr [rip + strlen_ptr]
	cmp rax, 29
	jb .L436b7
	lea rdi, [r14 + rax - 29]
	lea rsi, [rip + aDataLeonidaMod_9]
	call qword ptr [rip + strcmp_ptr]
	xor ebx, ebx
	test eax, eax
	sete bl
.L436b7:
	mov eax, ebx
	add rsp, 480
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
	.size box_ours, . - box_ours
.endif

.ifndef FROM_C_box_title
	.section .text.box_title,"ax",@progbits
	.globl box_title
	.type box_title,@function
box_title:
	push rbp
	mov rbp, rsp
	push rbx
	sub rsp, 136
	vxorps xmm0, xmm0, xmm0
	mov rbx, rsi
	lea rsi, [rbp - 144]
	vmovups ymmword ptr [rbp - 48], ymm0
	vmovups ymmword ptr [rbp - 80], ymm0
	vmovups ymmword ptr [rbp - 112], ymm0
	vmovups ymmword ptr [rbp - 144], ymm0
	vzeroupper
	call qword ptr [rip + sceKernelGetAppInfo_ptr]
	mov ecx, eax
	xor eax, eax
	test ecx, ecx
	je .L4596f
.L45962:
	mov byte ptr [rbx], 0
	add rsp, 136
	pop rbx
	pop rbp
	ret
.L4596f:
	mov rcx, -120
	jmp .L4598c
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L45980:
	inc rcx
	cmp rcx, -130
	jbe .L45962
.L4598c:
	movzx edx, byte ptr [rbp + rcx - 24]
	add dl, -91
	cmp dl, -26
	jb .L45980
	movzx edx, byte ptr [rbp + rcx - 23]
	add dl, -91
	cmp dl, -26
	jb .L45980
	movzx edx, byte ptr [rbp + rcx - 22]
	add dl, -91
	cmp dl, -26
	jb .L45980
	movzx edx, byte ptr [rbp + rcx - 21]
	add dl, -91
	cmp dl, -26
	jb .L45980
	movzx edx, byte ptr [rbp + rcx - 20]
	add dl, -58
	cmp dl, -10
	jb .L45980
	movzx edx, byte ptr [rbp + rcx - 19]
	add dl, -58
	cmp dl, -10
	jb .L45980
	movzx edx, byte ptr [rbp + rcx - 18]
	add dl, -58
	cmp dl, -10
	jb .L45980
	movzx edx, byte ptr [rbp + rcx - 17]
	add dl, -58
	cmp dl, -10
	jb .L45980
	movzx edx, byte ptr [rbp + rcx - 16]
	add dl, -58
	cmp dl, -10
	jb .L45980
	movzx eax, byte ptr [rbp + rcx - 16]
	mov byte ptr [rbx + 8], al
	mov rax, qword ptr [rbp + rcx - 24]
	mov qword ptr [rbx], rax
	add rbx, 9
	mov eax, 1
	jmp .L45962
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size box_title, . - box_title
.endif

.ifndef FROM_C_borrow_find
	.section .text.borrow_find,"ax",@progbits
	.globl borrow_find
	.type borrow_find,@function
borrow_find:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 16440
	mov rbx, rsi
	lea rsi, [rbp - 80]
	mov r14d, edi
	mov qword ptr [rbp - 80], 0
	call mem_map
	vxorps xmm0, xmm0, xmm0
	mov dword ptr [rbx], r14d
	mov dword ptr [rbp - 44], r14d
	vmovups xmmword ptr [rbx + 8], xmm0
	test rax, rax
	je .L495c1
	cmp byte ptr [rip + g_only_data], 0
	lea r14, [rbx + 8]
	mov qword ptr [rbp - 64], rbx
	jne .L49237
	mov rcx, qword ptr [rip + g_game]
	mov r15, rax
	mov rbx, qword ptr [rcx + 296]
	mov r12, qword ptr [rcx + 288]
	mov rcx, rbx
	sub rcx, r12
	cmp rcx, 16384
	ja .L4922b
	mov edi, dword ptr [rbp - 44]
	lea rdx, [rbp - 16480]
	mov rsi, r12
	call mem_read
	test eax, eax
	jne .L4922b
	lea rcx, [r12 + 63]
	and rcx, -64
	lea rax, [rcx + 140]
	cmp rax, rbx
	jbe .L49618
.L4922b:
	xor eax, eax
.L4922d:
	mov rbx, qword ptr [rbp - 64]
	mov qword ptr [r14], rax
	mov rax, r15
.L49237:
	mov r12, qword ptr [rbp - 80]
	mov r9, rax
	mov qword ptr [rbp - 72], r14
	xor r14d, r14d
	mov r10d, 300
	mov qword ptr [rbp - 88], rax
	add r9, 16
	mov qword ptr [rbp - 56], r9
	jmp .L49271
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L49260:
	mov rbx, qword ptr [rbp - 64]
.L49264:
	inc r14
	cmp r14, 4
	je .L49572
.L49271:
	mov rax, qword ptr [rip + g_game]
	mov rcx, r14
	shl rcx, 4
	mov r15, qword ptr [rax + rcx + 312]
	test r15, r15
	je .L49572
	cmp qword ptr [rbx + 16], 0
	jne .L49572
	mov r13, qword ptr [rax + rcx + 304]
	mov rcx, r15
	mov eax, 7
	sub rcx, r13
	setbe dil
	test r12, r12
	je .L49300
	cmp r15, r13
	jbe .L49300
	mov edx, 1
	mov rsi, r9
	mov r8, r13
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L492d0:
	mov rdi, qword ptr [rsi - 8]
	cmp rdi, r8
	jbe .L492e4
	cmp qword ptr [rsi - 16], r8
	ja .L49264
	and eax, dword ptr [rsi]
	mov r8, rdi
.L492e4:
	cmp r8, r15
	setae dil
	cmp rdx, r12
	jae .L49300
	add rsi, 24
	inc rdx
	cmp r8, r15
	jb .L492d0
	.byte 0x0f,0x1f,0x40,0x00
.L49300:
	test dil, dil
	je .L49264
	and eax, -5
	cmp eax, 3
	jne .L49264
	cmp byte ptr [rip + g_only_data], 0
	mov ebx, 96
	cmovne rbx, r10
	cmp rcx, 16384
	ja .L49260
	mov edi, dword ptr [rbp - 44]
	mov rsi, r13
	lea rdx, [rbp - 16480]
	call mem_read
	mov r9, qword ptr [rbp - 56]
	mov r10d, 300
	test eax, eax
	jne .L49260
	lea rsi, [r13 + 63]
	and rsi, -64
	lea rax, [rbx + rsi]
	cmp rax, r15
	ja .L49260
	sub rax, r13
	lea rcx, [rbp - 16481]
	add rax, rcx
	mov rcx, rbx
	neg rcx
.L4937e:
	xor edx, edx
.L49380:
	cmp rcx, rdx
	je .L493a6
	cmp byte ptr [rax + rdx], 0
	lea rdx, [rdx - 1]
	je .L49380
	lea rdx, [rsi + rbx + 64]
	add rsi, 64
	add rax, 64
	cmp rdx, r15
	jbe .L4937e
	jmp .L49260
.L493a6:
	mov rbx, qword ptr [rbp - 64]
	test rsi, rsi
	je .L49264
	mov edi, dword ptr [rbp - 44]
	mov r15, rsi
	mov qword ptr [rbp - 16480], 0
	mov qword ptr [rip + g_page_marks], 0
	call page_tables
	test rax, rax
	je .L49563
	mov ecx, 2343
	mov edx, 8
	lea rsi, [rbp - 16480]
	bextr rcx, r15, rcx
	lea rdi, [rax + 8*rcx]
	.byte 0x67,0xe8,0x23,0x29,0x05,0x00
	test eax, eax
	jne .L49563
	mov rax, qword ptr [rbp - 16480]
	test al, 1
	je .L49563
	mov rcx, rax
	movabs rdx, -8935141660703064064
	and rcx, rdx
	or qword ptr [rip + g_page_marks], rcx
	test al, al
	js .L4955f
	lea rdx, [rip + data_7c7590]
	movabs rcx, 4503599627366400
	lea rsi, [rbp - 16480]
	and rax, rcx
	mov ecx, 2334
	bextr rcx, r15, rcx
	add rax, qword ptr [rdx]
	mov edx, 8
	lea rdi, [rax + 8*rcx]
	.byte 0x67,0xe8,0xb6,0x28,0x05,0x00
	test eax, eax
	jne .L49563
	mov rax, qword ptr [rbp - 16480]
	test al, 1
	je .L49563
	mov rcx, rax
	movabs rdx, -8935141660703064064
	and rcx, rdx
	or qword ptr [rip + g_page_marks], rcx
	test al, al
	js .L4955f
	movabs rcx, 4503599627366400
	mov edx, 8
	lea rsi, [rbp - 16480]
	and rax, rcx
	lea rcx, [rip + data_7c7590]
	add rax, qword ptr [rcx]
	mov ecx, 2325
	bextr ecx, r15d, ecx
	lea rdi, [rax + 8*rcx]
	.byte 0x67,0xe8,0x49,0x28,0x05,0x00
	test eax, eax
	jne .L49563
	mov rax, qword ptr [rbp - 16480]
	test al, 1
	je .L49563
	mov rcx, rax
	movabs rdx, -8935141660703064064
	and rcx, rdx
	or qword ptr [rip + g_page_marks], rcx
	test al, al
	js .L4955f
	movabs rcx, 4503599627366400
	mov edx, 8
	lea rsi, [rbp - 16480]
	and rax, rcx
	lea rcx, [rip + data_7c7590]
	add rax, qword ptr [rcx]
	mov ecx, 2316
	bextr ecx, r15d, ecx
	lea rdi, [rax + 8*rcx]
	.byte 0x67,0xe8,0xe4,0x27,0x05,0x00
	test eax, eax
	jne .L49563
	mov rax, qword ptr [rbp - 16480]
	test al, 1
	je .L49563
	movabs rcx, -8935141660703064064
	and rax, rcx
	or qword ptr [rip + g_page_marks], rax
.L4955f:
	mov qword ptr [rbx + 16], r15
.L49563:
	mov r9, qword ptr [rbp - 56]
	mov r10d, 300
	jmp .L49264
.L49572:
	mov rdi, qword ptr [rbp - 88]
	call qword ptr [rip + free_ptr]
	cmp byte ptr [rip + g_only_data], 0
	je .L495a6
	mov rax, qword ptr [rbx + 16]
	test rax, rax
	je .L495a6
	mov r14, qword ptr [rbp - 72]
	add rax, 159
	and rax, -64
	mov qword ptr [r14], rax
	test rax, rax
	jne .L495b2
	jmp .L495d6
.L495a6:
	mov r14, qword ptr [rbp - 72]
	mov rax, qword ptr [r14]
	test rax, rax
	je .L495d6
.L495b2:
	cmp qword ptr [rbx + 16], 0
	je .L495eb
.L495b9:
	cmp qword ptr [r14], 0
	jne .L495ff
	jmp .L495cf
.L495c1:
	lea rdi, [rip + aCouldNotReadTh]
	xor eax, eax
	call say
.L495cf:
	mov eax, 4294967295
	jmp .L49606
.L495d6:
	lea rdi, [rip + aNoFreePaddingL]
	xor eax, eax
	call say
	cmp qword ptr [rbx + 16], 0
	jne .L495b9
.L495eb:
	lea rdi, [rip + aNoFreePaddingL_0]
	xor eax, eax
	call say
	cmp qword ptr [r14], 0
	je .L495cf
.L495ff:
	cmp qword ptr [rbx + 16], 1
	sbb eax, eax
.L49606:
	add rsp, 16440
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L49618:
	mov rax, rcx
	sub rax, r12
	lea rdx, [rbp + rax - 16480]
	xor eax, eax
.L49628:
	mov esi, 140
	mov edi, 140
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L49640:
	sub rdi, 1
	jb .L4966c
	cmp byte ptr [rdx + rsi - 1], 0
	mov rsi, rdi
	je .L49640
	lea rsi, [rcx + 64]
	add rcx, 204
	add rdx, 64
	cmp rcx, rbx
	mov rcx, rsi
	jbe .L49628
	jmp .L4922d
.L4966c:
	mov rax, rcx
	jmp .L4922d
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size borrow_find, . - borrow_find
.endif

.ifndef FROM_C_box_each
	.section .text.box_each,"ax",@progbits
	.globl box_each
	.type box_each,@function
box_each:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 40
	mov qword ptr [rbp - 72], rsi
	lea rsi, [rbp - 59]
	mov qword ptr [rbp - 80], rcx
	mov qword ptr [rbp - 48], rdx
	mov byte ptr [rdx], 0
	call box_title
	test eax, eax
	je .L498cb
	lea rdi, [rbp - 59]
	call qword ptr [rip + strlen_ptr]
	lea rdi, [rip + aMntSandbox]
	mov word ptr [rbp + rax - 59], 95
	call qword ptr [rip + opendir_ptr]
	mov r13, rax
	test rax, rax
	je .L498de
	mov rbx, qword ptr [rip + readdir_ptr]
	lea r15, [rbp - 59]
	xor r14d, r14d
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L49850:
	mov rdi, r13
	call rbx
	test rax, rax
	je .L498d3
	mov r12, rax
	mov rdi, r15
	add r12, 8
	call qword ptr [rip + strlen_ptr]
	mov rdi, r12
	mov rsi, r15
	mov rdx, rax
	call qword ptr [rip + strncmp_ptr]
	test eax, eax
	jne .L49850
	inc r14d
	mov r9, qword ptr [rbp - 72]
	mov esi, 1024
	lea rdx, [rip + aSSS_1]
	lea rcx, [rip + aMntSandbox]
	mov r8, r12
	xor eax, eax
	mov ebx, r14d
	mov r14, qword ptr [rbp - 48]
	mov rdi, r14
	call qword ptr [rip + snprintf_ptr]
	mov rdi, r14
	call qword ptr [rbp - 80]
	test eax, eax
	sete r12b
	jne .L49910
	mov r14d, ebx
	mov rbx, qword ptr [rip + readdir_ptr]
	test r13, r13
	jne .L49850
	jmp .L498e4
.L498cb:
	mov r14d, 4294967295
	jmp .L498fe
.L498d3:
	mov rdi, r13
	call qword ptr [rip + closedir_ptr]
	jmp .L498f7
.L498de:
	mov r12b, 1
	xor r14d, r14d
.L498e4:
	test r13, r13
	je .L498f2
.L498e9:
	mov rdi, r13
	call qword ptr [rip + closedir_ptr]
.L498f2:
	test r12b, r12b
	je .L498fe
.L498f7:
	mov rax, qword ptr [rbp - 48]
	mov byte ptr [rax], 0
.L498fe:
	mov eax, r14d
	add rsp, 40
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L49910:
	mov r14d, ebx
	test r13, r13
	jne .L498e9
	jmp .L498f2
	int3
	int3
	int3
	int3
	int3
	int3
	.size box_each, . - box_each
.endif

.ifndef FROM_C_box_folder
	.section .text.box_folder,"ax",@progbits
	.globl box_folder
	.type box_folder,@function
box_folder:
	push rbp
	mov rbp, rsp
	sub rsp, 128
	lea rsi, [rbp - 120]
	call qword ptr [rip + stat_ptr]
	movzx ecx, word ptr [rbp - 112]
	test eax, eax
	sete al
	and ecx, 61440
	cmp ecx, 16384
	sete cl
	and cl, al
	movzx eax, cl
	add rsp, 128
	pop rbp
	ret
	int3
	int3
	int3
	int3
	int3
	.size box_folder, . - box_folder
.endif

.ifndef FROM_C_box_names
	.section .text.box_names,"ax",@progbits
	.globl box_names
	.type box_names,@function
box_names:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push rbx
	push rax
	mov r14, rdi
	call qword ptr [rip + opendir_ptr]
	mov rbx, rax
	test rax, rax
	lea rax, [rip + aCannotBeRead_0]
	lea rdx, [rip + data_d2228]
	lea rdi, [rip + aInSS]
	mov rsi, r14
	cmove rdx, rax
	xor eax, eax
	call say
	test rbx, rbx
	je .L4a265
	mov rdi, rbx
	call qword ptr [rip + readdir_ptr]
	test rax, rax
	je .L4a244
	mov r15, qword ptr [rip + readdir_ptr]
	lea r14, [rip + aS_4]
	jmp .L4a22b
	nop
.L4a220:
	mov rdi, rbx
	call r15
	test rax, rax
	je .L4a244
.L4a22b:
	cmp byte ptr [rax + 8], 46
	je .L4a220
	add rax, 8
	mov rdi, r14
	mov rsi, rax
	xor eax, eax
	call say
	jmp .L4a220
.L4a244:
	lea rdi, [rip + text_d5ecd]
	xor eax, eax
	call say
	mov rdi, rbx
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	jmp qword ptr [rip + closedir_ptr]
.L4a265:
	lea rdi, [rip + text_d5ecd]
	xor eax, eax
	add rsp, 8
	pop rbx
	pop r14
	pop r15
	pop rbp
	jmp say
	int3
	int3
	int3
	.size box_names, . - box_names
.endif

.ifndef FROM_C_box_told
	.section .text.box_told,"ax",@progbits
	.globl box_told
	.type box_told,@function
box_told:
	push rbp
	mov rbp, rsp
	call box_names
	xor eax, eax
	pop rbp
	ret
	int3
	int3
	int3
	.size box_told, . - box_told
.endif

.ifndef FROM_C_by_place
	.section .text.by_place,"ax",@progbits
	.globl by_place
	.type by_place,@function
by_place:
	push rbx
	mov rdx, qword ptr [rdi]
	mov rcx, qword ptr [rsi]
	xor eax, eax
	movzx r9d, byte ptr [rdx]
	test r9b, r9b
	je .L4a30f
	inc rdx
	mov r8d, 47
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L4a2b0:
	mov r11d, r9d
	lea r10d, [r9 - 65]
	movzx ebx, r9b
	or r11b, 32
	cmp r9b, 92
	cmove ebx, r8d
	cmp r10b, 26
	movzx r10d, byte ptr [rcx]
	movzx r9d, r11b
	cmovae r9d, ebx
	mov ebx, r10d
	lea r11d, [r10 - 65]
	or bl, 32
	cmp r10b, 92
	cmove r10d, r8d
	cmp r11b, 26
	movzx r11d, bl
	cmovae r11d, r10d
	cmp r9b, r11b
	jne .L4a30b
	movzx r9d, byte ptr [rdx]
	inc rcx
	inc rdx
	test r9b, r9b
	jne .L4a2b0
	jmp .L4a30f
.L4a30b:
	movzx eax, r9b
.L4a30f:
	movzx ecx, byte ptr [rcx]
	mov r9d, 47
	mov r8d, ecx
	lea edx, [rcx - 65]
	or r8b, 32
	cmp cl, 92
	cmovne r9d, ecx
	cmp dl, 26
	movzx ecx, r8b
	cmovae ecx, r9d
	movzx ecx, cl
	sub eax, ecx
	je .L4a33d
	pop rbx
	ret
.L4a33d:
	mov eax, dword ptr [rdi + 32]
	sub eax, dword ptr [rsi + 32]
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
	.size by_place, . - by_place
.endif

.ifndef FROM_C_by_size
	.section .text.by_size,"ax",@progbits
	.globl by_size
	.type by_size,@function
by_size:
	mov rcx, qword ptr [rsi]
	mov rax, qword ptr [rdi]
	mov rdx, qword ptr [rcx + 16]
	cmp qword ptr [rax + 16], rdx
	jne .L4a3db
	mov rdx, qword ptr [rax]
	mov rcx, qword ptr [rcx]
	xor eax, eax
	movzx edi, byte ptr [rdx]
	test dil, dil
	je .L4a3e5
	inc rdx
	mov esi, 47
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L4a380:
	mov r9d, edi
	lea r8d, [rdi - 65]
	movzx r10d, dil
	or r9b, 32
	cmp dil, 92
	cmove r10d, esi
	cmp r8b, 26
	movzx r8d, byte ptr [rcx]
	movzx edi, r9b
	cmovae edi, r10d
	mov r10d, r8d
	lea r9d, [r8 - 65]
	or r10b, 32
	cmp r8b, 92
	cmove r8d, esi
	cmp r9b, 26
	movzx r9d, r10b
	cmovae r9d, r8d
	cmp dil, r9b
	jne .L4a3e1
	movzx edi, byte ptr [rdx]
	inc rcx
	inc rdx
	test dil, dil
	jne .L4a380
	jmp .L4a3e5
.L4a3db:
	sbb eax, eax
	or eax, 1
	ret
.L4a3e1:
	movzx eax, dil
.L4a3e5:
	movzx ecx, byte ptr [rcx]
	mov edi, 47
	mov esi, ecx
	lea edx, [rcx - 65]
	or sil, 32
	cmp cl, 92
	cmovne edi, ecx
	cmp dl, 26
	movzx ecx, sil
	cmovae ecx, edi
	movzx ecx, cl
	sub eax, ecx
	ret
	int3
	int3
	int3
	int3
	.size by_size, . - by_size
.endif

.ifndef FROM_C_img_encode
	.section .text.img_encode,"ax",@progbits
	.globl img_encode
	.type img_encode,@function
img_encode:
	mov eax, 4294967295
	cmp rsi, 2147483647
	ja .L4f81c
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	and rsp, -32
	sub rsp, 1984
	add rsi, rdi
	mov qword ptr [rsp + 944], 0
	mov dword ptr [rsp + 976], 0
	mov dword ptr [rsp + 1112], 0
	mov qword ptr [rsp + 1136], rdi
	mov qword ptr [rsp + 1120], rdi
	mov r13d, edx
	mov qword ptr [rsp + 272], rcx
	lea rbx, [rsp + 984]
	lea r14, [rsp + 985]
	xor r15d, r15d
	lea r12, [rip + data_cfa90]
	mov rax, rdi
	mov dword ptr [rsp + 256], edx
	mov qword ptr [rsp + 1144], rsi
	mov qword ptr [rsp + 1128], rsi
	.byte 0x66,0x90
.L4a5b0:
	cmp rax, rsi
	jae .L4a5d0
	lea rdx, [rax + 1]
	mov qword ptr [rsp + 1120], rdx
	movzx ecx, byte ptr [rax]
	mov rax, rdx
	jmp .L4a64e
	.byte 0x0f,0x1f,0x40,0x00
.L4a5d0:
	cmp dword ptr [rsp + 976], 0
	je .L4a61f
	mov rdi, qword ptr [rsp + 968]
	mov edx, dword ptr [rsp + 980]
	mov rsi, rbx
	call qword ptr [rsp + 944]
	mov ecx, dword ptr [rsp + 1120]
	mov rdi, qword ptr [rsp + 1136]
	sub ecx, edi
	add dword ptr [rsp + 1112], ecx
	test eax, eax
	je .L4a623
	movzx ecx, byte ptr [rsp + 984]
	movsxd rsi, eax
	add rsi, rbx
	jmp .L4a63b
.L4a61f:
	xor ecx, ecx
	jmp .L4a64e
.L4a623:
	mov dword ptr [rsp + 976], 0
	mov byte ptr [rsp + 984], 0
	xor ecx, ecx
	mov rsi, r14
.L4a63b:
	mov rax, r14
	mov qword ptr [rsp + 1128], rsi
	mov qword ptr [rsp + 1120], r14
.L4a64e:
	cmp cl, byte ptr [r15 + r12]
	jne .L4a6e5
	inc r15
	cmp r15, 8
	jne .L4a5b0
	mov qword ptr [rsp + 1120], rdi
	lea rdi, [rsp + 576]
	xor esi, esi
	mov edx, 4
	mov rax, qword ptr [rsp + 1144]
	mov qword ptr [rsp + 1128], rax
	lea rax, [rsp + 928]
	mov qword ptr [rsp + 576], rax
	call stbi__parse_png_file
	test eax, eax
	je .L4bf80
	mov eax, dword ptr [rsp + 608]
	cmp eax, 9
	jge .L4bf97
	mov rbx, qword ptr [rsp + 576]
	mov rax, qword ptr [rsp + 600]
	mov r12d, 8
	mov r14d, dword ptr [rbx + 12]
	cmp r14d, 4
	jne .L4c055
	mov r14, rax
	jmp .L4bfc4
.L4a6e5:
	mov qword ptr [rsp + 1120], rdi
	mov edi, 1
	mov esi, 18568
	mov rax, qword ptr [rsp + 1144]
	mov qword ptr [rsp + 1128], rax
	call qword ptr [rip + calloc_ptr]
	test rax, rax
	je .L4f809
	mov rbx, rax
	lea rax, [rsp + 928]
	lea r12, [rip + stbi__idct_simd]
	lea r13, [rip + stbi__YCbCr_to_RGB_simd]
	lea r15, [rip + stbi__resample_row_hv_2_simd]
	mov rdi, rbx
	mov qword ptr [rbx], rax
	mov qword ptr [rbx + 18544], r12
	mov qword ptr [rbx + 18552], r13
	mov qword ptr [rbx + 18560], r15
	mov dword ptr [rbx + 18508], 4294967295
	mov byte ptr [rbx + 18472], -1
	call stbi__get_marker
	vmovdqu xmm0, xmmword ptr [rsp + 1136]
	mov rdi, rbx
	mov r14d, eax
	vmovdqu xmmword ptr [rsp + 1120], xmm0
	call qword ptr [rip + free_ptr]
	cmp r14b, -40
	jne .L4f809
	mov edi, 1
	mov esi, 18568
	call qword ptr [rip + calloc_ptr]
	test rax, rax
	je .L4f809
	lea rcx, [rsp + 928]
	mov rdi, rax
	xor esi, esi
	mov dword ptr [rsp + 936], 0
	mov qword ptr [rsp + 24], rax
	mov qword ptr [rax], rcx
	mov qword ptr [rax + 18544], r12
	mov qword ptr [rax + 18552], r13
	mov qword ptr [rax + 18560], r15
	xor r15d, r15d
	call stbi__decode_jpeg_header
	test eax, eax
	je .L4f4a6
	mov rbx, qword ptr [rsp + 24]
	mov rdi, rbx
	call stbi__get_marker
	lea rdx, [rbx + 6728]
	lea rcx, [rbx + 8]
	lea rsi, [rbx + 18080]
	mov qword ptr [rsp + 192], rdx
	lea rdx, [rbx + 8376]
	mov qword ptr [rsp + 48], rcx
	mov qword ptr [rsp + 32], rsi
	mov qword ptr [rsp + 320], rdx
.L4a82d:
	cmp al, -38
	je .L4a891
	mov r14, qword ptr [rsp + 24]
	movzx esi, al
	cmp esi, 220
	je .L4a85e
	cmp esi, 217
	je .L4f23c
	mov rdi, r14
	call stbi__process_marker
	test eax, eax
	jne .L4a885
	jmp .L4f4a6
.L4a85e:
	mov rdi, qword ptr [r14]
	call stbi__get16be
	mov rdi, qword ptr [r14]
	mov ebx, eax
	call stbi__get16be
	cmp ebx, 4
	jne .L4f442
	mov rcx, qword ptr [r14]
	cmp eax, dword ptr [rcx + 4]
	jne .L4f44b
.L4a885:
	mov rdi, qword ptr [rsp + 24]
	call stbi__get_marker
	jmp .L4a82d
.L4a891:
	mov r14, qword ptr [rsp + 24]
	mov rdi, qword ptr [r14]
	call stbi__get16be
	mov r15, qword ptr [r14]
	mov ebx, eax
	mov rax, qword ptr [r15 + 192]
	cmp rax, qword ptr [r15 + 200]
	jae .L4a8c3
	lea rcx, [rax + 1]
	mov qword ptr [r15 + 192], rcx
	movzx eax, byte ptr [rax]
	jmp .L4a930
.L4a8c3:
	cmp dword ptr [r15 + 48], 0
	je .L4f48d
	mov rdi, qword ptr [r15 + 40]
	mov edx, dword ptr [r15 + 52]
	lea r14, [r15 + 56]
	mov rsi, r14
	call qword ptr [r15 + 16]
	mov ecx, dword ptr [r15 + 192]
	sub ecx, dword ptr [r15 + 208]
	add dword ptr [r15 + 184], ecx
	test eax, eax
	je .L4a906
	movsxd rcx, eax
	movzx eax, byte ptr [r14]
	add rcx, r14
	jmp .L4a919
.L4a906:
	mov dword ptr [r15 + 48], 0
	lea rcx, [r15 + 57]
	mov byte ptr [r15 + 56], 0
	xor eax, eax
.L4a919:
	mov r14, qword ptr [rsp + 24]
	mov qword ptr [r15 + 200], rcx
	lea rcx, [r15 + 57]
	mov qword ptr [r15 + 192], rcx
.L4a930:
	movzx eax, al
	lea ecx, [rax - 5]
	mov dword ptr [r14 + 18516], eax
	cmp cl, -4
	jb .L4f498
	mov r14, qword ptr [r14]
	cmp dword ptr [r14 + 8], eax
	jl .L4f498
	lea eax, [rax + rax + 6]
	cmp ebx, eax
	jne .L4f454
	xor r13d, r13d
.L4a962:
	mov rax, qword ptr [r14 + 192]
	mov rcx, qword ptr [r14 + 200]
	cmp rax, rcx
	jae .L4a989
	lea rdx, [rax + 1]
	mov qword ptr [r14 + 192], rdx
	movzx r15d, byte ptr [rax]
	mov rax, rdx
	jmp .L4aa08
.L4a989:
	cmp dword ptr [r14 + 48], 0
	je .L4a9c7
	mov rdi, qword ptr [r14 + 40]
	mov edx, dword ptr [r14 + 52]
	lea rbx, [r14 + 56]
	mov rsi, rbx
	call qword ptr [r14 + 16]
	mov ecx, dword ptr [r14 + 192]
	sub ecx, dword ptr [r14 + 208]
	add dword ptr [r14 + 184], ecx
	test eax, eax
	je .L4a9cc
	movzx r15d, byte ptr [rbx]
	cdqe
	add rax, rbx
	jmp .L4a9e0
.L4a9c7:
	xor r15d, r15d
	jmp .L4aa08
.L4a9cc:
	mov dword ptr [r14 + 48], 0
	lea rax, [r14 + 57]
	mov byte ptr [r14 + 56], 0
	xor r15d, r15d
.L4a9e0:
	mov rcx, qword ptr [rsp + 24]
	lea rdx, [r14 + 57]
	mov qword ptr [r14 + 200], rax
	mov qword ptr [r14 + 192], rdx
	mov r14, qword ptr [rcx]
	mov rax, qword ptr [r14 + 192]
	mov rcx, qword ptr [r14 + 200]
.L4aa08:
	cmp rax, rcx
	jae .L4aa1d
	lea rcx, [rax + 1]
	mov qword ptr [r14 + 192], rcx
	movzx eax, byte ptr [rax]
	jmp .L4aa8c
.L4aa1d:
	cmp dword ptr [r14 + 48], 0
	je .L4aa5b
	mov rdi, qword ptr [r14 + 40]
	mov edx, dword ptr [r14 + 52]
	lea rbx, [r14 + 56]
	mov rsi, rbx
	call qword ptr [r14 + 16]
	mov ecx, dword ptr [r14 + 192]
	sub ecx, dword ptr [r14 + 208]
	add dword ptr [r14 + 184], ecx
	test eax, eax
	je .L4aa5f
	movsxd rcx, eax
	movzx eax, byte ptr [rbx]
	add rcx, rbx
	jmp .L4aa72
.L4aa5b:
	xor eax, eax
	jmp .L4aa8c
.L4aa5f:
	mov dword ptr [r14 + 48], 0
	lea rcx, [r14 + 57]
	mov byte ptr [r14 + 56], 0
	xor eax, eax
.L4aa72:
	mov rdx, qword ptr [rsp + 24]
	lea rsi, [r14 + 57]
	mov qword ptr [r14 + 200], rcx
	mov qword ptr [r14 + 192], rsi
	mov r14, qword ptr [rdx]
.L4aa8c:
	mov edx, dword ptr [r14 + 8]
	test edx, edx
	jle .L4aab5
	mov rdi, qword ptr [rsp + 32]
	movzx esi, r15b
	xor ecx, ecx
	nop
.L4aaa0:
	cmp dword ptr [rdi], esi
	je .L4aab7
	inc rcx
	add rdi, 96
	cmp rdx, rcx
	jne .L4aaa0
	jmp .L4f4a6
.L4aab5:
	xor ecx, ecx
.L4aab7:
	cmp ecx, edx
	je .L4f4a6
	mov rdi, qword ptr [rsp + 24]
	mov edx, ecx
	movzx eax, al
	mov esi, eax
	lea rdx, [rdx + 2*rdx]
	shr esi, 4
	shl rdx, 5
	mov dword ptr [rdi + rdx + 18096], esi
	cmp al, 63
	ja .L4d3e5
	and eax, 15
	mov dword ptr [rdi + rdx + 18100], eax
	cmp eax, 3
	ja .L4d3f1
	mov dword ptr [rdi + 4*r13 + 18520], ecx
	inc r13
	movsxd rax, dword ptr [rdi + 18516]
	cmp r13, rax
	jl .L4a962
	mov rax, qword ptr [r14 + 192]
	mov rcx, qword ptr [r14 + 200]
	cmp rax, rcx
	jae .L4ab39
	lea rsi, [rax + 1]
	mov qword ptr [r14 + 192], rsi
	movzx edx, byte ptr [rax]
	mov rax, rsi
	jmp .L4abb5
.L4ab39:
	cmp dword ptr [r14 + 48], 0
	je .L4ab76
	mov rdi, qword ptr [r14 + 40]
	mov edx, dword ptr [r14 + 52]
	lea rbx, [r14 + 56]
	mov rsi, rbx
	call qword ptr [r14 + 16]
	mov ecx, dword ptr [r14 + 192]
	sub ecx, dword ptr [r14 + 208]
	add dword ptr [r14 + 184], ecx
	test eax, eax
	je .L4ab7a
	movzx edx, byte ptr [rbx]
	cdqe
	add rax, rbx
	jmp .L4ab8d
.L4ab76:
	xor edx, edx
	jmp .L4abb5
.L4ab7a:
	mov dword ptr [r14 + 48], 0
	lea rax, [r14 + 57]
	mov byte ptr [r14 + 56], 0
	xor edx, edx
.L4ab8d:
	mov rcx, qword ptr [rsp + 24]
	lea rsi, [r14 + 57]
	mov qword ptr [r14 + 200], rax
	mov qword ptr [r14 + 192], rsi
	mov r14, qword ptr [rcx]
	mov rax, qword ptr [r14 + 192]
	mov rcx, qword ptr [r14 + 200]
.L4abb5:
	mov rsi, qword ptr [rsp + 24]
	movzx edx, dl
	mov dword ptr [rsi + 18484], edx
	cmp rax, rcx
	jae .L4abdb
	lea rsi, [rax + 1]
	mov qword ptr [r14 + 192], rsi
	movzx edx, byte ptr [rax]
	mov rax, rsi
	jmp .L4ac57
.L4abdb:
	cmp dword ptr [r14 + 48], 0
	je .L4ac18
	mov rdi, qword ptr [r14 + 40]
	mov edx, dword ptr [r14 + 52]
	lea rbx, [r14 + 56]
	mov rsi, rbx
	call qword ptr [r14 + 16]
	mov ecx, dword ptr [r14 + 192]
	sub ecx, dword ptr [r14 + 208]
	add dword ptr [r14 + 184], ecx
	test eax, eax
	je .L4ac1c
	movzx edx, byte ptr [rbx]
	cdqe
	add rax, rbx
	jmp .L4ac2f
.L4ac18:
	xor edx, edx
	jmp .L4ac57
.L4ac1c:
	mov dword ptr [r14 + 48], 0
	lea rax, [r14 + 57]
	mov byte ptr [r14 + 56], 0
	xor edx, edx
.L4ac2f:
	mov rcx, qword ptr [rsp + 24]
	lea rsi, [r14 + 57]
	mov qword ptr [r14 + 200], rax
	mov qword ptr [r14 + 192], rsi
	mov r14, qword ptr [rcx]
	mov rax, qword ptr [r14 + 192]
	mov rcx, qword ptr [r14 + 200]
.L4ac57:
	mov rsi, qword ptr [rsp + 24]
	movzx edx, dl
	mov dword ptr [rsi + 18488], edx
	cmp rax, rcx
	jae .L4ac7a
	lea rcx, [rax + 1]
	mov qword ptr [r14 + 192], rcx
	movzx eax, byte ptr [rax]
	jmp .L4ace1
.L4ac7a:
	cmp dword ptr [r14 + 48], 0
	je .L4acb8
	mov rdi, qword ptr [r14 + 40]
	mov edx, dword ptr [r14 + 52]
	lea rbx, [r14 + 56]
	mov rsi, rbx
	call qword ptr [r14 + 16]
	mov ecx, dword ptr [r14 + 192]
	sub ecx, dword ptr [r14 + 208]
	add dword ptr [r14 + 184], ecx
	test eax, eax
	je .L4acbc
	movsxd rcx, eax
	movzx eax, byte ptr [rbx]
	add rcx, rbx
	jmp .L4accf
.L4acb8:
	xor eax, eax
	jmp .L4ace1
.L4acbc:
	mov dword ptr [r14 + 48], 0
	lea rcx, [r14 + 57]
	mov byte ptr [r14 + 56], 0
	xor eax, eax
.L4accf:
	lea rdx, [r14 + 57]
	mov qword ptr [r14 + 200], rcx
	mov qword ptr [r14 + 192], rdx
.L4ace1:
	mov r14, qword ptr [rsp + 24]
	movzx edx, al
	mov ecx, edx
	and edx, 15
	shr ecx, 4
	mov dword ptr [r14 + 18492], ecx
	mov dword ptr [r14 + 18496], edx
	mov ecx, dword ptr [r14 + 18480]
	mov esi, dword ptr [r14 + 18484]
	test ecx, ecx
	je .L4ad44
	cmp esi, 63
	jg .L4fbc6
	mov edi, dword ptr [r14 + 18488]
	cmp edi, 63
	jg .L4fbc6
	cmp esi, edi
	jg .L4fbc6
	cmp al, -33
	ja .L4fbc6
	cmp edx, 13
	jbe .L4ad67
	jmp .L4fbc6
.L4ad44:
	test esi, esi
	jne .L4fbc6
	cmp al, 15
	ja .L4fbc6
	test edx, edx
	jne .L4fbc6
	mov dword ptr [r14 + 18488], 63
.L4ad67:
	mov eax, dword ptr [r14 + 18536]
	mov edx, dword ptr [r14 + 18516]
	mov esi, 2147483647
	mov qword ptr [r14 + 18464], 0
	mov dword ptr [r14 + 18476], 0
	mov dword ptr [r14 + 18392], 0
	mov dword ptr [r14 + 18296], 0
	mov dword ptr [r14 + 18200], 0
	mov dword ptr [r14 + 18104], 0
	mov byte ptr [r14 + 18472], -1
	test eax, eax
	cmove eax, esi
	mov dword ptr [r14 + 18540], eax
	mov dword ptr [r14 + 18500], 0
	test ecx, ecx
	je .L4ae52
	cmp edx, 1
	jne .L4aed4
	movsxd rax, dword ptr [r14 + 18520]
	mov qword ptr [rsp + 96], rax
	lea rax, [rax + 2*rax]
	shl rax, 5
	mov ecx, dword ptr [r14 + rax + 18112]
	add ecx, 7
	sar ecx, 3
	mov dword ptr [rsp + 216], ecx
	test ecx, ecx
	jle .L4bd9c
	mov rcx, qword ptr [rsp + 24]
	mov dword ptr [rsp + 480], 0
	mov edx, dword ptr [rcx + rax + 18108]
	lea rax, [rcx + rax + 18160]
	mov qword ptr [rsp + 136], rax
	add edx, 7
	sar edx, 3
	mov dword ptr [rsp + 160], edx
	jmp .L4b0e0
.L4ae52:
	cmp edx, 1
	jne .L4b9a1
	movsxd rax, dword ptr [r14 + 18520]
	mov ecx, 1
	mov qword ptr [rsp + 64], rax
	lea rax, [rax + 2*rax]
	shl rax, 5
	mov edx, dword ptr [r14 + rax + 18112]
	add edx, 7
	sar edx, 3
	mov dword ptr [rsp + 288], edx
	test edx, edx
	jle .L4bd94
	mov ecx, dword ptr [r14 + rax + 18108]
	lea r13, [r14 + rax + 18100]
	xor r14d, r14d
	lea rbx, [rsp + 576]
	mov dword ptr [rsp + 80], 0
	add ecx, 7
	sar ecx, 3
	lea rax, [8*rcx]
	mov qword ptr [rsp + 160], rcx
	mov qword ptr [rsp + 112], rax
	jmp .L4bc3d
.L4aed4:
	mov edx, dword ptr [r14 + 18068]
	test edx, edx
	jle .L4bd9c
	mov rcx, qword ptr [rsp + 24]
	mov dword ptr [rsp + 64], 0
	mov ecx, dword ptr [rcx + 18064]
.L4aef6:
	test ecx, ecx
	jle .L4b0ac
	mov r14, qword ptr [rsp + 24]
	xor r13d, r13d
.L4af06:
	mov edx, dword ptr [r14 + 18516]
	test edx, edx
	jle .L4afe8
	xor esi, esi
.L4af17:
	movsxd rbx, dword ptr [r14 + 4*rsi + 18520]
	lea rax, [rbx + 2*rbx]
	shl rax, 5
	mov ecx, dword ptr [r14 + rax + 18088]
	test ecx, ecx
	jle .L4afd2
	lea r12, [r14 + rax + 18088]
	mov eax, dword ptr [r14 + rax + 18084]
	xor r15d, r15d
	mov qword ptr [rsp + 112], rsi
	jmp .L4af59
.L4af51:
	inc r15d
	cmp r15d, ecx
	jge .L4afc6
.L4af59:
	test eax, eax
	jle .L4af51
	xor r14d, r14d
.L4af60:
	mov ecx, dword ptr [r12]
	imul ecx, dword ptr [rsp + 64]
	imul eax, r13d
	movsxd rdx, dword ptr [r12 + 8]
	mov rdi, qword ptr [rsp + 24]
	add eax, r14d
	add ecx, r15d
	imul ecx, dword ptr [r12 + 80]
	add eax, ecx
	mov ecx, ebx
	shl eax, 6
	movsxd rsi, eax
	imul rax, rdx, 1680
	add rsi, rsi
	add rsi, qword ptr [r12 + 72]
	lea rdx, [rdi + rax + 8]
	call stbi__jpeg_decode_block_prog_dc
	test eax, eax
	je .L4f4a6
	mov eax, dword ptr [r12 - 4]
	inc r14d
	cmp r14d, eax
	jl .L4af60
	mov ecx, dword ptr [r12]
	mov r14, qword ptr [rsp + 24]
	jmp .L4af51
.L4afc6:
	mov edx, dword ptr [r14 + 18516]
	mov rsi, qword ptr [rsp + 112]
.L4afd2:
	inc rsi
	movsxd rax, edx
	cmp rsi, rax
	jl .L4af17
	mov eax, dword ptr [r14 + 18540]
.L4afe8:
	lea ecx, [rax - 1]
	mov dword ptr [r14 + 18540], ecx
	cmp eax, 1
	mov eax, ecx
	jg .L4b092
	cmp dword ptr [r14 + 18468], 23
	jg .L4b00f
	mov rdi, r14
	call stbi__grow_buffer_unsafe
.L4b00f:
	movzx eax, byte ptr [r14 + 18472]
	mov ecx, eax
	and cl, -8
	cmp cl, -48
	jne .L4bda9
	mov qword ptr [r14 + 18464], 0
	mov dword ptr [r14 + 18476], 0
	mov dword ptr [r14 + 18392], 0
	mov dword ptr [r14 + 18296], 0
	mov dword ptr [r14 + 18200], 0
	mov dword ptr [r14 + 18104], 0
	mov byte ptr [r14 + 18472], -1
	mov ecx, 2147483647
	mov eax, dword ptr [r14 + 18536]
	test eax, eax
	cmove eax, ecx
	mov dword ptr [r14 + 18540], eax
	mov dword ptr [r14 + 18500], 0
.L4b092:
	mov ecx, dword ptr [r14 + 18064]
	inc r13d
	cmp r13d, ecx
	jl .L4af06
	mov edx, dword ptr [r14 + 18068]
.L4b0ac:
	mov esi, dword ptr [rsp + 64]
	inc esi
	mov dword ptr [rsp + 64], esi
	cmp esi, edx
	jl .L4aef6
	jmp .L4bd9c
.L4b0c3:
	mov eax, dword ptr [rsp + 480]
	inc eax
	mov dword ptr [rsp + 480], eax
	cmp eax, dword ptr [rsp + 216]
	je .L4bd9c
.L4b0e0:
	cmp dword ptr [rsp + 160], 0
	mov r14, qword ptr [rsp + 24]
	jle .L4b0c3
	mov dword ptr [rsp + 112], 0
	jmp .L4b10c
.L4b0f9:
	mov eax, dword ptr [rsp + 112]
	inc eax
	mov dword ptr [rsp + 112], eax
	cmp eax, dword ptr [rsp + 160]
	je .L4b0c3
.L4b10c:
	cmp dword ptr [r14 + 18476], 0
	je .L4b1cf
.L4b11a:
	mov r14, qword ptr [rsp + 24]
	mov eax, dword ptr [r14 + 18540]
	lea ecx, [rax - 1]
	mov dword ptr [r14 + 18540], ecx
	cmp eax, 1
	jg .L4b0f9
	cmp dword ptr [r14 + 18468], 23
	jg .L4b147
	mov rdi, r14
	call stbi__grow_buffer_unsafe
.L4b147:
	movzx eax, byte ptr [r14 + 18472]
	mov ecx, eax
	and cl, -8
	cmp cl, -48
	jne .L4bda9
	mov qword ptr [r14 + 18464], 0
	mov dword ptr [r14 + 18476], 0
	mov dword ptr [r14 + 18392], 0
	mov dword ptr [r14 + 18296], 0
	mov dword ptr [r14 + 18200], 0
	mov dword ptr [r14 + 18104], 0
	mov byte ptr [r14 + 18472], -1
	mov ecx, 2147483647
	mov eax, dword ptr [r14 + 18536]
	test eax, eax
	cmove eax, ecx
	mov dword ptr [r14 + 18540], eax
	mov dword ptr [r14 + 18500], 0
	jmp .L4b0f9
.L4b1cf:
	mov rcx, qword ptr [rsp + 136]
	mov rdi, qword ptr [rsp + 24]
	mov eax, dword ptr [rcx + 8]
	imul eax, dword ptr [rsp + 480]
	movsxd r13, dword ptr [rdi + 18484]
	add eax, dword ptr [rsp + 112]
	shl eax, 6
	movsxd r11, eax
	add r11, r11
	add r11, qword ptr [rcx]
	test r13, r13
	je .L4b314
	movsxd rax, dword ptr [rcx - 60]
	mov ebx, dword ptr [rdi + 18496]
	mov edx, dword ptr [rdi + 18500]
	mov qword ptr [rsp + 64], r11
	imul r12, rax, 1680
	cmp dword ptr [rdi + 18492], 0
	lea rcx, [rdi + r12 + 6728]
	mov qword ptr [rsp + 432], r12
	mov qword ptr [rsp + 288], rcx
	je .L4b33e
	test edx, edx
	je .L4b353
	dec edx
	mov dword ptr [rdi + 18500], edx
	cmp r13d, dword ptr [rdi + 18488]
	jg .L4b11a
	mov eax, 65536
	shlx ebx, eax, ebx
	sar ebx, 16
	mov r14d, ebx
	neg r14d
	jmp .L4b292
.L4b27a:
	movsxd rcx, dword ptr [r12 + 18488]
	lea rax, [r13 + 1]
	cmp r13, rcx
	mov r13, rax
	jge .L4b11a
.L4b292:
	lea rax, [rip + data_dcce0]
	mov r12, qword ptr [rsp + 24]
	movzx r15d, byte ptr [r13 + rax]
	cmp word ptr [r11 + 2*r15], 0
	je .L4b27a
	mov eax, dword ptr [r12 + 18468]
	test eax, eax
	jg .L4b2d1
	mov rdi, r12
	call stbi__grow_buffer_unsafe
	mov r11, qword ptr [rsp + 64]
	mov eax, dword ptr [r12 + 18468]
	test eax, eax
	jle .L4b27a
.L4b2d1:
	mov ecx, dword ptr [r12 + 18464]
	dec eax
	lea edx, [rcx + rcx]
	mov dword ptr [r12 + 18464], edx
	mov dword ptr [r12 + 18468], eax
	test ecx, ecx
	jns .L4b27a
	movsx eax, word ptr [r11 + 2*r15]
	test ebx, eax
	jne .L4b27a
	test ax, ax
	mov ecx, r14d
	cmovg ecx, ebx
	add ecx, eax
	mov word ptr [r11 + 2*r15], cx
	jmp .L4b27a
.L4b314:
	movsxd rax, dword ptr [rcx - 64]
	mov rsi, r11
	mov rcx, qword ptr [rsp + 96]
	imul rax, rax, 1680
	lea rdx, [rdi + rax + 8]
	call stbi__jpeg_decode_block_prog_dc
	test eax, eax
	jne .L4b11a
	jmp .L4f4a6
.L4b33e:
	test edx, edx
	je .L4b682
.L4b346:
	dec edx
	mov dword ptr [rdi + 18500], edx
	jmp .L4b11a
.L4b353:
	mov eax, 65536
	mov rcx, qword ptr [rsp + 320]
	shlx eax, eax, ebx
	sar eax, 16
	mov dword ptr [rsp + 80], eax
	neg eax
	mov dword ptr [rsp + 104], eax
	mov eax, dword ptr [rdi + 18468]
	lea rbx, [rcx + r12]
	mov qword ptr [rsp + 184], rbx
	jmp .L4b3ae
.L4b386:
	mov edx, dword ptr [rsp + 144]
	inc r13d
	mov word ptr [r11 + 2*rbx], dx
.L4b395:
	mov r12, qword ptr [rsp + 432]
.L4b39d:
	mov rbx, qword ptr [rsp + 184]
	cmp r13d, ecx
	jg .L4b11a
.L4b3ae:
	mov r14, qword ptr [rsp + 24]
	cmp eax, 15
	jg .L4b3c5
	mov rdi, r14
	call stbi__grow_buffer_unsafe
	mov r11, qword ptr [rsp + 64]
.L4b3c5:
	mov ecx, dword ptr [r14 + 18464]
	mov rdx, qword ptr [rsp + 288]
	mov eax, ecx
	shr eax, 23
	movzx edx, byte ptr [rdx + rax]
	cmp rdx, 255
	je .L4b416
	lea rax, [r14 + r12]
	movzx esi, byte ptr [rdx + rax + 8008]
	mov eax, dword ptr [r14 + 18468]
	sub eax, esi
	jl .L4f81d
	shlx ecx, ecx, esi
	mov dword ptr [r14 + 18464], ecx
	mov dword ptr [r14 + 18468], eax
	jmp .L4b485
.L4b416:
	mov eax, ecx
	xor edx, edx
	shr eax, 16
.L4b41d:
	mov rsi, rdx
	inc rdx
	cmp eax, dword ptr [rbx + 4*rsi - 68]
	jae .L4b41d
	mov eax, dword ptr [r14 + 18468]
	cmp edx, 8
	je .L4fbd2
	lea rsi, [rdx + 9]
	cmp eax, esi
	jl .L4f81d
	mov dil, 23
	lea r8, [rip + data_dd130]
	sub dil, dl
	shrx edi, ecx, edi
	and edi, dword ptr [r8 + 4*rdx + 36]
	add edi, dword ptr [rbx + 4*rdx]
	cmp edi, 255
	ja .L4f81d
	sub eax, edx
	shlx ecx, ecx, esi
	mov edx, edi
	add eax, -9
	mov dword ptr [r14 + 18468], eax
	mov dword ptr [r14 + 18464], ecx
.L4b485:
	lea rsi, [r14 + r12]
	movzx edx, byte ptr [rdx + rsi + 7752]
	mov ebx, edx
	mov esi, edx
	and esi, 15
	shr ebx, 4
	cmp esi, 1
	je .L4b4ea
	test esi, esi
	jne .L4f81d
	mov r14d, 15
	mov dword ptr [rsp + 144], 0
	cmp dl, -17
	ja .L4b4e0
	mov rsi, qword ptr [rsp + 24]
	mov ecx, 4294967295
	mov r14d, 64
	shlx ecx, ecx, ebx
	not ecx
	mov dword ptr [rsi + 18500], ecx
	cmp dl, 16
	jae .L4b541
.L4b4e0:
	mov rcx, qword ptr [rsp + 24]
	jmp .L4b5c5
.L4b4ea:
	test eax, eax
	jg .L4b511
	mov rdi, r14
	call stbi__grow_buffer_unsafe
	mov eax, dword ptr [r14 + 18468]
	test eax, eax
	jle .L4b5af
	mov ecx, dword ptr [r14 + 18464]
	mov r11, qword ptr [rsp + 64]
.L4b511:
	dec eax
	test ecx, ecx
	lea edx, [rcx + rcx]
	mov ecx, dword ptr [rsp + 104]
	cmovs ecx, dword ptr [rsp + 80]
	mov dword ptr [r14 + 18464], edx
	mov dword ptr [r14 + 18468], eax
	mov dword ptr [rsp + 144], ecx
	mov rcx, r14
	mov r14d, ebx
	jmp .L4b5c5
.L4b541:
	cmp eax, ebx
	jge .L4b55e
	mov r15, qword ptr [rsp + 24]
	mov rdi, r15
	call stbi__grow_buffer_unsafe
	mov r11, qword ptr [rsp + 64]
	mov eax, dword ptr [r15 + 18468]
.L4b55e:
	mov edx, eax
	mov esi, 0
	mov dword ptr [rsp + 144], 0
	sub edx, ebx
	jl .L4b5a2
	mov rdi, qword ptr [rsp + 24]
	lea rax, [rip + data_dd130]
	mov ecx, ebx
	mov eax, dword ptr [rax + 4*rbx]
	mov esi, dword ptr [rdi + 18464]
	rol esi, cl
	andn ecx, eax, esi
	and esi, eax
	mov eax, edx
	mov dword ptr [rdi + 18464], ecx
	mov dword ptr [rdi + 18468], edx
.L4b5a2:
	mov rcx, qword ptr [rsp + 24]
	add dword ptr [rcx + 18500], esi
	jmp .L4b5c5
.L4b5af:
	mov edx, dword ptr [rsp + 104]
	mov r11, qword ptr [rsp + 64]
	mov rcx, r14
	mov r14d, ebx
	mov dword ptr [rsp + 144], edx
.L4b5c5:
	mov ecx, dword ptr [rcx + 18488]
	cmp r13d, ecx
	jg .L4b39d
	movsxd r13, r13d
	lea r12, [rip + data_dcce0]
	jmp .L4b605
.L4b5e0:
	add ecx, dword ptr [rsp + 80]
.L4b5e4:
	mov word ptr [r11 + 2*rbx], cx
.L4b5e9:
	mov rcx, qword ptr [rsp + 24]
	inc r13
	lea rdx, [r13 - 1]
	movsxd rcx, dword ptr [rcx + 18488]
	cmp rdx, rcx
	jge .L4b395
.L4b605:
	movzx ebx, byte ptr [r13 + r12]
	cmp word ptr [r11 + 2*rbx], 0
	je .L4b671
	test eax, eax
	jg .L4b634
	mov r15, qword ptr [rsp + 24]
	mov rdi, r15
	call stbi__grow_buffer_unsafe
	mov r11, qword ptr [rsp + 64]
	mov eax, dword ptr [r15 + 18468]
	test eax, eax
	jle .L4b5e9
.L4b634:
	mov rsi, qword ptr [rsp + 24]
	dec eax
	mov ecx, dword ptr [rsi + 18464]
	lea edx, [rcx + rcx]
	mov dword ptr [rsi + 18464], edx
	mov dword ptr [rsi + 18468], eax
	test ecx, ecx
	jns .L4b5e9
	movsx ecx, word ptr [r11 + 2*rbx]
	test dword ptr [rsp + 80], ecx
	jne .L4b5e9
	test cx, cx
	jg .L4b5e0
	sub ecx, dword ptr [rsp + 80]
	jmp .L4b5e4
.L4b671:
	test r14d, r14d
	je .L4b386
	dec r14d
	jmp .L4b5e9
.L4b682:
	shl rax, 10
	mov rcx, qword ptr [rsp + 320]
	mov dword ptr [rsp + 80], ebx
	lea r15, [rdi + rax + 13960]
	mov eax, dword ptr [rdi + 18468]
	mov qword ptr [rsp + 144], r15
	lea r14, [rcx + r12]
	jmp .L4b6df
.L4b6ae:
	and edx, eax
	mov eax, esi
	add edx, ecx
.L4b6b4:
	mov ebx, dword ptr [rsp + 80]
	mov r9, qword ptr [rsp + 24]
	inc r13d
	shlx ecx, edx, ebx
	mov word ptr [r11 + 2*r15], cx
.L4b6ca:
	mov r15, qword ptr [rsp + 144]
	cmp r13d, dword ptr [r9 + 18488]
	jg .L4b11a
.L4b6df:
	cmp eax, 15
	jg .L4b6f3
	mov rdi, qword ptr [rsp + 24]
	call stbi__grow_buffer_unsafe
	mov r11, qword ptr [rsp + 64]
.L4b6f3:
	mov r9, qword ptr [rsp + 24]
	mov ecx, dword ptr [r9 + 18464]
	mov eax, ecx
	shr eax, 23
	movsx edx, word ptr [r15 + 2*rax]
	test edx, edx
	je .L4b773
	mov eax, dword ptr [r9 + 18468]
	mov esi, edx
	lea r10, [rip + data_dcce0]
	and esi, 15
	sub eax, esi
	jl .L4f81d
	mov edi, 1028
	movsxd r8, r13d
	shlx ecx, ecx, esi
	bextr edi, edx, edi
	mov dword ptr [r9 + 18464], ecx
	shr edx, 8
	mov dword ptr [r9 + 18468], eax
	add r8, rdi
	shlx edx, edx, ebx
	movzx ecx, byte ptr [r10 + r8]
	lea r13d, [r8 + 1]
	mov word ptr [r11 + 2*rcx], dx
	cmp r13d, dword ptr [r9 + 18488]
	jle .L4b6df
	jmp .L4b11a
.L4b773:
	cmp dword ptr [r9 + 18468], 15
	lea r15, [rip + data_dcce0]
	jg .L4b7a1
	mov rbx, qword ptr [rsp + 24]
	mov rdi, rbx
	call stbi__grow_buffer_unsafe
	mov ecx, dword ptr [rbx + 18464]
	mov r11, qword ptr [rsp + 64]
	mov eax, ecx
	shr eax, 23
.L4b7a1:
	mov rdx, qword ptr [rsp + 288]
	movzx edx, byte ptr [rdx + rax]
	cmp rdx, 255
	je .L4b7eb
	mov r8, qword ptr [rsp + 24]
	lea rax, [r8 + r12]
	movzx esi, byte ptr [rdx + rax + 8008]
	mov eax, dword ptr [r8 + 18468]
	sub eax, esi
	jl .L4f81d
	shlx ecx, ecx, esi
	mov dword ptr [r8 + 18464], ecx
	mov dword ptr [r8 + 18468], eax
	jmp .L4b865
.L4b7eb:
	mov eax, ecx
	xor edx, edx
	shr eax, 16
.L4b7f2:
	mov rsi, rdx
	inc rdx
	cmp eax, dword ptr [r14 + 4*rsi - 68]
	jae .L4b7f2
	mov rax, qword ptr [rsp + 24]
	mov eax, dword ptr [rax + 18468]
	cmp edx, 8
	je .L4fcc5
	lea rsi, [rdx + 9]
	cmp eax, esi
	jl .L4f81d
	mov dil, 23
	lea r8, [rip + data_dd130]
	sub dil, dl
	shrx edi, ecx, edi
	and edi, dword ptr [r8 + 4*rdx + 36]
	add edi, dword ptr [r14 + 4*rdx]
	cmp edi, 255
	ja .L4f81d
	mov r8, qword ptr [rsp + 24]
	sub eax, edx
	shlx ecx, ecx, esi
	mov edx, edi
	add eax, -9
	mov dword ptr [r8 + 18468], eax
	mov dword ptr [r8 + 18464], ecx
.L4b865:
	lea rcx, [r8 + r12]
	movzx ecx, byte ptr [rdx + rcx + 7752]
	mov ebx, ecx
	mov esi, ecx
	and ebx, 15
	shr esi, 4
	test ebx, ebx
	je .L4b90a
	mov ecx, esi
	movsxd r13, r13d
	add r13, rcx
	movzx r15d, byte ptr [r15 + r13]
	cmp eax, ebx
	jge .L4b8b6
	mov r12, qword ptr [rsp + 24]
	mov rdi, r12
	call stbi__grow_buffer_unsafe
	mov eax, dword ptr [r12 + 18468]
	mov r11, qword ptr [rsp + 64]
	mov r12, qword ptr [rsp + 432]
.L4b8b6:
	mov esi, eax
	xor edx, edx
	sub esi, ebx
	jl .L4b6b4
	mov r8, qword ptr [rsp + 24]
	lea rax, [rip + data_dd130]
	mov ecx, ebx
	mov eax, dword ptr [rax + 4*rbx]
	mov edi, dword ptr [r8 + 18464]
	mov edx, edi
	rol edx, cl
	andn ecx, eax, edx
	mov dword ptr [r8 + 18464], ecx
	xor ecx, ecx
	mov dword ptr [r8 + 18468], esi
	test edi, edi
	js .L4b6ae
	lea rcx, [rip + data_dd180]
	mov ecx, dword ptr [rcx + 4*rbx]
	jmp .L4b6ae
.L4b90a:
	cmp cl, -17
	jbe .L4b921
	mov r9, qword ptr [rsp + 24]
	mov ebx, dword ptr [rsp + 80]
	add r13d, 16
	jmp .L4b6ca
.L4b921:
	mov rdi, qword ptr [rsp + 24]
	mov edx, 1
	shlx edx, edx, esi
	mov dword ptr [rdi + 18500], edx
	cmp cl, 16
	jb .L4b346
	mov r14, rsi
	cmp eax, r14d
	jge .L4b95a
	mov rbx, qword ptr [rsp + 24]
	mov rdi, rbx
	call stbi__grow_buffer_unsafe
	mov eax, dword ptr [rbx + 18468]
.L4b95a:
	xor edx, edx
	sub eax, r14d
	jl .L4b991
	mov rdi, qword ptr [rsp + 24]
	mov rsi, r14
	mov ecx, esi
	mov edx, dword ptr [rdi + 18464]
	rol edx, cl
	lea rcx, [rip + data_dd130]
	mov ecx, dword ptr [rcx + 4*r14]
	andn esi, ecx, edx
	and edx, ecx
	mov dword ptr [rdi + 18464], esi
	mov dword ptr [rdi + 18468], eax
.L4b991:
	mov rdi, qword ptr [rsp + 24]
	add edx, dword ptr [rdi + 18500]
	jmp .L4b346
.L4b9a1:
	mov edx, dword ptr [r14 + 18068]
	mov ecx, 1
	test edx, edx
	jle .L4bd94
	mov ecx, dword ptr [r14 + 18064]
	lea r13, [rsp + 576]
	mov dword ptr [rsp + 80], 0
.L4b9cc:
	test ecx, ecx
	jle .L4bc0a
	mov dword ptr [rsp + 160], 0
.L4b9df:
	mov ecx, dword ptr [r14 + 18516]
	test ecx, ecx
	jle .L4bb31
	xor esi, esi
.L4b9f0:
	movsxd rax, dword ptr [r14 + 4*rsi + 18520]
	lea rdx, [rax + 2*rax]
	mov qword ptr [rsp + 112], rax
	shl rdx, 5
	mov eax, dword ptr [r14 + rdx + 18088]
	test eax, eax
	jle .L4bb1b
	mov r12d, dword ptr [r14 + rdx + 18084]
	lea r15, [r14 + rdx + 18088]
	mov qword ptr [rsp + 288], rsi
	mov dword ptr [rsp + 64], 0
	jmp .L4ba49
.L4ba37:
	mov ecx, dword ptr [rsp + 64]
	inc ecx
	mov dword ptr [rsp + 64], ecx
	cmp ecx, eax
	jge .L4bb0c
.L4ba49:
	test r12d, r12d
	jle .L4ba37
	xor r14d, r14d
.L4ba51:
	movsxd rcx, dword ptr [r15 + 8]
	movsxd rax, dword ptr [r15 + 12]
	mov rdi, qword ptr [rsp + 24]
	mov ebx, dword ptr [r15]
	mov rsi, r13
	mov r9, qword ptr [rsp + 112]
	imul rdx, rcx, 1680
	imul rcx, rax, 1680
	shl rax, 10
	add rdx, qword ptr [rsp + 48]
	add rcx, qword ptr [rsp + 192]
	lea r8, [rdi + rax + 13960]
	movsxd rax, dword ptr [r15 + 4]
	shl rax, 7
	lea rax, [rdi + rax + 13448]
	mov qword ptr [rsp], rax
	call stbi__jpeg_decode_block
	test eax, eax
	je .L4bd92
	imul ebx, dword ptr [rsp + 80]
	mov esi, dword ptr [r15 + 28]
	imul r12d, dword ptr [rsp + 160]
	mov rdx, r13
	add ebx, dword ptr [rsp + 64]
	add r12d, r14d
	imul ebx, esi
	shl r12d, 3
	movsxd rdi, r12d
	shl ebx, 3
	movsxd rax, ebx
	add rax, qword ptr [r15 + 40]
	mov rbx, qword ptr [rsp + 24]
	add rdi, rax
	call qword ptr [rbx + 18544]
	mov r12d, dword ptr [r15 - 4]
	inc r14d
	cmp r14d, r12d
	jl .L4ba51
	mov eax, dword ptr [r15]
	mov r14, qword ptr [rsp + 24]
	jmp .L4ba37
.L4bb0c:
	mov ecx, dword ptr [r14 + 18516]
	mov rsi, qword ptr [rsp + 288]
.L4bb1b:
	inc rsi
	movsxd rax, ecx
	cmp rsi, rax
	jl .L4b9f0
	mov eax, dword ptr [r14 + 18540]
.L4bb31:
	lea ecx, [rax - 1]
	mov dword ptr [r14 + 18540], ecx
	cmp eax, 1
	mov eax, ecx
	jg .L4bbe4
	cmp dword ptr [r14 + 18468], 23
	jg .L4bb58
	mov rdi, r14
	call stbi__grow_buffer_unsafe
.L4bb58:
	movzx eax, byte ptr [r14 + 18472]
	and al, -8
	cmp al, -48
	jne .L4bc1c
	mov r14, qword ptr [rsp + 24]
	mov ecx, 2147483647
	lea r13, [rsp + 576]
	mov qword ptr [r14 + 18464], 0
	mov dword ptr [r14 + 18476], 0
	mov dword ptr [r14 + 18392], 0
	mov dword ptr [r14 + 18296], 0
	mov dword ptr [r14 + 18200], 0
	mov dword ptr [r14 + 18104], 0
	mov byte ptr [r14 + 18472], -1
	mov eax, dword ptr [r14 + 18536]
	test eax, eax
	cmove eax, ecx
	mov dword ptr [r14 + 18540], eax
	mov dword ptr [r14 + 18500], 0
.L4bbe4:
	mov edx, dword ptr [rsp + 160]
	mov ecx, dword ptr [r14 + 18064]
	inc edx
	mov dword ptr [rsp + 160], edx
	cmp edx, ecx
	jl .L4b9df
	mov edx, dword ptr [r14 + 18068]
.L4bc0a:
	mov esi, dword ptr [rsp + 80]
	inc esi
	mov dword ptr [rsp + 80], esi
	cmp esi, edx
	jl .L4b9cc
.L4bc1c:
	mov ecx, 1
	jmp .L4bd94
.L4bc26:
	mov eax, dword ptr [rsp + 80]
	add r14d, 8
	inc eax
	mov dword ptr [rsp + 80], eax
	cmp eax, dword ptr [rsp + 288]
	je .L4bc1c
.L4bc3d:
	cmp dword ptr [rsp + 160], 0
	jle .L4bc26
	xor r12d, r12d
	jmp .L4bc5f
.L4bc4c:
	add r12, 8
	lea rbx, [rsp + 576]
	cmp qword ptr [rsp + 112], r12
	je .L4bc26
.L4bc5f:
	movsxd rcx, dword ptr [r13 - 4]
	movsxd rax, dword ptr [r13]
	mov r15, qword ptr [rsp + 24]
	mov rsi, rbx
	mov r9, qword ptr [rsp + 64]
	imul rdx, rcx, 1680
	imul rcx, rax, 1680
	shl rax, 10
	add rdx, qword ptr [rsp + 48]
	add rcx, qword ptr [rsp + 192]
	mov rdi, r15
	lea r8, [r15 + rax + 13960]
	movsxd rax, dword ptr [r13 - 8]
	shl rax, 7
	lea rax, [r15 + rax + 13448]
	mov qword ptr [rsp], rax
	call stbi__jpeg_decode_block
	test eax, eax
	je .L4bd92
	mov esi, dword ptr [r13 + 16]
	mov eax, r14d
	mov rdx, rbx
	imul eax, esi
	movsxd rdi, eax
	add rdi, qword ptr [r13 + 28]
	add rdi, r12
	call qword ptr [r15 + 18544]
	mov eax, dword ptr [r15 + 18540]
	lea ecx, [rax - 1]
	mov dword ptr [r15 + 18540], ecx
	cmp eax, 1
	jg .L4bc4c
	mov r15, qword ptr [rsp + 24]
	cmp dword ptr [r15 + 18468], 23
	jg .L4bd0e
	mov rdi, r15
	call stbi__grow_buffer_unsafe
.L4bd0e:
	movzx eax, byte ptr [r15 + 18472]
	and al, -8
	cmp al, -48
	jne .L4bc1c
	mov qword ptr [r15 + 18464], 0
	mov dword ptr [r15 + 18476], 0
	mov dword ptr [r15 + 18392], 0
	mov dword ptr [r15 + 18296], 0
	mov dword ptr [r15 + 18200], 0
	mov dword ptr [r15 + 18104], 0
	mov byte ptr [r15 + 18472], -1
	mov ecx, 2147483647
	mov eax, dword ptr [r15 + 18536]
	test eax, eax
	cmove eax, ecx
	mov dword ptr [r15 + 18540], eax
	mov dword ptr [r15 + 18500], 0
	jmp .L4bc4c
.L4bd92:
	xor ecx, ecx
.L4bd94:
	test ecx, ecx
	je .L4f4a6
.L4bd9c:
	mov r14, qword ptr [rsp + 24]
	movzx eax, byte ptr [r14 + 18472]
.L4bda9:
	cmp al, -1
	jne .L4bf5f
	jmp .L4bf23
.L4bdb6:
	mov r14, qword ptr [r14]
	mov rax, qword ptr [r14 + 192]
	cmp rax, qword ptr [r14 + 200]
	jae .L4bdd9
	lea rcx, [rax + 1]
	mov qword ptr [r14 + 192], rcx
	movzx eax, byte ptr [rax]
	jmp .L4be40
.L4bdd9:
	cmp dword ptr [r14 + 48], 0
	je .L4be17
	mov rdi, qword ptr [r14 + 40]
	mov edx, dword ptr [r14 + 52]
	lea rbx, [r14 + 56]
	mov rsi, rbx
	call qword ptr [r14 + 16]
	mov ecx, dword ptr [r14 + 192]
	sub ecx, dword ptr [r14 + 208]
	add dword ptr [r14 + 184], ecx
	test eax, eax
	je .L4be1b
	movsxd rcx, eax
	movzx eax, byte ptr [rbx]
	add rcx, rbx
	jmp .L4be2e
.L4be17:
	xor eax, eax
	jmp .L4be40
.L4be1b:
	mov dword ptr [r14 + 48], 0
	lea rcx, [r14 + 57]
	mov byte ptr [r14 + 56], 0
	xor eax, eax
.L4be2e:
	lea rdx, [r14 + 57]
	mov qword ptr [r14 + 200], rcx
	mov qword ptr [r14 + 192], rdx
.L4be40:
	mov r14, qword ptr [rsp + 24]
	jmp .L4be66
.L4be47:
	lea rcx, [rax + 1]
	mov qword ptr [r14 + 192], rcx
	movzx eax, byte ptr [rax]
.L4be55:
	mov r14, qword ptr [rsp + 24]
	lea ecx, [rax - 1]
	cmp cl, -3
	jbe .L4bf58
.L4be66:
	cmp al, -1
	jne .L4bf23
	mov rbx, qword ptr [r14]
	cmp qword ptr [rbx + 16], 0
	je .L4be8d
	mov rdi, qword ptr [rbx + 40]
	call qword ptr [rbx + 32]
	test eax, eax
	je .L4bea1
	cmp dword ptr [rbx + 48], 0
	je .L4bf56
.L4be8d:
	mov rax, qword ptr [rbx + 192]
	cmp rax, qword ptr [rbx + 200]
	jae .L4bf56
.L4bea1:
	mov r14, qword ptr [r14]
	mov rax, qword ptr [r14 + 192]
	cmp rax, qword ptr [r14 + 200]
	jb .L4be47
	cmp dword ptr [r14 + 48], 0
	je .L4bef2
	mov rdi, qword ptr [r14 + 40]
	mov edx, dword ptr [r14 + 52]
	lea rbx, [r14 + 56]
	mov rsi, rbx
	call qword ptr [r14 + 16]
	mov ecx, dword ptr [r14 + 192]
	sub ecx, dword ptr [r14 + 208]
	add dword ptr [r14 + 184], ecx
	test eax, eax
	je .L4bef9
	movsxd rcx, eax
	movzx eax, byte ptr [rbx]
	add rcx, rbx
	jmp .L4bf0c
.L4bef2:
	xor eax, eax
	jmp .L4be55
.L4bef9:
	mov dword ptr [r14 + 48], 0
	lea rcx, [r14 + 57]
	mov byte ptr [r14 + 56], 0
	xor eax, eax
.L4bf0c:
	lea rdx, [r14 + 57]
	mov qword ptr [r14 + 200], rcx
	mov qword ptr [r14 + 192], rdx
	jmp .L4be55
.L4bf23:
	mov rbx, qword ptr [r14]
	cmp qword ptr [rbx + 16], 0
	je .L4bf42
	mov rdi, qword ptr [rbx + 40]
	call qword ptr [rbx + 32]
	test eax, eax
	je .L4bdb6
	cmp dword ptr [rbx + 48], 0
	je .L4bf56
.L4bf42:
	mov rax, qword ptr [rbx + 192]
	cmp rax, qword ptr [rbx + 200]
	jb .L4bdb6
.L4bf56:
	mov al, -1
.L4bf58:
	mov byte ptr [r14 + 18472], al
.L4bf5f:
	mov rdi, r14
	call stbi__get_marker
	mov ecx, eax
	mov r15d, 1
	and cl, -8
	cmp cl, -48
	jne .L4a82d
	jmp .L4a885
.L4bf80:
	mov rdi, qword ptr [rsp + 600]
	vpxor xmm0, xmm0, xmm0
	mov r12d, 8
	xor r14d, r14d
	jmp .L4bfca
.L4bf97:
	cmp eax, 16
	jne .L4f809
	mov rbx, qword ptr [rsp + 576]
	mov r14, qword ptr [rsp + 600]
	mov r12d, 16
	mov r15d, dword ptr [rbx + 12]
	cmp r15d, 4
	jne .L4cb6e
.L4bfc4:
	vmovq xmm0, qword ptr [rbx]
	xor edi, edi
.L4bfca:
	vmovdqa xmmword ptr [rsp + 32], xmm0
	mov rbx, qword ptr [rip + free_ptr]
	call rbx
	mov rdi, qword ptr [rsp + 592]
	call rbx
	mov rdi, qword ptr [rsp + 584]
	call rbx
	test r14, r14
	je .L4f809
	cmp r12d, 8
	jne .L4c009
	mov r12d, dword ptr [rsp + 256]
	jmp .L4d4fe
.L4c009:
	vmovdqa xmm0, xmmword ptr [rsp + 32]
	vpextrd r15d, xmm0, 1
	vmovd ecx, xmm0
	mov eax, r15d
	or eax, ecx
	js .L4f809
	test r15d, r15d
	je .L4d333
	mov eax, 2147483647
	xor edx, edx
	div r15d
	cmp eax, ecx
	jl .L4f809
	imul r15d, ecx
	cmp r15d, 536870911
	jbe .L4d336
	jmp .L4f809
.L4c055:
	mov qword ptr [rsp + 24], rax
	test rax, rax
	je .L4f565
	mov ecx, dword ptr [rbx]
	lea r13, [rip + aOutofmem]
	mov rax, rcx
	mov qword ptr [rsp + 32], rcx
	cmp ecx, 536870911
	ja .L4cb64
	mov r12d, dword ptr [rbx + 4]
	test r12d, r12d
	js .L4cb64
	test r12, r12
	je .L4d3b2
	mov rax, qword ptr [rsp + 32]
	xor edx, edx
	lea r15d, [4*rax]
	mov eax, 2147483647
	div r12d
	cmp eax, r15d
	jb .L4cb64
	mov edi, r15d
	imul edi, r12d
	call qword ptr [rip + malloc_ptr]
	mov qword ptr [rsp + 48], rax
	test rax, rax
	je .L4cb64
	lea ecx, [8*r14 + 4]
	cmp ecx, 28
	ja .L4f53b
	mov eax, 269488128
	bt eax, ecx
	jae .L4f53b
	mov rsi, qword ptr [rsp + 32]
	mov dword ptr [rsp + 320], ecx
	mov ecx, 4294967295
	mov r13d, r14d
	mov rdx, qword ptr [rsp + 48]
	vpbroadcastw xmm0, word ptr [rip + short_dc302]
	vpbroadcastq ymm13, qword ptr [rip + long_cf9f8]
	vpbroadcastq ymm14, qword ptr [rip + long_cf9f8]
	vpbroadcastq ymm15, qword ptr [rip + long_cfae8]
	vpbroadcastq ymm9, qword ptr [rip + long_cfae8]
	vmovdqa xmm5, xmmword ptr [rip + block_cff10]
	vmovdqa xmm6, xmmword ptr [rip + block_cfcc0]
	.byte 0xc4,0x62,0x7d,0x5a,0x05,0xc1,0x3d,0x08,0x00
	.byte 0xc4,0xe2,0x7d,0x5a,0x15,0x68,0x3b,0x08,0x00
	vpbroadcastb xmm11, byte ptr [rip + byte_dc304]
	vpbroadcastd xmm12, dword ptr [rip + int_da7a4]
	mov qword ptr [rsp + 216], rbx
	vpcmpeqd xmm7, xmm7, xmm7
	vpcmpeqd ymm10, ymm10, ymm10
	mov qword ptr [rsp + 192], r12
	mov dword ptr [rsp + 64], r15d
	lea eax, [rsi - 2]
	lea edi, [rsi - 1]
	cmp eax, -1
	mov r10d, edi
	mov ebx, edi
	mov dword ptr [rsp + 80], edi
	cmovl ecx, eax
	imul r13d, esi
	neg ecx
	lea r8d, [rsi + rcx - 2]
	mov rcx, qword ptr [rsp + 24]
	lea rsi, [r8 + 1]
	lea rax, [rdx + 4*r8 + 4]
	mov qword ptr [rsp + 112], r8
	add rdx, 384
	mov r9, rsi
	mov qword ptr [rsp + 160], rax
	mov qword ptr [rsp + 288], rsi
	mov qword ptr [rsp + 384], rdx
	and r9, -32
	sub r10d, r9d
	lea rax, [r8 + rcx + 1]
	mov qword ptr [rsp + 96], r9
	mov dword ptr [rsp + 280], r10d
	movabs r10, 8589934560
	mov qword ptr [rsp + 480], rax
	lea rax, [r8 + 2*r8]
	lea r11, [r10 + 16]
	add r10, -96
	lea rax, [rcx + rax + 3]
	and r10, rsi
	and r11, rsi
	mov qword ptr [rsp + 184], rax
	mov rax, rsi
	lea rax, [rcx + 2*r8 + 2]
	lea r8, [r9 + 2*r9]
	xor esi, esi
	sub edi, r10d
	mov qword ptr [rsp + 240], r8
	lea r8, [4*r11]
	sub ebx, r11d
	mov qword ptr [rsp + 432], rax
	mov qword ptr [rsp + 144], r11
	mov qword ptr [rsp + 232], r10
	mov dword ptr [rsp + 456], edi
	lea rdi, [4*r9]
	mov qword ptr [rsp + 104], r8
	lea r8, [r9 + r9]
	xor r9d, r9d
	mov dword ptr [rsp + 136], ebx
	mov qword ptr [rsp + 224], rdi
	lea rdi, [r11 + 2*r11]
	mov qword ptr [rsp + 376], r8
	lea r8, [4*r10]
	mov qword ptr [rsp + 248], rdi
	lea rdi, [r11 + r11]
	mov qword ptr [rsp + 832], r8
	mov qword ptr [rsp + 464], rdi
	lea rdi, [rcx + 96]
	xor ecx, ecx
	mov qword ptr [rsp + 128], rdi
	jmp .L4c2ef
.L4c2cd:
	mov r15d, dword ptr [rsp + 64]
	mov r12, qword ptr [rsp + 192]
	inc rcx
	mov r13d, ebx
	add r9d, ebx
	add esi, r15d
	cmp rcx, r12
	je .L4d3fd
.L4c2ef:
	mov r12d, r13d
	mov ebx, r13d
	mov r13, qword ptr [rsp + 32]
	imul r13d, ecx
	mov rdi, qword ptr [rsp + 24]
	mov r9d, r9d
	mov r10, qword ptr [rsp + 48]
	imul r15d, ecx
	mov r11d, esi
	imul r12d, ecx
	mov edx, r13d
	shl r13d, 2
	imul edx, r14d
	lea rax, [rdi + r9]
	lea r8, [r10 + r11]
	add r13, r10
	add rdx, rdi
	mov edi, dword ptr [rsp + 320]
	cmp edi, 20
	je .L4c35f
	cmp edi, 28
	jne .L4c3dc
	cmp dword ptr [rsp + 32], 0
	je .L4c2cd
	cmp dword ptr [rsp + 112], 15
	jae .L4c44f
	mov eax, dword ptr [rsp + 80]
	jmp .L4c870
.L4c35f:
	cmp dword ptr [rsp + 32], 0
	je .L4c2cd
	cmp dword ptr [rsp + 112], 15
	jb .L4c3a3
	mov rdi, qword ptr [rsp + 48]
	mov r10, qword ptr [rsp + 432]
	add rdi, r15
	add r10, r12
	cmp rdi, r10
	jae .L4c482
	add r15, qword ptr [rsp + 160]
	add r12, qword ptr [rsp + 24]
	cmp r12, r15
	jae .L4c482
.L4c3a3:
	mov eax, dword ptr [rsp + 80]
.L4c3a7:
	xor r8d, r8d
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L4c3b0:
	movzx edi, byte ptr [rdx + r8]
	mov byte ptr [r13 + 2*r8 + 2], dil
	mov byte ptr [r13 + 2*r8 + 1], dil
	mov byte ptr [r13 + 2*r8], dil
	movzx edi, byte ptr [rdx + r8 + 1]
	mov byte ptr [r13 + 2*r8 + 3], dil
	add r8, 2
	dec eax
	jns .L4c3b0
	jmp .L4c2cd
.L4c3dc:
	cmp dword ptr [rsp + 32], 0
	je .L4c2cd
	cmp dword ptr [rsp + 112], 15
	jb .L4c420
	mov rdi, qword ptr [rsp + 48]
	mov r10, qword ptr [rsp + 480]
	add rdi, r15
	add r10, r12
	cmp rdi, r10
	jae .L4c4b3
	add r15, qword ptr [rsp + 160]
	add r12, qword ptr [rsp + 24]
	cmp r12, r15
	jae .L4c4b3
.L4c420:
	mov eax, dword ptr [rsp + 80]
.L4c424:
	xor r8d, r8d
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L4c430:
	vpinsrb xmm1, xmm11, byte ptr [rdx + r8], 0
	vpshufb xmm1, xmm1, xmm12
	vmovd dword ptr [r13 + 4*r8], xmm1
	inc r8
	dec eax
	jns .L4c430
	jmp .L4c2cd
.L4c44f:
	mov rdi, qword ptr [rsp + 48]
	mov r10, qword ptr [rsp + 184]
	add rdi, r15
	add r10, r12
	cmp rdi, r10
	jae .L4c499
	add r15, qword ptr [rsp + 160]
	add r12, qword ptr [rsp + 24]
	cmp r12, r15
	jae .L4c499
	mov eax, dword ptr [rsp + 80]
	jmp .L4c870
.L4c482:
	cmp dword ptr [rsp + 112], 31
	jae .L4c4c6
	mov rdi, qword ptr [rsp + 144]
	xor r11d, r11d
	jmp .L4c5d3
.L4c499:
	cmp dword ptr [rsp + 112], 31
	jae .L4c660
	mov rdi, qword ptr [rsp + 144]
	xor eax, eax
	jmp .L4c78d
.L4c4b3:
	cmp dword ptr [rsp + 112], 127
	jae .L4c89d
	xor r11d, r11d
	jmp .L4cab7
.L4c4c6:
	mov rdi, qword ptr [rsp + 96]
	xor r11d, r11d
.L4c4ce:
	vmovdqu ymm1, ymmword ptr [rax + 2*r11]
	vmovdqu ymm2, ymmword ptr [rax + 2*r11 + 32]
	vpshufb ymm3, ymm2, ymm13
	vpshufb ymm4, ymm1, ymm14
	vpshufb ymm2, ymm2, ymm15
	vpshufb ymm1, ymm1, ymm9
	vpblendd ymm1, ymm1, ymm2, 204
	vpblendd ymm3, ymm4, ymm3, 204
	vpermq ymm2, ymm3, 216
	vpermq ymm1, ymm1, 216
	vpunpcklbw ymm6, ymm2, ymm1
	vpunpcklbw ymm3, ymm2, ymm2
	vpunpckhbw ymm4, ymm2, ymm2
	vpunpckhbw ymm1, ymm2, ymm1
	vpunpcklwd ymm2, ymm3, ymm6
	vpunpckhwd ymm3, ymm3, ymm6
	vpunpcklwd ymm6, ymm4, ymm1
	vpunpckhwd ymm1, ymm4, ymm1
	vinserti128 ymm4, ymm2, xmm3, 1
	vinserti128 ymm9, ymm6, xmm1, 1
	vperm2i128 ymm2, ymm2, ymm3, 49
	vperm2i128 ymm1, ymm6, ymm1, 49
	vmovdqu ymmword ptr [r8 + 4*r11 + 32], ymm9
	vpbroadcastq ymm9, qword ptr [rip + long_cfae8]
	vmovdqu ymmword ptr [r8 + 4*r11], ymm4
	vmovdqu ymmword ptr [r8 + 4*r11 + 96], ymm1
	vmovdqu ymmword ptr [r8 + 4*r11 + 64], ymm2
	add r11, 32
	cmp rdi, r11
	jne .L4c4ce
	vmovdqa xmm6, xmmword ptr [rip + block_cfcc0]
	.byte 0xc4,0xe2,0x7d,0x5a,0x15,0x3f,0x37,0x08,0x00
	cmp qword ptr [rsp + 288], rdi
	je .L4c2cd
	test byte ptr [rsp + 288], 16
	mov r11, qword ptr [rsp + 96]
	mov rdi, qword ptr [rsp + 144]
	jne .L4c5d3
	vmovdqa xmm6, xmmword ptr [rip + block_cfcc0]
	.byte 0xc4,0xe2,0x7d,0x5a,0x15,0x09,0x37,0x08,0x00
	add rdx, qword ptr [rsp + 376]
	add r13, qword ptr [rsp + 224]
	mov eax, dword ptr [rsp + 280]
	jmp .L4c3a7
.L4c5d3:
	add r13, qword ptr [rsp + 104]
	add rdx, qword ptr [rsp + 464]
.L4c5e0:
	vmovdqu xmm1, xmmword ptr [rax + 2*r11]
	vmovdqu xmm2, xmmword ptr [rax + 2*r11 + 16]
	vpand xmm3, xmm2, xmm0
	vpand xmm4, xmm1, xmm0
	vpackuswb xmm3, xmm4, xmm3
	vpunpcklbw xmm4, xmm3, xmm3
	vpunpckhbw xmm3, xmm3, xmm3
	vpunpcklwd xmm6, xmm4, xmm1
	vpunpckhwd xmm1, xmm4, xmm1
	vpunpcklwd xmm4, xmm3, xmm2
	vpunpckhwd xmm2, xmm3, xmm2
	vmovdqu xmmword ptr [r8 + 4*r11 + 32], xmm4
	vmovdqu xmmword ptr [r8 + 4*r11 + 48], xmm2
	vmovdqu xmmword ptr [r8 + 4*r11], xmm6
	vmovdqu xmmword ptr [r8 + 4*r11 + 16], xmm1
	add r11, 16
	cmp rdi, r11
	jne .L4c5e0
	vmovdqa xmm6, xmmword ptr [rip + block_cfcc0]
	.byte 0xc4,0xe2,0x7d,0x5a,0x15,0x7a,0x36,0x08,0x00
	mov eax, dword ptr [rsp + 136]
	cmp qword ptr [rsp + 288], rdi
	je .L4c2cd
	jmp .L4c3a7
.L4c660:
	mov rdi, qword ptr [rsp + 96]
	xor r11d, r11d
	vmovdqa ymm0, ymm2
.L4c66c:
	vmovdqu xmm1, xmmword ptr [rax]
	vmovdqu xmm2, xmmword ptr [rax + 16]
	vmovdqu xmm3, xmmword ptr [rax + 32]
	vinserti128 ymm1, ymm1, xmmword ptr [rax + 48], 1
	vinserti128 ymm2, ymm2, xmmword ptr [rax + 64], 1
	vinserti128 ymm3, ymm3, xmmword ptr [rax + 80], 1
	add rax, 96
	vpshufb ymm1, ymm1, ymm8
	vpshufb ymm3, ymm3, ymm8
	vpshufb ymm2, ymm2, ymm8
	vpalignr ymm4, ymm1, ymm3, 11
	vpalignr ymm1, ymm2, ymm1, 11
	vpalignr ymm2, ymm3, ymm2, 11
	vpalignr ymm3, ymm2, ymm4, 11
	vpalignr ymm4, ymm4, ymm1, 11
	vpblendvb ymm2, ymm2, ymm1, ymm0
	vpalignr ymm4, ymm4, ymm4, 10
	vpunpcklbw ymm6, ymm3, ymm10
	vpunpckhbw ymm3, ymm3, ymm10
	vpunpcklbw ymm1, ymm4, ymm1
	vpunpckhbw ymm2, ymm4, ymm2
	vpunpcklwd ymm4, ymm1, ymm6
	vpunpckhwd ymm1, ymm1, ymm6
	vpunpcklwd ymm6, ymm2, ymm3
	vpunpckhwd ymm2, ymm2, ymm3
	vinserti128 ymm3, ymm4, xmm1, 1
	vinserti128 ymm9, ymm6, xmm2, 1
	vperm2i128 ymm1, ymm4, ymm1, 49
	vperm2i128 ymm2, ymm6, ymm2, 49
	vmovdqu ymmword ptr [r8 + 4*r11 + 32], ymm9
	vmovdqu ymmword ptr [r8 + 4*r11], ymm3
	vmovdqu ymmword ptr [r8 + 4*r11 + 96], ymm2
	vmovdqu ymmword ptr [r8 + 4*r11 + 64], ymm1
	add r11, 32
	cmp rdi, r11
	jne .L4c66c
	vmovdqa ymm2, ymm0
	vpbroadcastq ymm9, qword ptr [rip + long_cfae8]
	vmovdqa xmm6, xmmword ptr [rip + block_cfcc0]
	vpbroadcastw xmm0, word ptr [rip + short_dc302]
	cmp qword ptr [rsp + 288], rdi
	je .L4c2cd
	test byte ptr [rsp + 288], 16
	mov rax, qword ptr [rsp + 96]
	mov rdi, qword ptr [rsp + 144]
	jne .L4c78d
	add rdx, qword ptr [rsp + 240]
	add r13, qword ptr [rsp + 224]
	mov eax, dword ptr [rsp + 280]
	jmp .L4c870
.L4c78d:
	lea r11, [rax + 2*rax]
	add r13, qword ptr [rsp + 104]
	add rdx, qword ptr [rsp + 248]
	add r11, r9
	add r11, qword ptr [rsp + 24]
.L4c7a6:
	vmovdqu xmm1, xmmword ptr [r11]
	vmovdqu xmm2, xmmword ptr [r11 + 16]
	vmovdqu xmm3, xmmword ptr [r11 + 32]
	add r11, 48
	vpshufb xmm1, xmm1, xmm5
	vpshufb xmm3, xmm3, xmm5
	vpshufb xmm2, xmm2, xmm5
	vpalignr xmm4, xmm1, xmm3, 11
	vpalignr xmm1, xmm2, xmm1, 11
	vpalignr xmm2, xmm3, xmm2, 11
	vpalignr xmm3, xmm2, xmm4, 11
	vpalignr xmm4, xmm4, xmm1, 11
	vpblendvb xmm2, xmm2, xmm1, xmm6
	vpalignr xmm4, xmm4, xmm4, 10
	vpunpcklbw xmm1, xmm4, xmm1
	vpunpckhbw xmm2, xmm4, xmm2
	vpunpcklbw xmm4, xmm3, xmm7
	vpunpckhbw xmm3, xmm3, xmm7
	vpunpcklwd xmm6, xmm1, xmm4
	vpunpckhwd xmm1, xmm1, xmm4
	vpunpcklwd xmm4, xmm2, xmm3
	vpunpckhwd xmm2, xmm2, xmm3
	vmovdqu xmmword ptr [r8 + 4*rax], xmm6
	vmovdqa xmm6, xmmword ptr [rip + block_cfcc0]
	vmovdqu xmmword ptr [r8 + 4*rax + 48], xmm2
	vmovdqu xmmword ptr [r8 + 4*rax + 32], xmm4
	vmovdqu xmmword ptr [r8 + 4*rax + 16], xmm1
	add rax, 16
	cmp rdi, rax
	jne .L4c7a6
	.byte 0xc4,0xe2,0x7d,0x5a,0x15,0x73,0x34,0x08,0x00
	mov eax, dword ptr [rsp + 136]
	cmp qword ptr [rsp + 288], rdi
	je .L4c2cd
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L4c870:
	movzx edi, byte ptr [rdx]
	mov byte ptr [r13], dil
	movzx edi, byte ptr [rdx + 1]
	mov byte ptr [r13 + 1], dil
	movzx edi, byte ptr [rdx + 2]
	add rdx, 3
	mov byte ptr [r13 + 2], dil
	mov byte ptr [r13 + 3], -1
	add r13, 4
	dec eax
	jns .L4c870
	jmp .L4c2cd
.L4c89d:
	mov rdi, qword ptr [rsp + 128]
	add r11, qword ptr [rsp + 384]
	xor r12d, r12d
	lea r15, [rdi + r9]
	mov rdi, qword ptr [rsp + 232]
.L4c8bc:
	vmovdqu ymm15, ymmword ptr [r15 + r12 - 96]
	vmovdqu ymm1, ymmword ptr [r15 + r12 - 64]
	vmovdqu ymm14, ymmword ptr [r15 + r12 - 32]
	vmovdqu ymm13, ymmword ptr [r15 + r12]
	vpunpcklbw ymm2, ymm15, ymm15
	vpunpcklbw ymm4, ymm15, ymm10
	vpunpckhbw ymm3, ymm15, ymm15
	vpunpckhbw ymm15, ymm15, ymm10
	vpunpcklwd ymm9, ymm2, ymm4
	vpunpckhwd ymm2, ymm2, ymm4
	vpunpcklwd ymm4, ymm3, ymm15
	vpunpckhwd ymm3, ymm3, ymm15
	vinserti128 ymm15, ymm9, xmm2, 1
	vinserti128 ymm6, ymm4, xmm3, 1
	vperm2i128 ymm3, ymm4, ymm3, 49
	vperm2i128 ymm2, ymm9, ymm2, 49
	vpunpcklbw ymm4, ymm1, ymm10
	vmovdqu ymmword ptr [r11 + 4*r12 - 352], ymm6
	vmovdqu ymmword ptr [r11 + 4*r12 - 384], ymm15
	vmovdqu ymmword ptr [r11 + 4*r12 - 288], ymm3
	vmovdqu ymmword ptr [r11 + 4*r12 - 320], ymm2
	vpunpcklbw ymm2, ymm1, ymm1
	vpunpckhbw ymm3, ymm1, ymm1
	vpunpckhbw ymm1, ymm1, ymm10
	vpunpcklwd ymm6, ymm2, ymm4
	vpunpckhwd ymm2, ymm2, ymm4
	vpunpcklwd ymm4, ymm3, ymm1
	vpunpckhwd ymm1, ymm3, ymm1
	vinserti128 ymm3, ymm6, xmm2, 1
	vinserti128 ymm9, ymm4, xmm1, 1
	vperm2i128 ymm1, ymm4, ymm1, 49
	vperm2i128 ymm2, ymm6, ymm2, 49
	vpunpckhbw ymm4, ymm14, ymm10
	vmovdqu ymmword ptr [r11 + 4*r12 - 256], ymm3
	vpunpcklbw ymm3, ymm14, ymm10
	vmovdqu ymmword ptr [r11 + 4*r12 - 224], ymm9
	vmovdqu ymmword ptr [r11 + 4*r12 - 160], ymm1
	vmovdqu ymmword ptr [r11 + 4*r12 - 192], ymm2
	vpunpcklbw ymm1, ymm14, ymm14
	vpunpckhbw ymm2, ymm14, ymm14
	vpunpcklwd ymm6, ymm1, ymm3
	vpunpckhwd ymm1, ymm1, ymm3
	vpunpcklwd ymm3, ymm2, ymm4
	vpunpckhwd ymm2, ymm2, ymm4
	vinserti128 ymm4, ymm6, xmm1, 1
	vinserti128 ymm9, ymm3, xmm2, 1
	vperm2i128 ymm2, ymm3, ymm2, 49
	vperm2i128 ymm1, ymm6, ymm1, 49
	vpunpcklbw ymm3, ymm13, ymm10
	vmovdqu ymmword ptr [r11 + 4*r12 - 128], ymm4
	vpunpckhbw ymm4, ymm13, ymm10
	vmovdqu ymmword ptr [r11 + 4*r12 - 96], ymm9
	vmovdqu ymmword ptr [r11 + 4*r12 - 32], ymm2
	vmovdqu ymmword ptr [r11 + 4*r12 - 64], ymm1
	vpunpcklbw ymm1, ymm13, ymm13
	vpunpckhbw ymm2, ymm13, ymm13
	vpunpcklwd ymm6, ymm1, ymm3
	vpunpcklwd ymm13, ymm2, ymm4
	vpunpckhwd ymm2, ymm2, ymm4
	vpunpckhwd ymm1, ymm1, ymm3
	vinserti128 ymm4, ymm6, xmm1, 1
	vinserti128 ymm9, ymm13, xmm2, 1
	vperm2i128 ymm1, ymm6, ymm1, 49
	vperm2i128 ymm2, ymm13, ymm2, 49
	vmovdqu ymmword ptr [r11 + 4*r12 + 32], ymm9
	vmovdqu ymmword ptr [r11 + 4*r12], ymm4
	vmovdqu ymmword ptr [r11 + 4*r12 + 96], ymm2
	vmovdqu ymmword ptr [r11 + 4*r12 + 64], ymm1
	sub r12, -128
	cmp rdi, r12
	jne .L4c8bc
	vpbroadcastq ymm13, qword ptr [rip + long_cf9f8]
	vpbroadcastq ymm14, qword ptr [rip + long_cf9f8]
	vpbroadcastq ymm15, qword ptr [rip + long_cfae8]
	vpbroadcastq ymm9, qword ptr [rip + long_cfae8]
	vmovdqa xmm6, xmmword ptr [rip + block_cfcc0]
	.byte 0xc4,0xe2,0x7d,0x5a,0x15,0x30,0x32,0x08,0x00
	cmp qword ptr [rsp + 288], rdi
	je .L4c2cd
	mov rdi, qword ptr [rsp + 232]
	test byte ptr [rsp + 288], 112
	mov r11, rdi
	je .L4cb3c
.L4cab7:
	mov rdi, qword ptr [rsp + 144]
	add r13, qword ptr [rsp + 104]
	add rdx, rdi
.L4cac7:
	vmovdqu xmm1, xmmword ptr [rax + r11]
	vpunpcklbw xmm2, xmm1, xmm1
	vpunpcklbw xmm4, xmm1, xmm7
	vpunpckhbw xmm3, xmm1, xmm1
	vpunpckhbw xmm1, xmm1, xmm7
	vpunpcklwd xmm6, xmm2, xmm4
	vpunpckhwd xmm2, xmm2, xmm4
	vpunpcklwd xmm4, xmm3, xmm1
	vpunpckhwd xmm1, xmm3, xmm1
	vmovdqu xmmword ptr [r8 + 4*r11 + 48], xmm1
	vmovdqu xmmword ptr [r8 + 4*r11 + 32], xmm4
	vmovdqu xmmword ptr [r8 + 4*r11 + 16], xmm2
	vmovdqu xmmword ptr [r8 + 4*r11], xmm6
	add r11, 16
	cmp rdi, r11
	jne .L4cac7
	vmovdqa xmm6, xmmword ptr [rip + block_cfcc0]
	.byte 0xc4,0xe2,0x7d,0x5a,0x15,0x9e,0x31,0x08,0x00
	mov eax, dword ptr [rsp + 136]
	cmp qword ptr [rsp + 288], rdi
	je .L4c2cd
	jmp .L4c424
.L4cb3c:
	vmovdqa xmm6, xmmword ptr [rip + block_cfcc0]
	.byte 0xc4,0xe2,0x7d,0x5a,0x15,0x73,0x31,0x08,0x00
	add r13, qword ptr [rsp + 832]
	mov eax, dword ptr [rsp + 456]
	add rdx, rdi
	jmp .L4c424
.L4cb64:
	mov r14, qword ptr [rsp + 24]
	jmp .L4f555
.L4cb6e:
	test r14, r14
	je .L4f565
	mov ecx, dword ptr [rbx]
	lea r13, [rip + aOutofmem]
	mov rax, rcx
	mov qword ptr [rsp + 32], rcx
	cmp ecx, 536870911
	ja .L4f555
	mov r12d, dword ptr [rbx + 4]
	test r12d, r12d
	js .L4f555
	mov rax, qword ptr [rsp + 32]
	lea ecx, [4*rax]
	test r12, r12
	je .L4cbd5
	mov eax, 2147483647
	xor edx, edx
	div r12d
	cmp eax, ecx
	jb .L4f555
	mov eax, ecx
	imul eax, r12d
	cmp eax, 1073741823
	ja .L4f555
.L4cbd5:
	mov rdi, qword ptr [rsp + 32]
	imul edi, r12d
	mov dword ptr [rsp + 192], ecx
	shl edi, 3
	call qword ptr [rip + malloc_ptr]
	mov qword ptr [rsp + 48], rax
	test rax, rax
	je .L4f555
	test r12, r12
	je .L4f46a
	lea r8d, [8*r15 + 4]
	cmp r8d, 28
	ja .L4f540
	mov eax, 269488128
	bt eax, r8d
	jae .L4f540
	mov rdx, qword ptr [rsp + 32]
	mov ecx, 4294967295
	mov qword ptr [rsp + 320], r15
	vmovdqa ymm0, ymmword ptr [rip + block_dc060]
	vmovdqa ymm1, ymmword ptr [rip + block_dbea0]
	vpbroadcastq xmm2, qword ptr [rip + long_cfa78]
	vmovdqa ymm3, ymmword ptr [rip + block_dbec0]
	vpbroadcastq ymm4, qword ptr [rip + long_cfaf8]
	vpbroadcastb xmm6, byte ptr [rip + byte_dc304]
	mov qword ptr [rsp + 216], rbx
	vpcmpeqd xmm5, xmm5, xmm5
	mov qword ptr [rsp + 24], r14
	mov qword ptr [rsp + 64], r12
	lea eax, [rdx - 2]
	lea esi, [rdx - 1]
	cmp eax, -1
	mov dword ptr [rsp + 160], esi
	cmovl ecx, eax
	imul r15d, edx
	xor ebx, ebx
	xor r11d, r11d
	neg ecx
	lea eax, [rdx + rcx - 2]
	mov rcx, qword ptr [rsp + 48]
	lea rdx, [r14 + 2*rax + 2]
	mov qword ptr [rsp + 80], rax
	mov dword ptr [rsp + 112], r15d
	mov qword ptr [rsp + 480], rdx
	lea rdx, [rax + 1]
	mov qword ptr [rsp + 144], rdx
	lea rdi, [rcx + 8*rax + 8]
	mov qword ptr [rsp + 288], rdi
	lea rdi, [r14 + 4*rax + 4]
	lea rax, [rax + 2*rax]
	mov qword ptr [rsp + 184], rdi
	movabs rdi, 8589934560
	lea rax, [r14 + 2*rax + 6]
	or rdi, 24
	mov qword ptr [rsp + 432], rax
	mov eax, esi
	and rdi, rdx
	and rdx, -32
	sub eax, edi
	lea r9, [4*rdi]
	sub esi, edx
	lea r10, [8*rdi]
	mov qword ptr [rsp + 136], rdi
	mov qword ptr [rsp + 248], rdx
	mov dword ptr [rsp + 104], eax
	lea rax, [rdi + rdi]
	mov qword ptr [rsp + 128], r9
	lea rdi, [8*rdx]
	lea r9, [rdx + rdx]
	lea rdx, [rcx + 192]
	mov ecx, dword ptr [rsp + 192]
	mov dword ptr [rsp + 464], esi
	xor esi, esi
	mov qword ptr [rsp + 96], r10
	lea rax, [rax + 2*rax]
	mov qword ptr [rsp + 384], rdi
	lea rdi, [r14 + 48]
	mov qword ptr [rsp + 280], r9
	mov qword ptr [rsp + 240], rdx
	mov qword ptr [rsp + 232], rax
	mov qword ptr [rsp + 224], rdi
	jmp .L4cdbd
.L4cd9b:
	mov r15d, dword ptr [rsp + 112]
	mov ecx, dword ptr [rsp + 192]
	mov r12, qword ptr [rsp + 64]
	inc rsi
	add r11d, r15d
	add ebx, ecx
	cmp rsi, r12
	je .L4f45d
.L4cdbd:
	mov rdx, qword ptr [rsp + 32]
	imul edx, esi
	mov r12d, ecx
	mov r10d, r8d
	mov r13d, r11d
	mov edi, r11d
	mov r8, qword ptr [rsp + 24]
	mov r11, rbx
	mov r14d, ebx
	mov rbx, qword ptr [rsp + 48]
	imul r15d, esi
	imul r12d, esi
	mov ecx, edx
	imul ecx, dword ptr [rsp + 320]
	shl edx, 2
	lea rax, [r8 + 2*rdi]
	lea r9, [rbx + 2*r14]
	lea rdx, [rbx + 2*rdx]
	lea rcx, [r8 + 2*rcx]
	mov r8d, r10d
	cmp r10d, 20
	je .L4ce41
	cmp r8d, 28
	jne .L4cecd
	cmp dword ptr [rsp + 32], 0
	mov rbx, r11
	mov r11d, r13d
	je .L4cd9b
	cmp dword ptr [rsp + 80], 7
	jae .L4cf47
	mov eax, dword ptr [rsp + 160]
	jmp .L4d306
.L4ce41:
	cmp dword ptr [rsp + 32], 0
	mov rbx, r11
	mov r11d, r13d
	je .L4cd9b
	cmp dword ptr [rsp + 80], 7
	jb .L4ce95
	mov rdi, qword ptr [rsp + 48]
	mov r10, qword ptr [rsp + 184]
	lea rdi, [rdi + 2*r12]
	lea r14, [r10 + 2*r15]
	cmp rdi, r14
	jae .L4cf8f
	mov rdi, qword ptr [rsp + 288]
	mov r14, qword ptr [rsp + 24]
	lea rdi, [rdi + 2*r12]
	lea r14, [r14 + 2*r15]
	cmp r14, rdi
	jae .L4cf8f
.L4ce95:
	mov eax, dword ptr [rsp + 160]
.L4ce9c:
	xor edi, edi
.L4ce9e:
	movzx r9d, word ptr [rcx + rdi]
	mov word ptr [rdx + 2*rdi + 4], r9w
	mov word ptr [rdx + 2*rdi + 2], r9w
	mov word ptr [rdx + 2*rdi], r9w
	movzx r9d, word ptr [rcx + rdi + 2]
	mov word ptr [rdx + 2*rdi + 6], r9w
	add rdi, 4
	dec eax
	jns .L4ce9e
	jmp .L4cd9b
.L4cecd:
	cmp dword ptr [rsp + 32], 0
	mov rbx, r11
	mov r11d, r13d
	je .L4cd9b
	cmp dword ptr [rsp + 80], 31
	jb .L4cf21
	mov rax, qword ptr [rsp + 48]
	mov r9, qword ptr [rsp + 480]
	lea rax, [rax + 2*r12]
	lea r9, [r9 + 2*r15]
	cmp rax, r9
	jae .L4d023
	mov rax, qword ptr [rsp + 288]
	mov r9, qword ptr [rsp + 24]
	lea rax, [rax + 2*r12]
	lea r9, [r9 + 2*r15]
	cmp r9, rax
	jae .L4d023
.L4cf21:
	mov eax, dword ptr [rsp + 160]
.L4cf28:
	xor edi, edi
.L4cf2a:
	vpinsrw xmm7, xmm6, word ptr [rcx + rdi], 0
	vpshuflw xmm7, xmm7, 64
	vmovq qword ptr [rdx + 4*rdi], xmm7
	add rdi, 2
	dec eax
	jns .L4cf2a
	jmp .L4cd9b
.L4cf47:
	mov rdi, qword ptr [rsp + 48]
	mov r10, qword ptr [rsp + 432]
	lea rdi, [rdi + 2*r12]
	lea r14, [r10 + 2*r15]
	cmp rdi, r14
	jae .L4d1cd
	mov rdi, qword ptr [rsp + 288]
	mov r14, qword ptr [rsp + 24]
	lea rdi, [rdi + 2*r12]
	lea r14, [r14 + 2*r15]
	cmp r14, rdi
	jae .L4d1cd
	mov eax, dword ptr [rsp + 160]
	jmp .L4d306
.L4cf8f:
	add rdx, qword ptr [rsp + 96]
	add rcx, qword ptr [rsp + 128]
	mov r10, qword ptr [rsp + 136]
	xor edi, edi
.L4cfa6:
	vmovdqu xmm10, xmmword ptr [rax + 4*rdi]
	vmovdqu ymm7, ymmword ptr [rax + 4*rdi]
	vpshufb ymm8, ymm7, ymm0
	vpshufb xmm10, xmm10, xmm2
	vpshufb ymm7, ymm7, ymm4
	vpermq ymm9, ymm8, 68
	vpbroadcastq ymm10, xmm10
	vpermq ymm8, ymm8, 238
	vpermq ymm7, ymm7, 170
	vpshufb ymm9, ymm9, ymm1
	vpshufb ymm10, ymm10, ymm3
	vpshufb ymm8, ymm8, ymm1
	vpshufb ymm7, ymm7, ymm3
	vpblendd ymm9, ymm10, ymm9, 170
	vpblendd ymm7, ymm7, ymm8, 170
	vmovdqu ymmword ptr [r9 + 8*rdi + 32], ymm7
	vmovdqu ymmword ptr [r9 + 8*rdi], ymm9
	add rdi, 8
	cmp r10, rdi
	jne .L4cfa6
	mov eax, dword ptr [rsp + 104]
	cmp qword ptr [rsp + 144], r10
	je .L4cd9b
	jmp .L4ce9c
.L4d023:
	mov rax, qword ptr [rsp + 224]
	mov r9, qword ptr [rsp + 240]
	add rdx, qword ptr [rsp + 384]
	add rcx, qword ptr [rsp + 280]
	xor r15d, r15d
	lea rax, [rax + 2*rdi]
	mov rdi, qword ptr [rsp + 248]
	lea r9, [r9 + 2*r14]
.L4d056:
	vbroadcasti128 ymm7, xmmword ptr [rax + 2*r15 - 48]
	vbroadcasti128 ymm11, xmmword ptr [rax + 2*r15 - 16]
	vinserti128 ymm8, ymm7, xmm5, 1
	vpermq ymm9, ymm7, 136
	vpermq ymm7, ymm7, 221
	vpermq ymm10, ymm8, 136
	vpshufb ymm9, ymm9, ymm3
	vpermq ymm8, ymm8, 221
	vpshufb ymm7, ymm7, ymm3
	vpshufb ymm10, ymm10, ymm1
	vpshufb ymm8, ymm8, ymm1
	vpblendd ymm9, ymm9, ymm10, 170
	vbroadcasti128 ymm10, xmmword ptr [rax + 2*r15 - 32]
	vpblendd ymm8, ymm7, ymm8, 170
	vbroadcasti128 ymm7, xmmword ptr [rax + 2*r15]
	vmovdqu ymmword ptr [r9 + 8*r15 - 160], ymm8
	vmovdqu ymmword ptr [r9 + 8*r15 - 192], ymm9
	vinserti128 ymm8, ymm10, xmm5, 1
	vpermq ymm9, ymm10, 136
	vpermq ymm10, ymm10, 221
	vpermq ymm12, ymm8, 136
	vpermq ymm8, ymm8, 221
	vpshufb ymm10, ymm10, ymm3
	vpshufb ymm9, ymm9, ymm3
	vpshufb ymm8, ymm8, ymm1
	vpshufb ymm12, ymm12, ymm1
	vpblendd ymm8, ymm10, ymm8, 170
	vpermq ymm10, ymm11, 136
	vpblendd ymm9, ymm9, ymm12, 170
	vmovdqu ymmword ptr [r9 + 8*r15 - 96], ymm8
	vinserti128 ymm8, ymm11, xmm5, 1
	vpermq ymm11, ymm11, 221
	vmovdqu ymmword ptr [r9 + 8*r15 - 128], ymm9
	vpermq ymm9, ymm7, 136
	vpshufb ymm10, ymm10, ymm3
	vpermq ymm12, ymm8, 136
	vpermq ymm8, ymm8, 221
	vpshufb ymm11, ymm11, ymm3
	vpshufb ymm9, ymm9, ymm3
	vpshufb ymm8, ymm8, ymm1
	vpshufb ymm12, ymm12, ymm1
	vpblendd ymm8, ymm11, ymm8, 170
	vpblendd ymm10, ymm10, ymm12, 170
	vmovdqu ymmword ptr [r9 + 8*r15 - 32], ymm8
	vinserti128 ymm8, ymm7, xmm5, 1
	vpermq ymm7, ymm7, 221
	vmovdqu ymmword ptr [r9 + 8*r15 - 64], ymm10
	vpermq ymm10, ymm8, 136
	vpermq ymm8, ymm8, 221
	vpshufb ymm7, ymm7, ymm3
	vpshufb ymm10, ymm10, ymm1
	vpshufb ymm8, ymm8, ymm1
	vpblendd ymm9, ymm9, ymm10, 170
	vpblendd ymm7, ymm7, ymm8, 170
	vmovdqu ymmword ptr [r9 + 8*r15 + 32], ymm7
	vmovdqu ymmword ptr [r9 + 8*r15], ymm9
	add r15, 32
	cmp rdi, r15
	jne .L4d056
	mov eax, dword ptr [rsp + 464]
	cmp qword ptr [rsp + 144], rdi
	je .L4cd9b
	jmp .L4cf28
.L4d1cd:
	add rdx, qword ptr [rsp + 96]
	add rcx, qword ptr [rsp + 232]
	mov r10, qword ptr [rsp + 136]
	xor r15d, r15d
.L4d1e5:
	vmovdqu xmm9, xmmword ptr [rax + 16]
	vmovdqu xmm7, xmmword ptr [rax]
	vmovdqu xmm8, xmmword ptr [rax + 32]
	add rax, 48
	vmovd edi, xmm9
	vpshufd xmm10, xmm7, 255
	vpextrw r14d, xmm9, 2
	vpextrw r12d, xmm9, 3
	vpshufd xmm11, xmm8, 89
	vpblendw xmm11, xmm11, xmm5, 8
	vpinsrw xmm10, xmm10, edi, 2
	vpextrw edi, xmm9, 1
	vpblendw xmm10, xmm10, xmm5, 8
	vpinsrw xmm10, xmm10, edi, 4
	vpinsrw xmm10, xmm10, r14d, 5
	vpextrw r14d, xmm8, 5
	vpinsrw xmm10, xmm10, r12d, 6
	vpextrw r12d, xmm8, 6
	vpinsrw xmm11, xmm11, r14d, 4
	vpextrw r14d, xmm8, 7
	vpinsrw xmm11, xmm11, r12d, 5
	vpextrw r12d, xmm9, 7
	vpshufd xmm9, xmm9, 238
	vpblendw xmm9, xmm9, xmm5, 8
	vpinsrw xmm11, xmm11, r14d, 6
	vmovd r14d, xmm8
	vpinsrw xmm9, xmm9, r12d, 4
	vpextrw r12d, xmm8, 1
	vpinsrw xmm9, xmm9, r14d, 5
	vpextrw r14d, xmm7, 3
	vpinsrw xmm8, xmm9, r12d, 6
	vpblendw xmm9, xmm7, xmm5, 8
	vpextrw r12d, xmm7, 4
	vpinsrw xmm9, xmm9, r14d, 4
	vpextrw r14d, xmm7, 5
	vpblendw xmm8, xmm8, xmm5, 128
	vpinsrw xmm9, xmm9, r12d, 5
	vmovdqu xmmword ptr [r9 + 8*r15 + 32], xmm8
	vpinsrw xmm7, xmm9, r14d, 6
	vpblendw xmm9, xmm10, xmm5, 128
	vpblendw xmm10, xmm11, xmm5, 128
	vpblendw xmm7, xmm7, xmm5, 128
	vmovdqu xmmword ptr [r9 + 8*r15 + 48], xmm10
	vmovdqu xmmword ptr [r9 + 8*r15 + 16], xmm9
	vmovdqu xmmword ptr [r9 + 8*r15], xmm7
	add r15, 8
	cmp r10, r15
	jne .L4d1e5
	mov eax, dword ptr [rsp + 104]
	cmp qword ptr [rsp + 144], r10
	je .L4cd9b
.L4d306:
	movzx edi, word ptr [rcx]
	mov word ptr [rdx], di
	movzx edi, word ptr [rcx + 2]
	mov word ptr [rdx + 2], di
	movzx edi, word ptr [rcx + 4]
	add rcx, 6
	mov word ptr [rdx + 4], di
	mov word ptr [rdx + 6], 65535
	add rdx, 8
	dec eax
	jns .L4d306
	jmp .L4cd9b
.L4d333:
	xor r15d, r15d
.L4d336:
	mov rbx, r14
	lea r14d, [4*r15]
	mov rdi, r14
	call qword ptr [rip + malloc_ptr]
	test rax, rax
	je .L4d37c
	mov r13, rax
	test r15d, r15d
	je .L4d384
	mov r12d, dword ptr [rsp + 256]
	cmp r14d, 2
	mov eax, 1
	cmovge eax, r14d
	cmp r15d, 1
	jne .L4d394
	xor ecx, ecx
	mov rdi, rbx
	jmp .L4d4e0
.L4d37c:
	mov rdi, rbx
	jmp .L4f803
.L4d384:
	mov r12d, dword ptr [rsp + 256]
	mov rdi, rbx
	jmp .L4d4f2
.L4d394:
	mov rdi, rbx
	lea rcx, [rbx + 2*rax]
	cmp r13, rcx
	jae .L4d3d8
	mov rcx, r13
	add rcx, rax
	cmp rdi, rcx
	jae .L4d3d8
	xor ecx, ecx
	jmp .L4d4e0
.L4d3b2:
	xor edi, edi
	call qword ptr [rip + malloc_ptr]
	mov r14, qword ptr [rsp + 24]
	mov qword ptr [rsp + 48], rax
	test rax, rax
	je .L4f555
	mov r12d, 8
	jmp .L4f470
.L4d3d8:
	cmp r15d, 16
	jae .L4d415
	xor ecx, ecx
	jmp .L4d4a0
.L4d3e5:
	lea rax, [rip + aBadDcHuff]
	jmp .L4f49f
.L4d3f1:
	lea rax, [rip + aBadAcHuff]
	jmp .L4f49f
.L4d3fd:
	mov r14, qword ptr [rsp + 24]
	mov rbx, qword ptr [rsp + 216]
	mov r12d, 8
	jmp .L4f470
.L4d415:
	mov ecx, eax
	xor edx, edx
	and ecx, 2147483584
.L4d41f:
	vmovdqu ymm1, ymmword ptr [rdi + 2*rdx + 32]
	vmovdqu ymm0, ymmword ptr [rdi + 2*rdx]
	vmovdqu ymm2, ymmword ptr [rdi + 2*rdx + 64]
	vmovdqu ymm3, ymmword ptr [rdi + 2*rdx + 96]
	vpsrlw ymm1, ymm1, 8
	vpsrlw ymm0, ymm0, 8
	vpsrlw ymm2, ymm2, 8
	vpsrlw ymm3, ymm3, 8
	vextracti128 xmm5, ymm1, 1
	vextracti128 xmm4, ymm0, 1
	vextracti128 xmm6, ymm2, 1
	vpackuswb xmm1, xmm1, xmm5
	vextracti128 xmm5, ymm3, 1
	vpackuswb xmm0, xmm0, xmm4
	vpackuswb xmm2, xmm2, xmm6
	vpackuswb xmm3, xmm3, xmm5
	vmovdqu xmmword ptr [r13 + rdx], xmm0
	vmovdqu xmmword ptr [r13 + rdx + 16], xmm1
	vmovdqu xmmword ptr [r13 + rdx + 32], xmm2
	vmovdqu xmmword ptr [r13 + rdx + 48], xmm3
	add rdx, 64
	cmp rcx, rdx
	jne .L4d41f
	cmp rcx, rax
	je .L4d4f2
	test al, 56
	je .L4d4e0
.L4d4a0:
	vpbroadcastq xmm0, qword ptr [rip + long_cfae8]
	mov rdx, rcx
	mov ecx, eax
	and ecx, 2147483640
.L4d4b4:
	vmovdqu xmm1, xmmword ptr [rdi + 2*rdx]
	vpshufb xmm1, xmm1, xmm0
	vmovq qword ptr [r13 + rdx], xmm1
	add rdx, 8
	cmp rcx, rdx
	jne .L4d4b4
	cmp rcx, rax
	je .L4d4f2
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L4d4e0:
	movzx edx, byte ptr [rdi + 2*rcx + 1]
	mov byte ptr [r13 + rcx], dl
	inc rcx
	cmp rax, rcx
	jne .L4d4e0
.L4d4f2:
	vzeroupper
	call qword ptr [rip + free_ptr]
	mov r14, r13
.L4d4fe:
	vmovdqa xmm0, xmmword ptr [rsp + 32]
	xor edi, edi
	vmovd esi, xmm0
	vpextrd edx, xmm0, 1
	movsxd rax, esi
	movsxd rcx, edx
	imul rcx, rax
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L4d520:
	cmp rcx, rdi
	je .L4d5c9
	cmp byte ptr [r14 + 4*rdi + 3], -17
	lea rdi, [rdi + 1]
	ja .L4d520
	test edx, edx
	jle .L4dedb
	vmovdqa xmm1, xmmword ptr [rsp + 32]
	mov ecx, edx
	mov edi, esi
	vpxor xmm0, xmm0, xmm0
	xor r8d, r8d
	jmp .L4d55f
.L4d550:
	inc r8
	mov r9, r8
	cmp r9, rcx
	je .L4dee5
.L4d55f:
	test esi, esi
	jle .L4d550
	mov r10, r8
	lea r9, [r8 + 1]
	xor r11d, r11d
	imul r10, rax
	jmp .L4d5a8
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L4d580:
	vmovd xmm2, r11d
	inc r11
	vpinsrd xmm2, xmm2, r8d, 1
	vpminsd xmm1, xmm1, xmm2
	vmovd xmm2, r11d
	vpinsrd xmm2, xmm2, r9d, 1
	vpmaxsd xmm0, xmm0, xmm2
	cmp r11, rdi
	je .L4d5bc
.L4d5a8:
	lea rbx, [r11 + r10]
	cmp byte ptr [r14 + 4*rbx + 3], 3
	ja .L4d580
	inc r11
	cmp r11, rdi
	jne .L4d5a8
.L4d5bc:
	mov r8, r9
	cmp r9, rcx
	jne .L4d55f
	jmp .L4dee5
.L4d5c9:
	vcvtdq2ps xmm0, xmmword ptr [rsp + 32]
	.byte 0xc5,0xfb,0x12,0x0d,0xf9,0x24,0x08,0x00
	vmovss xmm3, dword ptr [rip + int_da7c8]
	mov rdi, r14
	mov r14d, 1
	mov qword ptr [rsp + 24], rdi
	vdivps xmm1, xmm1, xmm0
	vmovshdup xmm2, xmm1
	vminss xmm1, xmm1, xmm2
	vminss xmm1, xmm1, dword ptr [rip + int_da7a0]
	vmulss xmm2, xmm1, xmm0
	vmovshdup xmm0, xmm0
	vmulss xmm0, xmm1, xmm0
	vaddss xmm2, xmm2, xmm3
	vaddss xmm0, xmm0, xmm3
	vcvttss2si r15d, xmm2
	vcvttss2si eax, xmm0
	cmp r15d, 2
	cmovl r15d, r14d
	cmp eax, 2
	cmovge r14d, eax
	mov ecx, r15d
	mov r8d, r14d
	call img_resize
	test rax, rax
	je .L4decb
	mov rbx, qword ptr [rsp + 272]
	mov qword ptr [rsp + 128], rax
	mov edi, 7360
	movabs rax, 31610959298561
	mov word ptr [rbx], r15w
	mov word ptr [rbx + 2], r14w
	mov qword ptr [rbx + 4], rax
	call qword ptr [rip + malloc_ptr]
	mov qword ptr [rbx + 16], rax
	test rax, rax
	je .L4f20f
	vbroadcastss xmm2, dword ptr [rip + int_da794]
	.byte 0xc5,0xfb,0x12,0x0d,0x60,0x24,0x08,0x00
	vbroadcastss xmm0, dword ptr [rip + int_da820]
	vbroadcastss xmm13, dword ptr [rip + int_da7c8]
	vbroadcastss xmm10, dword ptr [rip + int_da7d4]
	vbroadcastss xmm11, dword ptr [rip + int_da830]
	vmovss xmm3, dword ptr [rip + int_da854]
	vbroadcastss xmm4, dword ptr [rip + int_da854]
	vbroadcastss xmm6, dword ptr [rip + int_da828]
	mov rdi, qword ptr [rsp + 128]
	add rbx, 16
	lea ecx, [r15 - 1]
	lea edx, [r14 - 1]
	mov esi, r15d
	xor r8d, r8d
	vpxor xmm5, xmm5, xmm5
	mov qword ptr [rsp + 256], r15
	mov qword ptr [rsp + 272], rbx
	lea rbx, [rsp + 936]
	vmovaps xmmword ptr [rsp + 64], xmm2
	vmovaps xmmword ptr [rsp + 112], xmm1
	.byte 0xc5,0xfb,0x12,0x15,0x00,0x23,0x08,0x00
	.byte 0xc5,0xfb,0x12,0x0d,0xf8,0x23,0x08,0x00
	vmovaps xmmword ptr [rsp + 192], xmm0
	vmovaps xmmword ptr [rsp + 320], xmm13
	vmovaps xmmword ptr [rsp + 288], xmm10
	vmovaps xmmword ptr [rsp + 144], xmm11
	vmovaps xmmword ptr [rsp + 80], xmm2
	vmovaps xmmword ptr [rsp + 160], xmm1
	jmp .L4d775
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L4d760:
	mov r8, qword ptr [rsp + 480]
	inc r8d
	cmp r8d, 23
	je .L4f1f9
.L4d775:
	mov qword ptr [rsp + 480], r8
	lea r12d, [4*r8]
	xor r8d, r8d
	jmp .L4d7cd
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L4d790:
	mov r8, qword ptr [rsp + 48]
	shl r10d, 16
	mov rax, qword ptr [rsp + 32]
	mov r15, qword ptr [rsp + 256]
	lea rbx, [rsp + 936]
	or r10d, edi
	mov rdi, qword ptr [rsp + 128]
	mov dword ptr [rax], r10d
	mov dword ptr [rax + 4], r9d
	inc r8d
	add rax, 8
	cmp r8d, 40
	je .L4d760
.L4d7cd:
	vbroadcastss xmm1, dword ptr [rip + int_da780]
	vxorps xmm0, xmm0, xmm0
	mov qword ptr [rsp + 32], rax
	mov qword ptr [rsp + 48], r8
	lea eax, [4*r8]
	lea r11, [rsp + 928]
	xor r8d, r8d
	vmovups ymmword ptr [rsp + 1088], ymm0
	vmovups ymmword ptr [rsp + 1056], ymm0
	vmovups ymmword ptr [rsp + 1024], ymm0
	vmovups ymmword ptr [rsp + 992], ymm0
	vmovups ymmword ptr [rsp + 960], ymm0
	vmovups ymmword ptr [rsp + 928], ymm0
	vmovaps xmmword ptr [rsp + 400], xmm1
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L4d840:
	mov r10d, r8d
	mov r9d, r8d
	and r10d, 3
	shr r9d, 2
	or r10d, eax
	add r9d, r12d
	cmp r10d, r15d
	cmovae r10d, ecx
	cmp r9d, r14d
	cmovae r9d, edx
	movsxd r10, r10d
	inc r8
	movsxd r9, r9d
	imul r9, rsi
	add r10, r9
	shl r10, 4
	mov r9d, dword ptr [rdi + r10 + 8]
	mov r10, qword ptr [rdi + r10]
	mov dword ptr [r11 + 8], r9d
	mov qword ptr [r11], r10
	add r11, 12
	cmp r8, 16
	jne .L4d840
	vxorps xmm0, xmm0, xmm0
	xor eax, eax
	vxorps xmm1, xmm1, xmm1
	mov rdi, rbx
	xor r8d, r8d
	jmp .L4d8bd
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L4d8b0:
	inc rax
	add rdi, 12
	cmp rax, 16
	je .L4d8e0
.L4d8bd:
	cmp byte ptr [rsp + rax + 400], 0
	je .L4d8b0
	vmovsd xmm2, qword ptr [rdi - 8]
	vaddss xmm1, xmm1, dword ptr [rdi]
	inc r8d
	vaddps xmm0, xmm0, xmm2
	jmp .L4d8b0
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L4d8e0:
	cmp r8d, 1
	mov eax, r8d
	vpxor xmm14, xmm14, xmm14
	vpxor xmm15, xmm15, xmm15
	vpxor xmm9, xmm9, xmm9
	vpxor xmm8, xmm8, xmm8
	adc eax, 0
	xor edi, edi
	vxorps xmm12, xmm12, xmm12
	vcvtsi2ss xmm2, xmm12, eax
	mov rax, rbx
	vbroadcastss xmm7, xmm2
	vdivss xmm10, xmm1, xmm2
	vxorps xmm1, xmm1, xmm1
	vdivps xmm13, xmm0, xmm7
	vxorps xmm0, xmm0, xmm0
	jmp .L4d93d
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L4d930:
	inc rdi
	add rax, 12
	cmp rdi, 16
	je .L4d990
.L4d93d:
	cmp byte ptr [rsp + rdi + 400], 0
	je .L4d930
	vmovsd xmm7, qword ptr [rax - 8]
	vmovss xmm2, dword ptr [rax]
	vsubps xmm7, xmm7, xmm13
	vsubss xmm2, xmm2, xmm10
	vbroadcastss xmm11, xmm7
	vbroadcastss xmm12, xmm2
	vfmadd231ss xmm15, xmm2, xmm7
	vfmadd231ss xmm0, xmm2, xmm2
	vfmadd231ps xmm9, xmm7, xmm11
	vmovshdup xmm11, xmm7
	vfmadd231ps xmm14, xmm7, xmm12
	vfmadd231ps xmm8, xmm7, xmm11
	vfmadd231ss xmm1, xmm2, xmm11
	jmp .L4d930
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L4d990:
	vbroadcastss xmm2, dword ptr [rip + int_da7a0]
	vmovss xmm7, dword ptr [rip + int_da7a0]
	mov eax, 8
	jmp .L4d9db
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L4d9b0:
	vmovss xmm7, dword ptr [rip + int_da828]
.L4d9b8:
	vbroadcastss xmm11, xmm12
	dec eax
	vdivps xmm2, xmm2, xmm11
	vmovd xmm11, edi
	vpbroadcastb xmm11, xmm11
	vpslld xmm11, xmm11, 31
	vblendvps xmm2, xmm6, xmm2, xmm11
	je .L4da50
.L4d9db:
	vmovshdup xmm11, xmm2
	vmulps xmm12, xmm8, xmm11
	vmulss xmm11, xmm11, xmm1
	vfmadd231ss xmm11, xmm15, xmm2
	vbroadcastss xmm2, xmm2
	vfmadd213ps xmm2, xmm9, xmm12
	vfmadd231ss xmm11, xmm0, xmm7
	vbroadcastss xmm7, xmm7
	vfmadd213ps xmm7, xmm14, xmm2
	vaddss xmm11, xmm11, xmm3
	vaddps xmm2, xmm7, xmm4
	vmovaps xmm7, xmm2
	vmovshdup xmm12, xmm2
	vfmadd213ss xmm7, xmm2, xmm5
	vfmadd213ss xmm12, xmm12, xmm7
	vfmadd231ss xmm12, xmm11, xmm11
	vsqrtss xmm12, xmm12, xmm12
	vucomiss xmm12, xmm5
	seta dil
	jbe .L4d9b0
	vdivss xmm7, xmm11, xmm12
	jmp .L4d9b8
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L4da50:
	vmovshdup xmm8, xmm13
	vmovshdup xmm1, xmm2
	vxorps xmm0, xmm0, xmm0
	mov rax, rbx
	xor edi, edi
	vxorps xmm9, xmm9, xmm9
	jmp .L4da86
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L4da70:
	vminss xmm0, xmm11, xmm0
	vmaxss xmm9, xmm11, xmm9
	inc rdi
	add rax, 12
	cmp rdi, 16
	je .L4dad0
.L4da86:
	cmp byte ptr [rsp + rdi + 400], 0
	vxorps xmm11, xmm11, xmm11
	je .L4da70
	vmovss xmm11, dword ptr [rax - 8]
	vmovss xmm12, dword ptr [rax - 4]
	vsubss xmm11, xmm11, xmm13
	vsubss xmm12, xmm12, xmm8
	vfmadd213ss xmm11, xmm2, xmm5
	vfmadd213ss xmm12, xmm1, xmm11
	vmovss xmm11, dword ptr [rax]
	vsubss xmm11, xmm11, xmm10
	vfmadd213ss xmm11, xmm7, xmm12
	jmp .L4da70
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L4dad0:
	vmovaps xmm11, xmm2
	vxorps xmm12, xmm12, xmm12
	vxorps xmm14, xmm14, xmm14
	vfmadd213ss xmm11, xmm9, xmm13
	vucomiss xmm12, xmm11
	ja .L4db04
	vucomiss xmm11, dword ptr [rip + int_da820]
	vmovss xmm14, dword ptr [rip + int_da7e4]
	ja .L4db04
	vmulss xmm14, xmm11, dword ptr [rip + int_da7e8]
.L4db04:
	vmovaps xmm11, xmm1
	vfmadd213ss xmm11, xmm9, xmm8
	vucomiss xmm12, xmm11
	ja .L4db2e
	vucomiss xmm11, dword ptr [rip + int_da820]
	vmovss xmm12, dword ptr [rip + int_da800]
	ja .L4db2e
	vmulss xmm12, xmm11, dword ptr [rip + int_da844]
.L4db2e:
	vfmadd213ss xmm9, xmm7, xmm10
	vxorps xmm15, xmm15, xmm15
	vxorps xmm11, xmm11, xmm11
	vucomiss xmm15, xmm9
	ja .L4db5e
	vucomiss xmm9, dword ptr [rip + int_da820]
	vmovss xmm11, dword ptr [rip + int_da7e4]
	ja .L4db5e
	vmulss xmm11, xmm9, dword ptr [rip + int_da7e8]
.L4db5e:
	vfmadd213ss xmm2, xmm0, xmm13
	vmovss xmm9, dword ptr [rip + int_da820]
	vucomiss xmm15, xmm2
	ja .L4db88
	vmovss xmm15, dword ptr [rip + int_da7e4]
	vucomiss xmm2, xmm9
	ja .L4db88
	vmulss xmm15, xmm2, dword ptr [rip + int_da7e8]
.L4db88:
	vfmadd213ss xmm1, xmm0, xmm8
	vmovaps xmm13, xmmword ptr [rsp + 320]
	vxorps xmm2, xmm2, xmm2
	vxorps xmm8, xmm8, xmm8
	vucomiss xmm2, xmm1
	ja .L4dbbc
	vmovss xmm8, dword ptr [rip + int_da800]
	vucomiss xmm1, xmm9
	ja .L4dbbc
	vmulss xmm8, xmm1, dword ptr [rip + int_da844]
.L4dbbc:
	vfmadd213ss xmm7, xmm0, xmm10
	vdivss xmm0, xmm12, xmm9
	vmovss xmm10, dword ptr [rip + int_da7c8]
	vucomiss xmm2, xmm7
	vaddss xmm0, xmm10, xmm0
	vcvttss2si rax, xmm0
	vdivss xmm0, xmm14, xmm9
	vaddss xmm0, xmm10, xmm0
	vcvttss2si rdi, xmm0
	vdivss xmm0, xmm11, xmm9
	vaddss xmm0, xmm10, xmm0
	vcvttss2si r9, xmm0
	ja .L4dc10
	vmovss xmm2, dword ptr [rip + int_da7e4]
	vucomiss xmm7, xmm9
	ja .L4dc10
	vmulss xmm2, xmm7, dword ptr [rip + int_da7e8]
.L4dc10:
	vinsertps xmm0, xmm8, xmm15, 16
	vmovaps xmm15, xmmword ptr [rsp + 192]
	vdivss xmm1, xmm2, xmm9
	shl edi, 11
	shl eax, 5
	vmovdqa xmm14, xmmword ptr [rsp + 112]
	vmovdqa xmm11, xmmword ptr [rsp + 80]
	vmovaps xmm12, xmmword ptr [rsp + 160]
	or eax, edi
	or eax, r9d
	vdivps xmm0, xmm0, xmm15
	vaddss xmm1, xmm10, xmm1
	vcvttss2si rdi, xmm1
	vaddps xmm0, xmm13, xmm0
	vcvttps2dq xmm1, xmm0
	vsubps xmm0, xmm0, xmmword ptr [rsp + 64]
	vpsrad xmm2, xmm1, 31
	vcvttps2dq xmm0, xmm0
	vpand xmm0, xmm0, xmm2
	vmovss xmm2, dword ptr [rip + int_da7e8]
	vpor xmm0, xmm1, xmm0
	vpsllvd xmm0, xmm0, xmmword ptr [rip + block_cfd40]
	vpshufd xmm1, xmm0, 85
	vpor xmm0, xmm0, xmm1
	vmovd r10d, xmm0
	or r10d, edi
	cmp eax, r10d
	mov r9d, r10d
	cmova r9d, eax
	cmovb r10d, eax
	cmp r8d, 16
	mov edi, r9d
	cmovl edi, r10d
	cmovl r10d, r9d
	mov eax, edi
	mov r9d, r10d
	vmovd xmm7, r10d
	and eax, 31
	and r9d, 31
	vcvtsi2ss xmm0, xmm3, eax
	vpbroadcastd xmm7, xmm7
	vpsrlvd xmm7, xmm7, xmm14
	vmulss xmm0, xmm9, xmm0
	vpand xmm7, xmm11, xmm7
	vcvtdq2ps xmm7, xmm7
	vdivss xmm0, xmm0, xmm2
	vmulps xmm7, xmm15, xmm7
	vdivps xmm7, xmm7, xmm12
	vcvtsi2ss xmm1, xmm3, r9d
	vmovss dword ptr [rsp + 584], xmm0
	vmulss xmm1, xmm9, xmm1
	vdivss xmm1, xmm1, xmm2
	vmovd xmm2, edi
	vpbroadcastd xmm2, xmm2
	vpsrlvd xmm2, xmm2, xmm14
	vpand xmm2, xmm11, xmm2
	vcvtdq2ps xmm2, xmm2
	vmovss dword ptr [rsp + 596], xmm1
	vmulps xmm2, xmm15, xmm2
	vdivps xmm2, xmm2, xmm12
	vmovlps qword ptr [rsp + 576], xmm2
	vmovlps qword ptr [rsp + 588], xmm7
	cmp r8d, 16
	jge .L4dd80
	vaddss xmm9, xmm0, xmm1
	vmovaps xmm11, xmmword ptr [rsp + 144]
	vmovss xmm12, dword ptr [rip + int_da7d4]
	vmovss xmm14, dword ptr [rip + int_da830]
	vaddps xmm8, xmm2, xmm7
	mov r8d, 3
	vmulss xmm9, xmm9, xmm10
	vmovaps xmm10, xmmword ptr [rsp + 288]
	vmulps xmm8, xmm8, xmm13
	jmp .L4ddc5
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L4dd80:
	vmovaps xmm10, xmmword ptr [rsp + 288]
	vmovss xmm12, dword ptr [rip + int_da7d4]
	vmovaps xmm11, xmmword ptr [rsp + 144]
	vmovss xmm14, dword ptr [rip + int_da830]
	vmovaps xmm9, xmm1
	mov r8d, 4
	vmovaps xmm8, xmm10
	vfmadd231ss xmm9, xmm0, xmm12
	vfmadd213ps xmm8, xmm2, xmm7
	vdivss xmm9, xmm9, xmm14
	vdivps xmm8, xmm8, xmm11
.L4ddc5:
	vfmadd213ps xmm7, xmm10, xmm2
	vfmadd231ss xmm0, xmm1, xmm12
	vmovss xmm15, dword ptr [rip + int_da810]
	xor eax, eax
	xor r9d, r9d
	vmovlps qword ptr [rsp + 600], xmm8
	vdivps xmm2, xmm7, xmm11
	vdivss xmm0, xmm0, xmm14
	vmovlps qword ptr [rsp + 612], xmm2
	vmovss dword ptr [rsp + 608], xmm9
	vmovss dword ptr [rsp + 620], xmm0
	jmp .L4de36
	.byte 0x0f,0x1f,0x40,0x00
.L4de10:
	test r15b, r15b
	mov r11d, 3
	cmove r13d, r11d
	lea r11d, [rax + rax]
	inc rax
	shlx r11d, r13d, r11d
	or r9d, r11d
	cmp rax, 16
	je .L4d790
.L4de36:
	movzx r15d, byte ptr [rsp + rax + 400]
	mov r13d, 0
	test r15b, r15b
	je .L4de10
	cmp edi, r10d
	je .L4de10
	lea r11, [rax + 2*rax]
	lea rbx, [rsp + 584]
	vmovaps xmm7, xmm15
	xor r13d, r13d
	vmovss xmm0, dword ptr [rsp + 4*r11 + 928]
	vmovss xmm1, dword ptr [rsp + 4*r11 + 932]
	vmovss xmm2, dword ptr [rsp + 4*r11 + 936]
	xor r11d, r11d
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L4de90:
	vsubss xmm8, xmm0, dword ptr [rbx - 8]
	vsubss xmm9, xmm1, dword ptr [rbx - 4]
	vsubss xmm10, xmm2, dword ptr [rbx]
	vfmadd213ss xmm8, xmm8, xmm5
	vfmadd213ss xmm9, xmm9, xmm8
	vfmadd213ss xmm10, xmm10, xmm9
	vucomiss xmm7, xmm10
	vminss xmm7, xmm10, xmm7
	cmova r13d, r11d
	inc r11
	add rbx, 12
	cmp r8, r11
	jne .L4de90
	jmp .L4de10
.L4decb:
	mov r14, qword ptr [rsp + 24]
	mov r15d, 4294967295
	jmp .L4f22b
.L4dedb:
	vmovdqa xmm1, xmmword ptr [rsp + 32]
	vpxor xmm0, xmm0, xmm0
.L4dee5:
	vpcmpgtd xmm2, xmm0, xmm1
	mov r15d, 4294967295
	vmovd eax, xmm2
	test al, 1
	je .L4f22b
	vpsubd xmm4, xmm0, xmm1
	vpextrd edi, xmm4, 1
	vmovd ecx, xmm4
	cmp ecx, edi
	mov eax, edi
	cmovg eax, ecx
	cmp r12d, 256
	jne .L4df66
	cmp ecx, edi
	mov r12d, 480
	cmovl edi, ecx
	cmp eax, 480
	vxorps xmm11, xmm11, xmm11
	vcvtsi2ss xmm2, xmm11, edi
	mov edi, 480
	cmovl edi, eax
	vxorps xmm11, xmm11, xmm11
	vcvtsi2ss xmm3, xmm11, edi
	vmulss xmm3, xmm2, xmm3
	vxorps xmm11, xmm11, xmm11
	vcvtsi2ss xmm2, xmm11, eax
	vmulss xmm5, xmm2, dword ptr [rip + int_da7c4]
	vucomiss xmm5, xmm3
	jae .L4df6f
	mov r12d, 256
	jmp .L4df6f
.L4df66:
	vxorps xmm11, xmm11, xmm11
	vcvtsi2ss xmm2, xmm11, eax
.L4df6f:
	vxorps xmm11, xmm11, xmm11
	vcvtsi2ss xmm3, xmm11, r12d
	vcvtdq2ps xmm4, xmm4
	vpbroadcastd xmm8, dword ptr [rip + int_da840]
	vdivss xmm2, xmm3, xmm2
	vmovss xmm3, dword ptr [rip + int_da7a0]
	vminss xmm2, xmm2, xmm3
	vbroadcastss xmm5, xmm2
	vmulps xmm4, xmm5, xmm4
	vroundps xmm4, xmm4, 10
	vcvttps2dq xmm5, xmm4
	vpbroadcastd xmm4, dword ptr [rip + int_da7fc]
	vcvtdq2ps xmm7, xmm5
	vpaddd xmm4, xmm5, xmm4
	vpsrad xmm6, xmm4, 31
	vpsrld xmm6, xmm6, 27
	vpaddd xmm4, xmm4, xmm6
	vpcmpeqd xmm6, xmm6, xmm6
	vpsrad xmm4, xmm4, 5
	vpextrd r10d, xmm4, 1
	vmovd ecx, xmm4
	vpaddd xmm4, xmm4, xmm6
	vpslld xmm6, xmm4, 5
	vpaddd xmm6, xmm8, xmm6
	vpxor xmm8, xmm8, xmm8
	mov eax, r10d
	vcvtdq2ps xmm6, xmm6
	vpcmpeqd xmm8, xmm8, xmm4
	imul eax, ecx
	vpmovsxdq xmm8, xmm8
	vmovmskpd r11d, xmm8
	vdivps xmm9, xmm6, xmm7
	mov r9d, r11d
	shr r9b
	vmovshdup xmm6, xmm9
	test r11b, 1
	jne .L4e054
	test r9b, r9b
	jne .L4e054
	vmovss xmm10, dword ptr [rip + int_da790]
	vminss xmm8, xmm9, xmm6
	vminss xmm8, xmm8, xmm3
	vucomiss xmm10, xmm8
	ja .L4e054
	vmovd edi, xmm4
	vpextrd r8d, xmm4, 1
	imul r8d, edi
	mov edi, eax
	cmp r8d, eax
	jge .L4e056
	vmovaps xmm3, xmm8
	mov edi, r8d
	jmp .L4e056
.L4e054:
	mov edi, eax
.L4e056:
	mov r8d, r10d
	vmovshdup xmm10, xmm7
	shl r8d, 5
	add r8d, -2
	vcvtsi2ss xmm8, xmm11, r8d
	vpextrd r8d, xmm5, 1
	add r8d, 62
	cmp r8d, 63
	setb bl
	vdivss xmm8, xmm8, xmm10
	or bl, r11b
	test bl, 1
	jne .L4e0c6
	vminss xmm9, xmm9, xmm8
	vminss xmm9, xmm9, dword ptr [rip + int_da7a0]
	vmovss xmm10, dword ptr [rip + int_da790]
	vucomiss xmm10, xmm9
	ja .L4e0c6
	vmovd r11d, xmm4
	imul r11d, r10d
	cmp r11d, edi
	jg .L4e0c6
	jne .L4e0bf
	cmp edi, eax
	je .L4e0c6
	vucomiss xmm3, xmm9
	jae .L4e0c6
.L4e0bf:
	vmovaps xmm3, xmm9
	mov edi, r11d
.L4e0c6:
	mov r10d, ecx
	shl r10d, 5
	add r10d, -2
	vcvtsi2ss xmm9, xmm11, r10d
	vmovd r10d, xmm5
	add r10d, 62
	cmp r10d, 63
	setb r11b
	vdivss xmm7, xmm9, xmm7
	or r11b, r9b
	jne .L4e12c
	vminss xmm5, xmm7, xmm6
	vminss xmm5, xmm5, dword ptr [rip + int_da7a0]
	vmovss xmm9, dword ptr [rip + int_da790]
	vucomiss xmm9, xmm5
	ja .L4e12c
	vpextrd r9d, xmm4, 1
	imul r9d, ecx
	cmp r9d, edi
	jg .L4e12c
	jne .L4e125
	cmp edi, eax
	je .L4e12c
	vucomiss xmm3, xmm5
	jae .L4e12c
.L4e125:
	vmovaps xmm3, xmm5
	mov edi, r9d
.L4e12c:
	vminss xmm4, xmm7, xmm8
	vminss xmm4, xmm4, dword ptr [rip + int_da7a0]
	vmovaps xmm5, xmm3
	cmp eax, edi
	jge .L4e145
	vmovaps xmm5, xmm4
.L4e145:
	vmovaps xmm6, xmm3
	cmp r8d, 63
	jb .L4e15e
	vcmpltss xmm4, xmm4, dword ptr [rip + int_da790]
	vblendvps xmm6, xmm5, xmm3, xmm4
.L4e15e:
	cmp r10d, 63
	jb .L4e168
	vmovaps xmm3, xmm6
.L4e168:
	vmulss xmm2, xmm2, xmm3
	vcvtdq2ps xmm3, xmmword ptr [rsp + 32]
	vbroadcastss xmm5, dword ptr [rip + int_da7c8]
	vpbroadcastd xmm4, dword ptr [rip + int_da804]
	vcvtdq2ps xmm0, xmm0
	vcvtdq2ps xmm1, xmm1
	vbroadcastss xmm2, xmm2
	vmulps xmm0, xmm2, xmm0
	vmulps xmm1, xmm2, xmm1
	vaddps xmm0, xmm0, xmm5
	vcvttps2dq xmm0, xmm0
	vmulps xmm3, xmm2, xmm3
	vpcmpeqd xmm2, xmm2, xmm2
	vpsubd xmm0, xmm0, xmm2
	vaddps xmm3, xmm3, xmm5
	vcvttps2dq xmm3, xmm3
	vpmaxsd xmm3, xmm3, xmm4
	vcvttps2dq xmm4, xmm1
	vmovd xmm1, r12d
	vpbroadcastd xmm1, xmm1
	vpaddd xmm1, xmm1, xmm4
	vpminsd xmm1, xmm1, xmm3
	vpminsd xmm0, xmm1, xmm0
	vpsubd xmm1, xmm0, xmm4
	vpxor xmm0, xmm0, xmm0
	vpcmpgtd xmm0, xmm1, xmm0
	vpmovsxdq xmm0, xmm0
	vtestpd xmm0, xmm2
	jae .L4f22b
	vmovd ebx, xmm3
	vpextrd r8d, xmm3, 1
	mov rdi, r14
	vmovdqa xmmword ptr [rsp + 32], xmm1
	vmovdqa xmmword ptr [rsp + 256], xmm4
	vmovaps xmmword ptr [rsp + 832], xmm5
	vmovdqa xmmword ptr [rsp + 48], xmm3
	mov ecx, ebx
	call img_resize
	test rax, rax
	je .L4f22b
	vmovdqa xmm0, xmmword ptr [rsp + 32]
	mov r12, rax
	lea rdi, [rsp + 928]
	mov edx, 1024
	xor esi, esi
	mov qword ptr [rsp + 24], r14
	xor r14d, r14d
	vmovd r15d, xmm0
	lea eax, [r15 + 3]
	mov dword ptr [rsp + 224], eax
	call qword ptr [rip + memset_ptr]
	vmovdqa xmm0, xmmword ptr [rsp + 256]
	mov ebx, ebx
	mov r11, r15
	mov rsi, rbx
	shl rsi, 4
	vmovd eax, xmm0
	movsxd rcx, eax
	vpextrd eax, xmm0, 1
	vmovaps xmm0, xmmword ptr [rsp + 32]
	mov qword ptr [rsp + 456], rcx
	mov dword ptr [rsp + 184], eax
	cdqe
	imul rax, rbx
	add rax, rcx
	xor ecx, ecx
	vextractps r15d, xmm0, 1
	vmovdqa xmm0, xmmword ptr [rsp + 48]
	shl rax, 4
	lea rdx, [rax + r12 + 12]
	xor eax, eax
	jmp .L4e2c9
.L4e2be:
	inc r14
	add rdx, rsi
	cmp r14, r15
	je .L4e30c
.L4e2c9:
	mov rdi, rdx
	mov r8, r11
	jmp .L4e2e9
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L4e2e0:
	add rdi, 16
	dec r8
	je .L4e2be
.L4e2e9:
	vcvttss2si r9d, dword ptr [rdi]
	cmp r9d, 32
	jl .L4e2e0
	mov r10d, r9d
	inc eax
	inc dword ptr [rsp + 4*r10 + 928]
	cmp r9d, 240
	sbb ecx, -1
	jmp .L4e2e0
.L4e30c:
	shr dword ptr [rsp + 224], 2
	lea edx, [r15 + 3]
	mov qword ptr [rsp + 376], rbx
	mov bl, -1
	mov qword ptr [rsp + 240], r11
	mov qword ptr [rsp + 128], r12
	mov qword ptr [rsp + 144], r15
	shr edx, 2
	mov dword ptr [rsp + 396], edx
	test eax, eax
	je .L4e37d
	mov r14, qword ptr [rsp + 272]
	add ecx, ecx
	lea ecx, [rcx + 4*rcx]
	cmp ecx, eax
	jge .L4e385
	xor ecx, ecx
	xor edx, edx
.L4e35d:
	add edx, dword ptr [rsp + 4*rcx + 928]
	lea esi, [rdx + rdx]
	cmp esi, eax
	jg .L4e379
	inc rcx
	cmp rcx, 255
	jne .L4e35d
	jmp .L4e385
.L4e379:
	mov ebx, ecx
	jmp .L4e385
.L4e37d:
	mov r14, qword ptr [rsp + 272]
.L4e385:
	mov edx, dword ptr [rsp + 396]
	mov r15, qword ptr [rsp + 240]
	mov r12, qword ptr [rsp + 144]
	vpshuflw xmm0, xmm0, 232
	mov edi, 1
	vmovd dword ptr [r14], xmm0
	mov esi, edx
	imul esi, dword ptr [rsp + 224]
	mov eax, r15d
	mov ecx, r12d
	shl eax, 11
	shl ecx, 19
	add eax, 63488
	add ecx, 16252928
	and eax, 4294901760
	and ecx, 4278190080
	or ecx, eax
	or ecx, 3
	mov dword ptr [r14 + 4], ecx
	shl esi, 4
	add esi, 16
	mov dword ptr [r14 + 8], esi
	call qword ptr [rip + calloc_ptr]
	mov qword ptr [r14 + 16], rax
	test rax, rax
	je .L4f20f
	mov rdx, qword ptr [rsp + 456]
	vbroadcastss xmm0, dword ptr [rip + int_da81c]
	vbroadcastss xmm11, dword ptr [rip + int_da854]
	vbroadcastss ymm3, dword ptr [rip + int_da820]
	vbroadcastss ymm2, dword ptr [rip + int_da814]
	vbroadcastss xmm1, dword ptr [rip + int_da7e0]
	mov ecx, dword ptr [rsp + 184]
	vmovss xmm5, dword ptr [rip + int_da7c8]
	vmovss xmm10, dword ptr [rip + int_da7a0]
	vmovss xmm14, dword ptr [rip + int_da810]
	mov rdi, qword ptr [rsp + 128]
	add r14, 16
	lea r13, [rsp + 940]
	vpxor xmm13, xmm13, xmm13
	mov r10, r15
	mov qword ptr [rsp + 272], r14
	lea r14, [rip + data_dd1c0]
	mov word ptr [rax], dx
	mov word ptr [rax + 2], cx
	mov word ptr [rax + 4], r15w
	mov word ptr [rax + 6], r12w
	mov byte ptr [rax + 8], -1
	mov byte ptr [rax + 9], bl
	mov rbx, qword ptr [rsp + 376]
	mov r9, rdx
	add rax, 16
	xor ecx, ecx
	mov r15, r12
	vmovaps xmmword ptr [rsp + 912], xmm0
	vmovaps ymmword ptr [rsp + 288], ymm3
	vmovaps ymmword ptr [rsp + 480], ymm2
	vmovaps xmmword ptr [rsp + 432], xmm1
	vmovaps xmmword ptr [rsp + 880], xmm11
	jmp .L4e4ee
.L4e4d7:
	mov rcx, qword ptr [rsp + 856]
	inc ecx
	cmp ecx, dword ptr [rsp + 396]
	je .L4f1f9
.L4e4ee:
	mov qword ptr [rsp + 856], rcx
	lea ecx, [4*rcx]
	mov dword ptr [rsp + 160], ecx
	xor ecx, ecx
	jmp .L4e6c2
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L4e510:
	vpbroadcastb xmm0, byte ptr [rip + byte_dc305]
	mov eax, dword ptr [rsp + 232]
	vmovaps xmm11, xmmword ptr [rsp + 880]
	mov r9d, dword ptr [rsp + 248]
	mov dword ptr [rsp + 32], edi
	mov esi, dword ptr [rsp + 104]
	mov edx, dword ptr [rsp + 96]
	mov ecx, dword ptr [rsp + 216]
	mov rdi, qword ptr [rsp + 128]
	mov r10, qword ptr [rsp + 240]
	mov rbx, qword ptr [rsp + 376]
	mov dword ptr [rsp + 256], eax
	mov rax, r8
	mov r8d, dword ptr [rsp + 136]
	mov r9d, r9d
	vpsubb xmm1, xmm0, xmm1
.L4e575:
	shl r12d, 7
	shl r8d, 7
	shl r11d, 7
	or r12d, dword ptr [rsp + 256]
	shl eax, 7
	shl r9, 63
	vxorps xmm13, xmm13, xmm13
	or r8d, esi
	or r11d, edx
	or eax, ecx
	vpextrb esi, xmm1, 0
	vpextrb ecx, xmm1, 1
	movsxd r8, r8d
	movsxd rdx, r11d
	shl rax, 35
	shl r8, 7
	shl rdx, 21
	add esi, esi
	shl ecx, 4
	or r8, r9
	or rax, rdx
	vpextrb edx, xmm1, 2
	mov r9, qword ptr [rsp + 456]
	or rax, r8
	shl r12, 49
	or r12, rax
	movsxd rax, dword ptr [rsp + 32]
	shl edx, 8
	or rdx, rcx
	vpextrb ecx, xmm1, 5
	or r12, 64
	shl ecx, 20
	or rax, rsi
	vpextrb esi, xmm1, 4
	or rdx, rax
	vpextrb eax, xmm1, 3
	shl esi, 16
	shl eax, 12
	or rsi, rax
	vpextrb eax, xmm1, 6
	or rcx, rsi
	vpextrb esi, xmm1, 8
	or rcx, rdx
	vpextrb edx, xmm1, 7
	shl eax, 24
	shl rsi, 32
	shl rdx, 28
	or rdx, rax
	vpextrb eax, xmm1, 9
	or rsi, rdx
	vpextrb edx, xmm1, 11
	shl rax, 36
	or rax, rsi
	shl rdx, 44
	or rax, rcx
	vpextrb ecx, xmm1, 10
	shl rcx, 40
	or rdx, rcx
	vpextrb ecx, xmm1, 12
	shl rcx, 48
	or rcx, rdx
	vpextrb edx, xmm1, 13
	shl rdx, 52
	or rdx, rcx
	vpextrb ecx, xmm1, 14
	shl rcx, 56
	or rcx, rdx
	vpextrb edx, xmm1, 15
	or rcx, rax
	mov rax, qword ptr [rsp + 384]
	shl rdx, 60
	or rdx, rcx
	mov rcx, qword ptr [rsp + 280]
	mov qword ptr [rax], r12
	mov qword ptr [rax + 8], rdx
	add rax, 16
	inc ecx
	cmp ecx, dword ptr [rsp + 224]
	je .L4e4d7
.L4e6c2:
	vxorps xmm0, xmm0, xmm0
	mov qword ptr [rsp + 384], rax
	mov qword ptr [rsp + 280], rcx
	lea eax, [4*rcx]
	lea rcx, [rsp + 576]
	xor edx, edx
	vmovups ymmword ptr [rsp + 800], ymm0
	vmovups ymmword ptr [rsp + 768], ymm0
	vmovups ymmword ptr [rsp + 736], ymm0
	vmovups ymmword ptr [rsp + 704], ymm0
	vmovups ymmword ptr [rsp + 672], ymm0
	vmovups ymmword ptr [rsp + 640], ymm0
	vmovups ymmword ptr [rsp + 608], ymm0
	vmovups ymmword ptr [rsp + 576], ymm0
	jmp .L4e74d
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L4e740:
	inc rdx
	add rcx, 16
	cmp rdx, 16
	je .L4e7a0
.L4e74d:
	mov esi, edx
	and esi, 3
	or esi, eax
	cmp esi, r10d
	jge .L4e740
	mov r8d, edx
	shr r8d, 2
	add r8d, dword ptr [rsp + 160]
	cmp r8d, r15d
	jge .L4e740
	add r8d, dword ptr [rsp + 184]
	mov esi, esi
	add rsi, r9
	movsxd r8, r8d
	imul r8, rbx
	add rsi, r8
	shl rsi, 4
	vmovups xmm0, xmmword ptr [rdi + rsi]
	vmovups xmmword ptr [rcx], xmm0
	jmp .L4e740
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L4e7a0:
	vxorps xmm2, xmm2, xmm2
	vxorps xmm1, xmm1, xmm1
	mov eax, 12
	vxorps xmm0, xmm0, xmm0
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L4e7c0:
	vbroadcastss xmm4, dword ptr [rsp + rax + 576]
	vmovsd xmm3, qword ptr [rsp + rax + 564]
	vfmadd231ss xmm1, xmm4, dword ptr [rsp + rax + 572]
	add rax, 16
	vfmadd231ps xmm2, xmm4, xmm3
	vaddss xmm0, xmm0, xmm4
	cmp rax, 268
	jne .L4e7c0
	lea rax, [rsp + 576]
	xor ecx, ecx
	vmovlps qword ptr [rsp + 864], xmm2
	vmovss dword ptr [rsp + 872], xmm1
	jmp .L4e81d
.L4e810:
	inc rcx
	add rax, 16
	cmp rcx, 16
	je .L4e880
.L4e81d:
	mov rdx, rcx
	shl rdx, 4
	vucomiss xmm5, dword ptr [rsp + rdx + 588]
	jb .L4e810
	lea rdx, [rsp + rdx + 588]
	xor esi, esi
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L4e840:
	vxorps xmm1, xmm1, xmm1
	vucomiss xmm0, xmm1
	jbe .L4e857
	vmovss xmm1, dword ptr [rsp + 4*rsi + 864]
	vdivss xmm1, xmm1, xmm0
.L4e857:
	vmovss dword ptr [rax + 4*rsi], xmm1
	vucomiss xmm5, dword ptr [rdx]
	jb .L4e810
	lea rdi, [rsi + 1]
	cmp rsi, 2
	mov rsi, rdi
	jb .L4e840
	jmp .L4e810
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L4e880:
	vmovaps xmm3, xmmword ptr [rsp + 912]
	vxorps xmm1, xmm1, xmm1
	xor eax, eax
	vxorps xmm4, xmm4, xmm4
	vmulps xmm0, xmm3, xmmword ptr [rsp + 576]
	vmulps xmm2, xmm3, xmmword ptr [rsp + 592]
	vaddps xmm0, xmm0, xmm1
	vaddps xmm0, xmm0, xmm2
	vmulps xmm2, xmm3, xmmword ptr [rsp + 608]
	vaddps xmm0, xmm0, xmm2
	vmulps xmm2, xmm3, xmmword ptr [rsp + 624]
	vaddps xmm0, xmm0, xmm2
	vmulps xmm2, xmm3, xmmword ptr [rsp + 640]
	vaddps xmm0, xmm0, xmm2
	vmulps xmm2, xmm3, xmmword ptr [rsp + 656]
	vaddps xmm0, xmm0, xmm2
	vmulps xmm2, xmm3, xmmword ptr [rsp + 672]
	vaddps xmm0, xmm0, xmm2
	vmulps xmm2, xmm3, xmmword ptr [rsp + 688]
	vaddps xmm0, xmm0, xmm2
	vmulps xmm2, xmm3, xmmword ptr [rsp + 704]
	vaddps xmm0, xmm0, xmm2
	vmulps xmm2, xmm3, xmmword ptr [rsp + 720]
	vaddps xmm0, xmm0, xmm2
	vmulps xmm2, xmm3, xmmword ptr [rsp + 736]
	vaddps xmm0, xmm0, xmm2
	vmulps xmm2, xmm3, xmmword ptr [rsp + 752]
	vaddps xmm0, xmm0, xmm2
	vmulps xmm2, xmm3, xmmword ptr [rsp + 768]
	vaddps xmm0, xmm0, xmm2
	vmulps xmm2, xmm3, xmmword ptr [rsp + 784]
	vaddps xmm0, xmm0, xmm2
	vmulps xmm2, xmm3, xmmword ptr [rsp + 800]
	vaddps xmm0, xmm0, xmm2
	vmulps xmm2, xmm3, xmmword ptr [rsp + 816]
	vxorps xmm3, xmm3, xmm3
	vaddps xmm0, xmm0, xmm2
	vxorps xmm2, xmm2, xmm2
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L4e970:
	vmovaps xmm5, xmmword ptr [rsp + rax + 576]
	add rax, 16
	vsubps xmm5, xmm5, xmm0
	vshufps xmm7, xmm5, xmm5, 85
	vbroadcastss xmm6, xmm5
	vshufps xmm8, xmm5, xmm5, 170
	vfmadd231ps xmm3, xmm5, xmm7
	vshufps xmm7, xmm5, xmm5, 255
	vfmadd231ps xmm4, xmm5, xmm6
	vfmadd231ps xmm2, xmm5, xmm8
	vfmadd231ps xmm1, xmm5, xmm7
	cmp rax, 256
	jne .L4e970
	vmovshdup xmm9, xmm3
	vucomiss xmm9, xmm4
	jbe .L4e9d0
	vmovshdup xmm7, xmm1
	vmovshdup xmm5, xmm2
	vmovshdup xmm6, xmm4
	vmovaps xmm8, xmm9
	jmp .L4e9e5
	.byte 0x66,0x90
.L4e9d0:
	vmovaps xmm9, xmm4
	vmovaps xmm5, xmm10
	vmovaps xmm8, xmm10
	vmovaps xmm6, xmm10
	vmovaps xmm7, xmm10
.L4e9e5:
	vshufpd xmm10, xmm2, xmm2, 1
	vucomiss xmm10, xmm9
	jbe .L4ea09
	vshufpd xmm7, xmm1, xmm1, 1
	vshufpd xmm8, xmm3, xmm3, 1
	vshufpd xmm6, xmm4, xmm4, 1
	vmovaps xmm9, xmm10
	vmovaps xmm5, xmm10
.L4ea09:
	vshufps xmm10, xmm1, xmm1, 255
	vucomiss xmm10, xmm9
	jbe .L4ea28
	vshufps xmm5, xmm2, xmm2, 255
	vshufps xmm8, xmm3, xmm3, 255
	vshufps xmm6, xmm4, xmm4, 255
	vmovaps xmm7, xmm10
.L4ea28:
	vmovaps xmm9, xmmword ptr [rsp + 832]
	mov eax, 8
	jmp .L4ea52
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L4ea40:
	vmovshdup xmm8, xmm6
	vshufpd xmm5, xmm6, xmm6, 1
	vshufps xmm7, xmm6, xmm6, 255
	dec eax
	je .L4eac0
.L4ea52:
	vbroadcastss xmm6, xmm6
	vbroadcastss xmm8, xmm8
	vfmadd213ps xmm6, xmm4, xmm11
	vfmadd213ps xmm8, xmm3, xmm6
	vbroadcastss xmm6, xmm5
	vbroadcastss xmm5, xmm7
	vfmadd213ps xmm6, xmm2, xmm8
	vfmadd213ps xmm5, xmm1, xmm6
	vmovaps xmm6, xmm5
	vmovshdup xmm7, xmm5
	vfmadd213ss xmm6, xmm5, xmm13
	vfmadd213ss xmm7, xmm7, xmm6
	vshufpd xmm6, xmm5, xmm5, 1
	vfmadd213ss xmm6, xmm6, xmm7
	vshufps xmm7, xmm5, xmm5, 255
	vfmadd213ss xmm7, xmm7, xmm6
	vmovaps xmm6, xmm9
	vsqrtss xmm7, xmm7, xmm7
	vucomiss xmm7, xmm13
	jbe .L4ea40
	vbroadcastss xmm6, xmm7
	vdivps xmm6, xmm5, xmm6
	jmp .L4ea40
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L4eac0:
	vinsertf128 ymm1, ymm6, xmm6, 1
	vmovshdup xmm2, xmm0
	vshufpd xmm3, xmm0, xmm0, 1
	vshufps xmm4, xmm0, xmm0, 255
	vxorps xmm9, xmm9, xmm9
	mov eax, 12
	.byte 0x66,0x90
.L4eae0:
	vmovss xmm10, dword ptr [rsp + rax + 564]
	vmovss xmm11, dword ptr [rsp + rax + 568]
	vsubss xmm10, xmm10, xmm0
	vsubss xmm11, xmm11, xmm2
	vfmadd213ss xmm10, xmm6, xmm13
	vfmadd213ss xmm11, xmm8, xmm10
	vmovss xmm10, dword ptr [rsp + rax + 572]
	vsubss xmm10, xmm10, xmm3
	vfmadd213ss xmm10, xmm5, xmm11
	vmovss xmm11, dword ptr [rsp + rax + 576]
	add rax, 16
	vsubss xmm11, xmm11, xmm4
	vfmadd213ss xmm11, xmm7, xmm10
	vbroadcastss xmm10, xmm11
	vblendps xmm11, xmm9, xmm10, 1
	vblendps xmm12, xmm9, xmm10, 2
	vcmpltps xmm11, xmm11, xmm12
	vblendvps xmm9, xmm9, xmm10, xmm11
	cmp rax, 268
	jne .L4eae0
	vshufps xmm2, xmm9, xmm9, 80
	vinsertf128 ymm0, ymm0, xmm0, 1
	xor r11d, r11d
	xor esi, esi
	xor r12d, r12d
	xor edi, edi
	xor ebx, ebx
	vpermpd ymm2, ymm2, 80
	vfmadd213ps ymm1, ymm2, ymm0
	vmovaps ymm0, ymmword ptr [rsp + 288]
	vminps ymm0, ymm0, ymm1
	vcmpnltps ymm1, ymm1, ymmword ptr [rip + block_dc0e0]
	mov dword ptr [rsp + 136], 0
	mov dword ptr [rsp + 104], 0
	mov dword ptr [rsp + 96], 0
	mov dword ptr [rsp + 216], 0
	mov dword ptr [rsp + 232], 0
	mov dword ptr [rsp + 248], 0
	vmovss dword ptr [rsp + 64], xmm14
	vandps ymm0, ymm1, ymm0
	vmovups ymmword ptr [rsp + 400], ymm0
	vxorps xmm0, xmm0, xmm0
	vmovaps xmmword ptr [rsp + 464], xmm0
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L4ebf0:
	mov dword ptr [rsp + 32], edi
	mov qword ptr [rsp + 192], rsi
	lea rdi, [rsp + 556]
	lea rsi, [rsp + 400]
	mov dword ptr [rsp + 48], r11d
	mov qword ptr [rsp + 256], r12
	vzeroupper
	call img_end
	lea rdi, [rsp + 536]
	lea rsi, [rsp + 416]
	call img_end
	mov eax, dword ptr [rsp + 552]
	mov r8d, dword ptr [rsp + 548]
	mov ecx, dword ptr [rsp + 572]
	mov edx, dword ptr [rsp + 568]
	mov edi, dword ptr [rsp + 544]
	mov r11d, dword ptr [rsp + 564]
	mov r15d, dword ptr [rsp + 540]
	mov r9d, dword ptr [rsp + 560]
	mov r12d, dword ptr [rsp + 536]
	mov r10d, dword ptr [rsp + 556]
	vmovdqa ymm12, ymmword ptr [rip + block_dbee0]
	vmovdqa ymm13, ymmword ptr [rip + block_dbf20]
	lea esi, [rax + 2*r8]
	mov qword ptr [rsp + 80], r12
	mov qword ptr [rsp + 112], r15
	vmovd xmm0, esi
	lea esi, [rcx + 2*rdx]
	vmovd xmm1, esi
	lea esi, [rax + 2*rdi]
	vmovd xmm2, esi
	lea esi, [rcx + 2*r11]
	vmovd xmm3, esi
	lea esi, [rax + 2*r15]
	vpbroadcastd ymm0, xmm0
	xor r15d, r15d
	vmovd xmm4, esi
	lea esi, [rcx + 2*r9]
	vpbroadcastd ymm14, xmm1
	vmovdqa ymm1, ymmword ptr [rsp + 480]
	vmovd xmm5, esi
	lea esi, [rax + 2*r12]
	lea r12d, [rcx + 2*r10]
	vpbroadcastd ymm2, xmm2
	vmovd xmm6, esi
	vmovd xmm7, r12d
	vpbroadcastd ymm3, xmm3
	vmovdqa ymmword ptr [rsp + 320], ymm14
	vpbroadcastd ymm4, xmm4
	vpmulld ymm11, ymm2, ymm13
	vpbroadcastd ymm5, xmm5
	vpbroadcastd ymm6, xmm6
	vpbroadcastd ymm7, xmm7
	vpmulld ymm10, ymm4, ymm13
	vpmulld ymm8, ymm7, ymm12
	vpmulld ymm9, ymm6, ymm13
	vpaddd ymm8, ymm9, ymm8
	vpmulld ymm9, ymm5, ymm12
	vpaddd ymm8, ymm8, ymm1
	vpsrad ymm8, ymm8, 6
	vcvtdq2ps ymm8, ymm8
	vpaddd ymm9, ymm10, ymm9
	vpmulld ymm10, ymm3, ymm12
	vpaddd ymm9, ymm9, ymm1
	vpsrad ymm9, ymm9, 6
	vcvtdq2ps ymm9, ymm9
	vpaddd ymm10, ymm11, ymm10
	vpmulld ymm11, ymm14, ymm12
	vpmulld ymm12, ymm0, ymm13
	vpaddd ymm10, ymm10, ymm1
	vpsrad ymm10, ymm10, 6
	vunpcklps xmm13, xmm8, xmm9
	vunpckhps xmm14, xmm8, xmm9
	vunpcklps ymm15, ymm8, ymm9
	vunpckhps ymm8, ymm8, ymm9
	vcvtdq2ps ymm10, ymm10
	vpermpd ymm13, ymm13, 212
	vpermpd ymm14, ymm14, 212
	vpermpd ymm8, ymm8, 246
	vpermpd ymm15, ymm15, 246
	vpaddd ymm11, ymm12, ymm11
	vpaddd ymm11, ymm11, ymm1
	vpsrad ymm11, ymm11, 6
	vcvtdq2ps ymm11, ymm11
	vunpcklps xmm12, xmm10, xmm11
	vpermpd ymm12, ymm12, 96
	vblendps ymm12, ymm13, ymm12, 204
	vunpckhps xmm13, xmm10, xmm11
	vpermpd ymm13, ymm13, 96
	vmovups ymmword ptr [rsp + 928], ymm12
	vblendps ymm13, ymm14, ymm13, 204
	vunpcklps ymm14, ymm10, ymm11
	vunpckhps ymm10, ymm10, ymm11
	vmovdqa ymm11, ymmword ptr [rip + block_dbfa0]
	vpermpd ymm9, ymm10, 232
	vpermpd ymm14, ymm14, 232
	vmovss xmm10, dword ptr [rip + int_da7a0]
	vmovups ymmword ptr [rsp + 960], ymm13
	vblendps ymm8, ymm8, ymm9, 204
	vmovdqa ymm9, ymmword ptr [rip + block_dc040]
	vblendps ymm14, ymm15, ymm14, 204
	vmovss xmm15, dword ptr [rip + int_da82c]
	vmovups ymmword ptr [rsp + 992], ymm14
	vmovss xmm14, dword ptr [rip + int_da810]
	vmovups ymmword ptr [rsp + 1024], ymm8
	vpmulld ymm3, ymm3, ymm11
	vpmulld ymm7, ymm7, ymm11
	vpmulld ymm5, ymm5, ymm11
	vpmulld ymm2, ymm2, ymm9
	vpmulld ymm6, ymm6, ymm9
	vpmulld ymm4, ymm4, ymm9
	vpmulld ymm0, ymm0, ymm9
	vpxor xmm9, xmm9, xmm9
	vpaddd ymm2, ymm2, ymm3
	vpmulld ymm3, ymm11, ymmword ptr [rsp + 320]
	vpaddd ymm6, ymm6, ymm7
	vpaddd ymm4, ymm4, ymm5
	vpaddd ymm6, ymm6, ymm1
	vpaddd ymm4, ymm4, ymm1
	vpaddd ymm2, ymm2, ymm1
	vpsrad ymm6, ymm6, 6
	vpsrad ymm4, ymm4, 6
	vpsrad ymm2, ymm2, 6
	vcvtdq2ps ymm6, ymm6
	vcvtdq2ps ymm4, ymm4
	vcvtdq2ps ymm2, ymm2
	vunpckhps xmm5, xmm6, xmm4
	vunpcklps ymm7, ymm6, ymm4
	vpermpd ymm5, ymm5, 212
	vpermpd ymm7, ymm7, 246
	vpaddd ymm0, ymm0, ymm3
	vunpcklps xmm3, xmm6, xmm4
	vpaddd ymm0, ymm0, ymm1
	vpermpd ymm3, ymm3, 212
	vpsrad ymm0, ymm0, 6
	vcvtdq2ps ymm0, ymm0
	vunpcklps xmm1, xmm2, xmm0
	vpermpd ymm1, ymm1, 96
	vblendps ymm1, ymm3, ymm1, 204
	vunpckhps xmm3, xmm2, xmm0
	vpermpd ymm3, ymm3, 96
	vmovups ymmword ptr [rsp + 1056], ymm1
	vblendps ymm3, ymm5, ymm3, 204
	vunpcklps ymm5, ymm2, ymm0
	vunpckhps ymm0, ymm2, ymm0
	vunpckhps ymm2, ymm6, ymm4
	vpermpd ymm0, ymm0, 232
	vpermpd ymm2, ymm2, 246
	vpermpd ymm5, ymm5, 232
	vmovups ymmword ptr [rsp + 1088], ymm3
	vblendps ymm0, ymm2, ymm0, 204
	vblendps ymm5, ymm7, ymm5, 204
	vmovups ymmword ptr [rsp + 1152], ymm0
	vxorps xmm0, xmm0, xmm0
	vmovups ymmword ptr [rsp + 1120], ymm5
	jmp .L4ef71
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L4ef60:
	vaddss xmm0, xmm0, xmm5
	inc r15
	cmp r15, 16
	je .L4f000
.L4ef71:
	mov rsi, r15
	mov r12, r13
	vmovaps xmm5, xmm14
	shl rsi, 4
	vmovss xmm1, dword ptr [rsp + rsi + 576]
	vmovss xmm2, dword ptr [rsp + rsi + 580]
	vmovss xmm3, dword ptr [rsp + rsi + 584]
	vmovss xmm4, dword ptr [rsp + rsi + 588]
	xor esi, esi
	jmp .L4efbd
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L4efb0:
	inc rsi
	add r12, 16
	cmp rsi, 16
	je .L4ef60
.L4efbd:
	vsubss xmm6, xmm1, dword ptr [r12 - 12]
	vsubss xmm7, xmm2, dword ptr [r12 - 8]
	vsubss xmm8, xmm3, dword ptr [r12 - 4]
	vfmadd213ss xmm6, xmm6, xmm9
	vfmadd213ss xmm7, xmm7, xmm6
	vsubss xmm6, xmm4, dword ptr [r12]
	vfmadd213ss xmm8, xmm8, xmm7
	vfmadd213ss xmm6, xmm6, xmm8
	vucomiss xmm5, xmm6
	jbe .L4efb0
	vmovaps xmm5, xmm6
	mov byte ptr [rsp + r15 + 896], sil
	jmp .L4efb0
.L4f000:
	vmovss xmm1, dword ptr [rsp + 64]
	mov r12, qword ptr [rsp + 256]
	mov rsi, qword ptr [rsp + 192]
	vucomiss xmm1, xmm0
	jbe .L4f07e
	vmovaps xmm1, xmmword ptr [rsp + 896]
	mov esi, r10d
	mov esi, r9d
	mov esi, r11d
	mov r12d, edx
	mov dword ptr [rsp + 32], ecx
	mov rcx, qword ptr [rsp + 80]
	mov dword ptr [rsp + 104], ecx
	mov rcx, qword ptr [rsp + 112]
	mov dword ptr [rsp + 96], ecx
	mov ecx, edi
	mov dword ptr [rsp + 136], r10d
	mov dword ptr [rsp + 48], r9d
	mov dword ptr [rsp + 216], edi
	mov ecx, r8d
	mov dword ptr [rsp + 232], r8d
	mov dword ptr [rsp + 248], eax
	vmovss dword ptr [rsp + 64], xmm0
	vmovaps xmmword ptr [rsp + 464], xmm1
.L4f07e:
	mov r15, qword ptr [rsp + 144]
	vxorps xmm0, xmm0, xmm0
	vxorps xmm2, xmm2, xmm2
	vxorps xmm1, xmm1, xmm1
	lea rax, [rsp + 576]
	xor ecx, ecx
	.byte 0x0f,0x1f,0x40,0x00
.L4f0a0:
	movzx edx, byte ptr [rsp + rcx + 896]
	vbroadcastf128 ymm5, xmmword ptr [rax]
	inc rcx
	add rax, 16
	vxorps xmm12, xmm12, xmm12
	vcvtsi2ss xmm3, xmm12, dword ptr [r14 + 4*rdx]
	vmulss xmm3, xmm15, xmm3
	vsubss xmm4, xmm10, xmm3
	vshufps xmm6, xmm4, xmm3, 0
	vfmadd231ss xmm1, xmm3, xmm4
	vinsertps xmm3, xmm3, xmm4, 16
	vpermpd ymm6, ymm6, 80
	vfmadd231ps xmm2, xmm3, xmm3
	vfmadd231ps ymm0, ymm5, ymm6
	cmp rcx, 16
	jne .L4f0a0
	vmulss xmm3, xmm1, xmm1
	vmovss xmm5, dword ptr [rip + int_da83c]
	vmovshdup xmm4, xmm2
	mov edi, dword ptr [rsp + 32]
	mov r11d, dword ptr [rsp + 48]
	vfmsub231ss xmm3, xmm2, xmm4
	vucomiss xmm5, xmm3
	ja .L4f170
	vxorps xmm1, xmm1, xmmword ptr [rsp + 432]
	vpermpd ymm4, ymm0, 78
	vshufps xmm2, xmm2, xmm2, 80
	inc ebx
	vpermpd ymm2, ymm2, 80
	vbroadcastss ymm1, xmm1
	vmulps ymm1, ymm4, ymm1
	vfmadd231ps ymm1, ymm0, ymm2
	vbroadcastss ymm0, xmm3
	vdivps ymm0, ymm1, ymm0
	vmovaps ymm1, ymmword ptr [rsp + 288]
	vminps ymm1, ymm1, ymm0
	vcmpnltps ymm0, ymm0, ymmword ptr [rip + block_dc0e0]
	vandps ymm0, ymm0, ymm1
	vmovups ymmword ptr [rsp + 400], ymm0
	cmp ebx, 3
	jne .L4ebf0
.L4f170:
	vmovdqa xmm1, xmmword ptr [rsp + 464]
	vmovss xmm5, dword ptr [rip + int_da7c8]
	mov r8, rsi
	vmovd eax, xmm1
	cmp al, 8
	jae .L4e510
	mov r10d, dword ptr [rsp + 248]
	mov ebx, dword ptr [rsp + 232]
	vmovaps xmm11, xmmword ptr [rsp + 880]
	mov edx, r11d
	mov ecx, r8d
	mov eax, r12d
	mov dword ptr [rsp + 256], r12d
	mov r9d, edi
	mov esi, dword ptr [rsp + 136]
	mov r8d, dword ptr [rsp + 104]
	mov r11d, dword ptr [rsp + 96]
	mov rdi, qword ptr [rsp + 128]
	mov eax, dword ptr [rsp + 216]
	mov r12d, ebx
	mov dword ptr [rsp + 32], r10d
	mov r10, qword ptr [rsp + 240]
	mov rbx, qword ptr [rsp + 376]
	jmp .L4e575
.L4f1f9:
	mov rax, qword ptr [rsp + 272]
	mov r14, qword ptr [rsp + 24]
	cmp qword ptr [rax], 1
	sbb r15d, r15d
	jmp .L4f222
.L4f20f:
	mov r14, qword ptr [rsp + 24]
	mov rdi, qword ptr [rsp + 128]
	mov r15d, 4294967295
.L4f222:
	vzeroupper
	call qword ptr [rip + free_ptr]
.L4f22b:
	mov rdi, r14
	call qword ptr [rip + free_ptr]
	mov eax, r15d
	jmp .L4f80e
.L4f23c:
	cmp dword ptr [r14 + 18480], 0
	je .L4f3eb
	mov rax, qword ptr [r14]
	cmp dword ptr [rax + 8], 0
	jle .L4f3eb
	lea rcx, [r14 + 13576]
	xor edx, edx
	mov qword ptr [rsp + 64], r15
	mov qword ptr [rsp + 48], rcx
	jmp .L4f291
.L4f26c:
	mov r14, qword ptr [rsp + 24]
	mov r15, qword ptr [rsp + 64]
	mov rdx, qword ptr [rsp + 320]
	mov rax, qword ptr [r14]
.L4f281:
	movsxd rcx, dword ptr [rax + 8]
	inc rdx
	cmp rdx, rcx
	jge .L4f3eb
.L4f291:
	lea rcx, [rdx + 2*rdx]
	shl rcx, 5
	mov esi, dword ptr [r14 + rcx + 18112]
	add esi, 7
	sar esi, 3
	mov dword ptr [rsp + 192], esi
	test esi, esi
	jle .L4f281
	mov eax, dword ptr [r14 + rcx + 18108]
	lea r12, [r14 + rcx + 18160]
	xor r13d, r13d
	mov qword ptr [rsp + 320], rdx
	add eax, 7
	sar eax, 3
	mov qword ptr [rsp + 32], rax
	jmp .L4f2f1
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L4f2e0:
	inc r13d
	cmp r13d, dword ptr [rsp + 192]
	je .L4f26c
.L4f2f1:
	cmp dword ptr [rsp + 32], 0
	mov r15, qword ptr [rsp + 24]
	jle .L4f2e0
	lea r14d, [8*r13]
	xor ebx, ebx
	jmp .L4f37c
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L4f310:
	vmovdqu ymm0, ymmword ptr [rdx]
	vmovdqu ymm1, ymmword ptr [rdx + 32]
	vmovdqu ymm2, ymmword ptr [rdx + 64]
	vmovdqu ymm3, ymmword ptr [rdx + 96]
	vpmullw ymm0, ymm0, ymmword ptr [rax]
	vmovdqu ymmword ptr [rdx], ymm0
	vpmullw ymm0, ymm1, ymmword ptr [rax + 32]
	vmovdqu ymmword ptr [rdx + 32], ymm0
	vpmullw ymm0, ymm2, ymmword ptr [rax + 64]
	vmovdqu ymmword ptr [rdx + 64], ymm0
	vpmullw ymm0, ymm3, ymmword ptr [rax + 96]
	vmovdqu ymmword ptr [rdx + 96], ymm0
.L4f349:
	mov esi, dword ptr [r12 - 44]
	mov eax, r14d
	mov r15, qword ptr [rsp + 24]
	imul eax, esi
	cdqe
	add rax, qword ptr [r12 - 32]
	lea rdi, [rax + 8*rbx]
	vzeroupper
	call qword ptr [r15 + 18544]
	inc rbx
	cmp rbx, qword ptr [rsp + 32]
	je .L4f2e0
.L4f37c:
	mov eax, dword ptr [r12 + 8]
	movsxd rdi, dword ptr [r12 - 68]
	mov rcx, qword ptr [r12]
	imul eax, r13d
	shl rdi, 7
	add eax, ebx
	shl eax, 6
	movsxd rsi, eax
	lea rax, [r15 + rdi + 13448]
	add rdi, qword ptr [rsp + 48]
	lea rdx, [rcx + 2*rsi]
	cmp rdx, rdi
	jae .L4f310
	lea rcx, [rcx + 2*rsi + 128]
	cmp rax, rcx
	jae .L4f310
	xor ecx, ecx
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L4f3d0:
	movzx esi, word ptr [rdx + 2*rcx]
	imul si, word ptr [rax + 2*rcx]
	mov word ptr [rdx + 2*rcx], si
	inc rcx
	cmp rcx, 64
	jne .L4f3d0
	jmp .L4f349
.L4f3eb:
	test r15d, r15d
	je .L4f4a6
	mov rax, qword ptr [rsp + 24]
	mov rdx, qword ptr [rax]
	mov r15d, dword ptr [rdx + 8]
	cmp r15, 3
	jne .L4f571
	cmp dword ptr [rax + 18512], 3
	mov cl, 1
	mov dword ptr [rsp + 64], ecx
	je .L4f582
	mov rax, qword ptr [rsp + 24]
	cmp dword ptr [rax + 18508], 0
	jne .L4f57a
	cmp dword ptr [rax + 18504], 0
	sete al
	mov dword ptr [rsp + 64], eax
	jmp .L4f582
.L4f442:
	lea rax, [rip + aBadDnlLen]
	jmp .L4f49f
.L4f44b:
	lea rax, [rip + aBadDnlHeight]
	jmp .L4f49f
.L4f454:
	lea rax, [rip + aBadSosLen]
	jmp .L4f49f
.L4f45d:
	mov r14, qword ptr [rsp + 24]
	mov rbx, qword ptr [rsp + 216]
.L4f46a:
	mov r12d, 16
.L4f470:
	mov rdi, r14
	vzeroupper
	call qword ptr [rip + free_ptr]
	mov r14, qword ptr [rsp + 48]
	mov dword ptr [rbx + 12], 4
	jmp .L4bfc4
.L4f48d:
	mov dword ptr [r14 + 18516], 0
.L4f498:
	lea rax, [rip + aBadSosComponen]
.L4f49f:
	mov qword ptr [rip + stbi__g_failure_reason], rax
.L4f4a6:
	mov rax, qword ptr [rsp + 24]
	mov rax, qword ptr [rax]
	mov eax, dword ptr [rax + 8]
	test eax, eax
	jle .L4f7fe
	mov r14, qword ptr [rsp + 24]
	mov r12, qword ptr [rip + free_ptr]
	shl rax, 5
	xor r15d, r15d
	lea rbx, [rax + 2*rax]
	add r14, 18160
	jmp .L4f4ed
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L4f4e0:
	add r15, 96
	cmp rbx, r15
	je .L4f7fe
.L4f4ed:
	mov rdi, qword ptr [r14 + r15 - 24]
	test rdi, rdi
	je .L4f505
	call r12
	vpxor xmm0, xmm0, xmm0
	vmovdqu xmmword ptr [r14 + r15 - 32], xmm0
.L4f505:
	mov rdi, qword ptr [r14 + r15 - 16]
	test rdi, rdi
	je .L4f523
	call r12
	mov qword ptr [r14 + r15 - 16], 0
	mov qword ptr [r14 + r15], 0
.L4f523:
	mov rdi, qword ptr [r14 + r15 - 8]
	test rdi, rdi
	je .L4f4e0
	call r12
	mov qword ptr [r14 + r15 - 8], 0
	jmp .L4f4e0
.L4f53b:
	mov r14, qword ptr [rsp + 24]
.L4f540:
	mov rdi, r14
	call qword ptr [rip + free_ptr]
	mov r14, qword ptr [rsp + 48]
	lea r13, [rip + aUnsupported]
.L4f555:
	mov rdi, r14
	call qword ptr [rip + free_ptr]
	mov qword ptr [rip + stbi__g_failure_reason], r13
.L4f565:
	mov dword ptr [rbx + 12], 4
	jmp .L4f809
.L4f571:
	test r15d, r15d
	jle .L4f7fe
.L4f57a:
	mov dword ptr [rsp + 64], 0
.L4f582:
	vpxor xmm0, xmm0, xmm0
	xor r12d, r12d
	mov r13, r15
	mov qword ptr [rsp + 48], rdx
	vmovdqu ymmword ptr [rsp + 400], ymm0
	mov eax, dword ptr [rdx]
	lea r14d, [rax + 3]
	lea ebx, [rax - 1]
	mov qword ptr [rsp + 32], rax
	jmp .L4f5c6
.L4f5aa:
	lea rax, [rip + stbi__resample_row_generic]
.L4f5b1:
	mov qword ptr [rsp + r12 + 576], rax
	add r12, 48
	dec r13
	je .L4f71d
.L4f5c6:
	mov rdi, r14
	vzeroupper
	call qword ptr [rip + malloc_ptr]
	mov rdi, qword ptr [rsp + 24]
	mov qword ptr [rdi + 2*r12 + 18152], rax
	test rax, rax
	je .L4f6b7
	mov eax, dword ptr [rdi + 18056]
	cdq
	idiv dword ptr [rdi + 2*r12 + 18084]
	mov esi, eax
	mov dword ptr [rsp + r12 + 600], eax
	mov eax, dword ptr [rdi + 18060]
	cdq
	idiv dword ptr [rdi + 2*r12 + 18088]
	xor edx, edx
	mov ecx, eax
	mov dword ptr [rsp + r12 + 604], eax
	sar eax
	mov dword ptr [rsp + r12 + 612], eax
	lea eax, [rbx + rsi]
	div esi
	mov rdx, qword ptr [rdi + 2*r12 + 18128]
	mov dword ptr [rsp + r12 + 608], eax
	mov dword ptr [rsp + r12 + 616], 0
	mov qword ptr [rsp + r12 + 592], rdx
	mov qword ptr [rsp + r12 + 584], rdx
	cmp esi, 2
	je .L4f68d
	cmp esi, 1
	jne .L4f5aa
	cmp ecx, 2
	lea rax, [rip + stbi__resample_row_generic]
	lea rdx, [rip + stbi__resample_row_v_2]
	cmove rax, rdx
	cmp ecx, 1
	lea rdx, [rip + resample_row_1]
	cmove rax, rdx
	jmp .L4f5b1
.L4f68d:
	lea rax, [rip + stbi__resample_row_h_2]
	cmp ecx, 1
	je .L4f5b1
	cmp ecx, 2
	jne .L4f5aa
	mov rax, qword ptr [rsp + 24]
	mov rax, qword ptr [rax + 18560]
	jmp .L4f5b1
.L4f6b7:
	mov r14, qword ptr [rip + free_ptr]
	mov rbx, rdi
	add rbx, 18160
	jmp .L4f6d7
.L4f6ca:
	add rbx, 96
	dec r15
	je .L4f7fe
.L4f6d7:
	mov rdi, qword ptr [rbx - 24]
	test rdi, rdi
	je .L4f6ec
	call r14
	vpxor xmm0, xmm0, xmm0
	vmovdqu xmmword ptr [rbx - 32], xmm0
.L4f6ec:
	mov rdi, qword ptr [rbx - 16]
	test rdi, rdi
	je .L4f707
	call r14
	mov qword ptr [rbx - 16], 0
	mov qword ptr [rbx], 0
.L4f707:
	mov rdi, qword ptr [rbx - 8]
	test rdi, rdi
	je .L4f6ca
	call r14
	mov qword ptr [rbx - 8], 0
	jmp .L4f6ca
.L4f71d:
	mov rdi, qword ptr [rsp + 32]
	cmp edi, 536870912
	jae .L4f79a
	mov rax, qword ptr [rsp + 48]
	shl edi, 2
	mov ebx, dword ptr [rax + 4]
	test ebx, ebx
	js .L4f79a
	je .L4f748
	mov eax, 2147483647
	xor edx, edx
	div ebx
	cmp eax, edi
	jb .L4f79a
.L4f748:
	imul edi, ebx
	or edi, 1
	call qword ptr [rip + malloc_ptr]
	mov qword ptr [rsp + 112], rax
	test rax, rax
	je .L4f79a
	mov qword ptr [rsp + 32], r15
	test ebx, ebx
	je .L4fbfd
	mov rax, qword ptr [rsp + 24]
	mov r11, qword ptr [rsp + 48]
	mov dword ptr [rsp + 192], 0
	add rax, 18112
	mov qword ptr [rsp + 80], rax
	xor eax, eax
	mov qword ptr [rsp + 320], rax
	jmp .L4f85a
.L4f79a:
	mov rbx, qword ptr [rsp + 24]
	mov r14, qword ptr [rip + free_ptr]
	add rbx, 18160
	jmp .L4f7b8
.L4f7af:
	add rbx, 96
	dec r15
	je .L4f7fe
.L4f7b8:
	mov rdi, qword ptr [rbx - 24]
	test rdi, rdi
	je .L4f7cd
	call r14
	vpxor xmm0, xmm0, xmm0
	vmovdqu xmmword ptr [rbx - 32], xmm0
.L4f7cd:
	mov rdi, qword ptr [rbx - 16]
	test rdi, rdi
	je .L4f7e8
	call r14
	mov qword ptr [rbx - 16], 0
	mov qword ptr [rbx], 0
.L4f7e8:
	mov rdi, qword ptr [rbx - 8]
	test rdi, rdi
	je .L4f7af
	call r14
	mov qword ptr [rbx - 8], 0
	jmp .L4f7af
.L4f7fe:
	mov rdi, qword ptr [rsp + 24]
.L4f803:
	call qword ptr [rip + free_ptr]
.L4f809:
	mov eax, 4294967295
.L4f80e:
	lea rsp, [rbp - 40]
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
.L4f81c:
	ret
.L4f81d:
	lea rax, [rip + aBadHuffmanCode]
	jmp .L4f49f
.L4f829:
	mov r8, qword ptr [rsp + 320]
	mov r15d, dword ptr [rsp + 192]
.L4f839:
	inc r15d
	add r8d, 4
	mov qword ptr [rsp + 320], r8
	mov dword ptr [rsp + 192], r15d
	cmp r15d, dword ptr [r11 + 4]
	jae .L4fbef
.L4f85a:
	mov eax, dword ptr [r11]
	mov r12, qword ptr [rsp + 80]
	lea r13, [rsp + 616]
	xor r14d, r14d
	mov qword ptr [rsp + 48], rax
	jmp .L4f88a
.L4f874:
	inc r14
	add r12, 96
	add r13, 48
	cmp qword ptr [rsp + 32], r14
	je .L4f915
.L4f88a:
	mov ebx, dword ptr [r13 - 12]
	mov r15d, dword ptr [r13 - 4]
	xor ecx, ecx
	xor edx, edx
	mov r8d, dword ptr [r13 - 16]
	mov rdi, qword ptr [r12 + 40]
	mov eax, ebx
	sar eax
	cmp r15d, eax
	setl cl
	setge dl
	shl edx, 3
	shl ecx, 3
	or rdx, -32
	or rcx, -32
	mov rsi, qword ptr [r13 + rdx]
	mov rdx, qword ptr [r13 + rcx]
	mov ecx, dword ptr [r13 - 8]
	call qword ptr [r13 - 40]
	inc r15d
	mov qword ptr [rsp + 8*r14 + 400], rax
	mov dword ptr [r13 - 4], r15d
	cmp r15d, ebx
	jl .L4f874
	mov dword ptr [r13 - 4], 0
	mov rax, qword ptr [r13 - 24]
	mov qword ptr [r13 - 32], rax
	mov ecx, dword ptr [r13]
	inc ecx
	mov dword ptr [r13], ecx
	cmp ecx, dword ptr [r12]
	jge .L4f874
	movsxd rcx, dword ptr [r12 + 4]
	add rax, rcx
	mov qword ptr [r13 - 24], rax
	jmp .L4f874
.L4f915:
	mov r15d, dword ptr [rsp + 192]
	mov rbx, qword ptr [rsp + 24]
	mov r14, qword ptr [rsp + 112]
	mov rsi, qword ptr [rsp + 400]
	mov edi, r15d
	imul edi, dword ptr [rsp + 48]
	mov r11, qword ptr [rbx]
	mov eax, dword ptr [r11 + 8]
	shl edi, 2
	add rdi, r14
	cmp eax, 3
	je .L4fa2c
	vpbroadcastb xmm1, byte ptr [rip + byte_dc304]
	vpbroadcastd xmm2, dword ptr [rip + int_da7a4]
	cmp eax, 4
	jne .L4fa97
	mov eax, dword ptr [rbx + 18508]
	cmp eax, 2
	je .L4fb07
	test eax, eax
	jne .L4fad8
	cmp dword ptr [r11], 0
	je .L4f829
	mov rax, qword ptr [rsp + 48]
	imul eax, dword ptr [rsp + 320]
	mov r15, qword ptr [rsp + 424]
	mov rcx, qword ptr [rsp + 408]
	mov rdx, qword ptr [rsp + 416]
	xor edi, edi
	add rax, r14
.L4f9b3:
	movzx r8d, byte ptr [r15 + rdi]
	movzx r9d, byte ptr [rsi + rdi]
	imul r9d, r8d
	lea r10d, [r9 + 128]
	shr r10d, 8
	lea ebx, [r10 + r9 + 128]
	mov byte ptr [rax + 4*rdi], bh
	movzx r9d, byte ptr [rcx + rdi]
	imul r9d, r8d
	lea r10d, [r9 + 128]
	shr r10d, 8
	lea ebx, [r10 + r9 + 128]
	mov byte ptr [rax + 4*rdi + 1], bh
	movzx r9d, byte ptr [rdx + rdi]
	imul r9d, r8d
	lea r8d, [r9 + 128]
	shr r8d, 8
	lea ebx, [r8 + r9 + 128]
	mov byte ptr [rax + 4*rdi + 2], bh
	mov byte ptr [rax + 4*rdi + 3], -1
	inc rdi
	mov r8d, dword ptr [r11]
	cmp rdi, r8
	jb .L4f9b3
	jmp .L4f829
.L4fa2c:
	cmp byte ptr [rsp + 64], 0
	je .L4fad8
	cmp dword ptr [r11], 0
	je .L4fafa
	mov r8, qword ptr [rsp + 320]
	mov r9, qword ptr [rsp + 48]
	mov rax, qword ptr [rsp + 408]
	mov rcx, qword ptr [rsp + 416]
	xor edx, edx
	imul r9d, r8d
	add r9, r14
.L4fa67:
	movzx edi, byte ptr [rsi + rdx]
	mov byte ptr [r9 + 4*rdx], dil
	movzx edi, byte ptr [rax + rdx]
	mov byte ptr [r9 + 4*rdx + 1], dil
	movzx edi, byte ptr [rcx + rdx]
	mov byte ptr [r9 + 4*rdx + 2], dil
	mov byte ptr [r9 + 4*rdx + 3], -1
	inc rdx
	mov edi, dword ptr [r11]
	cmp rdx, rdi
	jb .L4fa67
	jmp .L4f839
.L4fa97:
	cmp dword ptr [r11], 0
	mov r8, qword ptr [rsp + 320]
	je .L4f839
	mov rdx, qword ptr [rsp + 48]
	xor eax, eax
	imul edx, r8d
	add rdx, r14
.L4fab7:
	vpinsrb xmm0, xmm1, byte ptr [rsi + rax], 0
	vpshufb xmm0, xmm0, xmm2
	vmovd dword ptr [rdx + 4*rax], xmm0
	inc rax
	mov ecx, dword ptr [r11]
	cmp rax, rcx
	jb .L4fab7
	jmp .L4f839
.L4fad8:
	mov rdx, qword ptr [rsp + 408]
	mov rcx, qword ptr [rsp + 416]
	mov r8d, dword ptr [r11]
	mov r9d, 4
	call qword ptr [rbx + 18552]
	mov r11, qword ptr [rbx]
.L4fafa:
	mov r8, qword ptr [rsp + 320]
	jmp .L4f839
.L4fb07:
	mov rdx, qword ptr [rsp + 408]
	mov rcx, qword ptr [rsp + 416]
	mov r8d, dword ptr [r11]
	mov r9d, 4
	call qword ptr [rbx + 18552]
	mov r11, qword ptr [rbx]
	cmp dword ptr [r11], 0
	je .L4f829
	mov rax, qword ptr [rsp + 48]
	imul eax, dword ptr [rsp + 320]
	mov r8, qword ptr [rsp + 424]
	xor ecx, ecx
	add rax, r14
.L4fb4d:
	movzx esi, byte ptr [rax + 4*rcx]
	movzx edx, byte ptr [r8 + rcx]
	xor esi, 255
	imul esi, edx
	lea edi, [rsi + 128]
	shr edi, 8
	lea ebx, [rdi + rsi + 128]
	mov byte ptr [rax + 4*rcx], bh
	movzx esi, byte ptr [rax + 4*rcx + 1]
	xor esi, 255
	imul esi, edx
	lea edi, [rsi + 128]
	shr edi, 8
	lea ebx, [rdi + rsi + 128]
	mov byte ptr [rax + 4*rcx + 1], bh
	movzx esi, byte ptr [rax + 4*rcx + 2]
	xor esi, 255
	imul esi, edx
	lea edx, [rsi + 128]
	shr edx, 8
	lea edx, [rdx + rsi + 128]
	mov byte ptr [rax + 4*rcx + 2], dh
	inc rcx
	mov edx, dword ptr [r11]
	cmp rcx, rdx
	jb .L4fb4d
	jmp .L4f829
.L4fbc6:
	lea rax, [rip + aBadSos]
	jmp .L4f49f
.L4fbd2:
	add eax, -16
	lea rcx, [rip + aBadHuffmanCode]
	mov dword ptr [r14 + 18468], eax
	mov qword ptr [rip + stbi__g_failure_reason], rcx
	jmp .L4f4a6
.L4fbef:
	mov eax, dword ptr [r11 + 8]
	mov qword ptr [rsp + 48], r11
	mov qword ptr [rsp + 32], rax
.L4fbfd:
	cmp dword ptr [rsp + 32], 0
	jle .L4fc9f
	mov eax, dword ptr [rsp + 32]
	mov r12, qword ptr [rip + free_ptr]
	mov rbx, qword ptr [rsp + 24]
	xor r15d, r15d
	shl rax, 5
	lea r14, [rax + 2*rax]
	jmp .L4fc2e
.L4fc25:
	add r15, 96
	cmp r14, r15
	je .L4fc92
.L4fc2e:
	mov rdi, qword ptr [rbx + r15 + 18136]
	test rdi, rdi
	je .L4fc4c
	call r12
	vpxor xmm0, xmm0, xmm0
	vmovdqu xmmword ptr [rbx + r15 + 18128], xmm0
.L4fc4c:
	mov rdi, qword ptr [rbx + r15 + 18144]
	test rdi, rdi
	je .L4fc74
	call r12
	mov qword ptr [rbx + r15 + 18144], 0
	mov qword ptr [rbx + r15 + 18160], 0
.L4fc74:
	mov rdi, qword ptr [rbx + r15 + 18152]
	test rdi, rdi
	je .L4fc25
	call r12
	mov qword ptr [rbx + r15 + 18152], 0
	jmp .L4fc25
.L4fc92:
	mov rax, qword ptr [rsp + 24]
	mov rax, qword ptr [rax]
	mov qword ptr [rsp + 48], rax
.L4fc9f:
	mov rax, qword ptr [rsp + 48]
	mov rdi, qword ptr [rsp + 24]
	mov r12d, dword ptr [rsp + 256]
	mov r13, qword ptr [rsp + 112]
	vmovsd xmm0, qword ptr [rax]
	vmovaps xmmword ptr [rsp + 32], xmm0
	jmp .L4d4f2
.L4fcc5:
	mov rcx, qword ptr [rsp + 24]
	add eax, -16
	mov dword ptr [rcx + 18468], eax
	lea rcx, [rip + aBadHuffmanCode]
	mov qword ptr [rip + stbi__g_failure_reason], rcx
	jmp .L4f4a6
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size img_encode, . - img_encode
.endif

.ifndef FROM_C_by_hash
	.section .text.by_hash,"ax",@progbits
	.globl by_hash
	.type by_hash,@function
by_hash:
	mov rax, qword ptr [rsi]
	cmp qword ptr [rdi], rax
	jne .L4fcff
	mov eax, dword ptr [rdi + 32]
	sub eax, dword ptr [rsi + 32]
	ret
.L4fcff:
	sbb eax, eax
	or eax, 1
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
	.size by_hash, . - by_hash
.endif

.ifndef FROM_C_img_resize
	.section .text.img_resize,"ax",@progbits
	.globl img_resize
	.type img_resize,@function
img_resize:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 56
	movsxd r14, esi
	movsxd rbx, edx
	mov r15, rdi
	mov r12d, r8d
	mov r13d, ecx
	mov dword ptr [rbp - 48], esi
	mov qword ptr [rbp - 56], rdx
	imul r14, rbx
	mov rdi, r14
	shl rdi, 4
	call qword ptr [rip + malloc_ptr]
	mov qword ptr [rbp - 64], r13
	movsxd r13, r13d
	mov qword ptr [rbp - 88], rax
	mov qword ptr [rbp - 72], r13
	shl r13, 4
	imul rbx, r13
	mov rdi, rbx
	call qword ptr [rip + malloc_ptr]
	movsxd rcx, r12d
	mov rbx, rax
	mov dword ptr [rbp - 44], r12d
	imul r13, rcx
	mov qword ptr [rbp - 80], rcx
	mov rdi, r13
	mov r13, qword ptr [rbp - 88]
	call qword ptr [rip + malloc_ptr]
	test r13, r13
	mov r12, rax
	mov r9, rbx
	setne al
	test rbx, rbx
	setne cl
	and cl, al
	test r12, r12
	setne al
	and al, cl
	cmp al, 1
	jne .L59831
	test r14, r14
	je .L59831
	cmp r14, 16
	jae .L59611
	xor ecx, ecx
	jmp .L597bd
.L59611:
	lea rdx, [r14 - 1]
	xor ecx, ecx
	mov rsi, rdx
	shl rsi, 4
	lea rdi, [r13 + rsi]
	cmp rdi, r13
	jb .L597bd
	lea rdi, [r13 + 4]
	lea r8, [r13 + rsi + 4]
	cmp r8, rdi
	jb .L597bd
	lea rdi, [r13 + 8]
	lea r8, [r13 + rsi + 8]
	cmp r8, rdi
	jb .L597bd
	lea rdi, [r13 + 12]
	lea rsi, [r13 + rsi + 12]
	cmp rsi, rdi
	jb .L597bd
	shr rdx, 60
	jne .L597bd
	vpbroadcastd xmm0, dword ptr [rip + int_da80c]
	vpbroadcastd xmm1, dword ptr [rip + int_da7ac]
	vpbroadcastd xmm2, dword ptr [rip + int_da848]
	vpbroadcastd xmm3, dword ptr [rip + int_da79c]
	vbroadcastss ymm4, dword ptr [rip + int_da820]
	mov rcx, r14
	xor edx, edx
	mov rsi, r13
	and rcx, -8
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L596b0:
	vmovdqu xmm5, xmmword ptr [r15 + 4*rdx]
	vmovdqu xmm6, xmmword ptr [r15 + 4*rdx + 16]
	add rdx, 8
	vpshufb xmm7, xmm6, xmm0
	vpshufb xmm8, xmm5, xmm0
	vpshufb xmm9, xmm5, xmm1
	vpshufb xmm10, xmm5, xmm2
	vpshufb xmm5, xmm5, xmm3
	vpunpckldq xmm7, xmm8, xmm7
	vpshufb xmm8, xmm6, xmm1
	vpunpckldq xmm8, xmm9, xmm8
	vpshufb xmm9, xmm6, xmm2
	vpshufb xmm6, xmm6, xmm3
	vpunpckldq xmm5, xmm5, xmm6
	vpunpckldq xmm9, xmm10, xmm9
	vpmovzxbd ymm6, xmm7
	vpmovzxbd ymm7, xmm8
	vpmovzxbd ymm5, xmm5
	vpmovzxbd ymm8, xmm9
	vcvtdq2ps ymm6, ymm6
	vcvtdq2ps ymm7, ymm7
	vcvtdq2ps ymm5, ymm5
	vcvtdq2ps ymm8, ymm8
	vdivps ymm5, ymm5, ymm4
	vmulps ymm8, ymm8, ymm5
	vmulps ymm6, ymm5, ymm6
	vmulps ymm7, ymm5, ymm7
	vunpcklps xmm9, xmm6, xmm7
	vunpcklps xmm10, xmm8, xmm5
	vunpckhps xmm11, xmm8, xmm5
	vunpcklps ymm12, ymm8, ymm5
	vunpckhps ymm5, ymm8, ymm5
	vpermpd ymm9, ymm9, 212
	vpermpd ymm10, ymm10, 96
	vpermpd ymm11, ymm11, 96
	vpermpd ymm12, ymm12, 232
	vpermpd ymm5, ymm5, 232
	vblendps ymm9, ymm9, ymm10, 204
	vunpckhps xmm10, xmm6, xmm7
	vpermpd ymm10, ymm10, 212
	vmovups ymmword ptr [rsi], ymm9
	vblendps ymm10, ymm10, ymm11, 204
	vunpcklps ymm11, ymm6, ymm7
	vunpckhps ymm6, ymm6, ymm7
	vpermpd ymm11, ymm11, 246
	vpermpd ymm6, ymm6, 246
	vmovups ymmword ptr [rsi + 32], ymm10
	vblendps ymm11, ymm11, ymm12, 204
	vblendps ymm5, ymm6, ymm5, 204
	vmovups ymmword ptr [rsi + 96], ymm5
	vmovups ymmword ptr [rsi + 64], ymm11
	sub rsi, -128
	cmp rcx, rdx
	jne .L596b0
	cmp r14, rcx
	je .L59831
.L597bd:
	vmovss xmm0, dword ptr [rip + int_da820]
	mov rdx, rcx
	shl rdx, 4
	lea rdx, [rdx + r13 + 12]
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L597e0:
	movzx esi, byte ptr [r15 + 4*rcx + 3]
	vcvtsi2ss xmm1, xmm13, esi
	movzx esi, word ptr [r15 + 4*rcx]
	vmovd xmm2, esi
	vdivss xmm1, xmm1, xmm0
	vpmovzxbd xmm2, xmm2
	vcvtdq2ps xmm2, xmm2
	vbroadcastss xmm3, xmm1
	vmulps xmm2, xmm3, xmm2
	vmovlps qword ptr [rdx - 12], xmm2
	movzx esi, byte ptr [r15 + 4*rcx + 2]
	inc rcx
	vcvtsi2ss xmm2, xmm13, esi
	vmulss xmm2, xmm1, xmm2
	vmovss dword ptr [rdx - 4], xmm2
	vmovss dword ptr [rdx], xmm1
	add rdx, 16
	cmp rcx, r14
	jb .L597e0
.L59831:
	mov r14, r9
	test al, al
	je .L59867
	sub rsp, 8
	mov ecx, dword ptr [rbp - 48]
	mov r9, qword ptr [rbp - 64]
	mov rdi, r13
	mov edx, 1
	mov r8, r14
	mov esi, ecx
	push qword ptr [rbp - 56]
	push r9
	push 1
	vzeroupper
	call img_squeeze
	add rsp, 32
	test eax, eax
	je .L59899
.L59867:
	mov rbx, qword ptr [rip + free_ptr]
	mov rdi, r13
	vzeroupper
	call rbx
	mov rdi, r14
	call rbx
.L5987b:
	mov rdi, r12
	call qword ptr [rip + free_ptr]
	xor r12d, r12d
.L59887:
	mov rax, r12
	add rsp, 56
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L59899:
	sub rsp, 8
	mov rdx, qword ptr [rbp - 64]
	mov r9d, dword ptr [rbp - 44]
	mov rsi, qword ptr [rbp - 56]
	mov rdi, r14
	mov ecx, 1
	mov r8, r12
	push rdx
	push 1
	push rdx
	call img_squeeze
	add rsp, 32
	mov rdx, qword ptr [rbp - 80]
	mov r15d, eax
	test eax, eax
	jne .L5998e
	imul rdx, qword ptr [rbp - 72]
	test rdx, rdx
	je .L5998e
	vmovss xmm0, dword ptr [rip + int_da820]
	vmovss xmm2, dword ptr [rip + int_da7a0]
	vbroadcastss xmm4, dword ptr [rip + int_da820]
	xor eax, eax
	vpxor xmm1, xmm1, xmm1
	vpxor xmm3, xmm3, xmm3
	mov rcx, r12
	jmp .L59942
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L59910:
	mov qword ptr [rcx], 0
	vxorps xmm6, xmm6, xmm6
.L5991b:
	vmulss xmm5, xmm5, xmm0
	vminss xmm7, xmm0, xmm6
	vcmpltss xmm6, xmm6, xmm1
	inc rax
	vandnps xmm6, xmm6, xmm7
	vmovss dword ptr [rcx + 8], xmm6
	vmovss dword ptr [rcx + 12], xmm5
	add rcx, 16
	cmp rax, rdx
	jae .L5998e
.L59942:
	vmovss xmm6, dword ptr [rcx + 12]
	vxorps xmm5, xmm5, xmm5
	vucomiss xmm1, xmm6
	ja .L59910
	vucomiss xmm6, xmm2
	vmovaps xmm5, xmm2
	ja .L59965
	vucomiss xmm6, xmm1
	vmovaps xmm5, xmm6
	jbe .L59910
.L59965:
	vmovsd xmm6, qword ptr [rcx]
	vbroadcastss xmm7, xmm5
	vdivps xmm6, xmm6, xmm7
	vminps xmm7, xmm4, xmm6
	vcmpnltps xmm6, xmm6, xmm3
	vandps xmm6, xmm6, xmm7
	vmovlps qword ptr [rcx], xmm6
	vmovss xmm6, dword ptr [rcx + 8]
	vdivss xmm6, xmm6, xmm5
	jmp .L5991b
.L5998e:
	mov rbx, qword ptr [rip + free_ptr]
	mov rdi, r13
	call rbx
	mov rdi, r14
	call rbx
	test r15d, r15d
	jne .L5987b
	jmp .L59887
	int3
	int3
	int3
	.size img_resize, . - img_resize
.endif

.ifndef FROM_C_img_squeeze
	.section .text.img_squeeze,"ax",@progbits
	.globl img_squeeze
	.type img_squeeze,@function
img_squeeze:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 120
	vcvtsi2ss xmm0, xmm0, esi
	mov r15d, edx
	mov r13d, ecx
	mov qword ptr [rbp - 104], rdi
	mov ebx, r9d
	mov r14, r8
	mov dword ptr [rbp - 60], esi
	vcvtsi2ss xmm1, xmm1, r9d
	vdivss xmm0, xmm0, xmm1
	vmovss dword ptr [rbp - 56], xmm0
	vmaxss xmm0, xmm0, dword ptr [rip + int_da7a0]
	vmovss dword ptr [rbp - 44], xmm0
	vmulss xmm0, xmm0, dword ptr [rip + int_da830]
	vmovss dword ptr [rbp - 52], xmm0
	vaddss xmm0, xmm0, xmm0
	vcvttss2si rax, xmm0
	vsubss xmm0, xmm0, dword ptr [rip + int_da7dc]
	mov rcx, rax
	sar rcx, 63
	vcvttss2si rdx, xmm0
	and rdx, rcx
	or rdx, rax
	lea rdi, [4*rdx + 12]
	call qword ptr [rip + malloc_ptr]
	test rax, rax
	je .L59ca5
	vmovss xmm3, dword ptr [rbp - 44]
	mov r12, rax
	test ebx, ebx
	jle .L59c98
	vmovss xmm4, dword ptr [rip + int_da7c8]
	vmovss xmm5, dword ptr [rip + int_da7a0]
	vmovss xmm7, dword ptr [rip + int_da818]
	movsxd rax, dword ptr [rbp + 16]
	movsxd r9, dword ptr [rbp + 24]
	movsxd r8, r13d
	movsxd r13, r15d
	xor r11d, r11d
	vxorps xmm6, xmm6, xmm6
	mov qword ptr [rbp - 136], r14
	shl r13, 4
	shl r8, 4
	mov qword ptr [rbp - 128], r8
	mov qword ptr [rbp - 96], rax
	mov eax, ebx
	mov qword ptr [rbp - 120], r9
	mov qword ptr [rbp - 112], rax
	jmp .L59aad
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L59aa0:
	inc r11
	cmp r11, qword ptr [rbp - 112]
	je .L59c98
.L59aad:
	vcvtsi2ss xmm0, xmm9, r11d
	vmovss xmm1, dword ptr [rbp - 52]
	mov esi, dword ptr [rbp - 60]
	vxorps xmm8, xmm8, xmm8
	mov qword ptr [rbp - 144], r11
	vaddss xmm0, xmm0, xmm4
	vmulss xmm2, xmm0, dword ptr [rbp - 56]
	vsubss xmm0, xmm2, xmm1
	vaddss xmm0, xmm0, xmm4
	vcvttss2si eax, xmm0
	vaddss xmm0, xmm1, xmm2
	vaddss xmm0, xmm0, xmm4
	mov ecx, eax
	sar ecx, 31
	andn ecx, ecx, eax
	vcvttss2si edx, xmm0
	mov eax, ecx
	mov dword ptr [rbp - 76], ecx
	mov qword ptr [rbp - 88], rax
	cmp edx, esi
	cmovge edx, esi
	mov ebx, edx
	mov dword ptr [rbp - 64], edx
	cmp ecx, edx
	jge .L59bf0
	mov r15, qword ptr [rbp - 88]
	mov r14, r12
	vmovss dword ptr [rbp - 68], xmm2
	jmp .L59b39
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L59b20:
	vaddss xmm8, xmm8, xmm0
	vmovss dword ptr [r14], xmm0
	inc r15
	add r14, 4
	cmp rbx, r15
	je .L59bf0
.L59b39:
	vcvtsi2ss xmm0, xmm9, r15d
	vaddss xmm0, xmm0, xmm4
	vsubss xmm0, xmm0, xmm2
	vdivss xmm1, xmm0, xmm3
	vmovaps xmm0, xmm5
	vucomiss xmm1, xmm6
	jne .L59b56
	jnp .L59b20
.L59b56:
	vucomiss xmm7, xmm1
	vxorps xmm0, xmm0, xmm0
	jae .L59b20
	vucomiss xmm1, dword ptr [rip + int_da830]
	jae .L59b20
	vmulss xmm0, xmm1, dword ptr [rip + int_da838]
	vmovaps xmmword ptr [rbp - 160], xmm8
	vmovss dword ptr [rbp - 48], xmm0
	call qword ptr [rip + sinf_ptr]
	vmovss xmm1, dword ptr [rip + int_da830]
	vmulss xmm0, xmm0, xmm1
	vmovss dword ptr [rbp - 72], xmm0
	vmovss xmm0, dword ptr [rbp - 48]
	vdivss xmm0, xmm0, xmm1
	call qword ptr [rip + sinf_ptr]
	vmovss xmm1, dword ptr [rbp - 48]
	vmulss xmm0, xmm0, dword ptr [rbp - 72]
	vmovaps xmm8, xmmword ptr [rbp - 160]
	vmovss xmm2, dword ptr [rbp - 68]
	vmovss xmm7, dword ptr [rip + int_da818]
	vmovss xmm5, dword ptr [rip + int_da7a0]
	vmovss xmm4, dword ptr [rip + int_da7c8]
	vmovss xmm3, dword ptr [rbp - 44]
	vxorps xmm6, xmm6, xmm6
	vmulss xmm1, xmm1, xmm1
	vdivss xmm0, xmm0, xmm1
	jmp .L59b20
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L59bf0:
	cmp dword ptr [rbp + 32], 0
	mov r14, qword ptr [rbp - 136]
	mov r8, qword ptr [rbp - 128]
	mov r9, qword ptr [rbp - 120]
	mov r10d, dword ptr [rbp + 32]
	mov r11, qword ptr [rbp - 144]
	mov r15d, dword ptr [rbp - 64]
	jle .L59aa0
	mov rdx, qword ptr [rbp - 88]
	mov rax, r11
	imul rax, qword ptr [rbp - 96]
	mov rcx, r13
	vbroadcastss xmm0, xmm8
	imul rcx, rdx
	add rcx, qword ptr [rbp - 104]
	sub rbx, rdx
	xor edx, edx
	jmp .L59c67
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L59c40:
	vdivps xmm1, xmm1, xmm0
	mov rsi, rdx
	inc rdx
	add rcx, r8
	imul rsi, r9
	add rsi, rax
	shl rsi, 4
	vmovups xmmword ptr [r14 + rsi], xmm1
	cmp rdx, r10
	je .L59aa0
.L59c67:
	vxorps xmm1, xmm1, xmm1
	cmp dword ptr [rbp - 76], r15d
	jge .L59c40
	mov rsi, rcx
	xor edi, edi
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L59c80:
	vbroadcastss xmm2, dword ptr [r12 + 4*rdi]
	inc rdi
	vfmadd231ps xmm1, xmm2, xmmword ptr [rsi]
	add rsi, r13
	cmp rbx, rdi
	jne .L59c80
	jmp .L59c40
.L59c98:
	mov rdi, r12
	call qword ptr [rip + free_ptr]
	xor eax, eax
	jmp .L59caa
.L59ca5:
	mov eax, 4294967295
.L59caa:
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
	.size img_squeeze, . - img_squeeze
.endif

.ifndef FROM_C_img_end
	.section .text.img_end,"ax",@progbits
	.globl img_end
	.type img_end,@function
img_end:
	vxorps xmm1, xmm1, xmm1
	mov dword ptr [rdi + 16], 0
	mov rax, rdi
	vmovups xmmword ptr [rdi], xmm1
	vmovss xmm0, dword ptr [rsi + 12]
	vucomiss xmm0, dword ptr [rip + int_da7b4]
	jae .L59d97
	vmovsd xmm3, qword ptr [rsi]
	vmovss xmm4, dword ptr [rsi + 8]
	vbroadcastss xmm5, dword ptr [rip + int_da7c8]
	vinsertps xmm2, xmm3, xmm4, 32
	vinsertps xmm2, xmm2, xmm0, 48
	vmulps xmm2, xmm2, xmm5
	vaddps xmm2, xmm2, xmm5
	vbroadcastss xmm5, dword ptr [rip + int_da7f8]
	vcmpnltps xmm1, xmm2, xmm1
	vminps xmm5, xmm5, xmm2
	vcvttps2dq xmm5, xmm5
	vandps xmm2, xmm1, xmm5
	vxorps xmm5, xmm5, xmm5
	vmovd ecx, xmm2
	add ecx, ecx
	vcvtsi2ss xmm1, xmm6, ecx
	vpextrd ecx, xmm2, 1
	add ecx, ecx
	vsubss xmm1, xmm1, xmm3
	vmovshdup xmm3, xmm3
	vfmadd231ss xmm5, xmm1, xmm1
	vcvtsi2ss xmm1, xmm6, ecx
	vpextrd ecx, xmm2, 2
	add ecx, ecx
	vsubss xmm1, xmm1, xmm3
	vcvtsi2ss xmm3, xmm6, ecx
	vpextrd ecx, xmm2, 3
	add ecx, ecx
	vfmadd213ss xmm1, xmm1, xmm5
	vsubss xmm4, xmm3, xmm4
	vfmadd213ss xmm4, xmm4, xmm1
	vcvtsi2ss xmm1, xmm6, ecx
	vsubss xmm3, xmm1, xmm0
	vmovss xmm1, dword ptr [rip + int_da810]
	vfmadd213ss xmm3, xmm3, xmm4
	vucomiss xmm1, xmm3
	jbe .L59d9f
	vmovaps xmm1, xmm3
	vmovdqu xmmword ptr [rax], xmm2
	jmp .L59d9f
.L59d97:
	vmovss xmm1, dword ptr [rip + int_da810]
.L59d9f:
	vmovss xmm2, dword ptr [rip + int_da7c8]
	vucomiss xmm2, xmm0
	jae .L59e72
	vmovss xmm3, dword ptr [rsi + 8]
	vmovsd xmm2, qword ptr [rsi]
	vbroadcastss xmm4, dword ptr [rip + int_da7c0]
	vbroadcastss xmm5, dword ptr [rip + int_da7f8]
	vinsertps xmm2, xmm2, xmm3, 32
	vinsertps xmm2, xmm2, xmm0, 48
	vaddps xmm2, xmm2, xmm4
	vbroadcastss xmm4, dword ptr [rip + int_da7c8]
	vmulps xmm2, xmm2, xmm4
	vaddps xmm2, xmm2, xmm4
	vxorps xmm4, xmm4, xmm4
	vminps xmm5, xmm5, xmm2
	vcmpnltps xmm2, xmm2, xmm4
	vcvttps2dq xmm5, xmm5
	vandps xmm2, xmm2, xmm5
	vxorps xmm5, xmm5, xmm5
	vmovd ecx, xmm2
	lea ecx, [rcx + rcx + 1]
	vcvtsi2ss xmm4, xmm6, ecx
	vsubss xmm4, xmm4, dword ptr [rsi]
	vpextrd ecx, xmm2, 1
	lea ecx, [rcx + rcx + 1]
	vfmadd231ss xmm5, xmm4, xmm4
	vcvtsi2ss xmm4, xmm6, ecx
	vsubss xmm4, xmm4, dword ptr [rsi + 4]
	vpextrd ecx, xmm2, 2
	lea ecx, [rcx + rcx + 1]
	vfmadd213ss xmm4, xmm4, xmm5
	vcvtsi2ss xmm5, xmm6, ecx
	vpextrd ecx, xmm2, 3
	lea ecx, [rcx + rcx + 1]
	vsubss xmm3, xmm5, xmm3
	vcvtsi2ss xmm5, xmm6, ecx
	vfmadd213ss xmm3, xmm3, xmm4
	vsubss xmm0, xmm5, xmm0
	vfmadd213ss xmm0, xmm0, xmm3
	vucomiss xmm1, xmm0
	jbe .L59e72
	vmovdqu xmmword ptr [rax], xmm2
	mov dword ptr [rax + 16], 1
.L59e72:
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
	.size img_end, . - img_end
.endif

.ifndef FROM_C_by_saved_size
	.section .text.by_saved_size,"ax",@progbits
	.globl by_saved_size
	.type by_saved_size,@function
by_saved_size:
	mov rax, qword ptr [rsi + 288]
	cmp qword ptr [rdi + 288], rax
	jne .L59e96
	jmp qword ptr [rip + strcmp_ptr]
.L59e96:
	setge al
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
	int3
	int3
	int3
	int3
	.size by_saved_size, . - by_saved_size
.endif

.ifndef FROM_C_borrow_end
	.section .text.borrow_end,"ax",@progbits
	.globl borrow_end
	.type borrow_end,@function
borrow_end:
	cmp qword ptr [rdi + 8], 0
	je .L5c204
	push rbp
	mov rbp, rsp
	push r14
	push rbx
	sub rsp, 16
	mov rsi, qword ptr [rdi + 24]
	mov rbx, rdi
	test rsi, rsi
	je .L5c0bb
.L5c052:
	mov edi, dword ptr [rbx]
	lea rdx, [rbp - 24]
	mov ecx, 8
	mov qword ptr [rbp - 24], 0
	.byte 0x67,0xe8,0xd5,0x4b,0x04,0x00
	test eax, eax
	je .L5c0e9
	call qword ptr [rip + getpid_ptr]
	cmp dword ptr [rip + g_own_known], 0
	je .L5c1f4
	mov edi, eax
	mov r14d, eax
	.byte 0x67,0xe8,0x03,0x0c,0x04,0x00
	mov rsi, qword ptr [rip + g_own_authid]
	cmp rax, rsi
	je .L5c1f4
	mov edi, r14d
	.byte 0x67,0xe8,0xda,0x0c,0x04,0x00
	lea rsi, [rip + data_6b2f10]
	mov edi, r14d
	.byte 0x67,0xe8,0xaa,0x0d,0x04,0x00
	jmp .L5c1f4
.L5c0bb:
	mov rdx, qword ptr [rip + g_game]
	mov edi, dword ptr [rbx]
	mov ecx, 6
	mov rsi, qword ptr [rdx + 264]
	add rdx, 272
	call mem_write
	test eax, eax
	je .L5c122
	lea rdi, [rip + aCouldNotTakeTh]
	jmp .L5c116
.L5c0e9:
	mov rax, qword ptr [rbp - 24]
	cmp rax, qword ptr [rbx + 8]
	jne .L5c1f4
	mov edi, dword ptr [rbx]
	mov rsi, qword ptr [rbx + 24]
	lea rdx, [rbx + 32]
	mov ecx, 8
	call mem_write
	test eax, eax
	je .L5c12f
	lea rdi, [rip + aCouldNotGiveTh_1]
.L5c116:
	xor eax, eax
	call say
	jmp .L5c1f4
.L5c122:
	mov rsi, qword ptr [rbx + 24]
	test rsi, rsi
	jne .L5c052
.L5c12f:
	call kernel_rest
	mov edi, 100000
	call qword ptr [rip + usleep_ptr]
	mov edi, dword ptr [rbx]
	mov rsi, qword ptr [rbx + 16]
	lea rdx, [rbp - 24]
	mov ecx, 8
	mov qword ptr [rbp - 24], 0
	.byte 0x67,0xe8,0xe4,0x4a,0x04,0x00
	test eax, eax
	je .L5c1a1
	call qword ptr [rip + getpid_ptr]
	cmp dword ptr [rip + g_own_known], 0
	je .L5c1de
	mov edi, eax
	mov r14d, eax
	.byte 0x67,0xe8,0x16,0x0b,0x04,0x00
	mov rsi, qword ptr [rip + g_own_authid]
	cmp rax, rsi
	je .L5c1de
	mov edi, r14d
	.byte 0x67,0xe8,0xf1,0x0b,0x04,0x00
	lea rsi, [rip + data_6b2f10]
	mov edi, r14d
	.byte 0x67,0xe8,0xc1,0x0c,0x04,0x00
	jmp .L5c1de
.L5c1a1:
	cmp qword ptr [rbp - 24], 2
	je .L5c1de
	mov edi, dword ptr [rbx]
	mov rsi, qword ptr [rbx + 8]
	lea rdx, [rip + data_dd2b0]
	mov ecx, 140
	call mem_write
	test eax, eax
	jne .L5c1de
	mov edi, dword ptr [rbx]
	mov rsi, qword ptr [rbx + 16]
	lea rdx, [rip + data_dd2b0]
	mov ecx, 96
	call mem_write
	test eax, eax
	je .L5c1f4
.L5c1de:
	mov rsi, qword ptr [rbx + 8]
	mov rdx, qword ptr [rbp - 24]
	lea rdi, [rip + aTheBorrowedCal]
	xor eax, eax
	call say
.L5c1f4:
	mov qword ptr [rbx + 8], 0
	add rsp, 16
	pop rbx
	pop r14
	pop rbp
.L5c204:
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
	.size borrow_end, . - borrow_end
.endif

.ifndef FROM_C_borrow_ask
	.section .text.borrow_ask,"ax",@progbits
	.globl borrow_ask
	.type borrow_ask,@function
borrow_ask:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 120
	vxorps xmm0, xmm0, xmm0
	mov qword ptr [rbp - 96], 0
	mov qword ptr [rbp - 56], 1
	mov r15, rdi
	mov rbx, rcx
	mov r14, r8
	vmovups ymmword ptr [rbp - 160], ymm0
	vmovups ymmword ptr [rbp - 128], ymm0
	mov qword ptr [rbp - 152], rsi
	vmovups ymm0, ymmword ptr [rdx]
	vmovups ymm1, ymmword ptr [rdx + 16]
	lea rdx, [rbp - 160]
	vmovups ymmword ptr [rbp - 128], ymm1
	vmovups ymmword ptr [rbp - 144], ymm0
	vmovups xmm0, xmmword ptr [rcx]
	vmovups xmmword ptr [rbp - 88], xmm0
	mov rax, qword ptr [rcx + 16]
	mov ecx, 96
	mov qword ptr [rbp - 72], rax
	mov edi, dword ptr [rdi]
	mov rsi, qword ptr [r15 + 16]
	vzeroupper
	call mem_write
	mov ecx, eax
	mov eax, 4294967295
	test ecx, ecx
	jne .L5c95c
	mov edi, dword ptr [r15]
	mov rsi, qword ptr [r15 + 16]
	lea rdx, [rbp - 56]
	mov ecx, 8
	call mem_write
	test eax, eax
	je .L5c96b
.L5c957:
	mov eax, 4294967295
.L5c95c:
	add rsp, 120
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L5c96b:
	lea r13, [rip + mdbg_copyout]
	mov qword ptr [rbp - 48], r14
	xor r14d, r14d
	xor r12d, r12d
	.byte 0x0f,0x1f,0x40,0x00
.L5c980:
	call kernel_rest
	mov edi, 10000
	call qword ptr [rip + usleep_ptr]
	mov edi, dword ptr [r15]
	mov rsi, qword ptr [r15 + 16]
	vxorps xmm0, xmm0, xmm0
	mov ecx, 96
	lea rdx, [rbp - 160]
	vmovups ymmword ptr [rbp - 96], ymm0
	vmovups ymmword ptr [rbp - 128], ymm0
	vmovups ymmword ptr [rbp - 160], ymm0
	vzeroupper
	call r13
	test eax, eax
	jne .L5ca35
	mov rax, qword ptr [rbp - 160]
	add r14d, 10
	mov ecx, 0
	cmp rax, 2
	cmovne r14d, ecx
	lea ecx, [r12 + 10]
	cmp rax, 1
	cmove r12d, ecx
	cmp qword ptr [r15 + 24], 0
	je .L5c9fc
	cmp r12d, 3000
	ja .L5c957
.L5c9fc:
	cmp r14d, 5001
	jge .L5ca7e
	cmp rax, 3
	jne .L5c980
	mov rax, qword ptr [rbp - 96]
	mov rcx, qword ptr [rbp - 48]
	lea rdx, [rbp - 88]
	mov qword ptr [rcx], rax
	mov rax, qword ptr [rdx + 16]
	mov qword ptr [rbx + 16], rax
	xor eax, eax
	vmovups xmm0, xmmword ptr [rdx]
	vmovups xmmword ptr [rbx], xmm0
	jmp .L5c95c
.L5ca35:
	call qword ptr [rip + getpid_ptr]
	cmp dword ptr [rip + g_own_known], 0
	je .L5c957
	mov edi, eax
	mov ebx, eax
	.byte 0x67,0xe8,0x3e,0x02,0x04,0x00
	mov rsi, qword ptr [rip + g_own_authid]
	cmp rax, rsi
	je .L5c957
	mov edi, ebx
	.byte 0x67,0xe8,0x16,0x03,0x04,0x00
	lea rsi, [rip + data_6b2f10]
	mov edi, ebx
	.byte 0x67,0xe8,0xe7,0x03,0x04,0x00
	jmp .L5c957
.L5ca7e:
	lea rdi, [rip + aTheBorrowedCal_0]
	xor eax, eax
	call say
	jmp .L5c957
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size borrow_ask, . - borrow_ask
.endif

.ifndef FROM_C_prepare_begin
	.section .text.prepare_begin,"ax",@progbits
	.globl prepare_begin
	.type prepare_begin,@function
prepare_begin:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 152
	vxorps xmm0, xmm0, xmm0
	mov qword ptr [rip + data_7c73c8], 0
	mov r13, rsi
	mov r14, rdi
	lea rbx, [rbp - 168]
	lea r15, [rbp - 88]
	vxorps xmm1, xmm1, xmm1
	lea rax, [rbp - 64]
	mov qword ptr [rbp - 104], 0
	vmovups xmmword ptr [rip + data_7c73b8], xmm0
	vmovups xmmword ptr [rbp - 120], xmm0
	vmovups xmmword ptr [rbp - 88], xmm0
	vmovups ymmword ptr [rbp - 160], ymm1
	vmovups ymmword ptr [rbp - 192], ymm1
	mov dword ptr [rbp - 129], 0
	mov qword ptr [rbp - 96], r15
	vmovaps xmmword ptr [rbp - 64], xmm0
	mov qword ptr [rbp - 72], rax
	test byte ptr [rip + data_7c73d0], 1
	je .L8ae66
	mov rdi, qword ptr [rip + long_7c73e0]
	vzeroupper
	.byte 0x67,0xe8,0x1a,0x70,0xf7,0xff
.L8ae66:
	mov rax, qword ptr [rbx + 16]
	vmovups xmm0, xmmword ptr [rbx]
	mov word ptr [rbp - 168], 0
	lea r12, [rbp - 120]
	vmovups xmm1, xmmword ptr [rbx + 24]
	mov qword ptr [rip + long_7c73e0], rax
	mov eax, dword ptr [rbx + 39]
	vmovups xmmword ptr [rip + data_7c73d0], xmm0
	vmovups xmmword ptr [rip + block_7c73e8], xmm1
	mov dword ptr [rip + data_7c73f7], eax
	mov rbx, qword ptr [rip + block_7c7400]
	test rbx, rbx
	je .L8af0e
	mov r15, r13
	mov r13, qword ptr [rip + data_7c7408]
	mov rdi, rbx
	cmp r13, rbx
	je .L8aef7
	mov qword ptr [rbp - 48], r14
	lea r14, [rip + _ZdlPv]
	jmp .L8aed9
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L8aed0:
	add r13, -32
	cmp r13, rbx
	je .L8aeec
.L8aed9:
	test byte ptr [r13 - 32], 1
	je .L8aed0
	mov rdi, qword ptr [r13 - 16]
	vzeroupper
	call r14
	jmp .L8aed0
.L8aeec:
	mov rdi, qword ptr [rip + block_7c7400]
	mov r14, qword ptr [rbp - 48]
.L8aef7:
	mov qword ptr [rip + data_7c7408], rbx
	vzeroupper
	.byte 0x67,0xe8,0x79,0x6f,0xf7,0xff
	mov r13, r15
	lea r15, [rbp - 88]
.L8af0e:
	vmovups xmm0, xmmword ptr [rbp - 120]
	mov rax, qword ptr [rbp - 104]
	lea rdi, [rip + long_7c7418]
	mov qword ptr [r12 + 16], 0
	vmovups xmmword ptr [rip + block_7c7400], xmm0
	mov qword ptr [rip + long_7c7410], rax
	vxorps xmm0, xmm0, xmm0
	mov rsi, qword ptr [rip + block_7c7420]
	vmovups xmmword ptr [r12], xmm0
	vzeroupper
	call _ZNSt3__16__treeINS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEENS_4l_7b950
	mov rcx, qword ptr [rbp - 96]
	mov rax, qword ptr [rbp - 88]
	mov rdx, qword ptr [rbp - 80]
	mov qword ptr [rip + long_7c7418], rcx
	mov qword ptr [rip + block_7c7420], rax
	mov qword ptr [rip + data_7c7428], rdx
	test rdx, rdx
	je .L8af8f
	lea rcx, [rip + block_7c7420]
	vxorps xmm0, xmm0, xmm0
	mov qword ptr [rax + 16], rcx
	mov qword ptr [rbp - 96], r15
	vmovups xmmword ptr [r15], xmm0
	jmp .L8af9d
.L8af8f:
	lea rax, [rip + block_7c7420]
	mov qword ptr [rip + long_7c7418], rax
.L8af9d:
	mov rsi, qword ptr [rip + block_7c7438]
	lea rdi, [rip + long_7c7430]
	lea r15, [rbp - 96]
	lea r12, [rbp - 72]
	call _ZNSt3__16__treeINS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEENS_4l_7b950
	mov rax, qword ptr [rbp - 72]
	mov rsi, qword ptr [rbp - 64]
	mov rcx, qword ptr [rbp - 56]
	mov qword ptr [rip + long_7c7430], rax
	mov qword ptr [rip + block_7c7438], rsi
	mov qword ptr [rip + data_7c7440], rcx
	test rcx, rcx
	je .L8affd
	lea rax, [rip + block_7c7438]
	lea rcx, [rbp - 64]
	vxorps xmm0, xmm0, xmm0
	mov qword ptr [rsi + 16], rax
	xor esi, esi
	mov qword ptr [rbp - 72], rcx
	vmovups xmmword ptr [rcx], xmm0
	jmp .L8b00b
.L8affd:
	lea rax, [rip + block_7c7438]
	mov qword ptr [rip + long_7c7430], rax
.L8b00b:
	mov rdi, r12
	call _ZNSt3__16__treeINS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEENS_4l_7b950
	mov rsi, qword ptr [rbp - 88]
	mov rdi, r15
	call _ZNSt3__16__treeINS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEENS_4l_7b950
	mov rbx, qword ptr [rbp - 120]
	test rbx, rbx
	je .L8b06a
	mov r15, qword ptr [rbp - 112]
	mov rdi, rbx
	cmp r15, rbx
	je .L8b060
	mov r12, r14
	lea r14, [rip + _ZdlPv]
	jmp .L8b049
.L8b040:
	add r15, -32
	cmp r15, rbx
	je .L8b059
.L8b049:
	test byte ptr [r15 - 32], 1
	je .L8b040
	mov rdi, qword ptr [r15 - 16]
	call r14
	jmp .L8b040
.L8b059:
	mov rdi, qword ptr [rbp - 120]
	mov r14, r12
.L8b060:
	mov qword ptr [rbp - 112], rbx
	.byte 0x67,0xe8,0x16,0x6e,0xf7,0xff
.L8b06a:
	test byte ptr [rbp - 168], 1
	je .L8b080
	mov rdi, qword ptr [rbp - 152]
	.byte 0x67,0xe8,0x00,0x6e,0xf7,0xff
.L8b080:
	vmovups xmm0, xmmword ptr [r14]
	lea rdi, [rip + data_7c73d0]
	mov rsi, r13
	vmovups xmmword ptr [rip + data_7c73b8], xmm0
	mov rax, qword ptr [r14 + 16]
	mov qword ptr [rip + data_7c73c8], rax
	.byte 0x67,0xe8,0x18,0x1b,0xfa,0xff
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
	.size prepare_begin, . - prepare_begin
.endif

.ifndef FROM_C_prepare_look
	.section .text.prepare_look,"ax",@progbits
	.globl prepare_look
	.type prepare_look,@function
prepare_look:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 680
	vpxor xmm0, xmm0, xmm0
	lea rax, [rbp - 640]
	mov r12d, edx
	mov qword ptr [rbp - 624], 0
	mov qword ptr [rbp - 272], rax
	vmovdqa xmmword ptr [rbp - 640], xmm0
	mov byte ptr [rbp - 264], 0
	test esi, esi
	je .L8b162
	js .L8d6ca
	movsxd r15, esi
	mov rbx, rdi
	lea rax, [8*r15]
	lea rdi, [rax + 2*rax]
	.byte 0x67,0xe8,0xeb,0x6e,0x01,0x00
	mov qword ptr [rbp - 640], rax
	mov r14, rax
	mov qword ptr [rbp - 632], rax
	lea rax, [r15 + 2*r15]
	lea rdx, [rbx + 8*r15]
	lea rax, [r14 + 8*rax]
	mov qword ptr [rbp - 624], rax
	lea rdi, [rbp - 624]
	mov rsi, rbx
	mov rcx, r14
	call _ZNSt3__135__uninitialized_allocator_copy_implB8ne180100INS_9allocatorINS_12basi
	mov qword ptr [rbp - 632], rax
.L8b162:
	mov rdx, qword ptr [rip + data_7c73c8]
	lea rdi, [rbp - 672]
	lea rsi, [rbp - 640]
	.byte 0x67,0xe8,0x03,0xc9,0xfe,0xff
	mov rbx, qword ptr [rbp - 640]
	test rbx, rbx
	je .L8b1dd
	mov r14, qword ptr [rbp - 632]
	mov rdi, rbx
	cmp r14, rbx
	je .L8b1d0
	lea r15, [rip + _ZdlPv]
	jmp .L8b1b9
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L8b1b0:
	add r14, -24
	cmp r14, rbx
	je .L8b1c9
.L8b1b9:
	test byte ptr [r14 - 24], 1
	je .L8b1b0
	mov rdi, qword ptr [r14 - 8]
	call r15
	jmp .L8b1b0
.L8b1c9:
	mov rdi, qword ptr [rbp - 640]
.L8b1d0:
	mov qword ptr [rbp - 632], rbx
	.byte 0x67,0xe8,0xa3,0x6c,0xf7,0xff
.L8b1dd:
	lea rdi, [rbp - 672]
	.byte 0x67,0xe8,0x16,0xd0,0xfe,0xff
	mov qword ptr [rbp - 392], rax
	cmp byte ptr [rip + byte_7c73f9], 0
	je .L8b210
	xor ebx, ebx
	mov rax, qword ptr [rbp - 392]
	cmp rax, qword ptr [rip + data_7c73f0]
	je .L8d632
.L8b210:
	movzx ecx, byte ptr [rip + byte_7c73f8]
	mov rax, qword ptr [rip + block_7c73e8]
	mov rdx, qword ptr [rbp - 392]
	mov byte ptr [rip + byte_7c73f8], 1
	mov qword ptr [rip + block_7c73e8], rdx
	test r12d, r12d
	je .L8b25e
	test cl, cl
	je .L8b245
	cmp qword ptr [rbp - 392], rax
	je .L8b25e
.L8b245:
	mov r14, qword ptr [rbp - 672]
	mov ebx, 1
	cmp r14, qword ptr [rbp - 664]
	jne .L8d639
.L8b25e:
	mov r14, qword ptr [rip + data_7c7408]
	mov rbx, qword ptr [rip + block_7c7400]
	vpxor xmm0, xmm0, xmm0
	lea r13, [rbp - 72]
	mov dword ptr [rbp - 644], r12d
	mov qword ptr [rbp - 336], 0
	mov qword ptr [rbp - 72], r13
	mov qword ptr [rbp - 64], r13
	vmovdqa xmmword ptr [rbp - 352], xmm0
	mov qword ptr [rbp - 56], 0
	cmp r14, rbx
	je .L8b2c9
	lea r15, [rip + _ZdlPv]
	jmp .L8b2b9
	.byte 0x0f,0x1f,0x40,0x00
.L8b2b0:
	add r14, -32
	cmp r14, rbx
	je .L8b2c9
.L8b2b9:
	test byte ptr [r14 - 32], 1
	je .L8b2b0
	mov rdi, qword ptr [r14 - 16]
	call r15
	jmp .L8b2b0
.L8b2c9:
	mov qword ptr [rip + data_7c7408], rbx
	lea rdi, [rip + long_7c7418]
	lea rbx, [rip + block_7c7420]
	mov rsi, qword ptr [rip + block_7c7420]
	call _ZNSt3__16__treeINS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEENS_4l_7b950
	vpxor xmm0, xmm0, xmm0
	mov qword ptr [rip + long_7c7418], rbx
	lea rdi, [rip + long_7c7430]
	lea rbx, [rip + block_7c7438]
	vmovdqu xmmword ptr [rip + block_7c7420], xmm0
	mov rsi, qword ptr [rip + block_7c7438]
	call _ZNSt3__16__treeINS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEENS_4l_7b950
	vpxor xmm0, xmm0, xmm0
	mov qword ptr [rip + long_7c7430], rbx
	vmovdqu xmmword ptr [rip + block_7c7438], xmm0
	lea rdi, [rbp - 192]
	lea rsi, [rbp - 672]
	.byte 0x67,0xe8,0x62,0xd0,0xfe,0xff
	mov rax, qword ptr [rbp - 184]
	mov rbx, qword ptr [rbp - 192]
	mov qword ptr [rbp - 320], rax
	cmp rbx, rax
	je .L8c0ba
	movabs r15, 2305843009213693951
	jmp .L8b388
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L8b370:
	mov rbx, qword ptr [rbp - 48]
	add rbx, 168
	cmp rbx, qword ptr [rbp - 320]
	je .L8c0b3
.L8b388:
	mov rdi, rbx
	mov esi, 2185056011
	.byte 0x67,0xe8,0x7a,0xee,0xfe,0xff
	lea rdi, [rbp - 160]
	lea rsi, [rip + data_7c73d0]
	mov rdx, rax
	mov r14, rax
	.byte 0x67,0xe8,0x40,0x9b,0x00,0x00
	mov r12, qword ptr [rbp - 344]
	mov rax, qword ptr [rbp - 336]
	vpxor xmm0, xmm0, xmm0
	mov qword ptr [rbp - 576], 0
	mov qword ptr [rbp - 48], rbx
	vmovdqu ymmword ptr [rbp - 608], ymm0
	vmovdqu ymmword ptr [rbp - 640], ymm0
	cmp r12, rax
	jae .L8b400
	mov qword ptr [r12], r14
	add r12, 8
	jmp .L8b508
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L8b400:
	mov rdx, r15
	mov r15, qword ptr [rbp - 352]
	mov rbx, r12
	sub rbx, r15
	mov r13, rbx
	sar r13, 3
	lea rcx, [r13 + 1]
	cmp rcx, rdx
	ja .L8d6af
	sub rax, r15
	movabs rsi, 9223372036854775800
	mov r11, rax
	sar r11, 2
	cmp r11, rcx
	cmovbe r11, rcx
	cmp rax, rsi
	cmovae r11, rdx
	test r11, r11
	je .L8b475
	cmp r11, rdx
	ja .L8d6c0
	mov qword ptr [rbp - 312], r11
	lea rdi, [8*r11]
	vzeroupper
	.byte 0x67,0xe8,0xa4,0x6b,0x01,0x00
	mov r11, qword ptr [rbp - 312]
	jmp .L8b477
.L8b475:
	xor eax, eax
.L8b477:
	mov rsi, r12
	lea rcx, [rax + 8*r13]
	mov qword ptr [rax + 8*r13], r14
	sub rsi, r15
	je .L8b4c7
	add rsi, -8
	cmp rsi, 120
	jb .L8b4a7
	add rbx, rax
	mov rdx, r12
	sub rdx, rbx
	cmp rdx, 128
	jae .L8b631
.L8b4a7:
	mov rbx, qword ptr [rbp - 48]
	mov rdx, r12
	.byte 0x66,0x90
.L8b4b0:
	mov rsi, qword ptr [rdx - 8]
	add rdx, -8
	mov qword ptr [rcx - 8], rsi
	add rcx, -8
	cmp rdx, r15
	jne .L8b4b0
	jmp .L8b4cb
.L8b4c7:
	mov rbx, qword ptr [rbp - 48]
.L8b4cb:
	lea rdx, [rax + 8*r11]
	lea r12, [rax + 8*r13 + 8]
	mov qword ptr [rbp - 352], rcx
	mov qword ptr [rbp - 344], r12
	mov qword ptr [rbp - 336], rdx
	test r15, r15
	je .L8b4fa
	mov rdi, r15
	vzeroupper
	.byte 0x67,0xe8,0x86,0x69,0xf7,0xff
.L8b4fa:
	lea r13, [rbp - 72]
	movabs r15, 2305843009213693951
.L8b508:
	mov qword ptr [rbp - 344], r12
	lea rdi, [rbp - 160]
	lea rsi, [rbp - 640]
	vzeroupper
	.byte 0x67,0xe8,0x2a,0x9b,0x00,0x00
	movzx ecx, byte ptr [rbx + 144]
	test cl, 1
	je .L8b540
	mov rcx, qword ptr [rbx + 152]
	jmp .L8b542
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L8b540:
	shr ecx
.L8b542:
	test rcx, rcx
	mov esi, eax
	setne dl
	xor sil, 1
	or sil, dl
	jne .L8b570
	mov rdi, rbx
	lea rsi, [rbp - 160]
	lea rdx, [rbp - 640]
	call _ZN12_GLOBAL__N_16acceptERKN7convert6SourceERKNSt3__112basic_stringIcNS4_11char_
	jmp .L8bfb0
	.byte 0x66,0x90
.L8b570:
	test rcx, rcx
	je .L8bce5
	test al, al
	jne .L8b720
	vpxor xmm0, xmm0, xmm0
	lea rdi, [rbp - 640]
	lea rsi, [rbp - 272]
	mov qword ptr [rbp - 208], 0
	vmovdqu ymmword ptr [rbp - 240], ymm0
	vmovdqu ymmword ptr [rbp - 272], ymm0
	vzeroupper
	call _ZN7convert4NoteaSEOS0_
	lea rax, [rbp - 224]
	lea rdi, [rbp - 432]
	mov qword ptr [rbp - 432], rax
	call _ZNSt3__16vectorIN7convert4MadeENS_9allocatorIS2_EEE16__destroy_vectorclB8ne1801
	mov rbx, qword ptr [rbp - 248]
	test rbx, rbx
	je .L8b6d2
	mov r14, qword ptr [rbp - 240]
	mov rdi, rbx
	cmp r14, rbx
	jne .L8b60d
	jmp .L8b6c5
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L8b600:
	add r14, -48
	cmp r14, rbx
	je .L8b6be
.L8b60d:
	test byte ptr [r14 - 24], 1
	je .L8b61e
	mov rdi, qword ptr [r14 - 8]
	.byte 0x67,0xe8,0x62,0x68,0xf7,0xff
.L8b61e:
	test byte ptr [r14 - 48], 1
	je .L8b600
	mov rdi, qword ptr [r14 - 32]
	.byte 0x67,0xe8,0x51,0x68,0xf7,0xff
	jmp .L8b600
.L8b631:
	shr rsi, 3
	mov rbx, qword ptr [rbp - 48]
	mov rdx, r12
	xor r10d, r10d
	inc rsi
	mov rdi, rsi
	and rdi, -16
	lea r8, [8*rdi]
	mov r9, rdi
	sub rcx, r8
	sub rdx, r8
	lea r8, [rax + 8*r13 - 32]
	neg r9
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L8b670:
	vmovdqu ymm0, ymmword ptr [r12 + 8*r10 - 128]
	vmovdqu ymm1, ymmword ptr [r12 + 8*r10 - 96]
	vmovdqu ymm2, ymmword ptr [r12 + 8*r10 - 64]
	vmovdqu ymm3, ymmword ptr [r12 + 8*r10 - 32]
	vmovdqu ymmword ptr [r8 + 8*r10], ymm3
	vmovdqu ymmword ptr [r8 + 8*r10 - 32], ymm2
	vmovdqu ymmword ptr [r8 + 8*r10 - 64], ymm1
	vmovdqu ymmword ptr [r8 + 8*r10 - 96], ymm0
	add r10, -16
	cmp r9, r10
	jne .L8b670
	cmp rsi, rdi
	jne .L8b4b0
	jmp .L8b4cb
.L8b6be:
	mov rdi, qword ptr [rbp - 248]
.L8b6c5:
	mov qword ptr [rbp - 240], rbx
	.byte 0x67,0xe8,0xae,0x67,0xf7,0xff
.L8b6d2:
	mov rbx, qword ptr [rbp - 272]
	test rbx, rbx
	je .L8b720
	mov r14, qword ptr [rbp - 264]
	mov rdi, rbx
	cmp r14, rbx
	jne .L8b6f9
	jmp .L8b713
	nop
.L8b6f0:
	add r14, -32
	cmp r14, rbx
	je .L8b70c
.L8b6f9:
	test byte ptr [r14 - 32], 1
	je .L8b6f0
	mov rdi, qword ptr [r14 - 16]
	.byte 0x67,0xe8,0x76,0x67,0xf7,0xff
	jmp .L8b6f0
.L8b70c:
	mov rdi, qword ptr [rbp - 272]
.L8b713:
	mov qword ptr [rbp - 264], rbx
	.byte 0x67,0xe8,0x60,0x67,0xf7,0xff
.L8b720:
	mov r15, qword ptr [rbp - 592]
	mov rbx, qword ptr [rbp - 584]
	vpxor xmm0, xmm0, xmm0
	lea rax, [rbp - 264]
	mov qword ptr [rbp - 80], 0
	vmovdqu xmmword ptr [rax], xmm0
	mov qword ptr [rbp - 272], rax
	lea rax, [rbp - 424]
	vmovdqa xmmword ptr [rbp - 96], xmm0
	vmovdqu xmmword ptr [rax], xmm0
	mov qword ptr [rbp - 432], rax
	cmp r15, rbx
	jne .L8b7a9
	jmp .L8b8c1
	nop dword ptr [rax]
.L8b770:
	mov rcx, qword ptr [r15 + 64]
	lea rax, [r14 + 104]
	mov qword ptr [rax + 16], rcx
	vmovups xmm0, xmmword ptr [r15 + 48]
	vmovups xmmword ptr [rax], xmm0
	mov word ptr [r15 + 48], 0
	vmovdqu xmm0, xmmword ptr [r15 + 72]
	add r15, 88
	vmovdqu xmmword ptr [r14 + 128], xmm0
	cmp r15, rbx
	je .L8b850
.L8b7a9:
	mov qword ptr [rbp - 696], r15
	lea rcx, [rip + data_663e89]
	lea rdi, [rbp - 128]
	lea rsi, [rbp - 272]
	mov rdx, r15
	lea r8, [rbp - 696]
	lea r9, [rbp - 384]
	call _ZNSt3__16__treeINS_12__value_typeINS_12basic_stringIcNS_11char_traitsIcEENS_9al_8e940
	mov r14, qword ptr [rbp - 128]
	test byte ptr [r14 + 56], 1
	je .L8b7ed
	mov rdi, qword ptr [r14 + 72]
	.byte 0x67,0xe8,0x93,0x66,0xf7,0xff
.L8b7ed:
	mov rcx, qword ptr [r15 + 16]
	lea rax, [r14 + 56]
	mov qword ptr [rax + 16], rcx
	vmovups xmm0, xmmword ptr [r15]
	vmovups xmmword ptr [rax], xmm0
	mov word ptr [r15], 0
	test byte ptr [r14 + 80], 1
	je .L8b819
	mov rdi, qword ptr [r14 + 96]
	.byte 0x67,0xe8,0x67,0x66,0xf7,0xff
.L8b819:
	mov rcx, qword ptr [r15 + 40]
	lea rax, [r14 + 80]
	mov qword ptr [rax + 16], rcx
	vmovups xmm0, xmmword ptr [r15 + 24]
	vmovups xmmword ptr [rax], xmm0
	mov word ptr [r15 + 24], 0
	test byte ptr [r14 + 104], 1
	je .L8b770
	mov rdi, qword ptr [r14 + 120]
	.byte 0x67,0xe8,0x35,0x66,0xf7,0xff
	jmp .L8b770
.L8b850:
	mov rbx, qword ptr [rbp - 592]
	mov r15, qword ptr [rbp - 584]
	cmp r15, rbx
	jne .L8b879
	jmp .L8b8c1
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L8b870:
	add r15, -88
	cmp r15, rbx
	je .L8b8be
.L8b879:
	test byte ptr [r15 - 40], 1
	jne .L8b890
	test byte ptr [r15 - 64], 1
	jne .L8b8a1
.L8b887:
	test byte ptr [r15 - 88], 1
	je .L8b870
	jmp .L8b8b2
.L8b890:
	mov rdi, qword ptr [r15 - 24]
	.byte 0x67,0xe8,0xe6,0x65,0xf7,0xff
	test byte ptr [r15 - 64], 1
	je .L8b887
.L8b8a1:
	mov rdi, qword ptr [r15 - 48]
	.byte 0x67,0xe8,0xd5,0x65,0xf7,0xff
	test byte ptr [r15 - 88], 1
	je .L8b870
.L8b8b2:
	mov rdi, qword ptr [r15 - 72]
	.byte 0x67,0xe8,0xc4,0x65,0xf7,0xff
	jmp .L8b870
.L8b8be:
	mov r15, rbx
.L8b8c1:
	mov rbx, qword ptr [rbp - 48]
	mov qword ptr [rbp - 584], r15
	mov r15, qword ptr [rbx + 96]
	mov r12, qword ptr [rbx + 104]
	lea rax, [rbx + 96]
	mov qword ptr [rbp - 312], rax
	cmp r15, r12
	jne .L8b928
	vmovq xmm0, r15
	vpbroadcastq xmm0, xmm0
	jmp .L8bacf
.L8b8f3:
	lea rax, [r15 + 24]
	mov rcx, qword ptr [rax + 16]
	mov qword ptr [rdi + 16], rcx
	vmovdqu xmm0, xmmword ptr [rax]
	vmovdqu xmmword ptr [rdi], xmm0
.L8b907:
	vmovdqu xmm0, xmmword ptr [r15 + 48]
	vmovdqu xmmword ptr [r14 + 48], xmm0
	add r14, 64
	mov qword ptr [rbp - 88], r14
.L8b91b:
	add r15, 64
	cmp r15, r12
	je .L8bac4
.L8b928:
	lea rdi, [rbp - 272]
	mov rsi, r15
	call _ZNSt3__16__treeINS_12__value_typeINS_12basic_stringIcNS_11char_traitsIcEENS_9al_8ec00
	mov r14, rax
	lea rcx, [rbp - 264]
	cmp r14, rcx
	je .L8ba20
	mov rbx, qword ptr [r14 + 128]
	mov rdi, r15
	.byte 0x67,0xe8,0x66,0xe7,0xfe,0xff
	cmp rbx, rax
	mov rbx, qword ptr [rbp - 48]
	jne .L8ba20
	lea rbx, [r14 + 80]
	lea rdi, [rbp - 128]
	lea rsi, [rbp - 432]
	mov rdx, rbx
	mov rcx, rbx
	call _ZNSt3__16__treeINS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEENS_4l_8f440
	mov rax, qword ptr [rbp - 584]
	lea rsi, [r14 + 56]
	cmp rax, qword ptr [rbp - 576]
	jae .L8ba99
	mov rdx, qword ptr [rsi + 16]
	vpxor xmm1, xmm1, xmm1
	mov rcx, r14
	sub rcx, -128
	mov qword ptr [rax + 16], rdx
	vmovups xmm0, xmmword ptr [rsi]
	vmovups xmmword ptr [rax], xmm0
	vmovdqu xmmword ptr [rsi], xmm1
	mov qword ptr [rsi + 16], 0
	mov rdx, qword ptr [rbx + 16]
	mov qword ptr [rax + 40], rdx
	vmovups xmm0, xmmword ptr [rbx]
	vmovups xmmword ptr [rax + 24], xmm0
	vmovdqu xmmword ptr [rbx], xmm1
	mov qword ptr [rbx + 16], 0
	mov rbx, qword ptr [rbp - 48]
	mov rdx, qword ptr [r14 + 120]
	mov qword ptr [rax + 64], rdx
	vmovups xmm0, xmmword ptr [r14 + 104]
	vmovups xmmword ptr [rax + 48], xmm0
	vmovdqu xmmword ptr [r14 + 104], xmm1
	mov qword ptr [r14 + 120], 0
	vmovdqu xmm0, xmmword ptr [rcx]
	vmovdqu xmmword ptr [rax + 72], xmm0
	add rax, 88
	jmp .L8baa9
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L8ba20:
	mov r14, qword ptr [rbp - 88]
	cmp r14, qword ptr [rbp - 80]
	jae .L8ba50
	test byte ptr [r15], 1
	jne .L8ba68
	mov rax, qword ptr [r15 + 16]
	mov qword ptr [r14 + 16], rax
	vmovdqu xmm0, xmmword ptr [r15]
	vmovdqu xmmword ptr [r14], xmm0
	jmp .L8ba78
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L8ba50:
	lea rdi, [rbp - 96]
	mov rsi, r15
	call _ZNSt3__16vectorIN7convert4FileENS_9allocatorIS2_EEE21__push_back_slow_pathIRKS2
	mov r14, rax
	mov qword ptr [rbp - 88], rax
	jmp .L8b91b
.L8ba68:
	mov rdx, qword ptr [r15 + 8]
	mov rsi, qword ptr [r15 + 16]
	mov rdi, r14
	call _ZNSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEE25__init_copy_cto
.L8ba78:
	test byte ptr [r15 + 24], 1
	lea rdi, [r14 + 24]
	je .L8b8f3
	mov rdx, qword ptr [r15 + 32]
	mov rsi, qword ptr [r15 + 40]
	call _ZNSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEE25__init_copy_cto
	jmp .L8b907
.L8ba99:
	lea rdi, [rbp - 592]
	call _ZNSt3__16vectorIN7convert4MadeENS_9allocatorIS2_EEE21__push_back_slow_pathIS2_E
	mov rbx, qword ptr [rbp - 48]
.L8baa9:
	mov qword ptr [rbp - 584], rax
	lea rdi, [rbp - 272]
	mov rsi, r14
	call _ZNSt3__16__treeINS_12__value_typeINS_12basic_stringIcNS_11char_traitsIcEENS_9al_8efa0
	jmp .L8b91b
.L8bac4:
	mov rax, qword ptr [rbp - 312]
	vmovdqu xmm0, xmmword ptr [rax]
.L8bacf:
	vmovdqa xmm1, xmmword ptr [rbp - 96]
	vmovdqu xmmword ptr [rbx + 96], xmm1
	vmovdqa xmmword ptr [rbp - 96], xmm0
	mov rax, qword ptr [rbx + 112]
	mov rcx, qword ptr [rbp - 80]
	mov qword ptr [rbx + 112], rcx
	mov qword ptr [rbp - 80], rax
	lea rdi, [rbp - 160]
	lea rsi, [rbp - 432]
	.byte 0x67,0xe8,0x2e,0xae,0x00,0x00
	mov rbx, qword ptr [rbp - 256]
	mov r14, qword ptr [rbp - 96]
	test r14, r14
	je .L8bb5b
	mov r15, qword ptr [rbp - 88]
	mov rdi, r14
	cmp r15, r14
	jne .L8bb29
	jmp .L8bb51
.L8bb20:
	add r15, -64
	cmp r15, r14
	je .L8bb4d
.L8bb29:
	test byte ptr [r15 - 40], 1
	je .L8bb3a
	mov rdi, qword ptr [r15 - 24]
	.byte 0x67,0xe8,0x46,0x63,0xf7,0xff
.L8bb3a:
	test byte ptr [r15 - 64], 1
	je .L8bb20
	mov rdi, qword ptr [r15 - 48]
	.byte 0x67,0xe8,0x35,0x63,0xf7,0xff
	jmp .L8bb20
.L8bb4d:
	mov rdi, qword ptr [rbp - 96]
.L8bb51:
	mov qword ptr [rbp - 88], r14
	.byte 0x67,0xe8,0x25,0x63,0xf7,0xff
.L8bb5b:
	mov rsi, qword ptr [rbp - 424]
	lea rdi, [rbp - 432]
	call _ZNSt3__16__treeINS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEENS_4l_7b950
	mov rsi, qword ptr [rbp - 264]
	lea rdi, [rbp - 272]
	call _ZNSt3__16__treeINS_12__value_typeINS_12basic_stringIcNS_11char_traitsIcEENS_9al_8f3b0
	mov rax, qword ptr [rbp - 48]
	movabs r15, 2305843009213693951
	mov rcx, qword ptr [rax + 104]
	mov rdx, rcx
	sub rdx, qword ptr [rax + 96]
	sar rdx, 6
	cmp rdx, 4097
	jb .L8bcd5
	lea rcx, [rdx - 4096]
	mov rdi, qword ptr [rbp - 48]
	mov r8d, 4096
	lea rsi, [rip + aModelsZuFilesO]
	xor eax, eax
	call _ZN12_GLOBAL__N_13sayERKNSt3__112basic_stringIcNS0_11char_traitsIcEENS0_9allocat
	mov rax, qword ptr [rbp - 48]
	mov r14, qword ptr [rax + 104]
	mov rcx, qword ptr [rax + 96]
	mov rax, r14
	sub rax, rcx
	mov rdx, rax
	sar rdx, 6
	cmp rdx, 4097
	jb .L8bc3e
	mov r15d, 4096
	mov r12d, 262144
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L8bc00:
	add rcx, r12
	lea rdi, [rbp - 272]
	lea rsi, [rip + long_7c7418]
	mov rdx, rcx
	call _ZNSt3__16__treeINS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEENS_4l_8f440
	mov rax, qword ptr [rbp - 48]
	inc r15
	add r12, 64
	mov r14, qword ptr [rax + 104]
	mov rcx, qword ptr [rax + 96]
	mov rax, r14
	sub rax, rcx
	mov rdx, rax
	sar rdx, 6
	cmp r15, rdx
	jb .L8bc00
.L8bc3e:
	cmp rdx, 4095
	ja .L8bc6f
	mov esi, 4096
	sub rsi, rdx
	mov rdi, qword ptr [rbp - 312]
	call _ZNSt3__16vectorIN7convert4FileENS_9allocatorIS2_EEE8__appendEm
	movabs r15, 2305843009213693951
	mov rax, qword ptr [rbp - 48]
	mov rcx, qword ptr [rax + 104]
	jmp .L8bcd5
.L8bc6f:
	cmp rax, 262144
	jne .L8bc7c
	mov rcx, r14
	jmp .L8bccb
.L8bc7c:
	add rcx, 262144
	cmp r14, rcx
	je .L8bcc3
	mov r15, rcx
	jmp .L8bc99
	nop dword ptr [rax]
.L8bc90:
	add r14, -64
	cmp r14, rcx
	je .L8bcc3
.L8bc99:
	test byte ptr [r14 - 40], 1
	je .L8bcad
	mov rdi, qword ptr [r14 - 24]
	.byte 0x67,0xe8,0xd6,0x61,0xf7,0xff
	mov rcx, r15
.L8bcad:
	test byte ptr [r14 - 64], 1
	je .L8bc90
	mov rdi, qword ptr [r14 - 48]
	.byte 0x67,0xe8,0xc2,0x61,0xf7,0xff
	mov rcx, r15
	jmp .L8bc90
.L8bcc3:
	mov rax, qword ptr [rbp - 48]
	mov qword ptr [rax + 104], rcx
.L8bccb:
	movabs r15, 2305843009213693951
.L8bcd5:
	mov rax, qword ptr [rbp - 312]
	cmp qword ptr [rax], rcx
	je .L8bda0
.L8bce5:
	mov edi, 368
	.byte 0x67,0xe8,0x20,0x63,0x01,0x00
	mov rsi, qword ptr [rbp - 48]
	mov rcx, qword ptr [rbp - 72]
	vpxor xmm0, xmm0, xmm0
	mov rdi, rax
	vmovdqu ymmword ptr [rax + 336], ymm0
	vmovdqu ymmword ptr [rax + 304], ymm0
	vmovdqu ymmword ptr [rax + 272], ymm0
	vmovdqu ymmword ptr [rax + 240], ymm0
	vmovdqu ymmword ptr [rax + 208], ymm0
	vmovdqu ymmword ptr [rax + 176], ymm0
	vmovdqu ymmword ptr [rax + 144], ymm0
	vmovdqu ymmword ptr [rax + 112], ymm0
	vmovdqu ymmword ptr [rax + 80], ymm0
	vmovdqu ymmword ptr [rax + 48], ymm0
	vmovdqu ymmword ptr [rax + 16], ymm0
	mov qword ptr [rax + 8], r13
	add rdi, 16
	mov qword ptr [rax], rcx
	mov qword ptr [rcx + 8], rax
	mov qword ptr [rbp - 72], rax
	inc qword ptr [rbp - 56]
	vzeroupper
	call _ZN7convert6SourceaSEOS0_
	mov rdi, qword ptr [rbp - 72]
	mov eax, 184
	add rdi, rax
	lea rsi, [rbp - 160]
	.byte 0x67,0xe8,0x0d,0x10,0xfa,0xff
	mov rdi, qword ptr [rbp - 72]
	mov eax, 280
	lea rsi, [rbp - 640]
	add rdi, rax
	call _ZN7convert4NoteaSEOS0_
	jmp .L8bfb0
.L8bda0:
	test rbx, rbx
	je .L8bdb9
	lea rdi, [rbp - 160]
	lea rsi, [rbp - 640]
	.byte 0x67,0xe8,0x67,0xa3,0x00,0x00
.L8bdb9:
	mov rsi, qword ptr [rbp - 592]
	mov rax, qword ptr [rbp - 584]
	cmp rsi, rax
	je .L8bdfc
	mov rdx, rax
	movabs rcx, 3353953467947191203
	sub rdx, rsi
	add rdx, -88
	mulx rdi, rdi, rcx
	mov rbx, qword ptr [rbp - 48]
	cmp rdx, 1320
	jae .L8be07
	xor ecx, ecx
	mov rdx, rsi
	jmp .L8bf50
.L8bdfc:
	mov rbx, qword ptr [rbp - 48]
	xor ecx, ecx
	jmp .L8bf62
.L8be07:
	shr rdi, 4
	lea rcx, [rsi + 1400]
	vpxor xmm0, xmm0, xmm0
	vpxor xmm1, xmm1, xmm1
	vpxor xmm2, xmm2, xmm2
	vpxor xmm3, xmm3, xmm3
	vpxor xmm10, xmm10, xmm10
	inc rdi
	mov r8, rdi
	and r8, -16
	imul rdx, r8, 88
	mov r9, r8
	add rdx, rsi
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L8be40:
	vmovq xmm4, qword ptr [rcx - 1056]
	vmovq xmm5, qword ptr [rcx - 1144]
	vmovq xmm6, qword ptr [rcx - 1320]
	vmovq xmm7, qword ptr [rcx - 968]
	vmovq xmm8, qword ptr [rcx - 616]
	vmovq xmm9, qword ptr [rcx - 264]
	vpunpcklqdq xmm4, xmm5, xmm4
	vmovq xmm5, qword ptr [rcx - 1232]
	vpunpcklqdq xmm5, xmm6, xmm5
	vmovq xmm6, qword ptr [rcx - 792]
	vinserti128 ymm4, ymm5, xmm4, 1
	vmovq xmm5, qword ptr [rcx - 704]
	vpcmpeqq ymm4, ymm4, ymm10
	vpsubq ymm0, ymm0, ymm4
	vpunpcklqdq xmm5, xmm6, xmm5
	vmovq xmm6, qword ptr [rcx - 880]
	vpunpcklqdq xmm6, xmm7, xmm6
	vmovq xmm7, qword ptr [rcx - 440]
	vinserti128 ymm5, ymm6, xmm5, 1
	vmovq xmm6, qword ptr [rcx - 352]
	vpcmpeqq ymm4, ymm5, ymm10
	vpsubq ymm1, ymm1, ymm4
	vpunpcklqdq xmm6, xmm7, xmm6
	vmovq xmm7, qword ptr [rcx - 528]
	vpunpcklqdq xmm7, xmm8, xmm7
	vmovq xmm8, qword ptr [rcx - 88]
	vinserti128 ymm6, ymm7, xmm6, 1
	vmovq xmm7, qword ptr [rcx]
	vpcmpeqq ymm4, ymm6, ymm10
	vpsubq ymm2, ymm2, ymm4
	vpunpcklqdq xmm7, xmm8, xmm7
	vmovq xmm8, qword ptr [rcx - 176]
	add rcx, 1408
	add r9, -16
	vpunpcklqdq xmm8, xmm9, xmm8
	vinserti128 ymm7, ymm8, xmm7, 1
	vpcmpeqq ymm4, ymm7, ymm10
	vpsubq ymm3, ymm3, ymm4
	jne .L8be40
	vpaddq ymm0, ymm1, ymm0
	vpaddq ymm1, ymm3, ymm2
	vpaddq ymm0, ymm1, ymm0
	vextracti128 xmm1, ymm0, 1
	vpaddq xmm0, xmm0, xmm1
	vpshufd xmm1, xmm0, 238
	vpaddq xmm0, xmm0, xmm1
	vmovq rcx, xmm0
	cmp rdi, r8
	je .L8bf62
.L8bf50:
	cmp qword ptr [rdx + 80], 1
	adc rcx, 0
	add rdx, 88
	cmp rdx, rax
	jne .L8bf50
.L8bf62:
	sub rax, rsi
	movabs rdx, 3353953467947191203
	sar rax, 3
	imul rax, rdx
	sub rax, rcx
	mov rdx, rax
	mov rdi, rbx
	lea rsi, [rip + aModelsZuFilesO_0]
	xor eax, eax
	vzeroupper
	call _ZN12_GLOBAL__N_13sayERKNSt3__112basic_stringIcNS0_11char_traitsIcEENS0_9allocat
	mov rdi, rbx
	lea rsi, [rbp - 160]
	lea rdx, [rbp - 640]
	call _ZN12_GLOBAL__N_16acceptERKN7convert6SourceERKNSt3__112basic_stringIcNS4_11char_
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L8bfb0:
	lea rax, [rbp - 592]
	lea rdi, [rbp - 272]
	mov qword ptr [rbp - 272], rax
	call _ZNSt3__16vectorIN7convert4MadeENS_9allocatorIS2_EEE16__destroy_vectorclB8ne1801
	mov rbx, qword ptr [rbp - 616]
	test rbx, rbx
	je .L8c034
	mov r14, qword ptr [rbp - 608]
	mov rdi, rbx
	cmp r14, rbx
	jne .L8bff9
	jmp .L8c027
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L8bff0:
	add r14, -48
	cmp r14, rbx
	je .L8c020
.L8bff9:
	test byte ptr [r14 - 24], 1
	je .L8c00a
	mov rdi, qword ptr [r14 - 8]
	.byte 0x67,0xe8,0x76,0x5e,0xf7,0xff
.L8c00a:
	test byte ptr [r14 - 48], 1
	je .L8bff0
	mov rdi, qword ptr [r14 - 32]
	.byte 0x67,0xe8,0x65,0x5e,0xf7,0xff
	jmp .L8bff0
	nop dword ptr [rax]
.L8c020:
	mov rdi, qword ptr [rbp - 616]
.L8c027:
	mov qword ptr [rbp - 608], rbx
	.byte 0x67,0xe8,0x4c,0x5e,0xf7,0xff
.L8c034:
	mov rbx, qword ptr [rbp - 640]
	test rbx, rbx
	je .L8c094
	mov r14, qword ptr [rbp - 632]
	mov rdi, rbx
	cmp r14, rbx
	jne .L8c069
	jmp .L8c087
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L8c060:
	add r14, -32
	cmp r14, rbx
	je .L8c080
.L8c069:
	test byte ptr [r14 - 32], 1
	je .L8c060
	mov rdi, qword ptr [r14 - 16]
	.byte 0x67,0xe8,0x06,0x5e,0xf7,0xff
	jmp .L8c060
	.byte 0x0f,0x1f,0x40,0x00
.L8c080:
	mov rdi, qword ptr [rbp - 640]
.L8c087:
	mov qword ptr [rbp - 632], rbx
	.byte 0x67,0xe8,0xec,0x5d,0xf7,0xff
.L8c094:
	test byte ptr [rbp - 160], 1
	je .L8b370
	mov rdi, qword ptr [rbp - 144]
	.byte 0x67,0xe8,0xd2,0x5d,0xf7,0xff
	jmp .L8b370
.L8c0b3:
	mov rbx, qword ptr [rbp - 192]
.L8c0ba:
	test rbx, rbx
	je .L8c108
	mov rax, rbx
	mov rbx, qword ptr [rbp - 184]
	mov rdi, rax
	mov r14, rax
	cmp rbx, rax
	je .L8c0fb
	mov r15, r14
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L8c0e0:
	add rbx, -168
	mov rdi, rbx
	call convert__Source___Source
	cmp rbx, r15
	jne .L8c0e0
	mov rdi, qword ptr [rbp - 192]
.L8c0fb:
	mov qword ptr [rbp - 184], r14
	.byte 0x67,0xe8,0x78,0x5d,0xf7,0xff
.L8c108:
	cmp dword ptr [rbp - 644], 0
	je .L8cb00
	mov rax, qword ptr [rbp - 352]
	mov rcx, qword ptr [rbp - 344]
	cmp rax, rcx
	je .L8c141
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L8c130:
	cmp qword ptr [rax], 0
	je .L8c141
	add rax, 8
	cmp rax, rcx
	jne .L8c130
	jmp .L8c146
.L8c141:
	cmp rax, rcx
	jne .L8c15a
.L8c146:
	lea rdi, [rip + data_7c73d0]
	lea rsi, [rbp - 352]
	.byte 0x67,0xe8,0x26,0xae,0x00,0x00
.L8c15a:
	cmp qword ptr [rbp - 56], 0
	je .L8cba8
	lea rdi, [rip + data_7c73d0]
	.byte 0x67,0xe8,0x9e,0x8b,0x00,0x00
	test al, al
	je .L8cbb2
	.byte 0x67,0xe8,0x40,0xd6,0xf9,0xff
	mov rbx, qword ptr [rbp - 64]
	vpxor xmm0, xmm0, xmm0
	mov qword ptr [rbp - 432], rax
	mov qword ptr [rbp - 424], 0
	mov dword ptr [rbp - 416], 0
	mov qword ptr [rbp - 408], 0
	mov byte ptr [rbp - 400], 0
	mov qword ptr [rbp - 368], 0
	vmovdqa xmmword ptr [rbp - 384], xmm0
	jmp .L8c204
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L8c1d0:
	mov rax, qword ptr [rbx]
	mov r14, qword ptr [rbx + 8]
	mov rdi, rbx
	mov qword ptr [rax + 8], r14
	mov qword ptr [r14], rax
	dec qword ptr [rbp - 56]
	call _ZNSt3__110__list_impIN12_GLOBAL__N_14TaskENS_9allocatorIS2_EEE13__delete_nodeB8
	movzx esi, byte ptr [rbp - 128]
	mov rbx, r14
	and sil, 1
	test sil, sil
	je .L8c204
.L8c1fa:
	mov rdi, qword ptr [rbp - 112]
	.byte 0x67,0xe8,0x7c,0x5c,0xf7,0xff
.L8c204:
	cmp rbx, r13
	je .L8cbed
	mov r15, qword ptr [rbx + 112]
	mov r12, qword ptr [rbx + 120]
	cmp r15, r12
	je .L8c330
	lea r14, [rbx + 256]
	jmp .L8c287
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L8c230:
	vmovaps xmm0, xmmword ptr [rbp - 640]
	lea rdx, [rbp - 624]
	vmovups xmmword ptr [rax], xmm0
	mov rcx, qword ptr [rdx + 16]
	mov qword ptr [rax + 32], rcx
	vmovdqu xmm0, xmmword ptr [rdx]
	vmovdqu xmmword ptr [rax + 16], xmm0
	vpxor xmm0, xmm0, xmm0
	mov qword ptr [rdx + 16], 0
	vmovdqu xmmword ptr [rdx], xmm0
	mov rcx, qword ptr [rbp - 600]
	mov qword ptr [rax + 40], rcx
	add rax, 48
	mov qword ptr [rbx + 264], rax
.L8c27a:
	add r15, 64
	cmp r15, r12
	je .L8c330
.L8c287:
	vpxor xmm0, xmm0, xmm0
	vmovdqa xmmword ptr [rbp - 640], xmm0
	test byte ptr [r15], 1
	jne .L8c2c0
	mov rax, qword ptr [r15 + 16]
	lea rcx, [rbp - 624]
	mov qword ptr [rcx + 16], rax
	vmovdqu xmm0, xmmword ptr [r15]
	vmovdqu xmmword ptr [rcx], xmm0
	jmp .L8c2d4
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L8c2c0:
	mov rdx, qword ptr [r15 + 8]
	mov rsi, qword ptr [r15 + 16]
	lea rdi, [rbp - 624]
	call _ZNSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEE25__init_copy_cto
.L8c2d4:
	mov rax, qword ptr [r15 + 48]
	mov qword ptr [rbp - 600], rax
	mov rax, qword ptr [rbx + 264]
	cmp rax, qword ptr [rbx + 272]
	jb .L8c230
	mov rdi, r14
	lea rsi, [rbp - 640]
	call _ZNSt3__16vectorIN7convert4ItemENS_9allocatorIS2_EEE21__push_back_slow_pathIS2_E
	test byte ptr [rbp - 624], 1
	mov qword ptr [rbx + 264], rax
	je .L8c27a
	mov rdi, qword ptr [rbp - 608]
	.byte 0x67,0xe8,0x5d,0x5b,0xf7,0xff
	jmp .L8c27a
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L8c330:
	movzx eax, byte ptr [rbx + 40]
	test al, 1
	je .L8c340
	mov rax, qword ptr [rbx + 48]
	jmp .L8c342
	.byte 0x66,0x90
.L8c340:
	shr eax
.L8c342:
	lea r15, [rbp - 160]
	lea r14, [rbx + 16]
	test rax, rax
	je .L8c3f0
	movzx eax, byte ptr [rbx + 136]
	test al, 1
	je .L8c410
	mov rax, qword ptr [rbx + 144]
	test rax, rax
	je .L8c41b
.L8c375:
	lea rdx, [rbx + 136]
	lea rdi, [rbp - 272]
	lea rsi, [rip + aExtract]
	.byte 0x67,0xe8,0x00,0x38,0xfa,0xff
	lea rdi, [rbp - 272]
	lea rsi, [rip + aInThatFolder]
	.byte 0x67,0xe8,0x0c,0x0c,0xfa,0xff
	mov rcx, qword ptr [rax + 16]
	mov qword ptr [rbp - 624], rcx
	vmovdqu xmm0, xmmword ptr [rax]
	vmovdqa xmmword ptr [rbp - 640], xmm0
	vpxor xmm0, xmm0, xmm0
	mov qword ptr [rax + 16], 0
	vmovdqu xmmword ptr [rax], xmm0
	test byte ptr [rbp - 272], 1
	je .L8c45a
	mov rdi, qword ptr [rbp - 256]
	.byte 0x67,0xe8,0x9b,0x5a,0xf7,0xff
	jmp .L8c45a
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L8c3f0:
	vpxor xmm0, xmm0, xmm0
	mov qword ptr [rbp - 112], 0
	vmovdqa xmmword ptr [rbp - 128], xmm0
	jmp .L8c9c7
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L8c410:
	shr eax
	test rax, rax
	jne .L8c375
.L8c41b:
	mov edi, 40
	.byte 0x67,0xe8,0xea,0x5b,0x01,0x00
	vmovdqu ymm0, ymmword ptr [rip + block_d0790]
	mov qword ptr [rbp - 624], rax
	mov qword ptr [rbp - 640], 41
	mov qword ptr [rbp - 632], 36
	mov dword ptr [rax + 32], 779709541
	vmovdqu ymmword ptr [rax], ymm0
	mov byte ptr [rax + 36], 0
.L8c45a:
	mov rax, qword ptr [rbx + 64]
	mov qword ptr [rbp - 48], r14
	cmp rax, qword ptr [rbx + 72]
	je .L8c5e0
	lea r12, [rbx + 208]
	lea rdi, [rbx + 40]
	lea rsi, [rbx + 64]
	mov rdx, r12
	vzeroupper
	.byte 0x67,0xe8,0xe9,0xaa,0xff,0xff
	mov r14, rax
	test rax, rax
	je .L8c5f5
	mov rdx, qword ptr [rbp - 48]
	mov rdi, r15
	lea rsi, [rip + aCouldNotReadTh_0]
	.byte 0x67,0xe8,0xe9,0x36,0xfa,0xff
	mov rdi, r15
	lea r15, [rip + _ZNSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEE6appendEPKc]
	lea rsi, [rip + text_d83a9]
	call r15
	mov rcx, qword ptr [rax + 16]
	mov qword ptr [rbp - 176], rcx
	vmovdqu xmm0, xmmword ptr [rax]
	vmovdqa xmmword ptr [rbp - 192], xmm0
	vpxor xmm0, xmm0, xmm0
	mov qword ptr [rax + 16], 0
	vmovdqu xmmword ptr [rax], xmm0
	lea rdi, [rbp - 192]
	mov rsi, r14
	call r15
	mov rcx, qword ptr [rax + 16]
	mov qword ptr [rbp - 80], rcx
	vmovdqu xmm0, xmmword ptr [rax]
	vmovdqa xmmword ptr [rbp - 96], xmm0
	vpxor xmm0, xmm0, xmm0
	mov qword ptr [rax + 16], 0
	vmovdqu xmmword ptr [rax], xmm0
	lea rdi, [rbp - 96]
	lea rsi, [rip + text_d3757]
	call r15
	mov r14, qword ptr [rbp - 48]
	mov rcx, qword ptr [rax + 16]
	mov qword ptr [rbp - 256], rcx
	vmovdqu xmm0, xmmword ptr [rax]
	vmovdqa xmmword ptr [rbp - 272], xmm0
	vpxor xmm0, xmm0, xmm0
	mov qword ptr [rax + 16], 0
	vmovdqu xmmword ptr [rax], xmm0
	movzx eax, byte ptr [rbp - 640]
	mov rsi, qword ptr [rbp - 624]
	mov edx, eax
	shr edx
	test al, 1
	lea rax, [rbp - 639]
	cmovne rdx, qword ptr [rbp - 632]
	cmove rsi, rax
	lea rdi, [rbp - 272]
	.byte 0x67,0xe8,0x53,0xf8,0xf9,0xff
	mov rcx, qword ptr [rax + 16]
	mov qword ptr [rbp - 112], rcx
	vmovdqu xmm0, xmmword ptr [rax]
	vmovdqa xmmword ptr [rbp - 128], xmm0
	vpxor xmm0, xmm0, xmm0
	mov qword ptr [rax + 16], 0
	vmovdqu xmmword ptr [rax], xmm0
	test byte ptr [rbp - 272], 1
	jne .L8c652
	test byte ptr [rbp - 96], 1
	jne .L8c669
.L8c5b5:
	test byte ptr [rbp - 192], 1
	jne .L8c680
.L8c5c2:
	test byte ptr [rbp - 160], 1
	jne .L8c69a
	jmp .L8c9b1
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L8c5e0:
	movzx eax, byte ptr [rbx + 16]
	test al, 1
	je .L8c6a6
	mov r14, qword ptr [rbx + 24]
	jmp .L8c6ac
.L8c5f5:
	lea rdi, [rbp - 272]
	mov rsi, r12
	.byte 0x67,0xe8,0x0b,0x3a,0xf7,0xff
	mov r15, qword ptr [rbx + 256]
	test r15, r15
	je .L8c7e8
	mov r12, qword ptr [rbx + 264]
	lea r14, [rbx + 256]
	mov rdi, r15
	cmp r12, r15
	jne .L8c63d
	jmp .L8c7ca
.L8c630:
	add r12, -48
	cmp r12, r15
	je .L8c7c7
.L8c63d:
	test byte ptr [r12 - 32], 1
	je .L8c630
	mov rdi, qword ptr [r12 - 16]
	.byte 0x67,0xe8,0x30,0x58,0xf7,0xff
	jmp .L8c630
.L8c652:
	mov rdi, qword ptr [rbp - 256]
	.byte 0x67,0xe8,0x21,0x58,0xf7,0xff
	test byte ptr [rbp - 96], 1
	je .L8c5b5
.L8c669:
	mov rdi, qword ptr [rbp - 80]
	.byte 0x67,0xe8,0x0d,0x58,0xf7,0xff
	test byte ptr [rbp - 192], 1
	je .L8c5c2
.L8c680:
	mov rdi, qword ptr [rbp - 176]
	.byte 0x67,0xe8,0xf3,0x57,0xf7,0xff
	test byte ptr [rbp - 160], 1
	je .L8c9b1
.L8c69a:
	mov rdi, qword ptr [rbp - 144]
	jmp .L8c9ab
.L8c6a6:
	mov r14d, eax
	shr r14d
.L8c6ac:
	lea r13, [r14 + 48]
	cmp r13, -8
	jae .L8d6d8
	cmp r13, 22
	ja .L8c6ee
	vpxor xmm0, xmm0, xmm0
	add r13b, r13b
	mov qword ptr [rbp - 256], 0
	lea r12, [rbp - 271]
	vmovdqa xmmword ptr [rbp - 272], xmm0
	mov byte ptr [rbp - 272], r13b
	lea r13, [rbp - 72]
	jmp .L8c743
.L8c6ee:
	mov rcx, r13
	mov dword ptr [rbp - 320], eax
	mov eax, 26
	or rcx, 7
	lea r15, [rcx + 1]
	cmp rcx, 23
	cmove r15, rax
	mov rdi, r15
	vzeroupper
	.byte 0x67,0xe8,0xf8,0x58,0x01,0x00
	or r15, 1
	mov r12, rax
	mov qword ptr [rbp - 272], r15
	mov qword ptr [rbp - 256], rax
	mov eax, dword ptr [rbp - 320]
	mov qword ptr [rbp - 264], r13
	lea r13, [rbp - 72]
	test r14, r14
	je .L8c760
.L8c743:
	test al, 1
	je .L8c74d
	mov rsi, qword ptr [rbx + 32]
	jmp .L8c751
.L8c74d:
	lea rsi, [rbx + 17]
.L8c751:
	mov rdi, r12
	mov rdx, r14
	vzeroupper
	call qword ptr [rip + memmove_ptr]
.L8c760:
	movzx eax, byte ptr [rbp - 640]
	vmovdqu ymm0, ymmword ptr [rip + data_d57f1]
	vmovdqu ymm1, ymmword ptr [rip + block_d57e1]
	mov rsi, qword ptr [rbp - 624]
	mov edx, eax
	shr edx
	test al, 1
	lea rax, [rbp - 639]
	cmovne rdx, qword ptr [rbp - 632]
	cmove rsi, rax
	vmovdqu ymmword ptr [r12 + r14 + 16], ymm0
	vmovdqu ymmword ptr [r12 + r14], ymm1
	mov byte ptr [r12 + r14 + 48], 0
	lea rdi, [rbp - 272]
	vzeroupper
	.byte 0x67,0xe8,0x16,0xf6,0xf9,0xff
	mov rcx, qword ptr [rax + 16]
	mov r14, qword ptr [rbp - 48]
	jmp .L8c97e
.L8c7c7:
	mov rdi, qword ptr [r14]
.L8c7ca:
	mov qword ptr [rbx + 264], r15
	.byte 0x67,0xe8,0xa9,0x56,0xf7,0xff
	vpxor xmm0, xmm0, xmm0
	mov qword ptr [r14 + 16], 0
	vmovdqu xmmword ptr [r14], xmm0
.L8c7e8:
	mov rax, qword ptr [rbp - 272]
	mov r14, qword ptr [rbp - 48]
	mov qword ptr [rbx + 256], rax
	vmovdqu xmm0, xmmword ptr [rbp - 264]
	vmovdqu xmmword ptr [rbx + 264], xmm0
	mov rcx, qword ptr [rbx + 208]
	mov rdx, qword ptr [rbx + 216]
	cmp rcx, rdx
	jne .L8c849
.L8c81d:
	vmovq rcx, xmm0
	cmp rax, rcx
	je .L8c855
	movzx eax, byte ptr [rbx + 16]
	test al, 1
	je .L8c86b
	mov r15, qword ptr [rbx + 24]
	jmp .L8c871
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L8c840:
	add rcx, 88
	cmp rcx, rdx
	je .L8c81d
.L8c849:
	cmp dword ptr [rcx + 40], 3
	jne .L8c840
	cmp dword ptr [rcx + 72], 0
	js .L8c840
.L8c855:
	vpxor xmm0, xmm0, xmm0
	mov qword ptr [rbp - 112], 0
	vmovdqa xmmword ptr [rbp - 128], xmm0
	jmp .L8c9b1
.L8c86b:
	mov r15d, eax
	shr r15d
.L8c871:
	lea r13, [r15 + 24]
	cmp r13, -8
	jae .L8d6e9
	cmp r13, 22
	ja .L8c8b3
	vpxor xmm0, xmm0, xmm0
	add r13b, r13b
	mov qword ptr [rbp - 256], 0
	lea r12, [rbp - 271]
	vmovdqa xmmword ptr [rbp - 272], xmm0
	mov byte ptr [rbp - 272], r13b
	lea r13, [rbp - 72]
	jmp .L8c909
.L8c8b3:
	mov rcx, r13
	mov dword ptr [rbp - 320], eax
	mov eax, 26
	or rcx, 7
	lea r14, [rcx + 1]
	cmp rcx, 23
	cmove r14, rax
	mov rdi, r14
	.byte 0x67,0xe8,0x36,0x57,0x01,0x00
	or r14, 1
	mov r12, rax
	mov qword ptr [rbp - 272], r14
	mov qword ptr [rbp - 256], rax
	mov r14, qword ptr [rbp - 48]
	mov eax, dword ptr [rbp - 320]
	mov qword ptr [rbp - 264], r13
	lea r13, [rbp - 72]
	test r15, r15
	je .L8c923
.L8c909:
	test al, 1
	je .L8c913
	mov rsi, qword ptr [rbx + 32]
	jmp .L8c917
.L8c913:
	lea rsi, [rbx + 17]
.L8c917:
	mov rdi, r12
	mov rdx, r15
	call qword ptr [rip + memmove_ptr]
.L8c923:
	movabs rax, 2318917767537127277
	vmovdqu xmm0, xmmword ptr [rip + block_d5d01]
	mov rsi, qword ptr [rbp - 624]
	mov qword ptr [r12 + r15 + 16], rax
	movzx eax, byte ptr [rbp - 640]
	mov edx, eax
	shr edx
	test al, 1
	lea rax, [rbp - 639]
	cmovne rdx, qword ptr [rbp - 632]
	cmove rsi, rax
	vmovdqu xmmword ptr [r12 + r15], xmm0
	mov byte ptr [r12 + r15 + 24], 0
	lea rdi, [rbp - 272]
	.byte 0x67,0xe8,0x56,0xf4,0xf9,0xff
	mov rcx, qword ptr [rax + 16]
.L8c97e:
	mov qword ptr [rbp - 112], rcx
	vmovdqu xmm0, xmmword ptr [rax]
	vmovdqa xmmword ptr [rbp - 128], xmm0
	vpxor xmm0, xmm0, xmm0
	mov qword ptr [rax + 16], 0
	vmovdqu xmmword ptr [rax], xmm0
	test byte ptr [rbp - 272], 1
	je .L8c9b1
	mov rdi, qword ptr [rbp - 256]
.L8c9ab:
	.byte 0x67,0xe8,0xcf,0x54,0xf7,0xff
.L8c9b1:
	test byte ptr [rbp - 640], 1
	je .L8c9c7
	mov rdi, qword ptr [rbp - 624]
	.byte 0x67,0xe8,0xb9,0x54,0xf7,0xff
.L8c9c7:
	mov rcx, qword ptr [rbx + 256]
	mov rax, qword ptr [rbx + 264]
	cmp rcx, rax
	je .L8ca2b
	vmovsd xmm0, qword ptr [rbp - 408]
	vmovapd xmm3, xmmword ptr [rip + block_cfbe0]
	vmovapd xmm4, xmmword ptr [rip + block_cfb40]
	mov rdx, rcx
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L8ca00:
	vmovsd xmm1, qword ptr [rdx + 40]
	add rdx, 48
	vunpcklps xmm1, xmm1, xmm3
	vsubpd xmm1, xmm1, xmm4
	vshufpd xmm2, xmm1, xmm1, 1
	vaddsd xmm1, xmm2, xmm1
	vaddsd xmm0, xmm0, xmm1
	cmp rdx, rax
	jne .L8ca00
	vmovsd qword ptr [rbp - 408], xmm0
.L8ca2b:
	movzx edx, byte ptr [rbp - 128]
	mov esi, edx
	and sil, 1
	je .L8cad0
	mov rdx, qword ptr [rbp - 120]
	test rdx, rdx
	je .L8cadb
.L8ca48:
	lea rdx, [rbp - 127]
	test sil, sil
	je .L8ca55
	mov rdx, qword ptr [rbp - 112]
.L8ca55:
	mov rdi, r14
	lea rsi, [rip + aModelsS]
	xor eax, eax
	call _ZN12_GLOBAL__N_13sayERKNSt3__112basic_stringIcNS0_11char_traitsIcEENS0_9allocat
	lea rdi, [rbp - 384]
	lea rsi, [rbp - 128]
	.byte 0x67,0xe8,0x19,0x03,0xfa,0xff
	mov r14, qword ptr [rbx + 112]
	mov r15, qword ptr [rbx + 120]
	jmp .L8ca94
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L8ca90:
	add r14, 64
.L8ca94:
	cmp r14, r15
	je .L8c1d0
	lea rdi, [rip + long_7c7430]
	mov rsi, r14
	call _ZNKSt3__16__treeINS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEENS_4
	test rax, rax
	jne .L8ca90
	lea rdi, [rbp - 640]
	lea rsi, [rip + long_7c7418]
	mov rdx, r14
	mov rcx, r14
	call _ZNSt3__16__treeINS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEENS_4l_8f440
	jmp .L8ca90
	.byte 0x0f,0x1f,0x40,0x00
.L8cad0:
	shr edx
	test rdx, rdx
	jne .L8ca48
.L8cadb:
	sub rax, rcx
	shr rax, 4
	imul eax, eax, 2863311531
	add dword ptr [rbp - 420], eax
	mov rbx, qword ptr [rbx + 8]
	test sil, sil
	jne .L8c1fa
	jmp .L8c204
.L8cb00:
	mov rax, r13
	mov r13, qword ptr [rbp - 64]
	cmp r13, rax
	je .L8cb80
	lea rbx, [rip + long_7c7430]
	lea r15, [rbp - 640]
	jmp .L8cb2d
	.byte 0x0f,0x1f,0x40,0x00
.L8cb20:
	mov r13, qword ptr [r13 + 8]
	lea rax, [rbp - 72]
	cmp r13, rax
	je .L8cb80
.L8cb2d:
	lea rdx, [r13 + 280]
	lea rdi, [r13 + 16]
	lea rsi, [r13 + 184]
	call _ZN12_GLOBAL__N_16acceptERKN7convert6SourceERKNSt3__112basic_stringIcNS4_11char_
	mov r12, qword ptr [r13 + 112]
	mov r14, qword ptr [r13 + 120]
	jmp .L8cb54
	.byte 0x66,0x90
.L8cb50:
	add r12, 64
.L8cb54:
	cmp r12, r14
	je .L8cb20
	mov rdi, rbx
	mov rsi, r12
	call _ZNKSt3__16__treeINS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEENS_4
	test rax, rax
	jne .L8cb50
	mov rdi, r15
	lea rsi, [rip + long_7c7418]
	mov rdx, r12
	mov rcx, r12
	call _ZNSt3__16__treeINS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEENS_4l_8f440
	jmp .L8cb50
.L8cb80:
	mov rax, qword ptr [rbp - 56]
	xor ebx, ebx
	lea r13, [rbp - 72]
	test rax, rax
	setne bl
	setne byte ptr [rip + byte_7c73fa]
	or ebx, 2
	test rax, rax
	jne .L8d5c2
	jmp .L8d601
.L8cba8:
	mov ebx, 2
	jmp .L8d601
.L8cbb2:
	mov rbx, qword ptr [rip + data_7c73c0]
	lea rsi, [rip + aCouldNotWriteT_1]
	lea rdx, [rip + data_7c73d0]
	lea rdi, [rbp - 640]
	.byte 0x67,0xe8,0xbc,0x2f,0xfa,0xff
	test byte ptr [rbp - 640], 1
	je .L8cd40
	mov rdi, qword ptr [rbp - 624]
	jmp .L8cd47
.L8cbed:
	lea rdi, [rip + data_7c73d0]
	.byte 0x67,0xe8,0xe6,0xa8,0x00,0x00
	vmovsd xmm0, qword ptr [rbp - 408]
	cmp qword ptr [rbp - 56], 0
	je .L8cdb9
	vsubsd xmm1, xmm0, qword ptr [rip + long_cfa70]
	vcvttsd2si rdx, xmm0
	mov rsi, rdx
	sar rsi, 63
	vcvttsd2si rcx, xmm1
	and rcx, rsi
	or rcx, rdx
	add rcx, 1073741824
	cmp rax, rcx
	jae .L8cdb9
	vmovdqa xmm1, xmmword ptr [rip + block_cfbe0]
	vmovapd xmm2, xmmword ptr [rip + block_cfb40]
	vmovq xmm0, rcx
	vmovq xmm4, rax
	vmovsd xmm5, qword ptr [rip + long_cf9f0]
	lea rbx, [rbp - 640]
	lea rdx, [rip + aNotEnoughSpace]
	mov esi, 200
	mov al, 2
	mov rdi, rbx
	vpunpckldq xmm0, xmm0, xmm1
	vpunpckldq xmm1, xmm4, xmm1
	vsubpd xmm0, xmm0, xmm2
	vsubpd xmm1, xmm1, xmm2
	vshufpd xmm3, xmm0, xmm0, 1
	vshufpd xmm2, xmm1, xmm1, 1
	vaddsd xmm0, xmm3, xmm0
	vaddsd xmm1, xmm2, xmm1
	vdivsd xmm0, xmm0, xmm5
	vdivsd xmm1, xmm1, xmm5
	call qword ptr [rip + snprintf_ptr]
	lea rdi, [rbp - 384]
	mov rsi, rbx
	.byte 0x67,0xe8,0x0a,0xff,0xf9,0xff
	mov r13, qword ptr [rbp - 64]
	lea rax, [rbp - 72]
	cmp r13, rax
	je .L8cd69
	lea rbx, [rip + long_7c7430]
	lea r15, [rbp - 272]
	jmp .L8cced
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L8cce0:
	mov r13, qword ptr [r13 + 8]
	lea rax, [rbp - 72]
	cmp r13, rax
	je .L8cd69
.L8cced:
	lea rdx, [r13 + 280]
	lea rdi, [r13 + 16]
	lea rsi, [r13 + 184]
	call _ZN12_GLOBAL__N_16acceptERKN7convert6SourceERKNSt3__112basic_stringIcNS4_11char_
	mov r12, qword ptr [r13 + 112]
	mov r14, qword ptr [r13 + 120]
	jmp .L8cd14
	.byte 0x66,0x90
.L8cd10:
	add r12, 64
.L8cd14:
	cmp r12, r14
	je .L8cce0
	mov rdi, rbx
	mov rsi, r12
	call _ZNKSt3__16__treeINS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEENS_4
	test rax, rax
	jne .L8cd10
	mov rdi, r15
	lea rsi, [rip + long_7c7418]
	mov rdx, r12
	mov rcx, r12
	call _ZNSt3__16__treeINS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEENS_4l_8f440
	jmp .L8cd10
.L8cd40:
	lea rdi, [rbp - 639]
.L8cd47:
	call rbx
	test byte ptr [rbp - 640], 1
	je .L8cd5f
	mov rdi, qword ptr [rbp - 624]
	.byte 0x67,0xe8,0x21,0x51,0xf7,0xff
.L8cd5f:
	mov ebx, 4
	jmp .L8d5b9
.L8cd69:
	cmp qword ptr [rbp - 56], 0
	lea r13, [rbp - 72]
	je .L8cdb1
	mov rax, qword ptr [rbp - 72]
	mov rdi, qword ptr [rbp - 64]
	mov rax, qword ptr [rax + 8]
	mov rcx, qword ptr [rdi]
	mov qword ptr [rcx + 8], rax
	mov qword ptr [rax], rcx
	mov qword ptr [rbp - 56], 0
	cmp rdi, r13
	je .L8cdb1
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L8cda0:
	mov rbx, qword ptr [rdi + 8]
	call _ZNSt3__110__list_impIN12_GLOBAL__N_14TaskENS_9allocatorIS2_EEE13__delete_nodeB8
	mov rdi, rbx
	cmp rbx, r13
	jne .L8cda0
.L8cdb1:
	vmovsd xmm0, qword ptr [rbp - 408]
.L8cdb9:
	cmp byte ptr [rip + byte_7c73fa], 0
	setne al
	vucomisd xmm0, qword ptr [rip + long_cfa10]
	seta cl
	or cl, al
	cmp cl, 1
	jne .L8cdf2
	cmp byte ptr [rbp - 400], 0
	jne .L8cdf2
	mov byte ptr [rbp - 400], 1
	lea rdi, [rip + aPreparingModsD]
	call qword ptr [rip + data_7c73c0]
.L8cdf2:
	mov rbx, qword ptr [rbp - 64]
	cmp rbx, r13
	je .L8d50f
	lea r13, [rip + long_7c7430]
	jmp .L8ce21
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L8ce10:
	mov rbx, qword ptr [rbx + 8]
	lea rax, [rbp - 72]
	cmp rbx, rax
	je .L8d50f
.L8ce21:
	lea r15, [rbx + 16]
	vxorpd xmm0, xmm0, xmm0
	lea rax, [rbp - 432]
	lea r12, [rbx + 184]
	mov qword ptr [rbp - 712], r15
	mov qword ptr [rbp - 704], rax
	vmovupd ymmword ptr [rbp - 624], ymm0
	vmovupd ymmword ptr [rbp - 640], ymm0
	lea rax, [rbp - 576]
	vxorpd xmm0, xmm0, xmm0
	mov dword ptr [rbp - 592], 4
	mov qword ptr [rbp - 584], 268435456
	vmovupd xmmword ptr [rax], xmm0
	mov qword ptr [rax + 16], 0
	lea rdi, [rbp - 640]
	mov rsi, r12
	vzeroupper
	.byte 0x67,0xe8,0xfc,0xfe,0xf9,0xff
	lea rdi, [rbp - 616]
	lea rsi, [rip + _ZN12_GLOBAL__N_15kHomeE]
	.byte 0x67,0xe8,0x18,0xfd,0xf9,0xff
	lea rax, [rip + _ZN12_GLOBAL__N_14toldEPvRKN7convert4ItemERKNSt3__112basic_stringIcNS5_11char_tr]
	lea rcx, [rbp - 712]
	mov dword ptr [rbp - 592], 4
	mov qword ptr [rbp - 568], rax
	mov qword ptr [rbp - 560], rcx
	movzx eax, byte ptr [rbx + 160]
	test al, 1
	je .L8cef0
	mov rax, qword ptr [rbx + 168]
	test rax, rax
	je .L8cef7
.L8cee5:
	mov rdi, r12
	.byte 0x67,0xe8,0x22,0x7e,0x00,0x00
	jmp .L8cf00
.L8cef0:
	shr eax
	test rax, rax
	jne .L8cee5
.L8cef7:
	mov rdi, r12
	.byte 0x67,0xe8,0x60,0x96,0x00,0x00
.L8cf00:
	test al, al
	je .L8d140
	movzx eax, byte ptr [rbx + 160]
	test al, 1
	je .L8d160
	mov rax, qword ptr [rbx + 168]
	test rax, rax
	je .L8d16b
.L8cf27:
	movabs rax, 4648488871632306176
	lea rsi, [rbx + 256]
	mov qword ptr [rbp - 576], rax
	lea rdi, [rbp - 272]
	lea rdx, [rbp - 640]
	.byte 0x67,0xe8,0x5d,0x32,0xf7,0xff
	vmovsd xmm1, qword ptr [rbp - 256]
	vmovsd xmm0, qword ptr [rbp - 248]
	mov rdx, qword ptr [rbp - 272]
	sub rdx, qword ptr [rbp - 264]
	mov r8d, dword ptr [rbx + 356]
	lea rcx, [rip + aS_14]
	lea rax, [rip + data_d2228]
	vdivsd xmm1, xmm1, qword ptr [rip + long_cfb00]
	cmp rdx, 1
	cmove rcx, rax
	mov rdi, r15
	lea rsi, [rip + aModelsZuFileSO]
	mov al, 2
	call _ZN12_GLOBAL__N_13sayERKNSt3__112basic_stringIcNS0_11char_traitsIcEENS0_9allocat
	lea rsi, [rbx + 280]
	mov rdi, r12
	.byte 0x67,0xe8,0x69,0x91,0x00,0x00
	test al, al
	je .L8d192
	mov esi, dword ptr [rbx + 352]
	test esi, esi
	je .L8d2de
	lea rdi, [rbp - 696]
	.byte 0x67,0xe8,0x86,0x4f,0xfa,0xff
	lea rdi, [rbp - 696]
	lea rsi, [rip + aModelsOf]
	.byte 0x67,0xe8,0xc2,0xff,0xf9,0xff
	mov rcx, qword ptr [rax + 16]
	lea rsi, [rbx + 17]
	mov qword ptr [rbp - 112], rcx
	vmovupd xmm0, xmmword ptr [rax]
	vmovapd xmmword ptr [rbp - 128], xmm0
	vxorpd xmm0, xmm0, xmm0
	mov qword ptr [rax + 16], 0
	vmovupd xmmword ptr [rax], xmm0
	movzx eax, byte ptr [rbx + 16]
	mov edx, eax
	shr edx
	test al, 1
	cmovne rdx, qword ptr [rbx + 24]
	cmovne rsi, qword ptr [rbx + 32]
	lea rdi, [rbp - 128]
	.byte 0x67,0xe8,0x9f,0xed,0xf9,0xff
	mov rcx, qword ptr [rax + 16]
	mov qword ptr [rbp - 144], rcx
	vmovupd xmm0, xmmword ptr [rax]
	vmovapd xmmword ptr [rbp - 160], xmm0
	vxorpd xmm0, xmm0, xmm0
	mov qword ptr [rax + 16], 0
	vmovupd xmmword ptr [rax], xmm0
	lea r14, [rip + _ZNSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEE6appendEPKc]
	lea rdi, [rbp - 160]
	lea rsi, [rip + aCouldNotBePrep]
	call r14
	mov rcx, qword ptr [rax + 16]
	mov qword ptr [rbp - 176], rcx
	vmovupd xmm0, xmmword ptr [rax]
	vmovapd xmmword ptr [rbp - 192], xmm0
	vxorpd xmm0, xmm0, xmm0
	mov qword ptr [rax + 16], 0
	vmovupd xmmword ptr [rax], xmm0
	mov rsi, qword ptr [rbx + 360]
	lea rdi, [rbp - 192]
	call r14
	mov rcx, qword ptr [rax + 16]
	mov qword ptr [rbp - 80], rcx
	vmovupd xmm0, xmmword ptr [rax]
	vmovapd xmmword ptr [rbp - 96], xmm0
	vxorpd xmm0, xmm0, xmm0
	mov qword ptr [rax + 16], 0
	vmovupd xmmword ptr [rax], xmm0
	lea rdi, [rbp - 96]
	lea rsi, [rip + aStartGoodloade]
	call r14
	mov rcx, qword ptr [rax + 16]
	mov qword ptr [rbp - 288], rcx
	vmovupd xmm0, xmmword ptr [rax]
	vmovapd xmmword ptr [rbp - 304], xmm0
	vxorpd xmm0, xmm0, xmm0
	mov qword ptr [rax + 16], 0
	vmovupd xmmword ptr [rax], xmm0
	test byte ptr [rbp - 96], 1
	jne .L8d339
	test byte ptr [rbp - 192], 1
	jne .L8d350
.L8d115:
	test byte ptr [rbp - 160], 1
	jne .L8d36a
.L8d122:
	test byte ptr [rbp - 128], 1
	jne .L8d381
.L8d12c:
	test byte ptr [rbp - 696], 1
	jne .L8d394
	jmp .L8d3c0
	.byte 0x66,0x90
.L8d140:
	lea rdi, [rbp - 304]
	lea rsi, [rip + aCouldNotWriteT_1]
	mov rdx, r12
	.byte 0x67,0xe8,0x39,0x2a,0xfa,0xff
	jmp .L8d3c0
	.byte 0x0f,0x1f,0x40,0x00
.L8d160:
	shr eax
	test rax, rax
	jne .L8cf27
.L8d16b:
	lea rsi, [rbx + 256]
	lea rdi, [rbp - 272]
	lea rdx, [rbp - 640]
	.byte 0x67,0xe8,0x2a,0x30,0xf7,0xff
	test byte ptr [rbx + 16], 1
	je .L8d1ae
	mov rdx, qword ptr [rbx + 32]
	jmp .L8d1b2
.L8d192:
	lea rdi, [rbp - 304]
	lea rsi, [rip + aCouldNotWriteT_1]
	mov rdx, r12
	.byte 0x67,0xe8,0xe7,0x29,0xfa,0xff
	jmp .L8d3c0
.L8d1ae:
	lea rdx, [rbx + 17]
.L8d1b2:
	vmovsd xmm1, qword ptr [rbp - 256]
	vmovsd xmm0, qword ptr [rbp - 248]
	mov rcx, qword ptr [rbp - 272]
	mov r8, qword ptr [rbp - 264]
	vdivsd xmm1, xmm1, qword ptr [rip + long_cf9f0]
	mov rdi, r15
	lea rsi, [rip + aModelsSZuModel]
	mov al, 2
	call _ZN12_GLOBAL__N_13sayERKNSt3__112basic_stringIcNS0_11char_traitsIcEENS0_9allocat
	mov esi, dword ptr [rbx + 352]
	test esi, esi
	je .L8d2c6
	lea r14, [rbp - 160]
	mov rdi, r14
	.byte 0x67,0xe8,0x59,0x4d,0xfa,0xff
	mov rdi, r14
	lea r14, [rip + _ZNSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEE6appendEPKc]
	lea rsi, [rip + aModelsCouldNot]
	call r14
	mov rcx, qword ptr [rax + 16]
	mov qword ptr [rbp - 176], rcx
	vmovupd xmm0, xmmword ptr [rax]
	vmovapd xmmword ptr [rbp - 192], xmm0
	vxorpd xmm0, xmm0, xmm0
	mov qword ptr [rax + 16], 0
	vmovupd xmmword ptr [rax], xmm0
	mov rsi, qword ptr [rbx + 360]
	lea rdi, [rbp - 192]
	call r14
	mov rcx, qword ptr [rax + 16]
	mov qword ptr [rbp - 80], rcx
	vmovupd xmm0, xmmword ptr [rax]
	vmovapd xmmword ptr [rbp - 96], xmm0
	vxorpd xmm0, xmm0, xmm0
	mov qword ptr [rax + 16], 0
	vmovupd xmmword ptr [rax], xmm0
	lea rdi, [rbp - 96]
	lea rsi, [rip + aStartGoodloade]
	call r14
	mov rcx, qword ptr [rax + 16]
	mov qword ptr [rbp - 288], rcx
	vmovupd xmm0, xmmword ptr [rax]
	vmovapd xmmword ptr [rbp - 304], xmm0
	vxorpd xmm0, xmm0, xmm0
	mov qword ptr [rax + 16], 0
	vmovupd xmmword ptr [rax], xmm0
	test byte ptr [rbp - 96], 1
	jne .L8d2fa
	test byte ptr [rbp - 192], 1
	jne .L8d30d
.L8d2b8:
	test byte ptr [rbp - 160], 1
	jne .L8d327
	jmp .L8d3c0
.L8d2c6:
	lea rsi, [rbx + 280]
	mov rdi, r12
	.byte 0x67,0xe8,0x4a,0x8e,0x00,0x00
	test al, al
	je .L8d3a3
.L8d2de:
	vxorpd xmm0, xmm0, xmm0
	mov qword ptr [rbp - 288], 0
	vmovapd xmmword ptr [rbp - 304], xmm0
	jmp .L8d3c0
.L8d2fa:
	mov rdi, qword ptr [rbp - 80]
	.byte 0x67,0xe8,0x7c,0x4b,0xf7,0xff
	test byte ptr [rbp - 192], 1
	je .L8d2b8
.L8d30d:
	mov rdi, qword ptr [rbp - 176]
	.byte 0x67,0xe8,0x66,0x4b,0xf7,0xff
	test byte ptr [rbp - 160], 1
	je .L8d3c0
.L8d327:
	mov rdi, qword ptr [rbp - 144]
	.byte 0x67,0xe8,0x4c,0x4b,0xf7,0xff
	jmp .L8d3c0
.L8d339:
	mov rdi, qword ptr [rbp - 80]
	.byte 0x67,0xe8,0x3d,0x4b,0xf7,0xff
	test byte ptr [rbp - 192], 1
	je .L8d115
.L8d350:
	mov rdi, qword ptr [rbp - 176]
	.byte 0x67,0xe8,0x23,0x4b,0xf7,0xff
	test byte ptr [rbp - 160], 1
	je .L8d122
.L8d36a:
	mov rdi, qword ptr [rbp - 144]
	.byte 0x67,0xe8,0x09,0x4b,0xf7,0xff
	test byte ptr [rbp - 128], 1
	je .L8d12c
.L8d381:
	mov rdi, qword ptr [rbp - 112]
	.byte 0x67,0xe8,0xf5,0x4a,0xf7,0xff
	test byte ptr [rbp - 696], 1
	je .L8d3c0
.L8d394:
	mov rdi, qword ptr [rbp - 680]
	.byte 0x67,0xe8,0xdf,0x4a,0xf7,0xff
	jmp .L8d3c0
.L8d3a3:
	lea rdi, [rbp - 304]
	lea rsi, [rip + aCouldNotWriteT_1]
	mov rdx, r12
	.byte 0x67,0xe8,0xd6,0x27,0xfa,0xff
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L8d3c0:
	test byte ptr [rbp - 616], 1
	je .L8d3d6
	mov rdi, qword ptr [rbp - 600]
	.byte 0x67,0xe8,0xaa,0x4a,0xf7,0xff
.L8d3d6:
	test byte ptr [rbp - 640], 1
	je .L8d3ec
	mov rdi, qword ptr [rbp - 624]
	.byte 0x67,0xe8,0x94,0x4a,0xf7,0xff
.L8d3ec:
	movzx eax, byte ptr [rbp - 304]
	mov rdx, qword ptr [rbp - 296]
	mov ecx, eax
	mov rsi, rdx
	shr ecx
	and al, 1
	cmove rsi, rcx
	test rsi, rsi
	je .L8d437
	movzx esi, byte ptr [rbx + 160]
	test sil, 1
	je .L8d430
	mov rsi, qword ptr [rbx + 168]
	test rsi, rsi
	jne .L8d437
	jmp .L8d45d
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L8d430:
	shr esi
	test rsi, rsi
	je .L8d45d
.L8d437:
	lea rdx, [rbx + 280]
	mov rdi, r15
	mov rsi, r12
	call _ZN12_GLOBAL__N_16acceptERKN7convert6SourceERKNSt3__112basic_stringIcNS4_11char_
	movzx ecx, byte ptr [rbp - 304]
	mov rdx, qword ptr [rbp - 296]
	mov eax, ecx
	shr ecx
	and al, 1
.L8d45d:
	test al, al
	cmovne rcx, rdx
	test rcx, rcx
	je .L8d4f0
	lea rdx, [rbp - 303]
	test al, al
	je .L8d47e
	mov rdx, qword ptr [rbp - 288]
.L8d47e:
	mov rdi, r15
	lea rsi, [rip + aModelsS]
	xor eax, eax
	call _ZN12_GLOBAL__N_13sayERKNSt3__112basic_stringIcNS0_11char_traitsIcEENS0_9allocat
	lea rdi, [rbp - 384]
	lea rsi, [rbp - 304]
	.byte 0x67,0xe8,0xed,0xf8,0xf9,0xff
	mov r15, qword ptr [rbx + 112]
	mov r12, qword ptr [rbx + 120]
	jmp .L8d4b4
	nop dword ptr [rax]
.L8d4b0:
	add r15, 64
.L8d4b4:
	cmp r15, r12
	je .L8d4f0
	mov rdi, r13
	mov rsi, r15
	call _ZNKSt3__16__treeINS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEENS_4
	test rax, rax
	jne .L8d4b0
	lea rdi, [rbp - 640]
	lea rsi, [rip + long_7c7418]
	mov rdx, r15
	mov rcx, r15
	call _ZNSt3__16__treeINS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEENS_4l_8f440
	jmp .L8d4b0
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L8d4f0:
	test byte ptr [rbp - 304], 1
	je .L8ce10
	mov rdi, qword ptr [rbp - 288]
	.byte 0x67,0xe8,0x76,0x49,0xf7,0xff
	jmp .L8ce10
.L8d50f:
	cmp byte ptr [rbp - 400], 0
	movzx eax, byte ptr [rbp - 384]
	je .L8d538
	mov rcx, qword ptr [rbp - 376]
	mov edx, eax
	shr eax
	lea r13, [rbp - 72]
	and dl, 1
	mov rbx, rax
	mov eax, edx
	jmp .L8d558
.L8d538:
	mov rcx, qword ptr [rbp - 376]
	mov edx, eax
	lea r13, [rbp - 72]
	shr dl
	and al, 1
	movzx ebx, dl
	mov rdx, rcx
	cmove rdx, rbx
	test rdx, rdx
	je .L8d58e
.L8d558:
	test al, al
	lea rax, [rbp - 383]
	lea rdi, [rip + aModsReadyYouCa]
	cmovne rax, qword ptr [rbp - 368]
	cmovne rbx, rcx
	test rbx, rbx
	cmovne rdi, rax
	call qword ptr [rip + data_7c73c0]
	movzx ebx, byte ptr [rbp - 384]
	mov eax, ebx
	shr ebx
	and al, 1
.L8d58e:
	mov byte ptr [rip + byte_7c73fa], 0
	test al, al
	je .L8d5ad
	mov rdi, qword ptr [rbp - 368]
	mov rbx, qword ptr [rbp - 376]
	.byte 0x67,0xe8,0xd3,0x48,0xf7,0xff
.L8d5ad:
	xor eax, eax
	test rbx, rbx
	setne al
	lea ebx, [rax + rax + 2]
.L8d5b9:
	mov rax, qword ptr [rbp - 56]
	test rax, rax
	je .L8d601
.L8d5c2:
	mov rax, qword ptr [rbp - 72]
	mov rdi, qword ptr [rbp - 64]
	mov rax, qword ptr [rax + 8]
	mov rcx, qword ptr [rdi]
	mov qword ptr [rcx + 8], rax
	mov qword ptr [rax], rcx
	mov qword ptr [rbp - 56], 0
	cmp rdi, r13
	je .L8d601
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L8d5f0:
	mov r14, qword ptr [rdi + 8]
	call _ZNSt3__110__list_impIN12_GLOBAL__N_14TaskENS_9allocatorIS2_EEE13__delete_nodeB8
	mov rdi, r14
	cmp r14, r13
	jne .L8d5f0
.L8d601:
	mov rdi, qword ptr [rbp - 352]
	test rdi, rdi
	je .L8d61a
	mov qword ptr [rbp - 344], rdi
	.byte 0x67,0xe8,0x66,0x48,0xf7,0xff
.L8d61a:
	mov rax, qword ptr [rbp - 392]
	cmp ebx, 3
	setne byte ptr [rip + byte_7c73f9]
	mov qword ptr [rip + data_7c73f0], rax
.L8d632:
	mov r14, qword ptr [rbp - 672]
.L8d639:
	test r14, r14
	je .L8d69b
	mov r15, qword ptr [rbp - 664]
	mov rdi, r14
	cmp r15, r14
	je .L8d68e
	lea r12, [rip + _ZdlPv]
	jmp .L8d669
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L8d660:
	add r15, -64
	cmp r15, r14
	je .L8d687
.L8d669:
	test byte ptr [r15 - 40], 1
	je .L8d677
	mov rdi, qword ptr [r15 - 24]
	call r12
.L8d677:
	test byte ptr [r15 - 64], 1
	je .L8d660
	mov rdi, qword ptr [r15 - 48]
	call r12
	jmp .L8d660
.L8d687:
	mov rdi, qword ptr [rbp - 672]
.L8d68e:
	mov qword ptr [rbp - 664], r14
	.byte 0x67,0xe8,0xe5,0x47,0xf7,0xff
.L8d69b:
	mov eax, ebx
	add rsp, 680
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L8d6af:
	lea rdi, [rbp - 352]
	vzeroupper
	call _ZNKSt3__16vectorImNS_9allocatorImEEE20__throw_length_errorB8ne180100Ev
	jmp .L8d6f5
.L8d6c0:
	vzeroupper
	call _ZSt28__throw_bad_array_new_lengthB8ne180100v
	jmp .L8d6f5
.L8d6ca:
	lea rdi, [rbp - 640]
	call _ZNKSt3__16vectorINS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEENS4_
	jmp .L8d6f5
.L8d6d8:
	lea rdi, [rbp - 272]
	vzeroupper
	call _ZNKSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEE20__throw_length
	jmp .L8d6f5
.L8d6e9:
	lea rdi, [rbp - 272]
	call _ZNKSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEE20__throw_length
.L8d6f5:
	ud2
	jmp .L8dac2
	jmp .L8d992
	jmp .L8dac2
	test byte ptr [rbp - 640], 1
	mov rbx, rdx
	mov r15, rax
	je .L8db7d
	mov rdi, qword ptr [rbp - 624]
	.byte 0x67,0xe8,0x5a,0x47,0xf7,0xff
	jmp .L8db7d
	jmp .L8db0e
	jmp .L8d992
	jmp .L8d8c2
	jmp .L8dac2
	mov rbx, rdx
	mov r15, rax
	test byte ptr [rbp - 696], 1
	jne .L8d7fe
	jmp .L8da7f
	test byte ptr [rbp - 96], 1
	mov rbx, rdx
	mov r15, rax
	jne .L8d789
	test byte ptr [rbp - 192], 1
	jne .L8d7ad
.L8d76c:
	test byte ptr [rbp - 160], 1
	jne .L8d7d4
.L8d775:
	test byte ptr [rbp - 128], 1
	jne .L8d7e7
.L8d77b:
	test byte ptr [rbp - 696], 1
	jne .L8d7fe
	jmp .L8da7f
.L8d789:
	mov rdi, qword ptr [rbp - 80]
	.byte 0x67,0xe8,0xed,0x46,0xf7,0xff
	test byte ptr [rbp - 192], 1
	je .L8d76c
	jmp .L8d7ad
	mov rbx, rdx
	mov r15, rax
	test byte ptr [rbp - 192], 1
	je .L8d76c
.L8d7ad:
	mov rdi, qword ptr [rbp - 176]
	.byte 0x67,0xe8,0xc6,0x46,0xf7,0xff
	test byte ptr [rbp - 160], 1
	je .L8d775
	jmp .L8d7d4
	mov rbx, rdx
	mov r15, rax
	test byte ptr [rbp - 160], 1
	je .L8d775
.L8d7d4:
	mov rdi, qword ptr [rbp - 144]
	.byte 0x67,0xe8,0x9f,0x46,0xf7,0xff
	test byte ptr [rbp - 128], 1
	je .L8d77b
.L8d7e7:
	mov rdi, qword ptr [rbp - 112]
	.byte 0x67,0xe8,0x8f,0x46,0xf7,0xff
	test byte ptr [rbp - 696], 1
	je .L8da7f
.L8d7fe:
	mov rdi, qword ptr [rbp - 680]
	.byte 0x67,0xe8,0x75,0x46,0xf7,0xff
	jmp .L8da7f
	mov rbx, rdx
	mov r15, rax
	test byte ptr [rbp - 128], 1
	je .L8d77b
	jmp .L8d7e7
	test byte ptr [rbp - 96], 1
	mov rbx, rdx
	mov r15, rax
	jne .L8d845
	test byte ptr [rbp - 192], 1
	jne .L8d869
.L8d837:
	test byte ptr [rbp - 160], 1
	jne .L8d897
	jmp .L8da7f
.L8d845:
	mov rdi, qword ptr [rbp - 80]
	.byte 0x67,0xe8,0x31,0x46,0xf7,0xff
	test byte ptr [rbp - 192], 1
	je .L8d837
	jmp .L8d869
	mov rbx, rdx
	mov r15, rax
	test byte ptr [rbp - 192], 1
	je .L8d837
.L8d869:
	mov rdi, qword ptr [rbp - 176]
	.byte 0x67,0xe8,0x0a,0x46,0xf7,0xff
	test byte ptr [rbp - 160], 1
	jne .L8d897
	jmp .L8da7f
	mov rbx, rdx
	mov r15, rax
	test byte ptr [rbp - 160], 1
	je .L8da7f
.L8d897:
	mov rdi, qword ptr [rbp - 144]
	.byte 0x67,0xe8,0xdc,0x45,0xf7,0xff
	jmp .L8da7f
	jmp .L8da79
	jmp .L8d992
	jmp .L8d992
	jmp .L8db0e
	jmp .L8d992
.L8d8c2:
	test byte ptr [rbp - 272], 1
	mov rbx, rdx
	mov r15, rax
	je .L8d998
	mov rdi, qword ptr [rbp - 256]
	jmp .L8d985
	jmp .L8d992
	test byte ptr [rbp - 272], 1
	mov rbx, rdx
	mov r15, rax
	jne .L8d912
	test byte ptr [rbp - 96], 1
	jne .L8d933
.L8d8fb:
	test byte ptr [rbp - 192], 1
	jne .L8d957
.L8d904:
	test byte ptr [rbp - 160], 1
	jne .L8d97e
	jmp .L8d998
.L8d912:
	mov rdi, qword ptr [rbp - 256]
	.byte 0x67,0xe8,0x61,0x45,0xf7,0xff
	test byte ptr [rbp - 96], 1
	je .L8d8fb
	jmp .L8d933
	mov rbx, rdx
	mov r15, rax
	test byte ptr [rbp - 96], 1
	je .L8d8fb
.L8d933:
	mov rdi, qword ptr [rbp - 80]
	.byte 0x67,0xe8,0x43,0x45,0xf7,0xff
	test byte ptr [rbp - 192], 1
	je .L8d904
	jmp .L8d957
	mov rbx, rdx
	mov r15, rax
	test byte ptr [rbp - 192], 1
	je .L8d904
.L8d957:
	mov rdi, qword ptr [rbp - 176]
	.byte 0x67,0xe8,0x1c,0x45,0xf7,0xff
	test byte ptr [rbp - 160], 1
	jne .L8d97e
	jmp .L8d998
	mov rbx, rdx
	mov r15, rax
	test byte ptr [rbp - 160], 1
	je .L8d998
.L8d97e:
	mov rdi, qword ptr [rbp - 144]
.L8d985:
	.byte 0x67,0xe8,0xf5,0x44,0xf7,0xff
	jmp .L8d998
	jmp .L8db0e
.L8d992:
	mov rbx, rdx
	mov r15, rax
.L8d998:
	test byte ptr [rbp - 640], 1
	je .L8dae6
	mov rdi, qword ptr [rbp - 624]
	jmp .L8dae0
	test byte ptr [rbp - 272], 1
	mov rbx, rdx
	mov r15, rax
	je .L8dae6
	mov rdi, qword ptr [rbp - 256]
	jmp .L8dae0
	mov rbx, rdx
	mov r15, rax
	mov qword ptr [rbp - 632], r14
	jmp .L8da16
	jmp .L8da79
	jmp .L8dac2
	jmp .L8dac2
	mov rbx, rdx
	mov r15, rax
	jmp .L8db9f
	lea rdi, [rbp - 640]
	mov rbx, rdx
	mov r15, rax
	call _ZNSt3__16vectorINS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEENS4_I_894d0
	jmp .L8dbab
	mov rbx, rdx
	mov r15, rax
.L8da16:
	lea rdi, [rbp - 272]
	call _ZNSt3__128__exception_guard_exceptionsINS_6vectorINS_12basic_stringIcNS_11char_
	jmp .L8dbab
	jmp .L8db06
	jmp .L8da67
	jmp .L8db06
	jmp .L8db1a
	jmp .L8db06
	jmp .L8db0e
	jmp .L8da4b
	jmp .L8dac2
	jmp .L8db06
.L8da4b:
	test byte ptr [rbp - 304], 1
	mov rbx, rdx
	mov r15, rax
	je .L8dae6
	mov rdi, qword ptr [rbp - 288]
	jmp .L8dae0
.L8da67:
	test byte ptr [rbp - 128], 1
	mov rbx, rdx
	mov r15, rax
	je .L8dae6
	mov rdi, qword ptr [rbp - 112]
	jmp .L8dae0
.L8da79:
	mov rbx, rdx
	mov r15, rax
.L8da7f:
	lea rdi, [rbp - 640]
	call convert__Job___Job
	jmp .L8dae6
	jmp .L8da8f
.L8da8f:
	mov rbx, rdx
	mov r15, rax
	jmp .L8db71
	test byte ptr [r14], 1
	mov rbx, rdx
	mov r15, rax
	je .L8dabc
	mov rdi, qword ptr [r14 + 16]
	.byte 0x67,0xe8,0xd0,0x43,0xf7,0xff
	mov qword ptr [rbp - 88], r14
	jmp .L8db20
	mov rbx, rdx
	mov r15, rax
.L8dabc:
	mov qword ptr [rbp - 88], r14
	jmp .L8db20
.L8dac2:
	mov rbx, rdx
	mov r15, rax
	jmp .L8dae6
	test byte ptr [rbp - 624], 1
	mov rbx, rdx
	mov r15, rax
	je .L8dae6
	mov rdi, qword ptr [rbp - 608]
.L8dae0:
	.byte 0x67,0xe8,0x9a,0x43,0xf7,0xff
.L8dae6:
	test byte ptr [rbp - 384], 1
	je .L8db7d
	mov rdi, qword ptr [rbp - 368]
	.byte 0x67,0xe8,0x80,0x43,0xf7,0xff
	jmp .L8db7d
	jmp .L8db1a
	jmp .L8db06
.L8db06:
	mov rbx, rdx
	mov r15, rax
	jmp .L8db4f
.L8db0e:
	mov rbx, rdx
	mov r15, rax
	jmp .L8db7d
	jmp .L8db1a
	jmp .L8db1a
.L8db1a:
	mov rbx, rdx
	mov r15, rax
.L8db20:
	lea rdi, [rbp - 96]
	call _ZNSt3__16vectorIN7convert4FileENS_9allocatorIS2_EEED2B8ne180100Ev
	mov rsi, qword ptr [rbp - 424]
	lea rdi, [rbp - 432]
	call _ZNSt3__16__treeINS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEENS_4l_7b950
	mov rsi, qword ptr [rbp - 264]
	lea rdi, [rbp - 272]
	call _ZNSt3__16__treeINS_12__value_typeINS_12basic_stringIcNS_11char_traitsIcEENS_9al_8f3b0
.L8db4f:
	lea rdi, [rbp - 640]
	call convert__Note___Note
	test byte ptr [rbp - 160], 1
	je .L8db71
	mov rdi, qword ptr [rbp - 144]
	.byte 0x67,0xe8,0x0f,0x43,0xf7,0xff
.L8db71:
	lea rdi, [rbp - 192]
	call _ZNSt3__16vectorIN7convert6SourceENS_9allocatorIS2_EEED2B8ne180100Ev
.L8db7d:
	lea rdi, [rbp - 72]
	call _ZNSt3__110__list_impIN12_GLOBAL__N_14TaskENS_9allocatorIS2_EEED2Ev
	mov rdi, qword ptr [rbp - 352]
	test rdi, rdi
	je .L8db9f
	mov qword ptr [rbp - 344], rdi
	.byte 0x67,0xe8,0xe1,0x42,0xf7,0xff
.L8db9f:
	lea rdi, [rbp - 672]
	call _ZNSt3__16vectorIN7convert4FileENS_9allocatorIS2_EEED2B8ne180100Ev
.L8dbab:
	cmp ebx, 1
	jne .L8dbeb
	mov rdi, r15
	call __cxa_begin_catch
	mov rcx, qword ptr [rax]
	mov rbx, qword ptr [rip + data_7c73b8]
	mov rdi, rax
	call qword ptr [rcx + 16]
	lea rdi, [rip + data_d2228]
	mov rsi, rax
	call rbx
	call __cxa_end_catch
	mov ebx, 4
	jmp .L8d69b
	mov r15, rax
	call __cxa_end_catch
.L8dbeb:
	mov rdi, r15
	call _Unwind_Resume
	ud2
	mov rdi, rax
	call __clang_call_terminate
	ud2
	int3
	.size prepare_look, . - prepare_look
.endif

.ifndef FROM_C_prepare_folder
	.section .text.prepare_folder,"ax",@progbits
	.globl prepare_folder
	.type prepare_folder,@function
prepare_folder:
	test edi, edi
	js .L8dc37
	mov rdx, qword ptr [rip + data_7c7408]
	mov rcx, qword ptr [rip + block_7c7400]
	mov eax, edi
	sub rdx, rcx
	sar rdx, 5
	cmp rdx, rax
	jbe .L8dc37
	shl rax, 5
	movzx edx, byte ptr [rcx + rax + 24]
	mov dword ptr [rsi], edx
	test byte ptr [rcx + rax], 1
	je .L8dc3a
	mov rax, qword ptr [rcx + rax + 16]
	ret
.L8dc37:
	xor eax, eax
	ret
.L8dc3a:
	lea rax, [rcx + rax + 1]
	ret
	.size prepare_folder, . - prepare_folder
.endif

.ifndef FROM_C_prepare_refused
	.section .text.prepare_refused,"ax",@progbits
	.globl prepare_refused
	.type prepare_refused,@function
prepare_refused:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 48
	mov rbx, rdi
	call qword ptr [rip + strlen_ptr]
	cmp rax, -8
	jae .L8ddb4
	mov r14, rax
	cmp rax, 23
	jae .L8dc7d
	lea eax, [r14 + r14]
	lea r15, [rbp - 55]
	mov byte ptr [rbp - 56], al
	test r14, r14
	jne .L8dcb2
	jmp .L8dcc1
.L8dc7d:
	mov rax, r14
	mov r12d, 26
	or rax, 7
	lea rcx, [rax + 1]
	cmp rax, 23
	cmovne r12, rcx
	mov rdi, r12
	.byte 0x67,0xe8,0x71,0x43,0x01,0x00
	or r12, 1
	mov qword ptr [rbp - 40], rax
	mov r15, rax
	mov qword ptr [rbp - 56], r12
	mov qword ptr [rbp - 48], r14
.L8dcb2:
	mov rdi, r15
	mov rsi, rbx
	mov rdx, r14
	call qword ptr [rip + memcpy_ptr]
.L8dcc1:
	lea rdi, [rip + long_7c7418]
	lea rsi, [rbp - 56]
	mov byte ptr [r15 + r14], 0
	call _ZNKSt3__16__treeINS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEENS_4
	mov r14d, 1
	test rax, rax
	je .L8dd01
	test byte ptr [rbp - 56], 1
	je .L8dcf1
.L8dce7:
	mov rdi, qword ptr [rbp - 40]
	.byte 0x67,0xe8,0x8f,0x41,0xf7,0xff
.L8dcf1:
	mov eax, r14d
	add rsp, 48
	pop rbx
	pop r12
	pop r14
	pop r15
	pop rbp
	ret
.L8dd01:
	mov rdi, rbx
	call qword ptr [rip + strlen_ptr]
	cmp rax, -8
	jae .L8ddbf
	mov r14, rax
	cmp rax, 23
	jae .L8dd2f
	lea eax, [r14 + r14]
	lea r15, [rbp - 79]
	mov byte ptr [rbp - 80], al
	test r14, r14
	jne .L8dd64
	jmp .L8dd73
.L8dd2f:
	mov rax, r14
	mov r12d, 26
	or rax, 7
	lea rcx, [rax + 1]
	cmp rax, 23
	cmovne r12, rcx
	mov rdi, r12
	.byte 0x67,0xe8,0xbf,0x42,0x01,0x00
	or r12, 1
	mov qword ptr [rbp - 64], rax
	mov r15, rax
	mov qword ptr [rbp - 80], r12
	mov qword ptr [rbp - 72], r14
.L8dd64:
	mov rdi, r15
	mov rsi, rbx
	mov rdx, r14
	call qword ptr [rip + memcpy_ptr]
.L8dd73:
	lea rdi, [rip + long_7c7430]
	lea rsi, [rbp - 80]
	mov byte ptr [r15 + r14], 0
	call _ZNKSt3__16__treeINS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEENS_4
	xor r14d, r14d
	test rax, rax
	setne r14b
	test byte ptr [rbp - 80], 1
	je .L8dda2
	mov rdi, qword ptr [rbp - 64]
	.byte 0x67,0xe8,0xde,0x40,0xf7,0xff
.L8dda2:
	add r14d, r14d
	test byte ptr [rbp - 56], 1
	jne .L8dce7
	jmp .L8dcf1
.L8ddb4:
	lea rdi, [rbp - 56]
	call _ZNKSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEE20__throw_length
	ud2
.L8ddbf:
	lea rdi, [rbp - 80]
	call _ZNKSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEE20__throw_length
	ud2
	test byte ptr [rbp - 56], 1
	mov rbx, rax
	je .L8dddd
	mov rdi, qword ptr [rbp - 40]
	.byte 0x67,0xe8,0xa3,0x40,0xf7,0xff
.L8dddd:
	mov rdi, rbx
	call _Unwind_Resume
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
	.size prepare_refused, . - prepare_refused
.endif
