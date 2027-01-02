// The exact code of loader/goodloader.c, function by function. Assembled, it is byte for byte what the original has.
	.include "loader/names.inc"
	.intel_syntax noprefix

// Asks a running GoodLoader to stop and reports whether it did.
.ifndef FROM_C_stop_goodloader
	.section .text.stop_goodloader,"ax",@progbits
	.globl stop_goodloader
	.type stop_goodloader,@function
stop_goodloader:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	cmp dword ptr [rip + is_goodloader_running], 0
	je .L25c46
	mov edi, 7441
	mov esi, 1
	call open_local_port_socket
	mov ebx, eax
	call qword ptr [rip + __error_ptr]
	test ebx, ebx
	js .L25c18
	mov edi, ebx
	add rsp, 8
	pop rbx
	pop rbp
	jmp qword ptr [rip + close_ptr]
.L25c18:
	cmp dword ptr [rax], 48
	jne .L25c46
	mov edi, 3
	call qword ptr [rip + sleep_ptr]
	xor edi, edi
	call find_game_process_id
	test eax, eax
	jle .L25c4d
	lea rsi, [rip + aTheGameIsOpenA]
.L25c3a:
	lea rdi, [rip + aGoodloaderWasN]
	jmp .L25e2e
.L25c46:
	add rsp, 8
	pop rbx
	pop rbp
	ret
.L25c4d:
	lea rdi, [rip + aDataLeonidaMod_1]
	mov esi, 513
	mov edx, 438
	xor eax, eax
	call qword ptr [rip + open_ptr]
	mov ebx, eax
	test eax, eax
	js .L25cc3
.L25c6c:
	mov edi, ebx
	call qword ptr [rip + close_ptr]
	mov edi, 7441
	mov esi, 1
	call open_local_port_socket
	mov ebx, eax
	call qword ptr [rip + __error_ptr]
	test ebx, ebx
	js .L25cdf
.L25c8f:
	mov edi, ebx
	call qword ptr [rip + close_ptr]
.L25c97:
	mov edi, 7441
	mov esi, 1
	call open_local_port_socket
	mov ebx, eax
	call qword ptr [rip + __error_ptr]
	test ebx, ebx
	js .L25deb
	mov edi, ebx
	call qword ptr [rip + close_ptr]
	jmp .L25e04
.L25cc3:
	call qword ptr [rip + __error_ptr]
	mov edi, dword ptr [rax]
	call qword ptr [rip + strerror_ptr]
	mov rsi, rax
	test rax, rax
	jne .L25c3a
	jmp .L25c6c
.L25cdf:
	cmp dword ptr [rax], 48
	jne .L25c97
	mov edi, 1
	call qword ptr [rip + sleep_ptr]
	mov edi, 7441
	mov esi, 1
	call open_local_port_socket
	mov ebx, eax
	call qword ptr [rip + __error_ptr]
	test ebx, ebx
	jns .L25c8f
	cmp dword ptr [rax], 48
	jne .L25c97
	mov edi, 1
	call qword ptr [rip + sleep_ptr]
	mov edi, 7441
	mov esi, 1
	call open_local_port_socket
	mov ebx, eax
	call qword ptr [rip + __error_ptr]
	test ebx, ebx
	jns .L25c8f
	cmp dword ptr [rax], 48
	jne .L25c97
	mov edi, 1
	call qword ptr [rip + sleep_ptr]
	mov edi, 7441
	mov esi, 1
	call open_local_port_socket
	mov ebx, eax
	call qword ptr [rip + __error_ptr]
	test ebx, ebx
	jns .L25c8f
	cmp dword ptr [rax], 48
	jne .L25c97
	mov edi, 1
	call qword ptr [rip + sleep_ptr]
	mov edi, 7441
	mov esi, 1
	call open_local_port_socket
	mov ebx, eax
	call qword ptr [rip + __error_ptr]
	test ebx, ebx
	jns .L25c8f
	cmp dword ptr [rax], 48
	jne .L25c97
	mov edi, 1
	call qword ptr [rip + sleep_ptr]
	mov edi, 7441
	mov esi, 1
	call open_local_port_socket
	mov ebx, eax
	call qword ptr [rip + __error_ptr]
	test ebx, ebx
	jns .L25c8f
	cmp dword ptr [rax], 48
	jne .L25c97
	mov edi, 1
	call qword ptr [rip + sleep_ptr]
	jmp .L25c97
.L25deb:
	cmp dword ptr [rax], 48
	jne .L25e04
	lea rdi, [rip + aGoodloaderIsBu]
	xor eax, eax
	add rsp, 8
	pop rbx
	pop rbp
	jmp notify_and_log
.L25e04:
	lea rdi, [rip + name]
	xor esi, esi
	call qword ptr [rip + access_ptr]
	test eax, eax
	lea rax, [rip + byte_a816a4]
	lea rsi, [rip + aItStartsAgainW]
	lea rdi, [rip + aGoodloaderHasS]
	cmove rsi, rax
.L25e2e:
	xor eax, eax
	add rsp, 8
	pop rbx
	pop rbp
	jmp notify_and_log
	int3
	int3
	int3
	int3
	int3
	.size stop_goodloader, . - stop_goodloader
.endif

// Searches a folder tree for .asi or .dll files.
.ifndef FROM_C_folder_has_pc_mods
	.section .text.folder_has_pc_mods,"ax",@progbits
	.globl folder_has_pc_mods
	.type folder_has_pc_mods,@function
folder_has_pc_mods:
.L26240:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 648
	mov ebx, esi
	xor r14d, r14d
	mov qword ptr [rbp - 56], rdi
	lea eax, [rbx - 1]
	mov dword ptr [rbp - 44], eax
	jmp .L2628c
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L26270:
	xor r12d, r12d
.L26273:
	mov rdi, r15
	call qword ptr [rip + closedir_ptr]
.L2627c:
	lea eax, [r14 + 1]
	or r14d, r12d
	mov r14d, eax
	jne .L263da
.L2628c:
	mov rdi, qword ptr [rbp - 56]
	call qword ptr [rip + opendir_ptr]
	mov r12d, 0
	test rax, rax
	je .L2627c
	mov rdi, rax
	mov r15, rax
	call qword ptr [rip + readdir_ptr]
	test rax, rax
	je .L26270
	mov r13, rax
	jmp .L262e1
.L262b7:
	cmp r12d, 5
	jge .L263cf
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L262d0:
	mov rdi, r15
	call qword ptr [rip + readdir_ptr]
	mov r13, rax
	test rax, rax
	je .L26270
.L262e1:
	test r14d, r14d
	je .L26370
	test ebx, ebx
	je .L262d0
	cmp byte ptr [r13 + 8], 46
	je .L262d0
	mov rcx, qword ptr [rbp - 56]
	add r13, 8
	mov esi, 512
	lea rdi, [rbp - 688]
	lea rdx, [rip + aSS]
	xor eax, eax
	mov r8, r13
	call qword ptr [rip + snprintf_ptr]
	cmp eax, 511
	jg .L262d0
	lea rdi, [rbp - 688]
	lea rsi, [rbp - 176]
	call qword ptr [rip + stat_ptr]
	test eax, eax
	jne .L262d0
	movzx eax, word ptr [rbp - 168]
	and eax, 61440
	cmp ax, 16384
	jne .L262d0
	mov esi, dword ptr [rbp - 44]
	lea rdi, [rbp - 688]
	call .L26240
	test eax, eax
	je .L262d0
	jmp .L263cf
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L26370:
	add r13, 8
	mov rdi, r13
	call qword ptr [rip + strlen_ptr]
	cmp rax, 5
	jb .L262d0
	cmp byte ptr [r13], 46
	je .L262d0
	lea r13, [r13 + rax - 4]
	lea rsi, [rip + aAsi_0]
	mov r12, rax
	mov rdi, r13
	.byte 0x67,0xe8,0x56,0xd6,0x04,0x00
	test eax, eax
	je .L262b7
	mov rdi, r13
	lea rsi, [rip + aDll]
	.byte 0x67,0xe8,0x3e,0xd6,0x04,0x00
	test eax, eax
	jne .L262d0
	jmp .L262b7
.L263cf:
	mov r12d, 1
	jmp .L26273
.L263da:
	mov eax, r12d
	add rsp, 648
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	int3
	.size folder_has_pc_mods, . - folder_has_pc_mods
.endif

// Lists PC mods and switches them on or off for the menu.
.ifndef FROM_C_handle_mods_request
	.section .text.handle_mods_request,"ax",@progbits
	.globl handle_mods_request
	.type handle_mods_request,@function
handle_mods_request:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 504
	mov ebx, edi
	mov edi, 524416
	mov r14, rsi
	call qword ptr [rip + malloc_ptr]
	mov edx, dword ptr [rip + goodloader_process_value]
	xor ecx, ecx
	test edx, edx
	setne cl
	cmp ebx, 33
	jne .L3739c
	mov dword ptr [rip + is_goodloader_running], ecx
.L3739c:
	test rax, rax
	je .L374d5
	vmovdqu ymm0, ymmword ptr [rip + goodloader_block_370e250]
	vmovups ymm2, ymmword ptr [rip + goodloader_block_370e230]
	vmovdqu ymm1, ymmword ptr [rip + file_transfer_buffer]
	mov dword ptr [rbp - 60], edx
	lea rdi, [rip + request_payload_buffer]
	mov edx, 9856
	xor esi, esi
	mov dword ptr [rbp - 96], ebx
	mov dword ptr [rbp - 84], ecx
	mov qword ptr [rbp - 72], rax
	mov qword ptr [rbp - 136], r14
	vmovdqu ymmword ptr [rbp - 480], ymm0
	vmovups ymmword ptr [rbp - 512], ymm2
	vmovdqu ymmword ptr [rbp - 544], ymm1
	mov byte ptr [rbp - 449], 0
	vzeroupper
	call qword ptr [rip + memset_ptr]
	mov edi, 7441
	mov esi, 1
	mov dword ptr [rip + request_payload_body], 1
	call open_local_port_socket
	mov ebx, eax
	call qword ptr [rip + __error_ptr]
	mov r14d, dword ptr [rax]
	test ebx, ebx
	js .L37437
	mov edi, ebx
	call qword ptr [rip + close_ptr]
.L37437:
	test ebx, ebx
	lea rdi, [rip + name]
	sets al
	cmp r14d, 48
	sete cl
	xor esi, esi
	xor r12d, r12d
	and cl, al
	movzx eax, cl
	mov dword ptr [rip + goodloader_status_bits], eax
	call qword ptr [rip + access_ptr]
	xor ecx, ecx
	test eax, eax
	mov eax, dword ptr [rip + is_goodloader_running]
	lea rdi, [rip + aDataLeonidaMod_2]
	lea rsi, [rip + aRb]
	setne cl
	mov dword ptr [rip + is_goodloader_allowed], ecx
	and eax, dword ptr [rip + goodloader_status_bits]
	mov dword ptr [rip + is_goodloader_running], eax
	mov dword ptr [rip + goodloader_int_370e200], eax
	call qword ptr [rip + fopen_ptr]
	test rax, rax
	je .L374e1
	mov rdi, qword ptr [rbp - 72]
	mov esi, 1
	mov edx, 262144
	mov rcx, rax
	mov rbx, rax
	call qword ptr [rip + fread_ptr]
	mov rcx, qword ptr [rip + __isthreaded_ptr]
	mov r14, rax
	cmp dword ptr [rcx], 0
	je .L374ec
	mov rdi, rbx
	call qword ptr [rip + ferror_ptr]
	mov r15d, eax
	jmp .L374f7
.L374d5:
	mov ebx, 4294967284
	xor eax, eax
	jmp .L38440
.L374e1:
	call qword ptr [rip + __error_ptr]
	sub r12d, dword ptr [rax]
	jmp .L3751a
.L374ec:
	mov eax, 262
	bextr r15d, dword ptr [rbx + 16], eax
.L374f7:
	mov rdi, rbx
	call qword ptr [rip + fclose_ptr]
	cmp r14, 262144
	mov r12d, 4294967269
	cmovne r12d, r14d
	test r15d, r15d
	jne .L37b36
.L3751a:
	test r12d, r12d
	jle .L37b36
	mov ecx, dword ptr [rip + goodloader_counter_b]
	mov rax, qword ptr [rbp - 72]
	mov edx, dword ptr [rip + goodloader_status_bits]
	mov r15, qword ptr [rip + memchr_ptr]
	mov r14d, r12d
	mov dword ptr [rbp - 80], ecx
	mov ecx, dword ptr [rip + goodloader_counter_a]
	add r14, rax
	mov dword ptr [rbp - 76], edx
	mov qword ptr [rbp - 56], r14
	mov qword ptr [rbp - 104], rcx
	jmp .L37570
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L37560:
	mov r15, rcx
.L37563:
	mov rax, qword ptr [rbp - 48]
	cmp rax, r14
	jae .L37b36
.L37570:
	mov rdx, r14
	mov rdi, rax
	mov esi, 10
	mov r13, rax
	sub rdx, rax
	call r15
	mov rbx, rax
	inc rax
	vpxor xmm0, xmm0, xmm0
	mov rdi, r13
	mov esi, 124
	test rbx, rbx
	vmovdqu ymmword ptr [rbp - 180], ymm0
	vmovdqu ymmword ptr [rbp - 192], ymm0
	vmovdqu ymmword ptr [rbp - 224], ymm0
	vmovdqu ymmword ptr [rbp - 256], ymm0
	vmovdqu ymmword ptr [rbp - 288], ymm0
	vmovdqu ymmword ptr [rbp - 320], ymm0
	vmovdqu ymmword ptr [rbp - 352], ymm0
	vmovdqu ymmword ptr [rbp - 384], ymm0
	vmovdqu ymmword ptr [rbp - 416], ymm0
	vmovdqu ymmword ptr [rbp - 448], ymm0
	mov dword ptr [rbp - 148], 1
	cmove rbx, r14
	cmove rax, r14
	mov rdx, rbx
	mov qword ptr [rbp - 48], rax
	sub rdx, r13
	vzeroupper
	call r15
	test rax, rax
	je .L37563
	lea rdi, [rax + 1]
	mov rdx, rbx
	mov esi, 124
	mov r12, rax
	sub rdx, rdi
	call r15
	mov rcx, r15
	test rax, rax
	je .L37560
	mov r15, rax
	mov rdx, rbx
	mov esi, 124
	inc r15
	sub rdx, r15
	mov rdi, r15
	call rcx
	test rax, rax
	je .L3767c
	mov r14, rax
	mov rax, qword ptr [rbp - 48]
	cmp rax, rbx
	je .L37663
	cmp byte ptr [r13], 35
	jne .L3768c
.L37663:
	mov r14, qword ptr [rbp - 56]
	mov r15, qword ptr [rip + memchr_ptr]
	cmp rax, r14
	jb .L37570
	jmp .L37b36
.L3767c:
	mov r14, qword ptr [rbp - 56]
	mov r15, qword ptr [rip + memchr_ptr]
	jmp .L37563
.L3768c:
	cmp r13, r12
	jae .L376b2
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L376a0:
	cmp byte ptr [r13], 32
	ja .L376b2
	inc r13
	cmp r13, r12
	jne .L376a0
	mov r13, r12
.L376b2:
	mov rcx, r12
	sub rcx, r13
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L376c0:
	mov rdx, r12
	mov rax, rcx
	cmp r12, r13
	jbe .L376d9
	cmp byte ptr [rdx - 1], 33
	lea r12, [rdx - 1]
	lea rcx, [rax - 1]
	jb .L376c0
.L376d9:
	cmp rax, 95
	mov ecx, 95
	cmovb rcx, rax
	cmp rdx, r13
	je .L3771c
	cmp rax, 96
	jb .L3771c
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L37700:
	cmp byte ptr [r13 + rcx], -65
	jg .L3771c
	lea r12, [rcx - 1]
	cmp r12, rax
	jae .L3771f
	cmp rcx, 1
	mov rcx, r12
	jne .L37700
	jmp .L3771f
.L3771c:
	mov r12, rcx
.L3771f:
	lea rdi, [rbp - 448]
	mov rsi, r13
	mov rdx, r12
	call qword ptr [rip + memcpy_ptr]
	mov byte ptr [rbp + r12 - 448], 0
	movzx ecx, byte ptr [rbp - 448]
	test cl, cl
	je .L37765
	lea rax, [rbp - 447]
	jmp .L3775a
	nop
.L37750:
	movzx ecx, byte ptr [rax]
	inc rax
	test cl, cl
	je .L37765
.L3775a:
	cmp cl, 31
	ja .L37750
	mov byte ptr [rax - 1], 32
	jmp .L37750
.L37765:
	cmp r15, r14
	jae .L37781
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L37770:
	cmp byte ptr [r15], 32
	ja .L37781
	inc r15
	cmp r15, r14
	jne .L37770
	mov r15, r14
.L37781:
	mov rcx, r14
	mov rsi, r14
	sub rcx, r15
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L37790:
	mov rdx, rsi
	mov rax, rcx
	cmp rsi, r15
	jbe .L377a9
	cmp byte ptr [rdx - 1], 33
	lea rsi, [rdx - 1]
	lea rcx, [rax - 1]
	jb .L37790
.L377a9:
	cmp rax, 15
	mov ecx, 15
	cmovb rcx, rax
	cmp rdx, r15
	je .L377eb
	cmp rax, 16
	jb .L377eb
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L377d0:
	cmp byte ptr [r15 + rcx], -65
	jg .L377eb
	lea r12, [rcx - 1]
	cmp r12, rax
	jae .L377ee
	cmp rcx, 1
	mov rcx, r12
	jne .L377d0
	jmp .L377ee
.L377eb:
	mov r12, rcx
.L377ee:
	lea rdi, [rbp - 128]
	mov rsi, r15
	mov rdx, r12
	call qword ptr [rip + memcpy_ptr]
	mov byte ptr [rbp + r12 - 128], 0
	movzx ecx, byte ptr [rbp - 128]
	test cl, cl
	je .L37835
	lea rax, [rbp - 127]
	jmp .L3782a
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L37820:
	movzx ecx, byte ptr [rax]
	inc rax
	test cl, cl
	je .L37835
.L3782a:
	cmp cl, 31
	ja .L37820
	mov byte ptr [rax - 1], 32
	jmp .L37820
.L37835:
	lea r15, [r14 + 1]
	not r14
	mov esi, 124
	add r14, rbx
	mov rdi, r15
	mov rdx, r14
	call qword ptr [rip + memchr_ptr]
	test rax, rax
	cmove rax, rbx
	cmp r15, rax
	jae .L37873
	mov r14, qword ptr [rbp - 56]
.L37860:
	cmp byte ptr [r15], 32
	ja .L37877
	inc r15
	cmp r15, rax
	jne .L37860
	mov r15, rax
	jmp .L37877
.L37873:
	mov r14, qword ptr [rbp - 56]
.L37877:
	mov rsi, rax
	sub rsi, r15
	nop dword ptr [rax]
.L37880:
	mov rdx, rax
	mov rcx, rsi
	cmp rax, r15
	jbe .L37899
	cmp byte ptr [rdx - 1], 33
	lea rax, [rdx - 1]
	lea rsi, [rcx - 1]
	jb .L37880
.L37899:
	cmp rcx, 199
	mov eax, 199
	cmovb rax, rcx
	cmp rdx, r15
	je .L378db
	cmp rcx, 200
	jb .L378db
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L378c0:
	cmp byte ptr [r15 + rax], -65
	jg .L378db
	lea rbx, [rax - 1]
	cmp rbx, rcx
	jae .L378de
	cmp rax, 1
	mov rax, rbx
	jne .L378c0
	jmp .L378de
.L378db:
	mov rbx, rax
.L378de:
	lea rdi, [rbp - 352]
	mov rsi, r15
	mov rdx, rbx
	call qword ptr [rip + memcpy_ptr]
	mov byte ptr [rbp + rbx - 352], 0
	mov r15, qword ptr [rip + memchr_ptr]
	movzx ecx, byte ptr [rbp - 352]
	test cl, cl
	je .L37935
	lea rax, [rbp - 351]
	jmp .L3792a
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L37920:
	movzx ecx, byte ptr [rax]
	inc rax
	test cl, cl
	je .L37935
.L3792a:
	cmp cl, 31
	ja .L37920
	mov byte ptr [rax - 1], 32
	jmp .L37920
.L37935:
	cmp byte ptr [rbp - 448], 0
	je .L37563
	mov ebx, dword ptr [rbp - 152]
	cmp rbx, 4
	ja .L37989
	lea rax, [rip + goodloader_data_b0506c]
	lea r14, [rax + 4*rbx]
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L37960:
	movsxd rsi, dword ptr [r14]
	lea rax, [rip + goodloader_data_b0506c]
	lea rdi, [rbp - 128]
	add rsi, rax
	.byte 0x67,0xe8,0x89,0xc0,0x03,0x00
	test eax, eax
	je .L37989
	inc rbx
	add r14, 4
	cmp ebx, 5
	jne .L37960
	jmp .L379ae
.L37989:
	mov dword ptr [rbp - 152], ebx
	cmp ebx, 5
	je .L379ae
	cmp ebx, 2
	jne .L379c4
	cmp dword ptr [rbp - 76], 0
	mov r14, qword ptr [rbp - 56]
	jne .L37a41
	xor eax, eax
	jmp .L37a3b
.L379ae:
	cmp dword ptr [rbp - 76], 0
	mov r14, qword ptr [rbp - 56]
	mov dword ptr [rbp - 152], 0
	jne .L37a0b
	jmp .L37a41
.L379c4:
	cmp dword ptr [rbp - 76], 0
	mov r14, qword ptr [rbp - 56]
	sete al
	test ebx, ebx
	setne cl
	or cl, al
	je .L37a0b
	cmp ebx, 1
	jne .L37a41
	mov rax, qword ptr [rbp - 352]
	movabs rcx, 7234299900105879406
	xor rax, rcx
	movzx ecx, word ptr [rbp - 344]
	xor rcx, 25701
	or rcx, rax
	jne .L37a41
	mov eax, 5
	jmp .L37a3b
.L37a0b:
	vmovd xmm0, dword ptr [rbp - 336]
	vmovdqa xmm1, xmmword ptr [rip + goodloader_block_ab89a0]
	vpxor xmm0, xmm0, xmmword ptr [rip + goodloader_block_ab74a0]
	vpxor xmm1, xmm1, xmmword ptr [rbp - 352]
	vpor xmm0, xmm1, xmm0
	vptest xmm0, xmm0
	jne .L37a41
	mov eax, 2
.L37a3b:
	mov dword ptr [rbp - 152], eax
.L37a41:
	vmovdqa xmm0, xmmword ptr [rip + goodloader_block_ab6750]
	vmovdqa xmm1, xmmword ptr [rip + goodloader_block_ab8020]
	vpxor xmm0, xmm0, xmmword ptr [rbp - 347]
	vpxor xmm1, xmm1, xmmword ptr [rbp - 352]
	vpor xmm0, xmm1, xmm0
	vptest xmm0, xmm0
	jne .L37a73
	mov byte ptr [rbp - 352], 0
.L37a73:
	vmovdqa xmm0, xmmword ptr [rip + goodloader_block_ab6be0]
	vmovdqa xmm1, xmmword ptr [rip + goodloader_block_ab8560]
	mov rax, qword ptr [rbp - 104]
	vpxor xmm0, xmm0, xmmword ptr [rbp - 339]
	vpxor xmm1, xmm1, xmmword ptr [rbp - 352]
	vpor xmm0, xmm1, xmm0
	vptest xmm0, xmm0
	jne .L37aa9
	mov byte ptr [rbp - 352], 0
.L37aa9:
	vmovdqa xmm0, xmmword ptr [rip + goodloader_block_ab8220]
	vmovdqa xmm1, xmmword ptr [rip + goodloader_block_ab9160]
	vpxor xmm0, xmm0, xmmword ptr [rbp - 349]
	vpxor xmm1, xmm1, xmmword ptr [rbp - 352]
	vpor xmm0, xmm1, xmm0
	vptest xmm0, xmm0
	je .L37b17
	cmp eax, 31
	ja .L37b23
.L37ad9:
	lea ebx, [rax + 1]
	mov eax, eax
	lea rcx, [rip + request_payload_buffer]
	mov edx, 304
	lea rsi, [rbp - 448]
	imul rax, rax, 304
	mov dword ptr [rip + goodloader_counter_a], ebx
	lea rdi, [rax + rcx + 128]
	call qword ptr [rip + memcpy_ptr]
	mov eax, ebx
	mov qword ptr [rbp - 104], rax
	jmp .L37563
.L37b17:
	mov byte ptr [rbp - 352], 0
	cmp eax, 31
	jbe .L37ad9
.L37b23:
	mov eax, dword ptr [rbp - 80]
	inc eax
	mov dword ptr [rbp - 80], eax
	mov dword ptr [rip + goodloader_counter_b], eax
	jmp .L37563
.L37b36:
	cmp dword ptr [rip + goodloader_counter_b], 0
	je .L37b9a
.L37b3f:
	lea rdi, [rip + aDataLeonidaMod_6]
	lea rsi, [rip + aRb]
	call qword ptr [rip + fopen_ptr]
	test rax, rax
	je .L37ee2
	mov rdi, qword ptr [rbp - 72]
	mov esi, 1
	mov edx, 262144
	mov rcx, rax
	mov rbx, rax
	call qword ptr [rip + fread_ptr]
	mov rcx, qword ptr [rip + __isthreaded_ptr]
	mov r14, rax
	cmp dword ptr [rcx], 0
	je .L37eee
	mov rdi, rbx
	call qword ptr [rip + ferror_ptr]
	mov r15d, eax
	jmp .L37ef9
.L37b9a:
	mov bl, 1
	xor eax, eax
	jmp .L37bc8
.L37ba0:
	mov rdi, r14
	call qword ptr [rip + closedir_ptr]
	mov ebx, dword ptr [rbp - 48]
.L37bac:
	cmp dword ptr [rip + goodloader_counter_b], 0
	mov eax, 1
	sete cl
	test bl, cl
	mov ebx, 0
	je .L37b3f
.L37bc8:
	lea rcx, [rip + goodloader_data_b00b00]
	movsxd rdi, dword ptr [rcx + 4*rax]
	add rdi, rcx
	call qword ptr [rip + opendir_ptr]
	test rax, rax
	je .L37bac
	mov rdi, rax
	mov r14, rax
	mov dword ptr [rbp - 48], ebx
	call qword ptr [rip + readdir_ptr]
	test rax, rax
	je .L37ba0
	mov r13, rax
	jmp .L37c11
.L37bfa:
	inc dword ptr [rip + goodloader_counter_b]
.L37c00:
	mov rdi, r14
	call qword ptr [rip + readdir_ptr]
	mov r13, rax
	test rax, rax
	je .L37ba0
.L37c11:
	lea r15, [r13 + 8]
	vpxor xmm0, xmm0, xmm0
	mov rdi, r15
	vmovdqu ymmword ptr [rbp - 180], ymm0
	vmovdqu ymmword ptr [rbp - 192], ymm0
	vmovdqu ymmword ptr [rbp - 224], ymm0
	vmovdqu ymmword ptr [rbp - 256], ymm0
	vmovdqu ymmword ptr [rbp - 288], ymm0
	vmovdqu ymmword ptr [rbp - 320], ymm0
	vmovdqu ymmword ptr [rbp - 352], ymm0
	vmovdqu ymmword ptr [rbp - 384], ymm0
	vmovdqu ymmword ptr [rbp - 416], ymm0
	vmovdqu ymmword ptr [rbp - 448], ymm0
	mov dword ptr [rbp - 148], 1
	vzeroupper
	call qword ptr [rip + strlen_ptr]
	cmp rax, 5
	jb .L37c00
	cmp byte ptr [r15], 46
	je .L37c00
	lea rbx, [r15 + rax - 4]
	lea rsi, [rip + aAsi_0]
	mov r12, rax
	mov rdi, rbx
	.byte 0x67,0xe8,0x55,0xbd,0x03,0x00
	test eax, eax
	je .L37cc7
	mov rdi, rbx
	lea rsi, [rip + aDll]
	.byte 0x67,0xe8,0x41,0xbd,0x03,0x00
	test eax, eax
	jne .L37c00
.L37cc7:
	mov eax, r12d
	add eax, -4
	je .L37c00
	movsxd rcx, eax
	lea rax, [r15 + rcx]
	cmp r12d, 5
	jl .L37d01
	mov rdx, rcx
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L37cf0:
	cmp byte ptr [r15], 32
	ja .L37d01
	inc r15
	dec rdx
	jne .L37cf0
	mov r15, rax
.L37d01:
	add r13, rcx
	sub r13, r15
	add r13, 8
	.byte 0x0f,0x1f,0x44,0x00,0x00
.L37d10:
	mov rdx, rax
	mov rcx, r13
	cmp rax, r15
	jbe .L37d29
	cmp byte ptr [rdx - 1], 33
	lea rax, [rdx - 1]
	lea r13, [rcx - 1]
	jb .L37d10
.L37d29:
	cmp rcx, 95
	mov eax, 95
	cmovb rax, rcx
	cmp rdx, r15
	je .L37d70
	lea r13, [rip + goodloader_text_aa713e]
	cmp rcx, 96
	jb .L37d6b
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L37d50:
	cmp byte ptr [r15 + rax], -65
	jg .L37d6b
	lea r12, [rax - 1]
	cmp r12, rcx
	jae .L37d7a
	cmp rax, 1
	mov rax, r12
	jne .L37d50
	jmp .L37d7a
.L37d6b:
	mov r12, rax
	jmp .L37d7a
.L37d70:
	mov r12, rax
	lea r13, [rip + goodloader_text_aa713e]
.L37d7a:
	lea rdi, [rbp - 448]
	mov rsi, r15
	mov rdx, r12
	call qword ptr [rip + memcpy_ptr]
	mov byte ptr [rbp + r12 - 448], 0
	mov r12, qword ptr [rip + memchr_ptr]
	movzx ecx, byte ptr [rbp - 448]
	test cl, cl
	je .L37e53
	lea rax, [rbp - 447]
	jmp .L37dca
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L37dc0:
	movzx ecx, byte ptr [rax]
	inc rax
	test cl, cl
	je .L37dd5
.L37dca:
	cmp cl, 31
	ja .L37dc0
	mov byte ptr [rax - 1], 32
	jmp .L37dc0
.L37dd5:
	movsx r15d, byte ptr [rbp - 448]
	test r15d, r15d
	je .L37e53
	mov edx, 5
	mov rdi, r13
	mov esi, r15d
	call r12
	test rax, rax
	jne .L37e17
	movzx eax, r15b
	cmp eax, 63
	ja .L37e1e
	mov eax, 1
	movabs rcx, 576460786663161857
	shlx rax, rax, r15
	and rax, rcx
	je .L37e1e
.L37e17:
	mov byte ptr [rbp - 448], 95
.L37e1e:
	movzx eax, byte ptr [rbp - 447]
	lea rbx, [rbp - 446]
	jmp .L37e36
	.byte 0x66,0x90
.L37e30:
	movzx eax, byte ptr [rbx]
	inc rbx
.L37e36:
	test al, al
	je .L37e53
	movsx esi, al
	mov edx, 5
	mov rdi, r13
	call r12
	test rax, rax
	je .L37e30
	mov byte ptr [rbx - 1], 95
	jmp .L37e30
.L37e53:
	mov ebx, dword ptr [rip + goodloader_counter_a]
	test rbx, rbx
	je .L37e94
	lea r15, [rip + goodloader_status_byte]
	xor r12d, r12d
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L37e70:
	mov rdi, r15
	lea rsi, [rbp - 448]
	call is_same_mod_name
	test eax, eax
	jne .L37e98
	inc r12
	add r15, 304
	cmp rbx, r12
	jne .L37e70
	jmp .L37ea1
.L37e94:
	xor eax, eax
	jmp .L37ead
.L37e98:
	cmp ebx, r12d
	jne .L37c00
.L37ea1:
	mov rax, rbx
	cmp ebx, 31
	ja .L37bfa
.L37ead:
	imul rax, rax, 304
	lea rcx, [rip + request_payload_buffer]
	inc ebx
	mov edx, 304
	lea rsi, [rbp - 448]
	mov dword ptr [rip + goodloader_counter_a], ebx
	lea rdi, [rax + rcx + 128]
	call qword ptr [rip + memcpy_ptr]
	jmp .L37c00
.L37ee2:
	call qword ptr [rip + __error_ptr]
	xor ebx, ebx
	sub ebx, dword ptr [rax]
	jmp .L37f20
.L37eee:
	mov eax, 262
	bextr r15d, dword ptr [rbx + 16], eax
.L37ef9:
	mov rdi, rbx
	call qword ptr [rip + fclose_ptr]
	cmp r14, 262144
	mov ebx, 4294967269
	mov edx, 4294967291
	cmovne ebx, r14d
	test r15d, r15d
	jne .L3815b
.L37f20:
	test ebx, ebx
	jle .L38159
	cmp dword ptr [rip + goodloader_counter_a], 0
	je .L38159
	lea r14, [rip + goodloader_status_byte]
	lea r15, [rip + goodloader_data_370e2d1]
	jmp .L37f9b
	mov edx, 3
	lea rsi, [rip + aOff_0]
.L37f51:
	call qword ptr [rip + strncasecmp_ptr]
	test eax, eax
	setne r12b
.L37f5d:
	movzx eax, r12b
	mov dword ptr [r14 + 300], eax
.L37f68:
	mov eax, dword ptr [rip + goodloader_counter_a]
	lea rcx, [rip + request_payload_buffer]
	add r14, 304
	add r15, 304
	imul rax, rax, 304
	lea rax, [rax + rcx + 128]
	cmp r14, rax
	jae .L38159
.L37f9b:
	mov rdi, qword ptr [rbp - 72]
	mov esi, ebx
	mov rdx, r14
	lea rcx, [rbp - 448]
	call find_mod_switch_line
	test eax, eax
	je .L37f68
	mov rdi, qword ptr [rbp - 448]
	mov r13, qword ptr [rbp - 440]
	mov r12b, 1
	mov rax, rdi
	not rax
	add rax, r13
	cmp rax, 6
	ja .L37f5d
	lea rcx, [rip + jpt_37FE2]
	movsxd rax, dword ptr [rcx + 4*rax]
	add rax, rcx
	jmp rax
	mov edx, 1
	lea rsi, [rip + a0]
	jmp .L37f51
	mov edx, 2
	lea rsi, [rip + aNo]
	jmp .L37f51
	mov edx, 5
	lea rsi, [rip + aFalse]
	jmp .L37f51
	mov edx, 7
	lea rsi, [rip + aCrashed_0]
	call qword ptr [rip + strncasecmp_ptr]
	test eax, eax
	jne .L37f5d
	mov dword ptr [r14 + 300], 0
	cmp dword ptr [r14 + 296], 4
	je .L37f68
	mov r12, qword ptr [rbp - 432]
	mov rdi, r13
	mov esi, 35
	mov dword ptr [r14 + 296], 4
	mov rdx, r12
	sub rdx, r13
	call qword ptr [rip + memchr_ptr]
	test rax, rax
	je .L37f68
	inc rax
	cmp rax, r12
	jae .L380a0
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L38090:
	cmp byte ptr [rax], 32
	ja .L380a0
	inc rax
	cmp rax, r12
	jne .L38090
	mov rax, r12
.L380a0:
	mov rdx, r12
	lea r13, [r14 + 96]
	sub rdx, rax
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.L380b0:
	mov rsi, r12
	mov rcx, rdx
	cmp r12, rax
	jbe .L380c9
	cmp byte ptr [rsi - 1], 33
	lea r12, [rsi - 1]
	lea rdx, [rcx - 1]
	jb .L380b0
.L380c9:
	cmp rcx, 199
	mov edx, 199
	cmovb rdx, rcx
	setbe dil
	cmp rsi, rax
	sete sil
	or sil, dil
	jne .L3810a
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L380f0:
	cmp byte ptr [rax + rdx], -65
	jg .L3810a
	lea r12, [rdx - 1]
	cmp r12, rcx
	jae .L3810d
	cmp rdx, 1
	mov rdx, r12
	jne .L380f0
	jmp .L3810d
.L3810a:
	mov r12, rdx
.L3810d:
	mov rdi, r13
	mov rsi, rax
	mov rdx, r12
	call qword ptr [rip + memcpy_ptr]
	mov byte ptr [r13 + r12], 0
	movzx ecx, byte ptr [r13]
	test cl, cl
	je .L37f68
	mov rax, r15
	jmp .L3814e
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L38140:
	movzx ecx, byte ptr [rax]
	inc rax
	test cl, cl
	je .L37f68
.L3814e:
	cmp cl, 31
	ja .L38140
	mov byte ptr [rax - 1], 32
	jmp .L38140
.L38159:
	mov edx, ebx
.L3815b:
	mov eax, dword ptr [rbp - 96]
	cmp eax, 32
	jne .L381ae
	cmp byte ptr [rbp - 544], 0
	jne .L381ae
	cmp dword ptr [rbp - 60], 0
	je .L38206
	lea rdi, [rip + name]
	call qword ptr [rip + remove_ptr]
	test eax, eax
	je .L38228
	call qword ptr [rip + __error_ptr]
	cmp dword ptr [rax], 2
	je .L38228
	call qword ptr [rip + __error_ptr]
	xor ebx, ebx
	sub ebx, dword ptr [rax]
	test ebx, ebx
	jne .L38422
	jmp .L38228
.L381ae:
	xor ebx, ebx
	cmp eax, 32
	jne .L38422
	mov r15d, dword ptr [rip + goodloader_counter_a]
	test r15, r15
	je .L38238
	mov r13, qword ptr [rip + strcmp_ptr]
	lea rbx, [rip + goodloader_status_byte]
	xor r12d, r12d
	lea r14, [rbp - 544]
	mov dword ptr [rbp - 48], edx
.L381e0:
	mov rdi, rbx
	mov rsi, r14
	call r13
	test eax, eax
	je .L3823d
	inc r12
	add rbx, 304
	cmp r15, r12
	jne .L381e0
	mov ebx, 4294967293
	jmp .L38422
.L38206:
	lea rdi, [rip + name]
	lea rsi, [rip + aWhileThisFileI]
	mov edx, 91
	call write_file_atomically
	mov ebx, eax
	test ebx, ebx
	jne .L38422
.L38228:
	mov eax, dword ptr [rbp - 84]
	mov dword ptr [rip + is_goodloader_allowed], eax
.L38231:
	xor ebx, ebx
	jmp .L38422
.L38238:
	xor r12d, r12d
	jmp .L38240
.L3823d:
	mov edx, dword ptr [rbp - 48]
.L38240:
	mov ebx, 4294967293
	cmp r12d, r15d
	je .L38422
	test edx, edx
	sets al
	cmp edx, -2
	setne cl
	test al, cl
	je .L38264
	mov ebx, edx
	jmp .L38422
.L38264:
	mov eax, edx
	mov r15, qword ptr [rbp - 72]
	lea rcx, [rip + aOff_0]
	mov ebx, edx
	sar eax, 31
	andn r14d, eax, edx
	cmp dword ptr [rbp - 60], 0
	lea rax, [rip + aOn_0]
	lea rdx, [rbp - 544]
	mov esi, r14d
	mov rdi, r15
	lea r13, [r15 + 262144]
	cmovne rcx, rax
	mov qword ptr [rbp - 56], rcx
	lea rcx, [rbp - 448]
	call find_mod_switch_line
	test eax, eax
	je .L382f5
	mov dword ptr [rbp - 60], r14d
	mov r14, qword ptr [rbp - 448]
	mov rdi, r13
	mov rsi, r15
	mov rax, r14
	sub rax, r15
	movsxd rbx, eax
	mov qword ptr [rbp - 48], rax
	mov rdx, rbx
	call qword ptr [rip + memcpy_ptr]
	mov qword ptr [rbp - 96], r13
	add rbx, r13
	mov r13, qword ptr [rbp - 440]
	cmp r14, r13
	je .L38336
	lea rcx, [rip + byte_a816a4]
	jmp .L3834d
.L382f5:
	mov dword ptr [rbp - 48], ebx
	mov ebx, r14d
	mov rdi, r13
	mov rsi, r15
	mov rdx, rbx
	call qword ptr [rip + memcpy_ptr]
	cmp dword ptr [rbp - 48], 0
	lea rdi, [r13 + rbx]
	jle .L383e2
	cmp byte ptr [r15 + rbx - 1], 10
	lea rax, [rip + byte_a816a4]
	lea rcx, [rip + text_a9ccba]
	cmove rcx, rax
	jmp .L383e9
.L38336:
	cmp byte ptr [r14 - 1], 61
	lea rax, [rip + text_a775e1]
	lea rcx, [rip + byte_a816a4]
	cmove rcx, rax
.L3834d:
	mov r8, qword ptr [rbp - 56]
	lea rdx, [rip + aSS_3]
	mov esi, 8
	mov rdi, rbx
	xor eax, eax
	call qword ptr [rip + snprintf_ptr]
	mov r15d, eax
	add r15d, dword ptr [rbp - 48]
	mov rax, r13
	mov qword ptr [rbp - 48], r13
	sub rax, r14
	cmp rax, 7
	jne .L383b5
	lea rsi, [rip + aCrashed_0]
	mov edx, 7
	mov rdi, r14
	call qword ptr [rip + strncasecmp_ptr]
	mov r13, qword ptr [rbp - 96]
	test eax, eax
	jne .L383b9
	mov rax, qword ptr [rbp - 432]
	cmp byte ptr [rax - 1], 13
	lea rcx, [rax - 1]
	cmovne rcx, rax
	mov qword ptr [rbp - 48], rcx
	jmp .L383b9
.L383b5:
	mov r13, qword ptr [rbp - 96]
.L383b9:
	mov eax, dword ptr [rbp - 60]
	mov rbx, qword ptr [rbp - 72]
	mov rsi, qword ptr [rbp - 48]
	movsxd r14, r15d
	lea rdi, [r13 + r14]
	add rbx, rax
	sub rbx, rsi
	mov rdx, rbx
	call qword ptr [rip + memcpy_ptr]
	mov rdx, r14
	add edx, ebx
	jmp .L3840d
.L383e2:
	lea rcx, [rip + byte_a816a4]
.L383e9:
	mov r9, qword ptr [rbp - 56]
	lea rdx, [rip + aSSS]
	lea r8, [rbp - 544]
	mov esi, 128
	xor eax, eax
	call qword ptr [rip + snprintf_ptr]
	mov edx, eax
	add edx, r14d
.L3840d:
	lea rdi, [rip + aDataLeonidaMod_6]
	mov rsi, r13
	call write_file_atomically
	mov ebx, eax
	test eax, eax
	je .L38457
.L38422:
	mov rdi, qword ptr [rbp - 72]
	call qword ptr [rip + free_ptr]
	imul eax, dword ptr [rip + goodloader_counter_a], 304
	mov r14, qword ptr [rbp - 136]
	sub eax, -128
.L38440:
	mov dword ptr [r14], eax
	mov eax, ebx
	add rsp, 504
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L38457:
	mov eax, r12d
	mov ecx, dword ptr [rbp - 84]
	lea rdx, [rip + request_payload_buffer]
	imul rax, rax, 304
	mov dword ptr [rax + rdx + 428], ecx
	jmp .L38231
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size handle_mods_request, . - handle_mods_request
.endif

// Compares two mod file names ignoring the .asi or .dll ending.
.ifndef FROM_C_is_same_mod_name
	.section .text.is_same_mod_name,"ax",@progbits
	.globl is_same_mod_name
	.type is_same_mod_name,@function
is_same_mod_name:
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
	xor r13d, r13d
	cmp rax, 5
	jb .L4300d
	cmp byte ptr [r14], 46
	je .L4300d
	lea r12, [r14 + r15 - 4]
	lea rsi, [rip + aAsi_0]
	mov rdi, r12
	.byte 0x67,0xe8,0x0f,0x0a,0x03,0x00
	test eax, eax
	je .L43009
	lea rsi, [rip + aDll]
	mov rdi, r12
	.byte 0x67,0xe8,0xfb,0x09,0x03,0x00
	test eax, eax
	jne .L4300d
.L43009:
	lea r13d, [r15 - 4]
.L4300d:
	mov rdi, rbx
	call qword ptr [rip + strlen_ptr]
	mov r12, rax
	cmp rax, 5
	jb .L43050
	cmp byte ptr [rbx], 46
	je .L43050
	lea rdi, [rbx + r12 - 4]
	lea rsi, [rip + aAsi_0]
	.byte 0x67,0xe8,0xca,0x09,0x03,0x00
	test eax, eax
	je .L4308a
	lea rsi, [rip + aDll]
	lea rdi, [rbx + r12 - 4]
	.byte 0x67,0xe8,0xb4,0x09,0x03,0x00
	test eax, eax
	je .L4308a
.L43050:
	test r13d, r13d
	cmovne r15d, r13d
.L43057:
	xor eax, eax
	test r15d, r15d
	je .L4307b
	cmp r15d, r12d
	jne .L4307b
	movsxd rdx, r15d
	mov rdi, r14
	mov rsi, rbx
	call qword ptr [rip + strncasecmp_ptr]
	mov ecx, eax
	xor eax, eax
	test ecx, ecx
	sete al
.L4307b:
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.L4308a:
	test r13d, r13d
	lea eax, [r12 - 4]
	cmovne r15d, r13d
	test eax, eax
	cmove eax, r12d
	mov r12d, eax
	jmp .L43057
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size is_same_mod_name, . - is_same_mod_name
.endif

// Finds the line of a mod in the switches file.
.ifndef FROM_C_find_mod_switch_line
	.section .text.find_mod_switch_line,"ax",@progbits
	.globl find_mod_switch_line
	.type find_mod_switch_line,@function
find_mod_switch_line:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 136
	mov qword ptr [rbp - 56], rcx
	mov qword ptr [rbp - 72], rdx
	test esi, esi
	jle .L4333b
	movsxd r13, esi
	mov rbx, rdi
	mov r15, rdi
	mov dword ptr [rbp - 44], 0
	mov qword ptr [rbp - 64], rdi
	add r13, rdi
	mov qword ptr [rbp - 80], r13
	jmp .L4311d
.L430f1:
	mov rax, qword ptr [rbp - 56]
	mov dword ptr [rbp - 44], 1
	mov qword ptr [rax], r14
	mov qword ptr [rax + 8], rcx
	mov qword ptr [rax + 16], r12
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L43110:
	mov r13, qword ptr [rbp - 80]
	cmp r15, r13
	jae .L43342
.L4311d:
	mov rdx, r13
	mov rdi, r15
	mov esi, 10
	mov r14, r15
	sub rdx, r15
	call qword ptr [rip + memchr_ptr]
	mov r12, rax
	test rax, rax
	lea r15, [rax + 1]
	cmove r12, r13
	cmove r15, r13
	cmp r14, rbx
	jne .L4317a
	mov rax, r12
	sub rax, r14
	cmp rax, 3
	jl .L4317a
	movzx eax, word ptr [r14]
	movzx ecx, byte ptr [r14 + 2]
	xor edx, edx
	xor eax, 48111
	xor ecx, 191
	or cx, ax
	sete dl
	lea rax, [rdx + 2*rdx]
	add r14, rax
.L4317a:
	cmp r14, r12
	jae .L431a1
	mov rax, r12
	sub rax, r14
	lea rcx, [r14 + rax]
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.L43190:
	cmp byte ptr [r14], 32
	ja .L431a1
	inc r14
	dec rax
	jne .L43190
	mov r14, rcx
.L431a1:
	cmp r14, r12
	je .L43110
	movzx eax, byte ptr [r14]
	cmp eax, 35
	je .L43110
	cmp eax, 59
	je .L43110
	mov rdx, r12
	mov rdi, r14
	mov esi, 61
	sub rdx, r14
	call qword ptr [rip + memchr_ptr]
	test rax, rax
	je .L43110
	mov r13, rax
	cmp r14, rax
	jae .L43201
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L431f0:
	cmp byte ptr [r14], 32
	ja .L43201
	inc r14
	cmp r14, r13
	jne .L431f0
	mov r14, r13
.L43201:
	mov rsi, r13
	sub rsi, r14
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L43210:
	mov rdx, rax
	mov rcx, rsi
	cmp rax, r14
	jbe .L43229
	cmp byte ptr [rdx - 1], 33
	lea rax, [rdx - 1]
	lea rsi, [rcx - 1]
	jb .L43210
.L43229:
	cmp rcx, 95
	mov eax, 95
	cmovb rax, rcx
	cmp rdx, r14
	je .L4326b
	cmp rcx, 96
	jb .L4326b
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L43250:
	cmp byte ptr [r14 + rax], -65
	jg .L4326b
	lea rbx, [rax - 1]
	cmp rbx, rcx
	jae .L4326e
	cmp rax, 1
	mov rax, rbx
	jne .L43250
	jmp .L4326e
.L4326b:
	mov rbx, rax
.L4326e:
	lea rdi, [rbp - 176]
	mov rsi, r14
	mov rdx, rbx
	call qword ptr [rip + memcpy_ptr]
	mov byte ptr [rbp + rbx - 176], 0
	mov rbx, qword ptr [rbp - 64]
	movzx ecx, byte ptr [rbp - 176]
	test cl, cl
	je .L432c5
	lea rax, [rbp - 175]
	jmp .L432ba
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L432b0:
	movzx ecx, byte ptr [rax]
	inc rax
	test cl, cl
	je .L432c5
.L432ba:
	cmp cl, 31
	ja .L432b0
	mov byte ptr [rax - 1], 32
	jmp .L432b0
.L432c5:
	mov rsi, qword ptr [rbp - 72]
	lea rdi, [rbp - 176]
	call is_same_mod_name
	test eax, eax
	je .L43110
	lea rax, [r13 + 1]
	not r13
	add r13, r12
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L432f0:
	mov r14, rax
	mov rdx, r13
	cmp rax, r12
	jae .L43309
	cmp byte ptr [r14], 33
	lea rax, [r14 + 1]
	lea r13, [rdx - 1]
	jb .L432f0
.L43309:
	mov rdi, r14
	mov esi, 35
	call qword ptr [rip + memchr_ptr]
	test rax, rax
	cmove rax, r12
	.byte 0x66,0x90
.L43320:
	mov rcx, rax
	cmp rax, r14
	jbe .L430f1
	cmp byte ptr [rcx - 1], 33
	lea rax, [rcx - 1]
	jb .L43320
	jmp .L430f1
.L4333b:
	mov dword ptr [rbp - 44], 0
.L43342:
	mov eax, dword ptr [rbp - 44]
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
	.size find_mod_switch_line, . - find_mod_switch_line
.endif

// Asks a running GoodLoader to stop and reports whether it did.
.ifndef FROM_C_stop_goodloader_927a0
	.section .text.stop_goodloader_927a0,"ax",@progbits
	.globl stop_goodloader_927a0
	.type stop_goodloader_927a0,@function
stop_goodloader_927a0:
	push rbp
	mov rbp, rsp
	push rbx
	push rax
	cmp dword ptr [rip + is_goodloader_running_v1003], 0
	je .L92806
	mov edi, 7441
	mov esi, 1
	call open_local_port_socket_92fb0
	mov ebx, eax
	call qword ptr [rip + __error_ptr]
	test ebx, ebx
	js .L927d8
	mov edi, ebx
	add rsp, 8
	pop rbx
	pop rbp
	jmp qword ptr [rip + close_ptr]
.L927d8:
	cmp dword ptr [rax], 48
	jne .L92806
	mov edi, 3
	call qword ptr [rip + sleep_ptr]
	xor edi, edi
	call find_game_process_id_7f0c0
	test eax, eax
	jle .L9280d
	lea rsi, [rip + aTheGameIsOpenA]
.L927fa:
	lea rdi, [rip + aGoodloaderWasN]
	jmp .L929ee
.L92806:
	add rsp, 8
	pop rbx
	pop rbp
	ret
.L9280d:
	lea rdi, [rip + aDataLeonidaMod_1]
	mov esi, 513
	mov edx, 438
	xor eax, eax
	call qword ptr [rip + open_ptr]
	mov ebx, eax
	test eax, eax
	js .L92883
.L9282c:
	mov edi, ebx
	call qword ptr [rip + close_ptr]
	mov edi, 7441
	mov esi, 1
	call open_local_port_socket_92fb0
	mov ebx, eax
	call qword ptr [rip + __error_ptr]
	test ebx, ebx
	js .L9289f
.L9284f:
	mov edi, ebx
	call qword ptr [rip + close_ptr]
.L92857:
	mov edi, 7441
	mov esi, 1
	call open_local_port_socket_92fb0
	mov ebx, eax
	call qword ptr [rip + __error_ptr]
	test ebx, ebx
	js .L929ab
	mov edi, ebx
	call qword ptr [rip + close_ptr]
	jmp .L929c4
.L92883:
	call qword ptr [rip + __error_ptr]
	mov edi, dword ptr [rax]
	call qword ptr [rip + strerror_ptr]
	mov rsi, rax
	test rax, rax
	jne .L927fa
	jmp .L9282c
.L9289f:
	cmp dword ptr [rax], 48
	jne .L92857
	mov edi, 1
	call qword ptr [rip + sleep_ptr]
	mov edi, 7441
	mov esi, 1
	call open_local_port_socket_92fb0
	mov ebx, eax
	call qword ptr [rip + __error_ptr]
	test ebx, ebx
	jns .L9284f
	cmp dword ptr [rax], 48
	jne .L92857
	mov edi, 1
	call qword ptr [rip + sleep_ptr]
	mov edi, 7441
	mov esi, 1
	call open_local_port_socket_92fb0
	mov ebx, eax
	call qword ptr [rip + __error_ptr]
	test ebx, ebx
	jns .L9284f
	cmp dword ptr [rax], 48
	jne .L92857
	mov edi, 1
	call qword ptr [rip + sleep_ptr]
	mov edi, 7441
	mov esi, 1
	call open_local_port_socket_92fb0
	mov ebx, eax
	call qword ptr [rip + __error_ptr]
	test ebx, ebx
	jns .L9284f
	cmp dword ptr [rax], 48
	jne .L92857
	mov edi, 1
	call qword ptr [rip + sleep_ptr]
	mov edi, 7441
	mov esi, 1
	call open_local_port_socket_92fb0
	mov ebx, eax
	call qword ptr [rip + __error_ptr]
	test ebx, ebx
	jns .L9284f
	cmp dword ptr [rax], 48
	jne .L92857
	mov edi, 1
	call qword ptr [rip + sleep_ptr]
	mov edi, 7441
	mov esi, 1
	call open_local_port_socket_92fb0
	mov ebx, eax
	call qword ptr [rip + __error_ptr]
	test ebx, ebx
	jns .L9284f
	cmp dword ptr [rax], 48
	jne .L92857
	mov edi, 1
	call qword ptr [rip + sleep_ptr]
	jmp .L92857
.L929ab:
	cmp dword ptr [rax], 48
	jne .L929c4
	lea rdi, [rip + aGoodloaderIsBu]
	xor eax, eax
	add rsp, 8
	pop rbx
	pop rbp
	jmp notify_and_log_7efb0
.L929c4:
	lea rdi, [rip + name]
	xor esi, esi
	call qword ptr [rip + access_ptr]
	test eax, eax
	lea rax, [rip + byte_a816a4]
	lea rsi, [rip + aItStartsAgainW]
	lea rdi, [rip + aGoodloaderHasS]
	cmove rsi, rax
.L929ee:
	xor eax, eax
	add rsp, 8
	pop rbx
	pop rbp
	jmp notify_and_log_7efb0
	int3
	int3
	int3
	int3
	int3
	.size stop_goodloader_927a0, . - stop_goodloader_927a0
.endif

// Searches a folder tree for .asi or .dll files.
.ifndef FROM_C_folder_has_pc_mods_92e00
	.section .text.folder_has_pc_mods_92e00,"ax",@progbits
	.globl folder_has_pc_mods_92e00
	.type folder_has_pc_mods_92e00,@function
folder_has_pc_mods_92e00:
.L92e00:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 648
	mov ebx, esi
	xor r14d, r14d
	mov qword ptr [rbp - 56], rdi
	lea eax, [rbx - 1]
	mov dword ptr [rbp - 44], eax
	jmp .L92e4c
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L92e30:
	xor r12d, r12d
.L92e33:
	mov rdi, r15
	call qword ptr [rip + closedir_ptr]
.L92e3c:
	lea eax, [r14 + 1]
	or r14d, r12d
	mov r14d, eax
	jne .L92f9a
.L92e4c:
	mov rdi, qword ptr [rbp - 56]
	call qword ptr [rip + opendir_ptr]
	mov r12d, 0
	test rax, rax
	je .L92e3c
	mov rdi, rax
	mov r15, rax
	call qword ptr [rip + readdir_ptr]
	test rax, rax
	je .L92e30
	mov r13, rax
	jmp .L92ea1
.L92e77:
	cmp r12d, 5
	jge .L92f8f
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L92e90:
	mov rdi, r15
	call qword ptr [rip + readdir_ptr]
	mov r13, rax
	test rax, rax
	je .L92e30
.L92ea1:
	test r14d, r14d
	je .L92f30
	test ebx, ebx
	je .L92e90
	cmp byte ptr [r13 + 8], 46
	je .L92e90
	mov rcx, qword ptr [rbp - 56]
	add r13, 8
	mov esi, 512
	lea rdi, [rbp - 688]
	lea rdx, [rip + aSS]
	xor eax, eax
	mov r8, r13
	call qword ptr [rip + snprintf_ptr]
	cmp eax, 511
	jg .L92e90
	lea rdi, [rbp - 688]
	lea rsi, [rbp - 176]
	call qword ptr [rip + stat_ptr]
	test eax, eax
	jne .L92e90
	movzx eax, word ptr [rbp - 168]
	and eax, 61440
	cmp ax, 16384
	jne .L92e90
	mov esi, dword ptr [rbp - 44]
	lea rdi, [rbp - 688]
	call .L92e00
	test eax, eax
	je .L92e90
	jmp .L92f8f
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.L92f30:
	add r13, 8
	mov rdi, r13
	call qword ptr [rip + strlen_ptr]
	cmp rax, 5
	jb .L92e90
	cmp byte ptr [r13], 46
	je .L92e90
	lea r13, [r13 + rax - 4]
	lea rsi, [rip + aAsi_0]
	mov r12, rax
	mov rdi, r13
	.byte 0x67,0xe8,0x96,0x0a,0xfe,0xff
	test eax, eax
	je .L92e77
	mov rdi, r13
	lea rsi, [rip + aDll]
	.byte 0x67,0xe8,0x7e,0x0a,0xfe,0xff
	test eax, eax
	jne .L92e90
	jmp .L92e77
.L92f8f:
	mov r12d, 1
	jmp .L92e33
.L92f9a:
	mov eax, r12d
	add rsp, 648
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
	int3
	.size folder_has_pc_mods_92e00, . - folder_has_pc_mods_92e00
.endif

// Lists PC mods and switches them on or off for the menu.
.ifndef FROM_C_handle_mods_request_a3f20
	.section .text.handle_mods_request_a3f20,"ax",@progbits
	.globl handle_mods_request_a3f20
	.type handle_mods_request_a3f20,@function
handle_mods_request_a3f20:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 504
	mov ebx, edi
	mov edi, 524416
	mov r14, rsi
	call qword ptr [rip + malloc_ptr]
	mov edx, dword ptr [rip + goodloader_process_value_v1003]
	xor ecx, ecx
	test edx, edx
	setne cl
	cmp ebx, 33
	jne .La3f5c
	mov dword ptr [rip + is_goodloader_running_v1003], ecx
.La3f5c:
	test rax, rax
	je .La4095
	vmovdqu ymm0, ymmword ptr [rip + goodloader_block_44e4770]
	vmovups ymm2, ymmword ptr [rip + goodloader_block_44e4750]
	vmovdqu ymm1, ymmword ptr [rip + file_transfer_buffer_v1003]
	mov dword ptr [rbp - 60], edx
	lea rdi, [rip + request_payload_buffer_v1003]
	mov edx, 9856
	xor esi, esi
	mov dword ptr [rbp - 96], ebx
	mov dword ptr [rbp - 84], ecx
	mov qword ptr [rbp - 72], rax
	mov qword ptr [rbp - 136], r14
	vmovdqu ymmword ptr [rbp - 480], ymm0
	vmovups ymmword ptr [rbp - 512], ymm2
	vmovdqu ymmword ptr [rbp - 544], ymm1
	mov byte ptr [rbp - 449], 0
	vzeroupper
	call qword ptr [rip + memset_ptr]
	mov edi, 7441
	mov esi, 1
	mov dword ptr [rip + request_payload_body_v1003], 1
	call open_local_port_socket_92fb0
	mov ebx, eax
	call qword ptr [rip + __error_ptr]
	mov r14d, dword ptr [rax]
	test ebx, ebx
	js .La3ff7
	mov edi, ebx
	call qword ptr [rip + close_ptr]
.La3ff7:
	test ebx, ebx
	lea rdi, [rip + name]
	sets al
	cmp r14d, 48
	sete cl
	xor esi, esi
	xor r12d, r12d
	and cl, al
	movzx eax, cl
	mov dword ptr [rip + goodloader_status_bits_v1003], eax
	call qword ptr [rip + access_ptr]
	xor ecx, ecx
	test eax, eax
	mov eax, dword ptr [rip + is_goodloader_running_v1003]
	lea rdi, [rip + aDataLeonidaMod_2]
	lea rsi, [rip + aRb]
	setne cl
	mov dword ptr [rip + is_goodloader_allowed_v1003], ecx
	and eax, dword ptr [rip + goodloader_status_bits_v1003]
	mov dword ptr [rip + is_goodloader_running_v1003], eax
	mov dword ptr [rip + goodloader_int_44e4720], eax
	call qword ptr [rip + fopen_ptr]
	test rax, rax
	je .La40a1
	mov rdi, qword ptr [rbp - 72]
	mov esi, 1
	mov edx, 262144
	mov rcx, rax
	mov rbx, rax
	call qword ptr [rip + fread_ptr]
	mov rcx, qword ptr [rip + __isthreaded_ptr]
	mov r14, rax
	cmp dword ptr [rcx], 0
	je .La40ac
	mov rdi, rbx
	call qword ptr [rip + ferror_ptr]
	mov r15d, eax
	jmp .La40b7
.La4095:
	mov ebx, 4294967284
	xor eax, eax
	jmp .La5000
.La40a1:
	call qword ptr [rip + __error_ptr]
	sub r12d, dword ptr [rax]
	jmp .La40da
.La40ac:
	mov eax, 262
	bextr r15d, dword ptr [rbx + 16], eax
.La40b7:
	mov rdi, rbx
	call qword ptr [rip + fclose_ptr]
	cmp r14, 262144
	mov r12d, 4294967269
	cmovne r12d, r14d
	test r15d, r15d
	jne .La46f6
.La40da:
	test r12d, r12d
	jle .La46f6
	mov ecx, dword ptr [rip + goodloader_counter_b_v1003]
	mov rax, qword ptr [rbp - 72]
	mov edx, dword ptr [rip + goodloader_status_bits_v1003]
	mov r15, qword ptr [rip + memchr_ptr]
	mov r14d, r12d
	mov dword ptr [rbp - 80], ecx
	mov ecx, dword ptr [rip + goodloader_counter_a_v1003]
	add r14, rax
	mov dword ptr [rbp - 76], edx
	mov qword ptr [rbp - 56], r14
	mov qword ptr [rbp - 104], rcx
	jmp .La4130
	.byte 0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.La4120:
	mov r15, rcx
.La4123:
	mov rax, qword ptr [rbp - 48]
	cmp rax, r14
	jae .La46f6
.La4130:
	mov rdx, r14
	mov rdi, rax
	mov esi, 10
	mov r13, rax
	sub rdx, rax
	call r15
	mov rbx, rax
	inc rax
	vpxor xmm0, xmm0, xmm0
	mov rdi, r13
	mov esi, 124
	test rbx, rbx
	vmovdqu ymmword ptr [rbp - 180], ymm0
	vmovdqu ymmword ptr [rbp - 192], ymm0
	vmovdqu ymmword ptr [rbp - 224], ymm0
	vmovdqu ymmword ptr [rbp - 256], ymm0
	vmovdqu ymmword ptr [rbp - 288], ymm0
	vmovdqu ymmword ptr [rbp - 320], ymm0
	vmovdqu ymmword ptr [rbp - 352], ymm0
	vmovdqu ymmword ptr [rbp - 384], ymm0
	vmovdqu ymmword ptr [rbp - 416], ymm0
	vmovdqu ymmword ptr [rbp - 448], ymm0
	mov dword ptr [rbp - 148], 1
	cmove rbx, r14
	cmove rax, r14
	mov rdx, rbx
	mov qword ptr [rbp - 48], rax
	sub rdx, r13
	vzeroupper
	call r15
	test rax, rax
	je .La4123
	lea rdi, [rax + 1]
	mov rdx, rbx
	mov esi, 124
	mov r12, rax
	sub rdx, rdi
	call r15
	mov rcx, r15
	test rax, rax
	je .La4120
	mov r15, rax
	mov rdx, rbx
	mov esi, 124
	inc r15
	sub rdx, r15
	mov rdi, r15
	call rcx
	test rax, rax
	je .La423c
	mov r14, rax
	mov rax, qword ptr [rbp - 48]
	cmp rax, rbx
	je .La4223
	cmp byte ptr [r13], 35
	jne .La424c
.La4223:
	mov r14, qword ptr [rbp - 56]
	mov r15, qword ptr [rip + memchr_ptr]
	cmp rax, r14
	jb .La4130
	jmp .La46f6
.La423c:
	mov r14, qword ptr [rbp - 56]
	mov r15, qword ptr [rip + memchr_ptr]
	jmp .La4123
.La424c:
	cmp r13, r12
	jae .La4272
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.La4260:
	cmp byte ptr [r13], 32
	ja .La4272
	inc r13
	cmp r13, r12
	jne .La4260
	mov r13, r12
.La4272:
	mov rcx, r12
	sub rcx, r13
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.La4280:
	mov rdx, r12
	mov rax, rcx
	cmp r12, r13
	jbe .La4299
	cmp byte ptr [rdx - 1], 33
	lea r12, [rdx - 1]
	lea rcx, [rax - 1]
	jb .La4280
.La4299:
	cmp rax, 95
	mov ecx, 95
	cmovb rcx, rax
	cmp rdx, r13
	je .La42dc
	cmp rax, 96
	jb .La42dc
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.La42c0:
	cmp byte ptr [r13 + rcx], -65
	jg .La42dc
	lea r12, [rcx - 1]
	cmp r12, rax
	jae .La42df
	cmp rcx, 1
	mov rcx, r12
	jne .La42c0
	jmp .La42df
.La42dc:
	mov r12, rcx
.La42df:
	lea rdi, [rbp - 448]
	mov rsi, r13
	mov rdx, r12
	call qword ptr [rip + memcpy_ptr]
	mov byte ptr [rbp + r12 - 448], 0
	movzx ecx, byte ptr [rbp - 448]
	test cl, cl
	je .La4325
	lea rax, [rbp - 447]
	jmp .La431a
	nop
.La4310:
	movzx ecx, byte ptr [rax]
	inc rax
	test cl, cl
	je .La4325
.La431a:
	cmp cl, 31
	ja .La4310
	mov byte ptr [rax - 1], 32
	jmp .La4310
.La4325:
	cmp r15, r14
	jae .La4341
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.La4330:
	cmp byte ptr [r15], 32
	ja .La4341
	inc r15
	cmp r15, r14
	jne .La4330
	mov r15, r14
.La4341:
	mov rcx, r14
	mov rsi, r14
	sub rcx, r15
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.La4350:
	mov rdx, rsi
	mov rax, rcx
	cmp rsi, r15
	jbe .La4369
	cmp byte ptr [rdx - 1], 33
	lea rsi, [rdx - 1]
	lea rcx, [rax - 1]
	jb .La4350
.La4369:
	cmp rax, 15
	mov ecx, 15
	cmovb rcx, rax
	cmp rdx, r15
	je .La43ab
	cmp rax, 16
	jb .La43ab
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.La4390:
	cmp byte ptr [r15 + rcx], -65
	jg .La43ab
	lea r12, [rcx - 1]
	cmp r12, rax
	jae .La43ae
	cmp rcx, 1
	mov rcx, r12
	jne .La4390
	jmp .La43ae
.La43ab:
	mov r12, rcx
.La43ae:
	lea rdi, [rbp - 128]
	mov rsi, r15
	mov rdx, r12
	call qword ptr [rip + memcpy_ptr]
	mov byte ptr [rbp + r12 - 128], 0
	movzx ecx, byte ptr [rbp - 128]
	test cl, cl
	je .La43f5
	lea rax, [rbp - 127]
	jmp .La43ea
	.byte 0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.La43e0:
	movzx ecx, byte ptr [rax]
	inc rax
	test cl, cl
	je .La43f5
.La43ea:
	cmp cl, 31
	ja .La43e0
	mov byte ptr [rax - 1], 32
	jmp .La43e0
.La43f5:
	lea r15, [r14 + 1]
	not r14
	mov esi, 124
	add r14, rbx
	mov rdi, r15
	mov rdx, r14
	call qword ptr [rip + memchr_ptr]
	test rax, rax
	cmove rax, rbx
	cmp r15, rax
	jae .La4433
	mov r14, qword ptr [rbp - 56]
.La4420:
	cmp byte ptr [r15], 32
	ja .La4437
	inc r15
	cmp r15, rax
	jne .La4420
	mov r15, rax
	jmp .La4437
.La4433:
	mov r14, qword ptr [rbp - 56]
.La4437:
	mov rsi, rax
	sub rsi, r15
	nop dword ptr [rax]
.La4440:
	mov rdx, rax
	mov rcx, rsi
	cmp rax, r15
	jbe .La4459
	cmp byte ptr [rdx - 1], 33
	lea rax, [rdx - 1]
	lea rsi, [rcx - 1]
	jb .La4440
.La4459:
	cmp rcx, 199
	mov eax, 199
	cmovb rax, rcx
	cmp rdx, r15
	je .La449b
	cmp rcx, 200
	jb .La449b
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.La4480:
	cmp byte ptr [r15 + rax], -65
	jg .La449b
	lea rbx, [rax - 1]
	cmp rbx, rcx
	jae .La449e
	cmp rax, 1
	mov rax, rbx
	jne .La4480
	jmp .La449e
.La449b:
	mov rbx, rax
.La449e:
	lea rdi, [rbp - 352]
	mov rsi, r15
	mov rdx, rbx
	call qword ptr [rip + memcpy_ptr]
	mov byte ptr [rbp + rbx - 352], 0
	mov r15, qword ptr [rip + memchr_ptr]
	movzx ecx, byte ptr [rbp - 352]
	test cl, cl
	je .La44f5
	lea rax, [rbp - 351]
	jmp .La44ea
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.La44e0:
	movzx ecx, byte ptr [rax]
	inc rax
	test cl, cl
	je .La44f5
.La44ea:
	cmp cl, 31
	ja .La44e0
	mov byte ptr [rax - 1], 32
	jmp .La44e0
.La44f5:
	cmp byte ptr [rbp - 448], 0
	je .La4123
	mov ebx, dword ptr [rbp - 152]
	cmp rbx, 4
	ja .La4549
	lea rax, [rip + goodloader_data_b4ad0c]
	lea r14, [rax + 4*rbx]
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.La4520:
	movsxd rsi, dword ptr [r14]
	lea rax, [rip + goodloader_data_b4ad0c]
	lea rdi, [rbp - 128]
	add rsi, rax
	.byte 0x67,0xe8,0xc9,0xf4,0xfc,0xff
	test eax, eax
	je .La4549
	inc rbx
	add r14, 4
	cmp ebx, 5
	jne .La4520
	jmp .La456e
.La4549:
	mov dword ptr [rbp - 152], ebx
	cmp ebx, 5
	je .La456e
	cmp ebx, 2
	jne .La4584
	cmp dword ptr [rbp - 76], 0
	mov r14, qword ptr [rbp - 56]
	jne .La4601
	xor eax, eax
	jmp .La45fb
.La456e:
	cmp dword ptr [rbp - 76], 0
	mov r14, qword ptr [rbp - 56]
	mov dword ptr [rbp - 152], 0
	jne .La45cb
	jmp .La4601
.La4584:
	cmp dword ptr [rbp - 76], 0
	mov r14, qword ptr [rbp - 56]
	sete al
	test ebx, ebx
	setne cl
	or cl, al
	je .La45cb
	cmp ebx, 1
	jne .La4601
	mov rax, qword ptr [rbp - 352]
	movabs rcx, 7234299900105879406
	xor rax, rcx
	movzx ecx, word ptr [rbp - 344]
	xor rcx, 25701
	or rcx, rax
	jne .La4601
	mov eax, 5
	jmp .La45fb
.La45cb:
	vmovd xmm0, dword ptr [rbp - 336]
	vmovdqa xmm1, xmmword ptr [rip + goodloader_block_ab89a0]
	vpxor xmm0, xmm0, xmmword ptr [rip + goodloader_block_ab74a0]
	vpxor xmm1, xmm1, xmmword ptr [rbp - 352]
	vpor xmm0, xmm1, xmm0
	vptest xmm0, xmm0
	jne .La4601
	mov eax, 2
.La45fb:
	mov dword ptr [rbp - 152], eax
.La4601:
	vmovdqa xmm0, xmmword ptr [rip + goodloader_block_ab6750]
	vmovdqa xmm1, xmmword ptr [rip + goodloader_block_ab8020]
	vpxor xmm0, xmm0, xmmword ptr [rbp - 347]
	vpxor xmm1, xmm1, xmmword ptr [rbp - 352]
	vpor xmm0, xmm1, xmm0
	vptest xmm0, xmm0
	jne .La4633
	mov byte ptr [rbp - 352], 0
.La4633:
	vmovdqa xmm0, xmmword ptr [rip + goodloader_block_ab6be0]
	vmovdqa xmm1, xmmword ptr [rip + goodloader_block_ab8560]
	mov rax, qword ptr [rbp - 104]
	vpxor xmm0, xmm0, xmmword ptr [rbp - 339]
	vpxor xmm1, xmm1, xmmword ptr [rbp - 352]
	vpor xmm0, xmm1, xmm0
	vptest xmm0, xmm0
	jne .La4669
	mov byte ptr [rbp - 352], 0
.La4669:
	vmovdqa xmm0, xmmword ptr [rip + goodloader_block_ab8220]
	vmovdqa xmm1, xmmword ptr [rip + goodloader_block_ab9160]
	vpxor xmm0, xmm0, xmmword ptr [rbp - 349]
	vpxor xmm1, xmm1, xmmword ptr [rbp - 352]
	vpor xmm0, xmm1, xmm0
	vptest xmm0, xmm0
	je .La46d7
	cmp eax, 31
	ja .La46e3
.La4699:
	lea ebx, [rax + 1]
	mov eax, eax
	lea rcx, [rip + request_payload_buffer_v1003]
	mov edx, 304
	lea rsi, [rbp - 448]
	imul rax, rax, 304
	mov dword ptr [rip + goodloader_counter_a_v1003], ebx
	lea rdi, [rax + rcx + 128]
	call qword ptr [rip + memcpy_ptr]
	mov eax, ebx
	mov qword ptr [rbp - 104], rax
	jmp .La4123
.La46d7:
	mov byte ptr [rbp - 352], 0
	cmp eax, 31
	jbe .La4699
.La46e3:
	mov eax, dword ptr [rbp - 80]
	inc eax
	mov dword ptr [rbp - 80], eax
	mov dword ptr [rip + goodloader_counter_b_v1003], eax
	jmp .La4123
.La46f6:
	cmp dword ptr [rip + goodloader_counter_b_v1003], 0
	je .La475a
.La46ff:
	lea rdi, [rip + aDataLeonidaMod_6]
	lea rsi, [rip + aRb]
	call qword ptr [rip + fopen_ptr]
	test rax, rax
	je .La4aa2
	mov rdi, qword ptr [rbp - 72]
	mov esi, 1
	mov edx, 262144
	mov rcx, rax
	mov rbx, rax
	call qword ptr [rip + fread_ptr]
	mov rcx, qword ptr [rip + __isthreaded_ptr]
	mov r14, rax
	cmp dword ptr [rcx], 0
	je .La4aae
	mov rdi, rbx
	call qword ptr [rip + ferror_ptr]
	mov r15d, eax
	jmp .La4ab9
.La475a:
	mov bl, 1
	xor eax, eax
	jmp .La4788
.La4760:
	mov rdi, r14
	call qword ptr [rip + closedir_ptr]
	mov ebx, dword ptr [rbp - 48]
.La476c:
	cmp dword ptr [rip + goodloader_counter_b_v1003], 0
	mov eax, 1
	sete cl
	test bl, cl
	mov ebx, 0
	je .La46ff
.La4788:
	lea rcx, [rip + goodloader_data_b467c4]
	movsxd rdi, dword ptr [rcx + 4*rax]
	add rdi, rcx
	call qword ptr [rip + opendir_ptr]
	test rax, rax
	je .La476c
	mov rdi, rax
	mov r14, rax
	mov dword ptr [rbp - 48], ebx
	call qword ptr [rip + readdir_ptr]
	test rax, rax
	je .La4760
	mov r13, rax
	jmp .La47d1
.La47ba:
	inc dword ptr [rip + goodloader_counter_b_v1003]
.La47c0:
	mov rdi, r14
	call qword ptr [rip + readdir_ptr]
	mov r13, rax
	test rax, rax
	je .La4760
.La47d1:
	lea r15, [r13 + 8]
	vpxor xmm0, xmm0, xmm0
	mov rdi, r15
	vmovdqu ymmword ptr [rbp - 180], ymm0
	vmovdqu ymmword ptr [rbp - 192], ymm0
	vmovdqu ymmword ptr [rbp - 224], ymm0
	vmovdqu ymmword ptr [rbp - 256], ymm0
	vmovdqu ymmword ptr [rbp - 288], ymm0
	vmovdqu ymmword ptr [rbp - 320], ymm0
	vmovdqu ymmword ptr [rbp - 352], ymm0
	vmovdqu ymmword ptr [rbp - 384], ymm0
	vmovdqu ymmword ptr [rbp - 416], ymm0
	vmovdqu ymmword ptr [rbp - 448], ymm0
	mov dword ptr [rbp - 148], 1
	vzeroupper
	call qword ptr [rip + strlen_ptr]
	cmp rax, 5
	jb .La47c0
	cmp byte ptr [r15], 46
	je .La47c0
	lea rbx, [r15 + rax - 4]
	lea rsi, [rip + aAsi_0]
	mov r12, rax
	mov rdi, rbx
	.byte 0x67,0xe8,0x95,0xf1,0xfc,0xff
	test eax, eax
	je .La4887
	mov rdi, rbx
	lea rsi, [rip + aDll]
	.byte 0x67,0xe8,0x81,0xf1,0xfc,0xff
	test eax, eax
	jne .La47c0
.La4887:
	mov eax, r12d
	add eax, -4
	je .La47c0
	movsxd rcx, eax
	lea rax, [r15 + rcx]
	cmp r12d, 5
	jl .La48c1
	mov rdx, rcx
	.byte 0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.La48b0:
	cmp byte ptr [r15], 32
	ja .La48c1
	inc r15
	dec rdx
	jne .La48b0
	mov r15, rax
.La48c1:
	add r13, rcx
	sub r13, r15
	add r13, 8
	.byte 0x0f,0x1f,0x44,0x00,0x00
.La48d0:
	mov rdx, rax
	mov rcx, r13
	cmp rax, r15
	jbe .La48e9
	cmp byte ptr [rdx - 1], 33
	lea rax, [rdx - 1]
	lea r13, [rcx - 1]
	jb .La48d0
.La48e9:
	cmp rcx, 95
	mov eax, 95
	cmovb rax, rcx
	cmp rdx, r15
	je .La4930
	lea r13, [rip + goodloader_text_aa713e]
	cmp rcx, 96
	jb .La492b
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.La4910:
	cmp byte ptr [r15 + rax], -65
	jg .La492b
	lea r12, [rax - 1]
	cmp r12, rcx
	jae .La493a
	cmp rax, 1
	mov rax, r12
	jne .La4910
	jmp .La493a
.La492b:
	mov r12, rax
	jmp .La493a
.La4930:
	mov r12, rax
	lea r13, [rip + goodloader_text_aa713e]
.La493a:
	lea rdi, [rbp - 448]
	mov rsi, r15
	mov rdx, r12
	call qword ptr [rip + memcpy_ptr]
	mov byte ptr [rbp + r12 - 448], 0
	mov r12, qword ptr [rip + memchr_ptr]
	movzx ecx, byte ptr [rbp - 448]
	test cl, cl
	je .La4a13
	lea rax, [rbp - 447]
	jmp .La498a
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.La4980:
	movzx ecx, byte ptr [rax]
	inc rax
	test cl, cl
	je .La4995
.La498a:
	cmp cl, 31
	ja .La4980
	mov byte ptr [rax - 1], 32
	jmp .La4980
.La4995:
	movsx r15d, byte ptr [rbp - 448]
	test r15d, r15d
	je .La4a13
	mov edx, 5
	mov rdi, r13
	mov esi, r15d
	call r12
	test rax, rax
	jne .La49d7
	movzx eax, r15b
	cmp eax, 63
	ja .La49de
	mov eax, 1
	movabs rcx, 576460786663161857
	shlx rax, rax, r15
	and rax, rcx
	je .La49de
.La49d7:
	mov byte ptr [rbp - 448], 95
.La49de:
	movzx eax, byte ptr [rbp - 447]
	lea rbx, [rbp - 446]
	jmp .La49f6
	.byte 0x66,0x90
.La49f0:
	movzx eax, byte ptr [rbx]
	inc rbx
.La49f6:
	test al, al
	je .La4a13
	movsx esi, al
	mov edx, 5
	mov rdi, r13
	call r12
	test rax, rax
	je .La49f0
	mov byte ptr [rbx - 1], 95
	jmp .La49f0
.La4a13:
	mov ebx, dword ptr [rip + goodloader_counter_a_v1003]
	test rbx, rbx
	je .La4a54
	lea r15, [rip + goodloader_status_byte_v1003]
	xor r12d, r12d
	.byte 0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.La4a30:
	mov rdi, r15
	lea rsi, [rbp - 448]
	call is_same_mod_name_afb70
	test eax, eax
	jne .La4a58
	inc r12
	add r15, 304
	cmp rbx, r12
	jne .La4a30
	jmp .La4a61
.La4a54:
	xor eax, eax
	jmp .La4a6d
.La4a58:
	cmp ebx, r12d
	jne .La47c0
.La4a61:
	mov rax, rbx
	cmp ebx, 31
	ja .La47ba
.La4a6d:
	imul rax, rax, 304
	lea rcx, [rip + request_payload_buffer_v1003]
	inc ebx
	mov edx, 304
	lea rsi, [rbp - 448]
	mov dword ptr [rip + goodloader_counter_a_v1003], ebx
	lea rdi, [rax + rcx + 128]
	call qword ptr [rip + memcpy_ptr]
	jmp .La47c0
.La4aa2:
	call qword ptr [rip + __error_ptr]
	xor ebx, ebx
	sub ebx, dword ptr [rax]
	jmp .La4ae0
.La4aae:
	mov eax, 262
	bextr r15d, dword ptr [rbx + 16], eax
.La4ab9:
	mov rdi, rbx
	call qword ptr [rip + fclose_ptr]
	cmp r14, 262144
	mov ebx, 4294967269
	mov edx, 4294967291
	cmovne ebx, r14d
	test r15d, r15d
	jne .La4d1b
.La4ae0:
	test ebx, ebx
	jle .La4d19
	cmp dword ptr [rip + goodloader_counter_a_v1003], 0
	je .La4d19
	lea r14, [rip + goodloader_status_byte_v1003]
	lea r15, [rip + goodloader_data_44e47f1]
	jmp .La4b5b
	mov edx, 3
	lea rsi, [rip + aOff_0]
.La4b11:
	call qword ptr [rip + strncasecmp_ptr]
	test eax, eax
	setne r12b
.La4b1d:
	movzx eax, r12b
	mov dword ptr [r14 + 300], eax
.La4b28:
	mov eax, dword ptr [rip + goodloader_counter_a_v1003]
	lea rcx, [rip + request_payload_buffer_v1003]
	add r14, 304
	add r15, 304
	imul rax, rax, 304
	lea rax, [rax + rcx + 128]
	cmp r14, rax
	jae .La4d19
.La4b5b:
	mov rdi, qword ptr [rbp - 72]
	mov esi, ebx
	mov rdx, r14
	lea rcx, [rbp - 448]
	call find_mod_switch_line_afc70
	test eax, eax
	je .La4b28
	mov rdi, qword ptr [rbp - 448]
	mov r13, qword ptr [rbp - 440]
	mov r12b, 1
	mov rax, rdi
	not rax
	add rax, r13
	cmp rax, 6
	ja .La4b1d
	lea rcx, [rip + jpt_A4BA2]
	movsxd rax, dword ptr [rcx + 4*rax]
	add rax, rcx
	jmp rax
	mov edx, 1
	lea rsi, [rip + a0]
	jmp .La4b11
	mov edx, 2
	lea rsi, [rip + aNo]
	jmp .La4b11
	mov edx, 5
	lea rsi, [rip + aFalse]
	jmp .La4b11
	mov edx, 7
	lea rsi, [rip + aCrashed_0]
	call qword ptr [rip + strncasecmp_ptr]
	test eax, eax
	jne .La4b1d
	mov dword ptr [r14 + 300], 0
	cmp dword ptr [r14 + 296], 4
	je .La4b28
	mov r12, qword ptr [rbp - 432]
	mov rdi, r13
	mov esi, 35
	mov dword ptr [r14 + 296], 4
	mov rdx, r12
	sub rdx, r13
	call qword ptr [rip + memchr_ptr]
	test rax, rax
	je .La4b28
	inc rax
	cmp rax, r12
	jae .La4c60
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.La4c50:
	cmp byte ptr [rax], 32
	ja .La4c60
	inc rax
	cmp rax, r12
	jne .La4c50
	mov rax, r12
.La4c60:
	mov rdx, r12
	lea r13, [r14 + 96]
	sub rdx, rax
	.byte 0x66,0x0f,0x1f,0x44,0x00,0x00
.La4c70:
	mov rsi, r12
	mov rcx, rdx
	cmp r12, rax
	jbe .La4c89
	cmp byte ptr [rsi - 1], 33
	lea r12, [rsi - 1]
	lea rdx, [rcx - 1]
	jb .La4c70
.La4c89:
	cmp rcx, 199
	mov edx, 199
	cmovb rdx, rcx
	setbe dil
	cmp rsi, rax
	sete sil
	or sil, dil
	jne .La4cca
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.La4cb0:
	cmp byte ptr [rax + rdx], -65
	jg .La4cca
	lea r12, [rdx - 1]
	cmp r12, rcx
	jae .La4ccd
	cmp rdx, 1
	mov rdx, r12
	jne .La4cb0
	jmp .La4ccd
.La4cca:
	mov r12, rdx
.La4ccd:
	mov rdi, r13
	mov rsi, rax
	mov rdx, r12
	call qword ptr [rip + memcpy_ptr]
	mov byte ptr [r13 + r12], 0
	movzx ecx, byte ptr [r13]
	test cl, cl
	je .La4b28
	mov rax, r15
	jmp .La4d0e
	.byte 0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.La4d00:
	movzx ecx, byte ptr [rax]
	inc rax
	test cl, cl
	je .La4b28
.La4d0e:
	cmp cl, 31
	ja .La4d00
	mov byte ptr [rax - 1], 32
	jmp .La4d00
.La4d19:
	mov edx, ebx
.La4d1b:
	mov eax, dword ptr [rbp - 96]
	cmp eax, 32
	jne .La4d6e
	cmp byte ptr [rbp - 544], 0
	jne .La4d6e
	cmp dword ptr [rbp - 60], 0
	je .La4dc6
	lea rdi, [rip + name]
	call qword ptr [rip + remove_ptr]
	test eax, eax
	je .La4de8
	call qword ptr [rip + __error_ptr]
	cmp dword ptr [rax], 2
	je .La4de8
	call qword ptr [rip + __error_ptr]
	xor ebx, ebx
	sub ebx, dword ptr [rax]
	test ebx, ebx
	jne .La4fe2
	jmp .La4de8
.La4d6e:
	xor ebx, ebx
	cmp eax, 32
	jne .La4fe2
	mov r15d, dword ptr [rip + goodloader_counter_a_v1003]
	test r15, r15
	je .La4df8
	mov r13, qword ptr [rip + strcmp_ptr]
	lea rbx, [rip + goodloader_status_byte_v1003]
	xor r12d, r12d
	lea r14, [rbp - 544]
	mov dword ptr [rbp - 48], edx
.La4da0:
	mov rdi, rbx
	mov rsi, r14
	call r13
	test eax, eax
	je .La4dfd
	inc r12
	add rbx, 304
	cmp r15, r12
	jne .La4da0
	mov ebx, 4294967293
	jmp .La4fe2
.La4dc6:
	lea rdi, [rip + name]
	lea rsi, [rip + aWhileThisFileI_0]
	mov edx, 91
	call write_file_atomically_93410
	mov ebx, eax
	test ebx, ebx
	jne .La4fe2
.La4de8:
	mov eax, dword ptr [rbp - 84]
	mov dword ptr [rip + is_goodloader_allowed_v1003], eax
.La4df1:
	xor ebx, ebx
	jmp .La4fe2
.La4df8:
	xor r12d, r12d
	jmp .La4e00
.La4dfd:
	mov edx, dword ptr [rbp - 48]
.La4e00:
	mov ebx, 4294967293
	cmp r12d, r15d
	je .La4fe2
	test edx, edx
	sets al
	cmp edx, -2
	setne cl
	test al, cl
	je .La4e24
	mov ebx, edx
	jmp .La4fe2
.La4e24:
	mov eax, edx
	mov r15, qword ptr [rbp - 72]
	lea rcx, [rip + aOff_0]
	mov ebx, edx
	sar eax, 31
	andn r14d, eax, edx
	cmp dword ptr [rbp - 60], 0
	lea rax, [rip + aOn_0]
	lea rdx, [rbp - 544]
	mov esi, r14d
	mov rdi, r15
	lea r13, [r15 + 262144]
	cmovne rcx, rax
	mov qword ptr [rbp - 56], rcx
	lea rcx, [rbp - 448]
	call find_mod_switch_line_afc70
	test eax, eax
	je .La4eb5
	mov dword ptr [rbp - 60], r14d
	mov r14, qword ptr [rbp - 448]
	mov rdi, r13
	mov rsi, r15
	mov rax, r14
	sub rax, r15
	movsxd rbx, eax
	mov qword ptr [rbp - 48], rax
	mov rdx, rbx
	call qword ptr [rip + memcpy_ptr]
	mov qword ptr [rbp - 96], r13
	add rbx, r13
	mov r13, qword ptr [rbp - 440]
	cmp r14, r13
	je .La4ef6
	lea rcx, [rip + byte_a816a4]
	jmp .La4f0d
.La4eb5:
	mov dword ptr [rbp - 48], ebx
	mov ebx, r14d
	mov rdi, r13
	mov rsi, r15
	mov rdx, rbx
	call qword ptr [rip + memcpy_ptr]
	cmp dword ptr [rbp - 48], 0
	lea rdi, [r13 + rbx]
	jle .La4fa2
	cmp byte ptr [r15 + rbx - 1], 10
	lea rax, [rip + byte_a816a4]
	lea rcx, [rip + text_a9ccba]
	cmove rcx, rax
	jmp .La4fa9
.La4ef6:
	cmp byte ptr [r14 - 1], 61
	lea rax, [rip + text_a775e1]
	lea rcx, [rip + byte_a816a4]
	cmove rcx, rax
.La4f0d:
	mov r8, qword ptr [rbp - 56]
	lea rdx, [rip + aSS_3]
	mov esi, 8
	mov rdi, rbx
	xor eax, eax
	call qword ptr [rip + snprintf_ptr]
	mov r15d, eax
	add r15d, dword ptr [rbp - 48]
	mov rax, r13
	mov qword ptr [rbp - 48], r13
	sub rax, r14
	cmp rax, 7
	jne .La4f75
	lea rsi, [rip + aCrashed_0]
	mov edx, 7
	mov rdi, r14
	call qword ptr [rip + strncasecmp_ptr]
	mov r13, qword ptr [rbp - 96]
	test eax, eax
	jne .La4f79
	mov rax, qword ptr [rbp - 432]
	cmp byte ptr [rax - 1], 13
	lea rcx, [rax - 1]
	cmovne rcx, rax
	mov qword ptr [rbp - 48], rcx
	jmp .La4f79
.La4f75:
	mov r13, qword ptr [rbp - 96]
.La4f79:
	mov eax, dword ptr [rbp - 60]
	mov rbx, qword ptr [rbp - 72]
	mov rsi, qword ptr [rbp - 48]
	movsxd r14, r15d
	lea rdi, [r13 + r14]
	add rbx, rax
	sub rbx, rsi
	mov rdx, rbx
	call qword ptr [rip + memcpy_ptr]
	mov rdx, r14
	add edx, ebx
	jmp .La4fcd
.La4fa2:
	lea rcx, [rip + byte_a816a4]
.La4fa9:
	mov r9, qword ptr [rbp - 56]
	lea rdx, [rip + aSSS]
	lea r8, [rbp - 544]
	mov esi, 128
	xor eax, eax
	call qword ptr [rip + snprintf_ptr]
	mov edx, eax
	add edx, r14d
.La4fcd:
	lea rdi, [rip + aDataLeonidaMod_6]
	mov rsi, r13
	call write_file_atomically_93410
	mov ebx, eax
	test eax, eax
	je .La5017
.La4fe2:
	mov rdi, qword ptr [rbp - 72]
	call qword ptr [rip + free_ptr]
	imul eax, dword ptr [rip + goodloader_counter_a_v1003], 304
	mov r14, qword ptr [rbp - 136]
	sub eax, -128
.La5000:
	mov dword ptr [r14], eax
	mov eax, ebx
	add rsp, 504
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.La5017:
	mov eax, r12d
	mov ecx, dword ptr [rbp - 84]
	lea rdx, [rip + request_payload_buffer_v1003]
	imul rax, rax, 304
	mov dword ptr [rax + rdx + 428], ecx
	jmp .La4df1
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size handle_mods_request_a3f20, . - handle_mods_request_a3f20
.endif

// Compares two mod file names ignoring the .asi or .dll ending.
.ifndef FROM_C_is_same_mod_name_afb70
	.section .text.is_same_mod_name_afb70,"ax",@progbits
	.globl is_same_mod_name_afb70
	.type is_same_mod_name_afb70,@function
is_same_mod_name_afb70:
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
	xor r13d, r13d
	cmp rax, 5
	jb .Lafbcd
	cmp byte ptr [r14], 46
	je .Lafbcd
	lea r12, [r14 + r15 - 4]
	lea rsi, [rip + aAsi_0]
	mov rdi, r12
	.byte 0x67,0xe8,0x4f,0x3e,0xfc,0xff
	test eax, eax
	je .Lafbc9
	lea rsi, [rip + aDll]
	mov rdi, r12
	.byte 0x67,0xe8,0x3b,0x3e,0xfc,0xff
	test eax, eax
	jne .Lafbcd
.Lafbc9:
	lea r13d, [r15 - 4]
.Lafbcd:
	mov rdi, rbx
	call qword ptr [rip + strlen_ptr]
	mov r12, rax
	cmp rax, 5
	jb .Lafc10
	cmp byte ptr [rbx], 46
	je .Lafc10
	lea rdi, [rbx + r12 - 4]
	lea rsi, [rip + aAsi_0]
	.byte 0x67,0xe8,0x0a,0x3e,0xfc,0xff
	test eax, eax
	je .Lafc4a
	lea rsi, [rip + aDll]
	lea rdi, [rbx + r12 - 4]
	.byte 0x67,0xe8,0xf4,0x3d,0xfc,0xff
	test eax, eax
	je .Lafc4a
.Lafc10:
	test r13d, r13d
	cmovne r15d, r13d
.Lafc17:
	xor eax, eax
	test r15d, r15d
	je .Lafc3b
	cmp r15d, r12d
	jne .Lafc3b
	movsxd rdx, r15d
	mov rdi, r14
	mov rsi, rbx
	call qword ptr [rip + strncasecmp_ptr]
	mov ecx, eax
	xor eax, eax
	test ecx, ecx
	sete al
.Lafc3b:
	add rsp, 8
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.Lafc4a:
	test r13d, r13d
	lea eax, [r12 - 4]
	cmovne r15d, r13d
	test eax, eax
	cmove eax, r12d
	mov r12d, eax
	jmp .Lafc17
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	int3
	.size is_same_mod_name_afb70, . - is_same_mod_name_afb70
.endif

// Finds the line of a mod in the switches file.
.ifndef FROM_C_find_mod_switch_line_afc70
	.section .text.find_mod_switch_line_afc70,"ax",@progbits
	.globl find_mod_switch_line_afc70
	.type find_mod_switch_line_afc70,@function
find_mod_switch_line_afc70:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 136
	mov qword ptr [rbp - 56], rcx
	mov qword ptr [rbp - 72], rdx
	test esi, esi
	jle .Lafefb
	movsxd r13, esi
	mov rbx, rdi
	mov r15, rdi
	mov dword ptr [rbp - 44], 0
	mov qword ptr [rbp - 64], rdi
	add r13, rdi
	mov qword ptr [rbp - 80], r13
	jmp .Lafcdd
.Lafcb1:
	mov rax, qword ptr [rbp - 56]
	mov dword ptr [rbp - 44], 1
	mov qword ptr [rax], r14
	mov qword ptr [rax + 8], rcx
	mov qword ptr [rax + 16], r12
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lafcd0:
	mov r13, qword ptr [rbp - 80]
	cmp r15, r13
	jae .Laff02
.Lafcdd:
	mov rdx, r13
	mov rdi, r15
	mov esi, 10
	mov r14, r15
	sub rdx, r15
	call qword ptr [rip + memchr_ptr]
	mov r12, rax
	test rax, rax
	lea r15, [rax + 1]
	cmove r12, r13
	cmove r15, r13
	cmp r14, rbx
	jne .Lafd3a
	mov rax, r12
	sub rax, r14
	cmp rax, 3
	jl .Lafd3a
	movzx eax, word ptr [r14]
	movzx ecx, byte ptr [r14 + 2]
	xor edx, edx
	xor eax, 48111
	xor ecx, 191
	or cx, ax
	sete dl
	lea rax, [rdx + 2*rdx]
	add r14, rax
.Lafd3a:
	cmp r14, r12
	jae .Lafd61
	mov rax, r12
	sub rax, r14
	lea rcx, [r14 + rax]
	.byte 0x0f,0x1f,0x80,0x00,0x00,0x00,0x00
.Lafd50:
	cmp byte ptr [r14], 32
	ja .Lafd61
	inc r14
	dec rax
	jne .Lafd50
	mov r14, rcx
.Lafd61:
	cmp r14, r12
	je .Lafcd0
	movzx eax, byte ptr [r14]
	cmp eax, 35
	je .Lafcd0
	cmp eax, 59
	je .Lafcd0
	mov rdx, r12
	mov rdi, r14
	mov esi, 61
	sub rdx, r14
	call qword ptr [rip + memchr_ptr]
	test rax, rax
	je .Lafcd0
	mov r13, rax
	cmp r14, rax
	jae .Lafdc1
	.byte 0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lafdb0:
	cmp byte ptr [r14], 32
	ja .Lafdc1
	inc r14
	cmp r14, r13
	jne .Lafdb0
	mov r14, r13
.Lafdc1:
	mov rsi, r13
	sub rsi, r14
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lafdd0:
	mov rdx, rax
	mov rcx, rsi
	cmp rax, r14
	jbe .Lafde9
	cmp byte ptr [rdx - 1], 33
	lea rax, [rdx - 1]
	lea rsi, [rcx - 1]
	jb .Lafdd0
.Lafde9:
	cmp rcx, 95
	mov eax, 95
	cmovb rax, rcx
	cmp rdx, r14
	je .Lafe2b
	cmp rcx, 96
	jb .Lafe2b
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lafe10:
	cmp byte ptr [r14 + rax], -65
	jg .Lafe2b
	lea rbx, [rax - 1]
	cmp rbx, rcx
	jae .Lafe2e
	cmp rax, 1
	mov rax, rbx
	jne .Lafe10
	jmp .Lafe2e
.Lafe2b:
	mov rbx, rax
.Lafe2e:
	lea rdi, [rbp - 176]
	mov rsi, r14
	mov rdx, rbx
	call qword ptr [rip + memcpy_ptr]
	mov byte ptr [rbp + rbx - 176], 0
	mov rbx, qword ptr [rbp - 64]
	movzx ecx, byte ptr [rbp - 176]
	test cl, cl
	je .Lafe85
	lea rax, [rbp - 175]
	jmp .Lafe7a
	.byte 0x66,0x66,0x66,0x66,0x66,0x66,0x2e,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lafe70:
	movzx ecx, byte ptr [rax]
	inc rax
	test cl, cl
	je .Lafe85
.Lafe7a:
	cmp cl, 31
	ja .Lafe70
	mov byte ptr [rax - 1], 32
	jmp .Lafe70
.Lafe85:
	mov rsi, qword ptr [rbp - 72]
	lea rdi, [rbp - 176]
	call is_same_mod_name_afb70
	test eax, eax
	je .Lafcd0
	lea rax, [r13 + 1]
	not r13
	add r13, r12
	.byte 0x66,0x0f,0x1f,0x84,0x00,0x00,0x00,0x00,0x00
.Lafeb0:
	mov r14, rax
	mov rdx, r13
	cmp rax, r12
	jae .Lafec9
	cmp byte ptr [r14], 33
	lea rax, [r14 + 1]
	lea r13, [rdx - 1]
	jb .Lafeb0
.Lafec9:
	mov rdi, r14
	mov esi, 35
	call qword ptr [rip + memchr_ptr]
	test rax, rax
	cmove rax, r12
	.byte 0x66,0x90
.Lafee0:
	mov rcx, rax
	cmp rax, r14
	jbe .Lafcb1
	cmp byte ptr [rcx - 1], 33
	lea rax, [rcx - 1]
	jb .Lafee0
	jmp .Lafcb1
.Lafefb:
	mov dword ptr [rbp - 44], 0
.Laff02:
	mov eax, dword ptr [rbp - 44]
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
	.size find_mod_switch_line_afc70, . - find_mod_switch_line_afc70
.endif
